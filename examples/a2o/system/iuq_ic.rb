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
# //* TITLE: Instruction Cache
# //*
# //* NAME: iuq_ic.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_ic.v:41 (fixed configuration)
class IuqIc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_ic"
  end

  input :vcs
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :tc_ac_ccflush_dc
  input :tc_ac_scan_dis_dc_b
  input :tc_ac_scan_diag_dc
  input :pc_iu_func_sl_thold_2
  input :pc_iu_func_slp_sl_thold_2
  input :pc_iu_func_nsl_thold_2
  input :pc_iu_cfg_slp_sl_thold_2
  input :pc_iu_regf_slp_sl_thold_2
  input :pc_iu_time_sl_thold_2
  input :pc_iu_abst_sl_thold_2
  input :pc_iu_abst_slp_sl_thold_2
  input :pc_iu_repr_sl_thold_2
  input :pc_iu_ary_nsl_thold_2
  input :pc_iu_ary_slp_nsl_thold_2
  input :pc_iu_func_slp_nsl_thold_2
  input :pc_iu_bolt_sl_thold_2
  input :pc_iu_sg_2
  input :pc_iu_fce_2
  input :clkoff_b
  input :act_dis
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :g8t_clkoff_b
  input :g8t_d_mode
  input :g8t_delay_lclkr, width: 5
  input :g8t_mpw1_b, width: 5
  input :g8t_mpw2_b
  input :g6t_clkoff_b
  input :g6t_act_dis
  input :g6t_d_mode
  input :g6t_delay_lclkr, width: 4
  input :g6t_mpw1_b, width: 5
  input :g6t_mpw2_b
  input :cam_clkoff_b
  input :cam_act_dis
  input :cam_d_mode
  input :cam_delay_lclkr, width: 5
  input :cam_mpw1_b, width: 5
  input :cam_mpw2_b
  input :func_scan_in
  output :func_scan_out
  input :ac_ccfg_scan_in
  output :ac_ccfg_scan_out
  input :time_scan_in
  output :time_scan_out
  input :repr_scan_in
  output :repr_scan_out
  input :abst_scan_in, width: 3
  output :abst_scan_out, width: 3
  input :regf_scan_in, width: 5
  output :regf_scan_out, width: 5
  output :iu_pc_err_icache_parity
  output :iu_pc_err_icachedir_parity
  output :iu_pc_err_icachedir_multihit
  output :iu_pc_err_ierat_multihit
  output :iu_pc_err_ierat_parity
  input :pc_iu_inj_icache_parity
  input :pc_iu_inj_icachedir_parity
  input :pc_iu_inj_icachedir_multihit
  input :pc_iu_abist_g8t_wenb
  input :pc_iu_abist_g8t1p_renb_0
  input :pc_iu_abist_di_0, width: 4
  input :pc_iu_abist_g8t_bw_1
  input :pc_iu_abist_g8t_bw_0
  input :pc_iu_abist_waddr_0, width: 7
  input :pc_iu_abist_raddr_0, width: 9
  input :pc_iu_abist_ena_dc
  input :pc_iu_abist_wl128_comp_ena
  input :pc_iu_abist_raw_dc_b
  input :pc_iu_abist_g8t_dcomp, width: 4
  input :pc_iu_abist_g6t_bw, width: 2
  input :pc_iu_abist_di_g6t_2r, width: 4
  input :pc_iu_abist_wl512_comp_ena
  input :pc_iu_abist_dcomp_g6t_2r, width: 4
  input :pc_iu_abist_g6t_r_wb
  input :an_ac_lbist_ary_wrt_thru_dc
  input :an_ac_lbist_en_dc
  input :an_ac_atpg_en_dc
  input :an_ac_grffence_en_dc
  input :pc_iu_bo_enable_3
  input :pc_iu_bo_reset
  input :pc_iu_bo_unload
  input :pc_iu_bo_repair
  input :pc_iu_bo_shdata
  input :pc_iu_bo_select, width: 4
  output :iu_pc_bo_fail, width: 4
  output :iu_pc_bo_diagout, width: 4
  input :lq_iu_icbi_val
  input :lq_iu_icbi_addr, width: 36
  output :iu_lq_icbi_complete
  input :lq_iu_ici_val
  input :pc_iu_init_reset
  input :xu_iu_val
  input :xu_iu_is_eratre
  input :xu_iu_is_eratwe
  input :xu_iu_is_eratsx
  input :xu_iu_is_eratilx
  input :cp_is_isync
  input :cp_is_csync
  input :xu_iu_ws, width: 2
  input :xu_iu_ra_entry, width: 4
  input :xu_iu_rb, width: 52
  input :xu_iu_rs_data, width: 64
  output :iu_xu_ord_read_done
  output :iu_xu_ord_write_done
  output :iu_xu_ord_par_err
  output :iu_xu_ord_n_flush_req
  input :xu_iu_msr_hv
  input :xu_iu_msr_pr
  input :xu_iu_msr_is
  input :xu_iu_hid_mmu_mode
  input :xu_iu_spr_ccr2_ifrat
  input :xu_iu_spr_ccr2_ifratsc, width: 9
  input :xu_iu_xucr4_mmu_mchk
  output :iu_xu_ex5_data, width: 64
  output :iu_mm_ierat_req
  output :iu_mm_ierat_req_nonspec
  output :iu_mm_ierat_epn, width: 52
  output :iu_mm_ierat_thdid
  output :iu_mm_ierat_state, width: 4
  output :iu_mm_ierat_tid, width: 14
  output :iu_mm_ierat_flush
  output :iu_mm_perf_itlb
  input :mm_iu_ierat_rel_val, width: 5
  input :mm_iu_ierat_rel_data, width: 132
  input :mm_iu_t0_ierat_pid, width: 14
  input :mm_iu_t0_ierat_mmucr0, width: 20
  output :iu_mm_ierat_mmucr0, width: 18
  output :iu_mm_ierat_mmucr0_we
  input :mm_iu_ierat_mmucr1, width: 9
  output :iu_mm_ierat_mmucr1, width: 4
  output :iu_mm_ierat_mmucr1_we
  input :mm_iu_ierat_snoop_coming
  input :mm_iu_ierat_snoop_val
  input :mm_iu_ierat_snoop_attr, width: 26
  input :mm_iu_ierat_snoop_vpn, width: 52
  output :iu_mm_ierat_snoop_ack
  input :mm_iu_hold_req
  input :mm_iu_hold_done
  input :mm_iu_bus_snoop_hold_req
  input :mm_iu_bus_snoop_hold_done
  input :pc_iu_ram_active
  input :pc_iu_pm_fetch_halt
  input :xu_iu_run_thread
  input :cp_ic_stop
  input :xu_iu_msr_cm
  input :iu_flush
  input :br_iu_redirect
  input :br_iu_bta, width: 62
  input :cp_flush
  input :cp_flush_into_uc
  input :cp_iu0_t0_flush_ifar, width: 62
  input :cp_iu0_flush_2ucode
  input :cp_iu0_flush_2ucode_type
  input :cp_iu0_flush_nonspec
  output :ic_cp_nonspec_hit
  input :an_ac_back_inv
  input :an_ac_back_inv_addr, width: 36
  input :an_ac_back_inv_target
  input :spr_ic_bp_config, width: 4
  input :spr_ic_cls
  input :spr_ic_prefetch_dis
  input :spr_ic_ierat_byp_dis
  input :spr_ic_idir_read
  input :spr_ic_idir_way, width: 2
  input :spr_ic_idir_row, width: 7
  output :ic_spr_idir_done
  output :ic_spr_idir_lru, width: 3
  output :ic_spr_idir_parity, width: 4
  output :ic_spr_idir_endian
  output :ic_spr_idir_valid
  output :ic_spr_idir_tag, width: 29
  output :iu_lq_request
  output :iu_lq_ctag, width: 2
  output :iu_lq_ra, width: 38
  output :iu_lq_wimge, width: 5
  output :iu_lq_userdef, width: 4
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
  input :bp_ic_iu2_redirect
  input :bp_ic_iu3_redirect
  input :bp_ic_iu4_redirect
  input :bp_ic_t0_redirect_ifar, width: 20
  output :ic_bp_iu0_val
  output :ic_bp_iu0_ifar, width: 10
  output :ic_bp_iu2_t0_val, width: 4
  output :ic_bp_iu2_ifar, width: 20
  output :ic_bp_iu2_2ucode
  output :ic_bp_iu2_2ucode_type
  output :ic_bp_iu2_error, width: 3
  output :ic_bp_iu2_flush
  output :ic_bp_iu3_flush
  output :ic_bp_iu2_0_instr, width: 36
  output :ic_bp_iu2_1_instr, width: 36
  output :ic_bp_iu2_2_instr, width: 36
  output :ic_bp_iu2_3_instr, width: 36
  output :ic_bp_iu3_ecc_err
  input :ib_ic_t0_need_fetch, width: 4
  input :uc_iu4_flush
  input :uc_iu4_t0_flush_ifar, width: 20
  input :uc_ic_hold
  input :pc_iu_event_bus_enable
  input :pc_iu_event_count_mode, width: 3
  input :spr_perf_event_mux_ctrls, width: 24
  input :slice_ic_t0_perf_events, width: 21
  input :event_bus_in, width: 4
  output :event_bus_out, width: 4

  wire :iu_ierat_iu0_val
  wire :iu_ierat_iu0_thdid
  wire :iu_ierat_iu0_ifar, width: 52
  wire :iu_ierat_iu0_nonspec
  wire :iu_ierat_iu0_prefetch
  wire :iu_ierat_flush
  wire :iu_ierat_iu1_back_inv
  wire :iu_ierat_ium1_back_inv
  wire :ierat_iu_iu2_rpn, width: 30
  wire :ierat_iu_iu2_wimge, width: 5
  wire :ierat_iu_iu2_u, width: 4
  wire :ierat_iu_iu2_error, width: 3
  wire :ierat_iu_iu2_miss
  wire :ierat_iu_iu2_multihit
  wire :ierat_iu_cam_change
  wire :ierat_iu_iu2_isi
  wire :ierat_iu_hold_req
  wire :ierat_iu_iu2_flush_req
  wire :ics_icd_dir_rd_act
  wire :ics_icd_data_rd_act, width: 2
  wire :ics_icd_iu0_valid
  wire :ics_icd_iu0_tid
  wire :ics_icd_iu0_ifar, width: 62
  wire :ics_icd_iu0_index51
  wire :ics_icd_iu0_inval
  wire :ics_icd_iu0_2ucode
  wire :ics_icd_iu0_2ucode_type
  wire :ics_icd_iu0_prefetch
  wire :ics_icd_iu0_read_erat
  wire :ics_icd_iu0_spr_idir_read
  wire :ics_icd_iu1_flush
  wire :ics_icd_iu2_flush
  wire :icd_ics_iu1_valid
  wire :icd_ics_iu1_tid
  wire :icd_ics_iu1_ifar, width: 20
  wire :icd_ics_iu1_2ucode
  wire :icd_ics_iu1_2ucode_type
  wire :icd_ics_iu1_read_erat
  wire :icd_ics_iu3_miss_flush
  wire :icd_ics_iu2_wrong_ra_flush
  wire :icd_ics_iu2_cam_etc_flush
  wire :icd_ics_iu2_ifar_eff, width: 20
  wire :icd_ics_iu2_2ucode
  wire :icd_ics_iu2_2ucode_type
  wire :icd_ics_iu2_valid
  wire :icd_ics_iu2_read_erat_error
  wire :icd_ics_iu3_parity_flush
  wire :icd_ics_iu3_ifar, width: 20
  wire :icd_ics_iu3_2ucode
  wire :icd_ics_iu3_2ucode_type
  wire :icm_ics_iu0_preload_val
  wire :icm_ics_iu0_preload_ifar, width: 10
  wire :icm_ics_prefetch_req
  wire :icm_ics_prefetch_sm_idle
  wire :icm_ics_hold_thread
  wire :icm_ics_hold_iu0
  wire :icm_ics_iu3_miss_match
  wire :icm_ics_iu3_ecc_fp_cancel
  wire :ics_icm_iu0_t0_ifar, width: 7
  wire :ics_icm_iu0_inval
  wire :ics_icm_iu0_inval_addr, width: 7
  wire :ics_icm_iu2_flush
  wire :icm_icd_lru_addr, width: 7
  wire :icm_icd_dir_inval
  wire :icm_icd_dir_val
  wire :icm_icd_data_write
  wire :icm_icd_reload_addr, width: 9
  wire :icm_icd_reload_data, width: 144
  wire :icm_icd_reload_way, width: 4
  wire :icm_icd_load
  wire :icm_icd_load_addr, width: 20
  wire :icm_icd_load_2ucode
  wire :icm_icd_load_2ucode_type
  wire :icm_icd_dir_write
  wire :icm_icd_dir_write_addr, width: 36
  wire :icm_icd_dir_write_endian
  wire :icm_icd_dir_write_way, width: 4
  wire :icm_icd_lru_write
  wire :icm_icd_lru_write_addr, width: 7
  wire :icm_icd_lru_write_way, width: 4
  wire :icm_icd_ecc_inval
  wire :icm_icd_ecc_addr, width: 7
  wire :icm_icd_ecc_way, width: 4
  wire :icm_icd_iu3_ecc_fp_cancel
  wire :icm_icd_any_reld_r2
  wire :icd_icm_miss
  wire :icd_icm_prefetch
  wire :icd_icm_tid
  wire :icd_icm_addr_real, width: 40
  wire :icd_icm_addr_eff, width: 10
  wire :icd_icm_wimge, width: 5
  wire :icd_icm_userdef, width: 4
  wire :icd_icm_2ucode
  wire :icd_icm_2ucode_type
  wire :icd_icm_iu2_inval
  wire :icd_icm_any_iu2_valid
  wire :icd_icm_row_lru, width: 3
  wire :icd_icm_row_val, width: 4
  wire :ierat_iu_debug_group0, width: 88
  wire :ierat_iu_debug_group1, width: 88
  wire :ierat_iu_debug_group2, width: 88
  wire :ierat_iu_debug_group3, width: 88
  wire :br_iu_flush
  wire :unit_t0_events_in, width: 63
  wire :unit_t0_events_en
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_func_slp_sl_thold_1
  wire :pc_iu_func_slp_sl_thold_0
  wire :pc_iu_func_slp_sl_thold_0_b
  wire :pc_iu_time_sl_thold_1
  wire :pc_iu_time_sl_thold_0
  wire :pc_iu_abst_sl_thold_1
  wire :pc_iu_abst_sl_thold_0
  wire :pc_iu_abst_sl_thold_0_b
  wire :pc_iu_abst_slp_sl_thold_1
  wire :pc_iu_abst_slp_sl_thold_0
  wire :pc_iu_repr_sl_thold_1
  wire :pc_iu_repr_sl_thold_0
  wire :pc_iu_ary_nsl_thold_1
  wire :pc_iu_ary_nsl_thold_0
  wire :pc_iu_ary_slp_nsl_thold_1
  wire :pc_iu_ary_slp_nsl_thold_0
  wire :pc_iu_regf_slp_sl_thold_1
  wire :pc_iu_regf_slp_sl_thold_0
  wire :pc_iu_bolt_sl_thold_1
  wire :pc_iu_bolt_sl_thold_0
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :funcslp_force
  wire :abst_force
  wire :pc_iu_bo_enable_2
  wire :siv, width: 9
  wire :sov, width: 9
  wire :tsiv, width: 2
  wire :tsov, width: 2
  wire :func_scan_in_cam
  wire :func_scan_out_cam
  wire :lcb_mpw1_dc_b, width: 2
  wire :lcb_delay_lclkr_dc, width: 2
  wire :ic_perf_t0_event, width: 12
  wire :ic_perf_event, width: 2
  wire :event_bus_out_d, width: 4
  wire :event_bus_out_l2, width: 4
  wire :iuq_ic_ierat0_ac_func_scan_in, width: 2
  wire :iuq_ic_ierat0_ac_func_scan_out, width: 2
  wire :iuq_ic_ierat0_time_scan_in
  wire :iuq_ic_ierat0_time_scan_out
  wire :iuq_ic_ierat0_spr_ic_clockgate_dis
  wire :iuq_ic_ierat0_pc_iu_trace_bus_enable
  wire :iuq_ic_select0_func_scan_in
  wire :iuq_ic_select0_func_scan_out
  wire :iuq_ic_select0_ic_perf_t0_event, width: 6
  wire :iuq_ic_dir0_func_scan_in
  wire :iuq_ic_dir0_time_scan_in
  wire :iuq_ic_dir0_func_scan_out
  wire :iuq_ic_dir0_time_scan_out
  wire :iuq_ic_dir0_ic_perf_t0_event, width: 3
  wire :iuq_ic_miss0_scan_in
  wire :iuq_ic_miss0_scan_out
  wire :iuq_ic_miss0_ic_perf_t0_event, width: 3
  wire :iuq_perf0_event_bus_out, width: 4
  wire :perf_bus_latch_scin, width: 4
  wire :perf_bus_latch_scout, width: 4
  wire :perv_2to1_reg_din, width: 11
  wire :perv_2to1_reg_q, width: 11
  wire :perv_1to0_reg_din, width: 11
  wire :perv_1to0_reg_q, width: 11

  instance :iuq_ic_ierat0, IuqIcIerat
  port :gnd => [:iuq_ic_ierat0, :gnd]
  port :vdd => [:iuq_ic_ierat0, :vdd]
  port :vdd => [:iuq_ic_ierat0, :vcs]
  port :clk => [:iuq_ic_ierat0, :clk]
  port :rst => [:iuq_ic_ierat0, :rst]
  port :pc_iu_init_reset => [:iuq_ic_ierat0, :pc_iu_init_reset]
  port :tc_ac_ccflush_dc => [:iuq_ic_ierat0, :tc_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:iuq_ic_ierat0, :tc_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:iuq_ic_ierat0, :tc_scan_diag_dc]
  port :an_ac_lbist_en_dc => [:iuq_ic_ierat0, :tc_lbist_en_dc]
  port :an_ac_atpg_en_dc => [:iuq_ic_ierat0, :an_ac_atpg_en_dc]
  port :an_ac_grffence_en_dc => [:iuq_ic_ierat0, :an_ac_grffence_en_dc]
  port :d_mode => [:iuq_ic_ierat0, :lcb_d_mode_dc]
  port :clkoff_b => [:iuq_ic_ierat0, :lcb_clkoff_dc_b]
  port :act_dis => [:iuq_ic_ierat0, :lcb_act_dis_dc]
  port :lcb_mpw1_dc_b => [:iuq_ic_ierat0, :lcb_mpw1_dc_b]
  port :mpw2_b => [:iuq_ic_ierat0, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:iuq_ic_ierat0, :lcb_delay_lclkr_dc]
  port :pc_iu_func_sl_thold_2 => [:iuq_ic_ierat0, :pc_iu_func_sl_thold_2]
  port :pc_iu_func_slp_sl_thold_2 => [:iuq_ic_ierat0, :pc_iu_func_slp_sl_thold_2]
  port :pc_iu_func_slp_nsl_thold_2 => [:iuq_ic_ierat0, :pc_iu_func_slp_nsl_thold_2]
  port :pc_iu_func_sl_thold_2 => [:iuq_ic_ierat0, :pc_iu_cfg_slp_sl_thold_2]
  port :pc_iu_regf_slp_sl_thold_2 => [:iuq_ic_ierat0, :pc_iu_regf_slp_sl_thold_2]
  port :pc_iu_time_sl_thold_2 => [:iuq_ic_ierat0, :pc_iu_time_sl_thold_2]
  port :pc_iu_sg_2 => [:iuq_ic_ierat0, :pc_iu_sg_2]
  port :pc_iu_sg_2 => [:iuq_ic_ierat0, :pc_iu_fce_2]
  port :cam_clkoff_b => [:iuq_ic_ierat0, :cam_clkoff_b]
  port :cam_act_dis => [:iuq_ic_ierat0, :cam_act_dis]
  port :cam_d_mode => [:iuq_ic_ierat0, :cam_d_mode]
  port :cam_delay_lclkr => [:iuq_ic_ierat0, :cam_delay_lclkr]
  port :cam_mpw1_b => [:iuq_ic_ierat0, :cam_mpw1_b]
  port :cam_mpw2_b => [:iuq_ic_ierat0, :cam_mpw2_b]
  port :iuq_ic_ierat0_ac_func_scan_in => [:iuq_ic_ierat0, :ac_func_scan_in]
  port [:iuq_ic_ierat0, :ac_func_scan_out] => :iuq_ic_ierat0_ac_func_scan_out
  port :ac_ccfg_scan_in => [:iuq_ic_ierat0, :ac_ccfg_scan_in]
  port [:iuq_ic_ierat0, :ac_ccfg_scan_out] => :ac_ccfg_scan_out
  port :func_scan_in_cam => [:iuq_ic_ierat0, :func_scan_in_cam]
  port [:iuq_ic_ierat0, :func_scan_out_cam] => :func_scan_out_cam
  port :iuq_ic_ierat0_time_scan_in => [:iuq_ic_ierat0, :time_scan_in]
  port [:iuq_ic_ierat0, :time_scan_out] => :iuq_ic_ierat0_time_scan_out
  port :regf_scan_in => [:iuq_ic_ierat0, :regf_scan_in]
  port [:iuq_ic_ierat0, :regf_scan_out] => :regf_scan_out
  port :iuq_ic_ierat0_spr_ic_clockgate_dis => [:iuq_ic_ierat0, :spr_ic_clockgate_dis]
  port :iu_ierat_iu0_val => [:iuq_ic_ierat0, :iu_ierat_iu0_val]
  port :iu_ierat_iu0_thdid => [:iuq_ic_ierat0, :iu_ierat_iu0_thdid]
  port :iu_ierat_iu0_ifar => [:iuq_ic_ierat0, :iu_ierat_iu0_ifar]
  port :iu_ierat_iu0_nonspec => [:iuq_ic_ierat0, :iu_ierat_iu0_nonspec]
  port :iu_ierat_iu0_prefetch => [:iuq_ic_ierat0, :iu_ierat_iu0_prefetch]
  port :iu_ierat_flush => [:iuq_ic_ierat0, :iu_ierat_iu0_flush]
  port :iu_ierat_flush => [:iuq_ic_ierat0, :iu_ierat_iu1_flush]
  port :xu_iu_val => [:iuq_ic_ierat0, :xu_iu_val]
  port :xu_iu_is_eratre => [:iuq_ic_ierat0, :xu_iu_is_eratre]
  port :xu_iu_is_eratwe => [:iuq_ic_ierat0, :xu_iu_is_eratwe]
  port :xu_iu_is_eratsx => [:iuq_ic_ierat0, :xu_iu_is_eratsx]
  port :xu_iu_is_eratilx => [:iuq_ic_ierat0, :xu_iu_is_eratilx]
  port :xu_iu_ws => [:iuq_ic_ierat0, :xu_iu_ws]
  port :xu_iu_ra_entry => [:iuq_ic_ierat0, :xu_iu_ra_entry]
  port :xu_iu_rs_data => [:iuq_ic_ierat0, :xu_iu_rs_data]
  port :xu_iu_rb => [:iuq_ic_ierat0, :xu_iu_rb]
  port [:iuq_ic_ierat0, :iu_xu_ex4_data] => :iu_xu_ex5_data
  port [:iuq_ic_ierat0, :iu_xu_ord_read_done] => :iu_xu_ord_read_done
  port [:iuq_ic_ierat0, :iu_xu_ord_write_done] => :iu_xu_ord_write_done
  port [:iuq_ic_ierat0, :iu_xu_ord_par_err] => :iu_xu_ord_par_err
  port :cp_is_isync => [:iuq_ic_ierat0, :cp_ic_is_isync]
  port :cp_is_csync => [:iuq_ic_ierat0, :cp_ic_is_csync]
  port :mm_iu_ierat_rel_val => [:iuq_ic_ierat0, :mm_iu_ierat_rel_val]
  port :mm_iu_ierat_rel_data => [:iuq_ic_ierat0, :mm_iu_ierat_rel_data]
  port [:iuq_ic_ierat0, :ierat_iu_hold_req] => :ierat_iu_hold_req
  port :iu_ierat_iu1_back_inv => [:iuq_ic_ierat0, :iu_ierat_iu1_back_inv]
  port :iu_ierat_ium1_back_inv => [:iuq_ic_ierat0, :iu_ierat_ium1_back_inv]
  port :mm_iu_ierat_snoop_coming => [:iuq_ic_ierat0, :mm_iu_ierat_snoop_coming]
  port :mm_iu_ierat_snoop_val => [:iuq_ic_ierat0, :mm_iu_ierat_snoop_val]
  port :mm_iu_ierat_snoop_attr => [:iuq_ic_ierat0, :mm_iu_ierat_snoop_attr]
  port :mm_iu_ierat_snoop_vpn => [:iuq_ic_ierat0, :mm_iu_ierat_snoop_vpn]
  port [:iuq_ic_ierat0, :iu_mm_ierat_snoop_ack] => :iu_mm_ierat_snoop_ack
  port :iu_flush => [:iuq_ic_ierat0, :xu_iu_flush]
  port :br_iu_flush => [:iuq_ic_ierat0, :br_iu_flush]
  port :cp_flush => [:iuq_ic_ierat0, :xu_rf1_flush]
  port :cp_flush => [:iuq_ic_ierat0, :xu_ex1_flush]
  port :cp_flush => [:iuq_ic_ierat0, :xu_ex2_flush]
  port :cp_flush => [:iuq_ic_ierat0, :xu_ex3_flush]
  port :cp_flush => [:iuq_ic_ierat0, :xu_ex4_flush]
  port :cp_flush => [:iuq_ic_ierat0, :xu_ex5_flush]
  port [:iuq_ic_ierat0, :ierat_iu_iu2_rpn] => :ierat_iu_iu2_rpn
  port [:iuq_ic_ierat0, :ierat_iu_iu2_wimge] => :ierat_iu_iu2_wimge
  port [:iuq_ic_ierat0, :ierat_iu_iu2_u] => :ierat_iu_iu2_u
  port [:iuq_ic_ierat0, :ierat_iu_iu2_miss] => :ierat_iu_iu2_miss
  port [:iuq_ic_ierat0, :ierat_iu_iu2_isi] => :ierat_iu_iu2_isi
  port [:iuq_ic_ierat0, :ierat_iu_iu2_error] => :ierat_iu_iu2_error
  port [:iuq_ic_ierat0, :ierat_iu_iu2_multihit] => :ierat_iu_iu2_multihit
  port [:iuq_ic_ierat0, :ierat_iu_cam_change] => :ierat_iu_cam_change
  port [:iuq_ic_ierat0, :iu_pc_err_ierat_multihit] => :iu_pc_err_ierat_multihit
  port [:iuq_ic_ierat0, :iu_pc_err_ierat_parity] => :iu_pc_err_ierat_parity
  port [:iuq_ic_ierat0, :iu_mm_ierat_req] => :iu_mm_ierat_req
  port [:iuq_ic_ierat0, :iu_mm_ierat_req_nonspec] => :iu_mm_ierat_req_nonspec
  port [:iuq_ic_ierat0, :iu_mm_ierat_thdid] => :iu_mm_ierat_thdid
  port [:iuq_ic_ierat0, :iu_mm_ierat_state] => :iu_mm_ierat_state
  port [:iuq_ic_ierat0, :iu_mm_ierat_tid] => :iu_mm_ierat_tid
  port [:iuq_ic_ierat0, :iu_mm_ierat_flush] => :iu_mm_ierat_flush
  port [:iuq_ic_ierat0, :iu_mm_ierat_mmucr0] => :iu_mm_ierat_mmucr0
  port [:iuq_ic_ierat0, :iu_mm_ierat_mmucr0_we] => :iu_mm_ierat_mmucr0_we
  port [:iuq_ic_ierat0, :iu_mm_ierat_mmucr1] => :iu_mm_ierat_mmucr1
  port [:iuq_ic_ierat0, :iu_mm_ierat_mmucr1_we] => :iu_mm_ierat_mmucr1_we
  port [:iuq_ic_ierat0, :iu_mm_perf_itlb] => :iu_mm_perf_itlb
  port :xu_iu_msr_hv => [:iuq_ic_ierat0, :xu_iu_msr_hv]
  port :xu_iu_msr_pr => [:iuq_ic_ierat0, :xu_iu_msr_pr]
  port :xu_iu_msr_is => [:iuq_ic_ierat0, :xu_iu_msr_is]
  port :xu_iu_msr_cm => [:iuq_ic_ierat0, :xu_iu_msr_cm]
  port :xu_iu_hid_mmu_mode => [:iuq_ic_ierat0, :xu_iu_hid_mmu_mode]
  port :xu_iu_spr_ccr2_ifrat => [:iuq_ic_ierat0, :xu_iu_spr_ccr2_ifrat]
  port :xu_iu_spr_ccr2_ifratsc => [:iuq_ic_ierat0, :xu_iu_spr_ccr2_ifratsc]
  port :xu_iu_xucr4_mmu_mchk => [:iuq_ic_ierat0, :xu_iu_xucr4_mmu_mchk]
  port [:iuq_ic_ierat0, :ierat_iu_iu2_flush_req] => :ierat_iu_iu2_flush_req
  port [:iuq_ic_ierat0, :iu_xu_ord_n_flush_req] => :iu_xu_ord_n_flush_req
  port :mm_iu_t0_ierat_pid => [:iuq_ic_ierat0, :mm_iu_t0_ierat_pid]
  port :mm_iu_t0_ierat_mmucr0 => [:iuq_ic_ierat0, :mm_iu_t0_ierat_mmucr0]
  port :mm_iu_ierat_mmucr1 => [:iuq_ic_ierat0, :mm_iu_ierat_mmucr1]
  port :iuq_ic_ierat0_pc_iu_trace_bus_enable => [:iuq_ic_ierat0, :pc_iu_trace_bus_enable]
  port [:iuq_ic_ierat0, :ierat_iu_debug_group0] => :ierat_iu_debug_group0
  port [:iuq_ic_ierat0, :ierat_iu_debug_group1] => :ierat_iu_debug_group1
  port [:iuq_ic_ierat0, :ierat_iu_debug_group2] => :ierat_iu_debug_group2
  port [:iuq_ic_ierat0, :ierat_iu_debug_group3] => :ierat_iu_debug_group3

  instance :iuq_ic_select0, IuqIcSelect
  port :vdd => [:iuq_ic_select0, :vdd]
  port :gnd => [:iuq_ic_select0, :gnd]
  port :clk => [:iuq_ic_select0, :clk]
  port :rst => [:iuq_ic_select0, :rst]
  port :pc_iu_func_sl_thold_0_b => [:iuq_ic_select0, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_func_slp_sl_thold_0_b => [:iuq_ic_select0, :pc_iu_func_slp_sl_thold_0_b]
  port :pc_iu_sg_0 => [:iuq_ic_select0, :pc_iu_sg_0]
  port :force_t => [:iuq_ic_select0, :force_t]
  port :funcslp_force => [:iuq_ic_select0, :funcslp_force]
  port :d_mode => [:iuq_ic_select0, :d_mode]
  port :delay_lclkr => [:iuq_ic_select0, :delay_lclkr]
  port :mpw1_b => [:iuq_ic_select0, :mpw1_b]
  port :mpw2_b => [:iuq_ic_select0, :mpw2_b]
  port :iuq_ic_select0_func_scan_in => [:iuq_ic_select0, :func_scan_in]
  port [:iuq_ic_select0, :func_scan_out] => :iuq_ic_select0_func_scan_out
  port :pc_iu_ram_active => [:iuq_ic_select0, :pc_iu_ram_active]
  port :pc_iu_pm_fetch_halt => [:iuq_ic_select0, :pc_iu_pm_fetch_halt]
  port :xu_iu_run_thread => [:iuq_ic_select0, :xu_iu_run_thread]
  port :cp_ic_stop => [:iuq_ic_select0, :cp_ic_stop]
  port :xu_iu_msr_cm => [:iuq_ic_select0, :xu_iu_msr_cm]
  port :iu_flush => [:iuq_ic_select0, :cp_flush]
  port :cp_flush_into_uc => [:iuq_ic_select0, :cp_flush_into_uc]
  port :br_iu_redirect => [:iuq_ic_select0, :br_iu_redirect]
  port :br_iu_bta => [:iuq_ic_select0, :br_iu_bta]
  port :cp_iu0_t0_flush_ifar => [:iuq_ic_select0, :cp_iu0_t0_flush_ifar]
  port :cp_iu0_flush_2ucode => [:iuq_ic_select0, :cp_iu0_flush_2ucode]
  port :cp_iu0_flush_2ucode_type => [:iuq_ic_select0, :cp_iu0_flush_2ucode_type]
  port :cp_iu0_flush_nonspec => [:iuq_ic_select0, :cp_iu0_flush_nonspec]
  port [:iuq_ic_select0, :ic_cp_nonspec_hit] => :ic_cp_nonspec_hit
  port :an_ac_back_inv => [:iuq_ic_select0, :an_ac_back_inv]
  port :an_ac_back_inv_addr => [:iuq_ic_select0, :an_ac_back_inv_addr]
  port :an_ac_back_inv_target => [:iuq_ic_select0, :an_ac_back_inv_target]
  port :spr_ic_prefetch_dis => [:iuq_ic_select0, :spr_ic_prefetch_dis]
  port :spr_ic_ierat_byp_dis => [:iuq_ic_select0, :spr_ic_ierat_byp_dis]
  port :spr_ic_idir_read => [:iuq_ic_select0, :spr_ic_idir_read]
  port :spr_ic_idir_row => [:iuq_ic_select0, :spr_ic_idir_row]
  port [:iuq_ic_select0, :ic_perf_t0_event] => :iuq_ic_select0_ic_perf_t0_event
  port [:iuq_ic_select0, :iu_ierat_iu0_val] => :iu_ierat_iu0_val
  port [:iuq_ic_select0, :iu_ierat_iu0_thdid] => :iu_ierat_iu0_thdid
  port [:iuq_ic_select0, :iu_ierat_iu0_ifar] => :iu_ierat_iu0_ifar
  port [:iuq_ic_select0, :iu_ierat_iu0_nonspec] => :iu_ierat_iu0_nonspec
  port [:iuq_ic_select0, :iu_ierat_iu0_prefetch] => :iu_ierat_iu0_prefetch
  port [:iuq_ic_select0, :iu_ierat_flush] => :iu_ierat_flush
  port [:iuq_ic_select0, :iu_ierat_ium1_back_inv] => :iu_ierat_ium1_back_inv
  port :ierat_iu_hold_req => [:iuq_ic_select0, :ierat_iu_hold_req]
  port :ierat_iu_iu2_flush_req => [:iuq_ic_select0, :ierat_iu_iu2_flush_req]
  port :ierat_iu_iu2_miss => [:iuq_ic_select0, :ierat_iu_iu2_miss]
  port :ierat_iu_cam_change => [:iuq_ic_select0, :ierat_iu_cam_change]
  port :mm_iu_hold_req => [:iuq_ic_select0, :mm_iu_hold_req]
  port :mm_iu_hold_done => [:iuq_ic_select0, :mm_iu_hold_done]
  port :mm_iu_bus_snoop_hold_req => [:iuq_ic_select0, :mm_iu_bus_snoop_hold_req]
  port :mm_iu_bus_snoop_hold_done => [:iuq_ic_select0, :mm_iu_bus_snoop_hold_done]
  port :lq_iu_icbi_val => [:iuq_ic_select0, :lq_iu_icbi_val]
  port :lq_iu_icbi_addr => [:iuq_ic_select0, :lq_iu_icbi_addr]
  port [:iuq_ic_select0, :iu_lq_icbi_complete] => :iu_lq_icbi_complete
  port :icm_ics_iu0_preload_val => [:iuq_ic_select0, :icm_ics_iu0_preload_val]
  port :icm_ics_iu0_preload_ifar => [:iuq_ic_select0, :icm_ics_iu0_preload_ifar]
  port :icm_ics_prefetch_req => [:iuq_ic_select0, :icm_ics_prefetch_req]
  port :icm_ics_prefetch_sm_idle => [:iuq_ic_select0, :icm_ics_prefetch_sm_idle]
  port :icm_ics_hold_thread => [:iuq_ic_select0, :icm_ics_hold_thread]
  port :icm_ics_hold_iu0 => [:iuq_ic_select0, :icm_ics_hold_iu0]
  port :icm_ics_iu3_miss_match => [:iuq_ic_select0, :icm_ics_iu3_miss_match]
  port :icm_ics_iu3_ecc_fp_cancel => [:iuq_ic_select0, :icm_ics_iu3_ecc_fp_cancel]
  port [:iuq_ic_select0, :ics_icm_iu0_t0_ifar] => :ics_icm_iu0_t0_ifar
  port [:iuq_ic_select0, :ics_icm_iu0_inval] => :ics_icm_iu0_inval
  port [:iuq_ic_select0, :ics_icm_iu0_inval_addr] => :ics_icm_iu0_inval_addr
  port [:iuq_ic_select0, :ics_icm_iu2_flush] => :ics_icm_iu2_flush
  port [:iuq_ic_select0, :ics_icd_dir_rd_act] => :ics_icd_dir_rd_act
  port [:iuq_ic_select0, :ics_icd_data_rd_act] => :ics_icd_data_rd_act
  port [:iuq_ic_select0, :ics_icd_iu0_valid] => :ics_icd_iu0_valid
  port [:iuq_ic_select0, :ics_icd_iu0_tid] => :ics_icd_iu0_tid
  port [:iuq_ic_select0, :ics_icd_iu0_ifar] => :ics_icd_iu0_ifar
  port [:iuq_ic_select0, :ics_icd_iu0_index51] => :ics_icd_iu0_index51
  port [:iuq_ic_select0, :ics_icd_iu0_inval] => :ics_icd_iu0_inval
  port [:iuq_ic_select0, :ics_icd_iu0_2ucode] => :ics_icd_iu0_2ucode
  port [:iuq_ic_select0, :ics_icd_iu0_2ucode_type] => :ics_icd_iu0_2ucode_type
  port [:iuq_ic_select0, :ics_icd_iu0_prefetch] => :ics_icd_iu0_prefetch
  port [:iuq_ic_select0, :ics_icd_iu0_read_erat] => :ics_icd_iu0_read_erat
  port [:iuq_ic_select0, :ics_icd_iu0_spr_idir_read] => :ics_icd_iu0_spr_idir_read
  port [:iuq_ic_select0, :ics_icd_iu1_flush] => :ics_icd_iu1_flush
  port [:iuq_ic_select0, :ics_icd_iu2_flush] => :ics_icd_iu2_flush
  port :icd_ics_iu1_valid => [:iuq_ic_select0, :icd_ics_iu1_valid]
  port :icd_ics_iu1_tid => [:iuq_ic_select0, :icd_ics_iu1_tid]
  port :icd_ics_iu1_ifar => [:iuq_ic_select0, :icd_ics_iu1_ifar]
  port :icd_ics_iu1_2ucode => [:iuq_ic_select0, :icd_ics_iu1_2ucode]
  port :icd_ics_iu1_2ucode_type => [:iuq_ic_select0, :icd_ics_iu1_2ucode_type]
  port :icd_ics_iu1_read_erat => [:iuq_ic_select0, :icd_ics_iu1_read_erat]
  port :icd_ics_iu3_miss_flush => [:iuq_ic_select0, :icd_ics_iu3_miss_flush]
  port :icd_ics_iu2_wrong_ra_flush => [:iuq_ic_select0, :icd_ics_iu2_wrong_ra_flush]
  port :icd_ics_iu2_cam_etc_flush => [:iuq_ic_select0, :icd_ics_iu2_cam_etc_flush]
  port :icd_ics_iu2_ifar_eff => [:iuq_ic_select0, :icd_ics_iu2_ifar_eff]
  port :icd_ics_iu2_2ucode => [:iuq_ic_select0, :icd_ics_iu2_2ucode]
  port :icd_ics_iu2_2ucode_type => [:iuq_ic_select0, :icd_ics_iu2_2ucode_type]
  port :icd_ics_iu2_valid => [:iuq_ic_select0, :icd_ics_iu2_valid]
  port :icd_ics_iu2_read_erat_error => [:iuq_ic_select0, :icd_ics_iu2_read_erat_error]
  port :icd_ics_iu3_parity_flush => [:iuq_ic_select0, :icd_ics_iu3_parity_flush]
  port :icd_ics_iu3_ifar => [:iuq_ic_select0, :icd_ics_iu3_ifar]
  port :icd_ics_iu3_2ucode => [:iuq_ic_select0, :icd_ics_iu3_2ucode]
  port :icd_ics_iu3_2ucode_type => [:iuq_ic_select0, :icd_ics_iu3_2ucode_type]
  port [:iuq_ic_select0, :ic_bp_iu0_val] => :ic_bp_iu0_val
  port [:iuq_ic_select0, :ic_bp_iu0_ifar] => :ic_bp_iu0_ifar
  port [:iuq_ic_select0, :ic_bp_iu2_flush] => :ic_bp_iu2_flush
  port :bp_ic_iu2_redirect => [:iuq_ic_select0, :bp_ic_iu2_redirect]
  port :bp_ic_iu3_redirect => [:iuq_ic_select0, :bp_ic_iu3_redirect]
  port :bp_ic_iu4_redirect => [:iuq_ic_select0, :bp_ic_iu4_redirect]
  port :bp_ic_t0_redirect_ifar => [:iuq_ic_select0, :bp_ic_t0_redirect_ifar]
  port :uc_ic_hold => [:iuq_ic_select0, :uc_ic_hold]
  port :uc_iu4_flush => [:iuq_ic_select0, :uc_iu4_flush]
  port :uc_iu4_t0_flush_ifar => [:iuq_ic_select0, :uc_iu4_t0_flush_ifar]
  port :ib_ic_t0_need_fetch => [:iuq_ic_select0, :ib_ic_t0_need_fetch]
  port :pc_iu_event_bus_enable => [:iuq_ic_select0, :event_bus_enable]

  instance :iuq_ic_dir0, IuqIcDir
  port :vdd => [:iuq_ic_dir0, :vcs]
  port :vdd => [:iuq_ic_dir0, :vdd]
  port :gnd => [:iuq_ic_dir0, :gnd]
  port :clk => [:iuq_ic_dir0, :clk]
  port :rst => [:iuq_ic_dir0, :rst]
  port :pc_iu_func_sl_thold_0_b => [:iuq_ic_dir0, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_func_slp_sl_thold_0_b => [:iuq_ic_dir0, :pc_iu_func_slp_sl_thold_0_b]
  port :pc_iu_time_sl_thold_0 => [:iuq_ic_dir0, :pc_iu_time_sl_thold_0]
  port :pc_iu_repr_sl_thold_0 => [:iuq_ic_dir0, :pc_iu_repr_sl_thold_0]
  port :pc_iu_abst_sl_thold_0 => [:iuq_ic_dir0, :pc_iu_abst_sl_thold_0]
  port :pc_iu_abst_sl_thold_0_b => [:iuq_ic_dir0, :pc_iu_abst_sl_thold_0_b]
  port :pc_iu_abst_slp_sl_thold_0 => [:iuq_ic_dir0, :pc_iu_abst_slp_sl_thold_0]
  port :pc_iu_ary_nsl_thold_0 => [:iuq_ic_dir0, :pc_iu_ary_nsl_thold_0]
  port :pc_iu_ary_slp_nsl_thold_0 => [:iuq_ic_dir0, :pc_iu_ary_slp_nsl_thold_0]
  port :pc_iu_bolt_sl_thold_0 => [:iuq_ic_dir0, :pc_iu_bolt_sl_thold_0]
  port :pc_iu_sg_0 => [:iuq_ic_dir0, :pc_iu_sg_0]
  port :pc_iu_sg_1 => [:iuq_ic_dir0, :pc_iu_sg_1]
  port :force_t => [:iuq_ic_dir0, :force_t]
  port :funcslp_force => [:iuq_ic_dir0, :funcslp_force]
  port :abst_force => [:iuq_ic_dir0, :abst_force]
  port :d_mode => [:iuq_ic_dir0, :d_mode]
  port :delay_lclkr => [:iuq_ic_dir0, :delay_lclkr]
  port :mpw1_b => [:iuq_ic_dir0, :mpw1_b]
  port :mpw2_b => [:iuq_ic_dir0, :mpw2_b]
  port :clkoff_b => [:iuq_ic_dir0, :clkoff_b]
  port :act_dis => [:iuq_ic_dir0, :act_dis]
  port :g8t_clkoff_b => [:iuq_ic_dir0, :g8t_clkoff_b]
  port :g8t_d_mode => [:iuq_ic_dir0, :g8t_d_mode]
  port :g8t_delay_lclkr => [:iuq_ic_dir0, :g8t_delay_lclkr]
  port :g8t_mpw1_b => [:iuq_ic_dir0, :g8t_mpw1_b]
  port :g8t_mpw2_b => [:iuq_ic_dir0, :g8t_mpw2_b]
  port :g6t_clkoff_b => [:iuq_ic_dir0, :g6t_clkoff_b]
  port :g6t_act_dis => [:iuq_ic_dir0, :g6t_act_dis]
  port :g6t_d_mode => [:iuq_ic_dir0, :g6t_d_mode]
  port :g6t_delay_lclkr => [:iuq_ic_dir0, :g6t_delay_lclkr]
  port :g6t_mpw1_b => [:iuq_ic_dir0, :g6t_mpw1_b]
  port :g6t_mpw2_b => [:iuq_ic_dir0, :g6t_mpw2_b]
  port :tc_ac_ccflush_dc => [:iuq_ic_dir0, :tc_ac_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:iuq_ic_dir0, :tc_ac_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:iuq_ic_dir0, :tc_ac_scan_diag_dc]
  port :iuq_ic_dir0_func_scan_in => [:iuq_ic_dir0, :func_scan_in]
  port :iuq_ic_dir0_time_scan_in => [:iuq_ic_dir0, :time_scan_in]
  port :repr_scan_in => [:iuq_ic_dir0, :repr_scan_in]
  port :abst_scan_in => [:iuq_ic_dir0, :abst_scan_in]
  port [:iuq_ic_dir0, :func_scan_out] => :iuq_ic_dir0_func_scan_out
  port [:iuq_ic_dir0, :time_scan_out] => :iuq_ic_dir0_time_scan_out
  port [:iuq_ic_dir0, :repr_scan_out] => :repr_scan_out
  port [:iuq_ic_dir0, :abst_scan_out] => :abst_scan_out
  port :spr_ic_cls => [:iuq_ic_dir0, :spr_ic_cls]
  port :spr_ic_ierat_byp_dis => [:iuq_ic_dir0, :spr_ic_ierat_byp_dis]
  port :spr_ic_idir_way => [:iuq_ic_dir0, :spr_ic_idir_way]
  port [:iuq_ic_dir0, :ic_spr_idir_done] => :ic_spr_idir_done
  port [:iuq_ic_dir0, :ic_spr_idir_lru] => :ic_spr_idir_lru
  port [:iuq_ic_dir0, :ic_spr_idir_parity] => :ic_spr_idir_parity
  port [:iuq_ic_dir0, :ic_spr_idir_endian] => :ic_spr_idir_endian
  port [:iuq_ic_dir0, :ic_spr_idir_valid] => :ic_spr_idir_valid
  port [:iuq_ic_dir0, :ic_spr_idir_tag] => :ic_spr_idir_tag
  port [:iuq_ic_dir0, :ic_perf_t0_event] => :iuq_ic_dir0_ic_perf_t0_event
  port [:iuq_ic_dir0, :ic_perf_event] => :ic_perf_event
  port [:iuq_ic_dir0, :iu_pc_err_icache_parity] => :iu_pc_err_icache_parity
  port [:iuq_ic_dir0, :iu_pc_err_icachedir_parity] => :iu_pc_err_icachedir_parity
  port [:iuq_ic_dir0, :iu_pc_err_icachedir_multihit] => :iu_pc_err_icachedir_multihit
  port :pc_iu_inj_icache_parity => [:iuq_ic_dir0, :pc_iu_inj_icache_parity]
  port :pc_iu_inj_icachedir_parity => [:iuq_ic_dir0, :pc_iu_inj_icachedir_parity]
  port :pc_iu_inj_icachedir_multihit => [:iuq_ic_dir0, :pc_iu_inj_icachedir_multihit]
  port :pc_iu_abist_g8t_wenb => [:iuq_ic_dir0, :pc_iu_abist_g8t_wenb]
  port :pc_iu_abist_g8t1p_renb_0 => [:iuq_ic_dir0, :pc_iu_abist_g8t1p_renb_0]
  port :pc_iu_abist_di_0 => [:iuq_ic_dir0, :pc_iu_abist_di_0]
  port :pc_iu_abist_g8t_bw_1 => [:iuq_ic_dir0, :pc_iu_abist_g8t_bw_1]
  port :pc_iu_abist_g8t_bw_0 => [:iuq_ic_dir0, :pc_iu_abist_g8t_bw_0]
  port :pc_iu_abist_waddr_0 => [:iuq_ic_dir0, :pc_iu_abist_waddr_0]
  port :pc_iu_abist_raddr_0 => [:iuq_ic_dir0, :pc_iu_abist_raddr_0]
  port :pc_iu_abist_ena_dc => [:iuq_ic_dir0, :pc_iu_abist_ena_dc]
  port :pc_iu_abist_wl128_comp_ena => [:iuq_ic_dir0, :pc_iu_abist_wl128_comp_ena]
  port :pc_iu_abist_raw_dc_b => [:iuq_ic_dir0, :pc_iu_abist_raw_dc_b]
  port :pc_iu_abist_g8t_dcomp => [:iuq_ic_dir0, :pc_iu_abist_g8t_dcomp]
  port :pc_iu_abist_g6t_bw => [:iuq_ic_dir0, :pc_iu_abist_g6t_bw]
  port :pc_iu_abist_di_g6t_2r => [:iuq_ic_dir0, :pc_iu_abist_di_g6t_2r]
  port :pc_iu_abist_wl512_comp_ena => [:iuq_ic_dir0, :pc_iu_abist_wl512_comp_ena]
  port :pc_iu_abist_dcomp_g6t_2r => [:iuq_ic_dir0, :pc_iu_abist_dcomp_g6t_2r]
  port :pc_iu_abist_g6t_r_wb => [:iuq_ic_dir0, :pc_iu_abist_g6t_r_wb]
  port :an_ac_lbist_ary_wrt_thru_dc => [:iuq_ic_dir0, :an_ac_lbist_ary_wrt_thru_dc]
  port :pc_iu_bo_enable_2 => [:iuq_ic_dir0, :pc_iu_bo_enable_2]
  port :pc_iu_bo_reset => [:iuq_ic_dir0, :pc_iu_bo_reset]
  port :pc_iu_bo_unload => [:iuq_ic_dir0, :pc_iu_bo_unload]
  port :pc_iu_bo_repair => [:iuq_ic_dir0, :pc_iu_bo_repair]
  port :pc_iu_bo_shdata => [:iuq_ic_dir0, :pc_iu_bo_shdata]
  port :pc_iu_bo_select => [:iuq_ic_dir0, :pc_iu_bo_select]
  port [:iuq_ic_dir0, :iu_pc_bo_fail] => :iu_pc_bo_fail
  port [:iuq_ic_dir0, :iu_pc_bo_diagout] => :iu_pc_bo_diagout
  port [:iuq_ic_dir0, :iu_mm_ierat_epn] => :iu_mm_ierat_epn
  port [:iuq_ic_dir0, :iu_ierat_iu1_back_inv] => :iu_ierat_iu1_back_inv
  port :ierat_iu_iu2_rpn => [:iuq_ic_dir0, :ierat_iu_iu2_rpn]
  port :ierat_iu_iu2_wimge => [:iuq_ic_dir0, :ierat_iu_iu2_wimge]
  port :ierat_iu_iu2_u => [:iuq_ic_dir0, :ierat_iu_iu2_u]
  port :ierat_iu_iu2_error => [:iuq_ic_dir0, :ierat_iu_iu2_error]
  port :ierat_iu_iu2_miss => [:iuq_ic_dir0, :ierat_iu_iu2_miss]
  port :ierat_iu_iu2_multihit => [:iuq_ic_dir0, :ierat_iu_iu2_multihit]
  port :ierat_iu_iu2_isi => [:iuq_ic_dir0, :ierat_iu_iu2_isi]
  port :ierat_iu_iu2_flush_req => [:iuq_ic_dir0, :ierat_iu_iu2_flush_req]
  port :ierat_iu_cam_change => [:iuq_ic_dir0, :ierat_iu_cam_change]
  port :lq_iu_ici_val => [:iuq_ic_dir0, :lq_iu_ici_val]
  port :ics_icd_dir_rd_act => [:iuq_ic_dir0, :ics_icd_dir_rd_act]
  port :ics_icd_data_rd_act => [:iuq_ic_dir0, :ics_icd_data_rd_act]
  port :ics_icd_iu0_valid => [:iuq_ic_dir0, :ics_icd_iu0_valid]
  port :ics_icd_iu0_tid => [:iuq_ic_dir0, :ics_icd_iu0_tid]
  port :ics_icd_iu0_ifar => [:iuq_ic_dir0, :ics_icd_iu0_ifar]
  port :ics_icd_iu0_index51 => [:iuq_ic_dir0, :ics_icd_iu0_index51]
  port :ics_icd_iu0_inval => [:iuq_ic_dir0, :ics_icd_iu0_inval]
  port :ics_icd_iu0_2ucode => [:iuq_ic_dir0, :ics_icd_iu0_2ucode]
  port :ics_icd_iu0_2ucode_type => [:iuq_ic_dir0, :ics_icd_iu0_2ucode_type]
  port :ics_icd_iu0_prefetch => [:iuq_ic_dir0, :ics_icd_iu0_prefetch]
  port :ics_icd_iu0_read_erat => [:iuq_ic_dir0, :ics_icd_iu0_read_erat]
  port :ics_icd_iu0_spr_idir_read => [:iuq_ic_dir0, :ics_icd_iu0_spr_idir_read]
  port :ics_icd_iu1_flush => [:iuq_ic_dir0, :ics_icd_iu1_flush]
  port :ics_icd_iu2_flush => [:iuq_ic_dir0, :ics_icd_iu2_flush]
  port [:iuq_ic_dir0, :icd_ics_iu1_valid] => :icd_ics_iu1_valid
  port [:iuq_ic_dir0, :icd_ics_iu1_tid] => :icd_ics_iu1_tid
  port [:iuq_ic_dir0, :icd_ics_iu1_ifar] => :icd_ics_iu1_ifar
  port [:iuq_ic_dir0, :icd_ics_iu1_2ucode] => :icd_ics_iu1_2ucode
  port [:iuq_ic_dir0, :icd_ics_iu1_2ucode_type] => :icd_ics_iu1_2ucode_type
  port [:iuq_ic_dir0, :icd_ics_iu1_read_erat] => :icd_ics_iu1_read_erat
  port [:iuq_ic_dir0, :icd_ics_iu2_wrong_ra_flush] => :icd_ics_iu2_wrong_ra_flush
  port [:iuq_ic_dir0, :icd_ics_iu2_cam_etc_flush] => :icd_ics_iu2_cam_etc_flush
  port [:iuq_ic_dir0, :icd_ics_iu2_ifar_eff] => :icd_ics_iu2_ifar_eff
  port [:iuq_ic_dir0, :icd_ics_iu2_2ucode] => :icd_ics_iu2_2ucode
  port [:iuq_ic_dir0, :icd_ics_iu2_2ucode_type] => :icd_ics_iu2_2ucode_type
  port [:iuq_ic_dir0, :icd_ics_iu2_valid] => :icd_ics_iu2_valid
  port [:iuq_ic_dir0, :icd_ics_iu2_read_erat_error] => :icd_ics_iu2_read_erat_error
  port [:iuq_ic_dir0, :icd_ics_iu3_miss_flush] => :icd_ics_iu3_miss_flush
  port [:iuq_ic_dir0, :icd_ics_iu3_parity_flush] => :icd_ics_iu3_parity_flush
  port [:iuq_ic_dir0, :icd_ics_iu3_ifar] => :icd_ics_iu3_ifar
  port [:iuq_ic_dir0, :icd_ics_iu3_2ucode] => :icd_ics_iu3_2ucode
  port [:iuq_ic_dir0, :icd_ics_iu3_2ucode_type] => :icd_ics_iu3_2ucode_type
  port :icm_icd_lru_addr => [:iuq_ic_dir0, :icm_icd_lru_addr]
  port :icm_icd_dir_inval => [:iuq_ic_dir0, :icm_icd_dir_inval]
  port :icm_icd_dir_val => [:iuq_ic_dir0, :icm_icd_dir_val]
  port :icm_icd_data_write => [:iuq_ic_dir0, :icm_icd_data_write]
  port :icm_icd_reload_addr => [:iuq_ic_dir0, :icm_icd_reload_addr]
  port :icm_icd_reload_data => [:iuq_ic_dir0, :icm_icd_reload_data]
  port :icm_icd_reload_way => [:iuq_ic_dir0, :icm_icd_reload_way]
  port :icm_icd_load => [:iuq_ic_dir0, :icm_icd_load]
  port :icm_icd_load_addr => [:iuq_ic_dir0, :icm_icd_load_addr]
  port :icm_icd_load_2ucode => [:iuq_ic_dir0, :icm_icd_load_2ucode]
  port :icm_icd_load_2ucode_type => [:iuq_ic_dir0, :icm_icd_load_2ucode_type]
  port :icm_icd_dir_write => [:iuq_ic_dir0, :icm_icd_dir_write]
  port :icm_icd_dir_write_addr => [:iuq_ic_dir0, :icm_icd_dir_write_addr]
  port :icm_icd_dir_write_endian => [:iuq_ic_dir0, :icm_icd_dir_write_endian]
  port :icm_icd_dir_write_way => [:iuq_ic_dir0, :icm_icd_dir_write_way]
  port :icm_icd_lru_write => [:iuq_ic_dir0, :icm_icd_lru_write]
  port :icm_icd_lru_write_addr => [:iuq_ic_dir0, :icm_icd_lru_write_addr]
  port :icm_icd_lru_write_way => [:iuq_ic_dir0, :icm_icd_lru_write_way]
  port :icm_icd_ecc_inval => [:iuq_ic_dir0, :icm_icd_ecc_inval]
  port :icm_icd_ecc_addr => [:iuq_ic_dir0, :icm_icd_ecc_addr]
  port :icm_icd_ecc_way => [:iuq_ic_dir0, :icm_icd_ecc_way]
  port :icm_icd_iu3_ecc_fp_cancel => [:iuq_ic_dir0, :icm_icd_iu3_ecc_fp_cancel]
  port :icm_icd_any_reld_r2 => [:iuq_ic_dir0, :icm_icd_any_reld_r2]
  port [:iuq_ic_dir0, :icd_icm_miss] => :icd_icm_miss
  port [:iuq_ic_dir0, :icd_icm_prefetch] => :icd_icm_prefetch
  port [:iuq_ic_dir0, :icd_icm_tid] => :icd_icm_tid
  port [:iuq_ic_dir0, :icd_icm_addr_real] => :icd_icm_addr_real
  port [:iuq_ic_dir0, :icd_icm_addr_eff] => :icd_icm_addr_eff
  port [:iuq_ic_dir0, :icd_icm_wimge] => :icd_icm_wimge
  port [:iuq_ic_dir0, :icd_icm_userdef] => :icd_icm_userdef
  port [:iuq_ic_dir0, :icd_icm_2ucode] => :icd_icm_2ucode
  port [:iuq_ic_dir0, :icd_icm_2ucode_type] => :icd_icm_2ucode_type
  port [:iuq_ic_dir0, :icd_icm_iu2_inval] => :icd_icm_iu2_inval
  port [:iuq_ic_dir0, :icd_icm_any_iu2_valid] => :icd_icm_any_iu2_valid
  port [:iuq_ic_dir0, :icd_icm_row_lru] => :icd_icm_row_lru
  port [:iuq_ic_dir0, :icd_icm_row_val] => :icd_icm_row_val
  port [:iuq_ic_dir0, :ic_bp_iu2_t0_val] => :ic_bp_iu2_t0_val
  port [:iuq_ic_dir0, :ic_bp_iu2_ifar] => :ic_bp_iu2_ifar
  port [:iuq_ic_dir0, :ic_bp_iu2_2ucode] => :ic_bp_iu2_2ucode
  port [:iuq_ic_dir0, :ic_bp_iu2_2ucode_type] => :ic_bp_iu2_2ucode_type
  port [:iuq_ic_dir0, :ic_bp_iu2_error] => :ic_bp_iu2_error
  port [:iuq_ic_dir0, :ic_bp_iu3_flush] => :ic_bp_iu3_flush
  port [:iuq_ic_dir0, :ic_bp_iu2_0_instr] => :ic_bp_iu2_0_instr
  port [:iuq_ic_dir0, :ic_bp_iu2_1_instr] => :ic_bp_iu2_1_instr
  port [:iuq_ic_dir0, :ic_bp_iu2_2_instr] => :ic_bp_iu2_2_instr
  port [:iuq_ic_dir0, :ic_bp_iu2_3_instr] => :ic_bp_iu2_3_instr
  port :pc_iu_event_bus_enable => [:iuq_ic_dir0, :event_bus_enable]

  instance :iuq_ic_miss0, IuqIcMiss
  port :vdd => [:iuq_ic_miss0, :vdd]
  port :gnd => [:iuq_ic_miss0, :gnd]
  port :clk => [:iuq_ic_miss0, :clk]
  port :rst => [:iuq_ic_miss0, :rst]
  port :pc_iu_func_sl_thold_0_b => [:iuq_ic_miss0, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:iuq_ic_miss0, :pc_iu_sg_0]
  port :force_t => [:iuq_ic_miss0, :force_t]
  port :d_mode => [:iuq_ic_miss0, :d_mode]
  port :delay_lclkr => [:iuq_ic_miss0, :delay_lclkr]
  port :mpw1_b => [:iuq_ic_miss0, :mpw1_b]
  port :mpw2_b => [:iuq_ic_miss0, :mpw2_b]
  port :iuq_ic_miss0_scan_in => [:iuq_ic_miss0, :scan_in]
  port [:iuq_ic_miss0, :scan_out] => :iuq_ic_miss0_scan_out
  port :iu_flush => [:iuq_ic_miss0, :iu_flush]
  port :br_iu_redirect => [:iuq_ic_miss0, :br_iu_redirect]
  port :bp_ic_iu4_redirect => [:iuq_ic_miss0, :bp_ic_iu4_redirect]
  port [:iuq_ic_miss0, :ic_bp_iu3_ecc_err] => :ic_bp_iu3_ecc_err
  port :ics_icm_iu0_t0_ifar => [:iuq_ic_miss0, :ics_icm_iu0_t0_ifar]
  port :ics_icm_iu0_inval => [:iuq_ic_miss0, :ics_icm_iu0_inval]
  port :ics_icm_iu0_inval_addr => [:iuq_ic_miss0, :ics_icm_iu0_inval_addr]
  port :ics_icm_iu2_flush => [:iuq_ic_miss0, :ics_icm_iu2_flush]
  port [:iuq_ic_miss0, :icm_ics_hold_thread] => :icm_ics_hold_thread
  port [:iuq_ic_miss0, :icm_ics_hold_iu0] => :icm_ics_hold_iu0
  port [:iuq_ic_miss0, :icm_ics_iu3_miss_match] => :icm_ics_iu3_miss_match
  port [:iuq_ic_miss0, :icm_ics_iu3_ecc_fp_cancel] => :icm_ics_iu3_ecc_fp_cancel
  port [:iuq_ic_miss0, :icm_ics_iu0_preload_val] => :icm_ics_iu0_preload_val
  port [:iuq_ic_miss0, :icm_ics_iu0_preload_ifar] => :icm_ics_iu0_preload_ifar
  port [:iuq_ic_miss0, :icm_ics_prefetch_req] => :icm_ics_prefetch_req
  port [:iuq_ic_miss0, :icm_ics_prefetch_sm_idle] => :icm_ics_prefetch_sm_idle
  port [:iuq_ic_miss0, :icm_icd_lru_addr] => :icm_icd_lru_addr
  port [:iuq_ic_miss0, :icm_icd_dir_inval] => :icm_icd_dir_inval
  port [:iuq_ic_miss0, :icm_icd_dir_val] => :icm_icd_dir_val
  port [:iuq_ic_miss0, :icm_icd_data_write] => :icm_icd_data_write
  port [:iuq_ic_miss0, :icm_icd_reload_addr] => :icm_icd_reload_addr
  port [:iuq_ic_miss0, :icm_icd_reload_data] => :icm_icd_reload_data
  port [:iuq_ic_miss0, :icm_icd_reload_way] => :icm_icd_reload_way
  port [:iuq_ic_miss0, :icm_icd_load] => :icm_icd_load
  port [:iuq_ic_miss0, :icm_icd_load_addr] => :icm_icd_load_addr
  port [:iuq_ic_miss0, :icm_icd_load_2ucode] => :icm_icd_load_2ucode
  port [:iuq_ic_miss0, :icm_icd_load_2ucode_type] => :icm_icd_load_2ucode_type
  port [:iuq_ic_miss0, :icm_icd_dir_write] => :icm_icd_dir_write
  port [:iuq_ic_miss0, :icm_icd_dir_write_addr] => :icm_icd_dir_write_addr
  port [:iuq_ic_miss0, :icm_icd_dir_write_endian] => :icm_icd_dir_write_endian
  port [:iuq_ic_miss0, :icm_icd_dir_write_way] => :icm_icd_dir_write_way
  port [:iuq_ic_miss0, :icm_icd_lru_write] => :icm_icd_lru_write
  port [:iuq_ic_miss0, :icm_icd_lru_write_addr] => :icm_icd_lru_write_addr
  port [:iuq_ic_miss0, :icm_icd_lru_write_way] => :icm_icd_lru_write_way
  port [:iuq_ic_miss0, :icm_icd_ecc_inval] => :icm_icd_ecc_inval
  port [:iuq_ic_miss0, :icm_icd_ecc_addr] => :icm_icd_ecc_addr
  port [:iuq_ic_miss0, :icm_icd_ecc_way] => :icm_icd_ecc_way
  port [:iuq_ic_miss0, :icm_icd_iu3_ecc_fp_cancel] => :icm_icd_iu3_ecc_fp_cancel
  port [:iuq_ic_miss0, :icm_icd_any_reld_r2] => :icm_icd_any_reld_r2
  port :icd_icm_miss => [:iuq_ic_miss0, :icd_icm_miss]
  port :icd_icm_prefetch => [:iuq_ic_miss0, :icd_icm_prefetch]
  port :icd_icm_tid => [:iuq_ic_miss0, :icd_icm_tid]
  port :icd_icm_addr_real => [:iuq_ic_miss0, :icd_icm_addr_real]
  port :icd_icm_addr_eff => [:iuq_ic_miss0, :icd_icm_addr_eff]
  port :icd_icm_wimge => [:iuq_ic_miss0, :icd_icm_wimge]
  port :icd_icm_userdef => [:iuq_ic_miss0, :icd_icm_userdef]
  port :icd_icm_2ucode => [:iuq_ic_miss0, :icd_icm_2ucode]
  port :icd_icm_2ucode_type => [:iuq_ic_miss0, :icd_icm_2ucode_type]
  port :icd_icm_iu2_inval => [:iuq_ic_miss0, :icd_icm_iu2_inval]
  port :icd_icm_any_iu2_valid => [:iuq_ic_miss0, :icd_icm_any_iu2_valid]
  port :icd_icm_row_lru => [:iuq_ic_miss0, :icd_icm_row_lru]
  port :icd_icm_row_val => [:iuq_ic_miss0, :icd_icm_row_val]
  port [:iuq_ic_miss0, :ic_perf_t0_event] => :iuq_ic_miss0_ic_perf_t0_event
  port :cp_async_block => [:iuq_ic_miss0, :cp_async_block]
  port [:iuq_ic_miss0, :iu_mm_lmq_empty] => :iu_mm_lmq_empty
  port [:iuq_ic_miss0, :iu_xu_icache_quiesce] => :iu_xu_icache_quiesce
  port [:iuq_ic_miss0, :iu_pc_icache_quiesce] => :iu_pc_icache_quiesce
  port :an_ac_reld_data_vld => [:iuq_ic_miss0, :an_ac_reld_data_vld]
  port :an_ac_reld_core_tag => [:iuq_ic_miss0, :an_ac_reld_core_tag]
  port :an_ac_reld_qw => [:iuq_ic_miss0, :an_ac_reld_qw]
  port :an_ac_reld_data => [:iuq_ic_miss0, :an_ac_reld_data]
  port :an_ac_reld_ecc_err => [:iuq_ic_miss0, :an_ac_reld_ecc_err]
  port :an_ac_reld_ecc_err_ue => [:iuq_ic_miss0, :an_ac_reld_ecc_err_ue]
  port :spr_ic_cls => [:iuq_ic_miss0, :spr_ic_cls]
  port :spr_ic_bp_config => [:iuq_ic_miss0, :spr_ic_bp_config]
  port [:iuq_ic_miss0, :iu_lq_request] => :iu_lq_request
  port [:iuq_ic_miss0, :iu_lq_ctag] => :iu_lq_ctag
  port [:iuq_ic_miss0, :iu_lq_ra] => :iu_lq_ra
  port [:iuq_ic_miss0, :iu_lq_wimge] => :iu_lq_wimge
  port [:iuq_ic_miss0, :iu_lq_userdef] => :iu_lq_userdef
  port :pc_iu_event_bus_enable => [:iuq_ic_miss0, :event_bus_enable]

  instance :iuq_perf0, TriEventMux1t52
  port :vdd => [:iuq_perf0, :vd]
  port :gnd => [:iuq_perf0, :gd]
  port :spr_perf_event_mux_ctrls => [:iuq_perf0, :select_bits]
  port :unit_t0_events_in => [:iuq_perf0, :unit_events_in]
  port :event_bus_in => [:iuq_perf0, :event_bus_in]
  port [:iuq_perf0, :event_bus_out] => :iuq_perf0_event_bus_out

  instance :perf_bus_latch, TriRlmregP14
  port :vdd => [:perf_bus_latch, :vd]
  port :gnd => [:perf_bus_latch, :gd]
  port :clk => [:perf_bus_latch, :clk]
  port :rst => [:perf_bus_latch, :rst]
  port :pc_iu_event_bus_enable => [:perf_bus_latch, :act]
  port :force_t => [:perf_bus_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:perf_bus_latch, :thold_b]
  port :d_mode => [:perf_bus_latch, :d_mode]
  port :pc_iu_sg_0 => [:perf_bus_latch, :sg]
  port :delay_lclkr => [:perf_bus_latch, :delay_lclkr]
  port :mpw1_b => [:perf_bus_latch, :mpw1_b]
  port :mpw2_b => [:perf_bus_latch, :mpw2_b]
  port :perf_bus_latch_scin => [:perf_bus_latch, :scin]
  port :event_bus_out_d => [:perf_bus_latch, :din]
  port [:perf_bus_latch, :scout] => :perf_bus_latch_scout
  port [:perf_bus_latch, :dout] => :event_bus_out_l2

  instance :perv_3to2_reg, TriPlat28
  port :vdd => [:perv_3to2_reg, :vd]
  port :gnd => [:perv_3to2_reg, :gd]
  port :clk => [:perv_3to2_reg, :clk]
  port :rst => [:perv_3to2_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_3to2_reg, :flush]
  port :pc_iu_bo_enable_3 => [:perv_3to2_reg, :din]
  port [:perv_3to2_reg, :q] => :pc_iu_bo_enable_2

  instance :perv_2to1_reg, TriPlat117
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat117
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :clkoff_b => [:perv_lcbor, :clkoff_b]
  port :pc_iu_func_sl_thold_0 => [:perv_lcbor, :thold]
  port :pc_iu_sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :pc_iu_func_sl_thold_0_b

  instance :func_slp_lcbor, TriLcbor
  port :clkoff_b => [:func_slp_lcbor, :clkoff_b]
  port :pc_iu_func_slp_sl_thold_0 => [:func_slp_lcbor, :thold]
  port :pc_iu_sg_0 => [:func_slp_lcbor, :sg]
  port :act_dis => [:func_slp_lcbor, :act_dis]
  port [:func_slp_lcbor, :force_t] => :funcslp_force
  port [:func_slp_lcbor, :thold_b] => :pc_iu_func_slp_sl_thold_0_b

  instance :abst_lcbor, TriLcbor
  port :clkoff_b => [:abst_lcbor, :clkoff_b]
  port :pc_iu_abst_sl_thold_0 => [:abst_lcbor, :thold]
  port :pc_iu_sg_0 => [:abst_lcbor, :sg]
  port :act_dis => [:abst_lcbor, :act_dis]
  port [:abst_lcbor, :force_t] => :abst_force
  port [:abst_lcbor, :thold_b] => :pc_iu_abst_sl_thold_0_b

  behavior do
    br_iu_flush <= br_iu_redirect
    lcb_mpw1_dc_b <= mpw1_b.replicate(2)
    lcb_delay_lclkr_dc <= delay_lclkr.replicate(2)
    _unit_t0_events_en_1 = ((pc_iu_event_count_mode[2] & xu_iu_msr_pr) | ((pc_iu_event_count_mode[1] & (~xu_iu_msr_pr)) & xu_iu_msr_hv))
    unit_t0_events_en <= (_unit_t0_events_en_1 | ((pc_iu_event_count_mode[0] & (~xu_iu_msr_pr)) & (~xu_iu_msr_hv)))
    _unit_t0_events_in_2 = cat(
      ic_perf_t0_event, ic_perf_event, lit(0, width: 1), lit(0, width: 16), slice_ic_t0_perf_events,
      lit(0, width: 11)
    )
    unit_t0_events_in <= (_unit_t0_events_in_2 & unit_t0_events_en.replicate(63))
    event_bus_out <= event_bus_out_l2
    func_scan_in_cam <= func_scan_in
    _siv_3 = cat(
      iuq_ic_ierat0_ac_func_scan_out, iuq_ic_select0_func_scan_out, iuq_ic_dir0_func_scan_out,
      iuq_ic_miss0_scan_out, perf_bus_latch_scout[3..1]
    )
    siv <= cat(func_scan_out_cam, _siv_3)
    func_scan_out <= (perf_bus_latch_scout[0] & tc_ac_scan_dis_dc_b)
    tsiv <= cat(time_scan_in, iuq_ic_ierat0_time_scan_out)
    time_scan_out <= (iuq_ic_dir0_time_scan_out & tc_ac_scan_dis_dc_b)
    iuq_ic_ierat0_ac_func_scan_in <= cat(func_scan_out_cam, iuq_ic_ierat0_ac_func_scan_out[1])
    iuq_ic_ierat0_time_scan_in <= time_scan_in
    iuq_ic_ierat0_spr_ic_clockgate_dis <= lit(0, width: 1)
    iuq_ic_ierat0_pc_iu_trace_bus_enable <= lit(0, width: 1)
    iuq_ic_select0_func_scan_in <= iuq_ic_ierat0_ac_func_scan_out[0]
    iuq_ic_dir0_func_scan_in <= iuq_ic_select0_func_scan_out
    iuq_ic_dir0_time_scan_in <= iuq_ic_ierat0_time_scan_out
    iuq_ic_miss0_scan_in <= iuq_ic_dir0_func_scan_out
    event_bus_out_d <= iuq_perf0_event_bus_out
    perf_bus_latch_scin <= cat(iuq_ic_miss0_scan_out, perf_bus_latch_scout[3..1])
    perv_2to1_reg_din <= cat(
      pc_iu_func_sl_thold_2, pc_iu_func_slp_sl_thold_2, pc_iu_time_sl_thold_2, pc_iu_repr_sl_thold_2,
      pc_iu_abst_sl_thold_2, pc_iu_abst_slp_sl_thold_2, pc_iu_ary_nsl_thold_2,
      pc_iu_ary_slp_nsl_thold_2, pc_iu_regf_slp_sl_thold_2, pc_iu_bolt_sl_thold_2, pc_iu_sg_2
    )
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_bolt_sl_thold_1 <= perv_2to1_reg_q[1]
    pc_iu_regf_slp_sl_thold_1 <= perv_2to1_reg_q[2]
    pc_iu_ary_slp_nsl_thold_1 <= perv_2to1_reg_q[3]
    pc_iu_ary_nsl_thold_1 <= perv_2to1_reg_q[4]
    pc_iu_abst_slp_sl_thold_1 <= perv_2to1_reg_q[5]
    pc_iu_abst_sl_thold_1 <= perv_2to1_reg_q[6]
    pc_iu_repr_sl_thold_1 <= perv_2to1_reg_q[7]
    pc_iu_time_sl_thold_1 <= perv_2to1_reg_q[8]
    pc_iu_func_slp_sl_thold_1 <= perv_2to1_reg_q[9]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[10]
    perv_1to0_reg_din <= cat(
      pc_iu_func_sl_thold_1, pc_iu_func_slp_sl_thold_1, pc_iu_time_sl_thold_1, pc_iu_repr_sl_thold_1,
      pc_iu_abst_sl_thold_1, pc_iu_abst_slp_sl_thold_1, pc_iu_ary_nsl_thold_1,
      pc_iu_ary_slp_nsl_thold_1, pc_iu_regf_slp_sl_thold_1, pc_iu_bolt_sl_thold_1, pc_iu_sg_1
    )
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_bolt_sl_thold_0 <= perv_1to0_reg_q[1]
    pc_iu_regf_slp_sl_thold_0 <= perv_1to0_reg_q[2]
    pc_iu_ary_slp_nsl_thold_0 <= perv_1to0_reg_q[3]
    pc_iu_ary_nsl_thold_0 <= perv_1to0_reg_q[4]
    pc_iu_abst_slp_sl_thold_0 <= perv_1to0_reg_q[5]
    pc_iu_abst_sl_thold_0 <= perv_1to0_reg_q[6]
    pc_iu_repr_sl_thold_0 <= perv_1to0_reg_q[7]
    pc_iu_time_sl_thold_0 <= perv_1to0_reg_q[8]
    pc_iu_func_slp_sl_thold_0 <= perv_1to0_reg_q[9]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[10]
    sov <= cat(
      iuq_ic_ierat0_ac_func_scan_out, iuq_ic_select0_func_scan_out, iuq_ic_dir0_func_scan_out,
      iuq_ic_miss0_scan_out, perf_bus_latch_scout
    )
    tsov <= cat(iuq_ic_ierat0_time_scan_out, iuq_ic_dir0_time_scan_out)
    ic_perf_t0_event <= cat(
      iuq_ic_miss0_ic_perf_t0_event, iuq_ic_select0_ic_perf_t0_event, iuq_ic_dir0_ic_perf_t0_event
    )
  end
end
