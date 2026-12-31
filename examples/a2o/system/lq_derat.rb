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
# //******************************************************************************
# //* TITLE: Data Side Effective to Real Address Translation
# //* NAME: lq_derat.vhdl
# //******************************************************************************

# dev/verilog/work/lq_derat.v:38 (fixed configuration)
class LqDerat < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_derat"
  end

  input :gnd
  input :vdd
  input :vcs
  input :clk
  input :rst
  input :pc_xu_init_reset
  input :pc_xu_ccflush_dc
  input :tc_scan_dis_dc_b
  input :tc_scan_diag_dc
  input :tc_lbist_en_dc
  input :an_ac_atpg_en_dc
  input :an_ac_grffence_en_dc
  input :lcb_d_mode_dc
  input :lcb_clkoff_dc_b
  input :lcb_act_dis_dc
  input :lcb_mpw1_dc_b, width: 5
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc, width: 5
  input :pc_func_sl_thold_2
  input :pc_func_slp_sl_thold_2
  input :pc_func_slp_nsl_thold_2
  input :pc_cfg_slp_sl_thold_2
  input :pc_regf_slp_sl_thold_2
  input :pc_time_sl_thold_2
  input :pc_sg_2
  input :pc_fce_2
  input :cam_clkoff_dc_b
  input :cam_act_dis_dc
  input :cam_d_mode_dc
  input :cam_delay_lclkr_dc, width: 5
  input :cam_mpw1_dc_b, width: 5
  input :cam_mpw2_dc_b
  input :ac_func_scan_in, width: 2
  output :ac_func_scan_out, width: 2
  input :ac_ccfg_scan_in
  output :ac_ccfg_scan_out
  input :time_scan_in
  output :time_scan_out
  input :regf_scan_in, width: 7
  output :regf_scan_out, width: 7
  input :dec_derat_ex1_derat_act
  input :dec_derat_ex0_val
  input :dec_derat_ex0_is_extload
  input :dec_derat_ex0_is_extstore
  input :dec_derat_ex1_itag, width: 7
  input :dec_derat_ex1_pfetch_val
  input :dec_derat_ex1_is_load
  input :dec_derat_ex1_is_store
  input :dec_derat_ex1_is_touch
  input :dec_derat_ex1_icbtls_instr
  input :dec_derat_ex1_icblc_instr
  input :dec_derat_ex1_ra_eq_ea
  input :dec_derat_ex1_byte_rev
  input :byp_derat_ex2_req_aborted
  input :dcc_derat_ex3_strg_noop
  input :dcc_derat_ex5_blk_tlb_req
  input :dcc_derat_ex6_cplt
  input :dcc_derat_ex6_cplt_itag, width: 7
  input :dir_derat_ex2_epn_arr, width: 52
  input :dir_derat_ex2_epn_nonarr, width: 52
  input :iu_lq_recirc_val
  input :iu_lq_cp_next_itag, width: 7
  input :lsq_ctl_oldest_tid
  input :lsq_ctl_oldest_itag, width: 7
  output :derat_dcc_ex4_restart
  output :derat_dcc_ex4_setHold
  output :derat_dcc_clr_hold
  output :derat_dcc_emq_idle
  input :xu_lq_act
  input :xu_lq_val
  input :xu_lq_is_eratre
  input :xu_lq_is_eratwe
  input :xu_lq_is_eratsx
  input :xu_lq_is_eratilx
  input :xu_lq_ws, width: 2
  input :xu_lq_ra_entry, width: 5
  input :xu_lq_rs_data, width: 64
  output :lq_xu_ex5_data, width: 64
  output :lq_xu_ord_par_err
  output :lq_xu_ord_read_done
  output :lq_xu_ord_write_done
  input :iu_lq_isync
  input :iu_lq_csync
  input :mm_derat_rel_val, width: 5
  input :mm_derat_rel_data, width: 132
  input :mm_derat_rel_emq, width: 4
  input :mm_lq_itag, width: 7
  input :mm_lq_tlb_miss
  input :mm_lq_tlb_inelig
  input :mm_lq_pt_fault
  input :mm_lq_lrat_miss
  input :mm_lq_tlb_multihit
  input :mm_lq_tlb_par_err
  input :mm_lq_lru_par_err
  input :lsq_ctl_rv0_binv_val
  input :mm_lq_snoop_coming
  input :mm_lq_snoop_val
  input :mm_lq_snoop_attr, width: 26
  input :mm_lq_snoop_vpn, width: 52
  output :lq_mm_snoop_ack
  output :derat_dec_rv1_snoop_addr, width: 52
  output :derat_rv1_snoop_val
  input :iu_lq_cp_flush
  output :derat_dec_hole_all
  output :derat_dcc_ex3_e
  output :derat_dcc_ex3_itagHit
  output :derat_dcc_ex4_rpn, width: 30
  output :derat_dcc_ex4_wimge, width: 5
  output :derat_dcc_ex4_u, width: 4
  output :derat_dcc_ex4_wlc, width: 2
  output :derat_dcc_ex4_attr, width: 6
  output :derat_dcc_ex4_vf
  output :derat_dcc_ex4_miss
  output :derat_dcc_ex4_tlb_err
  output :derat_dcc_ex4_dsi
  output :derat_dcc_ex4_par_err_flush
  output :derat_dcc_ex4_multihit_err_flush
  output :derat_dcc_ex4_par_err_det
  output :derat_dcc_ex4_multihit_err_det
  output :derat_dcc_ex4_noop_touch
  output :derat_dcc_ex4_tlb_inelig
  output :derat_dcc_ex4_pt_fault
  output :derat_dcc_ex4_lrat_miss
  output :derat_dcc_ex4_tlb_multihit
  output :derat_dcc_ex4_tlb_par_err
  output :derat_dcc_ex4_lru_par_err
  output :derat_fir_par_err
  output :derat_fir_multihit
  output :lq_mm_req
  output :lq_mm_req_nonspec
  output :lq_mm_req_itag, width: 7
  output :lq_mm_req_epn, width: 52
  output :lq_mm_thdid
  output :lq_mm_req_emq, width: 4
  output :lq_mm_ttype, width: 2
  output :lq_mm_state, width: 4
  output :lq_mm_lpid, width: 8
  output :lq_mm_tid, width: 14
  output :lq_mm_perf_dtlb
  output :lq_mm_mmucr0_we
  output :lq_mm_mmucr0, width: 18
  output :lq_mm_mmucr1_we
  output :lq_mm_mmucr1, width: 5
  input :spr_xucr0_clkg_ctl_b1
  input :xu_lq_spr_msr_hv
  input :xu_lq_spr_msr_pr
  input :xu_lq_spr_msr_ds
  input :xu_lq_spr_msr_cm
  input :xu_lq_spr_ccr2_notlb
  input :xu_lq_spr_ccr2_dfrat
  input :xu_lq_spr_ccr2_dfratsc, width: 9
  input :xu_lq_spr_xucr4_mmu_mchk
  input :spr_derat_eplc_wr
  input :spr_derat_eplc_epr
  input :spr_derat_eplc_eas
  input :spr_derat_eplc_egs
  input :spr_derat_eplc_elpid, width: 8
  input :spr_derat_eplc_epid, width: 14
  input :spr_derat_epsc_wr
  input :spr_derat_epsc_epr
  input :spr_derat_epsc_eas
  input :spr_derat_epsc_egs
  input :spr_derat_epsc_elpid, width: 8
  input :spr_derat_epsc_epid, width: 14
  input :mm_lq_pid, width: 14
  input :mm_lq_mmucr0, width: 20
  input :mm_lq_mmucr1, width: 10
  output :derat_xu_debug_group0, width: 88
  output :derat_xu_debug_group1, width: 88
  output :derat_xu_debug_group2, width: 88
  output :derat_xu_debug_group3, width: 88

  wire :CAM_MASK_BITS_PT, width: 19
  wire :EX3_FIRST_HIT_ENTRY_PT, width: 31
  wire :EX3_MULTIHIT_B_PT, width: 32
  wire :LRU_RMT_VEC_D_PT, width: 32
  wire :LRU_SET_RESET_VEC_PT, width: 161
  wire :LRU_WAY_ENCODE_PT, width: 31
  wire :ex1_valid_d
  wire :ex1_valid_q
  wire :ex1_ttype_d, width: 2
  wire :ex1_ttype_q, width: 2
  wire :ex2_valid_d
  wire :ex2_valid_q
  wire :ex2_pfetch_val_d
  wire :ex2_pfetch_val_q
  wire :ex2_itag_d, width: 7
  wire :ex2_itag_q, width: 7
  wire :ex2_ttype_d, width: 12
  wire :ex2_ttype_q, width: 12
  wire :ex2_ws_d, width: 2
  wire :ex2_ws_q, width: 2
  wire :ex2_rs_is_d, width: 9
  wire :ex2_rs_is_q, width: 9
  wire :ex2_ra_entry_d, width: 5
  wire :ex2_ra_entry_q, width: 5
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
  wire :ex3_itag_d, width: 7
  wire :ex3_itag_q, width: 7
  wire :ex3_pfetch_val_d
  wire :ex3_pfetch_val_q
  wire :ex3_ttype_d, width: 12
  wire :ex3_ttype_q, width: 12
  wire :ex3_ws_d, width: 2
  wire :ex3_ws_q, width: 2
  wire :ex3_rs_is_d, width: 9
  wire :ex3_rs_is_q, width: 9
  wire :ex3_ra_entry_d, width: 5
  wire :ex3_ra_entry_q, width: 5
  wire :ex3_state_d, width: 4
  wire :ex3_state_q, width: 4
  wire :ex3_pid_d, width: 14
  wire :ex3_pid_q, width: 14
  wire :ex3_extclass_d, width: 2
  wire :ex3_extclass_q, width: 2
  wire :ex3_tlbsel_d, width: 2
  wire :ex3_tlbsel_q, width: 2
  wire :ex4_valid_d
  wire :ex4_valid_q
  wire :ex4_pfetch_val_d
  wire :ex4_pfetch_val_q
  wire :ex4_itag_d, width: 7
  wire :ex4_itag_q, width: 7
  wire :ex4_ttype_d, width: 12
  wire :ex4_ttype_q, width: 12
  wire :ex4_ws_d, width: 2
  wire :ex4_ws_q, width: 2
  wire :ex4_rs_is_d, width: 9
  wire :ex4_rs_is_q, width: 9
  wire :ex4_ra_entry_d, width: 5
  wire :ex4_ra_entry_q, width: 5
  wire :ex4_state_d, width: 4
  wire :ex4_state_q, width: 4
  wire :ex4_pid_d, width: 14
  wire :ex4_pid_q, width: 14
  wire :ex4_lpid_d, width: 8
  wire :ex4_lpid_q, width: 8
  wire :ex4_extclass_d, width: 2
  wire :ex4_extclass_q, width: 2
  wire :ex4_tlbsel_d, width: 2
  wire :ex4_tlbsel_q, width: 2
  wire :ex5_valid_d
  wire :ex5_valid_q
  wire :ex5_pfetch_val_d
  wire :ex5_pfetch_val_q
  wire :ex5_itag_d, width: 7
  wire :ex5_itag_q, width: 7
  wire :ex5_ttype_d, width: 12
  wire :ex5_ttype_q, width: 12
  wire :ex5_ws_d, width: 2
  wire :ex5_ws_q, width: 2
  wire :ex5_rs_is_d, width: 9
  wire :ex5_rs_is_q, width: 9
  wire :ex5_ra_entry_d, width: 5
  wire :ex5_ra_entry_q, width: 5
  wire :ex5_state_d, width: 4
  wire :ex5_state_q, width: 4
  wire :ex5_pid_d, width: 14
  wire :ex5_pid_q, width: 14
  wire :ex5_lpid_d, width: 8
  wire :ex5_lpid_q, width: 8
  wire :ex5_extclass_d, width: 2
  wire :ex5_extclass_q, width: 2
  wire :ex5_tlbsel_d, width: 2
  wire :ex5_tlbsel_q, width: 2
  wire :ex6_valid_d
  wire :ex6_valid_q
  wire :ex6_pfetch_val_d
  wire :ex6_pfetch_val_q
  wire :ex6_itag_d, width: 7
  wire :ex6_itag_q, width: 7
  wire :ex6_ttype_d, width: 12
  wire :ex6_ttype_q, width: 12
  wire :ex6_ws_d, width: 2
  wire :ex6_ws_q, width: 2
  wire :ex6_rs_is_d, width: 9
  wire :ex6_rs_is_q, width: 9
  wire :ex6_ra_entry_d, width: 5
  wire :ex6_ra_entry_q, width: 5
  wire :ex6_state_d, width: 4
  wire :ex6_state_q, width: 4
  wire :ex6_pid_d, width: 14
  wire :ex6_pid_q, width: 14
  wire :ex6_extclass_d, width: 2
  wire :ex6_extclass_q, width: 2
  wire :ex6_tlbsel_d, width: 2
  wire :ex6_tlbsel_q, width: 2
  wire :ex7_valid_d
  wire :ex7_valid_q
  wire :ex7_pfetch_val_d
  wire :ex7_pfetch_val_q
  wire :ex7_ttype_d, width: 12
  wire :ex7_ttype_q, width: 12
  wire :ex7_ws_d, width: 2
  wire :ex7_ws_q, width: 2
  wire :ex7_rs_is_d, width: 9
  wire :ex7_rs_is_q, width: 9
  wire :ex7_ra_entry_d, width: 5
  wire :ex7_ra_entry_q, width: 5
  wire :ex7_state_d, width: 4
  wire :ex7_state_q, width: 4
  wire :ex7_pid_d, width: 14
  wire :ex7_pid_q, width: 14
  wire :ex7_extclass_d, width: 2
  wire :ex7_extclass_q, width: 2
  wire :ex7_tlbsel_d, width: 2
  wire :ex7_tlbsel_q, width: 2
  wire :ex8_valid_d
  wire :ex8_valid_q
  wire :ex8_pfetch_val_d
  wire :ex8_pfetch_val_q
  wire :ex8_ttype_d, width: 12
  wire :ex8_ttype_q, width: 12
  wire :ex8_tlbsel_d, width: 2
  wire :ex8_tlbsel_q, width: 2
  wire :ex2_data_in_d, width: 64
  wire :ex2_data_in_q, width: 64
  wire :ex5_data_out_d, width: 64
  wire :ex5_data_out_q, width: 64
  wire :tlb_req_inprogress_d
  wire :tlb_req_inprogress_q
  wire :ex2_deratre
  wire :ex2_deratwe
  wire :ex2_deratsx
  wire :ex2_deratwe_ws3
  wire :ex3_dsi_d, width: 10
  wire :ex3_dsi_q, width: 10
  wire :ex3_noop_touch_d, width: 10
  wire :ex3_noop_touch_q, width: 10
  wire :ex4_miss_d
  wire :ex4_miss_q
  wire :ex4_dsi_d, width: 10
  wire :ex4_dsi_q, width: 10
  wire :ex4_noop_touch_d, width: 10
  wire :ex4_noop_touch_q, width: 10
  wire :ex4_multihit_d
  wire :ex4_multihit_q
  wire :ex4_multihit_b_pt_d, width: 32
  wire :ex4_multihit_b_pt_q, width: 32
  wire :ex4_first_hit_entry_pt_d, width: 31
  wire :ex4_first_hit_entry_pt_q, width: 31
  wire :ex4_parerr_d, width: 3
  wire :ex4_parerr_q, width: 3
  wire :ex4_attr_d, width: 6
  wire :ex4_attr_q, width: 6
  wire :ex4_hit_d
  wire :ex4_hit_q
  wire :ex4_cam_hit_q
  wire :ex3_debug_d, width: 11
  wire :ex3_debug_q, width: 11
  wire :ex4_debug_d, width: 17
  wire :ex4_debug_q, width: 17
  wire :ex4_cam_cmp_data_d, width: 84
  wire :ex4_cam_cmp_data_q, width: 84
  wire :ex4_array_cmp_data_d, width: 68
  wire :ex4_array_cmp_data_q, width: 68
  wire :ex4_rd_array_data_d, width: 68
  wire :ex4_rd_array_data_q, width: 68
  wire :ex4_rd_cam_data_d, width: 84
  wire :ex4_rd_cam_data_q, width: 84
  wire :ex5_parerr_d, width: 6
  wire :ex5_parerr_q, width: 6
  wire :ex5_fir_parerr_d, width: 4
  wire :ex5_fir_parerr_q, width: 4
  wire :ex5_fir_multihit_d
  wire :ex5_fir_multihit_q
  wire :ex5_deen_d, width: 6
  wire :ex5_deen_q, width: 6
  wire :ex5_hit_d
  wire :ex5_hit_q
  wire :ex6_deen_d, width: 6
  wire :ex6_deen_q, width: 6
  wire :ex6_hit_d
  wire :ex6_hit_q
  wire :ex7_deen_d, width: 6
  wire :ex7_deen_q, width: 6
  wire :ex7_hit_d
  wire :ex7_hit_q
  wire :ex4_deratwe
  wire :ex5_deratwe
  wire :ex6_deratwe
  wire :ex7_deratwe
  wire :ex8_deratwe
  wire :barrier_done_d
  wire :barrier_done_q
  wire :mmucr1_d, width: 10
  wire :mmucr1_q, width: 10
  wire :ex3_comp_addr_d, width: 30
  wire :ex3_comp_addr_q, width: 30
  wire :ex4_rpn_d, width: 30
  wire :ex4_rpn_q, width: 30
  wire :ex4_wimge_d, width: 5
  wire :ex4_wimge_q, width: 5
  wire :mmucr1_b0_cpy_d
  wire :mmucr1_b0_cpy_q
  wire :lru_rmt_vec_d, width: 32
  wire :lru_rmt_vec_q, width: 32
  wire :ex4_dsi, width: 8
  wire :ex4_noop_touch, width: 5
  wire :por_seq_d, width: 3
  wire :por_seq_q, width: 3
  wire :rpn_holdreg_d, width: 64
  wire :rpn_holdreg_q, width: 64
  wire :ex2_rpn_holdreg, width: 64
  wire :watermark_d, width: 5
  wire :watermark_q, width: 5
  wire :eptr_d, width: 5
  wire :eptr_q, width: 5
  wire :lru_d, width: 31
  wire :lru_q, width: 31
  wire :lru_update_event_d, width: 10
  wire :lru_update_event_q, width: 10
  wire :lru_debug_d, width: 41
  wire :lru_debug_q, width: 41
  wire :snoop_val_d, width: 3
  wire :snoop_val_q, width: 3
  wire :snoop_attr_d, width: 26
  wire :snoop_attr_q, width: 26
  wire :snoop_addr_d, width: 52
  wire :snoop_addr_q, width: 52
  wire :ex3_epn_d, width: 52
  wire :ex3_epn_q, width: 52
  wire :ex4_epn_q, width: 52
  wire :ex5_epn_q, width: 52
  wire :pc_xu_init_reset_q
  wire :tlb_rel_val_d, width: 5
  wire :tlb_rel_val_q, width: 5
  wire :tlb_rel_data_d, width: 132
  wire :tlb_rel_data_q, width: 132
  wire :tlb_rel_emq_d, width: 4
  wire :tlb_rel_emq_q, width: 4
  wire :eplc_wr_d, width: 3
  wire :eplc_wr_q, width: 3
  wire :epsc_wr_d, width: 3
  wire :epsc_wr_q, width: 3
  wire :ccr2_frat_paranoia_d, width: 12
  wire :ccr2_frat_paranoia_q, width: 12
  wire :ex2_byte_rev_d
  wire :ex2_byte_rev_q
  wire :ex3_byte_rev_d
  wire :ex3_byte_rev_q
  wire :bcfg_q, width: 123
  wire :bcfg_q_b, width: 123
  wire :por_wr_cam_val, width: 2
  wire :por_wr_array_val, width: 2
  wire :por_wr_cam_data, width: 84
  wire :por_wr_array_data, width: 68
  wire :por_wr_entry, width: 5
  wire :por_hold_req
  wire :ex3_multihit
  wire :ex3_multihit_b
  wire :ex3_first_hit_entry, width: 5
  wire :ex4_first_hit_entry, width: 5
  wire :ex4_dsi_enab
  wire :ex4_noop_touch_enab
  wire :ex4_multihit_enab
  wire :ex4_parerr_enab, width: 2
  wire :ex4_eratsx_data, width: 7
  wire :lru_way_encode, width: 5
  wire :lru_rmt_vec, width: 32
  wire :lru_reset_vec, width: 31
  wire :lru_set_vec, width: 31
  wire :lru_op_vec, width: 31
  wire :lru_vp_vec, width: 31
  wire :lru_eff, width: 31
  wire :lru_watermark_mask, width: 32
  wire :entry_valid_watermarked, width: 32
  wire :eptr_p1, width: 5
  wire :ex1_is_icbtlslc
  wire :ex4_cmp_data_calc_par, width: 18
  wire :ex4_cmp_data_parerr_epn_mac
  wire :ex4_cmp_data_parerr_rpn_mac
  wire :ex4_cmp_data_parerr_epn
  wire :ex4_cmp_data_parerr_rpn
  wire :ex4_rd_data_calc_par, width: 18
  wire :ex4_rd_data_parerr_epn
  wire :ex4_rd_data_parerr_rpn
  wire :ex5_parerr_enab
  wire :ex5_fir_parerr_enab
  wire :ex1_mmucr0_gs
  wire :ex1_mmucr0_ts
  wire :ex1_eplc_epr
  wire :ex1_epsc_epr
  wire :ex1_eplc_egs
  wire :ex1_epsc_egs
  wire :ex1_eplc_eas
  wire :ex1_epsc_eas
  wire :ex1_pid, width: 14
  wire :ex1_mmucr0_pid, width: 14
  wire :ex1_eplc_epid, width: 14
  wire :ex1_epsc_epid, width: 14
  wire :tlb_rel_cmpmask, width: 4
  wire :tlb_rel_xbitmask, width: 4
  wire :tlb_rel_maskpar
  wire :ex2_data_cmpmask, width: 4
  wire :ex2_data_xbitmask, width: 4
  wire :ex2_data_maskpar
  wire :cp_flush_d
  wire :cp_flush_q
  wire :rd_val
  wire :rw_entry, width: 5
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
  wire :cam_hit_entry, width: 5
  wire :entry_match, width: 32
  wire :entry_match_q, width: 32
  wire :entry_valid, width: 32
  wire :entry_valid_q, width: 32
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
  wire :clkg_ctl_override_d
  wire :clkg_ctl_override_q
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
  wire :an_ac_grffence_en_dc_q
  wire :ex3_cmp_data_act
  wire :ex3_rd_data_act
  wire :entry_valid_act
  wire :entry_match_act
  wire :snoopp_act_q
  wire :snoopp_act
  wire :snoop_act
  wire :tlb_rel_act_d
  wire :tlb_rel_act_q
  wire :tlb_rel_act
  wire :mchk_flash_inv_act
  wire :spare_a_q, width: 16
  wire :spare_b_q, width: 16
  wire :unused_dc, width: 40
  wire :csync_val_d, width: 2
  wire :csync_val_q, width: 2
  wire :isync_val_d, width: 2
  wire :isync_val_q, width: 2
  wire :rel_val_d, width: 4
  wire :rel_val_q, width: 4
  wire :rel_hit_d
  wire :rel_hit_q
  wire :rel_data_d, width: 132
  wire :rel_data_q, width: 132
  wire :rel_emq_d, width: 4
  wire :rel_emq_q, width: 4
  wire :rel_int_upd_val_d, width: 4
  wire :rel_int_upd_val_q, width: 4
  wire :epsc_wr_val_d
  wire :epsc_wr_val_q
  wire :eplc_wr_val_d
  wire :eplc_wr_val_q
  wire :snoopp_val_d
  wire :snoopp_val_q
  wire :snoopp_attr_d, width: 26
  wire :snoopp_attr_q, width: 26
  wire :snoopp_vpn_d, width: 52
  wire :snoopp_vpn_q, width: 52
  wire :ttype_val_d
  wire :ttype_val_q
  wire :ttype_d, width: 4
  wire :ttype_q, width: 4
  wire :ws_d, width: 2
  wire :ws_q, width: 2
  wire :ra_entry_d, width: 5
  wire :ra_entry_q, width: 5
  wire :rs_data_d, width: 64
  wire :rs_data_q, width: 64
  wire :eratre_hole_d, width: 4
  wire :eratre_hole_q, width: 4
  wire :eratwe_hole_d, width: 4
  wire :eratwe_hole_q, width: 4
  wire :rv1_csync_val_d
  wire :rv1_csync_val_q
  wire :ex0_csync_val_d
  wire :ex0_csync_val_q
  wire :rv1_isync_val_d
  wire :rv1_isync_val_q
  wire :ex0_isync_val_d
  wire :ex0_isync_val_q
  wire :rv1_rel_val_d, width: 4
  wire :rv1_rel_val_q, width: 4
  wire :ex0_rel_val_d, width: 4
  wire :ex0_rel_val_q, width: 4
  wire :ex1_rel_val_d, width: 4
  wire :ex1_rel_val_q, width: 4
  wire :rv1_epsc_wr_val_d
  wire :rv1_epsc_wr_val_q
  wire :ex0_epsc_wr_val_d
  wire :ex0_epsc_wr_val_q
  wire :rv1_eplc_wr_val_d
  wire :rv1_eplc_wr_val_q
  wire :ex0_eplc_wr_val_d
  wire :ex0_eplc_wr_val_q
  wire :rv1_binv_val_d
  wire :rv1_binv_val_q
  wire :ex0_binv_val_d
  wire :ex0_binv_val_q
  wire :ex1_binv_val_d
  wire :ex1_binv_val_q
  wire :rv1_snoop_val_d
  wire :rv1_snoop_val_q
  wire :ex0_snoop_val_d
  wire :ex0_snoop_val_q
  wire :ex1_snoop_val_d
  wire :ex1_snoop_val_q
  wire :rv1_ttype_val_d
  wire :rv1_ttype_val_q
  wire :ex0_ttype_val_d
  wire :ex0_ttype_val_q
  wire :rv1_ttype_d, width: 4
  wire :rv1_ttype_q, width: 4
  wire :ex0_ttype_d, width: 4
  wire :ex0_ttype_q, width: 4
  wire :ex1_ttype03_d, width: 4
  wire :ex1_ttype03_q, width: 4
  wire :ex1_ttype67_d, width: 2
  wire :ex1_ttype67_q, width: 2
  wire :ex1_valid_op_d
  wire :ex1_valid_op_q
  wire :ex2_valid_op_d
  wire :ex2_valid_op_q
  wire :ex3_valid_op_d
  wire :ex3_valid_op_q
  wire :ex4_valid_op_d
  wire :ex4_valid_op_q
  wire :ex5_valid_op_d
  wire :ex5_valid_op_q
  wire :ex6_valid_op_d
  wire :ex6_valid_op_q
  wire :ex7_valid_op_d
  wire :ex7_valid_op_q
  wire :ex8_valid_op_d
  wire :ex8_valid_op_q
  wire :ex1_valid
  wire :ex2_valid
  wire :ex3_valid
  wire :ex3_valid_req
  wire :ex4_valid
  wire :ex5_valid
  wire :ex6_valid
  wire :ex7_valid
  wire :ex8_valid
  wire :arb_pri, width: 5
  wire :eratrw_hole
  wire :rel_hole
  wire :csync_next
  wire :rel_next
  wire :epsc_next
  wire :eplc_next
  wire :snoop_next
  wire :eratre_next
  wire :eratwe_next
  wire :eratsx_next
  wire :derat_mmucr0, width: 20
  wire :derat_mmucr0_gs
  wire :derat_mmucr0_ts
  wire :derat_eplc_elpid, width: 8
  wire :derat_eplc_epid, width: 14
  wire :derat_epsc_elpid, width: 8
  wire :derat_epsc_epid, width: 14
  wire :derat_pid, width: 14
  wire :ex3_eplc_elpid, width: 8
  wire :ex3_epsc_elpid, width: 8
  wire :spr_msr_hv_d
  wire :spr_msr_hv_q
  wire :spr_msr_pr_d
  wire :spr_msr_pr_q
  wire :spr_msr_ds_d
  wire :spr_msr_ds_q
  wire :spr_msr_cm_d
  wire :spr_msr_cm_q
  wire :spr_ccr2_notlb_d
  wire :spr_ccr2_notlb_q
  wire :xucr4_mmu_mchk_q
  wire :mchk_flash_inv_d, width: 4
  wire :mchk_flash_inv_q, width: 4
  wire :mchk_flash_inv_enab
  wire :cp_next_val_d
  wire :cp_next_val_q
  wire :cp_next_itag_q, width: 7
  wire :ex4_eratm_val
  wire :ex4_entry_wrt_val, width: 4
  wire :eratm_por_reset
  wire :ex3_oldest_itag
  wire :ex4_oldest_itag_d
  wire :ex4_oldest_itag_q
  wire :ex3_eratm_chk_val
  wire :ex3_eratm_epn_m
  wire :ex3_eratm_epn_hit, width: 4
  wire :ex3_eratm_epn_hit_restart, width: 4
  wire :ex2_eratm_itag_hit, width: 4
  wire :ex3_eratm_itag_hit, width: 4
  wire :ex3_eratm_itag_hit_d, width: 4
  wire :ex3_eratm_itag_hit_q, width: 4
  wire :ex3_eratm_itag_hit_restart, width: 4
  wire :ex3_eratm_itag_hit_setHold, width: 4
  wire :ex3_eratm_hit_restart, width: 4
  wire :ex3_eratm_hit_setHold, width: 4
  wire :ex3_eratm_hit_report, width: 4
  wire :ex3_eratm_full
  wire :ex3_emq_tlbmiss, width: 4
  wire :ex3_emq_tlbinelig, width: 4
  wire :ex3_emq_ptfault, width: 4
  wire :ex3_emq_lratmiss, width: 4
  wire :ex3_emq_multihit, width: 4
  wire :ex3_emq_tlb_par, width: 4
  wire :ex3_emq_lru_par, width: 4
  wire :ex4_emq_excp_rpt_d, width: 4
  wire :ex4_emq_excp_rpt_q, width: 4
  wire :ex5_emq_excp_rpt_d, width: 4
  wire :ex5_emq_excp_rpt_q, width: 4
  wire :ex6_emq_excp_rpt_d, width: 4
  wire :ex6_emq_excp_rpt_q, width: 4
  wire :ex5_tlb_excp_val_d
  wire :ex5_tlb_excp_val_q
  wire :ex6_tlb_excp_val_d
  wire :ex6_tlb_excp_val_q
  wire :ex6_tlb_cplt_val
  wire :ex6_emq_excp_rpt, width: 4
  wire :ex3_tlbmiss
  wire :ex4_tlbmiss_d
  wire :ex4_tlbmiss_q
  wire :ex3_tlbinelig
  wire :ex4_tlbinelig_d
  wire :ex4_tlbinelig_q
  wire :ex3_ptfault
  wire :ex4_ptfault_d
  wire :ex4_ptfault_q
  wire :ex3_lratmiss
  wire :ex4_lratmiss_d
  wire :ex4_lratmiss_q
  wire :ex3_tlb_multihit
  wire :ex4_tlb_multihit_d
  wire :ex4_tlb_multihit_q
  wire :ex3_tlb_par_err
  wire :ex4_tlb_par_err_d
  wire :ex4_tlb_par_err_q
  wire :ex3_lru_par_err
  wire :ex4_lru_par_err_d
  wire :ex4_lru_par_err_q
  wire :ex4_tlb_excp_det_d
  wire :ex4_tlb_excp_det_q
  wire :ex3_cp_next_tid
  wire :emq_tid_idle
  wire :ex3_nonspec_val
  wire :ex4_nonspec_val_d
  wire :ex4_nonspec_val_q
  wire :ex4_gate_miss_d
  wire :ex4_gate_miss_q
  wire :ex4_full_restart
  wire :ex4_full_restart_d
  wire :ex4_full_restart_q
  wire :ex4_hit_restart
  wire :ex4_itag_hit_restart_d
  wire :ex4_itag_hit_restart_q
  wire :ex4_epn_hit_restart_d
  wire :ex4_epn_hit_restart_q
  wire :ex4_setHold
  wire :ex4_setHold_tid
  wire :ex4_setHold_d
  wire :ex4_setHold_q
  wire :derat_dcc_clr_hold_d
  wire :derat_dcc_clr_hold_q
  wire :ex4_derat_restart
  wire :ex4_tlbreq_val
  wire :ex5_tlbreq_val_d
  wire :ex5_tlbreq_val_q
  wire :ex5_tlbreq_val
  wire :ex5_tlbreq_nonspec_d
  wire :ex5_tlbreq_nonspec_q
  wire :ex5_thdid_d
  wire :ex5_thdid_q
  wire :ex5_emq_d, width: 4
  wire :ex5_emq_q, width: 4
  wire :ex5_tlbreq_ttype_d, width: 2
  wire :ex5_tlbreq_ttype_q, width: 2
  wire :ex5_tlbreq_blk
  wire :ex5_emq_tlbreq_blk, width: 4
  wire :ex5_perf_dtlb_d
  wire :ex5_perf_dtlb_q
  wire :ex4_miss_w_tlb
  wire :ex4_miss_wo_tlb
  wire :eratm_tlb_rel_val, width: 4
  wire :eratm_wrt_ptr, width: 4
  wire :eratm_entry_available, width: 4
  wire :eratm_entry_cpl, width: 4
  wire :eratm_entry_nxt_state, width: 12
  wire :eratm_entry_state_d, width: 12
  wire :eratm_entry_state_q, width: 12
  wire :eratm_entry_itag_d, width: 28
  wire :eratm_entry_itag_q, width: 28
  wire :eratm_entry_tid_d, width: 4
  wire :eratm_entry_tid_q, width: 4
  wire :eratm_entry_tid_inuse, width: 4
  wire :eratm_entry_epn_d, width: 208
  wire :eratm_entry_epn_q, width: 208
  wire :eratm_entry_nonspec_val_d, width: 4
  wire :eratm_entry_nonspec_val_q, width: 4
  wire :eratm_entry_mkill, width: 4
  wire :eratm_entry_mkill_d, width: 4
  wire :eratm_entry_mkill_q, width: 4
  wire :eratm_entry_kill, width: 4
  wire :eratm_entry_inuse, width: 4
  wire :eratm_entry_relPend, width: 4
  wire :eratm_entry_clr_hold, width: 4
  wire :eratm_clrHold
  wire :eratm_clrHold_tid
  wire :eratm_setHold_tid_ctrl, width: 2
  wire :eratm_hold_tid_d
  wire :eratm_hold_tid_q
  wire :mm_int_rpt_itag_d, width: 7
  wire :mm_int_rpt_itag_q, width: 7
  wire :mm_int_rpt_tlbmiss_d
  wire :mm_int_rpt_tlbmiss_q
  wire :mm_int_rpt_tlbinelig_d
  wire :mm_int_rpt_tlbinelig_q
  wire :mm_int_rpt_ptfault_d
  wire :mm_int_rpt_ptfault_q
  wire :mm_int_rpt_lratmiss_d
  wire :mm_int_rpt_lratmiss_q
  wire :mm_int_rpt_tlb_multihit_d
  wire :mm_int_rpt_tlb_multihit_q
  wire :mm_int_rpt_tlb_par_err_d
  wire :mm_int_rpt_tlb_par_err_q
  wire :mm_int_rpt_lru_par_err_d
  wire :mm_int_rpt_lru_par_err_q
  wire :mm_int_rpt_tlbmiss_val, width: 4
  wire :mm_int_rpt_tlbinelig_val, width: 4
  wire :mm_int_rpt_ptfault_val, width: 4
  wire :mm_int_rpt_lratmiss_val, width: 4
  wire :mm_int_rpt_tlb_multihit_val, width: 4
  wire :mm_int_rpt_tlb_par_err_val, width: 4
  wire :mm_int_rpt_lru_par_err_val, width: 4
  wire :eratm_entry_tlbmiss_d, width: 4
  wire :eratm_entry_tlbmiss_q, width: 4
  wire :eratm_entry_tlbinelig_d, width: 4
  wire :eratm_entry_tlbinelig_q, width: 4
  wire :eratm_entry_ptfault_d, width: 4
  wire :eratm_entry_ptfault_q, width: 4
  wire :eratm_entry_lratmiss_d, width: 4
  wire :eratm_entry_lratmiss_q, width: 4
  wire :eratm_entry_tlb_multihit_d, width: 4
  wire :eratm_entry_tlb_multihit_q, width: 4
  wire :eratm_entry_tlb_par_err_d, width: 4
  wire :eratm_entry_tlb_par_err_q, width: 4
  wire :eratm_entry_lru_par_err_d, width: 4
  wire :eratm_entry_lru_par_err_q, width: 4
  wire :eratm_entry_int_det, width: 4
  wire :rw_entry_d, width: 5
  wire :rw_entry_q, width: 5
  wire :rw_entry_val_d
  wire :rw_entry_val_q
  wire :rw_entry_le_d
  wire :rw_entry_le_q
  wire :cam_entry_le_wr, width: 32
  wire :cam_entry_le, width: 32
  wire :cam_entry_le_d, width: 32
  wire :cam_entry_le_q, width: 32
  wire :ex3_cam_byte_rev, width: 32
  wire :ex3_cam_entry_le, width: 32
  wire :ex3_cam_hit_le
  wire :ex3_strg_noop
  wire :lq_xu_ord_write_done_d
  wire :lq_xu_ord_write_done_q
  wire :lq_xu_ord_read_done_d
  wire :lq_xu_ord_read_done_q
  wire :xu_lq_act_d
  wire :xu_lq_act_q
  wire :xu_lq_val_d
  wire :xu_lq_val_q
  wire :xu_lq_is_eratre_d
  wire :xu_lq_is_eratre_q
  wire :xu_lq_is_eratwe_d
  wire :xu_lq_is_eratwe_q
  wire :xu_lq_is_eratsx_d
  wire :xu_lq_is_eratsx_q
  wire :xu_lq_is_eratilx_d
  wire :xu_lq_is_eratilx_q
  wire :xu_lq_ws_d, width: 2
  wire :xu_lq_ws_q, width: 2
  wire :xu_lq_ra_entry_d, width: 5
  wire :xu_lq_ra_entry_q, width: 5
  wire :xu_lq_rs_data_d, width: 64
  wire :xu_lq_rs_data_q, width: 64
  wire :csinv_complete
  wire :siv_0, width: 730
  wire :sov_0, width: 730
  wire :siv_1, width: 1882
  wire :sov_1, width: 1882
  wire :bsiv, width: 123
  wire :bsov, width: 123
  wire :func_si_cam_int
  wire :func_so_cam_int
  wire :tiup
  wire :derat_cam_lcb_mpw1_dc_b, width: 4
  wire :derat_cam_lcb_delay_lclkr_dc, width: 4
  wire :spr_msr_hv_latch_delay_lclkr
  wire :spr_msr_hv_latch_mpw1_b
  wire :spr_msr_hv_latch_scin
  wire :spr_msr_hv_latch_scout
  wire :spr_msr_pr_latch_delay_lclkr
  wire :spr_msr_pr_latch_mpw1_b
  wire :spr_msr_pr_latch_scin
  wire :spr_msr_pr_latch_scout
  wire :spr_msr_ds_latch_delay_lclkr
  wire :spr_msr_ds_latch_mpw1_b
  wire :spr_msr_ds_latch_scin
  wire :spr_msr_ds_latch_scout
  wire :spr_msr_cm_latch_delay_lclkr
  wire :spr_msr_cm_latch_mpw1_b
  wire :spr_msr_cm_latch_scin
  wire :spr_msr_cm_latch_scout
  wire :spr_ccr2_notlb_latch_delay_lclkr
  wire :spr_ccr2_notlb_latch_mpw1_b
  wire :spr_ccr2_notlb_latch_scin
  wire :spr_ccr2_notlb_latch_scout
  wire :mchk_flash_inv_latch_delay_lclkr
  wire :mchk_flash_inv_latch_mpw1_b
  wire :mchk_flash_inv_latch_scin, width: 4
  wire :mchk_flash_inv_latch_scout, width: 4
  wire :xucr4_mmu_mchk_latch_delay_lclkr
  wire :xucr4_mmu_mchk_latch_mpw1_b
  wire :xucr4_mmu_mchk_latch_scin
  wire :xucr4_mmu_mchk_latch_scout
  wire :cp_next_val_latch_delay_lclkr
  wire :cp_next_val_latch_mpw1_b
  wire :cp_next_val_latch_scin
  wire :cp_next_val_latch_scout
  wire :cp_next_itag_0_cp_next_itag_latch_delay_lclkr
  wire :cp_next_itag_0_cp_next_itag_latch_mpw1_b
  wire :cp_next_itag_0_cp_next_itag_latch_scin, width: 7
  wire :cp_next_itag_0_cp_next_itag_latch_scout, width: 7
  wire :cp_next_itag_0_cp_next_itag_latch_dout, width: 7
  wire :rpn_holdreg_0_rpn_holdreg_latch_delay_lclkr
  wire :rpn_holdreg_0_rpn_holdreg_latch_mpw1_b
  wire :rpn_holdreg_0_rpn_holdreg_latch_scin, width: 64
  wire :rpn_holdreg_0_rpn_holdreg_latch_scout, width: 64
  wire :rpn_holdreg_0_rpn_holdreg_latch_dout, width: 64
  wire :ex2_byte_rev_latch_delay_lclkr
  wire :ex2_byte_rev_latch_mpw1_b
  wire :ex2_byte_rev_latch_scin
  wire :ex2_byte_rev_latch_scout
  wire :ex3_byte_rev_latch_delay_lclkr
  wire :ex3_byte_rev_latch_mpw1_b
  wire :ex3_byte_rev_latch_scin
  wire :ex3_byte_rev_latch_scout
  wire :ex1_valid_latch_delay_lclkr
  wire :ex1_valid_latch_mpw1_b
  wire :ex1_valid_latch_scin
  wire :ex1_valid_latch_scout
  wire :ex1_valid_latch_dout
  wire :ex1_ttype_latch_delay_lclkr
  wire :ex1_ttype_latch_mpw1_b
  wire :ex1_ttype_latch_scin, width: 2
  wire :ex1_ttype_latch_scout, width: 2
  wire :ex2_valid_latch_delay_lclkr
  wire :ex2_valid_latch_mpw1_b
  wire :ex2_valid_latch_scin
  wire :ex2_valid_latch_scout
  wire :ex2_valid_latch_dout
  wire :ex2_pfetch_val_latch_delay_lclkr
  wire :ex2_pfetch_val_latch_mpw1_b
  wire :ex2_pfetch_val_latch_scin
  wire :ex2_pfetch_val_latch_scout
  wire :ex2_pfetch_val_latch_dout
  wire :ex2_itag_latch_delay_lclkr
  wire :ex2_itag_latch_mpw1_b
  wire :ex2_itag_latch_scin, width: 7
  wire :ex2_itag_latch_scout, width: 7
  wire :ex2_itag_latch_dout, width: 7
  wire :ex2_ttype_latch_delay_lclkr
  wire :ex2_ttype_latch_mpw1_b
  wire :ex2_ttype_latch_scin, width: 12
  wire :ex2_ttype_latch_scout, width: 12
  wire :ex2_ws_latch_delay_lclkr
  wire :ex2_ws_latch_mpw1_b
  wire :ex2_ws_latch_scin, width: 2
  wire :ex2_ws_latch_scout, width: 2
  wire :ex2_ws_latch_dout, width: 2
  wire :ex2_rs_is_latch_delay_lclkr
  wire :ex2_rs_is_latch_mpw1_b
  wire :ex2_rs_is_latch_scin, width: 9
  wire :ex2_rs_is_latch_scout, width: 9
  wire :ex2_rs_is_latch_dout, width: 9
  wire :ex2_ra_entry_latch_delay_lclkr
  wire :ex2_ra_entry_latch_mpw1_b
  wire :ex2_ra_entry_latch_scin, width: 5
  wire :ex2_ra_entry_latch_scout, width: 5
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
  wire :ex2_data_in_latch_delay_lclkr
  wire :ex2_data_in_latch_mpw1_b
  wire :ex2_data_in_latch_scin, width: 64
  wire :ex2_data_in_latch_scout, width: 64
  wire :ex2_data_in_latch_dout, width: 64
  wire :ex3_valid_latch_delay_lclkr
  wire :ex3_valid_latch_mpw1_b
  wire :ex3_valid_latch_scin
  wire :ex3_valid_latch_scout
  wire :ex3_valid_latch_dout
  wire :ex3_pfetch_val_latch_delay_lclkr
  wire :ex3_pfetch_val_latch_mpw1_b
  wire :ex3_pfetch_val_latch_scin
  wire :ex3_pfetch_val_latch_scout
  wire :ex3_pfetch_val_latch_dout
  wire :ex3_itag_latch_delay_lclkr
  wire :ex3_itag_latch_mpw1_b
  wire :ex3_itag_latch_scin, width: 7
  wire :ex3_itag_latch_scout, width: 7
  wire :ex3_itag_latch_dout, width: 7
  wire :ex3_ttype_latch_delay_lclkr
  wire :ex3_ttype_latch_mpw1_b
  wire :ex3_ttype_latch_scin, width: 12
  wire :ex3_ttype_latch_scout, width: 12
  wire :ex3_ttype_latch_dout, width: 12
  wire :ex3_ws_latch_delay_lclkr
  wire :ex3_ws_latch_mpw1_b
  wire :ex3_ws_latch_scin, width: 2
  wire :ex3_ws_latch_scout, width: 2
  wire :ex3_ws_latch_dout, width: 2
  wire :ex3_rs_is_latch_delay_lclkr
  wire :ex3_rs_is_latch_mpw1_b
  wire :ex3_rs_is_latch_scin, width: 9
  wire :ex3_rs_is_latch_scout, width: 9
  wire :ex3_rs_is_latch_dout, width: 9
  wire :ex3_ra_entry_latch_delay_lclkr
  wire :ex3_ra_entry_latch_mpw1_b
  wire :ex3_ra_entry_latch_scin, width: 5
  wire :ex3_ra_entry_latch_scout, width: 5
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
  wire :ex4_valid_latch_delay_lclkr
  wire :ex4_valid_latch_mpw1_b
  wire :ex4_valid_latch_scin
  wire :ex4_valid_latch_scout
  wire :ex4_valid_latch_dout
  wire :ex4_pfetch_val_latch_delay_lclkr
  wire :ex4_pfetch_val_latch_mpw1_b
  wire :ex4_pfetch_val_latch_scin
  wire :ex4_pfetch_val_latch_scout
  wire :ex4_pfetch_val_latch_dout
  wire :ex4_itag_latch_delay_lclkr
  wire :ex4_itag_latch_mpw1_b
  wire :ex4_itag_latch_scin, width: 7
  wire :ex4_itag_latch_scout, width: 7
  wire :ex4_itag_latch_dout, width: 7
  wire :ex4_ttype_latch_delay_lclkr
  wire :ex4_ttype_latch_mpw1_b
  wire :ex4_ttype_latch_scin, width: 12
  wire :ex4_ttype_latch_scout, width: 12
  wire :ex4_ttype_latch_dout, width: 12
  wire :ex4_ws_latch_delay_lclkr
  wire :ex4_ws_latch_mpw1_b
  wire :ex4_ws_latch_scin, width: 2
  wire :ex4_ws_latch_scout, width: 2
  wire :ex4_ws_latch_dout, width: 2
  wire :ex4_rs_is_latch_delay_lclkr
  wire :ex4_rs_is_latch_mpw1_b
  wire :ex4_rs_is_latch_scin, width: 9
  wire :ex4_rs_is_latch_scout, width: 9
  wire :ex4_rs_is_latch_dout, width: 9
  wire :ex4_ra_entry_latch_delay_lclkr
  wire :ex4_ra_entry_latch_mpw1_b
  wire :ex4_ra_entry_latch_scin, width: 5
  wire :ex4_ra_entry_latch_scout, width: 5
  wire :ex4_state_latch_delay_lclkr
  wire :ex4_state_latch_mpw1_b
  wire :ex4_state_latch_scin, width: 4
  wire :ex4_state_latch_scout, width: 4
  wire :ex4_state_latch_dout, width: 4
  wire :ex4_pid_latch_delay_lclkr
  wire :ex4_pid_latch_mpw1_b
  wire :ex4_pid_latch_scin, width: 14
  wire :ex4_pid_latch_scout, width: 14
  wire :ex4_lpid_latch_delay_lclkr
  wire :ex4_lpid_latch_mpw1_b
  wire :ex4_lpid_latch_scin, width: 8
  wire :ex4_lpid_latch_scout, width: 8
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
  wire :ex5_valid_latch_delay_lclkr
  wire :ex5_valid_latch_mpw1_b
  wire :ex5_valid_latch_scin
  wire :ex5_valid_latch_scout
  wire :ex5_valid_latch_dout
  wire :ex5_pfetch_val_latch_delay_lclkr
  wire :ex5_pfetch_val_latch_mpw1_b
  wire :ex5_pfetch_val_latch_scin
  wire :ex5_pfetch_val_latch_scout
  wire :ex5_pfetch_val_latch_dout
  wire :ex5_itag_latch_delay_lclkr
  wire :ex5_itag_latch_mpw1_b
  wire :ex5_itag_latch_scin, width: 7
  wire :ex5_itag_latch_scout, width: 7
  wire :ex5_itag_latch_dout, width: 7
  wire :ex5_ttype_latch_delay_lclkr
  wire :ex5_ttype_latch_mpw1_b
  wire :ex5_ttype_latch_scin, width: 12
  wire :ex5_ttype_latch_scout, width: 12
  wire :ex5_ttype_latch_dout, width: 12
  wire :ex5_ws_latch_delay_lclkr
  wire :ex5_ws_latch_mpw1_b
  wire :ex5_ws_latch_scin, width: 2
  wire :ex5_ws_latch_scout, width: 2
  wire :ex5_ws_latch_dout, width: 2
  wire :ex5_rs_is_latch_delay_lclkr
  wire :ex5_rs_is_latch_mpw1_b
  wire :ex5_rs_is_latch_scin, width: 9
  wire :ex5_rs_is_latch_scout, width: 9
  wire :ex5_rs_is_latch_dout, width: 9
  wire :ex5_ra_entry_latch_delay_lclkr
  wire :ex5_ra_entry_latch_mpw1_b
  wire :ex5_ra_entry_latch_scin, width: 5
  wire :ex5_ra_entry_latch_scout, width: 5
  wire :ex5_state_latch_delay_lclkr
  wire :ex5_state_latch_mpw1_b
  wire :ex5_state_latch_scin, width: 4
  wire :ex5_state_latch_scout, width: 4
  wire :ex5_state_latch_dout, width: 4
  wire :ex5_pid_latch_delay_lclkr
  wire :ex5_pid_latch_mpw1_b
  wire :ex5_pid_latch_scin, width: 14
  wire :ex5_pid_latch_scout, width: 14
  wire :ex5_lpid_latch_delay_lclkr
  wire :ex5_lpid_latch_mpw1_b
  wire :ex5_lpid_latch_scin, width: 8
  wire :ex5_lpid_latch_scout, width: 8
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
  wire :ex6_valid_latch_delay_lclkr
  wire :ex6_valid_latch_mpw1_b
  wire :ex6_valid_latch_scin
  wire :ex6_valid_latch_scout
  wire :ex6_valid_latch_dout
  wire :ex6_pfetch_val_latch_delay_lclkr
  wire :ex6_pfetch_val_latch_mpw1_b
  wire :ex6_pfetch_val_latch_scin
  wire :ex6_pfetch_val_latch_scout
  wire :ex6_pfetch_val_latch_dout
  wire :ex6_itag_latch_delay_lclkr
  wire :ex6_itag_latch_mpw1_b
  wire :ex6_itag_latch_scin, width: 7
  wire :ex6_itag_latch_scout, width: 7
  wire :ex6_itag_latch_dout, width: 7
  wire :ex6_ttype_latch_delay_lclkr
  wire :ex6_ttype_latch_mpw1_b
  wire :ex6_ttype_latch_scin, width: 12
  wire :ex6_ttype_latch_scout, width: 12
  wire :ex6_ttype_latch_dout, width: 12
  wire :ex6_ws_latch_delay_lclkr
  wire :ex6_ws_latch_mpw1_b
  wire :ex6_ws_latch_scin, width: 2
  wire :ex6_ws_latch_scout, width: 2
  wire :ex6_ws_latch_dout, width: 2
  wire :ex6_rs_is_latch_delay_lclkr
  wire :ex6_rs_is_latch_mpw1_b
  wire :ex6_rs_is_latch_scin, width: 9
  wire :ex6_rs_is_latch_scout, width: 9
  wire :ex6_rs_is_latch_dout, width: 9
  wire :ex6_ra_entry_latch_delay_lclkr
  wire :ex6_ra_entry_latch_mpw1_b
  wire :ex6_ra_entry_latch_scin, width: 5
  wire :ex6_ra_entry_latch_scout, width: 5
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
  wire :ex7_valid_latch_delay_lclkr
  wire :ex7_valid_latch_mpw1_b
  wire :ex7_valid_latch_scin
  wire :ex7_valid_latch_scout
  wire :ex7_valid_latch_dout
  wire :ex7_pfetch_val_latch_delay_lclkr
  wire :ex7_pfetch_val_latch_mpw1_b
  wire :ex7_pfetch_val_latch_scin
  wire :ex7_pfetch_val_latch_scout
  wire :ex7_pfetch_val_latch_dout
  wire :ex7_ttype_latch_delay_lclkr
  wire :ex7_ttype_latch_mpw1_b
  wire :ex7_ttype_latch_scin, width: 12
  wire :ex7_ttype_latch_scout, width: 12
  wire :ex7_ttype_latch_dout, width: 12
  wire :ex7_ws_latch_delay_lclkr
  wire :ex7_ws_latch_mpw1_b
  wire :ex7_ws_latch_scin, width: 2
  wire :ex7_ws_latch_scout, width: 2
  wire :ex7_ws_latch_dout, width: 2
  wire :ex7_rs_is_latch_delay_lclkr
  wire :ex7_rs_is_latch_mpw1_b
  wire :ex7_rs_is_latch_scin, width: 9
  wire :ex7_rs_is_latch_scout, width: 9
  wire :ex7_rs_is_latch_dout, width: 9
  wire :ex7_ra_entry_latch_delay_lclkr
  wire :ex7_ra_entry_latch_mpw1_b
  wire :ex7_ra_entry_latch_scin, width: 5
  wire :ex7_ra_entry_latch_scout, width: 5
  wire :ex7_state_latch_delay_lclkr
  wire :ex7_state_latch_mpw1_b
  wire :ex7_state_latch_scin, width: 4
  wire :ex7_state_latch_scout, width: 4
  wire :ex7_state_latch_dout, width: 4
  wire :ex7_pid_latch_delay_lclkr
  wire :ex7_pid_latch_mpw1_b
  wire :ex7_pid_latch_scin, width: 14
  wire :ex7_pid_latch_scout, width: 14
  wire :ex7_extclass_latch_delay_lclkr
  wire :ex7_extclass_latch_mpw1_b
  wire :ex7_extclass_latch_scin, width: 2
  wire :ex7_extclass_latch_scout, width: 2
  wire :ex7_extclass_latch_dout, width: 2
  wire :ex7_tlbsel_latch_delay_lclkr
  wire :ex7_tlbsel_latch_mpw1_b
  wire :ex7_tlbsel_latch_scin, width: 2
  wire :ex7_tlbsel_latch_scout, width: 2
  wire :ex7_tlbsel_latch_dout, width: 2
  wire :ex8_valid_latch_delay_lclkr
  wire :ex8_valid_latch_mpw1_b
  wire :ex8_valid_latch_scin
  wire :ex8_valid_latch_scout
  wire :ex8_valid_latch_dout
  wire :ex8_pfetch_val_latch_delay_lclkr
  wire :ex8_pfetch_val_latch_mpw1_b
  wire :ex8_pfetch_val_latch_scin
  wire :ex8_pfetch_val_latch_scout
  wire :ex8_pfetch_val_latch_dout
  wire :ex8_ttype_latch_delay_lclkr
  wire :ex8_ttype_latch_mpw1_b
  wire :ex8_ttype_latch_scin, width: 12
  wire :ex8_ttype_latch_scout, width: 12
  wire :ex8_ttype_latch_dout, width: 12
  wire :ex8_tlbsel_latch_delay_lclkr
  wire :ex8_tlbsel_latch_mpw1_b
  wire :ex8_tlbsel_latch_scin, width: 2
  wire :ex8_tlbsel_latch_scout, width: 2
  wire :ex8_tlbsel_latch_dout, width: 2
  wire :ex5_data_out_latch_delay_lclkr
  wire :ex5_data_out_latch_mpw1_b
  wire :ex5_data_out_latch_scin, width: 64
  wire :ex5_data_out_latch_scout, width: 64
  wire :ex5_data_out_latch_dout, width: 64
  wire :tlb_req_inprogress_latch_delay_lclkr
  wire :tlb_req_inprogress_latch_mpw1_b
  wire :tlb_req_inprogress_latch_scin
  wire :tlb_req_inprogress_latch_scout
  wire :ex3_dsi_latch_delay_lclkr
  wire :ex3_dsi_latch_mpw1_b
  wire :ex3_dsi_latch_scin, width: 10
  wire :ex3_dsi_latch_scout, width: 10
  wire :ex3_noop_touch_latch_delay_lclkr
  wire :ex3_noop_touch_latch_mpw1_b
  wire :ex3_noop_touch_latch_scin, width: 10
  wire :ex3_noop_touch_latch_scout, width: 10
  wire :ex4_miss_latch_delay_lclkr
  wire :ex4_miss_latch_mpw1_b
  wire :ex4_miss_latch_scin
  wire :ex4_miss_latch_scout
  wire :ex4_miss_latch_dout
  wire :ex4_dsi_latch_delay_lclkr
  wire :ex4_dsi_latch_mpw1_b
  wire :ex4_dsi_latch_scin, width: 10
  wire :ex4_dsi_latch_scout, width: 10
  wire :ex4_noop_touch_latch_delay_lclkr
  wire :ex4_noop_touch_latch_mpw1_b
  wire :ex4_noop_touch_latch_scin, width: 10
  wire :ex4_noop_touch_latch_scout, width: 10
  wire :ex4_multihit_latch_delay_lclkr
  wire :ex4_multihit_latch_mpw1_b
  wire :ex4_multihit_latch_scin
  wire :ex4_multihit_latch_scout
  wire :ex4_multihit_latch_dout
  wire :ex4_multihit_b_pt_latch_delay_lclkr
  wire :ex4_multihit_b_pt_latch_mpw1_b
  wire :ex4_multihit_b_pt_latch_scin, width: 32
  wire :ex4_multihit_b_pt_latch_scout, width: 32
  wire :ex4_first_hit_entry_pt_latch_delay_lclkr
  wire :ex4_first_hit_entry_pt_latch_mpw1_b
  wire :ex4_first_hit_entry_pt_latch_scin, width: 31
  wire :ex4_first_hit_entry_pt_latch_scout, width: 31
  wire :ex4_parerr_latch_delay_lclkr
  wire :ex4_parerr_latch_mpw1_b
  wire :ex4_parerr_latch_scin, width: 3
  wire :ex4_parerr_latch_scout, width: 3
  wire :ex4_attr_latch_delay_lclkr
  wire :ex4_attr_latch_mpw1_b
  wire :ex4_attr_latch_scin, width: 6
  wire :ex4_attr_latch_scout, width: 6
  wire :ex4_attr_latch_dout, width: 6
  wire :ex4_cam_hit_latch_delay_lclkr
  wire :ex4_cam_hit_latch_mpw1_b
  wire :ex4_cam_hit_latch_scin
  wire :ex4_cam_hit_latch_scout
  wire :ex4_hit_latch_delay_lclkr
  wire :ex4_hit_latch_mpw1_b
  wire :ex4_hit_latch_scin
  wire :ex4_hit_latch_scout
  wire :ex3_debug_latch_delay_lclkr
  wire :ex3_debug_latch_mpw1_b
  wire :ex3_debug_latch_scin, width: 11
  wire :ex3_debug_latch_scout, width: 11
  wire :ex4_debug_latch_delay_lclkr
  wire :ex4_debug_latch_mpw1_b
  wire :ex4_debug_latch_scin, width: 17
  wire :ex4_debug_latch_scout, width: 17
  wire :rw_entry_latch_delay_lclkr
  wire :rw_entry_latch_mpw1_b
  wire :rw_entry_latch_scin, width: 5
  wire :rw_entry_latch_scout, width: 5
  wire :rw_entry_val_latch_delay_lclkr
  wire :rw_entry_val_latch_mpw1_b
  wire :rw_entry_val_latch_scin
  wire :rw_entry_val_latch_scout
  wire :rw_entry_le_latch_delay_lclkr
  wire :rw_entry_le_latch_mpw1_b
  wire :rw_entry_le_latch_scin
  wire :rw_entry_le_latch_scout
  wire :cam_entry_le_latch_delay_lclkr
  wire :cam_entry_le_latch_mpw1_b
  wire :cam_entry_le_latch_scin, width: 32
  wire :cam_entry_le_latch_scout, width: 32
  wire :ex3_comp_addr_latch_delay_lclkr
  wire :ex3_comp_addr_latch_mpw1_b
  wire :ex3_comp_addr_latch_scin, width: 30
  wire :ex3_comp_addr_latch_scout, width: 30
  wire :ex4_rpn_latch_delay_lclkr
  wire :ex4_rpn_latch_mpw1_b
  wire :ex4_rpn_latch_scin, width: 30
  wire :ex4_rpn_latch_scout, width: 30
  wire :ex4_wimge_latch_delay_lclkr
  wire :ex4_wimge_latch_mpw1_b
  wire :ex4_wimge_latch_scin, width: 5
  wire :ex4_wimge_latch_scout, width: 5
  wire :ex4_cam_cmp_data_latch_delay_lclkr
  wire :ex4_cam_cmp_data_latch_mpw1_b
  wire :ex4_cam_cmp_data_latch_scin, width: 84
  wire :ex4_cam_cmp_data_latch_scout, width: 84
  wire :ex4_array_cmp_data_latch_delay_lclkr
  wire :ex4_array_cmp_data_latch_mpw1_b
  wire :ex4_array_cmp_data_latch_scin, width: 68
  wire :ex4_array_cmp_data_latch_scout, width: 68
  wire :ex4_rd_array_data_latch_delay_lclkr
  wire :ex4_rd_array_data_latch_mpw1_b
  wire :ex4_rd_array_data_latch_scin, width: 68
  wire :ex4_rd_array_data_latch_scout, width: 68
  wire :ex4_rd_array_data_latch_dout, width: 68
  wire :ex4_rd_cam_data_latch_delay_lclkr
  wire :ex4_rd_cam_data_latch_mpw1_b
  wire :ex4_rd_cam_data_latch_scin, width: 84
  wire :ex4_rd_cam_data_latch_scout, width: 84
  wire :ex4_rd_cam_data_latch_dout, width: 84
  wire :ex5_parerr_latch_delay_lclkr
  wire :ex5_parerr_latch_mpw1_b
  wire :ex5_parerr_latch_scin, width: 6
  wire :ex5_parerr_latch_scout, width: 6
  wire :ex5_fir_parerr_latch_delay_lclkr
  wire :ex5_fir_parerr_latch_mpw1_b
  wire :ex5_fir_parerr_latch_scin, width: 4
  wire :ex5_fir_parerr_latch_scout, width: 4
  wire :ex5_fir_multihit_latch_delay_lclkr
  wire :ex5_fir_multihit_latch_mpw1_b
  wire :ex5_fir_multihit_latch_scin
  wire :ex5_fir_multihit_latch_scout
  wire :ex5_fir_multihit_latch_dout
  wire :ex5_deen_latch_delay_lclkr
  wire :ex5_deen_latch_mpw1_b
  wire :ex5_deen_latch_scin, width: 6
  wire :ex5_deen_latch_scout, width: 6
  wire :ex5_deen_latch_dout, width: 6
  wire :ex5_hit_latch_delay_lclkr
  wire :ex5_hit_latch_mpw1_b
  wire :ex5_hit_latch_scin
  wire :ex5_hit_latch_scout
  wire :ex6_deen_latch_delay_lclkr
  wire :ex6_deen_latch_mpw1_b
  wire :ex6_deen_latch_scin, width: 6
  wire :ex6_deen_latch_scout, width: 6
  wire :ex6_deen_latch_dout, width: 6
  wire :ex6_hit_latch_delay_lclkr
  wire :ex6_hit_latch_mpw1_b
  wire :ex6_hit_latch_scin
  wire :ex6_hit_latch_scout
  wire :ex7_deen_latch_delay_lclkr
  wire :ex7_deen_latch_mpw1_b
  wire :ex7_deen_latch_scin, width: 6
  wire :ex7_deen_latch_scout, width: 6
  wire :ex7_deen_latch_dout, width: 6
  wire :ex7_hit_latch_delay_lclkr
  wire :ex7_hit_latch_mpw1_b
  wire :ex7_hit_latch_scin
  wire :ex7_hit_latch_scout
  wire :barrier_done_latch_delay_lclkr
  wire :barrier_done_latch_mpw1_b
  wire :barrier_done_latch_scin
  wire :barrier_done_latch_scout
  wire :barrier_done_latch_dout
  wire :mmucr1_latch_delay_lclkr
  wire :mmucr1_latch_mpw1_b
  wire :mmucr1_latch_scin, width: 10
  wire :mmucr1_latch_scout, width: 10
  wire :entry_valid_latch_delay_lclkr
  wire :entry_valid_latch_mpw1_b
  wire :entry_valid_latch_scin, width: 32
  wire :entry_valid_latch_scout, width: 32
  wire :entry_match_latch_delay_lclkr
  wire :entry_match_latch_mpw1_b
  wire :entry_match_latch_scin, width: 32
  wire :entry_match_latch_scout, width: 32
  wire :watermark_latch_delay_lclkr
  wire :watermark_latch_mpw1_b
  wire :watermark_latch_scin, width: 5
  wire :watermark_latch_scout, width: 5
  wire :watermark_latch_dout, width: 5
  wire :mmucr1_b0_cpy_latch_delay_lclkr
  wire :mmucr1_b0_cpy_latch_mpw1_b
  wire :mmucr1_b0_cpy_latch_scin
  wire :mmucr1_b0_cpy_latch_scout
  wire :lru_rmt_vec_latch_delay_lclkr
  wire :lru_rmt_vec_latch_mpw1_b
  wire :lru_rmt_vec_latch_scin, width: 32
  wire :lru_rmt_vec_latch_scout, width: 32
  wire :eptr_latch_delay_lclkr
  wire :eptr_latch_mpw1_b
  wire :eptr_latch_scin, width: 5
  wire :eptr_latch_scout, width: 5
  wire :eptr_latch_dout, width: 5
  wire :lru_latch_delay_lclkr
  wire :lru_latch_mpw1_b
  wire :lru_latch_scin, width: 31
  wire :lru_latch_scout, width: 31
  wire :lru_latch_dout, width: 31
  wire :lru_update_event_latch_delay_lclkr
  wire :lru_update_event_latch_mpw1_b
  wire :lru_update_event_latch_scin, width: 10
  wire :lru_update_event_latch_scout, width: 10
  wire :lru_debug_latch_delay_lclkr
  wire :lru_debug_latch_mpw1_b
  wire :lru_debug_latch_scin, width: 41
  wire :lru_debug_latch_scout, width: 41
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
  wire :ex3_epn_latch_delay_lclkr
  wire :ex3_epn_latch_mpw1_b
  wire :ex3_epn_latch_scin, width: 52
  wire :ex3_epn_latch_scout, width: 52
  wire :ex4_epn_latch_delay_lclkr
  wire :ex4_epn_latch_mpw1_b
  wire :ex4_epn_latch_scin, width: 52
  wire :ex4_epn_latch_scout, width: 52
  wire :ex5_epn_latch_delay_lclkr
  wire :ex5_epn_latch_mpw1_b
  wire :ex5_epn_latch_scin, width: 52
  wire :ex5_epn_latch_scout, width: 52
  wire :por_seq_latch_delay_lclkr
  wire :por_seq_latch_mpw1_b
  wire :por_seq_latch_scin, width: 3
  wire :por_seq_latch_scout, width: 3
  wire :por_seq_latch_dout, width: 3
  wire :pc_xu_init_reset_latch_delay_lclkr
  wire :pc_xu_init_reset_latch_mpw1_b
  wire :pc_xu_init_reset_latch_scin
  wire :pc_xu_init_reset_latch_scout
  wire :tlb_rel_val_latch_delay_lclkr
  wire :tlb_rel_val_latch_mpw1_b
  wire :tlb_rel_val_latch_scin, width: 5
  wire :tlb_rel_val_latch_scout, width: 5
  wire :tlb_rel_data_latch_delay_lclkr
  wire :tlb_rel_data_latch_mpw1_b
  wire :tlb_rel_data_latch_scin, width: 132
  wire :tlb_rel_data_latch_scout, width: 132
  wire :tlb_rel_emq_latch_delay_lclkr
  wire :tlb_rel_emq_latch_mpw1_b
  wire :tlb_rel_emq_latch_scin, width: 4
  wire :tlb_rel_emq_latch_scout, width: 4
  wire :eplc_wr_latch_delay_lclkr
  wire :eplc_wr_latch_mpw1_b
  wire :eplc_wr_latch_scin, width: 3
  wire :eplc_wr_latch_scout, width: 3
  wire :epsc_wr_latch_delay_lclkr
  wire :epsc_wr_latch_mpw1_b
  wire :epsc_wr_latch_scin, width: 3
  wire :epsc_wr_latch_scout, width: 3
  wire :ccr2_frat_paranoia_latch_delay_lclkr
  wire :ccr2_frat_paranoia_latch_mpw1_b
  wire :ccr2_frat_paranoia_latch_scin, width: 12
  wire :ccr2_frat_paranoia_latch_scout, width: 12
  wire :clkg_ctl_override_latch_delay_lclkr
  wire :clkg_ctl_override_latch_mpw1_b
  wire :clkg_ctl_override_latch_scin
  wire :clkg_ctl_override_latch_scout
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
  wire :tlb_rel_act_latch_delay_lclkr
  wire :tlb_rel_act_latch_mpw1_b
  wire :tlb_rel_act_latch_scin
  wire :tlb_rel_act_latch_scout
  wire :snoopp_act_latch_delay_lclkr
  wire :snoopp_act_latch_mpw1_b
  wire :snoopp_act_latch_scin
  wire :snoopp_act_latch_scout
  wire :an_ac_grffence_en_dc_latch_delay_lclkr
  wire :an_ac_grffence_en_dc_latch_mpw1_b
  wire :an_ac_grffence_en_dc_latch_scin
  wire :an_ac_grffence_en_dc_latch_scout
  wire :spare_a_latch_delay_lclkr
  wire :spare_a_latch_mpw1_b
  wire :spare_a_latch_scin, width: 16
  wire :spare_a_latch_scout, width: 16
  wire :spare_b_latch_delay_lclkr
  wire :spare_b_latch_mpw1_b
  wire :spare_b_latch_scin, width: 16
  wire :spare_b_latch_scout, width: 16
  wire :csync_val_latch_delay_lclkr
  wire :csync_val_latch_mpw1_b
  wire :csync_val_latch_scin, width: 2
  wire :csync_val_latch_scout, width: 2
  wire :isync_val_latch_delay_lclkr
  wire :isync_val_latch_mpw1_b
  wire :isync_val_latch_scin, width: 2
  wire :isync_val_latch_scout, width: 2
  wire :rel_val_latch_delay_lclkr
  wire :rel_val_latch_mpw1_b
  wire :rel_val_latch_scin, width: 4
  wire :rel_val_latch_scout, width: 4
  wire :rel_hit_latch_delay_lclkr
  wire :rel_hit_latch_mpw1_b
  wire :rel_hit_latch_scin
  wire :rel_hit_latch_scout
  wire :rel_data_latch_delay_lclkr
  wire :rel_data_latch_mpw1_b
  wire :rel_data_latch_scin, width: 132
  wire :rel_data_latch_scout, width: 132
  wire :rel_emq_latch_delay_lclkr
  wire :rel_emq_latch_mpw1_b
  wire :rel_emq_latch_scin, width: 4
  wire :rel_emq_latch_scout, width: 4
  wire :rel_int_upd_val_latch_delay_lclkr
  wire :rel_int_upd_val_latch_mpw1_b
  wire :rel_int_upd_val_latch_scin, width: 4
  wire :rel_int_upd_val_latch_scout, width: 4
  wire :epsc_wr_val_latch_delay_lclkr
  wire :epsc_wr_val_latch_mpw1_b
  wire :epsc_wr_val_latch_scin
  wire :epsc_wr_val_latch_scout
  wire :eplc_wr_val_latch_delay_lclkr
  wire :eplc_wr_val_latch_mpw1_b
  wire :eplc_wr_val_latch_scin
  wire :eplc_wr_val_latch_scout
  wire :rv1_binv_val_latch_delay_lclkr
  wire :rv1_binv_val_latch_mpw1_b
  wire :rv1_binv_val_latch_scin
  wire :rv1_binv_val_latch_scout
  wire :snoopp_val_latch_delay_lclkr
  wire :snoopp_val_latch_mpw1_b
  wire :snoopp_val_latch_scin
  wire :snoopp_val_latch_scout
  wire :snoopp_attr_latch_delay_lclkr
  wire :snoopp_attr_latch_mpw1_b
  wire :snoopp_attr_latch_scin, width: 26
  wire :snoopp_attr_latch_scout, width: 26
  wire :snoopp_vpn_latch_delay_lclkr
  wire :snoopp_vpn_latch_mpw1_b
  wire :snoopp_vpn_latch_scin, width: 52
  wire :snoopp_vpn_latch_scout, width: 52
  wire :ttype_val_latch_delay_lclkr
  wire :ttype_val_latch_mpw1_b
  wire :ttype_val_latch_scin
  wire :ttype_val_latch_scout
  wire :ttype_latch_delay_lclkr
  wire :ttype_latch_mpw1_b
  wire :ttype_latch_scin, width: 4
  wire :ttype_latch_scout, width: 4
  wire :ws_latch_delay_lclkr
  wire :ws_latch_mpw1_b
  wire :ws_latch_scin, width: 2
  wire :ws_latch_scout, width: 2
  wire :ra_entry_latch_delay_lclkr
  wire :ra_entry_latch_mpw1_b
  wire :ra_entry_latch_scin, width: 5
  wire :ra_entry_latch_scout, width: 5
  wire :rs_data_latch_delay_lclkr
  wire :rs_data_latch_mpw1_b
  wire :rs_data_latch_scin, width: 64
  wire :rs_data_latch_scout, width: 64
  wire :eratre_hole_latch_delay_lclkr
  wire :eratre_hole_latch_mpw1_b
  wire :eratre_hole_latch_scin, width: 4
  wire :eratre_hole_latch_scout, width: 4
  wire :eratwe_hole_latch_delay_lclkr
  wire :eratwe_hole_latch_mpw1_b
  wire :eratwe_hole_latch_scin, width: 4
  wire :eratwe_hole_latch_scout, width: 4
  wire :rv1_csync_val_latch_delay_lclkr
  wire :rv1_csync_val_latch_mpw1_b
  wire :rv1_csync_val_latch_scin
  wire :rv1_csync_val_latch_scout
  wire :ex0_csync_val_latch_delay_lclkr
  wire :ex0_csync_val_latch_mpw1_b
  wire :ex0_csync_val_latch_scin
  wire :ex0_csync_val_latch_scout
  wire :rv1_isync_val_latch_delay_lclkr
  wire :rv1_isync_val_latch_mpw1_b
  wire :rv1_isync_val_latch_scin
  wire :rv1_isync_val_latch_scout
  wire :ex0_isync_val_latch_delay_lclkr
  wire :ex0_isync_val_latch_mpw1_b
  wire :ex0_isync_val_latch_scin
  wire :ex0_isync_val_latch_scout
  wire :rv1_rel_val_latch_delay_lclkr
  wire :rv1_rel_val_latch_mpw1_b
  wire :rv1_rel_val_latch_scin, width: 4
  wire :rv1_rel_val_latch_scout, width: 4
  wire :ex0_rel_val_latch_delay_lclkr
  wire :ex0_rel_val_latch_mpw1_b
  wire :ex0_rel_val_latch_scin, width: 4
  wire :ex0_rel_val_latch_scout, width: 4
  wire :ex1_rel_val_latch_delay_lclkr
  wire :ex1_rel_val_latch_mpw1_b
  wire :ex1_rel_val_latch_scin, width: 4
  wire :ex1_rel_val_latch_scout, width: 4
  wire :rv1_epsc_wr_val_latch_delay_lclkr
  wire :rv1_epsc_wr_val_latch_mpw1_b
  wire :rv1_epsc_wr_val_latch_scin
  wire :rv1_epsc_wr_val_latch_scout
  wire :ex0_epsc_wr_val_latch_delay_lclkr
  wire :ex0_epsc_wr_val_latch_mpw1_b
  wire :ex0_epsc_wr_val_latch_scin
  wire :ex0_epsc_wr_val_latch_scout
  wire :rv1_eplc_wr_val_latch_delay_lclkr
  wire :rv1_eplc_wr_val_latch_mpw1_b
  wire :rv1_eplc_wr_val_latch_scin
  wire :rv1_eplc_wr_val_latch_scout
  wire :ex0_eplc_wr_val_latch_delay_lclkr
  wire :ex0_eplc_wr_val_latch_mpw1_b
  wire :ex0_eplc_wr_val_latch_scin
  wire :ex0_eplc_wr_val_latch_scout
  wire :ex0_binv_val_latch_delay_lclkr
  wire :ex0_binv_val_latch_mpw1_b
  wire :ex0_binv_val_latch_scin
  wire :ex0_binv_val_latch_scout
  wire :ex1_binv_val_latch_delay_lclkr
  wire :ex1_binv_val_latch_mpw1_b
  wire :ex1_binv_val_latch_scin
  wire :ex1_binv_val_latch_scout
  wire :rv1_snoop_val_latch_delay_lclkr
  wire :rv1_snoop_val_latch_mpw1_b
  wire :rv1_snoop_val_latch_scin
  wire :rv1_snoop_val_latch_scout
  wire :ex0_snoop_val_latch_delay_lclkr
  wire :ex0_snoop_val_latch_mpw1_b
  wire :ex0_snoop_val_latch_scin
  wire :ex0_snoop_val_latch_scout
  wire :ex1_snoop_val_latch_delay_lclkr
  wire :ex1_snoop_val_latch_mpw1_b
  wire :ex1_snoop_val_latch_scin
  wire :ex1_snoop_val_latch_scout
  wire :rv1_ttype_val_latch_delay_lclkr
  wire :rv1_ttype_val_latch_mpw1_b
  wire :rv1_ttype_val_latch_scin
  wire :rv1_ttype_val_latch_scout
  wire :ex0_ttype_val_latch_delay_lclkr
  wire :ex0_ttype_val_latch_mpw1_b
  wire :ex0_ttype_val_latch_scin
  wire :ex0_ttype_val_latch_scout
  wire :rv1_ttype_latch_delay_lclkr
  wire :rv1_ttype_latch_mpw1_b
  wire :rv1_ttype_latch_scin, width: 4
  wire :rv1_ttype_latch_scout, width: 4
  wire :ex0_ttype_latch_delay_lclkr
  wire :ex0_ttype_latch_mpw1_b
  wire :ex0_ttype_latch_scin, width: 4
  wire :ex0_ttype_latch_scout, width: 4
  wire :ex1_ttype03_latch_delay_lclkr
  wire :ex1_ttype03_latch_mpw1_b
  wire :ex1_ttype03_latch_scin, width: 4
  wire :ex1_ttype03_latch_scout, width: 4
  wire :ex1_ttype67_latch_delay_lclkr
  wire :ex1_ttype67_latch_mpw1_b
  wire :ex1_ttype67_latch_scin, width: 2
  wire :ex1_ttype67_latch_scout, width: 2
  wire :ex1_valid_op_latch_delay_lclkr
  wire :ex1_valid_op_latch_mpw1_b
  wire :ex1_valid_op_latch_scin
  wire :ex1_valid_op_latch_scout
  wire :ex2_valid_op_latch_delay_lclkr
  wire :ex2_valid_op_latch_mpw1_b
  wire :ex2_valid_op_latch_scin
  wire :ex2_valid_op_latch_scout
  wire :ex3_valid_op_latch_delay_lclkr
  wire :ex3_valid_op_latch_mpw1_b
  wire :ex3_valid_op_latch_scin
  wire :ex3_valid_op_latch_scout
  wire :ex4_valid_op_latch_delay_lclkr
  wire :ex4_valid_op_latch_mpw1_b
  wire :ex4_valid_op_latch_scin
  wire :ex4_valid_op_latch_scout
  wire :ex5_valid_op_latch_delay_lclkr
  wire :ex5_valid_op_latch_mpw1_b
  wire :ex5_valid_op_latch_scin
  wire :ex5_valid_op_latch_scout
  wire :ex6_valid_op_latch_delay_lclkr
  wire :ex6_valid_op_latch_mpw1_b
  wire :ex6_valid_op_latch_scin
  wire :ex6_valid_op_latch_scout
  wire :ex7_valid_op_latch_delay_lclkr
  wire :ex7_valid_op_latch_mpw1_b
  wire :ex7_valid_op_latch_scin
  wire :ex7_valid_op_latch_scout
  wire :ex8_valid_op_latch_delay_lclkr
  wire :ex8_valid_op_latch_mpw1_b
  wire :ex8_valid_op_latch_scin
  wire :ex8_valid_op_latch_scout
  wire :lq_xu_ord_write_done_latch_delay_lclkr
  wire :lq_xu_ord_write_done_latch_mpw1_b
  wire :lq_xu_ord_write_done_latch_scin
  wire :lq_xu_ord_write_done_latch_scout
  wire :lq_xu_ord_read_done_latch_delay_lclkr
  wire :lq_xu_ord_read_done_latch_mpw1_b
  wire :lq_xu_ord_read_done_latch_scin
  wire :lq_xu_ord_read_done_latch_scout
  wire :xu_lq_act_latch_delay_lclkr
  wire :xu_lq_act_latch_mpw1_b
  wire :xu_lq_act_latch_scin
  wire :xu_lq_act_latch_scout
  wire :xu_lq_val_latch_delay_lclkr
  wire :xu_lq_val_latch_mpw1_b
  wire :xu_lq_val_latch_scin
  wire :xu_lq_val_latch_scout
  wire :xu_lq_is_eratre_latch_delay_lclkr
  wire :xu_lq_is_eratre_latch_mpw1_b
  wire :xu_lq_is_eratre_latch_scin
  wire :xu_lq_is_eratre_latch_scout
  wire :xu_lq_is_eratwe_latch_delay_lclkr
  wire :xu_lq_is_eratwe_latch_mpw1_b
  wire :xu_lq_is_eratwe_latch_scin
  wire :xu_lq_is_eratwe_latch_scout
  wire :xu_lq_is_eratsx_latch_delay_lclkr
  wire :xu_lq_is_eratsx_latch_mpw1_b
  wire :xu_lq_is_eratsx_latch_scin
  wire :xu_lq_is_eratsx_latch_scout
  wire :xu_lq_is_eratilx_latch_delay_lclkr
  wire :xu_lq_is_eratilx_latch_mpw1_b
  wire :xu_lq_is_eratilx_latch_scin
  wire :xu_lq_is_eratilx_latch_scout
  wire :xu_lq_ws_latch_delay_lclkr
  wire :xu_lq_ws_latch_mpw1_b
  wire :xu_lq_ws_latch_scin, width: 2
  wire :xu_lq_ws_latch_scout, width: 2
  wire :xu_lq_ra_entry_latch_delay_lclkr
  wire :xu_lq_ra_entry_latch_mpw1_b
  wire :xu_lq_ra_entry_latch_scin, width: 5
  wire :xu_lq_ra_entry_latch_scout, width: 5
  wire :xu_lq_rs_data_latch_delay_lclkr
  wire :xu_lq_rs_data_latch_mpw1_b
  wire :xu_lq_rs_data_latch_scin, width: 64
  wire :xu_lq_rs_data_latch_scout, width: 64
  wire :cp_flush_latch_delay_lclkr
  wire :cp_flush_latch_mpw1_b
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :ex4_oldest_itag_latch_delay_lclkr
  wire :ex4_oldest_itag_latch_mpw1_b
  wire :ex4_oldest_itag_latch_scin
  wire :ex4_oldest_itag_latch_scout
  wire :ex4_nonspec_val_latch_delay_lclkr
  wire :ex4_nonspec_val_latch_mpw1_b
  wire :ex4_nonspec_val_latch_scin
  wire :ex4_nonspec_val_latch_scout
  wire :ex4_tlbmiss_latch_delay_lclkr
  wire :ex4_tlbmiss_latch_mpw1_b
  wire :ex4_tlbmiss_latch_scin
  wire :ex4_tlbmiss_latch_scout
  wire :ex4_tlbinelig_latch_delay_lclkr
  wire :ex4_tlbinelig_latch_mpw1_b
  wire :ex4_tlbinelig_latch_scin
  wire :ex4_tlbinelig_latch_scout
  wire :ex4_ptfault_latch_delay_lclkr
  wire :ex4_ptfault_latch_mpw1_b
  wire :ex4_ptfault_latch_scin
  wire :ex4_ptfault_latch_scout
  wire :ex4_lratmiss_latch_delay_lclkr
  wire :ex4_lratmiss_latch_mpw1_b
  wire :ex4_lratmiss_latch_scin
  wire :ex4_lratmiss_latch_scout
  wire :ex4_tlb_multihit_latch_delay_lclkr
  wire :ex4_tlb_multihit_latch_mpw1_b
  wire :ex4_tlb_multihit_latch_scin
  wire :ex4_tlb_multihit_latch_scout
  wire :ex4_tlb_par_err_latch_delay_lclkr
  wire :ex4_tlb_par_err_latch_mpw1_b
  wire :ex4_tlb_par_err_latch_scin
  wire :ex4_tlb_par_err_latch_scout
  wire :ex4_lru_par_err_latch_delay_lclkr
  wire :ex4_lru_par_err_latch_mpw1_b
  wire :ex4_lru_par_err_latch_scin
  wire :ex4_lru_par_err_latch_scout
  wire :ex4_tlb_excp_det_latch_delay_lclkr
  wire :ex4_tlb_excp_det_latch_mpw1_b
  wire :ex4_tlb_excp_det_latch_scin
  wire :ex4_tlb_excp_det_latch_scout
  wire :ex3_eratm_itag_hit_latch_delay_lclkr
  wire :ex3_eratm_itag_hit_latch_mpw1_b
  wire :ex3_eratm_itag_hit_latch_scin, width: 4
  wire :ex3_eratm_itag_hit_latch_scout, width: 4
  wire :ex4_emq_excp_rpt_latch_delay_lclkr
  wire :ex4_emq_excp_rpt_latch_mpw1_b
  wire :ex4_emq_excp_rpt_latch_scin, width: 4
  wire :ex4_emq_excp_rpt_latch_scout, width: 4
  wire :ex5_emq_excp_rpt_latch_delay_lclkr
  wire :ex5_emq_excp_rpt_latch_mpw1_b
  wire :ex5_emq_excp_rpt_latch_scin, width: 4
  wire :ex5_emq_excp_rpt_latch_scout, width: 4
  wire :ex6_emq_excp_rpt_latch_delay_lclkr
  wire :ex6_emq_excp_rpt_latch_mpw1_b
  wire :ex6_emq_excp_rpt_latch_scin, width: 4
  wire :ex6_emq_excp_rpt_latch_scout, width: 4
  wire :ex5_tlb_excp_val_latch_delay_lclkr
  wire :ex5_tlb_excp_val_latch_mpw1_b
  wire :ex5_tlb_excp_val_latch_scin
  wire :ex5_tlb_excp_val_latch_scout
  wire :ex6_tlb_excp_val_latch_delay_lclkr
  wire :ex6_tlb_excp_val_latch_mpw1_b
  wire :ex6_tlb_excp_val_latch_scin
  wire :ex6_tlb_excp_val_latch_scout
  wire :ex4_gate_miss_latch_delay_lclkr
  wire :ex4_gate_miss_latch_mpw1_b
  wire :ex4_gate_miss_latch_scin
  wire :ex4_gate_miss_latch_scout
  wire :ex4_full_restart_latch_delay_lclkr
  wire :ex4_full_restart_latch_mpw1_b
  wire :ex4_full_restart_latch_scin
  wire :ex4_full_restart_latch_scout
  wire :ex4_itag_hit_restart_latch_delay_lclkr
  wire :ex4_itag_hit_restart_latch_mpw1_b
  wire :ex4_itag_hit_restart_latch_scin
  wire :ex4_itag_hit_restart_latch_scout
  wire :ex4_epn_hit_restart_latch_delay_lclkr
  wire :ex4_epn_hit_restart_latch_mpw1_b
  wire :ex4_epn_hit_restart_latch_scin
  wire :ex4_epn_hit_restart_latch_scout
  wire :ex4_setHold_latch_delay_lclkr
  wire :ex4_setHold_latch_mpw1_b
  wire :ex4_setHold_latch_scin
  wire :ex4_setHold_latch_scout
  wire :ex5_tlbreq_val_latch_delay_lclkr
  wire :ex5_tlbreq_val_latch_mpw1_b
  wire :ex5_tlbreq_val_latch_scin
  wire :ex5_tlbreq_val_latch_scout
  wire :ex5_tlbreq_nonspec_latch_delay_lclkr
  wire :ex5_tlbreq_nonspec_latch_mpw1_b
  wire :ex5_tlbreq_nonspec_latch_scin
  wire :ex5_tlbreq_nonspec_latch_scout
  wire :ex5_thdid_latch_delay_lclkr
  wire :ex5_thdid_latch_mpw1_b
  wire :ex5_thdid_latch_scin
  wire :ex5_thdid_latch_scout
  wire :ex5_emq_latch_delay_lclkr
  wire :ex5_emq_latch_mpw1_b
  wire :ex5_emq_latch_scin, width: 4
  wire :ex5_emq_latch_scout, width: 4
  wire :ex5_tlbreq_ttype_latch_delay_lclkr
  wire :ex5_tlbreq_ttype_latch_mpw1_b
  wire :ex5_tlbreq_ttype_latch_scin, width: 2
  wire :ex5_tlbreq_ttype_latch_scout, width: 2
  wire :ex5_perf_dtlb_latch_delay_lclkr
  wire :ex5_perf_dtlb_latch_mpw1_b
  wire :ex5_perf_dtlb_latch_scin
  wire :ex5_perf_dtlb_latch_scout
  wire :derat_dcc_clr_hold_latch_delay_lclkr
  wire :derat_dcc_clr_hold_latch_mpw1_b
  wire :derat_dcc_clr_hold_latch_scin
  wire :derat_dcc_clr_hold_latch_scout
  wire :eratm_entry_state_0_eratm_entry_state_latch_delay_lclkr
  wire :eratm_entry_state_0_eratm_entry_state_latch_mpw1_b
  wire :eratm_entry_state_0_eratm_entry_state_latch_scin, width: 3
  wire :eratm_entry_state_0_eratm_entry_state_latch_din, width: 3
  wire :eratm_entry_state_0_eratm_entry_state_latch_scout, width: 3
  wire :eratm_entry_state_0_eratm_entry_state_latch_dout, width: 3
  wire :eratm_entry_state_1_eratm_entry_state_latch_delay_lclkr
  wire :eratm_entry_state_1_eratm_entry_state_latch_mpw1_b
  wire :eratm_entry_state_1_eratm_entry_state_latch_scin, width: 3
  wire :eratm_entry_state_1_eratm_entry_state_latch_din, width: 3
  wire :eratm_entry_state_1_eratm_entry_state_latch_scout, width: 3
  wire :eratm_entry_state_1_eratm_entry_state_latch_dout, width: 3
  wire :eratm_entry_state_2_eratm_entry_state_latch_delay_lclkr
  wire :eratm_entry_state_2_eratm_entry_state_latch_mpw1_b
  wire :eratm_entry_state_2_eratm_entry_state_latch_scin, width: 3
  wire :eratm_entry_state_2_eratm_entry_state_latch_din, width: 3
  wire :eratm_entry_state_2_eratm_entry_state_latch_scout, width: 3
  wire :eratm_entry_state_2_eratm_entry_state_latch_dout, width: 3
  wire :eratm_entry_state_3_eratm_entry_state_latch_delay_lclkr
  wire :eratm_entry_state_3_eratm_entry_state_latch_mpw1_b
  wire :eratm_entry_state_3_eratm_entry_state_latch_scin, width: 3
  wire :eratm_entry_state_3_eratm_entry_state_latch_din, width: 3
  wire :eratm_entry_state_3_eratm_entry_state_latch_scout, width: 3
  wire :eratm_entry_state_3_eratm_entry_state_latch_dout, width: 3
  wire :eratm_entry_itag_0_eratm_entry_itag_latch_act
  wire :eratm_entry_itag_0_eratm_entry_itag_latch_delay_lclkr
  wire :eratm_entry_itag_0_eratm_entry_itag_latch_mpw1_b
  wire :eratm_entry_itag_0_eratm_entry_itag_latch_scin, width: 7
  wire :eratm_entry_itag_0_eratm_entry_itag_latch_din, width: 7
  wire :eratm_entry_itag_0_eratm_entry_itag_latch_scout, width: 7
  wire :eratm_entry_itag_0_eratm_entry_itag_latch_dout, width: 7
  wire :eratm_entry_itag_1_eratm_entry_itag_latch_act
  wire :eratm_entry_itag_1_eratm_entry_itag_latch_delay_lclkr
  wire :eratm_entry_itag_1_eratm_entry_itag_latch_mpw1_b
  wire :eratm_entry_itag_1_eratm_entry_itag_latch_scin, width: 7
  wire :eratm_entry_itag_1_eratm_entry_itag_latch_din, width: 7
  wire :eratm_entry_itag_1_eratm_entry_itag_latch_scout, width: 7
  wire :eratm_entry_itag_1_eratm_entry_itag_latch_dout, width: 7
  wire :eratm_entry_itag_2_eratm_entry_itag_latch_act
  wire :eratm_entry_itag_2_eratm_entry_itag_latch_delay_lclkr
  wire :eratm_entry_itag_2_eratm_entry_itag_latch_mpw1_b
  wire :eratm_entry_itag_2_eratm_entry_itag_latch_scin, width: 7
  wire :eratm_entry_itag_2_eratm_entry_itag_latch_din, width: 7
  wire :eratm_entry_itag_2_eratm_entry_itag_latch_scout, width: 7
  wire :eratm_entry_itag_2_eratm_entry_itag_latch_dout, width: 7
  wire :eratm_entry_itag_3_eratm_entry_itag_latch_act
  wire :eratm_entry_itag_3_eratm_entry_itag_latch_delay_lclkr
  wire :eratm_entry_itag_3_eratm_entry_itag_latch_mpw1_b
  wire :eratm_entry_itag_3_eratm_entry_itag_latch_scin, width: 7
  wire :eratm_entry_itag_3_eratm_entry_itag_latch_din, width: 7
  wire :eratm_entry_itag_3_eratm_entry_itag_latch_scout, width: 7
  wire :eratm_entry_itag_3_eratm_entry_itag_latch_dout, width: 7
  wire :eratm_entry_tid_0_eratm_entry_tid_latch_act
  wire :eratm_entry_tid_0_eratm_entry_tid_latch_delay_lclkr
  wire :eratm_entry_tid_0_eratm_entry_tid_latch_mpw1_b
  wire :eratm_entry_tid_0_eratm_entry_tid_latch_scin
  wire :eratm_entry_tid_0_eratm_entry_tid_latch_din
  wire :eratm_entry_tid_0_eratm_entry_tid_latch_scout
  wire :eratm_entry_tid_0_eratm_entry_tid_latch_dout
  wire :eratm_entry_tid_1_eratm_entry_tid_latch_act
  wire :eratm_entry_tid_1_eratm_entry_tid_latch_delay_lclkr
  wire :eratm_entry_tid_1_eratm_entry_tid_latch_mpw1_b
  wire :eratm_entry_tid_1_eratm_entry_tid_latch_scin
  wire :eratm_entry_tid_1_eratm_entry_tid_latch_din
  wire :eratm_entry_tid_1_eratm_entry_tid_latch_scout
  wire :eratm_entry_tid_1_eratm_entry_tid_latch_dout
  wire :eratm_entry_tid_2_eratm_entry_tid_latch_act
  wire :eratm_entry_tid_2_eratm_entry_tid_latch_delay_lclkr
  wire :eratm_entry_tid_2_eratm_entry_tid_latch_mpw1_b
  wire :eratm_entry_tid_2_eratm_entry_tid_latch_scin
  wire :eratm_entry_tid_2_eratm_entry_tid_latch_din
  wire :eratm_entry_tid_2_eratm_entry_tid_latch_scout
  wire :eratm_entry_tid_2_eratm_entry_tid_latch_dout
  wire :eratm_entry_tid_3_eratm_entry_tid_latch_act
  wire :eratm_entry_tid_3_eratm_entry_tid_latch_delay_lclkr
  wire :eratm_entry_tid_3_eratm_entry_tid_latch_mpw1_b
  wire :eratm_entry_tid_3_eratm_entry_tid_latch_scin
  wire :eratm_entry_tid_3_eratm_entry_tid_latch_din
  wire :eratm_entry_tid_3_eratm_entry_tid_latch_scout
  wire :eratm_entry_tid_3_eratm_entry_tid_latch_dout
  wire :eratm_entry_epn_0_eratm_entry_epn_latch_act
  wire :eratm_entry_epn_0_eratm_entry_epn_latch_delay_lclkr
  wire :eratm_entry_epn_0_eratm_entry_epn_latch_mpw1_b
  wire :eratm_entry_epn_0_eratm_entry_epn_latch_scin, width: 52
  wire :eratm_entry_epn_0_eratm_entry_epn_latch_din, width: 52
  wire :eratm_entry_epn_0_eratm_entry_epn_latch_scout, width: 52
  wire :eratm_entry_epn_0_eratm_entry_epn_latch_dout, width: 52
  wire :eratm_entry_epn_1_eratm_entry_epn_latch_act
  wire :eratm_entry_epn_1_eratm_entry_epn_latch_delay_lclkr
  wire :eratm_entry_epn_1_eratm_entry_epn_latch_mpw1_b
  wire :eratm_entry_epn_1_eratm_entry_epn_latch_scin, width: 52
  wire :eratm_entry_epn_1_eratm_entry_epn_latch_din, width: 52
  wire :eratm_entry_epn_1_eratm_entry_epn_latch_scout, width: 52
  wire :eratm_entry_epn_1_eratm_entry_epn_latch_dout, width: 52
  wire :eratm_entry_epn_2_eratm_entry_epn_latch_act
  wire :eratm_entry_epn_2_eratm_entry_epn_latch_delay_lclkr
  wire :eratm_entry_epn_2_eratm_entry_epn_latch_mpw1_b
  wire :eratm_entry_epn_2_eratm_entry_epn_latch_scin, width: 52
  wire :eratm_entry_epn_2_eratm_entry_epn_latch_din, width: 52
  wire :eratm_entry_epn_2_eratm_entry_epn_latch_scout, width: 52
  wire :eratm_entry_epn_2_eratm_entry_epn_latch_dout, width: 52
  wire :eratm_entry_epn_3_eratm_entry_epn_latch_act
  wire :eratm_entry_epn_3_eratm_entry_epn_latch_delay_lclkr
  wire :eratm_entry_epn_3_eratm_entry_epn_latch_mpw1_b
  wire :eratm_entry_epn_3_eratm_entry_epn_latch_scin, width: 52
  wire :eratm_entry_epn_3_eratm_entry_epn_latch_din, width: 52
  wire :eratm_entry_epn_3_eratm_entry_epn_latch_scout, width: 52
  wire :eratm_entry_epn_3_eratm_entry_epn_latch_dout, width: 52
  wire :eratm_entry_nonspec_val_latch_delay_lclkr
  wire :eratm_entry_nonspec_val_latch_mpw1_b
  wire :eratm_entry_nonspec_val_latch_scin, width: 4
  wire :eratm_entry_nonspec_val_latch_scout, width: 4
  wire :eratm_entry_mkill_latch_delay_lclkr
  wire :eratm_entry_mkill_latch_mpw1_b
  wire :eratm_entry_mkill_latch_scin, width: 4
  wire :eratm_entry_mkill_latch_scout, width: 4
  wire :eratm_hold_tid_latch_delay_lclkr
  wire :eratm_hold_tid_latch_mpw1_b
  wire :eratm_hold_tid_latch_scin
  wire :eratm_hold_tid_latch_scout
  wire :mm_int_rpt_itag_latch_delay_lclkr
  wire :mm_int_rpt_itag_latch_mpw1_b
  wire :mm_int_rpt_itag_latch_scin, width: 7
  wire :mm_int_rpt_itag_latch_scout, width: 7
  wire :mm_int_rpt_tlbmiss_latch_delay_lclkr
  wire :mm_int_rpt_tlbmiss_latch_mpw1_b
  wire :mm_int_rpt_tlbmiss_latch_scin
  wire :mm_int_rpt_tlbmiss_latch_scout
  wire :mm_int_rpt_tlbinelig_latch_delay_lclkr
  wire :mm_int_rpt_tlbinelig_latch_mpw1_b
  wire :mm_int_rpt_tlbinelig_latch_scin
  wire :mm_int_rpt_tlbinelig_latch_scout
  wire :mm_int_rpt_ptfault_latch_delay_lclkr
  wire :mm_int_rpt_ptfault_latch_mpw1_b
  wire :mm_int_rpt_ptfault_latch_scin
  wire :mm_int_rpt_ptfault_latch_scout
  wire :mm_int_rpt_lratmiss_latch_delay_lclkr
  wire :mm_int_rpt_lratmiss_latch_mpw1_b
  wire :mm_int_rpt_lratmiss_latch_scin
  wire :mm_int_rpt_lratmiss_latch_scout
  wire :mm_int_rpt_tlb_multihit_latch_delay_lclkr
  wire :mm_int_rpt_tlb_multihit_latch_mpw1_b
  wire :mm_int_rpt_tlb_multihit_latch_scin
  wire :mm_int_rpt_tlb_multihit_latch_scout
  wire :mm_int_rpt_tlb_par_err_latch_delay_lclkr
  wire :mm_int_rpt_tlb_par_err_latch_mpw1_b
  wire :mm_int_rpt_tlb_par_err_latch_scin
  wire :mm_int_rpt_tlb_par_err_latch_scout
  wire :mm_int_rpt_lru_par_err_latch_delay_lclkr
  wire :mm_int_rpt_lru_par_err_latch_mpw1_b
  wire :mm_int_rpt_lru_par_err_latch_scin
  wire :mm_int_rpt_lru_par_err_latch_scout
  wire :eratm_entry_tlbmiss_latch_delay_lclkr
  wire :eratm_entry_tlbmiss_latch_mpw1_b
  wire :eratm_entry_tlbmiss_latch_scin, width: 4
  wire :eratm_entry_tlbmiss_latch_scout, width: 4
  wire :eratm_entry_tlbinelig_latch_delay_lclkr
  wire :eratm_entry_tlbinelig_latch_mpw1_b
  wire :eratm_entry_tlbinelig_latch_scin, width: 4
  wire :eratm_entry_tlbinelig_latch_scout, width: 4
  wire :eratm_entry_ptfault_latch_delay_lclkr
  wire :eratm_entry_ptfault_latch_mpw1_b
  wire :eratm_entry_ptfault_latch_scin, width: 4
  wire :eratm_entry_ptfault_latch_scout, width: 4
  wire :eratm_entry_lratmiss_latch_delay_lclkr
  wire :eratm_entry_lratmiss_latch_mpw1_b
  wire :eratm_entry_lratmiss_latch_scin, width: 4
  wire :eratm_entry_lratmiss_latch_scout, width: 4
  wire :eratm_entry_tlb_multihit_latch_delay_lclkr
  wire :eratm_entry_tlb_multihit_latch_mpw1_b
  wire :eratm_entry_tlb_multihit_latch_scin, width: 4
  wire :eratm_entry_tlb_multihit_latch_scout, width: 4
  wire :eratm_entry_tlb_par_err_latch_delay_lclkr
  wire :eratm_entry_tlb_par_err_latch_mpw1_b
  wire :eratm_entry_tlb_par_err_latch_scin, width: 4
  wire :eratm_entry_tlb_par_err_latch_scout, width: 4
  wire :eratm_entry_lru_par_err_latch_delay_lclkr
  wire :eratm_entry_lru_par_err_latch_mpw1_b
  wire :eratm_entry_lru_par_err_latch_scin, width: 4
  wire :eratm_entry_lru_par_err_latch_scout, width: 4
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
  wire :ccr2_frat_paranoia_d_0_0
  wire :ccr2_frat_paranoia_d_6_3, width: 4
  wire :ccr2_frat_paranoia_d_7_7
  wire :ccr2_frat_paranoia_d_11_8, width: 4
  wire :csync_val_d_0_0
  wire :isync_val_d_0_0
  wire :eratre_hole_d_0_0
  wire :eratre_hole_d_1_1
  wire :eratre_hole_d_2_2
  wire :eratre_hole_d_3_3
  wire :eratwe_hole_d_0_0
  wire :eratwe_hole_d_1_1
  wire :eratwe_hole_d_2_2
  wire :eratwe_hole_d_3_3
  wire :arb_pri_0_0
  wire :arb_pri_1_1
  wire :arb_pri_2_2
  wire :arb_pri_3_3
  wire :arb_pri_4_4
  wire :ex2_state_d_0_0
  wire :ex2_state_d_1_1
  wire :ex2_state_d_2_2
  wire :ex2_state_d_3_3
  wire :EX3_MULTIHIT_B_PT_0_0
  wire :EX3_MULTIHIT_B_PT_1_1
  wire :EX3_MULTIHIT_B_PT_2_2
  wire :EX3_MULTIHIT_B_PT_3_3
  wire :EX3_MULTIHIT_B_PT_4_4
  wire :EX3_MULTIHIT_B_PT_5_5
  wire :EX3_MULTIHIT_B_PT_6_6
  wire :EX3_MULTIHIT_B_PT_7_7
  wire :EX3_MULTIHIT_B_PT_8_8
  wire :EX3_MULTIHIT_B_PT_9_9
  wire :EX3_MULTIHIT_B_PT_10_10
  wire :EX3_MULTIHIT_B_PT_11_11
  wire :EX3_MULTIHIT_B_PT_12_12
  wire :EX3_MULTIHIT_B_PT_13_13
  wire :EX3_MULTIHIT_B_PT_14_14
  wire :EX3_MULTIHIT_B_PT_15_15
  wire :EX3_MULTIHIT_B_PT_16_16
  wire :EX3_MULTIHIT_B_PT_17_17
  wire :EX3_MULTIHIT_B_PT_18_18
  wire :EX3_MULTIHIT_B_PT_19_19
  wire :EX3_MULTIHIT_B_PT_20_20
  wire :EX3_MULTIHIT_B_PT_21_21
  wire :EX3_MULTIHIT_B_PT_22_22
  wire :EX3_MULTIHIT_B_PT_23_23
  wire :EX3_MULTIHIT_B_PT_24_24
  wire :EX3_MULTIHIT_B_PT_25_25
  wire :EX3_MULTIHIT_B_PT_26_26
  wire :EX3_MULTIHIT_B_PT_27_27
  wire :EX3_MULTIHIT_B_PT_28_28
  wire :EX3_MULTIHIT_B_PT_29_29
  wire :EX3_MULTIHIT_B_PT_30_30
  wire :EX3_MULTIHIT_B_PT_31_31
  wire :EX3_FIRST_HIT_ENTRY_PT_0_0
  wire :EX3_FIRST_HIT_ENTRY_PT_1_1
  wire :EX3_FIRST_HIT_ENTRY_PT_2_2
  wire :EX3_FIRST_HIT_ENTRY_PT_3_3
  wire :EX3_FIRST_HIT_ENTRY_PT_4_4
  wire :EX3_FIRST_HIT_ENTRY_PT_5_5
  wire :EX3_FIRST_HIT_ENTRY_PT_6_6
  wire :EX3_FIRST_HIT_ENTRY_PT_7_7
  wire :EX3_FIRST_HIT_ENTRY_PT_8_8
  wire :EX3_FIRST_HIT_ENTRY_PT_9_9
  wire :EX3_FIRST_HIT_ENTRY_PT_10_10
  wire :EX3_FIRST_HIT_ENTRY_PT_11_11
  wire :EX3_FIRST_HIT_ENTRY_PT_12_12
  wire :EX3_FIRST_HIT_ENTRY_PT_13_13
  wire :EX3_FIRST_HIT_ENTRY_PT_14_14
  wire :EX3_FIRST_HIT_ENTRY_PT_15_15
  wire :EX3_FIRST_HIT_ENTRY_PT_16_16
  wire :EX3_FIRST_HIT_ENTRY_PT_17_17
  wire :EX3_FIRST_HIT_ENTRY_PT_18_18
  wire :EX3_FIRST_HIT_ENTRY_PT_19_19
  wire :EX3_FIRST_HIT_ENTRY_PT_20_20
  wire :EX3_FIRST_HIT_ENTRY_PT_21_21
  wire :EX3_FIRST_HIT_ENTRY_PT_22_22
  wire :EX3_FIRST_HIT_ENTRY_PT_23_23
  wire :EX3_FIRST_HIT_ENTRY_PT_24_24
  wire :EX3_FIRST_HIT_ENTRY_PT_25_25
  wire :EX3_FIRST_HIT_ENTRY_PT_26_26
  wire :EX3_FIRST_HIT_ENTRY_PT_27_27
  wire :EX3_FIRST_HIT_ENTRY_PT_28_28
  wire :EX3_FIRST_HIT_ENTRY_PT_29_29
  wire :EX3_FIRST_HIT_ENTRY_PT_30_30
  wire :ex3_first_hit_entry_0_0
  wire :ex3_first_hit_entry_1_1
  wire :ex3_first_hit_entry_2_2
  wire :ex3_first_hit_entry_3_3
  wire :ex3_first_hit_entry_4_4
  wire :ex4_first_hit_entry_0_0
  wire :ex4_first_hit_entry_1_1
  wire :ex4_first_hit_entry_2_2
  wire :ex4_first_hit_entry_3_3
  wire :ex4_first_hit_entry_4_4
  wire :ex4_parerr_d_0_0
  wire :ex4_parerr_d_1_1
  wire :ex4_parerr_enab_0_0
  wire :ex4_parerr_enab_1_1
  wire :mchk_flash_inv_d_1_1
  wire :mchk_flash_inv_d_2_2
  wire :mchk_flash_inv_d_3_3
  wire :ex5_parerr_d_0_0
  wire :ex5_parerr_d_3_3
  wire :ex5_parerr_d_4_4
  wire :ex5_fir_parerr_d_0_0
  wire :ex5_fir_parerr_d_1_1
  wire :ex5_fir_parerr_d_2_2
  wire :ex5_deen_d_4_0, width: 5
  wire :ex5_deen_d_5_5
  wire :ex6_deen_d_4_0, width: 5
  wire :ex6_deen_d_5_5
  wire :ex3_dsi_d_1_0, width: 2
  wire :ex3_dsi_d_2_2
  wire :ex3_dsi_d_3_3
  wire :ex3_dsi_d_4_4
  wire :ex3_dsi_d_5_5
  wire :ex3_dsi_d_6_6
  wire :ex3_dsi_d_7_7
  wire :ex3_dsi_d_8_8
  wire :ex3_dsi_d_9_9
  wire :ex4_dsi_d_1_0, width: 2
  wire :ex4_dsi_d_9_2, width: 8
  wire :ex4_dsi_0_0
  wire :ex4_dsi_1_1
  wire :ex4_dsi_2_2
  wire :ex4_dsi_3_3
  wire :ex4_dsi_4_4
  wire :ex4_dsi_5_5
  wire :ex4_dsi_6_6
  wire :ex4_dsi_7_7
  wire :ex3_noop_touch_d_1_0, width: 2
  wire :ex3_noop_touch_d_2_2
  wire :ex3_noop_touch_d_3_3
  wire :ex3_noop_touch_d_4_4
  wire :ex3_noop_touch_d_5_5
  wire :ex3_noop_touch_d_6_6
  wire :ex3_noop_touch_d_7_7
  wire :ex3_noop_touch_d_8_8
  wire :ex3_noop_touch_d_9_9
  wire :ex4_noop_touch_d_1_0, width: 2
  wire :ex4_noop_touch_d_8_2, width: 7
  wire :ex4_noop_touch_d_9_9
  wire :ex4_noop_touch_0_0
  wire :ex4_noop_touch_1_1
  wire :ex4_noop_touch_2_2
  wire :ex4_noop_touch_3_3
  wire :ex4_noop_touch_4_4
  wire :snoop_val_d_0_0
  wire :snoop_val_d_1_1
  wire :snoop_val_d_2_2
  wire :rpn_holdreg_d_11_0, width: 12
  wire :rpn_holdreg_d_31_12, width: 20
  wire :rpn_holdreg_d_43_32, width: 12
  wire :rpn_holdreg_d_63_44, width: 20
  wire :ex3_epn_d_0_0
  wire :ex3_epn_d_1_1
  wire :ex3_epn_d_2_2
  wire :ex3_epn_d_3_3
  wire :ex3_epn_d_4_4
  wire :ex3_epn_d_5_5
  wire :ex3_epn_d_6_6
  wire :ex3_epn_d_7_7
  wire :ex3_epn_d_8_8
  wire :ex3_epn_d_9_9
  wire :ex3_epn_d_10_10
  wire :ex3_epn_d_11_11
  wire :ex3_epn_d_12_12
  wire :ex3_epn_d_13_13
  wire :ex3_epn_d_14_14
  wire :ex3_epn_d_15_15
  wire :ex3_epn_d_16_16
  wire :ex3_epn_d_17_17
  wire :ex3_epn_d_18_18
  wire :ex3_epn_d_19_19
  wire :ex3_epn_d_20_20
  wire :ex3_epn_d_21_21
  wire :ex3_epn_d_22_22
  wire :ex3_epn_d_23_23
  wire :ex3_epn_d_24_24
  wire :ex3_epn_d_25_25
  wire :ex3_epn_d_26_26
  wire :ex3_epn_d_27_27
  wire :ex3_epn_d_28_28
  wire :ex3_epn_d_29_29
  wire :ex3_epn_d_30_30
  wire :ex3_epn_d_31_31
  wire :ex3_epn_d_32_32
  wire :ex3_epn_d_33_33
  wire :ex3_epn_d_34_34
  wire :ex3_epn_d_35_35
  wire :ex3_epn_d_36_36
  wire :ex3_epn_d_37_37
  wire :ex3_epn_d_38_38
  wire :ex3_epn_d_39_39
  wire :ex3_epn_d_40_40
  wire :ex3_epn_d_41_41
  wire :ex3_epn_d_42_42
  wire :ex3_epn_d_43_43
  wire :ex3_epn_d_44_44
  wire :ex3_epn_d_45_45
  wire :ex3_epn_d_46_46
  wire :ex3_epn_d_47_47
  wire :ex3_epn_d_48_48
  wire :ex3_epn_d_49_49
  wire :ex3_epn_d_50_50
  wire :ex3_epn_d_51_51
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
  wire :lru_d_15_15
  wire :lru_d_16_16
  wire :lru_d_17_17
  wire :lru_d_18_18
  wire :lru_d_19_19
  wire :lru_d_20_20
  wire :lru_d_21_21
  wire :lru_d_22_22
  wire :lru_d_23_23
  wire :lru_d_24_24
  wire :lru_d_25_25
  wire :lru_d_26_26
  wire :lru_d_27_27
  wire :lru_d_28_28
  wire :lru_d_29_29
  wire :lru_d_30_30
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
  wire :lru_eff_15_15
  wire :lru_eff_16_16
  wire :lru_eff_17_17
  wire :lru_eff_18_18
  wire :lru_eff_19_19
  wire :lru_eff_20_20
  wire :lru_eff_21_21
  wire :lru_eff_22_22
  wire :lru_eff_23_23
  wire :lru_eff_24_24
  wire :lru_eff_25_25
  wire :lru_eff_26_26
  wire :lru_eff_27_27
  wire :lru_eff_28_28
  wire :lru_eff_29_29
  wire :lru_eff_30_30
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
  wire :lru_op_vec_15_15
  wire :lru_op_vec_16_16
  wire :lru_op_vec_17_17
  wire :lru_op_vec_18_18
  wire :lru_op_vec_19_19
  wire :lru_op_vec_20_20
  wire :lru_op_vec_21_21
  wire :lru_op_vec_22_22
  wire :lru_op_vec_23_23
  wire :lru_op_vec_24_24
  wire :lru_op_vec_25_25
  wire :lru_op_vec_26_26
  wire :lru_op_vec_27_27
  wire :lru_op_vec_28_28
  wire :lru_op_vec_29_29
  wire :lru_op_vec_30_30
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
  wire :lru_vp_vec_15_15
  wire :lru_vp_vec_16_16
  wire :lru_vp_vec_17_17
  wire :lru_vp_vec_18_18
  wire :lru_vp_vec_19_19
  wire :lru_vp_vec_20_20
  wire :lru_vp_vec_21_21
  wire :lru_vp_vec_22_22
  wire :lru_vp_vec_23_23
  wire :lru_vp_vec_24_24
  wire :lru_vp_vec_25_25
  wire :lru_vp_vec_26_26
  wire :lru_vp_vec_27_27
  wire :lru_vp_vec_28_28
  wire :lru_vp_vec_29_29
  wire :lru_vp_vec_30_30
  wire :LRU_RMT_VEC_D_PT_1_1
  wire :LRU_RMT_VEC_D_PT_2_2
  wire :LRU_RMT_VEC_D_PT_3_3
  wire :LRU_RMT_VEC_D_PT_4_4
  wire :LRU_RMT_VEC_D_PT_5_5
  wire :LRU_RMT_VEC_D_PT_6_6
  wire :LRU_RMT_VEC_D_PT_7_7
  wire :LRU_RMT_VEC_D_PT_8_8
  wire :LRU_RMT_VEC_D_PT_9_9
  wire :LRU_RMT_VEC_D_PT_10_10
  wire :LRU_RMT_VEC_D_PT_11_11
  wire :LRU_RMT_VEC_D_PT_12_12
  wire :LRU_RMT_VEC_D_PT_13_13
  wire :LRU_RMT_VEC_D_PT_14_14
  wire :LRU_RMT_VEC_D_PT_15_15
  wire :LRU_RMT_VEC_D_PT_16_16
  wire :LRU_RMT_VEC_D_PT_17_17
  wire :LRU_RMT_VEC_D_PT_18_18
  wire :LRU_RMT_VEC_D_PT_19_19
  wire :LRU_RMT_VEC_D_PT_20_20
  wire :LRU_RMT_VEC_D_PT_21_21
  wire :LRU_RMT_VEC_D_PT_22_22
  wire :LRU_RMT_VEC_D_PT_23_23
  wire :LRU_RMT_VEC_D_PT_24_24
  wire :LRU_RMT_VEC_D_PT_25_25
  wire :LRU_RMT_VEC_D_PT_26_26
  wire :LRU_RMT_VEC_D_PT_27_27
  wire :LRU_RMT_VEC_D_PT_28_28
  wire :LRU_RMT_VEC_D_PT_29_29
  wire :LRU_RMT_VEC_D_PT_30_30
  wire :LRU_RMT_VEC_D_PT_31_31
  wire :lru_rmt_vec_d_0_0
  wire :lru_rmt_vec_d_1_1
  wire :lru_rmt_vec_d_2_2
  wire :lru_rmt_vec_d_3_3
  wire :lru_rmt_vec_d_4_4
  wire :lru_rmt_vec_d_5_5
  wire :lru_rmt_vec_d_6_6
  wire :lru_rmt_vec_d_7_7
  wire :lru_rmt_vec_d_8_8
  wire :lru_rmt_vec_d_9_9
  wire :lru_rmt_vec_d_10_10
  wire :lru_rmt_vec_d_11_11
  wire :lru_rmt_vec_d_12_12
  wire :lru_rmt_vec_d_13_13
  wire :lru_rmt_vec_d_14_14
  wire :lru_rmt_vec_d_15_15
  wire :lru_rmt_vec_d_16_16
  wire :lru_rmt_vec_d_17_17
  wire :lru_rmt_vec_d_18_18
  wire :lru_rmt_vec_d_19_19
  wire :lru_rmt_vec_d_20_20
  wire :lru_rmt_vec_d_21_21
  wire :lru_rmt_vec_d_22_22
  wire :lru_rmt_vec_d_23_23
  wire :lru_rmt_vec_d_24_24
  wire :lru_rmt_vec_d_25_25
  wire :lru_rmt_vec_d_26_26
  wire :lru_rmt_vec_d_27_27
  wire :lru_rmt_vec_d_28_28
  wire :lru_rmt_vec_d_29_29
  wire :lru_rmt_vec_d_30_30
  wire :lru_rmt_vec_d_31_31
  wire :LRU_SET_RESET_VEC_PT_0_0
  wire :LRU_SET_RESET_VEC_PT_1_1
  wire :LRU_SET_RESET_VEC_PT_2_2
  wire :LRU_SET_RESET_VEC_PT_3_3
  wire :LRU_SET_RESET_VEC_PT_4_4
  wire :LRU_SET_RESET_VEC_PT_5_5
  wire :LRU_SET_RESET_VEC_PT_6_6
  wire :LRU_SET_RESET_VEC_PT_7_7
  wire :LRU_SET_RESET_VEC_PT_8_8
  wire :LRU_SET_RESET_VEC_PT_9_9
  wire :LRU_SET_RESET_VEC_PT_10_10
  wire :LRU_SET_RESET_VEC_PT_11_11
  wire :LRU_SET_RESET_VEC_PT_12_12
  wire :LRU_SET_RESET_VEC_PT_13_13
  wire :LRU_SET_RESET_VEC_PT_14_14
  wire :LRU_SET_RESET_VEC_PT_15_15
  wire :LRU_SET_RESET_VEC_PT_16_16
  wire :LRU_SET_RESET_VEC_PT_17_17
  wire :LRU_SET_RESET_VEC_PT_18_18
  wire :LRU_SET_RESET_VEC_PT_19_19
  wire :LRU_SET_RESET_VEC_PT_20_20
  wire :LRU_SET_RESET_VEC_PT_21_21
  wire :LRU_SET_RESET_VEC_PT_22_22
  wire :LRU_SET_RESET_VEC_PT_23_23
  wire :LRU_SET_RESET_VEC_PT_24_24
  wire :LRU_SET_RESET_VEC_PT_25_25
  wire :LRU_SET_RESET_VEC_PT_26_26
  wire :LRU_SET_RESET_VEC_PT_27_27
  wire :LRU_SET_RESET_VEC_PT_28_28
  wire :LRU_SET_RESET_VEC_PT_29_29
  wire :LRU_SET_RESET_VEC_PT_30_30
  wire :LRU_SET_RESET_VEC_PT_31_31
  wire :LRU_SET_RESET_VEC_PT_32_32
  wire :LRU_SET_RESET_VEC_PT_33_33
  wire :LRU_SET_RESET_VEC_PT_34_34
  wire :LRU_SET_RESET_VEC_PT_35_35
  wire :LRU_SET_RESET_VEC_PT_36_36
  wire :LRU_SET_RESET_VEC_PT_37_37
  wire :LRU_SET_RESET_VEC_PT_38_38
  wire :LRU_SET_RESET_VEC_PT_39_39
  wire :LRU_SET_RESET_VEC_PT_40_40
  wire :LRU_SET_RESET_VEC_PT_41_41
  wire :LRU_SET_RESET_VEC_PT_42_42
  wire :LRU_SET_RESET_VEC_PT_43_43
  wire :LRU_SET_RESET_VEC_PT_44_44
  wire :LRU_SET_RESET_VEC_PT_45_45
  wire :LRU_SET_RESET_VEC_PT_46_46
  wire :LRU_SET_RESET_VEC_PT_47_47
  wire :LRU_SET_RESET_VEC_PT_48_48
  wire :LRU_SET_RESET_VEC_PT_49_49
  wire :LRU_SET_RESET_VEC_PT_50_50
  wire :LRU_SET_RESET_VEC_PT_51_51
  wire :LRU_SET_RESET_VEC_PT_52_52
  wire :LRU_SET_RESET_VEC_PT_53_53
  wire :LRU_SET_RESET_VEC_PT_54_54
  wire :LRU_SET_RESET_VEC_PT_55_55
  wire :LRU_SET_RESET_VEC_PT_56_56
  wire :LRU_SET_RESET_VEC_PT_57_57
  wire :LRU_SET_RESET_VEC_PT_58_58
  wire :LRU_SET_RESET_VEC_PT_59_59
  wire :LRU_SET_RESET_VEC_PT_60_60
  wire :LRU_SET_RESET_VEC_PT_61_61
  wire :LRU_SET_RESET_VEC_PT_62_62
  wire :LRU_SET_RESET_VEC_PT_63_63
  wire :LRU_SET_RESET_VEC_PT_64_64
  wire :LRU_SET_RESET_VEC_PT_65_65
  wire :LRU_SET_RESET_VEC_PT_66_66
  wire :LRU_SET_RESET_VEC_PT_67_67
  wire :LRU_SET_RESET_VEC_PT_68_68
  wire :LRU_SET_RESET_VEC_PT_69_69
  wire :LRU_SET_RESET_VEC_PT_70_70
  wire :LRU_SET_RESET_VEC_PT_71_71
  wire :LRU_SET_RESET_VEC_PT_72_72
  wire :LRU_SET_RESET_VEC_PT_73_73
  wire :LRU_SET_RESET_VEC_PT_74_74
  wire :LRU_SET_RESET_VEC_PT_75_75
  wire :LRU_SET_RESET_VEC_PT_76_76
  wire :LRU_SET_RESET_VEC_PT_77_77
  wire :LRU_SET_RESET_VEC_PT_78_78
  wire :LRU_SET_RESET_VEC_PT_79_79
  wire :LRU_SET_RESET_VEC_PT_80_80
  wire :LRU_SET_RESET_VEC_PT_81_81
  wire :LRU_SET_RESET_VEC_PT_82_82
  wire :LRU_SET_RESET_VEC_PT_83_83
  wire :LRU_SET_RESET_VEC_PT_84_84
  wire :LRU_SET_RESET_VEC_PT_85_85
  wire :LRU_SET_RESET_VEC_PT_86_86
  wire :LRU_SET_RESET_VEC_PT_87_87
  wire :LRU_SET_RESET_VEC_PT_88_88
  wire :LRU_SET_RESET_VEC_PT_89_89
  wire :LRU_SET_RESET_VEC_PT_90_90
  wire :LRU_SET_RESET_VEC_PT_91_91
  wire :LRU_SET_RESET_VEC_PT_92_92
  wire :LRU_SET_RESET_VEC_PT_93_93
  wire :LRU_SET_RESET_VEC_PT_94_94
  wire :LRU_SET_RESET_VEC_PT_95_95
  wire :LRU_SET_RESET_VEC_PT_96_96
  wire :LRU_SET_RESET_VEC_PT_97_97
  wire :LRU_SET_RESET_VEC_PT_98_98
  wire :LRU_SET_RESET_VEC_PT_99_99
  wire :LRU_SET_RESET_VEC_PT_100_100
  wire :LRU_SET_RESET_VEC_PT_101_101
  wire :LRU_SET_RESET_VEC_PT_102_102
  wire :LRU_SET_RESET_VEC_PT_103_103
  wire :LRU_SET_RESET_VEC_PT_104_104
  wire :LRU_SET_RESET_VEC_PT_105_105
  wire :LRU_SET_RESET_VEC_PT_106_106
  wire :LRU_SET_RESET_VEC_PT_107_107
  wire :LRU_SET_RESET_VEC_PT_108_108
  wire :LRU_SET_RESET_VEC_PT_109_109
  wire :LRU_SET_RESET_VEC_PT_110_110
  wire :LRU_SET_RESET_VEC_PT_111_111
  wire :LRU_SET_RESET_VEC_PT_112_112
  wire :LRU_SET_RESET_VEC_PT_113_113
  wire :LRU_SET_RESET_VEC_PT_114_114
  wire :LRU_SET_RESET_VEC_PT_115_115
  wire :LRU_SET_RESET_VEC_PT_116_116
  wire :LRU_SET_RESET_VEC_PT_117_117
  wire :LRU_SET_RESET_VEC_PT_118_118
  wire :LRU_SET_RESET_VEC_PT_119_119
  wire :LRU_SET_RESET_VEC_PT_120_120
  wire :LRU_SET_RESET_VEC_PT_121_121
  wire :LRU_SET_RESET_VEC_PT_122_122
  wire :LRU_SET_RESET_VEC_PT_123_123
  wire :LRU_SET_RESET_VEC_PT_124_124
  wire :LRU_SET_RESET_VEC_PT_125_125
  wire :LRU_SET_RESET_VEC_PT_126_126
  wire :LRU_SET_RESET_VEC_PT_127_127
  wire :LRU_SET_RESET_VEC_PT_128_128
  wire :LRU_SET_RESET_VEC_PT_129_129
  wire :LRU_SET_RESET_VEC_PT_130_130
  wire :LRU_SET_RESET_VEC_PT_131_131
  wire :LRU_SET_RESET_VEC_PT_132_132
  wire :LRU_SET_RESET_VEC_PT_133_133
  wire :LRU_SET_RESET_VEC_PT_134_134
  wire :LRU_SET_RESET_VEC_PT_135_135
  wire :LRU_SET_RESET_VEC_PT_136_136
  wire :LRU_SET_RESET_VEC_PT_137_137
  wire :LRU_SET_RESET_VEC_PT_138_138
  wire :LRU_SET_RESET_VEC_PT_139_139
  wire :LRU_SET_RESET_VEC_PT_140_140
  wire :LRU_SET_RESET_VEC_PT_141_141
  wire :LRU_SET_RESET_VEC_PT_142_142
  wire :LRU_SET_RESET_VEC_PT_143_143
  wire :LRU_SET_RESET_VEC_PT_144_144
  wire :LRU_SET_RESET_VEC_PT_145_145
  wire :LRU_SET_RESET_VEC_PT_146_146
  wire :LRU_SET_RESET_VEC_PT_147_147
  wire :LRU_SET_RESET_VEC_PT_148_148
  wire :LRU_SET_RESET_VEC_PT_149_149
  wire :LRU_SET_RESET_VEC_PT_150_150
  wire :LRU_SET_RESET_VEC_PT_151_151
  wire :LRU_SET_RESET_VEC_PT_152_152
  wire :LRU_SET_RESET_VEC_PT_153_153
  wire :LRU_SET_RESET_VEC_PT_154_154
  wire :LRU_SET_RESET_VEC_PT_155_155
  wire :LRU_SET_RESET_VEC_PT_156_156
  wire :LRU_SET_RESET_VEC_PT_157_157
  wire :LRU_SET_RESET_VEC_PT_158_158
  wire :LRU_SET_RESET_VEC_PT_159_159
  wire :LRU_SET_RESET_VEC_PT_160_160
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
  wire :lru_reset_vec_15_15
  wire :lru_reset_vec_16_16
  wire :lru_reset_vec_17_17
  wire :lru_reset_vec_18_18
  wire :lru_reset_vec_19_19
  wire :lru_reset_vec_20_20
  wire :lru_reset_vec_21_21
  wire :lru_reset_vec_22_22
  wire :lru_reset_vec_23_23
  wire :lru_reset_vec_24_24
  wire :lru_reset_vec_25_25
  wire :lru_reset_vec_26_26
  wire :lru_reset_vec_27_27
  wire :lru_reset_vec_28_28
  wire :lru_reset_vec_29_29
  wire :lru_reset_vec_30_30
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
  wire :lru_set_vec_15_15
  wire :lru_set_vec_16_16
  wire :lru_set_vec_17_17
  wire :lru_set_vec_18_18
  wire :lru_set_vec_19_19
  wire :lru_set_vec_20_20
  wire :lru_set_vec_21_21
  wire :lru_set_vec_22_22
  wire :lru_set_vec_23_23
  wire :lru_set_vec_24_24
  wire :lru_set_vec_25_25
  wire :lru_set_vec_26_26
  wire :lru_set_vec_27_27
  wire :lru_set_vec_28_28
  wire :lru_set_vec_29_29
  wire :lru_set_vec_30_30
  wire :LRU_WAY_ENCODE_PT_0_0
  wire :LRU_WAY_ENCODE_PT_1_1
  wire :LRU_WAY_ENCODE_PT_2_2
  wire :LRU_WAY_ENCODE_PT_3_3
  wire :LRU_WAY_ENCODE_PT_4_4
  wire :LRU_WAY_ENCODE_PT_5_5
  wire :LRU_WAY_ENCODE_PT_6_6
  wire :LRU_WAY_ENCODE_PT_7_7
  wire :LRU_WAY_ENCODE_PT_8_8
  wire :LRU_WAY_ENCODE_PT_9_9
  wire :LRU_WAY_ENCODE_PT_10_10
  wire :LRU_WAY_ENCODE_PT_11_11
  wire :LRU_WAY_ENCODE_PT_12_12
  wire :LRU_WAY_ENCODE_PT_13_13
  wire :LRU_WAY_ENCODE_PT_14_14
  wire :LRU_WAY_ENCODE_PT_15_15
  wire :LRU_WAY_ENCODE_PT_16_16
  wire :LRU_WAY_ENCODE_PT_17_17
  wire :LRU_WAY_ENCODE_PT_18_18
  wire :LRU_WAY_ENCODE_PT_19_19
  wire :LRU_WAY_ENCODE_PT_20_20
  wire :LRU_WAY_ENCODE_PT_21_21
  wire :LRU_WAY_ENCODE_PT_22_22
  wire :LRU_WAY_ENCODE_PT_23_23
  wire :LRU_WAY_ENCODE_PT_24_24
  wire :LRU_WAY_ENCODE_PT_25_25
  wire :LRU_WAY_ENCODE_PT_26_26
  wire :LRU_WAY_ENCODE_PT_27_27
  wire :LRU_WAY_ENCODE_PT_28_28
  wire :LRU_WAY_ENCODE_PT_29_29
  wire :LRU_WAY_ENCODE_PT_30_30
  wire :lru_way_encode_0_0
  wire :lru_way_encode_1_1
  wire :lru_way_encode_2_2
  wire :lru_way_encode_3_3
  wire :lru_way_encode_4_4
  wire :CAM_MASK_BITS_PT_0_0
  wire :CAM_MASK_BITS_PT_1_1
  wire :CAM_MASK_BITS_PT_2_2
  wire :CAM_MASK_BITS_PT_3_3
  wire :CAM_MASK_BITS_PT_4_4
  wire :CAM_MASK_BITS_PT_5_5
  wire :CAM_MASK_BITS_PT_6_6
  wire :CAM_MASK_BITS_PT_7_7
  wire :CAM_MASK_BITS_PT_8_8
  wire :CAM_MASK_BITS_PT_9_9
  wire :CAM_MASK_BITS_PT_10_10
  wire :CAM_MASK_BITS_PT_11_11
  wire :CAM_MASK_BITS_PT_12_12
  wire :CAM_MASK_BITS_PT_13_13
  wire :CAM_MASK_BITS_PT_14_14
  wire :CAM_MASK_BITS_PT_15_15
  wire :CAM_MASK_BITS_PT_16_16
  wire :CAM_MASK_BITS_PT_17_17
  wire :CAM_MASK_BITS_PT_18_18
  wire :tlb_rel_cmpmask_0_0
  wire :tlb_rel_cmpmask_1_1
  wire :tlb_rel_cmpmask_2_2
  wire :tlb_rel_cmpmask_3_3
  wire :tlb_rel_xbitmask_0_0
  wire :tlb_rel_xbitmask_1_1
  wire :tlb_rel_xbitmask_2_2
  wire :tlb_rel_xbitmask_3_3
  wire :ex2_data_cmpmask_0_0
  wire :ex2_data_cmpmask_1_1
  wire :ex2_data_cmpmask_2_2
  wire :ex2_data_cmpmask_3_3
  wire :ex2_data_xbitmask_0_0
  wire :ex2_data_xbitmask_1_1
  wire :ex2_data_xbitmask_2_2
  wire :ex2_data_xbitmask_3_3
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
  wire :cam_entry_le_wr_0_0
  wire :cam_entry_le_wr_1_1
  wire :cam_entry_le_wr_2_2
  wire :cam_entry_le_wr_3_3
  wire :cam_entry_le_wr_4_4
  wire :cam_entry_le_wr_5_5
  wire :cam_entry_le_wr_6_6
  wire :cam_entry_le_wr_7_7
  wire :cam_entry_le_wr_8_8
  wire :cam_entry_le_wr_9_9
  wire :cam_entry_le_wr_10_10
  wire :cam_entry_le_wr_11_11
  wire :cam_entry_le_wr_12_12
  wire :cam_entry_le_wr_13_13
  wire :cam_entry_le_wr_14_14
  wire :cam_entry_le_wr_15_15
  wire :cam_entry_le_wr_16_16
  wire :cam_entry_le_wr_17_17
  wire :cam_entry_le_wr_18_18
  wire :cam_entry_le_wr_19_19
  wire :cam_entry_le_wr_20_20
  wire :cam_entry_le_wr_21_21
  wire :cam_entry_le_wr_22_22
  wire :cam_entry_le_wr_23_23
  wire :cam_entry_le_wr_24_24
  wire :cam_entry_le_wr_25_25
  wire :cam_entry_le_wr_26_26
  wire :cam_entry_le_wr_27_27
  wire :cam_entry_le_wr_28_28
  wire :cam_entry_le_wr_29_29
  wire :cam_entry_le_wr_30_30
  wire :cam_entry_le_wr_31_31
  wire :cam_entry_le_0_0
  wire :cam_entry_le_1_1
  wire :cam_entry_le_2_2
  wire :cam_entry_le_3_3
  wire :cam_entry_le_4_4
  wire :cam_entry_le_5_5
  wire :cam_entry_le_6_6
  wire :cam_entry_le_7_7
  wire :cam_entry_le_8_8
  wire :cam_entry_le_9_9
  wire :cam_entry_le_10_10
  wire :cam_entry_le_11_11
  wire :cam_entry_le_12_12
  wire :cam_entry_le_13_13
  wire :cam_entry_le_14_14
  wire :cam_entry_le_15_15
  wire :cam_entry_le_16_16
  wire :cam_entry_le_17_17
  wire :cam_entry_le_18_18
  wire :cam_entry_le_19_19
  wire :cam_entry_le_20_20
  wire :cam_entry_le_21_21
  wire :cam_entry_le_22_22
  wire :cam_entry_le_23_23
  wire :cam_entry_le_24_24
  wire :cam_entry_le_25_25
  wire :cam_entry_le_26_26
  wire :cam_entry_le_27_27
  wire :cam_entry_le_28_28
  wire :cam_entry_le_29_29
  wire :cam_entry_le_30_30
  wire :cam_entry_le_31_31
  wire :cam_entry_le_d_0_0
  wire :cam_entry_le_d_1_1
  wire :cam_entry_le_d_2_2
  wire :cam_entry_le_d_3_3
  wire :cam_entry_le_d_4_4
  wire :cam_entry_le_d_5_5
  wire :cam_entry_le_d_6_6
  wire :cam_entry_le_d_7_7
  wire :cam_entry_le_d_8_8
  wire :cam_entry_le_d_9_9
  wire :cam_entry_le_d_10_10
  wire :cam_entry_le_d_11_11
  wire :cam_entry_le_d_12_12
  wire :cam_entry_le_d_13_13
  wire :cam_entry_le_d_14_14
  wire :cam_entry_le_d_15_15
  wire :cam_entry_le_d_16_16
  wire :cam_entry_le_d_17_17
  wire :cam_entry_le_d_18_18
  wire :cam_entry_le_d_19_19
  wire :cam_entry_le_d_20_20
  wire :cam_entry_le_d_21_21
  wire :cam_entry_le_d_22_22
  wire :cam_entry_le_d_23_23
  wire :cam_entry_le_d_24_24
  wire :cam_entry_le_d_25_25
  wire :cam_entry_le_d_26_26
  wire :cam_entry_le_d_27_27
  wire :cam_entry_le_d_28_28
  wire :cam_entry_le_d_29_29
  wire :cam_entry_le_d_30_30
  wire :cam_entry_le_d_31_31
  wire :epsc_wr_d_0_0
  wire :epsc_wr_d_1_1
  wire :eplc_wr_d_0_0
  wire :eplc_wr_d_1_1
  wire :class_enable_0_0
  wire :class_enable_1_1
  wire :class_enable_2_2
  wire :comp_extclass_0_0
  wire :extclass_enable_0_0
  wire :extclass_enable_1_1
  wire :comp_thdid_0_0
  wire :comp_thdid_1_1
  wire :comp_thdid_2_2
  wire :comp_thdid_3_3
  wire :thdid_enable_0_0
  wire :thdid_enable_1_1
  wire :bypass_attr_np1_10_6, width: 5
  wire :bypass_attr_np1_14_11, width: 4
  wire :ex4_cmp_data_calc_par_0_0
  wire :ex4_cmp_data_calc_par_1_1
  wire :ex4_cmp_data_calc_par_2_2
  wire :ex4_cmp_data_calc_par_3_3
  wire :ex4_cmp_data_calc_par_4_4
  wire :ex4_cmp_data_calc_par_5_5
  wire :ex4_cmp_data_calc_par_6_6
  wire :ex4_cmp_data_calc_par_7_7
  wire :ex4_cmp_data_calc_par_8_8
  wire :ex4_cmp_data_calc_par_9_9
  wire :ex4_cmp_data_calc_par_10_10
  wire :ex4_cmp_data_calc_par_11_11
  wire :ex4_cmp_data_calc_par_12_12
  wire :ex4_cmp_data_calc_par_13_13
  wire :ex4_cmp_data_calc_par_14_14
  wire :ex4_cmp_data_calc_par_15_15
  wire :ex4_cmp_data_calc_par_16_16
  wire :ex4_cmp_data_calc_par_17_17
  wire :eratm_wrt_ptr_0_0
  wire :eratm_wrt_ptr_1_1
  wire :eratm_wrt_ptr_2_2
  wire :eratm_wrt_ptr_3_3
  wire :eratm_tlb_rel_val_0_0
  wire :eratm_tlb_rel_val_1_1
  wire :eratm_tlb_rel_val_2_2
  wire :eratm_tlb_rel_val_3_3
  wire :eratm_entry_nxt_state_2_0, width: 3
  wire :eratm_entry_nxt_state_5_3, width: 3
  wire :eratm_entry_nxt_state_8_6, width: 3
  wire :eratm_entry_nxt_state_11_9, width: 3
  wire :eratm_entry_nonspec_val_d_0_0
  wire :eratm_entry_nonspec_val_d_1_1
  wire :eratm_entry_nonspec_val_d_2_2
  wire :eratm_entry_nonspec_val_d_3_3
  wire :eratm_entry_clr_hold_0_0
  wire :eratm_entry_clr_hold_1_1
  wire :eratm_entry_clr_hold_2_2
  wire :eratm_entry_clr_hold_3_3
  wire :eratm_entry_state_d_2_0, width: 3
  wire :eratm_entry_state_d_5_3, width: 3
  wire :eratm_entry_state_d_8_6, width: 3
  wire :eratm_entry_state_d_11_9, width: 3
  wire :eratm_entry_available_0_0
  wire :eratm_entry_available_1_1
  wire :eratm_entry_available_2_2
  wire :eratm_entry_available_3_3
  wire :eratm_entry_cpl_0_0
  wire :eratm_entry_cpl_1_1
  wire :eratm_entry_cpl_2_2
  wire :eratm_entry_cpl_3_3
  wire :eratm_entry_itag_d_6_0, width: 7
  wire :eratm_entry_itag_d_13_7, width: 7
  wire :eratm_entry_itag_d_20_14, width: 7
  wire :eratm_entry_itag_d_27_21, width: 7
  wire :eratm_entry_tid_d_0_0
  wire :eratm_entry_tid_d_1_1
  wire :eratm_entry_tid_d_2_2
  wire :eratm_entry_tid_d_3_3
  wire :eratm_entry_epn_d_51_0, width: 52
  wire :eratm_entry_epn_d_103_52, width: 52
  wire :eratm_entry_epn_d_155_104, width: 52
  wire :eratm_entry_epn_d_207_156, width: 52
  wire :eratm_entry_mkill_0_0
  wire :eratm_entry_mkill_1_1
  wire :eratm_entry_mkill_2_2
  wire :eratm_entry_mkill_3_3
  wire :eratm_entry_kill_0_0
  wire :eratm_entry_kill_1_1
  wire :eratm_entry_kill_2_2
  wire :eratm_entry_kill_3_3
  wire :eratm_entry_mkill_d_0_0
  wire :eratm_entry_mkill_d_1_1
  wire :eratm_entry_mkill_d_2_2
  wire :eratm_entry_mkill_d_3_3
  wire :eratm_entry_tid_inuse_0_0
  wire :eratm_entry_tid_inuse_1_1
  wire :eratm_entry_tid_inuse_2_2
  wire :eratm_entry_tid_inuse_3_3
  wire :eratm_entry_inuse_0_0
  wire :eratm_entry_inuse_1_1
  wire :eratm_entry_inuse_2_2
  wire :eratm_entry_inuse_3_3
  wire :eratm_entry_relPend_0_0
  wire :eratm_entry_relPend_1_1
  wire :eratm_entry_relPend_2_2
  wire :eratm_entry_relPend_3_3
  wire :ex3_eratm_epn_hit_0_0
  wire :ex3_eratm_epn_hit_1_1
  wire :ex3_eratm_epn_hit_2_2
  wire :ex3_eratm_epn_hit_3_3
  wire :ex3_eratm_epn_hit_restart_0_0
  wire :ex3_eratm_epn_hit_restart_1_1
  wire :ex3_eratm_epn_hit_restart_2_2
  wire :ex3_eratm_epn_hit_restart_3_3
  wire :ex2_eratm_itag_hit_0_0
  wire :ex2_eratm_itag_hit_1_1
  wire :ex2_eratm_itag_hit_2_2
  wire :ex2_eratm_itag_hit_3_3
  wire :ex3_eratm_itag_hit_d_0_0
  wire :ex3_eratm_itag_hit_d_1_1
  wire :ex3_eratm_itag_hit_d_2_2
  wire :ex3_eratm_itag_hit_d_3_3
  wire :ex3_eratm_itag_hit_0_0
  wire :ex3_eratm_itag_hit_1_1
  wire :ex3_eratm_itag_hit_2_2
  wire :ex3_eratm_itag_hit_3_3
  wire :ex3_eratm_itag_hit_restart_0_0
  wire :ex3_eratm_itag_hit_restart_1_1
  wire :ex3_eratm_itag_hit_restart_2_2
  wire :ex3_eratm_itag_hit_restart_3_3
  wire :ex3_eratm_itag_hit_setHold_0_0
  wire :ex3_eratm_itag_hit_setHold_1_1
  wire :ex3_eratm_itag_hit_setHold_2_2
  wire :ex3_eratm_itag_hit_setHold_3_3
  wire :ex3_eratm_hit_report_0_0
  wire :ex3_eratm_hit_report_1_1
  wire :ex3_eratm_hit_report_2_2
  wire :ex3_eratm_hit_report_3_3
  wire :ex3_eratm_hit_restart_0_0
  wire :ex3_eratm_hit_restart_1_1
  wire :ex3_eratm_hit_restart_2_2
  wire :ex3_eratm_hit_restart_3_3
  wire :ex3_eratm_hit_setHold_0_0
  wire :ex3_eratm_hit_setHold_1_1
  wire :ex3_eratm_hit_setHold_2_2
  wire :ex3_eratm_hit_setHold_3_3
  wire :mm_int_rpt_tlbmiss_val_0_0
  wire :mm_int_rpt_tlbmiss_val_1_1
  wire :mm_int_rpt_tlbmiss_val_2_2
  wire :mm_int_rpt_tlbmiss_val_3_3
  wire :eratm_entry_tlbmiss_d_0_0
  wire :eratm_entry_tlbmiss_d_1_1
  wire :eratm_entry_tlbmiss_d_2_2
  wire :eratm_entry_tlbmiss_d_3_3
  wire :mm_int_rpt_tlbinelig_val_0_0
  wire :mm_int_rpt_tlbinelig_val_1_1
  wire :mm_int_rpt_tlbinelig_val_2_2
  wire :mm_int_rpt_tlbinelig_val_3_3
  wire :eratm_entry_tlbinelig_d_0_0
  wire :eratm_entry_tlbinelig_d_1_1
  wire :eratm_entry_tlbinelig_d_2_2
  wire :eratm_entry_tlbinelig_d_3_3
  wire :mm_int_rpt_ptfault_val_0_0
  wire :mm_int_rpt_ptfault_val_1_1
  wire :mm_int_rpt_ptfault_val_2_2
  wire :mm_int_rpt_ptfault_val_3_3
  wire :eratm_entry_ptfault_d_0_0
  wire :eratm_entry_ptfault_d_1_1
  wire :eratm_entry_ptfault_d_2_2
  wire :eratm_entry_ptfault_d_3_3
  wire :mm_int_rpt_lratmiss_val_0_0
  wire :mm_int_rpt_lratmiss_val_1_1
  wire :mm_int_rpt_lratmiss_val_2_2
  wire :mm_int_rpt_lratmiss_val_3_3
  wire :eratm_entry_lratmiss_d_0_0
  wire :eratm_entry_lratmiss_d_1_1
  wire :eratm_entry_lratmiss_d_2_2
  wire :eratm_entry_lratmiss_d_3_3
  wire :mm_int_rpt_tlb_multihit_val_0_0
  wire :mm_int_rpt_tlb_multihit_val_1_1
  wire :mm_int_rpt_tlb_multihit_val_2_2
  wire :mm_int_rpt_tlb_multihit_val_3_3
  wire :eratm_entry_tlb_multihit_d_0_0
  wire :eratm_entry_tlb_multihit_d_1_1
  wire :eratm_entry_tlb_multihit_d_2_2
  wire :eratm_entry_tlb_multihit_d_3_3
  wire :mm_int_rpt_tlb_par_err_val_0_0
  wire :mm_int_rpt_tlb_par_err_val_1_1
  wire :mm_int_rpt_tlb_par_err_val_2_2
  wire :mm_int_rpt_tlb_par_err_val_3_3
  wire :eratm_entry_tlb_par_err_d_0_0
  wire :eratm_entry_tlb_par_err_d_1_1
  wire :eratm_entry_tlb_par_err_d_2_2
  wire :eratm_entry_tlb_par_err_d_3_3
  wire :mm_int_rpt_lru_par_err_val_0_0
  wire :mm_int_rpt_lru_par_err_val_1_1
  wire :mm_int_rpt_lru_par_err_val_2_2
  wire :mm_int_rpt_lru_par_err_val_3_3
  wire :eratm_entry_lru_par_err_d_0_0
  wire :eratm_entry_lru_par_err_d_1_1
  wire :eratm_entry_lru_par_err_d_2_2
  wire :eratm_entry_lru_par_err_d_3_3
  wire :eratm_entry_int_det_0_0
  wire :eratm_entry_int_det_1_1
  wire :eratm_entry_int_det_2_2
  wire :eratm_entry_int_det_3_3
  wire :ex4_rpn_d_3_0, width: 4
  wire :ex4_rpn_d_7_4, width: 4
  wire :ex4_rpn_d_11_8, width: 4
  wire :ex4_rpn_d_17_12, width: 6
  wire :ex4_rpn_d_29_18, width: 12
  wire :ex3_debug_d_0_0
  wire :ex3_debug_d_1_1
  wire :ex3_debug_d_2_2
  wire :ex3_debug_d_3_3
  wire :ex3_debug_d_4_4
  wire :ex3_debug_d_5_5
  wire :ex3_debug_d_6_6
  wire :ex3_debug_d_7_7
  wire :lru_debug_d_36_36
  wire :lru_debug_d_37_37
  wire :lru_debug_d_38_38
  wire :lru_debug_d_39_39
  wire :lru_debug_d_40_40
  wire :derat_xu_debug_group0_0_0
  wire :derat_xu_debug_group0_1_1
  wire :derat_xu_debug_group0_2_2
  wire :derat_xu_debug_group1_0_0
  wire :derat_xu_debug_group1_1_1
  wire :derat_xu_debug_group1_2_2
  wire :derat_xu_debug_group1_3_3
  wire :derat_xu_debug_group1_4_4
  wire :derat_xu_debug_group1_5_5
  wire :derat_xu_debug_group1_6_6
  wire :derat_xu_debug_group1_7_7
  wire :derat_xu_debug_group1_8_8
  wire :derat_xu_debug_group1_9_9
  wire :derat_xu_debug_group1_10_10
  wire :derat_xu_debug_group1_11_11
  wire :derat_xu_debug_group1_12_12
  wire :derat_xu_debug_group1_17_13, width: 5
  wire :derat_xu_debug_group1_18_18
  wire :derat_xu_debug_group2_0_0
  wire :derat_xu_debug_group2_1_1
  wire :derat_xu_debug_group2_2_2
  wire :derat_xu_debug_group2_13_9, width: 5
  wire :derat_xu_debug_group3_4_0, width: 5
  wire :derat_xu_debug_group3_35_5, width: 31
  wire :derat_xu_debug_group3_77_73, width: 5
  wire :derat_xu_debug_group3_78_78
  wire :derat_xu_debug_group3_83_79, width: 5
  wire :derat_xu_debug_group3_84_84
  wire :derat_xu_debug_group3_85_85
  wire :derat_xu_debug_group3_86_86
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
  wire :unused_dc_12_12
  wire :unused_dc_14_14
  wire :unused_dc_15_15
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
  wire :unused_dc_30_30
  wire :unused_dc_31_31
  wire :unused_dc_32_32
  wire :unused_dc_37_37
  wire :unused_dc_38_38
  wire :unused_dc_39_39
  wire :ac_func_scan_out_0_0

  instance :derat_cam, TriCam32x1431r1w1c
  port :gnd => [:derat_cam, :gnd]
  port :vdd => [:derat_cam, :vdd]
  port :vcs => [:derat_cam, :vcs]
  port :clk => [:derat_cam, :clk]
  port :rst => [:derat_cam, :rst]
  port :pc_xu_ccflush_dc => [:derat_cam, :tc_ccflush_dc]
  port :tc_scan_dis_dc_b => [:derat_cam, :tc_scan_dis_dc_b]
  port :tc_scan_diag_dc => [:derat_cam, :tc_scan_diag_dc]
  port :tc_lbist_en_dc => [:derat_cam, :tc_lbist_en_dc]
  port :an_ac_atpg_en_dc => [:derat_cam, :an_ac_atpg_en_dc]
  port :cam_d_mode_dc => [:derat_cam, :lcb_d_mode_dc]
  port :cam_clkoff_dc_b => [:derat_cam, :lcb_clkoff_dc_b]
  port :cam_act_dis_dc => [:derat_cam, :lcb_act_dis_dc]
  port :derat_cam_lcb_mpw1_dc_b => [:derat_cam, :lcb_mpw1_dc_b]
  port :cam_mpw2_dc_b => [:derat_cam, :lcb_mpw2_dc_b]
  port :derat_cam_lcb_delay_lclkr_dc => [:derat_cam, :lcb_delay_lclkr_dc]
  port :pc_sg_2 => [:derat_cam, :pc_sg_2]
  port :pc_func_slp_sl_thold_2 => [:derat_cam, :pc_func_slp_sl_thold_2]
  port :pc_func_slp_nsl_thold_2 => [:derat_cam, :pc_func_slp_nsl_thold_2]
  port :pc_regf_slp_sl_thold_2 => [:derat_cam, :pc_regf_slp_sl_thold_2]
  port :pc_time_sl_thold_2 => [:derat_cam, :pc_time_sl_thold_2]
  port :pc_fce_2 => [:derat_cam, :pc_fce_2]
  port :func_si_cam_int => [:derat_cam, :func_scan_in]
  port [:derat_cam, :func_scan_out] => :func_so_cam_int
  port :regf_scan_in => [:derat_cam, :regfile_scan_in]
  port [:derat_cam, :regfile_scan_out] => :regf_scan_out
  port :time_scan_in => [:derat_cam, :time_scan_in]
  port [:derat_cam, :time_scan_out] => :time_scan_out
  port :rd_val => [:derat_cam, :rd_val]
  port :tiup => [:derat_cam, :rd_val_late]
  port :rw_entry => [:derat_cam, :rw_entry]
  port :wr_array_data => [:derat_cam, :wr_array_data]
  port :wr_cam_data => [:derat_cam, :wr_cam_data]
  port :wr_array_val => [:derat_cam, :wr_array_val]
  port :wr_cam_val => [:derat_cam, :wr_cam_val]
  port :wr_val_early => [:derat_cam, :wr_val_early]
  port :comp_request => [:derat_cam, :comp_request]
  port :comp_addr => [:derat_cam, :comp_addr]
  port :addr_enable => [:derat_cam, :addr_enable]
  port :comp_pgsize => [:derat_cam, :comp_pgsize]
  port :pgsize_enable => [:derat_cam, :pgsize_enable]
  port :comp_class => [:derat_cam, :comp_class]
  port :class_enable => [:derat_cam, :class_enable]
  port :comp_extclass => [:derat_cam, :comp_extclass]
  port :extclass_enable => [:derat_cam, :extclass_enable]
  port :comp_state => [:derat_cam, :comp_state]
  port :state_enable => [:derat_cam, :state_enable]
  port :comp_thdid => [:derat_cam, :comp_thdid]
  port :thdid_enable => [:derat_cam, :thdid_enable]
  port :comp_pid => [:derat_cam, :comp_pid]
  port :pid_enable => [:derat_cam, :pid_enable]
  port :comp_invalidate => [:derat_cam, :comp_invalidate]
  port :flash_invalidate => [:derat_cam, :flash_invalidate]
  port [:derat_cam, :array_cmp_data] => :array_cmp_data
  port [:derat_cam, :rd_array_data] => :rd_array_data
  port [:derat_cam, :cam_cmp_data] => :cam_cmp_data
  port [:derat_cam, :cam_hit] => :cam_hit
  port [:derat_cam, :cam_hit_entry] => :cam_hit_entry
  port [:derat_cam, :entry_match] => :entry_match
  port [:derat_cam, :entry_valid] => :entry_valid
  port [:derat_cam, :rd_cam_data] => :rd_cam_data
  port :bypass_mux_enab_np1 => [:derat_cam, :bypass_mux_enab_np1]
  port :bypass_attr_np1 => [:derat_cam, :bypass_attr_np1]
  port [:derat_cam, :attr_np2] => :attr_np2
  port [:derat_cam, :rpn_np2] => :rpn_np2

  instance :spr_msr_hv_latch, TriRlmregP29
  port :vdd => [:spr_msr_hv_latch, :vd]
  port :gnd => [:spr_msr_hv_latch, :gd]
  port :clk => [:spr_msr_hv_latch, :clk]
  port :rst => [:spr_msr_hv_latch, :rst]
  port :tiup => [:spr_msr_hv_latch, :act]
  port :pc_func_slp_sl_force => [:spr_msr_hv_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_msr_hv_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_msr_hv_latch, :d_mode]
  port :pc_sg_0 => [:spr_msr_hv_latch, :sg]
  port :spr_msr_hv_latch_delay_lclkr => [:spr_msr_hv_latch, :delay_lclkr]
  port :spr_msr_hv_latch_mpw1_b => [:spr_msr_hv_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_msr_hv_latch, :mpw2_b]
  port :spr_msr_hv_latch_scin => [:spr_msr_hv_latch, :scin]
  port :spr_msr_hv_d => [:spr_msr_hv_latch, :din]
  port [:spr_msr_hv_latch, :scout] => :spr_msr_hv_latch_scout
  port [:spr_msr_hv_latch, :dout] => :spr_msr_hv_q

  instance :spr_msr_pr_latch, TriRlmregP29
  port :vdd => [:spr_msr_pr_latch, :vd]
  port :gnd => [:spr_msr_pr_latch, :gd]
  port :clk => [:spr_msr_pr_latch, :clk]
  port :rst => [:spr_msr_pr_latch, :rst]
  port :tiup => [:spr_msr_pr_latch, :act]
  port :pc_func_slp_sl_force => [:spr_msr_pr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_msr_pr_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_msr_pr_latch, :d_mode]
  port :pc_sg_0 => [:spr_msr_pr_latch, :sg]
  port :spr_msr_pr_latch_delay_lclkr => [:spr_msr_pr_latch, :delay_lclkr]
  port :spr_msr_pr_latch_mpw1_b => [:spr_msr_pr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_msr_pr_latch, :mpw2_b]
  port :spr_msr_pr_latch_scin => [:spr_msr_pr_latch, :scin]
  port :spr_msr_pr_d => [:spr_msr_pr_latch, :din]
  port [:spr_msr_pr_latch, :scout] => :spr_msr_pr_latch_scout
  port [:spr_msr_pr_latch, :dout] => :spr_msr_pr_q

  instance :spr_msr_ds_latch, TriRlmregP29
  port :vdd => [:spr_msr_ds_latch, :vd]
  port :gnd => [:spr_msr_ds_latch, :gd]
  port :clk => [:spr_msr_ds_latch, :clk]
  port :rst => [:spr_msr_ds_latch, :rst]
  port :tiup => [:spr_msr_ds_latch, :act]
  port :pc_func_slp_sl_force => [:spr_msr_ds_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_msr_ds_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_msr_ds_latch, :d_mode]
  port :pc_sg_0 => [:spr_msr_ds_latch, :sg]
  port :spr_msr_ds_latch_delay_lclkr => [:spr_msr_ds_latch, :delay_lclkr]
  port :spr_msr_ds_latch_mpw1_b => [:spr_msr_ds_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_msr_ds_latch, :mpw2_b]
  port :spr_msr_ds_latch_scin => [:spr_msr_ds_latch, :scin]
  port :spr_msr_ds_d => [:spr_msr_ds_latch, :din]
  port [:spr_msr_ds_latch, :scout] => :spr_msr_ds_latch_scout
  port [:spr_msr_ds_latch, :dout] => :spr_msr_ds_q

  instance :spr_msr_cm_latch, TriRlmregP29
  port :vdd => [:spr_msr_cm_latch, :vd]
  port :gnd => [:spr_msr_cm_latch, :gd]
  port :clk => [:spr_msr_cm_latch, :clk]
  port :rst => [:spr_msr_cm_latch, :rst]
  port :tiup => [:spr_msr_cm_latch, :act]
  port :pc_func_slp_sl_force => [:spr_msr_cm_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_msr_cm_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_msr_cm_latch, :d_mode]
  port :pc_sg_0 => [:spr_msr_cm_latch, :sg]
  port :spr_msr_cm_latch_delay_lclkr => [:spr_msr_cm_latch, :delay_lclkr]
  port :spr_msr_cm_latch_mpw1_b => [:spr_msr_cm_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_msr_cm_latch, :mpw2_b]
  port :spr_msr_cm_latch_scin => [:spr_msr_cm_latch, :scin]
  port :spr_msr_cm_d => [:spr_msr_cm_latch, :din]
  port [:spr_msr_cm_latch, :scout] => :spr_msr_cm_latch_scout
  port [:spr_msr_cm_latch, :dout] => :spr_msr_cm_q

  instance :spr_ccr2_notlb_latch, TriRlmlatchP
  port :vdd => [:spr_ccr2_notlb_latch, :vd]
  port :gnd => [:spr_ccr2_notlb_latch, :gd]
  port :clk => [:spr_ccr2_notlb_latch, :clk]
  port :rst => [:spr_ccr2_notlb_latch, :rst]
  port :tiup => [:spr_ccr2_notlb_latch, :act]
  port :pc_func_slp_sl_force => [:spr_ccr2_notlb_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spr_ccr2_notlb_latch, :thold_b]
  port :lcb_d_mode_dc => [:spr_ccr2_notlb_latch, :d_mode]
  port :pc_sg_0 => [:spr_ccr2_notlb_latch, :sg]
  port :spr_ccr2_notlb_latch_delay_lclkr => [:spr_ccr2_notlb_latch, :delay_lclkr]
  port :spr_ccr2_notlb_latch_mpw1_b => [:spr_ccr2_notlb_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spr_ccr2_notlb_latch, :mpw2_b]
  port :spr_ccr2_notlb_latch_scin => [:spr_ccr2_notlb_latch, :scin]
  port :spr_ccr2_notlb_d => [:spr_ccr2_notlb_latch, :din]
  port [:spr_ccr2_notlb_latch, :scout] => :spr_ccr2_notlb_latch_scout
  port [:spr_ccr2_notlb_latch, :dout] => :spr_ccr2_notlb_q

  instance :mchk_flash_inv_latch, TriRlmregP14
  port :vdd => [:mchk_flash_inv_latch, :vd]
  port :gnd => [:mchk_flash_inv_latch, :gd]
  port :clk => [:mchk_flash_inv_latch, :clk]
  port :rst => [:mchk_flash_inv_latch, :rst]
  port :mchk_flash_inv_act => [:mchk_flash_inv_latch, :act]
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
  port :xu_lq_spr_xucr4_mmu_mchk => [:xucr4_mmu_mchk_latch, :din]
  port [:xucr4_mmu_mchk_latch, :scout] => :xucr4_mmu_mchk_latch_scout
  port [:xucr4_mmu_mchk_latch, :dout] => :xucr4_mmu_mchk_q

  instance :cp_next_val_latch, TriRlmregP29
  port :vdd => [:cp_next_val_latch, :vd]
  port :gnd => [:cp_next_val_latch, :gd]
  port :clk => [:cp_next_val_latch, :clk]
  port :rst => [:cp_next_val_latch, :rst]
  port :tiup => [:cp_next_val_latch, :act]
  port :pc_func_slp_sl_force => [:cp_next_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cp_next_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:cp_next_val_latch, :d_mode]
  port :pc_sg_0 => [:cp_next_val_latch, :sg]
  port :cp_next_val_latch_delay_lclkr => [:cp_next_val_latch, :delay_lclkr]
  port :cp_next_val_latch_mpw1_b => [:cp_next_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cp_next_val_latch, :mpw2_b]
  port :cp_next_val_latch_scin => [:cp_next_val_latch, :scin]
  port :cp_next_val_d => [:cp_next_val_latch, :din]
  port [:cp_next_val_latch, :scout] => :cp_next_val_latch_scout
  port [:cp_next_val_latch, :dout] => :cp_next_val_q

  instance :cp_next_itag_0_cp_next_itag_latch, TriRlmregP31
  port :vdd => [:cp_next_itag_0_cp_next_itag_latch, :vd]
  port :gnd => [:cp_next_itag_0_cp_next_itag_latch, :gd]
  port :clk => [:cp_next_itag_0_cp_next_itag_latch, :clk]
  port :rst => [:cp_next_itag_0_cp_next_itag_latch, :rst]
  port :tiup => [:cp_next_itag_0_cp_next_itag_latch, :act]
  port :pc_func_slp_sl_force => [:cp_next_itag_0_cp_next_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cp_next_itag_0_cp_next_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:cp_next_itag_0_cp_next_itag_latch, :d_mode]
  port :pc_sg_0 => [:cp_next_itag_0_cp_next_itag_latch, :sg]
  port :cp_next_itag_0_cp_next_itag_latch_delay_lclkr => [:cp_next_itag_0_cp_next_itag_latch, :delay_lclkr]
  port :cp_next_itag_0_cp_next_itag_latch_mpw1_b => [:cp_next_itag_0_cp_next_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cp_next_itag_0_cp_next_itag_latch, :mpw2_b]
  port :cp_next_itag_0_cp_next_itag_latch_scin => [:cp_next_itag_0_cp_next_itag_latch, :scin]
  port :iu_lq_cp_next_itag => [:cp_next_itag_0_cp_next_itag_latch, :din]
  port [:cp_next_itag_0_cp_next_itag_latch, :scout] => :cp_next_itag_0_cp_next_itag_latch_scout
  port [:cp_next_itag_0_cp_next_itag_latch, :dout] => :cp_next_itag_0_cp_next_itag_latch_dout

  instance :rpn_holdreg_0_rpn_holdreg_latch, TriRlmregP
  port :vdd => [:rpn_holdreg_0_rpn_holdreg_latch, :vd]
  port :gnd => [:rpn_holdreg_0_rpn_holdreg_latch, :gd]
  port :clk => [:rpn_holdreg_0_rpn_holdreg_latch, :clk]
  port :rst => [:rpn_holdreg_0_rpn_holdreg_latch, :rst]
  port :tiup => [:rpn_holdreg_0_rpn_holdreg_latch, :act]
  port :pc_func_slp_sl_force => [:rpn_holdreg_0_rpn_holdreg_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rpn_holdreg_0_rpn_holdreg_latch, :thold_b]
  port :lcb_d_mode_dc => [:rpn_holdreg_0_rpn_holdreg_latch, :d_mode]
  port :pc_sg_0 => [:rpn_holdreg_0_rpn_holdreg_latch, :sg]
  port :rpn_holdreg_0_rpn_holdreg_latch_delay_lclkr => [:rpn_holdreg_0_rpn_holdreg_latch, :delay_lclkr]
  port :rpn_holdreg_0_rpn_holdreg_latch_mpw1_b => [:rpn_holdreg_0_rpn_holdreg_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rpn_holdreg_0_rpn_holdreg_latch, :mpw2_b]
  port :rpn_holdreg_0_rpn_holdreg_latch_scin => [:rpn_holdreg_0_rpn_holdreg_latch, :scin]
  port :rpn_holdreg_d => [:rpn_holdreg_0_rpn_holdreg_latch, :din]
  port [:rpn_holdreg_0_rpn_holdreg_latch, :scout] => :rpn_holdreg_0_rpn_holdreg_latch_scout
  port [:rpn_holdreg_0_rpn_holdreg_latch, :dout] => :rpn_holdreg_0_rpn_holdreg_latch_dout

  instance :ex2_byte_rev_latch, TriRlmlatchP
  port :vdd => [:ex2_byte_rev_latch, :vd]
  port :gnd => [:ex2_byte_rev_latch, :gd]
  port :clk => [:ex2_byte_rev_latch, :clk]
  port :rst => [:ex2_byte_rev_latch, :rst]
  port :tiup => [:ex2_byte_rev_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_byte_rev_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_byte_rev_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_byte_rev_latch, :d_mode]
  port :pc_sg_0 => [:ex2_byte_rev_latch, :sg]
  port :ex2_byte_rev_latch_delay_lclkr => [:ex2_byte_rev_latch, :delay_lclkr]
  port :ex2_byte_rev_latch_mpw1_b => [:ex2_byte_rev_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_byte_rev_latch, :mpw2_b]
  port :ex2_byte_rev_latch_scin => [:ex2_byte_rev_latch, :scin]
  port :ex2_byte_rev_d => [:ex2_byte_rev_latch, :din]
  port [:ex2_byte_rev_latch, :scout] => :ex2_byte_rev_latch_scout
  port [:ex2_byte_rev_latch, :dout] => :ex2_byte_rev_q

  instance :ex3_byte_rev_latch, TriRlmlatchP
  port :vdd => [:ex3_byte_rev_latch, :vd]
  port :gnd => [:ex3_byte_rev_latch, :gd]
  port :clk => [:ex3_byte_rev_latch, :clk]
  port :rst => [:ex3_byte_rev_latch, :rst]
  port :tiup => [:ex3_byte_rev_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_byte_rev_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_byte_rev_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_byte_rev_latch, :d_mode]
  port :pc_sg_0 => [:ex3_byte_rev_latch, :sg]
  port :ex3_byte_rev_latch_delay_lclkr => [:ex3_byte_rev_latch, :delay_lclkr]
  port :ex3_byte_rev_latch_mpw1_b => [:ex3_byte_rev_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_byte_rev_latch, :mpw2_b]
  port :ex3_byte_rev_latch_scin => [:ex3_byte_rev_latch, :scin]
  port :ex3_byte_rev_d => [:ex3_byte_rev_latch, :din]
  port [:ex3_byte_rev_latch, :scout] => :ex3_byte_rev_latch_scout
  port [:ex3_byte_rev_latch, :dout] => :ex3_byte_rev_q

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

  instance :ex1_ttype_latch, TriRlmregP13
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

  instance :ex2_pfetch_val_latch, TriRlmregP29
  port :vdd => [:ex2_pfetch_val_latch, :vd]
  port :gnd => [:ex2_pfetch_val_latch, :gd]
  port :clk => [:ex2_pfetch_val_latch, :clk]
  port :rst => [:ex2_pfetch_val_latch, :rst]
  port :tiup => [:ex2_pfetch_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_pfetch_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_pfetch_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_pfetch_val_latch, :d_mode]
  port :pc_sg_0 => [:ex2_pfetch_val_latch, :sg]
  port :ex2_pfetch_val_latch_delay_lclkr => [:ex2_pfetch_val_latch, :delay_lclkr]
  port :ex2_pfetch_val_latch_mpw1_b => [:ex2_pfetch_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_pfetch_val_latch, :mpw2_b]
  port :ex2_pfetch_val_latch_scin => [:ex2_pfetch_val_latch, :scin]
  port :ex2_pfetch_val_d => [:ex2_pfetch_val_latch, :din]
  port [:ex2_pfetch_val_latch, :scout] => :ex2_pfetch_val_latch_scout
  port [:ex2_pfetch_val_latch, :dout] => :ex2_pfetch_val_latch_dout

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
  port [:ex2_itag_latch, :dout] => :ex2_itag_latch_dout

  instance :ex2_ttype_latch, TriRlmregP32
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
  port [:ex2_ttype_latch, :dout] => :ex2_ttype_q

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

  instance :ex2_rs_is_latch, TriRlmregP17
  port :vdd => [:ex2_rs_is_latch, :vd]
  port :gnd => [:ex2_rs_is_latch, :gd]
  port :clk => [:ex2_rs_is_latch, :clk]
  port :rst => [:ex2_rs_is_latch, :rst]
  port :ex1_stg_act_q => [:ex2_rs_is_latch, :act]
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

  instance :ex2_ra_entry_latch, TriRlmregP19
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
  port [:ex2_ra_entry_latch, :dout] => :ex2_ra_entry_q

  instance :ex2_state_latch, TriRlmregP14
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

  instance :ex2_pid_latch, TriRlmregP54
  port :vdd => [:ex2_pid_latch, :vd]
  port :gnd => [:ex2_pid_latch, :gd]
  port :clk => [:ex2_pid_latch, :clk]
  port :rst => [:ex2_pid_latch, :rst]
  port :tiup => [:ex2_pid_latch, :act]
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

  instance :ex2_data_in_latch, TriRlmregP
  port :vdd => [:ex2_data_in_latch, :vd]
  port :gnd => [:ex2_data_in_latch, :gd]
  port :clk => [:ex2_data_in_latch, :clk]
  port :rst => [:ex2_data_in_latch, :rst]
  port :ex1_stg_act_q => [:ex2_data_in_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_data_in_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_data_in_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_data_in_latch, :d_mode]
  port :pc_sg_0 => [:ex2_data_in_latch, :sg]
  port :ex2_data_in_latch_delay_lclkr => [:ex2_data_in_latch, :delay_lclkr]
  port :ex2_data_in_latch_mpw1_b => [:ex2_data_in_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_data_in_latch, :mpw2_b]
  port :ex2_data_in_latch_scin => [:ex2_data_in_latch, :scin]
  port :ex2_data_in_d => [:ex2_data_in_latch, :din]
  port [:ex2_data_in_latch, :scout] => :ex2_data_in_latch_scout
  port [:ex2_data_in_latch, :dout] => :ex2_data_in_latch_dout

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

  instance :ex3_pfetch_val_latch, TriRlmregP29
  port :vdd => [:ex3_pfetch_val_latch, :vd]
  port :gnd => [:ex3_pfetch_val_latch, :gd]
  port :clk => [:ex3_pfetch_val_latch, :clk]
  port :rst => [:ex3_pfetch_val_latch, :rst]
  port :tiup => [:ex3_pfetch_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_pfetch_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_pfetch_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_pfetch_val_latch, :d_mode]
  port :pc_sg_0 => [:ex3_pfetch_val_latch, :sg]
  port :ex3_pfetch_val_latch_delay_lclkr => [:ex3_pfetch_val_latch, :delay_lclkr]
  port :ex3_pfetch_val_latch_mpw1_b => [:ex3_pfetch_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_pfetch_val_latch, :mpw2_b]
  port :ex3_pfetch_val_latch_scin => [:ex3_pfetch_val_latch, :scin]
  port :ex3_pfetch_val_d => [:ex3_pfetch_val_latch, :din]
  port [:ex3_pfetch_val_latch, :scout] => :ex3_pfetch_val_latch_scout
  port [:ex3_pfetch_val_latch, :dout] => :ex3_pfetch_val_latch_dout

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
  port [:ex3_itag_latch, :dout] => :ex3_itag_latch_dout

  instance :ex3_ttype_latch, TriRlmregP32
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

  instance :ex3_rs_is_latch, TriRlmregP17
  port :vdd => [:ex3_rs_is_latch, :vd]
  port :gnd => [:ex3_rs_is_latch, :gd]
  port :clk => [:ex3_rs_is_latch, :clk]
  port :rst => [:ex3_rs_is_latch, :rst]
  port :ex2_stg_act_q => [:ex3_rs_is_latch, :act]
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

  instance :ex3_ra_entry_latch, TriRlmregP19
  port :vdd => [:ex3_ra_entry_latch, :vd]
  port :gnd => [:ex3_ra_entry_latch, :gd]
  port :clk => [:ex3_ra_entry_latch, :clk]
  port :rst => [:ex3_ra_entry_latch, :rst]
  port :ex2_stg_act_q => [:ex3_ra_entry_latch, :act]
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
  port [:ex3_ra_entry_latch, :dout] => :ex3_ra_entry_q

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

  instance :ex4_pfetch_val_latch, TriRlmregP29
  port :vdd => [:ex4_pfetch_val_latch, :vd]
  port :gnd => [:ex4_pfetch_val_latch, :gd]
  port :clk => [:ex4_pfetch_val_latch, :clk]
  port :rst => [:ex4_pfetch_val_latch, :rst]
  port :tiup => [:ex4_pfetch_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_pfetch_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_pfetch_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_pfetch_val_latch, :d_mode]
  port :pc_sg_0 => [:ex4_pfetch_val_latch, :sg]
  port :ex4_pfetch_val_latch_delay_lclkr => [:ex4_pfetch_val_latch, :delay_lclkr]
  port :ex4_pfetch_val_latch_mpw1_b => [:ex4_pfetch_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_pfetch_val_latch, :mpw2_b]
  port :ex4_pfetch_val_latch_scin => [:ex4_pfetch_val_latch, :scin]
  port :ex4_pfetch_val_d => [:ex4_pfetch_val_latch, :din]
  port [:ex4_pfetch_val_latch, :scout] => :ex4_pfetch_val_latch_scout
  port [:ex4_pfetch_val_latch, :dout] => :ex4_pfetch_val_latch_dout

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
  port [:ex4_itag_latch, :dout] => :ex4_itag_latch_dout

  instance :ex4_ttype_latch, TriRlmregP32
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

  instance :ex4_rs_is_latch, TriRlmregP17
  port :vdd => [:ex4_rs_is_latch, :vd]
  port :gnd => [:ex4_rs_is_latch, :gd]
  port :clk => [:ex4_rs_is_latch, :clk]
  port :rst => [:ex4_rs_is_latch, :rst]
  port :ex3_stg_act_q => [:ex4_rs_is_latch, :act]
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

  instance :ex4_ra_entry_latch, TriRlmregP19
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
  port [:ex4_ra_entry_latch, :dout] => :ex4_ra_entry_q

  instance :ex4_state_latch, TriRlmregP14
  port :vdd => [:ex4_state_latch, :vd]
  port :gnd => [:ex4_state_latch, :gd]
  port :clk => [:ex4_state_latch, :clk]
  port :rst => [:ex4_state_latch, :rst]
  port :ex3_stg_act_q => [:ex4_state_latch, :act]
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
  port :ex3_stg_act_q => [:ex4_pid_latch, :act]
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

  instance :ex4_lpid_latch, TriRlmregP16
  port :vdd => [:ex4_lpid_latch, :vd]
  port :gnd => [:ex4_lpid_latch, :gd]
  port :clk => [:ex4_lpid_latch, :clk]
  port :rst => [:ex4_lpid_latch, :rst]
  port :ex3_stg_act_q => [:ex4_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_lpid_latch, :d_mode]
  port :pc_sg_0 => [:ex4_lpid_latch, :sg]
  port :ex4_lpid_latch_delay_lclkr => [:ex4_lpid_latch, :delay_lclkr]
  port :ex4_lpid_latch_mpw1_b => [:ex4_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_lpid_latch, :mpw2_b]
  port :ex4_lpid_latch_scin => [:ex4_lpid_latch, :scin]
  port :ex4_lpid_d => [:ex4_lpid_latch, :din]
  port [:ex4_lpid_latch, :scout] => :ex4_lpid_latch_scout
  port [:ex4_lpid_latch, :dout] => :ex4_lpid_q

  instance :ex4_extclass_latch, TriRlmregP13
  port :vdd => [:ex4_extclass_latch, :vd]
  port :gnd => [:ex4_extclass_latch, :gd]
  port :clk => [:ex4_extclass_latch, :clk]
  port :rst => [:ex4_extclass_latch, :rst]
  port :ex3_stg_act_q => [:ex4_extclass_latch, :act]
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

  instance :ex5_pfetch_val_latch, TriRlmregP29
  port :vdd => [:ex5_pfetch_val_latch, :vd]
  port :gnd => [:ex5_pfetch_val_latch, :gd]
  port :clk => [:ex5_pfetch_val_latch, :clk]
  port :rst => [:ex5_pfetch_val_latch, :rst]
  port :tiup => [:ex5_pfetch_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_pfetch_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_pfetch_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_pfetch_val_latch, :d_mode]
  port :pc_sg_0 => [:ex5_pfetch_val_latch, :sg]
  port :ex5_pfetch_val_latch_delay_lclkr => [:ex5_pfetch_val_latch, :delay_lclkr]
  port :ex5_pfetch_val_latch_mpw1_b => [:ex5_pfetch_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_pfetch_val_latch, :mpw2_b]
  port :ex5_pfetch_val_latch_scin => [:ex5_pfetch_val_latch, :scin]
  port :ex5_pfetch_val_d => [:ex5_pfetch_val_latch, :din]
  port [:ex5_pfetch_val_latch, :scout] => :ex5_pfetch_val_latch_scout
  port [:ex5_pfetch_val_latch, :dout] => :ex5_pfetch_val_latch_dout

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
  port [:ex5_itag_latch, :dout] => :ex5_itag_latch_dout

  instance :ex5_ttype_latch, TriRlmregP32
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

  instance :ex5_rs_is_latch, TriRlmregP17
  port :vdd => [:ex5_rs_is_latch, :vd]
  port :gnd => [:ex5_rs_is_latch, :gd]
  port :clk => [:ex5_rs_is_latch, :clk]
  port :rst => [:ex5_rs_is_latch, :rst]
  port :ex4_stg_act_q => [:ex5_rs_is_latch, :act]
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

  instance :ex5_ra_entry_latch, TriRlmregP19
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
  port [:ex5_ra_entry_latch, :dout] => :ex5_ra_entry_q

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

  instance :ex5_lpid_latch, TriRlmregP16
  port :vdd => [:ex5_lpid_latch, :vd]
  port :gnd => [:ex5_lpid_latch, :gd]
  port :clk => [:ex5_lpid_latch, :clk]
  port :rst => [:ex5_lpid_latch, :rst]
  port :ex4_stg_act_q => [:ex5_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_lpid_latch, :d_mode]
  port :pc_sg_0 => [:ex5_lpid_latch, :sg]
  port :ex5_lpid_latch_delay_lclkr => [:ex5_lpid_latch, :delay_lclkr]
  port :ex5_lpid_latch_mpw1_b => [:ex5_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_lpid_latch, :mpw2_b]
  port :ex5_lpid_latch_scin => [:ex5_lpid_latch, :scin]
  port :ex5_lpid_d => [:ex5_lpid_latch, :din]
  port [:ex5_lpid_latch, :scout] => :ex5_lpid_latch_scout
  port [:ex5_lpid_latch, :dout] => :ex5_lpid_q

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

  instance :ex6_pfetch_val_latch, TriRlmregP29
  port :vdd => [:ex6_pfetch_val_latch, :vd]
  port :gnd => [:ex6_pfetch_val_latch, :gd]
  port :clk => [:ex6_pfetch_val_latch, :clk]
  port :rst => [:ex6_pfetch_val_latch, :rst]
  port :tiup => [:ex6_pfetch_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_pfetch_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_pfetch_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_pfetch_val_latch, :d_mode]
  port :pc_sg_0 => [:ex6_pfetch_val_latch, :sg]
  port :ex6_pfetch_val_latch_delay_lclkr => [:ex6_pfetch_val_latch, :delay_lclkr]
  port :ex6_pfetch_val_latch_mpw1_b => [:ex6_pfetch_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_pfetch_val_latch, :mpw2_b]
  port :ex6_pfetch_val_latch_scin => [:ex6_pfetch_val_latch, :scin]
  port :ex6_pfetch_val_d => [:ex6_pfetch_val_latch, :din]
  port [:ex6_pfetch_val_latch, :scout] => :ex6_pfetch_val_latch_scout
  port [:ex6_pfetch_val_latch, :dout] => :ex6_pfetch_val_latch_dout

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
  port [:ex6_itag_latch, :dout] => :ex6_itag_latch_dout

  instance :ex6_ttype_latch, TriRlmregP32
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

  instance :ex6_rs_is_latch, TriRlmregP17
  port :vdd => [:ex6_rs_is_latch, :vd]
  port :gnd => [:ex6_rs_is_latch, :gd]
  port :clk => [:ex6_rs_is_latch, :clk]
  port :rst => [:ex6_rs_is_latch, :rst]
  port :ex5_stg_act_q => [:ex6_rs_is_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_rs_is_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_rs_is_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_rs_is_latch, :d_mode]
  port :pc_sg_0 => [:ex6_rs_is_latch, :sg]
  port :ex6_rs_is_latch_delay_lclkr => [:ex6_rs_is_latch, :delay_lclkr]
  port :ex6_rs_is_latch_mpw1_b => [:ex6_rs_is_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_rs_is_latch, :mpw2_b]
  port :ex6_rs_is_latch_scin => [:ex6_rs_is_latch, :scin]
  port :ex6_rs_is_d => [:ex6_rs_is_latch, :din]
  port [:ex6_rs_is_latch, :scout] => :ex6_rs_is_latch_scout
  port [:ex6_rs_is_latch, :dout] => :ex6_rs_is_latch_dout

  instance :ex6_ra_entry_latch, TriRlmregP19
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
  port [:ex6_ra_entry_latch, :dout] => :ex6_ra_entry_q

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

  instance :ex7_pfetch_val_latch, TriRlmregP29
  port :vdd => [:ex7_pfetch_val_latch, :vd]
  port :gnd => [:ex7_pfetch_val_latch, :gd]
  port :clk => [:ex7_pfetch_val_latch, :clk]
  port :rst => [:ex7_pfetch_val_latch, :rst]
  port :tiup => [:ex7_pfetch_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_pfetch_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_pfetch_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_pfetch_val_latch, :d_mode]
  port :pc_sg_0 => [:ex7_pfetch_val_latch, :sg]
  port :ex7_pfetch_val_latch_delay_lclkr => [:ex7_pfetch_val_latch, :delay_lclkr]
  port :ex7_pfetch_val_latch_mpw1_b => [:ex7_pfetch_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_pfetch_val_latch, :mpw2_b]
  port :ex7_pfetch_val_latch_scin => [:ex7_pfetch_val_latch, :scin]
  port :ex7_pfetch_val_d => [:ex7_pfetch_val_latch, :din]
  port [:ex7_pfetch_val_latch, :scout] => :ex7_pfetch_val_latch_scout
  port [:ex7_pfetch_val_latch, :dout] => :ex7_pfetch_val_latch_dout

  instance :ex7_ttype_latch, TriRlmregP32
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

  instance :ex7_ws_latch, TriRlmregP13
  port :vdd => [:ex7_ws_latch, :vd]
  port :gnd => [:ex7_ws_latch, :gd]
  port :clk => [:ex7_ws_latch, :clk]
  port :rst => [:ex7_ws_latch, :rst]
  port :ex6_stg_act_q => [:ex7_ws_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_ws_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_ws_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_ws_latch, :d_mode]
  port :pc_sg_0 => [:ex7_ws_latch, :sg]
  port :ex7_ws_latch_delay_lclkr => [:ex7_ws_latch, :delay_lclkr]
  port :ex7_ws_latch_mpw1_b => [:ex7_ws_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_ws_latch, :mpw2_b]
  port :ex7_ws_latch_scin => [:ex7_ws_latch, :scin]
  port :ex7_ws_d => [:ex7_ws_latch, :din]
  port [:ex7_ws_latch, :scout] => :ex7_ws_latch_scout
  port [:ex7_ws_latch, :dout] => :ex7_ws_latch_dout

  instance :ex7_rs_is_latch, TriRlmregP17
  port :vdd => [:ex7_rs_is_latch, :vd]
  port :gnd => [:ex7_rs_is_latch, :gd]
  port :clk => [:ex7_rs_is_latch, :clk]
  port :rst => [:ex7_rs_is_latch, :rst]
  port :ex6_stg_act_q => [:ex7_rs_is_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_rs_is_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_rs_is_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_rs_is_latch, :d_mode]
  port :pc_sg_0 => [:ex7_rs_is_latch, :sg]
  port :ex7_rs_is_latch_delay_lclkr => [:ex7_rs_is_latch, :delay_lclkr]
  port :ex7_rs_is_latch_mpw1_b => [:ex7_rs_is_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_rs_is_latch, :mpw2_b]
  port :ex7_rs_is_latch_scin => [:ex7_rs_is_latch, :scin]
  port :ex7_rs_is_d => [:ex7_rs_is_latch, :din]
  port [:ex7_rs_is_latch, :scout] => :ex7_rs_is_latch_scout
  port [:ex7_rs_is_latch, :dout] => :ex7_rs_is_latch_dout

  instance :ex7_ra_entry_latch, TriRlmregP19
  port :vdd => [:ex7_ra_entry_latch, :vd]
  port :gnd => [:ex7_ra_entry_latch, :gd]
  port :clk => [:ex7_ra_entry_latch, :clk]
  port :rst => [:ex7_ra_entry_latch, :rst]
  port :ex6_stg_act_q => [:ex7_ra_entry_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_ra_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_ra_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_ra_entry_latch, :d_mode]
  port :pc_sg_0 => [:ex7_ra_entry_latch, :sg]
  port :ex7_ra_entry_latch_delay_lclkr => [:ex7_ra_entry_latch, :delay_lclkr]
  port :ex7_ra_entry_latch_mpw1_b => [:ex7_ra_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_ra_entry_latch, :mpw2_b]
  port :ex7_ra_entry_latch_scin => [:ex7_ra_entry_latch, :scin]
  port :ex7_ra_entry_d => [:ex7_ra_entry_latch, :din]
  port [:ex7_ra_entry_latch, :scout] => :ex7_ra_entry_latch_scout
  port [:ex7_ra_entry_latch, :dout] => :ex7_ra_entry_q

  instance :ex7_state_latch, TriRlmregP14
  port :vdd => [:ex7_state_latch, :vd]
  port :gnd => [:ex7_state_latch, :gd]
  port :clk => [:ex7_state_latch, :clk]
  port :rst => [:ex7_state_latch, :rst]
  port :ex6_stg_act_q => [:ex7_state_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_state_latch, :d_mode]
  port :pc_sg_0 => [:ex7_state_latch, :sg]
  port :ex7_state_latch_delay_lclkr => [:ex7_state_latch, :delay_lclkr]
  port :ex7_state_latch_mpw1_b => [:ex7_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_state_latch, :mpw2_b]
  port :ex7_state_latch_scin => [:ex7_state_latch, :scin]
  port :ex7_state_d => [:ex7_state_latch, :din]
  port [:ex7_state_latch, :scout] => :ex7_state_latch_scout
  port [:ex7_state_latch, :dout] => :ex7_state_latch_dout

  instance :ex7_pid_latch, TriRlmregP54
  port :vdd => [:ex7_pid_latch, :vd]
  port :gnd => [:ex7_pid_latch, :gd]
  port :clk => [:ex7_pid_latch, :clk]
  port :rst => [:ex7_pid_latch, :rst]
  port :ex6_stg_act_q => [:ex7_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_pid_latch, :d_mode]
  port :pc_sg_0 => [:ex7_pid_latch, :sg]
  port :ex7_pid_latch_delay_lclkr => [:ex7_pid_latch, :delay_lclkr]
  port :ex7_pid_latch_mpw1_b => [:ex7_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_pid_latch, :mpw2_b]
  port :ex7_pid_latch_scin => [:ex7_pid_latch, :scin]
  port :ex7_pid_d => [:ex7_pid_latch, :din]
  port [:ex7_pid_latch, :scout] => :ex7_pid_latch_scout
  port [:ex7_pid_latch, :dout] => :ex7_pid_q

  instance :ex7_extclass_latch, TriRlmregP13
  port :vdd => [:ex7_extclass_latch, :vd]
  port :gnd => [:ex7_extclass_latch, :gd]
  port :clk => [:ex7_extclass_latch, :clk]
  port :rst => [:ex7_extclass_latch, :rst]
  port :ex6_stg_act_q => [:ex7_extclass_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_extclass_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_extclass_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_extclass_latch, :d_mode]
  port :pc_sg_0 => [:ex7_extclass_latch, :sg]
  port :ex7_extclass_latch_delay_lclkr => [:ex7_extclass_latch, :delay_lclkr]
  port :ex7_extclass_latch_mpw1_b => [:ex7_extclass_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_extclass_latch, :mpw2_b]
  port :ex7_extclass_latch_scin => [:ex7_extclass_latch, :scin]
  port :ex7_extclass_d => [:ex7_extclass_latch, :din]
  port [:ex7_extclass_latch, :scout] => :ex7_extclass_latch_scout
  port [:ex7_extclass_latch, :dout] => :ex7_extclass_latch_dout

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

  instance :ex8_valid_latch, TriRlmregP29
  port :vdd => [:ex8_valid_latch, :vd]
  port :gnd => [:ex8_valid_latch, :gd]
  port :clk => [:ex8_valid_latch, :clk]
  port :rst => [:ex8_valid_latch, :rst]
  port :tiup => [:ex8_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex8_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex8_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex8_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex8_valid_latch, :sg]
  port :ex8_valid_latch_delay_lclkr => [:ex8_valid_latch, :delay_lclkr]
  port :ex8_valid_latch_mpw1_b => [:ex8_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex8_valid_latch, :mpw2_b]
  port :ex8_valid_latch_scin => [:ex8_valid_latch, :scin]
  port :ex8_valid_d => [:ex8_valid_latch, :din]
  port [:ex8_valid_latch, :scout] => :ex8_valid_latch_scout
  port [:ex8_valid_latch, :dout] => :ex8_valid_latch_dout

  instance :ex8_pfetch_val_latch, TriRlmregP29
  port :vdd => [:ex8_pfetch_val_latch, :vd]
  port :gnd => [:ex8_pfetch_val_latch, :gd]
  port :clk => [:ex8_pfetch_val_latch, :clk]
  port :rst => [:ex8_pfetch_val_latch, :rst]
  port :tiup => [:ex8_pfetch_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex8_pfetch_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex8_pfetch_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex8_pfetch_val_latch, :d_mode]
  port :pc_sg_0 => [:ex8_pfetch_val_latch, :sg]
  port :ex8_pfetch_val_latch_delay_lclkr => [:ex8_pfetch_val_latch, :delay_lclkr]
  port :ex8_pfetch_val_latch_mpw1_b => [:ex8_pfetch_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex8_pfetch_val_latch, :mpw2_b]
  port :ex8_pfetch_val_latch_scin => [:ex8_pfetch_val_latch, :scin]
  port :ex8_pfetch_val_d => [:ex8_pfetch_val_latch, :din]
  port [:ex8_pfetch_val_latch, :scout] => :ex8_pfetch_val_latch_scout
  port [:ex8_pfetch_val_latch, :dout] => :ex8_pfetch_val_latch_dout

  instance :ex8_ttype_latch, TriRlmregP32
  port :vdd => [:ex8_ttype_latch, :vd]
  port :gnd => [:ex8_ttype_latch, :gd]
  port :clk => [:ex8_ttype_latch, :clk]
  port :rst => [:ex8_ttype_latch, :rst]
  port :tiup => [:ex8_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex8_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex8_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex8_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex8_ttype_latch, :sg]
  port :ex8_ttype_latch_delay_lclkr => [:ex8_ttype_latch, :delay_lclkr]
  port :ex8_ttype_latch_mpw1_b => [:ex8_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex8_ttype_latch, :mpw2_b]
  port :ex8_ttype_latch_scin => [:ex8_ttype_latch, :scin]
  port :ex8_ttype_d => [:ex8_ttype_latch, :din]
  port [:ex8_ttype_latch, :scout] => :ex8_ttype_latch_scout
  port [:ex8_ttype_latch, :dout] => :ex8_ttype_latch_dout

  instance :ex8_tlbsel_latch, TriRlmregP13
  port :vdd => [:ex8_tlbsel_latch, :vd]
  port :gnd => [:ex8_tlbsel_latch, :gd]
  port :clk => [:ex8_tlbsel_latch, :clk]
  port :rst => [:ex8_tlbsel_latch, :rst]
  port :tiup => [:ex8_tlbsel_latch, :act]
  port :pc_func_slp_sl_force => [:ex8_tlbsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex8_tlbsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex8_tlbsel_latch, :d_mode]
  port :pc_sg_0 => [:ex8_tlbsel_latch, :sg]
  port :ex8_tlbsel_latch_delay_lclkr => [:ex8_tlbsel_latch, :delay_lclkr]
  port :ex8_tlbsel_latch_mpw1_b => [:ex8_tlbsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex8_tlbsel_latch, :mpw2_b]
  port :ex8_tlbsel_latch_scin => [:ex8_tlbsel_latch, :scin]
  port :ex8_tlbsel_d => [:ex8_tlbsel_latch, :din]
  port [:ex8_tlbsel_latch, :scout] => :ex8_tlbsel_latch_scout
  port [:ex8_tlbsel_latch, :dout] => :ex8_tlbsel_latch_dout

  instance :ex5_data_out_latch, TriRlmregP
  port :vdd => [:ex5_data_out_latch, :vd]
  port :gnd => [:ex5_data_out_latch, :gd]
  port :clk => [:ex5_data_out_latch, :clk]
  port :rst => [:ex5_data_out_latch, :rst]
  port :ex4_stg_act_q => [:ex5_data_out_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_data_out_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_data_out_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_data_out_latch, :d_mode]
  port :pc_sg_0 => [:ex5_data_out_latch, :sg]
  port :ex5_data_out_latch_delay_lclkr => [:ex5_data_out_latch, :delay_lclkr]
  port :ex5_data_out_latch_mpw1_b => [:ex5_data_out_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_data_out_latch, :mpw2_b]
  port :ex5_data_out_latch_scin => [:ex5_data_out_latch, :scin]
  port :ex5_data_out_d => [:ex5_data_out_latch, :din]
  port [:ex5_data_out_latch, :scout] => :ex5_data_out_latch_scout
  port [:ex5_data_out_latch, :dout] => :ex5_data_out_latch_dout

  instance :tlb_req_inprogress_latch, TriRlmlatchP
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
  port [:tlb_req_inprogress_latch, :dout] => :tlb_req_inprogress_q

  instance :ex3_dsi_latch, TriRlmregP15
  port :vdd => [:ex3_dsi_latch, :vd]
  port :gnd => [:ex3_dsi_latch, :gd]
  port :clk => [:ex3_dsi_latch, :clk]
  port :rst => [:ex3_dsi_latch, :rst]
  port :tiup => [:ex3_dsi_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_dsi_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_dsi_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_dsi_latch, :d_mode]
  port :pc_sg_0 => [:ex3_dsi_latch, :sg]
  port :ex3_dsi_latch_delay_lclkr => [:ex3_dsi_latch, :delay_lclkr]
  port :ex3_dsi_latch_mpw1_b => [:ex3_dsi_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_dsi_latch, :mpw2_b]
  port :ex3_dsi_latch_scin => [:ex3_dsi_latch, :scin]
  port :ex3_dsi_d => [:ex3_dsi_latch, :din]
  port [:ex3_dsi_latch, :scout] => :ex3_dsi_latch_scout
  port [:ex3_dsi_latch, :dout] => :ex3_dsi_q

  instance :ex3_noop_touch_latch, TriRlmregP15
  port :vdd => [:ex3_noop_touch_latch, :vd]
  port :gnd => [:ex3_noop_touch_latch, :gd]
  port :clk => [:ex3_noop_touch_latch, :clk]
  port :rst => [:ex3_noop_touch_latch, :rst]
  port :tiup => [:ex3_noop_touch_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_noop_touch_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_noop_touch_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_noop_touch_latch, :d_mode]
  port :pc_sg_0 => [:ex3_noop_touch_latch, :sg]
  port :ex3_noop_touch_latch_delay_lclkr => [:ex3_noop_touch_latch, :delay_lclkr]
  port :ex3_noop_touch_latch_mpw1_b => [:ex3_noop_touch_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_noop_touch_latch, :mpw2_b]
  port :ex3_noop_touch_latch_scin => [:ex3_noop_touch_latch, :scin]
  port :ex3_noop_touch_d => [:ex3_noop_touch_latch, :din]
  port [:ex3_noop_touch_latch, :scout] => :ex3_noop_touch_latch_scout
  port [:ex3_noop_touch_latch, :dout] => :ex3_noop_touch_q

  instance :ex4_miss_latch, TriRlmregP29
  port :vdd => [:ex4_miss_latch, :vd]
  port :gnd => [:ex4_miss_latch, :gd]
  port :clk => [:ex4_miss_latch, :clk]
  port :rst => [:ex4_miss_latch, :rst]
  port :tiup => [:ex4_miss_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_miss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_miss_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_miss_latch, :d_mode]
  port :pc_sg_0 => [:ex4_miss_latch, :sg]
  port :ex4_miss_latch_delay_lclkr => [:ex4_miss_latch, :delay_lclkr]
  port :ex4_miss_latch_mpw1_b => [:ex4_miss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_miss_latch, :mpw2_b]
  port :ex4_miss_latch_scin => [:ex4_miss_latch, :scin]
  port :ex4_miss_d => [:ex4_miss_latch, :din]
  port [:ex4_miss_latch, :scout] => :ex4_miss_latch_scout
  port [:ex4_miss_latch, :dout] => :ex4_miss_latch_dout

  instance :ex4_dsi_latch, TriRlmregP15
  port :vdd => [:ex4_dsi_latch, :vd]
  port :gnd => [:ex4_dsi_latch, :gd]
  port :clk => [:ex4_dsi_latch, :clk]
  port :rst => [:ex4_dsi_latch, :rst]
  port :tiup => [:ex4_dsi_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_dsi_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_dsi_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_dsi_latch, :d_mode]
  port :pc_sg_0 => [:ex4_dsi_latch, :sg]
  port :ex4_dsi_latch_delay_lclkr => [:ex4_dsi_latch, :delay_lclkr]
  port :ex4_dsi_latch_mpw1_b => [:ex4_dsi_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_dsi_latch, :mpw2_b]
  port :ex4_dsi_latch_scin => [:ex4_dsi_latch, :scin]
  port :ex4_dsi_d => [:ex4_dsi_latch, :din]
  port [:ex4_dsi_latch, :scout] => :ex4_dsi_latch_scout
  port [:ex4_dsi_latch, :dout] => :ex4_dsi_q

  instance :ex4_noop_touch_latch, TriRlmregP15
  port :vdd => [:ex4_noop_touch_latch, :vd]
  port :gnd => [:ex4_noop_touch_latch, :gd]
  port :clk => [:ex4_noop_touch_latch, :clk]
  port :rst => [:ex4_noop_touch_latch, :rst]
  port :tiup => [:ex4_noop_touch_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_noop_touch_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_noop_touch_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_noop_touch_latch, :d_mode]
  port :pc_sg_0 => [:ex4_noop_touch_latch, :sg]
  port :ex4_noop_touch_latch_delay_lclkr => [:ex4_noop_touch_latch, :delay_lclkr]
  port :ex4_noop_touch_latch_mpw1_b => [:ex4_noop_touch_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_noop_touch_latch, :mpw2_b]
  port :ex4_noop_touch_latch_scin => [:ex4_noop_touch_latch, :scin]
  port :ex4_noop_touch_d => [:ex4_noop_touch_latch, :din]
  port [:ex4_noop_touch_latch, :scout] => :ex4_noop_touch_latch_scout
  port [:ex4_noop_touch_latch, :dout] => :ex4_noop_touch_q

  instance :ex4_multihit_latch, TriRlmregP29
  port :vdd => [:ex4_multihit_latch, :vd]
  port :gnd => [:ex4_multihit_latch, :gd]
  port :clk => [:ex4_multihit_latch, :clk]
  port :rst => [:ex4_multihit_latch, :rst]
  port :tiup => [:ex4_multihit_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_multihit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_multihit_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_multihit_latch, :d_mode]
  port :pc_sg_0 => [:ex4_multihit_latch, :sg]
  port :ex4_multihit_latch_delay_lclkr => [:ex4_multihit_latch, :delay_lclkr]
  port :ex4_multihit_latch_mpw1_b => [:ex4_multihit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_multihit_latch, :mpw2_b]
  port :ex4_multihit_latch_scin => [:ex4_multihit_latch, :scin]
  port :ex4_multihit_d => [:ex4_multihit_latch, :din]
  port [:ex4_multihit_latch, :scout] => :ex4_multihit_latch_scout
  port [:ex4_multihit_latch, :dout] => :ex4_multihit_latch_dout

  instance :ex4_multihit_b_pt_latch, TriRlmregP26
  port :vdd => [:ex4_multihit_b_pt_latch, :vd]
  port :gnd => [:ex4_multihit_b_pt_latch, :gd]
  port :clk => [:ex4_multihit_b_pt_latch, :clk]
  port :rst => [:ex4_multihit_b_pt_latch, :rst]
  port :ex3_stg_act_q => [:ex4_multihit_b_pt_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_multihit_b_pt_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_multihit_b_pt_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_multihit_b_pt_latch, :d_mode]
  port :pc_sg_0 => [:ex4_multihit_b_pt_latch, :sg]
  port :ex4_multihit_b_pt_latch_delay_lclkr => [:ex4_multihit_b_pt_latch, :delay_lclkr]
  port :ex4_multihit_b_pt_latch_mpw1_b => [:ex4_multihit_b_pt_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_multihit_b_pt_latch, :mpw2_b]
  port :ex4_multihit_b_pt_latch_scin => [:ex4_multihit_b_pt_latch, :scin]
  port :ex4_multihit_b_pt_d => [:ex4_multihit_b_pt_latch, :din]
  port [:ex4_multihit_b_pt_latch, :scout] => :ex4_multihit_b_pt_latch_scout
  port [:ex4_multihit_b_pt_latch, :dout] => :ex4_multihit_b_pt_q

  instance :ex4_first_hit_entry_pt_latch, TriRlmregP224
  port :vdd => [:ex4_first_hit_entry_pt_latch, :vd]
  port :gnd => [:ex4_first_hit_entry_pt_latch, :gd]
  port :clk => [:ex4_first_hit_entry_pt_latch, :clk]
  port :rst => [:ex4_first_hit_entry_pt_latch, :rst]
  port :ex3_stg_act_q => [:ex4_first_hit_entry_pt_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_first_hit_entry_pt_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_first_hit_entry_pt_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_first_hit_entry_pt_latch, :d_mode]
  port :pc_sg_0 => [:ex4_first_hit_entry_pt_latch, :sg]
  port :ex4_first_hit_entry_pt_latch_delay_lclkr => [:ex4_first_hit_entry_pt_latch, :delay_lclkr]
  port :ex4_first_hit_entry_pt_latch_mpw1_b => [:ex4_first_hit_entry_pt_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_first_hit_entry_pt_latch, :mpw2_b]
  port :ex4_first_hit_entry_pt_latch_scin => [:ex4_first_hit_entry_pt_latch, :scin]
  port :ex4_first_hit_entry_pt_d => [:ex4_first_hit_entry_pt_latch, :din]
  port [:ex4_first_hit_entry_pt_latch, :scout] => :ex4_first_hit_entry_pt_latch_scout
  port [:ex4_first_hit_entry_pt_latch, :dout] => :ex4_first_hit_entry_pt_q

  instance :ex4_parerr_latch, TriRlmregP22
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

  instance :ex4_attr_latch, TriRlmregP3
  port :vdd => [:ex4_attr_latch, :vd]
  port :gnd => [:ex4_attr_latch, :gd]
  port :clk => [:ex4_attr_latch, :clk]
  port :rst => [:ex4_attr_latch, :rst]
  port :ex3_stg_act_q => [:ex4_attr_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_attr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_attr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_attr_latch, :d_mode]
  port :pc_sg_0 => [:ex4_attr_latch, :sg]
  port :ex4_attr_latch_delay_lclkr => [:ex4_attr_latch, :delay_lclkr]
  port :ex4_attr_latch_mpw1_b => [:ex4_attr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_attr_latch, :mpw2_b]
  port :ex4_attr_latch_scin => [:ex4_attr_latch, :scin]
  port :ex4_attr_d => [:ex4_attr_latch, :din]
  port [:ex4_attr_latch, :scout] => :ex4_attr_latch_scout
  port [:ex4_attr_latch, :dout] => :ex4_attr_latch_dout

  instance :ex4_cam_hit_latch, TriRlmlatchP
  port :vdd => [:ex4_cam_hit_latch, :vd]
  port :gnd => [:ex4_cam_hit_latch, :gd]
  port :clk => [:ex4_cam_hit_latch, :clk]
  port :rst => [:ex4_cam_hit_latch, :rst]
  port :tiup => [:ex4_cam_hit_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_cam_hit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_cam_hit_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_cam_hit_latch, :d_mode]
  port :pc_sg_0 => [:ex4_cam_hit_latch, :sg]
  port :ex4_cam_hit_latch_delay_lclkr => [:ex4_cam_hit_latch, :delay_lclkr]
  port :ex4_cam_hit_latch_mpw1_b => [:ex4_cam_hit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_cam_hit_latch, :mpw2_b]
  port :ex4_cam_hit_latch_scin => [:ex4_cam_hit_latch, :scin]
  port :cam_hit => [:ex4_cam_hit_latch, :din]
  port [:ex4_cam_hit_latch, :scout] => :ex4_cam_hit_latch_scout
  port [:ex4_cam_hit_latch, :dout] => :ex4_cam_hit_q

  instance :ex4_hit_latch, TriRlmlatchP
  port :vdd => [:ex4_hit_latch, :vd]
  port :gnd => [:ex4_hit_latch, :gd]
  port :clk => [:ex4_hit_latch, :clk]
  port :rst => [:ex4_hit_latch, :rst]
  port :tiup => [:ex4_hit_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_hit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_hit_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_hit_latch, :d_mode]
  port :pc_sg_0 => [:ex4_hit_latch, :sg]
  port :ex4_hit_latch_delay_lclkr => [:ex4_hit_latch, :delay_lclkr]
  port :ex4_hit_latch_mpw1_b => [:ex4_hit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_hit_latch, :mpw2_b]
  port :ex4_hit_latch_scin => [:ex4_hit_latch, :scin]
  port :ex4_hit_d => [:ex4_hit_latch, :din]
  port [:ex4_hit_latch, :scout] => :ex4_hit_latch_scout
  port [:ex4_hit_latch, :dout] => :ex4_hit_q

  instance :ex3_debug_latch, TriRlmregP25
  port :vdd => [:ex3_debug_latch, :vd]
  port :gnd => [:ex3_debug_latch, :gd]
  port :clk => [:ex3_debug_latch, :clk]
  port :rst => [:ex3_debug_latch, :rst]
  port :tiup => [:ex3_debug_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_debug_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_debug_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_debug_latch, :d_mode]
  port :pc_sg_0 => [:ex3_debug_latch, :sg]
  port :ex3_debug_latch_delay_lclkr => [:ex3_debug_latch, :delay_lclkr]
  port :ex3_debug_latch_mpw1_b => [:ex3_debug_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_debug_latch, :mpw2_b]
  port :ex3_debug_latch_scin => [:ex3_debug_latch, :scin]
  port :ex3_debug_d => [:ex3_debug_latch, :din]
  port [:ex3_debug_latch, :scout] => :ex3_debug_latch_scout
  port [:ex3_debug_latch, :dout] => :ex3_debug_q

  instance :ex4_debug_latch, TriRlmregP194
  port :vdd => [:ex4_debug_latch, :vd]
  port :gnd => [:ex4_debug_latch, :gd]
  port :clk => [:ex4_debug_latch, :clk]
  port :rst => [:ex4_debug_latch, :rst]
  port :tiup => [:ex4_debug_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_debug_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_debug_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_debug_latch, :d_mode]
  port :pc_sg_0 => [:ex4_debug_latch, :sg]
  port :ex4_debug_latch_delay_lclkr => [:ex4_debug_latch, :delay_lclkr]
  port :ex4_debug_latch_mpw1_b => [:ex4_debug_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_debug_latch, :mpw2_b]
  port :ex4_debug_latch_scin => [:ex4_debug_latch, :scin]
  port :ex4_debug_d => [:ex4_debug_latch, :din]
  port [:ex4_debug_latch, :scout] => :ex4_debug_latch_scout
  port [:ex4_debug_latch, :dout] => :ex4_debug_q

  instance :rw_entry_latch, TriRlmregP19
  port :vdd => [:rw_entry_latch, :vd]
  port :gnd => [:rw_entry_latch, :gd]
  port :clk => [:rw_entry_latch, :clk]
  port :rst => [:rw_entry_latch, :rst]
  port :tiup => [:rw_entry_latch, :act]
  port :pc_func_slp_sl_force => [:rw_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rw_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:rw_entry_latch, :d_mode]
  port :pc_sg_0 => [:rw_entry_latch, :sg]
  port :rw_entry_latch_delay_lclkr => [:rw_entry_latch, :delay_lclkr]
  port :rw_entry_latch_mpw1_b => [:rw_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rw_entry_latch, :mpw2_b]
  port :rw_entry_latch_scin => [:rw_entry_latch, :scin]
  port :rw_entry_d => [:rw_entry_latch, :din]
  port [:rw_entry_latch, :scout] => :rw_entry_latch_scout
  port [:rw_entry_latch, :dout] => :rw_entry_q

  instance :rw_entry_val_latch, TriRlmlatchP
  port :vdd => [:rw_entry_val_latch, :vd]
  port :gnd => [:rw_entry_val_latch, :gd]
  port :clk => [:rw_entry_val_latch, :clk]
  port :rst => [:rw_entry_val_latch, :rst]
  port :tiup => [:rw_entry_val_latch, :act]
  port :pc_func_slp_sl_force => [:rw_entry_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rw_entry_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rw_entry_val_latch, :d_mode]
  port :pc_sg_0 => [:rw_entry_val_latch, :sg]
  port :rw_entry_val_latch_delay_lclkr => [:rw_entry_val_latch, :delay_lclkr]
  port :rw_entry_val_latch_mpw1_b => [:rw_entry_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rw_entry_val_latch, :mpw2_b]
  port :rw_entry_val_latch_scin => [:rw_entry_val_latch, :scin]
  port :rw_entry_val_d => [:rw_entry_val_latch, :din]
  port [:rw_entry_val_latch, :scout] => :rw_entry_val_latch_scout
  port [:rw_entry_val_latch, :dout] => :rw_entry_val_q

  instance :rw_entry_le_latch, TriRlmlatchP
  port :vdd => [:rw_entry_le_latch, :vd]
  port :gnd => [:rw_entry_le_latch, :gd]
  port :clk => [:rw_entry_le_latch, :clk]
  port :rst => [:rw_entry_le_latch, :rst]
  port :tiup => [:rw_entry_le_latch, :act]
  port :pc_func_slp_sl_force => [:rw_entry_le_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rw_entry_le_latch, :thold_b]
  port :lcb_d_mode_dc => [:rw_entry_le_latch, :d_mode]
  port :pc_sg_0 => [:rw_entry_le_latch, :sg]
  port :rw_entry_le_latch_delay_lclkr => [:rw_entry_le_latch, :delay_lclkr]
  port :rw_entry_le_latch_mpw1_b => [:rw_entry_le_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rw_entry_le_latch, :mpw2_b]
  port :rw_entry_le_latch_scin => [:rw_entry_le_latch, :scin]
  port :rw_entry_le_d => [:rw_entry_le_latch, :din]
  port [:rw_entry_le_latch, :scout] => :rw_entry_le_latch_scout
  port [:rw_entry_le_latch, :dout] => :rw_entry_le_q

  instance :cam_entry_le_latch, TriRlmregP26
  port :vdd => [:cam_entry_le_latch, :vd]
  port :gnd => [:cam_entry_le_latch, :gd]
  port :clk => [:cam_entry_le_latch, :clk]
  port :rst => [:cam_entry_le_latch, :rst]
  port :rw_entry_val_q => [:cam_entry_le_latch, :act]
  port :pc_func_slp_sl_force => [:cam_entry_le_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cam_entry_le_latch, :thold_b]
  port :lcb_d_mode_dc => [:cam_entry_le_latch, :d_mode]
  port :pc_sg_0 => [:cam_entry_le_latch, :sg]
  port :cam_entry_le_latch_delay_lclkr => [:cam_entry_le_latch, :delay_lclkr]
  port :cam_entry_le_latch_mpw1_b => [:cam_entry_le_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cam_entry_le_latch, :mpw2_b]
  port :cam_entry_le_latch_scin => [:cam_entry_le_latch, :scin]
  port :cam_entry_le_d => [:cam_entry_le_latch, :din]
  port [:cam_entry_le_latch, :scout] => :cam_entry_le_latch_scout
  port [:cam_entry_le_latch, :dout] => :cam_entry_le_q

  instance :ex3_comp_addr_latch, TriRlmregP69
  port :vdd => [:ex3_comp_addr_latch, :vd]
  port :gnd => [:ex3_comp_addr_latch, :gd]
  port :clk => [:ex3_comp_addr_latch, :clk]
  port :rst => [:ex3_comp_addr_latch, :rst]
  port :ex2_stg_act_q => [:ex3_comp_addr_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_comp_addr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_comp_addr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_comp_addr_latch, :d_mode]
  port :pc_sg_0 => [:ex3_comp_addr_latch, :sg]
  port :ex3_comp_addr_latch_delay_lclkr => [:ex3_comp_addr_latch, :delay_lclkr]
  port :ex3_comp_addr_latch_mpw1_b => [:ex3_comp_addr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_comp_addr_latch, :mpw2_b]
  port :ex3_comp_addr_latch_scin => [:ex3_comp_addr_latch, :scin]
  port :ex3_comp_addr_d => [:ex3_comp_addr_latch, :din]
  port [:ex3_comp_addr_latch, :scout] => :ex3_comp_addr_latch_scout
  port [:ex3_comp_addr_latch, :dout] => :ex3_comp_addr_q

  instance :ex4_rpn_latch, TriRlmregP69
  port :vdd => [:ex4_rpn_latch, :vd]
  port :gnd => [:ex4_rpn_latch, :gd]
  port :clk => [:ex4_rpn_latch, :clk]
  port :rst => [:ex4_rpn_latch, :rst]
  port :ex3_stg_act_q => [:ex4_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_rpn_latch, :d_mode]
  port :pc_sg_0 => [:ex4_rpn_latch, :sg]
  port :ex4_rpn_latch_delay_lclkr => [:ex4_rpn_latch, :delay_lclkr]
  port :ex4_rpn_latch_mpw1_b => [:ex4_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_rpn_latch, :mpw2_b]
  port :ex4_rpn_latch_scin => [:ex4_rpn_latch, :scin]
  port :ex4_rpn_d => [:ex4_rpn_latch, :din]
  port [:ex4_rpn_latch, :scout] => :ex4_rpn_latch_scout
  port [:ex4_rpn_latch, :dout] => :ex4_rpn_q

  instance :ex4_wimge_latch, TriRlmregP19
  port :vdd => [:ex4_wimge_latch, :vd]
  port :gnd => [:ex4_wimge_latch, :gd]
  port :clk => [:ex4_wimge_latch, :clk]
  port :rst => [:ex4_wimge_latch, :rst]
  port :ex3_stg_act_q => [:ex4_wimge_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_wimge_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_wimge_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_wimge_latch, :d_mode]
  port :pc_sg_0 => [:ex4_wimge_latch, :sg]
  port :ex4_wimge_latch_delay_lclkr => [:ex4_wimge_latch, :delay_lclkr]
  port :ex4_wimge_latch_mpw1_b => [:ex4_wimge_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_wimge_latch, :mpw2_b]
  port :ex4_wimge_latch_scin => [:ex4_wimge_latch, :scin]
  port :ex4_wimge_d => [:ex4_wimge_latch, :din]
  port [:ex4_wimge_latch, :scout] => :ex4_wimge_latch_scout
  port [:ex4_wimge_latch, :dout] => :ex4_wimge_q

  instance :ex4_cam_cmp_data_latch, TriRlmregP97
  port :vdd => [:ex4_cam_cmp_data_latch, :vd]
  port :gnd => [:ex4_cam_cmp_data_latch, :gd]
  port :clk => [:ex4_cam_cmp_data_latch, :clk]
  port :rst => [:ex4_cam_cmp_data_latch, :rst]
  port :ex3_cmp_data_act => [:ex4_cam_cmp_data_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_cam_cmp_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_cam_cmp_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_cam_cmp_data_latch, :d_mode]
  port :pc_sg_0 => [:ex4_cam_cmp_data_latch, :sg]
  port :ex4_cam_cmp_data_latch_delay_lclkr => [:ex4_cam_cmp_data_latch, :delay_lclkr]
  port :ex4_cam_cmp_data_latch_mpw1_b => [:ex4_cam_cmp_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_cam_cmp_data_latch, :mpw2_b]
  port :ex4_cam_cmp_data_latch_scin => [:ex4_cam_cmp_data_latch, :scin]
  port :ex4_cam_cmp_data_d => [:ex4_cam_cmp_data_latch, :din]
  port [:ex4_cam_cmp_data_latch, :scout] => :ex4_cam_cmp_data_latch_scout
  port [:ex4_cam_cmp_data_latch, :dout] => :ex4_cam_cmp_data_q

  instance :ex4_array_cmp_data_latch, TriRlmregP225
  port :vdd => [:ex4_array_cmp_data_latch, :vd]
  port :gnd => [:ex4_array_cmp_data_latch, :gd]
  port :clk => [:ex4_array_cmp_data_latch, :clk]
  port :rst => [:ex4_array_cmp_data_latch, :rst]
  port :ex3_cmp_data_act => [:ex4_array_cmp_data_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_array_cmp_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_array_cmp_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_array_cmp_data_latch, :d_mode]
  port :pc_sg_0 => [:ex4_array_cmp_data_latch, :sg]
  port :ex4_array_cmp_data_latch_delay_lclkr => [:ex4_array_cmp_data_latch, :delay_lclkr]
  port :ex4_array_cmp_data_latch_mpw1_b => [:ex4_array_cmp_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_array_cmp_data_latch, :mpw2_b]
  port :ex4_array_cmp_data_latch_scin => [:ex4_array_cmp_data_latch, :scin]
  port :ex4_array_cmp_data_d => [:ex4_array_cmp_data_latch, :din]
  port [:ex4_array_cmp_data_latch, :scout] => :ex4_array_cmp_data_latch_scout
  port [:ex4_array_cmp_data_latch, :dout] => :ex4_array_cmp_data_q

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

  instance :ex5_parerr_latch, TriRlmregP3
  port :vdd => [:ex5_parerr_latch, :vd]
  port :gnd => [:ex5_parerr_latch, :gd]
  port :clk => [:ex5_parerr_latch, :clk]
  port :rst => [:ex5_parerr_latch, :rst]
  port :tiup => [:ex5_parerr_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_parerr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_parerr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_parerr_latch, :d_mode]
  port :pc_sg_0 => [:ex5_parerr_latch, :sg]
  port :ex5_parerr_latch_delay_lclkr => [:ex5_parerr_latch, :delay_lclkr]
  port :ex5_parerr_latch_mpw1_b => [:ex5_parerr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_parerr_latch, :mpw2_b]
  port :ex5_parerr_latch_scin => [:ex5_parerr_latch, :scin]
  port :ex5_parerr_d => [:ex5_parerr_latch, :din]
  port [:ex5_parerr_latch, :scout] => :ex5_parerr_latch_scout
  port [:ex5_parerr_latch, :dout] => :ex5_parerr_q

  instance :ex5_fir_parerr_latch, TriRlmregP14
  port :vdd => [:ex5_fir_parerr_latch, :vd]
  port :gnd => [:ex5_fir_parerr_latch, :gd]
  port :clk => [:ex5_fir_parerr_latch, :clk]
  port :rst => [:ex5_fir_parerr_latch, :rst]
  port :tiup => [:ex5_fir_parerr_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_fir_parerr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_fir_parerr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_fir_parerr_latch, :d_mode]
  port :pc_sg_0 => [:ex5_fir_parerr_latch, :sg]
  port :ex5_fir_parerr_latch_delay_lclkr => [:ex5_fir_parerr_latch, :delay_lclkr]
  port :ex5_fir_parerr_latch_mpw1_b => [:ex5_fir_parerr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_fir_parerr_latch, :mpw2_b]
  port :ex5_fir_parerr_latch_scin => [:ex5_fir_parerr_latch, :scin]
  port :ex5_fir_parerr_d => [:ex5_fir_parerr_latch, :din]
  port [:ex5_fir_parerr_latch, :scout] => :ex5_fir_parerr_latch_scout
  port [:ex5_fir_parerr_latch, :dout] => :ex5_fir_parerr_q

  instance :ex5_fir_multihit_latch, TriRlmregP29
  port :vdd => [:ex5_fir_multihit_latch, :vd]
  port :gnd => [:ex5_fir_multihit_latch, :gd]
  port :clk => [:ex5_fir_multihit_latch, :clk]
  port :rst => [:ex5_fir_multihit_latch, :rst]
  port :tiup => [:ex5_fir_multihit_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_fir_multihit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_fir_multihit_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_fir_multihit_latch, :d_mode]
  port :pc_sg_0 => [:ex5_fir_multihit_latch, :sg]
  port :ex5_fir_multihit_latch_delay_lclkr => [:ex5_fir_multihit_latch, :delay_lclkr]
  port :ex5_fir_multihit_latch_mpw1_b => [:ex5_fir_multihit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_fir_multihit_latch, :mpw2_b]
  port :ex5_fir_multihit_latch_scin => [:ex5_fir_multihit_latch, :scin]
  port :ex5_fir_multihit_d => [:ex5_fir_multihit_latch, :din]
  port [:ex5_fir_multihit_latch, :scout] => :ex5_fir_multihit_latch_scout
  port [:ex5_fir_multihit_latch, :dout] => :ex5_fir_multihit_latch_dout

  instance :ex5_deen_latch, TriRlmregP3
  port :vdd => [:ex5_deen_latch, :vd]
  port :gnd => [:ex5_deen_latch, :gd]
  port :clk => [:ex5_deen_latch, :clk]
  port :rst => [:ex5_deen_latch, :rst]
  port :tiup => [:ex5_deen_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_deen_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_deen_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_deen_latch, :d_mode]
  port :pc_sg_0 => [:ex5_deen_latch, :sg]
  port :ex5_deen_latch_delay_lclkr => [:ex5_deen_latch, :delay_lclkr]
  port :ex5_deen_latch_mpw1_b => [:ex5_deen_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_deen_latch, :mpw2_b]
  port :ex5_deen_latch_scin => [:ex5_deen_latch, :scin]
  port :ex5_deen_d => [:ex5_deen_latch, :din]
  port [:ex5_deen_latch, :scout] => :ex5_deen_latch_scout
  port [:ex5_deen_latch, :dout] => :ex5_deen_latch_dout

  instance :ex5_hit_latch, TriRlmlatchP
  port :vdd => [:ex5_hit_latch, :vd]
  port :gnd => [:ex5_hit_latch, :gd]
  port :clk => [:ex5_hit_latch, :clk]
  port :rst => [:ex5_hit_latch, :rst]
  port :tiup => [:ex5_hit_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_hit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_hit_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_hit_latch, :d_mode]
  port :pc_sg_0 => [:ex5_hit_latch, :sg]
  port :ex5_hit_latch_delay_lclkr => [:ex5_hit_latch, :delay_lclkr]
  port :ex5_hit_latch_mpw1_b => [:ex5_hit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_hit_latch, :mpw2_b]
  port :ex5_hit_latch_scin => [:ex5_hit_latch, :scin]
  port :ex5_hit_d => [:ex5_hit_latch, :din]
  port [:ex5_hit_latch, :scout] => :ex5_hit_latch_scout
  port [:ex5_hit_latch, :dout] => :ex5_hit_q

  instance :ex6_deen_latch, TriRlmregP3
  port :vdd => [:ex6_deen_latch, :vd]
  port :gnd => [:ex6_deen_latch, :gd]
  port :clk => [:ex6_deen_latch, :clk]
  port :rst => [:ex6_deen_latch, :rst]
  port :tiup => [:ex6_deen_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_deen_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_deen_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_deen_latch, :d_mode]
  port :pc_sg_0 => [:ex6_deen_latch, :sg]
  port :ex6_deen_latch_delay_lclkr => [:ex6_deen_latch, :delay_lclkr]
  port :ex6_deen_latch_mpw1_b => [:ex6_deen_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_deen_latch, :mpw2_b]
  port :ex6_deen_latch_scin => [:ex6_deen_latch, :scin]
  port :ex6_deen_d => [:ex6_deen_latch, :din]
  port [:ex6_deen_latch, :scout] => :ex6_deen_latch_scout
  port [:ex6_deen_latch, :dout] => :ex6_deen_latch_dout

  instance :ex6_hit_latch, TriRlmlatchP
  port :vdd => [:ex6_hit_latch, :vd]
  port :gnd => [:ex6_hit_latch, :gd]
  port :clk => [:ex6_hit_latch, :clk]
  port :rst => [:ex6_hit_latch, :rst]
  port :tiup => [:ex6_hit_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_hit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_hit_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_hit_latch, :d_mode]
  port :pc_sg_0 => [:ex6_hit_latch, :sg]
  port :ex6_hit_latch_delay_lclkr => [:ex6_hit_latch, :delay_lclkr]
  port :ex6_hit_latch_mpw1_b => [:ex6_hit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_hit_latch, :mpw2_b]
  port :ex6_hit_latch_scin => [:ex6_hit_latch, :scin]
  port :ex6_hit_d => [:ex6_hit_latch, :din]
  port [:ex6_hit_latch, :scout] => :ex6_hit_latch_scout
  port [:ex6_hit_latch, :dout] => :ex6_hit_q

  instance :ex7_deen_latch, TriRlmregP3
  port :vdd => [:ex7_deen_latch, :vd]
  port :gnd => [:ex7_deen_latch, :gd]
  port :clk => [:ex7_deen_latch, :clk]
  port :rst => [:ex7_deen_latch, :rst]
  port :tiup => [:ex7_deen_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_deen_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_deen_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_deen_latch, :d_mode]
  port :pc_sg_0 => [:ex7_deen_latch, :sg]
  port :ex7_deen_latch_delay_lclkr => [:ex7_deen_latch, :delay_lclkr]
  port :ex7_deen_latch_mpw1_b => [:ex7_deen_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_deen_latch, :mpw2_b]
  port :ex7_deen_latch_scin => [:ex7_deen_latch, :scin]
  port :ex7_deen_d => [:ex7_deen_latch, :din]
  port [:ex7_deen_latch, :scout] => :ex7_deen_latch_scout
  port [:ex7_deen_latch, :dout] => :ex7_deen_latch_dout

  instance :ex7_hit_latch, TriRlmlatchP
  port :vdd => [:ex7_hit_latch, :vd]
  port :gnd => [:ex7_hit_latch, :gd]
  port :clk => [:ex7_hit_latch, :clk]
  port :rst => [:ex7_hit_latch, :rst]
  port :tiup => [:ex7_hit_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_hit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_hit_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_hit_latch, :d_mode]
  port :pc_sg_0 => [:ex7_hit_latch, :sg]
  port :ex7_hit_latch_delay_lclkr => [:ex7_hit_latch, :delay_lclkr]
  port :ex7_hit_latch_mpw1_b => [:ex7_hit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_hit_latch, :mpw2_b]
  port :ex7_hit_latch_scin => [:ex7_hit_latch, :scin]
  port :ex7_hit_d => [:ex7_hit_latch, :din]
  port [:ex7_hit_latch, :scout] => :ex7_hit_latch_scout
  port [:ex7_hit_latch, :dout] => :ex7_hit_q

  instance :barrier_done_latch, TriRlmregP29
  port :vdd => [:barrier_done_latch, :vd]
  port :gnd => [:barrier_done_latch, :gd]
  port :clk => [:barrier_done_latch, :clk]
  port :rst => [:barrier_done_latch, :rst]
  port :tiup => [:barrier_done_latch, :act]
  port :pc_func_slp_sl_force => [:barrier_done_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:barrier_done_latch, :thold_b]
  port :lcb_d_mode_dc => [:barrier_done_latch, :d_mode]
  port :pc_sg_0 => [:barrier_done_latch, :sg]
  port :barrier_done_latch_delay_lclkr => [:barrier_done_latch, :delay_lclkr]
  port :barrier_done_latch_mpw1_b => [:barrier_done_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:barrier_done_latch, :mpw2_b]
  port :barrier_done_latch_scin => [:barrier_done_latch, :scin]
  port :barrier_done_d => [:barrier_done_latch, :din]
  port [:barrier_done_latch, :scout] => :barrier_done_latch_scout
  port [:barrier_done_latch, :dout] => :barrier_done_latch_dout

  instance :mmucr1_latch, TriRlmregP15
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

  instance :entry_valid_latch, TriRlmregP26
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

  instance :entry_match_latch, TriRlmregP26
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

  instance :watermark_latch, TriRlmregP226
  port :vdd => [:watermark_latch, :vd]
  port :gnd => [:watermark_latch, :gd]
  port :clk => [:watermark_latch, :clk]
  port :rst => [:watermark_latch, :rst]
  port :tiup => [:watermark_latch, :act]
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

  instance :mmucr1_b0_cpy_latch, TriRlmlatchP
  port :vdd => [:mmucr1_b0_cpy_latch, :vd]
  port :gnd => [:mmucr1_b0_cpy_latch, :gd]
  port :clk => [:mmucr1_b0_cpy_latch, :clk]
  port :rst => [:mmucr1_b0_cpy_latch, :rst]
  port :tiup => [:mmucr1_b0_cpy_latch, :act]
  port :pc_func_slp_sl_force => [:mmucr1_b0_cpy_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mmucr1_b0_cpy_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmucr1_b0_cpy_latch, :d_mode]
  port :pc_sg_0 => [:mmucr1_b0_cpy_latch, :sg]
  port :mmucr1_b0_cpy_latch_delay_lclkr => [:mmucr1_b0_cpy_latch, :delay_lclkr]
  port :mmucr1_b0_cpy_latch_mpw1_b => [:mmucr1_b0_cpy_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmucr1_b0_cpy_latch, :mpw2_b]
  port :mmucr1_b0_cpy_latch_scin => [:mmucr1_b0_cpy_latch, :scin]
  port :mmucr1_b0_cpy_d => [:mmucr1_b0_cpy_latch, :din]
  port [:mmucr1_b0_cpy_latch, :scout] => :mmucr1_b0_cpy_latch_scout
  port [:mmucr1_b0_cpy_latch, :dout] => :mmucr1_b0_cpy_q

  instance :lru_rmt_vec_latch, TriRlmregP26
  port :vdd => [:lru_rmt_vec_latch, :vd]
  port :gnd => [:lru_rmt_vec_latch, :gd]
  port :clk => [:lru_rmt_vec_latch, :clk]
  port :rst => [:lru_rmt_vec_latch, :rst]
  port :tiup => [:lru_rmt_vec_latch, :act]
  port :pc_func_slp_sl_force => [:lru_rmt_vec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lru_rmt_vec_latch, :thold_b]
  port :lcb_d_mode_dc => [:lru_rmt_vec_latch, :d_mode]
  port :pc_sg_0 => [:lru_rmt_vec_latch, :sg]
  port :lru_rmt_vec_latch_delay_lclkr => [:lru_rmt_vec_latch, :delay_lclkr]
  port :lru_rmt_vec_latch_mpw1_b => [:lru_rmt_vec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lru_rmt_vec_latch, :mpw2_b]
  port :lru_rmt_vec_latch_scin => [:lru_rmt_vec_latch, :scin]
  port :lru_rmt_vec_d => [:lru_rmt_vec_latch, :din]
  port [:lru_rmt_vec_latch, :scout] => :lru_rmt_vec_latch_scout
  port [:lru_rmt_vec_latch, :dout] => :lru_rmt_vec_q

  instance :eptr_latch, TriRlmregP19
  port :vdd => [:eptr_latch, :vd]
  port :gnd => [:eptr_latch, :gd]
  port :clk => [:eptr_latch, :clk]
  port :rst => [:eptr_latch, :rst]
  port :tiup => [:eptr_latch, :act]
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

  instance :lru_latch, TriRlmregP224
  port :vdd => [:lru_latch, :vd]
  port :gnd => [:lru_latch, :gd]
  port :clk => [:lru_latch, :clk]
  port :rst => [:lru_latch, :rst]
  port :tiup => [:lru_latch, :act]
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
  port :tiup => [:lru_update_event_latch, :act]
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

  instance :lru_debug_latch, TriRlmregP227
  port :vdd => [:lru_debug_latch, :vd]
  port :gnd => [:lru_debug_latch, :gd]
  port :clk => [:lru_debug_latch, :clk]
  port :rst => [:lru_debug_latch, :rst]
  port :tiup => [:lru_debug_latch, :act]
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
  port :snoop_act => [:snoop_attr_latch, :act]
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
  port :snoop_act => [:snoop_addr_latch, :act]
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

  instance :ex3_epn_latch, TriRlmregP56
  port :vdd => [:ex3_epn_latch, :vd]
  port :gnd => [:ex3_epn_latch, :gd]
  port :clk => [:ex3_epn_latch, :clk]
  port :rst => [:ex3_epn_latch, :rst]
  port :ex2_stg_act_q => [:ex3_epn_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_epn_latch, :d_mode]
  port :pc_sg_0 => [:ex3_epn_latch, :sg]
  port :ex3_epn_latch_delay_lclkr => [:ex3_epn_latch, :delay_lclkr]
  port :ex3_epn_latch_mpw1_b => [:ex3_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_epn_latch, :mpw2_b]
  port :ex3_epn_latch_scin => [:ex3_epn_latch, :scin]
  port :ex3_epn_d => [:ex3_epn_latch, :din]
  port [:ex3_epn_latch, :scout] => :ex3_epn_latch_scout
  port [:ex3_epn_latch, :dout] => :ex3_epn_q

  instance :ex4_epn_latch, TriRlmregP56
  port :vdd => [:ex4_epn_latch, :vd]
  port :gnd => [:ex4_epn_latch, :gd]
  port :clk => [:ex4_epn_latch, :clk]
  port :rst => [:ex4_epn_latch, :rst]
  port :ex3_stg_act_q => [:ex4_epn_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_epn_latch, :d_mode]
  port :pc_sg_0 => [:ex4_epn_latch, :sg]
  port :ex4_epn_latch_delay_lclkr => [:ex4_epn_latch, :delay_lclkr]
  port :ex4_epn_latch_mpw1_b => [:ex4_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_epn_latch, :mpw2_b]
  port :ex4_epn_latch_scin => [:ex4_epn_latch, :scin]
  port :ex3_epn_q => [:ex4_epn_latch, :din]
  port [:ex4_epn_latch, :scout] => :ex4_epn_latch_scout
  port [:ex4_epn_latch, :dout] => :ex4_epn_q

  instance :ex5_epn_latch, TriRlmregP56
  port :vdd => [:ex5_epn_latch, :vd]
  port :gnd => [:ex5_epn_latch, :gd]
  port :clk => [:ex5_epn_latch, :clk]
  port :rst => [:ex5_epn_latch, :rst]
  port :ex4_stg_act_q => [:ex5_epn_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_epn_latch, :d_mode]
  port :pc_sg_0 => [:ex5_epn_latch, :sg]
  port :ex5_epn_latch_delay_lclkr => [:ex5_epn_latch, :delay_lclkr]
  port :ex5_epn_latch_mpw1_b => [:ex5_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_epn_latch, :mpw2_b]
  port :ex5_epn_latch_scin => [:ex5_epn_latch, :scin]
  port :ex4_epn_q => [:ex5_epn_latch, :din]
  port [:ex5_epn_latch, :scout] => :ex5_epn_latch_scout
  port [:ex5_epn_latch, :dout] => :ex5_epn_q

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

  instance :pc_xu_init_reset_latch, TriRlmlatchP
  port :vdd => [:pc_xu_init_reset_latch, :vd]
  port :gnd => [:pc_xu_init_reset_latch, :gd]
  port :clk => [:pc_xu_init_reset_latch, :clk]
  port :rst => [:pc_xu_init_reset_latch, :rst]
  port :tiup => [:pc_xu_init_reset_latch, :act]
  port :pc_func_slp_sl_force => [:pc_xu_init_reset_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:pc_xu_init_reset_latch, :thold_b]
  port :lcb_d_mode_dc => [:pc_xu_init_reset_latch, :d_mode]
  port :pc_sg_0 => [:pc_xu_init_reset_latch, :sg]
  port :pc_xu_init_reset_latch_delay_lclkr => [:pc_xu_init_reset_latch, :delay_lclkr]
  port :pc_xu_init_reset_latch_mpw1_b => [:pc_xu_init_reset_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pc_xu_init_reset_latch, :mpw2_b]
  port :pc_xu_init_reset_latch_scin => [:pc_xu_init_reset_latch, :scin]
  port :pc_xu_init_reset => [:pc_xu_init_reset_latch, :din]
  port [:pc_xu_init_reset_latch, :scout] => :pc_xu_init_reset_latch_scout
  port [:pc_xu_init_reset_latch, :dout] => :pc_xu_init_reset_q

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

  instance :tlb_rel_emq_latch, TriRlmregP14
  port :vdd => [:tlb_rel_emq_latch, :vd]
  port :gnd => [:tlb_rel_emq_latch, :gd]
  port :clk => [:tlb_rel_emq_latch, :clk]
  port :rst => [:tlb_rel_emq_latch, :rst]
  port :tlb_rel_act => [:tlb_rel_emq_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_rel_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_rel_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_rel_emq_latch, :d_mode]
  port :pc_sg_0 => [:tlb_rel_emq_latch, :sg]
  port :tlb_rel_emq_latch_delay_lclkr => [:tlb_rel_emq_latch, :delay_lclkr]
  port :tlb_rel_emq_latch_mpw1_b => [:tlb_rel_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_rel_emq_latch, :mpw2_b]
  port :tlb_rel_emq_latch_scin => [:tlb_rel_emq_latch, :scin]
  port :tlb_rel_emq_d => [:tlb_rel_emq_latch, :din]
  port [:tlb_rel_emq_latch, :scout] => :tlb_rel_emq_latch_scout
  port [:tlb_rel_emq_latch, :dout] => :tlb_rel_emq_q

  instance :eplc_wr_latch, TriRlmregP22
  port :vdd => [:eplc_wr_latch, :vd]
  port :gnd => [:eplc_wr_latch, :gd]
  port :clk => [:eplc_wr_latch, :clk]
  port :rst => [:eplc_wr_latch, :rst]
  port :tiup => [:eplc_wr_latch, :act]
  port :pc_func_slp_sl_force => [:eplc_wr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eplc_wr_latch, :thold_b]
  port :lcb_d_mode_dc => [:eplc_wr_latch, :d_mode]
  port :pc_sg_0 => [:eplc_wr_latch, :sg]
  port :eplc_wr_latch_delay_lclkr => [:eplc_wr_latch, :delay_lclkr]
  port :eplc_wr_latch_mpw1_b => [:eplc_wr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eplc_wr_latch, :mpw2_b]
  port :eplc_wr_latch_scin => [:eplc_wr_latch, :scin]
  port :eplc_wr_d => [:eplc_wr_latch, :din]
  port [:eplc_wr_latch, :scout] => :eplc_wr_latch_scout
  port [:eplc_wr_latch, :dout] => :eplc_wr_q

  instance :epsc_wr_latch, TriRlmregP22
  port :vdd => [:epsc_wr_latch, :vd]
  port :gnd => [:epsc_wr_latch, :gd]
  port :clk => [:epsc_wr_latch, :clk]
  port :rst => [:epsc_wr_latch, :rst]
  port :tiup => [:epsc_wr_latch, :act]
  port :pc_func_slp_sl_force => [:epsc_wr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:epsc_wr_latch, :thold_b]
  port :lcb_d_mode_dc => [:epsc_wr_latch, :d_mode]
  port :pc_sg_0 => [:epsc_wr_latch, :sg]
  port :epsc_wr_latch_delay_lclkr => [:epsc_wr_latch, :delay_lclkr]
  port :epsc_wr_latch_mpw1_b => [:epsc_wr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:epsc_wr_latch, :mpw2_b]
  port :epsc_wr_latch_scin => [:epsc_wr_latch, :scin]
  port :epsc_wr_d => [:epsc_wr_latch, :din]
  port [:epsc_wr_latch, :scout] => :epsc_wr_latch_scout
  port [:epsc_wr_latch, :dout] => :epsc_wr_q

  instance :ccr2_frat_paranoia_latch, TriRlmregP32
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

  instance :clkg_ctl_override_latch, TriRlmlatchP
  port :vdd => [:clkg_ctl_override_latch, :vd]
  port :gnd => [:clkg_ctl_override_latch, :gd]
  port :clk => [:clkg_ctl_override_latch, :clk]
  port :rst => [:clkg_ctl_override_latch, :rst]
  port :tiup => [:clkg_ctl_override_latch, :act]
  port :pc_func_slp_sl_force => [:clkg_ctl_override_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:clkg_ctl_override_latch, :thold_b]
  port :lcb_d_mode_dc => [:clkg_ctl_override_latch, :d_mode]
  port :pc_sg_0 => [:clkg_ctl_override_latch, :sg]
  port :clkg_ctl_override_latch_delay_lclkr => [:clkg_ctl_override_latch, :delay_lclkr]
  port :clkg_ctl_override_latch_mpw1_b => [:clkg_ctl_override_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:clkg_ctl_override_latch, :mpw2_b]
  port :clkg_ctl_override_latch_scin => [:clkg_ctl_override_latch, :scin]
  port :clkg_ctl_override_d => [:clkg_ctl_override_latch, :din]
  port [:clkg_ctl_override_latch, :scout] => :clkg_ctl_override_latch_scout
  port [:clkg_ctl_override_latch, :dout] => :clkg_ctl_override_q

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

  instance :snoopp_act_latch, TriRlmlatchP
  port :vdd => [:snoopp_act_latch, :vd]
  port :gnd => [:snoopp_act_latch, :gd]
  port :clk => [:snoopp_act_latch, :clk]
  port :rst => [:snoopp_act_latch, :rst]
  port :tiup => [:snoopp_act_latch, :act]
  port :pc_func_slp_sl_force => [:snoopp_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoopp_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoopp_act_latch, :d_mode]
  port :pc_sg_0 => [:snoopp_act_latch, :sg]
  port :snoopp_act_latch_delay_lclkr => [:snoopp_act_latch, :delay_lclkr]
  port :snoopp_act_latch_mpw1_b => [:snoopp_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoopp_act_latch, :mpw2_b]
  port :snoopp_act_latch_scin => [:snoopp_act_latch, :scin]
  port :mm_lq_snoop_coming => [:snoopp_act_latch, :din]
  port [:snoopp_act_latch, :scout] => :snoopp_act_latch_scout
  port [:snoopp_act_latch, :dout] => :snoopp_act_q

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
  port :an_ac_grffence_en_dc => [:an_ac_grffence_en_dc_latch, :din]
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
  port :spare_a_q => [:spare_a_latch, :din]
  port [:spare_a_latch, :scout] => :spare_a_latch_scout
  port [:spare_a_latch, :dout] => :spare_a_q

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
  port :spare_b_q => [:spare_b_latch, :din]
  port [:spare_b_latch, :scout] => :spare_b_latch_scout
  port [:spare_b_latch, :dout] => :spare_b_q

  instance :csync_val_latch, TriRlmregP13
  port :vdd => [:csync_val_latch, :vd]
  port :gnd => [:csync_val_latch, :gd]
  port :clk => [:csync_val_latch, :clk]
  port :rst => [:csync_val_latch, :rst]
  port :tiup => [:csync_val_latch, :act]
  port :pc_func_slp_sl_force => [:csync_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:csync_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:csync_val_latch, :d_mode]
  port :pc_sg_0 => [:csync_val_latch, :sg]
  port :csync_val_latch_delay_lclkr => [:csync_val_latch, :delay_lclkr]
  port :csync_val_latch_mpw1_b => [:csync_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:csync_val_latch, :mpw2_b]
  port :csync_val_latch_scin => [:csync_val_latch, :scin]
  port :csync_val_d => [:csync_val_latch, :din]
  port [:csync_val_latch, :scout] => :csync_val_latch_scout
  port [:csync_val_latch, :dout] => :csync_val_q

  instance :isync_val_latch, TriRlmregP13
  port :vdd => [:isync_val_latch, :vd]
  port :gnd => [:isync_val_latch, :gd]
  port :clk => [:isync_val_latch, :clk]
  port :rst => [:isync_val_latch, :rst]
  port :tiup => [:isync_val_latch, :act]
  port :pc_func_slp_sl_force => [:isync_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:isync_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:isync_val_latch, :d_mode]
  port :pc_sg_0 => [:isync_val_latch, :sg]
  port :isync_val_latch_delay_lclkr => [:isync_val_latch, :delay_lclkr]
  port :isync_val_latch_mpw1_b => [:isync_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:isync_val_latch, :mpw2_b]
  port :isync_val_latch_scin => [:isync_val_latch, :scin]
  port :isync_val_d => [:isync_val_latch, :din]
  port [:isync_val_latch, :scout] => :isync_val_latch_scout
  port [:isync_val_latch, :dout] => :isync_val_q

  instance :rel_val_latch, TriRlmregP14
  port :vdd => [:rel_val_latch, :vd]
  port :gnd => [:rel_val_latch, :gd]
  port :clk => [:rel_val_latch, :clk]
  port :rst => [:rel_val_latch, :rst]
  port :tiup => [:rel_val_latch, :act]
  port :pc_func_slp_sl_force => [:rel_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rel_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rel_val_latch, :d_mode]
  port :pc_sg_0 => [:rel_val_latch, :sg]
  port :rel_val_latch_delay_lclkr => [:rel_val_latch, :delay_lclkr]
  port :rel_val_latch_mpw1_b => [:rel_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rel_val_latch, :mpw2_b]
  port :rel_val_latch_scin => [:rel_val_latch, :scin]
  port :rel_val_d => [:rel_val_latch, :din]
  port [:rel_val_latch, :scout] => :rel_val_latch_scout
  port [:rel_val_latch, :dout] => :rel_val_q

  instance :rel_hit_latch, TriRlmlatchP
  port :vdd => [:rel_hit_latch, :vd]
  port :gnd => [:rel_hit_latch, :gd]
  port :clk => [:rel_hit_latch, :clk]
  port :rst => [:rel_hit_latch, :rst]
  port :tiup => [:rel_hit_latch, :act]
  port :pc_func_slp_sl_force => [:rel_hit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rel_hit_latch, :thold_b]
  port :lcb_d_mode_dc => [:rel_hit_latch, :d_mode]
  port :pc_sg_0 => [:rel_hit_latch, :sg]
  port :rel_hit_latch_delay_lclkr => [:rel_hit_latch, :delay_lclkr]
  port :rel_hit_latch_mpw1_b => [:rel_hit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rel_hit_latch, :mpw2_b]
  port :rel_hit_latch_scin => [:rel_hit_latch, :scin]
  port :rel_hit_d => [:rel_hit_latch, :din]
  port [:rel_hit_latch, :scout] => :rel_hit_latch_scout
  port [:rel_hit_latch, :dout] => :rel_hit_q

  instance :rel_data_latch, TriRlmregP93
  port :vdd => [:rel_data_latch, :vd]
  port :gnd => [:rel_data_latch, :gd]
  port :clk => [:rel_data_latch, :clk]
  port :rst => [:rel_data_latch, :rst]
  port :tlb_rel_act => [:rel_data_latch, :act]
  port :pc_func_slp_sl_force => [:rel_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rel_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:rel_data_latch, :d_mode]
  port :pc_sg_0 => [:rel_data_latch, :sg]
  port :rel_data_latch_delay_lclkr => [:rel_data_latch, :delay_lclkr]
  port :rel_data_latch_mpw1_b => [:rel_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rel_data_latch, :mpw2_b]
  port :rel_data_latch_scin => [:rel_data_latch, :scin]
  port :rel_data_d => [:rel_data_latch, :din]
  port [:rel_data_latch, :scout] => :rel_data_latch_scout
  port [:rel_data_latch, :dout] => :rel_data_q

  instance :rel_emq_latch, TriRlmregP14
  port :vdd => [:rel_emq_latch, :vd]
  port :gnd => [:rel_emq_latch, :gd]
  port :clk => [:rel_emq_latch, :clk]
  port :rst => [:rel_emq_latch, :rst]
  port :tlb_rel_act => [:rel_emq_latch, :act]
  port :pc_func_slp_sl_force => [:rel_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rel_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:rel_emq_latch, :d_mode]
  port :pc_sg_0 => [:rel_emq_latch, :sg]
  port :rel_emq_latch_delay_lclkr => [:rel_emq_latch, :delay_lclkr]
  port :rel_emq_latch_mpw1_b => [:rel_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rel_emq_latch, :mpw2_b]
  port :rel_emq_latch_scin => [:rel_emq_latch, :scin]
  port :rel_emq_d => [:rel_emq_latch, :din]
  port [:rel_emq_latch, :scout] => :rel_emq_latch_scout
  port [:rel_emq_latch, :dout] => :rel_emq_q

  instance :rel_int_upd_val_latch, TriRlmregP14
  port :vdd => [:rel_int_upd_val_latch, :vd]
  port :gnd => [:rel_int_upd_val_latch, :gd]
  port :clk => [:rel_int_upd_val_latch, :clk]
  port :rst => [:rel_int_upd_val_latch, :rst]
  port :tlb_rel_act => [:rel_int_upd_val_latch, :act]
  port :pc_func_slp_sl_force => [:rel_int_upd_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rel_int_upd_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rel_int_upd_val_latch, :d_mode]
  port :pc_sg_0 => [:rel_int_upd_val_latch, :sg]
  port :rel_int_upd_val_latch_delay_lclkr => [:rel_int_upd_val_latch, :delay_lclkr]
  port :rel_int_upd_val_latch_mpw1_b => [:rel_int_upd_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rel_int_upd_val_latch, :mpw2_b]
  port :rel_int_upd_val_latch_scin => [:rel_int_upd_val_latch, :scin]
  port :rel_int_upd_val_d => [:rel_int_upd_val_latch, :din]
  port [:rel_int_upd_val_latch, :scout] => :rel_int_upd_val_latch_scout
  port [:rel_int_upd_val_latch, :dout] => :rel_int_upd_val_q

  instance :epsc_wr_val_latch, TriRlmregP29
  port :vdd => [:epsc_wr_val_latch, :vd]
  port :gnd => [:epsc_wr_val_latch, :gd]
  port :clk => [:epsc_wr_val_latch, :clk]
  port :rst => [:epsc_wr_val_latch, :rst]
  port :tiup => [:epsc_wr_val_latch, :act]
  port :pc_func_slp_sl_force => [:epsc_wr_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:epsc_wr_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:epsc_wr_val_latch, :d_mode]
  port :pc_sg_0 => [:epsc_wr_val_latch, :sg]
  port :epsc_wr_val_latch_delay_lclkr => [:epsc_wr_val_latch, :delay_lclkr]
  port :epsc_wr_val_latch_mpw1_b => [:epsc_wr_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:epsc_wr_val_latch, :mpw2_b]
  port :epsc_wr_val_latch_scin => [:epsc_wr_val_latch, :scin]
  port :epsc_wr_val_d => [:epsc_wr_val_latch, :din]
  port [:epsc_wr_val_latch, :scout] => :epsc_wr_val_latch_scout
  port [:epsc_wr_val_latch, :dout] => :epsc_wr_val_q

  instance :eplc_wr_val_latch, TriRlmregP29
  port :vdd => [:eplc_wr_val_latch, :vd]
  port :gnd => [:eplc_wr_val_latch, :gd]
  port :clk => [:eplc_wr_val_latch, :clk]
  port :rst => [:eplc_wr_val_latch, :rst]
  port :tiup => [:eplc_wr_val_latch, :act]
  port :pc_func_slp_sl_force => [:eplc_wr_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eplc_wr_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:eplc_wr_val_latch, :d_mode]
  port :pc_sg_0 => [:eplc_wr_val_latch, :sg]
  port :eplc_wr_val_latch_delay_lclkr => [:eplc_wr_val_latch, :delay_lclkr]
  port :eplc_wr_val_latch_mpw1_b => [:eplc_wr_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eplc_wr_val_latch, :mpw2_b]
  port :eplc_wr_val_latch_scin => [:eplc_wr_val_latch, :scin]
  port :eplc_wr_val_d => [:eplc_wr_val_latch, :din]
  port [:eplc_wr_val_latch, :scout] => :eplc_wr_val_latch_scout
  port [:eplc_wr_val_latch, :dout] => :eplc_wr_val_q

  instance :rv1_binv_val_latch, TriRlmlatchP
  port :vdd => [:rv1_binv_val_latch, :vd]
  port :gnd => [:rv1_binv_val_latch, :gd]
  port :clk => [:rv1_binv_val_latch, :clk]
  port :rst => [:rv1_binv_val_latch, :rst]
  port :tiup => [:rv1_binv_val_latch, :act]
  port :pc_func_slp_sl_force => [:rv1_binv_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rv1_binv_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rv1_binv_val_latch, :d_mode]
  port :pc_sg_0 => [:rv1_binv_val_latch, :sg]
  port :rv1_binv_val_latch_delay_lclkr => [:rv1_binv_val_latch, :delay_lclkr]
  port :rv1_binv_val_latch_mpw1_b => [:rv1_binv_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rv1_binv_val_latch, :mpw2_b]
  port :rv1_binv_val_latch_scin => [:rv1_binv_val_latch, :scin]
  port :rv1_binv_val_d => [:rv1_binv_val_latch, :din]
  port [:rv1_binv_val_latch, :scout] => :rv1_binv_val_latch_scout
  port [:rv1_binv_val_latch, :dout] => :rv1_binv_val_q

  instance :snoopp_val_latch, TriRlmlatchP
  port :vdd => [:snoopp_val_latch, :vd]
  port :gnd => [:snoopp_val_latch, :gd]
  port :clk => [:snoopp_val_latch, :clk]
  port :rst => [:snoopp_val_latch, :rst]
  port :tiup => [:snoopp_val_latch, :act]
  port :pc_func_slp_sl_force => [:snoopp_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoopp_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoopp_val_latch, :d_mode]
  port :pc_sg_0 => [:snoopp_val_latch, :sg]
  port :snoopp_val_latch_delay_lclkr => [:snoopp_val_latch, :delay_lclkr]
  port :snoopp_val_latch_mpw1_b => [:snoopp_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoopp_val_latch, :mpw2_b]
  port :snoopp_val_latch_scin => [:snoopp_val_latch, :scin]
  port :snoopp_val_d => [:snoopp_val_latch, :din]
  port [:snoopp_val_latch, :scout] => :snoopp_val_latch_scout
  port [:snoopp_val_latch, :dout] => :snoopp_val_q

  instance :snoopp_attr_latch, TriRlmregP57
  port :vdd => [:snoopp_attr_latch, :vd]
  port :gnd => [:snoopp_attr_latch, :gd]
  port :clk => [:snoopp_attr_latch, :clk]
  port :rst => [:snoopp_attr_latch, :rst]
  port :snoopp_act => [:snoopp_attr_latch, :act]
  port :pc_func_slp_sl_force => [:snoopp_attr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoopp_attr_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoopp_attr_latch, :d_mode]
  port :pc_sg_0 => [:snoopp_attr_latch, :sg]
  port :snoopp_attr_latch_delay_lclkr => [:snoopp_attr_latch, :delay_lclkr]
  port :snoopp_attr_latch_mpw1_b => [:snoopp_attr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoopp_attr_latch, :mpw2_b]
  port :snoopp_attr_latch_scin => [:snoopp_attr_latch, :scin]
  port :snoopp_attr_d => [:snoopp_attr_latch, :din]
  port [:snoopp_attr_latch, :scout] => :snoopp_attr_latch_scout
  port [:snoopp_attr_latch, :dout] => :snoopp_attr_q

  instance :snoopp_vpn_latch, TriRlmregP56
  port :vdd => [:snoopp_vpn_latch, :vd]
  port :gnd => [:snoopp_vpn_latch, :gd]
  port :clk => [:snoopp_vpn_latch, :clk]
  port :rst => [:snoopp_vpn_latch, :rst]
  port :snoopp_act => [:snoopp_vpn_latch, :act]
  port :pc_func_slp_sl_force => [:snoopp_vpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:snoopp_vpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:snoopp_vpn_latch, :d_mode]
  port :pc_sg_0 => [:snoopp_vpn_latch, :sg]
  port :snoopp_vpn_latch_delay_lclkr => [:snoopp_vpn_latch, :delay_lclkr]
  port :snoopp_vpn_latch_mpw1_b => [:snoopp_vpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:snoopp_vpn_latch, :mpw2_b]
  port :snoopp_vpn_latch_scin => [:snoopp_vpn_latch, :scin]
  port :snoopp_vpn_d => [:snoopp_vpn_latch, :din]
  port [:snoopp_vpn_latch, :scout] => :snoopp_vpn_latch_scout
  port [:snoopp_vpn_latch, :dout] => :snoopp_vpn_q

  instance :ttype_val_latch, TriRlmregP29
  port :vdd => [:ttype_val_latch, :vd]
  port :gnd => [:ttype_val_latch, :gd]
  port :clk => [:ttype_val_latch, :clk]
  port :rst => [:ttype_val_latch, :rst]
  port :tiup => [:ttype_val_latch, :act]
  port :pc_func_slp_sl_force => [:ttype_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ttype_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ttype_val_latch, :d_mode]
  port :pc_sg_0 => [:ttype_val_latch, :sg]
  port :ttype_val_latch_delay_lclkr => [:ttype_val_latch, :delay_lclkr]
  port :ttype_val_latch_mpw1_b => [:ttype_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ttype_val_latch, :mpw2_b]
  port :ttype_val_latch_scin => [:ttype_val_latch, :scin]
  port :ttype_val_d => [:ttype_val_latch, :din]
  port [:ttype_val_latch, :scout] => :ttype_val_latch_scout
  port [:ttype_val_latch, :dout] => :ttype_val_q

  instance :ttype_latch, TriRlmregP14
  port :vdd => [:ttype_latch, :vd]
  port :gnd => [:ttype_latch, :gd]
  port :clk => [:ttype_latch, :clk]
  port :rst => [:ttype_latch, :rst]
  port :tiup => [:ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ttype_latch, :d_mode]
  port :pc_sg_0 => [:ttype_latch, :sg]
  port :ttype_latch_delay_lclkr => [:ttype_latch, :delay_lclkr]
  port :ttype_latch_mpw1_b => [:ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ttype_latch, :mpw2_b]
  port :ttype_latch_scin => [:ttype_latch, :scin]
  port :ttype_d => [:ttype_latch, :din]
  port [:ttype_latch, :scout] => :ttype_latch_scout
  port [:ttype_latch, :dout] => :ttype_q

  instance :ws_latch, TriRlmregP13
  port :vdd => [:ws_latch, :vd]
  port :gnd => [:ws_latch, :gd]
  port :clk => [:ws_latch, :clk]
  port :rst => [:ws_latch, :rst]
  port :tiup => [:ws_latch, :act]
  port :pc_func_slp_sl_force => [:ws_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ws_latch, :thold_b]
  port :lcb_d_mode_dc => [:ws_latch, :d_mode]
  port :pc_sg_0 => [:ws_latch, :sg]
  port :ws_latch_delay_lclkr => [:ws_latch, :delay_lclkr]
  port :ws_latch_mpw1_b => [:ws_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ws_latch, :mpw2_b]
  port :ws_latch_scin => [:ws_latch, :scin]
  port :ws_d => [:ws_latch, :din]
  port [:ws_latch, :scout] => :ws_latch_scout
  port [:ws_latch, :dout] => :ws_q

  instance :ra_entry_latch, TriRlmregP19
  port :vdd => [:ra_entry_latch, :vd]
  port :gnd => [:ra_entry_latch, :gd]
  port :clk => [:ra_entry_latch, :clk]
  port :rst => [:ra_entry_latch, :rst]
  port :tiup => [:ra_entry_latch, :act]
  port :pc_func_slp_sl_force => [:ra_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ra_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:ra_entry_latch, :d_mode]
  port :pc_sg_0 => [:ra_entry_latch, :sg]
  port :ra_entry_latch_delay_lclkr => [:ra_entry_latch, :delay_lclkr]
  port :ra_entry_latch_mpw1_b => [:ra_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ra_entry_latch, :mpw2_b]
  port :ra_entry_latch_scin => [:ra_entry_latch, :scin]
  port :ra_entry_d => [:ra_entry_latch, :din]
  port [:ra_entry_latch, :scout] => :ra_entry_latch_scout
  port [:ra_entry_latch, :dout] => :ra_entry_q

  instance :rs_data_latch, TriRlmregP
  port :vdd => [:rs_data_latch, :vd]
  port :gnd => [:rs_data_latch, :gd]
  port :clk => [:rs_data_latch, :clk]
  port :rst => [:rs_data_latch, :rst]
  port :tiup => [:rs_data_latch, :act]
  port :pc_func_slp_sl_force => [:rs_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rs_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:rs_data_latch, :d_mode]
  port :pc_sg_0 => [:rs_data_latch, :sg]
  port :rs_data_latch_delay_lclkr => [:rs_data_latch, :delay_lclkr]
  port :rs_data_latch_mpw1_b => [:rs_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rs_data_latch, :mpw2_b]
  port :rs_data_latch_scin => [:rs_data_latch, :scin]
  port :rs_data_d => [:rs_data_latch, :din]
  port [:rs_data_latch, :scout] => :rs_data_latch_scout
  port [:rs_data_latch, :dout] => :rs_data_q

  instance :eratre_hole_latch, TriRlmregP14
  port :vdd => [:eratre_hole_latch, :vd]
  port :gnd => [:eratre_hole_latch, :gd]
  port :clk => [:eratre_hole_latch, :clk]
  port :rst => [:eratre_hole_latch, :rst]
  port :tiup => [:eratre_hole_latch, :act]
  port :pc_func_slp_sl_force => [:eratre_hole_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratre_hole_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratre_hole_latch, :d_mode]
  port :pc_sg_0 => [:eratre_hole_latch, :sg]
  port :eratre_hole_latch_delay_lclkr => [:eratre_hole_latch, :delay_lclkr]
  port :eratre_hole_latch_mpw1_b => [:eratre_hole_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratre_hole_latch, :mpw2_b]
  port :eratre_hole_latch_scin => [:eratre_hole_latch, :scin]
  port :eratre_hole_d => [:eratre_hole_latch, :din]
  port [:eratre_hole_latch, :scout] => :eratre_hole_latch_scout
  port [:eratre_hole_latch, :dout] => :eratre_hole_q

  instance :eratwe_hole_latch, TriRlmregP14
  port :vdd => [:eratwe_hole_latch, :vd]
  port :gnd => [:eratwe_hole_latch, :gd]
  port :clk => [:eratwe_hole_latch, :clk]
  port :rst => [:eratwe_hole_latch, :rst]
  port :tiup => [:eratwe_hole_latch, :act]
  port :pc_func_slp_sl_force => [:eratwe_hole_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratwe_hole_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratwe_hole_latch, :d_mode]
  port :pc_sg_0 => [:eratwe_hole_latch, :sg]
  port :eratwe_hole_latch_delay_lclkr => [:eratwe_hole_latch, :delay_lclkr]
  port :eratwe_hole_latch_mpw1_b => [:eratwe_hole_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratwe_hole_latch, :mpw2_b]
  port :eratwe_hole_latch_scin => [:eratwe_hole_latch, :scin]
  port :eratwe_hole_d => [:eratwe_hole_latch, :din]
  port [:eratwe_hole_latch, :scout] => :eratwe_hole_latch_scout
  port [:eratwe_hole_latch, :dout] => :eratwe_hole_q

  instance :rv1_csync_val_latch, TriRlmlatchP
  port :vdd => [:rv1_csync_val_latch, :vd]
  port :gnd => [:rv1_csync_val_latch, :gd]
  port :clk => [:rv1_csync_val_latch, :clk]
  port :rst => [:rv1_csync_val_latch, :rst]
  port :tiup => [:rv1_csync_val_latch, :act]
  port :pc_func_slp_sl_force => [:rv1_csync_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rv1_csync_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rv1_csync_val_latch, :d_mode]
  port :pc_sg_0 => [:rv1_csync_val_latch, :sg]
  port :rv1_csync_val_latch_delay_lclkr => [:rv1_csync_val_latch, :delay_lclkr]
  port :rv1_csync_val_latch_mpw1_b => [:rv1_csync_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rv1_csync_val_latch, :mpw2_b]
  port :rv1_csync_val_latch_scin => [:rv1_csync_val_latch, :scin]
  port :rv1_csync_val_d => [:rv1_csync_val_latch, :din]
  port [:rv1_csync_val_latch, :scout] => :rv1_csync_val_latch_scout
  port [:rv1_csync_val_latch, :dout] => :rv1_csync_val_q

  instance :ex0_csync_val_latch, TriRlmlatchP
  port :vdd => [:ex0_csync_val_latch, :vd]
  port :gnd => [:ex0_csync_val_latch, :gd]
  port :clk => [:ex0_csync_val_latch, :clk]
  port :rst => [:ex0_csync_val_latch, :rst]
  port :tiup => [:ex0_csync_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex0_csync_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex0_csync_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex0_csync_val_latch, :d_mode]
  port :pc_sg_0 => [:ex0_csync_val_latch, :sg]
  port :ex0_csync_val_latch_delay_lclkr => [:ex0_csync_val_latch, :delay_lclkr]
  port :ex0_csync_val_latch_mpw1_b => [:ex0_csync_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex0_csync_val_latch, :mpw2_b]
  port :ex0_csync_val_latch_scin => [:ex0_csync_val_latch, :scin]
  port :ex0_csync_val_d => [:ex0_csync_val_latch, :din]
  port [:ex0_csync_val_latch, :scout] => :ex0_csync_val_latch_scout
  port [:ex0_csync_val_latch, :dout] => :ex0_csync_val_q

  instance :rv1_isync_val_latch, TriRlmlatchP
  port :vdd => [:rv1_isync_val_latch, :vd]
  port :gnd => [:rv1_isync_val_latch, :gd]
  port :clk => [:rv1_isync_val_latch, :clk]
  port :rst => [:rv1_isync_val_latch, :rst]
  port :tiup => [:rv1_isync_val_latch, :act]
  port :pc_func_slp_sl_force => [:rv1_isync_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rv1_isync_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rv1_isync_val_latch, :d_mode]
  port :pc_sg_0 => [:rv1_isync_val_latch, :sg]
  port :rv1_isync_val_latch_delay_lclkr => [:rv1_isync_val_latch, :delay_lclkr]
  port :rv1_isync_val_latch_mpw1_b => [:rv1_isync_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rv1_isync_val_latch, :mpw2_b]
  port :rv1_isync_val_latch_scin => [:rv1_isync_val_latch, :scin]
  port :rv1_isync_val_d => [:rv1_isync_val_latch, :din]
  port [:rv1_isync_val_latch, :scout] => :rv1_isync_val_latch_scout
  port [:rv1_isync_val_latch, :dout] => :rv1_isync_val_q

  instance :ex0_isync_val_latch, TriRlmlatchP
  port :vdd => [:ex0_isync_val_latch, :vd]
  port :gnd => [:ex0_isync_val_latch, :gd]
  port :clk => [:ex0_isync_val_latch, :clk]
  port :rst => [:ex0_isync_val_latch, :rst]
  port :tiup => [:ex0_isync_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex0_isync_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex0_isync_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex0_isync_val_latch, :d_mode]
  port :pc_sg_0 => [:ex0_isync_val_latch, :sg]
  port :ex0_isync_val_latch_delay_lclkr => [:ex0_isync_val_latch, :delay_lclkr]
  port :ex0_isync_val_latch_mpw1_b => [:ex0_isync_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex0_isync_val_latch, :mpw2_b]
  port :ex0_isync_val_latch_scin => [:ex0_isync_val_latch, :scin]
  port :ex0_isync_val_d => [:ex0_isync_val_latch, :din]
  port [:ex0_isync_val_latch, :scout] => :ex0_isync_val_latch_scout
  port [:ex0_isync_val_latch, :dout] => :ex0_isync_val_q

  instance :rv1_rel_val_latch, TriRlmregP14
  port :vdd => [:rv1_rel_val_latch, :vd]
  port :gnd => [:rv1_rel_val_latch, :gd]
  port :clk => [:rv1_rel_val_latch, :clk]
  port :rst => [:rv1_rel_val_latch, :rst]
  port :tiup => [:rv1_rel_val_latch, :act]
  port :pc_func_slp_sl_force => [:rv1_rel_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rv1_rel_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rv1_rel_val_latch, :d_mode]
  port :pc_sg_0 => [:rv1_rel_val_latch, :sg]
  port :rv1_rel_val_latch_delay_lclkr => [:rv1_rel_val_latch, :delay_lclkr]
  port :rv1_rel_val_latch_mpw1_b => [:rv1_rel_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rv1_rel_val_latch, :mpw2_b]
  port :rv1_rel_val_latch_scin => [:rv1_rel_val_latch, :scin]
  port :rv1_rel_val_d => [:rv1_rel_val_latch, :din]
  port [:rv1_rel_val_latch, :scout] => :rv1_rel_val_latch_scout
  port [:rv1_rel_val_latch, :dout] => :rv1_rel_val_q

  instance :ex0_rel_val_latch, TriRlmregP14
  port :vdd => [:ex0_rel_val_latch, :vd]
  port :gnd => [:ex0_rel_val_latch, :gd]
  port :clk => [:ex0_rel_val_latch, :clk]
  port :rst => [:ex0_rel_val_latch, :rst]
  port :tiup => [:ex0_rel_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex0_rel_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex0_rel_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex0_rel_val_latch, :d_mode]
  port :pc_sg_0 => [:ex0_rel_val_latch, :sg]
  port :ex0_rel_val_latch_delay_lclkr => [:ex0_rel_val_latch, :delay_lclkr]
  port :ex0_rel_val_latch_mpw1_b => [:ex0_rel_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex0_rel_val_latch, :mpw2_b]
  port :ex0_rel_val_latch_scin => [:ex0_rel_val_latch, :scin]
  port :ex0_rel_val_d => [:ex0_rel_val_latch, :din]
  port [:ex0_rel_val_latch, :scout] => :ex0_rel_val_latch_scout
  port [:ex0_rel_val_latch, :dout] => :ex0_rel_val_q

  instance :ex1_rel_val_latch, TriRlmregP14
  port :vdd => [:ex1_rel_val_latch, :vd]
  port :gnd => [:ex1_rel_val_latch, :gd]
  port :clk => [:ex1_rel_val_latch, :clk]
  port :rst => [:ex1_rel_val_latch, :rst]
  port :tiup => [:ex1_rel_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_rel_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_rel_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_rel_val_latch, :d_mode]
  port :pc_sg_0 => [:ex1_rel_val_latch, :sg]
  port :ex1_rel_val_latch_delay_lclkr => [:ex1_rel_val_latch, :delay_lclkr]
  port :ex1_rel_val_latch_mpw1_b => [:ex1_rel_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_rel_val_latch, :mpw2_b]
  port :ex1_rel_val_latch_scin => [:ex1_rel_val_latch, :scin]
  port :ex1_rel_val_d => [:ex1_rel_val_latch, :din]
  port [:ex1_rel_val_latch, :scout] => :ex1_rel_val_latch_scout
  port [:ex1_rel_val_latch, :dout] => :ex1_rel_val_q

  instance :rv1_epsc_wr_val_latch, TriRlmregP29
  port :vdd => [:rv1_epsc_wr_val_latch, :vd]
  port :gnd => [:rv1_epsc_wr_val_latch, :gd]
  port :clk => [:rv1_epsc_wr_val_latch, :clk]
  port :rst => [:rv1_epsc_wr_val_latch, :rst]
  port :tiup => [:rv1_epsc_wr_val_latch, :act]
  port :pc_func_slp_sl_force => [:rv1_epsc_wr_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rv1_epsc_wr_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rv1_epsc_wr_val_latch, :d_mode]
  port :pc_sg_0 => [:rv1_epsc_wr_val_latch, :sg]
  port :rv1_epsc_wr_val_latch_delay_lclkr => [:rv1_epsc_wr_val_latch, :delay_lclkr]
  port :rv1_epsc_wr_val_latch_mpw1_b => [:rv1_epsc_wr_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rv1_epsc_wr_val_latch, :mpw2_b]
  port :rv1_epsc_wr_val_latch_scin => [:rv1_epsc_wr_val_latch, :scin]
  port :rv1_epsc_wr_val_d => [:rv1_epsc_wr_val_latch, :din]
  port [:rv1_epsc_wr_val_latch, :scout] => :rv1_epsc_wr_val_latch_scout
  port [:rv1_epsc_wr_val_latch, :dout] => :rv1_epsc_wr_val_q

  instance :ex0_epsc_wr_val_latch, TriRlmregP29
  port :vdd => [:ex0_epsc_wr_val_latch, :vd]
  port :gnd => [:ex0_epsc_wr_val_latch, :gd]
  port :clk => [:ex0_epsc_wr_val_latch, :clk]
  port :rst => [:ex0_epsc_wr_val_latch, :rst]
  port :tiup => [:ex0_epsc_wr_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex0_epsc_wr_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex0_epsc_wr_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex0_epsc_wr_val_latch, :d_mode]
  port :pc_sg_0 => [:ex0_epsc_wr_val_latch, :sg]
  port :ex0_epsc_wr_val_latch_delay_lclkr => [:ex0_epsc_wr_val_latch, :delay_lclkr]
  port :ex0_epsc_wr_val_latch_mpw1_b => [:ex0_epsc_wr_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex0_epsc_wr_val_latch, :mpw2_b]
  port :ex0_epsc_wr_val_latch_scin => [:ex0_epsc_wr_val_latch, :scin]
  port :ex0_epsc_wr_val_d => [:ex0_epsc_wr_val_latch, :din]
  port [:ex0_epsc_wr_val_latch, :scout] => :ex0_epsc_wr_val_latch_scout
  port [:ex0_epsc_wr_val_latch, :dout] => :ex0_epsc_wr_val_q

  instance :rv1_eplc_wr_val_latch, TriRlmregP29
  port :vdd => [:rv1_eplc_wr_val_latch, :vd]
  port :gnd => [:rv1_eplc_wr_val_latch, :gd]
  port :clk => [:rv1_eplc_wr_val_latch, :clk]
  port :rst => [:rv1_eplc_wr_val_latch, :rst]
  port :tiup => [:rv1_eplc_wr_val_latch, :act]
  port :pc_func_slp_sl_force => [:rv1_eplc_wr_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rv1_eplc_wr_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rv1_eplc_wr_val_latch, :d_mode]
  port :pc_sg_0 => [:rv1_eplc_wr_val_latch, :sg]
  port :rv1_eplc_wr_val_latch_delay_lclkr => [:rv1_eplc_wr_val_latch, :delay_lclkr]
  port :rv1_eplc_wr_val_latch_mpw1_b => [:rv1_eplc_wr_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rv1_eplc_wr_val_latch, :mpw2_b]
  port :rv1_eplc_wr_val_latch_scin => [:rv1_eplc_wr_val_latch, :scin]
  port :rv1_eplc_wr_val_d => [:rv1_eplc_wr_val_latch, :din]
  port [:rv1_eplc_wr_val_latch, :scout] => :rv1_eplc_wr_val_latch_scout
  port [:rv1_eplc_wr_val_latch, :dout] => :rv1_eplc_wr_val_q

  instance :ex0_eplc_wr_val_latch, TriRlmregP29
  port :vdd => [:ex0_eplc_wr_val_latch, :vd]
  port :gnd => [:ex0_eplc_wr_val_latch, :gd]
  port :clk => [:ex0_eplc_wr_val_latch, :clk]
  port :rst => [:ex0_eplc_wr_val_latch, :rst]
  port :tiup => [:ex0_eplc_wr_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex0_eplc_wr_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex0_eplc_wr_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex0_eplc_wr_val_latch, :d_mode]
  port :pc_sg_0 => [:ex0_eplc_wr_val_latch, :sg]
  port :ex0_eplc_wr_val_latch_delay_lclkr => [:ex0_eplc_wr_val_latch, :delay_lclkr]
  port :ex0_eplc_wr_val_latch_mpw1_b => [:ex0_eplc_wr_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex0_eplc_wr_val_latch, :mpw2_b]
  port :ex0_eplc_wr_val_latch_scin => [:ex0_eplc_wr_val_latch, :scin]
  port :ex0_eplc_wr_val_d => [:ex0_eplc_wr_val_latch, :din]
  port [:ex0_eplc_wr_val_latch, :scout] => :ex0_eplc_wr_val_latch_scout
  port [:ex0_eplc_wr_val_latch, :dout] => :ex0_eplc_wr_val_q

  instance :ex0_binv_val_latch, TriRlmlatchP
  port :vdd => [:ex0_binv_val_latch, :vd]
  port :gnd => [:ex0_binv_val_latch, :gd]
  port :clk => [:ex0_binv_val_latch, :clk]
  port :rst => [:ex0_binv_val_latch, :rst]
  port :tiup => [:ex0_binv_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex0_binv_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex0_binv_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex0_binv_val_latch, :d_mode]
  port :pc_sg_0 => [:ex0_binv_val_latch, :sg]
  port :ex0_binv_val_latch_delay_lclkr => [:ex0_binv_val_latch, :delay_lclkr]
  port :ex0_binv_val_latch_mpw1_b => [:ex0_binv_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex0_binv_val_latch, :mpw2_b]
  port :ex0_binv_val_latch_scin => [:ex0_binv_val_latch, :scin]
  port :ex0_binv_val_d => [:ex0_binv_val_latch, :din]
  port [:ex0_binv_val_latch, :scout] => :ex0_binv_val_latch_scout
  port [:ex0_binv_val_latch, :dout] => :ex0_binv_val_q

  instance :ex1_binv_val_latch, TriRlmlatchP
  port :vdd => [:ex1_binv_val_latch, :vd]
  port :gnd => [:ex1_binv_val_latch, :gd]
  port :clk => [:ex1_binv_val_latch, :clk]
  port :rst => [:ex1_binv_val_latch, :rst]
  port :tiup => [:ex1_binv_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_binv_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_binv_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_binv_val_latch, :d_mode]
  port :pc_sg_0 => [:ex1_binv_val_latch, :sg]
  port :ex1_binv_val_latch_delay_lclkr => [:ex1_binv_val_latch, :delay_lclkr]
  port :ex1_binv_val_latch_mpw1_b => [:ex1_binv_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_binv_val_latch, :mpw2_b]
  port :ex1_binv_val_latch_scin => [:ex1_binv_val_latch, :scin]
  port :ex1_binv_val_d => [:ex1_binv_val_latch, :din]
  port [:ex1_binv_val_latch, :scout] => :ex1_binv_val_latch_scout
  port [:ex1_binv_val_latch, :dout] => :ex1_binv_val_q

  instance :rv1_snoop_val_latch, TriRlmlatchP
  port :vdd => [:rv1_snoop_val_latch, :vd]
  port :gnd => [:rv1_snoop_val_latch, :gd]
  port :clk => [:rv1_snoop_val_latch, :clk]
  port :rst => [:rv1_snoop_val_latch, :rst]
  port :tiup => [:rv1_snoop_val_latch, :act]
  port :pc_func_slp_sl_force => [:rv1_snoop_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rv1_snoop_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rv1_snoop_val_latch, :d_mode]
  port :pc_sg_0 => [:rv1_snoop_val_latch, :sg]
  port :rv1_snoop_val_latch_delay_lclkr => [:rv1_snoop_val_latch, :delay_lclkr]
  port :rv1_snoop_val_latch_mpw1_b => [:rv1_snoop_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rv1_snoop_val_latch, :mpw2_b]
  port :rv1_snoop_val_latch_scin => [:rv1_snoop_val_latch, :scin]
  port :rv1_snoop_val_d => [:rv1_snoop_val_latch, :din]
  port [:rv1_snoop_val_latch, :scout] => :rv1_snoop_val_latch_scout
  port [:rv1_snoop_val_latch, :dout] => :rv1_snoop_val_q

  instance :ex0_snoop_val_latch, TriRlmlatchP
  port :vdd => [:ex0_snoop_val_latch, :vd]
  port :gnd => [:ex0_snoop_val_latch, :gd]
  port :clk => [:ex0_snoop_val_latch, :clk]
  port :rst => [:ex0_snoop_val_latch, :rst]
  port :tiup => [:ex0_snoop_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex0_snoop_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex0_snoop_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex0_snoop_val_latch, :d_mode]
  port :pc_sg_0 => [:ex0_snoop_val_latch, :sg]
  port :ex0_snoop_val_latch_delay_lclkr => [:ex0_snoop_val_latch, :delay_lclkr]
  port :ex0_snoop_val_latch_mpw1_b => [:ex0_snoop_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex0_snoop_val_latch, :mpw2_b]
  port :ex0_snoop_val_latch_scin => [:ex0_snoop_val_latch, :scin]
  port :ex0_snoop_val_d => [:ex0_snoop_val_latch, :din]
  port [:ex0_snoop_val_latch, :scout] => :ex0_snoop_val_latch_scout
  port [:ex0_snoop_val_latch, :dout] => :ex0_snoop_val_q

  instance :ex1_snoop_val_latch, TriRlmlatchP
  port :vdd => [:ex1_snoop_val_latch, :vd]
  port :gnd => [:ex1_snoop_val_latch, :gd]
  port :clk => [:ex1_snoop_val_latch, :clk]
  port :rst => [:ex1_snoop_val_latch, :rst]
  port :tiup => [:ex1_snoop_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_snoop_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_snoop_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_snoop_val_latch, :d_mode]
  port :pc_sg_0 => [:ex1_snoop_val_latch, :sg]
  port :ex1_snoop_val_latch_delay_lclkr => [:ex1_snoop_val_latch, :delay_lclkr]
  port :ex1_snoop_val_latch_mpw1_b => [:ex1_snoop_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_snoop_val_latch, :mpw2_b]
  port :ex1_snoop_val_latch_scin => [:ex1_snoop_val_latch, :scin]
  port :ex1_snoop_val_d => [:ex1_snoop_val_latch, :din]
  port [:ex1_snoop_val_latch, :scout] => :ex1_snoop_val_latch_scout
  port [:ex1_snoop_val_latch, :dout] => :ex1_snoop_val_q

  instance :rv1_ttype_val_latch, TriRlmregP29
  port :vdd => [:rv1_ttype_val_latch, :vd]
  port :gnd => [:rv1_ttype_val_latch, :gd]
  port :clk => [:rv1_ttype_val_latch, :clk]
  port :rst => [:rv1_ttype_val_latch, :rst]
  port :tiup => [:rv1_ttype_val_latch, :act]
  port :pc_func_slp_sl_force => [:rv1_ttype_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rv1_ttype_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:rv1_ttype_val_latch, :d_mode]
  port :pc_sg_0 => [:rv1_ttype_val_latch, :sg]
  port :rv1_ttype_val_latch_delay_lclkr => [:rv1_ttype_val_latch, :delay_lclkr]
  port :rv1_ttype_val_latch_mpw1_b => [:rv1_ttype_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rv1_ttype_val_latch, :mpw2_b]
  port :rv1_ttype_val_latch_scin => [:rv1_ttype_val_latch, :scin]
  port :rv1_ttype_val_d => [:rv1_ttype_val_latch, :din]
  port [:rv1_ttype_val_latch, :scout] => :rv1_ttype_val_latch_scout
  port [:rv1_ttype_val_latch, :dout] => :rv1_ttype_val_q

  instance :ex0_ttype_val_latch, TriRlmregP29
  port :vdd => [:ex0_ttype_val_latch, :vd]
  port :gnd => [:ex0_ttype_val_latch, :gd]
  port :clk => [:ex0_ttype_val_latch, :clk]
  port :rst => [:ex0_ttype_val_latch, :rst]
  port :tiup => [:ex0_ttype_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex0_ttype_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex0_ttype_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex0_ttype_val_latch, :d_mode]
  port :pc_sg_0 => [:ex0_ttype_val_latch, :sg]
  port :ex0_ttype_val_latch_delay_lclkr => [:ex0_ttype_val_latch, :delay_lclkr]
  port :ex0_ttype_val_latch_mpw1_b => [:ex0_ttype_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex0_ttype_val_latch, :mpw2_b]
  port :ex0_ttype_val_latch_scin => [:ex0_ttype_val_latch, :scin]
  port :ex0_ttype_val_d => [:ex0_ttype_val_latch, :din]
  port [:ex0_ttype_val_latch, :scout] => :ex0_ttype_val_latch_scout
  port [:ex0_ttype_val_latch, :dout] => :ex0_ttype_val_q

  instance :rv1_ttype_latch, TriRlmregP14
  port :vdd => [:rv1_ttype_latch, :vd]
  port :gnd => [:rv1_ttype_latch, :gd]
  port :clk => [:rv1_ttype_latch, :clk]
  port :rst => [:rv1_ttype_latch, :rst]
  port :tiup => [:rv1_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:rv1_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:rv1_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:rv1_ttype_latch, :d_mode]
  port :pc_sg_0 => [:rv1_ttype_latch, :sg]
  port :rv1_ttype_latch_delay_lclkr => [:rv1_ttype_latch, :delay_lclkr]
  port :rv1_ttype_latch_mpw1_b => [:rv1_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rv1_ttype_latch, :mpw2_b]
  port :rv1_ttype_latch_scin => [:rv1_ttype_latch, :scin]
  port :rv1_ttype_d => [:rv1_ttype_latch, :din]
  port [:rv1_ttype_latch, :scout] => :rv1_ttype_latch_scout
  port [:rv1_ttype_latch, :dout] => :rv1_ttype_q

  instance :ex0_ttype_latch, TriRlmregP14
  port :vdd => [:ex0_ttype_latch, :vd]
  port :gnd => [:ex0_ttype_latch, :gd]
  port :clk => [:ex0_ttype_latch, :clk]
  port :rst => [:ex0_ttype_latch, :rst]
  port :tiup => [:ex0_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex0_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex0_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex0_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex0_ttype_latch, :sg]
  port :ex0_ttype_latch_delay_lclkr => [:ex0_ttype_latch, :delay_lclkr]
  port :ex0_ttype_latch_mpw1_b => [:ex0_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex0_ttype_latch, :mpw2_b]
  port :ex0_ttype_latch_scin => [:ex0_ttype_latch, :scin]
  port :ex0_ttype_d => [:ex0_ttype_latch, :din]
  port [:ex0_ttype_latch, :scout] => :ex0_ttype_latch_scout
  port [:ex0_ttype_latch, :dout] => :ex0_ttype_q

  instance :ex1_ttype03_latch, TriRlmregP14
  port :vdd => [:ex1_ttype03_latch, :vd]
  port :gnd => [:ex1_ttype03_latch, :gd]
  port :clk => [:ex1_ttype03_latch, :clk]
  port :rst => [:ex1_ttype03_latch, :rst]
  port :tiup => [:ex1_ttype03_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_ttype03_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_ttype03_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_ttype03_latch, :d_mode]
  port :pc_sg_0 => [:ex1_ttype03_latch, :sg]
  port :ex1_ttype03_latch_delay_lclkr => [:ex1_ttype03_latch, :delay_lclkr]
  port :ex1_ttype03_latch_mpw1_b => [:ex1_ttype03_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_ttype03_latch, :mpw2_b]
  port :ex1_ttype03_latch_scin => [:ex1_ttype03_latch, :scin]
  port :ex1_ttype03_d => [:ex1_ttype03_latch, :din]
  port [:ex1_ttype03_latch, :scout] => :ex1_ttype03_latch_scout
  port [:ex1_ttype03_latch, :dout] => :ex1_ttype03_q

  instance :ex1_ttype67_latch, TriRlmregP13
  port :vdd => [:ex1_ttype67_latch, :vd]
  port :gnd => [:ex1_ttype67_latch, :gd]
  port :clk => [:ex1_ttype67_latch, :clk]
  port :rst => [:ex1_ttype67_latch, :rst]
  port :tiup => [:ex1_ttype67_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_ttype67_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_ttype67_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_ttype67_latch, :d_mode]
  port :pc_sg_0 => [:ex1_ttype67_latch, :sg]
  port :ex1_ttype67_latch_delay_lclkr => [:ex1_ttype67_latch, :delay_lclkr]
  port :ex1_ttype67_latch_mpw1_b => [:ex1_ttype67_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_ttype67_latch, :mpw2_b]
  port :ex1_ttype67_latch_scin => [:ex1_ttype67_latch, :scin]
  port :ex1_ttype67_d => [:ex1_ttype67_latch, :din]
  port [:ex1_ttype67_latch, :scout] => :ex1_ttype67_latch_scout
  port [:ex1_ttype67_latch, :dout] => :ex1_ttype67_q

  instance :ex1_valid_op_latch, TriRlmregP29
  port :vdd => [:ex1_valid_op_latch, :vd]
  port :gnd => [:ex1_valid_op_latch, :gd]
  port :clk => [:ex1_valid_op_latch, :clk]
  port :rst => [:ex1_valid_op_latch, :rst]
  port :tiup => [:ex1_valid_op_latch, :act]
  port :pc_func_slp_sl_force => [:ex1_valid_op_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex1_valid_op_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex1_valid_op_latch, :d_mode]
  port :pc_sg_0 => [:ex1_valid_op_latch, :sg]
  port :ex1_valid_op_latch_delay_lclkr => [:ex1_valid_op_latch, :delay_lclkr]
  port :ex1_valid_op_latch_mpw1_b => [:ex1_valid_op_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex1_valid_op_latch, :mpw2_b]
  port :ex1_valid_op_latch_scin => [:ex1_valid_op_latch, :scin]
  port :ex1_valid_op_d => [:ex1_valid_op_latch, :din]
  port [:ex1_valid_op_latch, :scout] => :ex1_valid_op_latch_scout
  port [:ex1_valid_op_latch, :dout] => :ex1_valid_op_q

  instance :ex2_valid_op_latch, TriRlmregP29
  port :vdd => [:ex2_valid_op_latch, :vd]
  port :gnd => [:ex2_valid_op_latch, :gd]
  port :clk => [:ex2_valid_op_latch, :clk]
  port :rst => [:ex2_valid_op_latch, :rst]
  port :tiup => [:ex2_valid_op_latch, :act]
  port :pc_func_slp_sl_force => [:ex2_valid_op_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex2_valid_op_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex2_valid_op_latch, :d_mode]
  port :pc_sg_0 => [:ex2_valid_op_latch, :sg]
  port :ex2_valid_op_latch_delay_lclkr => [:ex2_valid_op_latch, :delay_lclkr]
  port :ex2_valid_op_latch_mpw1_b => [:ex2_valid_op_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex2_valid_op_latch, :mpw2_b]
  port :ex2_valid_op_latch_scin => [:ex2_valid_op_latch, :scin]
  port :ex2_valid_op_d => [:ex2_valid_op_latch, :din]
  port [:ex2_valid_op_latch, :scout] => :ex2_valid_op_latch_scout
  port [:ex2_valid_op_latch, :dout] => :ex2_valid_op_q

  instance :ex3_valid_op_latch, TriRlmregP29
  port :vdd => [:ex3_valid_op_latch, :vd]
  port :gnd => [:ex3_valid_op_latch, :gd]
  port :clk => [:ex3_valid_op_latch, :clk]
  port :rst => [:ex3_valid_op_latch, :rst]
  port :tiup => [:ex3_valid_op_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_valid_op_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_valid_op_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_valid_op_latch, :d_mode]
  port :pc_sg_0 => [:ex3_valid_op_latch, :sg]
  port :ex3_valid_op_latch_delay_lclkr => [:ex3_valid_op_latch, :delay_lclkr]
  port :ex3_valid_op_latch_mpw1_b => [:ex3_valid_op_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_valid_op_latch, :mpw2_b]
  port :ex3_valid_op_latch_scin => [:ex3_valid_op_latch, :scin]
  port :ex3_valid_op_d => [:ex3_valid_op_latch, :din]
  port [:ex3_valid_op_latch, :scout] => :ex3_valid_op_latch_scout
  port [:ex3_valid_op_latch, :dout] => :ex3_valid_op_q

  instance :ex4_valid_op_latch, TriRlmregP29
  port :vdd => [:ex4_valid_op_latch, :vd]
  port :gnd => [:ex4_valid_op_latch, :gd]
  port :clk => [:ex4_valid_op_latch, :clk]
  port :rst => [:ex4_valid_op_latch, :rst]
  port :tiup => [:ex4_valid_op_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_valid_op_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_valid_op_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_valid_op_latch, :d_mode]
  port :pc_sg_0 => [:ex4_valid_op_latch, :sg]
  port :ex4_valid_op_latch_delay_lclkr => [:ex4_valid_op_latch, :delay_lclkr]
  port :ex4_valid_op_latch_mpw1_b => [:ex4_valid_op_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_valid_op_latch, :mpw2_b]
  port :ex4_valid_op_latch_scin => [:ex4_valid_op_latch, :scin]
  port :ex4_valid_op_d => [:ex4_valid_op_latch, :din]
  port [:ex4_valid_op_latch, :scout] => :ex4_valid_op_latch_scout
  port [:ex4_valid_op_latch, :dout] => :ex4_valid_op_q

  instance :ex5_valid_op_latch, TriRlmregP29
  port :vdd => [:ex5_valid_op_latch, :vd]
  port :gnd => [:ex5_valid_op_latch, :gd]
  port :clk => [:ex5_valid_op_latch, :clk]
  port :rst => [:ex5_valid_op_latch, :rst]
  port :tiup => [:ex5_valid_op_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_valid_op_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_valid_op_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_valid_op_latch, :d_mode]
  port :pc_sg_0 => [:ex5_valid_op_latch, :sg]
  port :ex5_valid_op_latch_delay_lclkr => [:ex5_valid_op_latch, :delay_lclkr]
  port :ex5_valid_op_latch_mpw1_b => [:ex5_valid_op_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_valid_op_latch, :mpw2_b]
  port :ex5_valid_op_latch_scin => [:ex5_valid_op_latch, :scin]
  port :ex5_valid_op_d => [:ex5_valid_op_latch, :din]
  port [:ex5_valid_op_latch, :scout] => :ex5_valid_op_latch_scout
  port [:ex5_valid_op_latch, :dout] => :ex5_valid_op_q

  instance :ex6_valid_op_latch, TriRlmregP29
  port :vdd => [:ex6_valid_op_latch, :vd]
  port :gnd => [:ex6_valid_op_latch, :gd]
  port :clk => [:ex6_valid_op_latch, :clk]
  port :rst => [:ex6_valid_op_latch, :rst]
  port :tiup => [:ex6_valid_op_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_valid_op_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_valid_op_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_valid_op_latch, :d_mode]
  port :pc_sg_0 => [:ex6_valid_op_latch, :sg]
  port :ex6_valid_op_latch_delay_lclkr => [:ex6_valid_op_latch, :delay_lclkr]
  port :ex6_valid_op_latch_mpw1_b => [:ex6_valid_op_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_valid_op_latch, :mpw2_b]
  port :ex6_valid_op_latch_scin => [:ex6_valid_op_latch, :scin]
  port :ex6_valid_op_d => [:ex6_valid_op_latch, :din]
  port [:ex6_valid_op_latch, :scout] => :ex6_valid_op_latch_scout
  port [:ex6_valid_op_latch, :dout] => :ex6_valid_op_q

  instance :ex7_valid_op_latch, TriRlmregP29
  port :vdd => [:ex7_valid_op_latch, :vd]
  port :gnd => [:ex7_valid_op_latch, :gd]
  port :clk => [:ex7_valid_op_latch, :clk]
  port :rst => [:ex7_valid_op_latch, :rst]
  port :tiup => [:ex7_valid_op_latch, :act]
  port :pc_func_slp_sl_force => [:ex7_valid_op_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex7_valid_op_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex7_valid_op_latch, :d_mode]
  port :pc_sg_0 => [:ex7_valid_op_latch, :sg]
  port :ex7_valid_op_latch_delay_lclkr => [:ex7_valid_op_latch, :delay_lclkr]
  port :ex7_valid_op_latch_mpw1_b => [:ex7_valid_op_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex7_valid_op_latch, :mpw2_b]
  port :ex7_valid_op_latch_scin => [:ex7_valid_op_latch, :scin]
  port :ex7_valid_op_d => [:ex7_valid_op_latch, :din]
  port [:ex7_valid_op_latch, :scout] => :ex7_valid_op_latch_scout
  port [:ex7_valid_op_latch, :dout] => :ex7_valid_op_q

  instance :ex8_valid_op_latch, TriRlmregP29
  port :vdd => [:ex8_valid_op_latch, :vd]
  port :gnd => [:ex8_valid_op_latch, :gd]
  port :clk => [:ex8_valid_op_latch, :clk]
  port :rst => [:ex8_valid_op_latch, :rst]
  port :tiup => [:ex8_valid_op_latch, :act]
  port :pc_func_slp_sl_force => [:ex8_valid_op_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex8_valid_op_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex8_valid_op_latch, :d_mode]
  port :pc_sg_0 => [:ex8_valid_op_latch, :sg]
  port :ex8_valid_op_latch_delay_lclkr => [:ex8_valid_op_latch, :delay_lclkr]
  port :ex8_valid_op_latch_mpw1_b => [:ex8_valid_op_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex8_valid_op_latch, :mpw2_b]
  port :ex8_valid_op_latch_scin => [:ex8_valid_op_latch, :scin]
  port :ex8_valid_op_d => [:ex8_valid_op_latch, :din]
  port [:ex8_valid_op_latch, :scout] => :ex8_valid_op_latch_scout
  port [:ex8_valid_op_latch, :dout] => :ex8_valid_op_q

  instance :lq_xu_ord_write_done_latch, TriRlmlatchP
  port :vdd => [:lq_xu_ord_write_done_latch, :vd]
  port :gnd => [:lq_xu_ord_write_done_latch, :gd]
  port :clk => [:lq_xu_ord_write_done_latch, :clk]
  port :rst => [:lq_xu_ord_write_done_latch, :rst]
  port :tiup => [:lq_xu_ord_write_done_latch, :act]
  port :pc_func_slp_sl_force => [:lq_xu_ord_write_done_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lq_xu_ord_write_done_latch, :thold_b]
  port :lcb_d_mode_dc => [:lq_xu_ord_write_done_latch, :d_mode]
  port :pc_sg_0 => [:lq_xu_ord_write_done_latch, :sg]
  port :lq_xu_ord_write_done_latch_delay_lclkr => [:lq_xu_ord_write_done_latch, :delay_lclkr]
  port :lq_xu_ord_write_done_latch_mpw1_b => [:lq_xu_ord_write_done_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lq_xu_ord_write_done_latch, :mpw2_b]
  port :lq_xu_ord_write_done_latch_scin => [:lq_xu_ord_write_done_latch, :scin]
  port :lq_xu_ord_write_done_d => [:lq_xu_ord_write_done_latch, :din]
  port [:lq_xu_ord_write_done_latch, :scout] => :lq_xu_ord_write_done_latch_scout
  port [:lq_xu_ord_write_done_latch, :dout] => :lq_xu_ord_write_done_q

  instance :lq_xu_ord_read_done_latch, TriRlmlatchP
  port :vdd => [:lq_xu_ord_read_done_latch, :vd]
  port :gnd => [:lq_xu_ord_read_done_latch, :gd]
  port :clk => [:lq_xu_ord_read_done_latch, :clk]
  port :rst => [:lq_xu_ord_read_done_latch, :rst]
  port :tiup => [:lq_xu_ord_read_done_latch, :act]
  port :pc_func_slp_sl_force => [:lq_xu_ord_read_done_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lq_xu_ord_read_done_latch, :thold_b]
  port :lcb_d_mode_dc => [:lq_xu_ord_read_done_latch, :d_mode]
  port :pc_sg_0 => [:lq_xu_ord_read_done_latch, :sg]
  port :lq_xu_ord_read_done_latch_delay_lclkr => [:lq_xu_ord_read_done_latch, :delay_lclkr]
  port :lq_xu_ord_read_done_latch_mpw1_b => [:lq_xu_ord_read_done_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lq_xu_ord_read_done_latch, :mpw2_b]
  port :lq_xu_ord_read_done_latch_scin => [:lq_xu_ord_read_done_latch, :scin]
  port :lq_xu_ord_read_done_d => [:lq_xu_ord_read_done_latch, :din]
  port [:lq_xu_ord_read_done_latch, :scout] => :lq_xu_ord_read_done_latch_scout
  port [:lq_xu_ord_read_done_latch, :dout] => :lq_xu_ord_read_done_q

  instance :xu_lq_act_latch, TriRlmlatchP
  port :vdd => [:xu_lq_act_latch, :vd]
  port :gnd => [:xu_lq_act_latch, :gd]
  port :clk => [:xu_lq_act_latch, :clk]
  port :rst => [:xu_lq_act_latch, :rst]
  port :tiup => [:xu_lq_act_latch, :act]
  port :pc_func_slp_sl_force => [:xu_lq_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_lq_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_lq_act_latch, :d_mode]
  port :pc_sg_0 => [:xu_lq_act_latch, :sg]
  port :xu_lq_act_latch_delay_lclkr => [:xu_lq_act_latch, :delay_lclkr]
  port :xu_lq_act_latch_mpw1_b => [:xu_lq_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_lq_act_latch, :mpw2_b]
  port :xu_lq_act_latch_scin => [:xu_lq_act_latch, :scin]
  port :xu_lq_act_d => [:xu_lq_act_latch, :din]
  port [:xu_lq_act_latch, :scout] => :xu_lq_act_latch_scout
  port [:xu_lq_act_latch, :dout] => :xu_lq_act_q

  instance :xu_lq_val_latch, TriRlmregP29
  port :vdd => [:xu_lq_val_latch, :vd]
  port :gnd => [:xu_lq_val_latch, :gd]
  port :clk => [:xu_lq_val_latch, :clk]
  port :rst => [:xu_lq_val_latch, :rst]
  port :tiup => [:xu_lq_val_latch, :act]
  port :pc_func_slp_sl_force => [:xu_lq_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_lq_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_lq_val_latch, :d_mode]
  port :pc_sg_0 => [:xu_lq_val_latch, :sg]
  port :xu_lq_val_latch_delay_lclkr => [:xu_lq_val_latch, :delay_lclkr]
  port :xu_lq_val_latch_mpw1_b => [:xu_lq_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_lq_val_latch, :mpw2_b]
  port :xu_lq_val_latch_scin => [:xu_lq_val_latch, :scin]
  port :xu_lq_val_d => [:xu_lq_val_latch, :din]
  port [:xu_lq_val_latch, :scout] => :xu_lq_val_latch_scout
  port [:xu_lq_val_latch, :dout] => :xu_lq_val_q

  instance :xu_lq_is_eratre_latch, TriRlmlatchP
  port :vdd => [:xu_lq_is_eratre_latch, :vd]
  port :gnd => [:xu_lq_is_eratre_latch, :gd]
  port :clk => [:xu_lq_is_eratre_latch, :clk]
  port :rst => [:xu_lq_is_eratre_latch, :rst]
  port :xu_lq_act_q => [:xu_lq_is_eratre_latch, :act]
  port :pc_func_slp_sl_force => [:xu_lq_is_eratre_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_lq_is_eratre_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_lq_is_eratre_latch, :d_mode]
  port :pc_sg_0 => [:xu_lq_is_eratre_latch, :sg]
  port :xu_lq_is_eratre_latch_delay_lclkr => [:xu_lq_is_eratre_latch, :delay_lclkr]
  port :xu_lq_is_eratre_latch_mpw1_b => [:xu_lq_is_eratre_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_lq_is_eratre_latch, :mpw2_b]
  port :xu_lq_is_eratre_latch_scin => [:xu_lq_is_eratre_latch, :scin]
  port :xu_lq_is_eratre_d => [:xu_lq_is_eratre_latch, :din]
  port [:xu_lq_is_eratre_latch, :scout] => :xu_lq_is_eratre_latch_scout
  port [:xu_lq_is_eratre_latch, :dout] => :xu_lq_is_eratre_q

  instance :xu_lq_is_eratwe_latch, TriRlmlatchP
  port :vdd => [:xu_lq_is_eratwe_latch, :vd]
  port :gnd => [:xu_lq_is_eratwe_latch, :gd]
  port :clk => [:xu_lq_is_eratwe_latch, :clk]
  port :rst => [:xu_lq_is_eratwe_latch, :rst]
  port :xu_lq_act_q => [:xu_lq_is_eratwe_latch, :act]
  port :pc_func_slp_sl_force => [:xu_lq_is_eratwe_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_lq_is_eratwe_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_lq_is_eratwe_latch, :d_mode]
  port :pc_sg_0 => [:xu_lq_is_eratwe_latch, :sg]
  port :xu_lq_is_eratwe_latch_delay_lclkr => [:xu_lq_is_eratwe_latch, :delay_lclkr]
  port :xu_lq_is_eratwe_latch_mpw1_b => [:xu_lq_is_eratwe_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_lq_is_eratwe_latch, :mpw2_b]
  port :xu_lq_is_eratwe_latch_scin => [:xu_lq_is_eratwe_latch, :scin]
  port :xu_lq_is_eratwe_d => [:xu_lq_is_eratwe_latch, :din]
  port [:xu_lq_is_eratwe_latch, :scout] => :xu_lq_is_eratwe_latch_scout
  port [:xu_lq_is_eratwe_latch, :dout] => :xu_lq_is_eratwe_q

  instance :xu_lq_is_eratsx_latch, TriRlmlatchP
  port :vdd => [:xu_lq_is_eratsx_latch, :vd]
  port :gnd => [:xu_lq_is_eratsx_latch, :gd]
  port :clk => [:xu_lq_is_eratsx_latch, :clk]
  port :rst => [:xu_lq_is_eratsx_latch, :rst]
  port :xu_lq_act_q => [:xu_lq_is_eratsx_latch, :act]
  port :pc_func_slp_sl_force => [:xu_lq_is_eratsx_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_lq_is_eratsx_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_lq_is_eratsx_latch, :d_mode]
  port :pc_sg_0 => [:xu_lq_is_eratsx_latch, :sg]
  port :xu_lq_is_eratsx_latch_delay_lclkr => [:xu_lq_is_eratsx_latch, :delay_lclkr]
  port :xu_lq_is_eratsx_latch_mpw1_b => [:xu_lq_is_eratsx_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_lq_is_eratsx_latch, :mpw2_b]
  port :xu_lq_is_eratsx_latch_scin => [:xu_lq_is_eratsx_latch, :scin]
  port :xu_lq_is_eratsx_d => [:xu_lq_is_eratsx_latch, :din]
  port [:xu_lq_is_eratsx_latch, :scout] => :xu_lq_is_eratsx_latch_scout
  port [:xu_lq_is_eratsx_latch, :dout] => :xu_lq_is_eratsx_q

  instance :xu_lq_is_eratilx_latch, TriRlmlatchP
  port :vdd => [:xu_lq_is_eratilx_latch, :vd]
  port :gnd => [:xu_lq_is_eratilx_latch, :gd]
  port :clk => [:xu_lq_is_eratilx_latch, :clk]
  port :rst => [:xu_lq_is_eratilx_latch, :rst]
  port :xu_lq_act_q => [:xu_lq_is_eratilx_latch, :act]
  port :pc_func_slp_sl_force => [:xu_lq_is_eratilx_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_lq_is_eratilx_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_lq_is_eratilx_latch, :d_mode]
  port :pc_sg_0 => [:xu_lq_is_eratilx_latch, :sg]
  port :xu_lq_is_eratilx_latch_delay_lclkr => [:xu_lq_is_eratilx_latch, :delay_lclkr]
  port :xu_lq_is_eratilx_latch_mpw1_b => [:xu_lq_is_eratilx_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_lq_is_eratilx_latch, :mpw2_b]
  port :xu_lq_is_eratilx_latch_scin => [:xu_lq_is_eratilx_latch, :scin]
  port :xu_lq_is_eratilx_d => [:xu_lq_is_eratilx_latch, :din]
  port [:xu_lq_is_eratilx_latch, :scout] => :xu_lq_is_eratilx_latch_scout
  port [:xu_lq_is_eratilx_latch, :dout] => :xu_lq_is_eratilx_q

  instance :xu_lq_ws_latch, TriRlmregP13
  port :vdd => [:xu_lq_ws_latch, :vd]
  port :gnd => [:xu_lq_ws_latch, :gd]
  port :clk => [:xu_lq_ws_latch, :clk]
  port :rst => [:xu_lq_ws_latch, :rst]
  port :xu_lq_act_q => [:xu_lq_ws_latch, :act]
  port :pc_func_slp_sl_force => [:xu_lq_ws_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_lq_ws_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_lq_ws_latch, :d_mode]
  port :pc_sg_0 => [:xu_lq_ws_latch, :sg]
  port :xu_lq_ws_latch_delay_lclkr => [:xu_lq_ws_latch, :delay_lclkr]
  port :xu_lq_ws_latch_mpw1_b => [:xu_lq_ws_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_lq_ws_latch, :mpw2_b]
  port :xu_lq_ws_latch_scin => [:xu_lq_ws_latch, :scin]
  port :xu_lq_ws_d => [:xu_lq_ws_latch, :din]
  port [:xu_lq_ws_latch, :scout] => :xu_lq_ws_latch_scout
  port [:xu_lq_ws_latch, :dout] => :xu_lq_ws_q

  instance :xu_lq_ra_entry_latch, TriRlmregP19
  port :vdd => [:xu_lq_ra_entry_latch, :vd]
  port :gnd => [:xu_lq_ra_entry_latch, :gd]
  port :clk => [:xu_lq_ra_entry_latch, :clk]
  port :rst => [:xu_lq_ra_entry_latch, :rst]
  port :xu_lq_act_q => [:xu_lq_ra_entry_latch, :act]
  port :pc_func_slp_sl_force => [:xu_lq_ra_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_lq_ra_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_lq_ra_entry_latch, :d_mode]
  port :pc_sg_0 => [:xu_lq_ra_entry_latch, :sg]
  port :xu_lq_ra_entry_latch_delay_lclkr => [:xu_lq_ra_entry_latch, :delay_lclkr]
  port :xu_lq_ra_entry_latch_mpw1_b => [:xu_lq_ra_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_lq_ra_entry_latch, :mpw2_b]
  port :xu_lq_ra_entry_latch_scin => [:xu_lq_ra_entry_latch, :scin]
  port :xu_lq_ra_entry_d => [:xu_lq_ra_entry_latch, :din]
  port [:xu_lq_ra_entry_latch, :scout] => :xu_lq_ra_entry_latch_scout
  port [:xu_lq_ra_entry_latch, :dout] => :xu_lq_ra_entry_q

  instance :xu_lq_rs_data_latch, TriRlmregP
  port :vdd => [:xu_lq_rs_data_latch, :vd]
  port :gnd => [:xu_lq_rs_data_latch, :gd]
  port :clk => [:xu_lq_rs_data_latch, :clk]
  port :rst => [:xu_lq_rs_data_latch, :rst]
  port :xu_lq_act_q => [:xu_lq_rs_data_latch, :act]
  port :pc_func_slp_sl_force => [:xu_lq_rs_data_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_lq_rs_data_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_lq_rs_data_latch, :d_mode]
  port :pc_sg_0 => [:xu_lq_rs_data_latch, :sg]
  port :xu_lq_rs_data_latch_delay_lclkr => [:xu_lq_rs_data_latch, :delay_lclkr]
  port :xu_lq_rs_data_latch_mpw1_b => [:xu_lq_rs_data_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_lq_rs_data_latch, :mpw2_b]
  port :xu_lq_rs_data_latch_scin => [:xu_lq_rs_data_latch, :scin]
  port :xu_lq_rs_data_d => [:xu_lq_rs_data_latch, :din]
  port [:xu_lq_rs_data_latch, :scout] => :xu_lq_rs_data_latch_scout
  port [:xu_lq_rs_data_latch, :dout] => :xu_lq_rs_data_q

  instance :cp_flush_latch, TriRlmregP29
  port :vdd => [:cp_flush_latch, :vd]
  port :gnd => [:cp_flush_latch, :gd]
  port :clk => [:cp_flush_latch, :clk]
  port :rst => [:cp_flush_latch, :rst]
  port :tiup => [:cp_flush_latch, :act]
  port :pc_func_slp_sl_force => [:cp_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:cp_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:cp_flush_latch, :d_mode]
  port :pc_sg_0 => [:cp_flush_latch, :sg]
  port :cp_flush_latch_delay_lclkr => [:cp_flush_latch, :delay_lclkr]
  port :cp_flush_latch_mpw1_b => [:cp_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cp_flush_latch, :mpw2_b]
  port :cp_flush_latch_scin => [:cp_flush_latch, :scin]
  port :cp_flush_d => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_q

  instance :ex4_oldest_itag_latch, TriRlmlatchP
  port :vdd => [:ex4_oldest_itag_latch, :vd]
  port :gnd => [:ex4_oldest_itag_latch, :gd]
  port :clk => [:ex4_oldest_itag_latch, :clk]
  port :rst => [:ex4_oldest_itag_latch, :rst]
  port :ex3_stg_act_q => [:ex4_oldest_itag_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_oldest_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_oldest_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_oldest_itag_latch, :d_mode]
  port :pc_sg_0 => [:ex4_oldest_itag_latch, :sg]
  port :ex4_oldest_itag_latch_delay_lclkr => [:ex4_oldest_itag_latch, :delay_lclkr]
  port :ex4_oldest_itag_latch_mpw1_b => [:ex4_oldest_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_oldest_itag_latch, :mpw2_b]
  port :ex4_oldest_itag_latch_scin => [:ex4_oldest_itag_latch, :scin]
  port :ex4_oldest_itag_d => [:ex4_oldest_itag_latch, :din]
  port [:ex4_oldest_itag_latch, :scout] => :ex4_oldest_itag_latch_scout
  port [:ex4_oldest_itag_latch, :dout] => :ex4_oldest_itag_q

  instance :ex4_nonspec_val_latch, TriRlmlatchP
  port :vdd => [:ex4_nonspec_val_latch, :vd]
  port :gnd => [:ex4_nonspec_val_latch, :gd]
  port :clk => [:ex4_nonspec_val_latch, :clk]
  port :rst => [:ex4_nonspec_val_latch, :rst]
  port :tiup => [:ex4_nonspec_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_nonspec_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_nonspec_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_nonspec_val_latch, :d_mode]
  port :pc_sg_0 => [:ex4_nonspec_val_latch, :sg]
  port :ex4_nonspec_val_latch_delay_lclkr => [:ex4_nonspec_val_latch, :delay_lclkr]
  port :ex4_nonspec_val_latch_mpw1_b => [:ex4_nonspec_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_nonspec_val_latch, :mpw2_b]
  port :ex4_nonspec_val_latch_scin => [:ex4_nonspec_val_latch, :scin]
  port :ex4_nonspec_val_d => [:ex4_nonspec_val_latch, :din]
  port [:ex4_nonspec_val_latch, :scout] => :ex4_nonspec_val_latch_scout
  port [:ex4_nonspec_val_latch, :dout] => :ex4_nonspec_val_q

  instance :ex4_tlbmiss_latch, TriRlmlatchP
  port :vdd => [:ex4_tlbmiss_latch, :vd]
  port :gnd => [:ex4_tlbmiss_latch, :gd]
  port :clk => [:ex4_tlbmiss_latch, :clk]
  port :rst => [:ex4_tlbmiss_latch, :rst]
  port :tiup => [:ex4_tlbmiss_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_tlbmiss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_tlbmiss_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_tlbmiss_latch, :d_mode]
  port :pc_sg_0 => [:ex4_tlbmiss_latch, :sg]
  port :ex4_tlbmiss_latch_delay_lclkr => [:ex4_tlbmiss_latch, :delay_lclkr]
  port :ex4_tlbmiss_latch_mpw1_b => [:ex4_tlbmiss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_tlbmiss_latch, :mpw2_b]
  port :ex4_tlbmiss_latch_scin => [:ex4_tlbmiss_latch, :scin]
  port :ex4_tlbmiss_d => [:ex4_tlbmiss_latch, :din]
  port [:ex4_tlbmiss_latch, :scout] => :ex4_tlbmiss_latch_scout
  port [:ex4_tlbmiss_latch, :dout] => :ex4_tlbmiss_q

  instance :ex4_tlbinelig_latch, TriRlmlatchP
  port :vdd => [:ex4_tlbinelig_latch, :vd]
  port :gnd => [:ex4_tlbinelig_latch, :gd]
  port :clk => [:ex4_tlbinelig_latch, :clk]
  port :rst => [:ex4_tlbinelig_latch, :rst]
  port :tiup => [:ex4_tlbinelig_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_tlbinelig_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_tlbinelig_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_tlbinelig_latch, :d_mode]
  port :pc_sg_0 => [:ex4_tlbinelig_latch, :sg]
  port :ex4_tlbinelig_latch_delay_lclkr => [:ex4_tlbinelig_latch, :delay_lclkr]
  port :ex4_tlbinelig_latch_mpw1_b => [:ex4_tlbinelig_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_tlbinelig_latch, :mpw2_b]
  port :ex4_tlbinelig_latch_scin => [:ex4_tlbinelig_latch, :scin]
  port :ex4_tlbinelig_d => [:ex4_tlbinelig_latch, :din]
  port [:ex4_tlbinelig_latch, :scout] => :ex4_tlbinelig_latch_scout
  port [:ex4_tlbinelig_latch, :dout] => :ex4_tlbinelig_q

  instance :ex4_ptfault_latch, TriRlmlatchP
  port :vdd => [:ex4_ptfault_latch, :vd]
  port :gnd => [:ex4_ptfault_latch, :gd]
  port :clk => [:ex4_ptfault_latch, :clk]
  port :rst => [:ex4_ptfault_latch, :rst]
  port :tiup => [:ex4_ptfault_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_ptfault_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_ptfault_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_ptfault_latch, :d_mode]
  port :pc_sg_0 => [:ex4_ptfault_latch, :sg]
  port :ex4_ptfault_latch_delay_lclkr => [:ex4_ptfault_latch, :delay_lclkr]
  port :ex4_ptfault_latch_mpw1_b => [:ex4_ptfault_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_ptfault_latch, :mpw2_b]
  port :ex4_ptfault_latch_scin => [:ex4_ptfault_latch, :scin]
  port :ex4_ptfault_d => [:ex4_ptfault_latch, :din]
  port [:ex4_ptfault_latch, :scout] => :ex4_ptfault_latch_scout
  port [:ex4_ptfault_latch, :dout] => :ex4_ptfault_q

  instance :ex4_lratmiss_latch, TriRlmlatchP
  port :vdd => [:ex4_lratmiss_latch, :vd]
  port :gnd => [:ex4_lratmiss_latch, :gd]
  port :clk => [:ex4_lratmiss_latch, :clk]
  port :rst => [:ex4_lratmiss_latch, :rst]
  port :tiup => [:ex4_lratmiss_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_lratmiss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_lratmiss_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_lratmiss_latch, :d_mode]
  port :pc_sg_0 => [:ex4_lratmiss_latch, :sg]
  port :ex4_lratmiss_latch_delay_lclkr => [:ex4_lratmiss_latch, :delay_lclkr]
  port :ex4_lratmiss_latch_mpw1_b => [:ex4_lratmiss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_lratmiss_latch, :mpw2_b]
  port :ex4_lratmiss_latch_scin => [:ex4_lratmiss_latch, :scin]
  port :ex4_lratmiss_d => [:ex4_lratmiss_latch, :din]
  port [:ex4_lratmiss_latch, :scout] => :ex4_lratmiss_latch_scout
  port [:ex4_lratmiss_latch, :dout] => :ex4_lratmiss_q

  instance :ex4_tlb_multihit_latch, TriRlmlatchP
  port :vdd => [:ex4_tlb_multihit_latch, :vd]
  port :gnd => [:ex4_tlb_multihit_latch, :gd]
  port :clk => [:ex4_tlb_multihit_latch, :clk]
  port :rst => [:ex4_tlb_multihit_latch, :rst]
  port :tiup => [:ex4_tlb_multihit_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_tlb_multihit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_tlb_multihit_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_tlb_multihit_latch, :d_mode]
  port :pc_sg_0 => [:ex4_tlb_multihit_latch, :sg]
  port :ex4_tlb_multihit_latch_delay_lclkr => [:ex4_tlb_multihit_latch, :delay_lclkr]
  port :ex4_tlb_multihit_latch_mpw1_b => [:ex4_tlb_multihit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_tlb_multihit_latch, :mpw2_b]
  port :ex4_tlb_multihit_latch_scin => [:ex4_tlb_multihit_latch, :scin]
  port :ex4_tlb_multihit_d => [:ex4_tlb_multihit_latch, :din]
  port [:ex4_tlb_multihit_latch, :scout] => :ex4_tlb_multihit_latch_scout
  port [:ex4_tlb_multihit_latch, :dout] => :ex4_tlb_multihit_q

  instance :ex4_tlb_par_err_latch, TriRlmlatchP
  port :vdd => [:ex4_tlb_par_err_latch, :vd]
  port :gnd => [:ex4_tlb_par_err_latch, :gd]
  port :clk => [:ex4_tlb_par_err_latch, :clk]
  port :rst => [:ex4_tlb_par_err_latch, :rst]
  port :tiup => [:ex4_tlb_par_err_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_tlb_par_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_tlb_par_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_tlb_par_err_latch, :d_mode]
  port :pc_sg_0 => [:ex4_tlb_par_err_latch, :sg]
  port :ex4_tlb_par_err_latch_delay_lclkr => [:ex4_tlb_par_err_latch, :delay_lclkr]
  port :ex4_tlb_par_err_latch_mpw1_b => [:ex4_tlb_par_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_tlb_par_err_latch, :mpw2_b]
  port :ex4_tlb_par_err_latch_scin => [:ex4_tlb_par_err_latch, :scin]
  port :ex4_tlb_par_err_d => [:ex4_tlb_par_err_latch, :din]
  port [:ex4_tlb_par_err_latch, :scout] => :ex4_tlb_par_err_latch_scout
  port [:ex4_tlb_par_err_latch, :dout] => :ex4_tlb_par_err_q

  instance :ex4_lru_par_err_latch, TriRlmlatchP
  port :vdd => [:ex4_lru_par_err_latch, :vd]
  port :gnd => [:ex4_lru_par_err_latch, :gd]
  port :clk => [:ex4_lru_par_err_latch, :clk]
  port :rst => [:ex4_lru_par_err_latch, :rst]
  port :tiup => [:ex4_lru_par_err_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_lru_par_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_lru_par_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_lru_par_err_latch, :d_mode]
  port :pc_sg_0 => [:ex4_lru_par_err_latch, :sg]
  port :ex4_lru_par_err_latch_delay_lclkr => [:ex4_lru_par_err_latch, :delay_lclkr]
  port :ex4_lru_par_err_latch_mpw1_b => [:ex4_lru_par_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_lru_par_err_latch, :mpw2_b]
  port :ex4_lru_par_err_latch_scin => [:ex4_lru_par_err_latch, :scin]
  port :ex4_lru_par_err_d => [:ex4_lru_par_err_latch, :din]
  port [:ex4_lru_par_err_latch, :scout] => :ex4_lru_par_err_latch_scout
  port [:ex4_lru_par_err_latch, :dout] => :ex4_lru_par_err_q

  instance :ex4_tlb_excp_det_latch, TriRlmlatchP
  port :vdd => [:ex4_tlb_excp_det_latch, :vd]
  port :gnd => [:ex4_tlb_excp_det_latch, :gd]
  port :clk => [:ex4_tlb_excp_det_latch, :clk]
  port :rst => [:ex4_tlb_excp_det_latch, :rst]
  port :tiup => [:ex4_tlb_excp_det_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_tlb_excp_det_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_tlb_excp_det_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_tlb_excp_det_latch, :d_mode]
  port :pc_sg_0 => [:ex4_tlb_excp_det_latch, :sg]
  port :ex4_tlb_excp_det_latch_delay_lclkr => [:ex4_tlb_excp_det_latch, :delay_lclkr]
  port :ex4_tlb_excp_det_latch_mpw1_b => [:ex4_tlb_excp_det_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_tlb_excp_det_latch, :mpw2_b]
  port :ex4_tlb_excp_det_latch_scin => [:ex4_tlb_excp_det_latch, :scin]
  port :ex4_tlb_excp_det_d => [:ex4_tlb_excp_det_latch, :din]
  port [:ex4_tlb_excp_det_latch, :scout] => :ex4_tlb_excp_det_latch_scout
  port [:ex4_tlb_excp_det_latch, :dout] => :ex4_tlb_excp_det_q

  instance :ex3_eratm_itag_hit_latch, TriRlmregP14
  port :vdd => [:ex3_eratm_itag_hit_latch, :vd]
  port :gnd => [:ex3_eratm_itag_hit_latch, :gd]
  port :clk => [:ex3_eratm_itag_hit_latch, :clk]
  port :rst => [:ex3_eratm_itag_hit_latch, :rst]
  port :tiup => [:ex3_eratm_itag_hit_latch, :act]
  port :pc_func_slp_sl_force => [:ex3_eratm_itag_hit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex3_eratm_itag_hit_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex3_eratm_itag_hit_latch, :d_mode]
  port :pc_sg_0 => [:ex3_eratm_itag_hit_latch, :sg]
  port :ex3_eratm_itag_hit_latch_delay_lclkr => [:ex3_eratm_itag_hit_latch, :delay_lclkr]
  port :ex3_eratm_itag_hit_latch_mpw1_b => [:ex3_eratm_itag_hit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex3_eratm_itag_hit_latch, :mpw2_b]
  port :ex3_eratm_itag_hit_latch_scin => [:ex3_eratm_itag_hit_latch, :scin]
  port :ex3_eratm_itag_hit_d => [:ex3_eratm_itag_hit_latch, :din]
  port [:ex3_eratm_itag_hit_latch, :scout] => :ex3_eratm_itag_hit_latch_scout
  port [:ex3_eratm_itag_hit_latch, :dout] => :ex3_eratm_itag_hit_q

  instance :ex4_emq_excp_rpt_latch, TriRlmregP14
  port :vdd => [:ex4_emq_excp_rpt_latch, :vd]
  port :gnd => [:ex4_emq_excp_rpt_latch, :gd]
  port :clk => [:ex4_emq_excp_rpt_latch, :clk]
  port :rst => [:ex4_emq_excp_rpt_latch, :rst]
  port :tiup => [:ex4_emq_excp_rpt_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_emq_excp_rpt_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_emq_excp_rpt_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_emq_excp_rpt_latch, :d_mode]
  port :pc_sg_0 => [:ex4_emq_excp_rpt_latch, :sg]
  port :ex4_emq_excp_rpt_latch_delay_lclkr => [:ex4_emq_excp_rpt_latch, :delay_lclkr]
  port :ex4_emq_excp_rpt_latch_mpw1_b => [:ex4_emq_excp_rpt_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_emq_excp_rpt_latch, :mpw2_b]
  port :ex4_emq_excp_rpt_latch_scin => [:ex4_emq_excp_rpt_latch, :scin]
  port :ex4_emq_excp_rpt_d => [:ex4_emq_excp_rpt_latch, :din]
  port [:ex4_emq_excp_rpt_latch, :scout] => :ex4_emq_excp_rpt_latch_scout
  port [:ex4_emq_excp_rpt_latch, :dout] => :ex4_emq_excp_rpt_q

  instance :ex5_emq_excp_rpt_latch, TriRlmregP14
  port :vdd => [:ex5_emq_excp_rpt_latch, :vd]
  port :gnd => [:ex5_emq_excp_rpt_latch, :gd]
  port :clk => [:ex5_emq_excp_rpt_latch, :clk]
  port :rst => [:ex5_emq_excp_rpt_latch, :rst]
  port :tiup => [:ex5_emq_excp_rpt_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_emq_excp_rpt_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_emq_excp_rpt_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_emq_excp_rpt_latch, :d_mode]
  port :pc_sg_0 => [:ex5_emq_excp_rpt_latch, :sg]
  port :ex5_emq_excp_rpt_latch_delay_lclkr => [:ex5_emq_excp_rpt_latch, :delay_lclkr]
  port :ex5_emq_excp_rpt_latch_mpw1_b => [:ex5_emq_excp_rpt_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_emq_excp_rpt_latch, :mpw2_b]
  port :ex5_emq_excp_rpt_latch_scin => [:ex5_emq_excp_rpt_latch, :scin]
  port :ex5_emq_excp_rpt_d => [:ex5_emq_excp_rpt_latch, :din]
  port [:ex5_emq_excp_rpt_latch, :scout] => :ex5_emq_excp_rpt_latch_scout
  port [:ex5_emq_excp_rpt_latch, :dout] => :ex5_emq_excp_rpt_q

  instance :ex6_emq_excp_rpt_latch, TriRlmregP14
  port :vdd => [:ex6_emq_excp_rpt_latch, :vd]
  port :gnd => [:ex6_emq_excp_rpt_latch, :gd]
  port :clk => [:ex6_emq_excp_rpt_latch, :clk]
  port :rst => [:ex6_emq_excp_rpt_latch, :rst]
  port :tiup => [:ex6_emq_excp_rpt_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_emq_excp_rpt_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_emq_excp_rpt_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_emq_excp_rpt_latch, :d_mode]
  port :pc_sg_0 => [:ex6_emq_excp_rpt_latch, :sg]
  port :ex6_emq_excp_rpt_latch_delay_lclkr => [:ex6_emq_excp_rpt_latch, :delay_lclkr]
  port :ex6_emq_excp_rpt_latch_mpw1_b => [:ex6_emq_excp_rpt_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_emq_excp_rpt_latch, :mpw2_b]
  port :ex6_emq_excp_rpt_latch_scin => [:ex6_emq_excp_rpt_latch, :scin]
  port :ex6_emq_excp_rpt_d => [:ex6_emq_excp_rpt_latch, :din]
  port [:ex6_emq_excp_rpt_latch, :scout] => :ex6_emq_excp_rpt_latch_scout
  port [:ex6_emq_excp_rpt_latch, :dout] => :ex6_emq_excp_rpt_q

  instance :ex5_tlb_excp_val_latch, TriRlmregP29
  port :vdd => [:ex5_tlb_excp_val_latch, :vd]
  port :gnd => [:ex5_tlb_excp_val_latch, :gd]
  port :clk => [:ex5_tlb_excp_val_latch, :clk]
  port :rst => [:ex5_tlb_excp_val_latch, :rst]
  port :tiup => [:ex5_tlb_excp_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_tlb_excp_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_tlb_excp_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_tlb_excp_val_latch, :d_mode]
  port :pc_sg_0 => [:ex5_tlb_excp_val_latch, :sg]
  port :ex5_tlb_excp_val_latch_delay_lclkr => [:ex5_tlb_excp_val_latch, :delay_lclkr]
  port :ex5_tlb_excp_val_latch_mpw1_b => [:ex5_tlb_excp_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_tlb_excp_val_latch, :mpw2_b]
  port :ex5_tlb_excp_val_latch_scin => [:ex5_tlb_excp_val_latch, :scin]
  port :ex5_tlb_excp_val_d => [:ex5_tlb_excp_val_latch, :din]
  port [:ex5_tlb_excp_val_latch, :scout] => :ex5_tlb_excp_val_latch_scout
  port [:ex5_tlb_excp_val_latch, :dout] => :ex5_tlb_excp_val_q

  instance :ex6_tlb_excp_val_latch, TriRlmregP29
  port :vdd => [:ex6_tlb_excp_val_latch, :vd]
  port :gnd => [:ex6_tlb_excp_val_latch, :gd]
  port :clk => [:ex6_tlb_excp_val_latch, :clk]
  port :rst => [:ex6_tlb_excp_val_latch, :rst]
  port :tiup => [:ex6_tlb_excp_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_tlb_excp_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_tlb_excp_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_tlb_excp_val_latch, :d_mode]
  port :pc_sg_0 => [:ex6_tlb_excp_val_latch, :sg]
  port :ex6_tlb_excp_val_latch_delay_lclkr => [:ex6_tlb_excp_val_latch, :delay_lclkr]
  port :ex6_tlb_excp_val_latch_mpw1_b => [:ex6_tlb_excp_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_tlb_excp_val_latch, :mpw2_b]
  port :ex6_tlb_excp_val_latch_scin => [:ex6_tlb_excp_val_latch, :scin]
  port :ex6_tlb_excp_val_d => [:ex6_tlb_excp_val_latch, :din]
  port [:ex6_tlb_excp_val_latch, :scout] => :ex6_tlb_excp_val_latch_scout
  port [:ex6_tlb_excp_val_latch, :dout] => :ex6_tlb_excp_val_q

  instance :ex4_gate_miss_latch, TriRlmlatchP
  port :vdd => [:ex4_gate_miss_latch, :vd]
  port :gnd => [:ex4_gate_miss_latch, :gd]
  port :clk => [:ex4_gate_miss_latch, :clk]
  port :rst => [:ex4_gate_miss_latch, :rst]
  port :tiup => [:ex4_gate_miss_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_gate_miss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_gate_miss_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_gate_miss_latch, :d_mode]
  port :pc_sg_0 => [:ex4_gate_miss_latch, :sg]
  port :ex4_gate_miss_latch_delay_lclkr => [:ex4_gate_miss_latch, :delay_lclkr]
  port :ex4_gate_miss_latch_mpw1_b => [:ex4_gate_miss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_gate_miss_latch, :mpw2_b]
  port :ex4_gate_miss_latch_scin => [:ex4_gate_miss_latch, :scin]
  port :ex4_gate_miss_d => [:ex4_gate_miss_latch, :din]
  port [:ex4_gate_miss_latch, :scout] => :ex4_gate_miss_latch_scout
  port [:ex4_gate_miss_latch, :dout] => :ex4_gate_miss_q

  instance :ex4_full_restart_latch, TriRlmlatchP
  port :vdd => [:ex4_full_restart_latch, :vd]
  port :gnd => [:ex4_full_restart_latch, :gd]
  port :clk => [:ex4_full_restart_latch, :clk]
  port :rst => [:ex4_full_restart_latch, :rst]
  port :tiup => [:ex4_full_restart_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_full_restart_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_full_restart_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_full_restart_latch, :d_mode]
  port :pc_sg_0 => [:ex4_full_restart_latch, :sg]
  port :ex4_full_restart_latch_delay_lclkr => [:ex4_full_restart_latch, :delay_lclkr]
  port :ex4_full_restart_latch_mpw1_b => [:ex4_full_restart_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_full_restart_latch, :mpw2_b]
  port :ex4_full_restart_latch_scin => [:ex4_full_restart_latch, :scin]
  port :ex4_full_restart_d => [:ex4_full_restart_latch, :din]
  port [:ex4_full_restart_latch, :scout] => :ex4_full_restart_latch_scout
  port [:ex4_full_restart_latch, :dout] => :ex4_full_restart_q

  instance :ex4_itag_hit_restart_latch, TriRlmlatchP
  port :vdd => [:ex4_itag_hit_restart_latch, :vd]
  port :gnd => [:ex4_itag_hit_restart_latch, :gd]
  port :clk => [:ex4_itag_hit_restart_latch, :clk]
  port :rst => [:ex4_itag_hit_restart_latch, :rst]
  port :tiup => [:ex4_itag_hit_restart_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_itag_hit_restart_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_itag_hit_restart_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_itag_hit_restart_latch, :d_mode]
  port :pc_sg_0 => [:ex4_itag_hit_restart_latch, :sg]
  port :ex4_itag_hit_restart_latch_delay_lclkr => [:ex4_itag_hit_restart_latch, :delay_lclkr]
  port :ex4_itag_hit_restart_latch_mpw1_b => [:ex4_itag_hit_restart_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_itag_hit_restart_latch, :mpw2_b]
  port :ex4_itag_hit_restart_latch_scin => [:ex4_itag_hit_restart_latch, :scin]
  port :ex4_itag_hit_restart_d => [:ex4_itag_hit_restart_latch, :din]
  port [:ex4_itag_hit_restart_latch, :scout] => :ex4_itag_hit_restart_latch_scout
  port [:ex4_itag_hit_restart_latch, :dout] => :ex4_itag_hit_restart_q

  instance :ex4_epn_hit_restart_latch, TriRlmlatchP
  port :vdd => [:ex4_epn_hit_restart_latch, :vd]
  port :gnd => [:ex4_epn_hit_restart_latch, :gd]
  port :clk => [:ex4_epn_hit_restart_latch, :clk]
  port :rst => [:ex4_epn_hit_restart_latch, :rst]
  port :tiup => [:ex4_epn_hit_restart_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_epn_hit_restart_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_epn_hit_restart_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_epn_hit_restart_latch, :d_mode]
  port :pc_sg_0 => [:ex4_epn_hit_restart_latch, :sg]
  port :ex4_epn_hit_restart_latch_delay_lclkr => [:ex4_epn_hit_restart_latch, :delay_lclkr]
  port :ex4_epn_hit_restart_latch_mpw1_b => [:ex4_epn_hit_restart_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_epn_hit_restart_latch, :mpw2_b]
  port :ex4_epn_hit_restart_latch_scin => [:ex4_epn_hit_restart_latch, :scin]
  port :ex4_epn_hit_restart_d => [:ex4_epn_hit_restart_latch, :din]
  port [:ex4_epn_hit_restart_latch, :scout] => :ex4_epn_hit_restart_latch_scout
  port [:ex4_epn_hit_restart_latch, :dout] => :ex4_epn_hit_restart_q

  instance :ex4_setHold_latch, TriRlmlatchP
  port :vdd => [:ex4_setHold_latch, :vd]
  port :gnd => [:ex4_setHold_latch, :gd]
  port :clk => [:ex4_setHold_latch, :clk]
  port :rst => [:ex4_setHold_latch, :rst]
  port :tiup => [:ex4_setHold_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_setHold_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_setHold_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_setHold_latch, :d_mode]
  port :pc_sg_0 => [:ex4_setHold_latch, :sg]
  port :ex4_setHold_latch_delay_lclkr => [:ex4_setHold_latch, :delay_lclkr]
  port :ex4_setHold_latch_mpw1_b => [:ex4_setHold_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_setHold_latch, :mpw2_b]
  port :ex4_setHold_latch_scin => [:ex4_setHold_latch, :scin]
  port :ex4_setHold_d => [:ex4_setHold_latch, :din]
  port [:ex4_setHold_latch, :scout] => :ex4_setHold_latch_scout
  port [:ex4_setHold_latch, :dout] => :ex4_setHold_q

  instance :ex5_tlbreq_val_latch, TriRlmlatchP
  port :vdd => [:ex5_tlbreq_val_latch, :vd]
  port :gnd => [:ex5_tlbreq_val_latch, :gd]
  port :clk => [:ex5_tlbreq_val_latch, :clk]
  port :rst => [:ex5_tlbreq_val_latch, :rst]
  port :tiup => [:ex5_tlbreq_val_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_tlbreq_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_tlbreq_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_tlbreq_val_latch, :d_mode]
  port :pc_sg_0 => [:ex5_tlbreq_val_latch, :sg]
  port :ex5_tlbreq_val_latch_delay_lclkr => [:ex5_tlbreq_val_latch, :delay_lclkr]
  port :ex5_tlbreq_val_latch_mpw1_b => [:ex5_tlbreq_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_tlbreq_val_latch, :mpw2_b]
  port :ex5_tlbreq_val_latch_scin => [:ex5_tlbreq_val_latch, :scin]
  port :ex5_tlbreq_val_d => [:ex5_tlbreq_val_latch, :din]
  port [:ex5_tlbreq_val_latch, :scout] => :ex5_tlbreq_val_latch_scout
  port [:ex5_tlbreq_val_latch, :dout] => :ex5_tlbreq_val_q

  instance :ex5_tlbreq_nonspec_latch, TriRlmlatchP
  port :vdd => [:ex5_tlbreq_nonspec_latch, :vd]
  port :gnd => [:ex5_tlbreq_nonspec_latch, :gd]
  port :clk => [:ex5_tlbreq_nonspec_latch, :clk]
  port :rst => [:ex5_tlbreq_nonspec_latch, :rst]
  port :ex4_stg_act_q => [:ex5_tlbreq_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_tlbreq_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_tlbreq_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_tlbreq_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:ex5_tlbreq_nonspec_latch, :sg]
  port :ex5_tlbreq_nonspec_latch_delay_lclkr => [:ex5_tlbreq_nonspec_latch, :delay_lclkr]
  port :ex5_tlbreq_nonspec_latch_mpw1_b => [:ex5_tlbreq_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_tlbreq_nonspec_latch, :mpw2_b]
  port :ex5_tlbreq_nonspec_latch_scin => [:ex5_tlbreq_nonspec_latch, :scin]
  port :ex5_tlbreq_nonspec_d => [:ex5_tlbreq_nonspec_latch, :din]
  port [:ex5_tlbreq_nonspec_latch, :scout] => :ex5_tlbreq_nonspec_latch_scout
  port [:ex5_tlbreq_nonspec_latch, :dout] => :ex5_tlbreq_nonspec_q

  instance :ex5_thdid_latch, TriRlmregP29
  port :vdd => [:ex5_thdid_latch, :vd]
  port :gnd => [:ex5_thdid_latch, :gd]
  port :clk => [:ex5_thdid_latch, :clk]
  port :rst => [:ex5_thdid_latch, :rst]
  port :ex4_stg_act_q => [:ex5_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_thdid_latch, :d_mode]
  port :pc_sg_0 => [:ex5_thdid_latch, :sg]
  port :ex5_thdid_latch_delay_lclkr => [:ex5_thdid_latch, :delay_lclkr]
  port :ex5_thdid_latch_mpw1_b => [:ex5_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_thdid_latch, :mpw2_b]
  port :ex5_thdid_latch_scin => [:ex5_thdid_latch, :scin]
  port :ex5_thdid_d => [:ex5_thdid_latch, :din]
  port [:ex5_thdid_latch, :scout] => :ex5_thdid_latch_scout
  port [:ex5_thdid_latch, :dout] => :ex5_thdid_q

  instance :ex5_emq_latch, TriRlmregP14
  port :vdd => [:ex5_emq_latch, :vd]
  port :gnd => [:ex5_emq_latch, :gd]
  port :clk => [:ex5_emq_latch, :clk]
  port :rst => [:ex5_emq_latch, :rst]
  port :ex4_stg_act_q => [:ex5_emq_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_emq_latch, :d_mode]
  port :pc_sg_0 => [:ex5_emq_latch, :sg]
  port :ex5_emq_latch_delay_lclkr => [:ex5_emq_latch, :delay_lclkr]
  port :ex5_emq_latch_mpw1_b => [:ex5_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_emq_latch, :mpw2_b]
  port :ex5_emq_latch_scin => [:ex5_emq_latch, :scin]
  port :ex5_emq_d => [:ex5_emq_latch, :din]
  port [:ex5_emq_latch, :scout] => :ex5_emq_latch_scout
  port [:ex5_emq_latch, :dout] => :ex5_emq_q

  instance :ex5_tlbreq_ttype_latch, TriRlmregP13
  port :vdd => [:ex5_tlbreq_ttype_latch, :vd]
  port :gnd => [:ex5_tlbreq_ttype_latch, :gd]
  port :clk => [:ex5_tlbreq_ttype_latch, :clk]
  port :rst => [:ex5_tlbreq_ttype_latch, :rst]
  port :ex4_stg_act_q => [:ex5_tlbreq_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_tlbreq_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_tlbreq_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_tlbreq_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex5_tlbreq_ttype_latch, :sg]
  port :ex5_tlbreq_ttype_latch_delay_lclkr => [:ex5_tlbreq_ttype_latch, :delay_lclkr]
  port :ex5_tlbreq_ttype_latch_mpw1_b => [:ex5_tlbreq_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_tlbreq_ttype_latch, :mpw2_b]
  port :ex5_tlbreq_ttype_latch_scin => [:ex5_tlbreq_ttype_latch, :scin]
  port :ex5_tlbreq_ttype_d => [:ex5_tlbreq_ttype_latch, :din]
  port [:ex5_tlbreq_ttype_latch, :scout] => :ex5_tlbreq_ttype_latch_scout
  port [:ex5_tlbreq_ttype_latch, :dout] => :ex5_tlbreq_ttype_q

  instance :ex5_perf_dtlb_latch, TriRlmregP29
  port :vdd => [:ex5_perf_dtlb_latch, :vd]
  port :gnd => [:ex5_perf_dtlb_latch, :gd]
  port :clk => [:ex5_perf_dtlb_latch, :clk]
  port :rst => [:ex5_perf_dtlb_latch, :rst]
  port :ex4_stg_act_q => [:ex5_perf_dtlb_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_perf_dtlb_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_perf_dtlb_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_perf_dtlb_latch, :d_mode]
  port :pc_sg_0 => [:ex5_perf_dtlb_latch, :sg]
  port :ex5_perf_dtlb_latch_delay_lclkr => [:ex5_perf_dtlb_latch, :delay_lclkr]
  port :ex5_perf_dtlb_latch_mpw1_b => [:ex5_perf_dtlb_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_perf_dtlb_latch, :mpw2_b]
  port :ex5_perf_dtlb_latch_scin => [:ex5_perf_dtlb_latch, :scin]
  port :ex5_perf_dtlb_d => [:ex5_perf_dtlb_latch, :din]
  port [:ex5_perf_dtlb_latch, :scout] => :ex5_perf_dtlb_latch_scout
  port [:ex5_perf_dtlb_latch, :dout] => :ex5_perf_dtlb_q

  instance :derat_dcc_clr_hold_latch, TriRlmregP29
  port :vdd => [:derat_dcc_clr_hold_latch, :vd]
  port :gnd => [:derat_dcc_clr_hold_latch, :gd]
  port :clk => [:derat_dcc_clr_hold_latch, :clk]
  port :rst => [:derat_dcc_clr_hold_latch, :rst]
  port :tiup => [:derat_dcc_clr_hold_latch, :act]
  port :pc_func_slp_sl_force => [:derat_dcc_clr_hold_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_dcc_clr_hold_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_dcc_clr_hold_latch, :d_mode]
  port :pc_sg_0 => [:derat_dcc_clr_hold_latch, :sg]
  port :derat_dcc_clr_hold_latch_delay_lclkr => [:derat_dcc_clr_hold_latch, :delay_lclkr]
  port :derat_dcc_clr_hold_latch_mpw1_b => [:derat_dcc_clr_hold_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_dcc_clr_hold_latch, :mpw2_b]
  port :derat_dcc_clr_hold_latch_scin => [:derat_dcc_clr_hold_latch, :scin]
  port :derat_dcc_clr_hold_d => [:derat_dcc_clr_hold_latch, :din]
  port [:derat_dcc_clr_hold_latch, :scout] => :derat_dcc_clr_hold_latch_scout
  port [:derat_dcc_clr_hold_latch, :dout] => :derat_dcc_clr_hold_q

  instance :eratm_entry_state_0_eratm_entry_state_latch, TriRlmregP22
  port :vdd => [:eratm_entry_state_0_eratm_entry_state_latch, :vd]
  port :gnd => [:eratm_entry_state_0_eratm_entry_state_latch, :gd]
  port :clk => [:eratm_entry_state_0_eratm_entry_state_latch, :clk]
  port :rst => [:eratm_entry_state_0_eratm_entry_state_latch, :rst]
  port :tiup => [:eratm_entry_state_0_eratm_entry_state_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_state_0_eratm_entry_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_state_0_eratm_entry_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_state_0_eratm_entry_state_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_state_0_eratm_entry_state_latch, :sg]
  port :eratm_entry_state_0_eratm_entry_state_latch_delay_lclkr => [:eratm_entry_state_0_eratm_entry_state_latch, :delay_lclkr]
  port :eratm_entry_state_0_eratm_entry_state_latch_mpw1_b => [:eratm_entry_state_0_eratm_entry_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_state_0_eratm_entry_state_latch, :mpw2_b]
  port :eratm_entry_state_0_eratm_entry_state_latch_scin => [:eratm_entry_state_0_eratm_entry_state_latch, :scin]
  port :eratm_entry_state_0_eratm_entry_state_latch_din => [:eratm_entry_state_0_eratm_entry_state_latch, :din]
  port [:eratm_entry_state_0_eratm_entry_state_latch, :scout] => :eratm_entry_state_0_eratm_entry_state_latch_scout
  port [:eratm_entry_state_0_eratm_entry_state_latch, :dout] => :eratm_entry_state_0_eratm_entry_state_latch_dout

  instance :eratm_entry_state_1_eratm_entry_state_latch, TriRlmregP22
  port :vdd => [:eratm_entry_state_1_eratm_entry_state_latch, :vd]
  port :gnd => [:eratm_entry_state_1_eratm_entry_state_latch, :gd]
  port :clk => [:eratm_entry_state_1_eratm_entry_state_latch, :clk]
  port :rst => [:eratm_entry_state_1_eratm_entry_state_latch, :rst]
  port :tiup => [:eratm_entry_state_1_eratm_entry_state_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_state_1_eratm_entry_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_state_1_eratm_entry_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_state_1_eratm_entry_state_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_state_1_eratm_entry_state_latch, :sg]
  port :eratm_entry_state_1_eratm_entry_state_latch_delay_lclkr => [:eratm_entry_state_1_eratm_entry_state_latch, :delay_lclkr]
  port :eratm_entry_state_1_eratm_entry_state_latch_mpw1_b => [:eratm_entry_state_1_eratm_entry_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_state_1_eratm_entry_state_latch, :mpw2_b]
  port :eratm_entry_state_1_eratm_entry_state_latch_scin => [:eratm_entry_state_1_eratm_entry_state_latch, :scin]
  port :eratm_entry_state_1_eratm_entry_state_latch_din => [:eratm_entry_state_1_eratm_entry_state_latch, :din]
  port [:eratm_entry_state_1_eratm_entry_state_latch, :scout] => :eratm_entry_state_1_eratm_entry_state_latch_scout
  port [:eratm_entry_state_1_eratm_entry_state_latch, :dout] => :eratm_entry_state_1_eratm_entry_state_latch_dout

  instance :eratm_entry_state_2_eratm_entry_state_latch, TriRlmregP22
  port :vdd => [:eratm_entry_state_2_eratm_entry_state_latch, :vd]
  port :gnd => [:eratm_entry_state_2_eratm_entry_state_latch, :gd]
  port :clk => [:eratm_entry_state_2_eratm_entry_state_latch, :clk]
  port :rst => [:eratm_entry_state_2_eratm_entry_state_latch, :rst]
  port :tiup => [:eratm_entry_state_2_eratm_entry_state_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_state_2_eratm_entry_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_state_2_eratm_entry_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_state_2_eratm_entry_state_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_state_2_eratm_entry_state_latch, :sg]
  port :eratm_entry_state_2_eratm_entry_state_latch_delay_lclkr => [:eratm_entry_state_2_eratm_entry_state_latch, :delay_lclkr]
  port :eratm_entry_state_2_eratm_entry_state_latch_mpw1_b => [:eratm_entry_state_2_eratm_entry_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_state_2_eratm_entry_state_latch, :mpw2_b]
  port :eratm_entry_state_2_eratm_entry_state_latch_scin => [:eratm_entry_state_2_eratm_entry_state_latch, :scin]
  port :eratm_entry_state_2_eratm_entry_state_latch_din => [:eratm_entry_state_2_eratm_entry_state_latch, :din]
  port [:eratm_entry_state_2_eratm_entry_state_latch, :scout] => :eratm_entry_state_2_eratm_entry_state_latch_scout
  port [:eratm_entry_state_2_eratm_entry_state_latch, :dout] => :eratm_entry_state_2_eratm_entry_state_latch_dout

  instance :eratm_entry_state_3_eratm_entry_state_latch, TriRlmregP22
  port :vdd => [:eratm_entry_state_3_eratm_entry_state_latch, :vd]
  port :gnd => [:eratm_entry_state_3_eratm_entry_state_latch, :gd]
  port :clk => [:eratm_entry_state_3_eratm_entry_state_latch, :clk]
  port :rst => [:eratm_entry_state_3_eratm_entry_state_latch, :rst]
  port :tiup => [:eratm_entry_state_3_eratm_entry_state_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_state_3_eratm_entry_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_state_3_eratm_entry_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_state_3_eratm_entry_state_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_state_3_eratm_entry_state_latch, :sg]
  port :eratm_entry_state_3_eratm_entry_state_latch_delay_lclkr => [:eratm_entry_state_3_eratm_entry_state_latch, :delay_lclkr]
  port :eratm_entry_state_3_eratm_entry_state_latch_mpw1_b => [:eratm_entry_state_3_eratm_entry_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_state_3_eratm_entry_state_latch, :mpw2_b]
  port :eratm_entry_state_3_eratm_entry_state_latch_scin => [:eratm_entry_state_3_eratm_entry_state_latch, :scin]
  port :eratm_entry_state_3_eratm_entry_state_latch_din => [:eratm_entry_state_3_eratm_entry_state_latch, :din]
  port [:eratm_entry_state_3_eratm_entry_state_latch, :scout] => :eratm_entry_state_3_eratm_entry_state_latch_scout
  port [:eratm_entry_state_3_eratm_entry_state_latch, :dout] => :eratm_entry_state_3_eratm_entry_state_latch_dout

  instance :eratm_entry_itag_0_eratm_entry_itag_latch, TriRlmregP31
  port :vdd => [:eratm_entry_itag_0_eratm_entry_itag_latch, :vd]
  port :gnd => [:eratm_entry_itag_0_eratm_entry_itag_latch, :gd]
  port :clk => [:eratm_entry_itag_0_eratm_entry_itag_latch, :clk]
  port :rst => [:eratm_entry_itag_0_eratm_entry_itag_latch, :rst]
  port :eratm_entry_itag_0_eratm_entry_itag_latch_act => [:eratm_entry_itag_0_eratm_entry_itag_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_itag_0_eratm_entry_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_itag_0_eratm_entry_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_itag_0_eratm_entry_itag_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_itag_0_eratm_entry_itag_latch, :sg]
  port :eratm_entry_itag_0_eratm_entry_itag_latch_delay_lclkr => [:eratm_entry_itag_0_eratm_entry_itag_latch, :delay_lclkr]
  port :eratm_entry_itag_0_eratm_entry_itag_latch_mpw1_b => [:eratm_entry_itag_0_eratm_entry_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_itag_0_eratm_entry_itag_latch, :mpw2_b]
  port :eratm_entry_itag_0_eratm_entry_itag_latch_scin => [:eratm_entry_itag_0_eratm_entry_itag_latch, :scin]
  port :eratm_entry_itag_0_eratm_entry_itag_latch_din => [:eratm_entry_itag_0_eratm_entry_itag_latch, :din]
  port [:eratm_entry_itag_0_eratm_entry_itag_latch, :scout] => :eratm_entry_itag_0_eratm_entry_itag_latch_scout
  port [:eratm_entry_itag_0_eratm_entry_itag_latch, :dout] => :eratm_entry_itag_0_eratm_entry_itag_latch_dout

  instance :eratm_entry_itag_1_eratm_entry_itag_latch, TriRlmregP31
  port :vdd => [:eratm_entry_itag_1_eratm_entry_itag_latch, :vd]
  port :gnd => [:eratm_entry_itag_1_eratm_entry_itag_latch, :gd]
  port :clk => [:eratm_entry_itag_1_eratm_entry_itag_latch, :clk]
  port :rst => [:eratm_entry_itag_1_eratm_entry_itag_latch, :rst]
  port :eratm_entry_itag_1_eratm_entry_itag_latch_act => [:eratm_entry_itag_1_eratm_entry_itag_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_itag_1_eratm_entry_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_itag_1_eratm_entry_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_itag_1_eratm_entry_itag_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_itag_1_eratm_entry_itag_latch, :sg]
  port :eratm_entry_itag_1_eratm_entry_itag_latch_delay_lclkr => [:eratm_entry_itag_1_eratm_entry_itag_latch, :delay_lclkr]
  port :eratm_entry_itag_1_eratm_entry_itag_latch_mpw1_b => [:eratm_entry_itag_1_eratm_entry_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_itag_1_eratm_entry_itag_latch, :mpw2_b]
  port :eratm_entry_itag_1_eratm_entry_itag_latch_scin => [:eratm_entry_itag_1_eratm_entry_itag_latch, :scin]
  port :eratm_entry_itag_1_eratm_entry_itag_latch_din => [:eratm_entry_itag_1_eratm_entry_itag_latch, :din]
  port [:eratm_entry_itag_1_eratm_entry_itag_latch, :scout] => :eratm_entry_itag_1_eratm_entry_itag_latch_scout
  port [:eratm_entry_itag_1_eratm_entry_itag_latch, :dout] => :eratm_entry_itag_1_eratm_entry_itag_latch_dout

  instance :eratm_entry_itag_2_eratm_entry_itag_latch, TriRlmregP31
  port :vdd => [:eratm_entry_itag_2_eratm_entry_itag_latch, :vd]
  port :gnd => [:eratm_entry_itag_2_eratm_entry_itag_latch, :gd]
  port :clk => [:eratm_entry_itag_2_eratm_entry_itag_latch, :clk]
  port :rst => [:eratm_entry_itag_2_eratm_entry_itag_latch, :rst]
  port :eratm_entry_itag_2_eratm_entry_itag_latch_act => [:eratm_entry_itag_2_eratm_entry_itag_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_itag_2_eratm_entry_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_itag_2_eratm_entry_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_itag_2_eratm_entry_itag_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_itag_2_eratm_entry_itag_latch, :sg]
  port :eratm_entry_itag_2_eratm_entry_itag_latch_delay_lclkr => [:eratm_entry_itag_2_eratm_entry_itag_latch, :delay_lclkr]
  port :eratm_entry_itag_2_eratm_entry_itag_latch_mpw1_b => [:eratm_entry_itag_2_eratm_entry_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_itag_2_eratm_entry_itag_latch, :mpw2_b]
  port :eratm_entry_itag_2_eratm_entry_itag_latch_scin => [:eratm_entry_itag_2_eratm_entry_itag_latch, :scin]
  port :eratm_entry_itag_2_eratm_entry_itag_latch_din => [:eratm_entry_itag_2_eratm_entry_itag_latch, :din]
  port [:eratm_entry_itag_2_eratm_entry_itag_latch, :scout] => :eratm_entry_itag_2_eratm_entry_itag_latch_scout
  port [:eratm_entry_itag_2_eratm_entry_itag_latch, :dout] => :eratm_entry_itag_2_eratm_entry_itag_latch_dout

  instance :eratm_entry_itag_3_eratm_entry_itag_latch, TriRlmregP31
  port :vdd => [:eratm_entry_itag_3_eratm_entry_itag_latch, :vd]
  port :gnd => [:eratm_entry_itag_3_eratm_entry_itag_latch, :gd]
  port :clk => [:eratm_entry_itag_3_eratm_entry_itag_latch, :clk]
  port :rst => [:eratm_entry_itag_3_eratm_entry_itag_latch, :rst]
  port :eratm_entry_itag_3_eratm_entry_itag_latch_act => [:eratm_entry_itag_3_eratm_entry_itag_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_itag_3_eratm_entry_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_itag_3_eratm_entry_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_itag_3_eratm_entry_itag_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_itag_3_eratm_entry_itag_latch, :sg]
  port :eratm_entry_itag_3_eratm_entry_itag_latch_delay_lclkr => [:eratm_entry_itag_3_eratm_entry_itag_latch, :delay_lclkr]
  port :eratm_entry_itag_3_eratm_entry_itag_latch_mpw1_b => [:eratm_entry_itag_3_eratm_entry_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_itag_3_eratm_entry_itag_latch, :mpw2_b]
  port :eratm_entry_itag_3_eratm_entry_itag_latch_scin => [:eratm_entry_itag_3_eratm_entry_itag_latch, :scin]
  port :eratm_entry_itag_3_eratm_entry_itag_latch_din => [:eratm_entry_itag_3_eratm_entry_itag_latch, :din]
  port [:eratm_entry_itag_3_eratm_entry_itag_latch, :scout] => :eratm_entry_itag_3_eratm_entry_itag_latch_scout
  port [:eratm_entry_itag_3_eratm_entry_itag_latch, :dout] => :eratm_entry_itag_3_eratm_entry_itag_latch_dout

  instance :eratm_entry_tid_0_eratm_entry_tid_latch, TriRlmregP29
  port :vdd => [:eratm_entry_tid_0_eratm_entry_tid_latch, :vd]
  port :gnd => [:eratm_entry_tid_0_eratm_entry_tid_latch, :gd]
  port :clk => [:eratm_entry_tid_0_eratm_entry_tid_latch, :clk]
  port :rst => [:eratm_entry_tid_0_eratm_entry_tid_latch, :rst]
  port :eratm_entry_tid_0_eratm_entry_tid_latch_act => [:eratm_entry_tid_0_eratm_entry_tid_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_tid_0_eratm_entry_tid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_tid_0_eratm_entry_tid_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_tid_0_eratm_entry_tid_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_tid_0_eratm_entry_tid_latch, :sg]
  port :eratm_entry_tid_0_eratm_entry_tid_latch_delay_lclkr => [:eratm_entry_tid_0_eratm_entry_tid_latch, :delay_lclkr]
  port :eratm_entry_tid_0_eratm_entry_tid_latch_mpw1_b => [:eratm_entry_tid_0_eratm_entry_tid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_tid_0_eratm_entry_tid_latch, :mpw2_b]
  port :eratm_entry_tid_0_eratm_entry_tid_latch_scin => [:eratm_entry_tid_0_eratm_entry_tid_latch, :scin]
  port :eratm_entry_tid_0_eratm_entry_tid_latch_din => [:eratm_entry_tid_0_eratm_entry_tid_latch, :din]
  port [:eratm_entry_tid_0_eratm_entry_tid_latch, :scout] => :eratm_entry_tid_0_eratm_entry_tid_latch_scout
  port [:eratm_entry_tid_0_eratm_entry_tid_latch, :dout] => :eratm_entry_tid_0_eratm_entry_tid_latch_dout

  instance :eratm_entry_tid_1_eratm_entry_tid_latch, TriRlmregP29
  port :vdd => [:eratm_entry_tid_1_eratm_entry_tid_latch, :vd]
  port :gnd => [:eratm_entry_tid_1_eratm_entry_tid_latch, :gd]
  port :clk => [:eratm_entry_tid_1_eratm_entry_tid_latch, :clk]
  port :rst => [:eratm_entry_tid_1_eratm_entry_tid_latch, :rst]
  port :eratm_entry_tid_1_eratm_entry_tid_latch_act => [:eratm_entry_tid_1_eratm_entry_tid_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_tid_1_eratm_entry_tid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_tid_1_eratm_entry_tid_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_tid_1_eratm_entry_tid_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_tid_1_eratm_entry_tid_latch, :sg]
  port :eratm_entry_tid_1_eratm_entry_tid_latch_delay_lclkr => [:eratm_entry_tid_1_eratm_entry_tid_latch, :delay_lclkr]
  port :eratm_entry_tid_1_eratm_entry_tid_latch_mpw1_b => [:eratm_entry_tid_1_eratm_entry_tid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_tid_1_eratm_entry_tid_latch, :mpw2_b]
  port :eratm_entry_tid_1_eratm_entry_tid_latch_scin => [:eratm_entry_tid_1_eratm_entry_tid_latch, :scin]
  port :eratm_entry_tid_1_eratm_entry_tid_latch_din => [:eratm_entry_tid_1_eratm_entry_tid_latch, :din]
  port [:eratm_entry_tid_1_eratm_entry_tid_latch, :scout] => :eratm_entry_tid_1_eratm_entry_tid_latch_scout
  port [:eratm_entry_tid_1_eratm_entry_tid_latch, :dout] => :eratm_entry_tid_1_eratm_entry_tid_latch_dout

  instance :eratm_entry_tid_2_eratm_entry_tid_latch, TriRlmregP29
  port :vdd => [:eratm_entry_tid_2_eratm_entry_tid_latch, :vd]
  port :gnd => [:eratm_entry_tid_2_eratm_entry_tid_latch, :gd]
  port :clk => [:eratm_entry_tid_2_eratm_entry_tid_latch, :clk]
  port :rst => [:eratm_entry_tid_2_eratm_entry_tid_latch, :rst]
  port :eratm_entry_tid_2_eratm_entry_tid_latch_act => [:eratm_entry_tid_2_eratm_entry_tid_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_tid_2_eratm_entry_tid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_tid_2_eratm_entry_tid_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_tid_2_eratm_entry_tid_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_tid_2_eratm_entry_tid_latch, :sg]
  port :eratm_entry_tid_2_eratm_entry_tid_latch_delay_lclkr => [:eratm_entry_tid_2_eratm_entry_tid_latch, :delay_lclkr]
  port :eratm_entry_tid_2_eratm_entry_tid_latch_mpw1_b => [:eratm_entry_tid_2_eratm_entry_tid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_tid_2_eratm_entry_tid_latch, :mpw2_b]
  port :eratm_entry_tid_2_eratm_entry_tid_latch_scin => [:eratm_entry_tid_2_eratm_entry_tid_latch, :scin]
  port :eratm_entry_tid_2_eratm_entry_tid_latch_din => [:eratm_entry_tid_2_eratm_entry_tid_latch, :din]
  port [:eratm_entry_tid_2_eratm_entry_tid_latch, :scout] => :eratm_entry_tid_2_eratm_entry_tid_latch_scout
  port [:eratm_entry_tid_2_eratm_entry_tid_latch, :dout] => :eratm_entry_tid_2_eratm_entry_tid_latch_dout

  instance :eratm_entry_tid_3_eratm_entry_tid_latch, TriRlmregP29
  port :vdd => [:eratm_entry_tid_3_eratm_entry_tid_latch, :vd]
  port :gnd => [:eratm_entry_tid_3_eratm_entry_tid_latch, :gd]
  port :clk => [:eratm_entry_tid_3_eratm_entry_tid_latch, :clk]
  port :rst => [:eratm_entry_tid_3_eratm_entry_tid_latch, :rst]
  port :eratm_entry_tid_3_eratm_entry_tid_latch_act => [:eratm_entry_tid_3_eratm_entry_tid_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_tid_3_eratm_entry_tid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_tid_3_eratm_entry_tid_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_tid_3_eratm_entry_tid_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_tid_3_eratm_entry_tid_latch, :sg]
  port :eratm_entry_tid_3_eratm_entry_tid_latch_delay_lclkr => [:eratm_entry_tid_3_eratm_entry_tid_latch, :delay_lclkr]
  port :eratm_entry_tid_3_eratm_entry_tid_latch_mpw1_b => [:eratm_entry_tid_3_eratm_entry_tid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_tid_3_eratm_entry_tid_latch, :mpw2_b]
  port :eratm_entry_tid_3_eratm_entry_tid_latch_scin => [:eratm_entry_tid_3_eratm_entry_tid_latch, :scin]
  port :eratm_entry_tid_3_eratm_entry_tid_latch_din => [:eratm_entry_tid_3_eratm_entry_tid_latch, :din]
  port [:eratm_entry_tid_3_eratm_entry_tid_latch, :scout] => :eratm_entry_tid_3_eratm_entry_tid_latch_scout
  port [:eratm_entry_tid_3_eratm_entry_tid_latch, :dout] => :eratm_entry_tid_3_eratm_entry_tid_latch_dout

  instance :eratm_entry_epn_0_eratm_entry_epn_latch, TriRlmregP56
  port :vdd => [:eratm_entry_epn_0_eratm_entry_epn_latch, :vd]
  port :gnd => [:eratm_entry_epn_0_eratm_entry_epn_latch, :gd]
  port :clk => [:eratm_entry_epn_0_eratm_entry_epn_latch, :clk]
  port :rst => [:eratm_entry_epn_0_eratm_entry_epn_latch, :rst]
  port :eratm_entry_epn_0_eratm_entry_epn_latch_act => [:eratm_entry_epn_0_eratm_entry_epn_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_epn_0_eratm_entry_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_epn_0_eratm_entry_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_epn_0_eratm_entry_epn_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_epn_0_eratm_entry_epn_latch, :sg]
  port :eratm_entry_epn_0_eratm_entry_epn_latch_delay_lclkr => [:eratm_entry_epn_0_eratm_entry_epn_latch, :delay_lclkr]
  port :eratm_entry_epn_0_eratm_entry_epn_latch_mpw1_b => [:eratm_entry_epn_0_eratm_entry_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_epn_0_eratm_entry_epn_latch, :mpw2_b]
  port :eratm_entry_epn_0_eratm_entry_epn_latch_scin => [:eratm_entry_epn_0_eratm_entry_epn_latch, :scin]
  port :eratm_entry_epn_0_eratm_entry_epn_latch_din => [:eratm_entry_epn_0_eratm_entry_epn_latch, :din]
  port [:eratm_entry_epn_0_eratm_entry_epn_latch, :scout] => :eratm_entry_epn_0_eratm_entry_epn_latch_scout
  port [:eratm_entry_epn_0_eratm_entry_epn_latch, :dout] => :eratm_entry_epn_0_eratm_entry_epn_latch_dout

  instance :eratm_entry_epn_1_eratm_entry_epn_latch, TriRlmregP56
  port :vdd => [:eratm_entry_epn_1_eratm_entry_epn_latch, :vd]
  port :gnd => [:eratm_entry_epn_1_eratm_entry_epn_latch, :gd]
  port :clk => [:eratm_entry_epn_1_eratm_entry_epn_latch, :clk]
  port :rst => [:eratm_entry_epn_1_eratm_entry_epn_latch, :rst]
  port :eratm_entry_epn_1_eratm_entry_epn_latch_act => [:eratm_entry_epn_1_eratm_entry_epn_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_epn_1_eratm_entry_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_epn_1_eratm_entry_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_epn_1_eratm_entry_epn_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_epn_1_eratm_entry_epn_latch, :sg]
  port :eratm_entry_epn_1_eratm_entry_epn_latch_delay_lclkr => [:eratm_entry_epn_1_eratm_entry_epn_latch, :delay_lclkr]
  port :eratm_entry_epn_1_eratm_entry_epn_latch_mpw1_b => [:eratm_entry_epn_1_eratm_entry_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_epn_1_eratm_entry_epn_latch, :mpw2_b]
  port :eratm_entry_epn_1_eratm_entry_epn_latch_scin => [:eratm_entry_epn_1_eratm_entry_epn_latch, :scin]
  port :eratm_entry_epn_1_eratm_entry_epn_latch_din => [:eratm_entry_epn_1_eratm_entry_epn_latch, :din]
  port [:eratm_entry_epn_1_eratm_entry_epn_latch, :scout] => :eratm_entry_epn_1_eratm_entry_epn_latch_scout
  port [:eratm_entry_epn_1_eratm_entry_epn_latch, :dout] => :eratm_entry_epn_1_eratm_entry_epn_latch_dout

  instance :eratm_entry_epn_2_eratm_entry_epn_latch, TriRlmregP56
  port :vdd => [:eratm_entry_epn_2_eratm_entry_epn_latch, :vd]
  port :gnd => [:eratm_entry_epn_2_eratm_entry_epn_latch, :gd]
  port :clk => [:eratm_entry_epn_2_eratm_entry_epn_latch, :clk]
  port :rst => [:eratm_entry_epn_2_eratm_entry_epn_latch, :rst]
  port :eratm_entry_epn_2_eratm_entry_epn_latch_act => [:eratm_entry_epn_2_eratm_entry_epn_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_epn_2_eratm_entry_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_epn_2_eratm_entry_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_epn_2_eratm_entry_epn_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_epn_2_eratm_entry_epn_latch, :sg]
  port :eratm_entry_epn_2_eratm_entry_epn_latch_delay_lclkr => [:eratm_entry_epn_2_eratm_entry_epn_latch, :delay_lclkr]
  port :eratm_entry_epn_2_eratm_entry_epn_latch_mpw1_b => [:eratm_entry_epn_2_eratm_entry_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_epn_2_eratm_entry_epn_latch, :mpw2_b]
  port :eratm_entry_epn_2_eratm_entry_epn_latch_scin => [:eratm_entry_epn_2_eratm_entry_epn_latch, :scin]
  port :eratm_entry_epn_2_eratm_entry_epn_latch_din => [:eratm_entry_epn_2_eratm_entry_epn_latch, :din]
  port [:eratm_entry_epn_2_eratm_entry_epn_latch, :scout] => :eratm_entry_epn_2_eratm_entry_epn_latch_scout
  port [:eratm_entry_epn_2_eratm_entry_epn_latch, :dout] => :eratm_entry_epn_2_eratm_entry_epn_latch_dout

  instance :eratm_entry_epn_3_eratm_entry_epn_latch, TriRlmregP56
  port :vdd => [:eratm_entry_epn_3_eratm_entry_epn_latch, :vd]
  port :gnd => [:eratm_entry_epn_3_eratm_entry_epn_latch, :gd]
  port :clk => [:eratm_entry_epn_3_eratm_entry_epn_latch, :clk]
  port :rst => [:eratm_entry_epn_3_eratm_entry_epn_latch, :rst]
  port :eratm_entry_epn_3_eratm_entry_epn_latch_act => [:eratm_entry_epn_3_eratm_entry_epn_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_epn_3_eratm_entry_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_epn_3_eratm_entry_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_epn_3_eratm_entry_epn_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_epn_3_eratm_entry_epn_latch, :sg]
  port :eratm_entry_epn_3_eratm_entry_epn_latch_delay_lclkr => [:eratm_entry_epn_3_eratm_entry_epn_latch, :delay_lclkr]
  port :eratm_entry_epn_3_eratm_entry_epn_latch_mpw1_b => [:eratm_entry_epn_3_eratm_entry_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_epn_3_eratm_entry_epn_latch, :mpw2_b]
  port :eratm_entry_epn_3_eratm_entry_epn_latch_scin => [:eratm_entry_epn_3_eratm_entry_epn_latch, :scin]
  port :eratm_entry_epn_3_eratm_entry_epn_latch_din => [:eratm_entry_epn_3_eratm_entry_epn_latch, :din]
  port [:eratm_entry_epn_3_eratm_entry_epn_latch, :scout] => :eratm_entry_epn_3_eratm_entry_epn_latch_scout
  port [:eratm_entry_epn_3_eratm_entry_epn_latch, :dout] => :eratm_entry_epn_3_eratm_entry_epn_latch_dout

  instance :eratm_entry_nonspec_val_latch, TriRlmregP14
  port :vdd => [:eratm_entry_nonspec_val_latch, :vd]
  port :gnd => [:eratm_entry_nonspec_val_latch, :gd]
  port :clk => [:eratm_entry_nonspec_val_latch, :clk]
  port :rst => [:eratm_entry_nonspec_val_latch, :rst]
  port :tiup => [:eratm_entry_nonspec_val_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_nonspec_val_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_nonspec_val_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_nonspec_val_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_nonspec_val_latch, :sg]
  port :eratm_entry_nonspec_val_latch_delay_lclkr => [:eratm_entry_nonspec_val_latch, :delay_lclkr]
  port :eratm_entry_nonspec_val_latch_mpw1_b => [:eratm_entry_nonspec_val_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_nonspec_val_latch, :mpw2_b]
  port :eratm_entry_nonspec_val_latch_scin => [:eratm_entry_nonspec_val_latch, :scin]
  port :eratm_entry_nonspec_val_d => [:eratm_entry_nonspec_val_latch, :din]
  port [:eratm_entry_nonspec_val_latch, :scout] => :eratm_entry_nonspec_val_latch_scout
  port [:eratm_entry_nonspec_val_latch, :dout] => :eratm_entry_nonspec_val_q

  instance :eratm_entry_mkill_latch, TriRlmregP14
  port :vdd => [:eratm_entry_mkill_latch, :vd]
  port :gnd => [:eratm_entry_mkill_latch, :gd]
  port :clk => [:eratm_entry_mkill_latch, :clk]
  port :rst => [:eratm_entry_mkill_latch, :rst]
  port :tiup => [:eratm_entry_mkill_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_mkill_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_mkill_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_mkill_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_mkill_latch, :sg]
  port :eratm_entry_mkill_latch_delay_lclkr => [:eratm_entry_mkill_latch, :delay_lclkr]
  port :eratm_entry_mkill_latch_mpw1_b => [:eratm_entry_mkill_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_mkill_latch, :mpw2_b]
  port :eratm_entry_mkill_latch_scin => [:eratm_entry_mkill_latch, :scin]
  port :eratm_entry_mkill_d => [:eratm_entry_mkill_latch, :din]
  port [:eratm_entry_mkill_latch, :scout] => :eratm_entry_mkill_latch_scout
  port [:eratm_entry_mkill_latch, :dout] => :eratm_entry_mkill_q

  instance :eratm_hold_tid_latch, TriRlmregP29
  port :vdd => [:eratm_hold_tid_latch, :vd]
  port :gnd => [:eratm_hold_tid_latch, :gd]
  port :clk => [:eratm_hold_tid_latch, :clk]
  port :rst => [:eratm_hold_tid_latch, :rst]
  port :tiup => [:eratm_hold_tid_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_hold_tid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_hold_tid_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_hold_tid_latch, :d_mode]
  port :pc_sg_0 => [:eratm_hold_tid_latch, :sg]
  port :eratm_hold_tid_latch_delay_lclkr => [:eratm_hold_tid_latch, :delay_lclkr]
  port :eratm_hold_tid_latch_mpw1_b => [:eratm_hold_tid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_hold_tid_latch, :mpw2_b]
  port :eratm_hold_tid_latch_scin => [:eratm_hold_tid_latch, :scin]
  port :eratm_hold_tid_d => [:eratm_hold_tid_latch, :din]
  port [:eratm_hold_tid_latch, :scout] => :eratm_hold_tid_latch_scout
  port [:eratm_hold_tid_latch, :dout] => :eratm_hold_tid_q

  instance :mm_int_rpt_itag_latch, TriRlmregP31
  port :vdd => [:mm_int_rpt_itag_latch, :vd]
  port :gnd => [:mm_int_rpt_itag_latch, :gd]
  port :clk => [:mm_int_rpt_itag_latch, :clk]
  port :rst => [:mm_int_rpt_itag_latch, :rst]
  port :tiup => [:mm_int_rpt_itag_latch, :act]
  port :pc_func_slp_sl_force => [:mm_int_rpt_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_int_rpt_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_int_rpt_itag_latch, :d_mode]
  port :pc_sg_0 => [:mm_int_rpt_itag_latch, :sg]
  port :mm_int_rpt_itag_latch_delay_lclkr => [:mm_int_rpt_itag_latch, :delay_lclkr]
  port :mm_int_rpt_itag_latch_mpw1_b => [:mm_int_rpt_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_int_rpt_itag_latch, :mpw2_b]
  port :mm_int_rpt_itag_latch_scin => [:mm_int_rpt_itag_latch, :scin]
  port :mm_int_rpt_itag_d => [:mm_int_rpt_itag_latch, :din]
  port [:mm_int_rpt_itag_latch, :scout] => :mm_int_rpt_itag_latch_scout
  port [:mm_int_rpt_itag_latch, :dout] => :mm_int_rpt_itag_q

  instance :mm_int_rpt_tlbmiss_latch, TriRlmlatchP
  port :vdd => [:mm_int_rpt_tlbmiss_latch, :vd]
  port :gnd => [:mm_int_rpt_tlbmiss_latch, :gd]
  port :clk => [:mm_int_rpt_tlbmiss_latch, :clk]
  port :rst => [:mm_int_rpt_tlbmiss_latch, :rst]
  port :tiup => [:mm_int_rpt_tlbmiss_latch, :act]
  port :pc_func_slp_sl_force => [:mm_int_rpt_tlbmiss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_int_rpt_tlbmiss_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_int_rpt_tlbmiss_latch, :d_mode]
  port :pc_sg_0 => [:mm_int_rpt_tlbmiss_latch, :sg]
  port :mm_int_rpt_tlbmiss_latch_delay_lclkr => [:mm_int_rpt_tlbmiss_latch, :delay_lclkr]
  port :mm_int_rpt_tlbmiss_latch_mpw1_b => [:mm_int_rpt_tlbmiss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_int_rpt_tlbmiss_latch, :mpw2_b]
  port :mm_int_rpt_tlbmiss_latch_scin => [:mm_int_rpt_tlbmiss_latch, :scin]
  port :mm_int_rpt_tlbmiss_d => [:mm_int_rpt_tlbmiss_latch, :din]
  port [:mm_int_rpt_tlbmiss_latch, :scout] => :mm_int_rpt_tlbmiss_latch_scout
  port [:mm_int_rpt_tlbmiss_latch, :dout] => :mm_int_rpt_tlbmiss_q

  instance :mm_int_rpt_tlbinelig_latch, TriRlmlatchP
  port :vdd => [:mm_int_rpt_tlbinelig_latch, :vd]
  port :gnd => [:mm_int_rpt_tlbinelig_latch, :gd]
  port :clk => [:mm_int_rpt_tlbinelig_latch, :clk]
  port :rst => [:mm_int_rpt_tlbinelig_latch, :rst]
  port :tiup => [:mm_int_rpt_tlbinelig_latch, :act]
  port :pc_func_slp_sl_force => [:mm_int_rpt_tlbinelig_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_int_rpt_tlbinelig_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_int_rpt_tlbinelig_latch, :d_mode]
  port :pc_sg_0 => [:mm_int_rpt_tlbinelig_latch, :sg]
  port :mm_int_rpt_tlbinelig_latch_delay_lclkr => [:mm_int_rpt_tlbinelig_latch, :delay_lclkr]
  port :mm_int_rpt_tlbinelig_latch_mpw1_b => [:mm_int_rpt_tlbinelig_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_int_rpt_tlbinelig_latch, :mpw2_b]
  port :mm_int_rpt_tlbinelig_latch_scin => [:mm_int_rpt_tlbinelig_latch, :scin]
  port :mm_int_rpt_tlbinelig_d => [:mm_int_rpt_tlbinelig_latch, :din]
  port [:mm_int_rpt_tlbinelig_latch, :scout] => :mm_int_rpt_tlbinelig_latch_scout
  port [:mm_int_rpt_tlbinelig_latch, :dout] => :mm_int_rpt_tlbinelig_q

  instance :mm_int_rpt_ptfault_latch, TriRlmlatchP
  port :vdd => [:mm_int_rpt_ptfault_latch, :vd]
  port :gnd => [:mm_int_rpt_ptfault_latch, :gd]
  port :clk => [:mm_int_rpt_ptfault_latch, :clk]
  port :rst => [:mm_int_rpt_ptfault_latch, :rst]
  port :tiup => [:mm_int_rpt_ptfault_latch, :act]
  port :pc_func_slp_sl_force => [:mm_int_rpt_ptfault_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_int_rpt_ptfault_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_int_rpt_ptfault_latch, :d_mode]
  port :pc_sg_0 => [:mm_int_rpt_ptfault_latch, :sg]
  port :mm_int_rpt_ptfault_latch_delay_lclkr => [:mm_int_rpt_ptfault_latch, :delay_lclkr]
  port :mm_int_rpt_ptfault_latch_mpw1_b => [:mm_int_rpt_ptfault_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_int_rpt_ptfault_latch, :mpw2_b]
  port :mm_int_rpt_ptfault_latch_scin => [:mm_int_rpt_ptfault_latch, :scin]
  port :mm_int_rpt_ptfault_d => [:mm_int_rpt_ptfault_latch, :din]
  port [:mm_int_rpt_ptfault_latch, :scout] => :mm_int_rpt_ptfault_latch_scout
  port [:mm_int_rpt_ptfault_latch, :dout] => :mm_int_rpt_ptfault_q

  instance :mm_int_rpt_lratmiss_latch, TriRlmlatchP
  port :vdd => [:mm_int_rpt_lratmiss_latch, :vd]
  port :gnd => [:mm_int_rpt_lratmiss_latch, :gd]
  port :clk => [:mm_int_rpt_lratmiss_latch, :clk]
  port :rst => [:mm_int_rpt_lratmiss_latch, :rst]
  port :tiup => [:mm_int_rpt_lratmiss_latch, :act]
  port :pc_func_slp_sl_force => [:mm_int_rpt_lratmiss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_int_rpt_lratmiss_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_int_rpt_lratmiss_latch, :d_mode]
  port :pc_sg_0 => [:mm_int_rpt_lratmiss_latch, :sg]
  port :mm_int_rpt_lratmiss_latch_delay_lclkr => [:mm_int_rpt_lratmiss_latch, :delay_lclkr]
  port :mm_int_rpt_lratmiss_latch_mpw1_b => [:mm_int_rpt_lratmiss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_int_rpt_lratmiss_latch, :mpw2_b]
  port :mm_int_rpt_lratmiss_latch_scin => [:mm_int_rpt_lratmiss_latch, :scin]
  port :mm_int_rpt_lratmiss_d => [:mm_int_rpt_lratmiss_latch, :din]
  port [:mm_int_rpt_lratmiss_latch, :scout] => :mm_int_rpt_lratmiss_latch_scout
  port [:mm_int_rpt_lratmiss_latch, :dout] => :mm_int_rpt_lratmiss_q

  instance :mm_int_rpt_tlb_multihit_latch, TriRlmlatchP
  port :vdd => [:mm_int_rpt_tlb_multihit_latch, :vd]
  port :gnd => [:mm_int_rpt_tlb_multihit_latch, :gd]
  port :clk => [:mm_int_rpt_tlb_multihit_latch, :clk]
  port :rst => [:mm_int_rpt_tlb_multihit_latch, :rst]
  port :tiup => [:mm_int_rpt_tlb_multihit_latch, :act]
  port :pc_func_slp_sl_force => [:mm_int_rpt_tlb_multihit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_int_rpt_tlb_multihit_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_int_rpt_tlb_multihit_latch, :d_mode]
  port :pc_sg_0 => [:mm_int_rpt_tlb_multihit_latch, :sg]
  port :mm_int_rpt_tlb_multihit_latch_delay_lclkr => [:mm_int_rpt_tlb_multihit_latch, :delay_lclkr]
  port :mm_int_rpt_tlb_multihit_latch_mpw1_b => [:mm_int_rpt_tlb_multihit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_int_rpt_tlb_multihit_latch, :mpw2_b]
  port :mm_int_rpt_tlb_multihit_latch_scin => [:mm_int_rpt_tlb_multihit_latch, :scin]
  port :mm_int_rpt_tlb_multihit_d => [:mm_int_rpt_tlb_multihit_latch, :din]
  port [:mm_int_rpt_tlb_multihit_latch, :scout] => :mm_int_rpt_tlb_multihit_latch_scout
  port [:mm_int_rpt_tlb_multihit_latch, :dout] => :mm_int_rpt_tlb_multihit_q

  instance :mm_int_rpt_tlb_par_err_latch, TriRlmlatchP
  port :vdd => [:mm_int_rpt_tlb_par_err_latch, :vd]
  port :gnd => [:mm_int_rpt_tlb_par_err_latch, :gd]
  port :clk => [:mm_int_rpt_tlb_par_err_latch, :clk]
  port :rst => [:mm_int_rpt_tlb_par_err_latch, :rst]
  port :tiup => [:mm_int_rpt_tlb_par_err_latch, :act]
  port :pc_func_slp_sl_force => [:mm_int_rpt_tlb_par_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_int_rpt_tlb_par_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_int_rpt_tlb_par_err_latch, :d_mode]
  port :pc_sg_0 => [:mm_int_rpt_tlb_par_err_latch, :sg]
  port :mm_int_rpt_tlb_par_err_latch_delay_lclkr => [:mm_int_rpt_tlb_par_err_latch, :delay_lclkr]
  port :mm_int_rpt_tlb_par_err_latch_mpw1_b => [:mm_int_rpt_tlb_par_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_int_rpt_tlb_par_err_latch, :mpw2_b]
  port :mm_int_rpt_tlb_par_err_latch_scin => [:mm_int_rpt_tlb_par_err_latch, :scin]
  port :mm_int_rpt_tlb_par_err_d => [:mm_int_rpt_tlb_par_err_latch, :din]
  port [:mm_int_rpt_tlb_par_err_latch, :scout] => :mm_int_rpt_tlb_par_err_latch_scout
  port [:mm_int_rpt_tlb_par_err_latch, :dout] => :mm_int_rpt_tlb_par_err_q

  instance :mm_int_rpt_lru_par_err_latch, TriRlmlatchP
  port :vdd => [:mm_int_rpt_lru_par_err_latch, :vd]
  port :gnd => [:mm_int_rpt_lru_par_err_latch, :gd]
  port :clk => [:mm_int_rpt_lru_par_err_latch, :clk]
  port :rst => [:mm_int_rpt_lru_par_err_latch, :rst]
  port :tiup => [:mm_int_rpt_lru_par_err_latch, :act]
  port :pc_func_slp_sl_force => [:mm_int_rpt_lru_par_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:mm_int_rpt_lru_par_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_int_rpt_lru_par_err_latch, :d_mode]
  port :pc_sg_0 => [:mm_int_rpt_lru_par_err_latch, :sg]
  port :mm_int_rpt_lru_par_err_latch_delay_lclkr => [:mm_int_rpt_lru_par_err_latch, :delay_lclkr]
  port :mm_int_rpt_lru_par_err_latch_mpw1_b => [:mm_int_rpt_lru_par_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_int_rpt_lru_par_err_latch, :mpw2_b]
  port :mm_int_rpt_lru_par_err_latch_scin => [:mm_int_rpt_lru_par_err_latch, :scin]
  port :mm_int_rpt_lru_par_err_d => [:mm_int_rpt_lru_par_err_latch, :din]
  port [:mm_int_rpt_lru_par_err_latch, :scout] => :mm_int_rpt_lru_par_err_latch_scout
  port [:mm_int_rpt_lru_par_err_latch, :dout] => :mm_int_rpt_lru_par_err_q

  instance :eratm_entry_tlbmiss_latch, TriRlmregP14
  port :vdd => [:eratm_entry_tlbmiss_latch, :vd]
  port :gnd => [:eratm_entry_tlbmiss_latch, :gd]
  port :clk => [:eratm_entry_tlbmiss_latch, :clk]
  port :rst => [:eratm_entry_tlbmiss_latch, :rst]
  port :tiup => [:eratm_entry_tlbmiss_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_tlbmiss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_tlbmiss_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_tlbmiss_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_tlbmiss_latch, :sg]
  port :eratm_entry_tlbmiss_latch_delay_lclkr => [:eratm_entry_tlbmiss_latch, :delay_lclkr]
  port :eratm_entry_tlbmiss_latch_mpw1_b => [:eratm_entry_tlbmiss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_tlbmiss_latch, :mpw2_b]
  port :eratm_entry_tlbmiss_latch_scin => [:eratm_entry_tlbmiss_latch, :scin]
  port :eratm_entry_tlbmiss_d => [:eratm_entry_tlbmiss_latch, :din]
  port [:eratm_entry_tlbmiss_latch, :scout] => :eratm_entry_tlbmiss_latch_scout
  port [:eratm_entry_tlbmiss_latch, :dout] => :eratm_entry_tlbmiss_q

  instance :eratm_entry_tlbinelig_latch, TriRlmregP14
  port :vdd => [:eratm_entry_tlbinelig_latch, :vd]
  port :gnd => [:eratm_entry_tlbinelig_latch, :gd]
  port :clk => [:eratm_entry_tlbinelig_latch, :clk]
  port :rst => [:eratm_entry_tlbinelig_latch, :rst]
  port :tiup => [:eratm_entry_tlbinelig_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_tlbinelig_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_tlbinelig_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_tlbinelig_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_tlbinelig_latch, :sg]
  port :eratm_entry_tlbinelig_latch_delay_lclkr => [:eratm_entry_tlbinelig_latch, :delay_lclkr]
  port :eratm_entry_tlbinelig_latch_mpw1_b => [:eratm_entry_tlbinelig_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_tlbinelig_latch, :mpw2_b]
  port :eratm_entry_tlbinelig_latch_scin => [:eratm_entry_tlbinelig_latch, :scin]
  port :eratm_entry_tlbinelig_d => [:eratm_entry_tlbinelig_latch, :din]
  port [:eratm_entry_tlbinelig_latch, :scout] => :eratm_entry_tlbinelig_latch_scout
  port [:eratm_entry_tlbinelig_latch, :dout] => :eratm_entry_tlbinelig_q

  instance :eratm_entry_ptfault_latch, TriRlmregP14
  port :vdd => [:eratm_entry_ptfault_latch, :vd]
  port :gnd => [:eratm_entry_ptfault_latch, :gd]
  port :clk => [:eratm_entry_ptfault_latch, :clk]
  port :rst => [:eratm_entry_ptfault_latch, :rst]
  port :tiup => [:eratm_entry_ptfault_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_ptfault_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_ptfault_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_ptfault_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_ptfault_latch, :sg]
  port :eratm_entry_ptfault_latch_delay_lclkr => [:eratm_entry_ptfault_latch, :delay_lclkr]
  port :eratm_entry_ptfault_latch_mpw1_b => [:eratm_entry_ptfault_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_ptfault_latch, :mpw2_b]
  port :eratm_entry_ptfault_latch_scin => [:eratm_entry_ptfault_latch, :scin]
  port :eratm_entry_ptfault_d => [:eratm_entry_ptfault_latch, :din]
  port [:eratm_entry_ptfault_latch, :scout] => :eratm_entry_ptfault_latch_scout
  port [:eratm_entry_ptfault_latch, :dout] => :eratm_entry_ptfault_q

  instance :eratm_entry_lratmiss_latch, TriRlmregP14
  port :vdd => [:eratm_entry_lratmiss_latch, :vd]
  port :gnd => [:eratm_entry_lratmiss_latch, :gd]
  port :clk => [:eratm_entry_lratmiss_latch, :clk]
  port :rst => [:eratm_entry_lratmiss_latch, :rst]
  port :tiup => [:eratm_entry_lratmiss_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_lratmiss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_lratmiss_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_lratmiss_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_lratmiss_latch, :sg]
  port :eratm_entry_lratmiss_latch_delay_lclkr => [:eratm_entry_lratmiss_latch, :delay_lclkr]
  port :eratm_entry_lratmiss_latch_mpw1_b => [:eratm_entry_lratmiss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_lratmiss_latch, :mpw2_b]
  port :eratm_entry_lratmiss_latch_scin => [:eratm_entry_lratmiss_latch, :scin]
  port :eratm_entry_lratmiss_d => [:eratm_entry_lratmiss_latch, :din]
  port [:eratm_entry_lratmiss_latch, :scout] => :eratm_entry_lratmiss_latch_scout
  port [:eratm_entry_lratmiss_latch, :dout] => :eratm_entry_lratmiss_q

  instance :eratm_entry_tlb_multihit_latch, TriRlmregP14
  port :vdd => [:eratm_entry_tlb_multihit_latch, :vd]
  port :gnd => [:eratm_entry_tlb_multihit_latch, :gd]
  port :clk => [:eratm_entry_tlb_multihit_latch, :clk]
  port :rst => [:eratm_entry_tlb_multihit_latch, :rst]
  port :tiup => [:eratm_entry_tlb_multihit_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_tlb_multihit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_tlb_multihit_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_tlb_multihit_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_tlb_multihit_latch, :sg]
  port :eratm_entry_tlb_multihit_latch_delay_lclkr => [:eratm_entry_tlb_multihit_latch, :delay_lclkr]
  port :eratm_entry_tlb_multihit_latch_mpw1_b => [:eratm_entry_tlb_multihit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_tlb_multihit_latch, :mpw2_b]
  port :eratm_entry_tlb_multihit_latch_scin => [:eratm_entry_tlb_multihit_latch, :scin]
  port :eratm_entry_tlb_multihit_d => [:eratm_entry_tlb_multihit_latch, :din]
  port [:eratm_entry_tlb_multihit_latch, :scout] => :eratm_entry_tlb_multihit_latch_scout
  port [:eratm_entry_tlb_multihit_latch, :dout] => :eratm_entry_tlb_multihit_q

  instance :eratm_entry_tlb_par_err_latch, TriRlmregP14
  port :vdd => [:eratm_entry_tlb_par_err_latch, :vd]
  port :gnd => [:eratm_entry_tlb_par_err_latch, :gd]
  port :clk => [:eratm_entry_tlb_par_err_latch, :clk]
  port :rst => [:eratm_entry_tlb_par_err_latch, :rst]
  port :tiup => [:eratm_entry_tlb_par_err_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_tlb_par_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_tlb_par_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_tlb_par_err_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_tlb_par_err_latch, :sg]
  port :eratm_entry_tlb_par_err_latch_delay_lclkr => [:eratm_entry_tlb_par_err_latch, :delay_lclkr]
  port :eratm_entry_tlb_par_err_latch_mpw1_b => [:eratm_entry_tlb_par_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_tlb_par_err_latch, :mpw2_b]
  port :eratm_entry_tlb_par_err_latch_scin => [:eratm_entry_tlb_par_err_latch, :scin]
  port :eratm_entry_tlb_par_err_d => [:eratm_entry_tlb_par_err_latch, :din]
  port [:eratm_entry_tlb_par_err_latch, :scout] => :eratm_entry_tlb_par_err_latch_scout
  port [:eratm_entry_tlb_par_err_latch, :dout] => :eratm_entry_tlb_par_err_q

  instance :eratm_entry_lru_par_err_latch, TriRlmregP14
  port :vdd => [:eratm_entry_lru_par_err_latch, :vd]
  port :gnd => [:eratm_entry_lru_par_err_latch, :gd]
  port :clk => [:eratm_entry_lru_par_err_latch, :clk]
  port :rst => [:eratm_entry_lru_par_err_latch, :rst]
  port :tiup => [:eratm_entry_lru_par_err_latch, :act]
  port :pc_func_slp_sl_force => [:eratm_entry_lru_par_err_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:eratm_entry_lru_par_err_latch, :thold_b]
  port :lcb_d_mode_dc => [:eratm_entry_lru_par_err_latch, :d_mode]
  port :pc_sg_0 => [:eratm_entry_lru_par_err_latch, :sg]
  port :eratm_entry_lru_par_err_latch_delay_lclkr => [:eratm_entry_lru_par_err_latch, :delay_lclkr]
  port :eratm_entry_lru_par_err_latch_mpw1_b => [:eratm_entry_lru_par_err_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:eratm_entry_lru_par_err_latch, :mpw2_b]
  port :eratm_entry_lru_par_err_latch_scin => [:eratm_entry_lru_par_err_latch, :scin]
  port :eratm_entry_lru_par_err_d => [:eratm_entry_lru_par_err_latch, :din]
  port [:eratm_entry_lru_par_err_latch, :scout] => :eratm_entry_lru_par_err_latch_scout
  port [:eratm_entry_lru_par_err_latch, :dout] => :eratm_entry_lru_par_err_q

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
  port :pc_xu_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat39
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg, :flush]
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
    clkg_ctl_override_d <= spr_xucr0_clkg_ctl_b1
    ex1_stg_act_d <= ((reduce_or(dec_derat_ex0_val) | clkg_ctl_override_q) | reduce_or(ex0_ttype_val_q))
    _ex2_stg_act_d_1 = (((dec_derat_ex1_derat_act | dec_derat_ex1_ra_eq_ea) | clkg_ctl_override_q) | reduce_or(ex1_valid_op_q))
    ex2_stg_act_d <= (_ex2_stg_act_d_1 | reduce_or(dec_derat_ex1_pfetch_val))
    ex3_stg_act_d <= ex2_stg_act_q
    ex4_stg_act_d <= ex3_stg_act_q
    ex5_stg_act_d <= ex4_stg_act_q
    ex6_stg_act_d <= ex5_stg_act_q
    ex3_cmp_data_act <= (ex3_stg_act_q & (~an_ac_grffence_en_dc_q))
    ex3_rd_data_act <= (ex3_stg_act_q & (~an_ac_grffence_en_dc_q))
    entry_valid_act <= (~an_ac_grffence_en_dc_q)
    entry_match_act <= (~an_ac_grffence_en_dc_q)
    mchk_flash_inv_act <= (~an_ac_grffence_en_dc_q)
    tlb_rel_act_d <= mm_derat_rel_data[29]
    tlb_rel_act <= ((tlb_rel_act_q & (~spr_ccr2_notlb_q)) | clkg_ctl_override_q)
    snoopp_act <= (snoopp_act_q | clkg_ctl_override_q)
    snoop_act <= ((snoop_next | ex1_snoop_val_q) | clkg_ctl_override_q)
    cp_flush_d <= iu_lq_cp_flush
    spr_msr_hv_d <= xu_lq_spr_msr_hv
    spr_msr_pr_d <= xu_lq_spr_msr_pr
    spr_msr_ds_d <= xu_lq_spr_msr_ds
    spr_msr_cm_d <= xu_lq_spr_msr_cm
    spr_ccr2_notlb_d <= xu_lq_spr_ccr2_notlb
    cp_next_val_d <= iu_lq_recirc_val
    xu_lq_act_d <= xu_lq_act
    xu_lq_val_d <= (xu_lq_val & (~cp_flush_q))
    xu_lq_is_eratre_d <= xu_lq_is_eratre
    xu_lq_is_eratwe_d <= xu_lq_is_eratwe
    xu_lq_is_eratsx_d <= xu_lq_is_eratsx
    xu_lq_is_eratilx_d <= xu_lq_is_eratilx
    xu_lq_ws_d <= xu_lq_ws
    xu_lq_ra_entry_d <= xu_lq_ra_entry
    xu_lq_rs_data_d <= xu_lq_rs_data
    tiup <= lit(1, width: 1)
    init_alias <= pc_xu_init_reset_q
    mmucr1_d <= mm_lq_mmucr1
    ex2_byte_rev_d <= dec_derat_ex1_byte_rev
    ex3_byte_rev_d <= ex2_byte_rev_q
    rel_val_d <= mux((reduce_or(mm_derat_rel_val) == lit(1, width: 1)), mm_derat_rel_val[4..1], mux((rel_next == lit(1, width: 1)), lit(0, width: 4), rel_val_q))
    rel_hit_d <= mux((reduce_or(mm_derat_rel_val) == lit(1, width: 1)), mm_derat_rel_val[0], rel_hit_q)
    rel_data_d <= mux((reduce_or(mm_derat_rel_val) == lit(1, width: 1)), mm_derat_rel_data, rel_data_q)
    rel_emq_d <= mux((reduce_or(mm_derat_rel_val) == lit(1, width: 1)), mm_derat_rel_emq, rel_emq_q)
    rel_int_upd_val_d <= (mm_derat_rel_emq & reduce_or(mm_derat_rel_val).replicate(4))
    epsc_wr_val_d <= mux((reduce_or(spr_derat_epsc_wr) == lit(1, width: 1)), spr_derat_epsc_wr, mux((epsc_next == lit(1, width: 1)), lit(0, width: 1), epsc_wr_val_q))
    eplc_wr_val_d <= mux((reduce_or(spr_derat_eplc_wr) == lit(1, width: 1)), spr_derat_eplc_wr, mux((eplc_next == lit(1, width: 1)), lit(0, width: 1), eplc_wr_val_q))
    rv1_binv_val_d <= lsq_ctl_rv0_binv_val
    snoopp_val_d <= mux((mm_lq_snoop_val == lit(1, width: 1)), lit(1, width: 1), mux((snoop_next == lit(1, width: 1)), lit(0, width: 1), snoopp_val_q))
    snoopp_attr_d <= mux((mm_lq_snoop_val == lit(1, width: 1)), mm_lq_snoop_attr, snoopp_attr_q)
    snoopp_vpn_d <= mux((mm_lq_snoop_val == lit(1, width: 1)), mm_lq_snoop_vpn, snoopp_vpn_q)
    _ttype_val_d_2 = mux((((eratre_next | eratwe_next) | eratsx_next) == lit(1, width: 1)), lit(0, width: 1), (ttype_val_q & (~cp_flush_q)))
    ttype_val_d <= mux((reduce_or(xu_lq_val_q) == lit(1, width: 1)), (xu_lq_val_q & (~cp_flush_q)), _ttype_val_d_2)
    _ttype_d_3 = mux((((eratre_next | eratwe_next) | eratsx_next) == lit(1, width: 1)), lit(0, width: 4), ttype_q)
    ttype_d <= mux((reduce_or(xu_lq_val_q) == lit(1, width: 1)), cat(xu_lq_is_eratre_q, xu_lq_is_eratwe_q, xu_lq_is_eratsx_q, lit(0, width: 1)), _ttype_d_3)
    ws_d <= mux((reduce_or(xu_lq_val_q) == lit(1, width: 1)), xu_lq_ws_q, ws_q)
    ra_entry_d <= mux((reduce_or(xu_lq_val_q) == lit(1, width: 1)), xu_lq_ra_entry_q, ra_entry_q)
    rs_data_d <= mux((reduce_or(xu_lq_val_q) == lit(1, width: 1)), xu_lq_rs_data_q, rs_data_q)
    eratrw_hole <= reduce_or(cat(eratre_hole_q, eratwe_hole_q))
    _rel_hole_4 = reduce_or(((((rel_val_q | rv1_rel_val_q) | ex0_rel_val_q) | ex1_rel_val_q) | tlb_rel_val_q[4..1]))
    rel_hole <= ((tlb_rel_act_q | lru_update_event_q[9]) | _rel_hole_4)
    _derat_dec_hole_all_5 = cat(
      csync_val_q[0], isync_val_q[0], rel_hole, epsc_wr_val_q, eplc_wr_val_q, snoopp_val_q,
      ttype_val_q, eratrw_hole, por_hold_req
    )
    derat_dec_hole_all <= reduce_or(_derat_dec_hole_all_5)
    csync_next <= ((csync_val_q[0] | isync_val_q[0]) & arb_pri_4_4)
    rel_next <= (reduce_or(rel_val_q) & arb_pri_3_3)
    epsc_next <= (reduce_or(epsc_wr_val_q) & arb_pri_2_2)
    eplc_next <= (reduce_or(eplc_wr_val_q) & arb_pri_2_2)
    snoop_next <= (snoopp_val_q & arb_pri_1_1)
    eratre_next <= ((reduce_or((ttype_val_q & (~cp_flush_q))) & ttype_q[3]) & arb_pri_0_0)
    eratwe_next <= ((reduce_or((ttype_val_q & (~cp_flush_q))) & ttype_q[2]) & arb_pri_0_0)
    eratsx_next <= ((reduce_or((ttype_val_q & (~cp_flush_q))) & ttype_q[1]) & arb_pri_0_0)
    rv1_ttype_val_d <= mux((((eratre_next | eratwe_next) | eratsx_next) == lit(1, width: 1)), (ttype_val_q & (~cp_flush_q)), lit(0, width: 1))
    rv1_ttype_d <= ttype_q
    rv1_csync_val_d <= (csync_val_q[0] & csync_next)
    rv1_isync_val_d <= (isync_val_q[0] & csync_next)
    rv1_rel_val_d <= mux((rel_next == lit(1, width: 1)), rel_val_q, lit(0, width: 4))
    rv1_epsc_wr_val_d <= mux((epsc_next == lit(1, width: 1)), epsc_wr_val_q, lit(0, width: 1))
    rv1_eplc_wr_val_d <= mux((eplc_next == lit(1, width: 1)), eplc_wr_val_q, lit(0, width: 1))
    rv1_snoop_val_d <= snoop_next
    ex0_ttype_val_d <= (rv1_ttype_val_q & (~cp_flush_q))
    ex0_ttype_d <= rv1_ttype_q
    ex0_isync_val_d <= rv1_isync_val_q
    ex0_csync_val_d <= rv1_csync_val_q
    ex0_rel_val_d <= rv1_rel_val_q
    ex0_epsc_wr_val_d <= rv1_epsc_wr_val_q
    ex0_eplc_wr_val_d <= rv1_eplc_wr_val_q
    ex0_snoop_val_d <= rv1_snoop_val_q
    ex0_binv_val_d <= rv1_binv_val_q
    ex1_binv_val_d <= ex0_binv_val_q
    ex1_rel_val_d <= ex0_rel_val_q
    ex1_snoop_val_d <= ex0_snoop_val_q
    ex1_ttype03_d <= (ex0_ttype_q & reduce_or(ex0_ttype_val_q).replicate(4))
    ex1_ttype67_d <= cat(ex0_csync_val_q, ex0_isync_val_q)
    tlb_rel_val_d <= cat(ex1_rel_val_q, (rel_hit_q & reduce_or(ex1_rel_val_q)))
    tlb_rel_data_d <= rel_data_q
    tlb_rel_emq_d <= rel_emq_q
    ex1_valid_d <= (dec_derat_ex0_val & (~cp_flush_q))
    ex1_ttype_d <= (cat(dec_derat_ex0_is_extload, dec_derat_ex0_is_extstore) & reduce_or(dec_derat_ex0_val).replicate(2))
    ex1_valid_op_d <= (ex0_ttype_val_q & (~cp_flush_q))
    ex1_valid <= (((ex1_valid_q | ex1_valid_op_q) & (~cp_flush_q)) | dec_derat_ex1_pfetch_val)
    ex1_is_icbtlslc <= (dec_derat_ex1_icbtls_instr | dec_derat_ex1_icblc_instr)
    ex1_eplc_epr <= reduce_or((spr_derat_eplc_epr & ex1_valid))
    ex1_eplc_egs <= reduce_or((spr_derat_eplc_egs & ex1_valid))
    ex1_eplc_eas <= reduce_or((spr_derat_eplc_eas & ex1_valid))
    ex1_epsc_epr <= reduce_or((spr_derat_epsc_epr & ex1_valid))
    ex1_epsc_egs <= reduce_or((spr_derat_epsc_egs & ex1_valid))
    ex1_epsc_eas <= reduce_or((spr_derat_epsc_eas & ex1_valid))
    ex1_mmucr0_gs <= reduce_or((derat_mmucr0_gs & ex1_valid))
    ex1_mmucr0_ts <= reduce_or((derat_mmucr0_ts & ex1_valid))
    ex2_valid_d <= (ex1_valid_q & (~cp_flush_q))
    ex2_itag_d <= dec_derat_ex1_itag
    ex2_pfetch_val_d <= dec_derat_ex1_pfetch_val
    ex2_valid_op_d <= (ex1_valid_op_q & (~cp_flush_q))
    ex2_valid <= ((((ex2_valid_q & (~byp_derat_ex2_req_aborted).replicate(1)) | ex2_valid_op_q) & (~cp_flush_q)) | ex2_pfetch_val_q)
    _ex2_ttype_d_6 = (cat(ex1_is_icbtlslc, dec_derat_ex1_is_touch, ex1_ttype_q[1], ex1_ttype_q[0]) & (~reduce_or(ex1_ttype03_q)).replicate(4))
    ex2_ttype_d <= cat(
      ex1_ttype03_q,
      (cat(dec_derat_ex1_is_load, dec_derat_ex1_is_store) & (~reduce_or(ex1_ttype03_q)).replicate(2)),
      ex1_ttype67_q, _ex2_ttype_d_6
    )
    ex2_ws_d <= ws_q
    ex2_rs_is_d <= lit(0, width: 9)
    ex2_ra_entry_d <= ra_entry_q
    csinv_complete <= reduce_or(ex2_ttype_q[5..4])
    derat_mmucr0 <= mm_lq_mmucr0
    derat_mmucr0_gs <= mm_lq_mmucr0[17]
    derat_mmucr0_ts <= mm_lq_mmucr0[16]
    derat_eplc_elpid <= spr_derat_eplc_elpid
    derat_eplc_epid <= spr_derat_eplc_epid
    derat_epsc_elpid <= spr_derat_epsc_elpid
    derat_epsc_epid <= spr_derat_epsc_epid
    derat_pid <= mm_lq_pid
    ex1_eplc_epid <= ((derat_eplc_epid & ex1_valid.replicate(14)) | lit(0, width: 14))
    ex1_epsc_epid <= ((derat_epsc_epid & ex1_valid.replicate(14)) | lit(0, width: 14))
    ex1_mmucr0_pid <= ((derat_mmucr0[13..0] & ex1_valid.replicate(14)) | lit(0, width: 14))
    ex1_pid <= ((derat_pid & ex1_valid.replicate(14)) | lit(0, width: 14))
    ex3_eplc_elpid <= ((derat_eplc_elpid & (ex3_valid_req & ex3_ttype_q[1]).replicate(8)) | lit(0, width: 8))
    ex3_epsc_elpid <= ((derat_epsc_elpid & (ex3_valid_req & ex3_ttype_q[0]).replicate(8)) | lit(0, width: 8))
    ex2_extclass_d <= ((derat_mmucr0[19..18] & ex1_valid.replicate(2)) | lit(0, width: 2))
    ex2_tlbsel_d <= ((derat_mmucr0[15..14] & ex1_valid.replicate(2)) | lit(0, width: 2))
    ex2_rpn_holdreg <= ((rpn_holdreg_q & ex2_valid.replicate(64)) | lit(0, width: 64))
    _ex2_pid_d_7 = mux(((ex1_ttype03_q[2] == lit(1, width: 1)) | (ex1_ttype03_q[1] == lit(1, width: 1))), ex1_mmucr0_pid, ex1_pid)
    ex2_pid_d <= mux((ex1_ttype_q[1] == lit(1, width: 1)), ex1_eplc_epid, mux((ex1_ttype_q[0] == lit(1, width: 1)), ex1_epsc_epid, _ex2_pid_d_7))
    ex2_data_in_d <= rs_data_q
    ex2_deratre <= (((reduce_or(ex2_valid_op_q) & ex2_ttype_q[11]) & ex2_tlbsel_q[1]) & ex2_tlbsel_q[0])
    ex2_deratwe <= (((reduce_or(ex2_valid_op_q) & ex2_ttype_q[10]) & ex2_tlbsel_q[1]) & ex2_tlbsel_q[0])
    ex2_deratsx <= (((reduce_or(ex2_valid_op_q) & ex2_ttype_q[9]) & ex2_tlbsel_q[1]) & ex2_tlbsel_q[0])
    ex3_valid_d <= ((ex2_valid_q & (~byp_derat_ex2_req_aborted).replicate(1)) & (~cp_flush_q))
    ex3_itag_d <= ex2_itag_q
    ex3_pfetch_val_d <= ex2_pfetch_val_q
    ex3_valid_op_d <= (ex2_valid_op_q & (~cp_flush_q))
    ex3_strg_noop <= dcc_derat_ex3_strg_noop.replicate(1)
    ex3_valid <= ((((ex3_valid_q & (~ex3_strg_noop)) | ex3_valid_op_q) & (~cp_flush_q)) | ex3_pfetch_val_q)
    ex3_valid_req <= ((ex3_valid_q | ex3_valid_op_q) | ex3_pfetch_val_q)
    ex3_ttype_d <= ex2_ttype_q
    ex3_ws_d <= ex2_ws_q
    ex3_rs_is_d <= ex2_rs_is_d
    ex3_ra_entry_d <= ex2_ra_entry_d
    ex3_state_d <= ex2_state_q
    ex3_extclass_d <= ex2_extclass_q
    ex3_tlbsel_d <= ex2_tlbsel_q
    ex3_pid_d <= ex2_pid_q
    ex4_valid_d <= (ex3_valid_q & (~(cp_flush_q | ex3_strg_noop)))
    ex4_itag_d <= ex3_itag_q
    ex4_pfetch_val_d <= ex3_pfetch_val_q
    ex4_valid_op_d <= (ex3_valid_op_q & (~cp_flush_q))
    ex4_ttype_d <= ex3_ttype_q
    ex4_ws_d <= ex3_ws_q
    ex4_rs_is_d <= ex3_rs_is_q
    ex4_ra_entry_d <= ex3_ra_entry_q
    ex4_state_d <= ex3_state_q
    ex4_extclass_d <= ex3_extclass_q
    ex4_tlbsel_d <= ex3_tlbsel_q
    ex4_pid_d <= ex3_pid_q
    ex4_lpid_d <= (ex3_eplc_elpid | ex3_epsc_elpid)
    ex4_valid <= (((ex4_valid_q | ex4_valid_op_q) & (~cp_flush_q)) | ex4_pfetch_val_q)
    ex4_deratwe <= (((reduce_or(ex4_valid) & ex4_ttype_q[10]) & ex4_tlbsel_q[1]) & ex4_tlbsel_q[0])
    ex4_rd_array_data_d <= rd_array_data
    ex4_rd_cam_data_d <= rd_cam_data
    ex5_valid_d <= ((ex4_valid_q & (~cp_flush_q)) & (~ex4_miss_q))
    ex5_itag_d <= ex4_itag_q
    ex5_pfetch_val_d <= ex4_pfetch_val_q
    ex5_valid_op_d <= (ex4_valid_op_q & (~cp_flush_q))
    ex5_ttype_d <= ex4_ttype_q
    ex5_ws_d <= ex4_ws_q
    ex5_rs_is_d <= ex4_rs_is_q
    ex5_ra_entry_d <= mux((ex4_ttype_q[9..6] != lit(0, width: 4)), ex4_first_hit_entry, ex4_ra_entry_q)
    ex5_tlbsel_d <= ex4_tlbsel_q
    _ex5_extclass_d_8 = (((reduce_or(ex4_valid) == lit(1, width: 1)) & (ex4_ttype_q[11] == lit(1, width: 1))) & (ex4_ws_q == lit(0, width: 2)))
    ex5_extclass_d <= mux(_ex5_extclass_d_8, ex4_rd_cam_data_q[20..19], ex4_extclass_q)
    ex5_state_d <= mux(_ex5_extclass_d_8, cat(ex4_state_q[3], ex4_rd_cam_data_q[18..17], ex4_state_q[0]), ex4_state_q)
    ex5_pid_d <= mux(_ex5_extclass_d_8, cat(ex4_rd_cam_data_q[22..21], ex4_rd_cam_data_q[26..23], ex4_rd_cam_data_q[16..9]), ex4_pid_q)
    ex5_lpid_d <= ex4_lpid_q
    ex5_valid <= (((ex5_valid_q | ex5_valid_op_q) & (~cp_flush_q)) | ex5_pfetch_val_q)
    ex5_deratwe <= (((reduce_or(ex5_valid) & ex5_ttype_q[10]) & ex5_tlbsel_q[1]) & ex5_tlbsel_q[0])
    ex6_valid_d <= (ex5_valid_q & (~cp_flush_q))
    ex6_itag_d <= ex5_itag_q
    ex6_valid_op_d <= (ex5_valid_op_q & (~cp_flush_q))
    ex6_pfetch_val_d <= ex5_pfetch_val_q
    ex6_ws_d <= ex5_ws_q
    ex6_rs_is_d <= ex5_rs_is_q
    ex6_ra_entry_d <= ex5_ra_entry_q
    ex6_ttype_d <= ex5_ttype_q
    ex6_extclass_d <= ex5_extclass_q
    ex6_state_d <= ex5_state_q
    ex6_pid_d <= ex5_pid_q
    ex6_tlbsel_d <= ex5_tlbsel_q
    ex6_valid <= (((ex6_valid_q | ex6_valid_op_q) & (~cp_flush_q)) | ex6_pfetch_val_q)
    ex6_deratwe <= (((reduce_or(ex6_valid) & ex6_ttype_q[10]) & ex6_tlbsel_q[1]) & ex6_tlbsel_q[0])
    ex7_valid_d <= (ex6_valid_q & (~cp_flush_q))
    ex7_valid_op_d <= (ex6_valid_op_q & (~cp_flush_q))
    ex7_pfetch_val_d <= ex6_pfetch_val_q
    ex7_ws_d <= ex6_ws_q
    ex7_rs_is_d <= ex6_rs_is_q
    ex7_ra_entry_d <= ex6_ra_entry_q
    ex7_extclass_d <= ex6_extclass_q
    ex7_tlbsel_d <= ex6_tlbsel_q
    ex7_pid_d <= ex6_pid_q
    ex7_state_d <= ex6_state_q
    ex7_ttype_d <= ex6_ttype_q
    ex7_valid <= (((ex7_valid_q | ex7_valid_op_q) & (~cp_flush_q)) | ex7_pfetch_val_q)
    ex7_deratwe <= (((reduce_or(ex7_valid) & ex7_ttype_q[10]) & ex7_tlbsel_q[1]) & ex7_tlbsel_q[0])
    ex8_valid_d <= ex7_valid_q
    ex8_valid_op_d <= (ex7_valid_op_q & (~cp_flush_q))
    ex8_pfetch_val_d <= ex7_pfetch_val_q
    ex8_ttype_d <= ex7_ttype_q
    ex8_tlbsel_d <= ex7_tlbsel_q
    ex8_valid <= (((ex8_valid_q | ex8_valid_op_q) & (~cp_flush_q)) | ex8_pfetch_val_q)
    ex8_deratwe <= (((reduce_or(ex8_valid) & ex8_ttype_q[10]) & ex8_tlbsel_q[1]) & ex8_tlbsel_q[0])
    _ex3_multihit_b_9 = (((self.EX3_MULTIHIT_B_PT_31_31 | self.EX3_MULTIHIT_B_PT_30_30) | self.EX3_MULTIHIT_B_PT_29_29) | self.EX3_MULTIHIT_B_PT_28_28)
    _ex3_multihit_b_10 = (((_ex3_multihit_b_9 | self.EX3_MULTIHIT_B_PT_27_27) | self.EX3_MULTIHIT_B_PT_26_26) | self.EX3_MULTIHIT_B_PT_25_25)
    _ex3_multihit_b_11 = (((_ex3_multihit_b_10 | self.EX3_MULTIHIT_B_PT_24_24) | self.EX3_MULTIHIT_B_PT_23_23) | self.EX3_MULTIHIT_B_PT_22_22)
    _ex3_multihit_b_12 = (((_ex3_multihit_b_11 | self.EX3_MULTIHIT_B_PT_21_21) | self.EX3_MULTIHIT_B_PT_20_20) | self.EX3_MULTIHIT_B_PT_19_19)
    _ex3_multihit_b_13 = (((_ex3_multihit_b_12 | self.EX3_MULTIHIT_B_PT_18_18) | self.EX3_MULTIHIT_B_PT_17_17) | self.EX3_MULTIHIT_B_PT_16_16)
    _ex3_multihit_b_14 = (((_ex3_multihit_b_13 | self.EX3_MULTIHIT_B_PT_15_15) | self.EX3_MULTIHIT_B_PT_14_14) | self.EX3_MULTIHIT_B_PT_13_13)
    _ex3_multihit_b_15 = (((_ex3_multihit_b_14 | self.EX3_MULTIHIT_B_PT_12_12) | self.EX3_MULTIHIT_B_PT_11_11) | self.EX3_MULTIHIT_B_PT_10_10)
    _ex3_multihit_b_16 = (((_ex3_multihit_b_15 | self.EX3_MULTIHIT_B_PT_9_9) | self.EX3_MULTIHIT_B_PT_8_8) | self.EX3_MULTIHIT_B_PT_7_7)
    _ex3_multihit_b_17 = (((_ex3_multihit_b_16 | self.EX3_MULTIHIT_B_PT_6_6) | self.EX3_MULTIHIT_B_PT_5_5) | self.EX3_MULTIHIT_B_PT_4_4)
    _ex3_multihit_b_18 = (((_ex3_multihit_b_17 | self.EX3_MULTIHIT_B_PT_3_3) | self.EX3_MULTIHIT_B_PT_2_2) | self.EX3_MULTIHIT_B_PT_1_1)
    ex3_multihit_b <= (_ex3_multihit_b_18 | self.EX3_MULTIHIT_B_PT_0_0)
    ex3_multihit <= (~ex3_multihit_b)
    ex4_multihit_b_pt_d <= self.EX3_MULTIHIT_B_PT
    ex4_multihit_enab <= (~reduce_or(ex4_multihit_b_pt_q))
    ex4_first_hit_entry_pt_d <= self.EX3_FIRST_HIT_ENTRY_PT
    _ex4_miss_d_19 = (((cam_hit == lit(0, width: 1)) & (ex3_ttype_q[7..6] != lit(0, width: 2))) & (ex3_ttype_q[2] == lit(0, width: 1)))
    _ex4_miss_d_20 = ((_ex4_miss_d_19 & (ccr2_frat_paranoia_q[2] == lit(0, width: 1))) & (ccr2_frat_paranoia_q[0] == lit(0, width: 1)))
    ex4_miss_d <= mux(_ex4_miss_d_20, ex3_valid, lit(0, width: 1))
    ex4_hit_d <= mux(((cam_hit == lit(1, width: 1)) & (ex3_ttype_q[9..6] != lit(0, width: 4))), reduce_or(ex3_valid), lit(0, width: 1))
    ex4_eratsx_data <= cat(ex4_multihit_enab, ex4_hit_q, ex4_first_hit_entry)
    tlb_req_inprogress_d <= (reduce_or((eratm_entry_relPend & (~tlb_rel_val_q[4..1]))) & (~((ccr2_frat_paranoia_q[2] | reduce_or(por_hold_req)) | spr_ccr2_notlb_q)))
    mchk_flash_inv_enab <= ((mchk_flash_inv_q[1] & (~spr_ccr2_notlb_q)) & (~xucr4_mmu_mchk_q))
    ex5_parerr_enab <= (((ex5_parerr_q[4] & ex5_parerr_q[2]) | (ex5_parerr_q[3] & ex5_parerr_q[1])) | ex5_parerr_q[0])
    lq_xu_ord_par_err <= (reduce_or(ex5_parerr_q[5]) & ex5_parerr_enab)
    ex5_fir_parerr_enab <= (((ex5_fir_parerr_q[2] & ex5_parerr_q[2]) | (ex5_fir_parerr_q[1] & ex5_parerr_q[1])) | ex5_fir_parerr_q[0])
    _ex4_multihit_d_21 = (((cam_hit == lit(1, width: 1)) & (ex3_ttype_q[7..6] != lit(0, width: 2))) & (ccr2_frat_paranoia_q[2] == lit(0, width: 1)))
    ex4_multihit_d <= mux(_ex4_multihit_d_21, ex3_valid, lit(0, width: 1))
    ex5_fir_multihit_d <= mux(((ex4_ttype_q[7..6] != lit(0, width: 2)) & (ex4_multihit_enab == lit(1, width: 1))), (ex4_multihit_q & ex4_valid), lit(0, width: 1))
    ex5_hit_d <= mux((reduce_or(ex4_valid) == lit(1, width: 1)), ex4_hit_q, lit(0, width: 1))
    ex6_hit_d <= mux((reduce_or((ex5_valid & (~cp_flush_q))) == lit(1, width: 1)), ex5_hit_q, lit(0, width: 1))
    ex7_deen_d <= cat(((ex6_deen_q[5] & (~cp_flush_q)) & (~mchk_flash_inv_enab).replicate(1)), ex6_deen_q[4..0])
    ex7_hit_d <= mux((reduce_or((ex6_valid & (~cp_flush_q))) == lit(1, width: 1)), ex6_hit_q, lit(0, width: 1))
    barrier_done_d <= mux((ex7_ttype_q[11] == lit(1, width: 1)), ex7_valid, lit(0, width: 1))
    ex4_dsi_enab <= (reduce_or(ex4_dsi) & (~reduce_or(ex4_miss_q)))
    ex4_noop_touch_enab <= (ex4_noop_touch_q[9] | reduce_or(ex4_noop_touch))
    ex4_attr_d <= (array_cmp_data[22..17] | ccr2_frat_paranoia_q[2].replicate(6))
    snoop_attr_d <= mux((snoop_val_q[2] == lit(0, width: 1)), snoopp_attr_q, snoop_attr_q)
    snoop_addr_d <= mux((snoop_val_q[2] == lit(0, width: 1)), snoopp_vpn_q, snoop_addr_q)
    lq_mm_snoop_ack <= snoop_val_q[0]
    ex2_deratwe_ws3 <= (((reduce_or(ex2_valid_op_q) & ex2_ttype_q[10]) & (ex2_ws_q == lit(3, width: 2))) & (ex2_tlbsel_q == lit(3, width: 2)))
    watermark_d <= mux((ex2_deratwe_ws3 == lit(1, width: 1)), ex2_data_in_q[4..0], watermark_q)
    _eptr_d_22 = (((ex2_deratwe_ws3 == lit(1, width: 1)) | (csinv_complete == lit(1, width: 1))) & (mmucr1_q[9] == lit(1, width: 1)))
    _eptr_d_23 = (((reduce_or(ex2_valid_op_q) == lit(1, width: 1)) & (ex2_ttype_q[10] == lit(1, width: 1))) & (ex2_ws_q == lit(0, width: 2)))
    _eptr_d_24 = (((tlb_rel_val_q[4..1] != lit(0, width: 4)) & (tlb_rel_val_q[0] == lit(1, width: 1))) & (tlb_rel_data_q[66] == lit(1, width: 1)))
    _eptr_d_25 = (((_eptr_d_23 & (ex2_tlbsel_q == lit(3, width: 2))) & (mmucr1_q[9] == lit(1, width: 1))) | (_eptr_d_24 & (mmucr1_q[9] == lit(1, width: 1))))
    _eptr_d_26 = mux(((eptr_q == lit(31, width: 5)) & _eptr_d_25), lit(0, width: 5), mux(((eptr_q == watermark_q) & _eptr_d_25), lit(0, width: 5), mux(_eptr_d_25, eptr_p1, eptr_q)))
    eptr_d <= mux(_eptr_d_22, lit(0, width: 5), _eptr_d_26)
    eptr_p1 <= case_expr(eptr_q, {
      0 => lit(1, width: 5),
      1 => lit(2, width: 5),
      2 => lit(3, width: 5),
      3 => lit(4, width: 5),
      4 => lit(5, width: 5),
      5 => lit(6, width: 5),
      6 => lit(7, width: 5),
      7 => lit(8, width: 5),
      8 => lit(9, width: 5),
      9 => lit(10, width: 5),
      10 => lit(11, width: 5),
      11 => lit(12, width: 5),
      12 => lit(13, width: 5),
      13 => lit(14, width: 5),
      14 => lit(15, width: 5),
      15 => lit(16, width: 5),
      16 => lit(17, width: 5),
      17 => lit(18, width: 5),
      18 => lit(19, width: 5),
      19 => lit(20, width: 5),
      20 => lit(21, width: 5),
      21 => lit(22, width: 5),
      22 => lit(23, width: 5),
      23 => lit(24, width: 5),
      24 => lit(25, width: 5),
      25 => lit(26, width: 5),
      26 => lit(27, width: 5),
      27 => lit(28, width: 5),
      28 => lit(29, width: 5),
      29 => lit(30, width: 5),
      30 => lit(31, width: 5)
    }, default: lit(0, width: 5), width: 5)
    mmucr1_b0_cpy_d <= mmucr1_d[9]
    lru_rmt_vec <= lru_rmt_vec_q
    lru_watermark_mask <= (~lru_rmt_vec_q)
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
    _por_wr_cam_data_27 = cat(
      bcfg_epn_0to15_latch_q, bcfg_epn_16to31_latch_q, bcfg_epn_32to47_latch_q,
      bcfg_epn_48to51_latch_q
    )
    por_wr_cam_data <= case_expr(por_seq_q, {
      0 => lit(0, width: 84),
      1 => lit(0, width: 84),
      3 => cat(_por_wr_cam_data_27, lit(0x1f8001e0, width: 32)),
      2 => lit(0, width: 84),
      6 => lit(0x1f9001e0, width: 84)
    }, default: lit(0, width: 84), width: 84)
    _por_wr_array_data_28 = cat(
      cat(bcfg_rpn_22to31_latch_q, bcfg_rpn_32to47_latch_q, bcfg_rpn_48to51_latch_q),
      lit(0, width: 6), bcfg_attr_latch_q[4..1], lit(5, width: 4), bcfg_attr_latch_q[0],
      lit(0x220400, width: 23)
    )
    _por_wr_array_data_29 = cat(
      bcfg_rpn_22to31_latch_q, cat(bcfg_rpn2_32to47_latch_q, bcfg_rpn2_48to51_latch_q),
      lit(0, width: 6), bcfg_attr_latch_q[4..1], lit(5, width: 4), bcfg_attr_latch_q[0],
      lit(0x220500, width: 23)
    )
    por_wr_array_data <= case_expr(por_seq_q, {
      0 => lit(0, width: 68),
      1 => lit(0, width: 68),
      3 => _por_wr_array_data_28,
      2 => lit(0, width: 68),
      6 => _por_wr_array_data_29
    }, default: lit(0, width: 68), width: 68)
    por_wr_entry <= case_expr(por_seq_q, {
      0 => lit(0, width: 5),
      1 => lit(0, width: 5),
      3 => lit(30, width: 5),
      2 => lit(0, width: 5),
      6 => lit(31, width: 5)
    }, default: lit(0, width: 5), width: 5)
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
    _cam_pgsize_30 = ((lit(6, width: 3) & (ex2_data_in_q[7..4] == lit(10, width: 4)).replicate(3)) | (lit(7, width: 3) & (ex2_data_in_q[7..4] == lit(7, width: 4)).replicate(3)))
    _cam_pgsize_31 = ((_cam_pgsize_30 | (lit(5, width: 3) & (ex2_data_in_q[7..4] == lit(5, width: 4)).replicate(3))) | (lit(3, width: 3) & (ex2_data_in_q[7..4] == lit(3, width: 4)).replicate(3)))
    _cam_pgsize_32 = (((ex2_data_in_q[7..4] == lit(10, width: 4)) | (ex2_data_in_q[7..4] == lit(7, width: 4))) | (ex2_data_in_q[7..4] == lit(5, width: 4)))
    _cam_pgsize_33 = (lit(1, width: 3) & (~(_cam_pgsize_32 | (ex2_data_in_q[7..4] == lit(3, width: 4)))).replicate(3))
    cam_pgsize <= (_cam_pgsize_31 | _cam_pgsize_33)
    _ws0_pgsize_34 = ((lit(10, width: 4) & (ex4_rd_cam_data_q[30..28] == lit(6, width: 3)).replicate(4)) | (lit(7, width: 4) & (ex4_rd_cam_data_q[30..28] == lit(7, width: 3)).replicate(4)))
    _ws0_pgsize_35 = (_ws0_pgsize_34 | (lit(5, width: 4) & (ex4_rd_cam_data_q[30..28] == lit(5, width: 3)).replicate(4)))
    _ws0_pgsize_36 = (_ws0_pgsize_35 | (lit(3, width: 4) & (ex4_rd_cam_data_q[30..28] == lit(3, width: 3)).replicate(4)))
    ws0_pgsize <= (_ws0_pgsize_36 | (lit(1, width: 4) & (ex4_rd_cam_data_q[30..28] == lit(1, width: 3)).replicate(4)))
    rd_val <= ((reduce_or((ex2_valid_op_q & (~cp_flush_q))) & ex2_ttype_q[11]) & (ex2_tlbsel_q == lit(3, width: 2)))
    _rw_entry_37 = ((por_wr_entry & reduce_or(por_seq_q).replicate(5)) | (eptr_q & ((reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_val_q[0]) & mmucr1_q[9]).replicate(5)))
    _rw_entry_38 = (lru_way_encode & ((reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_val_q[0]) & (~mmucr1_q[9])).replicate(5))
    _rw_entry_39 = (((reduce_or(ex2_valid_op_q) & ex2_ttype_q[10]) & (ex2_tlbsel_q == lit(3, width: 2))) & (~tlb_rel_val_q[0]))
    _rw_entry_40 = (((_rw_entry_37 | _rw_entry_38) | (eptr_q & (_rw_entry_39 & mmucr1_q[9]).replicate(5))) | (ex2_ra_entry_q & (_rw_entry_39 & (~mmucr1_q[9])).replicate(5)))
    _rw_entry_41 = (ex2_ra_entry_q & ((reduce_or(ex2_valid_op_q) & ex2_ttype_q[11]) & (~tlb_rel_val_q[0])).replicate(5))
    rw_entry <= (_rw_entry_40 | _rw_entry_41)
    _wr_cam_val_42 = mux(((tlb_rel_val_q[4..1] != lit(0, width: 4)) & (tlb_rel_val_q[0] == lit(1, width: 1))), tlb_rel_data_q[66].replicate(2), mux((_eptr_d_23 & (ex2_tlbsel_q == lit(3, width: 2))), lit(3, width: 2), lit(0, width: 2)))
    wr_cam_val <= mux((por_seq_q != lit(0, width: 3)), por_wr_cam_val, mux((csinv_complete == lit(1, width: 1)), lit(0, width: 2), _wr_cam_val_42))
    _wr_val_early_43 = ((reduce_or(por_seq_q) | tlb_req_inprogress_q) | (reduce_or(ex1_valid_op_q) & ex1_ttype03_q[2]))
    wr_val_early <= (_wr_val_early_43 | (reduce_or(ex2_valid_op_q) & ex2_ttype_q[10]))
    _wr_cam_data_44 = cat(
      tlb_rel_data_q[131..67], tlb_rel_data_q[9..0], tlb_rel_cmpmask, tlb_rel_xbitmask,
      tlb_rel_maskpar
    )
    _wr_cam_data_45 = ((((tlb_rel_val_q[4] | tlb_rel_val_q[3]) | tlb_rel_val_q[2]) | tlb_rel_val_q[1]) & tlb_rel_val_q[0])
    _wr_cam_data_46 = ((por_wr_cam_data & ((por_seq_q[2] | por_seq_q[1]) | por_seq_q[0]).replicate(84)) | (_wr_cam_data_44 & _wr_cam_data_45.replicate(84)))
    _wr_cam_data_47 = ((cat(ex2_data_in_q[3..2], lit(0, width: 2)) & (~mmucr1_q[1]).replicate(4)) | (ex2_pid_q[11..8] & mmucr1_q[1].replicate(4)))
    _wr_cam_data_48 = ((ex2_data_in_q[11..10] & (~mmucr1_q[2]).replicate(2)) | (ex2_pid_q[13..12] & mmucr1_q[2].replicate(2)))
    _wr_cam_data_49 = cat(
      (ex2_data_in_q[63..32] & ex2_state_q[0].replicate(32)), ex2_data_in_q[31..12], ex2_data_in_q[8],
      cam_pgsize, ex2_data_in_q[9], _wr_cam_data_47, _wr_cam_data_48, ex2_extclass_q,
      ex2_state_q[2..1], ex2_pid_q[7..0], ex2_data_cmpmask, ex2_data_xbitmask, ex2_data_maskpar
    )
    _wr_cam_data_50 = ((((reduce_or(ex2_valid_op_q) & ex2_ttype_q[10]) & (~ex2_ws_q[1])) & (~ex2_ws_q[0])) & (~tlb_rel_val_q[0]))
    wr_cam_data <= (_wr_cam_data_46 | (_wr_cam_data_49 & _wr_cam_data_50.replicate(84)))
    tlb_rel_maskpar <= ((self.CAM_MASK_BITS_PT_7_7 | self.CAM_MASK_BITS_PT_5_5) | self.CAM_MASK_BITS_PT_3_3)
    ex2_data_maskpar <= ((self.CAM_MASK_BITS_PT_18_18 | self.CAM_MASK_BITS_PT_16_16) | self.CAM_MASK_BITS_PT_13_13)
    wr_array_val <= mux((por_seq_q != lit(0, width: 3)), por_wr_array_val, mux((csinv_complete == lit(1, width: 1)), lit(0, width: 2), _wr_cam_val_42))
    _wr_array_data_nopar_51 = ((por_wr_array_data[67..17] & ((por_seq_q[2] | por_seq_q[1]) | por_seq_q[0]).replicate(51)) | (cat(tlb_rel_data_q[61..30], tlb_rel_data_q[28..10]) & _wr_cam_data_45.replicate(51)))
    _wr_array_data_nopar_52 = cat(
      ex2_rpn_holdreg[41..12], ex2_rpn_holdreg[47..46], ex2_rpn_holdreg[55..53], ex2_rpn_holdreg[6],
      ex2_rpn_holdreg[51..48], ex2_rpn_holdreg[11..7], ex2_rpn_holdreg[5..0]
    )
    wr_array_data_nopar <= (_wr_array_data_nopar_51 | (_wr_array_data_nopar_52 & _wr_cam_data_50.replicate(51)))
    ex4_cmp_data_parerr_epn <= ex4_cmp_data_parerr_epn_mac
    ex4_cmp_data_parerr_rpn <= ex4_cmp_data_parerr_rpn_mac
    _ex4_rd_data_parerr_epn_53 = cat(
      ex4_rd_data_calc_par_17_17, ex4_rd_data_calc_par_16_16, ex4_rd_data_calc_par_15_15,
      ex4_rd_data_calc_par_14_14, ex4_rd_data_calc_par_13_13, ex4_rd_data_calc_par_12_12,
      ex4_rd_data_calc_par_11_11, ex4_rd_data_calc_par_10_10, ex4_rd_data_calc_par_9_9,
      ex4_rd_data_calc_par_8_8, ex4_rd_data_calc_par_7_7
    )
    ex4_rd_data_parerr_epn <= reduce_or((_ex4_rd_data_parerr_epn_53 ^ cat(ex4_rd_cam_data_q[0], ex4_rd_array_data_q[16..7])))
    _ex4_rd_data_parerr_rpn_54 = cat(
      ex4_rd_data_calc_par_6_6, ex4_rd_data_calc_par_5_5, ex4_rd_data_calc_par_4_4,
      ex4_rd_data_calc_par_3_3, ex4_rd_data_calc_par_2_2, ex4_rd_data_calc_par_1_1,
      ex4_rd_data_calc_par_0_0
    )
    ex4_rd_data_parerr_rpn <= reduce_or((_ex4_rd_data_parerr_rpn_54 ^ ex4_rd_array_data_q[6..0]))
    rw_entry_d <= rw_entry
    rw_entry_val_d <= reduce_and(wr_array_val)
    rw_entry_le_d <= wr_array_data_nopar[6]
    ex3_cam_byte_rev <= (cam_entry_le ^ ex3_byte_rev_q.replicate(32))
    ex3_cam_entry_le <= (ex3_cam_byte_rev & (~ccr2_frat_paranoia_q[2]).replicate(32))
    ex3_cam_hit_le <= reduce_or((ex3_cam_entry_le & entry_match))
    flash_invalidate <= ((por_seq_q == lit(1, width: 3)) | mchk_flash_inv_enab)
    _comp_invalidate_55 = (((eplc_wr_q[0] == lit(1, width: 1)) | (epsc_wr_q[0] == lit(1, width: 1))) & (tlb_rel_val_q[0] == lit(0, width: 1)))
    _comp_invalidate_56 = mux((_comp_invalidate_55 & (mmucr1_q[2] == lit(0, width: 1))), lit(1, width: 1), (snoop_val_q[2..1] == lit(3, width: 2)))
    _comp_invalidate_57 = mux(((tlb_rel_val_q[4..1] != lit(0, width: 4)) & (tlb_rel_val_q[0] == lit(1, width: 1))), lit(0, width: 1), _comp_invalidate_56)
    comp_invalidate <= mux((csinv_complete == lit(1, width: 1)), lit(1, width: 1), _comp_invalidate_57)
    _comp_request_58 = ((csinv_complete == lit(1, width: 1)) | (_comp_invalidate_55 & (mmucr1_q[2] == lit(0, width: 1))))
    _comp_request_59 = (_comp_request_58 | ((snoop_val_q[2..1] == lit(3, width: 2)) & (tlb_rel_val_q[4..1] == lit(0, width: 4))))
    _comp_request_60 = (((reduce_or(ex2_valid_op_q) == lit(1, width: 1)) & (ex2_ttype_q[9] == lit(1, width: 1))) & (ex2_tlbsel_q == lit(3, width: 2)))
    _comp_request_61 = ((_comp_request_59 | _comp_request_60) | ((reduce_or(ex2_valid) == lit(1, width: 1)) & (ex2_ttype_q[7..6] != lit(0, width: 2))))
    comp_request <= (_comp_request_61 | (reduce_or(ex2_pfetch_val_q) == lit(1, width: 1)))
    comp_addr <= dir_derat_ex2_epn_arr
    derat_dec_rv1_snoop_addr <= mux((reduce_or(rv1_ttype_val_q) == lit(0, width: 1)), snoop_addr_q, rs_data_q[63..12])
    derat_rv1_snoop_val <= (rv1_snoop_val_q | (reduce_or(rv1_ttype_val_q) & rv1_ttype_q[1]))
    ex3_comp_addr_d <= comp_addr[29..0]
    _addr_enable_62 = ((csinv_complete == lit(1, width: 1)) | ((epsc_wr_q[0] == lit(1, width: 1)) | (eplc_wr_q[0] == lit(1, width: 1))))
    _addr_enable_63 = (_addr_enable_62 | ((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[24..22] != lit(3, width: 3))))
    _addr_enable_64 = (_comp_request_60 | ((reduce_or(ex2_valid) == lit(1, width: 1)) & (ex2_ttype_q[7..6] != lit(0, width: 2))))
    _addr_enable_65 = mux((_addr_enable_64 | (reduce_or(ex2_pfetch_val_q) == lit(1, width: 1))), lit(3, width: 2), lit(0, width: 2))
    _addr_enable_66 = mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[25..22] == lit(11, width: 4))), lit(3, width: 2), _addr_enable_65)
    _addr_enable_67 = mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[25..22] == lit(3, width: 4))), lit(2, width: 2), _addr_enable_66)
    addr_enable <= mux(_addr_enable_63, lit(0, width: 2), _addr_enable_67)
    comp_pgsize <= case_expr(snoop_attr_q[11..8], {
      10 => lit(6, width: 3),
      7 => lit(7, width: 3),
      5 => lit(5, width: 3),
      3 => lit(3, width: 3)
    }, default: lit(1, width: 3), width: 3)
    _pgsize_enable_68 = mux(((epsc_wr_q[0] == lit(1, width: 1)) | (eplc_wr_q[0] == lit(1, width: 1))), lit(0, width: 1), ((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[25..22] == lit(3, width: 4))))
    pgsize_enable <= mux((csinv_complete == lit(1, width: 1)), lit(0, width: 1), _pgsize_enable_68)
    _comp_class_69 = (((epsc_wr_q[0] == lit(0, width: 1)) & (eplc_wr_q[0] == lit(1, width: 1))) & (mmucr1_q[2] == lit(0, width: 1)))
    _comp_class_70 = mux((mmucr1_q[2] == lit(1, width: 1)), ex2_pid_q[13..12], cat((ex2_ttype_q[1] | ex2_ttype_q[0]), ex2_ttype_q[0]))
    _comp_class_71 = mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (mmucr1_q[2] == lit(1, width: 1))), snoop_attr_q[5..4], mux((snoop_val_q[2..1] == lit(3, width: 2)), snoop_attr_q[23..22], _comp_class_70))
    comp_class <= mux(((epsc_wr_q[0] == lit(1, width: 1)) & (mmucr1_q[2] == lit(0, width: 1))), lit(3, width: 2), mux(_comp_class_69, lit(2, width: 2), _comp_class_71))
    comp_state <= mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[24..23] == lit(1, width: 2))), snoop_attr_q[21..20], ex2_state_q[2..1])
    _state_enable_72 = (_addr_enable_62 | ((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[24..23] != lit(1, width: 2))))
    _state_enable_73 = mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[24..22] == lit(3, width: 3))), lit(3, width: 2), _addr_enable_65)
    _state_enable_74 = mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[24..22] == lit(2, width: 3))), lit(2, width: 2), _state_enable_73)
    state_enable <= mux(_state_enable_72, lit(0, width: 2), _state_enable_74)
    comp_pid <= mux((snoop_val_q[2..1] == lit(3, width: 2)), snoop_attr_q[19..12], ex2_pid_q[7..0])
    _pid_enable_75 = (_addr_enable_62 | ((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[24] == lit(1, width: 1))))
    _pid_enable_76 = (_pid_enable_75 | ((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[22] == lit(0, width: 1))))
    _pid_enable_77 = (((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[24..22] == lit(1, width: 3))) | ((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[24..22] == lit(3, width: 3))))
    _pid_enable_78 = ((_pid_enable_77 | _comp_request_60) | ((reduce_or(ex2_valid) == lit(1, width: 1)) & (ex2_ttype_q[7..6] != lit(0, width: 2))))
    pid_enable <= mux(_pid_enable_76, lit(0, width: 1), (_pid_enable_78 | (reduce_or(ex2_pfetch_val_q) == lit(1, width: 1))))
    _ex5_data_out_d_79 = cat(
      lit(0, width: 32), ex4_rd_cam_data_q[51..32],
      (ex4_rd_cam_data_q[22..21] & (~mmucr1_q[2]).replicate(2)), ex4_rd_cam_data_q[27],
      ex4_rd_cam_data_q[31], ws0_pgsize, (ex4_rd_cam_data_q[26..25] | mmucr1_q[1].replicate(2)),
      lit(0, width: 2)
    )
    _ex5_data_out_d_80 = ((((reduce_or(ex4_valid) & ex4_ttype_q[11]) & (~ex4_ws_q[1])) & (~ex4_ws_q[0])) & (~ex4_state_q[0]))
    _ex5_data_out_d_81 = cat(
      lit(0, width: 1).replicate(32), ex4_rd_array_data_q[57..38], lit(0, width: 2),
      ex4_rd_array_data_q[67..58]
    )
    _ex5_data_out_d_82 = ((((reduce_or(ex4_valid) & ex4_ttype_q[11]) & (~ex4_ws_q[1])) & ex4_ws_q[0]) & (~ex4_state_q[0]))
    _ex5_data_out_d_83 = ((_ex5_data_out_d_79 & _ex5_data_out_d_80.replicate(64)) | (_ex5_data_out_d_81 & _ex5_data_out_d_82.replicate(64)))
    _ex5_data_out_d_84 = cat(
      lit(0, width: 1).replicate(32), lit(0, width: 8), ex4_rd_array_data_q[35..33], lit(0, width: 1),
      ex4_rd_array_data_q[31..28], ex4_rd_array_data_q[37..36], lit(0, width: 2),
      ex4_rd_array_data_q[27..23], ex4_rd_array_data_q[32], ex4_rd_array_data_q[22..17]
    )
    _ex5_data_out_d_85 = ((((reduce_or(ex4_valid) & ex4_ttype_q[11]) & ex4_ws_q[1]) & (~ex4_ws_q[0])) & (~ex4_state_q[0]))
    _ex5_data_out_d_86 = cat(
      ex4_rd_cam_data_q[83..32], (ex4_rd_cam_data_q[22..21] & (~mmucr1_q[2]).replicate(2)),
      ex4_rd_cam_data_q[27], ex4_rd_cam_data_q[31], ws0_pgsize,
      (ex4_rd_cam_data_q[26..25] | mmucr1_q[1].replicate(2)), lit(0, width: 2)
    )
    _ex5_data_out_d_87 = ((((reduce_or(ex4_valid) & ex4_ttype_q[11]) & (~ex4_ws_q[1])) & (~ex4_ws_q[0])) & ex4_state_q[0])
    _ex5_data_out_d_88 = ((_ex5_data_out_d_83 | (_ex5_data_out_d_84 & _ex5_data_out_d_85.replicate(64))) | (_ex5_data_out_d_86 & _ex5_data_out_d_87.replicate(64)))
    _ex5_data_out_d_89 = cat(
      lit(0, width: 8), ex4_rd_array_data_q[35..33], lit(0, width: 1), ex4_rd_array_data_q[31..28],
      ex4_rd_array_data_q[37..36], lit(0, width: 4), ex4_rd_array_data_q[67..38],
      ex4_rd_array_data_q[27..23], ex4_rd_array_data_q[32], ex4_rd_array_data_q[22..17]
    )
    _ex5_data_out_d_90 = ((((reduce_or(ex4_valid) & ex4_ttype_q[11]) & (~ex4_ws_q[1])) & ex4_ws_q[0]) & ex4_state_q[0]).replicate(64)
    _ex5_data_out_d_91 = ((((reduce_or(ex4_valid) & ex4_ttype_q[11]) & ex4_ws_q[1]) & ex4_ws_q[0]) & mmucr1_q[9]).replicate(64)
    _ex5_data_out_d_92 = ((_ex5_data_out_d_88 | (_ex5_data_out_d_89 & _ex5_data_out_d_90)) | (cat(lit(0, width: 1).replicate(59), eptr_q) & _ex5_data_out_d_91))
    _ex5_data_out_d_93 = ((((reduce_or(ex4_valid) & ex4_ttype_q[11]) & ex4_ws_q[1]) & ex4_ws_q[0]) & (~mmucr1_q[9])).replicate(64)
    _ex5_data_out_d_94 = (_ex5_data_out_d_92 | (cat(lit(0, width: 1).replicate(59), lru_way_encode) & _ex5_data_out_d_93))
    _ex5_data_out_d_95 = cat(
      lit(0, width: 1).replicate(50), cat(ex4_multihit_enab, ex4_hit_q),
      lit(0, width: 1).replicate(7), ex4_first_hit_entry
    )
    ex5_data_out_d <= (_ex5_data_out_d_94 | (_ex5_data_out_d_95 & (reduce_or(ex4_valid) & ex4_ttype_q[9]).replicate(64)))
    derat_dcc_ex3_e <= (((ccr2_frat_paranoia_q[7] ^ ex3_byte_rev_q) & ccr2_frat_paranoia_q[2]) | ex3_cam_hit_le)
    bypass_mux_enab_np1 <= (ccr2_frat_paranoia_q[2] | ccr2_frat_paranoia_q[0])
    ex4_miss_w_tlb <= ((reduce_or(ex4_miss_q) & (~(spr_ccr2_notlb_q | ex4_nonspec_val_q))) | ex4_tlbmiss_q)
    ex4_miss_wo_tlb <= (reduce_or(ex4_miss_q) & spr_ccr2_notlb_q)
    derat_dcc_ex4_tlb_err <= (ex4_miss_w_tlb | ex4_miss_wo_tlb)
    derat_dcc_ex4_miss <= reduce_or(ex4_miss_q)
    derat_dcc_ex4_dsi <= (reduce_or(ex4_dsi_q[0]) & ex4_dsi_enab)
    derat_dcc_ex4_noop_touch <= (reduce_or(ex4_noop_touch_q[0]) & ex4_noop_touch_enab)
    derat_dcc_ex4_multihit_err_flush <= (reduce_or((ex4_multihit_q & (~ex4_pfetch_val_q))) & ex4_multihit_enab)
    derat_dcc_ex4_par_err_flush <= (reduce_or((ex4_parerr_q[2] & (~ex4_pfetch_val_q))) & ex4_parerr_enab_1_1)
    derat_dcc_ex4_multihit_err_det <= (reduce_or(ex4_multihit_q) & ex4_multihit_enab)
    derat_dcc_ex4_par_err_det <= (reduce_or(ex4_parerr_q[2]) & ex4_parerr_enab_1_1)
    derat_dcc_ex4_tlb_inelig <= ex4_tlbinelig_q
    derat_dcc_ex4_pt_fault <= ex4_ptfault_q
    derat_dcc_ex4_lrat_miss <= ex4_lratmiss_q
    derat_dcc_ex4_tlb_multihit <= ex4_tlb_multihit_q
    derat_dcc_ex4_tlb_par_err <= ex4_tlb_par_err_q
    derat_dcc_ex4_lru_par_err <= ex4_lru_par_err_q
    derat_fir_par_err <= (reduce_or(ex5_fir_parerr_q[3]) & ex5_fir_parerr_enab)
    derat_fir_multihit <= reduce_or(ex5_fir_multihit_q)
    lq_xu_ex5_data <= ex5_data_out_q
    lq_mm_req <= ex5_tlbreq_val
    lq_mm_req_nonspec <= ex5_tlbreq_nonspec_q
    lq_mm_req_itag <= ex5_itag_q
    lq_mm_req_epn <= ex5_epn_q
    lq_mm_thdid <= ex5_thdid_q
    lq_mm_req_emq <= ex5_emq_q
    lq_mm_state <= ex5_state_q
    lq_mm_ttype <= ex5_tlbreq_ttype_q
    lq_mm_tid <= ex5_pid_q
    lq_mm_lpid <= ex5_lpid_q
    lq_mm_mmucr0 <= cat(ex7_extclass_q, ex7_state_q[2..1], ex7_pid_q)
    _lq_mm_mmucr0_we_96 = (((ex7_ttype_q[11] == lit(1, width: 1)) & (ex7_ws_q == lit(0, width: 2))) & (ex7_tlbsel_q == lit(3, width: 2)))
    lq_mm_mmucr0_we <= mux(_lq_mm_mmucr0_we_96, ex7_valid, lit(0, width: 1))
    lq_mm_mmucr1 <= ex7_deen_q[4..0]
    lq_mm_mmucr1_we <= ex7_deen_q[5]
    lq_mm_perf_dtlb <= ex5_perf_dtlb_q
    ex4_cam_cmp_data_d <= cam_cmp_data
    ex4_array_cmp_data_d <= array_cmp_data
    _ex4_cmp_data_parerr_epn_mac_97 = cat(
      ex4_cmp_data_calc_par_17_17, ex4_cmp_data_calc_par_16_16, ex4_cmp_data_calc_par_15_15,
      ex4_cmp_data_calc_par_14_14, ex4_cmp_data_calc_par_13_13, ex4_cmp_data_calc_par_12_12,
      ex4_cmp_data_calc_par_11_11, ex4_cmp_data_calc_par_10_10, ex4_cmp_data_calc_par_9_9,
      ex4_cmp_data_calc_par_8_8, ex4_cmp_data_calc_par_7_7
    )
    ex4_cmp_data_parerr_epn_mac <= reduce_or((_ex4_cmp_data_parerr_epn_mac_97 ^ cat(ex4_cam_cmp_data_q[0], ex4_array_cmp_data_q[16..7])))
    _ex4_cmp_data_parerr_rpn_mac_98 = cat(
      ex4_cmp_data_calc_par_6_6, ex4_cmp_data_calc_par_5_5, ex4_cmp_data_calc_par_4_4,
      ex4_cmp_data_calc_par_3_3, ex4_cmp_data_calc_par_2_2, ex4_cmp_data_calc_par_1_1,
      ex4_cmp_data_calc_par_0_0
    )
    ex4_cmp_data_parerr_rpn_mac <= reduce_or((_ex4_cmp_data_parerr_rpn_mac_98 ^ ex4_array_cmp_data_q[6..0]))
    mm_int_rpt_itag_d <= mm_lq_itag
    mm_int_rpt_tlbmiss_d <= reduce_or(mm_lq_tlb_miss)
    mm_int_rpt_tlbinelig_d <= reduce_or(mm_lq_tlb_inelig)
    mm_int_rpt_ptfault_d <= reduce_or(mm_lq_pt_fault)
    mm_int_rpt_lratmiss_d <= reduce_or(mm_lq_lrat_miss)
    mm_int_rpt_tlb_multihit_d <= reduce_or(mm_lq_tlb_multihit)
    mm_int_rpt_tlb_par_err_d <= reduce_or(mm_lq_tlb_par_err)
    mm_int_rpt_lru_par_err_d <= reduce_or(mm_lq_lru_par_err)
    ex4_eratm_val <= (reduce_or((ex4_miss_q & (~cp_flush_q))) & (~(spr_ccr2_notlb_q | ex4_gate_miss_q)))
    ex4_entry_wrt_val <= (eratm_wrt_ptr & ex4_eratm_val.replicate(4))
    eratm_por_reset <= reduce_or(por_hold_req)
    ex3_eratm_chk_val <= ((reduce_or((ex3_valid_q & (~cp_flush_q))) & reduce_or(ex3_ttype_q[7..6])) & (~ex3_ttype_q[2]))
    ex3_eratm_epn_m <= (((ex3_eratm_chk_val & ex4_eratm_val) & (ex4_epn_q == ex3_epn_q)) & (~ex3_oldest_itag))
    ex3_oldest_itag <= ((lsq_ctl_oldest_itag == ex3_itag_q) & reduce_or((lsq_ctl_oldest_tid & ex3_valid_q)))
    ex4_oldest_itag_d <= ex3_oldest_itag
    ex3_cp_next_tid <= ((ex3_valid_q & cp_next_val_q) & (ex3_itag_q == cp_next_itag_q))
    _emq_tid_idle_99 = (eratm_entry_tid_inuse_0_0 | (eratm_entry_tid_inuse_1_1 | (eratm_entry_tid_inuse_2_2 | eratm_entry_tid_inuse_3_3)))
    emq_tid_idle <= (~_emq_tid_idle_99)
    ex3_nonspec_val <= reduce_or(ex3_cp_next_tid)
    ex4_nonspec_val_d <= ex3_nonspec_val
    ex3_emq_tlbmiss <= (ex3_eratm_hit_report & eratm_entry_tlbmiss_q)
    ex3_emq_tlbinelig <= (ex3_eratm_hit_report & eratm_entry_tlbinelig_q)
    ex3_emq_ptfault <= (ex3_eratm_hit_report & eratm_entry_ptfault_q)
    ex3_emq_lratmiss <= (ex3_eratm_hit_report & eratm_entry_lratmiss_q)
    ex3_emq_multihit <= (ex3_eratm_hit_report & eratm_entry_tlb_multihit_q)
    ex3_emq_tlb_par <= (ex3_eratm_hit_report & eratm_entry_tlb_par_err_q)
    ex3_emq_lru_par <= (ex3_eratm_hit_report & eratm_entry_lru_par_err_q)
    ex3_tlbmiss <= reduce_or(ex3_emq_tlbmiss)
    ex4_tlbmiss_d <= ex3_tlbmiss
    ex3_tlbinelig <= reduce_or(ex3_emq_tlbinelig)
    ex4_tlbinelig_d <= ex3_tlbinelig
    ex3_ptfault <= reduce_or(ex3_emq_ptfault)
    ex4_ptfault_d <= ex3_ptfault
    ex3_lratmiss <= reduce_or(ex3_emq_lratmiss)
    ex4_lratmiss_d <= ex3_lratmiss
    ex3_tlb_multihit <= reduce_or(ex3_emq_multihit)
    ex4_tlb_multihit_d <= ex3_tlb_multihit
    ex3_tlb_par_err <= reduce_or(ex3_emq_tlb_par)
    ex4_tlb_par_err_d <= ex3_tlb_par_err
    ex3_lru_par_err <= reduce_or(ex3_emq_lru_par)
    ex4_lru_par_err_d <= ex3_lru_par_err
    _ex4_tlb_excp_det_d_100 = (((((ex3_tlbmiss | ex3_tlbinelig) | ex3_ptfault) | ex3_lratmiss) | ex3_tlb_multihit) | ex3_tlb_par_err)
    ex4_tlb_excp_det_d <= (_ex4_tlb_excp_det_d_100 | ex3_lru_par_err)
    _ex4_emq_excp_rpt_d_101 = ((((ex3_emq_tlbmiss | ex3_emq_tlbinelig) | ex3_emq_ptfault) | ex3_emq_lratmiss) | ex3_emq_multihit)
    ex4_emq_excp_rpt_d <= ((_ex4_emq_excp_rpt_d_101 | ex3_emq_tlb_par) | ex3_emq_lru_par)
    ex5_emq_excp_rpt_d <= ex4_emq_excp_rpt_q
    ex6_emq_excp_rpt_d <= ex5_emq_excp_rpt_q
    ex5_tlb_excp_val_d <= ((ex4_valid_q & ex4_tlb_excp_det_q.replicate(1)) & (~cp_flush_q))
    ex6_tlb_excp_val_d <= (ex5_tlb_excp_val_q & (~cp_flush_q))
    ex6_tlb_cplt_val <= (reduce_or((ex6_tlb_excp_val_q & dcc_derat_ex6_cplt)) & (ex6_itag_q == dcc_derat_ex6_cplt_itag))
    ex6_emq_excp_rpt <= (ex6_emq_excp_rpt_q & ex6_tlb_cplt_val.replicate(4))
    _ex3_eratm_full_102 = ((~ex3_oldest_itag) & reduce_and(cat(eratm_entry_inuse_2_2, eratm_entry_inuse_1_1, eratm_entry_inuse_0_0)))
    ex3_eratm_full <= ((reduce_and(eratm_entry_inuse) | (ex3_oldest_itag & eratm_entry_inuse_3_3)) | _ex3_eratm_full_102)
    ex4_gate_miss_d <= (((reduce_or(ex3_eratm_hit_restart) | ex3_eratm_epn_m) | ex3_eratm_full) | reduce_or(ex3_eratm_hit_report))
    ex4_full_restart_d <= ex3_eratm_full
    ex4_epn_hit_restart_d <= (reduce_or(ex3_eratm_epn_hit_restart) | ex3_eratm_epn_m)
    ex4_itag_hit_restart_d <= reduce_or(ex3_eratm_itag_hit_restart)
    ex4_setHold_d <= ((reduce_or(ex3_eratm_hit_setHold) | ex3_eratm_epn_m) | (ex3_eratm_full & (~reduce_or(eratm_entry_clr_hold))))
    ex4_tlbreq_val <= (reduce_or((ex4_miss_q & (~cp_flush_q))) & (~(spr_ccr2_notlb_q | ex4_gate_miss_q)))
    ex5_tlbreq_val_d <= ex4_tlbreq_val
    ex5_tlbreq_val <= (ex5_tlbreq_val_q & (~dcc_derat_ex5_blk_tlb_req))
    ex5_tlbreq_nonspec_d <= ex4_nonspec_val_q
    ex5_thdid_d <= ex4_valid_q
    ex5_emq_d <= eratm_wrt_ptr
    _ex5_tlbreq_ttype_d_103 = mux((ex4_ttype_q[1] == lit(1, width: 1)), lit(2, width: 2), mux((ex4_ttype_q[6] == lit(1, width: 1)), lit(1, width: 2), lit(0, width: 2)))
    ex5_tlbreq_ttype_d <= mux((ex4_ttype_q[0] == lit(1, width: 1)), lit(3, width: 2), _ex5_tlbreq_ttype_d_103)
    ex5_perf_dtlb_d <= ((((ex4_miss_w_tlb | ex4_miss_wo_tlb) & (~ex4_gate_miss_q)).replicate(1) & ex4_valid_q) & (~cp_flush_q))
    ex5_tlbreq_blk <= (ex5_tlbreq_val_q & dcc_derat_ex5_blk_tlb_req)
    ex5_emq_tlbreq_blk <= (ex5_emq_q & ex5_tlbreq_blk.replicate(4))
    ex4_full_restart <= (reduce_or(ex4_miss_q) & (ex4_full_restart_q | ex4_nonspec_val_q))
    ex4_hit_restart <= (ex4_itag_hit_restart_q | (reduce_or(ex4_miss_q) & ex4_epn_hit_restart_q))
    ex4_derat_restart <= ((ex4_full_restart | ex4_hit_restart) & (~(spr_ccr2_notlb_q | ex4_tlb_excp_det_q)))
    ex4_setHold <= (ex4_eratm_val | (ex4_derat_restart & ex4_setHold_q))
    ex4_setHold_tid <= (ex4_valid_q & ex4_setHold.replicate(1))
    eratm_clrHold <= reduce_or(eratm_entry_clr_hold)
    eratm_clrHold_tid <= eratm_clrHold.replicate(1)
    eratm_setHold_tid_ctrl <= cat(ex4_setHold_tid, eratm_clrHold_tid)
    eratm_hold_tid_d <= case_expr(eratm_setHold_tid_ctrl, {
      0 => eratm_hold_tid_q,
      2 => ex4_setHold_tid
    }, default: lit(0, width: 1), width: 1)
    derat_dcc_ex3_itagHit <= reduce_or(ex3_eratm_itag_hit)
    derat_dcc_ex4_restart <= ex4_derat_restart
    derat_dcc_ex4_setHold <= ex4_setHold
    derat_dcc_clr_hold_d <= eratm_clrHold_tid
    derat_dcc_clr_hold <= derat_dcc_clr_hold_q
    derat_dcc_emq_idle <= emq_tid_idle
    ex4_wimge_d <= ((array_cmp_data[27..23] & (~bypass_mux_enab_np1).replicate(5)) | (bypass_attr_np1_10_6 & bypass_mux_enab_np1.replicate(5)))
    derat_dcc_ex4_rpn <= ex4_rpn_q
    derat_dcc_ex4_wimge <= ex4_wimge_q
    derat_dcc_ex4_u <= attr_np2[14..11]
    derat_dcc_ex4_wlc <= attr_np2[18..17]
    derat_dcc_ex4_attr <= attr_np2[5..0]
    derat_dcc_ex4_vf <= (attr_np2[15] & (~reduce_or(ex4_miss_q)))
    lq_xu_ord_write_done_d <= (reduce_or(ex4_valid) & (ex4_ttype_q[11] | ex4_ttype_q[9]))
    lq_xu_ord_read_done_d <= (reduce_or(ex4_valid) & ex4_ttype_q[10])
    lq_xu_ord_write_done <= lq_xu_ord_write_done_q
    lq_xu_ord_read_done <= lq_xu_ord_read_done_q
    lcb_lclk <= lit(0, width: 1)
    lcb_dclk <= lit(0, width: 1)
    pc_cfg_slp_sl_thold_0_b <= (~pc_cfg_slp_sl_thold_0)
    pc_cfg_slp_sl_force <= pc_sg_0
    _siv_0_104 = cat(
      spr_msr_pr_latch_scout, spr_msr_ds_latch_scout, spr_msr_cm_latch_scout,
      spr_ccr2_notlb_latch_scout, xucr4_mmu_mchk_latch_scout, mchk_flash_inv_latch_scout,
      cp_next_val_latch_scout, cp_next_itag_0_cp_next_itag_latch_scout, ex2_byte_rev_latch_scout,
      ex3_byte_rev_latch_scout, ex1_valid_latch_scout, ex1_ttype_latch_scout, ex2_valid_latch_scout,
      ex2_pfetch_val_latch_scout, ex2_itag_latch_scout, ex2_ttype_latch_scout, ex2_ws_latch_scout,
      ex2_rs_is_latch_scout, ex2_ra_entry_latch_scout, ex2_state_latch_scout, ex2_pid_latch_scout,
      ex2_extclass_latch_scout, ex2_tlbsel_latch_scout, ex2_data_in_latch_scout,
      ex3_valid_latch_scout, ex3_pfetch_val_latch_scout, ex3_itag_latch_scout, ex3_ttype_latch_scout,
      ex3_ws_latch_scout, ex3_rs_is_latch_scout, ex3_ra_entry_latch_scout, ex3_state_latch_scout,
      ex3_pid_latch_scout, ex3_extclass_latch_scout, ex3_tlbsel_latch_scout, ex4_valid_latch_scout,
      ex4_pfetch_val_latch_scout, ex4_itag_latch_scout, ex4_ttype_latch_scout, ex4_ws_latch_scout,
      ex4_rs_is_latch_scout, ex4_ra_entry_latch_scout, ex4_state_latch_scout, ex4_pid_latch_scout,
      ex4_lpid_latch_scout, ex4_extclass_latch_scout, ex4_tlbsel_latch_scout, ex5_valid_latch_scout,
      ex5_pfetch_val_latch_scout, ex5_itag_latch_scout, ex5_ttype_latch_scout, ex5_ws_latch_scout,
      ex5_rs_is_latch_scout, ex5_ra_entry_latch_scout, ex5_state_latch_scout, ex5_pid_latch_scout,
      ex5_lpid_latch_scout, ex5_extclass_latch_scout, ex5_tlbsel_latch_scout, ex6_valid_latch_scout,
      ex6_pfetch_val_latch_scout, ex6_itag_latch_scout, ex6_ttype_latch_scout, ex6_ws_latch_scout,
      ex6_rs_is_latch_scout, ex6_ra_entry_latch_scout, ex6_state_latch_scout, ex6_pid_latch_scout,
      ex6_extclass_latch_scout, ex6_tlbsel_latch_scout, ex7_valid_latch_scout,
      ex7_pfetch_val_latch_scout, ex7_ttype_latch_scout, ex7_ws_latch_scout, ex7_rs_is_latch_scout,
      ex7_ra_entry_latch_scout, ex7_state_latch_scout, ex7_pid_latch_scout, ex7_extclass_latch_scout,
      ex7_tlbsel_latch_scout, ex8_valid_latch_scout, ex8_pfetch_val_latch_scout,
      ex8_ttype_latch_scout, ex8_tlbsel_latch_scout, ex5_data_out_latch_scout,
      tlb_req_inprogress_latch_scout, ex3_dsi_latch_scout, ex3_noop_touch_latch_scout,
      ex4_miss_latch_scout, ex4_dsi_latch_scout, ex4_noop_touch_latch_scout, ex4_multihit_latch_scout,
      ex4_multihit_b_pt_latch_scout, ex4_first_hit_entry_pt_latch_scout, ex4_parerr_latch_scout,
      ex4_attr_latch_scout, ex4_hit_latch_scout, ex4_cam_hit_latch_scout, ex3_debug_latch_scout,
      ex4_debug_latch_scout, rw_entry_latch_scout, rw_entry_val_latch_scout, rw_entry_le_latch_scout,
      cam_entry_le_latch_scout, spare_a_latch_scout
    )
    siv_0 <= cat(_siv_0_104, ac_func_scan_in[1])
    func_si_cam_int <= spr_msr_hv_latch_scout
    _siv_1_105 = cat(
      ex3_comp_addr_latch_scout[28..0], ex4_rpn_latch_scout, ex4_wimge_latch_scout,
      ex4_cam_cmp_data_latch_scout, ex4_array_cmp_data_latch_scout, ex4_rd_cam_data_latch_scout,
      ex4_rd_array_data_latch_scout, ex5_parerr_latch_scout, ex5_fir_parerr_latch_scout,
      ex5_fir_multihit_latch_scout, ex5_deen_latch_scout, ex5_hit_latch_scout, ex6_deen_latch_scout,
      ex6_hit_latch_scout, ex7_deen_latch_scout, ex7_hit_latch_scout, barrier_done_latch_scout,
      mmucr1_latch_scout, rpn_holdreg_0_rpn_holdreg_latch_scout, entry_valid_latch_scout,
      entry_match_latch_scout, watermark_latch_scout, mmucr1_b0_cpy_latch_scout,
      lru_rmt_vec_latch_scout, eptr_latch_scout, lru_latch_scout, lru_update_event_latch_scout,
      lru_debug_latch_scout, snoop_val_latch_scout, snoop_attr_latch_scout, snoop_addr_latch_scout,
      ex3_epn_latch_scout, ex4_epn_latch_scout, ex5_epn_latch_scout, por_seq_latch_scout,
      pc_xu_init_reset_latch_scout, tlb_rel_val_latch_scout, tlb_rel_data_latch_scout,
      tlb_rel_emq_latch_scout, eplc_wr_latch_scout, epsc_wr_latch_scout,
      ccr2_frat_paranoia_latch_scout, clkg_ctl_override_latch_scout, ex1_stg_act_latch_scout,
      ex2_stg_act_latch_scout, ex3_stg_act_latch_scout, ex4_stg_act_latch_scout,
      ex5_stg_act_latch_scout, ex6_stg_act_latch_scout, tlb_rel_act_latch_scout,
      snoopp_act_latch_scout, an_ac_grffence_en_dc_latch_scout, spare_b_latch_scout,
      csync_val_latch_scout, isync_val_latch_scout, rel_val_latch_scout, rel_hit_latch_scout,
      rel_data_latch_scout, rel_emq_latch_scout, rel_int_upd_val_latch_scout, epsc_wr_val_latch_scout,
      eplc_wr_val_latch_scout, rv1_binv_val_latch_scout, snoopp_val_latch_scout,
      snoopp_attr_latch_scout, snoopp_vpn_latch_scout, ttype_val_latch_scout, ttype_latch_scout,
      ws_latch_scout, ra_entry_latch_scout, rs_data_latch_scout, eratre_hole_latch_scout,
      eratwe_hole_latch_scout, rv1_csync_val_latch_scout, ex0_csync_val_latch_scout,
      rv1_isync_val_latch_scout, ex0_isync_val_latch_scout, rv1_rel_val_latch_scout,
      ex0_rel_val_latch_scout, ex1_rel_val_latch_scout, rv1_epsc_wr_val_latch_scout,
      ex0_epsc_wr_val_latch_scout, rv1_eplc_wr_val_latch_scout, ex0_eplc_wr_val_latch_scout,
      ex0_binv_val_latch_scout, ex1_binv_val_latch_scout, rv1_snoop_val_latch_scout,
      ex0_snoop_val_latch_scout, ex1_snoop_val_latch_scout, rv1_ttype_val_latch_scout,
      ex0_ttype_val_latch_scout, rv1_ttype_latch_scout, ex0_ttype_latch_scout,
      ex1_ttype03_latch_scout, ex1_ttype67_latch_scout, ex1_valid_op_latch_scout,
      ex2_valid_op_latch_scout, ex3_valid_op_latch_scout, ex4_valid_op_latch_scout,
      ex5_valid_op_latch_scout, ex6_valid_op_latch_scout, ex7_valid_op_latch_scout,
      ex8_valid_op_latch_scout, lq_xu_ord_write_done_latch_scout, lq_xu_ord_read_done_latch_scout,
      xu_lq_act_latch_scout, xu_lq_val_latch_scout, xu_lq_is_eratre_latch_scout,
      xu_lq_is_eratwe_latch_scout, xu_lq_is_eratsx_latch_scout, xu_lq_is_eratilx_latch_scout,
      xu_lq_ws_latch_scout, xu_lq_ra_entry_latch_scout, xu_lq_rs_data_latch_scout,
      cp_flush_latch_scout, ex4_oldest_itag_latch_scout, ex4_nonspec_val_latch_scout,
      ex4_tlbmiss_latch_scout, ex4_tlbinelig_latch_scout, ex4_ptfault_latch_scout,
      ex4_lratmiss_latch_scout, ex4_tlb_multihit_latch_scout, ex4_tlb_par_err_latch_scout,
      ex4_lru_par_err_latch_scout, ex4_tlb_excp_det_latch_scout, ex3_eratm_itag_hit_latch_scout,
      ex4_emq_excp_rpt_latch_scout, ex5_emq_excp_rpt_latch_scout, ex6_emq_excp_rpt_latch_scout,
      ex5_tlb_excp_val_latch_scout, ex6_tlb_excp_val_latch_scout, ex4_gate_miss_latch_scout,
      ex4_full_restart_latch_scout, ex4_itag_hit_restart_latch_scout, ex4_epn_hit_restart_latch_scout,
      ex4_setHold_latch_scout, ex5_tlbreq_val_latch_scout, ex5_tlbreq_nonspec_latch_scout,
      ex5_thdid_latch_scout, ex5_emq_latch_scout, ex5_tlbreq_ttype_latch_scout,
      ex5_perf_dtlb_latch_scout, derat_dcc_clr_hold_latch_scout,
      eratm_entry_state_0_eratm_entry_state_latch_scout,
      eratm_entry_state_1_eratm_entry_state_latch_scout,
      eratm_entry_state_2_eratm_entry_state_latch_scout,
      eratm_entry_state_3_eratm_entry_state_latch_scout,
      eratm_entry_itag_0_eratm_entry_itag_latch_scout,
      eratm_entry_itag_1_eratm_entry_itag_latch_scout,
      eratm_entry_itag_2_eratm_entry_itag_latch_scout,
      eratm_entry_itag_3_eratm_entry_itag_latch_scout, eratm_entry_tid_0_eratm_entry_tid_latch_scout,
      eratm_entry_tid_1_eratm_entry_tid_latch_scout, eratm_entry_tid_2_eratm_entry_tid_latch_scout,
      eratm_entry_tid_3_eratm_entry_tid_latch_scout, eratm_entry_epn_0_eratm_entry_epn_latch_scout,
      eratm_entry_epn_1_eratm_entry_epn_latch_scout, eratm_entry_epn_2_eratm_entry_epn_latch_scout,
      eratm_entry_epn_3_eratm_entry_epn_latch_scout, eratm_entry_nonspec_val_latch_scout,
      eratm_entry_mkill_latch_scout, eratm_hold_tid_latch_scout, mm_int_rpt_itag_latch_scout,
      mm_int_rpt_tlbmiss_latch_scout, mm_int_rpt_tlbinelig_latch_scout,
      mm_int_rpt_ptfault_latch_scout, mm_int_rpt_lratmiss_latch_scout,
      mm_int_rpt_tlb_multihit_latch_scout, mm_int_rpt_tlb_par_err_latch_scout,
      mm_int_rpt_lru_par_err_latch_scout, eratm_entry_tlbmiss_latch_scout,
      eratm_entry_tlbinelig_latch_scout, eratm_entry_ptfault_latch_scout,
      eratm_entry_lratmiss_latch_scout, eratm_entry_tlb_multihit_latch_scout,
      eratm_entry_tlb_par_err_latch_scout, eratm_entry_lru_par_err_latch_scout
    )
    siv_1 <= cat(_siv_1_105, ac_func_scan_in[0])
    _bsiv_106 = cat(
      bcfg_epn_0to15_latch_scan_out[14..0], bcfg_epn_16to31_latch_scan_out,
      bcfg_epn_32to47_latch_scan_out, bcfg_epn_48to51_latch_scan_out, bcfg_rpn_22to31_latch_scan_out,
      bcfg_rpn_32to47_latch_scan_out, bcfg_rpn_48to51_latch_scan_out, bcfg_attr_latch_scan_out,
      bcfg_rpn2_32to47_latch_scan_out, bcfg_rpn2_48to51_latch_scan_out, bcfg_spare_latch_scan_out
    )
    bsiv <= cat(_bsiv_106, ac_ccfg_scan_in)
    ac_ccfg_scan_out <= bcfg_epn_0to15_latch_scan_out[15]
    derat_cam_lcb_mpw1_dc_b <= cam_mpw1_dc_b[4..1]
    derat_cam_lcb_delay_lclkr_dc <= cam_delay_lclkr_dc[4..1]
    spr_msr_hv_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_msr_hv_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_msr_hv_latch_scin <= spr_msr_pr_latch_scout
    spr_msr_pr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_msr_pr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_msr_pr_latch_scin <= spr_msr_ds_latch_scout
    spr_msr_ds_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_msr_ds_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_msr_ds_latch_scin <= spr_msr_cm_latch_scout
    spr_msr_cm_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_msr_cm_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_msr_cm_latch_scin <= spr_ccr2_notlb_latch_scout
    spr_ccr2_notlb_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spr_ccr2_notlb_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spr_ccr2_notlb_latch_scin <= xucr4_mmu_mchk_latch_scout
    mchk_flash_inv_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mchk_flash_inv_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mchk_flash_inv_latch_scin <= cat(mchk_flash_inv_latch_scout[2..0], cp_next_val_latch_scout)
    xucr4_mmu_mchk_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xucr4_mmu_mchk_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xucr4_mmu_mchk_latch_scin <= mchk_flash_inv_latch_scout[3]
    cp_next_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cp_next_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cp_next_val_latch_scin <= cp_next_itag_0_cp_next_itag_latch_scout[6]
    cp_next_itag_0_cp_next_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cp_next_itag_0_cp_next_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cp_next_itag_0_cp_next_itag_latch_scin <= cat(cp_next_itag_0_cp_next_itag_latch_scout[5..0], ex2_byte_rev_latch_scout)
    cp_next_itag_q <= cp_next_itag_0_cp_next_itag_latch_dout
    rpn_holdreg_0_rpn_holdreg_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rpn_holdreg_0_rpn_holdreg_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rpn_holdreg_0_rpn_holdreg_latch_scin <= cat(rpn_holdreg_0_rpn_holdreg_latch_scout[62..0], entry_valid_latch_scout[31])
    rpn_holdreg_q <= rpn_holdreg_0_rpn_holdreg_latch_dout
    ex2_byte_rev_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_byte_rev_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_byte_rev_latch_scin <= ex3_byte_rev_latch_scout
    ex3_byte_rev_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_byte_rev_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_byte_rev_latch_scin <= ex1_valid_latch_scout
    ex1_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_valid_latch_scin <= ex1_ttype_latch_scout[1]
    ex1_valid_q <= ex1_valid_latch_dout
    ex1_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_ttype_latch_scin <= cat(ex1_ttype_latch_scout[0], ex2_valid_latch_scout)
    ex2_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_valid_latch_scin <= ex2_pfetch_val_latch_scout
    ex2_valid_q <= ex2_valid_latch_dout
    ex2_pfetch_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_pfetch_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_pfetch_val_latch_scin <= ex2_itag_latch_scout[6]
    ex2_pfetch_val_q <= ex2_pfetch_val_latch_dout
    ex2_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_itag_latch_scin <= cat(ex2_itag_latch_scout[5..0], ex2_ttype_latch_scout[11])
    ex2_itag_q <= ex2_itag_latch_dout
    ex2_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_ttype_latch_scin <= cat(ex2_ttype_latch_scout[10..0], ex2_ws_latch_scout[1])
    ex2_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_ws_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_ws_latch_scin <= cat(ex2_ws_latch_scout[0], ex2_rs_is_latch_scout[8])
    ex2_ws_q <= ex2_ws_latch_dout
    ex2_rs_is_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_rs_is_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_rs_is_latch_scin <= cat(ex2_rs_is_latch_scout[7..0], ex2_ra_entry_latch_scout[4])
    ex2_rs_is_q <= ex2_rs_is_latch_dout
    ex2_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_ra_entry_latch_scin <= cat(ex2_ra_entry_latch_scout[3..0], ex2_state_latch_scout[3])
    ex2_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_state_latch_scin <= cat(ex2_state_latch_scout[2..0], ex2_pid_latch_scout[13])
    ex2_state_q <= ex2_state_latch_dout
    ex2_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_pid_latch_scin <= cat(ex2_pid_latch_scout[12..0], ex2_extclass_latch_scout[1])
    ex2_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_extclass_latch_scin <= cat(ex2_extclass_latch_scout[0], ex2_tlbsel_latch_scout[1])
    ex2_extclass_q <= ex2_extclass_latch_dout
    ex2_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_tlbsel_latch_scin <= cat(ex2_tlbsel_latch_scout[0], ex2_data_in_latch_scout[63])
    ex2_tlbsel_q <= ex2_tlbsel_latch_dout
    ex2_data_in_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_data_in_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_data_in_latch_scin <= cat(ex2_data_in_latch_scout[62..0], ex3_valid_latch_scout)
    ex2_data_in_q <= ex2_data_in_latch_dout
    ex3_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_valid_latch_scin <= ex3_pfetch_val_latch_scout
    ex3_valid_q <= ex3_valid_latch_dout
    ex3_pfetch_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_pfetch_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_pfetch_val_latch_scin <= ex3_itag_latch_scout[6]
    ex3_pfetch_val_q <= ex3_pfetch_val_latch_dout
    ex3_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_itag_latch_scin <= cat(ex3_itag_latch_scout[5..0], ex3_ttype_latch_scout[11])
    ex3_itag_q <= ex3_itag_latch_dout
    ex3_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_ttype_latch_scin <= cat(ex3_ttype_latch_scout[10..0], ex3_ws_latch_scout[1])
    ex3_ttype_q <= ex3_ttype_latch_dout
    ex3_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_ws_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_ws_latch_scin <= cat(ex3_ws_latch_scout[0], ex3_rs_is_latch_scout[8])
    ex3_ws_q <= ex3_ws_latch_dout
    ex3_rs_is_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_rs_is_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_rs_is_latch_scin <= cat(ex3_rs_is_latch_scout[7..0], ex3_ra_entry_latch_scout[4])
    ex3_rs_is_q <= ex3_rs_is_latch_dout
    ex3_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_ra_entry_latch_scin <= cat(ex3_ra_entry_latch_scout[3..0], ex3_state_latch_scout[3])
    ex3_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_state_latch_scin <= cat(ex3_state_latch_scout[2..0], ex3_pid_latch_scout[13])
    ex3_state_q <= ex3_state_latch_dout
    ex3_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_pid_latch_scin <= cat(ex3_pid_latch_scout[12..0], ex3_extclass_latch_scout[1])
    ex3_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_extclass_latch_scin <= cat(ex3_extclass_latch_scout[0], ex3_tlbsel_latch_scout[1])
    ex3_extclass_q <= ex3_extclass_latch_dout
    ex3_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_tlbsel_latch_scin <= cat(ex3_tlbsel_latch_scout[0], ex4_valid_latch_scout)
    ex3_tlbsel_q <= ex3_tlbsel_latch_dout
    ex4_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_valid_latch_scin <= ex4_pfetch_val_latch_scout
    ex4_valid_q <= ex4_valid_latch_dout
    ex4_pfetch_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_pfetch_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_pfetch_val_latch_scin <= ex4_itag_latch_scout[6]
    ex4_pfetch_val_q <= ex4_pfetch_val_latch_dout
    ex4_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_itag_latch_scin <= cat(ex4_itag_latch_scout[5..0], ex4_ttype_latch_scout[11])
    ex4_itag_q <= ex4_itag_latch_dout
    ex4_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_ttype_latch_scin <= cat(ex4_ttype_latch_scout[10..0], ex4_ws_latch_scout[1])
    ex4_ttype_q <= ex4_ttype_latch_dout
    ex4_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_ws_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_ws_latch_scin <= cat(ex4_ws_latch_scout[0], ex4_rs_is_latch_scout[8])
    ex4_ws_q <= ex4_ws_latch_dout
    ex4_rs_is_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_rs_is_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_rs_is_latch_scin <= cat(ex4_rs_is_latch_scout[7..0], ex4_ra_entry_latch_scout[4])
    ex4_rs_is_q <= ex4_rs_is_latch_dout
    ex4_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_ra_entry_latch_scin <= cat(ex4_ra_entry_latch_scout[3..0], ex4_state_latch_scout[3])
    ex4_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_state_latch_scin <= cat(ex4_state_latch_scout[2..0], ex4_pid_latch_scout[13])
    ex4_state_q <= ex4_state_latch_dout
    ex4_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_pid_latch_scin <= cat(ex4_pid_latch_scout[12..0], ex4_lpid_latch_scout[7])
    ex4_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_lpid_latch_scin <= cat(ex4_lpid_latch_scout[6..0], ex4_extclass_latch_scout[1])
    ex4_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_extclass_latch_scin <= cat(ex4_extclass_latch_scout[0], ex4_tlbsel_latch_scout[1])
    ex4_extclass_q <= ex4_extclass_latch_dout
    ex4_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_tlbsel_latch_scin <= cat(ex4_tlbsel_latch_scout[0], ex5_valid_latch_scout)
    ex4_tlbsel_q <= ex4_tlbsel_latch_dout
    ex5_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_valid_latch_scin <= ex5_pfetch_val_latch_scout
    ex5_valid_q <= ex5_valid_latch_dout
    ex5_pfetch_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_pfetch_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_pfetch_val_latch_scin <= ex5_itag_latch_scout[6]
    ex5_pfetch_val_q <= ex5_pfetch_val_latch_dout
    ex5_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_itag_latch_scin <= cat(ex5_itag_latch_scout[5..0], ex5_ttype_latch_scout[11])
    ex5_itag_q <= ex5_itag_latch_dout
    ex5_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_ttype_latch_scin <= cat(ex5_ttype_latch_scout[10..0], ex5_ws_latch_scout[1])
    ex5_ttype_q <= ex5_ttype_latch_dout
    ex5_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_ws_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_ws_latch_scin <= cat(ex5_ws_latch_scout[0], ex5_rs_is_latch_scout[8])
    ex5_ws_q <= ex5_ws_latch_dout
    ex5_rs_is_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_rs_is_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_rs_is_latch_scin <= cat(ex5_rs_is_latch_scout[7..0], ex5_ra_entry_latch_scout[4])
    ex5_rs_is_q <= ex5_rs_is_latch_dout
    ex5_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_ra_entry_latch_scin <= cat(ex5_ra_entry_latch_scout[3..0], ex5_state_latch_scout[3])
    ex5_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_state_latch_scin <= cat(ex5_state_latch_scout[2..0], ex5_pid_latch_scout[13])
    ex5_state_q <= ex5_state_latch_dout
    ex5_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_pid_latch_scin <= cat(ex5_pid_latch_scout[12..0], ex5_lpid_latch_scout[7])
    ex5_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_lpid_latch_scin <= cat(ex5_lpid_latch_scout[6..0], ex5_extclass_latch_scout[1])
    ex5_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_extclass_latch_scin <= cat(ex5_extclass_latch_scout[0], ex5_tlbsel_latch_scout[1])
    ex5_extclass_q <= ex5_extclass_latch_dout
    ex5_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_tlbsel_latch_scin <= cat(ex5_tlbsel_latch_scout[0], ex6_valid_latch_scout)
    ex5_tlbsel_q <= ex5_tlbsel_latch_dout
    ex6_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_valid_latch_scin <= ex6_pfetch_val_latch_scout
    ex6_valid_q <= ex6_valid_latch_dout
    ex6_pfetch_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_pfetch_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_pfetch_val_latch_scin <= ex6_itag_latch_scout[6]
    ex6_pfetch_val_q <= ex6_pfetch_val_latch_dout
    ex6_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_itag_latch_scin <= cat(ex6_itag_latch_scout[5..0], ex6_ttype_latch_scout[11])
    ex6_itag_q <= ex6_itag_latch_dout
    ex6_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_ttype_latch_scin <= cat(ex6_ttype_latch_scout[10..0], ex6_ws_latch_scout[1])
    ex6_ttype_q <= ex6_ttype_latch_dout
    ex6_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_ws_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_ws_latch_scin <= cat(ex6_ws_latch_scout[0], ex6_rs_is_latch_scout[8])
    ex6_ws_q <= ex6_ws_latch_dout
    ex6_rs_is_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_rs_is_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_rs_is_latch_scin <= cat(ex6_rs_is_latch_scout[7..0], ex6_ra_entry_latch_scout[4])
    ex6_rs_is_q <= ex6_rs_is_latch_dout
    ex6_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_ra_entry_latch_scin <= cat(ex6_ra_entry_latch_scout[3..0], ex6_state_latch_scout[3])
    ex6_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_state_latch_scin <= cat(ex6_state_latch_scout[2..0], ex6_pid_latch_scout[13])
    ex6_state_q <= ex6_state_latch_dout
    ex6_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_pid_latch_scin <= cat(ex6_pid_latch_scout[12..0], ex6_extclass_latch_scout[1])
    ex6_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_extclass_latch_scin <= cat(ex6_extclass_latch_scout[0], ex6_tlbsel_latch_scout[1])
    ex6_extclass_q <= ex6_extclass_latch_dout
    ex6_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_tlbsel_latch_scin <= cat(ex6_tlbsel_latch_scout[0], ex7_valid_latch_scout)
    ex6_tlbsel_q <= ex6_tlbsel_latch_dout
    ex7_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_valid_latch_scin <= ex7_pfetch_val_latch_scout
    ex7_valid_q <= ex7_valid_latch_dout
    ex7_pfetch_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_pfetch_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_pfetch_val_latch_scin <= ex7_ttype_latch_scout[11]
    ex7_pfetch_val_q <= ex7_pfetch_val_latch_dout
    ex7_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_ttype_latch_scin <= cat(ex7_ttype_latch_scout[10..0], ex7_ws_latch_scout[1])
    ex7_ttype_q <= ex7_ttype_latch_dout
    ex7_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_ws_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_ws_latch_scin <= cat(ex7_ws_latch_scout[0], ex7_rs_is_latch_scout[8])
    ex7_ws_q <= ex7_ws_latch_dout
    ex7_rs_is_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_rs_is_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_rs_is_latch_scin <= cat(ex7_rs_is_latch_scout[7..0], ex7_ra_entry_latch_scout[4])
    ex7_rs_is_q <= ex7_rs_is_latch_dout
    ex7_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_ra_entry_latch_scin <= cat(ex7_ra_entry_latch_scout[3..0], ex7_state_latch_scout[3])
    ex7_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_state_latch_scin <= cat(ex7_state_latch_scout[2..0], ex7_pid_latch_scout[13])
    ex7_state_q <= ex7_state_latch_dout
    ex7_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_pid_latch_scin <= cat(ex7_pid_latch_scout[12..0], ex7_extclass_latch_scout[1])
    ex7_extclass_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_extclass_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_extclass_latch_scin <= cat(ex7_extclass_latch_scout[0], ex7_tlbsel_latch_scout[1])
    ex7_extclass_q <= ex7_extclass_latch_dout
    ex7_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_tlbsel_latch_scin <= cat(ex7_tlbsel_latch_scout[0], ex8_valid_latch_scout)
    ex7_tlbsel_q <= ex7_tlbsel_latch_dout
    ex8_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex8_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex8_valid_latch_scin <= ex8_pfetch_val_latch_scout
    ex8_valid_q <= ex8_valid_latch_dout
    ex8_pfetch_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex8_pfetch_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex8_pfetch_val_latch_scin <= ex8_ttype_latch_scout[11]
    ex8_pfetch_val_q <= ex8_pfetch_val_latch_dout
    ex8_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex8_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex8_ttype_latch_scin <= cat(ex8_ttype_latch_scout[10..0], ex8_tlbsel_latch_scout[1])
    ex8_ttype_q <= ex8_ttype_latch_dout
    ex8_tlbsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex8_tlbsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex8_tlbsel_latch_scin <= cat(ex8_tlbsel_latch_scout[0], ex5_data_out_latch_scout[63])
    ex8_tlbsel_q <= ex8_tlbsel_latch_dout
    ex5_data_out_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_data_out_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_data_out_latch_scin <= cat(ex5_data_out_latch_scout[62..0], tlb_req_inprogress_latch_scout)
    ex5_data_out_q <= ex5_data_out_latch_dout
    tlb_req_inprogress_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_req_inprogress_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_req_inprogress_latch_scin <= ex3_dsi_latch_scout[9]
    ex3_dsi_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_dsi_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_dsi_latch_scin <= cat(ex3_dsi_latch_scout[8..0], ex3_noop_touch_latch_scout[9])
    ex3_noop_touch_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_noop_touch_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_noop_touch_latch_scin <= cat(ex3_noop_touch_latch_scout[8..0], ex4_miss_latch_scout)
    ex4_miss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_miss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_miss_latch_scin <= ex4_dsi_latch_scout[9]
    ex4_miss_q <= ex4_miss_latch_dout
    ex4_dsi_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_dsi_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_dsi_latch_scin <= cat(ex4_dsi_latch_scout[8..0], ex4_noop_touch_latch_scout[9])
    ex4_noop_touch_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_noop_touch_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_noop_touch_latch_scin <= cat(ex4_noop_touch_latch_scout[8..0], ex4_multihit_latch_scout)
    ex4_multihit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_multihit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_multihit_latch_scin <= ex4_multihit_b_pt_latch_scout[31]
    ex4_multihit_q <= ex4_multihit_latch_dout
    ex4_multihit_b_pt_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_multihit_b_pt_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_multihit_b_pt_latch_scin <= cat(ex4_multihit_b_pt_latch_scout[30..0], ex4_first_hit_entry_pt_latch_scout[30])
    ex4_first_hit_entry_pt_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_first_hit_entry_pt_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_first_hit_entry_pt_latch_scin <= cat(ex4_first_hit_entry_pt_latch_scout[29..0], ex4_parerr_latch_scout[2])
    ex4_parerr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_parerr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_parerr_latch_scin <= cat(ex4_parerr_latch_scout[1..0], ex4_attr_latch_scout[5])
    ex4_attr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_attr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_attr_latch_scin <= cat(ex4_attr_latch_scout[4..0], ex4_hit_latch_scout)
    ex4_attr_q <= ex4_attr_latch_dout
    ex4_cam_hit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_cam_hit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_cam_hit_latch_scin <= ex3_debug_latch_scout[10]
    ex4_hit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_hit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_hit_latch_scin <= ex4_cam_hit_latch_scout
    ex3_debug_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_debug_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_debug_latch_scin <= cat(ex3_debug_latch_scout[9..0], ex4_debug_latch_scout[16])
    ex4_debug_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_debug_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_debug_latch_scin <= cat(ex4_debug_latch_scout[15..0], rw_entry_latch_scout[4])
    rw_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rw_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rw_entry_latch_scin <= cat(rw_entry_latch_scout[3..0], rw_entry_val_latch_scout)
    rw_entry_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rw_entry_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rw_entry_val_latch_scin <= rw_entry_le_latch_scout
    rw_entry_le_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rw_entry_le_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rw_entry_le_latch_scin <= cam_entry_le_latch_scout[31]
    cam_entry_le_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cam_entry_le_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cam_entry_le_latch_scin <= cat(cam_entry_le_latch_scout[30..0], spare_a_latch_scout[15])
    ex3_comp_addr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_comp_addr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_comp_addr_latch_scin <= cat(ex3_comp_addr_latch_scout[28..0], ex4_rpn_latch_scout[29])
    ex4_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_rpn_latch_scin <= cat(ex4_rpn_latch_scout[28..0], ex4_wimge_latch_scout[4])
    ex4_wimge_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_wimge_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_wimge_latch_scin <= cat(ex4_wimge_latch_scout[3..0], ex4_cam_cmp_data_latch_scout[83])
    ex4_cam_cmp_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_cam_cmp_data_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_cam_cmp_data_latch_scin <= cat(ex4_cam_cmp_data_latch_scout[82..0], ex4_array_cmp_data_latch_scout[67])
    ex4_array_cmp_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_array_cmp_data_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_array_cmp_data_latch_scin <= cat(ex4_array_cmp_data_latch_scout[66..0], ex4_rd_cam_data_latch_scout[83])
    ex4_rd_array_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_rd_array_data_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_rd_array_data_latch_scin <= cat(ex4_rd_array_data_latch_scout[66..0], ex5_parerr_latch_scout[5])
    ex4_rd_array_data_q <= ex4_rd_array_data_latch_dout
    ex4_rd_cam_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_rd_cam_data_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_rd_cam_data_latch_scin <= cat(ex4_rd_cam_data_latch_scout[82..0], ex4_rd_array_data_latch_scout[67])
    ex4_rd_cam_data_q <= ex4_rd_cam_data_latch_dout
    ex5_parerr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_parerr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_parerr_latch_scin <= cat(ex5_parerr_latch_scout[4..0], ex5_fir_parerr_latch_scout[3])
    ex5_fir_parerr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_fir_parerr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_fir_parerr_latch_scin <= cat(ex5_fir_parerr_latch_scout[2..0], ex5_fir_multihit_latch_scout)
    ex5_fir_multihit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_fir_multihit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_fir_multihit_latch_scin <= ex5_deen_latch_scout[5]
    ex5_fir_multihit_q <= ex5_fir_multihit_latch_dout
    ex5_deen_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_deen_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_deen_latch_scin <= cat(ex5_deen_latch_scout[4..0], ex5_hit_latch_scout)
    ex5_deen_q <= ex5_deen_latch_dout
    ex5_hit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_hit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_hit_latch_scin <= ex6_deen_latch_scout[5]
    ex6_deen_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_deen_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_deen_latch_scin <= cat(ex6_deen_latch_scout[4..0], ex6_hit_latch_scout)
    ex6_deen_q <= ex6_deen_latch_dout
    ex6_hit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_hit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_hit_latch_scin <= ex7_deen_latch_scout[5]
    ex7_deen_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_deen_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_deen_latch_scin <= cat(ex7_deen_latch_scout[4..0], ex7_hit_latch_scout)
    ex7_deen_q <= ex7_deen_latch_dout
    ex7_hit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_hit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_hit_latch_scin <= barrier_done_latch_scout
    barrier_done_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    barrier_done_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    barrier_done_latch_scin <= mmucr1_latch_scout[9]
    barrier_done_q <= barrier_done_latch_dout
    mmucr1_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr1_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr1_latch_scin <= cat(mmucr1_latch_scout[8..0], rpn_holdreg_0_rpn_holdreg_latch_scout[63])
    entry_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    entry_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    entry_valid_latch_scin <= cat(entry_valid_latch_scout[30..0], entry_match_latch_scout[31])
    entry_match_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    entry_match_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    entry_match_latch_scin <= cat(entry_match_latch_scout[30..0], watermark_latch_scout[4])
    watermark_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    watermark_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    watermark_latch_scin <= cat(watermark_latch_scout[3..0], mmucr1_b0_cpy_latch_scout)
    watermark_q <= watermark_latch_dout
    mmucr1_b0_cpy_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mmucr1_b0_cpy_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mmucr1_b0_cpy_latch_scin <= lru_rmt_vec_latch_scout[31]
    lru_rmt_vec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_rmt_vec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_rmt_vec_latch_scin <= cat(lru_rmt_vec_latch_scout[30..0], eptr_latch_scout[4])
    eptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eptr_latch_scin <= cat(eptr_latch_scout[3..0], lru_latch_scout[30])
    eptr_q <= eptr_latch_dout
    lru_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_latch_scin <= cat(lru_latch_scout[29..0], lru_update_event_latch_scout[9])
    lru_q <= lru_latch_dout
    lru_update_event_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_update_event_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_update_event_latch_scin <= cat(lru_update_event_latch_scout[8..0], lru_debug_latch_scout[40])
    lru_debug_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lru_debug_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lru_debug_latch_scin <= cat(lru_debug_latch_scout[39..0], snoop_val_latch_scout[2])
    snoop_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_val_latch_scin <= cat(snoop_val_latch_scout[1..0], snoop_attr_latch_scout[25])
    snoop_attr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_attr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_attr_latch_scin <= cat(snoop_attr_latch_scout[24..0], snoop_addr_latch_scout[51])
    snoop_addr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoop_addr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoop_addr_latch_scin <= cat(snoop_addr_latch_scout[50..0], ex3_epn_latch_scout[51])
    snoop_addr_q <= snoop_addr_latch_dout
    ex3_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_epn_latch_scin <= cat(ex3_epn_latch_scout[50..0], ex4_epn_latch_scout[51])
    ex4_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_epn_latch_scin <= cat(ex4_epn_latch_scout[50..0], ex5_epn_latch_scout[51])
    ex5_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_epn_latch_scin <= cat(ex5_epn_latch_scout[50..0], por_seq_latch_scout[2])
    por_seq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    por_seq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    por_seq_latch_scin <= cat(por_seq_latch_scout[1..0], pc_xu_init_reset_latch_scout)
    por_seq_q <= por_seq_latch_dout
    pc_xu_init_reset_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    pc_xu_init_reset_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    pc_xu_init_reset_latch_scin <= tlb_rel_val_latch_scout[4]
    tlb_rel_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_rel_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_rel_val_latch_scin <= cat(tlb_rel_val_latch_scout[3..0], tlb_rel_data_latch_scout[131])
    tlb_rel_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_rel_data_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_rel_data_latch_scin <= cat(tlb_rel_data_latch_scout[130..0], tlb_rel_emq_latch_scout[3])
    tlb_rel_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_rel_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_rel_emq_latch_scin <= cat(tlb_rel_emq_latch_scout[2..0], eplc_wr_latch_scout[2])
    eplc_wr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eplc_wr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eplc_wr_latch_scin <= cat(eplc_wr_latch_scout[1..0], epsc_wr_latch_scout[2])
    epsc_wr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    epsc_wr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    epsc_wr_latch_scin <= cat(epsc_wr_latch_scout[1..0], ccr2_frat_paranoia_latch_scout[11])
    ccr2_frat_paranoia_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ccr2_frat_paranoia_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ccr2_frat_paranoia_latch_scin <= cat(ccr2_frat_paranoia_latch_scout[10..0], clkg_ctl_override_latch_scout)
    clkg_ctl_override_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    clkg_ctl_override_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    clkg_ctl_override_latch_scin <= ex1_stg_act_latch_scout
    ex1_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_stg_act_latch_scin <= ex2_stg_act_latch_scout
    ex2_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_stg_act_latch_scin <= ex3_stg_act_latch_scout
    ex3_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_stg_act_latch_scin <= ex4_stg_act_latch_scout
    ex4_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_stg_act_latch_scin <= ex5_stg_act_latch_scout
    ex5_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_stg_act_latch_scin <= ex6_stg_act_latch_scout
    ex6_stg_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_stg_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_stg_act_latch_scin <= tlb_rel_act_latch_scout
    tlb_rel_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_rel_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_rel_act_latch_scin <= snoopp_act_latch_scout
    snoopp_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoopp_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoopp_act_latch_scin <= an_ac_grffence_en_dc_latch_scout
    an_ac_grffence_en_dc_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    an_ac_grffence_en_dc_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    an_ac_grffence_en_dc_latch_scin <= spare_b_latch_scout[15]
    spare_a_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_a_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_a_latch_scin <= cat(spare_a_latch_scout[14..0], ac_func_scan_in[1])
    spare_b_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_b_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_b_latch_scin <= cat(spare_b_latch_scout[14..0], csync_val_latch_scout[1])
    csync_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    csync_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    csync_val_latch_scin <= cat(csync_val_latch_scout[0], isync_val_latch_scout[1])
    isync_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    isync_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    isync_val_latch_scin <= cat(isync_val_latch_scout[0], rel_val_latch_scout[3])
    rel_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rel_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rel_val_latch_scin <= cat(rel_val_latch_scout[2..0], rel_hit_latch_scout)
    rel_hit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rel_hit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rel_hit_latch_scin <= rel_data_latch_scout[131]
    rel_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rel_data_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rel_data_latch_scin <= cat(rel_data_latch_scout[130..0], rel_emq_latch_scout[3])
    rel_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rel_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rel_emq_latch_scin <= cat(rel_emq_latch_scout[2..0], rel_int_upd_val_latch_scout[3])
    rel_int_upd_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rel_int_upd_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rel_int_upd_val_latch_scin <= cat(rel_int_upd_val_latch_scout[2..0], epsc_wr_val_latch_scout)
    epsc_wr_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    epsc_wr_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    epsc_wr_val_latch_scin <= eplc_wr_val_latch_scout
    eplc_wr_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eplc_wr_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eplc_wr_val_latch_scin <= rv1_binv_val_latch_scout
    rv1_binv_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rv1_binv_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rv1_binv_val_latch_scin <= snoopp_val_latch_scout
    snoopp_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoopp_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoopp_val_latch_scin <= snoopp_attr_latch_scout[25]
    snoopp_attr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoopp_attr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoopp_attr_latch_scin <= cat(snoopp_attr_latch_scout[24..0], snoopp_vpn_latch_scout[51])
    snoopp_vpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    snoopp_vpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    snoopp_vpn_latch_scin <= cat(snoopp_vpn_latch_scout[50..0], ttype_val_latch_scout)
    ttype_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ttype_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ttype_val_latch_scin <= ttype_latch_scout[3]
    ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ttype_latch_scin <= cat(ttype_latch_scout[2..0], ws_latch_scout[1])
    ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ws_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ws_latch_scin <= cat(ws_latch_scout[0], ra_entry_latch_scout[4])
    ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ra_entry_latch_scin <= cat(ra_entry_latch_scout[3..0], rs_data_latch_scout[63])
    rs_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rs_data_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rs_data_latch_scin <= cat(rs_data_latch_scout[62..0], eratre_hole_latch_scout[3])
    eratre_hole_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratre_hole_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratre_hole_latch_scin <= cat(eratre_hole_latch_scout[2..0], eratwe_hole_latch_scout[3])
    eratwe_hole_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratwe_hole_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratwe_hole_latch_scin <= cat(eratwe_hole_latch_scout[2..0], rv1_csync_val_latch_scout)
    rv1_csync_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rv1_csync_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rv1_csync_val_latch_scin <= ex0_csync_val_latch_scout
    ex0_csync_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex0_csync_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex0_csync_val_latch_scin <= rv1_isync_val_latch_scout
    rv1_isync_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rv1_isync_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rv1_isync_val_latch_scin <= ex0_isync_val_latch_scout
    ex0_isync_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex0_isync_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex0_isync_val_latch_scin <= rv1_rel_val_latch_scout[3]
    rv1_rel_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rv1_rel_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rv1_rel_val_latch_scin <= cat(rv1_rel_val_latch_scout[2..0], ex0_rel_val_latch_scout[3])
    ex0_rel_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex0_rel_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex0_rel_val_latch_scin <= cat(ex0_rel_val_latch_scout[2..0], ex1_rel_val_latch_scout[3])
    ex1_rel_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_rel_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_rel_val_latch_scin <= cat(ex1_rel_val_latch_scout[2..0], rv1_epsc_wr_val_latch_scout)
    rv1_epsc_wr_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rv1_epsc_wr_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rv1_epsc_wr_val_latch_scin <= ex0_epsc_wr_val_latch_scout
    ex0_epsc_wr_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex0_epsc_wr_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex0_epsc_wr_val_latch_scin <= rv1_eplc_wr_val_latch_scout
    rv1_eplc_wr_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rv1_eplc_wr_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rv1_eplc_wr_val_latch_scin <= ex0_eplc_wr_val_latch_scout
    ex0_eplc_wr_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex0_eplc_wr_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex0_eplc_wr_val_latch_scin <= ex0_binv_val_latch_scout
    ex0_binv_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex0_binv_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex0_binv_val_latch_scin <= ex1_binv_val_latch_scout
    ex1_binv_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_binv_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_binv_val_latch_scin <= rv1_snoop_val_latch_scout
    rv1_snoop_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rv1_snoop_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rv1_snoop_val_latch_scin <= ex0_snoop_val_latch_scout
    ex0_snoop_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex0_snoop_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex0_snoop_val_latch_scin <= ex1_snoop_val_latch_scout
    ex1_snoop_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_snoop_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_snoop_val_latch_scin <= rv1_ttype_val_latch_scout
    rv1_ttype_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rv1_ttype_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rv1_ttype_val_latch_scin <= ex0_ttype_val_latch_scout
    ex0_ttype_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex0_ttype_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex0_ttype_val_latch_scin <= rv1_ttype_latch_scout[3]
    rv1_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    rv1_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    rv1_ttype_latch_scin <= cat(rv1_ttype_latch_scout[2..0], ex0_ttype_latch_scout[3])
    ex0_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex0_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex0_ttype_latch_scin <= cat(ex0_ttype_latch_scout[2..0], ex1_ttype03_latch_scout[3])
    ex1_ttype03_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_ttype03_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_ttype03_latch_scin <= cat(ex1_ttype03_latch_scout[2..0], ex1_ttype67_latch_scout[1])
    ex1_ttype67_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_ttype67_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_ttype67_latch_scin <= cat(ex1_ttype67_latch_scout[0], ex1_valid_op_latch_scout)
    ex1_valid_op_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex1_valid_op_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex1_valid_op_latch_scin <= ex2_valid_op_latch_scout
    ex2_valid_op_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex2_valid_op_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex2_valid_op_latch_scin <= ex3_valid_op_latch_scout
    ex3_valid_op_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_valid_op_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_valid_op_latch_scin <= ex4_valid_op_latch_scout
    ex4_valid_op_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_valid_op_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_valid_op_latch_scin <= ex5_valid_op_latch_scout
    ex5_valid_op_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_valid_op_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_valid_op_latch_scin <= ex6_valid_op_latch_scout
    ex6_valid_op_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_valid_op_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_valid_op_latch_scin <= ex7_valid_op_latch_scout
    ex7_valid_op_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex7_valid_op_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex7_valid_op_latch_scin <= ex8_valid_op_latch_scout
    ex8_valid_op_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex8_valid_op_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex8_valid_op_latch_scin <= lq_xu_ord_write_done_latch_scout
    lq_xu_ord_write_done_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lq_xu_ord_write_done_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lq_xu_ord_write_done_latch_scin <= lq_xu_ord_read_done_latch_scout
    lq_xu_ord_read_done_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lq_xu_ord_read_done_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lq_xu_ord_read_done_latch_scin <= xu_lq_act_latch_scout
    xu_lq_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_lq_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_lq_act_latch_scin <= xu_lq_val_latch_scout
    xu_lq_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_lq_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_lq_val_latch_scin <= xu_lq_is_eratre_latch_scout
    xu_lq_is_eratre_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_lq_is_eratre_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_lq_is_eratre_latch_scin <= xu_lq_is_eratwe_latch_scout
    xu_lq_is_eratwe_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_lq_is_eratwe_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_lq_is_eratwe_latch_scin <= xu_lq_is_eratsx_latch_scout
    xu_lq_is_eratsx_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_lq_is_eratsx_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_lq_is_eratsx_latch_scin <= xu_lq_is_eratilx_latch_scout
    xu_lq_is_eratilx_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_lq_is_eratilx_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_lq_is_eratilx_latch_scin <= xu_lq_ws_latch_scout[1]
    xu_lq_ws_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_lq_ws_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_lq_ws_latch_scin <= cat(xu_lq_ws_latch_scout[0], xu_lq_ra_entry_latch_scout[4])
    xu_lq_ra_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_lq_ra_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_lq_ra_entry_latch_scin <= cat(xu_lq_ra_entry_latch_scout[3..0], xu_lq_rs_data_latch_scout[63])
    xu_lq_rs_data_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_lq_rs_data_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_lq_rs_data_latch_scin <= cat(xu_lq_rs_data_latch_scout[62..0], cp_flush_latch_scout)
    cp_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    cp_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    cp_flush_latch_scin <= ex4_oldest_itag_latch_scout
    ex4_oldest_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_oldest_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_oldest_itag_latch_scin <= ex4_nonspec_val_latch_scout
    ex4_nonspec_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_nonspec_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_nonspec_val_latch_scin <= ex4_tlbmiss_latch_scout
    ex4_tlbmiss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_tlbmiss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_tlbmiss_latch_scin <= ex4_tlbinelig_latch_scout
    ex4_tlbinelig_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_tlbinelig_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_tlbinelig_latch_scin <= ex4_ptfault_latch_scout
    ex4_ptfault_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_ptfault_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_ptfault_latch_scin <= ex4_lratmiss_latch_scout
    ex4_lratmiss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_lratmiss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_lratmiss_latch_scin <= ex4_tlb_multihit_latch_scout
    ex4_tlb_multihit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_tlb_multihit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_tlb_multihit_latch_scin <= ex4_tlb_par_err_latch_scout
    ex4_tlb_par_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_tlb_par_err_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_tlb_par_err_latch_scin <= ex4_lru_par_err_latch_scout
    ex4_lru_par_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_lru_par_err_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_lru_par_err_latch_scin <= ex4_tlb_excp_det_latch_scout
    ex4_tlb_excp_det_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_tlb_excp_det_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_tlb_excp_det_latch_scin <= ex3_eratm_itag_hit_latch_scout[3]
    ex3_eratm_itag_hit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex3_eratm_itag_hit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex3_eratm_itag_hit_latch_scin <= cat(ex3_eratm_itag_hit_latch_scout[2..0], ex4_emq_excp_rpt_latch_scout[3])
    ex4_emq_excp_rpt_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_emq_excp_rpt_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_emq_excp_rpt_latch_scin <= cat(ex4_emq_excp_rpt_latch_scout[2..0], ex5_emq_excp_rpt_latch_scout[3])
    ex5_emq_excp_rpt_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_emq_excp_rpt_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_emq_excp_rpt_latch_scin <= cat(ex5_emq_excp_rpt_latch_scout[2..0], ex6_emq_excp_rpt_latch_scout[3])
    ex6_emq_excp_rpt_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_emq_excp_rpt_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_emq_excp_rpt_latch_scin <= cat(ex6_emq_excp_rpt_latch_scout[2..0], ex5_tlb_excp_val_latch_scout)
    ex5_tlb_excp_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_tlb_excp_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_tlb_excp_val_latch_scin <= ex6_tlb_excp_val_latch_scout
    ex6_tlb_excp_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_tlb_excp_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_tlb_excp_val_latch_scin <= ex4_gate_miss_latch_scout
    ex4_gate_miss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_gate_miss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_gate_miss_latch_scin <= ex4_full_restart_latch_scout
    ex4_full_restart_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_full_restart_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_full_restart_latch_scin <= ex4_itag_hit_restart_latch_scout
    ex4_itag_hit_restart_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_itag_hit_restart_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_itag_hit_restart_latch_scin <= ex4_epn_hit_restart_latch_scout
    ex4_epn_hit_restart_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_epn_hit_restart_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_epn_hit_restart_latch_scin <= ex4_setHold_latch_scout
    ex4_setHold_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_setHold_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_setHold_latch_scin <= ex5_tlbreq_val_latch_scout
    ex5_tlbreq_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_tlbreq_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_tlbreq_val_latch_scin <= ex5_tlbreq_nonspec_latch_scout
    ex5_tlbreq_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_tlbreq_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_tlbreq_nonspec_latch_scin <= ex5_thdid_latch_scout
    ex5_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_thdid_latch_scin <= ex5_emq_latch_scout[3]
    ex5_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_emq_latch_scin <= cat(ex5_emq_latch_scout[2..0], ex5_tlbreq_ttype_latch_scout[1])
    ex5_tlbreq_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_tlbreq_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_tlbreq_ttype_latch_scin <= cat(ex5_tlbreq_ttype_latch_scout[0], ex5_perf_dtlb_latch_scout)
    ex5_perf_dtlb_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_perf_dtlb_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_perf_dtlb_latch_scin <= derat_dcc_clr_hold_latch_scout
    derat_dcc_clr_hold_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_dcc_clr_hold_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_dcc_clr_hold_latch_scin <= eratm_entry_state_0_eratm_entry_state_latch_scout[2]
    eratm_entry_state_0_eratm_entry_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_state_0_eratm_entry_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_state_0_eratm_entry_state_latch_scin <= cat(
      eratm_entry_state_0_eratm_entry_state_latch_scout[1..0],
      eratm_entry_state_1_eratm_entry_state_latch_scout[2]
    )
    eratm_entry_state_0_eratm_entry_state_latch_din <= eratm_entry_state_d_11_9
    eratm_entry_state_1_eratm_entry_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_state_1_eratm_entry_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_state_1_eratm_entry_state_latch_scin <= cat(
      eratm_entry_state_1_eratm_entry_state_latch_scout[1..0],
      eratm_entry_state_2_eratm_entry_state_latch_scout[2]
    )
    eratm_entry_state_1_eratm_entry_state_latch_din <= eratm_entry_state_d_8_6
    eratm_entry_state_2_eratm_entry_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_state_2_eratm_entry_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_state_2_eratm_entry_state_latch_scin <= cat(
      eratm_entry_state_2_eratm_entry_state_latch_scout[1..0],
      eratm_entry_state_3_eratm_entry_state_latch_scout[2]
    )
    eratm_entry_state_2_eratm_entry_state_latch_din <= eratm_entry_state_d_5_3
    eratm_entry_state_3_eratm_entry_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_state_3_eratm_entry_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_state_3_eratm_entry_state_latch_scin <= cat(
      eratm_entry_state_3_eratm_entry_state_latch_scout[1..0],
      eratm_entry_itag_0_eratm_entry_itag_latch_scout[6]
    )
    eratm_entry_state_3_eratm_entry_state_latch_din <= eratm_entry_state_d_2_0
    eratm_entry_itag_0_eratm_entry_itag_latch_act <= ex4_entry_wrt_val[3]
    eratm_entry_itag_0_eratm_entry_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_itag_0_eratm_entry_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_itag_0_eratm_entry_itag_latch_scin <= cat(
      eratm_entry_itag_0_eratm_entry_itag_latch_scout[5..0],
      eratm_entry_itag_1_eratm_entry_itag_latch_scout[6]
    )
    eratm_entry_itag_0_eratm_entry_itag_latch_din <= eratm_entry_itag_d_27_21
    eratm_entry_itag_1_eratm_entry_itag_latch_act <= ex4_entry_wrt_val[2]
    eratm_entry_itag_1_eratm_entry_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_itag_1_eratm_entry_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_itag_1_eratm_entry_itag_latch_scin <= cat(
      eratm_entry_itag_1_eratm_entry_itag_latch_scout[5..0],
      eratm_entry_itag_2_eratm_entry_itag_latch_scout[6]
    )
    eratm_entry_itag_1_eratm_entry_itag_latch_din <= eratm_entry_itag_d_20_14
    eratm_entry_itag_2_eratm_entry_itag_latch_act <= ex4_entry_wrt_val[1]
    eratm_entry_itag_2_eratm_entry_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_itag_2_eratm_entry_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_itag_2_eratm_entry_itag_latch_scin <= cat(
      eratm_entry_itag_2_eratm_entry_itag_latch_scout[5..0],
      eratm_entry_itag_3_eratm_entry_itag_latch_scout[6]
    )
    eratm_entry_itag_2_eratm_entry_itag_latch_din <= eratm_entry_itag_d_13_7
    eratm_entry_itag_3_eratm_entry_itag_latch_act <= ex4_entry_wrt_val[0]
    eratm_entry_itag_3_eratm_entry_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_itag_3_eratm_entry_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_itag_3_eratm_entry_itag_latch_scin <= cat(
      eratm_entry_itag_3_eratm_entry_itag_latch_scout[5..0],
      eratm_entry_tid_0_eratm_entry_tid_latch_scout
    )
    eratm_entry_itag_3_eratm_entry_itag_latch_din <= eratm_entry_itag_d_6_0
    eratm_entry_tid_0_eratm_entry_tid_latch_act <= ex4_entry_wrt_val[3]
    eratm_entry_tid_0_eratm_entry_tid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_tid_0_eratm_entry_tid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_tid_0_eratm_entry_tid_latch_scin <= eratm_entry_tid_1_eratm_entry_tid_latch_scout
    eratm_entry_tid_0_eratm_entry_tid_latch_din <= eratm_entry_tid_d_3_3
    eratm_entry_tid_1_eratm_entry_tid_latch_act <= ex4_entry_wrt_val[2]
    eratm_entry_tid_1_eratm_entry_tid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_tid_1_eratm_entry_tid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_tid_1_eratm_entry_tid_latch_scin <= eratm_entry_tid_2_eratm_entry_tid_latch_scout
    eratm_entry_tid_1_eratm_entry_tid_latch_din <= eratm_entry_tid_d_2_2
    eratm_entry_tid_2_eratm_entry_tid_latch_act <= ex4_entry_wrt_val[1]
    eratm_entry_tid_2_eratm_entry_tid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_tid_2_eratm_entry_tid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_tid_2_eratm_entry_tid_latch_scin <= eratm_entry_tid_3_eratm_entry_tid_latch_scout
    eratm_entry_tid_2_eratm_entry_tid_latch_din <= eratm_entry_tid_d_1_1
    eratm_entry_tid_3_eratm_entry_tid_latch_act <= ex4_entry_wrt_val[0]
    eratm_entry_tid_3_eratm_entry_tid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_tid_3_eratm_entry_tid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_tid_3_eratm_entry_tid_latch_scin <= eratm_entry_epn_0_eratm_entry_epn_latch_scout[51]
    eratm_entry_tid_3_eratm_entry_tid_latch_din <= eratm_entry_tid_d_0_0
    eratm_entry_epn_0_eratm_entry_epn_latch_act <= ex4_entry_wrt_val[3]
    eratm_entry_epn_0_eratm_entry_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_epn_0_eratm_entry_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_epn_0_eratm_entry_epn_latch_scin <= cat(
      eratm_entry_epn_0_eratm_entry_epn_latch_scout[50..0],
      eratm_entry_epn_1_eratm_entry_epn_latch_scout[51]
    )
    eratm_entry_epn_0_eratm_entry_epn_latch_din <= eratm_entry_epn_d_207_156
    eratm_entry_epn_1_eratm_entry_epn_latch_act <= ex4_entry_wrt_val[2]
    eratm_entry_epn_1_eratm_entry_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_epn_1_eratm_entry_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_epn_1_eratm_entry_epn_latch_scin <= cat(
      eratm_entry_epn_1_eratm_entry_epn_latch_scout[50..0],
      eratm_entry_epn_2_eratm_entry_epn_latch_scout[51]
    )
    eratm_entry_epn_1_eratm_entry_epn_latch_din <= eratm_entry_epn_d_155_104
    eratm_entry_epn_2_eratm_entry_epn_latch_act <= ex4_entry_wrt_val[1]
    eratm_entry_epn_2_eratm_entry_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_epn_2_eratm_entry_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_epn_2_eratm_entry_epn_latch_scin <= cat(
      eratm_entry_epn_2_eratm_entry_epn_latch_scout[50..0],
      eratm_entry_epn_3_eratm_entry_epn_latch_scout[51]
    )
    eratm_entry_epn_2_eratm_entry_epn_latch_din <= eratm_entry_epn_d_103_52
    eratm_entry_epn_3_eratm_entry_epn_latch_act <= ex4_entry_wrt_val[0]
    eratm_entry_epn_3_eratm_entry_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_epn_3_eratm_entry_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_epn_3_eratm_entry_epn_latch_scin <= cat(
      eratm_entry_epn_3_eratm_entry_epn_latch_scout[50..0], eratm_entry_nonspec_val_latch_scout[3]
    )
    eratm_entry_epn_3_eratm_entry_epn_latch_din <= eratm_entry_epn_d_51_0
    eratm_entry_nonspec_val_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_nonspec_val_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_nonspec_val_latch_scin <= cat(eratm_entry_nonspec_val_latch_scout[2..0], eratm_entry_mkill_latch_scout[3])
    eratm_entry_mkill_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_mkill_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_mkill_latch_scin <= cat(eratm_entry_mkill_latch_scout[2..0], eratm_hold_tid_latch_scout)
    eratm_hold_tid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_hold_tid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_hold_tid_latch_scin <= mm_int_rpt_itag_latch_scout[6]
    mm_int_rpt_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_int_rpt_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_int_rpt_itag_latch_scin <= cat(mm_int_rpt_itag_latch_scout[5..0], mm_int_rpt_tlbmiss_latch_scout)
    mm_int_rpt_tlbmiss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_int_rpt_tlbmiss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_int_rpt_tlbmiss_latch_scin <= mm_int_rpt_tlbinelig_latch_scout
    mm_int_rpt_tlbinelig_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_int_rpt_tlbinelig_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_int_rpt_tlbinelig_latch_scin <= mm_int_rpt_ptfault_latch_scout
    mm_int_rpt_ptfault_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_int_rpt_ptfault_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_int_rpt_ptfault_latch_scin <= mm_int_rpt_lratmiss_latch_scout
    mm_int_rpt_lratmiss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_int_rpt_lratmiss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_int_rpt_lratmiss_latch_scin <= mm_int_rpt_tlb_multihit_latch_scout
    mm_int_rpt_tlb_multihit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_int_rpt_tlb_multihit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_int_rpt_tlb_multihit_latch_scin <= mm_int_rpt_tlb_par_err_latch_scout
    mm_int_rpt_tlb_par_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_int_rpt_tlb_par_err_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_int_rpt_tlb_par_err_latch_scin <= mm_int_rpt_lru_par_err_latch_scout
    mm_int_rpt_lru_par_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    mm_int_rpt_lru_par_err_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    mm_int_rpt_lru_par_err_latch_scin <= eratm_entry_tlbmiss_latch_scout[3]
    eratm_entry_tlbmiss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_tlbmiss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_tlbmiss_latch_scin <= cat(eratm_entry_tlbmiss_latch_scout[2..0], eratm_entry_tlbinelig_latch_scout[3])
    eratm_entry_tlbinelig_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_tlbinelig_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_tlbinelig_latch_scin <= cat(eratm_entry_tlbinelig_latch_scout[2..0], eratm_entry_ptfault_latch_scout[3])
    eratm_entry_ptfault_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_ptfault_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_ptfault_latch_scin <= cat(eratm_entry_ptfault_latch_scout[2..0], eratm_entry_lratmiss_latch_scout[3])
    eratm_entry_lratmiss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_lratmiss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_lratmiss_latch_scin <= cat(eratm_entry_lratmiss_latch_scout[2..0], eratm_entry_tlb_multihit_latch_scout[3])
    eratm_entry_tlb_multihit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_tlb_multihit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_tlb_multihit_latch_scin <= cat(eratm_entry_tlb_multihit_latch_scout[2..0], eratm_entry_tlb_par_err_latch_scout[3])
    eratm_entry_tlb_par_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_tlb_par_err_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_tlb_par_err_latch_scin <= cat(eratm_entry_tlb_par_err_latch_scout[2..0], eratm_entry_lru_par_err_latch_scout[3])
    eratm_entry_lru_par_err_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    eratm_entry_lru_par_err_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    eratm_entry_lru_par_err_latch_scin <= cat(eratm_entry_lru_par_err_latch_scout[2..0], ac_func_scan_in[0])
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
    perv_2to1_reg_din <= cat(pc_func_sl_thold_2, pc_func_slp_sl_thold_2, pc_cfg_slp_sl_thold_2, pc_sg_2)
    pc_sg_1 <= perv_2to1_reg_q[0]
    pc_cfg_slp_sl_thold_1 <= perv_2to1_reg_q[1]
    pc_func_slp_sl_thold_1 <= perv_2to1_reg_q[2]
    pc_func_sl_thold_1 <= perv_2to1_reg_q[3]
    perv_1to0_reg_din <= cat(pc_func_sl_thold_1, pc_func_slp_sl_thold_1, pc_cfg_slp_sl_thold_1, pc_sg_1)
    pc_sg_0 <= perv_1to0_reg_q[0]
    pc_cfg_slp_sl_thold_0 <= perv_1to0_reg_q[1]
    pc_func_slp_sl_thold_0 <= perv_1to0_reg_q[2]
    pc_func_sl_thold_0 <= perv_1to0_reg_q[3]
    ccr2_frat_paranoia_d_0_0 <= ccr2_frat_paranoia_q[1]
    ccr2_frat_paranoia_d_6_3 <= xu_lq_spr_ccr2_dfratsc[3..0]
    ccr2_frat_paranoia_d_7_7 <= xu_lq_spr_ccr2_dfratsc[4]
    ccr2_frat_paranoia_d_11_8 <= xu_lq_spr_ccr2_dfratsc[8..5]
    ccr2_frat_paranoia_d <= cat(
      ccr2_frat_paranoia_d_11_8, ccr2_frat_paranoia_d_7_7, ccr2_frat_paranoia_d_6_3,
      xu_lq_spr_ccr2_dfrat, dec_derat_ex1_ra_eq_ea, ccr2_frat_paranoia_d_0_0
    )
    _csync_val_d_0_0_107 = (((csync_val_q[1] == lit(1, width: 1)) & (mmucr1_q[6] == lit(0, width: 1))) & (spr_ccr2_notlb_q == lit(0, width: 1)))
    csync_val_d_0_0 <= mux(_csync_val_d_0_0_107, lit(1, width: 1), mux((csync_next == lit(1, width: 1)), lit(0, width: 1), csync_val_q[0]))
    csync_val_d <= cat(iu_lq_csync, csync_val_d_0_0)
    _isync_val_d_0_0_108 = (((isync_val_q[1] == lit(1, width: 1)) & (mmucr1_q[5] == lit(0, width: 1))) & (spr_ccr2_notlb_q == lit(0, width: 1)))
    isync_val_d_0_0 <= mux(_isync_val_d_0_0_108, lit(1, width: 1), mux((csync_next == lit(1, width: 1)), lit(0, width: 1), isync_val_q[0]))
    isync_val_d <= cat(iu_lq_isync, isync_val_d_0_0)
    eratre_hole_d_0_0 <= ((~reduce_or(eratre_hole_q)) & eratre_next)
    eratre_hole_d_1_1 <= eratre_hole_q[0]
    eratre_hole_d_2_2 <= eratre_hole_q[1]
    eratre_hole_d_3_3 <= eratre_hole_q[2]
    eratre_hole_d <= cat(eratre_hole_d_3_3, eratre_hole_d_2_2, eratre_hole_d_1_1, eratre_hole_d_0_0)
    eratwe_hole_d_0_0 <= ((~reduce_or(eratwe_hole_q)) & eratwe_next)
    eratwe_hole_d_1_1 <= eratwe_hole_q[0]
    eratwe_hole_d_2_2 <= eratwe_hole_q[1]
    eratwe_hole_d_3_3 <= eratwe_hole_q[2]
    eratwe_hole_d <= cat(eratwe_hole_d_3_3, eratwe_hole_d_2_2, eratwe_hole_d_1_1, eratwe_hole_d_0_0)
    _arb_pri_0_0_109 = ((((csync_val_q[0] | isync_val_q[0]) | reduce_or(rel_val_q)) | reduce_or(epsc_wr_val_q)) | reduce_or(eplc_wr_val_q))
    arb_pri_0_0 <= (~((_arb_pri_0_0_109 | snoopp_val_q) | lsq_ctl_rv0_binv_val))
    arb_pri_1_1 <= (~((_arb_pri_0_0_109 | eratrw_hole) | lsq_ctl_rv0_binv_val))
    arb_pri_2_2 <= (~(((csync_val_q[0] | isync_val_q[0]) | reduce_or(rel_val_q)) | eratrw_hole))
    arb_pri_3_3 <= (~((csync_val_q[0] | isync_val_q[0]) | eratrw_hole))
    arb_pri_4_4 <= (~eratrw_hole)
    arb_pri <= cat(arb_pri_4_4, arb_pri_3_3, arb_pri_2_2, arb_pri_1_1, arb_pri_0_0)
    ex2_state_d_0_0 <= reduce_or((spr_msr_cm_q & ex1_valid))
    _ex2_state_d_1_1_110 = mux(((ex1_ttype03_q[2] == lit(1, width: 1)) | (ex1_ttype03_q[1] == lit(1, width: 1))), ex1_mmucr0_ts, reduce_or((spr_msr_ds_q & ex1_valid)))
    ex2_state_d_1_1 <= mux((ex1_ttype_q[1] == lit(1, width: 1)), ex1_eplc_eas, mux((ex1_ttype_q[0] == lit(1, width: 1)), ex1_epsc_eas, _ex2_state_d_1_1_110))
    _ex2_state_d_2_2_111 = mux(((ex1_ttype03_q[2] == lit(1, width: 1)) | (ex1_ttype03_q[1] == lit(1, width: 1))), ex1_mmucr0_gs, reduce_or((spr_msr_hv_q & ex1_valid)))
    ex2_state_d_2_2 <= mux((ex1_ttype_q[1] == lit(1, width: 1)), ex1_eplc_egs, mux((ex1_ttype_q[0] == lit(1, width: 1)), ex1_epsc_egs, _ex2_state_d_2_2_111))
    ex2_state_d_3_3 <= mux((ex1_ttype_q[1] == lit(1, width: 1)), ex1_eplc_epr, mux((ex1_ttype_q[0] == lit(1, width: 1)), ex1_epsc_epr, reduce_or((spr_msr_pr_q & ex1_valid))))
    ex2_state_d <= cat(ex2_state_d_3_3, ex2_state_d_2_2, ex2_state_d_1_1, ex2_state_d_0_0)
    _ex3_multihit_b_pt_0_0_112 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[5], entry_match[4], entry_match[3], entry_match[2], entry_match[1]
    )
    self.EX3_MULTIHIT_B_PT_0_0 <= (_ex3_multihit_b_pt_0_0_112 == lit(0, width: 31))
    _ex3_multihit_b_pt_1_1_113 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[5], entry_match[4], entry_match[3], entry_match[2], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_1_1 <= (_ex3_multihit_b_pt_1_1_113 == lit(0, width: 31))
    _ex3_multihit_b_pt_2_2_114 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[5], entry_match[4], entry_match[3], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_2_2 <= (_ex3_multihit_b_pt_2_2_114 == lit(0, width: 31))
    _ex3_multihit_b_pt_3_3_115 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[5], entry_match[4], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_3_3 <= (_ex3_multihit_b_pt_3_3_115 == lit(0, width: 31))
    _ex3_multihit_b_pt_4_4_116 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[5], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_4_4 <= (_ex3_multihit_b_pt_4_4_116 == lit(0, width: 31))
    _ex3_multihit_b_pt_5_5_117 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_5_5 <= (_ex3_multihit_b_pt_5_5_117 == lit(0, width: 31))
    _ex3_multihit_b_pt_6_6_118 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[5], entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_6_6 <= (_ex3_multihit_b_pt_6_6_118 == lit(0, width: 31))
    _ex3_multihit_b_pt_7_7_119 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[6],
      entry_match[5], entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_7_7 <= (_ex3_multihit_b_pt_7_7_119 == lit(0, width: 31))
    _ex3_multihit_b_pt_8_8_120 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[7], entry_match[6],
      entry_match[5], entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_8_8 <= (_ex3_multihit_b_pt_8_8_120 == lit(0, width: 31))
    _ex3_multihit_b_pt_9_9_121 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[8], entry_match[7], entry_match[6],
      entry_match[5], entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_9_9 <= (_ex3_multihit_b_pt_9_9_121 == lit(0, width: 31))
    _ex3_multihit_b_pt_10_10_122 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_10_10 <= (_ex3_multihit_b_pt_10_10_122 == lit(0, width: 31))
    _ex3_multihit_b_pt_11_11_123 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_11_11 <= (_ex3_multihit_b_pt_11_11_123 == lit(0, width: 31))
    _ex3_multihit_b_pt_12_12_124 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_12_12 <= (_ex3_multihit_b_pt_12_12_124 == lit(0, width: 31))
    _ex3_multihit_b_pt_13_13_125 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_13_13 <= (_ex3_multihit_b_pt_13_13_125 == lit(0, width: 31))
    _ex3_multihit_b_pt_14_14_126 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_14_14 <= (_ex3_multihit_b_pt_14_14_126 == lit(0, width: 31))
    _ex3_multihit_b_pt_15_15_127 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_15_15 <= (_ex3_multihit_b_pt_15_15_127 == lit(0, width: 31))
    _ex3_multihit_b_pt_16_16_128 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_16_16 <= (_ex3_multihit_b_pt_16_16_128 == lit(0, width: 31))
    _ex3_multihit_b_pt_17_17_129 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_17_17 <= (_ex3_multihit_b_pt_17_17_129 == lit(0, width: 31))
    _ex3_multihit_b_pt_18_18_130 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_18_18 <= (_ex3_multihit_b_pt_18_18_130 == lit(0, width: 31))
    _ex3_multihit_b_pt_19_19_131 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_19_19 <= (_ex3_multihit_b_pt_19_19_131 == lit(0, width: 31))
    _ex3_multihit_b_pt_20_20_132 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_20_20 <= (_ex3_multihit_b_pt_20_20_132 == lit(0, width: 31))
    _ex3_multihit_b_pt_21_21_133 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_21_21 <= (_ex3_multihit_b_pt_21_21_133 == lit(0, width: 31))
    _ex3_multihit_b_pt_22_22_134 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[21],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_22_22 <= (_ex3_multihit_b_pt_22_22_134 == lit(0, width: 31))
    _ex3_multihit_b_pt_23_23_135 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[22], entry_match[21],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_23_23 <= (_ex3_multihit_b_pt_23_23_135 == lit(0, width: 31))
    _ex3_multihit_b_pt_24_24_136 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[23], entry_match[22], entry_match[21],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_24_24 <= (_ex3_multihit_b_pt_24_24_136 == lit(0, width: 31))
    _ex3_multihit_b_pt_25_25_137 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[24], entry_match[23], entry_match[22], entry_match[21],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_25_25 <= (_ex3_multihit_b_pt_25_25_137 == lit(0, width: 31))
    _ex3_multihit_b_pt_26_26_138 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[25], entry_match[24], entry_match[23], entry_match[22], entry_match[21],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_26_26 <= (_ex3_multihit_b_pt_26_26_138 == lit(0, width: 31))
    _ex3_multihit_b_pt_27_27_139 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[26],
      entry_match[25], entry_match[24], entry_match[23], entry_match[22], entry_match[21],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_27_27 <= (_ex3_multihit_b_pt_27_27_139 == lit(0, width: 31))
    _ex3_multihit_b_pt_28_28_140 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[27], entry_match[26],
      entry_match[25], entry_match[24], entry_match[23], entry_match[22], entry_match[21],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_28_28 <= (_ex3_multihit_b_pt_28_28_140 == lit(0, width: 31))
    _ex3_multihit_b_pt_29_29_141 = cat(
      entry_match[31], entry_match[30], entry_match[28], entry_match[27], entry_match[26],
      entry_match[25], entry_match[24], entry_match[23], entry_match[22], entry_match[21],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_29_29 <= (_ex3_multihit_b_pt_29_29_141 == lit(0, width: 31))
    _ex3_multihit_b_pt_30_30_142 = cat(
      entry_match[31], entry_match[29], entry_match[28], entry_match[27], entry_match[26],
      entry_match[25], entry_match[24], entry_match[23], entry_match[22], entry_match[21],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_30_30 <= (_ex3_multihit_b_pt_30_30_142 == lit(0, width: 31))
    _ex3_multihit_b_pt_31_31_143 = cat(
      entry_match[30], entry_match[29], entry_match[28], entry_match[27], entry_match[26],
      entry_match[25], entry_match[24], entry_match[23], entry_match[22], entry_match[21],
      entry_match[20], entry_match[19], entry_match[18], entry_match[17], entry_match[16],
      entry_match[15], entry_match[14], entry_match[13], entry_match[12], entry_match[11],
      entry_match[10], entry_match[9], entry_match[8], entry_match[7], entry_match[6], entry_match[5],
      entry_match[4], entry_match[3], entry_match[2], entry_match[1], entry_match[0]
    )
    self.EX3_MULTIHIT_B_PT_31_31 <= (_ex3_multihit_b_pt_31_31_143 == lit(0, width: 31))
    self.EX3_MULTIHIT_B_PT <= cat(
      self.EX3_MULTIHIT_B_PT_31_31, self.EX3_MULTIHIT_B_PT_30_30, self.EX3_MULTIHIT_B_PT_29_29,
      self.EX3_MULTIHIT_B_PT_28_28, self.EX3_MULTIHIT_B_PT_27_27, self.EX3_MULTIHIT_B_PT_26_26,
      self.EX3_MULTIHIT_B_PT_25_25, self.EX3_MULTIHIT_B_PT_24_24, self.EX3_MULTIHIT_B_PT_23_23,
      self.EX3_MULTIHIT_B_PT_22_22, self.EX3_MULTIHIT_B_PT_21_21, self.EX3_MULTIHIT_B_PT_20_20,
      self.EX3_MULTIHIT_B_PT_19_19, self.EX3_MULTIHIT_B_PT_18_18, self.EX3_MULTIHIT_B_PT_17_17,
      self.EX3_MULTIHIT_B_PT_16_16, self.EX3_MULTIHIT_B_PT_15_15, self.EX3_MULTIHIT_B_PT_14_14,
      self.EX3_MULTIHIT_B_PT_13_13, self.EX3_MULTIHIT_B_PT_12_12, self.EX3_MULTIHIT_B_PT_11_11,
      self.EX3_MULTIHIT_B_PT_10_10, self.EX3_MULTIHIT_B_PT_9_9, self.EX3_MULTIHIT_B_PT_8_8,
      self.EX3_MULTIHIT_B_PT_7_7, self.EX3_MULTIHIT_B_PT_6_6, self.EX3_MULTIHIT_B_PT_5_5,
      self.EX3_MULTIHIT_B_PT_4_4, self.EX3_MULTIHIT_B_PT_3_3, self.EX3_MULTIHIT_B_PT_2_2,
      self.EX3_MULTIHIT_B_PT_1_1, self.EX3_MULTIHIT_B_PT_0_0
    )
    self.EX3_FIRST_HIT_ENTRY_PT_0_0 <= (cat(entry_match[31], entry_match[30]) == lit(1, width: 2))
    self.EX3_FIRST_HIT_ENTRY_PT_1_1 <= (cat(entry_match[31], entry_match[30], entry_match[29]) == lit(1, width: 3))
    self.EX3_FIRST_HIT_ENTRY_PT_2_2 <= (cat(entry_match[31], entry_match[30], entry_match[29], entry_match[28]) == lit(1, width: 4))
    self.EX3_FIRST_HIT_ENTRY_PT_3_3 <= (cat(entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27]) == lit(1, width: 5))
    _ex3_first_hit_entry_pt_4_4_144 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_4_4 <= (_ex3_first_hit_entry_pt_4_4_144 == lit(1, width: 6))
    _ex3_first_hit_entry_pt_5_5_145 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_5_5 <= (_ex3_first_hit_entry_pt_5_5_145 == lit(1, width: 7))
    _ex3_first_hit_entry_pt_6_6_146 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_6_6 <= (_ex3_first_hit_entry_pt_6_6_146 == lit(1, width: 8))
    _ex3_first_hit_entry_pt_7_7_147 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_7_7 <= (_ex3_first_hit_entry_pt_7_7_147 == lit(1, width: 9))
    _ex3_first_hit_entry_pt_8_8_148 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_8_8 <= (_ex3_first_hit_entry_pt_8_8_148 == lit(1, width: 10))
    _ex3_first_hit_entry_pt_9_9_149 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_9_9 <= (_ex3_first_hit_entry_pt_9_9_149 == lit(1, width: 11))
    _ex3_first_hit_entry_pt_10_10_150 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_10_10 <= (_ex3_first_hit_entry_pt_10_10_150 == lit(1, width: 12))
    _ex3_first_hit_entry_pt_11_11_151 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_11_11 <= (_ex3_first_hit_entry_pt_11_11_151 == lit(1, width: 13))
    _ex3_first_hit_entry_pt_12_12_152 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_12_12 <= (_ex3_first_hit_entry_pt_12_12_152 == lit(1, width: 14))
    _ex3_first_hit_entry_pt_13_13_153 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_13_13 <= (_ex3_first_hit_entry_pt_13_13_153 == lit(1, width: 15))
    _ex3_first_hit_entry_pt_14_14_154 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_14_14 <= (_ex3_first_hit_entry_pt_14_14_154 == lit(1, width: 16))
    _ex3_first_hit_entry_pt_15_15_155 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_15_15 <= (_ex3_first_hit_entry_pt_15_15_155 == lit(1, width: 17))
    _ex3_first_hit_entry_pt_16_16_156 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_16_16 <= (_ex3_first_hit_entry_pt_16_16_156 == lit(1, width: 18))
    _ex3_first_hit_entry_pt_17_17_157 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_17_17 <= (_ex3_first_hit_entry_pt_17_17_157 == lit(1, width: 19))
    _ex3_first_hit_entry_pt_18_18_158 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_18_18 <= (_ex3_first_hit_entry_pt_18_18_158 == lit(1, width: 20))
    _ex3_first_hit_entry_pt_19_19_159 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_19_19 <= (_ex3_first_hit_entry_pt_19_19_159 == lit(1, width: 21))
    _ex3_first_hit_entry_pt_20_20_160 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_20_20 <= (_ex3_first_hit_entry_pt_20_20_160 == lit(1, width: 22))
    _ex3_first_hit_entry_pt_21_21_161 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_21_21 <= (_ex3_first_hit_entry_pt_21_21_161 == lit(1, width: 23))
    _ex3_first_hit_entry_pt_22_22_162 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_22_22 <= (_ex3_first_hit_entry_pt_22_22_162 == lit(1, width: 24))
    _ex3_first_hit_entry_pt_23_23_163 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_23_23 <= (_ex3_first_hit_entry_pt_23_23_163 == lit(1, width: 25))
    _ex3_first_hit_entry_pt_24_24_164 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_24_24 <= (_ex3_first_hit_entry_pt_24_24_164 == lit(1, width: 26))
    _ex3_first_hit_entry_pt_25_25_165 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[5]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_25_25 <= (_ex3_first_hit_entry_pt_25_25_165 == lit(1, width: 27))
    _ex3_first_hit_entry_pt_26_26_166 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[5], entry_match[4]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_26_26 <= (_ex3_first_hit_entry_pt_26_26_166 == lit(1, width: 28))
    _ex3_first_hit_entry_pt_27_27_167 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[5], entry_match[4], entry_match[3]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_27_27 <= (_ex3_first_hit_entry_pt_27_27_167 == lit(1, width: 29))
    _ex3_first_hit_entry_pt_28_28_168 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[5], entry_match[4], entry_match[3], entry_match[2]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_28_28 <= (_ex3_first_hit_entry_pt_28_28_168 == lit(1, width: 30))
    self.EX3_FIRST_HIT_ENTRY_PT_29_29 <= (_ex3_multihit_b_pt_0_0_112 == lit(1, width: 31))
    _ex3_first_hit_entry_pt_30_30_169 = cat(
      entry_match[31], entry_match[30], entry_match[29], entry_match[28], entry_match[27],
      entry_match[26], entry_match[25], entry_match[24], entry_match[23], entry_match[22],
      entry_match[21], entry_match[20], entry_match[19], entry_match[18], entry_match[17],
      entry_match[16], entry_match[15], entry_match[14], entry_match[13], entry_match[12],
      entry_match[11], entry_match[10], entry_match[9], entry_match[8], entry_match[7],
      entry_match[6], entry_match[5], entry_match[4], entry_match[3], entry_match[2], entry_match[1],
      entry_match[0]
    )
    self.EX3_FIRST_HIT_ENTRY_PT_30_30 <= (_ex3_first_hit_entry_pt_30_30_169 == lit(1, width: 32))
    self.EX3_FIRST_HIT_ENTRY_PT <= cat(
      self.EX3_FIRST_HIT_ENTRY_PT_30_30, self.EX3_FIRST_HIT_ENTRY_PT_29_29,
      self.EX3_FIRST_HIT_ENTRY_PT_28_28, self.EX3_FIRST_HIT_ENTRY_PT_27_27,
      self.EX3_FIRST_HIT_ENTRY_PT_26_26, self.EX3_FIRST_HIT_ENTRY_PT_25_25,
      self.EX3_FIRST_HIT_ENTRY_PT_24_24, self.EX3_FIRST_HIT_ENTRY_PT_23_23,
      self.EX3_FIRST_HIT_ENTRY_PT_22_22, self.EX3_FIRST_HIT_ENTRY_PT_21_21,
      self.EX3_FIRST_HIT_ENTRY_PT_20_20, self.EX3_FIRST_HIT_ENTRY_PT_19_19,
      self.EX3_FIRST_HIT_ENTRY_PT_18_18, self.EX3_FIRST_HIT_ENTRY_PT_17_17,
      self.EX3_FIRST_HIT_ENTRY_PT_16_16, self.EX3_FIRST_HIT_ENTRY_PT_15_15,
      self.EX3_FIRST_HIT_ENTRY_PT_14_14, self.EX3_FIRST_HIT_ENTRY_PT_13_13,
      self.EX3_FIRST_HIT_ENTRY_PT_12_12, self.EX3_FIRST_HIT_ENTRY_PT_11_11,
      self.EX3_FIRST_HIT_ENTRY_PT_10_10, self.EX3_FIRST_HIT_ENTRY_PT_9_9,
      self.EX3_FIRST_HIT_ENTRY_PT_8_8, self.EX3_FIRST_HIT_ENTRY_PT_7_7,
      self.EX3_FIRST_HIT_ENTRY_PT_6_6, self.EX3_FIRST_HIT_ENTRY_PT_5_5,
      self.EX3_FIRST_HIT_ENTRY_PT_4_4, self.EX3_FIRST_HIT_ENTRY_PT_3_3,
      self.EX3_FIRST_HIT_ENTRY_PT_2_2, self.EX3_FIRST_HIT_ENTRY_PT_1_1,
      self.EX3_FIRST_HIT_ENTRY_PT_0_0
    )
    _ex3_first_hit_entry_0_0_170 = ((self.EX3_FIRST_HIT_ENTRY_PT_30_30 | self.EX3_FIRST_HIT_ENTRY_PT_28_28) | self.EX3_FIRST_HIT_ENTRY_PT_26_26)
    _ex3_first_hit_entry_0_0_171 = ((_ex3_first_hit_entry_0_0_170 | self.EX3_FIRST_HIT_ENTRY_PT_24_24) | self.EX3_FIRST_HIT_ENTRY_PT_22_22)
    _ex3_first_hit_entry_0_0_172 = ((_ex3_first_hit_entry_0_0_171 | self.EX3_FIRST_HIT_ENTRY_PT_20_20) | self.EX3_FIRST_HIT_ENTRY_PT_18_18)
    _ex3_first_hit_entry_0_0_173 = ((_ex3_first_hit_entry_0_0_172 | self.EX3_FIRST_HIT_ENTRY_PT_16_16) | self.EX3_FIRST_HIT_ENTRY_PT_14_14)
    _ex3_first_hit_entry_0_0_174 = ((_ex3_first_hit_entry_0_0_173 | self.EX3_FIRST_HIT_ENTRY_PT_12_12) | self.EX3_FIRST_HIT_ENTRY_PT_10_10)
    _ex3_first_hit_entry_0_0_175 = ((_ex3_first_hit_entry_0_0_174 | self.EX3_FIRST_HIT_ENTRY_PT_8_8) | self.EX3_FIRST_HIT_ENTRY_PT_6_6)
    _ex3_first_hit_entry_0_0_176 = ((_ex3_first_hit_entry_0_0_175 | self.EX3_FIRST_HIT_ENTRY_PT_4_4) | self.EX3_FIRST_HIT_ENTRY_PT_2_2)
    ex3_first_hit_entry_0_0 <= (_ex3_first_hit_entry_0_0_176 | self.EX3_FIRST_HIT_ENTRY_PT_0_0)
    _ex3_first_hit_entry_1_1_177 = ((self.EX3_FIRST_HIT_ENTRY_PT_30_30 | self.EX3_FIRST_HIT_ENTRY_PT_29_29) | self.EX3_FIRST_HIT_ENTRY_PT_26_26)
    _ex3_first_hit_entry_1_1_178 = ((_ex3_first_hit_entry_1_1_177 | self.EX3_FIRST_HIT_ENTRY_PT_25_25) | self.EX3_FIRST_HIT_ENTRY_PT_22_22)
    _ex3_first_hit_entry_1_1_179 = ((_ex3_first_hit_entry_1_1_178 | self.EX3_FIRST_HIT_ENTRY_PT_21_21) | self.EX3_FIRST_HIT_ENTRY_PT_18_18)
    _ex3_first_hit_entry_1_1_180 = ((_ex3_first_hit_entry_1_1_179 | self.EX3_FIRST_HIT_ENTRY_PT_17_17) | self.EX3_FIRST_HIT_ENTRY_PT_14_14)
    _ex3_first_hit_entry_1_1_181 = ((_ex3_first_hit_entry_1_1_180 | self.EX3_FIRST_HIT_ENTRY_PT_13_13) | self.EX3_FIRST_HIT_ENTRY_PT_10_10)
    _ex3_first_hit_entry_1_1_182 = ((_ex3_first_hit_entry_1_1_181 | self.EX3_FIRST_HIT_ENTRY_PT_9_9) | self.EX3_FIRST_HIT_ENTRY_PT_6_6)
    _ex3_first_hit_entry_1_1_183 = ((_ex3_first_hit_entry_1_1_182 | self.EX3_FIRST_HIT_ENTRY_PT_5_5) | self.EX3_FIRST_HIT_ENTRY_PT_2_2)
    ex3_first_hit_entry_1_1 <= (_ex3_first_hit_entry_1_1_183 | self.EX3_FIRST_HIT_ENTRY_PT_1_1)
    _ex3_first_hit_entry_2_2_184 = ((self.EX3_FIRST_HIT_ENTRY_PT_30_30 | self.EX3_FIRST_HIT_ENTRY_PT_29_29) | self.EX3_FIRST_HIT_ENTRY_PT_28_28)
    _ex3_first_hit_entry_2_2_185 = ((_ex3_first_hit_entry_2_2_184 | self.EX3_FIRST_HIT_ENTRY_PT_27_27) | self.EX3_FIRST_HIT_ENTRY_PT_22_22)
    _ex3_first_hit_entry_2_2_186 = ((_ex3_first_hit_entry_2_2_185 | self.EX3_FIRST_HIT_ENTRY_PT_21_21) | self.EX3_FIRST_HIT_ENTRY_PT_20_20)
    _ex3_first_hit_entry_2_2_187 = ((_ex3_first_hit_entry_2_2_186 | self.EX3_FIRST_HIT_ENTRY_PT_19_19) | self.EX3_FIRST_HIT_ENTRY_PT_14_14)
    _ex3_first_hit_entry_2_2_188 = ((_ex3_first_hit_entry_2_2_187 | self.EX3_FIRST_HIT_ENTRY_PT_13_13) | self.EX3_FIRST_HIT_ENTRY_PT_12_12)
    _ex3_first_hit_entry_2_2_189 = ((_ex3_first_hit_entry_2_2_188 | self.EX3_FIRST_HIT_ENTRY_PT_11_11) | self.EX3_FIRST_HIT_ENTRY_PT_6_6)
    _ex3_first_hit_entry_2_2_190 = ((_ex3_first_hit_entry_2_2_189 | self.EX3_FIRST_HIT_ENTRY_PT_5_5) | self.EX3_FIRST_HIT_ENTRY_PT_4_4)
    ex3_first_hit_entry_2_2 <= (_ex3_first_hit_entry_2_2_190 | self.EX3_FIRST_HIT_ENTRY_PT_3_3)
    _ex3_first_hit_entry_3_3_191 = ((_ex3_first_hit_entry_2_2_184 | self.EX3_FIRST_HIT_ENTRY_PT_27_27) | self.EX3_FIRST_HIT_ENTRY_PT_26_26)
    _ex3_first_hit_entry_3_3_192 = ((_ex3_first_hit_entry_3_3_191 | self.EX3_FIRST_HIT_ENTRY_PT_25_25) | self.EX3_FIRST_HIT_ENTRY_PT_24_24)
    _ex3_first_hit_entry_3_3_193 = ((_ex3_first_hit_entry_3_3_192 | self.EX3_FIRST_HIT_ENTRY_PT_23_23) | self.EX3_FIRST_HIT_ENTRY_PT_14_14)
    _ex3_first_hit_entry_3_3_194 = ((_ex3_first_hit_entry_3_3_193 | self.EX3_FIRST_HIT_ENTRY_PT_13_13) | self.EX3_FIRST_HIT_ENTRY_PT_12_12)
    _ex3_first_hit_entry_3_3_195 = ((_ex3_first_hit_entry_3_3_194 | self.EX3_FIRST_HIT_ENTRY_PT_11_11) | self.EX3_FIRST_HIT_ENTRY_PT_10_10)
    _ex3_first_hit_entry_3_3_196 = ((_ex3_first_hit_entry_3_3_195 | self.EX3_FIRST_HIT_ENTRY_PT_9_9) | self.EX3_FIRST_HIT_ENTRY_PT_8_8)
    ex3_first_hit_entry_3_3 <= (_ex3_first_hit_entry_3_3_196 | self.EX3_FIRST_HIT_ENTRY_PT_7_7)
    _ex3_first_hit_entry_4_4_197 = ((_ex3_first_hit_entry_3_3_192 | self.EX3_FIRST_HIT_ENTRY_PT_23_23) | self.EX3_FIRST_HIT_ENTRY_PT_22_22)
    _ex3_first_hit_entry_4_4_198 = ((_ex3_first_hit_entry_4_4_197 | self.EX3_FIRST_HIT_ENTRY_PT_21_21) | self.EX3_FIRST_HIT_ENTRY_PT_20_20)
    _ex3_first_hit_entry_4_4_199 = ((_ex3_first_hit_entry_4_4_198 | self.EX3_FIRST_HIT_ENTRY_PT_19_19) | self.EX3_FIRST_HIT_ENTRY_PT_18_18)
    _ex3_first_hit_entry_4_4_200 = ((_ex3_first_hit_entry_4_4_199 | self.EX3_FIRST_HIT_ENTRY_PT_17_17) | self.EX3_FIRST_HIT_ENTRY_PT_16_16)
    ex3_first_hit_entry_4_4 <= (_ex3_first_hit_entry_4_4_200 | self.EX3_FIRST_HIT_ENTRY_PT_15_15)
    ex3_first_hit_entry <= cat(
      ex3_first_hit_entry_4_4, ex3_first_hit_entry_3_3, ex3_first_hit_entry_2_2,
      ex3_first_hit_entry_1_1, ex3_first_hit_entry_0_0
    )
    _ex4_first_hit_entry_0_0_201 = (((ex4_first_hit_entry_pt_q[30] | ex4_first_hit_entry_pt_q[28]) | ex4_first_hit_entry_pt_q[26]) | ex4_first_hit_entry_pt_q[24])
    _ex4_first_hit_entry_0_0_202 = (((_ex4_first_hit_entry_0_0_201 | ex4_first_hit_entry_pt_q[22]) | ex4_first_hit_entry_pt_q[20]) | ex4_first_hit_entry_pt_q[18])
    _ex4_first_hit_entry_0_0_203 = (((_ex4_first_hit_entry_0_0_202 | ex4_first_hit_entry_pt_q[16]) | ex4_first_hit_entry_pt_q[14]) | ex4_first_hit_entry_pt_q[12])
    _ex4_first_hit_entry_0_0_204 = (((_ex4_first_hit_entry_0_0_203 | ex4_first_hit_entry_pt_q[10]) | ex4_first_hit_entry_pt_q[8]) | ex4_first_hit_entry_pt_q[6])
    ex4_first_hit_entry_0_0 <= (((_ex4_first_hit_entry_0_0_204 | ex4_first_hit_entry_pt_q[4]) | ex4_first_hit_entry_pt_q[2]) | ex4_first_hit_entry_pt_q[0])
    _ex4_first_hit_entry_1_1_205 = (((ex4_first_hit_entry_pt_q[30] | ex4_first_hit_entry_pt_q[29]) | ex4_first_hit_entry_pt_q[26]) | ex4_first_hit_entry_pt_q[25])
    _ex4_first_hit_entry_1_1_206 = (((_ex4_first_hit_entry_1_1_205 | ex4_first_hit_entry_pt_q[22]) | ex4_first_hit_entry_pt_q[21]) | ex4_first_hit_entry_pt_q[18])
    _ex4_first_hit_entry_1_1_207 = (((_ex4_first_hit_entry_1_1_206 | ex4_first_hit_entry_pt_q[17]) | ex4_first_hit_entry_pt_q[14]) | ex4_first_hit_entry_pt_q[13])
    _ex4_first_hit_entry_1_1_208 = (((_ex4_first_hit_entry_1_1_207 | ex4_first_hit_entry_pt_q[10]) | ex4_first_hit_entry_pt_q[9]) | ex4_first_hit_entry_pt_q[6])
    ex4_first_hit_entry_1_1 <= (((_ex4_first_hit_entry_1_1_208 | ex4_first_hit_entry_pt_q[5]) | ex4_first_hit_entry_pt_q[2]) | ex4_first_hit_entry_pt_q[1])
    _ex4_first_hit_entry_2_2_209 = (((ex4_first_hit_entry_pt_q[30] | ex4_first_hit_entry_pt_q[29]) | ex4_first_hit_entry_pt_q[28]) | ex4_first_hit_entry_pt_q[27])
    _ex4_first_hit_entry_2_2_210 = (((_ex4_first_hit_entry_2_2_209 | ex4_first_hit_entry_pt_q[22]) | ex4_first_hit_entry_pt_q[21]) | ex4_first_hit_entry_pt_q[20])
    _ex4_first_hit_entry_2_2_211 = (((_ex4_first_hit_entry_2_2_210 | ex4_first_hit_entry_pt_q[19]) | ex4_first_hit_entry_pt_q[14]) | ex4_first_hit_entry_pt_q[13])
    _ex4_first_hit_entry_2_2_212 = (((_ex4_first_hit_entry_2_2_211 | ex4_first_hit_entry_pt_q[12]) | ex4_first_hit_entry_pt_q[11]) | ex4_first_hit_entry_pt_q[6])
    ex4_first_hit_entry_2_2 <= (((_ex4_first_hit_entry_2_2_212 | ex4_first_hit_entry_pt_q[5]) | ex4_first_hit_entry_pt_q[4]) | ex4_first_hit_entry_pt_q[3])
    _ex4_first_hit_entry_3_3_213 = (((_ex4_first_hit_entry_2_2_209 | ex4_first_hit_entry_pt_q[26]) | ex4_first_hit_entry_pt_q[25]) | ex4_first_hit_entry_pt_q[24])
    _ex4_first_hit_entry_3_3_214 = (((_ex4_first_hit_entry_3_3_213 | ex4_first_hit_entry_pt_q[23]) | ex4_first_hit_entry_pt_q[14]) | ex4_first_hit_entry_pt_q[13])
    _ex4_first_hit_entry_3_3_215 = (((_ex4_first_hit_entry_3_3_214 | ex4_first_hit_entry_pt_q[12]) | ex4_first_hit_entry_pt_q[11]) | ex4_first_hit_entry_pt_q[10])
    ex4_first_hit_entry_3_3 <= (((_ex4_first_hit_entry_3_3_215 | ex4_first_hit_entry_pt_q[9]) | ex4_first_hit_entry_pt_q[8]) | ex4_first_hit_entry_pt_q[7])
    _ex4_first_hit_entry_4_4_216 = (((_ex4_first_hit_entry_3_3_213 | ex4_first_hit_entry_pt_q[23]) | ex4_first_hit_entry_pt_q[22]) | ex4_first_hit_entry_pt_q[21])
    _ex4_first_hit_entry_4_4_217 = (((_ex4_first_hit_entry_4_4_216 | ex4_first_hit_entry_pt_q[20]) | ex4_first_hit_entry_pt_q[19]) | ex4_first_hit_entry_pt_q[18])
    ex4_first_hit_entry_4_4 <= (((_ex4_first_hit_entry_4_4_217 | ex4_first_hit_entry_pt_q[17]) | ex4_first_hit_entry_pt_q[16]) | ex4_first_hit_entry_pt_q[15])
    ex4_first_hit_entry <= cat(
      ex4_first_hit_entry_4_4, ex4_first_hit_entry_3_3, ex4_first_hit_entry_2_2,
      ex4_first_hit_entry_1_1, ex4_first_hit_entry_0_0
    )
    ex4_parerr_d_0_0 <= ((((cam_hit & ex3_ttype_q[9]) & ex3_tlbsel_q[1]) & ex3_tlbsel_q[0]) & (~((((ex4_deratwe | ex5_deratwe) | ex6_deratwe) | ex7_deratwe) | ex8_deratwe)))
    ex4_parerr_d_1_1 <= ((cam_hit & (ex3_ttype_q[7] | ex3_ttype_q[6])) & (~ccr2_frat_paranoia_q[2]))
    ex4_parerr_d <= cat(ex3_valid, ex4_parerr_d_1_1, ex4_parerr_d_0_0)
    ex4_parerr_enab_0_0 <= ((ex4_parerr_q[0] & (~ex4_multihit_enab)) & ex4_cmp_data_parerr_epn)
    ex4_parerr_enab_1_1 <= ((ex4_parerr_q[1] & (~ex4_multihit_enab)) & (ex4_cmp_data_parerr_epn | ex4_cmp_data_parerr_rpn))
    ex4_parerr_enab <= cat(ex4_parerr_enab_1_1, ex4_parerr_enab_0_0)
    mchk_flash_inv_d_1_1 <= ((mchk_flash_inv_q[3] | mchk_flash_inv_q[2]) & reduce_or((ex5_parerr_q[5] & (~cp_flush_q))))
    mchk_flash_inv_d_2_2 <= (ex4_parerr_q[1] & ex4_multihit_enab)
    mchk_flash_inv_d_3_3 <= (ex4_parerr_q[1] & (ex4_cmp_data_parerr_epn | ex4_cmp_data_parerr_rpn))
    mchk_flash_inv_d <= cat(mchk_flash_inv_d_3_3, mchk_flash_inv_d_2_2, mchk_flash_inv_d_1_1, mchk_flash_inv_enab)
    ex5_parerr_d_0_0 <= ex4_parerr_enab_0_0
    ex5_parerr_d_3_3 <= ((((ex4_ttype_q[11] & reduce_xor(ex4_ws_q)) & ex4_tlbsel_q[1]) & ex4_tlbsel_q[0]) & (~((ex5_deratwe | ex6_deratwe) | ex7_deratwe)))
    ex5_parerr_d_4_4 <= (((((ex4_ttype_q[11] & (~ex4_ws_q[1])) & (~ex4_ws_q[0])) & ex4_tlbsel_q[1]) & ex4_tlbsel_q[0]) & (~((ex5_deratwe | ex6_deratwe) | ex7_deratwe)))
    ex5_parerr_d <= cat(
      ex4_valid, ex5_parerr_d_4_4, ex5_parerr_d_3_3, ex4_rd_data_parerr_epn, ex4_rd_data_parerr_rpn,
      ex5_parerr_d_0_0
    )
    ex5_fir_parerr_d_0_0 <= reduce_or(ex4_parerr_enab)
    ex5_fir_parerr_d_1_1 <= ((((ex4_ttype_q[11] & reduce_xor(ex4_ws_q)) & ex4_tlbsel_q[1]) & ex4_tlbsel_q[0]) & (~((ex5_deratwe | ex6_deratwe) | ex7_deratwe)))
    ex5_fir_parerr_d_2_2 <= (((((ex4_ttype_q[11] & (~ex4_ws_q[1])) & (~ex4_ws_q[0])) & ex4_tlbsel_q[1]) & ex4_tlbsel_q[0]) & (~((ex5_deratwe | ex6_deratwe) | ex7_deratwe)))
    ex5_fir_parerr_d <= cat(ex4_valid, ex5_fir_parerr_d_2_2, ex5_fir_parerr_d_1_1, ex5_fir_parerr_d_0_0)
    _ex5_deen_d_4_0_218 = (((ex4_ttype_q[9] == lit(1, width: 1)) | (ex4_ttype_q[7] == lit(1, width: 1))) | (ex4_ttype_q[6] == lit(1, width: 1)))
    _ex5_deen_d_4_0_219 = (((ex4_ws_q == lit(0, width: 2)) | (ex4_ws_q == lit(1, width: 2))) | (ex4_ws_q == lit(2, width: 2)))
    _ex5_deen_d_4_0_220 = (((ex4_ttype_q[11] == lit(1, width: 1)) & _ex5_deen_d_4_0_219) & (ex4_tlbsel_q == lit(3, width: 2)))
    ex5_deen_d_4_0 <= mux(_ex5_deen_d_4_0_218, ex4_first_hit_entry, mux(_ex5_deen_d_4_0_220, ex4_ra_entry_q, lit(0, width: 5)))
    _ex5_deen_d_5_5_221 = (((ex4_ttype_q[7] == lit(1, width: 1)) | (ex4_ttype_q[6] == lit(1, width: 1))) & (ex4_multihit_enab == lit(1, width: 1)))
    ex5_deen_d_5_5 <= mux(_ex5_deen_d_5_5_221, (ex4_multihit_q & ex4_valid), lit(0, width: 1))
    ex5_deen_d <= cat(ex5_deen_d_5_5, ex5_deen_d_4_0)
    ex6_deen_d_4_0 <= ex5_deen_q[4..0]
    ex6_deen_d_5_5 <= ((ex5_deen_q[5] & (~cp_flush_q)) | ((ex5_fir_parerr_q[3] & (~cp_flush_q)) & ex5_fir_parerr_enab.replicate(1)))
    ex6_deen_d <= cat(ex6_deen_d_5_5, ex6_deen_d_4_0)
    ex3_dsi_d_1_0 <= cat(ex2_valid, ex2_valid)
    ex3_dsi_d_2_2 <= ((((ex2_ttype_q[7] & (~ex2_ttype_q[3])) & (~ex2_ttype_q[2])) & mmucr1_q[8]) & (~ccr2_frat_paranoia_q[2]))
    ex3_dsi_d_3_3 <= ((((ex2_ttype_q[6] & (~ex2_ttype_q[3])) & (~ex2_ttype_q[2])) & mmucr1_q[7]) & (~ccr2_frat_paranoia_q[2]))
    ex3_dsi_d_4_4 <= ((((ex2_ttype_q[7] & ex2_ttype_q[3]) & (~ex2_ttype_q[2])) & (~ex2_state_q[3])) & (~ccr2_frat_paranoia_q[2]))
    ex3_dsi_d_5_5 <= ((((ex2_ttype_q[7] & (~ex2_ttype_q[3])) & (~ex2_ttype_q[2])) & (~ex2_state_q[3])) & (~ccr2_frat_paranoia_q[2]))
    ex3_dsi_d_6_6 <= ((((ex2_ttype_q[6] & (~ex2_ttype_q[3])) & (~ex2_ttype_q[2])) & (~ex2_state_q[3])) & (~ccr2_frat_paranoia_q[2]))
    ex3_dsi_d_7_7 <= ((((ex2_ttype_q[7] & ex2_ttype_q[3]) & (~ex2_ttype_q[2])) & ex2_state_q[3]) & (~ccr2_frat_paranoia_q[2]))
    ex3_dsi_d_8_8 <= ((((ex2_ttype_q[7] & (~ex2_ttype_q[3])) & (~ex2_ttype_q[2])) & ex2_state_q[3]) & (~ccr2_frat_paranoia_q[2]))
    ex3_dsi_d_9_9 <= ((((ex2_ttype_q[6] & (~ex2_ttype_q[3])) & (~ex2_ttype_q[2])) & ex2_state_q[3]) & (~ccr2_frat_paranoia_q[2]))
    ex3_dsi_d <= cat(
      ex3_dsi_d_9_9, ex3_dsi_d_8_8, ex3_dsi_d_7_7, ex3_dsi_d_6_6, ex3_dsi_d_5_5, ex3_dsi_d_4_4,
      ex3_dsi_d_3_3, ex3_dsi_d_2_2, ex3_dsi_d_1_0
    )
    ex4_dsi_d_1_0 <= (ex3_dsi_q[1..0] & (~(cat(cp_flush_q, cp_flush_q) | cat(ex3_strg_noop, ex3_strg_noop))))
    ex4_dsi_d_9_2 <= ex3_dsi_q[9..2]
    ex4_dsi_d <= cat(ex4_dsi_d_9_2, ex4_dsi_d_1_0)
    ex4_dsi_0_0 <= (ex4_dsi_q[2] & (~ex4_array_cmp_data_q[37]))
    ex4_dsi_1_1 <= (ex4_dsi_q[3] & (~ex4_array_cmp_data_q[36]))
    ex4_dsi_2_2 <= ((ex4_dsi_q[4] & (~ex4_array_cmp_data_q[21])) & (~ex4_array_cmp_data_q[17]))
    ex4_dsi_3_3 <= (ex4_dsi_q[5] & (~ex4_array_cmp_data_q[17]))
    ex4_dsi_4_4 <= (ex4_dsi_q[6] & (~ex4_array_cmp_data_q[19]))
    ex4_dsi_5_5 <= ((ex4_dsi_q[7] & (~ex4_array_cmp_data_q[22])) & (~ex4_array_cmp_data_q[18]))
    ex4_dsi_6_6 <= (ex4_dsi_q[8] & (~ex4_array_cmp_data_q[18]))
    ex4_dsi_7_7 <= (ex4_dsi_q[9] & (~ex4_array_cmp_data_q[20]))
    ex4_dsi <= cat(
      ex4_dsi_7_7, ex4_dsi_6_6, ex4_dsi_5_5, ex4_dsi_4_4, ex4_dsi_3_3, ex4_dsi_2_2, ex4_dsi_1_1,
      ex4_dsi_0_0
    )
    ex3_noop_touch_d_1_0 <= cat(ex2_valid, ex2_valid)
    ex3_noop_touch_d_2_2 <= ((ex2_ttype_q[7] & ex2_ttype_q[3]) & ex2_ttype_q[2])
    ex3_noop_touch_d_3_3 <= (((ex2_ttype_q[6] & (~ex2_ttype_q[3])) & ex2_ttype_q[2]) & (~ex2_state_q[3]))
    ex3_noop_touch_d_4_4 <= (((ex2_ttype_q[6] & (~ex2_ttype_q[3])) & ex2_ttype_q[2]) & ex2_state_q[3])
    ex3_noop_touch_d_5_5 <= (((ex2_ttype_q[7] & (~ex2_ttype_q[3])) & ex2_ttype_q[2]) & (~ex2_state_q[3]))
    ex3_noop_touch_d_6_6 <= (((ex2_ttype_q[7] & (~ex2_ttype_q[3])) & ex2_ttype_q[2]) & ex2_state_q[3])
    ex3_noop_touch_d_7_7 <= ((ex2_ttype_q[7] | ex2_ttype_q[6]) & ex2_ttype_q[2])
    ex3_noop_touch_d_8_8 <= ((ex2_ttype_q[7] | ex2_ttype_q[6]) & ex2_ttype_q[2])
    ex3_noop_touch_d_9_9 <= ((ex2_ttype_q[7] | ex2_ttype_q[6]) & ex2_ttype_q[2])
    ex3_noop_touch_d <= cat(
      ex3_noop_touch_d_9_9, ex3_noop_touch_d_8_8, ex3_noop_touch_d_7_7, ex3_noop_touch_d_6_6,
      ex3_noop_touch_d_5_5, ex3_noop_touch_d_4_4, ex3_noop_touch_d_3_3, ex3_noop_touch_d_2_2,
      ex3_noop_touch_d_1_0
    )
    ex4_noop_touch_d_1_0 <= (ex3_noop_touch_q[1..0] & (~(cat(cp_flush_q, cp_flush_q) | cat(ex3_strg_noop, ex3_strg_noop))))
    ex4_noop_touch_d_8_2 <= ex3_noop_touch_q[8..2]
    ex4_noop_touch_d_9_9 <= (ex3_noop_touch_q[9] & (~cam_hit))
    ex4_noop_touch_d <= cat(ex4_noop_touch_d_9_9, ex4_noop_touch_d_8_2, ex4_noop_touch_d_1_0)
    ex4_noop_touch_0_0 <= ex4_noop_touch_q[2]
    ex4_noop_touch_1_1 <= (ex4_noop_touch_q[3] & (~ex4_array_cmp_data_q[19]))
    ex4_noop_touch_2_2 <= (ex4_noop_touch_q[4] & (~ex4_array_cmp_data_q[20]))
    ex4_noop_touch_3_3 <= (ex4_noop_touch_q[5] & (~ex4_array_cmp_data_q[17]))
    ex4_noop_touch_4_4 <= (ex4_noop_touch_q[6] & (~ex4_array_cmp_data_q[18]))
    ex4_noop_touch <= cat(
      ex4_noop_touch_4_4, ex4_noop_touch_3_3, ex4_noop_touch_2_2, ex4_noop_touch_1_1,
      ex4_noop_touch_0_0
    )
    _snoop_val_d_0_0_222 = (((tlb_rel_val_q[0] == lit(1, width: 1)) | (epsc_wr_q[0] == lit(1, width: 1))) | (eplc_wr_q[0] == lit(1, width: 1)))
    snoop_val_d_0_0 <= mux((_snoop_val_d_0_0_222 | (snoop_val_q[1] == lit(0, width: 1))), lit(0, width: 1), snoop_val_q[2])
    snoop_val_d_1_1 <= (~ex1_binv_val_q)
    _snoop_val_d_2_2_223 = (((tlb_rel_val_q[0] == lit(0, width: 1)) & (epsc_wr_q[0] == lit(0, width: 1))) & (eplc_wr_q[0] == lit(0, width: 1)))
    _snoop_val_d_2_2_224 = mux((_snoop_val_d_2_2_223 & (snoop_val_q[1] == lit(1, width: 1))), lit(0, width: 1), snoop_val_q[2])
    snoop_val_d_2_2 <= mux((snoop_val_q[2] == lit(0, width: 1)), ex1_snoop_val_q, _snoop_val_d_2_2_224)
    snoop_val_d <= cat(snoop_val_d_2_2, snoop_val_d_1_1, snoop_val_d_0_0)
    _rpn_holdreg_d_11_0_225 = (((ex2_valid_op_q == lit(1, width: 1)) & (ex2_ttype_q[10] == lit(1, width: 1))) & (ex2_ws_q == lit(1, width: 2)))
    _rpn_holdreg_d_11_0_226 = ((_rpn_holdreg_d_11_0_225 & (ex2_tlbsel_q == lit(3, width: 2))) & (ex2_state_q[0] == lit(1, width: 1)))
    _rpn_holdreg_d_11_0_227 = (((ex2_valid_op_q == lit(1, width: 1)) & (ex2_ttype_q[10] == lit(1, width: 1))) & (ex2_ws_q == lit(2, width: 2)))
    _rpn_holdreg_d_11_0_228 = ((_rpn_holdreg_d_11_0_227 & (ex2_tlbsel_q == lit(3, width: 2))) & (ex2_state_q[0] == lit(0, width: 1)))
    rpn_holdreg_d_11_0 <= mux(_rpn_holdreg_d_11_0_226, ex2_data_in_q[11..0], mux(_rpn_holdreg_d_11_0_228, ex2_data_in_q[11..0], rpn_holdreg_q[11..0]))
    _rpn_holdreg_d_31_12_229 = ((_rpn_holdreg_d_11_0_225 & (ex2_tlbsel_q == lit(3, width: 2))) & (ex2_state_q[0] == lit(0, width: 1)))
    rpn_holdreg_d_31_12 <= mux(_rpn_holdreg_d_11_0_226, ex2_data_in_q[31..12], mux(_rpn_holdreg_d_31_12_229, ex2_data_in_q[31..12], rpn_holdreg_q[31..12]))
    rpn_holdreg_d_43_32 <= mux(_rpn_holdreg_d_11_0_226, ex2_data_in_q[43..32], mux(_rpn_holdreg_d_31_12_229, ex2_data_in_q[11..0], rpn_holdreg_q[43..32]))
    rpn_holdreg_d_63_44 <= mux(_rpn_holdreg_d_11_0_226, ex2_data_in_q[63..44], mux(_rpn_holdreg_d_11_0_228, ex2_data_in_q[31..12], rpn_holdreg_q[63..44]))
    rpn_holdreg_d <= cat(rpn_holdreg_d_63_44, rpn_holdreg_d_43_32, rpn_holdreg_d_31_12, rpn_holdreg_d_11_0)
    ex3_epn_d_0_0 <= dir_derat_ex2_epn_nonarr[0]
    ex3_epn_d_1_1 <= dir_derat_ex2_epn_nonarr[1]
    ex3_epn_d_2_2 <= dir_derat_ex2_epn_nonarr[2]
    ex3_epn_d_3_3 <= dir_derat_ex2_epn_nonarr[3]
    ex3_epn_d_4_4 <= dir_derat_ex2_epn_nonarr[4]
    ex3_epn_d_5_5 <= dir_derat_ex2_epn_nonarr[5]
    ex3_epn_d_6_6 <= dir_derat_ex2_epn_nonarr[6]
    ex3_epn_d_7_7 <= dir_derat_ex2_epn_nonarr[7]
    ex3_epn_d_8_8 <= dir_derat_ex2_epn_nonarr[8]
    ex3_epn_d_9_9 <= dir_derat_ex2_epn_nonarr[9]
    ex3_epn_d_10_10 <= dir_derat_ex2_epn_nonarr[10]
    ex3_epn_d_11_11 <= dir_derat_ex2_epn_nonarr[11]
    ex3_epn_d_12_12 <= dir_derat_ex2_epn_nonarr[12]
    ex3_epn_d_13_13 <= dir_derat_ex2_epn_nonarr[13]
    ex3_epn_d_14_14 <= dir_derat_ex2_epn_nonarr[14]
    ex3_epn_d_15_15 <= dir_derat_ex2_epn_nonarr[15]
    ex3_epn_d_16_16 <= dir_derat_ex2_epn_nonarr[16]
    ex3_epn_d_17_17 <= dir_derat_ex2_epn_nonarr[17]
    ex3_epn_d_18_18 <= dir_derat_ex2_epn_nonarr[18]
    ex3_epn_d_19_19 <= dir_derat_ex2_epn_nonarr[19]
    ex3_epn_d_20_20 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[20])
    ex3_epn_d_21_21 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[21])
    ex3_epn_d_22_22 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[22])
    ex3_epn_d_23_23 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[23])
    ex3_epn_d_24_24 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[24])
    ex3_epn_d_25_25 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[25])
    ex3_epn_d_26_26 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[26])
    ex3_epn_d_27_27 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[27])
    ex3_epn_d_28_28 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[28])
    ex3_epn_d_29_29 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[29])
    ex3_epn_d_30_30 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[30])
    ex3_epn_d_31_31 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[31])
    ex3_epn_d_32_32 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[32])
    ex3_epn_d_33_33 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[33])
    ex3_epn_d_34_34 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[34])
    ex3_epn_d_35_35 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[35])
    ex3_epn_d_36_36 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[36])
    ex3_epn_d_37_37 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[37])
    ex3_epn_d_38_38 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[38])
    ex3_epn_d_39_39 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[39])
    ex3_epn_d_40_40 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[40])
    ex3_epn_d_41_41 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[41])
    ex3_epn_d_42_42 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[42])
    ex3_epn_d_43_43 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[43])
    ex3_epn_d_44_44 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[44])
    ex3_epn_d_45_45 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[45])
    ex3_epn_d_46_46 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[46])
    ex3_epn_d_47_47 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[47])
    ex3_epn_d_48_48 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[48])
    ex3_epn_d_49_49 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[49])
    ex3_epn_d_50_50 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[50])
    ex3_epn_d_51_51 <= (ex2_state_q[0] & dir_derat_ex2_epn_nonarr[51])
    ex3_epn_d <= cat(
      ex3_epn_d_51_51, ex3_epn_d_50_50, ex3_epn_d_49_49, ex3_epn_d_48_48, ex3_epn_d_47_47,
      ex3_epn_d_46_46, ex3_epn_d_45_45, ex3_epn_d_44_44, ex3_epn_d_43_43, ex3_epn_d_42_42,
      ex3_epn_d_41_41, ex3_epn_d_40_40, ex3_epn_d_39_39, ex3_epn_d_38_38, ex3_epn_d_37_37,
      ex3_epn_d_36_36, ex3_epn_d_35_35, ex3_epn_d_34_34, ex3_epn_d_33_33, ex3_epn_d_32_32,
      ex3_epn_d_31_31, ex3_epn_d_30_30, ex3_epn_d_29_29, ex3_epn_d_28_28, ex3_epn_d_27_27,
      ex3_epn_d_26_26, ex3_epn_d_25_25, ex3_epn_d_24_24, ex3_epn_d_23_23, ex3_epn_d_22_22,
      ex3_epn_d_21_21, ex3_epn_d_20_20, ex3_epn_d_19_19, ex3_epn_d_18_18, ex3_epn_d_17_17,
      ex3_epn_d_16_16, ex3_epn_d_15_15, ex3_epn_d_14_14, ex3_epn_d_13_13, ex3_epn_d_12_12,
      ex3_epn_d_11_11, ex3_epn_d_10_10, ex3_epn_d_9_9, ex3_epn_d_8_8, ex3_epn_d_7_7, ex3_epn_d_6_6,
      ex3_epn_d_5_5, ex3_epn_d_4_4, ex3_epn_d_3_3, ex3_epn_d_2_2, ex3_epn_d_1_1, ex3_epn_d_0_0
    )
    lru_update_event_d_0_0 <= (lru_update_event_q[1] | (lru_update_event_q[5] & cam_hit))
    _lru_update_event_d_1_1_230 = (((tlb_rel_data_q[66] & reduce_or(tlb_rel_val_q[4..1])) & tlb_rel_val_q[0]) | (snoop_val_q[2] & snoop_val_q[1]))
    _lru_update_event_d_1_1_231 = (((reduce_or(ex2_valid_op_q) & ex2_ttype_q[10]) & (ex2_ws_q == lit(0, width: 2))) & (ex2_tlbsel_q == lit(3, width: 2)))
    lru_update_event_d_1_1 <= ((_lru_update_event_d_1_1_230 | csinv_complete) | (_lru_update_event_d_1_1_231 & (lru_way_encode == ex2_ra_entry_q)))
    lru_update_event_d_2_2 <= (lru_update_event_q[5] & cam_hit)
    lru_update_event_d_3_3 <= (lru_update_event_q[8] | lru_update_event_q[7])
    lru_update_event_d_4_4 <= (lru_update_event_q[9] | lru_update_event_q[6])
    lru_update_event_d_5_5 <= (reduce_or(ex2_valid) & reduce_or(ex2_ttype_q[7..6]))
    lru_update_event_d_6_6 <= (_lru_update_event_d_1_1_231 & (lru_way_encode == ex2_ra_entry_q))
    lru_update_event_d_8_8 <= (snoop_val_q[2] & snoop_val_q[1])
    lru_update_event_d_9_9 <= ((tlb_rel_data_q[66] & reduce_or(tlb_rel_val_q[4..1])) & tlb_rel_val_q[0])
    lru_update_event_d <= cat(
      lru_update_event_d_9_9, lru_update_event_d_8_8, csinv_complete, lru_update_event_d_6_6,
      lru_update_event_d_5_5, lru_update_event_d_4_4, lru_update_event_d_3_3, lru_update_event_d_2_2,
      lru_update_event_d_1_1, lru_update_event_d_0_0
    )
    _lru_d_0_0_232 = (((ex2_deratwe_ws3 == lit(1, width: 1)) & (mmucr1_q[9] == lit(0, width: 1))) | (flash_invalidate == lit(1, width: 1)))
    _lru_d_0_0_233 = (((lru_reset_vec_0_0 == lit(1, width: 1)) & (lru_op_vec_0_0 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_0_0_234 = (((lru_set_vec_0_0 == lit(1, width: 1)) & (lru_op_vec_0_0 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_0_0_235 = mux((_lru_d_0_0_233 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_0_0_234 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[0]))
    lru_d_0_0 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_0_0_235)
    _lru_d_1_1_236 = (((lru_reset_vec_1_1 == lit(1, width: 1)) & (lru_op_vec_1_1 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_1_1_237 = (((lru_set_vec_1_1 == lit(1, width: 1)) & (lru_op_vec_1_1 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_1_1_238 = mux((_lru_d_1_1_236 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_1_1_237 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[1]))
    lru_d_1_1 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_1_1_238)
    _lru_d_2_2_239 = (((lru_reset_vec_2_2 == lit(1, width: 1)) & (lru_op_vec_2_2 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_2_2_240 = (((lru_set_vec_2_2 == lit(1, width: 1)) & (lru_op_vec_2_2 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_2_2_241 = mux((_lru_d_2_2_239 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_2_2_240 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[2]))
    lru_d_2_2 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_2_2_241)
    _lru_d_3_3_242 = (((lru_reset_vec_3_3 == lit(1, width: 1)) & (lru_op_vec_3_3 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_3_3_243 = (((lru_set_vec_3_3 == lit(1, width: 1)) & (lru_op_vec_3_3 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_3_3_244 = mux((_lru_d_3_3_242 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_3_3_243 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[3]))
    lru_d_3_3 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_3_3_244)
    _lru_d_4_4_245 = (((lru_reset_vec_4_4 == lit(1, width: 1)) & (lru_op_vec_4_4 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_4_4_246 = (((lru_set_vec_4_4 == lit(1, width: 1)) & (lru_op_vec_4_4 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_4_4_247 = mux((_lru_d_4_4_245 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_4_4_246 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[4]))
    lru_d_4_4 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_4_4_247)
    _lru_d_5_5_248 = (((lru_reset_vec_5_5 == lit(1, width: 1)) & (lru_op_vec_5_5 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_5_5_249 = (((lru_set_vec_5_5 == lit(1, width: 1)) & (lru_op_vec_5_5 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_5_5_250 = mux((_lru_d_5_5_248 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_5_5_249 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[5]))
    lru_d_5_5 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_5_5_250)
    _lru_d_6_6_251 = (((lru_reset_vec_6_6 == lit(1, width: 1)) & (lru_op_vec_6_6 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_6_6_252 = (((lru_set_vec_6_6 == lit(1, width: 1)) & (lru_op_vec_6_6 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_6_6_253 = mux((_lru_d_6_6_251 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_6_6_252 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[6]))
    lru_d_6_6 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_6_6_253)
    _lru_d_7_7_254 = (((lru_reset_vec_7_7 == lit(1, width: 1)) & (lru_op_vec_7_7 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_7_7_255 = (((lru_set_vec_7_7 == lit(1, width: 1)) & (lru_op_vec_7_7 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_7_7_256 = mux((_lru_d_7_7_254 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_7_7_255 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[7]))
    lru_d_7_7 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_7_7_256)
    _lru_d_8_8_257 = (((lru_reset_vec_8_8 == lit(1, width: 1)) & (lru_op_vec_8_8 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_8_8_258 = (((lru_set_vec_8_8 == lit(1, width: 1)) & (lru_op_vec_8_8 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_8_8_259 = mux((_lru_d_8_8_257 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_8_8_258 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[8]))
    lru_d_8_8 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_8_8_259)
    _lru_d_9_9_260 = (((lru_reset_vec_9_9 == lit(1, width: 1)) & (lru_op_vec_9_9 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_9_9_261 = (((lru_set_vec_9_9 == lit(1, width: 1)) & (lru_op_vec_9_9 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_9_9_262 = mux((_lru_d_9_9_260 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_9_9_261 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[9]))
    lru_d_9_9 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_9_9_262)
    _lru_d_10_10_263 = (((lru_reset_vec_10_10 == lit(1, width: 1)) & (lru_op_vec_10_10 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_10_10_264 = (((lru_set_vec_10_10 == lit(1, width: 1)) & (lru_op_vec_10_10 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_10_10_265 = mux((_lru_d_10_10_263 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_10_10_264 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[10]))
    lru_d_10_10 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_10_10_265)
    _lru_d_11_11_266 = (((lru_reset_vec_11_11 == lit(1, width: 1)) & (lru_op_vec_11_11 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_11_11_267 = (((lru_set_vec_11_11 == lit(1, width: 1)) & (lru_op_vec_11_11 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_11_11_268 = mux((_lru_d_11_11_266 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_11_11_267 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[11]))
    lru_d_11_11 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_11_11_268)
    _lru_d_12_12_269 = (((lru_reset_vec_12_12 == lit(1, width: 1)) & (lru_op_vec_12_12 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_12_12_270 = (((lru_set_vec_12_12 == lit(1, width: 1)) & (lru_op_vec_12_12 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_12_12_271 = mux((_lru_d_12_12_269 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_12_12_270 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[12]))
    lru_d_12_12 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_12_12_271)
    _lru_d_13_13_272 = (((lru_reset_vec_13_13 == lit(1, width: 1)) & (lru_op_vec_13_13 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_13_13_273 = (((lru_set_vec_13_13 == lit(1, width: 1)) & (lru_op_vec_13_13 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_13_13_274 = mux((_lru_d_13_13_272 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_13_13_273 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[13]))
    lru_d_13_13 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_13_13_274)
    _lru_d_14_14_275 = (((lru_reset_vec_14_14 == lit(1, width: 1)) & (lru_op_vec_14_14 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_14_14_276 = (((lru_set_vec_14_14 == lit(1, width: 1)) & (lru_op_vec_14_14 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_14_14_277 = mux((_lru_d_14_14_275 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_14_14_276 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[14]))
    lru_d_14_14 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_14_14_277)
    _lru_d_15_15_278 = (((lru_reset_vec_15_15 == lit(1, width: 1)) & (lru_op_vec_15_15 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_15_15_279 = (((lru_set_vec_15_15 == lit(1, width: 1)) & (lru_op_vec_15_15 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_15_15_280 = mux((_lru_d_15_15_278 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_15_15_279 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[15]))
    lru_d_15_15 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_15_15_280)
    _lru_d_16_16_281 = (((lru_reset_vec_16_16 == lit(1, width: 1)) & (lru_op_vec_16_16 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_16_16_282 = (((lru_set_vec_16_16 == lit(1, width: 1)) & (lru_op_vec_16_16 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_16_16_283 = mux((_lru_d_16_16_281 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_16_16_282 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[16]))
    lru_d_16_16 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_16_16_283)
    _lru_d_17_17_284 = (((lru_reset_vec_17_17 == lit(1, width: 1)) & (lru_op_vec_17_17 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_17_17_285 = (((lru_set_vec_17_17 == lit(1, width: 1)) & (lru_op_vec_17_17 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_17_17_286 = mux((_lru_d_17_17_284 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_17_17_285 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[17]))
    lru_d_17_17 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_17_17_286)
    _lru_d_18_18_287 = (((lru_reset_vec_18_18 == lit(1, width: 1)) & (lru_op_vec_18_18 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_18_18_288 = (((lru_set_vec_18_18 == lit(1, width: 1)) & (lru_op_vec_18_18 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_18_18_289 = mux((_lru_d_18_18_287 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_18_18_288 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[18]))
    lru_d_18_18 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_18_18_289)
    _lru_d_19_19_290 = (((lru_reset_vec_19_19 == lit(1, width: 1)) & (lru_op_vec_19_19 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_19_19_291 = (((lru_set_vec_19_19 == lit(1, width: 1)) & (lru_op_vec_19_19 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_19_19_292 = mux((_lru_d_19_19_290 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_19_19_291 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[19]))
    lru_d_19_19 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_19_19_292)
    _lru_d_20_20_293 = (((lru_reset_vec_20_20 == lit(1, width: 1)) & (lru_op_vec_20_20 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_20_20_294 = (((lru_set_vec_20_20 == lit(1, width: 1)) & (lru_op_vec_20_20 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_20_20_295 = mux((_lru_d_20_20_293 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_20_20_294 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[20]))
    lru_d_20_20 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_20_20_295)
    _lru_d_21_21_296 = (((lru_reset_vec_21_21 == lit(1, width: 1)) & (lru_op_vec_21_21 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_21_21_297 = (((lru_set_vec_21_21 == lit(1, width: 1)) & (lru_op_vec_21_21 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_21_21_298 = mux((_lru_d_21_21_296 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_21_21_297 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[21]))
    lru_d_21_21 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_21_21_298)
    _lru_d_22_22_299 = (((lru_reset_vec_22_22 == lit(1, width: 1)) & (lru_op_vec_22_22 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_22_22_300 = (((lru_set_vec_22_22 == lit(1, width: 1)) & (lru_op_vec_22_22 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_22_22_301 = mux((_lru_d_22_22_299 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_22_22_300 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[22]))
    lru_d_22_22 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_22_22_301)
    _lru_d_23_23_302 = (((lru_reset_vec_23_23 == lit(1, width: 1)) & (lru_op_vec_23_23 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_23_23_303 = (((lru_set_vec_23_23 == lit(1, width: 1)) & (lru_op_vec_23_23 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_23_23_304 = mux((_lru_d_23_23_302 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_23_23_303 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[23]))
    lru_d_23_23 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_23_23_304)
    _lru_d_24_24_305 = (((lru_reset_vec_24_24 == lit(1, width: 1)) & (lru_op_vec_24_24 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_24_24_306 = (((lru_set_vec_24_24 == lit(1, width: 1)) & (lru_op_vec_24_24 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_24_24_307 = mux((_lru_d_24_24_305 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_24_24_306 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[24]))
    lru_d_24_24 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_24_24_307)
    _lru_d_25_25_308 = (((lru_reset_vec_25_25 == lit(1, width: 1)) & (lru_op_vec_25_25 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_25_25_309 = (((lru_set_vec_25_25 == lit(1, width: 1)) & (lru_op_vec_25_25 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_25_25_310 = mux((_lru_d_25_25_308 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_25_25_309 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[25]))
    lru_d_25_25 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_25_25_310)
    _lru_d_26_26_311 = (((lru_reset_vec_26_26 == lit(1, width: 1)) & (lru_op_vec_26_26 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_26_26_312 = (((lru_set_vec_26_26 == lit(1, width: 1)) & (lru_op_vec_26_26 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_26_26_313 = mux((_lru_d_26_26_311 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_26_26_312 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[26]))
    lru_d_26_26 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_26_26_313)
    _lru_d_27_27_314 = (((lru_reset_vec_27_27 == lit(1, width: 1)) & (lru_op_vec_27_27 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_27_27_315 = (((lru_set_vec_27_27 == lit(1, width: 1)) & (lru_op_vec_27_27 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_27_27_316 = mux((_lru_d_27_27_314 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_27_27_315 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[27]))
    lru_d_27_27 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_27_27_316)
    _lru_d_28_28_317 = (((lru_reset_vec_28_28 == lit(1, width: 1)) & (lru_op_vec_28_28 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_28_28_318 = (((lru_set_vec_28_28 == lit(1, width: 1)) & (lru_op_vec_28_28 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_28_28_319 = mux((_lru_d_28_28_317 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_28_28_318 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[28]))
    lru_d_28_28 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_28_28_319)
    _lru_d_29_29_320 = (((lru_reset_vec_29_29 == lit(1, width: 1)) & (lru_op_vec_29_29 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_29_29_321 = (((lru_set_vec_29_29 == lit(1, width: 1)) & (lru_op_vec_29_29 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_29_29_322 = mux((_lru_d_29_29_320 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_29_29_321 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[29]))
    lru_d_29_29 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_29_29_322)
    _lru_d_30_30_323 = (((lru_reset_vec_30_30 == lit(1, width: 1)) & (lru_op_vec_30_30 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_30_30_324 = (((lru_set_vec_30_30 == lit(1, width: 1)) & (lru_op_vec_30_30 == lit(0, width: 1))) & (lru_update_event_q[0] == lit(1, width: 1)))
    _lru_d_30_30_325 = mux((_lru_d_30_30_323 & (mmucr1_q[9] == lit(0, width: 1))), lit(0, width: 1), mux((_lru_d_30_30_324 & (mmucr1_q[9] == lit(0, width: 1))), lit(1, width: 1), lru_q[30]))
    lru_d_30_30 <= mux(_lru_d_0_0_232, lit(0, width: 1), _lru_d_30_30_325)
    lru_d <= cat(
      lru_d_30_30, lru_d_29_29, lru_d_28_28, lru_d_27_27, lru_d_26_26, lru_d_25_25, lru_d_24_24,
      lru_d_23_23, lru_d_22_22, lru_d_21_21, lru_d_20_20, lru_d_19_19, lru_d_18_18, lru_d_17_17,
      lru_d_16_16, lru_d_15_15, lru_d_14_14, lru_d_13_13, lru_d_12_12, lru_d_11_11, lru_d_10_10,
      lru_d_9_9, lru_d_8_8, lru_d_7_7, lru_d_6_6, lru_d_5_5, lru_d_4_4, lru_d_3_3, lru_d_2_2,
      lru_d_1_1, lru_d_0_0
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
    lru_eff_15_15 <= ((lru_vp_vec_15_15 & lru_op_vec_15_15) | (lru_q[15] & (~lru_op_vec_15_15)))
    lru_eff_16_16 <= ((lru_vp_vec_16_16 & lru_op_vec_16_16) | (lru_q[16] & (~lru_op_vec_16_16)))
    lru_eff_17_17 <= ((lru_vp_vec_17_17 & lru_op_vec_17_17) | (lru_q[17] & (~lru_op_vec_17_17)))
    lru_eff_18_18 <= ((lru_vp_vec_18_18 & lru_op_vec_18_18) | (lru_q[18] & (~lru_op_vec_18_18)))
    lru_eff_19_19 <= ((lru_vp_vec_19_19 & lru_op_vec_19_19) | (lru_q[19] & (~lru_op_vec_19_19)))
    lru_eff_20_20 <= ((lru_vp_vec_20_20 & lru_op_vec_20_20) | (lru_q[20] & (~lru_op_vec_20_20)))
    lru_eff_21_21 <= ((lru_vp_vec_21_21 & lru_op_vec_21_21) | (lru_q[21] & (~lru_op_vec_21_21)))
    lru_eff_22_22 <= ((lru_vp_vec_22_22 & lru_op_vec_22_22) | (lru_q[22] & (~lru_op_vec_22_22)))
    lru_eff_23_23 <= ((lru_vp_vec_23_23 & lru_op_vec_23_23) | (lru_q[23] & (~lru_op_vec_23_23)))
    lru_eff_24_24 <= ((lru_vp_vec_24_24 & lru_op_vec_24_24) | (lru_q[24] & (~lru_op_vec_24_24)))
    lru_eff_25_25 <= ((lru_vp_vec_25_25 & lru_op_vec_25_25) | (lru_q[25] & (~lru_op_vec_25_25)))
    lru_eff_26_26 <= ((lru_vp_vec_26_26 & lru_op_vec_26_26) | (lru_q[26] & (~lru_op_vec_26_26)))
    lru_eff_27_27 <= ((lru_vp_vec_27_27 & lru_op_vec_27_27) | (lru_q[27] & (~lru_op_vec_27_27)))
    lru_eff_28_28 <= ((lru_vp_vec_28_28 & lru_op_vec_28_28) | (lru_q[28] & (~lru_op_vec_28_28)))
    lru_eff_29_29 <= ((lru_vp_vec_29_29 & lru_op_vec_29_29) | (lru_q[29] & (~lru_op_vec_29_29)))
    lru_eff_30_30 <= ((lru_vp_vec_30_30 & lru_op_vec_30_30) | (lru_q[30] & (~lru_op_vec_30_30)))
    lru_eff <= cat(
      lru_eff_30_30, lru_eff_29_29, lru_eff_28_28, lru_eff_27_27, lru_eff_26_26, lru_eff_25_25,
      lru_eff_24_24, lru_eff_23_23, lru_eff_22_22, lru_eff_21_21, lru_eff_20_20, lru_eff_19_19,
      lru_eff_18_18, lru_eff_17_17, lru_eff_16_16, lru_eff_15_15, lru_eff_14_14, lru_eff_13_13,
      lru_eff_12_12, lru_eff_11_11, lru_eff_10_10, lru_eff_9_9, lru_eff_8_8, lru_eff_7_7, lru_eff_6_6,
      lru_eff_5_5, lru_eff_4_4, lru_eff_3_3, lru_eff_2_2, lru_eff_1_1, lru_eff_0_0
    )
    lru_op_vec_0_0 <= (lru_rmt_vec[1] ^ lru_rmt_vec[0])
    lru_op_vec_1_1 <= (lru_rmt_vec[3] ^ lru_rmt_vec[2])
    lru_op_vec_2_2 <= (lru_rmt_vec[5] ^ lru_rmt_vec[4])
    lru_op_vec_3_3 <= (lru_rmt_vec[7] ^ lru_rmt_vec[6])
    lru_op_vec_4_4 <= (lru_rmt_vec[9] ^ lru_rmt_vec[8])
    lru_op_vec_5_5 <= (lru_rmt_vec[11] ^ lru_rmt_vec[10])
    lru_op_vec_6_6 <= (lru_rmt_vec[13] ^ lru_rmt_vec[12])
    lru_op_vec_7_7 <= (lru_rmt_vec[15] ^ lru_rmt_vec[14])
    lru_op_vec_8_8 <= (lru_rmt_vec[17] ^ lru_rmt_vec[16])
    lru_op_vec_9_9 <= (lru_rmt_vec[19] ^ lru_rmt_vec[18])
    lru_op_vec_10_10 <= (lru_rmt_vec[21] ^ lru_rmt_vec[20])
    lru_op_vec_11_11 <= (lru_rmt_vec[23] ^ lru_rmt_vec[22])
    lru_op_vec_12_12 <= (lru_rmt_vec[25] ^ lru_rmt_vec[24])
    lru_op_vec_13_13 <= (lru_rmt_vec[27] ^ lru_rmt_vec[26])
    lru_op_vec_14_14 <= (lru_rmt_vec[29] ^ lru_rmt_vec[28])
    lru_op_vec_15_15 <= (lru_rmt_vec[31] ^ lru_rmt_vec[30])
    lru_op_vec_16_16 <= ((lru_rmt_vec[3] | lru_rmt_vec[2]) ^ (lru_rmt_vec[1] | lru_rmt_vec[0]))
    lru_op_vec_17_17 <= ((lru_rmt_vec[7] | lru_rmt_vec[6]) ^ (lru_rmt_vec[5] | lru_rmt_vec[4]))
    lru_op_vec_18_18 <= ((lru_rmt_vec[11] | lru_rmt_vec[10]) ^ (lru_rmt_vec[9] | lru_rmt_vec[8]))
    lru_op_vec_19_19 <= ((lru_rmt_vec[15] | lru_rmt_vec[14]) ^ (lru_rmt_vec[13] | lru_rmt_vec[12]))
    lru_op_vec_20_20 <= ((lru_rmt_vec[19] | lru_rmt_vec[18]) ^ (lru_rmt_vec[17] | lru_rmt_vec[16]))
    lru_op_vec_21_21 <= ((lru_rmt_vec[23] | lru_rmt_vec[22]) ^ (lru_rmt_vec[21] | lru_rmt_vec[20]))
    lru_op_vec_22_22 <= ((lru_rmt_vec[27] | lru_rmt_vec[26]) ^ (lru_rmt_vec[25] | lru_rmt_vec[24]))
    lru_op_vec_23_23 <= ((lru_rmt_vec[31] | lru_rmt_vec[30]) ^ (lru_rmt_vec[29] | lru_rmt_vec[28]))
    lru_op_vec_24_24 <= ((((lru_rmt_vec[7] | lru_rmt_vec[6]) | lru_rmt_vec[5]) | lru_rmt_vec[4]) ^ (((lru_rmt_vec[3] | lru_rmt_vec[2]) | lru_rmt_vec[1]) | lru_rmt_vec[0]))
    lru_op_vec_25_25 <= ((((lru_rmt_vec[15] | lru_rmt_vec[14]) | lru_rmt_vec[13]) | lru_rmt_vec[12]) ^ (((lru_rmt_vec[11] | lru_rmt_vec[10]) | lru_rmt_vec[9]) | lru_rmt_vec[8]))
    lru_op_vec_26_26 <= ((((lru_rmt_vec[23] | lru_rmt_vec[22]) | lru_rmt_vec[21]) | lru_rmt_vec[20]) ^ (((lru_rmt_vec[19] | lru_rmt_vec[18]) | lru_rmt_vec[17]) | lru_rmt_vec[16]))
    lru_op_vec_27_27 <= ((((lru_rmt_vec[31] | lru_rmt_vec[30]) | lru_rmt_vec[29]) | lru_rmt_vec[28]) ^ (((lru_rmt_vec[27] | lru_rmt_vec[26]) | lru_rmt_vec[25]) | lru_rmt_vec[24]))
    _lru_op_vec_28_28_326 = (((((lru_rmt_vec[15] | lru_rmt_vec[14]) | lru_rmt_vec[13]) | lru_rmt_vec[12]) | lru_rmt_vec[11]) | lru_rmt_vec[10])
    _lru_op_vec_28_28_327 = (((((lru_rmt_vec[7] | lru_rmt_vec[6]) | lru_rmt_vec[5]) | lru_rmt_vec[4]) | lru_rmt_vec[3]) | lru_rmt_vec[2])
    lru_op_vec_28_28 <= (((_lru_op_vec_28_28_326 | lru_rmt_vec[9]) | lru_rmt_vec[8]) ^ ((_lru_op_vec_28_28_327 | lru_rmt_vec[1]) | lru_rmt_vec[0]))
    _lru_op_vec_29_29_328 = (((((lru_rmt_vec[31] | lru_rmt_vec[30]) | lru_rmt_vec[29]) | lru_rmt_vec[28]) | lru_rmt_vec[27]) | lru_rmt_vec[26])
    _lru_op_vec_29_29_329 = (((((lru_rmt_vec[23] | lru_rmt_vec[22]) | lru_rmt_vec[21]) | lru_rmt_vec[20]) | lru_rmt_vec[19]) | lru_rmt_vec[18])
    lru_op_vec_29_29 <= (((_lru_op_vec_29_29_328 | lru_rmt_vec[25]) | lru_rmt_vec[24]) ^ ((_lru_op_vec_29_29_329 | lru_rmt_vec[17]) | lru_rmt_vec[16]))
    _lru_op_vec_30_30_330 = ((((_lru_op_vec_29_29_328 | lru_rmt_vec[25]) | lru_rmt_vec[24]) | lru_rmt_vec[23]) | lru_rmt_vec[22])
    _lru_op_vec_30_30_331 = ((((_lru_op_vec_30_30_330 | lru_rmt_vec[21]) | lru_rmt_vec[20]) | lru_rmt_vec[19]) | lru_rmt_vec[18])
    _lru_op_vec_30_30_332 = ((((_lru_op_vec_28_28_326 | lru_rmt_vec[9]) | lru_rmt_vec[8]) | lru_rmt_vec[7]) | lru_rmt_vec[6])
    _lru_op_vec_30_30_333 = ((((_lru_op_vec_30_30_332 | lru_rmt_vec[5]) | lru_rmt_vec[4]) | lru_rmt_vec[3]) | lru_rmt_vec[2])
    lru_op_vec_30_30 <= (((_lru_op_vec_30_30_331 | lru_rmt_vec[17]) | lru_rmt_vec[16]) ^ ((_lru_op_vec_30_30_333 | lru_rmt_vec[1]) | lru_rmt_vec[0]))
    lru_op_vec <= cat(
      lru_op_vec_30_30, lru_op_vec_29_29, lru_op_vec_28_28, lru_op_vec_27_27, lru_op_vec_26_26,
      lru_op_vec_25_25, lru_op_vec_24_24, lru_op_vec_23_23, lru_op_vec_22_22, lru_op_vec_21_21,
      lru_op_vec_20_20, lru_op_vec_19_19, lru_op_vec_18_18, lru_op_vec_17_17, lru_op_vec_16_16,
      lru_op_vec_15_15, lru_op_vec_14_14, lru_op_vec_13_13, lru_op_vec_12_12, lru_op_vec_11_11,
      lru_op_vec_10_10, lru_op_vec_9_9, lru_op_vec_8_8, lru_op_vec_7_7, lru_op_vec_6_6,
      lru_op_vec_5_5, lru_op_vec_4_4, lru_op_vec_3_3, lru_op_vec_2_2, lru_op_vec_1_1, lru_op_vec_0_0
    )
    lru_vp_vec_0_0 <= lru_rmt_vec[0]
    lru_vp_vec_1_1 <= lru_rmt_vec[2]
    lru_vp_vec_2_2 <= lru_rmt_vec[4]
    lru_vp_vec_3_3 <= lru_rmt_vec[6]
    lru_vp_vec_4_4 <= lru_rmt_vec[8]
    lru_vp_vec_5_5 <= lru_rmt_vec[10]
    lru_vp_vec_6_6 <= lru_rmt_vec[12]
    lru_vp_vec_7_7 <= lru_rmt_vec[14]
    lru_vp_vec_8_8 <= lru_rmt_vec[16]
    lru_vp_vec_9_9 <= lru_rmt_vec[18]
    lru_vp_vec_10_10 <= lru_rmt_vec[20]
    lru_vp_vec_11_11 <= lru_rmt_vec[22]
    lru_vp_vec_12_12 <= lru_rmt_vec[24]
    lru_vp_vec_13_13 <= lru_rmt_vec[26]
    lru_vp_vec_14_14 <= lru_rmt_vec[28]
    lru_vp_vec_15_15 <= lru_rmt_vec[30]
    lru_vp_vec_16_16 <= (lru_rmt_vec[1] | lru_rmt_vec[0])
    lru_vp_vec_17_17 <= (lru_rmt_vec[5] | lru_rmt_vec[4])
    lru_vp_vec_18_18 <= (lru_rmt_vec[9] | lru_rmt_vec[8])
    lru_vp_vec_19_19 <= (lru_rmt_vec[13] | lru_rmt_vec[12])
    lru_vp_vec_20_20 <= (lru_rmt_vec[17] | lru_rmt_vec[16])
    lru_vp_vec_21_21 <= (lru_rmt_vec[21] | lru_rmt_vec[20])
    lru_vp_vec_22_22 <= (lru_rmt_vec[25] | lru_rmt_vec[24])
    lru_vp_vec_23_23 <= (lru_rmt_vec[29] | lru_rmt_vec[28])
    lru_vp_vec_24_24 <= (((lru_rmt_vec[3] | lru_rmt_vec[2]) | lru_rmt_vec[1]) | lru_rmt_vec[0])
    lru_vp_vec_25_25 <= (((lru_rmt_vec[11] | lru_rmt_vec[10]) | lru_rmt_vec[9]) | lru_rmt_vec[8])
    lru_vp_vec_26_26 <= (((lru_rmt_vec[19] | lru_rmt_vec[18]) | lru_rmt_vec[17]) | lru_rmt_vec[16])
    lru_vp_vec_27_27 <= (((lru_rmt_vec[27] | lru_rmt_vec[26]) | lru_rmt_vec[25]) | lru_rmt_vec[24])
    lru_vp_vec_28_28 <= ((_lru_op_vec_28_28_327 | lru_rmt_vec[1]) | lru_rmt_vec[0])
    lru_vp_vec_29_29 <= ((_lru_op_vec_29_29_329 | lru_rmt_vec[17]) | lru_rmt_vec[16])
    lru_vp_vec_30_30 <= ((_lru_op_vec_30_30_333 | lru_rmt_vec[1]) | lru_rmt_vec[0])
    lru_vp_vec <= cat(
      lru_vp_vec_30_30, lru_vp_vec_29_29, lru_vp_vec_28_28, lru_vp_vec_27_27, lru_vp_vec_26_26,
      lru_vp_vec_25_25, lru_vp_vec_24_24, lru_vp_vec_23_23, lru_vp_vec_22_22, lru_vp_vec_21_21,
      lru_vp_vec_20_20, lru_vp_vec_19_19, lru_vp_vec_18_18, lru_vp_vec_17_17, lru_vp_vec_16_16,
      lru_vp_vec_15_15, lru_vp_vec_14_14, lru_vp_vec_13_13, lru_vp_vec_12_12, lru_vp_vec_11_11,
      lru_vp_vec_10_10, lru_vp_vec_9_9, lru_vp_vec_8_8, lru_vp_vec_7_7, lru_vp_vec_6_6,
      lru_vp_vec_5_5, lru_vp_vec_4_4, lru_vp_vec_3_3, lru_vp_vec_2_2, lru_vp_vec_1_1, lru_vp_vec_0_0
    )
    self.LRU_RMT_VEC_D_PT_1_1 <= (watermark_d[4] == lit(1, width: 1))
    self.LRU_RMT_VEC_D_PT_2_2 <= (watermark_d[3] == lit(1, width: 1))
    self.LRU_RMT_VEC_D_PT_3_3 <= (cat(watermark_d[4], watermark_d[3]) == lit(3, width: 2))
    self.LRU_RMT_VEC_D_PT_4_4 <= (watermark_d[2] == lit(1, width: 1))
    self.LRU_RMT_VEC_D_PT_5_5 <= (cat(watermark_d[4], watermark_d[2]) == lit(3, width: 2))
    self.LRU_RMT_VEC_D_PT_6_6 <= (cat(watermark_d[3], watermark_d[2]) == lit(3, width: 2))
    self.LRU_RMT_VEC_D_PT_7_7 <= (cat(watermark_d[4], watermark_d[3], watermark_d[2]) == lit(7, width: 3))
    self.LRU_RMT_VEC_D_PT_8_8 <= (watermark_d[1] == lit(1, width: 1))
    self.LRU_RMT_VEC_D_PT_9_9 <= (cat(watermark_d[4], watermark_d[1]) == lit(3, width: 2))
    self.LRU_RMT_VEC_D_PT_10_10 <= (cat(watermark_d[3], watermark_d[1]) == lit(3, width: 2))
    self.LRU_RMT_VEC_D_PT_11_11 <= (cat(watermark_d[4], watermark_d[3], watermark_d[1]) == lit(7, width: 3))
    self.LRU_RMT_VEC_D_PT_12_12 <= (cat(watermark_d[2], watermark_d[1]) == lit(3, width: 2))
    self.LRU_RMT_VEC_D_PT_13_13 <= (cat(watermark_d[4], watermark_d[2], watermark_d[1]) == lit(7, width: 3))
    self.LRU_RMT_VEC_D_PT_14_14 <= (cat(watermark_d[3], watermark_d[2], watermark_d[1]) == lit(7, width: 3))
    self.LRU_RMT_VEC_D_PT_15_15 <= (cat(watermark_d[4], watermark_d[3], watermark_d[2], watermark_d[1]) == lit(15, width: 4))
    self.LRU_RMT_VEC_D_PT_16_16 <= (watermark_d[0] == lit(1, width: 1))
    self.LRU_RMT_VEC_D_PT_17_17 <= (cat(watermark_d[4], watermark_d[0]) == lit(3, width: 2))
    self.LRU_RMT_VEC_D_PT_18_18 <= (cat(watermark_d[3], watermark_d[0]) == lit(3, width: 2))
    self.LRU_RMT_VEC_D_PT_19_19 <= (cat(watermark_d[4], watermark_d[3], watermark_d[0]) == lit(7, width: 3))
    self.LRU_RMT_VEC_D_PT_20_20 <= (cat(watermark_d[2], watermark_d[0]) == lit(3, width: 2))
    self.LRU_RMT_VEC_D_PT_21_21 <= (cat(watermark_d[4], watermark_d[2], watermark_d[0]) == lit(7, width: 3))
    self.LRU_RMT_VEC_D_PT_22_22 <= (cat(watermark_d[3], watermark_d[2], watermark_d[0]) == lit(7, width: 3))
    self.LRU_RMT_VEC_D_PT_23_23 <= (cat(watermark_d[4], watermark_d[3], watermark_d[2], watermark_d[0]) == lit(15, width: 4))
    self.LRU_RMT_VEC_D_PT_24_24 <= (cat(watermark_d[1], watermark_d[0]) == lit(3, width: 2))
    self.LRU_RMT_VEC_D_PT_25_25 <= (cat(watermark_d[4], watermark_d[1], watermark_d[0]) == lit(7, width: 3))
    self.LRU_RMT_VEC_D_PT_26_26 <= (cat(watermark_d[3], watermark_d[1], watermark_d[0]) == lit(7, width: 3))
    self.LRU_RMT_VEC_D_PT_27_27 <= (cat(watermark_d[4], watermark_d[3], watermark_d[1], watermark_d[0]) == lit(15, width: 4))
    self.LRU_RMT_VEC_D_PT_28_28 <= (cat(watermark_d[2], watermark_d[1], watermark_d[0]) == lit(7, width: 3))
    self.LRU_RMT_VEC_D_PT_29_29 <= (cat(watermark_d[4], watermark_d[2], watermark_d[1], watermark_d[0]) == lit(15, width: 4))
    self.LRU_RMT_VEC_D_PT_30_30 <= (cat(watermark_d[3], watermark_d[2], watermark_d[1], watermark_d[0]) == lit(15, width: 4))
    self.LRU_RMT_VEC_D_PT_31_31 <= (cat(watermark_d[4], watermark_d[3], watermark_d[2], watermark_d[1], watermark_d[0]) == lit(31, width: 5))
    self.LRU_RMT_VEC_D_PT <= cat(
      self.LRU_RMT_VEC_D_PT_31_31, self.LRU_RMT_VEC_D_PT_30_30, self.LRU_RMT_VEC_D_PT_29_29,
      self.LRU_RMT_VEC_D_PT_28_28, self.LRU_RMT_VEC_D_PT_27_27, self.LRU_RMT_VEC_D_PT_26_26,
      self.LRU_RMT_VEC_D_PT_25_25, self.LRU_RMT_VEC_D_PT_24_24, self.LRU_RMT_VEC_D_PT_23_23,
      self.LRU_RMT_VEC_D_PT_22_22, self.LRU_RMT_VEC_D_PT_21_21, self.LRU_RMT_VEC_D_PT_20_20,
      self.LRU_RMT_VEC_D_PT_19_19, self.LRU_RMT_VEC_D_PT_18_18, self.LRU_RMT_VEC_D_PT_17_17,
      self.LRU_RMT_VEC_D_PT_16_16, self.LRU_RMT_VEC_D_PT_15_15, self.LRU_RMT_VEC_D_PT_14_14,
      self.LRU_RMT_VEC_D_PT_13_13, self.LRU_RMT_VEC_D_PT_12_12, self.LRU_RMT_VEC_D_PT_11_11,
      self.LRU_RMT_VEC_D_PT_10_10, self.LRU_RMT_VEC_D_PT_9_9, self.LRU_RMT_VEC_D_PT_8_8,
      self.LRU_RMT_VEC_D_PT_7_7, self.LRU_RMT_VEC_D_PT_6_6, self.LRU_RMT_VEC_D_PT_5_5,
      self.LRU_RMT_VEC_D_PT_4_4, self.LRU_RMT_VEC_D_PT_3_3, self.LRU_RMT_VEC_D_PT_2_2,
      self.LRU_RMT_VEC_D_PT_1_1, lit(1, width: 1)
    )
    lru_rmt_vec_d_0_0 <= self.LRU_RMT_VEC_D_PT_31_31
    lru_rmt_vec_d_1_1 <= self.LRU_RMT_VEC_D_PT_15_15
    lru_rmt_vec_d_2_2 <= (self.LRU_RMT_VEC_D_PT_23_23 | self.LRU_RMT_VEC_D_PT_15_15)
    lru_rmt_vec_d_3_3 <= self.LRU_RMT_VEC_D_PT_7_7
    lru_rmt_vec_d_4_4 <= (self.LRU_RMT_VEC_D_PT_27_27 | self.LRU_RMT_VEC_D_PT_7_7)
    lru_rmt_vec_d_5_5 <= (self.LRU_RMT_VEC_D_PT_11_11 | self.LRU_RMT_VEC_D_PT_7_7)
    lru_rmt_vec_d_6_6 <= ((self.LRU_RMT_VEC_D_PT_19_19 | self.LRU_RMT_VEC_D_PT_11_11) | self.LRU_RMT_VEC_D_PT_7_7)
    lru_rmt_vec_d_7_7 <= self.LRU_RMT_VEC_D_PT_3_3
    lru_rmt_vec_d_8_8 <= (self.LRU_RMT_VEC_D_PT_29_29 | self.LRU_RMT_VEC_D_PT_3_3)
    lru_rmt_vec_d_9_9 <= (self.LRU_RMT_VEC_D_PT_13_13 | self.LRU_RMT_VEC_D_PT_3_3)
    lru_rmt_vec_d_10_10 <= ((self.LRU_RMT_VEC_D_PT_21_21 | self.LRU_RMT_VEC_D_PT_13_13) | self.LRU_RMT_VEC_D_PT_3_3)
    lru_rmt_vec_d_11_11 <= (self.LRU_RMT_VEC_D_PT_5_5 | self.LRU_RMT_VEC_D_PT_3_3)
    lru_rmt_vec_d_12_12 <= ((self.LRU_RMT_VEC_D_PT_25_25 | self.LRU_RMT_VEC_D_PT_5_5) | self.LRU_RMT_VEC_D_PT_3_3)
    lru_rmt_vec_d_13_13 <= ((self.LRU_RMT_VEC_D_PT_9_9 | self.LRU_RMT_VEC_D_PT_5_5) | self.LRU_RMT_VEC_D_PT_3_3)
    lru_rmt_vec_d_14_14 <= (((self.LRU_RMT_VEC_D_PT_17_17 | self.LRU_RMT_VEC_D_PT_9_9) | self.LRU_RMT_VEC_D_PT_5_5) | self.LRU_RMT_VEC_D_PT_3_3)
    lru_rmt_vec_d_15_15 <= self.LRU_RMT_VEC_D_PT_1_1
    lru_rmt_vec_d_16_16 <= (self.LRU_RMT_VEC_D_PT_30_30 | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_17_17 <= (self.LRU_RMT_VEC_D_PT_14_14 | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_18_18 <= ((self.LRU_RMT_VEC_D_PT_22_22 | self.LRU_RMT_VEC_D_PT_14_14) | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_19_19 <= (self.LRU_RMT_VEC_D_PT_6_6 | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_20_20 <= ((self.LRU_RMT_VEC_D_PT_26_26 | self.LRU_RMT_VEC_D_PT_6_6) | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_21_21 <= ((self.LRU_RMT_VEC_D_PT_10_10 | self.LRU_RMT_VEC_D_PT_6_6) | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_22_22 <= (((self.LRU_RMT_VEC_D_PT_18_18 | self.LRU_RMT_VEC_D_PT_10_10) | self.LRU_RMT_VEC_D_PT_6_6) | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_23_23 <= (self.LRU_RMT_VEC_D_PT_2_2 | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_24_24 <= ((self.LRU_RMT_VEC_D_PT_28_28 | self.LRU_RMT_VEC_D_PT_2_2) | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_25_25 <= ((self.LRU_RMT_VEC_D_PT_12_12 | self.LRU_RMT_VEC_D_PT_2_2) | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_26_26 <= (((self.LRU_RMT_VEC_D_PT_20_20 | self.LRU_RMT_VEC_D_PT_12_12) | self.LRU_RMT_VEC_D_PT_2_2) | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_27_27 <= ((self.LRU_RMT_VEC_D_PT_4_4 | self.LRU_RMT_VEC_D_PT_2_2) | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_28_28 <= (((self.LRU_RMT_VEC_D_PT_24_24 | self.LRU_RMT_VEC_D_PT_4_4) | self.LRU_RMT_VEC_D_PT_2_2) | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_29_29 <= (((self.LRU_RMT_VEC_D_PT_8_8 | self.LRU_RMT_VEC_D_PT_4_4) | self.LRU_RMT_VEC_D_PT_2_2) | self.LRU_RMT_VEC_D_PT_1_1)
    _lru_rmt_vec_d_30_30_334 = (((self.LRU_RMT_VEC_D_PT_16_16 | self.LRU_RMT_VEC_D_PT_8_8) | self.LRU_RMT_VEC_D_PT_4_4) | self.LRU_RMT_VEC_D_PT_2_2)
    lru_rmt_vec_d_30_30 <= (_lru_rmt_vec_d_30_30_334 | self.LRU_RMT_VEC_D_PT_1_1)
    lru_rmt_vec_d_31_31 <= lit(1, width: 1)
    lru_rmt_vec_d <= cat(
      lru_rmt_vec_d_31_31, lru_rmt_vec_d_30_30, lru_rmt_vec_d_29_29, lru_rmt_vec_d_28_28,
      lru_rmt_vec_d_27_27, lru_rmt_vec_d_26_26, lru_rmt_vec_d_25_25, lru_rmt_vec_d_24_24,
      lru_rmt_vec_d_23_23, lru_rmt_vec_d_22_22, lru_rmt_vec_d_21_21, lru_rmt_vec_d_20_20,
      lru_rmt_vec_d_19_19, lru_rmt_vec_d_18_18, lru_rmt_vec_d_17_17, lru_rmt_vec_d_16_16,
      lru_rmt_vec_d_15_15, lru_rmt_vec_d_14_14, lru_rmt_vec_d_13_13, lru_rmt_vec_d_12_12,
      lru_rmt_vec_d_11_11, lru_rmt_vec_d_10_10, lru_rmt_vec_d_9_9, lru_rmt_vec_d_8_8,
      lru_rmt_vec_d_7_7, lru_rmt_vec_d_6_6, lru_rmt_vec_d_5_5, lru_rmt_vec_d_4_4, lru_rmt_vec_d_3_3,
      lru_rmt_vec_d_2_2, lru_rmt_vec_d_1_1, lru_rmt_vec_d_0_0
    )
    self.LRU_SET_RESET_VEC_PT_0_0 <= (entry_valid_watermarked[31] == lit(0, width: 1))
    self.LRU_SET_RESET_VEC_PT_1_1 <= (entry_valid_watermarked[30] == lit(0, width: 1))
    self.LRU_SET_RESET_VEC_PT_2_2 <= (cat(entry_valid_watermarked[31], entry_valid_watermarked[30]) == lit(2, width: 2))
    self.LRU_SET_RESET_VEC_PT_3_3 <= (cat(entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29]) == lit(6, width: 3))
    self.LRU_SET_RESET_VEC_PT_4_4 <= (entry_valid_watermarked[28] == lit(0, width: 1))
    _lru_set_reset_vec_pt_5_5_335 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28]
    )
    self.LRU_SET_RESET_VEC_PT_5_5 <= (_lru_set_reset_vec_pt_5_5_335 == lit(14, width: 4))
    _lru_set_reset_vec_pt_6_6_336 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27]
    )
    self.LRU_SET_RESET_VEC_PT_6_6 <= (_lru_set_reset_vec_pt_6_6_336 == lit(30, width: 5))
    _lru_set_reset_vec_pt_7_7_337 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[26]
    )
    self.LRU_SET_RESET_VEC_PT_7_7 <= (_lru_set_reset_vec_pt_7_7_337 == lit(30, width: 5))
    _lru_set_reset_vec_pt_8_8_338 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26]
    )
    self.LRU_SET_RESET_VEC_PT_8_8 <= (_lru_set_reset_vec_pt_8_8_338 == lit(62, width: 6))
    _lru_set_reset_vec_pt_9_9_339 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25]
    )
    self.LRU_SET_RESET_VEC_PT_9_9 <= (_lru_set_reset_vec_pt_9_9_339 == lit(126, width: 7))
    self.LRU_SET_RESET_VEC_PT_10_10 <= (entry_valid_watermarked[24] == lit(0, width: 1))
    _lru_set_reset_vec_pt_11_11_340 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24]
    )
    self.LRU_SET_RESET_VEC_PT_11_11 <= (_lru_set_reset_vec_pt_11_11_340 == lit(254, width: 8))
    _lru_set_reset_vec_pt_12_12_341 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23]
    )
    self.LRU_SET_RESET_VEC_PT_12_12 <= (_lru_set_reset_vec_pt_12_12_341 == lit(0x1fe, width: 9))
    _lru_set_reset_vec_pt_13_13_342 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[22]
    )
    self.LRU_SET_RESET_VEC_PT_13_13 <= (_lru_set_reset_vec_pt_13_13_342 == lit(0x1fe, width: 9))
    _lru_set_reset_vec_pt_14_14_343 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22]
    )
    self.LRU_SET_RESET_VEC_PT_14_14 <= (_lru_set_reset_vec_pt_14_14_343 == lit(0x3fe, width: 10))
    _lru_set_reset_vec_pt_15_15_344 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21]
    )
    self.LRU_SET_RESET_VEC_PT_15_15 <= (_lru_set_reset_vec_pt_15_15_344 == lit(0x7fe, width: 11))
    _lru_set_reset_vec_pt_16_16_345 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[20]
    )
    self.LRU_SET_RESET_VEC_PT_16_16 <= (_lru_set_reset_vec_pt_16_16_345 == lit(0x1fe, width: 9))
    _lru_set_reset_vec_pt_17_17_346 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20]
    )
    self.LRU_SET_RESET_VEC_PT_17_17 <= (_lru_set_reset_vec_pt_17_17_346 == lit(0xffe, width: 12))
    _lru_set_reset_vec_pt_18_18_347 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19]
    )
    self.LRU_SET_RESET_VEC_PT_18_18 <= (_lru_set_reset_vec_pt_18_18_347 == lit(0x1ffe, width: 13))
    _lru_set_reset_vec_pt_19_19_348 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[18]
    )
    self.LRU_SET_RESET_VEC_PT_19_19 <= (_lru_set_reset_vec_pt_19_19_348 == lit(0x1ffe, width: 13))
    _lru_set_reset_vec_pt_20_20_349 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18]
    )
    self.LRU_SET_RESET_VEC_PT_20_20 <= (_lru_set_reset_vec_pt_20_20_349 == lit(0x3ffe, width: 14))
    _lru_set_reset_vec_pt_21_21_350 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17]
    )
    self.LRU_SET_RESET_VEC_PT_21_21 <= (_lru_set_reset_vec_pt_21_21_350 == lit(0x7ffe, width: 15))
    self.LRU_SET_RESET_VEC_PT_22_22 <= (entry_valid_watermarked[16] == lit(0, width: 1))
    _lru_set_reset_vec_pt_23_23_351 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16]
    )
    self.LRU_SET_RESET_VEC_PT_23_23 <= (_lru_set_reset_vec_pt_23_23_351 == lit(0xfffe, width: 16))
    _lru_set_reset_vec_pt_24_24_352 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15]
    )
    self.LRU_SET_RESET_VEC_PT_24_24 <= (_lru_set_reset_vec_pt_24_24_352 == lit(0x1fffe, width: 17))
    _lru_set_reset_vec_pt_25_25_353 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[14]
    )
    self.LRU_SET_RESET_VEC_PT_25_25 <= (_lru_set_reset_vec_pt_25_25_353 == lit(0x1fffe, width: 17))
    _lru_set_reset_vec_pt_26_26_354 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14]
    )
    self.LRU_SET_RESET_VEC_PT_26_26 <= (_lru_set_reset_vec_pt_26_26_354 == lit(0x3fffe, width: 18))
    _lru_set_reset_vec_pt_27_27_355 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13]
    )
    self.LRU_SET_RESET_VEC_PT_27_27 <= (_lru_set_reset_vec_pt_27_27_355 == lit(0x7fffe, width: 19))
    _lru_set_reset_vec_pt_28_28_356 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[12]
    )
    self.LRU_SET_RESET_VEC_PT_28_28 <= (_lru_set_reset_vec_pt_28_28_356 == lit(0x1fffe, width: 17))
    _lru_set_reset_vec_pt_29_29_357 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12]
    )
    self.LRU_SET_RESET_VEC_PT_29_29 <= (_lru_set_reset_vec_pt_29_29_357 == lit(0xffffe, width: 20))
    _lru_set_reset_vec_pt_30_30_358 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11]
    )
    self.LRU_SET_RESET_VEC_PT_30_30 <= (_lru_set_reset_vec_pt_30_30_358 == lit(0x1ffffe, width: 21))
    _lru_set_reset_vec_pt_31_31_359 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[10]
    )
    self.LRU_SET_RESET_VEC_PT_31_31 <= (_lru_set_reset_vec_pt_31_31_359 == lit(0x1ffffe, width: 21))
    _lru_set_reset_vec_pt_32_32_360 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10]
    )
    self.LRU_SET_RESET_VEC_PT_32_32 <= (_lru_set_reset_vec_pt_32_32_360 == lit(0x3ffffe, width: 22))
    _lru_set_reset_vec_pt_33_33_361 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9]
    )
    self.LRU_SET_RESET_VEC_PT_33_33 <= (_lru_set_reset_vec_pt_33_33_361 == lit(0x7ffffe, width: 23))
    _lru_set_reset_vec_pt_34_34_362 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[8]
    )
    self.LRU_SET_RESET_VEC_PT_34_34 <= (_lru_set_reset_vec_pt_34_34_362 == lit(0x1fffe, width: 17))
    _lru_set_reset_vec_pt_35_35_363 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8]
    )
    self.LRU_SET_RESET_VEC_PT_35_35 <= (_lru_set_reset_vec_pt_35_35_363 == lit(0xfffffe, width: 24))
    _lru_set_reset_vec_pt_36_36_364 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7]
    )
    self.LRU_SET_RESET_VEC_PT_36_36 <= (_lru_set_reset_vec_pt_36_36_364 == lit(0x1fffffe, width: 25))
    _lru_set_reset_vec_pt_37_37_365 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[6]
    )
    self.LRU_SET_RESET_VEC_PT_37_37 <= (_lru_set_reset_vec_pt_37_37_365 == lit(0x1fffffe, width: 25))
    _lru_set_reset_vec_pt_38_38_366 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6]
    )
    self.LRU_SET_RESET_VEC_PT_38_38 <= (_lru_set_reset_vec_pt_38_38_366 == lit(0x3fffffe, width: 26))
    _lru_set_reset_vec_pt_39_39_367 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5]
    )
    self.LRU_SET_RESET_VEC_PT_39_39 <= (_lru_set_reset_vec_pt_39_39_367 == lit(0x7fffffe, width: 27))
    _lru_set_reset_vec_pt_40_40_368 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[4]
    )
    self.LRU_SET_RESET_VEC_PT_40_40 <= (_lru_set_reset_vec_pt_40_40_368 == lit(0x1fffffe, width: 25))
    _lru_set_reset_vec_pt_41_41_369 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4]
    )
    self.LRU_SET_RESET_VEC_PT_41_41 <= (_lru_set_reset_vec_pt_41_41_369 == lit(0xffffffe, width: 28))
    _lru_set_reset_vec_pt_42_42_370 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3]
    )
    self.LRU_SET_RESET_VEC_PT_42_42 <= (_lru_set_reset_vec_pt_42_42_370 == lit(0x1ffffffe, width: 29))
    _lru_set_reset_vec_pt_43_43_371 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[2]
    )
    self.LRU_SET_RESET_VEC_PT_43_43 <= (_lru_set_reset_vec_pt_43_43_371 == lit(0x1ffffffe, width: 29))
    _lru_set_reset_vec_pt_44_44_372 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2]
    )
    self.LRU_SET_RESET_VEC_PT_44_44 <= (_lru_set_reset_vec_pt_44_44_372 == lit(0x3ffffffe, width: 30))
    _lru_set_reset_vec_pt_45_45_373 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1]
    )
    self.LRU_SET_RESET_VEC_PT_45_45 <= (_lru_set_reset_vec_pt_45_45_373 == lit(0x7ffffffe, width: 31))
    _lru_set_reset_vec_pt_46_46_374 = cat(
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0]
    )
    self.LRU_SET_RESET_VEC_PT_46_46 <= (_lru_set_reset_vec_pt_46_46_374 == lit(0xfffffffe, width: 32))
    _lru_set_reset_vec_pt_47_47_375 = cat(
      lru_update_event_q[4], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30]
    )
    self.LRU_SET_RESET_VEC_PT_47_47 <= (_lru_set_reset_vec_pt_47_47_375 == lit(0x3ffff, width: 18))
    _lru_set_reset_vec_pt_48_48_376 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], lru_q[30]
    )
    self.LRU_SET_RESET_VEC_PT_48_48 <= (_lru_set_reset_vec_pt_48_48_376 == lit(0x3fffe, width: 18))
    _lru_set_reset_vec_pt_49_49_377 = cat(
      lru_update_event_q[4], entry_valid_watermarked[23], entry_valid_watermarked[22],
      entry_valid_watermarked[21], entry_valid_watermarked[20], entry_valid_watermarked[19],
      entry_valid_watermarked[18], entry_valid_watermarked[17], entry_valid_watermarked[16],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[29]
    )
    self.LRU_SET_RESET_VEC_PT_49_49 <= (_lru_set_reset_vec_pt_49_49_377 == lit(0x7fffffd, width: 27))
    _lru_set_reset_vec_pt_50_50_378 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[29]
    )
    self.LRU_SET_RESET_VEC_PT_50_50 <= (_lru_set_reset_vec_pt_50_50_378 == lit(0x7fffffc, width: 27))
    _lru_set_reset_vec_pt_51_51_379 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[28]
    )
    self.LRU_SET_RESET_VEC_PT_51_51 <= (_lru_set_reset_vec_pt_51_51_379 == lit(0x7ffffff, width: 27))
    _lru_set_reset_vec_pt_52_52_380 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], lru_q[30], lru_q[28]
    )
    self.LRU_SET_RESET_VEC_PT_52_52 <= (_lru_set_reset_vec_pt_52_52_380 == lit(0x7fffffe, width: 27))
    _lru_set_reset_vec_pt_53_53_381 = cat(
      lru_update_event_q[4], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27]
    )
    self.LRU_SET_RESET_VEC_PT_53_53 <= (_lru_set_reset_vec_pt_53_53_381 == lit(0xfffffff9, width: 32))
    _lru_set_reset_vec_pt_54_54_382 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27]
    )
    self.LRU_SET_RESET_VEC_PT_54_54 <= (_lru_set_reset_vec_pt_54_54_382 == lit(0xfffffff8, width: 32))
    _lru_set_reset_vec_pt_55_55_383 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26]
    )
    self.LRU_SET_RESET_VEC_PT_55_55 <= (_lru_set_reset_vec_pt_55_55_383 == lit(0xfffffffb, width: 32))
    _lru_set_reset_vec_pt_56_56_384 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26]
    )
    self.LRU_SET_RESET_VEC_PT_56_56 <= (_lru_set_reset_vec_pt_56_56_384 == lit(0xfffffffa, width: 32))
    _lru_set_reset_vec_pt_57_57_385 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25]
    )
    self.LRU_SET_RESET_VEC_PT_57_57 <= (_lru_set_reset_vec_pt_57_57_385 == lit(0xfffffffd, width: 32))
    _lru_set_reset_vec_pt_58_58_386 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25]
    )
    self.LRU_SET_RESET_VEC_PT_58_58 <= (_lru_set_reset_vec_pt_58_58_386 == lit(0xfffffffc, width: 32))
    _lru_set_reset_vec_pt_59_59_387 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24]
    )
    self.LRU_SET_RESET_VEC_PT_59_59 <= (_lru_set_reset_vec_pt_59_59_387 == lit(0xffffffff, width: 32))
    _lru_set_reset_vec_pt_60_60_388 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], lru_q[30], lru_q[28], lru_q[24]
    )
    self.LRU_SET_RESET_VEC_PT_60_60 <= (_lru_set_reset_vec_pt_60_60_388 == lit(0xfffffffe, width: 32))
    _lru_set_reset_vec_pt_61_61_389 = cat(
      lru_update_event_q[4], entry_valid_watermarked[29], entry_valid_watermarked[28],
      entry_valid_watermarked[27], entry_valid_watermarked[26], entry_valid_watermarked[25],
      entry_valid_watermarked[24], entry_valid_watermarked[23], entry_valid_watermarked[22],
      entry_valid_watermarked[21], entry_valid_watermarked[20], entry_valid_watermarked[19],
      entry_valid_watermarked[18], entry_valid_watermarked[17], entry_valid_watermarked[16],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27], lru_q[23]
    )
    self.LRU_SET_RESET_VEC_PT_61_61 <= (_lru_set_reset_vec_pt_61_61_389 == lit(0x7fffffff1, width: 35))
    _lru_set_reset_vec_pt_62_62_390 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[27], entry_valid_watermarked[26], entry_valid_watermarked[25],
      entry_valid_watermarked[24], entry_valid_watermarked[23], entry_valid_watermarked[22],
      entry_valid_watermarked[21], entry_valid_watermarked[20], entry_valid_watermarked[19],
      entry_valid_watermarked[18], entry_valid_watermarked[17], entry_valid_watermarked[16],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27], lru_q[23]
    )
    self.LRU_SET_RESET_VEC_PT_62_62 <= (_lru_set_reset_vec_pt_62_62_390 == lit(0x7fffffff0, width: 35))
    _lru_set_reset_vec_pt_63_63_391 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[25],
      entry_valid_watermarked[24], entry_valid_watermarked[23], entry_valid_watermarked[22],
      entry_valid_watermarked[21], entry_valid_watermarked[20], entry_valid_watermarked[19],
      entry_valid_watermarked[18], entry_valid_watermarked[17], entry_valid_watermarked[16],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27], lru_q[22]
    )
    self.LRU_SET_RESET_VEC_PT_63_63 <= (_lru_set_reset_vec_pt_63_63_391 == lit(0x7fffffff3, width: 35))
    _lru_set_reset_vec_pt_64_64_392 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[23], entry_valid_watermarked[22],
      entry_valid_watermarked[21], entry_valid_watermarked[20], entry_valid_watermarked[19],
      entry_valid_watermarked[18], entry_valid_watermarked[17], entry_valid_watermarked[16],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27], lru_q[22]
    )
    self.LRU_SET_RESET_VEC_PT_64_64 <= (_lru_set_reset_vec_pt_64_64_392 == lit(0x7fffffff2, width: 35))
    _lru_set_reset_vec_pt_65_65_393 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[21], entry_valid_watermarked[20], entry_valid_watermarked[19],
      entry_valid_watermarked[18], entry_valid_watermarked[17], entry_valid_watermarked[16],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26], lru_q[21]
    )
    self.LRU_SET_RESET_VEC_PT_65_65 <= (_lru_set_reset_vec_pt_65_65_393 == lit(0x7fffffff5, width: 35))
    _lru_set_reset_vec_pt_66_66_394 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[19],
      entry_valid_watermarked[18], entry_valid_watermarked[17], entry_valid_watermarked[16],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26], lru_q[21]
    )
    self.LRU_SET_RESET_VEC_PT_66_66 <= (_lru_set_reset_vec_pt_66_66_394 == lit(0x7fffffff4, width: 35))
    _lru_set_reset_vec_pt_67_67_395 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[17], entry_valid_watermarked[16],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26], lru_q[20]
    )
    self.LRU_SET_RESET_VEC_PT_67_67 <= (_lru_set_reset_vec_pt_67_67_395 == lit(0x7fffffff7, width: 35))
    _lru_set_reset_vec_pt_68_68_396 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26], lru_q[20]
    )
    self.LRU_SET_RESET_VEC_PT_68_68 <= (_lru_set_reset_vec_pt_68_68_396 == lit(0x7fffffff6, width: 35))
    _lru_set_reset_vec_pt_69_69_397 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25], lru_q[19]
    )
    self.LRU_SET_RESET_VEC_PT_69_69 <= (_lru_set_reset_vec_pt_69_69_397 == lit(0x7fffffff9, width: 35))
    _lru_set_reset_vec_pt_70_70_398 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25], lru_q[19]
    )
    self.LRU_SET_RESET_VEC_PT_70_70 <= (_lru_set_reset_vec_pt_70_70_398 == lit(0x7fffffff8, width: 35))
    _lru_set_reset_vec_pt_71_71_399 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25], lru_q[18]
    )
    self.LRU_SET_RESET_VEC_PT_71_71 <= (_lru_set_reset_vec_pt_71_71_399 == lit(0x7fffffffb, width: 35))
    _lru_set_reset_vec_pt_72_72_400 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25], lru_q[18]
    )
    self.LRU_SET_RESET_VEC_PT_72_72 <= (_lru_set_reset_vec_pt_72_72_400 == lit(0x7fffffffa, width: 35))
    _lru_set_reset_vec_pt_73_73_401 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24], lru_q[17]
    )
    self.LRU_SET_RESET_VEC_PT_73_73 <= (_lru_set_reset_vec_pt_73_73_401 == lit(0x7fffffffd, width: 35))
    _lru_set_reset_vec_pt_74_74_402 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24], lru_q[17]
    )
    self.LRU_SET_RESET_VEC_PT_74_74 <= (_lru_set_reset_vec_pt_74_74_402 == lit(0x7fffffffc, width: 35))
    _lru_set_reset_vec_pt_75_75_403 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[1],
      entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24], lru_q[16]
    )
    self.LRU_SET_RESET_VEC_PT_75_75 <= (_lru_set_reset_vec_pt_75_75_403 == lit(0x7ffffffff, width: 35))
    _lru_set_reset_vec_pt_76_76_404 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], lru_q[30], lru_q[28], lru_q[24], lru_q[16]
    )
    self.LRU_SET_RESET_VEC_PT_76_76 <= (_lru_set_reset_vec_pt_76_76_404 == lit(0x7fffffffe, width: 35))
    _lru_set_reset_vec_pt_77_77_405 = cat(
      lru_update_event_q[4], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27],
      lru_q[23], lru_q[15]
    )
    self.LRU_SET_RESET_VEC_PT_77_77 <= (_lru_set_reset_vec_pt_77_77_405 == lit(0x1fffffffe1, width: 37))
    _lru_set_reset_vec_pt_78_78_406 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27],
      lru_q[23], lru_q[15]
    )
    self.LRU_SET_RESET_VEC_PT_78_78 <= (_lru_set_reset_vec_pt_78_78_406 == lit(0x1fffffffe0, width: 37))
    _lru_set_reset_vec_pt_79_79_407 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27],
      lru_q[23], lru_q[14]
    )
    self.LRU_SET_RESET_VEC_PT_79_79 <= (_lru_set_reset_vec_pt_79_79_407 == lit(0x1fffffffe3, width: 37))
    _lru_set_reset_vec_pt_80_80_408 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27],
      lru_q[23], lru_q[14]
    )
    self.LRU_SET_RESET_VEC_PT_80_80 <= (_lru_set_reset_vec_pt_80_80_408 == lit(0x1fffffffe2, width: 37))
    _lru_set_reset_vec_pt_81_81_409 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27],
      lru_q[22], lru_q[13]
    )
    self.LRU_SET_RESET_VEC_PT_81_81 <= (_lru_set_reset_vec_pt_81_81_409 == lit(0x1fffffffe5, width: 37))
    _lru_set_reset_vec_pt_82_82_410 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27],
      lru_q[22], lru_q[13]
    )
    self.LRU_SET_RESET_VEC_PT_82_82 <= (_lru_set_reset_vec_pt_82_82_410 == lit(0x1fffffffe4, width: 37))
    _lru_set_reset_vec_pt_83_83_411 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27],
      lru_q[22], lru_q[12]
    )
    self.LRU_SET_RESET_VEC_PT_83_83 <= (_lru_set_reset_vec_pt_83_83_411 == lit(0x1fffffffe7, width: 37))
    _lru_set_reset_vec_pt_84_84_412 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[27],
      lru_q[22], lru_q[12]
    )
    self.LRU_SET_RESET_VEC_PT_84_84 <= (_lru_set_reset_vec_pt_84_84_412 == lit(0x1fffffffe6, width: 37))
    _lru_set_reset_vec_pt_85_85_413 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26],
      lru_q[21], lru_q[11]
    )
    self.LRU_SET_RESET_VEC_PT_85_85 <= (_lru_set_reset_vec_pt_85_85_413 == lit(0x1fffffffe9, width: 37))
    _lru_set_reset_vec_pt_86_86_414 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26],
      lru_q[21], lru_q[11]
    )
    self.LRU_SET_RESET_VEC_PT_86_86 <= (_lru_set_reset_vec_pt_86_86_414 == lit(0x1fffffffe8, width: 37))
    _lru_set_reset_vec_pt_87_87_415 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26],
      lru_q[21], lru_q[10]
    )
    self.LRU_SET_RESET_VEC_PT_87_87 <= (_lru_set_reset_vec_pt_87_87_415 == lit(0x1fffffffeb, width: 37))
    _lru_set_reset_vec_pt_88_88_416 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26],
      lru_q[21], lru_q[10]
    )
    self.LRU_SET_RESET_VEC_PT_88_88 <= (_lru_set_reset_vec_pt_88_88_416 == lit(0x1fffffffea, width: 37))
    _lru_set_reset_vec_pt_89_89_417 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26],
      lru_q[20], lru_q[9]
    )
    self.LRU_SET_RESET_VEC_PT_89_89 <= (_lru_set_reset_vec_pt_89_89_417 == lit(0x1fffffffed, width: 37))
    _lru_set_reset_vec_pt_90_90_418 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26],
      lru_q[20], lru_q[9]
    )
    self.LRU_SET_RESET_VEC_PT_90_90 <= (_lru_set_reset_vec_pt_90_90_418 == lit(0x1fffffffec, width: 37))
    _lru_set_reset_vec_pt_91_91_419 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26],
      lru_q[20], lru_q[8]
    )
    self.LRU_SET_RESET_VEC_PT_91_91 <= (_lru_set_reset_vec_pt_91_91_419 == lit(0x1fffffffef, width: 37))
    _lru_set_reset_vec_pt_92_92_420 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[29], lru_q[26],
      lru_q[20], lru_q[8]
    )
    self.LRU_SET_RESET_VEC_PT_92_92 <= (_lru_set_reset_vec_pt_92_92_420 == lit(0x1fffffffee, width: 37))
    _lru_set_reset_vec_pt_93_93_421 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25],
      lru_q[19], lru_q[7]
    )
    self.LRU_SET_RESET_VEC_PT_93_93 <= (_lru_set_reset_vec_pt_93_93_421 == lit(0x1ffffffff1, width: 37))
    _lru_set_reset_vec_pt_94_94_422 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25],
      lru_q[19], lru_q[7]
    )
    self.LRU_SET_RESET_VEC_PT_94_94 <= (_lru_set_reset_vec_pt_94_94_422 == lit(0x1ffffffff0, width: 37))
    _lru_set_reset_vec_pt_95_95_423 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25],
      lru_q[19], lru_q[6]
    )
    self.LRU_SET_RESET_VEC_PT_95_95 <= (_lru_set_reset_vec_pt_95_95_423 == lit(0x1ffffffff3, width: 37))
    _lru_set_reset_vec_pt_96_96_424 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25],
      lru_q[19], lru_q[6]
    )
    self.LRU_SET_RESET_VEC_PT_96_96 <= (_lru_set_reset_vec_pt_96_96_424 == lit(0x1ffffffff2, width: 37))
    _lru_set_reset_vec_pt_97_97_425 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25],
      lru_q[18], lru_q[5]
    )
    self.LRU_SET_RESET_VEC_PT_97_97 <= (_lru_set_reset_vec_pt_97_97_425 == lit(0x1ffffffff5, width: 37))
    _lru_set_reset_vec_pt_98_98_426 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25],
      lru_q[18], lru_q[5]
    )
    self.LRU_SET_RESET_VEC_PT_98_98 <= (_lru_set_reset_vec_pt_98_98_426 == lit(0x1ffffffff4, width: 37))
    _lru_set_reset_vec_pt_99_99_427 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25],
      lru_q[18], lru_q[4]
    )
    self.LRU_SET_RESET_VEC_PT_99_99 <= (_lru_set_reset_vec_pt_99_99_427 == lit(0x1ffffffff7, width: 37))
    _lru_set_reset_vec_pt_100_100_428 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[25],
      lru_q[18], lru_q[4]
    )
    self.LRU_SET_RESET_VEC_PT_100_100 <= (_lru_set_reset_vec_pt_100_100_428 == lit(0x1ffffffff6, width: 37))
    _lru_set_reset_vec_pt_101_101_429 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24],
      lru_q[17], lru_q[3]
    )
    self.LRU_SET_RESET_VEC_PT_101_101 <= (_lru_set_reset_vec_pt_101_101_429 == lit(0x1ffffffff9, width: 37))
    _lru_set_reset_vec_pt_102_102_430 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24],
      lru_q[17], lru_q[3]
    )
    self.LRU_SET_RESET_VEC_PT_102_102 <= (_lru_set_reset_vec_pt_102_102_430 == lit(0x1ffffffff8, width: 37))
    _lru_set_reset_vec_pt_103_103_431 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24],
      lru_q[17], lru_q[2]
    )
    self.LRU_SET_RESET_VEC_PT_103_103 <= (_lru_set_reset_vec_pt_103_103_431 == lit(0x1ffffffffb, width: 37))
    _lru_set_reset_vec_pt_104_104_432 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24],
      lru_q[17], lru_q[2]
    )
    self.LRU_SET_RESET_VEC_PT_104_104 <= (_lru_set_reset_vec_pt_104_104_432 == lit(0x1ffffffffa, width: 37))
    _lru_set_reset_vec_pt_105_105_433 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24],
      lru_q[16], lru_q[1]
    )
    self.LRU_SET_RESET_VEC_PT_105_105 <= (_lru_set_reset_vec_pt_105_105_433 == lit(0x1ffffffffd, width: 37))
    _lru_set_reset_vec_pt_106_106_434 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[1], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24],
      lru_q[16], lru_q[1]
    )
    self.LRU_SET_RESET_VEC_PT_106_106 <= (_lru_set_reset_vec_pt_106_106_434 == lit(0x1ffffffffc, width: 37))
    _lru_set_reset_vec_pt_107_107_435 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[0], lru_q[30], lru_q[28], lru_q[24],
      lru_q[16], lru_q[0]
    )
    self.LRU_SET_RESET_VEC_PT_107_107 <= (_lru_set_reset_vec_pt_107_107_435 == lit(0x1fffffffff, width: 37))
    _lru_set_reset_vec_pt_108_108_436 = cat(
      lru_update_event_q[4], entry_valid_watermarked[31], entry_valid_watermarked[30],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], lru_q[30], lru_q[28], lru_q[24],
      lru_q[16], lru_q[0]
    )
    self.LRU_SET_RESET_VEC_PT_108_108 <= (_lru_set_reset_vec_pt_108_108_436 == lit(0x1ffffffffe, width: 37))
    _lru_set_reset_vec_pt_109_109_437 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31]
    )
    self.LRU_SET_RESET_VEC_PT_109_109 <= (_lru_set_reset_vec_pt_109_109_437 == lit(0x3ffffffff, width: 36))
    _lru_set_reset_vec_pt_110_110_438 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[30]
    )
    self.LRU_SET_RESET_VEC_PT_110_110 <= (_lru_set_reset_vec_pt_110_110_438 == lit(0x3ffffffff, width: 36))
    _lru_set_reset_vec_pt_111_111_439 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[30], entry_valid_watermarked[29], entry_valid_watermarked[28],
      entry_valid_watermarked[27], entry_valid_watermarked[26], entry_valid_watermarked[25],
      entry_valid_watermarked[24], entry_valid_watermarked[23], entry_valid_watermarked[22],
      entry_valid_watermarked[21], entry_valid_watermarked[20], entry_valid_watermarked[19],
      entry_valid_watermarked[18], entry_valid_watermarked[17], entry_valid_watermarked[16],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30]
    )
    self.LRU_SET_RESET_VEC_PT_111_111 <= (_lru_set_reset_vec_pt_111_111_439 == lit(0x3fffffffd, width: 36))
    _lru_set_reset_vec_pt_112_112_440 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[29], entry_valid_watermarked[28], entry_valid_watermarked[27],
      entry_valid_watermarked[26], entry_valid_watermarked[25], entry_valid_watermarked[24],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0],
      entry_match_q[31], entry_match_q[30], entry_match_q[29]
    )
    self.LRU_SET_RESET_VEC_PT_112_112 <= (_lru_set_reset_vec_pt_112_112_440 == lit(0x3fffffff9, width: 36))
    _lru_set_reset_vec_pt_113_113_441 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29]
    )
    self.LRU_SET_RESET_VEC_PT_113_113 <= (_lru_set_reset_vec_pt_113_113_441 == lit(0xffffffff9, width: 38))
    _lru_set_reset_vec_pt_114_114_442 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[28]
    )
    self.LRU_SET_RESET_VEC_PT_114_114 <= (_lru_set_reset_vec_pt_114_114_442 == lit(0x3ffffffff, width: 36))
    _lru_set_reset_vec_pt_115_115_443 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28]
    )
    self.LRU_SET_RESET_VEC_PT_115_115 <= (_lru_set_reset_vec_pt_115_115_443 == lit(0x1ffffffff1, width: 39))
    _lru_set_reset_vec_pt_116_116_444 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[27], entry_valid_watermarked[26], entry_valid_watermarked[25],
      entry_valid_watermarked[24], entry_valid_watermarked[23], entry_valid_watermarked[22],
      entry_valid_watermarked[21], entry_valid_watermarked[20], entry_valid_watermarked[19],
      entry_valid_watermarked[18], entry_valid_watermarked[17], entry_valid_watermarked[16],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30], entry_match_q[29],
      entry_match_q[28], entry_match_q[27]
    )
    self.LRU_SET_RESET_VEC_PT_116_116 <= (_lru_set_reset_vec_pt_116_116_444 == lit(0x3ffffffe1, width: 36))
    _lru_set_reset_vec_pt_117_117_445 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27]
    )
    self.LRU_SET_RESET_VEC_PT_117_117 <= (_lru_set_reset_vec_pt_117_117_445 == lit(0x3fffffffe1, width: 40))
    _lru_set_reset_vec_pt_118_118_446 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[26]
    )
    self.LRU_SET_RESET_VEC_PT_118_118 <= (_lru_set_reset_vec_pt_118_118_446 == lit(0x3fffffffe1, width: 40))
    _lru_set_reset_vec_pt_119_119_447 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26]
    )
    self.LRU_SET_RESET_VEC_PT_119_119 <= (_lru_set_reset_vec_pt_119_119_447 == lit(0x7fffffffc1, width: 41))
    _lru_set_reset_vec_pt_120_120_448 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25]
    )
    self.LRU_SET_RESET_VEC_PT_120_120 <= (_lru_set_reset_vec_pt_120_120_448 == lit(0xffffffff81, width: 42))
    _lru_set_reset_vec_pt_121_121_449 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[24]
    )
    self.LRU_SET_RESET_VEC_PT_121_121 <= (_lru_set_reset_vec_pt_121_121_449 == lit(0x3ffffffff, width: 36))
    _lru_set_reset_vec_pt_122_122_450 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24]
    )
    self.LRU_SET_RESET_VEC_PT_122_122 <= (_lru_set_reset_vec_pt_122_122_450 == lit(0x1ffffffff01, width: 43))
    _lru_set_reset_vec_pt_123_123_451 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[23], entry_valid_watermarked[22], entry_valid_watermarked[21],
      entry_valid_watermarked[20], entry_valid_watermarked[19], entry_valid_watermarked[18],
      entry_valid_watermarked[17], entry_valid_watermarked[16], entry_valid_watermarked[15],
      entry_valid_watermarked[14], entry_valid_watermarked[13], entry_valid_watermarked[12],
      entry_valid_watermarked[11], entry_valid_watermarked[10], entry_valid_watermarked[9],
      entry_valid_watermarked[8], entry_valid_watermarked[7], entry_valid_watermarked[6],
      entry_valid_watermarked[5], entry_valid_watermarked[4], entry_valid_watermarked[3],
      entry_valid_watermarked[2], entry_valid_watermarked[1], entry_valid_watermarked[0],
      entry_match_q[31], entry_match_q[30], entry_match_q[29], entry_match_q[28], entry_match_q[27],
      entry_match_q[26], entry_match_q[25], entry_match_q[24], entry_match_q[23]
    )
    self.LRU_SET_RESET_VEC_PT_123_123 <= (_lru_set_reset_vec_pt_123_123_451 == lit(0x3fffffe01, width: 36))
    _lru_set_reset_vec_pt_124_124_452 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23]
    )
    self.LRU_SET_RESET_VEC_PT_124_124 <= (_lru_set_reset_vec_pt_124_124_452 == lit(0x3fffffffe01, width: 44))
    _lru_set_reset_vec_pt_125_125_453 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[22]
    )
    self.LRU_SET_RESET_VEC_PT_125_125 <= (_lru_set_reset_vec_pt_125_125_453 == lit(0x3fffffffe01, width: 44))
    _lru_set_reset_vec_pt_126_126_454 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22]
    )
    self.LRU_SET_RESET_VEC_PT_126_126 <= (_lru_set_reset_vec_pt_126_126_454 == lit(0x7fffffffc01, width: 45))
    _lru_set_reset_vec_pt_127_127_455 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21]
    )
    self.LRU_SET_RESET_VEC_PT_127_127 <= (_lru_set_reset_vec_pt_127_127_455 == lit(0xffffffff801, width: 46))
    _lru_set_reset_vec_pt_128_128_456 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[20]
    )
    self.LRU_SET_RESET_VEC_PT_128_128 <= (_lru_set_reset_vec_pt_128_128_456 == lit(0x3fffffffe01, width: 44))
    _lru_set_reset_vec_pt_129_129_457 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20]
    )
    self.LRU_SET_RESET_VEC_PT_129_129 <= (_lru_set_reset_vec_pt_129_129_457 == lit(0x1ffffffff001, width: 47))
    _lru_set_reset_vec_pt_130_130_458 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19]
    )
    self.LRU_SET_RESET_VEC_PT_130_130 <= (_lru_set_reset_vec_pt_130_130_458 == lit(0x3fffffffe001, width: 48))
    _lru_set_reset_vec_pt_131_131_459 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[18]
    )
    self.LRU_SET_RESET_VEC_PT_131_131 <= (_lru_set_reset_vec_pt_131_131_459 == lit(0x3fffffffe001, width: 48))
    _lru_set_reset_vec_pt_132_132_460 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18]
    )
    self.LRU_SET_RESET_VEC_PT_132_132 <= (_lru_set_reset_vec_pt_132_132_460 == lit(0x7fffffffc001, width: 49))
    _lru_set_reset_vec_pt_133_133_461 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17]
    )
    self.LRU_SET_RESET_VEC_PT_133_133 <= (_lru_set_reset_vec_pt_133_133_461 == lit(0xffffffff8001, width: 50))
    _lru_set_reset_vec_pt_134_134_462 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_match_q[16]
    )
    self.LRU_SET_RESET_VEC_PT_134_134 <= (_lru_set_reset_vec_pt_134_134_462 == lit(0x3ffff, width: 20))
    _lru_set_reset_vec_pt_135_135_463 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16]
    )
    self.LRU_SET_RESET_VEC_PT_135_135 <= (_lru_set_reset_vec_pt_135_135_463 == lit(0x1ffffffff0001, width: 51))
    _lru_set_reset_vec_pt_136_136_464 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[15], entry_valid_watermarked[14], entry_valid_watermarked[13],
      entry_valid_watermarked[12], entry_valid_watermarked[11], entry_valid_watermarked[10],
      entry_valid_watermarked[9], entry_valid_watermarked[8], entry_valid_watermarked[7],
      entry_valid_watermarked[6], entry_valid_watermarked[5], entry_valid_watermarked[4],
      entry_valid_watermarked[3], entry_valid_watermarked[2], entry_valid_watermarked[1],
      entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30], entry_match_q[29],
      entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25], entry_match_q[24],
      entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20], entry_match_q[19],
      entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15]
    )
    self.LRU_SET_RESET_VEC_PT_136_136 <= (_lru_set_reset_vec_pt_136_136_464 == lit(0x3fffe0001, width: 36))
    _lru_set_reset_vec_pt_137_137_465 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15]
    )
    self.LRU_SET_RESET_VEC_PT_137_137 <= (_lru_set_reset_vec_pt_137_137_465 == lit(0x3fffffffe0001, width: 52))
    _lru_set_reset_vec_pt_138_138_466 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[14]
    )
    self.LRU_SET_RESET_VEC_PT_138_138 <= (_lru_set_reset_vec_pt_138_138_466 == lit(0x3fffffffe0001, width: 52))
    _lru_set_reset_vec_pt_139_139_467 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14]
    )
    self.LRU_SET_RESET_VEC_PT_139_139 <= (_lru_set_reset_vec_pt_139_139_467 == lit(0x7fffffffc0001, width: 53))
    _lru_set_reset_vec_pt_140_140_468 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13]
    )
    self.LRU_SET_RESET_VEC_PT_140_140 <= (_lru_set_reset_vec_pt_140_140_468 == lit(0xffffffff80001, width: 54))
    _lru_set_reset_vec_pt_141_141_469 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[12]
    )
    self.LRU_SET_RESET_VEC_PT_141_141 <= (_lru_set_reset_vec_pt_141_141_469 == lit(0x3fffffffe0001, width: 52))
    _lru_set_reset_vec_pt_142_142_470 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12]
    )
    self.LRU_SET_RESET_VEC_PT_142_142 <= (_lru_set_reset_vec_pt_142_142_470 == lit(0x1ffffffff00001, width: 55))
    _lru_set_reset_vec_pt_143_143_471 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11]
    )
    self.LRU_SET_RESET_VEC_PT_143_143 <= (_lru_set_reset_vec_pt_143_143_471 == lit(0x3fffffffe00001, width: 56))
    _lru_set_reset_vec_pt_144_144_472 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[10]
    )
    self.LRU_SET_RESET_VEC_PT_144_144 <= (_lru_set_reset_vec_pt_144_144_472 == lit(0x3fffffffe00001, width: 56))
    _lru_set_reset_vec_pt_145_145_473 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10]
    )
    self.LRU_SET_RESET_VEC_PT_145_145 <= (_lru_set_reset_vec_pt_145_145_473 == lit(0x7fffffffc00001, width: 57))
    _lru_set_reset_vec_pt_146_146_474 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9]
    )
    self.LRU_SET_RESET_VEC_PT_146_146 <= (_lru_set_reset_vec_pt_146_146_474 == lit(0xffffffff800001, width: 58))
    _lru_set_reset_vec_pt_147_147_475 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_match_q[31], entry_match_q[30], entry_match_q[29], entry_match_q[28], entry_match_q[27],
      entry_match_q[26], entry_match_q[25], entry_match_q[24], entry_match_q[23], entry_match_q[22],
      entry_match_q[21], entry_match_q[20], entry_match_q[19], entry_match_q[18], entry_match_q[17],
      entry_match_q[16], entry_match_q[8]
    )
    self.LRU_SET_RESET_VEC_PT_147_147 <= (_lru_set_reset_vec_pt_147_147_475 == lit(0x3fffffe0001, width: 44))
    _lru_set_reset_vec_pt_148_148_476 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9], entry_match_q[8]
    )
    self.LRU_SET_RESET_VEC_PT_148_148 <= (_lru_set_reset_vec_pt_148_148_476 == lit(0x1ffffffff000001, width: 59))
    _lru_set_reset_vec_pt_149_149_477 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9], entry_match_q[8], entry_match_q[7]
    )
    self.LRU_SET_RESET_VEC_PT_149_149 <= (_lru_set_reset_vec_pt_149_149_477 == lit(0x3fffffffe000001, width: 60))
    _lru_set_reset_vec_pt_150_150_478 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9], entry_match_q[8], entry_match_q[6]
    )
    self.LRU_SET_RESET_VEC_PT_150_150 <= (_lru_set_reset_vec_pt_150_150_478 == lit(0x3fffffffe000001, width: 60))
    _lru_set_reset_vec_pt_151_151_479 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9], entry_match_q[8], entry_match_q[7], entry_match_q[6]
    )
    self.LRU_SET_RESET_VEC_PT_151_151 <= (_lru_set_reset_vec_pt_151_151_479 == lit(0x7fffffffc000001, width: 61))
    _lru_set_reset_vec_pt_152_152_480 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9], entry_match_q[8], entry_match_q[7], entry_match_q[6], entry_match_q[5]
    )
    self.LRU_SET_RESET_VEC_PT_152_152 <= (_lru_set_reset_vec_pt_152_152_480 == lit(0xffffffff8000001, width: 62))
    _lru_set_reset_vec_pt_153_153_481 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_match_q[31], entry_match_q[30], entry_match_q[29],
      entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25], entry_match_q[24],
      entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20], entry_match_q[19],
      entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15], entry_match_q[14],
      entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9],
      entry_match_q[8], entry_match_q[4]
    )
    self.LRU_SET_RESET_VEC_PT_153_153 <= (_lru_set_reset_vec_pt_153_153_481 == lit(0x3ffffffe000001, width: 56))
    _lru_set_reset_vec_pt_154_154_482 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9], entry_match_q[8], entry_match_q[7], entry_match_q[6], entry_match_q[5],
      entry_match_q[4]
    )
    self.LRU_SET_RESET_VEC_PT_154_154 <= (_lru_set_reset_vec_pt_154_154_482 == lit(0x1ffffffff0000001, width: 63))
    _lru_set_reset_vec_pt_155_155_483 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9], entry_match_q[8], entry_match_q[7], entry_match_q[6], entry_match_q[5],
      entry_match_q[4], entry_match_q[3]
    )
    self.LRU_SET_RESET_VEC_PT_155_155 <= (_lru_set_reset_vec_pt_155_155_483 == lit(0x3fffffffe0000001, width: 64))
    _lru_set_reset_vec_pt_156_156_484 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_match_q[31], entry_match_q[30], entry_match_q[29], entry_match_q[28], entry_match_q[27],
      entry_match_q[26], entry_match_q[25], entry_match_q[24], entry_match_q[23], entry_match_q[22],
      entry_match_q[21], entry_match_q[20], entry_match_q[19], entry_match_q[18], entry_match_q[17],
      entry_match_q[16], entry_match_q[15], entry_match_q[14], entry_match_q[13], entry_match_q[12],
      entry_match_q[11], entry_match_q[10], entry_match_q[9], entry_match_q[8], entry_match_q[7],
      entry_match_q[6], entry_match_q[5], entry_match_q[4], entry_match_q[2]
    )
    self.LRU_SET_RESET_VEC_PT_156_156 <= (_lru_set_reset_vec_pt_156_156_484 == lit(0xfffffffe0000001, width: 62))
    _lru_set_reset_vec_pt_157_157_485 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9], entry_match_q[8], entry_match_q[7], entry_match_q[6], entry_match_q[5],
      entry_match_q[4], entry_match_q[3], entry_match_q[2]
    )
    self.LRU_SET_RESET_VEC_PT_157_157 <= (_lru_set_reset_vec_pt_157_157_485 == lit(0x7fffffffc0000001, width: 65))
    _lru_set_reset_vec_pt_158_158_486 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_match_q[31], entry_match_q[30], entry_match_q[29],
      entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25], entry_match_q[24],
      entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20], entry_match_q[19],
      entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15], entry_match_q[14],
      entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10], entry_match_q[9],
      entry_match_q[8], entry_match_q[7], entry_match_q[6], entry_match_q[5], entry_match_q[4],
      entry_match_q[3], entry_match_q[2], entry_match_q[1]
    )
    self.LRU_SET_RESET_VEC_PT_158_158 <= (_lru_set_reset_vec_pt_158_158_486 == lit(0x7fffffff80000001, width: 65))
    _lru_set_reset_vec_pt_159_159_487 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9], entry_match_q[8], entry_match_q[7], entry_match_q[6], entry_match_q[5],
      entry_match_q[4], entry_match_q[3], entry_match_q[2], entry_match_q[1]
    )
    self.LRU_SET_RESET_VEC_PT_159_159 <= (_lru_set_reset_vec_pt_159_159_487 == lit(0xffffffff80000001, width: 66))
    _lru_set_reset_vec_pt_160_160_488 = cat(
      lru_update_event_q[4], lru_update_event_q[3], lru_update_event_q[2],
      entry_valid_watermarked[31], entry_valid_watermarked[30], entry_valid_watermarked[29],
      entry_valid_watermarked[28], entry_valid_watermarked[27], entry_valid_watermarked[26],
      entry_valid_watermarked[25], entry_valid_watermarked[24], entry_valid_watermarked[23],
      entry_valid_watermarked[22], entry_valid_watermarked[21], entry_valid_watermarked[20],
      entry_valid_watermarked[19], entry_valid_watermarked[18], entry_valid_watermarked[17],
      entry_valid_watermarked[16], entry_valid_watermarked[15], entry_valid_watermarked[14],
      entry_valid_watermarked[13], entry_valid_watermarked[12], entry_valid_watermarked[11],
      entry_valid_watermarked[10], entry_valid_watermarked[9], entry_valid_watermarked[8],
      entry_valid_watermarked[7], entry_valid_watermarked[6], entry_valid_watermarked[5],
      entry_valid_watermarked[4], entry_valid_watermarked[3], entry_valid_watermarked[2],
      entry_valid_watermarked[1], entry_valid_watermarked[0], entry_match_q[31], entry_match_q[30],
      entry_match_q[29], entry_match_q[28], entry_match_q[27], entry_match_q[26], entry_match_q[25],
      entry_match_q[24], entry_match_q[23], entry_match_q[22], entry_match_q[21], entry_match_q[20],
      entry_match_q[19], entry_match_q[18], entry_match_q[17], entry_match_q[16], entry_match_q[15],
      entry_match_q[14], entry_match_q[13], entry_match_q[12], entry_match_q[11], entry_match_q[10],
      entry_match_q[9], entry_match_q[8], entry_match_q[7], entry_match_q[6], entry_match_q[5],
      entry_match_q[4], entry_match_q[3], entry_match_q[2], entry_match_q[1], entry_match_q[0]
    )
    self.LRU_SET_RESET_VEC_PT_160_160 <= (_lru_set_reset_vec_pt_160_160_488 == lit(0x1ffffffff00000001, width: 67))
    self.LRU_SET_RESET_VEC_PT <= cat(
      self.LRU_SET_RESET_VEC_PT_160_160, self.LRU_SET_RESET_VEC_PT_159_159,
      self.LRU_SET_RESET_VEC_PT_158_158, self.LRU_SET_RESET_VEC_PT_157_157,
      self.LRU_SET_RESET_VEC_PT_156_156, self.LRU_SET_RESET_VEC_PT_155_155,
      self.LRU_SET_RESET_VEC_PT_154_154, self.LRU_SET_RESET_VEC_PT_153_153,
      self.LRU_SET_RESET_VEC_PT_152_152, self.LRU_SET_RESET_VEC_PT_151_151,
      self.LRU_SET_RESET_VEC_PT_150_150, self.LRU_SET_RESET_VEC_PT_149_149,
      self.LRU_SET_RESET_VEC_PT_148_148, self.LRU_SET_RESET_VEC_PT_147_147,
      self.LRU_SET_RESET_VEC_PT_146_146, self.LRU_SET_RESET_VEC_PT_145_145,
      self.LRU_SET_RESET_VEC_PT_144_144, self.LRU_SET_RESET_VEC_PT_143_143,
      self.LRU_SET_RESET_VEC_PT_142_142, self.LRU_SET_RESET_VEC_PT_141_141,
      self.LRU_SET_RESET_VEC_PT_140_140, self.LRU_SET_RESET_VEC_PT_139_139,
      self.LRU_SET_RESET_VEC_PT_138_138, self.LRU_SET_RESET_VEC_PT_137_137,
      self.LRU_SET_RESET_VEC_PT_136_136, self.LRU_SET_RESET_VEC_PT_135_135,
      self.LRU_SET_RESET_VEC_PT_134_134, self.LRU_SET_RESET_VEC_PT_133_133,
      self.LRU_SET_RESET_VEC_PT_132_132, self.LRU_SET_RESET_VEC_PT_131_131,
      self.LRU_SET_RESET_VEC_PT_130_130, self.LRU_SET_RESET_VEC_PT_129_129,
      self.LRU_SET_RESET_VEC_PT_128_128, self.LRU_SET_RESET_VEC_PT_127_127,
      self.LRU_SET_RESET_VEC_PT_126_126, self.LRU_SET_RESET_VEC_PT_125_125,
      self.LRU_SET_RESET_VEC_PT_124_124, self.LRU_SET_RESET_VEC_PT_123_123,
      self.LRU_SET_RESET_VEC_PT_122_122, self.LRU_SET_RESET_VEC_PT_121_121,
      self.LRU_SET_RESET_VEC_PT_120_120, self.LRU_SET_RESET_VEC_PT_119_119,
      self.LRU_SET_RESET_VEC_PT_118_118, self.LRU_SET_RESET_VEC_PT_117_117,
      self.LRU_SET_RESET_VEC_PT_116_116, self.LRU_SET_RESET_VEC_PT_115_115,
      self.LRU_SET_RESET_VEC_PT_114_114, self.LRU_SET_RESET_VEC_PT_113_113,
      self.LRU_SET_RESET_VEC_PT_112_112, self.LRU_SET_RESET_VEC_PT_111_111,
      self.LRU_SET_RESET_VEC_PT_110_110, self.LRU_SET_RESET_VEC_PT_109_109,
      self.LRU_SET_RESET_VEC_PT_108_108, self.LRU_SET_RESET_VEC_PT_107_107,
      self.LRU_SET_RESET_VEC_PT_106_106, self.LRU_SET_RESET_VEC_PT_105_105,
      self.LRU_SET_RESET_VEC_PT_104_104, self.LRU_SET_RESET_VEC_PT_103_103,
      self.LRU_SET_RESET_VEC_PT_102_102, self.LRU_SET_RESET_VEC_PT_101_101,
      self.LRU_SET_RESET_VEC_PT_100_100, self.LRU_SET_RESET_VEC_PT_99_99,
      self.LRU_SET_RESET_VEC_PT_98_98, self.LRU_SET_RESET_VEC_PT_97_97,
      self.LRU_SET_RESET_VEC_PT_96_96, self.LRU_SET_RESET_VEC_PT_95_95,
      self.LRU_SET_RESET_VEC_PT_94_94, self.LRU_SET_RESET_VEC_PT_93_93,
      self.LRU_SET_RESET_VEC_PT_92_92, self.LRU_SET_RESET_VEC_PT_91_91,
      self.LRU_SET_RESET_VEC_PT_90_90, self.LRU_SET_RESET_VEC_PT_89_89,
      self.LRU_SET_RESET_VEC_PT_88_88, self.LRU_SET_RESET_VEC_PT_87_87,
      self.LRU_SET_RESET_VEC_PT_86_86, self.LRU_SET_RESET_VEC_PT_85_85,
      self.LRU_SET_RESET_VEC_PT_84_84, self.LRU_SET_RESET_VEC_PT_83_83,
      self.LRU_SET_RESET_VEC_PT_82_82, self.LRU_SET_RESET_VEC_PT_81_81,
      self.LRU_SET_RESET_VEC_PT_80_80, self.LRU_SET_RESET_VEC_PT_79_79,
      self.LRU_SET_RESET_VEC_PT_78_78, self.LRU_SET_RESET_VEC_PT_77_77,
      self.LRU_SET_RESET_VEC_PT_76_76, self.LRU_SET_RESET_VEC_PT_75_75,
      self.LRU_SET_RESET_VEC_PT_74_74, self.LRU_SET_RESET_VEC_PT_73_73,
      self.LRU_SET_RESET_VEC_PT_72_72, self.LRU_SET_RESET_VEC_PT_71_71,
      self.LRU_SET_RESET_VEC_PT_70_70, self.LRU_SET_RESET_VEC_PT_69_69,
      self.LRU_SET_RESET_VEC_PT_68_68, self.LRU_SET_RESET_VEC_PT_67_67,
      self.LRU_SET_RESET_VEC_PT_66_66, self.LRU_SET_RESET_VEC_PT_65_65,
      self.LRU_SET_RESET_VEC_PT_64_64, self.LRU_SET_RESET_VEC_PT_63_63,
      self.LRU_SET_RESET_VEC_PT_62_62, self.LRU_SET_RESET_VEC_PT_61_61,
      self.LRU_SET_RESET_VEC_PT_60_60, self.LRU_SET_RESET_VEC_PT_59_59,
      self.LRU_SET_RESET_VEC_PT_58_58, self.LRU_SET_RESET_VEC_PT_57_57,
      self.LRU_SET_RESET_VEC_PT_56_56, self.LRU_SET_RESET_VEC_PT_55_55,
      self.LRU_SET_RESET_VEC_PT_54_54, self.LRU_SET_RESET_VEC_PT_53_53,
      self.LRU_SET_RESET_VEC_PT_52_52, self.LRU_SET_RESET_VEC_PT_51_51,
      self.LRU_SET_RESET_VEC_PT_50_50, self.LRU_SET_RESET_VEC_PT_49_49,
      self.LRU_SET_RESET_VEC_PT_48_48, self.LRU_SET_RESET_VEC_PT_47_47,
      self.LRU_SET_RESET_VEC_PT_46_46, self.LRU_SET_RESET_VEC_PT_45_45,
      self.LRU_SET_RESET_VEC_PT_44_44, self.LRU_SET_RESET_VEC_PT_43_43,
      self.LRU_SET_RESET_VEC_PT_42_42, self.LRU_SET_RESET_VEC_PT_41_41,
      self.LRU_SET_RESET_VEC_PT_40_40, self.LRU_SET_RESET_VEC_PT_39_39,
      self.LRU_SET_RESET_VEC_PT_38_38, self.LRU_SET_RESET_VEC_PT_37_37,
      self.LRU_SET_RESET_VEC_PT_36_36, self.LRU_SET_RESET_VEC_PT_35_35,
      self.LRU_SET_RESET_VEC_PT_34_34, self.LRU_SET_RESET_VEC_PT_33_33,
      self.LRU_SET_RESET_VEC_PT_32_32, self.LRU_SET_RESET_VEC_PT_31_31,
      self.LRU_SET_RESET_VEC_PT_30_30, self.LRU_SET_RESET_VEC_PT_29_29,
      self.LRU_SET_RESET_VEC_PT_28_28, self.LRU_SET_RESET_VEC_PT_27_27,
      self.LRU_SET_RESET_VEC_PT_26_26, self.LRU_SET_RESET_VEC_PT_25_25,
      self.LRU_SET_RESET_VEC_PT_24_24, self.LRU_SET_RESET_VEC_PT_23_23,
      self.LRU_SET_RESET_VEC_PT_22_22, self.LRU_SET_RESET_VEC_PT_21_21,
      self.LRU_SET_RESET_VEC_PT_20_20, self.LRU_SET_RESET_VEC_PT_19_19,
      self.LRU_SET_RESET_VEC_PT_18_18, self.LRU_SET_RESET_VEC_PT_17_17,
      self.LRU_SET_RESET_VEC_PT_16_16, self.LRU_SET_RESET_VEC_PT_15_15,
      self.LRU_SET_RESET_VEC_PT_14_14, self.LRU_SET_RESET_VEC_PT_13_13,
      self.LRU_SET_RESET_VEC_PT_12_12, self.LRU_SET_RESET_VEC_PT_11_11,
      self.LRU_SET_RESET_VEC_PT_10_10, self.LRU_SET_RESET_VEC_PT_9_9, self.LRU_SET_RESET_VEC_PT_8_8,
      self.LRU_SET_RESET_VEC_PT_7_7, self.LRU_SET_RESET_VEC_PT_6_6, self.LRU_SET_RESET_VEC_PT_5_5,
      self.LRU_SET_RESET_VEC_PT_4_4, self.LRU_SET_RESET_VEC_PT_3_3, self.LRU_SET_RESET_VEC_PT_2_2,
      self.LRU_SET_RESET_VEC_PT_1_1, self.LRU_SET_RESET_VEC_PT_0_0
    )
    lru_reset_vec_0_0 <= ((self.LRU_SET_RESET_VEC_PT_160_160 | self.LRU_SET_RESET_VEC_PT_107_107) | self.LRU_SET_RESET_VEC_PT_45_45)
    lru_reset_vec_1_1 <= ((self.LRU_SET_RESET_VEC_PT_157_157 | self.LRU_SET_RESET_VEC_PT_105_105) | self.LRU_SET_RESET_VEC_PT_42_42)
    lru_reset_vec_2_2 <= ((self.LRU_SET_RESET_VEC_PT_154_154 | self.LRU_SET_RESET_VEC_PT_103_103) | self.LRU_SET_RESET_VEC_PT_39_39)
    lru_reset_vec_3_3 <= ((self.LRU_SET_RESET_VEC_PT_151_151 | self.LRU_SET_RESET_VEC_PT_101_101) | self.LRU_SET_RESET_VEC_PT_36_36)
    lru_reset_vec_4_4 <= ((self.LRU_SET_RESET_VEC_PT_148_148 | self.LRU_SET_RESET_VEC_PT_99_99) | self.LRU_SET_RESET_VEC_PT_33_33)
    lru_reset_vec_5_5 <= ((self.LRU_SET_RESET_VEC_PT_145_145 | self.LRU_SET_RESET_VEC_PT_97_97) | self.LRU_SET_RESET_VEC_PT_30_30)
    lru_reset_vec_6_6 <= ((self.LRU_SET_RESET_VEC_PT_142_142 | self.LRU_SET_RESET_VEC_PT_95_95) | self.LRU_SET_RESET_VEC_PT_27_27)
    lru_reset_vec_7_7 <= ((self.LRU_SET_RESET_VEC_PT_139_139 | self.LRU_SET_RESET_VEC_PT_93_93) | self.LRU_SET_RESET_VEC_PT_24_24)
    lru_reset_vec_8_8 <= ((self.LRU_SET_RESET_VEC_PT_135_135 | self.LRU_SET_RESET_VEC_PT_91_91) | self.LRU_SET_RESET_VEC_PT_21_21)
    lru_reset_vec_9_9 <= ((self.LRU_SET_RESET_VEC_PT_132_132 | self.LRU_SET_RESET_VEC_PT_89_89) | self.LRU_SET_RESET_VEC_PT_18_18)
    lru_reset_vec_10_10 <= ((self.LRU_SET_RESET_VEC_PT_129_129 | self.LRU_SET_RESET_VEC_PT_87_87) | self.LRU_SET_RESET_VEC_PT_15_15)
    lru_reset_vec_11_11 <= ((self.LRU_SET_RESET_VEC_PT_126_126 | self.LRU_SET_RESET_VEC_PT_85_85) | self.LRU_SET_RESET_VEC_PT_12_12)
    lru_reset_vec_12_12 <= ((self.LRU_SET_RESET_VEC_PT_122_122 | self.LRU_SET_RESET_VEC_PT_83_83) | self.LRU_SET_RESET_VEC_PT_9_9)
    lru_reset_vec_13_13 <= ((self.LRU_SET_RESET_VEC_PT_119_119 | self.LRU_SET_RESET_VEC_PT_81_81) | self.LRU_SET_RESET_VEC_PT_6_6)
    lru_reset_vec_14_14 <= ((self.LRU_SET_RESET_VEC_PT_115_115 | self.LRU_SET_RESET_VEC_PT_79_79) | self.LRU_SET_RESET_VEC_PT_3_3)
    lru_reset_vec_15_15 <= ((self.LRU_SET_RESET_VEC_PT_111_111 | self.LRU_SET_RESET_VEC_PT_77_77) | self.LRU_SET_RESET_VEC_PT_0_0)
    _lru_reset_vec_16_16_489 = ((self.LRU_SET_RESET_VEC_PT_160_160 | self.LRU_SET_RESET_VEC_PT_159_159) | self.LRU_SET_RESET_VEC_PT_75_75)
    lru_reset_vec_16_16 <= ((_lru_reset_vec_16_16_489 | self.LRU_SET_RESET_VEC_PT_43_43) | self.LRU_SET_RESET_VEC_PT_42_42)
    _lru_reset_vec_17_17_490 = ((self.LRU_SET_RESET_VEC_PT_154_154 | self.LRU_SET_RESET_VEC_PT_152_152) | self.LRU_SET_RESET_VEC_PT_73_73)
    lru_reset_vec_17_17 <= ((_lru_reset_vec_17_17_490 | self.LRU_SET_RESET_VEC_PT_37_37) | self.LRU_SET_RESET_VEC_PT_36_36)
    _lru_reset_vec_18_18_491 = ((self.LRU_SET_RESET_VEC_PT_148_148 | self.LRU_SET_RESET_VEC_PT_146_146) | self.LRU_SET_RESET_VEC_PT_71_71)
    lru_reset_vec_18_18 <= ((_lru_reset_vec_18_18_491 | self.LRU_SET_RESET_VEC_PT_31_31) | self.LRU_SET_RESET_VEC_PT_30_30)
    _lru_reset_vec_19_19_492 = ((self.LRU_SET_RESET_VEC_PT_142_142 | self.LRU_SET_RESET_VEC_PT_140_140) | self.LRU_SET_RESET_VEC_PT_69_69)
    lru_reset_vec_19_19 <= ((_lru_reset_vec_19_19_492 | self.LRU_SET_RESET_VEC_PT_25_25) | self.LRU_SET_RESET_VEC_PT_24_24)
    _lru_reset_vec_20_20_493 = ((self.LRU_SET_RESET_VEC_PT_135_135 | self.LRU_SET_RESET_VEC_PT_133_133) | self.LRU_SET_RESET_VEC_PT_67_67)
    lru_reset_vec_20_20 <= ((_lru_reset_vec_20_20_493 | self.LRU_SET_RESET_VEC_PT_19_19) | self.LRU_SET_RESET_VEC_PT_18_18)
    _lru_reset_vec_21_21_494 = ((self.LRU_SET_RESET_VEC_PT_129_129 | self.LRU_SET_RESET_VEC_PT_127_127) | self.LRU_SET_RESET_VEC_PT_65_65)
    lru_reset_vec_21_21 <= ((_lru_reset_vec_21_21_494 | self.LRU_SET_RESET_VEC_PT_13_13) | self.LRU_SET_RESET_VEC_PT_12_12)
    _lru_reset_vec_22_22_495 = ((self.LRU_SET_RESET_VEC_PT_122_122 | self.LRU_SET_RESET_VEC_PT_120_120) | self.LRU_SET_RESET_VEC_PT_63_63)
    lru_reset_vec_22_22 <= ((_lru_reset_vec_22_22_495 | self.LRU_SET_RESET_VEC_PT_7_7) | self.LRU_SET_RESET_VEC_PT_6_6)
    _lru_reset_vec_23_23_496 = ((self.LRU_SET_RESET_VEC_PT_115_115 | self.LRU_SET_RESET_VEC_PT_112_112) | self.LRU_SET_RESET_VEC_PT_61_61)
    lru_reset_vec_23_23 <= ((_lru_reset_vec_23_23_496 | self.LRU_SET_RESET_VEC_PT_1_1) | self.LRU_SET_RESET_VEC_PT_0_0)
    _lru_reset_vec_24_24_497 = ((self.LRU_SET_RESET_VEC_PT_160_160 | self.LRU_SET_RESET_VEC_PT_159_159) | self.LRU_SET_RESET_VEC_PT_157_157)
    _lru_reset_vec_24_24_498 = ((_lru_reset_vec_24_24_497 | self.LRU_SET_RESET_VEC_PT_155_155) | self.LRU_SET_RESET_VEC_PT_59_59)
    _lru_reset_vec_24_24_499 = ((_lru_reset_vec_24_24_498 | self.LRU_SET_RESET_VEC_PT_40_40) | self.LRU_SET_RESET_VEC_PT_39_39)
    lru_reset_vec_24_24 <= ((_lru_reset_vec_24_24_499 | self.LRU_SET_RESET_VEC_PT_37_37) | self.LRU_SET_RESET_VEC_PT_36_36)
    _lru_reset_vec_25_25_500 = ((self.LRU_SET_RESET_VEC_PT_148_148 | self.LRU_SET_RESET_VEC_PT_146_146) | self.LRU_SET_RESET_VEC_PT_145_145)
    _lru_reset_vec_25_25_501 = ((_lru_reset_vec_25_25_500 | self.LRU_SET_RESET_VEC_PT_143_143) | self.LRU_SET_RESET_VEC_PT_57_57)
    _lru_reset_vec_25_25_502 = ((_lru_reset_vec_25_25_501 | self.LRU_SET_RESET_VEC_PT_28_28) | self.LRU_SET_RESET_VEC_PT_27_27)
    lru_reset_vec_25_25 <= ((_lru_reset_vec_25_25_502 | self.LRU_SET_RESET_VEC_PT_25_25) | self.LRU_SET_RESET_VEC_PT_24_24)
    _lru_reset_vec_26_26_503 = ((self.LRU_SET_RESET_VEC_PT_135_135 | self.LRU_SET_RESET_VEC_PT_133_133) | self.LRU_SET_RESET_VEC_PT_132_132)
    _lru_reset_vec_26_26_504 = ((_lru_reset_vec_26_26_503 | self.LRU_SET_RESET_VEC_PT_130_130) | self.LRU_SET_RESET_VEC_PT_55_55)
    _lru_reset_vec_26_26_505 = ((_lru_reset_vec_26_26_504 | self.LRU_SET_RESET_VEC_PT_16_16) | self.LRU_SET_RESET_VEC_PT_15_15)
    lru_reset_vec_26_26 <= ((_lru_reset_vec_26_26_505 | self.LRU_SET_RESET_VEC_PT_13_13) | self.LRU_SET_RESET_VEC_PT_12_12)
    _lru_reset_vec_27_27_506 = ((self.LRU_SET_RESET_VEC_PT_122_122 | self.LRU_SET_RESET_VEC_PT_120_120) | self.LRU_SET_RESET_VEC_PT_119_119)
    _lru_reset_vec_27_27_507 = ((_lru_reset_vec_27_27_506 | self.LRU_SET_RESET_VEC_PT_116_116) | self.LRU_SET_RESET_VEC_PT_53_53)
    _lru_reset_vec_27_27_508 = (((_lru_reset_vec_27_27_507 | self.LRU_SET_RESET_VEC_PT_4_4) | self.LRU_SET_RESET_VEC_PT_3_3) | self.LRU_SET_RESET_VEC_PT_1_1)
    lru_reset_vec_27_27 <= (_lru_reset_vec_27_27_508 | self.LRU_SET_RESET_VEC_PT_0_0)
    _lru_reset_vec_28_28_509 = ((_lru_reset_vec_24_24_497 | self.LRU_SET_RESET_VEC_PT_155_155) | self.LRU_SET_RESET_VEC_PT_154_154)
    _lru_reset_vec_28_28_510 = ((_lru_reset_vec_28_28_509 | self.LRU_SET_RESET_VEC_PT_152_152) | self.LRU_SET_RESET_VEC_PT_151_151)
    _lru_reset_vec_28_28_511 = ((_lru_reset_vec_28_28_510 | self.LRU_SET_RESET_VEC_PT_149_149) | self.LRU_SET_RESET_VEC_PT_51_51)
    _lru_reset_vec_28_28_512 = ((_lru_reset_vec_28_28_511 | self.LRU_SET_RESET_VEC_PT_34_34) | self.LRU_SET_RESET_VEC_PT_33_33)
    _lru_reset_vec_28_28_513 = ((_lru_reset_vec_28_28_512 | self.LRU_SET_RESET_VEC_PT_31_31) | self.LRU_SET_RESET_VEC_PT_30_30)
    _lru_reset_vec_28_28_514 = ((_lru_reset_vec_28_28_513 | self.LRU_SET_RESET_VEC_PT_28_28) | self.LRU_SET_RESET_VEC_PT_27_27)
    lru_reset_vec_28_28 <= ((_lru_reset_vec_28_28_514 | self.LRU_SET_RESET_VEC_PT_25_25) | self.LRU_SET_RESET_VEC_PT_24_24)
    _lru_reset_vec_29_29_515 = ((_lru_reset_vec_26_26_503 | self.LRU_SET_RESET_VEC_PT_130_130) | self.LRU_SET_RESET_VEC_PT_129_129)
    _lru_reset_vec_29_29_516 = ((_lru_reset_vec_29_29_515 | self.LRU_SET_RESET_VEC_PT_127_127) | self.LRU_SET_RESET_VEC_PT_126_126)
    _lru_reset_vec_29_29_517 = ((_lru_reset_vec_29_29_516 | self.LRU_SET_RESET_VEC_PT_123_123) | self.LRU_SET_RESET_VEC_PT_49_49)
    _lru_reset_vec_29_29_518 = (((_lru_reset_vec_29_29_517 | self.LRU_SET_RESET_VEC_PT_10_10) | self.LRU_SET_RESET_VEC_PT_9_9) | self.LRU_SET_RESET_VEC_PT_7_7)
    _lru_reset_vec_29_29_519 = (((_lru_reset_vec_29_29_518 | self.LRU_SET_RESET_VEC_PT_6_6) | self.LRU_SET_RESET_VEC_PT_4_4) | self.LRU_SET_RESET_VEC_PT_3_3)
    lru_reset_vec_29_29 <= ((_lru_reset_vec_29_29_519 | self.LRU_SET_RESET_VEC_PT_1_1) | self.LRU_SET_RESET_VEC_PT_0_0)
    _lru_reset_vec_30_30_520 = ((_lru_reset_vec_28_28_510 | self.LRU_SET_RESET_VEC_PT_149_149) | self.LRU_SET_RESET_VEC_PT_148_148)
    _lru_reset_vec_30_30_521 = ((_lru_reset_vec_30_30_520 | self.LRU_SET_RESET_VEC_PT_146_146) | self.LRU_SET_RESET_VEC_PT_145_145)
    _lru_reset_vec_30_30_522 = ((_lru_reset_vec_30_30_521 | self.LRU_SET_RESET_VEC_PT_143_143) | self.LRU_SET_RESET_VEC_PT_142_142)
    _lru_reset_vec_30_30_523 = ((_lru_reset_vec_30_30_522 | self.LRU_SET_RESET_VEC_PT_140_140) | self.LRU_SET_RESET_VEC_PT_139_139)
    _lru_reset_vec_30_30_524 = ((_lru_reset_vec_30_30_523 | self.LRU_SET_RESET_VEC_PT_136_136) | self.LRU_SET_RESET_VEC_PT_47_47)
    _lru_reset_vec_30_30_525 = ((_lru_reset_vec_30_30_524 | self.LRU_SET_RESET_VEC_PT_22_22) | self.LRU_SET_RESET_VEC_PT_21_21)
    _lru_reset_vec_30_30_526 = ((_lru_reset_vec_30_30_525 | self.LRU_SET_RESET_VEC_PT_19_19) | self.LRU_SET_RESET_VEC_PT_18_18)
    _lru_reset_vec_30_30_527 = ((_lru_reset_vec_30_30_526 | self.LRU_SET_RESET_VEC_PT_16_16) | self.LRU_SET_RESET_VEC_PT_15_15)
    _lru_reset_vec_30_30_528 = ((_lru_reset_vec_30_30_527 | self.LRU_SET_RESET_VEC_PT_13_13) | self.LRU_SET_RESET_VEC_PT_12_12)
    _lru_reset_vec_30_30_529 = (((_lru_reset_vec_30_30_528 | self.LRU_SET_RESET_VEC_PT_10_10) | self.LRU_SET_RESET_VEC_PT_9_9) | self.LRU_SET_RESET_VEC_PT_7_7)
    _lru_reset_vec_30_30_530 = (((_lru_reset_vec_30_30_529 | self.LRU_SET_RESET_VEC_PT_6_6) | self.LRU_SET_RESET_VEC_PT_4_4) | self.LRU_SET_RESET_VEC_PT_3_3)
    lru_reset_vec_30_30 <= ((_lru_reset_vec_30_30_530 | self.LRU_SET_RESET_VEC_PT_1_1) | self.LRU_SET_RESET_VEC_PT_0_0)
    lru_reset_vec <= cat(
      lru_reset_vec_30_30, lru_reset_vec_29_29, lru_reset_vec_28_28, lru_reset_vec_27_27,
      lru_reset_vec_26_26, lru_reset_vec_25_25, lru_reset_vec_24_24, lru_reset_vec_23_23,
      lru_reset_vec_22_22, lru_reset_vec_21_21, lru_reset_vec_20_20, lru_reset_vec_19_19,
      lru_reset_vec_18_18, lru_reset_vec_17_17, lru_reset_vec_16_16, lru_reset_vec_15_15,
      lru_reset_vec_14_14, lru_reset_vec_13_13, lru_reset_vec_12_12, lru_reset_vec_11_11,
      lru_reset_vec_10_10, lru_reset_vec_9_9, lru_reset_vec_8_8, lru_reset_vec_7_7, lru_reset_vec_6_6,
      lru_reset_vec_5_5, lru_reset_vec_4_4, lru_reset_vec_3_3, lru_reset_vec_2_2, lru_reset_vec_1_1,
      lru_reset_vec_0_0
    )
    lru_set_vec_0_0 <= ((self.LRU_SET_RESET_VEC_PT_158_158 | self.LRU_SET_RESET_VEC_PT_108_108) | self.LRU_SET_RESET_VEC_PT_46_46)
    lru_set_vec_1_1 <= ((self.LRU_SET_RESET_VEC_PT_155_155 | self.LRU_SET_RESET_VEC_PT_106_106) | self.LRU_SET_RESET_VEC_PT_44_44)
    lru_set_vec_2_2 <= ((self.LRU_SET_RESET_VEC_PT_152_152 | self.LRU_SET_RESET_VEC_PT_104_104) | self.LRU_SET_RESET_VEC_PT_41_41)
    lru_set_vec_3_3 <= ((self.LRU_SET_RESET_VEC_PT_149_149 | self.LRU_SET_RESET_VEC_PT_102_102) | self.LRU_SET_RESET_VEC_PT_38_38)
    lru_set_vec_4_4 <= ((self.LRU_SET_RESET_VEC_PT_146_146 | self.LRU_SET_RESET_VEC_PT_100_100) | self.LRU_SET_RESET_VEC_PT_35_35)
    lru_set_vec_5_5 <= ((self.LRU_SET_RESET_VEC_PT_143_143 | self.LRU_SET_RESET_VEC_PT_98_98) | self.LRU_SET_RESET_VEC_PT_32_32)
    lru_set_vec_6_6 <= ((self.LRU_SET_RESET_VEC_PT_140_140 | self.LRU_SET_RESET_VEC_PT_96_96) | self.LRU_SET_RESET_VEC_PT_29_29)
    lru_set_vec_7_7 <= ((self.LRU_SET_RESET_VEC_PT_137_137 | self.LRU_SET_RESET_VEC_PT_94_94) | self.LRU_SET_RESET_VEC_PT_26_26)
    lru_set_vec_8_8 <= ((self.LRU_SET_RESET_VEC_PT_133_133 | self.LRU_SET_RESET_VEC_PT_92_92) | self.LRU_SET_RESET_VEC_PT_23_23)
    lru_set_vec_9_9 <= ((self.LRU_SET_RESET_VEC_PT_130_130 | self.LRU_SET_RESET_VEC_PT_90_90) | self.LRU_SET_RESET_VEC_PT_20_20)
    lru_set_vec_10_10 <= ((self.LRU_SET_RESET_VEC_PT_127_127 | self.LRU_SET_RESET_VEC_PT_88_88) | self.LRU_SET_RESET_VEC_PT_17_17)
    lru_set_vec_11_11 <= ((self.LRU_SET_RESET_VEC_PT_124_124 | self.LRU_SET_RESET_VEC_PT_86_86) | self.LRU_SET_RESET_VEC_PT_14_14)
    lru_set_vec_12_12 <= ((self.LRU_SET_RESET_VEC_PT_120_120 | self.LRU_SET_RESET_VEC_PT_84_84) | self.LRU_SET_RESET_VEC_PT_11_11)
    lru_set_vec_13_13 <= ((self.LRU_SET_RESET_VEC_PT_117_117 | self.LRU_SET_RESET_VEC_PT_82_82) | self.LRU_SET_RESET_VEC_PT_8_8)
    lru_set_vec_14_14 <= ((self.LRU_SET_RESET_VEC_PT_113_113 | self.LRU_SET_RESET_VEC_PT_80_80) | self.LRU_SET_RESET_VEC_PT_5_5)
    lru_set_vec_15_15 <= ((self.LRU_SET_RESET_VEC_PT_109_109 | self.LRU_SET_RESET_VEC_PT_78_78) | self.LRU_SET_RESET_VEC_PT_2_2)
    _lru_set_vec_16_16_531 = ((self.LRU_SET_RESET_VEC_PT_156_156 | self.LRU_SET_RESET_VEC_PT_155_155) | self.LRU_SET_RESET_VEC_PT_76_76)
    lru_set_vec_16_16 <= ((_lru_set_vec_16_16_531 | self.LRU_SET_RESET_VEC_PT_46_46) | self.LRU_SET_RESET_VEC_PT_45_45)
    _lru_set_vec_17_17_532 = ((self.LRU_SET_RESET_VEC_PT_150_150 | self.LRU_SET_RESET_VEC_PT_149_149) | self.LRU_SET_RESET_VEC_PT_74_74)
    lru_set_vec_17_17 <= ((_lru_set_vec_17_17_532 | self.LRU_SET_RESET_VEC_PT_41_41) | self.LRU_SET_RESET_VEC_PT_39_39)
    _lru_set_vec_18_18_533 = ((self.LRU_SET_RESET_VEC_PT_144_144 | self.LRU_SET_RESET_VEC_PT_143_143) | self.LRU_SET_RESET_VEC_PT_72_72)
    lru_set_vec_18_18 <= ((_lru_set_vec_18_18_533 | self.LRU_SET_RESET_VEC_PT_35_35) | self.LRU_SET_RESET_VEC_PT_33_33)
    _lru_set_vec_19_19_534 = ((self.LRU_SET_RESET_VEC_PT_138_138 | self.LRU_SET_RESET_VEC_PT_137_137) | self.LRU_SET_RESET_VEC_PT_70_70)
    lru_set_vec_19_19 <= ((_lru_set_vec_19_19_534 | self.LRU_SET_RESET_VEC_PT_29_29) | self.LRU_SET_RESET_VEC_PT_27_27)
    _lru_set_vec_20_20_535 = ((self.LRU_SET_RESET_VEC_PT_131_131 | self.LRU_SET_RESET_VEC_PT_130_130) | self.LRU_SET_RESET_VEC_PT_68_68)
    lru_set_vec_20_20 <= ((_lru_set_vec_20_20_535 | self.LRU_SET_RESET_VEC_PT_23_23) | self.LRU_SET_RESET_VEC_PT_21_21)
    _lru_set_vec_21_21_536 = ((self.LRU_SET_RESET_VEC_PT_125_125 | self.LRU_SET_RESET_VEC_PT_124_124) | self.LRU_SET_RESET_VEC_PT_66_66)
    lru_set_vec_21_21 <= ((_lru_set_vec_21_21_536 | self.LRU_SET_RESET_VEC_PT_17_17) | self.LRU_SET_RESET_VEC_PT_15_15)
    _lru_set_vec_22_22_537 = ((self.LRU_SET_RESET_VEC_PT_118_118 | self.LRU_SET_RESET_VEC_PT_117_117) | self.LRU_SET_RESET_VEC_PT_64_64)
    lru_set_vec_22_22 <= ((_lru_set_vec_22_22_537 | self.LRU_SET_RESET_VEC_PT_11_11) | self.LRU_SET_RESET_VEC_PT_9_9)
    _lru_set_vec_23_23_538 = ((self.LRU_SET_RESET_VEC_PT_110_110 | self.LRU_SET_RESET_VEC_PT_109_109) | self.LRU_SET_RESET_VEC_PT_62_62)
    lru_set_vec_23_23 <= ((_lru_set_vec_23_23_538 | self.LRU_SET_RESET_VEC_PT_5_5) | self.LRU_SET_RESET_VEC_PT_3_3)
    _lru_set_vec_24_24_539 = ((self.LRU_SET_RESET_VEC_PT_153_153 | self.LRU_SET_RESET_VEC_PT_152_152) | self.LRU_SET_RESET_VEC_PT_150_150)
    _lru_set_vec_24_24_540 = ((_lru_set_vec_24_24_539 | self.LRU_SET_RESET_VEC_PT_149_149) | self.LRU_SET_RESET_VEC_PT_60_60)
    _lru_set_vec_24_24_541 = (((_lru_set_vec_24_24_540 | self.LRU_SET_RESET_VEC_PT_46_46) | self.LRU_SET_RESET_VEC_PT_45_45) | self.LRU_SET_RESET_VEC_PT_44_44)
    lru_set_vec_24_24 <= (_lru_set_vec_24_24_541 | self.LRU_SET_RESET_VEC_PT_42_42)
    _lru_set_vec_25_25_542 = ((self.LRU_SET_RESET_VEC_PT_141_141 | self.LRU_SET_RESET_VEC_PT_140_140) | self.LRU_SET_RESET_VEC_PT_138_138)
    _lru_set_vec_25_25_543 = ((_lru_set_vec_25_25_542 | self.LRU_SET_RESET_VEC_PT_137_137) | self.LRU_SET_RESET_VEC_PT_58_58)
    _lru_set_vec_25_25_544 = (((_lru_set_vec_25_25_543 | self.LRU_SET_RESET_VEC_PT_35_35) | self.LRU_SET_RESET_VEC_PT_33_33) | self.LRU_SET_RESET_VEC_PT_32_32)
    lru_set_vec_25_25 <= (_lru_set_vec_25_25_544 | self.LRU_SET_RESET_VEC_PT_30_30)
    _lru_set_vec_26_26_545 = ((self.LRU_SET_RESET_VEC_PT_128_128 | self.LRU_SET_RESET_VEC_PT_127_127) | self.LRU_SET_RESET_VEC_PT_125_125)
    _lru_set_vec_26_26_546 = ((_lru_set_vec_26_26_545 | self.LRU_SET_RESET_VEC_PT_124_124) | self.LRU_SET_RESET_VEC_PT_56_56)
    _lru_set_vec_26_26_547 = (((_lru_set_vec_26_26_546 | self.LRU_SET_RESET_VEC_PT_23_23) | self.LRU_SET_RESET_VEC_PT_21_21) | self.LRU_SET_RESET_VEC_PT_20_20)
    lru_set_vec_26_26 <= (_lru_set_vec_26_26_547 | self.LRU_SET_RESET_VEC_PT_18_18)
    _lru_set_vec_27_27_548 = ((self.LRU_SET_RESET_VEC_PT_114_114 | self.LRU_SET_RESET_VEC_PT_113_113) | self.LRU_SET_RESET_VEC_PT_110_110)
    _lru_set_vec_27_27_549 = ((_lru_set_vec_27_27_548 | self.LRU_SET_RESET_VEC_PT_109_109) | self.LRU_SET_RESET_VEC_PT_54_54)
    _lru_set_vec_27_27_550 = (((_lru_set_vec_27_27_549 | self.LRU_SET_RESET_VEC_PT_11_11) | self.LRU_SET_RESET_VEC_PT_9_9) | self.LRU_SET_RESET_VEC_PT_8_8)
    lru_set_vec_27_27 <= (_lru_set_vec_27_27_550 | self.LRU_SET_RESET_VEC_PT_6_6)
    _lru_set_vec_28_28_551 = ((self.LRU_SET_RESET_VEC_PT_147_147 | self.LRU_SET_RESET_VEC_PT_146_146) | self.LRU_SET_RESET_VEC_PT_144_144)
    _lru_set_vec_28_28_552 = ((_lru_set_vec_28_28_551 | self.LRU_SET_RESET_VEC_PT_143_143) | self.LRU_SET_RESET_VEC_PT_141_141)
    _lru_set_vec_28_28_553 = ((_lru_set_vec_28_28_552 | self.LRU_SET_RESET_VEC_PT_140_140) | self.LRU_SET_RESET_VEC_PT_138_138)
    _lru_set_vec_28_28_554 = ((_lru_set_vec_28_28_553 | self.LRU_SET_RESET_VEC_PT_137_137) | self.LRU_SET_RESET_VEC_PT_52_52)
    _lru_set_vec_28_28_555 = (((_lru_set_vec_28_28_554 | self.LRU_SET_RESET_VEC_PT_46_46) | self.LRU_SET_RESET_VEC_PT_45_45) | self.LRU_SET_RESET_VEC_PT_44_44)
    _lru_set_vec_28_28_556 = (((_lru_set_vec_28_28_555 | self.LRU_SET_RESET_VEC_PT_42_42) | self.LRU_SET_RESET_VEC_PT_41_41) | self.LRU_SET_RESET_VEC_PT_39_39)
    lru_set_vec_28_28 <= ((_lru_set_vec_28_28_556 | self.LRU_SET_RESET_VEC_PT_38_38) | self.LRU_SET_RESET_VEC_PT_36_36)
    _lru_set_vec_29_29_557 = ((self.LRU_SET_RESET_VEC_PT_121_121 | self.LRU_SET_RESET_VEC_PT_120_120) | self.LRU_SET_RESET_VEC_PT_118_118)
    _lru_set_vec_29_29_558 = ((_lru_set_vec_29_29_557 | self.LRU_SET_RESET_VEC_PT_117_117) | self.LRU_SET_RESET_VEC_PT_114_114)
    _lru_set_vec_29_29_559 = ((_lru_set_vec_29_29_558 | self.LRU_SET_RESET_VEC_PT_113_113) | self.LRU_SET_RESET_VEC_PT_110_110)
    _lru_set_vec_29_29_560 = ((_lru_set_vec_29_29_559 | self.LRU_SET_RESET_VEC_PT_109_109) | self.LRU_SET_RESET_VEC_PT_50_50)
    _lru_set_vec_29_29_561 = (((_lru_set_vec_29_29_560 | self.LRU_SET_RESET_VEC_PT_23_23) | self.LRU_SET_RESET_VEC_PT_21_21) | self.LRU_SET_RESET_VEC_PT_20_20)
    _lru_set_vec_29_29_562 = (((_lru_set_vec_29_29_561 | self.LRU_SET_RESET_VEC_PT_18_18) | self.LRU_SET_RESET_VEC_PT_17_17) | self.LRU_SET_RESET_VEC_PT_15_15)
    lru_set_vec_29_29 <= ((_lru_set_vec_29_29_562 | self.LRU_SET_RESET_VEC_PT_14_14) | self.LRU_SET_RESET_VEC_PT_12_12)
    _lru_set_vec_30_30_563 = ((self.LRU_SET_RESET_VEC_PT_134_134 | self.LRU_SET_RESET_VEC_PT_133_133) | self.LRU_SET_RESET_VEC_PT_131_131)
    _lru_set_vec_30_30_564 = ((_lru_set_vec_30_30_563 | self.LRU_SET_RESET_VEC_PT_130_130) | self.LRU_SET_RESET_VEC_PT_128_128)
    _lru_set_vec_30_30_565 = ((_lru_set_vec_30_30_564 | self.LRU_SET_RESET_VEC_PT_127_127) | self.LRU_SET_RESET_VEC_PT_125_125)
    _lru_set_vec_30_30_566 = ((_lru_set_vec_30_30_565 | self.LRU_SET_RESET_VEC_PT_124_124) | self.LRU_SET_RESET_VEC_PT_121_121)
    _lru_set_vec_30_30_567 = ((_lru_set_vec_30_30_566 | self.LRU_SET_RESET_VEC_PT_120_120) | self.LRU_SET_RESET_VEC_PT_118_118)
    _lru_set_vec_30_30_568 = ((_lru_set_vec_30_30_567 | self.LRU_SET_RESET_VEC_PT_117_117) | self.LRU_SET_RESET_VEC_PT_114_114)
    _lru_set_vec_30_30_569 = ((_lru_set_vec_30_30_568 | self.LRU_SET_RESET_VEC_PT_113_113) | self.LRU_SET_RESET_VEC_PT_110_110)
    _lru_set_vec_30_30_570 = ((_lru_set_vec_30_30_569 | self.LRU_SET_RESET_VEC_PT_109_109) | self.LRU_SET_RESET_VEC_PT_48_48)
    _lru_set_vec_30_30_571 = (((_lru_set_vec_30_30_570 | self.LRU_SET_RESET_VEC_PT_46_46) | self.LRU_SET_RESET_VEC_PT_45_45) | self.LRU_SET_RESET_VEC_PT_44_44)
    _lru_set_vec_30_30_572 = (((_lru_set_vec_30_30_571 | self.LRU_SET_RESET_VEC_PT_42_42) | self.LRU_SET_RESET_VEC_PT_41_41) | self.LRU_SET_RESET_VEC_PT_39_39)
    _lru_set_vec_30_30_573 = (((_lru_set_vec_30_30_572 | self.LRU_SET_RESET_VEC_PT_38_38) | self.LRU_SET_RESET_VEC_PT_36_36) | self.LRU_SET_RESET_VEC_PT_35_35)
    _lru_set_vec_30_30_574 = (((_lru_set_vec_30_30_573 | self.LRU_SET_RESET_VEC_PT_33_33) | self.LRU_SET_RESET_VEC_PT_32_32) | self.LRU_SET_RESET_VEC_PT_30_30)
    _lru_set_vec_30_30_575 = (((_lru_set_vec_30_30_574 | self.LRU_SET_RESET_VEC_PT_29_29) | self.LRU_SET_RESET_VEC_PT_27_27) | self.LRU_SET_RESET_VEC_PT_26_26)
    lru_set_vec_30_30 <= (_lru_set_vec_30_30_575 | self.LRU_SET_RESET_VEC_PT_24_24)
    lru_set_vec <= cat(
      lru_set_vec_30_30, lru_set_vec_29_29, lru_set_vec_28_28, lru_set_vec_27_27, lru_set_vec_26_26,
      lru_set_vec_25_25, lru_set_vec_24_24, lru_set_vec_23_23, lru_set_vec_22_22, lru_set_vec_21_21,
      lru_set_vec_20_20, lru_set_vec_19_19, lru_set_vec_18_18, lru_set_vec_17_17, lru_set_vec_16_16,
      lru_set_vec_15_15, lru_set_vec_14_14, lru_set_vec_13_13, lru_set_vec_12_12, lru_set_vec_11_11,
      lru_set_vec_10_10, lru_set_vec_9_9, lru_set_vec_8_8, lru_set_vec_7_7, lru_set_vec_6_6,
      lru_set_vec_5_5, lru_set_vec_4_4, lru_set_vec_3_3, lru_set_vec_2_2, lru_set_vec_1_1,
      lru_set_vec_0_0
    )
    self.LRU_WAY_ENCODE_PT_0_0 <= (lru_eff_30_30 == lit(1, width: 1))
    self.LRU_WAY_ENCODE_PT_1_1 <= (cat(lru_eff_30_30, lru_eff_29_29) == lit(1, width: 2))
    self.LRU_WAY_ENCODE_PT_2_2 <= (cat(lru_eff_30_30, lru_eff_28_28) == lit(3, width: 2))
    self.LRU_WAY_ENCODE_PT_3_3 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_27_27) == lit(1, width: 3))
    self.LRU_WAY_ENCODE_PT_4_4 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_26_26) == lit(3, width: 3))
    self.LRU_WAY_ENCODE_PT_5_5 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_25_25) == lit(5, width: 3))
    self.LRU_WAY_ENCODE_PT_6_6 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_24_24) == lit(7, width: 3))
    self.LRU_WAY_ENCODE_PT_7_7 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_27_27, lru_eff_23_23) == lit(1, width: 4))
    self.LRU_WAY_ENCODE_PT_8_8 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_27_27, lru_eff_22_22) == lit(3, width: 4))
    self.LRU_WAY_ENCODE_PT_9_9 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_26_26, lru_eff_21_21) == lit(5, width: 4))
    self.LRU_WAY_ENCODE_PT_10_10 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_26_26, lru_eff_20_20) == lit(7, width: 4))
    self.LRU_WAY_ENCODE_PT_11_11 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_25_25, lru_eff_19_19) == lit(9, width: 4))
    self.LRU_WAY_ENCODE_PT_12_12 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_25_25, lru_eff_18_18) == lit(11, width: 4))
    self.LRU_WAY_ENCODE_PT_13_13 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_24_24, lru_eff_17_17) == lit(13, width: 4))
    self.LRU_WAY_ENCODE_PT_14_14 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_24_24, lru_eff_16_16) == lit(15, width: 4))
    self.LRU_WAY_ENCODE_PT_15_15 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_27_27, lru_eff_23_23, lru_eff_15_15) == lit(1, width: 5))
    self.LRU_WAY_ENCODE_PT_16_16 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_27_27, lru_eff_23_23, lru_eff_14_14) == lit(3, width: 5))
    self.LRU_WAY_ENCODE_PT_17_17 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_27_27, lru_eff_22_22, lru_eff_13_13) == lit(5, width: 5))
    self.LRU_WAY_ENCODE_PT_18_18 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_27_27, lru_eff_22_22, lru_eff_12_12) == lit(7, width: 5))
    self.LRU_WAY_ENCODE_PT_19_19 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_26_26, lru_eff_21_21, lru_eff_11_11) == lit(9, width: 5))
    self.LRU_WAY_ENCODE_PT_20_20 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_26_26, lru_eff_21_21, lru_eff_10_10) == lit(11, width: 5))
    self.LRU_WAY_ENCODE_PT_21_21 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_26_26, lru_eff_20_20, lru_eff_9_9) == lit(13, width: 5))
    self.LRU_WAY_ENCODE_PT_22_22 <= (cat(lru_eff_30_30, lru_eff_29_29, lru_eff_26_26, lru_eff_20_20, lru_eff_8_8) == lit(15, width: 5))
    self.LRU_WAY_ENCODE_PT_23_23 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_25_25, lru_eff_19_19, lru_eff_7_7) == lit(17, width: 5))
    self.LRU_WAY_ENCODE_PT_24_24 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_25_25, lru_eff_19_19, lru_eff_6_6) == lit(19, width: 5))
    self.LRU_WAY_ENCODE_PT_25_25 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_25_25, lru_eff_18_18, lru_eff_5_5) == lit(21, width: 5))
    self.LRU_WAY_ENCODE_PT_26_26 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_25_25, lru_eff_18_18, lru_eff_4_4) == lit(23, width: 5))
    self.LRU_WAY_ENCODE_PT_27_27 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_24_24, lru_eff_17_17, lru_eff_3_3) == lit(25, width: 5))
    self.LRU_WAY_ENCODE_PT_28_28 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_24_24, lru_eff_17_17, lru_eff_2_2) == lit(27, width: 5))
    self.LRU_WAY_ENCODE_PT_29_29 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_24_24, lru_eff_16_16, lru_eff_1_1) == lit(29, width: 5))
    self.LRU_WAY_ENCODE_PT_30_30 <= (cat(lru_eff_30_30, lru_eff_28_28, lru_eff_24_24, lru_eff_16_16, lru_eff_0_0) == lit(31, width: 5))
    self.LRU_WAY_ENCODE_PT <= cat(
      self.LRU_WAY_ENCODE_PT_30_30, self.LRU_WAY_ENCODE_PT_29_29, self.LRU_WAY_ENCODE_PT_28_28,
      self.LRU_WAY_ENCODE_PT_27_27, self.LRU_WAY_ENCODE_PT_26_26, self.LRU_WAY_ENCODE_PT_25_25,
      self.LRU_WAY_ENCODE_PT_24_24, self.LRU_WAY_ENCODE_PT_23_23, self.LRU_WAY_ENCODE_PT_22_22,
      self.LRU_WAY_ENCODE_PT_21_21, self.LRU_WAY_ENCODE_PT_20_20, self.LRU_WAY_ENCODE_PT_19_19,
      self.LRU_WAY_ENCODE_PT_18_18, self.LRU_WAY_ENCODE_PT_17_17, self.LRU_WAY_ENCODE_PT_16_16,
      self.LRU_WAY_ENCODE_PT_15_15, self.LRU_WAY_ENCODE_PT_14_14, self.LRU_WAY_ENCODE_PT_13_13,
      self.LRU_WAY_ENCODE_PT_12_12, self.LRU_WAY_ENCODE_PT_11_11, self.LRU_WAY_ENCODE_PT_10_10,
      self.LRU_WAY_ENCODE_PT_9_9, self.LRU_WAY_ENCODE_PT_8_8, self.LRU_WAY_ENCODE_PT_7_7,
      self.LRU_WAY_ENCODE_PT_6_6, self.LRU_WAY_ENCODE_PT_5_5, self.LRU_WAY_ENCODE_PT_4_4,
      self.LRU_WAY_ENCODE_PT_3_3, self.LRU_WAY_ENCODE_PT_2_2, self.LRU_WAY_ENCODE_PT_1_1,
      self.LRU_WAY_ENCODE_PT_0_0
    )
    _lru_way_encode_0_0_576 = (((self.LRU_WAY_ENCODE_PT_30_30 | self.LRU_WAY_ENCODE_PT_29_29) | self.LRU_WAY_ENCODE_PT_28_28) | self.LRU_WAY_ENCODE_PT_27_27)
    _lru_way_encode_0_0_577 = (((_lru_way_encode_0_0_576 | self.LRU_WAY_ENCODE_PT_26_26) | self.LRU_WAY_ENCODE_PT_25_25) | self.LRU_WAY_ENCODE_PT_24_24)
    _lru_way_encode_0_0_578 = (((_lru_way_encode_0_0_577 | self.LRU_WAY_ENCODE_PT_23_23) | self.LRU_WAY_ENCODE_PT_22_22) | self.LRU_WAY_ENCODE_PT_21_21)
    _lru_way_encode_0_0_579 = (((_lru_way_encode_0_0_578 | self.LRU_WAY_ENCODE_PT_20_20) | self.LRU_WAY_ENCODE_PT_19_19) | self.LRU_WAY_ENCODE_PT_18_18)
    lru_way_encode_0_0 <= (((_lru_way_encode_0_0_579 | self.LRU_WAY_ENCODE_PT_17_17) | self.LRU_WAY_ENCODE_PT_16_16) | self.LRU_WAY_ENCODE_PT_15_15)
    _lru_way_encode_1_1_580 = (((self.LRU_WAY_ENCODE_PT_14_14 | self.LRU_WAY_ENCODE_PT_13_13) | self.LRU_WAY_ENCODE_PT_12_12) | self.LRU_WAY_ENCODE_PT_11_11)
    _lru_way_encode_1_1_581 = (((_lru_way_encode_1_1_580 | self.LRU_WAY_ENCODE_PT_10_10) | self.LRU_WAY_ENCODE_PT_9_9) | self.LRU_WAY_ENCODE_PT_8_8)
    lru_way_encode_1_1 <= (_lru_way_encode_1_1_581 | self.LRU_WAY_ENCODE_PT_7_7)
    lru_way_encode_2_2 <= (((self.LRU_WAY_ENCODE_PT_6_6 | self.LRU_WAY_ENCODE_PT_5_5) | self.LRU_WAY_ENCODE_PT_4_4) | self.LRU_WAY_ENCODE_PT_3_3)
    lru_way_encode_3_3 <= (self.LRU_WAY_ENCODE_PT_2_2 | self.LRU_WAY_ENCODE_PT_1_1)
    lru_way_encode_4_4 <= self.LRU_WAY_ENCODE_PT_0_0
    lru_way_encode <= cat(
      lru_way_encode_4_4, lru_way_encode_3_3, lru_way_encode_2_2, lru_way_encode_1_1,
      lru_way_encode_0_0
    )
    self.CAM_MASK_BITS_PT_0_0 <= (tlb_rel_data_q[78] == lit(0, width: 1))
    self.CAM_MASK_BITS_PT_1_1 <= (cat(tlb_rel_data_q[79], tlb_rel_data_q[78], tlb_rel_data_q[77]) == lit(5, width: 3))
    self.CAM_MASK_BITS_PT_2_2 <= (tlb_rel_data_q[77] == lit(0, width: 1))
    self.CAM_MASK_BITS_PT_3_3 <= (cat(tlb_rel_data_q[79], tlb_rel_data_q[78], tlb_rel_data_q[77]) == lit(6, width: 3))
    self.CAM_MASK_BITS_PT_4_4 <= (cat(tlb_rel_data_q[78], tlb_rel_data_q[77]) == lit(0, width: 2))
    self.CAM_MASK_BITS_PT_5_5 <= (cat(tlb_rel_data_q[79], tlb_rel_data_q[77], tlb_rel_data_q[76]) == lit(3, width: 3))
    self.CAM_MASK_BITS_PT_6_6 <= (cat(tlb_rel_data_q[79], tlb_rel_data_q[78], tlb_rel_data_q[77], tlb_rel_data_q[76]) == lit(15, width: 4))
    self.CAM_MASK_BITS_PT_7_7 <= (cat(tlb_rel_data_q[79], tlb_rel_data_q[76]) == lit(2, width: 2))
    self.CAM_MASK_BITS_PT_8_8 <= (cat(ex2_data_in_q[7], ex2_data_in_q[6]) == lit(3, width: 2))
    self.CAM_MASK_BITS_PT_9_9 <= (cat(ex2_data_in_q[7], ex2_data_in_q[6]) == lit(0, width: 2))
    self.CAM_MASK_BITS_PT_10_10 <= (ex2_data_in_q[5] == lit(0, width: 1))
    self.CAM_MASK_BITS_PT_11_11 <= (cat(ex2_data_in_q[6], ex2_data_in_q[5]) == lit(0, width: 2))
    self.CAM_MASK_BITS_PT_12_12 <= (cat(ex2_data_in_q[7], ex2_data_in_q[4]) == lit(3, width: 2))
    self.CAM_MASK_BITS_PT_13_13 <= (cat(ex2_data_in_q[8], ex2_data_in_q[7], ex2_data_in_q[5], ex2_data_in_q[4]) == lit(3, width: 4))
    self.CAM_MASK_BITS_PT_14_14 <= (cat(ex2_data_in_q[8], ex2_data_in_q[7], ex2_data_in_q[6], ex2_data_in_q[5], ex2_data_in_q[4]) == lit(23, width: 5))
    self.CAM_MASK_BITS_PT_15_15 <= (cat(ex2_data_in_q[8], ex2_data_in_q[7], ex2_data_in_q[6], ex2_data_in_q[5], ex2_data_in_q[4]) == lit(19, width: 5))
    self.CAM_MASK_BITS_PT_16_16 <= (cat(ex2_data_in_q[8], ex2_data_in_q[7], ex2_data_in_q[6], ex2_data_in_q[5], ex2_data_in_q[4]) == lit(21, width: 5))
    self.CAM_MASK_BITS_PT_17_17 <= (cat(ex2_data_in_q[7], ex2_data_in_q[4]) == lit(0, width: 2))
    self.CAM_MASK_BITS_PT_18_18 <= (cat(ex2_data_in_q[8], ex2_data_in_q[7], ex2_data_in_q[6], ex2_data_in_q[5], ex2_data_in_q[4]) == lit(26, width: 5))
    self.CAM_MASK_BITS_PT <= cat(
      self.CAM_MASK_BITS_PT_18_18, self.CAM_MASK_BITS_PT_17_17, self.CAM_MASK_BITS_PT_16_16,
      self.CAM_MASK_BITS_PT_15_15, self.CAM_MASK_BITS_PT_14_14, self.CAM_MASK_BITS_PT_13_13,
      self.CAM_MASK_BITS_PT_12_12, self.CAM_MASK_BITS_PT_11_11, self.CAM_MASK_BITS_PT_10_10,
      self.CAM_MASK_BITS_PT_9_9, self.CAM_MASK_BITS_PT_8_8, self.CAM_MASK_BITS_PT_7_7,
      self.CAM_MASK_BITS_PT_6_6, self.CAM_MASK_BITS_PT_5_5, self.CAM_MASK_BITS_PT_4_4,
      self.CAM_MASK_BITS_PT_3_3, self.CAM_MASK_BITS_PT_2_2, self.CAM_MASK_BITS_PT_1_1,
      self.CAM_MASK_BITS_PT_0_0
    )
    tlb_rel_cmpmask_0_0 <= self.CAM_MASK_BITS_PT_4_4
    tlb_rel_cmpmask_1_1 <= self.CAM_MASK_BITS_PT_0_0
    tlb_rel_cmpmask_2_2 <= (self.CAM_MASK_BITS_PT_2_2 | self.CAM_MASK_BITS_PT_0_0)
    tlb_rel_cmpmask_3_3 <= (((self.CAM_MASK_BITS_PT_6_6 | self.CAM_MASK_BITS_PT_5_5) | self.CAM_MASK_BITS_PT_2_2) | self.CAM_MASK_BITS_PT_1_1)
    tlb_rel_cmpmask <= cat(tlb_rel_cmpmask_3_3, tlb_rel_cmpmask_2_2, tlb_rel_cmpmask_1_1, tlb_rel_cmpmask_0_0)
    tlb_rel_xbitmask_0_0 <= self.CAM_MASK_BITS_PT_1_1
    tlb_rel_xbitmask_1_1 <= self.CAM_MASK_BITS_PT_3_3
    tlb_rel_xbitmask_2_2 <= self.CAM_MASK_BITS_PT_6_6
    tlb_rel_xbitmask_3_3 <= self.CAM_MASK_BITS_PT_7_7
    tlb_rel_xbitmask <= cat(tlb_rel_xbitmask_3_3, tlb_rel_xbitmask_2_2, tlb_rel_xbitmask_1_1, tlb_rel_xbitmask_0_0)
    ex2_data_cmpmask_0_0 <= (((self.CAM_MASK_BITS_PT_17_17 | self.CAM_MASK_BITS_PT_12_12) | self.CAM_MASK_BITS_PT_11_11) | self.CAM_MASK_BITS_PT_8_8)
    _ex2_data_cmpmask_1_1_582 = (((self.CAM_MASK_BITS_PT_17_17 | self.CAM_MASK_BITS_PT_12_12) | self.CAM_MASK_BITS_PT_11_11) | self.CAM_MASK_BITS_PT_9_9)
    ex2_data_cmpmask_1_1 <= (_ex2_data_cmpmask_1_1_582 | self.CAM_MASK_BITS_PT_8_8)
    _ex2_data_cmpmask_2_2_583 = (((self.CAM_MASK_BITS_PT_17_17 | self.CAM_MASK_BITS_PT_12_12) | self.CAM_MASK_BITS_PT_10_10) | self.CAM_MASK_BITS_PT_9_9)
    ex2_data_cmpmask_2_2 <= (_ex2_data_cmpmask_2_2_583 | self.CAM_MASK_BITS_PT_8_8)
    _ex2_data_cmpmask_3_3_584 = (((self.CAM_MASK_BITS_PT_17_17 | self.CAM_MASK_BITS_PT_15_15) | self.CAM_MASK_BITS_PT_14_14) | self.CAM_MASK_BITS_PT_13_13)
    ex2_data_cmpmask_3_3 <= (((_ex2_data_cmpmask_3_3_584 | self.CAM_MASK_BITS_PT_12_12) | self.CAM_MASK_BITS_PT_10_10) | self.CAM_MASK_BITS_PT_8_8)
    ex2_data_cmpmask <= cat(ex2_data_cmpmask_3_3, ex2_data_cmpmask_2_2, ex2_data_cmpmask_1_1, ex2_data_cmpmask_0_0)
    ex2_data_xbitmask_0_0 <= self.CAM_MASK_BITS_PT_15_15
    ex2_data_xbitmask_1_1 <= self.CAM_MASK_BITS_PT_16_16
    ex2_data_xbitmask_2_2 <= self.CAM_MASK_BITS_PT_14_14
    ex2_data_xbitmask_3_3 <= self.CAM_MASK_BITS_PT_18_18
    ex2_data_xbitmask <= cat(ex2_data_xbitmask_3_3, ex2_data_xbitmask_2_2, ex2_data_xbitmask_1_1, ex2_data_xbitmask_0_0)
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
    _wr_array_data_16_0_585 = (((tlb_rel_val_q[4..1] != lit(0, width: 4)) & (tlb_rel_val_q[0] == lit(1, width: 1))) | (por_seq_q != lit(0, width: 3)))
    _wr_array_data_16_0_586 = cat(
      wr_array_par_16_16, wr_array_par_15_15, wr_array_par_14_14, wr_array_par_13_13,
      wr_array_par_12_12, wr_array_par_11_11, wr_array_par_10_10, wr_array_par_9_9, wr_array_par_8_8,
      wr_array_par_7_7
    )
    _wr_array_data_16_0_587 = cat(
      wr_array_par_6_6, wr_array_par_5_5, wr_array_par_4_4, wr_array_par_3_3, wr_array_par_2_2,
      wr_array_par_1_1, wr_array_par_0_0
    )
    _wr_array_data_16_0_588 = cat(
      wr_array_par_15_15, wr_array_par_14_14, wr_array_par_13_13, wr_array_par_12_12,
      wr_array_par_11_11, wr_array_par_10_10, wr_array_par_9_9, wr_array_par_8_8, wr_array_par_7_7
    )
    _wr_array_data_16_0_589 = cat(
      wr_array_par_5_5, wr_array_par_4_4, wr_array_par_3_3, wr_array_par_2_2, wr_array_par_1_1,
      wr_array_par_0_0
    )
    _wr_array_data_16_0_590 = cat(
      (wr_array_par_16_16 ^ mmucr1_q[4]), _wr_array_data_16_0_588, (wr_array_par_6_6 ^ mmucr1_q[3]),
      _wr_array_data_16_0_589
    )
    wr_array_data_16_0 <= mux(_wr_array_data_16_0_585, cat(_wr_array_data_16_0_586, _wr_array_data_16_0_587), mux(_eptr_d_23, _wr_array_data_16_0_590, lit(0, width: 17)))
    wr_array_data <= cat(wr_array_data_nopar, wr_array_data_16_0)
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
    cam_entry_le_wr_0_0 <= ((rw_entry_q == lit(31, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_1_1 <= ((rw_entry_q == lit(30, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_2_2 <= ((rw_entry_q == lit(29, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_3_3 <= ((rw_entry_q == lit(28, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_4_4 <= ((rw_entry_q == lit(27, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_5_5 <= ((rw_entry_q == lit(26, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_6_6 <= ((rw_entry_q == lit(25, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_7_7 <= ((rw_entry_q == lit(24, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_8_8 <= ((rw_entry_q == lit(23, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_9_9 <= ((rw_entry_q == lit(22, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_10_10 <= ((rw_entry_q == lit(21, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_11_11 <= ((rw_entry_q == lit(20, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_12_12 <= ((rw_entry_q == lit(19, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_13_13 <= ((rw_entry_q == lit(18, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_14_14 <= ((rw_entry_q == lit(17, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_15_15 <= ((rw_entry_q == lit(16, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_16_16 <= ((rw_entry_q == lit(15, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_17_17 <= ((rw_entry_q == lit(14, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_18_18 <= ((rw_entry_q == lit(13, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_19_19 <= ((rw_entry_q == lit(12, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_20_20 <= ((rw_entry_q == lit(11, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_21_21 <= ((rw_entry_q == lit(10, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_22_22 <= ((rw_entry_q == lit(9, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_23_23 <= ((rw_entry_q == lit(8, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_24_24 <= ((rw_entry_q == lit(7, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_25_25 <= ((rw_entry_q == lit(6, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_26_26 <= ((rw_entry_q == lit(5, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_27_27 <= ((rw_entry_q == lit(4, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_28_28 <= ((rw_entry_q == lit(3, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_29_29 <= ((rw_entry_q == lit(2, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_30_30 <= ((rw_entry_q == lit(1, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr_31_31 <= ((rw_entry_q == lit(0, width: 5)) & rw_entry_val_q)
    cam_entry_le_wr <= cat(
      cam_entry_le_wr_31_31, cam_entry_le_wr_30_30, cam_entry_le_wr_29_29, cam_entry_le_wr_28_28,
      cam_entry_le_wr_27_27, cam_entry_le_wr_26_26, cam_entry_le_wr_25_25, cam_entry_le_wr_24_24,
      cam_entry_le_wr_23_23, cam_entry_le_wr_22_22, cam_entry_le_wr_21_21, cam_entry_le_wr_20_20,
      cam_entry_le_wr_19_19, cam_entry_le_wr_18_18, cam_entry_le_wr_17_17, cam_entry_le_wr_16_16,
      cam_entry_le_wr_15_15, cam_entry_le_wr_14_14, cam_entry_le_wr_13_13, cam_entry_le_wr_12_12,
      cam_entry_le_wr_11_11, cam_entry_le_wr_10_10, cam_entry_le_wr_9_9, cam_entry_le_wr_8_8,
      cam_entry_le_wr_7_7, cam_entry_le_wr_6_6, cam_entry_le_wr_5_5, cam_entry_le_wr_4_4,
      cam_entry_le_wr_3_3, cam_entry_le_wr_2_2, cam_entry_le_wr_1_1, cam_entry_le_wr_0_0
    )
    cam_entry_le_0_0 <= mux((cam_entry_le_wr_0_0 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[0])
    cam_entry_le_1_1 <= mux((cam_entry_le_wr_1_1 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[1])
    cam_entry_le_2_2 <= mux((cam_entry_le_wr_2_2 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[2])
    cam_entry_le_3_3 <= mux((cam_entry_le_wr_3_3 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[3])
    cam_entry_le_4_4 <= mux((cam_entry_le_wr_4_4 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[4])
    cam_entry_le_5_5 <= mux((cam_entry_le_wr_5_5 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[5])
    cam_entry_le_6_6 <= mux((cam_entry_le_wr_6_6 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[6])
    cam_entry_le_7_7 <= mux((cam_entry_le_wr_7_7 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[7])
    cam_entry_le_8_8 <= mux((cam_entry_le_wr_8_8 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[8])
    cam_entry_le_9_9 <= mux((cam_entry_le_wr_9_9 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[9])
    cam_entry_le_10_10 <= mux((cam_entry_le_wr_10_10 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[10])
    cam_entry_le_11_11 <= mux((cam_entry_le_wr_11_11 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[11])
    cam_entry_le_12_12 <= mux((cam_entry_le_wr_12_12 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[12])
    cam_entry_le_13_13 <= mux((cam_entry_le_wr_13_13 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[13])
    cam_entry_le_14_14 <= mux((cam_entry_le_wr_14_14 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[14])
    cam_entry_le_15_15 <= mux((cam_entry_le_wr_15_15 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[15])
    cam_entry_le_16_16 <= mux((cam_entry_le_wr_16_16 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[16])
    cam_entry_le_17_17 <= mux((cam_entry_le_wr_17_17 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[17])
    cam_entry_le_18_18 <= mux((cam_entry_le_wr_18_18 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[18])
    cam_entry_le_19_19 <= mux((cam_entry_le_wr_19_19 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[19])
    cam_entry_le_20_20 <= mux((cam_entry_le_wr_20_20 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[20])
    cam_entry_le_21_21 <= mux((cam_entry_le_wr_21_21 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[21])
    cam_entry_le_22_22 <= mux((cam_entry_le_wr_22_22 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[22])
    cam_entry_le_23_23 <= mux((cam_entry_le_wr_23_23 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[23])
    cam_entry_le_24_24 <= mux((cam_entry_le_wr_24_24 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[24])
    cam_entry_le_25_25 <= mux((cam_entry_le_wr_25_25 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[25])
    cam_entry_le_26_26 <= mux((cam_entry_le_wr_26_26 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[26])
    cam_entry_le_27_27 <= mux((cam_entry_le_wr_27_27 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[27])
    cam_entry_le_28_28 <= mux((cam_entry_le_wr_28_28 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[28])
    cam_entry_le_29_29 <= mux((cam_entry_le_wr_29_29 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[29])
    cam_entry_le_30_30 <= mux((cam_entry_le_wr_30_30 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[30])
    cam_entry_le_31_31 <= mux((cam_entry_le_wr_31_31 == lit(1, width: 1)), rw_entry_le_q, cam_entry_le_q[31])
    cam_entry_le <= cat(
      cam_entry_le_31_31, cam_entry_le_30_30, cam_entry_le_29_29, cam_entry_le_28_28,
      cam_entry_le_27_27, cam_entry_le_26_26, cam_entry_le_25_25, cam_entry_le_24_24,
      cam_entry_le_23_23, cam_entry_le_22_22, cam_entry_le_21_21, cam_entry_le_20_20,
      cam_entry_le_19_19, cam_entry_le_18_18, cam_entry_le_17_17, cam_entry_le_16_16,
      cam_entry_le_15_15, cam_entry_le_14_14, cam_entry_le_13_13, cam_entry_le_12_12,
      cam_entry_le_11_11, cam_entry_le_10_10, cam_entry_le_9_9, cam_entry_le_8_8, cam_entry_le_7_7,
      cam_entry_le_6_6, cam_entry_le_5_5, cam_entry_le_4_4, cam_entry_le_3_3, cam_entry_le_2_2,
      cam_entry_le_1_1, cam_entry_le_0_0
    )
    cam_entry_le_d_0_0 <= cam_entry_le_0_0
    cam_entry_le_d_1_1 <= cam_entry_le_1_1
    cam_entry_le_d_2_2 <= cam_entry_le_2_2
    cam_entry_le_d_3_3 <= cam_entry_le_3_3
    cam_entry_le_d_4_4 <= cam_entry_le_4_4
    cam_entry_le_d_5_5 <= cam_entry_le_5_5
    cam_entry_le_d_6_6 <= cam_entry_le_6_6
    cam_entry_le_d_7_7 <= cam_entry_le_7_7
    cam_entry_le_d_8_8 <= cam_entry_le_8_8
    cam_entry_le_d_9_9 <= cam_entry_le_9_9
    cam_entry_le_d_10_10 <= cam_entry_le_10_10
    cam_entry_le_d_11_11 <= cam_entry_le_11_11
    cam_entry_le_d_12_12 <= cam_entry_le_12_12
    cam_entry_le_d_13_13 <= cam_entry_le_13_13
    cam_entry_le_d_14_14 <= cam_entry_le_14_14
    cam_entry_le_d_15_15 <= cam_entry_le_15_15
    cam_entry_le_d_16_16 <= cam_entry_le_16_16
    cam_entry_le_d_17_17 <= cam_entry_le_17_17
    cam_entry_le_d_18_18 <= cam_entry_le_18_18
    cam_entry_le_d_19_19 <= cam_entry_le_19_19
    cam_entry_le_d_20_20 <= cam_entry_le_20_20
    cam_entry_le_d_21_21 <= cam_entry_le_21_21
    cam_entry_le_d_22_22 <= cam_entry_le_22_22
    cam_entry_le_d_23_23 <= cam_entry_le_23_23
    cam_entry_le_d_24_24 <= cam_entry_le_24_24
    cam_entry_le_d_25_25 <= cam_entry_le_25_25
    cam_entry_le_d_26_26 <= cam_entry_le_26_26
    cam_entry_le_d_27_27 <= cam_entry_le_27_27
    cam_entry_le_d_28_28 <= cam_entry_le_28_28
    cam_entry_le_d_29_29 <= cam_entry_le_29_29
    cam_entry_le_d_30_30 <= cam_entry_le_30_30
    cam_entry_le_d_31_31 <= cam_entry_le_31_31
    cam_entry_le_d <= cat(
      cam_entry_le_d_31_31, cam_entry_le_d_30_30, cam_entry_le_d_29_29, cam_entry_le_d_28_28,
      cam_entry_le_d_27_27, cam_entry_le_d_26_26, cam_entry_le_d_25_25, cam_entry_le_d_24_24,
      cam_entry_le_d_23_23, cam_entry_le_d_22_22, cam_entry_le_d_21_21, cam_entry_le_d_20_20,
      cam_entry_le_d_19_19, cam_entry_le_d_18_18, cam_entry_le_d_17_17, cam_entry_le_d_16_16,
      cam_entry_le_d_15_15, cam_entry_le_d_14_14, cam_entry_le_d_13_13, cam_entry_le_d_12_12,
      cam_entry_le_d_11_11, cam_entry_le_d_10_10, cam_entry_le_d_9_9, cam_entry_le_d_8_8,
      cam_entry_le_d_7_7, cam_entry_le_d_6_6, cam_entry_le_d_5_5, cam_entry_le_d_4_4,
      cam_entry_le_d_3_3, cam_entry_le_d_2_2, cam_entry_le_d_1_1, cam_entry_le_d_0_0
    )
    epsc_wr_d_0_0 <= mux((reduce_or(tlb_rel_val_q) == lit(1, width: 1)), (reduce_or(epsc_wr_q[2]) | epsc_wr_q[0]), reduce_or(epsc_wr_q[2]))
    epsc_wr_d_1_1 <= mux((reduce_or(tlb_rel_val_q) == lit(1, width: 1)), (epsc_wr_q[2] | epsc_wr_q[1]), epsc_wr_q[2])
    epsc_wr_d <= cat(ex0_epsc_wr_val_q, epsc_wr_d_1_1, epsc_wr_d_0_0)
    eplc_wr_d_0_0 <= mux(((reduce_or(tlb_rel_val_q) == lit(1, width: 1)) | (epsc_wr_q[0] == lit(1, width: 1))), (reduce_or(eplc_wr_q[2]) | eplc_wr_q[0]), reduce_or(eplc_wr_q[2]))
    eplc_wr_d_1_1 <= mux(((reduce_or(tlb_rel_val_q) == lit(1, width: 1)) | (epsc_wr_q[0] == lit(1, width: 1))), (eplc_wr_q[2] | eplc_wr_q[1]), eplc_wr_q[2])
    eplc_wr_d <= cat(ex0_eplc_wr_val_q, eplc_wr_d_1_1, eplc_wr_d_0_0)
    class_enable_0_0 <= (pid_enable & mmucr1_q[2])
    _class_enable_1_1_591 = ((_comp_invalidate_55 & (mmucr1_q[2] == lit(0, width: 1))) | ((snoop_val_q[2..1] == lit(3, width: 2)) & (snoop_attr_q[24] == lit(1, width: 1))))
    _class_enable_1_1_592 = (((reduce_or(ex2_valid) == lit(1, width: 1)) & (ex2_ttype_q[1..0] != lit(0, width: 2))) & (mmucr1_q[0] == lit(0, width: 1)))
    class_enable_1_1 <= mux(((mmucr1_q[2] == lit(1, width: 1)) | (csinv_complete == lit(1, width: 1))), lit(0, width: 1), (_class_enable_1_1_591 | _class_enable_1_1_592))
    _class_enable_2_2_593 = (((reduce_or(ex2_valid) == lit(1, width: 1)) & (ex2_ttype_q[7..6] != lit(0, width: 2))) & (mmucr1_q[0] == lit(0, width: 1)))
    _class_enable_2_2_594 = (((_class_enable_1_1_591 | _class_enable_1_1_592) | _class_enable_2_2_593) | ((reduce_or(ex2_pfetch_val_q) == lit(1, width: 1)) & (mmucr1_q[0] == lit(0, width: 1))))
    class_enable_2_2 <= mux(((mmucr1_q[2] == lit(1, width: 1)) | (csinv_complete == lit(1, width: 1))), lit(0, width: 1), _class_enable_2_2_594)
    class_enable <= cat(class_enable_2_2, class_enable_1_1, class_enable_0_0)
    comp_extclass_0_0 <= snoop_attr_q[6]
    comp_extclass <= cat(lit(0, width: 1), comp_extclass_0_0)
    extclass_enable_0_0 <= ((~csinv_complete) & ((snoop_val_q[2] & (~snoop_attr_q[24])) & snoop_attr_q[22]))
    extclass_enable_1_1 <= (((csinv_complete == lit(1, width: 1)) | ((eplc_wr_q[0] | epsc_wr_q[0]) & (~mmucr1_q[2]))) | (snoop_val_q[2] & snoop_attr_q[7]))
    extclass_enable <= cat(extclass_enable_1_1, extclass_enable_0_0)
    _comp_thdid_0_0_595 = (((epsc_wr_q[0] == lit(0, width: 1)) & (eplc_wr_q[0] == lit(1, width: 1))) & (mmucr1_q[1] == lit(0, width: 1)))
    _comp_thdid_0_0_596 = mux(_comp_thdid_0_0_595, lit(0, width: 1), ((snoop_val_q[2..1] == lit(3, width: 2)) & (mmucr1_q[1] == lit(0, width: 1))))
    _comp_thdid_0_0_597 = mux(((epsc_wr_q[0] == lit(1, width: 1)) & (mmucr1_q[1] == lit(0, width: 1))), lit(0, width: 1), _comp_thdid_0_0_596)
    comp_thdid_0_0 <= mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (mmucr1_q[1] == lit(1, width: 1))), snoop_attr_q[0], mux((mmucr1_q[1] == lit(1, width: 1)), ex2_pid_q[8], _comp_thdid_0_0_597))
    comp_thdid_1_1 <= mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (mmucr1_q[1] == lit(1, width: 1))), snoop_attr_q[1], mux((mmucr1_q[1] == lit(1, width: 1)), ex2_pid_q[9], _comp_thdid_0_0_597))
    comp_thdid_2_2 <= mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (mmucr1_q[1] == lit(1, width: 1))), snoop_attr_q[2], mux((mmucr1_q[1] == lit(1, width: 1)), ex2_pid_q[10], _comp_thdid_0_0_597))
    _comp_thdid_3_3_598 = mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (mmucr1_q[1] == lit(0, width: 1))), lit(1, width: 1), mux((ex2_pfetch_val_q == lit(1, width: 1)), lit(1, width: 1), ex2_valid))
    _comp_thdid_3_3_599 = mux(((epsc_wr_q[0] == lit(1, width: 1)) & (mmucr1_q[1] == lit(0, width: 1))), epsc_wr_q[1], mux(_comp_thdid_0_0_595, eplc_wr_q[1], _comp_thdid_3_3_598))
    comp_thdid_3_3 <= mux(((snoop_val_q[2..1] == lit(3, width: 2)) & (mmucr1_q[1] == lit(1, width: 1))), snoop_attr_q[3], mux((mmucr1_q[1] == lit(1, width: 1)), ex2_pid_q[11], _comp_thdid_3_3_599))
    comp_thdid <= cat(comp_thdid_3_3, comp_thdid_2_2, comp_thdid_1_1, comp_thdid_0_0)
    thdid_enable_0_0 <= (pid_enable & mmucr1_q[1])
    _thdid_enable_1_1_600 = (((epsc_wr_q[0] == lit(1, width: 1)) & (tlb_rel_val_q[0] == lit(0, width: 1))) & (mmucr1_q[1] == lit(0, width: 1)))
    _thdid_enable_1_1_601 = (((epsc_wr_q[0] == lit(0, width: 1)) & (eplc_wr_q[0] == lit(1, width: 1))) & (tlb_rel_val_q[0] == lit(0, width: 1)))
    _thdid_enable_1_1_602 = ((reduce_or(ex2_valid) == lit(1, width: 1)) & (reduce_or(ex2_ttype_q[7..6]) == lit(1, width: 1)))
    _thdid_enable_1_1_603 = ((_comp_request_60 | _thdid_enable_1_1_602) | (reduce_or(ex2_pfetch_val_q) == lit(1, width: 1)))
    _thdid_enable_1_1_604 = mux((_thdid_enable_1_1_600 | (_thdid_enable_1_1_601 & (mmucr1_q[1] == lit(0, width: 1)))), lit(1, width: 1), mux((snoop_val_q[2..1] == lit(3, width: 2)), lit(0, width: 1), _thdid_enable_1_1_603))
    thdid_enable_1_1 <= mux(((mmucr1_q[1] == lit(1, width: 1)) | (csinv_complete == lit(1, width: 1))), lit(0, width: 1), _thdid_enable_1_1_604)
    thdid_enable <= cat(thdid_enable_1_1, thdid_enable_0_0)
    bypass_attr_np1_10_6 <= ccr2_frat_paranoia_q[11..7]
    bypass_attr_np1_14_11 <= ccr2_frat_paranoia_q[6..3]
    bypass_attr_np1 <= cat(lit(0, width: 6), bypass_attr_np1_14_11, bypass_attr_np1_10_6, lit(63, width: 6))
    ex4_cmp_data_calc_par_0_0 <= reduce_xor(ex4_array_cmp_data_q[22..17])
    ex4_cmp_data_calc_par_1_1 <= reduce_xor(ex4_array_cmp_data_q[29..23])
    ex4_cmp_data_calc_par_2_2 <= reduce_xor(ex4_array_cmp_data_q[37..30])
    ex4_cmp_data_calc_par_3_3 <= reduce_xor(ex4_array_cmp_data_q[45..38])
    ex4_cmp_data_calc_par_4_4 <= reduce_xor(ex4_array_cmp_data_q[53..46])
    ex4_cmp_data_calc_par_5_5 <= reduce_xor(ex4_array_cmp_data_q[61..54])
    ex4_cmp_data_calc_par_6_6 <= reduce_xor(ex4_array_cmp_data_q[67..62])
    ex4_cmp_data_calc_par_7_7 <= reduce_xor(ex4_cam_cmp_data_q[16..9])
    ex4_cmp_data_calc_par_8_8 <= reduce_xor(ex4_cam_cmp_data_q[20..17])
    ex4_cmp_data_calc_par_9_9 <= reduce_xor(ex4_cam_cmp_data_q[26..21])
    ex4_cmp_data_calc_par_10_10 <= reduce_xor(ex4_cam_cmp_data_q[35..28])
    ex4_cmp_data_calc_par_11_11 <= reduce_xor(ex4_cam_cmp_data_q[43..36])
    ex4_cmp_data_calc_par_12_12 <= reduce_xor(ex4_cam_cmp_data_q[51..44])
    ex4_cmp_data_calc_par_13_13 <= reduce_xor(ex4_cam_cmp_data_q[59..52])
    ex4_cmp_data_calc_par_14_14 <= reduce_xor(ex4_cam_cmp_data_q[67..60])
    ex4_cmp_data_calc_par_15_15 <= reduce_xor(ex4_cam_cmp_data_q[75..68])
    ex4_cmp_data_calc_par_16_16 <= reduce_xor(ex4_cam_cmp_data_q[83..76])
    ex4_cmp_data_calc_par_17_17 <= reduce_xor(ex4_cam_cmp_data_q[8..1])
    ex4_cmp_data_calc_par <= cat(
      ex4_cmp_data_calc_par_17_17, ex4_cmp_data_calc_par_16_16, ex4_cmp_data_calc_par_15_15,
      ex4_cmp_data_calc_par_14_14, ex4_cmp_data_calc_par_13_13, ex4_cmp_data_calc_par_12_12,
      ex4_cmp_data_calc_par_11_11, ex4_cmp_data_calc_par_10_10, ex4_cmp_data_calc_par_9_9,
      ex4_cmp_data_calc_par_8_8, ex4_cmp_data_calc_par_7_7, ex4_cmp_data_calc_par_6_6,
      ex4_cmp_data_calc_par_5_5, ex4_cmp_data_calc_par_4_4, ex4_cmp_data_calc_par_3_3,
      ex4_cmp_data_calc_par_2_2, ex4_cmp_data_calc_par_1_1, ex4_cmp_data_calc_par_0_0
    )
    _eratm_wrt_ptr_0_0_605 = reduce_and((~cat(eratm_entry_available_3_3, eratm_entry_available_2_2, eratm_entry_available_1_1)))
    eratm_wrt_ptr_0_0 <= (_eratm_wrt_ptr_0_0_605 & eratm_entry_available_0_0)
    eratm_wrt_ptr_1_1 <= (reduce_and((~cat(eratm_entry_available_3_3, eratm_entry_available_2_2))) & eratm_entry_available_1_1)
    eratm_wrt_ptr_2_2 <= (reduce_and((~eratm_entry_available_3_3)) & eratm_entry_available_2_2)
    eratm_wrt_ptr_3_3 <= eratm_entry_available_3_3
    eratm_wrt_ptr <= cat(eratm_wrt_ptr_3_3, eratm_wrt_ptr_2_2, eratm_wrt_ptr_1_1, eratm_wrt_ptr_0_0)
    eratm_tlb_rel_val_0_0 <= (reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_emq_q[0])
    eratm_tlb_rel_val_1_1 <= (reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_emq_q[1])
    eratm_tlb_rel_val_2_2 <= (reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_emq_q[2])
    eratm_tlb_rel_val_3_3 <= (reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_emq_q[3])
    eratm_tlb_rel_val <= cat(eratm_tlb_rel_val_3_3, eratm_tlb_rel_val_2_2, eratm_tlb_rel_val_1_1, eratm_tlb_rel_val_0_0)
    _eratm_entry_nxt_state_2_0_606 = ((eratm_entry_int_det_0_0 == lit(0, width: 1)) | (eratm_entry_nonspec_val_q[0] == lit(0, width: 1)))
    _eratm_entry_nxt_state_2_0_607 = (((eratm_por_reset == lit(1, width: 1)) | (ex5_emq_tlbreq_blk[0] == lit(1, width: 1))) | ((eratm_tlb_rel_val_0_0 == lit(1, width: 1)) & _eratm_entry_nxt_state_2_0_606))
    _eratm_entry_nxt_state_2_0_608 = (((eratm_tlb_rel_val_0_0 == lit(1, width: 1)) & (eratm_entry_int_det_0_0 == lit(1, width: 1))) & (eratm_entry_nonspec_val_q[0] == lit(1, width: 1)))
    _eratm_entry_nxt_state_2_0_609 = mux(_eratm_entry_nxt_state_2_0_607, lit(4, width: 3), mux(_eratm_entry_nxt_state_2_0_608, lit(1, width: 3), lit(2, width: 3)))
    eratm_entry_nxt_state_2_0 <= case_expr(eratm_entry_state_3_eratm_entry_state_latch_dout, {
      4 => mux((ex4_entry_wrt_val[0] == lit(1, width: 1)), lit(2, width: 3), lit(4, width: 3)),
      2 => _eratm_entry_nxt_state_2_0_609,
      1 => mux((eratm_entry_cpl_0_0 == lit(1, width: 1)), lit(4, width: 3), lit(1, width: 3))
    }, default: lit(4, width: 3), width: 3)
    _eratm_entry_nxt_state_5_3_610 = ((eratm_entry_int_det_1_1 == lit(0, width: 1)) | (eratm_entry_nonspec_val_q[1] == lit(0, width: 1)))
    _eratm_entry_nxt_state_5_3_611 = (((eratm_por_reset == lit(1, width: 1)) | (ex5_emq_tlbreq_blk[1] == lit(1, width: 1))) | ((eratm_tlb_rel_val_1_1 == lit(1, width: 1)) & _eratm_entry_nxt_state_5_3_610))
    _eratm_entry_nxt_state_5_3_612 = (((eratm_tlb_rel_val_1_1 == lit(1, width: 1)) & (eratm_entry_int_det_1_1 == lit(1, width: 1))) & (eratm_entry_nonspec_val_q[1] == lit(1, width: 1)))
    _eratm_entry_nxt_state_5_3_613 = mux(_eratm_entry_nxt_state_5_3_611, lit(4, width: 3), mux(_eratm_entry_nxt_state_5_3_612, lit(1, width: 3), lit(2, width: 3)))
    eratm_entry_nxt_state_5_3 <= case_expr(eratm_entry_state_2_eratm_entry_state_latch_dout, {
      4 => mux((ex4_entry_wrt_val[1] == lit(1, width: 1)), lit(2, width: 3), lit(4, width: 3)),
      2 => _eratm_entry_nxt_state_5_3_613,
      1 => mux((eratm_entry_cpl_1_1 == lit(1, width: 1)), lit(4, width: 3), lit(1, width: 3))
    }, default: lit(4, width: 3), width: 3)
    _eratm_entry_nxt_state_8_6_614 = ((eratm_entry_int_det_2_2 == lit(0, width: 1)) | (eratm_entry_nonspec_val_q[2] == lit(0, width: 1)))
    _eratm_entry_nxt_state_8_6_615 = (((eratm_por_reset == lit(1, width: 1)) | (ex5_emq_tlbreq_blk[2] == lit(1, width: 1))) | ((eratm_tlb_rel_val_2_2 == lit(1, width: 1)) & _eratm_entry_nxt_state_8_6_614))
    _eratm_entry_nxt_state_8_6_616 = (((eratm_tlb_rel_val_2_2 == lit(1, width: 1)) & (eratm_entry_int_det_2_2 == lit(1, width: 1))) & (eratm_entry_nonspec_val_q[2] == lit(1, width: 1)))
    _eratm_entry_nxt_state_8_6_617 = mux(_eratm_entry_nxt_state_8_6_615, lit(4, width: 3), mux(_eratm_entry_nxt_state_8_6_616, lit(1, width: 3), lit(2, width: 3)))
    eratm_entry_nxt_state_8_6 <= case_expr(eratm_entry_state_1_eratm_entry_state_latch_dout, {
      4 => mux((ex4_entry_wrt_val[2] == lit(1, width: 1)), lit(2, width: 3), lit(4, width: 3)),
      2 => _eratm_entry_nxt_state_8_6_617,
      1 => mux((eratm_entry_cpl_2_2 == lit(1, width: 1)), lit(4, width: 3), lit(1, width: 3))
    }, default: lit(4, width: 3), width: 3)
    _eratm_entry_nxt_state_11_9_618 = ((eratm_entry_int_det_3_3 == lit(0, width: 1)) | (eratm_entry_nonspec_val_q[3] == lit(0, width: 1)))
    _eratm_entry_nxt_state_11_9_619 = (((eratm_por_reset == lit(1, width: 1)) | (ex5_emq_tlbreq_blk[3] == lit(1, width: 1))) | ((eratm_tlb_rel_val_3_3 == lit(1, width: 1)) & _eratm_entry_nxt_state_11_9_618))
    _eratm_entry_nxt_state_11_9_620 = (((eratm_tlb_rel_val_3_3 == lit(1, width: 1)) & (eratm_entry_int_det_3_3 == lit(1, width: 1))) & (eratm_entry_nonspec_val_q[3] == lit(1, width: 1)))
    _eratm_entry_nxt_state_11_9_621 = mux(_eratm_entry_nxt_state_11_9_619, lit(4, width: 3), mux(_eratm_entry_nxt_state_11_9_620, lit(1, width: 3), lit(2, width: 3)))
    eratm_entry_nxt_state_11_9 <= case_expr(eratm_entry_state_0_eratm_entry_state_latch_dout, {
      4 => mux((ex4_entry_wrt_val[3] == lit(1, width: 1)), lit(2, width: 3), lit(4, width: 3)),
      2 => _eratm_entry_nxt_state_11_9_621,
      1 => mux((eratm_entry_cpl_3_3 == lit(1, width: 1)), lit(4, width: 3), lit(1, width: 3))
    }, default: lit(4, width: 3), width: 3)
    eratm_entry_nxt_state <= cat(
      eratm_entry_nxt_state_11_9, eratm_entry_nxt_state_8_6, eratm_entry_nxt_state_5_3,
      eratm_entry_nxt_state_2_0
    )
    eratm_entry_nonspec_val_d_0_0 <= case_expr(eratm_entry_state_3_eratm_entry_state_latch_dout, {
      4 => mux((ex4_entry_wrt_val[0] == lit(1, width: 1)), ex4_nonspec_val_q, lit(0, width: 1)),
      2 => mux(_eratm_entry_nxt_state_2_0_607, lit(0, width: 1), eratm_entry_nonspec_val_q[0]),
      1 => mux((eratm_entry_cpl_0_0 == lit(1, width: 1)), lit(0, width: 1), eratm_entry_nonspec_val_q[0])
    }, default: eratm_entry_nonspec_val_q[0], width: 1)
    eratm_entry_nonspec_val_d_1_1 <= case_expr(eratm_entry_state_2_eratm_entry_state_latch_dout, {
      4 => mux((ex4_entry_wrt_val[1] == lit(1, width: 1)), ex4_nonspec_val_q, lit(0, width: 1)),
      2 => mux(_eratm_entry_nxt_state_5_3_611, lit(0, width: 1), eratm_entry_nonspec_val_q[1]),
      1 => mux((eratm_entry_cpl_1_1 == lit(1, width: 1)), lit(0, width: 1), eratm_entry_nonspec_val_q[1])
    }, default: eratm_entry_nonspec_val_q[1], width: 1)
    eratm_entry_nonspec_val_d_2_2 <= case_expr(eratm_entry_state_1_eratm_entry_state_latch_dout, {
      4 => mux((ex4_entry_wrt_val[2] == lit(1, width: 1)), ex4_nonspec_val_q, lit(0, width: 1)),
      2 => mux(_eratm_entry_nxt_state_8_6_615, lit(0, width: 1), eratm_entry_nonspec_val_q[2]),
      1 => mux((eratm_entry_cpl_2_2 == lit(1, width: 1)), lit(0, width: 1), eratm_entry_nonspec_val_q[2])
    }, default: eratm_entry_nonspec_val_q[2], width: 1)
    eratm_entry_nonspec_val_d_3_3 <= case_expr(eratm_entry_state_0_eratm_entry_state_latch_dout, {
      4 => mux((ex4_entry_wrt_val[3] == lit(1, width: 1)), ex4_nonspec_val_q, lit(0, width: 1)),
      2 => mux(_eratm_entry_nxt_state_11_9_619, lit(0, width: 1), eratm_entry_nonspec_val_q[3]),
      1 => mux((eratm_entry_cpl_3_3 == lit(1, width: 1)), lit(0, width: 1), eratm_entry_nonspec_val_q[3])
    }, default: eratm_entry_nonspec_val_q[3], width: 1)
    eratm_entry_nonspec_val_d <= cat(
      eratm_entry_nonspec_val_d_3_3, eratm_entry_nonspec_val_d_2_2, eratm_entry_nonspec_val_d_1_1,
      eratm_entry_nonspec_val_d_0_0
    )
    eratm_entry_clr_hold_0_0 <= case_expr(eratm_entry_state_3_eratm_entry_state_latch_dout, {
      4 => lit(0, width: 1),
      2 => mux(_eratm_entry_nxt_state_2_0_607, lit(1, width: 1), _eratm_entry_nxt_state_2_0_608),
      1 => (eratm_entry_cpl_0_0 == lit(1, width: 1))
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_clr_hold_1_1 <= case_expr(eratm_entry_state_2_eratm_entry_state_latch_dout, {
      4 => lit(0, width: 1),
      2 => mux(_eratm_entry_nxt_state_5_3_611, lit(1, width: 1), _eratm_entry_nxt_state_5_3_612),
      1 => (eratm_entry_cpl_1_1 == lit(1, width: 1))
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_clr_hold_2_2 <= case_expr(eratm_entry_state_1_eratm_entry_state_latch_dout, {
      4 => lit(0, width: 1),
      2 => mux(_eratm_entry_nxt_state_8_6_615, lit(1, width: 1), _eratm_entry_nxt_state_8_6_616),
      1 => (eratm_entry_cpl_2_2 == lit(1, width: 1))
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_clr_hold_3_3 <= case_expr(eratm_entry_state_0_eratm_entry_state_latch_dout, {
      4 => lit(0, width: 1),
      2 => mux(_eratm_entry_nxt_state_11_9_619, lit(1, width: 1), _eratm_entry_nxt_state_11_9_620),
      1 => (eratm_entry_cpl_3_3 == lit(1, width: 1))
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_clr_hold <= cat(
      eratm_entry_clr_hold_3_3, eratm_entry_clr_hold_2_2, eratm_entry_clr_hold_1_1,
      eratm_entry_clr_hold_0_0
    )
    eratm_entry_state_d_2_0 <= eratm_entry_nxt_state_2_0
    eratm_entry_state_d_5_3 <= eratm_entry_nxt_state_5_3
    eratm_entry_state_d_8_6 <= eratm_entry_nxt_state_8_6
    eratm_entry_state_d_11_9 <= eratm_entry_nxt_state_11_9
    eratm_entry_state_d <= cat(
      eratm_entry_state_d_11_9, eratm_entry_state_d_8_6, eratm_entry_state_d_5_3,
      eratm_entry_state_d_2_0
    )
    eratm_entry_available_0_0 <= (eratm_entry_state_3_eratm_entry_state_latch_dout[2] & (~ex4_oldest_itag_q))
    eratm_entry_available_1_1 <= (eratm_entry_state_2_eratm_entry_state_latch_dout[2] & (~ex4_oldest_itag_q))
    eratm_entry_available_2_2 <= (eratm_entry_state_1_eratm_entry_state_latch_dout[2] & (~ex4_oldest_itag_q))
    eratm_entry_available_3_3 <= (eratm_entry_state_0_eratm_entry_state_latch_dout[2] & ex4_oldest_itag_q)
    eratm_entry_available <= cat(
      eratm_entry_available_3_3, eratm_entry_available_2_2, eratm_entry_available_1_1,
      eratm_entry_available_0_0
    )
    eratm_entry_cpl_0_0 <= ((ex6_emq_excp_rpt[0] | reduce_or(por_hold_req)) | eratm_entry_kill_0_0)
    eratm_entry_cpl_1_1 <= ((ex6_emq_excp_rpt[1] | reduce_or(por_hold_req)) | eratm_entry_kill_1_1)
    eratm_entry_cpl_2_2 <= ((ex6_emq_excp_rpt[2] | reduce_or(por_hold_req)) | eratm_entry_kill_2_2)
    eratm_entry_cpl_3_3 <= ((ex6_emq_excp_rpt[3] | reduce_or(por_hold_req)) | eratm_entry_kill_3_3)
    eratm_entry_cpl <= cat(eratm_entry_cpl_3_3, eratm_entry_cpl_2_2, eratm_entry_cpl_1_1, eratm_entry_cpl_0_0)
    eratm_entry_itag_d_6_0 <= mux((ex4_entry_wrt_val[0] == lit(1, width: 1)), ex4_itag_q, eratm_entry_itag_3_eratm_entry_itag_latch_dout)
    eratm_entry_itag_d_13_7 <= mux((ex4_entry_wrt_val[1] == lit(1, width: 1)), ex4_itag_q, eratm_entry_itag_2_eratm_entry_itag_latch_dout)
    eratm_entry_itag_d_20_14 <= mux((ex4_entry_wrt_val[2] == lit(1, width: 1)), ex4_itag_q, eratm_entry_itag_1_eratm_entry_itag_latch_dout)
    eratm_entry_itag_d_27_21 <= mux((ex4_entry_wrt_val[3] == lit(1, width: 1)), ex4_itag_q, eratm_entry_itag_0_eratm_entry_itag_latch_dout)
    eratm_entry_itag_d <= cat(
      eratm_entry_itag_d_27_21, eratm_entry_itag_d_20_14, eratm_entry_itag_d_13_7,
      eratm_entry_itag_d_6_0
    )
    eratm_entry_tid_d_0_0 <= mux((ex4_entry_wrt_val[0] == lit(1, width: 1)), ex4_valid_q, eratm_entry_tid_3_eratm_entry_tid_latch_dout)
    eratm_entry_tid_d_1_1 <= mux((ex4_entry_wrt_val[1] == lit(1, width: 1)), ex4_valid_q, eratm_entry_tid_2_eratm_entry_tid_latch_dout)
    eratm_entry_tid_d_2_2 <= mux((ex4_entry_wrt_val[2] == lit(1, width: 1)), ex4_valid_q, eratm_entry_tid_1_eratm_entry_tid_latch_dout)
    eratm_entry_tid_d_3_3 <= mux((ex4_entry_wrt_val[3] == lit(1, width: 1)), ex4_valid_q, eratm_entry_tid_0_eratm_entry_tid_latch_dout)
    eratm_entry_tid_d <= cat(eratm_entry_tid_d_3_3, eratm_entry_tid_d_2_2, eratm_entry_tid_d_1_1, eratm_entry_tid_d_0_0)
    eratm_entry_epn_d_51_0 <= mux((ex4_entry_wrt_val[0] == lit(1, width: 1)), ex4_epn_q, eratm_entry_epn_3_eratm_entry_epn_latch_dout)
    eratm_entry_epn_d_103_52 <= mux((ex4_entry_wrt_val[1] == lit(1, width: 1)), ex4_epn_q, eratm_entry_epn_2_eratm_entry_epn_latch_dout)
    eratm_entry_epn_d_155_104 <= mux((ex4_entry_wrt_val[2] == lit(1, width: 1)), ex4_epn_q, eratm_entry_epn_1_eratm_entry_epn_latch_dout)
    eratm_entry_epn_d_207_156 <= mux((ex4_entry_wrt_val[3] == lit(1, width: 1)), ex4_epn_q, eratm_entry_epn_0_eratm_entry_epn_latch_dout)
    eratm_entry_epn_d <= cat(
      eratm_entry_epn_d_207_156, eratm_entry_epn_d_155_104, eratm_entry_epn_d_103_52,
      eratm_entry_epn_d_51_0
    )
    eratm_entry_mkill_0_0 <= ((~eratm_entry_state_3_eratm_entry_state_latch_dout[2]) & reduce_or((eratm_entry_tid_3_eratm_entry_tid_latch_dout & cp_flush_q)))
    eratm_entry_mkill_1_1 <= ((~eratm_entry_state_2_eratm_entry_state_latch_dout[2]) & reduce_or((eratm_entry_tid_2_eratm_entry_tid_latch_dout & cp_flush_q)))
    eratm_entry_mkill_2_2 <= ((~eratm_entry_state_1_eratm_entry_state_latch_dout[2]) & reduce_or((eratm_entry_tid_1_eratm_entry_tid_latch_dout & cp_flush_q)))
    eratm_entry_mkill_3_3 <= ((~eratm_entry_state_0_eratm_entry_state_latch_dout[2]) & reduce_or((eratm_entry_tid_0_eratm_entry_tid_latch_dout & cp_flush_q)))
    eratm_entry_mkill <= cat(eratm_entry_mkill_3_3, eratm_entry_mkill_2_2, eratm_entry_mkill_1_1, eratm_entry_mkill_0_0)
    eratm_entry_kill_0_0 <= (eratm_entry_mkill_0_0 | eratm_entry_mkill_q[0])
    eratm_entry_kill_1_1 <= (eratm_entry_mkill_1_1 | eratm_entry_mkill_q[1])
    eratm_entry_kill_2_2 <= (eratm_entry_mkill_2_2 | eratm_entry_mkill_q[2])
    eratm_entry_kill_3_3 <= (eratm_entry_mkill_3_3 | eratm_entry_mkill_q[3])
    eratm_entry_kill <= cat(eratm_entry_kill_3_3, eratm_entry_kill_2_2, eratm_entry_kill_1_1, eratm_entry_kill_0_0)
    eratm_entry_mkill_d_0_0 <= mux((cat(ex4_entry_wrt_val[0], eratm_entry_mkill_0_0) == lit(0, width: 2)), eratm_entry_mkill_q[0], (cat(ex4_entry_wrt_val[0], eratm_entry_mkill_0_0) == lit(1, width: 2)))
    eratm_entry_mkill_d_1_1 <= mux((cat(ex4_entry_wrt_val[1], eratm_entry_mkill_1_1) == lit(0, width: 2)), eratm_entry_mkill_q[1], (cat(ex4_entry_wrt_val[1], eratm_entry_mkill_1_1) == lit(1, width: 2)))
    eratm_entry_mkill_d_2_2 <= mux((cat(ex4_entry_wrt_val[2], eratm_entry_mkill_2_2) == lit(0, width: 2)), eratm_entry_mkill_q[2], (cat(ex4_entry_wrt_val[2], eratm_entry_mkill_2_2) == lit(1, width: 2)))
    eratm_entry_mkill_d_3_3 <= mux((cat(ex4_entry_wrt_val[3], eratm_entry_mkill_3_3) == lit(0, width: 2)), eratm_entry_mkill_q[3], (cat(ex4_entry_wrt_val[3], eratm_entry_mkill_3_3) == lit(1, width: 2)))
    eratm_entry_mkill_d <= cat(
      eratm_entry_mkill_d_3_3, eratm_entry_mkill_d_2_2, eratm_entry_mkill_d_1_1,
      eratm_entry_mkill_d_0_0
    )
    eratm_entry_tid_inuse_0_0 <= (eratm_entry_tid_3_eratm_entry_tid_latch_dout & (~eratm_entry_state_3_eratm_entry_state_latch_dout[2]).replicate(1))
    eratm_entry_tid_inuse_1_1 <= (eratm_entry_tid_2_eratm_entry_tid_latch_dout & (~eratm_entry_state_2_eratm_entry_state_latch_dout[2]).replicate(1))
    eratm_entry_tid_inuse_2_2 <= (eratm_entry_tid_1_eratm_entry_tid_latch_dout & (~eratm_entry_state_1_eratm_entry_state_latch_dout[2]).replicate(1))
    eratm_entry_tid_inuse_3_3 <= (eratm_entry_tid_0_eratm_entry_tid_latch_dout & (~eratm_entry_state_0_eratm_entry_state_latch_dout[2]).replicate(1))
    eratm_entry_tid_inuse <= cat(
      eratm_entry_tid_inuse_3_3, eratm_entry_tid_inuse_2_2, eratm_entry_tid_inuse_1_1,
      eratm_entry_tid_inuse_0_0
    )
    eratm_entry_inuse_0_0 <= ((~eratm_entry_state_3_eratm_entry_state_latch_dout[2]) | ex4_entry_wrt_val[0])
    eratm_entry_inuse_1_1 <= ((~eratm_entry_state_2_eratm_entry_state_latch_dout[2]) | ex4_entry_wrt_val[1])
    eratm_entry_inuse_2_2 <= ((~eratm_entry_state_1_eratm_entry_state_latch_dout[2]) | ex4_entry_wrt_val[2])
    eratm_entry_inuse_3_3 <= ((~eratm_entry_state_0_eratm_entry_state_latch_dout[2]) | ex4_entry_wrt_val[3])
    eratm_entry_inuse <= cat(eratm_entry_inuse_3_3, eratm_entry_inuse_2_2, eratm_entry_inuse_1_1, eratm_entry_inuse_0_0)
    eratm_entry_relPend_0_0 <= eratm_entry_state_3_eratm_entry_state_latch_dout[1]
    eratm_entry_relPend_1_1 <= eratm_entry_state_2_eratm_entry_state_latch_dout[1]
    eratm_entry_relPend_2_2 <= eratm_entry_state_1_eratm_entry_state_latch_dout[1]
    eratm_entry_relPend_3_3 <= eratm_entry_state_0_eratm_entry_state_latch_dout[1]
    eratm_entry_relPend <= cat(
      eratm_entry_relPend_3_3, eratm_entry_relPend_2_2, eratm_entry_relPend_1_1,
      eratm_entry_relPend_0_0
    )
    ex3_eratm_epn_hit_0_0 <= (ex3_eratm_chk_val & (eratm_entry_epn_3_eratm_entry_epn_latch_dout == ex3_epn_q))
    ex3_eratm_epn_hit_1_1 <= (ex3_eratm_chk_val & (eratm_entry_epn_2_eratm_entry_epn_latch_dout == ex3_epn_q))
    ex3_eratm_epn_hit_2_2 <= (ex3_eratm_chk_val & (eratm_entry_epn_1_eratm_entry_epn_latch_dout == ex3_epn_q))
    ex3_eratm_epn_hit_3_3 <= (ex3_eratm_chk_val & (eratm_entry_epn_0_eratm_entry_epn_latch_dout == ex3_epn_q))
    ex3_eratm_epn_hit <= cat(ex3_eratm_epn_hit_3_3, ex3_eratm_epn_hit_2_2, ex3_eratm_epn_hit_1_1, ex3_eratm_epn_hit_0_0)
    ex3_eratm_epn_hit_restart_0_0 <= ((ex3_eratm_epn_hit_0_0 & eratm_entry_state_3_eratm_entry_state_latch_dout[1]) & (~ex3_oldest_itag))
    ex3_eratm_epn_hit_restart_1_1 <= ((ex3_eratm_epn_hit_1_1 & eratm_entry_state_2_eratm_entry_state_latch_dout[1]) & (~ex3_oldest_itag))
    ex3_eratm_epn_hit_restart_2_2 <= ((ex3_eratm_epn_hit_2_2 & eratm_entry_state_1_eratm_entry_state_latch_dout[1]) & (~ex3_oldest_itag))
    ex3_eratm_epn_hit_restart_3_3 <= ((ex3_eratm_epn_hit_3_3 & eratm_entry_state_0_eratm_entry_state_latch_dout[1]) & (~ex3_oldest_itag))
    ex3_eratm_epn_hit_restart <= cat(
      ex3_eratm_epn_hit_restart_3_3, ex3_eratm_epn_hit_restart_2_2, ex3_eratm_epn_hit_restart_1_1,
      ex3_eratm_epn_hit_restart_0_0
    )
    _ex2_eratm_itag_hit_0_0_622 = ((eratm_entry_itag_3_eratm_entry_itag_latch_dout == ex2_itag_q) & reduce_or((ex2_valid_q & eratm_entry_tid_3_eratm_entry_tid_latch_dout)))
    ex2_eratm_itag_hit_0_0 <= (_ex2_eratm_itag_hit_0_0_622 & (~(eratm_entry_kill_0_0 | eratm_entry_state_3_eratm_entry_state_latch_dout[2])))
    _ex2_eratm_itag_hit_1_1_623 = ((eratm_entry_itag_2_eratm_entry_itag_latch_dout == ex2_itag_q) & reduce_or((ex2_valid_q & eratm_entry_tid_2_eratm_entry_tid_latch_dout)))
    ex2_eratm_itag_hit_1_1 <= (_ex2_eratm_itag_hit_1_1_623 & (~(eratm_entry_kill_1_1 | eratm_entry_state_2_eratm_entry_state_latch_dout[2])))
    _ex2_eratm_itag_hit_2_2_624 = ((eratm_entry_itag_1_eratm_entry_itag_latch_dout == ex2_itag_q) & reduce_or((ex2_valid_q & eratm_entry_tid_1_eratm_entry_tid_latch_dout)))
    ex2_eratm_itag_hit_2_2 <= (_ex2_eratm_itag_hit_2_2_624 & (~(eratm_entry_kill_2_2 | eratm_entry_state_1_eratm_entry_state_latch_dout[2])))
    _ex2_eratm_itag_hit_3_3_625 = ((eratm_entry_itag_0_eratm_entry_itag_latch_dout == ex2_itag_q) & reduce_or((ex2_valid_q & eratm_entry_tid_0_eratm_entry_tid_latch_dout)))
    ex2_eratm_itag_hit_3_3 <= (_ex2_eratm_itag_hit_3_3_625 & (~(eratm_entry_kill_3_3 | eratm_entry_state_0_eratm_entry_state_latch_dout[2])))
    ex2_eratm_itag_hit <= cat(
      ex2_eratm_itag_hit_3_3, ex2_eratm_itag_hit_2_2, ex2_eratm_itag_hit_1_1, ex2_eratm_itag_hit_0_0
    )
    ex3_eratm_itag_hit_d_0_0 <= ex2_eratm_itag_hit_0_0
    ex3_eratm_itag_hit_d_1_1 <= ex2_eratm_itag_hit_1_1
    ex3_eratm_itag_hit_d_2_2 <= ex2_eratm_itag_hit_2_2
    ex3_eratm_itag_hit_d_3_3 <= ex2_eratm_itag_hit_3_3
    ex3_eratm_itag_hit_d <= cat(
      ex3_eratm_itag_hit_d_3_3, ex3_eratm_itag_hit_d_2_2, ex3_eratm_itag_hit_d_1_1,
      ex3_eratm_itag_hit_d_0_0
    )
    ex3_eratm_itag_hit_0_0 <= (ex3_eratm_itag_hit_q[0] & reduce_or((ex3_valid_q & (~cp_flush_q))))
    ex3_eratm_itag_hit_1_1 <= (ex3_eratm_itag_hit_q[1] & reduce_or((ex3_valid_q & (~cp_flush_q))))
    ex3_eratm_itag_hit_2_2 <= (ex3_eratm_itag_hit_q[2] & reduce_or((ex3_valid_q & (~cp_flush_q))))
    ex3_eratm_itag_hit_3_3 <= (ex3_eratm_itag_hit_q[3] & reduce_or((ex3_valid_q & (~cp_flush_q))))
    ex3_eratm_itag_hit <= cat(
      ex3_eratm_itag_hit_3_3, ex3_eratm_itag_hit_2_2, ex3_eratm_itag_hit_1_1, ex3_eratm_itag_hit_0_0
    )
    ex3_eratm_itag_hit_restart_0_0 <= (ex3_eratm_itag_hit_0_0 & (~eratm_entry_state_3_eratm_entry_state_latch_dout[0]))
    ex3_eratm_itag_hit_restart_1_1 <= (ex3_eratm_itag_hit_1_1 & (~eratm_entry_state_2_eratm_entry_state_latch_dout[0]))
    ex3_eratm_itag_hit_restart_2_2 <= (ex3_eratm_itag_hit_2_2 & (~eratm_entry_state_1_eratm_entry_state_latch_dout[0]))
    ex3_eratm_itag_hit_restart_3_3 <= (ex3_eratm_itag_hit_3_3 & (~eratm_entry_state_0_eratm_entry_state_latch_dout[0]))
    ex3_eratm_itag_hit_restart <= cat(
      ex3_eratm_itag_hit_restart_3_3, ex3_eratm_itag_hit_restart_2_2, ex3_eratm_itag_hit_restart_1_1,
      ex3_eratm_itag_hit_restart_0_0
    )
    ex3_eratm_itag_hit_setHold_0_0 <= (ex3_eratm_itag_hit_0_0 & eratm_entry_state_3_eratm_entry_state_latch_dout[1])
    ex3_eratm_itag_hit_setHold_1_1 <= (ex3_eratm_itag_hit_1_1 & eratm_entry_state_2_eratm_entry_state_latch_dout[1])
    ex3_eratm_itag_hit_setHold_2_2 <= (ex3_eratm_itag_hit_2_2 & eratm_entry_state_1_eratm_entry_state_latch_dout[1])
    ex3_eratm_itag_hit_setHold_3_3 <= (ex3_eratm_itag_hit_3_3 & eratm_entry_state_0_eratm_entry_state_latch_dout[1])
    ex3_eratm_itag_hit_setHold <= cat(
      ex3_eratm_itag_hit_setHold_3_3, ex3_eratm_itag_hit_setHold_2_2, ex3_eratm_itag_hit_setHold_1_1,
      ex3_eratm_itag_hit_setHold_0_0
    )
    ex3_eratm_hit_report_0_0 <= (ex3_eratm_itag_hit_0_0 & eratm_entry_state_3_eratm_entry_state_latch_dout[0])
    ex3_eratm_hit_report_1_1 <= (ex3_eratm_itag_hit_1_1 & eratm_entry_state_2_eratm_entry_state_latch_dout[0])
    ex3_eratm_hit_report_2_2 <= (ex3_eratm_itag_hit_2_2 & eratm_entry_state_1_eratm_entry_state_latch_dout[0])
    ex3_eratm_hit_report_3_3 <= (ex3_eratm_itag_hit_3_3 & eratm_entry_state_0_eratm_entry_state_latch_dout[0])
    ex3_eratm_hit_report <= cat(
      ex3_eratm_hit_report_3_3, ex3_eratm_hit_report_2_2, ex3_eratm_hit_report_1_1,
      ex3_eratm_hit_report_0_0
    )
    ex3_eratm_hit_restart_0_0 <= (ex3_eratm_itag_hit_restart_0_0 | ex3_eratm_epn_hit_restart_0_0)
    ex3_eratm_hit_restart_1_1 <= (ex3_eratm_itag_hit_restart_1_1 | ex3_eratm_epn_hit_restart_1_1)
    ex3_eratm_hit_restart_2_2 <= (ex3_eratm_itag_hit_restart_2_2 | ex3_eratm_epn_hit_restart_2_2)
    ex3_eratm_hit_restart_3_3 <= (ex3_eratm_itag_hit_restart_3_3 | ex3_eratm_epn_hit_restart_3_3)
    ex3_eratm_hit_restart <= cat(
      ex3_eratm_hit_restart_3_3, ex3_eratm_hit_restart_2_2, ex3_eratm_hit_restart_1_1,
      ex3_eratm_hit_restart_0_0
    )
    ex3_eratm_hit_setHold_0_0 <= ((ex3_eratm_itag_hit_setHold_0_0 | ex3_eratm_epn_hit_restart_0_0) & (~eratm_entry_clr_hold_0_0))
    ex3_eratm_hit_setHold_1_1 <= ((ex3_eratm_itag_hit_setHold_1_1 | ex3_eratm_epn_hit_restart_1_1) & (~eratm_entry_clr_hold_1_1))
    ex3_eratm_hit_setHold_2_2 <= ((ex3_eratm_itag_hit_setHold_2_2 | ex3_eratm_epn_hit_restart_2_2) & (~eratm_entry_clr_hold_2_2))
    ex3_eratm_hit_setHold_3_3 <= ((ex3_eratm_itag_hit_setHold_3_3 | ex3_eratm_epn_hit_restart_3_3) & (~eratm_entry_clr_hold_3_3))
    ex3_eratm_hit_setHold <= cat(
      ex3_eratm_hit_setHold_3_3, ex3_eratm_hit_setHold_2_2, ex3_eratm_hit_setHold_1_1,
      ex3_eratm_hit_setHold_0_0
    )
    mm_int_rpt_tlbmiss_val_0_0 <= ((eratm_entry_state_3_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlbmiss_q) & rel_int_upd_val_q[0])
    mm_int_rpt_tlbmiss_val_1_1 <= ((eratm_entry_state_2_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlbmiss_q) & rel_int_upd_val_q[1])
    mm_int_rpt_tlbmiss_val_2_2 <= ((eratm_entry_state_1_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlbmiss_q) & rel_int_upd_val_q[2])
    mm_int_rpt_tlbmiss_val_3_3 <= ((eratm_entry_state_0_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlbmiss_q) & rel_int_upd_val_q[3])
    mm_int_rpt_tlbmiss_val <= cat(
      mm_int_rpt_tlbmiss_val_3_3, mm_int_rpt_tlbmiss_val_2_2, mm_int_rpt_tlbmiss_val_1_1,
      mm_int_rpt_tlbmiss_val_0_0
    )
    eratm_entry_tlbmiss_d_0_0 <= case_expr(cat(ex4_entry_wrt_val[0], mm_int_rpt_tlbmiss_val_0_0), {
      0 => eratm_entry_tlbmiss_q[0],
      1 => mm_int_rpt_tlbmiss_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlbmiss_d_1_1 <= case_expr(cat(ex4_entry_wrt_val[1], mm_int_rpt_tlbmiss_val_1_1), {
      0 => eratm_entry_tlbmiss_q[1],
      1 => mm_int_rpt_tlbmiss_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlbmiss_d_2_2 <= case_expr(cat(ex4_entry_wrt_val[2], mm_int_rpt_tlbmiss_val_2_2), {
      0 => eratm_entry_tlbmiss_q[2],
      1 => mm_int_rpt_tlbmiss_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlbmiss_d_3_3 <= case_expr(cat(ex4_entry_wrt_val[3], mm_int_rpt_tlbmiss_val_3_3), {
      0 => eratm_entry_tlbmiss_q[3],
      1 => mm_int_rpt_tlbmiss_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlbmiss_d <= cat(
      eratm_entry_tlbmiss_d_3_3, eratm_entry_tlbmiss_d_2_2, eratm_entry_tlbmiss_d_1_1,
      eratm_entry_tlbmiss_d_0_0
    )
    mm_int_rpt_tlbinelig_val_0_0 <= ((eratm_entry_state_3_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlbinelig_q) & rel_int_upd_val_q[0])
    mm_int_rpt_tlbinelig_val_1_1 <= ((eratm_entry_state_2_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlbinelig_q) & rel_int_upd_val_q[1])
    mm_int_rpt_tlbinelig_val_2_2 <= ((eratm_entry_state_1_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlbinelig_q) & rel_int_upd_val_q[2])
    mm_int_rpt_tlbinelig_val_3_3 <= ((eratm_entry_state_0_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlbinelig_q) & rel_int_upd_val_q[3])
    mm_int_rpt_tlbinelig_val <= cat(
      mm_int_rpt_tlbinelig_val_3_3, mm_int_rpt_tlbinelig_val_2_2, mm_int_rpt_tlbinelig_val_1_1,
      mm_int_rpt_tlbinelig_val_0_0
    )
    eratm_entry_tlbinelig_d_0_0 <= case_expr(cat(ex4_entry_wrt_val[0], mm_int_rpt_tlbinelig_val_0_0), {
      0 => eratm_entry_tlbinelig_q[0],
      1 => mm_int_rpt_tlbinelig_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlbinelig_d_1_1 <= case_expr(cat(ex4_entry_wrt_val[1], mm_int_rpt_tlbinelig_val_1_1), {
      0 => eratm_entry_tlbinelig_q[1],
      1 => mm_int_rpt_tlbinelig_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlbinelig_d_2_2 <= case_expr(cat(ex4_entry_wrt_val[2], mm_int_rpt_tlbinelig_val_2_2), {
      0 => eratm_entry_tlbinelig_q[2],
      1 => mm_int_rpt_tlbinelig_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlbinelig_d_3_3 <= case_expr(cat(ex4_entry_wrt_val[3], mm_int_rpt_tlbinelig_val_3_3), {
      0 => eratm_entry_tlbinelig_q[3],
      1 => mm_int_rpt_tlbinelig_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlbinelig_d <= cat(
      eratm_entry_tlbinelig_d_3_3, eratm_entry_tlbinelig_d_2_2, eratm_entry_tlbinelig_d_1_1,
      eratm_entry_tlbinelig_d_0_0
    )
    mm_int_rpt_ptfault_val_0_0 <= ((eratm_entry_state_3_eratm_entry_state_latch_dout[1] & mm_int_rpt_ptfault_q) & rel_int_upd_val_q[0])
    mm_int_rpt_ptfault_val_1_1 <= ((eratm_entry_state_2_eratm_entry_state_latch_dout[1] & mm_int_rpt_ptfault_q) & rel_int_upd_val_q[1])
    mm_int_rpt_ptfault_val_2_2 <= ((eratm_entry_state_1_eratm_entry_state_latch_dout[1] & mm_int_rpt_ptfault_q) & rel_int_upd_val_q[2])
    mm_int_rpt_ptfault_val_3_3 <= ((eratm_entry_state_0_eratm_entry_state_latch_dout[1] & mm_int_rpt_ptfault_q) & rel_int_upd_val_q[3])
    mm_int_rpt_ptfault_val <= cat(
      mm_int_rpt_ptfault_val_3_3, mm_int_rpt_ptfault_val_2_2, mm_int_rpt_ptfault_val_1_1,
      mm_int_rpt_ptfault_val_0_0
    )
    eratm_entry_ptfault_d_0_0 <= case_expr(cat(ex4_entry_wrt_val[0], mm_int_rpt_ptfault_val_0_0), {
      0 => eratm_entry_ptfault_q[0],
      1 => mm_int_rpt_ptfault_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_ptfault_d_1_1 <= case_expr(cat(ex4_entry_wrt_val[1], mm_int_rpt_ptfault_val_1_1), {
      0 => eratm_entry_ptfault_q[1],
      1 => mm_int_rpt_ptfault_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_ptfault_d_2_2 <= case_expr(cat(ex4_entry_wrt_val[2], mm_int_rpt_ptfault_val_2_2), {
      0 => eratm_entry_ptfault_q[2],
      1 => mm_int_rpt_ptfault_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_ptfault_d_3_3 <= case_expr(cat(ex4_entry_wrt_val[3], mm_int_rpt_ptfault_val_3_3), {
      0 => eratm_entry_ptfault_q[3],
      1 => mm_int_rpt_ptfault_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_ptfault_d <= cat(
      eratm_entry_ptfault_d_3_3, eratm_entry_ptfault_d_2_2, eratm_entry_ptfault_d_1_1,
      eratm_entry_ptfault_d_0_0
    )
    mm_int_rpt_lratmiss_val_0_0 <= ((eratm_entry_state_3_eratm_entry_state_latch_dout[1] & mm_int_rpt_lratmiss_q) & rel_int_upd_val_q[0])
    mm_int_rpt_lratmiss_val_1_1 <= ((eratm_entry_state_2_eratm_entry_state_latch_dout[1] & mm_int_rpt_lratmiss_q) & rel_int_upd_val_q[1])
    mm_int_rpt_lratmiss_val_2_2 <= ((eratm_entry_state_1_eratm_entry_state_latch_dout[1] & mm_int_rpt_lratmiss_q) & rel_int_upd_val_q[2])
    mm_int_rpt_lratmiss_val_3_3 <= ((eratm_entry_state_0_eratm_entry_state_latch_dout[1] & mm_int_rpt_lratmiss_q) & rel_int_upd_val_q[3])
    mm_int_rpt_lratmiss_val <= cat(
      mm_int_rpt_lratmiss_val_3_3, mm_int_rpt_lratmiss_val_2_2, mm_int_rpt_lratmiss_val_1_1,
      mm_int_rpt_lratmiss_val_0_0
    )
    eratm_entry_lratmiss_d_0_0 <= case_expr(cat(ex4_entry_wrt_val[0], mm_int_rpt_lratmiss_val_0_0), {
      0 => eratm_entry_lratmiss_q[0],
      1 => mm_int_rpt_lratmiss_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_lratmiss_d_1_1 <= case_expr(cat(ex4_entry_wrt_val[1], mm_int_rpt_lratmiss_val_1_1), {
      0 => eratm_entry_lratmiss_q[1],
      1 => mm_int_rpt_lratmiss_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_lratmiss_d_2_2 <= case_expr(cat(ex4_entry_wrt_val[2], mm_int_rpt_lratmiss_val_2_2), {
      0 => eratm_entry_lratmiss_q[2],
      1 => mm_int_rpt_lratmiss_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_lratmiss_d_3_3 <= case_expr(cat(ex4_entry_wrt_val[3], mm_int_rpt_lratmiss_val_3_3), {
      0 => eratm_entry_lratmiss_q[3],
      1 => mm_int_rpt_lratmiss_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_lratmiss_d <= cat(
      eratm_entry_lratmiss_d_3_3, eratm_entry_lratmiss_d_2_2, eratm_entry_lratmiss_d_1_1,
      eratm_entry_lratmiss_d_0_0
    )
    mm_int_rpt_tlb_multihit_val_0_0 <= ((eratm_entry_state_3_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlb_multihit_q) & rel_int_upd_val_q[0])
    mm_int_rpt_tlb_multihit_val_1_1 <= ((eratm_entry_state_2_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlb_multihit_q) & rel_int_upd_val_q[1])
    mm_int_rpt_tlb_multihit_val_2_2 <= ((eratm_entry_state_1_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlb_multihit_q) & rel_int_upd_val_q[2])
    mm_int_rpt_tlb_multihit_val_3_3 <= ((eratm_entry_state_0_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlb_multihit_q) & rel_int_upd_val_q[3])
    mm_int_rpt_tlb_multihit_val <= cat(
      mm_int_rpt_tlb_multihit_val_3_3, mm_int_rpt_tlb_multihit_val_2_2,
      mm_int_rpt_tlb_multihit_val_1_1, mm_int_rpt_tlb_multihit_val_0_0
    )
    eratm_entry_tlb_multihit_d_0_0 <= case_expr(cat(ex4_entry_wrt_val[0], mm_int_rpt_tlb_multihit_val_0_0), {
      0 => eratm_entry_tlb_multihit_q[0],
      1 => mm_int_rpt_tlb_multihit_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlb_multihit_d_1_1 <= case_expr(cat(ex4_entry_wrt_val[1], mm_int_rpt_tlb_multihit_val_1_1), {
      0 => eratm_entry_tlb_multihit_q[1],
      1 => mm_int_rpt_tlb_multihit_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlb_multihit_d_2_2 <= case_expr(cat(ex4_entry_wrt_val[2], mm_int_rpt_tlb_multihit_val_2_2), {
      0 => eratm_entry_tlb_multihit_q[2],
      1 => mm_int_rpt_tlb_multihit_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlb_multihit_d_3_3 <= case_expr(cat(ex4_entry_wrt_val[3], mm_int_rpt_tlb_multihit_val_3_3), {
      0 => eratm_entry_tlb_multihit_q[3],
      1 => mm_int_rpt_tlb_multihit_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlb_multihit_d <= cat(
      eratm_entry_tlb_multihit_d_3_3, eratm_entry_tlb_multihit_d_2_2, eratm_entry_tlb_multihit_d_1_1,
      eratm_entry_tlb_multihit_d_0_0
    )
    mm_int_rpt_tlb_par_err_val_0_0 <= ((eratm_entry_state_3_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlb_par_err_q) & rel_int_upd_val_q[0])
    mm_int_rpt_tlb_par_err_val_1_1 <= ((eratm_entry_state_2_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlb_par_err_q) & rel_int_upd_val_q[1])
    mm_int_rpt_tlb_par_err_val_2_2 <= ((eratm_entry_state_1_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlb_par_err_q) & rel_int_upd_val_q[2])
    mm_int_rpt_tlb_par_err_val_3_3 <= ((eratm_entry_state_0_eratm_entry_state_latch_dout[1] & mm_int_rpt_tlb_par_err_q) & rel_int_upd_val_q[3])
    mm_int_rpt_tlb_par_err_val <= cat(
      mm_int_rpt_tlb_par_err_val_3_3, mm_int_rpt_tlb_par_err_val_2_2, mm_int_rpt_tlb_par_err_val_1_1,
      mm_int_rpt_tlb_par_err_val_0_0
    )
    eratm_entry_tlb_par_err_d_0_0 <= case_expr(cat(ex4_entry_wrt_val[0], mm_int_rpt_tlb_par_err_val_0_0), {
      0 => eratm_entry_tlb_par_err_q[0],
      1 => mm_int_rpt_tlb_par_err_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlb_par_err_d_1_1 <= case_expr(cat(ex4_entry_wrt_val[1], mm_int_rpt_tlb_par_err_val_1_1), {
      0 => eratm_entry_tlb_par_err_q[1],
      1 => mm_int_rpt_tlb_par_err_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlb_par_err_d_2_2 <= case_expr(cat(ex4_entry_wrt_val[2], mm_int_rpt_tlb_par_err_val_2_2), {
      0 => eratm_entry_tlb_par_err_q[2],
      1 => mm_int_rpt_tlb_par_err_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlb_par_err_d_3_3 <= case_expr(cat(ex4_entry_wrt_val[3], mm_int_rpt_tlb_par_err_val_3_3), {
      0 => eratm_entry_tlb_par_err_q[3],
      1 => mm_int_rpt_tlb_par_err_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_tlb_par_err_d <= cat(
      eratm_entry_tlb_par_err_d_3_3, eratm_entry_tlb_par_err_d_2_2, eratm_entry_tlb_par_err_d_1_1,
      eratm_entry_tlb_par_err_d_0_0
    )
    mm_int_rpt_lru_par_err_val_0_0 <= ((eratm_entry_state_3_eratm_entry_state_latch_dout[1] & mm_int_rpt_lru_par_err_q) & rel_int_upd_val_q[0])
    mm_int_rpt_lru_par_err_val_1_1 <= ((eratm_entry_state_2_eratm_entry_state_latch_dout[1] & mm_int_rpt_lru_par_err_q) & rel_int_upd_val_q[1])
    mm_int_rpt_lru_par_err_val_2_2 <= ((eratm_entry_state_1_eratm_entry_state_latch_dout[1] & mm_int_rpt_lru_par_err_q) & rel_int_upd_val_q[2])
    mm_int_rpt_lru_par_err_val_3_3 <= ((eratm_entry_state_0_eratm_entry_state_latch_dout[1] & mm_int_rpt_lru_par_err_q) & rel_int_upd_val_q[3])
    mm_int_rpt_lru_par_err_val <= cat(
      mm_int_rpt_lru_par_err_val_3_3, mm_int_rpt_lru_par_err_val_2_2, mm_int_rpt_lru_par_err_val_1_1,
      mm_int_rpt_lru_par_err_val_0_0
    )
    eratm_entry_lru_par_err_d_0_0 <= case_expr(cat(ex4_entry_wrt_val[0], mm_int_rpt_lru_par_err_val_0_0), {
      0 => eratm_entry_lru_par_err_q[0],
      1 => mm_int_rpt_lru_par_err_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_lru_par_err_d_1_1 <= case_expr(cat(ex4_entry_wrt_val[1], mm_int_rpt_lru_par_err_val_1_1), {
      0 => eratm_entry_lru_par_err_q[1],
      1 => mm_int_rpt_lru_par_err_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_lru_par_err_d_2_2 <= case_expr(cat(ex4_entry_wrt_val[2], mm_int_rpt_lru_par_err_val_2_2), {
      0 => eratm_entry_lru_par_err_q[2],
      1 => mm_int_rpt_lru_par_err_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_lru_par_err_d_3_3 <= case_expr(cat(ex4_entry_wrt_val[3], mm_int_rpt_lru_par_err_val_3_3), {
      0 => eratm_entry_lru_par_err_q[3],
      1 => mm_int_rpt_lru_par_err_q
    }, default: lit(0, width: 1), width: 1)
    eratm_entry_lru_par_err_d <= cat(
      eratm_entry_lru_par_err_d_3_3, eratm_entry_lru_par_err_d_2_2, eratm_entry_lru_par_err_d_1_1,
      eratm_entry_lru_par_err_d_0_0
    )
    _eratm_entry_int_det_0_0_626 = (((eratm_entry_tlbmiss_q[0] | eratm_entry_tlbinelig_q[0]) | eratm_entry_ptfault_q[0]) | eratm_entry_lratmiss_q[0])
    eratm_entry_int_det_0_0 <= (((_eratm_entry_int_det_0_0_626 | eratm_entry_tlb_multihit_q[0]) | eratm_entry_tlb_par_err_q[0]) | eratm_entry_lru_par_err_q[0])
    _eratm_entry_int_det_1_1_627 = (((eratm_entry_tlbmiss_q[1] | eratm_entry_tlbinelig_q[1]) | eratm_entry_ptfault_q[1]) | eratm_entry_lratmiss_q[1])
    eratm_entry_int_det_1_1 <= (((_eratm_entry_int_det_1_1_627 | eratm_entry_tlb_multihit_q[1]) | eratm_entry_tlb_par_err_q[1]) | eratm_entry_lru_par_err_q[1])
    _eratm_entry_int_det_2_2_628 = (((eratm_entry_tlbmiss_q[2] | eratm_entry_tlbinelig_q[2]) | eratm_entry_ptfault_q[2]) | eratm_entry_lratmiss_q[2])
    eratm_entry_int_det_2_2 <= (((_eratm_entry_int_det_2_2_628 | eratm_entry_tlb_multihit_q[2]) | eratm_entry_tlb_par_err_q[2]) | eratm_entry_lru_par_err_q[2])
    _eratm_entry_int_det_3_3_629 = (((eratm_entry_tlbmiss_q[3] | eratm_entry_tlbinelig_q[3]) | eratm_entry_ptfault_q[3]) | eratm_entry_lratmiss_q[3])
    eratm_entry_int_det_3_3 <= (((_eratm_entry_int_det_3_3_629 | eratm_entry_tlb_multihit_q[3]) | eratm_entry_tlb_par_err_q[3]) | eratm_entry_lru_par_err_q[3])
    eratm_entry_int_det <= cat(
      eratm_entry_int_det_3_3, eratm_entry_int_det_2_2, eratm_entry_int_det_1_1,
      eratm_entry_int_det_0_0
    )
    ex4_rpn_d_3_0 <= ((ex3_comp_addr_q[3..0] & ((~cam_cmp_data[5]) | bypass_mux_enab_np1).replicate(4)) | (array_cmp_data[41..38] & (cam_cmp_data[5] & (~bypass_mux_enab_np1)).replicate(4)))
    ex4_rpn_d_7_4 <= ((ex3_comp_addr_q[7..4] & ((~cam_cmp_data[6]) | bypass_mux_enab_np1).replicate(4)) | (array_cmp_data[45..42] & (cam_cmp_data[6] & (~bypass_mux_enab_np1)).replicate(4)))
    ex4_rpn_d_11_8 <= ((ex3_comp_addr_q[11..8] & ((~cam_cmp_data[7]) | bypass_mux_enab_np1).replicate(4)) | (array_cmp_data[49..46] & (cam_cmp_data[7] & (~bypass_mux_enab_np1)).replicate(4)))
    ex4_rpn_d_17_12 <= ((ex3_comp_addr_q[17..12] & ((~cam_cmp_data[8]) | bypass_mux_enab_np1).replicate(6)) | (array_cmp_data[55..50] & (cam_cmp_data[8] & (~bypass_mux_enab_np1)).replicate(6)))
    ex4_rpn_d_29_18 <= ((ex3_comp_addr_q[29..18] & bypass_mux_enab_np1.replicate(12)) | (array_cmp_data[67..56] & (~bypass_mux_enab_np1).replicate(12)))
    ex4_rpn_d <= cat(ex4_rpn_d_29_18, ex4_rpn_d_17_12, ex4_rpn_d_11_8, ex4_rpn_d_7_4, ex4_rpn_d_3_0)
    ex3_debug_d_0_0 <= (eplc_wr_q[0] | epsc_wr_q[0])
    ex3_debug_d_1_1 <= (snoop_val_q[2] & snoop_val_q[1])
    ex3_debug_d_2_2 <= reduce_or(tlb_rel_val_q[4..1])
    ex3_debug_d_3_3 <= (reduce_or(tlb_rel_val_q[4..1]) & tlb_rel_val_q[0])
    ex3_debug_d_4_4 <= (reduce_or(ex2_valid) & reduce_or(ex2_ttype_q[7..6]))
    ex3_debug_d_5_5 <= ((reduce_or(ex2_valid_op_q) & ex2_ttype_q[9]) & (ex2_tlbsel_q == lit(3, width: 2)))
    ex3_debug_d_6_6 <= ((snoop_val_q[2] & snoop_val_q[1]) & (~reduce_or(tlb_rel_val_q[4..1])))
    ex3_debug_d_7_7 <= (((eplc_wr_q[0] | epsc_wr_q[0]) & (~tlb_rel_val_q[0])) & (~mmucr1_q[2]))
    ex3_debug_d <= cat(
      comp_request, comp_invalidate, csinv_complete, ex3_debug_d_7_7, ex3_debug_d_6_6,
      ex3_debug_d_5_5, ex3_debug_d_4_4, ex3_debug_d_3_3, ex3_debug_d_2_2, ex3_debug_d_1_1,
      ex3_debug_d_0_0
    )
    ex4_debug_d <= cat(ex3_debug_q, ex4_first_hit_entry, ex3_multihit)
    lru_debug_d_36_36 <= (lru_update_event_q[5] & cam_hit)
    lru_debug_d_37_37 <= lru_update_event_q[6]
    lru_debug_d_38_38 <= lru_update_event_q[7]
    lru_debug_d_39_39 <= lru_update_event_q[8]
    lru_debug_d_40_40 <= lru_update_event_q[9]
    lru_debug_d <= cat(
      lru_debug_d_40_40, lru_debug_d_39_39, lru_debug_d_38_38, lru_debug_d_37_37, lru_debug_d_36_36,
      lru_eff, lru_way_encode
    )
    derat_xu_debug_group0_0_0 <= ex4_debug_q[7]
    derat_xu_debug_group0_1_1 <= ex4_debug_q[15]
    derat_xu_debug_group0_2_2 <= ex4_debug_q[16]
    derat_xu_debug_group0 <= cat(
      ex4_cam_cmp_data_q, ex4_cam_hit_q, derat_xu_debug_group0_2_2, derat_xu_debug_group0_1_1,
      derat_xu_debug_group0_0_0
    )
    derat_xu_debug_group1_0_0 <= ex4_ttype_q[2]
    derat_xu_debug_group1_1_1 <= ex4_ttype_q[3]
    derat_xu_debug_group1_2_2 <= ex4_debug_q[6]
    derat_xu_debug_group1_3_3 <= ex4_debug_q[7]
    derat_xu_debug_group1_4_4 <= ex4_debug_q[8]
    derat_xu_debug_group1_5_5 <= ex4_debug_q[9]
    derat_xu_debug_group1_6_6 <= ex4_debug_q[10]
    derat_xu_debug_group1_7_7 <= ex4_debug_q[11]
    derat_xu_debug_group1_8_8 <= ex4_debug_q[12]
    derat_xu_debug_group1_9_9 <= ex4_debug_q[13]
    derat_xu_debug_group1_10_10 <= ex4_debug_q[14]
    derat_xu_debug_group1_11_11 <= ex4_debug_q[15]
    derat_xu_debug_group1_12_12 <= ex4_debug_q[16]
    derat_xu_debug_group1_17_13 <= ex4_debug_q[5..1]
    derat_xu_debug_group1_18_18 <= ex4_debug_q[0]
    derat_xu_debug_group1 <= cat(
      ex4_array_cmp_data_q, ex4_cam_hit_q, derat_xu_debug_group1_18_18, derat_xu_debug_group1_17_13,
      derat_xu_debug_group1_12_12, derat_xu_debug_group1_11_11, derat_xu_debug_group1_10_10,
      derat_xu_debug_group1_9_9, derat_xu_debug_group1_8_8, derat_xu_debug_group1_7_7,
      derat_xu_debug_group1_6_6, derat_xu_debug_group1_5_5, derat_xu_debug_group1_4_4,
      derat_xu_debug_group1_3_3, derat_xu_debug_group1_2_2, derat_xu_debug_group1_1_1,
      derat_xu_debug_group1_0_0
    )
    derat_xu_debug_group2_0_0 <= ex4_debug_q[7]
    derat_xu_debug_group2_1_1 <= ex4_debug_q[15]
    derat_xu_debug_group2_2_2 <= ex4_debug_q[16]
    derat_xu_debug_group2_13_9 <= lru_debug_q[4..0]
    derat_xu_debug_group2 <= cat(
      entry_valid_q, entry_match_q, lru_update_event_q, derat_xu_debug_group2_13_9, watermark_q,
      ex4_cam_hit_q, derat_xu_debug_group2_2_2, derat_xu_debug_group2_1_1, derat_xu_debug_group2_0_0
    )
    derat_xu_debug_group3_4_0 <= lru_debug_q[4..0]
    derat_xu_debug_group3_35_5 <= lru_debug_q[35..5]
    derat_xu_debug_group3_77_73 <= lru_debug_q[40..36]
    derat_xu_debug_group3_78_78 <= lru_update_event_q[0]
    derat_xu_debug_group3_83_79 <= ex4_debug_q[5..1]
    derat_xu_debug_group3_84_84 <= ex4_debug_q[7]
    derat_xu_debug_group3_85_85 <= ex4_debug_q[15]
    derat_xu_debug_group3_86_86 <= ex4_debug_q[16]
    derat_xu_debug_group3 <= cat(
      ex4_cam_hit_q, derat_xu_debug_group3_86_86, derat_xu_debug_group3_85_85,
      derat_xu_debug_group3_84_84, derat_xu_debug_group3_83_79, derat_xu_debug_group3_78_78,
      derat_xu_debug_group3_77_73, watermark_q, lit(0, width: 1), lru_q, derat_xu_debug_group3_35_5,
      derat_xu_debug_group3_4_0
    )
    unused_dc_0_0 <= reduce_or(bcfg_spare_latch_q_b)
    unused_dc_1_1 <= reduce_or(bcfg_spare_latch_q)
    unused_dc_2_2 <= reduce_or(bcfg_rpn2_48to51_latch_q_b)
    unused_dc_3_3 <= reduce_or(bcfg_rpn2_32to47_latch_q_b)
    unused_dc_4_4 <= reduce_or(por_wr_array_data[16..0])
    unused_dc_5_5 <= reduce_or(bcfg_attr_latch_q_b)
    unused_dc_6_6 <= reduce_or(bcfg_rpn_48to51_latch_q_b)
    unused_dc_7_7 <= reduce_or(bcfg_rpn_32to47_latch_q_b)
    unused_dc_8_8 <= reduce_or(bcfg_rpn_22to31_latch_q_b)
    unused_dc_9_9 <= reduce_or(bcfg_epn_48to51_latch_q_b)
    unused_dc_10_10 <= reduce_or(bcfg_epn_32to47_latch_q_b)
    unused_dc_11_11 <= reduce_or(bcfg_epn_16to31_latch_q_b)
    unused_dc_12_12 <= reduce_or(bcfg_epn_0to15_latch_q_b)
    unused_dc_14_14 <= attr_np2[16]
    unused_dc_15_15 <= reduce_or(attr_np2[20..19])
    unused_dc_19_19 <= reduce_or(tlb_rel_data_q[65..62])
    unused_dc_20_20 <= reduce_or(ex8_ttype_q[9..0])
    unused_dc_21_21 <= ex8_ttype_q[11]
    unused_dc_22_22 <= ex7_state_q[3]
    unused_dc_23_23 <= reduce_or(ex7_rs_is_q)
    unused_dc_24_24 <= ex4_rd_cam_data_q[27]
    unused_dc_25_25 <= reduce_or(ex4_attr_q)
    unused_dc_26_26 <= reduce_or(ex4_noop_touch_q[1])
    unused_dc_27_27 <= reduce_or(ex4_noop_touch_q[8..7])
    unused_dc_28_28 <= reduce_or(ex4_dsi_q[1])
    unused_dc_29_29 <= reduce_or(ex3_first_hit_entry)
    unused_dc_30_30 <= reduce_or(cam_hit_entry)
    unused_dc_31_31 <= reduce_or(ex2_ra_entry_q)
    unused_dc_32_32 <= reduce_or(ex2_rs_is_q)
    unused_dc_37_37 <= mchk_flash_inv_q[0]
    unused_dc_38_38 <= reduce_or(lcb_mpw1_dc_b[3..0])
    unused_dc_39_39 <= reduce_or(lcb_delay_lclkr_dc[3..0])
    unused_dc <= cat(
      unused_dc_39_39, unused_dc_38_38, unused_dc_37_37, lit(0, width: 1), pc_func_sl_force,
      pc_func_sl_thold_0_b, lit(0, width: 1), unused_dc_32_32, unused_dc_31_31, unused_dc_30_30,
      unused_dc_29_29, unused_dc_28_28, unused_dc_27_27, unused_dc_26_26, unused_dc_25_25,
      unused_dc_24_24, unused_dc_23_23, unused_dc_22_22, unused_dc_21_21, unused_dc_20_20,
      unused_dc_19_19, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), unused_dc_15_15,
      unused_dc_14_14, mmucr1_b0_cpy_q, unused_dc_12_12, unused_dc_11_11, unused_dc_10_10,
      unused_dc_9_9, unused_dc_8_8, unused_dc_7_7, unused_dc_6_6, unused_dc_5_5, unused_dc_4_4,
      unused_dc_3_3, unused_dc_2_2, unused_dc_1_1, unused_dc_0_0
    )
    ac_func_scan_out_0_0 <= ex3_comp_addr_latch_scout[29]
    ac_func_scan_out <= cat(func_so_cam_int, ac_func_scan_out_0_0)
    sov_0 <= cat(
      spr_msr_hv_latch_scout, spr_msr_pr_latch_scout, spr_msr_ds_latch_scout, spr_msr_cm_latch_scout,
      spr_ccr2_notlb_latch_scout, xucr4_mmu_mchk_latch_scout, mchk_flash_inv_latch_scout,
      cp_next_val_latch_scout, cp_next_itag_0_cp_next_itag_latch_scout, ex2_byte_rev_latch_scout,
      ex3_byte_rev_latch_scout, ex1_valid_latch_scout, ex1_ttype_latch_scout, ex2_valid_latch_scout,
      ex2_pfetch_val_latch_scout, ex2_itag_latch_scout, ex2_ttype_latch_scout, ex2_ws_latch_scout,
      ex2_rs_is_latch_scout, ex2_ra_entry_latch_scout, ex2_state_latch_scout, ex2_pid_latch_scout,
      ex2_extclass_latch_scout, ex2_tlbsel_latch_scout, ex2_data_in_latch_scout,
      ex3_valid_latch_scout, ex3_pfetch_val_latch_scout, ex3_itag_latch_scout, ex3_ttype_latch_scout,
      ex3_ws_latch_scout, ex3_rs_is_latch_scout, ex3_ra_entry_latch_scout, ex3_state_latch_scout,
      ex3_pid_latch_scout, ex3_extclass_latch_scout, ex3_tlbsel_latch_scout, ex4_valid_latch_scout,
      ex4_pfetch_val_latch_scout, ex4_itag_latch_scout, ex4_ttype_latch_scout, ex4_ws_latch_scout,
      ex4_rs_is_latch_scout, ex4_ra_entry_latch_scout, ex4_state_latch_scout, ex4_pid_latch_scout,
      ex4_lpid_latch_scout, ex4_extclass_latch_scout, ex4_tlbsel_latch_scout, ex5_valid_latch_scout,
      ex5_pfetch_val_latch_scout, ex5_itag_latch_scout, ex5_ttype_latch_scout, ex5_ws_latch_scout,
      ex5_rs_is_latch_scout, ex5_ra_entry_latch_scout, ex5_state_latch_scout, ex5_pid_latch_scout,
      ex5_lpid_latch_scout, ex5_extclass_latch_scout, ex5_tlbsel_latch_scout, ex6_valid_latch_scout,
      ex6_pfetch_val_latch_scout, ex6_itag_latch_scout, ex6_ttype_latch_scout, ex6_ws_latch_scout,
      ex6_rs_is_latch_scout, ex6_ra_entry_latch_scout, ex6_state_latch_scout, ex6_pid_latch_scout,
      ex6_extclass_latch_scout, ex6_tlbsel_latch_scout, ex7_valid_latch_scout,
      ex7_pfetch_val_latch_scout, ex7_ttype_latch_scout, ex7_ws_latch_scout, ex7_rs_is_latch_scout,
      ex7_ra_entry_latch_scout, ex7_state_latch_scout, ex7_pid_latch_scout, ex7_extclass_latch_scout,
      ex7_tlbsel_latch_scout, ex8_valid_latch_scout, ex8_pfetch_val_latch_scout,
      ex8_ttype_latch_scout, ex8_tlbsel_latch_scout, ex5_data_out_latch_scout,
      tlb_req_inprogress_latch_scout, ex3_dsi_latch_scout, ex3_noop_touch_latch_scout,
      ex4_miss_latch_scout, ex4_dsi_latch_scout, ex4_noop_touch_latch_scout, ex4_multihit_latch_scout,
      ex4_multihit_b_pt_latch_scout, ex4_first_hit_entry_pt_latch_scout, ex4_parerr_latch_scout,
      ex4_attr_latch_scout, ex4_hit_latch_scout, ex4_cam_hit_latch_scout, ex3_debug_latch_scout,
      ex4_debug_latch_scout, rw_entry_latch_scout, rw_entry_val_latch_scout, rw_entry_le_latch_scout,
      cam_entry_le_latch_scout, spare_a_latch_scout
    )
    sov_1 <= cat(
      ex3_comp_addr_latch_scout, ex4_rpn_latch_scout, ex4_wimge_latch_scout,
      ex4_cam_cmp_data_latch_scout, ex4_array_cmp_data_latch_scout, ex4_rd_cam_data_latch_scout,
      ex4_rd_array_data_latch_scout, ex5_parerr_latch_scout, ex5_fir_parerr_latch_scout,
      ex5_fir_multihit_latch_scout, ex5_deen_latch_scout, ex5_hit_latch_scout, ex6_deen_latch_scout,
      ex6_hit_latch_scout, ex7_deen_latch_scout, ex7_hit_latch_scout, barrier_done_latch_scout,
      mmucr1_latch_scout, rpn_holdreg_0_rpn_holdreg_latch_scout, entry_valid_latch_scout,
      entry_match_latch_scout, watermark_latch_scout, mmucr1_b0_cpy_latch_scout,
      lru_rmt_vec_latch_scout, eptr_latch_scout, lru_latch_scout, lru_update_event_latch_scout,
      lru_debug_latch_scout, snoop_val_latch_scout, snoop_attr_latch_scout, snoop_addr_latch_scout,
      ex3_epn_latch_scout, ex4_epn_latch_scout, ex5_epn_latch_scout, por_seq_latch_scout,
      pc_xu_init_reset_latch_scout, tlb_rel_val_latch_scout, tlb_rel_data_latch_scout,
      tlb_rel_emq_latch_scout, eplc_wr_latch_scout, epsc_wr_latch_scout,
      ccr2_frat_paranoia_latch_scout, clkg_ctl_override_latch_scout, ex1_stg_act_latch_scout,
      ex2_stg_act_latch_scout, ex3_stg_act_latch_scout, ex4_stg_act_latch_scout,
      ex5_stg_act_latch_scout, ex6_stg_act_latch_scout, tlb_rel_act_latch_scout,
      snoopp_act_latch_scout, an_ac_grffence_en_dc_latch_scout, spare_b_latch_scout,
      csync_val_latch_scout, isync_val_latch_scout, rel_val_latch_scout, rel_hit_latch_scout,
      rel_data_latch_scout, rel_emq_latch_scout, rel_int_upd_val_latch_scout, epsc_wr_val_latch_scout,
      eplc_wr_val_latch_scout, rv1_binv_val_latch_scout, snoopp_val_latch_scout,
      snoopp_attr_latch_scout, snoopp_vpn_latch_scout, ttype_val_latch_scout, ttype_latch_scout,
      ws_latch_scout, ra_entry_latch_scout, rs_data_latch_scout, eratre_hole_latch_scout,
      eratwe_hole_latch_scout, rv1_csync_val_latch_scout, ex0_csync_val_latch_scout,
      rv1_isync_val_latch_scout, ex0_isync_val_latch_scout, rv1_rel_val_latch_scout,
      ex0_rel_val_latch_scout, ex1_rel_val_latch_scout, rv1_epsc_wr_val_latch_scout,
      ex0_epsc_wr_val_latch_scout, rv1_eplc_wr_val_latch_scout, ex0_eplc_wr_val_latch_scout,
      ex0_binv_val_latch_scout, ex1_binv_val_latch_scout, rv1_snoop_val_latch_scout,
      ex0_snoop_val_latch_scout, ex1_snoop_val_latch_scout, rv1_ttype_val_latch_scout,
      ex0_ttype_val_latch_scout, rv1_ttype_latch_scout, ex0_ttype_latch_scout,
      ex1_ttype03_latch_scout, ex1_ttype67_latch_scout, ex1_valid_op_latch_scout,
      ex2_valid_op_latch_scout, ex3_valid_op_latch_scout, ex4_valid_op_latch_scout,
      ex5_valid_op_latch_scout, ex6_valid_op_latch_scout, ex7_valid_op_latch_scout,
      ex8_valid_op_latch_scout, lq_xu_ord_write_done_latch_scout, lq_xu_ord_read_done_latch_scout,
      xu_lq_act_latch_scout, xu_lq_val_latch_scout, xu_lq_is_eratre_latch_scout,
      xu_lq_is_eratwe_latch_scout, xu_lq_is_eratsx_latch_scout, xu_lq_is_eratilx_latch_scout,
      xu_lq_ws_latch_scout, xu_lq_ra_entry_latch_scout, xu_lq_rs_data_latch_scout,
      cp_flush_latch_scout, ex4_oldest_itag_latch_scout, ex4_nonspec_val_latch_scout,
      ex4_tlbmiss_latch_scout, ex4_tlbinelig_latch_scout, ex4_ptfault_latch_scout,
      ex4_lratmiss_latch_scout, ex4_tlb_multihit_latch_scout, ex4_tlb_par_err_latch_scout,
      ex4_lru_par_err_latch_scout, ex4_tlb_excp_det_latch_scout, ex3_eratm_itag_hit_latch_scout,
      ex4_emq_excp_rpt_latch_scout, ex5_emq_excp_rpt_latch_scout, ex6_emq_excp_rpt_latch_scout,
      ex5_tlb_excp_val_latch_scout, ex6_tlb_excp_val_latch_scout, ex4_gate_miss_latch_scout,
      ex4_full_restart_latch_scout, ex4_itag_hit_restart_latch_scout, ex4_epn_hit_restart_latch_scout,
      ex4_setHold_latch_scout, ex5_tlbreq_val_latch_scout, ex5_tlbreq_nonspec_latch_scout,
      ex5_thdid_latch_scout, ex5_emq_latch_scout, ex5_tlbreq_ttype_latch_scout,
      ex5_perf_dtlb_latch_scout, derat_dcc_clr_hold_latch_scout,
      eratm_entry_state_0_eratm_entry_state_latch_scout,
      eratm_entry_state_1_eratm_entry_state_latch_scout,
      eratm_entry_state_2_eratm_entry_state_latch_scout,
      eratm_entry_state_3_eratm_entry_state_latch_scout,
      eratm_entry_itag_0_eratm_entry_itag_latch_scout,
      eratm_entry_itag_1_eratm_entry_itag_latch_scout,
      eratm_entry_itag_2_eratm_entry_itag_latch_scout,
      eratm_entry_itag_3_eratm_entry_itag_latch_scout, eratm_entry_tid_0_eratm_entry_tid_latch_scout,
      eratm_entry_tid_1_eratm_entry_tid_latch_scout, eratm_entry_tid_2_eratm_entry_tid_latch_scout,
      eratm_entry_tid_3_eratm_entry_tid_latch_scout, eratm_entry_epn_0_eratm_entry_epn_latch_scout,
      eratm_entry_epn_1_eratm_entry_epn_latch_scout, eratm_entry_epn_2_eratm_entry_epn_latch_scout,
      eratm_entry_epn_3_eratm_entry_epn_latch_scout, eratm_entry_nonspec_val_latch_scout,
      eratm_entry_mkill_latch_scout, eratm_hold_tid_latch_scout, mm_int_rpt_itag_latch_scout,
      mm_int_rpt_tlbmiss_latch_scout, mm_int_rpt_tlbinelig_latch_scout,
      mm_int_rpt_ptfault_latch_scout, mm_int_rpt_lratmiss_latch_scout,
      mm_int_rpt_tlb_multihit_latch_scout, mm_int_rpt_tlb_par_err_latch_scout,
      mm_int_rpt_lru_par_err_latch_scout, eratm_entry_tlbmiss_latch_scout,
      eratm_entry_tlbinelig_latch_scout, eratm_entry_ptfault_latch_scout,
      eratm_entry_lratmiss_latch_scout, eratm_entry_tlb_multihit_latch_scout,
      eratm_entry_tlb_par_err_latch_scout, eratm_entry_lru_par_err_latch_scout
    )
    eratm_entry_state_q <= cat(
      eratm_entry_state_0_eratm_entry_state_latch_dout,
      eratm_entry_state_1_eratm_entry_state_latch_dout,
      eratm_entry_state_2_eratm_entry_state_latch_dout,
      eratm_entry_state_3_eratm_entry_state_latch_dout
    )
    eratm_entry_itag_q <= cat(
      eratm_entry_itag_0_eratm_entry_itag_latch_dout, eratm_entry_itag_1_eratm_entry_itag_latch_dout,
      eratm_entry_itag_2_eratm_entry_itag_latch_dout, eratm_entry_itag_3_eratm_entry_itag_latch_dout
    )
    eratm_entry_tid_q <= cat(
      eratm_entry_tid_0_eratm_entry_tid_latch_dout, eratm_entry_tid_1_eratm_entry_tid_latch_dout,
      eratm_entry_tid_2_eratm_entry_tid_latch_dout, eratm_entry_tid_3_eratm_entry_tid_latch_dout
    )
    eratm_entry_epn_q <= cat(
      eratm_entry_epn_0_eratm_entry_epn_latch_dout, eratm_entry_epn_1_eratm_entry_epn_latch_dout,
      eratm_entry_epn_2_eratm_entry_epn_latch_dout, eratm_entry_epn_3_eratm_entry_epn_latch_dout
    )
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
