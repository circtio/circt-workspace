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
# //* TITLE: Memory Management Unit TLB Central Control Logic
# //* NAME: mmq_tlb_ctl.v
# //*********************************************************************

# dev/verilog/work/mmq_tlb_ctl.v:42 (fixed configuration)
class MmqTlbCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_tlb_ctl"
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
  input :pc_func_slp_nsl_thold_2
  input :pc_fce_2
  input :ac_func_scan_in
  output :ac_func_scan_out
  input :xu_mm_rf1_val, width: 2
  input :xu_mm_rf1_is_tlbre
  input :xu_mm_rf1_is_tlbwe
  input :xu_mm_rf1_is_tlbsx
  input :xu_mm_rf1_is_tlbsxr
  input :xu_mm_rf1_is_tlbsrx
  input :xu_mm_ex2_epn, width: 52
  input :xu_mm_rf1_itag, width: 7
  input :xu_mm_msr_gs, width: 2
  input :xu_mm_msr_pr, width: 2
  input :xu_mm_msr_is, width: 2
  input :xu_mm_msr_ds, width: 2
  input :xu_mm_msr_cm, width: 2
  input :xu_mm_ccr2_notlb_b
  input :xu_mm_epcr_dgtmi, width: 2
  input :xu_mm_xucr4_mmu_mchk
  output :xu_mm_xucr4_mmu_mchk_q
  input :xu_rf1_flush, width: 2
  input :xu_ex1_flush, width: 2
  input :xu_ex2_flush, width: 2
  input :xu_ex3_flush, width: 2
  input :xu_ex4_flush, width: 2
  input :xu_ex5_flush, width: 2
  output :tlb_ctl_ex3_valid, width: 2
  output :tlb_ctl_ex3_ttype, width: 5
  output :tlb_ctl_ex3_hv_state
  output :tlb_ctl_tag2_flush, width: 2
  output :tlb_ctl_tag3_flush, width: 2
  output :tlb_ctl_tag4_flush, width: 2
  input :mm_xu_eratmiss_done, width: 2
  input :mm_xu_tlb_miss, width: 2
  input :mm_xu_tlb_inelig, width: 2
  output :tlb_resv_match_vec, width: 2
  output :tlb_ctl_barrier_done, width: 2
  output :tlb_ctl_ex2_flush_req, width: 2
  output :tlb_ctl_ex2_itag, width: 7
  output :tlb_ctl_ord_type, width: 3
  output :tlb_ctl_quiesce, width: 2
  output :tlb_ctl_ex2_illeg_instr, width: 2
  output :tlb_ctl_ex6_illeg_instr, width: 2
  output :ex6_illeg_instr, width: 2
  input :tlbwe_back_inv_pending
  input :mmucr1_tlbi_msb
  input :mmucr1_tlbwe_binv
  input :mmucr2, width: 32
  input :mmucr3_0, width: 15
  input :pid0, width: 14
  input :pid1, width: 14
  input :mmucr3_1, width: 15
  input :lpidr, width: 8
  input :mmucfg_lrat
  input :mmucfg_twc
  input :tlb0cfg_pt
  input :tlb0cfg_ind
  input :tlb0cfg_gtwe
  input :mmucsr0_tlb0fi
  input :mas0_0_atsel
  input :mas0_0_esel, width: 3
  input :mas0_0_hes
  input :mas0_0_wq, width: 2
  input :mas1_0_v
  input :mas1_0_iprot
  input :mas1_0_tid, width: 14
  input :mas1_0_ind
  input :mas1_0_ts
  input :mas1_0_tsize, width: 4
  input :mas2_0_epn, width: 52
  input :mas2_0_wimge, width: 5
  input :mas3_0_usxwr, width: 4
  input :mas5_0_sgs
  input :mas5_0_slpid, width: 8
  input :mas6_0_spid, width: 14
  input :mas6_0_sind
  input :mas6_0_sas
  input :mas8_0_tgs
  input :mas8_0_tlpid, width: 8
  input :mas0_1_atsel
  input :mas0_1_esel, width: 3
  input :mas0_1_hes
  input :mas0_1_wq, width: 2
  input :mas1_1_v
  input :mas1_1_iprot
  input :mas1_1_tid, width: 14
  input :mas1_1_ind
  input :mas1_1_ts
  input :mas1_1_tsize, width: 4
  input :mas2_1_epn, width: 52
  input :mas2_1_wimge, width: 5
  input :mas3_1_usxwr, width: 4
  input :mas5_1_sgs
  input :mas5_1_slpid, width: 8
  input :mas6_1_spid, width: 14
  input :mas6_1_sind
  input :mas6_1_sas
  input :mas8_1_tgs
  input :mas8_1_tlpid, width: 8
  input :tlb_seq_ierat_req
  input :tlb_seq_derat_req
  output :tlb_seq_ierat_done
  output :tlb_seq_derat_done
  output :tlb_seq_idle
  output :ierat_req_taken
  output :derat_req_taken
  input :ierat_req_epn, width: 52
  input :ierat_req_pid, width: 14
  input :ierat_req_state, width: 4
  input :ierat_req_thdid, width: 4
  input :ierat_req_dup, width: 2
  input :ierat_req_nonspec
  input :derat_req_epn, width: 52
  input :derat_req_pid, width: 14
  input :derat_req_lpid, width: 8
  input :derat_req_state, width: 4
  input :derat_req_ttype, width: 2
  input :derat_req_thdid, width: 4
  input :derat_req_dup, width: 2
  input :derat_req_itag, width: 7
  input :derat_req_emq, width: 4
  input :derat_req_nonspec
  input :ptereload_req_valid
  input :ptereload_req_tag, width: 122
  input :ptereload_req_pte, width: 64
  output :ptereload_req_taken
  input :tlb_snoop_coming
  input :tlb_snoop_val
  input :tlb_snoop_attr, width: 35
  input :tlb_snoop_vpn, width: 52
  output :tlb_snoop_ack
  output :lru_rd_addr, width: 7
  input :lru_tag4_dataout, width: 16
  input :tlb_addr4, width: 7
  input :tlb_tag4_esel, width: 3
  input :tlb_tag4_wq, width: 2
  input :tlb_tag4_is, width: 2
  input :tlb_tag4_gs
  input :tlb_tag4_pr
  input :tlb_tag4_hes
  input :tlb_tag4_atsel
  input :tlb_tag4_pt
  input :tlb_tag4_cmp_hit
  input :tlb_tag4_way_ind
  input :tlb_tag4_ptereload
  input :tlb_tag4_endflag
  input :tlb_tag4_parerr
  input :tlb_tag4_parerr_write, width: 4
  input :tlb_tag5_parerr_zeroize
  input :tlb_tag5_except, width: 2
  input :tlb_cmp_erat_dup_wait, width: 2
  output :tlb_tag0_epn, width: 52
  output :tlb_tag0_thdid, width: 4
  output :tlb_tag0_type, width: 8
  output :tlb_tag0_lpid, width: 8
  output :tlb_tag0_atsel
  output :tlb_tag0_size, width: 4
  output :tlb_tag0_addr_cap
  output :tlb_tag0_nonspec
  output :tlb_tag2, width: 122
  output :tlb_addr2, width: 7
  output :tlb_ctl_perf_tlbwec_resv
  output :tlb_ctl_perf_tlbwec_noresv
  input :lrat_tag4_hit_status, width: 4
  output :tlb_lper_lpn, width: 30
  output :tlb_lper_lps, width: 4
  output :tlb_lper_we, width: 2
  output :ptereload_req_pte_lat, width: 64
  output :pte_tag0_lpn, width: 30
  output :pte_tag0_lpid, width: 8
  output :tlb_write, width: 4
  output :tlb_addr, width: 7
  output :tlb_tag5_write
  output :tlb_delayed_act, width: 25
  output :tlb_ctl_dbg_seq_q, width: 6
  output :tlb_ctl_dbg_seq_idle
  output :tlb_ctl_dbg_seq_any_done_sig
  output :tlb_ctl_dbg_seq_abort
  output :tlb_ctl_dbg_any_tlb_req_sig
  output :tlb_ctl_dbg_any_req_taken_sig
  output :tlb_ctl_dbg_tag5_tlb_write_q, width: 4
  output :tlb_ctl_dbg_tag0_valid
  output :tlb_ctl_dbg_tag0_thdid, width: 2
  output :tlb_ctl_dbg_tag0_type, width: 3
  output :tlb_ctl_dbg_tag0_wq, width: 2
  output :tlb_ctl_dbg_tag0_gs
  output :tlb_ctl_dbg_tag0_pr
  output :tlb_ctl_dbg_tag0_atsel
  output :tlb_ctl_dbg_resv_valid, width: 4
  output :tlb_ctl_dbg_set_resv, width: 4
  output :tlb_ctl_dbg_resv_match_vec_q, width: 4
  output :tlb_ctl_dbg_any_tag_flush_sig
  output :tlb_ctl_dbg_resv0_tag0_lpid_match
  output :tlb_ctl_dbg_resv0_tag0_pid_match
  output :tlb_ctl_dbg_resv0_tag0_as_snoop_match
  output :tlb_ctl_dbg_resv0_tag0_gs_snoop_match
  output :tlb_ctl_dbg_resv0_tag0_as_tlbwe_match
  output :tlb_ctl_dbg_resv0_tag0_gs_tlbwe_match
  output :tlb_ctl_dbg_resv0_tag0_ind_match
  output :tlb_ctl_dbg_resv0_tag0_epn_loc_match
  output :tlb_ctl_dbg_resv0_tag0_epn_glob_match
  output :tlb_ctl_dbg_resv0_tag0_class_match
  output :tlb_ctl_dbg_resv1_tag0_lpid_match
  output :tlb_ctl_dbg_resv1_tag0_pid_match
  output :tlb_ctl_dbg_resv1_tag0_as_snoop_match
  output :tlb_ctl_dbg_resv1_tag0_gs_snoop_match
  output :tlb_ctl_dbg_resv1_tag0_as_tlbwe_match
  output :tlb_ctl_dbg_resv1_tag0_gs_tlbwe_match
  output :tlb_ctl_dbg_resv1_tag0_ind_match
  output :tlb_ctl_dbg_resv1_tag0_epn_loc_match
  output :tlb_ctl_dbg_resv1_tag0_epn_glob_match
  output :tlb_ctl_dbg_resv1_tag0_class_match
  output :tlb_ctl_dbg_resv2_tag0_lpid_match
  output :tlb_ctl_dbg_resv2_tag0_pid_match
  output :tlb_ctl_dbg_resv2_tag0_as_snoop_match
  output :tlb_ctl_dbg_resv2_tag0_gs_snoop_match
  output :tlb_ctl_dbg_resv2_tag0_as_tlbwe_match
  output :tlb_ctl_dbg_resv2_tag0_gs_tlbwe_match
  output :tlb_ctl_dbg_resv2_tag0_ind_match
  output :tlb_ctl_dbg_resv2_tag0_epn_loc_match
  output :tlb_ctl_dbg_resv2_tag0_epn_glob_match
  output :tlb_ctl_dbg_resv2_tag0_class_match
  output :tlb_ctl_dbg_resv3_tag0_lpid_match
  output :tlb_ctl_dbg_resv3_tag0_pid_match
  output :tlb_ctl_dbg_resv3_tag0_as_snoop_match
  output :tlb_ctl_dbg_resv3_tag0_gs_snoop_match
  output :tlb_ctl_dbg_resv3_tag0_as_tlbwe_match
  output :tlb_ctl_dbg_resv3_tag0_gs_tlbwe_match
  output :tlb_ctl_dbg_resv3_tag0_ind_match
  output :tlb_ctl_dbg_resv3_tag0_epn_loc_match
  output :tlb_ctl_dbg_resv3_tag0_epn_glob_match
  output :tlb_ctl_dbg_resv3_tag0_class_match
  output :tlb_ctl_dbg_clr_resv_q, width: 4
  output :tlb_ctl_dbg_clr_resv_terms, width: 4

  wire :xu_ex1_flush_d, width: 2
  wire :xu_ex1_flush_q, width: 2
  wire :ex1_valid_d, width: 2
  wire :ex1_valid_q, width: 2
  wire :ex1_ttype_d, width: 5
  wire :ex1_ttype_q, width: 5
  wire :ex1_state_d, width: 5
  wire :ex1_state_q, width: 5
  wire :ex1_pid_d, width: 14
  wire :ex1_pid_q, width: 14
  wire :ex2_valid_d, width: 2
  wire :ex2_valid_q, width: 2
  wire :ex2_flush_d, width: 2
  wire :ex2_flush_q, width: 2
  wire :ex2_flush_req_d, width: 2
  wire :ex2_flush_req_q, width: 2
  wire :ex2_ttype_d, width: 5
  wire :ex2_ttype_q, width: 5
  wire :ex2_state_d, width: 5
  wire :ex2_state_q, width: 5
  wire :ex2_pid_d, width: 14
  wire :ex2_pid_q, width: 14
  wire :ex1_itag_d, width: 7
  wire :ex1_itag_q, width: 7
  wire :ex2_itag_d, width: 7
  wire :ex2_itag_q, width: 7
  wire :ex3_valid_d, width: 2
  wire :ex3_valid_q, width: 2
  wire :ex3_flush_d, width: 2
  wire :ex3_flush_q, width: 2
  wire :ex3_ttype_d, width: 5
  wire :ex3_ttype_q, width: 5
  wire :ex3_state_d, width: 5
  wire :ex3_state_q, width: 5
  wire :ex3_pid_d, width: 14
  wire :ex3_pid_q, width: 14
  wire :ex4_valid_d, width: 2
  wire :ex4_valid_q, width: 2
  wire :ex4_flush_d, width: 2
  wire :ex4_flush_q, width: 2
  wire :ex4_ttype_d, width: 5
  wire :ex4_ttype_q, width: 5
  wire :ex4_state_d, width: 5
  wire :ex4_state_q, width: 5
  wire :ex4_pid_d, width: 14
  wire :ex4_pid_q, width: 14
  wire :ex5_valid_d, width: 2
  wire :ex5_valid_q, width: 2
  wire :ex5_flush_d, width: 2
  wire :ex5_flush_q, width: 2
  wire :ex5_ttype_d, width: 5
  wire :ex5_ttype_q, width: 5
  wire :ex5_state_d, width: 5
  wire :ex5_state_q, width: 5
  wire :ex5_pid_d, width: 14
  wire :ex5_pid_q, width: 14
  wire :ex6_valid_d, width: 2
  wire :ex6_valid_q, width: 2
  wire :ex6_flush_d, width: 2
  wire :ex6_flush_q, width: 2
  wire :ex6_ttype_d, width: 5
  wire :ex6_ttype_q, width: 5
  wire :ex6_state_d, width: 5
  wire :ex6_state_q, width: 5
  wire :ex6_pid_d, width: 14
  wire :ex6_pid_q, width: 14
  wire :tlb_tag0_d, width: 122
  wire :tlb_tag0_q, width: 122
  wire :tlb_tag1_d, width: 122
  wire :tlb_tag1_q, width: 122
  wire :tlb_tag2_d, width: 122
  wire :tlb_tag2_q, width: 122
  wire :tlb_addr_d, width: 7
  wire :tlb_addr_q, width: 7
  wire :tlb_addr2_d, width: 7
  wire :tlb_addr2_q, width: 7
  wire :tlb_write_d, width: 4
  wire :tlb_write_q, width: 4
  wire :tlb_seq_d, width: 6
  wire :tlb_seq_q, width: 6
  wire :derat_taken_d
  wire :derat_taken_q
  wire :ex6_illeg_instr_d, width: 2
  wire :ex6_illeg_instr_q, width: 2
  wire :snoop_val_d, width: 2
  wire :snoop_val_q, width: 2
  wire :snoop_attr_d, width: 35
  wire :snoop_attr_q, width: 35
  wire :snoop_vpn_d, width: 52
  wire :snoop_vpn_q, width: 52
  wire :tlb_resv0_valid_d
  wire :tlb_resv0_valid_q
  wire :tlb_resv0_epn_d, width: 52
  wire :tlb_resv0_epn_q, width: 52
  wire :tlb_resv0_pid_d, width: 14
  wire :tlb_resv0_pid_q, width: 14
  wire :tlb_resv0_lpid_d, width: 8
  wire :tlb_resv0_lpid_q, width: 8
  wire :tlb_resv0_as_d
  wire :tlb_resv0_as_q
  wire :tlb_resv0_gs_d
  wire :tlb_resv0_gs_q
  wire :tlb_resv0_ind_d
  wire :tlb_resv0_ind_q
  wire :tlb_resv0_class_d, width: 2
  wire :tlb_resv0_class_q, width: 2
  wire :tlb_resv1_valid_d
  wire :tlb_resv1_valid_q
  wire :tlb_resv1_epn_d, width: 52
  wire :tlb_resv1_epn_q, width: 52
  wire :tlb_resv1_pid_d, width: 14
  wire :tlb_resv1_pid_q, width: 14
  wire :tlb_resv1_lpid_d, width: 8
  wire :tlb_resv1_lpid_q, width: 8
  wire :tlb_resv1_as_d
  wire :tlb_resv1_as_q
  wire :tlb_resv1_gs_d
  wire :tlb_resv1_gs_q
  wire :tlb_resv1_ind_d
  wire :tlb_resv1_ind_q
  wire :tlb_resv1_class_d, width: 2
  wire :tlb_resv1_class_q, width: 2
  wire :ptereload_req_pte_d, width: 64
  wire :ptereload_req_pte_q, width: 64
  wire :tlb_clr_resv_d, width: 2
  wire :tlb_clr_resv_q, width: 2
  wire :tlb_resv_match_vec_d, width: 2
  wire :tlb_resv_match_vec_q, width: 2
  wire :tlb_delayed_act_d, width: 34
  wire :tlb_delayed_act_q, width: 34
  wire :tlb_ctl_spare_q, width: 32
  wire :tlb_seq_next, width: 6
  wire :tlb_resv0_tag0_lpid_match
  wire :tlb_resv0_tag0_pid_match
  wire :tlb_resv0_tag0_as_snoop_match
  wire :tlb_resv0_tag0_gs_snoop_match
  wire :tlb_resv0_tag0_as_tlbwe_match
  wire :tlb_resv0_tag0_gs_tlbwe_match
  wire :tlb_resv0_tag0_ind_match
  wire :tlb_resv0_tag0_epn_loc_match
  wire :tlb_resv0_tag0_epn_glob_match
  wire :tlb_resv0_tag0_class_match
  wire :tlb_resv0_tag1_lpid_match
  wire :tlb_resv0_tag1_pid_match
  wire :tlb_resv0_tag1_as_snoop_match
  wire :tlb_resv0_tag1_gs_snoop_match
  wire :tlb_resv0_tag1_as_tlbwe_match
  wire :tlb_resv0_tag1_gs_tlbwe_match
  wire :tlb_resv0_tag1_ind_match
  wire :tlb_resv0_tag1_epn_loc_match
  wire :tlb_resv0_tag1_epn_glob_match
  wire :tlb_resv0_tag1_class_match
  wire :tlb_resv1_tag0_lpid_match
  wire :tlb_resv1_tag0_pid_match
  wire :tlb_resv1_tag0_as_snoop_match
  wire :tlb_resv1_tag0_gs_snoop_match
  wire :tlb_resv1_tag0_as_tlbwe_match
  wire :tlb_resv1_tag0_gs_tlbwe_match
  wire :tlb_resv1_tag0_ind_match
  wire :tlb_resv1_tag0_epn_loc_match
  wire :tlb_resv1_tag0_epn_glob_match
  wire :tlb_resv1_tag0_class_match
  wire :tlb_resv1_tag1_lpid_match
  wire :tlb_resv1_tag1_pid_match
  wire :tlb_resv1_tag1_as_snoop_match
  wire :tlb_resv1_tag1_gs_snoop_match
  wire :tlb_resv1_tag1_as_tlbwe_match
  wire :tlb_resv1_tag1_gs_tlbwe_match
  wire :tlb_resv1_tag1_ind_match
  wire :tlb_resv1_tag1_epn_loc_match
  wire :tlb_resv1_tag1_epn_glob_match
  wire :tlb_resv1_tag1_class_match
  wire :tlb_resv_valid_vec, width: 2
  wire :tlb_seq_set_resv
  wire :tlb_seq_snoop_resv
  wire :tlb_seq_snoop_inprogress
  wire :tlb_seq_snoop_resv_q, width: 2
  wire :tlb_seq_lru_rd_act
  wire :tlb_seq_lru_wr_act
  wire :tlb_hashed_addr1, width: 7
  wire :tlb_hashed_addr2, width: 7
  wire :tlb_hashed_addr3, width: 7
  wire :tlb_hashed_addr4, width: 7
  wire :tlb_hashed_addr5, width: 7
  wire :tlb_hashed_tid0_addr1, width: 7
  wire :tlb_hashed_tid0_addr2, width: 7
  wire :tlb_hashed_tid0_addr3, width: 7
  wire :tlb_hashed_tid0_addr4, width: 7
  wire :tlb_hashed_tid0_addr5, width: 7
  wire :tlb_tag0_hashed_addr, width: 7
  wire :tlb_tag0_hashed_tid0_addr, width: 7
  wire :tlb_tag0_tid_notzero
  wire :size_4K_hashed_addr, width: 7
  wire :size_64K_hashed_addr, width: 7
  wire :size_1M_hashed_addr, width: 7
  wire :size_16M_hashed_addr, width: 7
  wire :size_1G_hashed_addr, width: 7
  wire :size_4K_hashed_tid0_addr, width: 7
  wire :size_64K_hashed_tid0_addr, width: 7
  wire :size_1M_hashed_tid0_addr, width: 7
  wire :size_16M_hashed_tid0_addr, width: 7
  wire :size_1G_hashed_tid0_addr, width: 7
  wire :size_256M_hashed_addr, width: 7
  wire :size_256M_hashed_tid0_addr, width: 7
  wire :tlb_seq_pgsize, width: 4
  wire :tlb_seq_addr, width: 7
  wire :tlb_seq_esel, width: 3
  wire :tlb_seq_is, width: 2
  wire :tlb_addr_p1, width: 7
  wire :tlb_addr_maxcntm1
  wire :tlb_seq_addr_incr
  wire :tlb_seq_addr_clr
  wire :tlb_seq_tag0_addr_cap
  wire :tlb_seq_addr_update
  wire :tlb_seq_lrat_enable
  wire :tlb_seq_idle_sig
  wire :tlb_seq_ind
  wire :tlb_seq_ierat_done_sig
  wire :tlb_seq_derat_done_sig
  wire :tlb_seq_snoop_done_sig
  wire :tlb_seq_search_done_sig
  wire :tlb_seq_searchresv_done_sig
  wire :tlb_seq_read_done_sig
  wire :tlb_seq_write_done_sig
  wire :tlb_seq_ptereload_done_sig
  wire :tlb_seq_any_done_sig
  wire :tlb_seq_endflag
  wire :tlb_search_req
  wire :tlb_searchresv_req
  wire :tlb_read_req
  wire :tlb_write_req
  wire :tlb_set_resv0
  wire :tlb_set_resv1
  wire :any_tlb_req_sig
  wire :any_req_taken_sig
  wire :ierat_req_taken_sig
  wire :derat_req_taken_sig
  wire :snoop_req_taken_sig
  wire :search_req_taken_sig
  wire :searchresv_req_taken_sig
  wire :read_req_taken_sig
  wire :write_req_taken_sig
  wire :ptereload_req_taken_sig
  wire :ex3_valid_32b
  wire :ex1_mas0_atsel
  wire :ex1_mas0_esel, width: 3
  wire :ex1_mas0_hes
  wire :ex1_mas0_wq, width: 2
  wire :ex1_mas1_v
  wire :ex1_mas1_iprot
  wire :ex1_mas1_ind
  wire :ex1_mas1_tid, width: 14
  wire :ex1_mas1_ts
  wire :ex1_mas1_tsize, width: 4
  wire :ex1_mas2_epn, width: 52
  wire :ex1_mas8_tgs
  wire :ex1_mas8_tlpid, width: 8
  wire :ex1_mmucr3_class, width: 2
  wire :ex2_mas0_atsel
  wire :ex2_mas0_esel, width: 3
  wire :ex2_mas0_hes
  wire :ex2_mas0_wq, width: 2
  wire :ex2_mas1_ind
  wire :ex2_mas1_tid, width: 14
  wire :ex2_mas5_slpid, width: 8
  wire :ex2_mas5_1_state, width: 4
  wire :ex2_mas5_6_state, width: 4
  wire :ex2_mas6_sind
  wire :ex2_mas6_spid, width: 14
  wire :ex2_hv_state
  wire :ex6_hv_state
  wire :ex6_priv_state
  wire :ex6_dgtmi_state
  wire :tlb_ctl_tag1_flush_sig, width: 2
  wire :tlb_ctl_tag2_flush_sig, width: 2
  wire :tlb_ctl_tag3_flush_sig, width: 2
  wire :tlb_ctl_tag4_flush_sig, width: 2
  wire :tlb_ctl_any_tag_flush_sig
  wire :tlb_seq_abort
  wire :tlb_tag4_hit_or_parerr
  wire :tlb_ctl_quiesce_b, width: 2
  wire :ex2_flush_req_local, width: 2
  wire :tlbwe_back_inv_holdoff
  wire :pgsize1_valid
  wire :pgsize2_valid
  wire :pgsize3_valid
  wire :pgsize4_valid
  wire :pgsize5_valid
  wire :pgsize1_tid0_valid
  wire :pgsize2_tid0_valid
  wire :pgsize3_tid0_valid
  wire :pgsize4_tid0_valid
  wire :pgsize5_tid0_valid
  wire :pgsize_qty, width: 3
  wire :pgsize_tid0_qty, width: 3
  wire :tlb_tag1_pgsize_eq_16mb
  wire :tlb_tag1_pgsize_gte_1mb
  wire :tlb_tag1_pgsize_gte_64kb
  wire :mas1_tsize_direct, width: 2
  wire :mas1_tsize_indirect, width: 2
  wire :mas1_tsize_lrat, width: 2
  wire :mas3_spsize_indirect, width: 2
  wire :ex2_tlbre_mas1_tsize_not_supp, width: 2
  wire :ex5_tlbre_mas1_tsize_not_supp, width: 2
  wire :ex5_tlbwe_mas1_tsize_not_supp, width: 2
  wire :ex6_tlbwe_mas1_tsize_not_supp, width: 2
  wire :ex5_tlbwe_mas0_lrat_bad_selects, width: 2
  wire :ex6_tlbwe_mas0_lrat_bad_selects, width: 2
  wire :ex5_tlbwe_mas2_ind_bad_wimge, width: 2
  wire :ex6_tlbwe_mas2_ind_bad_wimge, width: 2
  wire :ex5_tlbwe_mas3_ind_bad_spsize, width: 2
  wire :ex6_tlbwe_mas3_ind_bad_spsize, width: 2
  wire :tlb_early_act
  wire :tlb_tag0_act
  wire :tlb_snoop_act
  wire :unused_dc, width: 37
  wire :unused_dc_thdid, width: 2
  wire :tri_regk_unused_scan, width: 22
  wire :pc_sg_1
  wire :pc_sg_0
  wire :pc_fce_1
  wire :pc_fce_0
  wire :pc_func_sl_thold_1
  wire :pc_func_sl_thold_0
  wire :pc_func_sl_thold_0_b
  wire :pc_func_slp_sl_thold_1
  wire :pc_func_slp_sl_thold_0
  wire :pc_func_slp_sl_thold_0_b
  wire :pc_func_sl_force
  wire :pc_func_slp_sl_force
  wire :pc_func_slp_nsl_thold_1
  wire :pc_func_slp_nsl_thold_0
  wire :pc_func_slp_nsl_thold_0_b
  wire :pc_func_slp_nsl_force
  wire :siv, width: 961
  wire :sov, width: 961
  wire :tidn
  wire :tiup
  wire :xu_ex1_flush_latch_delay_lclkr
  wire :xu_ex1_flush_latch_mpw1_b
  wire :xu_ex1_flush_latch_scin, width: 2
  wire :xu_ex1_flush_latch_scout, width: 2
  wire :ex1_valid_latch_delay_lclkr
  wire :ex1_valid_latch_mpw1_b
  wire :ex1_valid_latch_scin, width: 2
  wire :ex1_valid_latch_scout, width: 2
  wire :ex1_ttype_latch_delay_lclkr
  wire :ex1_ttype_latch_mpw1_b
  wire :ex1_ttype_latch_scin, width: 5
  wire :ex1_ttype_latch_scout, width: 5
  wire :ex1_ttype_latch_dout, width: 5
  wire :ex1_state_latch_delay_lclkr
  wire :ex1_state_latch_mpw1_b
  wire :ex1_state_latch_scin, width: 5
  wire :ex1_state_latch_scout, width: 5
  wire :ex1_state_latch_dout, width: 5
  wire :ex1_pid_latch_delay_lclkr
  wire :ex1_pid_latch_mpw1_b
  wire :ex1_pid_latch_scin, width: 14
  wire :ex1_pid_latch_scout, width: 14
  wire :ex1_pid_latch_dout, width: 14
  wire :ex1_itag_latch_delay_lclkr
  wire :ex1_itag_latch_mpw1_b
  wire :ex1_itag_latch_scin, width: 7
  wire :ex1_itag_latch_scout, width: 7
  wire :ex2_valid_latch_delay_lclkr
  wire :ex2_valid_latch_mpw1_b
  wire :ex2_valid_latch_scin, width: 2
  wire :ex2_valid_latch_scout, width: 2
  wire :ex2_flush_latch_delay_lclkr
  wire :ex2_flush_latch_mpw1_b
  wire :ex2_flush_latch_scin, width: 2
  wire :ex2_flush_latch_scout, width: 2
  wire :ex2_flush_req_latch_delay_lclkr
  wire :ex2_flush_req_latch_mpw1_b
  wire :ex2_flush_req_latch_scin, width: 2
  wire :ex2_flush_req_latch_scout, width: 2
  wire :ex2_ttype_latch_delay_lclkr
  wire :ex2_ttype_latch_mpw1_b
  wire :ex2_ttype_latch_scin, width: 5
  wire :ex2_ttype_latch_scout, width: 5
  wire :ex2_ttype_latch_dout, width: 5
  wire :ex2_state_latch_delay_lclkr
  wire :ex2_state_latch_mpw1_b
  wire :ex2_state_latch_scin, width: 5
  wire :ex2_state_latch_scout, width: 5
  wire :ex2_state_latch_dout, width: 5
  wire :ex2_pid_latch_delay_lclkr
  wire :ex2_pid_latch_mpw1_b
  wire :ex2_pid_latch_scin, width: 14
  wire :ex2_pid_latch_scout, width: 14
  wire :ex2_pid_latch_dout, width: 14
  wire :ex2_itag_latch_delay_lclkr
  wire :ex2_itag_latch_mpw1_b
  wire :ex2_itag_latch_scin, width: 7
  wire :ex2_itag_latch_scout, width: 7
  wire :ex3_valid_latch_delay_lclkr
  wire :ex3_valid_latch_mpw1_b
  wire :ex3_valid_latch_scin, width: 2
  wire :ex3_valid_latch_scout, width: 2
  wire :ex3_flush_latch_delay_lclkr
  wire :ex3_flush_latch_mpw1_b
  wire :ex3_flush_latch_scin, width: 2
  wire :ex3_flush_latch_scout, width: 2
  wire :ex3_ttype_latch_delay_lclkr
  wire :ex3_ttype_latch_mpw1_b
  wire :ex3_ttype_latch_scin, width: 5
  wire :ex3_ttype_latch_scout, width: 5
  wire :ex3_ttype_latch_dout, width: 5
  wire :ex3_state_latch_delay_lclkr
  wire :ex3_state_latch_mpw1_b
  wire :ex3_state_latch_scin, width: 5
  wire :ex3_state_latch_scout, width: 5
  wire :ex3_state_latch_dout, width: 5
  wire :ex3_pid_latch_delay_lclkr
  wire :ex3_pid_latch_mpw1_b
  wire :ex3_pid_latch_scin, width: 14
  wire :ex3_pid_latch_scout, width: 14
  wire :ex3_pid_latch_dout, width: 14
  wire :ex4_valid_latch_delay_lclkr
  wire :ex4_valid_latch_mpw1_b
  wire :ex4_valid_latch_scin, width: 2
  wire :ex4_valid_latch_scout, width: 2
  wire :ex4_flush_latch_delay_lclkr
  wire :ex4_flush_latch_mpw1_b
  wire :ex4_flush_latch_scin, width: 2
  wire :ex4_flush_latch_scout, width: 2
  wire :ex4_ttype_latch_delay_lclkr
  wire :ex4_ttype_latch_mpw1_b
  wire :ex4_ttype_latch_scin, width: 5
  wire :ex4_ttype_latch_scout, width: 5
  wire :ex4_ttype_latch_dout, width: 5
  wire :ex4_state_latch_delay_lclkr
  wire :ex4_state_latch_mpw1_b
  wire :ex4_state_latch_scin, width: 5
  wire :ex4_state_latch_scout, width: 5
  wire :ex4_state_latch_dout, width: 5
  wire :ex4_pid_latch_delay_lclkr
  wire :ex4_pid_latch_mpw1_b
  wire :ex4_pid_latch_scin, width: 14
  wire :ex4_pid_latch_scout, width: 14
  wire :ex4_pid_latch_dout, width: 14
  wire :ex5_valid_latch_delay_lclkr
  wire :ex5_valid_latch_mpw1_b
  wire :ex5_valid_latch_scin, width: 2
  wire :ex5_valid_latch_scout, width: 2
  wire :ex5_flush_latch_delay_lclkr
  wire :ex5_flush_latch_mpw1_b
  wire :ex5_flush_latch_scin, width: 2
  wire :ex5_flush_latch_scout, width: 2
  wire :ex5_ttype_latch_delay_lclkr
  wire :ex5_ttype_latch_mpw1_b
  wire :ex5_ttype_latch_scin, width: 5
  wire :ex5_ttype_latch_scout, width: 5
  wire :ex5_ttype_latch_dout, width: 5
  wire :ex5_state_latch_delay_lclkr
  wire :ex5_state_latch_mpw1_b
  wire :ex5_state_latch_scin, width: 5
  wire :ex5_state_latch_scout, width: 5
  wire :ex5_state_latch_dout, width: 5
  wire :ex5_pid_latch_delay_lclkr
  wire :ex5_pid_latch_mpw1_b
  wire :ex5_pid_latch_scin, width: 14
  wire :ex5_pid_latch_scout, width: 14
  wire :ex5_pid_latch_dout, width: 14
  wire :ex6_valid_latch_delay_lclkr
  wire :ex6_valid_latch_mpw1_b
  wire :ex6_valid_latch_scin, width: 2
  wire :ex6_valid_latch_scout, width: 2
  wire :ex6_flush_latch_delay_lclkr
  wire :ex6_flush_latch_mpw1_b
  wire :ex6_flush_latch_scin, width: 2
  wire :ex6_flush_latch_scout, width: 2
  wire :ex6_ttype_latch_delay_lclkr
  wire :ex6_ttype_latch_mpw1_b
  wire :ex6_ttype_latch_scin, width: 5
  wire :ex6_ttype_latch_scout, width: 5
  wire :ex6_ttype_latch_dout, width: 5
  wire :ex6_state_latch_delay_lclkr
  wire :ex6_state_latch_mpw1_b
  wire :ex6_state_latch_scin, width: 5
  wire :ex6_state_latch_scout, width: 5
  wire :ex6_state_latch_dout, width: 5
  wire :ex6_pid_latch_delay_lclkr
  wire :ex6_pid_latch_mpw1_b
  wire :ex6_pid_latch_scin, width: 14
  wire :ex6_pid_latch_scout, width: 14
  wire :ex6_pid_latch_dout, width: 14
  wire :tlb_tag0_latch_delay_lclkr
  wire :tlb_tag0_latch_mpw1_b
  wire :tlb_tag0_latch_scin, width: 122
  wire :tlb_tag0_latch_scout, width: 122
  wire :tlb_tag0_latch_dout, width: 122
  wire :tlb_tag1_latch_act
  wire :tlb_tag1_latch_delay_lclkr
  wire :tlb_tag1_latch_mpw1_b
  wire :tlb_tag1_latch_scin, width: 122
  wire :tlb_tag1_latch_scout, width: 122
  wire :tlb_tag1_latch_dout, width: 122
  wire :tlb_tag2_latch_act
  wire :tlb_tag2_latch_delay_lclkr
  wire :tlb_tag2_latch_mpw1_b
  wire :tlb_tag2_latch_scin, width: 122
  wire :tlb_tag2_latch_scout, width: 122
  wire :tlb_tag2_latch_dout, width: 122
  wire :tlb_addr_latch_act
  wire :tlb_addr_latch_delay_lclkr
  wire :tlb_addr_latch_mpw1_b
  wire :tlb_addr_latch_scin, width: 7
  wire :tlb_addr_latch_scout, width: 7
  wire :tlb_addr_latch_dout, width: 7
  wire :tlb_addr2_latch_act
  wire :tlb_addr2_latch_delay_lclkr
  wire :tlb_addr2_latch_mpw1_b
  wire :tlb_addr2_latch_scin, width: 7
  wire :tlb_addr2_latch_scout, width: 7
  wire :tlb_addr2_latch_dout, width: 7
  wire :tlb_write_latch_act
  wire :tlb_write_latch_delay_lclkr
  wire :tlb_write_latch_mpw1_b
  wire :tlb_write_latch_scin, width: 4
  wire :tlb_write_latch_scout, width: 4
  wire :tlb_write_latch_dout, width: 4
  wire :ex6_illeg_instr_latch_act
  wire :ex6_illeg_instr_latch_delay_lclkr
  wire :ex6_illeg_instr_latch_mpw1_b
  wire :ex6_illeg_instr_latch_scin, width: 2
  wire :ex6_illeg_instr_latch_scout, width: 2
  wire :tlb_seq_latch_delay_lclkr
  wire :tlb_seq_latch_mpw1_b
  wire :tlb_seq_latch_scin, width: 6
  wire :tlb_seq_latch_scout, width: 6
  wire :tlb_seq_latch_dout, width: 6
  wire :derat_taken_latch_delay_lclkr
  wire :derat_taken_latch_mpw1_b
  wire :derat_taken_latch_scin
  wire :derat_taken_latch_scout
  wire :xucr4_mmu_mchk_latch_delay_lclkr
  wire :xucr4_mmu_mchk_latch_mpw1_b
  wire :xucr4_mmu_mchk_latch_scin
  wire :xucr4_mmu_mchk_latch_scout
  wire :snoop_val_latch_delay_lclkr
  wire :snoop_val_latch_mpw1_b
  wire :snoop_val_latch_scin, width: 2
  wire :snoop_val_latch_scout, width: 2
  wire :snoop_attr_latch_delay_lclkr
  wire :snoop_attr_latch_mpw1_b
  wire :snoop_attr_latch_scin, width: 35
  wire :snoop_attr_latch_scout, width: 35
  wire :snoop_vpn_latch_delay_lclkr
  wire :snoop_vpn_latch_mpw1_b
  wire :snoop_vpn_latch_scin, width: 52
  wire :snoop_vpn_latch_scout, width: 52
  wire :tlb_clr_resv_latch_act
  wire :tlb_clr_resv_latch_delay_lclkr
  wire :tlb_clr_resv_latch_mpw1_b
  wire :tlb_clr_resv_latch_scin, width: 2
  wire :tlb_clr_resv_latch_scout, width: 2
  wire :tlb_resv_match_vec_latch_act
  wire :tlb_resv_match_vec_latch_delay_lclkr
  wire :tlb_resv_match_vec_latch_mpw1_b
  wire :tlb_resv_match_vec_latch_scin, width: 2
  wire :tlb_resv_match_vec_latch_scout, width: 2
  wire :tlb_resv0_valid_latch_act
  wire :tlb_resv0_valid_latch_delay_lclkr
  wire :tlb_resv0_valid_latch_mpw1_b
  wire :tlb_resv0_valid_latch_scin
  wire :tlb_resv0_valid_latch_scout
  wire :tlb_resv0_epn_latch_act
  wire :tlb_resv0_epn_latch_delay_lclkr
  wire :tlb_resv0_epn_latch_mpw1_b
  wire :tlb_resv0_epn_latch_scin, width: 52
  wire :tlb_resv0_epn_latch_scout, width: 52
  wire :tlb_resv0_pid_latch_act
  wire :tlb_resv0_pid_latch_delay_lclkr
  wire :tlb_resv0_pid_latch_mpw1_b
  wire :tlb_resv0_pid_latch_scin, width: 14
  wire :tlb_resv0_pid_latch_scout, width: 14
  wire :tlb_resv0_pid_latch_dout, width: 14
  wire :tlb_resv0_lpid_latch_act
  wire :tlb_resv0_lpid_latch_delay_lclkr
  wire :tlb_resv0_lpid_latch_mpw1_b
  wire :tlb_resv0_lpid_latch_scin, width: 8
  wire :tlb_resv0_lpid_latch_scout, width: 8
  wire :tlb_resv0_lpid_latch_dout, width: 8
  wire :tlb_resv0_as_latch_act
  wire :tlb_resv0_as_latch_delay_lclkr
  wire :tlb_resv0_as_latch_mpw1_b
  wire :tlb_resv0_as_latch_scin
  wire :tlb_resv0_as_latch_scout
  wire :tlb_resv0_gs_latch_act
  wire :tlb_resv0_gs_latch_delay_lclkr
  wire :tlb_resv0_gs_latch_mpw1_b
  wire :tlb_resv0_gs_latch_scin
  wire :tlb_resv0_gs_latch_scout
  wire :tlb_resv0_ind_latch_act
  wire :tlb_resv0_ind_latch_delay_lclkr
  wire :tlb_resv0_ind_latch_mpw1_b
  wire :tlb_resv0_ind_latch_scin
  wire :tlb_resv0_ind_latch_scout
  wire :tlb_resv0_class_latch_act
  wire :tlb_resv0_class_latch_delay_lclkr
  wire :tlb_resv0_class_latch_mpw1_b
  wire :tlb_resv0_class_latch_scin, width: 2
  wire :tlb_resv0_class_latch_scout, width: 2
  wire :tlb_resv0_class_latch_dout, width: 2
  wire :tlb_resv1_valid_latch_act
  wire :tlb_resv1_valid_latch_delay_lclkr
  wire :tlb_resv1_valid_latch_mpw1_b
  wire :tlb_resv1_valid_latch_scin
  wire :tlb_resv1_valid_latch_scout
  wire :tlb_resv1_epn_latch_act
  wire :tlb_resv1_epn_latch_delay_lclkr
  wire :tlb_resv1_epn_latch_mpw1_b
  wire :tlb_resv1_epn_latch_scin, width: 52
  wire :tlb_resv1_epn_latch_scout, width: 52
  wire :tlb_resv1_pid_latch_act
  wire :tlb_resv1_pid_latch_delay_lclkr
  wire :tlb_resv1_pid_latch_mpw1_b
  wire :tlb_resv1_pid_latch_scin, width: 14
  wire :tlb_resv1_pid_latch_scout, width: 14
  wire :tlb_resv1_pid_latch_dout, width: 14
  wire :tlb_resv1_lpid_latch_act
  wire :tlb_resv1_lpid_latch_delay_lclkr
  wire :tlb_resv1_lpid_latch_mpw1_b
  wire :tlb_resv1_lpid_latch_scin, width: 8
  wire :tlb_resv1_lpid_latch_scout, width: 8
  wire :tlb_resv1_lpid_latch_dout, width: 8
  wire :tlb_resv1_as_latch_act
  wire :tlb_resv1_as_latch_delay_lclkr
  wire :tlb_resv1_as_latch_mpw1_b
  wire :tlb_resv1_as_latch_scin
  wire :tlb_resv1_as_latch_scout
  wire :tlb_resv1_gs_latch_act
  wire :tlb_resv1_gs_latch_delay_lclkr
  wire :tlb_resv1_gs_latch_mpw1_b
  wire :tlb_resv1_gs_latch_scin
  wire :tlb_resv1_gs_latch_scout
  wire :tlb_resv1_ind_latch_act
  wire :tlb_resv1_ind_latch_delay_lclkr
  wire :tlb_resv1_ind_latch_mpw1_b
  wire :tlb_resv1_ind_latch_scin
  wire :tlb_resv1_ind_latch_scout
  wire :tlb_resv1_class_latch_act
  wire :tlb_resv1_class_latch_delay_lclkr
  wire :tlb_resv1_class_latch_mpw1_b
  wire :tlb_resv1_class_latch_scin, width: 2
  wire :tlb_resv1_class_latch_scout, width: 2
  wire :tlb_resv1_class_latch_dout, width: 2
  wire :ptereload_req_pte_latch_delay_lclkr
  wire :ptereload_req_pte_latch_mpw1_b
  wire :ptereload_req_pte_latch_scin, width: 64
  wire :ptereload_req_pte_latch_scout, width: 64
  wire :tlb_delayed_act_latch_delay_lclkr
  wire :tlb_delayed_act_latch_mpw1_b
  wire :tlb_delayed_act_latch_scin, width: 34
  wire :tlb_delayed_act_latch_scout, width: 34
  wire :tlb_ctl_spare_latch_delay_lclkr
  wire :tlb_ctl_spare_latch_mpw1_b
  wire :tlb_ctl_spare_latch_scin, width: 32
  wire :tlb_ctl_spare_latch_scout, width: 32
  wire :tlb_resv0_tag1_match_latch_delay_lclkr
  wire :tlb_resv0_tag1_match_latch_mpw1_b
  wire :tlb_resv0_tag1_match_latch_scin, width: 11
  wire :tlb_resv0_tag1_match_latch_din, width: 11
  wire :tlb_resv0_tag1_match_latch_scout, width: 11
  wire :tlb_resv0_tag1_match_latch_dout, width: 11
  wire :tlb_resv1_tag1_match_latch_delay_lclkr
  wire :tlb_resv1_tag1_match_latch_mpw1_b
  wire :tlb_resv1_tag1_match_latch_scin, width: 11
  wire :tlb_resv1_tag1_match_latch_din, width: 11
  wire :tlb_resv1_tag1_match_latch_scout, width: 11
  wire :tlb_resv1_tag1_match_latch_dout, width: 11
  wire :perv_2to1_reg_din, width: 5
  wire :perv_2to1_reg_q, width: 5
  wire :perv_1to0_reg_din, width: 5
  wire :perv_1to0_reg_q, width: 5
  wire :ex1_state_d_0_0
  wire :ex1_state_d_1_1
  wire :ex1_state_d_2_2
  wire :ex1_state_d_3_3
  wire :ex1_state_d_4_4
  wire :tlb_clr_resv_d_0_0
  wire :tlb_clr_resv_d_1_1
  wire :tlb_resv_match_vec_d_0_0
  wire :tlb_resv_match_vec_d_1_1
  wire :size_1G_hashed_addr_0_0
  wire :size_1G_hashed_addr_1_1
  wire :size_1G_hashed_addr_2_2
  wire :size_1G_hashed_addr_3_3
  wire :size_1G_hashed_addr_4_4
  wire :size_1G_hashed_addr_5_5
  wire :size_1G_hashed_addr_6_6
  wire :size_1G_hashed_tid0_addr_0_0
  wire :size_1G_hashed_tid0_addr_1_1
  wire :size_1G_hashed_tid0_addr_2_2
  wire :size_1G_hashed_tid0_addr_3_3
  wire :size_1G_hashed_tid0_addr_4_4
  wire :size_1G_hashed_tid0_addr_5_5
  wire :size_1G_hashed_tid0_addr_6_6
  wire :size_256M_hashed_addr_0_0
  wire :size_256M_hashed_addr_1_1
  wire :size_256M_hashed_addr_2_2
  wire :size_256M_hashed_addr_3_3
  wire :size_256M_hashed_addr_4_4
  wire :size_256M_hashed_addr_5_5
  wire :size_256M_hashed_addr_6_6
  wire :size_256M_hashed_tid0_addr_0_0
  wire :size_256M_hashed_tid0_addr_1_1
  wire :size_256M_hashed_tid0_addr_2_2
  wire :size_256M_hashed_tid0_addr_3_3
  wire :size_256M_hashed_tid0_addr_4_4
  wire :size_256M_hashed_tid0_addr_5_5
  wire :size_256M_hashed_tid0_addr_6_6
  wire :size_16M_hashed_addr_0_0
  wire :size_16M_hashed_addr_1_1
  wire :size_16M_hashed_addr_2_2
  wire :size_16M_hashed_addr_3_3
  wire :size_16M_hashed_addr_4_4
  wire :size_16M_hashed_addr_5_5
  wire :size_16M_hashed_addr_6_6
  wire :size_16M_hashed_tid0_addr_0_0
  wire :size_16M_hashed_tid0_addr_1_1
  wire :size_16M_hashed_tid0_addr_2_2
  wire :size_16M_hashed_tid0_addr_3_3
  wire :size_16M_hashed_tid0_addr_4_4
  wire :size_16M_hashed_tid0_addr_5_5
  wire :size_16M_hashed_tid0_addr_6_6
  wire :size_1M_hashed_addr_0_0
  wire :size_1M_hashed_addr_1_1
  wire :size_1M_hashed_addr_2_2
  wire :size_1M_hashed_addr_3_3
  wire :size_1M_hashed_addr_4_4
  wire :size_1M_hashed_addr_5_5
  wire :size_1M_hashed_addr_6_6
  wire :size_1M_hashed_tid0_addr_0_0
  wire :size_1M_hashed_tid0_addr_1_1
  wire :size_1M_hashed_tid0_addr_2_2
  wire :size_1M_hashed_tid0_addr_3_3
  wire :size_1M_hashed_tid0_addr_4_4
  wire :size_1M_hashed_tid0_addr_5_5
  wire :size_1M_hashed_tid0_addr_6_6
  wire :size_64K_hashed_addr_0_0
  wire :size_64K_hashed_addr_1_1
  wire :size_64K_hashed_addr_2_2
  wire :size_64K_hashed_addr_3_3
  wire :size_64K_hashed_addr_4_4
  wire :size_64K_hashed_addr_5_5
  wire :size_64K_hashed_addr_6_6
  wire :size_64K_hashed_tid0_addr_0_0
  wire :size_64K_hashed_tid0_addr_1_1
  wire :size_64K_hashed_tid0_addr_2_2
  wire :size_64K_hashed_tid0_addr_3_3
  wire :size_64K_hashed_tid0_addr_4_4
  wire :size_64K_hashed_tid0_addr_5_5
  wire :size_64K_hashed_tid0_addr_6_6
  wire :size_4K_hashed_addr_0_0
  wire :size_4K_hashed_addr_1_1
  wire :size_4K_hashed_addr_2_2
  wire :size_4K_hashed_addr_3_3
  wire :size_4K_hashed_addr_4_4
  wire :size_4K_hashed_addr_5_5
  wire :size_4K_hashed_addr_6_6
  wire :size_4K_hashed_tid0_addr_0_0
  wire :size_4K_hashed_tid0_addr_1_1
  wire :size_4K_hashed_tid0_addr_2_2
  wire :size_4K_hashed_tid0_addr_3_3
  wire :size_4K_hashed_tid0_addr_4_4
  wire :size_4K_hashed_tid0_addr_5_5
  wire :size_4K_hashed_tid0_addr_6_6
  wire :snoop_val_d_1_1
  wire :tlb_tag0_d_3_0, width: 4
  wire :tlb_tag0_d_4_4
  wire :tlb_tag0_d_11_5, width: 7
  wire :tlb_tag0_d_13_13
  wire :tlb_tag0_d_14_14
  wire :tlb_tag0_d_15_15
  wire :tlb_tag0_d_17_16, width: 2
  wire :tlb_tag0_d_18_18
  wire :tlb_tag0_d_21_19, width: 3
  wire :tlb_tag0_d_22_22
  wire :tlb_tag0_d_23_23
  wire :tlb_tag0_d_31_24, width: 8
  wire :tlb_tag0_d_32_32
  wire :tlb_tag0_d_33_33
  wire :tlb_tag0_d_34_34
  wire :tlb_tag0_d_35_35
  wire :tlb_tag0_d_36_36
  wire :tlb_tag0_d_37_37
  wire :tlb_tag0_d_38_38
  wire :tlb_tag0_d_39_39
  wire :tlb_tag0_d_43_40, width: 4
  wire :tlb_tag0_d_45_44, width: 2
  wire :tlb_tag0_d_47_46, width: 2
  wire :tlb_tag0_d_51_48, width: 4
  wire :tlb_tag0_d_53_52, width: 2
  wire :tlb_tag0_d_55_54, width: 2
  wire :tlb_tag0_d_69_56, width: 14
  wire :tlb_tag0_d_121_70, width: 52
  wire :tlb_tag1_d_3_0, width: 4
  wire :tlb_tag1_d_4_4
  wire :tlb_tag1_d_11_5, width: 7
  wire :tlb_tag1_d_13_13
  wire :tlb_tag1_d_14_14
  wire :tlb_tag1_d_15_15
  wire :tlb_tag1_d_17_16, width: 2
  wire :tlb_tag1_d_18_18
  wire :tlb_tag1_d_21_19, width: 3
  wire :tlb_tag1_d_22_22
  wire :tlb_tag1_d_23_23
  wire :tlb_tag1_d_31_24, width: 8
  wire :tlb_tag1_d_39_32, width: 8
  wire :tlb_tag1_d_43_40, width: 4
  wire :tlb_tag1_d_45_44, width: 2
  wire :tlb_tag1_d_47_46, width: 2
  wire :tlb_tag1_d_51_48, width: 4
  wire :tlb_tag1_d_53_52, width: 2
  wire :tlb_tag1_d_55_54, width: 2
  wire :tlb_tag1_d_69_56, width: 14
  wire :tlb_tag1_d_121_70, width: 52
  wire :tlb_tag2_d_3_0, width: 4
  wire :tlb_tag2_d_4_4
  wire :tlb_tag2_d_11_5, width: 7
  wire :tlb_tag2_d_12_12
  wire :tlb_tag2_d_13_13
  wire :tlb_tag2_d_14_14
  wire :tlb_tag2_d_15_15
  wire :tlb_tag2_d_17_16, width: 2
  wire :tlb_tag2_d_18_18
  wire :tlb_tag2_d_21_19, width: 3
  wire :tlb_tag2_d_22_22
  wire :tlb_tag2_d_23_23
  wire :tlb_tag2_d_31_24, width: 8
  wire :tlb_tag2_d_39_32, width: 8
  wire :tlb_tag2_d_43_40, width: 4
  wire :tlb_tag2_d_45_44, width: 2
  wire :tlb_tag2_d_47_46, width: 2
  wire :tlb_tag2_d_51_48, width: 4
  wire :tlb_tag2_d_53_52, width: 2
  wire :tlb_tag2_d_55_54, width: 2
  wire :tlb_tag2_d_69_56, width: 14
  wire :tlb_tag2_d_73_70, width: 4
  wire :tlb_tag2_d_77_74, width: 4
  wire :tlb_tag2_d_81_78, width: 4
  wire :tlb_tag2_d_121_82, width: 40
  wire :tlb_write_d_0_0
  wire :tlb_write_d_1_1
  wire :tlb_write_d_2_2
  wire :tlb_write_d_3_3
  wire :mas1_tsize_direct_0_0
  wire :mas1_tsize_direct_1_1
  wire :mas1_tsize_indirect_0_0
  wire :mas1_tsize_indirect_1_1
  wire :mas1_tsize_lrat_0_0
  wire :mas1_tsize_lrat_1_1
  wire :ex2_tlbre_mas1_tsize_not_supp_0_0
  wire :ex2_tlbre_mas1_tsize_not_supp_1_1
  wire :ex5_tlbre_mas1_tsize_not_supp_0_0
  wire :ex5_tlbre_mas1_tsize_not_supp_1_1
  wire :ex5_tlbwe_mas1_tsize_not_supp_0_0
  wire :ex5_tlbwe_mas1_tsize_not_supp_1_1
  wire :ex6_tlbwe_mas1_tsize_not_supp_0_0
  wire :ex6_tlbwe_mas1_tsize_not_supp_1_1
  wire :ex5_tlbwe_mas0_lrat_bad_selects_0_0
  wire :ex5_tlbwe_mas0_lrat_bad_selects_1_1
  wire :ex6_tlbwe_mas0_lrat_bad_selects_0_0
  wire :ex6_tlbwe_mas0_lrat_bad_selects_1_1
  wire :ex5_tlbwe_mas2_ind_bad_wimge_0_0
  wire :ex5_tlbwe_mas2_ind_bad_wimge_1_1
  wire :ex6_tlbwe_mas2_ind_bad_wimge_0_0
  wire :ex6_tlbwe_mas2_ind_bad_wimge_1_1
  wire :mas3_spsize_indirect_0_0
  wire :mas3_spsize_indirect_1_1
  wire :ex5_tlbwe_mas3_ind_bad_spsize_0_0
  wire :ex5_tlbwe_mas3_ind_bad_spsize_1_1
  wire :ex6_tlbwe_mas3_ind_bad_spsize_0_0
  wire :ex6_tlbwe_mas3_ind_bad_spsize_1_1
  wire :ex6_illeg_instr_d_0_0
  wire :ex6_illeg_instr_d_1_1
  wire :tlb_delayed_act_d_0_0
  wire :tlb_delayed_act_d_4_1, width: 4
  wire :tlb_delayed_act_d_9_5, width: 5
  wire :tlb_delayed_act_d_13_10, width: 4
  wire :tlb_delayed_act_d_14_14
  wire :tlb_delayed_act_d_16_15, width: 2
  wire :tlb_delayed_act_d_24_17, width: 8
  wire :tlb_delayed_act_d_31_25, width: 7
  wire :tlb_delayed_act_d_33_32, width: 2
  wire :tlb_ctl_dbg_tag0_thdid_0_0
  wire :tlb_ctl_dbg_tag0_thdid_1_1
  wire :tlb_ctl_dbg_tag0_type_0_0
  wire :tlb_ctl_dbg_tag0_type_1_1
  wire :tlb_ctl_dbg_tag0_type_2_2
  wire :tlb_ctl_dbg_clr_resv_q_2_2
  wire :tlb_ctl_dbg_clr_resv_q_3_3
  wire :tlb_ctl_dbg_resv_valid_2_2
  wire :tlb_ctl_dbg_resv_valid_3_3
  wire :tlb_ctl_dbg_resv_match_vec_q_2_2
  wire :tlb_ctl_dbg_resv_match_vec_q_3_3
  wire :unused_dc_1_1
  wire :unused_dc_5_5
  wire :unused_dc_6_6
  wire :unused_dc_7_7
  wire :unused_dc_8_8
  wire :unused_dc_9_9
  wire :unused_dc_11_11
  wire :unused_dc_12_12
  wire :unused_dc_13_13
  wire :unused_dc_14_14
  wire :unused_dc_15_15
  wire :unused_dc_16_16
  wire :unused_dc_17_17
  wire :unused_dc_18_18
  wire :unused_dc_19_19
  wire :unused_dc_20_20
  wire :unused_dc_21_21
  wire :unused_dc_22_22
  wire :unused_dc_23_23
  wire :unused_dc_24_24
  wire :unused_dc_25_25
  wire :unused_dc_26_26
  wire :unused_dc_27_27
  wire :unused_dc_28_28
  wire :unused_dc_29_29
  wire :unused_dc_35_35
  wire :unused_dc_36_36
  wire :unused_dc_thdid_0_0
  wire :unused_dc_thdid_1_1
  wire :tlb_seq_snoop_resv_q_0_0
  wire :tlb_seq_snoop_resv_q_1_1

  instance :xu_ex1_flush_latch, TriRlmregP13
  port :vdd => [:xu_ex1_flush_latch, :vd]
  port :gnd => [:xu_ex1_flush_latch, :gd]
  port :clk => [:xu_ex1_flush_latch, :clk]
  port :rst => [:xu_ex1_flush_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:xu_ex1_flush_latch, :act]
  port :pc_func_slp_sl_force => [:xu_ex1_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_ex1_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_ex1_flush_latch, :d_mode]
  port :pc_sg_0 => [:xu_ex1_flush_latch, :sg]
  port :xu_ex1_flush_latch_delay_lclkr => [:xu_ex1_flush_latch, :delay_lclkr]
  port :xu_ex1_flush_latch_mpw1_b => [:xu_ex1_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_ex1_flush_latch, :mpw2_b]
  port :xu_ex1_flush_latch_scin => [:xu_ex1_flush_latch, :scin]
  port :xu_ex1_flush_d => [:xu_ex1_flush_latch, :din]
  port [:xu_ex1_flush_latch, :scout] => :xu_ex1_flush_latch_scout
  port [:xu_ex1_flush_latch, :dout] => :xu_ex1_flush_q

  instance :ex1_valid_latch, TriRlmregP13
  port :vdd => [:ex1_valid_latch, :vd]
  port :gnd => [:ex1_valid_latch, :gd]
  port :clk => [:ex1_valid_latch, :clk]
  port :rst => [:ex1_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex1_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex1_valid_latch, :sg]
  port :ex1_valid_latch_delay_lclkr => [:ex1_valid_latch, :delay_lclkr]
  port :ex1_valid_latch_mpw1_b => [:ex1_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_valid_latch, :mpw2_b]
  port :ex1_valid_latch_scin => [:ex1_valid_latch, :scin]
  port :ex1_valid_d => [:ex1_valid_latch, :din]
  port [:ex1_valid_latch, :scout] => :ex1_valid_latch_scout
  port [:ex1_valid_latch, :dout] => :ex1_valid_q

  instance :ex1_ttype_latch, TriRlmregP19
  port :vdd => [:ex1_ttype_latch, :vd]
  port :gnd => [:ex1_ttype_latch, :gd]
  port :clk => [:ex1_ttype_latch, :clk]
  port :rst => [:ex1_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex1_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex1_ttype_latch, :sg]
  port :ex1_ttype_latch_delay_lclkr => [:ex1_ttype_latch, :delay_lclkr]
  port :ex1_ttype_latch_mpw1_b => [:ex1_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_ttype_latch, :mpw2_b]
  port :ex1_ttype_latch_scin => [:ex1_ttype_latch, :scin]
  port :ex1_ttype_d => [:ex1_ttype_latch, :din]
  port [:ex1_ttype_latch, :scout] => :ex1_ttype_latch_scout
  port [:ex1_ttype_latch, :dout] => :ex1_ttype_latch_dout

  instance :ex1_state_latch, TriRlmregP19
  port :vdd => [:ex1_state_latch, :vd]
  port :gnd => [:ex1_state_latch, :gd]
  port :clk => [:ex1_state_latch, :clk]
  port :rst => [:ex1_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex1_state_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_state_latch, :d_mode]
  port :pc_sg_0 => [:ex1_state_latch, :sg]
  port :ex1_state_latch_delay_lclkr => [:ex1_state_latch, :delay_lclkr]
  port :ex1_state_latch_mpw1_b => [:ex1_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_state_latch, :mpw2_b]
  port :ex1_state_latch_scin => [:ex1_state_latch, :scin]
  port :ex1_state_d => [:ex1_state_latch, :din]
  port [:ex1_state_latch, :scout] => :ex1_state_latch_scout
  port [:ex1_state_latch, :dout] => :ex1_state_latch_dout

  instance :ex1_pid_latch, TriRlmregP54
  port :vdd => [:ex1_pid_latch, :vd]
  port :gnd => [:ex1_pid_latch, :gd]
  port :clk => [:ex1_pid_latch, :clk]
  port :rst => [:ex1_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex1_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_pid_latch, :d_mode]
  port :pc_sg_0 => [:ex1_pid_latch, :sg]
  port :ex1_pid_latch_delay_lclkr => [:ex1_pid_latch, :delay_lclkr]
  port :ex1_pid_latch_mpw1_b => [:ex1_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_pid_latch, :mpw2_b]
  port :ex1_pid_latch_scin => [:ex1_pid_latch, :scin]
  port :ex1_pid_d => [:ex1_pid_latch, :din]
  port [:ex1_pid_latch, :scout] => :ex1_pid_latch_scout
  port [:ex1_pid_latch, :dout] => :ex1_pid_latch_dout

  instance :ex1_itag_latch, TriRlmregP31
  port :vdd => [:ex1_itag_latch, :vd]
  port :gnd => [:ex1_itag_latch, :gd]
  port :clk => [:ex1_itag_latch, :clk]
  port :rst => [:ex1_itag_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex1_itag_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_itag_latch, :d_mode]
  port :pc_sg_0 => [:ex1_itag_latch, :sg]
  port :ex1_itag_latch_delay_lclkr => [:ex1_itag_latch, :delay_lclkr]
  port :ex1_itag_latch_mpw1_b => [:ex1_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_itag_latch, :mpw2_b]
  port :ex1_itag_latch_scin => [:ex1_itag_latch, :scin]
  port :ex1_itag_d => [:ex1_itag_latch, :din]
  port [:ex1_itag_latch, :scout] => :ex1_itag_latch_scout
  port [:ex1_itag_latch, :dout] => :ex1_itag_q

  instance :ex2_valid_latch, TriRlmregP13
  port :vdd => [:ex2_valid_latch, :vd]
  port :gnd => [:ex2_valid_latch, :gd]
  port :clk => [:ex2_valid_latch, :clk]
  port :rst => [:ex2_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex2_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex2_valid_latch, :sg]
  port :ex2_valid_latch_delay_lclkr => [:ex2_valid_latch, :delay_lclkr]
  port :ex2_valid_latch_mpw1_b => [:ex2_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_valid_latch, :mpw2_b]
  port :ex2_valid_latch_scin => [:ex2_valid_latch, :scin]
  port :ex2_valid_d => [:ex2_valid_latch, :din]
  port [:ex2_valid_latch, :scout] => :ex2_valid_latch_scout
  port [:ex2_valid_latch, :dout] => :ex2_valid_q

  instance :ex2_flush_latch, TriRlmregP13
  port :vdd => [:ex2_flush_latch, :vd]
  port :gnd => [:ex2_flush_latch, :gd]
  port :clk => [:ex2_flush_latch, :clk]
  port :rst => [:ex2_flush_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex2_flush_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_flush_latch, :d_mode]
  port :pc_sg_0 => [:ex2_flush_latch, :sg]
  port :ex2_flush_latch_delay_lclkr => [:ex2_flush_latch, :delay_lclkr]
  port :ex2_flush_latch_mpw1_b => [:ex2_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_flush_latch, :mpw2_b]
  port :ex2_flush_latch_scin => [:ex2_flush_latch, :scin]
  port :ex2_flush_d => [:ex2_flush_latch, :din]
  port [:ex2_flush_latch, :scout] => :ex2_flush_latch_scout
  port [:ex2_flush_latch, :dout] => :ex2_flush_q

  instance :ex2_flush_req_latch, TriRlmregP13
  port :vdd => [:ex2_flush_req_latch, :vd]
  port :gnd => [:ex2_flush_req_latch, :gd]
  port :clk => [:ex2_flush_req_latch, :clk]
  port :rst => [:ex2_flush_req_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex2_flush_req_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_flush_req_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_flush_req_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_flush_req_latch, :d_mode]
  port :pc_sg_0 => [:ex2_flush_req_latch, :sg]
  port :ex2_flush_req_latch_delay_lclkr => [:ex2_flush_req_latch, :delay_lclkr]
  port :ex2_flush_req_latch_mpw1_b => [:ex2_flush_req_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_flush_req_latch, :mpw2_b]
  port :ex2_flush_req_latch_scin => [:ex2_flush_req_latch, :scin]
  port :ex2_flush_req_d => [:ex2_flush_req_latch, :din]
  port [:ex2_flush_req_latch, :scout] => :ex2_flush_req_latch_scout
  port [:ex2_flush_req_latch, :dout] => :ex2_flush_req_q

  instance :ex2_ttype_latch, TriRlmregP19
  port :vdd => [:ex2_ttype_latch, :vd]
  port :gnd => [:ex2_ttype_latch, :gd]
  port :clk => [:ex2_ttype_latch, :clk]
  port :rst => [:ex2_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex2_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex2_ttype_latch, :sg]
  port :ex2_ttype_latch_delay_lclkr => [:ex2_ttype_latch, :delay_lclkr]
  port :ex2_ttype_latch_mpw1_b => [:ex2_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_ttype_latch, :mpw2_b]
  port :ex2_ttype_latch_scin => [:ex2_ttype_latch, :scin]
  port :ex2_ttype_d => [:ex2_ttype_latch, :din]
  port [:ex2_ttype_latch, :scout] => :ex2_ttype_latch_scout
  port [:ex2_ttype_latch, :dout] => :ex2_ttype_latch_dout

  instance :ex2_state_latch, TriRlmregP19
  port :vdd => [:ex2_state_latch, :vd]
  port :gnd => [:ex2_state_latch, :gd]
  port :clk => [:ex2_state_latch, :clk]
  port :rst => [:ex2_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex2_state_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_state_latch, :d_mode]
  port :pc_sg_0 => [:ex2_state_latch, :sg]
  port :ex2_state_latch_delay_lclkr => [:ex2_state_latch, :delay_lclkr]
  port :ex2_state_latch_mpw1_b => [:ex2_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_state_latch, :mpw2_b]
  port :ex2_state_latch_scin => [:ex2_state_latch, :scin]
  port :ex2_state_d => [:ex2_state_latch, :din]
  port [:ex2_state_latch, :scout] => :ex2_state_latch_scout
  port [:ex2_state_latch, :dout] => :ex2_state_latch_dout

  instance :ex2_pid_latch, TriRlmregP54
  port :vdd => [:ex2_pid_latch, :vd]
  port :gnd => [:ex2_pid_latch, :gd]
  port :clk => [:ex2_pid_latch, :clk]
  port :rst => [:ex2_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex2_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_pid_latch, :d_mode]
  port :pc_sg_0 => [:ex2_pid_latch, :sg]
  port :ex2_pid_latch_delay_lclkr => [:ex2_pid_latch, :delay_lclkr]
  port :ex2_pid_latch_mpw1_b => [:ex2_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_pid_latch, :mpw2_b]
  port :ex2_pid_latch_scin => [:ex2_pid_latch, :scin]
  port :ex2_pid_d => [:ex2_pid_latch, :din]
  port [:ex2_pid_latch, :scout] => :ex2_pid_latch_scout
  port [:ex2_pid_latch, :dout] => :ex2_pid_latch_dout

  instance :ex2_itag_latch, TriRlmregP31
  port :vdd => [:ex2_itag_latch, :vd]
  port :gnd => [:ex2_itag_latch, :gd]
  port :clk => [:ex2_itag_latch, :clk]
  port :rst => [:ex2_itag_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex2_itag_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_itag_latch, :d_mode]
  port :pc_sg_0 => [:ex2_itag_latch, :sg]
  port :ex2_itag_latch_delay_lclkr => [:ex2_itag_latch, :delay_lclkr]
  port :ex2_itag_latch_mpw1_b => [:ex2_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_itag_latch, :mpw2_b]
  port :ex2_itag_latch_scin => [:ex2_itag_latch, :scin]
  port :ex2_itag_d => [:ex2_itag_latch, :din]
  port [:ex2_itag_latch, :scout] => :ex2_itag_latch_scout
  port [:ex2_itag_latch, :dout] => :ex2_itag_q

  instance :ex3_valid_latch, TriRlmregP13
  port :vdd => [:ex3_valid_latch, :vd]
  port :gnd => [:ex3_valid_latch, :gd]
  port :clk => [:ex3_valid_latch, :clk]
  port :rst => [:ex3_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex3_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex3_valid_latch, :sg]
  port :ex3_valid_latch_delay_lclkr => [:ex3_valid_latch, :delay_lclkr]
  port :ex3_valid_latch_mpw1_b => [:ex3_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_valid_latch, :mpw2_b]
  port :ex3_valid_latch_scin => [:ex3_valid_latch, :scin]
  port :ex3_valid_d => [:ex3_valid_latch, :din]
  port [:ex3_valid_latch, :scout] => :ex3_valid_latch_scout
  port [:ex3_valid_latch, :dout] => :ex3_valid_q

  instance :ex3_flush_latch, TriRlmregP13
  port :vdd => [:ex3_flush_latch, :vd]
  port :gnd => [:ex3_flush_latch, :gd]
  port :clk => [:ex3_flush_latch, :clk]
  port :rst => [:ex3_flush_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex3_flush_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_flush_latch, :d_mode]
  port :pc_sg_0 => [:ex3_flush_latch, :sg]
  port :ex3_flush_latch_delay_lclkr => [:ex3_flush_latch, :delay_lclkr]
  port :ex3_flush_latch_mpw1_b => [:ex3_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_flush_latch, :mpw2_b]
  port :ex3_flush_latch_scin => [:ex3_flush_latch, :scin]
  port :ex3_flush_d => [:ex3_flush_latch, :din]
  port [:ex3_flush_latch, :scout] => :ex3_flush_latch_scout
  port [:ex3_flush_latch, :dout] => :ex3_flush_q

  instance :ex3_ttype_latch, TriRlmregP19
  port :vdd => [:ex3_ttype_latch, :vd]
  port :gnd => [:ex3_ttype_latch, :gd]
  port :clk => [:ex3_ttype_latch, :clk]
  port :rst => [:ex3_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex3_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex3_ttype_latch, :sg]
  port :ex3_ttype_latch_delay_lclkr => [:ex3_ttype_latch, :delay_lclkr]
  port :ex3_ttype_latch_mpw1_b => [:ex3_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_ttype_latch, :mpw2_b]
  port :ex3_ttype_latch_scin => [:ex3_ttype_latch, :scin]
  port :ex3_ttype_d => [:ex3_ttype_latch, :din]
  port [:ex3_ttype_latch, :scout] => :ex3_ttype_latch_scout
  port [:ex3_ttype_latch, :dout] => :ex3_ttype_latch_dout

  instance :ex3_state_latch, TriRlmregP19
  port :vdd => [:ex3_state_latch, :vd]
  port :gnd => [:ex3_state_latch, :gd]
  port :clk => [:ex3_state_latch, :clk]
  port :rst => [:ex3_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex3_state_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_state_latch, :d_mode]
  port :pc_sg_0 => [:ex3_state_latch, :sg]
  port :ex3_state_latch_delay_lclkr => [:ex3_state_latch, :delay_lclkr]
  port :ex3_state_latch_mpw1_b => [:ex3_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_state_latch, :mpw2_b]
  port :ex3_state_latch_scin => [:ex3_state_latch, :scin]
  port :ex3_state_d => [:ex3_state_latch, :din]
  port [:ex3_state_latch, :scout] => :ex3_state_latch_scout
  port [:ex3_state_latch, :dout] => :ex3_state_latch_dout

  instance :ex3_pid_latch, TriRlmregP54
  port :vdd => [:ex3_pid_latch, :vd]
  port :gnd => [:ex3_pid_latch, :gd]
  port :clk => [:ex3_pid_latch, :clk]
  port :rst => [:ex3_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex3_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_pid_latch, :d_mode]
  port :pc_sg_0 => [:ex3_pid_latch, :sg]
  port :ex3_pid_latch_delay_lclkr => [:ex3_pid_latch, :delay_lclkr]
  port :ex3_pid_latch_mpw1_b => [:ex3_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_pid_latch, :mpw2_b]
  port :ex3_pid_latch_scin => [:ex3_pid_latch, :scin]
  port :ex3_pid_d => [:ex3_pid_latch, :din]
  port [:ex3_pid_latch, :scout] => :ex3_pid_latch_scout
  port [:ex3_pid_latch, :dout] => :ex3_pid_latch_dout

  instance :ex4_valid_latch, TriRlmregP13
  port :vdd => [:ex4_valid_latch, :vd]
  port :gnd => [:ex4_valid_latch, :gd]
  port :clk => [:ex4_valid_latch, :clk]
  port :rst => [:ex4_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex4_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex4_valid_latch, :sg]
  port :ex4_valid_latch_delay_lclkr => [:ex4_valid_latch, :delay_lclkr]
  port :ex4_valid_latch_mpw1_b => [:ex4_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_valid_latch, :mpw2_b]
  port :ex4_valid_latch_scin => [:ex4_valid_latch, :scin]
  port :ex4_valid_d => [:ex4_valid_latch, :din]
  port [:ex4_valid_latch, :scout] => :ex4_valid_latch_scout
  port [:ex4_valid_latch, :dout] => :ex4_valid_q

  instance :ex4_flush_latch, TriRlmregP13
  port :vdd => [:ex4_flush_latch, :vd]
  port :gnd => [:ex4_flush_latch, :gd]
  port :clk => [:ex4_flush_latch, :clk]
  port :rst => [:ex4_flush_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex4_flush_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_flush_latch, :d_mode]
  port :pc_sg_0 => [:ex4_flush_latch, :sg]
  port :ex4_flush_latch_delay_lclkr => [:ex4_flush_latch, :delay_lclkr]
  port :ex4_flush_latch_mpw1_b => [:ex4_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_flush_latch, :mpw2_b]
  port :ex4_flush_latch_scin => [:ex4_flush_latch, :scin]
  port :ex4_flush_d => [:ex4_flush_latch, :din]
  port [:ex4_flush_latch, :scout] => :ex4_flush_latch_scout
  port [:ex4_flush_latch, :dout] => :ex4_flush_q

  instance :ex4_ttype_latch, TriRlmregP19
  port :vdd => [:ex4_ttype_latch, :vd]
  port :gnd => [:ex4_ttype_latch, :gd]
  port :clk => [:ex4_ttype_latch, :clk]
  port :rst => [:ex4_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex4_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex4_ttype_latch, :sg]
  port :ex4_ttype_latch_delay_lclkr => [:ex4_ttype_latch, :delay_lclkr]
  port :ex4_ttype_latch_mpw1_b => [:ex4_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_ttype_latch, :mpw2_b]
  port :ex4_ttype_latch_scin => [:ex4_ttype_latch, :scin]
  port :ex4_ttype_d => [:ex4_ttype_latch, :din]
  port [:ex4_ttype_latch, :scout] => :ex4_ttype_latch_scout
  port [:ex4_ttype_latch, :dout] => :ex4_ttype_latch_dout

  instance :ex4_state_latch, TriRlmregP19
  port :vdd => [:ex4_state_latch, :vd]
  port :gnd => [:ex4_state_latch, :gd]
  port :clk => [:ex4_state_latch, :clk]
  port :rst => [:ex4_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex4_state_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_state_latch, :d_mode]
  port :pc_sg_0 => [:ex4_state_latch, :sg]
  port :ex4_state_latch_delay_lclkr => [:ex4_state_latch, :delay_lclkr]
  port :ex4_state_latch_mpw1_b => [:ex4_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_state_latch, :mpw2_b]
  port :ex4_state_latch_scin => [:ex4_state_latch, :scin]
  port :ex4_state_d => [:ex4_state_latch, :din]
  port [:ex4_state_latch, :scout] => :ex4_state_latch_scout
  port [:ex4_state_latch, :dout] => :ex4_state_latch_dout

  instance :ex4_pid_latch, TriRlmregP54
  port :vdd => [:ex4_pid_latch, :vd]
  port :gnd => [:ex4_pid_latch, :gd]
  port :clk => [:ex4_pid_latch, :clk]
  port :rst => [:ex4_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex4_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_pid_latch, :d_mode]
  port :pc_sg_0 => [:ex4_pid_latch, :sg]
  port :ex4_pid_latch_delay_lclkr => [:ex4_pid_latch, :delay_lclkr]
  port :ex4_pid_latch_mpw1_b => [:ex4_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_pid_latch, :mpw2_b]
  port :ex4_pid_latch_scin => [:ex4_pid_latch, :scin]
  port :ex4_pid_d => [:ex4_pid_latch, :din]
  port [:ex4_pid_latch, :scout] => :ex4_pid_latch_scout
  port [:ex4_pid_latch, :dout] => :ex4_pid_latch_dout

  instance :ex5_valid_latch, TriRlmregP13
  port :vdd => [:ex5_valid_latch, :vd]
  port :gnd => [:ex5_valid_latch, :gd]
  port :clk => [:ex5_valid_latch, :clk]
  port :rst => [:ex5_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex5_valid_latch, :sg]
  port :ex5_valid_latch_delay_lclkr => [:ex5_valid_latch, :delay_lclkr]
  port :ex5_valid_latch_mpw1_b => [:ex5_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_valid_latch, :mpw2_b]
  port :ex5_valid_latch_scin => [:ex5_valid_latch, :scin]
  port :ex5_valid_d => [:ex5_valid_latch, :din]
  port [:ex5_valid_latch, :scout] => :ex5_valid_latch_scout
  port [:ex5_valid_latch, :dout] => :ex5_valid_q

  instance :ex5_flush_latch, TriRlmregP13
  port :vdd => [:ex5_flush_latch, :vd]
  port :gnd => [:ex5_flush_latch, :gd]
  port :clk => [:ex5_flush_latch, :clk]
  port :rst => [:ex5_flush_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_flush_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_flush_latch, :d_mode]
  port :pc_sg_0 => [:ex5_flush_latch, :sg]
  port :ex5_flush_latch_delay_lclkr => [:ex5_flush_latch, :delay_lclkr]
  port :ex5_flush_latch_mpw1_b => [:ex5_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_flush_latch, :mpw2_b]
  port :ex5_flush_latch_scin => [:ex5_flush_latch, :scin]
  port :ex5_flush_d => [:ex5_flush_latch, :din]
  port [:ex5_flush_latch, :scout] => :ex5_flush_latch_scout
  port [:ex5_flush_latch, :dout] => :ex5_flush_q

  instance :ex5_ttype_latch, TriRlmregP19
  port :vdd => [:ex5_ttype_latch, :vd]
  port :gnd => [:ex5_ttype_latch, :gd]
  port :clk => [:ex5_ttype_latch, :clk]
  port :rst => [:ex5_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex5_ttype_latch, :sg]
  port :ex5_ttype_latch_delay_lclkr => [:ex5_ttype_latch, :delay_lclkr]
  port :ex5_ttype_latch_mpw1_b => [:ex5_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_ttype_latch, :mpw2_b]
  port :ex5_ttype_latch_scin => [:ex5_ttype_latch, :scin]
  port :ex5_ttype_d => [:ex5_ttype_latch, :din]
  port [:ex5_ttype_latch, :scout] => :ex5_ttype_latch_scout
  port [:ex5_ttype_latch, :dout] => :ex5_ttype_latch_dout

  instance :ex5_state_latch, TriRlmregP19
  port :vdd => [:ex5_state_latch, :vd]
  port :gnd => [:ex5_state_latch, :gd]
  port :clk => [:ex5_state_latch, :clk]
  port :rst => [:ex5_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_state_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_state_latch, :d_mode]
  port :pc_sg_0 => [:ex5_state_latch, :sg]
  port :ex5_state_latch_delay_lclkr => [:ex5_state_latch, :delay_lclkr]
  port :ex5_state_latch_mpw1_b => [:ex5_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_state_latch, :mpw2_b]
  port :ex5_state_latch_scin => [:ex5_state_latch, :scin]
  port :ex5_state_d => [:ex5_state_latch, :din]
  port [:ex5_state_latch, :scout] => :ex5_state_latch_scout
  port [:ex5_state_latch, :dout] => :ex5_state_latch_dout

  instance :ex5_pid_latch, TriRlmregP54
  port :vdd => [:ex5_pid_latch, :vd]
  port :gnd => [:ex5_pid_latch, :gd]
  port :clk => [:ex5_pid_latch, :clk]
  port :rst => [:ex5_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_pid_latch, :d_mode]
  port :pc_sg_0 => [:ex5_pid_latch, :sg]
  port :ex5_pid_latch_delay_lclkr => [:ex5_pid_latch, :delay_lclkr]
  port :ex5_pid_latch_mpw1_b => [:ex5_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_pid_latch, :mpw2_b]
  port :ex5_pid_latch_scin => [:ex5_pid_latch, :scin]
  port :ex5_pid_d => [:ex5_pid_latch, :din]
  port [:ex5_pid_latch, :scout] => :ex5_pid_latch_scout
  port [:ex5_pid_latch, :dout] => :ex5_pid_latch_dout

  instance :ex6_valid_latch, TriRlmregP13
  port :vdd => [:ex6_valid_latch, :vd]
  port :gnd => [:ex6_valid_latch, :gd]
  port :clk => [:ex6_valid_latch, :clk]
  port :rst => [:ex6_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex6_valid_latch, :sg]
  port :ex6_valid_latch_delay_lclkr => [:ex6_valid_latch, :delay_lclkr]
  port :ex6_valid_latch_mpw1_b => [:ex6_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_valid_latch, :mpw2_b]
  port :ex6_valid_latch_scin => [:ex6_valid_latch, :scin]
  port :ex6_valid_d => [:ex6_valid_latch, :din]
  port [:ex6_valid_latch, :scout] => :ex6_valid_latch_scout
  port [:ex6_valid_latch, :dout] => :ex6_valid_q

  instance :ex6_flush_latch, TriRlmregP13
  port :vdd => [:ex6_flush_latch, :vd]
  port :gnd => [:ex6_flush_latch, :gd]
  port :clk => [:ex6_flush_latch, :clk]
  port :rst => [:ex6_flush_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_flush_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_flush_latch, :d_mode]
  port :pc_sg_0 => [:ex6_flush_latch, :sg]
  port :ex6_flush_latch_delay_lclkr => [:ex6_flush_latch, :delay_lclkr]
  port :ex6_flush_latch_mpw1_b => [:ex6_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_flush_latch, :mpw2_b]
  port :ex6_flush_latch_scin => [:ex6_flush_latch, :scin]
  port :ex6_flush_d => [:ex6_flush_latch, :din]
  port [:ex6_flush_latch, :scout] => :ex6_flush_latch_scout
  port [:ex6_flush_latch, :dout] => :ex6_flush_q

  instance :ex6_ttype_latch, TriRlmregP19
  port :vdd => [:ex6_ttype_latch, :vd]
  port :gnd => [:ex6_ttype_latch, :gd]
  port :clk => [:ex6_ttype_latch, :clk]
  port :rst => [:ex6_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex6_ttype_latch, :sg]
  port :ex6_ttype_latch_delay_lclkr => [:ex6_ttype_latch, :delay_lclkr]
  port :ex6_ttype_latch_mpw1_b => [:ex6_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_ttype_latch, :mpw2_b]
  port :ex6_ttype_latch_scin => [:ex6_ttype_latch, :scin]
  port :ex6_ttype_d => [:ex6_ttype_latch, :din]
  port [:ex6_ttype_latch, :scout] => :ex6_ttype_latch_scout
  port [:ex6_ttype_latch, :dout] => :ex6_ttype_latch_dout

  instance :ex6_state_latch, TriRlmregP19
  port :vdd => [:ex6_state_latch, :vd]
  port :gnd => [:ex6_state_latch, :gd]
  port :clk => [:ex6_state_latch, :clk]
  port :rst => [:ex6_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_state_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_state_latch, :d_mode]
  port :pc_sg_0 => [:ex6_state_latch, :sg]
  port :ex6_state_latch_delay_lclkr => [:ex6_state_latch, :delay_lclkr]
  port :ex6_state_latch_mpw1_b => [:ex6_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_state_latch, :mpw2_b]
  port :ex6_state_latch_scin => [:ex6_state_latch, :scin]
  port :ex6_state_d => [:ex6_state_latch, :din]
  port [:ex6_state_latch, :scout] => :ex6_state_latch_scout
  port [:ex6_state_latch, :dout] => :ex6_state_latch_dout

  instance :ex6_pid_latch, TriRlmregP54
  port :vdd => [:ex6_pid_latch, :vd]
  port :gnd => [:ex6_pid_latch, :gd]
  port :clk => [:ex6_pid_latch, :clk]
  port :rst => [:ex6_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_pid_latch, :d_mode]
  port :pc_sg_0 => [:ex6_pid_latch, :sg]
  port :ex6_pid_latch_delay_lclkr => [:ex6_pid_latch, :delay_lclkr]
  port :ex6_pid_latch_mpw1_b => [:ex6_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_pid_latch, :mpw2_b]
  port :ex6_pid_latch_scin => [:ex6_pid_latch, :scin]
  port :ex6_pid_d => [:ex6_pid_latch, :din]
  port [:ex6_pid_latch, :scout] => :ex6_pid_latch_scout
  port [:ex6_pid_latch, :dout] => :ex6_pid_latch_dout

  instance :tlb_tag0_latch, TriRlmregP87
  port :vdd => [:tlb_tag0_latch, :vd]
  port :gnd => [:tlb_tag0_latch, :gd]
  port :clk => [:tlb_tag0_latch, :clk]
  port :rst => [:tlb_tag0_latch, :rst]
  port :tlb_tag0_act => [:tlb_tag0_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag0_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag0_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag0_latch, :sg]
  port :tlb_tag0_latch_delay_lclkr => [:tlb_tag0_latch, :delay_lclkr]
  port :tlb_tag0_latch_mpw1_b => [:tlb_tag0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag0_latch, :mpw2_b]
  port :tlb_tag0_latch_scin => [:tlb_tag0_latch, :scin]
  port :tlb_tag0_d => [:tlb_tag0_latch, :din]
  port [:tlb_tag0_latch, :scout] => :tlb_tag0_latch_scout
  port [:tlb_tag0_latch, :dout] => :tlb_tag0_latch_dout

  instance :tlb_tag1_latch, TriRlmregP87
  port :vdd => [:tlb_tag1_latch, :vd]
  port :gnd => [:tlb_tag1_latch, :gd]
  port :clk => [:tlb_tag1_latch, :clk]
  port :rst => [:tlb_tag1_latch, :rst]
  port :tlb_tag1_latch_act => [:tlb_tag1_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag1_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag1_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag1_latch, :sg]
  port :tlb_tag1_latch_delay_lclkr => [:tlb_tag1_latch, :delay_lclkr]
  port :tlb_tag1_latch_mpw1_b => [:tlb_tag1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag1_latch, :mpw2_b]
  port :tlb_tag1_latch_scin => [:tlb_tag1_latch, :scin]
  port :tlb_tag1_d => [:tlb_tag1_latch, :din]
  port [:tlb_tag1_latch, :scout] => :tlb_tag1_latch_scout
  port [:tlb_tag1_latch, :dout] => :tlb_tag1_latch_dout

  instance :tlb_tag2_latch, TriRlmregP87
  port :vdd => [:tlb_tag2_latch, :vd]
  port :gnd => [:tlb_tag2_latch, :gd]
  port :clk => [:tlb_tag2_latch, :clk]
  port :rst => [:tlb_tag2_latch, :rst]
  port :tlb_tag2_latch_act => [:tlb_tag2_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag2_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag2_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag2_latch, :sg]
  port :tlb_tag2_latch_delay_lclkr => [:tlb_tag2_latch, :delay_lclkr]
  port :tlb_tag2_latch_mpw1_b => [:tlb_tag2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag2_latch, :mpw2_b]
  port :tlb_tag2_latch_scin => [:tlb_tag2_latch, :scin]
  port :tlb_tag2_d => [:tlb_tag2_latch, :din]
  port [:tlb_tag2_latch, :scout] => :tlb_tag2_latch_scout
  port [:tlb_tag2_latch, :dout] => :tlb_tag2_latch_dout

  instance :tlb_addr_latch, TriRlmregP31
  port :vdd => [:tlb_addr_latch, :vd]
  port :gnd => [:tlb_addr_latch, :gd]
  port :clk => [:tlb_addr_latch, :clk]
  port :rst => [:tlb_addr_latch, :rst]
  port :tlb_addr_latch_act => [:tlb_addr_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_addr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_addr_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_addr_latch, :d_mode]
  port :pc_sg_0 => [:tlb_addr_latch, :sg]
  port :tlb_addr_latch_delay_lclkr => [:tlb_addr_latch, :delay_lclkr]
  port :tlb_addr_latch_mpw1_b => [:tlb_addr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_addr_latch, :mpw2_b]
  port :tlb_addr_latch_scin => [:tlb_addr_latch, :scin]
  port :tlb_addr_d => [:tlb_addr_latch, :din]
  port [:tlb_addr_latch, :scout] => :tlb_addr_latch_scout
  port [:tlb_addr_latch, :dout] => :tlb_addr_latch_dout

  instance :tlb_addr2_latch, TriRlmregP31
  port :vdd => [:tlb_addr2_latch, :vd]
  port :gnd => [:tlb_addr2_latch, :gd]
  port :clk => [:tlb_addr2_latch, :clk]
  port :rst => [:tlb_addr2_latch, :rst]
  port :tlb_addr2_latch_act => [:tlb_addr2_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_addr2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_addr2_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_addr2_latch, :d_mode]
  port :pc_sg_0 => [:tlb_addr2_latch, :sg]
  port :tlb_addr2_latch_delay_lclkr => [:tlb_addr2_latch, :delay_lclkr]
  port :tlb_addr2_latch_mpw1_b => [:tlb_addr2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_addr2_latch, :mpw2_b]
  port :tlb_addr2_latch_scin => [:tlb_addr2_latch, :scin]
  port :tlb_addr2_d => [:tlb_addr2_latch, :din]
  port [:tlb_addr2_latch, :scout] => :tlb_addr2_latch_scout
  port [:tlb_addr2_latch, :dout] => :tlb_addr2_latch_dout

  instance :tlb_write_latch, TriRlmregP14
  port :vdd => [:tlb_write_latch, :vd]
  port :gnd => [:tlb_write_latch, :gd]
  port :clk => [:tlb_write_latch, :clk]
  port :rst => [:tlb_write_latch, :rst]
  port :tlb_write_latch_act => [:tlb_write_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_write_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_write_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_write_latch, :d_mode]
  port :pc_sg_0 => [:tlb_write_latch, :sg]
  port :tlb_write_latch_delay_lclkr => [:tlb_write_latch, :delay_lclkr]
  port :tlb_write_latch_mpw1_b => [:tlb_write_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_write_latch, :mpw2_b]
  port :tlb_write_latch_scin => [:tlb_write_latch, :scin]
  port :tlb_write_d => [:tlb_write_latch, :din]
  port [:tlb_write_latch, :scout] => :tlb_write_latch_scout
  port [:tlb_write_latch, :dout] => :tlb_write_latch_dout

  instance :ex6_illeg_instr_latch, TriRlmregP13
  port :vdd => [:ex6_illeg_instr_latch, :vd]
  port :gnd => [:ex6_illeg_instr_latch, :gd]
  port :clk => [:ex6_illeg_instr_latch, :clk]
  port :rst => [:ex6_illeg_instr_latch, :rst]
  port :ex6_illeg_instr_latch_act => [:ex6_illeg_instr_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_illeg_instr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_illeg_instr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_illeg_instr_latch, :d_mode]
  port :pc_sg_0 => [:ex6_illeg_instr_latch, :sg]
  port :ex6_illeg_instr_latch_delay_lclkr => [:ex6_illeg_instr_latch, :delay_lclkr]
  port :ex6_illeg_instr_latch_mpw1_b => [:ex6_illeg_instr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_illeg_instr_latch, :mpw2_b]
  port :ex6_illeg_instr_latch_scin => [:ex6_illeg_instr_latch, :scin]
  port :ex6_illeg_instr_d => [:ex6_illeg_instr_latch, :din]
  port [:ex6_illeg_instr_latch, :scout] => :ex6_illeg_instr_latch_scout
  port [:ex6_illeg_instr_latch, :dout] => :ex6_illeg_instr_q

  instance :tlb_seq_latch, TriRlmregP3
  port :vdd => [:tlb_seq_latch, :vd]
  port :gnd => [:tlb_seq_latch, :gd]
  port :clk => [:tlb_seq_latch, :clk]
  port :rst => [:tlb_seq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_seq_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_seq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_seq_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_seq_latch, :d_mode]
  port :pc_sg_0 => [:tlb_seq_latch, :sg]
  port :tlb_seq_latch_delay_lclkr => [:tlb_seq_latch, :delay_lclkr]
  port :tlb_seq_latch_mpw1_b => [:tlb_seq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_seq_latch, :mpw2_b]
  port :tlb_seq_latch_scin => [:tlb_seq_latch, :scin]
  port :tlb_seq_d => [:tlb_seq_latch, :din]
  port [:tlb_seq_latch, :scout] => :tlb_seq_latch_scout
  port [:tlb_seq_latch, :dout] => :tlb_seq_latch_dout

  instance :derat_taken_latch, TriRlmlatchP
  port :vdd => [:derat_taken_latch, :vd]
  port :gnd => [:derat_taken_latch, :gd]
  port :clk => [:derat_taken_latch, :clk]
  port :rst => [:derat_taken_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_taken_latch, :act]
  port :pc_func_slp_sl_force => [:derat_taken_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_taken_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_taken_latch, :d_mode]
  port :pc_sg_0 => [:derat_taken_latch, :sg]
  port :derat_taken_latch_delay_lclkr => [:derat_taken_latch, :delay_lclkr]
  port :derat_taken_latch_mpw1_b => [:derat_taken_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_taken_latch, :mpw2_b]
  port :derat_taken_latch_scin => [:derat_taken_latch, :scin]
  port :derat_taken_d => [:derat_taken_latch, :din]
  port [:derat_taken_latch, :scout] => :derat_taken_latch_scout
  port [:derat_taken_latch, :dout] => :derat_taken_q

  instance :xucr4_mmu_mchk_latch, TriRlmlatchP
  port :vdd => [:xucr4_mmu_mchk_latch, :vd]
  port :gnd => [:xucr4_mmu_mchk_latch, :gd]
  port :clk => [:xucr4_mmu_mchk_latch, :clk]
  port :rst => [:xucr4_mmu_mchk_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:xucr4_mmu_mchk_latch, :act]
  port :pc_func_slp_sl_force => [:xucr4_mmu_mchk_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xucr4_mmu_mchk_latch, :thold_b]
  port :lcb_d_mode_dc => [:xucr4_mmu_mchk_latch, :d_mode]
  port :pc_sg_0 => [:xucr4_mmu_mchk_latch, :sg]
  port :xucr4_mmu_mchk_latch_delay_lclkr => [:xucr4_mmu_mchk_latch, :delay_lclkr]
  port :xucr4_mmu_mchk_latch_mpw1_b => [:xucr4_mmu_mchk_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xucr4_mmu_mchk_latch, :mpw2_b]
  port :xucr4_mmu_mchk_latch_scin => [:xucr4_mmu_mchk_latch, :scin]
  port :xu_mm_xucr4_mmu_mchk => [:xucr4_mmu_mchk_latch, :din]
  port [:xucr4_mmu_mchk_latch, :scout] => :xucr4_mmu_mchk_latch_scout
  port [:xucr4_mmu_mchk_latch, :dout] => :xu_mm_xucr4_mmu_mchk_q

  instance :snoop_val_latch, TriRlmregP13
  port :vdd => [:snoop_val_latch, :vd]
  port :gnd => [:snoop_val_latch, :gd]
  port :clk => [:snoop_val_latch, :clk]
  port :rst => [:snoop_val_latch, :rst]
  port :tlb_snoop_act => [:snoop_val_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_val_latch, :d_mode]
  port :pc_sg_0 => [:snoop_val_latch, :sg]
  port :snoop_val_latch_delay_lclkr => [:snoop_val_latch, :delay_lclkr]
  port :snoop_val_latch_mpw1_b => [:snoop_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_val_latch, :mpw2_b]
  port :snoop_val_latch_scin => [:snoop_val_latch, :scin]
  port :snoop_val_d => [:snoop_val_latch, :din]
  port [:snoop_val_latch, :scout] => :snoop_val_latch_scout
  port [:snoop_val_latch, :dout] => :snoop_val_q

  instance :snoop_attr_latch, TriRlmregP55
  port :vdd => [:snoop_attr_latch, :vd]
  port :gnd => [:snoop_attr_latch, :gd]
  port :clk => [:snoop_attr_latch, :clk]
  port :rst => [:snoop_attr_latch, :rst]
  port :tlb_snoop_act => [:snoop_attr_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_attr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_attr_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_attr_latch, :d_mode]
  port :pc_sg_0 => [:snoop_attr_latch, :sg]
  port :snoop_attr_latch_delay_lclkr => [:snoop_attr_latch, :delay_lclkr]
  port :snoop_attr_latch_mpw1_b => [:snoop_attr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_attr_latch, :mpw2_b]
  port :snoop_attr_latch_scin => [:snoop_attr_latch, :scin]
  port :snoop_attr_d => [:snoop_attr_latch, :din]
  port [:snoop_attr_latch, :scout] => :snoop_attr_latch_scout
  port [:snoop_attr_latch, :dout] => :snoop_attr_q

  instance :snoop_vpn_latch, TriRlmregP56
  port :vdd => [:snoop_vpn_latch, :vd]
  port :gnd => [:snoop_vpn_latch, :gd]
  port :clk => [:snoop_vpn_latch, :clk]
  port :rst => [:snoop_vpn_latch, :rst]
  port :tlb_snoop_act => [:snoop_vpn_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_vpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_vpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_vpn_latch, :d_mode]
  port :pc_sg_0 => [:snoop_vpn_latch, :sg]
  port :snoop_vpn_latch_delay_lclkr => [:snoop_vpn_latch, :delay_lclkr]
  port :snoop_vpn_latch_mpw1_b => [:snoop_vpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_vpn_latch, :mpw2_b]
  port :snoop_vpn_latch_scin => [:snoop_vpn_latch, :scin]
  port :snoop_vpn_d => [:snoop_vpn_latch, :din]
  port [:snoop_vpn_latch, :scout] => :snoop_vpn_latch_scout
  port [:snoop_vpn_latch, :dout] => :snoop_vpn_q

  instance :tlb_clr_resv_latch, TriRlmregP13
  port :vdd => [:tlb_clr_resv_latch, :vd]
  port :gnd => [:tlb_clr_resv_latch, :gd]
  port :clk => [:tlb_clr_resv_latch, :clk]
  port :rst => [:tlb_clr_resv_latch, :rst]
  port :tlb_clr_resv_latch_act => [:tlb_clr_resv_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_clr_resv_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_clr_resv_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_clr_resv_latch, :d_mode]
  port :pc_sg_0 => [:tlb_clr_resv_latch, :sg]
  port :tlb_clr_resv_latch_delay_lclkr => [:tlb_clr_resv_latch, :delay_lclkr]
  port :tlb_clr_resv_latch_mpw1_b => [:tlb_clr_resv_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_clr_resv_latch, :mpw2_b]
  port :tlb_clr_resv_latch_scin => [:tlb_clr_resv_latch, :scin]
  port :tlb_clr_resv_d => [:tlb_clr_resv_latch, :din]
  port [:tlb_clr_resv_latch, :scout] => :tlb_clr_resv_latch_scout
  port [:tlb_clr_resv_latch, :dout] => :tlb_clr_resv_q

  instance :tlb_resv_match_vec_latch, TriRlmregP13
  port :vdd => [:tlb_resv_match_vec_latch, :vd]
  port :gnd => [:tlb_resv_match_vec_latch, :gd]
  port :clk => [:tlb_resv_match_vec_latch, :clk]
  port :rst => [:tlb_resv_match_vec_latch, :rst]
  port :tlb_resv_match_vec_latch_act => [:tlb_resv_match_vec_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv_match_vec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv_match_vec_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv_match_vec_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv_match_vec_latch, :sg]
  port :tlb_resv_match_vec_latch_delay_lclkr => [:tlb_resv_match_vec_latch, :delay_lclkr]
  port :tlb_resv_match_vec_latch_mpw1_b => [:tlb_resv_match_vec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv_match_vec_latch, :mpw2_b]
  port :tlb_resv_match_vec_latch_scin => [:tlb_resv_match_vec_latch, :scin]
  port :tlb_resv_match_vec_d => [:tlb_resv_match_vec_latch, :din]
  port [:tlb_resv_match_vec_latch, :scout] => :tlb_resv_match_vec_latch_scout
  port [:tlb_resv_match_vec_latch, :dout] => :tlb_resv_match_vec_q

  instance :tlb_resv0_valid_latch, TriRlmlatchP
  port :vdd => [:tlb_resv0_valid_latch, :vd]
  port :gnd => [:tlb_resv0_valid_latch, :gd]
  port :clk => [:tlb_resv0_valid_latch, :clk]
  port :rst => [:tlb_resv0_valid_latch, :rst]
  port :tlb_resv0_valid_latch_act => [:tlb_resv0_valid_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv0_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv0_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv0_valid_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv0_valid_latch, :sg]
  port :tlb_resv0_valid_latch_delay_lclkr => [:tlb_resv0_valid_latch, :delay_lclkr]
  port :tlb_resv0_valid_latch_mpw1_b => [:tlb_resv0_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv0_valid_latch, :mpw2_b]
  port :tlb_resv0_valid_latch_scin => [:tlb_resv0_valid_latch, :scin]
  port :tlb_resv0_valid_d => [:tlb_resv0_valid_latch, :din]
  port [:tlb_resv0_valid_latch, :scout] => :tlb_resv0_valid_latch_scout
  port [:tlb_resv0_valid_latch, :dout] => :tlb_resv0_valid_q

  instance :tlb_resv0_epn_latch, TriRlmregP56
  port :vdd => [:tlb_resv0_epn_latch, :vd]
  port :gnd => [:tlb_resv0_epn_latch, :gd]
  port :clk => [:tlb_resv0_epn_latch, :clk]
  port :rst => [:tlb_resv0_epn_latch, :rst]
  port :tlb_resv0_epn_latch_act => [:tlb_resv0_epn_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv0_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv0_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv0_epn_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv0_epn_latch, :sg]
  port :tlb_resv0_epn_latch_delay_lclkr => [:tlb_resv0_epn_latch, :delay_lclkr]
  port :tlb_resv0_epn_latch_mpw1_b => [:tlb_resv0_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv0_epn_latch, :mpw2_b]
  port :tlb_resv0_epn_latch_scin => [:tlb_resv0_epn_latch, :scin]
  port :tlb_resv0_epn_d => [:tlb_resv0_epn_latch, :din]
  port [:tlb_resv0_epn_latch, :scout] => :tlb_resv0_epn_latch_scout
  port [:tlb_resv0_epn_latch, :dout] => :tlb_resv0_epn_q

  instance :tlb_resv0_pid_latch, TriRlmregP54
  port :vdd => [:tlb_resv0_pid_latch, :vd]
  port :gnd => [:tlb_resv0_pid_latch, :gd]
  port :clk => [:tlb_resv0_pid_latch, :clk]
  port :rst => [:tlb_resv0_pid_latch, :rst]
  port :tlb_resv0_pid_latch_act => [:tlb_resv0_pid_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv0_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv0_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv0_pid_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv0_pid_latch, :sg]
  port :tlb_resv0_pid_latch_delay_lclkr => [:tlb_resv0_pid_latch, :delay_lclkr]
  port :tlb_resv0_pid_latch_mpw1_b => [:tlb_resv0_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv0_pid_latch, :mpw2_b]
  port :tlb_resv0_pid_latch_scin => [:tlb_resv0_pid_latch, :scin]
  port :tlb_resv0_pid_d => [:tlb_resv0_pid_latch, :din]
  port [:tlb_resv0_pid_latch, :scout] => :tlb_resv0_pid_latch_scout
  port [:tlb_resv0_pid_latch, :dout] => :tlb_resv0_pid_latch_dout

  instance :tlb_resv0_lpid_latch, TriRlmregP16
  port :vdd => [:tlb_resv0_lpid_latch, :vd]
  port :gnd => [:tlb_resv0_lpid_latch, :gd]
  port :clk => [:tlb_resv0_lpid_latch, :clk]
  port :rst => [:tlb_resv0_lpid_latch, :rst]
  port :tlb_resv0_lpid_latch_act => [:tlb_resv0_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv0_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv0_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv0_lpid_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv0_lpid_latch, :sg]
  port :tlb_resv0_lpid_latch_delay_lclkr => [:tlb_resv0_lpid_latch, :delay_lclkr]
  port :tlb_resv0_lpid_latch_mpw1_b => [:tlb_resv0_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv0_lpid_latch, :mpw2_b]
  port :tlb_resv0_lpid_latch_scin => [:tlb_resv0_lpid_latch, :scin]
  port :tlb_resv0_lpid_d => [:tlb_resv0_lpid_latch, :din]
  port [:tlb_resv0_lpid_latch, :scout] => :tlb_resv0_lpid_latch_scout
  port [:tlb_resv0_lpid_latch, :dout] => :tlb_resv0_lpid_latch_dout

  instance :tlb_resv0_as_latch, TriRlmlatchP
  port :vdd => [:tlb_resv0_as_latch, :vd]
  port :gnd => [:tlb_resv0_as_latch, :gd]
  port :clk => [:tlb_resv0_as_latch, :clk]
  port :rst => [:tlb_resv0_as_latch, :rst]
  port :tlb_resv0_as_latch_act => [:tlb_resv0_as_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv0_as_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv0_as_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv0_as_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv0_as_latch, :sg]
  port :tlb_resv0_as_latch_delay_lclkr => [:tlb_resv0_as_latch, :delay_lclkr]
  port :tlb_resv0_as_latch_mpw1_b => [:tlb_resv0_as_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv0_as_latch, :mpw2_b]
  port :tlb_resv0_as_latch_scin => [:tlb_resv0_as_latch, :scin]
  port :tlb_resv0_as_d => [:tlb_resv0_as_latch, :din]
  port [:tlb_resv0_as_latch, :scout] => :tlb_resv0_as_latch_scout
  port [:tlb_resv0_as_latch, :dout] => :tlb_resv0_as_q

  instance :tlb_resv0_gs_latch, TriRlmlatchP
  port :vdd => [:tlb_resv0_gs_latch, :vd]
  port :gnd => [:tlb_resv0_gs_latch, :gd]
  port :clk => [:tlb_resv0_gs_latch, :clk]
  port :rst => [:tlb_resv0_gs_latch, :rst]
  port :tlb_resv0_gs_latch_act => [:tlb_resv0_gs_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv0_gs_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv0_gs_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv0_gs_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv0_gs_latch, :sg]
  port :tlb_resv0_gs_latch_delay_lclkr => [:tlb_resv0_gs_latch, :delay_lclkr]
  port :tlb_resv0_gs_latch_mpw1_b => [:tlb_resv0_gs_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv0_gs_latch, :mpw2_b]
  port :tlb_resv0_gs_latch_scin => [:tlb_resv0_gs_latch, :scin]
  port :tlb_resv0_gs_d => [:tlb_resv0_gs_latch, :din]
  port [:tlb_resv0_gs_latch, :scout] => :tlb_resv0_gs_latch_scout
  port [:tlb_resv0_gs_latch, :dout] => :tlb_resv0_gs_q

  instance :tlb_resv0_ind_latch, TriRlmlatchP
  port :vdd => [:tlb_resv0_ind_latch, :vd]
  port :gnd => [:tlb_resv0_ind_latch, :gd]
  port :clk => [:tlb_resv0_ind_latch, :clk]
  port :rst => [:tlb_resv0_ind_latch, :rst]
  port :tlb_resv0_ind_latch_act => [:tlb_resv0_ind_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv0_ind_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv0_ind_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv0_ind_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv0_ind_latch, :sg]
  port :tlb_resv0_ind_latch_delay_lclkr => [:tlb_resv0_ind_latch, :delay_lclkr]
  port :tlb_resv0_ind_latch_mpw1_b => [:tlb_resv0_ind_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv0_ind_latch, :mpw2_b]
  port :tlb_resv0_ind_latch_scin => [:tlb_resv0_ind_latch, :scin]
  port :tlb_resv0_ind_d => [:tlb_resv0_ind_latch, :din]
  port [:tlb_resv0_ind_latch, :scout] => :tlb_resv0_ind_latch_scout
  port [:tlb_resv0_ind_latch, :dout] => :tlb_resv0_ind_q

  instance :tlb_resv0_class_latch, TriRlmregP13
  port :vdd => [:tlb_resv0_class_latch, :vd]
  port :gnd => [:tlb_resv0_class_latch, :gd]
  port :clk => [:tlb_resv0_class_latch, :clk]
  port :rst => [:tlb_resv0_class_latch, :rst]
  port :tlb_resv0_class_latch_act => [:tlb_resv0_class_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv0_class_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv0_class_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv0_class_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv0_class_latch, :sg]
  port :tlb_resv0_class_latch_delay_lclkr => [:tlb_resv0_class_latch, :delay_lclkr]
  port :tlb_resv0_class_latch_mpw1_b => [:tlb_resv0_class_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv0_class_latch, :mpw2_b]
  port :tlb_resv0_class_latch_scin => [:tlb_resv0_class_latch, :scin]
  port :tlb_resv0_class_d => [:tlb_resv0_class_latch, :din]
  port [:tlb_resv0_class_latch, :scout] => :tlb_resv0_class_latch_scout
  port [:tlb_resv0_class_latch, :dout] => :tlb_resv0_class_latch_dout

  instance :tlb_resv1_valid_latch, TriRlmlatchP
  port :vdd => [:tlb_resv1_valid_latch, :vd]
  port :gnd => [:tlb_resv1_valid_latch, :gd]
  port :clk => [:tlb_resv1_valid_latch, :clk]
  port :rst => [:tlb_resv1_valid_latch, :rst]
  port :tlb_resv1_valid_latch_act => [:tlb_resv1_valid_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv1_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv1_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv1_valid_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv1_valid_latch, :sg]
  port :tlb_resv1_valid_latch_delay_lclkr => [:tlb_resv1_valid_latch, :delay_lclkr]
  port :tlb_resv1_valid_latch_mpw1_b => [:tlb_resv1_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv1_valid_latch, :mpw2_b]
  port :tlb_resv1_valid_latch_scin => [:tlb_resv1_valid_latch, :scin]
  port :tlb_resv1_valid_d => [:tlb_resv1_valid_latch, :din]
  port [:tlb_resv1_valid_latch, :scout] => :tlb_resv1_valid_latch_scout
  port [:tlb_resv1_valid_latch, :dout] => :tlb_resv1_valid_q

  instance :tlb_resv1_epn_latch, TriRlmregP56
  port :vdd => [:tlb_resv1_epn_latch, :vd]
  port :gnd => [:tlb_resv1_epn_latch, :gd]
  port :clk => [:tlb_resv1_epn_latch, :clk]
  port :rst => [:tlb_resv1_epn_latch, :rst]
  port :tlb_resv1_epn_latch_act => [:tlb_resv1_epn_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv1_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv1_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv1_epn_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv1_epn_latch, :sg]
  port :tlb_resv1_epn_latch_delay_lclkr => [:tlb_resv1_epn_latch, :delay_lclkr]
  port :tlb_resv1_epn_latch_mpw1_b => [:tlb_resv1_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv1_epn_latch, :mpw2_b]
  port :tlb_resv1_epn_latch_scin => [:tlb_resv1_epn_latch, :scin]
  port :tlb_resv1_epn_d => [:tlb_resv1_epn_latch, :din]
  port [:tlb_resv1_epn_latch, :scout] => :tlb_resv1_epn_latch_scout
  port [:tlb_resv1_epn_latch, :dout] => :tlb_resv1_epn_q

  instance :tlb_resv1_pid_latch, TriRlmregP54
  port :vdd => [:tlb_resv1_pid_latch, :vd]
  port :gnd => [:tlb_resv1_pid_latch, :gd]
  port :clk => [:tlb_resv1_pid_latch, :clk]
  port :rst => [:tlb_resv1_pid_latch, :rst]
  port :tlb_resv1_pid_latch_act => [:tlb_resv1_pid_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv1_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv1_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv1_pid_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv1_pid_latch, :sg]
  port :tlb_resv1_pid_latch_delay_lclkr => [:tlb_resv1_pid_latch, :delay_lclkr]
  port :tlb_resv1_pid_latch_mpw1_b => [:tlb_resv1_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv1_pid_latch, :mpw2_b]
  port :tlb_resv1_pid_latch_scin => [:tlb_resv1_pid_latch, :scin]
  port :tlb_resv1_pid_d => [:tlb_resv1_pid_latch, :din]
  port [:tlb_resv1_pid_latch, :scout] => :tlb_resv1_pid_latch_scout
  port [:tlb_resv1_pid_latch, :dout] => :tlb_resv1_pid_latch_dout

  instance :tlb_resv1_lpid_latch, TriRlmregP16
  port :vdd => [:tlb_resv1_lpid_latch, :vd]
  port :gnd => [:tlb_resv1_lpid_latch, :gd]
  port :clk => [:tlb_resv1_lpid_latch, :clk]
  port :rst => [:tlb_resv1_lpid_latch, :rst]
  port :tlb_resv1_lpid_latch_act => [:tlb_resv1_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv1_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv1_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv1_lpid_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv1_lpid_latch, :sg]
  port :tlb_resv1_lpid_latch_delay_lclkr => [:tlb_resv1_lpid_latch, :delay_lclkr]
  port :tlb_resv1_lpid_latch_mpw1_b => [:tlb_resv1_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv1_lpid_latch, :mpw2_b]
  port :tlb_resv1_lpid_latch_scin => [:tlb_resv1_lpid_latch, :scin]
  port :tlb_resv1_lpid_d => [:tlb_resv1_lpid_latch, :din]
  port [:tlb_resv1_lpid_latch, :scout] => :tlb_resv1_lpid_latch_scout
  port [:tlb_resv1_lpid_latch, :dout] => :tlb_resv1_lpid_latch_dout

  instance :tlb_resv1_as_latch, TriRlmlatchP
  port :vdd => [:tlb_resv1_as_latch, :vd]
  port :gnd => [:tlb_resv1_as_latch, :gd]
  port :clk => [:tlb_resv1_as_latch, :clk]
  port :rst => [:tlb_resv1_as_latch, :rst]
  port :tlb_resv1_as_latch_act => [:tlb_resv1_as_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv1_as_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv1_as_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv1_as_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv1_as_latch, :sg]
  port :tlb_resv1_as_latch_delay_lclkr => [:tlb_resv1_as_latch, :delay_lclkr]
  port :tlb_resv1_as_latch_mpw1_b => [:tlb_resv1_as_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv1_as_latch, :mpw2_b]
  port :tlb_resv1_as_latch_scin => [:tlb_resv1_as_latch, :scin]
  port :tlb_resv1_as_d => [:tlb_resv1_as_latch, :din]
  port [:tlb_resv1_as_latch, :scout] => :tlb_resv1_as_latch_scout
  port [:tlb_resv1_as_latch, :dout] => :tlb_resv1_as_q

  instance :tlb_resv1_gs_latch, TriRlmlatchP
  port :vdd => [:tlb_resv1_gs_latch, :vd]
  port :gnd => [:tlb_resv1_gs_latch, :gd]
  port :clk => [:tlb_resv1_gs_latch, :clk]
  port :rst => [:tlb_resv1_gs_latch, :rst]
  port :tlb_resv1_gs_latch_act => [:tlb_resv1_gs_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv1_gs_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv1_gs_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv1_gs_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv1_gs_latch, :sg]
  port :tlb_resv1_gs_latch_delay_lclkr => [:tlb_resv1_gs_latch, :delay_lclkr]
  port :tlb_resv1_gs_latch_mpw1_b => [:tlb_resv1_gs_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv1_gs_latch, :mpw2_b]
  port :tlb_resv1_gs_latch_scin => [:tlb_resv1_gs_latch, :scin]
  port :tlb_resv1_gs_d => [:tlb_resv1_gs_latch, :din]
  port [:tlb_resv1_gs_latch, :scout] => :tlb_resv1_gs_latch_scout
  port [:tlb_resv1_gs_latch, :dout] => :tlb_resv1_gs_q

  instance :tlb_resv1_ind_latch, TriRlmlatchP
  port :vdd => [:tlb_resv1_ind_latch, :vd]
  port :gnd => [:tlb_resv1_ind_latch, :gd]
  port :clk => [:tlb_resv1_ind_latch, :clk]
  port :rst => [:tlb_resv1_ind_latch, :rst]
  port :tlb_resv1_ind_latch_act => [:tlb_resv1_ind_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv1_ind_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv1_ind_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv1_ind_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv1_ind_latch, :sg]
  port :tlb_resv1_ind_latch_delay_lclkr => [:tlb_resv1_ind_latch, :delay_lclkr]
  port :tlb_resv1_ind_latch_mpw1_b => [:tlb_resv1_ind_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv1_ind_latch, :mpw2_b]
  port :tlb_resv1_ind_latch_scin => [:tlb_resv1_ind_latch, :scin]
  port :tlb_resv1_ind_d => [:tlb_resv1_ind_latch, :din]
  port [:tlb_resv1_ind_latch, :scout] => :tlb_resv1_ind_latch_scout
  port [:tlb_resv1_ind_latch, :dout] => :tlb_resv1_ind_q

  instance :tlb_resv1_class_latch, TriRlmregP13
  port :vdd => [:tlb_resv1_class_latch, :vd]
  port :gnd => [:tlb_resv1_class_latch, :gd]
  port :clk => [:tlb_resv1_class_latch, :clk]
  port :rst => [:tlb_resv1_class_latch, :rst]
  port :tlb_resv1_class_latch_act => [:tlb_resv1_class_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_resv1_class_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_resv1_class_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv1_class_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv1_class_latch, :sg]
  port :tlb_resv1_class_latch_delay_lclkr => [:tlb_resv1_class_latch, :delay_lclkr]
  port :tlb_resv1_class_latch_mpw1_b => [:tlb_resv1_class_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv1_class_latch, :mpw2_b]
  port :tlb_resv1_class_latch_scin => [:tlb_resv1_class_latch, :scin]
  port :tlb_resv1_class_d => [:tlb_resv1_class_latch, :din]
  port [:tlb_resv1_class_latch, :scout] => :tlb_resv1_class_latch_scout
  port [:tlb_resv1_class_latch, :dout] => :tlb_resv1_class_latch_dout

  instance :ptereload_req_pte_latch, TriRlmregP
  port :vdd => [:ptereload_req_pte_latch, :vd]
  port :gnd => [:ptereload_req_pte_latch, :gd]
  port :clk => [:ptereload_req_pte_latch, :clk]
  port :rst => [:ptereload_req_pte_latch, :rst]
  port :ptereload_req_valid => [:ptereload_req_pte_latch, :act]
  port :pc_func_slp_sl_force => [:ptereload_req_pte_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ptereload_req_pte_latch, :thold_b]
  port :lcb_d_mode_dc => [:ptereload_req_pte_latch, :d_mode]
  port :pc_sg_0 => [:ptereload_req_pte_latch, :sg]
  port :ptereload_req_pte_latch_delay_lclkr => [:ptereload_req_pte_latch, :delay_lclkr]
  port :ptereload_req_pte_latch_mpw1_b => [:ptereload_req_pte_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ptereload_req_pte_latch, :mpw2_b]
  port :ptereload_req_pte_latch_scin => [:ptereload_req_pte_latch, :scin]
  port :ptereload_req_pte_d => [:ptereload_req_pte_latch, :din]
  port [:ptereload_req_pte_latch, :scout] => :ptereload_req_pte_latch_scout
  port [:ptereload_req_pte_latch, :dout] => :ptereload_req_pte_q

  instance :tlb_delayed_act_latch, TriRlmregP88
  port :vdd => [:tlb_delayed_act_latch, :vd]
  port :gnd => [:tlb_delayed_act_latch, :gd]
  port :clk => [:tlb_delayed_act_latch, :clk]
  port :rst => [:tlb_delayed_act_latch, :rst]
  port :tiup => [:tlb_delayed_act_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_delayed_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_delayed_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_delayed_act_latch, :d_mode]
  port :pc_sg_0 => [:tlb_delayed_act_latch, :sg]
  port :tlb_delayed_act_latch_delay_lclkr => [:tlb_delayed_act_latch, :delay_lclkr]
  port :tlb_delayed_act_latch_mpw1_b => [:tlb_delayed_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_delayed_act_latch, :mpw2_b]
  port :tlb_delayed_act_latch_scin => [:tlb_delayed_act_latch, :scin]
  port :tlb_delayed_act_d => [:tlb_delayed_act_latch, :din]
  port [:tlb_delayed_act_latch, :scout] => :tlb_delayed_act_latch_scout
  port [:tlb_delayed_act_latch, :dout] => :tlb_delayed_act_q

  instance :tlb_ctl_spare_latch, TriRlmregP26
  port :vdd => [:tlb_ctl_spare_latch, :vd]
  port :gnd => [:tlb_ctl_spare_latch, :gd]
  port :clk => [:tlb_ctl_spare_latch, :clk]
  port :rst => [:tlb_ctl_spare_latch, :rst]
  port :tiup => [:tlb_ctl_spare_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_ctl_spare_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_ctl_spare_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_ctl_spare_latch, :d_mode]
  port :pc_sg_0 => [:tlb_ctl_spare_latch, :sg]
  port :tlb_ctl_spare_latch_delay_lclkr => [:tlb_ctl_spare_latch, :delay_lclkr]
  port :tlb_ctl_spare_latch_mpw1_b => [:tlb_ctl_spare_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_ctl_spare_latch, :mpw2_b]
  port :tlb_ctl_spare_latch_scin => [:tlb_ctl_spare_latch, :scin]
  port :tlb_ctl_spare_q => [:tlb_ctl_spare_latch, :din]
  port [:tlb_ctl_spare_latch, :scout] => :tlb_ctl_spare_latch_scout
  port [:tlb_ctl_spare_latch, :dout] => :tlb_ctl_spare_q

  instance :tlb_resv0_tag1_match_latch, TriRegk89
  port :vdd => [:tlb_resv0_tag1_match_latch, :vd]
  port :gnd => [:tlb_resv0_tag1_match_latch, :gd]
  port :clk => [:tlb_resv0_tag1_match_latch, :clk]
  port :rst => [:tlb_resv0_tag1_match_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_resv0_tag1_match_latch, :act]
  port :pc_func_slp_nsl_force => [:tlb_resv0_tag1_match_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:tlb_resv0_tag1_match_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv0_tag1_match_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv0_tag1_match_latch, :sg]
  port :tlb_resv0_tag1_match_latch_delay_lclkr => [:tlb_resv0_tag1_match_latch, :delay_lclkr]
  port :tlb_resv0_tag1_match_latch_mpw1_b => [:tlb_resv0_tag1_match_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv0_tag1_match_latch, :mpw2_b]
  port :tlb_resv0_tag1_match_latch_scin => [:tlb_resv0_tag1_match_latch, :scin]
  port :tlb_resv0_tag1_match_latch_din => [:tlb_resv0_tag1_match_latch, :din]
  port [:tlb_resv0_tag1_match_latch, :scout] => :tlb_resv0_tag1_match_latch_scout
  port [:tlb_resv0_tag1_match_latch, :dout] => :tlb_resv0_tag1_match_latch_dout

  instance :tlb_resv1_tag1_match_latch, TriRegk89
  port :vdd => [:tlb_resv1_tag1_match_latch, :vd]
  port :gnd => [:tlb_resv1_tag1_match_latch, :gd]
  port :clk => [:tlb_resv1_tag1_match_latch, :clk]
  port :rst => [:tlb_resv1_tag1_match_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_resv1_tag1_match_latch, :act]
  port :pc_func_slp_nsl_force => [:tlb_resv1_tag1_match_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:tlb_resv1_tag1_match_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_resv1_tag1_match_latch, :d_mode]
  port :pc_sg_0 => [:tlb_resv1_tag1_match_latch, :sg]
  port :tlb_resv1_tag1_match_latch_delay_lclkr => [:tlb_resv1_tag1_match_latch, :delay_lclkr]
  port :tlb_resv1_tag1_match_latch_mpw1_b => [:tlb_resv1_tag1_match_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_resv1_tag1_match_latch, :mpw2_b]
  port :tlb_resv1_tag1_match_latch_scin => [:tlb_resv1_tag1_match_latch, :scin]
  port :tlb_resv1_tag1_match_latch_din => [:tlb_resv1_tag1_match_latch, :din]
  port [:tlb_resv1_tag1_match_latch, :scout] => :tlb_resv1_tag1_match_latch_scout
  port [:tlb_resv1_tag1_match_latch, :dout] => :tlb_resv1_tag1_match_latch_dout

  instance :perv_2to1_reg, TriPlat62
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat62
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
    tlb_ctl_quiesce_b <= (((~tlb_seq_idle_sig) & (~tlb_seq_snoop_inprogress)).replicate(2) & tlb_tag0_q[47..46])
    tlb_ctl_quiesce <= (~tlb_ctl_quiesce_b)
    xu_ex1_flush_d <= xu_rf1_flush
    ex1_valid_d <= (xu_mm_rf1_val & (~xu_rf1_flush))
    ex1_ttype_d <= cat(
      xu_mm_rf1_is_tlbre, xu_mm_rf1_is_tlbwe, xu_mm_rf1_is_tlbsx, xu_mm_rf1_is_tlbsxr,
      xu_mm_rf1_is_tlbsrx
    )
    ex1_itag_d <= xu_mm_rf1_itag
    ex1_pid_d <= ((pid0 & xu_mm_rf1_val[1].replicate(14)) | (pid1 & xu_mm_rf1_val[0].replicate(14)))
    ex1_mas0_atsel <= ((mas0_0_atsel & ex1_valid_q[1]) | (mas0_1_atsel & ex1_valid_q[0]))
    ex1_mas0_esel <= ((mas0_0_esel & ex1_valid_q[1].replicate(3)) | (mas0_1_esel & ex1_valid_q[0].replicate(3)))
    ex1_mas0_hes <= ((mas0_0_hes & ex1_valid_q[1]) | (mas0_1_hes & ex1_valid_q[0]))
    ex1_mas0_wq <= ((mas0_0_wq & ex1_valid_q[1].replicate(2)) | (mas0_1_wq & ex1_valid_q[0].replicate(2)))
    ex1_mas1_tid <= ((mas1_0_tid & ex1_valid_q[1].replicate(14)) | (mas1_1_tid & ex1_valid_q[0].replicate(14)))
    ex1_mas1_ts <= ((mas1_0_ts & ex1_valid_q[1]) | (mas1_1_ts & ex1_valid_q[0]))
    ex1_mas1_tsize <= ((mas1_0_tsize & ex1_valid_q[1].replicate(4)) | (mas1_1_tsize & ex1_valid_q[0].replicate(4)))
    ex1_mas1_ind <= ((mas1_0_ind & ex1_valid_q[1]) | (mas1_1_ind & ex1_valid_q[0]))
    ex1_mas1_v <= ((mas1_0_v & ex1_valid_q[1]) | (mas1_1_v & ex1_valid_q[0]))
    ex1_mas1_iprot <= ((mas1_0_iprot & ex1_valid_q[1]) | (mas1_1_iprot & ex1_valid_q[0]))
    ex1_mas2_epn <= ((mas2_0_epn & ex1_valid_q[1].replicate(52)) | (mas2_1_epn & ex1_valid_q[0].replicate(52)))
    ex1_mas8_tgs <= ((mas8_0_tgs & ex1_valid_q[1]) | (mas8_1_tgs & ex1_valid_q[0]))
    ex1_mas8_tlpid <= ((mas8_0_tlpid & ex1_valid_q[1].replicate(8)) | (mas8_1_tlpid & ex1_valid_q[0].replicate(8)))
    ex1_mmucr3_class <= ((mmucr3_0[9..8] & ex1_valid_q[1].replicate(2)) | (mmucr3_1[9..8] & ex1_valid_q[0].replicate(2)))
    ex2_mas0_atsel <= ((mas0_0_atsel & ex2_valid_q[1]) | (mas0_1_atsel & ex2_valid_q[0]))
    ex2_mas0_esel <= ((mas0_0_esel & ex2_valid_q[1].replicate(3)) | (mas0_1_esel & ex2_valid_q[0].replicate(3)))
    ex2_mas0_hes <= ((mas0_0_hes & ex2_valid_q[1]) | (mas0_1_hes & ex2_valid_q[0]))
    ex2_mas0_wq <= ((mas0_0_wq & ex2_valid_q[1].replicate(2)) | (mas0_1_wq & ex2_valid_q[0].replicate(2)))
    ex2_mas1_ind <= ((mas1_0_ind & ex2_valid_q[1]) | (mas1_1_ind & ex2_valid_q[0]))
    ex2_mas1_tid <= ((mas1_0_tid & ex2_valid_q[1].replicate(14)) | (mas1_1_tid & ex2_valid_q[0].replicate(14)))
    ex2_mas5_1_state <= ((cat(ex2_state_q[4], mas5_0_sgs, mas1_0_ts, ex2_state_q[1]) & ex2_valid_q[1].replicate(4)) | (cat(ex2_state_q[4], mas5_1_sgs, mas1_1_ts, ex2_state_q[1]) & ex2_valid_q[0].replicate(4)))
    ex2_mas5_6_state <= ((cat(ex2_state_q[4], mas5_0_sgs, mas6_0_sas, ex2_state_q[1]) & ex2_valid_q[1].replicate(4)) | (cat(ex2_state_q[4], mas5_1_sgs, mas6_1_sas, ex2_state_q[1]) & ex2_valid_q[0].replicate(4)))
    ex2_mas5_slpid <= ((mas5_0_slpid & ex2_valid_q[1].replicate(8)) | (mas5_1_slpid & ex2_valid_q[0].replicate(8)))
    ex2_mas6_spid <= ((mas6_0_spid & ex2_valid_q[1].replicate(14)) | (mas6_1_spid & ex2_valid_q[0].replicate(14)))
    ex2_mas6_sind <= ((mas6_0_sind & ex2_valid_q[1]) | (mas6_1_sind & ex2_valid_q[0]))
    ex2_itag_d <= ex1_itag_q
    ex2_valid_d <= (ex1_valid_q & (~xu_ex1_flush))
    ex2_flush_d <= mux((reduce_or(ex1_ttype_q) == lit(1, width: 1)), (ex1_valid_q & xu_ex1_flush), lit(0, width: 2))
    _ex2_flush_req_d_1 = (((ex1_ttype_q[4..3] != lit(0, width: 2)) & (read_req_taken_sig == lit(0, width: 1))) & (write_req_taken_sig == lit(0, width: 1)))
    ex2_flush_req_d <= mux(_ex2_flush_req_d_1, (ex1_valid_q & (~xu_ex1_flush)), lit(0, width: 2))
    ex2_ttype_d <= ex1_ttype_q
    ex2_state_d <= ex1_state_q
    ex2_pid_d <= ex1_pid_q
    _ex2_flush_req_local_2 = (((ex2_ttype_q[2..0] != lit(0, width: 3)) & (search_req_taken_sig == lit(0, width: 1))) & (searchresv_req_taken_sig == lit(0, width: 1)))
    ex2_flush_req_local <= mux(_ex2_flush_req_local_2, ex2_valid_q, lit(0, width: 2))
    ex2_hv_state <= ((~ex2_state_q[4]) & (~ex2_state_q[3]))
    ex6_hv_state <= ((~ex6_state_q[4]) & (~ex6_state_q[3]))
    ex6_priv_state <= (~ex6_state_q[4])
    ex6_dgtmi_state <= reduce_or((ex6_valid_q & xu_mm_epcr_dgtmi))
    ex3_valid_d <= (((ex2_valid_q & (~xu_ex2_flush)) & (~ex2_flush_req_q)) & (~ex2_flush_req_local))
    ex3_flush_d <= mux((reduce_or(ex2_ttype_q) == lit(1, width: 1)), ((((ex2_valid_q & xu_ex2_flush) | ex2_flush_q) | ex2_flush_req_q) | ex2_flush_req_local), lit(0, width: 2))
    ex3_ttype_d <= ex2_ttype_q
    ex3_state_d <= ex2_state_q
    ex3_pid_d <= ex2_pid_q
    tlb_ctl_ex3_valid <= ex3_valid_q
    tlb_ctl_ex3_ttype <= ex3_ttype_q
    tlb_ctl_ex3_hv_state <= ((~ex3_state_q[4]) & (~ex3_state_q[3]))
    ex4_valid_d <= (ex3_valid_q & (~xu_ex3_flush))
    ex4_flush_d <= mux((reduce_or(ex3_ttype_q) == lit(1, width: 1)), ((ex3_valid_q & xu_ex3_flush) | ex3_flush_q), lit(0, width: 2))
    ex4_ttype_d <= ex3_ttype_q
    ex4_state_d <= ex3_state_q
    ex4_pid_d <= ex3_pid_q
    ex5_valid_d <= (ex4_valid_q & (~xu_ex4_flush))
    ex5_flush_d <= mux((reduce_or(ex4_ttype_q) == lit(1, width: 1)), ((ex4_valid_q & xu_ex4_flush) | ex4_flush_q), lit(0, width: 2))
    ex5_ttype_d <= ex4_ttype_q
    ex5_state_d <= ex4_state_q
    ex5_pid_d <= ex4_pid_q
    _ex6_valid_d_3 = (((tlb_seq_read_done_sig == lit(1, width: 1)) | (tlb_seq_write_done_sig == lit(1, width: 1))) | (tlb_seq_search_done_sig == lit(1, width: 1)))
    _ex6_valid_d_4 = mux(((reduce_or(ex6_valid_q) == lit(0, width: 1)) & (reduce_or(ex5_ttype_q) == lit(1, width: 1))), (ex5_valid_q & (~xu_ex5_flush)), ex6_valid_q)
    ex6_valid_d <= mux((_ex6_valid_d_3 | (tlb_seq_searchresv_done_sig == lit(1, width: 1))), lit(0, width: 2), _ex6_valid_d_4)
    ex6_flush_d <= mux((reduce_or(ex5_ttype_q) == lit(1, width: 1)), ((ex5_valid_q & xu_ex5_flush) | ex5_flush_q), lit(0, width: 2))
    ex6_ttype_d <= mux((reduce_or(ex6_valid_q) == lit(0, width: 1)), ex5_ttype_q, ex6_ttype_q)
    ex6_state_d <= mux((reduce_or(ex6_valid_q) == lit(0, width: 1)), ex5_state_q, ex6_state_q)
    ex6_pid_d <= mux((reduce_or(ex6_valid_q) == lit(0, width: 1)), ex5_pid_q, ex6_pid_q)
    tlb_ctl_barrier_done <= mux((_ex6_valid_d_3 | (tlb_seq_searchresv_done_sig == lit(1, width: 1))), ex6_valid_q, lit(0, width: 2))
    tlb_ctl_ord_type <= cat(ex6_ttype_q[4..3], reduce_or(ex6_ttype_q[2..0]))
    tlb_set_resv0 <= (((ex6_valid_q[1] == lit(1, width: 1)) & (ex6_ttype_q[0] == lit(1, width: 1))) & (tlb_seq_set_resv == lit(1, width: 1)))
    tlb_set_resv1 <= (((ex6_valid_q[0] == lit(1, width: 1)) & (ex6_ttype_q[0] == lit(1, width: 1))) & (tlb_seq_set_resv == lit(1, width: 1)))
    tlb_resv_valid_vec <= cat(tlb_resv0_valid_q, tlb_resv1_valid_q)
    tlb_resv_match_vec <= tlb_resv_match_vec_q
    tlb_resv0_valid_d <= mux(((tlb_clr_resv_q[1] == lit(1, width: 1)) & (tlb_tag5_except[1] == lit(0, width: 1))), lit(0, width: 1), mux((tlb_set_resv0 == lit(1, width: 1)), ex6_valid_q[1], tlb_resv0_valid_q))
    tlb_resv0_epn_d <= mux((tlb_set_resv0 == lit(1, width: 1)), tlb_tag0_q[121..70], tlb_resv0_epn_q)
    tlb_resv0_pid_d <= mux((tlb_set_resv0 == lit(1, width: 1)), mas1_0_tid, tlb_resv0_pid_q)
    tlb_resv0_lpid_d <= mux((tlb_set_resv0 == lit(1, width: 1)), mas5_0_slpid, tlb_resv0_lpid_q)
    tlb_resv0_as_d <= mux((tlb_set_resv0 == lit(1, width: 1)), mas1_0_ts, tlb_resv0_as_q)
    tlb_resv0_gs_d <= mux((tlb_set_resv0 == lit(1, width: 1)), mas5_0_sgs, tlb_resv0_gs_q)
    tlb_resv0_ind_d <= mux((tlb_set_resv0 == lit(1, width: 1)), mas1_0_ind, tlb_resv0_ind_q)
    tlb_resv0_class_d <= mux((tlb_set_resv0 == lit(1, width: 1)), mmucr3_0[9..8], tlb_resv0_class_q)
    tlb_resv0_tag0_lpid_match <= (tlb_tag0_q[31..24] == tlb_resv0_lpid_q)
    tlb_resv0_tag0_pid_match <= (tlb_tag0_q[69..56] == tlb_resv0_pid_q)
    tlb_resv0_tag0_gs_snoop_match <= (tlb_tag0_q[50] == tlb_resv0_gs_q)
    tlb_resv0_tag0_as_snoop_match <= (tlb_tag0_q[49] == tlb_resv0_as_q)
    tlb_resv0_tag0_gs_tlbwe_match <= (tlb_tag0_q[14] == tlb_resv0_gs_q)
    tlb_resv0_tag0_as_tlbwe_match <= (tlb_tag0_q[13] == tlb_resv0_as_q)
    tlb_resv0_tag0_ind_match <= (tlb_tag0_q[23] == tlb_resv0_ind_q)
    tlb_resv0_tag0_class_match <= (tlb_tag0_q[53..52] == tlb_resv0_class_q)
    _tlb_resv0_tag0_epn_loc_match_5 = (((tlb_tag0_q[121..70] == tlb_resv0_epn_q) & (tlb_tag0_q[43..40] == lit(1, width: 4))) | ((tlb_tag0_q[121..74] == tlb_resv0_epn_q[51..4]) & (tlb_tag0_q[43..40] == lit(3, width: 4))))
    _tlb_resv0_tag0_epn_loc_match_6 = (_tlb_resv0_tag0_epn_loc_match_5 | ((tlb_tag0_q[121..78] == tlb_resv0_epn_q[51..8]) & (tlb_tag0_q[43..40] == lit(5, width: 4))))
    _tlb_resv0_tag0_epn_loc_match_7 = (_tlb_resv0_tag0_epn_loc_match_6 | ((tlb_tag0_q[121..82] == tlb_resv0_epn_q[51..12]) & (tlb_tag0_q[43..40] == lit(7, width: 4))))
    _tlb_resv0_tag0_epn_loc_match_8 = (_tlb_resv0_tag0_epn_loc_match_7 | ((tlb_tag0_q[121..86] == tlb_resv0_epn_q[51..16]) & (tlb_tag0_q[43..40] == lit(9, width: 4))))
    tlb_resv0_tag0_epn_loc_match <= (_tlb_resv0_tag0_epn_loc_match_8 | ((tlb_tag0_q[121..88] == tlb_resv0_epn_q[51..18]) & (tlb_tag0_q[43..40] == lit(10, width: 4))))
    _tlb_resv0_tag0_epn_glob_match_9 = (((tlb_tag0_q[90..70] == tlb_resv0_epn_q[20..0]) & (tlb_tag0_q[43..40] == lit(1, width: 4))) | ((tlb_tag0_q[90..74] == tlb_resv0_epn_q[20..4]) & (tlb_tag0_q[43..40] == lit(3, width: 4))))
    _tlb_resv0_tag0_epn_glob_match_10 = (_tlb_resv0_tag0_epn_glob_match_9 | ((tlb_tag0_q[90..78] == tlb_resv0_epn_q[20..8]) & (tlb_tag0_q[43..40] == lit(5, width: 4))))
    _tlb_resv0_tag0_epn_glob_match_11 = (_tlb_resv0_tag0_epn_glob_match_10 | ((tlb_tag0_q[90..82] == tlb_resv0_epn_q[20..12]) & (tlb_tag0_q[43..40] == lit(7, width: 4))))
    _tlb_resv0_tag0_epn_glob_match_12 = (_tlb_resv0_tag0_epn_glob_match_11 | ((tlb_tag0_q[90..86] == tlb_resv0_epn_q[20..16]) & (tlb_tag0_q[43..40] == lit(9, width: 4))))
    tlb_resv0_tag0_epn_glob_match <= (_tlb_resv0_tag0_epn_glob_match_12 | ((tlb_tag0_q[90..88] == tlb_resv0_epn_q[20..18]) & (tlb_tag0_q[43..40] == lit(10, width: 4))))
    tlb_resv1_valid_d <= mux(((tlb_clr_resv_q[0] == lit(1, width: 1)) & (tlb_tag5_except[0] == lit(0, width: 1))), lit(0, width: 1), mux((tlb_set_resv1 == lit(1, width: 1)), ex6_valid_q[0], tlb_resv1_valid_q))
    tlb_resv1_epn_d <= mux((tlb_set_resv1 == lit(1, width: 1)), tlb_tag0_q[121..70], tlb_resv1_epn_q)
    tlb_resv1_pid_d <= mux((tlb_set_resv1 == lit(1, width: 1)), mas1_1_tid, tlb_resv1_pid_q)
    tlb_resv1_lpid_d <= mux((tlb_set_resv1 == lit(1, width: 1)), mas5_1_slpid, tlb_resv1_lpid_q)
    tlb_resv1_as_d <= mux((tlb_set_resv1 == lit(1, width: 1)), mas1_1_ts, tlb_resv1_as_q)
    tlb_resv1_gs_d <= mux((tlb_set_resv1 == lit(1, width: 1)), mas5_1_sgs, tlb_resv1_gs_q)
    tlb_resv1_ind_d <= mux((tlb_set_resv1 == lit(1, width: 1)), mas1_1_ind, tlb_resv1_ind_q)
    tlb_resv1_class_d <= mux((tlb_set_resv1 == lit(1, width: 1)), mmucr3_1[9..8], tlb_resv1_class_q)
    tlb_resv1_tag0_lpid_match <= (tlb_tag0_q[31..24] == tlb_resv1_lpid_q)
    tlb_resv1_tag0_pid_match <= (tlb_tag0_q[69..56] == tlb_resv1_pid_q)
    tlb_resv1_tag0_gs_snoop_match <= (tlb_tag0_q[50] == tlb_resv1_gs_q)
    tlb_resv1_tag0_as_snoop_match <= (tlb_tag0_q[49] == tlb_resv1_as_q)
    tlb_resv1_tag0_gs_tlbwe_match <= (tlb_tag0_q[14] == tlb_resv1_gs_q)
    tlb_resv1_tag0_as_tlbwe_match <= (tlb_tag0_q[13] == tlb_resv1_as_q)
    tlb_resv1_tag0_ind_match <= (tlb_tag0_q[23] == tlb_resv1_ind_q)
    tlb_resv1_tag0_class_match <= (tlb_tag0_q[53..52] == tlb_resv1_class_q)
    _tlb_resv1_tag0_epn_loc_match_13 = (((tlb_tag0_q[121..70] == tlb_resv1_epn_q) & (tlb_tag0_q[43..40] == lit(1, width: 4))) | ((tlb_tag0_q[121..74] == tlb_resv1_epn_q[51..4]) & (tlb_tag0_q[43..40] == lit(3, width: 4))))
    _tlb_resv1_tag0_epn_loc_match_14 = (_tlb_resv1_tag0_epn_loc_match_13 | ((tlb_tag0_q[121..78] == tlb_resv1_epn_q[51..8]) & (tlb_tag0_q[43..40] == lit(5, width: 4))))
    _tlb_resv1_tag0_epn_loc_match_15 = (_tlb_resv1_tag0_epn_loc_match_14 | ((tlb_tag0_q[121..82] == tlb_resv1_epn_q[51..12]) & (tlb_tag0_q[43..40] == lit(7, width: 4))))
    _tlb_resv1_tag0_epn_loc_match_16 = (_tlb_resv1_tag0_epn_loc_match_15 | ((tlb_tag0_q[121..86] == tlb_resv1_epn_q[51..16]) & (tlb_tag0_q[43..40] == lit(9, width: 4))))
    tlb_resv1_tag0_epn_loc_match <= (_tlb_resv1_tag0_epn_loc_match_16 | ((tlb_tag0_q[121..88] == tlb_resv1_epn_q[51..18]) & (tlb_tag0_q[43..40] == lit(10, width: 4))))
    _tlb_resv1_tag0_epn_glob_match_17 = (((tlb_tag0_q[90..70] == tlb_resv1_epn_q[20..0]) & (tlb_tag0_q[43..40] == lit(1, width: 4))) | ((tlb_tag0_q[90..74] == tlb_resv1_epn_q[20..4]) & (tlb_tag0_q[43..40] == lit(3, width: 4))))
    _tlb_resv1_tag0_epn_glob_match_18 = (_tlb_resv1_tag0_epn_glob_match_17 | ((tlb_tag0_q[90..78] == tlb_resv1_epn_q[20..8]) & (tlb_tag0_q[43..40] == lit(5, width: 4))))
    _tlb_resv1_tag0_epn_glob_match_19 = (_tlb_resv1_tag0_epn_glob_match_18 | ((tlb_tag0_q[90..82] == tlb_resv1_epn_q[20..12]) & (tlb_tag0_q[43..40] == lit(7, width: 4))))
    _tlb_resv1_tag0_epn_glob_match_20 = (_tlb_resv1_tag0_epn_glob_match_19 | ((tlb_tag0_q[90..86] == tlb_resv1_epn_q[20..16]) & (tlb_tag0_q[43..40] == lit(9, width: 4))))
    tlb_resv1_tag0_epn_glob_match <= (_tlb_resv1_tag0_epn_glob_match_20 | ((tlb_tag0_q[90..88] == tlb_resv1_epn_q[20..18]) & (tlb_tag0_q[43..40] == lit(10, width: 4))))
    tlb_tag0_tid_notzero <= reduce_or(tlb_tag0_q[69..56])
    tlb_tag0_hashed_addr <= case_expr(tlb_tag0_q[43..40], {
      10 => size_1G_hashed_addr,
      9 => size_256M_hashed_addr,
      7 => size_16M_hashed_addr,
      5 => size_1M_hashed_addr,
      3 => size_64K_hashed_addr
    }, default: size_4K_hashed_addr, width: 7)
    tlb_tag0_hashed_tid0_addr <= case_expr(tlb_tag0_q[43..40], {
      10 => size_1G_hashed_tid0_addr,
      9 => size_256M_hashed_tid0_addr,
      7 => size_16M_hashed_tid0_addr,
      5 => size_1M_hashed_tid0_addr,
      3 => size_64K_hashed_tid0_addr
    }, default: size_4K_hashed_tid0_addr, width: 7)
    tlb_hashed_addr1 <= case_expr(mmucr2[3..0], {
      10 => size_1G_hashed_addr,
      7 => size_16M_hashed_addr,
      5 => size_1M_hashed_addr,
      3 => size_64K_hashed_addr
    }, default: size_4K_hashed_addr, width: 7)
    tlb_hashed_tid0_addr1 <= case_expr(mmucr2[3..0], {
      10 => size_1G_hashed_tid0_addr,
      7 => size_16M_hashed_tid0_addr,
      5 => size_1M_hashed_tid0_addr,
      3 => size_64K_hashed_tid0_addr
    }, default: size_4K_hashed_tid0_addr, width: 7)
    tlb_hashed_addr2 <= case_expr(mmucr2[7..4], {
      10 => size_1G_hashed_addr,
      7 => size_16M_hashed_addr,
      5 => size_1M_hashed_addr,
      3 => size_64K_hashed_addr
    }, default: size_4K_hashed_addr, width: 7)
    tlb_hashed_tid0_addr2 <= case_expr(mmucr2[7..4], {
      10 => size_1G_hashed_tid0_addr,
      7 => size_16M_hashed_tid0_addr,
      5 => size_1M_hashed_tid0_addr,
      3 => size_64K_hashed_tid0_addr
    }, default: size_4K_hashed_tid0_addr, width: 7)
    tlb_hashed_addr3 <= case_expr(mmucr2[11..8], {
      10 => size_1G_hashed_addr,
      7 => size_16M_hashed_addr,
      5 => size_1M_hashed_addr,
      3 => size_64K_hashed_addr
    }, default: size_4K_hashed_addr, width: 7)
    tlb_hashed_tid0_addr3 <= case_expr(mmucr2[11..8], {
      10 => size_1G_hashed_tid0_addr,
      7 => size_16M_hashed_tid0_addr,
      5 => size_1M_hashed_tid0_addr,
      3 => size_64K_hashed_tid0_addr
    }, default: size_4K_hashed_tid0_addr, width: 7)
    tlb_hashed_addr4 <= case_expr(mmucr2[15..12], {
      10 => size_1G_hashed_addr,
      7 => size_16M_hashed_addr,
      5 => size_1M_hashed_addr,
      3 => size_64K_hashed_addr
    }, default: size_4K_hashed_addr, width: 7)
    tlb_hashed_tid0_addr4 <= case_expr(mmucr2[15..12], {
      10 => size_1G_hashed_tid0_addr,
      7 => size_16M_hashed_tid0_addr,
      5 => size_1M_hashed_tid0_addr,
      3 => size_64K_hashed_tid0_addr
    }, default: size_4K_hashed_tid0_addr, width: 7)
    tlb_hashed_addr5 <= case_expr(mmucr2[19..16], {
      10 => size_1G_hashed_addr,
      7 => size_16M_hashed_addr,
      5 => size_1M_hashed_addr,
      3 => size_64K_hashed_addr
    }, default: size_4K_hashed_addr, width: 7)
    tlb_hashed_tid0_addr5 <= case_expr(mmucr2[19..16], {
      10 => size_1G_hashed_tid0_addr,
      7 => size_16M_hashed_tid0_addr,
      5 => size_1M_hashed_tid0_addr,
      3 => size_64K_hashed_tid0_addr
    }, default: size_4K_hashed_tid0_addr, width: 7)
    pgsize1_valid <= reduce_or(mmucr2[3..0])
    pgsize2_valid <= reduce_or(mmucr2[7..4])
    pgsize3_valid <= reduce_or(mmucr2[11..8])
    pgsize4_valid <= reduce_or(mmucr2[15..12])
    pgsize5_valid <= reduce_or(mmucr2[19..16])
    pgsize1_tid0_valid <= reduce_or(mmucr2[3..0])
    pgsize2_tid0_valid <= reduce_or(mmucr2[7..4])
    pgsize3_tid0_valid <= reduce_or(mmucr2[11..8])
    pgsize4_tid0_valid <= reduce_or(mmucr2[15..12])
    pgsize5_tid0_valid <= reduce_or(mmucr2[19..16])
    _pgsize_qty_21 = (((pgsize5_valid == lit(1, width: 1)) & (pgsize4_valid == lit(1, width: 1))) & (pgsize3_valid == lit(1, width: 1)))
    _pgsize_qty_22 = (((pgsize4_valid == lit(1, width: 1)) & (pgsize3_valid == lit(1, width: 1))) & (pgsize2_valid == lit(1, width: 1)))
    _pgsize_qty_23 = (((pgsize3_valid == lit(1, width: 1)) & (pgsize2_valid == lit(1, width: 1))) & (pgsize1_valid == lit(1, width: 1)))
    _pgsize_qty_24 = mux(((pgsize2_valid == lit(1, width: 1)) & (pgsize1_valid == lit(1, width: 1))), lit(2, width: 3), mux((pgsize1_valid == lit(1, width: 1)), lit(1, width: 3), lit(0, width: 3)))
    _pgsize_qty_25 = mux((_pgsize_qty_22 & (pgsize1_valid == lit(1, width: 1))), lit(4, width: 3), mux(_pgsize_qty_23, lit(3, width: 3), _pgsize_qty_24))
    pgsize_qty <= mux(((_pgsize_qty_21 & (pgsize2_valid == lit(1, width: 1))) & (pgsize1_valid == lit(1, width: 1))), lit(5, width: 3), _pgsize_qty_25)
    _pgsize_tid0_qty_26 = (((pgsize5_tid0_valid == lit(1, width: 1)) & (pgsize4_tid0_valid == lit(1, width: 1))) & (pgsize3_tid0_valid == lit(1, width: 1)))
    _pgsize_tid0_qty_27 = ((_pgsize_tid0_qty_26 & (pgsize2_tid0_valid == lit(1, width: 1))) & (pgsize1_tid0_valid == lit(1, width: 1)))
    _pgsize_tid0_qty_28 = (((pgsize4_tid0_valid == lit(1, width: 1)) & (pgsize3_tid0_valid == lit(1, width: 1))) & (pgsize2_tid0_valid == lit(1, width: 1)))
    _pgsize_tid0_qty_29 = (((pgsize3_tid0_valid == lit(1, width: 1)) & (pgsize2_tid0_valid == lit(1, width: 1))) & (pgsize1_tid0_valid == lit(1, width: 1)))
    _pgsize_tid0_qty_30 = mux(((pgsize2_tid0_valid == lit(1, width: 1)) & (pgsize1_tid0_valid == lit(1, width: 1))), lit(2, width: 3), mux((pgsize1_tid0_valid == lit(1, width: 1)), lit(1, width: 3), lit(0, width: 3)))
    _pgsize_tid0_qty_31 = mux((_pgsize_tid0_qty_28 & (pgsize1_tid0_valid == lit(1, width: 1))), lit(4, width: 3), mux(_pgsize_tid0_qty_29, lit(3, width: 3), _pgsize_tid0_qty_30))
    pgsize_tid0_qty <= mux(_pgsize_tid0_qty_27, lit(5, width: 3), _pgsize_tid0_qty_31)
    derat_taken_d <= mux((derat_req_taken_sig == lit(1, width: 1)), lit(1, width: 1), mux((ierat_req_taken_sig == lit(1, width: 1)), lit(0, width: 1), derat_taken_q))
    tlb_read_req <= ((reduce_or(ex1_valid_q) == lit(1, width: 1)) & (ex1_ttype_q[4] == lit(1, width: 1)))
    tlb_write_req <= ((reduce_or(ex1_valid_q) == lit(1, width: 1)) & (ex1_ttype_q[3] == lit(1, width: 1)))
    tlb_search_req <= ((reduce_or(ex2_valid_q) == lit(1, width: 1)) & (ex2_ttype_q[2..1] != lit(0, width: 2)))
    tlb_searchresv_req <= ((reduce_or(ex2_valid_q) == lit(1, width: 1)) & (ex2_ttype_q[0] == lit(1, width: 1)))
    tlb_seq_idle_sig <= (tlb_seq_q == lit(0, width: 6))
    tlbwe_back_inv_holdoff <= (tlbwe_back_inv_pending & mmucr1_tlbwe_binv)
    _tlb_seq_any_done_sig_32 = (((tlb_seq_ierat_done_sig | tlb_seq_derat_done_sig) | tlb_seq_snoop_done_sig) | tlb_seq_search_done_sig)
    _tlb_seq_any_done_sig_33 = (((_tlb_seq_any_done_sig_32 | tlb_seq_searchresv_done_sig) | tlb_seq_read_done_sig) | tlb_seq_write_done_sig)
    tlb_seq_any_done_sig <= (_tlb_seq_any_done_sig_33 | tlb_seq_ptereload_done_sig)
    _any_tlb_req_sig_34 = ((((snoop_val_q[1] | ptereload_req_valid) | tlb_seq_ierat_req) | tlb_seq_derat_req) | tlb_search_req)
    any_tlb_req_sig <= (((_any_tlb_req_sig_34 | tlb_searchresv_req) | tlb_write_req) | tlb_read_req)
    _any_req_taken_sig_35 = ((((ierat_req_taken_sig | derat_req_taken_sig) | snoop_req_taken_sig) | search_req_taken_sig) | searchresv_req_taken_sig)
    any_req_taken_sig <= (((_any_req_taken_sig_35 | read_req_taken_sig) | write_req_taken_sig) | ptereload_req_taken_sig)
    tlb_tag4_hit_or_parerr <= (tlb_tag4_cmp_hit | tlb_tag4_parerr)
    _tlb_seq_abort_36 = (((tlb_ctl_tag1_flush_sig | tlb_ctl_tag2_flush_sig) | tlb_ctl_tag3_flush_sig) | tlb_ctl_tag4_flush_sig)
    tlb_seq_abort <= reduce_or((tlb_tag0_q[47..46] & _tlb_seq_abort_36))
    tlb_seq_d <= (tlb_seq_next & (~tlb_seq_abort).replicate(6))
    _tlb_seq_addr_37 = mux((tlb_tag0_tid_notzero == lit(1, width: 1)), tlb_tag0_hashed_addr, tlb_tag0_hashed_tid0_addr)
    tlb_seq_addr <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 7),
      1 => tlb_hashed_addr1,
      3 => tlb_hashed_addr2,
      2 => tlb_hashed_addr3,
      6 => tlb_hashed_addr4,
      4 => tlb_hashed_addr5,
      5 => tlb_hashed_tid0_addr1,
      7 => tlb_hashed_tid0_addr2,
      8 => tlb_hashed_tid0_addr3,
      9 => tlb_hashed_tid0_addr4,
      11 => tlb_hashed_tid0_addr5,
      10 => size_1M_hashed_addr,
      14 => size_256M_hashed_addr,
      12 => size_1M_hashed_tid0_addr,
      13 => size_256M_hashed_tid0_addr,
      15 => lit(0, width: 7),
      16 => lit(0, width: 7),
      17 => lit(0, width: 7),
      19 => lit(0, width: 7),
      18 => _tlb_seq_addr_37,
      22 => lit(0, width: 7),
      20 => lit(0, width: 7),
      21 => lit(0, width: 7),
      23 => lit(0, width: 7),
      24 => _tlb_seq_addr_37
    }, default: lit(0, width: 7), width: 7)
    tlb_seq_pgsize <= case_expr(tlb_seq_q, {
      0 => mmucr2[3..0],
      1 => mmucr2[3..0],
      3 => mmucr2[7..4],
      2 => mmucr2[11..8],
      6 => mmucr2[15..12],
      4 => mmucr2[19..16],
      5 => mmucr2[3..0],
      7 => mmucr2[7..4],
      8 => mmucr2[11..8],
      9 => mmucr2[15..12],
      11 => mmucr2[19..16],
      10 => lit(5, width: 4),
      14 => lit(9, width: 4),
      12 => lit(5, width: 4),
      13 => lit(9, width: 4),
      15 => lit(0, width: 4),
      16 => lit(0, width: 4),
      17 => lit(0, width: 4),
      19 => lit(0, width: 4),
      18 => tlb_tag0_q[43..40],
      22 => lit(0, width: 4),
      20 => lit(0, width: 4),
      21 => lit(0, width: 4),
      23 => lit(0, width: 4),
      24 => tlb_tag0_q[43..40],
      25 => lit(0, width: 4),
      27 => lit(0, width: 4),
      26 => lit(0, width: 4),
      30 => lit(0, width: 4),
      28 => lit(0, width: 4),
      29 => lit(0, width: 4),
      31 => lit(0, width: 4),
      32 => lit(0, width: 4)
    }, default: mmucr2[3..0], width: 4)
    tlb_seq_ind <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(1, width: 1),
      14 => lit(1, width: 1),
      12 => lit(1, width: 1)
    }, default: (tlb_seq_q == lit(13, width: 6)), width: 1)
    tlb_seq_esel <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 3),
      1 => lit(1, width: 3),
      3 => lit(2, width: 3),
      2 => lit(3, width: 3),
      6 => lit(4, width: 3),
      4 => lit(5, width: 3),
      5 => lit(1, width: 3),
      7 => lit(2, width: 3),
      8 => lit(3, width: 3),
      9 => lit(4, width: 3),
      11 => lit(5, width: 3),
      10 => lit(1, width: 3),
      14 => lit(2, width: 3),
      12 => lit(1, width: 3),
      13 => lit(2, width: 3)
    }, default: lit(0, width: 3), width: 3)
    tlb_seq_is <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 2),
      1 => lit(0, width: 2),
      3 => lit(0, width: 2),
      2 => lit(0, width: 2),
      6 => lit(0, width: 2),
      4 => lit(0, width: 2),
      5 => lit(1, width: 2),
      7 => lit(1, width: 2),
      8 => lit(1, width: 2),
      9 => lit(1, width: 2),
      11 => lit(1, width: 2),
      10 => lit(2, width: 2),
      14 => lit(2, width: 2),
      12 => lit(3, width: 2),
      13 => lit(3, width: 2)
    }, default: lit(0, width: 2), width: 2)
    tlb_seq_tag0_addr_cap <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(1, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(1, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1)
    }, default: (tlb_seq_q == lit(24, width: 6)), width: 1)
    tlb_seq_addr_update <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(1, width: 1),
      3 => lit(1, width: 1),
      2 => lit(1, width: 1),
      6 => lit(1, width: 1),
      4 => lit(1, width: 1),
      5 => lit(1, width: 1),
      7 => lit(1, width: 1),
      8 => lit(1, width: 1),
      9 => lit(1, width: 1),
      11 => lit(1, width: 1),
      10 => lit(1, width: 1),
      14 => lit(1, width: 1),
      12 => lit(1, width: 1),
      13 => lit(1, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(1, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => (tlb_tag0_q[54..52] == lit(3, width: 3))
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_addr_clr <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => (~(tlb_tag0_q[54..52] == lit(3, width: 3)))
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_addr_incr <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => lit(0, width: 1),
      25 => (~(tlb_tag0_q[54..52] == lit(3, width: 3)))
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_lrat_enable <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => (tlb_tag0_q[33] | tlb_tag0_q[32])
    }, default: lit(0, width: 1), width: 1)
    _tlb_seq_endflag_38 = ((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (reduce_or(tlb_tag0_q[37..36]) == lit(1, width: 1)))
    _tlb_seq_endflag_39 = mux((pgsize2_tid0_valid == lit(1, width: 1)), lit(0, width: 1), (~((tlb0cfg_ind == lit(1, width: 1)) & (tlb_tag0_q[4] == lit(1, width: 1)))))
    _tlb_seq_endflag_40 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(0, width: 1), _tlb_seq_endflag_39)
    _tlb_seq_endflag_41 = mux((pgsize3_tid0_valid == lit(1, width: 1)), lit(0, width: 1), (~((tlb0cfg_ind == lit(1, width: 1)) & (tlb_tag0_q[4] == lit(1, width: 1)))))
    _tlb_seq_endflag_42 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(0, width: 1), _tlb_seq_endflag_41)
    _tlb_seq_endflag_43 = mux((pgsize4_tid0_valid == lit(1, width: 1)), lit(0, width: 1), (~((tlb0cfg_ind == lit(1, width: 1)) & (tlb_tag0_q[4] == lit(1, width: 1)))))
    _tlb_seq_endflag_44 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(0, width: 1), _tlb_seq_endflag_43)
    _tlb_seq_endflag_45 = mux((pgsize5_tid0_valid == lit(1, width: 1)), lit(0, width: 1), (~((tlb0cfg_ind == lit(1, width: 1)) & (tlb_tag0_q[4] == lit(1, width: 1)))))
    _tlb_seq_endflag_46 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(0, width: 1), _tlb_seq_endflag_45)
    _tlb_seq_endflag_47 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(0, width: 1), (~((tlb0cfg_ind == lit(1, width: 1)) & (tlb_tag0_q[4] == lit(1, width: 1)))))
    _tlb_seq_endflag_48 = mux(_tlb_seq_endflag_38, lit(0, width: 1), (~((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1)))))
    tlb_seq_endflag <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_endflag_40),
      7 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_endflag_42),
      8 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_endflag_44),
      9 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_endflag_46),
      11 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_endflag_47),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => _tlb_seq_endflag_48,
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => (tlb_tag0_q[54..52] == lit(3, width: 3)),
      25 => mux((tlb_tag0_q[54..52] == lit(3, width: 3)), lit(0, width: 1), tlb_addr_maxcntm1)
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_ierat_done_sig <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => lit(0, width: 1),
      25 => lit(0, width: 1),
      27 => lit(0, width: 1),
      26 => lit(0, width: 1),
      30 => lit(0, width: 1),
      28 => (tlb_tag0_q[38] & (~tlb_tag0_q[32])),
      29 => (tlb_tag0_q[38] & (~tlb_tag0_q[32])),
      31 => (tlb_tag0_q[38] & (~tlb_tag0_q[32]))
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_derat_done_sig <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => lit(0, width: 1),
      25 => lit(0, width: 1),
      27 => lit(0, width: 1),
      26 => lit(0, width: 1),
      30 => lit(0, width: 1),
      28 => (tlb_tag0_q[39] & (~tlb_tag0_q[32])),
      29 => (tlb_tag0_q[39] & (~tlb_tag0_q[32])),
      31 => (tlb_tag0_q[39] & (~tlb_tag0_q[32]))
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_snoop_done_sig <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => lit(0, width: 1),
      25 => lit(0, width: 1),
      27 => lit(0, width: 1),
      26 => lit(0, width: 1),
      30 => lit(0, width: 1),
      28 => lit(0, width: 1),
      29 => tlb_tag0_q[35],
      31 => tlb_tag0_q[35]
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_search_done_sig <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => lit(0, width: 1),
      25 => lit(0, width: 1),
      27 => lit(0, width: 1),
      26 => lit(0, width: 1),
      30 => lit(0, width: 1),
      28 => lit(0, width: 1),
      29 => tlb_tag0_q[37],
      31 => tlb_tag0_q[37]
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_searchresv_done_sig <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => lit(0, width: 1),
      25 => lit(0, width: 1),
      27 => lit(0, width: 1),
      26 => lit(0, width: 1),
      30 => lit(0, width: 1),
      28 => lit(0, width: 1),
      29 => tlb_tag0_q[36],
      31 => tlb_tag0_q[36]
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_read_done_sig <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => tlb_tag0_q[34]
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_write_done_sig <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => tlb_tag0_q[33]
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_ptereload_done_sig <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => tlb_tag0_q[32]
    }, default: lit(0, width: 1), width: 1)
    _tlb_seq_lru_rd_act_49 = (((tlb_seq_ierat_req == lit(1, width: 1)) & (tlb_cmp_erat_dup_wait[1] == lit(0, width: 1))) & (tlb_cmp_erat_dup_wait[0] == lit(0, width: 1)))
    _tlb_seq_lru_rd_act_50 = (_tlb_seq_lru_rd_act_49 & ((derat_taken_q == lit(1, width: 1)) | (tlb_seq_derat_req == lit(0, width: 1))))
    _tlb_seq_lru_rd_act_51 = (((tlb_seq_derat_req == lit(1, width: 1)) & (tlb_cmp_erat_dup_wait[1] == lit(0, width: 1))) & (tlb_cmp_erat_dup_wait[0] == lit(0, width: 1)))
    _tlb_seq_lru_rd_act_52 = mux(((tlb_write_req == lit(1, width: 1)) & (tlbwe_back_inv_holdoff == lit(0, width: 1))), lit(1, width: 1), (tlb_read_req == lit(1, width: 1)))
    _tlb_seq_lru_rd_act_53 = mux((tlb_search_req == lit(1, width: 1)), lit(1, width: 1), mux((tlb_searchresv_req == lit(1, width: 1)), lit(1, width: 1), _tlb_seq_lru_rd_act_52))
    _tlb_seq_lru_rd_act_54 = mux(_tlb_seq_lru_rd_act_50, lit(1, width: 1), mux(_tlb_seq_lru_rd_act_51, lit(1, width: 1), _tlb_seq_lru_rd_act_53))
    _tlb_seq_lru_rd_act_55 = mux((snoop_val_q[1] == lit(1, width: 1)), lit(1, width: 1), mux((ptereload_req_valid == lit(1, width: 1)), lit(1, width: 1), _tlb_seq_lru_rd_act_54))
    _tlb_seq_lru_rd_act_56 = (((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(1, width: 1))) & (reduce_or(tlb_tag0_q[39..38]) == lit(1, width: 1)))
    _tlb_seq_lru_rd_act_57 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(0, width: 1), (~(_tlb_seq_lru_rd_act_56 & (tlb_tag0_q[32] == lit(0, width: 1)))))
    _tlb_seq_lru_rd_act_58 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(0, width: 1), (~((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(1, width: 1)))))
    tlb_seq_lru_rd_act <= case_expr(tlb_seq_q, {
      0 => _tlb_seq_lru_rd_act_55,
      1 => lit(1, width: 1),
      3 => lit(1, width: 1),
      2 => lit(1, width: 1),
      6 => lit(1, width: 1),
      4 => _tlb_seq_endflag_48,
      5 => _tlb_seq_endflag_48,
      7 => _tlb_seq_endflag_48,
      8 => _tlb_seq_endflag_48,
      9 => _tlb_seq_endflag_48,
      11 => _tlb_seq_endflag_48,
      10 => _tlb_seq_endflag_48,
      14 => _tlb_seq_endflag_48,
      12 => _tlb_seq_endflag_48,
      13 => _tlb_seq_endflag_48,
      15 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_lru_rd_act_57),
      16 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_lru_rd_act_58),
      17 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_lru_rd_act_58),
      19 => lit(0, width: 1),
      18 => lit(1, width: 1),
      22 => lit(1, width: 1),
      20 => lit(1, width: 1),
      21 => lit(1, width: 1),
      23 => lit(0, width: 1),
      24 => lit(1, width: 1)
    }, default: (tlb_seq_q == lit(25, width: 6)), width: 1)
    _tlb_seq_lru_wr_act_59 = mux(_tlb_seq_endflag_38, lit(0, width: 1), ((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))))
    _tlb_seq_lru_wr_act_60 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(1, width: 1), (_tlb_seq_lru_rd_act_56 & (tlb_tag0_q[32] == lit(0, width: 1))))
    _tlb_seq_lru_wr_act_61 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(1, width: 1), ((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(1, width: 1))))
    _tlb_seq_lru_wr_act_62 = mux(((tlb_tag0_q[54..52] != lit(3, width: 3)) & (tlb_tag1_q[12] == lit(0, width: 1))), lit(1, width: 1), ((tlb_tag0_q[54..52] != lit(3, width: 3)) & (tlb_tag1_q[12] == lit(1, width: 1))))
    tlb_seq_lru_wr_act <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => _tlb_seq_lru_wr_act_59,
      5 => _tlb_seq_lru_wr_act_59,
      7 => _tlb_seq_lru_wr_act_59,
      8 => _tlb_seq_lru_wr_act_59,
      9 => _tlb_seq_lru_wr_act_59,
      11 => _tlb_seq_lru_wr_act_59,
      10 => _tlb_seq_lru_wr_act_59,
      14 => _tlb_seq_lru_wr_act_59,
      12 => _tlb_seq_lru_wr_act_59,
      13 => _tlb_seq_lru_wr_act_59,
      15 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_lru_wr_act_60),
      16 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_lru_wr_act_61),
      17 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_lru_wr_act_61),
      19 => mux(_tlb_seq_endflag_38, lit(0, width: 1), _tlb_seq_lru_wr_act_61),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => (~(tlb_tag0_q[34] == lit(1, width: 1))),
      24 => lit(0, width: 1),
      25 => _tlb_seq_lru_wr_act_62,
      27 => lit(1, width: 1),
      26 => lit(1, width: 1),
      30 => lit(1, width: 1),
      28 => lit(1, width: 1),
      29 => lit(0, width: 1)
    }, default: (tlb_seq_q == lit(31, width: 6)), width: 1)
    _ierat_req_taken_sig_63 = mux((snoop_val_q[1] == lit(1, width: 1)), lit(0, width: 1), mux((ptereload_req_valid == lit(1, width: 1)), lit(0, width: 1), _tlb_seq_lru_rd_act_50))
    ierat_req_taken_sig <= mux((tlb_seq_q == lit(0, width: 6)), _ierat_req_taken_sig_63, lit(0, width: 1))
    _derat_req_taken_sig_64 = mux((ptereload_req_valid == lit(1, width: 1)), lit(0, width: 1), mux(_tlb_seq_lru_rd_act_50, lit(0, width: 1), _tlb_seq_lru_rd_act_51))
    derat_req_taken_sig <= mux((tlb_seq_q == lit(0, width: 6)), mux((snoop_val_q[1] == lit(1, width: 1)), lit(0, width: 1), _derat_req_taken_sig_64), lit(0, width: 1))
    _search_req_taken_sig_65 = mux(_tlb_seq_lru_rd_act_50, lit(0, width: 1), mux(_tlb_seq_lru_rd_act_51, lit(0, width: 1), (tlb_search_req == lit(1, width: 1))))
    _search_req_taken_sig_66 = mux((snoop_val_q[1] == lit(1, width: 1)), lit(0, width: 1), mux((ptereload_req_valid == lit(1, width: 1)), lit(0, width: 1), _search_req_taken_sig_65))
    search_req_taken_sig <= mux((tlb_seq_q == lit(0, width: 6)), _search_req_taken_sig_66, lit(0, width: 1))
    _searchresv_req_taken_sig_67 = mux((tlb_search_req == lit(1, width: 1)), lit(0, width: 1), (tlb_searchresv_req == lit(1, width: 1)))
    _searchresv_req_taken_sig_68 = mux(_tlb_seq_lru_rd_act_50, lit(0, width: 1), mux(_tlb_seq_lru_rd_act_51, lit(0, width: 1), _searchresv_req_taken_sig_67))
    _searchresv_req_taken_sig_69 = mux((snoop_val_q[1] == lit(1, width: 1)), lit(0, width: 1), mux((ptereload_req_valid == lit(1, width: 1)), lit(0, width: 1), _searchresv_req_taken_sig_68))
    searchresv_req_taken_sig <= mux((tlb_seq_q == lit(0, width: 6)), _searchresv_req_taken_sig_69, lit(0, width: 1))
    snoop_req_taken_sig <= mux((tlb_seq_q == lit(0, width: 6)), (snoop_val_q[1] == lit(1, width: 1)), lit(0, width: 1))
    _read_req_taken_sig_70 = mux(((tlb_write_req == lit(1, width: 1)) & (tlbwe_back_inv_holdoff == lit(0, width: 1))), lit(0, width: 1), (tlb_read_req == lit(1, width: 1)))
    _read_req_taken_sig_71 = mux((tlb_search_req == lit(1, width: 1)), lit(0, width: 1), mux((tlb_searchresv_req == lit(1, width: 1)), lit(0, width: 1), _read_req_taken_sig_70))
    _read_req_taken_sig_72 = mux(_tlb_seq_lru_rd_act_50, lit(0, width: 1), mux(_tlb_seq_lru_rd_act_51, lit(0, width: 1), _read_req_taken_sig_71))
    _read_req_taken_sig_73 = mux((snoop_val_q[1] == lit(1, width: 1)), lit(0, width: 1), mux((ptereload_req_valid == lit(1, width: 1)), lit(0, width: 1), _read_req_taken_sig_72))
    read_req_taken_sig <= mux((tlb_seq_q == lit(0, width: 6)), _read_req_taken_sig_73, lit(0, width: 1))
    _write_req_taken_sig_74 = mux((tlb_searchresv_req == lit(1, width: 1)), lit(0, width: 1), ((tlb_write_req == lit(1, width: 1)) & (tlbwe_back_inv_holdoff == lit(0, width: 1))))
    _write_req_taken_sig_75 = mux(_tlb_seq_lru_rd_act_51, lit(0, width: 1), mux((tlb_search_req == lit(1, width: 1)), lit(0, width: 1), _write_req_taken_sig_74))
    _write_req_taken_sig_76 = mux((ptereload_req_valid == lit(1, width: 1)), lit(0, width: 1), mux(_tlb_seq_lru_rd_act_50, lit(0, width: 1), _write_req_taken_sig_75))
    write_req_taken_sig <= mux((tlb_seq_q == lit(0, width: 6)), mux((snoop_val_q[1] == lit(1, width: 1)), lit(0, width: 1), _write_req_taken_sig_76), lit(0, width: 1))
    _ptereload_req_taken_sig_77 = mux((snoop_val_q[1] == lit(1, width: 1)), lit(0, width: 1), (ptereload_req_valid == lit(1, width: 1)))
    ptereload_req_taken_sig <= mux((tlb_seq_q == lit(0, width: 6)), _ptereload_req_taken_sig_77, lit(0, width: 1))
    tlb_seq_set_resv <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => lit(0, width: 1),
      25 => lit(0, width: 1),
      27 => lit(0, width: 1),
      26 => lit(0, width: 1),
      30 => lit(0, width: 1),
      28 => lit(0, width: 1),
      29 => tlb_tag0_q[36],
      31 => tlb_tag0_q[36]
    }, default: lit(0, width: 1), width: 1)
    tlb_seq_snoop_resv <= case_expr(tlb_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1)
    }, default: (tlb_seq_q == lit(24, width: 6)), width: 1)
    tlb_seq_snoop_inprogress <= case_expr(tlb_seq_q, {
      0 => (snoop_val_q[1] == lit(1, width: 1)),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(0, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => lit(1, width: 1),
      25 => lit(1, width: 1),
      27 => lit(1, width: 1),
      26 => lit(1, width: 1),
      30 => lit(1, width: 1),
      28 => lit(0, width: 1),
      29 => tlb_tag0_q[35],
      31 => tlb_tag0_q[35]
    }, default: lit(0, width: 1), width: 1)
    _tlb_seq_next_78 = mux(((tlb_write_req == lit(1, width: 1)) & (tlbwe_back_inv_holdoff == lit(0, width: 1))), lit(18, width: 6), mux((tlb_read_req == lit(1, width: 1)), lit(18, width: 6), lit(0, width: 6)))
    _tlb_seq_next_79 = mux((tlb_search_req == lit(1, width: 1)), lit(1, width: 6), mux((tlb_searchresv_req == lit(1, width: 1)), lit(1, width: 6), _tlb_seq_next_78))
    _tlb_seq_next_80 = mux(_tlb_seq_lru_rd_act_50, lit(1, width: 6), mux(_tlb_seq_lru_rd_act_51, lit(1, width: 6), _tlb_seq_next_79))
    _tlb_seq_next_81 = mux((snoop_val_q[1] == lit(1, width: 1)), lit(24, width: 6), mux((ptereload_req_valid == lit(1, width: 1)), lit(18, width: 6), _tlb_seq_next_80))
    _tlb_seq_next_82 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), lit(5, width: 6))
    _tlb_seq_next_83 = mux(((tlb0cfg_ind == lit(1, width: 1)) & (tlb_tag0_q[4] == lit(1, width: 1))), lit(10, width: 6), lit(15, width: 6))
    _tlb_seq_next_84 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), mux((pgsize2_tid0_valid == lit(1, width: 1)), lit(7, width: 6), _tlb_seq_next_83))
    _tlb_seq_next_85 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), mux((pgsize3_tid0_valid == lit(1, width: 1)), lit(8, width: 6), _tlb_seq_next_83))
    _tlb_seq_next_86 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), mux((pgsize4_tid0_valid == lit(1, width: 1)), lit(9, width: 6), _tlb_seq_next_83))
    _tlb_seq_next_87 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), mux((pgsize5_tid0_valid == lit(1, width: 1)), lit(11, width: 6), _tlb_seq_next_83))
    _tlb_seq_next_88 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), _tlb_seq_next_83)
    _tlb_seq_next_89 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), lit(14, width: 6))
    _tlb_seq_next_90 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), lit(12, width: 6))
    _tlb_seq_next_91 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), lit(13, width: 6))
    _tlb_seq_next_92 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), lit(15, width: 6))
    _tlb_seq_next_93 = mux((_tlb_seq_lru_rd_act_56 & (tlb_tag0_q[32] == lit(0, width: 1))), lit(28, width: 6), lit(16, width: 6))
    _tlb_seq_next_94 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), _tlb_seq_next_93)
    _tlb_seq_next_95 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(1, width: 1))), lit(28, width: 6), lit(17, width: 6))
    _tlb_seq_next_96 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), _tlb_seq_next_95)
    _tlb_seq_next_97 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(1, width: 1))), lit(28, width: 6), lit(19, width: 6))
    _tlb_seq_next_98 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), _tlb_seq_next_97)
    _tlb_seq_next_99 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(1, width: 1))), lit(28, width: 6), lit(29, width: 6))
    _tlb_seq_next_100 = mux(((tlb_tag4_hit_or_parerr == lit(1, width: 1)) & (tlb_tag4_way_ind == lit(0, width: 1))), lit(31, width: 6), _tlb_seq_next_99)
    _tlb_seq_next_101 = mux(((tlb_tag0_q[54..52] != lit(3, width: 3)) & (tlb_tag1_q[12] == lit(0, width: 1))), lit(25, width: 6), lit(27, width: 6))
    _tlb_seq_next_102 = (((tlb_tag0_q[38] == lit(1, width: 1)) | (tlb_tag0_q[39] == lit(1, width: 1))) | (tlb_tag0_q[32] == lit(1, width: 1)))
    tlb_seq_next <= case_expr(tlb_seq_q, {
      0 => _tlb_seq_next_81,
      1 => mux((pgsize2_valid == lit(1, width: 1)), lit(3, width: 6), lit(5, width: 6)),
      3 => mux((pgsize3_valid == lit(1, width: 1)), lit(2, width: 6), lit(5, width: 6)),
      2 => mux((pgsize4_valid == lit(1, width: 1)), lit(6, width: 6), lit(5, width: 6)),
      6 => mux((pgsize5_valid == lit(1, width: 1)), lit(4, width: 6), lit(5, width: 6)),
      4 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_82),
      5 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_84),
      7 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_85),
      8 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_86),
      9 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_87),
      11 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_88),
      10 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_89),
      14 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_90),
      12 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_91),
      13 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_92),
      15 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_94),
      16 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_96),
      17 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_98),
      19 => mux(_tlb_seq_endflag_38, lit(29, width: 6), _tlb_seq_next_100),
      18 => lit(22, width: 6),
      22 => lit(20, width: 6),
      20 => lit(21, width: 6),
      21 => lit(23, width: 6),
      23 => mux((tlb_tag0_q[34] == lit(1, width: 1)), lit(0, width: 6), lit(31, width: 6)),
      24 => lit(25, width: 6),
      25 => _tlb_seq_next_101,
      27 => lit(26, width: 6),
      26 => lit(30, width: 6),
      30 => lit(31, width: 6),
      28 => lit(0, width: 6),
      29 => lit(0, width: 6),
      31 => mux(_tlb_seq_next_102, lit(32, width: 6), lit(0, width: 6))
    }, default: lit(0, width: 6), width: 6)
    ierat_req_taken <= ierat_req_taken_sig
    derat_req_taken <= derat_req_taken_sig
    tlb_seq_ierat_done <= tlb_seq_ierat_done_sig
    tlb_seq_derat_done <= tlb_seq_derat_done_sig
    ptereload_req_taken <= ptereload_req_taken_sig
    tlb_seq_idle <= tlb_seq_idle_sig
    tlb_snoop_ack <= snoop_val_q[0]
    snoop_attr_d <= mux((snoop_val_q[1] == lit(0, width: 1)), tlb_snoop_attr, snoop_attr_q)
    snoop_vpn_d <= mux((snoop_val_q[1] == lit(0, width: 1)), tlb_snoop_vpn, snoop_vpn_q)
    ptereload_req_pte_d <= mux((ptereload_req_taken_sig == lit(1, width: 1)), ptereload_req_pte, ptereload_req_pte_q)
    ptereload_req_pte_lat <= ptereload_req_pte_q
    _tlb_ctl_tag1_flush_sig_103 = mux(((tlb_tag0_q[37] == lit(1, width: 1)) | (tlb_tag0_q[36] == lit(1, width: 1))), ex4_flush_q, lit(0, width: 2))
    tlb_ctl_tag1_flush_sig <= mux(((tlb_tag0_q[34] == lit(1, width: 1)) | (tlb_tag0_q[33] == lit(1, width: 1))), ex3_flush_q, _tlb_ctl_tag1_flush_sig_103)
    _tlb_ctl_tag2_flush_sig_104 = mux(((tlb_tag0_q[37] == lit(1, width: 1)) | (tlb_tag0_q[36] == lit(1, width: 1))), ex5_flush_q, lit(0, width: 2))
    tlb_ctl_tag2_flush_sig <= mux(((tlb_tag0_q[34] == lit(1, width: 1)) | (tlb_tag0_q[33] == lit(1, width: 1))), ex4_flush_q, _tlb_ctl_tag2_flush_sig_104)
    _tlb_ctl_tag3_flush_sig_105 = mux(((tlb_tag0_q[37] == lit(1, width: 1)) | (tlb_tag0_q[36] == lit(1, width: 1))), ex6_flush_q, lit(0, width: 2))
    tlb_ctl_tag3_flush_sig <= mux(((tlb_tag0_q[34] == lit(1, width: 1)) | (tlb_tag0_q[33] == lit(1, width: 1))), ex5_flush_q, _tlb_ctl_tag3_flush_sig_105)
    tlb_ctl_tag4_flush_sig <= mux(((tlb_tag0_q[34] == lit(1, width: 1)) | (tlb_tag0_q[33] == lit(1, width: 1))), ex6_flush_q, lit(0, width: 2))
    tlb_ctl_any_tag_flush_sig <= reduce_or(_tlb_seq_abort_36)
    tlb_ctl_tag2_flush <= ((tlb_ctl_tag2_flush_sig | tlb_ctl_tag3_flush_sig) | tlb_ctl_tag4_flush_sig)
    tlb_ctl_tag3_flush <= (tlb_ctl_tag3_flush_sig | tlb_ctl_tag4_flush_sig)
    tlb_ctl_tag4_flush <= tlb_ctl_tag4_flush_sig
    tlb_tag0_epn <= tlb_tag0_q[121..70]
    tlb_tag0_thdid <= tlb_tag0_q[47..44]
    tlb_tag0_type <= tlb_tag0_q[39..32]
    tlb_tag0_lpid <= tlb_tag0_q[31..24]
    tlb_tag0_atsel <= tlb_tag0_q[22]
    tlb_tag0_size <= tlb_tag0_q[43..40]
    tlb_tag0_addr_cap <= tlb_seq_tag0_addr_cap
    tlb_tag0_nonspec <= tlb_tag0_q[4]
    _tlb_addr_d_106 = mux((tlb_seq_addr_incr == lit(1, width: 1)), tlb_addr_p1, mux((tlb_seq_addr_update == lit(1, width: 1)), tlb_seq_addr, tlb_addr_q))
    tlb_addr_d <= mux((reduce_or(tlb_tag4_parerr_write) == lit(1, width: 1)), tlb_addr4, mux((tlb_seq_addr_clr == lit(1, width: 1)), lit(0, width: 7), _tlb_addr_d_106))
    tlb_addr_p1 <= mux((tlb_addr_q == lit(127, width: 7)), lit(0, width: 7), (tlb_addr_q + lit(1, width: 7)).resize(7))
    tlb_addr_maxcntm1 <= (tlb_addr_q == lit(126, width: 7))
    tlb_tag1_pgsize_eq_16mb <= (tlb_tag1_q[43..40] == lit(7, width: 4))
    tlb_tag1_pgsize_gte_1mb <= ((tlb_tag1_q[43..40] == lit(5, width: 4)) | (tlb_tag1_q[43..40] == lit(7, width: 4)))
    tlb_tag1_pgsize_gte_64kb <= (((tlb_tag1_q[43..40] == lit(5, width: 4)) | (tlb_tag1_q[43..40] == lit(7, width: 4))) | (tlb_tag1_q[43..40] == lit(3, width: 4)))
    lru_rd_addr <= tlb_addr_q
    tlb_addr <= tlb_addr_q
    tlb_addr2_d <= tlb_addr_q
    tlb_tag2 <= tlb_tag2_q
    tlb_addr2 <= tlb_addr2_q
    tlb_write <= (tlb_write_q & (tlb_tag5_parerr_zeroize | (~reduce_or(tlb_tag5_except))).replicate(4))
    tlb_tag5_write <= (reduce_or(tlb_write_q) & (~reduce_or(tlb_tag5_except)))
    ex3_valid_32b <= reduce_or((ex3_valid_q & (~xu_mm_msr_cm)))
    _tlb_ctl_ex2_flush_req_107 = mux((reduce_or(ex2_flush_req_q) == lit(1, width: 1)), (ex2_valid_q & (~xu_ex2_flush)), lit(0, width: 2))
    tlb_ctl_ex2_flush_req <= mux(_ex2_flush_req_local_2, (ex2_valid_q & (~xu_ex2_flush)), _tlb_ctl_ex2_flush_req_107)
    tlb_ctl_ex2_itag <= ex2_itag_q
    tlb_ctl_ex2_illeg_instr <= (((ex2_tlbre_mas1_tsize_not_supp & ex2_valid_q) & (~xu_ex2_flush)) & ((ex2_ttype_q[4] & ex2_hv_state) & (~ex2_mas0_atsel)).replicate(2))
    _tlb_ctl_ex6_illeg_instr_108 = ((ex6_tlbwe_mas1_tsize_not_supp | ex6_tlbwe_mas0_lrat_bad_selects) | ex6_tlbwe_mas2_ind_bad_wimge)
    tlb_ctl_ex6_illeg_instr <= (((_tlb_ctl_ex6_illeg_instr_108 | ex6_tlbwe_mas3_ind_bad_spsize) & ex6_valid_q) & (ex6_ttype_q[3] & (ex6_hv_state | (ex6_priv_state & (~ex6_dgtmi_state)))).replicate(2))
    ex6_illeg_instr <= ex6_illeg_instr_q
    tlb_lper_lpn <= ptereload_req_pte_q[53..24]
    tlb_lper_lps <= ptereload_req_pte_q[11..8]
    _tlb_lper_we_109 = (((tlb_tag4_ptereload == lit(1, width: 1)) & (tlb_tag4_gs == lit(1, width: 1))) & (mmucfg_lrat == lit(1, width: 1)))
    _tlb_lper_we_110 = (((_tlb_lper_we_109 & (tlb_tag4_pt == lit(1, width: 1))) & (tlb_tag4_wq == lit(2, width: 2))) & (tlb_tag4_is[1] == lit(1, width: 1)))
    tlb_lper_we <= mux((_tlb_lper_we_110 & (lrat_tag4_hit_status != lit(12, width: 4))), tlb_tag0_q[47..46], lit(0, width: 2))
    pte_tag0_lpn <= ptereload_req_pte_q[53..24]
    pte_tag0_lpid <= tlb_tag0_q[31..24]
    tlb_ctl_perf_tlbwec_resv <= ((reduce_or((ex6_valid_q & tlb_resv_match_vec_q)) & ex6_ttype_q[3]) & (tlb_tag4_wq == lit(1, width: 2)))
    tlb_ctl_perf_tlbwec_noresv <= ((reduce_or((ex6_valid_q & (~tlb_resv_match_vec_q))) & ex6_ttype_q[3]) & (tlb_tag4_wq == lit(1, width: 2)))
    tlb_early_act <= (xu_mm_ccr2_notlb_b & (((any_tlb_req_sig | (~tlb_seq_idle_sig)) | tlb_ctl_any_tag_flush_sig) | tlb_seq_abort))
    tlb_delayed_act <= tlb_delayed_act_q[24..0]
    tlb_tag0_act <= (tlb_early_act | mmucr2[30])
    tlb_snoop_act <= ((tlb_snoop_coming | mmucr2[30]) & xu_mm_ccr2_notlb_b)
    tlb_ctl_dbg_seq_q <= tlb_seq_q
    tlb_ctl_dbg_seq_idle <= tlb_seq_idle_sig
    tlb_ctl_dbg_seq_any_done_sig <= tlb_seq_any_done_sig
    tlb_ctl_dbg_seq_abort <= tlb_seq_abort
    tlb_ctl_dbg_any_tlb_req_sig <= any_tlb_req_sig
    tlb_ctl_dbg_any_req_taken_sig <= any_req_taken_sig
    tlb_ctl_dbg_tag0_valid <= reduce_or(tlb_tag0_q[47..44])
    tlb_ctl_dbg_tag0_wq <= tlb_tag0_q[17..16]
    tlb_ctl_dbg_tag0_gs <= tlb_tag0_q[50]
    tlb_ctl_dbg_tag0_pr <= tlb_tag0_q[51]
    tlb_ctl_dbg_tag0_atsel <= tlb_tag0_q[22]
    tlb_ctl_dbg_tag5_tlb_write_q <= tlb_write_q
    tlb_ctl_dbg_any_tag_flush_sig <= tlb_ctl_any_tag_flush_sig
    tlb_ctl_dbg_resv0_tag0_lpid_match <= tlb_resv0_tag0_lpid_match
    tlb_ctl_dbg_resv0_tag0_pid_match <= tlb_resv0_tag0_pid_match
    tlb_ctl_dbg_resv0_tag0_as_snoop_match <= tlb_resv0_tag0_as_snoop_match
    tlb_ctl_dbg_resv0_tag0_gs_snoop_match <= tlb_resv0_tag0_gs_snoop_match
    tlb_ctl_dbg_resv0_tag0_as_tlbwe_match <= tlb_resv0_tag0_as_tlbwe_match
    tlb_ctl_dbg_resv0_tag0_gs_tlbwe_match <= tlb_resv0_tag0_gs_tlbwe_match
    tlb_ctl_dbg_resv0_tag0_ind_match <= tlb_resv0_tag0_ind_match
    tlb_ctl_dbg_resv0_tag0_epn_loc_match <= tlb_resv0_tag0_epn_loc_match
    tlb_ctl_dbg_resv0_tag0_epn_glob_match <= tlb_resv0_tag0_epn_glob_match
    tlb_ctl_dbg_resv0_tag0_class_match <= tlb_resv0_tag0_class_match
    tlb_ctl_dbg_resv1_tag0_lpid_match <= tlb_resv1_tag0_lpid_match
    tlb_ctl_dbg_resv1_tag0_pid_match <= tlb_resv1_tag0_pid_match
    tlb_ctl_dbg_resv1_tag0_as_snoop_match <= tlb_resv1_tag0_as_snoop_match
    tlb_ctl_dbg_resv1_tag0_gs_snoop_match <= tlb_resv1_tag0_gs_snoop_match
    tlb_ctl_dbg_resv1_tag0_as_tlbwe_match <= tlb_resv1_tag0_as_tlbwe_match
    tlb_ctl_dbg_resv1_tag0_gs_tlbwe_match <= tlb_resv1_tag0_gs_tlbwe_match
    tlb_ctl_dbg_resv1_tag0_ind_match <= tlb_resv1_tag0_ind_match
    tlb_ctl_dbg_resv1_tag0_epn_loc_match <= tlb_resv1_tag0_epn_loc_match
    tlb_ctl_dbg_resv1_tag0_epn_glob_match <= tlb_resv1_tag0_epn_glob_match
    tlb_ctl_dbg_resv1_tag0_class_match <= tlb_resv1_tag0_class_match
    tlb_ctl_dbg_resv2_tag0_lpid_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv2_tag0_pid_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv2_tag0_as_snoop_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv2_tag0_gs_snoop_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv2_tag0_as_tlbwe_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv2_tag0_gs_tlbwe_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv2_tag0_ind_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv2_tag0_epn_loc_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv2_tag0_epn_glob_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv2_tag0_class_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv3_tag0_lpid_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv3_tag0_pid_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv3_tag0_as_snoop_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv3_tag0_gs_snoop_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv3_tag0_as_tlbwe_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv3_tag0_gs_tlbwe_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv3_tag0_ind_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv3_tag0_epn_loc_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv3_tag0_epn_glob_match <= lit(0, width: 1)
    tlb_ctl_dbg_resv3_tag0_class_match <= lit(0, width: 1)
    tlb_ctl_dbg_clr_resv_terms <= lit(0, width: 4)
    _siv_111 = cat(
      xu_ex1_flush_latch_scout[0], ex1_valid_latch_scout, ex1_ttype_latch_scout,
      ex1_state_latch_scout, ex1_itag_latch_scout, ex1_pid_latch_scout, ex2_valid_latch_scout,
      ex2_flush_latch_scout, ex2_flush_req_latch_scout, ex2_ttype_latch_scout, ex2_state_latch_scout,
      ex2_itag_latch_scout, ex2_pid_latch_scout, ex3_valid_latch_scout, ex3_flush_latch_scout,
      ex3_ttype_latch_scout, ex3_state_latch_scout, ex3_pid_latch_scout, ex4_valid_latch_scout,
      ex4_flush_latch_scout, ex4_ttype_latch_scout, ex4_state_latch_scout, ex4_pid_latch_scout,
      ex5_valid_latch_scout, ex5_flush_latch_scout, ex5_ttype_latch_scout, ex5_state_latch_scout,
      ex5_pid_latch_scout, ex6_valid_latch_scout, ex6_flush_latch_scout, ex6_ttype_latch_scout,
      ex6_state_latch_scout, ex6_pid_latch_scout, tlb_addr_latch_scout, tlb_addr2_latch_scout,
      tlb_write_latch_scout, tlb_tag0_latch_scout, tlb_tag1_latch_scout, tlb_tag2_latch_scout,
      tlb_seq_latch_scout, derat_taken_latch_scout, xucr4_mmu_mchk_latch_scout,
      ex6_illeg_instr_latch_scout, snoop_val_latch_scout, snoop_attr_latch_scout,
      snoop_vpn_latch_scout, tlb_clr_resv_latch_scout, tlb_resv_match_vec_latch_scout,
      tlb_resv0_valid_latch_scout, tlb_resv0_epn_latch_scout, tlb_resv0_pid_latch_scout,
      tlb_resv0_lpid_latch_scout, tlb_resv0_as_latch_scout, tlb_resv0_gs_latch_scout,
      tlb_resv0_ind_latch_scout, tlb_resv0_class_latch_scout, tlb_resv1_valid_latch_scout,
      tlb_resv1_epn_latch_scout, tlb_resv1_pid_latch_scout, tlb_resv1_lpid_latch_scout,
      tlb_resv1_as_latch_scout, tlb_resv1_gs_latch_scout, tlb_resv1_ind_latch_scout,
      tlb_resv1_class_latch_scout, ptereload_req_pte_latch_scout, tlb_delayed_act_latch_scout,
      tlb_ctl_spare_latch_scout
    )
    siv <= cat(_siv_111, ac_func_scan_in)
    ac_func_scan_out <= xu_ex1_flush_latch_scout[1]
    xu_ex1_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_ex1_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_ex1_flush_latch_scin <= cat(xu_ex1_flush_latch_scout[0], ex1_valid_latch_scout[1])
    ex1_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_valid_latch_scin <= cat(ex1_valid_latch_scout[0], ex1_ttype_latch_scout[4])
    ex1_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_ttype_latch_scin <= cat(ex1_ttype_latch_scout[3..0], ex1_state_latch_scout[4])
    ex1_ttype_q <= ex1_ttype_latch_dout
    ex1_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_state_latch_scin <= cat(ex1_state_latch_scout[3..0], ex1_itag_latch_scout[6])
    ex1_state_q <= ex1_state_latch_dout
    ex1_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_pid_latch_scin <= cat(ex1_pid_latch_scout[12..0], ex2_valid_latch_scout[1])
    ex1_pid_q <= ex1_pid_latch_dout
    ex1_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_itag_latch_scin <= cat(ex1_itag_latch_scout[5..0], ex1_pid_latch_scout[13])
    ex2_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_valid_latch_scin <= cat(ex2_valid_latch_scout[0], ex2_flush_latch_scout[1])
    ex2_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_flush_latch_scin <= cat(ex2_flush_latch_scout[0], ex2_flush_req_latch_scout[1])
    ex2_flush_req_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_flush_req_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_flush_req_latch_scin <= cat(ex2_flush_req_latch_scout[0], ex2_ttype_latch_scout[4])
    ex2_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_ttype_latch_scin <= cat(ex2_ttype_latch_scout[3..0], ex2_state_latch_scout[4])
    ex2_ttype_q <= ex2_ttype_latch_dout
    ex2_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_state_latch_scin <= cat(ex2_state_latch_scout[3..0], ex2_itag_latch_scout[6])
    ex2_state_q <= ex2_state_latch_dout
    ex2_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_pid_latch_scin <= cat(ex2_pid_latch_scout[12..0], ex3_valid_latch_scout[1])
    ex2_pid_q <= ex2_pid_latch_dout
    ex2_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_itag_latch_scin <= cat(ex2_itag_latch_scout[5..0], ex2_pid_latch_scout[13])
    ex3_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_valid_latch_scin <= cat(ex3_valid_latch_scout[0], ex3_flush_latch_scout[1])
    ex3_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_flush_latch_scin <= cat(ex3_flush_latch_scout[0], ex3_ttype_latch_scout[4])
    ex3_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_ttype_latch_scin <= cat(ex3_ttype_latch_scout[3..0], ex3_state_latch_scout[4])
    ex3_ttype_q <= ex3_ttype_latch_dout
    ex3_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_state_latch_scin <= cat(ex3_state_latch_scout[3..0], ex3_pid_latch_scout[13])
    ex3_state_q <= ex3_state_latch_dout
    ex3_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_pid_latch_scin <= cat(ex3_pid_latch_scout[12..0], ex4_valid_latch_scout[1])
    ex3_pid_q <= ex3_pid_latch_dout
    ex4_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_valid_latch_scin <= cat(ex4_valid_latch_scout[0], ex4_flush_latch_scout[1])
    ex4_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_flush_latch_scin <= cat(ex4_flush_latch_scout[0], ex4_ttype_latch_scout[4])
    ex4_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_ttype_latch_scin <= cat(ex4_ttype_latch_scout[3..0], ex4_state_latch_scout[4])
    ex4_ttype_q <= ex4_ttype_latch_dout
    ex4_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_state_latch_scin <= cat(ex4_state_latch_scout[3..0], ex4_pid_latch_scout[13])
    ex4_state_q <= ex4_state_latch_dout
    ex4_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_pid_latch_scin <= cat(ex4_pid_latch_scout[12..0], ex5_valid_latch_scout[1])
    ex4_pid_q <= ex4_pid_latch_dout
    ex5_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_valid_latch_scin <= cat(ex5_valid_latch_scout[0], ex5_flush_latch_scout[1])
    ex5_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_flush_latch_scin <= cat(ex5_flush_latch_scout[0], ex5_ttype_latch_scout[4])
    ex5_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_ttype_latch_scin <= cat(ex5_ttype_latch_scout[3..0], ex5_state_latch_scout[4])
    ex5_ttype_q <= ex5_ttype_latch_dout
    ex5_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_state_latch_scin <= cat(ex5_state_latch_scout[3..0], ex5_pid_latch_scout[13])
    ex5_state_q <= ex5_state_latch_dout
    ex5_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_pid_latch_scin <= cat(ex5_pid_latch_scout[12..0], ex6_valid_latch_scout[1])
    ex5_pid_q <= ex5_pid_latch_dout
    ex6_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_valid_latch_scin <= cat(ex6_valid_latch_scout[0], ex6_flush_latch_scout[1])
    ex6_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_flush_latch_scin <= cat(ex6_flush_latch_scout[0], ex6_ttype_latch_scout[4])
    ex6_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_ttype_latch_scin <= cat(ex6_ttype_latch_scout[3..0], ex6_state_latch_scout[4])
    ex6_ttype_q <= ex6_ttype_latch_dout
    ex6_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_state_latch_scin <= cat(ex6_state_latch_scout[3..0], ex6_pid_latch_scout[13])
    ex6_state_q <= ex6_state_latch_dout
    ex6_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_pid_latch_scin <= cat(ex6_pid_latch_scout[12..0], tlb_addr_latch_scout[6])
    ex6_pid_q <= ex6_pid_latch_dout
    tlb_tag0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag0_latch_scin <= cat(tlb_tag0_latch_scout[120..0], tlb_tag1_latch_scout[121])
    tlb_tag0_q <= tlb_tag0_latch_dout
    tlb_tag1_latch_act <= tlb_delayed_act_q[31]
    tlb_tag1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag1_latch_scin <= cat(tlb_tag1_latch_scout[120..0], tlb_tag2_latch_scout[121])
    tlb_tag1_q <= tlb_tag1_latch_dout
    tlb_tag2_latch_act <= tlb_delayed_act_q[30]
    tlb_tag2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag2_latch_scin <= cat(tlb_tag2_latch_scout[120..0], tlb_seq_latch_scout[5])
    tlb_tag2_q <= tlb_tag2_latch_dout
    tlb_addr_latch_act <= tlb_delayed_act_q[29]
    tlb_addr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_addr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_addr_latch_scin <= cat(tlb_addr_latch_scout[5..0], tlb_addr2_latch_scout[6])
    tlb_addr_q <= tlb_addr_latch_dout
    tlb_addr2_latch_act <= tlb_delayed_act_q[29]
    tlb_addr2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_addr2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_addr2_latch_scin <= cat(tlb_addr2_latch_scout[5..0], tlb_write_latch_scout[3])
    tlb_addr2_q <= tlb_addr2_latch_dout
    tlb_write_latch_act <= tlb_delayed_act_q[29]
    tlb_write_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_write_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_write_latch_scin <= cat(tlb_write_latch_scout[2..0], tlb_tag0_latch_scout[121])
    tlb_write_q <= tlb_write_latch_dout
    ex6_illeg_instr_latch_act <= tlb_delayed_act_q[29]
    ex6_illeg_instr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_illeg_instr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_illeg_instr_latch_scin <= cat(ex6_illeg_instr_latch_scout[0], snoop_val_latch_scout[1])
    tlb_seq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_seq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_seq_latch_scin <= cat(tlb_seq_latch_scout[4..0], derat_taken_latch_scout)
    tlb_seq_q <= tlb_seq_latch_dout
    derat_taken_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_taken_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_taken_latch_scin <= xucr4_mmu_mchk_latch_scout
    xucr4_mmu_mchk_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xucr4_mmu_mchk_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xucr4_mmu_mchk_latch_scin <= ex6_illeg_instr_latch_scout[1]
    snoop_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_val_latch_scin <= cat(snoop_val_latch_scout[0], snoop_attr_latch_scout[34])
    snoop_attr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_attr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_attr_latch_scin <= cat(snoop_attr_latch_scout[33..0], snoop_vpn_latch_scout[51])
    snoop_vpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_vpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_vpn_latch_scin <= cat(snoop_vpn_latch_scout[50..0], tlb_clr_resv_latch_scout[1])
    tlb_clr_resv_latch_act <= tlb_delayed_act_q[29]
    tlb_clr_resv_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_clr_resv_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_clr_resv_latch_scin <= cat(tlb_clr_resv_latch_scout[0], tlb_resv_match_vec_latch_scout[1])
    tlb_resv_match_vec_latch_act <= tlb_delayed_act_q[29]
    tlb_resv_match_vec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv_match_vec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv_match_vec_latch_scin <= cat(tlb_resv_match_vec_latch_scout[0], tlb_resv0_valid_latch_scout)
    tlb_resv0_valid_latch_act <= tlb_delayed_act_q[28]
    tlb_resv0_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv0_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv0_valid_latch_scin <= tlb_resv0_epn_latch_scout[51]
    tlb_resv0_epn_latch_act <= tlb_delayed_act_q[28]
    tlb_resv0_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv0_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv0_epn_latch_scin <= cat(tlb_resv0_epn_latch_scout[50..0], tlb_resv0_pid_latch_scout[13])
    tlb_resv0_pid_latch_act <= tlb_delayed_act_q[28]
    tlb_resv0_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv0_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv0_pid_latch_scin <= cat(tlb_resv0_pid_latch_scout[12..0], tlb_resv0_lpid_latch_scout[7])
    tlb_resv0_pid_q <= tlb_resv0_pid_latch_dout
    tlb_resv0_lpid_latch_act <= tlb_delayed_act_q[28]
    tlb_resv0_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv0_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv0_lpid_latch_scin <= cat(tlb_resv0_lpid_latch_scout[6..0], tlb_resv0_as_latch_scout)
    tlb_resv0_lpid_q <= tlb_resv0_lpid_latch_dout
    tlb_resv0_as_latch_act <= tlb_delayed_act_q[28]
    tlb_resv0_as_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv0_as_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv0_as_latch_scin <= tlb_resv0_gs_latch_scout
    tlb_resv0_gs_latch_act <= tlb_delayed_act_q[28]
    tlb_resv0_gs_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv0_gs_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv0_gs_latch_scin <= tlb_resv0_ind_latch_scout
    tlb_resv0_ind_latch_act <= tlb_delayed_act_q[28]
    tlb_resv0_ind_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv0_ind_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv0_ind_latch_scin <= tlb_resv0_class_latch_scout[1]
    tlb_resv0_class_latch_act <= tlb_delayed_act_q[28]
    tlb_resv0_class_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv0_class_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv0_class_latch_scin <= cat(tlb_resv0_class_latch_scout[0], tlb_resv1_valid_latch_scout)
    tlb_resv0_class_q <= tlb_resv0_class_latch_dout
    tlb_resv1_valid_latch_act <= tlb_delayed_act_q[27]
    tlb_resv1_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv1_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv1_valid_latch_scin <= tlb_resv1_epn_latch_scout[51]
    tlb_resv1_epn_latch_act <= tlb_delayed_act_q[27]
    tlb_resv1_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv1_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv1_epn_latch_scin <= cat(tlb_resv1_epn_latch_scout[50..0], tlb_resv1_pid_latch_scout[13])
    tlb_resv1_pid_latch_act <= tlb_delayed_act_q[27]
    tlb_resv1_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv1_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv1_pid_latch_scin <= cat(tlb_resv1_pid_latch_scout[12..0], tlb_resv1_lpid_latch_scout[7])
    tlb_resv1_pid_q <= tlb_resv1_pid_latch_dout
    tlb_resv1_lpid_latch_act <= tlb_delayed_act_q[27]
    tlb_resv1_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv1_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv1_lpid_latch_scin <= cat(tlb_resv1_lpid_latch_scout[6..0], tlb_resv1_as_latch_scout)
    tlb_resv1_lpid_q <= tlb_resv1_lpid_latch_dout
    tlb_resv1_as_latch_act <= tlb_delayed_act_q[27]
    tlb_resv1_as_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv1_as_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv1_as_latch_scin <= tlb_resv1_gs_latch_scout
    tlb_resv1_gs_latch_act <= tlb_delayed_act_q[27]
    tlb_resv1_gs_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv1_gs_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv1_gs_latch_scin <= tlb_resv1_ind_latch_scout
    tlb_resv1_ind_latch_act <= tlb_delayed_act_q[27]
    tlb_resv1_ind_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv1_ind_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv1_ind_latch_scin <= tlb_resv1_class_latch_scout[1]
    tlb_resv1_class_latch_act <= tlb_delayed_act_q[27]
    tlb_resv1_class_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv1_class_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv1_class_latch_scin <= cat(tlb_resv1_class_latch_scout[0], ptereload_req_pte_latch_scout[63])
    tlb_resv1_class_q <= tlb_resv1_class_latch_dout
    ptereload_req_pte_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ptereload_req_pte_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ptereload_req_pte_latch_scin <= cat(ptereload_req_pte_latch_scout[62..0], tlb_delayed_act_latch_scout[33])
    tlb_delayed_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_delayed_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_delayed_act_latch_scin <= cat(tlb_delayed_act_latch_scout[32..0], tlb_ctl_spare_latch_scout[31])
    tlb_ctl_spare_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_ctl_spare_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_ctl_spare_latch_scin <= cat(tlb_ctl_spare_latch_scout[30..0], ac_func_scan_in)
    tlb_resv0_tag1_match_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv0_tag1_match_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv0_tag1_match_latch_scin <= tlb_resv0_tag1_match_latch_scout
    tlb_resv0_tag1_match_latch_din <= cat(
      tlb_resv0_tag0_lpid_match, tlb_resv0_tag0_pid_match, tlb_resv0_tag0_as_snoop_match,
      tlb_resv0_tag0_gs_snoop_match, tlb_resv0_tag0_as_tlbwe_match, tlb_resv0_tag0_gs_tlbwe_match,
      tlb_resv0_tag0_ind_match, tlb_resv0_tag0_epn_loc_match, tlb_resv0_tag0_epn_glob_match,
      tlb_resv0_tag0_class_match, tlb_seq_snoop_resv
    )
    tlb_resv0_tag1_class_match <= tlb_resv0_tag1_match_latch_dout[1]
    tlb_resv0_tag1_epn_glob_match <= tlb_resv0_tag1_match_latch_dout[2]
    tlb_resv0_tag1_epn_loc_match <= tlb_resv0_tag1_match_latch_dout[3]
    tlb_resv0_tag1_ind_match <= tlb_resv0_tag1_match_latch_dout[4]
    tlb_resv0_tag1_gs_tlbwe_match <= tlb_resv0_tag1_match_latch_dout[5]
    tlb_resv0_tag1_as_tlbwe_match <= tlb_resv0_tag1_match_latch_dout[6]
    tlb_resv0_tag1_gs_snoop_match <= tlb_resv0_tag1_match_latch_dout[7]
    tlb_resv0_tag1_as_snoop_match <= tlb_resv0_tag1_match_latch_dout[8]
    tlb_resv0_tag1_pid_match <= tlb_resv0_tag1_match_latch_dout[9]
    tlb_resv0_tag1_lpid_match <= tlb_resv0_tag1_match_latch_dout[10]
    tlb_resv1_tag1_match_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_resv1_tag1_match_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_resv1_tag1_match_latch_scin <= tlb_resv1_tag1_match_latch_scout
    tlb_resv1_tag1_match_latch_din <= cat(
      tlb_resv1_tag0_lpid_match, tlb_resv1_tag0_pid_match, tlb_resv1_tag0_as_snoop_match,
      tlb_resv1_tag0_gs_snoop_match, tlb_resv1_tag0_as_tlbwe_match, tlb_resv1_tag0_gs_tlbwe_match,
      tlb_resv1_tag0_ind_match, tlb_resv1_tag0_epn_loc_match, tlb_resv1_tag0_epn_glob_match,
      tlb_resv1_tag0_class_match, tlb_seq_snoop_resv
    )
    tlb_resv1_tag1_class_match <= tlb_resv1_tag1_match_latch_dout[1]
    tlb_resv1_tag1_epn_glob_match <= tlb_resv1_tag1_match_latch_dout[2]
    tlb_resv1_tag1_epn_loc_match <= tlb_resv1_tag1_match_latch_dout[3]
    tlb_resv1_tag1_ind_match <= tlb_resv1_tag1_match_latch_dout[4]
    tlb_resv1_tag1_gs_tlbwe_match <= tlb_resv1_tag1_match_latch_dout[5]
    tlb_resv1_tag1_as_tlbwe_match <= tlb_resv1_tag1_match_latch_dout[6]
    tlb_resv1_tag1_gs_snoop_match <= tlb_resv1_tag1_match_latch_dout[7]
    tlb_resv1_tag1_as_snoop_match <= tlb_resv1_tag1_match_latch_dout[8]
    tlb_resv1_tag1_pid_match <= tlb_resv1_tag1_match_latch_dout[9]
    tlb_resv1_tag1_lpid_match <= tlb_resv1_tag1_match_latch_dout[10]
    perv_2to1_reg_din <= cat(pc_func_sl_thold_2, pc_func_slp_sl_thold_2, pc_func_slp_nsl_thold_2, pc_sg_2, pc_fce_2)
    pc_fce_1 <= perv_2to1_reg_q[0]
    pc_sg_1 <= perv_2to1_reg_q[1]
    pc_func_slp_nsl_thold_1 <= perv_2to1_reg_q[2]
    pc_func_slp_sl_thold_1 <= perv_2to1_reg_q[3]
    pc_func_sl_thold_1 <= perv_2to1_reg_q[4]
    perv_1to0_reg_din <= cat(pc_func_sl_thold_1, pc_func_slp_sl_thold_1, pc_func_slp_nsl_thold_1, pc_sg_1, pc_fce_1)
    pc_fce_0 <= perv_1to0_reg_q[0]
    pc_sg_0 <= perv_1to0_reg_q[1]
    pc_func_slp_nsl_thold_0 <= perv_1to0_reg_q[2]
    pc_func_slp_sl_thold_0 <= perv_1to0_reg_q[3]
    pc_func_sl_thold_0 <= perv_1to0_reg_q[4]
    ex1_state_d_0_0 <= reduce_or((xu_mm_msr_is & xu_mm_rf1_val))
    ex1_state_d_1_1 <= reduce_or((xu_mm_msr_cm & xu_mm_rf1_val))
    ex1_state_d_2_2 <= reduce_or((xu_mm_msr_ds & xu_mm_rf1_val))
    ex1_state_d_3_3 <= reduce_or((xu_mm_msr_gs & xu_mm_rf1_val))
    ex1_state_d_4_4 <= reduce_or((xu_mm_msr_pr & xu_mm_rf1_val))
    ex1_state_d <= cat(ex1_state_d_4_4, ex1_state_d_3_3, ex1_state_d_2_2, ex1_state_d_1_1, ex1_state_d_0_0)
    _tlb_clr_resv_d_0_0_112 = ((tlb_seq_snoop_resv_q_0_0 & (tlb_tag1_q[55..52] == lit(3, width: 4))) & tlb_resv1_tag1_lpid_match)
    _tlb_clr_resv_d_0_0_113 = (((_tlb_clr_resv_d_0_0_112 & tlb_resv1_tag1_pid_match) & tlb_resv1_tag1_gs_snoop_match) & tlb_resv1_tag1_as_snoop_match)
    _tlb_clr_resv_d_0_0_114 = ((tlb_seq_snoop_resv_q_0_0 & (tlb_tag1_q[55..52] == lit(8, width: 4))) & tlb_resv1_tag1_lpid_match)
    _tlb_clr_resv_d_0_0_115 = ((tlb_seq_snoop_resv_q_0_0 & (tlb_tag1_q[55..52] == lit(9, width: 4))) & tlb_resv1_tag1_lpid_match)
    _tlb_clr_resv_d_0_0_116 = (((_tlb_clr_resv_d_0_0_113 & tlb_resv1_tag1_epn_glob_match) | _tlb_clr_resv_d_0_0_114) | (_tlb_clr_resv_d_0_0_115 & tlb_resv1_tag1_pid_match))
    _tlb_clr_resv_d_0_0_117 = ((tlb_seq_snoop_resv_q_0_0 & (tlb_tag1_q[55..52] == lit(11, width: 4))) & tlb_resv1_tag1_lpid_match)
    _tlb_clr_resv_d_0_0_118 = (((_tlb_clr_resv_d_0_0_117 & tlb_resv1_tag1_pid_match) & tlb_resv1_tag1_gs_snoop_match) & tlb_resv1_tag1_as_snoop_match)
    _tlb_clr_resv_d_0_0_119 = ((reduce_or((ex6_valid_q & tlb_resv_valid_vec)) & (tlb_tag4_wq == lit(1, width: 2))) | (reduce_or(ex6_valid_q) & (tlb_tag4_wq == lit(0, width: 2))))
    _tlb_clr_resv_d_0_0_120 = (((_tlb_clr_resv_d_0_0_119 & ex6_ttype_q[3]) & tlb_resv1_tag1_gs_tlbwe_match) & tlb_resv1_tag1_as_tlbwe_match)
    _tlb_clr_resv_d_0_0_121 = (((_tlb_clr_resv_d_0_0_120 & tlb_resv1_tag1_lpid_match) & tlb_resv1_tag1_pid_match) & tlb_resv1_tag1_epn_loc_match)
    _tlb_clr_resv_d_0_0_122 = ((_tlb_clr_resv_d_0_0_116 | (_tlb_clr_resv_d_0_0_118 & tlb_resv1_tag1_epn_loc_match)) | (_tlb_clr_resv_d_0_0_121 & tlb_resv1_tag1_ind_match))
    _tlb_clr_resv_d_0_0_123 = (_tlb_clr_resv_d_0_0_122 | ((ex6_valid_q[0] & ex6_ttype_q[3]) & (tlb_tag4_wq == lit(2, width: 2))))
    _tlb_clr_resv_d_0_0_124 = (((tlb_tag4_ptereload & tlb_resv1_tag1_gs_snoop_match) & tlb_resv1_tag1_as_snoop_match) & tlb_resv1_tag1_lpid_match)
    _tlb_clr_resv_d_0_0_125 = (((_tlb_clr_resv_d_0_0_124 & tlb_resv1_tag1_pid_match) & tlb_resv1_tag1_epn_loc_match) & tlb_resv1_tag1_ind_match)
    _tlb_clr_resv_d_0_0_126 = ((reduce_or(ex6_valid_q) & (tlb_tag4_wq == lit(2, width: 2))) | (reduce_or(ex6_valid_q) & (tlb_tag4_wq == lit(3, width: 2))))
    _tlb_clr_resv_d_0_0_127 = (((_tlb_clr_resv_d_0_0_126 & ex6_ttype_q[3]) & tlb_resv1_tag1_gs_tlbwe_match) & tlb_resv1_tag1_as_tlbwe_match)
    _tlb_clr_resv_d_0_0_128 = (((_tlb_clr_resv_d_0_0_127 & tlb_resv1_tag1_lpid_match) & tlb_resv1_tag1_pid_match) & tlb_resv1_tag1_epn_loc_match)
    _tlb_clr_resv_d_0_0_129 = ((_tlb_clr_resv_d_0_0_123 | _tlb_clr_resv_d_0_0_125) | (_tlb_clr_resv_d_0_0_128 & tlb_resv1_tag1_ind_match))
    _tlb_clr_resv_d_0_0_130 = ((tlb_seq_snoop_resv_q_0_0 & (tlb_tag1_q[55..54] == lit(3, width: 2))) & tlb_resv1_tag1_class_match)
    tlb_clr_resv_d_0_0 <= (_tlb_clr_resv_d_0_0_129 | _tlb_clr_resv_d_0_0_130)
    _tlb_clr_resv_d_1_1_131 = ((tlb_seq_snoop_resv_q_1_1 & (tlb_tag1_q[55..52] == lit(3, width: 4))) & tlb_resv0_tag1_lpid_match)
    _tlb_clr_resv_d_1_1_132 = (((_tlb_clr_resv_d_1_1_131 & tlb_resv0_tag1_pid_match) & tlb_resv0_tag1_gs_snoop_match) & tlb_resv0_tag1_as_snoop_match)
    _tlb_clr_resv_d_1_1_133 = ((tlb_seq_snoop_resv_q_1_1 & (tlb_tag1_q[55..52] == lit(8, width: 4))) & tlb_resv0_tag1_lpid_match)
    _tlb_clr_resv_d_1_1_134 = ((tlb_seq_snoop_resv_q_1_1 & (tlb_tag1_q[55..52] == lit(9, width: 4))) & tlb_resv0_tag1_lpid_match)
    _tlb_clr_resv_d_1_1_135 = (((_tlb_clr_resv_d_1_1_132 & tlb_resv0_tag1_epn_glob_match) | _tlb_clr_resv_d_1_1_133) | (_tlb_clr_resv_d_1_1_134 & tlb_resv0_tag1_pid_match))
    _tlb_clr_resv_d_1_1_136 = ((tlb_seq_snoop_resv_q_1_1 & (tlb_tag1_q[55..52] == lit(11, width: 4))) & tlb_resv0_tag1_lpid_match)
    _tlb_clr_resv_d_1_1_137 = (((_tlb_clr_resv_d_1_1_136 & tlb_resv0_tag1_pid_match) & tlb_resv0_tag1_gs_snoop_match) & tlb_resv0_tag1_as_snoop_match)
    _tlb_clr_resv_d_1_1_138 = (((_tlb_clr_resv_d_0_0_119 & ex6_ttype_q[3]) & tlb_resv0_tag1_gs_tlbwe_match) & tlb_resv0_tag1_as_tlbwe_match)
    _tlb_clr_resv_d_1_1_139 = (((_tlb_clr_resv_d_1_1_138 & tlb_resv0_tag1_lpid_match) & tlb_resv0_tag1_pid_match) & tlb_resv0_tag1_epn_loc_match)
    _tlb_clr_resv_d_1_1_140 = ((_tlb_clr_resv_d_1_1_135 | (_tlb_clr_resv_d_1_1_137 & tlb_resv0_tag1_epn_loc_match)) | (_tlb_clr_resv_d_1_1_139 & tlb_resv0_tag1_ind_match))
    _tlb_clr_resv_d_1_1_141 = (_tlb_clr_resv_d_1_1_140 | ((ex6_valid_q[1] & ex6_ttype_q[3]) & (tlb_tag4_wq == lit(2, width: 2))))
    _tlb_clr_resv_d_1_1_142 = (((tlb_tag4_ptereload & tlb_resv0_tag1_gs_snoop_match) & tlb_resv0_tag1_as_snoop_match) & tlb_resv0_tag1_lpid_match)
    _tlb_clr_resv_d_1_1_143 = (((_tlb_clr_resv_d_1_1_142 & tlb_resv0_tag1_pid_match) & tlb_resv0_tag1_epn_loc_match) & tlb_resv0_tag1_ind_match)
    _tlb_clr_resv_d_1_1_144 = (((_tlb_clr_resv_d_0_0_126 & ex6_ttype_q[3]) & tlb_resv0_tag1_gs_tlbwe_match) & tlb_resv0_tag1_as_tlbwe_match)
    _tlb_clr_resv_d_1_1_145 = (((_tlb_clr_resv_d_1_1_144 & tlb_resv0_tag1_lpid_match) & tlb_resv0_tag1_pid_match) & tlb_resv0_tag1_epn_loc_match)
    _tlb_clr_resv_d_1_1_146 = ((_tlb_clr_resv_d_1_1_141 | _tlb_clr_resv_d_1_1_143) | (_tlb_clr_resv_d_1_1_145 & tlb_resv0_tag1_ind_match))
    _tlb_clr_resv_d_1_1_147 = ((tlb_seq_snoop_resv_q_1_1 & (tlb_tag1_q[55..54] == lit(3, width: 2))) & tlb_resv0_tag1_class_match)
    tlb_clr_resv_d_1_1 <= (_tlb_clr_resv_d_1_1_146 | _tlb_clr_resv_d_1_1_147)
    tlb_clr_resv_d <= cat(tlb_clr_resv_d_1_1, tlb_clr_resv_d_0_0)
    _tlb_resv_match_vec_d_0_0_148 = (((tlb_resv1_valid_q & (tlb_tag0_q[35] == lit(1, width: 1))) & tlb_resv1_tag0_epn_loc_match) & tlb_resv1_tag0_lpid_match)
    _tlb_resv_match_vec_d_0_0_149 = (((_tlb_resv_match_vec_d_0_0_148 & tlb_resv1_tag0_pid_match) & tlb_resv1_tag0_as_snoop_match) & tlb_resv1_tag0_gs_snoop_match)
    _tlb_resv_match_vec_d_0_0_150 = (((tlb_resv1_valid_q & (tlb_tag0_q[33] == lit(1, width: 1))) & tlb_resv1_tag0_epn_loc_match) & tlb_resv1_tag0_lpid_match)
    _tlb_resv_match_vec_d_0_0_151 = (((_tlb_resv_match_vec_d_0_0_150 & tlb_resv1_tag0_pid_match) & tlb_resv1_tag0_as_tlbwe_match) & tlb_resv1_tag0_gs_tlbwe_match)
    _tlb_resv_match_vec_d_0_0_152 = (((tlb_resv1_valid_q & (tlb_tag0_q[32] == lit(1, width: 1))) & tlb_resv1_tag0_epn_loc_match) & tlb_resv1_tag0_lpid_match)
    _tlb_resv_match_vec_d_0_0_153 = (((_tlb_resv_match_vec_d_0_0_152 & tlb_resv1_tag0_pid_match) & tlb_resv1_tag0_as_snoop_match) & tlb_resv1_tag0_gs_snoop_match)
    tlb_resv_match_vec_d_0_0 <= ((_tlb_resv_match_vec_d_0_0_149 | (_tlb_resv_match_vec_d_0_0_151 & tlb_resv1_tag0_ind_match)) | (_tlb_resv_match_vec_d_0_0_153 & tlb_resv1_tag0_ind_match))
    _tlb_resv_match_vec_d_1_1_154 = (((tlb_resv0_valid_q & (tlb_tag0_q[35] == lit(1, width: 1))) & tlb_resv0_tag0_epn_loc_match) & tlb_resv0_tag0_lpid_match)
    _tlb_resv_match_vec_d_1_1_155 = (((_tlb_resv_match_vec_d_1_1_154 & tlb_resv0_tag0_pid_match) & tlb_resv0_tag0_as_snoop_match) & tlb_resv0_tag0_gs_snoop_match)
    _tlb_resv_match_vec_d_1_1_156 = (((tlb_resv0_valid_q & (tlb_tag0_q[33] == lit(1, width: 1))) & tlb_resv0_tag0_epn_loc_match) & tlb_resv0_tag0_lpid_match)
    _tlb_resv_match_vec_d_1_1_157 = (((_tlb_resv_match_vec_d_1_1_156 & tlb_resv0_tag0_pid_match) & tlb_resv0_tag0_as_tlbwe_match) & tlb_resv0_tag0_gs_tlbwe_match)
    _tlb_resv_match_vec_d_1_1_158 = (((tlb_resv0_valid_q & (tlb_tag0_q[32] == lit(1, width: 1))) & tlb_resv0_tag0_epn_loc_match) & tlb_resv0_tag0_lpid_match)
    _tlb_resv_match_vec_d_1_1_159 = (((_tlb_resv_match_vec_d_1_1_158 & tlb_resv0_tag0_pid_match) & tlb_resv0_tag0_as_snoop_match) & tlb_resv0_tag0_gs_snoop_match)
    tlb_resv_match_vec_d_1_1 <= ((_tlb_resv_match_vec_d_1_1_155 | (_tlb_resv_match_vec_d_1_1_157 & tlb_resv0_tag0_ind_match)) | (_tlb_resv_match_vec_d_1_1_159 & tlb_resv0_tag0_ind_match))
    tlb_resv_match_vec_d <= cat(tlb_resv_match_vec_d_1_1, tlb_resv_match_vec_d_0_0)
    size_1G_hashed_addr_0_0 <= (tlb_tag0_q[88] ^ tlb_tag0_q[56])
    size_1G_hashed_addr_1_1 <= (tlb_tag0_q[89] ^ tlb_tag0_q[57])
    size_1G_hashed_addr_2_2 <= (tlb_tag0_q[90] ^ tlb_tag0_q[58])
    size_1G_hashed_addr_3_3 <= (tlb_tag0_q[91] ^ tlb_tag0_q[59])
    size_1G_hashed_addr_4_4 <= (tlb_tag0_q[92] ^ tlb_tag0_q[60])
    size_1G_hashed_addr_5_5 <= (tlb_tag0_q[93] ^ tlb_tag0_q[61])
    size_1G_hashed_addr_6_6 <= (tlb_tag0_q[94] ^ tlb_tag0_q[62])
    size_1G_hashed_addr <= cat(
      size_1G_hashed_addr_6_6, size_1G_hashed_addr_5_5, size_1G_hashed_addr_4_4,
      size_1G_hashed_addr_3_3, size_1G_hashed_addr_2_2, size_1G_hashed_addr_1_1,
      size_1G_hashed_addr_0_0
    )
    size_1G_hashed_tid0_addr_0_0 <= tlb_tag0_q[88]
    size_1G_hashed_tid0_addr_1_1 <= tlb_tag0_q[89]
    size_1G_hashed_tid0_addr_2_2 <= tlb_tag0_q[90]
    size_1G_hashed_tid0_addr_3_3 <= tlb_tag0_q[91]
    size_1G_hashed_tid0_addr_4_4 <= tlb_tag0_q[92]
    size_1G_hashed_tid0_addr_5_5 <= tlb_tag0_q[93]
    size_1G_hashed_tid0_addr_6_6 <= tlb_tag0_q[94]
    size_1G_hashed_tid0_addr <= cat(
      size_1G_hashed_tid0_addr_6_6, size_1G_hashed_tid0_addr_5_5, size_1G_hashed_tid0_addr_4_4,
      size_1G_hashed_tid0_addr_3_3, size_1G_hashed_tid0_addr_2_2, size_1G_hashed_tid0_addr_1_1,
      size_1G_hashed_tid0_addr_0_0
    )
    size_256M_hashed_addr_0_0 <= (tlb_tag0_q[86] ^ tlb_tag0_q[56])
    size_256M_hashed_addr_1_1 <= (tlb_tag0_q[87] ^ tlb_tag0_q[57])
    size_256M_hashed_addr_2_2 <= (tlb_tag0_q[88] ^ tlb_tag0_q[58])
    size_256M_hashed_addr_3_3 <= (tlb_tag0_q[89] ^ tlb_tag0_q[59])
    size_256M_hashed_addr_4_4 <= (tlb_tag0_q[90] ^ tlb_tag0_q[60])
    size_256M_hashed_addr_5_5 <= ((tlb_tag0_q[91] ^ tlb_tag0_q[93]) ^ tlb_tag0_q[61])
    size_256M_hashed_addr_6_6 <= ((tlb_tag0_q[92] ^ tlb_tag0_q[94]) ^ tlb_tag0_q[62])
    size_256M_hashed_addr <= cat(
      size_256M_hashed_addr_6_6, size_256M_hashed_addr_5_5, size_256M_hashed_addr_4_4,
      size_256M_hashed_addr_3_3, size_256M_hashed_addr_2_2, size_256M_hashed_addr_1_1,
      size_256M_hashed_addr_0_0
    )
    size_256M_hashed_tid0_addr_0_0 <= tlb_tag0_q[86]
    size_256M_hashed_tid0_addr_1_1 <= tlb_tag0_q[87]
    size_256M_hashed_tid0_addr_2_2 <= tlb_tag0_q[88]
    size_256M_hashed_tid0_addr_3_3 <= tlb_tag0_q[89]
    size_256M_hashed_tid0_addr_4_4 <= tlb_tag0_q[90]
    size_256M_hashed_tid0_addr_5_5 <= (tlb_tag0_q[91] ^ tlb_tag0_q[93])
    size_256M_hashed_tid0_addr_6_6 <= (tlb_tag0_q[92] ^ tlb_tag0_q[94])
    size_256M_hashed_tid0_addr <= cat(
      size_256M_hashed_tid0_addr_6_6, size_256M_hashed_tid0_addr_5_5, size_256M_hashed_tid0_addr_4_4,
      size_256M_hashed_tid0_addr_3_3, size_256M_hashed_tid0_addr_2_2, size_256M_hashed_tid0_addr_1_1,
      size_256M_hashed_tid0_addr_0_0
    )
    size_16M_hashed_addr_0_0 <= (tlb_tag0_q[82] ^ tlb_tag0_q[56])
    size_16M_hashed_addr_1_1 <= (tlb_tag0_q[83] ^ tlb_tag0_q[57])
    size_16M_hashed_addr_2_2 <= (tlb_tag0_q[84] ^ tlb_tag0_q[58])
    size_16M_hashed_addr_3_3 <= ((tlb_tag0_q[85] ^ tlb_tag0_q[89]) ^ tlb_tag0_q[59])
    size_16M_hashed_addr_4_4 <= ((tlb_tag0_q[86] ^ tlb_tag0_q[90]) ^ tlb_tag0_q[60])
    size_16M_hashed_addr_5_5 <= ((tlb_tag0_q[87] ^ tlb_tag0_q[91]) ^ tlb_tag0_q[61])
    size_16M_hashed_addr_6_6 <= ((tlb_tag0_q[88] ^ tlb_tag0_q[92]) ^ tlb_tag0_q[62])
    size_16M_hashed_addr <= cat(
      size_16M_hashed_addr_6_6, size_16M_hashed_addr_5_5, size_16M_hashed_addr_4_4,
      size_16M_hashed_addr_3_3, size_16M_hashed_addr_2_2, size_16M_hashed_addr_1_1,
      size_16M_hashed_addr_0_0
    )
    size_16M_hashed_tid0_addr_0_0 <= tlb_tag0_q[82]
    size_16M_hashed_tid0_addr_1_1 <= tlb_tag0_q[83]
    size_16M_hashed_tid0_addr_2_2 <= tlb_tag0_q[84]
    size_16M_hashed_tid0_addr_3_3 <= (tlb_tag0_q[85] ^ tlb_tag0_q[89])
    size_16M_hashed_tid0_addr_4_4 <= (tlb_tag0_q[86] ^ tlb_tag0_q[90])
    size_16M_hashed_tid0_addr_5_5 <= (tlb_tag0_q[87] ^ tlb_tag0_q[91])
    size_16M_hashed_tid0_addr_6_6 <= (tlb_tag0_q[88] ^ tlb_tag0_q[92])
    size_16M_hashed_tid0_addr <= cat(
      size_16M_hashed_tid0_addr_6_6, size_16M_hashed_tid0_addr_5_5, size_16M_hashed_tid0_addr_4_4,
      size_16M_hashed_tid0_addr_3_3, size_16M_hashed_tid0_addr_2_2, size_16M_hashed_tid0_addr_1_1,
      size_16M_hashed_tid0_addr_0_0
    )
    size_1M_hashed_addr_0_0 <= ((tlb_tag0_q[78] ^ tlb_tag0_q[85]) ^ tlb_tag0_q[56])
    size_1M_hashed_addr_1_1 <= ((tlb_tag0_q[79] ^ tlb_tag0_q[86]) ^ tlb_tag0_q[57])
    size_1M_hashed_addr_2_2 <= ((tlb_tag0_q[80] ^ tlb_tag0_q[87]) ^ tlb_tag0_q[58])
    size_1M_hashed_addr_3_3 <= ((tlb_tag0_q[81] ^ tlb_tag0_q[88]) ^ tlb_tag0_q[59])
    size_1M_hashed_addr_4_4 <= ((tlb_tag0_q[82] ^ tlb_tag0_q[89]) ^ tlb_tag0_q[60])
    size_1M_hashed_addr_5_5 <= ((tlb_tag0_q[83] ^ tlb_tag0_q[90]) ^ tlb_tag0_q[61])
    size_1M_hashed_addr_6_6 <= ((tlb_tag0_q[84] ^ tlb_tag0_q[91]) ^ tlb_tag0_q[62])
    size_1M_hashed_addr <= cat(
      size_1M_hashed_addr_6_6, size_1M_hashed_addr_5_5, size_1M_hashed_addr_4_4,
      size_1M_hashed_addr_3_3, size_1M_hashed_addr_2_2, size_1M_hashed_addr_1_1,
      size_1M_hashed_addr_0_0
    )
    size_1M_hashed_tid0_addr_0_0 <= (tlb_tag0_q[78] ^ tlb_tag0_q[85])
    size_1M_hashed_tid0_addr_1_1 <= (tlb_tag0_q[79] ^ tlb_tag0_q[86])
    size_1M_hashed_tid0_addr_2_2 <= (tlb_tag0_q[80] ^ tlb_tag0_q[87])
    size_1M_hashed_tid0_addr_3_3 <= (tlb_tag0_q[81] ^ tlb_tag0_q[88])
    size_1M_hashed_tid0_addr_4_4 <= (tlb_tag0_q[82] ^ tlb_tag0_q[89])
    size_1M_hashed_tid0_addr_5_5 <= (tlb_tag0_q[83] ^ tlb_tag0_q[90])
    size_1M_hashed_tid0_addr_6_6 <= (tlb_tag0_q[84] ^ tlb_tag0_q[91])
    size_1M_hashed_tid0_addr <= cat(
      size_1M_hashed_tid0_addr_6_6, size_1M_hashed_tid0_addr_5_5, size_1M_hashed_tid0_addr_4_4,
      size_1M_hashed_tid0_addr_3_3, size_1M_hashed_tid0_addr_2_2, size_1M_hashed_tid0_addr_1_1,
      size_1M_hashed_tid0_addr_0_0
    )
    size_64K_hashed_addr_0_0 <= ((tlb_tag0_q[74] ^ tlb_tag0_q[84]) ^ tlb_tag0_q[56])
    size_64K_hashed_addr_1_1 <= ((tlb_tag0_q[75] ^ tlb_tag0_q[85]) ^ tlb_tag0_q[57])
    size_64K_hashed_addr_2_2 <= ((tlb_tag0_q[76] ^ tlb_tag0_q[86]) ^ tlb_tag0_q[58])
    size_64K_hashed_addr_3_3 <= ((tlb_tag0_q[77] ^ tlb_tag0_q[87]) ^ tlb_tag0_q[59])
    size_64K_hashed_addr_4_4 <= (((tlb_tag0_q[78] ^ tlb_tag0_q[81]) ^ tlb_tag0_q[88]) ^ tlb_tag0_q[60])
    size_64K_hashed_addr_5_5 <= (((tlb_tag0_q[79] ^ tlb_tag0_q[82]) ^ tlb_tag0_q[89]) ^ tlb_tag0_q[61])
    size_64K_hashed_addr_6_6 <= (((tlb_tag0_q[80] ^ tlb_tag0_q[83]) ^ tlb_tag0_q[90]) ^ tlb_tag0_q[62])
    size_64K_hashed_addr <= cat(
      size_64K_hashed_addr_6_6, size_64K_hashed_addr_5_5, size_64K_hashed_addr_4_4,
      size_64K_hashed_addr_3_3, size_64K_hashed_addr_2_2, size_64K_hashed_addr_1_1,
      size_64K_hashed_addr_0_0
    )
    size_64K_hashed_tid0_addr_0_0 <= (tlb_tag0_q[74] ^ tlb_tag0_q[84])
    size_64K_hashed_tid0_addr_1_1 <= (tlb_tag0_q[75] ^ tlb_tag0_q[85])
    size_64K_hashed_tid0_addr_2_2 <= (tlb_tag0_q[76] ^ tlb_tag0_q[86])
    size_64K_hashed_tid0_addr_3_3 <= (tlb_tag0_q[77] ^ tlb_tag0_q[87])
    size_64K_hashed_tid0_addr_4_4 <= ((tlb_tag0_q[78] ^ tlb_tag0_q[81]) ^ tlb_tag0_q[88])
    size_64K_hashed_tid0_addr_5_5 <= ((tlb_tag0_q[79] ^ tlb_tag0_q[82]) ^ tlb_tag0_q[89])
    size_64K_hashed_tid0_addr_6_6 <= ((tlb_tag0_q[80] ^ tlb_tag0_q[83]) ^ tlb_tag0_q[90])
    size_64K_hashed_tid0_addr <= cat(
      size_64K_hashed_tid0_addr_6_6, size_64K_hashed_tid0_addr_5_5, size_64K_hashed_tid0_addr_4_4,
      size_64K_hashed_tid0_addr_3_3, size_64K_hashed_tid0_addr_2_2, size_64K_hashed_tid0_addr_1_1,
      size_64K_hashed_tid0_addr_0_0
    )
    size_4K_hashed_addr_0_0 <= (((tlb_tag0_q[70] ^ tlb_tag0_q[77]) ^ tlb_tag0_q[84]) ^ tlb_tag0_q[56])
    size_4K_hashed_addr_1_1 <= (((tlb_tag0_q[71] ^ tlb_tag0_q[78]) ^ tlb_tag0_q[85]) ^ tlb_tag0_q[57])
    size_4K_hashed_addr_2_2 <= (((tlb_tag0_q[72] ^ tlb_tag0_q[79]) ^ tlb_tag0_q[86]) ^ tlb_tag0_q[58])
    size_4K_hashed_addr_3_3 <= (((tlb_tag0_q[73] ^ tlb_tag0_q[80]) ^ tlb_tag0_q[87]) ^ tlb_tag0_q[59])
    size_4K_hashed_addr_4_4 <= (((tlb_tag0_q[74] ^ tlb_tag0_q[81]) ^ tlb_tag0_q[88]) ^ tlb_tag0_q[60])
    size_4K_hashed_addr_5_5 <= (((tlb_tag0_q[75] ^ tlb_tag0_q[82]) ^ tlb_tag0_q[89]) ^ tlb_tag0_q[61])
    size_4K_hashed_addr_6_6 <= (((tlb_tag0_q[76] ^ tlb_tag0_q[83]) ^ tlb_tag0_q[90]) ^ tlb_tag0_q[62])
    size_4K_hashed_addr <= cat(
      size_4K_hashed_addr_6_6, size_4K_hashed_addr_5_5, size_4K_hashed_addr_4_4,
      size_4K_hashed_addr_3_3, size_4K_hashed_addr_2_2, size_4K_hashed_addr_1_1,
      size_4K_hashed_addr_0_0
    )
    size_4K_hashed_tid0_addr_0_0 <= ((tlb_tag0_q[70] ^ tlb_tag0_q[77]) ^ tlb_tag0_q[84])
    size_4K_hashed_tid0_addr_1_1 <= ((tlb_tag0_q[71] ^ tlb_tag0_q[78]) ^ tlb_tag0_q[85])
    size_4K_hashed_tid0_addr_2_2 <= ((tlb_tag0_q[72] ^ tlb_tag0_q[79]) ^ tlb_tag0_q[86])
    size_4K_hashed_tid0_addr_3_3 <= ((tlb_tag0_q[73] ^ tlb_tag0_q[80]) ^ tlb_tag0_q[87])
    size_4K_hashed_tid0_addr_4_4 <= ((tlb_tag0_q[74] ^ tlb_tag0_q[81]) ^ tlb_tag0_q[88])
    size_4K_hashed_tid0_addr_5_5 <= ((tlb_tag0_q[75] ^ tlb_tag0_q[82]) ^ tlb_tag0_q[89])
    size_4K_hashed_tid0_addr_6_6 <= ((tlb_tag0_q[76] ^ tlb_tag0_q[83]) ^ tlb_tag0_q[90])
    size_4K_hashed_tid0_addr <= cat(
      size_4K_hashed_tid0_addr_6_6, size_4K_hashed_tid0_addr_5_5, size_4K_hashed_tid0_addr_4_4,
      size_4K_hashed_tid0_addr_3_3, size_4K_hashed_tid0_addr_2_2, size_4K_hashed_tid0_addr_1_1,
      size_4K_hashed_tid0_addr_0_0
    )
    snoop_val_d_1_1 <= mux((snoop_val_q[1] == lit(0, width: 1)), tlb_snoop_val, mux((snoop_req_taken_sig == lit(1, width: 1)), lit(0, width: 1), snoop_val_q[1]))
    snoop_val_d <= cat(snoop_val_d_1_1, tlb_seq_snoop_done_sig)
    _tlb_tag0_d_3_0_160 = ((ptereload_req_tag[3..0] & ptereload_req_taken_sig.replicate(4)) | (derat_req_emq & derat_req_taken_sig.replicate(4)))
    tlb_tag0_d_3_0 <= (_tlb_tag0_d_3_0_160 | (tlb_tag0_q[3..0] & (~any_req_taken_sig).replicate(4)))
    _tlb_tag0_d_4_4_161 = ((((ptereload_req_tag[4] & ptereload_req_taken_sig) | write_req_taken_sig) | read_req_taken_sig) | searchresv_req_taken_sig)
    _tlb_tag0_d_4_4_162 = (((_tlb_tag0_d_4_4_161 | search_req_taken_sig) | (ierat_req_nonspec & ierat_req_taken_sig)) | (derat_req_nonspec & derat_req_taken_sig))
    tlb_tag0_d_4_4 <= (_tlb_tag0_d_4_4_162 | (tlb_tag0_q[4] & (~any_req_taken_sig)))
    _tlb_tag0_d_11_5_163 = ((ptereload_req_tag[11..5] & ptereload_req_taken_sig.replicate(7)) | (ex1_itag_q & write_req_taken_sig.replicate(7)))
    _tlb_tag0_d_11_5_164 = ((_tlb_tag0_d_11_5_163 | (ex1_itag_q & read_req_taken_sig.replicate(7))) | (ex2_itag_q & searchresv_req_taken_sig.replicate(7)))
    _tlb_tag0_d_11_5_165 = ((_tlb_tag0_d_11_5_164 | (ex2_itag_q & search_req_taken_sig.replicate(7))) | (derat_req_itag & derat_req_taken_sig.replicate(7)))
    tlb_tag0_d_11_5 <= (_tlb_tag0_d_11_5_165 | (tlb_tag0_q[11..5] & (~any_req_taken_sig).replicate(7)))
    _tlb_tag0_d_13_13_166 = (((ex1_mas1_ts & write_req_taken_sig) | searchresv_req_taken_sig) | (ex2_ttype_q[1] & search_req_taken_sig))
    tlb_tag0_d_13_13 <= (_tlb_tag0_d_13_13_166 | (tlb_tag0_q[13] & (~any_req_taken_sig)))
    _tlb_tag0_d_14_14_167 = (((ptereload_req_tag[14] & ptereload_req_taken_sig) | (ex1_mas8_tgs & write_req_taken_sig)) | (tlb0cfg_pt & read_req_taken_sig))
    _tlb_tag0_d_14_14_168 = ((_tlb_tag0_d_14_14_167 | (tlb0cfg_pt & searchresv_req_taken_sig)) | (tlb0cfg_pt & search_req_taken_sig))
    _tlb_tag0_d_14_14_169 = ((_tlb_tag0_d_14_14_168 | (tlb0cfg_pt & ierat_req_taken_sig)) | (tlb0cfg_pt & derat_req_taken_sig))
    tlb_tag0_d_14_14 <= (_tlb_tag0_d_14_14_169 | (tlb_tag0_q[14] & (~any_req_taken_sig)))
    _tlb_tag0_d_15_15_170 = (((ptereload_req_tag[15] & ptereload_req_taken_sig) | (mmucfg_lrat & write_req_taken_sig)) | (mmucfg_lrat & read_req_taken_sig))
    _tlb_tag0_d_15_15_171 = ((_tlb_tag0_d_15_15_170 | (mmucfg_lrat & searchresv_req_taken_sig)) | (mmucfg_lrat & search_req_taken_sig))
    _tlb_tag0_d_15_15_172 = ((_tlb_tag0_d_15_15_171 | (mmucfg_lrat & ierat_req_taken_sig)) | (mmucfg_lrat & derat_req_taken_sig))
    tlb_tag0_d_15_15 <= (_tlb_tag0_d_15_15_172 | (tlb_tag0_q[15] & (~any_req_taken_sig)))
    _tlb_tag0_d_17_16_173 = ((ptereload_req_tag[17..16] & ptereload_req_taken_sig.replicate(2)) | (ex1_mas0_wq & write_req_taken_sig.replicate(2)))
    _tlb_tag0_d_17_16_174 = ((_tlb_tag0_d_17_16_173 | (ex1_mas0_wq & read_req_taken_sig.replicate(2))) | (ex2_mas0_wq & searchresv_req_taken_sig.replicate(2)))
    _tlb_tag0_d_17_16_175 = ((_tlb_tag0_d_17_16_174 | (ex2_mas0_wq & search_req_taken_sig.replicate(2))) | (ierat_req_dup & ierat_req_taken_sig.replicate(2)))
    tlb_tag0_d_17_16 <= ((_tlb_tag0_d_17_16_175 | (derat_req_dup & derat_req_taken_sig.replicate(2))) | (tlb_tag0_q[17..16] & (~any_req_taken_sig).replicate(2)))
    _tlb_tag0_d_18_18_176 = (((ptereload_req_tag[18] & ptereload_req_taken_sig) | (ex1_mas0_hes & write_req_taken_sig)) | (ex1_mas0_hes & read_req_taken_sig))
    _tlb_tag0_d_18_18_177 = ((_tlb_tag0_d_18_18_176 | (snoop_attr_q[15] & snoop_req_taken_sig)) | (ex2_mas0_hes & searchresv_req_taken_sig))
    _tlb_tag0_d_18_18_178 = (((_tlb_tag0_d_18_18_177 | (ex2_mas0_hes & search_req_taken_sig)) | ierat_req_taken_sig) | derat_req_taken_sig)
    tlb_tag0_d_18_18 <= (_tlb_tag0_d_18_18_178 | (tlb_tag0_q[18] & (~any_req_taken_sig)))
    _tlb_tag0_d_21_19_179 = ((ptereload_req_tag[21..19] & ptereload_req_taken_sig.replicate(3)) | (ex1_mas0_esel & write_req_taken_sig.replicate(3)))
    _tlb_tag0_d_21_19_180 = ((_tlb_tag0_d_21_19_179 | (ex1_mas0_esel & read_req_taken_sig.replicate(3))) | (ex2_mas0_esel & searchresv_req_taken_sig.replicate(3)))
    tlb_tag0_d_21_19 <= ((_tlb_tag0_d_21_19_180 | (ex2_mas0_esel & search_req_taken_sig.replicate(3))) | (tlb_tag0_q[21..19] & (~any_req_taken_sig).replicate(3)))
    _tlb_tag0_d_22_22_181 = (((ptereload_req_tag[22] & ptereload_req_taken_sig) | (ex1_mas0_atsel & write_req_taken_sig)) | (ex1_mas0_atsel & read_req_taken_sig))
    _tlb_tag0_d_22_22_182 = ((_tlb_tag0_d_22_22_181 | (ex2_mas0_atsel & searchresv_req_taken_sig)) | (ex2_mas0_atsel & search_req_taken_sig))
    tlb_tag0_d_22_22 <= (_tlb_tag0_d_22_22_182 | (tlb_tag0_q[22] & (~any_req_taken_sig)))
    _tlb_tag0_d_23_23_183 = (((ex1_mas1_ind & write_req_taken_sig) | (ex1_mas1_ind & read_req_taken_sig)) | (snoop_attr_q[0] & snoop_req_taken_sig))
    _tlb_tag0_d_23_23_184 = ((_tlb_tag0_d_23_23_183 | (ex2_mas1_ind & searchresv_req_taken_sig)) | (ex2_mas6_sind & search_req_taken_sig))
    tlb_tag0_d_23_23 <= (_tlb_tag0_d_23_23_184 | (tlb_tag0_q[23] & (~any_req_taken_sig)))
    _tlb_tag0_d_31_24_185 = ((ptereload_req_tag[31..24] & ptereload_req_taken_sig.replicate(8)) | (ex1_mas8_tlpid & write_req_taken_sig.replicate(8)))
    _tlb_tag0_d_31_24_186 = ((_tlb_tag0_d_31_24_185 | (ex1_mas8_tlpid & read_req_taken_sig.replicate(8))) | (snoop_attr_q[8..1] & snoop_req_taken_sig.replicate(8)))
    _tlb_tag0_d_31_24_187 = ((_tlb_tag0_d_31_24_186 | (ex2_mas5_slpid & searchresv_req_taken_sig.replicate(8))) | (ex2_mas5_slpid & search_req_taken_sig.replicate(8)))
    _tlb_tag0_d_31_24_188 = ((_tlb_tag0_d_31_24_187 | (lpidr & ierat_req_taken_sig.replicate(8))) | (derat_req_lpid & derat_req_taken_sig.replicate(8)))
    tlb_tag0_d_31_24 <= (_tlb_tag0_d_31_24_188 | (tlb_tag0_q[31..24] & (~any_req_taken_sig).replicate(8)))
    tlb_tag0_d_32_32 <= (ptereload_req_taken_sig | ((tlb_tag0_q[32] & (~tlb_seq_any_done_sig)) & (~tlb_seq_abort)))
    tlb_tag0_d_33_33 <= (write_req_taken_sig | ((tlb_tag0_q[33] & (~tlb_seq_any_done_sig)) & (~tlb_seq_abort)))
    tlb_tag0_d_34_34 <= (read_req_taken_sig | ((tlb_tag0_q[34] & (~tlb_seq_any_done_sig)) & (~tlb_seq_abort)))
    tlb_tag0_d_35_35 <= (snoop_req_taken_sig | ((tlb_tag0_q[35] & (~tlb_seq_any_done_sig)) & (~tlb_seq_abort)))
    tlb_tag0_d_36_36 <= (searchresv_req_taken_sig | ((tlb_tag0_q[36] & (~tlb_seq_any_done_sig)) & (~tlb_seq_abort)))
    tlb_tag0_d_37_37 <= (search_req_taken_sig | ((tlb_tag0_q[37] & (~tlb_seq_any_done_sig)) & (~tlb_seq_abort)))
    tlb_tag0_d_38_38 <= ((ierat_req_taken_sig | (ptereload_req_tag[38] & ptereload_req_taken_sig)) | ((tlb_tag0_q[38] & (~tlb_seq_any_done_sig)) & (~tlb_seq_abort)))
    tlb_tag0_d_39_39 <= ((derat_req_taken_sig | (ptereload_req_tag[39] & ptereload_req_taken_sig)) | ((tlb_tag0_q[39] & (~tlb_seq_any_done_sig)) & (~tlb_seq_abort)))
    _tlb_tag0_d_43_40_189 = ((cat(lit(0, width: 1), ptereload_req_pte[11..9]) & ptereload_req_taken_sig.replicate(4)) | (ex1_mas1_tsize & write_req_taken_sig.replicate(4)))
    _tlb_tag0_d_43_40_190 = ((_tlb_tag0_d_43_40_189 | (ex1_mas1_tsize & read_req_taken_sig.replicate(4))) | (snoop_attr_q[20..17] & snoop_req_taken_sig.replicate(4)))
    _tlb_tag0_d_43_40_191 = ((_tlb_tag0_d_43_40_190 | (mmucr2[3..0] & searchresv_req_taken_sig.replicate(4))) | (mmucr2[3..0] & search_req_taken_sig.replicate(4)))
    _tlb_tag0_d_43_40_192 = ((_tlb_tag0_d_43_40_191 | (mmucr2[3..0] & ierat_req_taken_sig.replicate(4))) | (mmucr2[3..0] & derat_req_taken_sig.replicate(4)))
    tlb_tag0_d_43_40 <= (_tlb_tag0_d_43_40_192 | (tlb_tag0_q[43..40] & (~any_req_taken_sig).replicate(4)))
    _tlb_tag0_d_45_44_193 = ((ptereload_req_tag[45..44] & ptereload_req_taken_sig.replicate(2)) | snoop_req_taken_sig.replicate(2))
    _tlb_tag0_d_45_44_194 = ((_tlb_tag0_d_45_44_193 | (ierat_req_thdid[1..0] & ierat_req_taken_sig.replicate(2))) | (derat_req_thdid[1..0] & derat_req_taken_sig.replicate(2)))
    _tlb_tag0_d_45_44_195 = (tlb_tag0_q[45..44] & (((~tlb_seq_any_done_sig) & (~any_req_taken_sig)) & (~tlb_seq_abort)).replicate(2))
    tlb_tag0_d_45_44 <= (_tlb_tag0_d_45_44_194 | _tlb_tag0_d_45_44_195)
    _tlb_tag0_d_47_46_196 = ((ptereload_req_tag[47..46] & ptereload_req_taken_sig.replicate(2)) | (ex1_valid_q & write_req_taken_sig.replicate(2)))
    _tlb_tag0_d_47_46_197 = ((_tlb_tag0_d_47_46_196 | (ex1_valid_q & read_req_taken_sig.replicate(2))) | snoop_req_taken_sig.replicate(2))
    _tlb_tag0_d_47_46_198 = ((_tlb_tag0_d_47_46_197 | (ex2_valid_q & searchresv_req_taken_sig.replicate(2))) | (ex2_valid_q & search_req_taken_sig.replicate(2)))
    _tlb_tag0_d_47_46_199 = ((_tlb_tag0_d_47_46_198 | (ierat_req_thdid[3..2] & ierat_req_taken_sig.replicate(2))) | (derat_req_thdid[3..2] & derat_req_taken_sig.replicate(2)))
    _tlb_tag0_d_47_46_200 = (((tlb_tag0_q[47..46] & (~tlb_ctl_tag1_flush_sig)) & (~tlb_ctl_tag2_flush_sig)) & (~tlb_ctl_tag3_flush_sig))
    _tlb_tag0_d_47_46_201 = ((_tlb_tag0_d_47_46_200 & (~tlb_ctl_tag4_flush_sig)) & (((~tlb_seq_any_done_sig) & (~any_req_taken_sig)) & (~tlb_seq_abort)).replicate(2))
    tlb_tag0_d_47_46 <= (_tlb_tag0_d_47_46_199 | _tlb_tag0_d_47_46_201)
    _tlb_tag0_d_51_48_202 = ((ptereload_req_tag[51..48] & ptereload_req_taken_sig.replicate(4)) | (ex1_state_q[4..1] & write_req_taken_sig.replicate(4)))
    _tlb_tag0_d_51_48_203 = (cat(lit(0, width: 1), snoop_attr_q[30..29], lit(0, width: 1)) & snoop_req_taken_sig.replicate(4))
    _tlb_tag0_d_51_48_204 = ((_tlb_tag0_d_51_48_202 | (ex1_state_q[4..1] & read_req_taken_sig.replicate(4))) | _tlb_tag0_d_51_48_203)
    _tlb_tag0_d_51_48_205 = ((_tlb_tag0_d_51_48_204 | (ex2_mas5_1_state & searchresv_req_taken_sig.replicate(4))) | (ex2_mas5_6_state & search_req_taken_sig.replicate(4)))
    _tlb_tag0_d_51_48_206 = ((_tlb_tag0_d_51_48_205 | (ierat_req_state & ierat_req_taken_sig.replicate(4))) | (derat_req_state & derat_req_taken_sig.replicate(4)))
    tlb_tag0_d_51_48 <= (_tlb_tag0_d_51_48_206 | (tlb_tag0_q[51..48] & (~any_req_taken_sig).replicate(4)))
    _tlb_tag0_d_53_52_207 = ((ptereload_req_tag[53..52] & ptereload_req_taken_sig.replicate(2)) | (ex1_mmucr3_class & write_req_taken_sig.replicate(2)))
    _tlb_tag0_d_53_52_208 = ((_tlb_tag0_d_53_52_207 | (snoop_attr_q[32..31] & snoop_req_taken_sig.replicate(2))) | (derat_req_ttype & derat_req_taken_sig.replicate(2)))
    tlb_tag0_d_53_52 <= (_tlb_tag0_d_53_52_208 | (tlb_tag0_q[53..52] & (~any_req_taken_sig).replicate(2)))
    _tlb_tag0_d_55_54_209 = ((cat(ptereload_req_pte[0], ptereload_req_tag[54]) & ptereload_req_taken_sig.replicate(2)) | (cat(ex1_mas1_v, ex1_mas1_iprot) & write_req_taken_sig.replicate(2)))
    tlb_tag0_d_55_54 <= ((_tlb_tag0_d_55_54_209 | (snoop_attr_q[34..33] & snoop_req_taken_sig.replicate(2))) | (tlb_tag0_q[55..54] & (~any_req_taken_sig).replicate(2)))
    _tlb_tag0_d_69_56_210 = ((ptereload_req_tag[69..56] & ptereload_req_taken_sig.replicate(14)) | (ex1_mas1_tid & write_req_taken_sig.replicate(14)))
    _tlb_tag0_d_69_56_211 = ((_tlb_tag0_d_69_56_210 | (ex1_mas1_tid & read_req_taken_sig.replicate(14))) | (cat(snoop_attr_q[14..9], snoop_attr_q[28..21]) & snoop_req_taken_sig.replicate(14)))
    _tlb_tag0_d_69_56_212 = ((_tlb_tag0_d_69_56_211 | (ex2_mas1_tid & searchresv_req_taken_sig.replicate(14))) | (ex2_mas6_spid & search_req_taken_sig.replicate(14)))
    _tlb_tag0_d_69_56_213 = ((_tlb_tag0_d_69_56_212 | (ierat_req_pid & ierat_req_taken_sig.replicate(14))) | (derat_req_pid & derat_req_taken_sig.replicate(14)))
    tlb_tag0_d_69_56 <= (_tlb_tag0_d_69_56_213 | (tlb_tag0_q[69..56] & (~any_req_taken_sig).replicate(14)))
    _tlb_tag0_d_121_70_214 = (cat((ex1_mas2_epn[51..20] & ex1_state_q[1].replicate(32)), ex1_mas2_epn[19..0]) & write_req_taken_sig.replicate(52))
    _tlb_tag0_d_121_70_215 = (cat((ex1_mas2_epn[51..20] & ex1_state_q[1].replicate(32)), ex1_mas2_epn[19..0]) & read_req_taken_sig.replicate(52))
    _tlb_tag0_d_121_70_216 = (((ptereload_req_tag[121..70] & ptereload_req_taken_sig.replicate(52)) | _tlb_tag0_d_121_70_214) | _tlb_tag0_d_121_70_215)
    _tlb_tag0_d_121_70_217 = ((_tlb_tag0_d_121_70_216 | (snoop_vpn_q & snoop_req_taken_sig.replicate(52))) | (xu_mm_ex2_epn & searchresv_req_taken_sig.replicate(52)))
    _tlb_tag0_d_121_70_218 = ((_tlb_tag0_d_121_70_217 | (xu_mm_ex2_epn & search_req_taken_sig.replicate(52))) | (ierat_req_epn & ierat_req_taken_sig.replicate(52)))
    tlb_tag0_d_121_70 <= ((_tlb_tag0_d_121_70_218 | (derat_req_epn & derat_req_taken_sig.replicate(52))) | (tlb_tag0_q[121..70] & (~any_req_taken_sig).replicate(52)))
    tlb_tag0_d <= cat(
      tlb_tag0_d_121_70, tlb_tag0_d_69_56, tlb_tag0_d_55_54, tlb_tag0_d_53_52, tlb_tag0_d_51_48,
      tlb_tag0_d_47_46, tlb_tag0_d_45_44, tlb_tag0_d_43_40, tlb_tag0_d_39_39, tlb_tag0_d_38_38,
      tlb_tag0_d_37_37, tlb_tag0_d_36_36, tlb_tag0_d_35_35, tlb_tag0_d_34_34, tlb_tag0_d_33_33,
      tlb_tag0_d_32_32, tlb_tag0_d_31_24, tlb_tag0_d_23_23, tlb_tag0_d_22_22, tlb_tag0_d_21_19,
      tlb_tag0_d_18_18, tlb_tag0_d_17_16, tlb_tag0_d_15_15, tlb_tag0_d_14_14, tlb_tag0_d_13_13,
      lit(0, width: 1), tlb_tag0_d_11_5, tlb_tag0_d_4_4, tlb_tag0_d_3_0
    )
    tlb_tag1_d_3_0 <= tlb_tag0_q[3..0]
    tlb_tag1_d_4_4 <= tlb_tag0_q[4]
    tlb_tag1_d_11_5 <= tlb_tag0_q[11..5]
    tlb_tag1_d_13_13 <= tlb_tag0_q[13]
    tlb_tag1_d_14_14 <= tlb_tag0_q[14]
    tlb_tag1_d_15_15 <= tlb_tag0_q[15]
    tlb_tag1_d_17_16 <= tlb_tag0_q[17..16]
    tlb_tag1_d_18_18 <= tlb_tag0_q[18]
    tlb_tag1_d_21_19 <= (((reduce_or(tlb_tag0_q[39..36]) & (~tlb_tag0_q[32])).replicate(3) & tlb_seq_esel) | ((tlb_tag0_q[32] | (~reduce_or(tlb_tag0_q[39..36]))).replicate(3) & tlb_tag0_q[21..19]))
    tlb_tag1_d_22_22 <= tlb_tag0_q[22]
    tlb_tag1_d_23_23 <= ((reduce_or(tlb_tag0_q[39..38]) & tlb_seq_ind) | ((~reduce_or(tlb_tag0_q[39..38])) & tlb_tag0_q[23]))
    tlb_tag1_d_31_24 <= tlb_tag0_q[31..24]
    _tlb_tag1_d_39_32_219 = (((tlb_seq_ierat_done_sig == lit(1, width: 1)) | (tlb_seq_derat_done_sig == lit(1, width: 1))) | (tlb_seq_snoop_done_sig == lit(1, width: 1)))
    _tlb_tag1_d_39_32_220 = ((_tlb_tag1_d_39_32_219 | (tlb_seq_search_done_sig == lit(1, width: 1))) | (tlb_seq_searchresv_done_sig == lit(1, width: 1)))
    _tlb_tag1_d_39_32_221 = ((_tlb_tag1_d_39_32_220 | (tlb_seq_read_done_sig == lit(1, width: 1))) | (tlb_seq_write_done_sig == lit(1, width: 1)))
    _tlb_tag1_d_39_32_222 = ((_tlb_tag1_d_39_32_221 | (tlb_seq_ptereload_done_sig == lit(1, width: 1))) | (tlb_seq_abort == lit(1, width: 1)))
    tlb_tag1_d_39_32 <= mux(_tlb_tag1_d_39_32_222, lit(0, width: 8), tlb_tag0_q[39..32])
    tlb_tag1_d_43_40 <= (((reduce_or(tlb_tag0_q[39..36]) & (~tlb_tag0_q[32])).replicate(4) & tlb_seq_pgsize) | ((tlb_tag0_q[32] | (~reduce_or(tlb_tag0_q[39..36]))).replicate(4) & tlb_tag0_q[43..40]))
    _tlb_tag1_d_45_44_223 = (((tlb_tag4_hit_or_parerr == lit(1, width: 1)) | (tlb_tag4_endflag == lit(1, width: 1))) & (tlb_tag0_q[32] == lit(0, width: 1)))
    _tlb_tag1_d_45_44_224 = (((tlb_tag0_q[38] == lit(1, width: 1)) | (tlb_tag0_q[39] == lit(1, width: 1))) | (tlb_tag0_q[37] == lit(1, width: 1)))
    _tlb_tag1_d_45_44_225 = ((_tlb_tag1_d_45_44_223 & (_tlb_tag1_d_45_44_224 | (tlb_tag0_q[36] == lit(1, width: 1)))) | ((tlb_tag4_endflag == lit(1, width: 1)) & (tlb_tag0_q[35] == lit(1, width: 1))))
    _tlb_tag1_d_45_44_226 = ((_tlb_tag1_d_45_44_225 | (tlb_seq_any_done_sig == lit(1, width: 1))) | (tlb_seq_abort == lit(1, width: 1)))
    tlb_tag1_d_45_44 <= mux(_tlb_tag1_d_45_44_226, lit(0, width: 2), tlb_tag0_q[45..44])
    tlb_tag1_d_47_46 <= mux(_tlb_tag1_d_45_44_226, lit(0, width: 2), (_tlb_tag0_d_47_46_200 & (~tlb_ctl_tag4_flush_sig)))
    tlb_tag1_d_51_48 <= tlb_tag0_q[51..48]
    tlb_tag1_d_53_52 <= tlb_tag0_q[53..52]
    tlb_tag1_d_55_54 <= (((reduce_or(tlb_tag0_q[39..36]).replicate(2) & (~tlb_tag0_q[32]).replicate(2)) & tlb_seq_is) | (reduce_or(tlb_tag0_q[35..32]).replicate(2) & tlb_tag0_q[55..54]))
    tlb_tag1_d_69_56 <= tlb_tag0_q[69..56]
    tlb_tag1_d_121_70 <= tlb_tag0_q[121..70]
    tlb_tag1_d <= cat(
      tlb_tag1_d_121_70, tlb_tag1_d_69_56, tlb_tag1_d_55_54, tlb_tag1_d_53_52, tlb_tag1_d_51_48,
      tlb_tag1_d_47_46, tlb_tag1_d_45_44, tlb_tag1_d_43_40, tlb_tag1_d_39_32, tlb_tag1_d_31_24,
      tlb_tag1_d_23_23, tlb_tag1_d_22_22, tlb_tag1_d_21_19, tlb_tag1_d_18_18, tlb_tag1_d_17_16,
      tlb_tag1_d_15_15, tlb_tag1_d_14_14, tlb_tag1_d_13_13, tlb_seq_endflag, tlb_tag1_d_11_5,
      tlb_tag1_d_4_4, tlb_tag1_d_3_0
    )
    tlb_tag2_d_3_0 <= tlb_tag1_q[3..0]
    tlb_tag2_d_4_4 <= tlb_tag1_q[4]
    tlb_tag2_d_11_5 <= tlb_tag1_q[11..5]
    tlb_tag2_d_12_12 <= tlb_tag1_q[12]
    tlb_tag2_d_13_13 <= tlb_tag1_q[13]
    tlb_tag2_d_14_14 <= tlb_tag1_q[14]
    tlb_tag2_d_15_15 <= tlb_tag1_q[15]
    tlb_tag2_d_17_16 <= tlb_tag1_q[17..16]
    tlb_tag2_d_18_18 <= tlb_tag1_q[18]
    tlb_tag2_d_21_19 <= tlb_tag1_q[21..19]
    tlb_tag2_d_22_22 <= tlb_tag1_q[22]
    tlb_tag2_d_23_23 <= tlb_tag1_q[23]
    tlb_tag2_d_31_24 <= tlb_tag1_q[31..24]
    tlb_tag2_d_39_32 <= mux(_tlb_tag1_d_39_32_222, lit(0, width: 8), tlb_tag1_q[39..32])
    tlb_tag2_d_43_40 <= tlb_tag1_q[43..40]
    _tlb_tag2_d_45_44_227 = (((tlb_tag4_hit_or_parerr == lit(1, width: 1)) | (tlb_tag4_endflag == lit(1, width: 1))) & (tlb_tag1_q[32] == lit(0, width: 1)))
    _tlb_tag2_d_45_44_228 = (((tlb_tag1_q[38] == lit(1, width: 1)) | (tlb_tag1_q[39] == lit(1, width: 1))) | (tlb_tag1_q[37] == lit(1, width: 1)))
    _tlb_tag2_d_45_44_229 = ((_tlb_tag2_d_45_44_227 & (_tlb_tag2_d_45_44_228 | (tlb_tag1_q[36] == lit(1, width: 1)))) | ((tlb_tag4_endflag == lit(1, width: 1)) & (tlb_tag1_q[35] == lit(1, width: 1))))
    _tlb_tag2_d_45_44_230 = ((_tlb_tag2_d_45_44_229 | (tlb_seq_any_done_sig == lit(1, width: 1))) | (tlb_seq_abort == lit(1, width: 1)))
    tlb_tag2_d_45_44 <= mux(_tlb_tag2_d_45_44_230, lit(0, width: 2), tlb_tag1_q[45..44])
    _tlb_tag2_d_47_46_231 = (((tlb_tag1_q[47..46] & (~tlb_ctl_tag2_flush_sig)) & (~tlb_ctl_tag3_flush_sig)) & (~tlb_ctl_tag4_flush_sig))
    tlb_tag2_d_47_46 <= mux(_tlb_tag2_d_45_44_230, lit(0, width: 2), _tlb_tag2_d_47_46_231)
    tlb_tag2_d_51_48 <= tlb_tag1_q[51..48]
    tlb_tag2_d_53_52 <= tlb_tag1_q[53..52]
    tlb_tag2_d_55_54 <= tlb_tag1_q[55..54]
    tlb_tag2_d_69_56 <= tlb_tag1_q[69..56]
    tlb_tag2_d_73_70 <= (tlb_tag1_q[73..70] & ((~tlb_tag1_pgsize_gte_64kb) | (~tlb_tag1_q[32])).replicate(4))
    tlb_tag2_d_77_74 <= (tlb_tag1_q[77..74] & ((~tlb_tag1_pgsize_gte_1mb) | (~tlb_tag1_q[32])).replicate(4))
    tlb_tag2_d_81_78 <= (tlb_tag1_q[81..78] & ((~tlb_tag1_pgsize_eq_16mb) | (~tlb_tag1_q[32])).replicate(4))
    tlb_tag2_d_121_82 <= tlb_tag1_q[121..82]
    tlb_tag2_d <= cat(
      tlb_tag2_d_121_82, tlb_tag2_d_81_78, tlb_tag2_d_77_74, tlb_tag2_d_73_70, tlb_tag2_d_69_56,
      tlb_tag2_d_55_54, tlb_tag2_d_53_52, tlb_tag2_d_51_48, tlb_tag2_d_47_46, tlb_tag2_d_45_44,
      tlb_tag2_d_43_40, tlb_tag2_d_39_32, tlb_tag2_d_31_24, tlb_tag2_d_23_23, tlb_tag2_d_22_22,
      tlb_tag2_d_21_19, tlb_tag2_d_18_18, tlb_tag2_d_17_16, tlb_tag2_d_15_15, tlb_tag2_d_14_14,
      tlb_tag2_d_13_13, tlb_tag2_d_12_12, tlb_tag2_d_11_5, tlb_tag2_d_4_4, tlb_tag2_d_3_0
    )
    _tlb_write_d_0_0_232 = (((reduce_or(ex6_valid_q) == lit(1, width: 1)) & (ex6_ttype_q[3] == lit(1, width: 1))) & (ex6_state_q[4] == lit(0, width: 1)))
    _tlb_write_d_0_0_233 = (((ex6_state_q[3] == lit(1, width: 1)) & (lrat_tag4_hit_status == lit(12, width: 4))) & ((lru_tag4_dataout[12] == lit(0, width: 1)) | (lru_tag4_dataout[4] == lit(0, width: 1))))
    _tlb_write_d_0_0_234 = ((_tlb_write_d_0_0_233 & (tlb_tag4_is[0] == lit(0, width: 1))) & (tlb0cfg_gtwe == lit(1, width: 1)))
    _tlb_write_d_0_0_235 = (((ex6_state_q[3] == lit(0, width: 1)) & (tlb_tag4_atsel == lit(0, width: 1))) | (_tlb_write_d_0_0_234 & (ex6_dgtmi_state == lit(0, width: 1))))
    _tlb_write_d_0_0_236 = ((reduce_or((ex6_valid_q & tlb_resv_match_vec_q)) == lit(1, width: 1)) & (tlb_tag4_wq == lit(1, width: 2)))
    _tlb_write_d_0_0_237 = (((_tlb_write_d_0_0_236 & (mmucfg_twc == lit(1, width: 1))) | (tlb_tag4_wq == lit(0, width: 2))) | (tlb_tag4_wq == lit(3, width: 2)))
    _tlb_write_d_0_0_238 = (((_tlb_write_d_0_0_232 & (ex6_illeg_instr_q[0] == lit(0, width: 1))) & _tlb_write_d_0_0_235) & _tlb_write_d_0_0_237)
    _tlb_write_d_0_0_239 = ((_tlb_write_d_0_0_238 & (tlb_tag4_hes == lit(1, width: 1))) & (lru_tag4_dataout[11] == lit(1, width: 1)))
    _tlb_write_d_0_0_240 = ((_tlb_write_d_0_0_232 & (ex6_illeg_instr_q[0] == lit(0, width: 1))) & (ex6_state_q[3] == lit(0, width: 1)))
    _tlb_write_d_0_0_241 = (((_tlb_write_d_0_0_240 & (tlb_tag4_atsel == lit(0, width: 1))) & _tlb_write_d_0_0_237) & (tlb_tag4_hes == lit(0, width: 1)))
    _tlb_write_d_0_0_242 = ((tlb_tag4_gs == lit(0, width: 1)) | ((tlb_tag4_gs == lit(1, width: 1)) & (lrat_tag4_hit_status == lit(12, width: 4))))
    _tlb_write_d_0_0_243 = (((tlb_tag4_ptereload == lit(1, width: 1)) & _tlb_write_d_0_0_242) & (lru_tag4_dataout[11] == lit(1, width: 1)))
    _tlb_write_d_0_0_244 = ((_tlb_write_d_0_0_243 & (lru_tag4_dataout[9] == lit(1, width: 1))) & ((lru_tag4_dataout[12] == lit(0, width: 1)) | (lru_tag4_dataout[4] == lit(0, width: 1))))
    _tlb_write_d_0_0_245 = ((_tlb_write_d_0_0_244 & (tlb_tag4_wq == lit(2, width: 2))) & (tlb_tag4_is[1] == lit(1, width: 1)))
    _tlb_write_d_0_0_246 = mux((_tlb_write_d_0_0_245 & (tlb_tag4_pt == lit(1, width: 1))), lit(1, width: 1), tlb_tag4_parerr_write[0])
    _tlb_write_d_0_0_247 = mux((_tlb_write_d_0_0_241 & (tlb_tag4_esel[1..0] == lit(3, width: 2))), lit(1, width: 1), _tlb_write_d_0_0_246)
    tlb_write_d_0_0 <= mux((_tlb_write_d_0_0_239 & (lru_tag4_dataout[9] == lit(1, width: 1))), lit(1, width: 1), _tlb_write_d_0_0_247)
    _tlb_write_d_1_1_248 = (((ex6_state_q[3] == lit(1, width: 1)) & (lrat_tag4_hit_status == lit(12, width: 4))) & ((lru_tag4_dataout[13] == lit(0, width: 1)) | (lru_tag4_dataout[5] == lit(0, width: 1))))
    _tlb_write_d_1_1_249 = ((_tlb_write_d_1_1_248 & (tlb_tag4_is[0] == lit(0, width: 1))) & (tlb0cfg_gtwe == lit(1, width: 1)))
    _tlb_write_d_1_1_250 = (((ex6_state_q[3] == lit(0, width: 1)) & (tlb_tag4_atsel == lit(0, width: 1))) | (_tlb_write_d_1_1_249 & (ex6_dgtmi_state == lit(0, width: 1))))
    _tlb_write_d_1_1_251 = (((_tlb_write_d_0_0_232 & (ex6_illeg_instr_q[0] == lit(0, width: 1))) & _tlb_write_d_1_1_250) & _tlb_write_d_0_0_237)
    _tlb_write_d_1_1_252 = ((_tlb_write_d_1_1_251 & (tlb_tag4_hes == lit(1, width: 1))) & (lru_tag4_dataout[11] == lit(1, width: 1)))
    _tlb_write_d_1_1_253 = ((_tlb_write_d_0_0_243 & (lru_tag4_dataout[9] == lit(0, width: 1))) & ((lru_tag4_dataout[13] == lit(0, width: 1)) | (lru_tag4_dataout[5] == lit(0, width: 1))))
    _tlb_write_d_1_1_254 = ((_tlb_write_d_1_1_253 & (tlb_tag4_wq == lit(2, width: 2))) & (tlb_tag4_is[1] == lit(1, width: 1)))
    _tlb_write_d_1_1_255 = mux((_tlb_write_d_1_1_254 & (tlb_tag4_pt == lit(1, width: 1))), lit(1, width: 1), tlb_tag4_parerr_write[1])
    _tlb_write_d_1_1_256 = mux((_tlb_write_d_0_0_241 & (tlb_tag4_esel[1..0] == lit(2, width: 2))), lit(1, width: 1), _tlb_write_d_1_1_255)
    tlb_write_d_1_1 <= mux((_tlb_write_d_1_1_252 & (lru_tag4_dataout[9] == lit(0, width: 1))), lit(1, width: 1), _tlb_write_d_1_1_256)
    _tlb_write_d_2_2_257 = (((ex6_state_q[3] == lit(1, width: 1)) & (lrat_tag4_hit_status == lit(12, width: 4))) & ((lru_tag4_dataout[14] == lit(0, width: 1)) | (lru_tag4_dataout[6] == lit(0, width: 1))))
    _tlb_write_d_2_2_258 = ((_tlb_write_d_2_2_257 & (tlb_tag4_is[0] == lit(0, width: 1))) & (tlb0cfg_gtwe == lit(1, width: 1)))
    _tlb_write_d_2_2_259 = (((ex6_state_q[3] == lit(0, width: 1)) & (tlb_tag4_atsel == lit(0, width: 1))) | (_tlb_write_d_2_2_258 & (ex6_dgtmi_state == lit(0, width: 1))))
    _tlb_write_d_2_2_260 = (((_tlb_write_d_0_0_232 & (ex6_illeg_instr_q[0] == lit(0, width: 1))) & _tlb_write_d_2_2_259) & _tlb_write_d_0_0_237)
    _tlb_write_d_2_2_261 = ((_tlb_write_d_2_2_260 & (tlb_tag4_hes == lit(1, width: 1))) & (lru_tag4_dataout[11] == lit(0, width: 1)))
    _tlb_write_d_2_2_262 = (((tlb_tag4_ptereload == lit(1, width: 1)) & _tlb_write_d_0_0_242) & (lru_tag4_dataout[11..10] == lit(1, width: 2)))
    _tlb_write_d_2_2_263 = (_tlb_write_d_2_2_262 & ((lru_tag4_dataout[14] == lit(0, width: 1)) | (lru_tag4_dataout[6] == lit(0, width: 1))))
    _tlb_write_d_2_2_264 = ((_tlb_write_d_2_2_263 & (tlb_tag4_wq == lit(2, width: 2))) & (tlb_tag4_is[1] == lit(1, width: 1)))
    _tlb_write_d_2_2_265 = mux((_tlb_write_d_2_2_264 & (tlb_tag4_pt == lit(1, width: 1))), lit(1, width: 1), tlb_tag4_parerr_write[2])
    _tlb_write_d_2_2_266 = mux((_tlb_write_d_0_0_241 & (tlb_tag4_esel[1..0] == lit(1, width: 2))), lit(1, width: 1), _tlb_write_d_2_2_265)
    tlb_write_d_2_2 <= mux((_tlb_write_d_2_2_261 & (lru_tag4_dataout[10] == lit(1, width: 1))), lit(1, width: 1), _tlb_write_d_2_2_266)
    _tlb_write_d_3_3_267 = (((ex6_state_q[3] == lit(1, width: 1)) & (lrat_tag4_hit_status == lit(12, width: 4))) & ((lru_tag4_dataout[15] == lit(0, width: 1)) | (lru_tag4_dataout[7] == lit(0, width: 1))))
    _tlb_write_d_3_3_268 = ((_tlb_write_d_3_3_267 & (tlb_tag4_is[0] == lit(0, width: 1))) & (tlb0cfg_gtwe == lit(1, width: 1)))
    _tlb_write_d_3_3_269 = (((ex6_state_q[3] == lit(0, width: 1)) & (tlb_tag4_atsel == lit(0, width: 1))) | (_tlb_write_d_3_3_268 & (ex6_dgtmi_state == lit(0, width: 1))))
    _tlb_write_d_3_3_270 = (((_tlb_write_d_0_0_232 & (ex6_illeg_instr_q[0] == lit(0, width: 1))) & _tlb_write_d_3_3_269) & _tlb_write_d_0_0_237)
    _tlb_write_d_3_3_271 = ((_tlb_write_d_3_3_270 & (tlb_tag4_hes == lit(1, width: 1))) & (lru_tag4_dataout[11] == lit(0, width: 1)))
    _tlb_write_d_3_3_272 = (((tlb_tag4_ptereload == lit(1, width: 1)) & _tlb_write_d_0_0_242) & (lru_tag4_dataout[11] == lit(0, width: 1)))
    _tlb_write_d_3_3_273 = ((_tlb_write_d_3_3_272 & (lru_tag4_dataout[10] == lit(0, width: 1))) & ((lru_tag4_dataout[15] == lit(0, width: 1)) | (lru_tag4_dataout[7] == lit(0, width: 1))))
    _tlb_write_d_3_3_274 = ((_tlb_write_d_3_3_273 & (tlb_tag4_wq == lit(2, width: 2))) & (tlb_tag4_is[1] == lit(1, width: 1)))
    _tlb_write_d_3_3_275 = mux((_tlb_write_d_3_3_274 & (tlb_tag4_pt == lit(1, width: 1))), lit(1, width: 1), tlb_tag4_parerr_write[3])
    _tlb_write_d_3_3_276 = mux((_tlb_write_d_0_0_241 & (tlb_tag4_esel[1..0] == lit(0, width: 2))), lit(1, width: 1), _tlb_write_d_3_3_275)
    tlb_write_d_3_3 <= mux((_tlb_write_d_3_3_271 & (lru_tag4_dataout[10] == lit(0, width: 1))), lit(1, width: 1), _tlb_write_d_3_3_276)
    tlb_write_d <= cat(tlb_write_d_3_3, tlb_write_d_2_2, tlb_write_d_1_1, tlb_write_d_0_0)
    _mas1_tsize_direct_0_0_277 = (((mas1_1_tsize == lit(1, width: 4)) | (mas1_1_tsize == lit(3, width: 4))) | (mas1_1_tsize == lit(5, width: 4)))
    mas1_tsize_direct_0_0 <= ((_mas1_tsize_direct_0_0_277 | (mas1_1_tsize == lit(7, width: 4))) | (mas1_1_tsize == lit(10, width: 4)))
    _mas1_tsize_direct_1_1_278 = (((mas1_0_tsize == lit(1, width: 4)) | (mas1_0_tsize == lit(3, width: 4))) | (mas1_0_tsize == lit(5, width: 4)))
    mas1_tsize_direct_1_1 <= ((_mas1_tsize_direct_1_1_278 | (mas1_0_tsize == lit(7, width: 4))) | (mas1_0_tsize == lit(10, width: 4)))
    mas1_tsize_direct <= cat(mas1_tsize_direct_1_1, mas1_tsize_direct_0_0)
    mas1_tsize_indirect_0_0 <= ((mas1_1_tsize == lit(5, width: 4)) | (mas1_1_tsize == lit(9, width: 4)))
    mas1_tsize_indirect_1_1 <= ((mas1_0_tsize == lit(5, width: 4)) | (mas1_0_tsize == lit(9, width: 4)))
    mas1_tsize_indirect <= cat(mas1_tsize_indirect_1_1, mas1_tsize_indirect_0_0)
    _mas1_tsize_lrat_0_0_279 = (((mas1_1_tsize == lit(5, width: 4)) | (mas1_1_tsize == lit(7, width: 4))) | (mas1_1_tsize == lit(9, width: 4)))
    _mas1_tsize_lrat_0_0_280 = ((_mas1_tsize_lrat_0_0_279 | (mas1_1_tsize == lit(10, width: 4))) | (mas1_1_tsize == lit(11, width: 4)))
    _mas1_tsize_lrat_0_0_281 = ((_mas1_tsize_lrat_0_0_280 | (mas1_1_tsize == lit(12, width: 4))) | (mas1_1_tsize == lit(14, width: 4)))
    mas1_tsize_lrat_0_0 <= (_mas1_tsize_lrat_0_0_281 | (mas1_1_tsize == lit(15, width: 4)))
    _mas1_tsize_lrat_1_1_282 = (((mas1_0_tsize == lit(5, width: 4)) | (mas1_0_tsize == lit(7, width: 4))) | (mas1_0_tsize == lit(9, width: 4)))
    _mas1_tsize_lrat_1_1_283 = ((_mas1_tsize_lrat_1_1_282 | (mas1_0_tsize == lit(10, width: 4))) | (mas1_0_tsize == lit(11, width: 4)))
    _mas1_tsize_lrat_1_1_284 = ((_mas1_tsize_lrat_1_1_283 | (mas1_0_tsize == lit(12, width: 4))) | (mas1_0_tsize == lit(14, width: 4)))
    mas1_tsize_lrat_1_1 <= (_mas1_tsize_lrat_1_1_284 | (mas1_0_tsize == lit(15, width: 4)))
    mas1_tsize_lrat <= cat(mas1_tsize_lrat_1_1, mas1_tsize_lrat_0_0)
    _ex2_tlbre_mas1_tsize_not_supp_0_0_285 = ((mas1_tsize_direct_0_0 == lit(0, width: 1)) & ((mas1_1_ind == lit(0, width: 1)) | (tlb0cfg_ind == lit(0, width: 1))))
    _ex2_tlbre_mas1_tsize_not_supp_0_0_286 = (_ex2_tlbre_mas1_tsize_not_supp_0_0_285 & ((mas0_1_atsel == lit(0, width: 1)) | (ex2_state_q[3] == lit(1, width: 1))))
    _ex2_tlbre_mas1_tsize_not_supp_0_0_287 = (((mas1_tsize_indirect_0_0 == lit(0, width: 1)) & (mas1_1_ind == lit(1, width: 1))) & (tlb0cfg_ind == lit(1, width: 1)))
    _ex2_tlbre_mas1_tsize_not_supp_0_0_288 = (_ex2_tlbre_mas1_tsize_not_supp_0_0_287 & ((mas0_1_atsel == lit(0, width: 1)) | (ex2_state_q[3] == lit(1, width: 1))))
    ex2_tlbre_mas1_tsize_not_supp_0_0 <= (_ex2_tlbre_mas1_tsize_not_supp_0_0_286 | _ex2_tlbre_mas1_tsize_not_supp_0_0_288)
    _ex2_tlbre_mas1_tsize_not_supp_1_1_289 = ((mas1_tsize_direct_1_1 == lit(0, width: 1)) & ((mas1_0_ind == lit(0, width: 1)) | (tlb0cfg_ind == lit(0, width: 1))))
    _ex2_tlbre_mas1_tsize_not_supp_1_1_290 = (_ex2_tlbre_mas1_tsize_not_supp_1_1_289 & ((mas0_0_atsel == lit(0, width: 1)) | (ex2_state_q[3] == lit(1, width: 1))))
    _ex2_tlbre_mas1_tsize_not_supp_1_1_291 = (((mas1_tsize_indirect_1_1 == lit(0, width: 1)) & (mas1_0_ind == lit(1, width: 1))) & (tlb0cfg_ind == lit(1, width: 1)))
    _ex2_tlbre_mas1_tsize_not_supp_1_1_292 = (_ex2_tlbre_mas1_tsize_not_supp_1_1_291 & ((mas0_0_atsel == lit(0, width: 1)) | (ex2_state_q[3] == lit(1, width: 1))))
    ex2_tlbre_mas1_tsize_not_supp_1_1 <= (_ex2_tlbre_mas1_tsize_not_supp_1_1_290 | _ex2_tlbre_mas1_tsize_not_supp_1_1_292)
    ex2_tlbre_mas1_tsize_not_supp <= cat(ex2_tlbre_mas1_tsize_not_supp_1_1, ex2_tlbre_mas1_tsize_not_supp_0_0)
    _ex5_tlbre_mas1_tsize_not_supp_0_0_293 = (_ex2_tlbre_mas1_tsize_not_supp_0_0_285 & ((mas0_1_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    _ex5_tlbre_mas1_tsize_not_supp_0_0_294 = (_ex2_tlbre_mas1_tsize_not_supp_0_0_287 & ((mas0_1_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    ex5_tlbre_mas1_tsize_not_supp_0_0 <= (_ex5_tlbre_mas1_tsize_not_supp_0_0_293 | _ex5_tlbre_mas1_tsize_not_supp_0_0_294)
    _ex5_tlbre_mas1_tsize_not_supp_1_1_295 = (_ex2_tlbre_mas1_tsize_not_supp_1_1_289 & ((mas0_0_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    _ex5_tlbre_mas1_tsize_not_supp_1_1_296 = (_ex2_tlbre_mas1_tsize_not_supp_1_1_291 & ((mas0_0_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    ex5_tlbre_mas1_tsize_not_supp_1_1 <= (_ex5_tlbre_mas1_tsize_not_supp_1_1_295 | _ex5_tlbre_mas1_tsize_not_supp_1_1_296)
    ex5_tlbre_mas1_tsize_not_supp <= cat(ex5_tlbre_mas1_tsize_not_supp_1_1, ex5_tlbre_mas1_tsize_not_supp_0_0)
    _ex5_tlbwe_mas1_tsize_not_supp_0_0_297 = ((_ex2_tlbre_mas1_tsize_not_supp_0_0_285 & (mas0_1_wq != lit(2, width: 2))) & ((mas0_1_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    _ex5_tlbwe_mas1_tsize_not_supp_0_0_298 = ((_ex2_tlbre_mas1_tsize_not_supp_0_0_287 & (mas0_1_wq != lit(2, width: 2))) & ((mas0_1_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    _ex5_tlbwe_mas1_tsize_not_supp_0_0_299 = (((mas1_tsize_lrat_0_0 == lit(0, width: 1)) & (mas0_1_atsel == lit(1, width: 1))) & ((mas0_1_wq == lit(0, width: 2)) | (mas0_1_wq == lit(3, width: 2))))
    ex5_tlbwe_mas1_tsize_not_supp_0_0 <= ((_ex5_tlbwe_mas1_tsize_not_supp_0_0_297 | _ex5_tlbwe_mas1_tsize_not_supp_0_0_298) | (_ex5_tlbwe_mas1_tsize_not_supp_0_0_299 & (ex5_state_q[3] == lit(0, width: 1))))
    _ex5_tlbwe_mas1_tsize_not_supp_1_1_300 = ((_ex2_tlbre_mas1_tsize_not_supp_1_1_289 & (mas0_0_wq != lit(2, width: 2))) & ((mas0_0_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    _ex5_tlbwe_mas1_tsize_not_supp_1_1_301 = ((_ex2_tlbre_mas1_tsize_not_supp_1_1_291 & (mas0_0_wq != lit(2, width: 2))) & ((mas0_0_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    _ex5_tlbwe_mas1_tsize_not_supp_1_1_302 = (((mas1_tsize_lrat_1_1 == lit(0, width: 1)) & (mas0_0_atsel == lit(1, width: 1))) & ((mas0_0_wq == lit(0, width: 2)) | (mas0_0_wq == lit(3, width: 2))))
    ex5_tlbwe_mas1_tsize_not_supp_1_1 <= ((_ex5_tlbwe_mas1_tsize_not_supp_1_1_300 | _ex5_tlbwe_mas1_tsize_not_supp_1_1_301) | (_ex5_tlbwe_mas1_tsize_not_supp_1_1_302 & (ex5_state_q[3] == lit(0, width: 1))))
    ex5_tlbwe_mas1_tsize_not_supp <= cat(ex5_tlbwe_mas1_tsize_not_supp_1_1, ex5_tlbwe_mas1_tsize_not_supp_0_0)
    _ex6_tlbwe_mas1_tsize_not_supp_0_0_303 = ((_ex2_tlbre_mas1_tsize_not_supp_0_0_285 & (mas0_1_wq != lit(2, width: 2))) & ((mas0_1_atsel == lit(0, width: 1)) | (ex6_state_q[3] == lit(1, width: 1))))
    _ex6_tlbwe_mas1_tsize_not_supp_0_0_304 = ((_ex2_tlbre_mas1_tsize_not_supp_0_0_287 & (mas0_1_wq != lit(2, width: 2))) & ((mas0_1_atsel == lit(0, width: 1)) | (ex6_state_q[3] == lit(1, width: 1))))
    ex6_tlbwe_mas1_tsize_not_supp_0_0 <= ((_ex6_tlbwe_mas1_tsize_not_supp_0_0_303 | _ex6_tlbwe_mas1_tsize_not_supp_0_0_304) | (_ex5_tlbwe_mas1_tsize_not_supp_0_0_299 & (ex6_state_q[3] == lit(0, width: 1))))
    _ex6_tlbwe_mas1_tsize_not_supp_1_1_305 = ((_ex2_tlbre_mas1_tsize_not_supp_1_1_289 & (mas0_0_wq != lit(2, width: 2))) & ((mas0_0_atsel == lit(0, width: 1)) | (ex6_state_q[3] == lit(1, width: 1))))
    _ex6_tlbwe_mas1_tsize_not_supp_1_1_306 = ((_ex2_tlbre_mas1_tsize_not_supp_1_1_291 & (mas0_0_wq != lit(2, width: 2))) & ((mas0_0_atsel == lit(0, width: 1)) | (ex6_state_q[3] == lit(1, width: 1))))
    ex6_tlbwe_mas1_tsize_not_supp_1_1 <= ((_ex6_tlbwe_mas1_tsize_not_supp_1_1_305 | _ex6_tlbwe_mas1_tsize_not_supp_1_1_306) | (_ex5_tlbwe_mas1_tsize_not_supp_1_1_302 & (ex6_state_q[3] == lit(0, width: 1))))
    ex6_tlbwe_mas1_tsize_not_supp <= cat(ex6_tlbwe_mas1_tsize_not_supp_1_1, ex6_tlbwe_mas1_tsize_not_supp_0_0)
    _ex5_tlbwe_mas0_lrat_bad_selects_0_0_307 = (((mas0_1_hes == lit(1, width: 1)) | (mas0_1_wq == lit(1, width: 2))) | (mas0_1_wq == lit(2, width: 2)))
    ex5_tlbwe_mas0_lrat_bad_selects_0_0 <= ((_ex5_tlbwe_mas0_lrat_bad_selects_0_0_307 & (mas0_1_atsel == lit(1, width: 1))) & (ex5_state_q[3] == lit(0, width: 1)))
    _ex5_tlbwe_mas0_lrat_bad_selects_1_1_308 = (((mas0_0_hes == lit(1, width: 1)) | (mas0_0_wq == lit(1, width: 2))) | (mas0_0_wq == lit(2, width: 2)))
    ex5_tlbwe_mas0_lrat_bad_selects_1_1 <= ((_ex5_tlbwe_mas0_lrat_bad_selects_1_1_308 & (mas0_0_atsel == lit(1, width: 1))) & (ex5_state_q[3] == lit(0, width: 1)))
    ex5_tlbwe_mas0_lrat_bad_selects <= cat(ex5_tlbwe_mas0_lrat_bad_selects_1_1, ex5_tlbwe_mas0_lrat_bad_selects_0_0)
    ex6_tlbwe_mas0_lrat_bad_selects_0_0 <= ((_ex5_tlbwe_mas0_lrat_bad_selects_0_0_307 & (mas0_1_atsel == lit(1, width: 1))) & (ex6_state_q[3] == lit(0, width: 1)))
    ex6_tlbwe_mas0_lrat_bad_selects_1_1 <= ((_ex5_tlbwe_mas0_lrat_bad_selects_1_1_308 & (mas0_0_atsel == lit(1, width: 1))) & (ex6_state_q[3] == lit(0, width: 1)))
    ex6_tlbwe_mas0_lrat_bad_selects <= cat(ex6_tlbwe_mas0_lrat_bad_selects_1_1, ex6_tlbwe_mas0_lrat_bad_selects_0_0)
    _ex5_tlbwe_mas2_ind_bad_wimge_0_0_309 = (((mas1_1_ind == lit(1, width: 1)) & (tlb0cfg_ind == lit(1, width: 1))) & (mas0_1_wq != lit(2, width: 2)))
    _ex5_tlbwe_mas2_ind_bad_wimge_0_0_310 = (((mas2_1_wimge[3] == lit(1, width: 1)) | (mas2_1_wimge[2] == lit(0, width: 1))) | (mas2_1_wimge[1] == lit(1, width: 1)))
    _ex5_tlbwe_mas2_ind_bad_wimge_0_0_311 = (_ex5_tlbwe_mas2_ind_bad_wimge_0_0_309 & (_ex5_tlbwe_mas2_ind_bad_wimge_0_0_310 | (mas2_1_wimge[0] == lit(1, width: 1))))
    ex5_tlbwe_mas2_ind_bad_wimge_0_0 <= (_ex5_tlbwe_mas2_ind_bad_wimge_0_0_311 & ((mas0_1_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    _ex5_tlbwe_mas2_ind_bad_wimge_1_1_312 = (((mas1_0_ind == lit(1, width: 1)) & (tlb0cfg_ind == lit(1, width: 1))) & (mas0_0_wq != lit(2, width: 2)))
    _ex5_tlbwe_mas2_ind_bad_wimge_1_1_313 = (((mas2_0_wimge[3] == lit(1, width: 1)) | (mas2_0_wimge[2] == lit(0, width: 1))) | (mas2_0_wimge[1] == lit(1, width: 1)))
    _ex5_tlbwe_mas2_ind_bad_wimge_1_1_314 = (_ex5_tlbwe_mas2_ind_bad_wimge_1_1_312 & (_ex5_tlbwe_mas2_ind_bad_wimge_1_1_313 | (mas2_0_wimge[0] == lit(1, width: 1))))
    ex5_tlbwe_mas2_ind_bad_wimge_1_1 <= (_ex5_tlbwe_mas2_ind_bad_wimge_1_1_314 & ((mas0_0_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    ex5_tlbwe_mas2_ind_bad_wimge <= cat(ex5_tlbwe_mas2_ind_bad_wimge_1_1, ex5_tlbwe_mas2_ind_bad_wimge_0_0)
    ex6_tlbwe_mas2_ind_bad_wimge_0_0 <= (_ex5_tlbwe_mas2_ind_bad_wimge_0_0_311 & ((mas0_1_atsel == lit(0, width: 1)) | (ex6_state_q[3] == lit(1, width: 1))))
    ex6_tlbwe_mas2_ind_bad_wimge_1_1 <= (_ex5_tlbwe_mas2_ind_bad_wimge_1_1_314 & ((mas0_0_atsel == lit(0, width: 1)) | (ex6_state_q[3] == lit(1, width: 1))))
    ex6_tlbwe_mas2_ind_bad_wimge <= cat(ex6_tlbwe_mas2_ind_bad_wimge_1_1, ex6_tlbwe_mas2_ind_bad_wimge_0_0)
    mas3_spsize_indirect_0_0 <= (((mas1_1_tsize == lit(5, width: 4)) & (mas3_1_usxwr == lit(1, width: 4))) | ((mas1_1_tsize == lit(9, width: 4)) & (mas3_1_usxwr == lit(3, width: 4))))
    mas3_spsize_indirect_1_1 <= (((mas1_0_tsize == lit(5, width: 4)) & (mas3_0_usxwr == lit(1, width: 4))) | ((mas1_0_tsize == lit(9, width: 4)) & (mas3_0_usxwr == lit(3, width: 4))))
    mas3_spsize_indirect <= cat(mas3_spsize_indirect_1_1, mas3_spsize_indirect_0_0)
    ex5_tlbwe_mas3_ind_bad_spsize_0_0 <= ((_ex5_tlbwe_mas2_ind_bad_wimge_0_0_309 & (mas3_spsize_indirect_0_0 == lit(0, width: 1))) & ((mas0_1_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    ex5_tlbwe_mas3_ind_bad_spsize_1_1 <= ((_ex5_tlbwe_mas2_ind_bad_wimge_1_1_312 & (mas3_spsize_indirect_1_1 == lit(0, width: 1))) & ((mas0_0_atsel == lit(0, width: 1)) | (ex5_state_q[3] == lit(1, width: 1))))
    ex5_tlbwe_mas3_ind_bad_spsize <= cat(ex5_tlbwe_mas3_ind_bad_spsize_1_1, ex5_tlbwe_mas3_ind_bad_spsize_0_0)
    ex6_tlbwe_mas3_ind_bad_spsize_0_0 <= ((_ex5_tlbwe_mas2_ind_bad_wimge_0_0_309 & (mas3_spsize_indirect_0_0 == lit(0, width: 1))) & ((mas0_1_atsel == lit(0, width: 1)) | (ex6_state_q[3] == lit(1, width: 1))))
    ex6_tlbwe_mas3_ind_bad_spsize_1_1 <= ((_ex5_tlbwe_mas2_ind_bad_wimge_1_1_312 & (mas3_spsize_indirect_1_1 == lit(0, width: 1))) & ((mas0_0_atsel == lit(0, width: 1)) | (ex6_state_q[3] == lit(1, width: 1))))
    ex6_tlbwe_mas3_ind_bad_spsize <= cat(ex6_tlbwe_mas3_ind_bad_spsize_1_1, ex6_tlbwe_mas3_ind_bad_spsize_0_0)
    _ex6_illeg_instr_d_0_0_315 = ((ex5_tlbwe_mas1_tsize_not_supp | ex5_tlbwe_mas0_lrat_bad_selects) | ex5_tlbwe_mas2_ind_bad_wimge)
    ex6_illeg_instr_d_0_0 <= (ex5_ttype_q[3] & reduce_or(((_ex6_illeg_instr_d_0_0_315 | ex5_tlbwe_mas3_ind_bad_spsize) & ex5_valid_q)))
    ex6_illeg_instr_d_1_1 <= (ex5_ttype_q[4] & reduce_or((ex5_tlbre_mas1_tsize_not_supp & ex5_valid_q)))
    ex6_illeg_instr_d <= cat(ex6_illeg_instr_d_1_1, ex6_illeg_instr_d_0_0)
    tlb_delayed_act_d_0_0 <= (xu_mm_ccr2_notlb_b & tlb_seq_lru_wr_act)
    tlb_delayed_act_d_4_1 <= (((tlb_early_act | tlb_delayed_act_q[33]) | tlb_delayed_act_q[32]) | mmucr2[25]).replicate(4)
    tlb_delayed_act_d_9_5 <= (((tlb_early_act | tlb_delayed_act_q[33]) | tlb_delayed_act_q[32]) | mmucr2[27]).replicate(5)
    tlb_delayed_act_d_13_10 <= (((tlb_early_act | tlb_delayed_act_q[33]) | tlb_delayed_act_q[32]) | mmucr2[28]).replicate(4)
    tlb_delayed_act_d_14_14 <= (xu_mm_ccr2_notlb_b & tlb_seq_lru_rd_act)
    tlb_delayed_act_d_16_15 <= (((tlb_early_act | tlb_delayed_act_q[33]) | tlb_delayed_act_q[32]) | mmucr2[29]).replicate(2)
    tlb_delayed_act_d_24_17 <= (((tlb_early_act | tlb_delayed_act_q[33]) | tlb_delayed_act_q[32]) | mmucr2[29]).replicate(8)
    tlb_delayed_act_d_31_25 <= (((tlb_early_act | tlb_delayed_act_q[33]) | tlb_delayed_act_q[32]) | mmucr2[30]).replicate(7)
    _tlb_delayed_act_d_33_32_316 = case_expr(tlb_delayed_act_q[33..32], {
      3 => lit(2, width: 2),
      2 => lit(1, width: 2)
    }, default: lit(0, width: 2), width: 2)
    tlb_delayed_act_d_33_32 <= mux((tlb_early_act == lit(1, width: 1)), lit(3, width: 2), _tlb_delayed_act_d_33_32_316)
    tlb_delayed_act_d <= cat(
      tlb_delayed_act_d_33_32, tlb_delayed_act_d_31_25, tlb_delayed_act_d_24_17,
      tlb_delayed_act_d_16_15, tlb_delayed_act_d_14_14, tlb_delayed_act_d_13_10,
      tlb_delayed_act_d_9_5, tlb_delayed_act_d_4_1, tlb_delayed_act_d_0_0
    )
    tlb_ctl_dbg_tag0_thdid_0_0 <= (tlb_tag0_q[46] | tlb_tag0_q[44])
    tlb_ctl_dbg_tag0_thdid_1_1 <= (tlb_tag0_q[45] | tlb_tag0_q[44])
    tlb_ctl_dbg_tag0_thdid <= cat(tlb_ctl_dbg_tag0_thdid_1_1, tlb_ctl_dbg_tag0_thdid_0_0)
    tlb_ctl_dbg_tag0_type_0_0 <= (((tlb_tag0_q[38] | tlb_tag0_q[36]) | tlb_tag0_q[34]) | tlb_tag0_q[32])
    tlb_ctl_dbg_tag0_type_1_1 <= (((tlb_tag0_q[37] | tlb_tag0_q[36]) | tlb_tag0_q[33]) | tlb_tag0_q[32])
    tlb_ctl_dbg_tag0_type_2_2 <= (((tlb_tag0_q[35] | tlb_tag0_q[34]) | tlb_tag0_q[33]) | tlb_tag0_q[32])
    tlb_ctl_dbg_tag0_type <= cat(tlb_ctl_dbg_tag0_type_2_2, tlb_ctl_dbg_tag0_type_1_1, tlb_ctl_dbg_tag0_type_0_0)
    tlb_ctl_dbg_set_resv <= cat(tlb_set_resv0, tlb_set_resv1, lit(0, width: 1), lit(0, width: 1))
    tlb_ctl_dbg_clr_resv_q_2_2 <= tlb_clr_resv_q[0]
    tlb_ctl_dbg_clr_resv_q_3_3 <= tlb_clr_resv_q[1]
    tlb_ctl_dbg_clr_resv_q <= cat(tlb_ctl_dbg_clr_resv_q_3_3, tlb_ctl_dbg_clr_resv_q_2_2, lit(0, width: 1), lit(0, width: 1))
    tlb_ctl_dbg_resv_valid_2_2 <= tlb_resv1_valid_q
    tlb_ctl_dbg_resv_valid_3_3 <= tlb_resv0_valid_q
    tlb_ctl_dbg_resv_valid <= cat(tlb_ctl_dbg_resv_valid_3_3, tlb_ctl_dbg_resv_valid_2_2, lit(0, width: 1), lit(0, width: 1))
    tlb_ctl_dbg_resv_match_vec_q_2_2 <= tlb_resv_match_vec_q[0]
    tlb_ctl_dbg_resv_match_vec_q_3_3 <= tlb_resv_match_vec_q[1]
    tlb_ctl_dbg_resv_match_vec_q <= cat(
      tlb_ctl_dbg_resv_match_vec_q_3_3, tlb_ctl_dbg_resv_match_vec_q_2_2, lit(0, width: 1),
      lit(0, width: 1)
    )
    unused_dc_1_1 <= reduce_or(cat(mmucr2[31], mmucr2[26], mmucr2[24], mmucr2[23..20]))
    unused_dc_5_5 <= reduce_or(mm_xu_tlb_inelig)
    unused_dc_6_6 <= reduce_or(mm_xu_tlb_miss)
    unused_dc_7_7 <= reduce_or(mm_xu_eratmiss_done)
    unused_dc_8_8 <= reduce_or(xu_ex1_flush_q)
    unused_dc_9_9 <= (mas2_0_wimge[4] | mas2_1_wimge[4])
    unused_dc_11_11 <= tlb_tag4_esel[2]
    unused_dc_12_12 <= reduce_or(lru_tag4_dataout[3..0])
    unused_dc_13_13 <= lru_tag4_dataout[8]
    unused_dc_14_14 <= reduce_or(ptereload_req_tag[13..12])
    unused_dc_15_15 <= ptereload_req_tag[23]
    unused_dc_16_16 <= reduce_or(ptereload_req_tag[37..32])
    unused_dc_17_17 <= reduce_or(ptereload_req_tag[43..40])
    unused_dc_18_18 <= ptereload_req_tag[55]
    unused_dc_19_19 <= reduce_or(pgsize_tid0_qty)
    unused_dc_20_20 <= reduce_or(pgsize_qty)
    unused_dc_21_21 <= (mmucr3_0[0] | mmucr3_1[0])
    unused_dc_22_22 <= (mmucr3_0[1] | mmucr3_1[1])
    unused_dc_23_23 <= (mmucr3_0[2] | mmucr3_1[2])
    unused_dc_24_24 <= (((mmucr3_0[10] | mmucr3_0[3]) | mmucr3_1[10]) | mmucr3_1[3])
    unused_dc_25_25 <= (((mmucr3_0[11] | mmucr3_0[4]) | mmucr3_1[11]) | mmucr3_1[4])
    unused_dc_26_26 <= (((mmucr3_0[12] | mmucr3_0[5]) | mmucr3_1[12]) | mmucr3_1[5])
    unused_dc_27_27 <= (((mmucr3_0[13] | mmucr3_0[6]) | mmucr3_1[13]) | mmucr3_1[6])
    unused_dc_28_28 <= (((mmucr3_0[14] | mmucr3_0[7]) | mmucr3_1[14]) | mmucr3_1[7])
    unused_dc_29_29 <= tlb_tag0_q[12]
    unused_dc_35_35 <= reduce_or(lcb_mpw1_dc_b[3..0])
    unused_dc_36_36 <= reduce_or(lcb_delay_lclkr_dc[3..0])
    unused_dc <= cat(
      unused_dc_36_36, unused_dc_35_35, pc_func_sl_force, pc_func_sl_thold_0_b, tc_scan_dis_dc_b,
      tc_scan_diag_dc, tc_lbist_en_dc, unused_dc_29_29, unused_dc_28_28, unused_dc_27_27,
      unused_dc_26_26, unused_dc_25_25, unused_dc_24_24, unused_dc_23_23, unused_dc_22_22,
      unused_dc_21_21, unused_dc_20_20, unused_dc_19_19, unused_dc_18_18, unused_dc_17_17,
      unused_dc_16_16, unused_dc_15_15, unused_dc_14_14, unused_dc_13_13, unused_dc_12_12,
      unused_dc_11_11, ex3_valid_32b, unused_dc_9_9, unused_dc_8_8, unused_dc_7_7, unused_dc_6_6,
      unused_dc_5_5, mmucr1_tlbi_msb, mmucsr0_tlb0fi, tlb_tag4_pr, unused_dc_1_1, tlb_seq_lrat_enable
    )
    unused_dc_thdid_0_0 <= tlb_delayed_act_q[25]
    unused_dc_thdid_1_1 <= tlb_delayed_act_q[26]
    unused_dc_thdid <= cat(unused_dc_thdid_1_1, unused_dc_thdid_0_0)
    sov <= cat(
      xu_ex1_flush_latch_scout, ex1_valid_latch_scout, ex1_ttype_latch_scout, ex1_state_latch_scout,
      ex1_itag_latch_scout, ex1_pid_latch_scout, ex2_valid_latch_scout, ex2_flush_latch_scout,
      ex2_flush_req_latch_scout, ex2_ttype_latch_scout, ex2_state_latch_scout, ex2_itag_latch_scout,
      ex2_pid_latch_scout, ex3_valid_latch_scout, ex3_flush_latch_scout, ex3_ttype_latch_scout,
      ex3_state_latch_scout, ex3_pid_latch_scout, ex4_valid_latch_scout, ex4_flush_latch_scout,
      ex4_ttype_latch_scout, ex4_state_latch_scout, ex4_pid_latch_scout, ex5_valid_latch_scout,
      ex5_flush_latch_scout, ex5_ttype_latch_scout, ex5_state_latch_scout, ex5_pid_latch_scout,
      ex6_valid_latch_scout, ex6_flush_latch_scout, ex6_ttype_latch_scout, ex6_state_latch_scout,
      ex6_pid_latch_scout, tlb_addr_latch_scout, tlb_addr2_latch_scout, tlb_write_latch_scout,
      tlb_tag0_latch_scout, tlb_tag1_latch_scout, tlb_tag2_latch_scout, tlb_seq_latch_scout,
      derat_taken_latch_scout, xucr4_mmu_mchk_latch_scout, ex6_illeg_instr_latch_scout,
      snoop_val_latch_scout, snoop_attr_latch_scout, snoop_vpn_latch_scout, tlb_clr_resv_latch_scout,
      tlb_resv_match_vec_latch_scout, tlb_resv0_valid_latch_scout, tlb_resv0_epn_latch_scout,
      tlb_resv0_pid_latch_scout, tlb_resv0_lpid_latch_scout, tlb_resv0_as_latch_scout,
      tlb_resv0_gs_latch_scout, tlb_resv0_ind_latch_scout, tlb_resv0_class_latch_scout,
      tlb_resv1_valid_latch_scout, tlb_resv1_epn_latch_scout, tlb_resv1_pid_latch_scout,
      tlb_resv1_lpid_latch_scout, tlb_resv1_as_latch_scout, tlb_resv1_gs_latch_scout,
      tlb_resv1_ind_latch_scout, tlb_resv1_class_latch_scout, ptereload_req_pte_latch_scout,
      tlb_delayed_act_latch_scout, tlb_ctl_spare_latch_scout
    )
    tri_regk_unused_scan <= cat(tlb_resv0_tag1_match_latch_scout, tlb_resv1_tag1_match_latch_scout)
    tlb_seq_snoop_resv_q_0_0 <= tlb_resv1_tag1_match_latch_dout[0]
    tlb_seq_snoop_resv_q_1_1 <= tlb_resv0_tag1_match_latch_dout[0]
    tlb_seq_snoop_resv_q <= cat(tlb_seq_snoop_resv_q_1_1, tlb_seq_snoop_resv_q_0_0)
  end
end
