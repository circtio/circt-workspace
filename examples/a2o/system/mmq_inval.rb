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
# // VHDL 1076 Macro Expander C version 07/11/00
# // job was run on Tue Apr 19 13:45:22 2011
#
# //INCLUDES : FILE mmu_config.cfg
# //********************************************************************
# //* TITLE: Memory Management Unit Invalidate Control Logic
# //*********************************************************************

# dev/verilog/work/mmq_inval.v:47 (fixed configuration)
class MmqInval < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_inval"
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
  input :ac_func_scan_in
  output :ac_func_scan_out
  input :pc_sg_2
  input :pc_func_sl_thold_2
  input :pc_func_slp_sl_thold_2
  input :pc_func_slp_nsl_thold_2
  input :pc_fce_2
  input :mmucr2_act_override
  input :xu_mm_ccr2_notlb
  output :xu_mm_ccr2_notlb_b, width: 12
  output :mm_iu_ierat_snoop_coming
  output :mm_iu_ierat_snoop_val
  output :mm_iu_ierat_snoop_attr, width: 26
  output :mm_iu_ierat_snoop_vpn, width: 52
  input :iu_mm_ierat_snoop_ack
  output :mm_xu_derat_snoop_coming
  output :mm_xu_derat_snoop_val
  output :mm_xu_derat_snoop_attr, width: 26
  output :mm_xu_derat_snoop_vpn, width: 52
  input :xu_mm_derat_snoop_ack
  output :tlb_snoop_coming
  output :tlb_snoop_val
  output :tlb_snoop_attr, width: 35
  output :tlb_snoop_vpn, width: 52
  input :tlb_snoop_ack
  input :an_ac_back_inv
  input :an_ac_back_inv_target
  input :an_ac_back_inv_local
  input :an_ac_back_inv_lbit
  input :an_ac_back_inv_gs
  input :an_ac_back_inv_ind
  input :an_ac_back_inv_addr, width: 42
  input :an_ac_back_inv_lpar_id, width: 8
  input :ac_an_power_managed
  output :ac_an_back_inv_reject
  input :lpidr, width: 8
  input :mas5_0_sgs
  input :mas5_0_slpid, width: 8
  input :mas6_0_spid, width: 14
  input :mas6_0_isize, width: 4
  input :mas6_0_sind
  input :mas6_0_sas
  input :mmucr0_0, width: 18
  input :mas5_1_sgs
  input :mas5_1_slpid, width: 8
  input :mas6_1_spid, width: 14
  input :mas6_1_isize, width: 4
  input :mas6_1_sind
  input :mas6_1_sas
  input :mmucr0_1, width: 18
  input :mmucr1, width: 8
  input :mmucr1_csinv, width: 2
  input :mmucsr0_tlb0fi
  output :mmq_inval_tlb0fi_done
  input :xu_mm_rf1_val, width: 2
  input :xu_mm_rf1_is_tlbivax
  input :xu_mm_rf1_is_tlbilx
  input :xu_mm_rf1_is_erativax
  input :xu_mm_rf1_is_eratilx
  input :xu_mm_ex1_rs_is, width: 9
  input :xu_mm_ex1_is_isync
  input :xu_mm_ex1_is_csync
  input :xu_mm_ex2_eff_addr, width: 64
  input :xu_mm_rf1_t, width: 3
  input :xu_mm_rf1_itag, width: 7
  input :xu_mm_msr_gs, width: 2
  input :xu_mm_msr_pr, width: 2
  input :xu_mm_spr_epcr_dgtmi, width: 2
  output :xu_mm_epcr_dgtmi, width: 2
  input :xu_rf1_flush, width: 2
  input :xu_ex1_flush, width: 2
  input :xu_ex2_flush, width: 2
  input :xu_ex3_flush, width: 2
  input :xu_ex4_flush, width: 2
  input :xu_ex5_flush, width: 2
  input :xu_mm_lmq_stq_empty
  input :iu_mm_lmq_empty
  input :tlb_ctl_barrier_done, width: 2
  input :tlb_ctl_ex2_flush_req, width: 2
  input :tlb_ctl_ex2_illeg_instr, width: 2
  input :tlb_ctl_ex6_illeg_instr, width: 2
  input :tlb_ctl_ex2_itag, width: 7
  input :tlb_ctl_ord_type, width: 3
  input :tlb_tag4_itag, width: 7
  input :tlb_tag5_except, width: 2
  input :tlb_ctl_quiesce, width: 2
  input :tlb_req_quiesce, width: 2
  output :mm_xu_quiesce, width: 2
  output :mm_pc_tlb_req_quiesce, width: 2
  output :mm_pc_tlb_ctl_quiesce, width: 2
  output :mm_pc_htw_quiesce, width: 2
  output :mm_pc_inval_quiesce, width: 2
  output :mm_xu_ex3_flush_req, width: 2
  output :mm_xu_illeg_instr, width: 2
  output :mm_xu_local_snoop_reject, width: 2
  input :iu_mm_hold_ack, width: 2
  output :mm_iu_hold_req, width: 2
  output :mm_iu_hold_done, width: 2
  output :mm_iu_flush_req, width: 2
  input :iu_mm_bus_snoop_hold_ack, width: 2
  output :mm_iu_bus_snoop_hold_req, width: 2
  output :mm_iu_bus_snoop_hold_done, width: 2
  output :mm_iu_tlbi_complete, width: 2
  output :mm_xu_ord_n_flush_req, width: 2
  output :mm_xu_ord_np1_flush_req, width: 2
  output :mm_xu_ord_read_done, width: 2
  output :mm_xu_ord_write_done, width: 2
  output :mm_xu_itag, width: 7
  output :mm_xu_ord_n_flush_req_ored
  output :mm_xu_ord_np1_flush_req_ored
  output :mm_xu_ord_read_done_ored
  output :mm_xu_ord_write_done_ored
  output :mm_xu_illeg_instr_ored
  output :mm_pc_local_snoop_reject_ored
  output :inval_perf_tlbilx
  output :inval_perf_tlbivax
  output :inval_perf_tlbivax_snoop
  output :inval_perf_tlb_flush
  input :htw_lsu_req_valid
  input :htw_lsu_thdid, width: 2
  input :htw_lsu_ttype, width: 2
  input :htw_lsu_wimge, width: 5
  input :htw_lsu_u, width: 4
  input :htw_lsu_addr, width: 42
  output :htw_lsu_req_taken
  input :htw_quiesce, width: 2
  input :tlbwe_back_inv_valid
  input :tlbwe_back_inv_thdid, width: 2
  input :tlbwe_back_inv_addr, width: 52
  input :tlbwe_back_inv_attr, width: 35
  input :tlb_tag5_write
  output :tlbwe_back_inv_pending
  output :mm_xu_lsu_req, width: 2
  output :mm_xu_lsu_ttype, width: 2
  output :mm_xu_lsu_wimge, width: 5
  output :mm_xu_lsu_u, width: 4
  output :mm_xu_lsu_addr, width: 42
  output :mm_xu_lsu_lpid, width: 8
  output :mm_xu_lsu_gs
  output :mm_xu_lsu_ind
  output :mm_xu_lsu_lbit
  input :xu_mm_lsu_token
  output :inval_dbg_seq_q, width: 5
  output :inval_dbg_seq_idle
  output :inval_dbg_seq_snoop_inprogress
  output :inval_dbg_seq_snoop_done
  output :inval_dbg_seq_local_done
  output :inval_dbg_seq_tlb0fi_done
  output :inval_dbg_seq_tlbwe_snoop_done
  output :inval_dbg_ex6_valid
  output :inval_dbg_ex6_thdid, width: 2
  output :inval_dbg_ex6_ttype, width: 3
  output :inval_dbg_snoop_forme
  output :inval_dbg_snoop_local_reject
  output :inval_dbg_an_ac_back_inv_q, width: 7
  output :inval_dbg_an_ac_back_inv_lpar_id_q, width: 8
  output :inval_dbg_an_ac_back_inv_addr_q, width: 42
  output :inval_dbg_snoop_valid_q, width: 3
  output :inval_dbg_snoop_ack_q, width: 3
  output :inval_dbg_snoop_attr_q, width: 35
  output :inval_dbg_snoop_attr_tlb_spec_q, width: 2
  output :inval_dbg_snoop_vpn_q, width: 35
  output :inval_dbg_lsu_tokens_q, width: 2

  wire :ex1_valid_d, width: 2
  wire :ex1_valid_q, width: 2
  wire :ex1_ttype_d, width: 4
  wire :ex1_ttype_q, width: 4
  wire :ex1_state_d, width: 2
  wire :ex1_state_q, width: 2
  wire :ex1_t_d, width: 3
  wire :ex1_t_q, width: 3
  wire :ex2_valid_d, width: 2
  wire :ex2_valid_q, width: 2
  wire :ex2_ttype_d, width: 6
  wire :ex2_ttype_q, width: 6
  wire :ex2_rs_is_d, width: 9
  wire :ex2_rs_is_q, width: 9
  wire :ex2_state_d, width: 2
  wire :ex2_state_q, width: 2
  wire :ex2_t_d, width: 3
  wire :ex2_t_q, width: 3
  wire :ex3_ea_d, width: 64
  wire :ex3_ea_q, width: 64
  wire :ex3_valid_d, width: 2
  wire :ex3_valid_q, width: 2
  wire :ex3_ttype_d, width: 6
  wire :ex3_ttype_q, width: 6
  wire :ex3_rs_is_d, width: 9
  wire :ex3_rs_is_q, width: 9
  wire :ex3_state_d, width: 2
  wire :ex3_state_q, width: 2
  wire :ex3_t_d, width: 3
  wire :ex3_t_q, width: 3
  wire :ex3_flush_req_d, width: 2
  wire :ex3_flush_req_q, width: 2
  wire :ex4_valid_d, width: 2
  wire :ex4_valid_q, width: 2
  wire :ex4_ttype_d, width: 6
  wire :ex4_ttype_q, width: 6
  wire :ex4_rs_is_d, width: 9
  wire :ex4_rs_is_q, width: 9
  wire :ex4_state_d, width: 2
  wire :ex4_state_q, width: 2
  wire :ex4_t_d, width: 3
  wire :ex4_t_q, width: 3
  wire :ex5_valid_d, width: 2
  wire :ex5_valid_q, width: 2
  wire :ex5_ttype_d, width: 6
  wire :ex5_ttype_q, width: 6
  wire :ex5_rs_is_d, width: 9
  wire :ex5_rs_is_q, width: 9
  wire :ex5_state_d, width: 2
  wire :ex5_state_q, width: 2
  wire :ex5_t_d, width: 3
  wire :ex5_t_q, width: 3
  wire :ex6_valid_d, width: 2
  wire :ex6_valid_q, width: 2
  wire :ex6_ttype_d, width: 6
  wire :ex6_ttype_q, width: 6
  wire :ex6_isel_d, width: 3
  wire :ex6_isel_q, width: 3
  wire :ex6_size_d, width: 4
  wire :ex6_size_q, width: 4
  wire :ex6_gs_d
  wire :ex6_gs_q
  wire :ex6_ts_d
  wire :ex6_ts_q
  wire :ex6_ind_d
  wire :ex6_ind_q
  wire :ex6_pid_d, width: 14
  wire :ex6_pid_q, width: 14
  wire :ex6_lpid_d, width: 8
  wire :ex6_lpid_q, width: 8
  wire :ex1_itag_d, width: 7
  wire :ex1_itag_q, width: 7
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
  wire :mm_xu_itag_d, width: 7
  wire :mm_xu_itag_q, width: 7
  wire :ord_read_done_d, width: 2
  wire :ord_read_done_q, width: 2
  wire :ord_write_done_d, width: 2
  wire :ord_write_done_q, width: 2
  wire :ord_np1_flush_d, width: 2
  wire :ord_np1_flush_q, width: 2
  wire :inv_seq_d, width: 6
  wire :inv_seq_q, width: 6
  wire :hold_req_d, width: 2
  wire :hold_req_q, width: 2
  wire :hold_ack_d, width: 2
  wire :hold_ack_q, width: 2
  wire :hold_done_d, width: 2
  wire :hold_done_q, width: 2
  wire :local_barrier_d, width: 2
  wire :local_barrier_q, width: 2
  wire :global_barrier_d, width: 2
  wire :global_barrier_q, width: 2
  wire :ex3_illeg_instr_d, width: 2
  wire :ex3_illeg_instr_q, width: 2
  wire :ex3_ivax_lpid_reject_d, width: 2
  wire :ex3_ivax_lpid_reject_q, width: 2
  wire :ex4_ivax_lpid_reject_d, width: 2
  wire :ex4_ivax_lpid_reject_q, width: 2
  wire :bus_snoop_seq_d, width: 2
  wire :bus_snoop_seq_q, width: 2
  wire :bus_snoop_hold_req_d, width: 2
  wire :bus_snoop_hold_req_q, width: 2
  wire :bus_snoop_hold_ack_d, width: 2
  wire :bus_snoop_hold_ack_q, width: 2
  wire :bus_snoop_hold_done_d, width: 2
  wire :bus_snoop_hold_done_q, width: 2
  wire :tlbi_complete_d, width: 2
  wire :tlbi_complete_q, width: 2
  wire :iu_flush_req_d, width: 2
  wire :iu_flush_req_q, width: 2
  wire :ex4_illeg_instr_d, width: 2
  wire :ex4_illeg_instr_q, width: 2
  wire :ex5_illeg_instr_d, width: 2
  wire :ex5_illeg_instr_q, width: 2
  wire :ex6_illeg_instr_d, width: 2
  wire :ex6_illeg_instr_q, width: 2
  wire :ex7_illeg_instr_d, width: 2
  wire :ex7_illeg_instr_q, width: 2
  wire :local_snoop_reject_ored
  wire :local_snoop_reject_d, width: 2
  wire :local_snoop_reject_q, width: 2
  wire :inv_seq_inprogress_d, width: 6
  wire :inv_seq_inprogress_q, width: 6
  wire :snoop_valid_d, width: 3
  wire :snoop_valid_q, width: 3
  wire :snoop_attr_d, width: 35
  wire :snoop_attr_q, width: 35
  wire :snoop_vpn_d, width: 52
  wire :snoop_vpn_q, width: 52
  wire :snoop_attr_clone_d, width: 26
  wire :snoop_attr_clone_q, width: 26
  wire :snoop_attr_tlb_spec_d, width: 2
  wire :snoop_attr_tlb_spec_q, width: 2
  wire :snoop_vpn_clone_d, width: 52
  wire :snoop_vpn_clone_q, width: 52
  wire :snoop_ack_d, width: 3
  wire :snoop_ack_q, width: 3
  wire :snoop_coming_d, width: 5
  wire :snoop_coming_q, width: 5
  wire :an_ac_back_inv_d, width: 9
  wire :an_ac_back_inv_q, width: 9
  wire :an_ac_back_inv_addr_d, width: 42
  wire :an_ac_back_inv_addr_q, width: 42
  wire :an_ac_back_inv_lpar_id_d, width: 8
  wire :an_ac_back_inv_lpar_id_q, width: 8
  wire :lsu_tokens_d, width: 2
  wire :lsu_tokens_q, width: 2
  wire :lsu_req_d, width: 2
  wire :lsu_req_q, width: 2
  wire :lsu_ttype_d, width: 2
  wire :lsu_ttype_q, width: 2
  wire :lsu_ubits_d, width: 4
  wire :lsu_ubits_q, width: 4
  wire :lsu_wimge_d, width: 5
  wire :lsu_wimge_q, width: 5
  wire :lsu_addr_d, width: 42
  wire :lsu_addr_q, width: 42
  wire :lsu_lpid_d, width: 8
  wire :lsu_lpid_q, width: 8
  wire :lsu_ind_d
  wire :lsu_ind_q
  wire :lsu_gs_d
  wire :lsu_gs_q
  wire :lsu_lbit_d
  wire :lsu_lbit_q
  wire :xu_mm_ccr2_notlb_d, width: 13
  wire :xu_mm_ccr2_notlb_q, width: 13
  wire :xu_mm_epcr_dgtmi_q, width: 2
  wire :lpidr_q, width: 8
  wire :mmucr1_q, width: 8
  wire :mmucr1_csinv_q, width: 2
  wire :spare_q, width: 16
  wire :power_managed_d, width: 4
  wire :power_managed_q, width: 4
  wire :cswitch_q, width: 4
  wire :mm_xu_quiesce_d, width: 2
  wire :mm_xu_quiesce_q, width: 2
  wire :inval_quiesce_b, width: 2
  wire :mm_pc_quiesce_d, width: 8
  wire :mm_pc_quiesce_q, width: 8
  wire :inv_seq_local_done
  wire :inv_seq_snoop_done
  wire :inv_seq_hold_req, width: 2
  wire :inv_seq_hold_done, width: 2
  wire :inv_seq_tlbi_load
  wire :inv_seq_tlbi_complete
  wire :inv_seq_tlb_snoop_val
  wire :inv_seq_htw_load
  wire :inv_seq_ierat_snoop_val
  wire :inv_seq_derat_snoop_val
  wire :inv_seq_snoop_inprogress
  wire :inv_seq_snoop_inprogress_q, width: 2
  wire :inv_seq_local_inprogress
  wire :inv_seq_local_barrier_set
  wire :inv_seq_global_barrier_set
  wire :inv_seq_local_barrier_done
  wire :inv_seq_global_barrier_done
  wire :inv_seq_idle
  wire :bus_snoop_seq_idle
  wire :bus_snoop_seq_hold_req
  wire :bus_snoop_seq_ready
  wire :bus_snoop_seq_done
  wire :inval_snoop_forme
  wire :inval_snoop_local_reject
  wire :ex6_size_large
  wire :inv_seq_tlb0fi_inprogress
  wire :inv_seq_tlb0fi_inprogress_q, width: 2
  wire :inv_seq_tlb0fi_done
  wire :ex3_ea_hold
  wire :htw_lsu_req_taken_sig
  wire :inv_seq_tlbwe_inprogress
  wire :inv_seq_tlbwe_inprogress_q, width: 2
  wire :inv_seq_tlbwe_snoop_done
  wire :tlbwe_back_inv_tid_nz
  wire :tlbwe_back_inv_d, width: 4
  wire :tlbwe_back_inv_q, width: 4
  wire :tlbwe_back_inv_addr_d, width: 52
  wire :tlbwe_back_inv_addr_q, width: 52
  wire :tlbwe_back_inv_attr_d, width: 35
  wire :tlbwe_back_inv_attr_q, width: 35
  wire :back_inv_tid_nz
  wire :ex6_tid_nz
  wire :ex2_rs_pgsize_not_supp
  wire :mas6_isize_not_supp, width: 2
  wire :mas5_slpid_neq_lpidr, width: 2
  wire :ex2_hv_state
  wire :ex2_priv_state
  wire :ex2_dgtmi_state
  wire :ex5_hv_state
  wire :ex5_priv_state
  wire :ex5_dgtmi_state
  wire :unused_dc, width: 17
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
  wire :pc_func_slp_nsl_thold_1
  wire :pc_func_slp_nsl_thold_0
  wire :pc_func_slp_nsl_thold_0_b
  wire :pc_func_sl_force
  wire :pc_func_slp_sl_force
  wire :pc_func_slp_nsl_force
  wire :siv, width: 753
  wire :sov, width: 753
  wire :tidn
  wire :tiup
  wire :ex1_valid_latch_delay_lclkr
  wire :ex1_valid_latch_mpw1_b
  wire :ex1_valid_latch_scin, width: 2
  wire :ex1_valid_latch_scout, width: 2
  wire :ex1_ttype_latch_delay_lclkr
  wire :ex1_ttype_latch_mpw1_b
  wire :ex1_ttype_latch_scin, width: 4
  wire :ex1_ttype_latch_scout, width: 4
  wire :ex1_state_latch_delay_lclkr
  wire :ex1_state_latch_mpw1_b
  wire :ex1_state_latch_scin, width: 2
  wire :ex1_state_latch_scout, width: 2
  wire :ex1_state_latch_dout, width: 2
  wire :ex1_t_latch_delay_lclkr
  wire :ex1_t_latch_mpw1_b
  wire :ex1_t_latch_scin, width: 3
  wire :ex1_t_latch_scout, width: 3
  wire :ex1_t_latch_dout, width: 3
  wire :ex1_itag_latch_delay_lclkr
  wire :ex1_itag_latch_mpw1_b
  wire :ex1_itag_latch_scin, width: 7
  wire :ex1_itag_latch_scout, width: 7
  wire :ex2_valid_latch_delay_lclkr
  wire :ex2_valid_latch_mpw1_b
  wire :ex2_valid_latch_scin, width: 2
  wire :ex2_valid_latch_scout, width: 2
  wire :ex2_ttype_latch_delay_lclkr
  wire :ex2_ttype_latch_mpw1_b
  wire :ex2_ttype_latch_scin, width: 6
  wire :ex2_ttype_latch_scout, width: 6
  wire :ex2_ttype_latch_dout, width: 6
  wire :ex2_rs_is_latch_delay_lclkr
  wire :ex2_rs_is_latch_mpw1_b
  wire :ex2_rs_is_latch_scin, width: 9
  wire :ex2_rs_is_latch_scout, width: 9
  wire :ex2_rs_is_latch_dout, width: 9
  wire :ex2_state_latch_delay_lclkr
  wire :ex2_state_latch_mpw1_b
  wire :ex2_state_latch_scin, width: 2
  wire :ex2_state_latch_scout, width: 2
  wire :ex2_state_latch_dout, width: 2
  wire :ex2_t_latch_delay_lclkr
  wire :ex2_t_latch_mpw1_b
  wire :ex2_t_latch_scin, width: 3
  wire :ex2_t_latch_scout, width: 3
  wire :ex2_t_latch_dout, width: 3
  wire :ex2_itag_latch_delay_lclkr
  wire :ex2_itag_latch_mpw1_b
  wire :ex2_itag_latch_scin, width: 7
  wire :ex2_itag_latch_scout, width: 7
  wire :ex3_valid_latch_delay_lclkr
  wire :ex3_valid_latch_mpw1_b
  wire :ex3_valid_latch_scin, width: 2
  wire :ex3_valid_latch_scout, width: 2
  wire :ex3_ttype_latch_delay_lclkr
  wire :ex3_ttype_latch_mpw1_b
  wire :ex3_ttype_latch_scin, width: 6
  wire :ex3_ttype_latch_scout, width: 6
  wire :ex3_ttype_latch_dout, width: 6
  wire :ex3_rs_is_latch_delay_lclkr
  wire :ex3_rs_is_latch_mpw1_b
  wire :ex3_rs_is_latch_scin, width: 9
  wire :ex3_rs_is_latch_scout, width: 9
  wire :ex3_rs_is_latch_dout, width: 9
  wire :ex3_state_latch_delay_lclkr
  wire :ex3_state_latch_mpw1_b
  wire :ex3_state_latch_scin, width: 2
  wire :ex3_state_latch_scout, width: 2
  wire :ex3_state_latch_dout, width: 2
  wire :ex3_t_latch_delay_lclkr
  wire :ex3_t_latch_mpw1_b
  wire :ex3_t_latch_scin, width: 3
  wire :ex3_t_latch_scout, width: 3
  wire :ex3_t_latch_dout, width: 3
  wire :ex3_flush_req_latch_delay_lclkr
  wire :ex3_flush_req_latch_mpw1_b
  wire :ex3_flush_req_latch_scin, width: 2
  wire :ex3_flush_req_latch_scout, width: 2
  wire :ex3_ea_latch_delay_lclkr
  wire :ex3_ea_latch_mpw1_b
  wire :ex3_ea_latch_scin, width: 64
  wire :ex3_ea_latch_scout, width: 64
  wire :ex3_ea_latch_dout, width: 64
  wire :ex3_itag_latch_delay_lclkr
  wire :ex3_itag_latch_mpw1_b
  wire :ex3_itag_latch_scin, width: 7
  wire :ex3_itag_latch_scout, width: 7
  wire :ex4_valid_latch_delay_lclkr
  wire :ex4_valid_latch_mpw1_b
  wire :ex4_valid_latch_scin, width: 2
  wire :ex4_valid_latch_scout, width: 2
  wire :ex4_ttype_latch_delay_lclkr
  wire :ex4_ttype_latch_mpw1_b
  wire :ex4_ttype_latch_scin, width: 6
  wire :ex4_ttype_latch_scout, width: 6
  wire :ex4_ttype_latch_dout, width: 6
  wire :ex4_rs_is_latch_delay_lclkr
  wire :ex4_rs_is_latch_mpw1_b
  wire :ex4_rs_is_latch_scin, width: 9
  wire :ex4_rs_is_latch_scout, width: 9
  wire :ex4_rs_is_latch_dout, width: 9
  wire :ex4_state_latch_delay_lclkr
  wire :ex4_state_latch_mpw1_b
  wire :ex4_state_latch_scin, width: 2
  wire :ex4_state_latch_scout, width: 2
  wire :ex4_state_latch_dout, width: 2
  wire :ex4_t_latch_delay_lclkr
  wire :ex4_t_latch_mpw1_b
  wire :ex4_t_latch_scin, width: 3
  wire :ex4_t_latch_scout, width: 3
  wire :ex4_t_latch_dout, width: 3
  wire :ex4_itag_latch_delay_lclkr
  wire :ex4_itag_latch_mpw1_b
  wire :ex4_itag_latch_scin, width: 7
  wire :ex4_itag_latch_scout, width: 7
  wire :ex5_valid_latch_delay_lclkr
  wire :ex5_valid_latch_mpw1_b
  wire :ex5_valid_latch_scin, width: 2
  wire :ex5_valid_latch_scout, width: 2
  wire :ex5_ttype_latch_delay_lclkr
  wire :ex5_ttype_latch_mpw1_b
  wire :ex5_ttype_latch_scin, width: 6
  wire :ex5_ttype_latch_scout, width: 6
  wire :ex5_ttype_latch_dout, width: 6
  wire :ex5_rs_is_latch_delay_lclkr
  wire :ex5_rs_is_latch_mpw1_b
  wire :ex5_rs_is_latch_scin, width: 9
  wire :ex5_rs_is_latch_scout, width: 9
  wire :ex5_rs_is_latch_dout, width: 9
  wire :ex5_state_latch_delay_lclkr
  wire :ex5_state_latch_mpw1_b
  wire :ex5_state_latch_scin, width: 2
  wire :ex5_state_latch_scout, width: 2
  wire :ex5_state_latch_dout, width: 2
  wire :ex5_t_latch_delay_lclkr
  wire :ex5_t_latch_mpw1_b
  wire :ex5_t_latch_scin, width: 3
  wire :ex5_t_latch_scout, width: 3
  wire :ex5_t_latch_dout, width: 3
  wire :ex5_itag_latch_delay_lclkr
  wire :ex5_itag_latch_mpw1_b
  wire :ex5_itag_latch_scin, width: 7
  wire :ex5_itag_latch_scout, width: 7
  wire :ex6_valid_latch_delay_lclkr
  wire :ex6_valid_latch_mpw1_b
  wire :ex6_valid_latch_scin, width: 2
  wire :ex6_valid_latch_scout, width: 2
  wire :ex6_ttype_latch_delay_lclkr
  wire :ex6_ttype_latch_mpw1_b
  wire :ex6_ttype_latch_scin, width: 6
  wire :ex6_ttype_latch_scout, width: 6
  wire :ex6_ttype_latch_dout, width: 6
  wire :ex6_isel_latch_delay_lclkr
  wire :ex6_isel_latch_mpw1_b
  wire :ex6_isel_latch_scin, width: 3
  wire :ex6_isel_latch_scout, width: 3
  wire :ex6_isel_latch_dout, width: 3
  wire :ex6_size_latch_delay_lclkr
  wire :ex6_size_latch_mpw1_b
  wire :ex6_size_latch_scin, width: 4
  wire :ex6_size_latch_scout, width: 4
  wire :ex6_size_latch_dout, width: 4
  wire :ex6_gs_latch_delay_lclkr
  wire :ex6_gs_latch_mpw1_b
  wire :ex6_gs_latch_scin
  wire :ex6_gs_latch_scout
  wire :ex6_ts_latch_delay_lclkr
  wire :ex6_ts_latch_mpw1_b
  wire :ex6_ts_latch_scin
  wire :ex6_ts_latch_scout
  wire :ex6_ind_latch_delay_lclkr
  wire :ex6_ind_latch_mpw1_b
  wire :ex6_ind_latch_scin
  wire :ex6_ind_latch_scout
  wire :ex6_pid_latch_delay_lclkr
  wire :ex6_pid_latch_mpw1_b
  wire :ex6_pid_latch_scin, width: 14
  wire :ex6_pid_latch_scout, width: 14
  wire :ex6_pid_latch_dout, width: 14
  wire :ex6_lpid_latch_delay_lclkr
  wire :ex6_lpid_latch_mpw1_b
  wire :ex6_lpid_latch_scin, width: 8
  wire :ex6_lpid_latch_scout, width: 8
  wire :ex6_lpid_latch_dout, width: 8
  wire :ex6_itag_latch_delay_lclkr
  wire :ex6_itag_latch_mpw1_b
  wire :ex6_itag_latch_scin, width: 7
  wire :ex6_itag_latch_scout, width: 7
  wire :mm_xu_itag_latch_delay_lclkr
  wire :mm_xu_itag_latch_mpw1_b
  wire :mm_xu_itag_latch_scin, width: 7
  wire :mm_xu_itag_latch_scout, width: 7
  wire :ord_np1_flush_latch_delay_lclkr
  wire :ord_np1_flush_latch_mpw1_b
  wire :ord_np1_flush_latch_scin, width: 2
  wire :ord_np1_flush_latch_scout, width: 2
  wire :ord_read_done_latch_delay_lclkr
  wire :ord_read_done_latch_mpw1_b
  wire :ord_read_done_latch_scin, width: 2
  wire :ord_read_done_latch_scout, width: 2
  wire :ord_write_done_latch_delay_lclkr
  wire :ord_write_done_latch_mpw1_b
  wire :ord_write_done_latch_scin, width: 2
  wire :ord_write_done_latch_scout, width: 2
  wire :inv_seq_latch_delay_lclkr
  wire :inv_seq_latch_mpw1_b
  wire :inv_seq_latch_scin, width: 6
  wire :inv_seq_latch_scout, width: 6
  wire :inv_seq_latch_dout, width: 6
  wire :hold_req_latch_delay_lclkr
  wire :hold_req_latch_mpw1_b
  wire :hold_req_latch_scin, width: 2
  wire :hold_req_latch_scout, width: 2
  wire :hold_ack_latch_delay_lclkr
  wire :hold_ack_latch_mpw1_b
  wire :hold_ack_latch_scin, width: 2
  wire :hold_ack_latch_scout, width: 2
  wire :hold_done_latch_delay_lclkr
  wire :hold_done_latch_mpw1_b
  wire :hold_done_latch_scin, width: 2
  wire :hold_done_latch_scout, width: 2
  wire :iu_flush_req_latch_delay_lclkr
  wire :iu_flush_req_latch_mpw1_b
  wire :iu_flush_req_latch_scin, width: 2
  wire :iu_flush_req_latch_scout, width: 2
  wire :bus_snoop_seq_latch_delay_lclkr
  wire :bus_snoop_seq_latch_mpw1_b
  wire :bus_snoop_seq_latch_scin, width: 2
  wire :bus_snoop_seq_latch_scout, width: 2
  wire :bus_snoop_hold_req_latch_delay_lclkr
  wire :bus_snoop_hold_req_latch_mpw1_b
  wire :bus_snoop_hold_req_latch_scin, width: 2
  wire :bus_snoop_hold_req_latch_scout, width: 2
  wire :bus_snoop_hold_ack_latch_delay_lclkr
  wire :bus_snoop_hold_ack_latch_mpw1_b
  wire :bus_snoop_hold_ack_latch_scin, width: 2
  wire :bus_snoop_hold_ack_latch_scout, width: 2
  wire :bus_snoop_hold_done_latch_delay_lclkr
  wire :bus_snoop_hold_done_latch_mpw1_b
  wire :bus_snoop_hold_done_latch_scin, width: 2
  wire :bus_snoop_hold_done_latch_scout, width: 2
  wire :tlbi_complete_latch_delay_lclkr
  wire :tlbi_complete_latch_mpw1_b
  wire :tlbi_complete_latch_scin, width: 2
  wire :tlbi_complete_latch_scout, width: 2
  wire :local_barrier_latch_delay_lclkr
  wire :local_barrier_latch_mpw1_b
  wire :local_barrier_latch_scin, width: 2
  wire :local_barrier_latch_scout, width: 2
  wire :global_barrier_latch_delay_lclkr
  wire :global_barrier_latch_mpw1_b
  wire :global_barrier_latch_scin, width: 2
  wire :global_barrier_latch_scout, width: 2
  wire :ex3_illeg_instr_latch_delay_lclkr
  wire :ex3_illeg_instr_latch_mpw1_b
  wire :ex3_illeg_instr_latch_scin, width: 2
  wire :ex3_illeg_instr_latch_scout, width: 2
  wire :ex4_illeg_instr_latch_delay_lclkr
  wire :ex4_illeg_instr_latch_mpw1_b
  wire :ex4_illeg_instr_latch_scin, width: 2
  wire :ex4_illeg_instr_latch_scout, width: 2
  wire :ex5_illeg_instr_latch_delay_lclkr
  wire :ex5_illeg_instr_latch_mpw1_b
  wire :ex5_illeg_instr_latch_scin, width: 2
  wire :ex5_illeg_instr_latch_scout, width: 2
  wire :ex6_illeg_instr_latch_delay_lclkr
  wire :ex6_illeg_instr_latch_mpw1_b
  wire :ex6_illeg_instr_latch_scin, width: 2
  wire :ex6_illeg_instr_latch_scout, width: 2
  wire :ex7_illeg_instr_latch_delay_lclkr
  wire :ex7_illeg_instr_latch_mpw1_b
  wire :ex7_illeg_instr_latch_scin, width: 2
  wire :ex7_illeg_instr_latch_scout, width: 2
  wire :ex3_ivax_lpid_reject_latch_delay_lclkr
  wire :ex3_ivax_lpid_reject_latch_mpw1_b
  wire :ex3_ivax_lpid_reject_latch_scin, width: 2
  wire :ex3_ivax_lpid_reject_latch_scout, width: 2
  wire :ex4_ivax_lpid_reject_latch_delay_lclkr
  wire :ex4_ivax_lpid_reject_latch_mpw1_b
  wire :ex4_ivax_lpid_reject_latch_scin, width: 2
  wire :ex4_ivax_lpid_reject_latch_scout, width: 2
  wire :local_snoop_reject_latch_delay_lclkr
  wire :local_snoop_reject_latch_mpw1_b
  wire :local_snoop_reject_latch_scin, width: 2
  wire :local_snoop_reject_latch_scout, width: 2
  wire :snoop_coming_latch_delay_lclkr
  wire :snoop_coming_latch_mpw1_b
  wire :snoop_coming_latch_scin, width: 5
  wire :snoop_coming_latch_scout, width: 5
  wire :snoop_valid_latch_delay_lclkr
  wire :snoop_valid_latch_mpw1_b
  wire :snoop_valid_latch_scin, width: 3
  wire :snoop_valid_latch_scout, width: 3
  wire :snoop_attr_latch_act
  wire :snoop_attr_latch_delay_lclkr
  wire :snoop_attr_latch_mpw1_b
  wire :snoop_attr_latch_scin, width: 35
  wire :snoop_attr_latch_scout, width: 35
  wire :snoop_vpn_latch_act
  wire :snoop_vpn_latch_delay_lclkr
  wire :snoop_vpn_latch_mpw1_b
  wire :snoop_vpn_latch_scin, width: 52
  wire :snoop_vpn_latch_scout, width: 52
  wire :snoop_vpn_latch_dout, width: 52
  wire :snoop_attr_clone_latch_act
  wire :snoop_attr_clone_latch_delay_lclkr
  wire :snoop_attr_clone_latch_mpw1_b
  wire :snoop_attr_clone_latch_scin, width: 26
  wire :snoop_attr_clone_latch_scout, width: 26
  wire :snoop_attr_tlb_spec_latch_act
  wire :snoop_attr_tlb_spec_latch_delay_lclkr
  wire :snoop_attr_tlb_spec_latch_mpw1_b
  wire :snoop_attr_tlb_spec_latch_scin, width: 2
  wire :snoop_attr_tlb_spec_latch_scout, width: 2
  wire :snoop_vpn_clone_latch_act
  wire :snoop_vpn_clone_latch_delay_lclkr
  wire :snoop_vpn_clone_latch_mpw1_b
  wire :snoop_vpn_clone_latch_scin, width: 52
  wire :snoop_vpn_clone_latch_scout, width: 52
  wire :snoop_vpn_clone_latch_dout, width: 52
  wire :snoop_ack_latch_delay_lclkr
  wire :snoop_ack_latch_mpw1_b
  wire :snoop_ack_latch_scin, width: 3
  wire :snoop_ack_latch_scout, width: 3
  wire :mm_xu_quiesce_latch_delay_lclkr
  wire :mm_xu_quiesce_latch_mpw1_b
  wire :mm_xu_quiesce_latch_scin, width: 2
  wire :mm_xu_quiesce_latch_scout, width: 2
  wire :mm_pc_quiesce_latch_delay_lclkr
  wire :mm_pc_quiesce_latch_mpw1_b
  wire :mm_pc_quiesce_latch_scin, width: 8
  wire :mm_pc_quiesce_latch_scout, width: 8
  wire :an_ac_back_inv_latch_delay_lclkr
  wire :an_ac_back_inv_latch_mpw1_b
  wire :an_ac_back_inv_latch_scin, width: 9
  wire :an_ac_back_inv_latch_scout, width: 9
  wire :an_ac_back_inv_addr_latch_delay_lclkr
  wire :an_ac_back_inv_addr_latch_mpw1_b
  wire :an_ac_back_inv_addr_latch_scin, width: 42
  wire :an_ac_back_inv_addr_latch_scout, width: 42
  wire :an_ac_back_inv_addr_latch_dout, width: 42
  wire :an_ac_back_inv_lpar_id_latch_delay_lclkr
  wire :an_ac_back_inv_lpar_id_latch_mpw1_b
  wire :an_ac_back_inv_lpar_id_latch_scin, width: 8
  wire :an_ac_back_inv_lpar_id_latch_scout, width: 8
  wire :an_ac_back_inv_lpar_id_latch_dout, width: 8
  wire :lsu_tokens_latch_delay_lclkr
  wire :lsu_tokens_latch_mpw1_b
  wire :lsu_tokens_latch_scin, width: 2
  wire :lsu_tokens_latch_scout, width: 2
  wire :lsu_tokens_latch_dout, width: 2
  wire :lsu_req_latch_delay_lclkr
  wire :lsu_req_latch_mpw1_b
  wire :lsu_req_latch_scin, width: 2
  wire :lsu_req_latch_scout, width: 2
  wire :lsu_ttype_latch_delay_lclkr
  wire :lsu_ttype_latch_mpw1_b
  wire :lsu_ttype_latch_scin, width: 2
  wire :lsu_ttype_latch_scout, width: 2
  wire :lsu_ttype_latch_dout, width: 2
  wire :lsu_ubits_latch_delay_lclkr
  wire :lsu_ubits_latch_mpw1_b
  wire :lsu_ubits_latch_scin, width: 4
  wire :lsu_ubits_latch_scout, width: 4
  wire :lsu_ubits_latch_dout, width: 4
  wire :lsu_wimge_latch_delay_lclkr
  wire :lsu_wimge_latch_mpw1_b
  wire :lsu_wimge_latch_scin, width: 5
  wire :lsu_wimge_latch_scout, width: 5
  wire :lsu_wimge_latch_dout, width: 5
  wire :lsu_addr_latch_delay_lclkr
  wire :lsu_addr_latch_mpw1_b
  wire :lsu_addr_latch_scin, width: 42
  wire :lsu_addr_latch_scout, width: 42
  wire :lsu_addr_latch_dout, width: 42
  wire :lsu_lpid_latch_delay_lclkr
  wire :lsu_lpid_latch_mpw1_b
  wire :lsu_lpid_latch_scin, width: 8
  wire :lsu_lpid_latch_scout, width: 8
  wire :lsu_lpid_latch_dout, width: 8
  wire :lsu_ind_latch_delay_lclkr
  wire :lsu_ind_latch_mpw1_b
  wire :lsu_ind_latch_scin
  wire :lsu_ind_latch_scout
  wire :lsu_gs_latch_delay_lclkr
  wire :lsu_gs_latch_mpw1_b
  wire :lsu_gs_latch_scin
  wire :lsu_gs_latch_scout
  wire :lsu_lbit_latch_delay_lclkr
  wire :lsu_lbit_latch_mpw1_b
  wire :lsu_lbit_latch_scin
  wire :lsu_lbit_latch_scout
  wire :power_managed_latch_delay_lclkr
  wire :power_managed_latch_mpw1_b
  wire :power_managed_latch_scin, width: 4
  wire :power_managed_latch_scout, width: 4
  wire :cswitch_latch_delay_lclkr
  wire :cswitch_latch_mpw1_b
  wire :cswitch_latch_scin, width: 4
  wire :cswitch_latch_scout, width: 4
  wire :tlbwe_back_inv_latch_delay_lclkr
  wire :tlbwe_back_inv_latch_mpw1_b
  wire :tlbwe_back_inv_latch_scin, width: 4
  wire :tlbwe_back_inv_latch_scout, width: 4
  wire :tlbwe_back_inv_latch_dout, width: 4
  wire :tlbwe_back_inv_addr_latch_delay_lclkr
  wire :tlbwe_back_inv_addr_latch_mpw1_b
  wire :tlbwe_back_inv_addr_latch_scin, width: 52
  wire :tlbwe_back_inv_addr_latch_scout, width: 52
  wire :tlbwe_back_inv_addr_latch_dout, width: 52
  wire :tlbwe_back_inv_attr_latch_delay_lclkr
  wire :tlbwe_back_inv_attr_latch_mpw1_b
  wire :tlbwe_back_inv_attr_latch_scin, width: 35
  wire :tlbwe_back_inv_attr_latch_scout, width: 35
  wire :inv_seq_inprogress_latch_delay_lclkr
  wire :inv_seq_inprogress_latch_mpw1_b
  wire :inv_seq_inprogress_latch_scin, width: 6
  wire :inv_seq_inprogress_latch_scout, width: 6
  wire :xu_mm_ccr2_notlb_latch_delay_lclkr
  wire :xu_mm_ccr2_notlb_latch_mpw1_b
  wire :xu_mm_ccr2_notlb_latch_scin, width: 13
  wire :xu_mm_ccr2_notlb_latch_scout, width: 13
  wire :spare_latch_delay_lclkr
  wire :spare_latch_mpw1_b
  wire :spare_latch_scin, width: 16
  wire :spare_latch_scout, width: 16
  wire :epcr_dgtmi_latch_delay_lclkr
  wire :epcr_dgtmi_latch_mpw1_b
  wire :epcr_dgtmi_latch_scin, width: 2
  wire :lpidr_latch_delay_lclkr
  wire :lpidr_latch_mpw1_b
  wire :lpidr_latch_scin, width: 8
  wire :mmucr1_latch_delay_lclkr
  wire :mmucr1_latch_mpw1_b
  wire :mmucr1_latch_scin, width: 8
  wire :mmucr1_csinv_latch_delay_lclkr
  wire :mmucr1_csinv_latch_mpw1_b
  wire :mmucr1_csinv_latch_scin, width: 2
  wire :perv_2to1_reg_din, width: 5
  wire :perv_2to1_reg_q, width: 5
  wire :perv_1to0_reg_din, width: 5
  wire :perv_1to0_reg_q, width: 5
  wire :power_managed_d_0_0
  wire :power_managed_d_1_1
  wire :power_managed_d_2_2
  wire :mm_pc_quiesce_d_1_0, width: 2
  wire :ex1_state_d_0_0
  wire :ex1_state_d_1_1
  wire :ex2_ttype_d_1_0, width: 2
  wire :ex3_ttype_d_0_0
  wire :ex3_ttype_d_1_1
  wire :ex3_ttype_d_5_2, width: 4
  wire :mas6_isize_not_supp_0_0
  wire :mas6_isize_not_supp_1_1
  wire :mas5_slpid_neq_lpidr_0_0
  wire :mas5_slpid_neq_lpidr_1_1
  wire :iu_flush_req_d_0_0
  wire :iu_flush_req_d_1_1
  wire :inv_seq_snoop_inprogress_q_0_0
  wire :inv_seq_snoop_inprogress_q_1_1
  wire :inv_seq_tlb0fi_inprogress_q_0_0
  wire :inv_seq_tlb0fi_inprogress_q_1_1
  wire :inv_seq_tlbwe_inprogress_q_0_0
  wire :inv_seq_tlbwe_inprogress_q_1_1
  wire :hold_ack_d_0_0
  wire :hold_ack_d_1_1
  wire :bus_snoop_hold_ack_d_0_0
  wire :bus_snoop_hold_ack_d_1_1
  wire :an_ac_back_inv_d_0_0
  wire :an_ac_back_inv_d_1_1
  wire :an_ac_back_inv_d_2_2
  wire :an_ac_back_inv_d_3_3
  wire :an_ac_back_inv_d_4_4
  wire :an_ac_back_inv_d_5_5
  wire :an_ac_back_inv_d_6_6
  wire :tlbwe_back_inv_d_0_0
  wire :tlbwe_back_inv_d_1_1
  wire :tlbwe_back_inv_d_3_2, width: 2
  wire :lsu_addr_d_7_0, width: 8
  wire :lsu_addr_d_9_8, width: 2
  wire :lsu_addr_d_10_10
  wire :lsu_addr_d_11_11
  wire :lsu_addr_d_15_12, width: 4
  wire :lsu_addr_d_19_16, width: 4
  wire :lsu_addr_d_21_20, width: 2
  wire :lsu_addr_d_23_22, width: 2
  wire :lsu_addr_d_27_24, width: 4
  wire :lsu_addr_d_29_28, width: 2
  wire :lsu_addr_d_36_30, width: 7
  wire :lsu_addr_d_41_37, width: 5
  wire :snoop_coming_d_0_0
  wire :snoop_coming_d_1_1
  wire :snoop_coming_d_2_2
  wire :snoop_coming_d_3_3
  wire :snoop_coming_d_4_4
  wire :snoop_attr_d_0_0
  wire :snoop_attr_d_8_1, width: 8
  wire :snoop_attr_d_14_9, width: 6
  wire :snoop_attr_d_15_15
  wire :snoop_attr_d_16_16
  wire :snoop_attr_d_20_17, width: 4
  wire :snoop_attr_d_30_21, width: 10
  wire :snoop_attr_d_33_31, width: 3
  wire :snoop_attr_d_34_34
  wire :snoop_attr_tlb_spec_d_0_0
  wire :snoop_attr_clone_d_5_0, width: 6
  wire :snoop_attr_clone_d_6_6
  wire :snoop_attr_clone_d_7_7
  wire :snoop_attr_clone_d_11_8, width: 4
  wire :snoop_attr_clone_d_21_12, width: 10
  wire :snoop_attr_clone_d_24_22, width: 3
  wire :snoop_attr_clone_d_25_25
  wire :snoop_vpn_d_19_0, width: 20
  wire :snoop_vpn_d_20_20
  wire :snoop_vpn_d_24_21, width: 4
  wire :snoop_vpn_d_28_25, width: 4
  wire :snoop_vpn_d_32_29, width: 4
  wire :snoop_vpn_d_34_33, width: 2
  wire :snoop_vpn_d_36_35, width: 2
  wire :snoop_vpn_d_38_37, width: 2
  wire :snoop_vpn_d_51_39, width: 13
  wire :snoop_vpn_clone_d_19_0, width: 20
  wire :snoop_vpn_clone_d_20_20
  wire :snoop_vpn_clone_d_24_21, width: 4
  wire :snoop_vpn_clone_d_28_25, width: 4
  wire :snoop_vpn_clone_d_32_29, width: 4
  wire :snoop_vpn_clone_d_34_33, width: 2
  wire :snoop_vpn_clone_d_36_35, width: 2
  wire :snoop_vpn_clone_d_38_37, width: 2
  wire :snoop_vpn_clone_d_51_39, width: 13
  wire :snoop_ack_d_0_0
  wire :snoop_ack_d_1_1
  wire :snoop_ack_d_2_2
  wire :tlb_snoop_attr_14_0, width: 15
  wire :tlb_snoop_attr_34_17, width: 18
  wire :inval_dbg_ex6_thdid_0_0
  wire :inval_dbg_ex6_ttype_0_0
  wire :inval_dbg_ex6_ttype_1_1
  wire :inval_dbg_ex6_ttype_2_2
  wire :unused_dc_4_4
  wire :unused_dc_5_5
  wire :unused_dc_6_6
  wire :unused_dc_7_7
  wire :unused_dc_8_8
  wire :unused_dc_9_9
  wire :unused_dc_15_15
  wire :unused_dc_16_16

  instance :tlb_snoop_reject_err_rpt, TriDirectErrRpt
  port :vdd => [:tlb_snoop_reject_err_rpt, :vd]
  port :gnd => [:tlb_snoop_reject_err_rpt, :gd]
  port :local_snoop_reject_ored => [:tlb_snoop_reject_err_rpt, :err_in]
  port [:tlb_snoop_reject_err_rpt, :err_out] => :mm_pc_local_snoop_reject_ored

  instance :ex1_valid_latch, TriRlmregP13
  port :vdd => [:ex1_valid_latch, :vd]
  port :gnd => [:ex1_valid_latch, :gd]
  port :clk => [:ex1_valid_latch, :clk]
  port :rst => [:ex1_valid_latch, :rst]
  port :tiup => [:ex1_valid_latch, :act]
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

  instance :ex1_ttype_latch, TriRlmregP14
  port :vdd => [:ex1_ttype_latch, :vd]
  port :gnd => [:ex1_ttype_latch, :gd]
  port :clk => [:ex1_ttype_latch, :clk]
  port :rst => [:ex1_ttype_latch, :rst]
  port :tiup => [:ex1_ttype_latch, :act]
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
  port [:ex1_ttype_latch, :dout] => :ex1_ttype_q

  instance :ex1_state_latch, TriRlmregP13
  port :vdd => [:ex1_state_latch, :vd]
  port :gnd => [:ex1_state_latch, :gd]
  port :clk => [:ex1_state_latch, :clk]
  port :rst => [:ex1_state_latch, :rst]
  port :tiup => [:ex1_state_latch, :act]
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

  instance :ex1_t_latch, TriRlmregP22
  port :vdd => [:ex1_t_latch, :vd]
  port :gnd => [:ex1_t_latch, :gd]
  port :clk => [:ex1_t_latch, :clk]
  port :rst => [:ex1_t_latch, :rst]
  port :tiup => [:ex1_t_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_t_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_t_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_t_latch, :d_mode]
  port :pc_sg_0 => [:ex1_t_latch, :sg]
  port :ex1_t_latch_delay_lclkr => [:ex1_t_latch, :delay_lclkr]
  port :ex1_t_latch_mpw1_b => [:ex1_t_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_t_latch, :mpw2_b]
  port :ex1_t_latch_scin => [:ex1_t_latch, :scin]
  port :ex1_t_d => [:ex1_t_latch, :din]
  port [:ex1_t_latch, :scout] => :ex1_t_latch_scout
  port [:ex1_t_latch, :dout] => :ex1_t_latch_dout

  instance :ex1_itag_latch, TriRlmregP31
  port :vdd => [:ex1_itag_latch, :vd]
  port :gnd => [:ex1_itag_latch, :gd]
  port :clk => [:ex1_itag_latch, :clk]
  port :rst => [:ex1_itag_latch, :rst]
  port :tiup => [:ex1_itag_latch, :act]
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
  port :tiup => [:ex2_valid_latch, :act]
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

  instance :ex2_ttype_latch, TriRlmregP3
  port :vdd => [:ex2_ttype_latch, :vd]
  port :gnd => [:ex2_ttype_latch, :gd]
  port :clk => [:ex2_ttype_latch, :clk]
  port :rst => [:ex2_ttype_latch, :rst]
  port :tiup => [:ex2_ttype_latch, :act]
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

  instance :ex2_rs_is_latch, TriRlmregP17
  port :vdd => [:ex2_rs_is_latch, :vd]
  port :gnd => [:ex2_rs_is_latch, :gd]
  port :clk => [:ex2_rs_is_latch, :clk]
  port :rst => [:ex2_rs_is_latch, :rst]
  port :tiup => [:ex2_rs_is_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_rs_is_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_rs_is_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_rs_is_latch, :d_mode]
  port :pc_sg_0 => [:ex2_rs_is_latch, :sg]
  port :ex2_rs_is_latch_delay_lclkr => [:ex2_rs_is_latch, :delay_lclkr]
  port :ex2_rs_is_latch_mpw1_b => [:ex2_rs_is_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_rs_is_latch, :mpw2_b]
  port :ex2_rs_is_latch_scin => [:ex2_rs_is_latch, :scin]
  port :ex2_rs_is_d => [:ex2_rs_is_latch, :din]
  port [:ex2_rs_is_latch, :scout] => :ex2_rs_is_latch_scout
  port [:ex2_rs_is_latch, :dout] => :ex2_rs_is_latch_dout

  instance :ex2_state_latch, TriRlmregP13
  port :vdd => [:ex2_state_latch, :vd]
  port :gnd => [:ex2_state_latch, :gd]
  port :clk => [:ex2_state_latch, :clk]
  port :rst => [:ex2_state_latch, :rst]
  port :tiup => [:ex2_state_latch, :act]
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

  instance :ex2_t_latch, TriRlmregP22
  port :vdd => [:ex2_t_latch, :vd]
  port :gnd => [:ex2_t_latch, :gd]
  port :clk => [:ex2_t_latch, :clk]
  port :rst => [:ex2_t_latch, :rst]
  port :tiup => [:ex2_t_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_t_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_t_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_t_latch, :d_mode]
  port :pc_sg_0 => [:ex2_t_latch, :sg]
  port :ex2_t_latch_delay_lclkr => [:ex2_t_latch, :delay_lclkr]
  port :ex2_t_latch_mpw1_b => [:ex2_t_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_t_latch, :mpw2_b]
  port :ex2_t_latch_scin => [:ex2_t_latch, :scin]
  port :ex2_t_d => [:ex2_t_latch, :din]
  port [:ex2_t_latch, :scout] => :ex2_t_latch_scout
  port [:ex2_t_latch, :dout] => :ex2_t_latch_dout

  instance :ex2_itag_latch, TriRlmregP31
  port :vdd => [:ex2_itag_latch, :vd]
  port :gnd => [:ex2_itag_latch, :gd]
  port :clk => [:ex2_itag_latch, :clk]
  port :rst => [:ex2_itag_latch, :rst]
  port :tiup => [:ex2_itag_latch, :act]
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
  port :tiup => [:ex3_valid_latch, :act]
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

  instance :ex3_ttype_latch, TriRlmregP3
  port :vdd => [:ex3_ttype_latch, :vd]
  port :gnd => [:ex3_ttype_latch, :gd]
  port :clk => [:ex3_ttype_latch, :clk]
  port :rst => [:ex3_ttype_latch, :rst]
  port :tiup => [:ex3_ttype_latch, :act]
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

  instance :ex3_rs_is_latch, TriRlmregP17
  port :vdd => [:ex3_rs_is_latch, :vd]
  port :gnd => [:ex3_rs_is_latch, :gd]
  port :clk => [:ex3_rs_is_latch, :clk]
  port :rst => [:ex3_rs_is_latch, :rst]
  port :tiup => [:ex3_rs_is_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_rs_is_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_rs_is_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_rs_is_latch, :d_mode]
  port :pc_sg_0 => [:ex3_rs_is_latch, :sg]
  port :ex3_rs_is_latch_delay_lclkr => [:ex3_rs_is_latch, :delay_lclkr]
  port :ex3_rs_is_latch_mpw1_b => [:ex3_rs_is_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_rs_is_latch, :mpw2_b]
  port :ex3_rs_is_latch_scin => [:ex3_rs_is_latch, :scin]
  port :ex3_rs_is_d => [:ex3_rs_is_latch, :din]
  port [:ex3_rs_is_latch, :scout] => :ex3_rs_is_latch_scout
  port [:ex3_rs_is_latch, :dout] => :ex3_rs_is_latch_dout

  instance :ex3_state_latch, TriRlmregP13
  port :vdd => [:ex3_state_latch, :vd]
  port :gnd => [:ex3_state_latch, :gd]
  port :clk => [:ex3_state_latch, :clk]
  port :rst => [:ex3_state_latch, :rst]
  port :tiup => [:ex3_state_latch, :act]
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

  instance :ex3_t_latch, TriRlmregP22
  port :vdd => [:ex3_t_latch, :vd]
  port :gnd => [:ex3_t_latch, :gd]
  port :clk => [:ex3_t_latch, :clk]
  port :rst => [:ex3_t_latch, :rst]
  port :tiup => [:ex3_t_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_t_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_t_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_t_latch, :d_mode]
  port :pc_sg_0 => [:ex3_t_latch, :sg]
  port :ex3_t_latch_delay_lclkr => [:ex3_t_latch, :delay_lclkr]
  port :ex3_t_latch_mpw1_b => [:ex3_t_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_t_latch, :mpw2_b]
  port :ex3_t_latch_scin => [:ex3_t_latch, :scin]
  port :ex3_t_d => [:ex3_t_latch, :din]
  port [:ex3_t_latch, :scout] => :ex3_t_latch_scout
  port [:ex3_t_latch, :dout] => :ex3_t_latch_dout

  instance :ex3_flush_req_latch, TriRlmregP13
  port :vdd => [:ex3_flush_req_latch, :vd]
  port :gnd => [:ex3_flush_req_latch, :gd]
  port :clk => [:ex3_flush_req_latch, :clk]
  port :rst => [:ex3_flush_req_latch, :rst]
  port :tiup => [:ex3_flush_req_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_flush_req_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_flush_req_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_flush_req_latch, :d_mode]
  port :pc_sg_0 => [:ex3_flush_req_latch, :sg]
  port :ex3_flush_req_latch_delay_lclkr => [:ex3_flush_req_latch, :delay_lclkr]
  port :ex3_flush_req_latch_mpw1_b => [:ex3_flush_req_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_flush_req_latch, :mpw2_b]
  port :ex3_flush_req_latch_scin => [:ex3_flush_req_latch, :scin]
  port :ex3_flush_req_d => [:ex3_flush_req_latch, :din]
  port [:ex3_flush_req_latch, :scout] => :ex3_flush_req_latch_scout
  port [:ex3_flush_req_latch, :dout] => :ex3_flush_req_q

  instance :ex3_ea_latch, TriRlmregP
  port :vdd => [:ex3_ea_latch, :vd]
  port :gnd => [:ex3_ea_latch, :gd]
  port :clk => [:ex3_ea_latch, :clk]
  port :rst => [:ex3_ea_latch, :rst]
  port :tiup => [:ex3_ea_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_ea_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_ea_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_ea_latch, :d_mode]
  port :pc_sg_0 => [:ex3_ea_latch, :sg]
  port :ex3_ea_latch_delay_lclkr => [:ex3_ea_latch, :delay_lclkr]
  port :ex3_ea_latch_mpw1_b => [:ex3_ea_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_ea_latch, :mpw2_b]
  port :ex3_ea_latch_scin => [:ex3_ea_latch, :scin]
  port :ex3_ea_d => [:ex3_ea_latch, :din]
  port [:ex3_ea_latch, :scout] => :ex3_ea_latch_scout
  port [:ex3_ea_latch, :dout] => :ex3_ea_latch_dout

  instance :ex3_itag_latch, TriRlmregP31
  port :vdd => [:ex3_itag_latch, :vd]
  port :gnd => [:ex3_itag_latch, :gd]
  port :clk => [:ex3_itag_latch, :clk]
  port :rst => [:ex3_itag_latch, :rst]
  port :tiup => [:ex3_itag_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_itag_latch, :d_mode]
  port :pc_sg_0 => [:ex3_itag_latch, :sg]
  port :ex3_itag_latch_delay_lclkr => [:ex3_itag_latch, :delay_lclkr]
  port :ex3_itag_latch_mpw1_b => [:ex3_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_itag_latch, :mpw2_b]
  port :ex3_itag_latch_scin => [:ex3_itag_latch, :scin]
  port :ex3_itag_d => [:ex3_itag_latch, :din]
  port [:ex3_itag_latch, :scout] => :ex3_itag_latch_scout
  port [:ex3_itag_latch, :dout] => :ex3_itag_q

  instance :ex4_valid_latch, TriRlmregP13
  port :vdd => [:ex4_valid_latch, :vd]
  port :gnd => [:ex4_valid_latch, :gd]
  port :clk => [:ex4_valid_latch, :clk]
  port :rst => [:ex4_valid_latch, :rst]
  port :tiup => [:ex4_valid_latch, :act]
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

  instance :ex4_ttype_latch, TriRlmregP3
  port :vdd => [:ex4_ttype_latch, :vd]
  port :gnd => [:ex4_ttype_latch, :gd]
  port :clk => [:ex4_ttype_latch, :clk]
  port :rst => [:ex4_ttype_latch, :rst]
  port :tiup => [:ex4_ttype_latch, :act]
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

  instance :ex4_rs_is_latch, TriRlmregP17
  port :vdd => [:ex4_rs_is_latch, :vd]
  port :gnd => [:ex4_rs_is_latch, :gd]
  port :clk => [:ex4_rs_is_latch, :clk]
  port :rst => [:ex4_rs_is_latch, :rst]
  port :tiup => [:ex4_rs_is_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_rs_is_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_rs_is_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_rs_is_latch, :d_mode]
  port :pc_sg_0 => [:ex4_rs_is_latch, :sg]
  port :ex4_rs_is_latch_delay_lclkr => [:ex4_rs_is_latch, :delay_lclkr]
  port :ex4_rs_is_latch_mpw1_b => [:ex4_rs_is_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_rs_is_latch, :mpw2_b]
  port :ex4_rs_is_latch_scin => [:ex4_rs_is_latch, :scin]
  port :ex4_rs_is_d => [:ex4_rs_is_latch, :din]
  port [:ex4_rs_is_latch, :scout] => :ex4_rs_is_latch_scout
  port [:ex4_rs_is_latch, :dout] => :ex4_rs_is_latch_dout

  instance :ex4_state_latch, TriRlmregP13
  port :vdd => [:ex4_state_latch, :vd]
  port :gnd => [:ex4_state_latch, :gd]
  port :clk => [:ex4_state_latch, :clk]
  port :rst => [:ex4_state_latch, :rst]
  port :tiup => [:ex4_state_latch, :act]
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

  instance :ex4_t_latch, TriRlmregP22
  port :vdd => [:ex4_t_latch, :vd]
  port :gnd => [:ex4_t_latch, :gd]
  port :clk => [:ex4_t_latch, :clk]
  port :rst => [:ex4_t_latch, :rst]
  port :tiup => [:ex4_t_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_t_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_t_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_t_latch, :d_mode]
  port :pc_sg_0 => [:ex4_t_latch, :sg]
  port :ex4_t_latch_delay_lclkr => [:ex4_t_latch, :delay_lclkr]
  port :ex4_t_latch_mpw1_b => [:ex4_t_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_t_latch, :mpw2_b]
  port :ex4_t_latch_scin => [:ex4_t_latch, :scin]
  port :ex4_t_d => [:ex4_t_latch, :din]
  port [:ex4_t_latch, :scout] => :ex4_t_latch_scout
  port [:ex4_t_latch, :dout] => :ex4_t_latch_dout

  instance :ex4_itag_latch, TriRlmregP31
  port :vdd => [:ex4_itag_latch, :vd]
  port :gnd => [:ex4_itag_latch, :gd]
  port :clk => [:ex4_itag_latch, :clk]
  port :rst => [:ex4_itag_latch, :rst]
  port :tiup => [:ex4_itag_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_itag_latch, :d_mode]
  port :pc_sg_0 => [:ex4_itag_latch, :sg]
  port :ex4_itag_latch_delay_lclkr => [:ex4_itag_latch, :delay_lclkr]
  port :ex4_itag_latch_mpw1_b => [:ex4_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_itag_latch, :mpw2_b]
  port :ex4_itag_latch_scin => [:ex4_itag_latch, :scin]
  port :ex4_itag_d => [:ex4_itag_latch, :din]
  port [:ex4_itag_latch, :scout] => :ex4_itag_latch_scout
  port [:ex4_itag_latch, :dout] => :ex4_itag_q

  instance :ex5_valid_latch, TriRlmregP13
  port :vdd => [:ex5_valid_latch, :vd]
  port :gnd => [:ex5_valid_latch, :gd]
  port :clk => [:ex5_valid_latch, :clk]
  port :rst => [:ex5_valid_latch, :rst]
  port :tiup => [:ex5_valid_latch, :act]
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

  instance :ex5_ttype_latch, TriRlmregP3
  port :vdd => [:ex5_ttype_latch, :vd]
  port :gnd => [:ex5_ttype_latch, :gd]
  port :clk => [:ex5_ttype_latch, :clk]
  port :rst => [:ex5_ttype_latch, :rst]
  port :tiup => [:ex5_ttype_latch, :act]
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

  instance :ex5_rs_is_latch, TriRlmregP17
  port :vdd => [:ex5_rs_is_latch, :vd]
  port :gnd => [:ex5_rs_is_latch, :gd]
  port :clk => [:ex5_rs_is_latch, :clk]
  port :rst => [:ex5_rs_is_latch, :rst]
  port :tiup => [:ex5_rs_is_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_rs_is_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_rs_is_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_rs_is_latch, :d_mode]
  port :pc_sg_0 => [:ex5_rs_is_latch, :sg]
  port :ex5_rs_is_latch_delay_lclkr => [:ex5_rs_is_latch, :delay_lclkr]
  port :ex5_rs_is_latch_mpw1_b => [:ex5_rs_is_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_rs_is_latch, :mpw2_b]
  port :ex5_rs_is_latch_scin => [:ex5_rs_is_latch, :scin]
  port :ex5_rs_is_d => [:ex5_rs_is_latch, :din]
  port [:ex5_rs_is_latch, :scout] => :ex5_rs_is_latch_scout
  port [:ex5_rs_is_latch, :dout] => :ex5_rs_is_latch_dout

  instance :ex5_state_latch, TriRlmregP13
  port :vdd => [:ex5_state_latch, :vd]
  port :gnd => [:ex5_state_latch, :gd]
  port :clk => [:ex5_state_latch, :clk]
  port :rst => [:ex5_state_latch, :rst]
  port :tiup => [:ex5_state_latch, :act]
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

  instance :ex5_t_latch, TriRlmregP22
  port :vdd => [:ex5_t_latch, :vd]
  port :gnd => [:ex5_t_latch, :gd]
  port :clk => [:ex5_t_latch, :clk]
  port :rst => [:ex5_t_latch, :rst]
  port :tiup => [:ex5_t_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_t_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_t_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_t_latch, :d_mode]
  port :pc_sg_0 => [:ex5_t_latch, :sg]
  port :ex5_t_latch_delay_lclkr => [:ex5_t_latch, :delay_lclkr]
  port :ex5_t_latch_mpw1_b => [:ex5_t_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_t_latch, :mpw2_b]
  port :ex5_t_latch_scin => [:ex5_t_latch, :scin]
  port :ex5_t_d => [:ex5_t_latch, :din]
  port [:ex5_t_latch, :scout] => :ex5_t_latch_scout
  port [:ex5_t_latch, :dout] => :ex5_t_latch_dout

  instance :ex5_itag_latch, TriRlmregP31
  port :vdd => [:ex5_itag_latch, :vd]
  port :gnd => [:ex5_itag_latch, :gd]
  port :clk => [:ex5_itag_latch, :clk]
  port :rst => [:ex5_itag_latch, :rst]
  port :tiup => [:ex5_itag_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_itag_latch, :d_mode]
  port :pc_sg_0 => [:ex5_itag_latch, :sg]
  port :ex5_itag_latch_delay_lclkr => [:ex5_itag_latch, :delay_lclkr]
  port :ex5_itag_latch_mpw1_b => [:ex5_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_itag_latch, :mpw2_b]
  port :ex5_itag_latch_scin => [:ex5_itag_latch, :scin]
  port :ex5_itag_d => [:ex5_itag_latch, :din]
  port [:ex5_itag_latch, :scout] => :ex5_itag_latch_scout
  port [:ex5_itag_latch, :dout] => :ex5_itag_q

  instance :ex6_valid_latch, TriRlmregP13
  port :vdd => [:ex6_valid_latch, :vd]
  port :gnd => [:ex6_valid_latch, :gd]
  port :clk => [:ex6_valid_latch, :clk]
  port :rst => [:ex6_valid_latch, :rst]
  port :tiup => [:ex6_valid_latch, :act]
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

  instance :ex6_ttype_latch, TriRlmregP3
  port :vdd => [:ex6_ttype_latch, :vd]
  port :gnd => [:ex6_ttype_latch, :gd]
  port :clk => [:ex6_ttype_latch, :clk]
  port :rst => [:ex6_ttype_latch, :rst]
  port :tiup => [:ex6_ttype_latch, :act]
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

  instance :ex6_isel_latch, TriRlmregP22
  port :vdd => [:ex6_isel_latch, :vd]
  port :gnd => [:ex6_isel_latch, :gd]
  port :clk => [:ex6_isel_latch, :clk]
  port :rst => [:ex6_isel_latch, :rst]
  port :tiup => [:ex6_isel_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_isel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_isel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_isel_latch, :d_mode]
  port :pc_sg_0 => [:ex6_isel_latch, :sg]
  port :ex6_isel_latch_delay_lclkr => [:ex6_isel_latch, :delay_lclkr]
  port :ex6_isel_latch_mpw1_b => [:ex6_isel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_isel_latch, :mpw2_b]
  port :ex6_isel_latch_scin => [:ex6_isel_latch, :scin]
  port :ex6_isel_d => [:ex6_isel_latch, :din]
  port [:ex6_isel_latch, :scout] => :ex6_isel_latch_scout
  port [:ex6_isel_latch, :dout] => :ex6_isel_latch_dout

  instance :ex6_size_latch, TriRlmregP14
  port :vdd => [:ex6_size_latch, :vd]
  port :gnd => [:ex6_size_latch, :gd]
  port :clk => [:ex6_size_latch, :clk]
  port :rst => [:ex6_size_latch, :rst]
  port :tiup => [:ex6_size_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_size_latch, :d_mode]
  port :pc_sg_0 => [:ex6_size_latch, :sg]
  port :ex6_size_latch_delay_lclkr => [:ex6_size_latch, :delay_lclkr]
  port :ex6_size_latch_mpw1_b => [:ex6_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_size_latch, :mpw2_b]
  port :ex6_size_latch_scin => [:ex6_size_latch, :scin]
  port :ex6_size_d => [:ex6_size_latch, :din]
  port [:ex6_size_latch, :scout] => :ex6_size_latch_scout
  port [:ex6_size_latch, :dout] => :ex6_size_latch_dout

  instance :ex6_gs_latch, TriRlmlatchP
  port :vdd => [:ex6_gs_latch, :vd]
  port :gnd => [:ex6_gs_latch, :gd]
  port :clk => [:ex6_gs_latch, :clk]
  port :rst => [:ex6_gs_latch, :rst]
  port :tiup => [:ex6_gs_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_gs_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_gs_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_gs_latch, :d_mode]
  port :pc_sg_0 => [:ex6_gs_latch, :sg]
  port :ex6_gs_latch_delay_lclkr => [:ex6_gs_latch, :delay_lclkr]
  port :ex6_gs_latch_mpw1_b => [:ex6_gs_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_gs_latch, :mpw2_b]
  port :ex6_gs_latch_scin => [:ex6_gs_latch, :scin]
  port :ex6_gs_d => [:ex6_gs_latch, :din]
  port [:ex6_gs_latch, :scout] => :ex6_gs_latch_scout
  port [:ex6_gs_latch, :dout] => :ex6_gs_q

  instance :ex6_ts_latch, TriRlmlatchP
  port :vdd => [:ex6_ts_latch, :vd]
  port :gnd => [:ex6_ts_latch, :gd]
  port :clk => [:ex6_ts_latch, :clk]
  port :rst => [:ex6_ts_latch, :rst]
  port :tiup => [:ex6_ts_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_ts_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_ts_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_ts_latch, :d_mode]
  port :pc_sg_0 => [:ex6_ts_latch, :sg]
  port :ex6_ts_latch_delay_lclkr => [:ex6_ts_latch, :delay_lclkr]
  port :ex6_ts_latch_mpw1_b => [:ex6_ts_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_ts_latch, :mpw2_b]
  port :ex6_ts_latch_scin => [:ex6_ts_latch, :scin]
  port :ex6_ts_d => [:ex6_ts_latch, :din]
  port [:ex6_ts_latch, :scout] => :ex6_ts_latch_scout
  port [:ex6_ts_latch, :dout] => :ex6_ts_q

  instance :ex6_ind_latch, TriRlmlatchP
  port :vdd => [:ex6_ind_latch, :vd]
  port :gnd => [:ex6_ind_latch, :gd]
  port :clk => [:ex6_ind_latch, :clk]
  port :rst => [:ex6_ind_latch, :rst]
  port :tiup => [:ex6_ind_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_ind_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_ind_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_ind_latch, :d_mode]
  port :pc_sg_0 => [:ex6_ind_latch, :sg]
  port :ex6_ind_latch_delay_lclkr => [:ex6_ind_latch, :delay_lclkr]
  port :ex6_ind_latch_mpw1_b => [:ex6_ind_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_ind_latch, :mpw2_b]
  port :ex6_ind_latch_scin => [:ex6_ind_latch, :scin]
  port :ex6_ind_d => [:ex6_ind_latch, :din]
  port [:ex6_ind_latch, :scout] => :ex6_ind_latch_scout
  port [:ex6_ind_latch, :dout] => :ex6_ind_q

  instance :ex6_pid_latch, TriRlmregP54
  port :vdd => [:ex6_pid_latch, :vd]
  port :gnd => [:ex6_pid_latch, :gd]
  port :clk => [:ex6_pid_latch, :clk]
  port :rst => [:ex6_pid_latch, :rst]
  port :tiup => [:ex6_pid_latch, :act]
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

  instance :ex6_lpid_latch, TriRlmregP16
  port :vdd => [:ex6_lpid_latch, :vd]
  port :gnd => [:ex6_lpid_latch, :gd]
  port :clk => [:ex6_lpid_latch, :clk]
  port :rst => [:ex6_lpid_latch, :rst]
  port :tiup => [:ex6_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_lpid_latch, :d_mode]
  port :pc_sg_0 => [:ex6_lpid_latch, :sg]
  port :ex6_lpid_latch_delay_lclkr => [:ex6_lpid_latch, :delay_lclkr]
  port :ex6_lpid_latch_mpw1_b => [:ex6_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_lpid_latch, :mpw2_b]
  port :ex6_lpid_latch_scin => [:ex6_lpid_latch, :scin]
  port :ex6_lpid_d => [:ex6_lpid_latch, :din]
  port [:ex6_lpid_latch, :scout] => :ex6_lpid_latch_scout
  port [:ex6_lpid_latch, :dout] => :ex6_lpid_latch_dout

  instance :ex6_itag_latch, TriRlmregP31
  port :vdd => [:ex6_itag_latch, :vd]
  port :gnd => [:ex6_itag_latch, :gd]
  port :clk => [:ex6_itag_latch, :clk]
  port :rst => [:ex6_itag_latch, :rst]
  port :tiup => [:ex6_itag_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_itag_latch, :d_mode]
  port :pc_sg_0 => [:ex6_itag_latch, :sg]
  port :ex6_itag_latch_delay_lclkr => [:ex6_itag_latch, :delay_lclkr]
  port :ex6_itag_latch_mpw1_b => [:ex6_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_itag_latch, :mpw2_b]
  port :ex6_itag_latch_scin => [:ex6_itag_latch, :scin]
  port :ex6_itag_d => [:ex6_itag_latch, :din]
  port [:ex6_itag_latch, :scout] => :ex6_itag_latch_scout
  port [:ex6_itag_latch, :dout] => :ex6_itag_q

  instance :mm_xu_itag_latch, TriRlmregP31
  port :vdd => [:mm_xu_itag_latch, :vd]
  port :gnd => [:mm_xu_itag_latch, :gd]
  port :clk => [:mm_xu_itag_latch, :clk]
  port :rst => [:mm_xu_itag_latch, :rst]
  port :tiup => [:mm_xu_itag_latch, :act]
  port :pc_func_slp_sl_force => [:mm_xu_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_xu_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_xu_itag_latch, :d_mode]
  port :pc_sg_0 => [:mm_xu_itag_latch, :sg]
  port :mm_xu_itag_latch_delay_lclkr => [:mm_xu_itag_latch, :delay_lclkr]
  port :mm_xu_itag_latch_mpw1_b => [:mm_xu_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_xu_itag_latch, :mpw2_b]
  port :mm_xu_itag_latch_scin => [:mm_xu_itag_latch, :scin]
  port :mm_xu_itag_d => [:mm_xu_itag_latch, :din]
  port [:mm_xu_itag_latch, :scout] => :mm_xu_itag_latch_scout
  port [:mm_xu_itag_latch, :dout] => :mm_xu_itag_q

  instance :ord_np1_flush_latch, TriRlmregP13
  port :vdd => [:ord_np1_flush_latch, :vd]
  port :gnd => [:ord_np1_flush_latch, :gd]
  port :clk => [:ord_np1_flush_latch, :clk]
  port :rst => [:ord_np1_flush_latch, :rst]
  port :tiup => [:ord_np1_flush_latch, :act]
  port :pc_func_slp_sl_force => [:ord_np1_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ord_np1_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:ord_np1_flush_latch, :d_mode]
  port :pc_sg_0 => [:ord_np1_flush_latch, :sg]
  port :ord_np1_flush_latch_delay_lclkr => [:ord_np1_flush_latch, :delay_lclkr]
  port :ord_np1_flush_latch_mpw1_b => [:ord_np1_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ord_np1_flush_latch, :mpw2_b]
  port :ord_np1_flush_latch_scin => [:ord_np1_flush_latch, :scin]
  port :ord_np1_flush_d => [:ord_np1_flush_latch, :din]
  port [:ord_np1_flush_latch, :scout] => :ord_np1_flush_latch_scout
  port [:ord_np1_flush_latch, :dout] => :ord_np1_flush_q

  instance :ord_read_done_latch, TriRlmregP13
  port :vdd => [:ord_read_done_latch, :vd]
  port :gnd => [:ord_read_done_latch, :gd]
  port :clk => [:ord_read_done_latch, :clk]
  port :rst => [:ord_read_done_latch, :rst]
  port :tiup => [:ord_read_done_latch, :act]
  port :pc_func_slp_sl_force => [:ord_read_done_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ord_read_done_latch, :thold_b]
  port :lcb_d_mode_dc => [:ord_read_done_latch, :d_mode]
  port :pc_sg_0 => [:ord_read_done_latch, :sg]
  port :ord_read_done_latch_delay_lclkr => [:ord_read_done_latch, :delay_lclkr]
  port :ord_read_done_latch_mpw1_b => [:ord_read_done_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ord_read_done_latch, :mpw2_b]
  port :ord_read_done_latch_scin => [:ord_read_done_latch, :scin]
  port :ord_read_done_d => [:ord_read_done_latch, :din]
  port [:ord_read_done_latch, :scout] => :ord_read_done_latch_scout
  port [:ord_read_done_latch, :dout] => :ord_read_done_q

  instance :ord_write_done_latch, TriRlmregP13
  port :vdd => [:ord_write_done_latch, :vd]
  port :gnd => [:ord_write_done_latch, :gd]
  port :clk => [:ord_write_done_latch, :clk]
  port :rst => [:ord_write_done_latch, :rst]
  port :tiup => [:ord_write_done_latch, :act]
  port :pc_func_slp_sl_force => [:ord_write_done_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ord_write_done_latch, :thold_b]
  port :lcb_d_mode_dc => [:ord_write_done_latch, :d_mode]
  port :pc_sg_0 => [:ord_write_done_latch, :sg]
  port :ord_write_done_latch_delay_lclkr => [:ord_write_done_latch, :delay_lclkr]
  port :ord_write_done_latch_mpw1_b => [:ord_write_done_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ord_write_done_latch, :mpw2_b]
  port :ord_write_done_latch_scin => [:ord_write_done_latch, :scin]
  port :ord_write_done_d => [:ord_write_done_latch, :din]
  port [:ord_write_done_latch, :scout] => :ord_write_done_latch_scout
  port [:ord_write_done_latch, :dout] => :ord_write_done_q

  instance :inv_seq_latch, TriRlmregP3
  port :vdd => [:inv_seq_latch, :vd]
  port :gnd => [:inv_seq_latch, :gd]
  port :clk => [:inv_seq_latch, :clk]
  port :rst => [:inv_seq_latch, :rst]
  port :tiup => [:inv_seq_latch, :act]
  port :pc_func_slp_sl_force => [:inv_seq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:inv_seq_latch, :thold_b]
  port :lcb_d_mode_dc => [:inv_seq_latch, :d_mode]
  port :pc_sg_0 => [:inv_seq_latch, :sg]
  port :inv_seq_latch_delay_lclkr => [:inv_seq_latch, :delay_lclkr]
  port :inv_seq_latch_mpw1_b => [:inv_seq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:inv_seq_latch, :mpw2_b]
  port :inv_seq_latch_scin => [:inv_seq_latch, :scin]
  port :inv_seq_d => [:inv_seq_latch, :din]
  port [:inv_seq_latch, :scout] => :inv_seq_latch_scout
  port [:inv_seq_latch, :dout] => :inv_seq_latch_dout

  instance :hold_req_latch, TriRlmregP13
  port :vdd => [:hold_req_latch, :vd]
  port :gnd => [:hold_req_latch, :gd]
  port :clk => [:hold_req_latch, :clk]
  port :rst => [:hold_req_latch, :rst]
  port :tiup => [:hold_req_latch, :act]
  port :pc_func_slp_sl_force => [:hold_req_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:hold_req_latch, :thold_b]
  port :lcb_d_mode_dc => [:hold_req_latch, :d_mode]
  port :pc_sg_0 => [:hold_req_latch, :sg]
  port :hold_req_latch_delay_lclkr => [:hold_req_latch, :delay_lclkr]
  port :hold_req_latch_mpw1_b => [:hold_req_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:hold_req_latch, :mpw2_b]
  port :hold_req_latch_scin => [:hold_req_latch, :scin]
  port :hold_req_d => [:hold_req_latch, :din]
  port [:hold_req_latch, :scout] => :hold_req_latch_scout
  port [:hold_req_latch, :dout] => :hold_req_q

  instance :hold_ack_latch, TriRlmregP13
  port :vdd => [:hold_ack_latch, :vd]
  port :gnd => [:hold_ack_latch, :gd]
  port :clk => [:hold_ack_latch, :clk]
  port :rst => [:hold_ack_latch, :rst]
  port :tiup => [:hold_ack_latch, :act]
  port :pc_func_slp_sl_force => [:hold_ack_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:hold_ack_latch, :thold_b]
  port :lcb_d_mode_dc => [:hold_ack_latch, :d_mode]
  port :pc_sg_0 => [:hold_ack_latch, :sg]
  port :hold_ack_latch_delay_lclkr => [:hold_ack_latch, :delay_lclkr]
  port :hold_ack_latch_mpw1_b => [:hold_ack_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:hold_ack_latch, :mpw2_b]
  port :hold_ack_latch_scin => [:hold_ack_latch, :scin]
  port :hold_ack_d => [:hold_ack_latch, :din]
  port [:hold_ack_latch, :scout] => :hold_ack_latch_scout
  port [:hold_ack_latch, :dout] => :hold_ack_q

  instance :hold_done_latch, TriRlmregP13
  port :vdd => [:hold_done_latch, :vd]
  port :gnd => [:hold_done_latch, :gd]
  port :clk => [:hold_done_latch, :clk]
  port :rst => [:hold_done_latch, :rst]
  port :tiup => [:hold_done_latch, :act]
  port :pc_func_slp_sl_force => [:hold_done_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:hold_done_latch, :thold_b]
  port :lcb_d_mode_dc => [:hold_done_latch, :d_mode]
  port :pc_sg_0 => [:hold_done_latch, :sg]
  port :hold_done_latch_delay_lclkr => [:hold_done_latch, :delay_lclkr]
  port :hold_done_latch_mpw1_b => [:hold_done_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:hold_done_latch, :mpw2_b]
  port :hold_done_latch_scin => [:hold_done_latch, :scin]
  port :hold_done_d => [:hold_done_latch, :din]
  port [:hold_done_latch, :scout] => :hold_done_latch_scout
  port [:hold_done_latch, :dout] => :hold_done_q

  instance :iu_flush_req_latch, TriRlmregP13
  port :vdd => [:iu_flush_req_latch, :vd]
  port :gnd => [:iu_flush_req_latch, :gd]
  port :clk => [:iu_flush_req_latch, :clk]
  port :rst => [:iu_flush_req_latch, :rst]
  port :tiup => [:iu_flush_req_latch, :act]
  port :pc_func_slp_sl_force => [:iu_flush_req_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu_flush_req_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_flush_req_latch, :d_mode]
  port :pc_sg_0 => [:iu_flush_req_latch, :sg]
  port :iu_flush_req_latch_delay_lclkr => [:iu_flush_req_latch, :delay_lclkr]
  port :iu_flush_req_latch_mpw1_b => [:iu_flush_req_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_flush_req_latch, :mpw2_b]
  port :iu_flush_req_latch_scin => [:iu_flush_req_latch, :scin]
  port :iu_flush_req_d => [:iu_flush_req_latch, :din]
  port [:iu_flush_req_latch, :scout] => :iu_flush_req_latch_scout
  port [:iu_flush_req_latch, :dout] => :iu_flush_req_q

  instance :bus_snoop_seq_latch, TriRlmregP13
  port :vdd => [:bus_snoop_seq_latch, :vd]
  port :gnd => [:bus_snoop_seq_latch, :gd]
  port :clk => [:bus_snoop_seq_latch, :clk]
  port :rst => [:bus_snoop_seq_latch, :rst]
  port :tiup => [:bus_snoop_seq_latch, :act]
  port :pc_func_slp_sl_force => [:bus_snoop_seq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:bus_snoop_seq_latch, :thold_b]
  port :lcb_d_mode_dc => [:bus_snoop_seq_latch, :d_mode]
  port :pc_sg_0 => [:bus_snoop_seq_latch, :sg]
  port :bus_snoop_seq_latch_delay_lclkr => [:bus_snoop_seq_latch, :delay_lclkr]
  port :bus_snoop_seq_latch_mpw1_b => [:bus_snoop_seq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:bus_snoop_seq_latch, :mpw2_b]
  port :bus_snoop_seq_latch_scin => [:bus_snoop_seq_latch, :scin]
  port :bus_snoop_seq_d => [:bus_snoop_seq_latch, :din]
  port [:bus_snoop_seq_latch, :scout] => :bus_snoop_seq_latch_scout
  port [:bus_snoop_seq_latch, :dout] => :bus_snoop_seq_q

  instance :bus_snoop_hold_req_latch, TriRlmregP13
  port :vdd => [:bus_snoop_hold_req_latch, :vd]
  port :gnd => [:bus_snoop_hold_req_latch, :gd]
  port :clk => [:bus_snoop_hold_req_latch, :clk]
  port :rst => [:bus_snoop_hold_req_latch, :rst]
  port :tiup => [:bus_snoop_hold_req_latch, :act]
  port :pc_func_slp_sl_force => [:bus_snoop_hold_req_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:bus_snoop_hold_req_latch, :thold_b]
  port :lcb_d_mode_dc => [:bus_snoop_hold_req_latch, :d_mode]
  port :pc_sg_0 => [:bus_snoop_hold_req_latch, :sg]
  port :bus_snoop_hold_req_latch_delay_lclkr => [:bus_snoop_hold_req_latch, :delay_lclkr]
  port :bus_snoop_hold_req_latch_mpw1_b => [:bus_snoop_hold_req_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:bus_snoop_hold_req_latch, :mpw2_b]
  port :bus_snoop_hold_req_latch_scin => [:bus_snoop_hold_req_latch, :scin]
  port :bus_snoop_hold_req_d => [:bus_snoop_hold_req_latch, :din]
  port [:bus_snoop_hold_req_latch, :scout] => :bus_snoop_hold_req_latch_scout
  port [:bus_snoop_hold_req_latch, :dout] => :bus_snoop_hold_req_q

  instance :bus_snoop_hold_ack_latch, TriRlmregP13
  port :vdd => [:bus_snoop_hold_ack_latch, :vd]
  port :gnd => [:bus_snoop_hold_ack_latch, :gd]
  port :clk => [:bus_snoop_hold_ack_latch, :clk]
  port :rst => [:bus_snoop_hold_ack_latch, :rst]
  port :tiup => [:bus_snoop_hold_ack_latch, :act]
  port :pc_func_slp_sl_force => [:bus_snoop_hold_ack_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:bus_snoop_hold_ack_latch, :thold_b]
  port :lcb_d_mode_dc => [:bus_snoop_hold_ack_latch, :d_mode]
  port :pc_sg_0 => [:bus_snoop_hold_ack_latch, :sg]
  port :bus_snoop_hold_ack_latch_delay_lclkr => [:bus_snoop_hold_ack_latch, :delay_lclkr]
  port :bus_snoop_hold_ack_latch_mpw1_b => [:bus_snoop_hold_ack_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:bus_snoop_hold_ack_latch, :mpw2_b]
  port :bus_snoop_hold_ack_latch_scin => [:bus_snoop_hold_ack_latch, :scin]
  port :bus_snoop_hold_ack_d => [:bus_snoop_hold_ack_latch, :din]
  port [:bus_snoop_hold_ack_latch, :scout] => :bus_snoop_hold_ack_latch_scout
  port [:bus_snoop_hold_ack_latch, :dout] => :bus_snoop_hold_ack_q

  instance :bus_snoop_hold_done_latch, TriRlmregP13
  port :vdd => [:bus_snoop_hold_done_latch, :vd]
  port :gnd => [:bus_snoop_hold_done_latch, :gd]
  port :clk => [:bus_snoop_hold_done_latch, :clk]
  port :rst => [:bus_snoop_hold_done_latch, :rst]
  port :tiup => [:bus_snoop_hold_done_latch, :act]
  port :pc_func_slp_sl_force => [:bus_snoop_hold_done_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:bus_snoop_hold_done_latch, :thold_b]
  port :lcb_d_mode_dc => [:bus_snoop_hold_done_latch, :d_mode]
  port :pc_sg_0 => [:bus_snoop_hold_done_latch, :sg]
  port :bus_snoop_hold_done_latch_delay_lclkr => [:bus_snoop_hold_done_latch, :delay_lclkr]
  port :bus_snoop_hold_done_latch_mpw1_b => [:bus_snoop_hold_done_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:bus_snoop_hold_done_latch, :mpw2_b]
  port :bus_snoop_hold_done_latch_scin => [:bus_snoop_hold_done_latch, :scin]
  port :bus_snoop_hold_done_d => [:bus_snoop_hold_done_latch, :din]
  port [:bus_snoop_hold_done_latch, :scout] => :bus_snoop_hold_done_latch_scout
  port [:bus_snoop_hold_done_latch, :dout] => :bus_snoop_hold_done_q

  instance :tlbi_complete_latch, TriRlmregP13
  port :vdd => [:tlbi_complete_latch, :vd]
  port :gnd => [:tlbi_complete_latch, :gd]
  port :clk => [:tlbi_complete_latch, :clk]
  port :rst => [:tlbi_complete_latch, :rst]
  port :tiup => [:tlbi_complete_latch, :act]
  port :pc_func_slp_sl_force => [:tlbi_complete_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlbi_complete_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlbi_complete_latch, :d_mode]
  port :pc_sg_0 => [:tlbi_complete_latch, :sg]
  port :tlbi_complete_latch_delay_lclkr => [:tlbi_complete_latch, :delay_lclkr]
  port :tlbi_complete_latch_mpw1_b => [:tlbi_complete_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlbi_complete_latch, :mpw2_b]
  port :tlbi_complete_latch_scin => [:tlbi_complete_latch, :scin]
  port :tlbi_complete_d => [:tlbi_complete_latch, :din]
  port [:tlbi_complete_latch, :scout] => :tlbi_complete_latch_scout
  port [:tlbi_complete_latch, :dout] => :tlbi_complete_q

  instance :local_barrier_latch, TriRlmregP13
  port :vdd => [:local_barrier_latch, :vd]
  port :gnd => [:local_barrier_latch, :gd]
  port :clk => [:local_barrier_latch, :clk]
  port :rst => [:local_barrier_latch, :rst]
  port :tiup => [:local_barrier_latch, :act]
  port :pc_func_slp_sl_force => [:local_barrier_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:local_barrier_latch, :thold_b]
  port :lcb_d_mode_dc => [:local_barrier_latch, :d_mode]
  port :pc_sg_0 => [:local_barrier_latch, :sg]
  port :local_barrier_latch_delay_lclkr => [:local_barrier_latch, :delay_lclkr]
  port :local_barrier_latch_mpw1_b => [:local_barrier_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:local_barrier_latch, :mpw2_b]
  port :local_barrier_latch_scin => [:local_barrier_latch, :scin]
  port :local_barrier_d => [:local_barrier_latch, :din]
  port [:local_barrier_latch, :scout] => :local_barrier_latch_scout
  port [:local_barrier_latch, :dout] => :local_barrier_q

  instance :global_barrier_latch, TriRlmregP13
  port :vdd => [:global_barrier_latch, :vd]
  port :gnd => [:global_barrier_latch, :gd]
  port :clk => [:global_barrier_latch, :clk]
  port :rst => [:global_barrier_latch, :rst]
  port :tiup => [:global_barrier_latch, :act]
  port :pc_func_slp_sl_force => [:global_barrier_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:global_barrier_latch, :thold_b]
  port :lcb_d_mode_dc => [:global_barrier_latch, :d_mode]
  port :pc_sg_0 => [:global_barrier_latch, :sg]
  port :global_barrier_latch_delay_lclkr => [:global_barrier_latch, :delay_lclkr]
  port :global_barrier_latch_mpw1_b => [:global_barrier_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:global_barrier_latch, :mpw2_b]
  port :global_barrier_latch_scin => [:global_barrier_latch, :scin]
  port :global_barrier_d => [:global_barrier_latch, :din]
  port [:global_barrier_latch, :scout] => :global_barrier_latch_scout
  port [:global_barrier_latch, :dout] => :global_barrier_q

  instance :ex3_illeg_instr_latch, TriRlmregP13
  port :vdd => [:ex3_illeg_instr_latch, :vd]
  port :gnd => [:ex3_illeg_instr_latch, :gd]
  port :clk => [:ex3_illeg_instr_latch, :clk]
  port :rst => [:ex3_illeg_instr_latch, :rst]
  port :tiup => [:ex3_illeg_instr_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_illeg_instr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_illeg_instr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_illeg_instr_latch, :d_mode]
  port :pc_sg_0 => [:ex3_illeg_instr_latch, :sg]
  port :ex3_illeg_instr_latch_delay_lclkr => [:ex3_illeg_instr_latch, :delay_lclkr]
  port :ex3_illeg_instr_latch_mpw1_b => [:ex3_illeg_instr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_illeg_instr_latch, :mpw2_b]
  port :ex3_illeg_instr_latch_scin => [:ex3_illeg_instr_latch, :scin]
  port :ex3_illeg_instr_d => [:ex3_illeg_instr_latch, :din]
  port [:ex3_illeg_instr_latch, :scout] => :ex3_illeg_instr_latch_scout
  port [:ex3_illeg_instr_latch, :dout] => :ex3_illeg_instr_q

  instance :ex4_illeg_instr_latch, TriRlmregP13
  port :vdd => [:ex4_illeg_instr_latch, :vd]
  port :gnd => [:ex4_illeg_instr_latch, :gd]
  port :clk => [:ex4_illeg_instr_latch, :clk]
  port :rst => [:ex4_illeg_instr_latch, :rst]
  port :tiup => [:ex4_illeg_instr_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_illeg_instr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_illeg_instr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_illeg_instr_latch, :d_mode]
  port :pc_sg_0 => [:ex4_illeg_instr_latch, :sg]
  port :ex4_illeg_instr_latch_delay_lclkr => [:ex4_illeg_instr_latch, :delay_lclkr]
  port :ex4_illeg_instr_latch_mpw1_b => [:ex4_illeg_instr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_illeg_instr_latch, :mpw2_b]
  port :ex4_illeg_instr_latch_scin => [:ex4_illeg_instr_latch, :scin]
  port :ex4_illeg_instr_d => [:ex4_illeg_instr_latch, :din]
  port [:ex4_illeg_instr_latch, :scout] => :ex4_illeg_instr_latch_scout
  port [:ex4_illeg_instr_latch, :dout] => :ex4_illeg_instr_q

  instance :ex5_illeg_instr_latch, TriRlmregP13
  port :vdd => [:ex5_illeg_instr_latch, :vd]
  port :gnd => [:ex5_illeg_instr_latch, :gd]
  port :clk => [:ex5_illeg_instr_latch, :clk]
  port :rst => [:ex5_illeg_instr_latch, :rst]
  port :tiup => [:ex5_illeg_instr_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_illeg_instr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_illeg_instr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_illeg_instr_latch, :d_mode]
  port :pc_sg_0 => [:ex5_illeg_instr_latch, :sg]
  port :ex5_illeg_instr_latch_delay_lclkr => [:ex5_illeg_instr_latch, :delay_lclkr]
  port :ex5_illeg_instr_latch_mpw1_b => [:ex5_illeg_instr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_illeg_instr_latch, :mpw2_b]
  port :ex5_illeg_instr_latch_scin => [:ex5_illeg_instr_latch, :scin]
  port :ex5_illeg_instr_d => [:ex5_illeg_instr_latch, :din]
  port [:ex5_illeg_instr_latch, :scout] => :ex5_illeg_instr_latch_scout
  port [:ex5_illeg_instr_latch, :dout] => :ex5_illeg_instr_q

  instance :ex6_illeg_instr_latch, TriRlmregP13
  port :vdd => [:ex6_illeg_instr_latch, :vd]
  port :gnd => [:ex6_illeg_instr_latch, :gd]
  port :clk => [:ex6_illeg_instr_latch, :clk]
  port :rst => [:ex6_illeg_instr_latch, :rst]
  port :tiup => [:ex6_illeg_instr_latch, :act]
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

  instance :ex7_illeg_instr_latch, TriRlmregP13
  port :vdd => [:ex7_illeg_instr_latch, :vd]
  port :gnd => [:ex7_illeg_instr_latch, :gd]
  port :clk => [:ex7_illeg_instr_latch, :clk]
  port :rst => [:ex7_illeg_instr_latch, :rst]
  port :tiup => [:ex7_illeg_instr_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_illeg_instr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_illeg_instr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_illeg_instr_latch, :d_mode]
  port :pc_sg_0 => [:ex7_illeg_instr_latch, :sg]
  port :ex7_illeg_instr_latch_delay_lclkr => [:ex7_illeg_instr_latch, :delay_lclkr]
  port :ex7_illeg_instr_latch_mpw1_b => [:ex7_illeg_instr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_illeg_instr_latch, :mpw2_b]
  port :ex7_illeg_instr_latch_scin => [:ex7_illeg_instr_latch, :scin]
  port :ex7_illeg_instr_d => [:ex7_illeg_instr_latch, :din]
  port [:ex7_illeg_instr_latch, :scout] => :ex7_illeg_instr_latch_scout
  port [:ex7_illeg_instr_latch, :dout] => :ex7_illeg_instr_q

  instance :ex3_ivax_lpid_reject_latch, TriRlmregP13
  port :vdd => [:ex3_ivax_lpid_reject_latch, :vd]
  port :gnd => [:ex3_ivax_lpid_reject_latch, :gd]
  port :clk => [:ex3_ivax_lpid_reject_latch, :clk]
  port :rst => [:ex3_ivax_lpid_reject_latch, :rst]
  port :tiup => [:ex3_ivax_lpid_reject_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_ivax_lpid_reject_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_ivax_lpid_reject_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_ivax_lpid_reject_latch, :d_mode]
  port :pc_sg_0 => [:ex3_ivax_lpid_reject_latch, :sg]
  port :ex3_ivax_lpid_reject_latch_delay_lclkr => [:ex3_ivax_lpid_reject_latch, :delay_lclkr]
  port :ex3_ivax_lpid_reject_latch_mpw1_b => [:ex3_ivax_lpid_reject_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_ivax_lpid_reject_latch, :mpw2_b]
  port :ex3_ivax_lpid_reject_latch_scin => [:ex3_ivax_lpid_reject_latch, :scin]
  port :ex3_ivax_lpid_reject_d => [:ex3_ivax_lpid_reject_latch, :din]
  port [:ex3_ivax_lpid_reject_latch, :scout] => :ex3_ivax_lpid_reject_latch_scout
  port [:ex3_ivax_lpid_reject_latch, :dout] => :ex3_ivax_lpid_reject_q

  instance :ex4_ivax_lpid_reject_latch, TriRlmregP13
  port :vdd => [:ex4_ivax_lpid_reject_latch, :vd]
  port :gnd => [:ex4_ivax_lpid_reject_latch, :gd]
  port :clk => [:ex4_ivax_lpid_reject_latch, :clk]
  port :rst => [:ex4_ivax_lpid_reject_latch, :rst]
  port :tiup => [:ex4_ivax_lpid_reject_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_ivax_lpid_reject_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_ivax_lpid_reject_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_ivax_lpid_reject_latch, :d_mode]
  port :pc_sg_0 => [:ex4_ivax_lpid_reject_latch, :sg]
  port :ex4_ivax_lpid_reject_latch_delay_lclkr => [:ex4_ivax_lpid_reject_latch, :delay_lclkr]
  port :ex4_ivax_lpid_reject_latch_mpw1_b => [:ex4_ivax_lpid_reject_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_ivax_lpid_reject_latch, :mpw2_b]
  port :ex4_ivax_lpid_reject_latch_scin => [:ex4_ivax_lpid_reject_latch, :scin]
  port :ex4_ivax_lpid_reject_d => [:ex4_ivax_lpid_reject_latch, :din]
  port [:ex4_ivax_lpid_reject_latch, :scout] => :ex4_ivax_lpid_reject_latch_scout
  port [:ex4_ivax_lpid_reject_latch, :dout] => :ex4_ivax_lpid_reject_q

  instance :local_snoop_reject_latch, TriRlmregP13
  port :vdd => [:local_snoop_reject_latch, :vd]
  port :gnd => [:local_snoop_reject_latch, :gd]
  port :clk => [:local_snoop_reject_latch, :clk]
  port :rst => [:local_snoop_reject_latch, :rst]
  port :tiup => [:local_snoop_reject_latch, :act]
  port :pc_func_slp_sl_force => [:local_snoop_reject_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:local_snoop_reject_latch, :thold_b]
  port :lcb_d_mode_dc => [:local_snoop_reject_latch, :d_mode]
  port :pc_sg_0 => [:local_snoop_reject_latch, :sg]
  port :local_snoop_reject_latch_delay_lclkr => [:local_snoop_reject_latch, :delay_lclkr]
  port :local_snoop_reject_latch_mpw1_b => [:local_snoop_reject_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:local_snoop_reject_latch, :mpw2_b]
  port :local_snoop_reject_latch_scin => [:local_snoop_reject_latch, :scin]
  port :local_snoop_reject_d => [:local_snoop_reject_latch, :din]
  port [:local_snoop_reject_latch, :scout] => :local_snoop_reject_latch_scout
  port [:local_snoop_reject_latch, :dout] => :local_snoop_reject_q

  instance :snoop_coming_latch, TriRlmregP19
  port :vdd => [:snoop_coming_latch, :vd]
  port :gnd => [:snoop_coming_latch, :gd]
  port :clk => [:snoop_coming_latch, :clk]
  port :rst => [:snoop_coming_latch, :rst]
  port :tiup => [:snoop_coming_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_coming_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_coming_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_coming_latch, :d_mode]
  port :pc_sg_0 => [:snoop_coming_latch, :sg]
  port :snoop_coming_latch_delay_lclkr => [:snoop_coming_latch, :delay_lclkr]
  port :snoop_coming_latch_mpw1_b => [:snoop_coming_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_coming_latch, :mpw2_b]
  port :snoop_coming_latch_scin => [:snoop_coming_latch, :scin]
  port :snoop_coming_d => [:snoop_coming_latch, :din]
  port [:snoop_coming_latch, :scout] => :snoop_coming_latch_scout
  port [:snoop_coming_latch, :dout] => :snoop_coming_q

  instance :snoop_valid_latch, TriRlmregP22
  port :vdd => [:snoop_valid_latch, :vd]
  port :gnd => [:snoop_valid_latch, :gd]
  port :clk => [:snoop_valid_latch, :clk]
  port :rst => [:snoop_valid_latch, :rst]
  port :tiup => [:snoop_valid_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_valid_latch, :d_mode]
  port :pc_sg_0 => [:snoop_valid_latch, :sg]
  port :snoop_valid_latch_delay_lclkr => [:snoop_valid_latch, :delay_lclkr]
  port :snoop_valid_latch_mpw1_b => [:snoop_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_valid_latch, :mpw2_b]
  port :snoop_valid_latch_scin => [:snoop_valid_latch, :scin]
  port :snoop_valid_d => [:snoop_valid_latch, :din]
  port [:snoop_valid_latch, :scout] => :snoop_valid_latch_scout
  port [:snoop_valid_latch, :dout] => :snoop_valid_q

  instance :snoop_attr_latch, TriRlmregP55
  port :vdd => [:snoop_attr_latch, :vd]
  port :gnd => [:snoop_attr_latch, :gd]
  port :clk => [:snoop_attr_latch, :clk]
  port :rst => [:snoop_attr_latch, :rst]
  port :snoop_attr_latch_act => [:snoop_attr_latch, :act]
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
  port :snoop_vpn_latch_act => [:snoop_vpn_latch, :act]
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
  port [:snoop_vpn_latch, :dout] => :snoop_vpn_latch_dout

  instance :snoop_attr_clone_latch, TriRlmregP57
  port :vdd => [:snoop_attr_clone_latch, :vd]
  port :gnd => [:snoop_attr_clone_latch, :gd]
  port :clk => [:snoop_attr_clone_latch, :clk]
  port :rst => [:snoop_attr_clone_latch, :rst]
  port :snoop_attr_clone_latch_act => [:snoop_attr_clone_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_attr_clone_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_attr_clone_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_attr_clone_latch, :d_mode]
  port :pc_sg_0 => [:snoop_attr_clone_latch, :sg]
  port :snoop_attr_clone_latch_delay_lclkr => [:snoop_attr_clone_latch, :delay_lclkr]
  port :snoop_attr_clone_latch_mpw1_b => [:snoop_attr_clone_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_attr_clone_latch, :mpw2_b]
  port :snoop_attr_clone_latch_scin => [:snoop_attr_clone_latch, :scin]
  port :snoop_attr_clone_d => [:snoop_attr_clone_latch, :din]
  port [:snoop_attr_clone_latch, :scout] => :snoop_attr_clone_latch_scout
  port [:snoop_attr_clone_latch, :dout] => :snoop_attr_clone_q

  instance :snoop_attr_tlb_spec_latch, TriRlmregP13
  port :vdd => [:snoop_attr_tlb_spec_latch, :vd]
  port :gnd => [:snoop_attr_tlb_spec_latch, :gd]
  port :clk => [:snoop_attr_tlb_spec_latch, :clk]
  port :rst => [:snoop_attr_tlb_spec_latch, :rst]
  port :snoop_attr_tlb_spec_latch_act => [:snoop_attr_tlb_spec_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_attr_tlb_spec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_attr_tlb_spec_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_attr_tlb_spec_latch, :d_mode]
  port :pc_sg_0 => [:snoop_attr_tlb_spec_latch, :sg]
  port :snoop_attr_tlb_spec_latch_delay_lclkr => [:snoop_attr_tlb_spec_latch, :delay_lclkr]
  port :snoop_attr_tlb_spec_latch_mpw1_b => [:snoop_attr_tlb_spec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_attr_tlb_spec_latch, :mpw2_b]
  port :snoop_attr_tlb_spec_latch_scin => [:snoop_attr_tlb_spec_latch, :scin]
  port :snoop_attr_tlb_spec_d => [:snoop_attr_tlb_spec_latch, :din]
  port [:snoop_attr_tlb_spec_latch, :scout] => :snoop_attr_tlb_spec_latch_scout
  port [:snoop_attr_tlb_spec_latch, :dout] => :snoop_attr_tlb_spec_q

  instance :snoop_vpn_clone_latch, TriRlmregP56
  port :vdd => [:snoop_vpn_clone_latch, :vd]
  port :gnd => [:snoop_vpn_clone_latch, :gd]
  port :clk => [:snoop_vpn_clone_latch, :clk]
  port :rst => [:snoop_vpn_clone_latch, :rst]
  port :snoop_vpn_clone_latch_act => [:snoop_vpn_clone_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_vpn_clone_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_vpn_clone_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_vpn_clone_latch, :d_mode]
  port :pc_sg_0 => [:snoop_vpn_clone_latch, :sg]
  port :snoop_vpn_clone_latch_delay_lclkr => [:snoop_vpn_clone_latch, :delay_lclkr]
  port :snoop_vpn_clone_latch_mpw1_b => [:snoop_vpn_clone_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_vpn_clone_latch, :mpw2_b]
  port :snoop_vpn_clone_latch_scin => [:snoop_vpn_clone_latch, :scin]
  port :snoop_vpn_clone_d => [:snoop_vpn_clone_latch, :din]
  port [:snoop_vpn_clone_latch, :scout] => :snoop_vpn_clone_latch_scout
  port [:snoop_vpn_clone_latch, :dout] => :snoop_vpn_clone_latch_dout

  instance :snoop_ack_latch, TriRlmregP22
  port :vdd => [:snoop_ack_latch, :vd]
  port :gnd => [:snoop_ack_latch, :gd]
  port :clk => [:snoop_ack_latch, :clk]
  port :rst => [:snoop_ack_latch, :rst]
  port :tiup => [:snoop_ack_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_ack_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_ack_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_ack_latch, :d_mode]
  port :pc_sg_0 => [:snoop_ack_latch, :sg]
  port :snoop_ack_latch_delay_lclkr => [:snoop_ack_latch, :delay_lclkr]
  port :snoop_ack_latch_mpw1_b => [:snoop_ack_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_ack_latch, :mpw2_b]
  port :snoop_ack_latch_scin => [:snoop_ack_latch, :scin]
  port :snoop_ack_d => [:snoop_ack_latch, :din]
  port [:snoop_ack_latch, :scout] => :snoop_ack_latch_scout
  port [:snoop_ack_latch, :dout] => :snoop_ack_q

  instance :mm_xu_quiesce_latch, TriRlmregP13
  port :vdd => [:mm_xu_quiesce_latch, :vd]
  port :gnd => [:mm_xu_quiesce_latch, :gd]
  port :clk => [:mm_xu_quiesce_latch, :clk]
  port :rst => [:mm_xu_quiesce_latch, :rst]
  port :tiup => [:mm_xu_quiesce_latch, :act]
  port :pc_func_slp_sl_force => [:mm_xu_quiesce_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_xu_quiesce_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_xu_quiesce_latch, :d_mode]
  port :pc_sg_0 => [:mm_xu_quiesce_latch, :sg]
  port :mm_xu_quiesce_latch_delay_lclkr => [:mm_xu_quiesce_latch, :delay_lclkr]
  port :mm_xu_quiesce_latch_mpw1_b => [:mm_xu_quiesce_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_xu_quiesce_latch, :mpw2_b]
  port :mm_xu_quiesce_latch_scin => [:mm_xu_quiesce_latch, :scin]
  port :mm_xu_quiesce_d => [:mm_xu_quiesce_latch, :din]
  port [:mm_xu_quiesce_latch, :scout] => :mm_xu_quiesce_latch_scout
  port [:mm_xu_quiesce_latch, :dout] => :mm_xu_quiesce_q

  instance :mm_pc_quiesce_latch, TriRlmregP16
  port :vdd => [:mm_pc_quiesce_latch, :vd]
  port :gnd => [:mm_pc_quiesce_latch, :gd]
  port :clk => [:mm_pc_quiesce_latch, :clk]
  port :rst => [:mm_pc_quiesce_latch, :rst]
  port :tiup => [:mm_pc_quiesce_latch, :act]
  port :pc_func_slp_sl_force => [:mm_pc_quiesce_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_pc_quiesce_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_pc_quiesce_latch, :d_mode]
  port :pc_sg_0 => [:mm_pc_quiesce_latch, :sg]
  port :mm_pc_quiesce_latch_delay_lclkr => [:mm_pc_quiesce_latch, :delay_lclkr]
  port :mm_pc_quiesce_latch_mpw1_b => [:mm_pc_quiesce_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_pc_quiesce_latch, :mpw2_b]
  port :mm_pc_quiesce_latch_scin => [:mm_pc_quiesce_latch, :scin]
  port :mm_pc_quiesce_d => [:mm_pc_quiesce_latch, :din]
  port [:mm_pc_quiesce_latch, :scout] => :mm_pc_quiesce_latch_scout
  port [:mm_pc_quiesce_latch, :dout] => :mm_pc_quiesce_q

  instance :an_ac_back_inv_latch, TriRlmregP17
  port :vdd => [:an_ac_back_inv_latch, :vd]
  port :gnd => [:an_ac_back_inv_latch, :gd]
  port :clk => [:an_ac_back_inv_latch, :clk]
  port :rst => [:an_ac_back_inv_latch, :rst]
  port :tiup => [:an_ac_back_inv_latch, :act]
  port :pc_func_slp_sl_force => [:an_ac_back_inv_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:an_ac_back_inv_latch, :thold_b]
  port :lcb_d_mode_dc => [:an_ac_back_inv_latch, :d_mode]
  port :pc_sg_0 => [:an_ac_back_inv_latch, :sg]
  port :an_ac_back_inv_latch_delay_lclkr => [:an_ac_back_inv_latch, :delay_lclkr]
  port :an_ac_back_inv_latch_mpw1_b => [:an_ac_back_inv_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:an_ac_back_inv_latch, :mpw2_b]
  port :an_ac_back_inv_latch_scin => [:an_ac_back_inv_latch, :scin]
  port :an_ac_back_inv_d => [:an_ac_back_inv_latch, :din]
  port [:an_ac_back_inv_latch, :scout] => :an_ac_back_inv_latch_scout
  port [:an_ac_back_inv_latch, :dout] => :an_ac_back_inv_q

  instance :an_ac_back_inv_addr_latch, TriRlmregP50
  port :vdd => [:an_ac_back_inv_addr_latch, :vd]
  port :gnd => [:an_ac_back_inv_addr_latch, :gd]
  port :clk => [:an_ac_back_inv_addr_latch, :clk]
  port :rst => [:an_ac_back_inv_addr_latch, :rst]
  port :tiup => [:an_ac_back_inv_addr_latch, :act]
  port :pc_func_slp_sl_force => [:an_ac_back_inv_addr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:an_ac_back_inv_addr_latch, :thold_b]
  port :lcb_d_mode_dc => [:an_ac_back_inv_addr_latch, :d_mode]
  port :pc_sg_0 => [:an_ac_back_inv_addr_latch, :sg]
  port :an_ac_back_inv_addr_latch_delay_lclkr => [:an_ac_back_inv_addr_latch, :delay_lclkr]
  port :an_ac_back_inv_addr_latch_mpw1_b => [:an_ac_back_inv_addr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:an_ac_back_inv_addr_latch, :mpw2_b]
  port :an_ac_back_inv_addr_latch_scin => [:an_ac_back_inv_addr_latch, :scin]
  port :an_ac_back_inv_addr_d => [:an_ac_back_inv_addr_latch, :din]
  port [:an_ac_back_inv_addr_latch, :scout] => :an_ac_back_inv_addr_latch_scout
  port [:an_ac_back_inv_addr_latch, :dout] => :an_ac_back_inv_addr_latch_dout

  instance :an_ac_back_inv_lpar_id_latch, TriRlmregP16
  port :vdd => [:an_ac_back_inv_lpar_id_latch, :vd]
  port :gnd => [:an_ac_back_inv_lpar_id_latch, :gd]
  port :clk => [:an_ac_back_inv_lpar_id_latch, :clk]
  port :rst => [:an_ac_back_inv_lpar_id_latch, :rst]
  port :tiup => [:an_ac_back_inv_lpar_id_latch, :act]
  port :pc_func_slp_sl_force => [:an_ac_back_inv_lpar_id_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:an_ac_back_inv_lpar_id_latch, :thold_b]
  port :lcb_d_mode_dc => [:an_ac_back_inv_lpar_id_latch, :d_mode]
  port :pc_sg_0 => [:an_ac_back_inv_lpar_id_latch, :sg]
  port :an_ac_back_inv_lpar_id_latch_delay_lclkr => [:an_ac_back_inv_lpar_id_latch, :delay_lclkr]
  port :an_ac_back_inv_lpar_id_latch_mpw1_b => [:an_ac_back_inv_lpar_id_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:an_ac_back_inv_lpar_id_latch, :mpw2_b]
  port :an_ac_back_inv_lpar_id_latch_scin => [:an_ac_back_inv_lpar_id_latch, :scin]
  port :an_ac_back_inv_lpar_id_d => [:an_ac_back_inv_lpar_id_latch, :din]
  port [:an_ac_back_inv_lpar_id_latch, :scout] => :an_ac_back_inv_lpar_id_latch_scout
  port [:an_ac_back_inv_lpar_id_latch, :dout] => :an_ac_back_inv_lpar_id_latch_dout

  instance :lsu_tokens_latch, TriRlmregP58
  port :vdd => [:lsu_tokens_latch, :vd]
  port :gnd => [:lsu_tokens_latch, :gd]
  port :clk => [:lsu_tokens_latch, :clk]
  port :rst => [:lsu_tokens_latch, :rst]
  port :tiup => [:lsu_tokens_latch, :act]
  port :pc_func_slp_sl_force => [:lsu_tokens_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lsu_tokens_latch, :thold_b]
  port :lcb_d_mode_dc => [:lsu_tokens_latch, :d_mode]
  port :pc_sg_0 => [:lsu_tokens_latch, :sg]
  port :lsu_tokens_latch_delay_lclkr => [:lsu_tokens_latch, :delay_lclkr]
  port :lsu_tokens_latch_mpw1_b => [:lsu_tokens_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lsu_tokens_latch, :mpw2_b]
  port :lsu_tokens_latch_scin => [:lsu_tokens_latch, :scin]
  port :lsu_tokens_d => [:lsu_tokens_latch, :din]
  port [:lsu_tokens_latch, :scout] => :lsu_tokens_latch_scout
  port [:lsu_tokens_latch, :dout] => :lsu_tokens_latch_dout

  instance :lsu_req_latch, TriRlmregP13
  port :vdd => [:lsu_req_latch, :vd]
  port :gnd => [:lsu_req_latch, :gd]
  port :clk => [:lsu_req_latch, :clk]
  port :rst => [:lsu_req_latch, :rst]
  port :tiup => [:lsu_req_latch, :act]
  port :pc_func_slp_sl_force => [:lsu_req_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lsu_req_latch, :thold_b]
  port :lcb_d_mode_dc => [:lsu_req_latch, :d_mode]
  port :pc_sg_0 => [:lsu_req_latch, :sg]
  port :lsu_req_latch_delay_lclkr => [:lsu_req_latch, :delay_lclkr]
  port :lsu_req_latch_mpw1_b => [:lsu_req_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lsu_req_latch, :mpw2_b]
  port :lsu_req_latch_scin => [:lsu_req_latch, :scin]
  port :lsu_req_d => [:lsu_req_latch, :din]
  port [:lsu_req_latch, :scout] => :lsu_req_latch_scout
  port [:lsu_req_latch, :dout] => :lsu_req_q

  instance :lsu_ttype_latch, TriRlmregP13
  port :vdd => [:lsu_ttype_latch, :vd]
  port :gnd => [:lsu_ttype_latch, :gd]
  port :clk => [:lsu_ttype_latch, :clk]
  port :rst => [:lsu_ttype_latch, :rst]
  port :tiup => [:lsu_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:lsu_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lsu_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:lsu_ttype_latch, :d_mode]
  port :pc_sg_0 => [:lsu_ttype_latch, :sg]
  port :lsu_ttype_latch_delay_lclkr => [:lsu_ttype_latch, :delay_lclkr]
  port :lsu_ttype_latch_mpw1_b => [:lsu_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lsu_ttype_latch, :mpw2_b]
  port :lsu_ttype_latch_scin => [:lsu_ttype_latch, :scin]
  port :lsu_ttype_d => [:lsu_ttype_latch, :din]
  port [:lsu_ttype_latch, :scout] => :lsu_ttype_latch_scout
  port [:lsu_ttype_latch, :dout] => :lsu_ttype_latch_dout

  instance :lsu_ubits_latch, TriRlmregP14
  port :vdd => [:lsu_ubits_latch, :vd]
  port :gnd => [:lsu_ubits_latch, :gd]
  port :clk => [:lsu_ubits_latch, :clk]
  port :rst => [:lsu_ubits_latch, :rst]
  port :tiup => [:lsu_ubits_latch, :act]
  port :pc_func_slp_sl_force => [:lsu_ubits_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lsu_ubits_latch, :thold_b]
  port :lcb_d_mode_dc => [:lsu_ubits_latch, :d_mode]
  port :pc_sg_0 => [:lsu_ubits_latch, :sg]
  port :lsu_ubits_latch_delay_lclkr => [:lsu_ubits_latch, :delay_lclkr]
  port :lsu_ubits_latch_mpw1_b => [:lsu_ubits_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lsu_ubits_latch, :mpw2_b]
  port :lsu_ubits_latch_scin => [:lsu_ubits_latch, :scin]
  port :lsu_ubits_d => [:lsu_ubits_latch, :din]
  port [:lsu_ubits_latch, :scout] => :lsu_ubits_latch_scout
  port [:lsu_ubits_latch, :dout] => :lsu_ubits_latch_dout

  instance :lsu_wimge_latch, TriRlmregP19
  port :vdd => [:lsu_wimge_latch, :vd]
  port :gnd => [:lsu_wimge_latch, :gd]
  port :clk => [:lsu_wimge_latch, :clk]
  port :rst => [:lsu_wimge_latch, :rst]
  port :tiup => [:lsu_wimge_latch, :act]
  port :pc_func_slp_sl_force => [:lsu_wimge_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lsu_wimge_latch, :thold_b]
  port :lcb_d_mode_dc => [:lsu_wimge_latch, :d_mode]
  port :pc_sg_0 => [:lsu_wimge_latch, :sg]
  port :lsu_wimge_latch_delay_lclkr => [:lsu_wimge_latch, :delay_lclkr]
  port :lsu_wimge_latch_mpw1_b => [:lsu_wimge_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lsu_wimge_latch, :mpw2_b]
  port :lsu_wimge_latch_scin => [:lsu_wimge_latch, :scin]
  port :lsu_wimge_d => [:lsu_wimge_latch, :din]
  port [:lsu_wimge_latch, :scout] => :lsu_wimge_latch_scout
  port [:lsu_wimge_latch, :dout] => :lsu_wimge_latch_dout

  instance :lsu_addr_latch, TriRlmregP50
  port :vdd => [:lsu_addr_latch, :vd]
  port :gnd => [:lsu_addr_latch, :gd]
  port :clk => [:lsu_addr_latch, :clk]
  port :rst => [:lsu_addr_latch, :rst]
  port :tiup => [:lsu_addr_latch, :act]
  port :pc_func_slp_sl_force => [:lsu_addr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lsu_addr_latch, :thold_b]
  port :lcb_d_mode_dc => [:lsu_addr_latch, :d_mode]
  port :pc_sg_0 => [:lsu_addr_latch, :sg]
  port :lsu_addr_latch_delay_lclkr => [:lsu_addr_latch, :delay_lclkr]
  port :lsu_addr_latch_mpw1_b => [:lsu_addr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lsu_addr_latch, :mpw2_b]
  port :lsu_addr_latch_scin => [:lsu_addr_latch, :scin]
  port :lsu_addr_d => [:lsu_addr_latch, :din]
  port [:lsu_addr_latch, :scout] => :lsu_addr_latch_scout
  port [:lsu_addr_latch, :dout] => :lsu_addr_latch_dout

  instance :lsu_lpid_latch, TriRlmregP16
  port :vdd => [:lsu_lpid_latch, :vd]
  port :gnd => [:lsu_lpid_latch, :gd]
  port :clk => [:lsu_lpid_latch, :clk]
  port :rst => [:lsu_lpid_latch, :rst]
  port :tiup => [:lsu_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lsu_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lsu_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lsu_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lsu_lpid_latch, :sg]
  port :lsu_lpid_latch_delay_lclkr => [:lsu_lpid_latch, :delay_lclkr]
  port :lsu_lpid_latch_mpw1_b => [:lsu_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lsu_lpid_latch, :mpw2_b]
  port :lsu_lpid_latch_scin => [:lsu_lpid_latch, :scin]
  port :lsu_lpid_d => [:lsu_lpid_latch, :din]
  port [:lsu_lpid_latch, :scout] => :lsu_lpid_latch_scout
  port [:lsu_lpid_latch, :dout] => :lsu_lpid_latch_dout

  instance :lsu_ind_latch, TriRlmlatchP
  port :vdd => [:lsu_ind_latch, :vd]
  port :gnd => [:lsu_ind_latch, :gd]
  port :clk => [:lsu_ind_latch, :clk]
  port :rst => [:lsu_ind_latch, :rst]
  port :tiup => [:lsu_ind_latch, :act]
  port :pc_func_slp_sl_force => [:lsu_ind_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lsu_ind_latch, :thold_b]
  port :lcb_d_mode_dc => [:lsu_ind_latch, :d_mode]
  port :pc_sg_0 => [:lsu_ind_latch, :sg]
  port :lsu_ind_latch_delay_lclkr => [:lsu_ind_latch, :delay_lclkr]
  port :lsu_ind_latch_mpw1_b => [:lsu_ind_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lsu_ind_latch, :mpw2_b]
  port :lsu_ind_latch_scin => [:lsu_ind_latch, :scin]
  port :lsu_ind_d => [:lsu_ind_latch, :din]
  port [:lsu_ind_latch, :scout] => :lsu_ind_latch_scout
  port [:lsu_ind_latch, :dout] => :lsu_ind_q

  instance :lsu_gs_latch, TriRlmlatchP
  port :vdd => [:lsu_gs_latch, :vd]
  port :gnd => [:lsu_gs_latch, :gd]
  port :clk => [:lsu_gs_latch, :clk]
  port :rst => [:lsu_gs_latch, :rst]
  port :tiup => [:lsu_gs_latch, :act]
  port :pc_func_slp_sl_force => [:lsu_gs_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lsu_gs_latch, :thold_b]
  port :lcb_d_mode_dc => [:lsu_gs_latch, :d_mode]
  port :pc_sg_0 => [:lsu_gs_latch, :sg]
  port :lsu_gs_latch_delay_lclkr => [:lsu_gs_latch, :delay_lclkr]
  port :lsu_gs_latch_mpw1_b => [:lsu_gs_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lsu_gs_latch, :mpw2_b]
  port :lsu_gs_latch_scin => [:lsu_gs_latch, :scin]
  port :lsu_gs_d => [:lsu_gs_latch, :din]
  port [:lsu_gs_latch, :scout] => :lsu_gs_latch_scout
  port [:lsu_gs_latch, :dout] => :lsu_gs_q

  instance :lsu_lbit_latch, TriRlmlatchP
  port :vdd => [:lsu_lbit_latch, :vd]
  port :gnd => [:lsu_lbit_latch, :gd]
  port :clk => [:lsu_lbit_latch, :clk]
  port :rst => [:lsu_lbit_latch, :rst]
  port :tiup => [:lsu_lbit_latch, :act]
  port :pc_func_slp_sl_force => [:lsu_lbit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lsu_lbit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lsu_lbit_latch, :d_mode]
  port :pc_sg_0 => [:lsu_lbit_latch, :sg]
  port :lsu_lbit_latch_delay_lclkr => [:lsu_lbit_latch, :delay_lclkr]
  port :lsu_lbit_latch_mpw1_b => [:lsu_lbit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lsu_lbit_latch, :mpw2_b]
  port :lsu_lbit_latch_scin => [:lsu_lbit_latch, :scin]
  port :lsu_lbit_d => [:lsu_lbit_latch, :din]
  port [:lsu_lbit_latch, :scout] => :lsu_lbit_latch_scout
  port [:lsu_lbit_latch, :dout] => :lsu_lbit_q

  instance :power_managed_latch, TriRlmregP14
  port :vdd => [:power_managed_latch, :vd]
  port :gnd => [:power_managed_latch, :gd]
  port :clk => [:power_managed_latch, :clk]
  port :rst => [:power_managed_latch, :rst]
  port :tiup => [:power_managed_latch, :act]
  port :pc_func_slp_sl_force => [:power_managed_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:power_managed_latch, :thold_b]
  port :lcb_d_mode_dc => [:power_managed_latch, :d_mode]
  port :pc_sg_0 => [:power_managed_latch, :sg]
  port :power_managed_latch_delay_lclkr => [:power_managed_latch, :delay_lclkr]
  port :power_managed_latch_mpw1_b => [:power_managed_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:power_managed_latch, :mpw2_b]
  port :power_managed_latch_scin => [:power_managed_latch, :scin]
  port :power_managed_d => [:power_managed_latch, :din]
  port [:power_managed_latch, :scout] => :power_managed_latch_scout
  port [:power_managed_latch, :dout] => :power_managed_q

  instance :cswitch_latch, TriRlmregP14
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
  port [:cswitch_latch, :scout] => :cswitch_latch_scout
  port [:cswitch_latch, :dout] => :cswitch_q

  instance :tlbwe_back_inv_latch, TriRlmregP14
  port :vdd => [:tlbwe_back_inv_latch, :vd]
  port :gnd => [:tlbwe_back_inv_latch, :gd]
  port :clk => [:tlbwe_back_inv_latch, :clk]
  port :rst => [:tlbwe_back_inv_latch, :rst]
  port :tiup => [:tlbwe_back_inv_latch, :act]
  port :pc_func_slp_sl_force => [:tlbwe_back_inv_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlbwe_back_inv_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlbwe_back_inv_latch, :d_mode]
  port :pc_sg_0 => [:tlbwe_back_inv_latch, :sg]
  port :tlbwe_back_inv_latch_delay_lclkr => [:tlbwe_back_inv_latch, :delay_lclkr]
  port :tlbwe_back_inv_latch_mpw1_b => [:tlbwe_back_inv_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlbwe_back_inv_latch, :mpw2_b]
  port :tlbwe_back_inv_latch_scin => [:tlbwe_back_inv_latch, :scin]
  port :tlbwe_back_inv_d => [:tlbwe_back_inv_latch, :din]
  port [:tlbwe_back_inv_latch, :scout] => :tlbwe_back_inv_latch_scout
  port [:tlbwe_back_inv_latch, :dout] => :tlbwe_back_inv_latch_dout

  instance :tlbwe_back_inv_addr_latch, TriRlmregP56
  port :vdd => [:tlbwe_back_inv_addr_latch, :vd]
  port :gnd => [:tlbwe_back_inv_addr_latch, :gd]
  port :clk => [:tlbwe_back_inv_addr_latch, :clk]
  port :rst => [:tlbwe_back_inv_addr_latch, :rst]
  port :tiup => [:tlbwe_back_inv_addr_latch, :act]
  port :pc_func_slp_sl_force => [:tlbwe_back_inv_addr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlbwe_back_inv_addr_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlbwe_back_inv_addr_latch, :d_mode]
  port :pc_sg_0 => [:tlbwe_back_inv_addr_latch, :sg]
  port :tlbwe_back_inv_addr_latch_delay_lclkr => [:tlbwe_back_inv_addr_latch, :delay_lclkr]
  port :tlbwe_back_inv_addr_latch_mpw1_b => [:tlbwe_back_inv_addr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlbwe_back_inv_addr_latch, :mpw2_b]
  port :tlbwe_back_inv_addr_latch_scin => [:tlbwe_back_inv_addr_latch, :scin]
  port :tlbwe_back_inv_addr_d => [:tlbwe_back_inv_addr_latch, :din]
  port [:tlbwe_back_inv_addr_latch, :scout] => :tlbwe_back_inv_addr_latch_scout
  port [:tlbwe_back_inv_addr_latch, :dout] => :tlbwe_back_inv_addr_latch_dout

  instance :tlbwe_back_inv_attr_latch, TriRlmregP55
  port :vdd => [:tlbwe_back_inv_attr_latch, :vd]
  port :gnd => [:tlbwe_back_inv_attr_latch, :gd]
  port :clk => [:tlbwe_back_inv_attr_latch, :clk]
  port :rst => [:tlbwe_back_inv_attr_latch, :rst]
  port :tiup => [:tlbwe_back_inv_attr_latch, :act]
  port :pc_func_slp_sl_force => [:tlbwe_back_inv_attr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlbwe_back_inv_attr_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlbwe_back_inv_attr_latch, :d_mode]
  port :pc_sg_0 => [:tlbwe_back_inv_attr_latch, :sg]
  port :tlbwe_back_inv_attr_latch_delay_lclkr => [:tlbwe_back_inv_attr_latch, :delay_lclkr]
  port :tlbwe_back_inv_attr_latch_mpw1_b => [:tlbwe_back_inv_attr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlbwe_back_inv_attr_latch, :mpw2_b]
  port :tlbwe_back_inv_attr_latch_scin => [:tlbwe_back_inv_attr_latch, :scin]
  port :tlbwe_back_inv_attr_d => [:tlbwe_back_inv_attr_latch, :din]
  port [:tlbwe_back_inv_attr_latch, :scout] => :tlbwe_back_inv_attr_latch_scout
  port [:tlbwe_back_inv_attr_latch, :dout] => :tlbwe_back_inv_attr_q

  instance :inv_seq_inprogress_latch, TriRlmregP3
  port :vdd => [:inv_seq_inprogress_latch, :vd]
  port :gnd => [:inv_seq_inprogress_latch, :gd]
  port :clk => [:inv_seq_inprogress_latch, :clk]
  port :rst => [:inv_seq_inprogress_latch, :rst]
  port :tiup => [:inv_seq_inprogress_latch, :act]
  port :pc_func_slp_sl_force => [:inv_seq_inprogress_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:inv_seq_inprogress_latch, :thold_b]
  port :lcb_d_mode_dc => [:inv_seq_inprogress_latch, :d_mode]
  port :pc_sg_0 => [:inv_seq_inprogress_latch, :sg]
  port :inv_seq_inprogress_latch_delay_lclkr => [:inv_seq_inprogress_latch, :delay_lclkr]
  port :inv_seq_inprogress_latch_mpw1_b => [:inv_seq_inprogress_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:inv_seq_inprogress_latch, :mpw2_b]
  port :inv_seq_inprogress_latch_scin => [:inv_seq_inprogress_latch, :scin]
  port :inv_seq_inprogress_d => [:inv_seq_inprogress_latch, :din]
  port [:inv_seq_inprogress_latch, :scout] => :inv_seq_inprogress_latch_scout
  port [:inv_seq_inprogress_latch, :dout] => :inv_seq_inprogress_q

  instance :xu_mm_ccr2_notlb_latch, TriRlmregP59
  port :vdd => [:xu_mm_ccr2_notlb_latch, :vd]
  port :gnd => [:xu_mm_ccr2_notlb_latch, :gd]
  port :clk => [:xu_mm_ccr2_notlb_latch, :clk]
  port :rst => [:xu_mm_ccr2_notlb_latch, :rst]
  port :tiup => [:xu_mm_ccr2_notlb_latch, :act]
  port :pc_func_slp_sl_force => [:xu_mm_ccr2_notlb_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_mm_ccr2_notlb_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_mm_ccr2_notlb_latch, :d_mode]
  port :pc_sg_0 => [:xu_mm_ccr2_notlb_latch, :sg]
  port :xu_mm_ccr2_notlb_latch_delay_lclkr => [:xu_mm_ccr2_notlb_latch, :delay_lclkr]
  port :xu_mm_ccr2_notlb_latch_mpw1_b => [:xu_mm_ccr2_notlb_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_mm_ccr2_notlb_latch, :mpw2_b]
  port :xu_mm_ccr2_notlb_latch_scin => [:xu_mm_ccr2_notlb_latch, :scin]
  port :xu_mm_ccr2_notlb_d => [:xu_mm_ccr2_notlb_latch, :din]
  port [:xu_mm_ccr2_notlb_latch, :scout] => :xu_mm_ccr2_notlb_latch_scout
  port [:xu_mm_ccr2_notlb_latch, :dout] => :xu_mm_ccr2_notlb_q

  instance :spare_latch, TriRlmregP47
  port :vdd => [:spare_latch, :vd]
  port :gnd => [:spare_latch, :gd]
  port :clk => [:spare_latch, :clk]
  port :rst => [:spare_latch, :rst]
  port :tiup => [:spare_latch, :act]
  port :pc_func_slp_sl_force => [:spare_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spare_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_latch, :d_mode]
  port :pc_sg_0 => [:spare_latch, :sg]
  port :spare_latch_delay_lclkr => [:spare_latch, :delay_lclkr]
  port :spare_latch_mpw1_b => [:spare_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_latch, :mpw2_b]
  port :spare_latch_scin => [:spare_latch, :scin]
  port :spare_q => [:spare_latch, :din]
  port [:spare_latch, :scout] => :spare_latch_scout
  port [:spare_latch, :dout] => :spare_q

  instance :epcr_dgtmi_latch, TriRegk60
  port :vdd => [:epcr_dgtmi_latch, :vd]
  port :gnd => [:epcr_dgtmi_latch, :gd]
  port :clk => [:epcr_dgtmi_latch, :clk]
  port :rst => [:epcr_dgtmi_latch, :rst]
  port :tiup => [:epcr_dgtmi_latch, :act]
  port :pc_func_slp_nsl_force => [:epcr_dgtmi_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:epcr_dgtmi_latch, :thold_b]
  port :lcb_d_mode_dc => [:epcr_dgtmi_latch, :d_mode]
  port :pc_sg_0 => [:epcr_dgtmi_latch, :sg]
  port :epcr_dgtmi_latch_delay_lclkr => [:epcr_dgtmi_latch, :delay_lclkr]
  port :epcr_dgtmi_latch_mpw1_b => [:epcr_dgtmi_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:epcr_dgtmi_latch, :mpw2_b]
  port :epcr_dgtmi_latch_scin => [:epcr_dgtmi_latch, :scin]
  port :xu_mm_spr_epcr_dgtmi => [:epcr_dgtmi_latch, :din]
  port [:epcr_dgtmi_latch, :dout] => :xu_mm_epcr_dgtmi_q

  instance :lpidr_latch, TriRegk61
  port :vdd => [:lpidr_latch, :vd]
  port :gnd => [:lpidr_latch, :gd]
  port :clk => [:lpidr_latch, :clk]
  port :rst => [:lpidr_latch, :rst]
  port :tiup => [:lpidr_latch, :act]
  port :pc_func_slp_nsl_force => [:lpidr_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:lpidr_latch, :thold_b]
  port :lcb_d_mode_dc => [:lpidr_latch, :d_mode]
  port :pc_sg_0 => [:lpidr_latch, :sg]
  port :lpidr_latch_delay_lclkr => [:lpidr_latch, :delay_lclkr]
  port :lpidr_latch_mpw1_b => [:lpidr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lpidr_latch, :mpw2_b]
  port :lpidr_latch_scin => [:lpidr_latch, :scin]
  port :lpidr => [:lpidr_latch, :din]
  port [:lpidr_latch, :dout] => :lpidr_q

  instance :mmucr1_latch, TriRegk61
  port :vdd => [:mmucr1_latch, :vd]
  port :gnd => [:mmucr1_latch, :gd]
  port :clk => [:mmucr1_latch, :clk]
  port :rst => [:mmucr1_latch, :rst]
  port :tiup => [:mmucr1_latch, :act]
  port :pc_func_slp_nsl_force => [:mmucr1_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:mmucr1_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr1_latch, :d_mode]
  port :pc_sg_0 => [:mmucr1_latch, :sg]
  port :mmucr1_latch_delay_lclkr => [:mmucr1_latch, :delay_lclkr]
  port :mmucr1_latch_mpw1_b => [:mmucr1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr1_latch, :mpw2_b]
  port :mmucr1_latch_scin => [:mmucr1_latch, :scin]
  port :mmucr1 => [:mmucr1_latch, :din]
  port [:mmucr1_latch, :dout] => :mmucr1_q

  instance :mmucr1_csinv_latch, TriRegk60
  port :vdd => [:mmucr1_csinv_latch, :vd]
  port :gnd => [:mmucr1_csinv_latch, :gd]
  port :clk => [:mmucr1_csinv_latch, :clk]
  port :rst => [:mmucr1_csinv_latch, :rst]
  port :tiup => [:mmucr1_csinv_latch, :act]
  port :pc_func_slp_nsl_force => [:mmucr1_csinv_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:mmucr1_csinv_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr1_csinv_latch, :d_mode]
  port :pc_sg_0 => [:mmucr1_csinv_latch, :sg]
  port :mmucr1_csinv_latch_delay_lclkr => [:mmucr1_csinv_latch, :delay_lclkr]
  port :mmucr1_csinv_latch_mpw1_b => [:mmucr1_csinv_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr1_csinv_latch, :mpw2_b]
  port :mmucr1_csinv_latch_scin => [:mmucr1_csinv_latch, :scin]
  port :mmucr1_csinv => [:mmucr1_csinv_latch, :din]
  port [:mmucr1_csinv_latch, :dout] => :mmucr1_csinv_q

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
    xu_mm_ccr2_notlb_d <= xu_mm_ccr2_notlb.replicate(13)
    mm_xu_quiesce <= mm_xu_quiesce_q
    mm_xu_quiesce_d <= (((tlb_req_quiesce & tlb_ctl_quiesce) & htw_quiesce) & (~inval_quiesce_b))
    inval_quiesce_b <= (ex6_valid_q | (inv_seq_tlbwe_inprogress.replicate(2) & tlbwe_back_inv_q[3..2]))
    mm_pc_tlb_req_quiesce <= mm_pc_quiesce_q[7..6]
    mm_pc_tlb_ctl_quiesce <= mm_pc_quiesce_q[5..4]
    mm_pc_htw_quiesce <= mm_pc_quiesce_q[3..2]
    mm_pc_inval_quiesce <= mm_pc_quiesce_q[1..0]
    ex1_valid_d <= (xu_mm_rf1_val & (~xu_rf1_flush))
    ex1_ttype_d <= cat(xu_mm_rf1_is_tlbilx, xu_mm_rf1_is_tlbivax, xu_mm_rf1_is_eratilx, xu_mm_rf1_is_erativax)
    ex1_t_d <= xu_mm_rf1_t
    ex2_valid_d <= (ex1_valid_q & (~xu_ex1_flush))
    ex2_rs_is_d <= xu_mm_ex1_rs_is
    ex2_state_d <= ex1_state_q
    ex2_t_d <= ex1_t_q
    _ex3_ea_hold_1 = ((reduce_or(ex3_valid_q) & reduce_or(ex3_ttype_q[5..2])) | (reduce_or(ex4_valid_q) & reduce_or(ex4_ttype_q[5..2])))
    ex3_ea_hold <= ((_ex3_ea_hold_1 | (reduce_or(ex5_valid_q) & reduce_or(ex5_ttype_q[5..2]))) | (reduce_or(ex6_valid_q) & reduce_or(ex6_ttype_q[5..2])))
    ex3_ea_d <= ((ex3_ea_q & ex3_ea_hold.replicate(64)) | (xu_mm_ex2_eff_addr & (~ex3_ea_hold).replicate(64)))
    ex2_hv_state <= ((~ex2_state_q[1]) & (~ex2_state_q[0]))
    ex2_priv_state <= (~ex2_state_q[0])
    ex2_dgtmi_state <= reduce_or((ex2_valid_q & xu_mm_epcr_dgtmi_q))
    ex3_valid_d <= (ex2_valid_q & (~xu_ex2_flush))
    ex3_rs_is_d <= ex2_rs_is_q
    ex3_state_d <= ex2_state_q
    ex3_t_d <= ex2_t_q
    _ex3_flush_req_d_2 = ((reduce_or(ex3_valid_q) == lit(1, width: 1)) & (reduce_or(ex3_ttype_q[5..2]) == lit(1, width: 1)))
    _ex3_flush_req_d_3 = ((reduce_or(ex4_valid_q) == lit(1, width: 1)) & (reduce_or(ex4_ttype_q[5..2]) == lit(1, width: 1)))
    _ex3_flush_req_d_4 = ((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (reduce_or(ex5_ttype_q[5..2]) == lit(1, width: 1)))
    _ex3_flush_req_d_5 = ((((inv_seq_idle == lit(0, width: 1)) | _ex3_flush_req_d_2) | _ex3_flush_req_d_3) | _ex3_flush_req_d_4)
    _ex3_flush_req_d_6 = ((reduce_or(ex6_valid_q) == lit(1, width: 1)) & (reduce_or(ex6_ttype_q[5..2]) == lit(1, width: 1)))
    ex3_flush_req_d <= mux(((ex2_ttype_q[5..2] != lit(0, width: 4)) & (_ex3_flush_req_d_5 | _ex3_flush_req_d_6)), (ex2_valid_q & (~xu_ex2_flush)), tlb_ctl_ex2_flush_req)
    ex4_valid_d <= ((((ex3_valid_q & (~xu_ex3_flush)) & (~ex3_flush_req_q)) & (~ex3_illeg_instr_q)) & (~ex3_ivax_lpid_reject_q))
    ex4_ttype_d <= ex3_ttype_q
    ex4_rs_is_d <= ex3_rs_is_q
    ex4_state_d <= ex3_state_q
    ex4_t_d <= ex3_t_q
    ex5_valid_d <= (ex4_valid_q & (~xu_ex4_flush))
    ex5_ttype_d <= ex4_ttype_q
    ex5_rs_is_d <= ex4_rs_is_q
    ex5_state_d <= ex4_state_q
    ex5_t_d <= ex4_t_q
    ex5_hv_state <= ((~ex5_state_q[1]) & (~ex5_state_q[0]))
    ex5_priv_state <= (~ex5_state_q[0])
    ex5_dgtmi_state <= reduce_or((ex5_valid_q & xu_mm_epcr_dgtmi_q))
    _ex6_valid_d_7 = (((ex5_ttype_q[5] == lit(1, width: 1)) & (ex5_priv_state == lit(1, width: 1))) & (ex5_dgtmi_state == lit(0, width: 1)))
    _ex6_valid_d_8 = (((ex5_ttype_q[5] == lit(1, width: 1)) & (ex5_hv_state == lit(1, width: 1))) & (ex5_dgtmi_state == lit(1, width: 1)))
    _ex6_valid_d_9 = ((_ex6_valid_d_7 | _ex6_valid_d_8) | ((reduce_or(ex5_ttype_q[4..2]) == lit(1, width: 1)) & (ex5_hv_state == lit(1, width: 1))))
    _ex6_valid_d_10 = mux(((reduce_or(ex6_valid_q) == lit(0, width: 1)) & _ex6_valid_d_9), (ex5_valid_q & (~xu_ex5_flush)), ex6_valid_q)
    ex6_valid_d <= mux((inv_seq_local_done == lit(1, width: 1)), lit(0, width: 2), _ex6_valid_d_10)
    ex6_ttype_d <= mux((_ex3_flush_req_d_4 & (reduce_or(ex6_valid_q) == lit(0, width: 1))), ex5_ttype_q, ex6_ttype_q)
    _ex6_isel_d_11 = (((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_ttype_q[2] == lit(1, width: 1))) & (ex5_rs_is_q[7..6] == lit(2, width: 2)))
    _ex6_isel_d_12 = (((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_ttype_q[2] == lit(1, width: 1))) & (ex5_rs_is_q[7..6] != lit(2, width: 2)))
    _ex6_isel_d_13 = (((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_ttype_q[3] == lit(1, width: 1))) & (reduce_or(ex6_valid_q) == lit(0, width: 1)))
    _ex6_isel_d_14 = (((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_ttype_q[4] == lit(1, width: 1))) & (reduce_or(ex6_valid_q) == lit(0, width: 1)))
    _ex6_isel_d_15 = (((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_ttype_q[5] == lit(1, width: 1))) & (reduce_or(ex6_valid_q) == lit(0, width: 1)))
    _ex6_isel_d_16 = mux(_ex6_isel_d_13, ex5_t_q, mux(_ex6_isel_d_14, lit(3, width: 3), mux(_ex6_isel_d_15, ex5_t_q, ex6_isel_q)))
    _ex6_isel_d_17 = mux((_ex6_isel_d_12 & (reduce_or(ex6_valid_q) == lit(0, width: 1))), cat(lit(0, width: 1), ex5_rs_is_q[7..6]), _ex6_isel_d_16)
    ex6_isel_d <= mux((_ex6_isel_d_11 & (reduce_or(ex6_valid_q) == lit(0, width: 1))), cat(lit(1, width: 1), ex5_rs_is_q[5..4]), _ex6_isel_d_17)
    _ex6_size_d_18 = (((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_ttype_q[2] == lit(1, width: 1))) & (reduce_or(ex6_valid_q) == lit(0, width: 1)))
    _ex6_size_d_19 = (((ex5_valid_q[1] == lit(1, width: 1)) & (ex5_ttype_q[5..4] != lit(0, width: 2))) & (reduce_or(ex6_valid_q) == lit(0, width: 1)))
    _ex6_size_d_20 = (((ex5_valid_q[0] == lit(1, width: 1)) & (ex5_ttype_q[5..4] != lit(0, width: 2))) & (reduce_or(ex6_valid_q) == lit(0, width: 1)))
    _ex6_size_d_21 = mux(_ex6_isel_d_13, lit(0, width: 4), mux(_ex6_size_d_19, mas6_0_isize, mux(_ex6_size_d_20, mas6_1_isize, ex6_size_q)))
    ex6_size_d <= mux(_ex6_size_d_18, ex5_rs_is_q[3..0], _ex6_size_d_21)
    _ex6_size_large_22 = (((ex6_size_q == lit(3, width: 4)) | (ex6_size_q == lit(5, width: 4))) | (ex6_size_q == lit(7, width: 4)))
    ex6_size_large <= ((_ex6_size_large_22 | (ex6_size_q == lit(9, width: 4))) | (ex6_size_q == lit(10, width: 4)))
    _ex6_gs_d_23 = (((ex5_valid_q[1] == lit(1, width: 1)) & (reduce_or(ex5_ttype_q[3..2]) == lit(1, width: 1))) & (reduce_or(ex6_valid_q) == lit(0, width: 1)))
    _ex6_gs_d_24 = (((ex5_valid_q[1] == lit(1, width: 1)) & (reduce_or(ex5_ttype_q[5..4]) == lit(1, width: 1))) & (reduce_or(ex6_valid_q) == lit(0, width: 1)))
    _ex6_gs_d_25 = (((ex5_valid_q[0] == lit(1, width: 1)) & (reduce_or(ex5_ttype_q[3..2]) == lit(1, width: 1))) & (reduce_or(ex6_valid_q) == lit(0, width: 1)))
    _ex6_gs_d_26 = (((ex5_valid_q[0] == lit(1, width: 1)) & (reduce_or(ex5_ttype_q[5..4]) == lit(1, width: 1))) & (reduce_or(ex6_valid_q) == lit(0, width: 1)))
    _ex6_gs_d_27 = mux(_ex6_gs_d_24, mas5_0_sgs, mux(_ex6_gs_d_25, mmucr0_1[17], mux(_ex6_gs_d_26, mas5_1_sgs, ex6_gs_q)))
    ex6_gs_d <= mux(_ex6_gs_d_23, mmucr0_0[17], _ex6_gs_d_27)
    _ex6_ts_d_28 = mux(_ex6_gs_d_24, mas6_0_sas, mux(_ex6_gs_d_25, mmucr0_1[16], mux(_ex6_gs_d_26, mas6_1_sas, ex6_ts_q)))
    ex6_ts_d <= mux(_ex6_gs_d_23, mmucr0_0[16], _ex6_ts_d_28)
    _ex6_ind_d_29 = mux(_ex6_gs_d_24, mas6_0_sind, mux(_ex6_gs_d_25, lit(0, width: 1), mux(_ex6_gs_d_26, mas6_1_sind, ex6_ind_q)))
    ex6_ind_d <= mux(_ex6_gs_d_23, lit(0, width: 1), _ex6_ind_d_29)
    _ex6_pid_d_30 = mux(_ex6_gs_d_24, mas6_0_spid, mux(_ex6_gs_d_25, mmucr0_1[13..0], mux(_ex6_gs_d_26, mas6_1_spid, ex6_pid_q)))
    ex6_pid_d <= mux(_ex6_gs_d_23, mmucr0_0[13..0], _ex6_pid_d_30)
    _ex6_lpid_d_31 = ((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (reduce_or(ex5_ttype_q[3..2]) == lit(1, width: 1)))
    ex6_lpid_d <= mux((_ex6_lpid_d_31 & (reduce_or(ex6_valid_q) == lit(0, width: 1))), lpidr_q, mux(_ex6_gs_d_24, mas5_0_slpid, mux(_ex6_gs_d_26, mas5_1_slpid, ex6_lpid_q)))
    ex1_itag_d <= xu_mm_rf1_itag
    ex2_itag_d <= ex1_itag_q
    ex3_itag_d <= ex2_itag_q
    ex4_itag_d <= ex3_itag_q
    ex5_itag_d <= ex4_itag_q
    ex6_itag_d <= mux((_ex3_flush_req_d_4 & (reduce_or(ex6_valid_q) == lit(0, width: 1))), ex5_itag_q, ex6_itag_q)
    _local_barrier_d_32 = mux((inv_seq_local_barrier_set == lit(1, width: 1)), (ex6_valid_q | local_barrier_q), local_barrier_q)
    local_barrier_d <= mux((inv_seq_local_barrier_done == lit(1, width: 1)), (local_barrier_q & (~ex6_valid_q)), _local_barrier_d_32)
    _global_barrier_d_33 = (((inv_seq_global_barrier_done == lit(1, width: 1)) & (an_ac_back_inv_q[1] == lit(1, width: 1))) | (inval_snoop_local_reject == lit(1, width: 1)))
    _global_barrier_d_34 = mux((inv_seq_global_barrier_set == lit(1, width: 1)), (ex6_valid_q | global_barrier_q), global_barrier_q)
    global_barrier_d <= mux(_global_barrier_d_33, lit(0, width: 2), _global_barrier_d_34)
    ord_np1_flush_d <= mux((inv_seq_local_done == lit(1, width: 1)), ex6_valid_q, lit(0, width: 2))
    _ord_read_done_d_35 = (((tlbwe_back_inv_q[1] == lit(1, width: 1)) & (inv_seq_tlbwe_snoop_done == lit(1, width: 1))) & (cswitch_q[1] == lit(0, width: 1)))
    _ord_read_done_d_36 = (((tlbwe_back_inv_q[1] == lit(1, width: 1)) & (tlbwe_back_inv_q[0] == lit(0, width: 1))) & (tlb_tag5_write == lit(0, width: 1)))
    _ord_read_done_d_37 = ((tlb_ctl_ord_type[1] == lit(1, width: 1)) & ((tlbwe_back_inv_valid == lit(0, width: 1)) | (cswitch_q[1] == lit(1, width: 1))))
    _ord_read_done_d_38 = mux((_ord_read_done_d_35 | (_ord_read_done_d_36 & (cswitch_q[1] == lit(0, width: 1)))), tlbwe_back_inv_q[3..2], mux(_ord_read_done_d_37, tlb_ctl_barrier_done, lit(0, width: 2)))
    ord_read_done_d <= mux((inv_seq_local_barrier_done == lit(1, width: 1)), (local_barrier_q & ex6_valid_q), mux((inv_seq_tlbi_load == lit(1, width: 1)), ex6_valid_q, _ord_read_done_d_38))
    _ord_write_done_d_39 = (((tlb_ctl_ord_type[2] == lit(1, width: 1)) | (tlb_ctl_ord_type[0] == lit(1, width: 1))) & ((tlbwe_back_inv_valid == lit(0, width: 1)) | (cswitch_q[1] == lit(1, width: 1))))
    ord_write_done_d <= mux(_ord_write_done_d_39, tlb_ctl_barrier_done, lit(0, width: 2))
    tlbi_complete_d <= mux(_global_barrier_d_33, global_barrier_q, lit(0, width: 2))
    _ex2_rs_pgsize_not_supp_40 = (((ex2_rs_is_q[3..0] == lit(1, width: 4)) | (ex2_rs_is_q[3..0] == lit(3, width: 4))) | (ex2_rs_is_q[3..0] == lit(5, width: 4)))
    _ex2_rs_pgsize_not_supp_41 = ((_ex2_rs_pgsize_not_supp_40 | (ex2_rs_is_q[3..0] == lit(7, width: 4))) | (ex2_rs_is_q[3..0] == lit(10, width: 4)))
    ex2_rs_pgsize_not_supp <= (~_ex2_rs_pgsize_not_supp_41)
    _ex3_illeg_instr_d_42 = ((ex2_ttype_q[5] & (ex2_t_q == lit(3, width: 3))).replicate(2) & (ex2_hv_state | (ex2_priv_state & (~ex2_dgtmi_state))).replicate(2))
    _ex3_illeg_instr_d_43 = (((ex2_valid_q & mas6_isize_not_supp) & (ex2_ttype_q[4] & ex2_hv_state).replicate(2)) | ((ex2_valid_q & mas6_isize_not_supp) & _ex3_illeg_instr_d_42))
    _ex3_illeg_instr_d_44 = (_ex3_illeg_instr_d_43 | (ex2_valid_q & ((ex2_ttype_q[2] & ex2_hv_state) & ex2_rs_pgsize_not_supp).replicate(2)))
    _ex3_illeg_instr_d_45 = (ex2_valid_q & ((((ex2_ttype_q[3] & ex2_hv_state) & ex2_t_q[2]) & mmucr1_q[7]) & mmucr1_q[5]).replicate(2))
    ex3_illeg_instr_d <= ((_ex3_illeg_instr_d_44 | _ex3_illeg_instr_d_45) | tlb_ctl_ex2_illeg_instr)
    ex4_illeg_instr_d <= (ex3_illeg_instr_q & (~ex3_flush_req_q))
    ex5_illeg_instr_d <= ex4_illeg_instr_q
    ex6_illeg_instr_d <= ex5_illeg_instr_q
    ex7_illeg_instr_d <= (ex6_illeg_instr_q | tlb_ctl_ex6_illeg_instr)
    _ex3_ivax_lpid_reject_d_46 = (((ex2_ttype_q[4] & ex2_hv_state) & (xu_mm_ccr2_notlb_q[12] == lit(0, width: 1))) & mmucr1_q[0])
    ex3_ivax_lpid_reject_d <= (((ex2_valid_q & mas5_slpid_neq_lpidr) & (~mas6_isize_not_supp)) & _ex3_ivax_lpid_reject_d_46.replicate(2))
    ex4_ivax_lpid_reject_d <= (((ex3_ivax_lpid_reject_q & (~ex3_illeg_instr_q)) & (~ex3_flush_req_q)) & (~xu_ex3_flush))
    inv_seq_idle <= (inv_seq_q == lit(0, width: 6))
    _inv_seq_snoop_inprogress_47 = (((reduce_or(lsu_req_q) == lit(0, width: 1)) & (lsu_tokens_q != lit(0, width: 2))) | ((power_managed_q[3] == lit(1, width: 1)) & (power_managed_q[1] == lit(1, width: 1))))
    inv_seq_snoop_inprogress <= case_expr(inv_seq_q, {
      0 => (bus_snoop_seq_ready == lit(1, width: 1)),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(1, width: 1),
      9 => lit(1, width: 1),
      11 => lit(1, width: 1),
      10 => lit(1, width: 1),
      14 => lit(1, width: 1),
      12 => lit(1, width: 1),
      13 => lit(1, width: 1),
      15 => (~_inv_seq_snoop_inprogress_47),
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
      26 => lit(0, width: 1)
    }, default: (inv_seq_q == lit(30, width: 6)), width: 1)
    _inv_seq_local_inprogress_48 = ((reduce_or(ex6_valid_q) == lit(1, width: 1)) & ((ex6_ttype_q[4] == lit(1, width: 1)) | (ex6_ttype_q[2] == lit(1, width: 1))))
    _inv_seq_local_inprogress_49 = ((reduce_or(ex6_valid_q) == lit(1, width: 1)) & ((ex6_ttype_q[5] == lit(1, width: 1)) | (ex6_ttype_q[3] == lit(1, width: 1))))
    _inv_seq_local_inprogress_50 = mux((htw_lsu_req_valid == lit(1, width: 1)), lit(0, width: 1), mux(_inv_seq_local_inprogress_48, lit(1, width: 1), _inv_seq_local_inprogress_49))
    inv_seq_local_inprogress <= case_expr(inv_seq_q, {
      0 => mux((bus_snoop_seq_ready == lit(1, width: 1)), lit(0, width: 1), _inv_seq_local_inprogress_50),
      1 => lit(1, width: 1),
      3 => lit(1, width: 1),
      2 => lit(1, width: 1),
      6 => lit(1, width: 1),
      4 => lit(1, width: 1),
      5 => lit(1, width: 1),
      7 => lit(1, width: 1),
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
      21 => lit(0, width: 1)
    }, default: (inv_seq_q == lit(23, width: 6)), width: 1)
    _inv_seq_local_barrier_set_51 = mux((htw_lsu_req_valid == lit(1, width: 1)), lit(0, width: 1), mux(_inv_seq_local_inprogress_48, lit(0, width: 1), _inv_seq_local_inprogress_49))
    inv_seq_local_barrier_set <= mux((inv_seq_q == lit(0, width: 6)), mux((bus_snoop_seq_ready == lit(1, width: 1)), lit(0, width: 1), _inv_seq_local_barrier_set_51), lit(0, width: 1))
    _inv_seq_global_barrier_set_52 = mux((bus_snoop_seq_ready == lit(1, width: 1)), lit(0, width: 1), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(0, width: 1), _inv_seq_local_inprogress_48))
    inv_seq_global_barrier_set <= mux((inv_seq_q == lit(0, width: 6)), _inv_seq_global_barrier_set_52, lit(0, width: 1))
    _inv_seq_local_barrier_done_53 = ((snoop_ack_q[2..1] == lit(3, width: 2)) | ((ex6_ind_q & (ex6_isel_q == lit(3, width: 3))) == lit(1, width: 1)))
    inv_seq_local_barrier_done <= case_expr(inv_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => _inv_seq_local_barrier_done_53
    }, default: lit(0, width: 1), width: 1)
    inv_seq_global_barrier_done <= case_expr(inv_seq_q, {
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
      15 => _inv_seq_snoop_inprogress_47
    }, default: lit(0, width: 1), width: 1)
    inv_seq_snoop_done <= case_expr(inv_seq_q, {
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
      15 => _inv_seq_snoop_inprogress_47
    }, default: lit(0, width: 1), width: 1)
    _inv_seq_local_done_54 = ((lsu_tokens_q != lit(0, width: 2)) & ((xu_mm_lmq_stq_empty == lit(1, width: 1)) | (cswitch_q[3] == lit(1, width: 1))))
    inv_seq_local_done <= case_expr(inv_seq_q, {
      0 => lit(0, width: 1),
      1 => _inv_seq_local_done_54,
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => _inv_seq_local_barrier_done_53
    }, default: lit(0, width: 1), width: 1)
    inv_seq_tlbi_load <= case_expr(inv_seq_q, {
      0 => lit(0, width: 1),
      1 => _inv_seq_local_done_54
    }, default: lit(0, width: 1), width: 1)
    _inv_seq_tlbi_complete_55 = ((snoop_ack_q[2..1] == lit(3, width: 2)) | ((an_ac_back_inv_q[2] & (an_ac_back_inv_addr_q[9..8] == lit(3, width: 2))) == lit(1, width: 1)))
    _inv_seq_tlbi_complete_56 = mux(((power_managed_q[3] == lit(1, width: 1)) & (power_managed_q[1] == lit(1, width: 1))), lit(1, width: 1), ((lsu_tokens_q != lit(0, width: 2)) & _inv_seq_tlbi_complete_55))
    inv_seq_tlbi_complete <= case_expr(inv_seq_q, {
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
      13 => _inv_seq_tlbi_complete_56
    }, default: lit(0, width: 1), width: 1)
    inv_seq_htw_load <= case_expr(inv_seq_q, {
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
      21 => (lsu_tokens_q != lit(0, width: 2)),
      23 => (lsu_tokens_q != lit(0, width: 2)),
      24 => lit(0, width: 1),
      25 => lit(0, width: 1),
      27 => lit(0, width: 1),
      26 => lit(0, width: 1),
      30 => (lsu_tokens_q != lit(0, width: 2)),
      28 => (lsu_tokens_q != lit(0, width: 2)),
      31 => (lsu_tokens_q != lit(0, width: 2))
    }, default: lit(0, width: 1), width: 1)
    htw_lsu_req_taken_sig <= case_expr(inv_seq_q, {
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
      21 => (lsu_tokens_q != lit(0, width: 2)),
      23 => (lsu_tokens_q != lit(0, width: 2)),
      24 => lit(0, width: 1),
      25 => lit(0, width: 1),
      27 => lit(0, width: 1),
      26 => lit(0, width: 1),
      30 => (lsu_tokens_q != lit(0, width: 2)),
      28 => (lsu_tokens_q != lit(0, width: 2)),
      31 => (lsu_tokens_q != lit(0, width: 2))
    }, default: lit(0, width: 1), width: 1)
    _inv_seq_hold_req_57 = mux((mmucsr0_tlb0fi == lit(1, width: 1)), lit(3, width: 2), mux((tlbwe_back_inv_q[0] == lit(1, width: 1)), lit(3, width: 2), lit(0, width: 2)))
    _inv_seq_hold_req_58 = mux(_inv_seq_local_inprogress_48, lit(0, width: 2), mux(_inv_seq_local_inprogress_49, lit(3, width: 2), _inv_seq_hold_req_57))
    _inv_seq_hold_req_59 = mux((bus_snoop_seq_ready == lit(1, width: 1)), lit(3, width: 2), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(0, width: 2), _inv_seq_hold_req_58))
    inv_seq_hold_req <= mux((inv_seq_q == lit(0, width: 6)), _inv_seq_hold_req_59, lit(0, width: 2))
    inv_seq_hold_done <= case_expr(inv_seq_q, {
      0 => lit(0, width: 2),
      1 => lit(0, width: 2),
      3 => lit(0, width: 2),
      2 => lit(0, width: 2),
      6 => lit(0, width: 2),
      4 => lit(0, width: 2),
      5 => lit(0, width: 2),
      7 => mux(_inv_seq_local_barrier_done_53, lit(3, width: 2), lit(0, width: 2)),
      8 => lit(0, width: 2),
      9 => lit(0, width: 2),
      11 => lit(0, width: 2),
      10 => lit(0, width: 2),
      14 => lit(0, width: 2),
      12 => lit(0, width: 2),
      13 => lit(0, width: 2),
      15 => mux(_inv_seq_snoop_inprogress_47, lit(3, width: 2), lit(0, width: 2)),
      16 => lit(0, width: 2),
      17 => lit(0, width: 2),
      19 => lit(0, width: 2),
      18 => lit(0, width: 2),
      22 => lit(0, width: 2),
      20 => mux((snoop_ack_q[2..1] == lit(3, width: 2)), lit(3, width: 2), lit(0, width: 2)),
      21 => lit(0, width: 2),
      23 => lit(0, width: 2),
      24 => lit(0, width: 2),
      25 => lit(0, width: 2),
      27 => lit(0, width: 2),
      26 => mux((snoop_ack_q[2..1] == lit(3, width: 2)), lit(3, width: 2), lit(0, width: 2))
    }, default: lit(0, width: 2), width: 2)
    inv_seq_tlb_snoop_val <= case_expr(inv_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(1, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(1, width: 1),
      14 => lit(0, width: 1),
      12 => lit(0, width: 1),
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1)
    }, default: (inv_seq_q == lit(19, width: 6)), width: 1)
    _inv_seq_ierat_snoop_val_60 = ((~(an_ac_back_inv_q[2] & (an_ac_back_inv_addr_q[9..8] == lit(3, width: 2)))) == lit(1, width: 1))
    inv_seq_ierat_snoop_val <= case_expr(inv_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => ((~(ex6_ind_q & (ex6_isel_q == lit(3, width: 3)))) == lit(1, width: 1)),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => _inv_seq_ierat_snoop_val_60,
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(1, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => lit(0, width: 1),
      25 => lit(0, width: 1)
    }, default: (inv_seq_q == lit(27, width: 6)), width: 1)
    inv_seq_derat_snoop_val <= case_expr(inv_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1),
      2 => lit(0, width: 1),
      6 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => ((~(ex6_ind_q & (ex6_isel_q == lit(3, width: 3)))) == lit(1, width: 1)),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      11 => lit(0, width: 1),
      10 => lit(0, width: 1),
      14 => lit(0, width: 1),
      12 => _inv_seq_ierat_snoop_val_60,
      13 => lit(0, width: 1),
      15 => lit(0, width: 1),
      16 => lit(0, width: 1),
      17 => lit(0, width: 1),
      19 => lit(0, width: 1),
      18 => lit(0, width: 1),
      22 => lit(1, width: 1),
      20 => lit(0, width: 1),
      21 => lit(0, width: 1),
      23 => lit(0, width: 1),
      24 => lit(0, width: 1),
      25 => lit(0, width: 1)
    }, default: (inv_seq_q == lit(27, width: 6)), width: 1)
    _inv_seq_tlb0fi_inprogress_61 = mux(_inv_seq_local_inprogress_48, lit(0, width: 1), mux(_inv_seq_local_inprogress_49, lit(0, width: 1), (mmucsr0_tlb0fi == lit(1, width: 1))))
    _inv_seq_tlb0fi_inprogress_62 = mux((bus_snoop_seq_ready == lit(1, width: 1)), lit(0, width: 1), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(0, width: 1), _inv_seq_tlb0fi_inprogress_61))
    inv_seq_tlb0fi_inprogress <= case_expr(inv_seq_q, {
      0 => _inv_seq_tlb0fi_inprogress_62,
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
      16 => lit(1, width: 1),
      17 => lit(1, width: 1),
      19 => lit(1, width: 1),
      18 => lit(1, width: 1),
      22 => lit(1, width: 1),
      20 => (~(snoop_ack_q[2..1] == lit(3, width: 2)))
    }, default: (inv_seq_q == lit(21, width: 6)), width: 1)
    inv_seq_tlb0fi_done <= case_expr(inv_seq_q, {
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
      20 => (snoop_ack_q[2..1] == lit(3, width: 2))
    }, default: lit(0, width: 1), width: 1)
    inv_seq_tlbwe_snoop_done <= case_expr(inv_seq_q, {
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
      26 => (snoop_ack_q[2..1] == lit(3, width: 2))
    }, default: lit(0, width: 1), width: 1)
    _inv_seq_tlbwe_inprogress_63 = mux((mmucsr0_tlb0fi == lit(1, width: 1)), lit(0, width: 1), (tlbwe_back_inv_q[0] == lit(1, width: 1)))
    _inv_seq_tlbwe_inprogress_64 = mux(_inv_seq_local_inprogress_48, lit(0, width: 1), mux(_inv_seq_local_inprogress_49, lit(0, width: 1), _inv_seq_tlbwe_inprogress_63))
    _inv_seq_tlbwe_inprogress_65 = mux((bus_snoop_seq_ready == lit(1, width: 1)), lit(0, width: 1), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(0, width: 1), _inv_seq_tlbwe_inprogress_64))
    inv_seq_tlbwe_inprogress <= case_expr(inv_seq_q, {
      0 => _inv_seq_tlbwe_inprogress_65,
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
      26 => (~(snoop_ack_q[2..1] == lit(3, width: 2))),
      30 => lit(0, width: 1)
    }, default: (inv_seq_q == lit(28, width: 6)), width: 1)
    _inv_seq_d_66 = mux((mmucsr0_tlb0fi == lit(1, width: 1)), lit(16, width: 6), mux((tlbwe_back_inv_q[0] == lit(1, width: 1)), lit(24, width: 6), lit(0, width: 6)))
    _inv_seq_d_67 = mux(_inv_seq_local_inprogress_48, lit(1, width: 6), mux(_inv_seq_local_inprogress_49, lit(3, width: 6), _inv_seq_d_66))
    _inv_seq_d_68 = mux((bus_snoop_seq_ready == lit(1, width: 1)), lit(8, width: 6), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(31, width: 6), _inv_seq_d_67))
    _inv_seq_d_69 = mux((reduce_and((hold_ack_q | ex6_valid_q)) == lit(1, width: 1)), lit(2, width: 6), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(23, width: 6), lit(3, width: 6)))
    _inv_seq_d_70 = (((iu_mm_lmq_empty == lit(1, width: 1)) & (xu_mm_lmq_stq_empty == lit(1, width: 1))) & (xu_mm_ccr2_notlb_q[12] == lit(0, width: 1)))
    _inv_seq_d_71 = mux(((iu_mm_lmq_empty == lit(1, width: 1)) & (xu_mm_lmq_stq_empty == lit(1, width: 1))), lit(5, width: 6), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(23, width: 6), lit(2, width: 6)))
    _inv_seq_d_72 = (((iu_mm_lmq_empty == lit(1, width: 1)) | (cswitch_q[0] == lit(1, width: 1))) | (power_managed_q[3] == lit(1, width: 1)))
    _inv_seq_d_73 = (((xu_mm_lmq_stq_empty == lit(1, width: 1)) | (cswitch_q[2] == lit(1, width: 1))) | ((power_managed_q[3] == lit(1, width: 1)) & (power_managed_q[1] == lit(1, width: 1))))
    _inv_seq_d_74 = mux((_inv_seq_d_72 & _inv_seq_d_73), lit(12, width: 6), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(30, width: 6), lit(11, width: 6)))
    _inv_seq_d_75 = mux(((_inv_seq_d_72 & _inv_seq_d_73) & (xu_mm_ccr2_notlb_q[12] == lit(0, width: 1))), lit(10, width: 6), _inv_seq_d_74)
    _inv_seq_d_76 = mux(((power_managed_q[3] == lit(1, width: 1)) & (power_managed_q[0] == lit(1, width: 1))), lit(13, width: 6), _inv_seq_d_75)
    _inv_seq_d_77 = ((snoop_ack_q[0] == lit(1, width: 1)) | ((power_managed_q[3] == lit(1, width: 1)) & (power_managed_q[1] == lit(1, width: 1))))
    _inv_seq_d_78 = mux(((lsu_tokens_q != lit(0, width: 2)) & _inv_seq_tlbi_complete_55), lit(15, width: 6), lit(13, width: 6))
    _inv_seq_d_79 = mux(((power_managed_q[3] == lit(1, width: 1)) & (power_managed_q[1] == lit(1, width: 1))), lit(15, width: 6), _inv_seq_d_78)
    _inv_seq_d_80 = mux((reduce_and(hold_ack_q) == lit(1, width: 1)), lit(17, width: 6), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(21, width: 6), lit(16, width: 6)))
    _inv_seq_d_81 = mux(((iu_mm_lmq_empty == lit(1, width: 1)) & (xu_mm_lmq_stq_empty == lit(1, width: 1))), lit(22, width: 6), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(21, width: 6), lit(17, width: 6)))
    _inv_seq_d_82 = mux((reduce_and((hold_ack_q | tlbwe_back_inv_q[3..2])) == lit(1, width: 1)), lit(25, width: 6), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(28, width: 6), lit(24, width: 6)))
    _inv_seq_d_83 = mux(((iu_mm_lmq_empty == lit(1, width: 1)) & (xu_mm_lmq_stq_empty == lit(1, width: 1))), lit(27, width: 6), mux((htw_lsu_req_valid == lit(1, width: 1)), lit(28, width: 6), lit(25, width: 6)))
    inv_seq_d <= case_expr(inv_seq_q, {
      0 => _inv_seq_d_68,
      1 => mux(_inv_seq_local_done_54, lit(0, width: 6), lit(1, width: 6)),
      3 => _inv_seq_d_69,
      2 => mux((_inv_seq_d_70 & (ex6_ttype_q[5] == lit(1, width: 1))), lit(6, width: 6), _inv_seq_d_71),
      6 => lit(4, width: 6),
      4 => mux((snoop_ack_q[0] == lit(1, width: 1)), lit(5, width: 6), lit(4, width: 6)),
      5 => lit(7, width: 6),
      7 => mux(_inv_seq_local_barrier_done_53, lit(0, width: 6), lit(7, width: 6)),
      8 => mux((htw_lsu_req_valid == lit(1, width: 1)), lit(30, width: 6), lit(9, width: 6)),
      9 => lit(11, width: 6),
      11 => _inv_seq_d_76,
      10 => lit(14, width: 6),
      14 => mux(_inv_seq_d_77, lit(12, width: 6), lit(14, width: 6)),
      12 => lit(13, width: 6),
      13 => _inv_seq_d_79,
      15 => mux(_inv_seq_snoop_inprogress_47, lit(0, width: 6), lit(15, width: 6)),
      16 => _inv_seq_d_80,
      17 => mux(_inv_seq_d_70, lit(19, width: 6), _inv_seq_d_81),
      19 => lit(18, width: 6),
      18 => mux((snoop_ack_q[0] == lit(1, width: 1)), lit(22, width: 6), lit(18, width: 6)),
      22 => lit(20, width: 6),
      20 => mux((snoop_ack_q[2..1] == lit(3, width: 2)), lit(0, width: 6), lit(20, width: 6)),
      21 => mux((lsu_tokens_q != lit(0, width: 2)), lit(16, width: 6), lit(21, width: 6)),
      23 => mux((lsu_tokens_q != lit(0, width: 2)), lit(3, width: 6), lit(23, width: 6)),
      24 => _inv_seq_d_82,
      25 => _inv_seq_d_83,
      27 => lit(26, width: 6),
      26 => mux((snoop_ack_q[2..1] == lit(3, width: 2)), lit(0, width: 6), lit(26, width: 6)),
      30 => mux((lsu_tokens_q != lit(0, width: 2)), lit(8, width: 6), lit(30, width: 6)),
      28 => mux((lsu_tokens_q != lit(0, width: 2)), lit(24, width: 6), lit(28, width: 6)),
      31 => mux((lsu_tokens_q != lit(0, width: 2)), lit(0, width: 6), lit(31, width: 6))
    }, default: lit(0, width: 6), width: 6)
    hold_req_d <= inv_seq_hold_req
    hold_done_d <= inv_seq_hold_done
    bus_snoop_seq_idle <= mux((bus_snoop_seq_q == lit(0, width: 2)), (~(inval_snoop_forme == lit(1, width: 1))), lit(0, width: 1))
    bus_snoop_seq_hold_req <= mux((bus_snoop_seq_q == lit(0, width: 2)), (inval_snoop_forme == lit(1, width: 1)), lit(0, width: 1))
    bus_snoop_seq_ready <= case_expr(bus_snoop_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1)
    }, default: (bus_snoop_seq_q == lit(3, width: 2)), width: 1)
    bus_snoop_seq_done <= case_expr(bus_snoop_seq_q, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      3 => lit(0, width: 1)
    }, default: (bus_snoop_seq_q == lit(2, width: 2)), width: 1)
    _bus_snoop_seq_d_84 = ((reduce_and(bus_snoop_hold_ack_q) == lit(1, width: 1)) | ((power_managed_q[3] == lit(1, width: 1)) & (power_managed_q[1] == lit(1, width: 1))))
    bus_snoop_seq_d <= case_expr(bus_snoop_seq_q, {
      0 => mux((inval_snoop_forme == lit(1, width: 1)), lit(1, width: 2), lit(0, width: 2)),
      1 => mux(_bus_snoop_seq_d_84, lit(3, width: 2), lit(1, width: 2)),
      3 => mux((inv_seq_snoop_done == lit(1, width: 1)), lit(2, width: 2), lit(3, width: 2))
    }, default: lit(0, width: 2), width: 2)
    mm_iu_hold_req <= hold_req_q
    mm_iu_hold_done <= hold_done_q
    mm_iu_flush_req <= iu_flush_req_q
    mm_iu_bus_snoop_hold_req <= bus_snoop_hold_req_q
    mm_iu_bus_snoop_hold_done <= bus_snoop_hold_done_q
    mm_iu_tlbi_complete <= tlbi_complete_q
    mm_xu_illeg_instr <= ex7_illeg_instr_q
    mm_xu_illeg_instr_ored <= reduce_or(ex7_illeg_instr_q)
    mm_xu_ex3_flush_req <= ex3_flush_req_q
    mm_xu_local_snoop_reject <= ex4_ivax_lpid_reject_q
    mmq_inval_tlb0fi_done <= inv_seq_tlb0fi_done
    mm_xu_ord_n_flush_req <= ex3_flush_req_q
    mm_xu_ord_np1_flush_req <= ord_np1_flush_q
    mm_xu_ord_read_done <= ord_read_done_q
    mm_xu_ord_write_done <= ord_write_done_q
    mm_xu_ord_n_flush_req_ored <= reduce_or(ex3_flush_req_q)
    mm_xu_ord_np1_flush_req_ored <= reduce_or(ord_np1_flush_q)
    mm_xu_ord_read_done_ored <= reduce_or(ord_read_done_q)
    mm_xu_ord_write_done_ored <= reduce_or(ord_write_done_q)
    _mm_xu_itag_d_85 = ((reduce_or(ex2_ttype_q[5..2]) == lit(1, width: 1)) & (_ex3_flush_req_d_5 | _ex3_flush_req_d_6))
    _mm_xu_itag_d_86 = mux(((tlbwe_back_inv_q[1] == lit(1, width: 1)) & (cswitch_q[1] == lit(0, width: 1))), mm_xu_itag_q, tlb_tag4_itag)
    mm_xu_itag_d <= mux(_mm_xu_itag_d_85, ex2_itag_q, mux((reduce_or(tlb_ctl_ex2_flush_req) == lit(1, width: 1)), tlb_ctl_ex2_itag, _mm_xu_itag_d_86))
    mm_xu_itag <= mm_xu_itag_q
    _inval_snoop_forme_87 = (((an_ac_back_inv_q[6] & an_ac_back_inv_q[5]) & (~(power_managed_q[3] & power_managed_q[2]))) & (xu_mm_ccr2_notlb_q[12] == lit(0, width: 1)))
    _inval_snoop_forme_88 = (((an_ac_back_inv_q[6] & an_ac_back_inv_q[5]) & (~(power_managed_q[3] & power_managed_q[2]))) & (an_ac_back_inv_lpar_id_q == lpidr_q))
    inval_snoop_forme <= ((_inval_snoop_forme_87 & (~mmucr1_q[0])) | _inval_snoop_forme_88)
    _inval_snoop_local_reject_89 = (((an_ac_back_inv_q[6] & an_ac_back_inv_q[5]) & (~(power_managed_q[3] & power_managed_q[2]))) & an_ac_back_inv_q[1])
    inval_snoop_local_reject <= ((_inval_snoop_local_reject_89 & (~(an_ac_back_inv_lpar_id_q == lpidr_q))) & ((xu_mm_ccr2_notlb_q[12] == lit(1, width: 1)) | mmucr1_q[0]))
    local_snoop_reject_d <= ((global_barrier_q & inval_snoop_local_reject.replicate(2)) | ((ex3_ivax_lpid_reject_q & (~ex3_illeg_instr_q)) & (~ex3_flush_req_q)))
    local_snoop_reject_ored <= reduce_or(local_snoop_reject_q)
    an_ac_back_inv_addr_d <= mux((inval_snoop_forme == lit(0, width: 1)), an_ac_back_inv_addr, an_ac_back_inv_addr_q)
    an_ac_back_inv_lpar_id_d <= mux((inval_snoop_forme == lit(0, width: 1)), an_ac_back_inv_lpar_id, an_ac_back_inv_lpar_id_q)
    ac_an_back_inv_reject <= an_ac_back_inv_q[0]
    tlbwe_back_inv_addr_d <= mux((tlbwe_back_inv_q[1] == lit(0, width: 1)), tlbwe_back_inv_addr, tlbwe_back_inv_addr_q)
    tlbwe_back_inv_attr_d <= mux((tlbwe_back_inv_q[1] == lit(0, width: 1)), tlbwe_back_inv_attr, tlbwe_back_inv_attr_q)
    tlbwe_back_inv_pending <= reduce_or(tlbwe_back_inv_q[1..0])
    htw_lsu_req_taken <= htw_lsu_req_taken_sig
    _lsu_tokens_d_90 = mux(((reduce_or(lsu_req_q) == lit(1, width: 1)) & (lsu_tokens_q == lit(1, width: 2))), lit(0, width: 2), lsu_tokens_q)
    _lsu_tokens_d_91 = mux(((reduce_or(lsu_req_q) == lit(1, width: 1)) & (lsu_tokens_q == lit(2, width: 2))), lit(1, width: 2), _lsu_tokens_d_90)
    _lsu_tokens_d_92 = mux(((reduce_or(lsu_req_q) == lit(1, width: 1)) & (lsu_tokens_q == lit(3, width: 2))), lit(2, width: 2), _lsu_tokens_d_91)
    _lsu_tokens_d_93 = mux(((xu_mm_lsu_token == lit(1, width: 1)) & (lsu_tokens_q == lit(2, width: 2))), lit(3, width: 2), _lsu_tokens_d_92)
    _lsu_tokens_d_94 = mux(((xu_mm_lsu_token == lit(1, width: 1)) & (lsu_tokens_q == lit(1, width: 2))), lit(2, width: 2), _lsu_tokens_d_93)
    lsu_tokens_d <= mux(((xu_mm_lsu_token == lit(1, width: 1)) & (lsu_tokens_q == lit(0, width: 2))), lit(1, width: 2), _lsu_tokens_d_94)
    _lsu_req_d_95 = mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_thdid, mux((inv_seq_tlbi_load == lit(1, width: 1)), ex6_valid_q, lit(0, width: 2)))
    lsu_req_d <= mux((lsu_tokens_q == lit(0, width: 2)), lit(0, width: 2), mux((inv_seq_tlbi_complete == lit(1, width: 1)), lit(2, width: 2), _lsu_req_d_95))
    lsu_ttype_d <= mux((inv_seq_tlbi_complete == lit(1, width: 1)), lit(1, width: 2), mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_ttype, lit(0, width: 2)))
    lsu_wimge_d <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_wimge, lit(0, width: 5))
    lsu_ubits_d <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_u, lit(0, width: 4))
    lsu_lpid_d <= mux((inv_seq_tlbi_load == lit(1, width: 1)), ex6_lpid_q, lsu_lpid_q)
    lsu_ind_d <= mux((inv_seq_tlbi_load == lit(1, width: 1)), ex6_ind_q, lsu_ind_q)
    lsu_gs_d <= mux((inv_seq_tlbi_load == lit(1, width: 1)), ex6_gs_q, lsu_gs_q)
    _lsu_lbit_d_96 = mux(((inv_seq_tlbi_load == lit(1, width: 1)) & (ex6_size_large == lit(0, width: 1))), lit(0, width: 1), lsu_lbit_q)
    lsu_lbit_d <= mux(((inv_seq_tlbi_load == lit(1, width: 1)) & (ex6_size_large == lit(1, width: 1))), lit(1, width: 1), _lsu_lbit_d_96)
    mm_xu_lsu_req <= lsu_req_q
    mm_xu_lsu_ttype <= lsu_ttype_q
    mm_xu_lsu_wimge <= lsu_wimge_q
    mm_xu_lsu_u <= lsu_ubits_q
    mm_xu_lsu_addr <= lsu_addr_q
    mm_xu_lsu_lpid <= lsu_lpid_q
    mm_xu_lsu_ind <= lsu_ind_q
    mm_xu_lsu_gs <= lsu_gs_q
    mm_xu_lsu_lbit <= lsu_lbit_q
    ex6_tid_nz <= reduce_or(ex6_pid_q)
    back_inv_tid_nz <= reduce_or(cat(an_ac_back_inv_addr_q[10], an_ac_back_inv_addr_q[41..37], an_ac_back_inv_addr_q[7..0]))
    tlbwe_back_inv_tid_nz <= reduce_or(cat(tlbwe_back_inv_attr_q[14..9], tlbwe_back_inv_attr_q[28..21]))
    mm_iu_ierat_snoop_coming <= snoop_coming_q[4]
    mm_iu_ierat_snoop_val <= snoop_valid_q[2]
    mm_iu_ierat_snoop_attr <= snoop_attr_q[34..9]
    mm_iu_ierat_snoop_vpn <= snoop_vpn_q
    mm_xu_derat_snoop_coming <= snoop_coming_q[3]
    mm_xu_derat_snoop_val <= snoop_valid_q[1]
    mm_xu_derat_snoop_attr <= snoop_attr_clone_q
    mm_xu_derat_snoop_vpn <= snoop_vpn_clone_q
    tlb_snoop_coming <= snoop_coming_q[2]
    tlb_snoop_val <= snoop_valid_q[0]
    tlb_snoop_vpn <= snoop_vpn_q
    xu_mm_ccr2_notlb_b <= (~xu_mm_ccr2_notlb_q[11..0])
    xu_mm_epcr_dgtmi <= xu_mm_epcr_dgtmi_q
    inval_perf_tlbilx <= (inv_seq_local_done & (~inv_seq_tlbi_load))
    inval_perf_tlbivax <= (inv_seq_local_done & inv_seq_tlbi_load)
    inval_perf_tlbivax_snoop <= inv_seq_snoop_done
    inval_perf_tlb_flush <= reduce_or(ex3_flush_req_q)
    inval_dbg_seq_q <= inv_seq_q[4..0]
    inval_dbg_seq_idle <= inv_seq_idle
    inval_dbg_seq_snoop_inprogress <= inv_seq_snoop_inprogress
    inval_dbg_seq_snoop_done <= inv_seq_snoop_done
    inval_dbg_seq_local_done <= inv_seq_local_done
    inval_dbg_seq_tlb0fi_done <= inv_seq_tlb0fi_done
    inval_dbg_seq_tlbwe_snoop_done <= inv_seq_tlbwe_snoop_done
    inval_dbg_ex6_valid <= reduce_or(ex6_valid_q)
    inval_dbg_snoop_forme <= inval_snoop_forme
    inval_dbg_snoop_local_reject <= (inval_snoop_local_reject | reduce_or(ex3_ivax_lpid_reject_q))
    inval_dbg_an_ac_back_inv_q <= an_ac_back_inv_q[6..0]
    inval_dbg_an_ac_back_inv_lpar_id_q <= an_ac_back_inv_lpar_id_q
    inval_dbg_an_ac_back_inv_addr_q <= an_ac_back_inv_addr_q
    inval_dbg_snoop_valid_q <= snoop_valid_q
    inval_dbg_snoop_ack_q <= snoop_ack_q
    inval_dbg_snoop_attr_q <= snoop_attr_q
    inval_dbg_snoop_attr_tlb_spec_q <= snoop_attr_tlb_spec_q
    inval_dbg_snoop_vpn_q <= snoop_vpn_q[34..0]
    inval_dbg_lsu_tokens_q <= lsu_tokens_q
    _siv_97 = cat(
      ex1_valid_latch_scout[0], ex1_ttype_latch_scout, ex1_state_latch_scout, ex1_t_latch_scout,
      ex2_valid_latch_scout, ex2_ttype_latch_scout, ex2_rs_is_latch_scout, ex2_state_latch_scout,
      ex2_t_latch_scout, ex3_valid_latch_scout, ex3_ttype_latch_scout, ex3_rs_is_latch_scout,
      ex3_state_latch_scout, ex3_t_latch_scout, ex3_flush_req_latch_scout, ex3_ea_latch_scout,
      ex4_valid_latch_scout, ex4_ttype_latch_scout, ex4_rs_is_latch_scout, ex4_state_latch_scout,
      ex4_t_latch_scout, ex5_valid_latch_scout, ex5_ttype_latch_scout, ex5_rs_is_latch_scout,
      ex5_state_latch_scout, ex5_t_latch_scout, ex6_valid_latch_scout, ex6_ttype_latch_scout,
      ex6_isel_latch_scout, ex6_size_latch_scout, ex6_gs_latch_scout, ex6_ts_latch_scout,
      ex6_ind_latch_scout, ex6_pid_latch_scout, ex6_lpid_latch_scout, ex1_itag_latch_scout,
      ex2_itag_latch_scout, ex3_itag_latch_scout, ex4_itag_latch_scout, ex5_itag_latch_scout,
      ex6_itag_latch_scout, mm_xu_itag_latch_scout, ord_read_done_latch_scout,
      ord_write_done_latch_scout, ord_np1_flush_latch_scout, inv_seq_latch_scout,
      hold_req_latch_scout, hold_ack_latch_scout, hold_done_latch_scout, local_barrier_latch_scout,
      global_barrier_latch_scout, ex3_illeg_instr_latch_scout, ex4_illeg_instr_latch_scout,
      ex5_illeg_instr_latch_scout, ex6_illeg_instr_latch_scout, ex7_illeg_instr_latch_scout,
      ex3_ivax_lpid_reject_latch_scout, ex4_ivax_lpid_reject_latch_scout, bus_snoop_seq_latch_scout,
      bus_snoop_hold_req_latch_scout, bus_snoop_hold_ack_latch_scout, bus_snoop_hold_done_latch_scout,
      tlbi_complete_latch_scout, iu_flush_req_latch_scout, local_snoop_reject_latch_scout,
      snoop_valid_latch_scout, snoop_attr_latch_scout, snoop_vpn_latch_scout,
      snoop_attr_clone_latch_scout, snoop_attr_tlb_spec_latch_scout, snoop_vpn_clone_latch_scout,
      snoop_ack_latch_scout, snoop_coming_latch_scout, mm_xu_quiesce_latch_scout,
      mm_pc_quiesce_latch_scout, inv_seq_inprogress_latch_scout, xu_mm_ccr2_notlb_latch_scout,
      spare_latch_scout, an_ac_back_inv_latch_scout, an_ac_back_inv_addr_latch_scout,
      an_ac_back_inv_lpar_id_latch_scout, lsu_tokens_latch_scout, lsu_req_latch_scout,
      lsu_ttype_latch_scout, lsu_ubits_latch_scout, lsu_wimge_latch_scout, lsu_addr_latch_scout,
      lsu_lpid_latch_scout, lsu_ind_latch_scout, lsu_gs_latch_scout, lsu_lbit_latch_scout,
      power_managed_latch_scout, cswitch_latch_scout, tlbwe_back_inv_latch_scout,
      tlbwe_back_inv_addr_latch_scout, tlbwe_back_inv_attr_latch_scout
    )
    siv <= cat(_siv_97, ac_func_scan_in)
    ac_func_scan_out <= ex1_valid_latch_scout[1]
    ex1_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_valid_latch_scin <= cat(ex1_valid_latch_scout[0], ex1_ttype_latch_scout[3])
    ex1_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_ttype_latch_scin <= cat(ex1_ttype_latch_scout[2..0], ex1_state_latch_scout[1])
    ex1_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_state_latch_scin <= cat(ex1_state_latch_scout[0], ex1_t_latch_scout[2])
    ex1_state_q <= ex1_state_latch_dout
    ex1_t_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_t_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_t_latch_scin <= cat(ex1_t_latch_scout[1..0], ex2_valid_latch_scout[1])
    ex1_t_q <= ex1_t_latch_dout
    ex1_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_itag_latch_scin <= cat(ex1_itag_latch_scout[5..0], ex2_itag_latch_scout[6])
    ex2_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_valid_latch_scin <= cat(ex2_valid_latch_scout[0], ex2_ttype_latch_scout[5])
    ex2_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_ttype_latch_scin <= cat(ex2_ttype_latch_scout[4..0], ex2_rs_is_latch_scout[8])
    ex2_ttype_q <= ex2_ttype_latch_dout
    ex2_rs_is_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_rs_is_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_rs_is_latch_scin <= cat(ex2_rs_is_latch_scout[7..0], ex2_state_latch_scout[1])
    ex2_rs_is_q <= ex2_rs_is_latch_dout
    ex2_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_state_latch_scin <= cat(ex2_state_latch_scout[0], ex2_t_latch_scout[2])
    ex2_state_q <= ex2_state_latch_dout
    ex2_t_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_t_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_t_latch_scin <= cat(ex2_t_latch_scout[1..0], ex3_valid_latch_scout[1])
    ex2_t_q <= ex2_t_latch_dout
    ex2_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_itag_latch_scin <= cat(ex2_itag_latch_scout[5..0], ex3_itag_latch_scout[6])
    ex3_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_valid_latch_scin <= cat(ex3_valid_latch_scout[0], ex3_ttype_latch_scout[5])
    ex3_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_ttype_latch_scin <= cat(ex3_ttype_latch_scout[4..0], ex3_rs_is_latch_scout[8])
    ex3_ttype_q <= ex3_ttype_latch_dout
    ex3_rs_is_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_rs_is_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_rs_is_latch_scin <= cat(ex3_rs_is_latch_scout[7..0], ex3_state_latch_scout[1])
    ex3_rs_is_q <= ex3_rs_is_latch_dout
    ex3_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_state_latch_scin <= cat(ex3_state_latch_scout[0], ex3_t_latch_scout[2])
    ex3_state_q <= ex3_state_latch_dout
    ex3_t_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_t_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_t_latch_scin <= cat(ex3_t_latch_scout[1..0], ex3_flush_req_latch_scout[1])
    ex3_t_q <= ex3_t_latch_dout
    ex3_flush_req_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_flush_req_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_flush_req_latch_scin <= cat(ex3_flush_req_latch_scout[0], ex3_ea_latch_scout[63])
    ex3_ea_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_ea_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_ea_latch_scin <= cat(ex3_ea_latch_scout[62..0], ex4_valid_latch_scout[1])
    ex3_ea_q <= ex3_ea_latch_dout
    ex3_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_itag_latch_scin <= cat(ex3_itag_latch_scout[5..0], ex4_itag_latch_scout[6])
    ex4_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_valid_latch_scin <= cat(ex4_valid_latch_scout[0], ex4_ttype_latch_scout[5])
    ex4_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_ttype_latch_scin <= cat(ex4_ttype_latch_scout[4..0], ex4_rs_is_latch_scout[8])
    ex4_ttype_q <= ex4_ttype_latch_dout
    ex4_rs_is_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_rs_is_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_rs_is_latch_scin <= cat(ex4_rs_is_latch_scout[7..0], ex4_state_latch_scout[1])
    ex4_rs_is_q <= ex4_rs_is_latch_dout
    ex4_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_state_latch_scin <= cat(ex4_state_latch_scout[0], ex4_t_latch_scout[2])
    ex4_state_q <= ex4_state_latch_dout
    ex4_t_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_t_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_t_latch_scin <= cat(ex4_t_latch_scout[1..0], ex5_valid_latch_scout[1])
    ex4_t_q <= ex4_t_latch_dout
    ex4_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_itag_latch_scin <= cat(ex4_itag_latch_scout[5..0], ex5_itag_latch_scout[6])
    ex5_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_valid_latch_scin <= cat(ex5_valid_latch_scout[0], ex5_ttype_latch_scout[5])
    ex5_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_ttype_latch_scin <= cat(ex5_ttype_latch_scout[4..0], ex5_rs_is_latch_scout[8])
    ex5_ttype_q <= ex5_ttype_latch_dout
    ex5_rs_is_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_rs_is_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_rs_is_latch_scin <= cat(ex5_rs_is_latch_scout[7..0], ex5_state_latch_scout[1])
    ex5_rs_is_q <= ex5_rs_is_latch_dout
    ex5_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_state_latch_scin <= cat(ex5_state_latch_scout[0], ex5_t_latch_scout[2])
    ex5_state_q <= ex5_state_latch_dout
    ex5_t_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_t_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_t_latch_scin <= cat(ex5_t_latch_scout[1..0], ex6_valid_latch_scout[1])
    ex5_t_q <= ex5_t_latch_dout
    ex5_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_itag_latch_scin <= cat(ex5_itag_latch_scout[5..0], ex6_itag_latch_scout[6])
    ex6_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_valid_latch_scin <= cat(ex6_valid_latch_scout[0], ex6_ttype_latch_scout[5])
    ex6_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_ttype_latch_scin <= cat(ex6_ttype_latch_scout[4..0], ex6_isel_latch_scout[2])
    ex6_ttype_q <= ex6_ttype_latch_dout
    ex6_isel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_isel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_isel_latch_scin <= cat(ex6_isel_latch_scout[1..0], ex6_size_latch_scout[3])
    ex6_isel_q <= ex6_isel_latch_dout
    ex6_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_size_latch_scin <= cat(ex6_size_latch_scout[2..0], ex6_gs_latch_scout)
    ex6_size_q <= ex6_size_latch_dout
    ex6_gs_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_gs_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_gs_latch_scin <= ex6_ts_latch_scout
    ex6_ts_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_ts_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_ts_latch_scin <= ex6_ind_latch_scout
    ex6_ind_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_ind_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_ind_latch_scin <= ex6_pid_latch_scout[13]
    ex6_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_pid_latch_scin <= cat(ex6_pid_latch_scout[12..0], ex6_lpid_latch_scout[7])
    ex6_pid_q <= ex6_pid_latch_dout
    ex6_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_lpid_latch_scin <= cat(ex6_lpid_latch_scout[6..0], ex1_itag_latch_scout[6])
    ex6_lpid_q <= ex6_lpid_latch_dout
    ex6_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_itag_latch_scin <= cat(ex6_itag_latch_scout[5..0], mm_xu_itag_latch_scout[6])
    mm_xu_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_xu_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_xu_itag_latch_scin <= cat(mm_xu_itag_latch_scout[5..0], ord_read_done_latch_scout[1])
    ord_np1_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ord_np1_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ord_np1_flush_latch_scin <= cat(ord_np1_flush_latch_scout[0], inv_seq_latch_scout[5])
    ord_read_done_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ord_read_done_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ord_read_done_latch_scin <= cat(ord_read_done_latch_scout[0], ord_write_done_latch_scout[1])
    ord_write_done_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ord_write_done_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ord_write_done_latch_scin <= cat(ord_write_done_latch_scout[0], ord_np1_flush_latch_scout[1])
    inv_seq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    inv_seq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    inv_seq_latch_scin <= cat(inv_seq_latch_scout[4..0], hold_req_latch_scout[1])
    inv_seq_q <= inv_seq_latch_dout
    hold_req_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    hold_req_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    hold_req_latch_scin <= cat(hold_req_latch_scout[0], hold_ack_latch_scout[1])
    hold_ack_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    hold_ack_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    hold_ack_latch_scin <= cat(hold_ack_latch_scout[0], hold_done_latch_scout[1])
    hold_done_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    hold_done_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    hold_done_latch_scin <= cat(hold_done_latch_scout[0], local_barrier_latch_scout[1])
    iu_flush_req_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    iu_flush_req_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    iu_flush_req_latch_scin <= cat(iu_flush_req_latch_scout[0], local_snoop_reject_latch_scout[1])
    bus_snoop_seq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    bus_snoop_seq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    bus_snoop_seq_latch_scin <= cat(bus_snoop_seq_latch_scout[0], bus_snoop_hold_req_latch_scout[1])
    bus_snoop_hold_req_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    bus_snoop_hold_req_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    bus_snoop_hold_req_latch_scin <= cat(bus_snoop_hold_req_latch_scout[0], bus_snoop_hold_ack_latch_scout[1])
    bus_snoop_hold_ack_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    bus_snoop_hold_ack_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    bus_snoop_hold_ack_latch_scin <= cat(bus_snoop_hold_ack_latch_scout[0], bus_snoop_hold_done_latch_scout[1])
    bus_snoop_hold_done_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    bus_snoop_hold_done_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    bus_snoop_hold_done_latch_scin <= cat(bus_snoop_hold_done_latch_scout[0], tlbi_complete_latch_scout[1])
    tlbi_complete_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlbi_complete_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlbi_complete_latch_scin <= cat(tlbi_complete_latch_scout[0], iu_flush_req_latch_scout[1])
    local_barrier_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    local_barrier_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    local_barrier_latch_scin <= cat(local_barrier_latch_scout[0], global_barrier_latch_scout[1])
    global_barrier_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    global_barrier_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    global_barrier_latch_scin <= cat(global_barrier_latch_scout[0], ex3_illeg_instr_latch_scout[1])
    ex3_illeg_instr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_illeg_instr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_illeg_instr_latch_scin <= cat(ex3_illeg_instr_latch_scout[0], ex4_illeg_instr_latch_scout[1])
    ex4_illeg_instr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_illeg_instr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_illeg_instr_latch_scin <= cat(ex4_illeg_instr_latch_scout[0], ex5_illeg_instr_latch_scout[1])
    ex5_illeg_instr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_illeg_instr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_illeg_instr_latch_scin <= cat(ex5_illeg_instr_latch_scout[0], ex6_illeg_instr_latch_scout[1])
    ex6_illeg_instr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_illeg_instr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_illeg_instr_latch_scin <= cat(ex6_illeg_instr_latch_scout[0], ex7_illeg_instr_latch_scout[1])
    ex7_illeg_instr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_illeg_instr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_illeg_instr_latch_scin <= cat(ex7_illeg_instr_latch_scout[0], ex3_ivax_lpid_reject_latch_scout[1])
    ex3_ivax_lpid_reject_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_ivax_lpid_reject_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_ivax_lpid_reject_latch_scin <= cat(ex3_ivax_lpid_reject_latch_scout[0], ex4_ivax_lpid_reject_latch_scout[1])
    ex4_ivax_lpid_reject_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_ivax_lpid_reject_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_ivax_lpid_reject_latch_scin <= cat(ex4_ivax_lpid_reject_latch_scout[0], bus_snoop_seq_latch_scout[1])
    local_snoop_reject_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    local_snoop_reject_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    local_snoop_reject_latch_scin <= cat(local_snoop_reject_latch_scout[0], snoop_valid_latch_scout[2])
    snoop_coming_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_coming_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_coming_latch_scin <= cat(snoop_coming_latch_scout[3..0], mm_xu_quiesce_latch_scout[1])
    snoop_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_valid_latch_scin <= cat(snoop_valid_latch_scout[1..0], snoop_attr_latch_scout[34])
    snoop_attr_latch_act <= snoop_coming_q[1]
    snoop_attr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_attr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_attr_latch_scin <= cat(snoop_attr_latch_scout[33..0], snoop_vpn_latch_scout[51])
    snoop_vpn_latch_act <= snoop_coming_q[1]
    snoop_vpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_vpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_vpn_latch_scin <= cat(snoop_vpn_latch_scout[50..0], snoop_attr_clone_latch_scout[25])
    snoop_vpn_q <= snoop_vpn_latch_dout
    snoop_attr_clone_latch_act <= snoop_coming_q[0]
    snoop_attr_clone_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_attr_clone_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_attr_clone_latch_scin <= cat(snoop_attr_clone_latch_scout[24..0], snoop_attr_tlb_spec_latch_scout[1])
    snoop_attr_tlb_spec_latch_act <= snoop_coming_q[1]
    snoop_attr_tlb_spec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_attr_tlb_spec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_attr_tlb_spec_latch_scin <= cat(snoop_attr_tlb_spec_latch_scout[0], snoop_vpn_clone_latch_scout[51])
    snoop_vpn_clone_latch_act <= snoop_coming_q[0]
    snoop_vpn_clone_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_vpn_clone_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_vpn_clone_latch_scin <= cat(snoop_vpn_clone_latch_scout[50..0], snoop_ack_latch_scout[2])
    snoop_vpn_clone_q <= snoop_vpn_clone_latch_dout
    snoop_ack_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_ack_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_ack_latch_scin <= cat(snoop_ack_latch_scout[1..0], snoop_coming_latch_scout[4])
    mm_xu_quiesce_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_xu_quiesce_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_xu_quiesce_latch_scin <= cat(mm_xu_quiesce_latch_scout[0], mm_pc_quiesce_latch_scout[7])
    mm_pc_quiesce_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_pc_quiesce_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_pc_quiesce_latch_scin <= cat(mm_pc_quiesce_latch_scout[6..0], inv_seq_inprogress_latch_scout[5])
    an_ac_back_inv_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    an_ac_back_inv_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    an_ac_back_inv_latch_scin <= cat(an_ac_back_inv_latch_scout[7..0], an_ac_back_inv_addr_latch_scout[41])
    an_ac_back_inv_addr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    an_ac_back_inv_addr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    an_ac_back_inv_addr_latch_scin <= cat(an_ac_back_inv_addr_latch_scout[40..0], an_ac_back_inv_lpar_id_latch_scout[7])
    an_ac_back_inv_addr_q <= an_ac_back_inv_addr_latch_dout
    an_ac_back_inv_lpar_id_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    an_ac_back_inv_lpar_id_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    an_ac_back_inv_lpar_id_latch_scin <= cat(an_ac_back_inv_lpar_id_latch_scout[6..0], lsu_tokens_latch_scout[1])
    an_ac_back_inv_lpar_id_q <= an_ac_back_inv_lpar_id_latch_dout
    lsu_tokens_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lsu_tokens_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lsu_tokens_latch_scin <= cat(lsu_tokens_latch_scout[0], lsu_req_latch_scout[1])
    lsu_tokens_q <= lsu_tokens_latch_dout
    lsu_req_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lsu_req_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lsu_req_latch_scin <= cat(lsu_req_latch_scout[0], lsu_ttype_latch_scout[1])
    lsu_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lsu_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lsu_ttype_latch_scin <= cat(lsu_ttype_latch_scout[0], lsu_ubits_latch_scout[3])
    lsu_ttype_q <= lsu_ttype_latch_dout
    lsu_ubits_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lsu_ubits_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lsu_ubits_latch_scin <= cat(lsu_ubits_latch_scout[2..0], lsu_wimge_latch_scout[4])
    lsu_ubits_q <= lsu_ubits_latch_dout
    lsu_wimge_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lsu_wimge_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lsu_wimge_latch_scin <= cat(lsu_wimge_latch_scout[3..0], lsu_addr_latch_scout[41])
    lsu_wimge_q <= lsu_wimge_latch_dout
    lsu_addr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lsu_addr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lsu_addr_latch_scin <= cat(lsu_addr_latch_scout[40..0], lsu_lpid_latch_scout[7])
    lsu_addr_q <= lsu_addr_latch_dout
    lsu_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lsu_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lsu_lpid_latch_scin <= cat(lsu_lpid_latch_scout[6..0], lsu_ind_latch_scout)
    lsu_lpid_q <= lsu_lpid_latch_dout
    lsu_ind_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lsu_ind_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lsu_ind_latch_scin <= lsu_gs_latch_scout
    lsu_gs_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lsu_gs_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lsu_gs_latch_scin <= lsu_lbit_latch_scout
    lsu_lbit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lsu_lbit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lsu_lbit_latch_scin <= power_managed_latch_scout[3]
    power_managed_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    power_managed_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    power_managed_latch_scin <= cat(power_managed_latch_scout[2..0], cswitch_latch_scout[3])
    cswitch_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cswitch_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cswitch_latch_scin <= cat(cswitch_latch_scout[2..0], tlbwe_back_inv_latch_scout[3])
    tlbwe_back_inv_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlbwe_back_inv_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlbwe_back_inv_latch_scin <= cat(tlbwe_back_inv_latch_scout[2..0], tlbwe_back_inv_addr_latch_scout[51])
    tlbwe_back_inv_q <= tlbwe_back_inv_latch_dout
    tlbwe_back_inv_addr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlbwe_back_inv_addr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlbwe_back_inv_addr_latch_scin <= cat(tlbwe_back_inv_addr_latch_scout[50..0], tlbwe_back_inv_attr_latch_scout[34])
    tlbwe_back_inv_addr_q <= tlbwe_back_inv_addr_latch_dout
    tlbwe_back_inv_attr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlbwe_back_inv_attr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlbwe_back_inv_attr_latch_scin <= cat(tlbwe_back_inv_attr_latch_scout[33..0], ac_func_scan_in)
    inv_seq_inprogress_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    inv_seq_inprogress_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    inv_seq_inprogress_latch_scin <= cat(inv_seq_inprogress_latch_scout[4..0], xu_mm_ccr2_notlb_latch_scout[12])
    xu_mm_ccr2_notlb_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_mm_ccr2_notlb_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_mm_ccr2_notlb_latch_scin <= cat(xu_mm_ccr2_notlb_latch_scout[11..0], spare_latch_scout[15])
    spare_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_latch_scin <= cat(spare_latch_scout[14..0], an_ac_back_inv_latch_scout[8])
    epcr_dgtmi_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    epcr_dgtmi_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    epcr_dgtmi_latch_scin <= tidn.replicate(2)
    lpidr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lpidr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lpidr_latch_scin <= tidn.replicate(8)
    mmucr1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr1_latch_scin <= tidn.replicate(8)
    mmucr1_csinv_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr1_csinv_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr1_csinv_latch_scin <= tidn.replicate(2)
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
    power_managed_d_0_0 <= power_managed_q[0]
    power_managed_d_1_1 <= power_managed_q[1]
    power_managed_d_2_2 <= power_managed_q[2]
    power_managed_d <= cat(ac_an_power_managed, power_managed_d_2_2, power_managed_d_1_1, power_managed_d_0_0)
    mm_pc_quiesce_d_1_0 <= (~inval_quiesce_b)
    mm_pc_quiesce_d <= cat(tlb_req_quiesce, tlb_ctl_quiesce, htw_quiesce, mm_pc_quiesce_d_1_0)
    ex1_state_d_0_0 <= reduce_or((xu_mm_msr_pr & xu_mm_rf1_val))
    ex1_state_d_1_1 <= reduce_or((xu_mm_msr_gs & xu_mm_rf1_val))
    ex1_state_d <= cat(ex1_state_d_1_1, ex1_state_d_0_0)
    ex2_ttype_d_1_0 <= cat(xu_mm_ex1_is_csync, xu_mm_ex1_is_isync)
    ex2_ttype_d <= cat(ex1_ttype_q, ex2_ttype_d_1_0)
    ex3_ttype_d_0_0 <= (ex2_ttype_q[0] & (~mmucr1_csinv_q[0]))
    ex3_ttype_d_1_1 <= (ex2_ttype_q[1] & (~mmucr1_csinv_q[1]))
    ex3_ttype_d_5_2 <= ex2_ttype_q[5..2]
    ex3_ttype_d <= cat(ex3_ttype_d_5_2, ex3_ttype_d_1_1, ex3_ttype_d_0_0)
    _mas6_isize_not_supp_0_0_98 = (((mas6_1_isize == lit(1, width: 4)) | (mas6_1_isize == lit(3, width: 4))) | (mas6_1_isize == lit(5, width: 4)))
    _mas6_isize_not_supp_0_0_99 = ((_mas6_isize_not_supp_0_0_98 | (mas6_1_isize == lit(7, width: 4))) | (mas6_1_isize == lit(10, width: 4)))
    _mas6_isize_not_supp_0_0_100 = (((mas6_1_isize == lit(5, width: 4)) | (mas6_1_isize == lit(9, width: 4))) & (mas6_1_sind == lit(1, width: 1)))
    _mas6_isize_not_supp_0_0_101 = ((_mas6_isize_not_supp_0_0_99 & (mas6_1_sind == lit(0, width: 1))) | _mas6_isize_not_supp_0_0_100)
    mas6_isize_not_supp_0_0 <= (~_mas6_isize_not_supp_0_0_101)
    _mas6_isize_not_supp_1_1_102 = (((mas6_0_isize == lit(1, width: 4)) | (mas6_0_isize == lit(3, width: 4))) | (mas6_0_isize == lit(5, width: 4)))
    _mas6_isize_not_supp_1_1_103 = ((_mas6_isize_not_supp_1_1_102 | (mas6_0_isize == lit(7, width: 4))) | (mas6_0_isize == lit(10, width: 4)))
    _mas6_isize_not_supp_1_1_104 = (((mas6_0_isize == lit(5, width: 4)) | (mas6_0_isize == lit(9, width: 4))) & (mas6_0_sind == lit(1, width: 1)))
    _mas6_isize_not_supp_1_1_105 = ((_mas6_isize_not_supp_1_1_103 & (mas6_0_sind == lit(0, width: 1))) | _mas6_isize_not_supp_1_1_104)
    mas6_isize_not_supp_1_1 <= (~_mas6_isize_not_supp_1_1_105)
    mas6_isize_not_supp <= cat(mas6_isize_not_supp_1_1, mas6_isize_not_supp_0_0)
    mas5_slpid_neq_lpidr_0_0 <= (~(mas5_1_slpid == lpidr_q))
    mas5_slpid_neq_lpidr_1_1 <= (~(mas5_0_slpid == lpidr_q))
    mas5_slpid_neq_lpidr <= cat(mas5_slpid_neq_lpidr_1_1, mas5_slpid_neq_lpidr_0_0)
    _iu_flush_req_d_0_0_106 = (((~ex6_valid_q[0]) & inv_seq_local_barrier_set) | (((~tlbwe_back_inv_q[2]) & inv_seq_hold_req[0]) & inv_seq_tlbwe_inprogress))
    iu_flush_req_d_0_0 <= (_iu_flush_req_d_0_0_106 | (inv_seq_hold_req[0] & inv_seq_tlb0fi_inprogress))
    _iu_flush_req_d_1_1_107 = (((~ex6_valid_q[1]) & inv_seq_local_barrier_set) | (((~tlbwe_back_inv_q[3]) & inv_seq_hold_req[1]) & inv_seq_tlbwe_inprogress))
    iu_flush_req_d_1_1 <= (_iu_flush_req_d_1_1_107 | (inv_seq_hold_req[1] & inv_seq_tlb0fi_inprogress))
    iu_flush_req_d <= cat(iu_flush_req_d_1_1, iu_flush_req_d_0_0)
    inv_seq_inprogress_d <= cat(
      inv_seq_snoop_inprogress, inv_seq_snoop_inprogress, inv_seq_tlb0fi_inprogress,
      inv_seq_tlb0fi_inprogress, inv_seq_tlbwe_inprogress, inv_seq_tlbwe_inprogress
    )
    inv_seq_snoop_inprogress_q_0_0 <= inv_seq_inprogress_q[4]
    inv_seq_snoop_inprogress_q_1_1 <= inv_seq_inprogress_q[5]
    inv_seq_snoop_inprogress_q <= cat(inv_seq_snoop_inprogress_q_1_1, inv_seq_snoop_inprogress_q_0_0)
    inv_seq_tlb0fi_inprogress_q_0_0 <= inv_seq_inprogress_q[2]
    inv_seq_tlb0fi_inprogress_q_1_1 <= inv_seq_inprogress_q[3]
    inv_seq_tlb0fi_inprogress_q <= cat(inv_seq_tlb0fi_inprogress_q_1_1, inv_seq_tlb0fi_inprogress_q_0_0)
    inv_seq_tlbwe_inprogress_q_0_0 <= inv_seq_inprogress_q[0]
    inv_seq_tlbwe_inprogress_q_1_1 <= inv_seq_inprogress_q[1]
    inv_seq_tlbwe_inprogress_q <= cat(inv_seq_tlbwe_inprogress_q_1_1, inv_seq_tlbwe_inprogress_q_0_0)
    _hold_ack_d_0_0_108 = (((inv_seq_local_done == lit(1, width: 1)) | (inv_seq_tlb0fi_done == lit(1, width: 1))) | (inv_seq_tlbwe_snoop_done == lit(1, width: 1)))
    hold_ack_d_0_0 <= mux(_hold_ack_d_0_0_108, lit(0, width: 1), mux((hold_ack_q[0] == lit(0, width: 1)), iu_mm_hold_ack[0], hold_ack_q[0]))
    hold_ack_d_1_1 <= mux(_hold_ack_d_0_0_108, lit(0, width: 1), mux((hold_ack_q[1] == lit(0, width: 1)), iu_mm_hold_ack[1], hold_ack_q[1]))
    hold_ack_d <= cat(hold_ack_d_1_1, hold_ack_d_0_0)
    bus_snoop_hold_req_d <= cat(bus_snoop_seq_hold_req, bus_snoop_seq_hold_req)
    bus_snoop_hold_done_d <= cat(bus_snoop_seq_done, bus_snoop_seq_done)
    _bus_snoop_hold_ack_d_0_0_109 = mux((bus_snoop_hold_ack_q[0] == lit(0, width: 1)), iu_mm_bus_snoop_hold_ack[0], bus_snoop_hold_ack_q[0])
    bus_snoop_hold_ack_d_0_0 <= mux((inv_seq_snoop_done == lit(1, width: 1)), lit(0, width: 1), _bus_snoop_hold_ack_d_0_0_109)
    _bus_snoop_hold_ack_d_1_1_110 = mux((bus_snoop_hold_ack_q[1] == lit(0, width: 1)), iu_mm_bus_snoop_hold_ack[1], bus_snoop_hold_ack_q[1])
    bus_snoop_hold_ack_d_1_1 <= mux((inv_seq_snoop_done == lit(1, width: 1)), lit(0, width: 1), _bus_snoop_hold_ack_d_1_1_110)
    bus_snoop_hold_ack_d <= cat(bus_snoop_hold_ack_d_1_1, bus_snoop_hold_ack_d_0_0)
    _an_ac_back_inv_d_0_0_111 = (((an_ac_back_inv_q[6] & an_ac_back_inv_q[5]) & (~(an_ac_back_inv_lpar_id_q == lpidr_q))) & ((xu_mm_ccr2_notlb_q[12] == lit(1, width: 1)) | mmucr1_q[0]))
    an_ac_back_inv_d_0_0 <= (_an_ac_back_inv_d_0_0_111 | (((an_ac_back_inv_q[6] & an_ac_back_inv_q[5]) & power_managed_q[3]) & power_managed_q[2]))
    an_ac_back_inv_d_1_1 <= mux((inval_snoop_forme == lit(0, width: 1)), an_ac_back_inv_local, an_ac_back_inv_q[1])
    an_ac_back_inv_d_2_2 <= mux((inval_snoop_forme == lit(0, width: 1)), an_ac_back_inv_ind, an_ac_back_inv_q[2])
    an_ac_back_inv_d_3_3 <= mux((inval_snoop_forme == lit(0, width: 1)), an_ac_back_inv_gs, an_ac_back_inv_q[3])
    an_ac_back_inv_d_4_4 <= mux((inval_snoop_forme == lit(0, width: 1)), an_ac_back_inv_lbit, an_ac_back_inv_q[4])
    an_ac_back_inv_d_5_5 <= mux((inval_snoop_forme == lit(0, width: 1)), an_ac_back_inv_q[7], mux((inv_seq_snoop_done == lit(1, width: 1)), lit(0, width: 1), an_ac_back_inv_q[5]))
    an_ac_back_inv_d_6_6 <= mux((inval_snoop_forme == lit(0, width: 1)), an_ac_back_inv_q[8], mux((inv_seq_snoop_done == lit(1, width: 1)), lit(0, width: 1), an_ac_back_inv_q[6]))
    an_ac_back_inv_d <= cat(
      an_ac_back_inv, an_ac_back_inv_target, an_ac_back_inv_d_6_6, an_ac_back_inv_d_5_5,
      an_ac_back_inv_d_4_4, an_ac_back_inv_d_3_3, an_ac_back_inv_d_2_2, an_ac_back_inv_d_1_1,
      an_ac_back_inv_d_0_0
    )
    tlbwe_back_inv_d_0_0 <= mux((tlbwe_back_inv_q[0] == lit(0, width: 1)), (tlbwe_back_inv_q[1] & tlb_tag5_write), mux((inv_seq_tlbwe_snoop_done == lit(1, width: 1)), lit(0, width: 1), tlbwe_back_inv_q[0]))
    _tlbwe_back_inv_d_1_1_112 = mux(_ord_read_done_d_36, lit(0, width: 1), mux((inv_seq_tlbwe_snoop_done == lit(1, width: 1)), lit(0, width: 1), tlbwe_back_inv_q[1]))
    tlbwe_back_inv_d_1_1 <= mux((tlbwe_back_inv_q[1] == lit(0, width: 1)), tlbwe_back_inv_valid, _tlbwe_back_inv_d_1_1_112)
    _tlbwe_back_inv_d_3_2_113 = mux(_ord_read_done_d_36, lit(0, width: 2), mux((inv_seq_tlbwe_snoop_done == lit(1, width: 1)), lit(0, width: 2), tlbwe_back_inv_q[3..2]))
    tlbwe_back_inv_d_3_2 <= mux((tlbwe_back_inv_q[1] == lit(0, width: 1)), tlbwe_back_inv_thdid, _tlbwe_back_inv_d_3_2_113)
    tlbwe_back_inv_d <= cat(tlbwe_back_inv_d_3_2, tlbwe_back_inv_d_1_1, tlbwe_back_inv_d_0_0)
    lsu_addr_d_7_0 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[7..0], mux((inv_seq_tlbi_load == lit(1, width: 1)), ex6_pid_q[7..0], lsu_addr_q[7..0]))
    _lsu_addr_d_9_8_114 = mux(((ex6_isel_q[2] == lit(1, width: 1)) & (inv_seq_tlbi_load == lit(1, width: 1))), lit(2, width: 2), lsu_addr_q[9..8])
    _lsu_addr_d_9_8_115 = mux(((ex6_isel_q[2] == lit(0, width: 1)) & (inv_seq_tlbi_load == lit(1, width: 1))), ex6_isel_q[1..0], _lsu_addr_d_9_8_114)
    lsu_addr_d_9_8 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[9..8], _lsu_addr_d_9_8_115)
    lsu_addr_d_10_10 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[10], mux((inv_seq_tlbi_load == lit(1, width: 1)), ex6_pid_q[13], lsu_addr_q[10]))
    lsu_addr_d_11_11 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[11], mux((inv_seq_tlbi_load == lit(1, width: 1)), ex6_ts_q, lsu_addr_q[11]))
    _lsu_addr_d_15_12_116 = mux(((inv_seq_tlbi_load == lit(1, width: 1)) & (ex6_size_large == lit(0, width: 1))), ex3_ea_q[15..12], lsu_addr_q[15..12])
    _lsu_addr_d_15_12_117 = mux(((inv_seq_tlbi_load == lit(1, width: 1)) & (ex6_size_large == lit(1, width: 1))), ex6_size_q, _lsu_addr_d_15_12_116)
    lsu_addr_d_15_12 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[15..12], _lsu_addr_d_15_12_117)
    _lsu_addr_d_19_16_118 = (((ex6_size_q == lit(10, width: 4)) | (ex6_size_q == lit(9, width: 4))) | (ex6_size_q == lit(7, width: 4)))
    _lsu_addr_d_19_16_119 = (((inv_seq_tlbi_load == lit(1, width: 1)) & (mmucr1[1] == lit(1, width: 1))) & (_lsu_addr_d_19_16_118 | (ex6_size_q == lit(5, width: 4))))
    _lsu_addr_d_19_16_120 = (((inv_seq_tlbi_load == lit(1, width: 1)) & (mmucr1[1] == lit(0, width: 1))) & (_lsu_addr_d_19_16_118 | (ex6_size_q == lit(5, width: 4))))
    _lsu_addr_d_19_16_121 = mux(_lsu_addr_d_19_16_120, ex3_ea_q[36..33], mux((inv_seq_tlbi_load == lit(1, width: 1)), ex3_ea_q[19..16], lsu_addr_q[19..16]))
    lsu_addr_d_19_16 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[19..16], mux(_lsu_addr_d_19_16_119, ex3_ea_q[40..37], _lsu_addr_d_19_16_121))
    _lsu_addr_d_21_20_122 = (((ex6_isel_q[2] == lit(0, width: 1)) & (inv_seq_tlbi_load == lit(1, width: 1))) & (mmucr1[1] == lit(1, width: 1)))
    _lsu_addr_d_21_20_123 = (((ex6_isel_q[2] == lit(0, width: 1)) & (inv_seq_tlbi_load == lit(1, width: 1))) & (mmucr1[1] == lit(0, width: 1)))
    _lsu_addr_d_21_20_124 = mux(((ex6_isel_q[2] == lit(0, width: 1)) & (inv_seq_tlbi_load == lit(1, width: 1))), ex3_ea_q[21..20], lsu_addr_q[21..20])
    _lsu_addr_d_21_20_125 = mux((_lsu_addr_d_21_20_122 & _lsu_addr_d_19_16_118), ex3_ea_q[42..41], mux((_lsu_addr_d_21_20_123 & _lsu_addr_d_19_16_118), ex3_ea_q[38..37], _lsu_addr_d_21_20_124))
    _lsu_addr_d_21_20_126 = mux(((ex6_isel_q[2] == lit(1, width: 1)) & (inv_seq_tlbi_load == lit(1, width: 1))), ex6_isel_q[1..0], _lsu_addr_d_21_20_125)
    lsu_addr_d_21_20 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[21..20], _lsu_addr_d_21_20_126)
    _lsu_addr_d_23_22_127 = (((inv_seq_tlbi_load == lit(1, width: 1)) & (mmucr1[1] == lit(1, width: 1))) & _lsu_addr_d_19_16_118)
    _lsu_addr_d_23_22_128 = (((inv_seq_tlbi_load == lit(1, width: 1)) & (mmucr1[1] == lit(0, width: 1))) & _lsu_addr_d_19_16_118)
    _lsu_addr_d_23_22_129 = mux(_lsu_addr_d_23_22_128, ex3_ea_q[40..39], mux((inv_seq_tlbi_load == lit(1, width: 1)), ex3_ea_q[23..22], lsu_addr_q[23..22]))
    lsu_addr_d_23_22 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[23..22], mux(_lsu_addr_d_23_22_127, ex3_ea_q[44..43], _lsu_addr_d_23_22_129))
    _lsu_addr_d_27_24_130 = (((inv_seq_tlbi_load == lit(1, width: 1)) & (mmucr1[1] == lit(1, width: 1))) & ((ex6_size_q == lit(10, width: 4)) | (ex6_size_q == lit(9, width: 4))))
    _lsu_addr_d_27_24_131 = (((inv_seq_tlbi_load == lit(1, width: 1)) & (mmucr1[1] == lit(0, width: 1))) & ((ex6_size_q == lit(10, width: 4)) | (ex6_size_q == lit(9, width: 4))))
    _lsu_addr_d_27_24_132 = mux(_lsu_addr_d_27_24_131, ex3_ea_q[44..41], mux((inv_seq_tlbi_load == lit(1, width: 1)), ex3_ea_q[27..24], lsu_addr_q[27..24]))
    lsu_addr_d_27_24 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[27..24], mux(_lsu_addr_d_27_24_130, ex3_ea_q[48..45], _lsu_addr_d_27_24_132))
    _lsu_addr_d_29_28_133 = (((inv_seq_tlbi_load == lit(1, width: 1)) & (mmucr1[1] == lit(1, width: 1))) & (ex6_size_q == lit(10, width: 4)))
    _lsu_addr_d_29_28_134 = (((inv_seq_tlbi_load == lit(1, width: 1)) & (mmucr1[1] == lit(0, width: 1))) & (ex6_size_q == lit(10, width: 4)))
    _lsu_addr_d_29_28_135 = mux(_lsu_addr_d_29_28_134, ex3_ea_q[46..45], mux((inv_seq_tlbi_load == lit(1, width: 1)), ex3_ea_q[29..28], lsu_addr_q[29..28]))
    lsu_addr_d_29_28 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[29..28], mux(_lsu_addr_d_29_28_133, ex3_ea_q[50..49], _lsu_addr_d_29_28_135))
    lsu_addr_d_36_30 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[36..30], mux((inv_seq_tlbi_load == lit(1, width: 1)), ex3_ea_q[36..30], lsu_addr_q[36..30]))
    lsu_addr_d_41_37 <= mux((inv_seq_htw_load == lit(1, width: 1)), htw_lsu_addr[41..37], mux((inv_seq_tlbi_load == lit(1, width: 1)), ex6_pid_q[12..8], lsu_addr_q[41..37]))
    lsu_addr_d <= cat(
      lsu_addr_d_41_37, lsu_addr_d_36_30, lsu_addr_d_29_28, lsu_addr_d_27_24, lsu_addr_d_23_22,
      lsu_addr_d_21_20, lsu_addr_d_19_16, lsu_addr_d_15_12, lsu_addr_d_11_11, lsu_addr_d_10_10,
      lsu_addr_d_9_8, lsu_addr_d_7_0
    )
    snoop_valid_d <= cat(inv_seq_ierat_snoop_val, inv_seq_derat_snoop_val, inv_seq_tlb_snoop_val)
    snoop_coming_d_0_0 <= (snoop_coming_d_4_4 | mmucr2_act_override)
    snoop_coming_d_1_1 <= (snoop_coming_d_4_4 | mmucr2_act_override)
    snoop_coming_d_2_2 <= snoop_coming_d_4_4
    snoop_coming_d_3_3 <= snoop_coming_d_4_4
    snoop_coming_d_4_4 <= (((inv_seq_tlb0fi_inprogress | inv_seq_tlbwe_inprogress) | inv_seq_local_inprogress) | inv_seq_snoop_inprogress)
    snoop_coming_d <= cat(
      snoop_coming_d_4_4, snoop_coming_d_3_3, snoop_coming_d_2_2, snoop_coming_d_1_1,
      snoop_coming_d_0_0
    )
    snoop_attr_d_0_0 <= mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), an_ac_back_inv_q[2], mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_attr_q[0], ex6_ind_q))
    _snoop_attr_d_8_1_136 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_attr_q[8..1], mux((inv_seq_tlb0fi_inprogress_q_1_1 == lit(1, width: 1)), lpidr_q, ex6_lpid_q))
    snoop_attr_d_8_1 <= mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), an_ac_back_inv_lpar_id_q, _snoop_attr_d_8_1_136)
    _snoop_attr_d_14_9_137 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_attr_q[14..9], ex6_pid_q[13..8])
    snoop_attr_d_14_9 <= mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), cat(an_ac_back_inv_addr_q[10], an_ac_back_inv_addr_q[41..37]), _snoop_attr_d_14_9_137)
    snoop_attr_d_15_15 <= mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), back_inv_tid_nz, mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_tid_nz, ex6_tid_nz))
    snoop_attr_d_16_16 <= ((~inv_seq_tlbwe_inprogress_q_1_1) | (~tlbwe_back_inv_attr_q[16]))
    _snoop_attr_d_20_17_138 = ((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)) & (an_ac_back_inv_q[4] == lit(0, width: 1)))
    _snoop_attr_d_20_17_139 = ((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)) & (an_ac_back_inv_q[4] == lit(1, width: 1)))
    _snoop_attr_d_20_17_140 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_attr_q[20..17], ex6_size_q)
    snoop_attr_d_20_17 <= mux(_snoop_attr_d_20_17_138, lit(1, width: 4), mux(_snoop_attr_d_20_17_139, an_ac_back_inv_addr_q[15..12], _snoop_attr_d_20_17_140))
    _snoop_attr_d_30_21_141 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_attr_q[30..21], cat(ex6_gs_q, ex6_ts_q, ex6_pid_q[7..0]))
    snoop_attr_d_30_21 <= mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), cat(an_ac_back_inv_q[3], an_ac_back_inv_addr_q[11], an_ac_back_inv_addr_q[7..0]), _snoop_attr_d_30_21_141)
    _snoop_attr_d_33_31_142 = ((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)) & (an_ac_back_inv_addr_q[9..8] == lit(2, width: 2)))
    _snoop_attr_d_33_31_143 = ((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)) & (an_ac_back_inv_addr_q[9..8] != lit(2, width: 2)))
    _snoop_attr_d_33_31_144 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), lit(3, width: 3), (ex6_isel_q & (~inv_seq_tlb0fi_inprogress_q_1_1).replicate(3)))
    _snoop_attr_d_33_31_145 = mux(_snoop_attr_d_33_31_143, cat(lit(0, width: 1), an_ac_back_inv_addr_q[9..8]), _snoop_attr_d_33_31_144)
    snoop_attr_d_33_31 <= mux(_snoop_attr_d_33_31_142, cat(lit(1, width: 1), an_ac_back_inv_addr_q[21..20]), _snoop_attr_d_33_31_145)
    snoop_attr_d_34_34 <= (~inv_seq_snoop_inprogress_q_1_1)
    snoop_attr_d <= cat(
      snoop_attr_d_34_34, snoop_attr_d_33_31, snoop_attr_d_30_21, snoop_attr_d_20_17,
      snoop_attr_d_16_16, snoop_attr_d_15_15, snoop_attr_d_14_9, snoop_attr_d_8_1, snoop_attr_d_0_0
    )
    snoop_attr_tlb_spec_d_0_0 <= inv_seq_tlb0fi_inprogress_q_1_1
    snoop_attr_tlb_spec_d <= cat(lit(0, width: 1), snoop_attr_tlb_spec_d_0_0)
    _snoop_attr_clone_d_5_0_146 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_attr_q[14..9], ex6_pid_q[13..8])
    snoop_attr_clone_d_5_0 <= mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), cat(an_ac_back_inv_addr_q[10], an_ac_back_inv_addr_q[41..37]), _snoop_attr_clone_d_5_0_146)
    snoop_attr_clone_d_6_6 <= mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), back_inv_tid_nz, mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_tid_nz, ex6_tid_nz))
    snoop_attr_clone_d_7_7 <= ((~inv_seq_tlbwe_inprogress_q_0_0) | (~tlbwe_back_inv_attr_q[16]))
    _snoop_attr_clone_d_11_8_147 = ((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)) & (an_ac_back_inv_q[4] == lit(0, width: 1)))
    _snoop_attr_clone_d_11_8_148 = ((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)) & (an_ac_back_inv_q[4] == lit(1, width: 1)))
    _snoop_attr_clone_d_11_8_149 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_attr_q[20..17], ex6_size_q)
    snoop_attr_clone_d_11_8 <= mux(_snoop_attr_clone_d_11_8_147, lit(1, width: 4), mux(_snoop_attr_clone_d_11_8_148, an_ac_back_inv_addr_q[15..12], _snoop_attr_clone_d_11_8_149))
    _snoop_attr_clone_d_21_12_150 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_attr_q[30..21], cat(ex6_gs_q, ex6_ts_q, ex6_pid_q[7..0]))
    snoop_attr_clone_d_21_12 <= mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), cat(an_ac_back_inv_q[3], an_ac_back_inv_addr_q[11], an_ac_back_inv_addr_q[7..0]), _snoop_attr_clone_d_21_12_150)
    _snoop_attr_clone_d_24_22_151 = ((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)) & (an_ac_back_inv_addr_q[9..8] == lit(2, width: 2)))
    _snoop_attr_clone_d_24_22_152 = ((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)) & (an_ac_back_inv_addr_q[9..8] != lit(2, width: 2)))
    _snoop_attr_clone_d_24_22_153 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), lit(3, width: 3), (ex6_isel_q & (~inv_seq_tlb0fi_inprogress_q_0_0).replicate(3)))
    _snoop_attr_clone_d_24_22_154 = mux(_snoop_attr_clone_d_24_22_152, cat(lit(0, width: 1), an_ac_back_inv_addr_q[9..8]), _snoop_attr_clone_d_24_22_153)
    snoop_attr_clone_d_24_22 <= mux(_snoop_attr_clone_d_24_22_151, cat(lit(1, width: 1), an_ac_back_inv_addr_q[21..20]), _snoop_attr_clone_d_24_22_154)
    snoop_attr_clone_d_25_25 <= (~inv_seq_snoop_inprogress_q_0_0)
    snoop_attr_clone_d <= cat(
      snoop_attr_clone_d_25_25, snoop_attr_clone_d_24_22, snoop_attr_clone_d_21_12,
      snoop_attr_clone_d_11_8, snoop_attr_clone_d_7_7, snoop_attr_clone_d_6_6, snoop_attr_clone_d_5_0
    )
    _snoop_vpn_d_19_0_155 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_addr_q[19..0], ex3_ea_q[31..12])
    snoop_vpn_d_19_0 <= mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), an_ac_back_inv_addr_q[31..12], _snoop_vpn_d_19_0_155)
    _snoop_vpn_d_20_20_156 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_addr_q[20], ex3_ea_q[32])
    snoop_vpn_d_20_20 <= mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), an_ac_back_inv_addr_q[32], _snoop_vpn_d_20_20_156)
    _snoop_vpn_d_24_21_157 = ((an_ac_back_inv_addr_q[15..12] == lit(10, width: 4)) | (an_ac_back_inv_addr_q[15..12] == lit(9, width: 4)))
    _snoop_vpn_d_24_21_158 = ((_snoop_vpn_d_24_21_157 | (an_ac_back_inv_addr_q[15..12] == lit(7, width: 4))) | (an_ac_back_inv_addr_q[15..12] == lit(5, width: 4)))
    _snoop_vpn_d_24_21_159 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_addr_q[24..21], ex3_ea_q[36..33])
    _snoop_vpn_d_24_21_160 = mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), an_ac_back_inv_addr_q[36..33], _snoop_vpn_d_24_21_159)
    snoop_vpn_d_24_21 <= mux(((_snoop_attr_d_20_17_139 & (mmucr1_q[1] == lit(0, width: 1))) & _snoop_vpn_d_24_21_158), an_ac_back_inv_addr_q[19..16], _snoop_vpn_d_24_21_160)
    _snoop_vpn_d_28_25_161 = ((_snoop_attr_d_20_17_139 & (mmucr1_q[1] == lit(0, width: 1))) & (_snoop_vpn_d_24_21_157 | (an_ac_back_inv_addr_q[15..12] == lit(7, width: 4))))
    _snoop_vpn_d_28_25_162 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_addr_q[28..25], ex3_ea_q[40..37])
    _snoop_vpn_d_28_25_163 = mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), lit(0, width: 4), _snoop_vpn_d_28_25_162)
    snoop_vpn_d_28_25 <= mux(((_snoop_attr_d_20_17_139 & (mmucr1_q[1] == lit(1, width: 1))) & _snoop_vpn_d_24_21_158), an_ac_back_inv_addr_q[19..16], mux(_snoop_vpn_d_28_25_161, an_ac_back_inv_addr_q[23..20], _snoop_vpn_d_28_25_163))
    _snoop_vpn_d_32_29_164 = ((_snoop_attr_d_20_17_139 & (mmucr1_q[1] == lit(1, width: 1))) & (_snoop_vpn_d_24_21_157 | (an_ac_back_inv_addr_q[15..12] == lit(7, width: 4))))
    _snoop_vpn_d_32_29_165 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_addr_q[32..29], ex3_ea_q[44..41])
    _snoop_vpn_d_32_29_166 = mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), lit(0, width: 4), _snoop_vpn_d_32_29_165)
    _snoop_vpn_d_32_29_167 = mux(((_snoop_attr_d_20_17_139 & (mmucr1_q[1] == lit(0, width: 1))) & _snoop_vpn_d_24_21_157), an_ac_back_inv_addr_q[27..24], _snoop_vpn_d_32_29_166)
    snoop_vpn_d_32_29 <= mux(_snoop_vpn_d_32_29_164, an_ac_back_inv_addr_q[23..20], _snoop_vpn_d_32_29_167)
    _snoop_vpn_d_34_33_168 = ((_snoop_attr_d_20_17_139 & (mmucr1_q[1] == lit(0, width: 1))) & (an_ac_back_inv_addr_q[15..12] == lit(10, width: 4)))
    _snoop_vpn_d_34_33_169 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_addr_q[34..33], ex3_ea_q[46..45])
    _snoop_vpn_d_34_33_170 = mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), lit(0, width: 2), _snoop_vpn_d_34_33_169)
    snoop_vpn_d_34_33 <= mux(((_snoop_attr_d_20_17_139 & (mmucr1_q[1] == lit(1, width: 1))) & _snoop_vpn_d_24_21_157), an_ac_back_inv_addr_q[25..24], mux(_snoop_vpn_d_34_33_168, an_ac_back_inv_addr_q[29..28], _snoop_vpn_d_34_33_170))
    _snoop_vpn_d_36_35_171 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_addr_q[36..35], ex3_ea_q[48..47])
    _snoop_vpn_d_36_35_172 = mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), lit(0, width: 2), _snoop_vpn_d_36_35_171)
    snoop_vpn_d_36_35 <= mux(((_snoop_attr_d_20_17_139 & (mmucr1_q[1] == lit(1, width: 1))) & _snoop_vpn_d_24_21_157), an_ac_back_inv_addr_q[27..26], _snoop_vpn_d_36_35_172)
    _snoop_vpn_d_38_37_173 = ((_snoop_attr_d_20_17_139 & (mmucr1_q[1] == lit(1, width: 1))) & (an_ac_back_inv_addr_q[15..12] == lit(10, width: 4)))
    _snoop_vpn_d_38_37_174 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_addr_q[38..37], ex3_ea_q[50..49])
    _snoop_vpn_d_38_37_175 = mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), lit(0, width: 2), _snoop_vpn_d_38_37_174)
    snoop_vpn_d_38_37 <= mux(_snoop_vpn_d_38_37_173, an_ac_back_inv_addr_q[29..28], _snoop_vpn_d_38_37_175)
    _snoop_vpn_d_51_39_176 = mux((inv_seq_tlbwe_inprogress_q_1_1 == lit(1, width: 1)), tlbwe_back_inv_addr_q[51..39], ex3_ea_q[63..51])
    snoop_vpn_d_51_39 <= mux((inv_seq_snoop_inprogress_q_1_1 == lit(1, width: 1)), lit(0, width: 13), _snoop_vpn_d_51_39_176)
    snoop_vpn_d <= cat(
      snoop_vpn_d_51_39, snoop_vpn_d_38_37, snoop_vpn_d_36_35, snoop_vpn_d_34_33, snoop_vpn_d_32_29,
      snoop_vpn_d_28_25, snoop_vpn_d_24_21, snoop_vpn_d_20_20, snoop_vpn_d_19_0
    )
    _snoop_vpn_clone_d_19_0_177 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_addr_q[19..0], ex3_ea_q[31..12])
    snoop_vpn_clone_d_19_0 <= mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), an_ac_back_inv_addr_q[31..12], _snoop_vpn_clone_d_19_0_177)
    _snoop_vpn_clone_d_20_20_178 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_addr_q[20], ex3_ea_q[32])
    snoop_vpn_clone_d_20_20 <= mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), an_ac_back_inv_addr_q[32], _snoop_vpn_clone_d_20_20_178)
    _snoop_vpn_clone_d_24_21_179 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_addr_q[24..21], ex3_ea_q[36..33])
    _snoop_vpn_clone_d_24_21_180 = mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), an_ac_back_inv_addr_q[36..33], _snoop_vpn_clone_d_24_21_179)
    snoop_vpn_clone_d_24_21 <= mux(((_snoop_attr_clone_d_11_8_148 & (mmucr1_q[1] == lit(0, width: 1))) & _snoop_vpn_d_24_21_158), an_ac_back_inv_addr_q[19..16], _snoop_vpn_clone_d_24_21_180)
    _snoop_vpn_clone_d_28_25_181 = ((_snoop_attr_clone_d_11_8_148 & (mmucr1_q[1] == lit(0, width: 1))) & (_snoop_vpn_d_24_21_157 | (an_ac_back_inv_addr_q[15..12] == lit(7, width: 4))))
    _snoop_vpn_clone_d_28_25_182 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_addr_q[28..25], ex3_ea_q[40..37])
    _snoop_vpn_clone_d_28_25_183 = mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), lit(0, width: 4), _snoop_vpn_clone_d_28_25_182)
    snoop_vpn_clone_d_28_25 <= mux(((_snoop_attr_clone_d_11_8_148 & (mmucr1_q[1] == lit(1, width: 1))) & _snoop_vpn_d_24_21_158), an_ac_back_inv_addr_q[19..16], mux(_snoop_vpn_clone_d_28_25_181, an_ac_back_inv_addr_q[23..20], _snoop_vpn_clone_d_28_25_183))
    _snoop_vpn_clone_d_32_29_184 = ((_snoop_attr_clone_d_11_8_148 & (mmucr1_q[1] == lit(1, width: 1))) & (_snoop_vpn_d_24_21_157 | (an_ac_back_inv_addr_q[15..12] == lit(7, width: 4))))
    _snoop_vpn_clone_d_32_29_185 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_addr_q[32..29], ex3_ea_q[44..41])
    _snoop_vpn_clone_d_32_29_186 = mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), lit(0, width: 4), _snoop_vpn_clone_d_32_29_185)
    _snoop_vpn_clone_d_32_29_187 = mux(((_snoop_attr_clone_d_11_8_148 & (mmucr1_q[1] == lit(0, width: 1))) & _snoop_vpn_d_24_21_157), an_ac_back_inv_addr_q[27..24], _snoop_vpn_clone_d_32_29_186)
    snoop_vpn_clone_d_32_29 <= mux(_snoop_vpn_clone_d_32_29_184, an_ac_back_inv_addr_q[23..20], _snoop_vpn_clone_d_32_29_187)
    _snoop_vpn_clone_d_34_33_188 = ((_snoop_attr_clone_d_11_8_148 & (mmucr1_q[1] == lit(0, width: 1))) & (an_ac_back_inv_addr_q[15..12] == lit(10, width: 4)))
    _snoop_vpn_clone_d_34_33_189 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_addr_q[34..33], ex3_ea_q[46..45])
    _snoop_vpn_clone_d_34_33_190 = mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), lit(0, width: 2), _snoop_vpn_clone_d_34_33_189)
    snoop_vpn_clone_d_34_33 <= mux(((_snoop_attr_clone_d_11_8_148 & (mmucr1_q[1] == lit(1, width: 1))) & _snoop_vpn_d_24_21_157), an_ac_back_inv_addr_q[25..24], mux(_snoop_vpn_clone_d_34_33_188, an_ac_back_inv_addr_q[29..28], _snoop_vpn_clone_d_34_33_190))
    _snoop_vpn_clone_d_36_35_191 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_addr_q[36..35], ex3_ea_q[48..47])
    _snoop_vpn_clone_d_36_35_192 = mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), lit(0, width: 2), _snoop_vpn_clone_d_36_35_191)
    snoop_vpn_clone_d_36_35 <= mux(((_snoop_attr_clone_d_11_8_148 & (mmucr1_q[1] == lit(1, width: 1))) & _snoop_vpn_d_24_21_157), an_ac_back_inv_addr_q[27..26], _snoop_vpn_clone_d_36_35_192)
    _snoop_vpn_clone_d_38_37_193 = ((_snoop_attr_clone_d_11_8_148 & (mmucr1_q[1] == lit(1, width: 1))) & (an_ac_back_inv_addr_q[15..12] == lit(10, width: 4)))
    _snoop_vpn_clone_d_38_37_194 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_addr_q[38..37], ex3_ea_q[50..49])
    _snoop_vpn_clone_d_38_37_195 = mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), lit(0, width: 2), _snoop_vpn_clone_d_38_37_194)
    snoop_vpn_clone_d_38_37 <= mux(_snoop_vpn_clone_d_38_37_193, an_ac_back_inv_addr_q[29..28], _snoop_vpn_clone_d_38_37_195)
    _snoop_vpn_clone_d_51_39_196 = mux((inv_seq_tlbwe_inprogress_q_0_0 == lit(1, width: 1)), tlbwe_back_inv_addr_q[51..39], ex3_ea_q[63..51])
    snoop_vpn_clone_d_51_39 <= mux((inv_seq_snoop_inprogress_q_0_0 == lit(1, width: 1)), lit(0, width: 13), _snoop_vpn_clone_d_51_39_196)
    snoop_vpn_clone_d <= cat(
      snoop_vpn_clone_d_51_39, snoop_vpn_clone_d_38_37, snoop_vpn_clone_d_36_35,
      snoop_vpn_clone_d_34_33, snoop_vpn_clone_d_32_29, snoop_vpn_clone_d_28_25,
      snoop_vpn_clone_d_24_21, snoop_vpn_clone_d_20_20, snoop_vpn_clone_d_19_0
    )
    _snoop_ack_d_0_0_197 = (((inv_seq_snoop_done == lit(1, width: 1)) | (inv_seq_local_done == lit(1, width: 1))) | (inv_seq_tlb0fi_done == lit(1, width: 1)))
    _snoop_ack_d_0_0_198 = mux((_snoop_ack_d_0_0_197 | (inv_seq_tlbwe_snoop_done == lit(1, width: 1))), lit(0, width: 1), snoop_ack_q[0])
    snoop_ack_d_0_0 <= mux((snoop_ack_q[0] == lit(0, width: 1)), tlb_snoop_ack, _snoop_ack_d_0_0_198)
    _snoop_ack_d_1_1_199 = mux((_snoop_ack_d_0_0_197 | (inv_seq_tlbwe_snoop_done == lit(1, width: 1))), lit(0, width: 1), snoop_ack_q[1])
    snoop_ack_d_1_1 <= mux((snoop_ack_q[1] == lit(0, width: 1)), xu_mm_derat_snoop_ack, _snoop_ack_d_1_1_199)
    _snoop_ack_d_2_2_200 = mux((_snoop_ack_d_0_0_197 | (inv_seq_tlbwe_snoop_done == lit(1, width: 1))), lit(0, width: 1), snoop_ack_q[2])
    snoop_ack_d_2_2 <= mux((snoop_ack_q[2] == lit(0, width: 1)), iu_mm_ierat_snoop_ack, _snoop_ack_d_2_2_200)
    snoop_ack_d <= cat(snoop_ack_d_2_2, snoop_ack_d_1_1, snoop_ack_d_0_0)
    tlb_snoop_attr_14_0 <= snoop_attr_q[14..0]
    tlb_snoop_attr_34_17 <= snoop_attr_q[34..17]
    tlb_snoop_attr <= cat(tlb_snoop_attr_34_17, snoop_attr_tlb_spec_q, tlb_snoop_attr_14_0)
    inval_dbg_ex6_thdid_0_0 <= ex6_valid_q[0]
    inval_dbg_ex6_thdid <= cat(lit(0, width: 1), inval_dbg_ex6_thdid_0_0)
    inval_dbg_ex6_ttype_0_0 <= ((ex6_ttype_q[4] | ex6_ttype_q[2]) | ex6_ttype_q[0])
    inval_dbg_ex6_ttype_1_1 <= (ex6_ttype_q[3] | ex6_ttype_q[2])
    inval_dbg_ex6_ttype_2_2 <= (ex6_ttype_q[1] | ex6_ttype_q[0])
    inval_dbg_ex6_ttype <= cat(inval_dbg_ex6_ttype_2_2, inval_dbg_ex6_ttype_1_1, inval_dbg_ex6_ttype_0_0)
    unused_dc_4_4 <= (ex5_rs_is_q[8] | bus_snoop_seq_idle)
    unused_dc_5_5 <= reduce_or(mmucr1_q[4..2])
    unused_dc_6_6 <= mmucr1_q[6]
    unused_dc_7_7 <= reduce_or(tlb_tag5_except)
    unused_dc_8_8 <= (mmucr0_0[14] | mmucr0_1[14])
    unused_dc_9_9 <= (mmucr0_0[15] | mmucr0_1[15])
    unused_dc_15_15 <= reduce_or(lcb_mpw1_dc_b[3..0])
    unused_dc_16_16 <= reduce_or(lcb_delay_lclkr_dc[3..0])
    unused_dc <= cat(
      unused_dc_16_16, unused_dc_15_15, pc_func_sl_force, pc_func_sl_thold_0_b, tc_scan_dis_dc_b,
      tc_scan_diag_dc, tc_lbist_en_dc, unused_dc_9_9, unused_dc_8_8, unused_dc_7_7, unused_dc_6_6,
      unused_dc_5_5, unused_dc_4_4, lit(0, width: 4)
    )
    sov <= cat(
      ex1_valid_latch_scout, ex1_ttype_latch_scout, ex1_state_latch_scout, ex1_t_latch_scout,
      ex2_valid_latch_scout, ex2_ttype_latch_scout, ex2_rs_is_latch_scout, ex2_state_latch_scout,
      ex2_t_latch_scout, ex3_valid_latch_scout, ex3_ttype_latch_scout, ex3_rs_is_latch_scout,
      ex3_state_latch_scout, ex3_t_latch_scout, ex3_flush_req_latch_scout, ex3_ea_latch_scout,
      ex4_valid_latch_scout, ex4_ttype_latch_scout, ex4_rs_is_latch_scout, ex4_state_latch_scout,
      ex4_t_latch_scout, ex5_valid_latch_scout, ex5_ttype_latch_scout, ex5_rs_is_latch_scout,
      ex5_state_latch_scout, ex5_t_latch_scout, ex6_valid_latch_scout, ex6_ttype_latch_scout,
      ex6_isel_latch_scout, ex6_size_latch_scout, ex6_gs_latch_scout, ex6_ts_latch_scout,
      ex6_ind_latch_scout, ex6_pid_latch_scout, ex6_lpid_latch_scout, ex1_itag_latch_scout,
      ex2_itag_latch_scout, ex3_itag_latch_scout, ex4_itag_latch_scout, ex5_itag_latch_scout,
      ex6_itag_latch_scout, mm_xu_itag_latch_scout, ord_read_done_latch_scout,
      ord_write_done_latch_scout, ord_np1_flush_latch_scout, inv_seq_latch_scout,
      hold_req_latch_scout, hold_ack_latch_scout, hold_done_latch_scout, local_barrier_latch_scout,
      global_barrier_latch_scout, ex3_illeg_instr_latch_scout, ex4_illeg_instr_latch_scout,
      ex5_illeg_instr_latch_scout, ex6_illeg_instr_latch_scout, ex7_illeg_instr_latch_scout,
      ex3_ivax_lpid_reject_latch_scout, ex4_ivax_lpid_reject_latch_scout, bus_snoop_seq_latch_scout,
      bus_snoop_hold_req_latch_scout, bus_snoop_hold_ack_latch_scout, bus_snoop_hold_done_latch_scout,
      tlbi_complete_latch_scout, iu_flush_req_latch_scout, local_snoop_reject_latch_scout,
      snoop_valid_latch_scout, snoop_attr_latch_scout, snoop_vpn_latch_scout,
      snoop_attr_clone_latch_scout, snoop_attr_tlb_spec_latch_scout, snoop_vpn_clone_latch_scout,
      snoop_ack_latch_scout, snoop_coming_latch_scout, mm_xu_quiesce_latch_scout,
      mm_pc_quiesce_latch_scout, inv_seq_inprogress_latch_scout, xu_mm_ccr2_notlb_latch_scout,
      spare_latch_scout, an_ac_back_inv_latch_scout, an_ac_back_inv_addr_latch_scout,
      an_ac_back_inv_lpar_id_latch_scout, lsu_tokens_latch_scout, lsu_req_latch_scout,
      lsu_ttype_latch_scout, lsu_ubits_latch_scout, lsu_wimge_latch_scout, lsu_addr_latch_scout,
      lsu_lpid_latch_scout, lsu_ind_latch_scout, lsu_gs_latch_scout, lsu_lbit_latch_scout,
      power_managed_latch_scout, cswitch_latch_scout, tlbwe_back_inv_latch_scout,
      tlbwe_back_inv_addr_latch_scout, tlbwe_back_inv_attr_latch_scout
    )
  end
end
