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
# //*
# //* TITLE:
# //*
# //* NAME: iuq_ic_miss.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_ic_miss.v:42 (fixed configuration)
class IuqIcMiss < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_ic_miss"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_func_sl_thold_0_b
  input :pc_iu_sg_0
  input :force_t
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out
  input :iu_flush
  input :br_iu_redirect
  input :bp_ic_iu4_redirect
  output :ic_bp_iu3_ecc_err
  input :ics_icm_iu0_t0_ifar, width: 7
  input :ics_icm_iu0_inval
  input :ics_icm_iu0_inval_addr, width: 7
  input :ics_icm_iu2_flush
  output :icm_ics_hold_thread
  output :icm_ics_hold_iu0
  output :icm_ics_iu3_miss_match
  output :icm_ics_iu3_ecc_fp_cancel
  output :icm_ics_iu0_preload_val
  output :icm_ics_iu0_preload_ifar, width: 10
  output :icm_ics_prefetch_req
  output :icm_ics_prefetch_sm_idle
  output :icm_icd_lru_addr, width: 7
  output :icm_icd_dir_inval
  output :icm_icd_dir_val
  output :icm_icd_data_write
  output :icm_icd_reload_addr, width: 9
  output :icm_icd_reload_data, width: 144
  output :icm_icd_reload_way, width: 4
  output :icm_icd_load
  output :icm_icd_load_addr, width: 20
  output :icm_icd_load_2ucode
  output :icm_icd_load_2ucode_type
  output :icm_icd_dir_write
  output :icm_icd_dir_write_addr, width: 36
  output :icm_icd_dir_write_endian
  output :icm_icd_dir_write_way, width: 4
  output :icm_icd_lru_write
  output :icm_icd_lru_write_addr, width: 7
  output :icm_icd_lru_write_way, width: 4
  output :icm_icd_ecc_inval
  output :icm_icd_ecc_addr, width: 7
  output :icm_icd_ecc_way, width: 4
  output :icm_icd_iu3_ecc_fp_cancel
  output :icm_icd_any_reld_r2
  input :icd_icm_miss
  input :icd_icm_prefetch
  input :icd_icm_tid
  input :icd_icm_addr_real, width: 40
  input :icd_icm_addr_eff, width: 10
  input :icd_icm_wimge, width: 5
  input :icd_icm_userdef, width: 4
  input :icd_icm_2ucode
  input :icd_icm_2ucode_type
  input :icd_icm_iu2_inval
  input :icd_icm_any_iu2_valid
  input :icd_icm_row_lru, width: 3
  input :icd_icm_row_val, width: 4
  output :ic_perf_t0_event, width: 3
  input :cp_async_block
  output :iu_mm_lmq_empty
  output :iu_xu_icache_quiesce
  output :iu_pc_icache_quiesce
  input :an_ac_reld_data_vld
  input :an_ac_reld_core_tag, width: 5
  input :an_ac_reld_qw, width: 2
  input :an_ac_reld_data, width: 128
  input :an_ac_reld_ecc_err
  input :an_ac_reld_ecc_err_ue
  input :spr_ic_cls
  input :spr_ic_bp_config, width: 4
  output :iu_lq_request
  output :iu_lq_ctag, width: 2
  output :iu_lq_ra, width: 38
  output :iu_lq_wimge, width: 5
  output :iu_lq_userdef, width: 4
  input :event_bus_enable

  wire :select_lru_way_pt, width: 24
  wire :reld_r1_val_d, width: 2
  wire :spr_ic_cls_d
  wire :bp_config_d, width: 4
  wire :an_ac_reld_data_vld_d
  wire :an_ac_reld_core_tag_d, width: 5
  wire :an_ac_reld_qw_d, width: 2
  wire :reld_data_d, width: 128
  wire :an_ac_reld_ecc_err_d
  wire :an_ac_reld_ecc_err_ue_d
  wire :reld_r1_qw_d, width: 2
  wire :reld_r2_val_d, width: 2
  wire :reld_r2_qw_d, width: 2
  wire :r2_crit_qw_d
  wire :reld_r3_val_d, width: 2
  wire :r3_loaded_d
  wire :request_d
  wire :req_ctag_d, width: 2
  wire :req_ra_d, width: 38
  wire :req_wimge_d, width: 5
  wire :req_userdef_d, width: 4
  wire :iu3_miss_match_d
  wire :miss_tid_sm_d, width: 24
  wire :miss_count_d, width: 6
  wire :miss_addr_real_d, width: 80
  wire :miss_addr_eff_d, width: 20
  wire :miss_way_d, width: 8
  wire :miss_flush_occurred_d, width: 2
  wire :miss_flushed_d, width: 4
  wire :miss_inval_d, width: 4
  wire :miss_block_fp_d, width: 2
  wire :miss_ecc_err_d, width: 2
  wire :miss_ecc_err_ue_d, width: 2
  wire :miss_wrote_dir_d, width: 2
  wire :miss_need_hold_d, width: 2
  wire :miss_ci_d, width: 4
  wire :miss_endian_d, width: 2
  wire :miss_2ucode_d, width: 2
  wire :miss_2ucode_type_d, width: 2
  wire :lru_write_next_cycle_d, width: 2
  wire :lru_write_d, width: 2
  wire :miss_prefetch_perf_d
  wire :perf_event_d, width: 3
  wire :reld_r1_val_l2, width: 4
  wire :spr_ic_cls_l2
  wire :bp_config_l2, width: 4
  wire :an_ac_reld_data_vld_l2
  wire :an_ac_reld_core_tag_l2, width: 5
  wire :an_ac_reld_qw_l2, width: 2
  wire :reld_data_l2, width: 128
  wire :an_ac_reld_ecc_err_l2
  wire :an_ac_reld_ecc_err_ue_l2
  wire :reld_r1_qw_l2, width: 2
  wire :reld_r2_val_l2, width: 2
  wire :reld_r2_qw_l2, width: 2
  wire :r2_crit_qw_l2
  wire :reld_r3_val_l2, width: 2
  wire :r3_loaded_l2
  wire :request_l2
  wire :req_ctag_l2, width: 2
  wire :req_ra_l2, width: 38
  wire :req_wimge_l2, width: 5
  wire :req_userdef_l2, width: 4
  wire :iu3_miss_match_l2
  wire :miss_tid_sm_l2, width: 24
  wire :miss_count_l2, width: 6
  wire :miss_addr_real_l2, width: 80
  wire :miss_addr_eff_l2, width: 20
  wire :miss_way_l2, width: 8
  wire :miss_flush_occurred_l2, width: 2
  wire :miss_flushed_l2, width: 4
  wire :miss_inval_l2, width: 4
  wire :miss_block_fp_l2, width: 2
  wire :miss_ecc_err_l2, width: 2
  wire :miss_ecc_err_ue_l2, width: 2
  wire :miss_wrote_dir_l2, width: 2
  wire :miss_need_hold_l2, width: 2
  wire :miss_ci_l2, width: 4
  wire :miss_endian_l2, width: 2
  wire :miss_2ucode_l2, width: 2
  wire :miss_2ucode_type_l2, width: 2
  wire :lru_write_next_cycle_l2, width: 2
  wire :lru_write_l2, width: 2
  wire :miss_prefetch_perf_l2
  wire :perf_event_l2, width: 3
  wire :iu0_ifar, width: 14
  wire :default_reld_act_v, width: 2
  wire :default_reld_act
  wire :miss_or_default_act
  wire :reld_r2_act
  wire :miss_act, width: 2
  wire :reld_r0_vld
  wire :reld_r0_tag, width: 2
  wire :reld_r3_tid
  wire :iu_xu_icache_quiesce_int
  wire :iu2_flush, width: 4
  wire :new_miss, width: 4
  wire :last_data, width: 4
  wire :no_data, width: 2
  wire :set_flush_occurred, width: 2
  wire :flush_addr_outside_range, width: 2
  wire :set_flushed, width: 2
  wire :inval_equal, width: 2
  wire :set_invalidated, width: 2
  wire :reset_state, width: 4
  wire :sent_fp, width: 2
  wire :set_block_fp, width: 2
  wire :addr_equal, width: 2
  wire :addr_match_tag, width: 2
  wire :addr_match
  wire :miss_thread_has_idle
  wire :release_sm
  wire :release_sm_hold, width: 4
  wire :iu0_inval_match, width: 2
  wire :request_tag, width: 4
  wire :preload_r0_tag, width: 2
  wire :preload_r0_tid
  wire :preload_hold_iu0
  wire :r0_addr, width: 10
  wire :load_tag, width: 4
  wire :load_addr, width: 20
  wire :load_2ucode
  wire :load_2ucode_type
  wire :load_tag_no_block, width: 2
  wire :load_tid_no_block
  wire :r0_crit_qw, width: 2
  wire :r1_crit_qw, width: 2
  wire :lru_write_hit
  wire :hit_lru, width: 3
  wire :row_lru, width: 3
  wire :select_lru, width: 2
  wire :lru_addr, width: 7
  wire :lru_valid, width: 2
  wire :row_match, width: 2
  wire :row_match_way, width: 4
  wire :val_or_match, width: 4
  wire :next_lru_way, width: 4
  wire :next_way, width: 4
  wire :hold_tid, width: 4
  wire :hold_iu0
  wire :write_dir_inval, width: 4
  wire :write_dir_val, width: 4
  wire :data_write, width: 4
  wire :dir_write, width: 4
  wire :dir_write_no_block, width: 2
  wire :reload_addr, width: 36
  wire :reload_way, width: 4
  wire :reload_endian
  wire :reld_r1_endian
  wire :swap_endian_data, width: 128
  wire :branch_decode0, width: 4
  wire :branch_decode1, width: 4
  wire :branch_decode2, width: 4
  wire :branch_decode3, width: 4
  wire :instr_data, width: 144
  wire :lru_write, width: 2
  wire :lru_write_addr, width: 7
  wire :lru_write_way, width: 4
  wire :new_ecc_err, width: 2
  wire :new_ecc_err_ue, width: 2
  wire :ecc_err, width: 4
  wire :ecc_err_ue, width: 4
  wire :ecc_inval, width: 2
  wire :ecc_block_iu0, width: 2
  wire :ecc_fp
  wire :r3_addr, width: 7
  wire :r3_way, width: 4
  wire :active_l1_miss, width: 4
  wire :siv, width: 364
  wire :sov, width: 364
  wire :tidn32, width: 32
  wire :miss_unused
  wire :xhdl3_gen_reld_tag_0_index, width: 2
  wire :xhdl3_gen_reld_tag_1_index, width: 2
  wire :genblk5_miss_sm_loop_0_miss_sm_new_miss
  wire :genblk5_miss_sm_loop_0_miss_sm_miss_ci_l2
  wire :genblk5_miss_sm_loop_0_miss_sm_reld_r1_val_l2
  wire :genblk5_miss_sm_loop_0_miss_sm_ecc_err
  wire :genblk5_miss_sm_loop_0_miss_sm_ecc_err_ue
  wire :genblk5_miss_sm_loop_0_miss_sm_iu2_flush
  wire :genblk5_miss_sm_loop_0_miss_sm_miss_flushed_l2
  wire :genblk5_miss_sm_loop_0_miss_sm_miss_inval_l2
  wire :genblk5_miss_sm_loop_0_miss_sm_miss_tid_sm_l2, width: 6
  wire :genblk5_miss_sm_loop_0_miss_sm_last_data
  wire :genblk5_miss_sm_loop_0_miss_sm_miss_tid_sm_d, width: 6
  wire :genblk5_miss_sm_loop_0_miss_sm_reset_state
  wire :genblk5_miss_sm_loop_0_miss_sm_request_tag
  wire :genblk5_miss_sm_loop_0_miss_sm_write_dir_inval
  wire :genblk5_miss_sm_loop_0_miss_sm_write_dir_val
  wire :genblk5_miss_sm_loop_0_miss_sm_hold_tid
  wire :genblk5_miss_sm_loop_0_miss_sm_data_write
  wire :genblk5_miss_sm_loop_0_miss_sm_dir_write
  wire :genblk5_miss_sm_loop_0_miss_sm_load_tag
  wire :genblk5_miss_sm_loop_0_miss_sm_release_sm_hold
  wire :genblk5_miss_sm_loop_1_miss_sm_new_miss
  wire :genblk5_miss_sm_loop_1_miss_sm_miss_ci_l2
  wire :genblk5_miss_sm_loop_1_miss_sm_reld_r1_val_l2
  wire :genblk5_miss_sm_loop_1_miss_sm_ecc_err
  wire :genblk5_miss_sm_loop_1_miss_sm_ecc_err_ue
  wire :genblk5_miss_sm_loop_1_miss_sm_iu2_flush
  wire :genblk5_miss_sm_loop_1_miss_sm_miss_flushed_l2
  wire :genblk5_miss_sm_loop_1_miss_sm_miss_inval_l2
  wire :genblk5_miss_sm_loop_1_miss_sm_miss_tid_sm_l2, width: 6
  wire :genblk5_miss_sm_loop_1_miss_sm_last_data
  wire :genblk5_miss_sm_loop_1_miss_sm_miss_tid_sm_d, width: 6
  wire :genblk5_miss_sm_loop_1_miss_sm_reset_state
  wire :genblk5_miss_sm_loop_1_miss_sm_request_tag
  wire :genblk5_miss_sm_loop_1_miss_sm_write_dir_inval
  wire :genblk5_miss_sm_loop_1_miss_sm_write_dir_val
  wire :genblk5_miss_sm_loop_1_miss_sm_hold_tid
  wire :genblk5_miss_sm_loop_1_miss_sm_data_write
  wire :genblk5_miss_sm_loop_1_miss_sm_dir_write
  wire :genblk5_miss_sm_loop_1_miss_sm_load_tag
  wire :genblk5_miss_sm_loop_1_miss_sm_release_sm_hold
  wire :genblk5_miss_sm_loop_2_miss_sm_new_miss
  wire :genblk5_miss_sm_loop_2_miss_sm_miss_ci_l2
  wire :genblk5_miss_sm_loop_2_miss_sm_reld_r1_val_l2
  wire :genblk5_miss_sm_loop_2_miss_sm_ecc_err
  wire :genblk5_miss_sm_loop_2_miss_sm_ecc_err_ue
  wire :genblk5_miss_sm_loop_2_miss_sm_iu2_flush
  wire :genblk5_miss_sm_loop_2_miss_sm_miss_flushed_l2
  wire :genblk5_miss_sm_loop_2_miss_sm_miss_inval_l2
  wire :genblk5_miss_sm_loop_2_miss_sm_miss_tid_sm_l2, width: 6
  wire :genblk5_miss_sm_loop_2_miss_sm_last_data
  wire :genblk5_miss_sm_loop_2_miss_sm_miss_tid_sm_d, width: 6
  wire :genblk5_miss_sm_loop_2_miss_sm_reset_state
  wire :genblk5_miss_sm_loop_2_miss_sm_request_tag
  wire :genblk5_miss_sm_loop_2_miss_sm_write_dir_inval
  wire :genblk5_miss_sm_loop_2_miss_sm_write_dir_val
  wire :genblk5_miss_sm_loop_2_miss_sm_hold_tid
  wire :genblk5_miss_sm_loop_2_miss_sm_data_write
  wire :genblk5_miss_sm_loop_2_miss_sm_dir_write
  wire :genblk5_miss_sm_loop_2_miss_sm_load_tag
  wire :genblk5_miss_sm_loop_2_miss_sm_release_sm_hold
  wire :genblk5_miss_sm_loop_3_miss_sm_new_miss
  wire :genblk5_miss_sm_loop_3_miss_sm_miss_ci_l2
  wire :genblk5_miss_sm_loop_3_miss_sm_reld_r1_val_l2
  wire :genblk5_miss_sm_loop_3_miss_sm_ecc_err
  wire :genblk5_miss_sm_loop_3_miss_sm_ecc_err_ue
  wire :genblk5_miss_sm_loop_3_miss_sm_iu2_flush
  wire :genblk5_miss_sm_loop_3_miss_sm_miss_flushed_l2
  wire :genblk5_miss_sm_loop_3_miss_sm_miss_inval_l2
  wire :genblk5_miss_sm_loop_3_miss_sm_miss_tid_sm_l2, width: 6
  wire :genblk5_miss_sm_loop_3_miss_sm_last_data
  wire :genblk5_miss_sm_loop_3_miss_sm_miss_tid_sm_d, width: 6
  wire :genblk5_miss_sm_loop_3_miss_sm_reset_state
  wire :genblk5_miss_sm_loop_3_miss_sm_request_tag
  wire :genblk5_miss_sm_loop_3_miss_sm_write_dir_inval
  wire :genblk5_miss_sm_loop_3_miss_sm_write_dir_val
  wire :genblk5_miss_sm_loop_3_miss_sm_hold_tid
  wire :genblk5_miss_sm_loop_3_miss_sm_data_write
  wire :genblk5_miss_sm_loop_3_miss_sm_dir_write
  wire :genblk5_miss_sm_loop_3_miss_sm_load_tag
  wire :genblk5_miss_sm_loop_3_miss_sm_release_sm_hold
  wire :br_decode0_instruction, width: 32
  wire :br_decode0_instruction_next, width: 32
  wire :br_decode0_branch_decode, width: 4
  wire :br_decode0_bp_bc_en
  wire :br_decode0_bp_bclr_en
  wire :br_decode0_bp_bcctr_en
  wire :br_decode0_bp_sw_en
  wire :br_decode1_instruction, width: 32
  wire :br_decode1_instruction_next, width: 32
  wire :br_decode1_branch_decode, width: 4
  wire :br_decode1_bp_bc_en
  wire :br_decode1_bp_bclr_en
  wire :br_decode1_bp_bcctr_en
  wire :br_decode1_bp_sw_en
  wire :br_decode2_instruction, width: 32
  wire :br_decode2_instruction_next, width: 32
  wire :br_decode2_branch_decode, width: 4
  wire :br_decode2_bp_bc_en
  wire :br_decode2_bp_bclr_en
  wire :br_decode2_bp_bcctr_en
  wire :br_decode2_bp_sw_en
  wire :br_decode3_instruction, width: 32
  wire :br_decode3_branch_decode, width: 4
  wire :br_decode3_bp_bc_en
  wire :br_decode3_bp_bclr_en
  wire :br_decode3_bp_bcctr_en
  wire :br_decode3_bp_sw_en
  wire :spr_ic_cls_latch_scin
  wire :spr_ic_cls_latch_scout
  wire :bp_config_latch_scin, width: 4
  wire :bp_config_latch_scout, width: 4
  wire :an_ac_reld_data_vld_latch_scin
  wire :an_ac_reld_data_vld_latch_scout
  wire :an_ac_reld_core_tag_latch_scin, width: 5
  wire :an_ac_reld_core_tag_latch_scout, width: 5
  wire :an_ac_reld_qw_latch_scin, width: 2
  wire :an_ac_reld_qw_latch_scout, width: 2
  wire :reld_r1_val_latch_scin, width: 2
  wire :reld_r1_val_latch_scout, width: 2
  wire :reld_r1_val_latch_dout, width: 2
  wire :reld_r1_qw_latch_scin, width: 2
  wire :reld_r1_qw_latch_scout, width: 2
  wire :reld_data_latch_scin, width: 128
  wire :reld_data_latch_scout, width: 128
  wire :reld_r2_val_latch_scin, width: 2
  wire :reld_r2_val_latch_scout, width: 2
  wire :reld_r2_qw_latch_scin, width: 2
  wire :reld_r2_qw_latch_scout, width: 2
  wire :r2_crit_qw_latch_scin
  wire :r2_crit_qw_latch_scout
  wire :reld_r3_val_latch_scin, width: 2
  wire :reld_r3_val_latch_scout, width: 2
  wire :r3_loaded_latch_scin
  wire :r3_loaded_latch_scout
  wire :an_ac_reld_ecc_err_latch_scin
  wire :an_ac_reld_ecc_err_latch_scout
  wire :an_ac_reld_ecc_err_ue_latch_scin
  wire :an_ac_reld_ecc_err_ue_latch_scout
  wire :request_latch_scin
  wire :request_latch_scout
  wire :req_ctag_latch_scin, width: 2
  wire :req_ctag_latch_scout, width: 2
  wire :req_ra_latch_scin, width: 38
  wire :req_ra_latch_scout, width: 38
  wire :req_wimge_latch_scin, width: 5
  wire :req_wimge_latch_scout, width: 5
  wire :req_userdef_latch_scin, width: 4
  wire :req_userdef_latch_scout, width: 4
  wire :iu3_miss_match_latch_scin
  wire :iu3_miss_match_latch_scout
  wire :xhdl21_gen_sm_0_miss_tid_sm_latch_scin, width: 6
  wire :xhdl21_gen_sm_0_miss_tid_sm_latch_din, width: 6
  wire :xhdl21_gen_sm_0_miss_tid_sm_latch_scout, width: 6
  wire :xhdl21_gen_sm_0_miss_tid_sm_latch_dout, width: 6
  wire :xhdl21_gen_sm_0_miss_count_latch_scin, width: 3
  wire :xhdl21_gen_sm_0_miss_count_latch_din, width: 3
  wire :xhdl21_gen_sm_0_miss_count_latch_scout, width: 3
  wire :xhdl21_gen_sm_0_miss_count_latch_dout, width: 3
  wire :xhdl21_gen_sm_1_miss_tid_sm_latch_scin, width: 6
  wire :xhdl21_gen_sm_1_miss_tid_sm_latch_din, width: 6
  wire :xhdl21_gen_sm_1_miss_tid_sm_latch_scout, width: 6
  wire :xhdl21_gen_sm_1_miss_tid_sm_latch_dout, width: 6
  wire :xhdl21_gen_sm_1_miss_count_latch_scin, width: 3
  wire :xhdl21_gen_sm_1_miss_count_latch_din, width: 3
  wire :xhdl21_gen_sm_1_miss_count_latch_scout, width: 3
  wire :xhdl21_gen_sm_1_miss_count_latch_dout, width: 3
  wire :miss_flush_occurred_latch_scin, width: 2
  wire :miss_flush_occurred_latch_scout, width: 2
  wire :miss_flushed_latch_scin, width: 2
  wire :miss_flushed_latch_din, width: 2
  wire :miss_flushed_latch_scout, width: 2
  wire :miss_flushed_latch_dout, width: 2
  wire :miss_inval_latch_scin, width: 2
  wire :miss_inval_latch_din, width: 2
  wire :miss_inval_latch_scout, width: 2
  wire :miss_inval_latch_dout, width: 2
  wire :miss_block_fp_latch_scin, width: 2
  wire :miss_block_fp_latch_scout, width: 2
  wire :miss_ecc_err_latch_scin, width: 2
  wire :miss_ecc_err_latch_scout, width: 2
  wire :miss_ecc_err_ue_latch_scin, width: 2
  wire :miss_ecc_err_ue_latch_scout, width: 2
  wire :miss_wrote_dir_latch_scin, width: 2
  wire :miss_wrote_dir_latch_scout, width: 2
  wire :miss_need_hold_latch_scin, width: 2
  wire :miss_need_hold_latch_scout, width: 2
  wire :xhdl22_gen_0_miss_addr_real_latch_act
  wire :xhdl22_gen_0_miss_addr_real_latch_scin, width: 40
  wire :xhdl22_gen_0_miss_addr_real_latch_din, width: 40
  wire :xhdl22_gen_0_miss_addr_real_latch_scout, width: 40
  wire :xhdl22_gen_0_miss_addr_real_latch_dout, width: 40
  wire :xhdl22_gen_0_miss_addr_eff_latch_act
  wire :xhdl22_gen_0_miss_addr_eff_latch_scin, width: 10
  wire :xhdl22_gen_0_miss_addr_eff_latch_din, width: 10
  wire :xhdl22_gen_0_miss_addr_eff_latch_scout, width: 10
  wire :xhdl22_gen_0_miss_addr_eff_latch_dout, width: 10
  wire :xhdl22_gen_0_miss_ci_latch_act
  wire :xhdl22_gen_0_miss_ci_latch_scin
  wire :xhdl22_gen_0_miss_ci_latch_din
  wire :xhdl22_gen_0_miss_ci_latch_scout
  wire :xhdl22_gen_0_miss_ci_latch_dout
  wire :xhdl22_gen_0_miss_endian_latch_act
  wire :xhdl22_gen_0_miss_endian_latch_scin
  wire :xhdl22_gen_0_miss_endian_latch_din
  wire :xhdl22_gen_0_miss_endian_latch_scout
  wire :xhdl22_gen_0_miss_endian_latch_dout
  wire :xhdl22_gen_0_miss_2ucode_latch_act
  wire :xhdl22_gen_0_miss_2ucode_latch_scin
  wire :xhdl22_gen_0_miss_2ucode_latch_din
  wire :xhdl22_gen_0_miss_2ucode_latch_scout
  wire :xhdl22_gen_0_miss_2ucode_latch_dout
  wire :xhdl22_gen_0_miss_2ucode_type_latch_act
  wire :xhdl22_gen_0_miss_2ucode_type_latch_scin
  wire :xhdl22_gen_0_miss_2ucode_type_latch_din
  wire :xhdl22_gen_0_miss_2ucode_type_latch_scout
  wire :xhdl22_gen_0_miss_2ucode_type_latch_dout
  wire :xhdl22_gen_0_miss_way_latch_scin, width: 4
  wire :xhdl22_gen_0_miss_way_latch_din, width: 4
  wire :xhdl22_gen_0_miss_way_latch_scout, width: 4
  wire :xhdl22_gen_0_miss_way_latch_dout, width: 4
  wire :xhdl22_gen_1_miss_addr_real_latch_act
  wire :xhdl22_gen_1_miss_addr_real_latch_scin, width: 40
  wire :xhdl22_gen_1_miss_addr_real_latch_din, width: 40
  wire :xhdl22_gen_1_miss_addr_real_latch_scout, width: 40
  wire :xhdl22_gen_1_miss_addr_real_latch_dout, width: 40
  wire :xhdl22_gen_1_miss_addr_eff_latch_act
  wire :xhdl22_gen_1_miss_addr_eff_latch_scin, width: 10
  wire :xhdl22_gen_1_miss_addr_eff_latch_din, width: 10
  wire :xhdl22_gen_1_miss_addr_eff_latch_scout, width: 10
  wire :xhdl22_gen_1_miss_addr_eff_latch_dout, width: 10
  wire :xhdl22_gen_1_miss_ci_latch_act
  wire :xhdl22_gen_1_miss_ci_latch_scin
  wire :xhdl22_gen_1_miss_ci_latch_din
  wire :xhdl22_gen_1_miss_ci_latch_scout
  wire :xhdl22_gen_1_miss_ci_latch_dout
  wire :xhdl22_gen_1_miss_endian_latch_act
  wire :xhdl22_gen_1_miss_endian_latch_scin
  wire :xhdl22_gen_1_miss_endian_latch_din
  wire :xhdl22_gen_1_miss_endian_latch_scout
  wire :xhdl22_gen_1_miss_endian_latch_dout
  wire :xhdl22_gen_1_miss_2ucode_latch_act
  wire :xhdl22_gen_1_miss_2ucode_latch_scin
  wire :xhdl22_gen_1_miss_2ucode_latch_din
  wire :xhdl22_gen_1_miss_2ucode_latch_scout
  wire :xhdl22_gen_1_miss_2ucode_latch_dout
  wire :xhdl22_gen_1_miss_2ucode_type_latch_act
  wire :xhdl22_gen_1_miss_2ucode_type_latch_scin
  wire :xhdl22_gen_1_miss_2ucode_type_latch_din
  wire :xhdl22_gen_1_miss_2ucode_type_latch_scout
  wire :xhdl22_gen_1_miss_2ucode_type_latch_dout
  wire :xhdl22_gen_1_miss_way_latch_scin, width: 4
  wire :xhdl22_gen_1_miss_way_latch_din, width: 4
  wire :xhdl22_gen_1_miss_way_latch_scout, width: 4
  wire :xhdl22_gen_1_miss_way_latch_dout, width: 4
  wire :lru_write_next_cycle_latch_scin, width: 2
  wire :lru_write_next_cycle_latch_scout, width: 2
  wire :lru_write_latch_scin, width: 2
  wire :lru_write_latch_scout, width: 2
  wire :xhdl23_t_0_perf_event_latch_scin, width: 3
  wire :xhdl23_t_0_perf_event_latch_scout, width: 3
  wire :xhdl23_t_0_perf_event_latch_dout, width: 3
  wire :miss_prefetch_perf_latch_scin
  wire :miss_prefetch_perf_latch_scout
  wire :new_miss_2_2
  wire :new_miss_3_3
  wire :last_data_2_2
  wire :last_data_3_3
  wire :ecc_err_3_2, width: 2
  wire :ecc_err_ue_3_2, width: 2
  wire :miss_flushed_d_2_2
  wire :miss_flushed_d_3_3
  wire :miss_inval_d_2_2
  wire :miss_inval_d_3_3
  wire :miss_ci_d_2_2
  wire :miss_ci_d_3_3
  wire :default_reld_act_v_0_0
  wire :default_reld_act_v_1_1
  wire :reld_r0_tag_0_0
  wire :reld_r0_tag_1_1
  wire :miss_count_d_2_0, width: 3
  wire :miss_count_d_5_3, width: 3
  wire :no_data_0_0
  wire :no_data_1_1
  wire :miss_act_0_0
  wire :miss_act_1_1
  wire :miss_endian_d_0_0
  wire :miss_endian_d_1_1
  wire :set_flush_occurred_0_0
  wire :set_flush_occurred_1_1
  wire :miss_flush_occurred_d_0_0
  wire :miss_flush_occurred_d_1_1
  wire :flush_addr_outside_range_0_0
  wire :flush_addr_outside_range_1_1
  wire :set_flushed_0_0
  wire :set_flushed_1_1
  wire :set_invalidated_0_0
  wire :set_invalidated_1_1
  wire :sent_fp_0_0
  wire :sent_fp_1_1
  wire :set_block_fp_0_0
  wire :set_block_fp_1_1
  wire :miss_block_fp_d_0_0
  wire :miss_block_fp_d_1_1
  wire :miss_ecc_err_d_0_0
  wire :miss_ecc_err_d_1_1
  wire :miss_ecc_err_ue_d_0_0
  wire :miss_ecc_err_ue_d_1_1
  wire :addr_equal_0_0
  wire :addr_equal_1_1
  wire :addr_match_tag_0_0
  wire :addr_match_tag_1_1
  wire :iu0_inval_match_0_0
  wire :iu0_inval_match_1_1
  wire :miss_wrote_dir_d_0_0
  wire :miss_wrote_dir_d_1_1
  wire :miss_need_hold_d_0_0
  wire :miss_need_hold_d_1_1
  wire :req_ctag_d_0_0
  wire :r0_crit_qw_0_0
  wire :r0_crit_qw_1_1
  wire :r1_crit_qw_0_0
  wire :r1_crit_qw_1_1
  wire :select_lru_0_0
  wire :select_lru_1_1
  wire :lru_valid_0_0
  wire :lru_valid_1_1
  wire :row_match_0_0
  wire :row_match_1_1
  wire :select_lru_way_pt_0_0
  wire :select_lru_way_pt_1_1
  wire :select_lru_way_pt_2_2
  wire :select_lru_way_pt_3_3
  wire :select_lru_way_pt_4_4
  wire :select_lru_way_pt_5_5
  wire :select_lru_way_pt_6_6
  wire :select_lru_way_pt_7_7
  wire :select_lru_way_pt_8_8
  wire :select_lru_way_pt_9_9
  wire :select_lru_way_pt_10_10
  wire :select_lru_way_pt_11_11
  wire :select_lru_way_pt_12_12
  wire :select_lru_way_pt_13_13
  wire :select_lru_way_pt_14_14
  wire :select_lru_way_pt_15_15
  wire :select_lru_way_pt_16_16
  wire :select_lru_way_pt_17_17
  wire :select_lru_way_pt_18_18
  wire :select_lru_way_pt_19_19
  wire :select_lru_way_pt_20_20
  wire :select_lru_way_pt_21_21
  wire :select_lru_way_pt_22_22
  wire :select_lru_way_pt_23_23
  wire :next_lru_way_0_0
  wire :next_lru_way_1_1
  wire :next_lru_way_2_2
  wire :next_lru_way_3_3
  wire :miss_way_d_3_0, width: 4
  wire :miss_way_d_7_4, width: 4
  wire :lru_write_next_cycle_d_0_0
  wire :lru_write_next_cycle_d_1_1
  wire :lru_write_0_0
  wire :lru_write_1_1
  wire :ecc_inval_0_0
  wire :ecc_inval_1_1
  wire :ecc_block_iu0_0_0
  wire :ecc_block_iu0_1_1
  wire :active_l1_miss_0_0
  wire :active_l1_miss_1_1
  wire :active_l1_miss_2_2
  wire :active_l1_miss_3_3
  wire :perf_event_d_0_0
  wire :perf_event_d_1_1
  wire :perf_event_d_2_2

  instance :genblk5_miss_sm_loop_0_miss_sm, IuqIcMissTable
  port :genblk5_miss_sm_loop_0_miss_sm_new_miss => [:genblk5_miss_sm_loop_0_miss_sm, :new_miss]
  port :genblk5_miss_sm_loop_0_miss_sm_miss_ci_l2 => [:genblk5_miss_sm_loop_0_miss_sm, :miss_ci_l2]
  port :genblk5_miss_sm_loop_0_miss_sm_reld_r1_val_l2 => [:genblk5_miss_sm_loop_0_miss_sm, :reld_r1_val_l2]
  port :r2_crit_qw_l2 => [:genblk5_miss_sm_loop_0_miss_sm, :r2_crit_qw_l2]
  port :genblk5_miss_sm_loop_0_miss_sm_ecc_err => [:genblk5_miss_sm_loop_0_miss_sm, :ecc_err]
  port :genblk5_miss_sm_loop_0_miss_sm_ecc_err_ue => [:genblk5_miss_sm_loop_0_miss_sm, :ecc_err_ue]
  port :addr_match => [:genblk5_miss_sm_loop_0_miss_sm, :addr_match]
  port :genblk5_miss_sm_loop_0_miss_sm_iu2_flush => [:genblk5_miss_sm_loop_0_miss_sm, :iu2_flush]
  port :release_sm => [:genblk5_miss_sm_loop_0_miss_sm, :release_sm]
  port :genblk5_miss_sm_loop_0_miss_sm_miss_flushed_l2 => [:genblk5_miss_sm_loop_0_miss_sm, :miss_flushed_l2]
  port :genblk5_miss_sm_loop_0_miss_sm_miss_inval_l2 => [:genblk5_miss_sm_loop_0_miss_sm, :miss_inval_l2]
  port :genblk5_miss_sm_loop_0_miss_sm_miss_tid_sm_l2 => [:genblk5_miss_sm_loop_0_miss_sm, :miss_tid_sm_l2]
  port :genblk5_miss_sm_loop_0_miss_sm_last_data => [:genblk5_miss_sm_loop_0_miss_sm, :last_data]
  port [:genblk5_miss_sm_loop_0_miss_sm, :miss_tid_sm_d] => :genblk5_miss_sm_loop_0_miss_sm_miss_tid_sm_d
  port [:genblk5_miss_sm_loop_0_miss_sm, :reset_state] => :genblk5_miss_sm_loop_0_miss_sm_reset_state
  port [:genblk5_miss_sm_loop_0_miss_sm, :request_tag] => :genblk5_miss_sm_loop_0_miss_sm_request_tag
  port [:genblk5_miss_sm_loop_0_miss_sm, :write_dir_inval] => :genblk5_miss_sm_loop_0_miss_sm_write_dir_inval
  port [:genblk5_miss_sm_loop_0_miss_sm, :write_dir_val] => :genblk5_miss_sm_loop_0_miss_sm_write_dir_val
  port [:genblk5_miss_sm_loop_0_miss_sm, :hold_tid] => :genblk5_miss_sm_loop_0_miss_sm_hold_tid
  port [:genblk5_miss_sm_loop_0_miss_sm, :data_write] => :genblk5_miss_sm_loop_0_miss_sm_data_write
  port [:genblk5_miss_sm_loop_0_miss_sm, :dir_write] => :genblk5_miss_sm_loop_0_miss_sm_dir_write
  port [:genblk5_miss_sm_loop_0_miss_sm, :load_tag] => :genblk5_miss_sm_loop_0_miss_sm_load_tag
  port [:genblk5_miss_sm_loop_0_miss_sm, :release_sm_hold] => :genblk5_miss_sm_loop_0_miss_sm_release_sm_hold

  instance :genblk5_miss_sm_loop_1_miss_sm, IuqIcMissTable
  port :genblk5_miss_sm_loop_1_miss_sm_new_miss => [:genblk5_miss_sm_loop_1_miss_sm, :new_miss]
  port :genblk5_miss_sm_loop_1_miss_sm_miss_ci_l2 => [:genblk5_miss_sm_loop_1_miss_sm, :miss_ci_l2]
  port :genblk5_miss_sm_loop_1_miss_sm_reld_r1_val_l2 => [:genblk5_miss_sm_loop_1_miss_sm, :reld_r1_val_l2]
  port :r2_crit_qw_l2 => [:genblk5_miss_sm_loop_1_miss_sm, :r2_crit_qw_l2]
  port :genblk5_miss_sm_loop_1_miss_sm_ecc_err => [:genblk5_miss_sm_loop_1_miss_sm, :ecc_err]
  port :genblk5_miss_sm_loop_1_miss_sm_ecc_err_ue => [:genblk5_miss_sm_loop_1_miss_sm, :ecc_err_ue]
  port :addr_match => [:genblk5_miss_sm_loop_1_miss_sm, :addr_match]
  port :genblk5_miss_sm_loop_1_miss_sm_iu2_flush => [:genblk5_miss_sm_loop_1_miss_sm, :iu2_flush]
  port :release_sm => [:genblk5_miss_sm_loop_1_miss_sm, :release_sm]
  port :genblk5_miss_sm_loop_1_miss_sm_miss_flushed_l2 => [:genblk5_miss_sm_loop_1_miss_sm, :miss_flushed_l2]
  port :genblk5_miss_sm_loop_1_miss_sm_miss_inval_l2 => [:genblk5_miss_sm_loop_1_miss_sm, :miss_inval_l2]
  port :genblk5_miss_sm_loop_1_miss_sm_miss_tid_sm_l2 => [:genblk5_miss_sm_loop_1_miss_sm, :miss_tid_sm_l2]
  port :genblk5_miss_sm_loop_1_miss_sm_last_data => [:genblk5_miss_sm_loop_1_miss_sm, :last_data]
  port [:genblk5_miss_sm_loop_1_miss_sm, :miss_tid_sm_d] => :genblk5_miss_sm_loop_1_miss_sm_miss_tid_sm_d
  port [:genblk5_miss_sm_loop_1_miss_sm, :reset_state] => :genblk5_miss_sm_loop_1_miss_sm_reset_state
  port [:genblk5_miss_sm_loop_1_miss_sm, :request_tag] => :genblk5_miss_sm_loop_1_miss_sm_request_tag
  port [:genblk5_miss_sm_loop_1_miss_sm, :write_dir_inval] => :genblk5_miss_sm_loop_1_miss_sm_write_dir_inval
  port [:genblk5_miss_sm_loop_1_miss_sm, :write_dir_val] => :genblk5_miss_sm_loop_1_miss_sm_write_dir_val
  port [:genblk5_miss_sm_loop_1_miss_sm, :hold_tid] => :genblk5_miss_sm_loop_1_miss_sm_hold_tid
  port [:genblk5_miss_sm_loop_1_miss_sm, :data_write] => :genblk5_miss_sm_loop_1_miss_sm_data_write
  port [:genblk5_miss_sm_loop_1_miss_sm, :dir_write] => :genblk5_miss_sm_loop_1_miss_sm_dir_write
  port [:genblk5_miss_sm_loop_1_miss_sm, :load_tag] => :genblk5_miss_sm_loop_1_miss_sm_load_tag
  port [:genblk5_miss_sm_loop_1_miss_sm, :release_sm_hold] => :genblk5_miss_sm_loop_1_miss_sm_release_sm_hold

  instance :genblk5_miss_sm_loop_2_miss_sm, IuqIcMissTable
  port :genblk5_miss_sm_loop_2_miss_sm_new_miss => [:genblk5_miss_sm_loop_2_miss_sm, :new_miss]
  port :genblk5_miss_sm_loop_2_miss_sm_miss_ci_l2 => [:genblk5_miss_sm_loop_2_miss_sm, :miss_ci_l2]
  port :genblk5_miss_sm_loop_2_miss_sm_reld_r1_val_l2 => [:genblk5_miss_sm_loop_2_miss_sm, :reld_r1_val_l2]
  port :r2_crit_qw_l2 => [:genblk5_miss_sm_loop_2_miss_sm, :r2_crit_qw_l2]
  port :genblk5_miss_sm_loop_2_miss_sm_ecc_err => [:genblk5_miss_sm_loop_2_miss_sm, :ecc_err]
  port :genblk5_miss_sm_loop_2_miss_sm_ecc_err_ue => [:genblk5_miss_sm_loop_2_miss_sm, :ecc_err_ue]
  port :addr_match => [:genblk5_miss_sm_loop_2_miss_sm, :addr_match]
  port :genblk5_miss_sm_loop_2_miss_sm_iu2_flush => [:genblk5_miss_sm_loop_2_miss_sm, :iu2_flush]
  port :release_sm => [:genblk5_miss_sm_loop_2_miss_sm, :release_sm]
  port :genblk5_miss_sm_loop_2_miss_sm_miss_flushed_l2 => [:genblk5_miss_sm_loop_2_miss_sm, :miss_flushed_l2]
  port :genblk5_miss_sm_loop_2_miss_sm_miss_inval_l2 => [:genblk5_miss_sm_loop_2_miss_sm, :miss_inval_l2]
  port :genblk5_miss_sm_loop_2_miss_sm_miss_tid_sm_l2 => [:genblk5_miss_sm_loop_2_miss_sm, :miss_tid_sm_l2]
  port :genblk5_miss_sm_loop_2_miss_sm_last_data => [:genblk5_miss_sm_loop_2_miss_sm, :last_data]
  port [:genblk5_miss_sm_loop_2_miss_sm, :miss_tid_sm_d] => :genblk5_miss_sm_loop_2_miss_sm_miss_tid_sm_d
  port [:genblk5_miss_sm_loop_2_miss_sm, :reset_state] => :genblk5_miss_sm_loop_2_miss_sm_reset_state
  port [:genblk5_miss_sm_loop_2_miss_sm, :request_tag] => :genblk5_miss_sm_loop_2_miss_sm_request_tag
  port [:genblk5_miss_sm_loop_2_miss_sm, :write_dir_inval] => :genblk5_miss_sm_loop_2_miss_sm_write_dir_inval
  port [:genblk5_miss_sm_loop_2_miss_sm, :write_dir_val] => :genblk5_miss_sm_loop_2_miss_sm_write_dir_val
  port [:genblk5_miss_sm_loop_2_miss_sm, :hold_tid] => :genblk5_miss_sm_loop_2_miss_sm_hold_tid
  port [:genblk5_miss_sm_loop_2_miss_sm, :data_write] => :genblk5_miss_sm_loop_2_miss_sm_data_write
  port [:genblk5_miss_sm_loop_2_miss_sm, :dir_write] => :genblk5_miss_sm_loop_2_miss_sm_dir_write
  port [:genblk5_miss_sm_loop_2_miss_sm, :load_tag] => :genblk5_miss_sm_loop_2_miss_sm_load_tag
  port [:genblk5_miss_sm_loop_2_miss_sm, :release_sm_hold] => :genblk5_miss_sm_loop_2_miss_sm_release_sm_hold

  instance :genblk5_miss_sm_loop_3_miss_sm, IuqIcMissTable
  port :genblk5_miss_sm_loop_3_miss_sm_new_miss => [:genblk5_miss_sm_loop_3_miss_sm, :new_miss]
  port :genblk5_miss_sm_loop_3_miss_sm_miss_ci_l2 => [:genblk5_miss_sm_loop_3_miss_sm, :miss_ci_l2]
  port :genblk5_miss_sm_loop_3_miss_sm_reld_r1_val_l2 => [:genblk5_miss_sm_loop_3_miss_sm, :reld_r1_val_l2]
  port :r2_crit_qw_l2 => [:genblk5_miss_sm_loop_3_miss_sm, :r2_crit_qw_l2]
  port :genblk5_miss_sm_loop_3_miss_sm_ecc_err => [:genblk5_miss_sm_loop_3_miss_sm, :ecc_err]
  port :genblk5_miss_sm_loop_3_miss_sm_ecc_err_ue => [:genblk5_miss_sm_loop_3_miss_sm, :ecc_err_ue]
  port :addr_match => [:genblk5_miss_sm_loop_3_miss_sm, :addr_match]
  port :genblk5_miss_sm_loop_3_miss_sm_iu2_flush => [:genblk5_miss_sm_loop_3_miss_sm, :iu2_flush]
  port :release_sm => [:genblk5_miss_sm_loop_3_miss_sm, :release_sm]
  port :genblk5_miss_sm_loop_3_miss_sm_miss_flushed_l2 => [:genblk5_miss_sm_loop_3_miss_sm, :miss_flushed_l2]
  port :genblk5_miss_sm_loop_3_miss_sm_miss_inval_l2 => [:genblk5_miss_sm_loop_3_miss_sm, :miss_inval_l2]
  port :genblk5_miss_sm_loop_3_miss_sm_miss_tid_sm_l2 => [:genblk5_miss_sm_loop_3_miss_sm, :miss_tid_sm_l2]
  port :genblk5_miss_sm_loop_3_miss_sm_last_data => [:genblk5_miss_sm_loop_3_miss_sm, :last_data]
  port [:genblk5_miss_sm_loop_3_miss_sm, :miss_tid_sm_d] => :genblk5_miss_sm_loop_3_miss_sm_miss_tid_sm_d
  port [:genblk5_miss_sm_loop_3_miss_sm, :reset_state] => :genblk5_miss_sm_loop_3_miss_sm_reset_state
  port [:genblk5_miss_sm_loop_3_miss_sm, :request_tag] => :genblk5_miss_sm_loop_3_miss_sm_request_tag
  port [:genblk5_miss_sm_loop_3_miss_sm, :write_dir_inval] => :genblk5_miss_sm_loop_3_miss_sm_write_dir_inval
  port [:genblk5_miss_sm_loop_3_miss_sm, :write_dir_val] => :genblk5_miss_sm_loop_3_miss_sm_write_dir_val
  port [:genblk5_miss_sm_loop_3_miss_sm, :hold_tid] => :genblk5_miss_sm_loop_3_miss_sm_hold_tid
  port [:genblk5_miss_sm_loop_3_miss_sm, :data_write] => :genblk5_miss_sm_loop_3_miss_sm_data_write
  port [:genblk5_miss_sm_loop_3_miss_sm, :dir_write] => :genblk5_miss_sm_loop_3_miss_sm_dir_write
  port [:genblk5_miss_sm_loop_3_miss_sm, :load_tag] => :genblk5_miss_sm_loop_3_miss_sm_load_tag
  port [:genblk5_miss_sm_loop_3_miss_sm, :release_sm_hold] => :genblk5_miss_sm_loop_3_miss_sm_release_sm_hold

  instance :br_decode0, IuqBd
  port :br_decode0_instruction => [:br_decode0, :instruction]
  port :br_decode0_instruction_next => [:br_decode0, :instruction_next]
  port [:br_decode0, :branch_decode] => :br_decode0_branch_decode
  port :br_decode0_bp_bc_en => [:br_decode0, :bp_bc_en]
  port :br_decode0_bp_bclr_en => [:br_decode0, :bp_bclr_en]
  port :br_decode0_bp_bcctr_en => [:br_decode0, :bp_bcctr_en]
  port :br_decode0_bp_sw_en => [:br_decode0, :bp_sw_en]

  instance :br_decode1, IuqBd
  port :br_decode1_instruction => [:br_decode1, :instruction]
  port :br_decode1_instruction_next => [:br_decode1, :instruction_next]
  port [:br_decode1, :branch_decode] => :br_decode1_branch_decode
  port :br_decode1_bp_bc_en => [:br_decode1, :bp_bc_en]
  port :br_decode1_bp_bclr_en => [:br_decode1, :bp_bclr_en]
  port :br_decode1_bp_bcctr_en => [:br_decode1, :bp_bcctr_en]
  port :br_decode1_bp_sw_en => [:br_decode1, :bp_sw_en]

  instance :br_decode2, IuqBd
  port :br_decode2_instruction => [:br_decode2, :instruction]
  port :br_decode2_instruction_next => [:br_decode2, :instruction_next]
  port [:br_decode2, :branch_decode] => :br_decode2_branch_decode
  port :br_decode2_bp_bc_en => [:br_decode2, :bp_bc_en]
  port :br_decode2_bp_bclr_en => [:br_decode2, :bp_bclr_en]
  port :br_decode2_bp_bcctr_en => [:br_decode2, :bp_bcctr_en]
  port :br_decode2_bp_sw_en => [:br_decode2, :bp_sw_en]

  instance :br_decode3, IuqBd
  port :br_decode3_instruction => [:br_decode3, :instruction]
  port :tidn32 => [:br_decode3, :instruction_next]
  port [:br_decode3, :branch_decode] => :br_decode3_branch_decode
  port :br_decode3_bp_bc_en => [:br_decode3, :bp_bc_en]
  port :br_decode3_bp_bclr_en => [:br_decode3, :bp_bclr_en]
  port :br_decode3_bp_bcctr_en => [:br_decode3, :bp_bcctr_en]
  port :br_decode3_bp_sw_en => [:br_decode3, :bp_sw_en]

  instance :spr_ic_cls_latch, TriRlmlatchP
  port :vdd => [:spr_ic_cls_latch, :vd]
  port :gnd => [:spr_ic_cls_latch, :gd]
  port :clk => [:spr_ic_cls_latch, :clk]
  port :rst => [:spr_ic_cls_latch, :rst]
  port :default_reld_act => [:spr_ic_cls_latch, :act]
  port :force_t => [:spr_ic_cls_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:spr_ic_cls_latch, :thold_b]
  port :d_mode => [:spr_ic_cls_latch, :d_mode]
  port :pc_iu_sg_0 => [:spr_ic_cls_latch, :sg]
  port :delay_lclkr => [:spr_ic_cls_latch, :delay_lclkr]
  port :mpw1_b => [:spr_ic_cls_latch, :mpw1_b]
  port :mpw2_b => [:spr_ic_cls_latch, :mpw2_b]
  port :spr_ic_cls_latch_scin => [:spr_ic_cls_latch, :scin]
  port :spr_ic_cls_d => [:spr_ic_cls_latch, :din]
  port [:spr_ic_cls_latch, :scout] => :spr_ic_cls_latch_scout
  port [:spr_ic_cls_latch, :dout] => :spr_ic_cls_l2

  instance :bp_config_latch, TriRlmregP14
  port :vdd => [:bp_config_latch, :vd]
  port :gnd => [:bp_config_latch, :gd]
  port :clk => [:bp_config_latch, :clk]
  port :rst => [:bp_config_latch, :rst]
  port :default_reld_act => [:bp_config_latch, :act]
  port :force_t => [:bp_config_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:bp_config_latch, :thold_b]
  port :d_mode => [:bp_config_latch, :d_mode]
  port :pc_iu_sg_0 => [:bp_config_latch, :sg]
  port :delay_lclkr => [:bp_config_latch, :delay_lclkr]
  port :mpw1_b => [:bp_config_latch, :mpw1_b]
  port :mpw2_b => [:bp_config_latch, :mpw2_b]
  port :bp_config_latch_scin => [:bp_config_latch, :scin]
  port :bp_config_d => [:bp_config_latch, :din]
  port [:bp_config_latch, :scout] => :bp_config_latch_scout
  port [:bp_config_latch, :dout] => :bp_config_l2

  instance :an_ac_reld_data_vld_latch, TriRlmlatchP
  port :vdd => [:an_ac_reld_data_vld_latch, :vd]
  port :gnd => [:an_ac_reld_data_vld_latch, :gd]
  port :clk => [:an_ac_reld_data_vld_latch, :clk]
  port :rst => [:an_ac_reld_data_vld_latch, :rst]
  port :default_reld_act => [:an_ac_reld_data_vld_latch, :act]
  port :force_t => [:an_ac_reld_data_vld_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:an_ac_reld_data_vld_latch, :thold_b]
  port :d_mode => [:an_ac_reld_data_vld_latch, :d_mode]
  port :pc_iu_sg_0 => [:an_ac_reld_data_vld_latch, :sg]
  port :delay_lclkr => [:an_ac_reld_data_vld_latch, :delay_lclkr]
  port :mpw1_b => [:an_ac_reld_data_vld_latch, :mpw1_b]
  port :mpw2_b => [:an_ac_reld_data_vld_latch, :mpw2_b]
  port :an_ac_reld_data_vld_latch_scin => [:an_ac_reld_data_vld_latch, :scin]
  port :an_ac_reld_data_vld_d => [:an_ac_reld_data_vld_latch, :din]
  port [:an_ac_reld_data_vld_latch, :scout] => :an_ac_reld_data_vld_latch_scout
  port [:an_ac_reld_data_vld_latch, :dout] => :an_ac_reld_data_vld_l2

  instance :an_ac_reld_core_tag_latch, TriRlmregP19
  port :vdd => [:an_ac_reld_core_tag_latch, :vd]
  port :gnd => [:an_ac_reld_core_tag_latch, :gd]
  port :clk => [:an_ac_reld_core_tag_latch, :clk]
  port :rst => [:an_ac_reld_core_tag_latch, :rst]
  port :default_reld_act => [:an_ac_reld_core_tag_latch, :act]
  port :force_t => [:an_ac_reld_core_tag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:an_ac_reld_core_tag_latch, :thold_b]
  port :d_mode => [:an_ac_reld_core_tag_latch, :d_mode]
  port :pc_iu_sg_0 => [:an_ac_reld_core_tag_latch, :sg]
  port :delay_lclkr => [:an_ac_reld_core_tag_latch, :delay_lclkr]
  port :mpw1_b => [:an_ac_reld_core_tag_latch, :mpw1_b]
  port :mpw2_b => [:an_ac_reld_core_tag_latch, :mpw2_b]
  port :an_ac_reld_core_tag_latch_scin => [:an_ac_reld_core_tag_latch, :scin]
  port :an_ac_reld_core_tag_d => [:an_ac_reld_core_tag_latch, :din]
  port [:an_ac_reld_core_tag_latch, :scout] => :an_ac_reld_core_tag_latch_scout
  port [:an_ac_reld_core_tag_latch, :dout] => :an_ac_reld_core_tag_l2

  instance :an_ac_reld_qw_latch, TriRlmregP13
  port :vdd => [:an_ac_reld_qw_latch, :vd]
  port :gnd => [:an_ac_reld_qw_latch, :gd]
  port :clk => [:an_ac_reld_qw_latch, :clk]
  port :rst => [:an_ac_reld_qw_latch, :rst]
  port :default_reld_act => [:an_ac_reld_qw_latch, :act]
  port :force_t => [:an_ac_reld_qw_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:an_ac_reld_qw_latch, :thold_b]
  port :d_mode => [:an_ac_reld_qw_latch, :d_mode]
  port :pc_iu_sg_0 => [:an_ac_reld_qw_latch, :sg]
  port :delay_lclkr => [:an_ac_reld_qw_latch, :delay_lclkr]
  port :mpw1_b => [:an_ac_reld_qw_latch, :mpw1_b]
  port :mpw2_b => [:an_ac_reld_qw_latch, :mpw2_b]
  port :an_ac_reld_qw_latch_scin => [:an_ac_reld_qw_latch, :scin]
  port :an_ac_reld_qw_d => [:an_ac_reld_qw_latch, :din]
  port [:an_ac_reld_qw_latch, :scout] => :an_ac_reld_qw_latch_scout
  port [:an_ac_reld_qw_latch, :dout] => :an_ac_reld_qw_l2

  instance :reld_r1_val_latch, TriRlmregP13
  port :vdd => [:reld_r1_val_latch, :vd]
  port :gnd => [:reld_r1_val_latch, :gd]
  port :clk => [:reld_r1_val_latch, :clk]
  port :rst => [:reld_r1_val_latch, :rst]
  port :default_reld_act => [:reld_r1_val_latch, :act]
  port :force_t => [:reld_r1_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:reld_r1_val_latch, :thold_b]
  port :d_mode => [:reld_r1_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:reld_r1_val_latch, :sg]
  port :delay_lclkr => [:reld_r1_val_latch, :delay_lclkr]
  port :mpw1_b => [:reld_r1_val_latch, :mpw1_b]
  port :mpw2_b => [:reld_r1_val_latch, :mpw2_b]
  port :reld_r1_val_latch_scin => [:reld_r1_val_latch, :scin]
  port :reld_r1_val_d => [:reld_r1_val_latch, :din]
  port [:reld_r1_val_latch, :scout] => :reld_r1_val_latch_scout
  port [:reld_r1_val_latch, :dout] => :reld_r1_val_latch_dout

  instance :reld_r1_qw_latch, TriRlmregP13
  port :vdd => [:reld_r1_qw_latch, :vd]
  port :gnd => [:reld_r1_qw_latch, :gd]
  port :clk => [:reld_r1_qw_latch, :clk]
  port :rst => [:reld_r1_qw_latch, :rst]
  port :default_reld_act => [:reld_r1_qw_latch, :act]
  port :force_t => [:reld_r1_qw_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:reld_r1_qw_latch, :thold_b]
  port :d_mode => [:reld_r1_qw_latch, :d_mode]
  port :pc_iu_sg_0 => [:reld_r1_qw_latch, :sg]
  port :delay_lclkr => [:reld_r1_qw_latch, :delay_lclkr]
  port :mpw1_b => [:reld_r1_qw_latch, :mpw1_b]
  port :mpw2_b => [:reld_r1_qw_latch, :mpw2_b]
  port :reld_r1_qw_latch_scin => [:reld_r1_qw_latch, :scin]
  port :reld_r1_qw_d => [:reld_r1_qw_latch, :din]
  port [:reld_r1_qw_latch, :scout] => :reld_r1_qw_latch_scout
  port [:reld_r1_qw_latch, :dout] => :reld_r1_qw_l2

  instance :reld_data_latch, TriRlmregP49
  port :vdd => [:reld_data_latch, :vd]
  port :gnd => [:reld_data_latch, :gd]
  port :clk => [:reld_data_latch, :clk]
  port :rst => [:reld_data_latch, :rst]
  port :reld_r2_act => [:reld_data_latch, :act]
  port :force_t => [:reld_data_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:reld_data_latch, :thold_b]
  port :d_mode => [:reld_data_latch, :d_mode]
  port :pc_iu_sg_0 => [:reld_data_latch, :sg]
  port :delay_lclkr => [:reld_data_latch, :delay_lclkr]
  port :mpw1_b => [:reld_data_latch, :mpw1_b]
  port :mpw2_b => [:reld_data_latch, :mpw2_b]
  port :reld_data_latch_scin => [:reld_data_latch, :scin]
  port :reld_data_d => [:reld_data_latch, :din]
  port [:reld_data_latch, :scout] => :reld_data_latch_scout
  port [:reld_data_latch, :dout] => :reld_data_l2

  instance :reld_r2_val_latch, TriRlmregP13
  port :vdd => [:reld_r2_val_latch, :vd]
  port :gnd => [:reld_r2_val_latch, :gd]
  port :clk => [:reld_r2_val_latch, :clk]
  port :rst => [:reld_r2_val_latch, :rst]
  port :default_reld_act => [:reld_r2_val_latch, :act]
  port :force_t => [:reld_r2_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:reld_r2_val_latch, :thold_b]
  port :d_mode => [:reld_r2_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:reld_r2_val_latch, :sg]
  port :delay_lclkr => [:reld_r2_val_latch, :delay_lclkr]
  port :mpw1_b => [:reld_r2_val_latch, :mpw1_b]
  port :mpw2_b => [:reld_r2_val_latch, :mpw2_b]
  port :reld_r2_val_latch_scin => [:reld_r2_val_latch, :scin]
  port :reld_r2_val_d => [:reld_r2_val_latch, :din]
  port [:reld_r2_val_latch, :scout] => :reld_r2_val_latch_scout
  port [:reld_r2_val_latch, :dout] => :reld_r2_val_l2

  instance :reld_r2_qw_latch, TriRlmregP13
  port :vdd => [:reld_r2_qw_latch, :vd]
  port :gnd => [:reld_r2_qw_latch, :gd]
  port :clk => [:reld_r2_qw_latch, :clk]
  port :rst => [:reld_r2_qw_latch, :rst]
  port :reld_r2_act => [:reld_r2_qw_latch, :act]
  port :force_t => [:reld_r2_qw_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:reld_r2_qw_latch, :thold_b]
  port :d_mode => [:reld_r2_qw_latch, :d_mode]
  port :pc_iu_sg_0 => [:reld_r2_qw_latch, :sg]
  port :delay_lclkr => [:reld_r2_qw_latch, :delay_lclkr]
  port :mpw1_b => [:reld_r2_qw_latch, :mpw1_b]
  port :mpw2_b => [:reld_r2_qw_latch, :mpw2_b]
  port :reld_r2_qw_latch_scin => [:reld_r2_qw_latch, :scin]
  port :reld_r2_qw_d => [:reld_r2_qw_latch, :din]
  port [:reld_r2_qw_latch, :scout] => :reld_r2_qw_latch_scout
  port [:reld_r2_qw_latch, :dout] => :reld_r2_qw_l2

  instance :r2_crit_qw_latch, TriRlmlatchP
  port :vdd => [:r2_crit_qw_latch, :vd]
  port :gnd => [:r2_crit_qw_latch, :gd]
  port :clk => [:r2_crit_qw_latch, :clk]
  port :rst => [:r2_crit_qw_latch, :rst]
  port :default_reld_act => [:r2_crit_qw_latch, :act]
  port :force_t => [:r2_crit_qw_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:r2_crit_qw_latch, :thold_b]
  port :d_mode => [:r2_crit_qw_latch, :d_mode]
  port :pc_iu_sg_0 => [:r2_crit_qw_latch, :sg]
  port :delay_lclkr => [:r2_crit_qw_latch, :delay_lclkr]
  port :mpw1_b => [:r2_crit_qw_latch, :mpw1_b]
  port :mpw2_b => [:r2_crit_qw_latch, :mpw2_b]
  port :r2_crit_qw_latch_scin => [:r2_crit_qw_latch, :scin]
  port :r2_crit_qw_d => [:r2_crit_qw_latch, :din]
  port [:r2_crit_qw_latch, :scout] => :r2_crit_qw_latch_scout
  port [:r2_crit_qw_latch, :dout] => :r2_crit_qw_l2

  instance :reld_r3_val_latch, TriRlmregP13
  port :vdd => [:reld_r3_val_latch, :vd]
  port :gnd => [:reld_r3_val_latch, :gd]
  port :clk => [:reld_r3_val_latch, :clk]
  port :rst => [:reld_r3_val_latch, :rst]
  port :default_reld_act => [:reld_r3_val_latch, :act]
  port :force_t => [:reld_r3_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:reld_r3_val_latch, :thold_b]
  port :d_mode => [:reld_r3_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:reld_r3_val_latch, :sg]
  port :delay_lclkr => [:reld_r3_val_latch, :delay_lclkr]
  port :mpw1_b => [:reld_r3_val_latch, :mpw1_b]
  port :mpw2_b => [:reld_r3_val_latch, :mpw2_b]
  port :reld_r3_val_latch_scin => [:reld_r3_val_latch, :scin]
  port :reld_r3_val_d => [:reld_r3_val_latch, :din]
  port [:reld_r3_val_latch, :scout] => :reld_r3_val_latch_scout
  port [:reld_r3_val_latch, :dout] => :reld_r3_val_l2

  instance :r3_loaded_latch, TriRlmlatchP
  port :vdd => [:r3_loaded_latch, :vd]
  port :gnd => [:r3_loaded_latch, :gd]
  port :clk => [:r3_loaded_latch, :clk]
  port :rst => [:r3_loaded_latch, :rst]
  port :default_reld_act => [:r3_loaded_latch, :act]
  port :force_t => [:r3_loaded_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:r3_loaded_latch, :thold_b]
  port :d_mode => [:r3_loaded_latch, :d_mode]
  port :pc_iu_sg_0 => [:r3_loaded_latch, :sg]
  port :delay_lclkr => [:r3_loaded_latch, :delay_lclkr]
  port :mpw1_b => [:r3_loaded_latch, :mpw1_b]
  port :mpw2_b => [:r3_loaded_latch, :mpw2_b]
  port :r3_loaded_latch_scin => [:r3_loaded_latch, :scin]
  port :r3_loaded_d => [:r3_loaded_latch, :din]
  port [:r3_loaded_latch, :scout] => :r3_loaded_latch_scout
  port [:r3_loaded_latch, :dout] => :r3_loaded_l2

  instance :an_ac_reld_ecc_err_latch, TriRlmlatchP
  port :vdd => [:an_ac_reld_ecc_err_latch, :vd]
  port :gnd => [:an_ac_reld_ecc_err_latch, :gd]
  port :clk => [:an_ac_reld_ecc_err_latch, :clk]
  port :rst => [:an_ac_reld_ecc_err_latch, :rst]
  port :default_reld_act => [:an_ac_reld_ecc_err_latch, :act]
  port :force_t => [:an_ac_reld_ecc_err_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:an_ac_reld_ecc_err_latch, :thold_b]
  port :d_mode => [:an_ac_reld_ecc_err_latch, :d_mode]
  port :pc_iu_sg_0 => [:an_ac_reld_ecc_err_latch, :sg]
  port :delay_lclkr => [:an_ac_reld_ecc_err_latch, :delay_lclkr]
  port :mpw1_b => [:an_ac_reld_ecc_err_latch, :mpw1_b]
  port :mpw2_b => [:an_ac_reld_ecc_err_latch, :mpw2_b]
  port :an_ac_reld_ecc_err_latch_scin => [:an_ac_reld_ecc_err_latch, :scin]
  port :an_ac_reld_ecc_err_d => [:an_ac_reld_ecc_err_latch, :din]
  port [:an_ac_reld_ecc_err_latch, :scout] => :an_ac_reld_ecc_err_latch_scout
  port [:an_ac_reld_ecc_err_latch, :dout] => :an_ac_reld_ecc_err_l2

  instance :an_ac_reld_ecc_err_ue_latch, TriRlmlatchP
  port :vdd => [:an_ac_reld_ecc_err_ue_latch, :vd]
  port :gnd => [:an_ac_reld_ecc_err_ue_latch, :gd]
  port :clk => [:an_ac_reld_ecc_err_ue_latch, :clk]
  port :rst => [:an_ac_reld_ecc_err_ue_latch, :rst]
  port :default_reld_act => [:an_ac_reld_ecc_err_ue_latch, :act]
  port :force_t => [:an_ac_reld_ecc_err_ue_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:an_ac_reld_ecc_err_ue_latch, :thold_b]
  port :d_mode => [:an_ac_reld_ecc_err_ue_latch, :d_mode]
  port :pc_iu_sg_0 => [:an_ac_reld_ecc_err_ue_latch, :sg]
  port :delay_lclkr => [:an_ac_reld_ecc_err_ue_latch, :delay_lclkr]
  port :mpw1_b => [:an_ac_reld_ecc_err_ue_latch, :mpw1_b]
  port :mpw2_b => [:an_ac_reld_ecc_err_ue_latch, :mpw2_b]
  port :an_ac_reld_ecc_err_ue_latch_scin => [:an_ac_reld_ecc_err_ue_latch, :scin]
  port :an_ac_reld_ecc_err_ue_d => [:an_ac_reld_ecc_err_ue_latch, :din]
  port [:an_ac_reld_ecc_err_ue_latch, :scout] => :an_ac_reld_ecc_err_ue_latch_scout
  port [:an_ac_reld_ecc_err_ue_latch, :dout] => :an_ac_reld_ecc_err_ue_l2

  instance :request_latch, TriRlmregP29
  port :vdd => [:request_latch, :vd]
  port :gnd => [:request_latch, :gd]
  port :clk => [:request_latch, :clk]
  port :rst => [:request_latch, :rst]
  port :miss_or_default_act => [:request_latch, :act]
  port :force_t => [:request_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:request_latch, :thold_b]
  port :d_mode => [:request_latch, :d_mode]
  port :pc_iu_sg_0 => [:request_latch, :sg]
  port :delay_lclkr => [:request_latch, :delay_lclkr]
  port :mpw1_b => [:request_latch, :mpw1_b]
  port :mpw2_b => [:request_latch, :mpw2_b]
  port :request_latch_scin => [:request_latch, :scin]
  port :request_d => [:request_latch, :din]
  port [:request_latch, :scout] => :request_latch_scout
  port [:request_latch, :dout] => :request_l2

  instance :req_ctag_latch, TriRlmregP13
  port :vdd => [:req_ctag_latch, :vd]
  port :gnd => [:req_ctag_latch, :gd]
  port :clk => [:req_ctag_latch, :clk]
  port :rst => [:req_ctag_latch, :rst]
  port :icd_icm_any_iu2_valid => [:req_ctag_latch, :act]
  port :force_t => [:req_ctag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:req_ctag_latch, :thold_b]
  port :d_mode => [:req_ctag_latch, :d_mode]
  port :pc_iu_sg_0 => [:req_ctag_latch, :sg]
  port :delay_lclkr => [:req_ctag_latch, :delay_lclkr]
  port :mpw1_b => [:req_ctag_latch, :mpw1_b]
  port :mpw2_b => [:req_ctag_latch, :mpw2_b]
  port :req_ctag_latch_scin => [:req_ctag_latch, :scin]
  port :req_ctag_d => [:req_ctag_latch, :din]
  port [:req_ctag_latch, :scout] => :req_ctag_latch_scout
  port [:req_ctag_latch, :dout] => :req_ctag_l2

  instance :req_ra_latch, TriRlmregP46
  port :vdd => [:req_ra_latch, :vd]
  port :gnd => [:req_ra_latch, :gd]
  port :clk => [:req_ra_latch, :clk]
  port :rst => [:req_ra_latch, :rst]
  port :icd_icm_any_iu2_valid => [:req_ra_latch, :act]
  port :force_t => [:req_ra_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:req_ra_latch, :thold_b]
  port :d_mode => [:req_ra_latch, :d_mode]
  port :pc_iu_sg_0 => [:req_ra_latch, :sg]
  port :delay_lclkr => [:req_ra_latch, :delay_lclkr]
  port :mpw1_b => [:req_ra_latch, :mpw1_b]
  port :mpw2_b => [:req_ra_latch, :mpw2_b]
  port :req_ra_latch_scin => [:req_ra_latch, :scin]
  port :req_ra_d => [:req_ra_latch, :din]
  port [:req_ra_latch, :scout] => :req_ra_latch_scout
  port [:req_ra_latch, :dout] => :req_ra_l2

  instance :req_wimge_latch, TriRlmregP19
  port :vdd => [:req_wimge_latch, :vd]
  port :gnd => [:req_wimge_latch, :gd]
  port :clk => [:req_wimge_latch, :clk]
  port :rst => [:req_wimge_latch, :rst]
  port :icd_icm_any_iu2_valid => [:req_wimge_latch, :act]
  port :force_t => [:req_wimge_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:req_wimge_latch, :thold_b]
  port :d_mode => [:req_wimge_latch, :d_mode]
  port :pc_iu_sg_0 => [:req_wimge_latch, :sg]
  port :delay_lclkr => [:req_wimge_latch, :delay_lclkr]
  port :mpw1_b => [:req_wimge_latch, :mpw1_b]
  port :mpw2_b => [:req_wimge_latch, :mpw2_b]
  port :req_wimge_latch_scin => [:req_wimge_latch, :scin]
  port :req_wimge_d => [:req_wimge_latch, :din]
  port [:req_wimge_latch, :scout] => :req_wimge_latch_scout
  port [:req_wimge_latch, :dout] => :req_wimge_l2

  instance :req_userdef_latch, TriRlmregP14
  port :vdd => [:req_userdef_latch, :vd]
  port :gnd => [:req_userdef_latch, :gd]
  port :clk => [:req_userdef_latch, :clk]
  port :rst => [:req_userdef_latch, :rst]
  port :icd_icm_any_iu2_valid => [:req_userdef_latch, :act]
  port :force_t => [:req_userdef_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:req_userdef_latch, :thold_b]
  port :d_mode => [:req_userdef_latch, :d_mode]
  port :pc_iu_sg_0 => [:req_userdef_latch, :sg]
  port :delay_lclkr => [:req_userdef_latch, :delay_lclkr]
  port :mpw1_b => [:req_userdef_latch, :mpw1_b]
  port :mpw2_b => [:req_userdef_latch, :mpw2_b]
  port :req_userdef_latch_scin => [:req_userdef_latch, :scin]
  port :req_userdef_d => [:req_userdef_latch, :din]
  port [:req_userdef_latch, :scout] => :req_userdef_latch_scout
  port [:req_userdef_latch, :dout] => :req_userdef_l2

  instance :iu3_miss_match_latch, TriRlmlatchP
  port :vdd => [:iu3_miss_match_latch, :vd]
  port :gnd => [:iu3_miss_match_latch, :gd]
  port :clk => [:iu3_miss_match_latch, :clk]
  port :rst => [:iu3_miss_match_latch, :rst]
  port :icd_icm_any_iu2_valid => [:iu3_miss_match_latch, :act]
  port :force_t => [:iu3_miss_match_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_miss_match_latch, :thold_b]
  port :d_mode => [:iu3_miss_match_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu3_miss_match_latch, :sg]
  port :delay_lclkr => [:iu3_miss_match_latch, :delay_lclkr]
  port :mpw1_b => [:iu3_miss_match_latch, :mpw1_b]
  port :mpw2_b => [:iu3_miss_match_latch, :mpw2_b]
  port :iu3_miss_match_latch_scin => [:iu3_miss_match_latch, :scin]
  port :iu3_miss_match_d => [:iu3_miss_match_latch, :din]
  port [:iu3_miss_match_latch, :scout] => :iu3_miss_match_latch_scout
  port [:iu3_miss_match_latch, :dout] => :iu3_miss_match_l2

  instance :xhdl21_gen_sm_0_miss_tid_sm_latch, TriRlmregP282
  port :vdd => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :vd]
  port :gnd => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :gd]
  port :clk => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :clk]
  port :rst => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :rst]
  port :miss_or_default_act => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :act]
  port :force_t => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :thold_b]
  port :d_mode => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :sg]
  port :delay_lclkr => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :mpw1_b]
  port :mpw2_b => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :mpw2_b]
  port :xhdl21_gen_sm_0_miss_tid_sm_latch_scin => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :scin]
  port :xhdl21_gen_sm_0_miss_tid_sm_latch_din => [:xhdl21_gen_sm_0_miss_tid_sm_latch, :din]
  port [:xhdl21_gen_sm_0_miss_tid_sm_latch, :scout] => :xhdl21_gen_sm_0_miss_tid_sm_latch_scout
  port [:xhdl21_gen_sm_0_miss_tid_sm_latch, :dout] => :xhdl21_gen_sm_0_miss_tid_sm_latch_dout

  instance :xhdl21_gen_sm_0_miss_count_latch, TriRlmregP22
  port :vdd => [:xhdl21_gen_sm_0_miss_count_latch, :vd]
  port :gnd => [:xhdl21_gen_sm_0_miss_count_latch, :gd]
  port :clk => [:xhdl21_gen_sm_0_miss_count_latch, :clk]
  port :rst => [:xhdl21_gen_sm_0_miss_count_latch, :rst]
  port :miss_or_default_act => [:xhdl21_gen_sm_0_miss_count_latch, :act]
  port :force_t => [:xhdl21_gen_sm_0_miss_count_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl21_gen_sm_0_miss_count_latch, :thold_b]
  port :d_mode => [:xhdl21_gen_sm_0_miss_count_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl21_gen_sm_0_miss_count_latch, :sg]
  port :delay_lclkr => [:xhdl21_gen_sm_0_miss_count_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl21_gen_sm_0_miss_count_latch, :mpw1_b]
  port :mpw2_b => [:xhdl21_gen_sm_0_miss_count_latch, :mpw2_b]
  port :xhdl21_gen_sm_0_miss_count_latch_scin => [:xhdl21_gen_sm_0_miss_count_latch, :scin]
  port :xhdl21_gen_sm_0_miss_count_latch_din => [:xhdl21_gen_sm_0_miss_count_latch, :din]
  port [:xhdl21_gen_sm_0_miss_count_latch, :scout] => :xhdl21_gen_sm_0_miss_count_latch_scout
  port [:xhdl21_gen_sm_0_miss_count_latch, :dout] => :xhdl21_gen_sm_0_miss_count_latch_dout

  instance :xhdl21_gen_sm_1_miss_tid_sm_latch, TriRlmregP282
  port :vdd => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :vd]
  port :gnd => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :gd]
  port :clk => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :clk]
  port :rst => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :rst]
  port :miss_or_default_act => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :act]
  port :force_t => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :thold_b]
  port :d_mode => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :sg]
  port :delay_lclkr => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :mpw1_b]
  port :mpw2_b => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :mpw2_b]
  port :xhdl21_gen_sm_1_miss_tid_sm_latch_scin => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :scin]
  port :xhdl21_gen_sm_1_miss_tid_sm_latch_din => [:xhdl21_gen_sm_1_miss_tid_sm_latch, :din]
  port [:xhdl21_gen_sm_1_miss_tid_sm_latch, :scout] => :xhdl21_gen_sm_1_miss_tid_sm_latch_scout
  port [:xhdl21_gen_sm_1_miss_tid_sm_latch, :dout] => :xhdl21_gen_sm_1_miss_tid_sm_latch_dout

  instance :xhdl21_gen_sm_1_miss_count_latch, TriRlmregP22
  port :vdd => [:xhdl21_gen_sm_1_miss_count_latch, :vd]
  port :gnd => [:xhdl21_gen_sm_1_miss_count_latch, :gd]
  port :clk => [:xhdl21_gen_sm_1_miss_count_latch, :clk]
  port :rst => [:xhdl21_gen_sm_1_miss_count_latch, :rst]
  port :miss_or_default_act => [:xhdl21_gen_sm_1_miss_count_latch, :act]
  port :force_t => [:xhdl21_gen_sm_1_miss_count_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl21_gen_sm_1_miss_count_latch, :thold_b]
  port :d_mode => [:xhdl21_gen_sm_1_miss_count_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl21_gen_sm_1_miss_count_latch, :sg]
  port :delay_lclkr => [:xhdl21_gen_sm_1_miss_count_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl21_gen_sm_1_miss_count_latch, :mpw1_b]
  port :mpw2_b => [:xhdl21_gen_sm_1_miss_count_latch, :mpw2_b]
  port :xhdl21_gen_sm_1_miss_count_latch_scin => [:xhdl21_gen_sm_1_miss_count_latch, :scin]
  port :xhdl21_gen_sm_1_miss_count_latch_din => [:xhdl21_gen_sm_1_miss_count_latch, :din]
  port [:xhdl21_gen_sm_1_miss_count_latch, :scout] => :xhdl21_gen_sm_1_miss_count_latch_scout
  port [:xhdl21_gen_sm_1_miss_count_latch, :dout] => :xhdl21_gen_sm_1_miss_count_latch_dout

  instance :miss_flush_occurred_latch, TriRlmregP13
  port :vdd => [:miss_flush_occurred_latch, :vd]
  port :gnd => [:miss_flush_occurred_latch, :gd]
  port :clk => [:miss_flush_occurred_latch, :clk]
  port :rst => [:miss_flush_occurred_latch, :rst]
  port :default_reld_act => [:miss_flush_occurred_latch, :act]
  port :force_t => [:miss_flush_occurred_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:miss_flush_occurred_latch, :thold_b]
  port :d_mode => [:miss_flush_occurred_latch, :d_mode]
  port :pc_iu_sg_0 => [:miss_flush_occurred_latch, :sg]
  port :delay_lclkr => [:miss_flush_occurred_latch, :delay_lclkr]
  port :mpw1_b => [:miss_flush_occurred_latch, :mpw1_b]
  port :mpw2_b => [:miss_flush_occurred_latch, :mpw2_b]
  port :miss_flush_occurred_latch_scin => [:miss_flush_occurred_latch, :scin]
  port :miss_flush_occurred_d => [:miss_flush_occurred_latch, :din]
  port [:miss_flush_occurred_latch, :scout] => :miss_flush_occurred_latch_scout
  port [:miss_flush_occurred_latch, :dout] => :miss_flush_occurred_l2

  instance :miss_flushed_latch, TriRlmregP13
  port :vdd => [:miss_flushed_latch, :vd]
  port :gnd => [:miss_flushed_latch, :gd]
  port :clk => [:miss_flushed_latch, :clk]
  port :rst => [:miss_flushed_latch, :rst]
  port :default_reld_act => [:miss_flushed_latch, :act]
  port :force_t => [:miss_flushed_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:miss_flushed_latch, :thold_b]
  port :d_mode => [:miss_flushed_latch, :d_mode]
  port :pc_iu_sg_0 => [:miss_flushed_latch, :sg]
  port :delay_lclkr => [:miss_flushed_latch, :delay_lclkr]
  port :mpw1_b => [:miss_flushed_latch, :mpw1_b]
  port :mpw2_b => [:miss_flushed_latch, :mpw2_b]
  port :miss_flushed_latch_scin => [:miss_flushed_latch, :scin]
  port :miss_flushed_latch_din => [:miss_flushed_latch, :din]
  port [:miss_flushed_latch, :scout] => :miss_flushed_latch_scout
  port [:miss_flushed_latch, :dout] => :miss_flushed_latch_dout

  instance :miss_inval_latch, TriRlmregP13
  port :vdd => [:miss_inval_latch, :vd]
  port :gnd => [:miss_inval_latch, :gd]
  port :clk => [:miss_inval_latch, :clk]
  port :rst => [:miss_inval_latch, :rst]
  port :default_reld_act => [:miss_inval_latch, :act]
  port :force_t => [:miss_inval_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:miss_inval_latch, :thold_b]
  port :d_mode => [:miss_inval_latch, :d_mode]
  port :pc_iu_sg_0 => [:miss_inval_latch, :sg]
  port :delay_lclkr => [:miss_inval_latch, :delay_lclkr]
  port :mpw1_b => [:miss_inval_latch, :mpw1_b]
  port :mpw2_b => [:miss_inval_latch, :mpw2_b]
  port :miss_inval_latch_scin => [:miss_inval_latch, :scin]
  port :miss_inval_latch_din => [:miss_inval_latch, :din]
  port [:miss_inval_latch, :scout] => :miss_inval_latch_scout
  port [:miss_inval_latch, :dout] => :miss_inval_latch_dout

  instance :miss_block_fp_latch, TriRlmregP13
  port :vdd => [:miss_block_fp_latch, :vd]
  port :gnd => [:miss_block_fp_latch, :gd]
  port :clk => [:miss_block_fp_latch, :clk]
  port :rst => [:miss_block_fp_latch, :rst]
  port :miss_or_default_act => [:miss_block_fp_latch, :act]
  port :force_t => [:miss_block_fp_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:miss_block_fp_latch, :thold_b]
  port :d_mode => [:miss_block_fp_latch, :d_mode]
  port :pc_iu_sg_0 => [:miss_block_fp_latch, :sg]
  port :delay_lclkr => [:miss_block_fp_latch, :delay_lclkr]
  port :mpw1_b => [:miss_block_fp_latch, :mpw1_b]
  port :mpw2_b => [:miss_block_fp_latch, :mpw2_b]
  port :miss_block_fp_latch_scin => [:miss_block_fp_latch, :scin]
  port :miss_block_fp_d => [:miss_block_fp_latch, :din]
  port [:miss_block_fp_latch, :scout] => :miss_block_fp_latch_scout
  port [:miss_block_fp_latch, :dout] => :miss_block_fp_l2

  instance :miss_ecc_err_latch, TriRlmregP13
  port :vdd => [:miss_ecc_err_latch, :vd]
  port :gnd => [:miss_ecc_err_latch, :gd]
  port :clk => [:miss_ecc_err_latch, :clk]
  port :rst => [:miss_ecc_err_latch, :rst]
  port :default_reld_act => [:miss_ecc_err_latch, :act]
  port :force_t => [:miss_ecc_err_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:miss_ecc_err_latch, :thold_b]
  port :d_mode => [:miss_ecc_err_latch, :d_mode]
  port :pc_iu_sg_0 => [:miss_ecc_err_latch, :sg]
  port :delay_lclkr => [:miss_ecc_err_latch, :delay_lclkr]
  port :mpw1_b => [:miss_ecc_err_latch, :mpw1_b]
  port :mpw2_b => [:miss_ecc_err_latch, :mpw2_b]
  port :miss_ecc_err_latch_scin => [:miss_ecc_err_latch, :scin]
  port :miss_ecc_err_d => [:miss_ecc_err_latch, :din]
  port [:miss_ecc_err_latch, :scout] => :miss_ecc_err_latch_scout
  port [:miss_ecc_err_latch, :dout] => :miss_ecc_err_l2

  instance :miss_ecc_err_ue_latch, TriRlmregP13
  port :vdd => [:miss_ecc_err_ue_latch, :vd]
  port :gnd => [:miss_ecc_err_ue_latch, :gd]
  port :clk => [:miss_ecc_err_ue_latch, :clk]
  port :rst => [:miss_ecc_err_ue_latch, :rst]
  port :default_reld_act => [:miss_ecc_err_ue_latch, :act]
  port :force_t => [:miss_ecc_err_ue_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:miss_ecc_err_ue_latch, :thold_b]
  port :d_mode => [:miss_ecc_err_ue_latch, :d_mode]
  port :pc_iu_sg_0 => [:miss_ecc_err_ue_latch, :sg]
  port :delay_lclkr => [:miss_ecc_err_ue_latch, :delay_lclkr]
  port :mpw1_b => [:miss_ecc_err_ue_latch, :mpw1_b]
  port :mpw2_b => [:miss_ecc_err_ue_latch, :mpw2_b]
  port :miss_ecc_err_ue_latch_scin => [:miss_ecc_err_ue_latch, :scin]
  port :miss_ecc_err_ue_d => [:miss_ecc_err_ue_latch, :din]
  port [:miss_ecc_err_ue_latch, :scout] => :miss_ecc_err_ue_latch_scout
  port [:miss_ecc_err_ue_latch, :dout] => :miss_ecc_err_ue_l2

  instance :miss_wrote_dir_latch, TriRlmregP13
  port :vdd => [:miss_wrote_dir_latch, :vd]
  port :gnd => [:miss_wrote_dir_latch, :gd]
  port :clk => [:miss_wrote_dir_latch, :clk]
  port :rst => [:miss_wrote_dir_latch, :rst]
  port :default_reld_act => [:miss_wrote_dir_latch, :act]
  port :force_t => [:miss_wrote_dir_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:miss_wrote_dir_latch, :thold_b]
  port :d_mode => [:miss_wrote_dir_latch, :d_mode]
  port :pc_iu_sg_0 => [:miss_wrote_dir_latch, :sg]
  port :delay_lclkr => [:miss_wrote_dir_latch, :delay_lclkr]
  port :mpw1_b => [:miss_wrote_dir_latch, :mpw1_b]
  port :mpw2_b => [:miss_wrote_dir_latch, :mpw2_b]
  port :miss_wrote_dir_latch_scin => [:miss_wrote_dir_latch, :scin]
  port :miss_wrote_dir_d => [:miss_wrote_dir_latch, :din]
  port [:miss_wrote_dir_latch, :scout] => :miss_wrote_dir_latch_scout
  port [:miss_wrote_dir_latch, :dout] => :miss_wrote_dir_l2

  instance :miss_need_hold_latch, TriRlmregP13
  port :vdd => [:miss_need_hold_latch, :vd]
  port :gnd => [:miss_need_hold_latch, :gd]
  port :clk => [:miss_need_hold_latch, :clk]
  port :rst => [:miss_need_hold_latch, :rst]
  port :miss_or_default_act => [:miss_need_hold_latch, :act]
  port :force_t => [:miss_need_hold_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:miss_need_hold_latch, :thold_b]
  port :d_mode => [:miss_need_hold_latch, :d_mode]
  port :pc_iu_sg_0 => [:miss_need_hold_latch, :sg]
  port :delay_lclkr => [:miss_need_hold_latch, :delay_lclkr]
  port :mpw1_b => [:miss_need_hold_latch, :mpw1_b]
  port :mpw2_b => [:miss_need_hold_latch, :mpw2_b]
  port :miss_need_hold_latch_scin => [:miss_need_hold_latch, :scin]
  port :miss_need_hold_d => [:miss_need_hold_latch, :din]
  port [:miss_need_hold_latch, :scout] => :miss_need_hold_latch_scout
  port [:miss_need_hold_latch, :dout] => :miss_need_hold_l2

  instance :xhdl22_gen_0_miss_addr_real_latch, TriRlmregP40
  port :vdd => [:xhdl22_gen_0_miss_addr_real_latch, :vd]
  port :gnd => [:xhdl22_gen_0_miss_addr_real_latch, :gd]
  port :clk => [:xhdl22_gen_0_miss_addr_real_latch, :clk]
  port :rst => [:xhdl22_gen_0_miss_addr_real_latch, :rst]
  port :xhdl22_gen_0_miss_addr_real_latch_act => [:xhdl22_gen_0_miss_addr_real_latch, :act]
  port :force_t => [:xhdl22_gen_0_miss_addr_real_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_0_miss_addr_real_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_0_miss_addr_real_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_0_miss_addr_real_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_0_miss_addr_real_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_0_miss_addr_real_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_0_miss_addr_real_latch, :mpw2_b]
  port :xhdl22_gen_0_miss_addr_real_latch_scin => [:xhdl22_gen_0_miss_addr_real_latch, :scin]
  port :xhdl22_gen_0_miss_addr_real_latch_din => [:xhdl22_gen_0_miss_addr_real_latch, :din]
  port [:xhdl22_gen_0_miss_addr_real_latch, :scout] => :xhdl22_gen_0_miss_addr_real_latch_scout
  port [:xhdl22_gen_0_miss_addr_real_latch, :dout] => :xhdl22_gen_0_miss_addr_real_latch_dout

  instance :xhdl22_gen_0_miss_addr_eff_latch, TriRlmregP15
  port :vdd => [:xhdl22_gen_0_miss_addr_eff_latch, :vd]
  port :gnd => [:xhdl22_gen_0_miss_addr_eff_latch, :gd]
  port :clk => [:xhdl22_gen_0_miss_addr_eff_latch, :clk]
  port :rst => [:xhdl22_gen_0_miss_addr_eff_latch, :rst]
  port :xhdl22_gen_0_miss_addr_eff_latch_act => [:xhdl22_gen_0_miss_addr_eff_latch, :act]
  port :force_t => [:xhdl22_gen_0_miss_addr_eff_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_0_miss_addr_eff_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_0_miss_addr_eff_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_0_miss_addr_eff_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_0_miss_addr_eff_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_0_miss_addr_eff_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_0_miss_addr_eff_latch, :mpw2_b]
  port :xhdl22_gen_0_miss_addr_eff_latch_scin => [:xhdl22_gen_0_miss_addr_eff_latch, :scin]
  port :xhdl22_gen_0_miss_addr_eff_latch_din => [:xhdl22_gen_0_miss_addr_eff_latch, :din]
  port [:xhdl22_gen_0_miss_addr_eff_latch, :scout] => :xhdl22_gen_0_miss_addr_eff_latch_scout
  port [:xhdl22_gen_0_miss_addr_eff_latch, :dout] => :xhdl22_gen_0_miss_addr_eff_latch_dout

  instance :xhdl22_gen_0_miss_ci_latch, TriRlmlatchP
  port :vdd => [:xhdl22_gen_0_miss_ci_latch, :vd]
  port :gnd => [:xhdl22_gen_0_miss_ci_latch, :gd]
  port :clk => [:xhdl22_gen_0_miss_ci_latch, :clk]
  port :rst => [:xhdl22_gen_0_miss_ci_latch, :rst]
  port :xhdl22_gen_0_miss_ci_latch_act => [:xhdl22_gen_0_miss_ci_latch, :act]
  port :force_t => [:xhdl22_gen_0_miss_ci_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_0_miss_ci_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_0_miss_ci_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_0_miss_ci_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_0_miss_ci_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_0_miss_ci_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_0_miss_ci_latch, :mpw2_b]
  port :xhdl22_gen_0_miss_ci_latch_scin => [:xhdl22_gen_0_miss_ci_latch, :scin]
  port :xhdl22_gen_0_miss_ci_latch_din => [:xhdl22_gen_0_miss_ci_latch, :din]
  port [:xhdl22_gen_0_miss_ci_latch, :scout] => :xhdl22_gen_0_miss_ci_latch_scout
  port [:xhdl22_gen_0_miss_ci_latch, :dout] => :xhdl22_gen_0_miss_ci_latch_dout

  instance :xhdl22_gen_0_miss_endian_latch, TriRlmlatchP
  port :vdd => [:xhdl22_gen_0_miss_endian_latch, :vd]
  port :gnd => [:xhdl22_gen_0_miss_endian_latch, :gd]
  port :clk => [:xhdl22_gen_0_miss_endian_latch, :clk]
  port :rst => [:xhdl22_gen_0_miss_endian_latch, :rst]
  port :xhdl22_gen_0_miss_endian_latch_act => [:xhdl22_gen_0_miss_endian_latch, :act]
  port :force_t => [:xhdl22_gen_0_miss_endian_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_0_miss_endian_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_0_miss_endian_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_0_miss_endian_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_0_miss_endian_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_0_miss_endian_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_0_miss_endian_latch, :mpw2_b]
  port :xhdl22_gen_0_miss_endian_latch_scin => [:xhdl22_gen_0_miss_endian_latch, :scin]
  port :xhdl22_gen_0_miss_endian_latch_din => [:xhdl22_gen_0_miss_endian_latch, :din]
  port [:xhdl22_gen_0_miss_endian_latch, :scout] => :xhdl22_gen_0_miss_endian_latch_scout
  port [:xhdl22_gen_0_miss_endian_latch, :dout] => :xhdl22_gen_0_miss_endian_latch_dout

  instance :xhdl22_gen_0_miss_2ucode_latch, TriRlmlatchP
  port :vdd => [:xhdl22_gen_0_miss_2ucode_latch, :vd]
  port :gnd => [:xhdl22_gen_0_miss_2ucode_latch, :gd]
  port :clk => [:xhdl22_gen_0_miss_2ucode_latch, :clk]
  port :rst => [:xhdl22_gen_0_miss_2ucode_latch, :rst]
  port :xhdl22_gen_0_miss_2ucode_latch_act => [:xhdl22_gen_0_miss_2ucode_latch, :act]
  port :force_t => [:xhdl22_gen_0_miss_2ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_0_miss_2ucode_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_0_miss_2ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_0_miss_2ucode_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_0_miss_2ucode_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_0_miss_2ucode_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_0_miss_2ucode_latch, :mpw2_b]
  port :xhdl22_gen_0_miss_2ucode_latch_scin => [:xhdl22_gen_0_miss_2ucode_latch, :scin]
  port :xhdl22_gen_0_miss_2ucode_latch_din => [:xhdl22_gen_0_miss_2ucode_latch, :din]
  port [:xhdl22_gen_0_miss_2ucode_latch, :scout] => :xhdl22_gen_0_miss_2ucode_latch_scout
  port [:xhdl22_gen_0_miss_2ucode_latch, :dout] => :xhdl22_gen_0_miss_2ucode_latch_dout

  instance :xhdl22_gen_0_miss_2ucode_type_latch, TriRlmlatchP
  port :vdd => [:xhdl22_gen_0_miss_2ucode_type_latch, :vd]
  port :gnd => [:xhdl22_gen_0_miss_2ucode_type_latch, :gd]
  port :clk => [:xhdl22_gen_0_miss_2ucode_type_latch, :clk]
  port :rst => [:xhdl22_gen_0_miss_2ucode_type_latch, :rst]
  port :xhdl22_gen_0_miss_2ucode_type_latch_act => [:xhdl22_gen_0_miss_2ucode_type_latch, :act]
  port :force_t => [:xhdl22_gen_0_miss_2ucode_type_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_0_miss_2ucode_type_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_0_miss_2ucode_type_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_0_miss_2ucode_type_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_0_miss_2ucode_type_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_0_miss_2ucode_type_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_0_miss_2ucode_type_latch, :mpw2_b]
  port :xhdl22_gen_0_miss_2ucode_type_latch_scin => [:xhdl22_gen_0_miss_2ucode_type_latch, :scin]
  port :xhdl22_gen_0_miss_2ucode_type_latch_din => [:xhdl22_gen_0_miss_2ucode_type_latch, :din]
  port [:xhdl22_gen_0_miss_2ucode_type_latch, :scout] => :xhdl22_gen_0_miss_2ucode_type_latch_scout
  port [:xhdl22_gen_0_miss_2ucode_type_latch, :dout] => :xhdl22_gen_0_miss_2ucode_type_latch_dout

  instance :xhdl22_gen_0_miss_way_latch, TriRlmregP14
  port :vdd => [:xhdl22_gen_0_miss_way_latch, :vd]
  port :gnd => [:xhdl22_gen_0_miss_way_latch, :gd]
  port :clk => [:xhdl22_gen_0_miss_way_latch, :clk]
  port :rst => [:xhdl22_gen_0_miss_way_latch, :rst]
  port :reld_r2_act => [:xhdl22_gen_0_miss_way_latch, :act]
  port :force_t => [:xhdl22_gen_0_miss_way_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_0_miss_way_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_0_miss_way_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_0_miss_way_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_0_miss_way_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_0_miss_way_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_0_miss_way_latch, :mpw2_b]
  port :xhdl22_gen_0_miss_way_latch_scin => [:xhdl22_gen_0_miss_way_latch, :scin]
  port :xhdl22_gen_0_miss_way_latch_din => [:xhdl22_gen_0_miss_way_latch, :din]
  port [:xhdl22_gen_0_miss_way_latch, :scout] => :xhdl22_gen_0_miss_way_latch_scout
  port [:xhdl22_gen_0_miss_way_latch, :dout] => :xhdl22_gen_0_miss_way_latch_dout

  instance :xhdl22_gen_1_miss_addr_real_latch, TriRlmregP40
  port :vdd => [:xhdl22_gen_1_miss_addr_real_latch, :vd]
  port :gnd => [:xhdl22_gen_1_miss_addr_real_latch, :gd]
  port :clk => [:xhdl22_gen_1_miss_addr_real_latch, :clk]
  port :rst => [:xhdl22_gen_1_miss_addr_real_latch, :rst]
  port :xhdl22_gen_1_miss_addr_real_latch_act => [:xhdl22_gen_1_miss_addr_real_latch, :act]
  port :force_t => [:xhdl22_gen_1_miss_addr_real_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_1_miss_addr_real_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_1_miss_addr_real_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_1_miss_addr_real_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_1_miss_addr_real_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_1_miss_addr_real_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_1_miss_addr_real_latch, :mpw2_b]
  port :xhdl22_gen_1_miss_addr_real_latch_scin => [:xhdl22_gen_1_miss_addr_real_latch, :scin]
  port :xhdl22_gen_1_miss_addr_real_latch_din => [:xhdl22_gen_1_miss_addr_real_latch, :din]
  port [:xhdl22_gen_1_miss_addr_real_latch, :scout] => :xhdl22_gen_1_miss_addr_real_latch_scout
  port [:xhdl22_gen_1_miss_addr_real_latch, :dout] => :xhdl22_gen_1_miss_addr_real_latch_dout

  instance :xhdl22_gen_1_miss_addr_eff_latch, TriRlmregP15
  port :vdd => [:xhdl22_gen_1_miss_addr_eff_latch, :vd]
  port :gnd => [:xhdl22_gen_1_miss_addr_eff_latch, :gd]
  port :clk => [:xhdl22_gen_1_miss_addr_eff_latch, :clk]
  port :rst => [:xhdl22_gen_1_miss_addr_eff_latch, :rst]
  port :xhdl22_gen_1_miss_addr_eff_latch_act => [:xhdl22_gen_1_miss_addr_eff_latch, :act]
  port :force_t => [:xhdl22_gen_1_miss_addr_eff_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_1_miss_addr_eff_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_1_miss_addr_eff_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_1_miss_addr_eff_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_1_miss_addr_eff_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_1_miss_addr_eff_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_1_miss_addr_eff_latch, :mpw2_b]
  port :xhdl22_gen_1_miss_addr_eff_latch_scin => [:xhdl22_gen_1_miss_addr_eff_latch, :scin]
  port :xhdl22_gen_1_miss_addr_eff_latch_din => [:xhdl22_gen_1_miss_addr_eff_latch, :din]
  port [:xhdl22_gen_1_miss_addr_eff_latch, :scout] => :xhdl22_gen_1_miss_addr_eff_latch_scout
  port [:xhdl22_gen_1_miss_addr_eff_latch, :dout] => :xhdl22_gen_1_miss_addr_eff_latch_dout

  instance :xhdl22_gen_1_miss_ci_latch, TriRlmlatchP
  port :vdd => [:xhdl22_gen_1_miss_ci_latch, :vd]
  port :gnd => [:xhdl22_gen_1_miss_ci_latch, :gd]
  port :clk => [:xhdl22_gen_1_miss_ci_latch, :clk]
  port :rst => [:xhdl22_gen_1_miss_ci_latch, :rst]
  port :xhdl22_gen_1_miss_ci_latch_act => [:xhdl22_gen_1_miss_ci_latch, :act]
  port :force_t => [:xhdl22_gen_1_miss_ci_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_1_miss_ci_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_1_miss_ci_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_1_miss_ci_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_1_miss_ci_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_1_miss_ci_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_1_miss_ci_latch, :mpw2_b]
  port :xhdl22_gen_1_miss_ci_latch_scin => [:xhdl22_gen_1_miss_ci_latch, :scin]
  port :xhdl22_gen_1_miss_ci_latch_din => [:xhdl22_gen_1_miss_ci_latch, :din]
  port [:xhdl22_gen_1_miss_ci_latch, :scout] => :xhdl22_gen_1_miss_ci_latch_scout
  port [:xhdl22_gen_1_miss_ci_latch, :dout] => :xhdl22_gen_1_miss_ci_latch_dout

  instance :xhdl22_gen_1_miss_endian_latch, TriRlmlatchP
  port :vdd => [:xhdl22_gen_1_miss_endian_latch, :vd]
  port :gnd => [:xhdl22_gen_1_miss_endian_latch, :gd]
  port :clk => [:xhdl22_gen_1_miss_endian_latch, :clk]
  port :rst => [:xhdl22_gen_1_miss_endian_latch, :rst]
  port :xhdl22_gen_1_miss_endian_latch_act => [:xhdl22_gen_1_miss_endian_latch, :act]
  port :force_t => [:xhdl22_gen_1_miss_endian_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_1_miss_endian_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_1_miss_endian_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_1_miss_endian_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_1_miss_endian_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_1_miss_endian_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_1_miss_endian_latch, :mpw2_b]
  port :xhdl22_gen_1_miss_endian_latch_scin => [:xhdl22_gen_1_miss_endian_latch, :scin]
  port :xhdl22_gen_1_miss_endian_latch_din => [:xhdl22_gen_1_miss_endian_latch, :din]
  port [:xhdl22_gen_1_miss_endian_latch, :scout] => :xhdl22_gen_1_miss_endian_latch_scout
  port [:xhdl22_gen_1_miss_endian_latch, :dout] => :xhdl22_gen_1_miss_endian_latch_dout

  instance :xhdl22_gen_1_miss_2ucode_latch, TriRlmlatchP
  port :vdd => [:xhdl22_gen_1_miss_2ucode_latch, :vd]
  port :gnd => [:xhdl22_gen_1_miss_2ucode_latch, :gd]
  port :clk => [:xhdl22_gen_1_miss_2ucode_latch, :clk]
  port :rst => [:xhdl22_gen_1_miss_2ucode_latch, :rst]
  port :xhdl22_gen_1_miss_2ucode_latch_act => [:xhdl22_gen_1_miss_2ucode_latch, :act]
  port :force_t => [:xhdl22_gen_1_miss_2ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_1_miss_2ucode_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_1_miss_2ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_1_miss_2ucode_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_1_miss_2ucode_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_1_miss_2ucode_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_1_miss_2ucode_latch, :mpw2_b]
  port :xhdl22_gen_1_miss_2ucode_latch_scin => [:xhdl22_gen_1_miss_2ucode_latch, :scin]
  port :xhdl22_gen_1_miss_2ucode_latch_din => [:xhdl22_gen_1_miss_2ucode_latch, :din]
  port [:xhdl22_gen_1_miss_2ucode_latch, :scout] => :xhdl22_gen_1_miss_2ucode_latch_scout
  port [:xhdl22_gen_1_miss_2ucode_latch, :dout] => :xhdl22_gen_1_miss_2ucode_latch_dout

  instance :xhdl22_gen_1_miss_2ucode_type_latch, TriRlmlatchP
  port :vdd => [:xhdl22_gen_1_miss_2ucode_type_latch, :vd]
  port :gnd => [:xhdl22_gen_1_miss_2ucode_type_latch, :gd]
  port :clk => [:xhdl22_gen_1_miss_2ucode_type_latch, :clk]
  port :rst => [:xhdl22_gen_1_miss_2ucode_type_latch, :rst]
  port :xhdl22_gen_1_miss_2ucode_type_latch_act => [:xhdl22_gen_1_miss_2ucode_type_latch, :act]
  port :force_t => [:xhdl22_gen_1_miss_2ucode_type_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_1_miss_2ucode_type_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_1_miss_2ucode_type_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_1_miss_2ucode_type_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_1_miss_2ucode_type_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_1_miss_2ucode_type_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_1_miss_2ucode_type_latch, :mpw2_b]
  port :xhdl22_gen_1_miss_2ucode_type_latch_scin => [:xhdl22_gen_1_miss_2ucode_type_latch, :scin]
  port :xhdl22_gen_1_miss_2ucode_type_latch_din => [:xhdl22_gen_1_miss_2ucode_type_latch, :din]
  port [:xhdl22_gen_1_miss_2ucode_type_latch, :scout] => :xhdl22_gen_1_miss_2ucode_type_latch_scout
  port [:xhdl22_gen_1_miss_2ucode_type_latch, :dout] => :xhdl22_gen_1_miss_2ucode_type_latch_dout

  instance :xhdl22_gen_1_miss_way_latch, TriRlmregP14
  port :vdd => [:xhdl22_gen_1_miss_way_latch, :vd]
  port :gnd => [:xhdl22_gen_1_miss_way_latch, :gd]
  port :clk => [:xhdl22_gen_1_miss_way_latch, :clk]
  port :rst => [:xhdl22_gen_1_miss_way_latch, :rst]
  port :reld_r2_act => [:xhdl22_gen_1_miss_way_latch, :act]
  port :force_t => [:xhdl22_gen_1_miss_way_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl22_gen_1_miss_way_latch, :thold_b]
  port :d_mode => [:xhdl22_gen_1_miss_way_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl22_gen_1_miss_way_latch, :sg]
  port :delay_lclkr => [:xhdl22_gen_1_miss_way_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl22_gen_1_miss_way_latch, :mpw1_b]
  port :mpw2_b => [:xhdl22_gen_1_miss_way_latch, :mpw2_b]
  port :xhdl22_gen_1_miss_way_latch_scin => [:xhdl22_gen_1_miss_way_latch, :scin]
  port :xhdl22_gen_1_miss_way_latch_din => [:xhdl22_gen_1_miss_way_latch, :din]
  port [:xhdl22_gen_1_miss_way_latch, :scout] => :xhdl22_gen_1_miss_way_latch_scout
  port [:xhdl22_gen_1_miss_way_latch, :dout] => :xhdl22_gen_1_miss_way_latch_dout

  instance :lru_write_next_cycle_latch, TriRlmregP13
  port :vdd => [:lru_write_next_cycle_latch, :vd]
  port :gnd => [:lru_write_next_cycle_latch, :gd]
  port :clk => [:lru_write_next_cycle_latch, :clk]
  port :rst => [:lru_write_next_cycle_latch, :rst]
  port :default_reld_act => [:lru_write_next_cycle_latch, :act]
  port :force_t => [:lru_write_next_cycle_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:lru_write_next_cycle_latch, :thold_b]
  port :d_mode => [:lru_write_next_cycle_latch, :d_mode]
  port :pc_iu_sg_0 => [:lru_write_next_cycle_latch, :sg]
  port :delay_lclkr => [:lru_write_next_cycle_latch, :delay_lclkr]
  port :mpw1_b => [:lru_write_next_cycle_latch, :mpw1_b]
  port :mpw2_b => [:lru_write_next_cycle_latch, :mpw2_b]
  port :lru_write_next_cycle_latch_scin => [:lru_write_next_cycle_latch, :scin]
  port :lru_write_next_cycle_d => [:lru_write_next_cycle_latch, :din]
  port [:lru_write_next_cycle_latch, :scout] => :lru_write_next_cycle_latch_scout
  port [:lru_write_next_cycle_latch, :dout] => :lru_write_next_cycle_l2

  instance :lru_write_latch, TriRlmregP13
  port :vdd => [:lru_write_latch, :vd]
  port :gnd => [:lru_write_latch, :gd]
  port :clk => [:lru_write_latch, :clk]
  port :rst => [:lru_write_latch, :rst]
  port :default_reld_act => [:lru_write_latch, :act]
  port :force_t => [:lru_write_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:lru_write_latch, :thold_b]
  port :d_mode => [:lru_write_latch, :d_mode]
  port :pc_iu_sg_0 => [:lru_write_latch, :sg]
  port :delay_lclkr => [:lru_write_latch, :delay_lclkr]
  port :mpw1_b => [:lru_write_latch, :mpw1_b]
  port :mpw2_b => [:lru_write_latch, :mpw2_b]
  port :lru_write_latch_scin => [:lru_write_latch, :scin]
  port :lru_write_d => [:lru_write_latch, :din]
  port [:lru_write_latch, :scout] => :lru_write_latch_scout
  port [:lru_write_latch, :dout] => :lru_write_l2

  instance :xhdl23_t_0_perf_event_latch, TriRlmregP22
  port :vdd => [:xhdl23_t_0_perf_event_latch, :vd]
  port :gnd => [:xhdl23_t_0_perf_event_latch, :gd]
  port :clk => [:xhdl23_t_0_perf_event_latch, :clk]
  port :rst => [:xhdl23_t_0_perf_event_latch, :rst]
  port :event_bus_enable => [:xhdl23_t_0_perf_event_latch, :act]
  port :force_t => [:xhdl23_t_0_perf_event_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl23_t_0_perf_event_latch, :thold_b]
  port :d_mode => [:xhdl23_t_0_perf_event_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl23_t_0_perf_event_latch, :sg]
  port :delay_lclkr => [:xhdl23_t_0_perf_event_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl23_t_0_perf_event_latch, :mpw1_b]
  port :mpw2_b => [:xhdl23_t_0_perf_event_latch, :mpw2_b]
  port :xhdl23_t_0_perf_event_latch_scin => [:xhdl23_t_0_perf_event_latch, :scin]
  port :perf_event_d => [:xhdl23_t_0_perf_event_latch, :din]
  port [:xhdl23_t_0_perf_event_latch, :scout] => :xhdl23_t_0_perf_event_latch_scout
  port [:xhdl23_t_0_perf_event_latch, :dout] => :xhdl23_t_0_perf_event_latch_dout

  instance :miss_prefetch_perf_latch, TriRlmregP29
  port :vdd => [:miss_prefetch_perf_latch, :vd]
  port :gnd => [:miss_prefetch_perf_latch, :gd]
  port :clk => [:miss_prefetch_perf_latch, :clk]
  port :rst => [:miss_prefetch_perf_latch, :rst]
  port :event_bus_enable => [:miss_prefetch_perf_latch, :act]
  port :force_t => [:miss_prefetch_perf_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:miss_prefetch_perf_latch, :thold_b]
  port :d_mode => [:miss_prefetch_perf_latch, :d_mode]
  port :pc_iu_sg_0 => [:miss_prefetch_perf_latch, :sg]
  port :delay_lclkr => [:miss_prefetch_perf_latch, :delay_lclkr]
  port :mpw1_b => [:miss_prefetch_perf_latch, :mpw1_b]
  port :mpw2_b => [:miss_prefetch_perf_latch, :mpw2_b]
  port :miss_prefetch_perf_latch_scin => [:miss_prefetch_perf_latch, :scin]
  port :miss_prefetch_perf_d => [:miss_prefetch_perf_latch, :din]
  port [:miss_prefetch_perf_latch, :scout] => :miss_prefetch_perf_latch_scout
  port [:miss_prefetch_perf_latch, :dout] => :miss_prefetch_perf_l2

  behavior do
    tidn32 <= lit(0, width: 32)
    _miss_unused_1 = cat(
      cat(genblk5_miss_sm_loop_2_miss_sm_load_tag, genblk5_miss_sm_loop_3_miss_sm_load_tag),
      cat(genblk5_miss_sm_loop_2_miss_sm_reset_state, genblk5_miss_sm_loop_3_miss_sm_reset_state),
      cat(genblk5_miss_sm_loop_2_miss_sm_request_tag, genblk5_miss_sm_loop_3_miss_sm_request_tag),
      cat(genblk5_miss_sm_loop_2_miss_sm_write_dir_val, genblk5_miss_sm_loop_3_miss_sm_write_dir_val),
      cat(genblk5_miss_sm_loop_2_miss_sm_hold_tid, genblk5_miss_sm_loop_3_miss_sm_hold_tid),
      cat(genblk5_miss_sm_loop_2_miss_sm_dir_write, genblk5_miss_sm_loop_3_miss_sm_dir_write),
      lit(0, width: 2), lit(0, width: 2), lit(0, width: 2),
      cat(active_l1_miss_1_1, active_l1_miss_0_0), genblk5_miss_sm_loop_2_miss_sm_miss_tid_sm_d,
      genblk5_miss_sm_loop_3_miss_sm_miss_tid_sm_d
    )
    miss_unused <= reduce_or(_miss_unused_1)
    default_reld_act <= reduce_or(default_reld_act_v)
    miss_or_default_act <= (default_reld_act | reduce_or(miss_act))
    reld_r2_act <= reduce_or(reld_r1_val_l2)
    bp_config_d <= spr_ic_bp_config
    spr_ic_cls_d <= spr_ic_cls
    an_ac_reld_data_vld_d <= an_ac_reld_data_vld
    an_ac_reld_core_tag_d <= an_ac_reld_core_tag
    an_ac_reld_qw_d <= an_ac_reld_qw
    reld_r0_vld <= (an_ac_reld_data_vld_l2 & (an_ac_reld_core_tag_l2[4..2] == lit(2, width: 3)))
    xhdl3_gen_reld_tag_0_index <= lit(0, width: 2)
    xhdl3_gen_reld_tag_1_index <= lit(1, width: 2)
    reld_r1_val_d <= (reld_r0_vld.replicate(2) & reld_r0_tag)
    reld_r1_qw_d <= an_ac_reld_qw_l2
    reld_r2_val_d <= reld_r1_val_latch_dout
    reld_r2_qw_d <= reld_r1_qw_l2
    reld_r3_val_d <= reld_r2_val_l2
    an_ac_reld_ecc_err_d <= an_ac_reld_ecc_err
    an_ac_reld_ecc_err_ue_d <= an_ac_reld_ecc_err_ue
    reld_r3_tid <= (reld_r3_val_l2[1] | reld_r3_val_l2[0])
    iu_mm_lmq_empty <= (reduce_and(iu_xu_icache_quiesce_int) & (~reduce_or(cp_async_block)))
    iu_xu_icache_quiesce <= iu_xu_icache_quiesce_int
    iu_pc_icache_quiesce <= iu_xu_icache_quiesce_int
    miss_prefetch_perf_d <= mux(((icd_icm_miss & icd_icm_tid) & xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5]), ((icd_icm_prefetch & (~icd_icm_wimge[3])) & (~icd_icm_wimge[1])), miss_prefetch_perf_l2)
    iu_xu_icache_quiesce_int <= (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5] & xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5])
    _icm_ics_prefetch_req_2 = ((((icd_icm_miss & icd_icm_tid) & (~icd_icm_prefetch)) & (~icd_icm_wimge[3])) & (~icd_icm_wimge[1]))
    _icm_ics_prefetch_req_3 = ((_icm_ics_prefetch_req_2 & (~addr_match)) & (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5] | xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5]))
    icm_ics_prefetch_req <= (_icm_ics_prefetch_req_3 & (~ics_icm_iu2_flush))
    icm_ics_prefetch_sm_idle <= xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5]
    inval_equal <= (icd_icm_iu2_inval.replicate(2) & addr_equal)
    addr_match <= reduce_or(addr_match_tag)
    miss_thread_has_idle <= (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5] | xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5])
    iu3_miss_match_d <= mux((miss_thread_has_idle == lit(1, width: 1)), addr_match, lit(1, width: 1))
    icm_ics_iu3_miss_match <= iu3_miss_match_l2
    release_sm <= reduce_or(release_sm_hold)
    request_d <= (genblk5_miss_sm_loop_0_miss_sm_request_tag | genblk5_miss_sm_loop_1_miss_sm_request_tag)
    req_ra_d <= icd_icm_addr_real[39..2]
    req_wimge_d <= icd_icm_wimge
    req_userdef_d <= icd_icm_userdef
    iu_lq_request <= request_l2
    iu_lq_ctag <= req_ctag_l2
    iu_lq_ra <= req_ra_l2
    iu_lq_wimge <= req_wimge_l2
    iu_lq_userdef <= req_userdef_l2
    _r0_addr_4 = (reld_r0_tag_1_1.replicate(10) & cat(xhdl22_gen_0_miss_addr_eff_latch_dout[1..0], xhdl22_gen_0_miss_addr_real_latch_dout[9..2]))
    _r0_addr_5 = (reld_r0_tag_0_0.replicate(10) & cat(xhdl22_gen_1_miss_addr_eff_latch_dout[1..0], xhdl22_gen_1_miss_addr_real_latch_dout[9..2]))
    r0_addr <= ((lit(0, width: 10) | _r0_addr_4) | _r0_addr_5)
    _lru_addr_6 = (lit(0, width: 7) | (reld_r1_val_latch_dout[1].replicate(7) & xhdl22_gen_0_miss_addr_real_latch_dout[10..4]))
    lru_addr <= (_lru_addr_6 | (reld_r1_val_latch_dout[0].replicate(7) & xhdl22_gen_1_miss_addr_real_latch_dout[10..4]))
    _load_addr_7 = (reld_r2_val_l2[1].replicate(20) & cat(xhdl22_gen_0_miss_addr_eff_latch_dout, xhdl22_gen_0_miss_addr_real_latch_dout[9..0]))
    _load_addr_8 = (reld_r2_val_l2[0].replicate(20) & cat(xhdl22_gen_1_miss_addr_eff_latch_dout, xhdl22_gen_1_miss_addr_real_latch_dout[9..0]))
    load_addr <= ((lit(0, width: 20) | _load_addr_7) | _load_addr_8)
    _reload_addr_9 = (lit(0, width: 36) | (reld_r2_val_l2[1].replicate(36) & xhdl22_gen_0_miss_addr_real_latch_dout[39..4]))
    reload_addr <= (_reload_addr_9 | (reld_r2_val_l2[0].replicate(36) & xhdl22_gen_1_miss_addr_real_latch_dout[39..4]))
    reload_way <= ((lit(0, width: 4) | (reld_r2_val_l2[1].replicate(4) & xhdl22_gen_0_miss_way_latch_dout)) | (reld_r2_val_l2[0].replicate(4) & xhdl22_gen_1_miss_way_latch_dout))
    _lru_write_addr_10 = (lit(0, width: 7) | (lru_write_l2[1].replicate(7) & xhdl22_gen_0_miss_addr_real_latch_dout[10..4]))
    lru_write_addr <= (_lru_write_addr_10 | (lru_write_l2[0].replicate(7) & xhdl22_gen_1_miss_addr_real_latch_dout[10..4]))
    lru_write_way <= ((lit(0, width: 4) | (lru_write_l2[1].replicate(4) & xhdl22_gen_0_miss_way_latch_dout)) | (lru_write_l2[0].replicate(4) & xhdl22_gen_1_miss_way_latch_dout))
    _r3_addr_11 = (lit(0, width: 7) | (reld_r3_val_l2[1].replicate(7) & xhdl22_gen_0_miss_addr_real_latch_dout[10..4]))
    r3_addr <= (_r3_addr_11 | (reld_r3_val_l2[0].replicate(7) & xhdl22_gen_1_miss_addr_real_latch_dout[10..4]))
    r3_way <= ((lit(0, width: 4) | (reld_r3_val_l2[1].replicate(4) & xhdl22_gen_0_miss_way_latch_dout)) | (reld_r3_val_l2[0].replicate(4) & xhdl22_gen_1_miss_way_latch_dout))
    row_match_way <= ((lit(0, width: 4) | (row_match_1_1.replicate(4) & xhdl22_gen_0_miss_way_latch_dout)) | (row_match_0_0.replicate(4) & xhdl22_gen_1_miss_way_latch_dout))
    preload_r0_tag <= (((r0_crit_qw & reld_r0_tag) & (~miss_block_fp_l2)) & (~miss_flushed_latch_dout))
    preload_r0_tid <= (preload_r0_tag[1] | preload_r0_tag[0])
    preload_hold_iu0 <= (reld_r0_vld.replicate(1) & preload_r0_tid)
    icm_ics_iu0_preload_val <= preload_hold_iu0
    icm_ics_iu0_preload_ifar <= r0_addr
    load_2ucode <= reduce_or((reld_r2_val_l2 & miss_2ucode_l2))
    load_2ucode_type <= reduce_or((reld_r2_val_l2 & miss_2ucode_type_l2))
    load_tag_no_block <= (cat(genblk5_miss_sm_loop_0_miss_sm_load_tag, genblk5_miss_sm_loop_1_miss_sm_load_tag) & (~miss_block_fp_l2))
    load_tid_no_block <= (load_tag_no_block[1] | load_tag_no_block[0])
    icm_icd_load <= load_tid_no_block
    icm_icd_load_addr <= load_addr
    icm_icd_load_2ucode <= load_2ucode
    icm_icd_load_2ucode_type <= load_2ucode_type
    r3_loaded_d <= reduce_or(load_tid_no_block)
    r2_crit_qw_d <= reduce_or((r1_crit_qw & reld_r1_val_latch_dout))
    lru_write_hit <= ((reduce_or(lru_write) & (lru_addr[6..1] == lru_write_addr[6..1])) & (spr_ic_cls_l2 | (lru_addr[0] == lru_write_addr[0])))
    _hit_lru_12 = ((lru_write_way[3].replicate(3) & cat(lit(3, width: 2), icd_icm_row_lru[0])) | (lru_write_way[2].replicate(3) & cat(lit(2, width: 2), icd_icm_row_lru[0])))
    _hit_lru_13 = (_hit_lru_12 | (lru_write_way[1].replicate(3) & cat(lit(0, width: 1), icd_icm_row_lru[1], lit(1, width: 1))))
    hit_lru <= (_hit_lru_13 | (lru_write_way[0].replicate(3) & cat(lit(0, width: 1), icd_icm_row_lru[1], lit(0, width: 1))))
    row_lru <= mux((lru_write_hit == lit(0, width: 1)), icd_icm_row_lru, hit_lru)
    val_or_match <= (icd_icm_row_val | row_match_way)
    _next_way_14 = mux((val_or_match[1] == lit(0, width: 1)), lit(2, width: 4), mux((val_or_match[0] == lit(0, width: 1)), lit(1, width: 4), next_lru_way))
    next_way <= mux((val_or_match[3] == lit(0, width: 1)), lit(8, width: 4), mux((val_or_match[2] == lit(0, width: 1)), lit(4, width: 4), _next_way_14))
    icm_ics_hold_thread <= (((genblk5_miss_sm_loop_0_miss_sm_hold_tid | ecc_block_iu0_1_1) & miss_need_hold_l2[1]) | ((genblk5_miss_sm_loop_1_miss_sm_hold_tid | ecc_block_iu0_0_0) & miss_need_hold_l2[0]))
    hold_iu0 <= (reduce_or(data_write) | reduce_or(preload_hold_iu0))
    icm_ics_hold_iu0 <= hold_iu0
    icm_icd_lru_addr <= lru_addr
    icm_icd_data_write <= reduce_or(data_write)
    icm_icd_dir_inval <= reduce_or(write_dir_inval)
    _icm_icd_dir_val_15 = (cat(genblk5_miss_sm_loop_0_miss_sm_write_dir_val, genblk5_miss_sm_loop_1_miss_sm_write_dir_val) & miss_wrote_dir_l2)
    icm_icd_dir_val <= reduce_or((_icm_icd_dir_val_15 & (~inval_equal)))
    icm_icd_reload_addr <= cat(reload_addr[6..0], reld_r2_qw_l2)
    icm_icd_reload_way <= reload_way
    reload_endian <= reduce_or((reld_r2_val_l2 & miss_endian_l2))
    reld_r1_endian <= reduce_or((reld_r1_val_latch_dout & miss_endian_l2))
    swap_endian_data <= cat(
      an_ac_reld_data[103..96], an_ac_reld_data[111..104], an_ac_reld_data[119..112],
      an_ac_reld_data[127..120], an_ac_reld_data[71..64], an_ac_reld_data[79..72],
      an_ac_reld_data[87..80], an_ac_reld_data[95..88], an_ac_reld_data[39..32],
      an_ac_reld_data[47..40], an_ac_reld_data[55..48], an_ac_reld_data[63..56],
      an_ac_reld_data[7..0], an_ac_reld_data[15..8], an_ac_reld_data[23..16], an_ac_reld_data[31..24]
    )
    reld_data_d <= mux((reld_r1_endian == lit(0, width: 1)), an_ac_reld_data, swap_endian_data)
    instr_data <= cat(
      reld_data_l2[127..96], branch_decode0, reld_data_l2[95..64], branch_decode1,
      reld_data_l2[63..32], branch_decode2, reld_data_l2[31..0], branch_decode3
    )
    icm_icd_reload_data <= instr_data
    dir_write_no_block <= (cat(genblk5_miss_sm_loop_0_miss_sm_dir_write, genblk5_miss_sm_loop_1_miss_sm_dir_write) & (~iu0_inval_match))
    icm_icd_dir_write <= reduce_or(dir_write_no_block)
    icm_icd_dir_write_addr <= reload_addr
    icm_icd_dir_write_endian <= reload_endian
    icm_icd_dir_write_way <= reload_way
    lru_write_d <= lru_write_next_cycle_l2
    icm_icd_lru_write <= reduce_or(lru_write)
    icm_icd_lru_write_addr <= lru_write_addr
    icm_icd_lru_write_way <= lru_write_way
    icm_icd_any_reld_r2 <= reduce_or(reld_r2_val_l2)
    new_ecc_err <= (an_ac_reld_ecc_err_l2.replicate(2) & reld_r3_val_l2)
    new_ecc_err_ue <= (an_ac_reld_ecc_err_ue_l2.replicate(2) & reld_r3_val_l2)
    icm_icd_ecc_inval <= reduce_or(ecc_inval)
    icm_icd_ecc_addr <= r3_addr
    icm_icd_ecc_way <= r3_way
    ecc_fp <= (r3_loaded_l2 & an_ac_reld_ecc_err_l2)
    icm_icd_iu3_ecc_fp_cancel <= ecc_fp
    icm_ics_iu3_ecc_fp_cancel <= (ecc_fp.replicate(1) & reld_r3_tid)
    ic_bp_iu3_ecc_err <= (r3_loaded_l2 & an_ac_reld_ecc_err_ue_l2)
    ic_perf_t0_event <= perf_event_l2
    _siv_16 = cat(
      bp_config_latch_scout, an_ac_reld_data_vld_latch_scout, an_ac_reld_core_tag_latch_scout,
      an_ac_reld_qw_latch_scout, reld_data_latch_scout, an_ac_reld_ecc_err_latch_scout,
      an_ac_reld_ecc_err_ue_latch_scout, reld_r1_val_latch_scout, reld_r1_qw_latch_scout,
      reld_r2_val_latch_scout, reld_r2_qw_latch_scout, r2_crit_qw_latch_scout,
      reld_r3_val_latch_scout, r3_loaded_latch_scout, request_latch_scout, req_ctag_latch_scout,
      req_ra_latch_scout, req_wimge_latch_scout, req_userdef_latch_scout, iu3_miss_match_latch_scout,
      xhdl21_gen_sm_0_miss_tid_sm_latch_scout, xhdl21_gen_sm_1_miss_tid_sm_latch_scout,
      xhdl21_gen_sm_0_miss_count_latch_scout, xhdl21_gen_sm_1_miss_count_latch_scout,
      miss_flush_occurred_latch_scout, miss_flushed_latch_scout, miss_inval_latch_scout,
      miss_block_fp_latch_scout, miss_ecc_err_latch_scout, miss_ecc_err_ue_latch_scout,
      miss_wrote_dir_latch_scout, miss_need_hold_latch_scout, xhdl22_gen_0_miss_addr_real_latch_scout,
      xhdl22_gen_1_miss_addr_real_latch_scout, xhdl22_gen_0_miss_addr_eff_latch_scout,
      xhdl22_gen_1_miss_addr_eff_latch_scout, xhdl22_gen_0_miss_ci_latch_scout,
      xhdl22_gen_1_miss_ci_latch_scout, xhdl22_gen_0_miss_endian_latch_scout,
      xhdl22_gen_1_miss_endian_latch_scout, xhdl22_gen_0_miss_2ucode_latch_scout,
      xhdl22_gen_1_miss_2ucode_latch_scout, xhdl22_gen_0_miss_2ucode_type_latch_scout,
      xhdl22_gen_1_miss_2ucode_type_latch_scout, xhdl22_gen_0_miss_way_latch_scout,
      xhdl22_gen_1_miss_way_latch_scout, lru_write_next_cycle_latch_scout, lru_write_latch_scout,
      miss_prefetch_perf_latch_scout, xhdl23_t_0_perf_event_latch_scout
    )
    siv <= cat(_siv_16, scan_in)
    scan_out <= spr_ic_cls_latch_scout
    genblk5_miss_sm_loop_0_miss_sm_new_miss <= new_miss_3_3
    genblk5_miss_sm_loop_0_miss_sm_miss_ci_l2 <= xhdl22_gen_0_miss_ci_latch_dout
    genblk5_miss_sm_loop_0_miss_sm_reld_r1_val_l2 <= reld_r1_val_latch_dout[1]
    genblk5_miss_sm_loop_0_miss_sm_ecc_err <= (new_ecc_err[1] | miss_ecc_err_l2[1])
    genblk5_miss_sm_loop_0_miss_sm_ecc_err_ue <= (new_ecc_err_ue[1] | miss_ecc_err_ue_l2[1])
    genblk5_miss_sm_loop_0_miss_sm_iu2_flush <= ics_icm_iu2_flush
    genblk5_miss_sm_loop_0_miss_sm_miss_flushed_l2 <= miss_flushed_latch_dout[1]
    genblk5_miss_sm_loop_0_miss_sm_miss_inval_l2 <= miss_inval_latch_dout[1]
    genblk5_miss_sm_loop_0_miss_sm_miss_tid_sm_l2 <= xhdl21_gen_sm_0_miss_tid_sm_latch_dout
    genblk5_miss_sm_loop_0_miss_sm_last_data <= last_data_3_3
    genblk5_miss_sm_loop_1_miss_sm_new_miss <= new_miss_2_2
    genblk5_miss_sm_loop_1_miss_sm_miss_ci_l2 <= xhdl22_gen_1_miss_ci_latch_dout
    genblk5_miss_sm_loop_1_miss_sm_reld_r1_val_l2 <= reld_r1_val_latch_dout[0]
    genblk5_miss_sm_loop_1_miss_sm_ecc_err <= (new_ecc_err[0] | miss_ecc_err_l2[0])
    genblk5_miss_sm_loop_1_miss_sm_ecc_err_ue <= (new_ecc_err_ue[0] | miss_ecc_err_ue_l2[0])
    genblk5_miss_sm_loop_1_miss_sm_iu2_flush <= ics_icm_iu2_flush
    genblk5_miss_sm_loop_1_miss_sm_miss_flushed_l2 <= miss_flushed_latch_dout[0]
    genblk5_miss_sm_loop_1_miss_sm_miss_inval_l2 <= miss_inval_latch_dout[0]
    genblk5_miss_sm_loop_1_miss_sm_miss_tid_sm_l2 <= xhdl21_gen_sm_1_miss_tid_sm_latch_dout
    genblk5_miss_sm_loop_1_miss_sm_last_data <= last_data_2_2
    genblk5_miss_sm_loop_2_miss_sm_new_miss <= lit(0, width: 1)
    genblk5_miss_sm_loop_2_miss_sm_miss_ci_l2 <= lit(0, width: 1)
    genblk5_miss_sm_loop_2_miss_sm_reld_r1_val_l2 <= lit(0, width: 1)
    genblk5_miss_sm_loop_2_miss_sm_ecc_err <= lit(0, width: 1)
    genblk5_miss_sm_loop_2_miss_sm_ecc_err_ue <= lit(0, width: 1)
    genblk5_miss_sm_loop_2_miss_sm_iu2_flush <= lit(0, width: 1)
    genblk5_miss_sm_loop_2_miss_sm_miss_flushed_l2 <= lit(0, width: 1)
    genblk5_miss_sm_loop_2_miss_sm_miss_inval_l2 <= lit(0, width: 1)
    genblk5_miss_sm_loop_2_miss_sm_miss_tid_sm_l2 <= lit(32, width: 6)
    genblk5_miss_sm_loop_2_miss_sm_last_data <= lit(0, width: 1)
    genblk5_miss_sm_loop_3_miss_sm_new_miss <= lit(0, width: 1)
    genblk5_miss_sm_loop_3_miss_sm_miss_ci_l2 <= lit(0, width: 1)
    genblk5_miss_sm_loop_3_miss_sm_reld_r1_val_l2 <= lit(0, width: 1)
    genblk5_miss_sm_loop_3_miss_sm_ecc_err <= lit(0, width: 1)
    genblk5_miss_sm_loop_3_miss_sm_ecc_err_ue <= lit(0, width: 1)
    genblk5_miss_sm_loop_3_miss_sm_iu2_flush <= lit(0, width: 1)
    genblk5_miss_sm_loop_3_miss_sm_miss_flushed_l2 <= lit(0, width: 1)
    genblk5_miss_sm_loop_3_miss_sm_miss_inval_l2 <= lit(0, width: 1)
    genblk5_miss_sm_loop_3_miss_sm_miss_tid_sm_l2 <= lit(32, width: 6)
    genblk5_miss_sm_loop_3_miss_sm_last_data <= lit(0, width: 1)
    br_decode0_instruction <= reld_data_l2[127..96]
    br_decode0_instruction_next <= reld_data_l2[95..64]
    branch_decode0 <= br_decode0_branch_decode
    br_decode0_bp_bc_en <= bp_config_l2[3]
    br_decode0_bp_bclr_en <= bp_config_l2[2]
    br_decode0_bp_bcctr_en <= bp_config_l2[1]
    br_decode0_bp_sw_en <= bp_config_l2[0]
    br_decode1_instruction <= reld_data_l2[95..64]
    br_decode1_instruction_next <= reld_data_l2[63..32]
    branch_decode1 <= br_decode1_branch_decode
    br_decode1_bp_bc_en <= bp_config_l2[3]
    br_decode1_bp_bclr_en <= bp_config_l2[2]
    br_decode1_bp_bcctr_en <= bp_config_l2[1]
    br_decode1_bp_sw_en <= bp_config_l2[0]
    br_decode2_instruction <= reld_data_l2[63..32]
    br_decode2_instruction_next <= reld_data_l2[31..0]
    branch_decode2 <= br_decode2_branch_decode
    br_decode2_bp_bc_en <= bp_config_l2[3]
    br_decode2_bp_bclr_en <= bp_config_l2[2]
    br_decode2_bp_bcctr_en <= bp_config_l2[1]
    br_decode2_bp_sw_en <= bp_config_l2[0]
    br_decode3_instruction <= reld_data_l2[31..0]
    branch_decode3 <= br_decode3_branch_decode
    br_decode3_bp_bc_en <= bp_config_l2[3]
    br_decode3_bp_bclr_en <= bp_config_l2[2]
    br_decode3_bp_bcctr_en <= bp_config_l2[1]
    br_decode3_bp_sw_en <= bp_config_l2[0]
    spr_ic_cls_latch_scin <= bp_config_latch_scout[3]
    bp_config_latch_scin <= cat(bp_config_latch_scout[2..0], an_ac_reld_data_vld_latch_scout)
    an_ac_reld_data_vld_latch_scin <= an_ac_reld_core_tag_latch_scout[4]
    an_ac_reld_core_tag_latch_scin <= cat(an_ac_reld_core_tag_latch_scout[3..0], an_ac_reld_qw_latch_scout[1])
    an_ac_reld_qw_latch_scin <= cat(an_ac_reld_qw_latch_scout[0], reld_data_latch_scout[127])
    reld_r1_val_latch_scin <= cat(reld_r1_val_latch_scout[0], reld_r1_qw_latch_scout[1])
    reld_r1_qw_latch_scin <= cat(reld_r1_qw_latch_scout[0], reld_r2_val_latch_scout[1])
    reld_data_latch_scin <= cat(reld_data_latch_scout[126..0], an_ac_reld_ecc_err_latch_scout)
    reld_r2_val_latch_scin <= cat(reld_r2_val_latch_scout[0], reld_r2_qw_latch_scout[1])
    reld_r2_qw_latch_scin <= cat(reld_r2_qw_latch_scout[0], r2_crit_qw_latch_scout)
    r2_crit_qw_latch_scin <= reld_r3_val_latch_scout[1]
    reld_r3_val_latch_scin <= cat(reld_r3_val_latch_scout[0], r3_loaded_latch_scout)
    r3_loaded_latch_scin <= request_latch_scout
    an_ac_reld_ecc_err_latch_scin <= an_ac_reld_ecc_err_ue_latch_scout
    an_ac_reld_ecc_err_ue_latch_scin <= reld_r1_val_latch_scout[1]
    request_latch_scin <= req_ctag_latch_scout[1]
    req_ctag_latch_scin <= cat(req_ctag_latch_scout[0], req_ra_latch_scout[37])
    req_ra_latch_scin <= cat(req_ra_latch_scout[36..0], req_wimge_latch_scout[4])
    req_wimge_latch_scin <= cat(req_wimge_latch_scout[3..0], req_userdef_latch_scout[3])
    req_userdef_latch_scin <= cat(req_userdef_latch_scout[2..0], iu3_miss_match_latch_scout)
    iu3_miss_match_latch_scin <= xhdl21_gen_sm_0_miss_tid_sm_latch_scout[5]
    xhdl21_gen_sm_0_miss_tid_sm_latch_scin <= cat(xhdl21_gen_sm_0_miss_tid_sm_latch_scout[4..0], xhdl21_gen_sm_1_miss_tid_sm_latch_scout[5])
    xhdl21_gen_sm_0_miss_tid_sm_latch_din <= genblk5_miss_sm_loop_0_miss_sm_miss_tid_sm_d
    xhdl21_gen_sm_0_miss_count_latch_scin <= cat(xhdl21_gen_sm_0_miss_count_latch_scout[1..0], xhdl21_gen_sm_1_miss_count_latch_scout[2])
    xhdl21_gen_sm_0_miss_count_latch_din <= miss_count_d_5_3
    xhdl21_gen_sm_1_miss_tid_sm_latch_scin <= cat(xhdl21_gen_sm_1_miss_tid_sm_latch_scout[4..0], xhdl21_gen_sm_0_miss_count_latch_scout[2])
    xhdl21_gen_sm_1_miss_tid_sm_latch_din <= genblk5_miss_sm_loop_1_miss_sm_miss_tid_sm_d
    xhdl21_gen_sm_1_miss_count_latch_scin <= cat(xhdl21_gen_sm_1_miss_count_latch_scout[1..0], miss_flush_occurred_latch_scout[1])
    xhdl21_gen_sm_1_miss_count_latch_din <= miss_count_d_2_0
    miss_flush_occurred_latch_scin <= cat(miss_flush_occurred_latch_scout[0], miss_flushed_latch_scout[1])
    miss_flushed_latch_scin <= cat(miss_flushed_latch_scout[0], miss_inval_latch_scout[1])
    miss_flushed_latch_din <= cat(miss_flushed_d_3_3, miss_flushed_d_2_2)
    miss_inval_latch_scin <= cat(miss_inval_latch_scout[0], miss_block_fp_latch_scout[1])
    miss_inval_latch_din <= cat(miss_inval_d_3_3, miss_inval_d_2_2)
    miss_block_fp_latch_scin <= cat(miss_block_fp_latch_scout[0], miss_ecc_err_latch_scout[1])
    miss_ecc_err_latch_scin <= cat(miss_ecc_err_latch_scout[0], miss_ecc_err_ue_latch_scout[1])
    miss_ecc_err_ue_latch_scin <= cat(miss_ecc_err_ue_latch_scout[0], miss_wrote_dir_latch_scout[1])
    miss_wrote_dir_latch_scin <= cat(miss_wrote_dir_latch_scout[0], miss_need_hold_latch_scout[1])
    miss_need_hold_latch_scin <= cat(miss_need_hold_latch_scout[0], xhdl22_gen_0_miss_addr_real_latch_scout[39])
    xhdl22_gen_0_miss_addr_real_latch_act <= miss_act_1_1
    xhdl22_gen_0_miss_addr_real_latch_scin <= cat(
      xhdl22_gen_0_miss_addr_real_latch_scout[38..0], xhdl22_gen_1_miss_addr_real_latch_scout[39]
    )
    xhdl22_gen_0_miss_addr_real_latch_din <= icd_icm_addr_real
    xhdl22_gen_0_miss_addr_eff_latch_act <= miss_act_1_1
    xhdl22_gen_0_miss_addr_eff_latch_scin <= cat(xhdl22_gen_0_miss_addr_eff_latch_scout[8..0], xhdl22_gen_1_miss_addr_eff_latch_scout[9])
    xhdl22_gen_0_miss_addr_eff_latch_din <= icd_icm_addr_eff
    xhdl22_gen_0_miss_ci_latch_act <= miss_act_1_1
    xhdl22_gen_0_miss_ci_latch_scin <= xhdl22_gen_1_miss_ci_latch_scout
    xhdl22_gen_0_miss_ci_latch_din <= miss_ci_d_3_3
    xhdl22_gen_0_miss_endian_latch_act <= miss_act_1_1
    xhdl22_gen_0_miss_endian_latch_scin <= xhdl22_gen_1_miss_endian_latch_scout
    xhdl22_gen_0_miss_endian_latch_din <= miss_endian_d_1_1
    xhdl22_gen_0_miss_2ucode_latch_act <= miss_act_1_1
    xhdl22_gen_0_miss_2ucode_latch_scin <= xhdl22_gen_1_miss_2ucode_latch_scout
    xhdl22_gen_0_miss_2ucode_latch_din <= icd_icm_2ucode
    xhdl22_gen_0_miss_2ucode_type_latch_act <= miss_act_1_1
    xhdl22_gen_0_miss_2ucode_type_latch_scin <= xhdl22_gen_1_miss_2ucode_type_latch_scout
    xhdl22_gen_0_miss_2ucode_type_latch_din <= icd_icm_2ucode_type
    xhdl22_gen_0_miss_way_latch_scin <= cat(xhdl22_gen_0_miss_way_latch_scout[2..0], xhdl22_gen_1_miss_way_latch_scout[3])
    xhdl22_gen_0_miss_way_latch_din <= miss_way_d_7_4
    xhdl22_gen_1_miss_addr_real_latch_act <= miss_act_0_0
    xhdl22_gen_1_miss_addr_real_latch_scin <= cat(xhdl22_gen_1_miss_addr_real_latch_scout[38..0], xhdl22_gen_0_miss_addr_eff_latch_scout[9])
    xhdl22_gen_1_miss_addr_real_latch_din <= icd_icm_addr_real
    xhdl22_gen_1_miss_addr_eff_latch_act <= miss_act_0_0
    xhdl22_gen_1_miss_addr_eff_latch_scin <= cat(xhdl22_gen_1_miss_addr_eff_latch_scout[8..0], xhdl22_gen_0_miss_ci_latch_scout)
    xhdl22_gen_1_miss_addr_eff_latch_din <= icd_icm_addr_eff
    xhdl22_gen_1_miss_ci_latch_act <= miss_act_0_0
    xhdl22_gen_1_miss_ci_latch_scin <= xhdl22_gen_0_miss_endian_latch_scout
    xhdl22_gen_1_miss_ci_latch_din <= miss_ci_d_2_2
    xhdl22_gen_1_miss_endian_latch_act <= miss_act_0_0
    xhdl22_gen_1_miss_endian_latch_scin <= xhdl22_gen_0_miss_2ucode_latch_scout
    xhdl22_gen_1_miss_endian_latch_din <= miss_endian_d_0_0
    xhdl22_gen_1_miss_2ucode_latch_act <= miss_act_0_0
    xhdl22_gen_1_miss_2ucode_latch_scin <= xhdl22_gen_0_miss_2ucode_type_latch_scout
    xhdl22_gen_1_miss_2ucode_latch_din <= icd_icm_2ucode
    xhdl22_gen_1_miss_2ucode_type_latch_act <= miss_act_0_0
    xhdl22_gen_1_miss_2ucode_type_latch_scin <= xhdl22_gen_0_miss_way_latch_scout[3]
    xhdl22_gen_1_miss_2ucode_type_latch_din <= icd_icm_2ucode_type
    xhdl22_gen_1_miss_way_latch_scin <= cat(xhdl22_gen_1_miss_way_latch_scout[2..0], lru_write_next_cycle_latch_scout[1])
    xhdl22_gen_1_miss_way_latch_din <= miss_way_d_3_0
    lru_write_next_cycle_latch_scin <= cat(lru_write_next_cycle_latch_scout[0], lru_write_latch_scout[1])
    lru_write_latch_scin <= cat(lru_write_latch_scout[0], miss_prefetch_perf_latch_scout)
    xhdl23_t_0_perf_event_latch_scin <= cat(xhdl23_t_0_perf_event_latch_scout[1..0], scan_in)
    perf_event_l2 <= xhdl23_t_0_perf_event_latch_dout
    miss_prefetch_perf_latch_scin <= xhdl23_t_0_perf_event_latch_scout[2]
    iu2_flush <= cat(ics_icm_iu2_flush, ics_icm_iu2_flush, lit(0, width: 2))
    _new_miss_2_2_17 = (((icd_icm_prefetch & (~icd_icm_wimge[3])) & (~icd_icm_wimge[1])) | (~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5]))
    new_miss_2_2 <= ((icd_icm_miss & icd_icm_tid) & _new_miss_2_2_17)
    new_miss_3_3 <= ((icd_icm_miss & icd_icm_tid) & (~icd_icm_prefetch))
    new_miss <= cat(new_miss_3_3, new_miss_2_2, lit(0, width: 2))
    last_data_2_2 <= (xhdl21_gen_sm_1_miss_count_latch_dout == lit(0, width: 3))
    last_data_3_3 <= (xhdl21_gen_sm_0_miss_count_latch_dout == lit(0, width: 3))
    last_data <= cat(last_data_3_3, last_data_2_2, lit(0, width: 2))
    ecc_err_3_2 <= (new_ecc_err | miss_ecc_err_l2)
    ecc_err <= cat(ecc_err_3_2, lit(0, width: 2))
    ecc_err_ue_3_2 <= (new_ecc_err_ue | miss_ecc_err_ue_l2)
    ecc_err_ue <= cat(ecc_err_ue_3_2, lit(0, width: 2))
    reld_r1_val_l2 <= cat(reld_r1_val_latch_dout, lit(0, width: 2))
    miss_flushed_d_2_2 <= mux((genblk5_miss_sm_loop_1_miss_sm_reset_state == lit(1, width: 1)), lit(0, width: 1), mux((set_flushed_0_0 == lit(1, width: 1)), lit(1, width: 1), miss_flushed_latch_dout[0]))
    miss_flushed_d_3_3 <= mux((genblk5_miss_sm_loop_0_miss_sm_reset_state == lit(1, width: 1)), lit(0, width: 1), mux((set_flushed_1_1 == lit(1, width: 1)), lit(1, width: 1), miss_flushed_latch_dout[1]))
    miss_flushed_d <= cat(miss_flushed_d_3_3, miss_flushed_d_2_2, lit(0, width: 2))
    miss_inval_d_2_2 <= mux((genblk5_miss_sm_loop_1_miss_sm_reset_state == lit(1, width: 1)), lit(0, width: 1), mux((set_invalidated_0_0 == lit(1, width: 1)), lit(1, width: 1), miss_inval_latch_dout[0]))
    miss_inval_d_3_3 <= mux((genblk5_miss_sm_loop_0_miss_sm_reset_state == lit(1, width: 1)), lit(0, width: 1), mux((set_invalidated_1_1 == lit(1, width: 1)), lit(1, width: 1), miss_inval_latch_dout[1]))
    miss_inval_d <= cat(miss_inval_d_3_3, miss_inval_d_2_2, lit(0, width: 2))
    miss_ci_d_2_2 <= icd_icm_wimge[3]
    miss_ci_d_3_3 <= icd_icm_wimge[3]
    miss_ci_d <= cat(miss_ci_d_3_3, miss_ci_d_2_2, lit(0, width: 2))
    miss_flushed_l2 <= cat(miss_flushed_latch_dout, lit(0, width: 2))
    miss_inval_l2 <= cat(miss_inval_latch_dout, lit(0, width: 2))
    miss_ci_l2 <= cat(xhdl22_gen_0_miss_ci_latch_dout, xhdl22_gen_1_miss_ci_latch_dout, lit(0, width: 2))
    miss_tid_sm_l2 <= cat(
      xhdl21_gen_sm_0_miss_tid_sm_latch_dout, xhdl21_gen_sm_1_miss_tid_sm_latch_dout,
      lit(1, width: 1), lit(0, width: 5), lit(1, width: 1), lit(0, width: 5)
    )
    iu0_ifar <= cat(ics_icm_iu0_t0_ifar, ics_icm_iu0_t0_ifar)
    default_reld_act_v_0_0 <= (~xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5])
    default_reld_act_v_1_1 <= (~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5])
    default_reld_act_v <= cat(default_reld_act_v_1_1, default_reld_act_v_0_0)
    reld_r0_tag_0_0 <= (an_ac_reld_core_tag_l2[1..0] == xhdl3_gen_reld_tag_1_index)
    reld_r0_tag_1_1 <= (an_ac_reld_core_tag_l2[1..0] == xhdl3_gen_reld_tag_0_index)
    reld_r0_tag <= cat(reld_r0_tag_1_1, reld_r0_tag_0_0)
    _miss_count_d_2_0_18 = (genblk5_miss_sm_loop_1_miss_sm_request_tag | (xhdl21_gen_sm_1_miss_tid_sm_latch_dout[0] & (new_ecc_err[0] | miss_ecc_err_l2[0])))
    _miss_count_d_2_0_19 = mux((xhdl21_gen_sm_1_miss_tid_sm_latch_dout[2] == lit(1, width: 1)), (xhdl21_gen_sm_1_miss_count_latch_dout - lit(1, width: 3)), xhdl21_gen_sm_1_miss_count_latch_dout)
    miss_count_d_2_0 <= mux((_miss_count_d_2_0_18 == lit(1, width: 1)), cat(spr_ic_cls_l2, lit(3, width: 2)), _miss_count_d_2_0_19)
    _miss_count_d_5_3_20 = (genblk5_miss_sm_loop_0_miss_sm_request_tag | (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[0] & (new_ecc_err[1] | miss_ecc_err_l2[1])))
    _miss_count_d_5_3_21 = mux((xhdl21_gen_sm_0_miss_tid_sm_latch_dout[2] == lit(1, width: 1)), (xhdl21_gen_sm_0_miss_count_latch_dout - lit(1, width: 3)), xhdl21_gen_sm_0_miss_count_latch_dout)
    miss_count_d_5_3 <= mux((_miss_count_d_5_3_20 == lit(1, width: 1)), cat(spr_ic_cls_l2, lit(3, width: 2)), _miss_count_d_5_3_21)
    miss_count_d <= cat(miss_count_d_5_3, miss_count_d_2_0)
    no_data_0_0 <= (xhdl21_gen_sm_1_miss_count_latch_dout == cat(spr_ic_cls_l2, lit(3, width: 2)))
    no_data_1_1 <= (xhdl21_gen_sm_0_miss_count_latch_dout == cat(spr_ic_cls_l2, lit(3, width: 2)))
    no_data <= cat(no_data_1_1, no_data_0_0)
    miss_act_0_0 <= ((xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5] & icd_icm_any_iu2_valid) & icd_icm_tid)
    miss_act_1_1 <= ((xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5] & icd_icm_any_iu2_valid) & icd_icm_tid)
    miss_act <= cat(miss_act_1_1, miss_act_0_0)
    miss_addr_real_d <= cat(icd_icm_addr_real, icd_icm_addr_real)
    miss_addr_eff_d <= cat(icd_icm_addr_eff, icd_icm_addr_eff)
    miss_endian_d_0_0 <= icd_icm_wimge[0]
    miss_endian_d_1_1 <= icd_icm_wimge[0]
    miss_endian_d <= cat(miss_endian_d_1_1, miss_endian_d_0_0)
    miss_2ucode_d <= cat(icd_icm_2ucode, icd_icm_2ucode)
    miss_2ucode_type_d <= cat(icd_icm_2ucode_type, icd_icm_2ucode_type)
    _set_flush_occurred_0_0_22 = (((iu_flush | br_iu_redirect) | bp_ic_iu4_redirect) & (~xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5]))
    set_flush_occurred_0_0 <= (_set_flush_occurred_0_0_22 & (~xhdl21_gen_sm_1_miss_tid_sm_latch_dout[4]))
    _set_flush_occurred_1_1_23 = (((iu_flush | br_iu_redirect) | bp_ic_iu4_redirect) & (~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5]))
    set_flush_occurred_1_1 <= (_set_flush_occurred_1_1_23 & (~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[4]))
    set_flush_occurred <= cat(set_flush_occurred_1_1, set_flush_occurred_0_0)
    miss_flush_occurred_d_0_0 <= mux((genblk5_miss_sm_loop_1_miss_sm_reset_state == lit(1, width: 1)), lit(0, width: 1), mux((set_flush_occurred_0_0 == lit(1, width: 1)), lit(1, width: 1), miss_flush_occurred_l2[0]))
    miss_flush_occurred_d_1_1 <= mux((genblk5_miss_sm_loop_0_miss_sm_reset_state == lit(1, width: 1)), lit(0, width: 1), mux((set_flush_occurred_1_1 == lit(1, width: 1)), lit(1, width: 1), miss_flush_occurred_l2[1]))
    miss_flush_occurred_d <= cat(miss_flush_occurred_d_1_1, miss_flush_occurred_d_0_0)
    flush_addr_outside_range_0_0 <= (ics_icm_iu0_t0_ifar != cat(xhdl22_gen_1_miss_addr_eff_latch_dout[5..0], xhdl22_gen_1_miss_addr_real_latch_dout[9]))
    flush_addr_outside_range_1_1 <= (ics_icm_iu0_t0_ifar != cat(xhdl22_gen_0_miss_addr_eff_latch_dout[5..0], xhdl22_gen_0_miss_addr_real_latch_dout[9]))
    flush_addr_outside_range <= cat(flush_addr_outside_range_1_1, flush_addr_outside_range_0_0)
    _set_flushed_0_0_24 = ((xhdl21_gen_sm_1_miss_tid_sm_latch_dout[3] & no_data_0_0) | xhdl21_gen_sm_1_miss_tid_sm_latch_dout[0])
    set_flushed_0_0 <= (((miss_flush_occurred_l2[0] & flush_addr_outside_range_0_0) & reld_r1_val_latch_dout[0]) & _set_flushed_0_0_24)
    _set_flushed_1_1_25 = ((xhdl21_gen_sm_0_miss_tid_sm_latch_dout[3] & no_data_1_1) | xhdl21_gen_sm_0_miss_tid_sm_latch_dout[0])
    set_flushed_1_1 <= (((miss_flush_occurred_l2[1] & flush_addr_outside_range_1_1) & reld_r1_val_latch_dout[1]) & _set_flushed_1_1_25)
    set_flushed <= cat(set_flushed_1_1, set_flushed_0_0)
    _set_invalidated_0_0_26 = ((inval_equal[0] & (~xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5])) & (~xhdl21_gen_sm_1_miss_tid_sm_latch_dout[4]))
    set_invalidated_0_0 <= (_set_invalidated_0_0_26 & (~xhdl22_gen_1_miss_ci_latch_dout))
    _set_invalidated_1_1_27 = ((inval_equal[1] & (~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5])) & (~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[4]))
    set_invalidated_1_1 <= (_set_invalidated_1_1_27 & (~xhdl22_gen_0_miss_ci_latch_dout))
    set_invalidated <= cat(set_invalidated_1_1, set_invalidated_0_0)
    sent_fp_0_0 <= ((r3_loaded_l2 & (~an_ac_reld_ecc_err_l2)) & reld_r3_val_l2[0])
    sent_fp_1_1 <= ((r3_loaded_l2 & (~an_ac_reld_ecc_err_l2)) & reld_r3_val_l2[1])
    sent_fp <= cat(sent_fp_1_1, sent_fp_0_0)
    _set_block_fp_0_0_28 = (ics_icm_iu2_flush & (~(xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5] | xhdl21_gen_sm_1_miss_tid_sm_latch_dout[4])))
    _set_block_fp_0_0_29 = (((icd_icm_prefetch & new_miss_2_2) & xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5]) & genblk5_miss_sm_loop_1_miss_sm_miss_tid_sm_d[3])
    set_block_fp_0_0 <= ((sent_fp_0_0 | _set_block_fp_0_0_28) | _set_block_fp_0_0_29)
    _set_block_fp_1_1_30 = (ics_icm_iu2_flush & (~(xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5] | xhdl21_gen_sm_0_miss_tid_sm_latch_dout[4])))
    _set_block_fp_1_1_31 = (((icd_icm_prefetch & new_miss_3_3) & xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5]) & genblk5_miss_sm_loop_0_miss_sm_miss_tid_sm_d[3])
    set_block_fp_1_1 <= ((sent_fp_1_1 | _set_block_fp_1_1_30) | _set_block_fp_1_1_31)
    set_block_fp <= cat(set_block_fp_1_1, set_block_fp_0_0)
    miss_block_fp_d_0_0 <= mux((genblk5_miss_sm_loop_1_miss_sm_reset_state == lit(1, width: 1)), lit(0, width: 1), mux((set_block_fp_0_0 == lit(1, width: 1)), lit(1, width: 1), miss_block_fp_l2[0]))
    miss_block_fp_d_1_1 <= mux((genblk5_miss_sm_loop_0_miss_sm_reset_state == lit(1, width: 1)), lit(0, width: 1), mux((set_block_fp_1_1 == lit(1, width: 1)), lit(1, width: 1), miss_block_fp_l2[1]))
    miss_block_fp_d <= cat(miss_block_fp_d_1_1, miss_block_fp_d_0_0)
    miss_ecc_err_d_0_0 <= mux(((xhdl21_gen_sm_1_miss_tid_sm_latch_dout[3] & no_data_0_0) == lit(1, width: 1)), lit(0, width: 1), mux((new_ecc_err[0] == lit(1, width: 1)), lit(1, width: 1), miss_ecc_err_l2[0]))
    miss_ecc_err_d_1_1 <= mux(((xhdl21_gen_sm_0_miss_tid_sm_latch_dout[3] & no_data_1_1) == lit(1, width: 1)), lit(0, width: 1), mux((new_ecc_err[1] == lit(1, width: 1)), lit(1, width: 1), miss_ecc_err_l2[1]))
    miss_ecc_err_d <= cat(miss_ecc_err_d_1_1, miss_ecc_err_d_0_0)
    miss_ecc_err_ue_d_0_0 <= mux(((xhdl21_gen_sm_1_miss_tid_sm_latch_dout[3] & no_data_0_0) == lit(1, width: 1)), lit(0, width: 1), mux((new_ecc_err_ue[0] == lit(1, width: 1)), an_ac_reld_ecc_err_ue_l2, miss_ecc_err_ue_l2[0]))
    miss_ecc_err_ue_d_1_1 <= mux(((xhdl21_gen_sm_0_miss_tid_sm_latch_dout[3] & no_data_1_1) == lit(1, width: 1)), lit(0, width: 1), mux((new_ecc_err_ue[1] == lit(1, width: 1)), an_ac_reld_ecc_err_ue_l2, miss_ecc_err_ue_l2[1]))
    miss_ecc_err_ue_d <= cat(miss_ecc_err_ue_d_1_1, miss_ecc_err_ue_d_0_0)
    addr_equal_0_0 <= ((icd_icm_addr_real[39..5] == xhdl22_gen_1_miss_addr_real_latch_dout[39..5]) & (spr_ic_cls_l2 | (icd_icm_addr_real[4] == xhdl22_gen_1_miss_addr_real_latch_dout[4])))
    addr_equal_1_1 <= ((icd_icm_addr_real[39..5] == xhdl22_gen_0_miss_addr_real_latch_dout[39..5]) & (spr_ic_cls_l2 | (icd_icm_addr_real[4] == xhdl22_gen_0_miss_addr_real_latch_dout[4])))
    addr_equal <= cat(addr_equal_1_1, addr_equal_0_0)
    addr_match_tag_0_0 <= (addr_equal_0_0 & (~xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5]))
    addr_match_tag_1_1 <= (addr_equal_1_1 & (~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5]))
    addr_match_tag <= cat(addr_match_tag_1_1, addr_match_tag_0_0)
    _iu0_inval_match_0_0_32 = (ics_icm_iu0_inval & (ics_icm_iu0_inval_addr[6..1] == xhdl22_gen_1_miss_addr_real_latch_dout[10..5]))
    iu0_inval_match_0_0 <= (_iu0_inval_match_0_0_32 & (spr_ic_cls_l2 | (ics_icm_iu0_inval_addr[0] == xhdl22_gen_1_miss_addr_real_latch_dout[4])))
    _iu0_inval_match_1_1_33 = (ics_icm_iu0_inval & (ics_icm_iu0_inval_addr[6..1] == xhdl22_gen_0_miss_addr_real_latch_dout[10..5]))
    iu0_inval_match_1_1 <= (_iu0_inval_match_1_1_33 & (spr_ic_cls_l2 | (ics_icm_iu0_inval_addr[0] == xhdl22_gen_0_miss_addr_real_latch_dout[4])))
    iu0_inval_match <= cat(iu0_inval_match_1_1, iu0_inval_match_0_0)
    miss_wrote_dir_d_0_0 <= mux((genblk5_miss_sm_loop_1_miss_sm_reset_state == lit(1, width: 1)), lit(0, width: 1), (dir_write_no_block[0] | miss_wrote_dir_l2[0]))
    miss_wrote_dir_d_1_1 <= mux((genblk5_miss_sm_loop_0_miss_sm_reset_state == lit(1, width: 1)), lit(0, width: 1), (dir_write_no_block[1] | miss_wrote_dir_l2[1]))
    miss_wrote_dir_d <= cat(miss_wrote_dir_d_1_1, miss_wrote_dir_d_0_0)
    _miss_need_hold_d_0_0_34 = ((new_miss_3_3 & xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5]) & (~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5]))
    miss_need_hold_d_0_0 <= mux(((ics_icm_iu2_flush | genblk5_miss_sm_loop_1_miss_sm_reset_state) == lit(1, width: 1)), lit(0, width: 1), mux((_miss_need_hold_d_0_0_34 == lit(1, width: 1)), lit(1, width: 1), miss_need_hold_l2[0]))
    _miss_need_hold_d_1_1_35 = (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5] | ((~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5]) & (~xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5])))
    _miss_need_hold_d_1_1_36 = mux(((new_miss_3_3 & _miss_need_hold_d_1_1_35) == lit(1, width: 1)), lit(1, width: 1), miss_need_hold_l2[1])
    miss_need_hold_d_1_1 <= mux((ics_icm_iu2_flush == lit(1, width: 1)), lit(0, width: 1), _miss_need_hold_d_1_1_36)
    miss_need_hold_d <= cat(miss_need_hold_d_1_1, miss_need_hold_d_0_0)
    req_ctag_d_0_0 <= (new_miss_2_2 | new_miss_2_2)
    req_ctag_d <= cat(lit(0, width: 1), req_ctag_d_0_0)
    r0_crit_qw_0_0 <= (an_ac_reld_qw_l2 == xhdl22_gen_1_miss_addr_real_latch_dout[3..2])
    r0_crit_qw_1_1 <= (an_ac_reld_qw_l2 == xhdl22_gen_0_miss_addr_real_latch_dout[3..2])
    r0_crit_qw <= cat(r0_crit_qw_1_1, r0_crit_qw_0_0)
    r1_crit_qw_0_0 <= (reld_r1_qw_l2 == xhdl22_gen_1_miss_addr_real_latch_dout[3..2])
    r1_crit_qw_1_1 <= (reld_r1_qw_l2 == xhdl22_gen_0_miss_addr_real_latch_dout[3..2])
    r1_crit_qw <= cat(r1_crit_qw_1_1, r1_crit_qw_0_0)
    _select_lru_0_0_37 = (((~xhdl22_gen_1_miss_ci_latch_dout) & reld_r1_val_latch_dout[0]) & (xhdl21_gen_sm_1_miss_tid_sm_latch_dout[3] & no_data_0_0))
    select_lru_0_0 <= ((_select_lru_0_0_37 & (~miss_flushed_latch_dout[0])) & (~miss_inval_latch_dout[0]))
    _select_lru_1_1_38 = (((~xhdl22_gen_0_miss_ci_latch_dout) & reld_r1_val_latch_dout[1]) & (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[3] & no_data_1_1))
    select_lru_1_1 <= ((_select_lru_1_1_38 & (~miss_flushed_latch_dout[1])) & (~miss_inval_latch_dout[1]))
    select_lru <= cat(select_lru_1_1, select_lru_0_0)
    _lru_valid_0_0_39 = ((xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5] | xhdl21_gen_sm_1_miss_tid_sm_latch_dout[4]) | (xhdl21_gen_sm_1_miss_tid_sm_latch_dout[3] & no_data_0_0))
    _lru_valid_0_0_40 = (((_lru_valid_0_0_39 | miss_flushed_latch_dout[0]) | miss_inval_latch_dout[0]) | xhdl22_gen_1_miss_ci_latch_dout)
    lru_valid_0_0 <= (~_lru_valid_0_0_40)
    _lru_valid_1_1_41 = ((xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5] | xhdl21_gen_sm_0_miss_tid_sm_latch_dout[4]) | (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[3] & no_data_1_1))
    _lru_valid_1_1_42 = (((_lru_valid_1_1_41 | miss_flushed_latch_dout[1]) | miss_inval_latch_dout[1]) | xhdl22_gen_0_miss_ci_latch_dout)
    lru_valid_1_1 <= (~_lru_valid_1_1_42)
    lru_valid <= cat(lru_valid_1_1, lru_valid_0_0)
    row_match_0_0 <= ((lru_valid_0_0 & (lru_addr[6..1] == xhdl22_gen_1_miss_addr_real_latch_dout[10..5])) & (spr_ic_cls_l2 | (lru_addr[0] == xhdl22_gen_1_miss_addr_real_latch_dout[4])))
    row_match_1_1 <= ((lru_valid_1_1 & (lru_addr[6..1] == xhdl22_gen_0_miss_addr_real_latch_dout[10..5])) & (spr_ic_cls_l2 | (lru_addr[0] == xhdl22_gen_0_miss_addr_real_latch_dout[4])))
    row_match <= cat(row_match_1_1, row_match_0_0)
    select_lru_way_pt_0_0 <= (cat(row_lru[2], row_lru[0], row_match_way[0]) == lit(6, width: 3))
    select_lru_way_pt_1_1 <= (cat(row_lru[2], row_lru[0], row_match_way[1]) == lit(4, width: 3))
    select_lru_way_pt_2_2 <= (cat(row_lru[2], row_lru[1], row_match_way[2]) == lit(2, width: 3))
    select_lru_way_pt_3_3 <= (cat(row_lru[2], row_lru[1], row_match_way[3]) == lit(0, width: 3))
    select_lru_way_pt_4_4 <= (cat(row_lru[1], row_lru[0], row_match_way[3], row_match_way[0]) == lit(6, width: 4))
    select_lru_way_pt_5_5 <= (cat(row_lru[1], row_lru[0], row_match_way[2], row_match_way[0]) == lit(14, width: 4))
    select_lru_way_pt_6_6 <= (cat(row_lru[1], row_lru[0], row_match_way[3], row_match_way[1]) == lit(2, width: 4))
    select_lru_way_pt_7_7 <= (cat(row_lru[1], row_lru[0], row_match_way[2], row_match_way[1]) == lit(10, width: 4))
    select_lru_way_pt_8_8 <= (cat(row_lru[1], row_lru[0], row_match_way[2], row_match_way[1]) == lit(9, width: 4))
    select_lru_way_pt_9_9 <= (cat(row_lru[1], row_lru[0], row_match_way[2], row_match_way[0]) == lit(13, width: 4))
    select_lru_way_pt_10_10 <= (cat(row_lru[1], row_lru[0], row_match_way[3], row_match_way[1]) == lit(1, width: 4))
    select_lru_way_pt_11_11 <= (cat(row_lru[1], row_lru[0], row_match_way[3], row_match_way[0]) == lit(5, width: 4))
    select_lru_way_pt_12_12 <= (cat(row_lru[2], row_lru[0], row_match_way[3], row_match_way[2], row_match_way[1]) == lit(7, width: 5))
    select_lru_way_pt_13_13 <= (cat(row_lru[2], row_lru[0], row_match_way[3], row_match_way[2], row_match_way[0]) == lit(15, width: 5))
    select_lru_way_pt_14_14 <= (cat(row_lru[2], row_lru[1], row_match_way[3], row_match_way[1], row_match_way[0]) == lit(23, width: 5))
    select_lru_way_pt_15_15 <= (cat(row_lru[2], row_lru[1], row_match_way[2], row_match_way[1], row_match_way[0]) == lit(31, width: 5))
    select_lru_way_pt_16_16 <= (cat(row_lru[2], row_lru[1], row_match_way[3], row_match_way[1], row_match_way[0]) == lit(22, width: 5))
    select_lru_way_pt_17_17 <= (cat(row_lru[2], row_lru[1], row_match_way[2], row_match_way[1], row_match_way[0]) == lit(30, width: 5))
    select_lru_way_pt_18_18 <= (cat(row_lru[2], row_lru[1], row_match_way[3], row_match_way[1], row_match_way[0]) == lit(21, width: 5))
    select_lru_way_pt_19_19 <= (cat(row_lru[2], row_lru[1], row_match_way[2], row_match_way[1], row_match_way[0]) == lit(29, width: 5))
    select_lru_way_pt_20_20 <= (cat(row_lru[2], row_lru[0], row_match_way[3], row_match_way[2], row_match_way[1]) == lit(5, width: 5))
    select_lru_way_pt_21_21 <= (cat(row_lru[2], row_lru[0], row_match_way[3], row_match_way[2], row_match_way[0]) == lit(13, width: 5))
    select_lru_way_pt_22_22 <= (cat(row_lru[2], row_lru[0], row_match_way[3], row_match_way[2], row_match_way[1]) == lit(3, width: 5))
    select_lru_way_pt_23_23 <= (cat(row_lru[2], row_lru[0], row_match_way[3], row_match_way[2], row_match_way[0]) == lit(11, width: 5))
    select_lru_way_pt <= cat(
      select_lru_way_pt_23_23, select_lru_way_pt_22_22, select_lru_way_pt_21_21,
      select_lru_way_pt_20_20, select_lru_way_pt_19_19, select_lru_way_pt_18_18,
      select_lru_way_pt_17_17, select_lru_way_pt_16_16, select_lru_way_pt_15_15,
      select_lru_way_pt_14_14, select_lru_way_pt_13_13, select_lru_way_pt_12_12,
      select_lru_way_pt_11_11, select_lru_way_pt_10_10, select_lru_way_pt_9_9, select_lru_way_pt_8_8,
      select_lru_way_pt_7_7, select_lru_way_pt_6_6, select_lru_way_pt_5_5, select_lru_way_pt_4_4,
      select_lru_way_pt_3_3, select_lru_way_pt_2_2, select_lru_way_pt_1_1, select_lru_way_pt_0_0
    )
    _next_lru_way_0_0_43 = (((select_lru_way_pt_17_17 | select_lru_way_pt_16_16) | select_lru_way_pt_12_12) | select_lru_way_pt_5_5)
    next_lru_way_0_0 <= ((_next_lru_way_0_0_43 | select_lru_way_pt_4_4) | select_lru_way_pt_0_0)
    _next_lru_way_1_1_44 = (((select_lru_way_pt_19_19 | select_lru_way_pt_18_18) | select_lru_way_pt_13_13) | select_lru_way_pt_7_7)
    next_lru_way_1_1 <= ((_next_lru_way_1_1_44 | select_lru_way_pt_6_6) | select_lru_way_pt_1_1)
    _next_lru_way_2_2_45 = (((select_lru_way_pt_21_21 | select_lru_way_pt_20_20) | select_lru_way_pt_14_14) | select_lru_way_pt_9_9)
    next_lru_way_2_2 <= ((_next_lru_way_2_2_45 | select_lru_way_pt_8_8) | select_lru_way_pt_2_2)
    _next_lru_way_3_3_46 = (((select_lru_way_pt_23_23 | select_lru_way_pt_22_22) | select_lru_way_pt_15_15) | select_lru_way_pt_11_11)
    next_lru_way_3_3 <= ((_next_lru_way_3_3_46 | select_lru_way_pt_10_10) | select_lru_way_pt_3_3)
    next_lru_way <= cat(next_lru_way_3_3, next_lru_way_2_2, next_lru_way_1_1, next_lru_way_0_0)
    miss_way_d_3_0 <= mux((select_lru_0_0 == lit(1, width: 1)), next_way, xhdl22_gen_1_miss_way_latch_dout)
    miss_way_d_7_4 <= mux((select_lru_1_1 == lit(1, width: 1)), next_way, xhdl22_gen_0_miss_way_latch_dout)
    miss_way_d <= cat(miss_way_d_7_4, miss_way_d_3_0)
    _lru_write_next_cycle_d_0_0_47 = (xhdl21_gen_sm_1_miss_tid_sm_latch_dout[2] & (xhdl21_gen_sm_1_miss_count_latch_dout == lit(1, width: 3)))
    lru_write_next_cycle_d_0_0 <= (genblk5_miss_sm_loop_1_miss_sm_data_write & _lru_write_next_cycle_d_0_0_47)
    _lru_write_next_cycle_d_1_1_48 = (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[2] & (xhdl21_gen_sm_0_miss_count_latch_dout == lit(1, width: 3)))
    lru_write_next_cycle_d_1_1 <= (genblk5_miss_sm_loop_0_miss_sm_data_write & _lru_write_next_cycle_d_1_1_48)
    lru_write_next_cycle_d <= cat(lru_write_next_cycle_d_1_1, lru_write_next_cycle_d_0_0)
    lru_write_0_0 <= (lru_write_l2[0] & (~miss_inval_latch_dout[0]))
    lru_write_1_1 <= (lru_write_l2[1] & (~miss_inval_latch_dout[1]))
    lru_write <= cat(lru_write_1_1, lru_write_0_0)
    _ecc_inval_0_0_49 = (((an_ac_reld_ecc_err_l2 | an_ac_reld_ecc_err_ue_l2) | inval_equal[0]) & xhdl21_gen_sm_1_miss_tid_sm_latch_dout[0])
    ecc_inval_0_0 <= (((_ecc_inval_0_0_49 & (~xhdl22_gen_1_miss_ci_latch_dout)) & (~miss_flushed_latch_dout[0])) & (~miss_inval_latch_dout[0]))
    _ecc_inval_1_1_50 = (((an_ac_reld_ecc_err_l2 | an_ac_reld_ecc_err_ue_l2) | inval_equal[1]) & xhdl21_gen_sm_0_miss_tid_sm_latch_dout[0])
    ecc_inval_1_1 <= (((_ecc_inval_1_1_50 & (~xhdl22_gen_0_miss_ci_latch_dout)) & (~miss_flushed_latch_dout[1])) & (~miss_inval_latch_dout[1]))
    ecc_inval <= cat(ecc_inval_1_1, ecc_inval_0_0)
    _ecc_block_iu0_0_0_51 = (xhdl21_gen_sm_1_miss_tid_sm_latch_dout[0] | (xhdl21_gen_sm_1_miss_tid_sm_latch_dout[2] & last_data_2_2))
    ecc_block_iu0_0_0 <= ((new_ecc_err[0] | miss_ecc_err_l2[0]) & _ecc_block_iu0_0_0_51)
    _ecc_block_iu0_1_1_52 = (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[0] | (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[2] & last_data_3_3))
    ecc_block_iu0_1_1 <= ((new_ecc_err[1] | miss_ecc_err_l2[1]) & _ecc_block_iu0_1_1_52)
    ecc_block_iu0 <= cat(ecc_block_iu0_1_1, ecc_block_iu0_0_0)
    active_l1_miss_0_0 <= ((((~lit(0, width: 1)) & (~lit(1, width: 1))) & (~lit(0, width: 1))) & (~(lit(0, width: 1) & (~lit(0, width: 1)))))
    active_l1_miss_1_1 <= ((((~lit(0, width: 1)) & (~lit(1, width: 1))) & (~lit(0, width: 1))) & (~(lit(0, width: 1) & (~lit(0, width: 1)))))
    _active_l1_miss_2_2_53 = (((~xhdl22_gen_1_miss_ci_latch_dout) & (~xhdl21_gen_sm_1_miss_tid_sm_latch_dout[5])) & (~xhdl21_gen_sm_1_miss_tid_sm_latch_dout[4]))
    active_l1_miss_2_2 <= (_active_l1_miss_2_2_53 & (~(xhdl21_gen_sm_1_miss_tid_sm_latch_dout[0] & (~(new_ecc_err[0] | miss_ecc_err_l2[0])))))
    _active_l1_miss_3_3_54 = (((~xhdl22_gen_0_miss_ci_latch_dout) & (~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[5])) & (~xhdl21_gen_sm_0_miss_tid_sm_latch_dout[4]))
    active_l1_miss_3_3 <= (_active_l1_miss_3_3_54 & (~(xhdl21_gen_sm_0_miss_tid_sm_latch_dout[0] & (~(new_ecc_err[1] | miss_ecc_err_l2[1])))))
    active_l1_miss <= cat(active_l1_miss_3_3, active_l1_miss_2_2, active_l1_miss_1_1, active_l1_miss_0_0)
    perf_event_d_0_0 <= (active_l1_miss_2_2 & miss_prefetch_perf_l2)
    _perf_event_d_1_1_55 = (((~xhdl22_gen_0_miss_ci_latch_dout) & miss_flushed_latch_dout[1]) & (xhdl21_gen_sm_0_miss_tid_sm_latch_dout[0] & (~(new_ecc_err[1] | miss_ecc_err_l2[1]))))
    _perf_event_d_1_1_56 = (((~xhdl22_gen_1_miss_ci_latch_dout) & miss_flushed_latch_dout[0]) & (xhdl21_gen_sm_1_miss_tid_sm_latch_dout[0] & (~(new_ecc_err[0] | miss_ecc_err_l2[0]))))
    perf_event_d_1_1 <= (_perf_event_d_1_1_55 | _perf_event_d_1_1_56)
    perf_event_d_2_2 <= (active_l1_miss_3_3 | (active_l1_miss_2_2 & (~miss_prefetch_perf_l2)))
    perf_event_d <= cat(perf_event_d_2_2, perf_event_d_1_1, perf_event_d_0_0)
    miss_tid_sm_d <= cat(
      genblk5_miss_sm_loop_0_miss_sm_miss_tid_sm_d, genblk5_miss_sm_loop_1_miss_sm_miss_tid_sm_d,
      genblk5_miss_sm_loop_2_miss_sm_miss_tid_sm_d, genblk5_miss_sm_loop_3_miss_sm_miss_tid_sm_d
    )
    reset_state <= cat(
      genblk5_miss_sm_loop_0_miss_sm_reset_state, genblk5_miss_sm_loop_1_miss_sm_reset_state,
      genblk5_miss_sm_loop_2_miss_sm_reset_state, genblk5_miss_sm_loop_3_miss_sm_reset_state
    )
    request_tag <= cat(
      genblk5_miss_sm_loop_0_miss_sm_request_tag, genblk5_miss_sm_loop_1_miss_sm_request_tag,
      genblk5_miss_sm_loop_2_miss_sm_request_tag, genblk5_miss_sm_loop_3_miss_sm_request_tag
    )
    write_dir_inval <= cat(
      genblk5_miss_sm_loop_0_miss_sm_write_dir_inval, genblk5_miss_sm_loop_1_miss_sm_write_dir_inval,
      genblk5_miss_sm_loop_2_miss_sm_write_dir_inval, genblk5_miss_sm_loop_3_miss_sm_write_dir_inval
    )
    write_dir_val <= cat(
      genblk5_miss_sm_loop_0_miss_sm_write_dir_val, genblk5_miss_sm_loop_1_miss_sm_write_dir_val,
      genblk5_miss_sm_loop_2_miss_sm_write_dir_val, genblk5_miss_sm_loop_3_miss_sm_write_dir_val
    )
    hold_tid <= cat(
      genblk5_miss_sm_loop_0_miss_sm_hold_tid, genblk5_miss_sm_loop_1_miss_sm_hold_tid,
      genblk5_miss_sm_loop_2_miss_sm_hold_tid, genblk5_miss_sm_loop_3_miss_sm_hold_tid
    )
    data_write <= cat(
      genblk5_miss_sm_loop_0_miss_sm_data_write, genblk5_miss_sm_loop_1_miss_sm_data_write,
      genblk5_miss_sm_loop_2_miss_sm_data_write, genblk5_miss_sm_loop_3_miss_sm_data_write
    )
    dir_write <= cat(
      genblk5_miss_sm_loop_0_miss_sm_dir_write, genblk5_miss_sm_loop_1_miss_sm_dir_write,
      genblk5_miss_sm_loop_2_miss_sm_dir_write, genblk5_miss_sm_loop_3_miss_sm_dir_write
    )
    load_tag <= cat(
      genblk5_miss_sm_loop_0_miss_sm_load_tag, genblk5_miss_sm_loop_1_miss_sm_load_tag,
      genblk5_miss_sm_loop_2_miss_sm_load_tag, genblk5_miss_sm_loop_3_miss_sm_load_tag
    )
    release_sm_hold <= cat(
      genblk5_miss_sm_loop_0_miss_sm_release_sm_hold, genblk5_miss_sm_loop_1_miss_sm_release_sm_hold,
      genblk5_miss_sm_loop_2_miss_sm_release_sm_hold, genblk5_miss_sm_loop_3_miss_sm_release_sm_hold
    )
    sov <= cat(
      spr_ic_cls_latch_scout, bp_config_latch_scout, an_ac_reld_data_vld_latch_scout,
      an_ac_reld_core_tag_latch_scout, an_ac_reld_qw_latch_scout, reld_data_latch_scout,
      an_ac_reld_ecc_err_latch_scout, an_ac_reld_ecc_err_ue_latch_scout, reld_r1_val_latch_scout,
      reld_r1_qw_latch_scout, reld_r2_val_latch_scout, reld_r2_qw_latch_scout, r2_crit_qw_latch_scout,
      reld_r3_val_latch_scout, r3_loaded_latch_scout, request_latch_scout, req_ctag_latch_scout,
      req_ra_latch_scout, req_wimge_latch_scout, req_userdef_latch_scout, iu3_miss_match_latch_scout,
      xhdl21_gen_sm_0_miss_tid_sm_latch_scout, xhdl21_gen_sm_1_miss_tid_sm_latch_scout,
      xhdl21_gen_sm_0_miss_count_latch_scout, xhdl21_gen_sm_1_miss_count_latch_scout,
      miss_flush_occurred_latch_scout, miss_flushed_latch_scout, miss_inval_latch_scout,
      miss_block_fp_latch_scout, miss_ecc_err_latch_scout, miss_ecc_err_ue_latch_scout,
      miss_wrote_dir_latch_scout, miss_need_hold_latch_scout, xhdl22_gen_0_miss_addr_real_latch_scout,
      xhdl22_gen_1_miss_addr_real_latch_scout, xhdl22_gen_0_miss_addr_eff_latch_scout,
      xhdl22_gen_1_miss_addr_eff_latch_scout, xhdl22_gen_0_miss_ci_latch_scout,
      xhdl22_gen_1_miss_ci_latch_scout, xhdl22_gen_0_miss_endian_latch_scout,
      xhdl22_gen_1_miss_endian_latch_scout, xhdl22_gen_0_miss_2ucode_latch_scout,
      xhdl22_gen_1_miss_2ucode_latch_scout, xhdl22_gen_0_miss_2ucode_type_latch_scout,
      xhdl22_gen_1_miss_2ucode_type_latch_scout, xhdl22_gen_0_miss_way_latch_scout,
      xhdl22_gen_1_miss_way_latch_scout, lru_write_next_cycle_latch_scout, lru_write_latch_scout,
      miss_prefetch_perf_latch_scout, xhdl23_t_0_perf_event_latch_scout
    )
    miss_count_l2 <= cat(xhdl21_gen_sm_0_miss_count_latch_dout, xhdl21_gen_sm_1_miss_count_latch_dout)
    miss_addr_real_l2 <= cat(xhdl22_gen_0_miss_addr_real_latch_dout, xhdl22_gen_1_miss_addr_real_latch_dout)
    miss_addr_eff_l2 <= cat(xhdl22_gen_0_miss_addr_eff_latch_dout, xhdl22_gen_1_miss_addr_eff_latch_dout)
    miss_endian_l2 <= cat(xhdl22_gen_0_miss_endian_latch_dout, xhdl22_gen_1_miss_endian_latch_dout)
    miss_2ucode_l2 <= cat(xhdl22_gen_0_miss_2ucode_latch_dout, xhdl22_gen_1_miss_2ucode_latch_dout)
    miss_2ucode_type_l2 <= cat(xhdl22_gen_0_miss_2ucode_type_latch_dout, xhdl22_gen_1_miss_2ucode_type_latch_dout)
    miss_way_l2 <= cat(xhdl22_gen_0_miss_way_latch_dout, xhdl22_gen_1_miss_way_latch_dout)
  end
end
