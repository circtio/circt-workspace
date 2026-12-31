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
#
# //********************************************************************
# //* TITLE: Instruction Effective to Real Address Translation
# //* NAME: iuq_ic_ierat.v
# //*********************************************************************

# dev/verilog/work/iuq_ic_ierat.v:38 (fixed configuration)
class IuqIcIerat < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_ic_ierat"
  end

  input :gnd
  input :vdd
  input :vcs
  input :clk
  input :rst
  input :pc_iu_init_reset
  input :tc_ccflush_dc
  input :tc_scan_dis_dc_b
  input :tc_scan_diag_dc
  input :tc_lbist_en_dc
  input :an_ac_atpg_en_dc
  input :an_ac_grffence_en_dc
  input :lcb_d_mode_dc
  input :lcb_clkoff_dc_b
  input :lcb_act_dis_dc
  input :lcb_mpw1_dc_b, width: 2
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc, width: 2
  input :pc_iu_func_sl_thold_2
  input :pc_iu_func_slp_sl_thold_2
  input :pc_iu_func_slp_nsl_thold_2
  input :pc_iu_cfg_slp_sl_thold_2
  input :pc_iu_regf_slp_sl_thold_2
  input :pc_iu_time_sl_thold_2
  input :pc_iu_sg_2
  input :pc_iu_fce_2
  input :cam_clkoff_b
  input :cam_act_dis
  input :cam_d_mode
  input :cam_delay_lclkr, width: 5
  input :cam_mpw1_b, width: 5
  input :cam_mpw2_b
  input :ac_func_scan_in, width: 2
  output :ac_func_scan_out, width: 2
  input :ac_ccfg_scan_in
  output :ac_ccfg_scan_out
  input :func_scan_in_cam
  output :func_scan_out_cam
  input :time_scan_in
  output :time_scan_out
  input :regf_scan_in, width: 5
  output :regf_scan_out, width: 5
  input :spr_ic_clockgate_dis
  input :iu_ierat_iu0_val
  input :iu_ierat_iu0_thdid
  input :iu_ierat_iu0_ifar, width: 52
  input :iu_ierat_iu0_nonspec
  input :iu_ierat_iu0_prefetch
  input :iu_ierat_iu0_flush
  input :iu_ierat_iu1_flush
  input :xu_iu_val
  input :xu_iu_is_eratre
  input :xu_iu_is_eratwe
  input :xu_iu_is_eratsx
  input :xu_iu_is_eratilx
  input :xu_iu_ws, width: 2
  input :xu_iu_ra_entry, width: 4
  input :xu_iu_rs_data, width: 64
  input :xu_iu_rb, width: 52
  output :iu_xu_ex4_data, width: 64
  output :iu_xu_ord_read_done
  output :iu_xu_ord_write_done
  output :iu_xu_ord_par_err
  input :cp_ic_is_isync
  input :cp_ic_is_csync
  input :mm_iu_ierat_rel_val, width: 5
  input :mm_iu_ierat_rel_data, width: 132
  output :ierat_iu_hold_req
  input :iu_ierat_iu1_back_inv
  input :iu_ierat_ium1_back_inv
  input :mm_iu_ierat_snoop_coming
  input :mm_iu_ierat_snoop_val
  input :mm_iu_ierat_snoop_attr, width: 26
  input :mm_iu_ierat_snoop_vpn, width: 52
  output :iu_mm_ierat_snoop_ack
  input :xu_iu_flush
  input :br_iu_flush
  input :xu_rf1_flush
  input :xu_ex1_flush
  input :xu_ex2_flush
  input :xu_ex3_flush
  input :xu_ex4_flush
  input :xu_ex5_flush
  output :ierat_iu_iu2_rpn, width: 30
  output :ierat_iu_iu2_wimge, width: 5
  output :ierat_iu_iu2_u, width: 4
  output :ierat_iu_iu2_miss
  output :ierat_iu_iu2_isi
  output :ierat_iu_iu2_error, width: 3
  output :ierat_iu_iu2_multihit
  output :ierat_iu_cam_change
  output :iu_pc_err_ierat_multihit
  output :iu_pc_err_ierat_parity
  output :iu_mm_ierat_req
  output :iu_mm_ierat_req_nonspec
  output :iu_mm_ierat_thdid
  output :iu_mm_ierat_state, width: 4
  output :iu_mm_ierat_tid, width: 14
  output :iu_mm_ierat_flush
  output :iu_mm_ierat_mmucr0, width: 18
  output :iu_mm_ierat_mmucr0_we
  output :iu_mm_ierat_mmucr1, width: 4
  output :iu_mm_ierat_mmucr1_we
  output :iu_mm_perf_itlb
  input :xu_iu_msr_hv
  input :xu_iu_msr_pr
  input :xu_iu_msr_is
  input :xu_iu_msr_cm
  input :xu_iu_hid_mmu_mode
  input :xu_iu_spr_ccr2_ifrat
  input :xu_iu_spr_ccr2_ifratsc, width: 9
  input :xu_iu_xucr4_mmu_mchk
  output :ierat_iu_iu2_flush_req
  output :iu_xu_ord_n_flush_req
  input :mm_iu_t0_ierat_pid, width: 14
  input :mm_iu_t0_ierat_mmucr0, width: 20
  input :mm_iu_ierat_mmucr1, width: 9
  input :pc_iu_trace_bus_enable
  output :ierat_iu_debug_group0, width: 88
  output :ierat_iu_debug_group1, width: 88
  output :ierat_iu_debug_group2, width: 88
  output :ierat_iu_debug_group3, width: 88

  wire :cam_mask_bits_pt, width: 19
  wire :iu1_first_hit_entry_pt, width: 15
  wire :iu1_multihit_b_pt, width: 16
  wire :lru_rmt_vec_pt, width: 17
  wire :lru_set_reset_vec_pt, width: 80
  wire :lru_watermark_mask_pt, width: 15
  wire :lru_way_encode_pt, width: 15
  wire :ex1_valid_d
  wire :ex1_valid_q
  wire :ex1_ttype_d, width: 3
  wire :ex1_ttype_q, width: 3
  wire :ex1_ws_d, width: 2
  wire :ex1_ws_q, width: 2
  wire :ex1_ra_entry_d, width: 4
  wire :ex1_ra_entry_q, width: 4
  wire :ex1_state_d, width: 4
  wire :ex1_state_q, width: 4
  wire :ex1_pid_d, width: 14
  wire :ex1_pid_q, width: 14
  wire :ex1_extclass_d, width: 2
  wire :ex1_extclass_q, width: 2
  wire :ex1_tlbsel_d, width: 2
  wire :ex1_tlbsel_q, width: 2
  wire :ex2_valid_d
  wire :ex2_valid_q
  wire :ex2_ttype_d, width: 3
  wire :ex2_ttype_q, width: 3
  wire :ex2_ws_d, width: 2
  wire :ex2_ws_q, width: 2
  wire :ex2_ra_entry_d, width: 4
  wire :ex2_ra_entry_q, width: 4
  wire :ex2_state_d, width: 4
  wire :ex2_state_q, width: 4
  wire :ex2_pid_d, width: 14
  wire :ex2_pid_q, width: 14
  wire :ex2_extclass_d, width: 2
  wire :ex2_extclass_q, width: 2
  wire :ex2_tlbsel_d, width: 2
  wire :ex2_tlbsel_q, width: 2
  wire :ex3_valid_d
  wire :ex3_valid_q
  wire :ex3_ttype_d, width: 3
  wire :ex3_ttype_q, width: 3
  wire :ex3_ws_d, width: 2
  wire :ex3_ws_q, width: 2
  wire :ex3_ra_entry_d, width: 4
  wire :ex3_ra_entry_q, width: 4
  wire :ex3_state_d, width: 4
  wire :ex3_state_q, width: 4
  wire :ex3_pid_d, width: 14
  wire :ex3_pid_q, width: 14
  wire :ex3_extclass_d, width: 2
  wire :ex3_extclass_q, width: 2
  wire :ex3_tlbsel_d, width: 2
  wire :ex3_tlbsel_q, width: 2
  wire :ex3_eratsx_data_d, width: 6
  wire :ex3_eratsx_data_q, width: 6
  wire :ex4_valid_d
  wire :ex4_valid_q
  wire :ex4_ttype_d, width: 3
  wire :ex4_ttype_q, width: 3
  wire :ex4_ws_d, width: 2
  wire :ex4_ws_q, width: 2
  wire :ex4_ra_entry_d, width: 4
  wire :ex4_ra_entry_q, width: 4
  wire :ex4_state_d, width: 4
  wire :ex4_state_q, width: 4
  wire :ex4_pid_d, width: 14
  wire :ex4_pid_q, width: 14
  wire :ex4_extclass_d, width: 2
  wire :ex4_extclass_q, width: 2
  wire :ex4_tlbsel_d, width: 2
  wire :ex4_tlbsel_q, width: 2
  wire :ex4_data_out_d, width: 64
  wire :ex4_data_out_q, width: 64
  wire :ex5_valid_d
  wire :ex5_valid_q
  wire :ex5_ttype_d, width: 3
  wire :ex5_ttype_q, width: 3
  wire :ex5_ws_d, width: 2
  wire :ex5_ws_q, width: 2
  wire :ex5_ra_entry_d, width: 4
  wire :ex5_ra_entry_q, width: 4
  wire :ex5_state_d, width: 4
  wire :ex5_state_q, width: 4
  wire :ex5_pid_d, width: 14
  wire :ex5_pid_q, width: 14
  wire :ex5_extclass_d, width: 2
  wire :ex5_extclass_q, width: 2
  wire :ex5_tlbsel_d, width: 2
  wire :ex5_tlbsel_q, width: 2
  wire :ex5_data_in_d, width: 64
  wire :ex5_data_in_q, width: 64
  wire :ex6_valid_d
  wire :ex6_valid_q
  wire :ex6_ttype_d, width: 3
  wire :ex6_ttype_q, width: 3
  wire :ex6_ws_d, width: 2
  wire :ex6_ws_q, width: 2
  wire :ex6_ra_entry_d, width: 4
  wire :ex6_ra_entry_q, width: 4
  wire :ex6_state_d, width: 4
  wire :ex6_state_q, width: 4
  wire :ex6_pid_d, width: 14
  wire :ex6_pid_q, width: 14
  wire :ex6_extclass_d, width: 2
  wire :ex6_extclass_q, width: 2
  wire :ex6_tlbsel_d, width: 2
  wire :ex6_tlbsel_q, width: 2
  wire :ex6_data_in_d, width: 64
  wire :ex6_data_in_q, width: 64
  wire :ex7_valid_d
  wire :ex7_valid_q
  wire :ex7_ttype_d, width: 3
  wire :ex7_ttype_q, width: 3
  wire :ex7_tlbsel_d, width: 2
  wire :ex7_tlbsel_q, width: 2
  wire :iu1_valid_d
  wire :iu1_valid_q
  wire :iu1_state_d, width: 4
  wire :iu1_state_q, width: 4
  wire :iu1_pid_d, width: 14
  wire :iu1_pid_q, width: 14
  wire :iu2_valid_d
  wire :iu2_valid_q
  wire :iu2_perf_itlb_d
  wire :iu2_perf_itlb_q
  wire :iu2_state_d, width: 4
  wire :iu2_state_q, width: 4
  wire :iu2_pid_d, width: 14
  wire :iu2_pid_q, width: 14
  wire :iu1_prefetch_d
  wire :iu1_prefetch_q
  wire :iu2_prefetch_d
  wire :iu2_prefetch_q
  wire :iu1_nonspec_d
  wire :iu1_nonspec_q
  wire :iu2_nonspec_d
  wire :iu2_nonspec_q
  wire :iu1_flush_enab_d
  wire :iu1_flush_enab_q
  wire :iu2_n_flush_req_d
  wire :iu2_n_flush_req_q
  wire :hold_req_d
  wire :hold_req_q
  wire :tlb_miss_d
  wire :tlb_miss_q
  wire :tlb_flushed_d
  wire :tlb_flushed_q
  wire :tlb_req_inprogress_d
  wire :tlb_req_inprogress_q
  wire :iu2_tlbreq_d
  wire :iu2_tlbreq_q
  wire :iu2_miss_d, width: 2
  wire :iu2_miss_q, width: 2
  wire :iu2_multihit_d, width: 2
  wire :iu2_multihit_q, width: 2
  wire :iu2_parerr_d, width: 2
  wire :iu2_parerr_q, width: 2
  wire :iu2_isi_d, width: 6
  wire :iu2_isi_q, width: 6
  wire :iu1_debug_d, width: 11
  wire :iu1_debug_q, width: 11
  wire :iu2_debug_d, width: 17
  wire :iu2_debug_q, width: 17
  wire :iu2_multihit_b_pt_d, width: 16
  wire :iu2_multihit_b_pt_q, width: 16
  wire :iu2_first_hit_entry_pt_d, width: 15
  wire :iu2_first_hit_entry_pt_q, width: 15
  wire :iu2_cam_cmp_data_d, width: 84
  wire :iu2_cam_cmp_data_q, width: 84
  wire :iu2_array_cmp_data_d, width: 68
  wire :iu2_array_cmp_data_q, width: 68
  wire :ex4_rd_cam_data_d, width: 84
  wire :ex4_rd_cam_data_q, width: 84
  wire :ex4_rd_array_data_d, width: 68
  wire :ex4_rd_array_data_q, width: 68
  wire :por_seq_d, width: 3
  wire :por_seq_q, width: 3
  wire :ex3_parerr_d, width: 2
  wire :ex3_parerr_q, width: 2
  wire :ex4_parerr_d, width: 4
  wire :ex4_parerr_q, width: 4
  wire :ex4_ieen_d, width: 5
  wire :ex4_ieen_q, width: 5
  wire :ex5_ieen_d, width: 5
  wire :ex5_ieen_q, width: 5
  wire :ex6_ieen_d, width: 5
  wire :ex6_ieen_q, width: 5
  wire :mmucr1_d, width: 9
  wire :mmucr1_q, width: 9
  wire :rpn_holdreg_d, width: 64
  wire :rpn_holdreg_q, width: 64
  wire :ex6_rpn_holdreg, width: 64
  wire :watermark_d, width: 4
  wire :watermark_q, width: 4
  wire :eptr_d, width: 4
  wire :eptr_q, width: 4
  wire :lru_d, width: 15
  wire :lru_q, width: 15
  wire :lru_update_event_d, width: 10
  wire :lru_update_event_q, width: 10
  wire :lru_debug_d, width: 24
  wire :lru_debug_q, width: 24
  wire :snoop_val_d, width: 3
  wire :snoop_val_q, width: 3
  wire :snoop_attr_d, width: 26
  wire :snoop_attr_q, width: 26
  wire :snoop_addr_d, width: 52
  wire :snoop_addr_q, width: 52
  wire :tlb_rel_val_d, width: 5
  wire :tlb_rel_val_q, width: 5
  wire :tlb_rel_data_d, width: 132
  wire :tlb_rel_data_q, width: 132
  wire :iu_mm_ierat_flush_d
  wire :iu_mm_ierat_flush_q
  wire :iu_xu_ierat_ex2_flush_d
  wire :iu_xu_ierat_ex2_flush_q
  wire :ccr2_frat_paranoia_d, width: 10
  wire :ccr2_frat_paranoia_q, width: 10
  wire :ccr2_notlb_q
  wire :xucr4_mmu_mchk_q
  wire :mchk_flash_inv_d, width: 4
  wire :mchk_flash_inv_q, width: 4
  wire :mchk_flash_inv_enab
  wire :spare_q, width: 32
  wire :bcfg_q, width: 123
  wire :bcfg_q_b, width: 123
  wire :iu2_isi_sig
  wire :iu2_miss_sig
  wire :iu2_parerr_sig
  wire :iu2_multihit_sig
  wire :iu1_multihit
  wire :iu1_multihit_b
  wire :iu1_first_hit_entry, width: 4
  wire :iu2_first_hit_entry, width: 4
  wire :iu2_multihit_enab
  wire :por_wr_cam_val, width: 2
  wire :por_wr_array_val, width: 2
  wire :por_wr_cam_data, width: 84
  wire :por_wr_array_data, width: 68
  wire :por_wr_entry, width: 4
  wire :por_hold_req
  wire :lru_way_encode, width: 4
  wire :lru_rmt_vec, width: 16
  wire :lru_reset_vec, width: 15
  wire :lru_set_vec, width: 15
  wire :lru_op_vec, width: 15
  wire :lru_vp_vec, width: 15
  wire :lru_eff, width: 15
  wire :lru_watermark_mask, width: 16
  wire :entry_valid_watermarked, width: 16
  wire :eptr_p1, width: 4
  wire :ex1_ieratre
  wire :ex1_ieratwe
  wire :ex1_ieratsx
  wire :ex3_parerr_enab
  wire :ex4_parerr_enab
  wire :ex3_ieratwe
  wire :ex4_ieratwe
  wire :ex5_ieratwe
  wire :ex6_ieratwe
  wire :ex7_ieratwe
  wire :ex5_ieratwe_ws0
  wire :ex6_ieratwe_ws3
  wire :iu2_cmp_data_calc_par, width: 18
  wire :iu2_cmp_data_parerr_epn
  wire :iu2_cmp_data_parerr_rpn
  wire :ex4_rd_data_calc_par, width: 18
  wire :ex4_rd_data_parerr_epn
  wire :ex4_rd_data_parerr_rpn
  wire :unused_dc, width: 30
  wire :ierat_mmucr0, width: 20
  wire :mmucr0_gs_vec
  wire :mmucr0_ts_vec
  wire :ierat_pid, width: 14
  wire :tlb_rel_cmpmask, width: 4
  wire :tlb_rel_xbitmask, width: 4
  wire :tlb_rel_maskpar
  wire :ex6_data_cmpmask, width: 4
  wire :ex6_data_xbitmask, width: 4
  wire :ex6_data_maskpar
  wire :comp_addr_mux1, width: 52
  wire :comp_addr_mux1_sel
  wire :lru_way_is_written
  wire :lru_way_is_hit_entry
  wire :ex1_pid_0, width: 14
  wire :ex1_pid_1, width: 14
  wire :rd_val
  wire :rw_entry, width: 4
  wire :wr_array_par, width: 17
  wire :wr_array_data_nopar, width: 51
  wire :wr_array_data, width: 68
  wire :wr_cam_data, width: 84
  wire :wr_array_val, width: 2
  wire :wr_cam_val, width: 2
  wire :wr_val_early
  wire :comp_request
  wire :comp_addr, width: 52
  wire :addr_enable, width: 2
  wire :comp_pgsize, width: 3
  wire :pgsize_enable
  wire :comp_class, width: 2
  wire :class_enable, width: 3
  wire :comp_extclass, width: 2
  wire :extclass_enable, width: 2
  wire :comp_state, width: 2
  wire :state_enable, width: 2
  wire :comp_thdid, width: 4
  wire :thdid_enable, width: 2
  wire :comp_pid, width: 8
  wire :pid_enable
  wire :comp_invalidate
  wire :flash_invalidate
  wire :array_cmp_data, width: 68
  wire :rd_array_data, width: 68
  wire :cam_cmp_data, width: 84
  wire :cam_hit
  wire :cam_hit_entry, width: 4
  wire :entry_match, width: 16
  wire :entry_match_q, width: 16
  wire :entry_valid, width: 16
  wire :entry_valid_q, width: 16
  wire :rd_cam_data, width: 84
  wire :cam_pgsize, width: 3
  wire :ws0_pgsize, width: 4
  wire :bypass_mux_enab_np1
  wire :bypass_attr_np1, width: 21
  wire :attr_np2, width: 21
  wire :rpn_np2, width: 30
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
  wire :pc_cfg_slp_sl_thold_1
  wire :pc_cfg_slp_sl_thold_0
  wire :pc_cfg_slp_sl_thold_0_b
  wire :pc_cfg_slp_sl_force
  wire :lcb_dclk
  wire :lcb_lclk
  wire :init_alias
  wire :iu1_stg_act_d
  wire :iu1_stg_act_q
  wire :iu2_stg_act_d
  wire :iu2_stg_act_q
  wire :iu3_stg_act_d
  wire :iu3_stg_act_q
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
  wire :ex7_stg_act_d
  wire :ex7_stg_act_q
  wire :iu1_cmp_data_act
  wire :iu1_grffence_act
  wire :iu1_or_iu2_grffence_act
  wire :iu2_or_iu3_grffence_act
  wire :ex3_rd_data_act
  wire :ex3_data_out_act
  wire :ex2_grffence_act
  wire :ex3_grffence_act
  wire :an_ac_grffence_en_dc_q
  wire :trace_bus_enable_q
  wire :entry_valid_act
  wire :entry_match_act
  wire :not_grffence_act
  wire :notlb_grffence_act
  wire :tlb_rel_act_d
  wire :tlb_rel_act_q
  wire :tlb_rel_act
  wire :snoop_act_q
  wire :iu_pc_err_ierat_multihit_d
  wire :iu_pc_err_ierat_multihit_q
  wire :iu_pc_err_ierat_parity_d
  wire :iu_pc_err_ierat_parity_q
  wire :lru_update_act
  wire :debug_grffence_act
  wire :eratsx_data_act
  wire :iu_xu_ord_write_done_d
  wire :iu_xu_ord_write_done_q
  wire :iu_xu_ord_read_done_d
  wire :iu_xu_ord_read_done_q
  wire :iu_xu_ord_par_err_d
  wire :iu_xu_ord_par_err_q
  wire :cp_ic_csinv_comp_d, width: 4
  wire :cp_ic_csinv_comp_q, width: 4
  wire :csinv_complete
  wire :siv_0, width: 977
  wire :sov_0, width: 977
  wire :siv_1, width: 321
  wire :sov_1, width: 321
  wire :bsiv, width: 123
  wire :bsov, width: 123
  wire :tiup
  wire :ierat_cam_lcb_mpw1_dc_b, width: 4
  wire :ierat_cam_lcb_delay_lclkr_dc, width: 4
  wire :ex1_valid_latch_delay_lclkr
  wire :ex1_valid_latch_mpw1_b
  wire :ex1_valid_latch_scin
  wire :ex1_valid_latch_scout
  wire :ex1_valid_latch_dout
  wire :ex1_ttype_latch_delay_lclkr
  wire :ex1_ttype_latch_mpw1_b
  wire :ex1_ttype_latch_scin, width: 3
  wire :ex1_ttype_latch_scout, width: 3
  wire :ex1_ws_latch_delay_lclkr
  wire :ex1_ws_latch_mpw1_b
  wire :ex1_ws_latch_scin, width: 2
  wire :ex1_ws_latch_scout, width: 2
  wire :ex1_ws_latch_dout, width: 2
  wire :ex1_ra_entry_latch_delay_lclkr
  wire :ex1_ra_entry_latch_mpw1_b
  wire :ex1_ra_entry_latch_scin, width: 4
  wire :ex1_ra_entry_latch_scout, width: 4
  wire :ex1_ra_entry_latch_dout, width: 4
  wire :ex1_state_latch_delay_lclkr
  wire :ex1_state_latch_mpw1_b
  wire :ex1_state_latch_scin, width: 4
  wire :ex1_state_latch_scout, width: 4
  wire :ex1_state_latch_dout, width: 4
  wire :ex1_pid_latch_delay_lclkr
  wire :ex1_pid_latch_mpw1_b
  wire :ex1_pid_latch_scin, width: 14
  wire :ex1_pid_latch_scout, width: 14
  wire :ex1_extclass_latch_delay_lclkr
  wire :ex1_extclass_latch_mpw1_b
  wire :ex1_extclass_latch_scin, width: 2
  wire :ex1_extclass_latch_scout, width: 2
  wire :ex1_extclass_latch_dout, width: 2
  wire :ex1_tlbsel_latch_delay_lclkr
  wire :ex1_tlbsel_latch_mpw1_b
  wire :ex1_tlbsel_latch_scin, width: 2
  wire :ex1_tlbsel_latch_scout, width: 2
  wire :ex1_tlbsel_latch_dout, width: 2
  wire :ex2_valid_latch_delay_lclkr
  wire :ex2_valid_latch_mpw1_b
  wire :ex2_valid_latch_scin
  wire :ex2_valid_latch_scout
  wire :ex2_valid_latch_dout
  wire :ex2_ttype_latch_delay_lclkr
  wire :ex2_ttype_latch_mpw1_b
  wire :ex2_ttype_latch_scin, width: 3
  wire :ex2_ttype_latch_scout, width: 3
  wire :ex2_ttype_latch_dout, width: 3
  wire :ex2_ws_latch_delay_lclkr
  wire :ex2_ws_latch_mpw1_b
  wire :ex2_ws_latch_scin, width: 2
  wire :ex2_ws_latch_scout, width: 2
  wire :ex2_ws_latch_dout, width: 2
  wire :ex2_ra_entry_latch_delay_lclkr
  wire :ex2_ra_entry_latch_mpw1_b
  wire :ex2_ra_entry_latch_scin, width: 4
  wire :ex2_ra_entry_latch_scout, width: 4
  wire :ex2_ra_entry_latch_dout, width: 4
  wire :ex2_state_latch_delay_lclkr
  wire :ex2_state_latch_mpw1_b
  wire :ex2_state_latch_scin, width: 4
  wire :ex2_state_latch_scout, width: 4
  wire :ex2_state_latch_dout, width: 4
  wire :ex2_pid_latch_delay_lclkr
  wire :ex2_pid_latch_mpw1_b
  wire :ex2_pid_latch_scin, width: 14
  wire :ex2_pid_latch_scout, width: 14
  wire :ex2_extclass_latch_delay_lclkr
  wire :ex2_extclass_latch_mpw1_b
  wire :ex2_extclass_latch_scin, width: 2
  wire :ex2_extclass_latch_scout, width: 2
  wire :ex2_extclass_latch_dout, width: 2
  wire :ex2_tlbsel_latch_delay_lclkr
  wire :ex2_tlbsel_latch_mpw1_b
  wire :ex2_tlbsel_latch_scin, width: 2
  wire :ex2_tlbsel_latch_scout, width: 2
  wire :ex2_tlbsel_latch_dout, width: 2
  wire :ex3_valid_latch_delay_lclkr
  wire :ex3_valid_latch_mpw1_b
  wire :ex3_valid_latch_scin
  wire :ex3_valid_latch_scout
  wire :ex3_valid_latch_dout
  wire :ex3_ttype_latch_delay_lclkr
  wire :ex3_ttype_latch_mpw1_b
  wire :ex3_ttype_latch_scin, width: 3
  wire :ex3_ttype_latch_scout, width: 3
  wire :ex3_ttype_latch_dout, width: 3
  wire :ex3_ws_latch_delay_lclkr
  wire :ex3_ws_latch_mpw1_b
  wire :ex3_ws_latch_scin, width: 2
  wire :ex3_ws_latch_scout, width: 2
  wire :ex3_ws_latch_dout, width: 2
  wire :ex3_ra_entry_latch_delay_lclkr
  wire :ex3_ra_entry_latch_mpw1_b
  wire :ex3_ra_entry_latch_scin, width: 4
  wire :ex3_ra_entry_latch_scout, width: 4
  wire :ex3_ra_entry_latch_dout, width: 4
  wire :ex3_state_latch_delay_lclkr
  wire :ex3_state_latch_mpw1_b
  wire :ex3_state_latch_scin, width: 4
  wire :ex3_state_latch_scout, width: 4
  wire :ex3_state_latch_dout, width: 4
  wire :ex3_pid_latch_delay_lclkr
  wire :ex3_pid_latch_mpw1_b
  wire :ex3_pid_latch_scin, width: 14
  wire :ex3_pid_latch_scout, width: 14
  wire :ex3_extclass_latch_delay_lclkr
  wire :ex3_extclass_latch_mpw1_b
  wire :ex3_extclass_latch_scin, width: 2
  wire :ex3_extclass_latch_scout, width: 2
  wire :ex3_extclass_latch_dout, width: 2
  wire :ex3_tlbsel_latch_delay_lclkr
  wire :ex3_tlbsel_latch_mpw1_b
  wire :ex3_tlbsel_latch_scin, width: 2
  wire :ex3_tlbsel_latch_scout, width: 2
  wire :ex3_tlbsel_latch_dout, width: 2
  wire :ex3_eratsx_data_latch_delay_lclkr
  wire :ex3_eratsx_data_latch_mpw1_b
  wire :ex3_eratsx_data_latch_scin, width: 6
  wire :ex3_eratsx_data_latch_scout, width: 6
  wire :ex3_eratsx_data_latch_dout, width: 6
  wire :ex4_valid_latch_delay_lclkr
  wire :ex4_valid_latch_mpw1_b
  wire :ex4_valid_latch_scin
  wire :ex4_valid_latch_scout
  wire :ex4_valid_latch_dout
  wire :ex4_ttype_latch_delay_lclkr
  wire :ex4_ttype_latch_mpw1_b
  wire :ex4_ttype_latch_scin, width: 3
  wire :ex4_ttype_latch_scout, width: 3
  wire :ex4_ttype_latch_dout, width: 3
  wire :ex4_ws_latch_delay_lclkr
  wire :ex4_ws_latch_mpw1_b
  wire :ex4_ws_latch_scin, width: 2
  wire :ex4_ws_latch_scout, width: 2
  wire :ex4_ws_latch_dout, width: 2
  wire :ex4_ra_entry_latch_delay_lclkr
  wire :ex4_ra_entry_latch_mpw1_b
  wire :ex4_ra_entry_latch_scin, width: 4
  wire :ex4_ra_entry_latch_scout, width: 4
  wire :ex4_ra_entry_latch_dout, width: 4
  wire :ex4_state_latch_delay_lclkr
  wire :ex4_state_latch_mpw1_b
  wire :ex4_state_latch_scin, width: 4
  wire :ex4_state_latch_scout, width: 4
  wire :ex4_state_latch_dout, width: 4
  wire :ex4_pid_latch_delay_lclkr
  wire :ex4_pid_latch_mpw1_b
  wire :ex4_pid_latch_scin, width: 14
  wire :ex4_pid_latch_scout, width: 14
  wire :ex4_extclass_latch_delay_lclkr
  wire :ex4_extclass_latch_mpw1_b
  wire :ex4_extclass_latch_scin, width: 2
  wire :ex4_extclass_latch_scout, width: 2
  wire :ex4_extclass_latch_dout, width: 2
  wire :ex4_tlbsel_latch_delay_lclkr
  wire :ex4_tlbsel_latch_mpw1_b
  wire :ex4_tlbsel_latch_scin, width: 2
  wire :ex4_tlbsel_latch_scout, width: 2
  wire :ex4_tlbsel_latch_dout, width: 2
  wire :ex4_data_out_latch_delay_lclkr
  wire :ex4_data_out_latch_mpw1_b
  wire :ex4_data_out_latch_scin, width: 64
  wire :ex4_data_out_latch_scout, width: 64
  wire :ex4_data_out_latch_dout, width: 64
  wire :ex5_valid_latch_delay_lclkr
  wire :ex5_valid_latch_mpw1_b
  wire :ex5_valid_latch_scin
  wire :ex5_valid_latch_scout
  wire :ex5_valid_latch_dout
  wire :ex5_ttype_latch_delay_lclkr
  wire :ex5_ttype_latch_mpw1_b
  wire :ex5_ttype_latch_scin, width: 3
  wire :ex5_ttype_latch_scout, width: 3
  wire :ex5_ttype_latch_dout, width: 3
  wire :ex5_ws_latch_delay_lclkr
  wire :ex5_ws_latch_mpw1_b
  wire :ex5_ws_latch_scin, width: 2
  wire :ex5_ws_latch_scout, width: 2
  wire :ex5_ws_latch_dout, width: 2
  wire :ex5_ra_entry_latch_delay_lclkr
  wire :ex5_ra_entry_latch_mpw1_b
  wire :ex5_ra_entry_latch_scin, width: 4
  wire :ex5_ra_entry_latch_scout, width: 4
  wire :ex5_ra_entry_latch_dout, width: 4
  wire :ex5_state_latch_delay_lclkr
  wire :ex5_state_latch_mpw1_b
  wire :ex5_state_latch_scin, width: 4
  wire :ex5_state_latch_scout, width: 4
  wire :ex5_state_latch_dout, width: 4
  wire :ex5_pid_latch_delay_lclkr
  wire :ex5_pid_latch_mpw1_b
  wire :ex5_pid_latch_scin, width: 14
  wire :ex5_pid_latch_scout, width: 14
  wire :ex5_extclass_latch_delay_lclkr
  wire :ex5_extclass_latch_mpw1_b
  wire :ex5_extclass_latch_scin, width: 2
  wire :ex5_extclass_latch_scout, width: 2
  wire :ex5_extclass_latch_dout, width: 2
  wire :ex5_tlbsel_latch_delay_lclkr
  wire :ex5_tlbsel_latch_mpw1_b
  wire :ex5_tlbsel_latch_scin, width: 2
  wire :ex5_tlbsel_latch_scout, width: 2
  wire :ex5_tlbsel_latch_dout, width: 2
  wire :ex5_data_in_latch_delay_lclkr
  wire :ex5_data_in_latch_mpw1_b
  wire :ex5_data_in_latch_scin, width: 64
  wire :ex5_data_in_latch_scout, width: 64
  wire :ex5_data_in_latch_dout, width: 64
  wire :ex6_valid_latch_delay_lclkr
  wire :ex6_valid_latch_mpw1_b
  wire :ex6_valid_latch_scin
  wire :ex6_valid_latch_scout
  wire :ex6_valid_latch_dout
  wire :ex6_ttype_latch_delay_lclkr
  wire :ex6_ttype_latch_mpw1_b
  wire :ex6_ttype_latch_scin, width: 3
  wire :ex6_ttype_latch_scout, width: 3
  wire :ex6_ttype_latch_dout, width: 3
  wire :ex6_ws_latch_delay_lclkr
  wire :ex6_ws_latch_mpw1_b
  wire :ex6_ws_latch_scin, width: 2
  wire :ex6_ws_latch_scout, width: 2
  wire :ex6_ws_latch_dout, width: 2
  wire :ex6_ra_entry_latch_delay_lclkr
  wire :ex6_ra_entry_latch_mpw1_b
  wire :ex6_ra_entry_latch_scin, width: 4
  wire :ex6_ra_entry_latch_scout, width: 4
  wire :ex6_ra_entry_latch_dout, width: 4
  wire :ex6_state_latch_delay_lclkr
  wire :ex6_state_latch_mpw1_b
  wire :ex6_state_latch_scin, width: 4
  wire :ex6_state_latch_scout, width: 4
  wire :ex6_state_latch_dout, width: 4
  wire :ex6_pid_latch_delay_lclkr
  wire :ex6_pid_latch_mpw1_b
  wire :ex6_pid_latch_scin, width: 14
  wire :ex6_pid_latch_scout, width: 14
  wire :ex6_extclass_latch_delay_lclkr
  wire :ex6_extclass_latch_mpw1_b
  wire :ex6_extclass_latch_scin, width: 2
  wire :ex6_extclass_latch_scout, width: 2
  wire :ex6_extclass_latch_dout, width: 2
  wire :ex6_tlbsel_latch_delay_lclkr
  wire :ex6_tlbsel_latch_mpw1_b
  wire :ex6_tlbsel_latch_scin, width: 2
  wire :ex6_tlbsel_latch_scout, width: 2
  wire :ex6_tlbsel_latch_dout, width: 2
  wire :ex6_data_in_latch_delay_lclkr
  wire :ex6_data_in_latch_mpw1_b
  wire :ex6_data_in_latch_scin, width: 64
  wire :ex6_data_in_latch_scout, width: 64
  wire :ex6_data_in_latch_dout, width: 64
  wire :ex7_valid_latch_delay_lclkr
  wire :ex7_valid_latch_mpw1_b
  wire :ex7_valid_latch_scin
  wire :ex7_valid_latch_scout
  wire :ex7_valid_latch_dout
  wire :ex7_ttype_latch_delay_lclkr
  wire :ex7_ttype_latch_mpw1_b
  wire :ex7_ttype_latch_scin, width: 3
  wire :ex7_ttype_latch_scout, width: 3
  wire :ex7_ttype_latch_dout, width: 3
  wire :ex7_tlbsel_latch_delay_lclkr
  wire :ex7_tlbsel_latch_mpw1_b
  wire :ex7_tlbsel_latch_scin, width: 2
  wire :ex7_tlbsel_latch_scout, width: 2
  wire :ex7_tlbsel_latch_dout, width: 2
  wire :iu1_flush_enab_latch_delay_lclkr
  wire :iu1_flush_enab_latch_mpw1_b
  wire :iu1_flush_enab_latch_scin
  wire :iu1_flush_enab_latch_scout
  wire :iu2_n_flush_req_latch_delay_lclkr
  wire :iu2_n_flush_req_latch_mpw1_b
  wire :iu2_n_flush_req_latch_scin
  wire :iu2_n_flush_req_latch_scout
  wire :iu2_n_flush_req_latch_dout
  wire :hold_req_latch_delay_lclkr
  wire :hold_req_latch_mpw1_b
  wire :hold_req_latch_scin
  wire :hold_req_latch_scout
  wire :hold_req_latch_dout
  wire :tlb_miss_latch_delay_lclkr
  wire :tlb_miss_latch_mpw1_b
  wire :tlb_miss_latch_scin
  wire :tlb_miss_latch_scout
  wire :tlb_miss_latch_dout
  wire :tlb_flushed_latch_delay_lclkr
  wire :tlb_flushed_latch_mpw1_b
  wire :tlb_flushed_latch_scin
  wire :tlb_flushed_latch_scout
  wire :tlb_flushed_latch_dout
  wire :tlb_req_inprogress_latch_delay_lclkr
  wire :tlb_req_inprogress_latch_mpw1_b
  wire :tlb_req_inprogress_latch_scin
  wire :tlb_req_inprogress_latch_scout
  wire :tlb_req_inprogress_latch_dout
  wire :iu1_valid_latch_delay_lclkr
  wire :iu1_valid_latch_mpw1_b
  wire :iu1_valid_latch_scin
  wire :iu1_valid_latch_scout
  wire :iu1_valid_latch_dout
  wire :iu1_state_latch_delay_lclkr
  wire :iu1_state_latch_mpw1_b
  wire :iu1_state_latch_scin, width: 4
  wire :iu1_state_latch_scout, width: 4
  wire :iu1_state_latch_dout, width: 4
  wire :iu1_pid_latch_delay_lclkr
  wire :iu1_pid_latch_mpw1_b
  wire :iu1_pid_latch_scin, width: 14
  wire :iu1_pid_latch_scout, width: 14
  wire :iu1_nonspec_latch_delay_lclkr
  wire :iu1_nonspec_latch_mpw1_b
  wire :iu1_nonspec_latch_scin
  wire :iu1_nonspec_latch_scout
  wire :iu1_prefetch_latch_delay_lclkr
  wire :iu1_prefetch_latch_mpw1_b
  wire :iu1_prefetch_latch_scin
  wire :iu1_prefetch_latch_scout
  wire :iu2_valid_latch_delay_lclkr
  wire :iu2_valid_latch_mpw1_b
  wire :iu2_valid_latch_scin
  wire :iu2_valid_latch_scout
  wire :iu2_valid_latch_dout
  wire :iu2_perf_itlb_latch_delay_lclkr
  wire :iu2_perf_itlb_latch_mpw1_b
  wire :iu2_perf_itlb_latch_scin
  wire :iu2_perf_itlb_latch_scout
  wire :iu2_perf_itlb_latch_dout
  wire :iu2_state_latch_delay_lclkr
  wire :iu2_state_latch_mpw1_b
  wire :iu2_state_latch_scin, width: 4
  wire :iu2_state_latch_scout, width: 4
  wire :iu2_state_latch_dout, width: 4
  wire :iu2_pid_latch_delay_lclkr
  wire :iu2_pid_latch_mpw1_b
  wire :iu2_pid_latch_scin, width: 14
  wire :iu2_pid_latch_scout, width: 14
  wire :iu2_nonspec_latch_delay_lclkr
  wire :iu2_nonspec_latch_mpw1_b
  wire :iu2_nonspec_latch_scin
  wire :iu2_nonspec_latch_scout
  wire :iu2_prefetch_latch_delay_lclkr
  wire :iu2_prefetch_latch_mpw1_b
  wire :iu2_prefetch_latch_scin
  wire :iu2_prefetch_latch_scout
  wire :iu2_miss_latch_delay_lclkr
  wire :iu2_miss_latch_mpw1_b
  wire :iu2_miss_latch_scin, width: 2
  wire :iu2_miss_latch_scout, width: 2
  wire :iu2_multihit_latch_delay_lclkr
  wire :iu2_multihit_latch_mpw1_b
  wire :iu2_multihit_latch_scin, width: 2
  wire :iu2_multihit_latch_scout, width: 2
  wire :iu2_parerr_latch_delay_lclkr
  wire :iu2_parerr_latch_mpw1_b
  wire :iu2_parerr_latch_scin, width: 2
  wire :iu2_parerr_latch_scout, width: 2
  wire :iu2_isi_latch_delay_lclkr
  wire :iu2_isi_latch_mpw1_b
  wire :iu2_isi_latch_scin, width: 6
  wire :iu2_isi_latch_scout, width: 6
  wire :iu2_tlbreq_latch_delay_lclkr
  wire :iu2_tlbreq_latch_mpw1_b
  wire :iu2_tlbreq_latch_scin
  wire :iu2_tlbreq_latch_scout
  wire :iu2_multihit_b_pt_latch_delay_lclkr
  wire :iu2_multihit_b_pt_latch_mpw1_b
  wire :iu2_multihit_b_pt_latch_scin, width: 16
  wire :iu2_multihit_b_pt_latch_scout, width: 16
  wire :iu2_first_hit_entry_pt_latch_delay_lclkr
  wire :iu2_first_hit_entry_pt_latch_mpw1_b
  wire :iu2_first_hit_entry_pt_latch_scin, width: 15
  wire :iu2_first_hit_entry_pt_latch_scout, width: 15
  wire :iu2_cam_cmp_data_latch_delay_lclkr
  wire :iu2_cam_cmp_data_latch_mpw1_b
  wire :iu2_cam_cmp_data_latch_scin, width: 84
  wire :iu2_cam_cmp_data_latch_scout, width: 84
  wire :iu2_cam_cmp_data_latch_dout, width: 84
  wire :iu2_array_cmp_data_latch_delay_lclkr
  wire :iu2_array_cmp_data_latch_mpw1_b
  wire :iu2_array_cmp_data_latch_scin, width: 68
  wire :iu2_array_cmp_data_latch_scout, width: 68
  wire :iu2_array_cmp_data_latch_dout, width: 68
  wire :ex4_rd_cam_data_latch_delay_lclkr
  wire :ex4_rd_cam_data_latch_mpw1_b
  wire :ex4_rd_cam_data_latch_scin, width: 84
  wire :ex4_rd_cam_data_latch_scout, width: 84
  wire :ex4_rd_cam_data_latch_dout, width: 84
  wire :ex4_rd_array_data_latch_delay_lclkr
  wire :ex4_rd_array_data_latch_mpw1_b
  wire :ex4_rd_array_data_latch_scin, width: 68
  wire :ex4_rd_array_data_latch_scout, width: 68
  wire :ex4_rd_array_data_latch_dout, width: 68
  wire :ex3_parerr_latch_delay_lclkr
  wire :ex3_parerr_latch_mpw1_b
  wire :ex3_parerr_latch_scin, width: 2
  wire :ex3_parerr_latch_scout, width: 2
  wire :ex4_parerr_latch_delay_lclkr
  wire :ex4_parerr_latch_mpw1_b
  wire :ex4_parerr_latch_scin, width: 4
  wire :ex4_parerr_latch_scout, width: 4
  wire :ex4_ieen_latch_delay_lclkr
  wire :ex4_ieen_latch_mpw1_b
  wire :ex4_ieen_latch_scin, width: 5
  wire :ex4_ieen_latch_scout, width: 5
  wire :ex4_ieen_latch_dout, width: 5
  wire :ex5_ieen_latch_delay_lclkr
  wire :ex5_ieen_latch_mpw1_b
  wire :ex5_ieen_latch_scin, width: 5
  wire :ex5_ieen_latch_scout, width: 5
  wire :ex5_ieen_latch_dout, width: 5
  wire :ex6_ieen_latch_delay_lclkr
  wire :ex6_ieen_latch_mpw1_b
  wire :ex6_ieen_latch_scin, width: 5
  wire :ex6_ieen_latch_scout, width: 5
  wire :ex6_ieen_latch_dout, width: 5
  wire :mmucr1_latch_delay_lclkr
  wire :mmucr1_latch_mpw1_b
  wire :mmucr1_latch_scin, width: 9
  wire :mmucr1_latch_scout, width: 9
  wire :xhdl4_rpn_holdreg_0_rpn_holdreg_latch_delay_lclkr
  wire :xhdl4_rpn_holdreg_0_rpn_holdreg_latch_mpw1_b
  wire :xhdl4_rpn_holdreg_0_rpn_holdreg_latch_scin, width: 64
  wire :xhdl4_rpn_holdreg_0_rpn_holdreg_latch_scout, width: 64
  wire :xhdl4_rpn_holdreg_0_rpn_holdreg_latch_dout, width: 64
  wire :entry_valid_latch_delay_lclkr
  wire :entry_valid_latch_mpw1_b
  wire :entry_valid_latch_scin, width: 16
  wire :entry_valid_latch_scout, width: 16
  wire :entry_match_latch_delay_lclkr
  wire :entry_match_latch_mpw1_b
  wire :entry_match_latch_scin, width: 16
  wire :entry_match_latch_scout, width: 16
  wire :watermark_latch_delay_lclkr
  wire :watermark_latch_mpw1_b
  wire :watermark_latch_scin, width: 4
  wire :watermark_latch_scout, width: 4
  wire :watermark_latch_dout, width: 4
  wire :eptr_latch_act
  wire :eptr_latch_delay_lclkr
  wire :eptr_latch_mpw1_b
  wire :eptr_latch_scin, width: 4
  wire :eptr_latch_scout, width: 4
  wire :eptr_latch_dout, width: 4
  wire :lru_latch_delay_lclkr
  wire :lru_latch_mpw1_b
  wire :lru_latch_scin, width: 15
  wire :lru_latch_scout, width: 15
  wire :lru_latch_dout, width: 15
  wire :lru_update_event_latch_delay_lclkr
  wire :lru_update_event_latch_mpw1_b
  wire :lru_update_event_latch_scin, width: 10
  wire :lru_update_event_latch_scout, width: 10
  wire :lru_debug_latch_delay_lclkr
  wire :lru_debug_latch_mpw1_b
  wire :lru_debug_latch_scin, width: 24
  wire :lru_debug_latch_scout, width: 24
  wire :iu_xu_ord_write_done_latch_delay_lclkr
  wire :iu_xu_ord_write_done_latch_mpw1_b
  wire :iu_xu_ord_write_done_latch_scin
  wire :iu_xu_ord_write_done_latch_scout
  wire :iu_xu_ord_read_done_latch_delay_lclkr
  wire :iu_xu_ord_read_done_latch_mpw1_b
  wire :iu_xu_ord_read_done_latch_scin
  wire :iu_xu_ord_read_done_latch_scout
  wire :iu_xu_ord_par_err_latch_delay_lclkr
  wire :iu_xu_ord_par_err_latch_mpw1_b
  wire :iu_xu_ord_par_err_latch_scin
  wire :iu_xu_ord_par_err_latch_scout
  wire :cp_ic_csinv_comp_latch_delay_lclkr
  wire :cp_ic_csinv_comp_latch_mpw1_b
  wire :cp_ic_csinv_comp_latch_scin, width: 4
  wire :cp_ic_csinv_comp_latch_scout, width: 4
  wire :snoop_val_latch_delay_lclkr
  wire :snoop_val_latch_mpw1_b
  wire :snoop_val_latch_scin, width: 3
  wire :snoop_val_latch_scout, width: 3
  wire :snoop_attr_latch_delay_lclkr
  wire :snoop_attr_latch_mpw1_b
  wire :snoop_attr_latch_scin, width: 26
  wire :snoop_attr_latch_scout, width: 26
  wire :snoop_addr_latch_delay_lclkr
  wire :snoop_addr_latch_mpw1_b
  wire :snoop_addr_latch_scin, width: 52
  wire :snoop_addr_latch_scout, width: 52
  wire :snoop_addr_latch_dout, width: 52
  wire :por_seq_latch_delay_lclkr
  wire :por_seq_latch_mpw1_b
  wire :por_seq_latch_scin, width: 3
  wire :por_seq_latch_scout, width: 3
  wire :por_seq_latch_dout, width: 3
  wire :tlb_rel_val_latch_delay_lclkr
  wire :tlb_rel_val_latch_mpw1_b
  wire :tlb_rel_val_latch_scin, width: 5
  wire :tlb_rel_val_latch_scout, width: 5
  wire :tlb_rel_data_latch_delay_lclkr
  wire :tlb_rel_data_latch_mpw1_b
  wire :tlb_rel_data_latch_scin, width: 132
  wire :tlb_rel_data_latch_scout, width: 132
  wire :iu_mm_ierat_flush_latch_delay_lclkr
  wire :iu_mm_ierat_flush_latch_mpw1_b
  wire :iu_mm_ierat_flush_latch_scin
  wire :iu_mm_ierat_flush_latch_scout
  wire :iu_mm_ierat_flush_latch_dout
  wire :iu_xu_ierat_ex2_flush_latch_delay_lclkr
  wire :iu_xu_ierat_ex2_flush_latch_mpw1_b
  wire :iu_xu_ierat_ex2_flush_latch_scin
  wire :iu_xu_ierat_ex2_flush_latch_scout
  wire :iu_xu_ierat_ex2_flush_latch_dout
  wire :ccr2_frat_paranoia_latch_delay_lclkr
  wire :ccr2_frat_paranoia_latch_mpw1_b
  wire :ccr2_frat_paranoia_latch_scin, width: 10
  wire :ccr2_frat_paranoia_latch_scout, width: 10
  wire :ccr2_notlb_latch_delay_lclkr
  wire :ccr2_notlb_latch_mpw1_b
  wire :ccr2_notlb_latch_scin
  wire :ccr2_notlb_latch_scout
  wire :mchk_flash_inv_latch_delay_lclkr
  wire :mchk_flash_inv_latch_mpw1_b
  wire :mchk_flash_inv_latch_scin, width: 4
  wire :mchk_flash_inv_latch_scout, width: 4
  wire :xucr4_mmu_mchk_latch_delay_lclkr
  wire :xucr4_mmu_mchk_latch_mpw1_b
  wire :xucr4_mmu_mchk_latch_scin
  wire :xucr4_mmu_mchk_latch_scout
  wire :iu1_debug_latch_delay_lclkr
  wire :iu1_debug_latch_mpw1_b
  wire :iu1_debug_latch_scin, width: 11
  wire :iu1_debug_latch_scout, width: 11
  wire :iu2_debug_latch_delay_lclkr
  wire :iu2_debug_latch_mpw1_b
  wire :iu2_debug_latch_scin, width: 17
  wire :iu2_debug_latch_scout, width: 17
  wire :iu1_stg_act_latch_delay_lclkr
  wire :iu1_stg_act_latch_mpw1_b
  wire :iu1_stg_act_latch_scin
  wire :iu1_stg_act_latch_scout
  wire :iu2_stg_act_latch_delay_lclkr
  wire :iu2_stg_act_latch_mpw1_b
  wire :iu2_stg_act_latch_scin
  wire :iu2_stg_act_latch_scout
  wire :iu3_stg_act_latch_delay_lclkr
  wire :iu3_stg_act_latch_mpw1_b
  wire :iu3_stg_act_latch_scin
  wire :iu3_stg_act_latch_scout
  wire :ex1_stg_act_latch_delay_lclkr
  wire :ex1_stg_act_latch_mpw1_b
  wire :ex1_stg_act_latch_scin
  wire :ex1_stg_act_latch_scout
  wire :ex2_stg_act_latch_delay_lclkr
  wire :ex2_stg_act_latch_mpw1_b
  wire :ex2_stg_act_latch_scin
  wire :ex2_stg_act_latch_scout
  wire :ex3_stg_act_latch_delay_lclkr
  wire :ex3_stg_act_latch_mpw1_b
  wire :ex3_stg_act_latch_scin
  wire :ex3_stg_act_latch_scout
  wire :ex4_stg_act_latch_delay_lclkr
  wire :ex4_stg_act_latch_mpw1_b
  wire :ex4_stg_act_latch_scin
  wire :ex4_stg_act_latch_scout
  wire :ex5_stg_act_latch_delay_lclkr
  wire :ex5_stg_act_latch_mpw1_b
  wire :ex5_stg_act_latch_scin
  wire :ex5_stg_act_latch_scout
  wire :ex6_stg_act_latch_delay_lclkr
  wire :ex6_stg_act_latch_mpw1_b
  wire :ex6_stg_act_latch_scin
  wire :ex6_stg_act_latch_scout
  wire :ex7_stg_act_latch_delay_lclkr
  wire :ex7_stg_act_latch_mpw1_b
  wire :ex7_stg_act_latch_scin
  wire :ex7_stg_act_latch_scout
  wire :tlb_rel_act_latch_delay_lclkr
  wire :tlb_rel_act_latch_mpw1_b
  wire :tlb_rel_act_latch_scin
  wire :tlb_rel_act_latch_scout
  wire :snoop_act_latch_delay_lclkr
  wire :snoop_act_latch_mpw1_b
  wire :snoop_act_latch_scin
  wire :snoop_act_latch_scout
  wire :iu_pc_err_ierat_multihit_latch_delay_lclkr
  wire :iu_pc_err_ierat_multihit_latch_mpw1_b
  wire :iu_pc_err_ierat_multihit_latch_scin
  wire :iu_pc_err_ierat_multihit_latch_scout
  wire :iu_pc_err_ierat_parity_latch_delay_lclkr
  wire :iu_pc_err_ierat_parity_latch_mpw1_b
  wire :iu_pc_err_ierat_parity_latch_scin
  wire :iu_pc_err_ierat_parity_latch_scout
  wire :trace_bus_enable_latch_delay_lclkr
  wire :trace_bus_enable_latch_mpw1_b
  wire :trace_bus_enable_latch_scin
  wire :trace_bus_enable_latch_scout
  wire :an_ac_grffence_en_dc_latch_delay_lclkr
  wire :an_ac_grffence_en_dc_latch_mpw1_b
  wire :an_ac_grffence_en_dc_latch_scin
  wire :an_ac_grffence_en_dc_latch_scout
  wire :spare_a_latch_delay_lclkr
  wire :spare_a_latch_mpw1_b
  wire :spare_a_latch_scin, width: 16
  wire :spare_a_latch_din, width: 16
  wire :spare_a_latch_scout, width: 16
  wire :spare_a_latch_dout, width: 16
  wire :spare_b_latch_delay_lclkr
  wire :spare_b_latch_mpw1_b
  wire :spare_b_latch_scin, width: 16
  wire :spare_b_latch_din, width: 16
  wire :spare_b_latch_scout, width: 16
  wire :spare_b_latch_dout, width: 16
  wire :bcfg_epn_0to15_latch_scan_in, width: 16
  wire :bcfg_epn_0to15_latch_scan_out, width: 16
  wire :bcfg_epn_0to15_latch_q, width: 16
  wire :bcfg_epn_0to15_latch_q_b, width: 16
  wire :bcfg_epn_16to31_latch_scan_in, width: 16
  wire :bcfg_epn_16to31_latch_scan_out, width: 16
  wire :bcfg_epn_16to31_latch_q, width: 16
  wire :bcfg_epn_16to31_latch_q_b, width: 16
  wire :bcfg_epn_32to47_latch_scan_in, width: 16
  wire :bcfg_epn_32to47_latch_scan_out, width: 16
  wire :bcfg_epn_32to47_latch_q, width: 16
  wire :bcfg_epn_32to47_latch_q_b, width: 16
  wire :bcfg_epn_48to51_latch_scan_in, width: 4
  wire :bcfg_epn_48to51_latch_scan_out, width: 4
  wire :bcfg_epn_48to51_latch_q, width: 4
  wire :bcfg_epn_48to51_latch_q_b, width: 4
  wire :bcfg_rpn_22to31_latch_scan_in, width: 10
  wire :bcfg_rpn_22to31_latch_scan_out, width: 10
  wire :bcfg_rpn_22to31_latch_q, width: 10
  wire :bcfg_rpn_22to31_latch_q_b, width: 10
  wire :bcfg_rpn_32to47_latch_scan_in, width: 16
  wire :bcfg_rpn_32to47_latch_scan_out, width: 16
  wire :bcfg_rpn_32to47_latch_q, width: 16
  wire :bcfg_rpn_32to47_latch_q_b, width: 16
  wire :bcfg_rpn_48to51_latch_scan_in, width: 4
  wire :bcfg_rpn_48to51_latch_scan_out, width: 4
  wire :bcfg_rpn_48to51_latch_q, width: 4
  wire :bcfg_rpn_48to51_latch_q_b, width: 4
  wire :bcfg_attr_latch_scan_in, width: 5
  wire :bcfg_attr_latch_scan_out, width: 5
  wire :bcfg_attr_latch_q, width: 5
  wire :bcfg_attr_latch_q_b, width: 5
  wire :bcfg_rpn2_32to47_latch_scan_in, width: 16
  wire :bcfg_rpn2_32to47_latch_scan_out, width: 16
  wire :bcfg_rpn2_32to47_latch_q, width: 16
  wire :bcfg_rpn2_32to47_latch_q_b, width: 16
  wire :bcfg_rpn2_48to51_latch_scan_in, width: 4
  wire :bcfg_rpn2_48to51_latch_scan_out, width: 4
  wire :bcfg_rpn2_48to51_latch_q, width: 4
  wire :bcfg_rpn2_48to51_latch_q_b, width: 4
  wire :bcfg_spare_latch_scan_in, width: 16
  wire :bcfg_spare_latch_scan_out, width: 16
  wire :bcfg_spare_latch_q, width: 16
  wire :bcfg_spare_latch_q_b, width: 16
  wire :perv_2to1_reg_din, width: 4
  wire :perv_2to1_reg_q, width: 4
  wire :perv_1to0_reg_din, width: 4
  wire :perv_1to0_reg_q, width: 4
  wire :cp_ic_csinv_comp_d_0_0
  wire :cp_ic_csinv_comp_d_1_1
  wire :ex1_state_d_0_0
  wire :ex1_state_d_1_1
  wire :ex1_state_d_2_2
  wire :ex1_state_d_3_3
  wire :iu1_state_d_0_0
  wire :iu1_state_d_1_1
  wire :iu1_state_d_2_2
  wire :iu1_state_d_3_3
  wire :iu2_first_hit_entry_0_0
  wire :iu2_first_hit_entry_1_1
  wire :iu2_first_hit_entry_2_2
  wire :iu2_first_hit_entry_3_3
  wire :iu2_miss_d_0_0
  wire :iu2_miss_d_1_1
  wire :iu2_multihit_d_1_1
  wire :iu2_parerr_d_0_0
  wire :iu2_parerr_d_1_1
  wire :iu2_isi_d_0_0
  wire :iu2_isi_d_1_1
  wire :iu2_isi_d_2_2
  wire :iu2_isi_d_3_3
  wire :iu2_isi_d_4_4
  wire :iu2_isi_d_5_5
  wire :ex3_parerr_d_0_0
  wire :ex3_parerr_d_1_1
  wire :ex4_parerr_d_0_0
  wire :ex4_parerr_d_1_1
  wire :ex4_parerr_d_2_2
  wire :ex4_parerr_d_3_3
  wire :ex4_ieen_d_3_0, width: 4
  wire :ex4_ieen_d_4_4
  wire :ex5_ieen_d_3_0, width: 4
  wire :ex5_ieen_d_4_4
  wire :mchk_flash_inv_d_3_3
  wire :snoop_val_d_0_0
  wire :snoop_val_d_1_1
  wire :snoop_val_d_2_2
  wire :rpn_holdreg_d_11_0, width: 12
  wire :rpn_holdreg_d_31_12, width: 20
  wire :rpn_holdreg_d_43_32, width: 12
  wire :rpn_holdreg_d_63_44, width: 20
  wire :lru_update_event_d_0_0
  wire :lru_update_event_d_1_1
  wire :lru_update_event_d_2_2
  wire :lru_update_event_d_3_3
  wire :lru_update_event_d_4_4
  wire :lru_update_event_d_5_5
  wire :lru_update_event_d_6_6
  wire :lru_update_event_d_8_8
  wire :lru_update_event_d_9_9
  wire :lru_d_0_0
  wire :lru_d_1_1
  wire :lru_d_2_2
  wire :lru_d_3_3
  wire :lru_d_4_4
  wire :lru_d_5_5
  wire :lru_d_6_6
  wire :lru_d_7_7
  wire :lru_d_8_8
  wire :lru_d_9_9
  wire :lru_d_10_10
  wire :lru_d_11_11
  wire :lru_d_12_12
  wire :lru_d_13_13
  wire :lru_d_14_14
  wire :lru_eff_0_0
  wire :lru_eff_1_1
  wire :lru_eff_2_2
  wire :lru_eff_3_3
  wire :lru_eff_4_4
  wire :lru_eff_5_5
  wire :lru_eff_6_6
  wire :lru_eff_7_7
  wire :lru_eff_8_8
  wire :lru_eff_9_9
  wire :lru_eff_10_10
  wire :lru_eff_11_11
  wire :lru_eff_12_12
  wire :lru_eff_13_13
  wire :lru_eff_14_14
  wire :lru_op_vec_0_0
  wire :lru_op_vec_1_1
  wire :lru_op_vec_2_2
  wire :lru_op_vec_3_3
  wire :lru_op_vec_4_4
  wire :lru_op_vec_5_5
  wire :lru_op_vec_6_6
  wire :lru_op_vec_7_7
  wire :lru_op_vec_8_8
  wire :lru_op_vec_9_9
  wire :lru_op_vec_10_10
  wire :lru_op_vec_11_11
  wire :lru_op_vec_12_12
  wire :lru_op_vec_13_13
  wire :lru_op_vec_14_14
  wire :lru_vp_vec_0_0
  wire :lru_vp_vec_1_1
  wire :lru_vp_vec_2_2
  wire :lru_vp_vec_3_3
  wire :lru_vp_vec_4_4
  wire :lru_vp_vec_5_5
  wire :lru_vp_vec_6_6
  wire :lru_vp_vec_7_7
  wire :lru_vp_vec_8_8
  wire :lru_vp_vec_9_9
  wire :lru_vp_vec_10_10
  wire :lru_vp_vec_11_11
  wire :lru_vp_vec_12_12
  wire :lru_vp_vec_13_13
  wire :lru_vp_vec_14_14
  wire :iu1_multihit_b_pt_0_0
  wire :iu1_multihit_b_pt_1_1
  wire :iu1_multihit_b_pt_2_2
  wire :iu1_multihit_b_pt_3_3
  wire :iu1_multihit_b_pt_4_4
  wire :iu1_multihit_b_pt_5_5
  wire :iu1_multihit_b_pt_6_6
  wire :iu1_multihit_b_pt_7_7
  wire :iu1_multihit_b_pt_8_8
  wire :iu1_multihit_b_pt_9_9
  wire :iu1_multihit_b_pt_10_10
  wire :iu1_multihit_b_pt_11_11
  wire :iu1_multihit_b_pt_12_12
  wire :iu1_multihit_b_pt_13_13
  wire :iu1_multihit_b_pt_14_14
  wire :iu1_multihit_b_pt_15_15
  wire :iu1_first_hit_entry_pt_0_0
  wire :iu1_first_hit_entry_pt_1_1
  wire :iu1_first_hit_entry_pt_2_2
  wire :iu1_first_hit_entry_pt_3_3
  wire :iu1_first_hit_entry_pt_4_4
  wire :iu1_first_hit_entry_pt_5_5
  wire :iu1_first_hit_entry_pt_6_6
  wire :iu1_first_hit_entry_pt_7_7
  wire :iu1_first_hit_entry_pt_8_8
  wire :iu1_first_hit_entry_pt_9_9
  wire :iu1_first_hit_entry_pt_10_10
  wire :iu1_first_hit_entry_pt_11_11
  wire :iu1_first_hit_entry_pt_12_12
  wire :iu1_first_hit_entry_pt_13_13
  wire :iu1_first_hit_entry_pt_14_14
  wire :iu1_first_hit_entry_0_0
  wire :iu1_first_hit_entry_1_1
  wire :iu1_first_hit_entry_2_2
  wire :iu1_first_hit_entry_3_3
  wire :lru_rmt_vec_pt_1_1
  wire :lru_rmt_vec_pt_2_2
  wire :lru_rmt_vec_pt_3_3
  wire :lru_rmt_vec_pt_4_4
  wire :lru_rmt_vec_pt_5_5
  wire :lru_rmt_vec_pt_6_6
  wire :lru_rmt_vec_pt_7_7
  wire :lru_rmt_vec_pt_8_8
  wire :lru_rmt_vec_pt_9_9
  wire :lru_rmt_vec_pt_10_10
  wire :lru_rmt_vec_pt_11_11
  wire :lru_rmt_vec_pt_12_12
  wire :lru_rmt_vec_pt_13_13
  wire :lru_rmt_vec_pt_14_14
  wire :lru_rmt_vec_pt_15_15
  wire :lru_rmt_vec_pt_16_16
  wire :lru_rmt_vec_0_0
  wire :lru_rmt_vec_1_1
  wire :lru_rmt_vec_2_2
  wire :lru_rmt_vec_3_3
  wire :lru_rmt_vec_4_4
  wire :lru_rmt_vec_5_5
  wire :lru_rmt_vec_6_6
  wire :lru_rmt_vec_7_7
  wire :lru_rmt_vec_8_8
  wire :lru_rmt_vec_9_9
  wire :lru_rmt_vec_10_10
  wire :lru_rmt_vec_11_11
  wire :lru_rmt_vec_12_12
  wire :lru_rmt_vec_13_13
  wire :lru_rmt_vec_14_14
  wire :lru_rmt_vec_15_15
  wire :lru_watermark_mask_pt_0_0
  wire :lru_watermark_mask_pt_1_1
  wire :lru_watermark_mask_pt_2_2
  wire :lru_watermark_mask_pt_3_3
  wire :lru_watermark_mask_pt_4_4
  wire :lru_watermark_mask_pt_5_5
  wire :lru_watermark_mask_pt_6_6
  wire :lru_watermark_mask_pt_7_7
  wire :lru_watermark_mask_pt_8_8
  wire :lru_watermark_mask_pt_9_9
  wire :lru_watermark_mask_pt_10_10
  wire :lru_watermark_mask_pt_11_11
  wire :lru_watermark_mask_pt_12_12
  wire :lru_watermark_mask_pt_13_13
  wire :lru_watermark_mask_pt_14_14
  wire :lru_watermark_mask_0_0
  wire :lru_watermark_mask_1_1
  wire :lru_watermark_mask_2_2
  wire :lru_watermark_mask_3_3
  wire :lru_watermark_mask_4_4
  wire :lru_watermark_mask_5_5
  wire :lru_watermark_mask_6_6
  wire :lru_watermark_mask_7_7
  wire :lru_watermark_mask_8_8
  wire :lru_watermark_mask_9_9
  wire :lru_watermark_mask_10_10
  wire :lru_watermark_mask_11_11
  wire :lru_watermark_mask_12_12
  wire :lru_watermark_mask_13_13
  wire :lru_watermark_mask_14_14
  wire :lru_set_reset_vec_pt_0_0
  wire :lru_set_reset_vec_pt_1_1
  wire :lru_set_reset_vec_pt_2_2
  wire :lru_set_reset_vec_pt_3_3
  wire :lru_set_reset_vec_pt_4_4
  wire :lru_set_reset_vec_pt_5_5
  wire :lru_set_reset_vec_pt_6_6
  wire :lru_set_reset_vec_pt_7_7
  wire :lru_set_reset_vec_pt_8_8
  wire :lru_set_reset_vec_pt_9_9
  wire :lru_set_reset_vec_pt_10_10
  wire :lru_set_reset_vec_pt_11_11
  wire :lru_set_reset_vec_pt_12_12
  wire :lru_set_reset_vec_pt_13_13
  wire :lru_set_reset_vec_pt_14_14
  wire :lru_set_reset_vec_pt_15_15
  wire :lru_set_reset_vec_pt_16_16
  wire :lru_set_reset_vec_pt_17_17
  wire :lru_set_reset_vec_pt_18_18
  wire :lru_set_reset_vec_pt_19_19
  wire :lru_set_reset_vec_pt_20_20
  wire :lru_set_reset_vec_pt_21_21
  wire :lru_set_reset_vec_pt_22_22
  wire :lru_set_reset_vec_pt_23_23
  wire :lru_set_reset_vec_pt_24_24
  wire :lru_set_reset_vec_pt_25_25
  wire :lru_set_reset_vec_pt_26_26
  wire :lru_set_reset_vec_pt_27_27
  wire :lru_set_reset_vec_pt_28_28
  wire :lru_set_reset_vec_pt_29_29
  wire :lru_set_reset_vec_pt_30_30
  wire :lru_set_reset_vec_pt_31_31
  wire :lru_set_reset_vec_pt_32_32
  wire :lru_set_reset_vec_pt_33_33
  wire :lru_set_reset_vec_pt_34_34
  wire :lru_set_reset_vec_pt_35_35
  wire :lru_set_reset_vec_pt_36_36
  wire :lru_set_reset_vec_pt_37_37
  wire :lru_set_reset_vec_pt_38_38
  wire :lru_set_reset_vec_pt_39_39
  wire :lru_set_reset_vec_pt_40_40
  wire :lru_set_reset_vec_pt_41_41
  wire :lru_set_reset_vec_pt_42_42
  wire :lru_set_reset_vec_pt_43_43
  wire :lru_set_reset_vec_pt_44_44
  wire :lru_set_reset_vec_pt_45_45
  wire :lru_set_reset_vec_pt_46_46
  wire :lru_set_reset_vec_pt_47_47
  wire :lru_set_reset_vec_pt_48_48
  wire :lru_set_reset_vec_pt_49_49
  wire :lru_set_reset_vec_pt_50_50
  wire :lru_set_reset_vec_pt_51_51
  wire :lru_set_reset_vec_pt_52_52
  wire :lru_set_reset_vec_pt_53_53
  wire :lru_set_reset_vec_pt_54_54
  wire :lru_set_reset_vec_pt_55_55
  wire :lru_set_reset_vec_pt_56_56
  wire :lru_set_reset_vec_pt_57_57
  wire :lru_set_reset_vec_pt_58_58
  wire :lru_set_reset_vec_pt_59_59
  wire :lru_set_reset_vec_pt_60_60
  wire :lru_set_reset_vec_pt_61_61
  wire :lru_set_reset_vec_pt_62_62
  wire :lru_set_reset_vec_pt_63_63
  wire :lru_set_reset_vec_pt_64_64
  wire :lru_set_reset_vec_pt_65_65
  wire :lru_set_reset_vec_pt_66_66
  wire :lru_set_reset_vec_pt_67_67
  wire :lru_set_reset_vec_pt_68_68
  wire :lru_set_reset_vec_pt_69_69
  wire :lru_set_reset_vec_pt_70_70
  wire :lru_set_reset_vec_pt_71_71
  wire :lru_set_reset_vec_pt_72_72
  wire :lru_set_reset_vec_pt_73_73
  wire :lru_set_reset_vec_pt_74_74
  wire :lru_set_reset_vec_pt_75_75
  wire :lru_set_reset_vec_pt_76_76
  wire :lru_set_reset_vec_pt_77_77
  wire :lru_set_reset_vec_pt_78_78
  wire :lru_set_reset_vec_pt_79_79
  wire :lru_reset_vec_0_0
  wire :lru_reset_vec_1_1
  wire :lru_reset_vec_2_2
  wire :lru_reset_vec_3_3
  wire :lru_reset_vec_4_4
  wire :lru_reset_vec_5_5
  wire :lru_reset_vec_6_6
  wire :lru_reset_vec_7_7
  wire :lru_reset_vec_8_8
  wire :lru_reset_vec_9_9
  wire :lru_reset_vec_10_10
  wire :lru_reset_vec_11_11
  wire :lru_reset_vec_12_12
  wire :lru_reset_vec_13_13
  wire :lru_reset_vec_14_14
  wire :lru_set_vec_0_0
  wire :lru_set_vec_1_1
  wire :lru_set_vec_2_2
  wire :lru_set_vec_3_3
  wire :lru_set_vec_4_4
  wire :lru_set_vec_5_5
  wire :lru_set_vec_6_6
  wire :lru_set_vec_7_7
  wire :lru_set_vec_8_8
  wire :lru_set_vec_9_9
  wire :lru_set_vec_10_10
  wire :lru_set_vec_11_11
  wire :lru_set_vec_12_12
  wire :lru_set_vec_13_13
  wire :lru_set_vec_14_14
  wire :lru_way_encode_pt_0_0
  wire :lru_way_encode_pt_1_1
  wire :lru_way_encode_pt_2_2
  wire :lru_way_encode_pt_3_3
  wire :lru_way_encode_pt_4_4
  wire :lru_way_encode_pt_5_5
  wire :lru_way_encode_pt_6_6
  wire :lru_way_encode_pt_7_7
  wire :lru_way_encode_pt_8_8
  wire :lru_way_encode_pt_9_9
  wire :lru_way_encode_pt_10_10
  wire :lru_way_encode_pt_11_11
  wire :lru_way_encode_pt_12_12
  wire :lru_way_encode_pt_13_13
  wire :lru_way_encode_pt_14_14
  wire :lru_way_encode_0_0
  wire :lru_way_encode_1_1
  wire :lru_way_encode_2_2
  wire :lru_way_encode_3_3
  wire :cam_mask_bits_pt_0_0
  wire :cam_mask_bits_pt_1_1
  wire :cam_mask_bits_pt_2_2
  wire :cam_mask_bits_pt_3_3
  wire :cam_mask_bits_pt_4_4
  wire :cam_mask_bits_pt_5_5
  wire :cam_mask_bits_pt_6_6
  wire :cam_mask_bits_pt_7_7
  wire :cam_mask_bits_pt_8_8
  wire :cam_mask_bits_pt_9_9
  wire :cam_mask_bits_pt_10_10
  wire :cam_mask_bits_pt_11_11
  wire :cam_mask_bits_pt_12_12
  wire :cam_mask_bits_pt_13_13
  wire :cam_mask_bits_pt_14_14
  wire :cam_mask_bits_pt_15_15
  wire :cam_mask_bits_pt_16_16
  wire :cam_mask_bits_pt_17_17
  wire :cam_mask_bits_pt_18_18
  wire :tlb_rel_cmpmask_0_0
  wire :tlb_rel_cmpmask_1_1
  wire :tlb_rel_cmpmask_2_2
  wire :tlb_rel_cmpmask_3_3
  wire :tlb_rel_xbitmask_0_0
  wire :tlb_rel_xbitmask_1_1
  wire :tlb_rel_xbitmask_2_2
  wire :tlb_rel_xbitmask_3_3
  wire :ex6_data_cmpmask_0_0
  wire :ex6_data_cmpmask_1_1
  wire :ex6_data_cmpmask_2_2
  wire :ex6_data_cmpmask_3_3
  wire :ex6_data_xbitmask_0_0
  wire :ex6_data_xbitmask_1_1
  wire :ex6_data_xbitmask_2_2
  wire :ex6_data_xbitmask_3_3
  wire :wr_array_par_0_0
  wire :wr_array_par_1_1
  wire :wr_array_par_2_2
  wire :wr_array_par_3_3
  wire :wr_array_par_4_4
  wire :wr_array_par_5_5
  wire :wr_array_par_6_6
  wire :wr_array_par_7_7
  wire :wr_array_par_8_8
  wire :wr_array_par_9_9
  wire :wr_array_par_10_10
  wire :wr_array_par_11_11
  wire :wr_array_par_12_12
  wire :wr_array_par_13_13
  wire :wr_array_par_14_14
  wire :wr_array_par_15_15
  wire :wr_array_par_16_16
  wire :wr_array_data_16_0, width: 17
  wire :unused_dc_0_0
  wire :unused_dc_1_1
  wire :unused_dc_2_2
  wire :unused_dc_3_3
  wire :unused_dc_4_4
  wire :unused_dc_5_5
  wire :unused_dc_6_6
  wire :unused_dc_7_7
  wire :unused_dc_9_9
  wire :unused_dc_10_10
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
  wire :iu2_cmp_data_calc_par_0_0
  wire :iu2_cmp_data_calc_par_1_1
  wire :iu2_cmp_data_calc_par_2_2
  wire :iu2_cmp_data_calc_par_3_3
  wire :iu2_cmp_data_calc_par_4_4
  wire :iu2_cmp_data_calc_par_5_5
  wire :iu2_cmp_data_calc_par_6_6
  wire :iu2_cmp_data_calc_par_7_7
  wire :iu2_cmp_data_calc_par_8_8
  wire :iu2_cmp_data_calc_par_9_9
  wire :iu2_cmp_data_calc_par_10_10
  wire :iu2_cmp_data_calc_par_11_11
  wire :iu2_cmp_data_calc_par_12_12
  wire :iu2_cmp_data_calc_par_13_13
  wire :iu2_cmp_data_calc_par_14_14
  wire :iu2_cmp_data_calc_par_15_15
  wire :iu2_cmp_data_calc_par_16_16
  wire :iu2_cmp_data_calc_par_17_17
  wire :ex4_rd_data_calc_par_0_0
  wire :ex4_rd_data_calc_par_1_1
  wire :ex4_rd_data_calc_par_2_2
  wire :ex4_rd_data_calc_par_3_3
  wire :ex4_rd_data_calc_par_4_4
  wire :ex4_rd_data_calc_par_5_5
  wire :ex4_rd_data_calc_par_6_6
  wire :ex4_rd_data_calc_par_7_7
  wire :ex4_rd_data_calc_par_8_8
  wire :ex4_rd_data_calc_par_9_9
  wire :ex4_rd_data_calc_par_10_10
  wire :ex4_rd_data_calc_par_11_11
  wire :ex4_rd_data_calc_par_12_12
  wire :ex4_rd_data_calc_par_13_13
  wire :ex4_rd_data_calc_par_14_14
  wire :ex4_rd_data_calc_par_15_15
  wire :ex4_rd_data_calc_par_16_16
  wire :ex4_rd_data_calc_par_17_17
  wire :addr_enable_0_0
  wire :addr_enable_1_1
  wire :class_enable_0_0
  wire :class_enable_1_1
  wire :class_enable_2_2
  wire :comp_extclass_0_0
  wire :extclass_enable_0_0
  wire :extclass_enable_1_1
  wire :state_enable_0_0
  wire :state_enable_1_1
  wire :comp_thdid_0_0
  wire :comp_thdid_1_1
  wire :comp_thdid_2_2
  wire :comp_thdid_3_3
  wire :thdid_enable_0_0
  wire :thdid_enable_1_1
  wire :bypass_attr_np1_10_6, width: 5
  wire :bypass_attr_np1_14_11, width: 4
  wire :ierat_iu_iu2_error_0_0
  wire :ierat_iu_iu2_error_1_1
  wire :ierat_iu_iu2_error_2_2
  wire :iu1_debug_d_1_1
  wire :iu1_debug_d_2_2
  wire :iu1_debug_d_3_3
  wire :iu1_debug_d_6_6
  wire :iu2_debug_d_5_1, width: 5
  wire :lru_debug_d_19_19
  wire :lru_debug_d_20_20
  wire :lru_debug_d_22_22
  wire :lru_debug_d_23_23
  wire :ierat_iu_debug_group0_0_0
  wire :ierat_iu_debug_group0_1_1
  wire :ierat_iu_debug_group0_2_2
  wire :ierat_iu_debug_group0_3_3
  wire :ierat_iu_debug_group1_0_0
  wire :ierat_iu_debug_group1_2_2
  wire :ierat_iu_debug_group1_3_3
  wire :ierat_iu_debug_group1_4_4
  wire :ierat_iu_debug_group1_5_5
  wire :ierat_iu_debug_group1_6_6
  wire :ierat_iu_debug_group1_7_7
  wire :ierat_iu_debug_group1_8_8
  wire :ierat_iu_debug_group1_9_9
  wire :ierat_iu_debug_group1_10_10
  wire :ierat_iu_debug_group1_11_11
  wire :ierat_iu_debug_group1_12_12
  wire :ierat_iu_debug_group1_17_13, width: 5
  wire :ierat_iu_debug_group1_18_18
  wire :ierat_iu_debug_group1_19_19
  wire :ierat_iu_debug_group2_0_0
  wire :ierat_iu_debug_group2_1_1
  wire :ierat_iu_debug_group2_2_2
  wire :ierat_iu_debug_group2_3_3
  wire :ierat_iu_debug_group2_8_4, width: 5
  wire :ierat_iu_debug_group2_13_9, width: 5
  wire :ierat_iu_debug_group2_23_14, width: 10
  wire :ierat_iu_debug_group2_39_24, width: 16
  wire :ierat_iu_debug_group2_55_40, width: 16
  wire :ierat_iu_debug_group3_3_0, width: 4
  wire :ierat_iu_debug_group3_19_4, width: 16
  wire :ierat_iu_debug_group3_35_20, width: 16
  wire :ierat_iu_debug_group3_72_68, width: 5
  wire :ierat_iu_debug_group3_77_73, width: 5
  wire :ierat_iu_debug_group3_78_78
  wire :ierat_iu_debug_group3_83_79, width: 5
  wire :ierat_iu_debug_group3_84_84
  wire :ierat_iu_debug_group3_85_85
  wire :ierat_iu_debug_group3_86_86
  wire :ierat_iu_debug_group3_87_87
  wire :ac_func_scan_out_0_0
  wire :ac_func_scan_out_1_1

  instance :err_ierat_parity, TriDirectErrRpt
  port :vdd => [:err_ierat_parity, :vd]
  port :gnd => [:err_ierat_parity, :gd]
  port :iu_pc_err_ierat_parity_q => [:err_ierat_parity, :err_in]
  port [:err_ierat_parity, :err_out] => :iu_pc_err_ierat_parity

  instance :err_ierat_multihit, TriDirectErrRpt
  port :vdd => [:err_ierat_multihit, :vd]
  port :gnd => [:err_ierat_multihit, :gd]
  port :iu_pc_err_ierat_multihit_q => [:err_ierat_multihit, :err_in]
  port [:err_ierat_multihit, :err_out] => :iu_pc_err_ierat_multihit

  instance :ierat_cam, TriCam16x1431r1w1c
  port :gnd => [:ierat_cam, :gnd]
  port :vdd => [:ierat_cam, :vdd]
  port :vcs => [:ierat_cam, :vcs]
  port :clk => [:ierat_cam, :clk]
  port :rst => [:ierat_cam, :rst]
  port :tc_ccflush_dc => [:ierat_cam, :tc_ccflush_dc]
  port :tc_scan_dis_dc_b => [:ierat_cam, :tc_scan_dis_dc_b]
  port :tc_scan_diag_dc => [:ierat_cam, :tc_scan_diag_dc]
  port :tc_lbist_en_dc => [:ierat_cam, :tc_lbist_en_dc]
  port :an_ac_atpg_en_dc => [:ierat_cam, :an_ac_atpg_en_dc]
  port :cam_d_mode => [:ierat_cam, :lcb_d_mode_dc]
  port :cam_clkoff_b => [:ierat_cam, :lcb_clkoff_dc_b]
  port :cam_act_dis => [:ierat_cam, :lcb_act_dis_dc]
  port :ierat_cam_lcb_mpw1_dc_b => [:ierat_cam, :lcb_mpw1_dc_b]
  port :cam_mpw2_b => [:ierat_cam, :lcb_mpw2_dc_b]
  port :ierat_cam_lcb_delay_lclkr_dc => [:ierat_cam, :lcb_delay_lclkr_dc]
  port :pc_iu_sg_2 => [:ierat_cam, :pc_sg_2]
  port :pc_iu_func_slp_sl_thold_2 => [:ierat_cam, :pc_func_slp_sl_thold_2]
  port :pc_iu_func_slp_nsl_thold_2 => [:ierat_cam, :pc_func_slp_nsl_thold_2]
  port :pc_iu_regf_slp_sl_thold_2 => [:ierat_cam, :pc_regf_slp_sl_thold_2]
  port :pc_iu_time_sl_thold_2 => [:ierat_cam, :pc_time_sl_thold_2]
  port :pc_iu_fce_2 => [:ierat_cam, :pc_fce_2]
  port :func_scan_in_cam => [:ierat_cam, :func_scan_in]
  port [:ierat_cam, :func_scan_out] => :func_scan_out_cam
  port :regf_scan_in => [:ierat_cam, :regfile_scan_in]
  port [:ierat_cam, :regfile_scan_out] => :regf_scan_out
  port :time_scan_in => [:ierat_cam, :time_scan_in]
  port [:ierat_cam, :time_scan_out] => :time_scan_out
  port :rd_val => [:ierat_cam, :rd_val]
  port :tiup => [:ierat_cam, :rd_val_late]
  port :rw_entry => [:ierat_cam, :rw_entry]
  port :wr_array_data => [:ierat_cam, :wr_array_data]
  port :wr_cam_data => [:ierat_cam, :wr_cam_data]
  port :wr_array_val => [:ierat_cam, :wr_array_val]
  port :wr_cam_val => [:ierat_cam, :wr_cam_val]
  port :wr_val_early => [:ierat_cam, :wr_val_early]
  port :comp_request => [:ierat_cam, :comp_request]
  port :comp_addr => [:ierat_cam, :comp_addr]
  port :addr_enable => [:ierat_cam, :addr_enable]
  port :comp_pgsize => [:ierat_cam, :comp_pgsize]
  port :pgsize_enable => [:ierat_cam, :pgsize_enable]
  port :comp_class => [:ierat_cam, :comp_class]
  port :class_enable => [:ierat_cam, :class_enable]
  port :comp_extclass => [:ierat_cam, :comp_extclass]
  port :extclass_enable => [:ierat_cam, :extclass_enable]
  port :comp_state => [:ierat_cam, :comp_state]
  port :state_enable => [:ierat_cam, :state_enable]
  port :comp_thdid => [:ierat_cam, :comp_thdid]
  port :thdid_enable => [:ierat_cam, :thdid_enable]
  port :comp_pid => [:ierat_cam, :comp_pid]
  port :pid_enable => [:ierat_cam, :pid_enable]
  port :comp_invalidate => [:ierat_cam, :comp_invalidate]
  port :flash_invalidate => [:ierat_cam, :flash_invalidate]
  port [:ierat_cam, :array_cmp_data] => :array_cmp_data
  port [:ierat_cam, :rd_array_data] => :rd_array_data
  port [:ierat_cam, :cam_cmp_data] => :cam_cmp_data
  port [:ierat_cam, :cam_hit] => :cam_hit
  port [:ierat_cam, :cam_hit_entry] => :cam_hit_entry
  port [:ierat_cam, :entry_match] => :entry_match
  port [:ierat_cam, :entry_valid] => :entry_valid
  port [:ierat_cam, :rd_cam_data] => :rd_cam_data
  port :bypass_mux_enab_np1 => [:ierat_cam, :bypass_mux_enab_np1]
  port :bypass_attr_np1 => [:ierat_cam, :bypass_attr_np1]
  port [:ierat_cam, :attr_np2] => :attr_np2
  port [:ierat_cam, :rpn_np2] => :rpn_np2

  instance :ex1_valid_latch, TriRlmregP29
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
  port [:ex1_valid_latch, :dout] => :ex1_valid_latch_dout

  instance :ex1_ttype_latch, TriRlmregP22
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

  instance :ex1_ws_latch, TriRlmregP13
  port :vdd => [:ex1_ws_latch, :vd]
  port :gnd => [:ex1_ws_latch, :gd]
  port :clk => [:ex1_ws_latch, :clk]
  port :rst => [:ex1_ws_latch, :rst]
  port :tiup => [:ex1_ws_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_ws_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_ws_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_ws_latch, :d_mode]
  port :pc_sg_0 => [:ex1_ws_latch, :sg]
  port :ex1_ws_latch_delay_lclkr => [:ex1_ws_latch, :delay_lclkr]
  port :ex1_ws_latch_mpw1_b => [:ex1_ws_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_ws_latch, :mpw2_b]
  port :ex1_ws_latch_scin => [:ex1_ws_latch, :scin]
  port :ex1_ws_d => [:ex1_ws_latch, :din]
  port [:ex1_ws_latch, :scout] => :ex1_ws_latch_scout
  port [:ex1_ws_latch, :dout] => :ex1_ws_latch_dout

  instance :ex1_ra_entry_latch, TriRlmregP14
  port :vdd => [:ex1_ra_entry_latch, :vd]
  port :gnd => [:ex1_ra_entry_latch, :gd]
  port :clk => [:ex1_ra_entry_latch, :clk]
  port :rst => [:ex1_ra_entry_latch, :rst]
  port :tiup => [:ex1_ra_entry_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_ra_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_ra_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_ra_entry_latch, :d_mode]
  port :pc_sg_0 => [:ex1_ra_entry_latch, :sg]
  port :ex1_ra_entry_latch_delay_lclkr => [:ex1_ra_entry_latch, :delay_lclkr]
  port :ex1_ra_entry_latch_mpw1_b => [:ex1_ra_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_ra_entry_latch, :mpw2_b]
  port :ex1_ra_entry_latch_scin => [:ex1_ra_entry_latch, :scin]
  port :ex1_ra_entry_d => [:ex1_ra_entry_latch, :din]
  port [:ex1_ra_entry_latch, :scout] => :ex1_ra_entry_latch_scout
  port [:ex1_ra_entry_latch, :dout] => :ex1_ra_entry_latch_dout

  instance :ex1_state_latch, TriRlmregP14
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

  instance :ex1_pid_latch, TriRlmregP54
  port :vdd => [:ex1_pid_latch, :vd]
  port :gnd => [:ex1_pid_latch, :gd]
  port :clk => [:ex1_pid_latch, :clk]
  port :rst => [:ex1_pid_latch, :rst]
  port :tiup => [:ex1_pid_latch, :act]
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
  port [:ex1_pid_latch, :dout] => :ex1_pid_q

  instance :ex1_extclass_latch, TriRlmregP13
  port :vdd => [:ex1_extclass_latch, :vd]
  port :gnd => [:ex1_extclass_latch, :gd]
  port :clk => [:ex1_extclass_latch, :clk]
  port :rst => [:ex1_extclass_latch, :rst]
  port :tiup => [:ex1_extclass_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_extclass_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_extclass_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_extclass_latch, :d_mode]
  port :pc_sg_0 => [:ex1_extclass_latch, :sg]
  port :ex1_extclass_latch_delay_lclkr => [:ex1_extclass_latch, :delay_lclkr]
  port :ex1_extclass_latch_mpw1_b => [:ex1_extclass_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_extclass_latch, :mpw2_b]
  port :ex1_extclass_latch_scin => [:ex1_extclass_latch, :scin]
  port :ex1_extclass_d => [:ex1_extclass_latch, :din]
  port [:ex1_extclass_latch, :scout] => :ex1_extclass_latch_scout
  port [:ex1_extclass_latch, :dout] => :ex1_extclass_latch_dout

  instance :ex1_tlbsel_latch, TriRlmregP13
  port :vdd => [:ex1_tlbsel_latch, :vd]
  port :gnd => [:ex1_tlbsel_latch, :gd]
  port :clk => [:ex1_tlbsel_latch, :clk]
  port :rst => [:ex1_tlbsel_latch, :rst]
  port :tiup => [:ex1_tlbsel_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_tlbsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_tlbsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_tlbsel_latch, :d_mode]
  port :pc_sg_0 => [:ex1_tlbsel_latch, :sg]
  port :ex1_tlbsel_latch_delay_lclkr => [:ex1_tlbsel_latch, :delay_lclkr]
  port :ex1_tlbsel_latch_mpw1_b => [:ex1_tlbsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_tlbsel_latch, :mpw2_b]
  port :ex1_tlbsel_latch_scin => [:ex1_tlbsel_latch, :scin]
  port :ex1_tlbsel_d => [:ex1_tlbsel_latch, :din]
  port [:ex1_tlbsel_latch, :scout] => :ex1_tlbsel_latch_scout
  port [:ex1_tlbsel_latch, :dout] => :ex1_tlbsel_latch_dout

  instance :ex2_valid_latch, TriRlmregP29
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
  port [:ex2_valid_latch, :dout] => :ex2_valid_latch_dout

  instance :ex2_ttype_latch, TriRlmregP22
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

  instance :ex2_ws_latch, TriRlmregP13
  port :vdd => [:ex2_ws_latch, :vd]
  port :gnd => [:ex2_ws_latch, :gd]
  port :clk => [:ex2_ws_latch, :clk]
  port :rst => [:ex2_ws_latch, :rst]
  port :ex1_stg_act_q => [:ex2_ws_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_ws_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_ws_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_ws_latch, :d_mode]
  port :pc_sg_0 => [:ex2_ws_latch, :sg]
  port :ex2_ws_latch_delay_lclkr => [:ex2_ws_latch, :delay_lclkr]
  port :ex2_ws_latch_mpw1_b => [:ex2_ws_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_ws_latch, :mpw2_b]
  port :ex2_ws_latch_scin => [:ex2_ws_latch, :scin]
  port :ex2_ws_d => [:ex2_ws_latch, :din]
  port [:ex2_ws_latch, :scout] => :ex2_ws_latch_scout
  port [:ex2_ws_latch, :dout] => :ex2_ws_latch_dout

  instance :ex2_ra_entry_latch, TriRlmregP14
  port :vdd => [:ex2_ra_entry_latch, :vd]
  port :gnd => [:ex2_ra_entry_latch, :gd]
  port :clk => [:ex2_ra_entry_latch, :clk]
  port :rst => [:ex2_ra_entry_latch, :rst]
  port :ex1_stg_act_q => [:ex2_ra_entry_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_ra_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_ra_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_ra_entry_latch, :d_mode]
  port :pc_sg_0 => [:ex2_ra_entry_latch, :sg]
  port :ex2_ra_entry_latch_delay_lclkr => [:ex2_ra_entry_latch, :delay_lclkr]
  port :ex2_ra_entry_latch_mpw1_b => [:ex2_ra_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_ra_entry_latch, :mpw2_b]
  port :ex2_ra_entry_latch_scin => [:ex2_ra_entry_latch, :scin]
  port :ex2_ra_entry_d => [:ex2_ra_entry_latch, :din]
  port [:ex2_ra_entry_latch, :scout] => :ex2_ra_entry_latch_scout
  port [:ex2_ra_entry_latch, :dout] => :ex2_ra_entry_latch_dout

  instance :ex2_state_latch, TriRlmregP14
  port :vdd => [:ex2_state_latch, :vd]
  port :gnd => [:ex2_state_latch, :gd]
  port :clk => [:ex2_state_latch, :clk]
  port :rst => [:ex2_state_latch, :rst]
  port :ex1_stg_act_q => [:ex2_state_latch, :act]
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
  port :ex1_stg_act_q => [:ex2_pid_latch, :act]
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
  port [:ex2_pid_latch, :dout] => :ex2_pid_q

  instance :ex2_extclass_latch, TriRlmregP13
  port :vdd => [:ex2_extclass_latch, :vd]
  port :gnd => [:ex2_extclass_latch, :gd]
  port :clk => [:ex2_extclass_latch, :clk]
  port :rst => [:ex2_extclass_latch, :rst]
  port :ex1_stg_act_q => [:ex2_extclass_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_extclass_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_extclass_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_extclass_latch, :d_mode]
  port :pc_sg_0 => [:ex2_extclass_latch, :sg]
  port :ex2_extclass_latch_delay_lclkr => [:ex2_extclass_latch, :delay_lclkr]
  port :ex2_extclass_latch_mpw1_b => [:ex2_extclass_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_extclass_latch, :mpw2_b]
  port :ex2_extclass_latch_scin => [:ex2_extclass_latch, :scin]
  port :ex2_extclass_d => [:ex2_extclass_latch, :din]
  port [:ex2_extclass_latch, :scout] => :ex2_extclass_latch_scout
  port [:ex2_extclass_latch, :dout] => :ex2_extclass_latch_dout

  instance :ex2_tlbsel_latch, TriRlmregP13
  port :vdd => [:ex2_tlbsel_latch, :vd]
  port :gnd => [:ex2_tlbsel_latch, :gd]
  port :clk => [:ex2_tlbsel_latch, :clk]
  port :rst => [:ex2_tlbsel_latch, :rst]
  port :ex1_stg_act_q => [:ex2_tlbsel_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_tlbsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_tlbsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_tlbsel_latch, :d_mode]
  port :pc_sg_0 => [:ex2_tlbsel_latch, :sg]
  port :ex2_tlbsel_latch_delay_lclkr => [:ex2_tlbsel_latch, :delay_lclkr]
  port :ex2_tlbsel_latch_mpw1_b => [:ex2_tlbsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_tlbsel_latch, :mpw2_b]
  port :ex2_tlbsel_latch_scin => [:ex2_tlbsel_latch, :scin]
  port :ex2_tlbsel_d => [:ex2_tlbsel_latch, :din]
  port [:ex2_tlbsel_latch, :scout] => :ex2_tlbsel_latch_scout
  port [:ex2_tlbsel_latch, :dout] => :ex2_tlbsel_latch_dout

  instance :ex3_valid_latch, TriRlmregP29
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
  port [:ex3_valid_latch, :dout] => :ex3_valid_latch_dout

  instance :ex3_ttype_latch, TriRlmregP22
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

  instance :ex3_ws_latch, TriRlmregP13
  port :vdd => [:ex3_ws_latch, :vd]
  port :gnd => [:ex3_ws_latch, :gd]
  port :clk => [:ex3_ws_latch, :clk]
  port :rst => [:ex3_ws_latch, :rst]
  port :ex2_stg_act_q => [:ex3_ws_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_ws_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_ws_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_ws_latch, :d_mode]
  port :pc_sg_0 => [:ex3_ws_latch, :sg]
  port :ex3_ws_latch_delay_lclkr => [:ex3_ws_latch, :delay_lclkr]
  port :ex3_ws_latch_mpw1_b => [:ex3_ws_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_ws_latch, :mpw2_b]
  port :ex3_ws_latch_scin => [:ex3_ws_latch, :scin]
  port :ex3_ws_d => [:ex3_ws_latch, :din]
  port [:ex3_ws_latch, :scout] => :ex3_ws_latch_scout
  port [:ex3_ws_latch, :dout] => :ex3_ws_latch_dout

  instance :ex3_ra_entry_latch, TriRlmregP14
  port :vdd => [:ex3_ra_entry_latch, :vd]
  port :gnd => [:ex3_ra_entry_latch, :gd]
  port :clk => [:ex3_ra_entry_latch, :clk]
  port :rst => [:ex3_ra_entry_latch, :rst]
  port :ex2_grffence_act => [:ex3_ra_entry_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_ra_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_ra_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_ra_entry_latch, :d_mode]
  port :pc_sg_0 => [:ex3_ra_entry_latch, :sg]
  port :ex3_ra_entry_latch_delay_lclkr => [:ex3_ra_entry_latch, :delay_lclkr]
  port :ex3_ra_entry_latch_mpw1_b => [:ex3_ra_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_ra_entry_latch, :mpw2_b]
  port :ex3_ra_entry_latch_scin => [:ex3_ra_entry_latch, :scin]
  port :ex3_ra_entry_d => [:ex3_ra_entry_latch, :din]
  port [:ex3_ra_entry_latch, :scout] => :ex3_ra_entry_latch_scout
  port [:ex3_ra_entry_latch, :dout] => :ex3_ra_entry_latch_dout

  instance :ex3_state_latch, TriRlmregP14
  port :vdd => [:ex3_state_latch, :vd]
  port :gnd => [:ex3_state_latch, :gd]
  port :clk => [:ex3_state_latch, :clk]
  port :rst => [:ex3_state_latch, :rst]
  port :ex2_stg_act_q => [:ex3_state_latch, :act]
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
  port :ex2_stg_act_q => [:ex3_pid_latch, :act]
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
  port [:ex3_pid_latch, :dout] => :ex3_pid_q

  instance :ex3_extclass_latch, TriRlmregP13
  port :vdd => [:ex3_extclass_latch, :vd]
  port :gnd => [:ex3_extclass_latch, :gd]
  port :clk => [:ex3_extclass_latch, :clk]
  port :rst => [:ex3_extclass_latch, :rst]
  port :ex2_stg_act_q => [:ex3_extclass_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_extclass_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_extclass_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_extclass_latch, :d_mode]
  port :pc_sg_0 => [:ex3_extclass_latch, :sg]
  port :ex3_extclass_latch_delay_lclkr => [:ex3_extclass_latch, :delay_lclkr]
  port :ex3_extclass_latch_mpw1_b => [:ex3_extclass_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_extclass_latch, :mpw2_b]
  port :ex3_extclass_latch_scin => [:ex3_extclass_latch, :scin]
  port :ex3_extclass_d => [:ex3_extclass_latch, :din]
  port [:ex3_extclass_latch, :scout] => :ex3_extclass_latch_scout
  port [:ex3_extclass_latch, :dout] => :ex3_extclass_latch_dout

  instance :ex3_tlbsel_latch, TriRlmregP13
  port :vdd => [:ex3_tlbsel_latch, :vd]
  port :gnd => [:ex3_tlbsel_latch, :gd]
  port :clk => [:ex3_tlbsel_latch, :clk]
  port :rst => [:ex3_tlbsel_latch, :rst]
  port :ex2_stg_act_q => [:ex3_tlbsel_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_tlbsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_tlbsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_tlbsel_latch, :d_mode]
  port :pc_sg_0 => [:ex3_tlbsel_latch, :sg]
  port :ex3_tlbsel_latch_delay_lclkr => [:ex3_tlbsel_latch, :delay_lclkr]
  port :ex3_tlbsel_latch_mpw1_b => [:ex3_tlbsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_tlbsel_latch, :mpw2_b]
  port :ex3_tlbsel_latch_scin => [:ex3_tlbsel_latch, :scin]
  port :ex3_tlbsel_d => [:ex3_tlbsel_latch, :din]
  port [:ex3_tlbsel_latch, :scout] => :ex3_tlbsel_latch_scout
  port [:ex3_tlbsel_latch, :dout] => :ex3_tlbsel_latch_dout

  instance :ex3_eratsx_data_latch, TriRlmregP3
  port :vdd => [:ex3_eratsx_data_latch, :vd]
  port :gnd => [:ex3_eratsx_data_latch, :gd]
  port :clk => [:ex3_eratsx_data_latch, :clk]
  port :rst => [:ex3_eratsx_data_latch, :rst]
  port :eratsx_data_act => [:ex3_eratsx_data_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_eratsx_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_eratsx_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_eratsx_data_latch, :d_mode]
  port :pc_sg_0 => [:ex3_eratsx_data_latch, :sg]
  port :ex3_eratsx_data_latch_delay_lclkr => [:ex3_eratsx_data_latch, :delay_lclkr]
  port :ex3_eratsx_data_latch_mpw1_b => [:ex3_eratsx_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_eratsx_data_latch, :mpw2_b]
  port :ex3_eratsx_data_latch_scin => [:ex3_eratsx_data_latch, :scin]
  port :ex3_eratsx_data_d => [:ex3_eratsx_data_latch, :din]
  port [:ex3_eratsx_data_latch, :scout] => :ex3_eratsx_data_latch_scout
  port [:ex3_eratsx_data_latch, :dout] => :ex3_eratsx_data_latch_dout

  instance :ex4_valid_latch, TriRlmregP29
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
  port [:ex4_valid_latch, :dout] => :ex4_valid_latch_dout

  instance :ex4_ttype_latch, TriRlmregP22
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

  instance :ex4_ws_latch, TriRlmregP13
  port :vdd => [:ex4_ws_latch, :vd]
  port :gnd => [:ex4_ws_latch, :gd]
  port :clk => [:ex4_ws_latch, :clk]
  port :rst => [:ex4_ws_latch, :rst]
  port :ex3_stg_act_q => [:ex4_ws_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_ws_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_ws_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_ws_latch, :d_mode]
  port :pc_sg_0 => [:ex4_ws_latch, :sg]
  port :ex4_ws_latch_delay_lclkr => [:ex4_ws_latch, :delay_lclkr]
  port :ex4_ws_latch_mpw1_b => [:ex4_ws_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_ws_latch, :mpw2_b]
  port :ex4_ws_latch_scin => [:ex4_ws_latch, :scin]
  port :ex4_ws_d => [:ex4_ws_latch, :din]
  port [:ex4_ws_latch, :scout] => :ex4_ws_latch_scout
  port [:ex4_ws_latch, :dout] => :ex4_ws_latch_dout

  instance :ex4_ra_entry_latch, TriRlmregP14
  port :vdd => [:ex4_ra_entry_latch, :vd]
  port :gnd => [:ex4_ra_entry_latch, :gd]
  port :clk => [:ex4_ra_entry_latch, :clk]
  port :rst => [:ex4_ra_entry_latch, :rst]
  port :ex3_stg_act_q => [:ex4_ra_entry_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_ra_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_ra_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_ra_entry_latch, :d_mode]
  port :pc_sg_0 => [:ex4_ra_entry_latch, :sg]
  port :ex4_ra_entry_latch_delay_lclkr => [:ex4_ra_entry_latch, :delay_lclkr]
  port :ex4_ra_entry_latch_mpw1_b => [:ex4_ra_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_ra_entry_latch, :mpw2_b]
  port :ex4_ra_entry_latch_scin => [:ex4_ra_entry_latch, :scin]
  port :ex4_ra_entry_d => [:ex4_ra_entry_latch, :din]
  port [:ex4_ra_entry_latch, :scout] => :ex4_ra_entry_latch_scout
  port [:ex4_ra_entry_latch, :dout] => :ex4_ra_entry_latch_dout

  instance :ex4_state_latch, TriRlmregP14
  port :vdd => [:ex4_state_latch, :vd]
  port :gnd => [:ex4_state_latch, :gd]
  port :clk => [:ex4_state_latch, :clk]
  port :rst => [:ex4_state_latch, :rst]
  port :ex3_grffence_act => [:ex4_state_latch, :act]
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
  port :ex3_grffence_act => [:ex4_pid_latch, :act]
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
  port [:ex4_pid_latch, :dout] => :ex4_pid_q

  instance :ex4_extclass_latch, TriRlmregP13
  port :vdd => [:ex4_extclass_latch, :vd]
  port :gnd => [:ex4_extclass_latch, :gd]
  port :clk => [:ex4_extclass_latch, :clk]
  port :rst => [:ex4_extclass_latch, :rst]
  port :ex3_grffence_act => [:ex4_extclass_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_extclass_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_extclass_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_extclass_latch, :d_mode]
  port :pc_sg_0 => [:ex4_extclass_latch, :sg]
  port :ex4_extclass_latch_delay_lclkr => [:ex4_extclass_latch, :delay_lclkr]
  port :ex4_extclass_latch_mpw1_b => [:ex4_extclass_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_extclass_latch, :mpw2_b]
  port :ex4_extclass_latch_scin => [:ex4_extclass_latch, :scin]
  port :ex4_extclass_d => [:ex4_extclass_latch, :din]
  port [:ex4_extclass_latch, :scout] => :ex4_extclass_latch_scout
  port [:ex4_extclass_latch, :dout] => :ex4_extclass_latch_dout

  instance :ex4_tlbsel_latch, TriRlmregP13
  port :vdd => [:ex4_tlbsel_latch, :vd]
  port :gnd => [:ex4_tlbsel_latch, :gd]
  port :clk => [:ex4_tlbsel_latch, :clk]
  port :rst => [:ex4_tlbsel_latch, :rst]
  port :ex3_stg_act_q => [:ex4_tlbsel_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_tlbsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_tlbsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_tlbsel_latch, :d_mode]
  port :pc_sg_0 => [:ex4_tlbsel_latch, :sg]
  port :ex4_tlbsel_latch_delay_lclkr => [:ex4_tlbsel_latch, :delay_lclkr]
  port :ex4_tlbsel_latch_mpw1_b => [:ex4_tlbsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_tlbsel_latch, :mpw2_b]
  port :ex4_tlbsel_latch_scin => [:ex4_tlbsel_latch, :scin]
  port :ex4_tlbsel_d => [:ex4_tlbsel_latch, :din]
  port [:ex4_tlbsel_latch, :scout] => :ex4_tlbsel_latch_scout
  port [:ex4_tlbsel_latch, :dout] => :ex4_tlbsel_latch_dout

  instance :ex4_data_out_latch, TriRlmregP
  port :vdd => [:ex4_data_out_latch, :vd]
  port :gnd => [:ex4_data_out_latch, :gd]
  port :clk => [:ex4_data_out_latch, :clk]
  port :rst => [:ex4_data_out_latch, :rst]
  port :ex3_data_out_act => [:ex4_data_out_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_data_out_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_data_out_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_data_out_latch, :d_mode]
  port :pc_sg_0 => [:ex4_data_out_latch, :sg]
  port :ex4_data_out_latch_delay_lclkr => [:ex4_data_out_latch, :delay_lclkr]
  port :ex4_data_out_latch_mpw1_b => [:ex4_data_out_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_data_out_latch, :mpw2_b]
  port :ex4_data_out_latch_scin => [:ex4_data_out_latch, :scin]
  port :ex4_data_out_d => [:ex4_data_out_latch, :din]
  port [:ex4_data_out_latch, :scout] => :ex4_data_out_latch_scout
  port [:ex4_data_out_latch, :dout] => :ex4_data_out_latch_dout

  instance :ex5_valid_latch, TriRlmregP29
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
  port [:ex5_valid_latch, :dout] => :ex5_valid_latch_dout

  instance :ex5_ttype_latch, TriRlmregP22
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

  instance :ex5_ws_latch, TriRlmregP13
  port :vdd => [:ex5_ws_latch, :vd]
  port :gnd => [:ex5_ws_latch, :gd]
  port :clk => [:ex5_ws_latch, :clk]
  port :rst => [:ex5_ws_latch, :rst]
  port :ex4_stg_act_q => [:ex5_ws_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_ws_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_ws_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_ws_latch, :d_mode]
  port :pc_sg_0 => [:ex5_ws_latch, :sg]
  port :ex5_ws_latch_delay_lclkr => [:ex5_ws_latch, :delay_lclkr]
  port :ex5_ws_latch_mpw1_b => [:ex5_ws_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_ws_latch, :mpw2_b]
  port :ex5_ws_latch_scin => [:ex5_ws_latch, :scin]
  port :ex5_ws_d => [:ex5_ws_latch, :din]
  port [:ex5_ws_latch, :scout] => :ex5_ws_latch_scout
  port [:ex5_ws_latch, :dout] => :ex5_ws_latch_dout

  instance :ex5_ra_entry_latch, TriRlmregP14
  port :vdd => [:ex5_ra_entry_latch, :vd]
  port :gnd => [:ex5_ra_entry_latch, :gd]
  port :clk => [:ex5_ra_entry_latch, :clk]
  port :rst => [:ex5_ra_entry_latch, :rst]
  port :ex4_stg_act_q => [:ex5_ra_entry_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_ra_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_ra_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_ra_entry_latch, :d_mode]
  port :pc_sg_0 => [:ex5_ra_entry_latch, :sg]
  port :ex5_ra_entry_latch_delay_lclkr => [:ex5_ra_entry_latch, :delay_lclkr]
  port :ex5_ra_entry_latch_mpw1_b => [:ex5_ra_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_ra_entry_latch, :mpw2_b]
  port :ex5_ra_entry_latch_scin => [:ex5_ra_entry_latch, :scin]
  port :ex5_ra_entry_d => [:ex5_ra_entry_latch, :din]
  port [:ex5_ra_entry_latch, :scout] => :ex5_ra_entry_latch_scout
  port [:ex5_ra_entry_latch, :dout] => :ex5_ra_entry_latch_dout

  instance :ex5_state_latch, TriRlmregP14
  port :vdd => [:ex5_state_latch, :vd]
  port :gnd => [:ex5_state_latch, :gd]
  port :clk => [:ex5_state_latch, :clk]
  port :rst => [:ex5_state_latch, :rst]
  port :ex4_stg_act_q => [:ex5_state_latch, :act]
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
  port :ex4_stg_act_q => [:ex5_pid_latch, :act]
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
  port [:ex5_pid_latch, :dout] => :ex5_pid_q

  instance :ex5_extclass_latch, TriRlmregP13
  port :vdd => [:ex5_extclass_latch, :vd]
  port :gnd => [:ex5_extclass_latch, :gd]
  port :clk => [:ex5_extclass_latch, :clk]
  port :rst => [:ex5_extclass_latch, :rst]
  port :ex4_stg_act_q => [:ex5_extclass_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_extclass_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_extclass_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_extclass_latch, :d_mode]
  port :pc_sg_0 => [:ex5_extclass_latch, :sg]
  port :ex5_extclass_latch_delay_lclkr => [:ex5_extclass_latch, :delay_lclkr]
  port :ex5_extclass_latch_mpw1_b => [:ex5_extclass_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_extclass_latch, :mpw2_b]
  port :ex5_extclass_latch_scin => [:ex5_extclass_latch, :scin]
  port :ex5_extclass_d => [:ex5_extclass_latch, :din]
  port [:ex5_extclass_latch, :scout] => :ex5_extclass_latch_scout
  port [:ex5_extclass_latch, :dout] => :ex5_extclass_latch_dout

  instance :ex5_tlbsel_latch, TriRlmregP13
  port :vdd => [:ex5_tlbsel_latch, :vd]
  port :gnd => [:ex5_tlbsel_latch, :gd]
  port :clk => [:ex5_tlbsel_latch, :clk]
  port :rst => [:ex5_tlbsel_latch, :rst]
  port :ex4_stg_act_q => [:ex5_tlbsel_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_tlbsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_tlbsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_tlbsel_latch, :d_mode]
  port :pc_sg_0 => [:ex5_tlbsel_latch, :sg]
  port :ex5_tlbsel_latch_delay_lclkr => [:ex5_tlbsel_latch, :delay_lclkr]
  port :ex5_tlbsel_latch_mpw1_b => [:ex5_tlbsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_tlbsel_latch, :mpw2_b]
  port :ex5_tlbsel_latch_scin => [:ex5_tlbsel_latch, :scin]
  port :ex5_tlbsel_d => [:ex5_tlbsel_latch, :din]
  port [:ex5_tlbsel_latch, :scout] => :ex5_tlbsel_latch_scout
  port [:ex5_tlbsel_latch, :dout] => :ex5_tlbsel_latch_dout

  instance :ex5_data_in_latch, TriRlmregP
  port :vdd => [:ex5_data_in_latch, :vd]
  port :gnd => [:ex5_data_in_latch, :gd]
  port :clk => [:ex5_data_in_latch, :clk]
  port :rst => [:ex5_data_in_latch, :rst]
  port :ex4_stg_act_q => [:ex5_data_in_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_data_in_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_data_in_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_data_in_latch, :d_mode]
  port :pc_sg_0 => [:ex5_data_in_latch, :sg]
  port :ex5_data_in_latch_delay_lclkr => [:ex5_data_in_latch, :delay_lclkr]
  port :ex5_data_in_latch_mpw1_b => [:ex5_data_in_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_data_in_latch, :mpw2_b]
  port :ex5_data_in_latch_scin => [:ex5_data_in_latch, :scin]
  port :ex5_data_in_d => [:ex5_data_in_latch, :din]
  port [:ex5_data_in_latch, :scout] => :ex5_data_in_latch_scout
  port [:ex5_data_in_latch, :dout] => :ex5_data_in_latch_dout

  instance :ex6_valid_latch, TriRlmregP29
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
  port [:ex6_valid_latch, :dout] => :ex6_valid_latch_dout

  instance :ex6_ttype_latch, TriRlmregP22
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

  instance :ex6_ws_latch, TriRlmregP13
  port :vdd => [:ex6_ws_latch, :vd]
  port :gnd => [:ex6_ws_latch, :gd]
  port :clk => [:ex6_ws_latch, :clk]
  port :rst => [:ex6_ws_latch, :rst]
  port :ex5_stg_act_q => [:ex6_ws_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_ws_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_ws_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_ws_latch, :d_mode]
  port :pc_sg_0 => [:ex6_ws_latch, :sg]
  port :ex6_ws_latch_delay_lclkr => [:ex6_ws_latch, :delay_lclkr]
  port :ex6_ws_latch_mpw1_b => [:ex6_ws_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_ws_latch, :mpw2_b]
  port :ex6_ws_latch_scin => [:ex6_ws_latch, :scin]
  port :ex6_ws_d => [:ex6_ws_latch, :din]
  port [:ex6_ws_latch, :scout] => :ex6_ws_latch_scout
  port [:ex6_ws_latch, :dout] => :ex6_ws_latch_dout

  instance :ex6_ra_entry_latch, TriRlmregP14
  port :vdd => [:ex6_ra_entry_latch, :vd]
  port :gnd => [:ex6_ra_entry_latch, :gd]
  port :clk => [:ex6_ra_entry_latch, :clk]
  port :rst => [:ex6_ra_entry_latch, :rst]
  port :ex5_stg_act_q => [:ex6_ra_entry_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_ra_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_ra_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_ra_entry_latch, :d_mode]
  port :pc_sg_0 => [:ex6_ra_entry_latch, :sg]
  port :ex6_ra_entry_latch_delay_lclkr => [:ex6_ra_entry_latch, :delay_lclkr]
  port :ex6_ra_entry_latch_mpw1_b => [:ex6_ra_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_ra_entry_latch, :mpw2_b]
  port :ex6_ra_entry_latch_scin => [:ex6_ra_entry_latch, :scin]
  port :ex6_ra_entry_d => [:ex6_ra_entry_latch, :din]
  port [:ex6_ra_entry_latch, :scout] => :ex6_ra_entry_latch_scout
  port [:ex6_ra_entry_latch, :dout] => :ex6_ra_entry_latch_dout

  instance :ex6_state_latch, TriRlmregP14
  port :vdd => [:ex6_state_latch, :vd]
  port :gnd => [:ex6_state_latch, :gd]
  port :clk => [:ex6_state_latch, :clk]
  port :rst => [:ex6_state_latch, :rst]
  port :ex5_stg_act_q => [:ex6_state_latch, :act]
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
  port :ex5_stg_act_q => [:ex6_pid_latch, :act]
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
  port [:ex6_pid_latch, :dout] => :ex6_pid_q

  instance :ex6_extclass_latch, TriRlmregP13
  port :vdd => [:ex6_extclass_latch, :vd]
  port :gnd => [:ex6_extclass_latch, :gd]
  port :clk => [:ex6_extclass_latch, :clk]
  port :rst => [:ex6_extclass_latch, :rst]
  port :ex5_stg_act_q => [:ex6_extclass_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_extclass_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_extclass_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_extclass_latch, :d_mode]
  port :pc_sg_0 => [:ex6_extclass_latch, :sg]
  port :ex6_extclass_latch_delay_lclkr => [:ex6_extclass_latch, :delay_lclkr]
  port :ex6_extclass_latch_mpw1_b => [:ex6_extclass_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_extclass_latch, :mpw2_b]
  port :ex6_extclass_latch_scin => [:ex6_extclass_latch, :scin]
  port :ex6_extclass_d => [:ex6_extclass_latch, :din]
  port [:ex6_extclass_latch, :scout] => :ex6_extclass_latch_scout
  port [:ex6_extclass_latch, :dout] => :ex6_extclass_latch_dout

  instance :ex6_tlbsel_latch, TriRlmregP13
  port :vdd => [:ex6_tlbsel_latch, :vd]
  port :gnd => [:ex6_tlbsel_latch, :gd]
  port :clk => [:ex6_tlbsel_latch, :clk]
  port :rst => [:ex6_tlbsel_latch, :rst]
  port :ex5_stg_act_q => [:ex6_tlbsel_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_tlbsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_tlbsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_tlbsel_latch, :d_mode]
  port :pc_sg_0 => [:ex6_tlbsel_latch, :sg]
  port :ex6_tlbsel_latch_delay_lclkr => [:ex6_tlbsel_latch, :delay_lclkr]
  port :ex6_tlbsel_latch_mpw1_b => [:ex6_tlbsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_tlbsel_latch, :mpw2_b]
  port :ex6_tlbsel_latch_scin => [:ex6_tlbsel_latch, :scin]
  port :ex6_tlbsel_d => [:ex6_tlbsel_latch, :din]
  port [:ex6_tlbsel_latch, :scout] => :ex6_tlbsel_latch_scout
  port [:ex6_tlbsel_latch, :dout] => :ex6_tlbsel_latch_dout

  instance :ex6_data_in_latch, TriRlmregP
  port :vdd => [:ex6_data_in_latch, :vd]
  port :gnd => [:ex6_data_in_latch, :gd]
  port :clk => [:ex6_data_in_latch, :clk]
  port :rst => [:ex6_data_in_latch, :rst]
  port :ex5_stg_act_q => [:ex6_data_in_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_data_in_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_data_in_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_data_in_latch, :d_mode]
  port :pc_sg_0 => [:ex6_data_in_latch, :sg]
  port :ex6_data_in_latch_delay_lclkr => [:ex6_data_in_latch, :delay_lclkr]
  port :ex6_data_in_latch_mpw1_b => [:ex6_data_in_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_data_in_latch, :mpw2_b]
  port :ex6_data_in_latch_scin => [:ex6_data_in_latch, :scin]
  port :ex6_data_in_d => [:ex6_data_in_latch, :din]
  port [:ex6_data_in_latch, :scout] => :ex6_data_in_latch_scout
  port [:ex6_data_in_latch, :dout] => :ex6_data_in_latch_dout

  instance :ex7_valid_latch, TriRlmregP29
  port :vdd => [:ex7_valid_latch, :vd]
  port :gnd => [:ex7_valid_latch, :gd]
  port :clk => [:ex7_valid_latch, :clk]
  port :rst => [:ex7_valid_latch, :rst]
  port :tiup => [:ex7_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex7_valid_latch, :sg]
  port :ex7_valid_latch_delay_lclkr => [:ex7_valid_latch, :delay_lclkr]
  port :ex7_valid_latch_mpw1_b => [:ex7_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_valid_latch, :mpw2_b]
  port :ex7_valid_latch_scin => [:ex7_valid_latch, :scin]
  port :ex7_valid_d => [:ex7_valid_latch, :din]
  port [:ex7_valid_latch, :scout] => :ex7_valid_latch_scout
  port [:ex7_valid_latch, :dout] => :ex7_valid_latch_dout

  instance :ex7_ttype_latch, TriRlmregP22
  port :vdd => [:ex7_ttype_latch, :vd]
  port :gnd => [:ex7_ttype_latch, :gd]
  port :clk => [:ex7_ttype_latch, :clk]
  port :rst => [:ex7_ttype_latch, :rst]
  port :tiup => [:ex7_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex7_ttype_latch, :sg]
  port :ex7_ttype_latch_delay_lclkr => [:ex7_ttype_latch, :delay_lclkr]
  port :ex7_ttype_latch_mpw1_b => [:ex7_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_ttype_latch, :mpw2_b]
  port :ex7_ttype_latch_scin => [:ex7_ttype_latch, :scin]
  port :ex7_ttype_d => [:ex7_ttype_latch, :din]
  port [:ex7_ttype_latch, :scout] => :ex7_ttype_latch_scout
  port [:ex7_ttype_latch, :dout] => :ex7_ttype_latch_dout

  instance :ex7_tlbsel_latch, TriRlmregP13
  port :vdd => [:ex7_tlbsel_latch, :vd]
  port :gnd => [:ex7_tlbsel_latch, :gd]
  port :clk => [:ex7_tlbsel_latch, :clk]
  port :rst => [:ex7_tlbsel_latch, :rst]
  port :ex6_stg_act_q => [:ex7_tlbsel_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_tlbsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_tlbsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_tlbsel_latch, :d_mode]
  port :pc_sg_0 => [:ex7_tlbsel_latch, :sg]
  port :ex7_tlbsel_latch_delay_lclkr => [:ex7_tlbsel_latch, :delay_lclkr]
  port :ex7_tlbsel_latch_mpw1_b => [:ex7_tlbsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_tlbsel_latch, :mpw2_b]
  port :ex7_tlbsel_latch_scin => [:ex7_tlbsel_latch, :scin]
  port :ex7_tlbsel_d => [:ex7_tlbsel_latch, :din]
  port [:ex7_tlbsel_latch, :scout] => :ex7_tlbsel_latch_scout
  port [:ex7_tlbsel_latch, :dout] => :ex7_tlbsel_latch_dout

  instance :iu1_flush_enab_latch, TriRlmlatchP
  port :vdd => [:iu1_flush_enab_latch, :vd]
  port :gnd => [:iu1_flush_enab_latch, :gd]
  port :clk => [:iu1_flush_enab_latch, :clk]
  port :rst => [:iu1_flush_enab_latch, :rst]
  port :tiup => [:iu1_flush_enab_latch, :act]
  port :pc_func_slp_sl_force => [:iu1_flush_enab_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu1_flush_enab_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu1_flush_enab_latch, :d_mode]
  port :pc_sg_0 => [:iu1_flush_enab_latch, :sg]
  port :iu1_flush_enab_latch_delay_lclkr => [:iu1_flush_enab_latch, :delay_lclkr]
  port :iu1_flush_enab_latch_mpw1_b => [:iu1_flush_enab_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu1_flush_enab_latch, :mpw2_b]
  port :iu1_flush_enab_latch_scin => [:iu1_flush_enab_latch, :scin]
  port :iu1_flush_enab_d => [:iu1_flush_enab_latch, :din]
  port [:iu1_flush_enab_latch, :scout] => :iu1_flush_enab_latch_scout
  port [:iu1_flush_enab_latch, :dout] => :iu1_flush_enab_q

  instance :iu2_n_flush_req_latch, TriRlmregP29
  port :vdd => [:iu2_n_flush_req_latch, :vd]
  port :gnd => [:iu2_n_flush_req_latch, :gd]
  port :clk => [:iu2_n_flush_req_latch, :clk]
  port :rst => [:iu2_n_flush_req_latch, :rst]
  port :iu1_or_iu2_grffence_act => [:iu2_n_flush_req_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_n_flush_req_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_n_flush_req_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_n_flush_req_latch, :d_mode]
  port :pc_sg_0 => [:iu2_n_flush_req_latch, :sg]
  port :iu2_n_flush_req_latch_delay_lclkr => [:iu2_n_flush_req_latch, :delay_lclkr]
  port :iu2_n_flush_req_latch_mpw1_b => [:iu2_n_flush_req_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_n_flush_req_latch, :mpw2_b]
  port :iu2_n_flush_req_latch_scin => [:iu2_n_flush_req_latch, :scin]
  port :iu2_n_flush_req_d => [:iu2_n_flush_req_latch, :din]
  port [:iu2_n_flush_req_latch, :scout] => :iu2_n_flush_req_latch_scout
  port [:iu2_n_flush_req_latch, :dout] => :iu2_n_flush_req_latch_dout

  instance :hold_req_latch, TriRlmregP133
  port :vdd => [:hold_req_latch, :vd]
  port :gnd => [:hold_req_latch, :gd]
  port :clk => [:hold_req_latch, :clk]
  port :rst => [:hold_req_latch, :rst]
  port :not_grffence_act => [:hold_req_latch, :act]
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
  port [:hold_req_latch, :dout] => :hold_req_latch_dout

  instance :tlb_miss_latch, TriRlmregP29
  port :vdd => [:tlb_miss_latch, :vd]
  port :gnd => [:tlb_miss_latch, :gd]
  port :clk => [:tlb_miss_latch, :clk]
  port :rst => [:tlb_miss_latch, :rst]
  port :tiup => [:tlb_miss_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_miss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_miss_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_miss_latch, :d_mode]
  port :pc_sg_0 => [:tlb_miss_latch, :sg]
  port :tlb_miss_latch_delay_lclkr => [:tlb_miss_latch, :delay_lclkr]
  port :tlb_miss_latch_mpw1_b => [:tlb_miss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_miss_latch, :mpw2_b]
  port :tlb_miss_latch_scin => [:tlb_miss_latch, :scin]
  port :tlb_miss_d => [:tlb_miss_latch, :din]
  port [:tlb_miss_latch, :scout] => :tlb_miss_latch_scout
  port [:tlb_miss_latch, :dout] => :tlb_miss_latch_dout

  instance :tlb_flushed_latch, TriRlmregP29
  port :vdd => [:tlb_flushed_latch, :vd]
  port :gnd => [:tlb_flushed_latch, :gd]
  port :clk => [:tlb_flushed_latch, :clk]
  port :rst => [:tlb_flushed_latch, :rst]
  port :tiup => [:tlb_flushed_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_flushed_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_flushed_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_flushed_latch, :d_mode]
  port :pc_sg_0 => [:tlb_flushed_latch, :sg]
  port :tlb_flushed_latch_delay_lclkr => [:tlb_flushed_latch, :delay_lclkr]
  port :tlb_flushed_latch_mpw1_b => [:tlb_flushed_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_flushed_latch, :mpw2_b]
  port :tlb_flushed_latch_scin => [:tlb_flushed_latch, :scin]
  port :tlb_flushed_d => [:tlb_flushed_latch, :din]
  port [:tlb_flushed_latch, :scout] => :tlb_flushed_latch_scout
  port [:tlb_flushed_latch, :dout] => :tlb_flushed_latch_dout

  instance :tlb_req_inprogress_latch, TriRlmregP29
  port :vdd => [:tlb_req_inprogress_latch, :vd]
  port :gnd => [:tlb_req_inprogress_latch, :gd]
  port :clk => [:tlb_req_inprogress_latch, :clk]
  port :rst => [:tlb_req_inprogress_latch, :rst]
  port :tiup => [:tlb_req_inprogress_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_req_inprogress_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_req_inprogress_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_req_inprogress_latch, :d_mode]
  port :pc_sg_0 => [:tlb_req_inprogress_latch, :sg]
  port :tlb_req_inprogress_latch_delay_lclkr => [:tlb_req_inprogress_latch, :delay_lclkr]
  port :tlb_req_inprogress_latch_mpw1_b => [:tlb_req_inprogress_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_req_inprogress_latch, :mpw2_b]
  port :tlb_req_inprogress_latch_scin => [:tlb_req_inprogress_latch, :scin]
  port :tlb_req_inprogress_d => [:tlb_req_inprogress_latch, :din]
  port [:tlb_req_inprogress_latch, :scout] => :tlb_req_inprogress_latch_scout
  port [:tlb_req_inprogress_latch, :dout] => :tlb_req_inprogress_latch_dout

  instance :iu1_valid_latch, TriRlmregP29
  port :vdd => [:iu1_valid_latch, :vd]
  port :gnd => [:iu1_valid_latch, :gd]
  port :clk => [:iu1_valid_latch, :clk]
  port :rst => [:iu1_valid_latch, :rst]
  port :tiup => [:iu1_valid_latch, :act]
  port :pc_func_slp_sl_force => [:iu1_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu1_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu1_valid_latch, :d_mode]
  port :pc_sg_0 => [:iu1_valid_latch, :sg]
  port :iu1_valid_latch_delay_lclkr => [:iu1_valid_latch, :delay_lclkr]
  port :iu1_valid_latch_mpw1_b => [:iu1_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu1_valid_latch, :mpw2_b]
  port :iu1_valid_latch_scin => [:iu1_valid_latch, :scin]
  port :iu1_valid_d => [:iu1_valid_latch, :din]
  port [:iu1_valid_latch, :scout] => :iu1_valid_latch_scout
  port [:iu1_valid_latch, :dout] => :iu1_valid_latch_dout

  instance :iu1_state_latch, TriRlmregP14
  port :vdd => [:iu1_state_latch, :vd]
  port :gnd => [:iu1_state_latch, :gd]
  port :clk => [:iu1_state_latch, :clk]
  port :rst => [:iu1_state_latch, :rst]
  port :tiup => [:iu1_state_latch, :act]
  port :pc_func_slp_sl_force => [:iu1_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu1_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu1_state_latch, :d_mode]
  port :pc_sg_0 => [:iu1_state_latch, :sg]
  port :iu1_state_latch_delay_lclkr => [:iu1_state_latch, :delay_lclkr]
  port :iu1_state_latch_mpw1_b => [:iu1_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu1_state_latch, :mpw2_b]
  port :iu1_state_latch_scin => [:iu1_state_latch, :scin]
  port :iu1_state_d => [:iu1_state_latch, :din]
  port [:iu1_state_latch, :scout] => :iu1_state_latch_scout
  port [:iu1_state_latch, :dout] => :iu1_state_latch_dout

  instance :iu1_pid_latch, TriRlmregP54
  port :vdd => [:iu1_pid_latch, :vd]
  port :gnd => [:iu1_pid_latch, :gd]
  port :clk => [:iu1_pid_latch, :clk]
  port :rst => [:iu1_pid_latch, :rst]
  port :tiup => [:iu1_pid_latch, :act]
  port :pc_func_slp_sl_force => [:iu1_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu1_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu1_pid_latch, :d_mode]
  port :pc_sg_0 => [:iu1_pid_latch, :sg]
  port :iu1_pid_latch_delay_lclkr => [:iu1_pid_latch, :delay_lclkr]
  port :iu1_pid_latch_mpw1_b => [:iu1_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu1_pid_latch, :mpw2_b]
  port :iu1_pid_latch_scin => [:iu1_pid_latch, :scin]
  port :iu1_pid_d => [:iu1_pid_latch, :din]
  port [:iu1_pid_latch, :scout] => :iu1_pid_latch_scout
  port [:iu1_pid_latch, :dout] => :iu1_pid_q

  instance :iu1_nonspec_latch, TriRlmlatchP
  port :vdd => [:iu1_nonspec_latch, :vd]
  port :gnd => [:iu1_nonspec_latch, :gd]
  port :clk => [:iu1_nonspec_latch, :clk]
  port :rst => [:iu1_nonspec_latch, :rst]
  port :tiup => [:iu1_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:iu1_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu1_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu1_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:iu1_nonspec_latch, :sg]
  port :iu1_nonspec_latch_delay_lclkr => [:iu1_nonspec_latch, :delay_lclkr]
  port :iu1_nonspec_latch_mpw1_b => [:iu1_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu1_nonspec_latch, :mpw2_b]
  port :iu1_nonspec_latch_scin => [:iu1_nonspec_latch, :scin]
  port :iu1_nonspec_d => [:iu1_nonspec_latch, :din]
  port [:iu1_nonspec_latch, :scout] => :iu1_nonspec_latch_scout
  port [:iu1_nonspec_latch, :dout] => :iu1_nonspec_q

  instance :iu1_prefetch_latch, TriRlmlatchP
  port :vdd => [:iu1_prefetch_latch, :vd]
  port :gnd => [:iu1_prefetch_latch, :gd]
  port :clk => [:iu1_prefetch_latch, :clk]
  port :rst => [:iu1_prefetch_latch, :rst]
  port :tiup => [:iu1_prefetch_latch, :act]
  port :pc_func_slp_sl_force => [:iu1_prefetch_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu1_prefetch_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu1_prefetch_latch, :d_mode]
  port :pc_sg_0 => [:iu1_prefetch_latch, :sg]
  port :iu1_prefetch_latch_delay_lclkr => [:iu1_prefetch_latch, :delay_lclkr]
  port :iu1_prefetch_latch_mpw1_b => [:iu1_prefetch_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu1_prefetch_latch, :mpw2_b]
  port :iu1_prefetch_latch_scin => [:iu1_prefetch_latch, :scin]
  port :iu1_prefetch_d => [:iu1_prefetch_latch, :din]
  port [:iu1_prefetch_latch, :scout] => :iu1_prefetch_latch_scout
  port [:iu1_prefetch_latch, :dout] => :iu1_prefetch_q

  instance :iu2_valid_latch, TriRlmregP29
  port :vdd => [:iu2_valid_latch, :vd]
  port :gnd => [:iu2_valid_latch, :gd]
  port :clk => [:iu2_valid_latch, :clk]
  port :rst => [:iu2_valid_latch, :rst]
  port :tiup => [:iu2_valid_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_valid_latch, :d_mode]
  port :pc_sg_0 => [:iu2_valid_latch, :sg]
  port :iu2_valid_latch_delay_lclkr => [:iu2_valid_latch, :delay_lclkr]
  port :iu2_valid_latch_mpw1_b => [:iu2_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_valid_latch, :mpw2_b]
  port :iu2_valid_latch_scin => [:iu2_valid_latch, :scin]
  port :iu2_valid_d => [:iu2_valid_latch, :din]
  port [:iu2_valid_latch, :scout] => :iu2_valid_latch_scout
  port [:iu2_valid_latch, :dout] => :iu2_valid_latch_dout

  instance :iu2_perf_itlb_latch, TriRlmregP29
  port :vdd => [:iu2_perf_itlb_latch, :vd]
  port :gnd => [:iu2_perf_itlb_latch, :gd]
  port :clk => [:iu2_perf_itlb_latch, :clk]
  port :rst => [:iu2_perf_itlb_latch, :rst]
  port :tiup => [:iu2_perf_itlb_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_perf_itlb_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_perf_itlb_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_perf_itlb_latch, :d_mode]
  port :pc_sg_0 => [:iu2_perf_itlb_latch, :sg]
  port :iu2_perf_itlb_latch_delay_lclkr => [:iu2_perf_itlb_latch, :delay_lclkr]
  port :iu2_perf_itlb_latch_mpw1_b => [:iu2_perf_itlb_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_perf_itlb_latch, :mpw2_b]
  port :iu2_perf_itlb_latch_scin => [:iu2_perf_itlb_latch, :scin]
  port :iu2_perf_itlb_d => [:iu2_perf_itlb_latch, :din]
  port [:iu2_perf_itlb_latch, :scout] => :iu2_perf_itlb_latch_scout
  port [:iu2_perf_itlb_latch, :dout] => :iu2_perf_itlb_latch_dout

  instance :iu2_state_latch, TriRlmregP14
  port :vdd => [:iu2_state_latch, :vd]
  port :gnd => [:iu2_state_latch, :gd]
  port :clk => [:iu2_state_latch, :clk]
  port :rst => [:iu2_state_latch, :rst]
  port :iu1_stg_act_q => [:iu2_state_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_state_latch, :d_mode]
  port :pc_sg_0 => [:iu2_state_latch, :sg]
  port :iu2_state_latch_delay_lclkr => [:iu2_state_latch, :delay_lclkr]
  port :iu2_state_latch_mpw1_b => [:iu2_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_state_latch, :mpw2_b]
  port :iu2_state_latch_scin => [:iu2_state_latch, :scin]
  port :iu2_state_d => [:iu2_state_latch, :din]
  port [:iu2_state_latch, :scout] => :iu2_state_latch_scout
  port [:iu2_state_latch, :dout] => :iu2_state_latch_dout

  instance :iu2_pid_latch, TriRlmregP54
  port :vdd => [:iu2_pid_latch, :vd]
  port :gnd => [:iu2_pid_latch, :gd]
  port :clk => [:iu2_pid_latch, :clk]
  port :rst => [:iu2_pid_latch, :rst]
  port :iu1_stg_act_q => [:iu2_pid_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_pid_latch, :d_mode]
  port :pc_sg_0 => [:iu2_pid_latch, :sg]
  port :iu2_pid_latch_delay_lclkr => [:iu2_pid_latch, :delay_lclkr]
  port :iu2_pid_latch_mpw1_b => [:iu2_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_pid_latch, :mpw2_b]
  port :iu2_pid_latch_scin => [:iu2_pid_latch, :scin]
  port :iu2_pid_d => [:iu2_pid_latch, :din]
  port [:iu2_pid_latch, :scout] => :iu2_pid_latch_scout
  port [:iu2_pid_latch, :dout] => :iu2_pid_q

  instance :iu2_nonspec_latch, TriRlmlatchP
  port :vdd => [:iu2_nonspec_latch, :vd]
  port :gnd => [:iu2_nonspec_latch, :gd]
  port :clk => [:iu2_nonspec_latch, :clk]
  port :rst => [:iu2_nonspec_latch, :rst]
  port :tiup => [:iu2_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:iu2_nonspec_latch, :sg]
  port :iu2_nonspec_latch_delay_lclkr => [:iu2_nonspec_latch, :delay_lclkr]
  port :iu2_nonspec_latch_mpw1_b => [:iu2_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_nonspec_latch, :mpw2_b]
  port :iu2_nonspec_latch_scin => [:iu2_nonspec_latch, :scin]
  port :iu2_nonspec_d => [:iu2_nonspec_latch, :din]
  port [:iu2_nonspec_latch, :scout] => :iu2_nonspec_latch_scout
  port [:iu2_nonspec_latch, :dout] => :iu2_nonspec_q

  instance :iu2_prefetch_latch, TriRlmlatchP
  port :vdd => [:iu2_prefetch_latch, :vd]
  port :gnd => [:iu2_prefetch_latch, :gd]
  port :clk => [:iu2_prefetch_latch, :clk]
  port :rst => [:iu2_prefetch_latch, :rst]
  port :tiup => [:iu2_prefetch_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_prefetch_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_prefetch_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_prefetch_latch, :d_mode]
  port :pc_sg_0 => [:iu2_prefetch_latch, :sg]
  port :iu2_prefetch_latch_delay_lclkr => [:iu2_prefetch_latch, :delay_lclkr]
  port :iu2_prefetch_latch_mpw1_b => [:iu2_prefetch_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_prefetch_latch, :mpw2_b]
  port :iu2_prefetch_latch_scin => [:iu2_prefetch_latch, :scin]
  port :iu2_prefetch_d => [:iu2_prefetch_latch, :din]
  port [:iu2_prefetch_latch, :scout] => :iu2_prefetch_latch_scout
  port [:iu2_prefetch_latch, :dout] => :iu2_prefetch_q

  instance :iu2_miss_latch, TriRlmregP13
  port :vdd => [:iu2_miss_latch, :vd]
  port :gnd => [:iu2_miss_latch, :gd]
  port :clk => [:iu2_miss_latch, :clk]
  port :rst => [:iu2_miss_latch, :rst]
  port :iu1_or_iu2_grffence_act => [:iu2_miss_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_miss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_miss_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_miss_latch, :d_mode]
  port :pc_sg_0 => [:iu2_miss_latch, :sg]
  port :iu2_miss_latch_delay_lclkr => [:iu2_miss_latch, :delay_lclkr]
  port :iu2_miss_latch_mpw1_b => [:iu2_miss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_miss_latch, :mpw2_b]
  port :iu2_miss_latch_scin => [:iu2_miss_latch, :scin]
  port :iu2_miss_d => [:iu2_miss_latch, :din]
  port [:iu2_miss_latch, :scout] => :iu2_miss_latch_scout
  port [:iu2_miss_latch, :dout] => :iu2_miss_q

  instance :iu2_multihit_latch, TriRlmregP13
  port :vdd => [:iu2_multihit_latch, :vd]
  port :gnd => [:iu2_multihit_latch, :gd]
  port :clk => [:iu2_multihit_latch, :clk]
  port :rst => [:iu2_multihit_latch, :rst]
  port :iu1_or_iu2_grffence_act => [:iu2_multihit_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_multihit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_multihit_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_multihit_latch, :d_mode]
  port :pc_sg_0 => [:iu2_multihit_latch, :sg]
  port :iu2_multihit_latch_delay_lclkr => [:iu2_multihit_latch, :delay_lclkr]
  port :iu2_multihit_latch_mpw1_b => [:iu2_multihit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_multihit_latch, :mpw2_b]
  port :iu2_multihit_latch_scin => [:iu2_multihit_latch, :scin]
  port :iu2_multihit_d => [:iu2_multihit_latch, :din]
  port [:iu2_multihit_latch, :scout] => :iu2_multihit_latch_scout
  port [:iu2_multihit_latch, :dout] => :iu2_multihit_q

  instance :iu2_parerr_latch, TriRlmregP13
  port :vdd => [:iu2_parerr_latch, :vd]
  port :gnd => [:iu2_parerr_latch, :gd]
  port :clk => [:iu2_parerr_latch, :clk]
  port :rst => [:iu2_parerr_latch, :rst]
  port :iu1_or_iu2_grffence_act => [:iu2_parerr_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_parerr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_parerr_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_parerr_latch, :d_mode]
  port :pc_sg_0 => [:iu2_parerr_latch, :sg]
  port :iu2_parerr_latch_delay_lclkr => [:iu2_parerr_latch, :delay_lclkr]
  port :iu2_parerr_latch_mpw1_b => [:iu2_parerr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_parerr_latch, :mpw2_b]
  port :iu2_parerr_latch_scin => [:iu2_parerr_latch, :scin]
  port :iu2_parerr_d => [:iu2_parerr_latch, :din]
  port [:iu2_parerr_latch, :scout] => :iu2_parerr_latch_scout
  port [:iu2_parerr_latch, :dout] => :iu2_parerr_q

  instance :iu2_isi_latch, TriRlmregP3
  port :vdd => [:iu2_isi_latch, :vd]
  port :gnd => [:iu2_isi_latch, :gd]
  port :clk => [:iu2_isi_latch, :clk]
  port :rst => [:iu2_isi_latch, :rst]
  port :not_grffence_act => [:iu2_isi_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_isi_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_isi_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_isi_latch, :d_mode]
  port :pc_sg_0 => [:iu2_isi_latch, :sg]
  port :iu2_isi_latch_delay_lclkr => [:iu2_isi_latch, :delay_lclkr]
  port :iu2_isi_latch_mpw1_b => [:iu2_isi_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_isi_latch, :mpw2_b]
  port :iu2_isi_latch_scin => [:iu2_isi_latch, :scin]
  port :iu2_isi_d => [:iu2_isi_latch, :din]
  port [:iu2_isi_latch, :scout] => :iu2_isi_latch_scout
  port [:iu2_isi_latch, :dout] => :iu2_isi_q

  instance :iu2_tlbreq_latch, TriRlmlatchP
  port :vdd => [:iu2_tlbreq_latch, :vd]
  port :gnd => [:iu2_tlbreq_latch, :gd]
  port :clk => [:iu2_tlbreq_latch, :clk]
  port :rst => [:iu2_tlbreq_latch, :rst]
  port :notlb_grffence_act => [:iu2_tlbreq_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_tlbreq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_tlbreq_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_tlbreq_latch, :d_mode]
  port :pc_sg_0 => [:iu2_tlbreq_latch, :sg]
  port :iu2_tlbreq_latch_delay_lclkr => [:iu2_tlbreq_latch, :delay_lclkr]
  port :iu2_tlbreq_latch_mpw1_b => [:iu2_tlbreq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_tlbreq_latch, :mpw2_b]
  port :iu2_tlbreq_latch_scin => [:iu2_tlbreq_latch, :scin]
  port :iu2_tlbreq_d => [:iu2_tlbreq_latch, :din]
  port [:iu2_tlbreq_latch, :scout] => :iu2_tlbreq_latch_scout
  port [:iu2_tlbreq_latch, :dout] => :iu2_tlbreq_q

  instance :iu2_multihit_b_pt_latch, TriRlmregP47
  port :vdd => [:iu2_multihit_b_pt_latch, :vd]
  port :gnd => [:iu2_multihit_b_pt_latch, :gd]
  port :clk => [:iu2_multihit_b_pt_latch, :clk]
  port :rst => [:iu2_multihit_b_pt_latch, :rst]
  port :iu1_grffence_act => [:iu2_multihit_b_pt_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_multihit_b_pt_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_multihit_b_pt_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_multihit_b_pt_latch, :d_mode]
  port :pc_sg_0 => [:iu2_multihit_b_pt_latch, :sg]
  port :iu2_multihit_b_pt_latch_delay_lclkr => [:iu2_multihit_b_pt_latch, :delay_lclkr]
  port :iu2_multihit_b_pt_latch_mpw1_b => [:iu2_multihit_b_pt_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_multihit_b_pt_latch, :mpw2_b]
  port :iu2_multihit_b_pt_latch_scin => [:iu2_multihit_b_pt_latch, :scin]
  port :iu2_multihit_b_pt_d => [:iu2_multihit_b_pt_latch, :din]
  port [:iu2_multihit_b_pt_latch, :scout] => :iu2_multihit_b_pt_latch_scout
  port [:iu2_multihit_b_pt_latch, :dout] => :iu2_multihit_b_pt_q

  instance :iu2_first_hit_entry_pt_latch, TriRlmregP159
  port :vdd => [:iu2_first_hit_entry_pt_latch, :vd]
  port :gnd => [:iu2_first_hit_entry_pt_latch, :gd]
  port :clk => [:iu2_first_hit_entry_pt_latch, :clk]
  port :rst => [:iu2_first_hit_entry_pt_latch, :rst]
  port :iu1_grffence_act => [:iu2_first_hit_entry_pt_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_first_hit_entry_pt_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_first_hit_entry_pt_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_first_hit_entry_pt_latch, :d_mode]
  port :pc_sg_0 => [:iu2_first_hit_entry_pt_latch, :sg]
  port :iu2_first_hit_entry_pt_latch_delay_lclkr => [:iu2_first_hit_entry_pt_latch, :delay_lclkr]
  port :iu2_first_hit_entry_pt_latch_mpw1_b => [:iu2_first_hit_entry_pt_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_first_hit_entry_pt_latch, :mpw2_b]
  port :iu2_first_hit_entry_pt_latch_scin => [:iu2_first_hit_entry_pt_latch, :scin]
  port :iu2_first_hit_entry_pt_d => [:iu2_first_hit_entry_pt_latch, :din]
  port [:iu2_first_hit_entry_pt_latch, :scout] => :iu2_first_hit_entry_pt_latch_scout
  port [:iu2_first_hit_entry_pt_latch, :dout] => :iu2_first_hit_entry_pt_q

  instance :iu2_cam_cmp_data_latch, TriRlmregP97
  port :vdd => [:iu2_cam_cmp_data_latch, :vd]
  port :gnd => [:iu2_cam_cmp_data_latch, :gd]
  port :clk => [:iu2_cam_cmp_data_latch, :clk]
  port :rst => [:iu2_cam_cmp_data_latch, :rst]
  port :iu1_cmp_data_act => [:iu2_cam_cmp_data_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_cam_cmp_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_cam_cmp_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_cam_cmp_data_latch, :d_mode]
  port :pc_sg_0 => [:iu2_cam_cmp_data_latch, :sg]
  port :iu2_cam_cmp_data_latch_delay_lclkr => [:iu2_cam_cmp_data_latch, :delay_lclkr]
  port :iu2_cam_cmp_data_latch_mpw1_b => [:iu2_cam_cmp_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_cam_cmp_data_latch, :mpw2_b]
  port :iu2_cam_cmp_data_latch_scin => [:iu2_cam_cmp_data_latch, :scin]
  port :iu2_cam_cmp_data_d => [:iu2_cam_cmp_data_latch, :din]
  port [:iu2_cam_cmp_data_latch, :scout] => :iu2_cam_cmp_data_latch_scout
  port [:iu2_cam_cmp_data_latch, :dout] => :iu2_cam_cmp_data_latch_dout

  instance :iu2_array_cmp_data_latch, TriRlmregP225
  port :vdd => [:iu2_array_cmp_data_latch, :vd]
  port :gnd => [:iu2_array_cmp_data_latch, :gd]
  port :clk => [:iu2_array_cmp_data_latch, :clk]
  port :rst => [:iu2_array_cmp_data_latch, :rst]
  port :iu1_cmp_data_act => [:iu2_array_cmp_data_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_array_cmp_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_array_cmp_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_array_cmp_data_latch, :d_mode]
  port :pc_sg_0 => [:iu2_array_cmp_data_latch, :sg]
  port :iu2_array_cmp_data_latch_delay_lclkr => [:iu2_array_cmp_data_latch, :delay_lclkr]
  port :iu2_array_cmp_data_latch_mpw1_b => [:iu2_array_cmp_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_array_cmp_data_latch, :mpw2_b]
  port :iu2_array_cmp_data_latch_scin => [:iu2_array_cmp_data_latch, :scin]
  port :iu2_array_cmp_data_d => [:iu2_array_cmp_data_latch, :din]
  port [:iu2_array_cmp_data_latch, :scout] => :iu2_array_cmp_data_latch_scout
  port [:iu2_array_cmp_data_latch, :dout] => :iu2_array_cmp_data_latch_dout

  instance :ex4_rd_cam_data_latch, TriRlmregP97
  port :vdd => [:ex4_rd_cam_data_latch, :vd]
  port :gnd => [:ex4_rd_cam_data_latch, :gd]
  port :clk => [:ex4_rd_cam_data_latch, :clk]
  port :rst => [:ex4_rd_cam_data_latch, :rst]
  port :ex3_rd_data_act => [:ex4_rd_cam_data_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_rd_cam_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_rd_cam_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_rd_cam_data_latch, :d_mode]
  port :pc_sg_0 => [:ex4_rd_cam_data_latch, :sg]
  port :ex4_rd_cam_data_latch_delay_lclkr => [:ex4_rd_cam_data_latch, :delay_lclkr]
  port :ex4_rd_cam_data_latch_mpw1_b => [:ex4_rd_cam_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_rd_cam_data_latch, :mpw2_b]
  port :ex4_rd_cam_data_latch_scin => [:ex4_rd_cam_data_latch, :scin]
  port :ex4_rd_cam_data_d => [:ex4_rd_cam_data_latch, :din]
  port [:ex4_rd_cam_data_latch, :scout] => :ex4_rd_cam_data_latch_scout
  port [:ex4_rd_cam_data_latch, :dout] => :ex4_rd_cam_data_latch_dout

  instance :ex4_rd_array_data_latch, TriRlmregP225
  port :vdd => [:ex4_rd_array_data_latch, :vd]
  port :gnd => [:ex4_rd_array_data_latch, :gd]
  port :clk => [:ex4_rd_array_data_latch, :clk]
  port :rst => [:ex4_rd_array_data_latch, :rst]
  port :ex3_rd_data_act => [:ex4_rd_array_data_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_rd_array_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_rd_array_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_rd_array_data_latch, :d_mode]
  port :pc_sg_0 => [:ex4_rd_array_data_latch, :sg]
  port :ex4_rd_array_data_latch_delay_lclkr => [:ex4_rd_array_data_latch, :delay_lclkr]
  port :ex4_rd_array_data_latch_mpw1_b => [:ex4_rd_array_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_rd_array_data_latch, :mpw2_b]
  port :ex4_rd_array_data_latch_scin => [:ex4_rd_array_data_latch, :scin]
  port :ex4_rd_array_data_d => [:ex4_rd_array_data_latch, :din]
  port [:ex4_rd_array_data_latch, :scout] => :ex4_rd_array_data_latch_scout
  port [:ex4_rd_array_data_latch, :dout] => :ex4_rd_array_data_latch_dout

  instance :ex3_parerr_latch, TriRlmregP13
  port :vdd => [:ex3_parerr_latch, :vd]
  port :gnd => [:ex3_parerr_latch, :gd]
  port :clk => [:ex3_parerr_latch, :clk]
  port :rst => [:ex3_parerr_latch, :rst]
  port :not_grffence_act => [:ex3_parerr_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_parerr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_parerr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_parerr_latch, :d_mode]
  port :pc_sg_0 => [:ex3_parerr_latch, :sg]
  port :ex3_parerr_latch_delay_lclkr => [:ex3_parerr_latch, :delay_lclkr]
  port :ex3_parerr_latch_mpw1_b => [:ex3_parerr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_parerr_latch, :mpw2_b]
  port :ex3_parerr_latch_scin => [:ex3_parerr_latch, :scin]
  port :ex3_parerr_d => [:ex3_parerr_latch, :din]
  port [:ex3_parerr_latch, :scout] => :ex3_parerr_latch_scout
  port [:ex3_parerr_latch, :dout] => :ex3_parerr_q

  instance :ex4_parerr_latch, TriRlmregP14
  port :vdd => [:ex4_parerr_latch, :vd]
  port :gnd => [:ex4_parerr_latch, :gd]
  port :clk => [:ex4_parerr_latch, :clk]
  port :rst => [:ex4_parerr_latch, :rst]
  port :tiup => [:ex4_parerr_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_parerr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_parerr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_parerr_latch, :d_mode]
  port :pc_sg_0 => [:ex4_parerr_latch, :sg]
  port :ex4_parerr_latch_delay_lclkr => [:ex4_parerr_latch, :delay_lclkr]
  port :ex4_parerr_latch_mpw1_b => [:ex4_parerr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_parerr_latch, :mpw2_b]
  port :ex4_parerr_latch_scin => [:ex4_parerr_latch, :scin]
  port :ex4_parerr_d => [:ex4_parerr_latch, :din]
  port [:ex4_parerr_latch, :scout] => :ex4_parerr_latch_scout
  port [:ex4_parerr_latch, :dout] => :ex4_parerr_q

  instance :ex4_ieen_latch, TriRlmregP19
  port :vdd => [:ex4_ieen_latch, :vd]
  port :gnd => [:ex4_ieen_latch, :gd]
  port :clk => [:ex4_ieen_latch, :clk]
  port :rst => [:ex4_ieen_latch, :rst]
  port :tiup => [:ex4_ieen_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_ieen_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_ieen_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_ieen_latch, :d_mode]
  port :pc_sg_0 => [:ex4_ieen_latch, :sg]
  port :ex4_ieen_latch_delay_lclkr => [:ex4_ieen_latch, :delay_lclkr]
  port :ex4_ieen_latch_mpw1_b => [:ex4_ieen_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_ieen_latch, :mpw2_b]
  port :ex4_ieen_latch_scin => [:ex4_ieen_latch, :scin]
  port :ex4_ieen_d => [:ex4_ieen_latch, :din]
  port [:ex4_ieen_latch, :scout] => :ex4_ieen_latch_scout
  port [:ex4_ieen_latch, :dout] => :ex4_ieen_latch_dout

  instance :ex5_ieen_latch, TriRlmregP19
  port :vdd => [:ex5_ieen_latch, :vd]
  port :gnd => [:ex5_ieen_latch, :gd]
  port :clk => [:ex5_ieen_latch, :clk]
  port :rst => [:ex5_ieen_latch, :rst]
  port :tiup => [:ex5_ieen_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_ieen_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_ieen_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_ieen_latch, :d_mode]
  port :pc_sg_0 => [:ex5_ieen_latch, :sg]
  port :ex5_ieen_latch_delay_lclkr => [:ex5_ieen_latch, :delay_lclkr]
  port :ex5_ieen_latch_mpw1_b => [:ex5_ieen_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_ieen_latch, :mpw2_b]
  port :ex5_ieen_latch_scin => [:ex5_ieen_latch, :scin]
  port :ex5_ieen_d => [:ex5_ieen_latch, :din]
  port [:ex5_ieen_latch, :scout] => :ex5_ieen_latch_scout
  port [:ex5_ieen_latch, :dout] => :ex5_ieen_latch_dout

  instance :ex6_ieen_latch, TriRlmregP19
  port :vdd => [:ex6_ieen_latch, :vd]
  port :gnd => [:ex6_ieen_latch, :gd]
  port :clk => [:ex6_ieen_latch, :clk]
  port :rst => [:ex6_ieen_latch, :rst]
  port :tiup => [:ex6_ieen_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_ieen_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_ieen_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_ieen_latch, :d_mode]
  port :pc_sg_0 => [:ex6_ieen_latch, :sg]
  port :ex6_ieen_latch_delay_lclkr => [:ex6_ieen_latch, :delay_lclkr]
  port :ex6_ieen_latch_mpw1_b => [:ex6_ieen_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_ieen_latch, :mpw2_b]
  port :ex6_ieen_latch_scin => [:ex6_ieen_latch, :scin]
  port :ex6_ieen_d => [:ex6_ieen_latch, :din]
  port [:ex6_ieen_latch, :scout] => :ex6_ieen_latch_scout
  port [:ex6_ieen_latch, :dout] => :ex6_ieen_latch_dout

  instance :mmucr1_latch, TriRlmregP17
  port :vdd => [:mmucr1_latch, :vd]
  port :gnd => [:mmucr1_latch, :gd]
  port :clk => [:mmucr1_latch, :clk]
  port :rst => [:mmucr1_latch, :rst]
  port :tiup => [:mmucr1_latch, :act]
  port :pc_func_slp_sl_force => [:mmucr1_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mmucr1_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr1_latch, :d_mode]
  port :pc_sg_0 => [:mmucr1_latch, :sg]
  port :mmucr1_latch_delay_lclkr => [:mmucr1_latch, :delay_lclkr]
  port :mmucr1_latch_mpw1_b => [:mmucr1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr1_latch, :mpw2_b]
  port :mmucr1_latch_scin => [:mmucr1_latch, :scin]
  port :mmucr1_d => [:mmucr1_latch, :din]
  port [:mmucr1_latch, :scout] => :mmucr1_latch_scout
  port [:mmucr1_latch, :dout] => :mmucr1_q

  instance :xhdl4_rpn_holdreg_0_rpn_holdreg_latch, TriRlmregP
  port :vdd => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :vd]
  port :gnd => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :gd]
  port :clk => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :clk]
  port :rst => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :rst]
  port :ex6_stg_act_q => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :act]
  port :pc_func_slp_sl_force => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :thold_b]
  port :lcb_d_mode_dc => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :d_mode]
  port :pc_sg_0 => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :sg]
  port :xhdl4_rpn_holdreg_0_rpn_holdreg_latch_delay_lclkr => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :delay_lclkr]
  port :xhdl4_rpn_holdreg_0_rpn_holdreg_latch_mpw1_b => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :mpw2_b]
  port :xhdl4_rpn_holdreg_0_rpn_holdreg_latch_scin => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :scin]
  port :rpn_holdreg_d => [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :din]
  port [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :scout] => :xhdl4_rpn_holdreg_0_rpn_holdreg_latch_scout
  port [:xhdl4_rpn_holdreg_0_rpn_holdreg_latch, :dout] => :xhdl4_rpn_holdreg_0_rpn_holdreg_latch_dout

  instance :entry_valid_latch, TriRlmregP47
  port :vdd => [:entry_valid_latch, :vd]
  port :gnd => [:entry_valid_latch, :gd]
  port :clk => [:entry_valid_latch, :clk]
  port :rst => [:entry_valid_latch, :rst]
  port :entry_valid_act => [:entry_valid_latch, :act]
  port :pc_func_slp_sl_force => [:entry_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:entry_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:entry_valid_latch, :d_mode]
  port :pc_sg_0 => [:entry_valid_latch, :sg]
  port :entry_valid_latch_delay_lclkr => [:entry_valid_latch, :delay_lclkr]
  port :entry_valid_latch_mpw1_b => [:entry_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:entry_valid_latch, :mpw2_b]
  port :entry_valid_latch_scin => [:entry_valid_latch, :scin]
  port :entry_valid => [:entry_valid_latch, :din]
  port [:entry_valid_latch, :scout] => :entry_valid_latch_scout
  port [:entry_valid_latch, :dout] => :entry_valid_q

  instance :entry_match_latch, TriRlmregP47
  port :vdd => [:entry_match_latch, :vd]
  port :gnd => [:entry_match_latch, :gd]
  port :clk => [:entry_match_latch, :clk]
  port :rst => [:entry_match_latch, :rst]
  port :entry_match_act => [:entry_match_latch, :act]
  port :pc_func_slp_sl_force => [:entry_match_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:entry_match_latch, :thold_b]
  port :lcb_d_mode_dc => [:entry_match_latch, :d_mode]
  port :pc_sg_0 => [:entry_match_latch, :sg]
  port :entry_match_latch_delay_lclkr => [:entry_match_latch, :delay_lclkr]
  port :entry_match_latch_mpw1_b => [:entry_match_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:entry_match_latch, :mpw2_b]
  port :entry_match_latch_scin => [:entry_match_latch, :scin]
  port :entry_match => [:entry_match_latch, :din]
  port [:entry_match_latch, :scout] => :entry_match_latch_scout
  port [:entry_match_latch, :dout] => :entry_match_q

  instance :watermark_latch, TriRlmregP275
  port :vdd => [:watermark_latch, :vd]
  port :gnd => [:watermark_latch, :gd]
  port :clk => [:watermark_latch, :clk]
  port :rst => [:watermark_latch, :rst]
  port :ex6_stg_act_q => [:watermark_latch, :act]
  port :pc_func_slp_sl_force => [:watermark_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:watermark_latch, :thold_b]
  port :lcb_d_mode_dc => [:watermark_latch, :d_mode]
  port :pc_sg_0 => [:watermark_latch, :sg]
  port :watermark_latch_delay_lclkr => [:watermark_latch, :delay_lclkr]
  port :watermark_latch_mpw1_b => [:watermark_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:watermark_latch, :mpw2_b]
  port :watermark_latch_scin => [:watermark_latch, :scin]
  port :watermark_d => [:watermark_latch, :din]
  port [:watermark_latch, :scout] => :watermark_latch_scout
  port [:watermark_latch, :dout] => :watermark_latch_dout

  instance :eptr_latch, TriRlmregP14
  port :vdd => [:eptr_latch, :vd]
  port :gnd => [:eptr_latch, :gd]
  port :clk => [:eptr_latch, :clk]
  port :rst => [:eptr_latch, :rst]
  port :eptr_latch_act => [:eptr_latch, :act]
  port :pc_func_slp_sl_force => [:eptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:eptr_latch, :d_mode]
  port :pc_sg_0 => [:eptr_latch, :sg]
  port :eptr_latch_delay_lclkr => [:eptr_latch, :delay_lclkr]
  port :eptr_latch_mpw1_b => [:eptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eptr_latch, :mpw2_b]
  port :eptr_latch_scin => [:eptr_latch, :scin]
  port :eptr_d => [:eptr_latch, :din]
  port [:eptr_latch, :scout] => :eptr_latch_scout
  port [:eptr_latch, :dout] => :eptr_latch_dout

  instance :lru_latch, TriRlmregP159
  port :vdd => [:lru_latch, :vd]
  port :gnd => [:lru_latch, :gd]
  port :clk => [:lru_latch, :clk]
  port :rst => [:lru_latch, :rst]
  port :lru_update_act => [:lru_latch, :act]
  port :pc_func_slp_sl_force => [:lru_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_latch, :d_mode]
  port :pc_sg_0 => [:lru_latch, :sg]
  port :lru_latch_delay_lclkr => [:lru_latch, :delay_lclkr]
  port :lru_latch_mpw1_b => [:lru_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_latch, :mpw2_b]
  port :lru_latch_scin => [:lru_latch, :scin]
  port :lru_d => [:lru_latch, :din]
  port [:lru_latch, :scout] => :lru_latch_scout
  port [:lru_latch, :dout] => :lru_latch_dout

  instance :lru_update_event_latch, TriRlmregP15
  port :vdd => [:lru_update_event_latch, :vd]
  port :gnd => [:lru_update_event_latch, :gd]
  port :clk => [:lru_update_event_latch, :clk]
  port :rst => [:lru_update_event_latch, :rst]
  port :not_grffence_act => [:lru_update_event_latch, :act]
  port :pc_func_slp_sl_force => [:lru_update_event_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_update_event_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_update_event_latch, :d_mode]
  port :pc_sg_0 => [:lru_update_event_latch, :sg]
  port :lru_update_event_latch_delay_lclkr => [:lru_update_event_latch, :delay_lclkr]
  port :lru_update_event_latch_mpw1_b => [:lru_update_event_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_update_event_latch, :mpw2_b]
  port :lru_update_event_latch_scin => [:lru_update_event_latch, :scin]
  port :lru_update_event_d => [:lru_update_event_latch, :din]
  port [:lru_update_event_latch, :scout] => :lru_update_event_latch_scout
  port [:lru_update_event_latch, :dout] => :lru_update_event_q

  instance :lru_debug_latch, TriRlmregP66
  port :vdd => [:lru_debug_latch, :vd]
  port :gnd => [:lru_debug_latch, :gd]
  port :clk => [:lru_debug_latch, :clk]
  port :rst => [:lru_debug_latch, :rst]
  port :debug_grffence_act => [:lru_debug_latch, :act]
  port :pc_func_slp_sl_force => [:lru_debug_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_debug_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_debug_latch, :d_mode]
  port :pc_sg_0 => [:lru_debug_latch, :sg]
  port :lru_debug_latch_delay_lclkr => [:lru_debug_latch, :delay_lclkr]
  port :lru_debug_latch_mpw1_b => [:lru_debug_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_debug_latch, :mpw2_b]
  port :lru_debug_latch_scin => [:lru_debug_latch, :scin]
  port :lru_debug_d => [:lru_debug_latch, :din]
  port [:lru_debug_latch, :scout] => :lru_debug_latch_scout
  port [:lru_debug_latch, :dout] => :lru_debug_q

  instance :iu_xu_ord_write_done_latch, TriRlmlatchP
  port :vdd => [:iu_xu_ord_write_done_latch, :vd]
  port :gnd => [:iu_xu_ord_write_done_latch, :gd]
  port :clk => [:iu_xu_ord_write_done_latch, :clk]
  port :rst => [:iu_xu_ord_write_done_latch, :rst]
  port :tiup => [:iu_xu_ord_write_done_latch, :act]
  port :pc_func_slp_sl_force => [:iu_xu_ord_write_done_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu_xu_ord_write_done_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_xu_ord_write_done_latch, :d_mode]
  port :pc_sg_0 => [:iu_xu_ord_write_done_latch, :sg]
  port :iu_xu_ord_write_done_latch_delay_lclkr => [:iu_xu_ord_write_done_latch, :delay_lclkr]
  port :iu_xu_ord_write_done_latch_mpw1_b => [:iu_xu_ord_write_done_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_xu_ord_write_done_latch, :mpw2_b]
  port :iu_xu_ord_write_done_latch_scin => [:iu_xu_ord_write_done_latch, :scin]
  port :iu_xu_ord_write_done_d => [:iu_xu_ord_write_done_latch, :din]
  port [:iu_xu_ord_write_done_latch, :scout] => :iu_xu_ord_write_done_latch_scout
  port [:iu_xu_ord_write_done_latch, :dout] => :iu_xu_ord_write_done_q

  instance :iu_xu_ord_read_done_latch, TriRlmlatchP
  port :vdd => [:iu_xu_ord_read_done_latch, :vd]
  port :gnd => [:iu_xu_ord_read_done_latch, :gd]
  port :clk => [:iu_xu_ord_read_done_latch, :clk]
  port :rst => [:iu_xu_ord_read_done_latch, :rst]
  port :tiup => [:iu_xu_ord_read_done_latch, :act]
  port :pc_func_slp_sl_force => [:iu_xu_ord_read_done_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu_xu_ord_read_done_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_xu_ord_read_done_latch, :d_mode]
  port :pc_sg_0 => [:iu_xu_ord_read_done_latch, :sg]
  port :iu_xu_ord_read_done_latch_delay_lclkr => [:iu_xu_ord_read_done_latch, :delay_lclkr]
  port :iu_xu_ord_read_done_latch_mpw1_b => [:iu_xu_ord_read_done_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_xu_ord_read_done_latch, :mpw2_b]
  port :iu_xu_ord_read_done_latch_scin => [:iu_xu_ord_read_done_latch, :scin]
  port :iu_xu_ord_read_done_d => [:iu_xu_ord_read_done_latch, :din]
  port [:iu_xu_ord_read_done_latch, :scout] => :iu_xu_ord_read_done_latch_scout
  port [:iu_xu_ord_read_done_latch, :dout] => :iu_xu_ord_read_done_q

  instance :iu_xu_ord_par_err_latch, TriRlmlatchP
  port :vdd => [:iu_xu_ord_par_err_latch, :vd]
  port :gnd => [:iu_xu_ord_par_err_latch, :gd]
  port :clk => [:iu_xu_ord_par_err_latch, :clk]
  port :rst => [:iu_xu_ord_par_err_latch, :rst]
  port :tiup => [:iu_xu_ord_par_err_latch, :act]
  port :pc_func_slp_sl_force => [:iu_xu_ord_par_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu_xu_ord_par_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_xu_ord_par_err_latch, :d_mode]
  port :pc_sg_0 => [:iu_xu_ord_par_err_latch, :sg]
  port :iu_xu_ord_par_err_latch_delay_lclkr => [:iu_xu_ord_par_err_latch, :delay_lclkr]
  port :iu_xu_ord_par_err_latch_mpw1_b => [:iu_xu_ord_par_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_xu_ord_par_err_latch, :mpw2_b]
  port :iu_xu_ord_par_err_latch_scin => [:iu_xu_ord_par_err_latch, :scin]
  port :iu_xu_ord_par_err_d => [:iu_xu_ord_par_err_latch, :din]
  port [:iu_xu_ord_par_err_latch, :scout] => :iu_xu_ord_par_err_latch_scout
  port [:iu_xu_ord_par_err_latch, :dout] => :iu_xu_ord_par_err_q

  instance :cp_ic_csinv_comp_latch, TriRlmregP14
  port :vdd => [:cp_ic_csinv_comp_latch, :vd]
  port :gnd => [:cp_ic_csinv_comp_latch, :gd]
  port :clk => [:cp_ic_csinv_comp_latch, :clk]
  port :rst => [:cp_ic_csinv_comp_latch, :rst]
  port :tiup => [:cp_ic_csinv_comp_latch, :act]
  port :pc_func_slp_sl_force => [:cp_ic_csinv_comp_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cp_ic_csinv_comp_latch, :thold_b]
  port :lcb_d_mode_dc => [:cp_ic_csinv_comp_latch, :d_mode]
  port :pc_sg_0 => [:cp_ic_csinv_comp_latch, :sg]
  port :cp_ic_csinv_comp_latch_delay_lclkr => [:cp_ic_csinv_comp_latch, :delay_lclkr]
  port :cp_ic_csinv_comp_latch_mpw1_b => [:cp_ic_csinv_comp_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cp_ic_csinv_comp_latch, :mpw2_b]
  port :cp_ic_csinv_comp_latch_scin => [:cp_ic_csinv_comp_latch, :scin]
  port :cp_ic_csinv_comp_d => [:cp_ic_csinv_comp_latch, :din]
  port [:cp_ic_csinv_comp_latch, :scout] => :cp_ic_csinv_comp_latch_scout
  port [:cp_ic_csinv_comp_latch, :dout] => :cp_ic_csinv_comp_q

  instance :snoop_val_latch, TriRlmregP22
  port :vdd => [:snoop_val_latch, :vd]
  port :gnd => [:snoop_val_latch, :gd]
  port :clk => [:snoop_val_latch, :clk]
  port :rst => [:snoop_val_latch, :rst]
  port :tiup => [:snoop_val_latch, :act]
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

  instance :snoop_attr_latch, TriRlmregP57
  port :vdd => [:snoop_attr_latch, :vd]
  port :gnd => [:snoop_attr_latch, :gd]
  port :clk => [:snoop_attr_latch, :clk]
  port :rst => [:snoop_attr_latch, :rst]
  port :snoop_act_q => [:snoop_attr_latch, :act]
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

  instance :snoop_addr_latch, TriRlmregP56
  port :vdd => [:snoop_addr_latch, :vd]
  port :gnd => [:snoop_addr_latch, :gd]
  port :clk => [:snoop_addr_latch, :clk]
  port :rst => [:snoop_addr_latch, :rst]
  port :snoop_act_q => [:snoop_addr_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_addr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_addr_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_addr_latch, :d_mode]
  port :pc_sg_0 => [:snoop_addr_latch, :sg]
  port :snoop_addr_latch_delay_lclkr => [:snoop_addr_latch, :delay_lclkr]
  port :snoop_addr_latch_mpw1_b => [:snoop_addr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_addr_latch, :mpw2_b]
  port :snoop_addr_latch_scin => [:snoop_addr_latch, :scin]
  port :snoop_addr_d => [:snoop_addr_latch, :din]
  port [:snoop_addr_latch, :scout] => :snoop_addr_latch_scout
  port [:snoop_addr_latch, :dout] => :snoop_addr_latch_dout

  instance :por_seq_latch, TriRlmregP22
  port :vdd => [:por_seq_latch, :vd]
  port :gnd => [:por_seq_latch, :gd]
  port :clk => [:por_seq_latch, :clk]
  port :rst => [:por_seq_latch, :rst]
  port :tiup => [:por_seq_latch, :act]
  port :pc_func_slp_sl_force => [:por_seq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:por_seq_latch, :thold_b]
  port :lcb_d_mode_dc => [:por_seq_latch, :d_mode]
  port :pc_sg_0 => [:por_seq_latch, :sg]
  port :por_seq_latch_delay_lclkr => [:por_seq_latch, :delay_lclkr]
  port :por_seq_latch_mpw1_b => [:por_seq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:por_seq_latch, :mpw2_b]
  port :por_seq_latch_scin => [:por_seq_latch, :scin]
  port :por_seq_d => [:por_seq_latch, :din]
  port [:por_seq_latch, :scout] => :por_seq_latch_scout
  port [:por_seq_latch, :dout] => :por_seq_latch_dout

  instance :tlb_rel_val_latch, TriRlmregP19
  port :vdd => [:tlb_rel_val_latch, :vd]
  port :gnd => [:tlb_rel_val_latch, :gd]
  port :clk => [:tlb_rel_val_latch, :clk]
  port :rst => [:tlb_rel_val_latch, :rst]
  port :tiup => [:tlb_rel_val_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_rel_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_rel_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_rel_val_latch, :d_mode]
  port :pc_sg_0 => [:tlb_rel_val_latch, :sg]
  port :tlb_rel_val_latch_delay_lclkr => [:tlb_rel_val_latch, :delay_lclkr]
  port :tlb_rel_val_latch_mpw1_b => [:tlb_rel_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_rel_val_latch, :mpw2_b]
  port :tlb_rel_val_latch_scin => [:tlb_rel_val_latch, :scin]
  port :tlb_rel_val_d => [:tlb_rel_val_latch, :din]
  port [:tlb_rel_val_latch, :scout] => :tlb_rel_val_latch_scout
  port [:tlb_rel_val_latch, :dout] => :tlb_rel_val_q

  instance :tlb_rel_data_latch, TriRlmregP93
  port :vdd => [:tlb_rel_data_latch, :vd]
  port :gnd => [:tlb_rel_data_latch, :gd]
  port :clk => [:tlb_rel_data_latch, :clk]
  port :rst => [:tlb_rel_data_latch, :rst]
  port :tlb_rel_act => [:tlb_rel_data_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_rel_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_rel_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_rel_data_latch, :d_mode]
  port :pc_sg_0 => [:tlb_rel_data_latch, :sg]
  port :tlb_rel_data_latch_delay_lclkr => [:tlb_rel_data_latch, :delay_lclkr]
  port :tlb_rel_data_latch_mpw1_b => [:tlb_rel_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_rel_data_latch, :mpw2_b]
  port :tlb_rel_data_latch_scin => [:tlb_rel_data_latch, :scin]
  port :tlb_rel_data_d => [:tlb_rel_data_latch, :din]
  port [:tlb_rel_data_latch, :scout] => :tlb_rel_data_latch_scout
  port [:tlb_rel_data_latch, :dout] => :tlb_rel_data_q

  instance :iu_mm_ierat_flush_latch, TriRlmregP29
  port :vdd => [:iu_mm_ierat_flush_latch, :vd]
  port :gnd => [:iu_mm_ierat_flush_latch, :gd]
  port :clk => [:iu_mm_ierat_flush_latch, :clk]
  port :rst => [:iu_mm_ierat_flush_latch, :rst]
  port :tiup => [:iu_mm_ierat_flush_latch, :act]
  port :pc_func_slp_sl_force => [:iu_mm_ierat_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu_mm_ierat_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_mm_ierat_flush_latch, :d_mode]
  port :pc_sg_0 => [:iu_mm_ierat_flush_latch, :sg]
  port :iu_mm_ierat_flush_latch_delay_lclkr => [:iu_mm_ierat_flush_latch, :delay_lclkr]
  port :iu_mm_ierat_flush_latch_mpw1_b => [:iu_mm_ierat_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_mm_ierat_flush_latch, :mpw2_b]
  port :iu_mm_ierat_flush_latch_scin => [:iu_mm_ierat_flush_latch, :scin]
  port :iu_mm_ierat_flush_d => [:iu_mm_ierat_flush_latch, :din]
  port [:iu_mm_ierat_flush_latch, :scout] => :iu_mm_ierat_flush_latch_scout
  port [:iu_mm_ierat_flush_latch, :dout] => :iu_mm_ierat_flush_latch_dout

  instance :iu_xu_ierat_ex2_flush_latch, TriRlmregP29
  port :vdd => [:iu_xu_ierat_ex2_flush_latch, :vd]
  port :gnd => [:iu_xu_ierat_ex2_flush_latch, :gd]
  port :clk => [:iu_xu_ierat_ex2_flush_latch, :clk]
  port :rst => [:iu_xu_ierat_ex2_flush_latch, :rst]
  port :tiup => [:iu_xu_ierat_ex2_flush_latch, :act]
  port :pc_func_slp_sl_force => [:iu_xu_ierat_ex2_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu_xu_ierat_ex2_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_xu_ierat_ex2_flush_latch, :d_mode]
  port :pc_sg_0 => [:iu_xu_ierat_ex2_flush_latch, :sg]
  port :iu_xu_ierat_ex2_flush_latch_delay_lclkr => [:iu_xu_ierat_ex2_flush_latch, :delay_lclkr]
  port :iu_xu_ierat_ex2_flush_latch_mpw1_b => [:iu_xu_ierat_ex2_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_xu_ierat_ex2_flush_latch, :mpw2_b]
  port :iu_xu_ierat_ex2_flush_latch_scin => [:iu_xu_ierat_ex2_flush_latch, :scin]
  port :iu_xu_ierat_ex2_flush_d => [:iu_xu_ierat_ex2_flush_latch, :din]
  port [:iu_xu_ierat_ex2_flush_latch, :scout] => :iu_xu_ierat_ex2_flush_latch_scout
  port [:iu_xu_ierat_ex2_flush_latch, :dout] => :iu_xu_ierat_ex2_flush_latch_dout

  instance :ccr2_frat_paranoia_latch, TriRlmregP15
  port :vdd => [:ccr2_frat_paranoia_latch, :vd]
  port :gnd => [:ccr2_frat_paranoia_latch, :gd]
  port :clk => [:ccr2_frat_paranoia_latch, :clk]
  port :rst => [:ccr2_frat_paranoia_latch, :rst]
  port :tiup => [:ccr2_frat_paranoia_latch, :act]
  port :pc_func_slp_sl_force => [:ccr2_frat_paranoia_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ccr2_frat_paranoia_latch, :thold_b]
  port :lcb_d_mode_dc => [:ccr2_frat_paranoia_latch, :d_mode]
  port :pc_sg_0 => [:ccr2_frat_paranoia_latch, :sg]
  port :ccr2_frat_paranoia_latch_delay_lclkr => [:ccr2_frat_paranoia_latch, :delay_lclkr]
  port :ccr2_frat_paranoia_latch_mpw1_b => [:ccr2_frat_paranoia_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ccr2_frat_paranoia_latch, :mpw2_b]
  port :ccr2_frat_paranoia_latch_scin => [:ccr2_frat_paranoia_latch, :scin]
  port :ccr2_frat_paranoia_d => [:ccr2_frat_paranoia_latch, :din]
  port [:ccr2_frat_paranoia_latch, :scout] => :ccr2_frat_paranoia_latch_scout
  port [:ccr2_frat_paranoia_latch, :dout] => :ccr2_frat_paranoia_q

  instance :ccr2_notlb_latch, TriRlmlatchP136
  port :vdd => [:ccr2_notlb_latch, :vd]
  port :gnd => [:ccr2_notlb_latch, :gd]
  port :clk => [:ccr2_notlb_latch, :clk]
  port :rst => [:ccr2_notlb_latch, :rst]
  port :tiup => [:ccr2_notlb_latch, :act]
  port :pc_func_slp_sl_force => [:ccr2_notlb_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ccr2_notlb_latch, :thold_b]
  port :lcb_d_mode_dc => [:ccr2_notlb_latch, :d_mode]
  port :pc_sg_0 => [:ccr2_notlb_latch, :sg]
  port :ccr2_notlb_latch_delay_lclkr => [:ccr2_notlb_latch, :delay_lclkr]
  port :ccr2_notlb_latch_mpw1_b => [:ccr2_notlb_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ccr2_notlb_latch, :mpw2_b]
  port :ccr2_notlb_latch_scin => [:ccr2_notlb_latch, :scin]
  port :xu_iu_hid_mmu_mode => [:ccr2_notlb_latch, :din]
  port [:ccr2_notlb_latch, :scout] => :ccr2_notlb_latch_scout
  port [:ccr2_notlb_latch, :dout] => :ccr2_notlb_q

  instance :mchk_flash_inv_latch, TriRlmregP14
  port :vdd => [:mchk_flash_inv_latch, :vd]
  port :gnd => [:mchk_flash_inv_latch, :gd]
  port :clk => [:mchk_flash_inv_latch, :clk]
  port :rst => [:mchk_flash_inv_latch, :rst]
  port :iu2_or_iu3_grffence_act => [:mchk_flash_inv_latch, :act]
  port :pc_func_slp_sl_force => [:mchk_flash_inv_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mchk_flash_inv_latch, :thold_b]
  port :lcb_d_mode_dc => [:mchk_flash_inv_latch, :d_mode]
  port :pc_sg_0 => [:mchk_flash_inv_latch, :sg]
  port :mchk_flash_inv_latch_delay_lclkr => [:mchk_flash_inv_latch, :delay_lclkr]
  port :mchk_flash_inv_latch_mpw1_b => [:mchk_flash_inv_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mchk_flash_inv_latch, :mpw2_b]
  port :mchk_flash_inv_latch_scin => [:mchk_flash_inv_latch, :scin]
  port :mchk_flash_inv_d => [:mchk_flash_inv_latch, :din]
  port [:mchk_flash_inv_latch, :scout] => :mchk_flash_inv_latch_scout
  port [:mchk_flash_inv_latch, :dout] => :mchk_flash_inv_q

  instance :xucr4_mmu_mchk_latch, TriRlmlatchP136
  port :vdd => [:xucr4_mmu_mchk_latch, :vd]
  port :gnd => [:xucr4_mmu_mchk_latch, :gd]
  port :clk => [:xucr4_mmu_mchk_latch, :clk]
  port :rst => [:xucr4_mmu_mchk_latch, :rst]
  port :tiup => [:xucr4_mmu_mchk_latch, :act]
  port :pc_func_slp_sl_force => [:xucr4_mmu_mchk_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xucr4_mmu_mchk_latch, :thold_b]
  port :lcb_d_mode_dc => [:xucr4_mmu_mchk_latch, :d_mode]
  port :pc_sg_0 => [:xucr4_mmu_mchk_latch, :sg]
  port :xucr4_mmu_mchk_latch_delay_lclkr => [:xucr4_mmu_mchk_latch, :delay_lclkr]
  port :xucr4_mmu_mchk_latch_mpw1_b => [:xucr4_mmu_mchk_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xucr4_mmu_mchk_latch, :mpw2_b]
  port :xucr4_mmu_mchk_latch_scin => [:xucr4_mmu_mchk_latch, :scin]
  port :xu_iu_xucr4_mmu_mchk => [:xucr4_mmu_mchk_latch, :din]
  port [:xucr4_mmu_mchk_latch, :scout] => :xucr4_mmu_mchk_latch_scout
  port [:xucr4_mmu_mchk_latch, :dout] => :xucr4_mmu_mchk_q

  instance :iu1_debug_latch, TriRlmregP25
  port :vdd => [:iu1_debug_latch, :vd]
  port :gnd => [:iu1_debug_latch, :gd]
  port :clk => [:iu1_debug_latch, :clk]
  port :rst => [:iu1_debug_latch, :rst]
  port :trace_bus_enable_q => [:iu1_debug_latch, :act]
  port :pc_func_slp_sl_force => [:iu1_debug_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu1_debug_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu1_debug_latch, :d_mode]
  port :pc_sg_0 => [:iu1_debug_latch, :sg]
  port :iu1_debug_latch_delay_lclkr => [:iu1_debug_latch, :delay_lclkr]
  port :iu1_debug_latch_mpw1_b => [:iu1_debug_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu1_debug_latch, :mpw2_b]
  port :iu1_debug_latch_scin => [:iu1_debug_latch, :scin]
  port :iu1_debug_d => [:iu1_debug_latch, :din]
  port [:iu1_debug_latch, :scout] => :iu1_debug_latch_scout
  port [:iu1_debug_latch, :dout] => :iu1_debug_q

  instance :iu2_debug_latch, TriRlmregP194
  port :vdd => [:iu2_debug_latch, :vd]
  port :gnd => [:iu2_debug_latch, :gd]
  port :clk => [:iu2_debug_latch, :clk]
  port :rst => [:iu2_debug_latch, :rst]
  port :debug_grffence_act => [:iu2_debug_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_debug_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_debug_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_debug_latch, :d_mode]
  port :pc_sg_0 => [:iu2_debug_latch, :sg]
  port :iu2_debug_latch_delay_lclkr => [:iu2_debug_latch, :delay_lclkr]
  port :iu2_debug_latch_mpw1_b => [:iu2_debug_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_debug_latch, :mpw2_b]
  port :iu2_debug_latch_scin => [:iu2_debug_latch, :scin]
  port :iu2_debug_d => [:iu2_debug_latch, :din]
  port [:iu2_debug_latch, :scout] => :iu2_debug_latch_scout
  port [:iu2_debug_latch, :dout] => :iu2_debug_q

  instance :iu1_stg_act_latch, TriRlmlatchP
  port :vdd => [:iu1_stg_act_latch, :vd]
  port :gnd => [:iu1_stg_act_latch, :gd]
  port :clk => [:iu1_stg_act_latch, :clk]
  port :rst => [:iu1_stg_act_latch, :rst]
  port :tiup => [:iu1_stg_act_latch, :act]
  port :pc_func_slp_sl_force => [:iu1_stg_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu1_stg_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu1_stg_act_latch, :d_mode]
  port :pc_sg_0 => [:iu1_stg_act_latch, :sg]
  port :iu1_stg_act_latch_delay_lclkr => [:iu1_stg_act_latch, :delay_lclkr]
  port :iu1_stg_act_latch_mpw1_b => [:iu1_stg_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu1_stg_act_latch, :mpw2_b]
  port :iu1_stg_act_latch_scin => [:iu1_stg_act_latch, :scin]
  port :iu1_stg_act_d => [:iu1_stg_act_latch, :din]
  port [:iu1_stg_act_latch, :scout] => :iu1_stg_act_latch_scout
  port [:iu1_stg_act_latch, :dout] => :iu1_stg_act_q

  instance :iu2_stg_act_latch, TriRlmlatchP
  port :vdd => [:iu2_stg_act_latch, :vd]
  port :gnd => [:iu2_stg_act_latch, :gd]
  port :clk => [:iu2_stg_act_latch, :clk]
  port :rst => [:iu2_stg_act_latch, :rst]
  port :tiup => [:iu2_stg_act_latch, :act]
  port :pc_func_slp_sl_force => [:iu2_stg_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu2_stg_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu2_stg_act_latch, :d_mode]
  port :pc_sg_0 => [:iu2_stg_act_latch, :sg]
  port :iu2_stg_act_latch_delay_lclkr => [:iu2_stg_act_latch, :delay_lclkr]
  port :iu2_stg_act_latch_mpw1_b => [:iu2_stg_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu2_stg_act_latch, :mpw2_b]
  port :iu2_stg_act_latch_scin => [:iu2_stg_act_latch, :scin]
  port :iu2_stg_act_d => [:iu2_stg_act_latch, :din]
  port [:iu2_stg_act_latch, :scout] => :iu2_stg_act_latch_scout
  port [:iu2_stg_act_latch, :dout] => :iu2_stg_act_q

  instance :iu3_stg_act_latch, TriRlmlatchP
  port :vdd => [:iu3_stg_act_latch, :vd]
  port :gnd => [:iu3_stg_act_latch, :gd]
  port :clk => [:iu3_stg_act_latch, :clk]
  port :rst => [:iu3_stg_act_latch, :rst]
  port :tiup => [:iu3_stg_act_latch, :act]
  port :pc_func_slp_sl_force => [:iu3_stg_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu3_stg_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu3_stg_act_latch, :d_mode]
  port :pc_sg_0 => [:iu3_stg_act_latch, :sg]
  port :iu3_stg_act_latch_delay_lclkr => [:iu3_stg_act_latch, :delay_lclkr]
  port :iu3_stg_act_latch_mpw1_b => [:iu3_stg_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu3_stg_act_latch, :mpw2_b]
  port :iu3_stg_act_latch_scin => [:iu3_stg_act_latch, :scin]
  port :iu3_stg_act_d => [:iu3_stg_act_latch, :din]
  port [:iu3_stg_act_latch, :scout] => :iu3_stg_act_latch_scout
  port [:iu3_stg_act_latch, :dout] => :iu3_stg_act_q

  instance :ex1_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex1_stg_act_latch, :vd]
  port :gnd => [:ex1_stg_act_latch, :gd]
  port :clk => [:ex1_stg_act_latch, :clk]
  port :rst => [:ex1_stg_act_latch, :rst]
  port :tiup => [:ex1_stg_act_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_stg_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_stg_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_stg_act_latch, :d_mode]
  port :pc_sg_0 => [:ex1_stg_act_latch, :sg]
  port :ex1_stg_act_latch_delay_lclkr => [:ex1_stg_act_latch, :delay_lclkr]
  port :ex1_stg_act_latch_mpw1_b => [:ex1_stg_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_stg_act_latch, :mpw2_b]
  port :ex1_stg_act_latch_scin => [:ex1_stg_act_latch, :scin]
  port :ex1_stg_act_d => [:ex1_stg_act_latch, :din]
  port [:ex1_stg_act_latch, :scout] => :ex1_stg_act_latch_scout
  port [:ex1_stg_act_latch, :dout] => :ex1_stg_act_q

  instance :ex2_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex2_stg_act_latch, :vd]
  port :gnd => [:ex2_stg_act_latch, :gd]
  port :clk => [:ex2_stg_act_latch, :clk]
  port :rst => [:ex2_stg_act_latch, :rst]
  port :tiup => [:ex2_stg_act_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_stg_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_stg_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_stg_act_latch, :d_mode]
  port :pc_sg_0 => [:ex2_stg_act_latch, :sg]
  port :ex2_stg_act_latch_delay_lclkr => [:ex2_stg_act_latch, :delay_lclkr]
  port :ex2_stg_act_latch_mpw1_b => [:ex2_stg_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_stg_act_latch, :mpw2_b]
  port :ex2_stg_act_latch_scin => [:ex2_stg_act_latch, :scin]
  port :ex2_stg_act_d => [:ex2_stg_act_latch, :din]
  port [:ex2_stg_act_latch, :scout] => :ex2_stg_act_latch_scout
  port [:ex2_stg_act_latch, :dout] => :ex2_stg_act_q

  instance :ex3_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex3_stg_act_latch, :vd]
  port :gnd => [:ex3_stg_act_latch, :gd]
  port :clk => [:ex3_stg_act_latch, :clk]
  port :rst => [:ex3_stg_act_latch, :rst]
  port :tiup => [:ex3_stg_act_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_stg_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_stg_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_stg_act_latch, :d_mode]
  port :pc_sg_0 => [:ex3_stg_act_latch, :sg]
  port :ex3_stg_act_latch_delay_lclkr => [:ex3_stg_act_latch, :delay_lclkr]
  port :ex3_stg_act_latch_mpw1_b => [:ex3_stg_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_stg_act_latch, :mpw2_b]
  port :ex3_stg_act_latch_scin => [:ex3_stg_act_latch, :scin]
  port :ex3_stg_act_d => [:ex3_stg_act_latch, :din]
  port [:ex3_stg_act_latch, :scout] => :ex3_stg_act_latch_scout
  port [:ex3_stg_act_latch, :dout] => :ex3_stg_act_q

  instance :ex4_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex4_stg_act_latch, :vd]
  port :gnd => [:ex4_stg_act_latch, :gd]
  port :clk => [:ex4_stg_act_latch, :clk]
  port :rst => [:ex4_stg_act_latch, :rst]
  port :tiup => [:ex4_stg_act_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_stg_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_stg_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_stg_act_latch, :d_mode]
  port :pc_sg_0 => [:ex4_stg_act_latch, :sg]
  port :ex4_stg_act_latch_delay_lclkr => [:ex4_stg_act_latch, :delay_lclkr]
  port :ex4_stg_act_latch_mpw1_b => [:ex4_stg_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_stg_act_latch, :mpw2_b]
  port :ex4_stg_act_latch_scin => [:ex4_stg_act_latch, :scin]
  port :ex4_stg_act_d => [:ex4_stg_act_latch, :din]
  port [:ex4_stg_act_latch, :scout] => :ex4_stg_act_latch_scout
  port [:ex4_stg_act_latch, :dout] => :ex4_stg_act_q

  instance :ex5_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex5_stg_act_latch, :vd]
  port :gnd => [:ex5_stg_act_latch, :gd]
  port :clk => [:ex5_stg_act_latch, :clk]
  port :rst => [:ex5_stg_act_latch, :rst]
  port :tiup => [:ex5_stg_act_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_stg_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_stg_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_stg_act_latch, :d_mode]
  port :pc_sg_0 => [:ex5_stg_act_latch, :sg]
  port :ex5_stg_act_latch_delay_lclkr => [:ex5_stg_act_latch, :delay_lclkr]
  port :ex5_stg_act_latch_mpw1_b => [:ex5_stg_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_stg_act_latch, :mpw2_b]
  port :ex5_stg_act_latch_scin => [:ex5_stg_act_latch, :scin]
  port :ex5_stg_act_d => [:ex5_stg_act_latch, :din]
  port [:ex5_stg_act_latch, :scout] => :ex5_stg_act_latch_scout
  port [:ex5_stg_act_latch, :dout] => :ex5_stg_act_q

  instance :ex6_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex6_stg_act_latch, :vd]
  port :gnd => [:ex6_stg_act_latch, :gd]
  port :clk => [:ex6_stg_act_latch, :clk]
  port :rst => [:ex6_stg_act_latch, :rst]
  port :tiup => [:ex6_stg_act_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_stg_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_stg_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_stg_act_latch, :d_mode]
  port :pc_sg_0 => [:ex6_stg_act_latch, :sg]
  port :ex6_stg_act_latch_delay_lclkr => [:ex6_stg_act_latch, :delay_lclkr]
  port :ex6_stg_act_latch_mpw1_b => [:ex6_stg_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_stg_act_latch, :mpw2_b]
  port :ex6_stg_act_latch_scin => [:ex6_stg_act_latch, :scin]
  port :ex6_stg_act_d => [:ex6_stg_act_latch, :din]
  port [:ex6_stg_act_latch, :scout] => :ex6_stg_act_latch_scout
  port [:ex6_stg_act_latch, :dout] => :ex6_stg_act_q

  instance :ex7_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex7_stg_act_latch, :vd]
  port :gnd => [:ex7_stg_act_latch, :gd]
  port :clk => [:ex7_stg_act_latch, :clk]
  port :rst => [:ex7_stg_act_latch, :rst]
  port :tiup => [:ex7_stg_act_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_stg_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_stg_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_stg_act_latch, :d_mode]
  port :pc_sg_0 => [:ex7_stg_act_latch, :sg]
  port :ex7_stg_act_latch_delay_lclkr => [:ex7_stg_act_latch, :delay_lclkr]
  port :ex7_stg_act_latch_mpw1_b => [:ex7_stg_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_stg_act_latch, :mpw2_b]
  port :ex7_stg_act_latch_scin => [:ex7_stg_act_latch, :scin]
  port :ex7_stg_act_d => [:ex7_stg_act_latch, :din]
  port [:ex7_stg_act_latch, :scout] => :ex7_stg_act_latch_scout
  port [:ex7_stg_act_latch, :dout] => :ex7_stg_act_q

  instance :tlb_rel_act_latch, TriRlmlatchP
  port :vdd => [:tlb_rel_act_latch, :vd]
  port :gnd => [:tlb_rel_act_latch, :gd]
  port :clk => [:tlb_rel_act_latch, :clk]
  port :rst => [:tlb_rel_act_latch, :rst]
  port :tiup => [:tlb_rel_act_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_rel_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_rel_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_rel_act_latch, :d_mode]
  port :pc_sg_0 => [:tlb_rel_act_latch, :sg]
  port :tlb_rel_act_latch_delay_lclkr => [:tlb_rel_act_latch, :delay_lclkr]
  port :tlb_rel_act_latch_mpw1_b => [:tlb_rel_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_rel_act_latch, :mpw2_b]
  port :tlb_rel_act_latch_scin => [:tlb_rel_act_latch, :scin]
  port :tlb_rel_act_d => [:tlb_rel_act_latch, :din]
  port [:tlb_rel_act_latch, :scout] => :tlb_rel_act_latch_scout
  port [:tlb_rel_act_latch, :dout] => :tlb_rel_act_q

  instance :snoop_act_latch, TriRlmlatchP
  port :vdd => [:snoop_act_latch, :vd]
  port :gnd => [:snoop_act_latch, :gd]
  port :clk => [:snoop_act_latch, :clk]
  port :rst => [:snoop_act_latch, :rst]
  port :tiup => [:snoop_act_latch, :act]
  port :pc_func_slp_sl_force => [:snoop_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoop_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoop_act_latch, :d_mode]
  port :pc_sg_0 => [:snoop_act_latch, :sg]
  port :snoop_act_latch_delay_lclkr => [:snoop_act_latch, :delay_lclkr]
  port :snoop_act_latch_mpw1_b => [:snoop_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoop_act_latch, :mpw2_b]
  port :snoop_act_latch_scin => [:snoop_act_latch, :scin]
  port :mm_iu_ierat_snoop_coming => [:snoop_act_latch, :din]
  port [:snoop_act_latch, :scout] => :snoop_act_latch_scout
  port [:snoop_act_latch, :dout] => :snoop_act_q

  instance :iu_pc_err_ierat_multihit_latch, TriRlmlatchP
  port :vdd => [:iu_pc_err_ierat_multihit_latch, :vd]
  port :gnd => [:iu_pc_err_ierat_multihit_latch, :gd]
  port :clk => [:iu_pc_err_ierat_multihit_latch, :clk]
  port :rst => [:iu_pc_err_ierat_multihit_latch, :rst]
  port :tiup => [:iu_pc_err_ierat_multihit_latch, :act]
  port :pc_func_slp_sl_force => [:iu_pc_err_ierat_multihit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu_pc_err_ierat_multihit_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_pc_err_ierat_multihit_latch, :d_mode]
  port :pc_sg_0 => [:iu_pc_err_ierat_multihit_latch, :sg]
  port :iu_pc_err_ierat_multihit_latch_delay_lclkr => [:iu_pc_err_ierat_multihit_latch, :delay_lclkr]
  port :iu_pc_err_ierat_multihit_latch_mpw1_b => [:iu_pc_err_ierat_multihit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_pc_err_ierat_multihit_latch, :mpw2_b]
  port :iu_pc_err_ierat_multihit_latch_scin => [:iu_pc_err_ierat_multihit_latch, :scin]
  port :iu_pc_err_ierat_multihit_d => [:iu_pc_err_ierat_multihit_latch, :din]
  port [:iu_pc_err_ierat_multihit_latch, :scout] => :iu_pc_err_ierat_multihit_latch_scout
  port [:iu_pc_err_ierat_multihit_latch, :dout] => :iu_pc_err_ierat_multihit_q

  instance :iu_pc_err_ierat_parity_latch, TriRlmlatchP
  port :vdd => [:iu_pc_err_ierat_parity_latch, :vd]
  port :gnd => [:iu_pc_err_ierat_parity_latch, :gd]
  port :clk => [:iu_pc_err_ierat_parity_latch, :clk]
  port :rst => [:iu_pc_err_ierat_parity_latch, :rst]
  port :tiup => [:iu_pc_err_ierat_parity_latch, :act]
  port :pc_func_slp_sl_force => [:iu_pc_err_ierat_parity_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:iu_pc_err_ierat_parity_latch, :thold_b]
  port :lcb_d_mode_dc => [:iu_pc_err_ierat_parity_latch, :d_mode]
  port :pc_sg_0 => [:iu_pc_err_ierat_parity_latch, :sg]
  port :iu_pc_err_ierat_parity_latch_delay_lclkr => [:iu_pc_err_ierat_parity_latch, :delay_lclkr]
  port :iu_pc_err_ierat_parity_latch_mpw1_b => [:iu_pc_err_ierat_parity_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_pc_err_ierat_parity_latch, :mpw2_b]
  port :iu_pc_err_ierat_parity_latch_scin => [:iu_pc_err_ierat_parity_latch, :scin]
  port :iu_pc_err_ierat_parity_d => [:iu_pc_err_ierat_parity_latch, :din]
  port [:iu_pc_err_ierat_parity_latch, :scout] => :iu_pc_err_ierat_parity_latch_scout
  port [:iu_pc_err_ierat_parity_latch, :dout] => :iu_pc_err_ierat_parity_q

  instance :trace_bus_enable_latch, TriRlmlatchP
  port :vdd => [:trace_bus_enable_latch, :vd]
  port :gnd => [:trace_bus_enable_latch, :gd]
  port :clk => [:trace_bus_enable_latch, :clk]
  port :rst => [:trace_bus_enable_latch, :rst]
  port :tiup => [:trace_bus_enable_latch, :act]
  port :pc_func_slp_sl_force => [:trace_bus_enable_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:trace_bus_enable_latch, :thold_b]
  port :lcb_d_mode_dc => [:trace_bus_enable_latch, :d_mode]
  port :pc_sg_0 => [:trace_bus_enable_latch, :sg]
  port :trace_bus_enable_latch_delay_lclkr => [:trace_bus_enable_latch, :delay_lclkr]
  port :trace_bus_enable_latch_mpw1_b => [:trace_bus_enable_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:trace_bus_enable_latch, :mpw2_b]
  port :trace_bus_enable_latch_scin => [:trace_bus_enable_latch, :scin]
  port :pc_iu_trace_bus_enable => [:trace_bus_enable_latch, :din]
  port [:trace_bus_enable_latch, :scout] => :trace_bus_enable_latch_scout
  port [:trace_bus_enable_latch, :dout] => :trace_bus_enable_q

  instance :an_ac_grffence_en_dc_latch, TriRlmlatchP
  port :vdd => [:an_ac_grffence_en_dc_latch, :vd]
  port :gnd => [:an_ac_grffence_en_dc_latch, :gd]
  port :clk => [:an_ac_grffence_en_dc_latch, :clk]
  port :rst => [:an_ac_grffence_en_dc_latch, :rst]
  port :tiup => [:an_ac_grffence_en_dc_latch, :act]
  port :pc_func_slp_sl_force => [:an_ac_grffence_en_dc_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:an_ac_grffence_en_dc_latch, :thold_b]
  port :lcb_d_mode_dc => [:an_ac_grffence_en_dc_latch, :d_mode]
  port :pc_sg_0 => [:an_ac_grffence_en_dc_latch, :sg]
  port :an_ac_grffence_en_dc_latch_delay_lclkr => [:an_ac_grffence_en_dc_latch, :delay_lclkr]
  port :an_ac_grffence_en_dc_latch_mpw1_b => [:an_ac_grffence_en_dc_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:an_ac_grffence_en_dc_latch, :mpw2_b]
  port :an_ac_grffence_en_dc_latch_scin => [:an_ac_grffence_en_dc_latch, :scin]
  port :an_ac_grffence_en_dc_q => [:an_ac_grffence_en_dc_latch, :din]
  port [:an_ac_grffence_en_dc_latch, :scout] => :an_ac_grffence_en_dc_latch_scout
  port [:an_ac_grffence_en_dc_latch, :dout] => :an_ac_grffence_en_dc_q

  instance :spare_a_latch, TriRlmregP47
  port :vdd => [:spare_a_latch, :vd]
  port :gnd => [:spare_a_latch, :gd]
  port :clk => [:spare_a_latch, :clk]
  port :rst => [:spare_a_latch, :rst]
  port :tiup => [:spare_a_latch, :act]
  port :pc_func_slp_sl_force => [:spare_a_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spare_a_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_a_latch, :d_mode]
  port :pc_sg_0 => [:spare_a_latch, :sg]
  port :spare_a_latch_delay_lclkr => [:spare_a_latch, :delay_lclkr]
  port :spare_a_latch_mpw1_b => [:spare_a_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_a_latch, :mpw2_b]
  port :spare_a_latch_scin => [:spare_a_latch, :scin]
  port :spare_a_latch_din => [:spare_a_latch, :din]
  port [:spare_a_latch, :scout] => :spare_a_latch_scout
  port [:spare_a_latch, :dout] => :spare_a_latch_dout

  instance :spare_b_latch, TriRlmregP47
  port :vdd => [:spare_b_latch, :vd]
  port :gnd => [:spare_b_latch, :gd]
  port :clk => [:spare_b_latch, :clk]
  port :rst => [:spare_b_latch, :rst]
  port :tiup => [:spare_b_latch, :act]
  port :pc_func_slp_sl_force => [:spare_b_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spare_b_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_b_latch, :d_mode]
  port :pc_sg_0 => [:spare_b_latch, :sg]
  port :spare_b_latch_delay_lclkr => [:spare_b_latch, :delay_lclkr]
  port :spare_b_latch_mpw1_b => [:spare_b_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_b_latch, :mpw2_b]
  port :spare_b_latch_scin => [:spare_b_latch, :scin]
  port :spare_b_latch_din => [:spare_b_latch, :din]
  port [:spare_b_latch, :scout] => :spare_b_latch_scout
  port [:spare_b_latch, :dout] => :spare_b_latch_dout

  instance :bcfg_epn_0to15_latch, TriSlatScan228
  port :vdd => [:bcfg_epn_0to15_latch, :vd]
  port :gnd => [:bcfg_epn_0to15_latch, :gd]
  port :lcb_dclk => [:bcfg_epn_0to15_latch, :dclk]
  port :lcb_lclk => [:bcfg_epn_0to15_latch, :lclk]
  port :bcfg_epn_0to15_latch_scan_in => [:bcfg_epn_0to15_latch, :scan_in]
  port [:bcfg_epn_0to15_latch, :scan_out] => :bcfg_epn_0to15_latch_scan_out
  port [:bcfg_epn_0to15_latch, :q] => :bcfg_epn_0to15_latch_q
  port [:bcfg_epn_0to15_latch, :q_b] => :bcfg_epn_0to15_latch_q_b

  instance :bcfg_epn_16to31_latch, TriSlatScan228
  port :vdd => [:bcfg_epn_16to31_latch, :vd]
  port :gnd => [:bcfg_epn_16to31_latch, :gd]
  port :lcb_dclk => [:bcfg_epn_16to31_latch, :dclk]
  port :lcb_lclk => [:bcfg_epn_16to31_latch, :lclk]
  port :bcfg_epn_16to31_latch_scan_in => [:bcfg_epn_16to31_latch, :scan_in]
  port [:bcfg_epn_16to31_latch, :scan_out] => :bcfg_epn_16to31_latch_scan_out
  port [:bcfg_epn_16to31_latch, :q] => :bcfg_epn_16to31_latch_q
  port [:bcfg_epn_16to31_latch, :q_b] => :bcfg_epn_16to31_latch_q_b

  instance :bcfg_epn_32to47_latch, TriSlatScan229
  port :vdd => [:bcfg_epn_32to47_latch, :vd]
  port :gnd => [:bcfg_epn_32to47_latch, :gd]
  port :lcb_dclk => [:bcfg_epn_32to47_latch, :dclk]
  port :lcb_lclk => [:bcfg_epn_32to47_latch, :lclk]
  port :bcfg_epn_32to47_latch_scan_in => [:bcfg_epn_32to47_latch, :scan_in]
  port [:bcfg_epn_32to47_latch, :scan_out] => :bcfg_epn_32to47_latch_scan_out
  port [:bcfg_epn_32to47_latch, :q] => :bcfg_epn_32to47_latch_q
  port [:bcfg_epn_32to47_latch, :q_b] => :bcfg_epn_32to47_latch_q_b

  instance :bcfg_epn_48to51_latch, TriSlatScan230
  port :vdd => [:bcfg_epn_48to51_latch, :vd]
  port :gnd => [:bcfg_epn_48to51_latch, :gd]
  port :lcb_dclk => [:bcfg_epn_48to51_latch, :dclk]
  port :lcb_lclk => [:bcfg_epn_48to51_latch, :lclk]
  port :bcfg_epn_48to51_latch_scan_in => [:bcfg_epn_48to51_latch, :scan_in]
  port [:bcfg_epn_48to51_latch, :scan_out] => :bcfg_epn_48to51_latch_scan_out
  port [:bcfg_epn_48to51_latch, :q] => :bcfg_epn_48to51_latch_q
  port [:bcfg_epn_48to51_latch, :q_b] => :bcfg_epn_48to51_latch_q_b

  instance :bcfg_rpn_22to31_latch, TriSlatScan231
  port :vdd => [:bcfg_rpn_22to31_latch, :vd]
  port :gnd => [:bcfg_rpn_22to31_latch, :gd]
  port :lcb_dclk => [:bcfg_rpn_22to31_latch, :dclk]
  port :lcb_lclk => [:bcfg_rpn_22to31_latch, :lclk]
  port :bcfg_rpn_22to31_latch_scan_in => [:bcfg_rpn_22to31_latch, :scan_in]
  port [:bcfg_rpn_22to31_latch, :scan_out] => :bcfg_rpn_22to31_latch_scan_out
  port [:bcfg_rpn_22to31_latch, :q] => :bcfg_rpn_22to31_latch_q
  port [:bcfg_rpn_22to31_latch, :q_b] => :bcfg_rpn_22to31_latch_q_b

  instance :bcfg_rpn_32to47_latch, TriSlatScan229
  port :vdd => [:bcfg_rpn_32to47_latch, :vd]
  port :gnd => [:bcfg_rpn_32to47_latch, :gd]
  port :lcb_dclk => [:bcfg_rpn_32to47_latch, :dclk]
  port :lcb_lclk => [:bcfg_rpn_32to47_latch, :lclk]
  port :bcfg_rpn_32to47_latch_scan_in => [:bcfg_rpn_32to47_latch, :scan_in]
  port [:bcfg_rpn_32to47_latch, :scan_out] => :bcfg_rpn_32to47_latch_scan_out
  port [:bcfg_rpn_32to47_latch, :q] => :bcfg_rpn_32to47_latch_q
  port [:bcfg_rpn_32to47_latch, :q_b] => :bcfg_rpn_32to47_latch_q_b

  instance :bcfg_rpn_48to51_latch, TriSlatScan230
  port :vdd => [:bcfg_rpn_48to51_latch, :vd]
  port :gnd => [:bcfg_rpn_48to51_latch, :gd]
  port :lcb_dclk => [:bcfg_rpn_48to51_latch, :dclk]
  port :lcb_lclk => [:bcfg_rpn_48to51_latch, :lclk]
  port :bcfg_rpn_48to51_latch_scan_in => [:bcfg_rpn_48to51_latch, :scan_in]
  port [:bcfg_rpn_48to51_latch, :scan_out] => :bcfg_rpn_48to51_latch_scan_out
  port [:bcfg_rpn_48to51_latch, :q] => :bcfg_rpn_48to51_latch_q
  port [:bcfg_rpn_48to51_latch, :q_b] => :bcfg_rpn_48to51_latch_q_b

  instance :bcfg_attr_latch, TriSlatScan8
  port :vdd => [:bcfg_attr_latch, :vd]
  port :gnd => [:bcfg_attr_latch, :gd]
  port :lcb_dclk => [:bcfg_attr_latch, :dclk]
  port :lcb_lclk => [:bcfg_attr_latch, :lclk]
  port :bcfg_attr_latch_scan_in => [:bcfg_attr_latch, :scan_in]
  port [:bcfg_attr_latch, :scan_out] => :bcfg_attr_latch_scan_out
  port [:bcfg_attr_latch, :q] => :bcfg_attr_latch_q
  port [:bcfg_attr_latch, :q_b] => :bcfg_attr_latch_q_b

  instance :bcfg_rpn2_32to47_latch, TriSlatScan228
  port :vdd => [:bcfg_rpn2_32to47_latch, :vd]
  port :gnd => [:bcfg_rpn2_32to47_latch, :gd]
  port :lcb_dclk => [:bcfg_rpn2_32to47_latch, :dclk]
  port :lcb_lclk => [:bcfg_rpn2_32to47_latch, :lclk]
  port :bcfg_rpn2_32to47_latch_scan_in => [:bcfg_rpn2_32to47_latch, :scan_in]
  port [:bcfg_rpn2_32to47_latch, :scan_out] => :bcfg_rpn2_32to47_latch_scan_out
  port [:bcfg_rpn2_32to47_latch, :q] => :bcfg_rpn2_32to47_latch_q
  port [:bcfg_rpn2_32to47_latch, :q_b] => :bcfg_rpn2_32to47_latch_q_b

  instance :bcfg_rpn2_48to51_latch, TriSlatScan6
  port :vdd => [:bcfg_rpn2_48to51_latch, :vd]
  port :gnd => [:bcfg_rpn2_48to51_latch, :gd]
  port :lcb_dclk => [:bcfg_rpn2_48to51_latch, :dclk]
  port :lcb_lclk => [:bcfg_rpn2_48to51_latch, :lclk]
  port :bcfg_rpn2_48to51_latch_scan_in => [:bcfg_rpn2_48to51_latch, :scan_in]
  port [:bcfg_rpn2_48to51_latch, :scan_out] => :bcfg_rpn2_48to51_latch_scan_out
  port [:bcfg_rpn2_48to51_latch, :q] => :bcfg_rpn2_48to51_latch_q
  port [:bcfg_rpn2_48to51_latch, :q_b] => :bcfg_rpn2_48to51_latch_q_b

  instance :bcfg_spare_latch, TriSlatScan228
  port :vdd => [:bcfg_spare_latch, :vd]
  port :gnd => [:bcfg_spare_latch, :gd]
  port :lcb_dclk => [:bcfg_spare_latch, :dclk]
  port :lcb_lclk => [:bcfg_spare_latch, :lclk]
  port :bcfg_spare_latch_scan_in => [:bcfg_spare_latch, :scan_in]
  port [:bcfg_spare_latch, :scan_out] => :bcfg_spare_latch_scan_out
  port [:bcfg_spare_latch, :q] => :bcfg_spare_latch_q
  port [:bcfg_spare_latch, :q_b] => :bcfg_spare_latch_q_b

  instance :perv_2to1_reg, TriPlat39
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat39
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
    iu_xu_ord_write_done_d <= (reduce_or((ex4_valid_q & (~xu_iu_flush))) & (ex4_ttype_q[2] | ex4_ttype_q[0]))
    iu_xu_ord_read_done_d <= (reduce_or((ex4_valid_q & (~xu_iu_flush))) & ex4_ttype_q[1])
    iu_xu_ord_write_done <= iu_xu_ord_write_done_q
    iu_xu_ord_read_done <= iu_xu_ord_read_done_q
    iu1_stg_act_d <= (comp_request | spr_ic_clockgate_dis)
    iu2_stg_act_d <= iu1_stg_act_q
    iu3_stg_act_d <= iu2_stg_act_q
    ex1_stg_act_d <= (reduce_or(xu_iu_val) | spr_ic_clockgate_dis)
    ex2_stg_act_d <= ex1_stg_act_q
    ex3_stg_act_d <= ex2_stg_act_q
    ex4_stg_act_d <= ex3_stg_act_q
    ex5_stg_act_d <= ex4_stg_act_q
    ex6_stg_act_d <= ex5_stg_act_q
    ex7_stg_act_d <= ex6_stg_act_q
    iu1_cmp_data_act <= (iu1_stg_act_q & (~an_ac_grffence_en_dc))
    iu1_grffence_act <= (iu1_stg_act_q & (~an_ac_grffence_en_dc))
    iu1_or_iu2_grffence_act <= ((iu1_stg_act_q | iu2_stg_act_q) & (~an_ac_grffence_en_dc))
    iu2_or_iu3_grffence_act <= ((iu2_stg_act_q | iu3_stg_act_q) & (~an_ac_grffence_en_dc))
    ex2_grffence_act <= (ex2_stg_act_q & (~an_ac_grffence_en_dc))
    ex3_rd_data_act <= (ex3_stg_act_q & (~an_ac_grffence_en_dc))
    ex3_data_out_act <= (ex3_stg_act_q & (~an_ac_grffence_en_dc))
    ex3_grffence_act <= (ex3_stg_act_q & (~an_ac_grffence_en_dc))
    entry_valid_act <= (~an_ac_grffence_en_dc)
    entry_match_act <= (~an_ac_grffence_en_dc)
    not_grffence_act <= (~an_ac_grffence_en_dc)
    _lru_update_act_1 = ((((ex6_stg_act_q | ex7_stg_act_q) | lru_update_event_q[5]) | lru_update_event_q[1]) | flash_invalidate)
    lru_update_act <= (_lru_update_act_1 | ex6_ieratwe_ws3)
    notlb_grffence_act <= (((~ccr2_notlb_q) | spr_ic_clockgate_dis) & (~an_ac_grffence_en_dc))
    debug_grffence_act <= (trace_bus_enable_q & (~an_ac_grffence_en_dc))
    eratsx_data_act <= ((iu1_stg_act_q | ex2_stg_act_q) & (~an_ac_grffence_en_dc))
    tiup <= lit(1, width: 1)
    init_alias <= pc_iu_init_reset
    tlb_rel_val_d <= mm_iu_ierat_rel_val
    tlb_rel_data_d <= mm_iu_ierat_rel_data
    tlb_rel_act_d <= mm_iu_ierat_rel_data[29]
    tlb_rel_act <= (tlb_rel_act_q & (~ccr2_notlb_q))
    ex1_valid_d <= (xu_iu_val & (~xu_rf1_flush))
    ex1_ttype_d <= cat(xu_iu_is_eratre, xu_iu_is_eratwe, xu_iu_is_eratsx)
    ex1_ws_d <= xu_iu_ws
    ex1_ra_entry_d <= lit(0, width: 4)
    ierat_mmucr0 <= mm_iu_t0_ierat_mmucr0
    mmucr0_gs_vec <= mm_iu_t0_ierat_mmucr0[17]
    mmucr0_ts_vec <= mm_iu_t0_ierat_mmucr0[16]
    ierat_pid <= mm_iu_t0_ierat_pid
    ex1_pid_0 <= ((ierat_mmucr0[13..0] & xu_iu_val.replicate(14)) | lit(0, width: 14))
    ex1_pid_1 <= ((ierat_pid & xu_iu_val.replicate(14)) | lit(0, width: 14))
    ex1_extclass_d <= ((ierat_mmucr0[19..18] & xu_iu_val.replicate(2)) | lit(0, width: 2))
    ex1_tlbsel_d <= ((ierat_mmucr0[15..14] & xu_iu_val.replicate(2)) | lit(0, width: 2))
    ex6_rpn_holdreg <= ((rpn_holdreg_q & ex6_valid_q.replicate(64)) | lit(0, width: 64))
    iu1_pid_d <= ((ierat_pid & iu_ierat_iu0_thdid.replicate(14)) | lit(0, width: 14))
    iu1_nonspec_d <= iu_ierat_iu0_nonspec
    iu1_prefetch_d <= iu_ierat_iu0_prefetch
    ex1_pid_d <= mux((xu_iu_is_eratsx == lit(1, width: 1)), ex1_pid_0, ex1_pid_1)
    iu2_nonspec_d <= iu1_nonspec_q
    iu2_prefetch_d <= iu1_prefetch_q
    ex1_ieratre <= (((reduce_or(ex1_valid_q) & ex1_ttype_q[2]) & ex1_tlbsel_q[1]) & (~ex1_tlbsel_q[0]))
    ex1_ieratwe <= (((reduce_or(ex1_valid_q) & ex1_ttype_q[1]) & ex1_tlbsel_q[1]) & (~ex1_tlbsel_q[0]))
    ex1_ieratsx <= (((reduce_or(ex1_valid_q) & ex1_ttype_q[0]) & ex1_tlbsel_q[1]) & (~ex1_tlbsel_q[0]))
    ex2_valid_d <= (ex1_valid_q & (~xu_ex1_flush))
    ex2_ttype_d <= ex1_ttype_q
    ex2_ws_d <= ex1_ws_q
    ex2_ra_entry_d <= xu_iu_ra_entry
    ex2_state_d <= ex1_state_q
    ex2_pid_d <= ex1_pid_q
    ex2_extclass_d <= ex1_extclass_q
    ex2_tlbsel_d <= ex1_tlbsel_q
    ex3_valid_d <= ((ex2_valid_q & (~xu_ex2_flush)) & (~iu_xu_ierat_ex2_flush_q))
    ex3_ra_entry_d <= mux((ex2_ttype_q[0] == lit(1, width: 1)), iu1_first_hit_entry, ex2_ra_entry_q)
    ex3_ttype_d <= ex2_ttype_q
    ex3_ws_d <= ex2_ws_q
    ex3_tlbsel_d <= ex2_tlbsel_q
    ex3_extclass_d <= ex2_extclass_q
    ex3_state_d <= ex2_state_q
    ex3_pid_d <= ex2_pid_q
    ex3_ieratwe <= (((reduce_or(ex3_valid_q) & ex3_ttype_q[1]) & ex3_tlbsel_q[1]) & (~ex3_tlbsel_q[0]))
    ex4_valid_d <= (ex3_valid_q & (~xu_ex3_flush))
    ex4_ttype_d <= ex3_ttype_q
    ex4_ws_d <= ex3_ws_q
    ex4_ra_entry_d <= ex3_ra_entry_q
    ex4_tlbsel_d <= ex3_tlbsel_q
    _ex4_extclass_d_2 = (((reduce_or(ex3_valid_q) == lit(1, width: 1)) & (ex3_ttype_q[2] == lit(1, width: 1))) & (ex3_ws_q == lit(0, width: 2)))
    ex4_extclass_d <= mux(_ex4_extclass_d_2, rd_cam_data[20..19], ex3_extclass_q)
    ex4_state_d <= mux(_ex4_extclass_d_2, cat(ex3_state_q[3], rd_cam_data[18..17], ex3_state_q[0]), ex3_state_q)
    ex4_pid_d <= mux(_ex4_extclass_d_2, cat(rd_cam_data[22..21], rd_cam_data[26..23], rd_cam_data[16..9]), ex3_pid_q)
    ex4_ieratwe <= (((reduce_or(ex4_valid_q) & ex4_ttype_q[1]) & ex4_tlbsel_q[1]) & (~ex4_tlbsel_q[0]))
    ex5_valid_d <= (ex4_valid_q & (~xu_ex4_flush))
    ex5_ws_d <= ex4_ws_q
    ex5_ra_entry_d <= ex4_ra_entry_q
    ex5_ttype_d <= ex4_ttype_q
    ex5_extclass_d <= ex4_extclass_q
    ex5_state_d <= ex4_state_q
    ex5_pid_d <= ex4_pid_q
    ex5_tlbsel_d <= ex4_tlbsel_q
    ex5_data_in_d <= xu_iu_rs_data
    ex5_ieratwe <= (((reduce_or(ex5_valid_q) & ex5_ttype_q[1]) & ex5_tlbsel_q[1]) & (~ex5_tlbsel_q[0]))
    ex5_ieratwe_ws0 <= ((((reduce_or(ex5_valid_q) & ex5_ttype_q[1]) & ex5_tlbsel_q[1]) & (~ex5_tlbsel_q[0])) & (~reduce_or(ex5_ws_q)))
    ex6_valid_d <= (ex5_valid_q & (~xu_ex5_flush))
    ex6_ws_d <= ex5_ws_q
    ex6_ra_entry_d <= ex5_ra_entry_q
    ex6_ttype_d <= ex5_ttype_q
    _ex6_extclass_d_3 = (((ierat_mmucr0[19..18] & ex5_valid_q.replicate(2)) | lit(0, width: 2)) & ex5_ieratwe_ws0.replicate(2))
    ex6_extclass_d <= (_ex6_extclass_d_3 | (ex5_extclass_q & (~ex5_ieratwe_ws0).replicate(2)))
    _ex6_state_d_4 = ((cat(xu_iu_msr_pr, mmucr0_gs_vec, mmucr0_ts_vec, xu_iu_msr_cm) & ex5_valid_q.replicate(4)) | lit(0, width: 4))
    ex6_state_d <= ((_ex6_state_d_4 & ex5_ieratwe_ws0.replicate(4)) | (ex5_state_q & (~ex5_ieratwe_ws0).replicate(4)))
    _ex6_pid_d_5 = (((ierat_mmucr0[13..0] & ex5_valid_q.replicate(14)) | lit(0, width: 14)) & ex5_ieratwe_ws0.replicate(14))
    ex6_pid_d <= (_ex6_pid_d_5 | (ex5_pid_q & (~ex5_ieratwe_ws0).replicate(14)))
    _ex6_tlbsel_d_6 = (((ierat_mmucr0[15..14] & ex5_valid_q.replicate(2)) | lit(0, width: 2)) & ex5_ieratwe_ws0.replicate(2))
    ex6_tlbsel_d <= (_ex6_tlbsel_d_6 | (ex5_tlbsel_q & (~ex5_ieratwe_ws0).replicate(2)))
    ex6_data_in_d <= ex5_data_in_q
    ex6_ieratwe <= (((reduce_or(ex6_valid_q) & ex6_ttype_q[1]) & ex6_tlbsel_q[1]) & (~ex6_tlbsel_q[0]))
    ex7_valid_d <= ex6_valid_q
    ex7_ttype_d <= ex6_ttype_q
    ex7_tlbsel_d <= ex6_tlbsel_q
    ex7_ieratwe <= (((reduce_or(ex7_valid_q) & ex7_ttype_q[1]) & ex7_tlbsel_q[1]) & (~ex7_tlbsel_q[0]))
    _iu1_valid_d_7 = (((iu_ierat_iu0_thdid & iu_ierat_iu0_val.replicate(1)) & (~iu_ierat_iu0_flush)) & (~(xu_iu_flush | br_iu_flush)))
    iu1_valid_d <= (_iu1_valid_d_7 & (~iu2_n_flush_req_q))
    iu2_valid_d <= (((iu1_valid_q & (~iu_ierat_iu1_flush)) & (~(xu_iu_flush | br_iu_flush))) & (~iu2_n_flush_req_q))
    iu2_state_d <= iu1_state_q
    iu2_pid_d <= iu1_pid_q
    iu_mm_ierat_flush_d <= iu_ierat_iu1_flush
    mmucr1_d <= mm_iu_ierat_mmucr1
    iu1_multihit <= (~iu1_multihit_b)
    iu2_multihit_b_pt_d <= iu1_multihit_b_pt
    iu2_multihit_enab <= (~reduce_or(iu2_multihit_b_pt_q))
    iu2_first_hit_entry_pt_d <= iu1_first_hit_entry_pt
    iu2_cam_cmp_data_d <= cam_cmp_data
    iu2_array_cmp_data_d <= array_cmp_data
    iu2_miss_sig <= (iu2_miss_q[1] & iu2_miss_q[0])
    iu2_multihit_sig <= (iu2_multihit_q[1] & iu2_multihit_q[0])
    iu2_parerr_sig <= ((iu2_parerr_q[1] & iu2_cmp_data_parerr_epn) | (iu2_parerr_q[0] & iu2_cmp_data_parerr_rpn))
    iu2_isi_sig <= (((iu2_isi_q[5] & iu2_isi_q[4]) | (iu2_isi_q[3] & iu2_isi_q[2])) | (iu2_isi_q[1] & iu2_isi_q[0]))
    ex3_eratsx_data_d <= cat(iu1_multihit, cam_hit, iu1_first_hit_entry)
    ex3_parerr_enab <= (ex3_parerr_q[0] & iu2_cmp_data_parerr_epn)
    ex4_rd_array_data_d <= rd_array_data
    ex4_rd_cam_data_d <= rd_cam_data
    ex4_parerr_enab <= ((ex4_parerr_q[2] & ex4_rd_data_parerr_epn) | (ex4_parerr_q[1] & ex4_rd_data_parerr_rpn))
    iu_xu_ord_par_err_d <= (ex4_parerr_q[0] | (reduce_or(ex4_parerr_q[3]) & ex4_parerr_enab))
    iu_xu_ord_par_err <= iu_xu_ord_par_err_q
    ex6_ieen_d <= cat(
      ((ex5_ieen_q[4] & (~xu_ex5_flush)) & (~mchk_flash_inv_q[0].replicate(1))), ex5_ieen_q[3..0]
    )
    mchk_flash_inv_enab <= (((mchk_flash_inv_q[3] & (mchk_flash_inv_q[2] | mchk_flash_inv_q[1])) & (~ccr2_notlb_q)) & (~xucr4_mmu_mchk_q))
    _iu1_flush_enab_d_8 = (((tlb_rel_val_q[4..1] != lit(0, width: 4)) & (tlb_rel_val_q[0] == lit(1, width: 1))) | tlb_rel_act_q)
    _iu1_flush_enab_d_9 = ((_iu1_flush_enab_d_8 | (snoop_val_q[2..1] == lit(3, width: 2))) | ((reduce_or(ex1_valid_q) & ex1_ttype_q[0]) & (ex1_tlbsel_q == lit(2, width: 2))))
    _iu1_flush_enab_d_10 = (((reduce_or(ex6_valid_q) & ex6_ttype_q[1]) & (ex6_ws_q == lit(0, width: 2))) & (ex6_tlbsel_q == lit(2, width: 2)))
    iu1_flush_enab_d <= ((_iu1_flush_enab_d_9 | _iu1_flush_enab_d_10) | (csinv_complete | mchk_flash_inv_enab))
    _iu2_n_flush_req_d_11 = (((cam_hit == lit(0, width: 1)) & (ccr2_notlb_q == lit(0, width: 1))) & (ccr2_frat_paranoia_q[0] == lit(0, width: 1)))
    _iu2_n_flush_req_d_12 = ((iu1_valid_q & (~(((iu_ierat_iu1_flush | xu_iu_flush) | br_iu_flush) | iu2_n_flush_req_q))) & (~tlb_miss_q))
    _iu2_n_flush_req_d_13 = mux((_iu2_n_flush_req_d_11 & (iu1_prefetch_q == lit(0, width: 1))), _iu2_n_flush_req_d_12, lit(0, width: 1))
    iu2_n_flush_req_d <= mux((iu1_flush_enab_q == lit(1, width: 1)), (iu1_valid_q & (~(((iu_ierat_iu1_flush | xu_iu_flush) | br_iu_flush) | iu2_n_flush_req_q))), _iu2_n_flush_req_d_13)
    _hold_req_d_14 = (((xu_iu_flush == lit(1, width: 1)) | (br_iu_flush == lit(1, width: 1))) | (iu_ierat_iu1_flush == lit(1, width: 1)))
    _hold_req_d_15 = (((cam_hit == lit(0, width: 1)) & (iu1_valid_q == lit(1, width: 1))) & (iu1_prefetch_q == lit(0, width: 1)))
    _hold_req_d_16 = ((_hold_req_d_15 & (iu_ierat_iu1_flush == lit(0, width: 1))) & (xu_iu_flush == lit(0, width: 1)))
    _hold_req_d_17 = (((_hold_req_d_16 & (br_iu_flush == lit(0, width: 1))) & (iu1_flush_enab_q == lit(0, width: 1))) & (iu2_n_flush_req_q == lit(0, width: 1)))
    _hold_req_d_18 = mux(((tlb_rel_val_q[4] == lit(1, width: 1)) & (ccr2_notlb_q == lit(0, width: 1))), lit(0, width: 1), mux((_hold_req_d_17 & (ccr2_notlb_q == lit(0, width: 1))), lit(1, width: 1), hold_req_q))
    _hold_req_d_19 = mux((_hold_req_d_14 & (tlb_req_inprogress_d == lit(0, width: 1))), lit(0, width: 1), _hold_req_d_18)
    hold_req_d <= mux((por_hold_req == lit(1, width: 1)), lit(1, width: 1), mux((ccr2_frat_paranoia_q[0] == lit(1, width: 1)), lit(0, width: 1), _hold_req_d_19))
    _tlb_miss_d_20 = (((ccr2_notlb_q != lit(0, width: 1)) | (por_seq_q != lit(0, width: 3))) | (ccr2_frat_paranoia_q[0] == lit(1, width: 1)))
    _tlb_miss_d_21 = (((iu1_valid_q == lit(1, width: 1)) & (iu_ierat_iu1_flush == lit(0, width: 1))) & (xu_iu_flush == lit(0, width: 1)))
    _tlb_miss_d_22 = (((_tlb_miss_d_21 & (br_iu_flush == lit(0, width: 1))) & (iu1_flush_enab_q == lit(0, width: 1))) & (iu2_n_flush_req_q == lit(0, width: 1)))
    _tlb_miss_d_23 = (((tlb_rel_val_q[4] == lit(1, width: 1)) & (tlb_rel_val_q[0] == lit(0, width: 1))) & (tlb_miss_q == lit(0, width: 1)))
    _tlb_miss_d_24 = mux((_tlb_miss_d_22 & (tlb_miss_q == lit(1, width: 1))), lit(0, width: 1), mux((_tlb_miss_d_23 & (tlb_flushed_q == lit(0, width: 1))), hold_req_q, tlb_miss_q))
    _tlb_miss_d_25 = mux(((xu_iu_flush == lit(1, width: 1)) | (br_iu_flush == lit(1, width: 1))), lit(0, width: 1), _tlb_miss_d_24)
    tlb_miss_d <= mux(_tlb_miss_d_20, lit(0, width: 1), _tlb_miss_d_25)
    tlb_flushed_d <= mux(((tlb_req_inprogress_d == lit(1, width: 1)) & _hold_req_d_14), lit(1, width: 1), mux((tlb_rel_val_q[4] == lit(1, width: 1)), lit(0, width: 1), tlb_flushed_q))
    _tlb_req_inprogress_d_26 = (((ccr2_frat_paranoia_q[0] == lit(1, width: 1)) | (por_hold_req == lit(1, width: 1))) | (ccr2_notlb_q != lit(0, width: 1)))
    _tlb_req_inprogress_d_27 = (((xu_iu_flush == lit(0, width: 1)) & (br_iu_flush == lit(0, width: 1))) & (iu2_valid_q == lit(1, width: 1)))
    _tlb_req_inprogress_d_28 = (((iu2_tlbreq_q == lit(1, width: 1)) & (iu2_valid_q == lit(1, width: 1))) & (ccr2_notlb_q == lit(0, width: 1)))
    _tlb_req_inprogress_d_29 = mux((_tlb_req_inprogress_d_27 & (hold_req_q == lit(0, width: 1))), lit(0, width: 1), mux(_tlb_req_inprogress_d_28, lit(1, width: 1), tlb_req_inprogress_q))
    tlb_req_inprogress_d <= mux((_tlb_req_inprogress_d_26 | (tlb_rel_val_q[4] == lit(1, width: 1))), lit(0, width: 1), _tlb_req_inprogress_d_29)
    _iu2_tlbreq_d_30 = (((cam_hit == lit(0, width: 1)) & (iu1_flush_enab_q == lit(0, width: 1))) & (ccr2_notlb_q == lit(0, width: 1)))
    _iu2_tlbreq_d_31 = ((_iu2_tlbreq_d_30 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & (iu_ierat_iu1_back_inv == lit(0, width: 1)))
    _iu2_tlbreq_d_32 = (((iu1_valid_q & (~iu_ierat_iu1_flush)) & (~(xu_iu_flush | br_iu_flush))) & (~iu2_n_flush_req_q))
    iu2_tlbreq_d <= ((_iu2_tlbreq_d_31 & (iu1_prefetch_q == lit(0, width: 1))) & (reduce_or(((_iu2_tlbreq_d_32 & (~tlb_miss_q)) & (~hold_req_q))) == lit(1, width: 1)))
    snoop_attr_d <= mux((snoop_val_q[2] == lit(0, width: 1)), mm_iu_ierat_snoop_attr, snoop_attr_q)
    snoop_addr_d <= mux((snoop_val_q[2] == lit(0, width: 1)), mm_iu_ierat_snoop_vpn, snoop_addr_q)
    iu_mm_ierat_snoop_ack <= snoop_val_q[0]
    ex6_ieratwe_ws3 <= (((reduce_or(ex6_valid_q) & ex6_ttype_q[1]) & (ex6_ws_q == lit(3, width: 2))) & (ex6_tlbsel_q == lit(2, width: 2)))
    watermark_d <= mux((ex6_ieratwe_ws3 == lit(1, width: 1)), ex6_data_in_q[3..0], watermark_q)
    _eptr_d_33 = (((ex6_ieratwe_ws3 == lit(1, width: 1)) | (csinv_complete == lit(1, width: 1))) & (mmucr1_q[8] == lit(1, width: 1)))
    _eptr_d_34 = (((reduce_or(ex6_valid_q) == lit(1, width: 1)) & (ex6_ttype_q[1] == lit(1, width: 1))) & (ex6_ws_q == lit(0, width: 2)))
    _eptr_d_35 = (((tlb_rel_val_q[4..1] != lit(0, width: 4)) & (tlb_rel_val_q[0] == lit(1, width: 1))) & (tlb_rel_data_q[66] == lit(1, width: 1)))
    _eptr_d_36 = (((_eptr_d_34 & (ex6_tlbsel_q == lit(2, width: 2))) & (mmucr1_q[8] == lit(1, width: 1))) | (_eptr_d_35 & (mmucr1_q[8] == lit(1, width: 1))))
    _eptr_d_37 = mux((((eptr_q == lit(15, width: 4)) | (eptr_q == watermark_q)) & _eptr_d_36), lit(0, width: 4), mux(_eptr_d_36, eptr_p1, eptr_q))
    eptr_d <= mux(_eptr_d_33, lit(0, width: 4), _eptr_d_37)
    eptr_p1 <= case_expr(eptr_q, {
      0 => lit(1, width: 4),
      1 => lit(2, width: 4),
      2 => lit(3, width: 4),
      3 => lit(4, width: 4),
      4 => lit(5, width: 4),
      5 => lit(6, width: 4),
      6 => lit(7, width: 4),
      7 => lit(8, width: 4),
      8 => lit(9, width: 4),
      9 => lit(10, width: 4),
      10 => lit(11, width: 4),
      11 => lit(12, width: 4),
      12 => lit(13, width: 4),
      13 => lit(14, width: 4),
      14 => lit(15, width: 4)
    }, default: lit(0, width: 4), width: 4)
    lru_way_is_written <= (lru_way_encode == ex6_ra_entry_q)
    lru_way_is_hit_entry <= (lru_way_encode == iu1_first_hit_entry)
    entry_valid_watermarked <= (entry_valid_q | lru_watermark_mask)
    por_wr_cam_val <= case_expr(por_seq_q, {
      0 => lit(0, width: 2),
      1 => lit(0, width: 2),
      3 => lit(3, width: 2),
      2 => lit(0, width: 2),
      6 => lit(3, width: 2)
    }, default: lit(0, width: 2), width: 2)
    por_wr_array_val <= case_expr(por_seq_q, {
      0 => lit(0, width: 2),
      1 => lit(0, width: 2),
      3 => lit(3, width: 2),
      2 => lit(0, width: 2),
      6 => lit(3, width: 2)
    }, default: lit(0, width: 2), width: 2)
    _por_wr_cam_data_38 = cat(
      bcfg_epn_0to15_latch_q, bcfg_epn_16to31_latch_q, bcfg_epn_32to47_latch_q,
      bcfg_epn_48to51_latch_q
    )
    por_wr_cam_data <= case_expr(por_seq_q, {
      0 => lit(0, width: 84),
      1 => lit(0, width: 84),
      3 => cat(_por_wr_cam_data_38, lit(0x1f8001e0, width: 32)),
      2 => lit(0, width: 84),
      6 => lit(0x1f9001e0, width: 84)
    }, default: lit(0, width: 84), width: 84)
    _por_wr_array_data_39 = cat(
      cat(bcfg_rpn_22to31_latch_q, bcfg_rpn_32to47_latch_q, bcfg_rpn_48to51_latch_q),
      lit(0, width: 6), bcfg_attr_latch_q[4..1], lit(5, width: 4), bcfg_attr_latch_q[0],
      lit(0x220400, width: 23)
    )
    _por_wr_array_data_40 = cat(
      bcfg_rpn_22to31_latch_q, cat(bcfg_rpn2_32to47_latch_q, bcfg_rpn2_48to51_latch_q),
      lit(0, width: 6), bcfg_attr_latch_q[4..1], lit(5, width: 4), bcfg_attr_latch_q[0],
      lit(0x220500, width: 23)
    )
    por_wr_array_data <= case_expr(por_seq_q, {
      0 => lit(0, width: 68),
      1 => lit(0, width: 68),
      3 => _por_wr_array_data_39,
      2 => lit(0, width: 68),
      6 => _por_wr_array_data_40
    }, default: lit(0, width: 68), width: 68)
    por_wr_entry <= case_expr(por_seq_q, {
      0 => lit(0, width: 4),
      1 => lit(0, width: 4),
      3 => lit(14, width: 4),
      2 => lit(0, width: 4),
      6 => lit(15, width: 4)
    }, default: lit(0, width: 4), width: 4)
    por_hold_req <= case_expr(por_seq_q, {
      0 => init_alias.replicate(1),
      1 => lit(1, width: 1),
      3 => lit(1, width: 1),
      2 => lit(1, width: 1),
      6 => lit(1, width: 1)
    }, default: (por_seq_q == lit(4, width: 3)), width: 1)
    por_seq_d <= case_expr(por_seq_q, {
      0 => mux((init_alias == lit(1, width: 1)), lit(1, width: 3), lit(0, width: 3)),
      1 => lit(3, width: 3),
      3 => lit(2, width: 3),
      2 => lit(6, width: 3),
      6 => lit(4, width: 3),
      4 => lit(5, width: 3),
      5 => lit(7, width: 3),
      7 => mux((init_alias == lit(0, width: 1)), lit(0, width: 3), lit(7, width: 3))
    }, default: lit(0, width: 3), width: 3)
    _cam_pgsize_41 = ((lit(6, width: 3) & (ex6_data_in_q[7..4] == lit(10, width: 4)).replicate(3)) | (lit(7, width: 3) & (ex6_data_in_q[7..4] == lit(7, width: 4)).replicate(3)))
    _cam_pgsize_42 = ((_cam_pgsize_41 | (lit(5, width: 3) & (ex6_data_in_q[7..4] == lit(5, width: 4)).replicate(3))) | (lit(3, width: 3) & (ex6_data_in_q[7..4] == lit(3, width: 4)).replicate(3)))
    _cam_pgsize_43 = (((ex6_data_in_q[7..4] == lit(10, width: 4)) | (ex6_data_in_q[7..4] == lit(7, width: 4))) | (ex6_data_in_q[7..4] == lit(5, width: 4)))
    _cam_pgsize_44 = (lit(1, width: 3) & (~(_cam_pgsize_43 | (ex6_data_in_q[7..4] == lit(3, width: 4)))).replicate(3))
    cam_pgsize <= (_cam_pgsize_42 | _cam_pgsize_44)
    _ws0_pgsize_45 = ((lit(10, width: 4) & (rd_cam_data[30..28] == lit(6, width: 3)).replicate(4)) | (lit(7, width: 4) & (rd_cam_data[30..28] == lit(7, width: 3)).replicate(4)))
    _ws0_pgsize_46 = ((_ws0_pgsize_45 | (lit(5, width: 4) & (rd_cam_data[30..28] == lit(5, width: 3)).replicate(4))) | (lit(3, width: 4) & (rd_cam_data[30..28] == lit(3, width: 3)).replicate(4)))
    ws0_pgsize <= (_ws0_pgsize_46 | (lit(1, width: 4) & (rd_cam_data[30..28] == lit(1, width: 3)).replicate(4)))
    csinv_complete <= reduce_or(cp_ic_csinv_comp_q[1..0])
    rd_val <= ((reduce_or(ex2_valid_q) & ex2_ttype_q[2]) & (ex2_tlbsel_q == lit(2, width: 2)))
    _rw_entry_47 = ((por_wr_entry & reduce_or(por_seq_q).replicate(4)) | (eptr_q & ((reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_val_q[0]) & mmucr1_q[8]).replicate(4)))
    _rw_entry_48 = (lru_way_encode & ((reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_val_q[0]) & (~mmucr1_q[8])).replicate(4))
    _rw_entry_49 = (((reduce_or(ex6_valid_q) & ex6_ttype_q[1]) & (ex6_tlbsel_q == lit(2, width: 2))) & (~tlb_rel_val_q[0]))
    _rw_entry_50 = (((_rw_entry_47 | _rw_entry_48) | (eptr_q & (_rw_entry_49 & mmucr1_q[8]).replicate(4))) | (ex6_ra_entry_q & (_rw_entry_49 & (~mmucr1_q[8])).replicate(4)))
    _rw_entry_51 = ((reduce_or(ex2_valid_q) & ex2_ttype_q[2]) & (~((reduce_or(ex6_valid_q) & ex6_ttype_q[1]) & (ex6_tlbsel_q == lit(2, width: 2)))))
    rw_entry <= (_rw_entry_50 | (ex2_ra_entry_q & (_rw_entry_51 & (~tlb_rel_val_q[0])).replicate(4)))
    _wr_cam_val_52 = mux(((tlb_rel_val_q[4..1] != lit(0, width: 4)) & (tlb_rel_val_q[0] == lit(1, width: 1))), tlb_rel_data_q[66].replicate(2), mux((_eptr_d_34 & (ex6_tlbsel_q == lit(2, width: 2))), lit(3, width: 2), lit(0, width: 2)))
    wr_cam_val <= mux((por_seq_q != lit(0, width: 3)), por_wr_cam_val, mux((csinv_complete == lit(1, width: 1)), lit(0, width: 2), _wr_cam_val_52))
    _wr_val_early_53 = (((reduce_or(ex5_valid_q) & ex5_ttype_q[1]) & (ex5_ws_q == lit(0, width: 2))) & (ex5_tlbsel_q == lit(2, width: 2)))
    wr_val_early <= (((reduce_or(por_seq_q) | reduce_or(tlb_req_inprogress_q)) | _wr_val_early_53) | _iu1_flush_enab_d_10)
    _wr_cam_data_54 = cat(
      tlb_rel_data_q[131..67], tlb_rel_data_q[9..0], tlb_rel_cmpmask, tlb_rel_xbitmask,
      tlb_rel_maskpar
    )
    _wr_cam_data_55 = ((((tlb_rel_val_q[4] | tlb_rel_val_q[3]) | tlb_rel_val_q[2]) | tlb_rel_val_q[1]) & tlb_rel_val_q[0])
    _wr_cam_data_56 = ((por_wr_cam_data & ((por_seq_q[2] | por_seq_q[1]) | por_seq_q[0]).replicate(84)) | (_wr_cam_data_54 & _wr_cam_data_55.replicate(84)))
    _wr_cam_data_57 = ((cat(ex6_data_in_q[3..2], lit(0, width: 2)) & (~mmucr1_q[0]).replicate(4)) | (ex6_pid_q[11..8] & mmucr1_q[0].replicate(4)))
    _wr_cam_data_58 = ((ex6_data_in_q[11..10] & (~mmucr1_q[1]).replicate(2)) | (ex6_pid_q[13..12] & mmucr1_q[1].replicate(2)))
    _wr_cam_data_59 = cat(
      (ex6_data_in_q[63..32] & ex6_state_q[0].replicate(32)), ex6_data_in_q[31..12], ex6_data_in_q[8],
      cam_pgsize, ex6_data_in_q[9], _wr_cam_data_57, _wr_cam_data_58, ex6_extclass_q,
      ex6_state_q[2..1], ex6_pid_q[7..0], ex6_data_cmpmask, ex6_data_xbitmask, ex6_data_maskpar
    )
    _wr_cam_data_60 = ((((reduce_or(ex6_valid_q) & ex6_ttype_q[1]) & (~ex6_ws_q[1])) & (~ex6_ws_q[0])) & (~tlb_rel_val_q[0]))
    wr_cam_data <= (_wr_cam_data_56 | (_wr_cam_data_59 & _wr_cam_data_60.replicate(84)))
    _iu1_multihit_b_61 = (((iu1_multihit_b_pt_15_15 | iu1_multihit_b_pt_14_14) | iu1_multihit_b_pt_13_13) | iu1_multihit_b_pt_12_12)
    _iu1_multihit_b_62 = (((_iu1_multihit_b_61 | iu1_multihit_b_pt_11_11) | iu1_multihit_b_pt_10_10) | iu1_multihit_b_pt_9_9)
    _iu1_multihit_b_63 = (((_iu1_multihit_b_62 | iu1_multihit_b_pt_8_8) | iu1_multihit_b_pt_7_7) | iu1_multihit_b_pt_6_6)
    _iu1_multihit_b_64 = (((_iu1_multihit_b_63 | iu1_multihit_b_pt_5_5) | iu1_multihit_b_pt_4_4) | iu1_multihit_b_pt_3_3)
    iu1_multihit_b <= (((_iu1_multihit_b_64 | iu1_multihit_b_pt_2_2) | iu1_multihit_b_pt_1_1) | iu1_multihit_b_pt_0_0)
    tlb_rel_maskpar <= ((cam_mask_bits_pt_7_7 | cam_mask_bits_pt_5_5) | cam_mask_bits_pt_3_3)
    ex6_data_maskpar <= ((cam_mask_bits_pt_18_18 | cam_mask_bits_pt_16_16) | cam_mask_bits_pt_13_13)
    wr_array_val <= mux((por_seq_q != lit(0, width: 3)), por_wr_array_val, mux((csinv_complete == lit(1, width: 1)), lit(0, width: 2), _wr_cam_val_52))
    _wr_array_data_nopar_65 = cat(
      ex6_rpn_holdreg[41..12], ex6_rpn_holdreg[47..46], ex6_rpn_holdreg[55..53], lit(0, width: 1),
      ex6_rpn_holdreg[51..48], ex6_rpn_holdreg[11..7], ex6_rpn_holdreg[5..0]
    )
    _wr_array_data_nopar_66 = mux(((tlb_rel_val_q[4..1] != lit(0, width: 4)) & (tlb_rel_val_q[0] == lit(1, width: 1))), cat(tlb_rel_data_q[61..30], tlb_rel_data_q[28..10]), mux(_eptr_d_34, _wr_array_data_nopar_65, lit(0, width: 51)))
    wr_array_data_nopar <= mux((por_seq_q != lit(0, width: 3)), por_wr_array_data[67..17], _wr_array_data_nopar_66)
    _iu2_cmp_data_parerr_epn_67 = cat(
      iu2_cmp_data_calc_par_17_17, iu2_cmp_data_calc_par_16_16, iu2_cmp_data_calc_par_15_15,
      iu2_cmp_data_calc_par_14_14, iu2_cmp_data_calc_par_13_13, iu2_cmp_data_calc_par_12_12,
      iu2_cmp_data_calc_par_11_11, iu2_cmp_data_calc_par_10_10, iu2_cmp_data_calc_par_9_9,
      iu2_cmp_data_calc_par_8_8, iu2_cmp_data_calc_par_7_7
    )
    iu2_cmp_data_parerr_epn <= reduce_or((_iu2_cmp_data_parerr_epn_67 ^ cat(iu2_cam_cmp_data_q[0], iu2_array_cmp_data_q[16..7])))
    _iu2_cmp_data_parerr_rpn_68 = cat(
      iu2_cmp_data_calc_par_6_6, iu2_cmp_data_calc_par_5_5, iu2_cmp_data_calc_par_4_4,
      iu2_cmp_data_calc_par_3_3, iu2_cmp_data_calc_par_2_2, iu2_cmp_data_calc_par_1_1,
      iu2_cmp_data_calc_par_0_0
    )
    iu2_cmp_data_parerr_rpn <= reduce_or((_iu2_cmp_data_parerr_rpn_68 ^ iu2_array_cmp_data_q[6..0]))
    _ex4_rd_data_parerr_epn_69 = cat(
      ex4_rd_data_calc_par_17_17, ex4_rd_data_calc_par_16_16, ex4_rd_data_calc_par_15_15,
      ex4_rd_data_calc_par_14_14, ex4_rd_data_calc_par_13_13, ex4_rd_data_calc_par_12_12,
      ex4_rd_data_calc_par_11_11, ex4_rd_data_calc_par_10_10, ex4_rd_data_calc_par_9_9,
      ex4_rd_data_calc_par_8_8, ex4_rd_data_calc_par_7_7
    )
    ex4_rd_data_parerr_epn <= reduce_or((_ex4_rd_data_parerr_epn_69 ^ cat(ex4_rd_cam_data_q[0], ex4_rd_array_data_q[16..7])))
    _ex4_rd_data_parerr_rpn_70 = cat(
      ex4_rd_data_calc_par_6_6, ex4_rd_data_calc_par_5_5, ex4_rd_data_calc_par_4_4,
      ex4_rd_data_calc_par_3_3, ex4_rd_data_calc_par_2_2, ex4_rd_data_calc_par_1_1,
      ex4_rd_data_calc_par_0_0
    )
    ex4_rd_data_parerr_rpn <= reduce_or((_ex4_rd_data_parerr_rpn_70 ^ ex4_rd_array_data_q[6..0]))
    flash_invalidate <= ((por_seq_q == lit(1, width: 3)) | mchk_flash_inv_enab)
    _comp_invalidate_71 = mux(((tlb_rel_val_q[4..1] != lit(0, width: 4)) & (tlb_rel_val_q[0] == lit(1, width: 1))), lit(0, width: 1), (snoop_val_q[2..1] == lit(3, width: 2)))
    comp_invalidate <= mux((csinv_complete == lit(1, width: 1)), lit(1, width: 1), _comp_invalidate_71)
    _comp_request_72 = ((csinv_complete | ((snoop_val_q[2] & snoop_val_q[1]) & (~reduce_or(tlb_rel_val_q[4..1])))) | ex1_ieratsx)
    comp_request <= (_comp_request_72 | iu_ierat_iu0_val)
    comp_addr_mux1 <= ((snoop_addr_q & (snoop_val_q[2] & snoop_val_q[1]).replicate(52)) | (xu_iu_rb & ((~(snoop_val_q[2] & snoop_val_q[1])) & ex1_ieratsx).replicate(52)))
    comp_addr_mux1_sel <= ((snoop_val_q[2] & snoop_val_q[1]) | (ex1_ieratsx & snoop_val_q[1]))
    comp_addr <= ((comp_addr_mux1 & comp_addr_mux1_sel.replicate(52)) | (iu_ierat_iu0_ifar & (~comp_addr_mux1_sel).replicate(52)))
    _iu_xu_ierat_ex2_flush_d_73 = ((ex1_valid_q & (~xu_ex1_flush)) & (ex1_ieratsx & (csinv_complete | (~snoop_val_q[1]))).replicate(1))
    _iu_xu_ierat_ex2_flush_d_74 = ((ex1_valid_q & (~xu_ex1_flush)) & (((ex1_ieratre | ex1_ieratwe) | ex1_ieratsx) & tlb_rel_act_q).replicate(1))
    iu_xu_ierat_ex2_flush_d <= (_iu_xu_ierat_ex2_flush_d_73 | _iu_xu_ierat_ex2_flush_d_74)
    iu_xu_ord_n_flush_req <= reduce_or(iu_xu_ierat_ex2_flush_q)
    comp_pgsize <= case_expr(snoop_attr_q[11..8], {
      10 => lit(6, width: 3),
      7 => lit(7, width: 3),
      5 => lit(5, width: 3),
      3 => lit(3, width: 3)
    }, default: lit(1, width: 3), width: 3)
    pgsize_enable <= mux((csinv_complete == lit(1, width: 1)), lit(0, width: 1), ((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[25..22] == lit(3, width: 4))))
    _comp_class_75 = ((snoop_attr_q[5..4] & ((snoop_val_q[2] & snoop_val_q[1]) & mmucr1_q[1]).replicate(2)) | (snoop_attr_q[23..22] & ((snoop_val_q[2] & snoop_val_q[1]) & (~mmucr1_q[1])).replicate(2)))
    _comp_class_76 = (ex1_pid_q[13..12] & (((~(snoop_val_q[2] & snoop_val_q[1])) & mmucr1_q[1]) & ex1_ieratsx).replicate(2))
    _comp_class_77 = (iu1_pid_d[13..12] & (((~(snoop_val_q[2] & snoop_val_q[1])) & mmucr1_q[1]) & (~ex1_ieratsx)).replicate(2))
    comp_class <= ((_comp_class_75 | _comp_class_76) | _comp_class_77)
    _comp_state_78 = (snoop_attr_q[21..20] & (((snoop_val_q[2] & snoop_val_q[1]) & (~snoop_attr_q[24])) & snoop_attr_q[23]).replicate(2))
    _comp_state_79 = (_comp_state_78 | (ex1_state_q[2..1] & ((~(snoop_val_q[2] & snoop_val_q[1])) & ex1_ieratsx).replicate(2)))
    _comp_state_80 = (cat(iu1_state_d_2_2, iu1_state_d_1_1) & ((~(snoop_val_q[2] & snoop_val_q[1])) & (~ex1_ieratsx)).replicate(2))
    comp_state <= (_comp_state_79 | _comp_state_80)
    _comp_pid_81 = ((((reduce_or(ex1_valid_q) & ex1_ttype_q[0]) & ex1_tlbsel_q[1]) & (~ex1_tlbsel_q[0])) & (~(snoop_val_q[2] & snoop_val_q[1])))
    _comp_pid_82 = ((snoop_attr_q[19..12] & (snoop_val_q[2] & snoop_val_q[1]).replicate(8)) | (ex1_pid_q[7..0] & _comp_pid_81.replicate(8)))
    _comp_pid_83 = ((~(((reduce_or(ex1_valid_q) & ex1_ttype_q[0]) & ex1_tlbsel_q[1]) & (~ex1_tlbsel_q[0]))) & (~(snoop_val_q[2] & snoop_val_q[1])))
    comp_pid <= (_comp_pid_82 | (iu1_pid_d[7..0] & _comp_pid_83.replicate(8)))
    _pid_enable_84 = (((((snoop_val_q[2] & snoop_val_q[1]) & (~snoop_attr_q[24])) & snoop_attr_q[22]) | _comp_pid_81) | (iu_ierat_iu0_val & (~(snoop_val_q[2] & snoop_val_q[1]))))
    pid_enable <= ((~csinv_complete) & _pid_enable_84)
    _ex4_data_out_d_85 = cat(
      lit(0, width: 32), rd_cam_data[51..32], (rd_cam_data[22..21] & (~mmucr1_q[1]).replicate(2)),
      rd_cam_data[27], rd_cam_data[31], ws0_pgsize, (rd_cam_data[26..25] | mmucr1_q[0].replicate(2)),
      lit(0, width: 2)
    )
    _ex4_data_out_d_86 = ((((reduce_or(ex3_valid_q) & ex3_ttype_q[2]) & (~ex3_ws_q[1])) & (~ex3_ws_q[0])) & (~ex3_state_q[0]))
    _ex4_data_out_d_87 = ((((reduce_or(ex3_valid_q) & ex3_ttype_q[2]) & (~ex3_ws_q[1])) & ex3_ws_q[0]) & (~ex3_state_q[0]))
    _ex4_data_out_d_88 = (cat(lit(0, width: 32), rd_array_data[57..38], lit(0, width: 2), rd_array_data[67..58]) & _ex4_data_out_d_87.replicate(64))
    _ex4_data_out_d_89 = cat(
      lit(0, width: 32), lit(0, width: 8), rd_array_data[35..33], lit(0, width: 1),
      rd_array_data[31..28], rd_array_data[37..36], lit(0, width: 2), rd_array_data[27..23],
      lit(0, width: 1), rd_array_data[22..17]
    )
    _ex4_data_out_d_90 = ((((reduce_or(ex3_valid_q) & ex3_ttype_q[2]) & ex3_ws_q[1]) & (~ex3_ws_q[0])) & (~ex3_state_q[0]))
    _ex4_data_out_d_91 = (((_ex4_data_out_d_85 & _ex4_data_out_d_86.replicate(64)) | _ex4_data_out_d_88) | (_ex4_data_out_d_89 & _ex4_data_out_d_90.replicate(64)))
    _ex4_data_out_d_92 = cat(
      rd_cam_data[83..32], (rd_cam_data[22..21] & (~mmucr1_q[1]).replicate(2)), rd_cam_data[27],
      rd_cam_data[31], ws0_pgsize, (rd_cam_data[26..25] | mmucr1_q[0].replicate(2)), lit(0, width: 2)
    )
    _ex4_data_out_d_93 = ((((reduce_or(ex3_valid_q) & ex3_ttype_q[2]) & (~ex3_ws_q[1])) & (~ex3_ws_q[0])) & ex3_state_q[0])
    _ex4_data_out_d_94 = cat(
      lit(0, width: 8), rd_array_data[35..33], lit(0, width: 1), rd_array_data[31..28],
      rd_array_data[37..36], lit(0, width: 4), rd_array_data[67..38], rd_array_data[27..23],
      lit(0, width: 1), rd_array_data[22..17]
    )
    _ex4_data_out_d_95 = ((((reduce_or(ex3_valid_q) & ex3_ttype_q[2]) & (~ex3_ws_q[1])) & ex3_ws_q[0]) & ex3_state_q[0]).replicate(64)
    _ex4_data_out_d_96 = ((_ex4_data_out_d_91 | (_ex4_data_out_d_92 & _ex4_data_out_d_93.replicate(64))) | (_ex4_data_out_d_94 & _ex4_data_out_d_95))
    _ex4_data_out_d_97 = ((((reduce_or(ex3_valid_q) & ex3_ttype_q[2]) & ex3_ws_q[1]) & ex3_ws_q[0]) & mmucr1_q[8]).replicate(64)
    _ex4_data_out_d_98 = ((((reduce_or(ex3_valid_q) & ex3_ttype_q[2]) & ex3_ws_q[1]) & ex3_ws_q[0]) & (~mmucr1_q[8])).replicate(64)
    _ex4_data_out_d_99 = ((_ex4_data_out_d_96 | (cat(lit(0, width: 60), eptr_q) & _ex4_data_out_d_97)) | (cat(lit(0, width: 60), lru_way_encode) & _ex4_data_out_d_98))
    _ex4_data_out_d_100 = (cat(lit(0, width: 50), ex3_eratsx_data_q[5..4], lit(0, width: 8), ex3_eratsx_data_q[3..0]) & (reduce_or(ex3_valid_q) & ex3_ttype_q[0]).replicate(64))
    ex4_data_out_d <= (_ex4_data_out_d_99 | _ex4_data_out_d_100)
    bypass_mux_enab_np1 <= ((ccr2_frat_paranoia_q[0] | iu_ierat_iu1_back_inv) | an_ac_grffence_en_dc)
    ierat_iu_iu2_miss <= iu2_miss_sig
    ierat_iu_iu2_multihit <= iu2_multihit_sig
    ierat_iu_iu2_isi <= iu2_isi_sig
    ierat_iu_hold_req <= hold_req_q
    ierat_iu_iu2_flush_req <= iu2_n_flush_req_q
    iu_xu_ex4_data <= ex4_data_out_q
    iu_mm_ierat_req <= iu2_tlbreq_q
    iu_mm_ierat_req_nonspec <= iu2_nonspec_q
    iu_mm_ierat_thdid <= iu2_valid_q
    iu_mm_ierat_state <= iu2_state_q
    iu_mm_ierat_tid <= iu2_pid_q
    iu_mm_ierat_flush <= iu_mm_ierat_flush_q
    iu_mm_ierat_mmucr0 <= cat(ex6_extclass_q, ex6_state_q[2..1], ex6_pid_q)
    _iu_mm_ierat_mmucr0_we_101 = (((ex6_ttype_q[2] == lit(1, width: 1)) & (ex6_ws_q == lit(0, width: 2))) & (ex6_tlbsel_q == lit(2, width: 2)))
    iu_mm_ierat_mmucr0_we <= mux(_iu_mm_ierat_mmucr0_we_101, ex6_valid_q, lit(0, width: 1))
    iu_mm_ierat_mmucr1 <= ex6_ieen_q[3..0]
    iu_mm_ierat_mmucr1_we <= ex6_ieen_q[4]
    iu2_perf_itlb_d <= iu1_valid_q
    iu_mm_perf_itlb <= (iu2_perf_itlb_q & iu2_miss_sig.replicate(1))
    iu_pc_err_ierat_parity_d <= iu2_parerr_sig
    iu_pc_err_ierat_multihit_d <= iu2_multihit_sig
    ierat_iu_iu2_rpn <= rpn_np2
    ierat_iu_iu2_wimge <= attr_np2[10..6]
    ierat_iu_iu2_u <= attr_np2[14..11]
    ierat_iu_cam_change <= lru_update_event_q[0]
    lcb_lclk <= lit(0, width: 1)
    lcb_dclk <= lit(0, width: 1)
    pc_cfg_slp_sl_thold_0_b <= (~pc_cfg_slp_sl_thold_0)
    pc_cfg_slp_sl_force <= pc_sg_0
    _siv_0_102 = cat(
      ex1_ttype_latch_scout, ex1_ws_latch_scout, ex1_ra_entry_latch_scout, ex1_state_latch_scout,
      ex1_pid_latch_scout, ex1_extclass_latch_scout, ex1_tlbsel_latch_scout, ex2_valid_latch_scout,
      ex2_ttype_latch_scout, ex2_ws_latch_scout, ex2_ra_entry_latch_scout, ex2_state_latch_scout,
      ex2_pid_latch_scout, ex2_extclass_latch_scout, ex2_tlbsel_latch_scout, ex3_valid_latch_scout,
      ex3_ttype_latch_scout, ex3_ws_latch_scout, ex3_ra_entry_latch_scout, ex3_state_latch_scout,
      ex3_pid_latch_scout, ex3_extclass_latch_scout, ex3_tlbsel_latch_scout,
      ex3_eratsx_data_latch_scout, ex4_valid_latch_scout, ex4_ttype_latch_scout, ex4_ws_latch_scout,
      ex4_ra_entry_latch_scout, ex4_state_latch_scout, ex4_pid_latch_scout, ex4_extclass_latch_scout,
      ex4_tlbsel_latch_scout, ex4_data_out_latch_scout, ex5_valid_latch_scout, ex5_ttype_latch_scout,
      ex5_ws_latch_scout, ex5_ra_entry_latch_scout, ex5_state_latch_scout, ex5_pid_latch_scout,
      ex5_extclass_latch_scout, ex5_tlbsel_latch_scout, ex5_data_in_latch_scout,
      ex6_valid_latch_scout, ex6_ttype_latch_scout, ex6_ws_latch_scout, ex6_ra_entry_latch_scout,
      ex6_state_latch_scout, ex6_pid_latch_scout, ex6_extclass_latch_scout, ex6_tlbsel_latch_scout,
      ex6_data_in_latch_scout, iu1_flush_enab_latch_scout, iu2_n_flush_req_latch_scout,
      hold_req_latch_scout, tlb_miss_latch_scout, tlb_flushed_latch_scout,
      tlb_req_inprogress_latch_scout, iu1_valid_latch_scout, iu1_state_latch_scout,
      iu1_pid_latch_scout, iu1_nonspec_latch_scout, iu1_prefetch_latch_scout,
      iu2_prefetch_latch_scout, iu2_valid_latch_scout, iu2_state_latch_scout, iu2_pid_latch_scout,
      iu2_nonspec_latch_scout, iu2_miss_latch_scout, iu2_multihit_latch_scout, iu2_parerr_latch_scout,
      iu2_isi_latch_scout, iu2_tlbreq_latch_scout, iu2_perf_itlb_latch_scout,
      iu2_multihit_b_pt_latch_scout, iu2_first_hit_entry_pt_latch_scout, iu2_cam_cmp_data_latch_scout,
      iu2_array_cmp_data_latch_scout, ex4_rd_cam_data_latch_scout, ex4_rd_array_data_latch_scout,
      ex3_parerr_latch_scout, ex4_parerr_latch_scout, ex4_ieen_latch_scout, ex5_ieen_latch_scout,
      ex6_ieen_latch_scout, mmucr1_latch_scout, xhdl4_rpn_holdreg_0_rpn_holdreg_latch_scout,
      entry_valid_latch_scout, entry_match_latch_scout, watermark_latch_scout, eptr_latch_scout,
      lru_latch_scout, lru_update_event_latch_scout, lru_debug_latch_scout,
      iu_xu_ord_write_done_latch_scout, iu_xu_ord_read_done_latch_scout,
      iu_xu_ord_par_err_latch_scout, cp_ic_csinv_comp_latch_scout
    )
    siv_0 <= cat(_siv_0_102, ac_func_scan_in[1])
    _siv_1_103 = cat(
      snoop_val_latch_scout[1..0], spare_a_latch_scout, snoop_attr_latch_scout,
      snoop_addr_latch_scout, spare_b_latch_scout, por_seq_latch_scout, tlb_rel_val_latch_scout,
      tlb_rel_data_latch_scout, iu_mm_ierat_flush_latch_scout, iu_xu_ierat_ex2_flush_latch_scout,
      ccr2_frat_paranoia_latch_scout, ccr2_notlb_latch_scout, xucr4_mmu_mchk_latch_scout,
      mchk_flash_inv_latch_scout, ex7_valid_latch_scout, ex7_ttype_latch_scout,
      ex7_tlbsel_latch_scout, iu1_debug_latch_scout, iu2_debug_latch_scout, iu1_stg_act_latch_scout,
      iu2_stg_act_latch_scout, iu3_stg_act_latch_scout, ex1_stg_act_latch_scout,
      ex2_stg_act_latch_scout, ex3_stg_act_latch_scout, ex4_stg_act_latch_scout,
      ex5_stg_act_latch_scout, ex6_stg_act_latch_scout, ex7_stg_act_latch_scout,
      tlb_rel_act_latch_scout, snoop_act_latch_scout, iu_pc_err_ierat_multihit_latch_scout,
      iu_pc_err_ierat_parity_latch_scout, trace_bus_enable_latch_scout,
      an_ac_grffence_en_dc_latch_scout
    )
    siv_1 <= cat(_siv_1_103, ac_func_scan_in[0])
    _bsiv_104 = cat(
      bcfg_epn_0to15_latch_scan_out[14..0], bcfg_epn_16to31_latch_scan_out,
      bcfg_epn_32to47_latch_scan_out, bcfg_epn_48to51_latch_scan_out, bcfg_rpn_22to31_latch_scan_out,
      bcfg_rpn_32to47_latch_scan_out, bcfg_rpn_48to51_latch_scan_out, bcfg_attr_latch_scan_out,
      bcfg_rpn2_32to47_latch_scan_out, bcfg_rpn2_48to51_latch_scan_out, bcfg_spare_latch_scan_out
    )
    bsiv <= cat(_bsiv_104, ac_ccfg_scan_in)
    ac_ccfg_scan_out <= bcfg_epn_0to15_latch_scan_out[15]
    ierat_cam_lcb_mpw1_dc_b <= cam_mpw1_b[4..1]
    ierat_cam_lcb_delay_lclkr_dc <= cam_delay_lclkr[4..1]
    ex1_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex1_valid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex1_valid_latch_scin <= ex1_ttype_latch_scout[2]
    ex1_valid_q <= ex1_valid_latch_dout
    ex1_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex1_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex1_ttype_latch_scin <= cat(ex1_ttype_latch_scout[1..0], ex1_ws_latch_scout[1])
    ex1_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex1_ws_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex1_ws_latch_scin <= cat(ex1_ws_latch_scout[0], ex1_ra_entry_latch_scout[3])
    ex1_ws_q <= ex1_ws_latch_dout
    ex1_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex1_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex1_ra_entry_latch_scin <= cat(ex1_ra_entry_latch_scout[2..0], ex1_state_latch_scout[3])
    ex1_ra_entry_q <= ex1_ra_entry_latch_dout
    ex1_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex1_state_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex1_state_latch_scin <= cat(ex1_state_latch_scout[2..0], ex1_pid_latch_scout[13])
    ex1_state_q <= ex1_state_latch_dout
    ex1_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex1_pid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex1_pid_latch_scin <= cat(ex1_pid_latch_scout[12..0], ex1_extclass_latch_scout[1])
    ex1_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex1_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex1_extclass_latch_scin <= cat(ex1_extclass_latch_scout[0], ex1_tlbsel_latch_scout[1])
    ex1_extclass_q <= ex1_extclass_latch_dout
    ex1_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex1_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex1_tlbsel_latch_scin <= cat(ex1_tlbsel_latch_scout[0], ex2_valid_latch_scout)
    ex1_tlbsel_q <= ex1_tlbsel_latch_dout
    ex2_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex2_valid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex2_valid_latch_scin <= ex2_ttype_latch_scout[2]
    ex2_valid_q <= ex2_valid_latch_dout
    ex2_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex2_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex2_ttype_latch_scin <= cat(ex2_ttype_latch_scout[1..0], ex2_ws_latch_scout[1])
    ex2_ttype_q <= ex2_ttype_latch_dout
    ex2_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex2_ws_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex2_ws_latch_scin <= cat(ex2_ws_latch_scout[0], ex2_ra_entry_latch_scout[3])
    ex2_ws_q <= ex2_ws_latch_dout
    ex2_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex2_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex2_ra_entry_latch_scin <= cat(ex2_ra_entry_latch_scout[2..0], ex2_state_latch_scout[3])
    ex2_ra_entry_q <= ex2_ra_entry_latch_dout
    ex2_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex2_state_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex2_state_latch_scin <= cat(ex2_state_latch_scout[2..0], ex2_pid_latch_scout[13])
    ex2_state_q <= ex2_state_latch_dout
    ex2_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex2_pid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex2_pid_latch_scin <= cat(ex2_pid_latch_scout[12..0], ex2_extclass_latch_scout[1])
    ex2_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex2_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex2_extclass_latch_scin <= cat(ex2_extclass_latch_scout[0], ex2_tlbsel_latch_scout[1])
    ex2_extclass_q <= ex2_extclass_latch_dout
    ex2_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex2_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex2_tlbsel_latch_scin <= cat(ex2_tlbsel_latch_scout[0], ex3_valid_latch_scout)
    ex2_tlbsel_q <= ex2_tlbsel_latch_dout
    ex3_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_valid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_valid_latch_scin <= ex3_ttype_latch_scout[2]
    ex3_valid_q <= ex3_valid_latch_dout
    ex3_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_ttype_latch_scin <= cat(ex3_ttype_latch_scout[1..0], ex3_ws_latch_scout[1])
    ex3_ttype_q <= ex3_ttype_latch_dout
    ex3_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_ws_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_ws_latch_scin <= cat(ex3_ws_latch_scout[0], ex3_ra_entry_latch_scout[3])
    ex3_ws_q <= ex3_ws_latch_dout
    ex3_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_ra_entry_latch_scin <= cat(ex3_ra_entry_latch_scout[2..0], ex3_state_latch_scout[3])
    ex3_ra_entry_q <= ex3_ra_entry_latch_dout
    ex3_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_state_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_state_latch_scin <= cat(ex3_state_latch_scout[2..0], ex3_pid_latch_scout[13])
    ex3_state_q <= ex3_state_latch_dout
    ex3_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_pid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_pid_latch_scin <= cat(ex3_pid_latch_scout[12..0], ex3_extclass_latch_scout[1])
    ex3_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_extclass_latch_scin <= cat(ex3_extclass_latch_scout[0], ex3_tlbsel_latch_scout[1])
    ex3_extclass_q <= ex3_extclass_latch_dout
    ex3_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_tlbsel_latch_scin <= cat(ex3_tlbsel_latch_scout[0], ex3_eratsx_data_latch_scout[5])
    ex3_tlbsel_q <= ex3_tlbsel_latch_dout
    ex3_eratsx_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_eratsx_data_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_eratsx_data_latch_scin <= cat(ex3_eratsx_data_latch_scout[4..0], ex4_valid_latch_scout)
    ex3_eratsx_data_q <= ex3_eratsx_data_latch_dout
    ex4_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_valid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_valid_latch_scin <= ex4_ttype_latch_scout[2]
    ex4_valid_q <= ex4_valid_latch_dout
    ex4_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_ttype_latch_scin <= cat(ex4_ttype_latch_scout[1..0], ex4_ws_latch_scout[1])
    ex4_ttype_q <= ex4_ttype_latch_dout
    ex4_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_ws_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_ws_latch_scin <= cat(ex4_ws_latch_scout[0], ex4_ra_entry_latch_scout[3])
    ex4_ws_q <= ex4_ws_latch_dout
    ex4_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_ra_entry_latch_scin <= cat(ex4_ra_entry_latch_scout[2..0], ex4_state_latch_scout[3])
    ex4_ra_entry_q <= ex4_ra_entry_latch_dout
    ex4_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_state_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_state_latch_scin <= cat(ex4_state_latch_scout[2..0], ex4_pid_latch_scout[13])
    ex4_state_q <= ex4_state_latch_dout
    ex4_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_pid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_pid_latch_scin <= cat(ex4_pid_latch_scout[12..0], ex4_extclass_latch_scout[1])
    ex4_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_extclass_latch_scin <= cat(ex4_extclass_latch_scout[0], ex4_tlbsel_latch_scout[1])
    ex4_extclass_q <= ex4_extclass_latch_dout
    ex4_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_tlbsel_latch_scin <= cat(ex4_tlbsel_latch_scout[0], ex4_data_out_latch_scout[63])
    ex4_tlbsel_q <= ex4_tlbsel_latch_dout
    ex4_data_out_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_data_out_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_data_out_latch_scin <= cat(ex4_data_out_latch_scout[62..0], ex5_valid_latch_scout)
    ex4_data_out_q <= ex4_data_out_latch_dout
    ex5_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_valid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_valid_latch_scin <= ex5_ttype_latch_scout[2]
    ex5_valid_q <= ex5_valid_latch_dout
    ex5_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_ttype_latch_scin <= cat(ex5_ttype_latch_scout[1..0], ex5_ws_latch_scout[1])
    ex5_ttype_q <= ex5_ttype_latch_dout
    ex5_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_ws_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_ws_latch_scin <= cat(ex5_ws_latch_scout[0], ex5_ra_entry_latch_scout[3])
    ex5_ws_q <= ex5_ws_latch_dout
    ex5_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_ra_entry_latch_scin <= cat(ex5_ra_entry_latch_scout[2..0], ex5_state_latch_scout[3])
    ex5_ra_entry_q <= ex5_ra_entry_latch_dout
    ex5_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_state_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_state_latch_scin <= cat(ex5_state_latch_scout[2..0], ex5_pid_latch_scout[13])
    ex5_state_q <= ex5_state_latch_dout
    ex5_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_pid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_pid_latch_scin <= cat(ex5_pid_latch_scout[12..0], ex5_extclass_latch_scout[1])
    ex5_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_extclass_latch_scin <= cat(ex5_extclass_latch_scout[0], ex5_tlbsel_latch_scout[1])
    ex5_extclass_q <= ex5_extclass_latch_dout
    ex5_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_tlbsel_latch_scin <= cat(ex5_tlbsel_latch_scout[0], ex5_data_in_latch_scout[63])
    ex5_tlbsel_q <= ex5_tlbsel_latch_dout
    ex5_data_in_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_data_in_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_data_in_latch_scin <= cat(ex5_data_in_latch_scout[62..0], ex6_valid_latch_scout)
    ex5_data_in_q <= ex5_data_in_latch_dout
    ex6_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_valid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_valid_latch_scin <= ex6_ttype_latch_scout[2]
    ex6_valid_q <= ex6_valid_latch_dout
    ex6_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_ttype_latch_scin <= cat(ex6_ttype_latch_scout[1..0], ex6_ws_latch_scout[1])
    ex6_ttype_q <= ex6_ttype_latch_dout
    ex6_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_ws_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_ws_latch_scin <= cat(ex6_ws_latch_scout[0], ex6_ra_entry_latch_scout[3])
    ex6_ws_q <= ex6_ws_latch_dout
    ex6_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_ra_entry_latch_scin <= cat(ex6_ra_entry_latch_scout[2..0], ex6_state_latch_scout[3])
    ex6_ra_entry_q <= ex6_ra_entry_latch_dout
    ex6_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_state_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_state_latch_scin <= cat(ex6_state_latch_scout[2..0], ex6_pid_latch_scout[13])
    ex6_state_q <= ex6_state_latch_dout
    ex6_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_pid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_pid_latch_scin <= cat(ex6_pid_latch_scout[12..0], ex6_extclass_latch_scout[1])
    ex6_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_extclass_latch_scin <= cat(ex6_extclass_latch_scout[0], ex6_tlbsel_latch_scout[1])
    ex6_extclass_q <= ex6_extclass_latch_dout
    ex6_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_tlbsel_latch_scin <= cat(ex6_tlbsel_latch_scout[0], ex6_data_in_latch_scout[63])
    ex6_tlbsel_q <= ex6_tlbsel_latch_dout
    ex6_data_in_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_data_in_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_data_in_latch_scin <= cat(ex6_data_in_latch_scout[62..0], iu1_flush_enab_latch_scout)
    ex6_data_in_q <= ex6_data_in_latch_dout
    ex7_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex7_valid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex7_valid_latch_scin <= ex7_ttype_latch_scout[2]
    ex7_valid_q <= ex7_valid_latch_dout
    ex7_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex7_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex7_ttype_latch_scin <= cat(ex7_ttype_latch_scout[1..0], ex7_tlbsel_latch_scout[1])
    ex7_ttype_q <= ex7_ttype_latch_dout
    ex7_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex7_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex7_tlbsel_latch_scin <= cat(ex7_tlbsel_latch_scout[0], iu1_debug_latch_scout[10])
    ex7_tlbsel_q <= ex7_tlbsel_latch_dout
    iu1_flush_enab_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu1_flush_enab_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu1_flush_enab_latch_scin <= iu2_n_flush_req_latch_scout
    iu2_n_flush_req_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_n_flush_req_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_n_flush_req_latch_scin <= hold_req_latch_scout
    iu2_n_flush_req_q <= iu2_n_flush_req_latch_dout
    hold_req_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    hold_req_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    hold_req_latch_scin <= tlb_miss_latch_scout
    hold_req_q <= hold_req_latch_dout
    tlb_miss_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    tlb_miss_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    tlb_miss_latch_scin <= tlb_flushed_latch_scout
    tlb_miss_q <= tlb_miss_latch_dout
    tlb_flushed_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    tlb_flushed_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    tlb_flushed_latch_scin <= tlb_req_inprogress_latch_scout
    tlb_flushed_q <= tlb_flushed_latch_dout
    tlb_req_inprogress_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    tlb_req_inprogress_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    tlb_req_inprogress_latch_scin <= iu1_valid_latch_scout
    tlb_req_inprogress_q <= tlb_req_inprogress_latch_dout
    iu1_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu1_valid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu1_valid_latch_scin <= iu1_state_latch_scout[3]
    iu1_valid_q <= iu1_valid_latch_dout
    iu1_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu1_state_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu1_state_latch_scin <= cat(iu1_state_latch_scout[2..0], iu1_pid_latch_scout[13])
    iu1_state_q <= iu1_state_latch_dout
    iu1_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu1_pid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu1_pid_latch_scin <= cat(iu1_pid_latch_scout[12..0], iu1_nonspec_latch_scout)
    iu1_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu1_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu1_nonspec_latch_scin <= iu1_prefetch_latch_scout
    iu1_prefetch_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu1_prefetch_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu1_prefetch_latch_scin <= iu2_prefetch_latch_scout
    iu2_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_valid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_valid_latch_scin <= iu2_state_latch_scout[3]
    iu2_valid_q <= iu2_valid_latch_dout
    iu2_perf_itlb_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_perf_itlb_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_perf_itlb_latch_scin <= iu2_multihit_b_pt_latch_scout[15]
    iu2_perf_itlb_q <= iu2_perf_itlb_latch_dout
    iu2_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_state_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_state_latch_scin <= cat(iu2_state_latch_scout[2..0], iu2_pid_latch_scout[13])
    iu2_state_q <= iu2_state_latch_dout
    iu2_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_pid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_pid_latch_scin <= cat(iu2_pid_latch_scout[12..0], iu2_nonspec_latch_scout)
    iu2_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_nonspec_latch_scin <= iu2_miss_latch_scout[1]
    iu2_prefetch_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_prefetch_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_prefetch_latch_scin <= iu2_valid_latch_scout
    iu2_miss_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_miss_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_miss_latch_scin <= cat(iu2_miss_latch_scout[0], iu2_multihit_latch_scout[1])
    iu2_multihit_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_multihit_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_multihit_latch_scin <= cat(iu2_multihit_latch_scout[0], iu2_parerr_latch_scout[1])
    iu2_parerr_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_parerr_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_parerr_latch_scin <= cat(iu2_parerr_latch_scout[0], iu2_isi_latch_scout[5])
    iu2_isi_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_isi_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_isi_latch_scin <= cat(iu2_isi_latch_scout[4..0], iu2_tlbreq_latch_scout)
    iu2_tlbreq_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_tlbreq_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_tlbreq_latch_scin <= iu2_perf_itlb_latch_scout
    iu2_multihit_b_pt_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_multihit_b_pt_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_multihit_b_pt_latch_scin <= cat(iu2_multihit_b_pt_latch_scout[14..0], iu2_first_hit_entry_pt_latch_scout[14])
    iu2_first_hit_entry_pt_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_first_hit_entry_pt_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_first_hit_entry_pt_latch_scin <= cat(iu2_first_hit_entry_pt_latch_scout[13..0], iu2_cam_cmp_data_latch_scout[83])
    iu2_cam_cmp_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_cam_cmp_data_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_cam_cmp_data_latch_scin <= cat(iu2_cam_cmp_data_latch_scout[82..0], iu2_array_cmp_data_latch_scout[67])
    iu2_cam_cmp_data_q <= iu2_cam_cmp_data_latch_dout
    iu2_array_cmp_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_array_cmp_data_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_array_cmp_data_latch_scin <= cat(iu2_array_cmp_data_latch_scout[66..0], ex4_rd_cam_data_latch_scout[83])
    iu2_array_cmp_data_q <= iu2_array_cmp_data_latch_dout
    ex4_rd_cam_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_rd_cam_data_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_rd_cam_data_latch_scin <= cat(ex4_rd_cam_data_latch_scout[82..0], ex4_rd_array_data_latch_scout[67])
    ex4_rd_cam_data_q <= ex4_rd_cam_data_latch_dout
    ex4_rd_array_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_rd_array_data_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_rd_array_data_latch_scin <= cat(ex4_rd_array_data_latch_scout[66..0], ex3_parerr_latch_scout[1])
    ex4_rd_array_data_q <= ex4_rd_array_data_latch_dout
    ex3_parerr_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_parerr_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_parerr_latch_scin <= cat(ex3_parerr_latch_scout[0], ex4_parerr_latch_scout[3])
    ex4_parerr_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_parerr_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_parerr_latch_scin <= cat(ex4_parerr_latch_scout[2..0], ex4_ieen_latch_scout[4])
    ex4_ieen_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_ieen_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_ieen_latch_scin <= cat(ex4_ieen_latch_scout[3..0], ex5_ieen_latch_scout[4])
    ex4_ieen_q <= ex4_ieen_latch_dout
    ex5_ieen_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_ieen_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_ieen_latch_scin <= cat(ex5_ieen_latch_scout[3..0], ex6_ieen_latch_scout[4])
    ex5_ieen_q <= ex5_ieen_latch_dout
    ex6_ieen_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_ieen_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_ieen_latch_scin <= cat(ex6_ieen_latch_scout[3..0], mmucr1_latch_scout[8])
    ex6_ieen_q <= ex6_ieen_latch_dout
    mmucr1_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    mmucr1_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    mmucr1_latch_scin <= cat(mmucr1_latch_scout[7..0], xhdl4_rpn_holdreg_0_rpn_holdreg_latch_scout[63])
    xhdl4_rpn_holdreg_0_rpn_holdreg_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    xhdl4_rpn_holdreg_0_rpn_holdreg_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    xhdl4_rpn_holdreg_0_rpn_holdreg_latch_scin <= cat(xhdl4_rpn_holdreg_0_rpn_holdreg_latch_scout[62..0], entry_valid_latch_scout[15])
    rpn_holdreg_q <= xhdl4_rpn_holdreg_0_rpn_holdreg_latch_dout
    entry_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    entry_valid_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    entry_valid_latch_scin <= cat(entry_valid_latch_scout[14..0], entry_match_latch_scout[15])
    entry_match_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    entry_match_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    entry_match_latch_scin <= cat(entry_match_latch_scout[14..0], watermark_latch_scout[3])
    watermark_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    watermark_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    watermark_latch_scin <= cat(watermark_latch_scout[2..0], eptr_latch_scout[3])
    watermark_q <= watermark_latch_dout
    eptr_latch_act <= mmucr1_q[8]
    eptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    eptr_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    eptr_latch_scin <= cat(eptr_latch_scout[2..0], lru_latch_scout[14])
    eptr_q <= eptr_latch_dout
    lru_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    lru_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    lru_latch_scin <= cat(lru_latch_scout[13..0], lru_update_event_latch_scout[9])
    lru_q <= lru_latch_dout
    lru_update_event_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    lru_update_event_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    lru_update_event_latch_scin <= cat(lru_update_event_latch_scout[8..0], lru_debug_latch_scout[23])
    lru_debug_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    lru_debug_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    lru_debug_latch_scin <= cat(lru_debug_latch_scout[22..0], iu_xu_ord_write_done_latch_scout)
    iu_xu_ord_write_done_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu_xu_ord_write_done_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu_xu_ord_write_done_latch_scin <= iu_xu_ord_read_done_latch_scout
    iu_xu_ord_read_done_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu_xu_ord_read_done_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu_xu_ord_read_done_latch_scin <= iu_xu_ord_par_err_latch_scout
    iu_xu_ord_par_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu_xu_ord_par_err_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu_xu_ord_par_err_latch_scin <= cp_ic_csinv_comp_latch_scout[3]
    cp_ic_csinv_comp_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    cp_ic_csinv_comp_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    cp_ic_csinv_comp_latch_scin <= cat(cp_ic_csinv_comp_latch_scout[2..0], ac_func_scan_in[1])
    snoop_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    snoop_val_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    snoop_val_latch_scin <= cat(snoop_val_latch_scout[1..0], spare_a_latch_scout[15])
    snoop_attr_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    snoop_attr_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    snoop_attr_latch_scin <= cat(snoop_attr_latch_scout[24..0], snoop_addr_latch_scout[51])
    snoop_addr_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    snoop_addr_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    snoop_addr_latch_scin <= cat(snoop_addr_latch_scout[50..0], spare_b_latch_scout[15])
    snoop_addr_q <= snoop_addr_latch_dout
    por_seq_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    por_seq_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    por_seq_latch_scin <= cat(por_seq_latch_scout[1..0], tlb_rel_val_latch_scout[4])
    por_seq_q <= por_seq_latch_dout
    tlb_rel_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    tlb_rel_val_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    tlb_rel_val_latch_scin <= cat(tlb_rel_val_latch_scout[3..0], tlb_rel_data_latch_scout[131])
    tlb_rel_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    tlb_rel_data_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    tlb_rel_data_latch_scin <= cat(tlb_rel_data_latch_scout[130..0], iu_mm_ierat_flush_latch_scout)
    iu_mm_ierat_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu_mm_ierat_flush_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu_mm_ierat_flush_latch_scin <= iu_xu_ierat_ex2_flush_latch_scout
    iu_mm_ierat_flush_q <= iu_mm_ierat_flush_latch_dout
    iu_xu_ierat_ex2_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu_xu_ierat_ex2_flush_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu_xu_ierat_ex2_flush_latch_scin <= ccr2_frat_paranoia_latch_scout[9]
    iu_xu_ierat_ex2_flush_q <= iu_xu_ierat_ex2_flush_latch_dout
    ccr2_frat_paranoia_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ccr2_frat_paranoia_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ccr2_frat_paranoia_latch_scin <= cat(ccr2_frat_paranoia_latch_scout[8..0], ccr2_notlb_latch_scout)
    ccr2_notlb_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ccr2_notlb_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ccr2_notlb_latch_scin <= xucr4_mmu_mchk_latch_scout
    mchk_flash_inv_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    mchk_flash_inv_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    mchk_flash_inv_latch_scin <= cat(mchk_flash_inv_latch_scout[2..0], ex7_valid_latch_scout)
    xucr4_mmu_mchk_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    xucr4_mmu_mchk_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    xucr4_mmu_mchk_latch_scin <= mchk_flash_inv_latch_scout[3]
    iu1_debug_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu1_debug_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu1_debug_latch_scin <= cat(iu1_debug_latch_scout[9..0], iu2_debug_latch_scout[16])
    iu2_debug_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_debug_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_debug_latch_scin <= cat(iu2_debug_latch_scout[15..0], iu1_stg_act_latch_scout)
    iu1_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu1_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu1_stg_act_latch_scin <= iu2_stg_act_latch_scout
    iu2_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu2_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu2_stg_act_latch_scin <= iu3_stg_act_latch_scout
    iu3_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu3_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu3_stg_act_latch_scin <= ex1_stg_act_latch_scout
    ex1_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex1_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex1_stg_act_latch_scin <= ex2_stg_act_latch_scout
    ex2_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex2_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex2_stg_act_latch_scin <= ex3_stg_act_latch_scout
    ex3_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex3_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex3_stg_act_latch_scin <= ex4_stg_act_latch_scout
    ex4_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex4_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex4_stg_act_latch_scin <= ex5_stg_act_latch_scout
    ex5_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex5_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex5_stg_act_latch_scin <= ex6_stg_act_latch_scout
    ex6_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex6_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex6_stg_act_latch_scin <= ex7_stg_act_latch_scout
    ex7_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    ex7_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    ex7_stg_act_latch_scin <= tlb_rel_act_latch_scout
    tlb_rel_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    tlb_rel_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    tlb_rel_act_latch_scin <= snoop_act_latch_scout
    snoop_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    snoop_act_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    snoop_act_latch_scin <= iu_pc_err_ierat_multihit_latch_scout
    iu_pc_err_ierat_multihit_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu_pc_err_ierat_multihit_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu_pc_err_ierat_multihit_latch_scin <= iu_pc_err_ierat_parity_latch_scout
    iu_pc_err_ierat_parity_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    iu_pc_err_ierat_parity_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    iu_pc_err_ierat_parity_latch_scin <= trace_bus_enable_latch_scout
    trace_bus_enable_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    trace_bus_enable_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    trace_bus_enable_latch_scin <= an_ac_grffence_en_dc_latch_scout
    an_ac_grffence_en_dc_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    an_ac_grffence_en_dc_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    an_ac_grffence_en_dc_latch_scin <= ac_func_scan_in[0]
    spare_a_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    spare_a_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    spare_a_latch_scin <= cat(spare_a_latch_scout[14..0], snoop_attr_latch_scout[25])
    spare_a_latch_din <= spare_a_latch_dout
    spare_b_latch_delay_lclkr <= lcb_delay_lclkr_dc[1]
    spare_b_latch_mpw1_b <= lcb_mpw1_dc_b[1]
    spare_b_latch_scin <= cat(spare_b_latch_scout[14..0], por_seq_latch_scout[2])
    spare_b_latch_din <= spare_b_latch_dout
    bcfg_epn_0to15_latch_scan_in <= cat(bcfg_epn_0to15_latch_scan_out[14..0], bcfg_epn_16to31_latch_scan_out[15])
    bcfg_epn_16to31_latch_scan_in <= cat(bcfg_epn_16to31_latch_scan_out[14..0], bcfg_epn_32to47_latch_scan_out[15])
    bcfg_epn_32to47_latch_scan_in <= cat(bcfg_epn_32to47_latch_scan_out[14..0], bcfg_epn_48to51_latch_scan_out[3])
    bcfg_epn_48to51_latch_scan_in <= cat(bcfg_epn_48to51_latch_scan_out[2..0], bcfg_rpn_22to31_latch_scan_out[9])
    bcfg_rpn_22to31_latch_scan_in <= cat(bcfg_rpn_22to31_latch_scan_out[8..0], bcfg_rpn_32to47_latch_scan_out[15])
    bcfg_rpn_32to47_latch_scan_in <= cat(bcfg_rpn_32to47_latch_scan_out[14..0], bcfg_rpn_48to51_latch_scan_out[3])
    bcfg_rpn_48to51_latch_scan_in <= cat(bcfg_rpn_48to51_latch_scan_out[2..0], bcfg_attr_latch_scan_out[4])
    bcfg_attr_latch_scan_in <= cat(bcfg_attr_latch_scan_out[3..0], bcfg_rpn2_32to47_latch_scan_out[15])
    bcfg_rpn2_32to47_latch_scan_in <= cat(bcfg_rpn2_32to47_latch_scan_out[14..0], bcfg_rpn2_48to51_latch_scan_out[3])
    bcfg_rpn2_48to51_latch_scan_in <= cat(bcfg_rpn2_48to51_latch_scan_out[2..0], bcfg_spare_latch_scan_out[15])
    bcfg_spare_latch_scan_in <= cat(bcfg_spare_latch_scan_out[14..0], ac_ccfg_scan_in)
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_func_slp_sl_thold_2, pc_iu_cfg_slp_sl_thold_2, pc_iu_sg_2)
    pc_sg_1 <= perv_2to1_reg_q[0]
    pc_cfg_slp_sl_thold_1 <= perv_2to1_reg_q[1]
    pc_func_slp_sl_thold_1 <= perv_2to1_reg_q[2]
    pc_func_sl_thold_1 <= perv_2to1_reg_q[3]
    perv_1to0_reg_din <= cat(pc_func_sl_thold_1, pc_func_slp_sl_thold_1, pc_cfg_slp_sl_thold_1, pc_sg_1)
    pc_sg_0 <= perv_1to0_reg_q[0]
    pc_cfg_slp_sl_thold_0 <= perv_1to0_reg_q[1]
    pc_func_slp_sl_thold_0 <= perv_1to0_reg_q[2]
    pc_func_sl_thold_0 <= perv_1to0_reg_q[3]
    ccr2_frat_paranoia_d <= cat(xu_iu_spr_ccr2_ifratsc, xu_iu_spr_ccr2_ifrat)
    cp_ic_csinv_comp_d_0_0 <= mux(((mmucr1_q[4] == lit(0, width: 1)) & (ccr2_notlb_q == lit(0, width: 1))), cp_ic_csinv_comp_q[2], lit(0, width: 1))
    cp_ic_csinv_comp_d_1_1 <= mux(((mmucr1_q[5] == lit(0, width: 1)) & (ccr2_notlb_q == lit(0, width: 1))), cp_ic_csinv_comp_q[3], lit(0, width: 1))
    cp_ic_csinv_comp_d <= cat(cp_ic_is_csync, cp_ic_is_isync, cp_ic_csinv_comp_d_1_1, cp_ic_csinv_comp_d_0_0)
    ex1_state_d_0_0 <= reduce_or((xu_iu_msr_cm & xu_iu_val))
    ex1_state_d_1_1 <= ((reduce_or((xu_iu_msr_is & xu_iu_val)) & (~xu_iu_is_eratsx)) | (reduce_or((mmucr0_ts_vec & xu_iu_val)) & xu_iu_is_eratsx))
    ex1_state_d_2_2 <= ((reduce_or((xu_iu_msr_hv & xu_iu_val)) & (~xu_iu_is_eratsx)) | (reduce_or((mmucr0_gs_vec & xu_iu_val)) & xu_iu_is_eratsx))
    ex1_state_d_3_3 <= reduce_or((xu_iu_msr_pr & xu_iu_val))
    ex1_state_d <= cat(ex1_state_d_3_3, ex1_state_d_2_2, ex1_state_d_1_1, ex1_state_d_0_0)
    iu1_state_d_0_0 <= reduce_or((xu_iu_msr_cm & iu_ierat_iu0_thdid))
    iu1_state_d_1_1 <= reduce_or((xu_iu_msr_is & iu_ierat_iu0_thdid))
    iu1_state_d_2_2 <= reduce_or((xu_iu_msr_hv & iu_ierat_iu0_thdid))
    iu1_state_d_3_3 <= reduce_or((xu_iu_msr_pr & iu_ierat_iu0_thdid))
    iu1_state_d <= cat(iu1_state_d_3_3, iu1_state_d_2_2, iu1_state_d_1_1, iu1_state_d_0_0)
    _iu2_first_hit_entry_0_0_105 = (((iu2_first_hit_entry_pt_q[14] | iu2_first_hit_entry_pt_q[12]) | iu2_first_hit_entry_pt_q[10]) | iu2_first_hit_entry_pt_q[8])
    _iu2_first_hit_entry_0_0_106 = (((_iu2_first_hit_entry_0_0_105 | iu2_first_hit_entry_pt_q[6]) | iu2_first_hit_entry_pt_q[4]) | iu2_first_hit_entry_pt_q[2])
    iu2_first_hit_entry_0_0 <= (_iu2_first_hit_entry_0_0_106 | iu2_first_hit_entry_pt_q[0])
    _iu2_first_hit_entry_1_1_107 = (((iu2_first_hit_entry_pt_q[14] | iu2_first_hit_entry_pt_q[13]) | iu2_first_hit_entry_pt_q[10]) | iu2_first_hit_entry_pt_q[9])
    _iu2_first_hit_entry_1_1_108 = (((_iu2_first_hit_entry_1_1_107 | iu2_first_hit_entry_pt_q[6]) | iu2_first_hit_entry_pt_q[5]) | iu2_first_hit_entry_pt_q[2])
    iu2_first_hit_entry_1_1 <= (_iu2_first_hit_entry_1_1_108 | iu2_first_hit_entry_pt_q[1])
    _iu2_first_hit_entry_2_2_109 = (((iu2_first_hit_entry_pt_q[14] | iu2_first_hit_entry_pt_q[13]) | iu2_first_hit_entry_pt_q[12]) | iu2_first_hit_entry_pt_q[11])
    _iu2_first_hit_entry_2_2_110 = (((_iu2_first_hit_entry_2_2_109 | iu2_first_hit_entry_pt_q[6]) | iu2_first_hit_entry_pt_q[5]) | iu2_first_hit_entry_pt_q[4])
    iu2_first_hit_entry_2_2 <= (_iu2_first_hit_entry_2_2_110 | iu2_first_hit_entry_pt_q[3])
    _iu2_first_hit_entry_3_3_111 = (((_iu2_first_hit_entry_2_2_109 | iu2_first_hit_entry_pt_q[10]) | iu2_first_hit_entry_pt_q[9]) | iu2_first_hit_entry_pt_q[8])
    iu2_first_hit_entry_3_3 <= (_iu2_first_hit_entry_3_3_111 | iu2_first_hit_entry_pt_q[7])
    iu2_first_hit_entry <= cat(
      iu2_first_hit_entry_3_3, iu2_first_hit_entry_2_2, iu2_first_hit_entry_1_1,
      iu2_first_hit_entry_0_0
    )
    iu2_miss_d_0_0 <= (~cam_hit)
    iu2_miss_d_1_1 <= (((reduce_or(_iu2_tlbreq_d_32) & (~iu1_flush_enab_q)) & (~ccr2_frat_paranoia_q[0])) & (~iu_ierat_iu1_back_inv))
    iu2_miss_d <= cat(iu2_miss_d_1_1, iu2_miss_d_0_0)
    iu2_multihit_d_1_1 <= ((((cam_hit & iu1_multihit) & reduce_or(_iu2_tlbreq_d_32)) & (~iu1_flush_enab_q)) & (~ccr2_frat_paranoia_q[0]))
    iu2_multihit_d <= cat(iu2_multihit_d_1_1, iu1_multihit)
    iu2_parerr_d_0_0 <= ((((cam_hit & iu1_multihit_b) & reduce_or(_iu2_tlbreq_d_32)) & (~iu1_flush_enab_q)) & (~ccr2_frat_paranoia_q[0]))
    iu2_parerr_d_1_1 <= ((((cam_hit & iu1_multihit_b) & reduce_or(_iu2_tlbreq_d_32)) & (~iu1_flush_enab_q)) & (~ccr2_frat_paranoia_q[0]))
    iu2_parerr_d <= cat(iu2_parerr_d_1_1, iu2_parerr_d_0_0)
    iu2_isi_d_0_0 <= (~array_cmp_data[37])
    iu2_isi_d_1_1 <= ((((reduce_or(_iu2_tlbreq_d_32) & cam_hit) & (~iu1_flush_enab_q)) & mmucr1_q[7]) & (~ccr2_frat_paranoia_q[0]))
    iu2_isi_d_2_2 <= (~array_cmp_data[21])
    iu2_isi_d_3_3 <= ((((reduce_or(_iu2_tlbreq_d_32) & cam_hit) & (~iu1_flush_enab_q)) & (~iu1_state_q[3])) & (~ccr2_frat_paranoia_q[0]))
    iu2_isi_d_4_4 <= (~array_cmp_data[22])
    iu2_isi_d_5_5 <= ((((reduce_or(_iu2_tlbreq_d_32) & cam_hit) & (~iu1_flush_enab_q)) & iu1_state_q[3]) & (~ccr2_frat_paranoia_q[0]))
    iu2_isi_d <= cat(iu2_isi_d_5_5, iu2_isi_d_4_4, iu2_isi_d_3_3, iu2_isi_d_2_2, iu2_isi_d_1_1, iu2_isi_d_0_0)
    _ex3_parerr_d_0_0_112 = (((((cam_hit & iu1_multihit_b) & ex2_ttype_q[0]) & ex2_tlbsel_q[1]) & (~ex2_tlbsel_q[0])) & (~((((ex3_ieratwe | ex4_ieratwe) | ex5_ieratwe) | ex6_ieratwe) | ex7_ieratwe)))
    ex3_parerr_d_0_0 <= (_ex3_parerr_d_0_0_112 & reduce_or(((ex2_valid_q & (~xu_ex2_flush)) & (~iu_xu_ierat_ex2_flush_q))))
    ex3_parerr_d_1_1 <= ((ex2_valid_q & (~xu_ex2_flush)) & (~iu_xu_ierat_ex2_flush_q))
    ex3_parerr_d <= cat(ex3_parerr_d_1_1, ex3_parerr_d_0_0)
    ex4_parerr_d_0_0 <= (reduce_or(ex3_parerr_q[1]) & ex3_parerr_enab)
    _ex4_parerr_d_1_1_113 = ((((ex3_ttype_q[2] & reduce_xor(ex3_ws_q)) & ex3_tlbsel_q[1]) & (~ex3_tlbsel_q[0])) & (~tlb_rel_act_q))
    ex4_parerr_d_1_1 <= (_ex4_parerr_d_1_1_113 & (~((ex4_ieratwe | ex5_ieratwe) | ex6_ieratwe)))
    _ex4_parerr_d_2_2_114 = (((((ex3_ttype_q[2] & (~ex3_ws_q[1])) & (~ex3_ws_q[0])) & ex3_tlbsel_q[1]) & (~ex3_tlbsel_q[0])) & (~tlb_rel_act_q))
    ex4_parerr_d_2_2 <= (_ex4_parerr_d_2_2_114 & (~((ex4_ieratwe | ex5_ieratwe) | ex6_ieratwe)))
    ex4_parerr_d_3_3 <= (ex3_valid_q & (~xu_ex3_flush))
    ex4_parerr_d <= cat(ex4_parerr_d_3_3, ex4_parerr_d_2_2, ex4_parerr_d_1_1, ex4_parerr_d_0_0)
    _ex4_ieen_d_3_0_115 = (((ex3_ttype_q[2] == lit(1, width: 1)) & (ex3_ws_q == lit(0, width: 2))) & (ex3_tlbsel_q == lit(2, width: 2)))
    _ex4_ieen_d_3_0_116 = ((ex3_ttype_q[2] == lit(1, width: 1)) & ((ex3_ws_q == lit(1, width: 2)) | (ex3_ws_q == lit(2, width: 2))))
    _ex4_ieen_d_3_0_117 = mux(((iu2_multihit_sig == lit(1, width: 1)) | (iu2_parerr_sig == lit(1, width: 1))), ex3_eratsx_data_q[3..0], lit(0, width: 4))
    _ex4_ieen_d_3_0_118 = mux((_ex4_ieen_d_3_0_116 & (ex3_tlbsel_q == lit(2, width: 2))), ex3_ra_entry_q, _ex4_ieen_d_3_0_117)
    ex4_ieen_d_3_0 <= mux((ex3_ttype_q[0] == lit(1, width: 1)), ex3_eratsx_data_q[3..0], mux(_ex4_ieen_d_3_0_115, ex3_ra_entry_q, _ex4_ieen_d_3_0_118))
    _ex4_ieen_d_4_4_119 = mux(((iu2_multihit_sig == lit(1, width: 1)) | (iu2_parerr_sig == lit(1, width: 1))), (iu2_valid_q & (~iu2_n_flush_req_q)), lit(0, width: 1))
    ex4_ieen_d_4_4 <= mux((ex3_ttype_q[0] == lit(1, width: 1)), ((ex3_parerr_q[1] & ex3_parerr_enab.replicate(1)) & (~xu_ex3_flush)), _ex4_ieen_d_4_4_119)
    ex4_ieen_d <= cat(ex4_ieen_d_4_4, ex4_ieen_d_3_0)
    ex5_ieen_d_3_0 <= ex4_ieen_q[3..0]
    ex5_ieen_d_4_4 <= ((ex4_ieen_q[4] & (~xu_ex4_flush)) | ((ex4_parerr_q[3] & ex4_parerr_enab.replicate(1)) & (~xu_ex4_flush)))
    ex5_ieen_d <= cat(ex5_ieen_d_4_4, ex5_ieen_d_3_0)
    mchk_flash_inv_d_3_3 <= reduce_or(((iu2_valid_q & (~(xu_iu_flush | br_iu_flush))) & (~iu2_n_flush_req_q)))
    mchk_flash_inv_d <= cat(mchk_flash_inv_d_3_3, iu2_parerr_sig, iu2_multihit_sig, mchk_flash_inv_enab)
    snoop_val_d_0_0 <= mux(((tlb_rel_val_q[0] == lit(1, width: 1)) | (snoop_val_q[1] == lit(0, width: 1))), lit(0, width: 1), snoop_val_q[2])
    snoop_val_d_1_1 <= (~iu_ierat_ium1_back_inv)
    _snoop_val_d_2_2_120 = mux(((tlb_rel_val_q[0] == lit(0, width: 1)) & (snoop_val_q[1] == lit(1, width: 1))), lit(0, width: 1), snoop_val_q[2])
    snoop_val_d_2_2 <= mux((snoop_val_q[2] == lit(0, width: 1)), mm_iu_ierat_snoop_val, _snoop_val_d_2_2_120)
    snoop_val_d <= cat(snoop_val_d_2_2, snoop_val_d_1_1, snoop_val_d_0_0)
    _rpn_holdreg_d_11_0_121 = (((ex6_valid_q == lit(1, width: 1)) & (ex6_ttype_q[1] == lit(1, width: 1))) & (ex6_ws_q == lit(1, width: 2)))
    _rpn_holdreg_d_11_0_122 = ((_rpn_holdreg_d_11_0_121 & (ex6_tlbsel_q == lit(2, width: 2))) & (ex6_state_q[0] == lit(1, width: 1)))
    _rpn_holdreg_d_11_0_123 = (((ex6_valid_q == lit(1, width: 1)) & (ex6_ttype_q[1] == lit(1, width: 1))) & (ex6_ws_q == lit(2, width: 2)))
    _rpn_holdreg_d_11_0_124 = ((_rpn_holdreg_d_11_0_123 & (ex6_tlbsel_q == lit(2, width: 2))) & (ex6_state_q[0] == lit(0, width: 1)))
    rpn_holdreg_d_11_0 <= mux(_rpn_holdreg_d_11_0_122, ex6_data_in_q[11..0], mux(_rpn_holdreg_d_11_0_124, ex6_data_in_q[11..0], rpn_holdreg_q[11..0]))
    _rpn_holdreg_d_31_12_125 = ((_rpn_holdreg_d_11_0_121 & (ex6_tlbsel_q == lit(2, width: 2))) & (ex6_state_q[0] == lit(0, width: 1)))
    rpn_holdreg_d_31_12 <= mux(_rpn_holdreg_d_11_0_122, ex6_data_in_q[31..12], mux(_rpn_holdreg_d_31_12_125, ex6_data_in_q[31..12], rpn_holdreg_q[31..12]))
    rpn_holdreg_d_43_32 <= mux(_rpn_holdreg_d_11_0_122, ex6_data_in_q[43..32], mux(_rpn_holdreg_d_31_12_125, ex6_data_in_q[11..0], rpn_holdreg_q[43..32]))
    rpn_holdreg_d_63_44 <= mux(_rpn_holdreg_d_11_0_122, ex6_data_in_q[63..44], mux(_rpn_holdreg_d_11_0_124, ex6_data_in_q[31..12], rpn_holdreg_q[63..44]))
    rpn_holdreg_d <= cat(rpn_holdreg_d_63_44, rpn_holdreg_d_43_32, rpn_holdreg_d_31_12, rpn_holdreg_d_11_0)
    _lru_update_event_d_0_0_126 = (((reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_val_q[0]) & tlb_rel_data_q[66]) | _iu1_flush_enab_d_10)
    lru_update_event_d_0_0 <= (((_lru_update_event_d_0_0_126 | (snoop_val_q[2] & snoop_val_q[1])) | csinv_complete) | mchk_flash_inv_enab)
    lru_update_event_d_1_1 <= (((lru_update_event_q[9] | lru_update_event_q[8]) | lru_update_event_q[7]) | lru_update_event_q[6])
    lru_update_event_d_2_2 <= (((reduce_or(_iu2_tlbreq_d_32) & (~iu1_flush_enab_q)) & cam_hit) & lru_way_is_hit_entry)
    lru_update_event_d_3_3 <= (lru_update_event_q[8] | lru_update_event_q[7])
    lru_update_event_d_4_4 <= (lru_update_event_q[9] | lru_update_event_q[6])
    lru_update_event_d_5_5 <= (((reduce_or(_iu2_tlbreq_d_32) & (~iu1_flush_enab_q)) & cam_hit) & lru_way_is_hit_entry)
    _lru_update_event_d_6_6_127 = ((((reduce_or(ex6_valid_q) & ex6_ttype_q[1]) & (~ex6_ws_q[1])) & (~ex6_ws_q[0])) & ex6_tlbsel_q[1])
    lru_update_event_d_6_6 <= ((_lru_update_event_d_6_6_127 & (~ex6_tlbsel_q[0])) & lru_way_is_written)
    lru_update_event_d_8_8 <= (snoop_val_q[2] & snoop_val_q[1])
    lru_update_event_d_9_9 <= ((tlb_rel_data_q[66] & reduce_or(tlb_rel_val_q[4..1])) & tlb_rel_val_q[0])
    lru_update_event_d <= cat(
      lru_update_event_d_9_9, lru_update_event_d_8_8, csinv_complete, lru_update_event_d_6_6,
      lru_update_event_d_5_5, lru_update_event_d_4_4, lru_update_event_d_3_3, lru_update_event_d_2_2,
      lru_update_event_d_1_1, lru_update_event_d_0_0
    )
    _lru_d_0_0_128 = (((ex6_ieratwe_ws3 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) | (flash_invalidate == lit(1, width: 1)))
    _lru_d_0_0_129 = (((lru_reset_vec_0_0 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_0_0 == lit(0, width: 1)))
    _lru_d_0_0_130 = ((lru_update_event_q[5] & (~((iu2_multihit_sig | iu2_parerr_sig) | iu2_isi_sig))) == lit(1, width: 1))
    _lru_d_0_0_131 = ((_lru_d_0_0_129 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_0_0_132 = (((lru_set_vec_0_0 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_0_0 == lit(0, width: 1)))
    _lru_d_0_0_133 = ((_lru_d_0_0_132 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_0_0 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_0_0_131, lit(0, width: 1), mux(_lru_d_0_0_133, lit(1, width: 1), lru_q[0])))
    _lru_d_1_1_134 = (((lru_reset_vec_1_1 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_1_1 == lit(0, width: 1)))
    _lru_d_1_1_135 = ((_lru_d_1_1_134 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_1_1_136 = (((lru_set_vec_1_1 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_1_1 == lit(0, width: 1)))
    _lru_d_1_1_137 = ((_lru_d_1_1_136 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_1_1 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_1_1_135, lit(0, width: 1), mux(_lru_d_1_1_137, lit(1, width: 1), lru_q[1])))
    _lru_d_2_2_138 = (((lru_reset_vec_2_2 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_2_2 == lit(0, width: 1)))
    _lru_d_2_2_139 = ((_lru_d_2_2_138 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_2_2_140 = (((lru_set_vec_2_2 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_2_2 == lit(0, width: 1)))
    _lru_d_2_2_141 = ((_lru_d_2_2_140 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_2_2 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_2_2_139, lit(0, width: 1), mux(_lru_d_2_2_141, lit(1, width: 1), lru_q[2])))
    _lru_d_3_3_142 = (((lru_reset_vec_3_3 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_3_3 == lit(0, width: 1)))
    _lru_d_3_3_143 = ((_lru_d_3_3_142 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_3_3_144 = (((lru_set_vec_3_3 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_3_3 == lit(0, width: 1)))
    _lru_d_3_3_145 = ((_lru_d_3_3_144 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_3_3 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_3_3_143, lit(0, width: 1), mux(_lru_d_3_3_145, lit(1, width: 1), lru_q[3])))
    _lru_d_4_4_146 = (((lru_reset_vec_4_4 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_4_4 == lit(0, width: 1)))
    _lru_d_4_4_147 = ((_lru_d_4_4_146 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_4_4_148 = (((lru_set_vec_4_4 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_4_4 == lit(0, width: 1)))
    _lru_d_4_4_149 = ((_lru_d_4_4_148 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_4_4 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_4_4_147, lit(0, width: 1), mux(_lru_d_4_4_149, lit(1, width: 1), lru_q[4])))
    _lru_d_5_5_150 = (((lru_reset_vec_5_5 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_5_5 == lit(0, width: 1)))
    _lru_d_5_5_151 = ((_lru_d_5_5_150 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_5_5_152 = (((lru_set_vec_5_5 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_5_5 == lit(0, width: 1)))
    _lru_d_5_5_153 = ((_lru_d_5_5_152 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_5_5 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_5_5_151, lit(0, width: 1), mux(_lru_d_5_5_153, lit(1, width: 1), lru_q[5])))
    _lru_d_6_6_154 = (((lru_reset_vec_6_6 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_6_6 == lit(0, width: 1)))
    _lru_d_6_6_155 = ((_lru_d_6_6_154 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_6_6_156 = (((lru_set_vec_6_6 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_6_6 == lit(0, width: 1)))
    _lru_d_6_6_157 = ((_lru_d_6_6_156 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_6_6 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_6_6_155, lit(0, width: 1), mux(_lru_d_6_6_157, lit(1, width: 1), lru_q[6])))
    _lru_d_7_7_158 = (((lru_reset_vec_7_7 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_7_7 == lit(0, width: 1)))
    _lru_d_7_7_159 = ((_lru_d_7_7_158 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_7_7_160 = (((lru_set_vec_7_7 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_7_7 == lit(0, width: 1)))
    _lru_d_7_7_161 = ((_lru_d_7_7_160 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_7_7 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_7_7_159, lit(0, width: 1), mux(_lru_d_7_7_161, lit(1, width: 1), lru_q[7])))
    _lru_d_8_8_162 = (((lru_reset_vec_8_8 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_8_8 == lit(0, width: 1)))
    _lru_d_8_8_163 = ((_lru_d_8_8_162 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_8_8_164 = (((lru_set_vec_8_8 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_8_8 == lit(0, width: 1)))
    _lru_d_8_8_165 = ((_lru_d_8_8_164 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_8_8 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_8_8_163, lit(0, width: 1), mux(_lru_d_8_8_165, lit(1, width: 1), lru_q[8])))
    _lru_d_9_9_166 = (((lru_reset_vec_9_9 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_9_9 == lit(0, width: 1)))
    _lru_d_9_9_167 = ((_lru_d_9_9_166 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_9_9_168 = (((lru_set_vec_9_9 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_9_9 == lit(0, width: 1)))
    _lru_d_9_9_169 = ((_lru_d_9_9_168 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_9_9 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_9_9_167, lit(0, width: 1), mux(_lru_d_9_9_169, lit(1, width: 1), lru_q[9])))
    _lru_d_10_10_170 = (((lru_reset_vec_10_10 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_10_10 == lit(0, width: 1)))
    _lru_d_10_10_171 = ((_lru_d_10_10_170 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_10_10_172 = (((lru_set_vec_10_10 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_10_10 == lit(0, width: 1)))
    _lru_d_10_10_173 = ((_lru_d_10_10_172 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_10_10 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_10_10_171, lit(0, width: 1), mux(_lru_d_10_10_173, lit(1, width: 1), lru_q[10])))
    _lru_d_11_11_174 = (((lru_reset_vec_11_11 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_11_11 == lit(0, width: 1)))
    _lru_d_11_11_175 = ((_lru_d_11_11_174 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_11_11_176 = (((lru_set_vec_11_11 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_11_11 == lit(0, width: 1)))
    _lru_d_11_11_177 = ((_lru_d_11_11_176 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_11_11 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_11_11_175, lit(0, width: 1), mux(_lru_d_11_11_177, lit(1, width: 1), lru_q[11])))
    _lru_d_12_12_178 = (((lru_reset_vec_12_12 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_12_12 == lit(0, width: 1)))
    _lru_d_12_12_179 = ((_lru_d_12_12_178 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_12_12_180 = (((lru_set_vec_12_12 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_12_12 == lit(0, width: 1)))
    _lru_d_12_12_181 = ((_lru_d_12_12_180 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_12_12 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_12_12_179, lit(0, width: 1), mux(_lru_d_12_12_181, lit(1, width: 1), lru_q[12])))
    _lru_d_13_13_182 = (((lru_reset_vec_13_13 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_13_13 == lit(0, width: 1)))
    _lru_d_13_13_183 = ((_lru_d_13_13_182 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_13_13_184 = (((lru_set_vec_13_13 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_13_13 == lit(0, width: 1)))
    _lru_d_13_13_185 = ((_lru_d_13_13_184 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_13_13 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_13_13_183, lit(0, width: 1), mux(_lru_d_13_13_185, lit(1, width: 1), lru_q[13])))
    _lru_d_14_14_186 = (((lru_reset_vec_14_14 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_14_14 == lit(0, width: 1)))
    _lru_d_14_14_187 = ((_lru_d_14_14_186 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    _lru_d_14_14_188 = (((lru_set_vec_14_14 == lit(1, width: 1)) & (mmucr1_q[8] == lit(0, width: 1))) & (lru_op_vec_14_14 == lit(0, width: 1)))
    _lru_d_14_14_189 = ((_lru_d_14_14_188 & (ccr2_frat_paranoia_q[0] == lit(0, width: 1))) & ((lru_update_event_q[1] == lit(1, width: 1)) | _lru_d_0_0_130))
    lru_d_14_14 <= mux(_lru_d_0_0_128, lit(0, width: 1), mux(_lru_d_14_14_187, lit(0, width: 1), mux(_lru_d_14_14_189, lit(1, width: 1), lru_q[14])))
    lru_d <= cat(
      lru_d_14_14, lru_d_13_13, lru_d_12_12, lru_d_11_11, lru_d_10_10, lru_d_9_9, lru_d_8_8,
      lru_d_7_7, lru_d_6_6, lru_d_5_5, lru_d_4_4, lru_d_3_3, lru_d_2_2, lru_d_1_1, lru_d_0_0
    )
    lru_eff_0_0 <= ((lru_vp_vec_0_0 & lru_op_vec_0_0) | (lru_q[0] & (~lru_op_vec_0_0)))
    lru_eff_1_1 <= ((lru_vp_vec_1_1 & lru_op_vec_1_1) | (lru_q[1] & (~lru_op_vec_1_1)))
    lru_eff_2_2 <= ((lru_vp_vec_2_2 & lru_op_vec_2_2) | (lru_q[2] & (~lru_op_vec_2_2)))
    lru_eff_3_3 <= ((lru_vp_vec_3_3 & lru_op_vec_3_3) | (lru_q[3] & (~lru_op_vec_3_3)))
    lru_eff_4_4 <= ((lru_vp_vec_4_4 & lru_op_vec_4_4) | (lru_q[4] & (~lru_op_vec_4_4)))
    lru_eff_5_5 <= ((lru_vp_vec_5_5 & lru_op_vec_5_5) | (lru_q[5] & (~lru_op_vec_5_5)))
    lru_eff_6_6 <= ((lru_vp_vec_6_6 & lru_op_vec_6_6) | (lru_q[6] & (~lru_op_vec_6_6)))
    lru_eff_7_7 <= ((lru_vp_vec_7_7 & lru_op_vec_7_7) | (lru_q[7] & (~lru_op_vec_7_7)))
    lru_eff_8_8 <= ((lru_vp_vec_8_8 & lru_op_vec_8_8) | (lru_q[8] & (~lru_op_vec_8_8)))
    lru_eff_9_9 <= ((lru_vp_vec_9_9 & lru_op_vec_9_9) | (lru_q[9] & (~lru_op_vec_9_9)))
    lru_eff_10_10 <= ((lru_vp_vec_10_10 & lru_op_vec_10_10) | (lru_q[10] & (~lru_op_vec_10_10)))
    lru_eff_11_11 <= ((lru_vp_vec_11_11 & lru_op_vec_11_11) | (lru_q[11] & (~lru_op_vec_11_11)))
    lru_eff_12_12 <= ((lru_vp_vec_12_12 & lru_op_vec_12_12) | (lru_q[12] & (~lru_op_vec_12_12)))
    lru_eff_13_13 <= ((lru_vp_vec_13_13 & lru_op_vec_13_13) | (lru_q[13] & (~lru_op_vec_13_13)))
    lru_eff_14_14 <= ((lru_vp_vec_14_14 & lru_op_vec_14_14) | (lru_q[14] & (~lru_op_vec_14_14)))
    lru_eff <= cat(
      lru_eff_14_14, lru_eff_13_13, lru_eff_12_12, lru_eff_11_11, lru_eff_10_10, lru_eff_9_9,
      lru_eff_8_8, lru_eff_7_7, lru_eff_6_6, lru_eff_5_5, lru_eff_4_4, lru_eff_3_3, lru_eff_2_2,
      lru_eff_1_1, lru_eff_0_0
    )
    lru_op_vec_0_0 <= (lru_rmt_vec_1_1 ^ lru_rmt_vec_0_0)
    lru_op_vec_1_1 <= (lru_rmt_vec_3_3 ^ lru_rmt_vec_2_2)
    lru_op_vec_2_2 <= (lru_rmt_vec_5_5 ^ lru_rmt_vec_4_4)
    lru_op_vec_3_3 <= (lru_rmt_vec_7_7 ^ lru_rmt_vec_6_6)
    lru_op_vec_4_4 <= (lru_rmt_vec_9_9 ^ lru_rmt_vec_8_8)
    lru_op_vec_5_5 <= (lru_rmt_vec_11_11 ^ lru_rmt_vec_10_10)
    lru_op_vec_6_6 <= (lru_rmt_vec_13_13 ^ lru_rmt_vec_12_12)
    lru_op_vec_7_7 <= (lru_rmt_vec_15_15 ^ lru_rmt_vec_14_14)
    lru_op_vec_8_8 <= ((lru_rmt_vec_3_3 | lru_rmt_vec_2_2) ^ (lru_rmt_vec_1_1 | lru_rmt_vec_0_0))
    lru_op_vec_9_9 <= ((lru_rmt_vec_7_7 | lru_rmt_vec_6_6) ^ (lru_rmt_vec_5_5 | lru_rmt_vec_4_4))
    lru_op_vec_10_10 <= ((lru_rmt_vec_11_11 | lru_rmt_vec_10_10) ^ (lru_rmt_vec_9_9 | lru_rmt_vec_8_8))
    lru_op_vec_11_11 <= ((lru_rmt_vec_15_15 | lru_rmt_vec_14_14) ^ (lru_rmt_vec_13_13 | lru_rmt_vec_12_12))
    lru_op_vec_12_12 <= ((((lru_rmt_vec_7_7 | lru_rmt_vec_6_6) | lru_rmt_vec_5_5) | lru_rmt_vec_4_4) ^ (((lru_rmt_vec_3_3 | lru_rmt_vec_2_2) | lru_rmt_vec_1_1) | lru_rmt_vec_0_0))
    lru_op_vec_13_13 <= ((((lru_rmt_vec_15_15 | lru_rmt_vec_14_14) | lru_rmt_vec_13_13) | lru_rmt_vec_12_12) ^ (((lru_rmt_vec_11_11 | lru_rmt_vec_10_10) | lru_rmt_vec_9_9) | lru_rmt_vec_8_8))
    _lru_op_vec_14_14_190 = ((((lru_rmt_vec_15_15 | lru_rmt_vec_14_14) | lru_rmt_vec_13_13) | lru_rmt_vec_12_12) | lru_rmt_vec_11_11)
    _lru_op_vec_14_14_191 = (((((lru_rmt_vec_7_7 | lru_rmt_vec_6_6) | lru_rmt_vec_5_5) | lru_rmt_vec_4_4) | lru_rmt_vec_3_3) | lru_rmt_vec_2_2)
    lru_op_vec_14_14 <= ((((_lru_op_vec_14_14_190 | lru_rmt_vec_10_10) | lru_rmt_vec_9_9) | lru_rmt_vec_8_8) ^ ((_lru_op_vec_14_14_191 | lru_rmt_vec_1_1) | lru_rmt_vec_0_0))
    lru_op_vec <= cat(
      lru_op_vec_14_14, lru_op_vec_13_13, lru_op_vec_12_12, lru_op_vec_11_11, lru_op_vec_10_10,
      lru_op_vec_9_9, lru_op_vec_8_8, lru_op_vec_7_7, lru_op_vec_6_6, lru_op_vec_5_5, lru_op_vec_4_4,
      lru_op_vec_3_3, lru_op_vec_2_2, lru_op_vec_1_1, lru_op_vec_0_0
    )
    lru_vp_vec_0_0 <= lru_rmt_vec_0_0
    lru_vp_vec_1_1 <= lru_rmt_vec_2_2
    lru_vp_vec_2_2 <= lru_rmt_vec_4_4
    lru_vp_vec_3_3 <= lru_rmt_vec_6_6
    lru_vp_vec_4_4 <= lru_rmt_vec_8_8
    lru_vp_vec_5_5 <= lru_rmt_vec_10_10
    lru_vp_vec_6_6 <= lru_rmt_vec_12_12
    lru_vp_vec_7_7 <= lru_rmt_vec_14_14
    lru_vp_vec_8_8 <= (lru_rmt_vec_1_1 | lru_rmt_vec_0_0)
    lru_vp_vec_9_9 <= (lru_rmt_vec_5_5 | lru_rmt_vec_4_4)
    lru_vp_vec_10_10 <= (lru_rmt_vec_9_9 | lru_rmt_vec_8_8)
    lru_vp_vec_11_11 <= (lru_rmt_vec_13_13 | lru_rmt_vec_12_12)
    lru_vp_vec_12_12 <= (((lru_rmt_vec_3_3 | lru_rmt_vec_2_2) | lru_rmt_vec_1_1) | lru_rmt_vec_0_0)
    lru_vp_vec_13_13 <= (((lru_rmt_vec_11_11 | lru_rmt_vec_10_10) | lru_rmt_vec_9_9) | lru_rmt_vec_8_8)
    lru_vp_vec_14_14 <= ((_lru_op_vec_14_14_191 | lru_rmt_vec_1_1) | lru_rmt_vec_0_0)
    lru_vp_vec <= cat(
      lru_vp_vec_14_14, lru_vp_vec_13_13, lru_vp_vec_12_12, lru_vp_vec_11_11, lru_vp_vec_10_10,
      lru_vp_vec_9_9, lru_vp_vec_8_8, lru_vp_vec_7_7, lru_vp_vec_6_6, lru_vp_vec_5_5, lru_vp_vec_4_4,
      lru_vp_vec_3_3, lru_vp_vec_2_2, lru_vp_vec_1_1, lru_vp_vec_0_0
    )
    _iu1_multihit_b_pt_0_0_192 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1]
    )
    iu1_multihit_b_pt_0_0 <= (_iu1_multihit_b_pt_0_0_192 == lit(0, width: 15))
    _iu1_multihit_b_pt_1_1_193 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[0]
    )
    iu1_multihit_b_pt_1_1 <= (_iu1_multihit_b_pt_1_1_193 == lit(0, width: 15))
    _iu1_multihit_b_pt_2_2_194 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_2_2 <= (_iu1_multihit_b_pt_2_2_194 == lit(0, width: 15))
    _iu1_multihit_b_pt_3_3_195 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_3_3 <= (_iu1_multihit_b_pt_3_3_195 == lit(0, width: 15))
    _iu1_multihit_b_pt_4_4_196 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_4_4 <= (_iu1_multihit_b_pt_4_4_196 == lit(0, width: 15))
    _iu1_multihit_b_pt_5_5_197 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_5_5 <= (_iu1_multihit_b_pt_5_5_197 == lit(0, width: 15))
    _iu1_multihit_b_pt_6_6_198 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[5], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_6_6 <= (_iu1_multihit_b_pt_6_6_198 == lit(0, width: 15))
    _iu1_multihit_b_pt_7_7_199 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[6], entry_match[5], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_7_7 <= (_iu1_multihit_b_pt_7_7_199 == lit(0, width: 15))
    _iu1_multihit_b_pt_8_8_200 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[7], entry_match[6], entry_match[5], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_8_8 <= (_iu1_multihit_b_pt_8_8_200 == lit(0, width: 15))
    _iu1_multihit_b_pt_9_9_201 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[8], entry_match[7], entry_match[6], entry_match[5], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_9_9 <= (_iu1_multihit_b_pt_9_9_201 == lit(0, width: 15))
    _iu1_multihit_b_pt_10_10_202 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_10_10 <= (_iu1_multihit_b_pt_10_10_202 == lit(0, width: 15))
    _iu1_multihit_b_pt_11_11_203 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[10],
      entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_11_11 <= (_iu1_multihit_b_pt_11_11_203 == lit(0, width: 15))
    _iu1_multihit_b_pt_12_12_204 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[11], entry_match[10],
      entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_12_12 <= (_iu1_multihit_b_pt_12_12_204 == lit(0, width: 15))
    _iu1_multihit_b_pt_13_13_205 = cat(
      entry_match[15], entry_match[14], entry_match[12], entry_match[11], entry_match[10],
      entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_13_13 <= (_iu1_multihit_b_pt_13_13_205 == lit(0, width: 15))
    _iu1_multihit_b_pt_14_14_206 = cat(
      entry_match[15], entry_match[13], entry_match[12], entry_match[11], entry_match[10],
      entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_14_14 <= (_iu1_multihit_b_pt_14_14_206 == lit(0, width: 15))
    _iu1_multihit_b_pt_15_15_207 = cat(
      entry_match[14], entry_match[13], entry_match[12], entry_match[11], entry_match[10],
      entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5], entry_match[4],
      entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_multihit_b_pt_15_15 <= (_iu1_multihit_b_pt_15_15_207 == lit(0, width: 15))
    iu1_multihit_b_pt <= cat(
      iu1_multihit_b_pt_15_15, iu1_multihit_b_pt_14_14, iu1_multihit_b_pt_13_13,
      iu1_multihit_b_pt_12_12, iu1_multihit_b_pt_11_11, iu1_multihit_b_pt_10_10,
      iu1_multihit_b_pt_9_9, iu1_multihit_b_pt_8_8, iu1_multihit_b_pt_7_7, iu1_multihit_b_pt_6_6,
      iu1_multihit_b_pt_5_5, iu1_multihit_b_pt_4_4, iu1_multihit_b_pt_3_3, iu1_multihit_b_pt_2_2,
      iu1_multihit_b_pt_1_1, iu1_multihit_b_pt_0_0
    )
    iu1_first_hit_entry_pt_0_0 <= (cat(entry_match[15], entry_match[14]) == lit(1, width: 2))
    iu1_first_hit_entry_pt_1_1 <= (cat(entry_match[15], entry_match[14], entry_match[13]) == lit(1, width: 3))
    iu1_first_hit_entry_pt_2_2 <= (cat(entry_match[15], entry_match[14], entry_match[13], entry_match[12]) == lit(1, width: 4))
    iu1_first_hit_entry_pt_3_3 <= (cat(entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11]) == lit(1, width: 5))
    _iu1_first_hit_entry_pt_4_4_208 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10]
    )
    iu1_first_hit_entry_pt_4_4 <= (_iu1_first_hit_entry_pt_4_4_208 == lit(1, width: 6))
    _iu1_first_hit_entry_pt_5_5_209 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9]
    )
    iu1_first_hit_entry_pt_5_5 <= (_iu1_first_hit_entry_pt_5_5_209 == lit(1, width: 7))
    _iu1_first_hit_entry_pt_6_6_210 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8]
    )
    iu1_first_hit_entry_pt_6_6 <= (_iu1_first_hit_entry_pt_6_6_210 == lit(1, width: 8))
    _iu1_first_hit_entry_pt_7_7_211 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7]
    )
    iu1_first_hit_entry_pt_7_7 <= (_iu1_first_hit_entry_pt_7_7_211 == lit(1, width: 9))
    _iu1_first_hit_entry_pt_8_8_212 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6]
    )
    iu1_first_hit_entry_pt_8_8 <= (_iu1_first_hit_entry_pt_8_8_212 == lit(1, width: 10))
    _iu1_first_hit_entry_pt_9_9_213 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5]
    )
    iu1_first_hit_entry_pt_9_9 <= (_iu1_first_hit_entry_pt_9_9_213 == lit(1, width: 11))
    _iu1_first_hit_entry_pt_10_10_214 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4]
    )
    iu1_first_hit_entry_pt_10_10 <= (_iu1_first_hit_entry_pt_10_10_214 == lit(1, width: 12))
    _iu1_first_hit_entry_pt_11_11_215 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3]
    )
    iu1_first_hit_entry_pt_11_11 <= (_iu1_first_hit_entry_pt_11_11_215 == lit(1, width: 13))
    _iu1_first_hit_entry_pt_12_12_216 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2]
    )
    iu1_first_hit_entry_pt_12_12 <= (_iu1_first_hit_entry_pt_12_12_216 == lit(1, width: 14))
    iu1_first_hit_entry_pt_13_13 <= (_iu1_multihit_b_pt_0_0_192 == lit(1, width: 15))
    _iu1_first_hit_entry_pt_14_14_217 = cat(
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    iu1_first_hit_entry_pt_14_14 <= (_iu1_first_hit_entry_pt_14_14_217 == lit(1, width: 16))
    iu1_first_hit_entry_pt <= cat(
      iu1_first_hit_entry_pt_14_14, iu1_first_hit_entry_pt_13_13, iu1_first_hit_entry_pt_12_12,
      iu1_first_hit_entry_pt_11_11, iu1_first_hit_entry_pt_10_10, iu1_first_hit_entry_pt_9_9,
      iu1_first_hit_entry_pt_8_8, iu1_first_hit_entry_pt_7_7, iu1_first_hit_entry_pt_6_6,
      iu1_first_hit_entry_pt_5_5, iu1_first_hit_entry_pt_4_4, iu1_first_hit_entry_pt_3_3,
      iu1_first_hit_entry_pt_2_2, iu1_first_hit_entry_pt_1_1, iu1_first_hit_entry_pt_0_0
    )
    _iu1_first_hit_entry_0_0_218 = (((iu1_first_hit_entry_pt_14_14 | iu1_first_hit_entry_pt_12_12) | iu1_first_hit_entry_pt_10_10) | iu1_first_hit_entry_pt_8_8)
    _iu1_first_hit_entry_0_0_219 = (((_iu1_first_hit_entry_0_0_218 | iu1_first_hit_entry_pt_6_6) | iu1_first_hit_entry_pt_4_4) | iu1_first_hit_entry_pt_2_2)
    iu1_first_hit_entry_0_0 <= (_iu1_first_hit_entry_0_0_219 | iu1_first_hit_entry_pt_0_0)
    _iu1_first_hit_entry_1_1_220 = (((iu1_first_hit_entry_pt_14_14 | iu1_first_hit_entry_pt_13_13) | iu1_first_hit_entry_pt_10_10) | iu1_first_hit_entry_pt_9_9)
    _iu1_first_hit_entry_1_1_221 = (((_iu1_first_hit_entry_1_1_220 | iu1_first_hit_entry_pt_6_6) | iu1_first_hit_entry_pt_5_5) | iu1_first_hit_entry_pt_2_2)
    iu1_first_hit_entry_1_1 <= (_iu1_first_hit_entry_1_1_221 | iu1_first_hit_entry_pt_1_1)
    _iu1_first_hit_entry_2_2_222 = (((iu1_first_hit_entry_pt_14_14 | iu1_first_hit_entry_pt_13_13) | iu1_first_hit_entry_pt_12_12) | iu1_first_hit_entry_pt_11_11)
    _iu1_first_hit_entry_2_2_223 = (((_iu1_first_hit_entry_2_2_222 | iu1_first_hit_entry_pt_6_6) | iu1_first_hit_entry_pt_5_5) | iu1_first_hit_entry_pt_4_4)
    iu1_first_hit_entry_2_2 <= (_iu1_first_hit_entry_2_2_223 | iu1_first_hit_entry_pt_3_3)
    _iu1_first_hit_entry_3_3_224 = (((_iu1_first_hit_entry_2_2_222 | iu1_first_hit_entry_pt_10_10) | iu1_first_hit_entry_pt_9_9) | iu1_first_hit_entry_pt_8_8)
    iu1_first_hit_entry_3_3 <= (_iu1_first_hit_entry_3_3_224 | iu1_first_hit_entry_pt_7_7)
    iu1_first_hit_entry <= cat(
      iu1_first_hit_entry_3_3, iu1_first_hit_entry_2_2, iu1_first_hit_entry_1_1,
      iu1_first_hit_entry_0_0
    )
    lru_rmt_vec_pt_1_1 <= (mmucr1_q[8] == lit(1, width: 1))
    lru_rmt_vec_pt_2_2 <= (watermark_q[3] == lit(1, width: 1))
    lru_rmt_vec_pt_3_3 <= (watermark_q[2] == lit(1, width: 1))
    lru_rmt_vec_pt_4_4 <= (cat(watermark_q[3], watermark_q[2]) == lit(3, width: 2))
    lru_rmt_vec_pt_5_5 <= (watermark_q[1] == lit(1, width: 1))
    lru_rmt_vec_pt_6_6 <= (cat(watermark_q[3], watermark_q[1]) == lit(3, width: 2))
    lru_rmt_vec_pt_7_7 <= (cat(watermark_q[2], watermark_q[1]) == lit(3, width: 2))
    lru_rmt_vec_pt_8_8 <= (cat(watermark_q[3], watermark_q[2], watermark_q[1]) == lit(7, width: 3))
    lru_rmt_vec_pt_9_9 <= (watermark_q[0] == lit(1, width: 1))
    lru_rmt_vec_pt_10_10 <= (cat(watermark_q[3], watermark_q[0]) == lit(3, width: 2))
    lru_rmt_vec_pt_11_11 <= (cat(watermark_q[2], watermark_q[0]) == lit(3, width: 2))
    lru_rmt_vec_pt_12_12 <= (cat(watermark_q[3], watermark_q[2], watermark_q[0]) == lit(7, width: 3))
    lru_rmt_vec_pt_13_13 <= (cat(watermark_q[1], watermark_q[0]) == lit(3, width: 2))
    lru_rmt_vec_pt_14_14 <= (cat(watermark_q[3], watermark_q[1], watermark_q[0]) == lit(7, width: 3))
    lru_rmt_vec_pt_15_15 <= (cat(watermark_q[2], watermark_q[1], watermark_q[0]) == lit(7, width: 3))
    lru_rmt_vec_pt_16_16 <= (cat(watermark_q[3], watermark_q[2], watermark_q[1], watermark_q[0]) == lit(15, width: 4))
    lru_rmt_vec_pt <= cat(
      lru_rmt_vec_pt_16_16, lru_rmt_vec_pt_15_15, lru_rmt_vec_pt_14_14, lru_rmt_vec_pt_13_13,
      lru_rmt_vec_pt_12_12, lru_rmt_vec_pt_11_11, lru_rmt_vec_pt_10_10, lru_rmt_vec_pt_9_9,
      lru_rmt_vec_pt_8_8, lru_rmt_vec_pt_7_7, lru_rmt_vec_pt_6_6, lru_rmt_vec_pt_5_5,
      lru_rmt_vec_pt_4_4, lru_rmt_vec_pt_3_3, lru_rmt_vec_pt_2_2, lru_rmt_vec_pt_1_1,
      lit(1, width: 1)
    )
    lru_rmt_vec_0_0 <= (lru_rmt_vec_pt_16_16 | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_1_1 <= (lru_rmt_vec_pt_8_8 | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_2_2 <= ((lru_rmt_vec_pt_12_12 | lru_rmt_vec_pt_8_8) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_3_3 <= (lru_rmt_vec_pt_4_4 | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_4_4 <= ((lru_rmt_vec_pt_14_14 | lru_rmt_vec_pt_4_4) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_5_5 <= ((lru_rmt_vec_pt_6_6 | lru_rmt_vec_pt_4_4) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_6_6 <= (((lru_rmt_vec_pt_10_10 | lru_rmt_vec_pt_6_6) | lru_rmt_vec_pt_4_4) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_7_7 <= (lru_rmt_vec_pt_2_2 | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_8_8 <= ((lru_rmt_vec_pt_15_15 | lru_rmt_vec_pt_2_2) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_9_9 <= ((lru_rmt_vec_pt_7_7 | lru_rmt_vec_pt_2_2) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_10_10 <= (((lru_rmt_vec_pt_11_11 | lru_rmt_vec_pt_7_7) | lru_rmt_vec_pt_2_2) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_11_11 <= ((lru_rmt_vec_pt_3_3 | lru_rmt_vec_pt_2_2) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_12_12 <= (((lru_rmt_vec_pt_13_13 | lru_rmt_vec_pt_3_3) | lru_rmt_vec_pt_2_2) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_13_13 <= (((lru_rmt_vec_pt_5_5 | lru_rmt_vec_pt_3_3) | lru_rmt_vec_pt_2_2) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_14_14 <= ((((lru_rmt_vec_pt_9_9 | lru_rmt_vec_pt_5_5) | lru_rmt_vec_pt_3_3) | lru_rmt_vec_pt_2_2) | lru_rmt_vec_pt_1_1)
    lru_rmt_vec_15_15 <= lit(1, width: 1)
    lru_rmt_vec <= cat(
      lru_rmt_vec_15_15, lru_rmt_vec_14_14, lru_rmt_vec_13_13, lru_rmt_vec_12_12, lru_rmt_vec_11_11,
      lru_rmt_vec_10_10, lru_rmt_vec_9_9, lru_rmt_vec_8_8, lru_rmt_vec_7_7, lru_rmt_vec_6_6,
      lru_rmt_vec_5_5, lru_rmt_vec_4_4, lru_rmt_vec_3_3, lru_rmt_vec_2_2, lru_rmt_vec_1_1,
      lru_rmt_vec_0_0
    )
    lru_watermark_mask_pt_0_0 <= (watermark_q[3] == lit(0, width: 1))
    lru_watermark_mask_pt_1_1 <= (watermark_q[2] == lit(0, width: 1))
    lru_watermark_mask_pt_2_2 <= (cat(watermark_q[3], watermark_q[2]) == lit(0, width: 2))
    lru_watermark_mask_pt_3_3 <= (watermark_q[1] == lit(0, width: 1))
    lru_watermark_mask_pt_4_4 <= (cat(watermark_q[3], watermark_q[1]) == lit(0, width: 2))
    lru_watermark_mask_pt_5_5 <= (cat(watermark_q[2], watermark_q[1]) == lit(0, width: 2))
    lru_watermark_mask_pt_6_6 <= (cat(watermark_q[3], watermark_q[2], watermark_q[1]) == lit(0, width: 3))
    lru_watermark_mask_pt_7_7 <= (watermark_q[0] == lit(0, width: 1))
    lru_watermark_mask_pt_8_8 <= (cat(watermark_q[3], watermark_q[0]) == lit(0, width: 2))
    lru_watermark_mask_pt_9_9 <= (cat(watermark_q[2], watermark_q[0]) == lit(0, width: 2))
    lru_watermark_mask_pt_10_10 <= (cat(watermark_q[3], watermark_q[2], watermark_q[0]) == lit(0, width: 3))
    lru_watermark_mask_pt_11_11 <= (cat(watermark_q[1], watermark_q[0]) == lit(0, width: 2))
    lru_watermark_mask_pt_12_12 <= (cat(watermark_q[3], watermark_q[1], watermark_q[0]) == lit(0, width: 3))
    lru_watermark_mask_pt_13_13 <= (cat(watermark_q[2], watermark_q[1], watermark_q[0]) == lit(0, width: 3))
    lru_watermark_mask_pt_14_14 <= (cat(watermark_q[3], watermark_q[2], watermark_q[1], watermark_q[0]) == lit(0, width: 4))
    lru_watermark_mask_pt <= cat(
      lru_watermark_mask_pt_14_14, lru_watermark_mask_pt_13_13, lru_watermark_mask_pt_12_12,
      lru_watermark_mask_pt_11_11, lru_watermark_mask_pt_10_10, lru_watermark_mask_pt_9_9,
      lru_watermark_mask_pt_8_8, lru_watermark_mask_pt_7_7, lru_watermark_mask_pt_6_6,
      lru_watermark_mask_pt_5_5, lru_watermark_mask_pt_4_4, lru_watermark_mask_pt_3_3,
      lru_watermark_mask_pt_2_2, lru_watermark_mask_pt_1_1, lru_watermark_mask_pt_0_0
    )
    lru_watermark_mask_0_0 <= (((lru_watermark_mask_pt_7_7 | lru_watermark_mask_pt_3_3) | lru_watermark_mask_pt_1_1) | lru_watermark_mask_pt_0_0)
    lru_watermark_mask_1_1 <= ((lru_watermark_mask_pt_3_3 | lru_watermark_mask_pt_1_1) | lru_watermark_mask_pt_0_0)
    lru_watermark_mask_2_2 <= ((lru_watermark_mask_pt_11_11 | lru_watermark_mask_pt_1_1) | lru_watermark_mask_pt_0_0)
    lru_watermark_mask_3_3 <= (lru_watermark_mask_pt_1_1 | lru_watermark_mask_pt_0_0)
    lru_watermark_mask_4_4 <= ((lru_watermark_mask_pt_9_9 | lru_watermark_mask_pt_5_5) | lru_watermark_mask_pt_0_0)
    lru_watermark_mask_5_5 <= (lru_watermark_mask_pt_5_5 | lru_watermark_mask_pt_0_0)
    lru_watermark_mask_6_6 <= (lru_watermark_mask_pt_13_13 | lru_watermark_mask_pt_0_0)
    lru_watermark_mask_7_7 <= lru_watermark_mask_pt_0_0
    lru_watermark_mask_8_8 <= ((lru_watermark_mask_pt_8_8 | lru_watermark_mask_pt_4_4) | lru_watermark_mask_pt_2_2)
    lru_watermark_mask_9_9 <= (lru_watermark_mask_pt_4_4 | lru_watermark_mask_pt_2_2)
    lru_watermark_mask_10_10 <= (lru_watermark_mask_pt_12_12 | lru_watermark_mask_pt_2_2)
    lru_watermark_mask_11_11 <= lru_watermark_mask_pt_2_2
    lru_watermark_mask_12_12 <= (lru_watermark_mask_pt_10_10 | lru_watermark_mask_pt_6_6)
    lru_watermark_mask_13_13 <= lru_watermark_mask_pt_6_6
    lru_watermark_mask_14_14 <= lru_watermark_mask_pt_14_14
    lru_watermark_mask <= cat(
      lit(0, width: 1), lru_watermark_mask_14_14, lru_watermark_mask_13_13, lru_watermark_mask_12_12,
      lru_watermark_mask_11_11, lru_watermark_mask_10_10, lru_watermark_mask_9_9,
      lru_watermark_mask_8_8, lru_watermark_mask_7_7, lru_watermark_mask_6_6, lru_watermark_mask_5_5,
      lru_watermark_mask_4_4, lru_watermark_mask_3_3, lru_watermark_mask_2_2, lru_watermark_mask_1_1,
      lru_watermark_mask_0_0
    )
    lru_set_reset_vec_pt_0_0 <= (entry_valid_watermarked[15] == lit(0, width: 1))
    lru_set_reset_vec_pt_1_1 <= (entry_valid_watermarked[14] == lit(0, width: 1))
    lru_set_reset_vec_pt_2_2 <= (cat(entry_valid_watermarked[15], entry_valid_watermarked[14]) == lit(2, width: 2))
    lru_set_reset_vec_pt_3_3 <= (cat(entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13]) == lit(6, width: 3))
    lru_set_reset_vec_pt_4_4 <= (entry_valid_watermarked[12] == lit(0, width: 1))
    _lru_set_reset_vec_pt_5_5_225 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12]
    )
    lru_set_reset_vec_pt_5_5 <= (_lru_set_reset_vec_pt_5_5_225 == lit(14, width: 4))
    _lru_set_reset_vec_pt_6_6_226 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11]
    )
    lru_set_reset_vec_pt_6_6 <= (_lru_set_reset_vec_pt_6_6_226 == lit(30, width: 5))
    _lru_set_reset_vec_pt_7_7_227 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[10]
    )
    lru_set_reset_vec_pt_7_7 <= (_lru_set_reset_vec_pt_7_7_227 == lit(30, width: 5))
    _lru_set_reset_vec_pt_8_8_228 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10]
    )
    lru_set_reset_vec_pt_8_8 <= (_lru_set_reset_vec_pt_8_8_228 == lit(62, width: 6))
    _lru_set_reset_vec_pt_9_9_229 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9]
    )
    lru_set_reset_vec_pt_9_9 <= (_lru_set_reset_vec_pt_9_9_229 == lit(126, width: 7))
    lru_set_reset_vec_pt_10_10 <= (entry_valid_watermarked[8] == lit(0, width: 1))
    _lru_set_reset_vec_pt_11_11_230 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8]
    )
    lru_set_reset_vec_pt_11_11 <= (_lru_set_reset_vec_pt_11_11_230 == lit(254, width: 8))
    _lru_set_reset_vec_pt_12_12_231 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7]
    )
    lru_set_reset_vec_pt_12_12 <= (_lru_set_reset_vec_pt_12_12_231 == lit(0x1fe, width: 9))
    _lru_set_reset_vec_pt_13_13_232 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[6]
    )
    lru_set_reset_vec_pt_13_13 <= (_lru_set_reset_vec_pt_13_13_232 == lit(0x1fe, width: 9))
    _lru_set_reset_vec_pt_14_14_233 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6]
    )
    lru_set_reset_vec_pt_14_14 <= (_lru_set_reset_vec_pt_14_14_233 == lit(0x3fe, width: 10))
    _lru_set_reset_vec_pt_15_15_234 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5]
    )
    lru_set_reset_vec_pt_15_15 <= (_lru_set_reset_vec_pt_15_15_234 == lit(0x7fe, width: 11))
    _lru_set_reset_vec_pt_16_16_235 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[4]
    )
    lru_set_reset_vec_pt_16_16 <= (_lru_set_reset_vec_pt_16_16_235 == lit(0x1fe, width: 9))
    _lru_set_reset_vec_pt_17_17_236 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4]
    )
    lru_set_reset_vec_pt_17_17 <= (_lru_set_reset_vec_pt_17_17_236 == lit(0xffe, width: 12))
    _lru_set_reset_vec_pt_18_18_237 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3]
    )
    lru_set_reset_vec_pt_18_18 <= (_lru_set_reset_vec_pt_18_18_237 == lit(0x1ffe, width: 13))
    _lru_set_reset_vec_pt_19_19_238 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[2]
    )
    lru_set_reset_vec_pt_19_19 <= (_lru_set_reset_vec_pt_19_19_238 == lit(0x1ffe, width: 13))
    _lru_set_reset_vec_pt_20_20_239 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2]
    )
    lru_set_reset_vec_pt_20_20 <= (_lru_set_reset_vec_pt_20_20_239 == lit(0x3ffe, width: 14))
    _lru_set_reset_vec_pt_21_21_240 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1]
    )
    lru_set_reset_vec_pt_21_21 <= (_lru_set_reset_vec_pt_21_21_240 == lit(0x7ffe, width: 15))
    _lru_set_reset_vec_pt_22_22_241 = cat(
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0]
    )
    lru_set_reset_vec_pt_22_22 <= (_lru_set_reset_vec_pt_22_22_241 == lit(0xfffe, width: 16))
    _lru_set_reset_vec_pt_23_23_242 = cat(
      lru_update_event_q[4], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[14]
    )
    lru_set_reset_vec_pt_23_23 <= (_lru_set_reset_vec_pt_23_23_242 == lit(0x3ff, width: 10))
    _lru_set_reset_vec_pt_24_24_243 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8], lru_q[14]
    )
    lru_set_reset_vec_pt_24_24 <= (_lru_set_reset_vec_pt_24_24_243 == lit(0x3fe, width: 10))
    _lru_set_reset_vec_pt_25_25_244 = cat(
      lru_update_event_q[4], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[13]
    )
    lru_set_reset_vec_pt_25_25 <= (_lru_set_reset_vec_pt_25_25_244 == lit(0x7ffd, width: 15))
    _lru_set_reset_vec_pt_26_26_245 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[13]
    )
    lru_set_reset_vec_pt_26_26 <= (_lru_set_reset_vec_pt_26_26_245 == lit(0x7ffc, width: 15))
    _lru_set_reset_vec_pt_27_27_246 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[12]
    )
    lru_set_reset_vec_pt_27_27 <= (_lru_set_reset_vec_pt_27_27_246 == lit(0x7fff, width: 15))
    _lru_set_reset_vec_pt_28_28_247 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], lru_q[14], lru_q[12]
    )
    lru_set_reset_vec_pt_28_28 <= (_lru_set_reset_vec_pt_28_28_247 == lit(0x7ffe, width: 15))
    _lru_set_reset_vec_pt_29_29_248 = cat(
      lru_update_event_q[4], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[14],
      lru_q[13], lru_q[11]
    )
    lru_set_reset_vec_pt_29_29 <= (_lru_set_reset_vec_pt_29_29_248 == lit(0x3fff9, width: 18))
    _lru_set_reset_vec_pt_30_30_249 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[14],
      lru_q[13], lru_q[11]
    )
    lru_set_reset_vec_pt_30_30 <= (_lru_set_reset_vec_pt_30_30_249 == lit(0x3fff8, width: 18))
    _lru_set_reset_vec_pt_31_31_250 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[14],
      lru_q[13], lru_q[10]
    )
    lru_set_reset_vec_pt_31_31 <= (_lru_set_reset_vec_pt_31_31_250 == lit(0x3fffb, width: 18))
    _lru_set_reset_vec_pt_32_32_251 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[14],
      lru_q[13], lru_q[10]
    )
    lru_set_reset_vec_pt_32_32 <= (_lru_set_reset_vec_pt_32_32_251 == lit(0x3fffa, width: 18))
    _lru_set_reset_vec_pt_33_33_252 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[14],
      lru_q[12], lru_q[9]
    )
    lru_set_reset_vec_pt_33_33 <= (_lru_set_reset_vec_pt_33_33_252 == lit(0x3fffd, width: 18))
    _lru_set_reset_vec_pt_34_34_253 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[14],
      lru_q[12], lru_q[9]
    )
    lru_set_reset_vec_pt_34_34 <= (_lru_set_reset_vec_pt_34_34_253 == lit(0x3fffc, width: 18))
    _lru_set_reset_vec_pt_35_35_254 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[14],
      lru_q[12], lru_q[8]
    )
    lru_set_reset_vec_pt_35_35 <= (_lru_set_reset_vec_pt_35_35_254 == lit(0x3ffff, width: 18))
    _lru_set_reset_vec_pt_36_36_255 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2], lru_q[14],
      lru_q[12], lru_q[8]
    )
    lru_set_reset_vec_pt_36_36 <= (_lru_set_reset_vec_pt_36_36_255 == lit(0x3fffe, width: 18))
    _lru_set_reset_vec_pt_37_37_256 = cat(
      lru_update_event_q[4], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[13], lru_q[11], lru_q[7]
    )
    lru_set_reset_vec_pt_37_37 <= (_lru_set_reset_vec_pt_37_37_256 == lit(0xffff1, width: 20))
    _lru_set_reset_vec_pt_38_38_257 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[13], lru_q[11], lru_q[7]
    )
    lru_set_reset_vec_pt_38_38 <= (_lru_set_reset_vec_pt_38_38_257 == lit(0xffff0, width: 20))
    _lru_set_reset_vec_pt_39_39_258 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[13], lru_q[11], lru_q[6]
    )
    lru_set_reset_vec_pt_39_39 <= (_lru_set_reset_vec_pt_39_39_258 == lit(0xffff3, width: 20))
    _lru_set_reset_vec_pt_40_40_259 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[13], lru_q[11], lru_q[6]
    )
    lru_set_reset_vec_pt_40_40 <= (_lru_set_reset_vec_pt_40_40_259 == lit(0xffff2, width: 20))
    _lru_set_reset_vec_pt_41_41_260 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[13], lru_q[10], lru_q[5]
    )
    lru_set_reset_vec_pt_41_41 <= (_lru_set_reset_vec_pt_41_41_260 == lit(0xffff5, width: 20))
    _lru_set_reset_vec_pt_42_42_261 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[13], lru_q[10], lru_q[5]
    )
    lru_set_reset_vec_pt_42_42 <= (_lru_set_reset_vec_pt_42_42_261 == lit(0xffff4, width: 20))
    _lru_set_reset_vec_pt_43_43_262 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[13], lru_q[10], lru_q[4]
    )
    lru_set_reset_vec_pt_43_43 <= (_lru_set_reset_vec_pt_43_43_262 == lit(0xffff7, width: 20))
    _lru_set_reset_vec_pt_44_44_263 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[13], lru_q[10], lru_q[4]
    )
    lru_set_reset_vec_pt_44_44 <= (_lru_set_reset_vec_pt_44_44_263 == lit(0xffff6, width: 20))
    _lru_set_reset_vec_pt_45_45_264 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[12], lru_q[9], lru_q[3]
    )
    lru_set_reset_vec_pt_45_45 <= (_lru_set_reset_vec_pt_45_45_264 == lit(0xffff9, width: 20))
    _lru_set_reset_vec_pt_46_46_265 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[12], lru_q[9], lru_q[3]
    )
    lru_set_reset_vec_pt_46_46 <= (_lru_set_reset_vec_pt_46_46_265 == lit(0xffff8, width: 20))
    _lru_set_reset_vec_pt_47_47_266 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[12], lru_q[9], lru_q[2]
    )
    lru_set_reset_vec_pt_47_47 <= (_lru_set_reset_vec_pt_47_47_266 == lit(0xffffb, width: 20))
    _lru_set_reset_vec_pt_48_48_267 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[12], lru_q[9], lru_q[2]
    )
    lru_set_reset_vec_pt_48_48 <= (_lru_set_reset_vec_pt_48_48_267 == lit(0xffffa, width: 20))
    _lru_set_reset_vec_pt_49_49_268 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[12], lru_q[8], lru_q[1]
    )
    lru_set_reset_vec_pt_49_49 <= (_lru_set_reset_vec_pt_49_49_268 == lit(0xffffd, width: 20))
    _lru_set_reset_vec_pt_50_50_269 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[14], lru_q[12], lru_q[8], lru_q[1]
    )
    lru_set_reset_vec_pt_50_50 <= (_lru_set_reset_vec_pt_50_50_269 == lit(0xffffc, width: 20))
    _lru_set_reset_vec_pt_51_51_270 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[0], lru_q[14], lru_q[12], lru_q[8], lru_q[0]
    )
    lru_set_reset_vec_pt_51_51 <= (_lru_set_reset_vec_pt_51_51_270 == lit(0xfffff, width: 20))
    _lru_set_reset_vec_pt_52_52_271 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], lru_q[14], lru_q[12], lru_q[8], lru_q[0]
    )
    lru_set_reset_vec_pt_52_52 <= (_lru_set_reset_vec_pt_52_52_271 == lit(0xffffe, width: 20))
    _lru_set_reset_vec_pt_53_53_272 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15]
    )
    lru_set_reset_vec_pt_53_53 <= (_lru_set_reset_vec_pt_53_53_272 == lit(0x3ffff, width: 20))
    _lru_set_reset_vec_pt_54_54_273 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[14]
    )
    lru_set_reset_vec_pt_54_54 <= (_lru_set_reset_vec_pt_54_54_273 == lit(0x3ffff, width: 20))
    _lru_set_reset_vec_pt_55_55_274 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0],
      entry_match_q[15], entry_match_q[14]
    )
    lru_set_reset_vec_pt_55_55 <= (_lru_set_reset_vec_pt_55_55_274 == lit(0x3fffd, width: 20))
    _lru_set_reset_vec_pt_56_56_275 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14],
      entry_match_q[13]
    )
    lru_set_reset_vec_pt_56_56 <= (_lru_set_reset_vec_pt_56_56_275 == lit(0x3fff9, width: 20))
    _lru_set_reset_vec_pt_57_57_276 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13]
    )
    lru_set_reset_vec_pt_57_57 <= (_lru_set_reset_vec_pt_57_57_276 == lit(0xffff9, width: 22))
    _lru_set_reset_vec_pt_58_58_277 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[12]
    )
    lru_set_reset_vec_pt_58_58 <= (_lru_set_reset_vec_pt_58_58_277 == lit(0x3ffff, width: 20))
    _lru_set_reset_vec_pt_59_59_278 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12]
    )
    lru_set_reset_vec_pt_59_59 <= (_lru_set_reset_vec_pt_59_59_278 == lit(0x1ffff1, width: 23))
    _lru_set_reset_vec_pt_60_60_279 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0],
      entry_match_q[15], entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11]
    )
    lru_set_reset_vec_pt_60_60 <= (_lru_set_reset_vec_pt_60_60_279 == lit(0x3ffe1, width: 20))
    _lru_set_reset_vec_pt_61_61_280 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11]
    )
    lru_set_reset_vec_pt_61_61 <= (_lru_set_reset_vec_pt_61_61_280 == lit(0x3fffe1, width: 24))
    _lru_set_reset_vec_pt_62_62_281 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[10]
    )
    lru_set_reset_vec_pt_62_62 <= (_lru_set_reset_vec_pt_62_62_281 == lit(0x3fffe1, width: 24))
    _lru_set_reset_vec_pt_63_63_282 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10]
    )
    lru_set_reset_vec_pt_63_63 <= (_lru_set_reset_vec_pt_63_63_282 == lit(0x7fffc1, width: 25))
    _lru_set_reset_vec_pt_64_64_283 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9]
    )
    lru_set_reset_vec_pt_64_64 <= (_lru_set_reset_vec_pt_64_64_283 == lit(0xffff81, width: 26))
    _lru_set_reset_vec_pt_65_65_284 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_match_q[8]
    )
    lru_set_reset_vec_pt_65_65 <= (_lru_set_reset_vec_pt_65_65_284 == lit(0x3ff, width: 12))
    _lru_set_reset_vec_pt_66_66_285 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8]
    )
    lru_set_reset_vec_pt_66_66 <= (_lru_set_reset_vec_pt_66_66_285 == lit(0x1ffff01, width: 27))
    _lru_set_reset_vec_pt_67_67_286 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8],
      entry_match_q[7]
    )
    lru_set_reset_vec_pt_67_67 <= (_lru_set_reset_vec_pt_67_67_286 == lit(0x3fe01, width: 20))
    _lru_set_reset_vec_pt_68_68_287 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8],
      entry_match_q[7]
    )
    lru_set_reset_vec_pt_68_68 <= (_lru_set_reset_vec_pt_68_68_287 == lit(0x3fffe01, width: 28))
    _lru_set_reset_vec_pt_69_69_288 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8],
      entry_match_q[6]
    )
    lru_set_reset_vec_pt_69_69 <= (_lru_set_reset_vec_pt_69_69_288 == lit(0x3fffe01, width: 28))
    _lru_set_reset_vec_pt_70_70_289 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8],
      entry_match_q[7], entry_match_q[6]
    )
    lru_set_reset_vec_pt_70_70 <= (_lru_set_reset_vec_pt_70_70_289 == lit(0x7fffc01, width: 29))
    _lru_set_reset_vec_pt_71_71_290 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8],
      entry_match_q[7], entry_match_q[6], entry_match_q[5]
    )
    lru_set_reset_vec_pt_71_71 <= (_lru_set_reset_vec_pt_71_71_290 == lit(0xffff801, width: 30))
    _lru_set_reset_vec_pt_72_72_291 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_match_q[15], entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11],
      entry_match_q[10], entry_match_q[9], entry_match_q[8], entry_match_q[4]
    )
    lru_set_reset_vec_pt_72_72 <= (_lru_set_reset_vec_pt_72_72_291 == lit(0x3ffe01, width: 24))
    _lru_set_reset_vec_pt_73_73_292 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8],
      entry_match_q[7], entry_match_q[6], entry_match_q[5], entry_match_q[4]
    )
    lru_set_reset_vec_pt_73_73 <= (_lru_set_reset_vec_pt_73_73_292 == lit(0x1ffff001, width: 31))
    _lru_set_reset_vec_pt_74_74_293 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8],
      entry_match_q[7], entry_match_q[6], entry_match_q[5], entry_match_q[4], entry_match_q[3]
    )
    lru_set_reset_vec_pt_74_74 <= (_lru_set_reset_vec_pt_74_74_293 == lit(0x3fffe001, width: 32))
    _lru_set_reset_vec_pt_75_75_294 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_match_q[15], entry_match_q[14],
      entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9],
      entry_match_q[8], entry_match_q[7], entry_match_q[6], entry_match_q[5], entry_match_q[4],
      entry_match_q[2]
    )
    lru_set_reset_vec_pt_75_75 <= (_lru_set_reset_vec_pt_75_75_294 == lit(0xfffe001, width: 30))
    _lru_set_reset_vec_pt_76_76_295 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8],
      entry_match_q[7], entry_match_q[6], entry_match_q[5], entry_match_q[4], entry_match_q[3],
      entry_match_q[2]
    )
    lru_set_reset_vec_pt_76_76 <= (_lru_set_reset_vec_pt_76_76_295 == lit(0x7fffc001, width: 33))
    _lru_set_reset_vec_pt_77_77_296 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_match_q[15], entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11],
      entry_match_q[10], entry_match_q[9], entry_match_q[8], entry_match_q[7], entry_match_q[6],
      entry_match_q[5], entry_match_q[4], entry_match_q[3], entry_match_q[2], entry_match_q[1]
    )
    lru_set_reset_vec_pt_77_77 <= (_lru_set_reset_vec_pt_77_77_296 == lit(0x7fff8001, width: 33))
    _lru_set_reset_vec_pt_78_78_297 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8],
      entry_match_q[7], entry_match_q[6], entry_match_q[5], entry_match_q[4], entry_match_q[3],
      entry_match_q[2], entry_match_q[1]
    )
    lru_set_reset_vec_pt_78_78 <= (_lru_set_reset_vec_pt_78_78_297 == lit(0xffff8001, width: 34))
    _lru_set_reset_vec_pt_79_79_298 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[15], entry_match_q[14], entry_match_q[13],
      entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8],
      entry_match_q[7], entry_match_q[6], entry_match_q[5], entry_match_q[4], entry_match_q[3],
      entry_match_q[2], entry_match_q[1], entry_match_q[0]
    )
    lru_set_reset_vec_pt_79_79 <= (_lru_set_reset_vec_pt_79_79_298 == lit(0x1ffff0001, width: 35))
    lru_set_reset_vec_pt <= cat(
      lru_set_reset_vec_pt_79_79, lru_set_reset_vec_pt_78_78, lru_set_reset_vec_pt_77_77,
      lru_set_reset_vec_pt_76_76, lru_set_reset_vec_pt_75_75, lru_set_reset_vec_pt_74_74,
      lru_set_reset_vec_pt_73_73, lru_set_reset_vec_pt_72_72, lru_set_reset_vec_pt_71_71,
      lru_set_reset_vec_pt_70_70, lru_set_reset_vec_pt_69_69, lru_set_reset_vec_pt_68_68,
      lru_set_reset_vec_pt_67_67, lru_set_reset_vec_pt_66_66, lru_set_reset_vec_pt_65_65,
      lru_set_reset_vec_pt_64_64, lru_set_reset_vec_pt_63_63, lru_set_reset_vec_pt_62_62,
      lru_set_reset_vec_pt_61_61, lru_set_reset_vec_pt_60_60, lru_set_reset_vec_pt_59_59,
      lru_set_reset_vec_pt_58_58, lru_set_reset_vec_pt_57_57, lru_set_reset_vec_pt_56_56,
      lru_set_reset_vec_pt_55_55, lru_set_reset_vec_pt_54_54, lru_set_reset_vec_pt_53_53,
      lru_set_reset_vec_pt_52_52, lru_set_reset_vec_pt_51_51, lru_set_reset_vec_pt_50_50,
      lru_set_reset_vec_pt_49_49, lru_set_reset_vec_pt_48_48, lru_set_reset_vec_pt_47_47,
      lru_set_reset_vec_pt_46_46, lru_set_reset_vec_pt_45_45, lru_set_reset_vec_pt_44_44,
      lru_set_reset_vec_pt_43_43, lru_set_reset_vec_pt_42_42, lru_set_reset_vec_pt_41_41,
      lru_set_reset_vec_pt_40_40, lru_set_reset_vec_pt_39_39, lru_set_reset_vec_pt_38_38,
      lru_set_reset_vec_pt_37_37, lru_set_reset_vec_pt_36_36, lru_set_reset_vec_pt_35_35,
      lru_set_reset_vec_pt_34_34, lru_set_reset_vec_pt_33_33, lru_set_reset_vec_pt_32_32,
      lru_set_reset_vec_pt_31_31, lru_set_reset_vec_pt_30_30, lru_set_reset_vec_pt_29_29,
      lru_set_reset_vec_pt_28_28, lru_set_reset_vec_pt_27_27, lru_set_reset_vec_pt_26_26,
      lru_set_reset_vec_pt_25_25, lru_set_reset_vec_pt_24_24, lru_set_reset_vec_pt_23_23,
      lru_set_reset_vec_pt_22_22, lru_set_reset_vec_pt_21_21, lru_set_reset_vec_pt_20_20,
      lru_set_reset_vec_pt_19_19, lru_set_reset_vec_pt_18_18, lru_set_reset_vec_pt_17_17,
      lru_set_reset_vec_pt_16_16, lru_set_reset_vec_pt_15_15, lru_set_reset_vec_pt_14_14,
      lru_set_reset_vec_pt_13_13, lru_set_reset_vec_pt_12_12, lru_set_reset_vec_pt_11_11,
      lru_set_reset_vec_pt_10_10, lru_set_reset_vec_pt_9_9, lru_set_reset_vec_pt_8_8,
      lru_set_reset_vec_pt_7_7, lru_set_reset_vec_pt_6_6, lru_set_reset_vec_pt_5_5,
      lru_set_reset_vec_pt_4_4, lru_set_reset_vec_pt_3_3, lru_set_reset_vec_pt_2_2,
      lru_set_reset_vec_pt_1_1, lru_set_reset_vec_pt_0_0
    )
    lru_reset_vec_0_0 <= ((lru_set_reset_vec_pt_79_79 | lru_set_reset_vec_pt_51_51) | lru_set_reset_vec_pt_21_21)
    lru_reset_vec_1_1 <= ((lru_set_reset_vec_pt_76_76 | lru_set_reset_vec_pt_49_49) | lru_set_reset_vec_pt_18_18)
    lru_reset_vec_2_2 <= ((lru_set_reset_vec_pt_73_73 | lru_set_reset_vec_pt_47_47) | lru_set_reset_vec_pt_15_15)
    lru_reset_vec_3_3 <= ((lru_set_reset_vec_pt_70_70 | lru_set_reset_vec_pt_45_45) | lru_set_reset_vec_pt_12_12)
    lru_reset_vec_4_4 <= ((lru_set_reset_vec_pt_66_66 | lru_set_reset_vec_pt_43_43) | lru_set_reset_vec_pt_9_9)
    lru_reset_vec_5_5 <= ((lru_set_reset_vec_pt_63_63 | lru_set_reset_vec_pt_41_41) | lru_set_reset_vec_pt_6_6)
    lru_reset_vec_6_6 <= ((lru_set_reset_vec_pt_59_59 | lru_set_reset_vec_pt_39_39) | lru_set_reset_vec_pt_3_3)
    lru_reset_vec_7_7 <= ((lru_set_reset_vec_pt_55_55 | lru_set_reset_vec_pt_37_37) | lru_set_reset_vec_pt_0_0)
    _lru_reset_vec_8_8_299 = (((lru_set_reset_vec_pt_79_79 | lru_set_reset_vec_pt_78_78) | lru_set_reset_vec_pt_35_35) | lru_set_reset_vec_pt_19_19)
    lru_reset_vec_8_8 <= (_lru_reset_vec_8_8_299 | lru_set_reset_vec_pt_18_18)
    _lru_reset_vec_9_9_300 = (((lru_set_reset_vec_pt_73_73 | lru_set_reset_vec_pt_71_71) | lru_set_reset_vec_pt_33_33) | lru_set_reset_vec_pt_13_13)
    lru_reset_vec_9_9 <= (_lru_reset_vec_9_9_300 | lru_set_reset_vec_pt_12_12)
    _lru_reset_vec_10_10_301 = (((lru_set_reset_vec_pt_66_66 | lru_set_reset_vec_pt_64_64) | lru_set_reset_vec_pt_31_31) | lru_set_reset_vec_pt_7_7)
    lru_reset_vec_10_10 <= (_lru_reset_vec_10_10_301 | lru_set_reset_vec_pt_6_6)
    _lru_reset_vec_11_11_302 = (((lru_set_reset_vec_pt_59_59 | lru_set_reset_vec_pt_56_56) | lru_set_reset_vec_pt_29_29) | lru_set_reset_vec_pt_1_1)
    lru_reset_vec_11_11 <= (_lru_reset_vec_11_11_302 | lru_set_reset_vec_pt_0_0)
    _lru_reset_vec_12_12_303 = (((lru_set_reset_vec_pt_79_79 | lru_set_reset_vec_pt_78_78) | lru_set_reset_vec_pt_76_76) | lru_set_reset_vec_pt_74_74)
    _lru_reset_vec_12_12_304 = (((_lru_reset_vec_12_12_303 | lru_set_reset_vec_pt_27_27) | lru_set_reset_vec_pt_16_16) | lru_set_reset_vec_pt_15_15)
    lru_reset_vec_12_12 <= ((_lru_reset_vec_12_12_304 | lru_set_reset_vec_pt_13_13) | lru_set_reset_vec_pt_12_12)
    _lru_reset_vec_13_13_305 = (((lru_set_reset_vec_pt_66_66 | lru_set_reset_vec_pt_64_64) | lru_set_reset_vec_pt_63_63) | lru_set_reset_vec_pt_60_60)
    _lru_reset_vec_13_13_306 = (((_lru_reset_vec_13_13_305 | lru_set_reset_vec_pt_25_25) | lru_set_reset_vec_pt_4_4) | lru_set_reset_vec_pt_3_3)
    lru_reset_vec_13_13 <= ((_lru_reset_vec_13_13_306 | lru_set_reset_vec_pt_1_1) | lru_set_reset_vec_pt_0_0)
    _lru_reset_vec_14_14_307 = (((_lru_reset_vec_12_12_303 | lru_set_reset_vec_pt_73_73) | lru_set_reset_vec_pt_71_71) | lru_set_reset_vec_pt_70_70)
    _lru_reset_vec_14_14_308 = (((_lru_reset_vec_14_14_307 | lru_set_reset_vec_pt_67_67) | lru_set_reset_vec_pt_23_23) | lru_set_reset_vec_pt_10_10)
    _lru_reset_vec_14_14_309 = (((_lru_reset_vec_14_14_308 | lru_set_reset_vec_pt_9_9) | lru_set_reset_vec_pt_7_7) | lru_set_reset_vec_pt_6_6)
    _lru_reset_vec_14_14_310 = (((_lru_reset_vec_14_14_309 | lru_set_reset_vec_pt_4_4) | lru_set_reset_vec_pt_3_3) | lru_set_reset_vec_pt_1_1)
    lru_reset_vec_14_14 <= (_lru_reset_vec_14_14_310 | lru_set_reset_vec_pt_0_0)
    lru_reset_vec <= cat(
      lru_reset_vec_14_14, lru_reset_vec_13_13, lru_reset_vec_12_12, lru_reset_vec_11_11,
      lru_reset_vec_10_10, lru_reset_vec_9_9, lru_reset_vec_8_8, lru_reset_vec_7_7, lru_reset_vec_6_6,
      lru_reset_vec_5_5, lru_reset_vec_4_4, lru_reset_vec_3_3, lru_reset_vec_2_2, lru_reset_vec_1_1,
      lru_reset_vec_0_0
    )
    lru_set_vec_0_0 <= ((lru_set_reset_vec_pt_77_77 | lru_set_reset_vec_pt_52_52) | lru_set_reset_vec_pt_22_22)
    lru_set_vec_1_1 <= ((lru_set_reset_vec_pt_74_74 | lru_set_reset_vec_pt_50_50) | lru_set_reset_vec_pt_20_20)
    lru_set_vec_2_2 <= ((lru_set_reset_vec_pt_71_71 | lru_set_reset_vec_pt_48_48) | lru_set_reset_vec_pt_17_17)
    lru_set_vec_3_3 <= ((lru_set_reset_vec_pt_68_68 | lru_set_reset_vec_pt_46_46) | lru_set_reset_vec_pt_14_14)
    lru_set_vec_4_4 <= ((lru_set_reset_vec_pt_64_64 | lru_set_reset_vec_pt_44_44) | lru_set_reset_vec_pt_11_11)
    lru_set_vec_5_5 <= ((lru_set_reset_vec_pt_61_61 | lru_set_reset_vec_pt_42_42) | lru_set_reset_vec_pt_8_8)
    lru_set_vec_6_6 <= ((lru_set_reset_vec_pt_57_57 | lru_set_reset_vec_pt_40_40) | lru_set_reset_vec_pt_5_5)
    lru_set_vec_7_7 <= ((lru_set_reset_vec_pt_53_53 | lru_set_reset_vec_pt_38_38) | lru_set_reset_vec_pt_2_2)
    _lru_set_vec_8_8_311 = (((lru_set_reset_vec_pt_75_75 | lru_set_reset_vec_pt_74_74) | lru_set_reset_vec_pt_36_36) | lru_set_reset_vec_pt_22_22)
    lru_set_vec_8_8 <= (_lru_set_vec_8_8_311 | lru_set_reset_vec_pt_21_21)
    _lru_set_vec_9_9_312 = (((lru_set_reset_vec_pt_69_69 | lru_set_reset_vec_pt_68_68) | lru_set_reset_vec_pt_34_34) | lru_set_reset_vec_pt_17_17)
    lru_set_vec_9_9 <= (_lru_set_vec_9_9_312 | lru_set_reset_vec_pt_15_15)
    _lru_set_vec_10_10_313 = (((lru_set_reset_vec_pt_62_62 | lru_set_reset_vec_pt_61_61) | lru_set_reset_vec_pt_32_32) | lru_set_reset_vec_pt_11_11)
    lru_set_vec_10_10 <= (_lru_set_vec_10_10_313 | lru_set_reset_vec_pt_9_9)
    _lru_set_vec_11_11_314 = (((lru_set_reset_vec_pt_54_54 | lru_set_reset_vec_pt_53_53) | lru_set_reset_vec_pt_30_30) | lru_set_reset_vec_pt_5_5)
    lru_set_vec_11_11 <= (_lru_set_vec_11_11_314 | lru_set_reset_vec_pt_3_3)
    _lru_set_vec_12_12_315 = (((lru_set_reset_vec_pt_72_72 | lru_set_reset_vec_pt_71_71) | lru_set_reset_vec_pt_69_69) | lru_set_reset_vec_pt_68_68)
    _lru_set_vec_12_12_316 = (((_lru_set_vec_12_12_315 | lru_set_reset_vec_pt_28_28) | lru_set_reset_vec_pt_22_22) | lru_set_reset_vec_pt_21_21)
    lru_set_vec_12_12 <= ((_lru_set_vec_12_12_316 | lru_set_reset_vec_pt_20_20) | lru_set_reset_vec_pt_18_18)
    _lru_set_vec_13_13_317 = (((lru_set_reset_vec_pt_58_58 | lru_set_reset_vec_pt_57_57) | lru_set_reset_vec_pt_54_54) | lru_set_reset_vec_pt_53_53)
    _lru_set_vec_13_13_318 = (((_lru_set_vec_13_13_317 | lru_set_reset_vec_pt_26_26) | lru_set_reset_vec_pt_11_11) | lru_set_reset_vec_pt_9_9)
    lru_set_vec_13_13 <= ((_lru_set_vec_13_13_318 | lru_set_reset_vec_pt_8_8) | lru_set_reset_vec_pt_6_6)
    _lru_set_vec_14_14_319 = (((lru_set_reset_vec_pt_65_65 | lru_set_reset_vec_pt_64_64) | lru_set_reset_vec_pt_62_62) | lru_set_reset_vec_pt_61_61)
    _lru_set_vec_14_14_320 = (((_lru_set_vec_14_14_319 | lru_set_reset_vec_pt_58_58) | lru_set_reset_vec_pt_57_57) | lru_set_reset_vec_pt_54_54)
    _lru_set_vec_14_14_321 = (((_lru_set_vec_14_14_320 | lru_set_reset_vec_pt_53_53) | lru_set_reset_vec_pt_24_24) | lru_set_reset_vec_pt_22_22)
    _lru_set_vec_14_14_322 = (((_lru_set_vec_14_14_321 | lru_set_reset_vec_pt_21_21) | lru_set_reset_vec_pt_20_20) | lru_set_reset_vec_pt_18_18)
    _lru_set_vec_14_14_323 = (((_lru_set_vec_14_14_322 | lru_set_reset_vec_pt_17_17) | lru_set_reset_vec_pt_15_15) | lru_set_reset_vec_pt_14_14)
    lru_set_vec_14_14 <= (_lru_set_vec_14_14_323 | lru_set_reset_vec_pt_12_12)
    lru_set_vec <= cat(
      lru_set_vec_14_14, lru_set_vec_13_13, lru_set_vec_12_12, lru_set_vec_11_11, lru_set_vec_10_10,
      lru_set_vec_9_9, lru_set_vec_8_8, lru_set_vec_7_7, lru_set_vec_6_6, lru_set_vec_5_5,
      lru_set_vec_4_4, lru_set_vec_3_3, lru_set_vec_2_2, lru_set_vec_1_1, lru_set_vec_0_0
    )
    lru_way_encode_pt_0_0 <= (lru_eff_14_14 == lit(1, width: 1))
    lru_way_encode_pt_1_1 <= (cat(lru_eff_14_14, lru_eff_13_13) == lit(1, width: 2))
    lru_way_encode_pt_2_2 <= (cat(lru_eff_14_14, lru_eff_12_12) == lit(3, width: 2))
    lru_way_encode_pt_3_3 <= (cat(lru_eff_14_14, lru_eff_13_13, lru_eff_11_11) == lit(1, width: 3))
    lru_way_encode_pt_4_4 <= (cat(lru_eff_14_14, lru_eff_13_13, lru_eff_10_10) == lit(3, width: 3))
    lru_way_encode_pt_5_5 <= (cat(lru_eff_14_14, lru_eff_12_12, lru_eff_9_9) == lit(5, width: 3))
    lru_way_encode_pt_6_6 <= (cat(lru_eff_14_14, lru_eff_12_12, lru_eff_8_8) == lit(7, width: 3))
    lru_way_encode_pt_7_7 <= (cat(lru_eff_14_14, lru_eff_13_13, lru_eff_11_11, lru_eff_7_7) == lit(1, width: 4))
    lru_way_encode_pt_8_8 <= (cat(lru_eff_14_14, lru_eff_13_13, lru_eff_11_11, lru_eff_6_6) == lit(3, width: 4))
    lru_way_encode_pt_9_9 <= (cat(lru_eff_14_14, lru_eff_13_13, lru_eff_10_10, lru_eff_5_5) == lit(5, width: 4))
    lru_way_encode_pt_10_10 <= (cat(lru_eff_14_14, lru_eff_13_13, lru_eff_10_10, lru_eff_4_4) == lit(7, width: 4))
    lru_way_encode_pt_11_11 <= (cat(lru_eff_14_14, lru_eff_12_12, lru_eff_9_9, lru_eff_3_3) == lit(9, width: 4))
    lru_way_encode_pt_12_12 <= (cat(lru_eff_14_14, lru_eff_12_12, lru_eff_9_9, lru_eff_2_2) == lit(11, width: 4))
    lru_way_encode_pt_13_13 <= (cat(lru_eff_14_14, lru_eff_12_12, lru_eff_8_8, lru_eff_1_1) == lit(13, width: 4))
    lru_way_encode_pt_14_14 <= (cat(lru_eff_14_14, lru_eff_12_12, lru_eff_8_8, lru_eff_0_0) == lit(15, width: 4))
    lru_way_encode_pt <= cat(
      lru_way_encode_pt_14_14, lru_way_encode_pt_13_13, lru_way_encode_pt_12_12,
      lru_way_encode_pt_11_11, lru_way_encode_pt_10_10, lru_way_encode_pt_9_9, lru_way_encode_pt_8_8,
      lru_way_encode_pt_7_7, lru_way_encode_pt_6_6, lru_way_encode_pt_5_5, lru_way_encode_pt_4_4,
      lru_way_encode_pt_3_3, lru_way_encode_pt_2_2, lru_way_encode_pt_1_1, lru_way_encode_pt_0_0
    )
    _lru_way_encode_0_0_324 = (((lru_way_encode_pt_14_14 | lru_way_encode_pt_13_13) | lru_way_encode_pt_12_12) | lru_way_encode_pt_11_11)
    _lru_way_encode_0_0_325 = (((_lru_way_encode_0_0_324 | lru_way_encode_pt_10_10) | lru_way_encode_pt_9_9) | lru_way_encode_pt_8_8)
    lru_way_encode_0_0 <= (_lru_way_encode_0_0_325 | lru_way_encode_pt_7_7)
    lru_way_encode_1_1 <= (((lru_way_encode_pt_6_6 | lru_way_encode_pt_5_5) | lru_way_encode_pt_4_4) | lru_way_encode_pt_3_3)
    lru_way_encode_2_2 <= (lru_way_encode_pt_2_2 | lru_way_encode_pt_1_1)
    lru_way_encode_3_3 <= lru_way_encode_pt_0_0
    lru_way_encode <= cat(lru_way_encode_3_3, lru_way_encode_2_2, lru_way_encode_1_1, lru_way_encode_0_0)
    cam_mask_bits_pt_0_0 <= (tlb_rel_data_q[78] == lit(0, width: 1))
    cam_mask_bits_pt_1_1 <= (cat(tlb_rel_data_q[79], tlb_rel_data_q[78], tlb_rel_data_q[77]) == lit(5, width: 3))
    cam_mask_bits_pt_2_2 <= (tlb_rel_data_q[77] == lit(0, width: 1))
    cam_mask_bits_pt_3_3 <= (cat(tlb_rel_data_q[79], tlb_rel_data_q[78], tlb_rel_data_q[77]) == lit(6, width: 3))
    cam_mask_bits_pt_4_4 <= (cat(tlb_rel_data_q[78], tlb_rel_data_q[77]) == lit(0, width: 2))
    cam_mask_bits_pt_5_5 <= (cat(tlb_rel_data_q[79], tlb_rel_data_q[77], tlb_rel_data_q[76]) == lit(3, width: 3))
    cam_mask_bits_pt_6_6 <= (cat(tlb_rel_data_q[79], tlb_rel_data_q[78], tlb_rel_data_q[77], tlb_rel_data_q[76]) == lit(15, width: 4))
    cam_mask_bits_pt_7_7 <= (cat(tlb_rel_data_q[79], tlb_rel_data_q[76]) == lit(2, width: 2))
    cam_mask_bits_pt_8_8 <= (cat(ex6_data_in_q[7], ex6_data_in_q[6]) == lit(3, width: 2))
    cam_mask_bits_pt_9_9 <= (cat(ex6_data_in_q[7], ex6_data_in_q[6]) == lit(0, width: 2))
    cam_mask_bits_pt_10_10 <= (ex6_data_in_q[5] == lit(0, width: 1))
    cam_mask_bits_pt_11_11 <= (cat(ex6_data_in_q[6], ex6_data_in_q[5]) == lit(0, width: 2))
    cam_mask_bits_pt_12_12 <= (cat(ex6_data_in_q[7], ex6_data_in_q[4]) == lit(3, width: 2))
    cam_mask_bits_pt_13_13 <= (cat(ex6_data_in_q[8], ex6_data_in_q[7], ex6_data_in_q[5], ex6_data_in_q[4]) == lit(3, width: 4))
    cam_mask_bits_pt_14_14 <= (cat(ex6_data_in_q[8], ex6_data_in_q[7], ex6_data_in_q[6], ex6_data_in_q[5], ex6_data_in_q[4]) == lit(23, width: 5))
    cam_mask_bits_pt_15_15 <= (cat(ex6_data_in_q[8], ex6_data_in_q[7], ex6_data_in_q[6], ex6_data_in_q[5], ex6_data_in_q[4]) == lit(19, width: 5))
    cam_mask_bits_pt_16_16 <= (cat(ex6_data_in_q[8], ex6_data_in_q[7], ex6_data_in_q[6], ex6_data_in_q[5], ex6_data_in_q[4]) == lit(21, width: 5))
    cam_mask_bits_pt_17_17 <= (cat(ex6_data_in_q[7], ex6_data_in_q[4]) == lit(0, width: 2))
    cam_mask_bits_pt_18_18 <= (cat(ex6_data_in_q[8], ex6_data_in_q[7], ex6_data_in_q[6], ex6_data_in_q[5], ex6_data_in_q[4]) == lit(26, width: 5))
    cam_mask_bits_pt <= cat(
      cam_mask_bits_pt_18_18, cam_mask_bits_pt_17_17, cam_mask_bits_pt_16_16, cam_mask_bits_pt_15_15,
      cam_mask_bits_pt_14_14, cam_mask_bits_pt_13_13, cam_mask_bits_pt_12_12, cam_mask_bits_pt_11_11,
      cam_mask_bits_pt_10_10, cam_mask_bits_pt_9_9, cam_mask_bits_pt_8_8, cam_mask_bits_pt_7_7,
      cam_mask_bits_pt_6_6, cam_mask_bits_pt_5_5, cam_mask_bits_pt_4_4, cam_mask_bits_pt_3_3,
      cam_mask_bits_pt_2_2, cam_mask_bits_pt_1_1, cam_mask_bits_pt_0_0
    )
    tlb_rel_cmpmask_0_0 <= cam_mask_bits_pt_4_4
    tlb_rel_cmpmask_1_1 <= cam_mask_bits_pt_0_0
    tlb_rel_cmpmask_2_2 <= (cam_mask_bits_pt_2_2 | cam_mask_bits_pt_0_0)
    tlb_rel_cmpmask_3_3 <= (((cam_mask_bits_pt_6_6 | cam_mask_bits_pt_5_5) | cam_mask_bits_pt_2_2) | cam_mask_bits_pt_1_1)
    tlb_rel_cmpmask <= cat(tlb_rel_cmpmask_3_3, tlb_rel_cmpmask_2_2, tlb_rel_cmpmask_1_1, tlb_rel_cmpmask_0_0)
    tlb_rel_xbitmask_0_0 <= cam_mask_bits_pt_1_1
    tlb_rel_xbitmask_1_1 <= cam_mask_bits_pt_3_3
    tlb_rel_xbitmask_2_2 <= cam_mask_bits_pt_6_6
    tlb_rel_xbitmask_3_3 <= cam_mask_bits_pt_7_7
    tlb_rel_xbitmask <= cat(tlb_rel_xbitmask_3_3, tlb_rel_xbitmask_2_2, tlb_rel_xbitmask_1_1, tlb_rel_xbitmask_0_0)
    ex6_data_cmpmask_0_0 <= (((cam_mask_bits_pt_17_17 | cam_mask_bits_pt_12_12) | cam_mask_bits_pt_11_11) | cam_mask_bits_pt_8_8)
    _ex6_data_cmpmask_1_1_326 = (((cam_mask_bits_pt_17_17 | cam_mask_bits_pt_12_12) | cam_mask_bits_pt_11_11) | cam_mask_bits_pt_9_9)
    ex6_data_cmpmask_1_1 <= (_ex6_data_cmpmask_1_1_326 | cam_mask_bits_pt_8_8)
    _ex6_data_cmpmask_2_2_327 = (((cam_mask_bits_pt_17_17 | cam_mask_bits_pt_12_12) | cam_mask_bits_pt_10_10) | cam_mask_bits_pt_9_9)
    ex6_data_cmpmask_2_2 <= (_ex6_data_cmpmask_2_2_327 | cam_mask_bits_pt_8_8)
    _ex6_data_cmpmask_3_3_328 = (((cam_mask_bits_pt_17_17 | cam_mask_bits_pt_15_15) | cam_mask_bits_pt_14_14) | cam_mask_bits_pt_13_13)
    ex6_data_cmpmask_3_3 <= (((_ex6_data_cmpmask_3_3_328 | cam_mask_bits_pt_12_12) | cam_mask_bits_pt_10_10) | cam_mask_bits_pt_8_8)
    ex6_data_cmpmask <= cat(ex6_data_cmpmask_3_3, ex6_data_cmpmask_2_2, ex6_data_cmpmask_1_1, ex6_data_cmpmask_0_0)
    ex6_data_xbitmask_0_0 <= cam_mask_bits_pt_15_15
    ex6_data_xbitmask_1_1 <= cam_mask_bits_pt_16_16
    ex6_data_xbitmask_2_2 <= cam_mask_bits_pt_14_14
    ex6_data_xbitmask_3_3 <= cam_mask_bits_pt_18_18
    ex6_data_xbitmask <= cat(ex6_data_xbitmask_3_3, ex6_data_xbitmask_2_2, ex6_data_xbitmask_1_1, ex6_data_xbitmask_0_0)
    wr_array_par_0_0 <= reduce_xor(wr_array_data_nopar[5..0])
    wr_array_par_1_1 <= reduce_xor(wr_array_data_nopar[12..6])
    wr_array_par_2_2 <= reduce_xor(wr_array_data_nopar[20..13])
    wr_array_par_3_3 <= reduce_xor(wr_array_data_nopar[28..21])
    wr_array_par_4_4 <= reduce_xor(wr_array_data_nopar[36..29])
    wr_array_par_5_5 <= reduce_xor(wr_array_data_nopar[44..37])
    wr_array_par_6_6 <= reduce_xor(wr_array_data_nopar[50..45])
    wr_array_par_7_7 <= reduce_xor(wr_cam_data[16..9])
    wr_array_par_8_8 <= reduce_xor(wr_cam_data[20..17])
    wr_array_par_9_9 <= reduce_xor(wr_cam_data[26..21])
    wr_array_par_10_10 <= reduce_xor(wr_cam_data[35..28])
    wr_array_par_11_11 <= reduce_xor(wr_cam_data[43..36])
    wr_array_par_12_12 <= reduce_xor(wr_cam_data[51..44])
    wr_array_par_13_13 <= reduce_xor(wr_cam_data[59..52])
    wr_array_par_14_14 <= reduce_xor(wr_cam_data[67..60])
    wr_array_par_15_15 <= reduce_xor(wr_cam_data[75..68])
    wr_array_par_16_16 <= reduce_xor(wr_cam_data[83..76])
    wr_array_par <= cat(
      wr_array_par_16_16, wr_array_par_15_15, wr_array_par_14_14, wr_array_par_13_13,
      wr_array_par_12_12, wr_array_par_11_11, wr_array_par_10_10, wr_array_par_9_9, wr_array_par_8_8,
      wr_array_par_7_7, wr_array_par_6_6, wr_array_par_5_5, wr_array_par_4_4, wr_array_par_3_3,
      wr_array_par_2_2, wr_array_par_1_1, wr_array_par_0_0
    )
    _wr_array_data_16_0_329 = (((tlb_rel_val_q[4..1] != lit(0, width: 4)) & (tlb_rel_val_q[0] == lit(1, width: 1))) | (por_seq_q != lit(0, width: 3)))
    _wr_array_data_16_0_330 = cat(
      wr_array_par_16_16, wr_array_par_15_15, wr_array_par_14_14, wr_array_par_13_13,
      wr_array_par_12_12, wr_array_par_11_11, wr_array_par_10_10, wr_array_par_9_9, wr_array_par_8_8,
      wr_array_par_7_7
    )
    _wr_array_data_16_0_331 = cat(
      wr_array_par_6_6, wr_array_par_5_5, wr_array_par_4_4, wr_array_par_3_3, wr_array_par_2_2,
      wr_array_par_1_1, wr_array_par_0_0
    )
    _wr_array_data_16_0_332 = cat(
      wr_array_par_15_15, wr_array_par_14_14, wr_array_par_13_13, wr_array_par_12_12,
      wr_array_par_11_11, wr_array_par_10_10, wr_array_par_9_9, wr_array_par_8_8, wr_array_par_7_7
    )
    _wr_array_data_16_0_333 = cat(
      wr_array_par_5_5, wr_array_par_4_4, wr_array_par_3_3, wr_array_par_2_2, wr_array_par_1_1,
      wr_array_par_0_0
    )
    _wr_array_data_16_0_334 = cat(
      (wr_array_par_16_16 ^ mmucr1_q[3]), _wr_array_data_16_0_332, (wr_array_par_6_6 ^ mmucr1_q[2]),
      _wr_array_data_16_0_333
    )
    wr_array_data_16_0 <= mux(_wr_array_data_16_0_329, cat(_wr_array_data_16_0_330, _wr_array_data_16_0_331), mux(_eptr_d_34, _wr_array_data_16_0_334, lit(0, width: 17)))
    wr_array_data <= cat(wr_array_data_nopar, wr_array_data_16_0)
    unused_dc_0_0 <= reduce_or(bcfg_spare_latch_q_b)
    unused_dc_1_1 <= reduce_or(bcfg_spare_latch_q)
    unused_dc_2_2 <= reduce_or(bcfg_rpn2_48to51_latch_q_b)
    unused_dc_3_3 <= reduce_or(bcfg_rpn2_32to47_latch_q_b)
    unused_dc_4_4 <= reduce_or(por_wr_array_data[16..0])
    unused_dc_5_5 <= ex7_ttype_q[0]
    unused_dc_6_6 <= ex7_ttype_q[2]
    unused_dc_7_7 <= (lcb_delay_lclkr_dc[0] | lcb_mpw1_dc_b[0])
    unused_dc_9_9 <= (cam_mpw1_b[0] | cam_delay_lclkr[0])
    unused_dc_10_10 <= (pc_func_sl_thold_0_b | pc_func_sl_force)
    unused_dc_13_13 <= reduce_or(ex1_ra_entry_q)
    unused_dc_14_14 <= reduce_or(bcfg_attr_latch_q_b)
    unused_dc_15_15 <= reduce_or(bcfg_rpn_48to51_latch_q_b)
    unused_dc_16_16 <= reduce_or(bcfg_rpn_32to47_latch_q_b)
    unused_dc_17_17 <= reduce_or(bcfg_rpn_22to31_latch_q_b)
    unused_dc_18_18 <= reduce_or(bcfg_epn_48to51_latch_q_b)
    unused_dc_19_19 <= reduce_or(bcfg_epn_32to47_latch_q_b)
    unused_dc_20_20 <= reduce_or(bcfg_epn_16to31_latch_q_b)
    unused_dc_21_21 <= reduce_or(bcfg_epn_0to15_latch_q_b)
    unused_dc_22_22 <= reduce_or(cam_hit_entry)
    unused_dc_23_23 <= reduce_or(attr_np2[5..0])
    unused_dc_24_24 <= reduce_or(attr_np2[20..15])
    unused_dc_25_25 <= (iu2_cam_cmp_data_q[27] | ex4_rd_cam_data_q[27])
    unused_dc_26_26 <= reduce_or(tlb_rel_data_q[65..62])
    unused_dc_27_27 <= (ex6_ttype_q[0] & ex6_state_q[3])
    unused_dc_28_28 <= (iu2_multihit_enab & reduce_or(iu2_first_hit_entry))
    unused_dc_29_29 <= mmucr1_q[6]
    unused_dc <= cat(
      unused_dc_29_29, unused_dc_28_28, unused_dc_27_27, unused_dc_26_26, unused_dc_25_25,
      unused_dc_24_24, unused_dc_23_23, unused_dc_22_22, unused_dc_21_21, unused_dc_20_20,
      unused_dc_19_19, unused_dc_18_18, unused_dc_17_17, unused_dc_16_16, unused_dc_15_15,
      unused_dc_14_14, unused_dc_13_13, xu_iu_is_eratilx, lit(0, width: 1), unused_dc_10_10,
      unused_dc_9_9, lit(0, width: 1), unused_dc_7_7, unused_dc_6_6, unused_dc_5_5, unused_dc_4_4,
      unused_dc_3_3, unused_dc_2_2, unused_dc_1_1, unused_dc_0_0
    )
    iu2_cmp_data_calc_par_0_0 <= reduce_xor(iu2_array_cmp_data_q[22..17])
    iu2_cmp_data_calc_par_1_1 <= reduce_xor(iu2_array_cmp_data_q[29..23])
    iu2_cmp_data_calc_par_2_2 <= reduce_xor(iu2_array_cmp_data_q[37..30])
    iu2_cmp_data_calc_par_3_3 <= reduce_xor(iu2_array_cmp_data_q[45..38])
    iu2_cmp_data_calc_par_4_4 <= reduce_xor(iu2_array_cmp_data_q[53..46])
    iu2_cmp_data_calc_par_5_5 <= reduce_xor(iu2_array_cmp_data_q[61..54])
    iu2_cmp_data_calc_par_6_6 <= reduce_xor(iu2_array_cmp_data_q[67..62])
    iu2_cmp_data_calc_par_7_7 <= reduce_xor(iu2_cam_cmp_data_q[16..9])
    iu2_cmp_data_calc_par_8_8 <= reduce_xor(iu2_cam_cmp_data_q[20..17])
    iu2_cmp_data_calc_par_9_9 <= reduce_xor(iu2_cam_cmp_data_q[26..21])
    iu2_cmp_data_calc_par_10_10 <= reduce_xor(iu2_cam_cmp_data_q[35..28])
    iu2_cmp_data_calc_par_11_11 <= reduce_xor(iu2_cam_cmp_data_q[43..36])
    iu2_cmp_data_calc_par_12_12 <= reduce_xor(iu2_cam_cmp_data_q[51..44])
    iu2_cmp_data_calc_par_13_13 <= reduce_xor(iu2_cam_cmp_data_q[59..52])
    iu2_cmp_data_calc_par_14_14 <= reduce_xor(iu2_cam_cmp_data_q[67..60])
    iu2_cmp_data_calc_par_15_15 <= reduce_xor(iu2_cam_cmp_data_q[75..68])
    iu2_cmp_data_calc_par_16_16 <= reduce_xor(iu2_cam_cmp_data_q[83..76])
    iu2_cmp_data_calc_par_17_17 <= reduce_xor(iu2_cam_cmp_data_q[8..1])
    iu2_cmp_data_calc_par <= cat(
      iu2_cmp_data_calc_par_17_17, iu2_cmp_data_calc_par_16_16, iu2_cmp_data_calc_par_15_15,
      iu2_cmp_data_calc_par_14_14, iu2_cmp_data_calc_par_13_13, iu2_cmp_data_calc_par_12_12,
      iu2_cmp_data_calc_par_11_11, iu2_cmp_data_calc_par_10_10, iu2_cmp_data_calc_par_9_9,
      iu2_cmp_data_calc_par_8_8, iu2_cmp_data_calc_par_7_7, iu2_cmp_data_calc_par_6_6,
      iu2_cmp_data_calc_par_5_5, iu2_cmp_data_calc_par_4_4, iu2_cmp_data_calc_par_3_3,
      iu2_cmp_data_calc_par_2_2, iu2_cmp_data_calc_par_1_1, iu2_cmp_data_calc_par_0_0
    )
    ex4_rd_data_calc_par_0_0 <= reduce_xor(ex4_rd_array_data_q[22..17])
    ex4_rd_data_calc_par_1_1 <= reduce_xor(ex4_rd_array_data_q[29..23])
    ex4_rd_data_calc_par_2_2 <= reduce_xor(ex4_rd_array_data_q[37..30])
    ex4_rd_data_calc_par_3_3 <= reduce_xor(ex4_rd_array_data_q[45..38])
    ex4_rd_data_calc_par_4_4 <= reduce_xor(ex4_rd_array_data_q[53..46])
    ex4_rd_data_calc_par_5_5 <= reduce_xor(ex4_rd_array_data_q[61..54])
    ex4_rd_data_calc_par_6_6 <= reduce_xor(ex4_rd_array_data_q[67..62])
    ex4_rd_data_calc_par_7_7 <= reduce_xor(ex4_rd_cam_data_q[16..9])
    ex4_rd_data_calc_par_8_8 <= reduce_xor(ex4_rd_cam_data_q[20..17])
    ex4_rd_data_calc_par_9_9 <= reduce_xor(ex4_rd_cam_data_q[26..21])
    ex4_rd_data_calc_par_10_10 <= reduce_xor(ex4_rd_cam_data_q[35..28])
    ex4_rd_data_calc_par_11_11 <= reduce_xor(ex4_rd_cam_data_q[43..36])
    ex4_rd_data_calc_par_12_12 <= reduce_xor(ex4_rd_cam_data_q[51..44])
    ex4_rd_data_calc_par_13_13 <= reduce_xor(ex4_rd_cam_data_q[59..52])
    ex4_rd_data_calc_par_14_14 <= reduce_xor(ex4_rd_cam_data_q[67..60])
    ex4_rd_data_calc_par_15_15 <= reduce_xor(ex4_rd_cam_data_q[75..68])
    ex4_rd_data_calc_par_16_16 <= reduce_xor(ex4_rd_cam_data_q[83..76])
    ex4_rd_data_calc_par_17_17 <= reduce_xor(ex4_rd_cam_data_q[8..1])
    ex4_rd_data_calc_par <= cat(
      ex4_rd_data_calc_par_17_17, ex4_rd_data_calc_par_16_16, ex4_rd_data_calc_par_15_15,
      ex4_rd_data_calc_par_14_14, ex4_rd_data_calc_par_13_13, ex4_rd_data_calc_par_12_12,
      ex4_rd_data_calc_par_11_11, ex4_rd_data_calc_par_10_10, ex4_rd_data_calc_par_9_9,
      ex4_rd_data_calc_par_8_8, ex4_rd_data_calc_par_7_7, ex4_rd_data_calc_par_6_6,
      ex4_rd_data_calc_par_5_5, ex4_rd_data_calc_par_4_4, ex4_rd_data_calc_par_3_3,
      ex4_rd_data_calc_par_2_2, ex4_rd_data_calc_par_1_1, ex4_rd_data_calc_par_0_0
    )
    _addr_enable_0_0_335 = ((((snoop_val_q[2] & snoop_val_q[1]) & snoop_attr_q[25]) & (~snoop_attr_q[24])) & snoop_attr_q[23])
    _addr_enable_0_0_336 = (((_addr_enable_0_0_335 & snoop_attr_q[22]) | _comp_pid_81) | (iu_ierat_iu0_val & (~(snoop_val_q[2] & snoop_val_q[1]))))
    addr_enable_0_0 <= ((~csinv_complete) & _addr_enable_0_0_336)
    _addr_enable_1_1_337 = ((((snoop_val_q[2] & snoop_val_q[1]) & (~snoop_attr_q[24])) & snoop_attr_q[23]) & snoop_attr_q[22])
    _addr_enable_1_1_338 = ((_addr_enable_1_1_337 | _comp_pid_81) | (iu_ierat_iu0_val & (~(snoop_val_q[2] & snoop_val_q[1]))))
    addr_enable_1_1 <= ((~csinv_complete) & _addr_enable_1_1_338)
    addr_enable <= cat(addr_enable_1_1, addr_enable_0_0)
    class_enable_0_0 <= mux((mmucr1_q[1] == lit(0, width: 1)), lit(0, width: 1), pid_enable)
    _class_enable_1_1_339 = mux((csinv_complete == lit(1, width: 1)), lit(0, width: 1), ((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[24] == lit(1, width: 1))))
    class_enable_1_1 <= mux((mmucr1_q[1] == lit(1, width: 1)), lit(0, width: 1), _class_enable_1_1_339)
    class_enable_2_2 <= mux((mmucr1_q[1] == lit(1, width: 1)), lit(0, width: 1), _class_enable_1_1_339)
    class_enable <= cat(class_enable_2_2, class_enable_1_1, class_enable_0_0)
    comp_extclass_0_0 <= snoop_attr_q[6]
    comp_extclass <= cat(lit(0, width: 1), comp_extclass_0_0)
    extclass_enable_0_0 <= ((~csinv_complete) & (((snoop_val_q[2] & snoop_val_q[1]) & (~snoop_attr_q[24])) & snoop_attr_q[22]))
    extclass_enable_1_1 <= (csinv_complete | ((snoop_val_q[2] & snoop_val_q[1]) & snoop_attr_q[7]))
    extclass_enable <= cat(extclass_enable_1_1, extclass_enable_0_0)
    state_enable_0_0 <= ((~csinv_complete) & _addr_enable_1_1_338)
    _state_enable_1_1_340 = (((((snoop_val_q[2] & snoop_val_q[1]) & (~snoop_attr_q[24])) & snoop_attr_q[23]) | _comp_pid_81) | (iu_ierat_iu0_val & (~(snoop_val_q[2] & snoop_val_q[1]))))
    state_enable_1_1 <= ((~csinv_complete) & _state_enable_1_1_340)
    state_enable <= cat(state_enable_1_1, state_enable_0_0)
    _comp_thdid_0_0_341 = ((snoop_attr_q[0] & ((mmucr1_q[0] & snoop_val_q[2]) & snoop_val_q[1])) | (ex1_pid_q[8] & ((mmucr1_q[0] & (~(snoop_val_q[2] & snoop_val_q[1]))) & ex1_ieratsx)))
    _comp_thdid_0_0_342 = (_comp_thdid_0_0_341 | (iu1_pid_d[8] & ((mmucr1_q[0] & (~(snoop_val_q[2] & snoop_val_q[1]))) & (~ex1_ieratsx))))
    comp_thdid_0_0 <= (_comp_thdid_0_0_342 | ((snoop_val_q[2] & snoop_val_q[1]) & (~mmucr1_q[0])))
    _comp_thdid_1_1_343 = ((snoop_attr_q[1] & ((mmucr1_q[0] & snoop_val_q[2]) & snoop_val_q[1])) | (ex1_pid_q[9] & ((mmucr1_q[0] & (~(snoop_val_q[2] & snoop_val_q[1]))) & ex1_ieratsx)))
    _comp_thdid_1_1_344 = (_comp_thdid_1_1_343 | (iu1_pid_d[9] & ((mmucr1_q[0] & (~(snoop_val_q[2] & snoop_val_q[1]))) & (~ex1_ieratsx))))
    comp_thdid_1_1 <= (_comp_thdid_1_1_344 | ((snoop_val_q[2] & snoop_val_q[1]) & (~mmucr1_q[0])))
    _comp_thdid_2_2_345 = ((snoop_attr_q[2] & ((mmucr1_q[0] & snoop_val_q[2]) & snoop_val_q[1])) | (ex1_pid_q[10] & ((mmucr1_q[0] & (~(snoop_val_q[2] & snoop_val_q[1]))) & ex1_ieratsx)))
    _comp_thdid_2_2_346 = (_comp_thdid_2_2_345 | (iu1_pid_d[10] & ((mmucr1_q[0] & (~(snoop_val_q[2] & snoop_val_q[1]))) & (~ex1_ieratsx))))
    comp_thdid_2_2 <= (_comp_thdid_2_2_346 | ((snoop_val_q[2] & snoop_val_q[1]) & (~mmucr1_q[0])))
    _comp_thdid_3_3_347 = ((snoop_attr_q[3] & ((mmucr1_q[0] & snoop_val_q[2]) & snoop_val_q[1])) | (ex1_pid_q[11] & ((mmucr1_q[0] & (~(snoop_val_q[2] & snoop_val_q[1]))) & ex1_ieratsx)))
    _comp_thdid_3_3_348 = (_comp_thdid_3_3_347 | (iu1_pid_d[11] & ((mmucr1_q[0] & (~(snoop_val_q[2] & snoop_val_q[1]))) & (~ex1_ieratsx))))
    _comp_thdid_3_3_349 = (((ex1_ttype_q[0] & ex1_tlbsel_q[1]) & (~ex1_tlbsel_q[0])) & (~(snoop_val_q[2] & snoop_val_q[1])))
    _comp_thdid_3_3_350 = ((_comp_thdid_3_3_348 | ((snoop_val_q[2] & snoop_val_q[1]) & (~mmucr1_q[0]))) | (ex1_valid_q & (_comp_thdid_3_3_349 & (~mmucr1_q[0]))))
    _comp_thdid_3_3_351 = ((((~reduce_or(ex1_valid_q)) | (~ex1_ttype_q[0])) | (ex1_tlbsel_q != lit(2, width: 2))) & (~(snoop_val_q[2] & snoop_val_q[1])))
    comp_thdid_3_3 <= (_comp_thdid_3_3_350 | (iu_ierat_iu0_thdid & (_comp_thdid_3_3_351 & (~mmucr1_q[0]))))
    comp_thdid <= cat(comp_thdid_3_3, comp_thdid_2_2, comp_thdid_1_1, comp_thdid_0_0)
    thdid_enable_0_0 <= (pid_enable & mmucr1_q[0])
    _thdid_enable_1_1_352 = (iu_ierat_iu0_val | (((reduce_or(ex1_valid_q) & ex1_ttype_q[0]) & ex1_tlbsel_q[1]) & (~ex1_tlbsel_q[0])))
    thdid_enable_1_1 <= (_thdid_enable_1_1_352 & (((~mmucr1_q[0]) & (~(snoop_val_q[2] & snoop_val_q[1]))) & (~csinv_complete)))
    thdid_enable <= cat(thdid_enable_1_1, thdid_enable_0_0)
    bypass_attr_np1_10_6 <= ccr2_frat_paranoia_q[9..5]
    bypass_attr_np1_14_11 <= ccr2_frat_paranoia_q[4..1]
    bypass_attr_np1 <= cat(lit(0, width: 6), bypass_attr_np1_14_11, bypass_attr_np1_10_6, lit(63, width: 6))
    ierat_iu_iu2_error_0_0 <= (iu2_miss_sig | iu2_parerr_sig)
    ierat_iu_iu2_error_1_1 <= (iu2_miss_sig | iu2_multihit_sig)
    ierat_iu_iu2_error_2_2 <= (((iu2_miss_sig | iu2_multihit_sig) | iu2_parerr_sig) | iu2_isi_sig)
    ierat_iu_iu2_error <= cat(ierat_iu_iu2_error_2_2, ierat_iu_iu2_error_1_1, ierat_iu_iu2_error_0_0)
    iu1_debug_d_1_1 <= (snoop_val_q[2] & snoop_val_q[1])
    iu1_debug_d_2_2 <= reduce_or(tlb_rel_val_q[4..1])
    iu1_debug_d_3_3 <= (reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_val_q[0])
    iu1_debug_d_6_6 <= ((snoop_val_q[2] & snoop_val_q[1]) & (~reduce_or(tlb_rel_val_q[4..1])))
    iu1_debug_d <= cat(
      comp_request, comp_invalidate, csinv_complete, lit(0, width: 1), iu1_debug_d_6_6, ex1_ieratsx,
      iu_ierat_iu0_val, iu1_debug_d_3_3, iu1_debug_d_2_2, iu1_debug_d_1_1, lit(0, width: 1)
    )
    iu2_debug_d_5_1 <= cat(lit(0, width: 1), iu1_first_hit_entry)
    iu2_debug_d <= cat(iu1_debug_q, iu2_debug_d_5_1, iu1_multihit)
    lru_debug_d_19_19 <= (((reduce_or(_iu2_tlbreq_d_32) & (~iu1_flush_enab_q)) & cam_hit) & lru_way_is_hit_entry)
    lru_debug_d_20_20 <= ((_lru_update_event_d_6_6_127 & (~ex6_tlbsel_q[0])) & lru_way_is_written)
    lru_debug_d_22_22 <= (snoop_val_q[2] & snoop_val_q[1])
    lru_debug_d_23_23 <= ((tlb_rel_data_q[66] & reduce_or(tlb_rel_val_q[4..1])) & tlb_rel_val_q[0])
    lru_debug_d <= cat(
      lru_debug_d_23_23, lru_debug_d_22_22, csinv_complete, lru_debug_d_20_20, lru_debug_d_19_19,
      lru_eff, lru_way_encode
    )
    ierat_iu_debug_group0_0_0 <= iu2_debug_q[7]
    ierat_iu_debug_group0_1_1 <= iu2_debug_q[15]
    ierat_iu_debug_group0_2_2 <= iu2_debug_q[16]
    ierat_iu_debug_group0_3_3 <= ex3_eratsx_data_q[4]
    ierat_iu_debug_group0 <= cat(
      iu2_cam_cmp_data_q, ierat_iu_debug_group0_3_3, ierat_iu_debug_group0_2_2,
      ierat_iu_debug_group0_1_1, ierat_iu_debug_group0_0_0
    )
    ierat_iu_debug_group1_0_0 <= (lru_update_event_q[2] | lru_update_event_q[1])
    ierat_iu_debug_group1_2_2 <= iu2_debug_q[6]
    ierat_iu_debug_group1_3_3 <= iu2_debug_q[7]
    ierat_iu_debug_group1_4_4 <= iu2_debug_q[8]
    ierat_iu_debug_group1_5_5 <= iu2_debug_q[9]
    ierat_iu_debug_group1_6_6 <= iu2_debug_q[10]
    ierat_iu_debug_group1_7_7 <= iu2_debug_q[11]
    ierat_iu_debug_group1_8_8 <= iu2_debug_q[12]
    ierat_iu_debug_group1_9_9 <= iu2_debug_q[13]
    ierat_iu_debug_group1_10_10 <= iu2_debug_q[14]
    ierat_iu_debug_group1_11_11 <= iu2_debug_q[15]
    ierat_iu_debug_group1_12_12 <= iu2_debug_q[16]
    ierat_iu_debug_group1_17_13 <= iu2_debug_q[5..1]
    ierat_iu_debug_group1_18_18 <= iu2_debug_q[0]
    ierat_iu_debug_group1_19_19 <= ex3_eratsx_data_q[4]
    ierat_iu_debug_group1 <= cat(
      iu2_array_cmp_data_q, ierat_iu_debug_group1_19_19, ierat_iu_debug_group1_18_18,
      ierat_iu_debug_group1_17_13, ierat_iu_debug_group1_12_12, ierat_iu_debug_group1_11_11,
      ierat_iu_debug_group1_10_10, ierat_iu_debug_group1_9_9, ierat_iu_debug_group1_8_8,
      ierat_iu_debug_group1_7_7, ierat_iu_debug_group1_6_6, ierat_iu_debug_group1_5_5,
      ierat_iu_debug_group1_4_4, ierat_iu_debug_group1_3_3, ierat_iu_debug_group1_2_2, iu2_prefetch_q,
      ierat_iu_debug_group1_0_0
    )
    ierat_iu_debug_group2_0_0 <= iu2_debug_q[7]
    ierat_iu_debug_group2_1_1 <= iu2_debug_q[15]
    ierat_iu_debug_group2_2_2 <= iu2_debug_q[16]
    ierat_iu_debug_group2_3_3 <= ex3_eratsx_data_q[4]
    ierat_iu_debug_group2_8_4 <= cat(lit(0, width: 1), watermark_q)
    ierat_iu_debug_group2_13_9 <= cat(lit(0, width: 1), lru_debug_q[3..0])
    ierat_iu_debug_group2_23_14 <= cat(lru_update_event_q[9..1], iu2_debug_q[0])
    ierat_iu_debug_group2_39_24 <= cat(lit(0, width: 1), lru_debug_q[18..4])
    ierat_iu_debug_group2_55_40 <= cat(lit(0, width: 1), lru_q)
    ierat_iu_debug_group2 <= cat(
      entry_valid_q, entry_match_q, ierat_iu_debug_group2_55_40, ierat_iu_debug_group2_39_24,
      ierat_iu_debug_group2_23_14, ierat_iu_debug_group2_13_9, ierat_iu_debug_group2_8_4,
      ierat_iu_debug_group2_3_3, ierat_iu_debug_group2_2_2, ierat_iu_debug_group2_1_1,
      ierat_iu_debug_group2_0_0
    )
    ierat_iu_debug_group3_3_0 <= lru_debug_q[3..0]
    ierat_iu_debug_group3_19_4 <= cat(lit(0, width: 1), lru_debug_q[18..4])
    ierat_iu_debug_group3_35_20 <= cat(lit(0, width: 1), lru_q)
    ierat_iu_debug_group3_72_68 <= cat(lit(0, width: 1), watermark_q)
    ierat_iu_debug_group3_77_73 <= lru_debug_q[23..19]
    ierat_iu_debug_group3_78_78 <= (lru_update_event_q[2] | lru_update_event_q[1])
    ierat_iu_debug_group3_83_79 <= iu2_debug_q[5..1]
    ierat_iu_debug_group3_84_84 <= iu2_debug_q[7]
    ierat_iu_debug_group3_85_85 <= iu2_debug_q[15]
    ierat_iu_debug_group3_86_86 <= iu2_debug_q[16]
    ierat_iu_debug_group3_87_87 <= ex3_eratsx_data_q[4]
    ierat_iu_debug_group3 <= cat(
      ierat_iu_debug_group3_87_87, ierat_iu_debug_group3_86_86, ierat_iu_debug_group3_85_85,
      ierat_iu_debug_group3_84_84, ierat_iu_debug_group3_83_79, ierat_iu_debug_group3_78_78,
      ierat_iu_debug_group3_77_73, ierat_iu_debug_group3_72_68, entry_valid_q, entry_match_q,
      ierat_iu_debug_group3_35_20, ierat_iu_debug_group3_19_4, ierat_iu_debug_group3_3_0
    )
    ac_func_scan_out_0_0 <= snoop_val_latch_scout[2]
    ac_func_scan_out_1_1 <= ex1_valid_latch_scout
    ac_func_scan_out <= cat(ac_func_scan_out_1_1, ac_func_scan_out_0_0)
    sov_0 <= cat(
      ex1_valid_latch_scout, ex1_ttype_latch_scout, ex1_ws_latch_scout, ex1_ra_entry_latch_scout,
      ex1_state_latch_scout, ex1_pid_latch_scout, ex1_extclass_latch_scout, ex1_tlbsel_latch_scout,
      ex2_valid_latch_scout, ex2_ttype_latch_scout, ex2_ws_latch_scout, ex2_ra_entry_latch_scout,
      ex2_state_latch_scout, ex2_pid_latch_scout, ex2_extclass_latch_scout, ex2_tlbsel_latch_scout,
      ex3_valid_latch_scout, ex3_ttype_latch_scout, ex3_ws_latch_scout, ex3_ra_entry_latch_scout,
      ex3_state_latch_scout, ex3_pid_latch_scout, ex3_extclass_latch_scout, ex3_tlbsel_latch_scout,
      ex3_eratsx_data_latch_scout, ex4_valid_latch_scout, ex4_ttype_latch_scout, ex4_ws_latch_scout,
      ex4_ra_entry_latch_scout, ex4_state_latch_scout, ex4_pid_latch_scout, ex4_extclass_latch_scout,
      ex4_tlbsel_latch_scout, ex4_data_out_latch_scout, ex5_valid_latch_scout, ex5_ttype_latch_scout,
      ex5_ws_latch_scout, ex5_ra_entry_latch_scout, ex5_state_latch_scout, ex5_pid_latch_scout,
      ex5_extclass_latch_scout, ex5_tlbsel_latch_scout, ex5_data_in_latch_scout,
      ex6_valid_latch_scout, ex6_ttype_latch_scout, ex6_ws_latch_scout, ex6_ra_entry_latch_scout,
      ex6_state_latch_scout, ex6_pid_latch_scout, ex6_extclass_latch_scout, ex6_tlbsel_latch_scout,
      ex6_data_in_latch_scout, iu1_flush_enab_latch_scout, iu2_n_flush_req_latch_scout,
      hold_req_latch_scout, tlb_miss_latch_scout, tlb_flushed_latch_scout,
      tlb_req_inprogress_latch_scout, iu1_valid_latch_scout, iu1_state_latch_scout,
      iu1_pid_latch_scout, iu1_nonspec_latch_scout, iu1_prefetch_latch_scout,
      iu2_prefetch_latch_scout, iu2_valid_latch_scout, iu2_state_latch_scout, iu2_pid_latch_scout,
      iu2_nonspec_latch_scout, iu2_miss_latch_scout, iu2_multihit_latch_scout, iu2_parerr_latch_scout,
      iu2_isi_latch_scout, iu2_tlbreq_latch_scout, iu2_perf_itlb_latch_scout,
      iu2_multihit_b_pt_latch_scout, iu2_first_hit_entry_pt_latch_scout, iu2_cam_cmp_data_latch_scout,
      iu2_array_cmp_data_latch_scout, ex4_rd_cam_data_latch_scout, ex4_rd_array_data_latch_scout,
      ex3_parerr_latch_scout, ex4_parerr_latch_scout, ex4_ieen_latch_scout, ex5_ieen_latch_scout,
      ex6_ieen_latch_scout, mmucr1_latch_scout, xhdl4_rpn_holdreg_0_rpn_holdreg_latch_scout,
      entry_valid_latch_scout, entry_match_latch_scout, watermark_latch_scout, eptr_latch_scout,
      lru_latch_scout, lru_update_event_latch_scout, lru_debug_latch_scout,
      iu_xu_ord_write_done_latch_scout, iu_xu_ord_read_done_latch_scout,
      iu_xu_ord_par_err_latch_scout, cp_ic_csinv_comp_latch_scout
    )
    sov_1 <= cat(
      snoop_val_latch_scout, spare_a_latch_scout, snoop_attr_latch_scout, snoop_addr_latch_scout,
      spare_b_latch_scout, por_seq_latch_scout, tlb_rel_val_latch_scout, tlb_rel_data_latch_scout,
      iu_mm_ierat_flush_latch_scout, iu_xu_ierat_ex2_flush_latch_scout,
      ccr2_frat_paranoia_latch_scout, ccr2_notlb_latch_scout, xucr4_mmu_mchk_latch_scout,
      mchk_flash_inv_latch_scout, ex7_valid_latch_scout, ex7_ttype_latch_scout,
      ex7_tlbsel_latch_scout, iu1_debug_latch_scout, iu2_debug_latch_scout, iu1_stg_act_latch_scout,
      iu2_stg_act_latch_scout, iu3_stg_act_latch_scout, ex1_stg_act_latch_scout,
      ex2_stg_act_latch_scout, ex3_stg_act_latch_scout, ex4_stg_act_latch_scout,
      ex5_stg_act_latch_scout, ex6_stg_act_latch_scout, ex7_stg_act_latch_scout,
      tlb_rel_act_latch_scout, snoop_act_latch_scout, iu_pc_err_ierat_multihit_latch_scout,
      iu_pc_err_ierat_parity_latch_scout, trace_bus_enable_latch_scout,
      an_ac_grffence_en_dc_latch_scout
    )
    spare_q <= cat(spare_a_latch_dout, spare_b_latch_dout)
    bsov <= cat(
      bcfg_epn_0to15_latch_scan_out, bcfg_epn_16to31_latch_scan_out, bcfg_epn_32to47_latch_scan_out,
      bcfg_epn_48to51_latch_scan_out, bcfg_rpn_22to31_latch_scan_out, bcfg_rpn_32to47_latch_scan_out,
      bcfg_rpn_48to51_latch_scan_out, bcfg_attr_latch_scan_out, bcfg_rpn2_32to47_latch_scan_out,
      bcfg_rpn2_48to51_latch_scan_out, bcfg_spare_latch_scan_out
    )
    bcfg_q <= cat(
      bcfg_epn_0to15_latch_q, bcfg_epn_16to31_latch_q, bcfg_epn_32to47_latch_q,
      bcfg_epn_48to51_latch_q, bcfg_rpn_22to31_latch_q, bcfg_rpn_32to47_latch_q,
      bcfg_rpn_48to51_latch_q, bcfg_attr_latch_q, bcfg_rpn2_32to47_latch_q, bcfg_rpn2_48to51_latch_q,
      bcfg_spare_latch_q
    )
    bcfg_q_b <= cat(
      bcfg_epn_0to15_latch_q_b, bcfg_epn_16to31_latch_q_b, bcfg_epn_32to47_latch_q_b,
      bcfg_epn_48to51_latch_q_b, bcfg_rpn_22to31_latch_q_b, bcfg_rpn_32to47_latch_q_b,
      bcfg_rpn_48to51_latch_q_b, bcfg_attr_latch_q_b, bcfg_rpn2_32to47_latch_q_b,
      bcfg_rpn2_48to51_latch_q_b, bcfg_spare_latch_q_b
    )
  end
end
