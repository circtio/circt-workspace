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
# //* TITLE: debug event mux
# //*
# //* NAME: mmq_dbg.v
# //*
# //*********************************************************************

# dev/verilog/work/mmq_dbg.v:43 (fixed configuration)
class MmqDbg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_dbg"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_func_slp_sl_thold_2
  input :pc_func_slp_nsl_thold_2
  input :pc_sg_2
  input :pc_fce_2
  input :tc_ac_ccflush_dc
  input :lcb_clkoff_dc_b
  input :lcb_act_dis_dc
  input :lcb_d_mode_dc
  input :lcb_delay_lclkr_dc
  input :lcb_mpw1_dc_b
  input :lcb_mpw2_dc_b
  input :scan_in
  output :scan_out
  input :mmucr2, width: 4
  input :pc_mm_trace_bus_enable
  input :pc_mm_debug_mux1_ctrls, width: 11
  input :debug_bus_in, width: 32
  output :debug_bus_out, width: 32
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4
  input :spr_dbg_match_64b
  input :spr_dbg_match_any_mmu
  input :spr_dbg_match_any_mas
  input :spr_dbg_match_pid
  input :spr_dbg_match_lpidr
  input :spr_dbg_match_mmucr0
  input :spr_dbg_match_mmucr1
  input :spr_dbg_match_mmucr2
  input :spr_dbg_match_mmucr3
  input :spr_dbg_match_mmucsr0
  input :spr_dbg_match_mmucfg
  input :spr_dbg_match_tlb0cfg
  input :spr_dbg_match_tlb0ps
  input :spr_dbg_match_lratcfg
  input :spr_dbg_match_lratps
  input :spr_dbg_match_eptcfg
  input :spr_dbg_match_lper
  input :spr_dbg_match_lperu
  input :spr_dbg_match_mas0
  input :spr_dbg_match_mas1
  input :spr_dbg_match_mas2
  input :spr_dbg_match_mas2u
  input :spr_dbg_match_mas3
  input :spr_dbg_match_mas4
  input :spr_dbg_match_mas5
  input :spr_dbg_match_mas6
  input :spr_dbg_match_mas7
  input :spr_dbg_match_mas8
  input :spr_dbg_match_mas01_64b
  input :spr_dbg_match_mas56_64b
  input :spr_dbg_match_mas73_64b
  input :spr_dbg_match_mas81_64b
  input :spr_dbg_slowspr_val_int
  input :spr_dbg_slowspr_rw_int
  input :spr_dbg_slowspr_etid_int, width: 2
  input :spr_dbg_slowspr_addr_int, width: 10
  input :spr_dbg_slowspr_val_out
  input :spr_dbg_slowspr_done_out
  input :spr_dbg_slowspr_data_out, width: 64
  input :inval_dbg_seq_q, width: 5
  input :inval_dbg_seq_idle
  input :inval_dbg_seq_snoop_inprogress
  input :inval_dbg_seq_snoop_done
  input :inval_dbg_seq_local_done
  input :inval_dbg_seq_tlb0fi_done
  input :inval_dbg_seq_tlbwe_snoop_done
  input :inval_dbg_ex6_valid
  input :inval_dbg_ex6_thdid, width: 2
  input :inval_dbg_ex6_ttype, width: 3
  input :inval_dbg_snoop_forme
  input :inval_dbg_snoop_local_reject
  input :inval_dbg_an_ac_back_inv_q, width: 7
  input :inval_dbg_an_ac_back_inv_lpar_id_q, width: 8
  input :inval_dbg_an_ac_back_inv_addr_q, width: 42
  input :inval_dbg_snoop_valid_q, width: 3
  input :inval_dbg_snoop_ack_q, width: 3
  input :inval_dbg_snoop_attr_q, width: 35
  input :inval_dbg_snoop_attr_tlb_spec_q, width: 2
  input :inval_dbg_snoop_vpn_q, width: 35
  input :inval_dbg_lsu_tokens_q, width: 2
  input :tlb_req_dbg_ierat_iu5_valid_q
  input :tlb_req_dbg_ierat_iu5_thdid, width: 2
  input :tlb_req_dbg_ierat_iu5_state_q, width: 4
  input :tlb_req_dbg_ierat_inptr_q, width: 2
  input :tlb_req_dbg_ierat_outptr_q, width: 2
  input :tlb_req_dbg_ierat_req_valid_q, width: 4
  input :tlb_req_dbg_ierat_req_nonspec_q, width: 4
  input :tlb_req_dbg_ierat_req_thdid, width: 8
  input :tlb_req_dbg_ierat_req_dup_q, width: 4
  input :tlb_req_dbg_derat_ex6_valid_q
  input :tlb_req_dbg_derat_ex6_thdid, width: 2
  input :tlb_req_dbg_derat_ex6_state_q, width: 4
  input :tlb_req_dbg_derat_inptr_q, width: 2
  input :tlb_req_dbg_derat_outptr_q, width: 2
  input :tlb_req_dbg_derat_req_valid_q, width: 4
  input :tlb_req_dbg_derat_req_thdid, width: 8
  input :tlb_req_dbg_derat_req_ttype_q, width: 8
  input :tlb_req_dbg_derat_req_dup_q, width: 4
  input :tlb_ctl_dbg_seq_q, width: 6
  input :tlb_ctl_dbg_seq_idle
  input :tlb_ctl_dbg_seq_any_done_sig
  input :tlb_ctl_dbg_seq_abort
  input :tlb_ctl_dbg_any_tlb_req_sig
  input :tlb_ctl_dbg_any_req_taken_sig
  input :tlb_ctl_dbg_tag0_valid
  input :tlb_ctl_dbg_tag0_thdid, width: 2
  input :tlb_ctl_dbg_tag0_type, width: 3
  input :tlb_ctl_dbg_tag0_wq, width: 2
  input :tlb_ctl_dbg_tag0_gs
  input :tlb_ctl_dbg_tag0_pr
  input :tlb_ctl_dbg_tag0_atsel
  input :tlb_ctl_dbg_tag5_tlb_write_q, width: 4
  input :tlb_ctl_dbg_resv_valid, width: 4
  input :tlb_ctl_dbg_set_resv, width: 4
  input :tlb_ctl_dbg_resv_match_vec_q, width: 4
  input :tlb_ctl_dbg_any_tag_flush_sig
  input :tlb_ctl_dbg_resv0_tag0_lpid_match
  input :tlb_ctl_dbg_resv0_tag0_pid_match
  input :tlb_ctl_dbg_resv0_tag0_as_snoop_match
  input :tlb_ctl_dbg_resv0_tag0_gs_snoop_match
  input :tlb_ctl_dbg_resv0_tag0_as_tlbwe_match
  input :tlb_ctl_dbg_resv0_tag0_gs_tlbwe_match
  input :tlb_ctl_dbg_resv0_tag0_ind_match
  input :tlb_ctl_dbg_resv0_tag0_epn_loc_match
  input :tlb_ctl_dbg_resv0_tag0_epn_glob_match
  input :tlb_ctl_dbg_resv0_tag0_class_match
  input :tlb_ctl_dbg_resv1_tag0_lpid_match
  input :tlb_ctl_dbg_resv1_tag0_pid_match
  input :tlb_ctl_dbg_resv1_tag0_as_snoop_match
  input :tlb_ctl_dbg_resv1_tag0_gs_snoop_match
  input :tlb_ctl_dbg_resv1_tag0_as_tlbwe_match
  input :tlb_ctl_dbg_resv1_tag0_gs_tlbwe_match
  input :tlb_ctl_dbg_resv1_tag0_ind_match
  input :tlb_ctl_dbg_resv1_tag0_epn_loc_match
  input :tlb_ctl_dbg_resv1_tag0_epn_glob_match
  input :tlb_ctl_dbg_resv1_tag0_class_match
  input :tlb_ctl_dbg_resv2_tag0_lpid_match
  input :tlb_ctl_dbg_resv2_tag0_pid_match
  input :tlb_ctl_dbg_resv2_tag0_as_snoop_match
  input :tlb_ctl_dbg_resv2_tag0_gs_snoop_match
  input :tlb_ctl_dbg_resv2_tag0_as_tlbwe_match
  input :tlb_ctl_dbg_resv2_tag0_gs_tlbwe_match
  input :tlb_ctl_dbg_resv2_tag0_ind_match
  input :tlb_ctl_dbg_resv2_tag0_epn_loc_match
  input :tlb_ctl_dbg_resv2_tag0_epn_glob_match
  input :tlb_ctl_dbg_resv2_tag0_class_match
  input :tlb_ctl_dbg_resv3_tag0_lpid_match
  input :tlb_ctl_dbg_resv3_tag0_pid_match
  input :tlb_ctl_dbg_resv3_tag0_as_snoop_match
  input :tlb_ctl_dbg_resv3_tag0_gs_snoop_match
  input :tlb_ctl_dbg_resv3_tag0_as_tlbwe_match
  input :tlb_ctl_dbg_resv3_tag0_gs_tlbwe_match
  input :tlb_ctl_dbg_resv3_tag0_ind_match
  input :tlb_ctl_dbg_resv3_tag0_epn_loc_match
  input :tlb_ctl_dbg_resv3_tag0_epn_glob_match
  input :tlb_ctl_dbg_resv3_tag0_class_match
  input :tlb_ctl_dbg_clr_resv_q, width: 4
  input :tlb_ctl_dbg_clr_resv_terms, width: 4
  input :tlb_cmp_dbg_tag4, width: 122
  input :tlb_cmp_dbg_tag4_wayhit, width: 5
  input :tlb_cmp_dbg_addr4, width: 7
  input :tlb_cmp_dbg_tag4_way, width: 168
  input :tlb_cmp_dbg_tag4_parerr, width: 5
  input :tlb_cmp_dbg_tag4_lru_dataout_q, width: 12
  input :tlb_cmp_dbg_tag5_tlb_datain_q, width: 168
  input :tlb_cmp_dbg_tag5_lru_datain_q, width: 12
  input :tlb_cmp_dbg_tag5_lru_write
  input :tlb_cmp_dbg_tag5_any_exception
  input :tlb_cmp_dbg_tag5_except_type_q, width: 4
  input :tlb_cmp_dbg_tag5_except_thdid_q, width: 2
  input :tlb_cmp_dbg_tag5_erat_rel_val, width: 10
  input :tlb_cmp_dbg_tag5_erat_rel_data, width: 132
  input :tlb_cmp_dbg_erat_dup_q, width: 20
  input :tlb_cmp_dbg_addr_enable, width: 9
  input :tlb_cmp_dbg_pgsize_enable
  input :tlb_cmp_dbg_class_enable
  input :tlb_cmp_dbg_extclass_enable, width: 2
  input :tlb_cmp_dbg_state_enable, width: 2
  input :tlb_cmp_dbg_thdid_enable
  input :tlb_cmp_dbg_pid_enable
  input :tlb_cmp_dbg_lpid_enable
  input :tlb_cmp_dbg_ind_enable
  input :tlb_cmp_dbg_iprot_enable
  input :tlb_cmp_dbg_way0_entry_v
  input :tlb_cmp_dbg_way0_addr_match
  input :tlb_cmp_dbg_way0_pgsize_match
  input :tlb_cmp_dbg_way0_class_match
  input :tlb_cmp_dbg_way0_extclass_match
  input :tlb_cmp_dbg_way0_state_match
  input :tlb_cmp_dbg_way0_thdid_match
  input :tlb_cmp_dbg_way0_pid_match
  input :tlb_cmp_dbg_way0_lpid_match
  input :tlb_cmp_dbg_way0_ind_match
  input :tlb_cmp_dbg_way0_iprot_match
  input :tlb_cmp_dbg_way1_entry_v
  input :tlb_cmp_dbg_way1_addr_match
  input :tlb_cmp_dbg_way1_pgsize_match
  input :tlb_cmp_dbg_way1_class_match
  input :tlb_cmp_dbg_way1_extclass_match
  input :tlb_cmp_dbg_way1_state_match
  input :tlb_cmp_dbg_way1_thdid_match
  input :tlb_cmp_dbg_way1_pid_match
  input :tlb_cmp_dbg_way1_lpid_match
  input :tlb_cmp_dbg_way1_ind_match
  input :tlb_cmp_dbg_way1_iprot_match
  input :tlb_cmp_dbg_way2_entry_v
  input :tlb_cmp_dbg_way2_addr_match
  input :tlb_cmp_dbg_way2_pgsize_match
  input :tlb_cmp_dbg_way2_class_match
  input :tlb_cmp_dbg_way2_extclass_match
  input :tlb_cmp_dbg_way2_state_match
  input :tlb_cmp_dbg_way2_thdid_match
  input :tlb_cmp_dbg_way2_pid_match
  input :tlb_cmp_dbg_way2_lpid_match
  input :tlb_cmp_dbg_way2_ind_match
  input :tlb_cmp_dbg_way2_iprot_match
  input :tlb_cmp_dbg_way3_entry_v
  input :tlb_cmp_dbg_way3_addr_match
  input :tlb_cmp_dbg_way3_pgsize_match
  input :tlb_cmp_dbg_way3_class_match
  input :tlb_cmp_dbg_way3_extclass_match
  input :tlb_cmp_dbg_way3_state_match
  input :tlb_cmp_dbg_way3_thdid_match
  input :tlb_cmp_dbg_way3_pid_match
  input :tlb_cmp_dbg_way3_lpid_match
  input :tlb_cmp_dbg_way3_ind_match
  input :tlb_cmp_dbg_way3_iprot_match
  input :lrat_dbg_tag1_addr_enable
  input :lrat_dbg_tag2_matchline_q, width: 8
  input :lrat_dbg_entry0_addr_match
  input :lrat_dbg_entry0_lpid_match
  input :lrat_dbg_entry0_entry_v
  input :lrat_dbg_entry0_entry_x
  input :lrat_dbg_entry0_size, width: 4
  input :lrat_dbg_entry1_addr_match
  input :lrat_dbg_entry1_lpid_match
  input :lrat_dbg_entry1_entry_v
  input :lrat_dbg_entry1_entry_x
  input :lrat_dbg_entry1_size, width: 4
  input :lrat_dbg_entry2_addr_match
  input :lrat_dbg_entry2_lpid_match
  input :lrat_dbg_entry2_entry_v
  input :lrat_dbg_entry2_entry_x
  input :lrat_dbg_entry2_size, width: 4
  input :lrat_dbg_entry3_addr_match
  input :lrat_dbg_entry3_lpid_match
  input :lrat_dbg_entry3_entry_v
  input :lrat_dbg_entry3_entry_x
  input :lrat_dbg_entry3_size, width: 4
  input :lrat_dbg_entry4_addr_match
  input :lrat_dbg_entry4_lpid_match
  input :lrat_dbg_entry4_entry_v
  input :lrat_dbg_entry4_entry_x
  input :lrat_dbg_entry4_size, width: 4
  input :lrat_dbg_entry5_addr_match
  input :lrat_dbg_entry5_lpid_match
  input :lrat_dbg_entry5_entry_v
  input :lrat_dbg_entry5_entry_x
  input :lrat_dbg_entry5_size, width: 4
  input :lrat_dbg_entry6_addr_match
  input :lrat_dbg_entry6_lpid_match
  input :lrat_dbg_entry6_entry_v
  input :lrat_dbg_entry6_entry_x
  input :lrat_dbg_entry6_size, width: 4
  input :lrat_dbg_entry7_addr_match
  input :lrat_dbg_entry7_lpid_match
  input :lrat_dbg_entry7_entry_v
  input :lrat_dbg_entry7_entry_x
  input :lrat_dbg_entry7_size, width: 4
  input :htw_dbg_seq_idle
  input :htw_dbg_pte0_seq_idle
  input :htw_dbg_pte1_seq_idle
  input :htw_dbg_seq_q, width: 2
  input :htw_dbg_inptr_q, width: 2
  input :htw_dbg_pte0_seq_q, width: 3
  input :htw_dbg_pte1_seq_q, width: 3
  input :htw_dbg_ptereload_ptr_q
  input :htw_dbg_lsuptr_q, width: 2
  input :htw_dbg_req_valid_q, width: 4
  input :htw_dbg_resv_valid_vec, width: 4
  input :htw_dbg_tag4_clr_resv_q, width: 4
  input :htw_dbg_tag4_clr_resv_terms, width: 4
  input :htw_dbg_pte0_score_ptr_q, width: 2
  input :htw_dbg_pte0_score_cl_offset_q, width: 3
  input :htw_dbg_pte0_score_error_q, width: 3
  input :htw_dbg_pte0_score_qwbeat_q, width: 4
  input :htw_dbg_pte0_score_pending_q
  input :htw_dbg_pte0_score_ibit_q
  input :htw_dbg_pte0_score_dataval_q
  input :htw_dbg_pte0_reld_for_me_tm1
  input :htw_dbg_pte1_score_ptr_q, width: 2
  input :htw_dbg_pte1_score_cl_offset_q, width: 3
  input :htw_dbg_pte1_score_error_q, width: 3
  input :htw_dbg_pte1_score_qwbeat_q, width: 4
  input :htw_dbg_pte1_score_pending_q
  input :htw_dbg_pte1_score_ibit_q
  input :htw_dbg_pte1_score_dataval_q
  input :htw_dbg_pte1_reld_for_me_tm1
  input :mm_xu_lsu_req
  input :mm_xu_lsu_ttype, width: 2
  input :mm_xu_lsu_wimge, width: 5
  input :mm_xu_lsu_u, width: 4
  input :mm_xu_lsu_addr, width: 42
  input :mm_xu_lsu_lpid, width: 8
  input :mm_xu_lsu_gs
  input :mm_xu_lsu_ind
  input :mm_xu_lsu_lbit
  input :xu_mm_lsu_token
  input :tlb_mas_tlbre
  input :tlb_mas_tlbsx_hit
  input :tlb_mas_tlbsx_miss
  input :tlb_mas_dtlb_error
  input :tlb_mas_itlb_error
  input :tlb_mas_thdid, width: 4
  input :lrat_mas_tlbre
  input :lrat_mas_tlbsx_hit
  input :lrat_mas_tlbsx_miss
  input :lrat_mas_thdid, width: 4
  input :lrat_tag3_hit_status, width: 4
  input :lrat_tag3_hit_entry, width: 3
  input :tlb_seq_ierat_req
  input :tlb_seq_derat_req
  input :mm_xu_hold_req
  input :xu_mm_hold_ack
  input :mm_xu_hold_done
  input :mmucsr0_tlb0fi
  input :tlbwe_back_inv_valid
  input :tlbwe_back_inv_attr, width: 2
  input :xu_mm_lmq_stq_empty
  input :iu_mm_lmq_empty
  input :mm_xu_eratmiss_done
  input :mm_iu_barrier_done
  input :mm_xu_ex3_flush_req
  input :mm_xu_illeg_instr
  input :lrat_tag4_hit_status, width: 4
  input :lrat_tag4_hit_entry, width: 3
  input :mm_xu_cr0_eq
  input :mm_xu_cr0_eq_valid
  input :tlb_htw_req_valid
  input :htw_lsu_req_valid
  input :htw_dbg_lsu_thdid, width: 2
  input :htw_lsu_ttype, width: 2
  input :htw_lsu_addr, width: 42
  input :ptereload_req_taken
  input :ptereload_req_pte, width: 64

  wire :pc_mm_trace_bus_enable_q
  wire :pc_mm_debug_mux1_ctrls_q, width: 11
  wire :pc_mm_debug_mux1_ctrls_loc_d, width: 11
  wire :pc_mm_debug_mux1_ctrls_loc_q, width: 11
  wire :trigger_data_out_d, width: 12
  wire :trigger_data_out_q, width: 12
  wire :trace_data_out_d, width: 32
  wire :trace_data_out_q, width: 32
  wire :trace_data_out_int_q, width: 8
  wire :debug_d, width: 372
  wire :debug_q, width: 372
  wire :trigger_d, width: 48
  wire :trigger_q, width: 48
  wire :debug_bus_in_q, width: 32
  wire :trace_triggers_in_q, width: 12
  wire :coretrace_ctrls_in_q, width: 4
  wire :coretrace_ctrls_out_d, width: 4
  wire :coretrace_ctrls_out_q, width: 4
  wire :dbg_group0, width: 88
  wire :dbg_group1, width: 88
  wire :dbg_group2, width: 88
  wire :dbg_group3, width: 88
  wire :dbg_group4, width: 88
  wire :dbg_group5, width: 88
  wire :dbg_group6, width: 88
  wire :dbg_group7, width: 88
  wire :dbg_group8, width: 88
  wire :dbg_group9, width: 88
  wire :dbg_group10a, width: 88
  wire :dbg_group11a, width: 88
  wire :dbg_group12a, width: 88
  wire :dbg_group13a, width: 88
  wire :dbg_group14a, width: 88
  wire :dbg_group15a, width: 88
  wire :dbg_group10b, width: 88
  wire :dbg_group11b, width: 88
  wire :dbg_group12b, width: 88
  wire :dbg_group13b, width: 88
  wire :dbg_group14b, width: 88
  wire :dbg_group15b, width: 88
  wire :dbg_group10, width: 88
  wire :dbg_group11, width: 88
  wire :dbg_group12, width: 88
  wire :dbg_group13, width: 88
  wire :dbg_group14, width: 88
  wire :dbg_group15, width: 88
  wire :trg_group0, width: 12
  wire :trg_group1, width: 12
  wire :trg_group2, width: 12
  wire :trg_group3a, width: 12
  wire :trg_group3b, width: 12
  wire :trg_group3, width: 12
  wire :dbg_group0a, width: 32
  wire :tlb_ctl_dbg_tag1_valid
  wire :tlb_ctl_dbg_tag1_thdid, width: 2
  wire :tlb_ctl_dbg_tag1_type, width: 3
  wire :tlb_ctl_dbg_tag1_wq, width: 2
  wire :tlb_ctl_dbg_tag1_gs
  wire :tlb_ctl_dbg_tag1_pr
  wire :tlb_ctl_dbg_tag1_atsel
  wire :tlb_cmp_dbg_tag4_thdid, width: 2
  wire :tlb_cmp_dbg_tag4_type, width: 3
  wire :tlb_cmp_dbg_tag4_valid
  wire :tlb_cmp_dbg_tag5_wayhit, width: 5
  wire :tlb_cmp_dbg_tag5_thdid, width: 2
  wire :tlb_cmp_dbg_tag5_type, width: 3
  wire :tlb_cmp_dbg_tag5_class, width: 2
  wire :tlb_cmp_dbg_tag5_iorderat_rel_val
  wire :tlb_cmp_dbg_tag5_iorderat_rel_hit
  wire :tlb_cmp_dbg_tag5_way, width: 168
  wire :tlb_cmp_dbg_tag5_lru_dataout, width: 12
  wire :unused_dc, width: 12
  wire :unused_debug_latch_scan, width: 372
  wire :unused_trigger_latch_scan, width: 48
  wire :unused_busin_latch_scan, width: 32
  wire :unused_trigin_latch_scan, width: 12
  wire :unused_coretrace_ctrls_in_latch_scan, width: 4
  wire :pc_func_slp_sl_thold_1
  wire :pc_func_slp_sl_thold_0
  wire :pc_func_slp_sl_thold_0_b
  wire :pc_func_slp_sl_force
  wire :pc_func_slp_nsl_thold_1
  wire :pc_func_slp_nsl_thold_0
  wire :pc_func_slp_nsl_thold_0_b
  wire :pc_func_slp_nsl_force
  wire :pc_sg_1
  wire :pc_sg_0
  wire :pc_fce_1
  wire :pc_fce_0
  wire :siv, width: 79
  wire :sov, width: 79
  wire :tidn
  wire :tiup
  wire :dbg_mux0_dbg_group0, width: 32
  wire :dbg_mux0_dbg_group1, width: 32
  wire :dbg_mux0_dbg_group2, width: 32
  wire :dbg_mux0_dbg_group3, width: 32
  wire :dbg_mux0_dbg_group4, width: 32
  wire :dbg_mux0_dbg_group5, width: 32
  wire :dbg_mux0_dbg_group6, width: 32
  wire :dbg_mux0_dbg_group7, width: 32
  wire :dbg_mux0_dbg_group8, width: 32
  wire :dbg_mux0_dbg_group9, width: 32
  wire :dbg_mux0_dbg_group10, width: 32
  wire :dbg_mux0_dbg_group11, width: 32
  wire :dbg_mux0_dbg_group12, width: 32
  wire :dbg_mux0_dbg_group13, width: 32
  wire :dbg_mux0_dbg_group14, width: 32
  wire :dbg_mux0_dbg_group15, width: 32
  wire :trace_bus_enable_latch_scin
  wire :trace_bus_enable_latch_scout
  wire :debug_mux1_ctrls_latch_scin, width: 11
  wire :debug_mux1_ctrls_latch_scout, width: 11
  wire :debug_mux1_ctrls_loc_latch_scin, width: 11
  wire :debug_mux1_ctrls_loc_latch_scout, width: 11
  wire :trigger_data_latch_scin, width: 12
  wire :trigger_data_latch_din, width: 12
  wire :trigger_data_latch_scout, width: 12
  wire :trace_data_out_latch_scin, width: 32
  wire :trace_data_out_latch_scout, width: 32
  wire :trace_data_out_int_latch_scin, width: 8
  wire :trace_data_out_int_latch_din, width: 8
  wire :trace_data_out_int_latch_scout, width: 8
  wire :coretrace_ctrls_out_latch_scin, width: 4
  wire :coretrace_ctrls_out_latch_scout, width: 4
  wire :trace_triggers_in_latch_din, width: 12
  wire :perv_2to1_plat_din, width: 4
  wire :perv_2to1_plat_q, width: 4
  wire :perv_1to0_plat_din, width: 4
  wire :perv_1to0_plat_q, width: 4
  wire :debug_d_95_12, width: 84
  wire :debug_d_179_96, width: 84
  wire :debug_d_366_365, width: 2
  wire :tlb_cmp_dbg_tag5_way_83_0, width: 84
  wire :tlb_cmp_dbg_tag5_way_167_84, width: 84
  wire :dbg_group0_31_0, width: 32
  wire :dbg_group0_63_32, width: 32
  wire :dbg_group0a_0_0
  wire :dbg_group0a_1_1
  wire :dbg_group0a_3_3
  wire :dbg_group0a_4_4
  wire :dbg_group1_72_72
  wire :dbg_group1_73_73
  wire :dbg_group1_79_78, width: 2
  wire :dbg_group2_20_0, width: 21
  wire :dbg_group3_64_64
  wire :dbg_group3_65_65
  wire :dbg_group3_76_76
  wire :dbg_group3_79_78, width: 2
  wire :dbg_group4_6_6
  wire :dbg_group4_9_9
  wire :dbg_group4_75_72, width: 4
  wire :tlb_cmp_dbg_tag4_thdid_0_0
  wire :tlb_cmp_dbg_tag4_thdid_1_1
  wire :tlb_cmp_dbg_tag4_type_0_0
  wire :tlb_cmp_dbg_tag4_type_1_1
  wire :tlb_cmp_dbg_tag4_type_2_2
  wire :dbg_group6_35_0, width: 36
  wire :dbg_group6_49_36, width: 14
  wire :dbg_group6_50_50
  wire :dbg_group6_58_51, width: 8
  wire :dbg_group6_59_59
  wire :dbg_group6_63_60, width: 4
  wire :dbg_group6_71_71
  wire :dbg_group6_72_72
  wire :dbg_group6_73_73
  wire :dbg_group6_74_74
  wire :dbg_group6_77_75, width: 3
  wire :dbg_group6_79_78, width: 2
  wire :dbg_group6_81_80, width: 2
  wire :dbg_group7_63_0, width: 64
  wire :dbg_group7_67_64, width: 4
  wire :dbg_group7_77_75, width: 3
  wire :dbg_group7_79_78, width: 2
  wire :dbg_group7_81_80, width: 2
  wire :dbg_group8_0_0
  wire :dbg_group8_1_1
  wire :dbg_group8_21_18, width: 4
  wire :dbg_group8_53_29, width: 25
  wire :dbg_group8_67_54, width: 14
  wire :dbg_group8_71_68, width: 4
  wire :dbg_group8_74_72, width: 3
  wire :dbg_group8_75_75
  wire :dbg_group8_76_76
  wire :dbg_group8_77_77
  wire :dbg_group8_78_78
  wire :dbg_group8_79_79
  wire :dbg_group8_81_80, width: 2
  wire :dbg_group9_1_1
  wire :dbg_group9_2_2
  wire :dbg_group9_10_10
  wire :dbg_group9_36_36
  wire :dbg_group9_59_56, width: 4
  wire :dbg_group9_67_67
  wire :dbg_group9_68_68
  wire :dbg_group9_69_69
  wire :dbg_group9_71_70, width: 2
  wire :dbg_group9_74_72, width: 3
  wire :dbg_group9_75_75
  wire :dbg_group9_77_76, width: 2
  wire :dbg_group9_78_78
  wire :dbg_group9_79_79
  wire :dbg_group9_80_80
  wire :dbg_group9_81_81
  wire :dbg_group10a_65_0, width: 66
  wire :dbg_group10a_79_76, width: 4
  wire :dbg_group10b_0_0
  wire :dbg_group10b_1_1
  wire :dbg_group10b_2_2
  wire :dbg_group10b_3_3
  wire :dbg_group10b_87_4, width: 84
  wire :dbg_group11a_65_0, width: 66
  wire :dbg_group11a_79_76, width: 4
  wire :dbg_group11b_0_0
  wire :dbg_group11b_1_1
  wire :dbg_group11b_2_2
  wire :dbg_group11b_3_3
  wire :dbg_group11b_87_4, width: 84
  wire :dbg_group12a_67_28, width: 40
  wire :dbg_group12b_0_0
  wire :dbg_group12b_1_1
  wire :dbg_group12b_2_2
  wire :dbg_group12b_3_3
  wire :dbg_group12b_87_4, width: 84
  wire :dbg_group13a_71_8, width: 64
  wire :dbg_group13a_83_82, width: 2
  wire :dbg_group13b_0_0
  wire :dbg_group13b_1_1
  wire :dbg_group13b_2_2
  wire :dbg_group13b_3_3
  wire :dbg_group13b_87_4, width: 84
  wire :dbg_group14a_80_80
  wire :dbg_group14b_5_0, width: 6
  wire :dbg_group14b_9_6, width: 4
  wire :dbg_group14b_29_10, width: 20
  wire :dbg_group14b_31_30, width: 2
  wire :dbg_group14b_32_32
  wire :dbg_group14b_33_33
  wire :dbg_group14b_37_34, width: 4
  wire :dbg_group14b_41_38, width: 4
  wire :dbg_group14b_61_42, width: 20
  wire :dbg_group14b_75_62, width: 14
  wire :dbg_group14b_83_76, width: 8
  wire :dbg_group14b_84_84
  wire :dbg_group14b_85_85
  wire :dbg_group14b_86_86
  wire :dbg_group14b_87_87
  wire :dbg_group15a_78_66, width: 13
  wire :dbg_group15b_3_0, width: 4
  wire :dbg_group15b_4_4
  wire :dbg_group15b_5_5
  wire :dbg_group15b_9_6, width: 4
  wire :dbg_group15b_13_10, width: 4
  wire :dbg_group15b_87_14, width: 74
  wire :trg_group0_1_1
  wire :trg_group0_2_2
  wire :trg_group0_3_3
  wire :trg_group0_5_5
  wire :trg_group0_11_11
  wire :trg_group1_0_0
  wire :trg_group2_0_0
  wire :trg_group2_1_1
  wire :trg_group2_7_7
  wire :trg_group3a_2_2
  wire :trg_group3a_3_3
  wire :trg_group3a_4_4
  wire :trg_group3b_1_1
  wire :trg_group3b_2_2
  wire :unused_dc_0_0
  wire :unused_dc_1_1
  wire :unused_dc_2_2
  wire :unused_dc_3_3
  wire :unused_dc_4_4
  wire :unused_dc_5_5
  wire :unused_dc_6_6
  wire :unused_dc_7_7
  wire :unused_dc_8_8
  wire :unused_dc_9_9
  wire :unused_dc_10_10
  wire :unused_dc_11_11

  instance :dbg_mux0, TriDebugMux16
  port :pc_mm_debug_mux1_ctrls_loc_q => [:dbg_mux0, :select_bits]
  port :dbg_mux0_dbg_group0 => [:dbg_mux0, :dbg_group0]
  port :dbg_mux0_dbg_group1 => [:dbg_mux0, :dbg_group1]
  port :dbg_mux0_dbg_group2 => [:dbg_mux0, :dbg_group2]
  port :dbg_mux0_dbg_group3 => [:dbg_mux0, :dbg_group3]
  port :dbg_mux0_dbg_group4 => [:dbg_mux0, :dbg_group4]
  port :dbg_mux0_dbg_group5 => [:dbg_mux0, :dbg_group5]
  port :dbg_mux0_dbg_group6 => [:dbg_mux0, :dbg_group6]
  port :dbg_mux0_dbg_group7 => [:dbg_mux0, :dbg_group7]
  port :dbg_mux0_dbg_group8 => [:dbg_mux0, :dbg_group8]
  port :dbg_mux0_dbg_group9 => [:dbg_mux0, :dbg_group9]
  port :dbg_mux0_dbg_group10 => [:dbg_mux0, :dbg_group10]
  port :dbg_mux0_dbg_group11 => [:dbg_mux0, :dbg_group11]
  port :dbg_mux0_dbg_group12 => [:dbg_mux0, :dbg_group12]
  port :dbg_mux0_dbg_group13 => [:dbg_mux0, :dbg_group13]
  port :dbg_mux0_dbg_group14 => [:dbg_mux0, :dbg_group14]
  port :dbg_mux0_dbg_group15 => [:dbg_mux0, :dbg_group15]
  port :debug_bus_in_q => [:dbg_mux0, :trace_data_in]
  port [:dbg_mux0, :trace_data_out] => :trace_data_out_d
  port :coretrace_ctrls_in_q => [:dbg_mux0, :coretrace_ctrls_in]
  port [:dbg_mux0, :coretrace_ctrls_out] => :coretrace_ctrls_out_d

  instance :trace_bus_enable_latch, TriRlmlatchP76
  port :vdd => [:trace_bus_enable_latch, :vd]
  port :gnd => [:trace_bus_enable_latch, :gd]
  port :clk => [:trace_bus_enable_latch, :clk]
  port :rst => [:trace_bus_enable_latch, :rst]
  port :tiup => [:trace_bus_enable_latch, :act]
  port :pc_func_slp_sl_force => [:trace_bus_enable_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:trace_bus_enable_latch, :thold_b]
  port :lcb_d_mode_dc => [:trace_bus_enable_latch, :d_mode]
  port :pc_sg_0 => [:trace_bus_enable_latch, :sg]
  port :lcb_delay_lclkr_dc => [:trace_bus_enable_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:trace_bus_enable_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:trace_bus_enable_latch, :mpw2_b]
  port :trace_bus_enable_latch_scin => [:trace_bus_enable_latch, :scin]
  port :pc_mm_trace_bus_enable => [:trace_bus_enable_latch, :din]
  port [:trace_bus_enable_latch, :scout] => :trace_bus_enable_latch_scout
  port [:trace_bus_enable_latch, :dout] => :pc_mm_trace_bus_enable_q

  instance :debug_mux1_ctrls_latch, TriRlmregP77
  port :vdd => [:debug_mux1_ctrls_latch, :vd]
  port :gnd => [:debug_mux1_ctrls_latch, :gd]
  port :clk => [:debug_mux1_ctrls_latch, :clk]
  port :rst => [:debug_mux1_ctrls_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:debug_mux1_ctrls_latch, :act]
  port :pc_func_slp_sl_force => [:debug_mux1_ctrls_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:debug_mux1_ctrls_latch, :thold_b]
  port :lcb_d_mode_dc => [:debug_mux1_ctrls_latch, :d_mode]
  port :pc_sg_0 => [:debug_mux1_ctrls_latch, :sg]
  port :lcb_delay_lclkr_dc => [:debug_mux1_ctrls_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:debug_mux1_ctrls_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:debug_mux1_ctrls_latch, :mpw2_b]
  port :debug_mux1_ctrls_latch_scin => [:debug_mux1_ctrls_latch, :scin]
  port :pc_mm_debug_mux1_ctrls => [:debug_mux1_ctrls_latch, :din]
  port [:debug_mux1_ctrls_latch, :scout] => :debug_mux1_ctrls_latch_scout
  port [:debug_mux1_ctrls_latch, :dout] => :pc_mm_debug_mux1_ctrls_q

  instance :debug_mux1_ctrls_loc_latch, TriRlmregP77
  port :vdd => [:debug_mux1_ctrls_loc_latch, :vd]
  port :gnd => [:debug_mux1_ctrls_loc_latch, :gd]
  port :clk => [:debug_mux1_ctrls_loc_latch, :clk]
  port :rst => [:debug_mux1_ctrls_loc_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:debug_mux1_ctrls_loc_latch, :act]
  port :pc_func_slp_sl_force => [:debug_mux1_ctrls_loc_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:debug_mux1_ctrls_loc_latch, :thold_b]
  port :lcb_d_mode_dc => [:debug_mux1_ctrls_loc_latch, :d_mode]
  port :pc_sg_0 => [:debug_mux1_ctrls_loc_latch, :sg]
  port :lcb_delay_lclkr_dc => [:debug_mux1_ctrls_loc_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:debug_mux1_ctrls_loc_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:debug_mux1_ctrls_loc_latch, :mpw2_b]
  port :debug_mux1_ctrls_loc_latch_scin => [:debug_mux1_ctrls_loc_latch, :scin]
  port :pc_mm_debug_mux1_ctrls_loc_d => [:debug_mux1_ctrls_loc_latch, :din]
  port [:debug_mux1_ctrls_loc_latch, :scout] => :debug_mux1_ctrls_loc_latch_scout
  port [:debug_mux1_ctrls_loc_latch, :dout] => :pc_mm_debug_mux1_ctrls_loc_q

  instance :trigger_data_latch, TriRlmregP32
  port :vdd => [:trigger_data_latch, :vd]
  port :gnd => [:trigger_data_latch, :gd]
  port :clk => [:trigger_data_latch, :clk]
  port :rst => [:trigger_data_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:trigger_data_latch, :act]
  port :pc_func_slp_sl_force => [:trigger_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:trigger_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:trigger_data_latch, :d_mode]
  port :pc_sg_0 => [:trigger_data_latch, :sg]
  port :lcb_delay_lclkr_dc => [:trigger_data_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:trigger_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:trigger_data_latch, :mpw2_b]
  port :trigger_data_latch_scin => [:trigger_data_latch, :scin]
  port :trigger_data_latch_din => [:trigger_data_latch, :din]
  port [:trigger_data_latch, :scout] => :trigger_data_latch_scout
  port [:trigger_data_latch, :dout] => :trigger_data_out_q

  instance :trace_data_out_latch, TriRlmregP26
  port :vdd => [:trace_data_out_latch, :vd]
  port :gnd => [:trace_data_out_latch, :gd]
  port :clk => [:trace_data_out_latch, :clk]
  port :rst => [:trace_data_out_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:trace_data_out_latch, :act]
  port :pc_func_slp_sl_force => [:trace_data_out_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:trace_data_out_latch, :thold_b]
  port :lcb_d_mode_dc => [:trace_data_out_latch, :d_mode]
  port :pc_sg_0 => [:trace_data_out_latch, :sg]
  port :lcb_delay_lclkr_dc => [:trace_data_out_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:trace_data_out_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:trace_data_out_latch, :mpw2_b]
  port :trace_data_out_latch_scin => [:trace_data_out_latch, :scin]
  port :trace_data_out_d => [:trace_data_out_latch, :din]
  port [:trace_data_out_latch, :scout] => :trace_data_out_latch_scout
  port [:trace_data_out_latch, :dout] => :trace_data_out_q

  instance :trace_data_out_int_latch, TriRlmregP16
  port :vdd => [:trace_data_out_int_latch, :vd]
  port :gnd => [:trace_data_out_int_latch, :gd]
  port :clk => [:trace_data_out_int_latch, :clk]
  port :rst => [:trace_data_out_int_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:trace_data_out_int_latch, :act]
  port :pc_func_slp_sl_force => [:trace_data_out_int_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:trace_data_out_int_latch, :thold_b]
  port :lcb_d_mode_dc => [:trace_data_out_int_latch, :d_mode]
  port :pc_sg_0 => [:trace_data_out_int_latch, :sg]
  port :lcb_delay_lclkr_dc => [:trace_data_out_int_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:trace_data_out_int_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:trace_data_out_int_latch, :mpw2_b]
  port :trace_data_out_int_latch_scin => [:trace_data_out_int_latch, :scin]
  port :trace_data_out_int_latch_din => [:trace_data_out_int_latch, :din]
  port [:trace_data_out_int_latch, :scout] => :trace_data_out_int_latch_scout
  port [:trace_data_out_int_latch, :dout] => :trace_data_out_int_q

  instance :coretrace_ctrls_out_latch, TriRlmregP14
  port :vdd => [:coretrace_ctrls_out_latch, :vd]
  port :gnd => [:coretrace_ctrls_out_latch, :gd]
  port :clk => [:coretrace_ctrls_out_latch, :clk]
  port :rst => [:coretrace_ctrls_out_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:coretrace_ctrls_out_latch, :act]
  port :pc_func_slp_sl_force => [:coretrace_ctrls_out_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:coretrace_ctrls_out_latch, :thold_b]
  port :lcb_d_mode_dc => [:coretrace_ctrls_out_latch, :d_mode]
  port :pc_sg_0 => [:coretrace_ctrls_out_latch, :sg]
  port :lcb_delay_lclkr_dc => [:coretrace_ctrls_out_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:coretrace_ctrls_out_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:coretrace_ctrls_out_latch, :mpw2_b]
  port :coretrace_ctrls_out_latch_scin => [:coretrace_ctrls_out_latch, :scin]
  port :coretrace_ctrls_out_d => [:coretrace_ctrls_out_latch, :din]
  port [:coretrace_ctrls_out_latch, :scout] => :coretrace_ctrls_out_latch_scout
  port [:coretrace_ctrls_out_latch, :dout] => :coretrace_ctrls_out_q

  instance :debug_latch, TriRegk78
  port :vdd => [:debug_latch, :vd]
  port :gnd => [:debug_latch, :gd]
  port :clk => [:debug_latch, :clk]
  port :rst => [:debug_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:debug_latch, :act]
  port :pc_func_slp_nsl_force => [:debug_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:debug_latch, :thold_b]
  port :lcb_d_mode_dc => [:debug_latch, :d_mode]
  port :pc_sg_0 => [:debug_latch, :sg]
  port :lcb_delay_lclkr_dc => [:debug_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:debug_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:debug_latch, :mpw2_b]
  port :unused_debug_latch_scan => [:debug_latch, :scin]
  port :debug_d => [:debug_latch, :din]
  port [:debug_latch, :scout] => :unused_debug_latch_scan
  port [:debug_latch, :dout] => :debug_q

  instance :trigger_latch, TriRegk79
  port :vdd => [:trigger_latch, :vd]
  port :gnd => [:trigger_latch, :gd]
  port :clk => [:trigger_latch, :clk]
  port :rst => [:trigger_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:trigger_latch, :act]
  port :pc_func_slp_nsl_force => [:trigger_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:trigger_latch, :thold_b]
  port :lcb_d_mode_dc => [:trigger_latch, :d_mode]
  port :pc_sg_0 => [:trigger_latch, :sg]
  port :lcb_delay_lclkr_dc => [:trigger_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:trigger_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:trigger_latch, :mpw2_b]
  port :unused_trigger_latch_scan => [:trigger_latch, :scin]
  port :trigger_d => [:trigger_latch, :din]
  port [:trigger_latch, :scout] => :unused_trigger_latch_scan
  port [:trigger_latch, :dout] => :trigger_q

  instance :debug_bus_in_latch, TriRegk80
  port :vdd => [:debug_bus_in_latch, :vd]
  port :gnd => [:debug_bus_in_latch, :gd]
  port :clk => [:debug_bus_in_latch, :clk]
  port :rst => [:debug_bus_in_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:debug_bus_in_latch, :act]
  port :pc_func_slp_nsl_force => [:debug_bus_in_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:debug_bus_in_latch, :thold_b]
  port :lcb_d_mode_dc => [:debug_bus_in_latch, :d_mode]
  port :pc_sg_0 => [:debug_bus_in_latch, :sg]
  port :lcb_delay_lclkr_dc => [:debug_bus_in_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:debug_bus_in_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:debug_bus_in_latch, :mpw2_b]
  port :unused_busin_latch_scan => [:debug_bus_in_latch, :scin]
  port :debug_bus_in => [:debug_bus_in_latch, :din]
  port [:debug_bus_in_latch, :scout] => :unused_busin_latch_scan
  port [:debug_bus_in_latch, :dout] => :debug_bus_in_q

  instance :trace_triggers_in_latch, TriRegk81
  port :vdd => [:trace_triggers_in_latch, :vd]
  port :gnd => [:trace_triggers_in_latch, :gd]
  port :clk => [:trace_triggers_in_latch, :clk]
  port :rst => [:trace_triggers_in_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:trace_triggers_in_latch, :act]
  port :pc_func_slp_nsl_force => [:trace_triggers_in_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:trace_triggers_in_latch, :thold_b]
  port :lcb_d_mode_dc => [:trace_triggers_in_latch, :d_mode]
  port :pc_sg_0 => [:trace_triggers_in_latch, :sg]
  port :lcb_delay_lclkr_dc => [:trace_triggers_in_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:trace_triggers_in_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:trace_triggers_in_latch, :mpw2_b]
  port :unused_trigin_latch_scan => [:trace_triggers_in_latch, :scin]
  port :trace_triggers_in_latch_din => [:trace_triggers_in_latch, :din]
  port [:trace_triggers_in_latch, :scout] => :unused_trigin_latch_scan
  port [:trace_triggers_in_latch, :dout] => :trace_triggers_in_q

  instance :coretrace_ctrls_in_latch, TriRegk72
  port :vdd => [:coretrace_ctrls_in_latch, :vd]
  port :gnd => [:coretrace_ctrls_in_latch, :gd]
  port :clk => [:coretrace_ctrls_in_latch, :clk]
  port :rst => [:coretrace_ctrls_in_latch, :rst]
  port :pc_mm_trace_bus_enable_q => [:coretrace_ctrls_in_latch, :act]
  port :pc_func_slp_nsl_force => [:coretrace_ctrls_in_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:coretrace_ctrls_in_latch, :thold_b]
  port :lcb_d_mode_dc => [:coretrace_ctrls_in_latch, :d_mode]
  port :pc_sg_0 => [:coretrace_ctrls_in_latch, :sg]
  port :lcb_delay_lclkr_dc => [:coretrace_ctrls_in_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:coretrace_ctrls_in_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:coretrace_ctrls_in_latch, :mpw2_b]
  port :unused_coretrace_ctrls_in_latch_scan => [:coretrace_ctrls_in_latch, :scin]
  port :coretrace_ctrls_in => [:coretrace_ctrls_in_latch, :din]
  port [:coretrace_ctrls_in_latch, :scout] => :unused_coretrace_ctrls_in_latch_scan
  port [:coretrace_ctrls_in_latch, :dout] => :coretrace_ctrls_in_q

  instance :perv_2to1_plat, TriPlat39
  port :vdd => [:perv_2to1_plat, :vd]
  port :gnd => [:perv_2to1_plat, :gd]
  port :clk => [:perv_2to1_plat, :clk]
  port :rst => [:perv_2to1_plat, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_plat, :flush]
  port :perv_2to1_plat_din => [:perv_2to1_plat, :din]
  port [:perv_2to1_plat, :q] => :perv_2to1_plat_q

  instance :perv_1to0_plat, TriPlat39
  port :vdd => [:perv_1to0_plat, :vd]
  port :gnd => [:perv_1to0_plat, :gd]
  port :clk => [:perv_1to0_plat, :clk]
  port :rst => [:perv_1to0_plat, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_plat, :flush]
  port :perv_1to0_plat_din => [:perv_1to0_plat, :din]
  port [:perv_1to0_plat, :q] => :perv_1to0_plat_q

  instance :perv_sl_lcbor, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_sl_lcbor, :clkoff_b]
  port :pc_func_slp_sl_thold_0 => [:perv_sl_lcbor, :thold]
  port :pc_sg_0 => [:perv_sl_lcbor, :sg]
  port :lcb_act_dis_dc => [:perv_sl_lcbor, :act_dis]
  port [:perv_sl_lcbor, :force_t] => :pc_func_slp_sl_force
  port [:perv_sl_lcbor, :thold_b] => :pc_func_slp_sl_thold_0_b

  instance :perv_nsl_lcbor, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_nsl_lcbor, :clkoff_b]
  port :pc_func_slp_nsl_thold_0 => [:perv_nsl_lcbor, :thold]
  port :pc_fce_0 => [:perv_nsl_lcbor, :sg]
  port :tidn => [:perv_nsl_lcbor, :act_dis]
  port [:perv_nsl_lcbor, :force_t] => :pc_func_slp_nsl_force
  port [:perv_nsl_lcbor, :thold_b] => :pc_func_slp_nsl_thold_0_b

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    pc_mm_debug_mux1_ctrls_loc_d <= pc_mm_debug_mux1_ctrls_q
    tlb_ctl_dbg_tag1_valid <= debug_q[359]
    tlb_ctl_dbg_tag1_thdid <= debug_q[358..357]
    tlb_ctl_dbg_tag1_type <= debug_q[356..354]
    tlb_ctl_dbg_tag1_wq <= debug_q[353..352]
    tlb_ctl_dbg_tag1_gs <= debug_q[351]
    tlb_ctl_dbg_tag1_pr <= debug_q[350]
    tlb_ctl_dbg_tag1_atsel <= debug_q[349]
    tlb_cmp_dbg_tag5_lru_dataout <= debug_q[11..0]
    tlb_cmp_dbg_tag5_iorderat_rel_val <= reduce_or((tlb_cmp_dbg_tag5_erat_rel_val[9..6] | tlb_cmp_dbg_tag5_erat_rel_val[4..1]))
    tlb_cmp_dbg_tag5_iorderat_rel_hit <= (tlb_cmp_dbg_tag5_erat_rel_val[5] | tlb_cmp_dbg_tag5_erat_rel_val[0])
    tlb_cmp_dbg_tag4_valid <= reduce_or(tlb_cmp_dbg_tag4[47..44])
    tlb_cmp_dbg_tag5_thdid <= debug_q[371..370]
    tlb_cmp_dbg_tag5_type <= debug_q[369..367]
    tlb_cmp_dbg_tag5_class <= debug_q[366..365]
    tlb_cmp_dbg_tag5_wayhit <= debug_q[364..360]
    dbg_group10 <= mux((mmucr2[3] == lit(1, width: 1)), dbg_group10b, dbg_group10a)
    dbg_group11 <= mux((mmucr2[3] == lit(1, width: 1)), dbg_group11b, dbg_group11a)
    dbg_group12 <= mux((mmucr2[2] == lit(1, width: 1)), dbg_group12b, dbg_group12a)
    dbg_group13 <= mux((mmucr2[2] == lit(1, width: 1)), dbg_group13b, dbg_group13a)
    dbg_group14 <= mux((mmucr2[1] == lit(1, width: 1)), dbg_group14b, dbg_group14a)
    dbg_group15 <= mux((mmucr2[1] == lit(1, width: 1)), dbg_group15b, dbg_group15a)
    trg_group3 <= mux((mmucr2[0] == lit(1, width: 1)), trg_group3b, trg_group3a)
    debug_bus_out <= trace_data_out_q
    coretrace_ctrls_out <= coretrace_ctrls_out_q
    _siv_1 = cat(
      debug_mux1_ctrls_latch_scout, debug_mux1_ctrls_loc_latch_scout, trigger_data_latch_scout,
      trace_data_out_latch_scout, trace_data_out_int_latch_scout, coretrace_ctrls_out_latch_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= trace_bus_enable_latch_scout
    _dbg_mux0_dbg_group0_2 = ((spr_dbg_match_64b.replicate(8) & spr_dbg_slowspr_data_out[63..56]) | ((~spr_dbg_match_64b).replicate(8) & dbg_group0a[31..24]))
    dbg_mux0_dbg_group0 <= cat(
      spr_dbg_slowspr_val_int, spr_dbg_slowspr_rw_int, spr_dbg_slowspr_etid_int,
      spr_dbg_slowspr_addr_int, spr_dbg_slowspr_done_out, spr_dbg_match_any_mmu,
      spr_dbg_match_any_mas, spr_dbg_match_pid, spr_dbg_match_lpidr, spr_dbg_match_mas2,
      spr_dbg_match_mas01_64b, spr_dbg_match_mas56_64b, spr_dbg_match_mas73_64b,
      spr_dbg_match_mas81_64b, _dbg_mux0_dbg_group0_2
    )
    dbg_mux0_dbg_group1 <= cat(
      inval_dbg_seq_q, inval_dbg_ex6_valid, inval_dbg_ex6_thdid, dbg_group1_79_78, htw_lsu_req_valid,
      mmucsr0_tlb0fi, tlbwe_back_inv_valid, inval_dbg_snoop_forme, dbg_group1_73_73, dbg_group1_72_72,
      inval_dbg_snoop_attr_q[34..19]
    )
    dbg_mux0_dbg_group2 <= cat(
      inval_dbg_seq_q, inval_dbg_snoop_forme, inval_dbg_snoop_local_reject,
      inval_dbg_an_ac_back_inv_q, inval_dbg_an_ac_back_inv_lpar_id_q,
      inval_dbg_an_ac_back_inv_addr_q[41..32]
    )
    dbg_mux0_dbg_group3 <= cat(
      inval_dbg_seq_q, inval_dbg_ex6_valid, inval_dbg_ex6_thdid, dbg_group3_79_78,
      inval_dbg_snoop_forme, dbg_group3_76_76, xu_mm_lmq_stq_empty, iu_mm_lmq_empty, htw_dbg_seq_q,
      htw_lsu_req_valid, htw_dbg_lsu_thdid, htw_lsu_ttype, xu_mm_lsu_token, dbg_group3_65_65,
      dbg_group3_64_64, mm_xu_lsu_ttype, mm_xu_lsu_wimge, mm_xu_lsu_ind
    )
    dbg_mux0_dbg_group4 <= cat(
      tlb_ctl_dbg_seq_q, tlb_ctl_dbg_tag0_thdid, tlb_ctl_dbg_tag0_type, tlb_ctl_dbg_any_tag_flush_sig,
      dbg_group4_75_72, mm_xu_eratmiss_done, tidn, tidn, tidn, mm_iu_barrier_done, tidn, tidn, tidn,
      mm_xu_ex3_flush_req, tidn, tidn, tidn, tlb_cmp_dbg_tag5_iorderat_rel_val,
      tlb_cmp_dbg_tag5_iorderat_rel_hit, htw_dbg_seq_q
    )
    dbg_mux0_dbg_group5 <= cat(
      tlb_req_dbg_ierat_iu5_valid_q, tlb_req_dbg_ierat_iu5_thdid, tlb_req_dbg_ierat_iu5_state_q,
      tlb_seq_ierat_req, tlb_req_dbg_ierat_inptr_q, tlb_req_dbg_ierat_outptr_q,
      tlb_req_dbg_ierat_req_valid_q, tlb_req_dbg_ierat_req_nonspec_q, tlb_req_dbg_ierat_req_thdid,
      tlb_req_dbg_ierat_req_dup_q
    )
    dbg_mux0_dbg_group6 <= cat(
      tlb_cmp_dbg_tag4_valid, tlb_cmp_dbg_tag4_thdid, tlb_cmp_dbg_tag4_type, dbg_group6_81_80,
      dbg_group6_79_78, dbg_group6_77_75, dbg_group6_74_74, dbg_group6_73_73, dbg_group6_72_72,
      dbg_group6_71_71, tlb_cmp_dbg_addr4, dbg_group6_63_60, dbg_group6_59_59,
      tlb_cmp_dbg_tag4[31..29]
    )
    dbg_mux0_dbg_group7 <= cat(
      tlb_cmp_dbg_tag4_valid, tlb_cmp_dbg_tag4_thdid, tlb_cmp_dbg_tag4_type, dbg_group7_81_80,
      dbg_group7_79_78, dbg_group7_77_75, tlb_cmp_dbg_addr4, dbg_group7_67_64, debug_q[347..340]
    )
    dbg_mux0_dbg_group8 <= cat(
      tlb_cmp_dbg_tag4_valid, tlb_cmp_dbg_tag4_thdid, tlb_cmp_dbg_tag4_type, dbg_group8_81_80,
      dbg_group8_79_79, dbg_group8_78_78, dbg_group8_77_77, dbg_group8_76_76, dbg_group8_75_75,
      dbg_group8_74_72, dbg_group8_71_68, tlb_cmp_dbg_tag4[69..58]
    )
    dbg_mux0_dbg_group9 <= cat(
      tlb_cmp_dbg_tag4_valid, tlb_cmp_dbg_tag4_thdid, tlb_cmp_dbg_tag4_type, dbg_group9_81_81,
      dbg_group9_80_80, dbg_group9_79_79, dbg_group9_78_78, dbg_group9_77_76, dbg_group9_75_75,
      dbg_group9_74_72, dbg_group9_71_70, dbg_group9_69_69, dbg_group9_68_68, dbg_group9_67_67,
      tlb_cmp_dbg_addr4, dbg_group9_59_56
    )
    dbg_mux0_dbg_group10 <= dbg_group10[87..56]
    dbg_mux0_dbg_group11 <= dbg_group11[87..56]
    dbg_mux0_dbg_group12 <= dbg_group12[87..56]
    dbg_mux0_dbg_group13 <= dbg_group13[87..56]
    dbg_mux0_dbg_group14 <= dbg_group14[87..56]
    dbg_mux0_dbg_group15 <= dbg_group15[87..56]
    trace_bus_enable_latch_scin <= debug_mux1_ctrls_latch_scout[10]
    debug_mux1_ctrls_latch_scin <= cat(debug_mux1_ctrls_latch_scout[9..0], debug_mux1_ctrls_loc_latch_scout[10])
    debug_mux1_ctrls_loc_latch_scin <= cat(debug_mux1_ctrls_loc_latch_scout[9..0], trigger_data_latch_scout[11])
    trigger_data_latch_scin <= cat(trigger_data_latch_scout[10..0], trace_data_out_latch_scout[31])
    trigger_data_latch_din <= lit(0, width: 12)
    trace_data_out_latch_scin <= cat(trace_data_out_latch_scout[30..0], trace_data_out_int_latch_scout[7])
    trace_data_out_int_latch_scin <= cat(trace_data_out_int_latch_scout[6..0], coretrace_ctrls_out_latch_scout[3])
    trace_data_out_int_latch_din <= trace_data_out_d[31..24]
    coretrace_ctrls_out_latch_scin <= cat(coretrace_ctrls_out_latch_scout[2..0], scan_in)
    trace_triggers_in_latch_din <= lit(0, width: 12)
    perv_2to1_plat_din <= cat(pc_func_slp_sl_thold_2, pc_func_slp_nsl_thold_2, pc_sg_2, pc_fce_2)
    pc_fce_1 <= perv_2to1_plat_q[0]
    pc_sg_1 <= perv_2to1_plat_q[1]
    pc_func_slp_nsl_thold_1 <= perv_2to1_plat_q[2]
    pc_func_slp_sl_thold_1 <= perv_2to1_plat_q[3]
    perv_1to0_plat_din <= cat(pc_func_slp_sl_thold_1, pc_func_slp_nsl_thold_1, pc_sg_1, pc_fce_1)
    pc_fce_0 <= perv_1to0_plat_q[0]
    pc_sg_0 <= perv_1to0_plat_q[1]
    pc_func_slp_nsl_thold_0 <= perv_1to0_plat_q[2]
    pc_func_slp_sl_thold_0 <= perv_1to0_plat_q[3]
    debug_d_95_12 <= tlb_cmp_dbg_tag4_way[83..0]
    debug_d_179_96 <= tlb_cmp_dbg_tag4_way[167..84]
    debug_d_366_365 <= tlb_cmp_dbg_tag4[53..52]
    debug_d <= cat(
      tlb_cmp_dbg_tag4_thdid, tlb_cmp_dbg_tag4_type, debug_d_366_365, tlb_cmp_dbg_tag4_wayhit,
      tlb_ctl_dbg_tag0_valid, tlb_ctl_dbg_tag0_thdid, tlb_ctl_dbg_tag0_type, tlb_ctl_dbg_tag0_wq,
      tlb_ctl_dbg_tag0_gs, tlb_ctl_dbg_tag0_pr, tlb_ctl_dbg_tag0_atsel, lit(0, width: 1),
      tlb_cmp_dbg_addr_enable, tlb_cmp_dbg_pgsize_enable, tlb_cmp_dbg_class_enable,
      tlb_cmp_dbg_extclass_enable, tlb_cmp_dbg_state_enable, tlb_cmp_dbg_thdid_enable,
      tlb_cmp_dbg_pid_enable, tlb_cmp_dbg_lpid_enable, tlb_cmp_dbg_ind_enable,
      tlb_cmp_dbg_iprot_enable, tlb_cmp_dbg_way0_entry_v, tlb_cmp_dbg_way0_addr_match,
      tlb_cmp_dbg_way0_pgsize_match, tlb_cmp_dbg_way0_class_match, tlb_cmp_dbg_way0_extclass_match,
      tlb_cmp_dbg_way0_state_match, tlb_cmp_dbg_way0_thdid_match, tlb_cmp_dbg_way0_pid_match,
      tlb_cmp_dbg_way0_lpid_match, tlb_cmp_dbg_way0_ind_match, tlb_cmp_dbg_way0_iprot_match,
      tlb_cmp_dbg_way1_entry_v, tlb_cmp_dbg_way1_addr_match, tlb_cmp_dbg_way1_pgsize_match,
      tlb_cmp_dbg_way1_class_match, tlb_cmp_dbg_way1_extclass_match, tlb_cmp_dbg_way1_state_match,
      tlb_cmp_dbg_way1_thdid_match, tlb_cmp_dbg_way1_pid_match, tlb_cmp_dbg_way1_lpid_match,
      tlb_cmp_dbg_way1_ind_match, tlb_cmp_dbg_way1_iprot_match, tlb_cmp_dbg_way2_entry_v,
      tlb_cmp_dbg_way2_addr_match, tlb_cmp_dbg_way2_pgsize_match, tlb_cmp_dbg_way2_class_match,
      tlb_cmp_dbg_way2_extclass_match, tlb_cmp_dbg_way2_state_match, tlb_cmp_dbg_way2_thdid_match,
      tlb_cmp_dbg_way2_pid_match, tlb_cmp_dbg_way2_lpid_match, tlb_cmp_dbg_way2_ind_match,
      tlb_cmp_dbg_way2_iprot_match, tlb_cmp_dbg_way3_entry_v, tlb_cmp_dbg_way3_addr_match,
      tlb_cmp_dbg_way3_pgsize_match, tlb_cmp_dbg_way3_class_match, tlb_cmp_dbg_way3_extclass_match,
      tlb_cmp_dbg_way3_state_match, tlb_cmp_dbg_way3_thdid_match, tlb_cmp_dbg_way3_pid_match,
      tlb_cmp_dbg_way3_lpid_match, tlb_cmp_dbg_way3_ind_match, tlb_cmp_dbg_way3_iprot_match,
      tlb_ctl_dbg_resv0_tag0_lpid_match, tlb_ctl_dbg_resv0_tag0_pid_match,
      tlb_ctl_dbg_resv0_tag0_as_snoop_match, tlb_ctl_dbg_resv0_tag0_gs_snoop_match,
      tlb_ctl_dbg_resv0_tag0_as_tlbwe_match, tlb_ctl_dbg_resv0_tag0_gs_tlbwe_match,
      tlb_ctl_dbg_resv0_tag0_ind_match, tlb_ctl_dbg_resv0_tag0_epn_loc_match,
      tlb_ctl_dbg_resv0_tag0_epn_glob_match, tlb_ctl_dbg_resv0_tag0_class_match,
      tlb_ctl_dbg_resv1_tag0_lpid_match, tlb_ctl_dbg_resv1_tag0_pid_match,
      tlb_ctl_dbg_resv1_tag0_as_snoop_match, tlb_ctl_dbg_resv1_tag0_gs_snoop_match,
      tlb_ctl_dbg_resv1_tag0_as_tlbwe_match, tlb_ctl_dbg_resv1_tag0_gs_tlbwe_match,
      tlb_ctl_dbg_resv1_tag0_ind_match, tlb_ctl_dbg_resv1_tag0_epn_loc_match,
      tlb_ctl_dbg_resv1_tag0_epn_glob_match, tlb_ctl_dbg_resv1_tag0_class_match,
      tlb_ctl_dbg_resv2_tag0_lpid_match, tlb_ctl_dbg_resv2_tag0_pid_match,
      tlb_ctl_dbg_resv2_tag0_as_snoop_match, tlb_ctl_dbg_resv2_tag0_gs_snoop_match,
      tlb_ctl_dbg_resv2_tag0_as_tlbwe_match, tlb_ctl_dbg_resv2_tag0_gs_tlbwe_match,
      tlb_ctl_dbg_resv2_tag0_ind_match, tlb_ctl_dbg_resv2_tag0_epn_loc_match,
      tlb_ctl_dbg_resv2_tag0_epn_glob_match, tlb_ctl_dbg_resv2_tag0_class_match,
      tlb_ctl_dbg_resv3_tag0_lpid_match, tlb_ctl_dbg_resv3_tag0_pid_match,
      tlb_ctl_dbg_resv3_tag0_as_snoop_match, tlb_ctl_dbg_resv3_tag0_gs_snoop_match,
      tlb_ctl_dbg_resv3_tag0_as_tlbwe_match, tlb_ctl_dbg_resv3_tag0_gs_tlbwe_match,
      tlb_ctl_dbg_resv3_tag0_ind_match, tlb_ctl_dbg_resv3_tag0_epn_loc_match,
      tlb_ctl_dbg_resv3_tag0_epn_glob_match, tlb_ctl_dbg_resv3_tag0_class_match,
      lrat_dbg_entry0_addr_match, lrat_dbg_entry0_lpid_match, lrat_dbg_entry0_entry_v,
      lrat_dbg_entry0_entry_x, lrat_dbg_entry0_size, lrat_dbg_entry1_addr_match,
      lrat_dbg_entry1_lpid_match, lrat_dbg_entry1_entry_v, lrat_dbg_entry1_entry_x,
      lrat_dbg_entry1_size, lrat_dbg_entry2_addr_match, lrat_dbg_entry2_lpid_match,
      lrat_dbg_entry2_entry_v, lrat_dbg_entry2_entry_x, lrat_dbg_entry2_size,
      lrat_dbg_entry3_addr_match, lrat_dbg_entry3_lpid_match, lrat_dbg_entry3_entry_v,
      lrat_dbg_entry3_entry_x, lrat_dbg_entry3_size, lrat_dbg_entry4_addr_match,
      lrat_dbg_entry4_lpid_match, lrat_dbg_entry4_entry_v, lrat_dbg_entry4_entry_x,
      lrat_dbg_entry4_size, lrat_dbg_entry5_addr_match, lrat_dbg_entry5_lpid_match,
      lrat_dbg_entry5_entry_v, lrat_dbg_entry5_entry_x, lrat_dbg_entry5_size,
      lrat_dbg_entry6_addr_match, lrat_dbg_entry6_lpid_match, lrat_dbg_entry6_entry_v,
      lrat_dbg_entry6_entry_x, lrat_dbg_entry6_size, lrat_dbg_entry7_addr_match,
      lrat_dbg_entry7_lpid_match, lrat_dbg_entry7_entry_v, lrat_dbg_entry7_entry_x,
      lrat_dbg_entry7_size, debug_d_179_96, debug_d_95_12, tlb_cmp_dbg_tag4_lru_dataout_q
    )
    tlb_cmp_dbg_tag5_way_83_0 <= debug_q[95..12]
    tlb_cmp_dbg_tag5_way_167_84 <= debug_q[179..96]
    tlb_cmp_dbg_tag5_way <= cat(tlb_cmp_dbg_tag5_way_167_84, tlb_cmp_dbg_tag5_way_83_0)
    trigger_d <= lit(0, width: 48)
    dbg_group0_31_0 <= spr_dbg_slowspr_data_out[31..0]
    dbg_group0_63_32 <= ((spr_dbg_match_64b.replicate(32) & spr_dbg_slowspr_data_out[63..32]) | ((~spr_dbg_match_64b).replicate(32) & dbg_group0a))
    dbg_group0 <= cat(
      spr_dbg_slowspr_val_int, spr_dbg_slowspr_rw_int, spr_dbg_slowspr_etid_int,
      spr_dbg_slowspr_addr_int, spr_dbg_slowspr_done_out, spr_dbg_match_any_mmu,
      spr_dbg_match_any_mas, spr_dbg_match_pid, spr_dbg_match_lpidr, spr_dbg_match_mas2,
      spr_dbg_match_mas01_64b, spr_dbg_match_mas56_64b, spr_dbg_match_mas73_64b,
      spr_dbg_match_mas81_64b, dbg_group0_63_32, dbg_group0_31_0
    )
    dbg_group0a_0_0 <= (lrat_mas_thdid[2] | lrat_mas_thdid[0])
    dbg_group0a_1_1 <= (lrat_mas_thdid[1] | lrat_mas_thdid[0])
    dbg_group0a_3_3 <= (tlb_mas_thdid[2] | tlb_mas_thdid[0])
    dbg_group0a_4_4 <= (tlb_mas_thdid[1] | tlb_mas_thdid[0])
    dbg_group0a <= cat(
      spr_dbg_match_mmucr0, spr_dbg_match_mmucr1, spr_dbg_match_mmucr2, spr_dbg_match_mmucr3,
      spr_dbg_match_mmucsr0, spr_dbg_match_mmucfg, spr_dbg_match_tlb0cfg, spr_dbg_match_tlb0ps,
      spr_dbg_match_lratcfg, spr_dbg_match_lratps, spr_dbg_match_eptcfg, spr_dbg_match_lper,
      spr_dbg_match_lperu, spr_dbg_match_mas0, spr_dbg_match_mas1, spr_dbg_match_mas2u,
      spr_dbg_match_mas3, spr_dbg_match_mas4, spr_dbg_match_mas5, spr_dbg_match_mas6,
      spr_dbg_match_mas7, spr_dbg_match_mas8, tlb_mas_tlbre, tlb_mas_tlbsx_hit, tlb_mas_tlbsx_miss,
      tlb_mas_dtlb_error, tlb_mas_itlb_error, dbg_group0a_4_4, dbg_group0a_3_3, lrat_mas_tlbre,
      dbg_group0a_1_1, dbg_group0a_0_0
    )
    dbg_group1_72_72 <= inval_dbg_an_ac_back_inv_q[1]
    dbg_group1_73_73 <= inval_dbg_an_ac_back_inv_q[4]
    dbg_group1_79_78 <= inval_dbg_ex6_ttype[1..0]
    dbg_group1 <= cat(
      inval_dbg_seq_q, inval_dbg_ex6_valid, inval_dbg_ex6_thdid, dbg_group1_79_78, htw_lsu_req_valid,
      mmucsr0_tlb0fi, tlbwe_back_inv_valid, inval_dbg_snoop_forme, dbg_group1_73_73, dbg_group1_72_72,
      inval_dbg_snoop_attr_q, inval_dbg_snoop_attr_tlb_spec_q, inval_dbg_snoop_vpn_q
    )
    dbg_group2_20_0 <= cat(inval_dbg_snoop_attr_q[34..15], inval_dbg_snoop_attr_q[0])
    dbg_group2 <= cat(
      inval_dbg_seq_q, inval_dbg_snoop_forme, inval_dbg_snoop_local_reject,
      inval_dbg_an_ac_back_inv_q, inval_dbg_an_ac_back_inv_lpar_id_q, inval_dbg_an_ac_back_inv_addr_q,
      inval_dbg_snoop_valid_q, dbg_group2_20_0
    )
    dbg_group3_64_64 <= reduce_or(mm_xu_lsu_req)
    dbg_group3_65_65 <= inval_dbg_lsu_tokens_q[0]
    dbg_group3_76_76 <= inval_dbg_an_ac_back_inv_q[1]
    dbg_group3_79_78 <= inval_dbg_ex6_ttype[1..0]
    dbg_group3 <= cat(
      inval_dbg_seq_q, inval_dbg_ex6_valid, inval_dbg_ex6_thdid, dbg_group3_79_78,
      inval_dbg_snoop_forme, dbg_group3_76_76, xu_mm_lmq_stq_empty, iu_mm_lmq_empty, htw_dbg_seq_q,
      htw_lsu_req_valid, htw_dbg_lsu_thdid, htw_lsu_ttype, xu_mm_lsu_token, dbg_group3_65_65,
      dbg_group3_64_64, mm_xu_lsu_ttype, mm_xu_lsu_wimge, mm_xu_lsu_ind, mm_xu_lsu_gs, mm_xu_lsu_lbit,
      mm_xu_lsu_u, mm_xu_lsu_lpid, mm_xu_lsu_addr
    )
    dbg_group4_6_6 <= reduce_or(mm_xu_illeg_instr)
    dbg_group4_9_9 <= reduce_or(mm_xu_lsu_req)
    dbg_group4_75_72 <= tlb_cmp_dbg_tag4_wayhit[4..1]
    dbg_group4 <= cat(
      tlb_ctl_dbg_seq_q, tlb_ctl_dbg_tag0_thdid, tlb_ctl_dbg_tag0_type, tlb_ctl_dbg_any_tag_flush_sig,
      dbg_group4_75_72, mm_xu_eratmiss_done, tidn, tidn, tidn, mm_iu_barrier_done, tidn, tidn, tidn,
      mm_xu_ex3_flush_req, tidn, tidn, tidn, tlb_cmp_dbg_tag5_iorderat_rel_val,
      tlb_cmp_dbg_tag5_iorderat_rel_hit, htw_dbg_seq_q, htw_dbg_pte0_seq_q, htw_dbg_pte1_seq_q,
      inval_dbg_seq_q, mmucsr0_tlb0fi, inval_dbg_ex6_valid, inval_dbg_ex6_thdid, inval_dbg_ex6_ttype,
      inval_dbg_snoop_forme, inval_dbg_an_ac_back_inv_q, xu_mm_lmq_stq_empty, iu_mm_lmq_empty,
      mm_xu_hold_req, tidn, tidn, tidn, xu_mm_hold_ack, tidn, tidn, tidn, mm_xu_hold_done, tidn, tidn,
      tidn, inval_dbg_snoop_valid_q, inval_dbg_snoop_ack_q, dbg_group4_9_9, mm_xu_lsu_ttype,
      dbg_group4_6_6, tlb_cmp_dbg_tag5_except_type_q, tlb_cmp_dbg_tag5_except_thdid_q
    )
    dbg_group5 <= cat(
      tlb_req_dbg_ierat_iu5_valid_q, tlb_req_dbg_ierat_iu5_thdid, tlb_req_dbg_ierat_iu5_state_q,
      tlb_seq_ierat_req, tlb_req_dbg_ierat_inptr_q, tlb_req_dbg_ierat_outptr_q,
      tlb_req_dbg_ierat_req_valid_q, tlb_req_dbg_ierat_req_nonspec_q, tlb_req_dbg_ierat_req_thdid,
      tlb_req_dbg_ierat_req_dup_q, tlb_req_dbg_derat_ex6_valid_q, tlb_req_dbg_derat_ex6_thdid,
      tlb_req_dbg_derat_ex6_state_q, tlb_seq_derat_req, tlb_req_dbg_derat_inptr_q,
      tlb_req_dbg_derat_outptr_q, tlb_req_dbg_derat_req_valid_q, tlb_req_dbg_derat_req_thdid,
      tlb_req_dbg_derat_req_ttype_q, tlb_req_dbg_derat_req_dup_q, tlb_cmp_dbg_erat_dup_q
    )
    tlb_cmp_dbg_tag4_thdid_0_0 <= (tlb_cmp_dbg_tag4[46] | tlb_cmp_dbg_tag4[44])
    tlb_cmp_dbg_tag4_thdid_1_1 <= (tlb_cmp_dbg_tag4[45] | tlb_cmp_dbg_tag4[44])
    tlb_cmp_dbg_tag4_thdid <= cat(tlb_cmp_dbg_tag4_thdid_1_1, tlb_cmp_dbg_tag4_thdid_0_0)
    tlb_cmp_dbg_tag4_type_0_0 <= (((tlb_cmp_dbg_tag4[38] | tlb_cmp_dbg_tag4[36]) | tlb_cmp_dbg_tag4[34]) | tlb_cmp_dbg_tag4[32])
    tlb_cmp_dbg_tag4_type_1_1 <= (((tlb_cmp_dbg_tag4[37] | tlb_cmp_dbg_tag4[36]) | tlb_cmp_dbg_tag4[33]) | tlb_cmp_dbg_tag4[32])
    tlb_cmp_dbg_tag4_type_2_2 <= (((tlb_cmp_dbg_tag4[35] | tlb_cmp_dbg_tag4[34]) | tlb_cmp_dbg_tag4[33]) | tlb_cmp_dbg_tag4[32])
    tlb_cmp_dbg_tag4_type <= cat(tlb_cmp_dbg_tag4_type_2_2, tlb_cmp_dbg_tag4_type_1_1, tlb_cmp_dbg_tag4_type_0_0)
    dbg_group6_35_0 <= tlb_cmp_dbg_tag4[105..70]
    dbg_group6_49_36 <= tlb_cmp_dbg_tag4[69..56]
    dbg_group6_50_50 <= tlb_cmp_dbg_tag4[49]
    dbg_group6_58_51 <= tlb_cmp_dbg_tag4[31..24]
    dbg_group6_59_59 <= tlb_cmp_dbg_tag4[50]
    dbg_group6_63_60 <= tlb_cmp_dbg_tag4_wayhit[4..1]
    dbg_group6_71_71 <= tlb_cmp_dbg_tag4[12]
    dbg_group6_72_72 <= tlb_cmp_dbg_tag4[23]
    dbg_group6_73_73 <= tlb_cmp_dbg_tag4[51]
    dbg_group6_74_74 <= tlb_cmp_dbg_tag4[48]
    dbg_group6_77_75 <= tlb_cmp_dbg_tag4[21..19]
    dbg_group6_79_78 <= tlb_cmp_dbg_tag4[55..54]
    dbg_group6_81_80 <= tlb_cmp_dbg_tag4[53..52]
    dbg_group6 <= cat(
      tlb_cmp_dbg_tag4_valid, tlb_cmp_dbg_tag4_thdid, tlb_cmp_dbg_tag4_type, dbg_group6_81_80,
      dbg_group6_79_78, dbg_group6_77_75, dbg_group6_74_74, dbg_group6_73_73, dbg_group6_72_72,
      dbg_group6_71_71, tlb_cmp_dbg_addr4, dbg_group6_63_60, dbg_group6_59_59, dbg_group6_58_51,
      dbg_group6_50_50, dbg_group6_49_36, dbg_group6_35_0
    )
    dbg_group7_63_0 <= debug_q[347..284]
    dbg_group7_67_64 <= tlb_cmp_dbg_tag4_wayhit[4..1]
    dbg_group7_77_75 <= tlb_cmp_dbg_tag4[21..19]
    dbg_group7_79_78 <= tlb_cmp_dbg_tag4[53..52]
    dbg_group7_81_80 <= tlb_cmp_dbg_tag4[55..54]
    dbg_group7 <= cat(
      tlb_cmp_dbg_tag4_valid, tlb_cmp_dbg_tag4_thdid, tlb_cmp_dbg_tag4_type, dbg_group7_81_80,
      dbg_group7_79_78, dbg_group7_77_75, tlb_cmp_dbg_addr4, dbg_group7_67_64, dbg_group7_63_0
    )
    dbg_group8_0_0 <= reduce_or((mm_xu_cr0_eq & mm_xu_cr0_eq_valid))
    dbg_group8_1_1 <= reduce_or(mm_xu_cr0_eq_valid)
    dbg_group8_21_18 <= tlb_cmp_dbg_tag4_wayhit[4..1]
    dbg_group8_53_29 <= tlb_cmp_dbg_tag4[94..70]
    dbg_group8_67_54 <= tlb_cmp_dbg_tag4[69..56]
    dbg_group8_71_68 <= tlb_cmp_dbg_tag4[43..40]
    dbg_group8_74_72 <= tlb_cmp_dbg_tag4[21..19]
    dbg_group8_75_75 <= tlb_cmp_dbg_tag4[22]
    dbg_group8_76_76 <= tlb_cmp_dbg_tag4[12]
    dbg_group8_77_77 <= tlb_cmp_dbg_tag4[51]
    dbg_group8_78_78 <= tlb_cmp_dbg_tag4[50]
    dbg_group8_79_79 <= tlb_cmp_dbg_tag4[48]
    dbg_group8_81_80 <= tlb_cmp_dbg_tag4[53..52]
    dbg_group8 <= cat(
      tlb_cmp_dbg_tag4_valid, tlb_cmp_dbg_tag4_thdid, tlb_cmp_dbg_tag4_type, dbg_group8_81_80,
      dbg_group8_79_79, dbg_group8_78_78, dbg_group8_77_77, dbg_group8_76_76, dbg_group8_75_75,
      dbg_group8_74_72, dbg_group8_71_68, dbg_group8_67_54, dbg_group8_53_29, tlb_cmp_dbg_addr4,
      dbg_group8_21_18, tlb_mas_dtlb_error, tlb_mas_itlb_error, tlb_mas_tlbsx_hit, tlb_mas_tlbsx_miss,
      tlb_mas_tlbre, lrat_mas_tlbre, lrat_mas_tlbsx_hit, lrat_mas_tlbsx_miss, lrat_tag4_hit_entry,
      tlb_cmp_dbg_tag4_parerr, dbg_group8_1_1, dbg_group8_0_0
    )
    dbg_group9_1_1 <= tlbwe_back_inv_attr[0]
    dbg_group9_2_2 <= tlbwe_back_inv_attr[1]
    dbg_group9_10_10 <= reduce_or(mm_xu_illeg_instr)
    dbg_group9_36_36 <= reduce_or(mm_iu_barrier_done)
    dbg_group9_59_56 <= tlb_cmp_dbg_tag4_wayhit[4..1]
    dbg_group9_67_67 <= tlb_cmp_dbg_tag4[23]
    dbg_group9_68_68 <= tlb_cmp_dbg_tag4[13]
    dbg_group9_69_69 <= tlb_cmp_dbg_tag4[14]
    dbg_group9_71_70 <= tlb_cmp_dbg_tag4[55..54]
    dbg_group9_74_72 <= tlb_cmp_dbg_tag4[21..19]
    dbg_group9_75_75 <= tlb_cmp_dbg_tag4[22]
    dbg_group9_77_76 <= tlb_cmp_dbg_tag4[17..16]
    dbg_group9_78_78 <= tlb_cmp_dbg_tag4[18]
    dbg_group9_79_79 <= tlb_cmp_dbg_tag4[48]
    dbg_group9_80_80 <= tlb_cmp_dbg_tag4[51]
    dbg_group9_81_81 <= tlb_cmp_dbg_tag4[50]
    dbg_group9 <= cat(
      tlb_cmp_dbg_tag4_valid, tlb_cmp_dbg_tag4_thdid, tlb_cmp_dbg_tag4_type, dbg_group9_81_81,
      dbg_group9_80_80, dbg_group9_79_79, dbg_group9_78_78, dbg_group9_77_76, dbg_group9_75_75,
      dbg_group9_74_72, dbg_group9_71_70, dbg_group9_69_69, dbg_group9_68_68, dbg_group9_67_67,
      tlb_cmp_dbg_addr4, dbg_group9_59_56, tlb_cmp_dbg_tag4_lru_dataout_q, lrat_tag4_hit_status,
      lrat_tag4_hit_entry, dbg_group9_36_36, tlb_ctl_dbg_resv_valid, tlb_ctl_dbg_resv_match_vec_q,
      tlb_ctl_dbg_tag5_tlb_write_q, tlb_cmp_dbg_tag5_lru_datain_q, tlb_cmp_dbg_tag5_lru_write,
      dbg_group9_10_10, tlb_cmp_dbg_tag5_except_type_q, tlb_cmp_dbg_tag5_except_thdid_q,
      tlbwe_back_inv_valid, dbg_group9_2_2, dbg_group9_1_1, lit(0, width: 1)
    )
    dbg_group10a_65_0 <= tlb_cmp_dbg_tag5_erat_rel_data[131..66]
    dbg_group10a_79_76 <= tlb_cmp_dbg_tag5_wayhit[4..1]
    dbg_group10a <= cat(
      tlb_cmp_dbg_tag5_iorderat_rel_val, tlb_cmp_dbg_tag5_thdid, tlb_cmp_dbg_tag5_type,
      tlb_cmp_dbg_tag5_class, dbg_group10a_79_76, tlb_cmp_dbg_tag5_erat_rel_val, dbg_group10a_65_0
    )
    dbg_group10b_0_0 <= (tlb_ctl_dbg_tag5_tlb_write_q[2] | tlb_ctl_dbg_tag5_tlb_write_q[0])
    dbg_group10b_1_1 <= (tlb_ctl_dbg_tag5_tlb_write_q[1] | tlb_ctl_dbg_tag5_tlb_write_q[0])
    dbg_group10b_2_2 <= ((tlb_cmp_dbg_tag5_type == lit(7, width: 3)) & reduce_or(tlb_ctl_dbg_tag5_tlb_write_q))
    dbg_group10b_3_3 <= ((tlb_cmp_dbg_tag5_type == lit(6, width: 3)) & reduce_or(tlb_ctl_dbg_tag5_tlb_write_q))
    dbg_group10b_87_4 <= tlb_cmp_dbg_tag5_tlb_datain_q[167..84]
    dbg_group10b <= cat(dbg_group10b_87_4, dbg_group10b_3_3, dbg_group10b_2_2, dbg_group10b_1_1, dbg_group10b_0_0)
    dbg_group11a_65_0 <= tlb_cmp_dbg_tag5_erat_rel_data[65..0]
    dbg_group11a_79_76 <= tlb_cmp_dbg_tag5_wayhit[4..1]
    dbg_group11a <= cat(
      tlb_cmp_dbg_tag5_iorderat_rel_val, tlb_cmp_dbg_tag5_thdid, tlb_cmp_dbg_tag5_type,
      tlb_cmp_dbg_tag5_class, dbg_group11a_79_76, tlb_cmp_dbg_tag5_erat_rel_val, dbg_group11a_65_0
    )
    dbg_group11b_0_0 <= (tlb_ctl_dbg_tag5_tlb_write_q[2] | tlb_ctl_dbg_tag5_tlb_write_q[0])
    dbg_group11b_1_1 <= (tlb_ctl_dbg_tag5_tlb_write_q[1] | tlb_ctl_dbg_tag5_tlb_write_q[0])
    dbg_group11b_2_2 <= ((tlb_cmp_dbg_tag5_type == lit(7, width: 3)) & reduce_or(tlb_ctl_dbg_tag5_tlb_write_q))
    dbg_group11b_3_3 <= ((tlb_cmp_dbg_tag5_type == lit(6, width: 3)) & reduce_or(tlb_ctl_dbg_tag5_tlb_write_q))
    dbg_group11b_87_4 <= tlb_cmp_dbg_tag5_tlb_datain_q[83..0]
    dbg_group11b <= cat(dbg_group11b_87_4, dbg_group11b_3_3, dbg_group11b_2_2, dbg_group11b_1_1, dbg_group11b_0_0)
    dbg_group12a_67_28 <= debug_q[283..244]
    dbg_group12a <= cat(
      tlb_ctl_dbg_tag1_valid, tlb_ctl_dbg_tag1_thdid, tlb_ctl_dbg_tag1_type, tlb_ctl_dbg_tag1_wq,
      tlb_ctl_dbg_resv_valid, tlb_ctl_dbg_set_resv, tlb_ctl_dbg_resv_match_vec_q, dbg_group12a_67_28,
      tlb_ctl_dbg_clr_resv_q, tlb_ctl_dbg_clr_resv_terms, htw_dbg_req_valid_q, htw_dbg_resv_valid_vec,
      htw_dbg_tag4_clr_resv_q, htw_dbg_tag4_clr_resv_terms, lit(0, width: 4)
    )
    dbg_group12b_0_0 <= (((~tlb_cmp_dbg_tag5_lru_dataout[7]) & tlb_cmp_dbg_tag5_lru_dataout[6]) | (tlb_cmp_dbg_tag5_lru_dataout[7] & tlb_cmp_dbg_tag5_lru_dataout[5]))
    dbg_group12b_1_1 <= tlb_cmp_dbg_tag5_lru_dataout[7]
    _dbg_group12b_2_2_3 = ((tlb_cmp_dbg_tag5_lru_dataout[3] & tlb_cmp_dbg_tag5_wayhit[4]) | (tlb_cmp_dbg_tag5_lru_dataout[2] & tlb_cmp_dbg_tag5_wayhit[3]))
    dbg_group12b_2_2 <= ((_dbg_group12b_2_2_3 | (tlb_cmp_dbg_tag5_lru_dataout[1] & tlb_cmp_dbg_tag5_wayhit[2])) | (tlb_cmp_dbg_tag5_lru_dataout[0] & tlb_cmp_dbg_tag5_wayhit[1]))
    _dbg_group12b_3_3_4 = ((tlb_cmp_dbg_tag5_lru_dataout[11] & tlb_cmp_dbg_tag5_wayhit[4]) | (tlb_cmp_dbg_tag5_lru_dataout[10] & tlb_cmp_dbg_tag5_wayhit[3]))
    dbg_group12b_3_3 <= ((_dbg_group12b_3_3_4 | (tlb_cmp_dbg_tag5_lru_dataout[9] & tlb_cmp_dbg_tag5_wayhit[2])) | (tlb_cmp_dbg_tag5_lru_dataout[8] & tlb_cmp_dbg_tag5_wayhit[1]))
    dbg_group12b_87_4 <= tlb_cmp_dbg_tag5_way_167_84
    dbg_group12b <= cat(dbg_group12b_87_4, dbg_group12b_3_3, dbg_group12b_2_2, dbg_group12b_1_1, dbg_group12b_0_0)
    dbg_group13a_71_8 <= debug_q[243..180]
    dbg_group13a_83_82 <= cat(
      (tlb_ctl_dbg_tag1_type[2] & tlb_ctl_dbg_tag1_type[1]),
      (tlb_ctl_dbg_tag1_type[2] & tlb_ctl_dbg_tag1_type[0])
    )
    dbg_group13a <= cat(
      lrat_dbg_tag1_addr_enable, tlb_ctl_dbg_tag1_valid, tlb_ctl_dbg_tag1_thdid, dbg_group13a_83_82,
      tlb_ctl_dbg_tag1_gs, tlb_ctl_dbg_tag1_pr, tlb_ctl_dbg_tag1_atsel, lrat_tag3_hit_entry,
      lrat_tag3_hit_status, dbg_group13a_71_8, lrat_dbg_tag2_matchline_q
    )
    dbg_group13b_0_0 <= (((~tlb_cmp_dbg_tag5_lru_dataout[7]) & tlb_cmp_dbg_tag5_lru_dataout[6]) | (tlb_cmp_dbg_tag5_lru_dataout[7] & tlb_cmp_dbg_tag5_lru_dataout[5]))
    dbg_group13b_1_1 <= tlb_cmp_dbg_tag5_lru_dataout[7]
    dbg_group13b_2_2 <= ((_dbg_group12b_2_2_3 | (tlb_cmp_dbg_tag5_lru_dataout[1] & tlb_cmp_dbg_tag5_wayhit[2])) | (tlb_cmp_dbg_tag5_lru_dataout[0] & tlb_cmp_dbg_tag5_wayhit[1]))
    dbg_group13b_3_3 <= ((_dbg_group12b_3_3_4 | (tlb_cmp_dbg_tag5_lru_dataout[9] & tlb_cmp_dbg_tag5_wayhit[2])) | (tlb_cmp_dbg_tag5_lru_dataout[8] & tlb_cmp_dbg_tag5_wayhit[1]))
    dbg_group13b_87_4 <= tlb_cmp_dbg_tag5_way_83_0
    dbg_group13b <= cat(dbg_group13b_87_4, dbg_group13b_3_3, dbg_group13b_2_2, dbg_group13b_1_1, dbg_group13b_0_0)
    dbg_group14a_80_80 <= htw_lsu_ttype[0]
    dbg_group14a <= cat(
      htw_dbg_seq_q, htw_dbg_inptr_q, htw_dbg_ptereload_ptr_q, htw_dbg_lsuptr_q, dbg_group14a_80_80,
      htw_dbg_lsu_thdid, htw_lsu_addr, htw_dbg_pte0_seq_q, htw_dbg_pte0_score_ptr_q,
      htw_dbg_pte0_score_cl_offset_q, htw_dbg_pte0_score_error_q, htw_dbg_pte0_score_qwbeat_q,
      htw_dbg_pte0_score_pending_q, htw_dbg_pte0_score_ibit_q, htw_dbg_pte0_score_dataval_q,
      htw_dbg_pte1_seq_q, htw_dbg_pte1_score_ptr_q, htw_dbg_pte1_score_cl_offset_q,
      htw_dbg_pte1_score_error_q, htw_dbg_pte1_score_qwbeat_q, htw_dbg_pte1_score_pending_q,
      htw_dbg_pte1_score_ibit_q, htw_dbg_pte1_score_dataval_q
    )
    dbg_group14b_5_0 <= debug_q[45..40]
    dbg_group14b_9_6 <= debug_q[49..46]
    dbg_group14b_29_10 <= debug_q[81..62]
    dbg_group14b_31_30 <= debug_q[119..118]
    dbg_group14b_32_32 <= debug_q[139]
    dbg_group14b_33_33 <= debug_q[95]
    dbg_group14b_37_34 <= debug_q[123..120]
    dbg_group14b_41_38 <= debug_q[127..124]
    dbg_group14b_61_42 <= debug_q[147..128]
    dbg_group14b_75_62 <= debug_q[35..22]
    dbg_group14b_83_76 <= debug_q[113..106]
    dbg_group14b_84_84 <= debug_q[38]
    dbg_group14b_85_85 <= debug_q[39]
    dbg_group14b_86_86 <= ((_dbg_group12b_2_2_3 | (tlb_cmp_dbg_tag5_lru_dataout[1] & tlb_cmp_dbg_tag5_wayhit[2])) | (tlb_cmp_dbg_tag5_lru_dataout[0] & tlb_cmp_dbg_tag5_wayhit[1]))
    dbg_group14b_87_87 <= ((_dbg_group12b_3_3_4 | (tlb_cmp_dbg_tag5_lru_dataout[9] & tlb_cmp_dbg_tag5_wayhit[2])) | (tlb_cmp_dbg_tag5_lru_dataout[8] & tlb_cmp_dbg_tag5_wayhit[1]))
    dbg_group14b <= cat(
      dbg_group14b_87_87, dbg_group14b_86_86, dbg_group14b_85_85, dbg_group14b_84_84,
      dbg_group14b_83_76, dbg_group14b_75_62, dbg_group14b_61_42, dbg_group14b_41_38,
      dbg_group14b_37_34, dbg_group14b_33_33, dbg_group14b_32_32, dbg_group14b_31_30,
      dbg_group14b_29_10, dbg_group14b_9_6, dbg_group14b_5_0
    )
    dbg_group15a_78_66 <= htw_lsu_addr[15..3]
    dbg_group15a <= cat(
      htw_dbg_seq_q, htw_dbg_pte0_seq_q, htw_dbg_pte1_seq_q, htw_lsu_req_valid, dbg_group15a_78_66,
      htw_dbg_ptereload_ptr_q, ptereload_req_taken, ptereload_req_pte
    )
    dbg_group15b_3_0 <= tlb_cmp_dbg_tag5_wayhit[4..1]
    dbg_group15b_4_4 <= (((~tlb_cmp_dbg_tag5_lru_dataout[7]) & tlb_cmp_dbg_tag5_lru_dataout[6]) | (tlb_cmp_dbg_tag5_lru_dataout[7] & tlb_cmp_dbg_tag5_lru_dataout[5]))
    dbg_group15b_5_5 <= tlb_cmp_dbg_tag5_lru_dataout[7]
    dbg_group15b_9_6 <= tlb_cmp_dbg_tag5_lru_dataout[3..0]
    dbg_group15b_13_10 <= tlb_cmp_dbg_tag5_lru_dataout[11..8]
    dbg_group15b_87_14 <= debug_q[179..106]
    dbg_group15b <= cat(
      dbg_group15b_87_14, dbg_group15b_13_10, dbg_group15b_9_6, dbg_group15b_5_5, dbg_group15b_4_4,
      dbg_group15b_3_0
    )
    trg_group0_1_1 <= (~htw_dbg_pte1_seq_idle)
    trg_group0_2_2 <= (~htw_dbg_pte0_seq_idle)
    trg_group0_3_3 <= (~htw_dbg_seq_idle)
    trg_group0_5_5 <= (~inval_dbg_seq_idle)
    trg_group0_11_11 <= (~tlb_ctl_dbg_seq_idle)
    trg_group0 <= cat(
      trg_group0_11_11, tlb_ctl_dbg_tag0_thdid, tlb_ctl_dbg_tag0_type, trg_group0_5_5,
      inval_dbg_seq_snoop_inprogress, trg_group0_3_3, trg_group0_2_2, trg_group0_1_1,
      tlb_cmp_dbg_tag5_any_exception
    )
    _trg_group1_0_0_5 = (((tlb_ctl_dbg_seq_any_done_sig | tlb_ctl_dbg_seq_abort) | inval_dbg_seq_snoop_done) | inval_dbg_seq_local_done)
    trg_group1_0_0 <= ((_trg_group1_0_0_5 | inval_dbg_seq_tlb0fi_done) | inval_dbg_seq_tlbwe_snoop_done)
    trg_group1 <= cat(tlb_ctl_dbg_seq_q, inval_dbg_seq_q, trg_group1_0_0)
    trg_group2_0_0 <= reduce_or(mm_xu_lsu_req)
    trg_group2_1_1 <= (((inval_dbg_seq_snoop_done | inval_dbg_seq_local_done) | inval_dbg_seq_tlb0fi_done) | inval_dbg_seq_tlbwe_snoop_done)
    trg_group2_7_7 <= (tlb_ctl_dbg_seq_any_done_sig | tlb_ctl_dbg_seq_abort)
    trg_group2 <= cat(
      tlb_req_dbg_ierat_iu5_valid_q, tlb_req_dbg_derat_ex6_valid_q, tlb_ctl_dbg_any_tlb_req_sig,
      tlb_ctl_dbg_any_req_taken_sig, trg_group2_7_7, inval_dbg_ex6_valid, mmucsr0_tlb0fi,
      inval_dbg_snoop_forme, tlbwe_back_inv_valid, htw_lsu_req_valid, trg_group2_1_1, trg_group2_0_0
    )
    trg_group3a_2_2 <= (spr_dbg_match_lper | spr_dbg_match_lperu)
    trg_group3a_3_3 <= (spr_dbg_match_pid | spr_dbg_match_lpidr)
    trg_group3a_4_4 <= (((spr_dbg_match_mmucr0 | spr_dbg_match_mmucr1) | spr_dbg_match_mmucr2) | spr_dbg_match_mmucr3)
    trg_group3a <= cat(
      spr_dbg_slowspr_val_int, spr_dbg_slowspr_rw_int, spr_dbg_slowspr_etid_int, spr_dbg_match_64b,
      spr_dbg_match_any_mmu, spr_dbg_match_any_mas, trg_group3a_4_4, trg_group3a_3_3, trg_group3a_2_2,
      spr_dbg_slowspr_val_out, spr_dbg_slowspr_done_out
    )
    trg_group3b_1_1 <= reduce_or((htw_dbg_pte0_score_error_q | htw_dbg_pte1_score_error_q))
    trg_group3b_2_2 <= (htw_dbg_pte0_reld_for_me_tm1 | htw_dbg_pte1_reld_for_me_tm1)
    trg_group3b <= cat(
      tlb_htw_req_valid, htw_dbg_seq_q, htw_dbg_pte0_seq_q, htw_dbg_pte1_seq_q, trg_group3b_2_2,
      trg_group3b_1_1, tlb_cmp_dbg_tag5_any_exception
    )
    unused_dc_0_0 <= tlb_cmp_dbg_tag5_lru_dataout[4]
    unused_dc_1_1 <= reduce_or(trigger_q)
    unused_dc_2_2 <= (debug_q[348] | reduce_or(tlb_cmp_dbg_tag4[11..0]))
    unused_dc_3_3 <= tlb_cmp_dbg_tag5_wayhit[0]
    unused_dc_4_4 <= reduce_or(tlb_cmp_dbg_tag4[113..106])
    unused_dc_5_5 <= reduce_or(tlb_cmp_dbg_tag4[121..114])
    unused_dc_6_6 <= tlb_cmp_dbg_tag4[15]
    unused_dc_7_7 <= tlb_cmp_dbg_tag4[39]
    unused_dc_8_8 <= inval_dbg_lsu_tokens_q[1]
    unused_dc_9_9 <= lrat_mas_thdid[3]
    unused_dc_10_10 <= lrat_mas_thdid[3]
    unused_dc_11_11 <= tlb_mas_thdid[3]
    unused_dc <= cat(
      unused_dc_11_11, unused_dc_10_10, unused_dc_9_9, unused_dc_8_8, unused_dc_7_7, unused_dc_6_6,
      unused_dc_5_5, unused_dc_4_4, unused_dc_3_3, unused_dc_2_2, unused_dc_1_1, unused_dc_0_0
    )
    sov <= cat(
      trace_bus_enable_latch_scout, debug_mux1_ctrls_latch_scout, debug_mux1_ctrls_loc_latch_scout,
      trigger_data_latch_scout, trace_data_out_latch_scout, trace_data_out_int_latch_scout,
      coretrace_ctrls_out_latch_scout
    )
  end
end
