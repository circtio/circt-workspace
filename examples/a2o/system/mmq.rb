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
# //* TITLE: Memory Management Unit Top Level
# //*********************************************************************

# dev/verilog/work/mmq.v:40 (fixed configuration)
class Mmq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq"
  end

  input :clk
  input :rst
  input :tc_ac_ccflush_dc
  input :tc_ac_scan_dis_dc_b
  input :tc_ac_scan_diag_dc
  input :tc_ac_lbist_en_dc
  input :pc_mm_gptr_sl_thold_3
  input :pc_mm_time_sl_thold_3
  input :pc_mm_repr_sl_thold_3
  input :pc_mm_abst_sl_thold_3
  input :pc_mm_abst_slp_sl_thold_3
  input :pc_mm_func_sl_thold_3, width: 2
  input :pc_mm_func_slp_sl_thold_3, width: 2
  input :pc_mm_cfg_sl_thold_3
  input :pc_mm_cfg_slp_sl_thold_3
  input :pc_mm_func_nsl_thold_3
  input :pc_mm_func_slp_nsl_thold_3
  input :pc_mm_ary_nsl_thold_3
  input :pc_mm_ary_slp_nsl_thold_3
  input :pc_mm_sg_3, width: 2
  input :pc_mm_fce_3
  input :debug_bus_in, width: 32
  output :debug_bus_out, width: 32
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4
  input :pc_mm_debug_mux1_ctrls, width: 11
  input :pc_mm_trace_bus_enable
  input :pc_mm_event_count_mode, width: 3
  input :rp_mm_event_bus_enable_q
  input :mm_event_bus_in, width: 4
  output :mm_event_bus_out, width: 4
  input :pc_mm_abist_dcomp_g6t_2r, width: 4
  input :pc_mm_abist_di_0, width: 4
  input :pc_mm_abist_di_g6t_2r, width: 4
  input :pc_mm_abist_ena_dc
  input :pc_mm_abist_g6t_r_wb
  input :pc_mm_abist_g8t1p_renb_0
  input :pc_mm_abist_g8t_bw_0
  input :pc_mm_abist_g8t_bw_1
  input :pc_mm_abist_g8t_dcomp, width: 4
  input :pc_mm_abist_g8t_wenb
  input :pc_mm_abist_raddr_0, width: 10
  input :pc_mm_abist_raw_dc_b
  input :pc_mm_abist_waddr_0, width: 10
  input :pc_mm_abist_wl128_comp_ena
  input :pc_mm_bolt_sl_thold_3
  input :pc_mm_bo_enable_3
  input :pc_mm_bo_reset
  input :pc_mm_bo_unload
  input :pc_mm_bo_repair
  input :pc_mm_bo_shdata
  input :pc_mm_bo_select, width: 5
  output :mm_pc_bo_fail, width: 5
  output :mm_pc_bo_diagout, width: 5
  input :iu_mm_ierat_req
  input :iu_mm_ierat_epn, width: 52
  input :iu_mm_ierat_thdid
  input :iu_mm_ierat_state, width: 4
  input :iu_mm_ierat_tid, width: 14
  input :iu_mm_ierat_req_nonspec
  input :iu_mm_ierat_flush
  output :mm_iu_ierat_rel_val, width: 5
  output :mm_iu_ierat_rel_data, width: 132
  output :mm_iu_ierat_snoop_coming
  output :mm_iu_ierat_snoop_val
  output :mm_iu_ierat_snoop_attr, width: 26
  output :mm_iu_ierat_snoop_vpn, width: 52
  input :iu_mm_ierat_snoop_ack
  output :mm_iu_t0_ierat_pid, width: 14
  output :mm_iu_t0_ierat_mmucr0, width: 20
  output :mm_iu_t1_ierat_pid, width: 14
  output :mm_iu_t1_ierat_mmucr0, width: 20
  input :iu_mm_ierat_mmucr0, width: 18
  input :iu_mm_ierat_mmucr0_we
  output :mm_iu_ierat_mmucr1, width: 9
  output :mm_iu_tlbwe_binv
  input :iu_mm_ierat_mmucr1, width: 4
  input :iu_mm_ierat_mmucr1_we
  input :xu_mm_derat_req
  input :xu_mm_derat_epn, width: 52
  input :xu_mm_derat_thdid
  input :xu_mm_derat_ttype, width: 2
  input :xu_mm_derat_state, width: 4
  input :xu_mm_derat_lpid, width: 8
  input :xu_mm_derat_tid, width: 14
  input :lq_mm_derat_req_nonspec
  input :lq_mm_derat_req_itag, width: 7
  input :lq_mm_derat_req_emq, width: 4
  output :mm_xu_derat_rel_val, width: 5
  output :mm_xu_derat_rel_data, width: 132
  output :mm_xu_derat_rel_itag, width: 7
  output :mm_xu_derat_rel_emq, width: 4
  output :mm_xu_derat_snoop_coming
  output :mm_xu_derat_snoop_val
  output :mm_xu_derat_snoop_attr, width: 26
  output :mm_xu_derat_snoop_vpn, width: 52
  input :xu_mm_derat_snoop_ack
  output :mm_xu_t0_derat_pid, width: 14
  output :mm_xu_t0_derat_mmucr0, width: 20
  output :mm_xu_t1_derat_pid, width: 14
  output :mm_xu_t1_derat_mmucr0, width: 20
  input :xu_mm_derat_mmucr0, width: 18
  input :xu_mm_derat_mmucr0_we
  output :mm_xu_derat_mmucr1, width: 10
  input :xu_mm_derat_mmucr1, width: 5
  input :xu_mm_derat_mmucr1_we
  input :xu_mm_rf1_val
  input :xu_mm_rf1_is_tlbre
  input :xu_mm_rf1_is_tlbwe
  input :xu_mm_rf1_is_tlbsx
  input :xu_mm_rf1_is_tlbsxr
  input :xu_mm_rf1_is_tlbsrx
  input :xu_mm_rf1_is_tlbivax
  input :xu_mm_rf1_is_tlbilx
  input :xu_mm_rf1_is_erativax
  input :xu_mm_rf1_is_eratilx
  input :xu_mm_ex1_is_isync
  input :xu_mm_ex1_is_csync
  input :xu_mm_rf1_t, width: 3
  input :xu_mm_ex1_rs_is, width: 9
  input :xu_mm_ex2_eff_addr, width: 64
  input :xu_mm_msr_gs
  input :xu_mm_msr_pr
  input :xu_mm_msr_is
  input :xu_mm_msr_ds
  input :xu_mm_msr_cm
  input :xu_mm_spr_epcr_dmiuh
  input :xu_mm_spr_epcr_dgtmi
  input :xu_mm_hid_mmu_mode
  input :xu_mm_xucr4_mmu_mchk
  input :xu_mm_lmq_stq_empty
  input :iu_mm_lmq_empty
  input :xu_rf1_flush
  input :xu_ex1_flush
  input :xu_ex2_flush
  input :xu_ex3_flush
  input :xu_ex4_flush
  input :xu_ex5_flush
  input :xu_mm_ex4_flush
  input :xu_mm_ex5_flush
  input :xu_mm_ierat_miss
  input :xu_mm_ierat_flush
  input :lq_mm_perf_dtlb
  input :iu_mm_perf_itlb
  output :mm_xu_eratmiss_done
  output :mm_xu_cr0_eq
  output :mm_xu_cr0_eq_valid
  output :mm_xu_tlb_miss
  output :mm_xu_lrat_miss
  output :mm_xu_tlb_inelig
  output :mm_xu_pt_fault
  output :mm_xu_hv_priv
  output :mm_xu_illeg_instr
  output :mm_xu_esr_pt
  output :mm_xu_esr_data
  output :mm_xu_esr_epid
  output :mm_xu_esr_st
  output :mm_xu_tlb_multihit_err
  output :mm_xu_tlb_par_err
  output :mm_xu_lru_par_err
  output :mm_xu_local_snoop_reject
  output :mm_xu_ord_tlb_multihit
  output :mm_xu_ord_tlb_par_err
  output :mm_xu_ord_lru_par_err
  output :mm_xu_tlb_miss_ored
  output :mm_xu_lrat_miss_ored
  output :mm_xu_tlb_inelig_ored
  output :mm_xu_pt_fault_ored
  output :mm_xu_hv_priv_ored
  output :mm_xu_illeg_instr_ored
  output :mm_xu_cr0_eq_ored
  output :mm_xu_cr0_eq_valid_ored
  output :mm_pc_tlb_multihit_err_ored
  output :mm_pc_tlb_par_err_ored
  output :mm_pc_lru_par_err_ored
  output :mm_pc_local_snoop_reject_ored
  input :xu_mm_rf1_itag, width: 7
  output :mm_xu_ord_n_flush_req
  output :mm_xu_ord_np1_flush_req
  output :mm_xu_ord_read_done
  output :mm_xu_ord_write_done
  output :mm_xu_ord_n_flush_req_ored
  output :mm_xu_ord_np1_flush_req_ored
  output :mm_xu_ord_read_done_ored
  output :mm_xu_ord_write_done_ored
  output :mm_xu_itag, width: 7
  input :iu_mm_hold_ack
  output :mm_iu_hold_req
  output :mm_iu_hold_done
  output :mm_iu_flush_req
  input :iu_mm_bus_snoop_hold_ack
  output :mm_iu_bus_snoop_hold_req
  output :mm_iu_bus_snoop_hold_done
  output :mm_iu_tlbi_complete
  output :mm_xu_ex3_flush_req
  output :mm_xu_quiesce
  output :mm_pc_tlb_req_quiesce
  output :mm_pc_tlb_ctl_quiesce
  output :mm_pc_htw_quiesce
  output :mm_pc_inval_quiesce
  input :cp_mm_except_taken_t0, width: 6
  output :mm_xu_lsu_req
  output :mm_xu_lsu_ttype, width: 2
  output :mm_xu_lsu_wimge, width: 5
  output :mm_xu_lsu_u, width: 4
  output :mm_xu_lsu_addr, width: 42
  output :mm_xu_lsu_lpid, width: 8
  output :mm_xu_lsu_lpidr, width: 8
  output :mm_xu_lsu_gs
  output :mm_xu_lsu_ind
  output :mm_xu_lsu_lbit
  input :xu_mm_lsu_token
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
  input :gptr_scan_in
  input :time_scan_in
  input :repr_scan_in
  input :abst_scan_in, width: 2
  input :func_scan_in, width: 10
  input :bcfg_scan_in
  input :ccfg_scan_in
  input :dcfg_scan_in
  output :abst_scan_out, width: 2
  output :func_scan_out, width: 10
  output :gptr_scan_out
  output :repr_scan_out
  output :time_scan_out
  output :bcfg_scan_out
  output :ccfg_scan_out
  output :dcfg_scan_out
  input :ac_an_power_managed_imm
  input :an_ac_lbist_ary_wrt_thru_dc
  input :an_ac_back_inv
  input :an_ac_back_inv_target
  input :an_ac_back_inv_addr, width: 42
  input :an_ac_back_inv_local
  input :an_ac_back_inv_lbit
  input :an_ac_back_inv_gs
  input :an_ac_back_inv_ind
  input :an_ac_back_inv_lpar_id, width: 8
  output :ac_an_back_inv_reject
  output :ac_an_lpar_id, width: 8
  input :an_ac_reld_core_tag, width: 5
  input :an_ac_reld_data, width: 128
  input :an_ac_reld_data_vld
  input :an_ac_reld_ecc_err
  input :an_ac_reld_ecc_err_ue
  input :an_ac_reld_qw, width: 2
  input :an_ac_reld_ditc
  input :an_ac_reld_crit_qw

  wire :vdd
  wire :gnd
  wire :cp_flush_p1, width: 2
  wire :pid0_sig, width: 14
  wire :mmucr0_0_sig, width: 20
  wire :mmucr3_0_sig, width: 15
  wire :tstmode4k_0_sig, width: 3
  wire :pid1_sig, width: 14
  wire :mmucr0_1_sig, width: 20
  wire :mmucr3_1_sig, width: 15
  wire :tstmode4k_1_sig, width: 3
  wire :mmucr1_sig, width: 32
  wire :mmucr2_sig, width: 32
  wire :lpidr_sig, width: 8
  wire :mmq_spr_event_mux_ctrls_sig, width: 48
  wire :ac_an_lpar_id_sig, width: 8
  wire :mm_iu_ierat_rel_val_sig, width: 5
  wire :mm_iu_ierat_rel_data_sig, width: 132
  wire :mm_xu_derat_rel_val_sig, width: 5
  wire :mm_xu_derat_rel_data_sig, width: 132
  wire :mm_iu_hold_req_sig, width: 2
  wire :mm_iu_hold_done_sig, width: 2
  wire :mm_iu_flush_req_sig, width: 2
  wire :mm_iu_bus_snoop_hold_req_sig, width: 2
  wire :mm_iu_bus_snoop_hold_done_sig, width: 2
  wire :mm_iu_tlbi_complete_sig, width: 2
  wire :tlb_cmp_ierat_dup_val_sig, width: 7
  wire :tlb_cmp_derat_dup_val_sig, width: 7
  wire :tlb_cmp_erat_dup_wait_sig, width: 2
  wire :tlb_ctl_ex2_flush_req_sig, width: 2
  wire :tlb_ctl_ex2_illeg_instr_sig, width: 2
  wire :tlb_ctl_barrier_done_sig, width: 2
  wire :tlb_ctl_ord_type, width: 3
  wire :tlb_ctl_ex2_itag_sig, width: 7
  wire :tlb_ctl_ex6_illeg_instr_sig, width: 2
  wire :mm_xu_ex3_flush_req_sig, width: 2
  wire :mm_xu_quiesce_sig, width: 2
  wire :mm_pc_tlb_req_quiesce_sig, width: 2
  wire :mm_pc_tlb_ctl_quiesce_sig, width: 2
  wire :mm_pc_htw_quiesce_sig, width: 2
  wire :mm_pc_inval_quiesce_sig, width: 2
  wire :mm_xu_eratmiss_done_sig, width: 2
  wire :mm_xu_tlb_miss_sig, width: 2
  wire :mm_xu_lrat_miss_sig, width: 2
  wire :mm_xu_pt_fault_sig, width: 2
  wire :mm_xu_hv_priv_sig, width: 2
  wire :mm_xu_illeg_instr_sig, width: 2
  wire :mm_xu_tlb_inelig_sig, width: 2
  wire :mm_xu_esr_pt_sig, width: 2
  wire :mm_xu_esr_data_sig, width: 2
  wire :mm_xu_esr_epid_sig, width: 2
  wire :mm_xu_esr_st_sig, width: 2
  wire :mm_xu_cr0_eq_sig, width: 2
  wire :mm_xu_cr0_eq_valid_sig, width: 2
  wire :mm_xu_local_snoop_reject_sig, width: 2
  wire :tlb_req_quiesce_sig, width: 4
  wire :tlb_ctl_quiesce_sig, width: 2
  wire :htw_quiesce_sig, width: 4
  wire :xu_mm_ccr2_notlb_b, width: 12
  wire :xu_mm_epcr_dgtmi_sig, width: 2
  wire :xu_mm_xucr4_mmu_mchk_q
  wire :mm_xu_tlb_miss_ored_sig
  wire :mm_xu_lrat_miss_ored_sig
  wire :mm_xu_tlb_inelig_ored_sig
  wire :mm_xu_pt_fault_ored_sig
  wire :mm_xu_hv_priv_ored_sig
  wire :mm_xu_cr0_eq_ored_sig
  wire :mm_xu_cr0_eq_valid_ored_sig
  wire :mm_pc_tlb_multihit_err_ored_sig
  wire :mm_pc_tlb_par_err_ored_sig
  wire :mm_pc_lru_par_err_ored_sig
  wire :mm_pc_local_snoop_reject_ored_sig
  wire :lru_write, width: 16
  wire :lru_wr_addr, width: 7
  wire :lru_rd_addr, width: 7
  wire :lru_datain, width: 16
  wire :lru_dataout, width: 16
  wire :tlb_tag2_sig, width: 122
  wire :tlb_addr2_sig, width: 7
  wire :tlb_addr4, width: 7
  wire :tlb_write, width: 4
  wire :tlb_addr, width: 7
  wire :tlb_dataina, width: 168
  wire :tlb_datainb, width: 168
  wire :tlb_dataout, width: 672
  wire :lru_tag4_dataout, width: 16
  wire :tlb_tag4_esel, width: 3
  wire :tlb_tag4_wq, width: 2
  wire :tlb_tag4_is, width: 2
  wire :tlb_tag4_gs
  wire :tlb_tag4_pr
  wire :tlb_tag4_hes
  wire :tlb_tag4_atsel
  wire :tlb_tag4_pt
  wire :tlb_tag4_cmp_hit
  wire :tlb_tag4_way_ind
  wire :tlb_tag4_ptereload
  wire :tlb_tag4_endflag
  wire :tlb_tag4_parerr
  wire :tlb_tag4_parerr_write, width: 4
  wire :tlb_tag5_parerr_zeroize
  wire :tlb_tag5_except, width: 2
  wire :tlb_tag4_itag_sig, width: 7
  wire :tlb_tag5_itag_sig, width: 7
  wire :tlb_tag5_emq_sig, width: 4
  wire :ptereload_req_pte_lat, width: 64
  wire :ex6_illeg_instr, width: 2
  wire :tlb_ctl_tag2_flush_sig, width: 2
  wire :tlb_ctl_tag3_flush_sig, width: 2
  wire :tlb_ctl_tag4_flush_sig, width: 2
  wire :tlb_resv_match_vec_sig, width: 2
  wire :tlb_ctl_ex3_valid_sig, width: 2
  wire :tlb_ctl_ex3_ttype_sig, width: 5
  wire :tlb_ctl_ex3_hv_state_sig
  wire :ierat_req_taken
  wire :derat_req_taken
  wire :tlb_seq_ierat_req
  wire :tlb_seq_derat_req
  wire :tlb_seq_ierat_done
  wire :tlb_seq_derat_done
  wire :tlb_seq_idle
  wire :ierat_req_epn, width: 52
  wire :ierat_req_pid, width: 14
  wire :ierat_req_state, width: 4
  wire :ierat_req_thdid, width: 4
  wire :ierat_req_dup, width: 2
  wire :ierat_req_nonspec
  wire :derat_req_epn, width: 52
  wire :derat_req_pid, width: 14
  wire :derat_req_lpid, width: 8
  wire :derat_req_state, width: 4
  wire :derat_req_ttype, width: 2
  wire :derat_req_thdid, width: 4
  wire :derat_req_dup, width: 2
  wire :derat_req_itag, width: 7
  wire :derat_req_emq, width: 4
  wire :derat_req_nonspec
  wire :ptereload_req_valid
  wire :ptereload_req_tag, width: 122
  wire :ptereload_req_pte, width: 64
  wire :ptereload_req_taken
  wire :tlb_htw_req_valid
  wire :tlb_htw_req_tag, width: 122
  wire :tlb_htw_req_way, width: 84
  wire :htw_lsu_req_valid
  wire :htw_lsu_thdid, width: 4
  wire :htw_dbg_lsu_thdid, width: 2
  wire :htw_lsu_ttype, width: 2
  wire :htw_lsu_wimge, width: 5
  wire :htw_lsu_u, width: 4
  wire :htw_lsu_addr, width: 42
  wire :htw_lsu_req_taken
  wire :htw_req0_valid
  wire :htw_req0_thdid, width: 4
  wire :htw_req0_type, width: 2
  wire :htw_req1_valid
  wire :htw_req1_thdid, width: 4
  wire :htw_req1_type, width: 2
  wire :htw_req2_valid
  wire :htw_req2_thdid, width: 4
  wire :htw_req2_type, width: 2
  wire :htw_req3_valid
  wire :htw_req3_thdid, width: 4
  wire :htw_req3_type, width: 2
  wire :mm_xu_lsu_req_sig, width: 2
  wire :mm_xu_lsu_ttype_sig, width: 2
  wire :mm_xu_lsu_wimge_sig, width: 5
  wire :mm_xu_lsu_u_sig, width: 4
  wire :mm_xu_lsu_addr_sig, width: 42
  wire :mm_xu_lsu_lpid_sig, width: 8
  wire :mm_xu_lsu_gs_sig
  wire :mm_xu_lsu_ind_sig
  wire :mm_xu_lsu_lbit_sig
  wire :xu_mm_ex2_eff_addr_sig, width: 64
  wire :repr_scan_int, width: 6
  wire :time_scan_int, width: 6
  wire :abst_scan_int, width: 7
  wire :tlbwe_back_inv_valid_sig
  wire :tlbwe_back_inv_thdid_sig, width: 2
  wire :tlbwe_back_inv_addr_sig, width: 52
  wire :tlbwe_back_inv_attr_sig, width: 35
  wire :tlbwe_back_inv_pending_sig
  wire :tlb_tag5_write
  wire :tlb_snoop_coming
  wire :tlb_snoop_val
  wire :tlb_snoop_attr, width: 35
  wire :tlb_snoop_vpn, width: 52
  wire :tlb_snoop_ack
  wire :mas0_0_atsel
  wire :mas0_0_esel, width: 3
  wire :mas0_0_hes
  wire :mas0_0_wq, width: 2
  wire :mas1_0_v
  wire :mas1_0_iprot
  wire :mas1_0_tid, width: 14
  wire :mas1_0_ind
  wire :mas1_0_ts
  wire :mas1_0_tsize, width: 4
  wire :mas2_0_epn, width: 52
  wire :mas2_0_wimge, width: 5
  wire :mas3_0_rpnl, width: 21
  wire :mas3_0_ubits, width: 4
  wire :mas3_0_usxwr, width: 6
  wire :mas5_0_sgs
  wire :mas5_0_slpid, width: 8
  wire :mas6_0_spid, width: 14
  wire :mas6_0_isize, width: 4
  wire :mas6_0_sind
  wire :mas6_0_sas
  wire :mas7_0_rpnu, width: 10
  wire :mas8_0_tgs
  wire :mas8_0_vf
  wire :mas8_0_tlpid, width: 8
  wire :mas0_1_atsel
  wire :mas0_1_esel, width: 3
  wire :mas0_1_hes
  wire :mas0_1_wq, width: 2
  wire :mas1_1_v
  wire :mas1_1_iprot
  wire :mas1_1_tid, width: 14
  wire :mas1_1_ind
  wire :mas1_1_ts
  wire :mas1_1_tsize, width: 4
  wire :mas2_1_epn, width: 52
  wire :mas2_1_wimge, width: 5
  wire :mas3_1_rpnl, width: 21
  wire :mas3_1_ubits, width: 4
  wire :mas3_1_usxwr, width: 6
  wire :mas5_1_sgs
  wire :mas5_1_slpid, width: 8
  wire :mas6_1_spid, width: 14
  wire :mas6_1_isize, width: 4
  wire :mas6_1_sind
  wire :mas6_1_sas
  wire :mas7_1_rpnu, width: 10
  wire :mas8_1_tgs
  wire :mas8_1_vf
  wire :mas8_1_tlpid, width: 8
  wire :mmucfg_lrat
  wire :mmucfg_twc
  wire :mmucsr0_tlb0fi
  wire :mmq_inval_tlb0fi_done
  wire :tlb0cfg_pt
  wire :tlb0cfg_ind
  wire :tlb0cfg_gtwe
  wire :tlb_mas0_esel, width: 3
  wire :tlb_mas1_v
  wire :tlb_mas1_iprot
  wire :tlb_mas1_tid, width: 14
  wire :tlb_mas1_tid_error, width: 14
  wire :tlb_mas1_ind
  wire :tlb_mas1_ts
  wire :tlb_mas1_ts_error
  wire :tlb_mas1_tsize, width: 4
  wire :tlb_mas2_epn, width: 52
  wire :tlb_mas2_epn_error, width: 52
  wire :tlb_mas2_wimge, width: 5
  wire :tlb_mas3_rpnl, width: 20
  wire :tlb_mas3_ubits, width: 4
  wire :tlb_mas3_usxwr, width: 6
  wire :tlb_mas7_rpnu, width: 10
  wire :tlb_mas8_tgs
  wire :tlb_mas8_vf
  wire :tlb_mas8_tlpid, width: 8
  wire :tlb_mmucr1_een, width: 9
  wire :tlb_mmucr1_we
  wire :tlb_mmucr3_thdid, width: 4
  wire :tlb_mmucr3_resvattr
  wire :tlb_mmucr3_wlc, width: 2
  wire :tlb_mmucr3_class, width: 2
  wire :tlb_mmucr3_extclass, width: 2
  wire :tlb_mmucr3_rc, width: 2
  wire :tlb_mmucr3_x
  wire :tlb_mas_tlbre
  wire :tlb_mas_tlbsx_hit
  wire :tlb_mas_tlbsx_miss
  wire :tlb_mas_dtlb_error
  wire :tlb_mas_itlb_error
  wire :tlb_mas_thdid, width: 2
  wire :tlb_mas_thdid_dbg, width: 4
  wire :lrat_mas0_esel, width: 3
  wire :lrat_mas1_v
  wire :lrat_mas1_tsize, width: 4
  wire :lrat_mas2_epn, width: 52
  wire :lrat_mas3_rpnl, width: 20
  wire :lrat_mas7_rpnu, width: 10
  wire :lrat_mas8_tlpid, width: 8
  wire :lrat_mmucr3_x
  wire :lrat_mas_tlbre
  wire :lrat_mas_tlbsx_hit
  wire :lrat_mas_tlbsx_miss
  wire :lrat_mas_thdid, width: 2
  wire :lrat_mas_thdid_dbg, width: 4
  wire :lrat_tag3_lpn, width: 30
  wire :lrat_tag3_rpn, width: 30
  wire :lrat_tag3_hit_status, width: 4
  wire :lrat_tag3_hit_entry, width: 3
  wire :lrat_tag4_lpn, width: 30
  wire :lrat_tag4_rpn, width: 30
  wire :lrat_tag4_hit_status, width: 4
  wire :lrat_tag4_hit_entry, width: 3
  wire :tlb_tag0_epn, width: 52
  wire :tlb_tag0_thdid, width: 4
  wire :tlb_tag0_type, width: 8
  wire :tlb_tag0_lpid, width: 8
  wire :tlb_tag0_atsel
  wire :tlb_tag0_size, width: 4
  wire :tlb_tag0_addr_cap
  wire :tlb_tag0_nonspec
  wire :tlb_tag4_nonspec
  wire :pte_tag0_lpn, width: 30
  wire :pte_tag0_lpid, width: 8
  wire :tlb_lper_lpn, width: 30
  wire :tlb_lper_lps, width: 4
  wire :tlb_lper_we, width: 2
  wire :ierat_req0_pid_sig, width: 14
  wire :ierat_req0_as_sig
  wire :ierat_req0_gs_sig
  wire :ierat_req0_epn_sig, width: 52
  wire :ierat_req0_thdid_sig, width: 4
  wire :ierat_req0_valid_sig
  wire :ierat_req0_nonspec_sig
  wire :ierat_req1_pid_sig, width: 14
  wire :ierat_req1_as_sig
  wire :ierat_req1_gs_sig
  wire :ierat_req1_epn_sig, width: 52
  wire :ierat_req1_thdid_sig, width: 4
  wire :ierat_req1_valid_sig
  wire :ierat_req1_nonspec_sig
  wire :ierat_req2_pid_sig, width: 14
  wire :ierat_req2_as_sig
  wire :ierat_req2_gs_sig
  wire :ierat_req2_epn_sig, width: 52
  wire :ierat_req2_thdid_sig, width: 4
  wire :ierat_req2_valid_sig
  wire :ierat_req2_nonspec_sig
  wire :ierat_req3_pid_sig, width: 14
  wire :ierat_req3_as_sig
  wire :ierat_req3_gs_sig
  wire :ierat_req3_epn_sig, width: 52
  wire :ierat_req3_thdid_sig, width: 4
  wire :ierat_req3_valid_sig
  wire :ierat_req3_nonspec_sig
  wire :ierat_iu4_pid_sig, width: 14
  wire :ierat_iu4_gs_sig
  wire :ierat_iu4_as_sig
  wire :ierat_iu4_epn_sig, width: 52
  wire :ierat_iu4_thdid_sig, width: 4
  wire :ierat_iu4_valid_sig
  wire :derat_req0_lpid_sig, width: 8
  wire :derat_req0_pid_sig, width: 14
  wire :derat_req0_as_sig
  wire :derat_req0_gs_sig
  wire :derat_req0_epn_sig, width: 52
  wire :derat_req0_thdid_sig, width: 4
  wire :derat_req0_emq_sig, width: 4
  wire :derat_req0_valid_sig
  wire :derat_req0_nonspec_sig
  wire :derat_req1_lpid_sig, width: 8
  wire :derat_req1_pid_sig, width: 14
  wire :derat_req1_as_sig
  wire :derat_req1_gs_sig
  wire :derat_req1_epn_sig, width: 52
  wire :derat_req1_thdid_sig, width: 4
  wire :derat_req1_emq_sig, width: 4
  wire :derat_req1_valid_sig
  wire :derat_req1_nonspec_sig
  wire :derat_req2_lpid_sig, width: 8
  wire :derat_req2_pid_sig, width: 14
  wire :derat_req2_as_sig
  wire :derat_req2_gs_sig
  wire :derat_req2_epn_sig, width: 52
  wire :derat_req2_thdid_sig, width: 4
  wire :derat_req2_emq_sig, width: 4
  wire :derat_req2_valid_sig
  wire :derat_req2_nonspec_sig
  wire :derat_req3_lpid_sig, width: 8
  wire :derat_req3_pid_sig, width: 14
  wire :derat_req3_as_sig
  wire :derat_req3_gs_sig
  wire :derat_req3_epn_sig, width: 52
  wire :derat_req3_thdid_sig, width: 4
  wire :derat_req3_emq_sig, width: 4
  wire :derat_req3_valid_sig
  wire :derat_req3_nonspec_sig
  wire :derat_ex5_lpid_sig, width: 8
  wire :derat_ex5_pid_sig, width: 14
  wire :derat_ex5_gs_sig
  wire :derat_ex5_as_sig
  wire :derat_ex5_epn_sig, width: 52
  wire :derat_ex5_thdid_sig, width: 4
  wire :derat_ex5_valid_sig
  wire :tlb_cmp_perf_event_t0, width: 10
  wire :tlb_cmp_perf_event_t1, width: 10
  wire :tlb_cmp_perf_state, width: 2
  wire :tlb_cmp_perf_miss_direct
  wire :tlb_cmp_perf_hit_direct
  wire :tlb_cmp_perf_hit_indirect
  wire :tlb_cmp_perf_hit_first_page
  wire :tlb_cmp_perf_ptereload
  wire :tlb_cmp_perf_ptereload_noexcep
  wire :tlb_cmp_perf_lrat_request
  wire :tlb_cmp_perf_lrat_miss
  wire :tlb_cmp_perf_pt_fault
  wire :tlb_cmp_perf_pt_inelig
  wire :tlb_ctl_perf_tlbwec_resv
  wire :tlb_ctl_perf_tlbwec_noresv
  wire :inval_perf_tlbilx
  wire :inval_perf_tlbivax
  wire :inval_perf_tlbivax_snoop
  wire :inval_perf_tlb_flush
  wire :cp_mm_perf_except_taken_q, width: 7
  wire :spr_dbg_match_64b
  wire :spr_dbg_match_any_mmu
  wire :spr_dbg_match_any_mas
  wire :spr_dbg_match_pid
  wire :spr_dbg_match_lpidr
  wire :spr_dbg_match_mmucr0
  wire :spr_dbg_match_mmucr1
  wire :spr_dbg_match_mmucr2
  wire :spr_dbg_match_mmucr3
  wire :spr_dbg_match_mmucsr0
  wire :spr_dbg_match_mmucfg
  wire :spr_dbg_match_tlb0cfg
  wire :spr_dbg_match_tlb0ps
  wire :spr_dbg_match_lratcfg
  wire :spr_dbg_match_lratps
  wire :spr_dbg_match_eptcfg
  wire :spr_dbg_match_lper
  wire :spr_dbg_match_lperu
  wire :spr_dbg_match_mas0
  wire :spr_dbg_match_mas1
  wire :spr_dbg_match_mas2
  wire :spr_dbg_match_mas2u
  wire :spr_dbg_match_mas3
  wire :spr_dbg_match_mas4
  wire :spr_dbg_match_mas5
  wire :spr_dbg_match_mas6
  wire :spr_dbg_match_mas7
  wire :spr_dbg_match_mas8
  wire :spr_dbg_match_mas01_64b
  wire :spr_dbg_match_mas56_64b
  wire :spr_dbg_match_mas73_64b
  wire :spr_dbg_match_mas81_64b
  wire :spr_dbg_slowspr_val_int
  wire :spr_dbg_slowspr_rw_int
  wire :spr_dbg_slowspr_etid_int, width: 2
  wire :spr_dbg_slowspr_addr_int, width: 10
  wire :spr_dbg_slowspr_val_out
  wire :spr_dbg_slowspr_done_out
  wire :spr_dbg_slowspr_data_out, width: 64
  wire :inval_dbg_seq_q, width: 5
  wire :inval_dbg_seq_idle
  wire :inval_dbg_seq_snoop_inprogress
  wire :inval_dbg_seq_snoop_done
  wire :inval_dbg_seq_local_done
  wire :inval_dbg_seq_tlb0fi_done
  wire :inval_dbg_seq_tlbwe_snoop_done
  wire :inval_dbg_ex6_valid
  wire :inval_dbg_ex6_thdid, width: 2
  wire :inval_dbg_ex6_ttype, width: 3
  wire :inval_dbg_snoop_forme
  wire :inval_dbg_snoop_local_reject
  wire :inval_dbg_an_ac_back_inv_q, width: 7
  wire :inval_dbg_an_ac_back_inv_lpar_id_q, width: 8
  wire :inval_dbg_an_ac_back_inv_addr_q, width: 42
  wire :inval_dbg_snoop_valid_q, width: 3
  wire :inval_dbg_snoop_ack_q, width: 3
  wire :inval_dbg_snoop_attr_q, width: 35
  wire :inval_dbg_snoop_attr_tlb_spec_q, width: 2
  wire :inval_dbg_snoop_vpn_q, width: 35
  wire :inval_dbg_lsu_tokens_q, width: 2
  wire :tlb_req_dbg_ierat_iu5_valid_q
  wire :tlb_req_dbg_ierat_iu5_thdid, width: 2
  wire :tlb_req_dbg_ierat_iu5_state_q, width: 4
  wire :tlb_req_dbg_ierat_inptr_q, width: 2
  wire :tlb_req_dbg_ierat_outptr_q, width: 2
  wire :tlb_req_dbg_ierat_req_valid_q, width: 4
  wire :tlb_req_dbg_ierat_req_nonspec_q, width: 4
  wire :tlb_req_dbg_ierat_req_thdid, width: 8
  wire :tlb_req_dbg_ierat_req_dup_q, width: 4
  wire :tlb_req_dbg_derat_ex6_valid_q
  wire :tlb_req_dbg_derat_ex6_thdid, width: 2
  wire :tlb_req_dbg_derat_ex6_state_q, width: 4
  wire :tlb_req_dbg_derat_inptr_q, width: 2
  wire :tlb_req_dbg_derat_outptr_q, width: 2
  wire :tlb_req_dbg_derat_req_valid_q, width: 4
  wire :tlb_req_dbg_derat_req_thdid, width: 8
  wire :tlb_req_dbg_derat_req_ttype_q, width: 8
  wire :tlb_req_dbg_derat_req_dup_q, width: 4
  wire :tlb_ctl_dbg_seq_q, width: 6
  wire :tlb_ctl_dbg_seq_idle
  wire :tlb_ctl_dbg_seq_any_done_sig
  wire :tlb_ctl_dbg_seq_abort
  wire :tlb_ctl_dbg_any_tlb_req_sig
  wire :tlb_ctl_dbg_any_req_taken_sig
  wire :tlb_ctl_dbg_tag0_valid
  wire :tlb_ctl_dbg_tag0_thdid, width: 2
  wire :tlb_ctl_dbg_tag0_type, width: 3
  wire :tlb_ctl_dbg_tag0_wq, width: 2
  wire :tlb_ctl_dbg_tag0_gs
  wire :tlb_ctl_dbg_tag0_pr
  wire :tlb_ctl_dbg_tag0_atsel
  wire :tlb_ctl_dbg_tag5_tlb_write_q, width: 4
  wire :tlb_ctl_dbg_resv_valid, width: 4
  wire :tlb_ctl_dbg_set_resv, width: 4
  wire :tlb_ctl_dbg_resv_match_vec_q, width: 4
  wire :tlb_ctl_dbg_any_tag_flush_sig
  wire :tlb_ctl_dbg_resv0_tag0_lpid_match
  wire :tlb_ctl_dbg_resv0_tag0_pid_match
  wire :tlb_ctl_dbg_resv0_tag0_as_snoop_match
  wire :tlb_ctl_dbg_resv0_tag0_gs_snoop_match
  wire :tlb_ctl_dbg_resv0_tag0_as_tlbwe_match
  wire :tlb_ctl_dbg_resv0_tag0_gs_tlbwe_match
  wire :tlb_ctl_dbg_resv0_tag0_ind_match
  wire :tlb_ctl_dbg_resv0_tag0_epn_loc_match
  wire :tlb_ctl_dbg_resv0_tag0_epn_glob_match
  wire :tlb_ctl_dbg_resv0_tag0_class_match
  wire :tlb_ctl_dbg_resv1_tag0_lpid_match
  wire :tlb_ctl_dbg_resv1_tag0_pid_match
  wire :tlb_ctl_dbg_resv1_tag0_as_snoop_match
  wire :tlb_ctl_dbg_resv1_tag0_gs_snoop_match
  wire :tlb_ctl_dbg_resv1_tag0_as_tlbwe_match
  wire :tlb_ctl_dbg_resv1_tag0_gs_tlbwe_match
  wire :tlb_ctl_dbg_resv1_tag0_ind_match
  wire :tlb_ctl_dbg_resv1_tag0_epn_loc_match
  wire :tlb_ctl_dbg_resv1_tag0_epn_glob_match
  wire :tlb_ctl_dbg_resv1_tag0_class_match
  wire :tlb_ctl_dbg_resv2_tag0_lpid_match
  wire :tlb_ctl_dbg_resv2_tag0_pid_match
  wire :tlb_ctl_dbg_resv2_tag0_as_snoop_match
  wire :tlb_ctl_dbg_resv2_tag0_gs_snoop_match
  wire :tlb_ctl_dbg_resv2_tag0_as_tlbwe_match
  wire :tlb_ctl_dbg_resv2_tag0_gs_tlbwe_match
  wire :tlb_ctl_dbg_resv2_tag0_ind_match
  wire :tlb_ctl_dbg_resv2_tag0_epn_loc_match
  wire :tlb_ctl_dbg_resv2_tag0_epn_glob_match
  wire :tlb_ctl_dbg_resv2_tag0_class_match
  wire :tlb_ctl_dbg_resv3_tag0_lpid_match
  wire :tlb_ctl_dbg_resv3_tag0_pid_match
  wire :tlb_ctl_dbg_resv3_tag0_as_snoop_match
  wire :tlb_ctl_dbg_resv3_tag0_gs_snoop_match
  wire :tlb_ctl_dbg_resv3_tag0_as_tlbwe_match
  wire :tlb_ctl_dbg_resv3_tag0_gs_tlbwe_match
  wire :tlb_ctl_dbg_resv3_tag0_ind_match
  wire :tlb_ctl_dbg_resv3_tag0_epn_loc_match
  wire :tlb_ctl_dbg_resv3_tag0_epn_glob_match
  wire :tlb_ctl_dbg_resv3_tag0_class_match
  wire :tlb_ctl_dbg_clr_resv_q, width: 4
  wire :tlb_ctl_dbg_clr_resv_terms, width: 4
  wire :tlb_cmp_dbg_tag4, width: 122
  wire :tlb_cmp_dbg_tag4_wayhit, width: 5
  wire :tlb_cmp_dbg_addr4, width: 7
  wire :tlb_cmp_dbg_tag4_way, width: 168
  wire :tlb_cmp_dbg_tag4_parerr, width: 5
  wire :tlb_cmp_dbg_tag4_lru_dataout_q, width: 12
  wire :tlb_cmp_dbg_tag5_tlb_datain_q, width: 168
  wire :tlb_cmp_dbg_tag5_lru_datain_q, width: 12
  wire :tlb_cmp_dbg_tag5_lru_write
  wire :tlb_cmp_dbg_tag5_any_exception
  wire :tlb_cmp_dbg_tag5_except_type_q, width: 4
  wire :tlb_cmp_dbg_tag5_except_thdid_q, width: 2
  wire :tlb_cmp_dbg_tag5_erat_rel_val, width: 10
  wire :tlb_cmp_dbg_tag5_erat_rel_data, width: 132
  wire :tlb_cmp_dbg_erat_dup_q, width: 20
  wire :tlb_cmp_dbg_addr_enable, width: 9
  wire :tlb_cmp_dbg_pgsize_enable
  wire :tlb_cmp_dbg_class_enable
  wire :tlb_cmp_dbg_extclass_enable, width: 2
  wire :tlb_cmp_dbg_state_enable, width: 2
  wire :tlb_cmp_dbg_thdid_enable
  wire :tlb_cmp_dbg_pid_enable
  wire :tlb_cmp_dbg_lpid_enable
  wire :tlb_cmp_dbg_ind_enable
  wire :tlb_cmp_dbg_iprot_enable
  wire :tlb_cmp_dbg_way0_entry_v
  wire :tlb_cmp_dbg_way0_addr_match
  wire :tlb_cmp_dbg_way0_pgsize_match
  wire :tlb_cmp_dbg_way0_class_match
  wire :tlb_cmp_dbg_way0_extclass_match
  wire :tlb_cmp_dbg_way0_state_match
  wire :tlb_cmp_dbg_way0_thdid_match
  wire :tlb_cmp_dbg_way0_pid_match
  wire :tlb_cmp_dbg_way0_lpid_match
  wire :tlb_cmp_dbg_way0_ind_match
  wire :tlb_cmp_dbg_way0_iprot_match
  wire :tlb_cmp_dbg_way1_entry_v
  wire :tlb_cmp_dbg_way1_addr_match
  wire :tlb_cmp_dbg_way1_pgsize_match
  wire :tlb_cmp_dbg_way1_class_match
  wire :tlb_cmp_dbg_way1_extclass_match
  wire :tlb_cmp_dbg_way1_state_match
  wire :tlb_cmp_dbg_way1_thdid_match
  wire :tlb_cmp_dbg_way1_pid_match
  wire :tlb_cmp_dbg_way1_lpid_match
  wire :tlb_cmp_dbg_way1_ind_match
  wire :tlb_cmp_dbg_way1_iprot_match
  wire :tlb_cmp_dbg_way2_entry_v
  wire :tlb_cmp_dbg_way2_addr_match
  wire :tlb_cmp_dbg_way2_pgsize_match
  wire :tlb_cmp_dbg_way2_class_match
  wire :tlb_cmp_dbg_way2_extclass_match
  wire :tlb_cmp_dbg_way2_state_match
  wire :tlb_cmp_dbg_way2_thdid_match
  wire :tlb_cmp_dbg_way2_pid_match
  wire :tlb_cmp_dbg_way2_lpid_match
  wire :tlb_cmp_dbg_way2_ind_match
  wire :tlb_cmp_dbg_way2_iprot_match
  wire :tlb_cmp_dbg_way3_entry_v
  wire :tlb_cmp_dbg_way3_addr_match
  wire :tlb_cmp_dbg_way3_pgsize_match
  wire :tlb_cmp_dbg_way3_class_match
  wire :tlb_cmp_dbg_way3_extclass_match
  wire :tlb_cmp_dbg_way3_state_match
  wire :tlb_cmp_dbg_way3_thdid_match
  wire :tlb_cmp_dbg_way3_pid_match
  wire :tlb_cmp_dbg_way3_lpid_match
  wire :tlb_cmp_dbg_way3_ind_match
  wire :tlb_cmp_dbg_way3_iprot_match
  wire :lrat_dbg_tag1_addr_enable
  wire :lrat_dbg_tag2_matchline_q, width: 8
  wire :lrat_dbg_entry0_addr_match
  wire :lrat_dbg_entry0_lpid_match
  wire :lrat_dbg_entry0_entry_v
  wire :lrat_dbg_entry0_entry_x
  wire :lrat_dbg_entry0_size, width: 4
  wire :lrat_dbg_entry1_addr_match
  wire :lrat_dbg_entry1_lpid_match
  wire :lrat_dbg_entry1_entry_v
  wire :lrat_dbg_entry1_entry_x
  wire :lrat_dbg_entry1_size, width: 4
  wire :lrat_dbg_entry2_addr_match
  wire :lrat_dbg_entry2_lpid_match
  wire :lrat_dbg_entry2_entry_v
  wire :lrat_dbg_entry2_entry_x
  wire :lrat_dbg_entry2_size, width: 4
  wire :lrat_dbg_entry3_addr_match
  wire :lrat_dbg_entry3_lpid_match
  wire :lrat_dbg_entry3_entry_v
  wire :lrat_dbg_entry3_entry_x
  wire :lrat_dbg_entry3_size, width: 4
  wire :lrat_dbg_entry4_addr_match
  wire :lrat_dbg_entry4_lpid_match
  wire :lrat_dbg_entry4_entry_v
  wire :lrat_dbg_entry4_entry_x
  wire :lrat_dbg_entry4_size, width: 4
  wire :lrat_dbg_entry5_addr_match
  wire :lrat_dbg_entry5_lpid_match
  wire :lrat_dbg_entry5_entry_v
  wire :lrat_dbg_entry5_entry_x
  wire :lrat_dbg_entry5_size, width: 4
  wire :lrat_dbg_entry6_addr_match
  wire :lrat_dbg_entry6_lpid_match
  wire :lrat_dbg_entry6_entry_v
  wire :lrat_dbg_entry6_entry_x
  wire :lrat_dbg_entry6_size, width: 4
  wire :lrat_dbg_entry7_addr_match
  wire :lrat_dbg_entry7_lpid_match
  wire :lrat_dbg_entry7_entry_v
  wire :lrat_dbg_entry7_entry_x
  wire :lrat_dbg_entry7_size, width: 4
  wire :htw_dbg_seq_idle
  wire :htw_dbg_pte0_seq_idle
  wire :htw_dbg_pte1_seq_idle
  wire :htw_dbg_seq_q, width: 2
  wire :htw_dbg_inptr_q, width: 2
  wire :htw_dbg_pte0_seq_q, width: 3
  wire :htw_dbg_pte1_seq_q, width: 3
  wire :htw_dbg_ptereload_ptr_q
  wire :htw_dbg_lsuptr_q, width: 2
  wire :htw_dbg_req_valid_q, width: 4
  wire :htw_dbg_resv_valid_vec, width: 4
  wire :htw_dbg_tag4_clr_resv_q, width: 4
  wire :htw_dbg_tag4_clr_resv_terms, width: 4
  wire :htw_dbg_pte0_score_ptr_q, width: 2
  wire :htw_dbg_pte0_score_cl_offset_q, width: 3
  wire :htw_dbg_pte0_score_error_q, width: 3
  wire :htw_dbg_pte0_score_qwbeat_q, width: 4
  wire :htw_dbg_pte0_score_pending_q
  wire :htw_dbg_pte0_score_ibit_q
  wire :htw_dbg_pte0_score_dataval_q
  wire :htw_dbg_pte0_reld_for_me_tm1
  wire :htw_dbg_pte1_score_ptr_q, width: 2
  wire :htw_dbg_pte1_score_cl_offset_q, width: 3
  wire :htw_dbg_pte1_score_error_q, width: 3
  wire :htw_dbg_pte1_score_qwbeat_q, width: 4
  wire :htw_dbg_pte1_score_pending_q
  wire :htw_dbg_pte1_score_ibit_q
  wire :htw_dbg_pte1_score_dataval_q
  wire :htw_dbg_pte1_reld_for_me_tm1
  wire :tlb_delayed_act, width: 25
  wire :unused_dc, width: 73
  wire :unused_dc_array_scan
  wire :lcb_clkoff_dc_b
  wire :lcb_act_dis_dc
  wire :lcb_d_mode_dc
  wire :lcb_delay_lclkr_dc, width: 5
  wire :lcb_mpw1_dc_b, width: 5
  wire :lcb_mpw2_dc_b
  wire :g6t_gptr_lcb_clkoff_dc_b
  wire :g6t_gptr_lcb_act_dis_dc
  wire :g6t_gptr_lcb_d_mode_dc
  wire :g6t_gptr_lcb_delay_lclkr_dc, width: 5
  wire :g6t_gptr_lcb_mpw1_dc_b, width: 5
  wire :g6t_gptr_lcb_mpw2_dc_b
  wire :g8t_gptr_lcb_clkoff_dc_b
  wire :g8t_gptr_lcb_act_dis_dc
  wire :g8t_gptr_lcb_d_mode_dc
  wire :g8t_gptr_lcb_delay_lclkr_dc, width: 5
  wire :g8t_gptr_lcb_mpw1_dc_b, width: 5
  wire :g8t_gptr_lcb_mpw2_dc_b
  wire :pc_func_sl_thold_2, width: 2
  wire :pc_func_slp_sl_thold_2, width: 2
  wire :pc_func_slp_nsl_thold_2
  wire :pc_fce_2
  wire :pc_cfg_sl_thold_2
  wire :pc_cfg_slp_sl_thold_2
  wire :pc_sg_2, width: 2
  wire :pc_sg_1, width: 2
  wire :pc_sg_0, width: 2
  wire :pc_func_sl_thold_0, width: 2
  wire :pc_func_sl_thold_0_b, width: 2
  wire :pc_func_slp_sl_thold_0, width: 2
  wire :pc_func_slp_sl_thold_0_b, width: 2
  wire :pc_abst_sl_thold_0
  wire :pc_abst_slp_sl_thold_0
  wire :pc_repr_sl_thold_0
  wire :pc_time_sl_thold_0
  wire :pc_ary_nsl_thold_0
  wire :pc_ary_slp_nsl_thold_0
  wire :pc_mm_bolt_sl_thold_0
  wire :pc_mm_bo_enable_2
  wire :pc_mm_abist_g8t_wenb_q
  wire :pc_mm_abist_g8t1p_renb_0_q
  wire :pc_mm_abist_di_0_q, width: 4
  wire :pc_mm_abist_g8t_bw_1_q
  wire :pc_mm_abist_g8t_bw_0_q
  wire :pc_mm_abist_waddr_0_q, width: 10
  wire :pc_mm_abist_raddr_0_q, width: 10
  wire :pc_mm_abist_wl128_comp_ena_q
  wire :pc_mm_abist_g8t_dcomp_q, width: 4
  wire :pc_mm_abist_dcomp_g6t_2r_q, width: 4
  wire :pc_mm_abist_di_g6t_2r_q, width: 4
  wire :pc_mm_abist_g6t_r_wb_q
  wire :time_scan_in_int
  wire :time_scan_out_int
  wire :func_scan_in_int, width: 10
  wire :func_scan_out_int, width: 10
  wire :repr_scan_in_int
  wire :repr_scan_out_int
  wire :abst_scan_in_int, width: 2
  wire :abst_scan_out_int, width: 2
  wire :bcfg_scan_in_int
  wire :bcfg_scan_out_int
  wire :ccfg_scan_in_int
  wire :ccfg_scan_out_int
  wire :dcfg_scan_in_int
  wire :dcfg_scan_out_int
  wire :siv_0, width: 2
  wire :sov_0, width: 2
  wire :siv_1, width: 3
  wire :sov_1, width: 3
  wire :bsiv
  wire :bsov
  wire :tidn
  wire :tiup
  wire :iu_mm_ierat_thdid_sig, width: 4
  wire :iu_mm_ierat_flush_sig, width: 4
  wire :iu_mm_ierat_mmucr0_we_sig, width: 2
  wire :iu_mm_ierat_mmucr1_we_sig, width: 2
  wire :iu_mm_hold_ack_sig, width: 2
  wire :iu_mm_bus_snoop_hold_ack_sig, width: 2
  wire :xu_mm_derat_mmucr0_we_sig, width: 2
  wire :xu_mm_derat_mmucr1_we_sig, width: 2
  wire :xu_mm_derat_thdid_sig, width: 4
  wire :mm_xu_ord_n_flush_req_sig, width: 2
  wire :mm_xu_ord_np1_flush_req_sig, width: 2
  wire :mm_xu_ord_read_done_sig, width: 2
  wire :mm_xu_ord_write_done_sig, width: 2
  wire :xu_mm_msr_gs_sig, width: 2
  wire :xu_mm_msr_pr_sig, width: 2
  wire :xu_mm_msr_is_sig, width: 2
  wire :xu_mm_msr_ds_sig, width: 2
  wire :xu_mm_msr_cm_sig, width: 2
  wire :xu_mm_spr_epcr_dgtmi_sig, width: 2
  wire :xu_mm_spr_epcr_dmiuh_sig, width: 2
  wire :xu_rf1_flush_sig, width: 2
  wire :xu_ex1_flush_sig, width: 2
  wire :xu_ex2_flush_sig, width: 2
  wire :xu_ex3_flush_sig, width: 4
  wire :xu_ex4_flush_sig, width: 2
  wire :xu_ex5_flush_sig, width: 2
  wire :xu_mm_ex4_flush_sig, width: 4
  wire :xu_mm_ex5_flush_sig, width: 4
  wire :xu_mm_ierat_flush_sig, width: 4
  wire :xu_mm_ierat_miss_sig, width: 4
  wire :mm_xu_tlb_multihit_err_sig, width: 2
  wire :mm_xu_tlb_par_err_sig, width: 2
  wire :mm_xu_lru_par_err_sig, width: 2
  wire :mm_xu_ord_tlb_multihit_sig
  wire :mm_xu_ord_tlb_par_err_sig
  wire :mm_xu_ord_lru_par_err_sig
  wire :xu_mm_rf1_val_sig, width: 2
  wire :lq_mm_perf_dtlb_sig, width: 4
  wire :iu_mm_perf_itlb_sig, width: 4
  wire :xu_mm_msr_gs_perf, width: 4
  wire :xu_mm_msr_pr_perf, width: 4
  wire :mm_iu_ierat_pid_sig, width: 28
  wire :mm_xu_derat_pid_sig, width: 28
  wire :mm_iu_ierat_mmucr0_sig, width: 40
  wire :mm_xu_derat_mmucr0_sig, width: 40
  wire :cp_mm_except_taken_t0_sig, width: 6
  wire :cp_mm_except_taken_t1_sig, width: 6
  wire :mmq_inval_ac_func_scan_in
  wire :mmq_inval_ac_func_scan_out
  wire :mmq_inval_pc_sg_2
  wire :mmq_inval_pc_func_sl_thold_2
  wire :mmq_inval_pc_func_slp_sl_thold_2
  wire :mmq_inval_mmucr2_act_override
  wire :mmq_inval_mmucr0_0, width: 18
  wire :mmq_inval_mmucr0_1, width: 18
  wire :mmq_inval_mmucr1, width: 8
  wire :mmq_inval_mmucr1_csinv, width: 2
  wire :mmq_inval_xu_ex3_flush, width: 2
  wire :mmq_inval_tlb_req_quiesce, width: 2
  wire :mmq_inval_htw_lsu_thdid, width: 2
  wire :mmq_inval_htw_quiesce, width: 2
  wire :mmq_spr_ac_func_scan_in, width: 2
  wire :mmq_spr_ac_func_scan_out, width: 2
  wire :mmq_spr_ac_bcfg_scan_out
  wire :mmq_spr_pc_sg_2
  wire :mmq_spr_pc_func_sl_thold_2
  wire :mmq_spr_pc_func_slp_sl_thold_2
  wire :mmq_spr_xu_mm_ccr2_notlb_b
  wire :mmq_spr_mmucr2_act_override, width: 2
  wire :mmq_spr_tlb_delayed_act, width: 2
  wire :mmq_spr_mm_iu_ierat_pid0, width: 14
  wire :mmq_spr_mm_iu_ierat_pid1, width: 14
  wire :mmq_spr_mm_iu_ierat_mmucr0_0, width: 20
  wire :mmq_spr_mm_iu_ierat_mmucr0_1, width: 20
  wire :mmq_spr_mm_xu_derat_pid0, width: 14
  wire :mmq_spr_mm_xu_derat_pid1, width: 14
  wire :mmq_spr_mm_xu_derat_mmucr0_0, width: 20
  wire :mmq_spr_mm_xu_derat_mmucr0_1, width: 20
  wire :mmq_dbg_pc_func_slp_sl_thold_2
  wire :mmq_dbg_pc_sg_2
  wire :mmq_dbg_lcb_delay_lclkr_dc
  wire :mmq_dbg_lcb_mpw1_dc_b
  wire :mmq_dbg_scan_in
  wire :mmq_dbg_scan_out
  wire :mmq_dbg_mmucr2, width: 4
  wire :mmq_dbg_mm_xu_lsu_req
  wire :mmq_dbg_mm_xu_hold_req
  wire :mmq_dbg_xu_mm_hold_ack
  wire :mmq_dbg_mm_xu_hold_done
  wire :mmq_dbg_tlbwe_back_inv_attr, width: 2
  wire :mmq_dbg_mm_xu_eratmiss_done
  wire :mmq_dbg_mm_iu_barrier_done
  wire :mmq_dbg_mm_xu_ex3_flush_req
  wire :mmq_dbg_mm_xu_illeg_instr
  wire :mmq_dbg_mm_xu_cr0_eq
  wire :mmq_dbg_mm_xu_cr0_eq_valid
  wire :mmq_perf_pc_func_sl_thold_2
  wire :mmq_perf_pc_sg_2
  wire :mmq_perf_lcb_delay_lclkr_dc
  wire :mmq_perf_lcb_mpw1_dc_b
  wire :mmq_perf_scan_in
  wire :mmq_perf_scan_out
  wire :mmq_perf_xu_mm_ccr2_notlb_b
  wire :mmq_perf_tlb_tag0_type, width: 2
  wire :mmq_perf_mmq_spr_event_mux_ctrls, width: 24
  wire :mmq_perv_func_scan_in, width: 10
  wire :mmq_perv_func_scan_out, width: 10
  wire :mmq_perv_abst_scan_out, width: 2
  wire :tlb_gen_logic_mmq_tlb_req_ac_func_scan_in
  wire :tlb_gen_logic_mmq_tlb_req_ac_func_scan_out
  wire :tlb_gen_logic_mmq_tlb_req_pc_sg_2
  wire :tlb_gen_logic_mmq_tlb_req_pc_func_sl_thold_2
  wire :tlb_gen_logic_mmq_tlb_req_pc_func_slp_sl_thold_2
  wire :tlb_gen_logic_mmq_tlb_req_xu_mm_ccr2_notlb_b
  wire :tlb_gen_logic_mmq_tlb_req_mmucr2_act_override
  wire :tlb_gen_logic_mmq_tlb_ctl_pc_sg_2
  wire :tlb_gen_logic_mmq_tlb_ctl_pc_func_sl_thold_2
  wire :tlb_gen_logic_mmq_tlb_ctl_pc_func_slp_sl_thold_2
  wire :tlb_gen_logic_mmq_tlb_ctl_ac_func_scan_in
  wire :tlb_gen_logic_mmq_tlb_ctl_ac_func_scan_out
  wire :tlb_gen_logic_mmq_tlb_ctl_xu_mm_ex2_epn, width: 52
  wire :tlb_gen_logic_mmq_tlb_ctl_xu_mm_ccr2_notlb_b
  wire :tlb_gen_logic_mmq_tlb_ctl_xu_ex3_flush, width: 2
  wire :tlb_gen_logic_mmq_tlb_ctl_mmucr1_tlbi_msb
  wire :tlb_gen_logic_mmq_tlb_ctl_mmucr1_tlbwe_binv
  wire :tlb_gen_logic_mmq_tlb_ctl_mas3_0_usxwr, width: 4
  wire :tlb_gen_logic_mmq_tlb_ctl_mas3_1_usxwr, width: 4
  wire :tlb_gen_logic_mmq_tlb_ctl_pte_tag0_lpn, width: 30
  wire :tlb_gen_logic_mmq_tlb_cmp_pc_sg_2
  wire :tlb_gen_logic_mmq_tlb_cmp_pc_func_sl_thold_2
  wire :tlb_gen_logic_mmq_tlb_cmp_pc_func_slp_sl_thold_2
  wire :tlb_gen_logic_mmq_tlb_cmp_ac_func_scan_in, width: 3
  wire :tlb_gen_logic_mmq_tlb_cmp_ac_func_scan_out, width: 3
  wire :tlb_gen_logic_mmq_tlb_cmp_xu_mm_ccr2_notlb_b
  wire :tlb_gen_logic_mmq_tlb_cmp_mmucr1, width: 9
  wire :tlb_gen_logic_mmq_tlb_cmp_tlb_tag0_type, width: 2
  wire :tlb_gen_logic_mmq_tlb_cmp_lru_write, width: 16
  wire :tlb_gen_logic_mmq_tlb_cmp_lru_datain, width: 16
  wire :tlb_gen_logic_mmq_tlb_cmp_tlb_delayed_act, width: 8
  wire :tlb_gen_logic_mmq_tlb_lrat_ac_func_scan_in
  wire :tlb_gen_logic_mmq_tlb_lrat_ac_func_scan_out
  wire :tlb_gen_logic_mmq_tlb_lrat_pc_sg_2
  wire :tlb_gen_logic_mmq_tlb_lrat_pc_func_sl_thold_2
  wire :tlb_gen_logic_mmq_tlb_lrat_pc_func_slp_sl_thold_2
  wire :tlb_gen_logic_mmq_tlb_lrat_xu_mm_ccr2_notlb_b
  wire :tlb_gen_logic_mmq_tlb_lrat_tlb_delayed_act, width: 4
  wire :tlb_gen_logic_mmq_tlb_lrat_mmucr2_act_override
  wire :tlb_gen_logic_mmq_tlb_lrat_xu_ex3_flush, width: 2
  wire :tlb_gen_logic_mmq_tlb_lrat_tlb_tag0_epn, width: 30
  wire :tlb_gen_logic_mmq_tlb_lrat_mas2_0_epn, width: 30
  wire :tlb_gen_logic_mmq_tlb_lrat_mas3_0_rpnl, width: 20
  wire :tlb_gen_logic_mmq_tlb_lrat_mmucr3_0_x
  wire :tlb_gen_logic_mmq_tlb_lrat_mas2_1_epn, width: 30
  wire :tlb_gen_logic_mmq_tlb_lrat_mas3_1_rpnl, width: 20
  wire :tlb_gen_logic_mmq_tlb_lrat_mmucr3_1_x
  wire :tlb_gen_logic_mmq_htw_pc_sg_2
  wire :tlb_gen_logic_mmq_htw_pc_func_sl_thold_2
  wire :tlb_gen_logic_mmq_htw_pc_func_slp_sl_thold_2
  wire :tlb_gen_logic_mmq_htw_ac_func_scan_in, width: 2
  wire :tlb_gen_logic_mmq_htw_ac_func_scan_out, width: 2
  wire :tlb_gen_logic_mmq_htw_xu_mm_ccr2_notlb_b
  wire :tlb_gen_logic_mmq_htw_mmucr2_act_override
  wire :tlb_gen_logic_mmq_htw_tlb_delayed_act, width: 5
  wire :tlb_gen_instance_tlb_array0_act
  wire :tlb_gen_instance_tlb_array0_abst_scan_in
  wire :tlb_gen_instance_tlb_array0_repr_scan_in
  wire :tlb_gen_instance_tlb_array0_time_scan_in
  wire :tlb_gen_instance_tlb_array0_abst_scan_out
  wire :tlb_gen_instance_tlb_array0_repr_scan_out
  wire :tlb_gen_instance_tlb_array0_time_scan_out
  wire :tlb_gen_instance_tlb_array0_lcb_sg_1
  wire :tlb_gen_instance_tlb_array0_lcb_time_sg_0
  wire :tlb_gen_instance_tlb_array0_lcb_repr_sg_0
  wire :tlb_gen_instance_tlb_array0_addr_abist, width: 7
  wire :tlb_gen_instance_tlb_array0_pc_bo_select
  wire :tlb_gen_instance_tlb_array0_bo_pc_failout
  wire :tlb_gen_instance_tlb_array0_bo_pc_diagloop
  wire :tlb_gen_instance_tlb_array0_tri_lcb_mpw1_dc_b
  wire :tlb_gen_instance_tlb_array0_tri_lcb_delay_lclkr_dc
  wire :tlb_gen_instance_tlb_array0_write_enable
  wire :tlb_gen_instance_tlb_array0_data_out, width: 168
  wire :tlb_gen_instance_tlb_array1_act
  wire :tlb_gen_instance_tlb_array1_abst_scan_in
  wire :tlb_gen_instance_tlb_array1_repr_scan_in
  wire :tlb_gen_instance_tlb_array1_time_scan_in
  wire :tlb_gen_instance_tlb_array1_abst_scan_out
  wire :tlb_gen_instance_tlb_array1_repr_scan_out
  wire :tlb_gen_instance_tlb_array1_time_scan_out
  wire :tlb_gen_instance_tlb_array1_lcb_sg_1
  wire :tlb_gen_instance_tlb_array1_lcb_time_sg_0
  wire :tlb_gen_instance_tlb_array1_lcb_repr_sg_0
  wire :tlb_gen_instance_tlb_array1_addr_abist, width: 7
  wire :tlb_gen_instance_tlb_array1_pc_bo_select
  wire :tlb_gen_instance_tlb_array1_bo_pc_failout
  wire :tlb_gen_instance_tlb_array1_bo_pc_diagloop
  wire :tlb_gen_instance_tlb_array1_tri_lcb_mpw1_dc_b
  wire :tlb_gen_instance_tlb_array1_tri_lcb_delay_lclkr_dc
  wire :tlb_gen_instance_tlb_array1_write_enable
  wire :tlb_gen_instance_tlb_array1_data_out, width: 168
  wire :tlb_gen_instance_tlb_array2_act
  wire :tlb_gen_instance_tlb_array2_abst_scan_in
  wire :tlb_gen_instance_tlb_array2_repr_scan_in
  wire :tlb_gen_instance_tlb_array2_time_scan_in
  wire :tlb_gen_instance_tlb_array2_abst_scan_out
  wire :tlb_gen_instance_tlb_array2_repr_scan_out
  wire :tlb_gen_instance_tlb_array2_time_scan_out
  wire :tlb_gen_instance_tlb_array2_lcb_sg_1
  wire :tlb_gen_instance_tlb_array2_lcb_time_sg_0
  wire :tlb_gen_instance_tlb_array2_lcb_repr_sg_0
  wire :tlb_gen_instance_tlb_array2_addr_abist, width: 7
  wire :tlb_gen_instance_tlb_array2_pc_bo_select
  wire :tlb_gen_instance_tlb_array2_bo_pc_failout
  wire :tlb_gen_instance_tlb_array2_bo_pc_diagloop
  wire :tlb_gen_instance_tlb_array2_tri_lcb_mpw1_dc_b
  wire :tlb_gen_instance_tlb_array2_tri_lcb_delay_lclkr_dc
  wire :tlb_gen_instance_tlb_array2_write_enable
  wire :tlb_gen_instance_tlb_array2_data_out, width: 168
  wire :tlb_gen_instance_tlb_array3_act
  wire :tlb_gen_instance_tlb_array3_abst_scan_in
  wire :tlb_gen_instance_tlb_array3_repr_scan_in
  wire :tlb_gen_instance_tlb_array3_time_scan_in
  wire :tlb_gen_instance_tlb_array3_abst_scan_out
  wire :tlb_gen_instance_tlb_array3_repr_scan_out
  wire :tlb_gen_instance_tlb_array3_time_scan_out
  wire :tlb_gen_instance_tlb_array3_lcb_sg_1
  wire :tlb_gen_instance_tlb_array3_lcb_time_sg_0
  wire :tlb_gen_instance_tlb_array3_lcb_repr_sg_0
  wire :tlb_gen_instance_tlb_array3_addr_abist, width: 7
  wire :tlb_gen_instance_tlb_array3_pc_bo_select
  wire :tlb_gen_instance_tlb_array3_bo_pc_failout
  wire :tlb_gen_instance_tlb_array3_bo_pc_diagloop
  wire :tlb_gen_instance_tlb_array3_tri_lcb_mpw1_dc_b
  wire :tlb_gen_instance_tlb_array3_tri_lcb_delay_lclkr_dc
  wire :tlb_gen_instance_tlb_array3_write_enable
  wire :tlb_gen_instance_tlb_array3_data_out, width: 168
  wire :tlb_gen_instance_lru_array0_rd_act
  wire :tlb_gen_instance_lru_array0_wr_act
  wire :tlb_gen_instance_lru_array0_func_scan_out
  wire :tlb_gen_instance_lru_array0_lcb_sg_0
  wire :tlb_gen_instance_lru_array0_lcb_sl_thold_0_b
  wire :tlb_gen_instance_lru_array0_time_scan_in
  wire :tlb_gen_instance_lru_array0_time_scan_out
  wire :tlb_gen_instance_lru_array0_abst_scan_in
  wire :tlb_gen_instance_lru_array0_abst_scan_out
  wire :tlb_gen_instance_lru_array0_repr_scan_in
  wire :tlb_gen_instance_lru_array0_repr_scan_out
  wire :tlb_gen_instance_lru_array0_abist_wr_adr, width: 7
  wire :tlb_gen_instance_lru_array0_abist_rd0_adr, width: 7
  wire :tlb_gen_instance_lru_array0_pc_bo_select
  wire :tlb_gen_instance_lru_array0_bo_pc_failout
  wire :tlb_gen_instance_lru_array0_bo_pc_diagloop
  wire :tlb_gen_instance_lru_array0_tri_lcb_mpw1_dc_b
  wire :tlb_gen_instance_lru_array0_tri_lcb_delay_lclkr_dc
  wire :tlb_gen_instance_lru_array0_dout, width: 16
  wire :tlb_mas_thdid_dbg_2_2
  wire :tlb_mas_thdid_dbg_3_3
  wire :lrat_mas_thdid_dbg_2_2
  wire :lrat_mas_thdid_dbg_3_3
  wire :func_scan_out_int_0_0
  wire :func_scan_out_int_4_4
  wire :func_scan_out_int_5_5
  wire :func_scan_out_int_8_8
  wire :func_scan_out_int_9_9
  wire :abst_scan_int_3_3
  wire :abst_scan_int_6_6
  wire :abst_scan_out_int_0_0
  wire :abst_scan_out_int_1_1
  wire :unused_dc_0_0
  wire :unused_dc_1_1
  wire :unused_dc_6_2, width: 5
  wire :unused_dc_28_7, width: 22
  wire :unused_dc_40_29, width: 12
  wire :unused_dc_44_41, width: 4
  wire :unused_dc_48_45, width: 4
  wire :unused_dc_49_49
  wire :unused_dc_50_50
  wire :unused_dc_51_51
  wire :unused_dc_52_52
  wire :unused_dc_55_55
  wire :unused_dc_56_56
  wire :unused_dc_57_57
  wire :unused_dc_60_58, width: 3
  wire :unused_dc_63_61, width: 3
  wire :sov_0_0_0
  wire :sov_1_2_2
  wire :func_scan_out_0_0
  wire :func_scan_out_9_1, width: 9

  instance :mmq_inval, MmqInval
  port :vdd => [:mmq_inval, :vdd]
  port :gnd => [:mmq_inval, :gnd]
  port :clk => [:mmq_inval, :clk]
  port :rst => [:mmq_inval, :rst]
  port :tc_ac_ccflush_dc => [:mmq_inval, :tc_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:mmq_inval, :tc_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:mmq_inval, :tc_scan_diag_dc]
  port :tc_ac_lbist_en_dc => [:mmq_inval, :tc_lbist_en_dc]
  port :lcb_d_mode_dc => [:mmq_inval, :lcb_d_mode_dc]
  port :lcb_clkoff_dc_b => [:mmq_inval, :lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:mmq_inval, :lcb_act_dis_dc]
  port :lcb_mpw1_dc_b => [:mmq_inval, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:mmq_inval, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:mmq_inval, :lcb_delay_lclkr_dc]
  port :mmq_inval_ac_func_scan_in => [:mmq_inval, :ac_func_scan_in]
  port [:mmq_inval, :ac_func_scan_out] => :mmq_inval_ac_func_scan_out
  port :mmq_inval_pc_sg_2 => [:mmq_inval, :pc_sg_2]
  port :mmq_inval_pc_func_sl_thold_2 => [:mmq_inval, :pc_func_sl_thold_2]
  port :mmq_inval_pc_func_slp_sl_thold_2 => [:mmq_inval, :pc_func_slp_sl_thold_2]
  port :pc_func_slp_nsl_thold_2 => [:mmq_inval, :pc_func_slp_nsl_thold_2]
  port :pc_fce_2 => [:mmq_inval, :pc_fce_2]
  port :mmq_inval_mmucr2_act_override => [:mmq_inval, :mmucr2_act_override]
  port :xu_mm_hid_mmu_mode => [:mmq_inval, :xu_mm_ccr2_notlb]
  port [:mmq_inval, :xu_mm_ccr2_notlb_b] => :xu_mm_ccr2_notlb_b
  port [:mmq_inval, :mm_iu_ierat_snoop_coming] => :mm_iu_ierat_snoop_coming
  port [:mmq_inval, :mm_iu_ierat_snoop_val] => :mm_iu_ierat_snoop_val
  port [:mmq_inval, :mm_iu_ierat_snoop_attr] => :mm_iu_ierat_snoop_attr
  port [:mmq_inval, :mm_iu_ierat_snoop_vpn] => :mm_iu_ierat_snoop_vpn
  port :iu_mm_ierat_snoop_ack => [:mmq_inval, :iu_mm_ierat_snoop_ack]
  port [:mmq_inval, :mm_xu_derat_snoop_coming] => :mm_xu_derat_snoop_coming
  port [:mmq_inval, :mm_xu_derat_snoop_val] => :mm_xu_derat_snoop_val
  port [:mmq_inval, :mm_xu_derat_snoop_attr] => :mm_xu_derat_snoop_attr
  port [:mmq_inval, :mm_xu_derat_snoop_vpn] => :mm_xu_derat_snoop_vpn
  port :xu_mm_derat_snoop_ack => [:mmq_inval, :xu_mm_derat_snoop_ack]
  port [:mmq_inval, :tlb_snoop_coming] => :tlb_snoop_coming
  port [:mmq_inval, :tlb_snoop_val] => :tlb_snoop_val
  port [:mmq_inval, :tlb_snoop_attr] => :tlb_snoop_attr
  port [:mmq_inval, :tlb_snoop_vpn] => :tlb_snoop_vpn
  port :tlb_snoop_ack => [:mmq_inval, :tlb_snoop_ack]
  port :an_ac_back_inv => [:mmq_inval, :an_ac_back_inv]
  port :an_ac_back_inv_target => [:mmq_inval, :an_ac_back_inv_target]
  port :an_ac_back_inv_local => [:mmq_inval, :an_ac_back_inv_local]
  port :an_ac_back_inv_lbit => [:mmq_inval, :an_ac_back_inv_lbit]
  port :an_ac_back_inv_gs => [:mmq_inval, :an_ac_back_inv_gs]
  port :an_ac_back_inv_ind => [:mmq_inval, :an_ac_back_inv_ind]
  port :an_ac_back_inv_addr => [:mmq_inval, :an_ac_back_inv_addr]
  port :an_ac_back_inv_lpar_id => [:mmq_inval, :an_ac_back_inv_lpar_id]
  port :ac_an_power_managed_imm => [:mmq_inval, :ac_an_power_managed]
  port [:mmq_inval, :ac_an_back_inv_reject] => :ac_an_back_inv_reject
  port :lpidr_sig => [:mmq_inval, :lpidr]
  port :mas5_0_sgs => [:mmq_inval, :mas5_0_sgs]
  port :mas5_0_slpid => [:mmq_inval, :mas5_0_slpid]
  port :mas6_0_spid => [:mmq_inval, :mas6_0_spid]
  port :mas6_0_isize => [:mmq_inval, :mas6_0_isize]
  port :mas6_0_sind => [:mmq_inval, :mas6_0_sind]
  port :mas6_0_sas => [:mmq_inval, :mas6_0_sas]
  port :mmq_inval_mmucr0_0 => [:mmq_inval, :mmucr0_0]
  port :mas5_1_sgs => [:mmq_inval, :mas5_1_sgs]
  port :mas5_1_slpid => [:mmq_inval, :mas5_1_slpid]
  port :mas6_1_spid => [:mmq_inval, :mas6_1_spid]
  port :mas6_1_isize => [:mmq_inval, :mas6_1_isize]
  port :mas6_1_sind => [:mmq_inval, :mas6_1_sind]
  port :mas6_1_sas => [:mmq_inval, :mas6_1_sas]
  port :mmq_inval_mmucr0_1 => [:mmq_inval, :mmucr0_1]
  port :mmq_inval_mmucr1 => [:mmq_inval, :mmucr1]
  port :mmq_inval_mmucr1_csinv => [:mmq_inval, :mmucr1_csinv]
  port :mmucsr0_tlb0fi => [:mmq_inval, :mmucsr0_tlb0fi]
  port [:mmq_inval, :mmq_inval_tlb0fi_done] => :mmq_inval_tlb0fi_done
  port :xu_mm_rf1_val_sig => [:mmq_inval, :xu_mm_rf1_val]
  port :xu_mm_rf1_is_tlbivax => [:mmq_inval, :xu_mm_rf1_is_tlbivax]
  port :xu_mm_rf1_is_tlbilx => [:mmq_inval, :xu_mm_rf1_is_tlbilx]
  port :xu_mm_rf1_is_erativax => [:mmq_inval, :xu_mm_rf1_is_erativax]
  port :xu_mm_rf1_is_eratilx => [:mmq_inval, :xu_mm_rf1_is_eratilx]
  port :xu_mm_ex1_rs_is => [:mmq_inval, :xu_mm_ex1_rs_is]
  port :xu_mm_ex1_is_isync => [:mmq_inval, :xu_mm_ex1_is_isync]
  port :xu_mm_ex1_is_csync => [:mmq_inval, :xu_mm_ex1_is_csync]
  port :xu_mm_ex2_eff_addr_sig => [:mmq_inval, :xu_mm_ex2_eff_addr]
  port :xu_mm_rf1_t => [:mmq_inval, :xu_mm_rf1_t]
  port :xu_mm_rf1_itag => [:mmq_inval, :xu_mm_rf1_itag]
  port :xu_mm_msr_gs_sig => [:mmq_inval, :xu_mm_msr_gs]
  port :xu_mm_msr_pr_sig => [:mmq_inval, :xu_mm_msr_pr]
  port :xu_mm_spr_epcr_dgtmi_sig => [:mmq_inval, :xu_mm_spr_epcr_dgtmi]
  port [:mmq_inval, :xu_mm_epcr_dgtmi] => :xu_mm_epcr_dgtmi_sig
  port :xu_rf1_flush_sig => [:mmq_inval, :xu_rf1_flush]
  port :xu_ex1_flush_sig => [:mmq_inval, :xu_ex1_flush]
  port :xu_ex2_flush_sig => [:mmq_inval, :xu_ex2_flush]
  port :mmq_inval_xu_ex3_flush => [:mmq_inval, :xu_ex3_flush]
  port :xu_ex4_flush_sig => [:mmq_inval, :xu_ex4_flush]
  port :xu_ex5_flush_sig => [:mmq_inval, :xu_ex5_flush]
  port :xu_mm_lmq_stq_empty => [:mmq_inval, :xu_mm_lmq_stq_empty]
  port :iu_mm_lmq_empty => [:mmq_inval, :iu_mm_lmq_empty]
  port :tlb_ctl_barrier_done_sig => [:mmq_inval, :tlb_ctl_barrier_done]
  port :tlb_ctl_ex2_flush_req_sig => [:mmq_inval, :tlb_ctl_ex2_flush_req]
  port :tlb_ctl_ex2_illeg_instr_sig => [:mmq_inval, :tlb_ctl_ex2_illeg_instr]
  port :tlb_ctl_ex6_illeg_instr_sig => [:mmq_inval, :tlb_ctl_ex6_illeg_instr]
  port :tlb_ctl_ex2_itag_sig => [:mmq_inval, :tlb_ctl_ex2_itag]
  port :tlb_ctl_ord_type => [:mmq_inval, :tlb_ctl_ord_type]
  port :tlb_tag4_itag_sig => [:mmq_inval, :tlb_tag4_itag]
  port :tlb_tag5_except => [:mmq_inval, :tlb_tag5_except]
  port :tlb_ctl_quiesce_sig => [:mmq_inval, :tlb_ctl_quiesce]
  port :mmq_inval_tlb_req_quiesce => [:mmq_inval, :tlb_req_quiesce]
  port [:mmq_inval, :mm_xu_quiesce] => :mm_xu_quiesce_sig
  port [:mmq_inval, :mm_pc_tlb_req_quiesce] => :mm_pc_tlb_req_quiesce_sig
  port [:mmq_inval, :mm_pc_tlb_ctl_quiesce] => :mm_pc_tlb_ctl_quiesce_sig
  port [:mmq_inval, :mm_pc_htw_quiesce] => :mm_pc_htw_quiesce_sig
  port [:mmq_inval, :mm_pc_inval_quiesce] => :mm_pc_inval_quiesce_sig
  port [:mmq_inval, :mm_xu_ex3_flush_req] => :mm_xu_ex3_flush_req_sig
  port [:mmq_inval, :mm_xu_illeg_instr] => :mm_xu_illeg_instr_sig
  port [:mmq_inval, :mm_xu_local_snoop_reject] => :mm_xu_local_snoop_reject_sig
  port :iu_mm_hold_ack_sig => [:mmq_inval, :iu_mm_hold_ack]
  port [:mmq_inval, :mm_iu_hold_req] => :mm_iu_hold_req_sig
  port [:mmq_inval, :mm_iu_hold_done] => :mm_iu_hold_done_sig
  port [:mmq_inval, :mm_iu_flush_req] => :mm_iu_flush_req_sig
  port :iu_mm_bus_snoop_hold_ack_sig => [:mmq_inval, :iu_mm_bus_snoop_hold_ack]
  port [:mmq_inval, :mm_iu_bus_snoop_hold_req] => :mm_iu_bus_snoop_hold_req_sig
  port [:mmq_inval, :mm_iu_bus_snoop_hold_done] => :mm_iu_bus_snoop_hold_done_sig
  port [:mmq_inval, :mm_iu_tlbi_complete] => :mm_iu_tlbi_complete_sig
  port [:mmq_inval, :mm_xu_ord_n_flush_req] => :mm_xu_ord_n_flush_req_sig
  port [:mmq_inval, :mm_xu_ord_np1_flush_req] => :mm_xu_ord_np1_flush_req_sig
  port [:mmq_inval, :mm_xu_ord_read_done] => :mm_xu_ord_read_done_sig
  port [:mmq_inval, :mm_xu_ord_write_done] => :mm_xu_ord_write_done_sig
  port [:mmq_inval, :mm_xu_itag] => :mm_xu_itag
  port [:mmq_inval, :mm_xu_ord_n_flush_req_ored] => :mm_xu_ord_n_flush_req_ored
  port [:mmq_inval, :mm_xu_ord_np1_flush_req_ored] => :mm_xu_ord_np1_flush_req_ored
  port [:mmq_inval, :mm_xu_ord_read_done_ored] => :mm_xu_ord_read_done_ored
  port [:mmq_inval, :mm_xu_ord_write_done_ored] => :mm_xu_ord_write_done_ored
  port [:mmq_inval, :mm_xu_illeg_instr_ored] => :mm_xu_illeg_instr_ored
  port [:mmq_inval, :mm_pc_local_snoop_reject_ored] => :mm_pc_local_snoop_reject_ored_sig
  port [:mmq_inval, :inval_perf_tlbilx] => :inval_perf_tlbilx
  port [:mmq_inval, :inval_perf_tlbivax] => :inval_perf_tlbivax
  port [:mmq_inval, :inval_perf_tlbivax_snoop] => :inval_perf_tlbivax_snoop
  port [:mmq_inval, :inval_perf_tlb_flush] => :inval_perf_tlb_flush
  port :htw_lsu_req_valid => [:mmq_inval, :htw_lsu_req_valid]
  port :mmq_inval_htw_lsu_thdid => [:mmq_inval, :htw_lsu_thdid]
  port :htw_lsu_ttype => [:mmq_inval, :htw_lsu_ttype]
  port :htw_lsu_wimge => [:mmq_inval, :htw_lsu_wimge]
  port :htw_lsu_u => [:mmq_inval, :htw_lsu_u]
  port :htw_lsu_addr => [:mmq_inval, :htw_lsu_addr]
  port [:mmq_inval, :htw_lsu_req_taken] => :htw_lsu_req_taken
  port :mmq_inval_htw_quiesce => [:mmq_inval, :htw_quiesce]
  port :tlbwe_back_inv_valid_sig => [:mmq_inval, :tlbwe_back_inv_valid]
  port :tlbwe_back_inv_thdid_sig => [:mmq_inval, :tlbwe_back_inv_thdid]
  port :tlbwe_back_inv_addr_sig => [:mmq_inval, :tlbwe_back_inv_addr]
  port :tlbwe_back_inv_attr_sig => [:mmq_inval, :tlbwe_back_inv_attr]
  port :tlb_tag5_write => [:mmq_inval, :tlb_tag5_write]
  port [:mmq_inval, :tlbwe_back_inv_pending] => :tlbwe_back_inv_pending_sig
  port [:mmq_inval, :mm_xu_lsu_req] => :mm_xu_lsu_req_sig
  port [:mmq_inval, :mm_xu_lsu_ttype] => :mm_xu_lsu_ttype_sig
  port [:mmq_inval, :mm_xu_lsu_wimge] => :mm_xu_lsu_wimge_sig
  port [:mmq_inval, :mm_xu_lsu_u] => :mm_xu_lsu_u_sig
  port [:mmq_inval, :mm_xu_lsu_addr] => :mm_xu_lsu_addr_sig
  port [:mmq_inval, :mm_xu_lsu_lpid] => :mm_xu_lsu_lpid_sig
  port [:mmq_inval, :mm_xu_lsu_gs] => :mm_xu_lsu_gs_sig
  port [:mmq_inval, :mm_xu_lsu_ind] => :mm_xu_lsu_ind_sig
  port [:mmq_inval, :mm_xu_lsu_lbit] => :mm_xu_lsu_lbit_sig
  port :xu_mm_lsu_token => [:mmq_inval, :xu_mm_lsu_token]
  port [:mmq_inval, :inval_dbg_seq_q] => :inval_dbg_seq_q
  port [:mmq_inval, :inval_dbg_seq_idle] => :inval_dbg_seq_idle
  port [:mmq_inval, :inval_dbg_seq_snoop_inprogress] => :inval_dbg_seq_snoop_inprogress
  port [:mmq_inval, :inval_dbg_seq_snoop_done] => :inval_dbg_seq_snoop_done
  port [:mmq_inval, :inval_dbg_seq_local_done] => :inval_dbg_seq_local_done
  port [:mmq_inval, :inval_dbg_seq_tlb0fi_done] => :inval_dbg_seq_tlb0fi_done
  port [:mmq_inval, :inval_dbg_seq_tlbwe_snoop_done] => :inval_dbg_seq_tlbwe_snoop_done
  port [:mmq_inval, :inval_dbg_ex6_valid] => :inval_dbg_ex6_valid
  port [:mmq_inval, :inval_dbg_ex6_thdid] => :inval_dbg_ex6_thdid
  port [:mmq_inval, :inval_dbg_ex6_ttype] => :inval_dbg_ex6_ttype
  port [:mmq_inval, :inval_dbg_snoop_forme] => :inval_dbg_snoop_forme
  port [:mmq_inval, :inval_dbg_snoop_local_reject] => :inval_dbg_snoop_local_reject
  port [:mmq_inval, :inval_dbg_an_ac_back_inv_q] => :inval_dbg_an_ac_back_inv_q
  port [:mmq_inval, :inval_dbg_an_ac_back_inv_lpar_id_q] => :inval_dbg_an_ac_back_inv_lpar_id_q
  port [:mmq_inval, :inval_dbg_an_ac_back_inv_addr_q] => :inval_dbg_an_ac_back_inv_addr_q
  port [:mmq_inval, :inval_dbg_snoop_valid_q] => :inval_dbg_snoop_valid_q
  port [:mmq_inval, :inval_dbg_snoop_ack_q] => :inval_dbg_snoop_ack_q
  port [:mmq_inval, :inval_dbg_snoop_attr_q] => :inval_dbg_snoop_attr_q
  port [:mmq_inval, :inval_dbg_snoop_attr_tlb_spec_q] => :inval_dbg_snoop_attr_tlb_spec_q
  port [:mmq_inval, :inval_dbg_snoop_vpn_q] => :inval_dbg_snoop_vpn_q
  port [:mmq_inval, :inval_dbg_lsu_tokens_q] => :inval_dbg_lsu_tokens_q

  instance :mmq_spr, MmqSpr
  port :vdd => [:mmq_spr, :vdd]
  port :gnd => [:mmq_spr, :gnd]
  port :clk => [:mmq_spr, :clk]
  port :rst => [:mmq_spr, :rst]
  port :xu_ex5_flush => [:mmq_spr, :cp_flush]
  port [:mmq_spr, :cp_flush_p1] => :cp_flush_p1
  port :tc_ac_ccflush_dc => [:mmq_spr, :tc_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:mmq_spr, :tc_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:mmq_spr, :tc_scan_diag_dc]
  port :tc_ac_lbist_en_dc => [:mmq_spr, :tc_lbist_en_dc]
  port :lcb_d_mode_dc => [:mmq_spr, :lcb_d_mode_dc]
  port :lcb_clkoff_dc_b => [:mmq_spr, :lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:mmq_spr, :lcb_act_dis_dc]
  port :lcb_mpw1_dc_b => [:mmq_spr, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:mmq_spr, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:mmq_spr, :lcb_delay_lclkr_dc]
  port :mmq_spr_ac_func_scan_in => [:mmq_spr, :ac_func_scan_in]
  port [:mmq_spr, :ac_func_scan_out] => :mmq_spr_ac_func_scan_out
  port :bsiv => [:mmq_spr, :ac_bcfg_scan_in]
  port [:mmq_spr, :ac_bcfg_scan_out] => :mmq_spr_ac_bcfg_scan_out
  port :mmq_spr_pc_sg_2 => [:mmq_spr, :pc_sg_2]
  port :mmq_spr_pc_func_sl_thold_2 => [:mmq_spr, :pc_func_sl_thold_2]
  port :mmq_spr_pc_func_slp_sl_thold_2 => [:mmq_spr, :pc_func_slp_sl_thold_2]
  port :pc_func_slp_nsl_thold_2 => [:mmq_spr, :pc_func_slp_nsl_thold_2]
  port :pc_cfg_sl_thold_2 => [:mmq_spr, :pc_cfg_sl_thold_2]
  port :pc_cfg_slp_sl_thold_2 => [:mmq_spr, :pc_cfg_slp_sl_thold_2]
  port :pc_fce_2 => [:mmq_spr, :pc_fce_2]
  port :mmq_spr_xu_mm_ccr2_notlb_b => [:mmq_spr, :xu_mm_ccr2_notlb_b]
  port :mmq_spr_mmucr2_act_override => [:mmq_spr, :mmucr2_act_override]
  port :mmq_spr_tlb_delayed_act => [:mmq_spr, :tlb_delayed_act]
  port :cp_mm_except_taken_t0_sig => [:mmq_spr, :cp_mm_except_taken_t0]
  port :cp_mm_except_taken_t1_sig => [:mmq_spr, :cp_mm_except_taken_t1]
  port [:mmq_spr, :cp_mm_perf_except_taken_q] => :cp_mm_perf_except_taken_q
  port [:mmq_spr, :mm_iu_ierat_pid0] => :mmq_spr_mm_iu_ierat_pid0
  port [:mmq_spr, :mm_iu_ierat_pid1] => :mmq_spr_mm_iu_ierat_pid1
  port [:mmq_spr, :mm_iu_ierat_mmucr0_0] => :mmq_spr_mm_iu_ierat_mmucr0_0
  port [:mmq_spr, :mm_iu_ierat_mmucr0_1] => :mmq_spr_mm_iu_ierat_mmucr0_1
  port :iu_mm_ierat_mmucr0 => [:mmq_spr, :iu_mm_ierat_mmucr0]
  port :iu_mm_ierat_mmucr0_we_sig => [:mmq_spr, :iu_mm_ierat_mmucr0_we]
  port [:mmq_spr, :mm_iu_ierat_mmucr1] => :mm_iu_ierat_mmucr1
  port :iu_mm_ierat_mmucr1 => [:mmq_spr, :iu_mm_ierat_mmucr1]
  port :iu_mm_ierat_mmucr1_we_sig => [:mmq_spr, :iu_mm_ierat_mmucr1_we]
  port [:mmq_spr, :mm_xu_derat_pid0] => :mmq_spr_mm_xu_derat_pid0
  port [:mmq_spr, :mm_xu_derat_pid1] => :mmq_spr_mm_xu_derat_pid1
  port [:mmq_spr, :mm_xu_derat_mmucr0_0] => :mmq_spr_mm_xu_derat_mmucr0_0
  port [:mmq_spr, :mm_xu_derat_mmucr0_1] => :mmq_spr_mm_xu_derat_mmucr0_1
  port :xu_mm_derat_mmucr0 => [:mmq_spr, :xu_mm_derat_mmucr0]
  port :xu_mm_derat_mmucr0_we_sig => [:mmq_spr, :xu_mm_derat_mmucr0_we]
  port [:mmq_spr, :mm_xu_derat_mmucr1] => :mm_xu_derat_mmucr1
  port :xu_mm_derat_mmucr1 => [:mmq_spr, :xu_mm_derat_mmucr1]
  port :xu_mm_derat_mmucr1_we_sig => [:mmq_spr, :xu_mm_derat_mmucr1_we]
  port [:mmq_spr, :pid0] => :pid0_sig
  port [:mmq_spr, :pid1] => :pid1_sig
  port [:mmq_spr, :mmucr0_0] => :mmucr0_0_sig
  port [:mmq_spr, :mmucr0_1] => :mmucr0_1_sig
  port [:mmq_spr, :mmucr1] => :mmucr1_sig
  port [:mmq_spr, :mmucr2] => :mmucr2_sig
  port [:mmq_spr, :mmucr3_0] => :mmucr3_0_sig
  port [:mmq_spr, :tstmode4k_0] => :tstmode4k_0_sig
  port [:mmq_spr, :mmucr3_1] => :mmucr3_1_sig
  port [:mmq_spr, :tstmode4k_1] => :tstmode4k_1_sig
  port [:mmq_spr, :mmucfg_lrat] => :mmucfg_lrat
  port [:mmq_spr, :mmucfg_twc] => :mmucfg_twc
  port [:mmq_spr, :tlb0cfg_pt] => :tlb0cfg_pt
  port [:mmq_spr, :tlb0cfg_ind] => :tlb0cfg_ind
  port [:mmq_spr, :tlb0cfg_gtwe] => :tlb0cfg_gtwe
  port [:mmq_spr, :mmq_spr_event_mux_ctrls] => :mmq_spr_event_mux_ctrls_sig
  port [:mmq_spr, :mas0_0_atsel] => :mas0_0_atsel
  port [:mmq_spr, :mas0_0_esel] => :mas0_0_esel
  port [:mmq_spr, :mas0_0_hes] => :mas0_0_hes
  port [:mmq_spr, :mas0_0_wq] => :mas0_0_wq
  port [:mmq_spr, :mas1_0_v] => :mas1_0_v
  port [:mmq_spr, :mas1_0_iprot] => :mas1_0_iprot
  port [:mmq_spr, :mas1_0_tid] => :mas1_0_tid
  port [:mmq_spr, :mas1_0_ind] => :mas1_0_ind
  port [:mmq_spr, :mas1_0_ts] => :mas1_0_ts
  port [:mmq_spr, :mas1_0_tsize] => :mas1_0_tsize
  port [:mmq_spr, :mas2_0_epn] => :mas2_0_epn
  port [:mmq_spr, :mas2_0_wimge] => :mas2_0_wimge
  port [:mmq_spr, :mas3_0_rpnl] => :mas3_0_rpnl
  port [:mmq_spr, :mas3_0_ubits] => :mas3_0_ubits
  port [:mmq_spr, :mas3_0_usxwr] => :mas3_0_usxwr
  port [:mmq_spr, :mas5_0_sgs] => :mas5_0_sgs
  port [:mmq_spr, :mas5_0_slpid] => :mas5_0_slpid
  port [:mmq_spr, :mas6_0_spid] => :mas6_0_spid
  port [:mmq_spr, :mas6_0_isize] => :mas6_0_isize
  port [:mmq_spr, :mas6_0_sind] => :mas6_0_sind
  port [:mmq_spr, :mas6_0_sas] => :mas6_0_sas
  port [:mmq_spr, :mas7_0_rpnu] => :mas7_0_rpnu
  port [:mmq_spr, :mas8_0_tgs] => :mas8_0_tgs
  port [:mmq_spr, :mas8_0_vf] => :mas8_0_vf
  port [:mmq_spr, :mas8_0_tlpid] => :mas8_0_tlpid
  port [:mmq_spr, :mas0_1_atsel] => :mas0_1_atsel
  port [:mmq_spr, :mas0_1_esel] => :mas0_1_esel
  port [:mmq_spr, :mas0_1_hes] => :mas0_1_hes
  port [:mmq_spr, :mas0_1_wq] => :mas0_1_wq
  port [:mmq_spr, :mas1_1_v] => :mas1_1_v
  port [:mmq_spr, :mas1_1_iprot] => :mas1_1_iprot
  port [:mmq_spr, :mas1_1_tid] => :mas1_1_tid
  port [:mmq_spr, :mas1_1_ind] => :mas1_1_ind
  port [:mmq_spr, :mas1_1_ts] => :mas1_1_ts
  port [:mmq_spr, :mas1_1_tsize] => :mas1_1_tsize
  port [:mmq_spr, :mas2_1_epn] => :mas2_1_epn
  port [:mmq_spr, :mas2_1_wimge] => :mas2_1_wimge
  port [:mmq_spr, :mas3_1_rpnl] => :mas3_1_rpnl
  port [:mmq_spr, :mas3_1_ubits] => :mas3_1_ubits
  port [:mmq_spr, :mas3_1_usxwr] => :mas3_1_usxwr
  port [:mmq_spr, :mas5_1_sgs] => :mas5_1_sgs
  port [:mmq_spr, :mas5_1_slpid] => :mas5_1_slpid
  port [:mmq_spr, :mas6_1_spid] => :mas6_1_spid
  port [:mmq_spr, :mas6_1_isize] => :mas6_1_isize
  port [:mmq_spr, :mas6_1_sind] => :mas6_1_sind
  port [:mmq_spr, :mas6_1_sas] => :mas6_1_sas
  port [:mmq_spr, :mas7_1_rpnu] => :mas7_1_rpnu
  port [:mmq_spr, :mas8_1_tgs] => :mas8_1_tgs
  port [:mmq_spr, :mas8_1_vf] => :mas8_1_vf
  port [:mmq_spr, :mas8_1_tlpid] => :mas8_1_tlpid
  port :tlb_mas0_esel => [:mmq_spr, :tlb_mas0_esel]
  port :tlb_mas1_v => [:mmq_spr, :tlb_mas1_v]
  port :tlb_mas1_iprot => [:mmq_spr, :tlb_mas1_iprot]
  port :tlb_mas1_tid => [:mmq_spr, :tlb_mas1_tid]
  port :tlb_mas1_tid_error => [:mmq_spr, :tlb_mas1_tid_error]
  port :tlb_mas1_ind => [:mmq_spr, :tlb_mas1_ind]
  port :tlb_mas1_ts => [:mmq_spr, :tlb_mas1_ts]
  port :tlb_mas1_ts_error => [:mmq_spr, :tlb_mas1_ts_error]
  port :tlb_mas1_tsize => [:mmq_spr, :tlb_mas1_tsize]
  port :tlb_mas2_epn => [:mmq_spr, :tlb_mas2_epn]
  port :tlb_mas2_epn_error => [:mmq_spr, :tlb_mas2_epn_error]
  port :tlb_mas2_wimge => [:mmq_spr, :tlb_mas2_wimge]
  port :tlb_mas3_rpnl => [:mmq_spr, :tlb_mas3_rpnl]
  port :tlb_mas3_ubits => [:mmq_spr, :tlb_mas3_ubits]
  port :tlb_mas3_usxwr => [:mmq_spr, :tlb_mas3_usxwr]
  port :tlb_mas7_rpnu => [:mmq_spr, :tlb_mas7_rpnu]
  port :tlb_mas8_tgs => [:mmq_spr, :tlb_mas8_tgs]
  port :tlb_mas8_vf => [:mmq_spr, :tlb_mas8_vf]
  port :tlb_mas8_tlpid => [:mmq_spr, :tlb_mas8_tlpid]
  port :tlb_mmucr1_een => [:mmq_spr, :tlb_mmucr1_een]
  port :tlb_mmucr1_we => [:mmq_spr, :tlb_mmucr1_we]
  port :tlb_mmucr3_thdid => [:mmq_spr, :tlb_mmucr3_thdid]
  port :tlb_mmucr3_resvattr => [:mmq_spr, :tlb_mmucr3_resvattr]
  port :tlb_mmucr3_wlc => [:mmq_spr, :tlb_mmucr3_wlc]
  port :tlb_mmucr3_class => [:mmq_spr, :tlb_mmucr3_class]
  port :tlb_mmucr3_extclass => [:mmq_spr, :tlb_mmucr3_extclass]
  port :tlb_mmucr3_rc => [:mmq_spr, :tlb_mmucr3_rc]
  port :tlb_mmucr3_x => [:mmq_spr, :tlb_mmucr3_x]
  port :tlb_mas_tlbre => [:mmq_spr, :tlb_mas_tlbre]
  port :tlb_mas_tlbsx_hit => [:mmq_spr, :tlb_mas_tlbsx_hit]
  port :tlb_mas_tlbsx_miss => [:mmq_spr, :tlb_mas_tlbsx_miss]
  port :tlb_mas_dtlb_error => [:mmq_spr, :tlb_mas_dtlb_error]
  port :tlb_mas_itlb_error => [:mmq_spr, :tlb_mas_itlb_error]
  port :tlb_mas_thdid => [:mmq_spr, :tlb_mas_thdid]
  port [:mmq_spr, :mmucsr0_tlb0fi] => :mmucsr0_tlb0fi
  port :mmq_inval_tlb0fi_done => [:mmq_spr, :mmq_inval_tlb0fi_done]
  port :lrat_mmucr3_x => [:mmq_spr, :lrat_mmucr3_x]
  port :lrat_mas0_esel => [:mmq_spr, :lrat_mas0_esel]
  port :lrat_mas1_v => [:mmq_spr, :lrat_mas1_v]
  port :lrat_mas1_tsize => [:mmq_spr, :lrat_mas1_tsize]
  port :lrat_mas2_epn => [:mmq_spr, :lrat_mas2_epn]
  port :lrat_mas3_rpnl => [:mmq_spr, :lrat_mas3_rpnl]
  port :lrat_mas7_rpnu => [:mmq_spr, :lrat_mas7_rpnu]
  port :lrat_mas8_tlpid => [:mmq_spr, :lrat_mas8_tlpid]
  port :lrat_mas_tlbre => [:mmq_spr, :lrat_mas_tlbre]
  port :lrat_mas_tlbsx_hit => [:mmq_spr, :lrat_mas_tlbsx_hit]
  port :lrat_mas_tlbsx_miss => [:mmq_spr, :lrat_mas_tlbsx_miss]
  port :lrat_mas_thdid => [:mmq_spr, :lrat_mas_thdid]
  port :lrat_tag4_hit_entry => [:mmq_spr, :lrat_tag4_hit_entry]
  port :tlb_lper_lpn => [:mmq_spr, :tlb_lper_lpn]
  port :tlb_lper_lps => [:mmq_spr, :tlb_lper_lps]
  port :tlb_lper_we => [:mmq_spr, :tlb_lper_we]
  port [:mmq_spr, :lpidr] => :lpidr_sig
  port [:mmq_spr, :ac_an_lpar_id] => :ac_an_lpar_id_sig
  port [:mmq_spr, :spr_dbg_match_64b] => :spr_dbg_match_64b
  port [:mmq_spr, :spr_dbg_match_any_mmu] => :spr_dbg_match_any_mmu
  port [:mmq_spr, :spr_dbg_match_any_mas] => :spr_dbg_match_any_mas
  port [:mmq_spr, :spr_dbg_match_pid] => :spr_dbg_match_pid
  port [:mmq_spr, :spr_dbg_match_lpidr] => :spr_dbg_match_lpidr
  port [:mmq_spr, :spr_dbg_match_mmucr0] => :spr_dbg_match_mmucr0
  port [:mmq_spr, :spr_dbg_match_mmucr1] => :spr_dbg_match_mmucr1
  port [:mmq_spr, :spr_dbg_match_mmucr2] => :spr_dbg_match_mmucr2
  port [:mmq_spr, :spr_dbg_match_mmucr3] => :spr_dbg_match_mmucr3
  port [:mmq_spr, :spr_dbg_match_mmucsr0] => :spr_dbg_match_mmucsr0
  port [:mmq_spr, :spr_dbg_match_mmucfg] => :spr_dbg_match_mmucfg
  port [:mmq_spr, :spr_dbg_match_tlb0cfg] => :spr_dbg_match_tlb0cfg
  port [:mmq_spr, :spr_dbg_match_tlb0ps] => :spr_dbg_match_tlb0ps
  port [:mmq_spr, :spr_dbg_match_lratcfg] => :spr_dbg_match_lratcfg
  port [:mmq_spr, :spr_dbg_match_lratps] => :spr_dbg_match_lratps
  port [:mmq_spr, :spr_dbg_match_eptcfg] => :spr_dbg_match_eptcfg
  port [:mmq_spr, :spr_dbg_match_lper] => :spr_dbg_match_lper
  port [:mmq_spr, :spr_dbg_match_lperu] => :spr_dbg_match_lperu
  port [:mmq_spr, :spr_dbg_match_mas0] => :spr_dbg_match_mas0
  port [:mmq_spr, :spr_dbg_match_mas1] => :spr_dbg_match_mas1
  port [:mmq_spr, :spr_dbg_match_mas2] => :spr_dbg_match_mas2
  port [:mmq_spr, :spr_dbg_match_mas2u] => :spr_dbg_match_mas2u
  port [:mmq_spr, :spr_dbg_match_mas3] => :spr_dbg_match_mas3
  port [:mmq_spr, :spr_dbg_match_mas4] => :spr_dbg_match_mas4
  port [:mmq_spr, :spr_dbg_match_mas5] => :spr_dbg_match_mas5
  port [:mmq_spr, :spr_dbg_match_mas6] => :spr_dbg_match_mas6
  port [:mmq_spr, :spr_dbg_match_mas7] => :spr_dbg_match_mas7
  port [:mmq_spr, :spr_dbg_match_mas8] => :spr_dbg_match_mas8
  port [:mmq_spr, :spr_dbg_match_mas01_64b] => :spr_dbg_match_mas01_64b
  port [:mmq_spr, :spr_dbg_match_mas56_64b] => :spr_dbg_match_mas56_64b
  port [:mmq_spr, :spr_dbg_match_mas73_64b] => :spr_dbg_match_mas73_64b
  port [:mmq_spr, :spr_dbg_match_mas81_64b] => :spr_dbg_match_mas81_64b
  port [:mmq_spr, :spr_dbg_slowspr_val_int] => :spr_dbg_slowspr_val_int
  port [:mmq_spr, :spr_dbg_slowspr_rw_int] => :spr_dbg_slowspr_rw_int
  port [:mmq_spr, :spr_dbg_slowspr_etid_int] => :spr_dbg_slowspr_etid_int
  port [:mmq_spr, :spr_dbg_slowspr_addr_int] => :spr_dbg_slowspr_addr_int
  port [:mmq_spr, :spr_dbg_slowspr_val_out] => :spr_dbg_slowspr_val_out
  port [:mmq_spr, :spr_dbg_slowspr_done_out] => :spr_dbg_slowspr_done_out
  port [:mmq_spr, :spr_dbg_slowspr_data_out] => :spr_dbg_slowspr_data_out
  port :slowspr_val_in => [:mmq_spr, :xu_mm_slowspr_val]
  port :slowspr_rw_in => [:mmq_spr, :xu_mm_slowspr_rw]
  port :slowspr_etid_in => [:mmq_spr, :xu_mm_slowspr_etid]
  port :slowspr_addr_in => [:mmq_spr, :xu_mm_slowspr_addr]
  port :slowspr_data_in => [:mmq_spr, :xu_mm_slowspr_data]
  port :slowspr_done_in => [:mmq_spr, :xu_mm_slowspr_done]
  port [:mmq_spr, :mm_iu_slowspr_val] => :slowspr_val_out
  port [:mmq_spr, :mm_iu_slowspr_rw] => :slowspr_rw_out
  port [:mmq_spr, :mm_iu_slowspr_etid] => :slowspr_etid_out
  port [:mmq_spr, :mm_iu_slowspr_addr] => :slowspr_addr_out
  port [:mmq_spr, :mm_iu_slowspr_data] => :slowspr_data_out
  port [:mmq_spr, :mm_iu_slowspr_done] => :slowspr_done_out

  instance :mmq_dbg, MmqDbg
  port :vdd => [:mmq_dbg, :vdd]
  port :gnd => [:mmq_dbg, :gnd]
  port :clk => [:mmq_dbg, :clk]
  port :rst => [:mmq_dbg, :rst]
  port :mmq_dbg_pc_func_slp_sl_thold_2 => [:mmq_dbg, :pc_func_slp_sl_thold_2]
  port :pc_func_slp_nsl_thold_2 => [:mmq_dbg, :pc_func_slp_nsl_thold_2]
  port :mmq_dbg_pc_sg_2 => [:mmq_dbg, :pc_sg_2]
  port :pc_fce_2 => [:mmq_dbg, :pc_fce_2]
  port :tc_ac_ccflush_dc => [:mmq_dbg, :tc_ac_ccflush_dc]
  port :lcb_clkoff_dc_b => [:mmq_dbg, :lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:mmq_dbg, :lcb_act_dis_dc]
  port :lcb_d_mode_dc => [:mmq_dbg, :lcb_d_mode_dc]
  port :mmq_dbg_lcb_delay_lclkr_dc => [:mmq_dbg, :lcb_delay_lclkr_dc]
  port :mmq_dbg_lcb_mpw1_dc_b => [:mmq_dbg, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:mmq_dbg, :lcb_mpw2_dc_b]
  port :mmq_dbg_scan_in => [:mmq_dbg, :scan_in]
  port [:mmq_dbg, :scan_out] => :mmq_dbg_scan_out
  port :mmq_dbg_mmucr2 => [:mmq_dbg, :mmucr2]
  port :pc_mm_trace_bus_enable => [:mmq_dbg, :pc_mm_trace_bus_enable]
  port :pc_mm_debug_mux1_ctrls => [:mmq_dbg, :pc_mm_debug_mux1_ctrls]
  port :debug_bus_in => [:mmq_dbg, :debug_bus_in]
  port [:mmq_dbg, :debug_bus_out] => :debug_bus_out
  port :coretrace_ctrls_in => [:mmq_dbg, :coretrace_ctrls_in]
  port [:mmq_dbg, :coretrace_ctrls_out] => :coretrace_ctrls_out
  port :spr_dbg_match_64b => [:mmq_dbg, :spr_dbg_match_64b]
  port :spr_dbg_match_any_mmu => [:mmq_dbg, :spr_dbg_match_any_mmu]
  port :spr_dbg_match_any_mas => [:mmq_dbg, :spr_dbg_match_any_mas]
  port :spr_dbg_match_pid => [:mmq_dbg, :spr_dbg_match_pid]
  port :spr_dbg_match_lpidr => [:mmq_dbg, :spr_dbg_match_lpidr]
  port :spr_dbg_match_mmucr0 => [:mmq_dbg, :spr_dbg_match_mmucr0]
  port :spr_dbg_match_mmucr1 => [:mmq_dbg, :spr_dbg_match_mmucr1]
  port :spr_dbg_match_mmucr2 => [:mmq_dbg, :spr_dbg_match_mmucr2]
  port :spr_dbg_match_mmucr3 => [:mmq_dbg, :spr_dbg_match_mmucr3]
  port :spr_dbg_match_mmucsr0 => [:mmq_dbg, :spr_dbg_match_mmucsr0]
  port :spr_dbg_match_mmucfg => [:mmq_dbg, :spr_dbg_match_mmucfg]
  port :spr_dbg_match_tlb0cfg => [:mmq_dbg, :spr_dbg_match_tlb0cfg]
  port :spr_dbg_match_tlb0ps => [:mmq_dbg, :spr_dbg_match_tlb0ps]
  port :spr_dbg_match_lratcfg => [:mmq_dbg, :spr_dbg_match_lratcfg]
  port :spr_dbg_match_lratps => [:mmq_dbg, :spr_dbg_match_lratps]
  port :spr_dbg_match_eptcfg => [:mmq_dbg, :spr_dbg_match_eptcfg]
  port :spr_dbg_match_lper => [:mmq_dbg, :spr_dbg_match_lper]
  port :spr_dbg_match_lperu => [:mmq_dbg, :spr_dbg_match_lperu]
  port :spr_dbg_match_mas0 => [:mmq_dbg, :spr_dbg_match_mas0]
  port :spr_dbg_match_mas1 => [:mmq_dbg, :spr_dbg_match_mas1]
  port :spr_dbg_match_mas2 => [:mmq_dbg, :spr_dbg_match_mas2]
  port :spr_dbg_match_mas2u => [:mmq_dbg, :spr_dbg_match_mas2u]
  port :spr_dbg_match_mas3 => [:mmq_dbg, :spr_dbg_match_mas3]
  port :spr_dbg_match_mas4 => [:mmq_dbg, :spr_dbg_match_mas4]
  port :spr_dbg_match_mas5 => [:mmq_dbg, :spr_dbg_match_mas5]
  port :spr_dbg_match_mas6 => [:mmq_dbg, :spr_dbg_match_mas6]
  port :spr_dbg_match_mas7 => [:mmq_dbg, :spr_dbg_match_mas7]
  port :spr_dbg_match_mas8 => [:mmq_dbg, :spr_dbg_match_mas8]
  port :spr_dbg_match_mas01_64b => [:mmq_dbg, :spr_dbg_match_mas01_64b]
  port :spr_dbg_match_mas56_64b => [:mmq_dbg, :spr_dbg_match_mas56_64b]
  port :spr_dbg_match_mas73_64b => [:mmq_dbg, :spr_dbg_match_mas73_64b]
  port :spr_dbg_match_mas81_64b => [:mmq_dbg, :spr_dbg_match_mas81_64b]
  port :spr_dbg_slowspr_val_int => [:mmq_dbg, :spr_dbg_slowspr_val_int]
  port :spr_dbg_slowspr_rw_int => [:mmq_dbg, :spr_dbg_slowspr_rw_int]
  port :spr_dbg_slowspr_etid_int => [:mmq_dbg, :spr_dbg_slowspr_etid_int]
  port :spr_dbg_slowspr_addr_int => [:mmq_dbg, :spr_dbg_slowspr_addr_int]
  port :spr_dbg_slowspr_val_out => [:mmq_dbg, :spr_dbg_slowspr_val_out]
  port :spr_dbg_slowspr_done_out => [:mmq_dbg, :spr_dbg_slowspr_done_out]
  port :spr_dbg_slowspr_data_out => [:mmq_dbg, :spr_dbg_slowspr_data_out]
  port :inval_dbg_seq_q => [:mmq_dbg, :inval_dbg_seq_q]
  port :inval_dbg_seq_idle => [:mmq_dbg, :inval_dbg_seq_idle]
  port :inval_dbg_seq_snoop_inprogress => [:mmq_dbg, :inval_dbg_seq_snoop_inprogress]
  port :inval_dbg_seq_snoop_done => [:mmq_dbg, :inval_dbg_seq_snoop_done]
  port :inval_dbg_seq_local_done => [:mmq_dbg, :inval_dbg_seq_local_done]
  port :inval_dbg_seq_tlb0fi_done => [:mmq_dbg, :inval_dbg_seq_tlb0fi_done]
  port :inval_dbg_seq_tlbwe_snoop_done => [:mmq_dbg, :inval_dbg_seq_tlbwe_snoop_done]
  port :inval_dbg_ex6_valid => [:mmq_dbg, :inval_dbg_ex6_valid]
  port :inval_dbg_ex6_thdid => [:mmq_dbg, :inval_dbg_ex6_thdid]
  port :inval_dbg_ex6_ttype => [:mmq_dbg, :inval_dbg_ex6_ttype]
  port :inval_dbg_snoop_forme => [:mmq_dbg, :inval_dbg_snoop_forme]
  port :inval_dbg_snoop_local_reject => [:mmq_dbg, :inval_dbg_snoop_local_reject]
  port :inval_dbg_an_ac_back_inv_q => [:mmq_dbg, :inval_dbg_an_ac_back_inv_q]
  port :inval_dbg_an_ac_back_inv_lpar_id_q => [:mmq_dbg, :inval_dbg_an_ac_back_inv_lpar_id_q]
  port :inval_dbg_an_ac_back_inv_addr_q => [:mmq_dbg, :inval_dbg_an_ac_back_inv_addr_q]
  port :inval_dbg_snoop_valid_q => [:mmq_dbg, :inval_dbg_snoop_valid_q]
  port :inval_dbg_snoop_ack_q => [:mmq_dbg, :inval_dbg_snoop_ack_q]
  port :inval_dbg_snoop_attr_q => [:mmq_dbg, :inval_dbg_snoop_attr_q]
  port :inval_dbg_snoop_attr_tlb_spec_q => [:mmq_dbg, :inval_dbg_snoop_attr_tlb_spec_q]
  port :inval_dbg_snoop_vpn_q => [:mmq_dbg, :inval_dbg_snoop_vpn_q]
  port :inval_dbg_lsu_tokens_q => [:mmq_dbg, :inval_dbg_lsu_tokens_q]
  port :tlb_req_dbg_ierat_iu5_valid_q => [:mmq_dbg, :tlb_req_dbg_ierat_iu5_valid_q]
  port :tlb_req_dbg_ierat_iu5_thdid => [:mmq_dbg, :tlb_req_dbg_ierat_iu5_thdid]
  port :tlb_req_dbg_ierat_iu5_state_q => [:mmq_dbg, :tlb_req_dbg_ierat_iu5_state_q]
  port :tlb_req_dbg_ierat_inptr_q => [:mmq_dbg, :tlb_req_dbg_ierat_inptr_q]
  port :tlb_req_dbg_ierat_outptr_q => [:mmq_dbg, :tlb_req_dbg_ierat_outptr_q]
  port :tlb_req_dbg_ierat_req_valid_q => [:mmq_dbg, :tlb_req_dbg_ierat_req_valid_q]
  port :tlb_req_dbg_ierat_req_nonspec_q => [:mmq_dbg, :tlb_req_dbg_ierat_req_nonspec_q]
  port :tlb_req_dbg_ierat_req_thdid => [:mmq_dbg, :tlb_req_dbg_ierat_req_thdid]
  port :tlb_req_dbg_ierat_req_dup_q => [:mmq_dbg, :tlb_req_dbg_ierat_req_dup_q]
  port :tlb_req_dbg_derat_ex6_valid_q => [:mmq_dbg, :tlb_req_dbg_derat_ex6_valid_q]
  port :tlb_req_dbg_derat_ex6_thdid => [:mmq_dbg, :tlb_req_dbg_derat_ex6_thdid]
  port :tlb_req_dbg_derat_ex6_state_q => [:mmq_dbg, :tlb_req_dbg_derat_ex6_state_q]
  port :tlb_req_dbg_derat_inptr_q => [:mmq_dbg, :tlb_req_dbg_derat_inptr_q]
  port :tlb_req_dbg_derat_outptr_q => [:mmq_dbg, :tlb_req_dbg_derat_outptr_q]
  port :tlb_req_dbg_derat_req_valid_q => [:mmq_dbg, :tlb_req_dbg_derat_req_valid_q]
  port :tlb_req_dbg_derat_req_thdid => [:mmq_dbg, :tlb_req_dbg_derat_req_thdid]
  port :tlb_req_dbg_derat_req_ttype_q => [:mmq_dbg, :tlb_req_dbg_derat_req_ttype_q]
  port :tlb_req_dbg_derat_req_dup_q => [:mmq_dbg, :tlb_req_dbg_derat_req_dup_q]
  port :tlb_ctl_dbg_seq_q => [:mmq_dbg, :tlb_ctl_dbg_seq_q]
  port :tlb_ctl_dbg_seq_idle => [:mmq_dbg, :tlb_ctl_dbg_seq_idle]
  port :tlb_ctl_dbg_seq_any_done_sig => [:mmq_dbg, :tlb_ctl_dbg_seq_any_done_sig]
  port :tlb_ctl_dbg_seq_abort => [:mmq_dbg, :tlb_ctl_dbg_seq_abort]
  port :tlb_ctl_dbg_any_tlb_req_sig => [:mmq_dbg, :tlb_ctl_dbg_any_tlb_req_sig]
  port :tlb_ctl_dbg_any_req_taken_sig => [:mmq_dbg, :tlb_ctl_dbg_any_req_taken_sig]
  port :tlb_ctl_dbg_tag0_valid => [:mmq_dbg, :tlb_ctl_dbg_tag0_valid]
  port :tlb_ctl_dbg_tag0_thdid => [:mmq_dbg, :tlb_ctl_dbg_tag0_thdid]
  port :tlb_ctl_dbg_tag0_type => [:mmq_dbg, :tlb_ctl_dbg_tag0_type]
  port :tlb_ctl_dbg_tag0_wq => [:mmq_dbg, :tlb_ctl_dbg_tag0_wq]
  port :tlb_ctl_dbg_tag0_gs => [:mmq_dbg, :tlb_ctl_dbg_tag0_gs]
  port :tlb_ctl_dbg_tag0_pr => [:mmq_dbg, :tlb_ctl_dbg_tag0_pr]
  port :tlb_ctl_dbg_tag0_atsel => [:mmq_dbg, :tlb_ctl_dbg_tag0_atsel]
  port :tlb_ctl_dbg_tag5_tlb_write_q => [:mmq_dbg, :tlb_ctl_dbg_tag5_tlb_write_q]
  port :tlb_ctl_dbg_resv_valid => [:mmq_dbg, :tlb_ctl_dbg_resv_valid]
  port :tlb_ctl_dbg_set_resv => [:mmq_dbg, :tlb_ctl_dbg_set_resv]
  port :tlb_ctl_dbg_resv_match_vec_q => [:mmq_dbg, :tlb_ctl_dbg_resv_match_vec_q]
  port :tlb_ctl_dbg_any_tag_flush_sig => [:mmq_dbg, :tlb_ctl_dbg_any_tag_flush_sig]
  port :tlb_ctl_dbg_resv0_tag0_lpid_match => [:mmq_dbg, :tlb_ctl_dbg_resv0_tag0_lpid_match]
  port :tlb_ctl_dbg_resv0_tag0_pid_match => [:mmq_dbg, :tlb_ctl_dbg_resv0_tag0_pid_match]
  port :tlb_ctl_dbg_resv0_tag0_as_snoop_match => [:mmq_dbg, :tlb_ctl_dbg_resv0_tag0_as_snoop_match]
  port :tlb_ctl_dbg_resv0_tag0_gs_snoop_match => [:mmq_dbg, :tlb_ctl_dbg_resv0_tag0_gs_snoop_match]
  port :tlb_ctl_dbg_resv0_tag0_as_tlbwe_match => [:mmq_dbg, :tlb_ctl_dbg_resv0_tag0_as_tlbwe_match]
  port :tlb_ctl_dbg_resv0_tag0_gs_tlbwe_match => [:mmq_dbg, :tlb_ctl_dbg_resv0_tag0_gs_tlbwe_match]
  port :tlb_ctl_dbg_resv0_tag0_ind_match => [:mmq_dbg, :tlb_ctl_dbg_resv0_tag0_ind_match]
  port :tlb_ctl_dbg_resv0_tag0_epn_loc_match => [:mmq_dbg, :tlb_ctl_dbg_resv0_tag0_epn_loc_match]
  port :tlb_ctl_dbg_resv0_tag0_epn_glob_match => [:mmq_dbg, :tlb_ctl_dbg_resv0_tag0_epn_glob_match]
  port :tlb_ctl_dbg_resv0_tag0_class_match => [:mmq_dbg, :tlb_ctl_dbg_resv0_tag0_class_match]
  port :tlb_ctl_dbg_resv1_tag0_lpid_match => [:mmq_dbg, :tlb_ctl_dbg_resv1_tag0_lpid_match]
  port :tlb_ctl_dbg_resv1_tag0_pid_match => [:mmq_dbg, :tlb_ctl_dbg_resv1_tag0_pid_match]
  port :tlb_ctl_dbg_resv1_tag0_as_snoop_match => [:mmq_dbg, :tlb_ctl_dbg_resv1_tag0_as_snoop_match]
  port :tlb_ctl_dbg_resv1_tag0_gs_snoop_match => [:mmq_dbg, :tlb_ctl_dbg_resv1_tag0_gs_snoop_match]
  port :tlb_ctl_dbg_resv1_tag0_as_tlbwe_match => [:mmq_dbg, :tlb_ctl_dbg_resv1_tag0_as_tlbwe_match]
  port :tlb_ctl_dbg_resv1_tag0_gs_tlbwe_match => [:mmq_dbg, :tlb_ctl_dbg_resv1_tag0_gs_tlbwe_match]
  port :tlb_ctl_dbg_resv1_tag0_ind_match => [:mmq_dbg, :tlb_ctl_dbg_resv1_tag0_ind_match]
  port :tlb_ctl_dbg_resv1_tag0_epn_loc_match => [:mmq_dbg, :tlb_ctl_dbg_resv1_tag0_epn_loc_match]
  port :tlb_ctl_dbg_resv1_tag0_epn_glob_match => [:mmq_dbg, :tlb_ctl_dbg_resv1_tag0_epn_glob_match]
  port :tlb_ctl_dbg_resv1_tag0_class_match => [:mmq_dbg, :tlb_ctl_dbg_resv1_tag0_class_match]
  port :tlb_ctl_dbg_resv2_tag0_lpid_match => [:mmq_dbg, :tlb_ctl_dbg_resv2_tag0_lpid_match]
  port :tlb_ctl_dbg_resv2_tag0_pid_match => [:mmq_dbg, :tlb_ctl_dbg_resv2_tag0_pid_match]
  port :tlb_ctl_dbg_resv2_tag0_as_snoop_match => [:mmq_dbg, :tlb_ctl_dbg_resv2_tag0_as_snoop_match]
  port :tlb_ctl_dbg_resv2_tag0_gs_snoop_match => [:mmq_dbg, :tlb_ctl_dbg_resv2_tag0_gs_snoop_match]
  port :tlb_ctl_dbg_resv2_tag0_as_tlbwe_match => [:mmq_dbg, :tlb_ctl_dbg_resv2_tag0_as_tlbwe_match]
  port :tlb_ctl_dbg_resv2_tag0_gs_tlbwe_match => [:mmq_dbg, :tlb_ctl_dbg_resv2_tag0_gs_tlbwe_match]
  port :tlb_ctl_dbg_resv2_tag0_ind_match => [:mmq_dbg, :tlb_ctl_dbg_resv2_tag0_ind_match]
  port :tlb_ctl_dbg_resv2_tag0_epn_loc_match => [:mmq_dbg, :tlb_ctl_dbg_resv2_tag0_epn_loc_match]
  port :tlb_ctl_dbg_resv2_tag0_epn_glob_match => [:mmq_dbg, :tlb_ctl_dbg_resv2_tag0_epn_glob_match]
  port :tlb_ctl_dbg_resv2_tag0_class_match => [:mmq_dbg, :tlb_ctl_dbg_resv2_tag0_class_match]
  port :tlb_ctl_dbg_resv3_tag0_lpid_match => [:mmq_dbg, :tlb_ctl_dbg_resv3_tag0_lpid_match]
  port :tlb_ctl_dbg_resv3_tag0_pid_match => [:mmq_dbg, :tlb_ctl_dbg_resv3_tag0_pid_match]
  port :tlb_ctl_dbg_resv3_tag0_as_snoop_match => [:mmq_dbg, :tlb_ctl_dbg_resv3_tag0_as_snoop_match]
  port :tlb_ctl_dbg_resv3_tag0_gs_snoop_match => [:mmq_dbg, :tlb_ctl_dbg_resv3_tag0_gs_snoop_match]
  port :tlb_ctl_dbg_resv3_tag0_as_tlbwe_match => [:mmq_dbg, :tlb_ctl_dbg_resv3_tag0_as_tlbwe_match]
  port :tlb_ctl_dbg_resv3_tag0_gs_tlbwe_match => [:mmq_dbg, :tlb_ctl_dbg_resv3_tag0_gs_tlbwe_match]
  port :tlb_ctl_dbg_resv3_tag0_ind_match => [:mmq_dbg, :tlb_ctl_dbg_resv3_tag0_ind_match]
  port :tlb_ctl_dbg_resv3_tag0_epn_loc_match => [:mmq_dbg, :tlb_ctl_dbg_resv3_tag0_epn_loc_match]
  port :tlb_ctl_dbg_resv3_tag0_epn_glob_match => [:mmq_dbg, :tlb_ctl_dbg_resv3_tag0_epn_glob_match]
  port :tlb_ctl_dbg_resv3_tag0_class_match => [:mmq_dbg, :tlb_ctl_dbg_resv3_tag0_class_match]
  port :tlb_ctl_dbg_clr_resv_q => [:mmq_dbg, :tlb_ctl_dbg_clr_resv_q]
  port :tlb_ctl_dbg_clr_resv_terms => [:mmq_dbg, :tlb_ctl_dbg_clr_resv_terms]
  port :tlb_cmp_dbg_tag4 => [:mmq_dbg, :tlb_cmp_dbg_tag4]
  port :tlb_cmp_dbg_tag4_wayhit => [:mmq_dbg, :tlb_cmp_dbg_tag4_wayhit]
  port :tlb_cmp_dbg_addr4 => [:mmq_dbg, :tlb_cmp_dbg_addr4]
  port :tlb_cmp_dbg_tag4_way => [:mmq_dbg, :tlb_cmp_dbg_tag4_way]
  port :tlb_cmp_dbg_tag4_parerr => [:mmq_dbg, :tlb_cmp_dbg_tag4_parerr]
  port :tlb_cmp_dbg_tag4_lru_dataout_q => [:mmq_dbg, :tlb_cmp_dbg_tag4_lru_dataout_q]
  port :tlb_cmp_dbg_tag5_tlb_datain_q => [:mmq_dbg, :tlb_cmp_dbg_tag5_tlb_datain_q]
  port :tlb_cmp_dbg_tag5_lru_datain_q => [:mmq_dbg, :tlb_cmp_dbg_tag5_lru_datain_q]
  port :tlb_cmp_dbg_tag5_lru_write => [:mmq_dbg, :tlb_cmp_dbg_tag5_lru_write]
  port :tlb_cmp_dbg_tag5_any_exception => [:mmq_dbg, :tlb_cmp_dbg_tag5_any_exception]
  port :tlb_cmp_dbg_tag5_except_type_q => [:mmq_dbg, :tlb_cmp_dbg_tag5_except_type_q]
  port :tlb_cmp_dbg_tag5_except_thdid_q => [:mmq_dbg, :tlb_cmp_dbg_tag5_except_thdid_q]
  port :tlb_cmp_dbg_tag5_erat_rel_val => [:mmq_dbg, :tlb_cmp_dbg_tag5_erat_rel_val]
  port :tlb_cmp_dbg_tag5_erat_rel_data => [:mmq_dbg, :tlb_cmp_dbg_tag5_erat_rel_data]
  port :tlb_cmp_dbg_erat_dup_q => [:mmq_dbg, :tlb_cmp_dbg_erat_dup_q]
  port :tlb_cmp_dbg_addr_enable => [:mmq_dbg, :tlb_cmp_dbg_addr_enable]
  port :tlb_cmp_dbg_pgsize_enable => [:mmq_dbg, :tlb_cmp_dbg_pgsize_enable]
  port :tlb_cmp_dbg_class_enable => [:mmq_dbg, :tlb_cmp_dbg_class_enable]
  port :tlb_cmp_dbg_extclass_enable => [:mmq_dbg, :tlb_cmp_dbg_extclass_enable]
  port :tlb_cmp_dbg_state_enable => [:mmq_dbg, :tlb_cmp_dbg_state_enable]
  port :tlb_cmp_dbg_thdid_enable => [:mmq_dbg, :tlb_cmp_dbg_thdid_enable]
  port :tlb_cmp_dbg_pid_enable => [:mmq_dbg, :tlb_cmp_dbg_pid_enable]
  port :tlb_cmp_dbg_lpid_enable => [:mmq_dbg, :tlb_cmp_dbg_lpid_enable]
  port :tlb_cmp_dbg_ind_enable => [:mmq_dbg, :tlb_cmp_dbg_ind_enable]
  port :tlb_cmp_dbg_iprot_enable => [:mmq_dbg, :tlb_cmp_dbg_iprot_enable]
  port :tlb_cmp_dbg_way0_entry_v => [:mmq_dbg, :tlb_cmp_dbg_way0_entry_v]
  port :tlb_cmp_dbg_way0_addr_match => [:mmq_dbg, :tlb_cmp_dbg_way0_addr_match]
  port :tlb_cmp_dbg_way0_pgsize_match => [:mmq_dbg, :tlb_cmp_dbg_way0_pgsize_match]
  port :tlb_cmp_dbg_way0_class_match => [:mmq_dbg, :tlb_cmp_dbg_way0_class_match]
  port :tlb_cmp_dbg_way0_extclass_match => [:mmq_dbg, :tlb_cmp_dbg_way0_extclass_match]
  port :tlb_cmp_dbg_way0_state_match => [:mmq_dbg, :tlb_cmp_dbg_way0_state_match]
  port :tlb_cmp_dbg_way0_thdid_match => [:mmq_dbg, :tlb_cmp_dbg_way0_thdid_match]
  port :tlb_cmp_dbg_way0_pid_match => [:mmq_dbg, :tlb_cmp_dbg_way0_pid_match]
  port :tlb_cmp_dbg_way0_lpid_match => [:mmq_dbg, :tlb_cmp_dbg_way0_lpid_match]
  port :tlb_cmp_dbg_way0_ind_match => [:mmq_dbg, :tlb_cmp_dbg_way0_ind_match]
  port :tlb_cmp_dbg_way0_iprot_match => [:mmq_dbg, :tlb_cmp_dbg_way0_iprot_match]
  port :tlb_cmp_dbg_way1_entry_v => [:mmq_dbg, :tlb_cmp_dbg_way1_entry_v]
  port :tlb_cmp_dbg_way1_addr_match => [:mmq_dbg, :tlb_cmp_dbg_way1_addr_match]
  port :tlb_cmp_dbg_way1_pgsize_match => [:mmq_dbg, :tlb_cmp_dbg_way1_pgsize_match]
  port :tlb_cmp_dbg_way1_class_match => [:mmq_dbg, :tlb_cmp_dbg_way1_class_match]
  port :tlb_cmp_dbg_way1_extclass_match => [:mmq_dbg, :tlb_cmp_dbg_way1_extclass_match]
  port :tlb_cmp_dbg_way1_state_match => [:mmq_dbg, :tlb_cmp_dbg_way1_state_match]
  port :tlb_cmp_dbg_way1_thdid_match => [:mmq_dbg, :tlb_cmp_dbg_way1_thdid_match]
  port :tlb_cmp_dbg_way1_pid_match => [:mmq_dbg, :tlb_cmp_dbg_way1_pid_match]
  port :tlb_cmp_dbg_way1_lpid_match => [:mmq_dbg, :tlb_cmp_dbg_way1_lpid_match]
  port :tlb_cmp_dbg_way1_ind_match => [:mmq_dbg, :tlb_cmp_dbg_way1_ind_match]
  port :tlb_cmp_dbg_way1_iprot_match => [:mmq_dbg, :tlb_cmp_dbg_way1_iprot_match]
  port :tlb_cmp_dbg_way2_entry_v => [:mmq_dbg, :tlb_cmp_dbg_way2_entry_v]
  port :tlb_cmp_dbg_way2_addr_match => [:mmq_dbg, :tlb_cmp_dbg_way2_addr_match]
  port :tlb_cmp_dbg_way2_pgsize_match => [:mmq_dbg, :tlb_cmp_dbg_way2_pgsize_match]
  port :tlb_cmp_dbg_way2_class_match => [:mmq_dbg, :tlb_cmp_dbg_way2_class_match]
  port :tlb_cmp_dbg_way2_extclass_match => [:mmq_dbg, :tlb_cmp_dbg_way2_extclass_match]
  port :tlb_cmp_dbg_way2_state_match => [:mmq_dbg, :tlb_cmp_dbg_way2_state_match]
  port :tlb_cmp_dbg_way2_thdid_match => [:mmq_dbg, :tlb_cmp_dbg_way2_thdid_match]
  port :tlb_cmp_dbg_way2_pid_match => [:mmq_dbg, :tlb_cmp_dbg_way2_pid_match]
  port :tlb_cmp_dbg_way2_lpid_match => [:mmq_dbg, :tlb_cmp_dbg_way2_lpid_match]
  port :tlb_cmp_dbg_way2_ind_match => [:mmq_dbg, :tlb_cmp_dbg_way2_ind_match]
  port :tlb_cmp_dbg_way2_iprot_match => [:mmq_dbg, :tlb_cmp_dbg_way2_iprot_match]
  port :tlb_cmp_dbg_way3_entry_v => [:mmq_dbg, :tlb_cmp_dbg_way3_entry_v]
  port :tlb_cmp_dbg_way3_addr_match => [:mmq_dbg, :tlb_cmp_dbg_way3_addr_match]
  port :tlb_cmp_dbg_way3_pgsize_match => [:mmq_dbg, :tlb_cmp_dbg_way3_pgsize_match]
  port :tlb_cmp_dbg_way3_class_match => [:mmq_dbg, :tlb_cmp_dbg_way3_class_match]
  port :tlb_cmp_dbg_way3_extclass_match => [:mmq_dbg, :tlb_cmp_dbg_way3_extclass_match]
  port :tlb_cmp_dbg_way3_state_match => [:mmq_dbg, :tlb_cmp_dbg_way3_state_match]
  port :tlb_cmp_dbg_way3_thdid_match => [:mmq_dbg, :tlb_cmp_dbg_way3_thdid_match]
  port :tlb_cmp_dbg_way3_pid_match => [:mmq_dbg, :tlb_cmp_dbg_way3_pid_match]
  port :tlb_cmp_dbg_way3_lpid_match => [:mmq_dbg, :tlb_cmp_dbg_way3_lpid_match]
  port :tlb_cmp_dbg_way3_ind_match => [:mmq_dbg, :tlb_cmp_dbg_way3_ind_match]
  port :tlb_cmp_dbg_way3_iprot_match => [:mmq_dbg, :tlb_cmp_dbg_way3_iprot_match]
  port :lrat_dbg_tag1_addr_enable => [:mmq_dbg, :lrat_dbg_tag1_addr_enable]
  port :lrat_dbg_tag2_matchline_q => [:mmq_dbg, :lrat_dbg_tag2_matchline_q]
  port :lrat_dbg_entry0_addr_match => [:mmq_dbg, :lrat_dbg_entry0_addr_match]
  port :lrat_dbg_entry0_lpid_match => [:mmq_dbg, :lrat_dbg_entry0_lpid_match]
  port :lrat_dbg_entry0_entry_v => [:mmq_dbg, :lrat_dbg_entry0_entry_v]
  port :lrat_dbg_entry0_entry_x => [:mmq_dbg, :lrat_dbg_entry0_entry_x]
  port :lrat_dbg_entry0_size => [:mmq_dbg, :lrat_dbg_entry0_size]
  port :lrat_dbg_entry1_addr_match => [:mmq_dbg, :lrat_dbg_entry1_addr_match]
  port :lrat_dbg_entry1_lpid_match => [:mmq_dbg, :lrat_dbg_entry1_lpid_match]
  port :lrat_dbg_entry1_entry_v => [:mmq_dbg, :lrat_dbg_entry1_entry_v]
  port :lrat_dbg_entry1_entry_x => [:mmq_dbg, :lrat_dbg_entry1_entry_x]
  port :lrat_dbg_entry1_size => [:mmq_dbg, :lrat_dbg_entry1_size]
  port :lrat_dbg_entry2_addr_match => [:mmq_dbg, :lrat_dbg_entry2_addr_match]
  port :lrat_dbg_entry2_lpid_match => [:mmq_dbg, :lrat_dbg_entry2_lpid_match]
  port :lrat_dbg_entry2_entry_v => [:mmq_dbg, :lrat_dbg_entry2_entry_v]
  port :lrat_dbg_entry2_entry_x => [:mmq_dbg, :lrat_dbg_entry2_entry_x]
  port :lrat_dbg_entry2_size => [:mmq_dbg, :lrat_dbg_entry2_size]
  port :lrat_dbg_entry3_addr_match => [:mmq_dbg, :lrat_dbg_entry3_addr_match]
  port :lrat_dbg_entry3_lpid_match => [:mmq_dbg, :lrat_dbg_entry3_lpid_match]
  port :lrat_dbg_entry3_entry_v => [:mmq_dbg, :lrat_dbg_entry3_entry_v]
  port :lrat_dbg_entry3_entry_x => [:mmq_dbg, :lrat_dbg_entry3_entry_x]
  port :lrat_dbg_entry3_size => [:mmq_dbg, :lrat_dbg_entry3_size]
  port :lrat_dbg_entry4_addr_match => [:mmq_dbg, :lrat_dbg_entry4_addr_match]
  port :lrat_dbg_entry4_lpid_match => [:mmq_dbg, :lrat_dbg_entry4_lpid_match]
  port :lrat_dbg_entry4_entry_v => [:mmq_dbg, :lrat_dbg_entry4_entry_v]
  port :lrat_dbg_entry4_entry_x => [:mmq_dbg, :lrat_dbg_entry4_entry_x]
  port :lrat_dbg_entry4_size => [:mmq_dbg, :lrat_dbg_entry4_size]
  port :lrat_dbg_entry5_addr_match => [:mmq_dbg, :lrat_dbg_entry5_addr_match]
  port :lrat_dbg_entry5_lpid_match => [:mmq_dbg, :lrat_dbg_entry5_lpid_match]
  port :lrat_dbg_entry5_entry_v => [:mmq_dbg, :lrat_dbg_entry5_entry_v]
  port :lrat_dbg_entry5_entry_x => [:mmq_dbg, :lrat_dbg_entry5_entry_x]
  port :lrat_dbg_entry5_size => [:mmq_dbg, :lrat_dbg_entry5_size]
  port :lrat_dbg_entry6_addr_match => [:mmq_dbg, :lrat_dbg_entry6_addr_match]
  port :lrat_dbg_entry6_lpid_match => [:mmq_dbg, :lrat_dbg_entry6_lpid_match]
  port :lrat_dbg_entry6_entry_v => [:mmq_dbg, :lrat_dbg_entry6_entry_v]
  port :lrat_dbg_entry6_entry_x => [:mmq_dbg, :lrat_dbg_entry6_entry_x]
  port :lrat_dbg_entry6_size => [:mmq_dbg, :lrat_dbg_entry6_size]
  port :lrat_dbg_entry7_addr_match => [:mmq_dbg, :lrat_dbg_entry7_addr_match]
  port :lrat_dbg_entry7_lpid_match => [:mmq_dbg, :lrat_dbg_entry7_lpid_match]
  port :lrat_dbg_entry7_entry_v => [:mmq_dbg, :lrat_dbg_entry7_entry_v]
  port :lrat_dbg_entry7_entry_x => [:mmq_dbg, :lrat_dbg_entry7_entry_x]
  port :lrat_dbg_entry7_size => [:mmq_dbg, :lrat_dbg_entry7_size]
  port :htw_dbg_seq_idle => [:mmq_dbg, :htw_dbg_seq_idle]
  port :htw_dbg_pte0_seq_idle => [:mmq_dbg, :htw_dbg_pte0_seq_idle]
  port :htw_dbg_pte1_seq_idle => [:mmq_dbg, :htw_dbg_pte1_seq_idle]
  port :htw_dbg_seq_q => [:mmq_dbg, :htw_dbg_seq_q]
  port :htw_dbg_inptr_q => [:mmq_dbg, :htw_dbg_inptr_q]
  port :htw_dbg_pte0_seq_q => [:mmq_dbg, :htw_dbg_pte0_seq_q]
  port :htw_dbg_pte1_seq_q => [:mmq_dbg, :htw_dbg_pte1_seq_q]
  port :htw_dbg_ptereload_ptr_q => [:mmq_dbg, :htw_dbg_ptereload_ptr_q]
  port :htw_dbg_lsuptr_q => [:mmq_dbg, :htw_dbg_lsuptr_q]
  port :htw_dbg_req_valid_q => [:mmq_dbg, :htw_dbg_req_valid_q]
  port :htw_dbg_resv_valid_vec => [:mmq_dbg, :htw_dbg_resv_valid_vec]
  port :htw_dbg_tag4_clr_resv_q => [:mmq_dbg, :htw_dbg_tag4_clr_resv_q]
  port :htw_dbg_tag4_clr_resv_terms => [:mmq_dbg, :htw_dbg_tag4_clr_resv_terms]
  port :htw_dbg_pte0_score_ptr_q => [:mmq_dbg, :htw_dbg_pte0_score_ptr_q]
  port :htw_dbg_pte0_score_cl_offset_q => [:mmq_dbg, :htw_dbg_pte0_score_cl_offset_q]
  port :htw_dbg_pte0_score_error_q => [:mmq_dbg, :htw_dbg_pte0_score_error_q]
  port :htw_dbg_pte0_score_qwbeat_q => [:mmq_dbg, :htw_dbg_pte0_score_qwbeat_q]
  port :htw_dbg_pte0_score_pending_q => [:mmq_dbg, :htw_dbg_pte0_score_pending_q]
  port :htw_dbg_pte0_score_ibit_q => [:mmq_dbg, :htw_dbg_pte0_score_ibit_q]
  port :htw_dbg_pte0_score_dataval_q => [:mmq_dbg, :htw_dbg_pte0_score_dataval_q]
  port :htw_dbg_pte0_reld_for_me_tm1 => [:mmq_dbg, :htw_dbg_pte0_reld_for_me_tm1]
  port :htw_dbg_pte1_score_ptr_q => [:mmq_dbg, :htw_dbg_pte1_score_ptr_q]
  port :htw_dbg_pte1_score_cl_offset_q => [:mmq_dbg, :htw_dbg_pte1_score_cl_offset_q]
  port :htw_dbg_pte1_score_error_q => [:mmq_dbg, :htw_dbg_pte1_score_error_q]
  port :htw_dbg_pte1_score_qwbeat_q => [:mmq_dbg, :htw_dbg_pte1_score_qwbeat_q]
  port :htw_dbg_pte1_score_pending_q => [:mmq_dbg, :htw_dbg_pte1_score_pending_q]
  port :htw_dbg_pte1_score_ibit_q => [:mmq_dbg, :htw_dbg_pte1_score_ibit_q]
  port :htw_dbg_pte1_score_dataval_q => [:mmq_dbg, :htw_dbg_pte1_score_dataval_q]
  port :htw_dbg_pte1_reld_for_me_tm1 => [:mmq_dbg, :htw_dbg_pte1_reld_for_me_tm1]
  port :mmq_dbg_mm_xu_lsu_req => [:mmq_dbg, :mm_xu_lsu_req]
  port :mm_xu_lsu_ttype_sig => [:mmq_dbg, :mm_xu_lsu_ttype]
  port :mm_xu_lsu_wimge_sig => [:mmq_dbg, :mm_xu_lsu_wimge]
  port :mm_xu_lsu_u_sig => [:mmq_dbg, :mm_xu_lsu_u]
  port :mm_xu_lsu_addr_sig => [:mmq_dbg, :mm_xu_lsu_addr]
  port :mm_xu_lsu_lpid_sig => [:mmq_dbg, :mm_xu_lsu_lpid]
  port :mm_xu_lsu_gs_sig => [:mmq_dbg, :mm_xu_lsu_gs]
  port :mm_xu_lsu_ind_sig => [:mmq_dbg, :mm_xu_lsu_ind]
  port :mm_xu_lsu_lbit_sig => [:mmq_dbg, :mm_xu_lsu_lbit]
  port :xu_mm_lsu_token => [:mmq_dbg, :xu_mm_lsu_token]
  port :tlb_mas_tlbre => [:mmq_dbg, :tlb_mas_tlbre]
  port :tlb_mas_tlbsx_hit => [:mmq_dbg, :tlb_mas_tlbsx_hit]
  port :tlb_mas_tlbsx_miss => [:mmq_dbg, :tlb_mas_tlbsx_miss]
  port :tlb_mas_dtlb_error => [:mmq_dbg, :tlb_mas_dtlb_error]
  port :tlb_mas_itlb_error => [:mmq_dbg, :tlb_mas_itlb_error]
  port :tlb_mas_thdid_dbg => [:mmq_dbg, :tlb_mas_thdid]
  port :lrat_mas_tlbre => [:mmq_dbg, :lrat_mas_tlbre]
  port :lrat_mas_tlbsx_hit => [:mmq_dbg, :lrat_mas_tlbsx_hit]
  port :lrat_mas_tlbsx_miss => [:mmq_dbg, :lrat_mas_tlbsx_miss]
  port :lrat_mas_thdid_dbg => [:mmq_dbg, :lrat_mas_thdid]
  port :lrat_tag3_hit_status => [:mmq_dbg, :lrat_tag3_hit_status]
  port :lrat_tag3_hit_entry => [:mmq_dbg, :lrat_tag3_hit_entry]
  port :tlb_seq_ierat_req => [:mmq_dbg, :tlb_seq_ierat_req]
  port :tlb_seq_derat_req => [:mmq_dbg, :tlb_seq_derat_req]
  port :mmq_dbg_mm_xu_hold_req => [:mmq_dbg, :mm_xu_hold_req]
  port :mmq_dbg_xu_mm_hold_ack => [:mmq_dbg, :xu_mm_hold_ack]
  port :mmq_dbg_mm_xu_hold_done => [:mmq_dbg, :mm_xu_hold_done]
  port :mmucsr0_tlb0fi => [:mmq_dbg, :mmucsr0_tlb0fi]
  port :tlbwe_back_inv_valid_sig => [:mmq_dbg, :tlbwe_back_inv_valid]
  port :mmq_dbg_tlbwe_back_inv_attr => [:mmq_dbg, :tlbwe_back_inv_attr]
  port :xu_mm_lmq_stq_empty => [:mmq_dbg, :xu_mm_lmq_stq_empty]
  port :iu_mm_lmq_empty => [:mmq_dbg, :iu_mm_lmq_empty]
  port :mmq_dbg_mm_xu_eratmiss_done => [:mmq_dbg, :mm_xu_eratmiss_done]
  port :mmq_dbg_mm_iu_barrier_done => [:mmq_dbg, :mm_iu_barrier_done]
  port :mmq_dbg_mm_xu_ex3_flush_req => [:mmq_dbg, :mm_xu_ex3_flush_req]
  port :mmq_dbg_mm_xu_illeg_instr => [:mmq_dbg, :mm_xu_illeg_instr]
  port :lrat_tag4_hit_status => [:mmq_dbg, :lrat_tag4_hit_status]
  port :lrat_tag4_hit_entry => [:mmq_dbg, :lrat_tag4_hit_entry]
  port :mmq_dbg_mm_xu_cr0_eq => [:mmq_dbg, :mm_xu_cr0_eq]
  port :mmq_dbg_mm_xu_cr0_eq_valid => [:mmq_dbg, :mm_xu_cr0_eq_valid]
  port :tlb_htw_req_valid => [:mmq_dbg, :tlb_htw_req_valid]
  port :htw_lsu_req_valid => [:mmq_dbg, :htw_lsu_req_valid]
  port :htw_dbg_lsu_thdid => [:mmq_dbg, :htw_dbg_lsu_thdid]
  port :htw_lsu_ttype => [:mmq_dbg, :htw_lsu_ttype]
  port :htw_lsu_addr => [:mmq_dbg, :htw_lsu_addr]
  port :ptereload_req_taken => [:mmq_dbg, :ptereload_req_taken]
  port :ptereload_req_pte => [:mmq_dbg, :ptereload_req_pte]

  instance :mmq_perf, MmqPerf
  port :vdd => [:mmq_perf, :vdd]
  port :gnd => [:mmq_perf, :gnd]
  port :clk => [:mmq_perf, :clk]
  port :rst => [:mmq_perf, :rst]
  port :mmq_perf_pc_func_sl_thold_2 => [:mmq_perf, :pc_func_sl_thold_2]
  port :pc_func_slp_nsl_thold_2 => [:mmq_perf, :pc_func_slp_nsl_thold_2]
  port :mmq_perf_pc_sg_2 => [:mmq_perf, :pc_sg_2]
  port :pc_fce_2 => [:mmq_perf, :pc_fce_2]
  port :tc_ac_ccflush_dc => [:mmq_perf, :tc_ac_ccflush_dc]
  port :lcb_clkoff_dc_b => [:mmq_perf, :lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:mmq_perf, :lcb_act_dis_dc]
  port :lcb_d_mode_dc => [:mmq_perf, :lcb_d_mode_dc]
  port :mmq_perf_lcb_delay_lclkr_dc => [:mmq_perf, :lcb_delay_lclkr_dc]
  port :mmq_perf_lcb_mpw1_dc_b => [:mmq_perf, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:mmq_perf, :lcb_mpw2_dc_b]
  port :mmq_perf_scan_in => [:mmq_perf, :scan_in]
  port [:mmq_perf, :scan_out] => :mmq_perf_scan_out
  port :cp_flush_p1 => [:mmq_perf, :cp_flush_p1]
  port :xu_mm_msr_gs_perf => [:mmq_perf, :xu_mm_msr_gs]
  port :xu_mm_msr_pr_perf => [:mmq_perf, :xu_mm_msr_pr]
  port :mmq_perf_xu_mm_ccr2_notlb_b => [:mmq_perf, :xu_mm_ccr2_notlb_b]
  port :lq_mm_perf_dtlb_sig => [:mmq_perf, :lq_mm_perf_dtlb]
  port :iu_mm_perf_itlb_sig => [:mmq_perf, :iu_mm_perf_itlb]
  port :lq_mm_derat_req_nonspec => [:mmq_perf, :lq_mm_derat_req_nonspec]
  port :iu_mm_ierat_req_nonspec => [:mmq_perf, :iu_mm_ierat_req_nonspec]
  port :tlb_cmp_perf_event_t0 => [:mmq_perf, :tlb_cmp_perf_event_t0]
  port :tlb_cmp_perf_event_t1 => [:mmq_perf, :tlb_cmp_perf_event_t1]
  port :tlb_cmp_perf_state => [:mmq_perf, :tlb_cmp_perf_state]
  port :tlb_cmp_perf_miss_direct => [:mmq_perf, :tlb_cmp_perf_miss_direct]
  port :tlb_cmp_perf_hit_direct => [:mmq_perf, :tlb_cmp_perf_hit_direct]
  port :tlb_cmp_perf_hit_indirect => [:mmq_perf, :tlb_cmp_perf_hit_indirect]
  port :tlb_cmp_perf_hit_first_page => [:mmq_perf, :tlb_cmp_perf_hit_first_page]
  port :tlb_cmp_perf_ptereload => [:mmq_perf, :tlb_cmp_perf_ptereload]
  port :tlb_cmp_perf_ptereload_noexcep => [:mmq_perf, :tlb_cmp_perf_ptereload_noexcep]
  port :tlb_cmp_perf_lrat_request => [:mmq_perf, :tlb_cmp_perf_lrat_request]
  port :tlb_cmp_perf_lrat_miss => [:mmq_perf, :tlb_cmp_perf_lrat_miss]
  port :tlb_cmp_perf_pt_fault => [:mmq_perf, :tlb_cmp_perf_pt_fault]
  port :tlb_cmp_perf_pt_inelig => [:mmq_perf, :tlb_cmp_perf_pt_inelig]
  port :tlb_ctl_perf_tlbwec_resv => [:mmq_perf, :tlb_ctl_perf_tlbwec_resv]
  port :tlb_ctl_perf_tlbwec_noresv => [:mmq_perf, :tlb_ctl_perf_tlbwec_noresv]
  port :derat_req0_thdid_sig => [:mmq_perf, :derat_req0_thdid]
  port :derat_req0_valid_sig => [:mmq_perf, :derat_req0_valid]
  port :derat_req0_nonspec_sig => [:mmq_perf, :derat_req0_nonspec]
  port :derat_req1_thdid_sig => [:mmq_perf, :derat_req1_thdid]
  port :derat_req1_valid_sig => [:mmq_perf, :derat_req1_valid]
  port :derat_req1_nonspec_sig => [:mmq_perf, :derat_req1_nonspec]
  port :derat_req2_thdid_sig => [:mmq_perf, :derat_req2_thdid]
  port :derat_req2_valid_sig => [:mmq_perf, :derat_req2_valid]
  port :derat_req2_nonspec_sig => [:mmq_perf, :derat_req2_nonspec]
  port :derat_req3_thdid_sig => [:mmq_perf, :derat_req3_thdid]
  port :derat_req3_valid_sig => [:mmq_perf, :derat_req3_valid]
  port :derat_req3_nonspec_sig => [:mmq_perf, :derat_req3_nonspec]
  port :ierat_req0_thdid_sig => [:mmq_perf, :ierat_req0_thdid]
  port :ierat_req0_valid_sig => [:mmq_perf, :ierat_req0_valid]
  port :ierat_req0_nonspec_sig => [:mmq_perf, :ierat_req0_nonspec]
  port :ierat_req1_thdid_sig => [:mmq_perf, :ierat_req1_thdid]
  port :ierat_req1_valid_sig => [:mmq_perf, :ierat_req1_valid]
  port :ierat_req1_nonspec_sig => [:mmq_perf, :ierat_req1_nonspec]
  port :ierat_req2_thdid_sig => [:mmq_perf, :ierat_req2_thdid]
  port :ierat_req2_valid_sig => [:mmq_perf, :ierat_req2_valid]
  port :ierat_req2_nonspec_sig => [:mmq_perf, :ierat_req2_nonspec]
  port :ierat_req3_thdid_sig => [:mmq_perf, :ierat_req3_thdid]
  port :ierat_req3_valid_sig => [:mmq_perf, :ierat_req3_valid]
  port :ierat_req3_nonspec_sig => [:mmq_perf, :ierat_req3_nonspec]
  port :ierat_req_taken => [:mmq_perf, :ierat_req_taken]
  port :derat_req_taken => [:mmq_perf, :derat_req_taken]
  port :tlb_tag0_thdid => [:mmq_perf, :tlb_tag0_thdid]
  port :mmq_perf_tlb_tag0_type => [:mmq_perf, :tlb_tag0_type]
  port :tlb_tag0_nonspec => [:mmq_perf, :tlb_tag0_nonspec]
  port :tlb_tag4_nonspec => [:mmq_perf, :tlb_tag4_nonspec]
  port :tlb_seq_idle => [:mmq_perf, :tlb_seq_idle]
  port :inval_perf_tlbilx => [:mmq_perf, :inval_perf_tlbilx]
  port :inval_perf_tlbivax => [:mmq_perf, :inval_perf_tlbivax]
  port :inval_perf_tlbivax_snoop => [:mmq_perf, :inval_perf_tlbivax_snoop]
  port :inval_perf_tlb_flush => [:mmq_perf, :inval_perf_tlb_flush]
  port :htw_req0_valid => [:mmq_perf, :htw_req0_valid]
  port :htw_req0_thdid => [:mmq_perf, :htw_req0_thdid]
  port :htw_req0_type => [:mmq_perf, :htw_req0_type]
  port :htw_req1_valid => [:mmq_perf, :htw_req1_valid]
  port :htw_req1_thdid => [:mmq_perf, :htw_req1_thdid]
  port :htw_req1_type => [:mmq_perf, :htw_req1_type]
  port :htw_req2_valid => [:mmq_perf, :htw_req2_valid]
  port :htw_req2_thdid => [:mmq_perf, :htw_req2_thdid]
  port :htw_req2_type => [:mmq_perf, :htw_req2_type]
  port :htw_req3_valid => [:mmq_perf, :htw_req3_valid]
  port :htw_req3_thdid => [:mmq_perf, :htw_req3_thdid]
  port :htw_req3_type => [:mmq_perf, :htw_req3_type]
  port :cp_mm_perf_except_taken_q => [:mmq_perf, :cp_mm_perf_except_taken_q]
  port :mmq_perf_mmq_spr_event_mux_ctrls => [:mmq_perf, :mmq_spr_event_mux_ctrls]
  port :pc_mm_event_count_mode => [:mmq_perf, :pc_mm_event_count_mode]
  port :rp_mm_event_bus_enable_q => [:mmq_perf, :rp_mm_event_bus_enable_q]
  port :mm_event_bus_in => [:mmq_perf, :mm_event_bus_in]
  port [:mmq_perf, :mm_event_bus_out] => :mm_event_bus_out

  instance :mmq_perv, MmqPerv
  port :vdd => [:mmq_perv, :vdd]
  port :gnd => [:mmq_perv, :gnd]
  port :clk => [:mmq_perv, :clk]
  port :rst => [:mmq_perv, :rst]
  port :pc_mm_sg_3 => [:mmq_perv, :pc_mm_sg_3]
  port :pc_mm_func_sl_thold_3 => [:mmq_perv, :pc_mm_func_sl_thold_3]
  port :pc_mm_func_slp_sl_thold_3 => [:mmq_perv, :pc_mm_func_slp_sl_thold_3]
  port :pc_mm_gptr_sl_thold_3 => [:mmq_perv, :pc_mm_gptr_sl_thold_3]
  port :pc_mm_fce_3 => [:mmq_perv, :pc_mm_fce_3]
  port :pc_mm_time_sl_thold_3 => [:mmq_perv, :pc_mm_time_sl_thold_3]
  port :pc_mm_repr_sl_thold_3 => [:mmq_perv, :pc_mm_repr_sl_thold_3]
  port :pc_mm_abst_sl_thold_3 => [:mmq_perv, :pc_mm_abst_sl_thold_3]
  port :pc_mm_abst_slp_sl_thold_3 => [:mmq_perv, :pc_mm_abst_slp_sl_thold_3]
  port :pc_mm_cfg_sl_thold_3 => [:mmq_perv, :pc_mm_cfg_sl_thold_3]
  port :pc_mm_cfg_slp_sl_thold_3 => [:mmq_perv, :pc_mm_cfg_slp_sl_thold_3]
  port :pc_mm_func_nsl_thold_3 => [:mmq_perv, :pc_mm_func_nsl_thold_3]
  port :pc_mm_func_slp_nsl_thold_3 => [:mmq_perv, :pc_mm_func_slp_nsl_thold_3]
  port :pc_mm_ary_nsl_thold_3 => [:mmq_perv, :pc_mm_ary_nsl_thold_3]
  port :pc_mm_ary_slp_nsl_thold_3 => [:mmq_perv, :pc_mm_ary_slp_nsl_thold_3]
  port :tc_ac_ccflush_dc => [:mmq_perv, :tc_ac_ccflush_dc]
  port :tc_ac_scan_diag_dc => [:mmq_perv, :tc_scan_diag_dc]
  port :tc_ac_scan_dis_dc_b => [:mmq_perv, :tc_ac_scan_dis_dc_b]
  port [:mmq_perv, :pc_sg_0] => :pc_sg_0
  port [:mmq_perv, :pc_sg_1] => :pc_sg_1
  port [:mmq_perv, :pc_sg_2] => :pc_sg_2
  port [:mmq_perv, :pc_func_sl_thold_2] => :pc_func_sl_thold_2
  port [:mmq_perv, :pc_func_slp_sl_thold_2] => :pc_func_slp_sl_thold_2
  port [:mmq_perv, :pc_func_slp_nsl_thold_2] => :pc_func_slp_nsl_thold_2
  port [:mmq_perv, :pc_cfg_sl_thold_2] => :pc_cfg_sl_thold_2
  port [:mmq_perv, :pc_cfg_slp_sl_thold_2] => :pc_cfg_slp_sl_thold_2
  port [:mmq_perv, :pc_fce_2] => :pc_fce_2
  port [:mmq_perv, :pc_time_sl_thold_0] => :pc_time_sl_thold_0
  port [:mmq_perv, :pc_repr_sl_thold_0] => :pc_repr_sl_thold_0
  port [:mmq_perv, :pc_abst_sl_thold_0] => :pc_abst_sl_thold_0
  port [:mmq_perv, :pc_abst_slp_sl_thold_0] => :pc_abst_slp_sl_thold_0
  port [:mmq_perv, :pc_ary_nsl_thold_0] => :pc_ary_nsl_thold_0
  port [:mmq_perv, :pc_ary_slp_nsl_thold_0] => :pc_ary_slp_nsl_thold_0
  port [:mmq_perv, :pc_func_sl_thold_0] => :pc_func_sl_thold_0
  port [:mmq_perv, :pc_func_sl_thold_0_b] => :pc_func_sl_thold_0_b
  port [:mmq_perv, :pc_func_slp_sl_thold_0] => :pc_func_slp_sl_thold_0
  port [:mmq_perv, :pc_func_slp_sl_thold_0_b] => :pc_func_slp_sl_thold_0_b
  port [:mmq_perv, :lcb_clkoff_dc_b] => :lcb_clkoff_dc_b
  port [:mmq_perv, :lcb_act_dis_dc] => :lcb_act_dis_dc
  port [:mmq_perv, :lcb_d_mode_dc] => :lcb_d_mode_dc
  port [:mmq_perv, :lcb_delay_lclkr_dc] => :lcb_delay_lclkr_dc
  port [:mmq_perv, :lcb_mpw1_dc_b] => :lcb_mpw1_dc_b
  port [:mmq_perv, :lcb_mpw2_dc_b] => :lcb_mpw2_dc_b
  port [:mmq_perv, :g6t_gptr_lcb_clkoff_dc_b] => :g6t_gptr_lcb_clkoff_dc_b
  port [:mmq_perv, :g6t_gptr_lcb_act_dis_dc] => :g6t_gptr_lcb_act_dis_dc
  port [:mmq_perv, :g6t_gptr_lcb_d_mode_dc] => :g6t_gptr_lcb_d_mode_dc
  port [:mmq_perv, :g6t_gptr_lcb_delay_lclkr_dc] => :g6t_gptr_lcb_delay_lclkr_dc
  port [:mmq_perv, :g6t_gptr_lcb_mpw1_dc_b] => :g6t_gptr_lcb_mpw1_dc_b
  port [:mmq_perv, :g6t_gptr_lcb_mpw2_dc_b] => :g6t_gptr_lcb_mpw2_dc_b
  port [:mmq_perv, :g8t_gptr_lcb_clkoff_dc_b] => :g8t_gptr_lcb_clkoff_dc_b
  port [:mmq_perv, :g8t_gptr_lcb_act_dis_dc] => :g8t_gptr_lcb_act_dis_dc
  port [:mmq_perv, :g8t_gptr_lcb_d_mode_dc] => :g8t_gptr_lcb_d_mode_dc
  port [:mmq_perv, :g8t_gptr_lcb_delay_lclkr_dc] => :g8t_gptr_lcb_delay_lclkr_dc
  port [:mmq_perv, :g8t_gptr_lcb_mpw1_dc_b] => :g8t_gptr_lcb_mpw1_dc_b
  port [:mmq_perv, :g8t_gptr_lcb_mpw2_dc_b] => :g8t_gptr_lcb_mpw2_dc_b
  port :pc_mm_abist_dcomp_g6t_2r => [:mmq_perv, :pc_mm_abist_dcomp_g6t_2r]
  port :pc_mm_abist_di_0 => [:mmq_perv, :pc_mm_abist_di_0]
  port :pc_mm_abist_di_g6t_2r => [:mmq_perv, :pc_mm_abist_di_g6t_2r]
  port :pc_mm_abist_ena_dc => [:mmq_perv, :pc_mm_abist_ena_dc]
  port :pc_mm_abist_g6t_r_wb => [:mmq_perv, :pc_mm_abist_g6t_r_wb]
  port :pc_mm_abist_g8t1p_renb_0 => [:mmq_perv, :pc_mm_abist_g8t1p_renb_0]
  port :pc_mm_abist_g8t_bw_0 => [:mmq_perv, :pc_mm_abist_g8t_bw_0]
  port :pc_mm_abist_g8t_bw_1 => [:mmq_perv, :pc_mm_abist_g8t_bw_1]
  port :pc_mm_abist_g8t_dcomp => [:mmq_perv, :pc_mm_abist_g8t_dcomp]
  port :pc_mm_abist_g8t_wenb => [:mmq_perv, :pc_mm_abist_g8t_wenb]
  port :pc_mm_abist_raddr_0 => [:mmq_perv, :pc_mm_abist_raddr_0]
  port :pc_mm_abist_waddr_0 => [:mmq_perv, :pc_mm_abist_waddr_0]
  port :pc_mm_abist_wl128_comp_ena => [:mmq_perv, :pc_mm_abist_wl128_comp_ena]
  port [:mmq_perv, :pc_mm_abist_g8t_wenb_q] => :pc_mm_abist_g8t_wenb_q
  port [:mmq_perv, :pc_mm_abist_g8t1p_renb_0_q] => :pc_mm_abist_g8t1p_renb_0_q
  port [:mmq_perv, :pc_mm_abist_di_0_q] => :pc_mm_abist_di_0_q
  port [:mmq_perv, :pc_mm_abist_g8t_bw_1_q] => :pc_mm_abist_g8t_bw_1_q
  port [:mmq_perv, :pc_mm_abist_g8t_bw_0_q] => :pc_mm_abist_g8t_bw_0_q
  port [:mmq_perv, :pc_mm_abist_waddr_0_q] => :pc_mm_abist_waddr_0_q
  port [:mmq_perv, :pc_mm_abist_raddr_0_q] => :pc_mm_abist_raddr_0_q
  port [:mmq_perv, :pc_mm_abist_wl128_comp_ena_q] => :pc_mm_abist_wl128_comp_ena_q
  port [:mmq_perv, :pc_mm_abist_g8t_dcomp_q] => :pc_mm_abist_g8t_dcomp_q
  port [:mmq_perv, :pc_mm_abist_dcomp_g6t_2r_q] => :pc_mm_abist_dcomp_g6t_2r_q
  port [:mmq_perv, :pc_mm_abist_di_g6t_2r_q] => :pc_mm_abist_di_g6t_2r_q
  port [:mmq_perv, :pc_mm_abist_g6t_r_wb_q] => :pc_mm_abist_g6t_r_wb_q
  port :pc_mm_bolt_sl_thold_3 => [:mmq_perv, :pc_mm_bolt_sl_thold_3]
  port :pc_mm_bo_enable_3 => [:mmq_perv, :pc_mm_bo_enable_3]
  port [:mmq_perv, :pc_mm_bolt_sl_thold_0] => :pc_mm_bolt_sl_thold_0
  port [:mmq_perv, :pc_mm_bo_enable_2] => :pc_mm_bo_enable_2
  port :gptr_scan_in => [:mmq_perv, :gptr_scan_in]
  port [:mmq_perv, :gptr_scan_out] => :gptr_scan_out
  port :time_scan_in => [:mmq_perv, :time_scan_in]
  port [:mmq_perv, :time_scan_in_int] => :time_scan_in_int
  port :time_scan_out_int => [:mmq_perv, :time_scan_out_int]
  port [:mmq_perv, :time_scan_out] => :time_scan_out
  port :mmq_perv_func_scan_in => [:mmq_perv, :func_scan_in]
  port [:mmq_perv, :func_scan_in_int] => :func_scan_in_int
  port :func_scan_out_int => [:mmq_perv, :func_scan_out_int]
  port [:mmq_perv, :func_scan_out] => :mmq_perv_func_scan_out
  port :repr_scan_in => [:mmq_perv, :repr_scan_in]
  port [:mmq_perv, :repr_scan_in_int] => :repr_scan_in_int
  port :repr_scan_out_int => [:mmq_perv, :repr_scan_out_int]
  port [:mmq_perv, :repr_scan_out] => :repr_scan_out
  port :abst_scan_in => [:mmq_perv, :abst_scan_in]
  port [:mmq_perv, :abst_scan_in_int] => :abst_scan_in_int
  port :abst_scan_out_int => [:mmq_perv, :abst_scan_out_int]
  port [:mmq_perv, :abst_scan_out] => :mmq_perv_abst_scan_out
  port :bcfg_scan_in => [:mmq_perv, :bcfg_scan_in]
  port [:mmq_perv, :bcfg_scan_in_int] => :bcfg_scan_in_int
  port :bcfg_scan_out_int => [:mmq_perv, :bcfg_scan_out_int]
  port [:mmq_perv, :bcfg_scan_out] => :bcfg_scan_out
  port :ccfg_scan_in => [:mmq_perv, :ccfg_scan_in]
  port [:mmq_perv, :ccfg_scan_in_int] => :ccfg_scan_in_int
  port :ccfg_scan_out_int => [:mmq_perv, :ccfg_scan_out_int]
  port [:mmq_perv, :ccfg_scan_out] => :ccfg_scan_out
  port :dcfg_scan_in => [:mmq_perv, :dcfg_scan_in]
  port [:mmq_perv, :dcfg_scan_in_int] => :dcfg_scan_in_int
  port :dcfg_scan_out_int => [:mmq_perv, :dcfg_scan_out_int]
  port [:mmq_perv, :dcfg_scan_out] => :dcfg_scan_out

  instance :tlb_gen_logic_mmq_tlb_req, MmqTlbReq
  port :vdd => [:tlb_gen_logic_mmq_tlb_req, :vdd]
  port :gnd => [:tlb_gen_logic_mmq_tlb_req, :gnd]
  port :clk => [:tlb_gen_logic_mmq_tlb_req, :clk]
  port :rst => [:tlb_gen_logic_mmq_tlb_req, :rst]
  port :tc_ac_ccflush_dc => [:tlb_gen_logic_mmq_tlb_req, :tc_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:tlb_gen_logic_mmq_tlb_req, :tc_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:tlb_gen_logic_mmq_tlb_req, :tc_scan_diag_dc]
  port :tc_ac_lbist_en_dc => [:tlb_gen_logic_mmq_tlb_req, :tc_lbist_en_dc]
  port :lcb_d_mode_dc => [:tlb_gen_logic_mmq_tlb_req, :lcb_d_mode_dc]
  port :lcb_clkoff_dc_b => [:tlb_gen_logic_mmq_tlb_req, :lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:tlb_gen_logic_mmq_tlb_req, :lcb_act_dis_dc]
  port :lcb_mpw1_dc_b => [:tlb_gen_logic_mmq_tlb_req, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:tlb_gen_logic_mmq_tlb_req, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:tlb_gen_logic_mmq_tlb_req, :lcb_delay_lclkr_dc]
  port :tlb_gen_logic_mmq_tlb_req_ac_func_scan_in => [:tlb_gen_logic_mmq_tlb_req, :ac_func_scan_in]
  port [:tlb_gen_logic_mmq_tlb_req, :ac_func_scan_out] => :tlb_gen_logic_mmq_tlb_req_ac_func_scan_out
  port :tlb_gen_logic_mmq_tlb_req_pc_sg_2 => [:tlb_gen_logic_mmq_tlb_req, :pc_sg_2]
  port :tlb_gen_logic_mmq_tlb_req_pc_func_sl_thold_2 => [:tlb_gen_logic_mmq_tlb_req, :pc_func_sl_thold_2]
  port :tlb_gen_logic_mmq_tlb_req_pc_func_slp_sl_thold_2 => [:tlb_gen_logic_mmq_tlb_req, :pc_func_slp_sl_thold_2]
  port :tlb_gen_logic_mmq_tlb_req_xu_mm_ccr2_notlb_b => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_ccr2_notlb_b]
  port :tlb_gen_logic_mmq_tlb_req_mmucr2_act_override => [:tlb_gen_logic_mmq_tlb_req, :mmucr2_act_override]
  port :pid0_sig => [:tlb_gen_logic_mmq_tlb_req, :pid0]
  port :pid1_sig => [:tlb_gen_logic_mmq_tlb_req, :pid1]
  port :lpidr_sig => [:tlb_gen_logic_mmq_tlb_req, :lpidr]
  port :iu_mm_ierat_req => [:tlb_gen_logic_mmq_tlb_req, :iu_mm_ierat_req]
  port :iu_mm_ierat_epn => [:tlb_gen_logic_mmq_tlb_req, :iu_mm_ierat_epn]
  port :iu_mm_ierat_thdid_sig => [:tlb_gen_logic_mmq_tlb_req, :iu_mm_ierat_thdid]
  port :iu_mm_ierat_state => [:tlb_gen_logic_mmq_tlb_req, :iu_mm_ierat_state]
  port :iu_mm_ierat_tid => [:tlb_gen_logic_mmq_tlb_req, :iu_mm_ierat_tid]
  port :iu_mm_ierat_flush_sig => [:tlb_gen_logic_mmq_tlb_req, :iu_mm_ierat_flush]
  port :iu_mm_ierat_req_nonspec => [:tlb_gen_logic_mmq_tlb_req, :iu_mm_ierat_req_nonspec]
  port :xu_mm_derat_req => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_derat_req]
  port :xu_mm_derat_epn => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_derat_epn]
  port :xu_mm_derat_thdid_sig => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_derat_thdid]
  port :xu_mm_derat_ttype => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_derat_ttype]
  port :xu_mm_derat_state => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_derat_state]
  port :xu_mm_derat_tid => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_derat_tid]
  port :xu_mm_derat_lpid => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_derat_lpid]
  port :lq_mm_derat_req_nonspec => [:tlb_gen_logic_mmq_tlb_req, :lq_mm_derat_req_nonspec]
  port :lq_mm_derat_req_itag => [:tlb_gen_logic_mmq_tlb_req, :lq_mm_derat_req_itag]
  port :lq_mm_derat_req_emq => [:tlb_gen_logic_mmq_tlb_req, :lq_mm_derat_req_emq]
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req0_pid] => :ierat_req0_pid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req0_as] => :ierat_req0_as_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req0_gs] => :ierat_req0_gs_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req0_epn] => :ierat_req0_epn_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req0_thdid] => :ierat_req0_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req0_valid] => :ierat_req0_valid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req0_nonspec] => :ierat_req0_nonspec_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req1_pid] => :ierat_req1_pid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req1_as] => :ierat_req1_as_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req1_gs] => :ierat_req1_gs_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req1_epn] => :ierat_req1_epn_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req1_thdid] => :ierat_req1_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req1_valid] => :ierat_req1_valid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req1_nonspec] => :ierat_req1_nonspec_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req2_pid] => :ierat_req2_pid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req2_as] => :ierat_req2_as_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req2_gs] => :ierat_req2_gs_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req2_epn] => :ierat_req2_epn_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req2_thdid] => :ierat_req2_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req2_valid] => :ierat_req2_valid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req2_nonspec] => :ierat_req2_nonspec_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req3_pid] => :ierat_req3_pid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req3_as] => :ierat_req3_as_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req3_gs] => :ierat_req3_gs_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req3_epn] => :ierat_req3_epn_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req3_thdid] => :ierat_req3_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req3_valid] => :ierat_req3_valid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req3_nonspec] => :ierat_req3_nonspec_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_iu4_pid] => :ierat_iu4_pid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_iu4_gs] => :ierat_iu4_gs_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_iu4_as] => :ierat_iu4_as_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_iu4_epn] => :ierat_iu4_epn_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_iu4_thdid] => :ierat_iu4_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_iu4_valid] => :ierat_iu4_valid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req0_lpid] => :derat_req0_lpid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req0_pid] => :derat_req0_pid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req0_as] => :derat_req0_as_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req0_gs] => :derat_req0_gs_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req0_epn] => :derat_req0_epn_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req0_thdid] => :derat_req0_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req0_emq] => :derat_req0_emq_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req0_valid] => :derat_req0_valid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req0_nonspec] => :derat_req0_nonspec_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req1_lpid] => :derat_req1_lpid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req1_pid] => :derat_req1_pid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req1_as] => :derat_req1_as_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req1_gs] => :derat_req1_gs_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req1_epn] => :derat_req1_epn_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req1_thdid] => :derat_req1_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req1_emq] => :derat_req1_emq_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req1_valid] => :derat_req1_valid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req1_nonspec] => :derat_req1_nonspec_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req2_lpid] => :derat_req2_lpid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req2_pid] => :derat_req2_pid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req2_as] => :derat_req2_as_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req2_gs] => :derat_req2_gs_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req2_epn] => :derat_req2_epn_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req2_thdid] => :derat_req2_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req2_emq] => :derat_req2_emq_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req2_valid] => :derat_req2_valid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req2_nonspec] => :derat_req2_nonspec_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req3_lpid] => :derat_req3_lpid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req3_pid] => :derat_req3_pid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req3_as] => :derat_req3_as_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req3_gs] => :derat_req3_gs_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req3_epn] => :derat_req3_epn_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req3_thdid] => :derat_req3_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req3_emq] => :derat_req3_emq_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req3_valid] => :derat_req3_valid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req3_nonspec] => :derat_req3_nonspec_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_ex5_lpid] => :derat_ex5_lpid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_ex5_pid] => :derat_ex5_pid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_ex5_gs] => :derat_ex5_gs_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_ex5_as] => :derat_ex5_as_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_ex5_epn] => :derat_ex5_epn_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_ex5_thdid] => :derat_ex5_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_req, :derat_ex5_valid] => :derat_ex5_valid_sig
  port :xu_ex3_flush_sig => [:tlb_gen_logic_mmq_tlb_req, :xu_ex3_flush]
  port :xu_mm_ex4_flush_sig => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_ex4_flush]
  port :xu_mm_ex5_flush_sig => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_ex5_flush]
  port :xu_mm_ierat_miss_sig => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_ierat_miss]
  port :xu_mm_ierat_flush_sig => [:tlb_gen_logic_mmq_tlb_req, :xu_mm_ierat_flush]
  port :tlb_cmp_ierat_dup_val_sig => [:tlb_gen_logic_mmq_tlb_req, :tlb_cmp_ierat_dup_val]
  port :tlb_cmp_derat_dup_val_sig => [:tlb_gen_logic_mmq_tlb_req, :tlb_cmp_derat_dup_val]
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_seq_ierat_req] => :tlb_seq_ierat_req
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_seq_derat_req] => :tlb_seq_derat_req
  port :tlb_seq_ierat_done => [:tlb_gen_logic_mmq_tlb_req, :tlb_seq_ierat_done]
  port :tlb_seq_derat_done => [:tlb_gen_logic_mmq_tlb_req, :tlb_seq_derat_done]
  port :ierat_req_taken => [:tlb_gen_logic_mmq_tlb_req, :ierat_req_taken]
  port :derat_req_taken => [:tlb_gen_logic_mmq_tlb_req, :derat_req_taken]
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req_epn] => :ierat_req_epn
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req_pid] => :ierat_req_pid
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req_state] => :ierat_req_state
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req_thdid] => :ierat_req_thdid
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req_dup] => :ierat_req_dup
  port [:tlb_gen_logic_mmq_tlb_req, :ierat_req_nonspec] => :ierat_req_nonspec
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req_epn] => :derat_req_epn
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req_pid] => :derat_req_pid
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req_lpid] => :derat_req_lpid
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req_state] => :derat_req_state
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req_ttype] => :derat_req_ttype
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req_thdid] => :derat_req_thdid
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req_dup] => :derat_req_dup
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req_itag] => :derat_req_itag
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req_emq] => :derat_req_emq
  port [:tlb_gen_logic_mmq_tlb_req, :derat_req_nonspec] => :derat_req_nonspec
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_quiesce] => :tlb_req_quiesce_sig
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_ierat_iu5_valid_q] => :tlb_req_dbg_ierat_iu5_valid_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_ierat_iu5_thdid] => :tlb_req_dbg_ierat_iu5_thdid
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_ierat_iu5_state_q] => :tlb_req_dbg_ierat_iu5_state_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_ierat_inptr_q] => :tlb_req_dbg_ierat_inptr_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_ierat_outptr_q] => :tlb_req_dbg_ierat_outptr_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_ierat_req_valid_q] => :tlb_req_dbg_ierat_req_valid_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_ierat_req_nonspec_q] => :tlb_req_dbg_ierat_req_nonspec_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_ierat_req_thdid] => :tlb_req_dbg_ierat_req_thdid
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_ierat_req_dup_q] => :tlb_req_dbg_ierat_req_dup_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_derat_ex6_valid_q] => :tlb_req_dbg_derat_ex6_valid_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_derat_ex6_thdid] => :tlb_req_dbg_derat_ex6_thdid
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_derat_ex6_state_q] => :tlb_req_dbg_derat_ex6_state_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_derat_inptr_q] => :tlb_req_dbg_derat_inptr_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_derat_outptr_q] => :tlb_req_dbg_derat_outptr_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_derat_req_valid_q] => :tlb_req_dbg_derat_req_valid_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_derat_req_thdid] => :tlb_req_dbg_derat_req_thdid
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_derat_req_ttype_q] => :tlb_req_dbg_derat_req_ttype_q
  port [:tlb_gen_logic_mmq_tlb_req, :tlb_req_dbg_derat_req_dup_q] => :tlb_req_dbg_derat_req_dup_q

  instance :tlb_gen_logic_mmq_tlb_ctl, MmqTlbCtl
  port :vdd => [:tlb_gen_logic_mmq_tlb_ctl, :vdd]
  port :gnd => [:tlb_gen_logic_mmq_tlb_ctl, :gnd]
  port :clk => [:tlb_gen_logic_mmq_tlb_ctl, :clk]
  port :rst => [:tlb_gen_logic_mmq_tlb_ctl, :rst]
  port :tc_ac_ccflush_dc => [:tlb_gen_logic_mmq_tlb_ctl, :tc_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:tlb_gen_logic_mmq_tlb_ctl, :tc_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:tlb_gen_logic_mmq_tlb_ctl, :tc_scan_diag_dc]
  port :tc_ac_lbist_en_dc => [:tlb_gen_logic_mmq_tlb_ctl, :tc_lbist_en_dc]
  port :lcb_d_mode_dc => [:tlb_gen_logic_mmq_tlb_ctl, :lcb_d_mode_dc]
  port :lcb_clkoff_dc_b => [:tlb_gen_logic_mmq_tlb_ctl, :lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:tlb_gen_logic_mmq_tlb_ctl, :lcb_act_dis_dc]
  port :lcb_mpw1_dc_b => [:tlb_gen_logic_mmq_tlb_ctl, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:tlb_gen_logic_mmq_tlb_ctl, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:tlb_gen_logic_mmq_tlb_ctl, :lcb_delay_lclkr_dc]
  port :tlb_gen_logic_mmq_tlb_ctl_pc_sg_2 => [:tlb_gen_logic_mmq_tlb_ctl, :pc_sg_2]
  port :tlb_gen_logic_mmq_tlb_ctl_pc_func_sl_thold_2 => [:tlb_gen_logic_mmq_tlb_ctl, :pc_func_sl_thold_2]
  port :tlb_gen_logic_mmq_tlb_ctl_pc_func_slp_sl_thold_2 => [:tlb_gen_logic_mmq_tlb_ctl, :pc_func_slp_sl_thold_2]
  port :pc_func_slp_nsl_thold_2 => [:tlb_gen_logic_mmq_tlb_ctl, :pc_func_slp_nsl_thold_2]
  port :pc_fce_2 => [:tlb_gen_logic_mmq_tlb_ctl, :pc_fce_2]
  port :tlb_gen_logic_mmq_tlb_ctl_ac_func_scan_in => [:tlb_gen_logic_mmq_tlb_ctl, :ac_func_scan_in]
  port [:tlb_gen_logic_mmq_tlb_ctl, :ac_func_scan_out] => :tlb_gen_logic_mmq_tlb_ctl_ac_func_scan_out
  port :xu_mm_rf1_val_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_rf1_val]
  port :xu_mm_rf1_is_tlbre => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_rf1_is_tlbre]
  port :xu_mm_rf1_is_tlbwe => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_rf1_is_tlbwe]
  port :xu_mm_rf1_is_tlbsx => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_rf1_is_tlbsx]
  port :xu_mm_rf1_is_tlbsxr => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_rf1_is_tlbsxr]
  port :xu_mm_rf1_is_tlbsrx => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_rf1_is_tlbsrx]
  port :tlb_gen_logic_mmq_tlb_ctl_xu_mm_ex2_epn => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_ex2_epn]
  port :xu_mm_rf1_itag => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_rf1_itag]
  port :xu_mm_msr_gs_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_msr_gs]
  port :xu_mm_msr_pr_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_msr_pr]
  port :xu_mm_msr_is_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_msr_is]
  port :xu_mm_msr_ds_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_msr_ds]
  port :xu_mm_msr_cm_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_msr_cm]
  port :tlb_gen_logic_mmq_tlb_ctl_xu_mm_ccr2_notlb_b => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_ccr2_notlb_b]
  port :xu_mm_epcr_dgtmi_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_epcr_dgtmi]
  port :xu_mm_xucr4_mmu_mchk => [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_xucr4_mmu_mchk]
  port [:tlb_gen_logic_mmq_tlb_ctl, :xu_mm_xucr4_mmu_mchk_q] => :xu_mm_xucr4_mmu_mchk_q
  port :xu_rf1_flush_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_rf1_flush]
  port :xu_ex1_flush_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_ex1_flush]
  port :xu_ex2_flush_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_ex2_flush]
  port :tlb_gen_logic_mmq_tlb_ctl_xu_ex3_flush => [:tlb_gen_logic_mmq_tlb_ctl, :xu_ex3_flush]
  port :xu_ex4_flush_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_ex4_flush]
  port :xu_ex5_flush_sig => [:tlb_gen_logic_mmq_tlb_ctl, :xu_ex5_flush]
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_ex3_valid] => :tlb_ctl_ex3_valid_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_ex3_ttype] => :tlb_ctl_ex3_ttype_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_ex3_hv_state] => :tlb_ctl_ex3_hv_state_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_tag2_flush] => :tlb_ctl_tag2_flush_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_tag3_flush] => :tlb_ctl_tag3_flush_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_tag4_flush] => :tlb_ctl_tag4_flush_sig
  port :mm_xu_eratmiss_done_sig => [:tlb_gen_logic_mmq_tlb_ctl, :mm_xu_eratmiss_done]
  port :mm_xu_tlb_miss_sig => [:tlb_gen_logic_mmq_tlb_ctl, :mm_xu_tlb_miss]
  port :mm_xu_tlb_inelig_sig => [:tlb_gen_logic_mmq_tlb_ctl, :mm_xu_tlb_inelig]
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_resv_match_vec] => :tlb_resv_match_vec_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_barrier_done] => :tlb_ctl_barrier_done_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_ex2_flush_req] => :tlb_ctl_ex2_flush_req_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_ex2_itag] => :tlb_ctl_ex2_itag_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_ord_type] => :tlb_ctl_ord_type
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_quiesce] => :tlb_ctl_quiesce_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_ex2_illeg_instr] => :tlb_ctl_ex2_illeg_instr_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_ex6_illeg_instr] => :tlb_ctl_ex6_illeg_instr_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :ex6_illeg_instr] => :ex6_illeg_instr
  port :tlbwe_back_inv_pending_sig => [:tlb_gen_logic_mmq_tlb_ctl, :tlbwe_back_inv_pending]
  port :tlb_gen_logic_mmq_tlb_ctl_mmucr1_tlbi_msb => [:tlb_gen_logic_mmq_tlb_ctl, :mmucr1_tlbi_msb]
  port :tlb_gen_logic_mmq_tlb_ctl_mmucr1_tlbwe_binv => [:tlb_gen_logic_mmq_tlb_ctl, :mmucr1_tlbwe_binv]
  port :mmucr2_sig => [:tlb_gen_logic_mmq_tlb_ctl, :mmucr2]
  port :mmucr3_0_sig => [:tlb_gen_logic_mmq_tlb_ctl, :mmucr3_0]
  port :pid0_sig => [:tlb_gen_logic_mmq_tlb_ctl, :pid0]
  port :pid1_sig => [:tlb_gen_logic_mmq_tlb_ctl, :pid1]
  port :mmucr3_1_sig => [:tlb_gen_logic_mmq_tlb_ctl, :mmucr3_1]
  port :lpidr_sig => [:tlb_gen_logic_mmq_tlb_ctl, :lpidr]
  port :mmucfg_lrat => [:tlb_gen_logic_mmq_tlb_ctl, :mmucfg_lrat]
  port :mmucfg_twc => [:tlb_gen_logic_mmq_tlb_ctl, :mmucfg_twc]
  port :tlb0cfg_pt => [:tlb_gen_logic_mmq_tlb_ctl, :tlb0cfg_pt]
  port :tlb0cfg_ind => [:tlb_gen_logic_mmq_tlb_ctl, :tlb0cfg_ind]
  port :tlb0cfg_gtwe => [:tlb_gen_logic_mmq_tlb_ctl, :tlb0cfg_gtwe]
  port :mmucsr0_tlb0fi => [:tlb_gen_logic_mmq_tlb_ctl, :mmucsr0_tlb0fi]
  port :mas0_0_atsel => [:tlb_gen_logic_mmq_tlb_ctl, :mas0_0_atsel]
  port :mas0_0_esel => [:tlb_gen_logic_mmq_tlb_ctl, :mas0_0_esel]
  port :mas0_0_hes => [:tlb_gen_logic_mmq_tlb_ctl, :mas0_0_hes]
  port :mas0_0_wq => [:tlb_gen_logic_mmq_tlb_ctl, :mas0_0_wq]
  port :mas1_0_v => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_0_v]
  port :mas1_0_iprot => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_0_iprot]
  port :mas1_0_tid => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_0_tid]
  port :mas1_0_ind => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_0_ind]
  port :mas1_0_ts => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_0_ts]
  port :mas1_0_tsize => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_0_tsize]
  port :mas2_0_epn => [:tlb_gen_logic_mmq_tlb_ctl, :mas2_0_epn]
  port :mas2_0_wimge => [:tlb_gen_logic_mmq_tlb_ctl, :mas2_0_wimge]
  port :tlb_gen_logic_mmq_tlb_ctl_mas3_0_usxwr => [:tlb_gen_logic_mmq_tlb_ctl, :mas3_0_usxwr]
  port :mas5_0_sgs => [:tlb_gen_logic_mmq_tlb_ctl, :mas5_0_sgs]
  port :mas5_0_slpid => [:tlb_gen_logic_mmq_tlb_ctl, :mas5_0_slpid]
  port :mas6_0_spid => [:tlb_gen_logic_mmq_tlb_ctl, :mas6_0_spid]
  port :mas6_0_sind => [:tlb_gen_logic_mmq_tlb_ctl, :mas6_0_sind]
  port :mas6_0_sas => [:tlb_gen_logic_mmq_tlb_ctl, :mas6_0_sas]
  port :mas8_0_tgs => [:tlb_gen_logic_mmq_tlb_ctl, :mas8_0_tgs]
  port :mas8_0_tlpid => [:tlb_gen_logic_mmq_tlb_ctl, :mas8_0_tlpid]
  port :mas0_1_atsel => [:tlb_gen_logic_mmq_tlb_ctl, :mas0_1_atsel]
  port :mas0_1_esel => [:tlb_gen_logic_mmq_tlb_ctl, :mas0_1_esel]
  port :mas0_1_hes => [:tlb_gen_logic_mmq_tlb_ctl, :mas0_1_hes]
  port :mas0_1_wq => [:tlb_gen_logic_mmq_tlb_ctl, :mas0_1_wq]
  port :mas1_1_v => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_1_v]
  port :mas1_1_iprot => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_1_iprot]
  port :mas1_1_tid => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_1_tid]
  port :mas1_1_ind => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_1_ind]
  port :mas1_1_ts => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_1_ts]
  port :mas1_1_tsize => [:tlb_gen_logic_mmq_tlb_ctl, :mas1_1_tsize]
  port :mas2_1_epn => [:tlb_gen_logic_mmq_tlb_ctl, :mas2_1_epn]
  port :mas2_1_wimge => [:tlb_gen_logic_mmq_tlb_ctl, :mas2_1_wimge]
  port :tlb_gen_logic_mmq_tlb_ctl_mas3_1_usxwr => [:tlb_gen_logic_mmq_tlb_ctl, :mas3_1_usxwr]
  port :mas5_1_sgs => [:tlb_gen_logic_mmq_tlb_ctl, :mas5_1_sgs]
  port :mas5_1_slpid => [:tlb_gen_logic_mmq_tlb_ctl, :mas5_1_slpid]
  port :mas6_1_spid => [:tlb_gen_logic_mmq_tlb_ctl, :mas6_1_spid]
  port :mas6_1_sind => [:tlb_gen_logic_mmq_tlb_ctl, :mas6_1_sind]
  port :mas6_1_sas => [:tlb_gen_logic_mmq_tlb_ctl, :mas6_1_sas]
  port :mas8_1_tgs => [:tlb_gen_logic_mmq_tlb_ctl, :mas8_1_tgs]
  port :mas8_1_tlpid => [:tlb_gen_logic_mmq_tlb_ctl, :mas8_1_tlpid]
  port :tlb_seq_ierat_req => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_seq_ierat_req]
  port :tlb_seq_derat_req => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_seq_derat_req]
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_seq_ierat_done] => :tlb_seq_ierat_done
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_seq_derat_done] => :tlb_seq_derat_done
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_seq_idle] => :tlb_seq_idle
  port [:tlb_gen_logic_mmq_tlb_ctl, :ierat_req_taken] => :ierat_req_taken
  port [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_taken] => :derat_req_taken
  port :ierat_req_epn => [:tlb_gen_logic_mmq_tlb_ctl, :ierat_req_epn]
  port :ierat_req_pid => [:tlb_gen_logic_mmq_tlb_ctl, :ierat_req_pid]
  port :ierat_req_state => [:tlb_gen_logic_mmq_tlb_ctl, :ierat_req_state]
  port :ierat_req_thdid => [:tlb_gen_logic_mmq_tlb_ctl, :ierat_req_thdid]
  port :ierat_req_dup => [:tlb_gen_logic_mmq_tlb_ctl, :ierat_req_dup]
  port :ierat_req_nonspec => [:tlb_gen_logic_mmq_tlb_ctl, :ierat_req_nonspec]
  port :derat_req_epn => [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_epn]
  port :derat_req_pid => [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_pid]
  port :derat_req_lpid => [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_lpid]
  port :derat_req_state => [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_state]
  port :derat_req_ttype => [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_ttype]
  port :derat_req_thdid => [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_thdid]
  port :derat_req_dup => [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_dup]
  port :derat_req_itag => [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_itag]
  port :derat_req_emq => [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_emq]
  port :derat_req_nonspec => [:tlb_gen_logic_mmq_tlb_ctl, :derat_req_nonspec]
  port :ptereload_req_valid => [:tlb_gen_logic_mmq_tlb_ctl, :ptereload_req_valid]
  port :ptereload_req_tag => [:tlb_gen_logic_mmq_tlb_ctl, :ptereload_req_tag]
  port :ptereload_req_pte => [:tlb_gen_logic_mmq_tlb_ctl, :ptereload_req_pte]
  port [:tlb_gen_logic_mmq_tlb_ctl, :ptereload_req_taken] => :ptereload_req_taken
  port :tlb_snoop_coming => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_snoop_coming]
  port :tlb_snoop_val => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_snoop_val]
  port :tlb_snoop_attr => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_snoop_attr]
  port :tlb_snoop_vpn => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_snoop_vpn]
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_snoop_ack] => :tlb_snoop_ack
  port [:tlb_gen_logic_mmq_tlb_ctl, :lru_rd_addr] => :lru_rd_addr
  port :lru_tag4_dataout => [:tlb_gen_logic_mmq_tlb_ctl, :lru_tag4_dataout]
  port :tlb_addr4 => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_addr4]
  port :tlb_tag4_esel => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_esel]
  port :tlb_tag4_wq => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_wq]
  port :tlb_tag4_is => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_is]
  port :tlb_tag4_gs => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_gs]
  port :tlb_tag4_pr => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_pr]
  port :tlb_tag4_hes => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_hes]
  port :tlb_tag4_atsel => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_atsel]
  port :tlb_tag4_pt => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_pt]
  port :tlb_tag4_cmp_hit => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_cmp_hit]
  port :tlb_tag4_way_ind => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_way_ind]
  port :tlb_tag4_ptereload => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_ptereload]
  port :tlb_tag4_endflag => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_endflag]
  port :tlb_tag4_parerr => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_parerr]
  port :tlb_tag4_parerr_write => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag4_parerr_write]
  port :tlb_tag5_parerr_zeroize => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag5_parerr_zeroize]
  port :tlb_tag5_except => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag5_except]
  port :tlb_cmp_erat_dup_wait_sig => [:tlb_gen_logic_mmq_tlb_ctl, :tlb_cmp_erat_dup_wait]
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag0_epn] => :tlb_tag0_epn
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag0_thdid] => :tlb_tag0_thdid
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag0_type] => :tlb_tag0_type
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag0_lpid] => :tlb_tag0_lpid
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag0_atsel] => :tlb_tag0_atsel
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag0_size] => :tlb_tag0_size
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag0_addr_cap] => :tlb_tag0_addr_cap
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag0_nonspec] => :tlb_tag0_nonspec
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag2] => :tlb_tag2_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_addr2] => :tlb_addr2_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_perf_tlbwec_resv] => :tlb_ctl_perf_tlbwec_resv
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_perf_tlbwec_noresv] => :tlb_ctl_perf_tlbwec_noresv
  port :lrat_tag4_hit_status => [:tlb_gen_logic_mmq_tlb_ctl, :lrat_tag4_hit_status]
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_lper_lpn] => :tlb_lper_lpn
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_lper_lps] => :tlb_lper_lps
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_lper_we] => :tlb_lper_we
  port [:tlb_gen_logic_mmq_tlb_ctl, :ptereload_req_pte_lat] => :ptereload_req_pte_lat
  port [:tlb_gen_logic_mmq_tlb_ctl, :pte_tag0_lpn] => :tlb_gen_logic_mmq_tlb_ctl_pte_tag0_lpn
  port [:tlb_gen_logic_mmq_tlb_ctl, :pte_tag0_lpid] => :pte_tag0_lpid
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_write] => :tlb_write
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_addr] => :tlb_addr
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_tag5_write] => :tlb_tag5_write
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_delayed_act] => :tlb_delayed_act
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_seq_q] => :tlb_ctl_dbg_seq_q
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_seq_idle] => :tlb_ctl_dbg_seq_idle
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_seq_any_done_sig] => :tlb_ctl_dbg_seq_any_done_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_seq_abort] => :tlb_ctl_dbg_seq_abort
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_any_tlb_req_sig] => :tlb_ctl_dbg_any_tlb_req_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_any_req_taken_sig] => :tlb_ctl_dbg_any_req_taken_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_tag5_tlb_write_q] => :tlb_ctl_dbg_tag5_tlb_write_q
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_tag0_valid] => :tlb_ctl_dbg_tag0_valid
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_tag0_thdid] => :tlb_ctl_dbg_tag0_thdid
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_tag0_type] => :tlb_ctl_dbg_tag0_type
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_tag0_wq] => :tlb_ctl_dbg_tag0_wq
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_tag0_gs] => :tlb_ctl_dbg_tag0_gs
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_tag0_pr] => :tlb_ctl_dbg_tag0_pr
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_tag0_atsel] => :tlb_ctl_dbg_tag0_atsel
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv_valid] => :tlb_ctl_dbg_resv_valid
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_set_resv] => :tlb_ctl_dbg_set_resv
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv_match_vec_q] => :tlb_ctl_dbg_resv_match_vec_q
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_any_tag_flush_sig] => :tlb_ctl_dbg_any_tag_flush_sig
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv0_tag0_lpid_match] => :tlb_ctl_dbg_resv0_tag0_lpid_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv0_tag0_pid_match] => :tlb_ctl_dbg_resv0_tag0_pid_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv0_tag0_as_snoop_match] => :tlb_ctl_dbg_resv0_tag0_as_snoop_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv0_tag0_gs_snoop_match] => :tlb_ctl_dbg_resv0_tag0_gs_snoop_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv0_tag0_as_tlbwe_match] => :tlb_ctl_dbg_resv0_tag0_as_tlbwe_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv0_tag0_gs_tlbwe_match] => :tlb_ctl_dbg_resv0_tag0_gs_tlbwe_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv0_tag0_ind_match] => :tlb_ctl_dbg_resv0_tag0_ind_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv0_tag0_epn_loc_match] => :tlb_ctl_dbg_resv0_tag0_epn_loc_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv0_tag0_epn_glob_match] => :tlb_ctl_dbg_resv0_tag0_epn_glob_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv0_tag0_class_match] => :tlb_ctl_dbg_resv0_tag0_class_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv1_tag0_lpid_match] => :tlb_ctl_dbg_resv1_tag0_lpid_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv1_tag0_pid_match] => :tlb_ctl_dbg_resv1_tag0_pid_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv1_tag0_as_snoop_match] => :tlb_ctl_dbg_resv1_tag0_as_snoop_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv1_tag0_gs_snoop_match] => :tlb_ctl_dbg_resv1_tag0_gs_snoop_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv1_tag0_as_tlbwe_match] => :tlb_ctl_dbg_resv1_tag0_as_tlbwe_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv1_tag0_gs_tlbwe_match] => :tlb_ctl_dbg_resv1_tag0_gs_tlbwe_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv1_tag0_ind_match] => :tlb_ctl_dbg_resv1_tag0_ind_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv1_tag0_epn_loc_match] => :tlb_ctl_dbg_resv1_tag0_epn_loc_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv1_tag0_epn_glob_match] => :tlb_ctl_dbg_resv1_tag0_epn_glob_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv1_tag0_class_match] => :tlb_ctl_dbg_resv1_tag0_class_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv2_tag0_lpid_match] => :tlb_ctl_dbg_resv2_tag0_lpid_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv2_tag0_pid_match] => :tlb_ctl_dbg_resv2_tag0_pid_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv2_tag0_as_snoop_match] => :tlb_ctl_dbg_resv2_tag0_as_snoop_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv2_tag0_gs_snoop_match] => :tlb_ctl_dbg_resv2_tag0_gs_snoop_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv2_tag0_as_tlbwe_match] => :tlb_ctl_dbg_resv2_tag0_as_tlbwe_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv2_tag0_gs_tlbwe_match] => :tlb_ctl_dbg_resv2_tag0_gs_tlbwe_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv2_tag0_ind_match] => :tlb_ctl_dbg_resv2_tag0_ind_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv2_tag0_epn_loc_match] => :tlb_ctl_dbg_resv2_tag0_epn_loc_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv2_tag0_epn_glob_match] => :tlb_ctl_dbg_resv2_tag0_epn_glob_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv2_tag0_class_match] => :tlb_ctl_dbg_resv2_tag0_class_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv3_tag0_lpid_match] => :tlb_ctl_dbg_resv3_tag0_lpid_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv3_tag0_pid_match] => :tlb_ctl_dbg_resv3_tag0_pid_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv3_tag0_as_snoop_match] => :tlb_ctl_dbg_resv3_tag0_as_snoop_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv3_tag0_gs_snoop_match] => :tlb_ctl_dbg_resv3_tag0_gs_snoop_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv3_tag0_as_tlbwe_match] => :tlb_ctl_dbg_resv3_tag0_as_tlbwe_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv3_tag0_gs_tlbwe_match] => :tlb_ctl_dbg_resv3_tag0_gs_tlbwe_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv3_tag0_ind_match] => :tlb_ctl_dbg_resv3_tag0_ind_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv3_tag0_epn_loc_match] => :tlb_ctl_dbg_resv3_tag0_epn_loc_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv3_tag0_epn_glob_match] => :tlb_ctl_dbg_resv3_tag0_epn_glob_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_resv3_tag0_class_match] => :tlb_ctl_dbg_resv3_tag0_class_match
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_clr_resv_q] => :tlb_ctl_dbg_clr_resv_q
  port [:tlb_gen_logic_mmq_tlb_ctl, :tlb_ctl_dbg_clr_resv_terms] => :tlb_ctl_dbg_clr_resv_terms

  instance :tlb_gen_logic_mmq_tlb_cmp, MmqTlbCmp
  port :vdd => [:tlb_gen_logic_mmq_tlb_cmp, :vdd]
  port :gnd => [:tlb_gen_logic_mmq_tlb_cmp, :gnd]
  port :clk => [:tlb_gen_logic_mmq_tlb_cmp, :clk]
  port :rst => [:tlb_gen_logic_mmq_tlb_cmp, :rst]
  port :tc_ac_ccflush_dc => [:tlb_gen_logic_mmq_tlb_cmp, :tc_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:tlb_gen_logic_mmq_tlb_cmp, :tc_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:tlb_gen_logic_mmq_tlb_cmp, :tc_scan_diag_dc]
  port :tc_ac_lbist_en_dc => [:tlb_gen_logic_mmq_tlb_cmp, :tc_lbist_en_dc]
  port :lcb_d_mode_dc => [:tlb_gen_logic_mmq_tlb_cmp, :lcb_d_mode_dc]
  port :lcb_clkoff_dc_b => [:tlb_gen_logic_mmq_tlb_cmp, :lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:tlb_gen_logic_mmq_tlb_cmp, :lcb_act_dis_dc]
  port :lcb_mpw1_dc_b => [:tlb_gen_logic_mmq_tlb_cmp, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:tlb_gen_logic_mmq_tlb_cmp, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:tlb_gen_logic_mmq_tlb_cmp, :lcb_delay_lclkr_dc]
  port :tlb_gen_logic_mmq_tlb_cmp_pc_sg_2 => [:tlb_gen_logic_mmq_tlb_cmp, :pc_sg_2]
  port :tlb_gen_logic_mmq_tlb_cmp_pc_func_sl_thold_2 => [:tlb_gen_logic_mmq_tlb_cmp, :pc_func_sl_thold_2]
  port :tlb_gen_logic_mmq_tlb_cmp_pc_func_slp_sl_thold_2 => [:tlb_gen_logic_mmq_tlb_cmp, :pc_func_slp_sl_thold_2]
  port :pc_func_slp_nsl_thold_2 => [:tlb_gen_logic_mmq_tlb_cmp, :pc_func_slp_nsl_thold_2]
  port :pc_fce_2 => [:tlb_gen_logic_mmq_tlb_cmp, :pc_fce_2]
  port :tlb_gen_logic_mmq_tlb_cmp_ac_func_scan_in => [:tlb_gen_logic_mmq_tlb_cmp, :ac_func_scan_in]
  port [:tlb_gen_logic_mmq_tlb_cmp, :ac_func_scan_out] => :tlb_gen_logic_mmq_tlb_cmp_ac_func_scan_out
  port :tlb_gen_logic_mmq_tlb_cmp_xu_mm_ccr2_notlb_b => [:tlb_gen_logic_mmq_tlb_cmp, :xu_mm_ccr2_notlb_b]
  port :xu_mm_spr_epcr_dmiuh_sig => [:tlb_gen_logic_mmq_tlb_cmp, :xu_mm_spr_epcr_dmiuh]
  port :xu_mm_epcr_dgtmi_sig => [:tlb_gen_logic_mmq_tlb_cmp, :xu_mm_epcr_dgtmi]
  port :xu_mm_msr_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :xu_mm_msr_gs]
  port :xu_mm_msr_pr_sig => [:tlb_gen_logic_mmq_tlb_cmp, :xu_mm_msr_pr]
  port :xu_mm_xucr4_mmu_mchk_q => [:tlb_gen_logic_mmq_tlb_cmp, :xu_mm_xucr4_mmu_mchk_q]
  port :lpidr_sig => [:tlb_gen_logic_mmq_tlb_cmp, :lpidr]
  port :tlb_gen_logic_mmq_tlb_cmp_mmucr1 => [:tlb_gen_logic_mmq_tlb_cmp, :mmucr1]
  port :mmucr3_0_sig => [:tlb_gen_logic_mmq_tlb_cmp, :mmucr3_0]
  port :tstmode4k_0_sig => [:tlb_gen_logic_mmq_tlb_cmp, :tstmode4k_0]
  port :mmucr3_1_sig => [:tlb_gen_logic_mmq_tlb_cmp, :mmucr3_1]
  port :tstmode4k_1_sig => [:tlb_gen_logic_mmq_tlb_cmp, :tstmode4k_1]
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_iu_ierat_rel_val] => :mm_iu_ierat_rel_val_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_iu_ierat_rel_data] => :mm_iu_ierat_rel_data_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_derat_rel_val] => :mm_xu_derat_rel_val_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_derat_rel_data] => :mm_xu_derat_rel_data_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_ierat_dup_val] => :tlb_cmp_ierat_dup_val_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_derat_dup_val] => :tlb_cmp_derat_dup_val_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_erat_dup_wait] => :tlb_cmp_erat_dup_wait_sig
  port :ierat_req0_pid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req0_pid]
  port :ierat_req0_as_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req0_as]
  port :ierat_req0_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req0_gs]
  port :ierat_req0_epn_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req0_epn]
  port :ierat_req0_thdid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req0_thdid]
  port :ierat_req0_valid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req0_valid]
  port :ierat_req0_nonspec_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req0_nonspec]
  port :ierat_req1_pid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req1_pid]
  port :ierat_req1_as_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req1_as]
  port :ierat_req1_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req1_gs]
  port :ierat_req1_epn_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req1_epn]
  port :ierat_req1_thdid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req1_thdid]
  port :ierat_req1_valid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req1_valid]
  port :ierat_req1_nonspec_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req1_nonspec]
  port :ierat_req2_pid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req2_pid]
  port :ierat_req2_as_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req2_as]
  port :ierat_req2_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req2_gs]
  port :ierat_req2_epn_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req2_epn]
  port :ierat_req2_thdid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req2_thdid]
  port :ierat_req2_valid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req2_valid]
  port :ierat_req2_nonspec_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req2_nonspec]
  port :ierat_req3_pid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req3_pid]
  port :ierat_req3_as_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req3_as]
  port :ierat_req3_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req3_gs]
  port :ierat_req3_epn_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req3_epn]
  port :ierat_req3_thdid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req3_thdid]
  port :ierat_req3_valid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req3_valid]
  port :ierat_req3_nonspec_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req3_nonspec]
  port :ierat_iu4_pid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_iu4_pid]
  port :ierat_iu4_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_iu4_gs]
  port :ierat_iu4_as_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_iu4_as]
  port :ierat_iu4_epn_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_iu4_epn]
  port :ierat_iu4_thdid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_iu4_thdid]
  port :ierat_iu4_valid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_iu4_valid]
  port :derat_req0_lpid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req0_lpid]
  port :derat_req0_pid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req0_pid]
  port :derat_req0_as_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req0_as]
  port :derat_req0_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req0_gs]
  port :derat_req0_epn_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req0_epn]
  port :derat_req0_thdid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req0_thdid]
  port :derat_req0_emq_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req0_emq]
  port :derat_req0_valid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req0_valid]
  port :derat_req1_lpid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req1_lpid]
  port :derat_req1_pid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req1_pid]
  port :derat_req1_as_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req1_as]
  port :derat_req1_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req1_gs]
  port :derat_req1_epn_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req1_epn]
  port :derat_req1_thdid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req1_thdid]
  port :derat_req1_emq_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req1_emq]
  port :derat_req1_valid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req1_valid]
  port :derat_req2_lpid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req2_lpid]
  port :derat_req2_pid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req2_pid]
  port :derat_req2_as_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req2_as]
  port :derat_req2_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req2_gs]
  port :derat_req2_epn_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req2_epn]
  port :derat_req2_thdid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req2_thdid]
  port :derat_req2_emq_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req2_emq]
  port :derat_req2_valid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req2_valid]
  port :derat_req3_lpid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req3_lpid]
  port :derat_req3_pid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req3_pid]
  port :derat_req3_as_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req3_as]
  port :derat_req3_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req3_gs]
  port :derat_req3_epn_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req3_epn]
  port :derat_req3_thdid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req3_thdid]
  port :derat_req3_emq_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req3_emq]
  port :derat_req3_valid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req3_valid]
  port :derat_ex5_lpid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_ex5_lpid]
  port :derat_ex5_pid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_ex5_pid]
  port :derat_ex5_gs_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_ex5_gs]
  port :derat_ex5_as_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_ex5_as]
  port :derat_ex5_epn_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_ex5_epn]
  port :derat_ex5_thdid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_ex5_thdid]
  port :derat_ex5_valid_sig => [:tlb_gen_logic_mmq_tlb_cmp, :derat_ex5_valid]
  port :tlb_tag2_sig => [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag2]
  port :tlb_addr2_sig => [:tlb_gen_logic_mmq_tlb_cmp, :tlb_addr2]
  port :ex6_illeg_instr => [:tlb_gen_logic_mmq_tlb_cmp, :ex6_illeg_instr]
  port :ierat_req_taken => [:tlb_gen_logic_mmq_tlb_cmp, :ierat_req_taken]
  port :derat_req_taken => [:tlb_gen_logic_mmq_tlb_cmp, :derat_req_taken]
  port :ptereload_req_taken => [:tlb_gen_logic_mmq_tlb_cmp, :ptereload_req_taken]
  port :tlb_gen_logic_mmq_tlb_cmp_tlb_tag0_type => [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag0_type]
  port :lrat_tag3_lpn => [:tlb_gen_logic_mmq_tlb_cmp, :lrat_tag3_lpn]
  port :lrat_tag3_rpn => [:tlb_gen_logic_mmq_tlb_cmp, :lrat_tag3_rpn]
  port :lrat_tag3_hit_status => [:tlb_gen_logic_mmq_tlb_cmp, :lrat_tag3_hit_status]
  port :lrat_tag3_hit_entry => [:tlb_gen_logic_mmq_tlb_cmp, :lrat_tag3_hit_entry]
  port :lrat_tag4_lpn => [:tlb_gen_logic_mmq_tlb_cmp, :lrat_tag4_lpn]
  port :lrat_tag4_rpn => [:tlb_gen_logic_mmq_tlb_cmp, :lrat_tag4_rpn]
  port :lrat_tag4_hit_status => [:tlb_gen_logic_mmq_tlb_cmp, :lrat_tag4_hit_status]
  port :lrat_tag4_hit_entry => [:tlb_gen_logic_mmq_tlb_cmp, :lrat_tag4_hit_entry]
  port :lru_dataout => [:tlb_gen_logic_mmq_tlb_cmp, :lru_dataout]
  port :tlb_dataout => [:tlb_gen_logic_mmq_tlb_cmp, :tlb_dataout]
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_dataina] => :tlb_dataina
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_datainb] => :tlb_datainb
  port [:tlb_gen_logic_mmq_tlb_cmp, :lru_wr_addr] => :lru_wr_addr
  port [:tlb_gen_logic_mmq_tlb_cmp, :lru_write] => :tlb_gen_logic_mmq_tlb_cmp_lru_write
  port [:tlb_gen_logic_mmq_tlb_cmp, :lru_datain] => :tlb_gen_logic_mmq_tlb_cmp_lru_datain
  port [:tlb_gen_logic_mmq_tlb_cmp, :lru_tag4_dataout] => :lru_tag4_dataout
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_esel] => :tlb_tag4_esel
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_wq] => :tlb_tag4_wq
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_is] => :tlb_tag4_is
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_gs] => :tlb_tag4_gs
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_pr] => :tlb_tag4_pr
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_hes] => :tlb_tag4_hes
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_atsel] => :tlb_tag4_atsel
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_pt] => :tlb_tag4_pt
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_cmp_hit] => :tlb_tag4_cmp_hit
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_way_ind] => :tlb_tag4_way_ind
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_ptereload] => :tlb_tag4_ptereload
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_endflag] => :tlb_tag4_endflag
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_parerr] => :tlb_tag4_parerr
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_nonspec] => :tlb_tag4_nonspec
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_addr4] => :tlb_addr4
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_parerr_write] => :tlb_tag4_parerr_write
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag5_parerr_zeroize] => :tlb_tag5_parerr_zeroize
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag5_except] => :tlb_tag5_except
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag4_itag] => :tlb_tag4_itag_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag5_itag] => :tlb_tag5_itag_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_tag5_emq] => :tlb_tag5_emq_sig
  port :mmucfg_twc => [:tlb_gen_logic_mmq_tlb_cmp, :mmucfg_twc]
  port :mmucfg_lrat => [:tlb_gen_logic_mmq_tlb_cmp, :mmucfg_lrat]
  port :tlb0cfg_pt => [:tlb_gen_logic_mmq_tlb_cmp, :tlb0cfg_pt]
  port :tlb0cfg_gtwe => [:tlb_gen_logic_mmq_tlb_cmp, :tlb0cfg_gtwe]
  port :tlb0cfg_ind => [:tlb_gen_logic_mmq_tlb_cmp, :tlb0cfg_ind]
  port :mas2_0_wimge => [:tlb_gen_logic_mmq_tlb_cmp, :mas2_0_wimge]
  port :mas3_0_rpnl => [:tlb_gen_logic_mmq_tlb_cmp, :mas3_0_rpnl]
  port :mas3_0_ubits => [:tlb_gen_logic_mmq_tlb_cmp, :mas3_0_ubits]
  port :mas3_0_usxwr => [:tlb_gen_logic_mmq_tlb_cmp, :mas3_0_usxwr]
  port :mas7_0_rpnu => [:tlb_gen_logic_mmq_tlb_cmp, :mas7_0_rpnu]
  port :mas8_0_vf => [:tlb_gen_logic_mmq_tlb_cmp, :mas8_0_vf]
  port :mas2_1_wimge => [:tlb_gen_logic_mmq_tlb_cmp, :mas2_1_wimge]
  port :mas3_1_rpnl => [:tlb_gen_logic_mmq_tlb_cmp, :mas3_1_rpnl]
  port :mas3_1_ubits => [:tlb_gen_logic_mmq_tlb_cmp, :mas3_1_ubits]
  port :mas3_1_usxwr => [:tlb_gen_logic_mmq_tlb_cmp, :mas3_1_usxwr]
  port :mas7_1_rpnu => [:tlb_gen_logic_mmq_tlb_cmp, :mas7_1_rpnu]
  port :mas8_1_vf => [:tlb_gen_logic_mmq_tlb_cmp, :mas8_1_vf]
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas0_esel] => :tlb_mas0_esel
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas1_v] => :tlb_mas1_v
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas1_iprot] => :tlb_mas1_iprot
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas1_tid] => :tlb_mas1_tid
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas1_tid_error] => :tlb_mas1_tid_error
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas1_ind] => :tlb_mas1_ind
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas1_ts] => :tlb_mas1_ts
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas1_ts_error] => :tlb_mas1_ts_error
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas1_tsize] => :tlb_mas1_tsize
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas2_epn] => :tlb_mas2_epn
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas2_epn_error] => :tlb_mas2_epn_error
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas2_wimge] => :tlb_mas2_wimge
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas3_rpnl] => :tlb_mas3_rpnl
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas3_ubits] => :tlb_mas3_ubits
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas3_usxwr] => :tlb_mas3_usxwr
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas7_rpnu] => :tlb_mas7_rpnu
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas8_tgs] => :tlb_mas8_tgs
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas8_vf] => :tlb_mas8_vf
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas8_tlpid] => :tlb_mas8_tlpid
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mmucr1_een] => :tlb_mmucr1_een
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mmucr1_we] => :tlb_mmucr1_we
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mmucr3_thdid] => :tlb_mmucr3_thdid
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mmucr3_resvattr] => :tlb_mmucr3_resvattr
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mmucr3_wlc] => :tlb_mmucr3_wlc
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mmucr3_class] => :tlb_mmucr3_class
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mmucr3_extclass] => :tlb_mmucr3_extclass
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mmucr3_rc] => :tlb_mmucr3_rc
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mmucr3_x] => :tlb_mmucr3_x
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas_tlbre] => :tlb_mas_tlbre
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas_tlbsx_hit] => :tlb_mas_tlbsx_hit
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas_tlbsx_miss] => :tlb_mas_tlbsx_miss
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas_dtlb_error] => :tlb_mas_dtlb_error
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas_itlb_error] => :tlb_mas_itlb_error
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_mas_thdid] => :tlb_mas_thdid
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_htw_req_valid] => :tlb_htw_req_valid
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_htw_req_tag] => :tlb_htw_req_tag
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_htw_req_way] => :tlb_htw_req_way
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlbwe_back_inv_valid] => :tlbwe_back_inv_valid_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlbwe_back_inv_thdid] => :tlbwe_back_inv_thdid_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlbwe_back_inv_addr] => :tlbwe_back_inv_addr_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlbwe_back_inv_attr] => :tlbwe_back_inv_attr_sig
  port :ptereload_req_pte_lat => [:tlb_gen_logic_mmq_tlb_cmp, :ptereload_req_pte_lat]
  port :tlb_ctl_tag2_flush_sig => [:tlb_gen_logic_mmq_tlb_cmp, :tlb_ctl_tag2_flush]
  port :tlb_ctl_tag3_flush_sig => [:tlb_gen_logic_mmq_tlb_cmp, :tlb_ctl_tag3_flush]
  port :tlb_ctl_tag4_flush_sig => [:tlb_gen_logic_mmq_tlb_cmp, :tlb_ctl_tag4_flush]
  port :tlb_resv_match_vec_sig => [:tlb_gen_logic_mmq_tlb_cmp, :tlb_resv_match_vec]
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_eratmiss_done] => :mm_xu_eratmiss_done_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_tlb_miss] => :mm_xu_tlb_miss_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_tlb_inelig] => :mm_xu_tlb_inelig_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_lrat_miss] => :mm_xu_lrat_miss_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_pt_fault] => :mm_xu_pt_fault_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_hv_priv] => :mm_xu_hv_priv_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_esr_pt] => :mm_xu_esr_pt_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_esr_data] => :mm_xu_esr_data_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_esr_epid] => :mm_xu_esr_epid_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_esr_st] => :mm_xu_esr_st_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_cr0_eq] => :mm_xu_cr0_eq_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_cr0_eq_valid] => :mm_xu_cr0_eq_valid_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_tlb_multihit_err] => :mm_xu_tlb_multihit_err_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_tlb_par_err] => :mm_xu_tlb_par_err_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_lru_par_err] => :mm_xu_lru_par_err_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_ord_tlb_multihit] => :mm_xu_ord_tlb_multihit_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_ord_tlb_par_err] => :mm_xu_ord_tlb_par_err_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_ord_lru_par_err] => :mm_xu_ord_lru_par_err_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_tlb_miss_ored] => :mm_xu_tlb_miss_ored_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_lrat_miss_ored] => :mm_xu_lrat_miss_ored_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_tlb_inelig_ored] => :mm_xu_tlb_inelig_ored_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_pt_fault_ored] => :mm_xu_pt_fault_ored_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_hv_priv_ored] => :mm_xu_hv_priv_ored_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_cr0_eq_ored] => :mm_xu_cr0_eq_ored_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_xu_cr0_eq_valid_ored] => :mm_xu_cr0_eq_valid_ored_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_pc_tlb_multihit_err_ored] => :mm_pc_tlb_multihit_err_ored_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_pc_tlb_par_err_ored] => :mm_pc_tlb_par_err_ored_sig
  port [:tlb_gen_logic_mmq_tlb_cmp, :mm_pc_lru_par_err_ored] => :mm_pc_lru_par_err_ored_sig
  port :tlb_gen_logic_mmq_tlb_cmp_tlb_delayed_act => [:tlb_gen_logic_mmq_tlb_cmp, :tlb_delayed_act]
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_event_t0] => :tlb_cmp_perf_event_t0
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_event_t1] => :tlb_cmp_perf_event_t1
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_state] => :tlb_cmp_perf_state
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_miss_direct] => :tlb_cmp_perf_miss_direct
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_hit_direct] => :tlb_cmp_perf_hit_direct
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_hit_indirect] => :tlb_cmp_perf_hit_indirect
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_hit_first_page] => :tlb_cmp_perf_hit_first_page
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_ptereload] => :tlb_cmp_perf_ptereload
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_ptereload_noexcep] => :tlb_cmp_perf_ptereload_noexcep
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_lrat_request] => :tlb_cmp_perf_lrat_request
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_lrat_miss] => :tlb_cmp_perf_lrat_miss
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_pt_fault] => :tlb_cmp_perf_pt_fault
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_perf_pt_inelig] => :tlb_cmp_perf_pt_inelig
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag4] => :tlb_cmp_dbg_tag4
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag4_wayhit] => :tlb_cmp_dbg_tag4_wayhit
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_addr4] => :tlb_cmp_dbg_addr4
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag4_way] => :tlb_cmp_dbg_tag4_way
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag4_parerr] => :tlb_cmp_dbg_tag4_parerr
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag4_lru_dataout_q] => :tlb_cmp_dbg_tag4_lru_dataout_q
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag5_tlb_datain_q] => :tlb_cmp_dbg_tag5_tlb_datain_q
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag5_lru_datain_q] => :tlb_cmp_dbg_tag5_lru_datain_q
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag5_lru_write] => :tlb_cmp_dbg_tag5_lru_write
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag5_any_exception] => :tlb_cmp_dbg_tag5_any_exception
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag5_except_type_q] => :tlb_cmp_dbg_tag5_except_type_q
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag5_except_thdid_q] => :tlb_cmp_dbg_tag5_except_thdid_q
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag5_erat_rel_val] => :tlb_cmp_dbg_tag5_erat_rel_val
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_tag5_erat_rel_data] => :tlb_cmp_dbg_tag5_erat_rel_data
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_erat_dup_q] => :tlb_cmp_dbg_erat_dup_q
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_addr_enable] => :tlb_cmp_dbg_addr_enable
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_pgsize_enable] => :tlb_cmp_dbg_pgsize_enable
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_class_enable] => :tlb_cmp_dbg_class_enable
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_extclass_enable] => :tlb_cmp_dbg_extclass_enable
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_state_enable] => :tlb_cmp_dbg_state_enable
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_thdid_enable] => :tlb_cmp_dbg_thdid_enable
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_pid_enable] => :tlb_cmp_dbg_pid_enable
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_lpid_enable] => :tlb_cmp_dbg_lpid_enable
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_ind_enable] => :tlb_cmp_dbg_ind_enable
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_iprot_enable] => :tlb_cmp_dbg_iprot_enable
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_entry_v] => :tlb_cmp_dbg_way0_entry_v
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_addr_match] => :tlb_cmp_dbg_way0_addr_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_pgsize_match] => :tlb_cmp_dbg_way0_pgsize_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_class_match] => :tlb_cmp_dbg_way0_class_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_extclass_match] => :tlb_cmp_dbg_way0_extclass_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_state_match] => :tlb_cmp_dbg_way0_state_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_thdid_match] => :tlb_cmp_dbg_way0_thdid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_pid_match] => :tlb_cmp_dbg_way0_pid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_lpid_match] => :tlb_cmp_dbg_way0_lpid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_ind_match] => :tlb_cmp_dbg_way0_ind_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way0_iprot_match] => :tlb_cmp_dbg_way0_iprot_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_entry_v] => :tlb_cmp_dbg_way1_entry_v
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_addr_match] => :tlb_cmp_dbg_way1_addr_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_pgsize_match] => :tlb_cmp_dbg_way1_pgsize_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_class_match] => :tlb_cmp_dbg_way1_class_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_extclass_match] => :tlb_cmp_dbg_way1_extclass_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_state_match] => :tlb_cmp_dbg_way1_state_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_thdid_match] => :tlb_cmp_dbg_way1_thdid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_pid_match] => :tlb_cmp_dbg_way1_pid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_lpid_match] => :tlb_cmp_dbg_way1_lpid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_ind_match] => :tlb_cmp_dbg_way1_ind_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way1_iprot_match] => :tlb_cmp_dbg_way1_iprot_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_entry_v] => :tlb_cmp_dbg_way2_entry_v
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_addr_match] => :tlb_cmp_dbg_way2_addr_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_pgsize_match] => :tlb_cmp_dbg_way2_pgsize_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_class_match] => :tlb_cmp_dbg_way2_class_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_extclass_match] => :tlb_cmp_dbg_way2_extclass_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_state_match] => :tlb_cmp_dbg_way2_state_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_thdid_match] => :tlb_cmp_dbg_way2_thdid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_pid_match] => :tlb_cmp_dbg_way2_pid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_lpid_match] => :tlb_cmp_dbg_way2_lpid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_ind_match] => :tlb_cmp_dbg_way2_ind_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way2_iprot_match] => :tlb_cmp_dbg_way2_iprot_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_entry_v] => :tlb_cmp_dbg_way3_entry_v
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_addr_match] => :tlb_cmp_dbg_way3_addr_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_pgsize_match] => :tlb_cmp_dbg_way3_pgsize_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_class_match] => :tlb_cmp_dbg_way3_class_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_extclass_match] => :tlb_cmp_dbg_way3_extclass_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_state_match] => :tlb_cmp_dbg_way3_state_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_thdid_match] => :tlb_cmp_dbg_way3_thdid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_pid_match] => :tlb_cmp_dbg_way3_pid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_lpid_match] => :tlb_cmp_dbg_way3_lpid_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_ind_match] => :tlb_cmp_dbg_way3_ind_match
  port [:tlb_gen_logic_mmq_tlb_cmp, :tlb_cmp_dbg_way3_iprot_match] => :tlb_cmp_dbg_way3_iprot_match

  instance :tlb_gen_logic_mmq_tlb_lrat, MmqTlbLrat
  port :vdd => [:tlb_gen_logic_mmq_tlb_lrat, :vdd]
  port :gnd => [:tlb_gen_logic_mmq_tlb_lrat, :gnd]
  port :clk => [:tlb_gen_logic_mmq_tlb_lrat, :clk]
  port :rst => [:tlb_gen_logic_mmq_tlb_lrat, :rst]
  port :tc_ac_ccflush_dc => [:tlb_gen_logic_mmq_tlb_lrat, :tc_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:tlb_gen_logic_mmq_tlb_lrat, :tc_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:tlb_gen_logic_mmq_tlb_lrat, :tc_scan_diag_dc]
  port :tc_ac_lbist_en_dc => [:tlb_gen_logic_mmq_tlb_lrat, :tc_lbist_en_dc]
  port :lcb_d_mode_dc => [:tlb_gen_logic_mmq_tlb_lrat, :lcb_d_mode_dc]
  port :lcb_clkoff_dc_b => [:tlb_gen_logic_mmq_tlb_lrat, :lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:tlb_gen_logic_mmq_tlb_lrat, :lcb_act_dis_dc]
  port :lcb_mpw1_dc_b => [:tlb_gen_logic_mmq_tlb_lrat, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:tlb_gen_logic_mmq_tlb_lrat, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:tlb_gen_logic_mmq_tlb_lrat, :lcb_delay_lclkr_dc]
  port :tlb_gen_logic_mmq_tlb_lrat_ac_func_scan_in => [:tlb_gen_logic_mmq_tlb_lrat, :ac_func_scan_in]
  port [:tlb_gen_logic_mmq_tlb_lrat, :ac_func_scan_out] => :tlb_gen_logic_mmq_tlb_lrat_ac_func_scan_out
  port :tlb_gen_logic_mmq_tlb_lrat_pc_sg_2 => [:tlb_gen_logic_mmq_tlb_lrat, :pc_sg_2]
  port :tlb_gen_logic_mmq_tlb_lrat_pc_func_sl_thold_2 => [:tlb_gen_logic_mmq_tlb_lrat, :pc_func_sl_thold_2]
  port :tlb_gen_logic_mmq_tlb_lrat_pc_func_slp_sl_thold_2 => [:tlb_gen_logic_mmq_tlb_lrat, :pc_func_slp_sl_thold_2]
  port :tlb_gen_logic_mmq_tlb_lrat_xu_mm_ccr2_notlb_b => [:tlb_gen_logic_mmq_tlb_lrat, :xu_mm_ccr2_notlb_b]
  port :tlb_gen_logic_mmq_tlb_lrat_tlb_delayed_act => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_delayed_act]
  port :tlb_gen_logic_mmq_tlb_lrat_mmucr2_act_override => [:tlb_gen_logic_mmq_tlb_lrat, :mmucr2_act_override]
  port :tlb_ctl_ex3_valid_sig => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_ctl_ex3_valid]
  port :tlb_ctl_ex3_ttype_sig => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_ctl_ex3_ttype]
  port :tlb_ctl_ex3_hv_state_sig => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_ctl_ex3_hv_state]
  port :tlb_gen_logic_mmq_tlb_lrat_xu_ex3_flush => [:tlb_gen_logic_mmq_tlb_lrat, :xu_ex3_flush]
  port :xu_ex4_flush_sig => [:tlb_gen_logic_mmq_tlb_lrat, :xu_ex4_flush]
  port :xu_ex5_flush_sig => [:tlb_gen_logic_mmq_tlb_lrat, :xu_ex5_flush]
  port :tlb_gen_logic_mmq_tlb_lrat_tlb_tag0_epn => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_tag0_epn]
  port :tlb_tag0_thdid => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_tag0_thdid]
  port :tlb_tag0_type => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_tag0_type]
  port :tlb_tag0_lpid => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_tag0_lpid]
  port :tlb_tag0_size => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_tag0_size]
  port :tlb_tag0_atsel => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_tag0_atsel]
  port :tlb_tag0_addr_cap => [:tlb_gen_logic_mmq_tlb_lrat, :tlb_tag0_addr_cap]
  port :ex6_illeg_instr => [:tlb_gen_logic_mmq_tlb_lrat, :ex6_illeg_instr]
  port :pte_tag0_lpn => [:tlb_gen_logic_mmq_tlb_lrat, :pte_tag0_lpn]
  port :pte_tag0_lpid => [:tlb_gen_logic_mmq_tlb_lrat, :pte_tag0_lpid]
  port :mas0_0_atsel => [:tlb_gen_logic_mmq_tlb_lrat, :mas0_0_atsel]
  port :mas0_0_esel => [:tlb_gen_logic_mmq_tlb_lrat, :mas0_0_esel]
  port :mas0_0_hes => [:tlb_gen_logic_mmq_tlb_lrat, :mas0_0_hes]
  port :mas0_0_wq => [:tlb_gen_logic_mmq_tlb_lrat, :mas0_0_wq]
  port :mas1_0_v => [:tlb_gen_logic_mmq_tlb_lrat, :mas1_0_v]
  port :mas1_0_tsize => [:tlb_gen_logic_mmq_tlb_lrat, :mas1_0_tsize]
  port :tlb_gen_logic_mmq_tlb_lrat_mas2_0_epn => [:tlb_gen_logic_mmq_tlb_lrat, :mas2_0_epn]
  port :mas7_0_rpnu => [:tlb_gen_logic_mmq_tlb_lrat, :mas7_0_rpnu]
  port :tlb_gen_logic_mmq_tlb_lrat_mas3_0_rpnl => [:tlb_gen_logic_mmq_tlb_lrat, :mas3_0_rpnl]
  port :mas8_0_tlpid => [:tlb_gen_logic_mmq_tlb_lrat, :mas8_0_tlpid]
  port :tlb_gen_logic_mmq_tlb_lrat_mmucr3_0_x => [:tlb_gen_logic_mmq_tlb_lrat, :mmucr3_0_x]
  port :mas0_1_atsel => [:tlb_gen_logic_mmq_tlb_lrat, :mas0_1_atsel]
  port :mas0_1_esel => [:tlb_gen_logic_mmq_tlb_lrat, :mas0_1_esel]
  port :mas0_1_hes => [:tlb_gen_logic_mmq_tlb_lrat, :mas0_1_hes]
  port :mas0_1_wq => [:tlb_gen_logic_mmq_tlb_lrat, :mas0_1_wq]
  port :mas1_1_v => [:tlb_gen_logic_mmq_tlb_lrat, :mas1_1_v]
  port :mas1_1_tsize => [:tlb_gen_logic_mmq_tlb_lrat, :mas1_1_tsize]
  port :tlb_gen_logic_mmq_tlb_lrat_mas2_1_epn => [:tlb_gen_logic_mmq_tlb_lrat, :mas2_1_epn]
  port :mas7_1_rpnu => [:tlb_gen_logic_mmq_tlb_lrat, :mas7_1_rpnu]
  port :tlb_gen_logic_mmq_tlb_lrat_mas3_1_rpnl => [:tlb_gen_logic_mmq_tlb_lrat, :mas3_1_rpnl]
  port :mas8_1_tlpid => [:tlb_gen_logic_mmq_tlb_lrat, :mas8_1_tlpid]
  port :tlb_gen_logic_mmq_tlb_lrat_mmucr3_1_x => [:tlb_gen_logic_mmq_tlb_lrat, :mmucr3_1_x]
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mmucr3_x] => :lrat_mmucr3_x
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas0_esel] => :lrat_mas0_esel
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas1_v] => :lrat_mas1_v
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas1_tsize] => :lrat_mas1_tsize
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas2_epn] => :lrat_mas2_epn
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas3_rpnl] => :lrat_mas3_rpnl
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas7_rpnu] => :lrat_mas7_rpnu
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas8_tlpid] => :lrat_mas8_tlpid
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas_tlbre] => :lrat_mas_tlbre
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas_tlbsx_hit] => :lrat_mas_tlbsx_hit
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas_tlbsx_miss] => :lrat_mas_tlbsx_miss
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_mas_thdid] => :lrat_mas_thdid
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_tag3_lpn] => :lrat_tag3_lpn
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_tag3_rpn] => :lrat_tag3_rpn
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_tag3_hit_status] => :lrat_tag3_hit_status
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_tag3_hit_entry] => :lrat_tag3_hit_entry
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_tag4_lpn] => :lrat_tag4_lpn
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_tag4_rpn] => :lrat_tag4_rpn
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_tag4_hit_status] => :lrat_tag4_hit_status
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_tag4_hit_entry] => :lrat_tag4_hit_entry
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_tag1_addr_enable] => :lrat_dbg_tag1_addr_enable
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_tag2_matchline_q] => :lrat_dbg_tag2_matchline_q
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry0_addr_match] => :lrat_dbg_entry0_addr_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry0_lpid_match] => :lrat_dbg_entry0_lpid_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry0_entry_v] => :lrat_dbg_entry0_entry_v
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry0_entry_x] => :lrat_dbg_entry0_entry_x
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry0_size] => :lrat_dbg_entry0_size
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry1_addr_match] => :lrat_dbg_entry1_addr_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry1_lpid_match] => :lrat_dbg_entry1_lpid_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry1_entry_v] => :lrat_dbg_entry1_entry_v
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry1_entry_x] => :lrat_dbg_entry1_entry_x
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry1_size] => :lrat_dbg_entry1_size
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry2_addr_match] => :lrat_dbg_entry2_addr_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry2_lpid_match] => :lrat_dbg_entry2_lpid_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry2_entry_v] => :lrat_dbg_entry2_entry_v
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry2_entry_x] => :lrat_dbg_entry2_entry_x
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry2_size] => :lrat_dbg_entry2_size
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry3_addr_match] => :lrat_dbg_entry3_addr_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry3_lpid_match] => :lrat_dbg_entry3_lpid_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry3_entry_v] => :lrat_dbg_entry3_entry_v
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry3_entry_x] => :lrat_dbg_entry3_entry_x
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry3_size] => :lrat_dbg_entry3_size
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry4_addr_match] => :lrat_dbg_entry4_addr_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry4_lpid_match] => :lrat_dbg_entry4_lpid_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry4_entry_v] => :lrat_dbg_entry4_entry_v
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry4_entry_x] => :lrat_dbg_entry4_entry_x
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry4_size] => :lrat_dbg_entry4_size
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry5_addr_match] => :lrat_dbg_entry5_addr_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry5_lpid_match] => :lrat_dbg_entry5_lpid_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry5_entry_v] => :lrat_dbg_entry5_entry_v
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry5_entry_x] => :lrat_dbg_entry5_entry_x
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry5_size] => :lrat_dbg_entry5_size
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry6_addr_match] => :lrat_dbg_entry6_addr_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry6_lpid_match] => :lrat_dbg_entry6_lpid_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry6_entry_v] => :lrat_dbg_entry6_entry_v
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry6_entry_x] => :lrat_dbg_entry6_entry_x
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry6_size] => :lrat_dbg_entry6_size
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry7_addr_match] => :lrat_dbg_entry7_addr_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry7_lpid_match] => :lrat_dbg_entry7_lpid_match
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry7_entry_v] => :lrat_dbg_entry7_entry_v
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry7_entry_x] => :lrat_dbg_entry7_entry_x
  port [:tlb_gen_logic_mmq_tlb_lrat, :lrat_dbg_entry7_size] => :lrat_dbg_entry7_size

  instance :tlb_gen_logic_mmq_htw, MmqHtw
  port :vdd => [:tlb_gen_logic_mmq_htw, :vdd]
  port :gnd => [:tlb_gen_logic_mmq_htw, :gnd]
  port :clk => [:tlb_gen_logic_mmq_htw, :clk]
  port :rst => [:tlb_gen_logic_mmq_htw, :rst]
  port :tc_ac_ccflush_dc => [:tlb_gen_logic_mmq_htw, :tc_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:tlb_gen_logic_mmq_htw, :tc_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:tlb_gen_logic_mmq_htw, :tc_scan_diag_dc]
  port :tc_ac_lbist_en_dc => [:tlb_gen_logic_mmq_htw, :tc_lbist_en_dc]
  port :lcb_d_mode_dc => [:tlb_gen_logic_mmq_htw, :lcb_d_mode_dc]
  port :lcb_clkoff_dc_b => [:tlb_gen_logic_mmq_htw, :lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:tlb_gen_logic_mmq_htw, :lcb_act_dis_dc]
  port :lcb_mpw1_dc_b => [:tlb_gen_logic_mmq_htw, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:tlb_gen_logic_mmq_htw, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:tlb_gen_logic_mmq_htw, :lcb_delay_lclkr_dc]
  port :tlb_gen_logic_mmq_htw_pc_sg_2 => [:tlb_gen_logic_mmq_htw, :pc_sg_2]
  port :tlb_gen_logic_mmq_htw_pc_func_sl_thold_2 => [:tlb_gen_logic_mmq_htw, :pc_func_sl_thold_2]
  port :tlb_gen_logic_mmq_htw_pc_func_slp_sl_thold_2 => [:tlb_gen_logic_mmq_htw, :pc_func_slp_sl_thold_2]
  port :tlb_gen_logic_mmq_htw_ac_func_scan_in => [:tlb_gen_logic_mmq_htw, :ac_func_scan_in]
  port [:tlb_gen_logic_mmq_htw, :ac_func_scan_out] => :tlb_gen_logic_mmq_htw_ac_func_scan_out
  port :tlb_gen_logic_mmq_htw_xu_mm_ccr2_notlb_b => [:tlb_gen_logic_mmq_htw, :xu_mm_ccr2_notlb_b]
  port :tlb_gen_logic_mmq_htw_mmucr2_act_override => [:tlb_gen_logic_mmq_htw, :mmucr2_act_override]
  port :tlb_gen_logic_mmq_htw_tlb_delayed_act => [:tlb_gen_logic_mmq_htw, :tlb_delayed_act]
  port :tlb_ctl_tag2_flush_sig => [:tlb_gen_logic_mmq_htw, :tlb_ctl_tag2_flush]
  port :tlb_ctl_tag3_flush_sig => [:tlb_gen_logic_mmq_htw, :tlb_ctl_tag3_flush]
  port :tlb_ctl_tag4_flush_sig => [:tlb_gen_logic_mmq_htw, :tlb_ctl_tag4_flush]
  port :tlb_tag2_sig => [:tlb_gen_logic_mmq_htw, :tlb_tag2]
  port :tlb_tag5_except => [:tlb_gen_logic_mmq_htw, :tlb_tag5_except]
  port :tlb_htw_req_valid => [:tlb_gen_logic_mmq_htw, :tlb_htw_req_valid]
  port :tlb_htw_req_tag => [:tlb_gen_logic_mmq_htw, :tlb_htw_req_tag]
  port :tlb_htw_req_way => [:tlb_gen_logic_mmq_htw, :tlb_htw_req_way]
  port [:tlb_gen_logic_mmq_htw, :htw_lsu_req_valid] => :htw_lsu_req_valid
  port [:tlb_gen_logic_mmq_htw, :htw_lsu_thdid] => :htw_lsu_thdid
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_lsu_thdid] => :htw_dbg_lsu_thdid
  port [:tlb_gen_logic_mmq_htw, :htw_lsu_ttype] => :htw_lsu_ttype
  port [:tlb_gen_logic_mmq_htw, :htw_lsu_wimge] => :htw_lsu_wimge
  port [:tlb_gen_logic_mmq_htw, :htw_lsu_u] => :htw_lsu_u
  port [:tlb_gen_logic_mmq_htw, :htw_lsu_addr] => :htw_lsu_addr
  port :htw_lsu_req_taken => [:tlb_gen_logic_mmq_htw, :htw_lsu_req_taken]
  port [:tlb_gen_logic_mmq_htw, :htw_quiesce] => :htw_quiesce_sig
  port [:tlb_gen_logic_mmq_htw, :htw_req0_valid] => :htw_req0_valid
  port [:tlb_gen_logic_mmq_htw, :htw_req0_thdid] => :htw_req0_thdid
  port [:tlb_gen_logic_mmq_htw, :htw_req0_type] => :htw_req0_type
  port [:tlb_gen_logic_mmq_htw, :htw_req1_valid] => :htw_req1_valid
  port [:tlb_gen_logic_mmq_htw, :htw_req1_thdid] => :htw_req1_thdid
  port [:tlb_gen_logic_mmq_htw, :htw_req1_type] => :htw_req1_type
  port [:tlb_gen_logic_mmq_htw, :htw_req2_valid] => :htw_req2_valid
  port [:tlb_gen_logic_mmq_htw, :htw_req2_thdid] => :htw_req2_thdid
  port [:tlb_gen_logic_mmq_htw, :htw_req2_type] => :htw_req2_type
  port [:tlb_gen_logic_mmq_htw, :htw_req3_valid] => :htw_req3_valid
  port [:tlb_gen_logic_mmq_htw, :htw_req3_thdid] => :htw_req3_thdid
  port [:tlb_gen_logic_mmq_htw, :htw_req3_type] => :htw_req3_type
  port [:tlb_gen_logic_mmq_htw, :ptereload_req_valid] => :ptereload_req_valid
  port [:tlb_gen_logic_mmq_htw, :ptereload_req_tag] => :ptereload_req_tag
  port [:tlb_gen_logic_mmq_htw, :ptereload_req_pte] => :ptereload_req_pte
  port :ptereload_req_taken => [:tlb_gen_logic_mmq_htw, :ptereload_req_taken]
  port :an_ac_reld_core_tag => [:tlb_gen_logic_mmq_htw, :an_ac_reld_core_tag]
  port :an_ac_reld_data => [:tlb_gen_logic_mmq_htw, :an_ac_reld_data]
  port :an_ac_reld_data_vld => [:tlb_gen_logic_mmq_htw, :an_ac_reld_data_vld]
  port :an_ac_reld_ecc_err => [:tlb_gen_logic_mmq_htw, :an_ac_reld_ecc_err]
  port :an_ac_reld_ecc_err_ue => [:tlb_gen_logic_mmq_htw, :an_ac_reld_ecc_err_ue]
  port :an_ac_reld_qw => [:tlb_gen_logic_mmq_htw, :an_ac_reld_qw]
  port :an_ac_reld_ditc => [:tlb_gen_logic_mmq_htw, :an_ac_reld_ditc]
  port :an_ac_reld_crit_qw => [:tlb_gen_logic_mmq_htw, :an_ac_reld_crit_qw]
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_seq_idle] => :htw_dbg_seq_idle
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte0_seq_idle] => :htw_dbg_pte0_seq_idle
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte1_seq_idle] => :htw_dbg_pte1_seq_idle
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_seq_q] => :htw_dbg_seq_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_inptr_q] => :htw_dbg_inptr_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte0_seq_q] => :htw_dbg_pte0_seq_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte1_seq_q] => :htw_dbg_pte1_seq_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_ptereload_ptr_q] => :htw_dbg_ptereload_ptr_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_lsuptr_q] => :htw_dbg_lsuptr_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_req_valid_q] => :htw_dbg_req_valid_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_resv_valid_vec] => :htw_dbg_resv_valid_vec
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_tag4_clr_resv_q] => :htw_dbg_tag4_clr_resv_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_tag4_clr_resv_terms] => :htw_dbg_tag4_clr_resv_terms
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte0_score_ptr_q] => :htw_dbg_pte0_score_ptr_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte0_score_cl_offset_q] => :htw_dbg_pte0_score_cl_offset_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte0_score_error_q] => :htw_dbg_pte0_score_error_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte0_score_qwbeat_q] => :htw_dbg_pte0_score_qwbeat_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte0_score_pending_q] => :htw_dbg_pte0_score_pending_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte0_score_ibit_q] => :htw_dbg_pte0_score_ibit_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte0_score_dataval_q] => :htw_dbg_pte0_score_dataval_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte0_reld_for_me_tm1] => :htw_dbg_pte0_reld_for_me_tm1
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte1_score_ptr_q] => :htw_dbg_pte1_score_ptr_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte1_score_cl_offset_q] => :htw_dbg_pte1_score_cl_offset_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte1_score_error_q] => :htw_dbg_pte1_score_error_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte1_score_qwbeat_q] => :htw_dbg_pte1_score_qwbeat_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte1_score_pending_q] => :htw_dbg_pte1_score_pending_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte1_score_ibit_q] => :htw_dbg_pte1_score_ibit_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte1_score_dataval_q] => :htw_dbg_pte1_score_dataval_q
  port [:tlb_gen_logic_mmq_htw, :htw_dbg_pte1_reld_for_me_tm1] => :htw_dbg_pte1_reld_for_me_tm1

  instance :tlb_gen_instance_tlb_array0, Tri128x1681w0
  port :gnd => [:tlb_gen_instance_tlb_array0, :gnd]
  port :vdd => [:tlb_gen_instance_tlb_array0, :vdd]
  port :vdd => [:tlb_gen_instance_tlb_array0, :vcs]
  port :clk => [:tlb_gen_instance_tlb_array0, :clk]
  port :rst => [:tlb_gen_instance_tlb_array0, :rst]
  port :tlb_gen_instance_tlb_array0_act => [:tlb_gen_instance_tlb_array0, :act]
  port :tc_ac_ccflush_dc => [:tlb_gen_instance_tlb_array0, :ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:tlb_gen_instance_tlb_array0, :scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:tlb_gen_instance_tlb_array0, :scan_diag_dc]
  port :tlb_gen_instance_tlb_array0_abst_scan_in => [:tlb_gen_instance_tlb_array0, :abst_scan_in]
  port :tlb_gen_instance_tlb_array0_repr_scan_in => [:tlb_gen_instance_tlb_array0, :repr_scan_in]
  port :tlb_gen_instance_tlb_array0_time_scan_in => [:tlb_gen_instance_tlb_array0, :time_scan_in]
  port [:tlb_gen_instance_tlb_array0, :abst_scan_out] => :tlb_gen_instance_tlb_array0_abst_scan_out
  port [:tlb_gen_instance_tlb_array0, :repr_scan_out] => :tlb_gen_instance_tlb_array0_repr_scan_out
  port [:tlb_gen_instance_tlb_array0, :time_scan_out] => :tlb_gen_instance_tlb_array0_time_scan_out
  port :g6t_gptr_lcb_d_mode_dc => [:tlb_gen_instance_tlb_array0, :lcb_d_mode_dc]
  port :g6t_gptr_lcb_clkoff_dc_b => [:tlb_gen_instance_tlb_array0, :lcb_clkoff_dc_b]
  port :g6t_gptr_lcb_act_dis_dc => [:tlb_gen_instance_tlb_array0, :lcb_act_dis_dc]
  port :g6t_gptr_lcb_mpw1_dc_b => [:tlb_gen_instance_tlb_array0, :lcb_mpw1_dc_b]
  port :g6t_gptr_lcb_mpw2_dc_b => [:tlb_gen_instance_tlb_array0, :lcb_mpw2_dc_b]
  port :g6t_gptr_lcb_delay_lclkr_dc => [:tlb_gen_instance_tlb_array0, :lcb_delay_lclkr_dc]
  port :tlb_gen_instance_tlb_array0_lcb_sg_1 => [:tlb_gen_instance_tlb_array0, :lcb_sg_1]
  port :tlb_gen_instance_tlb_array0_lcb_time_sg_0 => [:tlb_gen_instance_tlb_array0, :lcb_time_sg_0]
  port :tlb_gen_instance_tlb_array0_lcb_repr_sg_0 => [:tlb_gen_instance_tlb_array0, :lcb_repr_sg_0]
  port :pc_abst_sl_thold_0 => [:tlb_gen_instance_tlb_array0, :lcb_abst_sl_thold_0]
  port :pc_repr_sl_thold_0 => [:tlb_gen_instance_tlb_array0, :lcb_repr_sl_thold_0]
  port :pc_time_sl_thold_0 => [:tlb_gen_instance_tlb_array0, :lcb_time_sl_thold_0]
  port :pc_ary_slp_nsl_thold_0 => [:tlb_gen_instance_tlb_array0, :lcb_ary_nsl_thold_0]
  port :pc_mm_bolt_sl_thold_0 => [:tlb_gen_instance_tlb_array0, :lcb_bolt_sl_thold_0]
  port :an_ac_lbist_ary_wrt_thru_dc => [:tlb_gen_instance_tlb_array0, :tc_lbist_ary_wrt_thru_dc]
  port :pc_mm_abist_ena_dc => [:tlb_gen_instance_tlb_array0, :abist_en_1]
  port :pc_mm_abist_di_g6t_2r_q => [:tlb_gen_instance_tlb_array0, :din_abist]
  port :pc_mm_abist_wl128_comp_ena_q => [:tlb_gen_instance_tlb_array0, :abist_cmp_en]
  port :pc_mm_abist_raw_dc_b => [:tlb_gen_instance_tlb_array0, :abist_raw_b_dc]
  port :pc_mm_abist_dcomp_g6t_2r_q => [:tlb_gen_instance_tlb_array0, :data_cmp_abist]
  port :tlb_gen_instance_tlb_array0_addr_abist => [:tlb_gen_instance_tlb_array0, :addr_abist]
  port :pc_mm_abist_g6t_r_wb_q => [:tlb_gen_instance_tlb_array0, :r_wb_abist]
  port :pc_mm_bo_enable_2 => [:tlb_gen_instance_tlb_array0, :pc_bo_enable_2]
  port :pc_mm_bo_reset => [:tlb_gen_instance_tlb_array0, :pc_bo_reset]
  port :pc_mm_bo_unload => [:tlb_gen_instance_tlb_array0, :pc_bo_unload]
  port :pc_mm_bo_repair => [:tlb_gen_instance_tlb_array0, :pc_bo_repair]
  port :pc_mm_bo_shdata => [:tlb_gen_instance_tlb_array0, :pc_bo_shdata]
  port :tlb_gen_instance_tlb_array0_pc_bo_select => [:tlb_gen_instance_tlb_array0, :pc_bo_select]
  port [:tlb_gen_instance_tlb_array0, :bo_pc_failout] => :tlb_gen_instance_tlb_array0_bo_pc_failout
  port [:tlb_gen_instance_tlb_array0, :bo_pc_diagloop] => :tlb_gen_instance_tlb_array0_bo_pc_diagloop
  port :tlb_gen_instance_tlb_array0_tri_lcb_mpw1_dc_b => [:tlb_gen_instance_tlb_array0, :tri_lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:tlb_gen_instance_tlb_array0, :tri_lcb_mpw2_dc_b]
  port :tlb_gen_instance_tlb_array0_tri_lcb_delay_lclkr_dc => [:tlb_gen_instance_tlb_array0, :tri_lcb_delay_lclkr_dc]
  port :lcb_clkoff_dc_b => [:tlb_gen_instance_tlb_array0, :tri_lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:tlb_gen_instance_tlb_array0, :tri_lcb_act_dis_dc]
  port :tlb_gen_instance_tlb_array0_write_enable => [:tlb_gen_instance_tlb_array0, :write_enable]
  port :tlb_addr => [:tlb_gen_instance_tlb_array0, :addr]
  port :tlb_dataina => [:tlb_gen_instance_tlb_array0, :data_in]
  port [:tlb_gen_instance_tlb_array0, :data_out] => :tlb_gen_instance_tlb_array0_data_out

  instance :tlb_gen_instance_tlb_array1, Tri128x1681w0
  port :gnd => [:tlb_gen_instance_tlb_array1, :gnd]
  port :vdd => [:tlb_gen_instance_tlb_array1, :vdd]
  port :vdd => [:tlb_gen_instance_tlb_array1, :vcs]
  port :clk => [:tlb_gen_instance_tlb_array1, :clk]
  port :rst => [:tlb_gen_instance_tlb_array1, :rst]
  port :tlb_gen_instance_tlb_array1_act => [:tlb_gen_instance_tlb_array1, :act]
  port :tc_ac_ccflush_dc => [:tlb_gen_instance_tlb_array1, :ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:tlb_gen_instance_tlb_array1, :scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:tlb_gen_instance_tlb_array1, :scan_diag_dc]
  port :tlb_gen_instance_tlb_array1_abst_scan_in => [:tlb_gen_instance_tlb_array1, :abst_scan_in]
  port :tlb_gen_instance_tlb_array1_repr_scan_in => [:tlb_gen_instance_tlb_array1, :repr_scan_in]
  port :tlb_gen_instance_tlb_array1_time_scan_in => [:tlb_gen_instance_tlb_array1, :time_scan_in]
  port [:tlb_gen_instance_tlb_array1, :abst_scan_out] => :tlb_gen_instance_tlb_array1_abst_scan_out
  port [:tlb_gen_instance_tlb_array1, :repr_scan_out] => :tlb_gen_instance_tlb_array1_repr_scan_out
  port [:tlb_gen_instance_tlb_array1, :time_scan_out] => :tlb_gen_instance_tlb_array1_time_scan_out
  port :g6t_gptr_lcb_d_mode_dc => [:tlb_gen_instance_tlb_array1, :lcb_d_mode_dc]
  port :g6t_gptr_lcb_clkoff_dc_b => [:tlb_gen_instance_tlb_array1, :lcb_clkoff_dc_b]
  port :g6t_gptr_lcb_act_dis_dc => [:tlb_gen_instance_tlb_array1, :lcb_act_dis_dc]
  port :g6t_gptr_lcb_mpw1_dc_b => [:tlb_gen_instance_tlb_array1, :lcb_mpw1_dc_b]
  port :g6t_gptr_lcb_mpw2_dc_b => [:tlb_gen_instance_tlb_array1, :lcb_mpw2_dc_b]
  port :g6t_gptr_lcb_delay_lclkr_dc => [:tlb_gen_instance_tlb_array1, :lcb_delay_lclkr_dc]
  port :tlb_gen_instance_tlb_array1_lcb_sg_1 => [:tlb_gen_instance_tlb_array1, :lcb_sg_1]
  port :tlb_gen_instance_tlb_array1_lcb_time_sg_0 => [:tlb_gen_instance_tlb_array1, :lcb_time_sg_0]
  port :tlb_gen_instance_tlb_array1_lcb_repr_sg_0 => [:tlb_gen_instance_tlb_array1, :lcb_repr_sg_0]
  port :pc_abst_sl_thold_0 => [:tlb_gen_instance_tlb_array1, :lcb_abst_sl_thold_0]
  port :pc_repr_sl_thold_0 => [:tlb_gen_instance_tlb_array1, :lcb_repr_sl_thold_0]
  port :pc_time_sl_thold_0 => [:tlb_gen_instance_tlb_array1, :lcb_time_sl_thold_0]
  port :pc_ary_slp_nsl_thold_0 => [:tlb_gen_instance_tlb_array1, :lcb_ary_nsl_thold_0]
  port :pc_mm_bolt_sl_thold_0 => [:tlb_gen_instance_tlb_array1, :lcb_bolt_sl_thold_0]
  port :an_ac_lbist_ary_wrt_thru_dc => [:tlb_gen_instance_tlb_array1, :tc_lbist_ary_wrt_thru_dc]
  port :pc_mm_abist_ena_dc => [:tlb_gen_instance_tlb_array1, :abist_en_1]
  port :pc_mm_abist_di_g6t_2r_q => [:tlb_gen_instance_tlb_array1, :din_abist]
  port :pc_mm_abist_wl128_comp_ena_q => [:tlb_gen_instance_tlb_array1, :abist_cmp_en]
  port :pc_mm_abist_raw_dc_b => [:tlb_gen_instance_tlb_array1, :abist_raw_b_dc]
  port :pc_mm_abist_dcomp_g6t_2r_q => [:tlb_gen_instance_tlb_array1, :data_cmp_abist]
  port :tlb_gen_instance_tlb_array1_addr_abist => [:tlb_gen_instance_tlb_array1, :addr_abist]
  port :pc_mm_abist_g6t_r_wb_q => [:tlb_gen_instance_tlb_array1, :r_wb_abist]
  port :pc_mm_bo_enable_2 => [:tlb_gen_instance_tlb_array1, :pc_bo_enable_2]
  port :pc_mm_bo_reset => [:tlb_gen_instance_tlb_array1, :pc_bo_reset]
  port :pc_mm_bo_unload => [:tlb_gen_instance_tlb_array1, :pc_bo_unload]
  port :pc_mm_bo_repair => [:tlb_gen_instance_tlb_array1, :pc_bo_repair]
  port :pc_mm_bo_shdata => [:tlb_gen_instance_tlb_array1, :pc_bo_shdata]
  port :tlb_gen_instance_tlb_array1_pc_bo_select => [:tlb_gen_instance_tlb_array1, :pc_bo_select]
  port [:tlb_gen_instance_tlb_array1, :bo_pc_failout] => :tlb_gen_instance_tlb_array1_bo_pc_failout
  port [:tlb_gen_instance_tlb_array1, :bo_pc_diagloop] => :tlb_gen_instance_tlb_array1_bo_pc_diagloop
  port :tlb_gen_instance_tlb_array1_tri_lcb_mpw1_dc_b => [:tlb_gen_instance_tlb_array1, :tri_lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:tlb_gen_instance_tlb_array1, :tri_lcb_mpw2_dc_b]
  port :tlb_gen_instance_tlb_array1_tri_lcb_delay_lclkr_dc => [:tlb_gen_instance_tlb_array1, :tri_lcb_delay_lclkr_dc]
  port :lcb_clkoff_dc_b => [:tlb_gen_instance_tlb_array1, :tri_lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:tlb_gen_instance_tlb_array1, :tri_lcb_act_dis_dc]
  port :tlb_gen_instance_tlb_array1_write_enable => [:tlb_gen_instance_tlb_array1, :write_enable]
  port :tlb_addr => [:tlb_gen_instance_tlb_array1, :addr]
  port :tlb_dataina => [:tlb_gen_instance_tlb_array1, :data_in]
  port [:tlb_gen_instance_tlb_array1, :data_out] => :tlb_gen_instance_tlb_array1_data_out

  instance :tlb_gen_instance_tlb_array2, Tri128x1681w0
  port :gnd => [:tlb_gen_instance_tlb_array2, :gnd]
  port :vdd => [:tlb_gen_instance_tlb_array2, :vdd]
  port :vdd => [:tlb_gen_instance_tlb_array2, :vcs]
  port :clk => [:tlb_gen_instance_tlb_array2, :clk]
  port :rst => [:tlb_gen_instance_tlb_array2, :rst]
  port :tlb_gen_instance_tlb_array2_act => [:tlb_gen_instance_tlb_array2, :act]
  port :tc_ac_ccflush_dc => [:tlb_gen_instance_tlb_array2, :ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:tlb_gen_instance_tlb_array2, :scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:tlb_gen_instance_tlb_array2, :scan_diag_dc]
  port :tlb_gen_instance_tlb_array2_abst_scan_in => [:tlb_gen_instance_tlb_array2, :abst_scan_in]
  port :tlb_gen_instance_tlb_array2_repr_scan_in => [:tlb_gen_instance_tlb_array2, :repr_scan_in]
  port :tlb_gen_instance_tlb_array2_time_scan_in => [:tlb_gen_instance_tlb_array2, :time_scan_in]
  port [:tlb_gen_instance_tlb_array2, :abst_scan_out] => :tlb_gen_instance_tlb_array2_abst_scan_out
  port [:tlb_gen_instance_tlb_array2, :repr_scan_out] => :tlb_gen_instance_tlb_array2_repr_scan_out
  port [:tlb_gen_instance_tlb_array2, :time_scan_out] => :tlb_gen_instance_tlb_array2_time_scan_out
  port :g6t_gptr_lcb_d_mode_dc => [:tlb_gen_instance_tlb_array2, :lcb_d_mode_dc]
  port :g6t_gptr_lcb_clkoff_dc_b => [:tlb_gen_instance_tlb_array2, :lcb_clkoff_dc_b]
  port :g6t_gptr_lcb_act_dis_dc => [:tlb_gen_instance_tlb_array2, :lcb_act_dis_dc]
  port :g6t_gptr_lcb_mpw1_dc_b => [:tlb_gen_instance_tlb_array2, :lcb_mpw1_dc_b]
  port :g6t_gptr_lcb_mpw2_dc_b => [:tlb_gen_instance_tlb_array2, :lcb_mpw2_dc_b]
  port :g6t_gptr_lcb_delay_lclkr_dc => [:tlb_gen_instance_tlb_array2, :lcb_delay_lclkr_dc]
  port :tlb_gen_instance_tlb_array2_lcb_sg_1 => [:tlb_gen_instance_tlb_array2, :lcb_sg_1]
  port :tlb_gen_instance_tlb_array2_lcb_time_sg_0 => [:tlb_gen_instance_tlb_array2, :lcb_time_sg_0]
  port :tlb_gen_instance_tlb_array2_lcb_repr_sg_0 => [:tlb_gen_instance_tlb_array2, :lcb_repr_sg_0]
  port :pc_abst_sl_thold_0 => [:tlb_gen_instance_tlb_array2, :lcb_abst_sl_thold_0]
  port :pc_repr_sl_thold_0 => [:tlb_gen_instance_tlb_array2, :lcb_repr_sl_thold_0]
  port :pc_time_sl_thold_0 => [:tlb_gen_instance_tlb_array2, :lcb_time_sl_thold_0]
  port :pc_ary_slp_nsl_thold_0 => [:tlb_gen_instance_tlb_array2, :lcb_ary_nsl_thold_0]
  port :pc_mm_bolt_sl_thold_0 => [:tlb_gen_instance_tlb_array2, :lcb_bolt_sl_thold_0]
  port :an_ac_lbist_ary_wrt_thru_dc => [:tlb_gen_instance_tlb_array2, :tc_lbist_ary_wrt_thru_dc]
  port :pc_mm_abist_ena_dc => [:tlb_gen_instance_tlb_array2, :abist_en_1]
  port :pc_mm_abist_di_g6t_2r_q => [:tlb_gen_instance_tlb_array2, :din_abist]
  port :pc_mm_abist_wl128_comp_ena_q => [:tlb_gen_instance_tlb_array2, :abist_cmp_en]
  port :pc_mm_abist_raw_dc_b => [:tlb_gen_instance_tlb_array2, :abist_raw_b_dc]
  port :pc_mm_abist_dcomp_g6t_2r_q => [:tlb_gen_instance_tlb_array2, :data_cmp_abist]
  port :tlb_gen_instance_tlb_array2_addr_abist => [:tlb_gen_instance_tlb_array2, :addr_abist]
  port :pc_mm_abist_g6t_r_wb_q => [:tlb_gen_instance_tlb_array2, :r_wb_abist]
  port :pc_mm_bo_enable_2 => [:tlb_gen_instance_tlb_array2, :pc_bo_enable_2]
  port :pc_mm_bo_reset => [:tlb_gen_instance_tlb_array2, :pc_bo_reset]
  port :pc_mm_bo_unload => [:tlb_gen_instance_tlb_array2, :pc_bo_unload]
  port :pc_mm_bo_repair => [:tlb_gen_instance_tlb_array2, :pc_bo_repair]
  port :pc_mm_bo_shdata => [:tlb_gen_instance_tlb_array2, :pc_bo_shdata]
  port :tlb_gen_instance_tlb_array2_pc_bo_select => [:tlb_gen_instance_tlb_array2, :pc_bo_select]
  port [:tlb_gen_instance_tlb_array2, :bo_pc_failout] => :tlb_gen_instance_tlb_array2_bo_pc_failout
  port [:tlb_gen_instance_tlb_array2, :bo_pc_diagloop] => :tlb_gen_instance_tlb_array2_bo_pc_diagloop
  port :tlb_gen_instance_tlb_array2_tri_lcb_mpw1_dc_b => [:tlb_gen_instance_tlb_array2, :tri_lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:tlb_gen_instance_tlb_array2, :tri_lcb_mpw2_dc_b]
  port :tlb_gen_instance_tlb_array2_tri_lcb_delay_lclkr_dc => [:tlb_gen_instance_tlb_array2, :tri_lcb_delay_lclkr_dc]
  port :lcb_clkoff_dc_b => [:tlb_gen_instance_tlb_array2, :tri_lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:tlb_gen_instance_tlb_array2, :tri_lcb_act_dis_dc]
  port :tlb_gen_instance_tlb_array2_write_enable => [:tlb_gen_instance_tlb_array2, :write_enable]
  port :tlb_addr => [:tlb_gen_instance_tlb_array2, :addr]
  port :tlb_datainb => [:tlb_gen_instance_tlb_array2, :data_in]
  port [:tlb_gen_instance_tlb_array2, :data_out] => :tlb_gen_instance_tlb_array2_data_out

  instance :tlb_gen_instance_tlb_array3, Tri128x1681w0
  port :gnd => [:tlb_gen_instance_tlb_array3, :gnd]
  port :vdd => [:tlb_gen_instance_tlb_array3, :vdd]
  port :vdd => [:tlb_gen_instance_tlb_array3, :vcs]
  port :clk => [:tlb_gen_instance_tlb_array3, :clk]
  port :rst => [:tlb_gen_instance_tlb_array3, :rst]
  port :tlb_gen_instance_tlb_array3_act => [:tlb_gen_instance_tlb_array3, :act]
  port :tc_ac_ccflush_dc => [:tlb_gen_instance_tlb_array3, :ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:tlb_gen_instance_tlb_array3, :scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:tlb_gen_instance_tlb_array3, :scan_diag_dc]
  port :tlb_gen_instance_tlb_array3_abst_scan_in => [:tlb_gen_instance_tlb_array3, :abst_scan_in]
  port :tlb_gen_instance_tlb_array3_repr_scan_in => [:tlb_gen_instance_tlb_array3, :repr_scan_in]
  port :tlb_gen_instance_tlb_array3_time_scan_in => [:tlb_gen_instance_tlb_array3, :time_scan_in]
  port [:tlb_gen_instance_tlb_array3, :abst_scan_out] => :tlb_gen_instance_tlb_array3_abst_scan_out
  port [:tlb_gen_instance_tlb_array3, :repr_scan_out] => :tlb_gen_instance_tlb_array3_repr_scan_out
  port [:tlb_gen_instance_tlb_array3, :time_scan_out] => :tlb_gen_instance_tlb_array3_time_scan_out
  port :g6t_gptr_lcb_d_mode_dc => [:tlb_gen_instance_tlb_array3, :lcb_d_mode_dc]
  port :g6t_gptr_lcb_clkoff_dc_b => [:tlb_gen_instance_tlb_array3, :lcb_clkoff_dc_b]
  port :g6t_gptr_lcb_act_dis_dc => [:tlb_gen_instance_tlb_array3, :lcb_act_dis_dc]
  port :g6t_gptr_lcb_mpw1_dc_b => [:tlb_gen_instance_tlb_array3, :lcb_mpw1_dc_b]
  port :g6t_gptr_lcb_mpw2_dc_b => [:tlb_gen_instance_tlb_array3, :lcb_mpw2_dc_b]
  port :g6t_gptr_lcb_delay_lclkr_dc => [:tlb_gen_instance_tlb_array3, :lcb_delay_lclkr_dc]
  port :tlb_gen_instance_tlb_array3_lcb_sg_1 => [:tlb_gen_instance_tlb_array3, :lcb_sg_1]
  port :tlb_gen_instance_tlb_array3_lcb_time_sg_0 => [:tlb_gen_instance_tlb_array3, :lcb_time_sg_0]
  port :tlb_gen_instance_tlb_array3_lcb_repr_sg_0 => [:tlb_gen_instance_tlb_array3, :lcb_repr_sg_0]
  port :pc_abst_sl_thold_0 => [:tlb_gen_instance_tlb_array3, :lcb_abst_sl_thold_0]
  port :pc_repr_sl_thold_0 => [:tlb_gen_instance_tlb_array3, :lcb_repr_sl_thold_0]
  port :pc_time_sl_thold_0 => [:tlb_gen_instance_tlb_array3, :lcb_time_sl_thold_0]
  port :pc_ary_slp_nsl_thold_0 => [:tlb_gen_instance_tlb_array3, :lcb_ary_nsl_thold_0]
  port :pc_mm_bolt_sl_thold_0 => [:tlb_gen_instance_tlb_array3, :lcb_bolt_sl_thold_0]
  port :an_ac_lbist_ary_wrt_thru_dc => [:tlb_gen_instance_tlb_array3, :tc_lbist_ary_wrt_thru_dc]
  port :pc_mm_abist_ena_dc => [:tlb_gen_instance_tlb_array3, :abist_en_1]
  port :pc_mm_abist_di_g6t_2r_q => [:tlb_gen_instance_tlb_array3, :din_abist]
  port :pc_mm_abist_wl128_comp_ena_q => [:tlb_gen_instance_tlb_array3, :abist_cmp_en]
  port :pc_mm_abist_raw_dc_b => [:tlb_gen_instance_tlb_array3, :abist_raw_b_dc]
  port :pc_mm_abist_dcomp_g6t_2r_q => [:tlb_gen_instance_tlb_array3, :data_cmp_abist]
  port :tlb_gen_instance_tlb_array3_addr_abist => [:tlb_gen_instance_tlb_array3, :addr_abist]
  port :pc_mm_abist_g6t_r_wb_q => [:tlb_gen_instance_tlb_array3, :r_wb_abist]
  port :pc_mm_bo_enable_2 => [:tlb_gen_instance_tlb_array3, :pc_bo_enable_2]
  port :pc_mm_bo_reset => [:tlb_gen_instance_tlb_array3, :pc_bo_reset]
  port :pc_mm_bo_unload => [:tlb_gen_instance_tlb_array3, :pc_bo_unload]
  port :pc_mm_bo_repair => [:tlb_gen_instance_tlb_array3, :pc_bo_repair]
  port :pc_mm_bo_shdata => [:tlb_gen_instance_tlb_array3, :pc_bo_shdata]
  port :tlb_gen_instance_tlb_array3_pc_bo_select => [:tlb_gen_instance_tlb_array3, :pc_bo_select]
  port [:tlb_gen_instance_tlb_array3, :bo_pc_failout] => :tlb_gen_instance_tlb_array3_bo_pc_failout
  port [:tlb_gen_instance_tlb_array3, :bo_pc_diagloop] => :tlb_gen_instance_tlb_array3_bo_pc_diagloop
  port :tlb_gen_instance_tlb_array3_tri_lcb_mpw1_dc_b => [:tlb_gen_instance_tlb_array3, :tri_lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:tlb_gen_instance_tlb_array3, :tri_lcb_mpw2_dc_b]
  port :tlb_gen_instance_tlb_array3_tri_lcb_delay_lclkr_dc => [:tlb_gen_instance_tlb_array3, :tri_lcb_delay_lclkr_dc]
  port :lcb_clkoff_dc_b => [:tlb_gen_instance_tlb_array3, :tri_lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:tlb_gen_instance_tlb_array3, :tri_lcb_act_dis_dc]
  port :tlb_gen_instance_tlb_array3_write_enable => [:tlb_gen_instance_tlb_array3, :write_enable]
  port :tlb_addr => [:tlb_gen_instance_tlb_array3, :addr]
  port :tlb_datainb => [:tlb_gen_instance_tlb_array3, :data_in]
  port [:tlb_gen_instance_tlb_array3, :data_out] => :tlb_gen_instance_tlb_array3_data_out

  instance :tlb_gen_instance_lru_array0, Tri128x161r1w1
  port :vdd => [:tlb_gen_instance_lru_array0, :vdd]
  port :vdd => [:tlb_gen_instance_lru_array0, :vcs]
  port :gnd => [:tlb_gen_instance_lru_array0, :gnd]
  port :clk => [:tlb_gen_instance_lru_array0, :clk]
  port :rst => [:tlb_gen_instance_lru_array0, :rst]
  port :tlb_gen_instance_lru_array0_rd_act => [:tlb_gen_instance_lru_array0, :rd_act]
  port :tlb_gen_instance_lru_array0_wr_act => [:tlb_gen_instance_lru_array0, :wr_act]
  port :g8t_gptr_lcb_d_mode_dc => [:tlb_gen_instance_lru_array0, :lcb_d_mode_dc]
  port :g8t_gptr_lcb_clkoff_dc_b => [:tlb_gen_instance_lru_array0, :lcb_clkoff_dc_b]
  port :g8t_gptr_lcb_mpw1_dc_b => [:tlb_gen_instance_lru_array0, :lcb_mpw1_dc_b]
  port :g8t_gptr_lcb_mpw2_dc_b => [:tlb_gen_instance_lru_array0, :lcb_mpw2_dc_b]
  port :g8t_gptr_lcb_delay_lclkr_dc => [:tlb_gen_instance_lru_array0, :lcb_delay_lclkr_dc]
  port :tc_ac_ccflush_dc => [:tlb_gen_instance_lru_array0, :ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:tlb_gen_instance_lru_array0, :scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:tlb_gen_instance_lru_array0, :scan_diag_dc]
  port :tidn => [:tlb_gen_instance_lru_array0, :func_scan_in]
  port [:tlb_gen_instance_lru_array0, :func_scan_out] => :tlb_gen_instance_lru_array0_func_scan_out
  port :tlb_gen_instance_lru_array0_lcb_sg_0 => [:tlb_gen_instance_lru_array0, :lcb_sg_0]
  port :tlb_gen_instance_lru_array0_lcb_sl_thold_0_b => [:tlb_gen_instance_lru_array0, :lcb_sl_thold_0_b]
  port :pc_time_sl_thold_0 => [:tlb_gen_instance_lru_array0, :lcb_time_sl_thold_0]
  port :pc_abst_slp_sl_thold_0 => [:tlb_gen_instance_lru_array0, :lcb_abst_sl_thold_0]
  port :pc_ary_slp_nsl_thold_0 => [:tlb_gen_instance_lru_array0, :lcb_ary_nsl_thold_0]
  port :pc_repr_sl_thold_0 => [:tlb_gen_instance_lru_array0, :lcb_repr_sl_thold_0]
  port :tlb_gen_instance_lru_array0_time_scan_in => [:tlb_gen_instance_lru_array0, :time_scan_in]
  port [:tlb_gen_instance_lru_array0, :time_scan_out] => :tlb_gen_instance_lru_array0_time_scan_out
  port :tlb_gen_instance_lru_array0_abst_scan_in => [:tlb_gen_instance_lru_array0, :abst_scan_in]
  port [:tlb_gen_instance_lru_array0, :abst_scan_out] => :tlb_gen_instance_lru_array0_abst_scan_out
  port :tlb_gen_instance_lru_array0_repr_scan_in => [:tlb_gen_instance_lru_array0, :repr_scan_in]
  port [:tlb_gen_instance_lru_array0, :repr_scan_out] => :tlb_gen_instance_lru_array0_repr_scan_out
  port :pc_mm_abist_di_0_q => [:tlb_gen_instance_lru_array0, :abist_di]
  port :pc_mm_abist_g8t_bw_1_q => [:tlb_gen_instance_lru_array0, :abist_bw_odd]
  port :pc_mm_abist_g8t_bw_0_q => [:tlb_gen_instance_lru_array0, :abist_bw_even]
  port :tlb_gen_instance_lru_array0_abist_wr_adr => [:tlb_gen_instance_lru_array0, :abist_wr_adr]
  port :pc_mm_abist_g8t_wenb_q => [:tlb_gen_instance_lru_array0, :wr_abst_act]
  port :tlb_gen_instance_lru_array0_abist_rd0_adr => [:tlb_gen_instance_lru_array0, :abist_rd0_adr]
  port :pc_mm_abist_g8t1p_renb_0_q => [:tlb_gen_instance_lru_array0, :rd0_abst_act]
  port :an_ac_lbist_ary_wrt_thru_dc => [:tlb_gen_instance_lru_array0, :tc_lbist_ary_wrt_thru_dc]
  port :pc_mm_abist_ena_dc => [:tlb_gen_instance_lru_array0, :abist_ena_1]
  port :pc_mm_abist_wl128_comp_ena_q => [:tlb_gen_instance_lru_array0, :abist_g8t_rd0_comp_ena]
  port :pc_mm_abist_raw_dc_b => [:tlb_gen_instance_lru_array0, :abist_raw_dc_b]
  port :pc_mm_abist_g8t_dcomp_q => [:tlb_gen_instance_lru_array0, :obs0_abist_cmp]
  port :pc_mm_bolt_sl_thold_0 => [:tlb_gen_instance_lru_array0, :lcb_bolt_sl_thold_0]
  port :pc_mm_bo_enable_2 => [:tlb_gen_instance_lru_array0, :pc_bo_enable_2]
  port :pc_mm_bo_reset => [:tlb_gen_instance_lru_array0, :pc_bo_reset]
  port :pc_mm_bo_unload => [:tlb_gen_instance_lru_array0, :pc_bo_unload]
  port :pc_mm_bo_repair => [:tlb_gen_instance_lru_array0, :pc_bo_repair]
  port :pc_mm_bo_shdata => [:tlb_gen_instance_lru_array0, :pc_bo_shdata]
  port :tlb_gen_instance_lru_array0_pc_bo_select => [:tlb_gen_instance_lru_array0, :pc_bo_select]
  port [:tlb_gen_instance_lru_array0, :bo_pc_failout] => :tlb_gen_instance_lru_array0_bo_pc_failout
  port [:tlb_gen_instance_lru_array0, :bo_pc_diagloop] => :tlb_gen_instance_lru_array0_bo_pc_diagloop
  port :tlb_gen_instance_lru_array0_tri_lcb_mpw1_dc_b => [:tlb_gen_instance_lru_array0, :tri_lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:tlb_gen_instance_lru_array0, :tri_lcb_mpw2_dc_b]
  port :tlb_gen_instance_lru_array0_tri_lcb_delay_lclkr_dc => [:tlb_gen_instance_lru_array0, :tri_lcb_delay_lclkr_dc]
  port :lcb_clkoff_dc_b => [:tlb_gen_instance_lru_array0, :tri_lcb_clkoff_dc_b]
  port :lcb_act_dis_dc => [:tlb_gen_instance_lru_array0, :tri_lcb_act_dis_dc]
  port :lru_write => [:tlb_gen_instance_lru_array0, :bw]
  port :lru_wr_addr => [:tlb_gen_instance_lru_array0, :wr_adr]
  port :lru_rd_addr => [:tlb_gen_instance_lru_array0, :rd_adr]
  port :lru_datain => [:tlb_gen_instance_lru_array0, :di]
  port [:tlb_gen_instance_lru_array0, :dout] => :tlb_gen_instance_lru_array0_dout

  behavior do
    vdd <= lit(1, width: 1)
    gnd <= lit(0, width: 1)
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    ac_an_lpar_id <= ac_an_lpar_id_sig
    mm_xu_lsu_lpidr <= lpidr_sig
    cp_mm_except_taken_t0_sig <= cp_mm_except_taken_t0
    cp_mm_except_taken_t1_sig <= lit(0, width: 6)
    mm_iu_ierat_rel_val <= mm_iu_ierat_rel_val_sig
    mm_iu_ierat_rel_data <= mm_iu_ierat_rel_data_sig
    mm_xu_derat_rel_val <= mm_xu_derat_rel_val_sig
    mm_xu_derat_rel_data <= mm_xu_derat_rel_data_sig
    mm_xu_ord_n_flush_req <= mm_xu_ord_n_flush_req_sig[1]
    mm_xu_ord_np1_flush_req <= mm_xu_ord_np1_flush_req_sig[1]
    mm_xu_ord_read_done <= mm_xu_ord_read_done_sig[1]
    mm_xu_ord_write_done <= mm_xu_ord_write_done_sig[1]
    mm_iu_hold_req <= mm_iu_hold_req_sig[1]
    mm_iu_hold_done <= mm_iu_hold_done_sig[1]
    mm_iu_flush_req <= mm_iu_flush_req_sig[1]
    mm_iu_bus_snoop_hold_req <= mm_iu_bus_snoop_hold_req_sig[1]
    mm_iu_bus_snoop_hold_done <= mm_iu_bus_snoop_hold_done_sig[1]
    mm_iu_tlbi_complete <= mm_iu_tlbi_complete_sig[1]
    mm_xu_ex3_flush_req <= mm_xu_ex3_flush_req_sig[1]
    mm_xu_eratmiss_done <= mm_xu_eratmiss_done_sig[1]
    mm_xu_tlb_miss <= mm_xu_tlb_miss_sig[1]
    mm_xu_lrat_miss <= mm_xu_lrat_miss_sig[1]
    mm_xu_tlb_inelig <= mm_xu_tlb_inelig_sig[1]
    mm_xu_pt_fault <= mm_xu_pt_fault_sig[1]
    mm_xu_hv_priv <= mm_xu_hv_priv_sig[1]
    mm_xu_illeg_instr <= mm_xu_illeg_instr_sig[1]
    mm_xu_esr_pt <= mm_xu_esr_pt_sig[1]
    mm_xu_esr_data <= mm_xu_esr_data_sig[1]
    mm_xu_esr_epid <= mm_xu_esr_epid_sig[1]
    mm_xu_esr_st <= mm_xu_esr_st_sig[1]
    mm_xu_cr0_eq <= mm_xu_cr0_eq_sig[1]
    mm_xu_cr0_eq_valid <= mm_xu_cr0_eq_valid_sig[1]
    mm_xu_quiesce <= mm_xu_quiesce_sig[1]
    mm_pc_tlb_req_quiesce <= mm_pc_tlb_req_quiesce_sig[1]
    mm_pc_tlb_ctl_quiesce <= mm_pc_tlb_ctl_quiesce_sig[1]
    mm_pc_htw_quiesce <= mm_pc_htw_quiesce_sig[1]
    mm_pc_inval_quiesce <= mm_pc_inval_quiesce_sig[1]
    mm_xu_local_snoop_reject <= mm_xu_local_snoop_reject_sig[1]
    mm_xu_tlb_multihit_err <= mm_xu_tlb_multihit_err_sig[1]
    mm_xu_tlb_par_err <= mm_xu_tlb_par_err_sig[1]
    mm_xu_lru_par_err <= mm_xu_lru_par_err_sig[1]
    mm_xu_ord_tlb_multihit <= mm_xu_ord_tlb_multihit_sig
    mm_xu_ord_tlb_par_err <= mm_xu_ord_tlb_par_err_sig
    mm_xu_ord_lru_par_err <= mm_xu_ord_lru_par_err_sig
    mm_xu_tlb_miss_ored <= mm_xu_tlb_miss_ored_sig
    mm_xu_lrat_miss_ored <= mm_xu_lrat_miss_ored_sig
    mm_xu_tlb_inelig_ored <= mm_xu_tlb_inelig_ored_sig
    mm_xu_pt_fault_ored <= mm_xu_pt_fault_ored_sig
    mm_xu_hv_priv_ored <= mm_xu_hv_priv_ored_sig
    mm_xu_cr0_eq_ored <= mm_xu_cr0_eq_ored_sig
    mm_xu_cr0_eq_valid_ored <= mm_xu_cr0_eq_valid_ored_sig
    mm_pc_local_snoop_reject_ored <= mm_pc_local_snoop_reject_ored_sig
    mm_pc_tlb_multihit_err_ored <= mm_pc_tlb_multihit_err_ored_sig
    mm_pc_tlb_par_err_ored <= mm_pc_tlb_par_err_ored_sig
    mm_pc_lru_par_err_ored <= mm_pc_lru_par_err_ored_sig
    mm_iu_tlbwe_binv <= mmucr1_sig[14]
    mm_xu_lsu_req <= mm_xu_lsu_req_sig[1]
    mm_xu_lsu_ttype <= mm_xu_lsu_ttype_sig
    mm_xu_lsu_wimge <= mm_xu_lsu_wimge_sig
    mm_xu_lsu_u <= mm_xu_lsu_u_sig
    mm_xu_lsu_addr <= mm_xu_lsu_addr_sig
    mm_xu_lsu_lpid <= mm_xu_lsu_lpid_sig
    mm_xu_lsu_gs <= mm_xu_lsu_gs_sig
    mm_xu_lsu_ind <= mm_xu_lsu_ind_sig
    mm_xu_lsu_lbit <= mm_xu_lsu_lbit_sig
    mm_iu_t0_ierat_pid <= mmq_spr_mm_iu_ierat_pid0
    mm_xu_t0_derat_pid <= mmq_spr_mm_xu_derat_pid0
    mm_iu_t0_ierat_mmucr0 <= mmq_spr_mm_iu_ierat_mmucr0_0
    mm_xu_t0_derat_mmucr0 <= mmq_spr_mm_xu_derat_mmucr0_0
    mm_iu_t1_ierat_pid <= mmq_spr_mm_iu_ierat_pid1
    mm_xu_t1_derat_pid <= mmq_spr_mm_xu_derat_pid1
    mm_iu_t1_ierat_mmucr0 <= mmq_spr_mm_iu_ierat_mmucr0_1
    mm_xu_t1_derat_mmucr0 <= mmq_spr_mm_xu_derat_mmucr0_1
    xu_mm_ex2_eff_addr_sig <= xu_mm_ex2_eff_addr
    siv_0 <= cat(sov_0_0_0, func_scan_in_int[9])
    siv_1 <= cat(cat(mmq_perf_scan_out, mmq_dbg_scan_out), func_scan_in_int[0])
    time_scan_out_int <= tlb_gen_instance_lru_array0_time_scan_out
    repr_scan_out_int <= tlb_gen_instance_lru_array0_repr_scan_out
    bcfg_scan_out_int <= bcfg_scan_in_int
    dcfg_scan_out_int <= dcfg_scan_in_int
    bsiv <= ccfg_scan_in_int
    ccfg_scan_out_int <= bsov
    mm_xu_derat_rel_itag <= tlb_tag5_itag_sig
    mm_xu_derat_rel_emq <= tlb_tag5_emq_sig
    mmq_inval_ac_func_scan_in <= sov_0_0_0
    mmq_inval_pc_sg_2 <= pc_sg_2[1]
    mmq_inval_pc_func_sl_thold_2 <= pc_func_sl_thold_2[1]
    mmq_inval_pc_func_slp_sl_thold_2 <= pc_func_slp_sl_thold_2[1]
    mmq_inval_mmucr2_act_override <= mmucr2_sig[24]
    mmq_inval_mmucr0_0 <= mmucr0_0_sig[17..0]
    mmq_inval_mmucr0_1 <= mmucr0_1_sig[17..0]
    mmq_inval_mmucr1 <= mmucr1_sig[19..12]
    mmq_inval_mmucr1_csinv <= mmucr1_sig[27..26]
    mmq_inval_xu_ex3_flush <= cat(xu_ex3_flush, tidn)
    mmq_inval_tlb_req_quiesce <= tlb_req_quiesce_sig[3..2]
    mmq_inval_htw_lsu_thdid <= htw_lsu_thdid[3..2]
    mmq_inval_htw_quiesce <= htw_quiesce_sig[3..2]
    mmq_spr_ac_func_scan_in <= cat(func_scan_in_int[9], func_scan_in_int[8])
    bsov <= mmq_spr_ac_bcfg_scan_out
    mmq_spr_pc_sg_2 <= pc_sg_2[1]
    mmq_spr_pc_func_sl_thold_2 <= pc_func_sl_thold_2[1]
    mmq_spr_pc_func_slp_sl_thold_2 <= pc_func_slp_sl_thold_2[1]
    mmq_spr_xu_mm_ccr2_notlb_b <= xu_mm_ccr2_notlb_b[11]
    mmq_spr_mmucr2_act_override <= mmucr2_sig[26..25]
    mmq_spr_tlb_delayed_act <= tlb_delayed_act[4..3]
    mmq_dbg_pc_func_slp_sl_thold_2 <= pc_func_slp_sl_thold_2[1]
    mmq_dbg_pc_sg_2 <= pc_sg_2[1]
    mmq_dbg_lcb_delay_lclkr_dc <= lcb_delay_lclkr_dc[4]
    mmq_dbg_lcb_mpw1_dc_b <= lcb_mpw1_dc_b[4]
    mmq_dbg_scan_in <= func_scan_in_int[0]
    mmq_dbg_mmucr2 <= mmucr2_sig[23..20]
    mmq_dbg_mm_xu_lsu_req <= mm_xu_lsu_req_sig[1]
    mmq_dbg_mm_xu_hold_req <= mm_iu_hold_req_sig[1]
    mmq_dbg_xu_mm_hold_ack <= iu_mm_hold_ack
    mmq_dbg_mm_xu_hold_done <= mm_iu_hold_done_sig[1]
    mmq_dbg_tlbwe_back_inv_attr <= tlbwe_back_inv_attr_sig[16..15]
    mmq_dbg_mm_xu_eratmiss_done <= mm_xu_eratmiss_done_sig[1]
    mmq_dbg_mm_iu_barrier_done <= mm_iu_tlbi_complete_sig[1]
    mmq_dbg_mm_xu_ex3_flush_req <= mm_xu_ex3_flush_req_sig[1]
    mmq_dbg_mm_xu_illeg_instr <= mm_xu_illeg_instr_sig[1]
    mmq_dbg_mm_xu_cr0_eq <= mm_xu_cr0_eq_sig[1]
    mmq_dbg_mm_xu_cr0_eq_valid <= mm_xu_cr0_eq_valid_sig[1]
    mmq_perf_pc_func_sl_thold_2 <= pc_func_sl_thold_2[1]
    mmq_perf_pc_sg_2 <= pc_sg_2[1]
    mmq_perf_lcb_delay_lclkr_dc <= lcb_delay_lclkr_dc[4]
    mmq_perf_lcb_mpw1_dc_b <= lcb_mpw1_dc_b[4]
    mmq_perf_scan_in <= mmq_dbg_scan_out
    mmq_perf_xu_mm_ccr2_notlb_b <= xu_mm_ccr2_notlb_b[10]
    mmq_perf_tlb_tag0_type <= tlb_tag0_type[7..6]
    mmq_perf_mmq_spr_event_mux_ctrls <= mmq_spr_event_mux_ctrls_sig[47..24]
    mmq_perv_func_scan_in <= cat(func_scan_in[9..1], func_scan_in[0])
    abst_scan_out <= mmq_perv_abst_scan_out
    tlb_gen_logic_mmq_tlb_req_ac_func_scan_in <= func_scan_in_int[7]
    tlb_gen_logic_mmq_tlb_req_pc_sg_2 <= pc_sg_2[0]
    tlb_gen_logic_mmq_tlb_req_pc_func_sl_thold_2 <= pc_func_sl_thold_2[0]
    tlb_gen_logic_mmq_tlb_req_pc_func_slp_sl_thold_2 <= pc_func_slp_sl_thold_2[0]
    tlb_gen_logic_mmq_tlb_req_xu_mm_ccr2_notlb_b <= xu_mm_ccr2_notlb_b[9]
    tlb_gen_logic_mmq_tlb_req_mmucr2_act_override <= mmucr2_sig[31]
    tlb_gen_logic_mmq_tlb_ctl_pc_sg_2 <= pc_sg_2[0]
    tlb_gen_logic_mmq_tlb_ctl_pc_func_sl_thold_2 <= pc_func_sl_thold_2[0]
    tlb_gen_logic_mmq_tlb_ctl_pc_func_slp_sl_thold_2 <= pc_func_slp_sl_thold_2[0]
    tlb_gen_logic_mmq_tlb_ctl_ac_func_scan_in <= func_scan_in_int[6]
    tlb_gen_logic_mmq_tlb_ctl_xu_mm_ex2_epn <= xu_mm_ex2_eff_addr_sig[63..12]
    tlb_gen_logic_mmq_tlb_ctl_xu_mm_ccr2_notlb_b <= xu_mm_ccr2_notlb_b[8]
    tlb_gen_logic_mmq_tlb_ctl_xu_ex3_flush <= cat(xu_ex3_flush, tidn)
    tlb_gen_logic_mmq_tlb_ctl_mmucr1_tlbi_msb <= mmucr1_sig[13]
    tlb_gen_logic_mmq_tlb_ctl_mmucr1_tlbwe_binv <= mmucr1_sig[14]
    tlb_gen_logic_mmq_tlb_ctl_mas3_0_usxwr <= mas3_0_usxwr[5..2]
    tlb_gen_logic_mmq_tlb_ctl_mas3_1_usxwr <= mas3_1_usxwr[5..2]
    pte_tag0_lpn <= tlb_gen_logic_mmq_tlb_ctl_pte_tag0_lpn
    tlb_gen_logic_mmq_tlb_cmp_pc_sg_2 <= pc_sg_2[0]
    tlb_gen_logic_mmq_tlb_cmp_pc_func_sl_thold_2 <= pc_func_sl_thold_2[0]
    tlb_gen_logic_mmq_tlb_cmp_pc_func_slp_sl_thold_2 <= pc_func_slp_sl_thold_2[0]
    tlb_gen_logic_mmq_tlb_cmp_ac_func_scan_in <= cat(func_scan_in_int[5], func_scan_in_int[4], mmq_perf_scan_out)
    tlb_gen_logic_mmq_tlb_cmp_xu_mm_ccr2_notlb_b <= xu_mm_ccr2_notlb_b[7]
    tlb_gen_logic_mmq_tlb_cmp_mmucr1 <= mmucr1_sig[21..13]
    tlb_gen_logic_mmq_tlb_cmp_tlb_tag0_type <= tlb_tag0_type[7..6]
    lru_write <= tlb_gen_logic_mmq_tlb_cmp_lru_write
    lru_datain <= tlb_gen_logic_mmq_tlb_cmp_lru_datain
    tlb_gen_logic_mmq_tlb_cmp_tlb_delayed_act <= tlb_delayed_act[24..17]
    tlb_gen_logic_mmq_tlb_lrat_ac_func_scan_in <= func_scan_in_int[3]
    tlb_gen_logic_mmq_tlb_lrat_pc_sg_2 <= pc_sg_2[0]
    tlb_gen_logic_mmq_tlb_lrat_pc_func_sl_thold_2 <= pc_func_sl_thold_2[0]
    tlb_gen_logic_mmq_tlb_lrat_pc_func_slp_sl_thold_2 <= pc_func_slp_sl_thold_2[0]
    tlb_gen_logic_mmq_tlb_lrat_xu_mm_ccr2_notlb_b <= xu_mm_ccr2_notlb_b[6]
    tlb_gen_logic_mmq_tlb_lrat_tlb_delayed_act <= tlb_delayed_act[13..10]
    tlb_gen_logic_mmq_tlb_lrat_mmucr2_act_override <= mmucr2_sig[28]
    tlb_gen_logic_mmq_tlb_lrat_xu_ex3_flush <= cat(xu_ex3_flush, tidn)
    tlb_gen_logic_mmq_tlb_lrat_tlb_tag0_epn <= tlb_tag0_epn[29..0]
    tlb_gen_logic_mmq_tlb_lrat_mas2_0_epn <= mas2_0_epn[29..0]
    tlb_gen_logic_mmq_tlb_lrat_mas3_0_rpnl <= mas3_0_rpnl[20..1]
    tlb_gen_logic_mmq_tlb_lrat_mmucr3_0_x <= mmucr3_0_sig[14]
    tlb_gen_logic_mmq_tlb_lrat_mas2_1_epn <= mas2_1_epn[29..0]
    tlb_gen_logic_mmq_tlb_lrat_mas3_1_rpnl <= mas3_1_rpnl[20..1]
    tlb_gen_logic_mmq_tlb_lrat_mmucr3_1_x <= mmucr3_1_sig[14]
    tlb_gen_logic_mmq_htw_pc_sg_2 <= pc_sg_2[0]
    tlb_gen_logic_mmq_htw_pc_func_sl_thold_2 <= pc_func_sl_thold_2[0]
    tlb_gen_logic_mmq_htw_pc_func_slp_sl_thold_2 <= pc_func_slp_sl_thold_2[0]
    tlb_gen_logic_mmq_htw_ac_func_scan_in <= func_scan_in_int[2..1]
    tlb_gen_logic_mmq_htw_xu_mm_ccr2_notlb_b <= xu_mm_ccr2_notlb_b[5]
    tlb_gen_logic_mmq_htw_mmucr2_act_override <= mmucr2_sig[27]
    tlb_gen_logic_mmq_htw_tlb_delayed_act <= tlb_delayed_act[9..5]
    tlb_gen_instance_tlb_array0_act <= tlb_delayed_act[16]
    tlb_gen_instance_tlb_array0_abst_scan_in <= abst_scan_int_6_6
    tlb_gen_instance_tlb_array0_repr_scan_in <= repr_scan_in_int
    tlb_gen_instance_tlb_array0_time_scan_in <= time_scan_in_int
    tlb_gen_instance_tlb_array0_lcb_sg_1 <= pc_sg_1[1]
    tlb_gen_instance_tlb_array0_lcb_time_sg_0 <= pc_sg_0[1]
    tlb_gen_instance_tlb_array0_lcb_repr_sg_0 <= pc_sg_0[1]
    tlb_gen_instance_tlb_array0_addr_abist <= pc_mm_abist_raddr_0_q[6..0]
    tlb_gen_instance_tlb_array0_pc_bo_select <= pc_mm_bo_select[4]
    tlb_gen_instance_tlb_array0_tri_lcb_mpw1_dc_b <= lcb_mpw1_dc_b[4]
    tlb_gen_instance_tlb_array0_tri_lcb_delay_lclkr_dc <= lcb_delay_lclkr_dc[4]
    tlb_gen_instance_tlb_array0_write_enable <= tlb_write[3]
    tlb_gen_instance_tlb_array1_act <= tlb_delayed_act[16]
    tlb_gen_instance_tlb_array1_abst_scan_in <= tlb_gen_instance_tlb_array0_abst_scan_out
    tlb_gen_instance_tlb_array1_repr_scan_in <= tlb_gen_instance_tlb_array0_repr_scan_out
    tlb_gen_instance_tlb_array1_time_scan_in <= tlb_gen_instance_tlb_array0_time_scan_out
    tlb_gen_instance_tlb_array1_lcb_sg_1 <= pc_sg_1[1]
    tlb_gen_instance_tlb_array1_lcb_time_sg_0 <= pc_sg_0[1]
    tlb_gen_instance_tlb_array1_lcb_repr_sg_0 <= pc_sg_0[1]
    tlb_gen_instance_tlb_array1_addr_abist <= pc_mm_abist_raddr_0_q[6..0]
    tlb_gen_instance_tlb_array1_pc_bo_select <= pc_mm_bo_select[3]
    tlb_gen_instance_tlb_array1_tri_lcb_mpw1_dc_b <= lcb_mpw1_dc_b[4]
    tlb_gen_instance_tlb_array1_tri_lcb_delay_lclkr_dc <= lcb_delay_lclkr_dc[4]
    tlb_gen_instance_tlb_array1_write_enable <= tlb_write[2]
    tlb_gen_instance_tlb_array2_act <= tlb_delayed_act[15]
    tlb_gen_instance_tlb_array2_abst_scan_in <= abst_scan_int_3_3
    tlb_gen_instance_tlb_array2_repr_scan_in <= tlb_gen_instance_tlb_array1_repr_scan_out
    tlb_gen_instance_tlb_array2_time_scan_in <= tlb_gen_instance_tlb_array1_time_scan_out
    tlb_gen_instance_tlb_array2_lcb_sg_1 <= pc_sg_1[0]
    tlb_gen_instance_tlb_array2_lcb_time_sg_0 <= pc_sg_0[0]
    tlb_gen_instance_tlb_array2_lcb_repr_sg_0 <= pc_sg_0[0]
    tlb_gen_instance_tlb_array2_addr_abist <= pc_mm_abist_raddr_0_q[6..0]
    tlb_gen_instance_tlb_array2_pc_bo_select <= pc_mm_bo_select[2]
    tlb_gen_instance_tlb_array2_tri_lcb_mpw1_dc_b <= lcb_mpw1_dc_b[4]
    tlb_gen_instance_tlb_array2_tri_lcb_delay_lclkr_dc <= lcb_delay_lclkr_dc[4]
    tlb_gen_instance_tlb_array2_write_enable <= tlb_write[1]
    tlb_gen_instance_tlb_array3_act <= tlb_delayed_act[15]
    tlb_gen_instance_tlb_array3_abst_scan_in <= tlb_gen_instance_tlb_array2_abst_scan_out
    tlb_gen_instance_tlb_array3_repr_scan_in <= tlb_gen_instance_tlb_array2_repr_scan_out
    tlb_gen_instance_tlb_array3_time_scan_in <= tlb_gen_instance_tlb_array2_time_scan_out
    tlb_gen_instance_tlb_array3_lcb_sg_1 <= pc_sg_1[0]
    tlb_gen_instance_tlb_array3_lcb_time_sg_0 <= pc_sg_0[0]
    tlb_gen_instance_tlb_array3_lcb_repr_sg_0 <= pc_sg_0[0]
    tlb_gen_instance_tlb_array3_addr_abist <= pc_mm_abist_raddr_0_q[6..0]
    tlb_gen_instance_tlb_array3_pc_bo_select <= pc_mm_bo_select[1]
    tlb_gen_instance_tlb_array3_tri_lcb_mpw1_dc_b <= lcb_mpw1_dc_b[4]
    tlb_gen_instance_tlb_array3_tri_lcb_delay_lclkr_dc <= lcb_delay_lclkr_dc[4]
    tlb_gen_instance_tlb_array3_write_enable <= tlb_write[0]
    tlb_gen_instance_lru_array0_rd_act <= tlb_delayed_act[14]
    tlb_gen_instance_lru_array0_wr_act <= tlb_delayed_act[0]
    unused_dc_array_scan <= tlb_gen_instance_lru_array0_func_scan_out
    tlb_gen_instance_lru_array0_lcb_sg_0 <= pc_sg_0[0]
    tlb_gen_instance_lru_array0_lcb_sl_thold_0_b <= pc_func_slp_sl_thold_0_b[0]
    tlb_gen_instance_lru_array0_time_scan_in <= tlb_gen_instance_tlb_array3_time_scan_out
    tlb_gen_instance_lru_array0_abst_scan_in <= tlb_gen_instance_tlb_array3_abst_scan_out
    tlb_gen_instance_lru_array0_repr_scan_in <= tlb_gen_instance_tlb_array3_repr_scan_out
    tlb_gen_instance_lru_array0_abist_wr_adr <= pc_mm_abist_waddr_0_q[6..0]
    tlb_gen_instance_lru_array0_abist_rd0_adr <= pc_mm_abist_raddr_0_q[6..0]
    tlb_gen_instance_lru_array0_pc_bo_select <= pc_mm_bo_select[0]
    tlb_gen_instance_lru_array0_tri_lcb_mpw1_dc_b <= lcb_mpw1_dc_b[4]
    tlb_gen_instance_lru_array0_tri_lcb_delay_lclkr_dc <= lcb_delay_lclkr_dc[4]
    lru_dataout <= tlb_gen_instance_lru_array0_dout
    iu_mm_ierat_mmucr0_we_sig <= cat(iu_mm_ierat_mmucr0_we, tidn)
    iu_mm_ierat_mmucr1_we_sig <= cat(iu_mm_ierat_mmucr1_we, tidn)
    xu_mm_derat_mmucr0_we_sig <= cat(xu_mm_derat_mmucr0_we, tidn)
    xu_mm_derat_mmucr1_we_sig <= cat(xu_mm_derat_mmucr1_we, tidn)
    iu_mm_hold_ack_sig <= cat(iu_mm_hold_ack, tiup)
    iu_mm_bus_snoop_hold_ack_sig <= cat(iu_mm_bus_snoop_hold_ack, tiup)
    xu_mm_msr_gs_sig <= cat(xu_mm_msr_gs, tidn)
    xu_mm_msr_pr_sig <= cat(xu_mm_msr_pr, tidn)
    xu_mm_msr_is_sig <= cat(xu_mm_msr_is, tidn)
    xu_mm_msr_ds_sig <= cat(xu_mm_msr_ds, tidn)
    xu_mm_msr_cm_sig <= cat(xu_mm_msr_cm, tidn)
    xu_mm_spr_epcr_dgtmi_sig <= cat(xu_mm_spr_epcr_dgtmi, tidn)
    xu_mm_spr_epcr_dmiuh_sig <= cat(xu_mm_spr_epcr_dmiuh, tidn)
    xu_rf1_flush_sig <= cat(xu_rf1_flush, tidn)
    xu_ex1_flush_sig <= cat(xu_ex1_flush, tidn)
    xu_ex2_flush_sig <= cat(xu_ex2_flush, tidn)
    xu_ex4_flush_sig <= cat(xu_ex4_flush, tidn)
    xu_ex5_flush_sig <= cat(xu_ex5_flush, tidn)
    xu_mm_rf1_val_sig <= cat(xu_mm_rf1_val, tidn)
    tlb_mas_thdid_dbg_2_2 <= tlb_mas_thdid[0]
    tlb_mas_thdid_dbg_3_3 <= tlb_mas_thdid[1]
    tlb_mas_thdid_dbg <= cat(tlb_mas_thdid_dbg_3_3, tlb_mas_thdid_dbg_2_2, tidn, tidn)
    lrat_mas_thdid_dbg_2_2 <= lrat_mas_thdid[0]
    lrat_mas_thdid_dbg_3_3 <= lrat_mas_thdid[1]
    lrat_mas_thdid_dbg <= cat(lrat_mas_thdid_dbg_3_3, lrat_mas_thdid_dbg_2_2, tidn, tidn)
    xu_mm_msr_gs_perf <= cat(xu_mm_msr_gs, tidn, tidn, tidn)
    xu_mm_msr_pr_perf <= cat(xu_mm_msr_gs, tidn, tidn, tidn)
    xu_ex3_flush_sig <= cat(xu_ex3_flush, tidn, tidn, tidn)
    xu_mm_ex4_flush_sig <= cat(xu_mm_ex4_flush, tidn, tidn, tidn)
    xu_mm_ex5_flush_sig <= cat(xu_mm_ex5_flush, tidn, tidn, tidn)
    lq_mm_perf_dtlb_sig <= cat(lq_mm_perf_dtlb, tidn, tidn, tidn)
    iu_mm_perf_itlb_sig <= cat(iu_mm_perf_itlb, tidn, tidn, tidn)
    xu_mm_derat_thdid_sig <= cat(xu_mm_derat_thdid, tidn, tidn, tidn)
    xu_mm_ierat_flush_sig <= cat(xu_mm_ierat_flush, tidn, tidn, tidn)
    xu_mm_ierat_miss_sig <= cat(xu_mm_ierat_miss, tidn, tidn, tidn)
    iu_mm_ierat_thdid_sig <= cat(iu_mm_ierat_thdid, tidn, tidn, tidn)
    iu_mm_ierat_flush_sig <= cat(iu_mm_ierat_flush, tidn, tidn, tidn)
    func_scan_out_int_0_0 <= sov_1_2_2
    func_scan_out_int_4_4 <= tlb_gen_logic_mmq_tlb_cmp_ac_func_scan_out[1]
    func_scan_out_int_5_5 <= tlb_gen_logic_mmq_tlb_cmp_ac_func_scan_out[2]
    func_scan_out_int_8_8 <= mmq_spr_ac_func_scan_out[0]
    func_scan_out_int_9_9 <= mmq_inval_ac_func_scan_out
    func_scan_out_int <= cat(
      func_scan_out_int_9_9, func_scan_out_int_8_8, tlb_gen_logic_mmq_tlb_req_ac_func_scan_out,
      tlb_gen_logic_mmq_tlb_ctl_ac_func_scan_out, func_scan_out_int_5_5, func_scan_out_int_4_4,
      tlb_gen_logic_mmq_tlb_lrat_ac_func_scan_out, tlb_gen_logic_mmq_htw_ac_func_scan_out,
      func_scan_out_int_0_0
    )
    time_scan_int <= cat(
      time_scan_in_int, tlb_gen_instance_tlb_array0_time_scan_out,
      tlb_gen_instance_tlb_array1_time_scan_out, tlb_gen_instance_tlb_array2_time_scan_out,
      tlb_gen_instance_tlb_array3_time_scan_out, tlb_gen_instance_lru_array0_time_scan_out
    )
    repr_scan_int <= cat(
      repr_scan_in_int, tlb_gen_instance_tlb_array0_repr_scan_out,
      tlb_gen_instance_tlb_array1_repr_scan_out, tlb_gen_instance_tlb_array2_repr_scan_out,
      tlb_gen_instance_tlb_array3_repr_scan_out, tlb_gen_instance_lru_array0_repr_scan_out
    )
    abst_scan_int_3_3 <= abst_scan_in_int[0]
    abst_scan_int_6_6 <= abst_scan_in_int[1]
    abst_scan_int <= cat(
      abst_scan_int_6_6, tlb_gen_instance_tlb_array0_abst_scan_out,
      tlb_gen_instance_tlb_array1_abst_scan_out, abst_scan_int_3_3,
      tlb_gen_instance_tlb_array2_abst_scan_out, tlb_gen_instance_tlb_array3_abst_scan_out,
      tlb_gen_instance_lru_array0_abst_scan_out
    )
    abst_scan_out_int_0_0 <= tlb_gen_instance_lru_array0_abst_scan_out
    abst_scan_out_int_1_1 <= tlb_gen_instance_tlb_array1_abst_scan_out
    abst_scan_out_int <= cat(abst_scan_out_int_1_1, abst_scan_out_int_0_0)
    _unused_dc_0_0_1 = (((mm_xu_ord_n_flush_req_sig[0] | mm_xu_ord_np1_flush_req_sig[0]) | mm_xu_ord_read_done_sig[0]) | mm_xu_ord_write_done_sig[0])
    _unused_dc_0_0_2 = ((((_unused_dc_0_0_1 | mm_xu_lrat_miss_sig[0]) | mm_xu_pt_fault_sig[0]) | mm_xu_hv_priv_sig[0]) | mm_xu_esr_pt_sig[0])
    _unused_dc_0_0_3 = ((((_unused_dc_0_0_2 | mm_xu_esr_data_sig[0]) | mm_xu_esr_epid_sig[0]) | mm_xu_esr_st_sig[0]) | mm_xu_quiesce_sig[0])
    _unused_dc_0_0_4 = (((_unused_dc_0_0_3 | mm_pc_tlb_req_quiesce_sig[0]) | mm_pc_tlb_ctl_quiesce_sig[0]) | mm_pc_htw_quiesce_sig[0])
    _unused_dc_0_0_5 = (((_unused_dc_0_0_4 | mm_pc_inval_quiesce_sig[0]) | mm_xu_local_snoop_reject_sig[0]) | mm_xu_tlb_multihit_err_sig[0])
    _unused_dc_0_0_6 = (((_unused_dc_0_0_5 | mm_xu_tlb_par_err_sig[0]) | mm_xu_lru_par_err_sig[0]) | mm_xu_ex3_flush_req_sig[0])
    _unused_dc_0_0_7 = (((_unused_dc_0_0_6 | mm_iu_hold_req_sig[0]) | mm_iu_hold_done_sig[0]) | mm_iu_bus_snoop_hold_req_sig[0])
    _unused_dc_0_0_8 = (((_unused_dc_0_0_7 | mm_iu_bus_snoop_hold_done_sig[0]) | mm_iu_flush_req_sig[0]) | mm_iu_tlbi_complete_sig[0])
    _unused_dc_0_0_9 = (((_unused_dc_0_0_8 | mm_xu_illeg_instr_sig[0]) | mm_xu_cr0_eq_sig[0]) | mm_xu_cr0_eq_valid_sig[0])
    unused_dc_0_0 <= (_unused_dc_0_0_9 | mm_xu_lsu_req_sig[0])
    unused_dc_1_1 <= reduce_or(cp_mm_except_taken_t1_sig)
    unused_dc_6_2 <= xu_mm_ccr2_notlb_b[4..0]
    unused_dc_28_7 <= tlb_tag0_epn[51..30]
    unused_dc_40_29 <= mmucr1_sig[11..0]
    unused_dc_44_41 <= mmucr1_sig[25..22]
    unused_dc_48_45 <= mmucr1_sig[31..28]
    unused_dc_49_49 <= reduce_or(htw_lsu_thdid[1..0])
    unused_dc_50_50 <= reduce_or(htw_quiesce_sig[1..0])
    unused_dc_51_51 <= reduce_or(tlb_req_quiesce_sig[1..0])
    unused_dc_52_52 <= reduce_or(tlb_delayed_act[2..1])
    _unused_dc_55_55_10 = ((reduce_or(mmq_spr_mm_iu_ierat_pid1) | reduce_or(mmq_spr_mm_iu_ierat_mmucr0_1)) | reduce_or(mmq_spr_mm_xu_derat_pid1))
    unused_dc_55_55 <= (_unused_dc_55_55_10 | reduce_or(mmq_spr_mm_xu_derat_mmucr0_1))
    unused_dc_56_56 <= (reduce_or(mmucr0_0_sig[19..18]) | reduce_or(mmucr0_1_sig[19..18]))
    unused_dc_57_57 <= pc_func_slp_sl_thold_0_b[1]
    unused_dc_60_58 <= pc_mm_abist_waddr_0_q[9..7]
    unused_dc_63_61 <= pc_mm_abist_raddr_0_q[9..7]
    unused_dc <= cat(
      lit(0, width: 1), pc_ary_nsl_thold_0, pc_func_sl_thold_0, pc_func_sl_thold_0_b,
      pc_func_slp_sl_thold_0, g8t_gptr_lcb_act_dis_dc, unused_dc_63_61, unused_dc_60_58,
      unused_dc_57_57, unused_dc_56_56, unused_dc_55_55, lit(0, width: 2), unused_dc_52_52,
      unused_dc_51_51, unused_dc_50_50, unused_dc_49_49, unused_dc_48_45, unused_dc_44_41,
      unused_dc_40_29, unused_dc_28_7, unused_dc_6_2, unused_dc_1_1, unused_dc_0_0
    )
    sov_0_0_0 <= mmq_spr_ac_func_scan_out[1]
    sov_0 <= cat(mmq_inval_ac_func_scan_out, sov_0_0_0)
    mm_iu_ierat_pid_sig <= cat(mmq_spr_mm_iu_ierat_pid0, mmq_spr_mm_iu_ierat_pid1)
    mm_iu_ierat_mmucr0_sig <= cat(mmq_spr_mm_iu_ierat_mmucr0_0, mmq_spr_mm_iu_ierat_mmucr0_1)
    mm_xu_derat_pid_sig <= cat(mmq_spr_mm_xu_derat_pid0, mmq_spr_mm_xu_derat_pid1)
    mm_xu_derat_mmucr0_sig <= cat(mmq_spr_mm_xu_derat_mmucr0_0, mmq_spr_mm_xu_derat_mmucr0_1)
    sov_1_2_2 <= tlb_gen_logic_mmq_tlb_cmp_ac_func_scan_out[0]
    sov_1 <= cat(sov_1_2_2, mmq_perf_scan_out, mmq_dbg_scan_out)
    func_scan_out_0_0 <= mmq_perv_func_scan_out[0]
    func_scan_out_9_1 <= mmq_perv_func_scan_out[9..1]
    func_scan_out <= cat(func_scan_out_9_1, func_scan_out_0_0)
    mm_pc_bo_fail <= cat(
      tlb_gen_instance_tlb_array0_bo_pc_failout, tlb_gen_instance_tlb_array1_bo_pc_failout,
      tlb_gen_instance_tlb_array2_bo_pc_failout, tlb_gen_instance_tlb_array3_bo_pc_failout,
      tlb_gen_instance_lru_array0_bo_pc_failout
    )
    mm_pc_bo_diagout <= cat(
      tlb_gen_instance_tlb_array0_bo_pc_diagloop, tlb_gen_instance_tlb_array1_bo_pc_diagloop,
      tlb_gen_instance_tlb_array2_bo_pc_diagloop, tlb_gen_instance_tlb_array3_bo_pc_diagloop,
      tlb_gen_instance_lru_array0_bo_pc_diagloop
    )
    tlb_dataout <= cat(
      tlb_gen_instance_tlb_array0_data_out, tlb_gen_instance_tlb_array1_data_out,
      tlb_gen_instance_tlb_array2_data_out, tlb_gen_instance_tlb_array3_data_out
    )
  end
end
