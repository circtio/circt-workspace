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
# //* TITLE: Memory Management Unit TLB Compare Logic
# //* NAME: mmq_tlb_cmp.v
# //*********************************************************************

# dev/verilog/work/mmq_tlb_cmp.v:39 (fixed configuration)
class MmqTlbCmp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_tlb_cmp"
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
  input :ac_func_scan_in, width: 3
  output :ac_func_scan_out, width: 3
  input :xu_mm_ccr2_notlb_b
  input :xu_mm_spr_epcr_dmiuh, width: 2
  input :xu_mm_epcr_dgtmi, width: 2
  input :xu_mm_msr_gs, width: 2
  input :xu_mm_msr_pr, width: 2
  input :xu_mm_xucr4_mmu_mchk_q
  input :lpidr, width: 8
  input :mmucr1, width: 9
  input :mmucr3_0, width: 15
  input :tstmode4k_0, width: 3
  input :mmucr3_1, width: 15
  input :tstmode4k_1, width: 3
  output :mm_iu_ierat_rel_val, width: 5
  output :mm_iu_ierat_rel_data, width: 132
  output :mm_xu_derat_rel_val, width: 5
  output :mm_xu_derat_rel_data, width: 132
  output :tlb_cmp_ierat_dup_val, width: 7
  output :tlb_cmp_derat_dup_val, width: 7
  output :tlb_cmp_erat_dup_wait, width: 2
  input :ierat_req0_pid, width: 14
  input :ierat_req0_as
  input :ierat_req0_gs
  input :ierat_req0_epn, width: 52
  input :ierat_req0_thdid, width: 4
  input :ierat_req0_valid
  input :ierat_req0_nonspec
  input :ierat_req1_pid, width: 14
  input :ierat_req1_as
  input :ierat_req1_gs
  input :ierat_req1_epn, width: 52
  input :ierat_req1_thdid, width: 4
  input :ierat_req1_valid
  input :ierat_req1_nonspec
  input :ierat_req2_pid, width: 14
  input :ierat_req2_as
  input :ierat_req2_gs
  input :ierat_req2_epn, width: 52
  input :ierat_req2_thdid, width: 4
  input :ierat_req2_valid
  input :ierat_req2_nonspec
  input :ierat_req3_pid, width: 14
  input :ierat_req3_as
  input :ierat_req3_gs
  input :ierat_req3_epn, width: 52
  input :ierat_req3_thdid, width: 4
  input :ierat_req3_valid
  input :ierat_req3_nonspec
  input :ierat_iu4_pid, width: 14
  input :ierat_iu4_gs
  input :ierat_iu4_as
  input :ierat_iu4_epn, width: 52
  input :ierat_iu4_thdid, width: 4
  input :ierat_iu4_valid
  input :derat_req0_lpid, width: 8
  input :derat_req0_pid, width: 14
  input :derat_req0_as
  input :derat_req0_gs
  input :derat_req0_epn, width: 52
  input :derat_req0_thdid, width: 4
  input :derat_req0_emq, width: 4
  input :derat_req0_valid
  input :derat_req1_lpid, width: 8
  input :derat_req1_pid, width: 14
  input :derat_req1_as
  input :derat_req1_gs
  input :derat_req1_epn, width: 52
  input :derat_req1_thdid, width: 4
  input :derat_req1_emq, width: 4
  input :derat_req1_valid
  input :derat_req2_lpid, width: 8
  input :derat_req2_pid, width: 14
  input :derat_req2_as
  input :derat_req2_gs
  input :derat_req2_epn, width: 52
  input :derat_req2_thdid, width: 4
  input :derat_req2_emq, width: 4
  input :derat_req2_valid
  input :derat_req3_lpid, width: 8
  input :derat_req3_pid, width: 14
  input :derat_req3_as
  input :derat_req3_gs
  input :derat_req3_epn, width: 52
  input :derat_req3_thdid, width: 4
  input :derat_req3_emq, width: 4
  input :derat_req3_valid
  input :derat_ex5_lpid, width: 8
  input :derat_ex5_pid, width: 14
  input :derat_ex5_gs
  input :derat_ex5_as
  input :derat_ex5_epn, width: 52
  input :derat_ex5_thdid, width: 4
  input :derat_ex5_valid
  input :tlb_tag2, width: 122
  input :tlb_addr2, width: 7
  input :ex6_illeg_instr, width: 2
  input :ierat_req_taken
  input :derat_req_taken
  input :ptereload_req_taken
  input :tlb_tag0_type, width: 2
  input :lrat_tag3_lpn, width: 30
  input :lrat_tag3_rpn, width: 30
  input :lrat_tag3_hit_status, width: 4
  input :lrat_tag3_hit_entry, width: 3
  input :lrat_tag4_lpn, width: 30
  input :lrat_tag4_rpn, width: 30
  input :lrat_tag4_hit_status, width: 4
  input :lrat_tag4_hit_entry, width: 3
  input :lru_dataout, width: 16
  input :tlb_dataout, width: 672
  output :tlb_dataina, width: 168
  output :tlb_datainb, width: 168
  output :lru_wr_addr, width: 7
  output :lru_write, width: 16
  output :lru_datain, width: 16
  output :lru_tag4_dataout, width: 16
  output :tlb_tag4_esel, width: 3
  output :tlb_tag4_wq, width: 2
  output :tlb_tag4_is, width: 2
  output :tlb_tag4_gs
  output :tlb_tag4_pr
  output :tlb_tag4_hes
  output :tlb_tag4_atsel
  output :tlb_tag4_pt
  output :tlb_tag4_cmp_hit
  output :tlb_tag4_way_ind
  output :tlb_tag4_ptereload
  output :tlb_tag4_endflag
  output :tlb_tag4_parerr
  output :tlb_tag4_nonspec
  output :tlb_addr4, width: 7
  output :tlb_tag4_parerr_write, width: 4
  output :tlb_tag5_parerr_zeroize
  output :tlb_tag5_except, width: 2
  output :tlb_tag4_itag, width: 7
  output :tlb_tag5_itag, width: 7
  output :tlb_tag5_emq, width: 4
  input :mmucfg_twc
  input :mmucfg_lrat
  input :tlb0cfg_pt
  input :tlb0cfg_gtwe
  input :tlb0cfg_ind
  input :mas2_0_wimge, width: 5
  input :mas3_0_rpnl, width: 21
  input :mas3_0_ubits, width: 4
  input :mas3_0_usxwr, width: 6
  input :mas7_0_rpnu, width: 10
  input :mas8_0_vf
  input :mas2_1_wimge, width: 5
  input :mas3_1_rpnl, width: 21
  input :mas3_1_ubits, width: 4
  input :mas3_1_usxwr, width: 6
  input :mas7_1_rpnu, width: 10
  input :mas8_1_vf
  output :tlb_mas0_esel, width: 3
  output :tlb_mas1_v
  output :tlb_mas1_iprot
  output :tlb_mas1_tid, width: 14
  output :tlb_mas1_tid_error, width: 14
  output :tlb_mas1_ind
  output :tlb_mas1_ts
  output :tlb_mas1_ts_error
  output :tlb_mas1_tsize, width: 4
  output :tlb_mas2_epn, width: 52
  output :tlb_mas2_epn_error, width: 52
  output :tlb_mas2_wimge, width: 5
  output :tlb_mas3_rpnl, width: 20
  output :tlb_mas3_ubits, width: 4
  output :tlb_mas3_usxwr, width: 6
  output :tlb_mas7_rpnu, width: 10
  output :tlb_mas8_tgs
  output :tlb_mas8_vf
  output :tlb_mas8_tlpid, width: 8
  output :tlb_mmucr1_een, width: 9
  output :tlb_mmucr1_we
  output :tlb_mmucr3_thdid, width: 4
  output :tlb_mmucr3_resvattr
  output :tlb_mmucr3_wlc, width: 2
  output :tlb_mmucr3_class, width: 2
  output :tlb_mmucr3_extclass, width: 2
  output :tlb_mmucr3_rc, width: 2
  output :tlb_mmucr3_x
  output :tlb_mas_tlbre
  output :tlb_mas_tlbsx_hit
  output :tlb_mas_tlbsx_miss
  output :tlb_mas_dtlb_error
  output :tlb_mas_itlb_error
  output :tlb_mas_thdid, width: 2
  output :tlb_htw_req_valid
  output :tlb_htw_req_tag, width: 122
  output :tlb_htw_req_way, width: 84
  output :tlbwe_back_inv_valid
  output :tlbwe_back_inv_thdid, width: 2
  output :tlbwe_back_inv_addr, width: 52
  output :tlbwe_back_inv_attr, width: 35
  input :ptereload_req_pte_lat, width: 64
  input :tlb_ctl_tag2_flush, width: 2
  input :tlb_ctl_tag3_flush, width: 2
  input :tlb_ctl_tag4_flush, width: 2
  input :tlb_resv_match_vec, width: 2
  output :mm_xu_eratmiss_done, width: 2
  output :mm_xu_tlb_miss, width: 2
  output :mm_xu_tlb_inelig, width: 2
  output :mm_xu_lrat_miss, width: 2
  output :mm_xu_pt_fault, width: 2
  output :mm_xu_hv_priv, width: 2
  output :mm_xu_esr_pt, width: 2
  output :mm_xu_esr_data, width: 2
  output :mm_xu_esr_epid, width: 2
  output :mm_xu_esr_st, width: 2
  output :mm_xu_cr0_eq, width: 2
  output :mm_xu_cr0_eq_valid, width: 2
  output :mm_xu_tlb_multihit_err, width: 2
  output :mm_xu_tlb_par_err, width: 2
  output :mm_xu_lru_par_err, width: 2
  output :mm_xu_ord_tlb_multihit
  output :mm_xu_ord_tlb_par_err
  output :mm_xu_ord_lru_par_err
  output :mm_xu_tlb_miss_ored
  output :mm_xu_lrat_miss_ored
  output :mm_xu_tlb_inelig_ored
  output :mm_xu_pt_fault_ored
  output :mm_xu_hv_priv_ored
  output :mm_xu_cr0_eq_ored
  output :mm_xu_cr0_eq_valid_ored
  output :mm_pc_tlb_multihit_err_ored
  output :mm_pc_tlb_par_err_ored
  output :mm_pc_lru_par_err_ored
  input :tlb_delayed_act, width: 8
  output :tlb_cmp_perf_event_t0, width: 10
  output :tlb_cmp_perf_event_t1, width: 10
  output :tlb_cmp_perf_state, width: 2
  output :tlb_cmp_perf_miss_direct
  output :tlb_cmp_perf_hit_direct
  output :tlb_cmp_perf_hit_indirect
  output :tlb_cmp_perf_hit_first_page
  output :tlb_cmp_perf_ptereload
  output :tlb_cmp_perf_ptereload_noexcep
  output :tlb_cmp_perf_lrat_request
  output :tlb_cmp_perf_lrat_miss
  output :tlb_cmp_perf_pt_fault
  output :tlb_cmp_perf_pt_inelig
  output :tlb_cmp_dbg_tag4, width: 122
  output :tlb_cmp_dbg_tag4_wayhit, width: 5
  output :tlb_cmp_dbg_addr4, width: 7
  output :tlb_cmp_dbg_tag4_way, width: 168
  output :tlb_cmp_dbg_tag4_parerr, width: 5
  output :tlb_cmp_dbg_tag4_lru_dataout_q, width: 12
  output :tlb_cmp_dbg_tag5_tlb_datain_q, width: 168
  output :tlb_cmp_dbg_tag5_lru_datain_q, width: 12
  output :tlb_cmp_dbg_tag5_lru_write
  output :tlb_cmp_dbg_tag5_any_exception
  output :tlb_cmp_dbg_tag5_except_type_q, width: 4
  output :tlb_cmp_dbg_tag5_except_thdid_q, width: 2
  output :tlb_cmp_dbg_tag5_erat_rel_val, width: 10
  output :tlb_cmp_dbg_tag5_erat_rel_data, width: 132
  output :tlb_cmp_dbg_erat_dup_q, width: 20
  output :tlb_cmp_dbg_addr_enable, width: 9
  output :tlb_cmp_dbg_pgsize_enable
  output :tlb_cmp_dbg_class_enable
  output :tlb_cmp_dbg_extclass_enable, width: 2
  output :tlb_cmp_dbg_state_enable, width: 2
  output :tlb_cmp_dbg_thdid_enable
  output :tlb_cmp_dbg_pid_enable
  output :tlb_cmp_dbg_lpid_enable
  output :tlb_cmp_dbg_ind_enable
  output :tlb_cmp_dbg_iprot_enable
  output :tlb_cmp_dbg_way0_entry_v
  output :tlb_cmp_dbg_way0_addr_match
  output :tlb_cmp_dbg_way0_pgsize_match
  output :tlb_cmp_dbg_way0_class_match
  output :tlb_cmp_dbg_way0_extclass_match
  output :tlb_cmp_dbg_way0_state_match
  output :tlb_cmp_dbg_way0_thdid_match
  output :tlb_cmp_dbg_way0_pid_match
  output :tlb_cmp_dbg_way0_lpid_match
  output :tlb_cmp_dbg_way0_ind_match
  output :tlb_cmp_dbg_way0_iprot_match
  output :tlb_cmp_dbg_way1_entry_v
  output :tlb_cmp_dbg_way1_addr_match
  output :tlb_cmp_dbg_way1_pgsize_match
  output :tlb_cmp_dbg_way1_class_match
  output :tlb_cmp_dbg_way1_extclass_match
  output :tlb_cmp_dbg_way1_state_match
  output :tlb_cmp_dbg_way1_thdid_match
  output :tlb_cmp_dbg_way1_pid_match
  output :tlb_cmp_dbg_way1_lpid_match
  output :tlb_cmp_dbg_way1_ind_match
  output :tlb_cmp_dbg_way1_iprot_match
  output :tlb_cmp_dbg_way2_entry_v
  output :tlb_cmp_dbg_way2_addr_match
  output :tlb_cmp_dbg_way2_pgsize_match
  output :tlb_cmp_dbg_way2_class_match
  output :tlb_cmp_dbg_way2_extclass_match
  output :tlb_cmp_dbg_way2_state_match
  output :tlb_cmp_dbg_way2_thdid_match
  output :tlb_cmp_dbg_way2_pid_match
  output :tlb_cmp_dbg_way2_lpid_match
  output :tlb_cmp_dbg_way2_ind_match
  output :tlb_cmp_dbg_way2_iprot_match
  output :tlb_cmp_dbg_way3_entry_v
  output :tlb_cmp_dbg_way3_addr_match
  output :tlb_cmp_dbg_way3_pgsize_match
  output :tlb_cmp_dbg_way3_class_match
  output :tlb_cmp_dbg_way3_extclass_match
  output :tlb_cmp_dbg_way3_state_match
  output :tlb_cmp_dbg_way3_thdid_match
  output :tlb_cmp_dbg_way3_pid_match
  output :tlb_cmp_dbg_way3_lpid_match
  output :tlb_cmp_dbg_way3_ind_match
  output :tlb_cmp_dbg_way3_iprot_match

  wire :LRU_UPDATE_DATA_PT, width: 170
  wire :lru_update_data, width: 3
  wire :lru_update_data_enab
  wire :lru_update_clear_enab
  wire :tlb_tag4_parerr_zeroize
  wire :tlb_tag5_parerr_zeroize_q
  wire :tlb_way0_d, width: 168
  wire :tlb_way0_q, width: 168
  wire :tlb_way1_d, width: 168
  wire :tlb_way1_q, width: 168
  wire :tlb_way2_d, width: 168
  wire :tlb_way2_q, width: 168
  wire :tlb_way3_d, width: 168
  wire :tlb_way3_q, width: 168
  wire :tlb_tag3_d, width: 122
  wire :tlb_tag3_q, width: 122
  wire :tlb_tag3_clone1_d, width: 122
  wire :tlb_tag3_clone1_q, width: 122
  wire :tlb_tag3_clone2_d, width: 122
  wire :tlb_tag3_clone2_q, width: 122
  wire :tlb_addr3_d, width: 7
  wire :tlb_addr3_q, width: 7
  wire :lru_tag3_dataout_d, width: 16
  wire :lru_tag3_dataout_q, width: 16
  wire :tlb_tag3_cmpmask_d, width: 5
  wire :tlb_tag3_cmpmask_q, width: 5
  wire :tlb_tag3_cmpmask_clone_d, width: 5
  wire :tlb_tag3_cmpmask_clone_q, width: 5
  wire :tlb_way0_cmpmask_d, width: 5
  wire :tlb_way0_cmpmask_q, width: 5
  wire :tlb_way1_cmpmask_d, width: 5
  wire :tlb_way1_cmpmask_q, width: 5
  wire :tlb_way2_cmpmask_d, width: 5
  wire :tlb_way2_cmpmask_q, width: 5
  wire :tlb_way3_cmpmask_d, width: 5
  wire :tlb_way3_cmpmask_q, width: 5
  wire :tlb_way0_xbitmask_d, width: 5
  wire :tlb_way0_xbitmask_q, width: 5
  wire :tlb_way1_xbitmask_d, width: 5
  wire :tlb_way1_xbitmask_q, width: 5
  wire :tlb_way2_xbitmask_d, width: 5
  wire :tlb_way2_xbitmask_q, width: 5
  wire :tlb_way3_xbitmask_d, width: 5
  wire :tlb_way3_xbitmask_q, width: 5
  wire :tlb_tag4_d, width: 122
  wire :tlb_tag4_q, width: 122
  wire :tlb_tag4_wayhit_d, width: 5
  wire :tlb_tag4_wayhit_q, width: 5
  wire :tlb_addr4_d, width: 7
  wire :tlb_addr4_q, width: 7
  wire :tlb_dataina_d, width: 168
  wire :tlb_dataina_q, width: 168
  wire :tlb_datainb_d, width: 168
  wire :tlb_datainb_q, width: 168
  wire :lru_tag4_dataout_d, width: 16
  wire :lru_tag4_dataout_q, width: 16
  wire :tlb_tag4_way_d, width: 168
  wire :tlb_tag4_way_q, width: 168
  wire :tlb_tag4_way_clone_d, width: 168
  wire :tlb_tag4_way_clone_q, width: 168
  wire :tlb_tag4_way_rw_d, width: 168
  wire :tlb_tag4_way_rw_q, width: 168
  wire :tlb_tag4_way_rw_clone_d, width: 168
  wire :tlb_tag4_way_rw_clone_q, width: 168
  wire :tlb_tag4_way_rw_or, width: 168
  wire :tlbwe_tag4_back_inv_d, width: 3
  wire :tlbwe_tag4_back_inv_q, width: 3
  wire :tlbwe_tag4_back_inv_attr_d, width: 2
  wire :tlbwe_tag4_back_inv_attr_q, width: 2
  wire :tlb_erat_val_d, width: 10
  wire :tlb_erat_val_q, width: 10
  wire :tlb_erat_rel_d, width: 132
  wire :tlb_erat_rel_q, width: 132
  wire :tlb_erat_rel_clone_d, width: 132
  wire :tlb_erat_rel_clone_q, width: 132
  wire :tlb_erat_dup_d, width: 22
  wire :tlb_erat_dup_q, width: 22
  wire :lru_write_d, width: 16
  wire :lru_write_q, width: 16
  wire :lru_wr_addr_d, width: 7
  wire :lru_wr_addr_q, width: 7
  wire :lru_datain_d, width: 16
  wire :lru_datain_q, width: 16
  wire :eratmiss_done_d, width: 2
  wire :eratmiss_done_q, width: 2
  wire :tlb_miss_d, width: 2
  wire :tlb_miss_q, width: 2
  wire :tlb_inelig_d, width: 2
  wire :tlb_inelig_q, width: 2
  wire :lrat_miss_d, width: 2
  wire :lrat_miss_q, width: 2
  wire :pt_fault_d, width: 2
  wire :pt_fault_q, width: 2
  wire :hv_priv_d, width: 2
  wire :hv_priv_q, width: 2
  wire :tlb_tag5_except_d, width: 2
  wire :tlb_tag5_except_q, width: 2
  wire :tlb_dsi_d, width: 2
  wire :tlb_dsi_q, width: 2
  wire :tlb_isi_d, width: 2
  wire :tlb_isi_q, width: 2
  wire :tag4_parerr_d, width: 5
  wire :tag4_parerr_q, width: 5
  wire :tlb_tag5_itag_d, width: 7
  wire :tlb_tag5_itag_q, width: 7
  wire :tlb_tag5_emq_d, width: 4
  wire :tlb_tag5_emq_q, width: 4
  wire :tlb_tag5_perf_d, width: 2
  wire :tlb_tag5_perf_q, width: 2
  wire :mmucr1_q, width: 9
  wire :mmucr1_clone_q, width: 9
  wire :esr_pt_d, width: 2
  wire :esr_pt_q, width: 2
  wire :esr_data_d, width: 2
  wire :esr_data_q, width: 2
  wire :esr_epid_d, width: 2
  wire :esr_epid_q, width: 2
  wire :esr_st_d, width: 2
  wire :esr_st_q, width: 2
  wire :tlb_multihit_err_d, width: 2
  wire :tlb_multihit_err_q, width: 2
  wire :tlb_par_err_d, width: 2
  wire :tlb_par_err_q, width: 2
  wire :lru_par_err_d, width: 2
  wire :lru_par_err_q, width: 2
  wire :cr0_eq_d, width: 2
  wire :cr0_eq_q, width: 2
  wire :cr0_eq_valid_d, width: 2
  wire :cr0_eq_valid_q, width: 2
  wire :epcr_dmiuh_q, width: 2
  wire :msr_gs_q, width: 2
  wire :msr_pr_q, width: 2
  wire :tlb_multihit_err_ored
  wire :tlb_par_err_ored
  wire :lru_par_err_ored
  wire :lru_update_clear_enab_q
  wire :mm_xu_ord_par_mhit_err_d, width: 3
  wire :mm_xu_ord_par_mhit_err_q, width: 3
  wire :spare_a_q, width: 16
  wire :spare_b_q, width: 16
  wire :spare_c_q, width: 16
  wire :spare_nsl_q, width: 8
  wire :spare_nsl_clone_q, width: 8
  wire :cswitch_q, width: 8
  wire :pgsize_enable
  wire :class_enable
  wire :thdid_enable
  wire :pid_enable
  wire :lpid_enable
  wire :ind_enable
  wire :iprot_enable
  wire :state_enable, width: 2
  wire :extclass_enable, width: 2
  wire :addr_enable, width: 9
  wire :comp_iprot
  wire :comp_extclass, width: 2
  wire :comp_ind
  wire :pgsize_enable_clone
  wire :class_enable_clone
  wire :thdid_enable_clone
  wire :pid_enable_clone
  wire :lpid_enable_clone
  wire :ind_enable_clone
  wire :iprot_enable_clone
  wire :state_enable_clone, width: 2
  wire :extclass_enable_clone, width: 2
  wire :addr_enable_clone, width: 9
  wire :comp_iprot_clone
  wire :comp_extclass_clone, width: 2
  wire :comp_ind_clone
  wire :tlbwe_tag3_back_inv_enab
  wire :tlb_tag4_way_or, width: 168
  wire :tlb_tag4_way_act
  wire :tlb_tag4_way_clone_act
  wire :tlb_tag4_way_rw_act
  wire :tlb_tag4_way_rw_clone_act
  wire :tlb_tag4_type_sig, width: 8
  wire :tlb_tag4_esel_sig, width: 3
  wire :tlb_tag4_hes_sig
  wire :tlb_tag4_wq_sig, width: 2
  wire :tlb_tag4_is_sig, width: 4
  wire :tlb_tag4_hes1_mas1_v, width: 4
  wire :tlb_tag4_hes0_mas1_v, width: 4
  wire :tlb_tag4_hes1_mas1_iprot, width: 4
  wire :tlb_tag4_hes0_mas1_iprot, width: 4
  wire :tlb_tag4_ptereload_v, width: 4
  wire :tlb_tag4_ptereload_iprot, width: 4
  wire :tlb_tag4_ptereload_sig
  wire :tlb_tag4_erat_data_cap
  wire :tlb_wayhit, width: 4
  wire :multihit
  wire :erat_pgsize, width: 3
  wire :tlb_tag4_size_not_supp
  wire :tlb_tag4_hv_op
  wire :tlb_tag4_epcr_dgtmi
  wire :tlb_way0_addr_match
  wire :tlb_way0_pgsize_match
  wire :tlb_way0_class_match
  wire :tlb_way0_extclass_match
  wire :tlb_way0_state_match
  wire :tlb_way0_thdid_match
  wire :tlb_way0_pid_match
  wire :tlb_way0_lpid_match
  wire :tlb_way0_ind_match
  wire :tlb_way0_iprot_match
  wire :tlb_way1_addr_match
  wire :tlb_way1_pgsize_match
  wire :tlb_way1_class_match
  wire :tlb_way1_extclass_match
  wire :tlb_way1_state_match
  wire :tlb_way1_thdid_match
  wire :tlb_way1_pid_match
  wire :tlb_way1_lpid_match
  wire :tlb_way1_ind_match
  wire :tlb_way1_iprot_match
  wire :tlb_way2_addr_match
  wire :tlb_way2_pgsize_match
  wire :tlb_way2_class_match
  wire :tlb_way2_extclass_match
  wire :tlb_way2_state_match
  wire :tlb_way2_thdid_match
  wire :tlb_way2_pid_match
  wire :tlb_way2_lpid_match
  wire :tlb_way2_ind_match
  wire :tlb_way2_iprot_match
  wire :tlb_way3_addr_match
  wire :tlb_way3_pgsize_match
  wire :tlb_way3_class_match
  wire :tlb_way3_extclass_match
  wire :tlb_way3_state_match
  wire :tlb_way3_thdid_match
  wire :tlb_way3_pid_match
  wire :tlb_way3_lpid_match
  wire :tlb_way3_ind_match
  wire :tlb_way3_iprot_match
  wire :ierat_req0_tag4_pid_match
  wire :ierat_req0_tag4_as_match
  wire :ierat_req0_tag4_gs_match
  wire :ierat_req0_tag4_epn_match
  wire :ierat_req0_tag4_thdid_match
  wire :ierat_req1_tag4_pid_match
  wire :ierat_req1_tag4_as_match
  wire :ierat_req1_tag4_gs_match
  wire :ierat_req1_tag4_epn_match
  wire :ierat_req1_tag4_thdid_match
  wire :ierat_req2_tag4_pid_match
  wire :ierat_req2_tag4_as_match
  wire :ierat_req2_tag4_gs_match
  wire :ierat_req2_tag4_epn_match
  wire :ierat_req2_tag4_thdid_match
  wire :ierat_req3_tag4_pid_match
  wire :ierat_req3_tag4_as_match
  wire :ierat_req3_tag4_gs_match
  wire :ierat_req3_tag4_epn_match
  wire :ierat_req3_tag4_thdid_match
  wire :ierat_iu4_tag4_lpid_match
  wire :ierat_iu4_tag4_pid_match
  wire :ierat_iu4_tag4_as_match
  wire :ierat_iu4_tag4_gs_match
  wire :ierat_iu4_tag4_epn_match
  wire :ierat_iu4_tag4_thdid_match
  wire :derat_req0_tag4_lpid_match
  wire :derat_req0_tag4_pid_match
  wire :derat_req0_tag4_as_match
  wire :derat_req0_tag4_gs_match
  wire :derat_req0_tag4_epn_match
  wire :derat_req0_tag4_thdid_match
  wire :derat_req1_tag4_lpid_match
  wire :derat_req1_tag4_pid_match
  wire :derat_req1_tag4_as_match
  wire :derat_req1_tag4_gs_match
  wire :derat_req1_tag4_epn_match
  wire :derat_req1_tag4_thdid_match
  wire :derat_req2_tag4_lpid_match
  wire :derat_req2_tag4_pid_match
  wire :derat_req2_tag4_as_match
  wire :derat_req2_tag4_gs_match
  wire :derat_req2_tag4_epn_match
  wire :derat_req2_tag4_thdid_match
  wire :derat_req3_tag4_lpid_match
  wire :derat_req3_tag4_pid_match
  wire :derat_req3_tag4_as_match
  wire :derat_req3_tag4_gs_match
  wire :derat_req3_tag4_epn_match
  wire :derat_req3_tag4_thdid_match
  wire :derat_ex5_tag4_lpid_match
  wire :derat_ex5_tag4_pid_match
  wire :derat_ex5_tag4_as_match
  wire :derat_ex5_tag4_gs_match
  wire :derat_ex5_tag4_epn_match
  wire :derat_ex5_tag4_thdid_match
  wire :ierat_tag4_dup_thdid, width: 4
  wire :derat_tag4_dup_thdid, width: 4
  wire :derat_tag4_dup_emq, width: 4
  wire :tlb_way0_lo_calc_par, width: 10
  wire :tlb_way0_hi_calc_par, width: 10
  wire :tlb_way0_parerr
  wire :tlb_way1_lo_calc_par, width: 10
  wire :tlb_way1_hi_calc_par, width: 10
  wire :tlb_way1_parerr
  wire :tlb_way2_lo_calc_par, width: 10
  wire :tlb_way2_hi_calc_par, width: 10
  wire :tlb_way2_parerr
  wire :tlb_way3_lo_calc_par, width: 10
  wire :tlb_way3_hi_calc_par, width: 10
  wire :tlb_way3_parerr
  wire :lru_calc_par, width: 2
  wire :tlb_datain_lo_tlbwe_0_nopar, width: 74
  wire :tlb_datain_lo_tlbwe_0_par, width: 10
  wire :tlb_datain_hi_hv_tlbwe_0_nopar, width: 74
  wire :tlb_datain_hi_gs_tlbwe_0_nopar, width: 74
  wire :tlb_datain_hi_hv_tlbwe_0_par, width: 10
  wire :tlb_datain_hi_gs_tlbwe_0_par, width: 10
  wire :tlb_datain_lo_tlbwe_1_nopar, width: 74
  wire :tlb_datain_lo_tlbwe_1_par, width: 10
  wire :tlb_datain_hi_hv_tlbwe_1_nopar, width: 74
  wire :tlb_datain_hi_gs_tlbwe_1_nopar, width: 74
  wire :tlb_datain_hi_hv_tlbwe_1_par, width: 10
  wire :tlb_datain_hi_gs_tlbwe_1_par, width: 10
  wire :tlb_datain_lo_ptereload_nopar, width: 74
  wire :tlb_datain_lo_ptereload_par, width: 10
  wire :tlb_datain_hi_hv_ptereload_nopar, width: 74
  wire :tlb_datain_hi_gs_ptereload_nopar, width: 74
  wire :tlb_datain_hi_hv_ptereload_par, width: 10
  wire :tlb_datain_hi_gs_ptereload_par, width: 10
  wire :ptereload_req_derived_usxwr, width: 6
  wire :lrat_tag3_lpn_sig, width: 30
  wire :lrat_tag3_rpn_sig, width: 30
  wire :lrat_tag4_lpn_sig, width: 30
  wire :lrat_tag4_rpn_sig, width: 30
  wire :lru_datain_alt_d, width: 6
  wire :lru_update_data_alt, width: 3
  wire :tlb_tag4_parerr_enab
  wire :tlb_tag4_tlbre_parerr
  wire :lru_update_data_snoophit_eco, width: 3
  wire :lru_update_data_erathit_eco, width: 3
  wire :unused_dc, width: 42
  wire :tri_regk_unused_scan, width: 16
  wire :tri_regk_unused_scan_epcr_dmiuh, width: 2
  wire :tri_regk_unused_scan_msr_gs, width: 2
  wire :tri_regk_unused_scan_msr_pr, width: 2
  wire :ECO107332_orred_tag4_thdid_flushed
  wire :ECO107332_tlb_par_err_d, width: 2
  wire :ECO107332_lru_par_err_d, width: 2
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
  wire :pc_func_slp_nsl_thold_0_b, width: 2
  wire :pc_func_slp_nsl_force, width: 2
  wire :siv_0, width: 1144
  wire :sov_0, width: 1144
  wire :siv_1, width: 1144
  wire :sov_1, width: 1144
  wire :siv_2, width: 460
  wire :sov_2, width: 460
  wire :tidn
  wire :tiup
  wire :matchline_comb0_addr_in, width: 52
  wire :matchline_comb0_comp_pgsize, width: 4
  wire :matchline_comb0_entry_size, width: 4
  wire :matchline_comb0_entry_xbit
  wire :matchline_comb0_entry_epn, width: 52
  wire :matchline_comb0_comp_class, width: 2
  wire :matchline_comb0_entry_class, width: 2
  wire :matchline_comb0_entry_extclass, width: 2
  wire :matchline_comb0_comp_state, width: 2
  wire :matchline_comb0_entry_gs
  wire :matchline_comb0_entry_ts
  wire :matchline_comb0_entry_thdid, width: 4
  wire :matchline_comb0_comp_thdid, width: 4
  wire :matchline_comb0_entry_pid, width: 14
  wire :matchline_comb0_comp_pid, width: 14
  wire :matchline_comb0_entry_lpid, width: 8
  wire :matchline_comb0_comp_lpid, width: 8
  wire :matchline_comb0_entry_ind
  wire :matchline_comb0_entry_iprot
  wire :matchline_comb0_entry_v
  wire :matchline_comb0_comp_invalidate
  wire :matchline_comb0_match
  wire :matchline_comb1_addr_in, width: 52
  wire :matchline_comb1_comp_pgsize, width: 4
  wire :matchline_comb1_entry_size, width: 4
  wire :matchline_comb1_entry_xbit
  wire :matchline_comb1_entry_epn, width: 52
  wire :matchline_comb1_comp_class, width: 2
  wire :matchline_comb1_entry_class, width: 2
  wire :matchline_comb1_entry_extclass, width: 2
  wire :matchline_comb1_comp_state, width: 2
  wire :matchline_comb1_entry_gs
  wire :matchline_comb1_entry_ts
  wire :matchline_comb1_entry_thdid, width: 4
  wire :matchline_comb1_comp_thdid, width: 4
  wire :matchline_comb1_entry_pid, width: 14
  wire :matchline_comb1_comp_pid, width: 14
  wire :matchline_comb1_entry_lpid, width: 8
  wire :matchline_comb1_comp_lpid, width: 8
  wire :matchline_comb1_entry_ind
  wire :matchline_comb1_entry_iprot
  wire :matchline_comb1_entry_v
  wire :matchline_comb1_comp_invalidate
  wire :matchline_comb1_match
  wire :matchline_comb2_addr_in, width: 52
  wire :matchline_comb2_comp_pgsize, width: 4
  wire :matchline_comb2_entry_size, width: 4
  wire :matchline_comb2_entry_xbit
  wire :matchline_comb2_entry_epn, width: 52
  wire :matchline_comb2_comp_class, width: 2
  wire :matchline_comb2_entry_class, width: 2
  wire :matchline_comb2_entry_extclass, width: 2
  wire :matchline_comb2_comp_state, width: 2
  wire :matchline_comb2_entry_gs
  wire :matchline_comb2_entry_ts
  wire :matchline_comb2_entry_thdid, width: 4
  wire :matchline_comb2_comp_thdid, width: 4
  wire :matchline_comb2_entry_pid, width: 14
  wire :matchline_comb2_comp_pid, width: 14
  wire :matchline_comb2_entry_lpid, width: 8
  wire :matchline_comb2_comp_lpid, width: 8
  wire :matchline_comb2_entry_ind
  wire :matchline_comb2_entry_iprot
  wire :matchline_comb2_entry_v
  wire :matchline_comb2_comp_invalidate
  wire :matchline_comb2_match
  wire :matchline_comb3_addr_in, width: 52
  wire :matchline_comb3_comp_pgsize, width: 4
  wire :matchline_comb3_entry_size, width: 4
  wire :matchline_comb3_entry_xbit
  wire :matchline_comb3_entry_epn, width: 52
  wire :matchline_comb3_comp_class, width: 2
  wire :matchline_comb3_entry_class, width: 2
  wire :matchline_comb3_entry_extclass, width: 2
  wire :matchline_comb3_comp_state, width: 2
  wire :matchline_comb3_entry_gs
  wire :matchline_comb3_entry_ts
  wire :matchline_comb3_entry_thdid, width: 4
  wire :matchline_comb3_comp_thdid, width: 4
  wire :matchline_comb3_entry_pid, width: 14
  wire :matchline_comb3_comp_pid, width: 14
  wire :matchline_comb3_entry_lpid, width: 8
  wire :matchline_comb3_comp_lpid, width: 8
  wire :matchline_comb3_entry_ind
  wire :matchline_comb3_entry_iprot
  wire :matchline_comb3_entry_v
  wire :matchline_comb3_comp_invalidate
  wire :matchline_comb3_match
  wire :tlb_direct_err_rpt_err_in, width: 3
  wire :tlb_direct_err_rpt_err_out, width: 3
  wire :tlb_way0_latch_act
  wire :tlb_way0_latch_delay_lclkr
  wire :tlb_way0_latch_mpw1_b
  wire :tlb_way0_latch_scin, width: 168
  wire :tlb_way0_latch_scout, width: 168
  wire :tlb_way0_latch_dout, width: 168
  wire :tlb_way1_latch_act
  wire :tlb_way1_latch_delay_lclkr
  wire :tlb_way1_latch_mpw1_b
  wire :tlb_way1_latch_scin, width: 168
  wire :tlb_way1_latch_scout, width: 168
  wire :tlb_way1_latch_dout, width: 168
  wire :tlb_way2_latch_act
  wire :tlb_way2_latch_delay_lclkr
  wire :tlb_way2_latch_mpw1_b
  wire :tlb_way2_latch_scin, width: 168
  wire :tlb_way2_latch_scout, width: 168
  wire :tlb_way2_latch_dout, width: 168
  wire :tlb_way3_latch_act
  wire :tlb_way3_latch_delay_lclkr
  wire :tlb_way3_latch_mpw1_b
  wire :tlb_way3_latch_scin, width: 168
  wire :tlb_way3_latch_scout, width: 168
  wire :tlb_way3_latch_dout, width: 168
  wire :tlb_tag3_latch_act
  wire :tlb_tag3_latch_delay_lclkr
  wire :tlb_tag3_latch_mpw1_b
  wire :tlb_tag3_latch_scin, width: 122
  wire :tlb_tag3_latch_dout, width: 122
  wire :tlb_tag3_clone1_latch_act
  wire :tlb_tag3_clone1_latch_delay_lclkr
  wire :tlb_tag3_clone1_latch_mpw1_b
  wire :tlb_tag3_clone1_latch_scin, width: 122
  wire :tlb_tag3_clone1_latch_scout, width: 122
  wire :tlb_tag3_clone1_latch_dout, width: 122
  wire :tlb_tag3_clone2_latch_act
  wire :tlb_tag3_clone2_latch_delay_lclkr
  wire :tlb_tag3_clone2_latch_mpw1_b
  wire :tlb_tag3_clone2_latch_scin, width: 122
  wire :tlb_tag3_clone2_latch_scout, width: 122
  wire :tlb_tag3_clone2_latch_dout, width: 122
  wire :tlb_addr3_latch_act
  wire :tlb_addr3_latch_delay_lclkr
  wire :tlb_addr3_latch_mpw1_b
  wire :tlb_addr3_latch_scin, width: 7
  wire :tlb_addr3_latch_dout, width: 7
  wire :lru_tag3_dataout_latch_act
  wire :lru_tag3_dataout_latch_delay_lclkr
  wire :lru_tag3_dataout_latch_mpw1_b
  wire :lru_tag3_dataout_latch_scin, width: 16
  wire :lru_tag3_dataout_latch_dout, width: 16
  wire :tlb_tag3_cmpmask_latch_act
  wire :tlb_tag3_cmpmask_latch_delay_lclkr
  wire :tlb_tag3_cmpmask_latch_mpw1_b
  wire :tlb_tag3_cmpmask_latch_scin, width: 5
  wire :tlb_tag3_cmpmask_latch_scout, width: 5
  wire :tlb_tag3_cmpmask_clone_latch_act
  wire :tlb_tag3_cmpmask_clone_latch_delay_lclkr
  wire :tlb_tag3_cmpmask_clone_latch_mpw1_b
  wire :tlb_tag3_cmpmask_clone_latch_scin, width: 5
  wire :tlb_tag3_cmpmask_clone_latch_scout, width: 5
  wire :tlb_way0_cmpmask_latch_act
  wire :tlb_way0_cmpmask_latch_delay_lclkr
  wire :tlb_way0_cmpmask_latch_mpw1_b
  wire :tlb_way0_cmpmask_latch_scin, width: 5
  wire :tlb_way0_cmpmask_latch_scout, width: 5
  wire :tlb_way1_cmpmask_latch_act
  wire :tlb_way1_cmpmask_latch_delay_lclkr
  wire :tlb_way1_cmpmask_latch_mpw1_b
  wire :tlb_way1_cmpmask_latch_scin, width: 5
  wire :tlb_way1_cmpmask_latch_scout, width: 5
  wire :tlb_way2_cmpmask_latch_act
  wire :tlb_way2_cmpmask_latch_delay_lclkr
  wire :tlb_way2_cmpmask_latch_mpw1_b
  wire :tlb_way2_cmpmask_latch_scin, width: 5
  wire :tlb_way2_cmpmask_latch_scout, width: 5
  wire :tlb_way3_cmpmask_latch_act
  wire :tlb_way3_cmpmask_latch_delay_lclkr
  wire :tlb_way3_cmpmask_latch_mpw1_b
  wire :tlb_way3_cmpmask_latch_scin, width: 5
  wire :tlb_way3_cmpmask_latch_scout, width: 5
  wire :tlb_way0_xbitmask_latch_act
  wire :tlb_way0_xbitmask_latch_delay_lclkr
  wire :tlb_way0_xbitmask_latch_mpw1_b
  wire :tlb_way0_xbitmask_latch_scin, width: 5
  wire :tlb_way0_xbitmask_latch_scout, width: 5
  wire :tlb_way1_xbitmask_latch_act
  wire :tlb_way1_xbitmask_latch_delay_lclkr
  wire :tlb_way1_xbitmask_latch_mpw1_b
  wire :tlb_way1_xbitmask_latch_scin, width: 5
  wire :tlb_way1_xbitmask_latch_scout, width: 5
  wire :tlb_way2_xbitmask_latch_act
  wire :tlb_way2_xbitmask_latch_delay_lclkr
  wire :tlb_way2_xbitmask_latch_mpw1_b
  wire :tlb_way2_xbitmask_latch_scin, width: 5
  wire :tlb_way2_xbitmask_latch_scout, width: 5
  wire :tlb_way3_xbitmask_latch_act
  wire :tlb_way3_xbitmask_latch_delay_lclkr
  wire :tlb_way3_xbitmask_latch_mpw1_b
  wire :tlb_way3_xbitmask_latch_scin, width: 5
  wire :tlb_way3_xbitmask_latch_scout, width: 5
  wire :tlb_tag4_latch_act
  wire :tlb_tag4_latch_delay_lclkr
  wire :tlb_tag4_latch_mpw1_b
  wire :tlb_tag4_latch_scin, width: 122
  wire :tlb_tag4_latch_dout, width: 122
  wire :tlb_tag4_wayhit_latch_act
  wire :tlb_tag4_wayhit_latch_delay_lclkr
  wire :tlb_tag4_wayhit_latch_mpw1_b
  wire :tlb_tag4_wayhit_latch_scin, width: 5
  wire :tlb_tag4_wayhit_latch_dout, width: 5
  wire :tlb_addr4_latch_act
  wire :tlb_addr4_latch_delay_lclkr
  wire :tlb_addr4_latch_mpw1_b
  wire :tlb_addr4_latch_scin, width: 7
  wire :tlb_addr4_latch_dout, width: 7
  wire :tlb_dataina_latch_act
  wire :tlb_dataina_latch_delay_lclkr
  wire :tlb_dataina_latch_mpw1_b
  wire :tlb_dataina_latch_scin, width: 168
  wire :tlb_dataina_latch_scout, width: 168
  wire :tlb_dataina_latch_dout, width: 168
  wire :tlb_datainb_latch_act
  wire :tlb_datainb_latch_delay_lclkr
  wire :tlb_datainb_latch_mpw1_b
  wire :tlb_datainb_latch_scin, width: 168
  wire :tlb_datainb_latch_scout, width: 168
  wire :tlb_datainb_latch_dout, width: 168
  wire :lru_tag4_dataout_latch_act
  wire :lru_tag4_dataout_latch_delay_lclkr
  wire :lru_tag4_dataout_latch_mpw1_b
  wire :lru_tag4_dataout_latch_scin, width: 16
  wire :lru_tag4_dataout_latch_dout, width: 16
  wire :tlb_tag4_way_latch_delay_lclkr
  wire :tlb_tag4_way_latch_mpw1_b
  wire :tlb_tag4_way_latch_scin, width: 168
  wire :tlb_tag4_way_latch_scout, width: 168
  wire :tlb_tag4_way_latch_dout, width: 168
  wire :tlb_tag4_way_clone_latch_delay_lclkr
  wire :tlb_tag4_way_clone_latch_mpw1_b
  wire :tlb_tag4_way_clone_latch_scin, width: 168
  wire :tlb_tag4_way_clone_latch_scout, width: 168
  wire :tlb_tag4_way_clone_latch_dout, width: 168
  wire :tlb_tag4_way_rw_latch_delay_lclkr
  wire :tlb_tag4_way_rw_latch_mpw1_b
  wire :tlb_tag4_way_rw_latch_scin, width: 168
  wire :tlb_tag4_way_rw_latch_scout, width: 168
  wire :tlb_tag4_way_rw_latch_dout, width: 168
  wire :tlb_tag4_way_rw_clone_latch_delay_lclkr
  wire :tlb_tag4_way_rw_clone_latch_mpw1_b
  wire :tlb_tag4_way_rw_clone_latch_scin, width: 168
  wire :tlb_tag4_way_rw_clone_latch_scout, width: 168
  wire :tlb_tag4_way_rw_clone_latch_dout, width: 168
  wire :tlbwe_tag4_back_inv_latch_act
  wire :tlbwe_tag4_back_inv_latch_delay_lclkr
  wire :tlbwe_tag4_back_inv_latch_mpw1_b
  wire :tlbwe_tag4_back_inv_latch_scin, width: 3
  wire :tlbwe_tag4_back_inv_attr_latch_act
  wire :tlbwe_tag4_back_inv_attr_latch_delay_lclkr
  wire :tlbwe_tag4_back_inv_attr_latch_mpw1_b
  wire :tlbwe_tag4_back_inv_attr_latch_scin, width: 2
  wire :tlb_erat_val_latch_act
  wire :tlb_erat_val_latch_delay_lclkr
  wire :tlb_erat_val_latch_mpw1_b
  wire :tlb_erat_val_latch_scin, width: 10
  wire :tlb_erat_val_latch_dout, width: 10
  wire :tlb_erat_rel_latch_act
  wire :tlb_erat_rel_latch_delay_lclkr
  wire :tlb_erat_rel_latch_mpw1_b
  wire :tlb_erat_rel_latch_scin, width: 132
  wire :tlb_erat_rel_latch_scout, width: 132
  wire :tlb_erat_rel_latch_dout, width: 132
  wire :tlb_erat_rel_clone_latch_act
  wire :tlb_erat_rel_clone_latch_delay_lclkr
  wire :tlb_erat_rel_clone_latch_mpw1_b
  wire :tlb_erat_rel_clone_latch_scin, width: 132
  wire :tlb_erat_rel_clone_latch_scout, width: 132
  wire :tlb_erat_rel_clone_latch_dout, width: 132
  wire :tlb_erat_dup_latch_delay_lclkr
  wire :tlb_erat_dup_latch_mpw1_b
  wire :tlb_erat_dup_latch_scin, width: 22
  wire :lru_write_latch_act
  wire :lru_write_latch_delay_lclkr
  wire :lru_write_latch_mpw1_b
  wire :lru_write_latch_scin, width: 16
  wire :lru_write_latch_dout, width: 16
  wire :lru_wr_addr_latch_act
  wire :lru_wr_addr_latch_delay_lclkr
  wire :lru_wr_addr_latch_mpw1_b
  wire :lru_wr_addr_latch_scin, width: 7
  wire :lru_wr_addr_latch_dout, width: 7
  wire :lru_datain_latch_act
  wire :lru_datain_latch_delay_lclkr
  wire :lru_datain_latch_mpw1_b
  wire :lru_datain_latch_scin, width: 16
  wire :lru_datain_latch_dout, width: 16
  wire :eratmiss_done_latch_act
  wire :eratmiss_done_latch_delay_lclkr
  wire :eratmiss_done_latch_mpw1_b
  wire :eratmiss_done_latch_scin, width: 2
  wire :tlb_miss_latch_act
  wire :tlb_miss_latch_delay_lclkr
  wire :tlb_miss_latch_mpw1_b
  wire :tlb_miss_latch_scin, width: 2
  wire :tlb_inelig_latch_act
  wire :tlb_inelig_latch_delay_lclkr
  wire :tlb_inelig_latch_mpw1_b
  wire :tlb_inelig_latch_scin, width: 2
  wire :lrat_miss_latch_act
  wire :lrat_miss_latch_delay_lclkr
  wire :lrat_miss_latch_mpw1_b
  wire :lrat_miss_latch_scin, width: 2
  wire :pt_fault_latch_act
  wire :pt_fault_latch_delay_lclkr
  wire :pt_fault_latch_mpw1_b
  wire :pt_fault_latch_scin, width: 2
  wire :hv_priv_latch_act
  wire :hv_priv_latch_delay_lclkr
  wire :hv_priv_latch_mpw1_b
  wire :hv_priv_latch_scin, width: 2
  wire :tlb_tag5_except_latch_act
  wire :tlb_tag5_except_latch_delay_lclkr
  wire :tlb_tag5_except_latch_mpw1_b
  wire :tlb_tag5_except_latch_scin, width: 2
  wire :mm_xu_ord_par_mhit_err_latch_act
  wire :mm_xu_ord_par_mhit_err_latch_delay_lclkr
  wire :mm_xu_ord_par_mhit_err_latch_mpw1_b
  wire :mm_xu_ord_par_mhit_err_latch_scin, width: 3
  wire :lru_update_clear_enab_latch_act
  wire :lru_update_clear_enab_latch_delay_lclkr
  wire :lru_update_clear_enab_latch_mpw1_b
  wire :lru_update_clear_enab_latch_scin
  wire :tlb_tag5_parerr_zeroize_latch_act
  wire :tlb_tag5_parerr_zeroize_latch_delay_lclkr
  wire :tlb_tag5_parerr_zeroize_latch_mpw1_b
  wire :tlb_tag5_parerr_zeroize_latch_scin
  wire :tlb_tag5_itag_latch_act
  wire :tlb_tag5_itag_latch_delay_lclkr
  wire :tlb_tag5_itag_latch_mpw1_b
  wire :tlb_tag5_itag_latch_scin, width: 7
  wire :tlb_tag5_emq_latch_act
  wire :tlb_tag5_emq_latch_delay_lclkr
  wire :tlb_tag5_emq_latch_mpw1_b
  wire :tlb_tag5_emq_latch_scin, width: 4
  wire :tlb_tag5_perf_latch_act
  wire :tlb_tag5_perf_latch_delay_lclkr
  wire :tlb_tag5_perf_latch_mpw1_b
  wire :tlb_tag5_perf_latch_scin, width: 2
  wire :tlb_dsi_latch_act
  wire :tlb_dsi_latch_delay_lclkr
  wire :tlb_dsi_latch_mpw1_b
  wire :tlb_dsi_latch_scin, width: 2
  wire :tlb_isi_latch_act
  wire :tlb_isi_latch_delay_lclkr
  wire :tlb_isi_latch_mpw1_b
  wire :tlb_isi_latch_scin, width: 2
  wire :esr_pt_latch_act
  wire :esr_pt_latch_delay_lclkr
  wire :esr_pt_latch_mpw1_b
  wire :esr_pt_latch_scin, width: 2
  wire :esr_data_latch_act
  wire :esr_data_latch_delay_lclkr
  wire :esr_data_latch_mpw1_b
  wire :esr_data_latch_scin, width: 2
  wire :esr_st_latch_act
  wire :esr_st_latch_delay_lclkr
  wire :esr_st_latch_mpw1_b
  wire :esr_st_latch_scin, width: 2
  wire :esr_epid_latch_act
  wire :esr_epid_latch_delay_lclkr
  wire :esr_epid_latch_mpw1_b
  wire :esr_epid_latch_scin, width: 2
  wire :cr0_eq_latch_act
  wire :cr0_eq_latch_delay_lclkr
  wire :cr0_eq_latch_mpw1_b
  wire :cr0_eq_latch_scin, width: 2
  wire :cr0_eq_valid_latch_act
  wire :cr0_eq_valid_latch_delay_lclkr
  wire :cr0_eq_valid_latch_mpw1_b
  wire :cr0_eq_valid_latch_scin, width: 2
  wire :tlb_multihit_err_latch_act
  wire :tlb_multihit_err_latch_delay_lclkr
  wire :tlb_multihit_err_latch_mpw1_b
  wire :tlb_multihit_err_latch_scin, width: 2
  wire :tag4_parerr_latch_act
  wire :tag4_parerr_latch_delay_lclkr
  wire :tag4_parerr_latch_mpw1_b
  wire :tag4_parerr_latch_scin, width: 5
  wire :tlb_par_err_latch_act
  wire :tlb_par_err_latch_delay_lclkr
  wire :tlb_par_err_latch_mpw1_b
  wire :tlb_par_err_latch_scin, width: 2
  wire :lru_par_err_latch_act
  wire :lru_par_err_latch_delay_lclkr
  wire :lru_par_err_latch_mpw1_b
  wire :lru_par_err_latch_scin, width: 2
  wire :mmucr1_latch_delay_lclkr
  wire :mmucr1_latch_mpw1_b
  wire :mmucr1_latch_scin, width: 9
  wire :mmucr1_latch_scout, width: 9
  wire :mmucr1_clone_latch_delay_lclkr
  wire :mmucr1_clone_latch_mpw1_b
  wire :mmucr1_clone_latch_scin, width: 9
  wire :mmucr1_clone_latch_scout, width: 9
  wire :spare_a_latch_act
  wire :spare_a_latch_delay_lclkr
  wire :spare_a_latch_mpw1_b
  wire :spare_a_latch_scin, width: 16
  wire :spare_a_latch_scout, width: 16
  wire :spare_b_latch_act
  wire :spare_b_latch_delay_lclkr
  wire :spare_b_latch_mpw1_b
  wire :spare_b_latch_scin, width: 16
  wire :spare_b_latch_scout, width: 16
  wire :cswitch_latch_delay_lclkr
  wire :cswitch_latch_mpw1_b
  wire :cswitch_latch_scin, width: 8
  wire :spare_c_latch_act
  wire :spare_c_latch_delay_lclkr
  wire :spare_c_latch_mpw1_b
  wire :spare_c_latch_scin, width: 16
  wire :spare_nsl_latch_force_t
  wire :spare_nsl_latch_thold_b
  wire :spare_nsl_latch_delay_lclkr
  wire :spare_nsl_latch_mpw1_b
  wire :spare_nsl_latch_scin, width: 8
  wire :spare_nsl_latch_scout, width: 8
  wire :spare_nsl_clone_latch_force_t
  wire :spare_nsl_clone_latch_thold_b
  wire :spare_nsl_clone_latch_delay_lclkr
  wire :spare_nsl_clone_latch_mpw1_b
  wire :spare_nsl_clone_latch_scin, width: 8
  wire :spare_nsl_clone_latch_scout, width: 8
  wire :epcr_dmiuh_latch_force_t
  wire :epcr_dmiuh_latch_thold_b
  wire :epcr_dmiuh_latch_delay_lclkr
  wire :epcr_dmiuh_latch_mpw1_b
  wire :msr_gs_latch_force_t
  wire :msr_gs_latch_thold_b
  wire :msr_gs_latch_delay_lclkr
  wire :msr_gs_latch_mpw1_b
  wire :msr_pr_latch_force_t
  wire :msr_pr_latch_thold_b
  wire :msr_pr_latch_delay_lclkr
  wire :msr_pr_latch_mpw1_b
  wire :perv_2to1_reg_din, width: 5
  wire :perv_2to1_reg_q, width: 5
  wire :perv_1to0_reg_din, width: 5
  wire :perv_1to0_reg_q, width: 5
  wire :perv_nsl_lcbor_force_t
  wire :perv_nsl_lcbor_thold_b
  wire :perv_nsl_lcbor_clone_force_t
  wire :perv_nsl_lcbor_clone_thold_b
  wire :tlb_tag3_d_43_0, width: 44
  wire :tlb_tag3_d_45_44, width: 2
  wire :tlb_tag3_d_47_46, width: 2
  wire :tlb_tag3_d_121_48, width: 74
  wire :tlb_tag3_clone1_d_43_0, width: 44
  wire :tlb_tag3_clone1_d_45_44, width: 2
  wire :tlb_tag3_clone1_d_47_46, width: 2
  wire :tlb_tag3_clone1_d_121_48, width: 74
  wire :tlb_tag3_clone2_d_43_0, width: 44
  wire :tlb_tag3_clone2_d_45_44, width: 2
  wire :tlb_tag3_clone2_d_47_46, width: 2
  wire :tlb_tag3_clone2_d_121_48, width: 74
  wire :tlb_tag3_cmpmask_d_0_0
  wire :tlb_tag3_cmpmask_d_1_1
  wire :tlb_tag3_cmpmask_d_2_2
  wire :tlb_tag3_cmpmask_d_3_3
  wire :tlb_tag3_cmpmask_d_4_4
  wire :tlb_tag3_cmpmask_clone_d_0_0
  wire :tlb_tag3_cmpmask_clone_d_1_1
  wire :tlb_tag3_cmpmask_clone_d_2_2
  wire :tlb_tag3_cmpmask_clone_d_3_3
  wire :tlb_tag3_cmpmask_clone_d_4_4
  wire :tlb_way0_cmpmask_d_0_0
  wire :tlb_way0_cmpmask_d_1_1
  wire :tlb_way0_cmpmask_d_2_2
  wire :tlb_way0_cmpmask_d_3_3
  wire :tlb_way0_cmpmask_d_4_4
  wire :tlb_way0_xbitmask_d_0_0
  wire :tlb_way0_xbitmask_d_1_1
  wire :tlb_way0_xbitmask_d_2_2
  wire :tlb_way0_xbitmask_d_3_3
  wire :tlb_way0_xbitmask_d_4_4
  wire :tlb_way1_cmpmask_d_0_0
  wire :tlb_way1_cmpmask_d_1_1
  wire :tlb_way1_cmpmask_d_2_2
  wire :tlb_way1_cmpmask_d_3_3
  wire :tlb_way1_cmpmask_d_4_4
  wire :tlb_way1_xbitmask_d_0_0
  wire :tlb_way1_xbitmask_d_1_1
  wire :tlb_way1_xbitmask_d_2_2
  wire :tlb_way1_xbitmask_d_3_3
  wire :tlb_way1_xbitmask_d_4_4
  wire :tlb_way2_cmpmask_d_0_0
  wire :tlb_way2_cmpmask_d_1_1
  wire :tlb_way2_cmpmask_d_2_2
  wire :tlb_way2_cmpmask_d_3_3
  wire :tlb_way2_cmpmask_d_4_4
  wire :tlb_way2_xbitmask_d_0_0
  wire :tlb_way2_xbitmask_d_1_1
  wire :tlb_way2_xbitmask_d_2_2
  wire :tlb_way2_xbitmask_d_3_3
  wire :tlb_way2_xbitmask_d_4_4
  wire :tlb_way3_cmpmask_d_0_0
  wire :tlb_way3_cmpmask_d_1_1
  wire :tlb_way3_cmpmask_d_2_2
  wire :tlb_way3_cmpmask_d_3_3
  wire :tlb_way3_cmpmask_d_4_4
  wire :tlb_way3_xbitmask_d_0_0
  wire :tlb_way3_xbitmask_d_1_1
  wire :tlb_way3_xbitmask_d_2_2
  wire :tlb_way3_xbitmask_d_3_3
  wire :tlb_way3_xbitmask_d_4_4
  wire :tlb_way0_lo_calc_par_0_0
  wire :tlb_way0_lo_calc_par_1_1
  wire :tlb_way0_lo_calc_par_2_2
  wire :tlb_way0_lo_calc_par_3_3
  wire :tlb_way0_lo_calc_par_4_4
  wire :tlb_way0_lo_calc_par_5_5
  wire :tlb_way0_lo_calc_par_6_6
  wire :tlb_way0_lo_calc_par_7_7
  wire :tlb_way0_lo_calc_par_8_8
  wire :tlb_way0_lo_calc_par_9_9
  wire :tlb_way1_lo_calc_par_0_0
  wire :tlb_way1_lo_calc_par_1_1
  wire :tlb_way1_lo_calc_par_2_2
  wire :tlb_way1_lo_calc_par_3_3
  wire :tlb_way1_lo_calc_par_4_4
  wire :tlb_way1_lo_calc_par_5_5
  wire :tlb_way1_lo_calc_par_6_6
  wire :tlb_way1_lo_calc_par_7_7
  wire :tlb_way1_lo_calc_par_8_8
  wire :tlb_way1_lo_calc_par_9_9
  wire :tlb_way2_lo_calc_par_0_0
  wire :tlb_way2_lo_calc_par_1_1
  wire :tlb_way2_lo_calc_par_2_2
  wire :tlb_way2_lo_calc_par_3_3
  wire :tlb_way2_lo_calc_par_4_4
  wire :tlb_way2_lo_calc_par_5_5
  wire :tlb_way2_lo_calc_par_6_6
  wire :tlb_way2_lo_calc_par_7_7
  wire :tlb_way2_lo_calc_par_8_8
  wire :tlb_way2_lo_calc_par_9_9
  wire :tlb_way3_lo_calc_par_0_0
  wire :tlb_way3_lo_calc_par_1_1
  wire :tlb_way3_lo_calc_par_2_2
  wire :tlb_way3_lo_calc_par_3_3
  wire :tlb_way3_lo_calc_par_4_4
  wire :tlb_way3_lo_calc_par_5_5
  wire :tlb_way3_lo_calc_par_6_6
  wire :tlb_way3_lo_calc_par_7_7
  wire :tlb_way3_lo_calc_par_8_8
  wire :tlb_way3_lo_calc_par_9_9
  wire :tlb_way0_hi_calc_par_0_0
  wire :tlb_way0_hi_calc_par_1_1
  wire :tlb_way0_hi_calc_par_2_2
  wire :tlb_way0_hi_calc_par_3_3
  wire :tlb_way0_hi_calc_par_4_4
  wire :tlb_way0_hi_calc_par_5_5
  wire :tlb_way0_hi_calc_par_6_6
  wire :tlb_way0_hi_calc_par_7_7
  wire :tlb_way0_hi_calc_par_8_8
  wire :tlb_way0_hi_calc_par_9_9
  wire :tlb_way1_hi_calc_par_0_0
  wire :tlb_way1_hi_calc_par_1_1
  wire :tlb_way1_hi_calc_par_2_2
  wire :tlb_way1_hi_calc_par_3_3
  wire :tlb_way1_hi_calc_par_4_4
  wire :tlb_way1_hi_calc_par_5_5
  wire :tlb_way1_hi_calc_par_6_6
  wire :tlb_way1_hi_calc_par_7_7
  wire :tlb_way1_hi_calc_par_8_8
  wire :tlb_way1_hi_calc_par_9_9
  wire :tlb_way2_hi_calc_par_0_0
  wire :tlb_way2_hi_calc_par_1_1
  wire :tlb_way2_hi_calc_par_2_2
  wire :tlb_way2_hi_calc_par_3_3
  wire :tlb_way2_hi_calc_par_4_4
  wire :tlb_way2_hi_calc_par_5_5
  wire :tlb_way2_hi_calc_par_6_6
  wire :tlb_way2_hi_calc_par_7_7
  wire :tlb_way2_hi_calc_par_8_8
  wire :tlb_way2_hi_calc_par_9_9
  wire :tlb_way3_hi_calc_par_0_0
  wire :tlb_way3_hi_calc_par_1_1
  wire :tlb_way3_hi_calc_par_2_2
  wire :tlb_way3_hi_calc_par_3_3
  wire :tlb_way3_hi_calc_par_4_4
  wire :tlb_way3_hi_calc_par_5_5
  wire :tlb_way3_hi_calc_par_6_6
  wire :tlb_way3_hi_calc_par_7_7
  wire :tlb_way3_hi_calc_par_8_8
  wire :tlb_way3_hi_calc_par_9_9
  wire :tag4_parerr_d_0_0
  wire :tlb_tag4_d_43_0, width: 44
  wire :tlb_tag4_d_45_44, width: 2
  wire :tlb_tag4_d_47_46, width: 2
  wire :tlb_tag4_d_121_48, width: 74
  wire :tlb_tag4_wayhit_d_0_0
  wire :addr_enable_0_0
  wire :addr_enable_1_1
  wire :addr_enable_2_2
  wire :addr_enable_3_3
  wire :addr_enable_4_4
  wire :addr_enable_5_5
  wire :addr_enable_6_6
  wire :addr_enable_7_7
  wire :addr_enable_8_8
  wire :state_enable_0_0
  wire :state_enable_1_1
  wire :addr_enable_clone_0_0
  wire :addr_enable_clone_1_1
  wire :addr_enable_clone_2_2
  wire :addr_enable_clone_3_3
  wire :addr_enable_clone_4_4
  wire :addr_enable_clone_5_5
  wire :addr_enable_clone_6_6
  wire :addr_enable_clone_7_7
  wire :addr_enable_clone_8_8
  wire :state_enable_clone_0_0
  wire :state_enable_clone_1_1
  wire :lru_datain_d_0_0
  wire :lru_datain_d_7_4, width: 4
  wire :lru_datain_d_8_8
  wire :lru_datain_d_11_9, width: 3
  wire :lru_datain_d_15_12, width: 4
  wire :lru_datain_alt_d_0_0
  wire :lru_datain_alt_d_1_1
  wire :lru_datain_alt_d_2_2
  wire :lru_datain_alt_d_5_3, width: 3
  wire :lru_calc_par_0_0
  wire :lru_calc_par_1_1
  wire :LRU_UPDATE_DATA_PT_0_0
  wire :LRU_UPDATE_DATA_PT_1_1
  wire :LRU_UPDATE_DATA_PT_2_2
  wire :LRU_UPDATE_DATA_PT_3_3
  wire :LRU_UPDATE_DATA_PT_4_4
  wire :LRU_UPDATE_DATA_PT_5_5
  wire :LRU_UPDATE_DATA_PT_6_6
  wire :LRU_UPDATE_DATA_PT_7_7
  wire :LRU_UPDATE_DATA_PT_8_8
  wire :LRU_UPDATE_DATA_PT_9_9
  wire :LRU_UPDATE_DATA_PT_10_10
  wire :LRU_UPDATE_DATA_PT_11_11
  wire :LRU_UPDATE_DATA_PT_12_12
  wire :LRU_UPDATE_DATA_PT_13_13
  wire :LRU_UPDATE_DATA_PT_14_14
  wire :LRU_UPDATE_DATA_PT_15_15
  wire :LRU_UPDATE_DATA_PT_16_16
  wire :LRU_UPDATE_DATA_PT_17_17
  wire :LRU_UPDATE_DATA_PT_18_18
  wire :LRU_UPDATE_DATA_PT_19_19
  wire :LRU_UPDATE_DATA_PT_20_20
  wire :LRU_UPDATE_DATA_PT_21_21
  wire :LRU_UPDATE_DATA_PT_22_22
  wire :LRU_UPDATE_DATA_PT_23_23
  wire :LRU_UPDATE_DATA_PT_24_24
  wire :LRU_UPDATE_DATA_PT_25_25
  wire :LRU_UPDATE_DATA_PT_26_26
  wire :LRU_UPDATE_DATA_PT_27_27
  wire :LRU_UPDATE_DATA_PT_28_28
  wire :LRU_UPDATE_DATA_PT_29_29
  wire :LRU_UPDATE_DATA_PT_30_30
  wire :LRU_UPDATE_DATA_PT_31_31
  wire :LRU_UPDATE_DATA_PT_32_32
  wire :LRU_UPDATE_DATA_PT_33_33
  wire :LRU_UPDATE_DATA_PT_34_34
  wire :LRU_UPDATE_DATA_PT_35_35
  wire :LRU_UPDATE_DATA_PT_36_36
  wire :LRU_UPDATE_DATA_PT_37_37
  wire :LRU_UPDATE_DATA_PT_38_38
  wire :LRU_UPDATE_DATA_PT_39_39
  wire :LRU_UPDATE_DATA_PT_40_40
  wire :LRU_UPDATE_DATA_PT_41_41
  wire :LRU_UPDATE_DATA_PT_42_42
  wire :LRU_UPDATE_DATA_PT_43_43
  wire :LRU_UPDATE_DATA_PT_44_44
  wire :LRU_UPDATE_DATA_PT_45_45
  wire :LRU_UPDATE_DATA_PT_46_46
  wire :LRU_UPDATE_DATA_PT_47_47
  wire :LRU_UPDATE_DATA_PT_48_48
  wire :LRU_UPDATE_DATA_PT_49_49
  wire :LRU_UPDATE_DATA_PT_50_50
  wire :LRU_UPDATE_DATA_PT_51_51
  wire :LRU_UPDATE_DATA_PT_52_52
  wire :LRU_UPDATE_DATA_PT_53_53
  wire :LRU_UPDATE_DATA_PT_54_54
  wire :LRU_UPDATE_DATA_PT_55_55
  wire :LRU_UPDATE_DATA_PT_56_56
  wire :LRU_UPDATE_DATA_PT_57_57
  wire :LRU_UPDATE_DATA_PT_58_58
  wire :LRU_UPDATE_DATA_PT_59_59
  wire :LRU_UPDATE_DATA_PT_60_60
  wire :LRU_UPDATE_DATA_PT_61_61
  wire :LRU_UPDATE_DATA_PT_62_62
  wire :LRU_UPDATE_DATA_PT_63_63
  wire :LRU_UPDATE_DATA_PT_64_64
  wire :LRU_UPDATE_DATA_PT_65_65
  wire :LRU_UPDATE_DATA_PT_66_66
  wire :LRU_UPDATE_DATA_PT_67_67
  wire :LRU_UPDATE_DATA_PT_68_68
  wire :LRU_UPDATE_DATA_PT_69_69
  wire :LRU_UPDATE_DATA_PT_70_70
  wire :LRU_UPDATE_DATA_PT_71_71
  wire :LRU_UPDATE_DATA_PT_72_72
  wire :LRU_UPDATE_DATA_PT_73_73
  wire :LRU_UPDATE_DATA_PT_74_74
  wire :LRU_UPDATE_DATA_PT_75_75
  wire :LRU_UPDATE_DATA_PT_76_76
  wire :LRU_UPDATE_DATA_PT_77_77
  wire :LRU_UPDATE_DATA_PT_78_78
  wire :LRU_UPDATE_DATA_PT_79_79
  wire :LRU_UPDATE_DATA_PT_80_80
  wire :LRU_UPDATE_DATA_PT_81_81
  wire :LRU_UPDATE_DATA_PT_82_82
  wire :LRU_UPDATE_DATA_PT_83_83
  wire :LRU_UPDATE_DATA_PT_84_84
  wire :LRU_UPDATE_DATA_PT_85_85
  wire :LRU_UPDATE_DATA_PT_86_86
  wire :LRU_UPDATE_DATA_PT_87_87
  wire :LRU_UPDATE_DATA_PT_88_88
  wire :LRU_UPDATE_DATA_PT_89_89
  wire :LRU_UPDATE_DATA_PT_90_90
  wire :LRU_UPDATE_DATA_PT_91_91
  wire :LRU_UPDATE_DATA_PT_92_92
  wire :LRU_UPDATE_DATA_PT_93_93
  wire :LRU_UPDATE_DATA_PT_94_94
  wire :LRU_UPDATE_DATA_PT_95_95
  wire :LRU_UPDATE_DATA_PT_96_96
  wire :LRU_UPDATE_DATA_PT_97_97
  wire :LRU_UPDATE_DATA_PT_98_98
  wire :LRU_UPDATE_DATA_PT_99_99
  wire :LRU_UPDATE_DATA_PT_100_100
  wire :LRU_UPDATE_DATA_PT_101_101
  wire :LRU_UPDATE_DATA_PT_102_102
  wire :LRU_UPDATE_DATA_PT_103_103
  wire :LRU_UPDATE_DATA_PT_104_104
  wire :LRU_UPDATE_DATA_PT_105_105
  wire :LRU_UPDATE_DATA_PT_106_106
  wire :LRU_UPDATE_DATA_PT_107_107
  wire :LRU_UPDATE_DATA_PT_108_108
  wire :LRU_UPDATE_DATA_PT_109_109
  wire :LRU_UPDATE_DATA_PT_110_110
  wire :LRU_UPDATE_DATA_PT_111_111
  wire :LRU_UPDATE_DATA_PT_112_112
  wire :LRU_UPDATE_DATA_PT_113_113
  wire :LRU_UPDATE_DATA_PT_114_114
  wire :LRU_UPDATE_DATA_PT_115_115
  wire :LRU_UPDATE_DATA_PT_116_116
  wire :LRU_UPDATE_DATA_PT_117_117
  wire :LRU_UPDATE_DATA_PT_118_118
  wire :LRU_UPDATE_DATA_PT_119_119
  wire :LRU_UPDATE_DATA_PT_120_120
  wire :LRU_UPDATE_DATA_PT_121_121
  wire :LRU_UPDATE_DATA_PT_122_122
  wire :LRU_UPDATE_DATA_PT_123_123
  wire :LRU_UPDATE_DATA_PT_124_124
  wire :LRU_UPDATE_DATA_PT_125_125
  wire :LRU_UPDATE_DATA_PT_126_126
  wire :LRU_UPDATE_DATA_PT_127_127
  wire :LRU_UPDATE_DATA_PT_128_128
  wire :LRU_UPDATE_DATA_PT_129_129
  wire :LRU_UPDATE_DATA_PT_130_130
  wire :LRU_UPDATE_DATA_PT_131_131
  wire :LRU_UPDATE_DATA_PT_132_132
  wire :LRU_UPDATE_DATA_PT_133_133
  wire :LRU_UPDATE_DATA_PT_134_134
  wire :LRU_UPDATE_DATA_PT_135_135
  wire :LRU_UPDATE_DATA_PT_136_136
  wire :LRU_UPDATE_DATA_PT_137_137
  wire :LRU_UPDATE_DATA_PT_138_138
  wire :LRU_UPDATE_DATA_PT_139_139
  wire :LRU_UPDATE_DATA_PT_140_140
  wire :LRU_UPDATE_DATA_PT_141_141
  wire :LRU_UPDATE_DATA_PT_142_142
  wire :LRU_UPDATE_DATA_PT_143_143
  wire :LRU_UPDATE_DATA_PT_144_144
  wire :LRU_UPDATE_DATA_PT_145_145
  wire :LRU_UPDATE_DATA_PT_146_146
  wire :LRU_UPDATE_DATA_PT_147_147
  wire :LRU_UPDATE_DATA_PT_148_148
  wire :LRU_UPDATE_DATA_PT_149_149
  wire :LRU_UPDATE_DATA_PT_150_150
  wire :LRU_UPDATE_DATA_PT_151_151
  wire :LRU_UPDATE_DATA_PT_152_152
  wire :LRU_UPDATE_DATA_PT_153_153
  wire :LRU_UPDATE_DATA_PT_154_154
  wire :LRU_UPDATE_DATA_PT_155_155
  wire :LRU_UPDATE_DATA_PT_156_156
  wire :LRU_UPDATE_DATA_PT_157_157
  wire :LRU_UPDATE_DATA_PT_158_158
  wire :LRU_UPDATE_DATA_PT_159_159
  wire :LRU_UPDATE_DATA_PT_160_160
  wire :LRU_UPDATE_DATA_PT_161_161
  wire :LRU_UPDATE_DATA_PT_162_162
  wire :LRU_UPDATE_DATA_PT_163_163
  wire :LRU_UPDATE_DATA_PT_164_164
  wire :LRU_UPDATE_DATA_PT_165_165
  wire :LRU_UPDATE_DATA_PT_166_166
  wire :LRU_UPDATE_DATA_PT_167_167
  wire :LRU_UPDATE_DATA_PT_168_168
  wire :LRU_UPDATE_DATA_PT_169_169
  wire :lru_update_data_0_0
  wire :lru_update_data_1_1
  wire :lru_update_data_2_2
  wire :tlb_dataina_d_83_0, width: 84
  wire :tlb_dataina_d_167_84, width: 84
  wire :tlb_datainb_d_83_0, width: 84
  wire :tlb_datainb_d_167_84, width: 84
  wire :ptereload_req_derived_usxwr_0_0
  wire :ptereload_req_derived_usxwr_1_1
  wire :ptereload_req_derived_usxwr_2_2
  wire :ptereload_req_derived_usxwr_3_3
  wire :ptereload_req_derived_usxwr_4_4
  wire :ptereload_req_derived_usxwr_5_5
  wire :tlb_datain_lo_tlbwe_0_par_0_0
  wire :tlb_datain_lo_tlbwe_0_par_1_1
  wire :tlb_datain_lo_tlbwe_0_par_2_2
  wire :tlb_datain_lo_tlbwe_0_par_3_3
  wire :tlb_datain_lo_tlbwe_0_par_4_4
  wire :tlb_datain_lo_tlbwe_0_par_5_5
  wire :tlb_datain_lo_tlbwe_0_par_6_6
  wire :tlb_datain_lo_tlbwe_0_par_7_7
  wire :tlb_datain_lo_tlbwe_0_par_8_8
  wire :tlb_datain_lo_tlbwe_0_par_9_9
  wire :tlb_datain_lo_tlbwe_1_par_0_0
  wire :tlb_datain_lo_tlbwe_1_par_1_1
  wire :tlb_datain_lo_tlbwe_1_par_2_2
  wire :tlb_datain_lo_tlbwe_1_par_3_3
  wire :tlb_datain_lo_tlbwe_1_par_4_4
  wire :tlb_datain_lo_tlbwe_1_par_5_5
  wire :tlb_datain_lo_tlbwe_1_par_6_6
  wire :tlb_datain_lo_tlbwe_1_par_7_7
  wire :tlb_datain_lo_tlbwe_1_par_8_8
  wire :tlb_datain_lo_tlbwe_1_par_9_9
  wire :tlb_datain_lo_ptereload_par_0_0
  wire :tlb_datain_lo_ptereload_par_1_1
  wire :tlb_datain_lo_ptereload_par_2_2
  wire :tlb_datain_lo_ptereload_par_3_3
  wire :tlb_datain_lo_ptereload_par_4_4
  wire :tlb_datain_lo_ptereload_par_5_5
  wire :tlb_datain_lo_ptereload_par_6_6
  wire :tlb_datain_lo_ptereload_par_7_7
  wire :tlb_datain_lo_ptereload_par_8_8
  wire :tlb_datain_lo_ptereload_par_9_9
  wire :tlb_datain_hi_hv_tlbwe_0_par_0_0
  wire :tlb_datain_hi_hv_tlbwe_0_par_1_1
  wire :tlb_datain_hi_hv_tlbwe_0_par_2_2
  wire :tlb_datain_hi_hv_tlbwe_0_par_3_3
  wire :tlb_datain_hi_hv_tlbwe_0_par_4_4
  wire :tlb_datain_hi_hv_tlbwe_0_par_5_5
  wire :tlb_datain_hi_hv_tlbwe_0_par_6_6
  wire :tlb_datain_hi_hv_tlbwe_0_par_7_7
  wire :tlb_datain_hi_hv_tlbwe_0_par_8_8
  wire :tlb_datain_hi_hv_tlbwe_0_par_9_9
  wire :tlb_datain_hi_hv_tlbwe_1_par_0_0
  wire :tlb_datain_hi_hv_tlbwe_1_par_1_1
  wire :tlb_datain_hi_hv_tlbwe_1_par_2_2
  wire :tlb_datain_hi_hv_tlbwe_1_par_3_3
  wire :tlb_datain_hi_hv_tlbwe_1_par_4_4
  wire :tlb_datain_hi_hv_tlbwe_1_par_5_5
  wire :tlb_datain_hi_hv_tlbwe_1_par_6_6
  wire :tlb_datain_hi_hv_tlbwe_1_par_7_7
  wire :tlb_datain_hi_hv_tlbwe_1_par_8_8
  wire :tlb_datain_hi_hv_tlbwe_1_par_9_9
  wire :tlb_datain_hi_gs_tlbwe_0_par_0_0
  wire :tlb_datain_hi_gs_tlbwe_0_par_1_1
  wire :tlb_datain_hi_gs_tlbwe_0_par_2_2
  wire :tlb_datain_hi_gs_tlbwe_0_par_3_3
  wire :tlb_datain_hi_gs_tlbwe_0_par_4_4
  wire :tlb_datain_hi_gs_tlbwe_0_par_5_5
  wire :tlb_datain_hi_gs_tlbwe_0_par_6_6
  wire :tlb_datain_hi_gs_tlbwe_0_par_7_7
  wire :tlb_datain_hi_gs_tlbwe_0_par_8_8
  wire :tlb_datain_hi_gs_tlbwe_0_par_9_9
  wire :tlb_datain_hi_gs_tlbwe_1_par_0_0
  wire :tlb_datain_hi_gs_tlbwe_1_par_1_1
  wire :tlb_datain_hi_gs_tlbwe_1_par_2_2
  wire :tlb_datain_hi_gs_tlbwe_1_par_3_3
  wire :tlb_datain_hi_gs_tlbwe_1_par_4_4
  wire :tlb_datain_hi_gs_tlbwe_1_par_5_5
  wire :tlb_datain_hi_gs_tlbwe_1_par_6_6
  wire :tlb_datain_hi_gs_tlbwe_1_par_7_7
  wire :tlb_datain_hi_gs_tlbwe_1_par_8_8
  wire :tlb_datain_hi_gs_tlbwe_1_par_9_9
  wire :tlb_datain_hi_hv_ptereload_par_0_0
  wire :tlb_datain_hi_hv_ptereload_par_1_1
  wire :tlb_datain_hi_hv_ptereload_par_2_2
  wire :tlb_datain_hi_hv_ptereload_par_3_3
  wire :tlb_datain_hi_hv_ptereload_par_4_4
  wire :tlb_datain_hi_hv_ptereload_par_5_5
  wire :tlb_datain_hi_hv_ptereload_par_6_6
  wire :tlb_datain_hi_hv_ptereload_par_7_7
  wire :tlb_datain_hi_hv_ptereload_par_8_8
  wire :tlb_datain_hi_hv_ptereload_par_9_9
  wire :tlb_datain_hi_gs_ptereload_par_0_0
  wire :tlb_datain_hi_gs_ptereload_par_1_1
  wire :tlb_datain_hi_gs_ptereload_par_2_2
  wire :tlb_datain_hi_gs_ptereload_par_3_3
  wire :tlb_datain_hi_gs_ptereload_par_4_4
  wire :tlb_datain_hi_gs_ptereload_par_5_5
  wire :tlb_datain_hi_gs_ptereload_par_6_6
  wire :tlb_datain_hi_gs_ptereload_par_7_7
  wire :tlb_datain_hi_gs_ptereload_par_8_8
  wire :tlb_datain_hi_gs_ptereload_par_9_9
  wire :tlb_erat_rel_d_7_0, width: 8
  wire :tlb_erat_rel_d_8_8
  wire :tlb_erat_rel_d_9_9
  wire :tlb_erat_rel_d_15_10, width: 6
  wire :tlb_erat_rel_d_20_16, width: 5
  wire :tlb_erat_rel_d_24_21, width: 4
  wire :tlb_erat_rel_d_25_25
  wire :tlb_erat_rel_d_26_26
  wire :tlb_erat_rel_d_28_27, width: 2
  wire :tlb_erat_rel_d_29_29
  wire :tlb_erat_rel_d_31_30, width: 2
  wire :tlb_erat_rel_d_61_32, width: 30
  wire :tlb_erat_rel_d_66_66
  wire :tlb_erat_rel_d_68_67, width: 2
  wire :tlb_erat_rel_d_70_69, width: 2
  wire :tlb_erat_rel_d_74_71, width: 4
  wire :tlb_erat_rel_d_75_75
  wire :tlb_erat_rel_d_78_76, width: 3
  wire :tlb_erat_rel_d_79_79
  wire :tlb_erat_rel_d_131_80, width: 52
  wire :tlb_erat_rel_clone_d_7_0, width: 8
  wire :tlb_erat_rel_clone_d_8_8
  wire :tlb_erat_rel_clone_d_9_9
  wire :tlb_erat_rel_clone_d_15_10, width: 6
  wire :tlb_erat_rel_clone_d_20_16, width: 5
  wire :tlb_erat_rel_clone_d_24_21, width: 4
  wire :tlb_erat_rel_clone_d_25_25
  wire :tlb_erat_rel_clone_d_26_26
  wire :tlb_erat_rel_clone_d_28_27, width: 2
  wire :tlb_erat_rel_clone_d_29_29
  wire :tlb_erat_rel_clone_d_31_30, width: 2
  wire :tlb_erat_rel_clone_d_61_32, width: 30
  wire :tlb_erat_rel_clone_d_66_66
  wire :tlb_erat_rel_clone_d_68_67, width: 2
  wire :tlb_erat_rel_clone_d_70_69, width: 2
  wire :tlb_erat_rel_clone_d_74_71, width: 4
  wire :tlb_erat_rel_clone_d_75_75
  wire :tlb_erat_rel_clone_d_78_76, width: 3
  wire :tlb_erat_rel_clone_d_79_79
  wire :tlb_erat_rel_clone_d_131_80, width: 52
  wire :tlb_erat_val_d_0_0
  wire :tlb_erat_val_d_4_1, width: 4
  wire :tlb_erat_val_d_5_5
  wire :tlb_erat_val_d_9_6, width: 4
  wire :tlb_erat_dup_d_0_0
  wire :tlb_erat_dup_d_1_1
  wire :tlb_erat_dup_d_4_2, width: 3
  wire :tlb_erat_dup_d_5_5
  wire :tlb_erat_dup_d_6_6
  wire :tlb_erat_dup_d_7_7
  wire :tlb_erat_dup_d_8_8
  wire :tlb_erat_dup_d_9_9
  wire :tlb_erat_dup_d_10_10
  wire :tlb_erat_dup_d_11_11
  wire :tlb_erat_dup_d_14_12, width: 3
  wire :tlb_erat_dup_d_15_15
  wire :tlb_erat_dup_d_16_16
  wire :tlb_erat_dup_d_17_17
  wire :tlb_erat_dup_d_18_18
  wire :tlb_erat_dup_d_19_19
  wire :tlb_erat_dup_d_20_20
  wire :tlb_erat_dup_d_21_21
  wire :mm_xu_ord_par_mhit_err_d_0_0
  wire :mm_xu_ord_par_mhit_err_d_1_1
  wire :mm_xu_ord_par_mhit_err_d_2_2
  wire :tlb_mas0_esel_1_0, width: 2
  wire :tlb_mas2_epn_19_0, width: 20
  wire :tlb_mas2_epn_51_20, width: 32
  wire :tlbwe_tag4_back_inv_d_0_0
  wire :tlbwe_tag4_back_inv_d_2_1, width: 2
  wire :tlbwe_tag4_back_inv_attr_d_1_1
  wire :tlb_htw_req_tag_18_0, width: 19
  wire :tlb_htw_req_tag_21_19, width: 3
  wire :tlb_htw_req_tag_22_22
  wire :tlb_htw_req_tag_23_23
  wire :tlb_htw_req_tag_31_24, width: 8
  wire :tlb_htw_req_tag_47_32, width: 16
  wire :tlb_htw_req_tag_48_48
  wire :tlb_htw_req_tag_49_49
  wire :tlb_htw_req_tag_50_50
  wire :tlb_htw_req_tag_51_51
  wire :tlb_htw_req_tag_55_52, width: 4
  wire :tlb_htw_req_tag_69_56, width: 14
  wire :tlb_htw_req_tag_121_70, width: 52
  wire :tlb_cmp_perf_event_t0_0_0
  wire :tlb_cmp_perf_event_t0_1_1
  wire :tlb_cmp_perf_event_t0_2_2
  wire :tlb_cmp_perf_event_t0_3_3
  wire :tlb_cmp_perf_event_t0_4_4
  wire :tlb_cmp_perf_event_t0_5_5
  wire :tlb_cmp_perf_event_t0_6_6
  wire :tlb_cmp_perf_event_t0_7_7
  wire :tlb_cmp_perf_event_t0_8_8
  wire :tlb_cmp_perf_event_t0_9_9
  wire :tlb_cmp_perf_event_t1_0_0
  wire :tlb_cmp_perf_event_t1_1_1
  wire :tlb_cmp_perf_event_t1_2_2
  wire :tlb_cmp_perf_event_t1_3_3
  wire :tlb_cmp_perf_event_t1_4_4
  wire :tlb_cmp_perf_event_t1_5_5
  wire :tlb_cmp_perf_event_t1_6_6
  wire :tlb_cmp_perf_event_t1_7_7
  wire :tlb_cmp_perf_event_t1_8_8
  wire :tlb_cmp_perf_event_t1_9_9
  wire :tlb_tag5_perf_d_0_0
  wire :tlb_tag5_perf_d_1_1
  wire :tlb_cmp_dbg_tag5_except_thdid_q_0_0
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
  wire :unused_dc_13_13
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
  wire :unused_dc_27_27
  wire :unused_dc_28_28
  wire :unused_dc_29_29
  wire :unused_dc_30_30
  wire :unused_dc_31_31
  wire :unused_dc_32_32
  wire :unused_dc_33_33
  wire :unused_dc_34_34
  wire :unused_dc_40_40
  wire :unused_dc_41_41
  wire :ac_func_scan_out_0_0
  wire :ac_func_scan_out_1_1
  wire :ac_func_scan_out_2_2

  instance :matchline_comb0, MmqTlbMatchline
  port :vdd => [:matchline_comb0, :vdd]
  port :gnd => [:matchline_comb0, :gnd]
  port :matchline_comb0_addr_in => [:matchline_comb0, :addr_in]
  port :addr_enable => [:matchline_comb0, :addr_enable]
  port :matchline_comb0_comp_pgsize => [:matchline_comb0, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb0, :pgsize_enable]
  port :matchline_comb0_entry_size => [:matchline_comb0, :entry_size]
  port :tlb_way0_cmpmask_q => [:matchline_comb0, :entry_cmpmask]
  port :matchline_comb0_entry_xbit => [:matchline_comb0, :entry_xbit]
  port :tlb_way0_xbitmask_q => [:matchline_comb0, :entry_xbitmask]
  port :matchline_comb0_entry_epn => [:matchline_comb0, :entry_epn]
  port :matchline_comb0_comp_class => [:matchline_comb0, :comp_class]
  port :matchline_comb0_entry_class => [:matchline_comb0, :entry_class]
  port :class_enable => [:matchline_comb0, :class_enable]
  port :comp_extclass => [:matchline_comb0, :comp_extclass]
  port :matchline_comb0_entry_extclass => [:matchline_comb0, :entry_extclass]
  port :extclass_enable => [:matchline_comb0, :extclass_enable]
  port :matchline_comb0_comp_state => [:matchline_comb0, :comp_state]
  port :matchline_comb0_entry_gs => [:matchline_comb0, :entry_gs]
  port :matchline_comb0_entry_ts => [:matchline_comb0, :entry_ts]
  port :state_enable => [:matchline_comb0, :state_enable]
  port :matchline_comb0_entry_thdid => [:matchline_comb0, :entry_thdid]
  port :matchline_comb0_comp_thdid => [:matchline_comb0, :comp_thdid]
  port :thdid_enable => [:matchline_comb0, :thdid_enable]
  port :matchline_comb0_entry_pid => [:matchline_comb0, :entry_pid]
  port :matchline_comb0_comp_pid => [:matchline_comb0, :comp_pid]
  port :pid_enable => [:matchline_comb0, :pid_enable]
  port :matchline_comb0_entry_lpid => [:matchline_comb0, :entry_lpid]
  port :matchline_comb0_comp_lpid => [:matchline_comb0, :comp_lpid]
  port :lpid_enable => [:matchline_comb0, :lpid_enable]
  port :matchline_comb0_entry_ind => [:matchline_comb0, :entry_ind]
  port :comp_ind => [:matchline_comb0, :comp_ind]
  port :ind_enable => [:matchline_comb0, :ind_enable]
  port :matchline_comb0_entry_iprot => [:matchline_comb0, :entry_iprot]
  port :comp_iprot => [:matchline_comb0, :comp_iprot]
  port :iprot_enable => [:matchline_comb0, :iprot_enable]
  port :matchline_comb0_entry_v => [:matchline_comb0, :entry_v]
  port :matchline_comb0_comp_invalidate => [:matchline_comb0, :comp_invalidate]
  port [:matchline_comb0, :match] => :matchline_comb0_match
  port [:matchline_comb0, :dbg_addr_match] => :tlb_way0_addr_match
  port [:matchline_comb0, :dbg_pgsize_match] => :tlb_way0_pgsize_match
  port [:matchline_comb0, :dbg_class_match] => :tlb_way0_class_match
  port [:matchline_comb0, :dbg_extclass_match] => :tlb_way0_extclass_match
  port [:matchline_comb0, :dbg_state_match] => :tlb_way0_state_match
  port [:matchline_comb0, :dbg_thdid_match] => :tlb_way0_thdid_match
  port [:matchline_comb0, :dbg_pid_match] => :tlb_way0_pid_match
  port [:matchline_comb0, :dbg_lpid_match] => :tlb_way0_lpid_match
  port [:matchline_comb0, :dbg_ind_match] => :tlb_way0_ind_match
  port [:matchline_comb0, :dbg_iprot_match] => :tlb_way0_iprot_match

  instance :matchline_comb1, MmqTlbMatchline
  port :vdd => [:matchline_comb1, :vdd]
  port :gnd => [:matchline_comb1, :gnd]
  port :matchline_comb1_addr_in => [:matchline_comb1, :addr_in]
  port :addr_enable => [:matchline_comb1, :addr_enable]
  port :matchline_comb1_comp_pgsize => [:matchline_comb1, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb1, :pgsize_enable]
  port :matchline_comb1_entry_size => [:matchline_comb1, :entry_size]
  port :tlb_way1_cmpmask_q => [:matchline_comb1, :entry_cmpmask]
  port :matchline_comb1_entry_xbit => [:matchline_comb1, :entry_xbit]
  port :tlb_way1_xbitmask_q => [:matchline_comb1, :entry_xbitmask]
  port :matchline_comb1_entry_epn => [:matchline_comb1, :entry_epn]
  port :matchline_comb1_comp_class => [:matchline_comb1, :comp_class]
  port :matchline_comb1_entry_class => [:matchline_comb1, :entry_class]
  port :class_enable => [:matchline_comb1, :class_enable]
  port :comp_extclass => [:matchline_comb1, :comp_extclass]
  port :matchline_comb1_entry_extclass => [:matchline_comb1, :entry_extclass]
  port :extclass_enable => [:matchline_comb1, :extclass_enable]
  port :matchline_comb1_comp_state => [:matchline_comb1, :comp_state]
  port :matchline_comb1_entry_gs => [:matchline_comb1, :entry_gs]
  port :matchline_comb1_entry_ts => [:matchline_comb1, :entry_ts]
  port :state_enable => [:matchline_comb1, :state_enable]
  port :matchline_comb1_entry_thdid => [:matchline_comb1, :entry_thdid]
  port :matchline_comb1_comp_thdid => [:matchline_comb1, :comp_thdid]
  port :thdid_enable => [:matchline_comb1, :thdid_enable]
  port :matchline_comb1_entry_pid => [:matchline_comb1, :entry_pid]
  port :matchline_comb1_comp_pid => [:matchline_comb1, :comp_pid]
  port :pid_enable => [:matchline_comb1, :pid_enable]
  port :matchline_comb1_entry_lpid => [:matchline_comb1, :entry_lpid]
  port :matchline_comb1_comp_lpid => [:matchline_comb1, :comp_lpid]
  port :lpid_enable => [:matchline_comb1, :lpid_enable]
  port :matchline_comb1_entry_ind => [:matchline_comb1, :entry_ind]
  port :comp_ind => [:matchline_comb1, :comp_ind]
  port :ind_enable => [:matchline_comb1, :ind_enable]
  port :matchline_comb1_entry_iprot => [:matchline_comb1, :entry_iprot]
  port :comp_iprot => [:matchline_comb1, :comp_iprot]
  port :iprot_enable => [:matchline_comb1, :iprot_enable]
  port :matchline_comb1_entry_v => [:matchline_comb1, :entry_v]
  port :matchline_comb1_comp_invalidate => [:matchline_comb1, :comp_invalidate]
  port [:matchline_comb1, :match] => :matchline_comb1_match
  port [:matchline_comb1, :dbg_addr_match] => :tlb_way1_addr_match
  port [:matchline_comb1, :dbg_pgsize_match] => :tlb_way1_pgsize_match
  port [:matchline_comb1, :dbg_class_match] => :tlb_way1_class_match
  port [:matchline_comb1, :dbg_extclass_match] => :tlb_way1_extclass_match
  port [:matchline_comb1, :dbg_state_match] => :tlb_way1_state_match
  port [:matchline_comb1, :dbg_thdid_match] => :tlb_way1_thdid_match
  port [:matchline_comb1, :dbg_pid_match] => :tlb_way1_pid_match
  port [:matchline_comb1, :dbg_lpid_match] => :tlb_way1_lpid_match
  port [:matchline_comb1, :dbg_ind_match] => :tlb_way1_ind_match
  port [:matchline_comb1, :dbg_iprot_match] => :tlb_way1_iprot_match

  instance :matchline_comb2, MmqTlbMatchline
  port :vdd => [:matchline_comb2, :vdd]
  port :gnd => [:matchline_comb2, :gnd]
  port :matchline_comb2_addr_in => [:matchline_comb2, :addr_in]
  port :addr_enable_clone => [:matchline_comb2, :addr_enable]
  port :matchline_comb2_comp_pgsize => [:matchline_comb2, :comp_pgsize]
  port :pgsize_enable_clone => [:matchline_comb2, :pgsize_enable]
  port :matchline_comb2_entry_size => [:matchline_comb2, :entry_size]
  port :tlb_way2_cmpmask_q => [:matchline_comb2, :entry_cmpmask]
  port :matchline_comb2_entry_xbit => [:matchline_comb2, :entry_xbit]
  port :tlb_way2_xbitmask_q => [:matchline_comb2, :entry_xbitmask]
  port :matchline_comb2_entry_epn => [:matchline_comb2, :entry_epn]
  port :matchline_comb2_comp_class => [:matchline_comb2, :comp_class]
  port :matchline_comb2_entry_class => [:matchline_comb2, :entry_class]
  port :class_enable_clone => [:matchline_comb2, :class_enable]
  port :comp_extclass_clone => [:matchline_comb2, :comp_extclass]
  port :matchline_comb2_entry_extclass => [:matchline_comb2, :entry_extclass]
  port :extclass_enable_clone => [:matchline_comb2, :extclass_enable]
  port :matchline_comb2_comp_state => [:matchline_comb2, :comp_state]
  port :matchline_comb2_entry_gs => [:matchline_comb2, :entry_gs]
  port :matchline_comb2_entry_ts => [:matchline_comb2, :entry_ts]
  port :state_enable_clone => [:matchline_comb2, :state_enable]
  port :matchline_comb2_entry_thdid => [:matchline_comb2, :entry_thdid]
  port :matchline_comb2_comp_thdid => [:matchline_comb2, :comp_thdid]
  port :thdid_enable_clone => [:matchline_comb2, :thdid_enable]
  port :matchline_comb2_entry_pid => [:matchline_comb2, :entry_pid]
  port :matchline_comb2_comp_pid => [:matchline_comb2, :comp_pid]
  port :pid_enable_clone => [:matchline_comb2, :pid_enable]
  port :matchline_comb2_entry_lpid => [:matchline_comb2, :entry_lpid]
  port :matchline_comb2_comp_lpid => [:matchline_comb2, :comp_lpid]
  port :lpid_enable_clone => [:matchline_comb2, :lpid_enable]
  port :matchline_comb2_entry_ind => [:matchline_comb2, :entry_ind]
  port :comp_ind_clone => [:matchline_comb2, :comp_ind]
  port :ind_enable_clone => [:matchline_comb2, :ind_enable]
  port :matchline_comb2_entry_iprot => [:matchline_comb2, :entry_iprot]
  port :comp_iprot_clone => [:matchline_comb2, :comp_iprot]
  port :iprot_enable_clone => [:matchline_comb2, :iprot_enable]
  port :matchline_comb2_entry_v => [:matchline_comb2, :entry_v]
  port :matchline_comb2_comp_invalidate => [:matchline_comb2, :comp_invalidate]
  port [:matchline_comb2, :match] => :matchline_comb2_match
  port [:matchline_comb2, :dbg_addr_match] => :tlb_way2_addr_match
  port [:matchline_comb2, :dbg_pgsize_match] => :tlb_way2_pgsize_match
  port [:matchline_comb2, :dbg_class_match] => :tlb_way2_class_match
  port [:matchline_comb2, :dbg_extclass_match] => :tlb_way2_extclass_match
  port [:matchline_comb2, :dbg_state_match] => :tlb_way2_state_match
  port [:matchline_comb2, :dbg_thdid_match] => :tlb_way2_thdid_match
  port [:matchline_comb2, :dbg_pid_match] => :tlb_way2_pid_match
  port [:matchline_comb2, :dbg_lpid_match] => :tlb_way2_lpid_match
  port [:matchline_comb2, :dbg_ind_match] => :tlb_way2_ind_match
  port [:matchline_comb2, :dbg_iprot_match] => :tlb_way2_iprot_match

  instance :matchline_comb3, MmqTlbMatchline
  port :vdd => [:matchline_comb3, :vdd]
  port :gnd => [:matchline_comb3, :gnd]
  port :matchline_comb3_addr_in => [:matchline_comb3, :addr_in]
  port :addr_enable_clone => [:matchline_comb3, :addr_enable]
  port :matchline_comb3_comp_pgsize => [:matchline_comb3, :comp_pgsize]
  port :pgsize_enable_clone => [:matchline_comb3, :pgsize_enable]
  port :matchline_comb3_entry_size => [:matchline_comb3, :entry_size]
  port :tlb_way3_cmpmask_q => [:matchline_comb3, :entry_cmpmask]
  port :matchline_comb3_entry_xbit => [:matchline_comb3, :entry_xbit]
  port :tlb_way3_xbitmask_q => [:matchline_comb3, :entry_xbitmask]
  port :matchline_comb3_entry_epn => [:matchline_comb3, :entry_epn]
  port :matchline_comb3_comp_class => [:matchline_comb3, :comp_class]
  port :matchline_comb3_entry_class => [:matchline_comb3, :entry_class]
  port :class_enable_clone => [:matchline_comb3, :class_enable]
  port :comp_extclass_clone => [:matchline_comb3, :comp_extclass]
  port :matchline_comb3_entry_extclass => [:matchline_comb3, :entry_extclass]
  port :extclass_enable_clone => [:matchline_comb3, :extclass_enable]
  port :matchline_comb3_comp_state => [:matchline_comb3, :comp_state]
  port :matchline_comb3_entry_gs => [:matchline_comb3, :entry_gs]
  port :matchline_comb3_entry_ts => [:matchline_comb3, :entry_ts]
  port :state_enable_clone => [:matchline_comb3, :state_enable]
  port :matchline_comb3_entry_thdid => [:matchline_comb3, :entry_thdid]
  port :matchline_comb3_comp_thdid => [:matchline_comb3, :comp_thdid]
  port :thdid_enable_clone => [:matchline_comb3, :thdid_enable]
  port :matchline_comb3_entry_pid => [:matchline_comb3, :entry_pid]
  port :matchline_comb3_comp_pid => [:matchline_comb3, :comp_pid]
  port :pid_enable_clone => [:matchline_comb3, :pid_enable]
  port :matchline_comb3_entry_lpid => [:matchline_comb3, :entry_lpid]
  port :matchline_comb3_comp_lpid => [:matchline_comb3, :comp_lpid]
  port :lpid_enable_clone => [:matchline_comb3, :lpid_enable]
  port :matchline_comb3_entry_ind => [:matchline_comb3, :entry_ind]
  port :comp_ind_clone => [:matchline_comb3, :comp_ind]
  port :ind_enable_clone => [:matchline_comb3, :ind_enable]
  port :matchline_comb3_entry_iprot => [:matchline_comb3, :entry_iprot]
  port :comp_iprot_clone => [:matchline_comb3, :comp_iprot]
  port :iprot_enable_clone => [:matchline_comb3, :iprot_enable]
  port :matchline_comb3_entry_v => [:matchline_comb3, :entry_v]
  port :matchline_comb3_comp_invalidate => [:matchline_comb3, :comp_invalidate]
  port [:matchline_comb3, :match] => :matchline_comb3_match
  port [:matchline_comb3, :dbg_addr_match] => :tlb_way3_addr_match
  port [:matchline_comb3, :dbg_pgsize_match] => :tlb_way3_pgsize_match
  port [:matchline_comb3, :dbg_class_match] => :tlb_way3_class_match
  port [:matchline_comb3, :dbg_extclass_match] => :tlb_way3_extclass_match
  port [:matchline_comb3, :dbg_state_match] => :tlb_way3_state_match
  port [:matchline_comb3, :dbg_thdid_match] => :tlb_way3_thdid_match
  port [:matchline_comb3, :dbg_pid_match] => :tlb_way3_pid_match
  port [:matchline_comb3, :dbg_lpid_match] => :tlb_way3_lpid_match
  port [:matchline_comb3, :dbg_ind_match] => :tlb_way3_ind_match
  port [:matchline_comb3, :dbg_iprot_match] => :tlb_way3_iprot_match

  instance :tlb_direct_err_rpt, TriDirectErrRpt91
  port :vdd => [:tlb_direct_err_rpt, :vd]
  port :gnd => [:tlb_direct_err_rpt, :gd]
  port :tlb_direct_err_rpt_err_in => [:tlb_direct_err_rpt, :err_in]
  port [:tlb_direct_err_rpt, :err_out] => :tlb_direct_err_rpt_err_out

  instance :tlb_way0_latch, TriRlmregP92
  port :vdd => [:tlb_way0_latch, :vd]
  port :gnd => [:tlb_way0_latch, :gd]
  port :clk => [:tlb_way0_latch, :clk]
  port :rst => [:tlb_way0_latch, :rst]
  port :tlb_way0_latch_act => [:tlb_way0_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way0_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way0_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way0_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way0_latch, :sg]
  port :tlb_way0_latch_delay_lclkr => [:tlb_way0_latch, :delay_lclkr]
  port :tlb_way0_latch_mpw1_b => [:tlb_way0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way0_latch, :mpw2_b]
  port :tlb_way0_latch_scin => [:tlb_way0_latch, :scin]
  port :tlb_way0_d => [:tlb_way0_latch, :din]
  port [:tlb_way0_latch, :scout] => :tlb_way0_latch_scout
  port [:tlb_way0_latch, :dout] => :tlb_way0_latch_dout

  instance :tlb_way1_latch, TriRlmregP92
  port :vdd => [:tlb_way1_latch, :vd]
  port :gnd => [:tlb_way1_latch, :gd]
  port :clk => [:tlb_way1_latch, :clk]
  port :rst => [:tlb_way1_latch, :rst]
  port :tlb_way1_latch_act => [:tlb_way1_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way1_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way1_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way1_latch, :sg]
  port :tlb_way1_latch_delay_lclkr => [:tlb_way1_latch, :delay_lclkr]
  port :tlb_way1_latch_mpw1_b => [:tlb_way1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way1_latch, :mpw2_b]
  port :tlb_way1_latch_scin => [:tlb_way1_latch, :scin]
  port :tlb_way1_d => [:tlb_way1_latch, :din]
  port [:tlb_way1_latch, :scout] => :tlb_way1_latch_scout
  port [:tlb_way1_latch, :dout] => :tlb_way1_latch_dout

  instance :tlb_way2_latch, TriRlmregP92
  port :vdd => [:tlb_way2_latch, :vd]
  port :gnd => [:tlb_way2_latch, :gd]
  port :clk => [:tlb_way2_latch, :clk]
  port :rst => [:tlb_way2_latch, :rst]
  port :tlb_way2_latch_act => [:tlb_way2_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way2_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way2_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way2_latch, :sg]
  port :tlb_way2_latch_delay_lclkr => [:tlb_way2_latch, :delay_lclkr]
  port :tlb_way2_latch_mpw1_b => [:tlb_way2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way2_latch, :mpw2_b]
  port :tlb_way2_latch_scin => [:tlb_way2_latch, :scin]
  port :tlb_way2_d => [:tlb_way2_latch, :din]
  port [:tlb_way2_latch, :scout] => :tlb_way2_latch_scout
  port [:tlb_way2_latch, :dout] => :tlb_way2_latch_dout

  instance :tlb_way3_latch, TriRlmregP92
  port :vdd => [:tlb_way3_latch, :vd]
  port :gnd => [:tlb_way3_latch, :gd]
  port :clk => [:tlb_way3_latch, :clk]
  port :rst => [:tlb_way3_latch, :rst]
  port :tlb_way3_latch_act => [:tlb_way3_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way3_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way3_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way3_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way3_latch, :sg]
  port :tlb_way3_latch_delay_lclkr => [:tlb_way3_latch, :delay_lclkr]
  port :tlb_way3_latch_mpw1_b => [:tlb_way3_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way3_latch, :mpw2_b]
  port :tlb_way3_latch_scin => [:tlb_way3_latch, :scin]
  port :tlb_way3_d => [:tlb_way3_latch, :din]
  port [:tlb_way3_latch, :scout] => :tlb_way3_latch_scout
  port [:tlb_way3_latch, :dout] => :tlb_way3_latch_dout

  instance :tlb_tag3_latch, TriRlmregP87
  port :vdd => [:tlb_tag3_latch, :vd]
  port :gnd => [:tlb_tag3_latch, :gd]
  port :clk => [:tlb_tag3_latch, :clk]
  port :rst => [:tlb_tag3_latch, :rst]
  port :tlb_tag3_latch_act => [:tlb_tag3_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag3_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag3_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag3_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag3_latch, :sg]
  port :tlb_tag3_latch_delay_lclkr => [:tlb_tag3_latch, :delay_lclkr]
  port :tlb_tag3_latch_mpw1_b => [:tlb_tag3_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag3_latch, :mpw2_b]
  port :tlb_tag3_latch_scin => [:tlb_tag3_latch, :scin]
  port :tlb_tag3_d => [:tlb_tag3_latch, :din]
  port [:tlb_tag3_latch, :dout] => :tlb_tag3_latch_dout

  instance :tlb_tag3_clone1_latch, TriRlmregP87
  port :vdd => [:tlb_tag3_clone1_latch, :vd]
  port :gnd => [:tlb_tag3_clone1_latch, :gd]
  port :clk => [:tlb_tag3_clone1_latch, :clk]
  port :rst => [:tlb_tag3_clone1_latch, :rst]
  port :tlb_tag3_clone1_latch_act => [:tlb_tag3_clone1_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag3_clone1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag3_clone1_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag3_clone1_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag3_clone1_latch, :sg]
  port :tlb_tag3_clone1_latch_delay_lclkr => [:tlb_tag3_clone1_latch, :delay_lclkr]
  port :tlb_tag3_clone1_latch_mpw1_b => [:tlb_tag3_clone1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag3_clone1_latch, :mpw2_b]
  port :tlb_tag3_clone1_latch_scin => [:tlb_tag3_clone1_latch, :scin]
  port :tlb_tag3_clone1_d => [:tlb_tag3_clone1_latch, :din]
  port [:tlb_tag3_clone1_latch, :scout] => :tlb_tag3_clone1_latch_scout
  port [:tlb_tag3_clone1_latch, :dout] => :tlb_tag3_clone1_latch_dout

  instance :tlb_tag3_clone2_latch, TriRlmregP87
  port :vdd => [:tlb_tag3_clone2_latch, :vd]
  port :gnd => [:tlb_tag3_clone2_latch, :gd]
  port :clk => [:tlb_tag3_clone2_latch, :clk]
  port :rst => [:tlb_tag3_clone2_latch, :rst]
  port :tlb_tag3_clone2_latch_act => [:tlb_tag3_clone2_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag3_clone2_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag3_clone2_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag3_clone2_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag3_clone2_latch, :sg]
  port :tlb_tag3_clone2_latch_delay_lclkr => [:tlb_tag3_clone2_latch, :delay_lclkr]
  port :tlb_tag3_clone2_latch_mpw1_b => [:tlb_tag3_clone2_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag3_clone2_latch, :mpw2_b]
  port :tlb_tag3_clone2_latch_scin => [:tlb_tag3_clone2_latch, :scin]
  port :tlb_tag3_clone2_d => [:tlb_tag3_clone2_latch, :din]
  port [:tlb_tag3_clone2_latch, :scout] => :tlb_tag3_clone2_latch_scout
  port [:tlb_tag3_clone2_latch, :dout] => :tlb_tag3_clone2_latch_dout

  instance :tlb_addr3_latch, TriRlmregP31
  port :vdd => [:tlb_addr3_latch, :vd]
  port :gnd => [:tlb_addr3_latch, :gd]
  port :clk => [:tlb_addr3_latch, :clk]
  port :rst => [:tlb_addr3_latch, :rst]
  port :tlb_addr3_latch_act => [:tlb_addr3_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_addr3_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_addr3_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_addr3_latch, :d_mode]
  port :pc_sg_0 => [:tlb_addr3_latch, :sg]
  port :tlb_addr3_latch_delay_lclkr => [:tlb_addr3_latch, :delay_lclkr]
  port :tlb_addr3_latch_mpw1_b => [:tlb_addr3_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_addr3_latch, :mpw2_b]
  port :tlb_addr3_latch_scin => [:tlb_addr3_latch, :scin]
  port :tlb_addr3_d => [:tlb_addr3_latch, :din]
  port [:tlb_addr3_latch, :dout] => :tlb_addr3_latch_dout

  instance :lru_tag3_dataout_latch, TriRlmregP47
  port :vdd => [:lru_tag3_dataout_latch, :vd]
  port :gnd => [:lru_tag3_dataout_latch, :gd]
  port :clk => [:lru_tag3_dataout_latch, :clk]
  port :rst => [:lru_tag3_dataout_latch, :rst]
  port :lru_tag3_dataout_latch_act => [:lru_tag3_dataout_latch, :act]
  port :pc_func_slp_sl_force => [:lru_tag3_dataout_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_tag3_dataout_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_tag3_dataout_latch, :d_mode]
  port :pc_sg_0 => [:lru_tag3_dataout_latch, :sg]
  port :lru_tag3_dataout_latch_delay_lclkr => [:lru_tag3_dataout_latch, :delay_lclkr]
  port :lru_tag3_dataout_latch_mpw1_b => [:lru_tag3_dataout_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_tag3_dataout_latch, :mpw2_b]
  port :lru_tag3_dataout_latch_scin => [:lru_tag3_dataout_latch, :scin]
  port :lru_tag3_dataout_d => [:lru_tag3_dataout_latch, :din]
  port [:lru_tag3_dataout_latch, :dout] => :lru_tag3_dataout_latch_dout

  instance :tlb_tag3_cmpmask_latch, TriRlmregP19
  port :vdd => [:tlb_tag3_cmpmask_latch, :vd]
  port :gnd => [:tlb_tag3_cmpmask_latch, :gd]
  port :clk => [:tlb_tag3_cmpmask_latch, :clk]
  port :rst => [:tlb_tag3_cmpmask_latch, :rst]
  port :tlb_tag3_cmpmask_latch_act => [:tlb_tag3_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag3_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag3_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag3_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag3_cmpmask_latch, :sg]
  port :tlb_tag3_cmpmask_latch_delay_lclkr => [:tlb_tag3_cmpmask_latch, :delay_lclkr]
  port :tlb_tag3_cmpmask_latch_mpw1_b => [:tlb_tag3_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag3_cmpmask_latch, :mpw2_b]
  port :tlb_tag3_cmpmask_latch_scin => [:tlb_tag3_cmpmask_latch, :scin]
  port :tlb_tag3_cmpmask_d => [:tlb_tag3_cmpmask_latch, :din]
  port [:tlb_tag3_cmpmask_latch, :scout] => :tlb_tag3_cmpmask_latch_scout
  port [:tlb_tag3_cmpmask_latch, :dout] => :tlb_tag3_cmpmask_q

  instance :tlb_tag3_cmpmask_clone_latch, TriRlmregP19
  port :vdd => [:tlb_tag3_cmpmask_clone_latch, :vd]
  port :gnd => [:tlb_tag3_cmpmask_clone_latch, :gd]
  port :clk => [:tlb_tag3_cmpmask_clone_latch, :clk]
  port :rst => [:tlb_tag3_cmpmask_clone_latch, :rst]
  port :tlb_tag3_cmpmask_clone_latch_act => [:tlb_tag3_cmpmask_clone_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag3_cmpmask_clone_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag3_cmpmask_clone_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag3_cmpmask_clone_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag3_cmpmask_clone_latch, :sg]
  port :tlb_tag3_cmpmask_clone_latch_delay_lclkr => [:tlb_tag3_cmpmask_clone_latch, :delay_lclkr]
  port :tlb_tag3_cmpmask_clone_latch_mpw1_b => [:tlb_tag3_cmpmask_clone_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag3_cmpmask_clone_latch, :mpw2_b]
  port :tlb_tag3_cmpmask_clone_latch_scin => [:tlb_tag3_cmpmask_clone_latch, :scin]
  port :tlb_tag3_cmpmask_clone_d => [:tlb_tag3_cmpmask_clone_latch, :din]
  port [:tlb_tag3_cmpmask_clone_latch, :scout] => :tlb_tag3_cmpmask_clone_latch_scout
  port [:tlb_tag3_cmpmask_clone_latch, :dout] => :tlb_tag3_cmpmask_clone_q

  instance :tlb_way0_cmpmask_latch, TriRlmregP19
  port :vdd => [:tlb_way0_cmpmask_latch, :vd]
  port :gnd => [:tlb_way0_cmpmask_latch, :gd]
  port :clk => [:tlb_way0_cmpmask_latch, :clk]
  port :rst => [:tlb_way0_cmpmask_latch, :rst]
  port :tlb_way0_cmpmask_latch_act => [:tlb_way0_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way0_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way0_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way0_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way0_cmpmask_latch, :sg]
  port :tlb_way0_cmpmask_latch_delay_lclkr => [:tlb_way0_cmpmask_latch, :delay_lclkr]
  port :tlb_way0_cmpmask_latch_mpw1_b => [:tlb_way0_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way0_cmpmask_latch, :mpw2_b]
  port :tlb_way0_cmpmask_latch_scin => [:tlb_way0_cmpmask_latch, :scin]
  port :tlb_way0_cmpmask_d => [:tlb_way0_cmpmask_latch, :din]
  port [:tlb_way0_cmpmask_latch, :scout] => :tlb_way0_cmpmask_latch_scout
  port [:tlb_way0_cmpmask_latch, :dout] => :tlb_way0_cmpmask_q

  instance :tlb_way1_cmpmask_latch, TriRlmregP19
  port :vdd => [:tlb_way1_cmpmask_latch, :vd]
  port :gnd => [:tlb_way1_cmpmask_latch, :gd]
  port :clk => [:tlb_way1_cmpmask_latch, :clk]
  port :rst => [:tlb_way1_cmpmask_latch, :rst]
  port :tlb_way1_cmpmask_latch_act => [:tlb_way1_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way1_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way1_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way1_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way1_cmpmask_latch, :sg]
  port :tlb_way1_cmpmask_latch_delay_lclkr => [:tlb_way1_cmpmask_latch, :delay_lclkr]
  port :tlb_way1_cmpmask_latch_mpw1_b => [:tlb_way1_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way1_cmpmask_latch, :mpw2_b]
  port :tlb_way1_cmpmask_latch_scin => [:tlb_way1_cmpmask_latch, :scin]
  port :tlb_way1_cmpmask_d => [:tlb_way1_cmpmask_latch, :din]
  port [:tlb_way1_cmpmask_latch, :scout] => :tlb_way1_cmpmask_latch_scout
  port [:tlb_way1_cmpmask_latch, :dout] => :tlb_way1_cmpmask_q

  instance :tlb_way2_cmpmask_latch, TriRlmregP19
  port :vdd => [:tlb_way2_cmpmask_latch, :vd]
  port :gnd => [:tlb_way2_cmpmask_latch, :gd]
  port :clk => [:tlb_way2_cmpmask_latch, :clk]
  port :rst => [:tlb_way2_cmpmask_latch, :rst]
  port :tlb_way2_cmpmask_latch_act => [:tlb_way2_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way2_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way2_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way2_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way2_cmpmask_latch, :sg]
  port :tlb_way2_cmpmask_latch_delay_lclkr => [:tlb_way2_cmpmask_latch, :delay_lclkr]
  port :tlb_way2_cmpmask_latch_mpw1_b => [:tlb_way2_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way2_cmpmask_latch, :mpw2_b]
  port :tlb_way2_cmpmask_latch_scin => [:tlb_way2_cmpmask_latch, :scin]
  port :tlb_way2_cmpmask_d => [:tlb_way2_cmpmask_latch, :din]
  port [:tlb_way2_cmpmask_latch, :scout] => :tlb_way2_cmpmask_latch_scout
  port [:tlb_way2_cmpmask_latch, :dout] => :tlb_way2_cmpmask_q

  instance :tlb_way3_cmpmask_latch, TriRlmregP19
  port :vdd => [:tlb_way3_cmpmask_latch, :vd]
  port :gnd => [:tlb_way3_cmpmask_latch, :gd]
  port :clk => [:tlb_way3_cmpmask_latch, :clk]
  port :rst => [:tlb_way3_cmpmask_latch, :rst]
  port :tlb_way3_cmpmask_latch_act => [:tlb_way3_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way3_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way3_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way3_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way3_cmpmask_latch, :sg]
  port :tlb_way3_cmpmask_latch_delay_lclkr => [:tlb_way3_cmpmask_latch, :delay_lclkr]
  port :tlb_way3_cmpmask_latch_mpw1_b => [:tlb_way3_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way3_cmpmask_latch, :mpw2_b]
  port :tlb_way3_cmpmask_latch_scin => [:tlb_way3_cmpmask_latch, :scin]
  port :tlb_way3_cmpmask_d => [:tlb_way3_cmpmask_latch, :din]
  port [:tlb_way3_cmpmask_latch, :scout] => :tlb_way3_cmpmask_latch_scout
  port [:tlb_way3_cmpmask_latch, :dout] => :tlb_way3_cmpmask_q

  instance :tlb_way0_xbitmask_latch, TriRlmregP19
  port :vdd => [:tlb_way0_xbitmask_latch, :vd]
  port :gnd => [:tlb_way0_xbitmask_latch, :gd]
  port :clk => [:tlb_way0_xbitmask_latch, :clk]
  port :rst => [:tlb_way0_xbitmask_latch, :rst]
  port :tlb_way0_xbitmask_latch_act => [:tlb_way0_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way0_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way0_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way0_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way0_xbitmask_latch, :sg]
  port :tlb_way0_xbitmask_latch_delay_lclkr => [:tlb_way0_xbitmask_latch, :delay_lclkr]
  port :tlb_way0_xbitmask_latch_mpw1_b => [:tlb_way0_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way0_xbitmask_latch, :mpw2_b]
  port :tlb_way0_xbitmask_latch_scin => [:tlb_way0_xbitmask_latch, :scin]
  port :tlb_way0_xbitmask_d => [:tlb_way0_xbitmask_latch, :din]
  port [:tlb_way0_xbitmask_latch, :scout] => :tlb_way0_xbitmask_latch_scout
  port [:tlb_way0_xbitmask_latch, :dout] => :tlb_way0_xbitmask_q

  instance :tlb_way1_xbitmask_latch, TriRlmregP19
  port :vdd => [:tlb_way1_xbitmask_latch, :vd]
  port :gnd => [:tlb_way1_xbitmask_latch, :gd]
  port :clk => [:tlb_way1_xbitmask_latch, :clk]
  port :rst => [:tlb_way1_xbitmask_latch, :rst]
  port :tlb_way1_xbitmask_latch_act => [:tlb_way1_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way1_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way1_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way1_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way1_xbitmask_latch, :sg]
  port :tlb_way1_xbitmask_latch_delay_lclkr => [:tlb_way1_xbitmask_latch, :delay_lclkr]
  port :tlb_way1_xbitmask_latch_mpw1_b => [:tlb_way1_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way1_xbitmask_latch, :mpw2_b]
  port :tlb_way1_xbitmask_latch_scin => [:tlb_way1_xbitmask_latch, :scin]
  port :tlb_way1_xbitmask_d => [:tlb_way1_xbitmask_latch, :din]
  port [:tlb_way1_xbitmask_latch, :scout] => :tlb_way1_xbitmask_latch_scout
  port [:tlb_way1_xbitmask_latch, :dout] => :tlb_way1_xbitmask_q

  instance :tlb_way2_xbitmask_latch, TriRlmregP19
  port :vdd => [:tlb_way2_xbitmask_latch, :vd]
  port :gnd => [:tlb_way2_xbitmask_latch, :gd]
  port :clk => [:tlb_way2_xbitmask_latch, :clk]
  port :rst => [:tlb_way2_xbitmask_latch, :rst]
  port :tlb_way2_xbitmask_latch_act => [:tlb_way2_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way2_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way2_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way2_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way2_xbitmask_latch, :sg]
  port :tlb_way2_xbitmask_latch_delay_lclkr => [:tlb_way2_xbitmask_latch, :delay_lclkr]
  port :tlb_way2_xbitmask_latch_mpw1_b => [:tlb_way2_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way2_xbitmask_latch, :mpw2_b]
  port :tlb_way2_xbitmask_latch_scin => [:tlb_way2_xbitmask_latch, :scin]
  port :tlb_way2_xbitmask_d => [:tlb_way2_xbitmask_latch, :din]
  port [:tlb_way2_xbitmask_latch, :scout] => :tlb_way2_xbitmask_latch_scout
  port [:tlb_way2_xbitmask_latch, :dout] => :tlb_way2_xbitmask_q

  instance :tlb_way3_xbitmask_latch, TriRlmregP19
  port :vdd => [:tlb_way3_xbitmask_latch, :vd]
  port :gnd => [:tlb_way3_xbitmask_latch, :gd]
  port :clk => [:tlb_way3_xbitmask_latch, :clk]
  port :rst => [:tlb_way3_xbitmask_latch, :rst]
  port :tlb_way3_xbitmask_latch_act => [:tlb_way3_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_way3_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_way3_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_way3_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:tlb_way3_xbitmask_latch, :sg]
  port :tlb_way3_xbitmask_latch_delay_lclkr => [:tlb_way3_xbitmask_latch, :delay_lclkr]
  port :tlb_way3_xbitmask_latch_mpw1_b => [:tlb_way3_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_way3_xbitmask_latch, :mpw2_b]
  port :tlb_way3_xbitmask_latch_scin => [:tlb_way3_xbitmask_latch, :scin]
  port :tlb_way3_xbitmask_d => [:tlb_way3_xbitmask_latch, :din]
  port [:tlb_way3_xbitmask_latch, :scout] => :tlb_way3_xbitmask_latch_scout
  port [:tlb_way3_xbitmask_latch, :dout] => :tlb_way3_xbitmask_q

  instance :tlb_tag4_latch, TriRlmregP87
  port :vdd => [:tlb_tag4_latch, :vd]
  port :gnd => [:tlb_tag4_latch, :gd]
  port :clk => [:tlb_tag4_latch, :clk]
  port :rst => [:tlb_tag4_latch, :rst]
  port :tlb_tag4_latch_act => [:tlb_tag4_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag4_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag4_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag4_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag4_latch, :sg]
  port :tlb_tag4_latch_delay_lclkr => [:tlb_tag4_latch, :delay_lclkr]
  port :tlb_tag4_latch_mpw1_b => [:tlb_tag4_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag4_latch, :mpw2_b]
  port :tlb_tag4_latch_scin => [:tlb_tag4_latch, :scin]
  port :tlb_tag4_d => [:tlb_tag4_latch, :din]
  port [:tlb_tag4_latch, :dout] => :tlb_tag4_latch_dout

  instance :tlb_tag4_wayhit_latch, TriRlmregP19
  port :vdd => [:tlb_tag4_wayhit_latch, :vd]
  port :gnd => [:tlb_tag4_wayhit_latch, :gd]
  port :clk => [:tlb_tag4_wayhit_latch, :clk]
  port :rst => [:tlb_tag4_wayhit_latch, :rst]
  port :tlb_tag4_wayhit_latch_act => [:tlb_tag4_wayhit_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag4_wayhit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag4_wayhit_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag4_wayhit_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag4_wayhit_latch, :sg]
  port :tlb_tag4_wayhit_latch_delay_lclkr => [:tlb_tag4_wayhit_latch, :delay_lclkr]
  port :tlb_tag4_wayhit_latch_mpw1_b => [:tlb_tag4_wayhit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag4_wayhit_latch, :mpw2_b]
  port :tlb_tag4_wayhit_latch_scin => [:tlb_tag4_wayhit_latch, :scin]
  port :tlb_tag4_wayhit_d => [:tlb_tag4_wayhit_latch, :din]
  port [:tlb_tag4_wayhit_latch, :dout] => :tlb_tag4_wayhit_latch_dout

  instance :tlb_addr4_latch, TriRlmregP31
  port :vdd => [:tlb_addr4_latch, :vd]
  port :gnd => [:tlb_addr4_latch, :gd]
  port :clk => [:tlb_addr4_latch, :clk]
  port :rst => [:tlb_addr4_latch, :rst]
  port :tlb_addr4_latch_act => [:tlb_addr4_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_addr4_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_addr4_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_addr4_latch, :d_mode]
  port :pc_sg_0 => [:tlb_addr4_latch, :sg]
  port :tlb_addr4_latch_delay_lclkr => [:tlb_addr4_latch, :delay_lclkr]
  port :tlb_addr4_latch_mpw1_b => [:tlb_addr4_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_addr4_latch, :mpw2_b]
  port :tlb_addr4_latch_scin => [:tlb_addr4_latch, :scin]
  port :tlb_addr4_d => [:tlb_addr4_latch, :din]
  port [:tlb_addr4_latch, :dout] => :tlb_addr4_latch_dout

  instance :tlb_dataina_latch, TriRlmregP92
  port :vdd => [:tlb_dataina_latch, :vd]
  port :gnd => [:tlb_dataina_latch, :gd]
  port :clk => [:tlb_dataina_latch, :clk]
  port :rst => [:tlb_dataina_latch, :rst]
  port :tlb_dataina_latch_act => [:tlb_dataina_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_dataina_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_dataina_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_dataina_latch, :d_mode]
  port :pc_sg_0 => [:tlb_dataina_latch, :sg]
  port :tlb_dataina_latch_delay_lclkr => [:tlb_dataina_latch, :delay_lclkr]
  port :tlb_dataina_latch_mpw1_b => [:tlb_dataina_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_dataina_latch, :mpw2_b]
  port :tlb_dataina_latch_scin => [:tlb_dataina_latch, :scin]
  port :tlb_dataina_d => [:tlb_dataina_latch, :din]
  port [:tlb_dataina_latch, :scout] => :tlb_dataina_latch_scout
  port [:tlb_dataina_latch, :dout] => :tlb_dataina_latch_dout

  instance :tlb_datainb_latch, TriRlmregP92
  port :vdd => [:tlb_datainb_latch, :vd]
  port :gnd => [:tlb_datainb_latch, :gd]
  port :clk => [:tlb_datainb_latch, :clk]
  port :rst => [:tlb_datainb_latch, :rst]
  port :tlb_datainb_latch_act => [:tlb_datainb_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_datainb_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_datainb_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_datainb_latch, :d_mode]
  port :pc_sg_0 => [:tlb_datainb_latch, :sg]
  port :tlb_datainb_latch_delay_lclkr => [:tlb_datainb_latch, :delay_lclkr]
  port :tlb_datainb_latch_mpw1_b => [:tlb_datainb_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_datainb_latch, :mpw2_b]
  port :tlb_datainb_latch_scin => [:tlb_datainb_latch, :scin]
  port :tlb_datainb_d => [:tlb_datainb_latch, :din]
  port [:tlb_datainb_latch, :scout] => :tlb_datainb_latch_scout
  port [:tlb_datainb_latch, :dout] => :tlb_datainb_latch_dout

  instance :lru_tag4_dataout_latch, TriRlmregP47
  port :vdd => [:lru_tag4_dataout_latch, :vd]
  port :gnd => [:lru_tag4_dataout_latch, :gd]
  port :clk => [:lru_tag4_dataout_latch, :clk]
  port :rst => [:lru_tag4_dataout_latch, :rst]
  port :lru_tag4_dataout_latch_act => [:lru_tag4_dataout_latch, :act]
  port :pc_func_slp_sl_force => [:lru_tag4_dataout_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_tag4_dataout_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_tag4_dataout_latch, :d_mode]
  port :pc_sg_0 => [:lru_tag4_dataout_latch, :sg]
  port :lru_tag4_dataout_latch_delay_lclkr => [:lru_tag4_dataout_latch, :delay_lclkr]
  port :lru_tag4_dataout_latch_mpw1_b => [:lru_tag4_dataout_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_tag4_dataout_latch, :mpw2_b]
  port :lru_tag4_dataout_latch_scin => [:lru_tag4_dataout_latch, :scin]
  port :lru_tag4_dataout_d => [:lru_tag4_dataout_latch, :din]
  port [:lru_tag4_dataout_latch, :dout] => :lru_tag4_dataout_latch_dout

  instance :tlb_tag4_way_latch, TriRlmregP92
  port :vdd => [:tlb_tag4_way_latch, :vd]
  port :gnd => [:tlb_tag4_way_latch, :gd]
  port :clk => [:tlb_tag4_way_latch, :clk]
  port :rst => [:tlb_tag4_way_latch, :rst]
  port :tlb_tag4_way_act => [:tlb_tag4_way_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag4_way_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag4_way_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag4_way_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag4_way_latch, :sg]
  port :tlb_tag4_way_latch_delay_lclkr => [:tlb_tag4_way_latch, :delay_lclkr]
  port :tlb_tag4_way_latch_mpw1_b => [:tlb_tag4_way_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag4_way_latch, :mpw2_b]
  port :tlb_tag4_way_latch_scin => [:tlb_tag4_way_latch, :scin]
  port :tlb_tag4_way_d => [:tlb_tag4_way_latch, :din]
  port [:tlb_tag4_way_latch, :scout] => :tlb_tag4_way_latch_scout
  port [:tlb_tag4_way_latch, :dout] => :tlb_tag4_way_latch_dout

  instance :tlb_tag4_way_clone_latch, TriRlmregP92
  port :vdd => [:tlb_tag4_way_clone_latch, :vd]
  port :gnd => [:tlb_tag4_way_clone_latch, :gd]
  port :clk => [:tlb_tag4_way_clone_latch, :clk]
  port :rst => [:tlb_tag4_way_clone_latch, :rst]
  port :tlb_tag4_way_clone_act => [:tlb_tag4_way_clone_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag4_way_clone_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag4_way_clone_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag4_way_clone_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag4_way_clone_latch, :sg]
  port :tlb_tag4_way_clone_latch_delay_lclkr => [:tlb_tag4_way_clone_latch, :delay_lclkr]
  port :tlb_tag4_way_clone_latch_mpw1_b => [:tlb_tag4_way_clone_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag4_way_clone_latch, :mpw2_b]
  port :tlb_tag4_way_clone_latch_scin => [:tlb_tag4_way_clone_latch, :scin]
  port :tlb_tag4_way_clone_d => [:tlb_tag4_way_clone_latch, :din]
  port [:tlb_tag4_way_clone_latch, :scout] => :tlb_tag4_way_clone_latch_scout
  port [:tlb_tag4_way_clone_latch, :dout] => :tlb_tag4_way_clone_latch_dout

  instance :tlb_tag4_way_rw_latch, TriRlmregP92
  port :vdd => [:tlb_tag4_way_rw_latch, :vd]
  port :gnd => [:tlb_tag4_way_rw_latch, :gd]
  port :clk => [:tlb_tag4_way_rw_latch, :clk]
  port :rst => [:tlb_tag4_way_rw_latch, :rst]
  port :tlb_tag4_way_rw_act => [:tlb_tag4_way_rw_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag4_way_rw_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag4_way_rw_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag4_way_rw_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag4_way_rw_latch, :sg]
  port :tlb_tag4_way_rw_latch_delay_lclkr => [:tlb_tag4_way_rw_latch, :delay_lclkr]
  port :tlb_tag4_way_rw_latch_mpw1_b => [:tlb_tag4_way_rw_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag4_way_rw_latch, :mpw2_b]
  port :tlb_tag4_way_rw_latch_scin => [:tlb_tag4_way_rw_latch, :scin]
  port :tlb_tag4_way_rw_d => [:tlb_tag4_way_rw_latch, :din]
  port [:tlb_tag4_way_rw_latch, :scout] => :tlb_tag4_way_rw_latch_scout
  port [:tlb_tag4_way_rw_latch, :dout] => :tlb_tag4_way_rw_latch_dout

  instance :tlb_tag4_way_rw_clone_latch, TriRlmregP92
  port :vdd => [:tlb_tag4_way_rw_clone_latch, :vd]
  port :gnd => [:tlb_tag4_way_rw_clone_latch, :gd]
  port :clk => [:tlb_tag4_way_rw_clone_latch, :clk]
  port :rst => [:tlb_tag4_way_rw_clone_latch, :rst]
  port :tlb_tag4_way_rw_clone_act => [:tlb_tag4_way_rw_clone_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag4_way_rw_clone_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag4_way_rw_clone_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag4_way_rw_clone_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag4_way_rw_clone_latch, :sg]
  port :tlb_tag4_way_rw_clone_latch_delay_lclkr => [:tlb_tag4_way_rw_clone_latch, :delay_lclkr]
  port :tlb_tag4_way_rw_clone_latch_mpw1_b => [:tlb_tag4_way_rw_clone_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag4_way_rw_clone_latch, :mpw2_b]
  port :tlb_tag4_way_rw_clone_latch_scin => [:tlb_tag4_way_rw_clone_latch, :scin]
  port :tlb_tag4_way_rw_clone_d => [:tlb_tag4_way_rw_clone_latch, :din]
  port [:tlb_tag4_way_rw_clone_latch, :scout] => :tlb_tag4_way_rw_clone_latch_scout
  port [:tlb_tag4_way_rw_clone_latch, :dout] => :tlb_tag4_way_rw_clone_latch_dout

  instance :tlbwe_tag4_back_inv_latch, TriRlmregP22
  port :vdd => [:tlbwe_tag4_back_inv_latch, :vd]
  port :gnd => [:tlbwe_tag4_back_inv_latch, :gd]
  port :clk => [:tlbwe_tag4_back_inv_latch, :clk]
  port :rst => [:tlbwe_tag4_back_inv_latch, :rst]
  port :tlbwe_tag4_back_inv_latch_act => [:tlbwe_tag4_back_inv_latch, :act]
  port :pc_func_slp_sl_force => [:tlbwe_tag4_back_inv_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlbwe_tag4_back_inv_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlbwe_tag4_back_inv_latch, :d_mode]
  port :pc_sg_0 => [:tlbwe_tag4_back_inv_latch, :sg]
  port :tlbwe_tag4_back_inv_latch_delay_lclkr => [:tlbwe_tag4_back_inv_latch, :delay_lclkr]
  port :tlbwe_tag4_back_inv_latch_mpw1_b => [:tlbwe_tag4_back_inv_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlbwe_tag4_back_inv_latch, :mpw2_b]
  port :tlbwe_tag4_back_inv_latch_scin => [:tlbwe_tag4_back_inv_latch, :scin]
  port :tlbwe_tag4_back_inv_d => [:tlbwe_tag4_back_inv_latch, :din]
  port [:tlbwe_tag4_back_inv_latch, :dout] => :tlbwe_tag4_back_inv_q

  instance :tlbwe_tag4_back_inv_attr_latch, TriRlmregP13
  port :vdd => [:tlbwe_tag4_back_inv_attr_latch, :vd]
  port :gnd => [:tlbwe_tag4_back_inv_attr_latch, :gd]
  port :clk => [:tlbwe_tag4_back_inv_attr_latch, :clk]
  port :rst => [:tlbwe_tag4_back_inv_attr_latch, :rst]
  port :tlbwe_tag4_back_inv_attr_latch_act => [:tlbwe_tag4_back_inv_attr_latch, :act]
  port :pc_func_slp_sl_force => [:tlbwe_tag4_back_inv_attr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlbwe_tag4_back_inv_attr_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlbwe_tag4_back_inv_attr_latch, :d_mode]
  port :pc_sg_0 => [:tlbwe_tag4_back_inv_attr_latch, :sg]
  port :tlbwe_tag4_back_inv_attr_latch_delay_lclkr => [:tlbwe_tag4_back_inv_attr_latch, :delay_lclkr]
  port :tlbwe_tag4_back_inv_attr_latch_mpw1_b => [:tlbwe_tag4_back_inv_attr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlbwe_tag4_back_inv_attr_latch, :mpw2_b]
  port :tlbwe_tag4_back_inv_attr_latch_scin => [:tlbwe_tag4_back_inv_attr_latch, :scin]
  port :tlbwe_tag4_back_inv_attr_d => [:tlbwe_tag4_back_inv_attr_latch, :din]
  port [:tlbwe_tag4_back_inv_attr_latch, :dout] => :tlbwe_tag4_back_inv_attr_q

  instance :tlb_erat_val_latch, TriRlmregP15
  port :vdd => [:tlb_erat_val_latch, :vd]
  port :gnd => [:tlb_erat_val_latch, :gd]
  port :clk => [:tlb_erat_val_latch, :clk]
  port :rst => [:tlb_erat_val_latch, :rst]
  port :tlb_erat_val_latch_act => [:tlb_erat_val_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_erat_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_erat_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_erat_val_latch, :d_mode]
  port :pc_sg_0 => [:tlb_erat_val_latch, :sg]
  port :tlb_erat_val_latch_delay_lclkr => [:tlb_erat_val_latch, :delay_lclkr]
  port :tlb_erat_val_latch_mpw1_b => [:tlb_erat_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_erat_val_latch, :mpw2_b]
  port :tlb_erat_val_latch_scin => [:tlb_erat_val_latch, :scin]
  port :tlb_erat_val_d => [:tlb_erat_val_latch, :din]
  port [:tlb_erat_val_latch, :dout] => :tlb_erat_val_latch_dout

  instance :tlb_erat_rel_latch, TriRlmregP93
  port :vdd => [:tlb_erat_rel_latch, :vd]
  port :gnd => [:tlb_erat_rel_latch, :gd]
  port :clk => [:tlb_erat_rel_latch, :clk]
  port :rst => [:tlb_erat_rel_latch, :rst]
  port :tlb_erat_rel_latch_act => [:tlb_erat_rel_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_erat_rel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_erat_rel_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_erat_rel_latch, :d_mode]
  port :pc_sg_0 => [:tlb_erat_rel_latch, :sg]
  port :tlb_erat_rel_latch_delay_lclkr => [:tlb_erat_rel_latch, :delay_lclkr]
  port :tlb_erat_rel_latch_mpw1_b => [:tlb_erat_rel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_erat_rel_latch, :mpw2_b]
  port :tlb_erat_rel_latch_scin => [:tlb_erat_rel_latch, :scin]
  port :tlb_erat_rel_d => [:tlb_erat_rel_latch, :din]
  port [:tlb_erat_rel_latch, :scout] => :tlb_erat_rel_latch_scout
  port [:tlb_erat_rel_latch, :dout] => :tlb_erat_rel_latch_dout

  instance :tlb_erat_rel_clone_latch, TriRlmregP93
  port :vdd => [:tlb_erat_rel_clone_latch, :vd]
  port :gnd => [:tlb_erat_rel_clone_latch, :gd]
  port :clk => [:tlb_erat_rel_clone_latch, :clk]
  port :rst => [:tlb_erat_rel_clone_latch, :rst]
  port :tlb_erat_rel_clone_latch_act => [:tlb_erat_rel_clone_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_erat_rel_clone_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_erat_rel_clone_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_erat_rel_clone_latch, :d_mode]
  port :pc_sg_0 => [:tlb_erat_rel_clone_latch, :sg]
  port :tlb_erat_rel_clone_latch_delay_lclkr => [:tlb_erat_rel_clone_latch, :delay_lclkr]
  port :tlb_erat_rel_clone_latch_mpw1_b => [:tlb_erat_rel_clone_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_erat_rel_clone_latch, :mpw2_b]
  port :tlb_erat_rel_clone_latch_scin => [:tlb_erat_rel_clone_latch, :scin]
  port :tlb_erat_rel_clone_d => [:tlb_erat_rel_clone_latch, :din]
  port [:tlb_erat_rel_clone_latch, :scout] => :tlb_erat_rel_clone_latch_scout
  port [:tlb_erat_rel_clone_latch, :dout] => :tlb_erat_rel_clone_latch_dout

  instance :tlb_erat_dup_latch, TriRlmregP94
  port :vdd => [:tlb_erat_dup_latch, :vd]
  port :gnd => [:tlb_erat_dup_latch, :gd]
  port :clk => [:tlb_erat_dup_latch, :clk]
  port :rst => [:tlb_erat_dup_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_erat_dup_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_erat_dup_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_erat_dup_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_erat_dup_latch, :d_mode]
  port :pc_sg_0 => [:tlb_erat_dup_latch, :sg]
  port :tlb_erat_dup_latch_delay_lclkr => [:tlb_erat_dup_latch, :delay_lclkr]
  port :tlb_erat_dup_latch_mpw1_b => [:tlb_erat_dup_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_erat_dup_latch, :mpw2_b]
  port :tlb_erat_dup_latch_scin => [:tlb_erat_dup_latch, :scin]
  port :tlb_erat_dup_d => [:tlb_erat_dup_latch, :din]
  port [:tlb_erat_dup_latch, :dout] => :tlb_erat_dup_q

  instance :lru_write_latch, TriRlmregP47
  port :vdd => [:lru_write_latch, :vd]
  port :gnd => [:lru_write_latch, :gd]
  port :clk => [:lru_write_latch, :clk]
  port :rst => [:lru_write_latch, :rst]
  port :lru_write_latch_act => [:lru_write_latch, :act]
  port :pc_func_slp_sl_force => [:lru_write_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_write_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_write_latch, :d_mode]
  port :pc_sg_0 => [:lru_write_latch, :sg]
  port :lru_write_latch_delay_lclkr => [:lru_write_latch, :delay_lclkr]
  port :lru_write_latch_mpw1_b => [:lru_write_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_write_latch, :mpw2_b]
  port :lru_write_latch_scin => [:lru_write_latch, :scin]
  port :lru_write_d => [:lru_write_latch, :din]
  port [:lru_write_latch, :dout] => :lru_write_latch_dout

  instance :lru_wr_addr_latch, TriRlmregP31
  port :vdd => [:lru_wr_addr_latch, :vd]
  port :gnd => [:lru_wr_addr_latch, :gd]
  port :clk => [:lru_wr_addr_latch, :clk]
  port :rst => [:lru_wr_addr_latch, :rst]
  port :lru_wr_addr_latch_act => [:lru_wr_addr_latch, :act]
  port :pc_func_slp_sl_force => [:lru_wr_addr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_wr_addr_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_wr_addr_latch, :d_mode]
  port :pc_sg_0 => [:lru_wr_addr_latch, :sg]
  port :lru_wr_addr_latch_delay_lclkr => [:lru_wr_addr_latch, :delay_lclkr]
  port :lru_wr_addr_latch_mpw1_b => [:lru_wr_addr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_wr_addr_latch, :mpw2_b]
  port :lru_wr_addr_latch_scin => [:lru_wr_addr_latch, :scin]
  port :lru_wr_addr_d => [:lru_wr_addr_latch, :din]
  port [:lru_wr_addr_latch, :dout] => :lru_wr_addr_latch_dout

  instance :lru_datain_latch, TriRlmregP47
  port :vdd => [:lru_datain_latch, :vd]
  port :gnd => [:lru_datain_latch, :gd]
  port :clk => [:lru_datain_latch, :clk]
  port :rst => [:lru_datain_latch, :rst]
  port :lru_datain_latch_act => [:lru_datain_latch, :act]
  port :pc_func_slp_sl_force => [:lru_datain_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_datain_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_datain_latch, :d_mode]
  port :pc_sg_0 => [:lru_datain_latch, :sg]
  port :lru_datain_latch_delay_lclkr => [:lru_datain_latch, :delay_lclkr]
  port :lru_datain_latch_mpw1_b => [:lru_datain_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_datain_latch, :mpw2_b]
  port :lru_datain_latch_scin => [:lru_datain_latch, :scin]
  port :lru_datain_d => [:lru_datain_latch, :din]
  port [:lru_datain_latch, :dout] => :lru_datain_latch_dout

  instance :eratmiss_done_latch, TriRlmregP13
  port :vdd => [:eratmiss_done_latch, :vd]
  port :gnd => [:eratmiss_done_latch, :gd]
  port :clk => [:eratmiss_done_latch, :clk]
  port :rst => [:eratmiss_done_latch, :rst]
  port :eratmiss_done_latch_act => [:eratmiss_done_latch, :act]
  port :pc_func_slp_sl_force => [:eratmiss_done_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratmiss_done_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratmiss_done_latch, :d_mode]
  port :pc_sg_0 => [:eratmiss_done_latch, :sg]
  port :eratmiss_done_latch_delay_lclkr => [:eratmiss_done_latch, :delay_lclkr]
  port :eratmiss_done_latch_mpw1_b => [:eratmiss_done_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratmiss_done_latch, :mpw2_b]
  port :eratmiss_done_latch_scin => [:eratmiss_done_latch, :scin]
  port :eratmiss_done_d => [:eratmiss_done_latch, :din]
  port [:eratmiss_done_latch, :dout] => :eratmiss_done_q

  instance :tlb_miss_latch, TriRlmregP13
  port :vdd => [:tlb_miss_latch, :vd]
  port :gnd => [:tlb_miss_latch, :gd]
  port :clk => [:tlb_miss_latch, :clk]
  port :rst => [:tlb_miss_latch, :rst]
  port :tlb_miss_latch_act => [:tlb_miss_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_miss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_miss_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_miss_latch, :d_mode]
  port :pc_sg_0 => [:tlb_miss_latch, :sg]
  port :tlb_miss_latch_delay_lclkr => [:tlb_miss_latch, :delay_lclkr]
  port :tlb_miss_latch_mpw1_b => [:tlb_miss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_miss_latch, :mpw2_b]
  port :tlb_miss_latch_scin => [:tlb_miss_latch, :scin]
  port :tlb_miss_d => [:tlb_miss_latch, :din]
  port [:tlb_miss_latch, :dout] => :tlb_miss_q

  instance :tlb_inelig_latch, TriRlmregP13
  port :vdd => [:tlb_inelig_latch, :vd]
  port :gnd => [:tlb_inelig_latch, :gd]
  port :clk => [:tlb_inelig_latch, :clk]
  port :rst => [:tlb_inelig_latch, :rst]
  port :tlb_inelig_latch_act => [:tlb_inelig_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_inelig_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_inelig_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_inelig_latch, :d_mode]
  port :pc_sg_0 => [:tlb_inelig_latch, :sg]
  port :tlb_inelig_latch_delay_lclkr => [:tlb_inelig_latch, :delay_lclkr]
  port :tlb_inelig_latch_mpw1_b => [:tlb_inelig_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_inelig_latch, :mpw2_b]
  port :tlb_inelig_latch_scin => [:tlb_inelig_latch, :scin]
  port :tlb_inelig_d => [:tlb_inelig_latch, :din]
  port [:tlb_inelig_latch, :dout] => :tlb_inelig_q

  instance :lrat_miss_latch, TriRlmregP13
  port :vdd => [:lrat_miss_latch, :vd]
  port :gnd => [:lrat_miss_latch, :gd]
  port :clk => [:lrat_miss_latch, :clk]
  port :rst => [:lrat_miss_latch, :rst]
  port :lrat_miss_latch_act => [:lrat_miss_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_miss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_miss_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_miss_latch, :d_mode]
  port :pc_sg_0 => [:lrat_miss_latch, :sg]
  port :lrat_miss_latch_delay_lclkr => [:lrat_miss_latch, :delay_lclkr]
  port :lrat_miss_latch_mpw1_b => [:lrat_miss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_miss_latch, :mpw2_b]
  port :lrat_miss_latch_scin => [:lrat_miss_latch, :scin]
  port :lrat_miss_d => [:lrat_miss_latch, :din]
  port [:lrat_miss_latch, :dout] => :lrat_miss_q

  instance :pt_fault_latch, TriRlmregP13
  port :vdd => [:pt_fault_latch, :vd]
  port :gnd => [:pt_fault_latch, :gd]
  port :clk => [:pt_fault_latch, :clk]
  port :rst => [:pt_fault_latch, :rst]
  port :pt_fault_latch_act => [:pt_fault_latch, :act]
  port :pc_func_slp_sl_force => [:pt_fault_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pt_fault_latch, :thold_b]
  port :lcb_d_mode_dc => [:pt_fault_latch, :d_mode]
  port :pc_sg_0 => [:pt_fault_latch, :sg]
  port :pt_fault_latch_delay_lclkr => [:pt_fault_latch, :delay_lclkr]
  port :pt_fault_latch_mpw1_b => [:pt_fault_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pt_fault_latch, :mpw2_b]
  port :pt_fault_latch_scin => [:pt_fault_latch, :scin]
  port :pt_fault_d => [:pt_fault_latch, :din]
  port [:pt_fault_latch, :dout] => :pt_fault_q

  instance :hv_priv_latch, TriRlmregP13
  port :vdd => [:hv_priv_latch, :vd]
  port :gnd => [:hv_priv_latch, :gd]
  port :clk => [:hv_priv_latch, :clk]
  port :rst => [:hv_priv_latch, :rst]
  port :hv_priv_latch_act => [:hv_priv_latch, :act]
  port :pc_func_slp_sl_force => [:hv_priv_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:hv_priv_latch, :thold_b]
  port :lcb_d_mode_dc => [:hv_priv_latch, :d_mode]
  port :pc_sg_0 => [:hv_priv_latch, :sg]
  port :hv_priv_latch_delay_lclkr => [:hv_priv_latch, :delay_lclkr]
  port :hv_priv_latch_mpw1_b => [:hv_priv_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:hv_priv_latch, :mpw2_b]
  port :hv_priv_latch_scin => [:hv_priv_latch, :scin]
  port :hv_priv_d => [:hv_priv_latch, :din]
  port [:hv_priv_latch, :dout] => :hv_priv_q

  instance :tlb_tag5_except_latch, TriRlmregP13
  port :vdd => [:tlb_tag5_except_latch, :vd]
  port :gnd => [:tlb_tag5_except_latch, :gd]
  port :clk => [:tlb_tag5_except_latch, :clk]
  port :rst => [:tlb_tag5_except_latch, :rst]
  port :tlb_tag5_except_latch_act => [:tlb_tag5_except_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag5_except_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag5_except_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag5_except_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag5_except_latch, :sg]
  port :tlb_tag5_except_latch_delay_lclkr => [:tlb_tag5_except_latch, :delay_lclkr]
  port :tlb_tag5_except_latch_mpw1_b => [:tlb_tag5_except_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag5_except_latch, :mpw2_b]
  port :tlb_tag5_except_latch_scin => [:tlb_tag5_except_latch, :scin]
  port :tlb_tag5_except_d => [:tlb_tag5_except_latch, :din]
  port [:tlb_tag5_except_latch, :dout] => :tlb_tag5_except_q

  instance :mm_xu_ord_par_mhit_err_latch, TriRlmregP22
  port :vdd => [:mm_xu_ord_par_mhit_err_latch, :vd]
  port :gnd => [:mm_xu_ord_par_mhit_err_latch, :gd]
  port :clk => [:mm_xu_ord_par_mhit_err_latch, :clk]
  port :rst => [:mm_xu_ord_par_mhit_err_latch, :rst]
  port :mm_xu_ord_par_mhit_err_latch_act => [:mm_xu_ord_par_mhit_err_latch, :act]
  port :pc_func_slp_sl_force => [:mm_xu_ord_par_mhit_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_xu_ord_par_mhit_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_xu_ord_par_mhit_err_latch, :d_mode]
  port :pc_sg_0 => [:mm_xu_ord_par_mhit_err_latch, :sg]
  port :mm_xu_ord_par_mhit_err_latch_delay_lclkr => [:mm_xu_ord_par_mhit_err_latch, :delay_lclkr]
  port :mm_xu_ord_par_mhit_err_latch_mpw1_b => [:mm_xu_ord_par_mhit_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_xu_ord_par_mhit_err_latch, :mpw2_b]
  port :mm_xu_ord_par_mhit_err_latch_scin => [:mm_xu_ord_par_mhit_err_latch, :scin]
  port :mm_xu_ord_par_mhit_err_d => [:mm_xu_ord_par_mhit_err_latch, :din]
  port [:mm_xu_ord_par_mhit_err_latch, :dout] => :mm_xu_ord_par_mhit_err_q

  instance :lru_update_clear_enab_latch, TriRlmlatchP
  port :vdd => [:lru_update_clear_enab_latch, :vd]
  port :gnd => [:lru_update_clear_enab_latch, :gd]
  port :clk => [:lru_update_clear_enab_latch, :clk]
  port :rst => [:lru_update_clear_enab_latch, :rst]
  port :lru_update_clear_enab_latch_act => [:lru_update_clear_enab_latch, :act]
  port :pc_func_slp_sl_force => [:lru_update_clear_enab_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_update_clear_enab_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_update_clear_enab_latch, :d_mode]
  port :pc_sg_0 => [:lru_update_clear_enab_latch, :sg]
  port :lru_update_clear_enab_latch_delay_lclkr => [:lru_update_clear_enab_latch, :delay_lclkr]
  port :lru_update_clear_enab_latch_mpw1_b => [:lru_update_clear_enab_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_update_clear_enab_latch, :mpw2_b]
  port :lru_update_clear_enab_latch_scin => [:lru_update_clear_enab_latch, :scin]
  port :lru_update_clear_enab => [:lru_update_clear_enab_latch, :din]
  port [:lru_update_clear_enab_latch, :dout] => :lru_update_clear_enab_q

  instance :tlb_tag5_parerr_zeroize_latch, TriRlmlatchP
  port :vdd => [:tlb_tag5_parerr_zeroize_latch, :vd]
  port :gnd => [:tlb_tag5_parerr_zeroize_latch, :gd]
  port :clk => [:tlb_tag5_parerr_zeroize_latch, :clk]
  port :rst => [:tlb_tag5_parerr_zeroize_latch, :rst]
  port :tlb_tag5_parerr_zeroize_latch_act => [:tlb_tag5_parerr_zeroize_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag5_parerr_zeroize_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag5_parerr_zeroize_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag5_parerr_zeroize_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag5_parerr_zeroize_latch, :sg]
  port :tlb_tag5_parerr_zeroize_latch_delay_lclkr => [:tlb_tag5_parerr_zeroize_latch, :delay_lclkr]
  port :tlb_tag5_parerr_zeroize_latch_mpw1_b => [:tlb_tag5_parerr_zeroize_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag5_parerr_zeroize_latch, :mpw2_b]
  port :tlb_tag5_parerr_zeroize_latch_scin => [:tlb_tag5_parerr_zeroize_latch, :scin]
  port :tlb_tag4_parerr_zeroize => [:tlb_tag5_parerr_zeroize_latch, :din]
  port [:tlb_tag5_parerr_zeroize_latch, :dout] => :tlb_tag5_parerr_zeroize_q

  instance :tlb_tag5_itag_latch, TriRlmregP31
  port :vdd => [:tlb_tag5_itag_latch, :vd]
  port :gnd => [:tlb_tag5_itag_latch, :gd]
  port :clk => [:tlb_tag5_itag_latch, :clk]
  port :rst => [:tlb_tag5_itag_latch, :rst]
  port :tlb_tag5_itag_latch_act => [:tlb_tag5_itag_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag5_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag5_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag5_itag_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag5_itag_latch, :sg]
  port :tlb_tag5_itag_latch_delay_lclkr => [:tlb_tag5_itag_latch, :delay_lclkr]
  port :tlb_tag5_itag_latch_mpw1_b => [:tlb_tag5_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag5_itag_latch, :mpw2_b]
  port :tlb_tag5_itag_latch_scin => [:tlb_tag5_itag_latch, :scin]
  port :tlb_tag5_itag_d => [:tlb_tag5_itag_latch, :din]
  port [:tlb_tag5_itag_latch, :dout] => :tlb_tag5_itag_q

  instance :tlb_tag5_emq_latch, TriRlmregP14
  port :vdd => [:tlb_tag5_emq_latch, :vd]
  port :gnd => [:tlb_tag5_emq_latch, :gd]
  port :clk => [:tlb_tag5_emq_latch, :clk]
  port :rst => [:tlb_tag5_emq_latch, :rst]
  port :tlb_tag5_emq_latch_act => [:tlb_tag5_emq_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag5_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag5_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag5_emq_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag5_emq_latch, :sg]
  port :tlb_tag5_emq_latch_delay_lclkr => [:tlb_tag5_emq_latch, :delay_lclkr]
  port :tlb_tag5_emq_latch_mpw1_b => [:tlb_tag5_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag5_emq_latch, :mpw2_b]
  port :tlb_tag5_emq_latch_scin => [:tlb_tag5_emq_latch, :scin]
  port :tlb_tag5_emq_d => [:tlb_tag5_emq_latch, :din]
  port [:tlb_tag5_emq_latch, :dout] => :tlb_tag5_emq_q

  instance :tlb_tag5_perf_latch, TriRlmregP13
  port :vdd => [:tlb_tag5_perf_latch, :vd]
  port :gnd => [:tlb_tag5_perf_latch, :gd]
  port :clk => [:tlb_tag5_perf_latch, :clk]
  port :rst => [:tlb_tag5_perf_latch, :rst]
  port :tlb_tag5_perf_latch_act => [:tlb_tag5_perf_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_tag5_perf_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_tag5_perf_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_tag5_perf_latch, :d_mode]
  port :pc_sg_0 => [:tlb_tag5_perf_latch, :sg]
  port :tlb_tag5_perf_latch_delay_lclkr => [:tlb_tag5_perf_latch, :delay_lclkr]
  port :tlb_tag5_perf_latch_mpw1_b => [:tlb_tag5_perf_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_tag5_perf_latch, :mpw2_b]
  port :tlb_tag5_perf_latch_scin => [:tlb_tag5_perf_latch, :scin]
  port :tlb_tag5_perf_d => [:tlb_tag5_perf_latch, :din]
  port [:tlb_tag5_perf_latch, :dout] => :tlb_tag5_perf_q

  instance :tlb_dsi_latch, TriRlmregP13
  port :vdd => [:tlb_dsi_latch, :vd]
  port :gnd => [:tlb_dsi_latch, :gd]
  port :clk => [:tlb_dsi_latch, :clk]
  port :rst => [:tlb_dsi_latch, :rst]
  port :tlb_dsi_latch_act => [:tlb_dsi_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_dsi_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_dsi_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_dsi_latch, :d_mode]
  port :pc_sg_0 => [:tlb_dsi_latch, :sg]
  port :tlb_dsi_latch_delay_lclkr => [:tlb_dsi_latch, :delay_lclkr]
  port :tlb_dsi_latch_mpw1_b => [:tlb_dsi_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_dsi_latch, :mpw2_b]
  port :tlb_dsi_latch_scin => [:tlb_dsi_latch, :scin]
  port :tlb_dsi_d => [:tlb_dsi_latch, :din]
  port [:tlb_dsi_latch, :dout] => :tlb_dsi_q

  instance :tlb_isi_latch, TriRlmregP13
  port :vdd => [:tlb_isi_latch, :vd]
  port :gnd => [:tlb_isi_latch, :gd]
  port :clk => [:tlb_isi_latch, :clk]
  port :rst => [:tlb_isi_latch, :rst]
  port :tlb_isi_latch_act => [:tlb_isi_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_isi_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_isi_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_isi_latch, :d_mode]
  port :pc_sg_0 => [:tlb_isi_latch, :sg]
  port :tlb_isi_latch_delay_lclkr => [:tlb_isi_latch, :delay_lclkr]
  port :tlb_isi_latch_mpw1_b => [:tlb_isi_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_isi_latch, :mpw2_b]
  port :tlb_isi_latch_scin => [:tlb_isi_latch, :scin]
  port :tlb_isi_d => [:tlb_isi_latch, :din]
  port [:tlb_isi_latch, :dout] => :tlb_isi_q

  instance :esr_pt_latch, TriRlmregP13
  port :vdd => [:esr_pt_latch, :vd]
  port :gnd => [:esr_pt_latch, :gd]
  port :clk => [:esr_pt_latch, :clk]
  port :rst => [:esr_pt_latch, :rst]
  port :esr_pt_latch_act => [:esr_pt_latch, :act]
  port :pc_func_slp_sl_force => [:esr_pt_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:esr_pt_latch, :thold_b]
  port :lcb_d_mode_dc => [:esr_pt_latch, :d_mode]
  port :pc_sg_0 => [:esr_pt_latch, :sg]
  port :esr_pt_latch_delay_lclkr => [:esr_pt_latch, :delay_lclkr]
  port :esr_pt_latch_mpw1_b => [:esr_pt_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:esr_pt_latch, :mpw2_b]
  port :esr_pt_latch_scin => [:esr_pt_latch, :scin]
  port :esr_pt_d => [:esr_pt_latch, :din]
  port [:esr_pt_latch, :dout] => :esr_pt_q

  instance :esr_data_latch, TriRlmregP13
  port :vdd => [:esr_data_latch, :vd]
  port :gnd => [:esr_data_latch, :gd]
  port :clk => [:esr_data_latch, :clk]
  port :rst => [:esr_data_latch, :rst]
  port :esr_data_latch_act => [:esr_data_latch, :act]
  port :pc_func_slp_sl_force => [:esr_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:esr_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:esr_data_latch, :d_mode]
  port :pc_sg_0 => [:esr_data_latch, :sg]
  port :esr_data_latch_delay_lclkr => [:esr_data_latch, :delay_lclkr]
  port :esr_data_latch_mpw1_b => [:esr_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:esr_data_latch, :mpw2_b]
  port :esr_data_latch_scin => [:esr_data_latch, :scin]
  port :esr_data_d => [:esr_data_latch, :din]
  port [:esr_data_latch, :dout] => :esr_data_q

  instance :esr_st_latch, TriRlmregP13
  port :vdd => [:esr_st_latch, :vd]
  port :gnd => [:esr_st_latch, :gd]
  port :clk => [:esr_st_latch, :clk]
  port :rst => [:esr_st_latch, :rst]
  port :esr_st_latch_act => [:esr_st_latch, :act]
  port :pc_func_slp_sl_force => [:esr_st_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:esr_st_latch, :thold_b]
  port :lcb_d_mode_dc => [:esr_st_latch, :d_mode]
  port :pc_sg_0 => [:esr_st_latch, :sg]
  port :esr_st_latch_delay_lclkr => [:esr_st_latch, :delay_lclkr]
  port :esr_st_latch_mpw1_b => [:esr_st_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:esr_st_latch, :mpw2_b]
  port :esr_st_latch_scin => [:esr_st_latch, :scin]
  port :esr_st_d => [:esr_st_latch, :din]
  port [:esr_st_latch, :dout] => :esr_st_q

  instance :esr_epid_latch, TriRlmregP13
  port :vdd => [:esr_epid_latch, :vd]
  port :gnd => [:esr_epid_latch, :gd]
  port :clk => [:esr_epid_latch, :clk]
  port :rst => [:esr_epid_latch, :rst]
  port :esr_epid_latch_act => [:esr_epid_latch, :act]
  port :pc_func_slp_sl_force => [:esr_epid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:esr_epid_latch, :thold_b]
  port :lcb_d_mode_dc => [:esr_epid_latch, :d_mode]
  port :pc_sg_0 => [:esr_epid_latch, :sg]
  port :esr_epid_latch_delay_lclkr => [:esr_epid_latch, :delay_lclkr]
  port :esr_epid_latch_mpw1_b => [:esr_epid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:esr_epid_latch, :mpw2_b]
  port :esr_epid_latch_scin => [:esr_epid_latch, :scin]
  port :esr_epid_d => [:esr_epid_latch, :din]
  port [:esr_epid_latch, :dout] => :esr_epid_q

  instance :cr0_eq_latch, TriRlmregP13
  port :vdd => [:cr0_eq_latch, :vd]
  port :gnd => [:cr0_eq_latch, :gd]
  port :clk => [:cr0_eq_latch, :clk]
  port :rst => [:cr0_eq_latch, :rst]
  port :cr0_eq_latch_act => [:cr0_eq_latch, :act]
  port :pc_func_slp_sl_force => [:cr0_eq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cr0_eq_latch, :thold_b]
  port :lcb_d_mode_dc => [:cr0_eq_latch, :d_mode]
  port :pc_sg_0 => [:cr0_eq_latch, :sg]
  port :cr0_eq_latch_delay_lclkr => [:cr0_eq_latch, :delay_lclkr]
  port :cr0_eq_latch_mpw1_b => [:cr0_eq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cr0_eq_latch, :mpw2_b]
  port :cr0_eq_latch_scin => [:cr0_eq_latch, :scin]
  port :cr0_eq_d => [:cr0_eq_latch, :din]
  port [:cr0_eq_latch, :dout] => :cr0_eq_q

  instance :cr0_eq_valid_latch, TriRlmregP13
  port :vdd => [:cr0_eq_valid_latch, :vd]
  port :gnd => [:cr0_eq_valid_latch, :gd]
  port :clk => [:cr0_eq_valid_latch, :clk]
  port :rst => [:cr0_eq_valid_latch, :rst]
  port :cr0_eq_valid_latch_act => [:cr0_eq_valid_latch, :act]
  port :pc_func_slp_sl_force => [:cr0_eq_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cr0_eq_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:cr0_eq_valid_latch, :d_mode]
  port :pc_sg_0 => [:cr0_eq_valid_latch, :sg]
  port :cr0_eq_valid_latch_delay_lclkr => [:cr0_eq_valid_latch, :delay_lclkr]
  port :cr0_eq_valid_latch_mpw1_b => [:cr0_eq_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cr0_eq_valid_latch, :mpw2_b]
  port :cr0_eq_valid_latch_scin => [:cr0_eq_valid_latch, :scin]
  port :cr0_eq_valid_d => [:cr0_eq_valid_latch, :din]
  port [:cr0_eq_valid_latch, :dout] => :cr0_eq_valid_q

  instance :tlb_multihit_err_latch, TriRlmregP13
  port :vdd => [:tlb_multihit_err_latch, :vd]
  port :gnd => [:tlb_multihit_err_latch, :gd]
  port :clk => [:tlb_multihit_err_latch, :clk]
  port :rst => [:tlb_multihit_err_latch, :rst]
  port :tlb_multihit_err_latch_act => [:tlb_multihit_err_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_multihit_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_multihit_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_multihit_err_latch, :d_mode]
  port :pc_sg_0 => [:tlb_multihit_err_latch, :sg]
  port :tlb_multihit_err_latch_delay_lclkr => [:tlb_multihit_err_latch, :delay_lclkr]
  port :tlb_multihit_err_latch_mpw1_b => [:tlb_multihit_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_multihit_err_latch, :mpw2_b]
  port :tlb_multihit_err_latch_scin => [:tlb_multihit_err_latch, :scin]
  port :tlb_multihit_err_d => [:tlb_multihit_err_latch, :din]
  port [:tlb_multihit_err_latch, :dout] => :tlb_multihit_err_q

  instance :tag4_parerr_latch, TriRlmregP19
  port :vdd => [:tag4_parerr_latch, :vd]
  port :gnd => [:tag4_parerr_latch, :gd]
  port :clk => [:tag4_parerr_latch, :clk]
  port :rst => [:tag4_parerr_latch, :rst]
  port :tag4_parerr_latch_act => [:tag4_parerr_latch, :act]
  port :pc_func_slp_sl_force => [:tag4_parerr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tag4_parerr_latch, :thold_b]
  port :lcb_d_mode_dc => [:tag4_parerr_latch, :d_mode]
  port :pc_sg_0 => [:tag4_parerr_latch, :sg]
  port :tag4_parerr_latch_delay_lclkr => [:tag4_parerr_latch, :delay_lclkr]
  port :tag4_parerr_latch_mpw1_b => [:tag4_parerr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tag4_parerr_latch, :mpw2_b]
  port :tag4_parerr_latch_scin => [:tag4_parerr_latch, :scin]
  port :tag4_parerr_d => [:tag4_parerr_latch, :din]
  port [:tag4_parerr_latch, :dout] => :tag4_parerr_q

  instance :tlb_par_err_latch, TriRlmregP13
  port :vdd => [:tlb_par_err_latch, :vd]
  port :gnd => [:tlb_par_err_latch, :gd]
  port :clk => [:tlb_par_err_latch, :clk]
  port :rst => [:tlb_par_err_latch, :rst]
  port :tlb_par_err_latch_act => [:tlb_par_err_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_par_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_par_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_par_err_latch, :d_mode]
  port :pc_sg_0 => [:tlb_par_err_latch, :sg]
  port :tlb_par_err_latch_delay_lclkr => [:tlb_par_err_latch, :delay_lclkr]
  port :tlb_par_err_latch_mpw1_b => [:tlb_par_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_par_err_latch, :mpw2_b]
  port :tlb_par_err_latch_scin => [:tlb_par_err_latch, :scin]
  port :ECO107332_tlb_par_err_d => [:tlb_par_err_latch, :din]
  port [:tlb_par_err_latch, :dout] => :tlb_par_err_q

  instance :lru_par_err_latch, TriRlmregP13
  port :vdd => [:lru_par_err_latch, :vd]
  port :gnd => [:lru_par_err_latch, :gd]
  port :clk => [:lru_par_err_latch, :clk]
  port :rst => [:lru_par_err_latch, :rst]
  port :lru_par_err_latch_act => [:lru_par_err_latch, :act]
  port :pc_func_slp_sl_force => [:lru_par_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_par_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_par_err_latch, :d_mode]
  port :pc_sg_0 => [:lru_par_err_latch, :sg]
  port :lru_par_err_latch_delay_lclkr => [:lru_par_err_latch, :delay_lclkr]
  port :lru_par_err_latch_mpw1_b => [:lru_par_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_par_err_latch, :mpw2_b]
  port :lru_par_err_latch_scin => [:lru_par_err_latch, :scin]
  port :ECO107332_lru_par_err_d => [:lru_par_err_latch, :din]
  port [:lru_par_err_latch, :dout] => :lru_par_err_q

  instance :mmucr1_latch, TriRlmregP17
  port :vdd => [:mmucr1_latch, :vd]
  port :gnd => [:mmucr1_latch, :gd]
  port :clk => [:mmucr1_latch, :clk]
  port :rst => [:mmucr1_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:mmucr1_latch, :act]
  port :pc_func_slp_sl_force => [:mmucr1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mmucr1_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr1_latch, :d_mode]
  port :pc_sg_0 => [:mmucr1_latch, :sg]
  port :mmucr1_latch_delay_lclkr => [:mmucr1_latch, :delay_lclkr]
  port :mmucr1_latch_mpw1_b => [:mmucr1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr1_latch, :mpw2_b]
  port :mmucr1_latch_scin => [:mmucr1_latch, :scin]
  port :mmucr1 => [:mmucr1_latch, :din]
  port [:mmucr1_latch, :scout] => :mmucr1_latch_scout
  port [:mmucr1_latch, :dout] => :mmucr1_q

  instance :mmucr1_clone_latch, TriRlmregP17
  port :vdd => [:mmucr1_clone_latch, :vd]
  port :gnd => [:mmucr1_clone_latch, :gd]
  port :clk => [:mmucr1_clone_latch, :clk]
  port :rst => [:mmucr1_clone_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:mmucr1_clone_latch, :act]
  port :pc_func_slp_sl_force => [:mmucr1_clone_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mmucr1_clone_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr1_clone_latch, :d_mode]
  port :pc_sg_0 => [:mmucr1_clone_latch, :sg]
  port :mmucr1_clone_latch_delay_lclkr => [:mmucr1_clone_latch, :delay_lclkr]
  port :mmucr1_clone_latch_mpw1_b => [:mmucr1_clone_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr1_clone_latch, :mpw2_b]
  port :mmucr1_clone_latch_scin => [:mmucr1_clone_latch, :scin]
  port :mmucr1 => [:mmucr1_clone_latch, :din]
  port [:mmucr1_clone_latch, :scout] => :mmucr1_clone_latch_scout
  port [:mmucr1_clone_latch, :dout] => :mmucr1_clone_q

  instance :spare_a_latch, TriRlmregP47
  port :vdd => [:spare_a_latch, :vd]
  port :gnd => [:spare_a_latch, :gd]
  port :clk => [:spare_a_latch, :clk]
  port :rst => [:spare_a_latch, :rst]
  port :spare_a_latch_act => [:spare_a_latch, :act]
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

  instance :spare_b_latch, TriRlmregP47
  port :vdd => [:spare_b_latch, :vd]
  port :gnd => [:spare_b_latch, :gd]
  port :clk => [:spare_b_latch, :clk]
  port :rst => [:spare_b_latch, :rst]
  port :spare_b_latch_act => [:spare_b_latch, :act]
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

  instance :cswitch_latch, TriRlmregP16
  port :vdd => [:cswitch_latch, :vd]
  port :gnd => [:cswitch_latch, :gd]
  port :clk => [:cswitch_latch, :clk]
  port :rst => [:cswitch_latch, :rst]
  port :tiup => [:cswitch_latch, :act]
  port :pc_func_slp_sl_force => [:cswitch_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cswitch_latch, :thold_b]
  port :lcb_d_mode_dc => [:cswitch_latch, :d_mode]
  port :pc_sg_0 => [:cswitch_latch, :sg]
  port :cswitch_latch_delay_lclkr => [:cswitch_latch, :delay_lclkr]
  port :cswitch_latch_mpw1_b => [:cswitch_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cswitch_latch, :mpw2_b]
  port :cswitch_latch_scin => [:cswitch_latch, :scin]
  port :cswitch_q => [:cswitch_latch, :din]
  port [:cswitch_latch, :dout] => :cswitch_q

  instance :spare_c_latch, TriRlmregP47
  port :vdd => [:spare_c_latch, :vd]
  port :gnd => [:spare_c_latch, :gd]
  port :clk => [:spare_c_latch, :clk]
  port :rst => [:spare_c_latch, :rst]
  port :spare_c_latch_act => [:spare_c_latch, :act]
  port :pc_func_slp_sl_force => [:spare_c_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spare_c_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_c_latch, :d_mode]
  port :pc_sg_0 => [:spare_c_latch, :sg]
  port :spare_c_latch_delay_lclkr => [:spare_c_latch, :delay_lclkr]
  port :spare_c_latch_mpw1_b => [:spare_c_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_c_latch, :mpw2_b]
  port :spare_c_latch_scin => [:spare_c_latch, :scin]
  port :spare_c_q => [:spare_c_latch, :din]
  port [:spare_c_latch, :dout] => :spare_c_q

  instance :spare_nsl_latch, TriRegk61
  port :vdd => [:spare_nsl_latch, :vd]
  port :gnd => [:spare_nsl_latch, :gd]
  port :clk => [:spare_nsl_latch, :clk]
  port :rst => [:spare_nsl_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:spare_nsl_latch, :act]
  port :spare_nsl_latch_force_t => [:spare_nsl_latch, :force_t]
  port :spare_nsl_latch_thold_b => [:spare_nsl_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_nsl_latch, :d_mode]
  port :pc_sg_0 => [:spare_nsl_latch, :sg]
  port :spare_nsl_latch_delay_lclkr => [:spare_nsl_latch, :delay_lclkr]
  port :spare_nsl_latch_mpw1_b => [:spare_nsl_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_nsl_latch, :mpw2_b]
  port :spare_nsl_latch_scin => [:spare_nsl_latch, :scin]
  port :spare_nsl_q => [:spare_nsl_latch, :din]
  port [:spare_nsl_latch, :scout] => :spare_nsl_latch_scout
  port [:spare_nsl_latch, :dout] => :spare_nsl_q

  instance :spare_nsl_clone_latch, TriRegk61
  port :vdd => [:spare_nsl_clone_latch, :vd]
  port :gnd => [:spare_nsl_clone_latch, :gd]
  port :clk => [:spare_nsl_clone_latch, :clk]
  port :rst => [:spare_nsl_clone_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:spare_nsl_clone_latch, :act]
  port :spare_nsl_clone_latch_force_t => [:spare_nsl_clone_latch, :force_t]
  port :spare_nsl_clone_latch_thold_b => [:spare_nsl_clone_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_nsl_clone_latch, :d_mode]
  port :pc_sg_0 => [:spare_nsl_clone_latch, :sg]
  port :spare_nsl_clone_latch_delay_lclkr => [:spare_nsl_clone_latch, :delay_lclkr]
  port :spare_nsl_clone_latch_mpw1_b => [:spare_nsl_clone_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_nsl_clone_latch, :mpw2_b]
  port :spare_nsl_clone_latch_scin => [:spare_nsl_clone_latch, :scin]
  port :spare_nsl_clone_q => [:spare_nsl_clone_latch, :din]
  port [:spare_nsl_clone_latch, :scout] => :spare_nsl_clone_latch_scout
  port [:spare_nsl_clone_latch, :dout] => :spare_nsl_clone_q

  instance :epcr_dmiuh_latch, TriRegk60
  port :vdd => [:epcr_dmiuh_latch, :vd]
  port :gnd => [:epcr_dmiuh_latch, :gd]
  port :clk => [:epcr_dmiuh_latch, :clk]
  port :rst => [:epcr_dmiuh_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:epcr_dmiuh_latch, :act]
  port :epcr_dmiuh_latch_force_t => [:epcr_dmiuh_latch, :force_t]
  port :epcr_dmiuh_latch_thold_b => [:epcr_dmiuh_latch, :thold_b]
  port :lcb_d_mode_dc => [:epcr_dmiuh_latch, :d_mode]
  port :pc_sg_0 => [:epcr_dmiuh_latch, :sg]
  port :epcr_dmiuh_latch_delay_lclkr => [:epcr_dmiuh_latch, :delay_lclkr]
  port :epcr_dmiuh_latch_mpw1_b => [:epcr_dmiuh_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:epcr_dmiuh_latch, :mpw2_b]
  port :tri_regk_unused_scan_epcr_dmiuh => [:epcr_dmiuh_latch, :scin]
  port :xu_mm_spr_epcr_dmiuh => [:epcr_dmiuh_latch, :din]
  port [:epcr_dmiuh_latch, :scout] => :tri_regk_unused_scan_epcr_dmiuh
  port [:epcr_dmiuh_latch, :dout] => :epcr_dmiuh_q

  instance :msr_gs_latch, TriRegk60
  port :vdd => [:msr_gs_latch, :vd]
  port :gnd => [:msr_gs_latch, :gd]
  port :clk => [:msr_gs_latch, :clk]
  port :rst => [:msr_gs_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:msr_gs_latch, :act]
  port :msr_gs_latch_force_t => [:msr_gs_latch, :force_t]
  port :msr_gs_latch_thold_b => [:msr_gs_latch, :thold_b]
  port :lcb_d_mode_dc => [:msr_gs_latch, :d_mode]
  port :pc_sg_0 => [:msr_gs_latch, :sg]
  port :msr_gs_latch_delay_lclkr => [:msr_gs_latch, :delay_lclkr]
  port :msr_gs_latch_mpw1_b => [:msr_gs_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:msr_gs_latch, :mpw2_b]
  port :tri_regk_unused_scan_msr_gs => [:msr_gs_latch, :scin]
  port :xu_mm_msr_gs => [:msr_gs_latch, :din]
  port [:msr_gs_latch, :scout] => :tri_regk_unused_scan_msr_gs
  port [:msr_gs_latch, :dout] => :msr_gs_q

  instance :msr_pr_latch, TriRegk60
  port :vdd => [:msr_pr_latch, :vd]
  port :gnd => [:msr_pr_latch, :gd]
  port :clk => [:msr_pr_latch, :clk]
  port :rst => [:msr_pr_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:msr_pr_latch, :act]
  port :msr_pr_latch_force_t => [:msr_pr_latch, :force_t]
  port :msr_pr_latch_thold_b => [:msr_pr_latch, :thold_b]
  port :lcb_d_mode_dc => [:msr_pr_latch, :d_mode]
  port :pc_sg_0 => [:msr_pr_latch, :sg]
  port :msr_pr_latch_delay_lclkr => [:msr_pr_latch, :delay_lclkr]
  port :msr_pr_latch_mpw1_b => [:msr_pr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:msr_pr_latch, :mpw2_b]
  port :tri_regk_unused_scan_msr_pr => [:msr_pr_latch, :scin]
  port :xu_mm_msr_pr => [:msr_pr_latch, :din]
  port [:msr_pr_latch, :scout] => :tri_regk_unused_scan_msr_pr
  port [:msr_pr_latch, :dout] => :msr_pr_q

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
  port [:perv_nsl_lcbor, :force_t] => :perv_nsl_lcbor_force_t
  port [:perv_nsl_lcbor, :thold_b] => :perv_nsl_lcbor_thold_b

  instance :perv_nsl_lcbor_clone, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_nsl_lcbor_clone, :clkoff_b]
  port :pc_func_slp_nsl_thold_0 => [:perv_nsl_lcbor_clone, :thold]
  port :pc_fce_0 => [:perv_nsl_lcbor_clone, :sg]
  port :tidn => [:perv_nsl_lcbor_clone, :act_dis]
  port [:perv_nsl_lcbor_clone, :force_t] => :perv_nsl_lcbor_clone_force_t
  port [:perv_nsl_lcbor_clone, :thold_b] => :perv_nsl_lcbor_clone_thold_b

  behavior do
    sov_2 <= lit(0, width: 460)
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    tlb_addr3_d <= tlb_addr2
    tlb_way0_d <= tlb_dataout[671..504]
    tlb_way1_d <= tlb_dataout[503..336]
    tlb_way2_d <= tlb_dataout[335..168]
    tlb_way3_d <= tlb_dataout[167..0]
    tlb_way0_parerr <= (reduce_or((tlb_way0_lo_calc_par ^ tlb_way0_q[93..84])) | reduce_or((tlb_way0_hi_calc_par ^ tlb_way0_q[9..0])))
    tlb_way1_parerr <= (reduce_or((tlb_way1_lo_calc_par ^ tlb_way1_q[93..84])) | reduce_or((tlb_way1_hi_calc_par ^ tlb_way1_q[9..0])))
    tlb_way2_parerr <= (reduce_or((tlb_way2_lo_calc_par ^ tlb_way2_q[93..84])) | reduce_or((tlb_way2_hi_calc_par ^ tlb_way2_q[9..0])))
    tlb_way3_parerr <= (reduce_or((tlb_way3_lo_calc_par ^ tlb_way3_q[93..84])) | reduce_or((tlb_way3_hi_calc_par ^ tlb_way3_q[9..0])))
    _tlb_tag4_parerr_write_1 = (((tlb_tag4_q[39] == lit(1, width: 1)) | (tlb_tag4_q[38] == lit(1, width: 1))) & (tlb_tag4_q[32] == lit(0, width: 1)))
    _tlb_tag4_parerr_write_2 = (((xu_mm_xucr4_mmu_mchk_q == lit(0, width: 1)) & (xu_mm_ccr2_notlb_b == lit(1, width: 1))) & _tlb_tag4_parerr_write_1)
    _tlb_tag4_parerr_write_3 = ((_tlb_tag4_parerr_write_2 & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1))) & (tlb_tag4_q[4] == lit(1, width: 1)))
    tlb_tag4_parerr_write <= mux(_tlb_tag4_parerr_write_3, tag4_parerr_q[4..1], lit(0, width: 4))
    tlb_tag4_parerr_zeroize <= mux(_tlb_tag4_parerr_write_3, reduce_or(tag4_parerr_q[4..1]), lit(0, width: 1))
    tlb_tag5_parerr_zeroize <= tlb_tag5_parerr_zeroize_q
    lru_tag3_dataout_d <= lru_dataout
    tlb_addr4_d <= tlb_addr3_q
    tlb_tag4_way_d <= ((tlb_way0_q & matchline_comb0_match.replicate(168)) | (tlb_way1_q & matchline_comb1_match.replicate(168)))
    tlb_tag4_way_clone_d <= ((tlb_way2_q & matchline_comb2_match.replicate(168)) | (tlb_way3_q & matchline_comb3_match.replicate(168)))
    tlb_tag4_way_or <= (tlb_tag4_way_q | tlb_tag4_way_clone_q)
    _tlb_tag4_way_rw_d_4 = ((((~tlb_tag3_clone1_q[20]) & (~tlb_tag3_clone1_q[19])) & reduce_or(tlb_tag3_clone1_q[47..44])) & (tlb_tag3_clone1_q[34] | (tlb_tag3_clone1_q[33] & (~tlb_tag3_clone1_q[18]))))
    _tlb_tag4_way_rw_d_5 = ((((~tlb_tag3_clone1_q[20]) & tlb_tag3_clone1_q[19]) & reduce_or(tlb_tag3_clone1_q[47..44])) & (tlb_tag3_clone1_q[34] | (tlb_tag3_clone1_q[33] & (~tlb_tag3_clone1_q[18]))))
    _tlb_tag4_way_rw_d_6 = ((tlb_way0_q & _tlb_tag4_way_rw_d_4.replicate(168)) | (tlb_way1_q & _tlb_tag4_way_rw_d_5.replicate(168)))
    _tlb_tag4_way_rw_d_7 = (((~lru_tag3_dataout_q[11]) & (~lru_tag3_dataout_q[10])) & reduce_or(tlb_tag3_clone1_q[47..44]))
    _tlb_tag4_way_rw_d_8 = (_tlb_tag4_way_rw_d_7 & (tlb_tag3_clone1_q[32] | (tlb_tag3_clone1_q[33] & tlb_tag3_clone1_q[18])))
    _tlb_tag4_way_rw_d_9 = ((((~lru_tag3_dataout_q[11]) & lru_tag3_dataout_q[10]) & reduce_or(tlb_tag3_clone1_q[47..44])) & (tlb_tag3_clone1_q[32] | (tlb_tag3_clone1_q[33] & tlb_tag3_clone1_q[18])))
    tlb_tag4_way_rw_d <= ((_tlb_tag4_way_rw_d_6 | (tlb_way0_q & _tlb_tag4_way_rw_d_8.replicate(168))) | (tlb_way1_q & _tlb_tag4_way_rw_d_9.replicate(168)))
    _tlb_tag4_way_rw_clone_d_10 = (((tlb_tag3_clone2_q[20] & (~tlb_tag3_clone2_q[19])) & reduce_or(tlb_tag3_clone2_q[47..44])) & (tlb_tag3_clone2_q[34] | (tlb_tag3_clone2_q[33] & (~tlb_tag3_clone2_q[18]))))
    _tlb_tag4_way_rw_clone_d_11 = (((tlb_tag3_clone2_q[20] & tlb_tag3_clone2_q[19]) & reduce_or(tlb_tag3_clone2_q[47..44])) & (tlb_tag3_clone2_q[34] | (tlb_tag3_clone2_q[33] & (~tlb_tag3_clone2_q[18]))))
    _tlb_tag4_way_rw_clone_d_12 = ((tlb_way2_q & _tlb_tag4_way_rw_clone_d_10.replicate(168)) | (tlb_way3_q & _tlb_tag4_way_rw_clone_d_11.replicate(168)))
    _tlb_tag4_way_rw_clone_d_13 = (((lru_tag3_dataout_q[11] & (~lru_tag3_dataout_q[9])) & reduce_or(tlb_tag3_clone2_q[47..44])) & (tlb_tag3_clone2_q[32] | (tlb_tag3_clone2_q[33] & tlb_tag3_clone2_q[18])))
    _tlb_tag4_way_rw_clone_d_14 = (((lru_tag3_dataout_q[11] & lru_tag3_dataout_q[9]) & reduce_or(tlb_tag3_clone2_q[47..44])) & (tlb_tag3_clone2_q[32] | (tlb_tag3_clone2_q[33] & tlb_tag3_clone2_q[18])))
    tlb_tag4_way_rw_clone_d <= ((_tlb_tag4_way_rw_clone_d_12 | (tlb_way2_q & _tlb_tag4_way_rw_clone_d_13.replicate(168))) | (tlb_way3_q & _tlb_tag4_way_rw_clone_d_14.replicate(168)))
    tlb_tag4_way_rw_or <= (tlb_tag4_way_rw_q | tlb_tag4_way_rw_clone_q)
    _tlb_tag4_way_act_15 = (((tlb_tag3_clone1_q[39] | tlb_tag3_clone1_q[38]) | tlb_tag3_clone1_q[37]) | tlb_tag3_clone1_q[36])
    tlb_tag4_way_act <= (((reduce_or(tlb_tag3_clone1_q[47..44]) & (~tlb_tag4_wayhit_q[0])) & (~tlb_tag3_clone1_q[32])) & _tlb_tag4_way_act_15)
    _tlb_tag4_way_clone_act_16 = (((tlb_tag3_clone2_q[39] | tlb_tag3_clone2_q[38]) | tlb_tag3_clone2_q[37]) | tlb_tag3_clone2_q[36])
    tlb_tag4_way_clone_act <= (((reduce_or(tlb_tag3_clone2_q[47..44]) & (~tlb_tag4_wayhit_q[0])) & (~tlb_tag3_clone2_q[32])) & _tlb_tag4_way_clone_act_16)
    tlb_tag4_way_rw_act <= (reduce_or(tlb_tag3_clone1_q[47..44]) & ((tlb_tag3_clone1_q[34] | tlb_tag3_clone1_q[33]) | tlb_tag3_clone1_q[32]))
    tlb_tag4_way_rw_clone_act <= (reduce_or(tlb_tag3_clone2_q[47..44]) & ((tlb_tag3_clone2_q[34] | tlb_tag3_clone2_q[33]) | tlb_tag3_clone2_q[32]))
    lru_tag4_dataout_d <= lru_tag3_dataout_q
    class_enable <= ((tlb_tag3_clone1_q[35] == lit(1, width: 1)) & (tlb_tag3_clone1_q[54] == lit(1, width: 1)))
    pgsize_enable <= (tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[54..52] == lit(3, width: 3)))
    extclass_enable <= lit(0, width: 2)
    thdid_enable <= (reduce_or(tlb_tag3_clone1_q[39..36]) & (~tlb_tag3_clone1_q[32]))
    _pid_enable_17 = mux(((tlb_tag3_clone1_q[35] == lit(1, width: 1)) & (tlb_tag3_clone1_q[54..52] == lit(1, width: 3))), lit(1, width: 1), ((tlb_tag3_clone1_q[35] == lit(1, width: 1)) & (tlb_tag3_clone1_q[54..52] == lit(3, width: 3))))
    pid_enable <= mux(((tlb_tag3_clone1_q[39..36] != lit(0, width: 4)) & (tlb_tag3_clone1_q[32] == lit(0, width: 1))), lit(1, width: 1), _pid_enable_17)
    lpid_enable <= mux(((tlb_tag3_clone1_q[39..36] != lit(0, width: 4)) & (tlb_tag3_clone1_q[32] == lit(0, width: 1))), lit(1, width: 1), mux((tlb_tag3_clone1_q[35] == lit(1, width: 1)), (~tlb_tag3_clone1_q[18]), lit(0, width: 1)))
    _ind_enable_18 = ((reduce_or(tlb_tag3_clone1_q[39..36]) & (~tlb_tag3_clone1_q[32])) | (tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[54..52] == lit(3, width: 3))))
    _ind_enable_19 = ((tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[54..52] == lit(1, width: 3))) & tlb_tag3_clone1_q[23])
    ind_enable <= (_ind_enable_18 | _ind_enable_19)
    iprot_enable <= tlb_tag3_clone1_q[35]
    comp_extclass <= lit(0, width: 2)
    comp_iprot <= lit(0, width: 1)
    comp_ind <= (tlb_tag3_clone1_q[23] & (~(tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[54..52] == lit(1, width: 3)))))
    class_enable_clone <= ((tlb_tag3_clone2_q[35] == lit(1, width: 1)) & (tlb_tag3_clone2_q[54] == lit(1, width: 1)))
    pgsize_enable_clone <= (tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[54..52] == lit(3, width: 3)))
    extclass_enable_clone <= lit(0, width: 2)
    thdid_enable_clone <= (reduce_or(tlb_tag3_clone2_q[39..36]) & (~tlb_tag3_clone2_q[32]))
    _pid_enable_clone_20 = mux(((tlb_tag3_clone2_q[35] == lit(1, width: 1)) & (tlb_tag3_clone2_q[54..52] == lit(1, width: 3))), lit(1, width: 1), ((tlb_tag3_clone2_q[35] == lit(1, width: 1)) & (tlb_tag3_clone2_q[54..52] == lit(3, width: 3))))
    pid_enable_clone <= mux(((tlb_tag3_clone2_q[39..36] != lit(0, width: 4)) & (tlb_tag3_clone2_q[32] == lit(0, width: 1))), lit(1, width: 1), _pid_enable_clone_20)
    lpid_enable_clone <= mux(((tlb_tag3_clone2_q[39..36] != lit(0, width: 4)) & (tlb_tag3_clone2_q[32] == lit(0, width: 1))), lit(1, width: 1), mux((tlb_tag3_clone2_q[35] == lit(1, width: 1)), (~tlb_tag3_clone2_q[18]), lit(0, width: 1)))
    _ind_enable_clone_21 = ((reduce_or(tlb_tag3_clone2_q[39..36]) & (~tlb_tag3_clone2_q[32])) | (tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[54..52] == lit(3, width: 3))))
    _ind_enable_clone_22 = ((tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[54..52] == lit(1, width: 3))) & tlb_tag3_clone2_q[23])
    ind_enable_clone <= (_ind_enable_clone_21 | _ind_enable_clone_22)
    iprot_enable_clone <= tlb_tag3_clone2_q[35]
    comp_extclass_clone <= lit(0, width: 2)
    comp_iprot_clone <= lit(0, width: 1)
    comp_ind_clone <= (tlb_tag3_clone2_q[23] & (~(tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[54..52] == lit(1, width: 3)))))
    tlb_tag4_type_sig <= tlb_tag4_q[39..32]
    tlb_tag4_esel_sig <= tlb_tag4_q[21..19]
    tlb_tag4_hes_sig <= tlb_tag4_q[18]
    tlb_tag4_wq_sig <= tlb_tag4_q[17..16]
    tlb_tag4_is_sig <= tlb_tag4_q[55..52]
    tlb_tag4_hv_op <= reduce_or((((~msr_gs_q) & (~msr_pr_q)) & tlb_tag4_q[47..46]))
    _multihit_23 = (((tlb_tag4_wayhit_q[4..1] == lit(0, width: 4)) | (tlb_tag4_wayhit_q[4..1] == lit(8, width: 4))) | (tlb_tag4_wayhit_q[4..1] == lit(4, width: 4)))
    _multihit_24 = ((_multihit_23 | (tlb_tag4_wayhit_q[4..1] == lit(2, width: 4))) | (tlb_tag4_wayhit_q[4..1] == lit(1, width: 4)))
    multihit <= ((~_multihit_24) & reduce_or(tlb_tag4_q[47..44]))
    _tlb_tag4_hes1_mas1_v_25 = (((tlb_tag4_q[47] & tlb_tag4_q[18]) & (~lru_tag4_dataout_q[11])) & (~lru_tag4_dataout_q[10])).replicate(4)
    _tlb_tag4_hes1_mas1_v_26 = (((tlb_tag4_q[47] & tlb_tag4_q[18]) & (~lru_tag4_dataout_q[11])) & lru_tag4_dataout_q[10]).replicate(4)
    _tlb_tag4_hes1_mas1_v_27 = (cat(lru_tag4_dataout_q[15], tlb_tag4_q[55], lru_tag4_dataout_q[13..12]) & _tlb_tag4_hes1_mas1_v_26)
    _tlb_tag4_hes1_mas1_v_28 = ((cat(tlb_tag4_q[55], lru_tag4_dataout_q[14..12]) & _tlb_tag4_hes1_mas1_v_25) | _tlb_tag4_hes1_mas1_v_27)
    _tlb_tag4_hes1_mas1_v_29 = (((tlb_tag4_q[47] & tlb_tag4_q[18]) & lru_tag4_dataout_q[11]) & (~lru_tag4_dataout_q[9])).replicate(4)
    _tlb_tag4_hes1_mas1_v_30 = (cat(lru_tag4_dataout_q[15..14], tlb_tag4_q[55], lru_tag4_dataout_q[12]) & _tlb_tag4_hes1_mas1_v_29)
    _tlb_tag4_hes1_mas1_v_31 = (((tlb_tag4_q[47] & tlb_tag4_q[18]) & lru_tag4_dataout_q[11]) & lru_tag4_dataout_q[9]).replicate(4)
    _tlb_tag4_hes1_mas1_v_32 = ((_tlb_tag4_hes1_mas1_v_28 | _tlb_tag4_hes1_mas1_v_30) | (cat(lru_tag4_dataout_q[15..13], tlb_tag4_q[55]) & _tlb_tag4_hes1_mas1_v_31))
    _tlb_tag4_hes1_mas1_v_33 = (((tlb_tag4_q[46] & tlb_tag4_q[18]) & (~lru_tag4_dataout_q[11])) & (~lru_tag4_dataout_q[10])).replicate(4)
    _tlb_tag4_hes1_mas1_v_34 = (_tlb_tag4_hes1_mas1_v_32 | (cat(tlb_tag4_q[55], lru_tag4_dataout_q[14..12]) & _tlb_tag4_hes1_mas1_v_33))
    _tlb_tag4_hes1_mas1_v_35 = (((tlb_tag4_q[46] & tlb_tag4_q[18]) & (~lru_tag4_dataout_q[11])) & lru_tag4_dataout_q[10]).replicate(4)
    _tlb_tag4_hes1_mas1_v_36 = (cat(lru_tag4_dataout_q[15], tlb_tag4_q[55], lru_tag4_dataout_q[13..12]) & _tlb_tag4_hes1_mas1_v_35)
    _tlb_tag4_hes1_mas1_v_37 = (((tlb_tag4_q[46] & tlb_tag4_q[18]) & lru_tag4_dataout_q[11]) & (~lru_tag4_dataout_q[9])).replicate(4)
    _tlb_tag4_hes1_mas1_v_38 = (cat(lru_tag4_dataout_q[15..14], tlb_tag4_q[55], lru_tag4_dataout_q[12]) & _tlb_tag4_hes1_mas1_v_37)
    _tlb_tag4_hes1_mas1_v_39 = (((tlb_tag4_q[46] & tlb_tag4_q[18]) & lru_tag4_dataout_q[11]) & lru_tag4_dataout_q[9]).replicate(4)
    _tlb_tag4_hes1_mas1_v_40 = (((_tlb_tag4_hes1_mas1_v_34 | _tlb_tag4_hes1_mas1_v_36) | _tlb_tag4_hes1_mas1_v_38) | (cat(lru_tag4_dataout_q[15..13], tlb_tag4_q[55]) & _tlb_tag4_hes1_mas1_v_39))
    _tlb_tag4_hes1_mas1_v_41 = (((tlb_tag4_q[45] & tlb_tag4_q[18]) & (~lru_tag4_dataout_q[11])) & (~lru_tag4_dataout_q[10])).replicate(4)
    _tlb_tag4_hes1_mas1_v_42 = (_tlb_tag4_hes1_mas1_v_40 | (cat(tlb_tag4_q[55], lru_tag4_dataout_q[14..12]) & _tlb_tag4_hes1_mas1_v_41))
    _tlb_tag4_hes1_mas1_v_43 = (((tlb_tag4_q[45] & tlb_tag4_q[18]) & (~lru_tag4_dataout_q[11])) & lru_tag4_dataout_q[10]).replicate(4)
    _tlb_tag4_hes1_mas1_v_44 = (cat(lru_tag4_dataout_q[15], tlb_tag4_q[55], lru_tag4_dataout_q[13..12]) & _tlb_tag4_hes1_mas1_v_43)
    _tlb_tag4_hes1_mas1_v_45 = (((tlb_tag4_q[45] & tlb_tag4_q[18]) & lru_tag4_dataout_q[11]) & (~lru_tag4_dataout_q[9])).replicate(4)
    _tlb_tag4_hes1_mas1_v_46 = (cat(lru_tag4_dataout_q[15..14], tlb_tag4_q[55], lru_tag4_dataout_q[12]) & _tlb_tag4_hes1_mas1_v_45)
    _tlb_tag4_hes1_mas1_v_47 = (((tlb_tag4_q[45] & tlb_tag4_q[18]) & lru_tag4_dataout_q[11]) & lru_tag4_dataout_q[9]).replicate(4)
    _tlb_tag4_hes1_mas1_v_48 = (((_tlb_tag4_hes1_mas1_v_42 | _tlb_tag4_hes1_mas1_v_44) | _tlb_tag4_hes1_mas1_v_46) | (cat(lru_tag4_dataout_q[15..13], tlb_tag4_q[55]) & _tlb_tag4_hes1_mas1_v_47))
    _tlb_tag4_hes1_mas1_v_49 = (((tlb_tag4_q[44] & tlb_tag4_q[18]) & (~lru_tag4_dataout_q[11])) & (~lru_tag4_dataout_q[10])).replicate(4)
    _tlb_tag4_hes1_mas1_v_50 = (_tlb_tag4_hes1_mas1_v_48 | (cat(tlb_tag4_q[55], lru_tag4_dataout_q[14..12]) & _tlb_tag4_hes1_mas1_v_49))
    _tlb_tag4_hes1_mas1_v_51 = (((tlb_tag4_q[44] & tlb_tag4_q[18]) & (~lru_tag4_dataout_q[11])) & lru_tag4_dataout_q[10]).replicate(4)
    _tlb_tag4_hes1_mas1_v_52 = (cat(lru_tag4_dataout_q[15], tlb_tag4_q[55], lru_tag4_dataout_q[13..12]) & _tlb_tag4_hes1_mas1_v_51)
    _tlb_tag4_hes1_mas1_v_53 = (((tlb_tag4_q[44] & tlb_tag4_q[18]) & lru_tag4_dataout_q[11]) & (~lru_tag4_dataout_q[9])).replicate(4)
    _tlb_tag4_hes1_mas1_v_54 = (cat(lru_tag4_dataout_q[15..14], tlb_tag4_q[55], lru_tag4_dataout_q[12]) & _tlb_tag4_hes1_mas1_v_53)
    _tlb_tag4_hes1_mas1_v_55 = (((tlb_tag4_q[44] & tlb_tag4_q[18]) & lru_tag4_dataout_q[11]) & lru_tag4_dataout_q[9]).replicate(4)
    tlb_tag4_hes1_mas1_v <= (((_tlb_tag4_hes1_mas1_v_50 | _tlb_tag4_hes1_mas1_v_52) | _tlb_tag4_hes1_mas1_v_54) | (cat(lru_tag4_dataout_q[15..13], tlb_tag4_q[55]) & _tlb_tag4_hes1_mas1_v_55))
    _tlb_tag4_hes0_mas1_v_56 = (cat(tlb_tag4_q[55], lru_tag4_dataout_q[14..12]) & (((tlb_tag4_q[47] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_v_57 = (cat(lru_tag4_dataout_q[15], tlb_tag4_q[55], lru_tag4_dataout_q[13..12]) & (((tlb_tag4_q[47] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_v_58 = (cat(lru_tag4_dataout_q[15..14], tlb_tag4_q[55], lru_tag4_dataout_q[12]) & (((tlb_tag4_q[47] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_v_59 = (cat(lru_tag4_dataout_q[15..13], tlb_tag4_q[55]) & (((tlb_tag4_q[47] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_v_60 = (((_tlb_tag4_hes0_mas1_v_56 | _tlb_tag4_hes0_mas1_v_57) | _tlb_tag4_hes0_mas1_v_58) | _tlb_tag4_hes0_mas1_v_59)
    _tlb_tag4_hes0_mas1_v_61 = (cat(tlb_tag4_q[55], lru_tag4_dataout_q[14..12]) & (((tlb_tag4_q[46] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_v_62 = (cat(lru_tag4_dataout_q[15], tlb_tag4_q[55], lru_tag4_dataout_q[13..12]) & (((tlb_tag4_q[46] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_v_63 = (cat(lru_tag4_dataout_q[15..14], tlb_tag4_q[55], lru_tag4_dataout_q[12]) & (((tlb_tag4_q[46] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_v_64 = (((_tlb_tag4_hes0_mas1_v_60 | _tlb_tag4_hes0_mas1_v_61) | _tlb_tag4_hes0_mas1_v_62) | _tlb_tag4_hes0_mas1_v_63)
    _tlb_tag4_hes0_mas1_v_65 = (cat(lru_tag4_dataout_q[15..13], tlb_tag4_q[55]) & (((tlb_tag4_q[46] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_v_66 = (cat(tlb_tag4_q[55], lru_tag4_dataout_q[14..12]) & (((tlb_tag4_q[45] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_v_67 = (cat(lru_tag4_dataout_q[15], tlb_tag4_q[55], lru_tag4_dataout_q[13..12]) & (((tlb_tag4_q[45] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_v_68 = (((_tlb_tag4_hes0_mas1_v_64 | _tlb_tag4_hes0_mas1_v_65) | _tlb_tag4_hes0_mas1_v_66) | _tlb_tag4_hes0_mas1_v_67)
    _tlb_tag4_hes0_mas1_v_69 = (cat(lru_tag4_dataout_q[15..14], tlb_tag4_q[55], lru_tag4_dataout_q[12]) & (((tlb_tag4_q[45] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_v_70 = (cat(lru_tag4_dataout_q[15..13], tlb_tag4_q[55]) & (((tlb_tag4_q[45] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_v_71 = (cat(tlb_tag4_q[55], lru_tag4_dataout_q[14..12]) & (((tlb_tag4_q[44] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_v_72 = (((_tlb_tag4_hes0_mas1_v_68 | _tlb_tag4_hes0_mas1_v_69) | _tlb_tag4_hes0_mas1_v_70) | _tlb_tag4_hes0_mas1_v_71)
    _tlb_tag4_hes0_mas1_v_73 = (cat(lru_tag4_dataout_q[15], tlb_tag4_q[55], lru_tag4_dataout_q[13..12]) & (((tlb_tag4_q[44] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_v_74 = (cat(lru_tag4_dataout_q[15..14], tlb_tag4_q[55], lru_tag4_dataout_q[12]) & (((tlb_tag4_q[44] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_v_75 = (cat(lru_tag4_dataout_q[15..13], tlb_tag4_q[55]) & (((tlb_tag4_q[44] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & tlb_tag4_q[19]).replicate(4))
    tlb_tag4_hes0_mas1_v <= (((_tlb_tag4_hes0_mas1_v_72 | _tlb_tag4_hes0_mas1_v_73) | _tlb_tag4_hes0_mas1_v_74) | _tlb_tag4_hes0_mas1_v_75)
    _tlb_tag4_hes1_mas1_iprot_76 = (cat(lru_tag4_dataout_q[7], tlb_tag4_q[54], lru_tag4_dataout_q[5..4]) & _tlb_tag4_hes1_mas1_v_26)
    _tlb_tag4_hes1_mas1_iprot_77 = ((cat(tlb_tag4_q[54], lru_tag4_dataout_q[6..4]) & _tlb_tag4_hes1_mas1_v_25) | _tlb_tag4_hes1_mas1_iprot_76)
    _tlb_tag4_hes1_mas1_iprot_78 = (cat(lru_tag4_dataout_q[7..6], tlb_tag4_q[54], lru_tag4_dataout_q[4]) & _tlb_tag4_hes1_mas1_v_29)
    _tlb_tag4_hes1_mas1_iprot_79 = ((_tlb_tag4_hes1_mas1_iprot_77 | _tlb_tag4_hes1_mas1_iprot_78) | (cat(lru_tag4_dataout_q[7..5], tlb_tag4_q[54]) & _tlb_tag4_hes1_mas1_v_31))
    _tlb_tag4_hes1_mas1_iprot_80 = (_tlb_tag4_hes1_mas1_iprot_79 | (cat(tlb_tag4_q[54], lru_tag4_dataout_q[6..4]) & _tlb_tag4_hes1_mas1_v_33))
    _tlb_tag4_hes1_mas1_iprot_81 = (cat(lru_tag4_dataout_q[7], tlb_tag4_q[54], lru_tag4_dataout_q[5..4]) & _tlb_tag4_hes1_mas1_v_35)
    _tlb_tag4_hes1_mas1_iprot_82 = (cat(lru_tag4_dataout_q[7..6], tlb_tag4_q[54], lru_tag4_dataout_q[4]) & _tlb_tag4_hes1_mas1_v_37)
    _tlb_tag4_hes1_mas1_iprot_83 = (((_tlb_tag4_hes1_mas1_iprot_80 | _tlb_tag4_hes1_mas1_iprot_81) | _tlb_tag4_hes1_mas1_iprot_82) | (cat(lru_tag4_dataout_q[7..5], tlb_tag4_q[54]) & _tlb_tag4_hes1_mas1_v_39))
    _tlb_tag4_hes1_mas1_iprot_84 = (_tlb_tag4_hes1_mas1_iprot_83 | (cat(tlb_tag4_q[54], lru_tag4_dataout_q[6..4]) & _tlb_tag4_hes1_mas1_v_41))
    _tlb_tag4_hes1_mas1_iprot_85 = (cat(lru_tag4_dataout_q[7], tlb_tag4_q[54], lru_tag4_dataout_q[5..4]) & _tlb_tag4_hes1_mas1_v_43)
    _tlb_tag4_hes1_mas1_iprot_86 = (cat(lru_tag4_dataout_q[7..6], tlb_tag4_q[54], lru_tag4_dataout_q[4]) & _tlb_tag4_hes1_mas1_v_45)
    _tlb_tag4_hes1_mas1_iprot_87 = (((_tlb_tag4_hes1_mas1_iprot_84 | _tlb_tag4_hes1_mas1_iprot_85) | _tlb_tag4_hes1_mas1_iprot_86) | (cat(lru_tag4_dataout_q[7..5], tlb_tag4_q[54]) & _tlb_tag4_hes1_mas1_v_47))
    _tlb_tag4_hes1_mas1_iprot_88 = (_tlb_tag4_hes1_mas1_iprot_87 | (cat(tlb_tag4_q[54], lru_tag4_dataout_q[6..4]) & _tlb_tag4_hes1_mas1_v_49))
    _tlb_tag4_hes1_mas1_iprot_89 = (cat(lru_tag4_dataout_q[7], tlb_tag4_q[54], lru_tag4_dataout_q[5..4]) & _tlb_tag4_hes1_mas1_v_51)
    _tlb_tag4_hes1_mas1_iprot_90 = (cat(lru_tag4_dataout_q[7..6], tlb_tag4_q[54], lru_tag4_dataout_q[4]) & _tlb_tag4_hes1_mas1_v_53)
    tlb_tag4_hes1_mas1_iprot <= (((_tlb_tag4_hes1_mas1_iprot_88 | _tlb_tag4_hes1_mas1_iprot_89) | _tlb_tag4_hes1_mas1_iprot_90) | (cat(lru_tag4_dataout_q[7..5], tlb_tag4_q[54]) & _tlb_tag4_hes1_mas1_v_55))
    _tlb_tag4_hes0_mas1_iprot_91 = (cat(tlb_tag4_q[54], lru_tag4_dataout_q[6..4]) & (((tlb_tag4_q[47] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_92 = (cat(lru_tag4_dataout_q[7], tlb_tag4_q[54], lru_tag4_dataout_q[5..4]) & (((tlb_tag4_q[47] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_93 = (cat(lru_tag4_dataout_q[7..6], tlb_tag4_q[54], lru_tag4_dataout_q[4]) & (((tlb_tag4_q[47] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_94 = (cat(lru_tag4_dataout_q[7..5], tlb_tag4_q[54]) & (((tlb_tag4_q[47] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_95 = (((_tlb_tag4_hes0_mas1_iprot_91 | _tlb_tag4_hes0_mas1_iprot_92) | _tlb_tag4_hes0_mas1_iprot_93) | _tlb_tag4_hes0_mas1_iprot_94)
    _tlb_tag4_hes0_mas1_iprot_96 = (cat(tlb_tag4_q[54], lru_tag4_dataout_q[6..4]) & (((tlb_tag4_q[46] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_97 = (cat(lru_tag4_dataout_q[7], tlb_tag4_q[54], lru_tag4_dataout_q[5..4]) & (((tlb_tag4_q[46] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_98 = (cat(lru_tag4_dataout_q[7..6], tlb_tag4_q[54], lru_tag4_dataout_q[4]) & (((tlb_tag4_q[46] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_99 = (((_tlb_tag4_hes0_mas1_iprot_95 | _tlb_tag4_hes0_mas1_iprot_96) | _tlb_tag4_hes0_mas1_iprot_97) | _tlb_tag4_hes0_mas1_iprot_98)
    _tlb_tag4_hes0_mas1_iprot_100 = (cat(lru_tag4_dataout_q[7..5], tlb_tag4_q[54]) & (((tlb_tag4_q[46] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_101 = (cat(tlb_tag4_q[54], lru_tag4_dataout_q[6..4]) & (((tlb_tag4_q[45] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_102 = ((_tlb_tag4_hes0_mas1_iprot_99 | _tlb_tag4_hes0_mas1_iprot_100) | _tlb_tag4_hes0_mas1_iprot_101)
    _tlb_tag4_hes0_mas1_iprot_103 = (cat(lru_tag4_dataout_q[7], tlb_tag4_q[54], lru_tag4_dataout_q[5..4]) & (((tlb_tag4_q[45] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_104 = (cat(lru_tag4_dataout_q[7..6], tlb_tag4_q[54], lru_tag4_dataout_q[4]) & (((tlb_tag4_q[45] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_105 = ((_tlb_tag4_hes0_mas1_iprot_102 | _tlb_tag4_hes0_mas1_iprot_103) | _tlb_tag4_hes0_mas1_iprot_104)
    _tlb_tag4_hes0_mas1_iprot_106 = (cat(lru_tag4_dataout_q[7..5], tlb_tag4_q[54]) & (((tlb_tag4_q[45] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_107 = (cat(tlb_tag4_q[54], lru_tag4_dataout_q[6..4]) & (((tlb_tag4_q[44] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_108 = ((_tlb_tag4_hes0_mas1_iprot_105 | _tlb_tag4_hes0_mas1_iprot_106) | _tlb_tag4_hes0_mas1_iprot_107)
    _tlb_tag4_hes0_mas1_iprot_109 = (cat(lru_tag4_dataout_q[7], tlb_tag4_q[54], lru_tag4_dataout_q[5..4]) & (((tlb_tag4_q[44] & (~tlb_tag4_q[18])) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_110 = (cat(lru_tag4_dataout_q[7..6], tlb_tag4_q[54], lru_tag4_dataout_q[4]) & (((tlb_tag4_q[44] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])).replicate(4))
    _tlb_tag4_hes0_mas1_iprot_111 = ((_tlb_tag4_hes0_mas1_iprot_108 | _tlb_tag4_hes0_mas1_iprot_109) | _tlb_tag4_hes0_mas1_iprot_110)
    _tlb_tag4_hes0_mas1_iprot_112 = (cat(lru_tag4_dataout_q[7..5], tlb_tag4_q[54]) & (((tlb_tag4_q[44] & (~tlb_tag4_q[18])) & tlb_tag4_q[20]) & tlb_tag4_q[19]).replicate(4))
    tlb_tag4_hes0_mas1_iprot <= (_tlb_tag4_hes0_mas1_iprot_111 | _tlb_tag4_hes0_mas1_iprot_112)
    _tlb_tag4_ptereload_v_113 = mux(((lru_tag4_dataout_q[11] == lit(1, width: 1)) & (lru_tag4_dataout_q[9] == lit(1, width: 1))), cat(lru_tag4_dataout_q[15..13], ptereload_req_pte_lat[0]), lru_tag4_dataout_q[15..12])
    _tlb_tag4_ptereload_v_114 = mux(((lru_tag4_dataout_q[11] == lit(1, width: 1)) & (lru_tag4_dataout_q[9] == lit(0, width: 1))), cat(lru_tag4_dataout_q[15..14], ptereload_req_pte_lat[0], lru_tag4_dataout_q[12]), _tlb_tag4_ptereload_v_113)
    tlb_tag4_ptereload_v <= case_expr(lru_tag4_dataout_q[11..10], {
      0 => cat(ptereload_req_pte_lat[0], lru_tag4_dataout_q[14..12]),
      1 => cat(lru_tag4_dataout_q[15], ptereload_req_pte_lat[0], lru_tag4_dataout_q[13..12])
    }, default: _tlb_tag4_ptereload_v_114, width: 4)
    _tlb_tag4_ptereload_iprot_115 = mux(((lru_tag4_dataout_q[11] == lit(1, width: 1)) & (lru_tag4_dataout_q[9] == lit(1, width: 1))), cat(lru_tag4_dataout_q[7..5], lit(0, width: 1)), lru_tag4_dataout_q[7..4])
    _tlb_tag4_ptereload_iprot_116 = mux(((lru_tag4_dataout_q[11] == lit(1, width: 1)) & (lru_tag4_dataout_q[9] == lit(0, width: 1))), cat(lru_tag4_dataout_q[7..6], lit(0, width: 1), lru_tag4_dataout_q[4]), _tlb_tag4_ptereload_iprot_115)
    tlb_tag4_ptereload_iprot <= case_expr(lru_tag4_dataout_q[11..10], {
      0 => cat(lit(0, width: 1), lru_tag4_dataout_q[6..4]),
      1 => cat(lru_tag4_dataout_q[7], lit(0, width: 1), lru_tag4_dataout_q[5..4])
    }, default: _tlb_tag4_ptereload_iprot_116, width: 4)
    _lru_write_d_117 = (((reduce_or(tlb_tag4_wayhit_q[4..1]) == lit(1, width: 1)) & (multihit == lit(0, width: 1))) & (reduce_or(tag4_parerr_q) == lit(0, width: 1)))
    _lru_write_d_118 = (((xu_mm_xucr4_mmu_mchk_q == lit(0, width: 1)) & (xu_mm_ccr2_notlb_b == lit(1, width: 1))) & (tlb_tag4_q[4] == lit(1, width: 1)))
    _lru_write_d_119 = (_lru_write_d_118 & ((multihit == lit(1, width: 1)) | (reduce_or(tag4_parerr_q) == lit(1, width: 1))))
    _lru_write_d_120 = ((_tlb_tag4_parerr_write_1 & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1))) & (_lru_write_d_117 | _lru_write_d_119))
    _lru_write_d_121 = ((reduce_or(tlb_tag4_wayhit_q[4..1]) == lit(1, width: 1)) | (tlb_tag4_q[54..52] == lit(0, width: 3)))
    _lru_write_d_122 = (((tlb_tag4_q[35] == lit(1, width: 1)) & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1))) & _lru_write_d_121)
    _lru_write_d_123 = (((tlb_tag4_q[33] == lit(1, width: 1)) & (tlb_tag4_q[51] == lit(0, width: 1))) & (ex6_illeg_instr[0] == lit(0, width: 1)))
    _lru_write_d_124 = (_lru_write_d_123 & (reduce_or((tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush))) == lit(1, width: 1)))
    _lru_write_d_125 = ((reduce_or((tlb_tag4_q[47..46] & tlb_resv_match_vec)) == lit(1, width: 1)) & (tlb_tag4_q[17..16] == lit(1, width: 2)))
    _lru_write_d_126 = ((_lru_write_d_125 & (mmucfg_twc == lit(1, width: 1))) | (tlb_tag4_q[17..16] == lit(0, width: 2)))
    _lru_write_d_127 = (((tlb_tag4_q[50] == lit(1, width: 1)) & (tlb_tag4_q[18] == lit(1, width: 1))) & (tlb_tag4_q[54] == lit(0, width: 1)))
    _lru_write_d_128 = ((_lru_write_d_127 & (tlb0cfg_gtwe == lit(1, width: 1))) & (tlb_tag4_epcr_dgtmi == lit(0, width: 1)))
    _lru_write_d_129 = (((lru_tag4_dataout_q[15] == lit(0, width: 1)) | (lru_tag4_dataout_q[7] == lit(0, width: 1))) & (lru_tag4_dataout_q[11..10] == lit(0, width: 2)))
    _lru_write_d_130 = (((lru_tag4_dataout_q[14] == lit(0, width: 1)) | (lru_tag4_dataout_q[6] == lit(0, width: 1))) & (lru_tag4_dataout_q[11..10] == lit(1, width: 2)))
    _lru_write_d_131 = (((lru_tag4_dataout_q[13] == lit(0, width: 1)) | (lru_tag4_dataout_q[5] == lit(0, width: 1))) & (lru_tag4_dataout_q[11] == lit(1, width: 1)))
    _lru_write_d_132 = ((_lru_write_d_129 | _lru_write_d_130) | (_lru_write_d_131 & (lru_tag4_dataout_q[9] == lit(0, width: 1))))
    _lru_write_d_133 = (((lru_tag4_dataout_q[12] == lit(0, width: 1)) | (lru_tag4_dataout_q[4] == lit(0, width: 1))) & (lru_tag4_dataout_q[11] == lit(1, width: 1)))
    _lru_write_d_134 = ((_lru_write_d_128 & (lrat_tag4_hit_status == lit(12, width: 4))) & (_lru_write_d_132 | (_lru_write_d_133 & (lru_tag4_dataout_q[9] == lit(1, width: 1)))))
    _lru_write_d_135 = (((tlb_tag4_q[50] == lit(0, width: 1)) & (tlb_tag4_q[22] == lit(0, width: 1))) | _lru_write_d_134)
    _lru_write_d_136 = ((_lru_write_d_124 & (_lru_write_d_126 | (tlb_tag4_q[17..16] == lit(3, width: 2)))) & _lru_write_d_135)
    _lru_write_d_137 = ((tlb_tag4_q[50] == lit(0, width: 1)) | ((tlb_tag4_q[50] == lit(1, width: 1)) & (lrat_tag4_hit_status == lit(12, width: 4))))
    _lru_write_d_138 = (((tlb_tag4_q[32] == lit(1, width: 1)) & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1))) & _lru_write_d_137)
    _lru_write_d_139 = ((_lru_write_d_138 & (tlb_tag4_q[17..16] == lit(2, width: 2))) & (tlb_tag4_q[14] == lit(1, width: 1)))
    _lru_write_d_140 = (_lru_write_d_139 & (_lru_write_d_132 | (_lru_write_d_133 & (lru_tag4_dataout_q[9] == lit(1, width: 1)))))
    _lru_write_d_141 = mux(_lru_write_d_136, lit(0xffff, width: 16), mux(_lru_write_d_140, ptereload_req_pte_lat[0].replicate(16), lit(0, width: 16)))
    lru_write_d <= mux(_lru_write_d_120, lit(0xffff, width: 16), mux(_lru_write_d_122, lit(0xffff, width: 16), _lru_write_d_141))
    lru_wr_addr_d <= tlb_addr4_q
    lru_update_clear_enab <= ((_tlb_tag4_parerr_write_2 & (tlb_tag4_q[4] == lit(1, width: 1))) & ((multihit == lit(1, width: 1)) | (reduce_or(tag4_parerr_q) == lit(1, width: 1))))
    _lru_update_data_enab_142 = ((_tlb_tag4_parerr_write_1 & (multihit == lit(0, width: 1))) & (reduce_or(tag4_parerr_q) == lit(0, width: 1)))
    _lru_update_data_enab_143 = ((tlb_tag4_q[33] == lit(1, width: 1)) & ((tlb_tag4_q[22] == lit(0, width: 1)) | (tlb_tag4_q[50] == lit(1, width: 1))))
    _lru_update_data_enab_144 = ((_lru_update_data_enab_142 | _lru_update_data_enab_143) | (tlb_tag4_q[32] == lit(1, width: 1)))
    lru_update_data_enab <= (_lru_update_data_enab_144 | (tlb_tag4_q[35] == lit(1, width: 1)))
    _lru_update_data_alt_145 = ((lru_tag4_dataout_q[11..9] & (~tlb_tag4_wayhit_q[0]).replicate(3)) | (lru_update_data_snoophit_eco & (tlb_tag4_wayhit_q[0] & tlb_tag4_q[35]).replicate(3)))
    _lru_update_data_alt_146 = (lru_update_data_erathit_eco & ((tlb_tag4_wayhit_q[0] & (~tlb_tag4_q[32])) & (tlb_tag4_q[39] | tlb_tag4_q[38])).replicate(3))
    lru_update_data_alt <= (_lru_update_data_alt_145 | _lru_update_data_alt_146)
    _lru_update_data_snoophit_eco_147 = (((tlb_tag4_wayhit_q[4] & (~lru_tag4_dataout_q[9])) & (~lru_tag4_dataout_q[7])) == lit(1, width: 1))
    _lru_update_data_snoophit_eco_148 = (((tlb_tag4_wayhit_q[4] & lru_tag4_dataout_q[9]) & (~lru_tag4_dataout_q[7])) == lit(1, width: 1))
    _lru_update_data_snoophit_eco_149 = (((tlb_tag4_wayhit_q[3] & (~lru_tag4_dataout_q[9])) & (~lru_tag4_dataout_q[6])) == lit(1, width: 1))
    _lru_update_data_snoophit_eco_150 = (((tlb_tag4_wayhit_q[3] & lru_tag4_dataout_q[9]) & (~lru_tag4_dataout_q[6])) == lit(1, width: 1))
    _lru_update_data_snoophit_eco_151 = (((tlb_tag4_wayhit_q[2] & (~lru_tag4_dataout_q[10])) & (~lru_tag4_dataout_q[5])) == lit(1, width: 1))
    _lru_update_data_snoophit_eco_152 = (((tlb_tag4_wayhit_q[2] & lru_tag4_dataout_q[10]) & (~lru_tag4_dataout_q[5])) == lit(1, width: 1))
    _lru_update_data_snoophit_eco_153 = (((tlb_tag4_wayhit_q[1] & (~lru_tag4_dataout_q[10])) & (~lru_tag4_dataout_q[4])) == lit(1, width: 1))
    _lru_update_data_snoophit_eco_154 = (((tlb_tag4_wayhit_q[1] & lru_tag4_dataout_q[10]) & (~lru_tag4_dataout_q[4])) == lit(1, width: 1))
    _lru_update_data_snoophit_eco_155 = mux(_lru_update_data_snoophit_eco_153, lit(5, width: 3), mux(_lru_update_data_snoophit_eco_154, lit(7, width: 3), lru_tag4_dataout_q[11..9]))
    _lru_update_data_snoophit_eco_156 = mux(_lru_update_data_snoophit_eco_151, lit(4, width: 3), mux(_lru_update_data_snoophit_eco_152, lit(6, width: 3), _lru_update_data_snoophit_eco_155))
    _lru_update_data_snoophit_eco_157 = mux(_lru_update_data_snoophit_eco_149, lit(2, width: 3), mux(_lru_update_data_snoophit_eco_150, lit(3, width: 3), _lru_update_data_snoophit_eco_156))
    lru_update_data_snoophit_eco <= mux(_lru_update_data_snoophit_eco_147, lit(0, width: 3), mux(_lru_update_data_snoophit_eco_148, lit(1, width: 3), _lru_update_data_snoophit_eco_157))
    _lru_update_data_erathit_eco_158 = mux(((tlb_tag4_wayhit_q[1] & (~lru_tag4_dataout_q[5])) == lit(1, width: 1)), cat(lit(1, width: 1), lru_tag4_dataout_q[10], lit(0, width: 1)), lru_tag4_dataout_q[11..9])
    _lru_update_data_erathit_eco_159 = mux(((tlb_tag4_wayhit_q[1] & (~lru_tag4_dataout_q[6])) == lit(1, width: 1)), cat(lit(1, width: 2), lru_tag4_dataout_q[9]), _lru_update_data_erathit_eco_158)
    _lru_update_data_erathit_eco_160 = mux(((tlb_tag4_wayhit_q[1] & (~lru_tag4_dataout_q[7])) == lit(1, width: 1)), cat(lit(0, width: 2), lru_tag4_dataout_q[9]), _lru_update_data_erathit_eco_159)
    _lru_update_data_erathit_eco_161 = mux(((tlb_tag4_wayhit_q[2] & (~lru_tag4_dataout_q[6])) == lit(1, width: 1)), cat(lit(1, width: 2), lru_tag4_dataout_q[9]), _lru_update_data_erathit_eco_160)
    _lru_update_data_erathit_eco_162 = mux(((tlb_tag4_wayhit_q[2] & (~lru_tag4_dataout_q[7])) == lit(1, width: 1)), cat(lit(0, width: 2), lru_tag4_dataout_q[9]), _lru_update_data_erathit_eco_161)
    _lru_update_data_erathit_eco_163 = mux(((tlb_tag4_wayhit_q[2] & (~lru_tag4_dataout_q[4])) == lit(1, width: 1)), cat(lit(1, width: 1), lru_tag4_dataout_q[10], lit(1, width: 1)), _lru_update_data_erathit_eco_162)
    _lru_update_data_erathit_eco_164 = mux(((tlb_tag4_wayhit_q[3] & (~lru_tag4_dataout_q[7])) == lit(1, width: 1)), cat(lit(0, width: 2), lru_tag4_dataout_q[9]), _lru_update_data_erathit_eco_163)
    _lru_update_data_erathit_eco_165 = mux(((tlb_tag4_wayhit_q[3] & (~lru_tag4_dataout_q[4])) == lit(1, width: 1)), cat(lit(1, width: 1), lru_tag4_dataout_q[10], lit(1, width: 1)), _lru_update_data_erathit_eco_164)
    _lru_update_data_erathit_eco_166 = mux(((tlb_tag4_wayhit_q[3] & (~lru_tag4_dataout_q[5])) == lit(1, width: 1)), cat(lit(1, width: 1), lru_tag4_dataout_q[10], lit(0, width: 1)), _lru_update_data_erathit_eco_165)
    _lru_update_data_erathit_eco_167 = mux(((tlb_tag4_wayhit_q[4] & (~lru_tag4_dataout_q[4])) == lit(1, width: 1)), cat(lit(1, width: 1), lru_tag4_dataout_q[10], lit(1, width: 1)), _lru_update_data_erathit_eco_166)
    _lru_update_data_erathit_eco_168 = mux(((tlb_tag4_wayhit_q[4] & (~lru_tag4_dataout_q[5])) == lit(1, width: 1)), cat(lit(1, width: 1), lru_tag4_dataout_q[10], lit(0, width: 1)), _lru_update_data_erathit_eco_167)
    lru_update_data_erathit_eco <= mux(((tlb_tag4_wayhit_q[4] & (~lru_tag4_dataout_q[6])) == lit(1, width: 1)), cat(lit(1, width: 2), lru_tag4_dataout_q[9]), _lru_update_data_erathit_eco_168)
    tlb_tag4_parerr_enab <= ((reduce_or(tlb_tag4_q[47..44]) & reduce_or(tlb_tag4_q[39..36])) | tlb_tag4_q[34])
    tlb_datain_lo_tlbwe_0_nopar <= cat(
      (tlb_tag4_q[121..90] & tlb_tag4_q[48].replicate(32)), tlb_tag4_q[89..70], tlb_tag4_q[43..40],
      mmucr3_0[3..0], mmucr3_0[9..8], (mmucr3_0[11] & tlb_tag4_q[54]), reduce_or(tlb_tag4_q[69..56]),
      lit(0, width: 2), tlb_tag4_q[31..24]
    )
    tlb_datain_lo_tlbwe_1_nopar <= cat(
      (tlb_tag4_q[121..90] & tlb_tag4_q[48].replicate(32)), tlb_tag4_q[89..70], tlb_tag4_q[43..40],
      mmucr3_1[3..0], mmucr3_1[9..8], (mmucr3_1[11] & tlb_tag4_q[54]), reduce_or(tlb_tag4_q[69..56]),
      lit(0, width: 2), tlb_tag4_q[31..24]
    )
    tlb_datain_lo_ptereload_nopar <= cat(
      tlb_tag4_q[121..70], lit(0, width: 1), ptereload_req_pte_lat[11..9], tlb_tag4_q[22],
      tlb_tag4_q[21..19], tlb_tag4_q[53], (tlb_tag4_q[53] & tlb_tag4_q[52]), lit(0, width: 1),
      reduce_or(tlb_tag4_q[69..56]), lit(0, width: 2), tlb_tag4_q[31..24]
    )
    lrat_tag3_lpn_sig <= lrat_tag3_lpn
    lrat_tag3_rpn_sig <= lrat_tag3_rpn
    lrat_tag4_lpn_sig <= lrat_tag4_lpn
    lrat_tag4_rpn_sig <= lrat_tag4_rpn
    _tlb_datain_hi_hv_tlbwe_0_nopar_169 = ((mas3_0_usxwr[0] & ((~tlb_tag4_q[23]) | (~tlb0cfg_ind))) | ((mas3_0_rpnl[0] & tlb_tag4_q[23]) & tlb0cfg_ind))
    tlb_datain_hi_hv_tlbwe_0_nopar <= cat(
      mmucr3_0[14], (tstmode4k_0 & (~tlb_tag4_q[23]).replicate(3)), mas7_0_rpnu, mas3_0_rpnl[20..1],
      mmucr3_0[13..12], mmucr3_0[7..5], mas8_0_vf, (tlb_tag4_q[23] & tlb0cfg_ind), mas3_0_ubits,
      mas2_0_wimge, mas3_0_usxwr[5..2], (mas3_0_usxwr[1] & ((~tlb_tag4_q[23]) | (~tlb0cfg_ind))),
      _tlb_datain_hi_hv_tlbwe_0_nopar_169, tlb_tag4_q[14], tlb_tag4_q[13], lit(0, width: 2),
      tlb_tag4_q[69..56]
    )
    tlb_datain_hi_gs_tlbwe_0_nopar <= cat(
      mmucr3_0[14], (tstmode4k_0 & (~tlb_tag4_q[23]).replicate(3)), lrat_tag4_rpn_sig,
      mmucr3_0[13..12], mmucr3_0[7..5], mas8_0_vf, (tlb_tag4_q[23] & tlb0cfg_ind), mas3_0_ubits,
      mas2_0_wimge, mas3_0_usxwr[5..2], (mas3_0_usxwr[1] & ((~tlb_tag4_q[23]) | (~tlb0cfg_ind))),
      _tlb_datain_hi_hv_tlbwe_0_nopar_169, tlb_tag4_q[14], tlb_tag4_q[13], lit(0, width: 2),
      tlb_tag4_q[69..56]
    )
    _tlb_datain_hi_hv_tlbwe_1_nopar_170 = ((mas3_1_usxwr[0] & ((~tlb_tag4_q[23]) | (~tlb0cfg_ind))) | ((mas3_1_rpnl[0] & tlb_tag4_q[23]) & tlb0cfg_ind))
    tlb_datain_hi_hv_tlbwe_1_nopar <= cat(
      mmucr3_1[14], (tstmode4k_1 & (~tlb_tag4_q[23]).replicate(3)), mas7_1_rpnu, mas3_1_rpnl[20..1],
      mmucr3_1[13..12], mmucr3_1[7..5], mas8_1_vf, (tlb_tag4_q[23] & tlb0cfg_ind), mas3_1_ubits,
      mas2_1_wimge, mas3_1_usxwr[5..2], (mas3_1_usxwr[1] & ((~tlb_tag4_q[23]) | (~tlb0cfg_ind))),
      _tlb_datain_hi_hv_tlbwe_1_nopar_170, tlb_tag4_q[14], tlb_tag4_q[13], lit(0, width: 2),
      tlb_tag4_q[69..56]
    )
    tlb_datain_hi_gs_tlbwe_1_nopar <= cat(
      mmucr3_1[14], (tstmode4k_1 & (~tlb_tag4_q[23]).replicate(3)), lrat_tag4_rpn_sig,
      mmucr3_1[13..12], mmucr3_1[7..5], mas8_1_vf, (tlb_tag4_q[23] & tlb0cfg_ind), mas3_1_ubits,
      mas2_1_wimge, mas3_1_usxwr[5..2], (mas3_1_usxwr[1] & ((~tlb_tag4_q[23]) | (~tlb0cfg_ind))),
      _tlb_datain_hi_hv_tlbwe_1_nopar_170, tlb_tag4_q[14], tlb_tag4_q[13], lit(0, width: 2),
      tlb_tag4_q[69..56]
    )
    tlb_datain_hi_hv_ptereload_nopar <= cat(
      lit(0, width: 1), lit(0, width: 3), ptereload_req_pte_lat[53..24], ptereload_req_pte_lat[18],
      ptereload_req_pte_lat[12], lit(0, width: 2), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), ptereload_req_pte_lat[17..14], ptereload_req_pte_lat[23..19],
      ptereload_req_derived_usxwr, tlb_tag4_q[50], tlb_tag4_q[49], lit(0, width: 2),
      tlb_tag4_q[69..56]
    )
    tlb_datain_hi_gs_ptereload_nopar <= cat(
      lit(0, width: 1), lit(0, width: 3), lrat_tag4_rpn_sig, ptereload_req_pte_lat[18],
      ptereload_req_pte_lat[12], lit(0, width: 2), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), ptereload_req_pte_lat[17..14], ptereload_req_pte_lat[23..19],
      ptereload_req_derived_usxwr, tlb_tag4_q[50], tlb_tag4_q[49], lit(0, width: 2),
      tlb_tag4_q[69..56]
    )
    tlb_dataina <= tlb_dataina_q
    tlb_datainb <= tlb_datainb_q
    tlb_cmp_dbg_tag5_tlb_datain_q <= tlb_dataina_q
    _tlb_tag4_erat_data_cap_171 = (((tlb_tag4_q[38] == lit(1, width: 1)) | (tlb_tag4_q[39] == lit(1, width: 1))) & (tlb_tag4_q[32] == lit(0, width: 1)))
    _tlb_tag4_erat_data_cap_172 = ((_tlb_tag4_erat_data_cap_171 & (tlb_tag4_q[23] == lit(0, width: 1))) & ((tlb_tag4_wayhit_q[0] == lit(1, width: 1)) | (reduce_or(tag4_parerr_q) == lit(1, width: 1))))
    _tlb_tag4_erat_data_cap_173 = (_tlb_tag4_erat_data_cap_172 & (reduce_or((tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush))) == lit(1, width: 1)))
    _tlb_tag4_erat_data_cap_174 = (((tlb_tag4_q[38] == lit(1, width: 1)) | (tlb_tag4_q[39] == lit(1, width: 1))) & (tlb_tag4_q[32] == lit(1, width: 1)))
    _tlb_tag4_erat_data_cap_175 = ((_tlb_tag4_erat_data_cap_174 & (tlb_tag4_q[23] == lit(0, width: 1))) & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1)))
    tlb_tag4_erat_data_cap <= mux(_tlb_tag4_erat_data_cap_173, lit(1, width: 1), _tlb_tag4_erat_data_cap_175)
    erat_pgsize <= case_expr(tlb_tag4_way_or[115..112], {
      10 => lit(6, width: 3),
      7 => lit(7, width: 3),
      5 => lit(5, width: 3),
      3 => lit(3, width: 3)
    }, default: lit(1, width: 3), width: 3)
    ierat_req0_tag4_thdid_match <= (reduce_or((tlb_tag4_way_or[111..108] & ierat_req0_thdid)) == lit(1, width: 1))
    ierat_req0_tag4_pid_match <= ((tlb_tag4_way_or[23..10] == ierat_req0_pid) | (reduce_or(tlb_tag4_way_or[23..10]) == lit(0, width: 1)))
    ierat_req0_tag4_as_match <= (tlb_tag4_way_or[26] == ierat_req0_as)
    ierat_req0_tag4_gs_match <= (tlb_tag4_way_or[27] == ierat_req0_gs)
    _ierat_req0_tag4_epn_match_176 = ((tlb_tag4_way_or[167..116] == ierat_req0_epn) & (tlb_tag4_way_or[115..112] == lit(1, width: 4)))
    _ierat_req0_tag4_epn_match_177 = ((tlb_tag4_way_or[167..120] == ierat_req0_epn[51..4]) & (tlb_tag4_way_or[115..112] == lit(3, width: 4)))
    _ierat_req0_tag4_epn_match_178 = ((tlb_tag4_way_or[167..124] == ierat_req0_epn[51..8]) & (tlb_tag4_way_or[115..112] == lit(5, width: 4)))
    _ierat_req0_tag4_epn_match_179 = ((_ierat_req0_tag4_epn_match_176 | _ierat_req0_tag4_epn_match_177) | _ierat_req0_tag4_epn_match_178)
    _ierat_req0_tag4_epn_match_180 = ((tlb_tag4_way_or[167..128] == ierat_req0_epn[51..12]) & (tlb_tag4_way_or[115..112] == lit(7, width: 4)))
    _ierat_req0_tag4_epn_match_181 = ((tlb_tag4_way_or[167..134] == ierat_req0_epn[51..18]) & (tlb_tag4_way_or[115..112] == lit(10, width: 4)))
    ierat_req0_tag4_epn_match <= ((_ierat_req0_tag4_epn_match_179 | _ierat_req0_tag4_epn_match_180) | _ierat_req0_tag4_epn_match_181)
    ierat_req1_tag4_thdid_match <= (reduce_or((tlb_tag4_way_or[111..108] & ierat_req1_thdid)) == lit(1, width: 1))
    ierat_req1_tag4_pid_match <= ((tlb_tag4_way_or[23..10] == ierat_req1_pid) | (reduce_or(tlb_tag4_way_or[23..10]) == lit(0, width: 1)))
    ierat_req1_tag4_as_match <= (tlb_tag4_way_or[26] == ierat_req1_as)
    ierat_req1_tag4_gs_match <= (tlb_tag4_way_or[27] == ierat_req1_gs)
    _ierat_req1_tag4_epn_match_182 = ((tlb_tag4_way_or[167..116] == ierat_req1_epn) & (tlb_tag4_way_or[115..112] == lit(1, width: 4)))
    _ierat_req1_tag4_epn_match_183 = ((tlb_tag4_way_or[167..120] == ierat_req1_epn[51..4]) & (tlb_tag4_way_or[115..112] == lit(3, width: 4)))
    _ierat_req1_tag4_epn_match_184 = ((tlb_tag4_way_or[167..124] == ierat_req1_epn[51..8]) & (tlb_tag4_way_or[115..112] == lit(5, width: 4)))
    _ierat_req1_tag4_epn_match_185 = ((_ierat_req1_tag4_epn_match_182 | _ierat_req1_tag4_epn_match_183) | _ierat_req1_tag4_epn_match_184)
    _ierat_req1_tag4_epn_match_186 = ((tlb_tag4_way_or[167..128] == ierat_req1_epn[51..12]) & (tlb_tag4_way_or[115..112] == lit(7, width: 4)))
    _ierat_req1_tag4_epn_match_187 = ((tlb_tag4_way_or[167..134] == ierat_req1_epn[51..18]) & (tlb_tag4_way_or[115..112] == lit(10, width: 4)))
    ierat_req1_tag4_epn_match <= ((_ierat_req1_tag4_epn_match_185 | _ierat_req1_tag4_epn_match_186) | _ierat_req1_tag4_epn_match_187)
    ierat_req2_tag4_thdid_match <= (reduce_or((tlb_tag4_way_or[111..108] & ierat_req2_thdid)) == lit(1, width: 1))
    ierat_req2_tag4_pid_match <= ((tlb_tag4_way_or[23..10] == ierat_req2_pid) | (reduce_or(tlb_tag4_way_or[23..10]) == lit(0, width: 1)))
    ierat_req2_tag4_as_match <= (tlb_tag4_way_or[26] == ierat_req2_as)
    ierat_req2_tag4_gs_match <= (tlb_tag4_way_or[27] == ierat_req2_gs)
    _ierat_req2_tag4_epn_match_188 = ((tlb_tag4_way_or[167..116] == ierat_req2_epn) & (tlb_tag4_way_or[115..112] == lit(1, width: 4)))
    _ierat_req2_tag4_epn_match_189 = ((tlb_tag4_way_or[167..120] == ierat_req2_epn[51..4]) & (tlb_tag4_way_or[115..112] == lit(3, width: 4)))
    _ierat_req2_tag4_epn_match_190 = ((tlb_tag4_way_or[167..124] == ierat_req2_epn[51..8]) & (tlb_tag4_way_or[115..112] == lit(5, width: 4)))
    _ierat_req2_tag4_epn_match_191 = ((_ierat_req2_tag4_epn_match_188 | _ierat_req2_tag4_epn_match_189) | _ierat_req2_tag4_epn_match_190)
    _ierat_req2_tag4_epn_match_192 = ((tlb_tag4_way_or[167..128] == ierat_req2_epn[51..12]) & (tlb_tag4_way_or[115..112] == lit(7, width: 4)))
    _ierat_req2_tag4_epn_match_193 = ((tlb_tag4_way_or[167..134] == ierat_req2_epn[51..18]) & (tlb_tag4_way_or[115..112] == lit(10, width: 4)))
    ierat_req2_tag4_epn_match <= ((_ierat_req2_tag4_epn_match_191 | _ierat_req2_tag4_epn_match_192) | _ierat_req2_tag4_epn_match_193)
    ierat_req3_tag4_thdid_match <= (reduce_or((tlb_tag4_way_or[111..108] & ierat_req3_thdid)) == lit(1, width: 1))
    ierat_req3_tag4_pid_match <= ((tlb_tag4_way_or[23..10] == ierat_req3_pid) | (reduce_or(tlb_tag4_way_or[23..10]) == lit(0, width: 1)))
    ierat_req3_tag4_as_match <= (tlb_tag4_way_or[26] == ierat_req3_as)
    ierat_req3_tag4_gs_match <= (tlb_tag4_way_or[27] == ierat_req3_gs)
    _ierat_req3_tag4_epn_match_194 = ((tlb_tag4_way_or[167..116] == ierat_req3_epn) & (tlb_tag4_way_or[115..112] == lit(1, width: 4)))
    _ierat_req3_tag4_epn_match_195 = ((tlb_tag4_way_or[167..120] == ierat_req3_epn[51..4]) & (tlb_tag4_way_or[115..112] == lit(3, width: 4)))
    _ierat_req3_tag4_epn_match_196 = ((tlb_tag4_way_or[167..124] == ierat_req3_epn[51..8]) & (tlb_tag4_way_or[115..112] == lit(5, width: 4)))
    _ierat_req3_tag4_epn_match_197 = ((_ierat_req3_tag4_epn_match_194 | _ierat_req3_tag4_epn_match_195) | _ierat_req3_tag4_epn_match_196)
    _ierat_req3_tag4_epn_match_198 = ((tlb_tag4_way_or[167..128] == ierat_req3_epn[51..12]) & (tlb_tag4_way_or[115..112] == lit(7, width: 4)))
    _ierat_req3_tag4_epn_match_199 = ((tlb_tag4_way_or[167..134] == ierat_req3_epn[51..18]) & (tlb_tag4_way_or[115..112] == lit(10, width: 4)))
    ierat_req3_tag4_epn_match <= ((_ierat_req3_tag4_epn_match_197 | _ierat_req3_tag4_epn_match_198) | _ierat_req3_tag4_epn_match_199)
    ierat_iu4_tag4_thdid_match <= (reduce_or((tlb_tag4_way_or[111..108] & ierat_iu4_thdid)) == lit(1, width: 1))
    ierat_iu4_tag4_lpid_match <= ((tlb_tag4_way_or[101..94] == lpidr) | (reduce_or(tlb_tag4_way_or[101..94]) == lit(0, width: 1)))
    ierat_iu4_tag4_pid_match <= ((tlb_tag4_way_or[23..10] == ierat_iu4_pid) | (reduce_or(tlb_tag4_way_or[23..10]) == lit(0, width: 1)))
    ierat_iu4_tag4_as_match <= (tlb_tag4_way_or[26] == ierat_iu4_as)
    ierat_iu4_tag4_gs_match <= (tlb_tag4_way_or[27] == ierat_iu4_gs)
    _ierat_iu4_tag4_epn_match_200 = ((tlb_tag4_way_or[167..116] == ierat_iu4_epn) & (tlb_tag4_way_or[115..112] == lit(1, width: 4)))
    _ierat_iu4_tag4_epn_match_201 = ((tlb_tag4_way_or[167..120] == ierat_iu4_epn[51..4]) & (tlb_tag4_way_or[115..112] == lit(3, width: 4)))
    _ierat_iu4_tag4_epn_match_202 = ((tlb_tag4_way_or[167..124] == ierat_iu4_epn[51..8]) & (tlb_tag4_way_or[115..112] == lit(5, width: 4)))
    _ierat_iu4_tag4_epn_match_203 = ((_ierat_iu4_tag4_epn_match_200 | _ierat_iu4_tag4_epn_match_201) | _ierat_iu4_tag4_epn_match_202)
    _ierat_iu4_tag4_epn_match_204 = ((tlb_tag4_way_or[167..128] == ierat_iu4_epn[51..12]) & (tlb_tag4_way_or[115..112] == lit(7, width: 4)))
    _ierat_iu4_tag4_epn_match_205 = ((tlb_tag4_way_or[167..134] == ierat_iu4_epn[51..18]) & (tlb_tag4_way_or[115..112] == lit(10, width: 4)))
    ierat_iu4_tag4_epn_match <= ((_ierat_iu4_tag4_epn_match_203 | _ierat_iu4_tag4_epn_match_204) | _ierat_iu4_tag4_epn_match_205)
    derat_req0_tag4_thdid_match <= (reduce_or((tlb_tag4_way_or[111..108] & derat_req0_thdid)) == lit(1, width: 1))
    derat_req0_tag4_lpid_match <= ((tlb_tag4_way_or[101..94] == derat_req0_lpid) | (reduce_or(tlb_tag4_way_or[101..94]) == lit(0, width: 1)))
    derat_req0_tag4_pid_match <= ((tlb_tag4_way_or[23..10] == derat_req0_pid) | (reduce_or(tlb_tag4_way_or[23..10]) == lit(0, width: 1)))
    derat_req0_tag4_as_match <= (tlb_tag4_way_or[26] == derat_req0_as)
    derat_req0_tag4_gs_match <= (tlb_tag4_way_or[27] == derat_req0_gs)
    _derat_req0_tag4_epn_match_206 = ((tlb_tag4_way_or[167..116] == derat_req0_epn) & (tlb_tag4_way_or[115..112] == lit(1, width: 4)))
    _derat_req0_tag4_epn_match_207 = ((tlb_tag4_way_or[167..120] == derat_req0_epn[51..4]) & (tlb_tag4_way_or[115..112] == lit(3, width: 4)))
    _derat_req0_tag4_epn_match_208 = ((tlb_tag4_way_or[167..124] == derat_req0_epn[51..8]) & (tlb_tag4_way_or[115..112] == lit(5, width: 4)))
    _derat_req0_tag4_epn_match_209 = ((_derat_req0_tag4_epn_match_206 | _derat_req0_tag4_epn_match_207) | _derat_req0_tag4_epn_match_208)
    _derat_req0_tag4_epn_match_210 = ((tlb_tag4_way_or[167..128] == derat_req0_epn[51..12]) & (tlb_tag4_way_or[115..112] == lit(7, width: 4)))
    _derat_req0_tag4_epn_match_211 = ((tlb_tag4_way_or[167..134] == derat_req0_epn[51..18]) & (tlb_tag4_way_or[115..112] == lit(10, width: 4)))
    derat_req0_tag4_epn_match <= ((_derat_req0_tag4_epn_match_209 | _derat_req0_tag4_epn_match_210) | _derat_req0_tag4_epn_match_211)
    derat_req1_tag4_thdid_match <= (reduce_or((tlb_tag4_way_or[111..108] & derat_req1_thdid)) == lit(1, width: 1))
    derat_req1_tag4_lpid_match <= ((tlb_tag4_way_or[101..94] == derat_req1_lpid) | (reduce_or(tlb_tag4_way_or[101..94]) == lit(0, width: 1)))
    derat_req1_tag4_pid_match <= ((tlb_tag4_way_or[23..10] == derat_req1_pid) | (reduce_or(tlb_tag4_way_or[23..10]) == lit(0, width: 1)))
    derat_req1_tag4_as_match <= (tlb_tag4_way_or[26] == derat_req1_as)
    derat_req1_tag4_gs_match <= (tlb_tag4_way_or[27] == derat_req1_gs)
    _derat_req1_tag4_epn_match_212 = ((tlb_tag4_way_or[167..116] == derat_req1_epn) & (tlb_tag4_way_or[115..112] == lit(1, width: 4)))
    _derat_req1_tag4_epn_match_213 = ((tlb_tag4_way_or[167..120] == derat_req1_epn[51..4]) & (tlb_tag4_way_or[115..112] == lit(3, width: 4)))
    _derat_req1_tag4_epn_match_214 = ((tlb_tag4_way_or[167..124] == derat_req1_epn[51..8]) & (tlb_tag4_way_or[115..112] == lit(5, width: 4)))
    _derat_req1_tag4_epn_match_215 = ((_derat_req1_tag4_epn_match_212 | _derat_req1_tag4_epn_match_213) | _derat_req1_tag4_epn_match_214)
    _derat_req1_tag4_epn_match_216 = ((tlb_tag4_way_or[167..128] == derat_req1_epn[51..12]) & (tlb_tag4_way_or[115..112] == lit(7, width: 4)))
    _derat_req1_tag4_epn_match_217 = ((tlb_tag4_way_or[167..134] == derat_req1_epn[51..18]) & (tlb_tag4_way_or[115..112] == lit(10, width: 4)))
    derat_req1_tag4_epn_match <= ((_derat_req1_tag4_epn_match_215 | _derat_req1_tag4_epn_match_216) | _derat_req1_tag4_epn_match_217)
    derat_req2_tag4_thdid_match <= (reduce_or((tlb_tag4_way_or[111..108] & derat_req2_thdid)) == lit(1, width: 1))
    derat_req2_tag4_lpid_match <= ((tlb_tag4_way_or[101..94] == derat_req2_lpid) | (reduce_or(tlb_tag4_way_or[101..94]) == lit(0, width: 1)))
    derat_req2_tag4_pid_match <= ((tlb_tag4_way_or[23..10] == derat_req2_pid) | (reduce_or(tlb_tag4_way_or[23..10]) == lit(0, width: 1)))
    derat_req2_tag4_as_match <= (tlb_tag4_way_or[26] == derat_req2_as)
    derat_req2_tag4_gs_match <= (tlb_tag4_way_or[27] == derat_req2_gs)
    _derat_req2_tag4_epn_match_218 = ((tlb_tag4_way_or[167..116] == derat_req2_epn) & (tlb_tag4_way_or[115..112] == lit(1, width: 4)))
    _derat_req2_tag4_epn_match_219 = ((tlb_tag4_way_or[167..120] == derat_req2_epn[51..4]) & (tlb_tag4_way_or[115..112] == lit(3, width: 4)))
    _derat_req2_tag4_epn_match_220 = ((tlb_tag4_way_or[167..124] == derat_req2_epn[51..8]) & (tlb_tag4_way_or[115..112] == lit(5, width: 4)))
    _derat_req2_tag4_epn_match_221 = ((_derat_req2_tag4_epn_match_218 | _derat_req2_tag4_epn_match_219) | _derat_req2_tag4_epn_match_220)
    _derat_req2_tag4_epn_match_222 = ((tlb_tag4_way_or[167..128] == derat_req2_epn[51..12]) & (tlb_tag4_way_or[115..112] == lit(7, width: 4)))
    _derat_req2_tag4_epn_match_223 = ((tlb_tag4_way_or[167..134] == derat_req2_epn[51..18]) & (tlb_tag4_way_or[115..112] == lit(10, width: 4)))
    derat_req2_tag4_epn_match <= ((_derat_req2_tag4_epn_match_221 | _derat_req2_tag4_epn_match_222) | _derat_req2_tag4_epn_match_223)
    derat_req3_tag4_thdid_match <= (reduce_or((tlb_tag4_way_or[111..108] & derat_req3_thdid)) == lit(1, width: 1))
    derat_req3_tag4_lpid_match <= ((tlb_tag4_way_or[101..94] == derat_req3_lpid) | (reduce_or(tlb_tag4_way_or[101..94]) == lit(0, width: 1)))
    derat_req3_tag4_pid_match <= ((tlb_tag4_way_or[23..10] == derat_req3_pid) | (reduce_or(tlb_tag4_way_or[23..10]) == lit(0, width: 1)))
    derat_req3_tag4_as_match <= (tlb_tag4_way_or[26] == derat_req3_as)
    derat_req3_tag4_gs_match <= (tlb_tag4_way_or[27] == derat_req3_gs)
    _derat_req3_tag4_epn_match_224 = ((tlb_tag4_way_or[167..116] == derat_req3_epn) & (tlb_tag4_way_or[115..112] == lit(1, width: 4)))
    _derat_req3_tag4_epn_match_225 = ((tlb_tag4_way_or[167..120] == derat_req3_epn[51..4]) & (tlb_tag4_way_or[115..112] == lit(3, width: 4)))
    _derat_req3_tag4_epn_match_226 = ((tlb_tag4_way_or[167..124] == derat_req3_epn[51..8]) & (tlb_tag4_way_or[115..112] == lit(5, width: 4)))
    _derat_req3_tag4_epn_match_227 = ((_derat_req3_tag4_epn_match_224 | _derat_req3_tag4_epn_match_225) | _derat_req3_tag4_epn_match_226)
    _derat_req3_tag4_epn_match_228 = ((tlb_tag4_way_or[167..128] == derat_req3_epn[51..12]) & (tlb_tag4_way_or[115..112] == lit(7, width: 4)))
    _derat_req3_tag4_epn_match_229 = ((tlb_tag4_way_or[167..134] == derat_req3_epn[51..18]) & (tlb_tag4_way_or[115..112] == lit(10, width: 4)))
    derat_req3_tag4_epn_match <= ((_derat_req3_tag4_epn_match_227 | _derat_req3_tag4_epn_match_228) | _derat_req3_tag4_epn_match_229)
    derat_ex5_tag4_thdid_match <= (reduce_or((tlb_tag4_way_or[111..108] & derat_ex5_thdid)) == lit(1, width: 1))
    derat_ex5_tag4_lpid_match <= ((tlb_tag4_way_or[101..94] == derat_ex5_lpid) | (reduce_or(tlb_tag4_way_or[101..94]) == lit(0, width: 1)))
    derat_ex5_tag4_pid_match <= ((tlb_tag4_way_or[23..10] == derat_ex5_pid) | (reduce_or(tlb_tag4_way_or[23..10]) == lit(0, width: 1)))
    derat_ex5_tag4_as_match <= (tlb_tag4_way_or[26] == derat_ex5_as)
    derat_ex5_tag4_gs_match <= (tlb_tag4_way_or[27] == derat_ex5_gs)
    _derat_ex5_tag4_epn_match_230 = ((tlb_tag4_way_or[167..116] == derat_ex5_epn) & (tlb_tag4_way_or[115..112] == lit(1, width: 4)))
    _derat_ex5_tag4_epn_match_231 = ((tlb_tag4_way_or[167..120] == derat_ex5_epn[51..4]) & (tlb_tag4_way_or[115..112] == lit(3, width: 4)))
    _derat_ex5_tag4_epn_match_232 = ((tlb_tag4_way_or[167..124] == derat_ex5_epn[51..8]) & (tlb_tag4_way_or[115..112] == lit(5, width: 4)))
    _derat_ex5_tag4_epn_match_233 = ((_derat_ex5_tag4_epn_match_230 | _derat_ex5_tag4_epn_match_231) | _derat_ex5_tag4_epn_match_232)
    _derat_ex5_tag4_epn_match_234 = ((tlb_tag4_way_or[167..128] == derat_ex5_epn[51..12]) & (tlb_tag4_way_or[115..112] == lit(7, width: 4)))
    _derat_ex5_tag4_epn_match_235 = ((tlb_tag4_way_or[167..134] == derat_ex5_epn[51..18]) & (tlb_tag4_way_or[115..112] == lit(10, width: 4)))
    derat_ex5_tag4_epn_match <= ((_derat_ex5_tag4_epn_match_233 | _derat_ex5_tag4_epn_match_234) | _derat_ex5_tag4_epn_match_235)
    _ierat_tag4_dup_thdid_236 = (((tlb_erat_dup_d_21_21.replicate(4) & ierat_req0_thdid) & (~tlb_tag4_q[16]).replicate(4)) | ((tlb_erat_dup_d_20_20.replicate(4) & ierat_req1_thdid) & (~tlb_tag4_q[16]).replicate(4)))
    _ierat_tag4_dup_thdid_237 = (_ierat_tag4_dup_thdid_236 | ((tlb_erat_dup_d_19_19.replicate(4) & ierat_req2_thdid) & (~tlb_tag4_q[16]).replicate(4)))
    ierat_tag4_dup_thdid <= (_ierat_tag4_dup_thdid_237 | ((tlb_erat_dup_d_18_18.replicate(4) & ierat_req3_thdid) & (~tlb_tag4_q[16]).replicate(4)))
    _derat_tag4_dup_thdid_238 = (((tlb_erat_dup_d_11_11.replicate(4) & derat_req0_thdid) & (~tlb_tag4_q[16]).replicate(4)) | ((tlb_erat_dup_d_10_10.replicate(4) & derat_req1_thdid) & (~tlb_tag4_q[16]).replicate(4)))
    _derat_tag4_dup_thdid_239 = (_derat_tag4_dup_thdid_238 | ((tlb_erat_dup_d_9_9.replicate(4) & derat_req2_thdid) & (~tlb_tag4_q[16]).replicate(4)))
    derat_tag4_dup_thdid <= (_derat_tag4_dup_thdid_239 | ((tlb_erat_dup_d_8_8.replicate(4) & derat_req3_thdid) & (~tlb_tag4_q[16]).replicate(4)))
    _derat_tag4_dup_emq_240 = (((tlb_erat_dup_d_11_11.replicate(4) & derat_req0_emq) & (~tlb_tag4_q[16]).replicate(4)) | ((tlb_erat_dup_d_10_10.replicate(4) & derat_req1_emq) & (~tlb_tag4_q[16]).replicate(4)))
    _derat_tag4_dup_emq_241 = (_derat_tag4_dup_emq_240 | ((tlb_erat_dup_d_9_9.replicate(4) & derat_req2_emq) & (~tlb_tag4_q[16]).replicate(4)))
    derat_tag4_dup_emq <= (_derat_tag4_dup_emq_241 | ((tlb_erat_dup_d_8_8.replicate(4) & derat_req3_emq) & (~tlb_tag4_q[16]).replicate(4)))
    tlb_tag4_epcr_dgtmi <= reduce_or((tlb_tag4_q[47..46] & xu_mm_epcr_dgtmi))
    _tlb_tag4_size_not_supp_242 = (((tlb_tag4_q[43..40] == lit(1, width: 4)) | (tlb_tag4_q[43..40] == lit(3, width: 4))) | (tlb_tag4_q[43..40] == lit(5, width: 4)))
    _tlb_tag4_size_not_supp_243 = ((_tlb_tag4_size_not_supp_242 | (tlb_tag4_q[43..40] == lit(7, width: 4))) | (tlb_tag4_q[43..40] == lit(10, width: 4)))
    _tlb_tag4_size_not_supp_244 = (_tlb_tag4_size_not_supp_243 | ((tlb_tag4_q[43..40] == lit(9, width: 4)) & (tlb_tag4_q[23] == lit(1, width: 1))))
    tlb_tag4_size_not_supp <= (~_tlb_tag4_size_not_supp_244)
    eratmiss_done_d <= (tlb_erat_val_q[9..8] | tlb_erat_val_q[4..3])
    _tlb_miss_d_245 = ((_tlb_tag4_erat_data_cap_171 & (tlb_tag4_q[12] == lit(1, width: 1))) & (reduce_or(tlb_tag4_wayhit_q[4..1]) == lit(0, width: 1)))
    _tlb_miss_d_246 = ((_tlb_miss_d_245 & (tlb_tag4_q[4] == lit(1, width: 1))) & (reduce_or(tag4_parerr_q) == lit(0, width: 1)))
    tlb_miss_d <= mux(_tlb_miss_d_246, tlb_tag4_q[47..46], lit(0, width: 2))
    _tlb_inelig_d_247 = (((tlb_tag4_q[32] == lit(1, width: 1)) & (tlb_tag4_q[55] == lit(1, width: 1))) & (lru_tag4_dataout_q[15..12] == lit(15, width: 4)))
    _tlb_inelig_d_248 = (((tlb_tag4_q[32] == lit(1, width: 1)) & (tlb_tag4_q[55] == lit(1, width: 1))) & (tlb_tag4_size_not_supp == lit(1, width: 1)))
    _tlb_inelig_d_249 = (((tlb_tag4_q[32] == lit(1, width: 1)) & (tlb_tag4_q[55] == lit(1, width: 1))) & (tlb_tag4_q[14] == lit(0, width: 1)))
    _tlb_inelig_d_250 = (((_tlb_inelig_d_247 & (lru_tag4_dataout_q[7..4] == lit(15, width: 4))) | _tlb_inelig_d_248) | _tlb_inelig_d_249)
    tlb_inelig_d <= mux(_tlb_inelig_d_250, tlb_tag4_q[47..46], lit(0, width: 2))
    _lrat_miss_d_251 = ((_lru_write_d_126 | (tlb_tag4_q[17..16] == lit(3, width: 2))) & (tlb_tag4_q[33] == lit(1, width: 1)))
    _lrat_miss_d_252 = ((_lrat_miss_d_251 & (tlb_tag4_q[50] == lit(1, width: 1))) & (tlb_tag4_q[51] == lit(0, width: 1)))
    _lrat_miss_d_253 = ((_lrat_miss_d_252 & (tlb_tag4_epcr_dgtmi == lit(0, width: 1))) & (mmucfg_lrat == lit(1, width: 1)))
    _lrat_miss_d_254 = ((_lrat_miss_d_253 & (tlb_tag4_q[55] == lit(1, width: 1))) & (lrat_tag4_hit_status != lit(12, width: 4)))
    _lrat_miss_d_255 = (((tlb_tag4_q[32] == lit(1, width: 1)) & (tlb_tag4_q[50] == lit(1, width: 1))) & (mmucfg_lrat == lit(1, width: 1)))
    _lrat_miss_d_256 = ((_lrat_miss_d_255 & (tlb_tag4_q[55] == lit(1, width: 1))) & (lrat_tag4_hit_status != lit(12, width: 4)))
    _lrat_miss_d_257 = ((_lrat_miss_d_256 & (tlb_tag4_q[17..16] == lit(2, width: 2))) & (tlb_tag4_q[14] == lit(1, width: 1)))
    lrat_miss_d <= mux(_lrat_miss_d_254, (tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush)), mux(_lrat_miss_d_257, tlb_tag4_q[47..46], lit(0, width: 2)))
    _pt_fault_d_258 = (((tlb_tag4_q[32] == lit(1, width: 1)) & (tlb_tag4_q[55] == lit(0, width: 1))) & (tlb_tag4_q[17..16] == lit(2, width: 2)))
    pt_fault_d <= mux((_pt_fault_d_258 & (tlb_tag4_q[14] == lit(1, width: 1))), tlb_tag4_q[47..46], lit(0, width: 2))
    _hv_priv_d_259 = (((tlb_tag4_q[33] == lit(1, width: 1)) & (tlb_tag4_q[50] == lit(1, width: 1))) & (tlb_tag4_q[51] == lit(0, width: 1)))
    _hv_priv_d_260 = ((_hv_priv_d_259 & (tlb0cfg_gtwe == lit(0, width: 1))) | (_hv_priv_d_259 & (mmucfg_lrat == lit(0, width: 1))))
    _hv_priv_d_261 = ((tlb_tag4_q[17..16] == lit(1, width: 2)) & (reduce_or((tlb_tag4_q[47..46] & tlb_resv_match_vec)) == lit(1, width: 1)))
    _hv_priv_d_262 = (((tlb_tag4_q[17..16] == lit(0, width: 2)) | (tlb_tag4_q[17..16] == lit(3, width: 2))) | _hv_priv_d_261)
    _hv_priv_d_263 = ((lru_tag4_dataout_q[15] == lit(1, width: 1)) & (lru_tag4_dataout_q[11..10] == lit(0, width: 2)))
    _hv_priv_d_264 = ((lru_tag4_dataout_q[14] == lit(1, width: 1)) & (lru_tag4_dataout_q[11..10] == lit(1, width: 2)))
    _hv_priv_d_265 = ((_hv_priv_d_263 & (lru_tag4_dataout_q[7] == lit(1, width: 1))) | (_hv_priv_d_264 & (lru_tag4_dataout_q[6] == lit(1, width: 1))))
    _hv_priv_d_266 = (((lru_tag4_dataout_q[13] == lit(1, width: 1)) & (lru_tag4_dataout_q[11] == lit(1, width: 1))) & (lru_tag4_dataout_q[9] == lit(0, width: 1)))
    _hv_priv_d_267 = (((lru_tag4_dataout_q[12] == lit(1, width: 1)) & (lru_tag4_dataout_q[11] == lit(1, width: 1))) & (lru_tag4_dataout_q[9] == lit(1, width: 1)))
    _hv_priv_d_268 = ((_hv_priv_d_265 | (_hv_priv_d_266 & (lru_tag4_dataout_q[5] == lit(1, width: 1)))) | (_hv_priv_d_267 & (lru_tag4_dataout_q[4] == lit(1, width: 1))))
    _hv_priv_d_269 = (_hv_priv_d_260 | (((_hv_priv_d_259 & (tlb_tag4_q[18] == lit(1, width: 1))) & _hv_priv_d_262) & _hv_priv_d_268))
    _hv_priv_d_270 = (((_hv_priv_d_259 & (tlb_tag4_q[18] == lit(1, width: 1))) & _hv_priv_d_262) & (tlb_tag4_q[54] == lit(1, width: 1)))
    _hv_priv_d_271 = ((_hv_priv_d_259 & (tlb_tag4_q[18] == lit(0, width: 1))) & (tlb_tag4_q[17..16] != lit(2, width: 2)))
    hv_priv_d <= mux(((_hv_priv_d_269 | _hv_priv_d_270) | _hv_priv_d_271), (tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush)), lit(0, width: 2))
    esr_pt_d <= ((pt_fault_d | lrat_miss_d) & tlb_tag4_q[32].replicate(2))
    esr_data_d <= ((((tlb_miss_d | pt_fault_d) | tlb_inelig_d) | lrat_miss_d) & tlb_tag4_q[39].replicate(2))
    esr_st_d <= (((((tlb_miss_d | pt_fault_d) | tlb_inelig_d) | lrat_miss_d) & tlb_tag4_q[39].replicate(2)) & tlb_tag4_q[52].replicate(2))
    esr_epid_d <= (((((tlb_miss_d | pt_fault_d) | tlb_inelig_d) | lrat_miss_d) & tlb_tag4_q[39].replicate(2)) & tlb_tag4_q[53].replicate(2))
    _cr0_eq_d_272 = ((tlb_tag4_q[36] == lit(1, width: 1)) | ((tlb_tag4_q[37] == lit(1, width: 1)) & (tlb_tag4_q[13] == lit(1, width: 1))))
    _cr0_eq_d_273 = (((_cr0_eq_d_272 & (tlb_tag4_wayhit_q[0] == lit(1, width: 1))) & (multihit == lit(0, width: 1))) & (reduce_or(tag4_parerr_q) == lit(0, width: 1)))
    cr0_eq_d <= mux(_cr0_eq_d_273, tlb_tag4_q[47..46], lit(0, width: 2))
    _cr0_eq_valid_d_274 = ((tlb_tag4_q[12] == lit(1, width: 1)) | ((tlb_tag4_wayhit_q[0] == lit(1, width: 1)) & (multihit == lit(0, width: 1))))
    cr0_eq_valid_d <= mux(((_cr0_eq_d_272 & _cr0_eq_valid_d_274) & (reduce_or(tag4_parerr_q) == lit(0, width: 1))), tlb_tag4_q[47..46], lit(0, width: 2))
    _tlb_multihit_err_d_275 = (((tlb_tag4_q[39..38] != lit(0, width: 2)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (tlb_tag4_q[4] == lit(1, width: 1)))
    _tlb_multihit_err_d_276 = ((_tlb_multihit_err_d_275 | (tlb_tag4_q[37..36] != lit(0, width: 2))) & (multihit == lit(1, width: 1)))
    _tlb_multihit_err_d_277 = (_tlb_multihit_err_d_276 & ((tlb_tag4_q[12] == lit(1, width: 1)) | (tlb_tag4_wayhit_q[0] == lit(1, width: 1))))
    tlb_multihit_err_d <= mux(_tlb_multihit_err_d_277, tlb_tag4_q[47..46], lit(0, width: 2))
    _tlb_par_err_d_278 = (((reduce_or(tag4_parerr_q[4..1]) & tlb_tag4_q[4]) & reduce_or(tlb_tag4_q[39..36])) | (((tag4_parerr_q[4] & tlb_tag4_q[34]) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])))
    _tlb_par_err_d_279 = (_tlb_par_err_d_278 | (((tag4_parerr_q[3] & tlb_tag4_q[34]) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]))
    _tlb_par_err_d_280 = (_tlb_par_err_d_279 | (((tag4_parerr_q[2] & tlb_tag4_q[34]) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])))
    _tlb_par_err_d_281 = (_tlb_par_err_d_280 | (((tag4_parerr_q[1] & tlb_tag4_q[34]) & tlb_tag4_q[20]) & tlb_tag4_q[19]))
    tlb_par_err_d <= (tlb_tag4_q[47..46] & _tlb_par_err_d_281.replicate(2))
    _lru_par_err_d_282 = ((tag4_parerr_q[0] & tlb_tag4_q[4]) & (reduce_or(tlb_tag4_q[39..36]) | tlb_tag4_q[34])).replicate(2)
    lru_par_err_d <= (tlb_tag4_q[47..46] & _lru_par_err_d_282)
    self.ECO107332_tlb_par_err_d <= (tlb_par_err_d & (~tlb_ctl_tag4_flush))
    self.ECO107332_lru_par_err_d <= (lru_par_err_d & (~tlb_ctl_tag4_flush))
    _tlb_tag4_tlbre_parerr_283 = ((((tag4_parerr_q[4] & tlb_tag4_q[34]) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])) | (((tag4_parerr_q[3] & tlb_tag4_q[34]) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]))
    _tlb_tag4_tlbre_parerr_284 = (_tlb_tag4_tlbre_parerr_283 | (((tag4_parerr_q[2] & tlb_tag4_q[34]) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])))
    _tlb_tag4_tlbre_parerr_285 = (_tlb_tag4_tlbre_parerr_284 | (((tag4_parerr_q[1] & tlb_tag4_q[34]) & tlb_tag4_q[20]) & tlb_tag4_q[19]))
    tlb_tag4_tlbre_parerr <= (_tlb_tag4_tlbre_parerr_285 | (tag4_parerr_q[0] & tlb_tag4_q[34]))
    mm_xu_ord_tlb_multihit <= mm_xu_ord_par_mhit_err_q[2]
    mm_xu_ord_tlb_par_err <= mm_xu_ord_par_mhit_err_q[1]
    mm_xu_ord_lru_par_err <= mm_xu_ord_par_mhit_err_q[0]
    _tlb_tag5_except_d_286 = (((((hv_priv_d | lrat_miss_d) | tlb_inelig_d) | pt_fault_d) | tlb_multihit_err_d) | tlb_par_err_d)
    tlb_tag5_except_d <= (_tlb_tag5_except_d_286 | lru_par_err_d)
    tlb_tag5_itag_d <= tlb_tag4_q[11..5]
    _tlb_tag5_emq_d_287 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (tlb_tag4_q[23] == lit(0, width: 1)))
    _tlb_tag5_emq_d_288 = ((_tlb_tag5_emq_d_287 & (tlb_tag4_wayhit_q[0] == lit(1, width: 1))) & (reduce_or(tag4_parerr_q) == lit(0, width: 1)))
    _tlb_tag5_emq_d_289 = ((_tlb_tag5_emq_d_288 & (multihit == lit(0, width: 1))) & (reduce_or((tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush))) == lit(1, width: 1)))
    _tlb_tag5_emq_d_290 = (((tlb_tag4_q[12] == lit(1, width: 1)) & (tlb_tag4_wayhit_q[0] == lit(0, width: 1))) | (reduce_or(tag4_parerr_q) == lit(1, width: 1)))
    _tlb_tag5_emq_d_291 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (_tlb_tag5_emq_d_290 | (multihit == lit(1, width: 1))))
    _tlb_tag5_emq_d_292 = (_tlb_tag5_emq_d_291 & (reduce_or((tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush))) == lit(1, width: 1)))
    _tlb_tag5_emq_d_293 = mux(((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))), tlb_tag4_q[3..0], lit(0, width: 4))
    tlb_tag5_emq_d <= mux(_tlb_tag5_emq_d_289, (tlb_tag4_q[3..0] | derat_tag4_dup_emq), mux(_tlb_tag5_emq_d_292, tlb_tag4_q[3..0], _tlb_tag5_emq_d_293))
    _tlb_isi_d_294 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (tlb_tag4_q[4] == lit(1, width: 1)))
    _tlb_isi_d_295 = ((_tlb_isi_d_294 & (reduce_or(tlb_tag4_wayhit_q[4..1]) == lit(0, width: 1))) & (tlb_tag4_q[12] == lit(1, width: 1)))
    tlb_isi_d <= mux(_tlb_isi_d_295, tlb_tag4_q[47..46], lit(0, width: 2))
    _tlb_dsi_d_296 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (tlb_tag4_q[4] == lit(1, width: 1)))
    _tlb_dsi_d_297 = ((_tlb_dsi_d_296 & (reduce_or(tlb_tag4_wayhit_q[4..1]) == lit(0, width: 1))) & (tlb_tag4_q[12] == lit(1, width: 1)))
    tlb_dsi_d <= mux(_tlb_dsi_d_297, tlb_tag4_q[47..46], lit(0, width: 2))
    tlb_cmp_ierat_dup_val <= tlb_erat_dup_q[21..15]
    tlb_cmp_derat_dup_val <= tlb_erat_dup_q[11..5]
    tlb_cmp_erat_dup_wait <= cat(tlb_erat_dup_q[16], tlb_erat_dup_q[6])
    mm_iu_ierat_rel_val <= tlb_erat_val_q[9..5]
    mm_iu_ierat_rel_data <= tlb_erat_rel_q
    mm_xu_derat_rel_val <= tlb_erat_val_q[4..0]
    mm_xu_derat_rel_data <= tlb_erat_rel_clone_q
    mm_xu_eratmiss_done <= eratmiss_done_q
    mm_xu_tlb_miss <= tlb_miss_q
    mm_xu_tlb_inelig <= tlb_inelig_q
    mm_xu_lrat_miss <= lrat_miss_q
    mm_xu_pt_fault <= pt_fault_q
    mm_xu_hv_priv <= hv_priv_q
    mm_xu_esr_pt <= esr_pt_q
    mm_xu_esr_data <= esr_data_q
    mm_xu_esr_epid <= esr_epid_q
    mm_xu_esr_st <= esr_st_q
    mm_xu_cr0_eq <= cr0_eq_q
    mm_xu_cr0_eq_valid <= cr0_eq_valid_q
    mm_xu_tlb_multihit_err <= tlb_multihit_err_q
    mm_xu_tlb_par_err <= tlb_par_err_q
    mm_xu_lru_par_err <= lru_par_err_q
    mm_xu_tlb_miss_ored <= reduce_or(tlb_miss_q)
    mm_xu_lrat_miss_ored <= reduce_or(lrat_miss_q)
    mm_xu_tlb_inelig_ored <= reduce_or(tlb_inelig_q)
    mm_xu_pt_fault_ored <= reduce_or(pt_fault_q)
    mm_xu_hv_priv_ored <= reduce_or(hv_priv_q)
    mm_xu_cr0_eq_ored <= reduce_or(cr0_eq_q)
    mm_xu_cr0_eq_valid_ored <= reduce_or(cr0_eq_valid_q)
    tlb_multihit_err_ored <= reduce_or(tlb_multihit_err_q)
    tlb_par_err_ored <= reduce_or(tlb_par_err_q)
    lru_par_err_ored <= reduce_or(lru_par_err_q)
    tlb_addr4 <= tlb_addr4_q
    tlb_tag5_except <= tlb_tag5_except_q
    tlb_tag4_itag <= tlb_tag4_q[11..5]
    tlb_tag5_itag <= tlb_tag5_itag_q
    tlb_tag5_emq <= tlb_tag5_emq_q
    tlb_tag4_esel <= tlb_tag4_q[21..19]
    tlb_tag4_wq <= tlb_tag4_q[17..16]
    tlb_tag4_is <= tlb_tag4_q[55..54]
    tlb_tag4_hes <= tlb_tag4_q[18]
    tlb_tag4_gs <= tlb_tag4_q[50]
    tlb_tag4_pr <= tlb_tag4_q[51]
    tlb_tag4_atsel <= tlb_tag4_q[22]
    tlb_tag4_pt <= tlb_tag4_q[14]
    tlb_tag4_endflag <= (tlb_tag4_q[12] & reduce_or(tlb_tag4_q[47..44]))
    tlb_tag4_nonspec <= tlb_tag4_q[4]
    lru_tag4_dataout <= lru_tag4_dataout_q
    tlb_tag4_cmp_hit <= tlb_tag4_wayhit_q[0]
    tlb_tag4_way_ind <= tlb_tag4_way_or[43]
    tlb_tag4_ptereload_sig <= (tlb_tag4_q[32] & reduce_or(tlb_tag4_q[47..44]))
    tlb_tag4_ptereload <= tlb_tag4_ptereload_sig
    tlb_tag4_parerr <= (reduce_or(tag4_parerr_q) & tlb_tag4_parerr_enab)
    _tlb_mas1_v_298 = mux(((tlb_tag4_q[34] == lit(1, width: 1)) & (tlb_tag4_q[20..19] == lit(3, width: 2))), lru_tag4_dataout_q[12], mux((tlb_tag4_q[37] == lit(1, width: 1)), tlb_tag4_wayhit_q[0], lit(0, width: 1)))
    _tlb_mas1_v_299 = mux(((tlb_tag4_q[34] == lit(1, width: 1)) & (tlb_tag4_q[20..19] == lit(2, width: 2))), lru_tag4_dataout_q[13], _tlb_mas1_v_298)
    _tlb_mas1_v_300 = mux(((tlb_tag4_q[34] == lit(1, width: 1)) & (tlb_tag4_q[20..19] == lit(1, width: 2))), lru_tag4_dataout_q[14], _tlb_mas1_v_299)
    tlb_mas1_v <= mux(((tlb_tag4_q[34] == lit(1, width: 1)) & (tlb_tag4_q[20..19] == lit(0, width: 2))), lru_tag4_dataout_q[15], _tlb_mas1_v_300)
    _tlb_mas1_iprot_301 = (((tlb_tag4_q[37] == lit(1, width: 1)) & (tlb_tag4_wayhit_q == lit(17, width: 5))) | ((tlb_tag4_q[34] == lit(1, width: 1)) & (tlb_tag4_q[20..19] == lit(0, width: 2))))
    _tlb_mas1_iprot_302 = (((tlb_tag4_q[37] == lit(1, width: 1)) & (tlb_tag4_wayhit_q == lit(9, width: 5))) | ((tlb_tag4_q[34] == lit(1, width: 1)) & (tlb_tag4_q[20..19] == lit(1, width: 2))))
    _tlb_mas1_iprot_303 = (((tlb_tag4_q[37] == lit(1, width: 1)) & (tlb_tag4_wayhit_q == lit(5, width: 5))) | ((tlb_tag4_q[34] == lit(1, width: 1)) & (tlb_tag4_q[20..19] == lit(2, width: 2))))
    _tlb_mas1_iprot_304 = (((tlb_tag4_q[37] == lit(1, width: 1)) & (tlb_tag4_wayhit_q == lit(3, width: 5))) | ((tlb_tag4_q[34] == lit(1, width: 1)) & (tlb_tag4_q[20..19] == lit(3, width: 2))))
    _tlb_mas1_iprot_305 = mux(_tlb_mas1_iprot_303, lru_tag4_dataout_q[5], mux(_tlb_mas1_iprot_304, lru_tag4_dataout_q[4], lit(0, width: 1)))
    tlb_mas1_iprot <= mux(_tlb_mas1_iprot_301, lru_tag4_dataout_q[7], mux(_tlb_mas1_iprot_302, lru_tag4_dataout_q[6], _tlb_mas1_iprot_305))
    _tlb_mas1_tid_306 = ((reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1)) & (((tlb_tag4_q[34] | tlb_tag4_q[33]) | tlb_tag4_q[32]) == lit(1, width: 1)))
    tlb_mas1_tid <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[23..10], tlb_tag4_way_or[23..10])
    tlb_mas1_tid_error <= tlb_tag4_q[69..56]
    tlb_mas1_ind <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[43], tlb_tag4_way_or[43])
    tlb_mas1_ts <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[26], tlb_tag4_way_or[26])
    tlb_mas1_ts_error <= tlb_tag4_q[49]
    tlb_mas1_tsize <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[115..112], tlb_tag4_way_or[115..112])
    tlb_mas2_epn_error <= tlb_tag4_q[121..70]
    tlb_mas2_wimge <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[38..34], tlb_tag4_way_or[38..34])
    tlb_mas3_rpnl <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[69..50], tlb_tag4_way_or[69..50])
    tlb_mas3_ubits <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[42..39], tlb_tag4_way_or[42..39])
    tlb_mas3_usxwr <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[33..28], tlb_tag4_way_or[33..28])
    tlb_mas7_rpnu <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[79..70], tlb_tag4_way_or[79..70])
    tlb_mas8_tgs <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[27], tlb_tag4_way_or[27])
    tlb_mas8_vf <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[44], tlb_tag4_way_or[44])
    tlb_mas8_tlpid <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[101..94], tlb_tag4_way_or[101..94])
    tlb_mmucr3_thdid <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[111..108], tlb_tag4_way_or[111..108])
    tlb_mmucr3_resvattr <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[45], tlb_tag4_way_or[45])
    tlb_mmucr3_wlc <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[47..46], tlb_tag4_way_or[47..46])
    tlb_mmucr3_class <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[107..106], tlb_tag4_way_or[107..106])
    tlb_mmucr3_extclass <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[105..104], tlb_tag4_way_or[105..104])
    tlb_mmucr3_rc <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[49..48], tlb_tag4_way_or[49..48])
    tlb_mmucr3_x <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[83], tlb_tag4_way_or[83])
    tlb_mmucr1_een <= cat(tlb_addr4_q, (tag4_parerr_q[2] | tag4_parerr_q[1]), (tag4_parerr_q[3] | tag4_parerr_q[1]))
    _tlb_mmucr1_we_307 = (((reduce_or(tag4_parerr_q) & reduce_or(tlb_tag4_q[39..36])) & (~tlb_tag4_q[32])) | tlb_tag4_tlbre_parerr)
    _tlb_mmucr1_we_308 = (_tlb_mmucr1_we_307 | (((multihit & tlb_tag4_wayhit_q[0]) & reduce_or(tlb_tag4_q[39..36])) & (~tlb_tag4_q[32])))
    _tlb_mmucr1_we_309 = (((_tlb_mmucr1_we_308 & tlb_tag4_q[4]) & self.ECO107332_orred_tag4_thdid_flushed) & xu_mm_xucr4_mmu_mchk_q)
    tlb_mmucr1_we <= (_tlb_mmucr1_we_309 & xu_mm_ccr2_notlb_b)
    self.ECO107332_orred_tag4_thdid_flushed <= reduce_or((tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush)))
    _tlb_mas_dtlb_error_310 = ((((tlb_tag4_q[39] & tlb_tag4_q[12]) & (~tlb_tag4_wayhit_q[0])) & tlb_tag4_q[4]) & ((~reduce_or(tag4_parerr_q)) | cswitch_q[1]))
    tlb_mas_dtlb_error <= (_tlb_mas_dtlb_error_310 & reduce_or((((msr_gs_q | msr_pr_q) | (~epcr_dmiuh_q)) & tlb_tag4_q[47..46])))
    _tlb_mas_itlb_error_311 = ((((tlb_tag4_q[38] & tlb_tag4_q[12]) & (~tlb_tag4_wayhit_q[0])) & tlb_tag4_q[4]) & ((~reduce_or(tag4_parerr_q)) | cswitch_q[1]))
    tlb_mas_itlb_error <= (_tlb_mas_itlb_error_311 & reduce_or((((msr_gs_q | msr_pr_q) | (~epcr_dmiuh_q)) & tlb_tag4_q[47..46])))
    tlb_mas_tlbsx_hit <= ((((tlb_tag4_q[37] & tlb_tag4_wayhit_q[0]) & (~multihit)) & tlb_tag4_hv_op) & ((~reduce_or(tag4_parerr_q)) | cswitch_q[2]))
    tlb_mas_tlbsx_miss <= ((((tlb_tag4_q[37] & tlb_tag4_q[12]) & (~tlb_tag4_wayhit_q[0])) & tlb_tag4_hv_op) & ((~reduce_or(tag4_parerr_q)) | cswitch_q[1]))
    tlb_mas_tlbre <= ((((tlb_tag4_q[34] & (~tlb_tag4_q[22])) & tlb_tag4_hv_op) & (~ex6_illeg_instr[1])) & ((~tlb_tag4_tlbre_parerr) | cswitch_q[0]))
    tlb_mas_thdid <= (tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush))
    _tlbwe_tag3_back_inv_enab_312 = ((lru_tag3_dataout_q[15] & (lru_tag3_dataout_q[7] | (~cswitch_q[7]))) & ((~tlb_tag3_q[55]) | (~cswitch_q[4])))
    _tlbwe_tag3_back_inv_enab_313 = ((lru_tag3_dataout_q[14] & (lru_tag3_dataout_q[6] | (~cswitch_q[7]))) & ((~tlb_tag3_q[55]) | (~cswitch_q[4])))
    _tlbwe_tag3_back_inv_enab_314 = ((((_tlbwe_tag3_back_inv_enab_312 & (~tlb_tag3_q[18])) & (~tlb_tag3_q[20])) & (~tlb_tag3_q[19])) | (((_tlbwe_tag3_back_inv_enab_313 & (~tlb_tag3_q[18])) & (~tlb_tag3_q[20])) & tlb_tag3_q[19]))
    _tlbwe_tag3_back_inv_enab_315 = ((lru_tag3_dataout_q[13] & (lru_tag3_dataout_q[5] | (~cswitch_q[7]))) & ((~tlb_tag3_q[55]) | (~cswitch_q[4])))
    _tlbwe_tag3_back_inv_enab_316 = (_tlbwe_tag3_back_inv_enab_314 | (((_tlbwe_tag3_back_inv_enab_315 & (~tlb_tag3_q[18])) & tlb_tag3_q[20]) & (~tlb_tag3_q[19])))
    _tlbwe_tag3_back_inv_enab_317 = ((lru_tag3_dataout_q[12] & (lru_tag3_dataout_q[4] | (~cswitch_q[7]))) & ((~tlb_tag3_q[55]) | (~cswitch_q[4])))
    _tlbwe_tag3_back_inv_enab_318 = (_tlbwe_tag3_back_inv_enab_316 | (((_tlbwe_tag3_back_inv_enab_317 & (~tlb_tag3_q[18])) & tlb_tag3_q[20]) & tlb_tag3_q[19]))
    _tlbwe_tag3_back_inv_enab_319 = ((((_tlbwe_tag3_back_inv_enab_312 & tlb_tag3_q[18]) & cswitch_q[6]) & (~lru_tag3_dataout_q[11])) & (~lru_tag3_dataout_q[10]))
    _tlbwe_tag3_back_inv_enab_320 = ((((_tlbwe_tag3_back_inv_enab_313 & tlb_tag3_q[18]) & cswitch_q[6]) & (~lru_tag3_dataout_q[11])) & lru_tag3_dataout_q[10])
    _tlbwe_tag3_back_inv_enab_321 = ((_tlbwe_tag3_back_inv_enab_318 | _tlbwe_tag3_back_inv_enab_319) | _tlbwe_tag3_back_inv_enab_320)
    _tlbwe_tag3_back_inv_enab_322 = ((((_tlbwe_tag3_back_inv_enab_315 & tlb_tag3_q[18]) & cswitch_q[6]) & lru_tag3_dataout_q[11]) & (~lru_tag3_dataout_q[9]))
    _tlbwe_tag3_back_inv_enab_323 = ((((_tlbwe_tag3_back_inv_enab_317 & tlb_tag3_q[18]) & cswitch_q[6]) & lru_tag3_dataout_q[11]) & lru_tag3_dataout_q[9])
    tlbwe_tag3_back_inv_enab <= ((_tlbwe_tag3_back_inv_enab_321 | _tlbwe_tag3_back_inv_enab_322) | _tlbwe_tag3_back_inv_enab_323)
    tlbwe_back_inv_valid <= (tlbwe_tag4_back_inv_q[0] & ((~tlb_tag4_way_rw_or[43]) | cswitch_q[3]))
    tlbwe_back_inv_thdid <= tlbwe_tag4_back_inv_q[2..1]
    tlbwe_back_inv_addr <= tlb_tag4_way_rw_or[167..116]
    tlbwe_back_inv_attr <= cat(
      lit(1, width: 1), lit(3, width: 3), tlb_tag4_way_rw_or[27], tlb_tag4_way_rw_or[26],
      tlb_tag4_way_rw_or[17..10], tlb_tag4_way_rw_or[115..112], tlbwe_tag4_back_inv_attr_q,
      tlb_tag4_way_rw_or[23..18], tlb_tag4_way_rw_or[101..94], tlb_tag4_way_rw_or[43]
    )
    lru_write <= (lru_write_q & (lru_update_clear_enab_q | (~reduce_or(tlb_tag5_except_q))).replicate(16))
    lru_wr_addr <= lru_wr_addr_q
    lru_datain <= lru_datain_q
    _tlb_htw_req_valid_324 = (((tlb_tag4_q[39..38] != lit(0, width: 2)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (tlb_tag4_q[23] == lit(1, width: 1)))
    _tlb_htw_req_valid_325 = ((_tlb_htw_req_valid_324 & (tlb_tag4_q[4] == lit(1, width: 1))) & (tlb_tag4_wayhit_q[0] == lit(1, width: 1)))
    tlb_htw_req_valid <= (_tlb_htw_req_valid_325 & (multihit == lit(0, width: 1)))
    tlb_htw_req_way <= tlb_tag4_way_or[83..0]
    tlb_cmp_perf_state <= cat(tlb_tag4_q[50], tlb_tag4_q[51])
    _tlb_cmp_perf_miss_direct_326 = (((reduce_or(tlb_tag4_q[47..44]) & reduce_or(tlb_tag4_q[39..38])) & (~tlb_tag4_q[32])) & (~tlb_tag4_q[23]))
    tlb_cmp_perf_miss_direct <= ((_tlb_cmp_perf_miss_direct_326 & (~tlb_tag4_wayhit_q[0])) & (tlb_tag3_q[23] | tlb_tag4_q[12]))
    tlb_cmp_perf_hit_direct <= ((_tlb_cmp_perf_miss_direct_326 & tlb_tag4_wayhit_q[0]) & (~multihit))
    _tlb_cmp_perf_hit_indirect_327 = (((reduce_or(tlb_tag4_q[47..44]) & reduce_or(tlb_tag4_q[39..38])) & (~tlb_tag4_q[32])) & tlb_tag4_q[23])
    tlb_cmp_perf_hit_indirect <= ((_tlb_cmp_perf_hit_indirect_327 & tlb_tag4_wayhit_q[0]) & (~multihit))
    tlb_cmp_perf_hit_first_page <= (((_tlb_cmp_perf_miss_direct_326 & tlb_tag4_wayhit_q[0]) & (~multihit)) & (tlb_tag4_q[21..19] == lit(1, width: 3)))
    tlb_cmp_perf_ptereload <= tlb_tag5_perf_q[1]
    tlb_cmp_perf_ptereload_noexcep <= (tlb_tag5_perf_q[1] & (~reduce_or(tlb_tag5_except_q)))
    tlb_cmp_perf_lrat_request <= tlb_tag5_perf_q[0]
    tlb_cmp_perf_lrat_miss <= reduce_or(lrat_miss_q)
    tlb_cmp_perf_pt_fault <= reduce_or(pt_fault_q)
    tlb_cmp_perf_pt_inelig <= reduce_or(tlb_inelig_q)
    tlb_cmp_dbg_tag4 <= tlb_tag4_q
    tlb_cmp_dbg_tag4_wayhit <= tlb_tag4_wayhit_q
    tlb_cmp_dbg_addr4 <= tlb_addr4_q
    tlb_cmp_dbg_tag4_way <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or, tlb_tag4_way_or)
    tlb_cmp_dbg_tag4_parerr <= tag4_parerr_q
    tlb_cmp_dbg_tag4_lru_dataout_q <= lru_tag4_dataout_q[15..4]
    tlb_cmp_dbg_tag5_lru_datain_q <= lru_datain_q[15..4]
    tlb_cmp_dbg_tag5_lru_write <= lru_write_q[15]
    _tlb_cmp_dbg_tag5_any_exception_328 = (((reduce_or(tlb_miss_q) | reduce_or(hv_priv_q)) | reduce_or(lrat_miss_q)) | reduce_or(pt_fault_q))
    tlb_cmp_dbg_tag5_any_exception <= (_tlb_cmp_dbg_tag5_any_exception_328 | reduce_or(tlb_inelig_q))
    tlb_cmp_dbg_tag5_except_type_q <= cat(
      reduce_or(hv_priv_q), reduce_or(lrat_miss_q), reduce_or(pt_fault_q), reduce_or(tlb_inelig_q)
    )
    tlb_cmp_dbg_tag5_erat_rel_val <= tlb_erat_val_q
    tlb_cmp_dbg_tag5_erat_rel_data <= tlb_erat_rel_q
    tlb_cmp_dbg_erat_dup_q <= tlb_erat_dup_q[21..2]
    tlb_cmp_dbg_addr_enable <= addr_enable
    tlb_cmp_dbg_pgsize_enable <= pgsize_enable
    tlb_cmp_dbg_class_enable <= class_enable
    tlb_cmp_dbg_extclass_enable <= extclass_enable
    tlb_cmp_dbg_state_enable <= state_enable
    tlb_cmp_dbg_thdid_enable <= thdid_enable
    tlb_cmp_dbg_pid_enable <= pid_enable
    tlb_cmp_dbg_lpid_enable <= lpid_enable
    tlb_cmp_dbg_ind_enable <= ind_enable
    tlb_cmp_dbg_iprot_enable <= iprot_enable
    tlb_cmp_dbg_way0_entry_v <= lru_tag3_dataout_q[15]
    tlb_cmp_dbg_way0_addr_match <= tlb_way0_addr_match
    tlb_cmp_dbg_way0_pgsize_match <= tlb_way0_pgsize_match
    tlb_cmp_dbg_way0_class_match <= tlb_way0_class_match
    tlb_cmp_dbg_way0_extclass_match <= tlb_way0_extclass_match
    tlb_cmp_dbg_way0_state_match <= tlb_way0_state_match
    tlb_cmp_dbg_way0_thdid_match <= tlb_way0_thdid_match
    tlb_cmp_dbg_way0_pid_match <= tlb_way0_pid_match
    tlb_cmp_dbg_way0_lpid_match <= tlb_way0_lpid_match
    tlb_cmp_dbg_way0_ind_match <= tlb_way0_ind_match
    tlb_cmp_dbg_way0_iprot_match <= tlb_way0_iprot_match
    tlb_cmp_dbg_way1_entry_v <= lru_tag3_dataout_q[14]
    tlb_cmp_dbg_way1_addr_match <= tlb_way1_addr_match
    tlb_cmp_dbg_way1_pgsize_match <= tlb_way1_pgsize_match
    tlb_cmp_dbg_way1_class_match <= tlb_way1_class_match
    tlb_cmp_dbg_way1_extclass_match <= tlb_way1_extclass_match
    tlb_cmp_dbg_way1_state_match <= tlb_way1_state_match
    tlb_cmp_dbg_way1_thdid_match <= tlb_way1_thdid_match
    tlb_cmp_dbg_way1_pid_match <= tlb_way1_pid_match
    tlb_cmp_dbg_way1_lpid_match <= tlb_way1_lpid_match
    tlb_cmp_dbg_way1_ind_match <= tlb_way1_ind_match
    tlb_cmp_dbg_way1_iprot_match <= tlb_way1_iprot_match
    tlb_cmp_dbg_way2_entry_v <= lru_tag3_dataout_q[13]
    tlb_cmp_dbg_way2_addr_match <= tlb_way2_addr_match
    tlb_cmp_dbg_way2_pgsize_match <= tlb_way2_pgsize_match
    tlb_cmp_dbg_way2_class_match <= tlb_way2_class_match
    tlb_cmp_dbg_way2_extclass_match <= tlb_way2_extclass_match
    tlb_cmp_dbg_way2_state_match <= tlb_way2_state_match
    tlb_cmp_dbg_way2_thdid_match <= tlb_way2_thdid_match
    tlb_cmp_dbg_way2_pid_match <= tlb_way2_pid_match
    tlb_cmp_dbg_way2_lpid_match <= tlb_way2_lpid_match
    tlb_cmp_dbg_way2_ind_match <= tlb_way2_ind_match
    tlb_cmp_dbg_way2_iprot_match <= tlb_way2_iprot_match
    tlb_cmp_dbg_way3_entry_v <= lru_tag3_dataout_q[12]
    tlb_cmp_dbg_way3_addr_match <= tlb_way3_addr_match
    tlb_cmp_dbg_way3_pgsize_match <= tlb_way3_pgsize_match
    tlb_cmp_dbg_way3_class_match <= tlb_way3_class_match
    tlb_cmp_dbg_way3_extclass_match <= tlb_way3_extclass_match
    tlb_cmp_dbg_way3_state_match <= tlb_way3_state_match
    tlb_cmp_dbg_way3_thdid_match <= tlb_way3_thdid_match
    tlb_cmp_dbg_way3_pid_match <= tlb_way3_pid_match
    tlb_cmp_dbg_way3_lpid_match <= tlb_way3_lpid_match
    tlb_cmp_dbg_way3_ind_match <= tlb_way3_ind_match
    tlb_cmp_dbg_way3_iprot_match <= tlb_way3_iprot_match
    _siv_0_329 = cat(
      tlb_way0_latch_scout[166..0], tlb_way1_latch_scout, tlb_way0_cmpmask_latch_scout,
      tlb_way1_cmpmask_latch_scout, tlb_way0_xbitmask_latch_scout, tlb_way1_xbitmask_latch_scout,
      tlb_tag3_cmpmask_latch_scout, tlb_tag3_clone1_latch_scout, tlb_tag4_way_latch_scout,
      tlb_tag4_way_rw_latch_scout, tlb_dataina_latch_scout, tlb_erat_rel_latch_scout,
      mmucr1_latch_scout, spare_a_latch_scout
    )
    siv_0 <= cat(_siv_0_329, ac_func_scan_in[2])
    _siv_1_330 = cat(
      tlb_way2_latch_scout[166..0], tlb_way3_latch_scout, tlb_way2_cmpmask_latch_scout,
      tlb_way3_cmpmask_latch_scout, tlb_way2_xbitmask_latch_scout, tlb_way3_xbitmask_latch_scout,
      tlb_tag3_clone2_latch_scout, tlb_tag3_cmpmask_clone_latch_scout, tlb_erat_rel_clone_latch_scout,
      tlb_tag4_way_clone_latch_scout, tlb_tag4_way_rw_clone_latch_scout, tlb_datainb_latch_scout,
      mmucr1_clone_latch_scout, spare_b_latch_scout
    )
    siv_1 <= cat(_siv_1_330, ac_func_scan_in[1])
    siv_2 <= cat(sov_2[458..0], ac_func_scan_in[0])
    matchline_comb0_addr_in <= tlb_tag3_clone1_q[121..70]
    matchline_comb0_comp_pgsize <= tlb_tag3_clone1_q[43..40]
    matchline_comb0_entry_size <= tlb_way0_q[115..112]
    matchline_comb0_entry_xbit <= tlb_way0_q[83]
    matchline_comb0_entry_epn <= tlb_way0_q[167..116]
    matchline_comb0_comp_class <= tlb_tag3_clone1_q[53..52]
    matchline_comb0_entry_class <= tlb_way0_q[107..106]
    matchline_comb0_entry_extclass <= tlb_way0_q[105..104]
    matchline_comb0_comp_state <= tlb_tag3_clone1_q[50..49]
    matchline_comb0_entry_gs <= tlb_way0_q[27]
    matchline_comb0_entry_ts <= tlb_way0_q[26]
    matchline_comb0_entry_thdid <= tlb_way0_q[111..108]
    matchline_comb0_comp_thdid <= tlb_tag3_clone1_q[47..44]
    matchline_comb0_entry_pid <= tlb_way0_q[23..10]
    matchline_comb0_comp_pid <= tlb_tag3_clone1_q[69..56]
    matchline_comb0_entry_lpid <= tlb_way0_q[101..94]
    matchline_comb0_comp_lpid <= tlb_tag3_clone1_q[31..24]
    matchline_comb0_entry_ind <= tlb_way0_q[43]
    matchline_comb0_entry_iprot <= lru_tag3_dataout_q[7]
    matchline_comb0_entry_v <= lru_tag3_dataout_q[15]
    matchline_comb0_comp_invalidate <= tlb_tag3_clone1_q[35]
    matchline_comb1_addr_in <= tlb_tag3_clone1_q[121..70]
    matchline_comb1_comp_pgsize <= tlb_tag3_clone1_q[43..40]
    matchline_comb1_entry_size <= tlb_way1_q[115..112]
    matchline_comb1_entry_xbit <= tlb_way1_q[83]
    matchline_comb1_entry_epn <= tlb_way1_q[167..116]
    matchline_comb1_comp_class <= tlb_tag3_clone1_q[53..52]
    matchline_comb1_entry_class <= tlb_way1_q[107..106]
    matchline_comb1_entry_extclass <= tlb_way1_q[105..104]
    matchline_comb1_comp_state <= tlb_tag3_clone1_q[50..49]
    matchline_comb1_entry_gs <= tlb_way1_q[27]
    matchline_comb1_entry_ts <= tlb_way1_q[26]
    matchline_comb1_entry_thdid <= tlb_way1_q[111..108]
    matchline_comb1_comp_thdid <= tlb_tag3_clone1_q[47..44]
    matchline_comb1_entry_pid <= tlb_way1_q[23..10]
    matchline_comb1_comp_pid <= tlb_tag3_clone1_q[69..56]
    matchline_comb1_entry_lpid <= tlb_way1_q[101..94]
    matchline_comb1_comp_lpid <= tlb_tag3_clone1_q[31..24]
    matchline_comb1_entry_ind <= tlb_way1_q[43]
    matchline_comb1_entry_iprot <= lru_tag3_dataout_q[6]
    matchline_comb1_entry_v <= lru_tag3_dataout_q[14]
    matchline_comb1_comp_invalidate <= tlb_tag3_clone1_q[35]
    matchline_comb2_addr_in <= tlb_tag3_clone2_q[121..70]
    matchline_comb2_comp_pgsize <= tlb_tag3_clone2_q[43..40]
    matchline_comb2_entry_size <= tlb_way2_q[115..112]
    matchline_comb2_entry_xbit <= tlb_way2_q[83]
    matchline_comb2_entry_epn <= tlb_way2_q[167..116]
    matchline_comb2_comp_class <= tlb_tag3_clone2_q[53..52]
    matchline_comb2_entry_class <= tlb_way2_q[107..106]
    matchline_comb2_entry_extclass <= tlb_way2_q[105..104]
    matchline_comb2_comp_state <= tlb_tag3_clone2_q[50..49]
    matchline_comb2_entry_gs <= tlb_way2_q[27]
    matchline_comb2_entry_ts <= tlb_way2_q[26]
    matchline_comb2_entry_thdid <= tlb_way2_q[111..108]
    matchline_comb2_comp_thdid <= tlb_tag3_clone2_q[47..44]
    matchline_comb2_entry_pid <= tlb_way2_q[23..10]
    matchline_comb2_comp_pid <= tlb_tag3_clone2_q[69..56]
    matchline_comb2_entry_lpid <= tlb_way2_q[101..94]
    matchline_comb2_comp_lpid <= tlb_tag3_clone2_q[31..24]
    matchline_comb2_entry_ind <= tlb_way2_q[43]
    matchline_comb2_entry_iprot <= lru_tag3_dataout_q[5]
    matchline_comb2_entry_v <= lru_tag3_dataout_q[13]
    matchline_comb2_comp_invalidate <= tlb_tag3_clone2_q[35]
    matchline_comb3_addr_in <= tlb_tag3_clone2_q[121..70]
    matchline_comb3_comp_pgsize <= tlb_tag3_clone2_q[43..40]
    matchline_comb3_entry_size <= tlb_way3_q[115..112]
    matchline_comb3_entry_xbit <= tlb_way3_q[83]
    matchline_comb3_entry_epn <= tlb_way3_q[167..116]
    matchline_comb3_comp_class <= tlb_tag3_clone2_q[53..52]
    matchline_comb3_entry_class <= tlb_way3_q[107..106]
    matchline_comb3_entry_extclass <= tlb_way3_q[105..104]
    matchline_comb3_comp_state <= tlb_tag3_clone2_q[50..49]
    matchline_comb3_entry_gs <= tlb_way3_q[27]
    matchline_comb3_entry_ts <= tlb_way3_q[26]
    matchline_comb3_entry_thdid <= tlb_way3_q[111..108]
    matchline_comb3_comp_thdid <= tlb_tag3_clone2_q[47..44]
    matchline_comb3_entry_pid <= tlb_way3_q[23..10]
    matchline_comb3_comp_pid <= tlb_tag3_clone2_q[69..56]
    matchline_comb3_entry_lpid <= tlb_way3_q[101..94]
    matchline_comb3_comp_lpid <= tlb_tag3_clone2_q[31..24]
    matchline_comb3_entry_ind <= tlb_way3_q[43]
    matchline_comb3_entry_iprot <= lru_tag3_dataout_q[4]
    matchline_comb3_entry_v <= lru_tag3_dataout_q[12]
    matchline_comb3_comp_invalidate <= tlb_tag3_clone2_q[35]
    tlb_direct_err_rpt_err_in <= cat(tlb_multihit_err_ored, tlb_par_err_ored, lru_par_err_ored)
    mm_pc_lru_par_err_ored <= tlb_direct_err_rpt_err_out[0]
    mm_pc_tlb_par_err_ored <= tlb_direct_err_rpt_err_out[1]
    mm_pc_tlb_multihit_err_ored <= tlb_direct_err_rpt_err_out[2]
    tlb_way0_latch_act <= tlb_delayed_act[4]
    tlb_way0_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way0_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way0_latch_scin <= cat(tlb_way0_latch_scout[166..0], tlb_way1_latch_scout[167])
    tlb_way0_q <= tlb_way0_latch_dout
    tlb_way1_latch_act <= tlb_delayed_act[4]
    tlb_way1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way1_latch_scin <= cat(tlb_way1_latch_scout[166..0], tlb_way0_cmpmask_latch_scout[4])
    tlb_way1_q <= tlb_way1_latch_dout
    tlb_way2_latch_act <= tlb_delayed_act[3]
    tlb_way2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way2_latch_scin <= cat(tlb_way2_latch_scout[166..0], tlb_way3_latch_scout[167])
    tlb_way2_q <= tlb_way2_latch_dout
    tlb_way3_latch_act <= tlb_delayed_act[3]
    tlb_way3_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way3_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way3_latch_scin <= cat(tlb_way3_latch_scout[166..0], tlb_way2_cmpmask_latch_scout[4])
    tlb_way3_q <= tlb_way3_latch_dout
    tlb_tag3_latch_act <= tlb_delayed_act[7]
    tlb_tag3_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag3_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag3_latch_scin <= siv_2[459..338]
    tlb_tag3_q <= tlb_tag3_latch_dout
    tlb_tag3_clone1_latch_act <= tlb_delayed_act[4]
    tlb_tag3_clone1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag3_clone1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag3_clone1_latch_scin <= cat(tlb_tag3_clone1_latch_scout[120..0], tlb_tag4_way_latch_scout[167])
    tlb_tag3_clone1_q <= tlb_tag3_clone1_latch_dout
    tlb_tag3_clone2_latch_act <= tlb_delayed_act[3]
    tlb_tag3_clone2_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag3_clone2_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag3_clone2_latch_scin <= cat(tlb_tag3_clone2_latch_scout[120..0], tlb_tag3_cmpmask_clone_latch_scout[4])
    tlb_tag3_clone2_q <= tlb_tag3_clone2_latch_dout
    tlb_addr3_latch_act <= tlb_delayed_act[7]
    tlb_addr3_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_addr3_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_addr3_latch_scin <= siv_2[337..331]
    tlb_addr3_q <= tlb_addr3_latch_dout
    lru_tag3_dataout_latch_act <= tlb_delayed_act[7]
    lru_tag3_dataout_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_tag3_dataout_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_tag3_dataout_latch_scin <= siv_2[330..315]
    lru_tag3_dataout_q <= lru_tag3_dataout_latch_dout
    tlb_tag3_cmpmask_latch_act <= tlb_delayed_act[4]
    tlb_tag3_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag3_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag3_cmpmask_latch_scin <= cat(tlb_tag3_cmpmask_latch_scout[3..0], tlb_tag3_clone1_latch_scout[121])
    tlb_tag3_cmpmask_clone_latch_act <= tlb_delayed_act[3]
    tlb_tag3_cmpmask_clone_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag3_cmpmask_clone_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag3_cmpmask_clone_latch_scin <= cat(tlb_tag3_cmpmask_clone_latch_scout[3..0], tlb_erat_rel_clone_latch_scout[131])
    tlb_way0_cmpmask_latch_act <= tlb_delayed_act[4]
    tlb_way0_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way0_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way0_cmpmask_latch_scin <= cat(tlb_way0_cmpmask_latch_scout[3..0], tlb_way1_cmpmask_latch_scout[4])
    tlb_way1_cmpmask_latch_act <= tlb_delayed_act[4]
    tlb_way1_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way1_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way1_cmpmask_latch_scin <= cat(tlb_way1_cmpmask_latch_scout[3..0], tlb_way0_xbitmask_latch_scout[4])
    tlb_way2_cmpmask_latch_act <= tlb_delayed_act[3]
    tlb_way2_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way2_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way2_cmpmask_latch_scin <= cat(tlb_way2_cmpmask_latch_scout[3..0], tlb_way3_cmpmask_latch_scout[4])
    tlb_way3_cmpmask_latch_act <= tlb_delayed_act[3]
    tlb_way3_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way3_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way3_cmpmask_latch_scin <= cat(tlb_way3_cmpmask_latch_scout[3..0], tlb_way2_xbitmask_latch_scout[4])
    tlb_way0_xbitmask_latch_act <= tlb_delayed_act[4]
    tlb_way0_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way0_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way0_xbitmask_latch_scin <= cat(tlb_way0_xbitmask_latch_scout[3..0], tlb_way1_xbitmask_latch_scout[4])
    tlb_way1_xbitmask_latch_act <= tlb_delayed_act[4]
    tlb_way1_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way1_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way1_xbitmask_latch_scin <= cat(tlb_way1_xbitmask_latch_scout[3..0], tlb_tag3_cmpmask_latch_scout[4])
    tlb_way2_xbitmask_latch_act <= tlb_delayed_act[3]
    tlb_way2_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way2_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way2_xbitmask_latch_scin <= cat(tlb_way2_xbitmask_latch_scout[3..0], tlb_way3_xbitmask_latch_scout[4])
    tlb_way3_xbitmask_latch_act <= tlb_delayed_act[3]
    tlb_way3_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_way3_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_way3_xbitmask_latch_scin <= cat(tlb_way3_xbitmask_latch_scout[3..0], tlb_tag3_clone2_latch_scout[121])
    tlb_tag4_latch_act <= tlb_delayed_act[6]
    tlb_tag4_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag4_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag4_latch_scin <= siv_2[314..193]
    tlb_tag4_q <= tlb_tag4_latch_dout
    tlb_tag4_wayhit_latch_act <= tlb_delayed_act[6]
    tlb_tag4_wayhit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag4_wayhit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag4_wayhit_latch_scin <= siv_2[192..188]
    tlb_tag4_wayhit_q <= tlb_tag4_wayhit_latch_dout
    tlb_addr4_latch_act <= tlb_delayed_act[6]
    tlb_addr4_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_addr4_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_addr4_latch_scin <= siv_2[187..181]
    tlb_addr4_q <= tlb_addr4_latch_dout
    tlb_dataina_latch_act <= tlb_delayed_act[2]
    tlb_dataina_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_dataina_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_dataina_latch_scin <= cat(tlb_dataina_latch_scout[166..0], tlb_erat_rel_latch_scout[131])
    tlb_dataina_q <= tlb_dataina_latch_dout
    tlb_datainb_latch_act <= tlb_delayed_act[1]
    tlb_datainb_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_datainb_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_datainb_latch_scin <= cat(tlb_datainb_latch_scout[166..0], mmucr1_clone_latch_scout[8])
    tlb_datainb_q <= tlb_datainb_latch_dout
    lru_tag4_dataout_latch_act <= tlb_delayed_act[6]
    lru_tag4_dataout_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_tag4_dataout_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_tag4_dataout_latch_scin <= siv_2[180..165]
    lru_tag4_dataout_q <= lru_tag4_dataout_latch_dout
    tlb_tag4_way_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag4_way_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag4_way_latch_scin <= cat(tlb_tag4_way_latch_scout[166..0], tlb_tag4_way_rw_latch_scout[167])
    tlb_tag4_way_q <= tlb_tag4_way_latch_dout
    tlb_tag4_way_clone_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag4_way_clone_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag4_way_clone_latch_scin <= cat(tlb_tag4_way_clone_latch_scout[166..0], tlb_tag4_way_rw_clone_latch_scout[167])
    tlb_tag4_way_clone_q <= tlb_tag4_way_clone_latch_dout
    tlb_tag4_way_rw_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag4_way_rw_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag4_way_rw_latch_scin <= cat(tlb_tag4_way_rw_latch_scout[166..0], tlb_dataina_latch_scout[167])
    tlb_tag4_way_rw_q <= tlb_tag4_way_rw_latch_dout
    tlb_tag4_way_rw_clone_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag4_way_rw_clone_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag4_way_rw_clone_latch_scin <= cat(tlb_tag4_way_rw_clone_latch_scout[166..0], tlb_datainb_latch_scout[167])
    tlb_tag4_way_rw_clone_q <= tlb_tag4_way_rw_clone_latch_dout
    tlbwe_tag4_back_inv_latch_act <= tlb_delayed_act[6]
    tlbwe_tag4_back_inv_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlbwe_tag4_back_inv_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlbwe_tag4_back_inv_latch_scin <= siv_2[164..162]
    tlbwe_tag4_back_inv_attr_latch_act <= tlb_delayed_act[6]
    tlbwe_tag4_back_inv_attr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlbwe_tag4_back_inv_attr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlbwe_tag4_back_inv_attr_latch_scin <= siv_2[161..160]
    tlb_erat_val_latch_act <= tlb_delayed_act[2]
    tlb_erat_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_erat_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_erat_val_latch_scin <= siv_2[159..150]
    tlb_erat_val_q <= tlb_erat_val_latch_dout
    tlb_erat_rel_latch_act <= tlb_delayed_act[2]
    tlb_erat_rel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_erat_rel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_erat_rel_latch_scin <= cat(tlb_erat_rel_latch_scout[130..0], mmucr1_latch_scout[8])
    tlb_erat_rel_q <= tlb_erat_rel_latch_dout
    tlb_erat_rel_clone_latch_act <= tlb_delayed_act[1]
    tlb_erat_rel_clone_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_erat_rel_clone_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_erat_rel_clone_latch_scin <= cat(tlb_erat_rel_clone_latch_scout[130..0], tlb_tag4_way_clone_latch_scout[167])
    tlb_erat_rel_clone_q <= tlb_erat_rel_clone_latch_dout
    tlb_erat_dup_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_erat_dup_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_erat_dup_latch_scin <= siv_2[149..128]
    lru_write_latch_act <= tlb_delayed_act[5]
    lru_write_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_write_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_write_latch_scin <= siv_2[127..112]
    lru_write_q <= lru_write_latch_dout
    lru_wr_addr_latch_act <= tlb_delayed_act[5]
    lru_wr_addr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_wr_addr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_wr_addr_latch_scin <= siv_2[111..105]
    lru_wr_addr_q <= lru_wr_addr_latch_dout
    lru_datain_latch_act <= tlb_delayed_act[5]
    lru_datain_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_datain_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_datain_latch_scin <= siv_2[104..89]
    lru_datain_q <= lru_datain_latch_dout
    eratmiss_done_latch_act <= tlb_delayed_act[0]
    eratmiss_done_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratmiss_done_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratmiss_done_latch_scin <= siv_2[88..87]
    tlb_miss_latch_act <= tlb_delayed_act[0]
    tlb_miss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_miss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_miss_latch_scin <= siv_2[86..85]
    tlb_inelig_latch_act <= tlb_delayed_act[0]
    tlb_inelig_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_inelig_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_inelig_latch_scin <= siv_2[84..83]
    lrat_miss_latch_act <= tlb_delayed_act[0]
    lrat_miss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_miss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_miss_latch_scin <= siv_2[82..81]
    pt_fault_latch_act <= tlb_delayed_act[0]
    pt_fault_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pt_fault_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pt_fault_latch_scin <= siv_2[80..79]
    hv_priv_latch_act <= tlb_delayed_act[0]
    hv_priv_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    hv_priv_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    hv_priv_latch_scin <= siv_2[78..77]
    tlb_tag5_except_latch_act <= tlb_delayed_act[5]
    tlb_tag5_except_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag5_except_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag5_except_latch_scin <= siv_2[76..75]
    mm_xu_ord_par_mhit_err_latch_act <= tlb_delayed_act[5]
    mm_xu_ord_par_mhit_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_xu_ord_par_mhit_err_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_xu_ord_par_mhit_err_latch_scin <= siv_2[72..70]
    lru_update_clear_enab_latch_act <= tlb_delayed_act[5]
    lru_update_clear_enab_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_update_clear_enab_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_update_clear_enab_latch_scin <= siv_2[74]
    tlb_tag5_parerr_zeroize_latch_act <= tlb_delayed_act[5]
    tlb_tag5_parerr_zeroize_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag5_parerr_zeroize_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag5_parerr_zeroize_latch_scin <= siv_2[73]
    tlb_tag5_itag_latch_act <= tlb_delayed_act[5]
    tlb_tag5_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag5_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag5_itag_latch_scin <= siv_2[42..36]
    tlb_tag5_emq_latch_act <= tlb_delayed_act[5]
    tlb_tag5_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag5_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag5_emq_latch_scin <= siv_2[35..32]
    tlb_tag5_perf_latch_act <= tlb_delayed_act[5]
    tlb_tag5_perf_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_tag5_perf_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_tag5_perf_latch_scin <= siv_2[31..30]
    tlb_dsi_latch_act <= tlb_delayed_act[0]
    tlb_dsi_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_dsi_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_dsi_latch_scin <= siv_2[69..68]
    tlb_isi_latch_act <= tlb_delayed_act[0]
    tlb_isi_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_isi_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_isi_latch_scin <= siv_2[67..66]
    esr_pt_latch_act <= tlb_delayed_act[0]
    esr_pt_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    esr_pt_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    esr_pt_latch_scin <= siv_2[65..64]
    esr_data_latch_act <= tlb_delayed_act[0]
    esr_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    esr_data_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    esr_data_latch_scin <= siv_2[63..62]
    esr_st_latch_act <= tlb_delayed_act[0]
    esr_st_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    esr_st_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    esr_st_latch_scin <= siv_2[59..58]
    esr_epid_latch_act <= tlb_delayed_act[0]
    esr_epid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    esr_epid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    esr_epid_latch_scin <= siv_2[61..60]
    cr0_eq_latch_act <= tlb_delayed_act[0]
    cr0_eq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cr0_eq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cr0_eq_latch_scin <= siv_2[57..56]
    cr0_eq_valid_latch_act <= tlb_delayed_act[0]
    cr0_eq_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cr0_eq_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cr0_eq_valid_latch_scin <= siv_2[55..54]
    tlb_multihit_err_latch_act <= tlb_delayed_act[0]
    tlb_multihit_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_multihit_err_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_multihit_err_latch_scin <= siv_2[53..52]
    tag4_parerr_latch_act <= tlb_delayed_act[6]
    tag4_parerr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tag4_parerr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tag4_parerr_latch_scin <= siv_2[51..47]
    tlb_par_err_latch_act <= tlb_delayed_act[0]
    tlb_par_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_par_err_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_par_err_latch_scin <= siv_2[46..45]
    lru_par_err_latch_act <= tlb_delayed_act[0]
    lru_par_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_par_err_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_par_err_latch_scin <= siv_2[44..43]
    mmucr1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr1_latch_scin <= cat(mmucr1_latch_scout[7..0], spare_a_latch_scout[15])
    mmucr1_clone_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr1_clone_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr1_clone_latch_scin <= cat(mmucr1_clone_latch_scout[7..0], spare_b_latch_scout[15])
    spare_a_latch_act <= tlb_delayed_act[2]
    spare_a_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_a_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_a_latch_scin <= cat(spare_a_latch_scout[14..0], ac_func_scan_in[2])
    spare_b_latch_act <= tlb_delayed_act[1]
    spare_b_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_b_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_b_latch_scin <= cat(spare_b_latch_scout[14..0], ac_func_scan_in[1])
    cswitch_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cswitch_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cswitch_latch_scin <= siv_2[23..16]
    spare_c_latch_act <= tlb_delayed_act[0]
    spare_c_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_c_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_c_latch_scin <= siv_2[15..0]
    spare_nsl_latch_force_t <= perv_nsl_lcbor_force_t
    spare_nsl_latch_thold_b <= perv_nsl_lcbor_thold_b
    spare_nsl_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_nsl_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_nsl_latch_scin <= spare_nsl_latch_scout
    spare_nsl_clone_latch_force_t <= perv_nsl_lcbor_clone_force_t
    spare_nsl_clone_latch_thold_b <= perv_nsl_lcbor_clone_thold_b
    spare_nsl_clone_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_nsl_clone_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_nsl_clone_latch_scin <= spare_nsl_clone_latch_scout
    epcr_dmiuh_latch_force_t <= perv_nsl_lcbor_force_t
    epcr_dmiuh_latch_thold_b <= perv_nsl_lcbor_thold_b
    epcr_dmiuh_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    epcr_dmiuh_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    msr_gs_latch_force_t <= perv_nsl_lcbor_force_t
    msr_gs_latch_thold_b <= perv_nsl_lcbor_thold_b
    msr_gs_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    msr_gs_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    msr_pr_latch_force_t <= perv_nsl_lcbor_force_t
    msr_pr_latch_thold_b <= perv_nsl_lcbor_thold_b
    msr_pr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    msr_pr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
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
    tlb_tag3_d_43_0 <= tlb_tag2[43..0]
    _tlb_tag3_d_45_44_331 = (((tlb_tag4_wayhit_q[0] == lit(1, width: 1)) | (tlb_tag4_q[12] == lit(1, width: 1))) | (reduce_or(tag4_parerr_q) == lit(1, width: 1)))
    _tlb_tag3_d_45_44_332 = ((_tlb_tag3_d_45_44_331 & (tlb_tag4_q[32] == lit(0, width: 1))) & ((tlb_tag4_q[38] == lit(1, width: 1)) | (tlb_tag4_q[39] == lit(1, width: 1))))
    _tlb_tag3_d_45_44_333 = (_tlb_tag3_d_45_44_331 & ((tlb_tag4_q[37] == lit(1, width: 1)) | (tlb_tag4_q[36] == lit(1, width: 1))))
    _tlb_tag3_d_45_44_334 = (((tlb_tag4_q[34] == lit(1, width: 1)) | (tlb_tag4_q[33] == lit(1, width: 1))) | (tlb_tag4_q[32] == lit(1, width: 1)))
    _tlb_tag3_d_45_44_335 = mux((_tlb_tag3_d_45_44_334 & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1))), lit(0, width: 2), tlb_tag2[45..44])
    _tlb_tag3_d_45_44_336 = mux(((tlb_tag4_q[12] == lit(1, width: 1)) & (tlb_tag4_q[35] == lit(1, width: 1))), lit(0, width: 2), _tlb_tag3_d_45_44_335)
    tlb_tag3_d_45_44 <= mux(_tlb_tag3_d_45_44_332, lit(0, width: 2), mux(_tlb_tag3_d_45_44_333, lit(0, width: 2), _tlb_tag3_d_45_44_336))
    _tlb_tag3_d_47_46_337 = mux((_tlb_tag3_d_45_44_334 & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1))), lit(0, width: 2), (tlb_tag2[47..46] & (~tlb_ctl_tag2_flush)))
    _tlb_tag3_d_47_46_338 = mux(((tlb_tag4_q[12] == lit(1, width: 1)) & (tlb_tag4_q[35] == lit(1, width: 1))), lit(0, width: 2), _tlb_tag3_d_47_46_337)
    tlb_tag3_d_47_46 <= mux(_tlb_tag3_d_45_44_332, lit(0, width: 2), mux(_tlb_tag3_d_45_44_333, lit(0, width: 2), _tlb_tag3_d_47_46_338))
    tlb_tag3_d_121_48 <= tlb_tag2[121..48]
    tlb_tag3_d <= cat(tlb_tag3_d_121_48, tlb_tag3_d_47_46, tlb_tag3_d_45_44, tlb_tag3_d_43_0)
    tlb_tag3_clone1_d_43_0 <= tlb_tag2[43..0]
    tlb_tag3_clone1_d_45_44 <= mux(_tlb_tag3_d_45_44_332, lit(0, width: 2), mux(_tlb_tag3_d_45_44_333, lit(0, width: 2), _tlb_tag3_d_45_44_336))
    tlb_tag3_clone1_d_47_46 <= mux(_tlb_tag3_d_45_44_332, lit(0, width: 2), mux(_tlb_tag3_d_45_44_333, lit(0, width: 2), _tlb_tag3_d_47_46_338))
    tlb_tag3_clone1_d_121_48 <= tlb_tag2[121..48]
    tlb_tag3_clone1_d <= cat(
      tlb_tag3_clone1_d_121_48, tlb_tag3_clone1_d_47_46, tlb_tag3_clone1_d_45_44,
      tlb_tag3_clone1_d_43_0
    )
    tlb_tag3_clone2_d_43_0 <= tlb_tag2[43..0]
    tlb_tag3_clone2_d_45_44 <= mux(_tlb_tag3_d_45_44_332, lit(0, width: 2), mux(_tlb_tag3_d_45_44_333, lit(0, width: 2), _tlb_tag3_d_45_44_336))
    tlb_tag3_clone2_d_47_46 <= mux(_tlb_tag3_d_45_44_332, lit(0, width: 2), mux(_tlb_tag3_d_45_44_333, lit(0, width: 2), _tlb_tag3_d_47_46_338))
    tlb_tag3_clone2_d_121_48 <= tlb_tag2[121..48]
    tlb_tag3_clone2_d <= cat(
      tlb_tag3_clone2_d_121_48, tlb_tag3_clone2_d_47_46, tlb_tag3_clone2_d_45_44,
      tlb_tag3_clone2_d_43_0
    )
    _tlb_tag3_cmpmask_d_0_0_339 = (((tlb_tag2[43..40] == lit(10, width: 4)) | (tlb_tag2[43..40] == lit(9, width: 4))) | (tlb_tag2[43..40] == lit(7, width: 4)))
    tlb_tag3_cmpmask_d_0_0 <= ((_tlb_tag3_cmpmask_d_0_0_339 | (tlb_tag2[43..40] == lit(5, width: 4))) | (tlb_tag2[43..40] == lit(3, width: 4)))
    tlb_tag3_cmpmask_d_1_1 <= (_tlb_tag3_cmpmask_d_0_0_339 | (tlb_tag2[43..40] == lit(5, width: 4)))
    tlb_tag3_cmpmask_d_2_2 <= _tlb_tag3_cmpmask_d_0_0_339
    tlb_tag3_cmpmask_d_3_3 <= ((tlb_tag2[43..40] == lit(10, width: 4)) | (tlb_tag2[43..40] == lit(9, width: 4)))
    tlb_tag3_cmpmask_d_4_4 <= (tlb_tag2[43..40] == lit(10, width: 4))
    tlb_tag3_cmpmask_d <= cat(
      tlb_tag3_cmpmask_d_4_4, tlb_tag3_cmpmask_d_3_3, tlb_tag3_cmpmask_d_2_2, tlb_tag3_cmpmask_d_1_1,
      tlb_tag3_cmpmask_d_0_0
    )
    tlb_tag3_cmpmask_clone_d_0_0 <= ((_tlb_tag3_cmpmask_d_0_0_339 | (tlb_tag2[43..40] == lit(5, width: 4))) | (tlb_tag2[43..40] == lit(3, width: 4)))
    tlb_tag3_cmpmask_clone_d_1_1 <= (_tlb_tag3_cmpmask_d_0_0_339 | (tlb_tag2[43..40] == lit(5, width: 4)))
    tlb_tag3_cmpmask_clone_d_2_2 <= _tlb_tag3_cmpmask_d_0_0_339
    tlb_tag3_cmpmask_clone_d_3_3 <= ((tlb_tag2[43..40] == lit(10, width: 4)) | (tlb_tag2[43..40] == lit(9, width: 4)))
    tlb_tag3_cmpmask_clone_d_4_4 <= (tlb_tag2[43..40] == lit(10, width: 4))
    tlb_tag3_cmpmask_clone_d <= cat(
      tlb_tag3_cmpmask_clone_d_4_4, tlb_tag3_cmpmask_clone_d_3_3, tlb_tag3_cmpmask_clone_d_2_2,
      tlb_tag3_cmpmask_clone_d_1_1, tlb_tag3_cmpmask_clone_d_0_0
    )
    _tlb_way0_cmpmask_d_0_0_340 = (((tlb_dataout[619..616] == lit(10, width: 4)) | (tlb_dataout[619..616] == lit(9, width: 4))) | (tlb_dataout[619..616] == lit(7, width: 4)))
    tlb_way0_cmpmask_d_0_0 <= ((_tlb_way0_cmpmask_d_0_0_340 | (tlb_dataout[619..616] == lit(5, width: 4))) | (tlb_dataout[619..616] == lit(3, width: 4)))
    tlb_way0_cmpmask_d_1_1 <= (_tlb_way0_cmpmask_d_0_0_340 | (tlb_dataout[619..616] == lit(5, width: 4)))
    tlb_way0_cmpmask_d_2_2 <= _tlb_way0_cmpmask_d_0_0_340
    tlb_way0_cmpmask_d_3_3 <= ((tlb_dataout[619..616] == lit(10, width: 4)) | (tlb_dataout[619..616] == lit(9, width: 4)))
    tlb_way0_cmpmask_d_4_4 <= (tlb_dataout[619..616] == lit(10, width: 4))
    tlb_way0_cmpmask_d <= cat(
      tlb_way0_cmpmask_d_4_4, tlb_way0_cmpmask_d_3_3, tlb_way0_cmpmask_d_2_2, tlb_way0_cmpmask_d_1_1,
      tlb_way0_cmpmask_d_0_0
    )
    tlb_way0_xbitmask_d_0_0 <= (tlb_dataout[619..616] == lit(3, width: 4))
    tlb_way0_xbitmask_d_1_1 <= (tlb_dataout[619..616] == lit(5, width: 4))
    tlb_way0_xbitmask_d_2_2 <= (tlb_dataout[619..616] == lit(7, width: 4))
    tlb_way0_xbitmask_d_3_3 <= (tlb_dataout[619..616] == lit(9, width: 4))
    tlb_way0_xbitmask_d_4_4 <= (tlb_dataout[619..616] == lit(10, width: 4))
    tlb_way0_xbitmask_d <= cat(
      tlb_way0_xbitmask_d_4_4, tlb_way0_xbitmask_d_3_3, tlb_way0_xbitmask_d_2_2,
      tlb_way0_xbitmask_d_1_1, tlb_way0_xbitmask_d_0_0
    )
    _tlb_way1_cmpmask_d_0_0_341 = (((tlb_dataout[451..448] == lit(10, width: 4)) | (tlb_dataout[451..448] == lit(9, width: 4))) | (tlb_dataout[451..448] == lit(7, width: 4)))
    tlb_way1_cmpmask_d_0_0 <= ((_tlb_way1_cmpmask_d_0_0_341 | (tlb_dataout[451..448] == lit(5, width: 4))) | (tlb_dataout[451..448] == lit(3, width: 4)))
    tlb_way1_cmpmask_d_1_1 <= (_tlb_way1_cmpmask_d_0_0_341 | (tlb_dataout[451..448] == lit(5, width: 4)))
    tlb_way1_cmpmask_d_2_2 <= _tlb_way1_cmpmask_d_0_0_341
    tlb_way1_cmpmask_d_3_3 <= ((tlb_dataout[451..448] == lit(10, width: 4)) | (tlb_dataout[451..448] == lit(9, width: 4)))
    tlb_way1_cmpmask_d_4_4 <= (tlb_dataout[451..448] == lit(10, width: 4))
    tlb_way1_cmpmask_d <= cat(
      tlb_way1_cmpmask_d_4_4, tlb_way1_cmpmask_d_3_3, tlb_way1_cmpmask_d_2_2, tlb_way1_cmpmask_d_1_1,
      tlb_way1_cmpmask_d_0_0
    )
    tlb_way1_xbitmask_d_0_0 <= (tlb_dataout[451..448] == lit(3, width: 4))
    tlb_way1_xbitmask_d_1_1 <= (tlb_dataout[451..448] == lit(5, width: 4))
    tlb_way1_xbitmask_d_2_2 <= (tlb_dataout[451..448] == lit(7, width: 4))
    tlb_way1_xbitmask_d_3_3 <= (tlb_dataout[451..448] == lit(9, width: 4))
    tlb_way1_xbitmask_d_4_4 <= (tlb_dataout[451..448] == lit(10, width: 4))
    tlb_way1_xbitmask_d <= cat(
      tlb_way1_xbitmask_d_4_4, tlb_way1_xbitmask_d_3_3, tlb_way1_xbitmask_d_2_2,
      tlb_way1_xbitmask_d_1_1, tlb_way1_xbitmask_d_0_0
    )
    _tlb_way2_cmpmask_d_0_0_342 = (((tlb_dataout[283..280] == lit(10, width: 4)) | (tlb_dataout[283..280] == lit(9, width: 4))) | (tlb_dataout[283..280] == lit(7, width: 4)))
    tlb_way2_cmpmask_d_0_0 <= ((_tlb_way2_cmpmask_d_0_0_342 | (tlb_dataout[283..280] == lit(5, width: 4))) | (tlb_dataout[283..280] == lit(3, width: 4)))
    tlb_way2_cmpmask_d_1_1 <= (_tlb_way2_cmpmask_d_0_0_342 | (tlb_dataout[283..280] == lit(5, width: 4)))
    tlb_way2_cmpmask_d_2_2 <= _tlb_way2_cmpmask_d_0_0_342
    tlb_way2_cmpmask_d_3_3 <= ((tlb_dataout[283..280] == lit(10, width: 4)) | (tlb_dataout[283..280] == lit(9, width: 4)))
    tlb_way2_cmpmask_d_4_4 <= (tlb_dataout[283..280] == lit(10, width: 4))
    tlb_way2_cmpmask_d <= cat(
      tlb_way2_cmpmask_d_4_4, tlb_way2_cmpmask_d_3_3, tlb_way2_cmpmask_d_2_2, tlb_way2_cmpmask_d_1_1,
      tlb_way2_cmpmask_d_0_0
    )
    tlb_way2_xbitmask_d_0_0 <= (tlb_dataout[283..280] == lit(3, width: 4))
    tlb_way2_xbitmask_d_1_1 <= (tlb_dataout[283..280] == lit(5, width: 4))
    tlb_way2_xbitmask_d_2_2 <= (tlb_dataout[283..280] == lit(7, width: 4))
    tlb_way2_xbitmask_d_3_3 <= (tlb_dataout[283..280] == lit(9, width: 4))
    tlb_way2_xbitmask_d_4_4 <= (tlb_dataout[283..280] == lit(10, width: 4))
    tlb_way2_xbitmask_d <= cat(
      tlb_way2_xbitmask_d_4_4, tlb_way2_xbitmask_d_3_3, tlb_way2_xbitmask_d_2_2,
      tlb_way2_xbitmask_d_1_1, tlb_way2_xbitmask_d_0_0
    )
    _tlb_way3_cmpmask_d_0_0_343 = (((tlb_dataout[115..112] == lit(10, width: 4)) | (tlb_dataout[115..112] == lit(9, width: 4))) | (tlb_dataout[115..112] == lit(7, width: 4)))
    tlb_way3_cmpmask_d_0_0 <= ((_tlb_way3_cmpmask_d_0_0_343 | (tlb_dataout[115..112] == lit(5, width: 4))) | (tlb_dataout[115..112] == lit(3, width: 4)))
    tlb_way3_cmpmask_d_1_1 <= (_tlb_way3_cmpmask_d_0_0_343 | (tlb_dataout[115..112] == lit(5, width: 4)))
    tlb_way3_cmpmask_d_2_2 <= _tlb_way3_cmpmask_d_0_0_343
    tlb_way3_cmpmask_d_3_3 <= ((tlb_dataout[115..112] == lit(10, width: 4)) | (tlb_dataout[115..112] == lit(9, width: 4)))
    tlb_way3_cmpmask_d_4_4 <= (tlb_dataout[115..112] == lit(10, width: 4))
    tlb_way3_cmpmask_d <= cat(
      tlb_way3_cmpmask_d_4_4, tlb_way3_cmpmask_d_3_3, tlb_way3_cmpmask_d_2_2, tlb_way3_cmpmask_d_1_1,
      tlb_way3_cmpmask_d_0_0
    )
    tlb_way3_xbitmask_d_0_0 <= (tlb_dataout[115..112] == lit(3, width: 4))
    tlb_way3_xbitmask_d_1_1 <= (tlb_dataout[115..112] == lit(5, width: 4))
    tlb_way3_xbitmask_d_2_2 <= (tlb_dataout[115..112] == lit(7, width: 4))
    tlb_way3_xbitmask_d_3_3 <= (tlb_dataout[115..112] == lit(9, width: 4))
    tlb_way3_xbitmask_d_4_4 <= (tlb_dataout[115..112] == lit(10, width: 4))
    tlb_way3_xbitmask_d <= cat(
      tlb_way3_xbitmask_d_4_4, tlb_way3_xbitmask_d_3_3, tlb_way3_xbitmask_d_2_2,
      tlb_way3_xbitmask_d_1_1, tlb_way3_xbitmask_d_0_0
    )
    tlb_way0_lo_calc_par_0_0 <= reduce_xor(tlb_way0_q[101..94])
    tlb_way0_lo_calc_par_1_1 <= reduce_xor(tlb_way0_q[107..102])
    tlb_way0_lo_calc_par_2_2 <= reduce_xor(tlb_way0_q[115..108])
    tlb_way0_lo_calc_par_3_3 <= reduce_xor(tlb_way0_q[119..116])
    tlb_way0_lo_calc_par_4_4 <= reduce_xor(tlb_way0_q[127..120])
    tlb_way0_lo_calc_par_5_5 <= reduce_xor(tlb_way0_q[135..128])
    tlb_way0_lo_calc_par_6_6 <= reduce_xor(tlb_way0_q[143..136])
    tlb_way0_lo_calc_par_7_7 <= reduce_xor(tlb_way0_q[151..144])
    tlb_way0_lo_calc_par_8_8 <= reduce_xor(tlb_way0_q[159..152])
    tlb_way0_lo_calc_par_9_9 <= reduce_xor(tlb_way0_q[167..160])
    tlb_way0_lo_calc_par <= cat(
      tlb_way0_lo_calc_par_9_9, tlb_way0_lo_calc_par_8_8, tlb_way0_lo_calc_par_7_7,
      tlb_way0_lo_calc_par_6_6, tlb_way0_lo_calc_par_5_5, tlb_way0_lo_calc_par_4_4,
      tlb_way0_lo_calc_par_3_3, tlb_way0_lo_calc_par_2_2, tlb_way0_lo_calc_par_1_1,
      tlb_way0_lo_calc_par_0_0
    )
    tlb_way1_lo_calc_par_0_0 <= reduce_xor(tlb_way1_q[101..94])
    tlb_way1_lo_calc_par_1_1 <= reduce_xor(tlb_way1_q[107..102])
    tlb_way1_lo_calc_par_2_2 <= reduce_xor(tlb_way1_q[115..108])
    tlb_way1_lo_calc_par_3_3 <= reduce_xor(tlb_way1_q[119..116])
    tlb_way1_lo_calc_par_4_4 <= reduce_xor(tlb_way1_q[127..120])
    tlb_way1_lo_calc_par_5_5 <= reduce_xor(tlb_way1_q[135..128])
    tlb_way1_lo_calc_par_6_6 <= reduce_xor(tlb_way1_q[143..136])
    tlb_way1_lo_calc_par_7_7 <= reduce_xor(tlb_way1_q[151..144])
    tlb_way1_lo_calc_par_8_8 <= reduce_xor(tlb_way1_q[159..152])
    tlb_way1_lo_calc_par_9_9 <= reduce_xor(tlb_way1_q[167..160])
    tlb_way1_lo_calc_par <= cat(
      tlb_way1_lo_calc_par_9_9, tlb_way1_lo_calc_par_8_8, tlb_way1_lo_calc_par_7_7,
      tlb_way1_lo_calc_par_6_6, tlb_way1_lo_calc_par_5_5, tlb_way1_lo_calc_par_4_4,
      tlb_way1_lo_calc_par_3_3, tlb_way1_lo_calc_par_2_2, tlb_way1_lo_calc_par_1_1,
      tlb_way1_lo_calc_par_0_0
    )
    tlb_way2_lo_calc_par_0_0 <= reduce_xor(tlb_way2_q[101..94])
    tlb_way2_lo_calc_par_1_1 <= reduce_xor(tlb_way2_q[107..102])
    tlb_way2_lo_calc_par_2_2 <= reduce_xor(tlb_way2_q[115..108])
    tlb_way2_lo_calc_par_3_3 <= reduce_xor(tlb_way2_q[119..116])
    tlb_way2_lo_calc_par_4_4 <= reduce_xor(tlb_way2_q[127..120])
    tlb_way2_lo_calc_par_5_5 <= reduce_xor(tlb_way2_q[135..128])
    tlb_way2_lo_calc_par_6_6 <= reduce_xor(tlb_way2_q[143..136])
    tlb_way2_lo_calc_par_7_7 <= reduce_xor(tlb_way2_q[151..144])
    tlb_way2_lo_calc_par_8_8 <= reduce_xor(tlb_way2_q[159..152])
    tlb_way2_lo_calc_par_9_9 <= reduce_xor(tlb_way2_q[167..160])
    tlb_way2_lo_calc_par <= cat(
      tlb_way2_lo_calc_par_9_9, tlb_way2_lo_calc_par_8_8, tlb_way2_lo_calc_par_7_7,
      tlb_way2_lo_calc_par_6_6, tlb_way2_lo_calc_par_5_5, tlb_way2_lo_calc_par_4_4,
      tlb_way2_lo_calc_par_3_3, tlb_way2_lo_calc_par_2_2, tlb_way2_lo_calc_par_1_1,
      tlb_way2_lo_calc_par_0_0
    )
    tlb_way3_lo_calc_par_0_0 <= reduce_xor(tlb_way3_q[101..94])
    tlb_way3_lo_calc_par_1_1 <= reduce_xor(tlb_way3_q[107..102])
    tlb_way3_lo_calc_par_2_2 <= reduce_xor(tlb_way3_q[115..108])
    tlb_way3_lo_calc_par_3_3 <= reduce_xor(tlb_way3_q[119..116])
    tlb_way3_lo_calc_par_4_4 <= reduce_xor(tlb_way3_q[127..120])
    tlb_way3_lo_calc_par_5_5 <= reduce_xor(tlb_way3_q[135..128])
    tlb_way3_lo_calc_par_6_6 <= reduce_xor(tlb_way3_q[143..136])
    tlb_way3_lo_calc_par_7_7 <= reduce_xor(tlb_way3_q[151..144])
    tlb_way3_lo_calc_par_8_8 <= reduce_xor(tlb_way3_q[159..152])
    tlb_way3_lo_calc_par_9_9 <= reduce_xor(tlb_way3_q[167..160])
    tlb_way3_lo_calc_par <= cat(
      tlb_way3_lo_calc_par_9_9, tlb_way3_lo_calc_par_8_8, tlb_way3_lo_calc_par_7_7,
      tlb_way3_lo_calc_par_6_6, tlb_way3_lo_calc_par_5_5, tlb_way3_lo_calc_par_4_4,
      tlb_way3_lo_calc_par_3_3, tlb_way3_lo_calc_par_2_2, tlb_way3_lo_calc_par_1_1,
      tlb_way3_lo_calc_par_0_0
    )
    tlb_way0_hi_calc_par_0_0 <= reduce_xor(tlb_way0_q[17..10])
    tlb_way0_hi_calc_par_1_1 <= reduce_xor(tlb_way0_q[25..18])
    tlb_way0_hi_calc_par_2_2 <= reduce_xor(tlb_way0_q[33..26])
    tlb_way0_hi_calc_par_3_3 <= reduce_xor(tlb_way0_q[38..34])
    tlb_way0_hi_calc_par_4_4 <= reduce_xor(tlb_way0_q[43..39])
    tlb_way0_hi_calc_par_5_5 <= reduce_xor(tlb_way0_q[51..44])
    tlb_way0_hi_calc_par_6_6 <= reduce_xor(tlb_way0_q[59..52])
    tlb_way0_hi_calc_par_7_7 <= reduce_xor(tlb_way0_q[67..60])
    tlb_way0_hi_calc_par_8_8 <= reduce_xor(tlb_way0_q[75..68])
    tlb_way0_hi_calc_par_9_9 <= reduce_xor(tlb_way0_q[83..76])
    tlb_way0_hi_calc_par <= cat(
      tlb_way0_hi_calc_par_9_9, tlb_way0_hi_calc_par_8_8, tlb_way0_hi_calc_par_7_7,
      tlb_way0_hi_calc_par_6_6, tlb_way0_hi_calc_par_5_5, tlb_way0_hi_calc_par_4_4,
      tlb_way0_hi_calc_par_3_3, tlb_way0_hi_calc_par_2_2, tlb_way0_hi_calc_par_1_1,
      tlb_way0_hi_calc_par_0_0
    )
    tlb_way1_hi_calc_par_0_0 <= reduce_xor(tlb_way1_q[17..10])
    tlb_way1_hi_calc_par_1_1 <= reduce_xor(tlb_way1_q[25..18])
    tlb_way1_hi_calc_par_2_2 <= reduce_xor(tlb_way1_q[33..26])
    tlb_way1_hi_calc_par_3_3 <= reduce_xor(tlb_way1_q[38..34])
    tlb_way1_hi_calc_par_4_4 <= reduce_xor(tlb_way1_q[43..39])
    tlb_way1_hi_calc_par_5_5 <= reduce_xor(tlb_way1_q[51..44])
    tlb_way1_hi_calc_par_6_6 <= reduce_xor(tlb_way1_q[59..52])
    tlb_way1_hi_calc_par_7_7 <= reduce_xor(tlb_way1_q[67..60])
    tlb_way1_hi_calc_par_8_8 <= reduce_xor(tlb_way1_q[75..68])
    tlb_way1_hi_calc_par_9_9 <= reduce_xor(tlb_way1_q[83..76])
    tlb_way1_hi_calc_par <= cat(
      tlb_way1_hi_calc_par_9_9, tlb_way1_hi_calc_par_8_8, tlb_way1_hi_calc_par_7_7,
      tlb_way1_hi_calc_par_6_6, tlb_way1_hi_calc_par_5_5, tlb_way1_hi_calc_par_4_4,
      tlb_way1_hi_calc_par_3_3, tlb_way1_hi_calc_par_2_2, tlb_way1_hi_calc_par_1_1,
      tlb_way1_hi_calc_par_0_0
    )
    tlb_way2_hi_calc_par_0_0 <= reduce_xor(tlb_way2_q[17..10])
    tlb_way2_hi_calc_par_1_1 <= reduce_xor(tlb_way2_q[25..18])
    tlb_way2_hi_calc_par_2_2 <= reduce_xor(tlb_way2_q[33..26])
    tlb_way2_hi_calc_par_3_3 <= reduce_xor(tlb_way2_q[38..34])
    tlb_way2_hi_calc_par_4_4 <= reduce_xor(tlb_way2_q[43..39])
    tlb_way2_hi_calc_par_5_5 <= reduce_xor(tlb_way2_q[51..44])
    tlb_way2_hi_calc_par_6_6 <= reduce_xor(tlb_way2_q[59..52])
    tlb_way2_hi_calc_par_7_7 <= reduce_xor(tlb_way2_q[67..60])
    tlb_way2_hi_calc_par_8_8 <= reduce_xor(tlb_way2_q[75..68])
    tlb_way2_hi_calc_par_9_9 <= reduce_xor(tlb_way2_q[83..76])
    tlb_way2_hi_calc_par <= cat(
      tlb_way2_hi_calc_par_9_9, tlb_way2_hi_calc_par_8_8, tlb_way2_hi_calc_par_7_7,
      tlb_way2_hi_calc_par_6_6, tlb_way2_hi_calc_par_5_5, tlb_way2_hi_calc_par_4_4,
      tlb_way2_hi_calc_par_3_3, tlb_way2_hi_calc_par_2_2, tlb_way2_hi_calc_par_1_1,
      tlb_way2_hi_calc_par_0_0
    )
    tlb_way3_hi_calc_par_0_0 <= reduce_xor(tlb_way3_q[17..10])
    tlb_way3_hi_calc_par_1_1 <= reduce_xor(tlb_way3_q[25..18])
    tlb_way3_hi_calc_par_2_2 <= reduce_xor(tlb_way3_q[33..26])
    tlb_way3_hi_calc_par_3_3 <= reduce_xor(tlb_way3_q[38..34])
    tlb_way3_hi_calc_par_4_4 <= reduce_xor(tlb_way3_q[43..39])
    tlb_way3_hi_calc_par_5_5 <= reduce_xor(tlb_way3_q[51..44])
    tlb_way3_hi_calc_par_6_6 <= reduce_xor(tlb_way3_q[59..52])
    tlb_way3_hi_calc_par_7_7 <= reduce_xor(tlb_way3_q[67..60])
    tlb_way3_hi_calc_par_8_8 <= reduce_xor(tlb_way3_q[75..68])
    tlb_way3_hi_calc_par_9_9 <= reduce_xor(tlb_way3_q[83..76])
    tlb_way3_hi_calc_par <= cat(
      tlb_way3_hi_calc_par_9_9, tlb_way3_hi_calc_par_8_8, tlb_way3_hi_calc_par_7_7,
      tlb_way3_hi_calc_par_6_6, tlb_way3_hi_calc_par_5_5, tlb_way3_hi_calc_par_4_4,
      tlb_way3_hi_calc_par_3_3, tlb_way3_hi_calc_par_2_2, tlb_way3_hi_calc_par_1_1,
      tlb_way3_hi_calc_par_0_0
    )
    tag4_parerr_d_0_0 <= reduce_or((lru_calc_par ^ cat(lru_tag3_dataout_q[8], lru_tag3_dataout_q[0])))
    tag4_parerr_d <= cat(tlb_way0_parerr, tlb_way1_parerr, tlb_way2_parerr, tlb_way3_parerr, tag4_parerr_d_0_0)
    tlb_tag4_d_43_0 <= tlb_tag3_q[43..0]
    _tlb_tag4_d_45_44_344 = mux((_tlb_tag3_d_45_44_334 & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1))), lit(0, width: 2), tlb_tag3_q[45..44])
    _tlb_tag4_d_45_44_345 = mux(((tlb_tag4_q[12] == lit(1, width: 1)) & (tlb_tag4_q[35] == lit(1, width: 1))), lit(0, width: 2), _tlb_tag4_d_45_44_344)
    tlb_tag4_d_45_44 <= mux(_tlb_tag3_d_45_44_332, lit(0, width: 2), mux(_tlb_tag3_d_45_44_333, lit(0, width: 2), _tlb_tag4_d_45_44_345))
    _tlb_tag4_d_47_46_346 = mux((_tlb_tag3_d_45_44_334 & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1))), lit(0, width: 2), (tlb_tag3_q[47..46] & (~tlb_ctl_tag3_flush)))
    _tlb_tag4_d_47_46_347 = mux(((tlb_tag4_q[12] == lit(1, width: 1)) & (tlb_tag4_q[35] == lit(1, width: 1))), lit(0, width: 2), _tlb_tag4_d_47_46_346)
    tlb_tag4_d_47_46 <= mux(_tlb_tag3_d_45_44_332, lit(0, width: 2), mux(_tlb_tag3_d_45_44_333, lit(0, width: 2), _tlb_tag4_d_47_46_347))
    tlb_tag4_d_121_48 <= tlb_tag3_q[121..48]
    tlb_tag4_d <= cat(tlb_tag4_d_121_48, tlb_tag4_d_47_46, tlb_tag4_d_45_44, tlb_tag4_d_43_0)
    tlb_tag4_wayhit_d_0_0 <= (((tlb_tag4_wayhit_q[0] == lit(0, width: 1)) & (reduce_or(tlb_wayhit) == lit(1, width: 1))) & (reduce_or(tlb_tag3_q[47..44]) == lit(1, width: 1)))
    tlb_tag4_wayhit_d <= cat(tlb_wayhit, tlb_tag4_wayhit_d_0_0)
    addr_enable_0_0 <= _ind_enable_18
    addr_enable_1_1 <= _ind_enable_18
    _addr_enable_2_2_348 = ((reduce_or(tlb_tag3_clone1_q[39..36]) & (~tlb_tag3_clone1_q[32])) | (tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[55..52] == lit(11, width: 4))))
    _addr_enable_2_2_349 = (_addr_enable_2_2_348 | ((tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[55..52] == lit(3, width: 4))) & mmucr1_q[0]))
    _addr_enable_2_2_350 = (((tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[55..52] == lit(3, width: 4))) & (~mmucr1_q[0])) & tlb_tag3_cmpmask_q[1])
    addr_enable_2_2 <= (_addr_enable_2_2_349 | _addr_enable_2_2_350)
    _addr_enable_3_3_351 = (((tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[55..52] == lit(3, width: 4))) & mmucr1_q[0]) & tlb_tag3_cmpmask_q[1])
    _addr_enable_3_3_352 = (((tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[55..52] == lit(3, width: 4))) & (~mmucr1_q[0])) & tlb_tag3_cmpmask_q[2])
    addr_enable_3_3 <= ((_addr_enable_2_2_348 | _addr_enable_3_3_351) | _addr_enable_3_3_352)
    _addr_enable_4_4_353 = (((tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[55..52] == lit(3, width: 4))) & mmucr1_q[0]) & tlb_tag3_cmpmask_q[2])
    _addr_enable_4_4_354 = (((tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[55..52] == lit(3, width: 4))) & (~mmucr1_q[0])) & tlb_tag3_cmpmask_q[3])
    addr_enable_4_4 <= ((_addr_enable_2_2_348 | _addr_enable_4_4_353) | _addr_enable_4_4_354)
    _addr_enable_5_5_355 = (((tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[55..52] == lit(3, width: 4))) & mmucr1_q[0]) & tlb_tag3_cmpmask_q[3])
    _addr_enable_5_5_356 = (((tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[55..52] == lit(3, width: 4))) & (~mmucr1_q[0])) & tlb_tag3_cmpmask_q[4])
    addr_enable_5_5 <= ((_addr_enable_2_2_348 | _addr_enable_5_5_355) | _addr_enable_5_5_356)
    addr_enable_6_6 <= (_addr_enable_2_2_348 | _addr_enable_5_5_355)
    _addr_enable_7_7_357 = (((tlb_tag3_clone1_q[35] & (tlb_tag3_clone1_q[55..52] == lit(3, width: 4))) & mmucr1_q[0]) & tlb_tag3_cmpmask_q[4])
    addr_enable_7_7 <= (_addr_enable_2_2_348 | _addr_enable_7_7_357)
    addr_enable_8_8 <= _addr_enable_2_2_348
    addr_enable <= cat(
      addr_enable_8_8, addr_enable_7_7, addr_enable_6_6, addr_enable_5_5, addr_enable_4_4,
      addr_enable_3_3, addr_enable_2_2, addr_enable_1_1, addr_enable_0_0
    )
    state_enable_0_0 <= mux(((tlb_tag3_clone1_q[39..36] != lit(0, width: 4)) & (tlb_tag3_clone1_q[32] == lit(0, width: 1))), lit(1, width: 1), ((tlb_tag3_clone1_q[35] == lit(1, width: 1)) & (tlb_tag3_clone1_q[54..52] == lit(3, width: 3))))
    _state_enable_1_1_358 = mux(((tlb_tag3_clone1_q[35] == lit(1, width: 1)) & (tlb_tag3_clone1_q[54..52] == lit(2, width: 3))), lit(1, width: 1), ((tlb_tag3_clone1_q[35] == lit(1, width: 1)) & (tlb_tag3_clone1_q[54..52] == lit(3, width: 3))))
    state_enable_1_1 <= mux(((tlb_tag3_clone1_q[39..36] != lit(0, width: 4)) & (tlb_tag3_clone1_q[32] == lit(0, width: 1))), lit(1, width: 1), _state_enable_1_1_358)
    state_enable <= cat(state_enable_1_1, state_enable_0_0)
    addr_enable_clone_0_0 <= _ind_enable_clone_21
    addr_enable_clone_1_1 <= _ind_enable_clone_21
    _addr_enable_clone_2_2_359 = ((reduce_or(tlb_tag3_clone2_q[39..36]) & (~tlb_tag3_clone2_q[32])) | (tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[55..52] == lit(11, width: 4))))
    _addr_enable_clone_2_2_360 = (_addr_enable_clone_2_2_359 | ((tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[55..52] == lit(3, width: 4))) & mmucr1_clone_q[0]))
    _addr_enable_clone_2_2_361 = ((tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[55..52] == lit(3, width: 4))) & (~mmucr1_clone_q[0]))
    addr_enable_clone_2_2 <= (_addr_enable_clone_2_2_360 | (_addr_enable_clone_2_2_361 & tlb_tag3_cmpmask_clone_q[1]))
    _addr_enable_clone_3_3_362 = (((tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[55..52] == lit(3, width: 4))) & mmucr1_clone_q[0]) & tlb_tag3_cmpmask_clone_q[1])
    addr_enable_clone_3_3 <= ((_addr_enable_clone_2_2_359 | _addr_enable_clone_3_3_362) | (_addr_enable_clone_2_2_361 & tlb_tag3_cmpmask_clone_q[2]))
    _addr_enable_clone_4_4_363 = (((tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[55..52] == lit(3, width: 4))) & mmucr1_clone_q[0]) & tlb_tag3_cmpmask_clone_q[2])
    addr_enable_clone_4_4 <= ((_addr_enable_clone_2_2_359 | _addr_enable_clone_4_4_363) | (_addr_enable_clone_2_2_361 & tlb_tag3_cmpmask_clone_q[3]))
    _addr_enable_clone_5_5_364 = (((tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[55..52] == lit(3, width: 4))) & mmucr1_clone_q[0]) & tlb_tag3_cmpmask_clone_q[3])
    addr_enable_clone_5_5 <= ((_addr_enable_clone_2_2_359 | _addr_enable_clone_5_5_364) | (_addr_enable_clone_2_2_361 & tlb_tag3_cmpmask_clone_q[4]))
    addr_enable_clone_6_6 <= (_addr_enable_clone_2_2_359 | _addr_enable_clone_5_5_364)
    _addr_enable_clone_7_7_365 = (((tlb_tag3_clone2_q[35] & (tlb_tag3_clone2_q[55..52] == lit(3, width: 4))) & mmucr1_clone_q[0]) & tlb_tag3_cmpmask_clone_q[4])
    addr_enable_clone_7_7 <= (_addr_enable_clone_2_2_359 | _addr_enable_clone_7_7_365)
    addr_enable_clone_8_8 <= _addr_enable_clone_2_2_359
    addr_enable_clone <= cat(
      addr_enable_clone_8_8, addr_enable_clone_7_7, addr_enable_clone_6_6, addr_enable_clone_5_5,
      addr_enable_clone_4_4, addr_enable_clone_3_3, addr_enable_clone_2_2, addr_enable_clone_1_1,
      addr_enable_clone_0_0
    )
    state_enable_clone_0_0 <= mux(((tlb_tag3_clone2_q[39..36] != lit(0, width: 4)) & (tlb_tag3_clone2_q[32] == lit(0, width: 1))), lit(1, width: 1), ((tlb_tag3_clone2_q[35] == lit(1, width: 1)) & (tlb_tag3_clone2_q[54..52] == lit(3, width: 3))))
    _state_enable_clone_1_1_366 = mux(((tlb_tag3_clone2_q[35] == lit(1, width: 1)) & (tlb_tag3_clone2_q[54..52] == lit(2, width: 3))), lit(1, width: 1), ((tlb_tag3_clone2_q[35] == lit(1, width: 1)) & (tlb_tag3_clone2_q[54..52] == lit(3, width: 3))))
    state_enable_clone_1_1 <= mux(((tlb_tag3_clone2_q[39..36] != lit(0, width: 4)) & (tlb_tag3_clone2_q[32] == lit(0, width: 1))), lit(1, width: 1), _state_enable_clone_1_1_366)
    state_enable_clone <= cat(state_enable_clone_1_1, state_enable_clone_0_0)
    lru_datain_d_0_0 <= reduce_xor(cat(cat(lru_datain_d_7_4, lit(0, width: 3)), (mmucr1_q[7] & tlb_tag4_q[33])))
    _lru_datain_d_7_4_367 = mux(((tlb_tag4_q[33] == lit(1, width: 1)) & (tlb_tag4_q[18] == lit(0, width: 1))), tlb_tag4_hes0_mas1_iprot, mux((tlb_tag4_q[32] == lit(1, width: 1)), tlb_tag4_ptereload_iprot, lru_tag4_dataout_q[7..4]))
    _lru_datain_d_7_4_368 = mux(((tlb_tag4_q[33] == lit(1, width: 1)) & (tlb_tag4_q[18] == lit(1, width: 1))), tlb_tag4_hes1_mas1_iprot, _lru_datain_d_7_4_367)
    lru_datain_d_7_4 <= mux((lru_update_clear_enab == lit(1, width: 1)), lit(0, width: 4), _lru_datain_d_7_4_368)
    lru_datain_d_8_8 <= reduce_xor(cat(lru_datain_d_15_12, lru_datain_d_11_9))
    lru_datain_d_11_9 <= mux((lru_update_clear_enab == lit(1, width: 1)), lit(0, width: 3), mux((lru_update_data_enab == lit(1, width: 1)), lru_update_data, lru_tag4_dataout_q[11..9]))
    _lru_datain_d_15_12_369 = mux(((tlb_tag4_q[33] == lit(1, width: 1)) & (tlb_tag4_q[18] == lit(0, width: 1))), tlb_tag4_hes0_mas1_v, mux((tlb_tag4_q[32] == lit(1, width: 1)), tlb_tag4_ptereload_v, lru_tag4_dataout_q[15..12]))
    _lru_datain_d_15_12_370 = mux(((tlb_tag4_q[33] == lit(1, width: 1)) & (tlb_tag4_q[18] == lit(1, width: 1))), tlb_tag4_hes1_mas1_v, _lru_datain_d_15_12_369)
    _lru_datain_d_15_12_371 = mux((tlb_tag4_q[35] == lit(1, width: 1)), (lru_tag4_dataout_q[15..12] & (lru_tag4_dataout_q[7..4] | (~tlb_tag4_wayhit_q[4..1]))), _lru_datain_d_15_12_370)
    lru_datain_d_15_12 <= mux((lru_update_clear_enab == lit(1, width: 1)), lit(0, width: 4), _lru_datain_d_15_12_371)
    lru_datain_d <= cat(
      lru_datain_d_15_12, lru_datain_d_11_9, lru_datain_d_8_8, lru_datain_d_7_4, lit(0, width: 3),
      lru_datain_d_0_0
    )
    lru_datain_alt_d_0_0 <= reduce_xor(cat(lru_datain_d_15_12, lru_update_data_erathit_eco))
    lru_datain_alt_d_1_1 <= reduce_xor(cat(lru_datain_d_15_12, lru_update_data_snoophit_eco))
    lru_datain_alt_d_2_2 <= reduce_xor(cat(lru_datain_d_15_12, lru_datain_alt_d_5_3))
    _lru_datain_alt_d_5_3_372 = (((tlb_tag4_q[39] == lit(1, width: 1)) | (tlb_tag4_q[38] == lit(1, width: 1))) | (tlb_tag4_q[35] == lit(1, width: 1)))
    _lru_datain_alt_d_5_3_373 = mux(_lru_update_data_enab_143, lru_update_data, mux((tlb_tag4_q[32] == lit(1, width: 1)), lru_update_data, lru_tag4_dataout_q[11..9]))
    lru_datain_alt_d_5_3 <= mux((_lru_datain_alt_d_5_3_372 & (tlb_tag4_q[32] == lit(0, width: 1))), lru_update_data_alt, _lru_datain_alt_d_5_3_373)
    lru_datain_alt_d <= cat(lru_datain_alt_d_5_3, lru_datain_alt_d_2_2, lru_datain_alt_d_1_1, lru_datain_alt_d_0_0)
    lru_calc_par_0_0 <= reduce_xor(lru_tag3_dataout_q[7..1])
    lru_calc_par_1_1 <= reduce_xor(lru_tag3_dataout_q[15..9])
    lru_calc_par <= cat(lru_calc_par_1_1, lru_calc_par_0_0)
    _lru_update_data_pt_0_0_374 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], tlb_tag4_is_sig[2]
    )
    self.LRU_UPDATE_DATA_PT_0_0 <= (_lru_update_data_pt_0_0_374 == lit(43, width: 6))
    _lru_update_data_pt_1_1_375 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[15]
    )
    self.LRU_UPDATE_DATA_PT_1_1 <= (_lru_update_data_pt_1_1_375 == lit(37, width: 6))
    _lru_update_data_pt_2_2_376 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_is_sig[3],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14]
    )
    self.LRU_UPDATE_DATA_PT_2_2 <= (_lru_update_data_pt_2_2_376 == lit(43, width: 6))
    _lru_update_data_pt_3_3_377 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[14]
    )
    self.LRU_UPDATE_DATA_PT_3_3 <= (_lru_update_data_pt_3_3_377 == lit(34, width: 6))
    _lru_update_data_pt_4_4_378 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14]
    )
    self.LRU_UPDATE_DATA_PT_4_4 <= (_lru_update_data_pt_4_4_378 == lit(2, width: 5))
    _lru_update_data_pt_5_5_379 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14]
    )
    self.LRU_UPDATE_DATA_PT_5_5 <= (_lru_update_data_pt_5_5_379 == lit(22, width: 5))
    _lru_update_data_pt_6_6_380 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14]
    )
    self.LRU_UPDATE_DATA_PT_6_6 <= (_lru_update_data_pt_6_6_380 == lit(22, width: 5))
    _lru_update_data_pt_7_7_381 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[2], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14]
    )
    self.LRU_UPDATE_DATA_PT_7_7 <= (_lru_update_data_pt_7_7_381 == lit(22, width: 5))
    _lru_update_data_pt_8_8_382 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14]
    )
    self.LRU_UPDATE_DATA_PT_8_8 <= (_lru_update_data_pt_8_8_382 == lit(22, width: 5))
    _lru_update_data_pt_9_9_383 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[13]
    )
    self.LRU_UPDATE_DATA_PT_9_9 <= (_lru_update_data_pt_9_9_383 == lit(45, width: 6))
    _lru_update_data_pt_10_10_384 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[13]
    )
    self.LRU_UPDATE_DATA_PT_10_10 <= (_lru_update_data_pt_10_10_384 == lit(78, width: 7))
    _lru_update_data_pt_11_11_385 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13]
    )
    self.LRU_UPDATE_DATA_PT_11_11 <= (_lru_update_data_pt_11_11_385 == lit(70, width: 7))
    _lru_update_data_pt_12_12_386 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[13]
    )
    self.LRU_UPDATE_DATA_PT_12_12 <= (_lru_update_data_pt_12_12_386 == lit(6, width: 6))
    _lru_update_data_pt_13_13_387 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13]
    )
    self.LRU_UPDATE_DATA_PT_13_13 <= (_lru_update_data_pt_13_13_387 == lit(94, width: 7))
    _lru_update_data_pt_14_14_388 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], tlb_tag4_wayhit_q[2],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13]
    )
    self.LRU_UPDATE_DATA_PT_14_14 <= (_lru_update_data_pt_14_14_388 == lit(78, width: 7))
    _lru_update_data_pt_15_15_389 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], tlb_tag4_wayhit_q[1],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13]
    )
    self.LRU_UPDATE_DATA_PT_15_15 <= (_lru_update_data_pt_15_15_389 == lit(78, width: 7))
    _lru_update_data_pt_16_16_390 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[12]
    )
    self.LRU_UPDATE_DATA_PT_16_16 <= (_lru_update_data_pt_16_16_390 == lit(174, width: 8))
    _lru_update_data_pt_17_17_391 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[13], lru_tag4_dataout_q[12]
    )
    self.LRU_UPDATE_DATA_PT_17_17 <= (_lru_update_data_pt_17_17_391 == lit(158, width: 8))
    _lru_update_data_pt_18_18_392 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[12]
    )
    self.LRU_UPDATE_DATA_PT_18_18 <= (_lru_update_data_pt_18_18_392 == lit(142, width: 8))
    _lru_update_data_pt_19_19_393 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[12]
    )
    self.LRU_UPDATE_DATA_PT_19_19 <= (_lru_update_data_pt_19_19_393 == lit(14, width: 7))
    _lru_update_data_pt_20_20_394 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], tlb_tag4_wayhit_q[2],
      tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[12]
    )
    self.LRU_UPDATE_DATA_PT_20_20 <= (_lru_update_data_pt_20_20_394 == lit(0x11e, width: 9))
    self.LRU_UPDATE_DATA_PT_21_21 <= (cat(tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[11]) == lit(5, width: 3))
    _lru_update_data_pt_22_22_395 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], tlb_tag4_wayhit_q[2],
      tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[11]
    )
    self.LRU_UPDATE_DATA_PT_22_22 <= (_lru_update_data_pt_22_22_395 == lit(33, width: 6))
    _lru_update_data_pt_23_23_396 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[11]
    )
    self.LRU_UPDATE_DATA_PT_23_23 <= (_lru_update_data_pt_23_23_396 == lit(55, width: 6))
    _lru_update_data_pt_24_24_397 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[11]
    )
    self.LRU_UPDATE_DATA_PT_24_24 <= (_lru_update_data_pt_24_24_397 == lit(39, width: 6))
    _lru_update_data_pt_25_25_398 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3],
      tlb_tag4_wayhit_q[2], tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[11]
    )
    self.LRU_UPDATE_DATA_PT_25_25 <= (_lru_update_data_pt_25_25_398 == lit(7, width: 9))
    _lru_update_data_pt_26_26_399 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[11]
    )
    self.LRU_UPDATE_DATA_PT_26_26 <= (_lru_update_data_pt_26_26_399 == lit(29, width: 5))
    _lru_update_data_pt_27_27_400 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[11]
    )
    self.LRU_UPDATE_DATA_PT_27_27 <= (_lru_update_data_pt_27_27_400 == lit(29, width: 5))
    self.LRU_UPDATE_DATA_PT_28_28 <= (cat(tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[10]) == lit(5, width: 3))
    _lru_update_data_pt_29_29_401 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], tlb_tag4_wayhit_q[2],
      tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_29_29 <= (_lru_update_data_pt_29_29_401 == lit(33, width: 6))
    _lru_update_data_pt_30_30_402 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_30_30 <= (_lru_update_data_pt_30_30_402 == lit(27, width: 5))
    _lru_update_data_pt_31_31_403 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_esel_sig[1], tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_31_31 <= (_lru_update_data_pt_31_31_403 == lit(27, width: 5))
    self.LRU_UPDATE_DATA_PT_32_32 <= (cat(tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], lru_tag4_dataout_q[15], lru_tag4_dataout_q[10]) == lit(11, width: 4))
    _lru_update_data_pt_33_33_404 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3],
      tlb_tag4_wayhit_q[2], tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[15], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_33_33 <= (_lru_update_data_pt_33_33_404 == lit(3, width: 8))
    _lru_update_data_pt_34_34_405 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_34_34 <= (_lru_update_data_pt_34_34_405 == lit(5, width: 6))
    _lru_update_data_pt_35_35_406 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[13], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_35_35 <= (_lru_update_data_pt_35_35_406 == lit(93, width: 7))
    _lru_update_data_pt_36_36_407 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[12], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_36_36 <= (_lru_update_data_pt_36_36_407 == lit(5, width: 6))
    _lru_update_data_pt_37_37_408 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[12], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_37_37 <= (_lru_update_data_pt_37_37_408 == lit(85, width: 7))
    _lru_update_data_pt_38_38_409 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_38_38 <= (_lru_update_data_pt_38_38_409 == lit(57, width: 6))
    _lru_update_data_pt_39_39_410 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_39_39 <= (_lru_update_data_pt_39_39_410 == lit(121, width: 7))
    _lru_update_data_pt_40_40_411 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[12], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_40_40 <= (_lru_update_data_pt_40_40_411 == lit(121, width: 7))
    _lru_update_data_pt_41_41_412 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[12], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_41_41 <= (_lru_update_data_pt_41_41_412 == lit(249, width: 8))
    _lru_update_data_pt_42_42_413 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[14], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_42_42 <= (_lru_update_data_pt_42_42_413 == lit(24, width: 5))
    _lru_update_data_pt_43_43_414 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_43_43 <= (_lru_update_data_pt_43_43_414 == lit(56, width: 6))
    _lru_update_data_pt_44_44_415 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_44_44 <= (_lru_update_data_pt_44_44_415 == lit(56, width: 6))
    _lru_update_data_pt_45_45_416 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_45_45 <= (_lru_update_data_pt_45_45_416 == lit(120, width: 7))
    _lru_update_data_pt_46_46_417 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[12], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_46_46 <= (_lru_update_data_pt_46_46_417 == lit(120, width: 7))
    _lru_update_data_pt_47_47_418 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[12], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10]
    )
    self.LRU_UPDATE_DATA_PT_47_47 <= (_lru_update_data_pt_47_47_418 == lit(248, width: 8))
    self.LRU_UPDATE_DATA_PT_48_48 <= (cat(tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[9]) == lit(5, width: 3))
    _lru_update_data_pt_49_49_419 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_is_sig[3],
      lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_49_49 <= (_lru_update_data_pt_49_49_419 == lit(17, width: 5))
    _lru_update_data_pt_50_50_420 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], tlb_tag4_wayhit_q[2],
      tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_50_50 <= (_lru_update_data_pt_50_50_420 == lit(33, width: 6))
    self.LRU_UPDATE_DATA_PT_51_51 <= (cat(tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], lru_tag4_dataout_q[15], lru_tag4_dataout_q[9]) == lit(1, width: 4))
    _lru_update_data_pt_52_52_421 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_52_52 <= (_lru_update_data_pt_52_52_421 == lit(37, width: 6))
    self.LRU_UPDATE_DATA_PT_53_53 <= (cat(tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], lru_tag4_dataout_q[14], lru_tag4_dataout_q[9]) == lit(1, width: 4))
    _lru_update_data_pt_54_54_422 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_54_54 <= (_lru_update_data_pt_54_54_422 == lit(33, width: 6))
    _lru_update_data_pt_55_55_423 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_55_55 <= (_lru_update_data_pt_55_55_423 == lit(27, width: 5))
    self.LRU_UPDATE_DATA_PT_56_56 <= (cat(tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[2], lru_tag4_dataout_q[13], lru_tag4_dataout_q[9]) == lit(11, width: 4))
    _lru_update_data_pt_57_57_424 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3],
      tlb_tag4_wayhit_q[2], tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[13], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_57_57 <= (_lru_update_data_pt_57_57_424 == lit(3, width: 8))
    _lru_update_data_pt_58_58_425 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_58_58 <= (_lru_update_data_pt_58_58_425 == lit(61, width: 6))
    _lru_update_data_pt_59_59_426 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_59_59 <= (_lru_update_data_pt_59_59_426 == lit(61, width: 7))
    _lru_update_data_pt_60_60_427 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_60_60 <= (_lru_update_data_pt_60_60_427 == lit(25, width: 5))
    _lru_update_data_pt_61_61_428 = cat(
      tlb_tag4_type_sig[0], lru_tag4_dataout_q[15], lru_tag4_dataout_q[13], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[10], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_61_61 <= (_lru_update_data_pt_61_61_428 == lit(55, width: 6))
    _lru_update_data_pt_62_62_429 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_hes_sig, lru_tag4_dataout_q[15], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[10], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_62_62 <= (_lru_update_data_pt_62_62_429 == lit(55, width: 7))
    _lru_update_data_pt_63_63_430 = cat(
      tlb_tag4_type_sig[1], lru_tag4_dataout_q[15], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10],
      lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_63_63 <= (_lru_update_data_pt_63_63_430 == lit(3, width: 5))
    _lru_update_data_pt_64_64_431 = cat(
      tlb_tag4_hes_sig, lru_tag4_dataout_q[15], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10],
      lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_64_64 <= (_lru_update_data_pt_64_64_431 == lit(19, width: 5))
    _lru_update_data_pt_65_65_432 = cat(
      tlb_tag4_type_sig[0], lru_tag4_dataout_q[14], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10],
      lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_65_65 <= (_lru_update_data_pt_65_65_432 == lit(17, width: 5))
    _lru_update_data_pt_66_66_433 = cat(
      tlb_tag4_hes_sig, lru_tag4_dataout_q[14], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10],
      lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_66_66 <= (_lru_update_data_pt_66_66_433 == lit(17, width: 5))
    _lru_update_data_pt_67_67_434 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], tlb_tag4_is_sig[2],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_67_67 <= (_lru_update_data_pt_67_67_434 == lit(62, width: 6))
    _lru_update_data_pt_68_68_435 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[12], lru_tag4_dataout_q[11], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_68_68 <= (_lru_update_data_pt_68_68_435 == lit(122, width: 7))
    _lru_update_data_pt_69_69_436 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[12], lru_tag4_dataout_q[11], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_69_69 <= (_lru_update_data_pt_69_69_436 == lit(250, width: 8))
    _lru_update_data_pt_70_70_437 = cat(
      tlb_tag4_type_sig[0], lru_tag4_dataout_q[15], lru_tag4_dataout_q[12], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[10], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_70_70 <= (_lru_update_data_pt_70_70_437 == lit(54, width: 6))
    _lru_update_data_pt_71_71_438 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_hes_sig, lru_tag4_dataout_q[15], lru_tag4_dataout_q[12],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[10], lru_tag4_dataout_q[9]
    )
    self.LRU_UPDATE_DATA_PT_71_71 <= (_lru_update_data_pt_71_71_438 == lit(54, width: 7))
    _lru_update_data_pt_72_72_439 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], tlb_tag4_is_sig[2], lru_tag4_dataout_q[15], lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_72_72 <= (_lru_update_data_pt_72_72_439 == lit(159, width: 8))
    _lru_update_data_pt_73_73_440 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[2], lru_tag4_dataout_q[15], lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_73_73 <= (_lru_update_data_pt_73_73_440 == lit(75, width: 7))
    _lru_update_data_pt_74_74_441 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_74_74 <= (_lru_update_data_pt_74_74_441 == lit(29, width: 5))
    _lru_update_data_pt_75_75_442 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_75_75 <= (_lru_update_data_pt_75_75_442 == lit(61, width: 6))
    _lru_update_data_pt_76_76_443 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[12], lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_76_76 <= (_lru_update_data_pt_76_76_443 == lit(125, width: 7))
    _lru_update_data_pt_77_77_444 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_77_77 <= (_lru_update_data_pt_77_77_444 == lit(47, width: 6))
    _lru_update_data_pt_78_78_445 = cat(
      tlb_tag4_type_sig[0], lru_tag4_dataout_q[15], lru_tag4_dataout_q[10], lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_78_78 <= (_lru_update_data_pt_78_78_445 == lit(15, width: 4))
    _lru_update_data_pt_79_79_446 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[10], lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_79_79 <= (_lru_update_data_pt_79_79_446 == lit(47, width: 6))
    _lru_update_data_pt_80_80_447 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[2], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[10], lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_80_80 <= (_lru_update_data_pt_80_80_447 == lit(55, width: 6))
    _lru_update_data_pt_81_81_448 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_wayhit_q[4], lru_tag4_dataout_q[15], lru_tag4_dataout_q[10],
      lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_81_81 <= (_lru_update_data_pt_81_81_448 == lit(15, width: 5))
    _lru_update_data_pt_82_82_449 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_wayhit_q[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[10],
      lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_82_82 <= (_lru_update_data_pt_82_82_449 == lit(7, width: 5))
    _lru_update_data_pt_83_83_450 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, lru_tag4_dataout_q[15], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[10], lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_83_83 <= (_lru_update_data_pt_83_83_450 == lit(63, width: 6))
    _lru_update_data_pt_84_84_451 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], tlb_tag4_is_sig[2],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10], lru_tag4_dataout_q[7]
    )
    self.LRU_UPDATE_DATA_PT_84_84 <= (_lru_update_data_pt_84_84_451 == lit(251, width: 8))
    self.LRU_UPDATE_DATA_PT_85_85 <= (cat(tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], lru_tag4_dataout_q[9], lru_tag4_dataout_q[7]) == lit(14, width: 4))
    _lru_update_data_pt_86_86_452 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], tlb_tag4_is_sig[2], lru_tag4_dataout_q[14], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_86_86 <= (_lru_update_data_pt_86_86_452 == lit(143, width: 8))
    _lru_update_data_pt_87_87_453 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_87_87 <= (_lru_update_data_pt_87_87_453 == lit(93, width: 7))
    _lru_update_data_pt_88_88_454 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[12], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_88_88 <= (_lru_update_data_pt_88_88_454 == lit(189, width: 8))
    _lru_update_data_pt_89_89_455 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_89_89 <= (_lru_update_data_pt_89_89_455 == lit(47, width: 6))
    _lru_update_data_pt_90_90_456 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], tlb_tag4_is_sig[2],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_90_90 <= (_lru_update_data_pt_90_90_456 == lit(249, width: 8))
    _lru_update_data_pt_91_91_457 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_is_sig[2],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_91_91 <= (_lru_update_data_pt_91_91_457 == lit(175, width: 8))
    _lru_update_data_pt_92_92_458 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[3],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_92_92 <= (_lru_update_data_pt_92_92_458 == lit(31, width: 8))
    _lru_update_data_pt_93_93_459 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[4],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[12],
      lru_tag4_dataout_q[7], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_93_93 <= (_lru_update_data_pt_93_93_459 == lit(127, width: 10))
    _lru_update_data_pt_94_94_460 = cat(
      tlb_tag4_type_sig[0], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[7], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_94_94 <= (_lru_update_data_pt_94_94_460 == lit(63, width: 6))
    _lru_update_data_pt_95_95_461 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[2], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[11], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_95_95 <= (_lru_update_data_pt_95_95_461 == lit(223, width: 8))
    _lru_update_data_pt_96_96_462 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_wayhit_q[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_96_96 <= (_lru_update_data_pt_96_96_462 == lit(63, width: 7))
    _lru_update_data_pt_97_97_463 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_97_97 <= (_lru_update_data_pt_97_97_463 == lit(34, width: 6))
    _lru_update_data_pt_98_98_464 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_98_98 <= (_lru_update_data_pt_98_98_464 == lit(22, width: 5))
    _lru_update_data_pt_99_99_465 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[4],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[13], lru_tag4_dataout_q[12], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_99_99 <= (_lru_update_data_pt_99_99_465 == lit(30, width: 8))
    _lru_update_data_pt_100_100_466 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[10], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_100_100 <= (_lru_update_data_pt_100_100_466 == lit(46, width: 6))
    _lru_update_data_pt_101_101_467 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[3],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[10], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_101_101 <= (_lru_update_data_pt_101_101_467 == lit(6, width: 7))
    _lru_update_data_pt_102_102_468 = cat(
      tlb_tag4_type_sig[0], lru_tag4_dataout_q[15], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10],
      lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_102_102 <= (_lru_update_data_pt_102_102_468 == lit(30, width: 5))
    _lru_update_data_pt_103_103_469 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, lru_tag4_dataout_q[15], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[10], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_103_103 <= (_lru_update_data_pt_103_103_469 == lit(62, width: 6))
    _lru_update_data_pt_104_104_470 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10],
      lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_104_104 <= (_lru_update_data_pt_104_104_470 == lit(24, width: 5))
    _lru_update_data_pt_105_105_471 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[10], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_105_105 <= (_lru_update_data_pt_105_105_471 == lit(56, width: 6))
    _lru_update_data_pt_106_106_472 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], lru_tag4_dataout_q[9],
      lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_106_106 <= (_lru_update_data_pt_106_106_472 == lit(22, width: 5))
    _lru_update_data_pt_107_107_473 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[9], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_107_107 <= (_lru_update_data_pt_107_107_473 == lit(30, width: 7))
    _lru_update_data_pt_108_108_474 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[13], lru_tag4_dataout_q[7],
      lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_108_108 <= (_lru_update_data_pt_108_108_474 == lit(0x17e, width: 9))
    _lru_update_data_pt_109_109_475 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[0], tlb_tag4_is_sig[3],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[12], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_109_109 <= (_lru_update_data_pt_109_109_475 == lit(158, width: 8))
    _lru_update_data_pt_110_110_476 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[12], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_110_110 <= (_lru_update_data_pt_110_110_476 == lit(62, width: 8))
    _lru_update_data_pt_111_111_477 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[2],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[13], lru_tag4_dataout_q[12], lru_tag4_dataout_q[7],
      lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_111_111 <= (_lru_update_data_pt_111_111_477 == lit(62, width: 9))
    _lru_update_data_pt_112_112_478 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[1],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[13], lru_tag4_dataout_q[12], lru_tag4_dataout_q[7],
      lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_112_112 <= (_lru_update_data_pt_112_112_478 == lit(62, width: 9))
    _lru_update_data_pt_113_113_479 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_113_113 <= (_lru_update_data_pt_113_113_479 == lit(126, width: 7))
    _lru_update_data_pt_114_114_480 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[11], lru_tag4_dataout_q[9], lru_tag4_dataout_q[7],
      lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_114_114 <= (_lru_update_data_pt_114_114_480 == lit(0x1fe, width: 9))
    _lru_update_data_pt_115_115_481 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[12],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_115_115 <= (_lru_update_data_pt_115_115_481 == lit(122, width: 7))
    _lru_update_data_pt_116_116_482 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[12], lru_tag4_dataout_q[11], lru_tag4_dataout_q[9], lru_tag4_dataout_q[7],
      lru_tag4_dataout_q[6]
    )
    self.LRU_UPDATE_DATA_PT_116_116 <= (_lru_update_data_pt_116_116_482 == lit(0x1fa, width: 9))
    _lru_update_data_pt_117_117_483 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], tlb_tag4_is_sig[2], lru_tag4_dataout_q[15], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_117_117 <= (_lru_update_data_pt_117_117_483 == lit(185, width: 8))
    _lru_update_data_pt_118_118_484 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], tlb_tag4_is_sig[2], lru_tag4_dataout_q[14], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_118_118 <= (_lru_update_data_pt_118_118_484 == lit(185, width: 8))
    _lru_update_data_pt_119_119_485 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[2], lru_tag4_dataout_q[13], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_119_119 <= (_lru_update_data_pt_119_119_485 == lit(91, width: 7))
    _lru_update_data_pt_120_120_486 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[2],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_120_120 <= (_lru_update_data_pt_120_120_486 == lit(31, width: 8))
    _lru_update_data_pt_121_121_487 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], tlb_tag4_wayhit_q[2],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[12],
      lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_121_121 <= (_lru_update_data_pt_121_121_487 == lit(0x13d, width: 9))
    self.LRU_UPDATE_DATA_PT_122_122 <= (cat(tlb_tag4_type_sig[0], lru_tag4_dataout_q[13], lru_tag4_dataout_q[9], lru_tag4_dataout_q[5]) == lit(15, width: 4))
    _lru_update_data_pt_123_123_488 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_123_123 <= (_lru_update_data_pt_123_123_488 == lit(39, width: 6))
    _lru_update_data_pt_124_124_489 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[2], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_124_124 <= (_lru_update_data_pt_124_124_489 == lit(55, width: 6))
    _lru_update_data_pt_125_125_490 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_wayhit_q[2], lru_tag4_dataout_q[13], lru_tag4_dataout_q[9],
      lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_125_125 <= (_lru_update_data_pt_125_125_490 == lit(15, width: 5))
    _lru_update_data_pt_126_126_491 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[13], lru_tag4_dataout_q[9],
      lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_126_126 <= (_lru_update_data_pt_126_126_491 == lit(7, width: 5))
    _lru_update_data_pt_127_127_492 = cat(
      tlb_tag4_type_sig[1], lru_tag4_dataout_q[15], lru_tag4_dataout_q[11], lru_tag4_dataout_q[9],
      lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_127_127 <= (_lru_update_data_pt_127_127_492 == lit(7, width: 5))
    _lru_update_data_pt_128_128_493 = cat(
      tlb_tag4_hes_sig, tlb_tag4_is_sig[3], tlb_tag4_is_sig[2], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[9], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_128_128 <= (_lru_update_data_pt_128_128_493 == lit(103, width: 7))
    _lru_update_data_pt_129_129_494 = cat(
      tlb_tag4_hes_sig, tlb_tag4_is_sig[3], tlb_tag4_is_sig[2], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[9], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_129_129 <= (_lru_update_data_pt_129_129_494 == lit(103, width: 7))
    _lru_update_data_pt_130_130_495 = cat(
      tlb_tag4_type_sig[0], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_130_130 <= (_lru_update_data_pt_130_130_495 == lit(55, width: 6))
    _lru_update_data_pt_131_131_496 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, lru_tag4_dataout_q[13], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_131_131 <= (_lru_update_data_pt_131_131_496 == lit(59, width: 6))
    _lru_update_data_pt_132_132_497 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_132_132 <= (_lru_update_data_pt_132_132_497 == lit(78, width: 7))
    _lru_update_data_pt_133_133_498 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[14], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_133_133 <= (_lru_update_data_pt_133_133_498 == lit(70, width: 7))
    _lru_update_data_pt_134_134_499 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[4],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_134_134 <= (_lru_update_data_pt_134_134_499 == lit(14, width: 7))
    _lru_update_data_pt_135_135_500 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[3],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_135_135 <= (_lru_update_data_pt_135_135_500 == lit(14, width: 7))
    _lru_update_data_pt_136_136_501 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], tlb_tag4_wayhit_q[2],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_136_136 <= (_lru_update_data_pt_136_136_501 == lit(78, width: 7))
    _lru_update_data_pt_137_137_502 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[10], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_137_137 <= (_lru_update_data_pt_137_137_502 == lit(58, width: 6))
    _lru_update_data_pt_138_138_503 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[10], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_138_138 <= (_lru_update_data_pt_138_138_503 == lit(122, width: 7))
    _lru_update_data_pt_139_139_504 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[14], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[10], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_139_139 <= (_lru_update_data_pt_139_139_504 == lit(56, width: 6))
    _lru_update_data_pt_140_140_505 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[10], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_140_140 <= (_lru_update_data_pt_140_140_505 == lit(120, width: 7))
    _lru_update_data_pt_141_141_506 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[2], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[6], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_141_141 <= (_lru_update_data_pt_141_141_506 == lit(94, width: 7))
    _lru_update_data_pt_142_142_507 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6],
      lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_142_142 <= (_lru_update_data_pt_142_142_507 == lit(0x17e, width: 9))
    _lru_update_data_pt_143_143_508 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[2], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_143_143 <= (_lru_update_data_pt_143_143_508 == lit(62, width: 8))
    _lru_update_data_pt_144_144_509 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[1],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6],
      lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_144_144 <= (_lru_update_data_pt_144_144_509 == lit(62, width: 9))
    _lru_update_data_pt_145_145_510 = cat(
      tlb_tag4_hes_sig, lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6], lru_tag4_dataout_q[5]
    )
    self.LRU_UPDATE_DATA_PT_145_145 <= (_lru_update_data_pt_145_145_510 == lit(254, width: 8))
    _lru_update_data_pt_146_146_511 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_146_146 <= (_lru_update_data_pt_146_146_511 == lit(42, width: 6))
    _lru_update_data_pt_147_147_512 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], tlb_tag4_wayhit_q[1],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_147_147 <= (_lru_update_data_pt_147_147_512 == lit(78, width: 7))
    _lru_update_data_pt_148_148_513 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[2],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_148_148 <= (_lru_update_data_pt_148_148_513 == lit(30, width: 8))
    _lru_update_data_pt_149_149_514 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3], tlb_tag4_wayhit_q[2],
      tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_149_149 <= (_lru_update_data_pt_149_149_514 == lit(0x11e, width: 9))
    _lru_update_data_pt_150_150_515 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_150_150 <= (_lru_update_data_pt_150_150_515 == lit(38, width: 6))
    _lru_update_data_pt_151_151_516 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[1],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[9], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_151_151 <= (_lru_update_data_pt_151_151_516 == lit(6, width: 7))
    _lru_update_data_pt_152_152_517 = cat(
      tlb_tag4_type_sig[0], lru_tag4_dataout_q[13], lru_tag4_dataout_q[11], lru_tag4_dataout_q[9],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_152_152 <= (_lru_update_data_pt_152_152_517 == lit(26, width: 5))
    _lru_update_data_pt_153_153_518 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, lru_tag4_dataout_q[13], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_153_153 <= (_lru_update_data_pt_153_153_518 == lit(58, width: 6))
    _lru_update_data_pt_154_154_519 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[11], lru_tag4_dataout_q[9],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_154_154 <= (_lru_update_data_pt_154_154_519 == lit(28, width: 5))
    _lru_update_data_pt_155_155_520 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_155_155 <= (_lru_update_data_pt_155_155_520 == lit(60, width: 6))
    _lru_update_data_pt_156_156_521 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_156_156 <= (_lru_update_data_pt_156_156_521 == lit(0x15e, width: 9))
    _lru_update_data_pt_157_157_522 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[2],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_157_157 <= (_lru_update_data_pt_157_157_522 == lit(62, width: 9))
    _lru_update_data_pt_158_158_523 = cat(
      tlb_tag4_hes_sig, lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[11],
      lru_tag4_dataout_q[9], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_158_158 <= (_lru_update_data_pt_158_158_523 == lit(246, width: 8))
    _lru_update_data_pt_159_159_524 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[13], lru_tag4_dataout_q[5],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_159_159 <= (_lru_update_data_pt_159_159_524 == lit(0x13e, width: 9))
    _lru_update_data_pt_160_160_525 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_esel_sig[1], tlb_tag4_esel_sig[0],
      tlb_tag4_is_sig[3], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[5],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_160_160 <= (_lru_update_data_pt_160_160_525 == lit(0x11e, width: 9))
    _lru_update_data_pt_161_161_526 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[4],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[5],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_161_161 <= (_lru_update_data_pt_161_161_526 == lit(62, width: 9))
    _lru_update_data_pt_162_162_527 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[3],
      lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[5],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_162_162 <= (_lru_update_data_pt_162_162_527 == lit(62, width: 9))
    _lru_update_data_pt_163_163_528 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[3],
      tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[15], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[5], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_163_163 <= (_lru_update_data_pt_163_163_528 == lit(62, width: 10))
    _lru_update_data_pt_164_164_529 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[15], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[10], lru_tag4_dataout_q[5], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_164_164 <= (_lru_update_data_pt_164_164_529 == lit(246, width: 8))
    _lru_update_data_pt_165_165_530 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10], lru_tag4_dataout_q[5],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_165_165 <= (_lru_update_data_pt_165_165_530 == lit(0x1f6, width: 9))
    _lru_update_data_pt_166_166_531 = cat(
      tlb_tag4_type_sig[0], tlb_tag4_is_sig[3], lru_tag4_dataout_q[14], lru_tag4_dataout_q[13],
      lru_tag4_dataout_q[11], lru_tag4_dataout_q[10], lru_tag4_dataout_q[5], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_166_166 <= (_lru_update_data_pt_166_166_531 == lit(242, width: 8))
    _lru_update_data_pt_167_167_532 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_hes_sig, tlb_tag4_is_sig[3], lru_tag4_dataout_q[14],
      lru_tag4_dataout_q[13], lru_tag4_dataout_q[11], lru_tag4_dataout_q[10], lru_tag4_dataout_q[5],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_167_167 <= (_lru_update_data_pt_167_167_532 == lit(0x1f2, width: 9))
    _lru_update_data_pt_168_168_533 = cat(
      tlb_tag4_type_sig[3], tlb_tag4_wayhit_q[4], tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[6], lru_tag4_dataout_q[5],
      lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_168_168 <= (_lru_update_data_pt_168_168_533 == lit(0x17e, width: 9))
    _lru_update_data_pt_169_169_534 = cat(
      tlb_tag4_type_sig[1], tlb_tag4_type_sig[0], tlb_tag4_wayhit_q[1], lru_tag4_dataout_q[15],
      lru_tag4_dataout_q[14], lru_tag4_dataout_q[13], lru_tag4_dataout_q[7], lru_tag4_dataout_q[6],
      lru_tag4_dataout_q[5], lru_tag4_dataout_q[4]
    )
    self.LRU_UPDATE_DATA_PT_169_169 <= (_lru_update_data_pt_169_169_534 == lit(254, width: 10))
    self.LRU_UPDATE_DATA_PT <= cat(
      self.LRU_UPDATE_DATA_PT_169_169, self.LRU_UPDATE_DATA_PT_168_168,
      self.LRU_UPDATE_DATA_PT_167_167, self.LRU_UPDATE_DATA_PT_166_166,
      self.LRU_UPDATE_DATA_PT_165_165, self.LRU_UPDATE_DATA_PT_164_164,
      self.LRU_UPDATE_DATA_PT_163_163, self.LRU_UPDATE_DATA_PT_162_162,
      self.LRU_UPDATE_DATA_PT_161_161, self.LRU_UPDATE_DATA_PT_160_160,
      self.LRU_UPDATE_DATA_PT_159_159, self.LRU_UPDATE_DATA_PT_158_158,
      self.LRU_UPDATE_DATA_PT_157_157, self.LRU_UPDATE_DATA_PT_156_156,
      self.LRU_UPDATE_DATA_PT_155_155, self.LRU_UPDATE_DATA_PT_154_154,
      self.LRU_UPDATE_DATA_PT_153_153, self.LRU_UPDATE_DATA_PT_152_152,
      self.LRU_UPDATE_DATA_PT_151_151, self.LRU_UPDATE_DATA_PT_150_150,
      self.LRU_UPDATE_DATA_PT_149_149, self.LRU_UPDATE_DATA_PT_148_148,
      self.LRU_UPDATE_DATA_PT_147_147, self.LRU_UPDATE_DATA_PT_146_146,
      self.LRU_UPDATE_DATA_PT_145_145, self.LRU_UPDATE_DATA_PT_144_144,
      self.LRU_UPDATE_DATA_PT_143_143, self.LRU_UPDATE_DATA_PT_142_142,
      self.LRU_UPDATE_DATA_PT_141_141, self.LRU_UPDATE_DATA_PT_140_140,
      self.LRU_UPDATE_DATA_PT_139_139, self.LRU_UPDATE_DATA_PT_138_138,
      self.LRU_UPDATE_DATA_PT_137_137, self.LRU_UPDATE_DATA_PT_136_136,
      self.LRU_UPDATE_DATA_PT_135_135, self.LRU_UPDATE_DATA_PT_134_134,
      self.LRU_UPDATE_DATA_PT_133_133, self.LRU_UPDATE_DATA_PT_132_132,
      self.LRU_UPDATE_DATA_PT_131_131, self.LRU_UPDATE_DATA_PT_130_130,
      self.LRU_UPDATE_DATA_PT_129_129, self.LRU_UPDATE_DATA_PT_128_128,
      self.LRU_UPDATE_DATA_PT_127_127, self.LRU_UPDATE_DATA_PT_126_126,
      self.LRU_UPDATE_DATA_PT_125_125, self.LRU_UPDATE_DATA_PT_124_124,
      self.LRU_UPDATE_DATA_PT_123_123, self.LRU_UPDATE_DATA_PT_122_122,
      self.LRU_UPDATE_DATA_PT_121_121, self.LRU_UPDATE_DATA_PT_120_120,
      self.LRU_UPDATE_DATA_PT_119_119, self.LRU_UPDATE_DATA_PT_118_118,
      self.LRU_UPDATE_DATA_PT_117_117, self.LRU_UPDATE_DATA_PT_116_116,
      self.LRU_UPDATE_DATA_PT_115_115, self.LRU_UPDATE_DATA_PT_114_114,
      self.LRU_UPDATE_DATA_PT_113_113, self.LRU_UPDATE_DATA_PT_112_112,
      self.LRU_UPDATE_DATA_PT_111_111, self.LRU_UPDATE_DATA_PT_110_110,
      self.LRU_UPDATE_DATA_PT_109_109, self.LRU_UPDATE_DATA_PT_108_108,
      self.LRU_UPDATE_DATA_PT_107_107, self.LRU_UPDATE_DATA_PT_106_106,
      self.LRU_UPDATE_DATA_PT_105_105, self.LRU_UPDATE_DATA_PT_104_104,
      self.LRU_UPDATE_DATA_PT_103_103, self.LRU_UPDATE_DATA_PT_102_102,
      self.LRU_UPDATE_DATA_PT_101_101, self.LRU_UPDATE_DATA_PT_100_100, self.LRU_UPDATE_DATA_PT_99_99,
      self.LRU_UPDATE_DATA_PT_98_98, self.LRU_UPDATE_DATA_PT_97_97, self.LRU_UPDATE_DATA_PT_96_96,
      self.LRU_UPDATE_DATA_PT_95_95, self.LRU_UPDATE_DATA_PT_94_94, self.LRU_UPDATE_DATA_PT_93_93,
      self.LRU_UPDATE_DATA_PT_92_92, self.LRU_UPDATE_DATA_PT_91_91, self.LRU_UPDATE_DATA_PT_90_90,
      self.LRU_UPDATE_DATA_PT_89_89, self.LRU_UPDATE_DATA_PT_88_88, self.LRU_UPDATE_DATA_PT_87_87,
      self.LRU_UPDATE_DATA_PT_86_86, self.LRU_UPDATE_DATA_PT_85_85, self.LRU_UPDATE_DATA_PT_84_84,
      self.LRU_UPDATE_DATA_PT_83_83, self.LRU_UPDATE_DATA_PT_82_82, self.LRU_UPDATE_DATA_PT_81_81,
      self.LRU_UPDATE_DATA_PT_80_80, self.LRU_UPDATE_DATA_PT_79_79, self.LRU_UPDATE_DATA_PT_78_78,
      self.LRU_UPDATE_DATA_PT_77_77, self.LRU_UPDATE_DATA_PT_76_76, self.LRU_UPDATE_DATA_PT_75_75,
      self.LRU_UPDATE_DATA_PT_74_74, self.LRU_UPDATE_DATA_PT_73_73, self.LRU_UPDATE_DATA_PT_72_72,
      self.LRU_UPDATE_DATA_PT_71_71, self.LRU_UPDATE_DATA_PT_70_70, self.LRU_UPDATE_DATA_PT_69_69,
      self.LRU_UPDATE_DATA_PT_68_68, self.LRU_UPDATE_DATA_PT_67_67, self.LRU_UPDATE_DATA_PT_66_66,
      self.LRU_UPDATE_DATA_PT_65_65, self.LRU_UPDATE_DATA_PT_64_64, self.LRU_UPDATE_DATA_PT_63_63,
      self.LRU_UPDATE_DATA_PT_62_62, self.LRU_UPDATE_DATA_PT_61_61, self.LRU_UPDATE_DATA_PT_60_60,
      self.LRU_UPDATE_DATA_PT_59_59, self.LRU_UPDATE_DATA_PT_58_58, self.LRU_UPDATE_DATA_PT_57_57,
      self.LRU_UPDATE_DATA_PT_56_56, self.LRU_UPDATE_DATA_PT_55_55, self.LRU_UPDATE_DATA_PT_54_54,
      self.LRU_UPDATE_DATA_PT_53_53, self.LRU_UPDATE_DATA_PT_52_52, self.LRU_UPDATE_DATA_PT_51_51,
      self.LRU_UPDATE_DATA_PT_50_50, self.LRU_UPDATE_DATA_PT_49_49, self.LRU_UPDATE_DATA_PT_48_48,
      self.LRU_UPDATE_DATA_PT_47_47, self.LRU_UPDATE_DATA_PT_46_46, self.LRU_UPDATE_DATA_PT_45_45,
      self.LRU_UPDATE_DATA_PT_44_44, self.LRU_UPDATE_DATA_PT_43_43, self.LRU_UPDATE_DATA_PT_42_42,
      self.LRU_UPDATE_DATA_PT_41_41, self.LRU_UPDATE_DATA_PT_40_40, self.LRU_UPDATE_DATA_PT_39_39,
      self.LRU_UPDATE_DATA_PT_38_38, self.LRU_UPDATE_DATA_PT_37_37, self.LRU_UPDATE_DATA_PT_36_36,
      self.LRU_UPDATE_DATA_PT_35_35, self.LRU_UPDATE_DATA_PT_34_34, self.LRU_UPDATE_DATA_PT_33_33,
      self.LRU_UPDATE_DATA_PT_32_32, self.LRU_UPDATE_DATA_PT_31_31, self.LRU_UPDATE_DATA_PT_30_30,
      self.LRU_UPDATE_DATA_PT_29_29, self.LRU_UPDATE_DATA_PT_28_28, self.LRU_UPDATE_DATA_PT_27_27,
      self.LRU_UPDATE_DATA_PT_26_26, self.LRU_UPDATE_DATA_PT_25_25, self.LRU_UPDATE_DATA_PT_24_24,
      self.LRU_UPDATE_DATA_PT_23_23, self.LRU_UPDATE_DATA_PT_22_22, self.LRU_UPDATE_DATA_PT_21_21,
      self.LRU_UPDATE_DATA_PT_20_20, self.LRU_UPDATE_DATA_PT_19_19, self.LRU_UPDATE_DATA_PT_18_18,
      self.LRU_UPDATE_DATA_PT_17_17, self.LRU_UPDATE_DATA_PT_16_16, self.LRU_UPDATE_DATA_PT_15_15,
      self.LRU_UPDATE_DATA_PT_14_14, self.LRU_UPDATE_DATA_PT_13_13, self.LRU_UPDATE_DATA_PT_12_12,
      self.LRU_UPDATE_DATA_PT_11_11, self.LRU_UPDATE_DATA_PT_10_10, self.LRU_UPDATE_DATA_PT_9_9,
      self.LRU_UPDATE_DATA_PT_8_8, self.LRU_UPDATE_DATA_PT_7_7, self.LRU_UPDATE_DATA_PT_6_6,
      self.LRU_UPDATE_DATA_PT_5_5, self.LRU_UPDATE_DATA_PT_4_4, self.LRU_UPDATE_DATA_PT_3_3,
      self.LRU_UPDATE_DATA_PT_2_2, self.LRU_UPDATE_DATA_PT_1_1, self.LRU_UPDATE_DATA_PT_0_0
    )
    _lru_update_data_0_0_535 = ((self.LRU_UPDATE_DATA_PT_169_169 | self.LRU_UPDATE_DATA_PT_168_168) | self.LRU_UPDATE_DATA_PT_167_167)
    _lru_update_data_0_0_536 = ((_lru_update_data_0_0_535 | self.LRU_UPDATE_DATA_PT_166_166) | self.LRU_UPDATE_DATA_PT_165_165)
    _lru_update_data_0_0_537 = ((_lru_update_data_0_0_536 | self.LRU_UPDATE_DATA_PT_164_164) | self.LRU_UPDATE_DATA_PT_163_163)
    _lru_update_data_0_0_538 = ((_lru_update_data_0_0_537 | self.LRU_UPDATE_DATA_PT_162_162) | self.LRU_UPDATE_DATA_PT_161_161)
    _lru_update_data_0_0_539 = ((_lru_update_data_0_0_538 | self.LRU_UPDATE_DATA_PT_160_160) | self.LRU_UPDATE_DATA_PT_159_159)
    _lru_update_data_0_0_540 = ((_lru_update_data_0_0_539 | self.LRU_UPDATE_DATA_PT_155_155) | self.LRU_UPDATE_DATA_PT_154_154)
    _lru_update_data_0_0_541 = ((_lru_update_data_0_0_540 | self.LRU_UPDATE_DATA_PT_153_153) | self.LRU_UPDATE_DATA_PT_152_152)
    _lru_update_data_0_0_542 = ((_lru_update_data_0_0_541 | self.LRU_UPDATE_DATA_PT_151_151) | self.LRU_UPDATE_DATA_PT_150_150)
    _lru_update_data_0_0_543 = ((_lru_update_data_0_0_542 | self.LRU_UPDATE_DATA_PT_149_149) | self.LRU_UPDATE_DATA_PT_148_148)
    _lru_update_data_0_0_544 = ((_lru_update_data_0_0_543 | self.LRU_UPDATE_DATA_PT_146_146) | self.LRU_UPDATE_DATA_PT_131_131)
    _lru_update_data_0_0_545 = ((_lru_update_data_0_0_544 | self.LRU_UPDATE_DATA_PT_130_130) | self.LRU_UPDATE_DATA_PT_129_129)
    _lru_update_data_0_0_546 = ((_lru_update_data_0_0_545 | self.LRU_UPDATE_DATA_PT_128_128) | self.LRU_UPDATE_DATA_PT_127_127)
    _lru_update_data_0_0_547 = ((_lru_update_data_0_0_546 | self.LRU_UPDATE_DATA_PT_126_126) | self.LRU_UPDATE_DATA_PT_125_125)
    _lru_update_data_0_0_548 = ((_lru_update_data_0_0_547 | self.LRU_UPDATE_DATA_PT_124_124) | self.LRU_UPDATE_DATA_PT_123_123)
    _lru_update_data_0_0_549 = ((_lru_update_data_0_0_548 | self.LRU_UPDATE_DATA_PT_122_122) | self.LRU_UPDATE_DATA_PT_121_121)
    _lru_update_data_0_0_550 = ((_lru_update_data_0_0_549 | self.LRU_UPDATE_DATA_PT_120_120) | self.LRU_UPDATE_DATA_PT_119_119)
    _lru_update_data_0_0_551 = ((_lru_update_data_0_0_550 | self.LRU_UPDATE_DATA_PT_118_118) | self.LRU_UPDATE_DATA_PT_117_117)
    _lru_update_data_0_0_552 = ((_lru_update_data_0_0_551 | self.LRU_UPDATE_DATA_PT_107_107) | self.LRU_UPDATE_DATA_PT_106_106)
    _lru_update_data_0_0_553 = (((_lru_update_data_0_0_552 | self.LRU_UPDATE_DATA_PT_88_88) | self.LRU_UPDATE_DATA_PT_85_85) | self.LRU_UPDATE_DATA_PT_76_76)
    _lru_update_data_0_0_554 = (((_lru_update_data_0_0_553 | self.LRU_UPDATE_DATA_PT_69_69) | self.LRU_UPDATE_DATA_PT_68_68) | self.LRU_UPDATE_DATA_PT_67_67)
    _lru_update_data_0_0_555 = (((_lru_update_data_0_0_554 | self.LRU_UPDATE_DATA_PT_66_66) | self.LRU_UPDATE_DATA_PT_65_65) | self.LRU_UPDATE_DATA_PT_64_64)
    _lru_update_data_0_0_556 = (((_lru_update_data_0_0_555 | self.LRU_UPDATE_DATA_PT_63_63) | self.LRU_UPDATE_DATA_PT_60_60) | self.LRU_UPDATE_DATA_PT_57_57)
    _lru_update_data_0_0_557 = (((_lru_update_data_0_0_556 | self.LRU_UPDATE_DATA_PT_56_56) | self.LRU_UPDATE_DATA_PT_55_55) | self.LRU_UPDATE_DATA_PT_54_54)
    _lru_update_data_0_0_558 = (((_lru_update_data_0_0_557 | self.LRU_UPDATE_DATA_PT_53_53) | self.LRU_UPDATE_DATA_PT_52_52) | self.LRU_UPDATE_DATA_PT_51_51)
    _lru_update_data_0_0_559 = (((_lru_update_data_0_0_558 | self.LRU_UPDATE_DATA_PT_50_50) | self.LRU_UPDATE_DATA_PT_49_49) | self.LRU_UPDATE_DATA_PT_48_48)
    _lru_update_data_0_0_560 = (((_lru_update_data_0_0_559 | self.LRU_UPDATE_DATA_PT_47_47) | self.LRU_UPDATE_DATA_PT_46_46) | self.LRU_UPDATE_DATA_PT_41_41)
    _lru_update_data_0_0_561 = (((_lru_update_data_0_0_560 | self.LRU_UPDATE_DATA_PT_40_40) | self.LRU_UPDATE_DATA_PT_20_20) | self.LRU_UPDATE_DATA_PT_19_19)
    _lru_update_data_0_0_562 = (((_lru_update_data_0_0_561 | self.LRU_UPDATE_DATA_PT_18_18) | self.LRU_UPDATE_DATA_PT_17_17) | self.LRU_UPDATE_DATA_PT_16_16)
    lru_update_data_0_0 <= ((_lru_update_data_0_0_562 | self.LRU_UPDATE_DATA_PT_9_9) | self.LRU_UPDATE_DATA_PT_0_0)
    _lru_update_data_1_1_563 = ((self.LRU_UPDATE_DATA_PT_116_116 | self.LRU_UPDATE_DATA_PT_115_115) | self.LRU_UPDATE_DATA_PT_114_114)
    _lru_update_data_1_1_564 = ((_lru_update_data_1_1_563 | self.LRU_UPDATE_DATA_PT_113_113) | self.LRU_UPDATE_DATA_PT_112_112)
    _lru_update_data_1_1_565 = ((_lru_update_data_1_1_564 | self.LRU_UPDATE_DATA_PT_111_111) | self.LRU_UPDATE_DATA_PT_110_110)
    _lru_update_data_1_1_566 = ((_lru_update_data_1_1_565 | self.LRU_UPDATE_DATA_PT_109_109) | self.LRU_UPDATE_DATA_PT_108_108)
    _lru_update_data_1_1_567 = ((_lru_update_data_1_1_566 | self.LRU_UPDATE_DATA_PT_105_105) | self.LRU_UPDATE_DATA_PT_104_104)
    _lru_update_data_1_1_568 = ((_lru_update_data_1_1_567 | self.LRU_UPDATE_DATA_PT_103_103) | self.LRU_UPDATE_DATA_PT_102_102)
    _lru_update_data_1_1_569 = ((_lru_update_data_1_1_568 | self.LRU_UPDATE_DATA_PT_101_101) | self.LRU_UPDATE_DATA_PT_100_100)
    _lru_update_data_1_1_570 = (((_lru_update_data_1_1_569 | self.LRU_UPDATE_DATA_PT_99_99) | self.LRU_UPDATE_DATA_PT_98_98) | self.LRU_UPDATE_DATA_PT_97_97)
    _lru_update_data_1_1_571 = (((_lru_update_data_1_1_570 | self.LRU_UPDATE_DATA_PT_93_93) | self.LRU_UPDATE_DATA_PT_90_90) | self.LRU_UPDATE_DATA_PT_86_86)
    _lru_update_data_1_1_572 = (((_lru_update_data_1_1_571 | self.LRU_UPDATE_DATA_PT_83_83) | self.LRU_UPDATE_DATA_PT_82_82) | self.LRU_UPDATE_DATA_PT_81_81)
    _lru_update_data_1_1_573 = (((_lru_update_data_1_1_572 | self.LRU_UPDATE_DATA_PT_80_80) | self.LRU_UPDATE_DATA_PT_79_79) | self.LRU_UPDATE_DATA_PT_78_78)
    _lru_update_data_1_1_574 = (((_lru_update_data_1_1_573 | self.LRU_UPDATE_DATA_PT_74_74) | self.LRU_UPDATE_DATA_PT_73_73) | self.LRU_UPDATE_DATA_PT_71_71)
    _lru_update_data_1_1_575 = (((_lru_update_data_1_1_574 | self.LRU_UPDATE_DATA_PT_70_70) | self.LRU_UPDATE_DATA_PT_62_62) | self.LRU_UPDATE_DATA_PT_61_61)
    _lru_update_data_1_1_576 = (((_lru_update_data_1_1_575 | self.LRU_UPDATE_DATA_PT_43_43) | self.LRU_UPDATE_DATA_PT_42_42) | self.LRU_UPDATE_DATA_PT_37_37)
    _lru_update_data_1_1_577 = (((_lru_update_data_1_1_576 | self.LRU_UPDATE_DATA_PT_36_36) | self.LRU_UPDATE_DATA_PT_35_35) | self.LRU_UPDATE_DATA_PT_34_34)
    _lru_update_data_1_1_578 = (((_lru_update_data_1_1_577 | self.LRU_UPDATE_DATA_PT_33_33) | self.LRU_UPDATE_DATA_PT_32_32) | self.LRU_UPDATE_DATA_PT_31_31)
    _lru_update_data_1_1_579 = (((_lru_update_data_1_1_578 | self.LRU_UPDATE_DATA_PT_30_30) | self.LRU_UPDATE_DATA_PT_29_29) | self.LRU_UPDATE_DATA_PT_28_28)
    _lru_update_data_1_1_580 = (((_lru_update_data_1_1_579 | self.LRU_UPDATE_DATA_PT_27_27) | self.LRU_UPDATE_DATA_PT_26_26) | self.LRU_UPDATE_DATA_PT_8_8)
    _lru_update_data_1_1_581 = (((_lru_update_data_1_1_580 | self.LRU_UPDATE_DATA_PT_7_7) | self.LRU_UPDATE_DATA_PT_6_6) | self.LRU_UPDATE_DATA_PT_5_5)
    lru_update_data_1_1 <= (((_lru_update_data_1_1_581 | self.LRU_UPDATE_DATA_PT_4_4) | self.LRU_UPDATE_DATA_PT_3_3) | self.LRU_UPDATE_DATA_PT_1_1)
    _lru_update_data_2_2_582 = ((_lru_update_data_0_0_536 | self.LRU_UPDATE_DATA_PT_164_164) | self.LRU_UPDATE_DATA_PT_162_162)
    _lru_update_data_2_2_583 = ((_lru_update_data_2_2_582 | self.LRU_UPDATE_DATA_PT_161_161) | self.LRU_UPDATE_DATA_PT_160_160)
    _lru_update_data_2_2_584 = ((_lru_update_data_2_2_583 | self.LRU_UPDATE_DATA_PT_159_159) | self.LRU_UPDATE_DATA_PT_158_158)
    _lru_update_data_2_2_585 = ((_lru_update_data_2_2_584 | self.LRU_UPDATE_DATA_PT_157_157) | self.LRU_UPDATE_DATA_PT_156_156)
    _lru_update_data_2_2_586 = ((_lru_update_data_2_2_585 | self.LRU_UPDATE_DATA_PT_147_147) | self.LRU_UPDATE_DATA_PT_145_145)
    _lru_update_data_2_2_587 = ((_lru_update_data_2_2_586 | self.LRU_UPDATE_DATA_PT_144_144) | self.LRU_UPDATE_DATA_PT_143_143)
    _lru_update_data_2_2_588 = ((_lru_update_data_2_2_587 | self.LRU_UPDATE_DATA_PT_142_142) | self.LRU_UPDATE_DATA_PT_141_141)
    _lru_update_data_2_2_589 = ((_lru_update_data_2_2_588 | self.LRU_UPDATE_DATA_PT_140_140) | self.LRU_UPDATE_DATA_PT_139_139)
    _lru_update_data_2_2_590 = ((_lru_update_data_2_2_589 | self.LRU_UPDATE_DATA_PT_138_138) | self.LRU_UPDATE_DATA_PT_137_137)
    _lru_update_data_2_2_591 = ((_lru_update_data_2_2_590 | self.LRU_UPDATE_DATA_PT_136_136) | self.LRU_UPDATE_DATA_PT_135_135)
    _lru_update_data_2_2_592 = ((_lru_update_data_2_2_591 | self.LRU_UPDATE_DATA_PT_134_134) | self.LRU_UPDATE_DATA_PT_133_133)
    _lru_update_data_2_2_593 = ((_lru_update_data_2_2_592 | self.LRU_UPDATE_DATA_PT_132_132) | self.LRU_UPDATE_DATA_PT_121_121)
    _lru_update_data_2_2_594 = (((_lru_update_data_2_2_593 | self.LRU_UPDATE_DATA_PT_96_96) | self.LRU_UPDATE_DATA_PT_95_95) | self.LRU_UPDATE_DATA_PT_94_94)
    _lru_update_data_2_2_595 = (((_lru_update_data_2_2_594 | self.LRU_UPDATE_DATA_PT_93_93) | self.LRU_UPDATE_DATA_PT_92_92) | self.LRU_UPDATE_DATA_PT_91_91)
    _lru_update_data_2_2_596 = (((_lru_update_data_2_2_595 | self.LRU_UPDATE_DATA_PT_90_90) | self.LRU_UPDATE_DATA_PT_89_89) | self.LRU_UPDATE_DATA_PT_88_88)
    _lru_update_data_2_2_597 = (((_lru_update_data_2_2_596 | self.LRU_UPDATE_DATA_PT_87_87) | self.LRU_UPDATE_DATA_PT_86_86) | self.LRU_UPDATE_DATA_PT_84_84)
    _lru_update_data_2_2_598 = (((_lru_update_data_2_2_597 | self.LRU_UPDATE_DATA_PT_77_77) | self.LRU_UPDATE_DATA_PT_76_76) | self.LRU_UPDATE_DATA_PT_75_75)
    _lru_update_data_2_2_599 = (((_lru_update_data_2_2_598 | self.LRU_UPDATE_DATA_PT_72_72) | self.LRU_UPDATE_DATA_PT_69_69) | self.LRU_UPDATE_DATA_PT_68_68)
    _lru_update_data_2_2_600 = (((_lru_update_data_2_2_599 | self.LRU_UPDATE_DATA_PT_59_59) | self.LRU_UPDATE_DATA_PT_58_58) | self.LRU_UPDATE_DATA_PT_47_47)
    _lru_update_data_2_2_601 = (((_lru_update_data_2_2_600 | self.LRU_UPDATE_DATA_PT_46_46) | self.LRU_UPDATE_DATA_PT_45_45) | self.LRU_UPDATE_DATA_PT_44_44)
    _lru_update_data_2_2_602 = (((_lru_update_data_2_2_601 | self.LRU_UPDATE_DATA_PT_41_41) | self.LRU_UPDATE_DATA_PT_40_40) | self.LRU_UPDATE_DATA_PT_39_39)
    _lru_update_data_2_2_603 = (((_lru_update_data_2_2_602 | self.LRU_UPDATE_DATA_PT_38_38) | self.LRU_UPDATE_DATA_PT_25_25) | self.LRU_UPDATE_DATA_PT_24_24)
    _lru_update_data_2_2_604 = (((_lru_update_data_2_2_603 | self.LRU_UPDATE_DATA_PT_23_23) | self.LRU_UPDATE_DATA_PT_22_22) | self.LRU_UPDATE_DATA_PT_21_21)
    _lru_update_data_2_2_605 = (((_lru_update_data_2_2_604 | self.LRU_UPDATE_DATA_PT_20_20) | self.LRU_UPDATE_DATA_PT_19_19) | self.LRU_UPDATE_DATA_PT_18_18)
    _lru_update_data_2_2_606 = (((_lru_update_data_2_2_605 | self.LRU_UPDATE_DATA_PT_17_17) | self.LRU_UPDATE_DATA_PT_16_16) | self.LRU_UPDATE_DATA_PT_15_15)
    _lru_update_data_2_2_607 = (((_lru_update_data_2_2_606 | self.LRU_UPDATE_DATA_PT_14_14) | self.LRU_UPDATE_DATA_PT_13_13) | self.LRU_UPDATE_DATA_PT_12_12)
    lru_update_data_2_2 <= (((_lru_update_data_2_2_607 | self.LRU_UPDATE_DATA_PT_11_11) | self.LRU_UPDATE_DATA_PT_10_10) | self.LRU_UPDATE_DATA_PT_2_2)
    lru_update_data <= cat(lru_update_data_2_2, lru_update_data_1_1, lru_update_data_0_0)
    _tlb_dataina_d_83_0_608 = (((tlb_tag4_q[47] == lit(1, width: 1)) & (tlb_tag4_q[33] == lit(1, width: 1))) & ((tlb_tag4_q[50] == lit(0, width: 1)) | (tlb_tag4_q[55] == lit(0, width: 1))))
    _tlb_dataina_d_83_0_609 = (((tlb_tag4_q[47] == lit(1, width: 1)) & (tlb_tag4_q[33] == lit(1, width: 1))) & (tlb_tag4_q[50] == lit(1, width: 1)))
    _tlb_dataina_d_83_0_610 = (((tlb_tag4_q[46] == lit(1, width: 1)) & (tlb_tag4_q[33] == lit(1, width: 1))) & ((tlb_tag4_q[50] == lit(0, width: 1)) | (tlb_tag4_q[55] == lit(0, width: 1))))
    _tlb_dataina_d_83_0_611 = (((tlb_tag4_q[46] == lit(1, width: 1)) & (tlb_tag4_q[33] == lit(1, width: 1))) & (tlb_tag4_q[50] == lit(1, width: 1)))
    _tlb_dataina_d_83_0_612 = mux(((tlb_tag4_ptereload_sig == lit(1, width: 1)) & (tlb_tag4_q[50] == lit(1, width: 1))), cat(tlb_datain_hi_gs_ptereload_nopar, tlb_datain_hi_gs_ptereload_par), mux((tlb_tag4_parerr_zeroize == lit(1, width: 1)), lit(0, width: 84), tlb_dataina_q[83..0]))
    _tlb_dataina_d_83_0_613 = mux(((tlb_tag4_ptereload_sig == lit(1, width: 1)) & (tlb_tag4_q[50] == lit(0, width: 1))), cat(tlb_datain_hi_hv_ptereload_nopar, tlb_datain_hi_hv_ptereload_par), _tlb_dataina_d_83_0_612)
    _tlb_dataina_d_83_0_614 = mux((_tlb_dataina_d_83_0_611 & (tlb_tag4_q[55] == lit(1, width: 1))), cat(tlb_datain_hi_gs_tlbwe_1_nopar, tlb_datain_hi_gs_tlbwe_1_par), _tlb_dataina_d_83_0_613)
    _tlb_dataina_d_83_0_615 = mux(_tlb_dataina_d_83_0_610, cat(tlb_datain_hi_hv_tlbwe_1_nopar, tlb_datain_hi_hv_tlbwe_1_par), _tlb_dataina_d_83_0_614)
    _tlb_dataina_d_83_0_616 = mux((_tlb_dataina_d_83_0_609 & (tlb_tag4_q[55] == lit(1, width: 1))), cat(tlb_datain_hi_gs_tlbwe_0_nopar, tlb_datain_hi_gs_tlbwe_0_par), _tlb_dataina_d_83_0_615)
    tlb_dataina_d_83_0 <= mux(_tlb_dataina_d_83_0_608, cat(tlb_datain_hi_hv_tlbwe_0_nopar, tlb_datain_hi_hv_tlbwe_0_par), _tlb_dataina_d_83_0_616)
    _tlb_dataina_d_167_84_617 = mux((tlb_tag4_ptereload_sig == lit(1, width: 1)), cat(tlb_datain_lo_ptereload_nopar, tlb_datain_lo_ptereload_par), mux((tlb_tag4_parerr_zeroize == lit(1, width: 1)), lit(0, width: 84), tlb_dataina_q[167..84]))
    _tlb_dataina_d_167_84_618 = mux(((tlb_tag4_q[46] == lit(1, width: 1)) & (tlb_tag4_q[33] == lit(1, width: 1))), cat(tlb_datain_lo_tlbwe_1_nopar, tlb_datain_lo_tlbwe_1_par), _tlb_dataina_d_167_84_617)
    tlb_dataina_d_167_84 <= mux(((tlb_tag4_q[47] == lit(1, width: 1)) & (tlb_tag4_q[33] == lit(1, width: 1))), cat(tlb_datain_lo_tlbwe_0_nopar, tlb_datain_lo_tlbwe_0_par), _tlb_dataina_d_167_84_618)
    tlb_dataina_d <= cat(tlb_dataina_d_167_84, tlb_dataina_d_83_0)
    _tlb_datainb_d_83_0_619 = mux(((tlb_tag4_ptereload_sig == lit(1, width: 1)) & (tlb_tag4_q[50] == lit(1, width: 1))), cat(tlb_datain_hi_gs_ptereload_nopar, tlb_datain_hi_gs_ptereload_par), mux((tlb_tag4_parerr_zeroize == lit(1, width: 1)), lit(0, width: 84), tlb_datainb_q[83..0]))
    _tlb_datainb_d_83_0_620 = mux(((tlb_tag4_ptereload_sig == lit(1, width: 1)) & (tlb_tag4_q[50] == lit(0, width: 1))), cat(tlb_datain_hi_hv_ptereload_nopar, tlb_datain_hi_hv_ptereload_par), _tlb_datainb_d_83_0_619)
    _tlb_datainb_d_83_0_621 = mux((_tlb_dataina_d_83_0_611 & (tlb_tag4_q[55] == lit(1, width: 1))), cat(tlb_datain_hi_gs_tlbwe_1_nopar, tlb_datain_hi_gs_tlbwe_1_par), _tlb_datainb_d_83_0_620)
    _tlb_datainb_d_83_0_622 = mux(_tlb_dataina_d_83_0_610, cat(tlb_datain_hi_hv_tlbwe_1_nopar, tlb_datain_hi_hv_tlbwe_1_par), _tlb_datainb_d_83_0_621)
    _tlb_datainb_d_83_0_623 = mux((_tlb_dataina_d_83_0_609 & (tlb_tag4_q[55] == lit(1, width: 1))), cat(tlb_datain_hi_gs_tlbwe_0_nopar, tlb_datain_hi_gs_tlbwe_0_par), _tlb_datainb_d_83_0_622)
    tlb_datainb_d_83_0 <= mux(_tlb_dataina_d_83_0_608, cat(tlb_datain_hi_hv_tlbwe_0_nopar, tlb_datain_hi_hv_tlbwe_0_par), _tlb_datainb_d_83_0_623)
    _tlb_datainb_d_167_84_624 = mux((tlb_tag4_ptereload_sig == lit(1, width: 1)), cat(tlb_datain_lo_ptereload_nopar, tlb_datain_lo_ptereload_par), mux((tlb_tag4_parerr_zeroize == lit(1, width: 1)), lit(0, width: 84), tlb_datainb_q[167..84]))
    _tlb_datainb_d_167_84_625 = mux(((tlb_tag4_q[46] == lit(1, width: 1)) & (tlb_tag4_q[33] == lit(1, width: 1))), cat(tlb_datain_lo_tlbwe_1_nopar, tlb_datain_lo_tlbwe_1_par), _tlb_datainb_d_167_84_624)
    tlb_datainb_d_167_84 <= mux(((tlb_tag4_q[47] == lit(1, width: 1)) & (tlb_tag4_q[33] == lit(1, width: 1))), cat(tlb_datain_lo_tlbwe_0_nopar, tlb_datain_lo_tlbwe_0_par), _tlb_datainb_d_167_84_625)
    tlb_datainb_d <= cat(tlb_datainb_d_167_84, tlb_datainb_d_83_0)
    ptereload_req_derived_usxwr_0_0 <= (ptereload_req_pte_lat[2] & ptereload_req_pte_lat[18])
    ptereload_req_derived_usxwr_1_1 <= (ptereload_req_pte_lat[3] & ptereload_req_pte_lat[18])
    ptereload_req_derived_usxwr_2_2 <= ((ptereload_req_pte_lat[4] & ptereload_req_pte_lat[18]) & ptereload_req_pte_lat[12])
    ptereload_req_derived_usxwr_3_3 <= ((ptereload_req_pte_lat[5] & ptereload_req_pte_lat[18]) & ptereload_req_pte_lat[12])
    ptereload_req_derived_usxwr_4_4 <= (ptereload_req_pte_lat[6] & ptereload_req_pte_lat[18])
    ptereload_req_derived_usxwr_5_5 <= (ptereload_req_pte_lat[7] & ptereload_req_pte_lat[18])
    ptereload_req_derived_usxwr <= cat(
      ptereload_req_derived_usxwr_5_5, ptereload_req_derived_usxwr_4_4,
      ptereload_req_derived_usxwr_3_3, ptereload_req_derived_usxwr_2_2,
      ptereload_req_derived_usxwr_1_1, ptereload_req_derived_usxwr_0_0
    )
    tlb_datain_lo_tlbwe_0_par_0_0 <= reduce_xor(tlb_tag4_q[31..24])
    _tlb_datain_lo_tlbwe_0_par_1_1_626 = cat(
      mmucr3_0[9..8], (mmucr3_0[11] & tlb_tag4_q[54]), reduce_or(tlb_tag4_q[69..56]),
      lit(0, width: 2)
    )
    tlb_datain_lo_tlbwe_0_par_1_1 <= reduce_xor(_tlb_datain_lo_tlbwe_0_par_1_1_626)
    tlb_datain_lo_tlbwe_0_par_2_2 <= reduce_xor(cat(tlb_tag4_q[43..40], mmucr3_0[3..0]))
    tlb_datain_lo_tlbwe_0_par_3_3 <= reduce_xor(cat(tlb_tag4_q[73..70], mmucr1_q[8]))
    tlb_datain_lo_tlbwe_0_par_4_4 <= reduce_xor(tlb_tag4_q[81..74])
    tlb_datain_lo_tlbwe_0_par_5_5 <= reduce_xor(tlb_tag4_q[89..82])
    tlb_datain_lo_tlbwe_0_par_6_6 <= reduce_xor((tlb_tag4_q[97..90] & tlb_tag4_q[48].replicate(8)))
    tlb_datain_lo_tlbwe_0_par_7_7 <= reduce_xor((tlb_tag4_q[105..98] & tlb_tag4_q[48].replicate(8)))
    tlb_datain_lo_tlbwe_0_par_8_8 <= reduce_xor((tlb_tag4_q[113..106] & tlb_tag4_q[48].replicate(8)))
    tlb_datain_lo_tlbwe_0_par_9_9 <= reduce_xor((tlb_tag4_q[121..114] & tlb_tag4_q[48].replicate(8)))
    tlb_datain_lo_tlbwe_0_par <= cat(
      tlb_datain_lo_tlbwe_0_par_9_9, tlb_datain_lo_tlbwe_0_par_8_8, tlb_datain_lo_tlbwe_0_par_7_7,
      tlb_datain_lo_tlbwe_0_par_6_6, tlb_datain_lo_tlbwe_0_par_5_5, tlb_datain_lo_tlbwe_0_par_4_4,
      tlb_datain_lo_tlbwe_0_par_3_3, tlb_datain_lo_tlbwe_0_par_2_2, tlb_datain_lo_tlbwe_0_par_1_1,
      tlb_datain_lo_tlbwe_0_par_0_0
    )
    tlb_datain_lo_tlbwe_1_par_0_0 <= reduce_xor(tlb_tag4_q[31..24])
    _tlb_datain_lo_tlbwe_1_par_1_1_627 = cat(
      mmucr3_1[9..8], (mmucr3_1[11] & tlb_tag4_q[54]), reduce_or(tlb_tag4_q[69..56]),
      lit(0, width: 2)
    )
    tlb_datain_lo_tlbwe_1_par_1_1 <= reduce_xor(_tlb_datain_lo_tlbwe_1_par_1_1_627)
    tlb_datain_lo_tlbwe_1_par_2_2 <= reduce_xor(cat(tlb_tag4_q[43..40], mmucr3_1[3..0]))
    tlb_datain_lo_tlbwe_1_par_3_3 <= reduce_xor(cat(tlb_tag4_q[73..70], mmucr1_q[8]))
    tlb_datain_lo_tlbwe_1_par_4_4 <= reduce_xor(tlb_tag4_q[81..74])
    tlb_datain_lo_tlbwe_1_par_5_5 <= reduce_xor(tlb_tag4_q[89..82])
    tlb_datain_lo_tlbwe_1_par_6_6 <= reduce_xor((tlb_tag4_q[97..90] & tlb_tag4_q[48].replicate(8)))
    tlb_datain_lo_tlbwe_1_par_7_7 <= reduce_xor((tlb_tag4_q[105..98] & tlb_tag4_q[48].replicate(8)))
    tlb_datain_lo_tlbwe_1_par_8_8 <= reduce_xor((tlb_tag4_q[113..106] & tlb_tag4_q[48].replicate(8)))
    tlb_datain_lo_tlbwe_1_par_9_9 <= reduce_xor((tlb_tag4_q[121..114] & tlb_tag4_q[48].replicate(8)))
    tlb_datain_lo_tlbwe_1_par <= cat(
      tlb_datain_lo_tlbwe_1_par_9_9, tlb_datain_lo_tlbwe_1_par_8_8, tlb_datain_lo_tlbwe_1_par_7_7,
      tlb_datain_lo_tlbwe_1_par_6_6, tlb_datain_lo_tlbwe_1_par_5_5, tlb_datain_lo_tlbwe_1_par_4_4,
      tlb_datain_lo_tlbwe_1_par_3_3, tlb_datain_lo_tlbwe_1_par_2_2, tlb_datain_lo_tlbwe_1_par_1_1,
      tlb_datain_lo_tlbwe_1_par_0_0
    )
    tlb_datain_lo_ptereload_par_0_0 <= reduce_xor(tlb_tag4_q[31..24])
    _tlb_datain_lo_ptereload_par_1_1_628 = cat(
      tlb_tag4_q[53], (tlb_tag4_q[53] & tlb_tag4_q[52]), lit(0, width: 1),
      reduce_or(tlb_tag4_q[69..56]), lit(0, width: 2)
    )
    tlb_datain_lo_ptereload_par_1_1 <= reduce_xor(_tlb_datain_lo_ptereload_par_1_1_628)
    tlb_datain_lo_ptereload_par_2_2 <= reduce_xor(cat(lit(0, width: 1), ptereload_req_pte_lat[11..9], tlb_tag4_q[22], tlb_tag4_q[21..19]))
    tlb_datain_lo_ptereload_par_3_3 <= reduce_xor(tlb_tag4_q[73..70])
    tlb_datain_lo_ptereload_par_4_4 <= reduce_xor(tlb_tag4_q[81..74])
    tlb_datain_lo_ptereload_par_5_5 <= reduce_xor(tlb_tag4_q[89..82])
    tlb_datain_lo_ptereload_par_6_6 <= reduce_xor(tlb_tag4_q[97..90])
    tlb_datain_lo_ptereload_par_7_7 <= reduce_xor(tlb_tag4_q[105..98])
    tlb_datain_lo_ptereload_par_8_8 <= reduce_xor(tlb_tag4_q[113..106])
    tlb_datain_lo_ptereload_par_9_9 <= reduce_xor(tlb_tag4_q[121..114])
    tlb_datain_lo_ptereload_par <= cat(
      tlb_datain_lo_ptereload_par_9_9, tlb_datain_lo_ptereload_par_8_8,
      tlb_datain_lo_ptereload_par_7_7, tlb_datain_lo_ptereload_par_6_6,
      tlb_datain_lo_ptereload_par_5_5, tlb_datain_lo_ptereload_par_4_4,
      tlb_datain_lo_ptereload_par_3_3, tlb_datain_lo_ptereload_par_2_2,
      tlb_datain_lo_ptereload_par_1_1, tlb_datain_lo_ptereload_par_0_0
    )
    tlb_datain_hi_hv_tlbwe_0_par_0_0 <= reduce_xor(tlb_tag4_q[63..56])
    tlb_datain_hi_hv_tlbwe_0_par_1_1 <= reduce_xor(cat(lit(0, width: 2), tlb_tag4_q[69..64]))
    _tlb_datain_hi_hv_tlbwe_0_par_2_2_629 = cat(
      mas3_0_usxwr[5..2], (mas3_0_usxwr[1] & ((~tlb_tag4_q[23]) | (~tlb0cfg_ind))),
      _tlb_datain_hi_hv_tlbwe_0_nopar_169, tlb_tag4_q[14], tlb_tag4_q[13]
    )
    tlb_datain_hi_hv_tlbwe_0_par_2_2 <= reduce_xor(_tlb_datain_hi_hv_tlbwe_0_par_2_2_629)
    tlb_datain_hi_hv_tlbwe_0_par_3_3 <= reduce_xor(mas2_0_wimge)
    tlb_datain_hi_hv_tlbwe_0_par_4_4 <= reduce_xor(cat((tlb_tag4_q[23] & tlb0cfg_ind), mas3_0_ubits))
    tlb_datain_hi_hv_tlbwe_0_par_5_5 <= reduce_xor(cat(mas3_0_rpnl[2..1], mmucr3_0[13..12], mmucr3_0[7..5], mas8_0_vf))
    tlb_datain_hi_hv_tlbwe_0_par_6_6 <= reduce_xor(mas3_0_rpnl[10..3])
    tlb_datain_hi_hv_tlbwe_0_par_7_7 <= reduce_xor(mas3_0_rpnl[18..11])
    tlb_datain_hi_hv_tlbwe_0_par_8_8 <= reduce_xor(cat(mas7_0_rpnu[5..0], mas3_0_rpnl[20..19]))
    tlb_datain_hi_hv_tlbwe_0_par_9_9 <= reduce_xor(cat(mmucr3_0[14], (tstmode4k_0 & (~tlb_tag4_q[23]).replicate(3)), mas7_0_rpnu[9..6]))
    tlb_datain_hi_hv_tlbwe_0_par <= cat(
      tlb_datain_hi_hv_tlbwe_0_par_9_9, tlb_datain_hi_hv_tlbwe_0_par_8_8,
      tlb_datain_hi_hv_tlbwe_0_par_7_7, tlb_datain_hi_hv_tlbwe_0_par_6_6,
      tlb_datain_hi_hv_tlbwe_0_par_5_5, tlb_datain_hi_hv_tlbwe_0_par_4_4,
      tlb_datain_hi_hv_tlbwe_0_par_3_3, tlb_datain_hi_hv_tlbwe_0_par_2_2,
      tlb_datain_hi_hv_tlbwe_0_par_1_1, tlb_datain_hi_hv_tlbwe_0_par_0_0
    )
    tlb_datain_hi_hv_tlbwe_1_par_0_0 <= reduce_xor(tlb_tag4_q[63..56])
    tlb_datain_hi_hv_tlbwe_1_par_1_1 <= reduce_xor(cat(lit(0, width: 2), tlb_tag4_q[69..64]))
    _tlb_datain_hi_hv_tlbwe_1_par_2_2_630 = cat(
      mas3_1_usxwr[5..2], (mas3_1_usxwr[1] & ((~tlb_tag4_q[23]) | (~tlb0cfg_ind))),
      _tlb_datain_hi_hv_tlbwe_1_nopar_170, tlb_tag4_q[14], tlb_tag4_q[13]
    )
    tlb_datain_hi_hv_tlbwe_1_par_2_2 <= reduce_xor(_tlb_datain_hi_hv_tlbwe_1_par_2_2_630)
    tlb_datain_hi_hv_tlbwe_1_par_3_3 <= reduce_xor(mas2_1_wimge)
    tlb_datain_hi_hv_tlbwe_1_par_4_4 <= reduce_xor(cat((tlb_tag4_q[23] & tlb0cfg_ind), mas3_1_ubits))
    tlb_datain_hi_hv_tlbwe_1_par_5_5 <= reduce_xor(cat(mas3_1_rpnl[2..1], mmucr3_1[13..12], mmucr3_1[7..5], mas8_1_vf))
    tlb_datain_hi_hv_tlbwe_1_par_6_6 <= reduce_xor(mas3_1_rpnl[10..3])
    tlb_datain_hi_hv_tlbwe_1_par_7_7 <= reduce_xor(mas3_1_rpnl[18..11])
    tlb_datain_hi_hv_tlbwe_1_par_8_8 <= reduce_xor(cat(mas7_1_rpnu[5..0], mas3_1_rpnl[20..19]))
    tlb_datain_hi_hv_tlbwe_1_par_9_9 <= reduce_xor(cat(mmucr3_1[14], (tstmode4k_1 & (~tlb_tag4_q[23]).replicate(3)), mas7_1_rpnu[9..6]))
    tlb_datain_hi_hv_tlbwe_1_par <= cat(
      tlb_datain_hi_hv_tlbwe_1_par_9_9, tlb_datain_hi_hv_tlbwe_1_par_8_8,
      tlb_datain_hi_hv_tlbwe_1_par_7_7, tlb_datain_hi_hv_tlbwe_1_par_6_6,
      tlb_datain_hi_hv_tlbwe_1_par_5_5, tlb_datain_hi_hv_tlbwe_1_par_4_4,
      tlb_datain_hi_hv_tlbwe_1_par_3_3, tlb_datain_hi_hv_tlbwe_1_par_2_2,
      tlb_datain_hi_hv_tlbwe_1_par_1_1, tlb_datain_hi_hv_tlbwe_1_par_0_0
    )
    tlb_datain_hi_gs_tlbwe_0_par_0_0 <= reduce_xor(tlb_tag4_q[63..56])
    tlb_datain_hi_gs_tlbwe_0_par_1_1 <= reduce_xor(cat(lit(0, width: 2), tlb_tag4_q[69..64]))
    _tlb_datain_hi_gs_tlbwe_0_par_2_2_631 = cat(
      mas3_0_usxwr[5..2], (mas3_0_usxwr[1] & ((~tlb_tag4_q[23]) | (~tlb0cfg_ind))),
      _tlb_datain_hi_hv_tlbwe_0_nopar_169, tlb_tag4_q[14], tlb_tag4_q[13]
    )
    tlb_datain_hi_gs_tlbwe_0_par_2_2 <= reduce_xor(_tlb_datain_hi_gs_tlbwe_0_par_2_2_631)
    tlb_datain_hi_gs_tlbwe_0_par_3_3 <= reduce_xor(mas2_0_wimge)
    tlb_datain_hi_gs_tlbwe_0_par_4_4 <= reduce_xor(cat((tlb_tag4_q[23] & tlb0cfg_ind), mas3_0_ubits))
    tlb_datain_hi_gs_tlbwe_0_par_5_5 <= reduce_xor(cat(lrat_tag4_rpn_sig[1..0], mmucr3_0[13..12], mmucr3_0[7..5], mas8_0_vf))
    tlb_datain_hi_gs_tlbwe_0_par_6_6 <= reduce_xor(lrat_tag4_rpn_sig[9..2])
    tlb_datain_hi_gs_tlbwe_0_par_7_7 <= reduce_xor(lrat_tag4_rpn_sig[17..10])
    tlb_datain_hi_gs_tlbwe_0_par_8_8 <= reduce_xor(lrat_tag4_rpn_sig[25..18])
    tlb_datain_hi_gs_tlbwe_0_par_9_9 <= reduce_xor(cat(mmucr3_0[14], (tstmode4k_0 & (~tlb_tag4_q[23]).replicate(3)), lrat_tag4_rpn_sig[29..26]))
    tlb_datain_hi_gs_tlbwe_0_par <= cat(
      tlb_datain_hi_gs_tlbwe_0_par_9_9, tlb_datain_hi_gs_tlbwe_0_par_8_8,
      tlb_datain_hi_gs_tlbwe_0_par_7_7, tlb_datain_hi_gs_tlbwe_0_par_6_6,
      tlb_datain_hi_gs_tlbwe_0_par_5_5, tlb_datain_hi_gs_tlbwe_0_par_4_4,
      tlb_datain_hi_gs_tlbwe_0_par_3_3, tlb_datain_hi_gs_tlbwe_0_par_2_2,
      tlb_datain_hi_gs_tlbwe_0_par_1_1, tlb_datain_hi_gs_tlbwe_0_par_0_0
    )
    tlb_datain_hi_gs_tlbwe_1_par_0_0 <= reduce_xor(tlb_tag4_q[63..56])
    tlb_datain_hi_gs_tlbwe_1_par_1_1 <= reduce_xor(cat(lit(0, width: 2), tlb_tag4_q[69..64]))
    _tlb_datain_hi_gs_tlbwe_1_par_2_2_632 = cat(
      mas3_1_usxwr[5..2], (mas3_1_usxwr[1] & ((~tlb_tag4_q[23]) | (~tlb0cfg_ind))),
      _tlb_datain_hi_hv_tlbwe_1_nopar_170, tlb_tag4_q[14], tlb_tag4_q[13]
    )
    tlb_datain_hi_gs_tlbwe_1_par_2_2 <= reduce_xor(_tlb_datain_hi_gs_tlbwe_1_par_2_2_632)
    tlb_datain_hi_gs_tlbwe_1_par_3_3 <= reduce_xor(mas2_1_wimge)
    tlb_datain_hi_gs_tlbwe_1_par_4_4 <= reduce_xor(cat((tlb_tag4_q[23] & tlb0cfg_ind), mas3_1_ubits))
    tlb_datain_hi_gs_tlbwe_1_par_5_5 <= reduce_xor(cat(lrat_tag4_rpn_sig[1..0], mmucr3_1[13..12], mmucr3_1[7..5], mas8_1_vf))
    tlb_datain_hi_gs_tlbwe_1_par_6_6 <= reduce_xor(lrat_tag4_rpn_sig[9..2])
    tlb_datain_hi_gs_tlbwe_1_par_7_7 <= reduce_xor(lrat_tag4_rpn_sig[17..10])
    tlb_datain_hi_gs_tlbwe_1_par_8_8 <= reduce_xor(lrat_tag4_rpn_sig[25..18])
    tlb_datain_hi_gs_tlbwe_1_par_9_9 <= reduce_xor(cat(mmucr3_1[14], (tstmode4k_1 & (~tlb_tag4_q[23]).replicate(3)), lrat_tag4_rpn_sig[29..26]))
    tlb_datain_hi_gs_tlbwe_1_par <= cat(
      tlb_datain_hi_gs_tlbwe_1_par_9_9, tlb_datain_hi_gs_tlbwe_1_par_8_8,
      tlb_datain_hi_gs_tlbwe_1_par_7_7, tlb_datain_hi_gs_tlbwe_1_par_6_6,
      tlb_datain_hi_gs_tlbwe_1_par_5_5, tlb_datain_hi_gs_tlbwe_1_par_4_4,
      tlb_datain_hi_gs_tlbwe_1_par_3_3, tlb_datain_hi_gs_tlbwe_1_par_2_2,
      tlb_datain_hi_gs_tlbwe_1_par_1_1, tlb_datain_hi_gs_tlbwe_1_par_0_0
    )
    tlb_datain_hi_hv_ptereload_par_0_0 <= reduce_xor(tlb_tag4_q[63..56])
    tlb_datain_hi_hv_ptereload_par_1_1 <= reduce_xor(cat(lit(0, width: 2), tlb_tag4_q[69..64]))
    tlb_datain_hi_hv_ptereload_par_2_2 <= reduce_xor(cat(ptereload_req_derived_usxwr, tlb_tag4_q[50], tlb_tag4_q[49]))
    tlb_datain_hi_hv_ptereload_par_3_3 <= reduce_xor(ptereload_req_pte_lat[23..19])
    tlb_datain_hi_hv_ptereload_par_4_4 <= reduce_xor(cat(lit(0, width: 1), ptereload_req_pte_lat[17..14]))
    _tlb_datain_hi_hv_ptereload_par_5_5_633 = cat(
      ptereload_req_pte_lat[25..24], ptereload_req_pte_lat[18], ptereload_req_pte_lat[12],
      lit(0, width: 2), lit(0, width: 1), lit(0, width: 1)
    )
    tlb_datain_hi_hv_ptereload_par_5_5 <= reduce_xor(_tlb_datain_hi_hv_ptereload_par_5_5_633)
    tlb_datain_hi_hv_ptereload_par_6_6 <= reduce_xor(ptereload_req_pte_lat[33..26])
    tlb_datain_hi_hv_ptereload_par_7_7 <= reduce_xor(ptereload_req_pte_lat[41..34])
    tlb_datain_hi_hv_ptereload_par_8_8 <= reduce_xor(ptereload_req_pte_lat[49..42])
    tlb_datain_hi_hv_ptereload_par_9_9 <= reduce_xor(cat(lit(0, width: 1), lit(0, width: 3), ptereload_req_pte_lat[53..50]))
    tlb_datain_hi_hv_ptereload_par <= cat(
      tlb_datain_hi_hv_ptereload_par_9_9, tlb_datain_hi_hv_ptereload_par_8_8,
      tlb_datain_hi_hv_ptereload_par_7_7, tlb_datain_hi_hv_ptereload_par_6_6,
      tlb_datain_hi_hv_ptereload_par_5_5, tlb_datain_hi_hv_ptereload_par_4_4,
      tlb_datain_hi_hv_ptereload_par_3_3, tlb_datain_hi_hv_ptereload_par_2_2,
      tlb_datain_hi_hv_ptereload_par_1_1, tlb_datain_hi_hv_ptereload_par_0_0
    )
    tlb_datain_hi_gs_ptereload_par_0_0 <= reduce_xor(tlb_tag4_q[63..56])
    tlb_datain_hi_gs_ptereload_par_1_1 <= reduce_xor(cat(lit(0, width: 2), tlb_tag4_q[69..64]))
    tlb_datain_hi_gs_ptereload_par_2_2 <= reduce_xor(cat(ptereload_req_derived_usxwr, tlb_tag4_q[50], tlb_tag4_q[49]))
    tlb_datain_hi_gs_ptereload_par_3_3 <= reduce_xor(ptereload_req_pte_lat[23..19])
    tlb_datain_hi_gs_ptereload_par_4_4 <= reduce_xor(cat(lit(0, width: 1), ptereload_req_pte_lat[17..14]))
    _tlb_datain_hi_gs_ptereload_par_5_5_634 = cat(
      lrat_tag4_rpn_sig[1..0], ptereload_req_pte_lat[18], ptereload_req_pte_lat[12], lit(0, width: 2),
      lit(0, width: 1), lit(0, width: 1)
    )
    tlb_datain_hi_gs_ptereload_par_5_5 <= reduce_xor(_tlb_datain_hi_gs_ptereload_par_5_5_634)
    tlb_datain_hi_gs_ptereload_par_6_6 <= reduce_xor(lrat_tag4_rpn_sig[9..2])
    tlb_datain_hi_gs_ptereload_par_7_7 <= reduce_xor(lrat_tag4_rpn_sig[17..10])
    tlb_datain_hi_gs_ptereload_par_8_8 <= reduce_xor(lrat_tag4_rpn_sig[25..18])
    tlb_datain_hi_gs_ptereload_par_9_9 <= reduce_xor(cat(lit(0, width: 1), lit(0, width: 3), lrat_tag4_rpn_sig[29..26]))
    tlb_datain_hi_gs_ptereload_par <= cat(
      tlb_datain_hi_gs_ptereload_par_9_9, tlb_datain_hi_gs_ptereload_par_8_8,
      tlb_datain_hi_gs_ptereload_par_7_7, tlb_datain_hi_gs_ptereload_par_6_6,
      tlb_datain_hi_gs_ptereload_par_5_5, tlb_datain_hi_gs_ptereload_par_4_4,
      tlb_datain_hi_gs_ptereload_par_3_3, tlb_datain_hi_gs_ptereload_par_2_2,
      tlb_datain_hi_gs_ptereload_par_1_1, tlb_datain_hi_gs_ptereload_par_0_0
    )
    tlb_erat_rel_d_7_0 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[17..10], tlb_erat_rel_q[7..0])
    tlb_erat_rel_d_8_8 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[26], tlb_erat_rel_q[8])
    tlb_erat_rel_d_9_9 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[27], tlb_erat_rel_q[9])
    tlb_erat_rel_d_15_10 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[33..28], tlb_erat_rel_q[15..10])
    tlb_erat_rel_d_20_16 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[38..34], tlb_erat_rel_q[20..16])
    tlb_erat_rel_d_24_21 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[42..39], tlb_erat_rel_q[24..21])
    tlb_erat_rel_d_25_25 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[44], tlb_erat_rel_q[25])
    tlb_erat_rel_d_26_26 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[45], tlb_erat_rel_q[26])
    tlb_erat_rel_d_28_27 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[47..46], tlb_erat_rel_q[28..27])
    tlb_erat_rel_d_29_29 <= ((ierat_req_taken | ptereload_req_taken) | tlb_tag0_type[0])
    tlb_erat_rel_d_31_30 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[49..48], tlb_erat_rel_q[31..30])
    tlb_erat_rel_d_61_32 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[79..50], tlb_erat_rel_q[61..32])
    _tlb_erat_rel_d_66_66_635 = ((tlb_tag4_erat_data_cap == lit(1, width: 1)) & ((tlb_tag4_q[38] == lit(1, width: 1)) | (tlb_tag4_q[39] == lit(1, width: 1))))
    _tlb_erat_rel_d_66_66_636 = ((_tlb_erat_rel_d_66_66_635 & (tlb_tag4_q[32] == lit(0, width: 1))) & (tlb_tag4_wayhit_q[0] == lit(1, width: 1)))
    _tlb_erat_rel_d_66_66_637 = ((_tlb_erat_rel_d_66_66_636 & (tlb_tag4_q[16] == lit(0, width: 1))) & (tlb_tag4_q[23] == lit(0, width: 1)))
    _tlb_erat_rel_d_66_66_638 = ((_tlb_erat_rel_d_66_66_637 & (multihit == lit(0, width: 1))) & (reduce_or(tag4_parerr_q) == lit(0, width: 1)))
    tlb_erat_rel_d_66_66 <= mux(_tlb_erat_rel_d_66_66_638, lit(1, width: 1), mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), lit(0, width: 1), tlb_erat_rel_q[66]))
    tlb_erat_rel_d_68_67 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[105..104], tlb_erat_rel_q[68..67])
    _tlb_erat_rel_d_70_69_639 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_q[6] == lit(0, width: 1)))
    _tlb_erat_rel_d_70_69_640 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_q[4] == lit(0, width: 1)))
    _tlb_erat_rel_d_70_69_641 = ((_tlb_erat_rel_d_70_69_640 & (mmucr1_q[2] == lit(1, width: 1))) & (tlb_tag4_q[23] == lit(0, width: 1)))
    _tlb_erat_rel_d_70_69_642 = ((_tlb_erat_rel_d_70_69_639 & (tlb_tag4_q[23] == lit(0, width: 1))) | _tlb_erat_rel_d_70_69_641)
    _tlb_erat_rel_d_70_69_643 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_q[6] == lit(1, width: 1)))
    _tlb_erat_rel_d_70_69_644 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_q[4] == lit(1, width: 1)))
    _tlb_erat_rel_d_70_69_645 = ((_tlb_erat_rel_d_70_69_643 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_d_70_69_644 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_d_70_69_646 = (((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_q[39] == lit(1, width: 1))) & (tlb_tag4_q[32] == lit(0, width: 1)))
    _tlb_erat_rel_d_70_69_647 = ((_tlb_erat_rel_d_70_69_646 & (mmucr1_q[4] == lit(0, width: 1))) & (mmucr1_q[2] == lit(0, width: 1)))
    _tlb_erat_rel_d_70_69_648 = cat(
      tlb_tag4_q[53],
      ((tlb_tag4_q[53] & tlb_tag4_q[52]) | ((~tlb_tag4_q[53]) & tlb_tag4_way_or[106]))
    )
    _tlb_erat_rel_d_70_69_649 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_q[6] == lit(0, width: 1)))
    _tlb_erat_rel_d_70_69_650 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_q[4] == lit(0, width: 1)))
    _tlb_erat_rel_d_70_69_651 = ((_tlb_erat_rel_d_70_69_649 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_d_70_69_650 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_d_70_69_652 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_q[6] == lit(1, width: 1)))
    _tlb_erat_rel_d_70_69_653 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_q[4] == lit(1, width: 1)))
    _tlb_erat_rel_d_70_69_654 = ((_tlb_erat_rel_d_70_69_652 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_d_70_69_653 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_d_70_69_655 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & _tlb_erat_rel_d_70_69_654), tlb_tag4_q[69..68], tlb_erat_rel_q[70..69])
    _tlb_erat_rel_d_70_69_656 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & _tlb_erat_rel_d_70_69_651), cat(tlb_tag4_q[53], (tlb_tag4_q[53] & tlb_tag4_q[52])), _tlb_erat_rel_d_70_69_655)
    _tlb_erat_rel_d_70_69_657 = mux((_tlb_erat_rel_d_70_69_647 & (tlb_tag4_q[23] == lit(0, width: 1))), _tlb_erat_rel_d_70_69_648, _tlb_erat_rel_d_70_69_656)
    _tlb_erat_rel_d_70_69_658 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & _tlb_erat_rel_d_70_69_645), tlb_tag4_way_or[23..22], _tlb_erat_rel_d_70_69_657)
    tlb_erat_rel_d_70_69 <= mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & _tlb_erat_rel_d_70_69_642), tlb_tag4_way_or[107..106], _tlb_erat_rel_d_70_69_658)
    _tlb_erat_rel_d_74_71_659 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_q[5] == lit(0, width: 1)))
    _tlb_erat_rel_d_74_71_660 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_q[3] == lit(0, width: 1)))
    _tlb_erat_rel_d_74_71_661 = ((_tlb_erat_rel_d_74_71_659 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_d_74_71_660 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_d_74_71_662 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_q[5] == lit(1, width: 1)))
    _tlb_erat_rel_d_74_71_663 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_q[3] == lit(1, width: 1)))
    _tlb_erat_rel_d_74_71_664 = ((_tlb_erat_rel_d_74_71_662 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_d_74_71_663 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_d_74_71_665 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_q[5] == lit(0, width: 1)))
    _tlb_erat_rel_d_74_71_666 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_q[3] == lit(0, width: 1)))
    _tlb_erat_rel_d_74_71_667 = ((_tlb_erat_rel_d_74_71_665 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_d_74_71_666 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_d_74_71_668 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_q[5] == lit(1, width: 1)))
    _tlb_erat_rel_d_74_71_669 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_q[3] == lit(1, width: 1)))
    _tlb_erat_rel_d_74_71_670 = ((_tlb_erat_rel_d_74_71_668 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_d_74_71_669 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_d_74_71_671 = mux(_tlb_erat_rel_d_74_71_667, cat(tlb_tag4_q[22], tlb_tag4_q[21..19]), mux(_tlb_erat_rel_d_74_71_670, tlb_tag4_q[67..64], tlb_erat_rel_q[74..71]))
    tlb_erat_rel_d_74_71 <= mux(_tlb_erat_rel_d_74_71_661, tlb_tag4_way_or[111..108], mux(_tlb_erat_rel_d_74_71_664, tlb_tag4_way_or[21..18], _tlb_erat_rel_d_74_71_671))
    tlb_erat_rel_d_75_75 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), lit(1, width: 1), tlb_erat_rel_q[75])
    _tlb_erat_rel_d_78_76_672 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(7, width: 3))), lit(7, width: 3), mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), erat_pgsize, tlb_erat_rel_q[78..76]))
    _tlb_erat_rel_d_78_76_673 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(6, width: 3))), lit(5, width: 3), _tlb_erat_rel_d_78_76_672)
    _tlb_erat_rel_d_78_76_674 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(5, width: 3))), lit(3, width: 3), _tlb_erat_rel_d_78_76_673)
    tlb_erat_rel_d_78_76 <= mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(4, width: 3))), lit(1, width: 3), _tlb_erat_rel_d_78_76_674)
    tlb_erat_rel_d_79_79 <= mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82] == lit(1, width: 1))), lit(0, width: 1), mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[83], tlb_erat_rel_q[79]))
    _tlb_erat_rel_d_131_80_675 = mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[167..116], tlb_erat_rel_q[131..80])
    _tlb_erat_rel_d_131_80_676 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(7, width: 3))), cat(tlb_tag4_q[121..82], lit(0, width: 12)), _tlb_erat_rel_d_131_80_675)
    _tlb_erat_rel_d_131_80_677 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(6, width: 3))), cat(tlb_tag4_q[121..78], lit(0, width: 8)), _tlb_erat_rel_d_131_80_676)
    _tlb_erat_rel_d_131_80_678 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(5, width: 3))), cat(tlb_tag4_q[121..74], lit(0, width: 4)), _tlb_erat_rel_d_131_80_677)
    tlb_erat_rel_d_131_80 <= mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(4, width: 3))), tlb_tag4_q[121..70], _tlb_erat_rel_d_131_80_678)
    tlb_erat_rel_d <= cat(
      tlb_erat_rel_d_131_80, tlb_erat_rel_d_79_79, tlb_erat_rel_d_78_76, tlb_erat_rel_d_75_75,
      tlb_erat_rel_d_74_71, tlb_erat_rel_d_70_69, tlb_erat_rel_d_68_67, tlb_erat_rel_d_66_66,
      lit(0, width: 4), tlb_erat_rel_d_61_32, tlb_erat_rel_d_31_30, tlb_erat_rel_d_29_29,
      tlb_erat_rel_d_28_27, tlb_erat_rel_d_26_26, tlb_erat_rel_d_25_25, tlb_erat_rel_d_24_21,
      tlb_erat_rel_d_20_16, tlb_erat_rel_d_15_10, tlb_erat_rel_d_9_9, tlb_erat_rel_d_8_8,
      tlb_erat_rel_d_7_0
    )
    tlb_erat_rel_clone_d_7_0 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[17..10], tlb_erat_rel_clone_q[7..0])
    tlb_erat_rel_clone_d_8_8 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[26], tlb_erat_rel_clone_q[8])
    tlb_erat_rel_clone_d_9_9 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[27], tlb_erat_rel_clone_q[9])
    tlb_erat_rel_clone_d_15_10 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[33..28], tlb_erat_rel_clone_q[15..10])
    tlb_erat_rel_clone_d_20_16 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[38..34], tlb_erat_rel_clone_q[20..16])
    tlb_erat_rel_clone_d_24_21 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[42..39], tlb_erat_rel_clone_q[24..21])
    tlb_erat_rel_clone_d_25_25 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[44], tlb_erat_rel_clone_q[25])
    tlb_erat_rel_clone_d_26_26 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[45], tlb_erat_rel_clone_q[26])
    tlb_erat_rel_clone_d_28_27 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[47..46], tlb_erat_rel_clone_q[28..27])
    tlb_erat_rel_clone_d_29_29 <= ((derat_req_taken | ptereload_req_taken) | tlb_tag0_type[1])
    tlb_erat_rel_clone_d_31_30 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[49..48], tlb_erat_rel_clone_q[31..30])
    tlb_erat_rel_clone_d_61_32 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[79..50], tlb_erat_rel_clone_q[61..32])
    tlb_erat_rel_clone_d_66_66 <= mux((_tlb_erat_rel_d_66_66_637 & (multihit == lit(0, width: 1))), lit(1, width: 1), mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), lit(0, width: 1), tlb_erat_rel_clone_q[66]))
    tlb_erat_rel_clone_d_68_67 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[105..104], tlb_erat_rel_clone_q[68..67])
    _tlb_erat_rel_clone_d_70_69_679 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_clone_q[6] == lit(0, width: 1)))
    _tlb_erat_rel_clone_d_70_69_680 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_clone_q[4] == lit(0, width: 1)))
    _tlb_erat_rel_clone_d_70_69_681 = ((_tlb_erat_rel_clone_d_70_69_680 & (mmucr1_clone_q[2] == lit(1, width: 1))) & (tlb_tag4_q[23] == lit(0, width: 1)))
    _tlb_erat_rel_clone_d_70_69_682 = ((_tlb_erat_rel_clone_d_70_69_679 & (tlb_tag4_q[23] == lit(0, width: 1))) | _tlb_erat_rel_clone_d_70_69_681)
    _tlb_erat_rel_clone_d_70_69_683 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_clone_q[6] == lit(1, width: 1)))
    _tlb_erat_rel_clone_d_70_69_684 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_clone_q[4] == lit(1, width: 1)))
    _tlb_erat_rel_clone_d_70_69_685 = ((_tlb_erat_rel_clone_d_70_69_683 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_clone_d_70_69_684 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_clone_d_70_69_686 = ((_tlb_erat_rel_d_70_69_646 & (mmucr1_clone_q[4] == lit(0, width: 1))) & (mmucr1_clone_q[2] == lit(0, width: 1)))
    _tlb_erat_rel_clone_d_70_69_687 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_clone_q[6] == lit(0, width: 1)))
    _tlb_erat_rel_clone_d_70_69_688 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_clone_q[4] == lit(0, width: 1)))
    _tlb_erat_rel_clone_d_70_69_689 = ((_tlb_erat_rel_clone_d_70_69_687 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_clone_d_70_69_688 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_clone_d_70_69_690 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_clone_q[6] == lit(1, width: 1)))
    _tlb_erat_rel_clone_d_70_69_691 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_clone_q[4] == lit(1, width: 1)))
    _tlb_erat_rel_clone_d_70_69_692 = ((_tlb_erat_rel_clone_d_70_69_690 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_clone_d_70_69_691 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_clone_d_70_69_693 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & _tlb_erat_rel_clone_d_70_69_692), tlb_tag4_q[69..68], tlb_erat_rel_clone_q[70..69])
    _tlb_erat_rel_clone_d_70_69_694 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & _tlb_erat_rel_clone_d_70_69_689), cat(tlb_tag4_q[53], (tlb_tag4_q[53] & tlb_tag4_q[52])), _tlb_erat_rel_clone_d_70_69_693)
    _tlb_erat_rel_clone_d_70_69_695 = mux((_tlb_erat_rel_clone_d_70_69_686 & (tlb_tag4_q[23] == lit(0, width: 1))), _tlb_erat_rel_d_70_69_648, _tlb_erat_rel_clone_d_70_69_694)
    _tlb_erat_rel_clone_d_70_69_696 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & _tlb_erat_rel_clone_d_70_69_685), tlb_tag4_way_or[23..22], _tlb_erat_rel_clone_d_70_69_695)
    tlb_erat_rel_clone_d_70_69 <= mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & _tlb_erat_rel_clone_d_70_69_682), tlb_tag4_way_or[107..106], _tlb_erat_rel_clone_d_70_69_696)
    _tlb_erat_rel_clone_d_74_71_697 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_clone_q[5] == lit(0, width: 1)))
    _tlb_erat_rel_clone_d_74_71_698 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_clone_q[3] == lit(0, width: 1)))
    _tlb_erat_rel_clone_d_74_71_699 = ((_tlb_erat_rel_clone_d_74_71_697 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_clone_d_74_71_698 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_clone_d_74_71_700 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_clone_q[5] == lit(1, width: 1)))
    _tlb_erat_rel_clone_d_74_71_701 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (mmucr1_clone_q[3] == lit(1, width: 1)))
    _tlb_erat_rel_clone_d_74_71_702 = ((_tlb_erat_rel_clone_d_74_71_700 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_clone_d_74_71_701 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_clone_d_74_71_703 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_clone_q[5] == lit(0, width: 1)))
    _tlb_erat_rel_clone_d_74_71_704 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_clone_q[3] == lit(0, width: 1)))
    _tlb_erat_rel_clone_d_74_71_705 = ((_tlb_erat_rel_clone_d_74_71_703 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_clone_d_74_71_704 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_clone_d_74_71_706 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_clone_q[5] == lit(1, width: 1)))
    _tlb_erat_rel_clone_d_74_71_707 = (((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (mmucr1_clone_q[3] == lit(1, width: 1)))
    _tlb_erat_rel_clone_d_74_71_708 = ((_tlb_erat_rel_clone_d_74_71_706 & (tlb_tag4_q[23] == lit(0, width: 1))) | (_tlb_erat_rel_clone_d_74_71_707 & (tlb_tag4_q[23] == lit(0, width: 1))))
    _tlb_erat_rel_clone_d_74_71_709 = mux(_tlb_erat_rel_clone_d_74_71_705, cat(tlb_tag4_q[22], tlb_tag4_q[21..19]), mux(_tlb_erat_rel_clone_d_74_71_708, tlb_tag4_q[67..64], tlb_erat_rel_clone_q[74..71]))
    tlb_erat_rel_clone_d_74_71 <= mux(_tlb_erat_rel_clone_d_74_71_699, tlb_tag4_way_or[111..108], mux(_tlb_erat_rel_clone_d_74_71_702, tlb_tag4_way_or[21..18], _tlb_erat_rel_clone_d_74_71_709))
    tlb_erat_rel_clone_d_75_75 <= mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), lit(1, width: 1), tlb_erat_rel_clone_q[75])
    _tlb_erat_rel_clone_d_78_76_710 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(7, width: 3))), lit(7, width: 3), mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), erat_pgsize, tlb_erat_rel_clone_q[78..76]))
    _tlb_erat_rel_clone_d_78_76_711 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(6, width: 3))), lit(5, width: 3), _tlb_erat_rel_clone_d_78_76_710)
    _tlb_erat_rel_clone_d_78_76_712 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(5, width: 3))), lit(3, width: 3), _tlb_erat_rel_clone_d_78_76_711)
    tlb_erat_rel_clone_d_78_76 <= mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(4, width: 3))), lit(1, width: 3), _tlb_erat_rel_clone_d_78_76_712)
    _tlb_erat_rel_clone_d_79_79_713 = mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[83], tlb_erat_rel_clone_q[79])
    tlb_erat_rel_clone_d_79_79 <= mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82] == lit(1, width: 1))), lit(0, width: 1), _tlb_erat_rel_clone_d_79_79_713)
    _tlb_erat_rel_clone_d_131_80_714 = mux((tlb_tag4_erat_data_cap == lit(1, width: 1)), tlb_tag4_way_or[167..116], tlb_erat_rel_clone_q[131..80])
    _tlb_erat_rel_clone_d_131_80_715 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(7, width: 3))), cat(tlb_tag4_q[121..82], lit(0, width: 12)), _tlb_erat_rel_clone_d_131_80_714)
    _tlb_erat_rel_clone_d_131_80_716 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(6, width: 3))), cat(tlb_tag4_q[121..78], lit(0, width: 8)), _tlb_erat_rel_clone_d_131_80_715)
    _tlb_erat_rel_clone_d_131_80_717 = mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(5, width: 3))), cat(tlb_tag4_q[121..74], lit(0, width: 4)), _tlb_erat_rel_clone_d_131_80_716)
    tlb_erat_rel_clone_d_131_80 <= mux(((tlb_tag4_erat_data_cap == lit(1, width: 1)) & (tlb_tag4_way_or[82..80] == lit(4, width: 3))), tlb_tag4_q[121..70], _tlb_erat_rel_clone_d_131_80_717)
    tlb_erat_rel_clone_d <= cat(
      tlb_erat_rel_clone_d_131_80, tlb_erat_rel_clone_d_79_79, tlb_erat_rel_clone_d_78_76,
      tlb_erat_rel_clone_d_75_75, tlb_erat_rel_clone_d_74_71, tlb_erat_rel_clone_d_70_69,
      tlb_erat_rel_clone_d_68_67, tlb_erat_rel_clone_d_66_66, lit(0, width: 4),
      tlb_erat_rel_clone_d_61_32, tlb_erat_rel_clone_d_31_30, tlb_erat_rel_clone_d_29_29,
      tlb_erat_rel_clone_d_28_27, tlb_erat_rel_clone_d_26_26, tlb_erat_rel_clone_d_25_25,
      tlb_erat_rel_clone_d_24_21, tlb_erat_rel_clone_d_20_16, tlb_erat_rel_clone_d_15_10,
      tlb_erat_rel_clone_d_9_9, tlb_erat_rel_clone_d_8_8, tlb_erat_rel_clone_d_7_0
    )
    _tlb_erat_val_d_0_0_718 = (((tlb_tag4_q[32] == lit(0, width: 1)) & (tlb_tag4_q[23] == lit(0, width: 1))) & (tlb_tag4_wayhit_q[0] == lit(1, width: 1)))
    _tlb_erat_val_d_0_0_719 = ((_tlb_erat_val_d_0_0_718 & (multihit == lit(0, width: 1))) & (reduce_or(tag4_parerr_q) == lit(0, width: 1)))
    _tlb_erat_val_d_0_0_720 = (_tlb_erat_val_d_0_0_719 & (reduce_or((tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush))) == lit(1, width: 1)))
    _tlb_erat_val_d_0_0_721 = mux(((tlb_tag4_q[32] == lit(1, width: 1)) & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1))), tlb_tag4_q[39], lit(0, width: 1))
    tlb_erat_val_d_0_0 <= mux(_tlb_erat_val_d_0_0_720, tlb_tag4_q[39], _tlb_erat_val_d_0_0_721)
    _tlb_erat_val_d_4_1_722 = mux(((tlb_tag4_q[39] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))), tlb_tag4_q[47..44], lit(0, width: 4))
    tlb_erat_val_d_4_1 <= mux(_tlb_tag5_emq_d_289, (tlb_tag4_q[47..44] | derat_tag4_dup_thdid), mux(_tlb_tag5_emq_d_292, tlb_tag4_q[47..44], _tlb_erat_val_d_4_1_722))
    _tlb_erat_val_d_5_5_723 = mux(((tlb_tag4_q[32] == lit(1, width: 1)) & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1))), tlb_tag4_q[38], lit(0, width: 1))
    tlb_erat_val_d_5_5 <= mux(_tlb_erat_val_d_0_0_720, tlb_tag4_q[38], _tlb_erat_val_d_5_5_723)
    _tlb_erat_val_d_9_6_724 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (tlb_tag4_q[23] == lit(0, width: 1)))
    _tlb_erat_val_d_9_6_725 = ((_tlb_erat_val_d_9_6_724 & (tlb_tag4_wayhit_q[0] == lit(1, width: 1))) & (reduce_or(tag4_parerr_q) == lit(0, width: 1)))
    _tlb_erat_val_d_9_6_726 = ((_tlb_erat_val_d_9_6_725 & (multihit == lit(0, width: 1))) & (reduce_or((tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush))) == lit(1, width: 1)))
    _tlb_erat_val_d_9_6_727 = (((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(0, width: 1))) & (_tlb_tag5_emq_d_290 | (multihit == lit(1, width: 1))))
    _tlb_erat_val_d_9_6_728 = (_tlb_erat_val_d_9_6_727 & (reduce_or((tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush))) == lit(1, width: 1)))
    _tlb_erat_val_d_9_6_729 = mux(((tlb_tag4_q[38] == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))), tlb_tag4_q[47..44], lit(0, width: 4))
    tlb_erat_val_d_9_6 <= mux(_tlb_erat_val_d_9_6_726, (tlb_tag4_q[47..44] | ierat_tag4_dup_thdid), mux(_tlb_erat_val_d_9_6_728, tlb_tag4_q[47..44], _tlb_erat_val_d_9_6_729))
    tlb_erat_val_d <= cat(tlb_erat_val_d_9_6, tlb_erat_val_d_5_5, tlb_erat_val_d_4_1, tlb_erat_val_d_0_0)
    _tlb_erat_dup_d_0_0_730 = mux(((tlb_erat_dup_q[0] == lit(1, width: 1)) & (tlb_erat_dup_q[4..2] == lit(7, width: 3))), lit(0, width: 1), tlb_erat_dup_q[0])
    tlb_erat_dup_d_0_0 <= mux(((tlb_erat_dup_q[0] == lit(0, width: 1)) & (tlb_erat_dup_q[4..2] == lit(7, width: 3))), lit(1, width: 1), _tlb_erat_dup_d_0_0_730)
    _tlb_erat_dup_d_1_1_731 = mux(((tlb_erat_dup_q[1] == lit(1, width: 1)) & (tlb_erat_dup_q[14..12] == lit(7, width: 3))), lit(0, width: 1), tlb_erat_dup_q[1])
    tlb_erat_dup_d_1_1 <= mux(((tlb_erat_dup_q[1] == lit(0, width: 1)) & (tlb_erat_dup_q[14..12] == lit(7, width: 3))), lit(1, width: 1), _tlb_erat_dup_d_1_1_731)
    _tlb_erat_dup_d_4_2_732 = (((tlb_erat_dup_q[7] == lit(1, width: 1)) & (tlb_erat_dup_q[0] == lit(0, width: 1))) | (tlb_erat_dup_q[0] == lit(1, width: 1)))
    _tlb_erat_dup_d_4_2_733 = case_expr(tlb_erat_dup_q[4..2], {
      1 => lit(2, width: 3),
      2 => lit(3, width: 3),
      3 => lit(4, width: 3),
      4 => lit(5, width: 3),
      5 => lit(6, width: 3),
      6 => lit(7, width: 3),
      7 => lit(0, width: 3)
    }, default: tlb_erat_dup_q[4..2], width: 3)
    tlb_erat_dup_d_4_2 <= mux((_tlb_erat_dup_d_4_2_732 & (tlb_erat_dup_q[4..2] == lit(0, width: 3))), lit(1, width: 3), _tlb_erat_dup_d_4_2_733)
    _tlb_erat_dup_d_5_5_734 = ((derat_ex5_tag4_lpid_match == lit(1, width: 1)) & (derat_ex5_tag4_pid_match == lit(1, width: 1)))
    _tlb_erat_dup_d_5_5_735 = ((_tlb_erat_dup_d_5_5_734 & (derat_ex5_tag4_as_match == lit(1, width: 1))) & (derat_ex5_tag4_gs_match == lit(1, width: 1)))
    _tlb_erat_dup_d_5_5_736 = ((_tlb_erat_dup_d_5_5_735 & (derat_ex5_tag4_epn_match == lit(1, width: 1))) & (derat_ex5_tag4_thdid_match == lit(1, width: 1)))
    _tlb_erat_dup_d_5_5_737 = ((_tlb_erat_dup_d_5_5_736 & (derat_ex5_valid == lit(1, width: 1))) & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1)))
    tlb_erat_dup_d_5_5 <= mux(_tlb_erat_dup_d_5_5_737, tlb_tag4_q[39], lit(0, width: 1))
    tlb_erat_dup_d_6_6 <= mux(((tlb_erat_dup_d_7_7 == lit(1, width: 1)) | (tlb_erat_dup_q[7] == lit(1, width: 1))), lit(1, width: 1), ((tlb_erat_dup_q[0] == lit(1, width: 1)) | (tlb_erat_dup_q[4..2] != lit(0, width: 3))))
    _tlb_erat_dup_d_7_7_738 = (((tlb_tag4_q[32] == lit(0, width: 1)) & (tlb_tag4_way_or[43] == lit(0, width: 1))) & (tlb_tag4_wayhit_q[0] == lit(1, width: 1)))
    _tlb_erat_dup_d_7_7_739 = ((_tlb_erat_dup_d_7_7_738 & (multihit == lit(0, width: 1))) & (tlb_tag4_q[16] == lit(0, width: 1)))
    tlb_erat_dup_d_7_7 <= mux((_tlb_erat_dup_d_7_7_739 & (reduce_or(tag4_parerr_q) == lit(0, width: 1))), tlb_tag4_q[39], lit(0, width: 1))
    _tlb_erat_dup_d_8_8_740 = ((derat_req3_tag4_lpid_match == lit(1, width: 1)) & (derat_req3_tag4_pid_match == lit(1, width: 1)))
    _tlb_erat_dup_d_8_8_741 = ((_tlb_erat_dup_d_8_8_740 & (derat_req3_tag4_as_match == lit(1, width: 1))) & (derat_req3_tag4_gs_match == lit(1, width: 1)))
    _tlb_erat_dup_d_8_8_742 = ((_tlb_erat_dup_d_8_8_741 & (derat_req3_tag4_epn_match == lit(1, width: 1))) & (derat_req3_tag4_thdid_match == lit(1, width: 1)))
    tlb_erat_dup_d_8_8 <= (_tlb_erat_dup_d_8_8_742 & (derat_req3_valid == lit(1, width: 1)))
    _tlb_erat_dup_d_9_9_743 = ((derat_req2_tag4_lpid_match == lit(1, width: 1)) & (derat_req2_tag4_pid_match == lit(1, width: 1)))
    _tlb_erat_dup_d_9_9_744 = ((_tlb_erat_dup_d_9_9_743 & (derat_req2_tag4_as_match == lit(1, width: 1))) & (derat_req2_tag4_gs_match == lit(1, width: 1)))
    _tlb_erat_dup_d_9_9_745 = ((_tlb_erat_dup_d_9_9_744 & (derat_req2_tag4_epn_match == lit(1, width: 1))) & (derat_req2_tag4_thdid_match == lit(1, width: 1)))
    tlb_erat_dup_d_9_9 <= (_tlb_erat_dup_d_9_9_745 & (derat_req2_valid == lit(1, width: 1)))
    _tlb_erat_dup_d_10_10_746 = ((derat_req1_tag4_lpid_match == lit(1, width: 1)) & (derat_req1_tag4_pid_match == lit(1, width: 1)))
    _tlb_erat_dup_d_10_10_747 = ((_tlb_erat_dup_d_10_10_746 & (derat_req1_tag4_as_match == lit(1, width: 1))) & (derat_req1_tag4_gs_match == lit(1, width: 1)))
    _tlb_erat_dup_d_10_10_748 = ((_tlb_erat_dup_d_10_10_747 & (derat_req1_tag4_epn_match == lit(1, width: 1))) & (derat_req1_tag4_thdid_match == lit(1, width: 1)))
    tlb_erat_dup_d_10_10 <= (_tlb_erat_dup_d_10_10_748 & (derat_req1_valid == lit(1, width: 1)))
    _tlb_erat_dup_d_11_11_749 = ((derat_req0_tag4_lpid_match == lit(1, width: 1)) & (derat_req0_tag4_pid_match == lit(1, width: 1)))
    _tlb_erat_dup_d_11_11_750 = ((_tlb_erat_dup_d_11_11_749 & (derat_req0_tag4_as_match == lit(1, width: 1))) & (derat_req0_tag4_gs_match == lit(1, width: 1)))
    _tlb_erat_dup_d_11_11_751 = ((_tlb_erat_dup_d_11_11_750 & (derat_req0_tag4_epn_match == lit(1, width: 1))) & (derat_req0_tag4_thdid_match == lit(1, width: 1)))
    tlb_erat_dup_d_11_11 <= (_tlb_erat_dup_d_11_11_751 & (derat_req0_valid == lit(1, width: 1)))
    _tlb_erat_dup_d_14_12_752 = (((tlb_erat_dup_q[17] == lit(1, width: 1)) & (tlb_erat_dup_q[1] == lit(0, width: 1))) | (tlb_erat_dup_q[1] == lit(1, width: 1)))
    _tlb_erat_dup_d_14_12_753 = case_expr(tlb_erat_dup_q[14..12], {
      1 => lit(2, width: 3),
      2 => lit(3, width: 3),
      3 => lit(4, width: 3),
      4 => lit(5, width: 3),
      5 => lit(6, width: 3),
      6 => lit(7, width: 3),
      7 => lit(0, width: 3)
    }, default: tlb_erat_dup_q[14..12], width: 3)
    tlb_erat_dup_d_14_12 <= mux((_tlb_erat_dup_d_14_12_752 & (tlb_erat_dup_q[14..12] == lit(0, width: 3))), lit(1, width: 3), _tlb_erat_dup_d_14_12_753)
    _tlb_erat_dup_d_15_15_754 = ((ierat_iu4_tag4_lpid_match == lit(1, width: 1)) & (ierat_iu4_tag4_pid_match == lit(1, width: 1)))
    _tlb_erat_dup_d_15_15_755 = ((_tlb_erat_dup_d_15_15_754 & (ierat_iu4_tag4_as_match == lit(1, width: 1))) & (ierat_iu4_tag4_gs_match == lit(1, width: 1)))
    _tlb_erat_dup_d_15_15_756 = ((_tlb_erat_dup_d_15_15_755 & (ierat_iu4_tag4_epn_match == lit(1, width: 1))) & (ierat_iu4_tag4_thdid_match == lit(1, width: 1)))
    _tlb_erat_dup_d_15_15_757 = ((_tlb_erat_dup_d_15_15_756 & (ierat_iu4_valid == lit(1, width: 1))) & (reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1)))
    tlb_erat_dup_d_15_15 <= mux(_tlb_erat_dup_d_15_15_757, tlb_tag4_q[38], lit(0, width: 1))
    tlb_erat_dup_d_16_16 <= mux(((tlb_erat_dup_d_17_17 == lit(1, width: 1)) | (tlb_erat_dup_q[17] == lit(1, width: 1))), lit(1, width: 1), ((tlb_erat_dup_q[1] == lit(1, width: 1)) | (tlb_erat_dup_q[14..12] != lit(0, width: 3))))
    tlb_erat_dup_d_17_17 <= mux((_tlb_erat_dup_d_7_7_739 & (reduce_or(tag4_parerr_q) == lit(0, width: 1))), tlb_tag4_q[38], lit(0, width: 1))
    _tlb_erat_dup_d_18_18_758 = ((ierat_req3_tag4_pid_match == lit(1, width: 1)) & (ierat_req3_tag4_as_match == lit(1, width: 1)))
    _tlb_erat_dup_d_18_18_759 = ((_tlb_erat_dup_d_18_18_758 & (ierat_req3_tag4_gs_match == lit(1, width: 1))) & (ierat_req3_tag4_epn_match == lit(1, width: 1)))
    _tlb_erat_dup_d_18_18_760 = ((_tlb_erat_dup_d_18_18_759 & (ierat_req3_tag4_thdid_match == lit(1, width: 1))) & (ierat_req3_valid == lit(1, width: 1)))
    tlb_erat_dup_d_18_18 <= (_tlb_erat_dup_d_18_18_760 & ((tlb_erat_dup_d_17_17 == lit(0, width: 1)) & (tlb_erat_dup_d_16_16 == lit(1, width: 1))))
    _tlb_erat_dup_d_19_19_761 = ((ierat_req2_tag4_pid_match == lit(1, width: 1)) & (ierat_req2_tag4_as_match == lit(1, width: 1)))
    _tlb_erat_dup_d_19_19_762 = ((_tlb_erat_dup_d_19_19_761 & (ierat_req2_tag4_gs_match == lit(1, width: 1))) & (ierat_req2_tag4_epn_match == lit(1, width: 1)))
    _tlb_erat_dup_d_19_19_763 = ((_tlb_erat_dup_d_19_19_762 & (ierat_req2_tag4_thdid_match == lit(1, width: 1))) & (ierat_req2_valid == lit(1, width: 1)))
    tlb_erat_dup_d_19_19 <= (_tlb_erat_dup_d_19_19_763 & ((tlb_erat_dup_d_17_17 == lit(0, width: 1)) & (tlb_erat_dup_d_16_16 == lit(1, width: 1))))
    _tlb_erat_dup_d_20_20_764 = ((ierat_req1_tag4_pid_match == lit(1, width: 1)) & (ierat_req1_tag4_as_match == lit(1, width: 1)))
    _tlb_erat_dup_d_20_20_765 = ((_tlb_erat_dup_d_20_20_764 & (ierat_req1_tag4_gs_match == lit(1, width: 1))) & (ierat_req1_tag4_epn_match == lit(1, width: 1)))
    _tlb_erat_dup_d_20_20_766 = ((_tlb_erat_dup_d_20_20_765 & (ierat_req1_tag4_thdid_match == lit(1, width: 1))) & (ierat_req1_valid == lit(1, width: 1)))
    tlb_erat_dup_d_20_20 <= (_tlb_erat_dup_d_20_20_766 & ((tlb_erat_dup_d_17_17 == lit(0, width: 1)) & (tlb_erat_dup_d_16_16 == lit(1, width: 1))))
    _tlb_erat_dup_d_21_21_767 = ((ierat_req0_tag4_pid_match == lit(1, width: 1)) & (ierat_req0_tag4_as_match == lit(1, width: 1)))
    _tlb_erat_dup_d_21_21_768 = ((_tlb_erat_dup_d_21_21_767 & (ierat_req0_tag4_gs_match == lit(1, width: 1))) & (ierat_req0_tag4_epn_match == lit(1, width: 1)))
    _tlb_erat_dup_d_21_21_769 = ((_tlb_erat_dup_d_21_21_768 & (ierat_req0_tag4_thdid_match == lit(1, width: 1))) & (ierat_req0_valid == lit(1, width: 1)))
    tlb_erat_dup_d_21_21 <= (_tlb_erat_dup_d_21_21_769 & ((tlb_erat_dup_d_17_17 == lit(0, width: 1)) & (tlb_erat_dup_d_16_16 == lit(1, width: 1))))
    tlb_erat_dup_d <= cat(
      tlb_erat_dup_d_21_21, tlb_erat_dup_d_20_20, tlb_erat_dup_d_19_19, tlb_erat_dup_d_18_18,
      tlb_erat_dup_d_17_17, tlb_erat_dup_d_16_16, tlb_erat_dup_d_15_15, tlb_erat_dup_d_14_12,
      tlb_erat_dup_d_11_11, tlb_erat_dup_d_10_10, tlb_erat_dup_d_9_9, tlb_erat_dup_d_8_8,
      tlb_erat_dup_d_7_7, tlb_erat_dup_d_6_6, tlb_erat_dup_d_5_5, tlb_erat_dup_d_4_2,
      tlb_erat_dup_d_1_1, tlb_erat_dup_d_0_0
    )
    mm_xu_ord_par_mhit_err_d_0_0 <= (reduce_or(tlb_tag4_q[47..46]) & (tag4_parerr_q[0] & (reduce_or(tlb_tag4_q[37..36]) | tlb_tag4_q[34])))
    _mm_xu_ord_par_mhit_err_d_1_1_770 = ((reduce_or(tag4_parerr_q[4..1]) & reduce_or(tlb_tag4_q[37..36])) | (((tag4_parerr_q[4] & tlb_tag4_q[34]) & (~tlb_tag4_q[20])) & (~tlb_tag4_q[19])))
    _mm_xu_ord_par_mhit_err_d_1_1_771 = (_mm_xu_ord_par_mhit_err_d_1_1_770 | (((tag4_parerr_q[3] & tlb_tag4_q[34]) & (~tlb_tag4_q[20])) & tlb_tag4_q[19]))
    _mm_xu_ord_par_mhit_err_d_1_1_772 = (_mm_xu_ord_par_mhit_err_d_1_1_771 | (((tag4_parerr_q[2] & tlb_tag4_q[34]) & tlb_tag4_q[20]) & (~tlb_tag4_q[19])))
    _mm_xu_ord_par_mhit_err_d_1_1_773 = (_mm_xu_ord_par_mhit_err_d_1_1_772 | (((tag4_parerr_q[1] & tlb_tag4_q[34]) & tlb_tag4_q[20]) & tlb_tag4_q[19]))
    mm_xu_ord_par_mhit_err_d_1_1 <= (reduce_or(tlb_tag4_q[47..46]) & _mm_xu_ord_par_mhit_err_d_1_1_773)
    _mm_xu_ord_par_mhit_err_d_2_2_774 = ((reduce_or(tlb_tag4_q[47..46]) & (tlb_tag4_q[12] | tlb_tag4_wayhit_q[0])) & reduce_or(tlb_tag4_q[37..36]))
    mm_xu_ord_par_mhit_err_d_2_2 <= (_mm_xu_ord_par_mhit_err_d_2_2_774 & multihit)
    mm_xu_ord_par_mhit_err_d <= cat(mm_xu_ord_par_mhit_err_d_2_2, mm_xu_ord_par_mhit_err_d_1_1, mm_xu_ord_par_mhit_err_d_0_0)
    tlb_mas0_esel_1_0 <= case_expr(tlb_tag4_wayhit_q, {
      9 => lit(1, width: 2),
      5 => lit(2, width: 2),
      3 => lit(3, width: 2)
    }, default: lit(0, width: 2), width: 2)
    tlb_mas0_esel <= cat(lit(0, width: 1), tlb_mas0_esel_1_0)
    tlb_mas2_epn_19_0 <= mux(_tlb_mas1_tid_306, tlb_tag4_way_rw_or[135..116], tlb_tag4_way_or[135..116])
    tlb_mas2_epn_51_20 <= mux(_tlb_mas1_tid_306, (tlb_tag4_way_rw_or[167..136] & tlb_tag4_q[48].replicate(32)), tlb_tag4_way_or[167..136])
    tlb_mas2_epn <= cat(tlb_mas2_epn_51_20, tlb_mas2_epn_19_0)
    _tlbwe_tag4_back_inv_d_0_0_775 = (((tlbwe_tag3_back_inv_enab & tlb_tag3_q[33]) & (~(tlb_tag3_q[17..16] == lit(2, width: 2)))) & mmucr1_q[1])
    _tlbwe_tag4_back_inv_d_0_0_776 = (((~tlb_tag3_q[50]) & (~tlb_tag3_q[22])) | (((tlb_tag3_q[50] & tlb_tag3_q[18]) & lrat_tag3_hit_status[2]) & (~lrat_tag3_hit_status[1])))
    tlbwe_tag4_back_inv_d_0_0 <= ((_tlbwe_tag4_back_inv_d_0_0_775 & _tlbwe_tag4_back_inv_d_0_0_776) & reduce_or((tlb_tag3_q[47..46] & (~tlb_ctl_tag3_flush))))
    tlbwe_tag4_back_inv_d_2_1 <= (tlb_tag3_q[47..46] & (~tlb_ctl_tag3_flush))
    tlbwe_tag4_back_inv_d <= cat(tlbwe_tag4_back_inv_d_2_1, tlbwe_tag4_back_inv_d_0_0)
    _tlbwe_tag4_back_inv_attr_d_1_1_777 = (((lru_tag3_dataout_q[15] & (lru_tag3_dataout_q[7] | (~cswitch_q[5]))) & (~tlb_tag3_q[18])) & (~tlb_tag3_q[20]))
    _tlbwe_tag4_back_inv_attr_d_1_1_778 = (((lru_tag3_dataout_q[14] & (lru_tag3_dataout_q[6] | (~cswitch_q[5]))) & (~tlb_tag3_q[18])) & (~tlb_tag3_q[20]))
    _tlbwe_tag4_back_inv_attr_d_1_1_779 = ((_tlbwe_tag4_back_inv_attr_d_1_1_777 & (~tlb_tag3_q[19])) | (_tlbwe_tag4_back_inv_attr_d_1_1_778 & tlb_tag3_q[19]))
    _tlbwe_tag4_back_inv_attr_d_1_1_780 = (((lru_tag3_dataout_q[13] & (lru_tag3_dataout_q[5] | (~cswitch_q[5]))) & (~tlb_tag3_q[18])) & tlb_tag3_q[20])
    _tlbwe_tag4_back_inv_attr_d_1_1_781 = (_tlbwe_tag4_back_inv_attr_d_1_1_779 | (_tlbwe_tag4_back_inv_attr_d_1_1_780 & (~tlb_tag3_q[19])))
    _tlbwe_tag4_back_inv_attr_d_1_1_782 = (((lru_tag3_dataout_q[12] & (lru_tag3_dataout_q[4] | (~cswitch_q[5]))) & (~tlb_tag3_q[18])) & tlb_tag3_q[20])
    _tlbwe_tag4_back_inv_attr_d_1_1_783 = (((lru_tag3_dataout_q[15] & (lru_tag3_dataout_q[7] | (~cswitch_q[5]))) & tlb_tag3_q[18]) & (~lru_tag3_dataout_q[11]))
    _tlbwe_tag4_back_inv_attr_d_1_1_784 = ((_tlbwe_tag4_back_inv_attr_d_1_1_781 | (_tlbwe_tag4_back_inv_attr_d_1_1_782 & tlb_tag3_q[19])) | (_tlbwe_tag4_back_inv_attr_d_1_1_783 & (~lru_tag3_dataout_q[10])))
    _tlbwe_tag4_back_inv_attr_d_1_1_785 = (((lru_tag3_dataout_q[14] & (lru_tag3_dataout_q[6] | (~cswitch_q[5]))) & tlb_tag3_q[18]) & (~lru_tag3_dataout_q[11]))
    _tlbwe_tag4_back_inv_attr_d_1_1_786 = (_tlbwe_tag4_back_inv_attr_d_1_1_784 | (_tlbwe_tag4_back_inv_attr_d_1_1_785 & lru_tag3_dataout_q[10]))
    _tlbwe_tag4_back_inv_attr_d_1_1_787 = (((lru_tag3_dataout_q[13] & (lru_tag3_dataout_q[5] | (~cswitch_q[5]))) & tlb_tag3_q[18]) & lru_tag3_dataout_q[11])
    _tlbwe_tag4_back_inv_attr_d_1_1_788 = (_tlbwe_tag4_back_inv_attr_d_1_1_786 | (_tlbwe_tag4_back_inv_attr_d_1_1_787 & (~lru_tag3_dataout_q[9])))
    _tlbwe_tag4_back_inv_attr_d_1_1_789 = (((lru_tag3_dataout_q[12] & (lru_tag3_dataout_q[4] | (~cswitch_q[5]))) & tlb_tag3_q[18]) & lru_tag3_dataout_q[11])
    tlbwe_tag4_back_inv_attr_d_1_1 <= (_tlbwe_tag4_back_inv_attr_d_1_1_788 | (_tlbwe_tag4_back_inv_attr_d_1_1_789 & lru_tag3_dataout_q[9]))
    tlbwe_tag4_back_inv_attr_d <= cat(tlbwe_tag4_back_inv_attr_d_1_1, lit(0, width: 1))
    tlb_htw_req_tag_18_0 <= tlb_tag4_q[18..0]
    tlb_htw_req_tag_21_19 <= tlb_tag4_way_or[110..108]
    tlb_htw_req_tag_22_22 <= tlb_tag4_way_or[111]
    tlb_htw_req_tag_23_23 <= tlb_tag4_q[23]
    tlb_htw_req_tag_31_24 <= tlb_tag4_way_or[101..94]
    tlb_htw_req_tag_47_32 <= tlb_tag4_q[47..32]
    tlb_htw_req_tag_48_48 <= tlb_tag4_q[48]
    tlb_htw_req_tag_49_49 <= tlb_tag4_way_or[26]
    tlb_htw_req_tag_50_50 <= tlb_tag4_way_or[27]
    tlb_htw_req_tag_51_51 <= tlb_tag4_q[51]
    tlb_htw_req_tag_55_52 <= tlb_tag4_q[55..52]
    tlb_htw_req_tag_69_56 <= tlb_tag4_way_or[23..10]
    tlb_htw_req_tag_121_70 <= tlb_tag4_q[121..70]
    tlb_htw_req_tag <= cat(
      tlb_htw_req_tag_121_70, tlb_htw_req_tag_69_56, tlb_htw_req_tag_55_52, tlb_htw_req_tag_51_51,
      tlb_htw_req_tag_50_50, tlb_htw_req_tag_49_49, tlb_htw_req_tag_48_48, tlb_htw_req_tag_47_32,
      tlb_htw_req_tag_31_24, tlb_htw_req_tag_23_23, tlb_htw_req_tag_22_22, tlb_htw_req_tag_21_19,
      tlb_htw_req_tag_18_0
    )
    tlb_cmp_perf_event_t0_0_0 <= (((tlb_tag4_q[47] & tlb_tag4_q[39]) & tlb_tag4_q[32]) & (~tlb_tag4_q[55]))
    tlb_cmp_perf_event_t0_1_1 <= (((tlb_tag4_q[47] & tlb_tag4_q[39]) & tlb_tag4_q[32]) & tlb_tag4_q[55])
    _tlb_cmp_perf_event_t0_2_2_790 = ((((tlb_tag4_q[47] & tlb_tag4_q[39]) & (~tlb_tag4_q[32])) & tlb_tag4_q[23]) & (~tlb_tag4_wayhit_q[0]))
    tlb_cmp_perf_event_t0_2_2 <= (_tlb_cmp_perf_event_t0_2_2_790 & tlb_tag4_q[12])
    _tlb_cmp_perf_event_t0_3_3_791 = ((((tlb_tag4_q[47] & tlb_tag4_q[39]) & (~tlb_tag4_q[32])) & (~tlb_tag4_q[23])) & (~tlb_tag4_wayhit_q[0]))
    tlb_cmp_perf_event_t0_3_3 <= (_tlb_cmp_perf_event_t0_3_3_791 & (tlb_tag3_q[23] | tlb_tag4_q[12]))
    _tlb_cmp_perf_event_t0_4_4_792 = ((((tlb_tag4_q[47] & tlb_tag4_q[39]) & (~tlb_tag4_q[32])) & (~tlb_tag4_q[23])) & tlb_tag4_wayhit_q[0])
    tlb_cmp_perf_event_t0_4_4 <= (_tlb_cmp_perf_event_t0_4_4_792 & (~multihit))
    tlb_cmp_perf_event_t0_5_5 <= (((tlb_tag4_q[47] & tlb_tag4_q[38]) & tlb_tag4_q[32]) & (~tlb_tag4_q[55]))
    tlb_cmp_perf_event_t0_6_6 <= (((tlb_tag4_q[47] & tlb_tag4_q[38]) & tlb_tag4_q[32]) & tlb_tag4_q[55])
    _tlb_cmp_perf_event_t0_7_7_793 = ((((tlb_tag4_q[47] & tlb_tag4_q[38]) & (~tlb_tag4_q[32])) & tlb_tag4_q[23]) & (~tlb_tag4_wayhit_q[0]))
    tlb_cmp_perf_event_t0_7_7 <= (_tlb_cmp_perf_event_t0_7_7_793 & tlb_tag4_q[12])
    _tlb_cmp_perf_event_t0_8_8_794 = ((((tlb_tag4_q[47] & tlb_tag4_q[38]) & (~tlb_tag4_q[32])) & (~tlb_tag4_q[23])) & (~tlb_tag4_wayhit_q[0]))
    tlb_cmp_perf_event_t0_8_8 <= (_tlb_cmp_perf_event_t0_8_8_794 & (tlb_tag3_q[23] | tlb_tag4_q[12]))
    _tlb_cmp_perf_event_t0_9_9_795 = ((((tlb_tag4_q[47] & tlb_tag4_q[38]) & (~tlb_tag4_q[32])) & (~tlb_tag4_q[23])) & tlb_tag4_wayhit_q[0])
    tlb_cmp_perf_event_t0_9_9 <= (_tlb_cmp_perf_event_t0_9_9_795 & (~multihit))
    tlb_cmp_perf_event_t0 <= cat(
      tlb_cmp_perf_event_t0_9_9, tlb_cmp_perf_event_t0_8_8, tlb_cmp_perf_event_t0_7_7,
      tlb_cmp_perf_event_t0_6_6, tlb_cmp_perf_event_t0_5_5, tlb_cmp_perf_event_t0_4_4,
      tlb_cmp_perf_event_t0_3_3, tlb_cmp_perf_event_t0_2_2, tlb_cmp_perf_event_t0_1_1,
      tlb_cmp_perf_event_t0_0_0
    )
    tlb_cmp_perf_event_t1_0_0 <= (((tlb_tag4_q[46] & tlb_tag4_q[39]) & tlb_tag4_q[32]) & (~tlb_tag4_q[55]))
    tlb_cmp_perf_event_t1_1_1 <= (((tlb_tag4_q[46] & tlb_tag4_q[39]) & tlb_tag4_q[32]) & tlb_tag4_q[55])
    _tlb_cmp_perf_event_t1_2_2_796 = ((((tlb_tag4_q[46] & tlb_tag4_q[39]) & (~tlb_tag4_q[32])) & tlb_tag4_q[23]) & (~tlb_tag4_wayhit_q[0]))
    tlb_cmp_perf_event_t1_2_2 <= (_tlb_cmp_perf_event_t1_2_2_796 & tlb_tag4_q[12])
    _tlb_cmp_perf_event_t1_3_3_797 = ((((tlb_tag4_q[46] & tlb_tag4_q[39]) & (~tlb_tag4_q[32])) & (~tlb_tag4_q[23])) & (~tlb_tag4_wayhit_q[0]))
    tlb_cmp_perf_event_t1_3_3 <= (_tlb_cmp_perf_event_t1_3_3_797 & (tlb_tag3_q[23] | tlb_tag4_q[12]))
    _tlb_cmp_perf_event_t1_4_4_798 = ((((tlb_tag4_q[46] & tlb_tag4_q[39]) & (~tlb_tag4_q[32])) & (~tlb_tag4_q[23])) & tlb_tag4_wayhit_q[0])
    tlb_cmp_perf_event_t1_4_4 <= (_tlb_cmp_perf_event_t1_4_4_798 & (~multihit))
    tlb_cmp_perf_event_t1_5_5 <= (((tlb_tag4_q[46] & tlb_tag4_q[38]) & tlb_tag4_q[32]) & (~tlb_tag4_q[55]))
    tlb_cmp_perf_event_t1_6_6 <= (((tlb_tag4_q[46] & tlb_tag4_q[38]) & tlb_tag4_q[32]) & tlb_tag4_q[55])
    _tlb_cmp_perf_event_t1_7_7_799 = ((((tlb_tag4_q[46] & tlb_tag4_q[38]) & (~tlb_tag4_q[32])) & tlb_tag4_q[23]) & (~tlb_tag4_wayhit_q[0]))
    tlb_cmp_perf_event_t1_7_7 <= (_tlb_cmp_perf_event_t1_7_7_799 & tlb_tag4_q[12])
    _tlb_cmp_perf_event_t1_8_8_800 = ((((tlb_tag4_q[46] & tlb_tag4_q[38]) & (~tlb_tag4_q[32])) & (~tlb_tag4_q[23])) & (~tlb_tag4_wayhit_q[0]))
    tlb_cmp_perf_event_t1_8_8 <= (_tlb_cmp_perf_event_t1_8_8_800 & (tlb_tag3_q[23] | tlb_tag4_q[12]))
    _tlb_cmp_perf_event_t1_9_9_801 = ((((tlb_tag4_q[46] & tlb_tag4_q[38]) & (~tlb_tag4_q[32])) & (~tlb_tag4_q[23])) & tlb_tag4_wayhit_q[0])
    tlb_cmp_perf_event_t1_9_9 <= (_tlb_cmp_perf_event_t1_9_9_801 & (~multihit))
    tlb_cmp_perf_event_t1 <= cat(
      tlb_cmp_perf_event_t1_9_9, tlb_cmp_perf_event_t1_8_8, tlb_cmp_perf_event_t1_7_7,
      tlb_cmp_perf_event_t1_6_6, tlb_cmp_perf_event_t1_5_5, tlb_cmp_perf_event_t1_4_4,
      tlb_cmp_perf_event_t1_3_3, tlb_cmp_perf_event_t1_2_2, tlb_cmp_perf_event_t1_1_1,
      tlb_cmp_perf_event_t1_0_0
    )
    _tlb_tag5_perf_d_0_0_802 = ((_lrat_miss_d_255 & (tlb_tag4_q[55] == lit(1, width: 1))) & (tlb_tag4_q[17..16] == lit(2, width: 2)))
    _tlb_tag5_perf_d_0_0_803 = mux((_tlb_tag5_perf_d_0_0_802 & (tlb_tag4_q[14] == lit(1, width: 1))), reduce_or(tlb_tag4_q[47..46]), lit(0, width: 1))
    tlb_tag5_perf_d_0_0 <= mux((_lrat_miss_d_253 & (tlb_tag4_q[55] == lit(1, width: 1))), reduce_or((tlb_tag4_q[47..46] & (~tlb_ctl_tag4_flush))), _tlb_tag5_perf_d_0_0_803)
    _tlb_tag5_perf_d_1_1_804 = (((reduce_or(tlb_tag4_q[47..44]) == lit(1, width: 1)) & (tlb_tag4_q[32] == lit(1, width: 1))) & (tlb_tag4_q[17..16] == lit(2, width: 2)))
    tlb_tag5_perf_d_1_1 <= (_tlb_tag5_perf_d_1_1_804 & (tlb_tag4_q[14] == lit(1, width: 1)))
    tlb_tag5_perf_d <= cat(tlb_tag5_perf_d_1_1, tlb_tag5_perf_d_0_0)
    tlb_cmp_dbg_tag5_except_thdid_q_0_0 <= ((((hv_priv_q[0] | lrat_miss_q[0]) | pt_fault_q[0]) | tlb_inelig_q[0]) | tlb_miss_q[0])
    tlb_cmp_dbg_tag5_except_thdid_q <= cat(lit(0, width: 1), tlb_cmp_dbg_tag5_except_thdid_q_0_0)
    unused_dc_0_0 <= (((ierat_req0_nonspec | ierat_req1_nonspec) | ierat_req2_nonspec) | ierat_req3_nonspec)
    unused_dc_1_1 <= reduce_or(tlb_tag3_clone2_q[11..0])
    unused_dc_2_2 <= reduce_or(tlb_tag3_clone1_q[11..0])
    unused_dc_3_3 <= reduce_or(lrat_tag4_hit_entry)
    unused_dc_4_4 <= reduce_or(lrat_tag3_hit_entry)
    unused_dc_5_5 <= lrat_tag3_hit_status[0]
    unused_dc_6_6 <= lrat_tag3_hit_status[3]
    unused_dc_7_7 <= reduce_or(lrat_tag4_lpn_sig)
    unused_dc_8_8 <= reduce_or(lrat_tag3_rpn_sig)
    unused_dc_9_9 <= reduce_or(lrat_tag3_lpn_sig)
    unused_dc_10_10 <= reduce_or(tlb_isi_q)
    unused_dc_11_11 <= reduce_or(tlb_dsi_q)
    unused_dc_13_13 <= reduce_or(lru_datain_alt_d)
    unused_dc_15_15 <= mmucr1_clone_q[8]
    unused_dc_16_16 <= (reduce_or(cat(mmucr3_0[10], mmucr3_0[4])) | reduce_or(cat(mmucr3_1[10], mmucr3_1[4])))
    unused_dc_17_17 <= reduce_or(cat(ptereload_req_pte_lat[13], ptereload_req_pte_lat[8], ptereload_req_pte_lat[1]))
    unused_dc_18_18 <= reduce_or(ptereload_req_pte_lat[63..54])
    unused_dc_19_19 <= reduce_or(tlb_tag4_is_sig[1..0])
    unused_dc_20_20 <= reduce_or(tlb_tag4_wq_sig)
    unused_dc_21_21 <= tlb_tag4_esel_sig[2]
    unused_dc_22_22 <= reduce_or(cat(tlb_tag4_type_sig[7..4], tlb_tag4_type_sig[2]))
    unused_dc_23_23 <= reduce_or(cat(mmucr1_clone_q[7], mmucr1_clone_q[1]))
    unused_dc_24_24 <= tlb_tag3_cmpmask_clone_q[0]
    unused_dc_25_25 <= tlb_tag3_cmpmask_q[0]
    unused_dc_27_27 <= reduce_or(tlb_tag3_clone2_q[17..12])
    unused_dc_28_28 <= reduce_or(tlb_tag3_clone2_q[22..21])
    unused_dc_29_29 <= tlb_tag3_clone2_q[48]
    unused_dc_30_30 <= tlb_tag3_clone2_q[51]
    unused_dc_31_31 <= reduce_or(tlb_tag3_clone1_q[17..12])
    unused_dc_32_32 <= reduce_or(tlb_tag3_clone1_q[22..21])
    unused_dc_33_33 <= tlb_tag3_clone1_q[48]
    unused_dc_34_34 <= tlb_tag3_clone1_q[51]
    unused_dc_40_40 <= reduce_or(lcb_mpw1_dc_b[3..0])
    unused_dc_41_41 <= reduce_or(lcb_delay_lclkr_dc[3..0])
    unused_dc <= cat(
      unused_dc_41_41, unused_dc_40_40, pc_func_sl_force, pc_func_sl_thold_0_b, tc_scan_dis_dc_b,
      tc_scan_diag_dc, tc_lbist_en_dc, unused_dc_34_34, unused_dc_33_33, unused_dc_32_32,
      unused_dc_31_31, unused_dc_30_30, unused_dc_29_29, unused_dc_28_28, unused_dc_27_27,
      lit(0, width: 1), unused_dc_25_25, unused_dc_24_24, unused_dc_23_23, unused_dc_22_22,
      unused_dc_21_21, unused_dc_20_20, unused_dc_19_19, unused_dc_18_18, unused_dc_17_17,
      unused_dc_16_16, unused_dc_15_15, lit(0, width: 1), unused_dc_13_13, tlb0cfg_pt,
      unused_dc_11_11, unused_dc_10_10, unused_dc_9_9, unused_dc_8_8, unused_dc_7_7, unused_dc_6_6,
      unused_dc_5_5, unused_dc_4_4, unused_dc_3_3, unused_dc_2_2, unused_dc_1_1, unused_dc_0_0
    )
    ac_func_scan_out_0_0 <= sov_2[459]
    ac_func_scan_out_1_1 <= tlb_way2_latch_scout[167]
    ac_func_scan_out_2_2 <= tlb_way0_latch_scout[167]
    ac_func_scan_out <= cat(ac_func_scan_out_2_2, ac_func_scan_out_1_1, ac_func_scan_out_0_0)
    tlb_wayhit <= cat(matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match)
    sov_0 <= cat(
      tlb_way0_latch_scout, tlb_way1_latch_scout, tlb_way0_cmpmask_latch_scout,
      tlb_way1_cmpmask_latch_scout, tlb_way0_xbitmask_latch_scout, tlb_way1_xbitmask_latch_scout,
      tlb_tag3_cmpmask_latch_scout, tlb_tag3_clone1_latch_scout, tlb_tag4_way_latch_scout,
      tlb_tag4_way_rw_latch_scout, tlb_dataina_latch_scout, tlb_erat_rel_latch_scout,
      mmucr1_latch_scout, spare_a_latch_scout
    )
    sov_1 <= cat(
      tlb_way2_latch_scout, tlb_way3_latch_scout, tlb_way2_cmpmask_latch_scout,
      tlb_way3_cmpmask_latch_scout, tlb_way2_xbitmask_latch_scout, tlb_way3_xbitmask_latch_scout,
      tlb_tag3_clone2_latch_scout, tlb_tag3_cmpmask_clone_latch_scout, tlb_erat_rel_clone_latch_scout,
      tlb_tag4_way_clone_latch_scout, tlb_tag4_way_rw_clone_latch_scout, tlb_datainb_latch_scout,
      mmucr1_clone_latch_scout, spare_b_latch_scout
    )
    tri_regk_unused_scan <= cat(spare_nsl_latch_scout, spare_nsl_clone_latch_scout)
    pc_func_slp_nsl_force <= cat(perv_nsl_lcbor_force_t, perv_nsl_lcbor_clone_force_t)
    pc_func_slp_nsl_thold_0_b <= cat(perv_nsl_lcbor_thold_b, perv_nsl_lcbor_clone_thold_b)
  end
end
