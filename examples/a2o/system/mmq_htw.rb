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
# //* TITLE: Memory Management Unit Hardware Table Walker Logic
# //*********************************************************************

# dev/verilog/work/mmq_htw.v:41 (fixed configuration)
class MmqHtw < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_htw"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :tc_ccflush_dc
  input :tc_scan_dis_dc_b
  input :tc_scan_diag_dc
  input :tc_lbist_en_dc
  input :lcb_d_mode_dc
  input :lcb_clkoff_dc_b
  input :lcb_act_dis_dc
  input :lcb_mpw1_dc_b, width: 5
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc, width: 5
  input :pc_sg_2
  input :pc_func_sl_thold_2
  input :pc_func_slp_sl_thold_2
  input :ac_func_scan_in, width: 2
  output :ac_func_scan_out, width: 2
  input :xu_mm_ccr2_notlb_b
  input :mmucr2_act_override
  input :tlb_delayed_act, width: 5
  input :tlb_ctl_tag2_flush, width: 2
  input :tlb_ctl_tag3_flush, width: 2
  input :tlb_ctl_tag4_flush, width: 2
  input :tlb_tag2, width: 122
  input :tlb_tag5_except, width: 2
  input :tlb_htw_req_valid
  input :tlb_htw_req_tag, width: 122
  input :tlb_htw_req_way, width: 84
  output :htw_lsu_req_valid
  output :htw_lsu_thdid, width: 4
  output :htw_dbg_lsu_thdid, width: 2
  output :htw_lsu_ttype, width: 2
  output :htw_lsu_wimge, width: 5
  output :htw_lsu_u, width: 4
  output :htw_lsu_addr, width: 42
  input :htw_lsu_req_taken
  output :htw_quiesce, width: 4
  output :htw_req0_valid
  output :htw_req0_thdid, width: 4
  output :htw_req0_type, width: 2
  output :htw_req1_valid
  output :htw_req1_thdid, width: 4
  output :htw_req1_type, width: 2
  output :htw_req2_valid
  output :htw_req2_thdid, width: 4
  output :htw_req2_type, width: 2
  output :htw_req3_valid
  output :htw_req3_thdid, width: 4
  output :htw_req3_type, width: 2
  output :ptereload_req_valid
  output :ptereload_req_tag, width: 122
  output :ptereload_req_pte, width: 64
  input :ptereload_req_taken
  input :an_ac_reld_core_tag, width: 5
  input :an_ac_reld_data, width: 128
  input :an_ac_reld_data_vld
  input :an_ac_reld_ecc_err
  input :an_ac_reld_ecc_err_ue
  input :an_ac_reld_qw, width: 2
  input :an_ac_reld_ditc
  input :an_ac_reld_crit_qw
  output :htw_dbg_seq_idle
  output :htw_dbg_pte0_seq_idle
  output :htw_dbg_pte1_seq_idle
  output :htw_dbg_seq_q, width: 2
  output :htw_dbg_inptr_q, width: 2
  output :htw_dbg_pte0_seq_q, width: 3
  output :htw_dbg_pte1_seq_q, width: 3
  output :htw_dbg_ptereload_ptr_q
  output :htw_dbg_lsuptr_q, width: 2
  output :htw_dbg_req_valid_q, width: 4
  output :htw_dbg_resv_valid_vec, width: 4
  output :htw_dbg_tag4_clr_resv_q, width: 4
  output :htw_dbg_tag4_clr_resv_terms, width: 4
  output :htw_dbg_pte0_score_ptr_q, width: 2
  output :htw_dbg_pte0_score_cl_offset_q, width: 3
  output :htw_dbg_pte0_score_error_q, width: 3
  output :htw_dbg_pte0_score_qwbeat_q, width: 4
  output :htw_dbg_pte0_score_pending_q
  output :htw_dbg_pte0_score_ibit_q
  output :htw_dbg_pte0_score_dataval_q
  output :htw_dbg_pte0_reld_for_me_tm1
  output :htw_dbg_pte1_score_ptr_q, width: 2
  output :htw_dbg_pte1_score_cl_offset_q, width: 3
  output :htw_dbg_pte1_score_error_q, width: 3
  output :htw_dbg_pte1_score_qwbeat_q, width: 4
  output :htw_dbg_pte1_score_pending_q
  output :htw_dbg_pte1_score_ibit_q
  output :htw_dbg_pte1_score_dataval_q
  output :htw_dbg_pte1_reld_for_me_tm1

  wire :htw_seq_d, width: 2
  wire :htw_seq_q, width: 2
  wire :htw_inptr_d, width: 2
  wire :htw_inptr_q, width: 2
  wire :htw_lsuptr_d, width: 2
  wire :htw_lsuptr_q, width: 2
  wire :htw_lsu_ttype_d, width: 2
  wire :htw_lsu_ttype_q, width: 2
  wire :htw_lsu_thdid_d, width: 4
  wire :htw_lsu_thdid_q, width: 4
  wire :htw_lsu_wimge_d, width: 5
  wire :htw_lsu_wimge_q, width: 5
  wire :htw_lsu_u_d, width: 4
  wire :htw_lsu_u_q, width: 4
  wire :htw_lsu_addr_d, width: 42
  wire :htw_lsu_addr_q, width: 42
  wire :pte0_seq_d, width: 3
  wire :pte0_seq_q, width: 3
  wire :pte0_score_ptr_d, width: 2
  wire :pte0_score_ptr_q, width: 2
  wire :pte0_score_cl_offset_d, width: 3
  wire :pte0_score_cl_offset_q, width: 3
  wire :pte0_score_error_d, width: 3
  wire :pte0_score_error_q, width: 3
  wire :pte0_score_qwbeat_d, width: 4
  wire :pte0_score_qwbeat_q, width: 4
  wire :pte0_score_pending_d
  wire :pte0_score_pending_q
  wire :pte0_score_ibit_d
  wire :pte0_score_ibit_q
  wire :pte0_score_dataval_d
  wire :pte0_score_dataval_q
  wire :pte1_seq_d, width: 3
  wire :pte1_seq_q, width: 3
  wire :pte1_score_ptr_d, width: 2
  wire :pte1_score_ptr_q, width: 2
  wire :pte1_score_cl_offset_d, width: 3
  wire :pte1_score_cl_offset_q, width: 3
  wire :pte1_score_error_d, width: 3
  wire :pte1_score_error_q, width: 3
  wire :pte1_score_qwbeat_d, width: 4
  wire :pte1_score_qwbeat_q, width: 4
  wire :pte1_score_pending_d
  wire :pte1_score_pending_q
  wire :pte1_score_ibit_d
  wire :pte1_score_ibit_q
  wire :pte1_score_dataval_d
  wire :pte1_score_dataval_q
  wire :ptereload_ptr_d
  wire :ptereload_ptr_q
  wire :pte_load_ptr_d
  wire :pte_load_ptr_q
  wire :tlb_htw_req0_valid_d
  wire :tlb_htw_req0_valid_q
  wire :tlb_htw_req0_pending_d
  wire :tlb_htw_req0_pending_q
  wire :tlb_htw_req0_tag_d, width: 122
  wire :tlb_htw_req0_tag_q, width: 122
  wire :tlb_htw_req0_way_d, width: 84
  wire :tlb_htw_req0_way_q, width: 84
  wire :tlb_htw_req0_tag_act
  wire :tlb_htw_req1_valid_d
  wire :tlb_htw_req1_valid_q
  wire :tlb_htw_req1_pending_d
  wire :tlb_htw_req1_pending_q
  wire :tlb_htw_req1_tag_d, width: 122
  wire :tlb_htw_req1_tag_q, width: 122
  wire :tlb_htw_req1_way_d, width: 84
  wire :tlb_htw_req1_way_q, width: 84
  wire :tlb_htw_req1_tag_act
  wire :tlb_htw_req2_valid_d
  wire :tlb_htw_req2_valid_q
  wire :tlb_htw_req2_pending_d
  wire :tlb_htw_req2_pending_q
  wire :tlb_htw_req2_tag_d, width: 122
  wire :tlb_htw_req2_tag_q, width: 122
  wire :tlb_htw_req2_way_d, width: 84
  wire :tlb_htw_req2_way_q, width: 84
  wire :tlb_htw_req2_tag_act
  wire :tlb_htw_req3_valid_d
  wire :tlb_htw_req3_valid_q
  wire :tlb_htw_req3_pending_d
  wire :tlb_htw_req3_pending_q
  wire :tlb_htw_req3_tag_d, width: 122
  wire :tlb_htw_req3_tag_q, width: 122
  wire :tlb_htw_req3_way_d, width: 84
  wire :tlb_htw_req3_way_q, width: 84
  wire :tlb_htw_req3_tag_act
  wire :reld_core_tag_tm1_d, width: 5
  wire :reld_core_tag_tm1_q, width: 5
  wire :reld_qw_tm1_d, width: 2
  wire :reld_qw_tm1_q, width: 2
  wire :reld_crit_qw_tm1_d
  wire :reld_crit_qw_tm1_q
  wire :reld_ditc_tm1_d
  wire :reld_ditc_tm1_q
  wire :reld_data_vld_tm1_d
  wire :reld_data_vld_tm1_q
  wire :reld_core_tag_t_d, width: 5
  wire :reld_core_tag_t_q, width: 5
  wire :reld_qw_t_d, width: 2
  wire :reld_qw_t_q, width: 2
  wire :reld_crit_qw_t_d
  wire :reld_crit_qw_t_q
  wire :reld_ditc_t_d
  wire :reld_ditc_t_q
  wire :reld_data_vld_t_d
  wire :reld_data_vld_t_q
  wire :reld_core_tag_tp1_d, width: 5
  wire :reld_core_tag_tp1_q, width: 5
  wire :reld_qw_tp1_d, width: 2
  wire :reld_qw_tp1_q, width: 2
  wire :reld_crit_qw_tp1_d
  wire :reld_crit_qw_tp1_q
  wire :reld_ditc_tp1_d
  wire :reld_ditc_tp1_q
  wire :reld_data_vld_tp1_d
  wire :reld_data_vld_tp1_q
  wire :reld_data_tp1_d, width: 128
  wire :reld_data_tp1_q, width: 128
  wire :reld_core_tag_tp2_d, width: 5
  wire :reld_core_tag_tp2_q, width: 5
  wire :reld_qw_tp2_d, width: 2
  wire :reld_qw_tp2_q, width: 2
  wire :reld_crit_qw_tp2_d
  wire :reld_crit_qw_tp2_q
  wire :reld_ditc_tp2_d
  wire :reld_ditc_tp2_q
  wire :reld_data_vld_tp2_d
  wire :reld_data_vld_tp2_q
  wire :reld_data_tp2_d, width: 128
  wire :reld_data_tp2_q, width: 128
  wire :reld_ecc_err_tp2_d
  wire :reld_ecc_err_tp2_q
  wire :reld_ecc_err_ue_tp2_d
  wire :reld_ecc_err_ue_tp2_q
  wire :pte0_reld_data_tp3_d, width: 64
  wire :pte0_reld_data_tp3_q, width: 64
  wire :pte1_reld_data_tp3_d, width: 64
  wire :pte1_reld_data_tp3_q, width: 64
  wire :htw_tag3_d, width: 122
  wire :htw_tag3_q, width: 122
  wire :htw_tag3_clr_resv_term2, width: 4
  wire :htw_tag3_clr_resv_term4, width: 4
  wire :htw_tag3_clr_resv_term5, width: 4
  wire :htw_tag3_clr_resv_term6, width: 4
  wire :htw_tag3_clr_resv_term7, width: 4
  wire :htw_tag3_clr_resv_term8, width: 4
  wire :htw_tag3_clr_resv_term9, width: 4
  wire :htw_tag3_clr_resv_term11, width: 4
  wire :htw_tag4_clr_resv_d, width: 4
  wire :htw_tag4_clr_resv_q, width: 4
  wire :htw_tag5_clr_resv_d, width: 4
  wire :htw_tag5_clr_resv_q, width: 4
  wire :spare_a_q, width: 16
  wire :spare_b_q, width: 16
  wire :htw_seq_idle
  wire :htw_seq_load_pteaddr
  wire :htw_quiesce_b, width: 4
  wire :tlb_htw_req_valid_vec, width: 4
  wire :tlb_htw_req_valid_notpend_vec, width: 4
  wire :tlb_htw_pte_machines_full
  wire :htw_lsuptr_alt_d, width: 2
  wire :pte0_seq_idle
  wire :pte0_reload_req_valid
  wire :pte0_reload_req_taken
  wire :pte0_reld_for_me_tm1
  wire :pte0_reld_for_me_tp2
  wire :pte0_reld_enable_lo_tp2
  wire :pte0_reld_enable_hi_tp2
  wire :pte0_seq_score_load
  wire :pte0_seq_score_done
  wire :pte0_seq_data_retry
  wire :pte0_seq_clr_resv_ue
  wire :pte1_seq_idle
  wire :pte1_reload_req_valid
  wire :pte1_reload_req_taken
  wire :pte1_reld_for_me_tm1
  wire :pte1_reld_for_me_tp2
  wire :pte1_reld_enable_lo_tp2
  wire :pte1_reld_enable_hi_tp2
  wire :pte1_seq_score_load
  wire :pte1_seq_score_done
  wire :pte1_seq_data_retry
  wire :pte1_seq_clr_resv_ue
  wire :pte_ra_0, width: 42
  wire :pte_ra_0_spsize4K, width: 42
  wire :pte_ra_0_spsize64K, width: 42
  wire :pte_ra_1, width: 42
  wire :pte_ra_1_spsize4K, width: 42
  wire :pte_ra_1_spsize64K, width: 42
  wire :pte_ra_2, width: 42
  wire :pte_ra_2_spsize4K, width: 42
  wire :pte_ra_2_spsize64K, width: 42
  wire :pte_ra_3, width: 42
  wire :pte_ra_3_spsize4K, width: 42
  wire :pte_ra_3_spsize64K, width: 42
  wire :htw_resv0_tag3_lpid_match
  wire :htw_resv0_tag3_pid_match
  wire :htw_resv0_tag3_as_match
  wire :htw_resv0_tag3_gs_match
  wire :htw_resv0_tag3_epn_loc_match
  wire :htw_resv0_tag3_epn_glob_match
  wire :tlb_htw_req0_clr_resv_ue
  wire :htw_resv1_tag3_lpid_match
  wire :htw_resv1_tag3_pid_match
  wire :htw_resv1_tag3_as_match
  wire :htw_resv1_tag3_gs_match
  wire :htw_resv1_tag3_epn_loc_match
  wire :htw_resv1_tag3_epn_glob_match
  wire :tlb_htw_req1_clr_resv_ue
  wire :htw_resv2_tag3_lpid_match
  wire :htw_resv2_tag3_pid_match
  wire :htw_resv2_tag3_as_match
  wire :htw_resv2_tag3_gs_match
  wire :htw_resv2_tag3_epn_loc_match
  wire :htw_resv2_tag3_epn_glob_match
  wire :tlb_htw_req2_clr_resv_ue
  wire :htw_resv3_tag3_lpid_match
  wire :htw_resv3_tag3_pid_match
  wire :htw_resv3_tag3_as_match
  wire :htw_resv3_tag3_gs_match
  wire :htw_resv3_tag3_epn_loc_match
  wire :htw_resv3_tag3_epn_glob_match
  wire :tlb_htw_req3_clr_resv_ue
  wire :htw_resv_valid_vec, width: 4
  wire :htw_tag4_clr_resv_terms, width: 4
  wire :htw_lsu_act
  wire :pte0_score_act
  wire :pte1_score_act
  wire :reld_act
  wire :pte0_reld_act
  wire :pte1_reld_act
  wire :unused_dc, width: 22
  wire :pc_sg_1
  wire :pc_sg_0
  wire :pc_func_sl_thold_1
  wire :pc_func_sl_thold_0
  wire :pc_func_sl_thold_0_b
  wire :pc_func_slp_sl_thold_1
  wire :pc_func_slp_sl_thold_0
  wire :pc_func_slp_sl_thold_0_b
  wire :pc_func_sl_force
  wire :pc_func_slp_sl_force
  wire :siv_0, width: 848
  wire :sov_0, width: 848
  wire :siv_1, width: 673
  wire :sov_1, width: 673
  wire :tlb_htw_req0_valid_latch_delay_lclkr
  wire :tlb_htw_req0_valid_latch_mpw1_b
  wire :tlb_htw_req0_valid_latch_scin
  wire :tlb_htw_req0_valid_latch_scout
  wire :tlb_htw_req0_pending_latch_delay_lclkr
  wire :tlb_htw_req0_pending_latch_mpw1_b
  wire :tlb_htw_req0_pending_latch_scin
  wire :tlb_htw_req0_pending_latch_scout
  wire :tlb_htw_req0_tag_latch_delay_lclkr
  wire :tlb_htw_req0_tag_latch_mpw1_b
  wire :tlb_htw_req0_tag_latch_scin, width: 122
  wire :tlb_htw_req0_tag_latch_scout, width: 122
  wire :tlb_htw_req0_way_latch_act
  wire :tlb_htw_req0_way_latch_delay_lclkr
  wire :tlb_htw_req0_way_latch_mpw1_b
  wire :tlb_htw_req0_way_latch_scin, width: 84
  wire :tlb_htw_req0_way_latch_scout, width: 84
  wire :tlb_htw_req1_valid_latch_delay_lclkr
  wire :tlb_htw_req1_valid_latch_mpw1_b
  wire :tlb_htw_req1_valid_latch_scin
  wire :tlb_htw_req1_valid_latch_scout
  wire :tlb_htw_req1_pending_latch_delay_lclkr
  wire :tlb_htw_req1_pending_latch_mpw1_b
  wire :tlb_htw_req1_pending_latch_scin
  wire :tlb_htw_req1_pending_latch_scout
  wire :tlb_htw_req1_tag_latch_delay_lclkr
  wire :tlb_htw_req1_tag_latch_mpw1_b
  wire :tlb_htw_req1_tag_latch_scin, width: 122
  wire :tlb_htw_req1_tag_latch_scout, width: 122
  wire :tlb_htw_req1_way_latch_act
  wire :tlb_htw_req1_way_latch_delay_lclkr
  wire :tlb_htw_req1_way_latch_mpw1_b
  wire :tlb_htw_req1_way_latch_scin, width: 84
  wire :tlb_htw_req1_way_latch_scout, width: 84
  wire :tlb_htw_req2_valid_latch_delay_lclkr
  wire :tlb_htw_req2_valid_latch_mpw1_b
  wire :tlb_htw_req2_valid_latch_scin
  wire :tlb_htw_req2_valid_latch_scout
  wire :tlb_htw_req2_pending_latch_delay_lclkr
  wire :tlb_htw_req2_pending_latch_mpw1_b
  wire :tlb_htw_req2_pending_latch_scin
  wire :tlb_htw_req2_pending_latch_scout
  wire :tlb_htw_req2_tag_latch_delay_lclkr
  wire :tlb_htw_req2_tag_latch_mpw1_b
  wire :tlb_htw_req2_tag_latch_scin, width: 122
  wire :tlb_htw_req2_tag_latch_scout, width: 122
  wire :tlb_htw_req2_way_latch_act
  wire :tlb_htw_req2_way_latch_delay_lclkr
  wire :tlb_htw_req2_way_latch_mpw1_b
  wire :tlb_htw_req2_way_latch_scin, width: 84
  wire :tlb_htw_req2_way_latch_scout, width: 84
  wire :tlb_htw_req3_valid_latch_delay_lclkr
  wire :tlb_htw_req3_valid_latch_mpw1_b
  wire :tlb_htw_req3_valid_latch_scin
  wire :tlb_htw_req3_valid_latch_scout
  wire :tlb_htw_req3_pending_latch_delay_lclkr
  wire :tlb_htw_req3_pending_latch_mpw1_b
  wire :tlb_htw_req3_pending_latch_scin
  wire :tlb_htw_req3_pending_latch_scout
  wire :tlb_htw_req3_tag_latch_delay_lclkr
  wire :tlb_htw_req3_tag_latch_mpw1_b
  wire :tlb_htw_req3_tag_latch_scin, width: 122
  wire :tlb_htw_req3_tag_latch_scout, width: 122
  wire :tlb_htw_req3_way_latch_act
  wire :tlb_htw_req3_way_latch_delay_lclkr
  wire :tlb_htw_req3_way_latch_mpw1_b
  wire :tlb_htw_req3_way_latch_scin, width: 84
  wire :tlb_htw_req3_way_latch_scout, width: 84
  wire :spare_a_latch_delay_lclkr
  wire :spare_a_latch_mpw1_b
  wire :spare_a_latch_scin, width: 16
  wire :spare_a_latch_scout, width: 16
  wire :htw_seq_latch_delay_lclkr
  wire :htw_seq_latch_mpw1_b
  wire :htw_seq_latch_scin, width: 2
  wire :htw_seq_latch_scout, width: 2
  wire :htw_seq_latch_dout, width: 2
  wire :htw_inptr_latch_delay_lclkr
  wire :htw_inptr_latch_mpw1_b
  wire :htw_inptr_latch_scin, width: 2
  wire :htw_inptr_latch_scout, width: 2
  wire :htw_lsuptr_latch_delay_lclkr
  wire :htw_lsuptr_latch_mpw1_b
  wire :htw_lsuptr_latch_scin, width: 2
  wire :htw_lsuptr_latch_scout, width: 2
  wire :htw_lsu_ttype_latch_delay_lclkr
  wire :htw_lsu_ttype_latch_mpw1_b
  wire :htw_lsu_ttype_latch_scin, width: 2
  wire :htw_lsu_ttype_latch_scout, width: 2
  wire :htw_lsu_thdid_latch_delay_lclkr
  wire :htw_lsu_thdid_latch_mpw1_b
  wire :htw_lsu_thdid_latch_scin, width: 4
  wire :htw_lsu_thdid_latch_scout, width: 4
  wire :htw_lsu_wimge_latch_delay_lclkr
  wire :htw_lsu_wimge_latch_mpw1_b
  wire :htw_lsu_wimge_latch_scin, width: 5
  wire :htw_lsu_wimge_latch_scout, width: 5
  wire :htw_lsu_u_latch_delay_lclkr
  wire :htw_lsu_u_latch_mpw1_b
  wire :htw_lsu_u_latch_scin, width: 4
  wire :htw_lsu_u_latch_scout, width: 4
  wire :htw_lsu_addr_latch_delay_lclkr
  wire :htw_lsu_addr_latch_mpw1_b
  wire :htw_lsu_addr_latch_scin, width: 42
  wire :htw_lsu_addr_latch_scout, width: 42
  wire :pte0_seq_latch_delay_lclkr
  wire :pte0_seq_latch_mpw1_b
  wire :pte0_seq_latch_scin, width: 3
  wire :pte0_seq_latch_scout, width: 3
  wire :pte0_score_ptr_latch_delay_lclkr
  wire :pte0_score_ptr_latch_mpw1_b
  wire :pte0_score_ptr_latch_scin, width: 2
  wire :pte0_score_ptr_latch_scout, width: 2
  wire :pte0_score_cl_offset_latch_delay_lclkr
  wire :pte0_score_cl_offset_latch_mpw1_b
  wire :pte0_score_cl_offset_latch_scin, width: 3
  wire :pte0_score_cl_offset_latch_scout, width: 3
  wire :pte0_score_error_latch_delay_lclkr
  wire :pte0_score_error_latch_mpw1_b
  wire :pte0_score_error_latch_scin, width: 3
  wire :pte0_score_error_latch_scout, width: 3
  wire :pte0_score_qwbeat_latch_delay_lclkr
  wire :pte0_score_qwbeat_latch_mpw1_b
  wire :pte0_score_qwbeat_latch_scin, width: 4
  wire :pte0_score_qwbeat_latch_scout, width: 4
  wire :pte0_score_ibit_latch_delay_lclkr
  wire :pte0_score_ibit_latch_mpw1_b
  wire :pte0_score_ibit_latch_scin
  wire :pte0_score_ibit_latch_scout
  wire :pte0_score_pending_latch_delay_lclkr
  wire :pte0_score_pending_latch_mpw1_b
  wire :pte0_score_pending_latch_scin
  wire :pte0_score_pending_latch_scout
  wire :pte0_score_dataval_latch_delay_lclkr
  wire :pte0_score_dataval_latch_mpw1_b
  wire :pte0_score_dataval_latch_scin
  wire :pte0_score_dataval_latch_scout
  wire :pte1_seq_latch_delay_lclkr
  wire :pte1_seq_latch_mpw1_b
  wire :pte1_seq_latch_scin, width: 3
  wire :pte1_seq_latch_scout, width: 3
  wire :pte1_score_ptr_latch_delay_lclkr
  wire :pte1_score_ptr_latch_mpw1_b
  wire :pte1_score_ptr_latch_scin, width: 2
  wire :pte1_score_ptr_latch_scout, width: 2
  wire :pte1_score_cl_offset_latch_delay_lclkr
  wire :pte1_score_cl_offset_latch_mpw1_b
  wire :pte1_score_cl_offset_latch_scin, width: 3
  wire :pte1_score_cl_offset_latch_scout, width: 3
  wire :pte1_score_error_latch_delay_lclkr
  wire :pte1_score_error_latch_mpw1_b
  wire :pte1_score_error_latch_scin, width: 3
  wire :pte1_score_error_latch_scout, width: 3
  wire :pte1_score_qwbeat_latch_delay_lclkr
  wire :pte1_score_qwbeat_latch_mpw1_b
  wire :pte1_score_qwbeat_latch_scin, width: 4
  wire :pte1_score_qwbeat_latch_scout, width: 4
  wire :pte1_score_ibit_latch_delay_lclkr
  wire :pte1_score_ibit_latch_mpw1_b
  wire :pte1_score_ibit_latch_scin
  wire :pte1_score_ibit_latch_scout
  wire :pte1_score_pending_latch_delay_lclkr
  wire :pte1_score_pending_latch_mpw1_b
  wire :pte1_score_pending_latch_scin
  wire :pte1_score_pending_latch_scout
  wire :pte1_score_dataval_latch_delay_lclkr
  wire :pte1_score_dataval_latch_mpw1_b
  wire :pte1_score_dataval_latch_scin
  wire :pte1_score_dataval_latch_scout
  wire :pte_load_ptr_latch_delay_lclkr
  wire :pte_load_ptr_latch_mpw1_b
  wire :pte_load_ptr_latch_scin
  wire :pte_load_ptr_latch_scout
  wire :ptereload_ptr_latch_delay_lclkr
  wire :ptereload_ptr_latch_mpw1_b
  wire :ptereload_ptr_latch_scin
  wire :ptereload_ptr_latch_scout
  wire :reld_core_tag_tm1_latch_delay_lclkr
  wire :reld_core_tag_tm1_latch_mpw1_b
  wire :reld_core_tag_tm1_latch_scin, width: 5
  wire :reld_core_tag_tm1_latch_scout, width: 5
  wire :reld_qw_tm1_latch_delay_lclkr
  wire :reld_qw_tm1_latch_mpw1_b
  wire :reld_qw_tm1_latch_scin, width: 2
  wire :reld_qw_tm1_latch_scout, width: 2
  wire :reld_crit_qw_tm1_latch_delay_lclkr
  wire :reld_crit_qw_tm1_latch_mpw1_b
  wire :reld_crit_qw_tm1_latch_scin
  wire :reld_crit_qw_tm1_latch_scout
  wire :reld_ditc_tm1_latch_delay_lclkr
  wire :reld_ditc_tm1_latch_mpw1_b
  wire :reld_ditc_tm1_latch_scin
  wire :reld_ditc_tm1_latch_scout
  wire :reld_data_vld_tm1_latch_delay_lclkr
  wire :reld_data_vld_tm1_latch_mpw1_b
  wire :reld_data_vld_tm1_latch_scin
  wire :reld_data_vld_tm1_latch_scout
  wire :reld_core_tag_t_latch_delay_lclkr
  wire :reld_core_tag_t_latch_mpw1_b
  wire :reld_core_tag_t_latch_scin, width: 5
  wire :reld_core_tag_t_latch_scout, width: 5
  wire :reld_qw_t_latch_delay_lclkr
  wire :reld_qw_t_latch_mpw1_b
  wire :reld_qw_t_latch_scin, width: 2
  wire :reld_qw_t_latch_scout, width: 2
  wire :reld_crit_qw_t_latch_delay_lclkr
  wire :reld_crit_qw_t_latch_mpw1_b
  wire :reld_crit_qw_t_latch_scin
  wire :reld_crit_qw_t_latch_scout
  wire :reld_ditc_t_latch_delay_lclkr
  wire :reld_ditc_t_latch_mpw1_b
  wire :reld_ditc_t_latch_scin
  wire :reld_ditc_t_latch_scout
  wire :reld_data_vld_t_latch_delay_lclkr
  wire :reld_data_vld_t_latch_mpw1_b
  wire :reld_data_vld_t_latch_scin
  wire :reld_data_vld_t_latch_scout
  wire :reld_core_tag_tp1_latch_delay_lclkr
  wire :reld_core_tag_tp1_latch_mpw1_b
  wire :reld_core_tag_tp1_latch_scin, width: 5
  wire :reld_core_tag_tp1_latch_scout, width: 5
  wire :reld_qw_tp1_latch_delay_lclkr
  wire :reld_qw_tp1_latch_mpw1_b
  wire :reld_qw_tp1_latch_scin, width: 2
  wire :reld_qw_tp1_latch_scout, width: 2
  wire :reld_crit_qw_tp1_latch_delay_lclkr
  wire :reld_crit_qw_tp1_latch_mpw1_b
  wire :reld_crit_qw_tp1_latch_scin
  wire :reld_crit_qw_tp1_latch_scout
  wire :reld_ditc_tp1_latch_delay_lclkr
  wire :reld_ditc_tp1_latch_mpw1_b
  wire :reld_ditc_tp1_latch_scin
  wire :reld_ditc_tp1_latch_scout
  wire :reld_data_vld_tp1_latch_delay_lclkr
  wire :reld_data_vld_tp1_latch_mpw1_b
  wire :reld_data_vld_tp1_latch_scin
  wire :reld_data_vld_tp1_latch_scout
  wire :reld_data_tp1_latch_delay_lclkr
  wire :reld_data_tp1_latch_mpw1_b
  wire :reld_data_tp1_latch_scin, width: 128
  wire :reld_data_tp1_latch_scout, width: 128
  wire :reld_core_tag_tp2_latch_delay_lclkr
  wire :reld_core_tag_tp2_latch_mpw1_b
  wire :reld_core_tag_tp2_latch_scin, width: 5
  wire :reld_core_tag_tp2_latch_scout, width: 5
  wire :reld_qw_tp2_latch_delay_lclkr
  wire :reld_qw_tp2_latch_mpw1_b
  wire :reld_qw_tp2_latch_scin, width: 2
  wire :reld_qw_tp2_latch_scout, width: 2
  wire :reld_crit_qw_tp2_latch_delay_lclkr
  wire :reld_crit_qw_tp2_latch_mpw1_b
  wire :reld_crit_qw_tp2_latch_scin
  wire :reld_crit_qw_tp2_latch_scout
  wire :reld_ditc_tp2_latch_delay_lclkr
  wire :reld_ditc_tp2_latch_mpw1_b
  wire :reld_ditc_tp2_latch_scin
  wire :reld_ditc_tp2_latch_scout
  wire :reld_data_vld_tp2_latch_delay_lclkr
  wire :reld_data_vld_tp2_latch_mpw1_b
  wire :reld_data_vld_tp2_latch_scin
  wire :reld_data_vld_tp2_latch_scout
  wire :reld_data_tp2_latch_delay_lclkr
  wire :reld_data_tp2_latch_mpw1_b
  wire :reld_data_tp2_latch_scin, width: 128
  wire :reld_data_tp2_latch_scout, width: 128
  wire :reld_ecc_err_tp2_latch_delay_lclkr
  wire :reld_ecc_err_tp2_latch_mpw1_b
  wire :reld_ecc_err_tp2_latch_scin
  wire :reld_ecc_err_tp2_latch_scout
  wire :reld_ecc_err_ue_tp2_latch_delay_lclkr
  wire :reld_ecc_err_ue_tp2_latch_mpw1_b
  wire :reld_ecc_err_ue_tp2_latch_scin
  wire :reld_ecc_err_ue_tp2_latch_scout
  wire :pte0_reld_data_tp3_latch_delay_lclkr
  wire :pte0_reld_data_tp3_latch_mpw1_b
  wire :pte0_reld_data_tp3_latch_scin, width: 64
  wire :pte0_reld_data_tp3_latch_scout, width: 64
  wire :pte1_reld_data_tp3_latch_delay_lclkr
  wire :pte1_reld_data_tp3_latch_mpw1_b
  wire :pte1_reld_data_tp3_latch_scin, width: 64
  wire :pte1_reld_data_tp3_latch_scout, width: 64
  wire :htw_tag3_latch_act
  wire :htw_tag3_latch_delay_lclkr
  wire :htw_tag3_latch_mpw1_b
  wire :htw_tag3_latch_scin, width: 122
  wire :htw_tag3_latch_scout, width: 122
  wire :htw_tag4_clr_resv_latch_act
  wire :htw_tag4_clr_resv_latch_delay_lclkr
  wire :htw_tag4_clr_resv_latch_mpw1_b
  wire :htw_tag4_clr_resv_latch_scin, width: 4
  wire :htw_tag4_clr_resv_latch_scout, width: 4
  wire :htw_tag5_clr_resv_latch_act
  wire :htw_tag5_clr_resv_latch_delay_lclkr
  wire :htw_tag5_clr_resv_latch_mpw1_b
  wire :htw_tag5_clr_resv_latch_scin, width: 4
  wire :htw_tag5_clr_resv_latch_scout, width: 4
  wire :spare_b_latch_delay_lclkr
  wire :spare_b_latch_mpw1_b
  wire :spare_b_latch_scin, width: 16
  wire :spare_b_latch_scout, width: 16
  wire :perv_2to1_reg_din, width: 3
  wire :perv_2to1_reg_q, width: 3
  wire :perv_1to0_reg_din, width: 3
  wire :perv_1to0_reg_q, width: 3
  wire :tlb_htw_req0_tag_d_15_0, width: 16
  wire :tlb_htw_req0_tag_d_16_16
  wire :tlb_htw_req0_tag_d_17_17
  wire :tlb_htw_req0_tag_d_121_18, width: 104
  wire :tlb_htw_req1_tag_d_15_0, width: 16
  wire :tlb_htw_req1_tag_d_16_16
  wire :tlb_htw_req1_tag_d_17_17
  wire :tlb_htw_req1_tag_d_121_18, width: 104
  wire :tlb_htw_req2_tag_d_15_0, width: 16
  wire :tlb_htw_req2_tag_d_16_16
  wire :tlb_htw_req2_tag_d_17_17
  wire :tlb_htw_req2_tag_d_121_18, width: 104
  wire :tlb_htw_req3_tag_d_15_0, width: 16
  wire :tlb_htw_req3_tag_d_16_16
  wire :tlb_htw_req3_tag_d_17_17
  wire :tlb_htw_req3_tag_d_121_18, width: 104
  wire :htw_tag3_d_43_0, width: 44
  wire :htw_tag3_d_45_44, width: 2
  wire :htw_tag3_d_47_46, width: 2
  wire :htw_tag3_d_121_48, width: 74
  wire :htw_tag3_clr_resv_term2_0_0
  wire :htw_tag3_clr_resv_term2_1_1
  wire :htw_tag3_clr_resv_term2_2_2
  wire :htw_tag3_clr_resv_term2_3_3
  wire :htw_tag3_clr_resv_term4_0_0
  wire :htw_tag3_clr_resv_term4_1_1
  wire :htw_tag3_clr_resv_term4_2_2
  wire :htw_tag3_clr_resv_term4_3_3
  wire :htw_tag3_clr_resv_term5_0_0
  wire :htw_tag3_clr_resv_term5_1_1
  wire :htw_tag3_clr_resv_term5_2_2
  wire :htw_tag3_clr_resv_term5_3_3
  wire :htw_tag3_clr_resv_term6_0_0
  wire :htw_tag3_clr_resv_term6_1_1
  wire :htw_tag3_clr_resv_term6_2_2
  wire :htw_tag3_clr_resv_term6_3_3
  wire :htw_tag3_clr_resv_term7_0_0
  wire :htw_tag3_clr_resv_term7_1_1
  wire :htw_tag3_clr_resv_term7_2_2
  wire :htw_tag3_clr_resv_term7_3_3
  wire :htw_tag3_clr_resv_term8_0_0
  wire :htw_tag3_clr_resv_term8_1_1
  wire :htw_tag3_clr_resv_term8_2_2
  wire :htw_tag3_clr_resv_term8_3_3
  wire :htw_tag3_clr_resv_term9_0_0
  wire :htw_tag3_clr_resv_term9_1_1
  wire :htw_tag3_clr_resv_term9_2_2
  wire :htw_tag3_clr_resv_term9_3_3
  wire :htw_tag3_clr_resv_term11_0_0
  wire :htw_tag3_clr_resv_term11_1_1
  wire :htw_tag3_clr_resv_term11_2_2
  wire :htw_tag3_clr_resv_term11_3_3
  wire :htw_tag4_clr_resv_d_0_0
  wire :htw_tag4_clr_resv_d_1_1
  wire :htw_tag4_clr_resv_d_2_2
  wire :htw_tag4_clr_resv_d_3_3
  wire :pte0_score_qwbeat_d_0_0
  wire :pte0_score_qwbeat_d_1_1
  wire :pte0_score_qwbeat_d_2_2
  wire :pte0_score_qwbeat_d_3_3
  wire :pte0_score_error_d_0_0
  wire :pte0_score_error_d_1_1
  wire :pte0_score_error_d_2_2
  wire :pte1_score_qwbeat_d_0_0
  wire :pte1_score_qwbeat_d_1_1
  wire :pte1_score_qwbeat_d_2_2
  wire :pte1_score_qwbeat_d_3_3
  wire :pte1_score_error_d_0_0
  wire :pte1_score_error_d_1_1
  wire :pte1_score_error_d_2_2
  wire :htw_dbg_lsu_thdid_0_0
  wire :htw_dbg_lsu_thdid_1_1
  wire :unused_dc_5_2, width: 4
  wire :unused_dc_6_6
  wire :unused_dc_7_7
  wire :unused_dc_8_8
  wire :unused_dc_9_9
  wire :unused_dc_10_10
  wire :unused_dc_11_11
  wire :unused_dc_12_12
  wire :unused_dc_13_13
  wire :unused_dc_14_14
  wire :unused_dc_20_20
  wire :unused_dc_21_21
  wire :ac_func_scan_out_0_0
  wire :ac_func_scan_out_1_1

  instance :tlb_htw_req0_valid_latch, TriRlmlatchP
  port :vdd => [:tlb_htw_req0_valid_latch, :vd]
  port :gnd => [:tlb_htw_req0_valid_latch, :gd]
  port :clk => [:tlb_htw_req0_valid_latch, :clk]
  port :rst => [:tlb_htw_req0_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_htw_req0_valid_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req0_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req0_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req0_valid_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req0_valid_latch, :sg]
  port :tlb_htw_req0_valid_latch_delay_lclkr => [:tlb_htw_req0_valid_latch, :delay_lclkr]
  port :tlb_htw_req0_valid_latch_mpw1_b => [:tlb_htw_req0_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req0_valid_latch, :mpw2_b]
  port :tlb_htw_req0_valid_latch_scin => [:tlb_htw_req0_valid_latch, :scin]
  port :tlb_htw_req0_valid_d => [:tlb_htw_req0_valid_latch, :din]
  port [:tlb_htw_req0_valid_latch, :scout] => :tlb_htw_req0_valid_latch_scout
  port [:tlb_htw_req0_valid_latch, :dout] => :tlb_htw_req0_valid_q

  instance :tlb_htw_req0_pending_latch, TriRlmlatchP
  port :vdd => [:tlb_htw_req0_pending_latch, :vd]
  port :gnd => [:tlb_htw_req0_pending_latch, :gd]
  port :clk => [:tlb_htw_req0_pending_latch, :clk]
  port :rst => [:tlb_htw_req0_pending_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_htw_req0_pending_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req0_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req0_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req0_pending_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req0_pending_latch, :sg]
  port :tlb_htw_req0_pending_latch_delay_lclkr => [:tlb_htw_req0_pending_latch, :delay_lclkr]
  port :tlb_htw_req0_pending_latch_mpw1_b => [:tlb_htw_req0_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req0_pending_latch, :mpw2_b]
  port :tlb_htw_req0_pending_latch_scin => [:tlb_htw_req0_pending_latch, :scin]
  port :tlb_htw_req0_pending_d => [:tlb_htw_req0_pending_latch, :din]
  port [:tlb_htw_req0_pending_latch, :scout] => :tlb_htw_req0_pending_latch_scout
  port [:tlb_htw_req0_pending_latch, :dout] => :tlb_htw_req0_pending_q

  instance :tlb_htw_req0_tag_latch, TriRlmregP87
  port :vdd => [:tlb_htw_req0_tag_latch, :vd]
  port :gnd => [:tlb_htw_req0_tag_latch, :gd]
  port :clk => [:tlb_htw_req0_tag_latch, :clk]
  port :rst => [:tlb_htw_req0_tag_latch, :rst]
  port :tlb_htw_req0_tag_act => [:tlb_htw_req0_tag_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req0_tag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req0_tag_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req0_tag_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req0_tag_latch, :sg]
  port :tlb_htw_req0_tag_latch_delay_lclkr => [:tlb_htw_req0_tag_latch, :delay_lclkr]
  port :tlb_htw_req0_tag_latch_mpw1_b => [:tlb_htw_req0_tag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req0_tag_latch, :mpw2_b]
  port :tlb_htw_req0_tag_latch_scin => [:tlb_htw_req0_tag_latch, :scin]
  port :tlb_htw_req0_tag_d => [:tlb_htw_req0_tag_latch, :din]
  port [:tlb_htw_req0_tag_latch, :scout] => :tlb_htw_req0_tag_latch_scout
  port [:tlb_htw_req0_tag_latch, :dout] => :tlb_htw_req0_tag_q

  instance :tlb_htw_req0_way_latch, TriRlmregP97
  port :vdd => [:tlb_htw_req0_way_latch, :vd]
  port :gnd => [:tlb_htw_req0_way_latch, :gd]
  port :clk => [:tlb_htw_req0_way_latch, :clk]
  port :rst => [:tlb_htw_req0_way_latch, :rst]
  port :tlb_htw_req0_way_latch_act => [:tlb_htw_req0_way_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req0_way_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req0_way_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req0_way_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req0_way_latch, :sg]
  port :tlb_htw_req0_way_latch_delay_lclkr => [:tlb_htw_req0_way_latch, :delay_lclkr]
  port :tlb_htw_req0_way_latch_mpw1_b => [:tlb_htw_req0_way_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req0_way_latch, :mpw2_b]
  port :tlb_htw_req0_way_latch_scin => [:tlb_htw_req0_way_latch, :scin]
  port :tlb_htw_req0_way_d => [:tlb_htw_req0_way_latch, :din]
  port [:tlb_htw_req0_way_latch, :scout] => :tlb_htw_req0_way_latch_scout
  port [:tlb_htw_req0_way_latch, :dout] => :tlb_htw_req0_way_q

  instance :tlb_htw_req1_valid_latch, TriRlmlatchP
  port :vdd => [:tlb_htw_req1_valid_latch, :vd]
  port :gnd => [:tlb_htw_req1_valid_latch, :gd]
  port :clk => [:tlb_htw_req1_valid_latch, :clk]
  port :rst => [:tlb_htw_req1_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_htw_req1_valid_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req1_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req1_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req1_valid_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req1_valid_latch, :sg]
  port :tlb_htw_req1_valid_latch_delay_lclkr => [:tlb_htw_req1_valid_latch, :delay_lclkr]
  port :tlb_htw_req1_valid_latch_mpw1_b => [:tlb_htw_req1_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req1_valid_latch, :mpw2_b]
  port :tlb_htw_req1_valid_latch_scin => [:tlb_htw_req1_valid_latch, :scin]
  port :tlb_htw_req1_valid_d => [:tlb_htw_req1_valid_latch, :din]
  port [:tlb_htw_req1_valid_latch, :scout] => :tlb_htw_req1_valid_latch_scout
  port [:tlb_htw_req1_valid_latch, :dout] => :tlb_htw_req1_valid_q

  instance :tlb_htw_req1_pending_latch, TriRlmlatchP
  port :vdd => [:tlb_htw_req1_pending_latch, :vd]
  port :gnd => [:tlb_htw_req1_pending_latch, :gd]
  port :clk => [:tlb_htw_req1_pending_latch, :clk]
  port :rst => [:tlb_htw_req1_pending_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_htw_req1_pending_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req1_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req1_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req1_pending_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req1_pending_latch, :sg]
  port :tlb_htw_req1_pending_latch_delay_lclkr => [:tlb_htw_req1_pending_latch, :delay_lclkr]
  port :tlb_htw_req1_pending_latch_mpw1_b => [:tlb_htw_req1_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req1_pending_latch, :mpw2_b]
  port :tlb_htw_req1_pending_latch_scin => [:tlb_htw_req1_pending_latch, :scin]
  port :tlb_htw_req1_pending_d => [:tlb_htw_req1_pending_latch, :din]
  port [:tlb_htw_req1_pending_latch, :scout] => :tlb_htw_req1_pending_latch_scout
  port [:tlb_htw_req1_pending_latch, :dout] => :tlb_htw_req1_pending_q

  instance :tlb_htw_req1_tag_latch, TriRlmregP87
  port :vdd => [:tlb_htw_req1_tag_latch, :vd]
  port :gnd => [:tlb_htw_req1_tag_latch, :gd]
  port :clk => [:tlb_htw_req1_tag_latch, :clk]
  port :rst => [:tlb_htw_req1_tag_latch, :rst]
  port :tlb_htw_req1_tag_act => [:tlb_htw_req1_tag_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req1_tag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req1_tag_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req1_tag_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req1_tag_latch, :sg]
  port :tlb_htw_req1_tag_latch_delay_lclkr => [:tlb_htw_req1_tag_latch, :delay_lclkr]
  port :tlb_htw_req1_tag_latch_mpw1_b => [:tlb_htw_req1_tag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req1_tag_latch, :mpw2_b]
  port :tlb_htw_req1_tag_latch_scin => [:tlb_htw_req1_tag_latch, :scin]
  port :tlb_htw_req1_tag_d => [:tlb_htw_req1_tag_latch, :din]
  port [:tlb_htw_req1_tag_latch, :scout] => :tlb_htw_req1_tag_latch_scout
  port [:tlb_htw_req1_tag_latch, :dout] => :tlb_htw_req1_tag_q

  instance :tlb_htw_req1_way_latch, TriRlmregP97
  port :vdd => [:tlb_htw_req1_way_latch, :vd]
  port :gnd => [:tlb_htw_req1_way_latch, :gd]
  port :clk => [:tlb_htw_req1_way_latch, :clk]
  port :rst => [:tlb_htw_req1_way_latch, :rst]
  port :tlb_htw_req1_way_latch_act => [:tlb_htw_req1_way_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req1_way_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req1_way_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req1_way_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req1_way_latch, :sg]
  port :tlb_htw_req1_way_latch_delay_lclkr => [:tlb_htw_req1_way_latch, :delay_lclkr]
  port :tlb_htw_req1_way_latch_mpw1_b => [:tlb_htw_req1_way_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req1_way_latch, :mpw2_b]
  port :tlb_htw_req1_way_latch_scin => [:tlb_htw_req1_way_latch, :scin]
  port :tlb_htw_req1_way_d => [:tlb_htw_req1_way_latch, :din]
  port [:tlb_htw_req1_way_latch, :scout] => :tlb_htw_req1_way_latch_scout
  port [:tlb_htw_req1_way_latch, :dout] => :tlb_htw_req1_way_q

  instance :tlb_htw_req2_valid_latch, TriRlmlatchP
  port :vdd => [:tlb_htw_req2_valid_latch, :vd]
  port :gnd => [:tlb_htw_req2_valid_latch, :gd]
  port :clk => [:tlb_htw_req2_valid_latch, :clk]
  port :rst => [:tlb_htw_req2_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_htw_req2_valid_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req2_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req2_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req2_valid_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req2_valid_latch, :sg]
  port :tlb_htw_req2_valid_latch_delay_lclkr => [:tlb_htw_req2_valid_latch, :delay_lclkr]
  port :tlb_htw_req2_valid_latch_mpw1_b => [:tlb_htw_req2_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req2_valid_latch, :mpw2_b]
  port :tlb_htw_req2_valid_latch_scin => [:tlb_htw_req2_valid_latch, :scin]
  port :tlb_htw_req2_valid_d => [:tlb_htw_req2_valid_latch, :din]
  port [:tlb_htw_req2_valid_latch, :scout] => :tlb_htw_req2_valid_latch_scout
  port [:tlb_htw_req2_valid_latch, :dout] => :tlb_htw_req2_valid_q

  instance :tlb_htw_req2_pending_latch, TriRlmlatchP
  port :vdd => [:tlb_htw_req2_pending_latch, :vd]
  port :gnd => [:tlb_htw_req2_pending_latch, :gd]
  port :clk => [:tlb_htw_req2_pending_latch, :clk]
  port :rst => [:tlb_htw_req2_pending_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_htw_req2_pending_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req2_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req2_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req2_pending_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req2_pending_latch, :sg]
  port :tlb_htw_req2_pending_latch_delay_lclkr => [:tlb_htw_req2_pending_latch, :delay_lclkr]
  port :tlb_htw_req2_pending_latch_mpw1_b => [:tlb_htw_req2_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req2_pending_latch, :mpw2_b]
  port :tlb_htw_req2_pending_latch_scin => [:tlb_htw_req2_pending_latch, :scin]
  port :tlb_htw_req2_pending_d => [:tlb_htw_req2_pending_latch, :din]
  port [:tlb_htw_req2_pending_latch, :scout] => :tlb_htw_req2_pending_latch_scout
  port [:tlb_htw_req2_pending_latch, :dout] => :tlb_htw_req2_pending_q

  instance :tlb_htw_req2_tag_latch, TriRlmregP87
  port :vdd => [:tlb_htw_req2_tag_latch, :vd]
  port :gnd => [:tlb_htw_req2_tag_latch, :gd]
  port :clk => [:tlb_htw_req2_tag_latch, :clk]
  port :rst => [:tlb_htw_req2_tag_latch, :rst]
  port :tlb_htw_req2_tag_act => [:tlb_htw_req2_tag_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req2_tag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req2_tag_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req2_tag_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req2_tag_latch, :sg]
  port :tlb_htw_req2_tag_latch_delay_lclkr => [:tlb_htw_req2_tag_latch, :delay_lclkr]
  port :tlb_htw_req2_tag_latch_mpw1_b => [:tlb_htw_req2_tag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req2_tag_latch, :mpw2_b]
  port :tlb_htw_req2_tag_latch_scin => [:tlb_htw_req2_tag_latch, :scin]
  port :tlb_htw_req2_tag_d => [:tlb_htw_req2_tag_latch, :din]
  port [:tlb_htw_req2_tag_latch, :scout] => :tlb_htw_req2_tag_latch_scout
  port [:tlb_htw_req2_tag_latch, :dout] => :tlb_htw_req2_tag_q

  instance :tlb_htw_req2_way_latch, TriRlmregP97
  port :vdd => [:tlb_htw_req2_way_latch, :vd]
  port :gnd => [:tlb_htw_req2_way_latch, :gd]
  port :clk => [:tlb_htw_req2_way_latch, :clk]
  port :rst => [:tlb_htw_req2_way_latch, :rst]
  port :tlb_htw_req2_way_latch_act => [:tlb_htw_req2_way_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req2_way_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req2_way_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req2_way_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req2_way_latch, :sg]
  port :tlb_htw_req2_way_latch_delay_lclkr => [:tlb_htw_req2_way_latch, :delay_lclkr]
  port :tlb_htw_req2_way_latch_mpw1_b => [:tlb_htw_req2_way_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req2_way_latch, :mpw2_b]
  port :tlb_htw_req2_way_latch_scin => [:tlb_htw_req2_way_latch, :scin]
  port :tlb_htw_req2_way_d => [:tlb_htw_req2_way_latch, :din]
  port [:tlb_htw_req2_way_latch, :scout] => :tlb_htw_req2_way_latch_scout
  port [:tlb_htw_req2_way_latch, :dout] => :tlb_htw_req2_way_q

  instance :tlb_htw_req3_valid_latch, TriRlmlatchP
  port :vdd => [:tlb_htw_req3_valid_latch, :vd]
  port :gnd => [:tlb_htw_req3_valid_latch, :gd]
  port :clk => [:tlb_htw_req3_valid_latch, :clk]
  port :rst => [:tlb_htw_req3_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_htw_req3_valid_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req3_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req3_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req3_valid_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req3_valid_latch, :sg]
  port :tlb_htw_req3_valid_latch_delay_lclkr => [:tlb_htw_req3_valid_latch, :delay_lclkr]
  port :tlb_htw_req3_valid_latch_mpw1_b => [:tlb_htw_req3_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req3_valid_latch, :mpw2_b]
  port :tlb_htw_req3_valid_latch_scin => [:tlb_htw_req3_valid_latch, :scin]
  port :tlb_htw_req3_valid_d => [:tlb_htw_req3_valid_latch, :din]
  port [:tlb_htw_req3_valid_latch, :scout] => :tlb_htw_req3_valid_latch_scout
  port [:tlb_htw_req3_valid_latch, :dout] => :tlb_htw_req3_valid_q

  instance :tlb_htw_req3_pending_latch, TriRlmlatchP
  port :vdd => [:tlb_htw_req3_pending_latch, :vd]
  port :gnd => [:tlb_htw_req3_pending_latch, :gd]
  port :clk => [:tlb_htw_req3_pending_latch, :clk]
  port :rst => [:tlb_htw_req3_pending_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_htw_req3_pending_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req3_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req3_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req3_pending_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req3_pending_latch, :sg]
  port :tlb_htw_req3_pending_latch_delay_lclkr => [:tlb_htw_req3_pending_latch, :delay_lclkr]
  port :tlb_htw_req3_pending_latch_mpw1_b => [:tlb_htw_req3_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req3_pending_latch, :mpw2_b]
  port :tlb_htw_req3_pending_latch_scin => [:tlb_htw_req3_pending_latch, :scin]
  port :tlb_htw_req3_pending_d => [:tlb_htw_req3_pending_latch, :din]
  port [:tlb_htw_req3_pending_latch, :scout] => :tlb_htw_req3_pending_latch_scout
  port [:tlb_htw_req3_pending_latch, :dout] => :tlb_htw_req3_pending_q

  instance :tlb_htw_req3_tag_latch, TriRlmregP87
  port :vdd => [:tlb_htw_req3_tag_latch, :vd]
  port :gnd => [:tlb_htw_req3_tag_latch, :gd]
  port :clk => [:tlb_htw_req3_tag_latch, :clk]
  port :rst => [:tlb_htw_req3_tag_latch, :rst]
  port :tlb_htw_req3_tag_act => [:tlb_htw_req3_tag_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req3_tag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req3_tag_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req3_tag_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req3_tag_latch, :sg]
  port :tlb_htw_req3_tag_latch_delay_lclkr => [:tlb_htw_req3_tag_latch, :delay_lclkr]
  port :tlb_htw_req3_tag_latch_mpw1_b => [:tlb_htw_req3_tag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req3_tag_latch, :mpw2_b]
  port :tlb_htw_req3_tag_latch_scin => [:tlb_htw_req3_tag_latch, :scin]
  port :tlb_htw_req3_tag_d => [:tlb_htw_req3_tag_latch, :din]
  port [:tlb_htw_req3_tag_latch, :scout] => :tlb_htw_req3_tag_latch_scout
  port [:tlb_htw_req3_tag_latch, :dout] => :tlb_htw_req3_tag_q

  instance :tlb_htw_req3_way_latch, TriRlmregP97
  port :vdd => [:tlb_htw_req3_way_latch, :vd]
  port :gnd => [:tlb_htw_req3_way_latch, :gd]
  port :clk => [:tlb_htw_req3_way_latch, :clk]
  port :rst => [:tlb_htw_req3_way_latch, :rst]
  port :tlb_htw_req3_way_latch_act => [:tlb_htw_req3_way_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_htw_req3_way_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_htw_req3_way_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_htw_req3_way_latch, :d_mode]
  port :pc_sg_0 => [:tlb_htw_req3_way_latch, :sg]
  port :tlb_htw_req3_way_latch_delay_lclkr => [:tlb_htw_req3_way_latch, :delay_lclkr]
  port :tlb_htw_req3_way_latch_mpw1_b => [:tlb_htw_req3_way_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_htw_req3_way_latch, :mpw2_b]
  port :tlb_htw_req3_way_latch_scin => [:tlb_htw_req3_way_latch, :scin]
  port :tlb_htw_req3_way_d => [:tlb_htw_req3_way_latch, :din]
  port [:tlb_htw_req3_way_latch, :scout] => :tlb_htw_req3_way_latch_scout
  port [:tlb_htw_req3_way_latch, :dout] => :tlb_htw_req3_way_q

  instance :spare_a_latch, TriRlmregP47
  port :vdd => [:spare_a_latch, :vd]
  port :gnd => [:spare_a_latch, :gd]
  port :clk => [:spare_a_latch, :clk]
  port :rst => [:spare_a_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:spare_a_latch, :act]
  port :pc_func_slp_sl_force => [:spare_a_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spare_a_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_a_latch, :d_mode]
  port :pc_sg_0 => [:spare_a_latch, :sg]
  port :spare_a_latch_delay_lclkr => [:spare_a_latch, :delay_lclkr]
  port :spare_a_latch_mpw1_b => [:spare_a_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_a_latch, :mpw2_b]
  port :spare_a_latch_scin => [:spare_a_latch, :scin]
  port :spare_a_q => [:spare_a_latch, :din]
  port [:spare_a_latch, :scout] => :spare_a_latch_scout
  port [:spare_a_latch, :dout] => :spare_a_q

  instance :htw_seq_latch, TriRlmregP13
  port :vdd => [:htw_seq_latch, :vd]
  port :gnd => [:htw_seq_latch, :gd]
  port :clk => [:htw_seq_latch, :clk]
  port :rst => [:htw_seq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:htw_seq_latch, :act]
  port :pc_func_slp_sl_force => [:htw_seq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_seq_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_seq_latch, :d_mode]
  port :pc_sg_0 => [:htw_seq_latch, :sg]
  port :htw_seq_latch_delay_lclkr => [:htw_seq_latch, :delay_lclkr]
  port :htw_seq_latch_mpw1_b => [:htw_seq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_seq_latch, :mpw2_b]
  port :htw_seq_latch_scin => [:htw_seq_latch, :scin]
  port :htw_seq_d => [:htw_seq_latch, :din]
  port [:htw_seq_latch, :scout] => :htw_seq_latch_scout
  port [:htw_seq_latch, :dout] => :htw_seq_latch_dout

  instance :htw_inptr_latch, TriRlmregP13
  port :vdd => [:htw_inptr_latch, :vd]
  port :gnd => [:htw_inptr_latch, :gd]
  port :clk => [:htw_inptr_latch, :clk]
  port :rst => [:htw_inptr_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:htw_inptr_latch, :act]
  port :pc_func_slp_sl_force => [:htw_inptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_inptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_inptr_latch, :d_mode]
  port :pc_sg_0 => [:htw_inptr_latch, :sg]
  port :htw_inptr_latch_delay_lclkr => [:htw_inptr_latch, :delay_lclkr]
  port :htw_inptr_latch_mpw1_b => [:htw_inptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_inptr_latch, :mpw2_b]
  port :htw_inptr_latch_scin => [:htw_inptr_latch, :scin]
  port :htw_inptr_d => [:htw_inptr_latch, :din]
  port [:htw_inptr_latch, :scout] => :htw_inptr_latch_scout
  port [:htw_inptr_latch, :dout] => :htw_inptr_q

  instance :htw_lsuptr_latch, TriRlmregP13
  port :vdd => [:htw_lsuptr_latch, :vd]
  port :gnd => [:htw_lsuptr_latch, :gd]
  port :clk => [:htw_lsuptr_latch, :clk]
  port :rst => [:htw_lsuptr_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:htw_lsuptr_latch, :act]
  port :pc_func_slp_sl_force => [:htw_lsuptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_lsuptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_lsuptr_latch, :d_mode]
  port :pc_sg_0 => [:htw_lsuptr_latch, :sg]
  port :htw_lsuptr_latch_delay_lclkr => [:htw_lsuptr_latch, :delay_lclkr]
  port :htw_lsuptr_latch_mpw1_b => [:htw_lsuptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_lsuptr_latch, :mpw2_b]
  port :htw_lsuptr_latch_scin => [:htw_lsuptr_latch, :scin]
  port :htw_lsuptr_d => [:htw_lsuptr_latch, :din]
  port [:htw_lsuptr_latch, :scout] => :htw_lsuptr_latch_scout
  port [:htw_lsuptr_latch, :dout] => :htw_lsuptr_q

  instance :htw_lsu_ttype_latch, TriRlmregP13
  port :vdd => [:htw_lsu_ttype_latch, :vd]
  port :gnd => [:htw_lsu_ttype_latch, :gd]
  port :clk => [:htw_lsu_ttype_latch, :clk]
  port :rst => [:htw_lsu_ttype_latch, :rst]
  port :htw_lsu_act => [:htw_lsu_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:htw_lsu_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_lsu_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_lsu_ttype_latch, :d_mode]
  port :pc_sg_0 => [:htw_lsu_ttype_latch, :sg]
  port :htw_lsu_ttype_latch_delay_lclkr => [:htw_lsu_ttype_latch, :delay_lclkr]
  port :htw_lsu_ttype_latch_mpw1_b => [:htw_lsu_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_lsu_ttype_latch, :mpw2_b]
  port :htw_lsu_ttype_latch_scin => [:htw_lsu_ttype_latch, :scin]
  port :htw_lsu_ttype_d => [:htw_lsu_ttype_latch, :din]
  port [:htw_lsu_ttype_latch, :scout] => :htw_lsu_ttype_latch_scout
  port [:htw_lsu_ttype_latch, :dout] => :htw_lsu_ttype_q

  instance :htw_lsu_thdid_latch, TriRlmregP14
  port :vdd => [:htw_lsu_thdid_latch, :vd]
  port :gnd => [:htw_lsu_thdid_latch, :gd]
  port :clk => [:htw_lsu_thdid_latch, :clk]
  port :rst => [:htw_lsu_thdid_latch, :rst]
  port :htw_lsu_act => [:htw_lsu_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:htw_lsu_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_lsu_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_lsu_thdid_latch, :d_mode]
  port :pc_sg_0 => [:htw_lsu_thdid_latch, :sg]
  port :htw_lsu_thdid_latch_delay_lclkr => [:htw_lsu_thdid_latch, :delay_lclkr]
  port :htw_lsu_thdid_latch_mpw1_b => [:htw_lsu_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_lsu_thdid_latch, :mpw2_b]
  port :htw_lsu_thdid_latch_scin => [:htw_lsu_thdid_latch, :scin]
  port :htw_lsu_thdid_d => [:htw_lsu_thdid_latch, :din]
  port [:htw_lsu_thdid_latch, :scout] => :htw_lsu_thdid_latch_scout
  port [:htw_lsu_thdid_latch, :dout] => :htw_lsu_thdid_q

  instance :htw_lsu_wimge_latch, TriRlmregP19
  port :vdd => [:htw_lsu_wimge_latch, :vd]
  port :gnd => [:htw_lsu_wimge_latch, :gd]
  port :clk => [:htw_lsu_wimge_latch, :clk]
  port :rst => [:htw_lsu_wimge_latch, :rst]
  port :htw_lsu_act => [:htw_lsu_wimge_latch, :act]
  port :pc_func_slp_sl_force => [:htw_lsu_wimge_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_lsu_wimge_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_lsu_wimge_latch, :d_mode]
  port :pc_sg_0 => [:htw_lsu_wimge_latch, :sg]
  port :htw_lsu_wimge_latch_delay_lclkr => [:htw_lsu_wimge_latch, :delay_lclkr]
  port :htw_lsu_wimge_latch_mpw1_b => [:htw_lsu_wimge_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_lsu_wimge_latch, :mpw2_b]
  port :htw_lsu_wimge_latch_scin => [:htw_lsu_wimge_latch, :scin]
  port :htw_lsu_wimge_d => [:htw_lsu_wimge_latch, :din]
  port [:htw_lsu_wimge_latch, :scout] => :htw_lsu_wimge_latch_scout
  port [:htw_lsu_wimge_latch, :dout] => :htw_lsu_wimge_q

  instance :htw_lsu_u_latch, TriRlmregP14
  port :vdd => [:htw_lsu_u_latch, :vd]
  port :gnd => [:htw_lsu_u_latch, :gd]
  port :clk => [:htw_lsu_u_latch, :clk]
  port :rst => [:htw_lsu_u_latch, :rst]
  port :htw_lsu_act => [:htw_lsu_u_latch, :act]
  port :pc_func_slp_sl_force => [:htw_lsu_u_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_lsu_u_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_lsu_u_latch, :d_mode]
  port :pc_sg_0 => [:htw_lsu_u_latch, :sg]
  port :htw_lsu_u_latch_delay_lclkr => [:htw_lsu_u_latch, :delay_lclkr]
  port :htw_lsu_u_latch_mpw1_b => [:htw_lsu_u_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_lsu_u_latch, :mpw2_b]
  port :htw_lsu_u_latch_scin => [:htw_lsu_u_latch, :scin]
  port :htw_lsu_u_d => [:htw_lsu_u_latch, :din]
  port [:htw_lsu_u_latch, :scout] => :htw_lsu_u_latch_scout
  port [:htw_lsu_u_latch, :dout] => :htw_lsu_u_q

  instance :htw_lsu_addr_latch, TriRlmregP50
  port :vdd => [:htw_lsu_addr_latch, :vd]
  port :gnd => [:htw_lsu_addr_latch, :gd]
  port :clk => [:htw_lsu_addr_latch, :clk]
  port :rst => [:htw_lsu_addr_latch, :rst]
  port :htw_lsu_act => [:htw_lsu_addr_latch, :act]
  port :pc_func_slp_sl_force => [:htw_lsu_addr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_lsu_addr_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_lsu_addr_latch, :d_mode]
  port :pc_sg_0 => [:htw_lsu_addr_latch, :sg]
  port :htw_lsu_addr_latch_delay_lclkr => [:htw_lsu_addr_latch, :delay_lclkr]
  port :htw_lsu_addr_latch_mpw1_b => [:htw_lsu_addr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_lsu_addr_latch, :mpw2_b]
  port :htw_lsu_addr_latch_scin => [:htw_lsu_addr_latch, :scin]
  port :htw_lsu_addr_d => [:htw_lsu_addr_latch, :din]
  port [:htw_lsu_addr_latch, :scout] => :htw_lsu_addr_latch_scout
  port [:htw_lsu_addr_latch, :dout] => :htw_lsu_addr_q

  instance :pte0_seq_latch, TriRlmregP22
  port :vdd => [:pte0_seq_latch, :vd]
  port :gnd => [:pte0_seq_latch, :gd]
  port :clk => [:pte0_seq_latch, :clk]
  port :rst => [:pte0_seq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:pte0_seq_latch, :act]
  port :pc_func_slp_sl_force => [:pte0_seq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte0_seq_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte0_seq_latch, :d_mode]
  port :pc_sg_0 => [:pte0_seq_latch, :sg]
  port :pte0_seq_latch_delay_lclkr => [:pte0_seq_latch, :delay_lclkr]
  port :pte0_seq_latch_mpw1_b => [:pte0_seq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte0_seq_latch, :mpw2_b]
  port :pte0_seq_latch_scin => [:pte0_seq_latch, :scin]
  port :pte0_seq_d => [:pte0_seq_latch, :din]
  port [:pte0_seq_latch, :scout] => :pte0_seq_latch_scout
  port [:pte0_seq_latch, :dout] => :pte0_seq_q

  instance :pte0_score_ptr_latch, TriRlmregP13
  port :vdd => [:pte0_score_ptr_latch, :vd]
  port :gnd => [:pte0_score_ptr_latch, :gd]
  port :clk => [:pte0_score_ptr_latch, :clk]
  port :rst => [:pte0_score_ptr_latch, :rst]
  port :pte0_score_act => [:pte0_score_ptr_latch, :act]
  port :pc_func_slp_sl_force => [:pte0_score_ptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte0_score_ptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte0_score_ptr_latch, :d_mode]
  port :pc_sg_0 => [:pte0_score_ptr_latch, :sg]
  port :pte0_score_ptr_latch_delay_lclkr => [:pte0_score_ptr_latch, :delay_lclkr]
  port :pte0_score_ptr_latch_mpw1_b => [:pte0_score_ptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte0_score_ptr_latch, :mpw2_b]
  port :pte0_score_ptr_latch_scin => [:pte0_score_ptr_latch, :scin]
  port :pte0_score_ptr_d => [:pte0_score_ptr_latch, :din]
  port [:pte0_score_ptr_latch, :scout] => :pte0_score_ptr_latch_scout
  port [:pte0_score_ptr_latch, :dout] => :pte0_score_ptr_q

  instance :pte0_score_cl_offset_latch, TriRlmregP22
  port :vdd => [:pte0_score_cl_offset_latch, :vd]
  port :gnd => [:pte0_score_cl_offset_latch, :gd]
  port :clk => [:pte0_score_cl_offset_latch, :clk]
  port :rst => [:pte0_score_cl_offset_latch, :rst]
  port :pte0_score_act => [:pte0_score_cl_offset_latch, :act]
  port :pc_func_slp_sl_force => [:pte0_score_cl_offset_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte0_score_cl_offset_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte0_score_cl_offset_latch, :d_mode]
  port :pc_sg_0 => [:pte0_score_cl_offset_latch, :sg]
  port :pte0_score_cl_offset_latch_delay_lclkr => [:pte0_score_cl_offset_latch, :delay_lclkr]
  port :pte0_score_cl_offset_latch_mpw1_b => [:pte0_score_cl_offset_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte0_score_cl_offset_latch, :mpw2_b]
  port :pte0_score_cl_offset_latch_scin => [:pte0_score_cl_offset_latch, :scin]
  port :pte0_score_cl_offset_d => [:pte0_score_cl_offset_latch, :din]
  port [:pte0_score_cl_offset_latch, :scout] => :pte0_score_cl_offset_latch_scout
  port [:pte0_score_cl_offset_latch, :dout] => :pte0_score_cl_offset_q

  instance :pte0_score_error_latch, TriRlmregP22
  port :vdd => [:pte0_score_error_latch, :vd]
  port :gnd => [:pte0_score_error_latch, :gd]
  port :clk => [:pte0_score_error_latch, :clk]
  port :rst => [:pte0_score_error_latch, :rst]
  port :pte0_score_act => [:pte0_score_error_latch, :act]
  port :pc_func_slp_sl_force => [:pte0_score_error_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte0_score_error_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte0_score_error_latch, :d_mode]
  port :pc_sg_0 => [:pte0_score_error_latch, :sg]
  port :pte0_score_error_latch_delay_lclkr => [:pte0_score_error_latch, :delay_lclkr]
  port :pte0_score_error_latch_mpw1_b => [:pte0_score_error_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte0_score_error_latch, :mpw2_b]
  port :pte0_score_error_latch_scin => [:pte0_score_error_latch, :scin]
  port :pte0_score_error_d => [:pte0_score_error_latch, :din]
  port [:pte0_score_error_latch, :scout] => :pte0_score_error_latch_scout
  port [:pte0_score_error_latch, :dout] => :pte0_score_error_q

  instance :pte0_score_qwbeat_latch, TriRlmregP14
  port :vdd => [:pte0_score_qwbeat_latch, :vd]
  port :gnd => [:pte0_score_qwbeat_latch, :gd]
  port :clk => [:pte0_score_qwbeat_latch, :clk]
  port :rst => [:pte0_score_qwbeat_latch, :rst]
  port :pte0_score_act => [:pte0_score_qwbeat_latch, :act]
  port :pc_func_slp_sl_force => [:pte0_score_qwbeat_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte0_score_qwbeat_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte0_score_qwbeat_latch, :d_mode]
  port :pc_sg_0 => [:pte0_score_qwbeat_latch, :sg]
  port :pte0_score_qwbeat_latch_delay_lclkr => [:pte0_score_qwbeat_latch, :delay_lclkr]
  port :pte0_score_qwbeat_latch_mpw1_b => [:pte0_score_qwbeat_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte0_score_qwbeat_latch, :mpw2_b]
  port :pte0_score_qwbeat_latch_scin => [:pte0_score_qwbeat_latch, :scin]
  port :pte0_score_qwbeat_d => [:pte0_score_qwbeat_latch, :din]
  port [:pte0_score_qwbeat_latch, :scout] => :pte0_score_qwbeat_latch_scout
  port [:pte0_score_qwbeat_latch, :dout] => :pte0_score_qwbeat_q

  instance :pte0_score_ibit_latch, TriRlmlatchP
  port :vdd => [:pte0_score_ibit_latch, :vd]
  port :gnd => [:pte0_score_ibit_latch, :gd]
  port :clk => [:pte0_score_ibit_latch, :clk]
  port :rst => [:pte0_score_ibit_latch, :rst]
  port :pte0_score_act => [:pte0_score_ibit_latch, :act]
  port :pc_func_slp_sl_force => [:pte0_score_ibit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte0_score_ibit_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte0_score_ibit_latch, :d_mode]
  port :pc_sg_0 => [:pte0_score_ibit_latch, :sg]
  port :pte0_score_ibit_latch_delay_lclkr => [:pte0_score_ibit_latch, :delay_lclkr]
  port :pte0_score_ibit_latch_mpw1_b => [:pte0_score_ibit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte0_score_ibit_latch, :mpw2_b]
  port :pte0_score_ibit_latch_scin => [:pte0_score_ibit_latch, :scin]
  port :pte0_score_ibit_d => [:pte0_score_ibit_latch, :din]
  port [:pte0_score_ibit_latch, :scout] => :pte0_score_ibit_latch_scout
  port [:pte0_score_ibit_latch, :dout] => :pte0_score_ibit_q

  instance :pte0_score_pending_latch, TriRlmlatchP
  port :vdd => [:pte0_score_pending_latch, :vd]
  port :gnd => [:pte0_score_pending_latch, :gd]
  port :clk => [:pte0_score_pending_latch, :clk]
  port :rst => [:pte0_score_pending_latch, :rst]
  port :pte0_score_act => [:pte0_score_pending_latch, :act]
  port :pc_func_slp_sl_force => [:pte0_score_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte0_score_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte0_score_pending_latch, :d_mode]
  port :pc_sg_0 => [:pte0_score_pending_latch, :sg]
  port :pte0_score_pending_latch_delay_lclkr => [:pte0_score_pending_latch, :delay_lclkr]
  port :pte0_score_pending_latch_mpw1_b => [:pte0_score_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte0_score_pending_latch, :mpw2_b]
  port :pte0_score_pending_latch_scin => [:pte0_score_pending_latch, :scin]
  port :pte0_score_pending_d => [:pte0_score_pending_latch, :din]
  port [:pte0_score_pending_latch, :scout] => :pte0_score_pending_latch_scout
  port [:pte0_score_pending_latch, :dout] => :pte0_score_pending_q

  instance :pte0_score_dataval_latch, TriRlmlatchP
  port :vdd => [:pte0_score_dataval_latch, :vd]
  port :gnd => [:pte0_score_dataval_latch, :gd]
  port :clk => [:pte0_score_dataval_latch, :clk]
  port :rst => [:pte0_score_dataval_latch, :rst]
  port :pte0_score_act => [:pte0_score_dataval_latch, :act]
  port :pc_func_slp_sl_force => [:pte0_score_dataval_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte0_score_dataval_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte0_score_dataval_latch, :d_mode]
  port :pc_sg_0 => [:pte0_score_dataval_latch, :sg]
  port :pte0_score_dataval_latch_delay_lclkr => [:pte0_score_dataval_latch, :delay_lclkr]
  port :pte0_score_dataval_latch_mpw1_b => [:pte0_score_dataval_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte0_score_dataval_latch, :mpw2_b]
  port :pte0_score_dataval_latch_scin => [:pte0_score_dataval_latch, :scin]
  port :pte0_score_dataval_d => [:pte0_score_dataval_latch, :din]
  port [:pte0_score_dataval_latch, :scout] => :pte0_score_dataval_latch_scout
  port [:pte0_score_dataval_latch, :dout] => :pte0_score_dataval_q

  instance :pte1_seq_latch, TriRlmregP22
  port :vdd => [:pte1_seq_latch, :vd]
  port :gnd => [:pte1_seq_latch, :gd]
  port :clk => [:pte1_seq_latch, :clk]
  port :rst => [:pte1_seq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:pte1_seq_latch, :act]
  port :pc_func_slp_sl_force => [:pte1_seq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte1_seq_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte1_seq_latch, :d_mode]
  port :pc_sg_0 => [:pte1_seq_latch, :sg]
  port :pte1_seq_latch_delay_lclkr => [:pte1_seq_latch, :delay_lclkr]
  port :pte1_seq_latch_mpw1_b => [:pte1_seq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte1_seq_latch, :mpw2_b]
  port :pte1_seq_latch_scin => [:pte1_seq_latch, :scin]
  port :pte1_seq_d => [:pte1_seq_latch, :din]
  port [:pte1_seq_latch, :scout] => :pte1_seq_latch_scout
  port [:pte1_seq_latch, :dout] => :pte1_seq_q

  instance :pte1_score_ptr_latch, TriRlmregP13
  port :vdd => [:pte1_score_ptr_latch, :vd]
  port :gnd => [:pte1_score_ptr_latch, :gd]
  port :clk => [:pte1_score_ptr_latch, :clk]
  port :rst => [:pte1_score_ptr_latch, :rst]
  port :pte1_score_act => [:pte1_score_ptr_latch, :act]
  port :pc_func_slp_sl_force => [:pte1_score_ptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte1_score_ptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte1_score_ptr_latch, :d_mode]
  port :pc_sg_0 => [:pte1_score_ptr_latch, :sg]
  port :pte1_score_ptr_latch_delay_lclkr => [:pte1_score_ptr_latch, :delay_lclkr]
  port :pte1_score_ptr_latch_mpw1_b => [:pte1_score_ptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte1_score_ptr_latch, :mpw2_b]
  port :pte1_score_ptr_latch_scin => [:pte1_score_ptr_latch, :scin]
  port :pte1_score_ptr_d => [:pte1_score_ptr_latch, :din]
  port [:pte1_score_ptr_latch, :scout] => :pte1_score_ptr_latch_scout
  port [:pte1_score_ptr_latch, :dout] => :pte1_score_ptr_q

  instance :pte1_score_cl_offset_latch, TriRlmregP22
  port :vdd => [:pte1_score_cl_offset_latch, :vd]
  port :gnd => [:pte1_score_cl_offset_latch, :gd]
  port :clk => [:pte1_score_cl_offset_latch, :clk]
  port :rst => [:pte1_score_cl_offset_latch, :rst]
  port :pte1_score_act => [:pte1_score_cl_offset_latch, :act]
  port :pc_func_slp_sl_force => [:pte1_score_cl_offset_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte1_score_cl_offset_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte1_score_cl_offset_latch, :d_mode]
  port :pc_sg_0 => [:pte1_score_cl_offset_latch, :sg]
  port :pte1_score_cl_offset_latch_delay_lclkr => [:pte1_score_cl_offset_latch, :delay_lclkr]
  port :pte1_score_cl_offset_latch_mpw1_b => [:pte1_score_cl_offset_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte1_score_cl_offset_latch, :mpw2_b]
  port :pte1_score_cl_offset_latch_scin => [:pte1_score_cl_offset_latch, :scin]
  port :pte1_score_cl_offset_d => [:pte1_score_cl_offset_latch, :din]
  port [:pte1_score_cl_offset_latch, :scout] => :pte1_score_cl_offset_latch_scout
  port [:pte1_score_cl_offset_latch, :dout] => :pte1_score_cl_offset_q

  instance :pte1_score_error_latch, TriRlmregP22
  port :vdd => [:pte1_score_error_latch, :vd]
  port :gnd => [:pte1_score_error_latch, :gd]
  port :clk => [:pte1_score_error_latch, :clk]
  port :rst => [:pte1_score_error_latch, :rst]
  port :pte1_score_act => [:pte1_score_error_latch, :act]
  port :pc_func_slp_sl_force => [:pte1_score_error_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte1_score_error_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte1_score_error_latch, :d_mode]
  port :pc_sg_0 => [:pte1_score_error_latch, :sg]
  port :pte1_score_error_latch_delay_lclkr => [:pte1_score_error_latch, :delay_lclkr]
  port :pte1_score_error_latch_mpw1_b => [:pte1_score_error_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte1_score_error_latch, :mpw2_b]
  port :pte1_score_error_latch_scin => [:pte1_score_error_latch, :scin]
  port :pte1_score_error_d => [:pte1_score_error_latch, :din]
  port [:pte1_score_error_latch, :scout] => :pte1_score_error_latch_scout
  port [:pte1_score_error_latch, :dout] => :pte1_score_error_q

  instance :pte1_score_qwbeat_latch, TriRlmregP14
  port :vdd => [:pte1_score_qwbeat_latch, :vd]
  port :gnd => [:pte1_score_qwbeat_latch, :gd]
  port :clk => [:pte1_score_qwbeat_latch, :clk]
  port :rst => [:pte1_score_qwbeat_latch, :rst]
  port :pte1_score_act => [:pte1_score_qwbeat_latch, :act]
  port :pc_func_slp_sl_force => [:pte1_score_qwbeat_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte1_score_qwbeat_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte1_score_qwbeat_latch, :d_mode]
  port :pc_sg_0 => [:pte1_score_qwbeat_latch, :sg]
  port :pte1_score_qwbeat_latch_delay_lclkr => [:pte1_score_qwbeat_latch, :delay_lclkr]
  port :pte1_score_qwbeat_latch_mpw1_b => [:pte1_score_qwbeat_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte1_score_qwbeat_latch, :mpw2_b]
  port :pte1_score_qwbeat_latch_scin => [:pte1_score_qwbeat_latch, :scin]
  port :pte1_score_qwbeat_d => [:pte1_score_qwbeat_latch, :din]
  port [:pte1_score_qwbeat_latch, :scout] => :pte1_score_qwbeat_latch_scout
  port [:pte1_score_qwbeat_latch, :dout] => :pte1_score_qwbeat_q

  instance :pte1_score_ibit_latch, TriRlmlatchP
  port :vdd => [:pte1_score_ibit_latch, :vd]
  port :gnd => [:pte1_score_ibit_latch, :gd]
  port :clk => [:pte1_score_ibit_latch, :clk]
  port :rst => [:pte1_score_ibit_latch, :rst]
  port :pte1_score_act => [:pte1_score_ibit_latch, :act]
  port :pc_func_slp_sl_force => [:pte1_score_ibit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte1_score_ibit_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte1_score_ibit_latch, :d_mode]
  port :pc_sg_0 => [:pte1_score_ibit_latch, :sg]
  port :pte1_score_ibit_latch_delay_lclkr => [:pte1_score_ibit_latch, :delay_lclkr]
  port :pte1_score_ibit_latch_mpw1_b => [:pte1_score_ibit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte1_score_ibit_latch, :mpw2_b]
  port :pte1_score_ibit_latch_scin => [:pte1_score_ibit_latch, :scin]
  port :pte1_score_ibit_d => [:pte1_score_ibit_latch, :din]
  port [:pte1_score_ibit_latch, :scout] => :pte1_score_ibit_latch_scout
  port [:pte1_score_ibit_latch, :dout] => :pte1_score_ibit_q

  instance :pte1_score_pending_latch, TriRlmlatchP
  port :vdd => [:pte1_score_pending_latch, :vd]
  port :gnd => [:pte1_score_pending_latch, :gd]
  port :clk => [:pte1_score_pending_latch, :clk]
  port :rst => [:pte1_score_pending_latch, :rst]
  port :pte1_score_act => [:pte1_score_pending_latch, :act]
  port :pc_func_slp_sl_force => [:pte1_score_pending_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte1_score_pending_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte1_score_pending_latch, :d_mode]
  port :pc_sg_0 => [:pte1_score_pending_latch, :sg]
  port :pte1_score_pending_latch_delay_lclkr => [:pte1_score_pending_latch, :delay_lclkr]
  port :pte1_score_pending_latch_mpw1_b => [:pte1_score_pending_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte1_score_pending_latch, :mpw2_b]
  port :pte1_score_pending_latch_scin => [:pte1_score_pending_latch, :scin]
  port :pte1_score_pending_d => [:pte1_score_pending_latch, :din]
  port [:pte1_score_pending_latch, :scout] => :pte1_score_pending_latch_scout
  port [:pte1_score_pending_latch, :dout] => :pte1_score_pending_q

  instance :pte1_score_dataval_latch, TriRlmlatchP
  port :vdd => [:pte1_score_dataval_latch, :vd]
  port :gnd => [:pte1_score_dataval_latch, :gd]
  port :clk => [:pte1_score_dataval_latch, :clk]
  port :rst => [:pte1_score_dataval_latch, :rst]
  port :pte1_score_act => [:pte1_score_dataval_latch, :act]
  port :pc_func_slp_sl_force => [:pte1_score_dataval_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte1_score_dataval_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte1_score_dataval_latch, :d_mode]
  port :pc_sg_0 => [:pte1_score_dataval_latch, :sg]
  port :pte1_score_dataval_latch_delay_lclkr => [:pte1_score_dataval_latch, :delay_lclkr]
  port :pte1_score_dataval_latch_mpw1_b => [:pte1_score_dataval_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte1_score_dataval_latch, :mpw2_b]
  port :pte1_score_dataval_latch_scin => [:pte1_score_dataval_latch, :scin]
  port :pte1_score_dataval_d => [:pte1_score_dataval_latch, :din]
  port [:pte1_score_dataval_latch, :scout] => :pte1_score_dataval_latch_scout
  port [:pte1_score_dataval_latch, :dout] => :pte1_score_dataval_q

  instance :pte_load_ptr_latch, TriRlmlatchP
  port :vdd => [:pte_load_ptr_latch, :vd]
  port :gnd => [:pte_load_ptr_latch, :gd]
  port :clk => [:pte_load_ptr_latch, :clk]
  port :rst => [:pte_load_ptr_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:pte_load_ptr_latch, :act]
  port :pc_func_slp_sl_force => [:pte_load_ptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte_load_ptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte_load_ptr_latch, :d_mode]
  port :pc_sg_0 => [:pte_load_ptr_latch, :sg]
  port :pte_load_ptr_latch_delay_lclkr => [:pte_load_ptr_latch, :delay_lclkr]
  port :pte_load_ptr_latch_mpw1_b => [:pte_load_ptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte_load_ptr_latch, :mpw2_b]
  port :pte_load_ptr_latch_scin => [:pte_load_ptr_latch, :scin]
  port :pte_load_ptr_d => [:pte_load_ptr_latch, :din]
  port [:pte_load_ptr_latch, :scout] => :pte_load_ptr_latch_scout
  port [:pte_load_ptr_latch, :dout] => :pte_load_ptr_q

  instance :ptereload_ptr_latch, TriRlmlatchP
  port :vdd => [:ptereload_ptr_latch, :vd]
  port :gnd => [:ptereload_ptr_latch, :gd]
  port :clk => [:ptereload_ptr_latch, :clk]
  port :rst => [:ptereload_ptr_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ptereload_ptr_latch, :act]
  port :pc_func_slp_sl_force => [:ptereload_ptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ptereload_ptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ptereload_ptr_latch, :d_mode]
  port :pc_sg_0 => [:ptereload_ptr_latch, :sg]
  port :ptereload_ptr_latch_delay_lclkr => [:ptereload_ptr_latch, :delay_lclkr]
  port :ptereload_ptr_latch_mpw1_b => [:ptereload_ptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ptereload_ptr_latch, :mpw2_b]
  port :ptereload_ptr_latch_scin => [:ptereload_ptr_latch, :scin]
  port :ptereload_ptr_d => [:ptereload_ptr_latch, :din]
  port [:ptereload_ptr_latch, :scout] => :ptereload_ptr_latch_scout
  port [:ptereload_ptr_latch, :dout] => :ptereload_ptr_q

  instance :reld_core_tag_tm1_latch, TriRlmregP19
  port :vdd => [:reld_core_tag_tm1_latch, :vd]
  port :gnd => [:reld_core_tag_tm1_latch, :gd]
  port :clk => [:reld_core_tag_tm1_latch, :clk]
  port :rst => [:reld_core_tag_tm1_latch, :rst]
  port :reld_act => [:reld_core_tag_tm1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_core_tag_tm1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_core_tag_tm1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_core_tag_tm1_latch, :d_mode]
  port :pc_sg_0 => [:reld_core_tag_tm1_latch, :sg]
  port :reld_core_tag_tm1_latch_delay_lclkr => [:reld_core_tag_tm1_latch, :delay_lclkr]
  port :reld_core_tag_tm1_latch_mpw1_b => [:reld_core_tag_tm1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_core_tag_tm1_latch, :mpw2_b]
  port :reld_core_tag_tm1_latch_scin => [:reld_core_tag_tm1_latch, :scin]
  port :reld_core_tag_tm1_d => [:reld_core_tag_tm1_latch, :din]
  port [:reld_core_tag_tm1_latch, :scout] => :reld_core_tag_tm1_latch_scout
  port [:reld_core_tag_tm1_latch, :dout] => :reld_core_tag_tm1_q

  instance :reld_qw_tm1_latch, TriRlmregP13
  port :vdd => [:reld_qw_tm1_latch, :vd]
  port :gnd => [:reld_qw_tm1_latch, :gd]
  port :clk => [:reld_qw_tm1_latch, :clk]
  port :rst => [:reld_qw_tm1_latch, :rst]
  port :reld_act => [:reld_qw_tm1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_qw_tm1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_qw_tm1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_qw_tm1_latch, :d_mode]
  port :pc_sg_0 => [:reld_qw_tm1_latch, :sg]
  port :reld_qw_tm1_latch_delay_lclkr => [:reld_qw_tm1_latch, :delay_lclkr]
  port :reld_qw_tm1_latch_mpw1_b => [:reld_qw_tm1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_qw_tm1_latch, :mpw2_b]
  port :reld_qw_tm1_latch_scin => [:reld_qw_tm1_latch, :scin]
  port :reld_qw_tm1_d => [:reld_qw_tm1_latch, :din]
  port [:reld_qw_tm1_latch, :scout] => :reld_qw_tm1_latch_scout
  port [:reld_qw_tm1_latch, :dout] => :reld_qw_tm1_q

  instance :reld_crit_qw_tm1_latch, TriRlmlatchP
  port :vdd => [:reld_crit_qw_tm1_latch, :vd]
  port :gnd => [:reld_crit_qw_tm1_latch, :gd]
  port :clk => [:reld_crit_qw_tm1_latch, :clk]
  port :rst => [:reld_crit_qw_tm1_latch, :rst]
  port :reld_act => [:reld_crit_qw_tm1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_crit_qw_tm1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_crit_qw_tm1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_crit_qw_tm1_latch, :d_mode]
  port :pc_sg_0 => [:reld_crit_qw_tm1_latch, :sg]
  port :reld_crit_qw_tm1_latch_delay_lclkr => [:reld_crit_qw_tm1_latch, :delay_lclkr]
  port :reld_crit_qw_tm1_latch_mpw1_b => [:reld_crit_qw_tm1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_crit_qw_tm1_latch, :mpw2_b]
  port :reld_crit_qw_tm1_latch_scin => [:reld_crit_qw_tm1_latch, :scin]
  port :reld_crit_qw_tm1_d => [:reld_crit_qw_tm1_latch, :din]
  port [:reld_crit_qw_tm1_latch, :scout] => :reld_crit_qw_tm1_latch_scout
  port [:reld_crit_qw_tm1_latch, :dout] => :reld_crit_qw_tm1_q

  instance :reld_ditc_tm1_latch, TriRlmlatchP
  port :vdd => [:reld_ditc_tm1_latch, :vd]
  port :gnd => [:reld_ditc_tm1_latch, :gd]
  port :clk => [:reld_ditc_tm1_latch, :clk]
  port :rst => [:reld_ditc_tm1_latch, :rst]
  port :reld_act => [:reld_ditc_tm1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_ditc_tm1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_ditc_tm1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_ditc_tm1_latch, :d_mode]
  port :pc_sg_0 => [:reld_ditc_tm1_latch, :sg]
  port :reld_ditc_tm1_latch_delay_lclkr => [:reld_ditc_tm1_latch, :delay_lclkr]
  port :reld_ditc_tm1_latch_mpw1_b => [:reld_ditc_tm1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_ditc_tm1_latch, :mpw2_b]
  port :reld_ditc_tm1_latch_scin => [:reld_ditc_tm1_latch, :scin]
  port :reld_ditc_tm1_d => [:reld_ditc_tm1_latch, :din]
  port [:reld_ditc_tm1_latch, :scout] => :reld_ditc_tm1_latch_scout
  port [:reld_ditc_tm1_latch, :dout] => :reld_ditc_tm1_q

  instance :reld_data_vld_tm1_latch, TriRlmlatchP
  port :vdd => [:reld_data_vld_tm1_latch, :vd]
  port :gnd => [:reld_data_vld_tm1_latch, :gd]
  port :clk => [:reld_data_vld_tm1_latch, :clk]
  port :rst => [:reld_data_vld_tm1_latch, :rst]
  port :reld_act => [:reld_data_vld_tm1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_data_vld_tm1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_data_vld_tm1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_data_vld_tm1_latch, :d_mode]
  port :pc_sg_0 => [:reld_data_vld_tm1_latch, :sg]
  port :reld_data_vld_tm1_latch_delay_lclkr => [:reld_data_vld_tm1_latch, :delay_lclkr]
  port :reld_data_vld_tm1_latch_mpw1_b => [:reld_data_vld_tm1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_data_vld_tm1_latch, :mpw2_b]
  port :reld_data_vld_tm1_latch_scin => [:reld_data_vld_tm1_latch, :scin]
  port :reld_data_vld_tm1_d => [:reld_data_vld_tm1_latch, :din]
  port [:reld_data_vld_tm1_latch, :scout] => :reld_data_vld_tm1_latch_scout
  port [:reld_data_vld_tm1_latch, :dout] => :reld_data_vld_tm1_q

  instance :reld_core_tag_t_latch, TriRlmregP19
  port :vdd => [:reld_core_tag_t_latch, :vd]
  port :gnd => [:reld_core_tag_t_latch, :gd]
  port :clk => [:reld_core_tag_t_latch, :clk]
  port :rst => [:reld_core_tag_t_latch, :rst]
  port :reld_act => [:reld_core_tag_t_latch, :act]
  port :pc_func_slp_sl_force => [:reld_core_tag_t_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_core_tag_t_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_core_tag_t_latch, :d_mode]
  port :pc_sg_0 => [:reld_core_tag_t_latch, :sg]
  port :reld_core_tag_t_latch_delay_lclkr => [:reld_core_tag_t_latch, :delay_lclkr]
  port :reld_core_tag_t_latch_mpw1_b => [:reld_core_tag_t_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_core_tag_t_latch, :mpw2_b]
  port :reld_core_tag_t_latch_scin => [:reld_core_tag_t_latch, :scin]
  port :reld_core_tag_t_d => [:reld_core_tag_t_latch, :din]
  port [:reld_core_tag_t_latch, :scout] => :reld_core_tag_t_latch_scout
  port [:reld_core_tag_t_latch, :dout] => :reld_core_tag_t_q

  instance :reld_qw_t_latch, TriRlmregP13
  port :vdd => [:reld_qw_t_latch, :vd]
  port :gnd => [:reld_qw_t_latch, :gd]
  port :clk => [:reld_qw_t_latch, :clk]
  port :rst => [:reld_qw_t_latch, :rst]
  port :reld_act => [:reld_qw_t_latch, :act]
  port :pc_func_slp_sl_force => [:reld_qw_t_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_qw_t_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_qw_t_latch, :d_mode]
  port :pc_sg_0 => [:reld_qw_t_latch, :sg]
  port :reld_qw_t_latch_delay_lclkr => [:reld_qw_t_latch, :delay_lclkr]
  port :reld_qw_t_latch_mpw1_b => [:reld_qw_t_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_qw_t_latch, :mpw2_b]
  port :reld_qw_t_latch_scin => [:reld_qw_t_latch, :scin]
  port :reld_qw_t_d => [:reld_qw_t_latch, :din]
  port [:reld_qw_t_latch, :scout] => :reld_qw_t_latch_scout
  port [:reld_qw_t_latch, :dout] => :reld_qw_t_q

  instance :reld_crit_qw_t_latch, TriRlmlatchP
  port :vdd => [:reld_crit_qw_t_latch, :vd]
  port :gnd => [:reld_crit_qw_t_latch, :gd]
  port :clk => [:reld_crit_qw_t_latch, :clk]
  port :rst => [:reld_crit_qw_t_latch, :rst]
  port :reld_act => [:reld_crit_qw_t_latch, :act]
  port :pc_func_slp_sl_force => [:reld_crit_qw_t_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_crit_qw_t_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_crit_qw_t_latch, :d_mode]
  port :pc_sg_0 => [:reld_crit_qw_t_latch, :sg]
  port :reld_crit_qw_t_latch_delay_lclkr => [:reld_crit_qw_t_latch, :delay_lclkr]
  port :reld_crit_qw_t_latch_mpw1_b => [:reld_crit_qw_t_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_crit_qw_t_latch, :mpw2_b]
  port :reld_crit_qw_t_latch_scin => [:reld_crit_qw_t_latch, :scin]
  port :reld_crit_qw_t_d => [:reld_crit_qw_t_latch, :din]
  port [:reld_crit_qw_t_latch, :scout] => :reld_crit_qw_t_latch_scout
  port [:reld_crit_qw_t_latch, :dout] => :reld_crit_qw_t_q

  instance :reld_ditc_t_latch, TriRlmlatchP
  port :vdd => [:reld_ditc_t_latch, :vd]
  port :gnd => [:reld_ditc_t_latch, :gd]
  port :clk => [:reld_ditc_t_latch, :clk]
  port :rst => [:reld_ditc_t_latch, :rst]
  port :reld_act => [:reld_ditc_t_latch, :act]
  port :pc_func_slp_sl_force => [:reld_ditc_t_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_ditc_t_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_ditc_t_latch, :d_mode]
  port :pc_sg_0 => [:reld_ditc_t_latch, :sg]
  port :reld_ditc_t_latch_delay_lclkr => [:reld_ditc_t_latch, :delay_lclkr]
  port :reld_ditc_t_latch_mpw1_b => [:reld_ditc_t_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_ditc_t_latch, :mpw2_b]
  port :reld_ditc_t_latch_scin => [:reld_ditc_t_latch, :scin]
  port :reld_ditc_t_d => [:reld_ditc_t_latch, :din]
  port [:reld_ditc_t_latch, :scout] => :reld_ditc_t_latch_scout
  port [:reld_ditc_t_latch, :dout] => :reld_ditc_t_q

  instance :reld_data_vld_t_latch, TriRlmlatchP
  port :vdd => [:reld_data_vld_t_latch, :vd]
  port :gnd => [:reld_data_vld_t_latch, :gd]
  port :clk => [:reld_data_vld_t_latch, :clk]
  port :rst => [:reld_data_vld_t_latch, :rst]
  port :reld_act => [:reld_data_vld_t_latch, :act]
  port :pc_func_slp_sl_force => [:reld_data_vld_t_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_data_vld_t_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_data_vld_t_latch, :d_mode]
  port :pc_sg_0 => [:reld_data_vld_t_latch, :sg]
  port :reld_data_vld_t_latch_delay_lclkr => [:reld_data_vld_t_latch, :delay_lclkr]
  port :reld_data_vld_t_latch_mpw1_b => [:reld_data_vld_t_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_data_vld_t_latch, :mpw2_b]
  port :reld_data_vld_t_latch_scin => [:reld_data_vld_t_latch, :scin]
  port :reld_data_vld_t_d => [:reld_data_vld_t_latch, :din]
  port [:reld_data_vld_t_latch, :scout] => :reld_data_vld_t_latch_scout
  port [:reld_data_vld_t_latch, :dout] => :reld_data_vld_t_q

  instance :reld_core_tag_tp1_latch, TriRlmregP19
  port :vdd => [:reld_core_tag_tp1_latch, :vd]
  port :gnd => [:reld_core_tag_tp1_latch, :gd]
  port :clk => [:reld_core_tag_tp1_latch, :clk]
  port :rst => [:reld_core_tag_tp1_latch, :rst]
  port :reld_act => [:reld_core_tag_tp1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_core_tag_tp1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_core_tag_tp1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_core_tag_tp1_latch, :d_mode]
  port :pc_sg_0 => [:reld_core_tag_tp1_latch, :sg]
  port :reld_core_tag_tp1_latch_delay_lclkr => [:reld_core_tag_tp1_latch, :delay_lclkr]
  port :reld_core_tag_tp1_latch_mpw1_b => [:reld_core_tag_tp1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_core_tag_tp1_latch, :mpw2_b]
  port :reld_core_tag_tp1_latch_scin => [:reld_core_tag_tp1_latch, :scin]
  port :reld_core_tag_tp1_d => [:reld_core_tag_tp1_latch, :din]
  port [:reld_core_tag_tp1_latch, :scout] => :reld_core_tag_tp1_latch_scout
  port [:reld_core_tag_tp1_latch, :dout] => :reld_core_tag_tp1_q

  instance :reld_qw_tp1_latch, TriRlmregP13
  port :vdd => [:reld_qw_tp1_latch, :vd]
  port :gnd => [:reld_qw_tp1_latch, :gd]
  port :clk => [:reld_qw_tp1_latch, :clk]
  port :rst => [:reld_qw_tp1_latch, :rst]
  port :reld_act => [:reld_qw_tp1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_qw_tp1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_qw_tp1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_qw_tp1_latch, :d_mode]
  port :pc_sg_0 => [:reld_qw_tp1_latch, :sg]
  port :reld_qw_tp1_latch_delay_lclkr => [:reld_qw_tp1_latch, :delay_lclkr]
  port :reld_qw_tp1_latch_mpw1_b => [:reld_qw_tp1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_qw_tp1_latch, :mpw2_b]
  port :reld_qw_tp1_latch_scin => [:reld_qw_tp1_latch, :scin]
  port :reld_qw_tp1_d => [:reld_qw_tp1_latch, :din]
  port [:reld_qw_tp1_latch, :scout] => :reld_qw_tp1_latch_scout
  port [:reld_qw_tp1_latch, :dout] => :reld_qw_tp1_q

  instance :reld_crit_qw_tp1_latch, TriRlmlatchP
  port :vdd => [:reld_crit_qw_tp1_latch, :vd]
  port :gnd => [:reld_crit_qw_tp1_latch, :gd]
  port :clk => [:reld_crit_qw_tp1_latch, :clk]
  port :rst => [:reld_crit_qw_tp1_latch, :rst]
  port :reld_act => [:reld_crit_qw_tp1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_crit_qw_tp1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_crit_qw_tp1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_crit_qw_tp1_latch, :d_mode]
  port :pc_sg_0 => [:reld_crit_qw_tp1_latch, :sg]
  port :reld_crit_qw_tp1_latch_delay_lclkr => [:reld_crit_qw_tp1_latch, :delay_lclkr]
  port :reld_crit_qw_tp1_latch_mpw1_b => [:reld_crit_qw_tp1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_crit_qw_tp1_latch, :mpw2_b]
  port :reld_crit_qw_tp1_latch_scin => [:reld_crit_qw_tp1_latch, :scin]
  port :reld_crit_qw_tp1_d => [:reld_crit_qw_tp1_latch, :din]
  port [:reld_crit_qw_tp1_latch, :scout] => :reld_crit_qw_tp1_latch_scout
  port [:reld_crit_qw_tp1_latch, :dout] => :reld_crit_qw_tp1_q

  instance :reld_ditc_tp1_latch, TriRlmlatchP
  port :vdd => [:reld_ditc_tp1_latch, :vd]
  port :gnd => [:reld_ditc_tp1_latch, :gd]
  port :clk => [:reld_ditc_tp1_latch, :clk]
  port :rst => [:reld_ditc_tp1_latch, :rst]
  port :reld_act => [:reld_ditc_tp1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_ditc_tp1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_ditc_tp1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_ditc_tp1_latch, :d_mode]
  port :pc_sg_0 => [:reld_ditc_tp1_latch, :sg]
  port :reld_ditc_tp1_latch_delay_lclkr => [:reld_ditc_tp1_latch, :delay_lclkr]
  port :reld_ditc_tp1_latch_mpw1_b => [:reld_ditc_tp1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_ditc_tp1_latch, :mpw2_b]
  port :reld_ditc_tp1_latch_scin => [:reld_ditc_tp1_latch, :scin]
  port :reld_ditc_tp1_d => [:reld_ditc_tp1_latch, :din]
  port [:reld_ditc_tp1_latch, :scout] => :reld_ditc_tp1_latch_scout
  port [:reld_ditc_tp1_latch, :dout] => :reld_ditc_tp1_q

  instance :reld_data_vld_tp1_latch, TriRlmlatchP
  port :vdd => [:reld_data_vld_tp1_latch, :vd]
  port :gnd => [:reld_data_vld_tp1_latch, :gd]
  port :clk => [:reld_data_vld_tp1_latch, :clk]
  port :rst => [:reld_data_vld_tp1_latch, :rst]
  port :reld_act => [:reld_data_vld_tp1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_data_vld_tp1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_data_vld_tp1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_data_vld_tp1_latch, :d_mode]
  port :pc_sg_0 => [:reld_data_vld_tp1_latch, :sg]
  port :reld_data_vld_tp1_latch_delay_lclkr => [:reld_data_vld_tp1_latch, :delay_lclkr]
  port :reld_data_vld_tp1_latch_mpw1_b => [:reld_data_vld_tp1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_data_vld_tp1_latch, :mpw2_b]
  port :reld_data_vld_tp1_latch_scin => [:reld_data_vld_tp1_latch, :scin]
  port :reld_data_vld_tp1_d => [:reld_data_vld_tp1_latch, :din]
  port [:reld_data_vld_tp1_latch, :scout] => :reld_data_vld_tp1_latch_scout
  port [:reld_data_vld_tp1_latch, :dout] => :reld_data_vld_tp1_q

  instance :reld_data_tp1_latch, TriRlmregP49
  port :vdd => [:reld_data_tp1_latch, :vd]
  port :gnd => [:reld_data_tp1_latch, :gd]
  port :clk => [:reld_data_tp1_latch, :clk]
  port :rst => [:reld_data_tp1_latch, :rst]
  port :reld_act => [:reld_data_tp1_latch, :act]
  port :pc_func_slp_sl_force => [:reld_data_tp1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_data_tp1_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_data_tp1_latch, :d_mode]
  port :pc_sg_0 => [:reld_data_tp1_latch, :sg]
  port :reld_data_tp1_latch_delay_lclkr => [:reld_data_tp1_latch, :delay_lclkr]
  port :reld_data_tp1_latch_mpw1_b => [:reld_data_tp1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_data_tp1_latch, :mpw2_b]
  port :reld_data_tp1_latch_scin => [:reld_data_tp1_latch, :scin]
  port :reld_data_tp1_d => [:reld_data_tp1_latch, :din]
  port [:reld_data_tp1_latch, :scout] => :reld_data_tp1_latch_scout
  port [:reld_data_tp1_latch, :dout] => :reld_data_tp1_q

  instance :reld_core_tag_tp2_latch, TriRlmregP19
  port :vdd => [:reld_core_tag_tp2_latch, :vd]
  port :gnd => [:reld_core_tag_tp2_latch, :gd]
  port :clk => [:reld_core_tag_tp2_latch, :clk]
  port :rst => [:reld_core_tag_tp2_latch, :rst]
  port :reld_act => [:reld_core_tag_tp2_latch, :act]
  port :pc_func_slp_sl_force => [:reld_core_tag_tp2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_core_tag_tp2_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_core_tag_tp2_latch, :d_mode]
  port :pc_sg_0 => [:reld_core_tag_tp2_latch, :sg]
  port :reld_core_tag_tp2_latch_delay_lclkr => [:reld_core_tag_tp2_latch, :delay_lclkr]
  port :reld_core_tag_tp2_latch_mpw1_b => [:reld_core_tag_tp2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_core_tag_tp2_latch, :mpw2_b]
  port :reld_core_tag_tp2_latch_scin => [:reld_core_tag_tp2_latch, :scin]
  port :reld_core_tag_tp2_d => [:reld_core_tag_tp2_latch, :din]
  port [:reld_core_tag_tp2_latch, :scout] => :reld_core_tag_tp2_latch_scout
  port [:reld_core_tag_tp2_latch, :dout] => :reld_core_tag_tp2_q

  instance :reld_qw_tp2_latch, TriRlmregP13
  port :vdd => [:reld_qw_tp2_latch, :vd]
  port :gnd => [:reld_qw_tp2_latch, :gd]
  port :clk => [:reld_qw_tp2_latch, :clk]
  port :rst => [:reld_qw_tp2_latch, :rst]
  port :reld_act => [:reld_qw_tp2_latch, :act]
  port :pc_func_slp_sl_force => [:reld_qw_tp2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_qw_tp2_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_qw_tp2_latch, :d_mode]
  port :pc_sg_0 => [:reld_qw_tp2_latch, :sg]
  port :reld_qw_tp2_latch_delay_lclkr => [:reld_qw_tp2_latch, :delay_lclkr]
  port :reld_qw_tp2_latch_mpw1_b => [:reld_qw_tp2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_qw_tp2_latch, :mpw2_b]
  port :reld_qw_tp2_latch_scin => [:reld_qw_tp2_latch, :scin]
  port :reld_qw_tp2_d => [:reld_qw_tp2_latch, :din]
  port [:reld_qw_tp2_latch, :scout] => :reld_qw_tp2_latch_scout
  port [:reld_qw_tp2_latch, :dout] => :reld_qw_tp2_q

  instance :reld_crit_qw_tp2_latch, TriRlmlatchP
  port :vdd => [:reld_crit_qw_tp2_latch, :vd]
  port :gnd => [:reld_crit_qw_tp2_latch, :gd]
  port :clk => [:reld_crit_qw_tp2_latch, :clk]
  port :rst => [:reld_crit_qw_tp2_latch, :rst]
  port :reld_act => [:reld_crit_qw_tp2_latch, :act]
  port :pc_func_slp_sl_force => [:reld_crit_qw_tp2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_crit_qw_tp2_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_crit_qw_tp2_latch, :d_mode]
  port :pc_sg_0 => [:reld_crit_qw_tp2_latch, :sg]
  port :reld_crit_qw_tp2_latch_delay_lclkr => [:reld_crit_qw_tp2_latch, :delay_lclkr]
  port :reld_crit_qw_tp2_latch_mpw1_b => [:reld_crit_qw_tp2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_crit_qw_tp2_latch, :mpw2_b]
  port :reld_crit_qw_tp2_latch_scin => [:reld_crit_qw_tp2_latch, :scin]
  port :reld_crit_qw_tp2_d => [:reld_crit_qw_tp2_latch, :din]
  port [:reld_crit_qw_tp2_latch, :scout] => :reld_crit_qw_tp2_latch_scout
  port [:reld_crit_qw_tp2_latch, :dout] => :reld_crit_qw_tp2_q

  instance :reld_ditc_tp2_latch, TriRlmlatchP
  port :vdd => [:reld_ditc_tp2_latch, :vd]
  port :gnd => [:reld_ditc_tp2_latch, :gd]
  port :clk => [:reld_ditc_tp2_latch, :clk]
  port :rst => [:reld_ditc_tp2_latch, :rst]
  port :reld_act => [:reld_ditc_tp2_latch, :act]
  port :pc_func_slp_sl_force => [:reld_ditc_tp2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_ditc_tp2_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_ditc_tp2_latch, :d_mode]
  port :pc_sg_0 => [:reld_ditc_tp2_latch, :sg]
  port :reld_ditc_tp2_latch_delay_lclkr => [:reld_ditc_tp2_latch, :delay_lclkr]
  port :reld_ditc_tp2_latch_mpw1_b => [:reld_ditc_tp2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_ditc_tp2_latch, :mpw2_b]
  port :reld_ditc_tp2_latch_scin => [:reld_ditc_tp2_latch, :scin]
  port :reld_ditc_tp2_d => [:reld_ditc_tp2_latch, :din]
  port [:reld_ditc_tp2_latch, :scout] => :reld_ditc_tp2_latch_scout
  port [:reld_ditc_tp2_latch, :dout] => :reld_ditc_tp2_q

  instance :reld_data_vld_tp2_latch, TriRlmlatchP
  port :vdd => [:reld_data_vld_tp2_latch, :vd]
  port :gnd => [:reld_data_vld_tp2_latch, :gd]
  port :clk => [:reld_data_vld_tp2_latch, :clk]
  port :rst => [:reld_data_vld_tp2_latch, :rst]
  port :reld_act => [:reld_data_vld_tp2_latch, :act]
  port :pc_func_slp_sl_force => [:reld_data_vld_tp2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_data_vld_tp2_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_data_vld_tp2_latch, :d_mode]
  port :pc_sg_0 => [:reld_data_vld_tp2_latch, :sg]
  port :reld_data_vld_tp2_latch_delay_lclkr => [:reld_data_vld_tp2_latch, :delay_lclkr]
  port :reld_data_vld_tp2_latch_mpw1_b => [:reld_data_vld_tp2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_data_vld_tp2_latch, :mpw2_b]
  port :reld_data_vld_tp2_latch_scin => [:reld_data_vld_tp2_latch, :scin]
  port :reld_data_vld_tp2_d => [:reld_data_vld_tp2_latch, :din]
  port [:reld_data_vld_tp2_latch, :scout] => :reld_data_vld_tp2_latch_scout
  port [:reld_data_vld_tp2_latch, :dout] => :reld_data_vld_tp2_q

  instance :reld_data_tp2_latch, TriRlmregP49
  port :vdd => [:reld_data_tp2_latch, :vd]
  port :gnd => [:reld_data_tp2_latch, :gd]
  port :clk => [:reld_data_tp2_latch, :clk]
  port :rst => [:reld_data_tp2_latch, :rst]
  port :reld_act => [:reld_data_tp2_latch, :act]
  port :pc_func_slp_sl_force => [:reld_data_tp2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_data_tp2_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_data_tp2_latch, :d_mode]
  port :pc_sg_0 => [:reld_data_tp2_latch, :sg]
  port :reld_data_tp2_latch_delay_lclkr => [:reld_data_tp2_latch, :delay_lclkr]
  port :reld_data_tp2_latch_mpw1_b => [:reld_data_tp2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_data_tp2_latch, :mpw2_b]
  port :reld_data_tp2_latch_scin => [:reld_data_tp2_latch, :scin]
  port :reld_data_tp2_d => [:reld_data_tp2_latch, :din]
  port [:reld_data_tp2_latch, :scout] => :reld_data_tp2_latch_scout
  port [:reld_data_tp2_latch, :dout] => :reld_data_tp2_q

  instance :reld_ecc_err_tp2_latch, TriRlmlatchP
  port :vdd => [:reld_ecc_err_tp2_latch, :vd]
  port :gnd => [:reld_ecc_err_tp2_latch, :gd]
  port :clk => [:reld_ecc_err_tp2_latch, :clk]
  port :rst => [:reld_ecc_err_tp2_latch, :rst]
  port :reld_act => [:reld_ecc_err_tp2_latch, :act]
  port :pc_func_slp_sl_force => [:reld_ecc_err_tp2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_ecc_err_tp2_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_ecc_err_tp2_latch, :d_mode]
  port :pc_sg_0 => [:reld_ecc_err_tp2_latch, :sg]
  port :reld_ecc_err_tp2_latch_delay_lclkr => [:reld_ecc_err_tp2_latch, :delay_lclkr]
  port :reld_ecc_err_tp2_latch_mpw1_b => [:reld_ecc_err_tp2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_ecc_err_tp2_latch, :mpw2_b]
  port :reld_ecc_err_tp2_latch_scin => [:reld_ecc_err_tp2_latch, :scin]
  port :reld_ecc_err_tp2_d => [:reld_ecc_err_tp2_latch, :din]
  port [:reld_ecc_err_tp2_latch, :scout] => :reld_ecc_err_tp2_latch_scout
  port [:reld_ecc_err_tp2_latch, :dout] => :reld_ecc_err_tp2_q

  instance :reld_ecc_err_ue_tp2_latch, TriRlmlatchP
  port :vdd => [:reld_ecc_err_ue_tp2_latch, :vd]
  port :gnd => [:reld_ecc_err_ue_tp2_latch, :gd]
  port :clk => [:reld_ecc_err_ue_tp2_latch, :clk]
  port :rst => [:reld_ecc_err_ue_tp2_latch, :rst]
  port :reld_act => [:reld_ecc_err_ue_tp2_latch, :act]
  port :pc_func_slp_sl_force => [:reld_ecc_err_ue_tp2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:reld_ecc_err_ue_tp2_latch, :thold_b]
  port :lcb_d_mode_dc => [:reld_ecc_err_ue_tp2_latch, :d_mode]
  port :pc_sg_0 => [:reld_ecc_err_ue_tp2_latch, :sg]
  port :reld_ecc_err_ue_tp2_latch_delay_lclkr => [:reld_ecc_err_ue_tp2_latch, :delay_lclkr]
  port :reld_ecc_err_ue_tp2_latch_mpw1_b => [:reld_ecc_err_ue_tp2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:reld_ecc_err_ue_tp2_latch, :mpw2_b]
  port :reld_ecc_err_ue_tp2_latch_scin => [:reld_ecc_err_ue_tp2_latch, :scin]
  port :reld_ecc_err_ue_tp2_d => [:reld_ecc_err_ue_tp2_latch, :din]
  port [:reld_ecc_err_ue_tp2_latch, :scout] => :reld_ecc_err_ue_tp2_latch_scout
  port [:reld_ecc_err_ue_tp2_latch, :dout] => :reld_ecc_err_ue_tp2_q

  instance :pte0_reld_data_tp3_latch, TriRlmregP
  port :vdd => [:pte0_reld_data_tp3_latch, :vd]
  port :gnd => [:pte0_reld_data_tp3_latch, :gd]
  port :clk => [:pte0_reld_data_tp3_latch, :clk]
  port :rst => [:pte0_reld_data_tp3_latch, :rst]
  port :pte0_reld_act => [:pte0_reld_data_tp3_latch, :act]
  port :pc_func_slp_sl_force => [:pte0_reld_data_tp3_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte0_reld_data_tp3_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte0_reld_data_tp3_latch, :d_mode]
  port :pc_sg_0 => [:pte0_reld_data_tp3_latch, :sg]
  port :pte0_reld_data_tp3_latch_delay_lclkr => [:pte0_reld_data_tp3_latch, :delay_lclkr]
  port :pte0_reld_data_tp3_latch_mpw1_b => [:pte0_reld_data_tp3_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte0_reld_data_tp3_latch, :mpw2_b]
  port :pte0_reld_data_tp3_latch_scin => [:pte0_reld_data_tp3_latch, :scin]
  port :pte0_reld_data_tp3_d => [:pte0_reld_data_tp3_latch, :din]
  port [:pte0_reld_data_tp3_latch, :scout] => :pte0_reld_data_tp3_latch_scout
  port [:pte0_reld_data_tp3_latch, :dout] => :pte0_reld_data_tp3_q

  instance :pte1_reld_data_tp3_latch, TriRlmregP
  port :vdd => [:pte1_reld_data_tp3_latch, :vd]
  port :gnd => [:pte1_reld_data_tp3_latch, :gd]
  port :clk => [:pte1_reld_data_tp3_latch, :clk]
  port :rst => [:pte1_reld_data_tp3_latch, :rst]
  port :pte1_reld_act => [:pte1_reld_data_tp3_latch, :act]
  port :pc_func_slp_sl_force => [:pte1_reld_data_tp3_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pte1_reld_data_tp3_latch, :thold_b]
  port :lcb_d_mode_dc => [:pte1_reld_data_tp3_latch, :d_mode]
  port :pc_sg_0 => [:pte1_reld_data_tp3_latch, :sg]
  port :pte1_reld_data_tp3_latch_delay_lclkr => [:pte1_reld_data_tp3_latch, :delay_lclkr]
  port :pte1_reld_data_tp3_latch_mpw1_b => [:pte1_reld_data_tp3_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pte1_reld_data_tp3_latch, :mpw2_b]
  port :pte1_reld_data_tp3_latch_scin => [:pte1_reld_data_tp3_latch, :scin]
  port :pte1_reld_data_tp3_d => [:pte1_reld_data_tp3_latch, :din]
  port [:pte1_reld_data_tp3_latch, :scout] => :pte1_reld_data_tp3_latch_scout
  port [:pte1_reld_data_tp3_latch, :dout] => :pte1_reld_data_tp3_q

  instance :htw_tag3_latch, TriRlmregP87
  port :vdd => [:htw_tag3_latch, :vd]
  port :gnd => [:htw_tag3_latch, :gd]
  port :clk => [:htw_tag3_latch, :clk]
  port :rst => [:htw_tag3_latch, :rst]
  port :htw_tag3_latch_act => [:htw_tag3_latch, :act]
  port :pc_func_slp_sl_force => [:htw_tag3_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_tag3_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_tag3_latch, :d_mode]
  port :pc_sg_0 => [:htw_tag3_latch, :sg]
  port :htw_tag3_latch_delay_lclkr => [:htw_tag3_latch, :delay_lclkr]
  port :htw_tag3_latch_mpw1_b => [:htw_tag3_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_tag3_latch, :mpw2_b]
  port :htw_tag3_latch_scin => [:htw_tag3_latch, :scin]
  port :htw_tag3_d => [:htw_tag3_latch, :din]
  port [:htw_tag3_latch, :scout] => :htw_tag3_latch_scout
  port [:htw_tag3_latch, :dout] => :htw_tag3_q

  instance :htw_tag4_clr_resv_latch, TriRlmregP14
  port :vdd => [:htw_tag4_clr_resv_latch, :vd]
  port :gnd => [:htw_tag4_clr_resv_latch, :gd]
  port :clk => [:htw_tag4_clr_resv_latch, :clk]
  port :rst => [:htw_tag4_clr_resv_latch, :rst]
  port :htw_tag4_clr_resv_latch_act => [:htw_tag4_clr_resv_latch, :act]
  port :pc_func_slp_sl_force => [:htw_tag4_clr_resv_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_tag4_clr_resv_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_tag4_clr_resv_latch, :d_mode]
  port :pc_sg_0 => [:htw_tag4_clr_resv_latch, :sg]
  port :htw_tag4_clr_resv_latch_delay_lclkr => [:htw_tag4_clr_resv_latch, :delay_lclkr]
  port :htw_tag4_clr_resv_latch_mpw1_b => [:htw_tag4_clr_resv_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_tag4_clr_resv_latch, :mpw2_b]
  port :htw_tag4_clr_resv_latch_scin => [:htw_tag4_clr_resv_latch, :scin]
  port :htw_tag4_clr_resv_d => [:htw_tag4_clr_resv_latch, :din]
  port [:htw_tag4_clr_resv_latch, :scout] => :htw_tag4_clr_resv_latch_scout
  port [:htw_tag4_clr_resv_latch, :dout] => :htw_tag4_clr_resv_q

  instance :htw_tag5_clr_resv_latch, TriRlmregP14
  port :vdd => [:htw_tag5_clr_resv_latch, :vd]
  port :gnd => [:htw_tag5_clr_resv_latch, :gd]
  port :clk => [:htw_tag5_clr_resv_latch, :clk]
  port :rst => [:htw_tag5_clr_resv_latch, :rst]
  port :htw_tag5_clr_resv_latch_act => [:htw_tag5_clr_resv_latch, :act]
  port :pc_func_slp_sl_force => [:htw_tag5_clr_resv_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:htw_tag5_clr_resv_latch, :thold_b]
  port :lcb_d_mode_dc => [:htw_tag5_clr_resv_latch, :d_mode]
  port :pc_sg_0 => [:htw_tag5_clr_resv_latch, :sg]
  port :htw_tag5_clr_resv_latch_delay_lclkr => [:htw_tag5_clr_resv_latch, :delay_lclkr]
  port :htw_tag5_clr_resv_latch_mpw1_b => [:htw_tag5_clr_resv_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:htw_tag5_clr_resv_latch, :mpw2_b]
  port :htw_tag5_clr_resv_latch_scin => [:htw_tag5_clr_resv_latch, :scin]
  port :htw_tag5_clr_resv_d => [:htw_tag5_clr_resv_latch, :din]
  port [:htw_tag5_clr_resv_latch, :scout] => :htw_tag5_clr_resv_latch_scout
  port [:htw_tag5_clr_resv_latch, :dout] => :htw_tag5_clr_resv_q

  instance :spare_b_latch, TriRlmregP47
  port :vdd => [:spare_b_latch, :vd]
  port :gnd => [:spare_b_latch, :gd]
  port :clk => [:spare_b_latch, :clk]
  port :rst => [:spare_b_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:spare_b_latch, :act]
  port :pc_func_slp_sl_force => [:spare_b_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spare_b_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_b_latch, :d_mode]
  port :pc_sg_0 => [:spare_b_latch, :sg]
  port :spare_b_latch_delay_lclkr => [:spare_b_latch, :delay_lclkr]
  port :spare_b_latch_mpw1_b => [:spare_b_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_b_latch, :mpw2_b]
  port :spare_b_latch_scin => [:spare_b_latch, :scin]
  port :spare_b_q => [:spare_b_latch, :din]
  port [:spare_b_latch, :scout] => :spare_b_latch_scout
  port [:spare_b_latch, :dout] => :spare_b_q

  instance :perv_2to1_reg, TriPlat12
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat12
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor_func_sl, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_lcbor_func_sl, :clkoff_b]
  port :pc_func_sl_thold_0 => [:perv_lcbor_func_sl, :thold]
  port :pc_sg_0 => [:perv_lcbor_func_sl, :sg]
  port :lcb_act_dis_dc => [:perv_lcbor_func_sl, :act_dis]
  port [:perv_lcbor_func_sl, :force_t] => :pc_func_sl_force
  port [:perv_lcbor_func_sl, :thold_b] => :pc_func_sl_thold_0_b

  instance :perv_lcbor_func_slp_sl, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_lcbor_func_slp_sl, :clkoff_b]
  port :pc_func_slp_sl_thold_0 => [:perv_lcbor_func_slp_sl, :thold]
  port :pc_sg_0 => [:perv_lcbor_func_slp_sl, :sg]
  port :lcb_act_dis_dc => [:perv_lcbor_func_slp_sl, :act_dis]
  port [:perv_lcbor_func_slp_sl, :force_t] => :pc_func_slp_sl_force
  port [:perv_lcbor_func_slp_sl, :thold_b] => :pc_func_slp_sl_thold_0_b

  behavior do
    _htw_quiesce_b_1 = ((tlb_htw_req0_valid_q.replicate(4) & tlb_htw_req0_tag_q[47..44]) | (tlb_htw_req1_valid_q.replicate(4) & tlb_htw_req1_tag_q[47..44]))
    htw_quiesce_b <= ((_htw_quiesce_b_1 | (tlb_htw_req2_valid_q.replicate(4) & tlb_htw_req2_tag_q[47..44])) | (tlb_htw_req3_valid_q.replicate(4) & tlb_htw_req3_tag_q[47..44]))
    htw_quiesce <= (~htw_quiesce_b)
    tlb_htw_pte_machines_full <= ((pte0_score_pending_q == lit(1, width: 1)) & (pte1_score_pending_q == lit(1, width: 1)))
    _tlb_htw_req_valid_vec_2 = (tlb_htw_req0_valid_q & ((pte0_score_pending_q == lit(0, width: 1)) | (pte0_score_ptr_q != lit(0, width: 2))))
    _tlb_htw_req_valid_vec_3 = (_tlb_htw_req_valid_vec_2 & ((pte1_score_pending_q == lit(0, width: 1)) | (pte1_score_ptr_q != lit(0, width: 2))))
    _tlb_htw_req_valid_vec_4 = (tlb_htw_req1_valid_q & ((pte0_score_pending_q == lit(0, width: 1)) | (pte0_score_ptr_q != lit(1, width: 2))))
    _tlb_htw_req_valid_vec_5 = (_tlb_htw_req_valid_vec_4 & ((pte1_score_pending_q == lit(0, width: 1)) | (pte1_score_ptr_q != lit(1, width: 2))))
    _tlb_htw_req_valid_vec_6 = (tlb_htw_req2_valid_q & ((pte0_score_pending_q == lit(0, width: 1)) | (pte0_score_ptr_q != lit(2, width: 2))))
    _tlb_htw_req_valid_vec_7 = (_tlb_htw_req_valid_vec_6 & ((pte1_score_pending_q == lit(0, width: 1)) | (pte1_score_ptr_q != lit(2, width: 2))))
    _tlb_htw_req_valid_vec_8 = (tlb_htw_req3_valid_q & ((pte0_score_pending_q == lit(0, width: 1)) | (pte0_score_ptr_q != lit(3, width: 2))))
    _tlb_htw_req_valid_vec_9 = (_tlb_htw_req_valid_vec_8 & ((pte1_score_pending_q == lit(0, width: 1)) | (pte1_score_ptr_q != lit(3, width: 2))))
    tlb_htw_req_valid_vec <= cat(
      _tlb_htw_req_valid_vec_3, _tlb_htw_req_valid_vec_5, _tlb_htw_req_valid_vec_7,
      _tlb_htw_req_valid_vec_9
    )
    htw_seq_load_pteaddr <= mux((htw_seq_q == lit(0, width: 2)), lit(0, width: 1), (htw_seq_q == lit(1, width: 2)))
    htw_lsu_req_valid <= case_expr(htw_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1)
    }, default: (htw_seq_q == lit(3, width: 2)), width: 1)
    _htw_seq_d_10 = mux(((tlb_htw_req_valid_vec != lit(0, width: 4)) & (tlb_htw_pte_machines_full == lit(0, width: 1))), lit(1, width: 2), lit(0, width: 2))
    htw_seq_d <= case_expr(htw_seq_q, {
      0 => _htw_seq_d_10,
      1 => lit(3, width: 2),
      3 => mux((htw_lsu_req_taken == lit(1, width: 1)), lit(0, width: 2), lit(3, width: 2))
    }, default: lit(0, width: 2), width: 2)
    htw_seq_idle <= (htw_seq_q == lit(0, width: 2))
    pte0_reload_req_valid <= case_expr(pte0_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(1, width: 1),
      6 => lit(0, width: 1)
    }, default: (pte0_seq_q == lit(7, width: 3)), width: 1)
    pte0_reload_req_taken <= case_expr(pte0_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => ((ptereload_ptr_q == lit(0, width: 1)) & (ptereload_req_taken == lit(1, width: 1))),
      6 => lit(0, width: 1),
      7 => ((ptereload_ptr_q == lit(0, width: 1)) & (ptereload_req_taken == lit(1, width: 1)))
    }, default: lit(0, width: 1), width: 1)
    pte0_seq_score_load <= mux((pte0_seq_q == lit(0, width: 3)), ((pte_load_ptr_q == lit(0, width: 1)) & (htw_lsu_req_taken == lit(1, width: 1))), lit(0, width: 1))
    pte0_seq_score_done <= case_expr(pte0_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => ((ptereload_ptr_q == lit(0, width: 1)) & (ptereload_req_taken == lit(1, width: 1))),
      6 => lit(0, width: 1),
      7 => ((ptereload_ptr_q == lit(0, width: 1)) & (ptereload_req_taken == lit(1, width: 1)))
    }, default: lit(0, width: 1), width: 1)
    _pte0_seq_data_retry_11 = ((pte0_score_error_q[1] == lit(1, width: 1)) & ((pte0_score_qwbeat_q == lit(15, width: 4)) | (pte0_score_ibit_q == lit(1, width: 1))))
    _pte0_seq_data_retry_12 = ((pte0_score_error_q == lit(4, width: 3)) & ((pte0_score_qwbeat_q == lit(15, width: 4)) | (pte0_score_ibit_q == lit(1, width: 1))))
    pte0_seq_data_retry <= case_expr(pte0_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => mux(_pte0_seq_data_retry_11, lit(0, width: 1), _pte0_seq_data_retry_12)
    }, default: lit(0, width: 1), width: 1)
    pte0_reld_enable_lo_tp2 <= lit(0, width: 1)
    pte0_reld_enable_hi_tp2 <= lit(0, width: 1)
    pte0_seq_clr_resv_ue <= case_expr(pte0_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1)
    }, default: (pte0_seq_q == lit(6, width: 3)), width: 1)
    _pte0_seq_d_13 = mux(((pte_load_ptr_q == lit(0, width: 1)) & (htw_lsu_req_taken == lit(1, width: 1))), lit(1, width: 3), lit(0, width: 3))
    _pte0_seq_d_14 = mux(((pte0_score_pending_q == lit(1, width: 1)) & (pte0_score_dataval_q == lit(1, width: 1))), lit(3, width: 3), lit(1, width: 3))
    _pte0_seq_d_15 = ((pte0_score_error_q[1] == lit(0, width: 1)) & ((pte0_score_qwbeat_q == lit(15, width: 4)) | (pte0_score_ibit_q == lit(1, width: 1))))
    _pte0_seq_d_16 = mux(_pte0_seq_data_retry_12, lit(1, width: 3), mux(_pte0_seq_d_15, lit(2, width: 3), lit(3, width: 3)))
    _pte0_seq_d_17 = mux(((ptereload_ptr_q == lit(0, width: 1)) & (ptereload_req_taken == lit(1, width: 1))), lit(0, width: 3), lit(2, width: 3))
    _pte0_seq_d_18 = mux(((ptereload_ptr_q == lit(0, width: 1)) & (ptereload_req_taken == lit(1, width: 1))), lit(0, width: 3), lit(7, width: 3))
    pte0_seq_d <= case_expr(pte0_seq_q, {
      0 => _pte0_seq_d_13,
      1 => _pte0_seq_d_14,
      3 => mux(_pte0_seq_data_retry_11, lit(6, width: 3), _pte0_seq_d_16),
      2 => _pte0_seq_d_17,
      6 => lit(7, width: 3),
      7 => _pte0_seq_d_18
    }, default: lit(0, width: 3), width: 3)
    pte0_seq_idle <= (pte0_seq_q == lit(0, width: 3))
    pte1_reload_req_valid <= case_expr(pte1_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(1, width: 1),
      6 => lit(0, width: 1)
    }, default: (pte1_seq_q == lit(7, width: 3)), width: 1)
    pte1_reload_req_taken <= case_expr(pte1_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => ((ptereload_ptr_q == lit(1, width: 1)) & (ptereload_req_taken == lit(1, width: 1))),
      6 => lit(0, width: 1),
      7 => ((ptereload_ptr_q == lit(1, width: 1)) & (ptereload_req_taken == lit(1, width: 1)))
    }, default: lit(0, width: 1), width: 1)
    pte1_seq_score_load <= mux((pte1_seq_q == lit(0, width: 3)), ((pte_load_ptr_q == lit(1, width: 1)) & (htw_lsu_req_taken == lit(1, width: 1))), lit(0, width: 1))
    pte1_seq_score_done <= case_expr(pte1_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => ((ptereload_ptr_q == lit(1, width: 1)) & (ptereload_req_taken == lit(1, width: 1))),
      6 => lit(0, width: 1),
      7 => ((ptereload_ptr_q == lit(1, width: 1)) & (ptereload_req_taken == lit(1, width: 1)))
    }, default: lit(0, width: 1), width: 1)
    _pte1_seq_data_retry_19 = ((pte1_score_error_q[1] == lit(1, width: 1)) & ((pte1_score_qwbeat_q == lit(15, width: 4)) | (pte1_score_ibit_q == lit(1, width: 1))))
    _pte1_seq_data_retry_20 = ((pte1_score_error_q == lit(4, width: 3)) & ((pte1_score_qwbeat_q == lit(15, width: 4)) | (pte1_score_ibit_q == lit(1, width: 1))))
    pte1_seq_data_retry <= case_expr(pte1_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => mux(_pte1_seq_data_retry_19, lit(0, width: 1), _pte1_seq_data_retry_20)
    }, default: lit(0, width: 1), width: 1)
    pte1_reld_enable_lo_tp2 <= lit(0, width: 1)
    pte1_reld_enable_hi_tp2 <= lit(0, width: 1)
    pte1_seq_clr_resv_ue <= case_expr(pte1_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1)
    }, default: (pte1_seq_q == lit(6, width: 3)), width: 1)
    _pte1_seq_d_21 = mux(((pte_load_ptr_q == lit(1, width: 1)) & (htw_lsu_req_taken == lit(1, width: 1))), lit(1, width: 3), lit(0, width: 3))
    _pte1_seq_d_22 = mux(((pte1_score_pending_q == lit(1, width: 1)) & (pte1_score_dataval_q == lit(1, width: 1))), lit(3, width: 3), lit(1, width: 3))
    _pte1_seq_d_23 = ((pte1_score_error_q[1] == lit(0, width: 1)) & ((pte1_score_qwbeat_q == lit(15, width: 4)) | (pte1_score_ibit_q == lit(1, width: 1))))
    _pte1_seq_d_24 = mux(_pte1_seq_data_retry_20, lit(1, width: 3), mux(_pte1_seq_d_23, lit(2, width: 3), lit(3, width: 3)))
    _pte1_seq_d_25 = mux(((ptereload_ptr_q == lit(1, width: 1)) & (ptereload_req_taken == lit(1, width: 1))), lit(0, width: 3), lit(2, width: 3))
    _pte1_seq_d_26 = mux(((ptereload_ptr_q == lit(1, width: 1)) & (ptereload_req_taken == lit(1, width: 1))), lit(0, width: 3), lit(7, width: 3))
    pte1_seq_d <= case_expr(pte1_seq_q, {
      0 => _pte1_seq_d_21,
      1 => _pte1_seq_d_22,
      3 => mux(_pte1_seq_data_retry_19, lit(6, width: 3), _pte1_seq_d_24),
      2 => _pte1_seq_d_25,
      6 => lit(7, width: 3),
      7 => _pte1_seq_d_26
    }, default: lit(0, width: 3), width: 3)
    pte1_seq_idle <= (pte1_seq_q == lit(0, width: 3))
    _tlb_htw_req0_valid_d_27 = (((tlb_htw_req_valid == lit(1, width: 1)) & (tlb_htw_req0_valid_q == lit(0, width: 1))) & (htw_inptr_q == lit(0, width: 2)))
    _tlb_htw_req0_valid_d_28 = (((pte0_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req0_valid_q == lit(1, width: 1))) & (pte0_score_ptr_q == lit(0, width: 2)))
    _tlb_htw_req0_valid_d_29 = (((pte1_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req0_valid_q == lit(1, width: 1))) & (pte1_score_ptr_q == lit(0, width: 2)))
    _tlb_htw_req0_valid_d_30 = mux(_tlb_htw_req0_valid_d_28, lit(0, width: 1), mux(_tlb_htw_req0_valid_d_29, lit(0, width: 1), tlb_htw_req0_valid_q))
    tlb_htw_req0_valid_d <= mux(_tlb_htw_req0_valid_d_27, lit(1, width: 1), _tlb_htw_req0_valid_d_30)
    _tlb_htw_req0_pending_d_31 = (((htw_lsu_req_taken == lit(1, width: 1)) & (tlb_htw_req0_pending_q == lit(0, width: 1))) & (htw_lsuptr_q == lit(0, width: 2)))
    _tlb_htw_req0_pending_d_32 = (((pte0_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req0_pending_q == lit(1, width: 1))) & (pte0_score_ptr_q == lit(0, width: 2)))
    _tlb_htw_req0_pending_d_33 = (((pte1_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req0_pending_q == lit(1, width: 1))) & (pte1_score_ptr_q == lit(0, width: 2)))
    _tlb_htw_req0_pending_d_34 = mux(_tlb_htw_req0_pending_d_32, lit(0, width: 1), mux(_tlb_htw_req0_pending_d_33, lit(0, width: 1), tlb_htw_req0_pending_q))
    tlb_htw_req0_pending_d <= mux(_tlb_htw_req0_pending_d_31, lit(1, width: 1), _tlb_htw_req0_pending_d_34)
    tlb_htw_req0_way_d <= mux(_tlb_htw_req0_valid_d_27, tlb_htw_req_way, tlb_htw_req0_way_q)
    tlb_htw_req0_tag_act <= (tlb_delayed_act[4] | tlb_htw_req0_valid_q)
    tlb_htw_req0_clr_resv_ue <= ((pte0_seq_clr_resv_ue & (pte0_score_ptr_q == lit(0, width: 2))) | (pte1_seq_clr_resv_ue & (pte1_score_ptr_q == lit(0, width: 2))))
    htw_req0_valid <= tlb_htw_req0_valid_q
    htw_req0_thdid <= tlb_htw_req0_tag_q[47..44]
    htw_req0_type <= tlb_htw_req0_tag_q[39..38]
    pte_ra_0_spsize4K <= cat(
      tlb_htw_req0_way_q[79..50], tlb_htw_req0_way_q[28], tlb_htw_req0_tag_q[77..70],
      lit(0, width: 3)
    )
    pte_ra_0_spsize64K <= cat(tlb_htw_req0_way_q[79..53], tlb_htw_req0_tag_q[85..74], lit(0, width: 3))
    pte_ra_0 <= mux((tlb_htw_req0_way_q[33..30] == lit(3, width: 4)), pte_ra_0_spsize64K, pte_ra_0_spsize4K)
    _tlb_htw_req1_valid_d_35 = (((tlb_htw_req_valid == lit(1, width: 1)) & (tlb_htw_req1_valid_q == lit(0, width: 1))) & (htw_inptr_q == lit(1, width: 2)))
    _tlb_htw_req1_valid_d_36 = (((pte0_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req1_valid_q == lit(1, width: 1))) & (pte0_score_ptr_q == lit(1, width: 2)))
    _tlb_htw_req1_valid_d_37 = (((pte1_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req1_valid_q == lit(1, width: 1))) & (pte1_score_ptr_q == lit(1, width: 2)))
    _tlb_htw_req1_valid_d_38 = mux(_tlb_htw_req1_valid_d_36, lit(0, width: 1), mux(_tlb_htw_req1_valid_d_37, lit(0, width: 1), tlb_htw_req1_valid_q))
    tlb_htw_req1_valid_d <= mux(_tlb_htw_req1_valid_d_35, lit(1, width: 1), _tlb_htw_req1_valid_d_38)
    _tlb_htw_req1_pending_d_39 = (((htw_lsu_req_taken == lit(1, width: 1)) & (tlb_htw_req1_pending_q == lit(0, width: 1))) & (htw_lsuptr_q == lit(1, width: 2)))
    _tlb_htw_req1_pending_d_40 = (((pte0_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req1_pending_q == lit(1, width: 1))) & (pte0_score_ptr_q == lit(1, width: 2)))
    _tlb_htw_req1_pending_d_41 = (((pte1_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req1_pending_q == lit(1, width: 1))) & (pte1_score_ptr_q == lit(1, width: 2)))
    _tlb_htw_req1_pending_d_42 = mux(_tlb_htw_req1_pending_d_40, lit(0, width: 1), mux(_tlb_htw_req1_pending_d_41, lit(0, width: 1), tlb_htw_req1_pending_q))
    tlb_htw_req1_pending_d <= mux(_tlb_htw_req1_pending_d_39, lit(1, width: 1), _tlb_htw_req1_pending_d_42)
    tlb_htw_req1_way_d <= mux(_tlb_htw_req1_valid_d_35, tlb_htw_req_way, tlb_htw_req1_way_q)
    tlb_htw_req1_tag_act <= (tlb_delayed_act[3] | tlb_htw_req1_valid_q)
    tlb_htw_req1_clr_resv_ue <= ((pte0_seq_clr_resv_ue & (pte0_score_ptr_q == lit(1, width: 2))) | (pte1_seq_clr_resv_ue & (pte1_score_ptr_q == lit(1, width: 2))))
    htw_req1_valid <= tlb_htw_req1_valid_q
    htw_req1_thdid <= tlb_htw_req1_tag_q[47..44]
    htw_req1_type <= tlb_htw_req1_tag_q[39..38]
    pte_ra_1_spsize4K <= cat(
      tlb_htw_req1_way_q[79..50], tlb_htw_req1_way_q[28], tlb_htw_req1_tag_q[77..70],
      lit(0, width: 3)
    )
    pte_ra_1_spsize64K <= cat(tlb_htw_req1_way_q[79..53], tlb_htw_req1_tag_q[85..74], lit(0, width: 3))
    pte_ra_1 <= mux((tlb_htw_req1_way_q[33..30] == lit(3, width: 4)), pte_ra_1_spsize64K, pte_ra_1_spsize4K)
    _tlb_htw_req2_valid_d_43 = (((tlb_htw_req_valid == lit(1, width: 1)) & (tlb_htw_req2_valid_q == lit(0, width: 1))) & (htw_inptr_q == lit(2, width: 2)))
    _tlb_htw_req2_valid_d_44 = (((pte0_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req2_valid_q == lit(1, width: 1))) & (pte0_score_ptr_q == lit(2, width: 2)))
    _tlb_htw_req2_valid_d_45 = (((pte1_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req2_valid_q == lit(1, width: 1))) & (pte1_score_ptr_q == lit(2, width: 2)))
    _tlb_htw_req2_valid_d_46 = mux(_tlb_htw_req2_valid_d_44, lit(0, width: 1), mux(_tlb_htw_req2_valid_d_45, lit(0, width: 1), tlb_htw_req2_valid_q))
    tlb_htw_req2_valid_d <= mux(_tlb_htw_req2_valid_d_43, lit(1, width: 1), _tlb_htw_req2_valid_d_46)
    _tlb_htw_req2_pending_d_47 = (((htw_lsu_req_taken == lit(1, width: 1)) & (tlb_htw_req2_pending_q == lit(0, width: 1))) & (htw_lsuptr_q == lit(2, width: 2)))
    _tlb_htw_req2_pending_d_48 = (((pte0_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req2_pending_q == lit(1, width: 1))) & (pte0_score_ptr_q == lit(2, width: 2)))
    _tlb_htw_req2_pending_d_49 = (((pte1_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req2_pending_q == lit(1, width: 1))) & (pte1_score_ptr_q == lit(2, width: 2)))
    _tlb_htw_req2_pending_d_50 = mux(_tlb_htw_req2_pending_d_48, lit(0, width: 1), mux(_tlb_htw_req2_pending_d_49, lit(0, width: 1), tlb_htw_req2_pending_q))
    tlb_htw_req2_pending_d <= mux(_tlb_htw_req2_pending_d_47, lit(1, width: 1), _tlb_htw_req2_pending_d_50)
    tlb_htw_req2_way_d <= mux(_tlb_htw_req2_valid_d_43, tlb_htw_req_way, tlb_htw_req2_way_q)
    tlb_htw_req2_tag_act <= (tlb_delayed_act[2] | tlb_htw_req2_valid_q)
    tlb_htw_req2_clr_resv_ue <= ((pte0_seq_clr_resv_ue & (pte0_score_ptr_q == lit(2, width: 2))) | (pte1_seq_clr_resv_ue & (pte1_score_ptr_q == lit(2, width: 2))))
    htw_req2_valid <= tlb_htw_req2_valid_q
    htw_req2_thdid <= tlb_htw_req2_tag_q[47..44]
    htw_req2_type <= tlb_htw_req2_tag_q[39..38]
    pte_ra_2_spsize4K <= cat(
      tlb_htw_req2_way_q[79..50], tlb_htw_req2_way_q[28], tlb_htw_req2_tag_q[77..70],
      lit(0, width: 3)
    )
    pte_ra_2_spsize64K <= cat(tlb_htw_req2_way_q[79..53], tlb_htw_req2_tag_q[85..74], lit(0, width: 3))
    pte_ra_2 <= mux((tlb_htw_req2_way_q[33..30] == lit(3, width: 4)), pte_ra_2_spsize64K, pte_ra_2_spsize4K)
    _tlb_htw_req3_valid_d_51 = (((tlb_htw_req_valid == lit(1, width: 1)) & (tlb_htw_req3_valid_q == lit(0, width: 1))) & (htw_inptr_q == lit(3, width: 2)))
    _tlb_htw_req3_valid_d_52 = (((pte0_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req3_valid_q == lit(1, width: 1))) & (pte0_score_ptr_q == lit(3, width: 2)))
    _tlb_htw_req3_valid_d_53 = (((pte1_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req3_valid_q == lit(1, width: 1))) & (pte1_score_ptr_q == lit(3, width: 2)))
    _tlb_htw_req3_valid_d_54 = mux(_tlb_htw_req3_valid_d_52, lit(0, width: 1), mux(_tlb_htw_req3_valid_d_53, lit(0, width: 1), tlb_htw_req3_valid_q))
    tlb_htw_req3_valid_d <= mux(_tlb_htw_req3_valid_d_51, lit(1, width: 1), _tlb_htw_req3_valid_d_54)
    _tlb_htw_req3_pending_d_55 = (((htw_lsu_req_taken == lit(1, width: 1)) & (tlb_htw_req3_pending_q == lit(0, width: 1))) & (htw_lsuptr_q == lit(3, width: 2)))
    _tlb_htw_req3_pending_d_56 = (((pte0_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req3_pending_q == lit(1, width: 1))) & (pte0_score_ptr_q == lit(3, width: 2)))
    _tlb_htw_req3_pending_d_57 = (((pte1_reload_req_taken == lit(1, width: 1)) & (tlb_htw_req3_pending_q == lit(1, width: 1))) & (pte1_score_ptr_q == lit(3, width: 2)))
    _tlb_htw_req3_pending_d_58 = mux(_tlb_htw_req3_pending_d_56, lit(0, width: 1), mux(_tlb_htw_req3_pending_d_57, lit(0, width: 1), tlb_htw_req3_pending_q))
    tlb_htw_req3_pending_d <= mux(_tlb_htw_req3_pending_d_55, lit(1, width: 1), _tlb_htw_req3_pending_d_58)
    tlb_htw_req3_way_d <= mux(_tlb_htw_req3_valid_d_51, tlb_htw_req_way, tlb_htw_req3_way_q)
    tlb_htw_req3_tag_act <= (tlb_delayed_act[1] | tlb_htw_req3_valid_q)
    tlb_htw_req3_clr_resv_ue <= ((pte0_seq_clr_resv_ue & (pte0_score_ptr_q == lit(3, width: 2))) | (pte1_seq_clr_resv_ue & (pte1_score_ptr_q == lit(3, width: 2))))
    htw_req3_valid <= tlb_htw_req3_valid_q
    htw_req3_thdid <= tlb_htw_req3_tag_q[47..44]
    htw_req3_type <= tlb_htw_req3_tag_q[39..38]
    pte_ra_3_spsize4K <= cat(
      tlb_htw_req3_way_q[79..50], tlb_htw_req3_way_q[28], tlb_htw_req3_tag_q[77..70],
      lit(0, width: 3)
    )
    pte_ra_3_spsize64K <= cat(tlb_htw_req3_way_q[79..53], tlb_htw_req3_tag_q[85..74], lit(0, width: 3))
    pte_ra_3 <= mux((tlb_htw_req3_way_q[33..30] == lit(3, width: 4)), pte_ra_3_spsize64K, pte_ra_3_spsize4K)
    htw_tag5_clr_resv_d <= mux((reduce_or((tlb_htw_req_tag[47..46] & (~tlb_ctl_tag4_flush))) == lit(1, width: 1)), htw_tag4_clr_resv_q, lit(0, width: 4))
    htw_resv_valid_vec <= cat(
      tlb_htw_req0_tag_q[17], tlb_htw_req1_tag_q[17], tlb_htw_req2_tag_q[17], tlb_htw_req3_tag_q[17]
    )
    htw_resv0_tag3_lpid_match <= (htw_tag3_q[31..24] == tlb_htw_req0_tag_q[31..24])
    htw_resv0_tag3_pid_match <= (htw_tag3_q[69..56] == tlb_htw_req0_tag_q[69..56])
    htw_resv0_tag3_as_match <= (htw_tag3_q[49] == tlb_htw_req0_tag_q[49])
    htw_resv0_tag3_gs_match <= (htw_tag3_q[50] == tlb_htw_req0_tag_q[50])
    _htw_resv0_tag3_epn_loc_match_59 = ((htw_tag3_q[121..70] == tlb_htw_req0_tag_q[121..70]) & (htw_tag3_q[43..40] == lit(1, width: 4)))
    _htw_resv0_tag3_epn_loc_match_60 = ((htw_tag3_q[121..74] == tlb_htw_req0_tag_q[121..74]) & (htw_tag3_q[43..40] == lit(3, width: 4)))
    _htw_resv0_tag3_epn_loc_match_61 = ((htw_tag3_q[121..78] == tlb_htw_req0_tag_q[121..78]) & (htw_tag3_q[43..40] == lit(5, width: 4)))
    _htw_resv0_tag3_epn_loc_match_62 = ((_htw_resv0_tag3_epn_loc_match_59 | _htw_resv0_tag3_epn_loc_match_60) | _htw_resv0_tag3_epn_loc_match_61)
    _htw_resv0_tag3_epn_loc_match_63 = ((htw_tag3_q[121..82] == tlb_htw_req0_tag_q[121..82]) & (htw_tag3_q[43..40] == lit(7, width: 4)))
    _htw_resv0_tag3_epn_loc_match_64 = ((htw_tag3_q[121..88] == tlb_htw_req0_tag_q[121..88]) & (htw_tag3_q[43..40] == lit(10, width: 4)))
    htw_resv0_tag3_epn_loc_match <= ((_htw_resv0_tag3_epn_loc_match_62 | _htw_resv0_tag3_epn_loc_match_63) | _htw_resv0_tag3_epn_loc_match_64)
    _htw_resv0_tag3_epn_glob_match_65 = (((htw_tag3_q[90..70] == tlb_htw_req0_tag_q[90..70]) & (htw_tag3_q[43..40] == lit(1, width: 4))) | ((htw_tag3_q[90..74] == tlb_htw_req0_tag_q[90..74]) & (htw_tag3_q[43..40] == lit(3, width: 4))))
    _htw_resv0_tag3_epn_glob_match_66 = (_htw_resv0_tag3_epn_glob_match_65 | ((htw_tag3_q[90..78] == tlb_htw_req0_tag_q[90..78]) & (htw_tag3_q[43..40] == lit(5, width: 4))))
    _htw_resv0_tag3_epn_glob_match_67 = (_htw_resv0_tag3_epn_glob_match_66 | ((htw_tag3_q[90..82] == tlb_htw_req0_tag_q[90..82]) & (htw_tag3_q[43..40] == lit(7, width: 4))))
    _htw_resv0_tag3_epn_glob_match_68 = ((htw_tag3_q[90..88] == tlb_htw_req0_tag_q[90..88]) & (htw_tag3_q[43..40] == lit(10, width: 4)))
    htw_resv0_tag3_epn_glob_match <= (_htw_resv0_tag3_epn_glob_match_67 | _htw_resv0_tag3_epn_glob_match_68)
    htw_resv1_tag3_lpid_match <= (htw_tag3_q[31..24] == tlb_htw_req1_tag_q[31..24])
    htw_resv1_tag3_pid_match <= (htw_tag3_q[69..56] == tlb_htw_req1_tag_q[69..56])
    htw_resv1_tag3_as_match <= (htw_tag3_q[49] == tlb_htw_req1_tag_q[49])
    htw_resv1_tag3_gs_match <= (htw_tag3_q[50] == tlb_htw_req1_tag_q[50])
    _htw_resv1_tag3_epn_loc_match_69 = ((htw_tag3_q[121..70] == tlb_htw_req1_tag_q[121..70]) & (htw_tag3_q[43..40] == lit(1, width: 4)))
    _htw_resv1_tag3_epn_loc_match_70 = ((htw_tag3_q[121..74] == tlb_htw_req1_tag_q[121..74]) & (htw_tag3_q[43..40] == lit(3, width: 4)))
    _htw_resv1_tag3_epn_loc_match_71 = ((htw_tag3_q[121..78] == tlb_htw_req1_tag_q[121..78]) & (htw_tag3_q[43..40] == lit(5, width: 4)))
    _htw_resv1_tag3_epn_loc_match_72 = ((_htw_resv1_tag3_epn_loc_match_69 | _htw_resv1_tag3_epn_loc_match_70) | _htw_resv1_tag3_epn_loc_match_71)
    _htw_resv1_tag3_epn_loc_match_73 = ((htw_tag3_q[121..82] == tlb_htw_req1_tag_q[121..82]) & (htw_tag3_q[43..40] == lit(7, width: 4)))
    _htw_resv1_tag3_epn_loc_match_74 = ((htw_tag3_q[121..88] == tlb_htw_req1_tag_q[121..88]) & (htw_tag3_q[43..40] == lit(10, width: 4)))
    htw_resv1_tag3_epn_loc_match <= ((_htw_resv1_tag3_epn_loc_match_72 | _htw_resv1_tag3_epn_loc_match_73) | _htw_resv1_tag3_epn_loc_match_74)
    _htw_resv1_tag3_epn_glob_match_75 = (((htw_tag3_q[90..70] == tlb_htw_req1_tag_q[90..70]) & (htw_tag3_q[43..40] == lit(1, width: 4))) | ((htw_tag3_q[90..74] == tlb_htw_req1_tag_q[90..74]) & (htw_tag3_q[43..40] == lit(3, width: 4))))
    _htw_resv1_tag3_epn_glob_match_76 = (_htw_resv1_tag3_epn_glob_match_75 | ((htw_tag3_q[90..78] == tlb_htw_req1_tag_q[90..78]) & (htw_tag3_q[43..40] == lit(5, width: 4))))
    _htw_resv1_tag3_epn_glob_match_77 = (_htw_resv1_tag3_epn_glob_match_76 | ((htw_tag3_q[90..82] == tlb_htw_req1_tag_q[90..82]) & (htw_tag3_q[43..40] == lit(7, width: 4))))
    _htw_resv1_tag3_epn_glob_match_78 = ((htw_tag3_q[90..88] == tlb_htw_req1_tag_q[90..88]) & (htw_tag3_q[43..40] == lit(10, width: 4)))
    htw_resv1_tag3_epn_glob_match <= (_htw_resv1_tag3_epn_glob_match_77 | _htw_resv1_tag3_epn_glob_match_78)
    htw_resv2_tag3_lpid_match <= (htw_tag3_q[31..24] == tlb_htw_req2_tag_q[31..24])
    htw_resv2_tag3_pid_match <= (htw_tag3_q[69..56] == tlb_htw_req2_tag_q[69..56])
    htw_resv2_tag3_as_match <= (htw_tag3_q[49] == tlb_htw_req2_tag_q[49])
    htw_resv2_tag3_gs_match <= (htw_tag3_q[50] == tlb_htw_req2_tag_q[50])
    _htw_resv2_tag3_epn_loc_match_79 = ((htw_tag3_q[121..70] == tlb_htw_req2_tag_q[121..70]) & (htw_tag3_q[43..40] == lit(1, width: 4)))
    _htw_resv2_tag3_epn_loc_match_80 = ((htw_tag3_q[121..74] == tlb_htw_req2_tag_q[121..74]) & (htw_tag3_q[43..40] == lit(3, width: 4)))
    _htw_resv2_tag3_epn_loc_match_81 = ((htw_tag3_q[121..78] == tlb_htw_req2_tag_q[121..78]) & (htw_tag3_q[43..40] == lit(5, width: 4)))
    _htw_resv2_tag3_epn_loc_match_82 = ((_htw_resv2_tag3_epn_loc_match_79 | _htw_resv2_tag3_epn_loc_match_80) | _htw_resv2_tag3_epn_loc_match_81)
    _htw_resv2_tag3_epn_loc_match_83 = ((htw_tag3_q[121..82] == tlb_htw_req2_tag_q[121..82]) & (htw_tag3_q[43..40] == lit(7, width: 4)))
    _htw_resv2_tag3_epn_loc_match_84 = ((htw_tag3_q[121..88] == tlb_htw_req2_tag_q[121..88]) & (htw_tag3_q[43..40] == lit(10, width: 4)))
    htw_resv2_tag3_epn_loc_match <= ((_htw_resv2_tag3_epn_loc_match_82 | _htw_resv2_tag3_epn_loc_match_83) | _htw_resv2_tag3_epn_loc_match_84)
    _htw_resv2_tag3_epn_glob_match_85 = (((htw_tag3_q[90..70] == tlb_htw_req2_tag_q[90..70]) & (htw_tag3_q[43..40] == lit(1, width: 4))) | ((htw_tag3_q[90..74] == tlb_htw_req2_tag_q[90..74]) & (htw_tag3_q[43..40] == lit(3, width: 4))))
    _htw_resv2_tag3_epn_glob_match_86 = (_htw_resv2_tag3_epn_glob_match_85 | ((htw_tag3_q[90..78] == tlb_htw_req2_tag_q[90..78]) & (htw_tag3_q[43..40] == lit(5, width: 4))))
    _htw_resv2_tag3_epn_glob_match_87 = (_htw_resv2_tag3_epn_glob_match_86 | ((htw_tag3_q[90..82] == tlb_htw_req2_tag_q[90..82]) & (htw_tag3_q[43..40] == lit(7, width: 4))))
    _htw_resv2_tag3_epn_glob_match_88 = ((htw_tag3_q[90..88] == tlb_htw_req2_tag_q[90..88]) & (htw_tag3_q[43..40] == lit(10, width: 4)))
    htw_resv2_tag3_epn_glob_match <= (_htw_resv2_tag3_epn_glob_match_87 | _htw_resv2_tag3_epn_glob_match_88)
    htw_resv3_tag3_lpid_match <= (htw_tag3_q[31..24] == tlb_htw_req3_tag_q[31..24])
    htw_resv3_tag3_pid_match <= (htw_tag3_q[69..56] == tlb_htw_req3_tag_q[69..56])
    htw_resv3_tag3_as_match <= (htw_tag3_q[49] == tlb_htw_req3_tag_q[49])
    htw_resv3_tag3_gs_match <= (htw_tag3_q[50] == tlb_htw_req3_tag_q[50])
    _htw_resv3_tag3_epn_loc_match_89 = ((htw_tag3_q[121..70] == tlb_htw_req3_tag_q[121..70]) & (htw_tag3_q[43..40] == lit(1, width: 4)))
    _htw_resv3_tag3_epn_loc_match_90 = ((htw_tag3_q[121..74] == tlb_htw_req3_tag_q[121..74]) & (htw_tag3_q[43..40] == lit(3, width: 4)))
    _htw_resv3_tag3_epn_loc_match_91 = ((htw_tag3_q[121..78] == tlb_htw_req3_tag_q[121..78]) & (htw_tag3_q[43..40] == lit(5, width: 4)))
    _htw_resv3_tag3_epn_loc_match_92 = ((_htw_resv3_tag3_epn_loc_match_89 | _htw_resv3_tag3_epn_loc_match_90) | _htw_resv3_tag3_epn_loc_match_91)
    _htw_resv3_tag3_epn_loc_match_93 = ((htw_tag3_q[121..82] == tlb_htw_req3_tag_q[121..82]) & (htw_tag3_q[43..40] == lit(7, width: 4)))
    _htw_resv3_tag3_epn_loc_match_94 = ((htw_tag3_q[121..88] == tlb_htw_req3_tag_q[121..88]) & (htw_tag3_q[43..40] == lit(10, width: 4)))
    htw_resv3_tag3_epn_loc_match <= ((_htw_resv3_tag3_epn_loc_match_92 | _htw_resv3_tag3_epn_loc_match_93) | _htw_resv3_tag3_epn_loc_match_94)
    _htw_resv3_tag3_epn_glob_match_95 = (((htw_tag3_q[90..70] == tlb_htw_req3_tag_q[90..70]) & (htw_tag3_q[43..40] == lit(1, width: 4))) | ((htw_tag3_q[90..74] == tlb_htw_req3_tag_q[90..74]) & (htw_tag3_q[43..40] == lit(3, width: 4))))
    _htw_resv3_tag3_epn_glob_match_96 = (_htw_resv3_tag3_epn_glob_match_95 | ((htw_tag3_q[90..78] == tlb_htw_req3_tag_q[90..78]) & (htw_tag3_q[43..40] == lit(5, width: 4))))
    _htw_resv3_tag3_epn_glob_match_97 = (_htw_resv3_tag3_epn_glob_match_96 | ((htw_tag3_q[90..82] == tlb_htw_req3_tag_q[90..82]) & (htw_tag3_q[43..40] == lit(7, width: 4))))
    _htw_resv3_tag3_epn_glob_match_98 = ((htw_tag3_q[90..88] == tlb_htw_req3_tag_q[90..88]) & (htw_tag3_q[43..40] == lit(10, width: 4)))
    htw_resv3_tag3_epn_glob_match <= (_htw_resv3_tag3_epn_glob_match_97 | _htw_resv3_tag3_epn_glob_match_98)
    pte0_score_act <= (((reduce_or(pte0_seq_q) | reduce_or(htw_seq_q)) | mmucr2_act_override) & xu_mm_ccr2_notlb_b)
    pte0_score_ptr_d <= mux((pte0_seq_score_load == lit(1, width: 1)), htw_lsuptr_q, pte0_score_ptr_q)
    _pte0_score_cl_offset_d_99 = mux(((pte0_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(3, width: 2))), pte_ra_3[5..3], pte0_score_cl_offset_q)
    _pte0_score_cl_offset_d_100 = mux(((pte0_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(2, width: 2))), pte_ra_2[5..3], _pte0_score_cl_offset_d_99)
    _pte0_score_cl_offset_d_101 = mux(((pte0_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(1, width: 2))), pte_ra_1[5..3], _pte0_score_cl_offset_d_100)
    pte0_score_cl_offset_d <= mux(((pte0_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(0, width: 2))), pte_ra_0[5..3], _pte0_score_cl_offset_d_101)
    _pte0_score_ibit_d_102 = mux(((pte0_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(3, width: 2))), tlb_htw_req3_way_q[37], pte0_score_ibit_q)
    _pte0_score_ibit_d_103 = mux(((pte0_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(2, width: 2))), tlb_htw_req2_way_q[37], _pte0_score_ibit_d_102)
    _pte0_score_ibit_d_104 = mux(((pte0_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(1, width: 2))), tlb_htw_req1_way_q[37], _pte0_score_ibit_d_103)
    pte0_score_ibit_d <= mux(((pte0_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(0, width: 2))), tlb_htw_req0_way_q[37], _pte0_score_ibit_d_104)
    pte0_score_pending_d <= mux((pte0_seq_score_load == lit(1, width: 1)), lit(1, width: 1), mux((pte0_seq_score_done == lit(1, width: 1)), lit(0, width: 1), pte0_score_pending_q))
    _pte0_score_dataval_d_105 = (((pte0_score_pending_q == lit(1, width: 1)) & (reld_data_vld_tp2_q == lit(1, width: 1))) & (reld_ditc_tp2_q == lit(0, width: 1)))
    _pte0_score_dataval_d_106 = ((_pte0_score_dataval_d_105 & (reld_crit_qw_tp2_q == lit(1, width: 1))) & (reld_qw_tp2_q == pte0_score_cl_offset_q[2..1]))
    _pte0_score_dataval_d_107 = mux((_pte0_score_dataval_d_106 & (reld_core_tag_tp2_q == lit(12, width: 5))), lit(1, width: 1), pte0_score_dataval_q)
    pte0_score_dataval_d <= mux(((pte0_seq_score_load == lit(1, width: 1)) | (pte0_seq_data_retry == lit(1, width: 1))), lit(0, width: 1), _pte0_score_dataval_d_107)
    pte1_score_act <= (((reduce_or(pte1_seq_q) | reduce_or(htw_seq_q)) | mmucr2_act_override) & xu_mm_ccr2_notlb_b)
    pte1_score_ptr_d <= mux((pte1_seq_score_load == lit(1, width: 1)), htw_lsuptr_q, pte1_score_ptr_q)
    _pte1_score_cl_offset_d_108 = mux(((pte1_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(3, width: 2))), pte_ra_3[5..3], pte1_score_cl_offset_q)
    _pte1_score_cl_offset_d_109 = mux(((pte1_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(2, width: 2))), pte_ra_2[5..3], _pte1_score_cl_offset_d_108)
    _pte1_score_cl_offset_d_110 = mux(((pte1_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(1, width: 2))), pte_ra_1[5..3], _pte1_score_cl_offset_d_109)
    pte1_score_cl_offset_d <= mux(((pte1_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(0, width: 2))), pte_ra_0[5..3], _pte1_score_cl_offset_d_110)
    _pte1_score_ibit_d_111 = mux(((pte1_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(3, width: 2))), tlb_htw_req3_way_q[37], pte1_score_ibit_q)
    _pte1_score_ibit_d_112 = mux(((pte1_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(2, width: 2))), tlb_htw_req2_way_q[37], _pte1_score_ibit_d_111)
    _pte1_score_ibit_d_113 = mux(((pte1_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(1, width: 2))), tlb_htw_req1_way_q[37], _pte1_score_ibit_d_112)
    pte1_score_ibit_d <= mux(((pte1_seq_score_load == lit(1, width: 1)) & (htw_lsuptr_q == lit(0, width: 2))), tlb_htw_req0_way_q[37], _pte1_score_ibit_d_113)
    pte1_score_pending_d <= mux((pte1_seq_score_load == lit(1, width: 1)), lit(1, width: 1), mux((pte1_seq_score_done == lit(1, width: 1)), lit(0, width: 1), pte1_score_pending_q))
    _pte1_score_dataval_d_114 = (((pte1_score_pending_q == lit(1, width: 1)) & (reld_data_vld_tp2_q == lit(1, width: 1))) & (reld_ditc_tp2_q == lit(0, width: 1)))
    _pte1_score_dataval_d_115 = ((_pte1_score_dataval_d_114 & (reld_crit_qw_tp2_q == lit(1, width: 1))) & (reld_qw_tp2_q == pte1_score_cl_offset_q[2..1]))
    _pte1_score_dataval_d_116 = mux((_pte1_score_dataval_d_115 & (reld_core_tag_tp2_q == lit(13, width: 5))), lit(1, width: 1), pte1_score_dataval_q)
    pte1_score_dataval_d <= mux(((pte1_seq_score_load == lit(1, width: 1)) | (pte1_seq_data_retry == lit(1, width: 1))), lit(0, width: 1), _pte1_score_dataval_d_116)
    _htw_inptr_d_117 = (((htw_inptr_q == lit(0, width: 2)) & (tlb_htw_req0_valid_q == lit(0, width: 1))) & (tlb_htw_req1_valid_q == lit(0, width: 1)))
    _htw_inptr_d_118 = (((htw_inptr_q == lit(0, width: 2)) & (tlb_htw_req0_valid_q == lit(0, width: 1))) & (tlb_htw_req1_valid_q == lit(1, width: 1)))
    _htw_inptr_d_119 = ((_htw_inptr_d_118 & (tlb_htw_req2_valid_q == lit(0, width: 1))) & (tlb_htw_req_valid == lit(1, width: 1)))
    _htw_inptr_d_120 = ((_htw_inptr_d_118 & (tlb_htw_req2_valid_q == lit(1, width: 1))) & (tlb_htw_req3_valid_q == lit(0, width: 1)))
    _htw_inptr_d_121 = (((htw_inptr_q == lit(1, width: 2)) & (tlb_htw_req1_valid_q == lit(0, width: 1))) & (tlb_htw_req2_valid_q == lit(0, width: 1)))
    _htw_inptr_d_122 = (((htw_inptr_q == lit(1, width: 2)) & (tlb_htw_req1_valid_q == lit(0, width: 1))) & (tlb_htw_req2_valid_q == lit(1, width: 1)))
    _htw_inptr_d_123 = ((_htw_inptr_d_122 & (tlb_htw_req3_valid_q == lit(0, width: 1))) & (tlb_htw_req_valid == lit(1, width: 1)))
    _htw_inptr_d_124 = ((_htw_inptr_d_122 & (tlb_htw_req3_valid_q == lit(1, width: 1))) & (tlb_htw_req0_valid_q == lit(0, width: 1)))
    _htw_inptr_d_125 = (((htw_inptr_q == lit(2, width: 2)) & (tlb_htw_req2_valid_q == lit(0, width: 1))) & (tlb_htw_req3_valid_q == lit(0, width: 1)))
    _htw_inptr_d_126 = (((htw_inptr_q == lit(2, width: 2)) & (tlb_htw_req2_valid_q == lit(0, width: 1))) & (tlb_htw_req3_valid_q == lit(1, width: 1)))
    _htw_inptr_d_127 = ((_htw_inptr_d_126 & (tlb_htw_req0_valid_q == lit(0, width: 1))) & (tlb_htw_req_valid == lit(1, width: 1)))
    _htw_inptr_d_128 = ((_htw_inptr_d_126 & (tlb_htw_req0_valid_q == lit(1, width: 1))) & (tlb_htw_req1_valid_q == lit(0, width: 1)))
    _htw_inptr_d_129 = (((htw_inptr_q == lit(3, width: 2)) & (tlb_htw_req3_valid_q == lit(0, width: 1))) & (tlb_htw_req0_valid_q == lit(0, width: 1)))
    _htw_inptr_d_130 = (((htw_inptr_q == lit(3, width: 2)) & (tlb_htw_req3_valid_q == lit(0, width: 1))) & (tlb_htw_req0_valid_q == lit(1, width: 1)))
    _htw_inptr_d_131 = ((_htw_inptr_d_130 & (tlb_htw_req1_valid_q == lit(0, width: 1))) & (tlb_htw_req_valid == lit(1, width: 1)))
    _htw_inptr_d_132 = ((_htw_inptr_d_130 & (tlb_htw_req1_valid_q == lit(1, width: 1))) & (tlb_htw_req2_valid_q == lit(0, width: 1)))
    _htw_inptr_d_133 = mux(((ptereload_ptr_q == lit(1, width: 1)) & (ptereload_req_taken == lit(1, width: 1))), pte1_score_ptr_q, htw_inptr_q)
    _htw_inptr_d_134 = mux(((ptereload_ptr_q == lit(0, width: 1)) & (ptereload_req_taken == lit(1, width: 1))), pte0_score_ptr_q, _htw_inptr_d_133)
    _htw_inptr_d_135 = mux((_htw_inptr_d_132 & (tlb_htw_req_valid == lit(1, width: 1))), lit(2, width: 2), _htw_inptr_d_134)
    _htw_inptr_d_136 = mux((_htw_inptr_d_129 & (tlb_htw_req_valid == lit(1, width: 1))), lit(0, width: 2), mux(_htw_inptr_d_131, lit(1, width: 2), _htw_inptr_d_135))
    _htw_inptr_d_137 = mux((_htw_inptr_d_128 & (tlb_htw_req_valid == lit(1, width: 1))), lit(1, width: 2), _htw_inptr_d_136)
    _htw_inptr_d_138 = mux((_htw_inptr_d_125 & (tlb_htw_req_valid == lit(1, width: 1))), lit(3, width: 2), mux(_htw_inptr_d_127, lit(0, width: 2), _htw_inptr_d_137))
    _htw_inptr_d_139 = mux((_htw_inptr_d_124 & (tlb_htw_req_valid == lit(1, width: 1))), lit(0, width: 2), _htw_inptr_d_138)
    _htw_inptr_d_140 = mux((_htw_inptr_d_121 & (tlb_htw_req_valid == lit(1, width: 1))), lit(2, width: 2), mux(_htw_inptr_d_123, lit(3, width: 2), _htw_inptr_d_139))
    _htw_inptr_d_141 = mux((_htw_inptr_d_120 & (tlb_htw_req_valid == lit(1, width: 1))), lit(3, width: 2), _htw_inptr_d_140)
    htw_inptr_d <= mux((_htw_inptr_d_117 & (tlb_htw_req_valid == lit(1, width: 1))), lit(1, width: 2), mux(_htw_inptr_d_119, lit(2, width: 2), _htw_inptr_d_141))
    _htw_lsuptr_d_142 = (_tlb_htw_req_valid_vec_2 & ((pte1_score_pending_q == lit(0, width: 1)) | (pte1_score_ptr_q != lit(0, width: 2))))
    _htw_lsuptr_d_143 = (_tlb_htw_req_valid_vec_4 & ((pte1_score_pending_q == lit(0, width: 1)) | (pte1_score_ptr_q != lit(1, width: 2))))
    _htw_lsuptr_d_144 = (((htw_lsuptr_q == lit(0, width: 2)) & (_htw_lsuptr_d_142 == lit(0, width: 1))) & (_htw_lsuptr_d_143 == lit(1, width: 1)))
    _htw_lsuptr_d_145 = (((htw_lsuptr_q == lit(0, width: 2)) & (_htw_lsuptr_d_142 == lit(0, width: 1))) & (_htw_lsuptr_d_143 == lit(0, width: 1)))
    _htw_lsuptr_d_146 = (_tlb_htw_req_valid_vec_6 & ((pte1_score_pending_q == lit(0, width: 1)) | (pte1_score_ptr_q != lit(2, width: 2))))
    _htw_lsuptr_d_147 = (_tlb_htw_req_valid_vec_8 & ((pte1_score_pending_q == lit(0, width: 1)) | (pte1_score_ptr_q != lit(3, width: 2))))
    _htw_lsuptr_d_148 = ((_htw_lsuptr_d_145 & (_htw_lsuptr_d_146 == lit(0, width: 1))) & (_htw_lsuptr_d_147 == lit(1, width: 1)))
    _htw_lsuptr_d_149 = (((htw_lsuptr_q == lit(1, width: 2)) & (_htw_lsuptr_d_143 == lit(0, width: 1))) & (_htw_lsuptr_d_146 == lit(1, width: 1)))
    _htw_lsuptr_d_150 = (((htw_lsuptr_q == lit(1, width: 2)) & (_htw_lsuptr_d_143 == lit(0, width: 1))) & (_htw_lsuptr_d_146 == lit(0, width: 1)))
    _htw_lsuptr_d_151 = ((_htw_lsuptr_d_150 & (_htw_lsuptr_d_147 == lit(0, width: 1))) & (_htw_lsuptr_d_142 == lit(1, width: 1)))
    _htw_lsuptr_d_152 = (((htw_lsuptr_q == lit(2, width: 2)) & (_htw_lsuptr_d_146 == lit(0, width: 1))) & (_htw_lsuptr_d_147 == lit(1, width: 1)))
    _htw_lsuptr_d_153 = (((htw_lsuptr_q == lit(2, width: 2)) & (_htw_lsuptr_d_146 == lit(0, width: 1))) & (_htw_lsuptr_d_147 == lit(0, width: 1)))
    _htw_lsuptr_d_154 = ((_htw_lsuptr_d_153 & (_htw_lsuptr_d_142 == lit(0, width: 1))) & (_htw_lsuptr_d_143 == lit(1, width: 1)))
    _htw_lsuptr_d_155 = (((htw_lsuptr_q == lit(3, width: 2)) & (_htw_lsuptr_d_147 == lit(0, width: 1))) & (_htw_lsuptr_d_142 == lit(1, width: 1)))
    _htw_lsuptr_d_156 = (((htw_lsuptr_q == lit(3, width: 2)) & (_htw_lsuptr_d_147 == lit(0, width: 1))) & (_htw_lsuptr_d_142 == lit(0, width: 1)))
    _htw_lsuptr_d_157 = ((_htw_lsuptr_d_156 & (_htw_lsuptr_d_143 == lit(0, width: 1))) & (_htw_lsuptr_d_146 == lit(1, width: 1)))
    _htw_lsuptr_d_158 = mux((_htw_lsuptr_d_156 & (_htw_lsuptr_d_143 == lit(1, width: 1))), lit(1, width: 2), mux(_htw_lsuptr_d_157, lit(2, width: 2), htw_lsuptr_q))
    _htw_lsuptr_d_159 = mux(_htw_lsuptr_d_154, lit(1, width: 2), mux(_htw_lsuptr_d_155, lit(0, width: 2), _htw_lsuptr_d_158))
    _htw_lsuptr_d_160 = mux((_htw_lsuptr_d_153 & (_htw_lsuptr_d_142 == lit(1, width: 1))), lit(0, width: 2), _htw_lsuptr_d_159)
    _htw_lsuptr_d_161 = mux(_htw_lsuptr_d_151, lit(0, width: 2), mux(_htw_lsuptr_d_152, lit(3, width: 2), _htw_lsuptr_d_160))
    _htw_lsuptr_d_162 = mux((_htw_lsuptr_d_150 & (_htw_lsuptr_d_147 == lit(1, width: 1))), lit(3, width: 2), _htw_lsuptr_d_161)
    _htw_lsuptr_d_163 = mux(_htw_lsuptr_d_148, lit(3, width: 2), mux(_htw_lsuptr_d_149, lit(2, width: 2), _htw_lsuptr_d_162))
    _htw_lsuptr_d_164 = mux((_htw_lsuptr_d_145 & (_htw_lsuptr_d_146 == lit(1, width: 1))), lit(2, width: 2), _htw_lsuptr_d_163)
    htw_lsuptr_d <= mux(_htw_lsuptr_d_144, lit(1, width: 2), _htw_lsuptr_d_164)
    tlb_htw_req_valid_notpend_vec <= cat(
      (tlb_htw_req0_valid_q & (~tlb_htw_req0_pending_q)),
      (tlb_htw_req1_valid_q & (~tlb_htw_req1_pending_q)),
      (tlb_htw_req2_valid_q & (~tlb_htw_req2_pending_q)),
      (tlb_htw_req3_valid_q & (~tlb_htw_req3_pending_q))
    )
    _htw_lsuptr_alt_d_165 = (((htw_lsuptr_q == lit(0, width: 2)) & (tlb_htw_req_valid_notpend_vec[3] == lit(1, width: 1))) & (htw_lsu_req_taken == lit(1, width: 1)))
    _htw_lsuptr_alt_d_166 = (((htw_lsuptr_q == lit(1, width: 2)) & (tlb_htw_req_valid_notpend_vec[2] == lit(1, width: 1))) & (htw_lsu_req_taken == lit(1, width: 1)))
    _htw_lsuptr_alt_d_167 = (((htw_lsuptr_q == lit(2, width: 2)) & (tlb_htw_req_valid_notpend_vec[1] == lit(1, width: 1))) & (htw_lsu_req_taken == lit(1, width: 1)))
    _htw_lsuptr_alt_d_168 = (((htw_lsuptr_q == lit(3, width: 2)) & (tlb_htw_req_valid_notpend_vec[0] == lit(1, width: 1))) & (htw_lsu_req_taken == lit(1, width: 1)))
    _htw_lsuptr_alt_d_169 = (((htw_lsuptr_q == lit(0, width: 2)) & (tlb_htw_req_valid_notpend_vec[3] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[2] == lit(1, width: 1)))
    _htw_lsuptr_alt_d_170 = (((htw_lsuptr_q == lit(0, width: 2)) & (tlb_htw_req_valid_notpend_vec[3] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[2] == lit(0, width: 1)))
    _htw_lsuptr_alt_d_171 = ((_htw_lsuptr_alt_d_170 & (tlb_htw_req_valid_notpend_vec[1] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[0] == lit(1, width: 1)))
    _htw_lsuptr_alt_d_172 = (((htw_lsuptr_q == lit(1, width: 2)) & (tlb_htw_req_valid_notpend_vec[2] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[1] == lit(1, width: 1)))
    _htw_lsuptr_alt_d_173 = (((htw_lsuptr_q == lit(1, width: 2)) & (tlb_htw_req_valid_notpend_vec[2] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[1] == lit(0, width: 1)))
    _htw_lsuptr_alt_d_174 = ((_htw_lsuptr_alt_d_173 & (tlb_htw_req_valid_notpend_vec[0] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[3] == lit(1, width: 1)))
    _htw_lsuptr_alt_d_175 = (((htw_lsuptr_q == lit(2, width: 2)) & (tlb_htw_req_valid_notpend_vec[1] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[0] == lit(1, width: 1)))
    _htw_lsuptr_alt_d_176 = (((htw_lsuptr_q == lit(2, width: 2)) & (tlb_htw_req_valid_notpend_vec[1] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[0] == lit(0, width: 1)))
    _htw_lsuptr_alt_d_177 = ((_htw_lsuptr_alt_d_176 & (tlb_htw_req_valid_notpend_vec[3] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[2] == lit(1, width: 1)))
    _htw_lsuptr_alt_d_178 = (((htw_lsuptr_q == lit(3, width: 2)) & (tlb_htw_req_valid_notpend_vec[0] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[3] == lit(1, width: 1)))
    _htw_lsuptr_alt_d_179 = (((htw_lsuptr_q == lit(3, width: 2)) & (tlb_htw_req_valid_notpend_vec[0] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[3] == lit(0, width: 1)))
    _htw_lsuptr_alt_d_180 = ((_htw_lsuptr_alt_d_179 & (tlb_htw_req_valid_notpend_vec[2] == lit(0, width: 1))) & (tlb_htw_req_valid_notpend_vec[1] == lit(1, width: 1)))
    _htw_lsuptr_alt_d_181 = mux((_htw_lsuptr_alt_d_179 & (tlb_htw_req_valid_notpend_vec[2] == lit(1, width: 1))), lit(1, width: 2), mux(_htw_lsuptr_alt_d_180, lit(2, width: 2), htw_lsuptr_q))
    _htw_lsuptr_alt_d_182 = mux(_htw_lsuptr_alt_d_177, lit(1, width: 2), mux(_htw_lsuptr_alt_d_178, lit(0, width: 2), _htw_lsuptr_alt_d_181))
    _htw_lsuptr_alt_d_183 = mux((_htw_lsuptr_alt_d_176 & (tlb_htw_req_valid_notpend_vec[3] == lit(1, width: 1))), lit(0, width: 2), _htw_lsuptr_alt_d_182)
    _htw_lsuptr_alt_d_184 = mux(_htw_lsuptr_alt_d_174, lit(0, width: 2), mux(_htw_lsuptr_alt_d_175, lit(3, width: 2), _htw_lsuptr_alt_d_183))
    _htw_lsuptr_alt_d_185 = mux((_htw_lsuptr_alt_d_173 & (tlb_htw_req_valid_notpend_vec[0] == lit(1, width: 1))), lit(3, width: 2), _htw_lsuptr_alt_d_184)
    _htw_lsuptr_alt_d_186 = mux(_htw_lsuptr_alt_d_171, lit(3, width: 2), mux(_htw_lsuptr_alt_d_172, lit(2, width: 2), _htw_lsuptr_alt_d_185))
    _htw_lsuptr_alt_d_187 = mux((_htw_lsuptr_alt_d_170 & (tlb_htw_req_valid_notpend_vec[1] == lit(1, width: 1))), lit(2, width: 2), _htw_lsuptr_alt_d_186)
    _htw_lsuptr_alt_d_188 = mux(_htw_lsuptr_alt_d_168, lit(0, width: 2), mux(_htw_lsuptr_alt_d_169, lit(1, width: 2), _htw_lsuptr_alt_d_187))
    _htw_lsuptr_alt_d_189 = mux(_htw_lsuptr_alt_d_166, lit(2, width: 2), mux(_htw_lsuptr_alt_d_167, lit(3, width: 2), _htw_lsuptr_alt_d_188))
    htw_lsuptr_alt_d <= mux(_htw_lsuptr_alt_d_165, lit(1, width: 2), _htw_lsuptr_alt_d_189)
    _pte_load_ptr_d_190 = (((ptereload_ptr_q == lit(1, width: 1)) & (pte1_score_pending_q == lit(1, width: 1))) & (pte0_score_pending_d == lit(1, width: 1)))
    _pte_load_ptr_d_191 = (((ptereload_ptr_q == lit(0, width: 1)) & (pte0_score_pending_q == lit(1, width: 1))) & (pte1_score_pending_d == lit(1, width: 1)))
    _pte_load_ptr_d_192 = (((pte_load_ptr_q == lit(0, width: 1)) & (pte0_seq_score_load == lit(1, width: 1))) & (pte1_score_pending_q == lit(0, width: 1)))
    _pte_load_ptr_d_193 = (((pte_load_ptr_q == lit(1, width: 1)) & (pte1_seq_score_load == lit(1, width: 1))) & (pte0_score_pending_q == lit(0, width: 1)))
    _pte_load_ptr_d_194 = mux(_pte_load_ptr_d_192, lit(1, width: 1), mux(_pte_load_ptr_d_193, lit(0, width: 1), pte_load_ptr_q))
    _pte_load_ptr_d_195 = mux((_pte_load_ptr_d_191 & (ptereload_req_taken == lit(1, width: 1))), lit(0, width: 1), _pte_load_ptr_d_194)
    pte_load_ptr_d <= mux((_pte_load_ptr_d_190 & (ptereload_req_taken == lit(1, width: 1))), lit(1, width: 1), _pte_load_ptr_d_195)
    _ptereload_ptr_d_196 = (((ptereload_ptr_q == lit(0, width: 1)) & (pte0_reload_req_valid == lit(0, width: 1))) & (pte1_reload_req_valid == lit(1, width: 1)))
    _ptereload_ptr_d_197 = (((ptereload_ptr_q == lit(1, width: 1)) & (pte0_reload_req_valid == lit(1, width: 1))) & (pte1_reload_req_valid == lit(0, width: 1)))
    _ptereload_ptr_d_198 = mux(((ptereload_ptr_q == lit(1, width: 1)) & (ptereload_req_taken == lit(1, width: 1))), lit(0, width: 1), mux(_ptereload_ptr_d_197, lit(0, width: 1), ptereload_ptr_q))
    ptereload_ptr_d <= mux(((ptereload_ptr_q == lit(0, width: 1)) & (ptereload_req_taken == lit(1, width: 1))), lit(1, width: 1), mux(_ptereload_ptr_d_196, lit(1, width: 1), _ptereload_ptr_d_198))
    htw_lsu_ttype_d <= mux(((pte_load_ptr_q == lit(1, width: 1)) & (htw_seq_load_pteaddr == lit(1, width: 1))), lit(3, width: 2), mux((htw_seq_load_pteaddr == lit(1, width: 1)), lit(2, width: 2), htw_lsu_ttype_q))
    _htw_lsu_thdid_d_199 = (((htw_lsuptr_q == lit(0, width: 2)) & (tlb_htw_req0_valid_q == lit(1, width: 1))) & (htw_seq_load_pteaddr == lit(1, width: 1)))
    _htw_lsu_thdid_d_200 = (((htw_lsuptr_q == lit(1, width: 2)) & (tlb_htw_req1_valid_q == lit(1, width: 1))) & (htw_seq_load_pteaddr == lit(1, width: 1)))
    _htw_lsu_thdid_d_201 = (((htw_lsuptr_q == lit(2, width: 2)) & (tlb_htw_req2_valid_q == lit(1, width: 1))) & (htw_seq_load_pteaddr == lit(1, width: 1)))
    _htw_lsu_thdid_d_202 = (((htw_lsuptr_q == lit(3, width: 2)) & (tlb_htw_req3_valid_q == lit(1, width: 1))) & (htw_seq_load_pteaddr == lit(1, width: 1)))
    _htw_lsu_thdid_d_203 = mux(_htw_lsu_thdid_d_201, tlb_htw_req2_tag_q[47..44], mux(_htw_lsu_thdid_d_202, tlb_htw_req3_tag_q[47..44], htw_lsu_thdid_q))
    htw_lsu_thdid_d <= mux(_htw_lsu_thdid_d_199, tlb_htw_req0_tag_q[47..44], mux(_htw_lsu_thdid_d_200, tlb_htw_req1_tag_q[47..44], _htw_lsu_thdid_d_203))
    _htw_lsu_wimge_d_204 = mux(_htw_lsu_thdid_d_201, tlb_htw_req2_way_q[38..34], mux(_htw_lsu_thdid_d_202, tlb_htw_req3_way_q[38..34], htw_lsu_wimge_q))
    htw_lsu_wimge_d <= mux(_htw_lsu_thdid_d_199, tlb_htw_req0_way_q[38..34], mux(_htw_lsu_thdid_d_200, tlb_htw_req1_way_q[38..34], _htw_lsu_wimge_d_204))
    _htw_lsu_u_d_205 = mux(_htw_lsu_thdid_d_201, tlb_htw_req2_way_q[42..39], mux(_htw_lsu_thdid_d_202, tlb_htw_req3_way_q[42..39], htw_lsu_u_q))
    htw_lsu_u_d <= mux(_htw_lsu_thdid_d_199, tlb_htw_req0_way_q[42..39], mux(_htw_lsu_thdid_d_200, tlb_htw_req1_way_q[42..39], _htw_lsu_u_d_205))
    _htw_lsu_addr_d_206 = mux(_htw_lsu_thdid_d_200, pte_ra_1, mux(_htw_lsu_thdid_d_201, pte_ra_2, mux(_htw_lsu_thdid_d_202, pte_ra_3, htw_lsu_addr_q)))
    htw_lsu_addr_d <= mux(_htw_lsu_thdid_d_199, pte_ra_0, _htw_lsu_addr_d_206)
    htw_lsu_act <= ((reduce_or(htw_seq_q) | mmucr2_act_override) & xu_mm_ccr2_notlb_b)
    htw_lsu_thdid <= htw_lsu_thdid_q
    htw_lsu_ttype <= htw_lsu_ttype_q
    htw_lsu_wimge <= htw_lsu_wimge_q
    htw_lsu_u <= htw_lsu_u_q
    htw_lsu_addr <= htw_lsu_addr_q
    reld_core_tag_tm1_d <= an_ac_reld_core_tag
    reld_qw_tm1_d <= an_ac_reld_qw
    reld_crit_qw_tm1_d <= an_ac_reld_crit_qw
    reld_ditc_tm1_d <= an_ac_reld_ditc
    reld_data_vld_tm1_d <= an_ac_reld_data_vld
    reld_core_tag_t_d <= reld_core_tag_tm1_q
    reld_qw_t_d <= reld_qw_tm1_q
    reld_crit_qw_t_d <= reld_crit_qw_tm1_q
    reld_ditc_t_d <= reld_ditc_tm1_q
    reld_data_vld_t_d <= reld_data_vld_tm1_q
    _pte0_reld_for_me_tm1_207 = (((reld_data_vld_tm1_q == lit(1, width: 1)) & (reld_ditc_tm1_q == lit(0, width: 1))) & (reld_crit_qw_tm1_q == lit(1, width: 1)))
    pte0_reld_for_me_tm1 <= ((_pte0_reld_for_me_tm1_207 & (reld_qw_tm1_q == pte0_score_cl_offset_q[2..1])) & (reld_core_tag_tm1_q == lit(12, width: 5)))
    pte1_reld_for_me_tm1 <= ((_pte0_reld_for_me_tm1_207 & (reld_qw_tm1_q == pte1_score_cl_offset_q[2..1])) & (reld_core_tag_tm1_q == lit(13, width: 5)))
    reld_core_tag_tp1_d <= reld_core_tag_t_q
    reld_qw_tp1_d <= reld_qw_t_q
    reld_crit_qw_tp1_d <= reld_crit_qw_t_q
    reld_ditc_tp1_d <= reld_ditc_t_q
    reld_data_vld_tp1_d <= reld_data_vld_t_q
    reld_data_tp1_d <= an_ac_reld_data
    reld_core_tag_tp2_d <= reld_core_tag_tp1_q
    reld_qw_tp2_d <= reld_qw_tp1_q
    reld_crit_qw_tp2_d <= reld_crit_qw_tp1_q
    reld_ditc_tp2_d <= reld_ditc_tp1_q
    reld_data_vld_tp2_d <= reld_data_vld_tp1_q
    reld_data_tp2_d <= reld_data_tp1_q
    reld_ecc_err_tp2_d <= an_ac_reld_ecc_err
    reld_ecc_err_ue_tp2_d <= an_ac_reld_ecc_err_ue
    _pte0_reld_for_me_tp2_208 = (((reld_data_vld_tp2_q == lit(1, width: 1)) & (reld_ditc_tp2_q == lit(0, width: 1))) & (reld_crit_qw_tp2_q == lit(1, width: 1)))
    pte0_reld_for_me_tp2 <= ((_pte0_reld_for_me_tp2_208 & (reld_qw_tp2_q == pte0_score_cl_offset_q[2..1])) & (reld_core_tag_tp2_q == lit(12, width: 5)))
    _pte0_reld_data_tp3_d_209 = mux(((pte0_reld_for_me_tp2 == lit(1, width: 1)) & (pte0_score_cl_offset_q[0] == lit(1, width: 1))), reld_data_tp2_q[63..0], pte0_reld_data_tp3_q)
    pte0_reld_data_tp3_d <= mux(((pte0_reld_for_me_tp2 == lit(1, width: 1)) & (pte0_score_cl_offset_q[0] == lit(0, width: 1))), reld_data_tp2_q[127..64], _pte0_reld_data_tp3_d_209)
    pte1_reld_for_me_tp2 <= ((_pte0_reld_for_me_tp2_208 & (reld_qw_tp2_q == pte1_score_cl_offset_q[2..1])) & (reld_core_tag_tp2_q == lit(13, width: 5)))
    _pte1_reld_data_tp3_d_210 = mux(((pte1_reld_for_me_tp2 == lit(1, width: 1)) & (pte1_score_cl_offset_q[0] == lit(1, width: 1))), reld_data_tp2_q[63..0], pte1_reld_data_tp3_q)
    pte1_reld_data_tp3_d <= mux(((pte1_reld_for_me_tp2 == lit(1, width: 1)) & (pte1_score_cl_offset_q[0] == lit(0, width: 1))), reld_data_tp2_q[127..64], _pte1_reld_data_tp3_d_210)
    reld_act <= (((reduce_or(pte0_seq_q) | reduce_or(pte1_seq_q)) | mmucr2_act_override) & xu_mm_ccr2_notlb_b)
    pte0_reld_act <= ((reduce_or(pte0_seq_q) | mmucr2_act_override) & xu_mm_ccr2_notlb_b)
    pte1_reld_act <= ((reduce_or(pte1_seq_q) | mmucr2_act_override) & xu_mm_ccr2_notlb_b)
    ptereload_req_valid <= mux(((htw_tag4_clr_resv_q != lit(0, width: 4)) | (htw_tag5_clr_resv_q != lit(0, width: 4))), lit(0, width: 1), mux((ptereload_ptr_q == lit(1, width: 1)), pte1_reload_req_valid, pte0_reload_req_valid))
    _ptereload_req_tag_211 = (((ptereload_ptr_q == lit(0, width: 1)) & (pte0_score_ptr_q == lit(1, width: 2))) | ((ptereload_ptr_q == lit(1, width: 1)) & (pte1_score_ptr_q == lit(1, width: 2))))
    _ptereload_req_tag_212 = (((ptereload_ptr_q == lit(0, width: 1)) & (pte0_score_ptr_q == lit(2, width: 2))) | ((ptereload_ptr_q == lit(1, width: 1)) & (pte1_score_ptr_q == lit(2, width: 2))))
    _ptereload_req_tag_213 = (((ptereload_ptr_q == lit(0, width: 1)) & (pte0_score_ptr_q == lit(3, width: 2))) | ((ptereload_ptr_q == lit(1, width: 1)) & (pte1_score_ptr_q == lit(3, width: 2))))
    _ptereload_req_tag_214 = mux(_ptereload_req_tag_212, tlb_htw_req2_tag_q, mux(_ptereload_req_tag_213, tlb_htw_req3_tag_q, tlb_htw_req0_tag_q))
    ptereload_req_tag <= mux(_ptereload_req_tag_211, tlb_htw_req1_tag_q, _ptereload_req_tag_214)
    ptereload_req_pte <= mux((ptereload_ptr_q == lit(1, width: 1)), pte1_reld_data_tp3_q, pte0_reld_data_tp3_q)
    htw_tag4_clr_resv_terms <= lit(0, width: 4)
    htw_dbg_seq_idle <= htw_seq_idle
    htw_dbg_pte0_seq_idle <= pte0_seq_idle
    htw_dbg_pte1_seq_idle <= pte1_seq_idle
    htw_dbg_seq_q <= htw_seq_q
    htw_dbg_inptr_q <= htw_inptr_q
    htw_dbg_pte0_seq_q <= pte0_seq_q
    htw_dbg_pte1_seq_q <= pte1_seq_q
    htw_dbg_ptereload_ptr_q <= ptereload_ptr_q
    htw_dbg_lsuptr_q <= htw_lsuptr_q
    htw_dbg_req_valid_q <= cat(tlb_htw_req0_valid_q, tlb_htw_req1_valid_q, tlb_htw_req2_valid_q, tlb_htw_req3_valid_q)
    htw_dbg_resv_valid_vec <= htw_resv_valid_vec
    htw_dbg_tag4_clr_resv_q <= htw_tag4_clr_resv_q
    htw_dbg_tag4_clr_resv_terms <= htw_tag4_clr_resv_terms
    htw_dbg_pte0_score_ptr_q <= pte0_score_ptr_q
    htw_dbg_pte0_score_cl_offset_q <= pte0_score_cl_offset_q
    htw_dbg_pte0_score_error_q <= pte0_score_error_q
    htw_dbg_pte0_score_qwbeat_q <= pte0_score_qwbeat_q
    htw_dbg_pte0_score_pending_q <= pte0_score_pending_q
    htw_dbg_pte0_score_ibit_q <= pte0_score_ibit_q
    htw_dbg_pte0_score_dataval_q <= pte0_score_dataval_q
    htw_dbg_pte0_reld_for_me_tm1 <= pte0_reld_for_me_tm1
    htw_dbg_pte1_score_ptr_q <= pte1_score_ptr_q
    htw_dbg_pte1_score_cl_offset_q <= pte1_score_cl_offset_q
    htw_dbg_pte1_score_error_q <= pte1_score_error_q
    htw_dbg_pte1_score_qwbeat_q <= pte1_score_qwbeat_q
    htw_dbg_pte1_score_pending_q <= pte1_score_pending_q
    htw_dbg_pte1_score_ibit_q <= pte1_score_ibit_q
    htw_dbg_pte1_score_dataval_q <= pte1_score_dataval_q
    htw_dbg_pte1_reld_for_me_tm1 <= pte1_reld_for_me_tm1
    _siv_0_215 = cat(
      tlb_htw_req0_pending_latch_scout, tlb_htw_req0_tag_latch_scout, tlb_htw_req0_way_latch_scout,
      tlb_htw_req1_valid_latch_scout, tlb_htw_req1_pending_latch_scout, tlb_htw_req1_tag_latch_scout,
      tlb_htw_req1_way_latch_scout, tlb_htw_req2_valid_latch_scout, tlb_htw_req2_pending_latch_scout,
      tlb_htw_req2_tag_latch_scout, tlb_htw_req2_way_latch_scout, tlb_htw_req3_valid_latch_scout,
      tlb_htw_req3_pending_latch_scout, tlb_htw_req3_tag_latch_scout, tlb_htw_req3_way_latch_scout,
      spare_a_latch_scout
    )
    siv_0 <= cat(_siv_0_215, ac_func_scan_in[1])
    _siv_1_216 = cat(
      htw_seq_latch_scout[0], htw_inptr_latch_scout, htw_lsuptr_latch_scout,
      htw_lsu_ttype_latch_scout, htw_lsu_thdid_latch_scout, htw_lsu_wimge_latch_scout,
      htw_lsu_u_latch_scout, htw_lsu_addr_latch_scout, pte0_seq_latch_scout,
      pte0_score_ptr_latch_scout, pte0_score_cl_offset_latch_scout, pte0_score_error_latch_scout,
      pte0_score_qwbeat_latch_scout, pte0_score_ibit_latch_scout, pte0_score_pending_latch_scout,
      pte0_score_dataval_latch_scout, pte1_seq_latch_scout, pte1_score_ptr_latch_scout,
      pte1_score_cl_offset_latch_scout, pte1_score_error_latch_scout, pte1_score_qwbeat_latch_scout,
      pte1_score_ibit_latch_scout, pte1_score_pending_latch_scout, pte1_score_dataval_latch_scout,
      pte_load_ptr_latch_scout, ptereload_ptr_latch_scout, reld_core_tag_tm1_latch_scout,
      reld_qw_tm1_latch_scout, reld_crit_qw_tm1_latch_scout, reld_ditc_tm1_latch_scout,
      reld_data_vld_tm1_latch_scout, reld_core_tag_t_latch_scout, reld_qw_t_latch_scout,
      reld_crit_qw_t_latch_scout, reld_ditc_t_latch_scout, reld_data_vld_t_latch_scout,
      reld_core_tag_tp1_latch_scout, reld_qw_tp1_latch_scout, reld_crit_qw_tp1_latch_scout,
      reld_ditc_tp1_latch_scout, reld_data_vld_tp1_latch_scout, reld_core_tag_tp2_latch_scout,
      reld_qw_tp2_latch_scout, reld_crit_qw_tp2_latch_scout, reld_ditc_tp2_latch_scout,
      reld_data_vld_tp2_latch_scout, reld_ecc_err_tp2_latch_scout, reld_ecc_err_ue_tp2_latch_scout,
      reld_data_tp1_latch_scout, reld_data_tp2_latch_scout, pte0_reld_data_tp3_latch_scout,
      pte1_reld_data_tp3_latch_scout, htw_tag3_latch_scout, htw_tag4_clr_resv_latch_scout,
      htw_tag5_clr_resv_latch_scout, spare_b_latch_scout
    )
    siv_1 <= cat(_siv_1_216, ac_func_scan_in[0])
    tlb_htw_req0_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req0_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req0_valid_latch_scin <= tlb_htw_req0_pending_latch_scout
    tlb_htw_req0_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req0_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req0_pending_latch_scin <= tlb_htw_req0_tag_latch_scout[121]
    tlb_htw_req0_tag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req0_tag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req0_tag_latch_scin <= cat(tlb_htw_req0_tag_latch_scout[120..0], tlb_htw_req0_way_latch_scout[83])
    tlb_htw_req0_way_latch_act <= tlb_delayed_act[4]
    tlb_htw_req0_way_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req0_way_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req0_way_latch_scin <= cat(tlb_htw_req0_way_latch_scout[82..0], tlb_htw_req1_valid_latch_scout)
    tlb_htw_req1_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req1_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req1_valid_latch_scin <= tlb_htw_req1_pending_latch_scout
    tlb_htw_req1_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req1_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req1_pending_latch_scin <= tlb_htw_req1_tag_latch_scout[121]
    tlb_htw_req1_tag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req1_tag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req1_tag_latch_scin <= cat(tlb_htw_req1_tag_latch_scout[120..0], tlb_htw_req1_way_latch_scout[83])
    tlb_htw_req1_way_latch_act <= tlb_delayed_act[3]
    tlb_htw_req1_way_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req1_way_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req1_way_latch_scin <= cat(tlb_htw_req1_way_latch_scout[82..0], tlb_htw_req2_valid_latch_scout)
    tlb_htw_req2_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req2_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req2_valid_latch_scin <= tlb_htw_req2_pending_latch_scout
    tlb_htw_req2_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req2_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req2_pending_latch_scin <= tlb_htw_req2_tag_latch_scout[121]
    tlb_htw_req2_tag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req2_tag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req2_tag_latch_scin <= cat(tlb_htw_req2_tag_latch_scout[120..0], tlb_htw_req2_way_latch_scout[83])
    tlb_htw_req2_way_latch_act <= tlb_delayed_act[2]
    tlb_htw_req2_way_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req2_way_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req2_way_latch_scin <= cat(tlb_htw_req2_way_latch_scout[82..0], tlb_htw_req3_valid_latch_scout)
    tlb_htw_req3_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req3_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req3_valid_latch_scin <= tlb_htw_req3_pending_latch_scout
    tlb_htw_req3_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req3_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req3_pending_latch_scin <= tlb_htw_req3_tag_latch_scout[121]
    tlb_htw_req3_tag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req3_tag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req3_tag_latch_scin <= cat(tlb_htw_req3_tag_latch_scout[120..0], tlb_htw_req3_way_latch_scout[83])
    tlb_htw_req3_way_latch_act <= tlb_delayed_act[1]
    tlb_htw_req3_way_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_htw_req3_way_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_htw_req3_way_latch_scin <= cat(tlb_htw_req3_way_latch_scout[82..0], spare_a_latch_scout[15])
    spare_a_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_a_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_a_latch_scin <= cat(spare_a_latch_scout[14..0], ac_func_scan_in[1])
    htw_seq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_seq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_seq_latch_scin <= cat(htw_seq_latch_scout[0], htw_inptr_latch_scout[1])
    htw_seq_q <= htw_seq_latch_dout
    htw_inptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_inptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_inptr_latch_scin <= cat(htw_inptr_latch_scout[0], htw_lsuptr_latch_scout[1])
    htw_lsuptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_lsuptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_lsuptr_latch_scin <= cat(htw_lsuptr_latch_scout[0], htw_lsu_ttype_latch_scout[1])
    htw_lsu_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_lsu_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_lsu_ttype_latch_scin <= cat(htw_lsu_ttype_latch_scout[0], htw_lsu_thdid_latch_scout[3])
    htw_lsu_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_lsu_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_lsu_thdid_latch_scin <= cat(htw_lsu_thdid_latch_scout[2..0], htw_lsu_wimge_latch_scout[4])
    htw_lsu_wimge_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_lsu_wimge_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_lsu_wimge_latch_scin <= cat(htw_lsu_wimge_latch_scout[3..0], htw_lsu_u_latch_scout[3])
    htw_lsu_u_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_lsu_u_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_lsu_u_latch_scin <= cat(htw_lsu_u_latch_scout[2..0], htw_lsu_addr_latch_scout[41])
    htw_lsu_addr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_lsu_addr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_lsu_addr_latch_scin <= cat(htw_lsu_addr_latch_scout[40..0], pte0_seq_latch_scout[2])
    pte0_seq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte0_seq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte0_seq_latch_scin <= cat(pte0_seq_latch_scout[1..0], pte0_score_ptr_latch_scout[1])
    pte0_score_ptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte0_score_ptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte0_score_ptr_latch_scin <= cat(pte0_score_ptr_latch_scout[0], pte0_score_cl_offset_latch_scout[2])
    pte0_score_cl_offset_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte0_score_cl_offset_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte0_score_cl_offset_latch_scin <= cat(pte0_score_cl_offset_latch_scout[1..0], pte0_score_error_latch_scout[2])
    pte0_score_error_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte0_score_error_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte0_score_error_latch_scin <= cat(pte0_score_error_latch_scout[1..0], pte0_score_qwbeat_latch_scout[3])
    pte0_score_qwbeat_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte0_score_qwbeat_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte0_score_qwbeat_latch_scin <= cat(pte0_score_qwbeat_latch_scout[2..0], pte0_score_ibit_latch_scout)
    pte0_score_ibit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte0_score_ibit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte0_score_ibit_latch_scin <= pte0_score_pending_latch_scout
    pte0_score_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte0_score_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte0_score_pending_latch_scin <= pte0_score_dataval_latch_scout
    pte0_score_dataval_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte0_score_dataval_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte0_score_dataval_latch_scin <= pte1_seq_latch_scout[2]
    pte1_seq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte1_seq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte1_seq_latch_scin <= cat(pte1_seq_latch_scout[1..0], pte1_score_ptr_latch_scout[1])
    pte1_score_ptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte1_score_ptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte1_score_ptr_latch_scin <= cat(pte1_score_ptr_latch_scout[0], pte1_score_cl_offset_latch_scout[2])
    pte1_score_cl_offset_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte1_score_cl_offset_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte1_score_cl_offset_latch_scin <= cat(pte1_score_cl_offset_latch_scout[1..0], pte1_score_error_latch_scout[2])
    pte1_score_error_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte1_score_error_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte1_score_error_latch_scin <= cat(pte1_score_error_latch_scout[1..0], pte1_score_qwbeat_latch_scout[3])
    pte1_score_qwbeat_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte1_score_qwbeat_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte1_score_qwbeat_latch_scin <= cat(pte1_score_qwbeat_latch_scout[2..0], pte1_score_ibit_latch_scout)
    pte1_score_ibit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte1_score_ibit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte1_score_ibit_latch_scin <= pte1_score_pending_latch_scout
    pte1_score_pending_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte1_score_pending_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte1_score_pending_latch_scin <= pte1_score_dataval_latch_scout
    pte1_score_dataval_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte1_score_dataval_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte1_score_dataval_latch_scin <= pte_load_ptr_latch_scout
    pte_load_ptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte_load_ptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte_load_ptr_latch_scin <= ptereload_ptr_latch_scout
    ptereload_ptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ptereload_ptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ptereload_ptr_latch_scin <= reld_core_tag_tm1_latch_scout[4]
    reld_core_tag_tm1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_core_tag_tm1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_core_tag_tm1_latch_scin <= cat(reld_core_tag_tm1_latch_scout[3..0], reld_qw_tm1_latch_scout[1])
    reld_qw_tm1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_qw_tm1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_qw_tm1_latch_scin <= cat(reld_qw_tm1_latch_scout[0], reld_crit_qw_tm1_latch_scout)
    reld_crit_qw_tm1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_crit_qw_tm1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_crit_qw_tm1_latch_scin <= reld_ditc_tm1_latch_scout
    reld_ditc_tm1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_ditc_tm1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_ditc_tm1_latch_scin <= reld_data_vld_tm1_latch_scout
    reld_data_vld_tm1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_data_vld_tm1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_data_vld_tm1_latch_scin <= reld_core_tag_t_latch_scout[4]
    reld_core_tag_t_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_core_tag_t_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_core_tag_t_latch_scin <= cat(reld_core_tag_t_latch_scout[3..0], reld_qw_t_latch_scout[1])
    reld_qw_t_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_qw_t_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_qw_t_latch_scin <= cat(reld_qw_t_latch_scout[0], reld_crit_qw_t_latch_scout)
    reld_crit_qw_t_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_crit_qw_t_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_crit_qw_t_latch_scin <= reld_ditc_t_latch_scout
    reld_ditc_t_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_ditc_t_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_ditc_t_latch_scin <= reld_data_vld_t_latch_scout
    reld_data_vld_t_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_data_vld_t_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_data_vld_t_latch_scin <= reld_core_tag_tp1_latch_scout[4]
    reld_core_tag_tp1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_core_tag_tp1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_core_tag_tp1_latch_scin <= cat(reld_core_tag_tp1_latch_scout[3..0], reld_qw_tp1_latch_scout[1])
    reld_qw_tp1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_qw_tp1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_qw_tp1_latch_scin <= cat(reld_qw_tp1_latch_scout[0], reld_crit_qw_tp1_latch_scout)
    reld_crit_qw_tp1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_crit_qw_tp1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_crit_qw_tp1_latch_scin <= reld_ditc_tp1_latch_scout
    reld_ditc_tp1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_ditc_tp1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_ditc_tp1_latch_scin <= reld_data_vld_tp1_latch_scout
    reld_data_vld_tp1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_data_vld_tp1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_data_vld_tp1_latch_scin <= reld_core_tag_tp2_latch_scout[4]
    reld_data_tp1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_data_tp1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_data_tp1_latch_scin <= cat(reld_data_tp1_latch_scout[126..0], reld_data_tp2_latch_scout[127])
    reld_core_tag_tp2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_core_tag_tp2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_core_tag_tp2_latch_scin <= cat(reld_core_tag_tp2_latch_scout[3..0], reld_qw_tp2_latch_scout[1])
    reld_qw_tp2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_qw_tp2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_qw_tp2_latch_scin <= cat(reld_qw_tp2_latch_scout[0], reld_crit_qw_tp2_latch_scout)
    reld_crit_qw_tp2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_crit_qw_tp2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_crit_qw_tp2_latch_scin <= reld_ditc_tp2_latch_scout
    reld_ditc_tp2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_ditc_tp2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_ditc_tp2_latch_scin <= reld_data_vld_tp2_latch_scout
    reld_data_vld_tp2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_data_vld_tp2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_data_vld_tp2_latch_scin <= reld_ecc_err_tp2_latch_scout
    reld_data_tp2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_data_tp2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_data_tp2_latch_scin <= cat(reld_data_tp2_latch_scout[126..0], pte0_reld_data_tp3_latch_scout[63])
    reld_ecc_err_tp2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_ecc_err_tp2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_ecc_err_tp2_latch_scin <= reld_ecc_err_ue_tp2_latch_scout
    reld_ecc_err_ue_tp2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    reld_ecc_err_ue_tp2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    reld_ecc_err_ue_tp2_latch_scin <= reld_data_tp1_latch_scout[127]
    pte0_reld_data_tp3_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte0_reld_data_tp3_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte0_reld_data_tp3_latch_scin <= cat(pte0_reld_data_tp3_latch_scout[62..0], pte1_reld_data_tp3_latch_scout[63])
    pte1_reld_data_tp3_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pte1_reld_data_tp3_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pte1_reld_data_tp3_latch_scin <= cat(pte1_reld_data_tp3_latch_scout[62..0], htw_tag3_latch_scout[121])
    htw_tag3_latch_act <= tlb_delayed_act[0]
    htw_tag3_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_tag3_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_tag3_latch_scin <= cat(htw_tag3_latch_scout[120..0], htw_tag4_clr_resv_latch_scout[3])
    htw_tag4_clr_resv_latch_act <= tlb_delayed_act[0]
    htw_tag4_clr_resv_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_tag4_clr_resv_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_tag4_clr_resv_latch_scin <= cat(htw_tag4_clr_resv_latch_scout[2..0], htw_tag5_clr_resv_latch_scout[3])
    htw_tag5_clr_resv_latch_act <= tlb_delayed_act[0]
    htw_tag5_clr_resv_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    htw_tag5_clr_resv_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    htw_tag5_clr_resv_latch_scin <= cat(htw_tag5_clr_resv_latch_scout[2..0], spare_b_latch_scout[15])
    spare_b_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_b_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_b_latch_scin <= cat(spare_b_latch_scout[14..0], ac_func_scan_in[0])
    perv_2to1_reg_din <= cat(pc_func_sl_thold_2, pc_func_slp_sl_thold_2, pc_sg_2)
    pc_sg_1 <= perv_2to1_reg_q[0]
    pc_func_slp_sl_thold_1 <= perv_2to1_reg_q[1]
    pc_func_sl_thold_1 <= perv_2to1_reg_q[2]
    perv_1to0_reg_din <= cat(pc_func_sl_thold_1, pc_func_slp_sl_thold_1, pc_sg_1)
    pc_sg_0 <= perv_1to0_reg_q[0]
    pc_func_slp_sl_thold_0 <= perv_1to0_reg_q[1]
    pc_func_sl_thold_0 <= perv_1to0_reg_q[2]
    tlb_htw_req0_tag_d_15_0 <= mux(_tlb_htw_req0_valid_d_27, tlb_htw_req_tag[15..0], tlb_htw_req0_tag_q[15..0])
    tlb_htw_req0_tag_d_16_16 <= tlb_htw_req0_tag_q[16]
    _tlb_htw_req0_tag_d_17_17_217 = ((htw_tag5_clr_resv_q[3] == lit(1, width: 1)) & (reduce_or(tlb_tag5_except) == lit(0, width: 1)))
    _tlb_htw_req0_tag_d_17_17_218 = mux(_tlb_htw_req0_valid_d_28, lit(0, width: 1), mux(_tlb_htw_req0_valid_d_29, lit(0, width: 1), tlb_htw_req0_tag_q[17]))
    tlb_htw_req0_tag_d_17_17 <= mux((_tlb_htw_req0_tag_d_17_17_217 | (tlb_htw_req0_clr_resv_ue == lit(1, width: 1))), lit(0, width: 1), mux(_tlb_htw_req0_valid_d_27, lit(1, width: 1), _tlb_htw_req0_tag_d_17_17_218))
    tlb_htw_req0_tag_d_121_18 <= mux(_tlb_htw_req0_valid_d_27, tlb_htw_req_tag[121..18], tlb_htw_req0_tag_q[121..18])
    tlb_htw_req0_tag_d <= cat(
      tlb_htw_req0_tag_d_121_18, tlb_htw_req0_tag_d_17_17, tlb_htw_req0_tag_d_16_16,
      tlb_htw_req0_tag_d_15_0
    )
    tlb_htw_req1_tag_d_15_0 <= mux(_tlb_htw_req1_valid_d_35, tlb_htw_req_tag[15..0], tlb_htw_req1_tag_q[15..0])
    tlb_htw_req1_tag_d_16_16 <= tlb_htw_req1_tag_q[16]
    _tlb_htw_req1_tag_d_17_17_219 = ((htw_tag5_clr_resv_q[2] == lit(1, width: 1)) & (reduce_or(tlb_tag5_except) == lit(0, width: 1)))
    _tlb_htw_req1_tag_d_17_17_220 = mux(_tlb_htw_req1_valid_d_36, lit(0, width: 1), mux(_tlb_htw_req1_valid_d_37, lit(0, width: 1), tlb_htw_req1_tag_q[17]))
    tlb_htw_req1_tag_d_17_17 <= mux((_tlb_htw_req1_tag_d_17_17_219 | (tlb_htw_req1_clr_resv_ue == lit(1, width: 1))), lit(0, width: 1), mux(_tlb_htw_req1_valid_d_35, lit(1, width: 1), _tlb_htw_req1_tag_d_17_17_220))
    tlb_htw_req1_tag_d_121_18 <= mux(_tlb_htw_req1_valid_d_35, tlb_htw_req_tag[121..18], tlb_htw_req1_tag_q[121..18])
    tlb_htw_req1_tag_d <= cat(
      tlb_htw_req1_tag_d_121_18, tlb_htw_req1_tag_d_17_17, tlb_htw_req1_tag_d_16_16,
      tlb_htw_req1_tag_d_15_0
    )
    tlb_htw_req2_tag_d_15_0 <= mux(_tlb_htw_req2_valid_d_43, tlb_htw_req_tag[15..0], tlb_htw_req2_tag_q[15..0])
    tlb_htw_req2_tag_d_16_16 <= tlb_htw_req2_tag_q[16]
    _tlb_htw_req2_tag_d_17_17_221 = ((htw_tag5_clr_resv_q[1] == lit(1, width: 1)) & (reduce_or(tlb_tag5_except) == lit(0, width: 1)))
    _tlb_htw_req2_tag_d_17_17_222 = mux(_tlb_htw_req2_valid_d_44, lit(0, width: 1), mux(_tlb_htw_req2_valid_d_45, lit(0, width: 1), tlb_htw_req2_tag_q[17]))
    tlb_htw_req2_tag_d_17_17 <= mux((_tlb_htw_req2_tag_d_17_17_221 | (tlb_htw_req2_clr_resv_ue == lit(1, width: 1))), lit(0, width: 1), mux(_tlb_htw_req2_valid_d_43, lit(1, width: 1), _tlb_htw_req2_tag_d_17_17_222))
    tlb_htw_req2_tag_d_121_18 <= mux(_tlb_htw_req2_valid_d_43, tlb_htw_req_tag[121..18], tlb_htw_req2_tag_q[121..18])
    tlb_htw_req2_tag_d <= cat(
      tlb_htw_req2_tag_d_121_18, tlb_htw_req2_tag_d_17_17, tlb_htw_req2_tag_d_16_16,
      tlb_htw_req2_tag_d_15_0
    )
    tlb_htw_req3_tag_d_15_0 <= mux(_tlb_htw_req3_valid_d_51, tlb_htw_req_tag[15..0], tlb_htw_req3_tag_q[15..0])
    tlb_htw_req3_tag_d_16_16 <= tlb_htw_req3_tag_q[16]
    _tlb_htw_req3_tag_d_17_17_223 = ((htw_tag5_clr_resv_q[0] == lit(1, width: 1)) & (reduce_or(tlb_tag5_except) == lit(0, width: 1)))
    _tlb_htw_req3_tag_d_17_17_224 = mux(_tlb_htw_req3_valid_d_52, lit(0, width: 1), mux(_tlb_htw_req3_valid_d_53, lit(0, width: 1), tlb_htw_req3_tag_q[17]))
    tlb_htw_req3_tag_d_17_17 <= mux((_tlb_htw_req3_tag_d_17_17_223 | (tlb_htw_req3_clr_resv_ue == lit(1, width: 1))), lit(0, width: 1), mux(_tlb_htw_req3_valid_d_51, lit(1, width: 1), _tlb_htw_req3_tag_d_17_17_224))
    tlb_htw_req3_tag_d_121_18 <= mux(_tlb_htw_req3_valid_d_51, tlb_htw_req_tag[121..18], tlb_htw_req3_tag_q[121..18])
    tlb_htw_req3_tag_d <= cat(
      tlb_htw_req3_tag_d_121_18, tlb_htw_req3_tag_d_17_17, tlb_htw_req3_tag_d_16_16,
      tlb_htw_req3_tag_d_15_0
    )
    htw_tag3_d_43_0 <= tlb_tag2[43..0]
    htw_tag3_d_45_44 <= tlb_tag2[45..44]
    htw_tag3_d_47_46 <= (tlb_tag2[47..46] & (~tlb_ctl_tag2_flush))
    htw_tag3_d_121_48 <= tlb_tag2[121..48]
    htw_tag3_d <= cat(htw_tag3_d_121_48, htw_tag3_d_47_46, htw_tag3_d_45_44, htw_tag3_d_43_0)
    _htw_tag3_clr_resv_term2_0_0_225 = (((reduce_or(htw_tag3_q[47..44]) == lit(1, width: 1)) & (htw_tag3_q[35] == lit(1, width: 1))) & (htw_tag3_q[55..52] == lit(3, width: 4)))
    _htw_tag3_clr_resv_term2_0_0_226 = ((_htw_tag3_clr_resv_term2_0_0_225 & (htw_resv3_tag3_lpid_match == lit(1, width: 1))) & (htw_resv3_tag3_pid_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term2_0_0_227 = ((_htw_tag3_clr_resv_term2_0_0_226 & (htw_resv3_tag3_gs_match == lit(1, width: 1))) & (htw_resv3_tag3_as_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term2_0_0 <= (_htw_tag3_clr_resv_term2_0_0_227 & (htw_resv3_tag3_epn_glob_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term2_1_1_228 = ((_htw_tag3_clr_resv_term2_0_0_225 & (htw_resv2_tag3_lpid_match == lit(1, width: 1))) & (htw_resv2_tag3_pid_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term2_1_1_229 = ((_htw_tag3_clr_resv_term2_1_1_228 & (htw_resv2_tag3_gs_match == lit(1, width: 1))) & (htw_resv2_tag3_as_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term2_1_1 <= (_htw_tag3_clr_resv_term2_1_1_229 & (htw_resv2_tag3_epn_glob_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term2_2_2_230 = ((_htw_tag3_clr_resv_term2_0_0_225 & (htw_resv1_tag3_lpid_match == lit(1, width: 1))) & (htw_resv1_tag3_pid_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term2_2_2_231 = ((_htw_tag3_clr_resv_term2_2_2_230 & (htw_resv1_tag3_gs_match == lit(1, width: 1))) & (htw_resv1_tag3_as_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term2_2_2 <= (_htw_tag3_clr_resv_term2_2_2_231 & (htw_resv1_tag3_epn_glob_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term2_3_3_232 = ((_htw_tag3_clr_resv_term2_0_0_225 & (htw_resv0_tag3_lpid_match == lit(1, width: 1))) & (htw_resv0_tag3_pid_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term2_3_3_233 = ((_htw_tag3_clr_resv_term2_3_3_232 & (htw_resv0_tag3_gs_match == lit(1, width: 1))) & (htw_resv0_tag3_as_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term2_3_3 <= (_htw_tag3_clr_resv_term2_3_3_233 & (htw_resv0_tag3_epn_glob_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term2 <= cat(
      htw_tag3_clr_resv_term2_3_3, htw_tag3_clr_resv_term2_2_2, htw_tag3_clr_resv_term2_1_1,
      htw_tag3_clr_resv_term2_0_0
    )
    _htw_tag3_clr_resv_term4_0_0_234 = (((reduce_or(htw_tag3_q[47..44]) == lit(1, width: 1)) & (htw_tag3_q[35] == lit(1, width: 1))) & (htw_tag3_q[55..52] == lit(8, width: 4)))
    htw_tag3_clr_resv_term4_0_0 <= (_htw_tag3_clr_resv_term4_0_0_234 & (htw_resv3_tag3_lpid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term4_1_1 <= (_htw_tag3_clr_resv_term4_0_0_234 & (htw_resv2_tag3_lpid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term4_2_2 <= (_htw_tag3_clr_resv_term4_0_0_234 & (htw_resv1_tag3_lpid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term4_3_3 <= (_htw_tag3_clr_resv_term4_0_0_234 & (htw_resv0_tag3_lpid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term4 <= cat(
      htw_tag3_clr_resv_term4_3_3, htw_tag3_clr_resv_term4_2_2, htw_tag3_clr_resv_term4_1_1,
      htw_tag3_clr_resv_term4_0_0
    )
    _htw_tag3_clr_resv_term5_0_0_235 = (((reduce_or(htw_tag3_q[47..44]) == lit(1, width: 1)) & (htw_tag3_q[35] == lit(1, width: 1))) & (htw_tag3_q[55..52] == lit(9, width: 4)))
    htw_tag3_clr_resv_term5_0_0 <= ((_htw_tag3_clr_resv_term5_0_0_235 & (htw_resv3_tag3_lpid_match == lit(1, width: 1))) & (htw_resv3_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term5_1_1 <= ((_htw_tag3_clr_resv_term5_0_0_235 & (htw_resv2_tag3_lpid_match == lit(1, width: 1))) & (htw_resv2_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term5_2_2 <= ((_htw_tag3_clr_resv_term5_0_0_235 & (htw_resv1_tag3_lpid_match == lit(1, width: 1))) & (htw_resv1_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term5_3_3 <= ((_htw_tag3_clr_resv_term5_0_0_235 & (htw_resv0_tag3_lpid_match == lit(1, width: 1))) & (htw_resv0_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term5 <= cat(
      htw_tag3_clr_resv_term5_3_3, htw_tag3_clr_resv_term5_2_2, htw_tag3_clr_resv_term5_1_1,
      htw_tag3_clr_resv_term5_0_0
    )
    _htw_tag3_clr_resv_term6_0_0_236 = (((reduce_or(htw_tag3_q[47..44]) == lit(1, width: 1)) & (htw_tag3_q[35] == lit(1, width: 1))) & (htw_tag3_q[55..52] == lit(11, width: 4)))
    _htw_tag3_clr_resv_term6_0_0_237 = ((_htw_tag3_clr_resv_term6_0_0_236 & (htw_resv3_tag3_lpid_match == lit(1, width: 1))) & (htw_resv3_tag3_pid_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term6_0_0_238 = ((_htw_tag3_clr_resv_term6_0_0_237 & (htw_resv3_tag3_gs_match == lit(1, width: 1))) & (htw_resv3_tag3_as_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term6_0_0 <= (_htw_tag3_clr_resv_term6_0_0_238 & (htw_resv3_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term6_1_1_239 = ((_htw_tag3_clr_resv_term6_0_0_236 & (htw_resv2_tag3_lpid_match == lit(1, width: 1))) & (htw_resv2_tag3_pid_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term6_1_1_240 = ((_htw_tag3_clr_resv_term6_1_1_239 & (htw_resv2_tag3_gs_match == lit(1, width: 1))) & (htw_resv2_tag3_as_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term6_1_1 <= (_htw_tag3_clr_resv_term6_1_1_240 & (htw_resv2_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term6_2_2_241 = ((_htw_tag3_clr_resv_term6_0_0_236 & (htw_resv1_tag3_lpid_match == lit(1, width: 1))) & (htw_resv1_tag3_pid_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term6_2_2_242 = ((_htw_tag3_clr_resv_term6_2_2_241 & (htw_resv1_tag3_gs_match == lit(1, width: 1))) & (htw_resv1_tag3_as_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term6_2_2 <= (_htw_tag3_clr_resv_term6_2_2_242 & (htw_resv1_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term6_3_3_243 = ((_htw_tag3_clr_resv_term6_0_0_236 & (htw_resv0_tag3_lpid_match == lit(1, width: 1))) & (htw_resv0_tag3_pid_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term6_3_3_244 = ((_htw_tag3_clr_resv_term6_3_3_243 & (htw_resv0_tag3_gs_match == lit(1, width: 1))) & (htw_resv0_tag3_as_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term6_3_3 <= (_htw_tag3_clr_resv_term6_3_3_244 & (htw_resv0_tag3_epn_loc_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term6 <= cat(
      htw_tag3_clr_resv_term6_3_3, htw_tag3_clr_resv_term6_2_2, htw_tag3_clr_resv_term6_1_1,
      htw_tag3_clr_resv_term6_0_0
    )
    _htw_tag3_clr_resv_term7_0_0_245 = ((reduce_or((htw_tag3_q[47..46] & (~tlb_ctl_tag3_flush))) == lit(1, width: 1)) & (htw_tag3_q[17..16] == lit(1, width: 2)))
    _htw_tag3_clr_resv_term7_0_0_246 = ((reduce_or((htw_tag3_q[47..46] & (~tlb_ctl_tag3_flush))) == lit(1, width: 1)) & (htw_tag3_q[17..16] == lit(0, width: 2)))
    _htw_tag3_clr_resv_term7_0_0_247 = ((_htw_tag3_clr_resv_term7_0_0_245 | _htw_tag3_clr_resv_term7_0_0_246) & (htw_tag3_q[33] == lit(1, width: 1)))
    _htw_tag3_clr_resv_term7_0_0_248 = ((_htw_tag3_clr_resv_term7_0_0_247 & (htw_resv3_tag3_gs_match == lit(1, width: 1))) & (htw_resv3_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term7_0_0_249 = ((_htw_tag3_clr_resv_term7_0_0_248 & (htw_resv3_tag3_lpid_match == lit(1, width: 1))) & (htw_resv3_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term7_0_0 <= (_htw_tag3_clr_resv_term7_0_0_249 & (htw_resv3_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term7_1_1_250 = ((_htw_tag3_clr_resv_term7_0_0_247 & (htw_resv2_tag3_gs_match == lit(1, width: 1))) & (htw_resv2_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term7_1_1_251 = ((_htw_tag3_clr_resv_term7_1_1_250 & (htw_resv2_tag3_lpid_match == lit(1, width: 1))) & (htw_resv2_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term7_1_1 <= (_htw_tag3_clr_resv_term7_1_1_251 & (htw_resv2_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term7_2_2_252 = ((_htw_tag3_clr_resv_term7_0_0_247 & (htw_resv1_tag3_gs_match == lit(1, width: 1))) & (htw_resv1_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term7_2_2_253 = ((_htw_tag3_clr_resv_term7_2_2_252 & (htw_resv1_tag3_lpid_match == lit(1, width: 1))) & (htw_resv1_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term7_2_2 <= (_htw_tag3_clr_resv_term7_2_2_253 & (htw_resv1_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term7_3_3_254 = ((_htw_tag3_clr_resv_term7_0_0_247 & (htw_resv0_tag3_gs_match == lit(1, width: 1))) & (htw_resv0_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term7_3_3_255 = ((_htw_tag3_clr_resv_term7_3_3_254 & (htw_resv0_tag3_lpid_match == lit(1, width: 1))) & (htw_resv0_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term7_3_3 <= (_htw_tag3_clr_resv_term7_3_3_255 & (htw_resv0_tag3_epn_loc_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term7 <= cat(
      htw_tag3_clr_resv_term7_3_3, htw_tag3_clr_resv_term7_2_2, htw_tag3_clr_resv_term7_1_1,
      htw_tag3_clr_resv_term7_0_0
    )
    _htw_tag3_clr_resv_term8_0_0_256 = (((reduce_or(htw_tag3_q[47..44]) == lit(1, width: 1)) & (htw_tag3_q[32] == lit(1, width: 1))) & (htw_tag3_q[17..16] == lit(2, width: 2)))
    _htw_tag3_clr_resv_term8_0_0_257 = ((_htw_tag3_clr_resv_term8_0_0_256 & (htw_resv3_tag3_gs_match == lit(1, width: 1))) & (htw_resv3_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term8_0_0_258 = ((_htw_tag3_clr_resv_term8_0_0_257 & (htw_resv3_tag3_lpid_match == lit(1, width: 1))) & (htw_resv3_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term8_0_0 <= (_htw_tag3_clr_resv_term8_0_0_258 & (htw_resv3_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term8_1_1_259 = ((_htw_tag3_clr_resv_term8_0_0_256 & (htw_resv2_tag3_gs_match == lit(1, width: 1))) & (htw_resv2_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term8_1_1_260 = ((_htw_tag3_clr_resv_term8_1_1_259 & (htw_resv2_tag3_lpid_match == lit(1, width: 1))) & (htw_resv2_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term8_1_1 <= (_htw_tag3_clr_resv_term8_1_1_260 & (htw_resv2_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term8_2_2_261 = ((_htw_tag3_clr_resv_term8_0_0_256 & (htw_resv1_tag3_gs_match == lit(1, width: 1))) & (htw_resv1_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term8_2_2_262 = ((_htw_tag3_clr_resv_term8_2_2_261 & (htw_resv1_tag3_lpid_match == lit(1, width: 1))) & (htw_resv1_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term8_2_2 <= (_htw_tag3_clr_resv_term8_2_2_262 & (htw_resv1_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term8_3_3_263 = ((_htw_tag3_clr_resv_term8_0_0_256 & (htw_resv0_tag3_gs_match == lit(1, width: 1))) & (htw_resv0_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term8_3_3_264 = ((_htw_tag3_clr_resv_term8_3_3_263 & (htw_resv0_tag3_lpid_match == lit(1, width: 1))) & (htw_resv0_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term8_3_3 <= (_htw_tag3_clr_resv_term8_3_3_264 & (htw_resv0_tag3_epn_loc_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term8 <= cat(
      htw_tag3_clr_resv_term8_3_3, htw_tag3_clr_resv_term8_2_2, htw_tag3_clr_resv_term8_1_1,
      htw_tag3_clr_resv_term8_0_0
    )
    _htw_tag3_clr_resv_term9_0_0_265 = ((reduce_or((htw_tag3_q[47..46] & (~tlb_ctl_tag3_flush))) == lit(1, width: 1)) & (htw_tag3_q[17..16] == lit(2, width: 2)))
    _htw_tag3_clr_resv_term9_0_0_266 = ((reduce_or((htw_tag3_q[47..46] & (~tlb_ctl_tag3_flush))) == lit(1, width: 1)) & (htw_tag3_q[17..16] == lit(3, width: 2)))
    _htw_tag3_clr_resv_term9_0_0_267 = ((_htw_tag3_clr_resv_term9_0_0_265 | _htw_tag3_clr_resv_term9_0_0_266) & (htw_tag3_q[33] == lit(1, width: 1)))
    _htw_tag3_clr_resv_term9_0_0_268 = ((_htw_tag3_clr_resv_term9_0_0_267 & (htw_resv3_tag3_gs_match == lit(1, width: 1))) & (htw_resv3_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term9_0_0_269 = ((_htw_tag3_clr_resv_term9_0_0_268 & (htw_resv3_tag3_lpid_match == lit(1, width: 1))) & (htw_resv3_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term9_0_0 <= (_htw_tag3_clr_resv_term9_0_0_269 & (htw_resv3_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term9_1_1_270 = ((_htw_tag3_clr_resv_term9_0_0_267 & (htw_resv2_tag3_gs_match == lit(1, width: 1))) & (htw_resv2_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term9_1_1_271 = ((_htw_tag3_clr_resv_term9_1_1_270 & (htw_resv2_tag3_lpid_match == lit(1, width: 1))) & (htw_resv2_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term9_1_1 <= (_htw_tag3_clr_resv_term9_1_1_271 & (htw_resv2_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term9_2_2_272 = ((_htw_tag3_clr_resv_term9_0_0_267 & (htw_resv1_tag3_gs_match == lit(1, width: 1))) & (htw_resv1_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term9_2_2_273 = ((_htw_tag3_clr_resv_term9_2_2_272 & (htw_resv1_tag3_lpid_match == lit(1, width: 1))) & (htw_resv1_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term9_2_2 <= (_htw_tag3_clr_resv_term9_2_2_273 & (htw_resv1_tag3_epn_loc_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term9_3_3_274 = ((_htw_tag3_clr_resv_term9_0_0_267 & (htw_resv0_tag3_gs_match == lit(1, width: 1))) & (htw_resv0_tag3_as_match == lit(1, width: 1)))
    _htw_tag3_clr_resv_term9_3_3_275 = ((_htw_tag3_clr_resv_term9_3_3_274 & (htw_resv0_tag3_lpid_match == lit(1, width: 1))) & (htw_resv0_tag3_pid_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term9_3_3 <= (_htw_tag3_clr_resv_term9_3_3_275 & (htw_resv0_tag3_epn_loc_match == lit(1, width: 1)))
    htw_tag3_clr_resv_term9 <= cat(
      htw_tag3_clr_resv_term9_3_3, htw_tag3_clr_resv_term9_2_2, htw_tag3_clr_resv_term9_1_1,
      htw_tag3_clr_resv_term9_0_0
    )
    htw_tag3_clr_resv_term11_0_0 <= (((reduce_or(htw_tag3_q[47..44]) == lit(1, width: 1)) & (htw_tag3_q[35] == lit(1, width: 1))) & (htw_tag3_q[55..54] == lit(3, width: 2)))
    htw_tag3_clr_resv_term11_1_1 <= (((reduce_or(htw_tag3_q[47..44]) == lit(1, width: 1)) & (htw_tag3_q[35] == lit(1, width: 1))) & (htw_tag3_q[55..54] == lit(3, width: 2)))
    htw_tag3_clr_resv_term11_2_2 <= (((reduce_or(htw_tag3_q[47..44]) == lit(1, width: 1)) & (htw_tag3_q[35] == lit(1, width: 1))) & (htw_tag3_q[55..54] == lit(3, width: 2)))
    htw_tag3_clr_resv_term11_3_3 <= (((reduce_or(htw_tag3_q[47..44]) == lit(1, width: 1)) & (htw_tag3_q[35] == lit(1, width: 1))) & (htw_tag3_q[55..54] == lit(3, width: 2)))
    htw_tag3_clr_resv_term11 <= cat(
      htw_tag3_clr_resv_term11_3_3, htw_tag3_clr_resv_term11_2_2, htw_tag3_clr_resv_term11_1_1,
      htw_tag3_clr_resv_term11_0_0
    )
    _htw_tag4_clr_resv_d_0_0_276 = (((htw_tag3_clr_resv_term2_0_0 | htw_tag3_clr_resv_term4_0_0) | htw_tag3_clr_resv_term5_0_0) | htw_tag3_clr_resv_term6_0_0)
    _htw_tag4_clr_resv_d_0_0_277 = (((_htw_tag4_clr_resv_d_0_0_276 | htw_tag3_clr_resv_term7_0_0) | htw_tag3_clr_resv_term8_0_0) | htw_tag3_clr_resv_term9_0_0)
    htw_tag4_clr_resv_d_0_0 <= (_htw_tag4_clr_resv_d_0_0_277 | htw_tag3_clr_resv_term11_0_0)
    _htw_tag4_clr_resv_d_1_1_278 = (((htw_tag3_clr_resv_term2_1_1 | htw_tag3_clr_resv_term4_1_1) | htw_tag3_clr_resv_term5_1_1) | htw_tag3_clr_resv_term6_1_1)
    _htw_tag4_clr_resv_d_1_1_279 = (((_htw_tag4_clr_resv_d_1_1_278 | htw_tag3_clr_resv_term7_1_1) | htw_tag3_clr_resv_term8_1_1) | htw_tag3_clr_resv_term9_1_1)
    htw_tag4_clr_resv_d_1_1 <= (_htw_tag4_clr_resv_d_1_1_279 | htw_tag3_clr_resv_term11_1_1)
    _htw_tag4_clr_resv_d_2_2_280 = (((htw_tag3_clr_resv_term2_2_2 | htw_tag3_clr_resv_term4_2_2) | htw_tag3_clr_resv_term5_2_2) | htw_tag3_clr_resv_term6_2_2)
    _htw_tag4_clr_resv_d_2_2_281 = (((_htw_tag4_clr_resv_d_2_2_280 | htw_tag3_clr_resv_term7_2_2) | htw_tag3_clr_resv_term8_2_2) | htw_tag3_clr_resv_term9_2_2)
    htw_tag4_clr_resv_d_2_2 <= (_htw_tag4_clr_resv_d_2_2_281 | htw_tag3_clr_resv_term11_2_2)
    _htw_tag4_clr_resv_d_3_3_282 = (((htw_tag3_clr_resv_term2_3_3 | htw_tag3_clr_resv_term4_3_3) | htw_tag3_clr_resv_term5_3_3) | htw_tag3_clr_resv_term6_3_3)
    _htw_tag4_clr_resv_d_3_3_283 = (((_htw_tag4_clr_resv_d_3_3_282 | htw_tag3_clr_resv_term7_3_3) | htw_tag3_clr_resv_term8_3_3) | htw_tag3_clr_resv_term9_3_3)
    htw_tag4_clr_resv_d_3_3 <= (_htw_tag4_clr_resv_d_3_3_283 | htw_tag3_clr_resv_term11_3_3)
    htw_tag4_clr_resv_d <= cat(
      htw_tag4_clr_resv_d_3_3, htw_tag4_clr_resv_d_2_2, htw_tag4_clr_resv_d_1_1,
      htw_tag4_clr_resv_d_0_0
    )
    _pte0_score_qwbeat_d_0_0_284 = ((_pte0_score_dataval_d_105 & (reld_core_tag_tp2_q == lit(12, width: 5))) & (reld_qw_tp2_q == lit(3, width: 2)))
    pte0_score_qwbeat_d_0_0 <= mux(((pte0_seq_score_load == lit(1, width: 1)) | (pte0_seq_data_retry == lit(1, width: 1))), lit(0, width: 1), mux(_pte0_score_qwbeat_d_0_0_284, lit(1, width: 1), pte0_score_qwbeat_q[0]))
    _pte0_score_qwbeat_d_1_1_285 = ((_pte0_score_dataval_d_105 & (reld_core_tag_tp2_q == lit(12, width: 5))) & (reld_qw_tp2_q == lit(2, width: 2)))
    pte0_score_qwbeat_d_1_1 <= mux(((pte0_seq_score_load == lit(1, width: 1)) | (pte0_seq_data_retry == lit(1, width: 1))), lit(0, width: 1), mux(_pte0_score_qwbeat_d_1_1_285, lit(1, width: 1), pte0_score_qwbeat_q[1]))
    _pte0_score_qwbeat_d_2_2_286 = ((_pte0_score_dataval_d_105 & (reld_core_tag_tp2_q == lit(12, width: 5))) & (reld_qw_tp2_q == lit(1, width: 2)))
    pte0_score_qwbeat_d_2_2 <= mux(((pte0_seq_score_load == lit(1, width: 1)) | (pte0_seq_data_retry == lit(1, width: 1))), lit(0, width: 1), mux(_pte0_score_qwbeat_d_2_2_286, lit(1, width: 1), pte0_score_qwbeat_q[2]))
    _pte0_score_qwbeat_d_3_3_287 = ((_pte0_score_dataval_d_105 & (reld_core_tag_tp2_q == lit(12, width: 5))) & (reld_qw_tp2_q == lit(0, width: 2)))
    pte0_score_qwbeat_d_3_3 <= mux(((pte0_seq_score_load == lit(1, width: 1)) | (pte0_seq_data_retry == lit(1, width: 1))), lit(0, width: 1), mux(_pte0_score_qwbeat_d_3_3_287, lit(1, width: 1), pte0_score_qwbeat_q[3]))
    pte0_score_qwbeat_d <= cat(
      pte0_score_qwbeat_d_3_3, pte0_score_qwbeat_d_2_2, pte0_score_qwbeat_d_1_1,
      pte0_score_qwbeat_d_0_0
    )
    pte0_score_error_d_0_0 <= mux((pte0_seq_score_load == lit(1, width: 1)), lit(0, width: 1), mux((pte0_seq_data_retry == lit(1, width: 1)), lit(1, width: 1), pte0_score_error_q[0]))
    _pte0_score_error_d_1_1_288 = ((_pte0_score_dataval_d_105 & (reld_core_tag_tp2_q == lit(12, width: 5))) & (reld_ecc_err_ue_tp2_q == lit(1, width: 1)))
    pte0_score_error_d_1_1 <= mux((pte0_seq_score_load == lit(1, width: 1)), lit(0, width: 1), mux(_pte0_score_error_d_1_1_288, lit(1, width: 1), pte0_score_error_q[1]))
    _pte0_score_error_d_2_2_289 = ((_pte0_score_dataval_d_105 & (reld_core_tag_tp2_q == lit(12, width: 5))) & (reld_ecc_err_tp2_q == lit(1, width: 1)))
    pte0_score_error_d_2_2 <= mux((pte0_seq_score_load == lit(1, width: 1)), lit(0, width: 1), mux(_pte0_score_error_d_2_2_289, lit(1, width: 1), pte0_score_error_q[2]))
    pte0_score_error_d <= cat(pte0_score_error_d_2_2, pte0_score_error_d_1_1, pte0_score_error_d_0_0)
    _pte1_score_qwbeat_d_0_0_290 = ((_pte1_score_dataval_d_114 & (reld_core_tag_tp2_q == lit(13, width: 5))) & (reld_qw_tp2_q == lit(3, width: 2)))
    pte1_score_qwbeat_d_0_0 <= mux(((pte1_seq_score_load == lit(1, width: 1)) | (pte1_seq_data_retry == lit(1, width: 1))), lit(0, width: 1), mux(_pte1_score_qwbeat_d_0_0_290, lit(1, width: 1), pte1_score_qwbeat_q[0]))
    _pte1_score_qwbeat_d_1_1_291 = ((_pte1_score_dataval_d_114 & (reld_core_tag_tp2_q == lit(13, width: 5))) & (reld_qw_tp2_q == lit(2, width: 2)))
    pte1_score_qwbeat_d_1_1 <= mux(((pte1_seq_score_load == lit(1, width: 1)) | (pte1_seq_data_retry == lit(1, width: 1))), lit(0, width: 1), mux(_pte1_score_qwbeat_d_1_1_291, lit(1, width: 1), pte1_score_qwbeat_q[1]))
    _pte1_score_qwbeat_d_2_2_292 = ((_pte1_score_dataval_d_114 & (reld_core_tag_tp2_q == lit(13, width: 5))) & (reld_qw_tp2_q == lit(1, width: 2)))
    pte1_score_qwbeat_d_2_2 <= mux(((pte1_seq_score_load == lit(1, width: 1)) | (pte1_seq_data_retry == lit(1, width: 1))), lit(0, width: 1), mux(_pte1_score_qwbeat_d_2_2_292, lit(1, width: 1), pte1_score_qwbeat_q[2]))
    _pte1_score_qwbeat_d_3_3_293 = ((_pte1_score_dataval_d_114 & (reld_core_tag_tp2_q == lit(13, width: 5))) & (reld_qw_tp2_q == lit(0, width: 2)))
    pte1_score_qwbeat_d_3_3 <= mux(((pte1_seq_score_load == lit(1, width: 1)) | (pte1_seq_data_retry == lit(1, width: 1))), lit(0, width: 1), mux(_pte1_score_qwbeat_d_3_3_293, lit(1, width: 1), pte1_score_qwbeat_q[3]))
    pte1_score_qwbeat_d <= cat(
      pte1_score_qwbeat_d_3_3, pte1_score_qwbeat_d_2_2, pte1_score_qwbeat_d_1_1,
      pte1_score_qwbeat_d_0_0
    )
    pte1_score_error_d_0_0 <= mux((pte1_seq_score_load == lit(1, width: 1)), lit(0, width: 1), mux((pte1_seq_data_retry == lit(1, width: 1)), lit(1, width: 1), pte1_score_error_q[0]))
    _pte1_score_error_d_1_1_294 = ((_pte1_score_dataval_d_114 & (reld_core_tag_tp2_q == lit(13, width: 5))) & (reld_ecc_err_ue_tp2_q == lit(1, width: 1)))
    pte1_score_error_d_1_1 <= mux((pte1_seq_score_load == lit(1, width: 1)), lit(0, width: 1), mux(_pte1_score_error_d_1_1_294, lit(1, width: 1), pte1_score_error_q[1]))
    _pte1_score_error_d_2_2_295 = ((_pte1_score_dataval_d_114 & (reld_core_tag_tp2_q == lit(13, width: 5))) & (reld_ecc_err_tp2_q == lit(1, width: 1)))
    pte1_score_error_d_2_2 <= mux((pte1_seq_score_load == lit(1, width: 1)), lit(0, width: 1), mux(_pte1_score_error_d_2_2_295, lit(1, width: 1), pte1_score_error_q[2]))
    pte1_score_error_d <= cat(pte1_score_error_d_2_2, pte1_score_error_d_1_1, pte1_score_error_d_0_0)
    htw_dbg_lsu_thdid_0_0 <= (htw_lsu_thdid_q[2] | htw_lsu_thdid_q[0])
    htw_dbg_lsu_thdid_1_1 <= (htw_lsu_thdid_q[1] | htw_lsu_thdid_q[0])
    htw_dbg_lsu_thdid <= cat(htw_dbg_lsu_thdid_1_1, htw_dbg_lsu_thdid_0_0)
    unused_dc_5_2 <= cat(
      tlb_htw_req0_pending_q, tlb_htw_req1_pending_q, tlb_htw_req2_pending_q, tlb_htw_req3_pending_q
    )
    unused_dc_6_6 <= (pte1_reld_enable_lo_tp2 | pte1_reld_enable_hi_tp2)
    unused_dc_7_7 <= (pte0_reld_enable_lo_tp2 | pte0_reld_enable_hi_tp2)
    unused_dc_8_8 <= reduce_or(htw_tag3_q[15..0])
    unused_dc_9_9 <= reduce_or(htw_tag3_q[23..18])
    unused_dc_10_10 <= htw_tag3_q[34]
    unused_dc_11_11 <= reduce_or(htw_tag3_q[39..36])
    unused_dc_12_12 <= htw_tag3_q[48]
    unused_dc_13_13 <= htw_tag3_q[51]
    unused_dc_14_14 <= reduce_or(tlb_htw_req_tag[17..16])
    unused_dc_20_20 <= reduce_or(lcb_mpw1_dc_b[3..0])
    unused_dc_21_21 <= reduce_or(lcb_delay_lclkr_dc[3..0])
    unused_dc <= cat(
      unused_dc_21_21, unused_dc_20_20, pc_func_sl_force, pc_func_sl_thold_0_b, tc_scan_dis_dc_b,
      tc_scan_diag_dc, tc_lbist_en_dc, unused_dc_14_14, unused_dc_13_13, unused_dc_12_12,
      unused_dc_11_11, unused_dc_10_10, unused_dc_9_9, unused_dc_8_8, unused_dc_7_7, unused_dc_6_6,
      unused_dc_5_2, htw_lsuptr_alt_d
    )
    ac_func_scan_out_0_0 <= htw_seq_latch_scout[1]
    ac_func_scan_out_1_1 <= tlb_htw_req0_valid_latch_scout
    ac_func_scan_out <= cat(ac_func_scan_out_1_1, ac_func_scan_out_0_0)
    sov_0 <= cat(
      tlb_htw_req0_valid_latch_scout, tlb_htw_req0_pending_latch_scout, tlb_htw_req0_tag_latch_scout,
      tlb_htw_req0_way_latch_scout, tlb_htw_req1_valid_latch_scout, tlb_htw_req1_pending_latch_scout,
      tlb_htw_req1_tag_latch_scout, tlb_htw_req1_way_latch_scout, tlb_htw_req2_valid_latch_scout,
      tlb_htw_req2_pending_latch_scout, tlb_htw_req2_tag_latch_scout, tlb_htw_req2_way_latch_scout,
      tlb_htw_req3_valid_latch_scout, tlb_htw_req3_pending_latch_scout, tlb_htw_req3_tag_latch_scout,
      tlb_htw_req3_way_latch_scout, spare_a_latch_scout
    )
    sov_1 <= cat(
      htw_seq_latch_scout, htw_inptr_latch_scout, htw_lsuptr_latch_scout, htw_lsu_ttype_latch_scout,
      htw_lsu_thdid_latch_scout, htw_lsu_wimge_latch_scout, htw_lsu_u_latch_scout,
      htw_lsu_addr_latch_scout, pte0_seq_latch_scout, pte0_score_ptr_latch_scout,
      pte0_score_cl_offset_latch_scout, pte0_score_error_latch_scout, pte0_score_qwbeat_latch_scout,
      pte0_score_ibit_latch_scout, pte0_score_pending_latch_scout, pte0_score_dataval_latch_scout,
      pte1_seq_latch_scout, pte1_score_ptr_latch_scout, pte1_score_cl_offset_latch_scout,
      pte1_score_error_latch_scout, pte1_score_qwbeat_latch_scout, pte1_score_ibit_latch_scout,
      pte1_score_pending_latch_scout, pte1_score_dataval_latch_scout, pte_load_ptr_latch_scout,
      ptereload_ptr_latch_scout, reld_core_tag_tm1_latch_scout, reld_qw_tm1_latch_scout,
      reld_crit_qw_tm1_latch_scout, reld_ditc_tm1_latch_scout, reld_data_vld_tm1_latch_scout,
      reld_core_tag_t_latch_scout, reld_qw_t_latch_scout, reld_crit_qw_t_latch_scout,
      reld_ditc_t_latch_scout, reld_data_vld_t_latch_scout, reld_core_tag_tp1_latch_scout,
      reld_qw_tp1_latch_scout, reld_crit_qw_tp1_latch_scout, reld_ditc_tp1_latch_scout,
      reld_data_vld_tp1_latch_scout, reld_core_tag_tp2_latch_scout, reld_qw_tp2_latch_scout,
      reld_crit_qw_tp2_latch_scout, reld_ditc_tp2_latch_scout, reld_data_vld_tp2_latch_scout,
      reld_ecc_err_tp2_latch_scout, reld_ecc_err_ue_tp2_latch_scout, reld_data_tp1_latch_scout,
      reld_data_tp2_latch_scout, pte0_reld_data_tp3_latch_scout, pte1_reld_data_tp3_latch_scout,
      htw_tag3_latch_scout, htw_tag4_clr_resv_latch_scout, htw_tag5_clr_resv_latch_scout,
      spare_b_latch_scout
    )
  end
end
