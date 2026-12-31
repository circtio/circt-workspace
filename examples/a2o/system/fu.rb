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
# //*****************************************************************************
# //*
# //*  TITLE: fu
# //*
# //*  NAME:  fu.vhdl
# //*
# //*  DESC:   OO Top level Double Precision Floating Point Unit
# //*
# //*****************************************************************************

# dev/verilog/work/fu.v:44 (fixed configuration)
class Fu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu"
  end

  input :abst_scan_in
  input :an_ac_lbist_en_dc
  input :bcfg_scan_in
  input :ccfg_scan_in
  input :cp_axu_i0_t1_v
  input :cp_axu_i0_t0_t1_t, width: 3
  input :cp_axu_i0_t1_t1_t, width: 3
  input :cp_axu_i0_t0_t1_p, width: 6
  input :cp_axu_i0_t1_t1_p, width: 6
  input :cp_axu_i1_t1_v
  input :cp_axu_i1_t0_t1_t, width: 3
  input :cp_axu_i1_t1_t1_t, width: 3
  input :cp_axu_i1_t0_t1_p, width: 6
  input :cp_axu_i1_t1_t1_p, width: 6
  input :cp_flush
  input :cp_t0_next_itag, width: 7
  input :cp_t1_next_itag, width: 7
  input :dcfg_scan_in
  input :func_scan_in, width: 4
  input :gptr_scan_in
  input :iu_xx_t0_zap_itag, width: 7
  input :iu_xx_t1_zap_itag, width: 7
  input :debug_bus_in, width: 32
  input :coretrace_ctrls_in, width: 4
  output :debug_bus_out, width: 32
  output :coretrace_ctrls_out, width: 4
  input :event_bus_in, width: 4
  output :event_bus_out, width: 4
  input :lq_fu_ex4_eff_addr, width: 5
  input :lq_fu_ex5_load_data, width: 64
  input :lq_fu_ex5_load_le
  input :lq_fu_ex5_load_tag, width: 9
  input :lq_fu_ex5_load_val
  input :lq_fu_ex5_abort
  output :fu_lq_ex3_abort
  output :axu0_rv_ex2_s1_abort
  output :axu0_rv_ex2_s2_abort
  output :axu0_rv_ex2_s3_abort
  input :lq_gpr_rel_we
  input :lq_gpr_rel_le
  input :lq_gpr_rel_wa, width: 9
  input :lq_gpr_rel_wd, width: 64
  input :lq_rv_itag0, width: 7
  input :lq_rv_itag0_spec
  input :lq_rv_itag0_vld
  input :lq_rv_itag1_restart
  input :clk
  input :rst
  input :pc_fu_abist_di_0, width: 4
  input :pc_fu_abist_di_1, width: 4
  input :pc_fu_abist_ena_dc
  input :pc_fu_abist_grf_renb_0
  input :pc_fu_abist_grf_renb_1
  input :pc_fu_abist_grf_wenb_0
  input :pc_fu_abist_grf_wenb_1
  input :pc_fu_abist_raddr_0, width: 10
  input :pc_fu_abist_raddr_1, width: 10
  input :pc_fu_abist_raw_dc_b
  input :pc_fu_abist_waddr_0, width: 10
  input :pc_fu_abist_waddr_1, width: 10
  input :pc_fu_abist_wl144_comp_ena
  input :pc_fu_abst_sl_thold_3
  input :pc_fu_abst_slp_sl_thold_3
  input :pc_fu_ary_nsl_thold_3
  input :pc_fu_ary_slp_nsl_thold_3
  input :pc_fu_ccflush_dc
  input :pc_fu_cfg_sl_thold_3
  input :pc_fu_cfg_slp_sl_thold_3
  input :pc_fu_debug_mux_ctrls, width: 11
  input :pc_fu_event_count_mode, width: 3
  input :pc_fu_fce_3
  input :pc_fu_func_nsl_thold_3
  input :pc_fu_func_sl_thold_3, width: 2
  input :pc_fu_func_slp_nsl_thold_3
  input :pc_fu_func_slp_sl_thold_3, width: 2
  input :pc_fu_gptr_sl_thold_3
  input :pc_fu_inj_regfile_parity
  input :pc_fu_ram_active
  input :pc_fu_repr_sl_thold_3
  input :pc_fu_sg_3, width: 2
  input :pc_fu_time_sl_thold_3
  input :pc_fu_trace_bus_enable
  input :pc_fu_event_bus_enable
  input :pc_fu_instr_trace_mode
  input :pc_fu_instr_trace_tid, width: 2
  input :repr_scan_in
  input :rv_axu0_ex0_instr, width: 32
  input :rv_axu0_ex0_itag, width: 7
  input :rv_axu0_s1_p, width: 6
  input :rv_axu0_s1_t, width: 3
  input :rv_axu0_s1_v
  input :rv_axu0_s2_p, width: 6
  input :rv_axu0_s2_t, width: 3
  input :rv_axu0_s2_v
  input :rv_axu0_s3_p, width: 6
  input :rv_axu0_s3_t, width: 3
  input :rv_axu0_s3_v
  input :rv_axu0_ex0_t1_p, width: 6
  input :rv_axu0_ex0_t1_v
  input :rv_axu0_ex0_t2_p, width: 6
  input :rv_axu0_ex0_t3_p, width: 6
  input :rv_axu0_ex0_ucode, width: 3
  input :rv_axu0_vld
  input :slowspr_addr_in, width: 10
  input :slowspr_data_in, width: 64
  input :slowspr_done_in
  input :slowspr_etid_in, width: 2
  input :slowspr_rw_in
  input :slowspr_val_in
  input :tc_ac_scan_diag_dc
  input :tc_ac_scan_dis_dc_b
  input :time_scan_in
  input :xu_fu_msr_fe0
  input :xu_fu_msr_fe1
  input :xu_fu_msr_fp
  input :xu_fu_msr_gs
  input :xu_fu_msr_pr
  output :abst_scan_out
  output :axu0_cr_w4a, width: 5
  output :axu0_cr_w4d, width: 4
  output :axu0_cr_w4e
  output :axu0_iu_async_fex
  output :axu0_iu_exception, width: 4
  output :axu0_iu_exception_val
  output :axu0_iu_execute_vld
  output :axu0_iu_flush2ucode
  output :axu0_iu_flush2ucode_type
  output :axu0_iu_itag, width: 7
  output :axu0_iu_n_flush
  output :axu0_iu_n_np1_flush
  output :axu0_iu_np1_flush
  output :axu0_iu_perf_events, width: 4
  output :axu0_rv_itag, width: 7
  output :axu0_rv_itag_vld
  output :axu0_rv_itag_abort
  output :axu0_rv_ord_complete
  output :axu0_rv_hold_all
  output :axu1_iu_exception, width: 4
  output :axu1_iu_exception_val
  output :axu1_iu_execute_vld
  output :axu1_iu_flush2ucode
  output :axu1_iu_flush2ucode_type
  output :axu1_iu_itag, width: 7
  output :axu1_iu_n_flush
  output :axu1_iu_np1_flush
  output :axu1_rv_itag, width: 7
  output :axu1_rv_itag_vld
  output :axu1_rv_itag_abort
  output :axu1_iu_perf_events, width: 4
  output :axu1_rv_hold_all
  output :bcfg_scan_out
  output :ccfg_scan_out
  output :dcfg_scan_out
  output :fu_lq_ex2_store_data_val
  output :fu_lq_ex2_store_itag, width: 7
  output :fu_lq_ex3_store_data, width: 64
  output :fu_lq_ex3_sto_parity_err
  output :fu_pc_err_regfile_parity
  output :fu_pc_err_regfile_ue
  output :fu_pc_ram_data, width: 64
  output :fu_pc_ram_data_val
  output :func_scan_out, width: 4
  output :gptr_scan_out
  output :repr_scan_out
  output :slowspr_addr_out, width: 10
  output :slowspr_data_out, width: 64
  output :slowspr_done_out
  output :slowspr_etid_out, width: 2
  output :slowspr_rw_out
  output :slowspr_val_out
  output :time_scan_out

  wire :vdd
  wire :gnd
  wire :vcs
  wire :abst_sl_thold_1
  wire :act_dis
  wire :ary_nsl_thold_1
  wire :cfg_sl_thold_1
  wire :clkoff_dc_b
  wire :gptr_scan_io
  wire :delay_lclkr_dc, width: 10
  wire :f_add_ex5_fpcc_iu, width: 4
  wire :f_byp_ex1_s_expo, width: 11
  wire :f_byp_ex1_s_frac, width: 53
  wire :f_byp_ex1_s_sign
  wire :f_dcd_ex1_act
  wire :f_dcd_ex1_aop_valid
  wire :f_dcd_ex1_bop_valid
  wire :f_dcd_ex1_thread, width: 2
  wire :f_dcd_ex1_bypsel_a_load0
  wire :f_dcd_ex1_bypsel_a_load1
  wire :f_dcd_ex1_bypsel_a_load2
  wire :f_dcd_ex1_bypsel_a_reload0
  wire :f_dcd_ex1_bypsel_a_reload1
  wire :f_dcd_ex1_bypsel_a_reload2
  wire :f_dcd_ex1_bypsel_a_res0
  wire :f_dcd_ex1_bypsel_a_res1
  wire :f_dcd_ex1_bypsel_a_res2
  wire :f_dcd_ex1_bypsel_b_load0
  wire :f_dcd_ex1_bypsel_b_load1
  wire :f_dcd_ex1_bypsel_b_load2
  wire :f_dcd_ex1_bypsel_b_reload0
  wire :f_dcd_ex1_bypsel_b_reload1
  wire :f_dcd_ex1_bypsel_b_reload2
  wire :f_dcd_ex1_bypsel_b_res0
  wire :f_dcd_ex1_bypsel_b_res1
  wire :f_dcd_ex1_bypsel_b_res2
  wire :f_dcd_ex1_bypsel_c_load0
  wire :f_dcd_ex1_bypsel_c_load1
  wire :f_dcd_ex1_bypsel_c_load2
  wire :f_dcd_ex1_bypsel_c_reload0
  wire :f_dcd_ex1_bypsel_c_reload1
  wire :f_dcd_ex1_bypsel_c_reload2
  wire :f_dcd_ex1_bypsel_c_res0
  wire :f_dcd_ex1_bypsel_c_res1
  wire :f_dcd_ex1_bypsel_c_res2
  wire :f_dcd_ex1_bypsel_s_load0
  wire :f_dcd_ex1_bypsel_s_load1
  wire :f_dcd_ex1_bypsel_s_load2
  wire :f_dcd_ex1_bypsel_s_reload0
  wire :f_dcd_ex1_bypsel_s_reload1
  wire :f_dcd_ex1_bypsel_s_reload2
  wire :f_dcd_msr_fp_act
  wire :f_dcd_ex1_bypsel_s_res0
  wire :f_dcd_ex1_bypsel_s_res1
  wire :f_dcd_ex1_bypsel_s_res2
  wire :f_dcd_ex1_compare_b
  wire :f_dcd_ex1_cop_valid
  wire :f_dcd_ex1_divsqrt_cr_bf, width: 5
  wire :f_dcd_axucr0_deno
  wire :f_dcd_ex1_emin_dp
  wire :f_dcd_ex1_emin_sp
  wire :f_dcd_ex1_est_recip_b
  wire :f_dcd_ex1_est_rsqrt_b
  wire :f_dcd_ex1_force_excp_dis
  wire :f_dcd_ex1_force_pass_b
  wire :f_dcd_ex1_fpscr_addr, width: 6
  wire :f_dcd_ex1_fpscr_bit_data_b, width: 4
  wire :f_dcd_ex1_fpscr_bit_mask_b, width: 4
  wire :f_dcd_ex1_fpscr_nib_mask_b, width: 9
  wire :f_dcd_ex1_from_integer_b
  wire :f_dcd_ex1_frsp_b
  wire :f_dcd_ex1_fsel_b
  wire :f_dcd_ex1_ftdiv
  wire :f_dcd_ex1_ftsqrt
  wire :f_dcd_ex1_instr_frt, width: 6
  wire :f_dcd_ex1_instr_tid, width: 4
  wire :f_dcd_ex1_inv_sign_b
  wire :f_dcd_ex1_itag, width: 7
  wire :f_dcd_ex1_log2e_b
  wire :f_dcd_ex1_math_b
  wire :f_dcd_ex1_mcrfs_b
  wire :f_dcd_ex1_move_b
  wire :f_dcd_ex1_mtfsbx_b
  wire :f_dcd_ex1_mtfsf_b
  wire :f_dcd_ex1_mtfsfi_b
  wire :f_dcd_ex1_mv_from_scr_b
  wire :f_dcd_ex1_mv_to_scr_b
  wire :f_dcd_ex1_nj_deni
  wire :f_dcd_ex1_nj_deno
  wire :f_dcd_ex1_op_rnd_b, width: 2
  wire :f_dcd_ex1_op_rnd_v_b
  wire :f_dcd_ex1_ordered_b
  wire :f_dcd_ex1_pow2e_b
  wire :f_dcd_ex1_prenorm_b
  wire :f_dcd_ex1_rnd_to_int_b
  wire :f_dcd_ex1_sgncpy_b
  wire :f_dcd_ex1_sign_ctl_b, width: 2
  wire :f_dcd_ex1_sp
  wire :f_dcd_ex1_sp_conv_b
  wire :f_dcd_ex1_sto_dp
  wire :f_dcd_ex1_sto_sp
  wire :f_dcd_ex1_sto_wd
  wire :f_dcd_ex1_sub_op_b
  wire :f_dcd_ex1_thread_b, width: 4
  wire :f_dcd_ex1_to_integer_b
  wire :f_dcd_ex1_uc_end
  wire :f_dcd_ex1_uc_fa_pos
  wire :f_dcd_ex1_uc_fb_0_5
  wire :f_dcd_ex1_uc_fb_0_75
  wire :f_dcd_ex1_uc_fb_1_0
  wire :f_dcd_ex1_uc_fb_pos
  wire :f_dcd_ex1_uc_fc_0_5
  wire :f_dcd_ex1_uc_fc_1_0
  wire :f_dcd_ex1_uc_fc_1_minus
  wire :f_dcd_ex1_uc_fc_hulp
  wire :f_dcd_ex1_uc_fc_pos
  wire :f_dcd_ex1_uc_ft_neg
  wire :f_dcd_ex1_uc_ft_pos
  wire :f_dcd_ex1_uc_mid
  wire :f_dcd_ex1_uc_special
  wire :f_dcd_ex1_uns_b
  wire :f_dcd_ex1_word_b
  wire :f_dcd_ex2_divsqrt_v
  wire :f_dcd_ex2_divsqrt_hole_v
  wire :f_dcd_ex3_uc_gs, width: 2
  wire :f_dcd_ex3_uc_gs_v
  wire :f_dcd_ex3_uc_inc_lsb
  wire :f_dcd_ex3_uc_vxidi
  wire :f_dcd_ex3_uc_vxsnan
  wire :f_dcd_ex3_uc_vxsqrt
  wire :f_dcd_ex3_uc_vxzdz
  wire :f_dcd_ex3_uc_zx
  wire :f_dcd_ex6_frt_tid, width: 2
  wire :f_dcd_ex7_cancel
  wire :f_dcd_ex7_fpscr_addr, width: 6
  wire :f_dcd_ex7_fpscr_wr
  wire :f_dcd_ex7_frt_addr, width: 6
  wire :f_dcd_ex7_frt_tid, width: 2
  wire :f_dcd_ex7_frt_wen
  wire :f_dcd_flush, width: 2
  wire :f_dcd_rf0_fra, width: 6
  wire :f_dcd_rf0_frb, width: 6
  wire :f_dcd_rf0_frc, width: 6
  wire :f_dcd_rf0_tid, width: 2
  wire :f_dcd_ex0_div
  wire :f_dcd_ex0_divs
  wire :f_dcd_ex0_record_v
  wire :f_dcd_ex0_sqrt
  wire :f_dcd_ex0_sqrts
  wire :f_dcd_si
  wire :f_dcd_so
  wire :f_dsq_ex5_divsqrt_itag, width: 7
  wire :f_dsq_ex5_divsqrt_v, width: 2
  wire :f_dsq_ex6_divsqrt_cr_bf, width: 5
  wire :f_dsq_ex6_divsqrt_fpscr_addr, width: 6
  wire :f_dsq_ex6_divsqrt_instr_frt, width: 6
  wire :f_dsq_ex6_divsqrt_instr_tid, width: 4
  wire :f_dsq_ex3_hangcounter_trigger_int
  wire :f_dcd_rv_hold_all_int
  wire :f_dsq_ex6_divsqrt_record_v
  wire :f_dsq_ex6_divsqrt_v, width: 2
  wire :f_dsq_ex6_divsqrt_v_suppress
  wire :f_dsq_debug, width: 64
  wire :f_ex3_b_den_flush
  wire :f_fpr_ex1_a_expo, width: 13
  wire :f_fpr_ex1_a_frac, width: 53
  wire :f_fpr_ex1_a_sign
  wire :f_fpr_ex1_b_expo, width: 13
  wire :f_fpr_ex1_b_frac, width: 53
  wire :f_fpr_ex1_b_sign
  wire :f_fpr_ex1_c_expo, width: 13
  wire :f_fpr_ex1_c_frac, width: 53
  wire :f_fpr_ex1_c_sign
  wire :f_fpr_ex1_s_expo, width: 11
  wire :f_fpr_ex1_s_frac, width: 53
  wire :f_fpr_ex1_s_sign
  wire :f_fpr_ex2_a_par, width: 8
  wire :f_fpr_ex2_b_par, width: 8
  wire :f_fpr_ex2_c_par, width: 8
  wire :f_fpr_ex2_s_expo_extra, width: 2
  wire :f_fpr_ex2_s_par, width: 8
  wire :f_fpr_ex6_load_addr, width: 8
  wire :f_fpr_ex6_load_expo, width: 11
  wire :f_fpr_ex6_load_frac, width: 53
  wire :f_fpr_ex6_load_sign
  wire :f_fpr_ex6_load_v
  wire :f_fpr_ex7_load_expo, width: 11
  wire :f_fpr_ex7_load_frac, width: 53
  wire :f_fpr_ex7_load_sign
  wire :f_fpr_ex8_load_expo, width: 11
  wire :f_fpr_ex8_load_frac, width: 53
  wire :f_fpr_ex8_load_sign
  wire :f_fpr_ex8_frt_expo, width: 13
  wire :f_fpr_ex8_frt_frac, width: 53
  wire :f_fpr_ex8_frt_sign
  wire :f_fpr_ex6_reload_v
  wire :f_fpr_ex6_reload_addr, width: 8
  wire :f_fpr_ex6_reload_expo, width: 11
  wire :f_fpr_ex6_reload_frac, width: 53
  wire :f_fpr_ex6_reload_sign
  wire :f_fpr_ex7_reload_expo, width: 11
  wire :f_fpr_ex7_reload_frac, width: 53
  wire :f_fpr_ex7_reload_sign
  wire :f_fpr_ex8_reload_expo, width: 11
  wire :f_fpr_ex8_reload_frac, width: 53
  wire :f_fpr_ex8_reload_sign
  wire :f_dcd_ex1_sto_act
  wire :f_dcd_ex1_sto_v
  wire :f_dcd_ex1_mad_act
  wire :f_fpr_ex9_frt_expo, width: 13
  wire :f_fpr_ex9_frt_frac, width: 53
  wire :f_fpr_ex9_frt_sign
  wire :f_fpr_si
  wire :f_fpr_so
  wire :f_mad_ex3_a_parity_check
  wire :f_mad_ex3_b_parity_check
  wire :f_mad_ex3_c_parity_check
  wire :f_mad_ex4_uc_res_sign
  wire :f_mad_ex4_uc_round_mode, width: 2
  wire :f_mad_ex4_uc_special
  wire :f_mad_ex4_uc_vxidi
  wire :f_mad_ex4_uc_vxsnan
  wire :f_mad_ex4_uc_vxsqrt
  wire :f_mad_ex4_uc_vxzdz
  wire :f_mad_ex4_uc_zx
  wire :f_mad_ex7_uc_sign
  wire :f_mad_ex7_uc_zero
  wire :f_mad_si, width: 19
  wire :f_mad_so, width: 19
  wire :f_pic_ex6_fpr_wr_dis_b
  wire :f_pic_ex6_scr_upd_move_b
  wire :f_rnd_ex7_res_expo, width: 13
  wire :f_rnd_ex7_res_frac, width: 53
  wire :f_rnd_ex7_res_sign
  wire :f_rv_si
  wire :f_rv_so
  wire :f_scr_cpl_fx_thread0, width: 4
  wire :f_scr_cpl_fx_thread1, width: 4
  wire :f_scr_ex8_cr_fld, width: 4
  wire :f_scr_ex8_fx_thread0, width: 4
  wire :f_scr_ex8_fx_thread1, width: 4
  wire :f_scr_ex6_fpscr_ni_thr0_int
  wire :f_scr_ex6_fpscr_ni_thr1_int
  wire :f_sto_ex3_s_parity_check
  wire :f_sto_si
  wire :f_sto_so
  wire :fce_1
  wire :fpu_enable
  wire :func_sl_thold_1, width: 2
  wire :gptr_sl_thold_0
  wire :func_slp_sl_thold_1
  wire :axu0_iu_perf_events_int, width: 4
  wire :axu1_iu_perf_events_int, width: 4
  wire :iu_fu_rf0_instr_match
  wire :iu_fu_rf0_instr_v
  wire :iu_fu_rf0_tid
  wire :iu_fu_ex0_itag, width: 7
  wire :iu_fu_rf0_ldst_tag, width: 10
  wire :mpw1_dc_b, width: 10
  wire :mpw2_dc_b, width: 2
  wire :sg_1, width: 2
  wire :tidn
  wire :time_sl_thold_1
  wire :tiup
  wire :rf0_act_b
  wire :f_dcd_perr_sm_running
  wire :f_dcd_ex2_perr_force_c
  wire :f_dcd_ex2_perr_fsel_ovrd
  wire :fpr_delay_lclkra, width: 2
  wire :fpr_delay_lclkrb, width: 2
  wire :fpr_mpw1_ba, width: 2
  wire :fpr_mpw1_bb, width: 2
  wire :fpr_thold_1
  wire :fpr_sg_1
  wire :fpr_gptr_scan_in
  wire :sto_delay_lclkr, width: 2
  wire :sto_mpw1_b, width: 2
  wire :sto_mpw2_b
  wire :sto_sg_1
  wire :sto_thold_1
  wire :mad_f_byp_ex1_s_expo, width: 11
  wire :mad_f_mad_ex4_uc_round_mode, width: 2
  wire :mad_scan_out, width: 19
  wire :mad_delay_lclkr, width: 7
  wire :mad_mpw1_b, width: 7
  wire :mad_thold_1
  wire :mad_sg_1
  wire :dcd_sg_1
  wire :dcd_thold_1
  wire :func_scan_out_0_0
  wire :func_scan_out_1_1
  wire :func_scan_out_2_2
  wire :func_scan_out_3_3
  wire :f_mad_si_0_0
  wire :f_mad_si_1_1
  wire :f_mad_si_2_2
  wire :f_mad_si_3_3
  wire :f_mad_si_4_4
  wire :f_mad_si_5_5
  wire :f_mad_si_6_6
  wire :f_mad_si_7_7
  wire :f_mad_si_8_8
  wire :f_mad_si_9_9
  wire :f_mad_si_10_10
  wire :f_mad_si_11_11
  wire :f_mad_si_12_12
  wire :f_mad_si_13_13
  wire :f_mad_si_14_14
  wire :f_mad_si_15_15
  wire :f_mad_si_16_16
  wire :f_mad_si_17_17
  wire :f_mad_si_18_18

  instance :prv, FuPerv
  port :vdd => [:prv, :vdd]
  port :gnd => [:prv, :gnd]
  port :clk => [:prv, :clk]
  port :rst => [:prv, :rst]
  port :pc_fu_sg_3 => [:prv, :pc_fu_sg_3]
  port :pc_fu_abst_sl_thold_3 => [:prv, :pc_fu_abst_sl_thold_3]
  port :pc_fu_func_sl_thold_3 => [:prv, :pc_fu_func_sl_thold_3]
  port :pc_fu_func_slp_sl_thold_3 => [:prv, :pc_fu_func_slp_sl_thold_3]
  port :pc_fu_gptr_sl_thold_3 => [:prv, :pc_fu_gptr_sl_thold_3]
  port :pc_fu_time_sl_thold_3 => [:prv, :pc_fu_time_sl_thold_3]
  port :pc_fu_ary_nsl_thold_3 => [:prv, :pc_fu_ary_nsl_thold_3]
  port :pc_fu_cfg_sl_thold_3 => [:prv, :pc_fu_cfg_sl_thold_3]
  port :pc_fu_repr_sl_thold_3 => [:prv, :pc_fu_repr_sl_thold_3]
  port :pc_fu_fce_3 => [:prv, :pc_fu_fce_3]
  port :pc_fu_ccflush_dc => [:prv, :tc_ac_ccflush_dc]
  port :tc_ac_scan_diag_dc => [:prv, :tc_ac_scan_diag_dc]
  port [:prv, :abst_sl_thold_1] => :abst_sl_thold_1
  port [:prv, :func_sl_thold_1] => :func_sl_thold_1
  port [:prv, :time_sl_thold_1] => :time_sl_thold_1
  port [:prv, :ary_nsl_thold_1] => :ary_nsl_thold_1
  port [:prv, :cfg_sl_thold_1] => :cfg_sl_thold_1
  port [:prv, :gptr_sl_thold_0] => :gptr_sl_thold_0
  port [:prv, :func_slp_sl_thold_1] => :func_slp_sl_thold_1
  port [:prv, :fce_1] => :fce_1
  port [:prv, :sg_1] => :sg_1
  port [:prv, :clkoff_dc_b] => :clkoff_dc_b
  port [:prv, :act_dis] => :act_dis
  port [:prv, :delay_lclkr_dc] => :delay_lclkr_dc
  port [:prv, :mpw1_dc_b] => :mpw1_dc_b
  port [:prv, :mpw2_dc_b] => :mpw2_dc_b
  port :repr_scan_in => [:prv, :repr_scan_in]
  port [:prv, :repr_scan_out] => :repr_scan_out
  port :gptr_scan_in => [:prv, :gptr_scan_in]
  port [:prv, :gptr_scan_out] => :gptr_scan_out

  instance :fpr, FuFpr
  port :clk => [:fpr, :clk]
  port :rst => [:fpr, :rst]
  port :clkoff_dc_b => [:fpr, :clkoff_b]
  port :act_dis => [:fpr, :act_dis]
  port :pc_fu_ccflush_dc => [:fpr, :flush]
  port :fpr_delay_lclkra => [:fpr, :delay_lclkra]
  port :fpr_delay_lclkrb => [:fpr, :delay_lclkrb]
  port :fpr_mpw1_ba => [:fpr, :mpw1_ba]
  port :fpr_mpw1_bb => [:fpr, :mpw1_bb]
  port :mpw2_dc_b => [:fpr, :mpw2_b]
  port :abst_sl_thold_1 => [:fpr, :abst_sl_thold_1]
  port :time_sl_thold_1 => [:fpr, :time_sl_thold_1]
  port :ary_nsl_thold_1 => [:fpr, :ary_nsl_thold_1]
  port :gptr_sl_thold_0 => [:fpr, :gptr_sl_thold_0]
  port :fce_1 => [:fpr, :fce_1]
  port :fpr_thold_1 => [:fpr, :thold_1]
  port :fpr_sg_1 => [:fpr, :sg_1]
  port :tc_ac_scan_dis_dc_b => [:fpr, :scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:fpr, :scan_diag_dc]
  port :an_ac_lbist_en_dc => [:fpr, :lbist_en_dc]
  port :f_fpr_si => [:fpr, :f_fpr_si]
  port [:fpr, :f_fpr_so] => :f_fpr_so
  port :abst_scan_in => [:fpr, :f_fpr_ab_si]
  port [:fpr, :f_fpr_ab_so] => :abst_scan_out
  port :time_scan_in => [:fpr, :time_scan_in]
  port [:fpr, :time_scan_out] => :time_scan_out
  port :fpr_gptr_scan_in => [:fpr, :gptr_scan_in]
  port :vdd => [:fpr, :vdd]
  port :gnd => [:fpr, :gnd]
  port :pc_fu_abist_di_0 => [:fpr, :pc_fu_abist_di_0]
  port :pc_fu_abist_di_1 => [:fpr, :pc_fu_abist_di_1]
  port :pc_fu_abist_ena_dc => [:fpr, :pc_fu_abist_ena_dc]
  port :pc_fu_abist_grf_renb_0 => [:fpr, :pc_fu_abist_grf_renb_0]
  port :pc_fu_abist_grf_renb_1 => [:fpr, :pc_fu_abist_grf_renb_1]
  port :pc_fu_abist_grf_wenb_0 => [:fpr, :pc_fu_abist_grf_wenb_0]
  port :pc_fu_abist_grf_wenb_1 => [:fpr, :pc_fu_abist_grf_wenb_1]
  port :pc_fu_abist_raddr_0 => [:fpr, :pc_fu_abist_raddr_0]
  port :pc_fu_abist_raddr_1 => [:fpr, :pc_fu_abist_raddr_1]
  port :pc_fu_abist_raw_dc_b => [:fpr, :pc_fu_abist_raw_dc_b]
  port :pc_fu_abist_waddr_0 => [:fpr, :pc_fu_abist_waddr_0]
  port :pc_fu_abist_waddr_1 => [:fpr, :pc_fu_abist_waddr_1]
  port :pc_fu_abist_wl144_comp_ena => [:fpr, :pc_fu_abist_wl144_comp_ena]
  port :pc_fu_inj_regfile_parity => [:fpr, :pc_fu_inj_regfile_parity]
  port :f_dcd_msr_fp_act => [:fpr, :f_dcd_msr_fp_act]
  port :rv_axu0_s1_v => [:fpr, :iu_fu_rf0_fra_v]
  port :rv_axu0_s2_v => [:fpr, :iu_fu_rf0_frb_v]
  port :rv_axu0_s3_v => [:fpr, :iu_fu_rf0_frc_v]
  port :tiup => [:fpr, :iu_fu_rf0_str_v]
  port :iu_fu_rf0_tid => [:fpr, :iu_fu_rf0_tid]
  port :f_dcd_rf0_fra => [:fpr, :f_dcd_rf0_fra]
  port :f_dcd_rf0_frb => [:fpr, :f_dcd_rf0_frb]
  port :f_dcd_rf0_frc => [:fpr, :f_dcd_rf0_frc]
  port :f_dcd_rf0_tid => [:fpr, :f_dcd_rf0_tid]
  port :iu_fu_rf0_ldst_tag => [:fpr, :iu_fu_rf0_ldst_tag]
  port :f_dcd_ex6_frt_tid => [:fpr, :f_dcd_ex6_frt_tid]
  port :f_dcd_ex7_frt_addr => [:fpr, :f_dcd_ex7_frt_addr]
  port :f_dcd_ex7_frt_tid => [:fpr, :f_dcd_ex7_frt_tid]
  port :f_dcd_ex7_frt_wen => [:fpr, :f_dcd_ex7_frt_wen]
  port :f_rnd_ex7_res_expo => [:fpr, :f_rnd_ex7_res_expo]
  port :f_rnd_ex7_res_frac => [:fpr, :f_rnd_ex7_res_frac]
  port :f_rnd_ex7_res_sign => [:fpr, :f_rnd_ex7_res_sign]
  port :lq_fu_ex5_load_val => [:fpr, :xu_fu_ex5_load_val]
  port :lq_fu_ex5_load_tag => [:fpr, :xu_fu_ex5_load_tag]
  port :lq_fu_ex5_load_data => [:fpr, :xu_fu_ex5_load_data]
  port :lq_gpr_rel_we => [:fpr, :lq_gpr_rel_we]
  port :lq_gpr_rel_le => [:fpr, :lq_gpr_rel_le]
  port :lq_gpr_rel_wa => [:fpr, :lq_gpr_rel_wa]
  port :lq_gpr_rel_wd => [:fpr, :lq_gpr_rel_wd]
  port [:fpr, :f_fpr_ex6_load_addr] => :f_fpr_ex6_load_addr
  port [:fpr, :f_fpr_ex6_load_v] => :f_fpr_ex6_load_v
  port [:fpr, :f_fpr_ex6_reload_addr] => :f_fpr_ex6_reload_addr
  port [:fpr, :f_fpr_ex6_reload_v] => :f_fpr_ex6_reload_v
  port [:fpr, :f_fpr_ex1_s_sign] => :f_fpr_ex1_s_sign
  port [:fpr, :f_fpr_ex1_s_expo] => :f_fpr_ex1_s_expo
  port [:fpr, :f_fpr_ex1_s_frac] => :f_fpr_ex1_s_frac
  port [:fpr, :f_fpr_ex1_a_sign] => :f_fpr_ex1_a_sign
  port [:fpr, :f_fpr_ex1_a_expo] => :f_fpr_ex1_a_expo
  port [:fpr, :f_fpr_ex1_a_frac] => :f_fpr_ex1_a_frac
  port [:fpr, :f_fpr_ex1_c_sign] => :f_fpr_ex1_c_sign
  port [:fpr, :f_fpr_ex1_c_expo] => :f_fpr_ex1_c_expo
  port [:fpr, :f_fpr_ex1_c_frac] => :f_fpr_ex1_c_frac
  port [:fpr, :f_fpr_ex1_b_sign] => :f_fpr_ex1_b_sign
  port [:fpr, :f_fpr_ex1_b_expo] => :f_fpr_ex1_b_expo
  port [:fpr, :f_fpr_ex1_b_frac] => :f_fpr_ex1_b_frac
  port [:fpr, :f_fpr_ex8_frt_sign] => :f_fpr_ex8_frt_sign
  port [:fpr, :f_fpr_ex8_frt_expo] => :f_fpr_ex8_frt_expo
  port [:fpr, :f_fpr_ex8_frt_frac] => :f_fpr_ex8_frt_frac
  port [:fpr, :f_fpr_ex9_frt_sign] => :f_fpr_ex9_frt_sign
  port [:fpr, :f_fpr_ex9_frt_expo] => :f_fpr_ex9_frt_expo
  port [:fpr, :f_fpr_ex9_frt_frac] => :f_fpr_ex9_frt_frac
  port [:fpr, :f_fpr_ex6_load_sign] => :f_fpr_ex6_load_sign
  port [:fpr, :f_fpr_ex6_load_expo] => :f_fpr_ex6_load_expo
  port [:fpr, :f_fpr_ex6_load_frac] => :f_fpr_ex6_load_frac
  port [:fpr, :f_fpr_ex7_load_sign] => :f_fpr_ex7_load_sign
  port [:fpr, :f_fpr_ex7_load_expo] => :f_fpr_ex7_load_expo
  port [:fpr, :f_fpr_ex7_load_frac] => :f_fpr_ex7_load_frac
  port [:fpr, :f_fpr_ex8_load_sign] => :f_fpr_ex8_load_sign
  port [:fpr, :f_fpr_ex8_load_expo] => :f_fpr_ex8_load_expo
  port [:fpr, :f_fpr_ex8_load_frac] => :f_fpr_ex8_load_frac
  port [:fpr, :f_fpr_ex6_reload_sign] => :f_fpr_ex6_reload_sign
  port [:fpr, :f_fpr_ex6_reload_expo] => :f_fpr_ex6_reload_expo
  port [:fpr, :f_fpr_ex6_reload_frac] => :f_fpr_ex6_reload_frac
  port [:fpr, :f_fpr_ex7_reload_sign] => :f_fpr_ex7_reload_sign
  port [:fpr, :f_fpr_ex7_reload_expo] => :f_fpr_ex7_reload_expo
  port [:fpr, :f_fpr_ex7_reload_frac] => :f_fpr_ex7_reload_frac
  port [:fpr, :f_fpr_ex8_reload_sign] => :f_fpr_ex8_reload_sign
  port [:fpr, :f_fpr_ex8_reload_expo] => :f_fpr_ex8_reload_expo
  port [:fpr, :f_fpr_ex8_reload_frac] => :f_fpr_ex8_reload_frac
  port [:fpr, :f_fpr_ex2_s_expo_extra] => :f_fpr_ex2_s_expo_extra
  port [:fpr, :f_fpr_ex2_a_par] => :f_fpr_ex2_a_par
  port [:fpr, :f_fpr_ex2_b_par] => :f_fpr_ex2_b_par
  port [:fpr, :f_fpr_ex2_c_par] => :f_fpr_ex2_c_par
  port [:fpr, :f_fpr_ex2_s_par] => :f_fpr_ex2_s_par

  instance :sto, FuSto
  port :vdd => [:sto, :vdd]
  port :gnd => [:sto, :gnd]
  port :clk => [:sto, :clk]
  port :rst => [:sto, :rst]
  port :clkoff_dc_b => [:sto, :clkoff_b]
  port :act_dis => [:sto, :act_dis]
  port :pc_fu_ccflush_dc => [:sto, :flush]
  port :sto_delay_lclkr => [:sto, :delay_lclkr]
  port :sto_mpw1_b => [:sto, :mpw1_b]
  port :sto_mpw2_b => [:sto, :mpw2_b]
  port :sto_sg_1 => [:sto, :sg_1]
  port :sto_thold_1 => [:sto, :thold_1]
  port :fpu_enable => [:sto, :fpu_enable]
  port :f_sto_si => [:sto, :f_sto_si]
  port [:sto, :f_sto_so] => :f_sto_so
  port :f_dcd_ex1_sto_act => [:sto, :f_dcd_ex1_sto_act]
  port :f_dcd_ex1_sto_v => [:sto, :f_dcd_ex1_sto_v]
  port :f_fpr_ex2_s_expo_extra => [:sto, :f_fpr_ex2_s_expo_extra]
  port :f_fpr_ex2_s_par => [:sto, :f_fpr_ex2_s_par]
  port [:sto, :f_sto_ex3_s_parity_check] => :f_sto_ex3_s_parity_check
  port :f_dcd_ex1_sto_dp => [:sto, :f_dcd_ex1_sto_dp]
  port :f_dcd_ex1_sto_sp => [:sto, :f_dcd_ex1_sto_sp]
  port :f_dcd_ex1_sto_wd => [:sto, :f_dcd_ex1_sto_wd]
  port :f_byp_ex1_s_sign => [:sto, :f_byp_ex1_s_sign]
  port :f_byp_ex1_s_expo => [:sto, :f_byp_ex1_s_expo]
  port :f_byp_ex1_s_frac => [:sto, :f_byp_ex1_s_frac]
  port [:sto, :f_sto_ex3_sto_data] => :fu_lq_ex3_store_data

  instance :mad, FuMad
  port :clk => [:mad, :clk]
  port :rst => [:mad, :rst]
  port :f_dcd_ex7_cancel => [:mad, :f_dcd_ex7_cancel]
  port :f_dcd_ex1_bypsel_a_res0 => [:mad, :f_dcd_ex1_bypsel_a_res0]
  port :f_dcd_ex1_bypsel_a_res1 => [:mad, :f_dcd_ex1_bypsel_a_res1]
  port :f_dcd_ex1_bypsel_a_res2 => [:mad, :f_dcd_ex1_bypsel_a_res2]
  port :f_dcd_ex1_bypsel_a_load0 => [:mad, :f_dcd_ex1_bypsel_a_load0]
  port :f_dcd_ex1_bypsel_a_load1 => [:mad, :f_dcd_ex1_bypsel_a_load1]
  port :f_dcd_ex1_bypsel_a_load2 => [:mad, :f_dcd_ex1_bypsel_a_load2]
  port :f_dcd_ex1_bypsel_a_reload0 => [:mad, :f_dcd_ex1_bypsel_a_reload0]
  port :f_dcd_ex1_bypsel_a_reload1 => [:mad, :f_dcd_ex1_bypsel_a_reload1]
  port :f_dcd_ex1_bypsel_a_reload2 => [:mad, :f_dcd_ex1_bypsel_a_reload2]
  port :f_dcd_ex1_bypsel_b_res0 => [:mad, :f_dcd_ex1_bypsel_b_res0]
  port :f_dcd_ex1_bypsel_b_res1 => [:mad, :f_dcd_ex1_bypsel_b_res1]
  port :f_dcd_ex1_bypsel_b_res2 => [:mad, :f_dcd_ex1_bypsel_b_res2]
  port :f_dcd_ex1_bypsel_b_load0 => [:mad, :f_dcd_ex1_bypsel_b_load0]
  port :f_dcd_ex1_bypsel_b_load1 => [:mad, :f_dcd_ex1_bypsel_b_load1]
  port :f_dcd_ex1_bypsel_b_load2 => [:mad, :f_dcd_ex1_bypsel_b_load2]
  port :f_dcd_ex1_bypsel_b_reload0 => [:mad, :f_dcd_ex1_bypsel_b_reload0]
  port :f_dcd_ex1_bypsel_b_reload1 => [:mad, :f_dcd_ex1_bypsel_b_reload1]
  port :f_dcd_ex1_bypsel_b_reload2 => [:mad, :f_dcd_ex1_bypsel_b_reload2]
  port :f_dcd_ex1_bypsel_c_res0 => [:mad, :f_dcd_ex1_bypsel_c_res0]
  port :f_dcd_ex1_bypsel_c_res1 => [:mad, :f_dcd_ex1_bypsel_c_res1]
  port :f_dcd_ex1_bypsel_c_res2 => [:mad, :f_dcd_ex1_bypsel_c_res2]
  port :f_dcd_ex1_bypsel_c_load0 => [:mad, :f_dcd_ex1_bypsel_c_load0]
  port :f_dcd_ex1_bypsel_c_load1 => [:mad, :f_dcd_ex1_bypsel_c_load1]
  port :f_dcd_ex1_bypsel_c_load2 => [:mad, :f_dcd_ex1_bypsel_c_load2]
  port :f_dcd_ex1_bypsel_c_reload0 => [:mad, :f_dcd_ex1_bypsel_c_reload0]
  port :f_dcd_ex1_bypsel_c_reload1 => [:mad, :f_dcd_ex1_bypsel_c_reload1]
  port :f_dcd_ex1_bypsel_c_reload2 => [:mad, :f_dcd_ex1_bypsel_c_reload2]
  port :f_dcd_ex1_bypsel_s_res0 => [:mad, :f_dcd_ex1_bypsel_s_res0]
  port :f_dcd_ex1_bypsel_s_res1 => [:mad, :f_dcd_ex1_bypsel_s_res1]
  port :f_dcd_ex1_bypsel_s_res2 => [:mad, :f_dcd_ex1_bypsel_s_res2]
  port :f_dcd_ex1_bypsel_s_load0 => [:mad, :f_dcd_ex1_bypsel_s_load0]
  port :f_dcd_ex1_bypsel_s_load1 => [:mad, :f_dcd_ex1_bypsel_s_load1]
  port :f_dcd_ex1_bypsel_s_load2 => [:mad, :f_dcd_ex1_bypsel_s_load2]
  port :f_dcd_ex1_bypsel_s_reload0 => [:mad, :f_dcd_ex1_bypsel_s_reload0]
  port :f_dcd_ex1_bypsel_s_reload1 => [:mad, :f_dcd_ex1_bypsel_s_reload1]
  port :f_dcd_ex1_bypsel_s_reload2 => [:mad, :f_dcd_ex1_bypsel_s_reload2]
  port :f_dcd_ex2_perr_force_c => [:mad, :f_dcd_ex2_perr_force_c]
  port :f_dcd_ex2_perr_fsel_ovrd => [:mad, :f_dcd_ex2_perr_fsel_ovrd]
  port :f_fpr_ex8_frt_sign => [:mad, :f_fpr_ex8_frt_sign]
  port :f_fpr_ex8_frt_expo => [:mad, :f_fpr_ex8_frt_expo]
  port :f_fpr_ex8_frt_frac => [:mad, :f_fpr_ex8_frt_frac]
  port :f_fpr_ex9_frt_sign => [:mad, :f_fpr_ex9_frt_sign]
  port :f_fpr_ex9_frt_expo => [:mad, :f_fpr_ex9_frt_expo]
  port :f_fpr_ex9_frt_frac => [:mad, :f_fpr_ex9_frt_frac]
  port :f_fpr_ex6_load_sign => [:mad, :f_fpr_ex6_load_sign]
  port :f_fpr_ex6_load_expo => [:mad, :f_fpr_ex6_load_expo]
  port :f_fpr_ex6_load_frac => [:mad, :f_fpr_ex6_load_frac]
  port :f_fpr_ex7_load_sign => [:mad, :f_fpr_ex7_load_sign]
  port :f_fpr_ex7_load_expo => [:mad, :f_fpr_ex7_load_expo]
  port :f_fpr_ex7_load_frac => [:mad, :f_fpr_ex7_load_frac]
  port :f_fpr_ex8_load_sign => [:mad, :f_fpr_ex8_load_sign]
  port :f_fpr_ex8_load_expo => [:mad, :f_fpr_ex8_load_expo]
  port :f_fpr_ex8_load_frac => [:mad, :f_fpr_ex8_load_frac]
  port :f_fpr_ex6_reload_sign => [:mad, :f_fpr_ex6_reload_sign]
  port :f_fpr_ex6_reload_expo => [:mad, :f_fpr_ex6_reload_expo]
  port :f_fpr_ex6_reload_frac => [:mad, :f_fpr_ex6_reload_frac]
  port :f_fpr_ex7_reload_sign => [:mad, :f_fpr_ex7_reload_sign]
  port :f_fpr_ex7_reload_expo => [:mad, :f_fpr_ex7_reload_expo]
  port :f_fpr_ex7_reload_frac => [:mad, :f_fpr_ex7_reload_frac]
  port :f_fpr_ex8_reload_sign => [:mad, :f_fpr_ex8_reload_sign]
  port :f_fpr_ex8_reload_expo => [:mad, :f_fpr_ex8_reload_expo]
  port :f_fpr_ex8_reload_frac => [:mad, :f_fpr_ex8_reload_frac]
  port :f_fpr_ex1_s_sign => [:mad, :f_fpr_ex1_s_sign]
  port :f_fpr_ex1_s_expo => [:mad, :f_fpr_ex1_s_expo]
  port :f_fpr_ex1_s_frac => [:mad, :f_fpr_ex1_s_frac]
  port [:mad, :f_byp_ex1_s_sign] => :f_byp_ex1_s_sign
  port [:mad, :f_byp_ex1_s_expo] => :mad_f_byp_ex1_s_expo
  port [:mad, :f_byp_ex1_s_frac] => :f_byp_ex1_s_frac
  port [:mad, :f_pic_ex6_scr_upd_move_b] => :f_pic_ex6_scr_upd_move_b
  port :f_dcd_ex7_fpscr_wr => [:mad, :f_dcd_ex7_fpscr_wr]
  port :f_dcd_ex7_fpscr_addr => [:mad, :f_dcd_ex7_fpscr_addr]
  port [:mad, :f_dsq_debug] => :f_dsq_debug
  port :cp_axu_i0_t1_v => [:mad, :cp_axu_i0_t1_v]
  port :cp_axu_i0_t0_t1_t => [:mad, :cp_axu_i0_t0_t1_t]
  port :cp_axu_i0_t1_t1_t => [:mad, :cp_axu_i0_t1_t1_t]
  port :cp_axu_i0_t0_t1_p => [:mad, :cp_axu_i0_t0_t1_p]
  port :cp_axu_i0_t1_t1_p => [:mad, :cp_axu_i0_t1_t1_p]
  port :cp_axu_i1_t1_v => [:mad, :cp_axu_i1_t1_v]
  port :cp_axu_i1_t0_t1_t => [:mad, :cp_axu_i1_t0_t1_t]
  port :cp_axu_i1_t1_t1_t => [:mad, :cp_axu_i1_t1_t1_t]
  port :cp_axu_i1_t0_t1_p => [:mad, :cp_axu_i1_t0_t1_p]
  port :cp_axu_i1_t1_t1_p => [:mad, :cp_axu_i1_t1_t1_p]
  port :f_fpr_ex1_a_sign => [:mad, :f_fpr_ex1_a_sign]
  port :f_fpr_ex1_a_expo => [:mad, :f_fpr_ex1_a_expo]
  port :f_fpr_ex1_a_frac => [:mad, :f_fpr_ex1_a_frac]
  port :f_fpr_ex2_a_par => [:mad, :f_fpr_ex2_a_par]
  port :f_fpr_ex1_c_sign => [:mad, :f_fpr_ex1_c_sign]
  port :f_fpr_ex1_c_expo => [:mad, :f_fpr_ex1_c_expo]
  port :f_fpr_ex1_c_frac => [:mad, :f_fpr_ex1_c_frac]
  port :f_fpr_ex2_c_par => [:mad, :f_fpr_ex2_c_par]
  port :f_fpr_ex1_b_sign => [:mad, :f_fpr_ex1_b_sign]
  port :f_fpr_ex1_b_expo => [:mad, :f_fpr_ex1_b_expo]
  port :f_fpr_ex1_b_frac => [:mad, :f_fpr_ex1_b_frac]
  port :f_fpr_ex2_b_par => [:mad, :f_fpr_ex2_b_par]
  port :f_dcd_ex1_aop_valid => [:mad, :f_dcd_ex1_aop_valid]
  port :f_dcd_ex1_cop_valid => [:mad, :f_dcd_ex1_cop_valid]
  port :f_dcd_ex1_bop_valid => [:mad, :f_dcd_ex1_bop_valid]
  port :f_dcd_ex1_thread => [:mad, :f_dcd_ex1_thread]
  port :f_dcd_ex1_sp => [:mad, :f_dcd_ex1_sp]
  port :f_dcd_ex1_emin_dp => [:mad, :f_dcd_ex1_emin_dp]
  port :f_dcd_ex1_emin_sp => [:mad, :f_dcd_ex1_emin_sp]
  port :f_dcd_ex1_force_pass_b => [:mad, :f_dcd_ex1_force_pass_b]
  port :f_dcd_ex1_fsel_b => [:mad, :f_dcd_ex1_fsel_b]
  port :f_dcd_ex1_from_integer_b => [:mad, :f_dcd_ex1_from_integer_b]
  port :f_dcd_ex1_to_integer_b => [:mad, :f_dcd_ex1_to_integer_b]
  port :f_dcd_ex1_rnd_to_int_b => [:mad, :f_dcd_ex1_rnd_to_int_b]
  port :f_dcd_ex1_math_b => [:mad, :f_dcd_ex1_math_b]
  port :f_dcd_ex1_est_recip_b => [:mad, :f_dcd_ex1_est_recip_b]
  port :f_dcd_ex1_est_rsqrt_b => [:mad, :f_dcd_ex1_est_rsqrt_b]
  port :f_dcd_ex1_move_b => [:mad, :f_dcd_ex1_move_b]
  port :f_dcd_ex1_prenorm_b => [:mad, :f_dcd_ex1_prenorm_b]
  port :f_dcd_ex1_frsp_b => [:mad, :f_dcd_ex1_frsp_b]
  port :f_dcd_ex1_compare_b => [:mad, :f_dcd_ex1_compare_b]
  port :f_dcd_ex1_ordered_b => [:mad, :f_dcd_ex1_ordered_b]
  port :f_dcd_ex1_pow2e_b => [:mad, :f_dcd_ex1_pow2e_b]
  port :f_dcd_ex1_log2e_b => [:mad, :f_dcd_ex1_log2e_b]
  port :f_dcd_ex1_ftdiv => [:mad, :f_dcd_ex1_ftdiv]
  port :f_dcd_ex1_ftsqrt => [:mad, :f_dcd_ex1_ftsqrt]
  port :f_dcd_ex1_nj_deno => [:mad, :f_dcd_ex1_nj_deno]
  port :f_dcd_ex1_nj_deni => [:mad, :f_dcd_ex1_nj_deni]
  port :f_dcd_ex1_sp_conv_b => [:mad, :f_dcd_ex1_sp_conv_b]
  port :f_dcd_ex1_word_b => [:mad, :f_dcd_ex1_word_b]
  port :f_dcd_ex1_uns_b => [:mad, :f_dcd_ex1_uns_b]
  port :f_dcd_ex1_sub_op_b => [:mad, :f_dcd_ex1_sub_op_b]
  port :f_dcd_ex1_force_excp_dis => [:mad, :f_dcd_ex1_force_excp_dis]
  port :f_dcd_ex1_op_rnd_v_b => [:mad, :f_dcd_ex1_op_rnd_v_b]
  port :f_dcd_ex1_op_rnd_b => [:mad, :f_dcd_ex1_op_rnd_b]
  port :f_dcd_ex1_inv_sign_b => [:mad, :f_dcd_ex1_inv_sign_b]
  port :f_dcd_ex1_sign_ctl_b => [:mad, :f_dcd_ex1_sign_ctl_b]
  port :f_dcd_ex1_sgncpy_b => [:mad, :f_dcd_ex1_sgncpy_b]
  port :f_dcd_ex1_fpscr_bit_data_b => [:mad, :f_dcd_ex1_fpscr_bit_data_b]
  port :f_dcd_ex1_fpscr_bit_mask_b => [:mad, :f_dcd_ex1_fpscr_bit_mask_b]
  port :f_dcd_ex1_fpscr_nib_mask_b => [:mad, :f_dcd_ex1_fpscr_nib_mask_b]
  port :f_dcd_ex1_mv_to_scr_b => [:mad, :f_dcd_ex1_mv_to_scr_b]
  port :f_dcd_ex1_mv_from_scr_b => [:mad, :f_dcd_ex1_mv_from_scr_b]
  port :f_dcd_ex1_mtfsbx_b => [:mad, :f_dcd_ex1_mtfsbx_b]
  port :f_dcd_ex1_mcrfs_b => [:mad, :f_dcd_ex1_mcrfs_b]
  port :f_dcd_ex1_mtfsf_b => [:mad, :f_dcd_ex1_mtfsf_b]
  port :f_dcd_ex1_mtfsfi_b => [:mad, :f_dcd_ex1_mtfsfi_b]
  port :f_dcd_ex1_uc_fc_hulp => [:mad, :f_dcd_ex1_uc_fc_hulp]
  port :f_dcd_ex1_uc_fa_pos => [:mad, :f_dcd_ex1_uc_fa_pos]
  port :f_dcd_ex1_uc_fc_pos => [:mad, :f_dcd_ex1_uc_fc_pos]
  port :f_dcd_ex1_uc_fb_pos => [:mad, :f_dcd_ex1_uc_fb_pos]
  port :f_dcd_ex1_uc_fc_0_5 => [:mad, :f_dcd_ex1_uc_fc_0_5]
  port :f_dcd_ex1_uc_fc_1_0 => [:mad, :f_dcd_ex1_uc_fc_1_0]
  port :f_dcd_ex1_uc_fc_1_minus => [:mad, :f_dcd_ex1_uc_fc_1_minus]
  port :f_dcd_ex1_uc_fb_1_0 => [:mad, :f_dcd_ex1_uc_fb_1_0]
  port :f_dcd_ex1_uc_fb_0_75 => [:mad, :f_dcd_ex1_uc_fb_0_75]
  port :f_dcd_ex1_uc_fb_0_5 => [:mad, :f_dcd_ex1_uc_fb_0_5]
  port :f_dcd_ex1_uc_ft_pos => [:mad, :f_dcd_ex1_uc_ft_pos]
  port :f_dcd_ex1_uc_ft_neg => [:mad, :f_dcd_ex1_uc_ft_neg]
  port :f_dcd_ex1_uc_mid => [:mad, :f_dcd_ex1_uc_mid]
  port :f_dcd_ex1_uc_end => [:mad, :f_dcd_ex1_uc_end]
  port :f_dcd_ex1_uc_special => [:mad, :f_dcd_ex1_uc_special]
  port :f_dcd_ex3_uc_zx => [:mad, :f_dcd_ex3_uc_zx]
  port :f_dcd_ex3_uc_vxidi => [:mad, :f_dcd_ex3_uc_vxidi]
  port :f_dcd_ex3_uc_vxzdz => [:mad, :f_dcd_ex3_uc_vxzdz]
  port :f_dcd_ex3_uc_vxsqrt => [:mad, :f_dcd_ex3_uc_vxsqrt]
  port :f_dcd_ex3_uc_vxsnan => [:mad, :f_dcd_ex3_uc_vxsnan]
  port :f_dcd_ex3_uc_inc_lsb => [:mad, :f_dcd_ex3_uc_inc_lsb]
  port :f_dcd_ex3_uc_gs_v => [:mad, :f_dcd_ex3_uc_gs_v]
  port :f_dcd_ex3_uc_gs => [:mad, :f_dcd_ex3_uc_gs]
  port [:mad, :f_mad_ex7_uc_sign] => :f_mad_ex7_uc_sign
  port [:mad, :f_mad_ex7_uc_zero] => :f_mad_ex7_uc_zero
  port [:mad, :f_mad_ex4_uc_special] => :f_mad_ex4_uc_special
  port [:mad, :f_mad_ex4_uc_zx] => :f_mad_ex4_uc_zx
  port [:mad, :f_mad_ex4_uc_vxidi] => :f_mad_ex4_uc_vxidi
  port [:mad, :f_mad_ex4_uc_vxzdz] => :f_mad_ex4_uc_vxzdz
  port [:mad, :f_mad_ex4_uc_vxsqrt] => :f_mad_ex4_uc_vxsqrt
  port [:mad, :f_mad_ex4_uc_vxsnan] => :f_mad_ex4_uc_vxsnan
  port [:mad, :f_mad_ex4_uc_res_sign] => :f_mad_ex4_uc_res_sign
  port [:mad, :f_mad_ex4_uc_round_mode] => :mad_f_mad_ex4_uc_round_mode
  port [:mad, :f_mad_ex3_a_parity_check] => :f_mad_ex3_a_parity_check
  port [:mad, :f_mad_ex3_c_parity_check] => :f_mad_ex3_c_parity_check
  port [:mad, :f_mad_ex3_b_parity_check] => :f_mad_ex3_b_parity_check
  port :f_dcd_ex0_div => [:mad, :f_dcd_ex0_div]
  port :f_dcd_ex0_divs => [:mad, :f_dcd_ex0_divs]
  port :f_dcd_ex0_sqrt => [:mad, :f_dcd_ex0_sqrt]
  port :f_dcd_ex0_sqrts => [:mad, :f_dcd_ex0_sqrts]
  port :f_dcd_ex0_record_v => [:mad, :f_dcd_ex0_record_v]
  port :f_dcd_ex2_divsqrt_v => [:mad, :f_dcd_ex2_divsqrt_v]
  port :f_dcd_ex2_divsqrt_hole_v => [:mad, :f_dcd_ex2_divsqrt_hole_v]
  port :f_dcd_flush => [:mad, :f_dcd_flush]
  port :f_dcd_ex1_itag => [:mad, :f_dcd_ex1_itag]
  port :f_dcd_ex1_fpscr_addr => [:mad, :f_dcd_ex1_fpscr_addr]
  port :f_dcd_ex1_instr_frt => [:mad, :f_dcd_ex1_instr_frt]
  port :f_dcd_ex1_instr_tid => [:mad, :f_dcd_ex1_instr_tid]
  port :f_dcd_ex1_divsqrt_cr_bf => [:mad, :f_dcd_ex1_divsqrt_cr_bf]
  port :f_dcd_axucr0_deno => [:mad, :f_dcd_axucr0_deno]
  port [:mad, :f_dsq_ex5_divsqrt_v] => :f_dsq_ex5_divsqrt_v
  port [:mad, :f_dsq_ex6_divsqrt_v] => :f_dsq_ex6_divsqrt_v
  port [:mad, :f_dsq_ex6_divsqrt_record_v] => :f_dsq_ex6_divsqrt_record_v
  port [:mad, :f_dsq_ex6_divsqrt_cr_bf] => :f_dsq_ex6_divsqrt_cr_bf
  port [:mad, :f_dsq_ex6_divsqrt_v_suppress] => :f_dsq_ex6_divsqrt_v_suppress
  port [:mad, :f_dsq_ex5_divsqrt_itag] => :f_dsq_ex5_divsqrt_itag
  port [:mad, :f_dsq_ex6_divsqrt_fpscr_addr] => :f_dsq_ex6_divsqrt_fpscr_addr
  port [:mad, :f_dsq_ex6_divsqrt_instr_frt] => :f_dsq_ex6_divsqrt_instr_frt
  port [:mad, :f_dsq_ex6_divsqrt_instr_tid] => :f_dsq_ex6_divsqrt_instr_tid
  port [:mad, :f_dsq_ex3_hangcounter_trigger] => :f_dsq_ex3_hangcounter_trigger_int
  port [:mad, :f_ex3_b_den_flush] => :f_ex3_b_den_flush
  port [:mad, :f_scr_ex8_cr_fld] => :f_scr_ex8_cr_fld
  port [:mad, :f_scr_ex6_fpscr_ni_thr0] => :f_scr_ex6_fpscr_ni_thr0_int
  port [:mad, :f_scr_ex6_fpscr_ni_thr1] => :f_scr_ex6_fpscr_ni_thr1_int
  port [:mad, :f_add_ex5_fpcc_iu] => :f_add_ex5_fpcc_iu
  port [:mad, :f_pic_ex6_fpr_wr_dis_b] => :f_pic_ex6_fpr_wr_dis_b
  port [:mad, :f_rnd_ex7_res_expo] => :f_rnd_ex7_res_expo
  port [:mad, :f_rnd_ex7_res_frac] => :f_rnd_ex7_res_frac
  port [:mad, :f_rnd_ex7_res_sign] => :f_rnd_ex7_res_sign
  port [:mad, :f_scr_ex8_fx_thread0] => :f_scr_ex8_fx_thread0
  port [:mad, :f_scr_ex8_fx_thread1] => :f_scr_ex8_fx_thread1
  port [:mad, :f_scr_cpl_fx_thread0] => :f_scr_cpl_fx_thread0
  port [:mad, :f_scr_cpl_fx_thread1] => :f_scr_cpl_fx_thread1
  port :f_dcd_ex1_thread_b => [:mad, :ex1_thread_b]
  port :f_dcd_ex1_mad_act => [:mad, :f_dcd_ex1_act]
  port :vdd => [:mad, :vdd]
  port :gnd => [:mad, :gnd]
  port :f_mad_si => [:mad, :scan_in]
  port [:mad, :scan_out] => :mad_scan_out
  port :clkoff_dc_b => [:mad, :clkoff_b]
  port :act_dis => [:mad, :act_dis]
  port :pc_fu_ccflush_dc => [:mad, :flush]
  port :mad_delay_lclkr => [:mad, :delay_lclkr]
  port :mad_mpw1_b => [:mad, :mpw1_b]
  port :mpw2_dc_b => [:mad, :mpw2_b]
  port :mad_thold_1 => [:mad, :thold_1]
  port :mad_sg_1 => [:mad, :sg_1]
  port :fpu_enable => [:mad, :fpu_enable]

  instance :dcd, FuDcd
  port :clk => [:dcd, :clk]
  port :rst => [:dcd, :rst]
  port :act_dis => [:dcd, :act_dis]
  port :bcfg_scan_in => [:dcd, :bcfg_scan_in]
  port :ccfg_scan_in => [:dcd, :ccfg_scan_in]
  port :cfg_sl_thold_1 => [:dcd, :cfg_sl_thold_1]
  port :func_slp_sl_thold_1 => [:dcd, :func_slp_sl_thold_1]
  port :clkoff_dc_b => [:dcd, :clkoff_b]
  port :cp_flush => [:dcd, :cp_flush]
  port :dcfg_scan_in => [:dcd, :dcfg_scan_in]
  port :debug_bus_in => [:dcd, :debug_bus_in]
  port :coretrace_ctrls_in => [:dcd, :coretrace_ctrls_in]
  port [:dcd, :debug_bus_out] => :debug_bus_out
  port [:dcd, :coretrace_ctrls_out] => :coretrace_ctrls_out
  port [:dcd, :f_dcd_perr_sm_running] => :f_dcd_perr_sm_running
  port [:dcd, :f_dcd_ex2_perr_force_c] => :f_dcd_ex2_perr_force_c
  port [:dcd, :f_dcd_ex2_perr_fsel_ovrd] => :f_dcd_ex2_perr_fsel_ovrd
  port :delay_lclkr_dc => [:dcd, :delay_lclkr]
  port :f_add_ex5_fpcc_iu => [:dcd, :f_add_ex5_fpcc_iu]
  port :f_dcd_si => [:dcd, :f_dcd_si]
  port :f_dsq_ex5_divsqrt_itag => [:dcd, :f_dsq_ex5_divsqrt_itag]
  port :f_dsq_ex5_divsqrt_v => [:dcd, :f_dsq_ex5_divsqrt_v]
  port :f_dsq_ex6_divsqrt_cr_bf => [:dcd, :f_dsq_ex6_divsqrt_cr_bf]
  port :f_dsq_ex6_divsqrt_fpscr_addr => [:dcd, :f_dsq_ex6_divsqrt_fpscr_addr]
  port :f_dsq_ex6_divsqrt_instr_frt => [:dcd, :f_dsq_ex6_divsqrt_instr_frt]
  port :f_dsq_ex6_divsqrt_instr_tid => [:dcd, :f_dsq_ex6_divsqrt_instr_tid]
  port :f_dsq_ex6_divsqrt_record_v => [:dcd, :f_dsq_ex6_divsqrt_record_v]
  port :f_dsq_ex6_divsqrt_v => [:dcd, :f_dsq_ex6_divsqrt_v]
  port :f_dsq_ex6_divsqrt_v_suppress => [:dcd, :f_dsq_ex6_divsqrt_v_suppress]
  port [:dcd, :f_dcd_rv_hold_all] => :f_dcd_rv_hold_all_int
  port :f_dsq_ex3_hangcounter_trigger_int => [:dcd, :f_dsq_ex3_hangcounter_trigger]
  port :f_dsq_debug => [:dcd, :f_dsq_debug]
  port :f_ex3_b_den_flush => [:dcd, :f_ex3_b_den_flush]
  port :f_fpr_ex6_load_addr => [:dcd, :f_fpr_ex6_load_addr]
  port :f_fpr_ex6_load_v => [:dcd, :f_fpr_ex6_load_v]
  port :f_fpr_ex6_reload_addr => [:dcd, :f_fpr_ex6_reload_addr]
  port :f_fpr_ex6_reload_v => [:dcd, :f_fpr_ex6_reload_v]
  port :f_mad_ex3_a_parity_check => [:dcd, :f_mad_ex3_a_parity_check]
  port :f_mad_ex3_b_parity_check => [:dcd, :f_mad_ex3_b_parity_check]
  port :f_mad_ex3_c_parity_check => [:dcd, :f_mad_ex3_c_parity_check]
  port :f_mad_ex4_uc_res_sign => [:dcd, :f_mad_ex4_uc_res_sign]
  port :f_mad_ex4_uc_round_mode => [:dcd, :f_mad_ex4_uc_round_mode]
  port :f_mad_ex4_uc_special => [:dcd, :f_mad_ex4_uc_special]
  port :f_mad_ex4_uc_vxidi => [:dcd, :f_mad_ex4_uc_vxidi]
  port :f_mad_ex4_uc_vxsnan => [:dcd, :f_mad_ex4_uc_vxsnan]
  port :f_mad_ex4_uc_vxsqrt => [:dcd, :f_mad_ex4_uc_vxsqrt]
  port :f_mad_ex4_uc_vxzdz => [:dcd, :f_mad_ex4_uc_vxzdz]
  port :f_mad_ex4_uc_zx => [:dcd, :f_mad_ex4_uc_zx]
  port :f_mad_ex7_uc_sign => [:dcd, :f_mad_ex7_uc_sign]
  port :f_mad_ex7_uc_zero => [:dcd, :f_mad_ex7_uc_zero]
  port :f_pic_ex6_fpr_wr_dis_b => [:dcd, :f_pic_ex6_fpr_wr_dis_b]
  port :f_pic_ex6_scr_upd_move_b => [:dcd, :f_pic_ex6_scr_upd_move_b]
  port :f_rnd_ex7_res_expo => [:dcd, :f_rnd_ex7_res_expo]
  port :f_rnd_ex7_res_frac => [:dcd, :f_rnd_ex7_res_frac]
  port :f_rnd_ex7_res_sign => [:dcd, :f_rnd_ex7_res_sign]
  port :f_scr_cpl_fx_thread0 => [:dcd, :f_scr_cpl_fx_thread0]
  port :f_scr_cpl_fx_thread1 => [:dcd, :f_scr_cpl_fx_thread1]
  port :f_scr_ex8_cr_fld => [:dcd, :f_scr_ex8_cr_fld]
  port :f_scr_ex8_fx_thread0 => [:dcd, :f_scr_ex8_fx_thread0]
  port :f_scr_ex8_fx_thread1 => [:dcd, :f_scr_ex8_fx_thread1]
  port :f_scr_ex6_fpscr_ni_thr0_int => [:dcd, :f_scr_ex6_fpscr_ni_thr0]
  port :f_scr_ex6_fpscr_ni_thr1_int => [:dcd, :f_scr_ex6_fpscr_ni_thr1]
  port :f_sto_ex3_s_parity_check => [:dcd, :f_sto_ex3_s_parity_check]
  port :pc_fu_ccflush_dc => [:dcd, :flush]
  port :iu_fu_rf0_tid => [:dcd, :iu_fu_rf0_tid]
  port :rv_axu0_s1_p => [:dcd, :iu_fu_rf0_fra]
  port :rv_axu0_s1_v => [:dcd, :iu_fu_rf0_fra_v]
  port :rv_axu0_s2_p => [:dcd, :iu_fu_rf0_frb]
  port :rv_axu0_s2_v => [:dcd, :iu_fu_rf0_frb_v]
  port :rv_axu0_s3_p => [:dcd, :iu_fu_rf0_frc]
  port :rv_axu0_s3_v => [:dcd, :iu_fu_rf0_frc_v]
  port :iu_fu_rf0_instr_match => [:dcd, :iu_fu_rf0_instr_match]
  port :mpw1_dc_b => [:dcd, :mpw1_b]
  port :mpw2_dc_b => [:dcd, :mpw2_b]
  port :pc_fu_debug_mux_ctrls => [:dcd, :pc_fu_debug_mux_ctrls]
  port :pc_fu_event_count_mode => [:dcd, :pc_fu_event_count_mode]
  port :pc_fu_instr_trace_mode => [:dcd, :pc_fu_instr_trace_mode]
  port :pc_fu_instr_trace_tid => [:dcd, :pc_fu_instr_trace_tid]
  port :pc_fu_ram_active => [:dcd, :pc_fu_ram_active]
  port :pc_fu_trace_bus_enable => [:dcd, :pc_fu_trace_bus_enable]
  port :pc_fu_event_bus_enable => [:dcd, :pc_fu_event_bus_enable]
  port :event_bus_in => [:dcd, :event_bus_in]
  port [:dcd, :event_bus_out] => :event_bus_out
  port :rv_axu0_ex0_instr => [:dcd, :rv_axu0_ex0_instr]
  port :rv_axu0_ex0_t1_p => [:dcd, :rv_axu0_ex0_t1_p]
  port :rv_axu0_ex0_t1_v => [:dcd, :rv_axu0_ex0_t1_v]
  port :rv_axu0_ex0_t2_p => [:dcd, :rv_axu0_ex0_t2_p]
  port :rv_axu0_ex0_t3_p => [:dcd, :rv_axu0_ex0_t3_p]
  port :rv_axu0_ex0_ucode => [:dcd, :rv_axu0_ex0_ucode]
  port :rv_axu0_ex0_itag => [:dcd, :rv_axu0_ex0_itag]
  port :rv_axu0_vld => [:dcd, :rv_axu0_vld]
  port :dcd_sg_1 => [:dcd, :sg_1]
  port :slowspr_addr_in => [:dcd, :slowspr_addr_in]
  port :slowspr_data_in => [:dcd, :slowspr_data_in]
  port :slowspr_done_in => [:dcd, :slowspr_done_in]
  port :slowspr_etid_in => [:dcd, :slowspr_etid_in]
  port :slowspr_rw_in => [:dcd, :slowspr_rw_in]
  port :slowspr_val_in => [:dcd, :slowspr_val_in]
  port :dcd_thold_1 => [:dcd, :thold_1]
  port :lq_fu_ex5_abort => [:dcd, :lq_fu_ex5_abort]
  port :lq_fu_ex4_eff_addr => [:dcd, :xu_fu_ex4_eff_addr]
  port :xu_fu_msr_fe0 => [:dcd, :xu_fu_msr_fe0]
  port :xu_fu_msr_fe1 => [:dcd, :xu_fu_msr_fe1]
  port :xu_fu_msr_fp => [:dcd, :xu_fu_msr_fp]
  port :xu_fu_msr_gs => [:dcd, :xu_fu_msr_gs]
  port :xu_fu_msr_pr => [:dcd, :xu_fu_msr_pr]
  port :gnd => [:dcd, :gnd]
  port :vdd => [:dcd, :vdd]
  port [:dcd, :axu0_cr_w4a] => :axu0_cr_w4a
  port [:dcd, :axu0_cr_w4d] => :axu0_cr_w4d
  port [:dcd, :axu0_cr_w4e] => :axu0_cr_w4e
  port [:dcd, :axu0_iu_async_fex] => :axu0_iu_async_fex
  port [:dcd, :axu0_iu_exception] => :axu0_iu_exception
  port [:dcd, :axu0_iu_exception_val] => :axu0_iu_exception_val
  port [:dcd, :axu0_iu_execute_vld] => :axu0_iu_execute_vld
  port [:dcd, :axu0_iu_flush2ucode] => :axu0_iu_flush2ucode
  port [:dcd, :axu0_iu_flush2ucode_type] => :axu0_iu_flush2ucode_type
  port [:dcd, :axu0_iu_itag] => :axu0_iu_itag
  port [:dcd, :axu0_iu_n_flush] => :axu0_iu_n_flush
  port [:dcd, :axu0_iu_n_np1_flush] => :axu0_iu_n_np1_flush
  port [:dcd, :axu0_iu_np1_flush] => :axu0_iu_np1_flush
  port [:dcd, :axu0_iu_perf_events] => :axu0_iu_perf_events_int
  port [:dcd, :axu0_rv_itag] => :axu0_rv_itag
  port [:dcd, :axu0_rv_itag_vld] => :axu0_rv_itag_vld
  port [:dcd, :axu0_rv_itag_abort] => :axu0_rv_itag_abort
  port [:dcd, :axu0_rv_ord_complete] => :axu0_rv_ord_complete
  port [:dcd, :axu1_iu_exception] => :axu1_iu_exception
  port [:dcd, :axu1_iu_exception_val] => :axu1_iu_exception_val
  port [:dcd, :axu1_iu_execute_vld] => :axu1_iu_execute_vld
  port [:dcd, :axu1_iu_flush2ucode] => :axu1_iu_flush2ucode
  port [:dcd, :axu1_iu_flush2ucode_type] => :axu1_iu_flush2ucode_type
  port [:dcd, :axu1_iu_itag] => :axu1_iu_itag
  port [:dcd, :axu1_iu_n_flush] => :axu1_iu_n_flush
  port [:dcd, :axu1_iu_np1_flush] => :axu1_iu_np1_flush
  port [:dcd, :axu1_iu_perf_events] => :axu1_iu_perf_events_int
  port [:dcd, :axu1_rv_itag] => :axu1_rv_itag
  port [:dcd, :axu1_rv_itag_vld] => :axu1_rv_itag_vld
  port [:dcd, :axu1_rv_itag_abort] => :axu1_rv_itag_abort
  port [:dcd, :bcfg_scan_out] => :bcfg_scan_out
  port [:dcd, :ccfg_scan_out] => :ccfg_scan_out
  port [:dcd, :dcfg_scan_out] => :dcfg_scan_out
  port [:dcd, :f_dcd_msr_fp_act] => :f_dcd_msr_fp_act
  port [:dcd, :f_dcd_ex1_sto_act] => :f_dcd_ex1_sto_act
  port [:dcd, :f_dcd_ex1_mad_act] => :f_dcd_ex1_mad_act
  port [:dcd, :f_dcd_ex1_aop_valid] => :f_dcd_ex1_aop_valid
  port [:dcd, :f_dcd_ex1_bop_valid] => :f_dcd_ex1_bop_valid
  port [:dcd, :f_dcd_ex1_thread] => :f_dcd_ex1_thread
  port [:dcd, :f_dcd_ex1_bypsel_a_load0] => :f_dcd_ex1_bypsel_a_load0
  port [:dcd, :f_dcd_ex1_bypsel_a_load1] => :f_dcd_ex1_bypsel_a_load1
  port [:dcd, :f_dcd_ex1_bypsel_a_load2] => :f_dcd_ex1_bypsel_a_load2
  port [:dcd, :f_dcd_ex1_bypsel_a_reload0] => :f_dcd_ex1_bypsel_a_reload0
  port [:dcd, :f_dcd_ex1_bypsel_a_reload1] => :f_dcd_ex1_bypsel_a_reload1
  port [:dcd, :f_dcd_ex1_bypsel_a_reload2] => :f_dcd_ex1_bypsel_a_reload2
  port [:dcd, :f_dcd_ex1_bypsel_a_res0] => :f_dcd_ex1_bypsel_a_res0
  port [:dcd, :f_dcd_ex1_bypsel_a_res1] => :f_dcd_ex1_bypsel_a_res1
  port [:dcd, :f_dcd_ex1_bypsel_a_res2] => :f_dcd_ex1_bypsel_a_res2
  port [:dcd, :f_dcd_ex1_bypsel_b_load0] => :f_dcd_ex1_bypsel_b_load0
  port [:dcd, :f_dcd_ex1_bypsel_b_load1] => :f_dcd_ex1_bypsel_b_load1
  port [:dcd, :f_dcd_ex1_bypsel_b_load2] => :f_dcd_ex1_bypsel_b_load2
  port [:dcd, :f_dcd_ex1_bypsel_b_reload0] => :f_dcd_ex1_bypsel_b_reload0
  port [:dcd, :f_dcd_ex1_bypsel_b_reload1] => :f_dcd_ex1_bypsel_b_reload1
  port [:dcd, :f_dcd_ex1_bypsel_b_reload2] => :f_dcd_ex1_bypsel_b_reload2
  port [:dcd, :f_dcd_ex1_bypsel_b_res0] => :f_dcd_ex1_bypsel_b_res0
  port [:dcd, :f_dcd_ex1_bypsel_b_res1] => :f_dcd_ex1_bypsel_b_res1
  port [:dcd, :f_dcd_ex1_bypsel_b_res2] => :f_dcd_ex1_bypsel_b_res2
  port [:dcd, :f_dcd_ex1_bypsel_c_load0] => :f_dcd_ex1_bypsel_c_load0
  port [:dcd, :f_dcd_ex1_bypsel_c_load1] => :f_dcd_ex1_bypsel_c_load1
  port [:dcd, :f_dcd_ex1_bypsel_c_load2] => :f_dcd_ex1_bypsel_c_load2
  port [:dcd, :f_dcd_ex1_bypsel_c_reload0] => :f_dcd_ex1_bypsel_c_reload0
  port [:dcd, :f_dcd_ex1_bypsel_c_reload1] => :f_dcd_ex1_bypsel_c_reload1
  port [:dcd, :f_dcd_ex1_bypsel_c_reload2] => :f_dcd_ex1_bypsel_c_reload2
  port [:dcd, :f_dcd_ex1_bypsel_c_res0] => :f_dcd_ex1_bypsel_c_res0
  port [:dcd, :f_dcd_ex1_bypsel_c_res1] => :f_dcd_ex1_bypsel_c_res1
  port [:dcd, :f_dcd_ex1_bypsel_c_res2] => :f_dcd_ex1_bypsel_c_res2
  port [:dcd, :f_dcd_ex1_bypsel_s_load0] => :f_dcd_ex1_bypsel_s_load0
  port [:dcd, :f_dcd_ex1_bypsel_s_load1] => :f_dcd_ex1_bypsel_s_load1
  port [:dcd, :f_dcd_ex1_bypsel_s_load2] => :f_dcd_ex1_bypsel_s_load2
  port [:dcd, :f_dcd_ex1_bypsel_s_reload0] => :f_dcd_ex1_bypsel_s_reload0
  port [:dcd, :f_dcd_ex1_bypsel_s_reload1] => :f_dcd_ex1_bypsel_s_reload1
  port [:dcd, :f_dcd_ex1_bypsel_s_reload2] => :f_dcd_ex1_bypsel_s_reload2
  port [:dcd, :f_dcd_ex1_bypsel_s_res0] => :f_dcd_ex1_bypsel_s_res0
  port [:dcd, :f_dcd_ex1_bypsel_s_res1] => :f_dcd_ex1_bypsel_s_res1
  port [:dcd, :f_dcd_ex1_bypsel_s_res2] => :f_dcd_ex1_bypsel_s_res2
  port [:dcd, :f_dcd_ex1_compare_b] => :f_dcd_ex1_compare_b
  port [:dcd, :f_dcd_ex1_cop_valid] => :f_dcd_ex1_cop_valid
  port [:dcd, :f_dcd_ex1_divsqrt_cr_bf] => :f_dcd_ex1_divsqrt_cr_bf
  port [:dcd, :f_dcd_axucr0_deno] => :f_dcd_axucr0_deno
  port [:dcd, :f_dcd_ex1_emin_dp] => :f_dcd_ex1_emin_dp
  port [:dcd, :f_dcd_ex1_emin_sp] => :f_dcd_ex1_emin_sp
  port [:dcd, :f_dcd_ex1_est_recip_b] => :f_dcd_ex1_est_recip_b
  port [:dcd, :f_dcd_ex1_est_rsqrt_b] => :f_dcd_ex1_est_rsqrt_b
  port [:dcd, :f_dcd_ex1_force_excp_dis] => :f_dcd_ex1_force_excp_dis
  port [:dcd, :f_dcd_ex1_force_pass_b] => :f_dcd_ex1_force_pass_b
  port [:dcd, :f_dcd_ex1_fpscr_addr] => :f_dcd_ex1_fpscr_addr
  port [:dcd, :f_dcd_ex1_fpscr_bit_data_b] => :f_dcd_ex1_fpscr_bit_data_b
  port [:dcd, :f_dcd_ex1_fpscr_bit_mask_b] => :f_dcd_ex1_fpscr_bit_mask_b
  port [:dcd, :f_dcd_ex1_fpscr_nib_mask_b] => :f_dcd_ex1_fpscr_nib_mask_b
  port [:dcd, :f_dcd_ex1_from_integer_b] => :f_dcd_ex1_from_integer_b
  port [:dcd, :f_dcd_ex1_frsp_b] => :f_dcd_ex1_frsp_b
  port [:dcd, :f_dcd_ex1_fsel_b] => :f_dcd_ex1_fsel_b
  port [:dcd, :f_dcd_ex1_ftdiv] => :f_dcd_ex1_ftdiv
  port [:dcd, :f_dcd_ex1_ftsqrt] => :f_dcd_ex1_ftsqrt
  port [:dcd, :f_dcd_ex1_instr_frt] => :f_dcd_ex1_instr_frt
  port [:dcd, :f_dcd_ex1_instr_tid] => :f_dcd_ex1_instr_tid
  port [:dcd, :f_dcd_ex1_inv_sign_b] => :f_dcd_ex1_inv_sign_b
  port [:dcd, :f_dcd_ex1_itag] => :f_dcd_ex1_itag
  port [:dcd, :f_dcd_ex1_log2e_b] => :f_dcd_ex1_log2e_b
  port [:dcd, :f_dcd_ex1_math_b] => :f_dcd_ex1_math_b
  port [:dcd, :f_dcd_ex1_mcrfs_b] => :f_dcd_ex1_mcrfs_b
  port [:dcd, :f_dcd_ex1_move_b] => :f_dcd_ex1_move_b
  port [:dcd, :f_dcd_ex1_mtfsbx_b] => :f_dcd_ex1_mtfsbx_b
  port [:dcd, :f_dcd_ex1_mtfsf_b] => :f_dcd_ex1_mtfsf_b
  port [:dcd, :f_dcd_ex1_mtfsfi_b] => :f_dcd_ex1_mtfsfi_b
  port [:dcd, :f_dcd_ex1_mv_from_scr_b] => :f_dcd_ex1_mv_from_scr_b
  port [:dcd, :f_dcd_ex1_mv_to_scr_b] => :f_dcd_ex1_mv_to_scr_b
  port [:dcd, :f_dcd_ex1_nj_deni] => :f_dcd_ex1_nj_deni
  port [:dcd, :f_dcd_ex1_nj_deno] => :f_dcd_ex1_nj_deno
  port [:dcd, :f_dcd_ex1_op_rnd_b] => :f_dcd_ex1_op_rnd_b
  port [:dcd, :f_dcd_ex1_op_rnd_v_b] => :f_dcd_ex1_op_rnd_v_b
  port [:dcd, :f_dcd_ex1_ordered_b] => :f_dcd_ex1_ordered_b
  port [:dcd, :f_dcd_ex1_pow2e_b] => :f_dcd_ex1_pow2e_b
  port [:dcd, :f_dcd_ex1_prenorm_b] => :f_dcd_ex1_prenorm_b
  port [:dcd, :f_dcd_ex1_rnd_to_int_b] => :f_dcd_ex1_rnd_to_int_b
  port [:dcd, :f_dcd_ex1_sgncpy_b] => :f_dcd_ex1_sgncpy_b
  port [:dcd, :f_dcd_ex1_sign_ctl_b] => :f_dcd_ex1_sign_ctl_b
  port [:dcd, :f_dcd_ex1_sp] => :f_dcd_ex1_sp
  port [:dcd, :f_dcd_ex1_sp_conv_b] => :f_dcd_ex1_sp_conv_b
  port [:dcd, :f_dcd_ex1_sto_dp] => :f_dcd_ex1_sto_dp
  port [:dcd, :f_dcd_ex1_sto_sp] => :f_dcd_ex1_sto_sp
  port [:dcd, :f_dcd_ex1_sto_wd] => :f_dcd_ex1_sto_wd
  port [:dcd, :f_dcd_ex1_sub_op_b] => :f_dcd_ex1_sub_op_b
  port [:dcd, :f_dcd_ex1_thread_b] => :f_dcd_ex1_thread_b
  port [:dcd, :f_dcd_ex1_to_integer_b] => :f_dcd_ex1_to_integer_b
  port [:dcd, :f_dcd_ex1_uc_end] => :f_dcd_ex1_uc_end
  port [:dcd, :f_dcd_ex1_uc_fa_pos] => :f_dcd_ex1_uc_fa_pos
  port [:dcd, :f_dcd_ex1_uc_fb_0_5] => :f_dcd_ex1_uc_fb_0_5
  port [:dcd, :f_dcd_ex1_uc_fb_0_75] => :f_dcd_ex1_uc_fb_0_75
  port [:dcd, :f_dcd_ex1_uc_fb_1_0] => :f_dcd_ex1_uc_fb_1_0
  port [:dcd, :f_dcd_ex1_uc_fb_pos] => :f_dcd_ex1_uc_fb_pos
  port [:dcd, :f_dcd_ex1_uc_fc_0_5] => :f_dcd_ex1_uc_fc_0_5
  port [:dcd, :f_dcd_ex1_uc_fc_1_0] => :f_dcd_ex1_uc_fc_1_0
  port [:dcd, :f_dcd_ex1_uc_fc_1_minus] => :f_dcd_ex1_uc_fc_1_minus
  port [:dcd, :f_dcd_ex1_uc_fc_hulp] => :f_dcd_ex1_uc_fc_hulp
  port [:dcd, :f_dcd_ex1_uc_fc_pos] => :f_dcd_ex1_uc_fc_pos
  port [:dcd, :f_dcd_ex1_uc_ft_neg] => :f_dcd_ex1_uc_ft_neg
  port [:dcd, :f_dcd_ex1_uc_ft_pos] => :f_dcd_ex1_uc_ft_pos
  port [:dcd, :f_dcd_ex1_uc_mid] => :f_dcd_ex1_uc_mid
  port [:dcd, :f_dcd_ex1_uc_special] => :f_dcd_ex1_uc_special
  port [:dcd, :f_dcd_ex1_uns_b] => :f_dcd_ex1_uns_b
  port [:dcd, :f_dcd_ex1_word_b] => :f_dcd_ex1_word_b
  port [:dcd, :f_dcd_ex2_divsqrt_v] => :f_dcd_ex2_divsqrt_v
  port [:dcd, :f_dcd_ex2_divsqrt_hole_v] => :f_dcd_ex2_divsqrt_hole_v
  port [:dcd, :f_dcd_ex3_uc_gs] => :f_dcd_ex3_uc_gs
  port [:dcd, :f_dcd_ex3_uc_gs_v] => :f_dcd_ex3_uc_gs_v
  port [:dcd, :f_dcd_ex3_uc_inc_lsb] => :f_dcd_ex3_uc_inc_lsb
  port [:dcd, :f_dcd_ex3_uc_vxidi] => :f_dcd_ex3_uc_vxidi
  port [:dcd, :f_dcd_ex3_uc_vxsnan] => :f_dcd_ex3_uc_vxsnan
  port [:dcd, :f_dcd_ex3_uc_vxsqrt] => :f_dcd_ex3_uc_vxsqrt
  port [:dcd, :f_dcd_ex3_uc_vxzdz] => :f_dcd_ex3_uc_vxzdz
  port [:dcd, :f_dcd_ex3_uc_zx] => :f_dcd_ex3_uc_zx
  port [:dcd, :f_dcd_ex6_frt_tid] => :f_dcd_ex6_frt_tid
  port [:dcd, :f_dcd_ex7_cancel] => :f_dcd_ex7_cancel
  port [:dcd, :f_dcd_ex7_fpscr_addr] => :f_dcd_ex7_fpscr_addr
  port [:dcd, :f_dcd_ex7_fpscr_wr] => :f_dcd_ex7_fpscr_wr
  port [:dcd, :f_dcd_ex7_frt_addr] => :f_dcd_ex7_frt_addr
  port [:dcd, :f_dcd_ex7_frt_tid] => :f_dcd_ex7_frt_tid
  port [:dcd, :f_dcd_ex7_frt_wen] => :f_dcd_ex7_frt_wen
  port [:dcd, :f_dcd_flush] => :f_dcd_flush
  port [:dcd, :f_dcd_rf0_fra] => :f_dcd_rf0_fra
  port [:dcd, :f_dcd_rf0_frb] => :f_dcd_rf0_frb
  port [:dcd, :f_dcd_rf0_frc] => :f_dcd_rf0_frc
  port [:dcd, :f_dcd_rf0_tid] => :f_dcd_rf0_tid
  port [:dcd, :f_dcd_ex0_div] => :f_dcd_ex0_div
  port [:dcd, :f_dcd_ex0_divs] => :f_dcd_ex0_divs
  port [:dcd, :f_dcd_ex0_record_v] => :f_dcd_ex0_record_v
  port [:dcd, :f_dcd_ex0_sqrt] => :f_dcd_ex0_sqrt
  port [:dcd, :f_dcd_ex0_sqrts] => :f_dcd_ex0_sqrts
  port [:dcd, :f_dcd_ex1_sto_v] => :f_dcd_ex1_sto_v
  port [:dcd, :f_dcd_so] => :f_dcd_so
  port [:dcd, :fu_lq_ex2_store_data_val] => :fu_lq_ex2_store_data_val
  port [:dcd, :fu_lq_ex2_store_itag] => :fu_lq_ex2_store_itag
  port [:dcd, :fu_lq_ex3_abort] => :fu_lq_ex3_abort
  port [:dcd, :fu_lq_ex3_sto_parity_err] => :fu_lq_ex3_sto_parity_err
  port [:dcd, :axu0_rv_ex2_s1_abort] => :axu0_rv_ex2_s1_abort
  port [:dcd, :axu0_rv_ex2_s2_abort] => :axu0_rv_ex2_s2_abort
  port [:dcd, :axu0_rv_ex2_s3_abort] => :axu0_rv_ex2_s3_abort
  port [:dcd, :fu_pc_err_regfile_parity] => :fu_pc_err_regfile_parity
  port [:dcd, :fu_pc_err_regfile_ue] => :fu_pc_err_regfile_ue
  port [:dcd, :fu_pc_ram_data] => :fu_pc_ram_data
  port [:dcd, :fu_pc_ram_data_val] => :fu_pc_ram_data_val
  port [:dcd, :slowspr_addr_out] => :slowspr_addr_out
  port [:dcd, :slowspr_data_out] => :slowspr_data_out
  port [:dcd, :slowspr_done_out] => :slowspr_done_out
  port [:dcd, :slowspr_etid_out] => :slowspr_etid_out
  port [:dcd, :slowspr_rw_out] => :slowspr_rw_out
  port [:dcd, :slowspr_val_out] => :slowspr_val_out
  port [:dcd, :rf0_act_b] => :rf0_act_b

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    iu_fu_rf0_instr_match <= tidn
    iu_fu_rf0_ldst_tag <= cat(lit(0, width: 4), rv_axu0_s3_p)
    fpu_enable <= f_dcd_msr_fp_act
    iu_fu_ex0_itag <= rv_axu0_ex0_itag
    iu_fu_rf0_instr_v <= rv_axu0_vld
    iu_fu_rf0_tid <= rv_axu0_vld
    axu0_rv_hold_all <= f_dcd_rv_hold_all_int
    axu1_rv_hold_all <= tidn
    axu0_iu_perf_events <= axu0_iu_perf_events_int
    axu1_iu_perf_events <= axu1_iu_perf_events_int
    f_fpr_si <= func_scan_in[3]
    f_sto_si <= f_fpr_so
    f_dcd_si <= f_sto_so
    f_rv_si <= f_mad_so[0]
    f_rv_so <= f_rv_si
    fpr_delay_lclkra <= delay_lclkr_dc[9..8]
    fpr_delay_lclkrb <= delay_lclkr_dc[3..2]
    fpr_mpw1_ba <= mpw1_dc_b[9..8]
    fpr_mpw1_bb <= mpw1_dc_b[3..2]
    fpr_thold_1 <= func_sl_thold_1[0]
    fpr_sg_1 <= sg_1[0]
    fpr_gptr_scan_in <= lit(0, width: 1)
    sto_delay_lclkr <= delay_lclkr_dc[8..7]
    sto_mpw1_b <= mpw1_dc_b[8..7]
    sto_mpw2_b <= mpw2_dc_b[1]
    sto_sg_1 <= sg_1[0]
    sto_thold_1 <= func_sl_thold_1[0]
    f_byp_ex1_s_expo <= mad_f_byp_ex1_s_expo
    f_mad_ex4_uc_round_mode <= mad_f_mad_ex4_uc_round_mode
    f_mad_so <= mad_scan_out
    mad_delay_lclkr <= delay_lclkr_dc[8..2]
    mad_mpw1_b <= mpw1_dc_b[8..2]
    mad_thold_1 <= func_sl_thold_1[1]
    mad_sg_1 <= sg_1[1]
    dcd_sg_1 <= sg_1[0]
    dcd_thold_1 <= func_sl_thold_1[0]
    func_scan_out_0_0 <= (tc_ac_scan_dis_dc_b & f_rv_so)
    func_scan_out_1_1 <= (tc_ac_scan_dis_dc_b & f_mad_so[7])
    func_scan_out_2_2 <= (tc_ac_scan_dis_dc_b & f_mad_so[13])
    func_scan_out_3_3 <= (tc_ac_scan_dis_dc_b & f_dcd_so)
    func_scan_out <= cat(func_scan_out_3_3, func_scan_out_2_2, func_scan_out_1_1, func_scan_out_0_0)
    f_mad_si_0_0 <= f_mad_so[1]
    f_mad_si_1_1 <= f_mad_so[2]
    f_mad_si_2_2 <= f_mad_so[3]
    f_mad_si_3_3 <= f_mad_so[4]
    f_mad_si_4_4 <= f_mad_so[5]
    f_mad_si_5_5 <= f_mad_so[6]
    f_mad_si_6_6 <= func_scan_in[0]
    f_mad_si_7_7 <= f_mad_so[8]
    f_mad_si_8_8 <= f_mad_so[9]
    f_mad_si_9_9 <= f_mad_so[10]
    f_mad_si_10_10 <= f_mad_so[11]
    f_mad_si_11_11 <= f_mad_so[12]
    f_mad_si_12_12 <= func_scan_in[1]
    f_mad_si_13_13 <= f_mad_so[14]
    f_mad_si_14_14 <= f_mad_so[15]
    f_mad_si_15_15 <= f_mad_so[16]
    f_mad_si_16_16 <= f_mad_so[17]
    f_mad_si_17_17 <= f_mad_so[18]
    f_mad_si_18_18 <= func_scan_in[2]
    f_mad_si <= cat(
      f_mad_si_18_18, f_mad_si_17_17, f_mad_si_16_16, f_mad_si_15_15, f_mad_si_14_14, f_mad_si_13_13,
      f_mad_si_12_12, f_mad_si_11_11, f_mad_si_10_10, f_mad_si_9_9, f_mad_si_8_8, f_mad_si_7_7,
      f_mad_si_6_6, f_mad_si_5_5, f_mad_si_4_4, f_mad_si_3_3, f_mad_si_2_2, f_mad_si_1_1,
      f_mad_si_0_0
    )
    gnd <= lit(0, width: 1)
    vdd <= lit(0, width: 1)
  end
end
