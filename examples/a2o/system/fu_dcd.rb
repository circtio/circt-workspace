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
# //*  TITLE: F_DP_DCD
# //*
# //*  NAME:  fuq_dcd.vhdl
# //*
# //*  DESC:   This is Control and Decode
# //*
# //*****************************************************************************

# dev/verilog/work/fu_dcd.v:43 (fixed configuration)
class FuDcd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_dcd"
  end

  input :clk
  input :rst
  input :act_dis
  input :bcfg_scan_in
  input :ccfg_scan_in
  input :cfg_sl_thold_1
  input :func_slp_sl_thold_1
  input :clkoff_b
  input :cp_flush
  input :dcfg_scan_in
  input :debug_bus_in, width: 32
  input :coretrace_ctrls_in, width: 4
  output :debug_bus_out, width: 32
  output :coretrace_ctrls_out, width: 4
  output :f_dcd_perr_sm_running
  output :f_dcd_ex2_perr_force_c
  output :f_dcd_ex2_perr_fsel_ovrd
  input :delay_lclkr, width: 10
  input :f_add_ex5_fpcc_iu, width: 4
  input :f_dcd_si
  input :f_dsq_ex5_divsqrt_itag, width: 7
  input :f_dsq_ex5_divsqrt_v, width: 2
  input :f_dsq_ex6_divsqrt_cr_bf, width: 5
  input :f_dsq_ex6_divsqrt_fpscr_addr, width: 6
  input :f_dsq_ex6_divsqrt_instr_frt, width: 6
  input :f_dsq_ex6_divsqrt_instr_tid, width: 4
  input :f_dsq_ex6_divsqrt_record_v
  input :f_dsq_ex6_divsqrt_v, width: 2
  input :f_dsq_ex6_divsqrt_v_suppress
  output :f_dcd_rv_hold_all
  input :f_dsq_ex3_hangcounter_trigger
  input :f_dsq_debug, width: 64
  input :f_ex3_b_den_flush
  input :f_fpr_ex6_load_addr, width: 8
  input :f_fpr_ex6_load_v
  input :f_fpr_ex6_reload_addr, width: 8
  input :f_fpr_ex6_reload_v
  input :f_mad_ex3_a_parity_check
  input :f_mad_ex3_b_parity_check
  input :f_mad_ex3_c_parity_check
  input :f_mad_ex4_uc_res_sign
  input :f_mad_ex4_uc_round_mode, width: 2
  input :f_mad_ex4_uc_special
  input :f_mad_ex4_uc_vxidi
  input :f_mad_ex4_uc_vxsnan
  input :f_mad_ex4_uc_vxsqrt
  input :f_mad_ex4_uc_vxzdz
  input :f_mad_ex4_uc_zx
  input :f_mad_ex7_uc_sign
  input :f_mad_ex7_uc_zero
  input :f_pic_ex6_fpr_wr_dis_b
  input :f_pic_ex6_scr_upd_move_b
  input :f_rnd_ex7_res_expo, width: 13
  input :f_rnd_ex7_res_frac, width: 53
  input :f_rnd_ex7_res_sign
  input :f_scr_cpl_fx_thread0, width: 4
  input :f_scr_cpl_fx_thread1, width: 4
  input :f_scr_ex8_cr_fld, width: 4
  input :f_scr_ex8_fx_thread0, width: 4
  input :f_scr_ex8_fx_thread1, width: 4
  input :f_scr_ex6_fpscr_ni_thr0
  input :f_scr_ex6_fpscr_ni_thr1
  input :f_sto_ex3_s_parity_check
  input :flush
  input :iu_fu_rf0_tid
  input :iu_fu_rf0_fra, width: 6
  input :iu_fu_rf0_fra_v
  input :iu_fu_rf0_frb, width: 6
  input :iu_fu_rf0_frb_v
  input :iu_fu_rf0_frc, width: 6
  input :iu_fu_rf0_frc_v
  input :iu_fu_rf0_instr_match
  input :mpw1_b, width: 10
  input :mpw2_b, width: 2
  input :pc_fu_debug_mux_ctrls, width: 11
  input :pc_fu_event_count_mode, width: 3
  input :pc_fu_instr_trace_mode
  input :pc_fu_instr_trace_tid, width: 2
  input :pc_fu_ram_active
  input :pc_fu_trace_bus_enable
  input :pc_fu_event_bus_enable
  input :event_bus_in, width: 4
  output :event_bus_out, width: 4
  input :rv_axu0_ex0_instr, width: 32
  input :rv_axu0_ex0_t1_p, width: 6
  input :rv_axu0_ex0_t1_v
  input :rv_axu0_ex0_t2_p, width: 6
  input :rv_axu0_ex0_t3_p, width: 6
  input :rv_axu0_ex0_ucode, width: 3
  input :rv_axu0_ex0_itag, width: 7
  input :rv_axu0_vld
  input :sg_1
  input :slowspr_addr_in, width: 10
  input :slowspr_data_in, width: 64
  input :slowspr_done_in
  input :slowspr_etid_in, width: 2
  input :slowspr_rw_in
  input :slowspr_val_in
  input :thold_1
  input :lq_fu_ex5_abort
  input :xu_fu_ex4_eff_addr, width: 5
  input :xu_fu_msr_fe0
  input :xu_fu_msr_fe1
  input :xu_fu_msr_fp
  input :xu_fu_msr_gs
  input :xu_fu_msr_pr
  input :gnd
  input :vdd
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
  output :axu1_iu_exception, width: 4
  output :axu1_iu_exception_val
  output :axu1_iu_execute_vld
  output :axu1_iu_flush2ucode
  output :axu1_iu_flush2ucode_type
  output :axu1_iu_itag, width: 7
  output :axu1_iu_n_flush
  output :axu1_iu_np1_flush
  output :axu1_iu_perf_events, width: 4
  output :axu1_rv_itag, width: 7
  output :axu1_rv_itag_vld
  output :axu1_rv_itag_abort
  output :bcfg_scan_out
  output :ccfg_scan_out
  output :dcfg_scan_out
  output :f_dcd_msr_fp_act
  output :f_dcd_ex1_sto_act
  output :f_dcd_ex1_mad_act
  output :f_dcd_ex1_aop_valid
  output :f_dcd_ex1_bop_valid
  output :f_dcd_ex1_thread, width: 2
  output :f_dcd_ex1_bypsel_a_load0
  output :f_dcd_ex1_bypsel_a_load1
  output :f_dcd_ex1_bypsel_a_load2
  output :f_dcd_ex1_bypsel_a_reload0
  output :f_dcd_ex1_bypsel_a_reload1
  output :f_dcd_ex1_bypsel_a_reload2
  output :f_dcd_ex1_bypsel_a_res0
  output :f_dcd_ex1_bypsel_a_res1
  output :f_dcd_ex1_bypsel_a_res2
  output :f_dcd_ex1_bypsel_b_load0
  output :f_dcd_ex1_bypsel_b_load1
  output :f_dcd_ex1_bypsel_b_load2
  output :f_dcd_ex1_bypsel_b_reload0
  output :f_dcd_ex1_bypsel_b_reload1
  output :f_dcd_ex1_bypsel_b_reload2
  output :f_dcd_ex1_bypsel_b_res0
  output :f_dcd_ex1_bypsel_b_res1
  output :f_dcd_ex1_bypsel_b_res2
  output :f_dcd_ex1_bypsel_c_load0
  output :f_dcd_ex1_bypsel_c_load1
  output :f_dcd_ex1_bypsel_c_load2
  output :f_dcd_ex1_bypsel_c_reload0
  output :f_dcd_ex1_bypsel_c_reload1
  output :f_dcd_ex1_bypsel_c_reload2
  output :f_dcd_ex1_bypsel_c_res0
  output :f_dcd_ex1_bypsel_c_res1
  output :f_dcd_ex1_bypsel_c_res2
  output :f_dcd_ex1_bypsel_s_load0
  output :f_dcd_ex1_bypsel_s_load1
  output :f_dcd_ex1_bypsel_s_load2
  output :f_dcd_ex1_bypsel_s_reload0
  output :f_dcd_ex1_bypsel_s_reload1
  output :f_dcd_ex1_bypsel_s_reload2
  output :f_dcd_ex1_bypsel_s_res0
  output :f_dcd_ex1_bypsel_s_res1
  output :f_dcd_ex1_bypsel_s_res2
  output :f_dcd_ex1_compare_b
  output :f_dcd_ex1_cop_valid
  output :f_dcd_ex1_divsqrt_cr_bf, width: 5
  output :f_dcd_axucr0_deno
  output :f_dcd_ex1_emin_dp
  output :f_dcd_ex1_emin_sp
  output :f_dcd_ex1_est_recip_b
  output :f_dcd_ex1_est_rsqrt_b
  output :f_dcd_ex1_force_excp_dis
  output :f_dcd_ex1_force_pass_b
  output :f_dcd_ex1_fpscr_addr, width: 6
  output :f_dcd_ex1_fpscr_bit_data_b, width: 4
  output :f_dcd_ex1_fpscr_bit_mask_b, width: 4
  output :f_dcd_ex1_fpscr_nib_mask_b, width: 9
  output :f_dcd_ex1_from_integer_b
  output :f_dcd_ex1_frsp_b
  output :f_dcd_ex1_fsel_b
  output :f_dcd_ex1_ftdiv
  output :f_dcd_ex1_ftsqrt
  output :f_dcd_ex1_instr_frt, width: 6
  output :f_dcd_ex1_instr_tid, width: 4
  output :f_dcd_ex1_inv_sign_b
  output :f_dcd_ex1_itag, width: 7
  output :f_dcd_ex1_log2e_b
  output :f_dcd_ex1_math_b
  output :f_dcd_ex1_mcrfs_b
  output :f_dcd_ex1_move_b
  output :f_dcd_ex1_mtfsbx_b
  output :f_dcd_ex1_mtfsf_b
  output :f_dcd_ex1_mtfsfi_b
  output :f_dcd_ex1_mv_from_scr_b
  output :f_dcd_ex1_mv_to_scr_b
  output :f_dcd_ex1_nj_deni
  output :f_dcd_ex1_nj_deno
  output :f_dcd_ex1_op_rnd_b, width: 2
  output :f_dcd_ex1_op_rnd_v_b
  output :f_dcd_ex1_ordered_b
  output :f_dcd_ex1_pow2e_b
  output :f_dcd_ex1_prenorm_b
  output :f_dcd_ex1_rnd_to_int_b
  output :f_dcd_ex1_sgncpy_b
  output :f_dcd_ex1_sign_ctl_b, width: 2
  output :f_dcd_ex1_sp
  output :f_dcd_ex1_sp_conv_b
  output :f_dcd_ex1_sto_dp
  output :f_dcd_ex1_sto_sp
  output :f_dcd_ex1_sto_wd
  output :f_dcd_ex1_sub_op_b
  output :f_dcd_ex1_thread_b, width: 4
  output :f_dcd_ex1_to_integer_b
  output :f_dcd_ex1_uc_end
  output :f_dcd_ex1_uc_fa_pos
  output :f_dcd_ex1_uc_fb_0_5
  output :f_dcd_ex1_uc_fb_0_75
  output :f_dcd_ex1_uc_fb_1_0
  output :f_dcd_ex1_uc_fb_pos
  output :f_dcd_ex1_uc_fc_0_5
  output :f_dcd_ex1_uc_fc_1_0
  output :f_dcd_ex1_uc_fc_1_minus
  output :f_dcd_ex1_uc_fc_hulp
  output :f_dcd_ex1_uc_fc_pos
  output :f_dcd_ex1_uc_ft_neg
  output :f_dcd_ex1_uc_ft_pos
  output :f_dcd_ex1_uc_mid
  output :f_dcd_ex1_uc_special
  output :f_dcd_ex1_uns_b
  output :f_dcd_ex1_word_b
  output :f_dcd_ex2_divsqrt_v
  output :f_dcd_ex2_divsqrt_hole_v
  output :f_dcd_ex3_uc_gs, width: 2
  output :f_dcd_ex3_uc_gs_v
  output :f_dcd_ex3_uc_inc_lsb
  output :f_dcd_ex3_uc_vxidi
  output :f_dcd_ex3_uc_vxsnan
  output :f_dcd_ex3_uc_vxsqrt
  output :f_dcd_ex3_uc_vxzdz
  output :f_dcd_ex3_uc_zx
  output :f_dcd_ex6_frt_tid, width: 2
  output :f_dcd_ex7_cancel
  output :f_dcd_ex7_fpscr_addr, width: 6
  output :f_dcd_ex7_fpscr_wr
  output :f_dcd_ex7_frt_addr, width: 6
  output :f_dcd_ex7_frt_tid, width: 2
  output :f_dcd_ex7_frt_wen
  output :f_dcd_flush, width: 2
  output :f_dcd_rf0_fra, width: 6
  output :f_dcd_rf0_frb, width: 6
  output :f_dcd_rf0_frc, width: 6
  output :f_dcd_rf0_tid, width: 2
  output :f_dcd_ex0_div
  output :f_dcd_ex0_divs
  output :f_dcd_ex0_record_v
  output :f_dcd_ex0_sqrt
  output :f_dcd_ex0_sqrts
  output :f_dcd_ex1_sto_v
  output :f_dcd_so
  output :fu_lq_ex2_store_data_val
  output :fu_lq_ex2_store_itag, width: 7
  output :fu_lq_ex3_abort
  output :fu_lq_ex3_sto_parity_err
  output :axu0_rv_ex2_s1_abort
  output :axu0_rv_ex2_s2_abort
  output :axu0_rv_ex2_s3_abort
  output :fu_pc_err_regfile_parity
  output :fu_pc_err_regfile_ue
  output :fu_pc_ram_data, width: 64
  output :fu_pc_ram_data_val
  output :slowspr_addr_out, width: 10
  output :slowspr_data_out, width: 64
  output :slowspr_done_out
  output :slowspr_etid_out, width: 2
  output :slowspr_rw_out
  output :slowspr_val_out
  output :rf0_act_b

  wire :act_lat_si, width: 8
  wire :act_lat_so, width: 8
  wire :axu_ex_si, width: 4
  wire :axu_ex_so, width: 4
  wire :cp_flush_reg0_si
  wire :cp_flush_reg0_so
  wire :cp_flush_reg1_si
  wire :cp_flush_reg1_so
  wire :axucr0_dec
  wire :axucr0_din, width: 4
  wire :axucr0_lat_si, width: 4
  wire :axucr0_lat_so, width: 4
  wire :axucr0_q, width: 4
  wire :axucr0_out, width: 32
  wire :axucr0_rd
  wire :axucr0_wr
  wire :a0esr_dec
  wire :a0esr_din, width: 32
  wire :a0esr_lat_si, width: 32
  wire :a0esr_lat_so, width: 32
  wire :a0esr_q, width: 32
  wire :a0esr_rd
  wire :a0esr_wr
  wire :a0esr_event_mux_ctrls, width: 32
  wire :cfg_sl_force
  wire :cfg_sl_thold_0
  wire :cfg_sl_thold_0_b
  wire :cp_flush_q, width: 2
  wire :cp_flush_int, width: 2
  wire :dbg0_act
  wire :event_act
  wire :dbg0_data_si, width: 68
  wire :dbg0_data_so, width: 68
  wire :dbg1_data_si, width: 5
  wire :dbg1_data_so, width: 5
  wire :dbg_group0, width: 64
  wire :dbg_group1, width: 64
  wire :dbg_group2, width: 64
  wire :dbg_group3, width: 64
  wire :dbg_group3_din, width: 32
  wire :dbg_group3_q, width: 32
  wire :debug_data_d, width: 32
  wire :debug_data_q, width: 32
  wire :debug_mux_ctrls_muxed, width: 11
  wire :debug_mux_ctrls_q, width: 11
  wire :debug_mux_ctrls_d, width: 11
  wire :coretrace_ctrls_out_d, width: 4
  wire :coretrace_ctrls_out_q, width: 4
  wire :evnt_axu_cr_cmt, width: 2
  wire :evnt_axu_idle, width: 2
  wire :evnt_axu_instr_cmt, width: 2
  wire :evnt_denrm_flush, width: 2
  wire :evnt_div_sqrt_ip, width: 2
  wire :evnt_fpu_fex, width: 2
  wire :evnt_fpu_fx, width: 2
  wire :evnt_fpu_cpl_fex, width: 2
  wire :evnt_fpu_cpl_fx, width: 2
  wire :ex2_axu_v
  wire :evnt_uc_instr_cmt, width: 2
  wire :ex0_frt_si, width: 24
  wire :ex0_frt_so, width: 24
  wire :ex0_instr_fra, width: 6
  wire :ex0_instr_fra_v
  wire :ex0_instr_frb, width: 6
  wire :ex0_instr_frb_v
  wire :ex0_instr_frc, width: 6
  wire :ex0_instr_frc_v
  wire :ex0_instr_frs, width: 6
  wire :ex0_instr_match
  wire :ex1_instr_act
  wire :ex0_instr_v, width: 4
  wire :ex0_instr_valid, width: 4
  wire :ex0_instr_vld
  wire :ex0_isRam
  wire :ex0_is_ucode
  wire :ex0_itag, width: 7
  wire :slowspr_data_out_int, width: 64
  wire :slowspr_done_out_int
  wire :ex0_iu_si, width: 8
  wire :ex0_iu_so, width: 8
  wire :ex0_ucode_preissue
  wire :ex1_axu_v
  wire :ex1_byp_a
  wire :ex1_byp_b
  wire :ex1_byp_c
  wire :ex1_bypsel_a_load3
  wire :ex1_bypsel_b_load3
  wire :ex1_bypsel_c_load3
  wire :ex1_bypsel_s_load3
  wire :ex1_bypsel_a_load0
  wire :ex1_bypsel_a_load1
  wire :ex1_bypsel_a_load2
  wire :ex1_bypsel_a_reload0
  wire :ex1_bypsel_a_reload1
  wire :ex1_bypsel_a_reload2
  wire :ex1_bypsel_a_res0
  wire :ex1_bypsel_a_res1
  wire :ex1_bypsel_a_res2
  wire :ex1_bypsel_b_load0
  wire :ex1_bypsel_b_load1
  wire :ex1_bypsel_b_load2
  wire :ex1_bypsel_b_reload0
  wire :ex1_bypsel_b_reload1
  wire :ex1_bypsel_b_reload2
  wire :ex1_bypsel_b_res0
  wire :ex1_bypsel_b_res1
  wire :ex1_bypsel_b_res2
  wire :ex1_bypsel_c_load0
  wire :ex1_bypsel_c_load1
  wire :ex1_bypsel_c_load2
  wire :ex1_bypsel_c_reload0
  wire :ex1_bypsel_c_reload1
  wire :ex1_bypsel_c_reload2
  wire :ex1_bypsel_c_res0
  wire :ex1_bypsel_c_res1
  wire :ex1_bypsel_c_res2
  wire :ex1_bypsel_s_load0
  wire :ex1_bypsel_s_load1
  wire :ex1_bypsel_s_load2
  wire :ex1_bypsel_s_reload0
  wire :ex1_bypsel_s_reload1
  wire :ex1_bypsel_s_reload2
  wire :ex1_bypsel_s_res0
  wire :ex1_bypsel_s_res1
  wire :ex1_bypsel_s_res2
  wire :ex1_cr_bf, width: 5
  wire :ex1_cr_val
  wire :ex1_crbf_si, width: 5
  wire :ex1_crbf_so, width: 5
  wire :ex1_dp
  wire :ex1_dporsp
  wire :ex1_expte
  wire :ex1_fabs
  wire :ex1_fadd
  wire :ex1_fcfid
  wire :ex1_fcfids
  wire :ex1_fcfidu
  wire :ex1_fcfidus
  wire :ex1_fcfiwu
  wire :ex1_fcfiwus
  wire :ex1_fcmpo
  wire :ex1_fcmpu
  wire :ex1_fcpsgn
  wire :ex1_fctid
  wire :ex1_fctidu
  wire :ex1_fctiduz
  wire :ex1_fctidz
  wire :ex1_fctiw
  wire :ex1_fctiwu
  wire :ex1_fctiwuz
  wire :ex1_fctiwz
  wire :ex1_fdiv
  wire :ex1_fdivs
  wire :ex1_fdivsqrt_start, width: 2
  wire :ex1_fdivsqrt_start_din, width: 2
  wire :ex1_fmadd
  wire :ex1_fmr
  wire :ex1_fmsub
  wire :ex1_fmul
  wire :ex1_fnabs
  wire :ex1_fneg
  wire :ex1_fnmadd
  wire :ex1_fnmsub
  wire :ex1_fpscr_addr, width: 6
  wire :ex1_fpscr_bit_data, width: 4
  wire :ex1_fpscr_bit_mask, width: 4
  wire :ex1_fpscr_moves
  wire :ex1_fpscr_nib_mask, width: 9
  wire :ex1_fpscr_wen
  wire :ex1_fpscr_wen_din
  wire :ex1_fra_v
  wire :ex1_frb_v
  wire :ex1_frc_v
  wire :ex1_fres
  wire :ex1_frim
  wire :ex1_frin
  wire :ex1_frip
  wire :ex1_friz
  wire :ex1_from_ints
  wire :ex1_frs_byp
  wire :ex1_frsp
  wire :ex1_frsqrte
  wire :ex1_frt_si, width: 30
  wire :ex1_frt_so, width: 30
  wire :ex1_fsel
  wire :ex1_fsqrt
  wire :ex1_fsqrts
  wire :ex1_fsub
  wire :ex1_ftdiv
  wire :ex1_ftsqrt
  wire :ex1_instl_si, width: 32
  wire :ex1_instl_so, width: 32
  wire :ex1_instr, width: 32
  wire :ex1_instr_fra, width: 6
  wire :ex1_instr_fra_v
  wire :ex1_instr_frb, width: 6
  wire :ex1_instr_frb_v
  wire :ex1_instr_frc, width: 6
  wire :ex1_instr_frc_v
  wire :ex1_instr_frs, width: 6
  wire :ex1_instr_frt, width: 6
  wire :ex1_instr_match
  wire :ex1_instr_v, width: 4
  wire :ex1_instr_valid, width: 4
  wire :ex1_instr_v1_bufw
  wire :ex1_instr_v1_bufx
  wire :ex1_instr_v1_bufy
  wire :ex1_instr_v1_bufz
  wire :ex1_isRam
  wire :ex1_is_ucode
  wire :ex1_itag, width: 7
  wire :ex1_itag_si, width: 14
  wire :ex1_itag_so, width: 14
  wire :ex1_iu_si, width: 15
  wire :ex1_iu_so, width: 15
  wire :ex1_kill_wen
  wire :ex1_instr_vld
  wire :ex1_loge
  wire :ex1_mcrfs
  wire :ex1_mcrfs_bfa, width: 8
  wire :ex1_mffs
  wire :ex1_moves
  wire :ex1_mtfs_bf, width: 8
  wire :ex1_mtfsb0
  wire :ex1_mtfsb1
  wire :ex1_mtfsb_bt, width: 4
  wire :ex1_mtfsf
  wire :ex1_mtfsf_l
  wire :ex1_mtfsf_nib, width: 8
  wire :ex1_mtfsf_w
  wire :ex1_mtfsfi
  wire :ex1_prenorm
  wire :ex1_primary, width: 6
  wire :ex1_record
  wire :ex1_rnd0
  wire :ex1_rnd1
  wire :ex1_sec_aform, width: 5
  wire :ex1_sec_xform, width: 10
  wire :ex1_sp
  wire :ex1_str_v
  wire :ex1_tid, width: 2
  wire :ex1_tid_bufw, width: 2
  wire :ex1_tid_bufx, width: 2
  wire :ex1_tid_bufy, width: 2
  wire :ex1_tid_bufz, width: 2
  wire :ex1_to_ints
  wire :ex1_ucode_preissue
  wire :ex1_ucode_preissue_din
  wire :ex1_v
  wire :ex2_cr_bf, width: 5
  wire :ex2_cr_val
  wire :ex2_cr_val_din
  wire :ex2_crbf_si, width: 5
  wire :ex2_crbf_so, width: 5
  wire :ex2_ctl_si, width: 21
  wire :ex2_ctl_so, width: 21
  wire :ex2_fdivsqrt_start, width: 2
  wire :ex2_fdivsqrt_start_din, width: 2
  wire :ex2_fpscr_addr, width: 6
  wire :ex2_fpscr_wen
  wire :ex2_fra_v
  wire :ex2_fra_valid
  wire :ex2_frb_v
  wire :ex2_frb_valid
  wire :ex2_frc_v
  wire :ex2_frc_valid
  wire :ex2_frs_byp
  wire :ex2_frs_byp_din
  wire :ex2_frt_si, width: 6
  wire :ex2_frt_so, width: 6
  wire :ex2_ifar_val, width: 4
  wire :ex2_instr_frt, width: 6
  wire :ex2_instr_match
  wire :ex2_instr_v, width: 4
  wire :ex2_instr_valid, width: 4
  wire :ex2_instr_vld
  wire :ex2_isRam
  wire :ex2_is_ucode
  wire :ex2_itag, width: 7
  wire :ex2_itag_si, width: 16
  wire :ex2_itag_so, width: 16
  wire :ex2_kill_wen
  wire :ex2_mcrfs
  wire :ex2_record
  wire :ex2_str_v
  wire :ex2_str_valid
  wire :ex2_ucode_preissue
  wire :ex2_ucode_preissue_din
  wire :ex2_v
  wire :ex3_cr_bf, width: 5
  wire :ex3_cr_val
  wire :ex3_crbf_si, width: 5
  wire :ex3_crbf_so, width: 5
  wire :ex3_ctlng_si, width: 7
  wire :ex3_ctlng_so, width: 7
  wire :ex3_ctl_si, width: 24
  wire :ex3_ctl_so, width: 24
  wire :ex3_fdivsqrt_start, width: 2
  wire :ex3_fdivsqrt_start_din, width: 2
  wire :ex3_flush2ucode, width: 4
  wire :ex3_fpscr_addr, width: 6
  wire :ex3_fpscr_wen
  wire :ex3_fra_v
  wire :ex3_frb_v
  wire :ex3_frc_v
  wire :ex3_frs_byp
  wire :ex3_ifar_val, width: 4
  wire :ex3_instr_frt, width: 6
  wire :ex3_instr_match
  wire :ex3_instr_v, width: 4
  wire :ex3_instr_vns, width: 4
  wire :ex3_instr_vld
  wire :ex4_instr_vld
  wire :ex5_instr_vld
  wire :ex6_instr_vld
  wire :ex7_instr_vld
  wire :ex8_instr_vld
  wire :ex9_instr_vld
  wire :event_bus_d, width: 8
  wire :event_bus_q, width: 8
  wire :ex3_instr_valid, width: 4
  wire :ex3_isRam
  wire :ex3_is_ucode
  wire :ex3_itag, width: 7
  wire :ex3_itag_si, width: 16
  wire :ex3_itag_so, width: 16
  wire :ex3_kill_wen
  wire :ex3_mcrfs
  wire :ex3_n_flush, width: 4
  wire :ex3_record
  wire :ex3_stdv_si
  wire :ex3_stdv_so
  wire :ex3_store_v
  wire :ex3_store_valid
  wire :ex3_str_v
  wire :ex3_ucode_preissue
  wire :ex3_ucode_preissue_din
  wire :ex4_b_den_flush
  wire :ex4_cr_bf, width: 5
  wire :ex4_cr_val
  wire :ex4_crbf_si, width: 5
  wire :ex4_crbf_so, width: 5
  wire :ex4_ctl_si, width: 30
  wire :ex4_ctl_so, width: 30
  wire :ex5_divsqrt_itag, width: 7
  wire :ex4_fdivsqrt_start, width: 2
  wire :ex4_fdivsqrt_start_din, width: 2
  wire :ex4_flush2ucode, width: 4
  wire :ex4_fpscr_addr, width: 6
  wire :ex4_fpscr_wen
  wire :ex4_instr_frt, width: 6
  wire :ex4_instr_match
  wire :ex4_instr_v, width: 4
  wire :ex4_instr_vns, width: 4
  wire :ex5_instr_vns, width: 4
  wire :ex3_instr_vns_taken
  wire :ex4_instr_vns_taken_din
  wire :ex4_instr_vns_taken
  wire :ex5_instr_vns_taken
  wire :ex4_instr_valid, width: 4
  wire :ex4_isRam
  wire :ex4_is_ucode
  wire :ex4_itag, width: 7
  wire :ex4_itag_si, width: 16
  wire :ex4_itag_so, width: 16
  wire :ex4_kill_wen
  wire :ex4_mcrfs
  wire :ex4_n_flush, width: 4
  wire :ex4_record
  wire :ex7_perr_cancel
  wire :perr_sm_running
  wire :perr_addr_l2, width: 6
  wire :ex4_regfile_err_det, width: 2
  wire :ex5_regfile_err_det, width: 2
  wire :ex6_regfile_err_det, width: 2
  wire :ex7_regfile_err_det, width: 2
  wire :ex8_regfile_err_det, width: 2
  wire :ex0_regfile_ce
  wire :ex0_regfile_ue
  wire :ex1_perr_sm_instr_v
  wire :ex2_perr_sm_instr_v
  wire :ex3_perr_sm_instr_v
  wire :ex4_perr_sm_instr_v
  wire :ex5_perr_sm_instr_v
  wire :ex6_perr_sm_instr_v
  wire :ex7_perr_sm_instr_v
  wire :ex8_perr_sm_instr_v
  wire :perr_sm_l2, width: 3
  wire :perr_tid_l2, width: 2
  wire :ex7_is_fixperr
  wire :perr_si
  wire :perr_so
  wire :ex4_store_valid
  wire :ex4_ucode_preissue
  wire :ex4_ucode_preissue_din
  wire :ex5_b_den_flush
  wire :ex5_b_den_flush_din
  wire :ex5_cr, width: 4
  wire :ex5_cr_bf, width: 5
  wire :ex5_cr_val
  wire :ex5_cr_val_cp
  wire :ex5_crbf_si, width: 5
  wire :ex5_crbf_so, width: 5
  wire :ex5_ctl_si, width: 22
  wire :ex5_ctl_so, width: 22
  wire :ex6_divsqrt_fpscr_addr, width: 6
  wire :ex5_eff_addr, width: 5
  wire :ex5_fdivsqrt_start, width: 2
  wire :ex5_fdivsqrt_start_din, width: 2
  wire :ex5_fpscr_addr, width: 6
  wire :ex5_fpscr_wen
  wire :ex5_fu_unavail
  wire :ex5_instr_frt, width: 6
  wire :ex5_instr_tid, width: 2
  wire :ex5_instr_v, width: 4
  wire :ex5_cr_or_divsqrt_v, width: 2
  wire :ex5_instr_valid, width: 4
  wire :ex5_isRam
  wire :ex5_is_ucode
  wire :ex5_itag, width: 7
  wire :ex5_itag_din, width: 7
  wire :ex5_itag_si, width: 17
  wire :ex5_itag_so, width: 17
  wire :ex5_kill_wen
  wire :ex5_mcrfs
  wire :ex5_record
  wire :ex5_ucode_preissue
  wire :ex5_ucode_preissue_din
  wire :ex1_abort_a_din
  wire :ex1_abort_b_din
  wire :ex1_abort_c_din
  wire :ex1_abort_s_din
  wire :ex2_abort_a_din
  wire :ex2_abort_b_din
  wire :ex2_abort_c_din
  wire :ex2_abort_s_din
  wire :ex2_abort_a
  wire :ex2_abort_b
  wire :ex2_abort_c
  wire :ex2_abort_s
  wire :ex2_abort_a_q
  wire :ex2_abort_b_q
  wire :ex2_abort_c_q
  wire :ex2_abort_s_q
  wire :ex3_abort_a
  wire :ex3_abort_b
  wire :ex3_abort_c
  wire :ex3_abort_s
  wire :ex3_abort_din
  wire :ex4_abort
  wire :ex5_abort_l2
  wire :ex6_abort
  wire :ex6_abort_lq
  wire :ex7_abort
  wire :ex7_abort_lq
  wire :ex8_abort
  wire :ex8_abort_lq
  wire :ex9_abort
  wire :ex9_abort_q
  wire :ex9_abort_lq
  wire :ex4_abort_din
  wire :ex5_abort_din
  wire :ex5_abort_lq_din
  wire :ex6_abort_din
  wire :ex7_abort_din
  wire :ex8_abort_din
  wire :ex6_b_den_flush
  wire :ex6_cr, width: 4
  wire :ex6_cr_bf, width: 5
  wire :ex6_cr_bf_din, width: 5
  wire :ex6_cr_val
  wire :ex5_cr_val_din
  wire :ex6_crbf_si, width: 9
  wire :ex6_crbf_so, width: 9
  wire :ex6_ctl_si, width: 21
  wire :ex6_ctl_so, width: 21
  wire :ex6_fdivsqrt_start, width: 2
  wire :ex6_fdivsqrt_start_din, width: 2
  wire :ex6_fpr_wr_dis
  wire :ex6_fpscr_addr, width: 6
  wire :ex6_fpscr_addr_din, width: 6
  wire :ex6_fpscr_move
  wire :ex6_fpscr_wen
  wire :ex6_fpscr_wen_din
  wire :ex6_fu_unavail
  wire :ex6_iflush_01
  wire :ex6_iflush_23
  wire :ex6_iflush_b, width: 4
  wire :ex6_instr_bypval, width: 4
  wire :ex6_instr_flush
  wire :ex6_instr_flush_b
  wire :ex6_instr_frt, width: 6
  wire :ex5_instr_frt_din, width: 6
  wire :ex6_instr_tid, width: 2
  wire :ex6_instr_v, width: 4
  wire :ex6_instr_valid, width: 4
  wire :ex5_instr_valid_din, width: 4
  wire :ex6_instr_valid_din, width: 4
  wire :ex6_isRam
  wire :ex6_is_ucode
  wire :ex6_itag, width: 7
  wire :ex6_itag_si, width: 17
  wire :ex6_itag_so, width: 17
  wire :ex6_kill_wen
  wire :ex5_kill_wen_din
  wire :ex6_kill_wen_q
  wire :ex6_load_addr, width: 8
  wire :ex6_load_v
  wire :ex6_reload_addr, width: 8
  wire :ex6_reload_v
  wire :ex6_mcrfs
  wire :ex5_mcrfs_din
  wire :ex6_record
  wire :ex5_record_din
  wire :ex6_ucode_preissue
  wire :ex6_ucode_preissue_din
  wire :ex7_ram_active, width: 2
  wire :ex7_b_den_flush
  wire :ex7_cr, width: 4
  wire :ex7_cr_bf, width: 5
  wire :ex7_cr_val
  wire :ex7_cr_val_din
  wire :ex7_crbf_si, width: 9
  wire :ex7_crbf_so, width: 9
  wire :ex7_ctl_si, width: 23
  wire :ex7_ctl_so, width: 23
  wire :ex7_fdivsqrt_start, width: 2
  wire :ex7_fdivsqrt_start_din, width: 2
  wire :ex7_fpr_wr_dis
  wire :ex7_fpscr_addr, width: 6
  wire :ex7_fpscr_move
  wire :ex7_fpscr_wen
  wire :ex7_fu_unavail
  wire :ex7_instr_frt, width: 6
  wire :ex7_instr_frt_din, width: 6
  wire :ex7_instr_tid, width: 2
  wire :ex7_instr_v, width: 4
  wire :ex7_instr_v_din, width: 2
  wire :ex7_instr_valid
  wire :ex7_isRam
  wire :ex7_is_ucode
  wire :ex7_itag, width: 7
  wire :ex7_itag_si, width: 18
  wire :ex7_itag_so, width: 18
  wire :ex7_kill_wen
  wire :ex6_kill_wen_din
  wire :ex7_laddr_si, width: 18
  wire :ex7_laddr_so, width: 18
  wire :ex7_load_addr, width: 8
  wire :ex7_load_v
  wire :ex7_reload_addr, width: 8
  wire :ex7_reload_v
  wire :ex7_mcrfs
  wire :ex7_mcrfs_din
  wire :ex7_ram_done
  wire :ex7_ram_expo, width: 11
  wire :ex7_ram_frac, width: 53
  wire :ex7_ram_sign
  wire :ex7_record
  wire :ex7_record_din
  wire :ex7_record_v
  wire :ex7_ucode_preissue
  wire :ex7_ucode_preissue_din
  wire :ex8_b_den_flush
  wire :ex8_b_den_flush_din
  wire :ex8_cr, width: 4
  wire :ex8_cr_bf, width: 5
  wire :ex8_cr_val
  wire :ex8_ctl_si, width: 32
  wire :ex8_ctl_so, width: 32
  wire :ex8_fdivsqrt_start, width: 2
  wire :ex8_fdivsqrt_start_din, width: 2
  wire :ex9_fdivsqrt_start, width: 2
  wire :ex8_fp_enabled, width: 2
  wire :ex8_fpr_wr_dis
  wire :ex8_fpr_wr_dis_din
  wire :ex8_fpscr_move
  wire :ex8_fpscr_move_din
  wire :ex8_fu_unavail, width: 2
  wire :ex8_instr_frt, width: 6
  wire :ex8_instr_tid, width: 2
  wire :ex8_instr_v
  wire :ex8_instr_valid, width: 2
  wire :ex8_itag, width: 7
  wire :ex8_itag_si, width: 8
  wire :ex8_itag_so, width: 8
  wire :ex8_kill_wen
  wire :ex8_laddr_si, width: 18
  wire :ex8_laddr_so, width: 18
  wire :ex9_laddr_si, width: 9
  wire :ex9_laddr_so, width: 9
  wire :ex8_load_addr, width: 8
  wire :ex9_load_addr, width: 8
  wire :ex9_load_v
  wire :ex8_load_v
  wire :ex8_reload_addr, width: 8
  wire :ex8_reload_v
  wire :ex8_ram_data, width: 64
  wire :ex8_ram_done
  wire :ex8_ram_expo, width: 11
  wire :ex8_ram_frac, width: 53
  wire :ex8_ram_sign
  wire :ex8_record_v
  wire :ex8_ucode_preissue
  wire :ex8_ucode_preissue_din
  wire :ex9_ctl_si, width: 14
  wire :ex9_ctl_so, width: 14
  wire :ex9_instr_frt, width: 6
  wire :ex9_instr_tid, width: 2
  wire :ex9_instr_v
  wire :ex9_instr_valid, width: 2
  wire :ex9_kill_wen
  wire :force_t
  wire :fp_async_fex_d, width: 2
  wire :fp_async_fex_q, width: 2
  wire :fp_except_en_d, width: 2
  wire :fp_except_en_q, width: 2
  wire :fp_except_fex, width: 2
  wire :fp_except_fex_async, width: 2
  wire :fp_except_fx, width: 2
  wire :int_word_ldst
  wire :sign_ext_ldst
  wire :msr_fe0, width: 2
  wire :msr_fe1, width: 2
  wire :msr_fp, width: 2
  wire :fu_msr_fe0, width: 2
  wire :fu_msr_fe1, width: 2
  wire :fu_msr_fp, width: 2
  wire :msr_fp_act
  wire :msr_gs_q, width: 2
  wire :msr_pr_q, width: 2
  wire :msr_gs_d, width: 2
  wire :msr_pr_d, width: 2
  wire :pri_ex1, width: 6
  wire :ram_data_si, width: 65
  wire :ram_data_so, width: 65
  wire :perf_data_si, width: 35
  wire :perf_data_so, width: 35
  wire :event_bus_out_si, width: 8
  wire :event_bus_out_so, width: 8
  wire :ram_datav_si
  wire :ram_datav_so
  wire :rf0_instr_fra, width: 6
  wire :rf0_instr_frb, width: 6
  wire :rf0_instr_frc, width: 6
  wire :rf0_instr_frs, width: 6
  wire :rf0_instr_match
  wire :rf0_instr_tid_1hot, width: 4
  wire :rf1_instr_iss, width: 4
  wire :ex1_instr_iss, width: 4
  wire :ex2_instr_iss, width: 4
  wire :rf0_instr_valid, width: 4
  wire :dbg_group3_lat_si, width: 32
  wire :dbg_group3_lat_so, width: 32
  wire :rf0_tid, width: 2
  wire :ex0_fdiv
  wire :ex0_fdivs
  wire :ex0_fsqrt
  wire :ex0_fsqrts
  wire :sec_ex1, width: 12
  wire :sg_0
  wire :single_precision_ldst
  wire :slowspr_in_addr, width: 10
  wire :slowspr_in_data, width: 64
  wire :slowspr_in_done
  wire :slowspr_in_etid, width: 2
  wire :slowspr_in_rw
  wire :slowspr_in_val
  wire :slowspr_out_addr, width: 10
  wire :slowspr_out_data, width: 64
  wire :slowspr_out_done
  wire :slowspr_out_etid, width: 2
  wire :slowspr_out_rw
  wire :slowspr_out_val
  wire :slowspr_val_in_int
  wire :slowspr_data_in_int, width: 64
  wire :spare_unused, width: 48
  wire :spr_ctl_si, width: 15
  wire :spr_ctl_so, width: 15
  wire :spr_data_si, width: 64
  wire :spr_data_so, width: 64
  wire :st_ex1
  wire :event_en_d, width: 4
  wire :event_en_q, width: 4
  wire :event_count_mode_q, width: 3
  wire :unit_bus_in_t0, width: 15
  wire :unit_bus_in_t1, width: 15
  wire :event_bus_out_t0, width: 4
  wire :event_bus_out_t1, width: 4
  wire :t0_events, width: 15
  wire :t1_events, width: 15
  wire :instr_trace_mode_q
  wire :instr_trace_tid_q, width: 2
  wire :thold_0
  wire :thold_0_b
  wire :tihi
  wire :tiup
  wire :tilo
  wire :tidn
  wire :trace_data_in, width: 32
  wire :trace_data_out, width: 32
  wire :trg_group0, width: 12
  wire :trg_group1, width: 12
  wire :trg_group2, width: 12
  wire :trg_group3, width: 12
  wire :divsqrt_debug, width: 64
  wire :xu_ex0_flush, width: 4
  wire :xu_ex1_flush, width: 4
  wire :xu_ex2_flush, width: 4
  wire :xu_ex3_flush, width: 4
  wire :xu_ex4_flush, width: 4
  wire :xu_ex5_flush, width: 4
  wire :xu_ex6_flush, width: 4
  wire :xu_ex7_flush, width: 4
  wire :xu_ex8_flush, width: 4
  wire :xu_ex9_flush, width: 4
  wire :xu_rf0_flush, width: 4
  wire :ex6_divsqrt_v
  wire :ex6_divsqrt_v_suppress
  wire :ex5_divsqrt_v
  wire :ex5_any_cr_v
  wire :func_slp_sl_thold_0
  wire :func_slp_sl_force
  wire :func_slp_sl_thold_0_b
  wire :cfg_slat_d2clk
  wire :func_slat_lclk
  wire :abst_slat_lclk
  wire :cfg_slat_lclk
  wire :cp_flush_reg0_delay_lclkr
  wire :cp_flush_reg0_mpw1_b
  wire :cp_flush_reg0_mpw2_b
  wire :cp_flush_reg0_din
  wire :cp_flush_reg0_dout
  wire :cp_flush_reg1_delay_lclkr
  wire :cp_flush_reg1_mpw1_b
  wire :cp_flush_reg1_mpw2_b
  wire :cp_flush_reg1_din
  wire :cp_flush_reg1_dout
  wire :thold_reg_0_din, width: 3
  wire :thold_reg_0_q, width: 3
  wire :cfg_stg_scan_in, width: 2
  wire :cfg_stg_scan_out, width: 2
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_mpw2_b
  wire :act_lat_din, width: 8
  wire :act_lat_scout, width: 8
  wire :act_lat_dout, width: 8
  wire :ex0_iu_delay_lclkr
  wire :ex0_iu_mpw1_b
  wire :ex0_iu_mpw2_b
  wire :ex0_iu_din, width: 8
  wire :ex0_iu_scout, width: 8
  wire :ex0_iu_dout, width: 8
  wire :ex0_frt_delay_lclkr
  wire :ex0_frt_mpw1_b
  wire :ex0_frt_mpw2_b
  wire :ex0_frt_din, width: 24
  wire :ex0_frt_scout, width: 24
  wire :ex0_frt_dout, width: 24
  wire :ex1_iu_delay_lclkr
  wire :ex1_iu_mpw1_b
  wire :ex1_iu_mpw2_b
  wire :ex1_iu_din, width: 15
  wire :ex1_iu_scout, width: 15
  wire :ex1_iu_dout, width: 15
  wire :ex1_frt_delay_lclkr
  wire :ex1_frt_mpw1_b
  wire :ex1_frt_mpw2_b
  wire :ex1_frt_din, width: 30
  wire :ex1_frt_scout, width: 30
  wire :ex1_frt_dout, width: 30
  wire :ex1_instl_delay_lclkr
  wire :ex1_instl_mpw1_b
  wire :ex1_instl_mpw2_b
  wire :ex1_instl_scout, width: 32
  wire :ex1_instl_dout, width: 32
  wire :ex1_itagl_delay_lclkr
  wire :ex1_itagl_mpw1_b
  wire :ex1_itagl_mpw2_b
  wire :ex1_itagl_din, width: 14
  wire :ex1_itagl_dout, width: 14
  wire :ex1_crbf_delay_lclkr
  wire :ex1_crbf_mpw1_b
  wire :ex1_crbf_mpw2_b
  wire :ex1_crbf_din, width: 5
  wire :ex1_crbf_scout, width: 5
  wire :ex1_crbf_dout, width: 5
  wire :ex2_ctl_delay_lclkr
  wire :ex2_ctl_mpw1_b
  wire :ex2_ctl_mpw2_b
  wire :ex2_ctl_din, width: 21
  wire :ex2_ctl_scout, width: 21
  wire :ex2_ctl_dout, width: 21
  wire :ex2_frt_delay_lclkr
  wire :ex2_frt_mpw1_b
  wire :ex2_frt_mpw2_b
  wire :ex2_frt_scout, width: 6
  wire :ex2_frt_dout, width: 6
  wire :ex2_itagl_delay_lclkr
  wire :ex2_itagl_mpw1_b
  wire :ex2_itagl_mpw2_b
  wire :ex2_itagl_din, width: 16
  wire :ex2_itagl_dout, width: 16
  wire :ex2_crbf_delay_lclkr
  wire :ex2_crbf_mpw1_b
  wire :ex2_crbf_mpw2_b
  wire :ex2_crbf_scout, width: 5
  wire :ex2_crbf_dout, width: 5
  wire :ex3_ctlng_lat_delay_lclkr
  wire :ex3_ctlng_lat_mpw1_b
  wire :ex3_ctlng_lat_mpw2_b
  wire :ex3_ctlng_lat_din, width: 7
  wire :ex3_ctlng_lat_scout, width: 7
  wire :ex3_ctlng_lat_dout, width: 7
  wire :ex3_ctl_lat_delay_lclkr
  wire :ex3_ctl_lat_mpw1_b
  wire :ex3_ctl_lat_mpw2_b
  wire :ex3_ctl_lat_din, width: 24
  wire :ex3_ctl_lat_scout, width: 24
  wire :ex3_ctl_lat_dout, width: 24
  wire :ex3_stdv_lat_delay_lclkr
  wire :ex3_stdv_lat_mpw1_b
  wire :ex3_stdv_lat_mpw2_b
  wire :ex3_itagl_delay_lclkr
  wire :ex3_itagl_mpw1_b
  wire :ex3_itagl_mpw2_b
  wire :ex3_itagl_din, width: 16
  wire :ex3_itagl_dout, width: 16
  wire :ex3_crbf_delay_lclkr
  wire :ex3_crbf_mpw1_b
  wire :ex3_crbf_mpw2_b
  wire :ex3_crbf_scout, width: 5
  wire :ex3_crbf_dout, width: 5
  wire :ex4_ctl_delay_lclkr
  wire :ex4_ctl_mpw1_b
  wire :ex4_ctl_mpw2_b
  wire :ex4_ctl_din, width: 30
  wire :ex4_ctl_scout, width: 30
  wire :ex4_ctl_dout, width: 30
  wire :ex4_itagl_delay_lclkr
  wire :ex4_itagl_mpw1_b
  wire :ex4_itagl_mpw2_b
  wire :ex4_itagl_din, width: 16
  wire :ex4_itagl_dout, width: 16
  wire :ex4_crbf_delay_lclkr
  wire :ex4_crbf_mpw1_b
  wire :ex4_crbf_mpw2_b
  wire :ex4_crbf_scout, width: 5
  wire :ex4_crbf_dout, width: 5
  wire :ex5_ctl_lat_delay_lclkr
  wire :ex5_ctl_lat_mpw1_b
  wire :ex5_ctl_lat_mpw2_b
  wire :ex5_ctl_lat_din, width: 22
  wire :ex5_ctl_lat_dout, width: 22
  wire :ex5_itagl_delay_lclkr
  wire :ex5_itagl_mpw1_b
  wire :ex5_itagl_mpw2_b
  wire :ex5_itagl_din, width: 17
  wire :ex5_itagl_dout, width: 17
  wire :ex5_crbf_delay_lclkr
  wire :ex5_crbf_mpw1_b
  wire :ex5_crbf_mpw2_b
  wire :ex5_crbf_scout, width: 5
  wire :ex5_crbf_dout, width: 5
  wire :ex6_ctl_delay_lclkr
  wire :ex6_ctl_mpw1_b
  wire :ex6_ctl_mpw2_b
  wire :ex6_ctl_din, width: 21
  wire :ex6_ctl_scout, width: 21
  wire :ex6_ctl_dout, width: 21
  wire :ex6_itagl_delay_lclkr
  wire :ex6_itagl_mpw1_b
  wire :ex6_itagl_mpw2_b
  wire :ex6_itagl_din, width: 17
  wire :ex6_itagl_dout, width: 17
  wire :ex6_crbf_delay_lclkr
  wire :ex6_crbf_mpw1_b
  wire :ex6_crbf_mpw2_b
  wire :ex6_crbf_din, width: 9
  wire :ex6_crbf_scout, width: 9
  wire :ex6_crbf_dout, width: 9
  wire :ex7_ctl_delay_lclkr
  wire :ex7_ctl_mpw1_b
  wire :ex7_ctl_mpw2_b
  wire :ex7_ctl_din, width: 23
  wire :ex7_ctl_scout, width: 23
  wire :ex7_ctl_dout, width: 23
  wire :ex7_itagl_delay_lclkr
  wire :ex7_itagl_mpw1_b
  wire :ex7_itagl_mpw2_b
  wire :ex7_itagl_din, width: 18
  wire :ex7_itagl_dout, width: 18
  wire :ex7_la_delay_lclkr
  wire :ex7_la_mpw1_b
  wire :ex7_la_mpw2_b
  wire :ex7_la_din, width: 18
  wire :ex7_la_dout, width: 18
  wire :ex7_crbf_delay_lclkr
  wire :ex7_crbf_mpw1_b
  wire :ex7_crbf_mpw2_b
  wire :ex7_crbf_din, width: 9
  wire :ex7_crbf_scout, width: 9
  wire :ex7_crbf_dout, width: 9
  wire :ex8_ctl_delay_lclkr
  wire :ex8_ctl_mpw1_b
  wire :ex8_ctl_mpw2_b
  wire :ex8_ctl_din, width: 32
  wire :ex8_ctl_scout, width: 32
  wire :ex8_ctl_dout, width: 32
  wire :ex8_itagl_delay_lclkr
  wire :ex8_itagl_mpw1_b
  wire :ex8_itagl_mpw2_b
  wire :ex8_itagl_din, width: 8
  wire :ex8_itagl_dout, width: 8
  wire :ex8_la_delay_lclkr
  wire :ex8_la_mpw1_b
  wire :ex8_la_mpw2_b
  wire :ex8_la_din, width: 18
  wire :ex8_la_dout, width: 18
  wire :ex9_ctl_delay_lclkr
  wire :ex9_ctl_mpw1_b
  wire :ex9_ctl_mpw2_b
  wire :ex9_ctl_din, width: 14
  wire :ex9_ctl_scout, width: 14
  wire :ex9_ctl_dout, width: 14
  wire :ex9_la_delay_lclkr
  wire :ex9_la_mpw1_b
  wire :ex9_la_mpw2_b
  wire :ex9_la_din, width: 9
  wire :ex9_la_dout, width: 9
  wire :axu_ex_delay_lclkr
  wire :axu_ex_mpw1_b
  wire :axu_ex_mpw2_b
  wire :axu_ex_din, width: 4
  wire :axu_ex_scout, width: 4
  wire :axu_ex_dout, width: 4
  wire :fu_parity_recovery_delay_lclkr, width: 10
  wire :fu_parity_recovery_ex3_instr_v, width: 2
  wire :spr_ctl_delay_lclkr
  wire :spr_ctl_mpw1_b
  wire :spr_ctl_mpw2_b
  wire :spr_ctl_din, width: 15
  wire :spr_ctl_scout, width: 15
  wire :spr_ctl_dout, width: 15
  wire :spr_data_delay_lclkr
  wire :spr_data_mpw1_b
  wire :spr_data_mpw2_b
  wire :spr_data_scout, width: 64
  wire :axucr0_lat_delay_lclkr
  wire :axucr0_lat_mpw1_b
  wire :axucr0_lat_mpw2_b
  wire :axucr0_lat_scout, width: 4
  wire :axucr0_lat_dout, width: 4
  wire :a0esr_lat_delay_lclkr
  wire :a0esr_lat_mpw1_b
  wire :a0esr_lat_mpw2_b
  wire :a0esr_lat_scout, width: 32
  wire :ex8_ram_lat_delay_lclkr
  wire :ex8_ram_lat_mpw1_b
  wire :ex8_ram_lat_mpw2_b
  wire :ex8_ram_lat_din, width: 65
  wire :ex8_ram_lat_scout, width: 65
  wire :ex8_ram_lat_dout, width: 65
  wire :ex8_ramv_lat_delay_lclkr
  wire :ex8_ramv_lat_mpw1_b
  wire :ex8_ramv_lat_mpw2_b
  wire :ex8_ramv_lat_scout
  wire :event_mux_t0_select_bits, width: 16
  wire :event_mux_t0_event_bus_out, width: 4
  wire :event_bus_out_lat_delay_lclkr
  wire :event_bus_out_lat_mpw1_b
  wire :event_bus_out_lat_mpw2_b
  wire :event_bus_out_lat_dout, width: 8
  wire :perf_data_delay_lclkr
  wire :perf_data_mpw1_b
  wire :perf_data_mpw2_b
  wire :perf_data_din, width: 35
  wire :perf_data_dout, width: 35
  wire :dbg_group3_lat_delay_lclkr
  wire :dbg_group3_lat_mpw1_b
  wire :dbg_group3_lat_mpw2_b
  wire :dbg_group3_lat_dout, width: 32
  wire :dbgmux_dbg_group0, width: 32
  wire :dbgmux_dbg_group1, width: 32
  wire :dbgmux_dbg_group2, width: 32
  wire :dbgmux_dbg_group3, width: 32
  wire :dbgmux_trace_data_out, width: 32
  wire :dbgmux_coretrace_ctrls_out, width: 4
  wire :dbg0_data_delay_lclkr
  wire :dbg0_data_mpw1_b
  wire :dbg0_data_mpw2_b
  wire :dbg0_data_din, width: 68
  wire :dbg0_data_scout, width: 68
  wire :dbg0_data_dout, width: 68
  wire :dbg1_data_delay_lclkr
  wire :dbg1_data_mpw1_b
  wire :dbg1_data_mpw2_b
  wire :dbg1_data_scout, width: 5
  wire :dbg1_data_dout, width: 5
  wire :xu_rf0_flush_2_0, width: 3
  wire :xu_rf0_flush_3_3
  wire :xu_ex0_flush_2_0, width: 3
  wire :xu_ex0_flush_3_3
  wire :xu_ex1_flush_2_0, width: 3
  wire :xu_ex1_flush_3_3
  wire :xu_ex2_flush_2_0, width: 3
  wire :xu_ex2_flush_3_3
  wire :xu_ex3_flush_2_0, width: 3
  wire :xu_ex3_flush_3_3
  wire :xu_ex4_flush_2_0, width: 3
  wire :xu_ex4_flush_3_3
  wire :xu_ex5_flush_2_0, width: 3
  wire :xu_ex5_flush_3_3
  wire :xu_ex6_flush_2_0, width: 3
  wire :xu_ex6_flush_3_3
  wire :xu_ex7_flush_2_0, width: 3
  wire :xu_ex7_flush_3_3
  wire :xu_ex8_flush_2_0, width: 3
  wire :xu_ex8_flush_3_3
  wire :xu_ex9_flush_2_0, width: 3
  wire :xu_ex9_flush_3_3
  wire :ex1_tid_0_0
  wire :ex1_fdivsqrt_start_0_0
  wire :ex1_fdivsqrt_start_1_1
  wire :ex1_mtfsb_bt_0_0
  wire :ex1_mtfsb_bt_1_1
  wire :ex1_mtfsb_bt_2_2
  wire :ex1_mtfsb_bt_3_3
  wire :ex1_mtfs_bf_0_0
  wire :ex1_mtfs_bf_1_1
  wire :ex1_mtfs_bf_2_2
  wire :ex1_mtfs_bf_3_3
  wire :ex1_mtfs_bf_4_4
  wire :ex1_mtfs_bf_5_5
  wire :ex1_mtfs_bf_6_6
  wire :ex1_mtfs_bf_7_7
  wire :ex1_mcrfs_bfa_0_0
  wire :ex1_mcrfs_bfa_1_1
  wire :ex1_mcrfs_bfa_2_2
  wire :ex1_mcrfs_bfa_3_3
  wire :ex1_mcrfs_bfa_4_4
  wire :ex1_mcrfs_bfa_5_5
  wire :ex1_mcrfs_bfa_6_6
  wire :ex1_mcrfs_bfa_7_7
  wire :ex1_fpscr_nib_mask_0_0
  wire :ex1_fpscr_nib_mask_8_1, width: 8
  wire :f_dcd_ex1_sign_ctl_b_0_0
  wire :f_dcd_ex1_sign_ctl_b_1_1
  wire :ex5_instr_tid_0_0
  wire :ex5_instr_tid_1_1
  wire :ex5_instr_valid_din_0_0
  wire :ex5_instr_valid_din_1_1
  wire :ex5_instr_valid_din_2_2
  wire :ex5_instr_valid_din_3_3
  wire :ex6_instr_tid_0_0
  wire :ex6_instr_tid_1_1
  wire :ex6_iflush_b_0_0
  wire :ex6_iflush_b_1_1
  wire :ex6_iflush_b_2_2
  wire :ex6_iflush_b_3_3
  wire :ex6_instr_valid_0_0
  wire :ex6_instr_valid_1_1
  wire :ex6_instr_valid_2_2
  wire :ex6_instr_valid_3_3
  wire :ex6_instr_valid_din_0_0
  wire :ex6_instr_valid_din_1_1
  wire :ex6_instr_valid_din_2_2
  wire :ex6_instr_valid_din_3_3
  wire :ex6_instr_bypval_0_0
  wire :ex6_instr_bypval_1_1
  wire :ex6_instr_bypval_2_2
  wire :ex6_instr_bypval_3_3
  wire :ex7_instr_tid_0_0
  wire :ex7_instr_tid_1_1
  wire :ex7_instr_v_din_0_0
  wire :ex7_instr_v_din_1_1
  wire :ex5_cr_or_divsqrt_v_0_0
  wire :ex5_cr_or_divsqrt_v_1_1
  wire :fp_except_fx_0_0
  wire :fp_except_fx_1_1
  wire :fp_except_fex_0_0
  wire :fp_except_fex_1_1
  wire :fp_except_fex_async_0_0
  wire :fp_except_fex_async_1_1
  wire :spare_unused_4_0, width: 5
  wire :spare_unused_16_5, width: 12
  wire :spare_unused_17_17
  wire :spare_unused_19_18, width: 2
  wire :spare_unused_21_20, width: 2
  wire :spare_unused_23_22, width: 2
  wire :spare_unused_25_24, width: 2
  wire :spare_unused_34_27, width: 8
  wire :spare_unused_35_35
  wire :spare_unused_38_36, width: 3
  wire :spare_unused_42_39, width: 4
  wire :spare_unused_43_43
  wire :spare_unused_47_44, width: 4
  wire :slowspr_data_out_int_31_0, width: 32
  wire :slowspr_data_out_int_63_32, width: 32
  wire :slowspr_data_out_31_0, width: 32
  wire :slowspr_data_out_63_32, width: 32
  wire :ex8_ram_data_51_0, width: 52
  wire :ex8_ram_data_62_52, width: 11
  wire :evnt_axu_instr_cmt_0_0
  wire :evnt_axu_instr_cmt_1_1
  wire :evnt_axu_cr_cmt_0_0
  wire :evnt_axu_cr_cmt_1_1
  wire :evnt_axu_idle_0_0
  wire :evnt_axu_idle_1_1
  wire :evnt_denrm_flush_0_0
  wire :evnt_denrm_flush_1_1
  wire :evnt_uc_instr_cmt_0_0
  wire :evnt_uc_instr_cmt_1_1
  wire :evnt_div_sqrt_ip_0_0
  wire :evnt_div_sqrt_ip_1_1
  wire :event_en_d_1_0, width: 2
  wire :event_en_d_3_2, width: 2
  wire :event_bus_d_3_0, width: 4
  wire :dbg_group2_1_0, width: 2
  wire :dbg_group2_7_2, width: 6
  wire :dbg_group2_11_8, width: 4
  wire :dbg_group2_15_12, width: 4
  wire :dbg_group2_19_16, width: 4
  wire :dbg_group2_23_20, width: 4
  wire :dbg_group2_27_24, width: 4
  wire :dbg_group2_31_28, width: 4
  wire :dbg_group2_63_32, width: 32
  wire :dbg_group3_31_0, width: 32

  instance :cp_flush_reg0, TriRlmlatchP
  port :vdd => [:cp_flush_reg0, :vd]
  port :gnd => [:cp_flush_reg0, :gd]
  port :clk => [:cp_flush_reg0, :clk]
  port :rst => [:cp_flush_reg0, :rst]
  port :tihi => [:cp_flush_reg0, :act]
  port :force_t => [:cp_flush_reg0, :force_t]
  port :thold_0_b => [:cp_flush_reg0, :thold_b]
  port :tiup => [:cp_flush_reg0, :d_mode]
  port :sg_0 => [:cp_flush_reg0, :sg]
  port :cp_flush_reg0_delay_lclkr => [:cp_flush_reg0, :delay_lclkr]
  port :cp_flush_reg0_mpw1_b => [:cp_flush_reg0, :mpw1_b]
  port :cp_flush_reg0_mpw2_b => [:cp_flush_reg0, :mpw2_b]
  port :cp_flush_reg0_si => [:cp_flush_reg0, :scin]
  port :cp_flush_reg0_din => [:cp_flush_reg0, :din]
  port [:cp_flush_reg0, :scout] => :cp_flush_reg0_so
  port [:cp_flush_reg0, :dout] => :cp_flush_reg0_dout

  instance :cp_flush_reg1, TriRlmlatchP
  port :vdd => [:cp_flush_reg1, :vd]
  port :gnd => [:cp_flush_reg1, :gd]
  port :clk => [:cp_flush_reg1, :clk]
  port :rst => [:cp_flush_reg1, :rst]
  port :tihi => [:cp_flush_reg1, :act]
  port :force_t => [:cp_flush_reg1, :force_t]
  port :thold_0_b => [:cp_flush_reg1, :thold_b]
  port :tiup => [:cp_flush_reg1, :d_mode]
  port :sg_0 => [:cp_flush_reg1, :sg]
  port :cp_flush_reg1_delay_lclkr => [:cp_flush_reg1, :delay_lclkr]
  port :cp_flush_reg1_mpw1_b => [:cp_flush_reg1, :mpw1_b]
  port :cp_flush_reg1_mpw2_b => [:cp_flush_reg1, :mpw2_b]
  port :cp_flush_reg1_si => [:cp_flush_reg1, :scin]
  port :cp_flush_reg1_din => [:cp_flush_reg1, :din]
  port [:cp_flush_reg1, :scout] => :cp_flush_reg1_so
  port [:cp_flush_reg1, :dout] => :cp_flush_reg1_dout

  instance :thold_reg_0, TriPlat12
  port :vdd => [:thold_reg_0, :vd]
  port :gnd => [:thold_reg_0, :gd]
  port :clk => [:thold_reg_0, :clk]
  port :rst => [:thold_reg_0, :rst]
  port :flush => [:thold_reg_0, :flush]
  port :thold_reg_0_din => [:thold_reg_0, :din]
  port [:thold_reg_0, :q] => :thold_reg_0_q

  instance :sg_reg_0, TriPlat28
  port :vdd => [:sg_reg_0, :vd]
  port :gnd => [:sg_reg_0, :gd]
  port :clk => [:sg_reg_0, :clk]
  port :rst => [:sg_reg_0, :rst]
  port :flush => [:sg_reg_0, :flush]
  port :sg_1 => [:sg_reg_0, :din]
  port [:sg_reg_0, :q] => :sg_0

  instance :lcbor_0, TriLcbor
  port :clkoff_b => [:lcbor_0, :clkoff_b]
  port :thold_0 => [:lcbor_0, :thold]
  port :sg_0 => [:lcbor_0, :sg]
  port :act_dis => [:lcbor_0, :act_dis]
  port [:lcbor_0, :force_t] => :force_t
  port [:lcbor_0, :thold_b] => :thold_0_b

  instance :cfg_sl_lcbor_0, TriLcbor
  port :clkoff_b => [:cfg_sl_lcbor_0, :clkoff_b]
  port :cfg_sl_thold_0 => [:cfg_sl_lcbor_0, :thold]
  port :sg_0 => [:cfg_sl_lcbor_0, :sg]
  port :act_dis => [:cfg_sl_lcbor_0, :act_dis]
  port [:cfg_sl_lcbor_0, :force_t] => :cfg_sl_force
  port [:cfg_sl_lcbor_0, :thold_b] => :cfg_sl_thold_0_b

  instance :func_slp_sl_lcbor_0, TriLcbor
  port :clkoff_b => [:func_slp_sl_lcbor_0, :clkoff_b]
  port :func_slp_sl_thold_0 => [:func_slp_sl_lcbor_0, :thold]
  port :sg_0 => [:func_slp_sl_lcbor_0, :sg]
  port :act_dis => [:func_slp_sl_lcbor_0, :act_dis]
  port [:func_slp_sl_lcbor_0, :force_t] => :func_slp_sl_force
  port [:func_slp_sl_lcbor_0, :thold_b] => :func_slp_sl_thold_0_b

  instance :cfg_stg, TriSlatScan
  port :vdd => [:cfg_stg, :vd]
  port :gnd => [:cfg_stg, :gd]
  port :cfg_slat_d2clk => [:cfg_stg, :dclk]
  port :cfg_slat_lclk => [:cfg_stg, :lclk]
  port :cfg_stg_scan_in => [:cfg_stg, :scan_in]
  port [:cfg_stg, :scan_out] => :cfg_stg_scan_out

  instance :act_lat, TriRlmregP16
  port :vdd => [:act_lat, :vd]
  port :gnd => [:act_lat, :gd]
  port :clk => [:act_lat, :clk]
  port :rst => [:act_lat, :rst]
  port :tihi => [:act_lat, :act]
  port :force_t => [:act_lat, :force_t]
  port :thold_0_b => [:act_lat, :thold_b]
  port :tiup => [:act_lat, :d_mode]
  port :sg_0 => [:act_lat, :sg]
  port :act_lat_delay_lclkr => [:act_lat, :delay_lclkr]
  port :act_lat_mpw1_b => [:act_lat, :mpw1_b]
  port :act_lat_mpw2_b => [:act_lat, :mpw2_b]
  port :act_lat_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_lat_scout
  port [:act_lat, :dout] => :act_lat_dout

  instance :ex0_iu, TriRlmregP16
  port :vdd => [:ex0_iu, :vd]
  port :gnd => [:ex0_iu, :gd]
  port :clk => [:ex0_iu, :clk]
  port :rst => [:ex0_iu, :rst]
  port :tihi => [:ex0_iu, :act]
  port :force_t => [:ex0_iu, :force_t]
  port :thold_0_b => [:ex0_iu, :thold_b]
  port :tiup => [:ex0_iu, :d_mode]
  port :sg_0 => [:ex0_iu, :sg]
  port :ex0_iu_delay_lclkr => [:ex0_iu, :delay_lclkr]
  port :ex0_iu_mpw1_b => [:ex0_iu, :mpw1_b]
  port :ex0_iu_mpw2_b => [:ex0_iu, :mpw2_b]
  port :ex0_iu_si => [:ex0_iu, :scin]
  port :ex0_iu_din => [:ex0_iu, :din]
  port [:ex0_iu, :scout] => :ex0_iu_scout
  port [:ex0_iu, :dout] => :ex0_iu_dout

  instance :ex0_frt, TriRlmregP66
  port :vdd => [:ex0_frt, :vd]
  port :gnd => [:ex0_frt, :gd]
  port :clk => [:ex0_frt, :clk]
  port :rst => [:ex0_frt, :rst]
  port :msr_fp_act => [:ex0_frt, :act]
  port :force_t => [:ex0_frt, :force_t]
  port :thold_0_b => [:ex0_frt, :thold_b]
  port :tiup => [:ex0_frt, :d_mode]
  port :sg_0 => [:ex0_frt, :sg]
  port :ex0_frt_delay_lclkr => [:ex0_frt, :delay_lclkr]
  port :ex0_frt_mpw1_b => [:ex0_frt, :mpw1_b]
  port :ex0_frt_mpw2_b => [:ex0_frt, :mpw2_b]
  port :ex0_frt_si => [:ex0_frt, :scin]
  port :ex0_frt_din => [:ex0_frt, :din]
  port [:ex0_frt, :scout] => :ex0_frt_scout
  port [:ex0_frt, :dout] => :ex0_frt_dout

  instance :ex1_iu, TriRlmregP159
  port :vdd => [:ex1_iu, :vd]
  port :gnd => [:ex1_iu, :gd]
  port :clk => [:ex1_iu, :clk]
  port :rst => [:ex1_iu, :rst]
  port :tihi => [:ex1_iu, :act]
  port :force_t => [:ex1_iu, :force_t]
  port :thold_0_b => [:ex1_iu, :thold_b]
  port :tiup => [:ex1_iu, :d_mode]
  port :sg_0 => [:ex1_iu, :sg]
  port :ex1_iu_delay_lclkr => [:ex1_iu, :delay_lclkr]
  port :ex1_iu_mpw1_b => [:ex1_iu, :mpw1_b]
  port :ex1_iu_mpw2_b => [:ex1_iu, :mpw2_b]
  port :ex1_iu_si => [:ex1_iu, :scin]
  port :ex1_iu_din => [:ex1_iu, :din]
  port [:ex1_iu, :scout] => :ex1_iu_scout
  port [:ex1_iu, :dout] => :ex1_iu_dout

  instance :ex1_frt, TriRlmregP69
  port :vdd => [:ex1_frt, :vd]
  port :gnd => [:ex1_frt, :gd]
  port :clk => [:ex1_frt, :clk]
  port :rst => [:ex1_frt, :rst]
  port :ex1_instr_act => [:ex1_frt, :act]
  port :force_t => [:ex1_frt, :force_t]
  port :thold_0_b => [:ex1_frt, :thold_b]
  port :tiup => [:ex1_frt, :d_mode]
  port :sg_0 => [:ex1_frt, :sg]
  port :ex1_frt_delay_lclkr => [:ex1_frt, :delay_lclkr]
  port :ex1_frt_mpw1_b => [:ex1_frt, :mpw1_b]
  port :ex1_frt_mpw2_b => [:ex1_frt, :mpw2_b]
  port :ex1_frt_si => [:ex1_frt, :scin]
  port :ex1_frt_din => [:ex1_frt, :din]
  port [:ex1_frt, :scout] => :ex1_frt_scout
  port [:ex1_frt, :dout] => :ex1_frt_dout

  instance :ex1_instl, TriRlmregP26
  port :vdd => [:ex1_instl, :vd]
  port :gnd => [:ex1_instl, :gd]
  port :clk => [:ex1_instl, :clk]
  port :rst => [:ex1_instl, :rst]
  port :ex1_instr_act => [:ex1_instl, :act]
  port :force_t => [:ex1_instl, :force_t]
  port :thold_0_b => [:ex1_instl, :thold_b]
  port :tiup => [:ex1_instl, :d_mode]
  port :sg_0 => [:ex1_instl, :sg]
  port :ex1_instl_delay_lclkr => [:ex1_instl, :delay_lclkr]
  port :ex1_instl_mpw1_b => [:ex1_instl, :mpw1_b]
  port :ex1_instl_mpw2_b => [:ex1_instl, :mpw2_b]
  port :ex1_instl_si => [:ex1_instl, :scin]
  port :rv_axu0_ex0_instr => [:ex1_instl, :din]
  port [:ex1_instl, :scout] => :ex1_instl_scout
  port [:ex1_instl, :dout] => :ex1_instl_dout

  instance :ex1_itagl, TriRlmregP54
  port :vdd => [:ex1_itagl, :vd]
  port :gnd => [:ex1_itagl, :gd]
  port :clk => [:ex1_itagl, :clk]
  port :rst => [:ex1_itagl, :rst]
  port :tihi => [:ex1_itagl, :act]
  port :force_t => [:ex1_itagl, :force_t]
  port :thold_0_b => [:ex1_itagl, :thold_b]
  port :tiup => [:ex1_itagl, :d_mode]
  port :sg_0 => [:ex1_itagl, :sg]
  port :ex1_itagl_delay_lclkr => [:ex1_itagl, :delay_lclkr]
  port :ex1_itagl_mpw1_b => [:ex1_itagl, :mpw1_b]
  port :ex1_itagl_mpw2_b => [:ex1_itagl, :mpw2_b]
  port :ex1_itag_si => [:ex1_itagl, :scin]
  port :ex1_itagl_din => [:ex1_itagl, :din]
  port [:ex1_itagl, :scout] => :ex1_itag_so
  port [:ex1_itagl, :dout] => :ex1_itagl_dout

  instance :ex1_crbf, TriRlmregP19
  port :vdd => [:ex1_crbf, :vd]
  port :gnd => [:ex1_crbf, :gd]
  port :clk => [:ex1_crbf, :clk]
  port :rst => [:ex1_crbf, :rst]
  port :tihi => [:ex1_crbf, :act]
  port :force_t => [:ex1_crbf, :force_t]
  port :thold_0_b => [:ex1_crbf, :thold_b]
  port :tiup => [:ex1_crbf, :d_mode]
  port :sg_0 => [:ex1_crbf, :sg]
  port :ex1_crbf_delay_lclkr => [:ex1_crbf, :delay_lclkr]
  port :ex1_crbf_mpw1_b => [:ex1_crbf, :mpw1_b]
  port :ex1_crbf_mpw2_b => [:ex1_crbf, :mpw2_b]
  port :ex1_crbf_si => [:ex1_crbf, :scin]
  port :ex1_crbf_din => [:ex1_crbf, :din]
  port [:ex1_crbf, :scout] => :ex1_crbf_scout
  port [:ex1_crbf, :dout] => :ex1_crbf_dout

  instance :ex2_ctl, TriRlmregP67
  port :vdd => [:ex2_ctl, :vd]
  port :gnd => [:ex2_ctl, :gd]
  port :clk => [:ex2_ctl, :clk]
  port :rst => [:ex2_ctl, :rst]
  port :tiup => [:ex2_ctl, :act]
  port :force_t => [:ex2_ctl, :force_t]
  port :thold_0_b => [:ex2_ctl, :thold_b]
  port :tiup => [:ex2_ctl, :d_mode]
  port :sg_0 => [:ex2_ctl, :sg]
  port :ex2_ctl_delay_lclkr => [:ex2_ctl, :delay_lclkr]
  port :ex2_ctl_mpw1_b => [:ex2_ctl, :mpw1_b]
  port :ex2_ctl_mpw2_b => [:ex2_ctl, :mpw2_b]
  port :ex2_ctl_si => [:ex2_ctl, :scin]
  port :ex2_ctl_din => [:ex2_ctl, :din]
  port [:ex2_ctl, :scout] => :ex2_ctl_scout
  port [:ex2_ctl, :dout] => :ex2_ctl_dout

  instance :ex2_frt, TriRlmregP3
  port :vdd => [:ex2_frt, :vd]
  port :gnd => [:ex2_frt, :gd]
  port :clk => [:ex2_frt, :clk]
  port :rst => [:ex2_frt, :rst]
  port :ex1_v => [:ex2_frt, :act]
  port :force_t => [:ex2_frt, :force_t]
  port :thold_0_b => [:ex2_frt, :thold_b]
  port :tiup => [:ex2_frt, :d_mode]
  port :sg_0 => [:ex2_frt, :sg]
  port :ex2_frt_delay_lclkr => [:ex2_frt, :delay_lclkr]
  port :ex2_frt_mpw1_b => [:ex2_frt, :mpw1_b]
  port :ex2_frt_mpw2_b => [:ex2_frt, :mpw2_b]
  port :ex2_frt_si => [:ex2_frt, :scin]
  port :ex1_instr_frt => [:ex2_frt, :din]
  port [:ex2_frt, :scout] => :ex2_frt_scout
  port [:ex2_frt, :dout] => :ex2_frt_dout

  instance :ex2_itagl, TriRlmregP47
  port :vdd => [:ex2_itagl, :vd]
  port :gnd => [:ex2_itagl, :gd]
  port :clk => [:ex2_itagl, :clk]
  port :rst => [:ex2_itagl, :rst]
  port :tihi => [:ex2_itagl, :act]
  port :force_t => [:ex2_itagl, :force_t]
  port :thold_0_b => [:ex2_itagl, :thold_b]
  port :tiup => [:ex2_itagl, :d_mode]
  port :sg_0 => [:ex2_itagl, :sg]
  port :ex2_itagl_delay_lclkr => [:ex2_itagl, :delay_lclkr]
  port :ex2_itagl_mpw1_b => [:ex2_itagl, :mpw1_b]
  port :ex2_itagl_mpw2_b => [:ex2_itagl, :mpw2_b]
  port :ex2_itag_si => [:ex2_itagl, :scin]
  port :ex2_itagl_din => [:ex2_itagl, :din]
  port [:ex2_itagl, :scout] => :ex2_itag_so
  port [:ex2_itagl, :dout] => :ex2_itagl_dout

  instance :ex2_crbf, TriRlmregP19
  port :vdd => [:ex2_crbf, :vd]
  port :gnd => [:ex2_crbf, :gd]
  port :clk => [:ex2_crbf, :clk]
  port :rst => [:ex2_crbf, :rst]
  port :tihi => [:ex2_crbf, :act]
  port :force_t => [:ex2_crbf, :force_t]
  port :thold_0_b => [:ex2_crbf, :thold_b]
  port :tiup => [:ex2_crbf, :d_mode]
  port :sg_0 => [:ex2_crbf, :sg]
  port :ex2_crbf_delay_lclkr => [:ex2_crbf, :delay_lclkr]
  port :ex2_crbf_mpw1_b => [:ex2_crbf, :mpw1_b]
  port :ex2_crbf_mpw2_b => [:ex2_crbf, :mpw2_b]
  port :ex2_crbf_si => [:ex2_crbf, :scin]
  port :ex1_cr_bf => [:ex2_crbf, :din]
  port [:ex2_crbf, :scout] => :ex2_crbf_scout
  port [:ex2_crbf, :dout] => :ex2_crbf_dout

  instance :ex3_ctlng_lat, TriRlmregP31
  port :vdd => [:ex3_ctlng_lat, :vd]
  port :gnd => [:ex3_ctlng_lat, :gd]
  port :clk => [:ex3_ctlng_lat, :clk]
  port :rst => [:ex3_ctlng_lat, :rst]
  port :tiup => [:ex3_ctlng_lat, :act]
  port :force_t => [:ex3_ctlng_lat, :force_t]
  port :thold_0_b => [:ex3_ctlng_lat, :thold_b]
  port :tiup => [:ex3_ctlng_lat, :d_mode]
  port :sg_0 => [:ex3_ctlng_lat, :sg]
  port :ex3_ctlng_lat_delay_lclkr => [:ex3_ctlng_lat, :delay_lclkr]
  port :ex3_ctlng_lat_mpw1_b => [:ex3_ctlng_lat, :mpw1_b]
  port :ex3_ctlng_lat_mpw2_b => [:ex3_ctlng_lat, :mpw2_b]
  port :ex3_ctlng_si => [:ex3_ctlng_lat, :scin]
  port :ex3_ctlng_lat_din => [:ex3_ctlng_lat, :din]
  port [:ex3_ctlng_lat, :scout] => :ex3_ctlng_lat_scout
  port [:ex3_ctlng_lat, :dout] => :ex3_ctlng_lat_dout

  instance :ex3_ctl_lat, TriRlmregP66
  port :vdd => [:ex3_ctl_lat, :vd]
  port :gnd => [:ex3_ctl_lat, :gd]
  port :clk => [:ex3_ctl_lat, :clk]
  port :rst => [:ex3_ctl_lat, :rst]
  port :ex2_axu_v => [:ex3_ctl_lat, :act]
  port :force_t => [:ex3_ctl_lat, :force_t]
  port :thold_0_b => [:ex3_ctl_lat, :thold_b]
  port :tiup => [:ex3_ctl_lat, :d_mode]
  port :sg_0 => [:ex3_ctl_lat, :sg]
  port :ex3_ctl_lat_delay_lclkr => [:ex3_ctl_lat, :delay_lclkr]
  port :ex3_ctl_lat_mpw1_b => [:ex3_ctl_lat, :mpw1_b]
  port :ex3_ctl_lat_mpw2_b => [:ex3_ctl_lat, :mpw2_b]
  port :ex3_ctl_si => [:ex3_ctl_lat, :scin]
  port :ex3_ctl_lat_din => [:ex3_ctl_lat, :din]
  port [:ex3_ctl_lat, :scout] => :ex3_ctl_lat_scout
  port [:ex3_ctl_lat, :dout] => :ex3_ctl_lat_dout

  instance :ex3_stdv_lat, TriRlmregP29
  port :vdd => [:ex3_stdv_lat, :vd]
  port :gnd => [:ex3_stdv_lat, :gd]
  port :clk => [:ex3_stdv_lat, :clk]
  port :rst => [:ex3_stdv_lat, :rst]
  port :tihi => [:ex3_stdv_lat, :act]
  port :force_t => [:ex3_stdv_lat, :force_t]
  port :thold_0_b => [:ex3_stdv_lat, :thold_b]
  port :tiup => [:ex3_stdv_lat, :d_mode]
  port :sg_0 => [:ex3_stdv_lat, :sg]
  port :ex3_stdv_lat_delay_lclkr => [:ex3_stdv_lat, :delay_lclkr]
  port :ex3_stdv_lat_mpw1_b => [:ex3_stdv_lat, :mpw1_b]
  port :ex3_stdv_lat_mpw2_b => [:ex3_stdv_lat, :mpw2_b]
  port :ex3_stdv_si => [:ex3_stdv_lat, :scin]
  port :ex2_str_valid => [:ex3_stdv_lat, :din]
  port [:ex3_stdv_lat, :scout] => :ex3_stdv_so
  port [:ex3_stdv_lat, :dout] => :ex3_store_v

  instance :ex3_itagl, TriRlmregP47
  port :vdd => [:ex3_itagl, :vd]
  port :gnd => [:ex3_itagl, :gd]
  port :clk => [:ex3_itagl, :clk]
  port :rst => [:ex3_itagl, :rst]
  port :tihi => [:ex3_itagl, :act]
  port :force_t => [:ex3_itagl, :force_t]
  port :thold_0_b => [:ex3_itagl, :thold_b]
  port :tiup => [:ex3_itagl, :d_mode]
  port :sg_0 => [:ex3_itagl, :sg]
  port :ex3_itagl_delay_lclkr => [:ex3_itagl, :delay_lclkr]
  port :ex3_itagl_mpw1_b => [:ex3_itagl, :mpw1_b]
  port :ex3_itagl_mpw2_b => [:ex3_itagl, :mpw2_b]
  port :ex3_itag_si => [:ex3_itagl, :scin]
  port :ex3_itagl_din => [:ex3_itagl, :din]
  port [:ex3_itagl, :scout] => :ex3_itag_so
  port [:ex3_itagl, :dout] => :ex3_itagl_dout

  instance :ex3_crbf, TriRlmregP19
  port :vdd => [:ex3_crbf, :vd]
  port :gnd => [:ex3_crbf, :gd]
  port :clk => [:ex3_crbf, :clk]
  port :rst => [:ex3_crbf, :rst]
  port :tihi => [:ex3_crbf, :act]
  port :force_t => [:ex3_crbf, :force_t]
  port :thold_0_b => [:ex3_crbf, :thold_b]
  port :tiup => [:ex3_crbf, :d_mode]
  port :sg_0 => [:ex3_crbf, :sg]
  port :ex3_crbf_delay_lclkr => [:ex3_crbf, :delay_lclkr]
  port :ex3_crbf_mpw1_b => [:ex3_crbf, :mpw1_b]
  port :ex3_crbf_mpw2_b => [:ex3_crbf, :mpw2_b]
  port :ex3_crbf_si => [:ex3_crbf, :scin]
  port :ex2_cr_bf => [:ex3_crbf, :din]
  port [:ex3_crbf, :scout] => :ex3_crbf_scout
  port [:ex3_crbf, :dout] => :ex3_crbf_dout

  instance :ex4_ctl, TriRlmregP69
  port :vdd => [:ex4_ctl, :vd]
  port :gnd => [:ex4_ctl, :gd]
  port :clk => [:ex4_ctl, :clk]
  port :rst => [:ex4_ctl, :rst]
  port :tihi => [:ex4_ctl, :act]
  port :force_t => [:ex4_ctl, :force_t]
  port :thold_0_b => [:ex4_ctl, :thold_b]
  port :tiup => [:ex4_ctl, :d_mode]
  port :sg_0 => [:ex4_ctl, :sg]
  port :ex4_ctl_delay_lclkr => [:ex4_ctl, :delay_lclkr]
  port :ex4_ctl_mpw1_b => [:ex4_ctl, :mpw1_b]
  port :ex4_ctl_mpw2_b => [:ex4_ctl, :mpw2_b]
  port :ex4_ctl_si => [:ex4_ctl, :scin]
  port :ex4_ctl_din => [:ex4_ctl, :din]
  port [:ex4_ctl, :scout] => :ex4_ctl_scout
  port [:ex4_ctl, :dout] => :ex4_ctl_dout

  instance :ex4_itagl, TriRlmregP47
  port :vdd => [:ex4_itagl, :vd]
  port :gnd => [:ex4_itagl, :gd]
  port :clk => [:ex4_itagl, :clk]
  port :rst => [:ex4_itagl, :rst]
  port :tihi => [:ex4_itagl, :act]
  port :force_t => [:ex4_itagl, :force_t]
  port :thold_0_b => [:ex4_itagl, :thold_b]
  port :tiup => [:ex4_itagl, :d_mode]
  port :sg_0 => [:ex4_itagl, :sg]
  port :ex4_itagl_delay_lclkr => [:ex4_itagl, :delay_lclkr]
  port :ex4_itagl_mpw1_b => [:ex4_itagl, :mpw1_b]
  port :ex4_itagl_mpw2_b => [:ex4_itagl, :mpw2_b]
  port :ex4_itag_si => [:ex4_itagl, :scin]
  port :ex4_itagl_din => [:ex4_itagl, :din]
  port [:ex4_itagl, :scout] => :ex4_itag_so
  port [:ex4_itagl, :dout] => :ex4_itagl_dout

  instance :ex4_crbf, TriRlmregP19
  port :vdd => [:ex4_crbf, :vd]
  port :gnd => [:ex4_crbf, :gd]
  port :clk => [:ex4_crbf, :clk]
  port :rst => [:ex4_crbf, :rst]
  port :tihi => [:ex4_crbf, :act]
  port :force_t => [:ex4_crbf, :force_t]
  port :thold_0_b => [:ex4_crbf, :thold_b]
  port :tiup => [:ex4_crbf, :d_mode]
  port :sg_0 => [:ex4_crbf, :sg]
  port :ex4_crbf_delay_lclkr => [:ex4_crbf, :delay_lclkr]
  port :ex4_crbf_mpw1_b => [:ex4_crbf, :mpw1_b]
  port :ex4_crbf_mpw2_b => [:ex4_crbf, :mpw2_b]
  port :ex4_crbf_si => [:ex4_crbf, :scin]
  port :ex3_cr_bf => [:ex4_crbf, :din]
  port [:ex4_crbf, :scout] => :ex4_crbf_scout
  port [:ex4_crbf, :dout] => :ex4_crbf_dout

  instance :ex5_ctl_lat, TriRlmregP94
  port :vdd => [:ex5_ctl_lat, :vd]
  port :gnd => [:ex5_ctl_lat, :gd]
  port :clk => [:ex5_ctl_lat, :clk]
  port :rst => [:ex5_ctl_lat, :rst]
  port :tihi => [:ex5_ctl_lat, :act]
  port :force_t => [:ex5_ctl_lat, :force_t]
  port :thold_0_b => [:ex5_ctl_lat, :thold_b]
  port :tiup => [:ex5_ctl_lat, :d_mode]
  port :sg_0 => [:ex5_ctl_lat, :sg]
  port :ex5_ctl_lat_delay_lclkr => [:ex5_ctl_lat, :delay_lclkr]
  port :ex5_ctl_lat_mpw1_b => [:ex5_ctl_lat, :mpw1_b]
  port :ex5_ctl_lat_mpw2_b => [:ex5_ctl_lat, :mpw2_b]
  port :ex5_ctl_si => [:ex5_ctl_lat, :scin]
  port :ex5_ctl_lat_din => [:ex5_ctl_lat, :din]
  port [:ex5_ctl_lat, :scout] => :ex5_ctl_so
  port [:ex5_ctl_lat, :dout] => :ex5_ctl_lat_dout

  instance :ex5_itagl, TriRlmregP194
  port :vdd => [:ex5_itagl, :vd]
  port :gnd => [:ex5_itagl, :gd]
  port :clk => [:ex5_itagl, :clk]
  port :rst => [:ex5_itagl, :rst]
  port :tihi => [:ex5_itagl, :act]
  port :force_t => [:ex5_itagl, :force_t]
  port :thold_0_b => [:ex5_itagl, :thold_b]
  port :tiup => [:ex5_itagl, :d_mode]
  port :sg_0 => [:ex5_itagl, :sg]
  port :ex5_itagl_delay_lclkr => [:ex5_itagl, :delay_lclkr]
  port :ex5_itagl_mpw1_b => [:ex5_itagl, :mpw1_b]
  port :ex5_itagl_mpw2_b => [:ex5_itagl, :mpw2_b]
  port :ex5_itag_si => [:ex5_itagl, :scin]
  port :ex5_itagl_din => [:ex5_itagl, :din]
  port [:ex5_itagl, :scout] => :ex5_itag_so
  port [:ex5_itagl, :dout] => :ex5_itagl_dout

  instance :ex5_crbf, TriRlmregP19
  port :vdd => [:ex5_crbf, :vd]
  port :gnd => [:ex5_crbf, :gd]
  port :clk => [:ex5_crbf, :clk]
  port :rst => [:ex5_crbf, :rst]
  port :tihi => [:ex5_crbf, :act]
  port :force_t => [:ex5_crbf, :force_t]
  port :thold_0_b => [:ex5_crbf, :thold_b]
  port :tiup => [:ex5_crbf, :d_mode]
  port :sg_0 => [:ex5_crbf, :sg]
  port :ex5_crbf_delay_lclkr => [:ex5_crbf, :delay_lclkr]
  port :ex5_crbf_mpw1_b => [:ex5_crbf, :mpw1_b]
  port :ex5_crbf_mpw2_b => [:ex5_crbf, :mpw2_b]
  port :ex5_crbf_si => [:ex5_crbf, :scin]
  port :ex4_cr_bf => [:ex5_crbf, :din]
  port [:ex5_crbf, :scout] => :ex5_crbf_scout
  port [:ex5_crbf, :dout] => :ex5_crbf_dout

  instance :ex6_ctl, TriRlmregP67
  port :vdd => [:ex6_ctl, :vd]
  port :gnd => [:ex6_ctl, :gd]
  port :clk => [:ex6_ctl, :clk]
  port :rst => [:ex6_ctl, :rst]
  port :tihi => [:ex6_ctl, :act]
  port :force_t => [:ex6_ctl, :force_t]
  port :thold_0_b => [:ex6_ctl, :thold_b]
  port :tiup => [:ex6_ctl, :d_mode]
  port :sg_0 => [:ex6_ctl, :sg]
  port :ex6_ctl_delay_lclkr => [:ex6_ctl, :delay_lclkr]
  port :ex6_ctl_mpw1_b => [:ex6_ctl, :mpw1_b]
  port :ex6_ctl_mpw2_b => [:ex6_ctl, :mpw2_b]
  port :ex6_ctl_si => [:ex6_ctl, :scin]
  port :ex6_ctl_din => [:ex6_ctl, :din]
  port [:ex6_ctl, :scout] => :ex6_ctl_scout
  port [:ex6_ctl, :dout] => :ex6_ctl_dout

  instance :ex6_itagl, TriRlmregP194
  port :vdd => [:ex6_itagl, :vd]
  port :gnd => [:ex6_itagl, :gd]
  port :clk => [:ex6_itagl, :clk]
  port :rst => [:ex6_itagl, :rst]
  port :tihi => [:ex6_itagl, :act]
  port :force_t => [:ex6_itagl, :force_t]
  port :thold_0_b => [:ex6_itagl, :thold_b]
  port :tiup => [:ex6_itagl, :d_mode]
  port :sg_0 => [:ex6_itagl, :sg]
  port :ex6_itagl_delay_lclkr => [:ex6_itagl, :delay_lclkr]
  port :ex6_itagl_mpw1_b => [:ex6_itagl, :mpw1_b]
  port :ex6_itagl_mpw2_b => [:ex6_itagl, :mpw2_b]
  port :ex6_itag_si => [:ex6_itagl, :scin]
  port :ex6_itagl_din => [:ex6_itagl, :din]
  port [:ex6_itagl, :scout] => :ex6_itag_so
  port [:ex6_itagl, :dout] => :ex6_itagl_dout

  instance :ex6_crbf, TriRlmregP17
  port :vdd => [:ex6_crbf, :vd]
  port :gnd => [:ex6_crbf, :gd]
  port :clk => [:ex6_crbf, :clk]
  port :rst => [:ex6_crbf, :rst]
  port :tihi => [:ex6_crbf, :act]
  port :force_t => [:ex6_crbf, :force_t]
  port :thold_0_b => [:ex6_crbf, :thold_b]
  port :tiup => [:ex6_crbf, :d_mode]
  port :sg_0 => [:ex6_crbf, :sg]
  port :ex6_crbf_delay_lclkr => [:ex6_crbf, :delay_lclkr]
  port :ex6_crbf_mpw1_b => [:ex6_crbf, :mpw1_b]
  port :ex6_crbf_mpw2_b => [:ex6_crbf, :mpw2_b]
  port :ex6_crbf_si => [:ex6_crbf, :scin]
  port :ex6_crbf_din => [:ex6_crbf, :din]
  port [:ex6_crbf, :scout] => :ex6_crbf_scout
  port [:ex6_crbf, :dout] => :ex6_crbf_dout

  instance :ex7_ctl, TriRlmregP10
  port :vdd => [:ex7_ctl, :vd]
  port :gnd => [:ex7_ctl, :gd]
  port :clk => [:ex7_ctl, :clk]
  port :rst => [:ex7_ctl, :rst]
  port :tihi => [:ex7_ctl, :act]
  port :force_t => [:ex7_ctl, :force_t]
  port :thold_0_b => [:ex7_ctl, :thold_b]
  port :tiup => [:ex7_ctl, :d_mode]
  port :sg_0 => [:ex7_ctl, :sg]
  port :ex7_ctl_delay_lclkr => [:ex7_ctl, :delay_lclkr]
  port :ex7_ctl_mpw1_b => [:ex7_ctl, :mpw1_b]
  port :ex7_ctl_mpw2_b => [:ex7_ctl, :mpw2_b]
  port :ex7_ctl_si => [:ex7_ctl, :scin]
  port :ex7_ctl_din => [:ex7_ctl, :din]
  port [:ex7_ctl, :scout] => :ex7_ctl_scout
  port [:ex7_ctl, :dout] => :ex7_ctl_dout

  instance :ex7_itagl, TriRlmregP120
  port :vdd => [:ex7_itagl, :vd]
  port :gnd => [:ex7_itagl, :gd]
  port :clk => [:ex7_itagl, :clk]
  port :rst => [:ex7_itagl, :rst]
  port :tihi => [:ex7_itagl, :act]
  port :force_t => [:ex7_itagl, :force_t]
  port :thold_0_b => [:ex7_itagl, :thold_b]
  port :tiup => [:ex7_itagl, :d_mode]
  port :sg_0 => [:ex7_itagl, :sg]
  port :ex7_itagl_delay_lclkr => [:ex7_itagl, :delay_lclkr]
  port :ex7_itagl_mpw1_b => [:ex7_itagl, :mpw1_b]
  port :ex7_itagl_mpw2_b => [:ex7_itagl, :mpw2_b]
  port :ex7_itag_si => [:ex7_itagl, :scin]
  port :ex7_itagl_din => [:ex7_itagl, :din]
  port [:ex7_itagl, :scout] => :ex7_itag_so
  port [:ex7_itagl, :dout] => :ex7_itagl_dout

  instance :ex7_la, TriRlmregP120
  port :vdd => [:ex7_la, :vd]
  port :gnd => [:ex7_la, :gd]
  port :clk => [:ex7_la, :clk]
  port :rst => [:ex7_la, :rst]
  port :tihi => [:ex7_la, :act]
  port :force_t => [:ex7_la, :force_t]
  port :thold_0_b => [:ex7_la, :thold_b]
  port :tiup => [:ex7_la, :d_mode]
  port :sg_0 => [:ex7_la, :sg]
  port :ex7_la_delay_lclkr => [:ex7_la, :delay_lclkr]
  port :ex7_la_mpw1_b => [:ex7_la, :mpw1_b]
  port :ex7_la_mpw2_b => [:ex7_la, :mpw2_b]
  port :ex7_laddr_si => [:ex7_la, :scin]
  port :ex7_la_din => [:ex7_la, :din]
  port [:ex7_la, :scout] => :ex7_laddr_so
  port [:ex7_la, :dout] => :ex7_la_dout

  instance :ex7_crbf, TriRlmregP17
  port :vdd => [:ex7_crbf, :vd]
  port :gnd => [:ex7_crbf, :gd]
  port :clk => [:ex7_crbf, :clk]
  port :rst => [:ex7_crbf, :rst]
  port :tihi => [:ex7_crbf, :act]
  port :force_t => [:ex7_crbf, :force_t]
  port :thold_0_b => [:ex7_crbf, :thold_b]
  port :tiup => [:ex7_crbf, :d_mode]
  port :sg_0 => [:ex7_crbf, :sg]
  port :ex7_crbf_delay_lclkr => [:ex7_crbf, :delay_lclkr]
  port :ex7_crbf_mpw1_b => [:ex7_crbf, :mpw1_b]
  port :ex7_crbf_mpw2_b => [:ex7_crbf, :mpw2_b]
  port :ex7_crbf_si => [:ex7_crbf, :scin]
  port :ex7_crbf_din => [:ex7_crbf, :din]
  port [:ex7_crbf, :scout] => :ex7_crbf_scout
  port [:ex7_crbf, :dout] => :ex7_crbf_dout

  instance :ex8_ctl, TriRlmregP26
  port :vdd => [:ex8_ctl, :vd]
  port :gnd => [:ex8_ctl, :gd]
  port :clk => [:ex8_ctl, :clk]
  port :rst => [:ex8_ctl, :rst]
  port :tihi => [:ex8_ctl, :act]
  port :force_t => [:ex8_ctl, :force_t]
  port :thold_0_b => [:ex8_ctl, :thold_b]
  port :tiup => [:ex8_ctl, :d_mode]
  port :sg_0 => [:ex8_ctl, :sg]
  port :ex8_ctl_delay_lclkr => [:ex8_ctl, :delay_lclkr]
  port :ex8_ctl_mpw1_b => [:ex8_ctl, :mpw1_b]
  port :ex8_ctl_mpw2_b => [:ex8_ctl, :mpw2_b]
  port :ex8_ctl_si => [:ex8_ctl, :scin]
  port :ex8_ctl_din => [:ex8_ctl, :din]
  port [:ex8_ctl, :scout] => :ex8_ctl_scout
  port [:ex8_ctl, :dout] => :ex8_ctl_dout

  instance :ex8_itagl, TriRlmregP16
  port :vdd => [:ex8_itagl, :vd]
  port :gnd => [:ex8_itagl, :gd]
  port :clk => [:ex8_itagl, :clk]
  port :rst => [:ex8_itagl, :rst]
  port :tihi => [:ex8_itagl, :act]
  port :force_t => [:ex8_itagl, :force_t]
  port :thold_0_b => [:ex8_itagl, :thold_b]
  port :tiup => [:ex8_itagl, :d_mode]
  port :sg_0 => [:ex8_itagl, :sg]
  port :ex8_itagl_delay_lclkr => [:ex8_itagl, :delay_lclkr]
  port :ex8_itagl_mpw1_b => [:ex8_itagl, :mpw1_b]
  port :ex8_itagl_mpw2_b => [:ex8_itagl, :mpw2_b]
  port :ex8_itag_si => [:ex8_itagl, :scin]
  port :ex8_itagl_din => [:ex8_itagl, :din]
  port [:ex8_itagl, :scout] => :ex8_itag_so
  port [:ex8_itagl, :dout] => :ex8_itagl_dout

  instance :ex8_la, TriRlmregP120
  port :vdd => [:ex8_la, :vd]
  port :gnd => [:ex8_la, :gd]
  port :clk => [:ex8_la, :clk]
  port :rst => [:ex8_la, :rst]
  port :tihi => [:ex8_la, :act]
  port :force_t => [:ex8_la, :force_t]
  port :thold_0_b => [:ex8_la, :thold_b]
  port :tiup => [:ex8_la, :d_mode]
  port :sg_0 => [:ex8_la, :sg]
  port :ex8_la_delay_lclkr => [:ex8_la, :delay_lclkr]
  port :ex8_la_mpw1_b => [:ex8_la, :mpw1_b]
  port :ex8_la_mpw2_b => [:ex8_la, :mpw2_b]
  port :ex8_laddr_si => [:ex8_la, :scin]
  port :ex8_la_din => [:ex8_la, :din]
  port [:ex8_la, :scout] => :ex8_laddr_so
  port [:ex8_la, :dout] => :ex8_la_dout

  instance :ex9_ctl, TriRlmregP54
  port :vdd => [:ex9_ctl, :vd]
  port :gnd => [:ex9_ctl, :gd]
  port :clk => [:ex9_ctl, :clk]
  port :rst => [:ex9_ctl, :rst]
  port :tihi => [:ex9_ctl, :act]
  port :force_t => [:ex9_ctl, :force_t]
  port :thold_0_b => [:ex9_ctl, :thold_b]
  port :tiup => [:ex9_ctl, :d_mode]
  port :sg_0 => [:ex9_ctl, :sg]
  port :ex9_ctl_delay_lclkr => [:ex9_ctl, :delay_lclkr]
  port :ex9_ctl_mpw1_b => [:ex9_ctl, :mpw1_b]
  port :ex9_ctl_mpw2_b => [:ex9_ctl, :mpw2_b]
  port :ex9_ctl_si => [:ex9_ctl, :scin]
  port :ex9_ctl_din => [:ex9_ctl, :din]
  port [:ex9_ctl, :scout] => :ex9_ctl_scout
  port [:ex9_ctl, :dout] => :ex9_ctl_dout

  instance :ex9_la, TriRlmregP17
  port :vdd => [:ex9_la, :vd]
  port :gnd => [:ex9_la, :gd]
  port :clk => [:ex9_la, :clk]
  port :rst => [:ex9_la, :rst]
  port :tihi => [:ex9_la, :act]
  port :force_t => [:ex9_la, :force_t]
  port :thold_0_b => [:ex9_la, :thold_b]
  port :tiup => [:ex9_la, :d_mode]
  port :sg_0 => [:ex9_la, :sg]
  port :ex9_la_delay_lclkr => [:ex9_la, :delay_lclkr]
  port :ex9_la_mpw1_b => [:ex9_la, :mpw1_b]
  port :ex9_la_mpw2_b => [:ex9_la, :mpw2_b]
  port :ex9_laddr_si => [:ex9_la, :scin]
  port :ex9_la_din => [:ex9_la, :din]
  port [:ex9_la, :scout] => :ex9_laddr_so
  port [:ex9_la, :dout] => :ex9_la_dout

  instance :axu_ex, TriRlmregP14
  port :vdd => [:axu_ex, :vd]
  port :gnd => [:axu_ex, :gd]
  port :clk => [:axu_ex, :clk]
  port :rst => [:axu_ex, :rst]
  port :tihi => [:axu_ex, :act]
  port :force_t => [:axu_ex, :force_t]
  port :thold_0_b => [:axu_ex, :thold_b]
  port :tiup => [:axu_ex, :d_mode]
  port :sg_0 => [:axu_ex, :sg]
  port :axu_ex_delay_lclkr => [:axu_ex, :delay_lclkr]
  port :axu_ex_mpw1_b => [:axu_ex, :mpw1_b]
  port :axu_ex_mpw2_b => [:axu_ex, :mpw2_b]
  port :axu_ex_si => [:axu_ex, :scin]
  port :axu_ex_din => [:axu_ex, :din]
  port [:axu_ex, :scout] => :axu_ex_scout
  port [:axu_ex, :dout] => :axu_ex_dout

  instance :fu_parity_recovery, TriParityRecovery
  port :perr_si => [:fu_parity_recovery, :perr_si]
  port [:fu_parity_recovery, :perr_so] => :perr_so
  port :fu_parity_recovery_delay_lclkr => [:fu_parity_recovery, :delay_lclkr]
  port :mpw1_b => [:fu_parity_recovery, :mpw1_b]
  port :mpw2_b => [:fu_parity_recovery, :mpw2_b]
  port :clk => [:fu_parity_recovery, :clk]
  port :rst => [:fu_parity_recovery, :rst]
  port :force_t => [:fu_parity_recovery, :force_t]
  port :thold_0_b => [:fu_parity_recovery, :thold_0_b]
  port :sg_0 => [:fu_parity_recovery, :sg_0]
  port :gnd => [:fu_parity_recovery, :gnd]
  port :vdd => [:fu_parity_recovery, :vdd]
  port :f_dsq_ex3_hangcounter_trigger => [:fu_parity_recovery, :ex3_hangcounter_trigger]
  port :f_mad_ex3_a_parity_check => [:fu_parity_recovery, :ex3_a_parity_check]
  port :f_mad_ex3_b_parity_check => [:fu_parity_recovery, :ex3_b_parity_check]
  port :f_mad_ex3_c_parity_check => [:fu_parity_recovery, :ex3_c_parity_check]
  port :f_sto_ex3_s_parity_check => [:fu_parity_recovery, :ex3_s_parity_check]
  port :rf0_instr_fra => [:fu_parity_recovery, :rf0_instr_fra]
  port :rf0_instr_frb => [:fu_parity_recovery, :rf0_instr_frb]
  port :rf0_instr_frc => [:fu_parity_recovery, :rf0_instr_frc]
  port :rf0_tid => [:fu_parity_recovery, :rf0_tid]
  port [:fu_parity_recovery, :rf0_dcd_fra] => :f_dcd_rf0_fra
  port [:fu_parity_recovery, :rf0_dcd_frb] => :f_dcd_rf0_frb
  port [:fu_parity_recovery, :rf0_dcd_frc] => :f_dcd_rf0_frc
  port [:fu_parity_recovery, :rf0_dcd_tid] => :f_dcd_rf0_tid
  port :ex1_instr_fra => [:fu_parity_recovery, :ex1_instr_fra]
  port :ex1_instr_frb => [:fu_parity_recovery, :ex1_instr_frb]
  port :ex1_instr_frc => [:fu_parity_recovery, :ex1_instr_frc]
  port :ex1_instr_frs => [:fu_parity_recovery, :ex1_instr_frs]
  port :ex3_fra_v => [:fu_parity_recovery, :ex3_fra_v]
  port :ex3_frb_v => [:fu_parity_recovery, :ex3_frb_v]
  port :ex3_frc_v => [:fu_parity_recovery, :ex3_frc_v]
  port :ex3_str_v => [:fu_parity_recovery, :ex3_str_v]
  port :ex3_frs_byp => [:fu_parity_recovery, :ex3_frs_byp]
  port :ex3_fdivsqrt_start => [:fu_parity_recovery, :ex3_fdivsqrt_start]
  port :fu_parity_recovery_ex3_instr_v => [:fu_parity_recovery, :ex3_instr_v]
  port :msr_fp_act => [:fu_parity_recovery, :msr_fp_act]
  port :cp_flush_q => [:fu_parity_recovery, :cp_flush_1d]
  port [:fu_parity_recovery, :ex7_is_fixperr] => :ex7_is_fixperr
  port [:fu_parity_recovery, :xx_ex4_regfile_err_det] => :ex4_regfile_err_det
  port [:fu_parity_recovery, :xx_ex5_regfile_err_det] => :ex5_regfile_err_det
  port [:fu_parity_recovery, :xx_ex6_regfile_err_det] => :ex6_regfile_err_det
  port [:fu_parity_recovery, :xx_ex7_regfile_err_det] => :ex7_regfile_err_det
  port [:fu_parity_recovery, :xx_ex8_regfile_err_det] => :ex8_regfile_err_det
  port [:fu_parity_recovery, :xx_ex1_perr_sm_instr_v] => :ex1_perr_sm_instr_v
  port [:fu_parity_recovery, :xx_ex2_perr_sm_instr_v] => :ex2_perr_sm_instr_v
  port [:fu_parity_recovery, :xx_ex3_perr_sm_instr_v] => :ex3_perr_sm_instr_v
  port [:fu_parity_recovery, :xx_ex4_perr_sm_instr_v] => :ex4_perr_sm_instr_v
  port [:fu_parity_recovery, :xx_ex5_perr_sm_instr_v] => :ex5_perr_sm_instr_v
  port [:fu_parity_recovery, :xx_ex6_perr_sm_instr_v] => :ex6_perr_sm_instr_v
  port [:fu_parity_recovery, :xx_ex7_perr_sm_instr_v] => :ex7_perr_sm_instr_v
  port [:fu_parity_recovery, :xx_ex8_perr_sm_instr_v] => :ex8_perr_sm_instr_v
  port [:fu_parity_recovery, :xx_perr_sm_running] => :perr_sm_running
  port [:fu_parity_recovery, :xx_ex2_perr_force_c] => :f_dcd_ex2_perr_force_c
  port [:fu_parity_recovery, :xx_ex2_perr_fsel_ovrd] => :f_dcd_ex2_perr_fsel_ovrd
  port [:fu_parity_recovery, :xx_perr_tid_l2] => :perr_tid_l2
  port [:fu_parity_recovery, :xx_perr_sm_l2] => :perr_sm_l2
  port [:fu_parity_recovery, :xx_perr_addr_l2] => :perr_addr_l2
  port [:fu_parity_recovery, :ex3_sto_parity_err] => :fu_lq_ex3_sto_parity_err
  port [:fu_parity_recovery, :xx_rv_hold_all] => :f_dcd_rv_hold_all
  port [:fu_parity_recovery, :xx_ex0_regfile_ue] => :ex0_regfile_ue
  port [:fu_parity_recovery, :xx_ex0_regfile_ce] => :ex0_regfile_ce
  port [:fu_parity_recovery, :xx_pc_err_regfile_parity] => :fu_pc_err_regfile_parity
  port [:fu_parity_recovery, :xx_pc_err_regfile_ue] => :fu_pc_err_regfile_ue

  instance :spr_ctl, TriRlmregP159
  port :vdd => [:spr_ctl, :vd]
  port :gnd => [:spr_ctl, :gd]
  port :clk => [:spr_ctl, :clk]
  port :rst => [:spr_ctl, :rst]
  port :tihi => [:spr_ctl, :act]
  port :force_t => [:spr_ctl, :force_t]
  port :thold_0_b => [:spr_ctl, :thold_b]
  port :tiup => [:spr_ctl, :d_mode]
  port :sg_0 => [:spr_ctl, :sg]
  port :spr_ctl_delay_lclkr => [:spr_ctl, :delay_lclkr]
  port :spr_ctl_mpw1_b => [:spr_ctl, :mpw1_b]
  port :spr_ctl_mpw2_b => [:spr_ctl, :mpw2_b]
  port :spr_ctl_si => [:spr_ctl, :scin]
  port :spr_ctl_din => [:spr_ctl, :din]
  port [:spr_ctl, :scout] => :spr_ctl_scout
  port [:spr_ctl, :dout] => :spr_ctl_dout

  instance :spr_data, TriRlmregP
  port :vdd => [:spr_data, :vd]
  port :gnd => [:spr_data, :gd]
  port :clk => [:spr_data, :clk]
  port :rst => [:spr_data, :rst]
  port :tihi => [:spr_data, :act]
  port :force_t => [:spr_data, :force_t]
  port :thold_0_b => [:spr_data, :thold_b]
  port :tiup => [:spr_data, :d_mode]
  port :sg_0 => [:spr_data, :sg]
  port :spr_data_delay_lclkr => [:spr_data, :delay_lclkr]
  port :spr_data_mpw1_b => [:spr_data, :mpw1_b]
  port :spr_data_mpw2_b => [:spr_data, :mpw2_b]
  port :spr_data_si => [:spr_data, :scin]
  port :slowspr_in_data => [:spr_data, :din]
  port [:spr_data, :scout] => :spr_data_scout
  port [:spr_data, :dout] => :slowspr_out_data

  instance :axucr0_lat, TriRlmregP14
  port :vdd => [:axucr0_lat, :vd]
  port :gnd => [:axucr0_lat, :gd]
  port :clk => [:axucr0_lat, :clk]
  port :rst => [:axucr0_lat, :rst]
  port :tihi => [:axucr0_lat, :act]
  port :cfg_sl_force => [:axucr0_lat, :force_t]
  port :cfg_sl_thold_0_b => [:axucr0_lat, :thold_b]
  port :tiup => [:axucr0_lat, :d_mode]
  port :sg_0 => [:axucr0_lat, :sg]
  port :axucr0_lat_delay_lclkr => [:axucr0_lat, :delay_lclkr]
  port :axucr0_lat_mpw1_b => [:axucr0_lat, :mpw1_b]
  port :axucr0_lat_mpw2_b => [:axucr0_lat, :mpw2_b]
  port :axucr0_lat_si => [:axucr0_lat, :scin]
  port :axucr0_din => [:axucr0_lat, :din]
  port [:axucr0_lat, :scout] => :axucr0_lat_scout
  port [:axucr0_lat, :dout] => :axucr0_lat_dout

  instance :a0esr_lat, TriSerRlmregP115
  port :vdd => [:a0esr_lat, :vd]
  port :gnd => [:a0esr_lat, :gd]
  port :clk => [:a0esr_lat, :clk]
  port :rst => [:a0esr_lat, :rst]
  port :a0esr_wr => [:a0esr_lat, :act]
  port :cfg_sl_force => [:a0esr_lat, :force_t]
  port :cfg_sl_thold_0_b => [:a0esr_lat, :thold_b]
  port :tiup => [:a0esr_lat, :d_mode]
  port :sg_0 => [:a0esr_lat, :sg]
  port :a0esr_lat_delay_lclkr => [:a0esr_lat, :delay_lclkr]
  port :a0esr_lat_mpw1_b => [:a0esr_lat, :mpw1_b]
  port :a0esr_lat_mpw2_b => [:a0esr_lat, :mpw2_b]
  port :a0esr_lat_si => [:a0esr_lat, :scin]
  port :a0esr_din => [:a0esr_lat, :din]
  port [:a0esr_lat, :scout] => :a0esr_lat_scout
  port [:a0esr_lat, :dout] => :a0esr_q

  instance :ex8_ram_lat, TriRlmregP255
  port :vdd => [:ex8_ram_lat, :vd]
  port :gnd => [:ex8_ram_lat, :gd]
  port :clk => [:ex8_ram_lat, :clk]
  port :rst => [:ex8_ram_lat, :rst]
  port :ex7_instr_valid => [:ex8_ram_lat, :act]
  port :force_t => [:ex8_ram_lat, :force_t]
  port :thold_0_b => [:ex8_ram_lat, :thold_b]
  port :tiup => [:ex8_ram_lat, :d_mode]
  port :sg_0 => [:ex8_ram_lat, :sg]
  port :ex8_ram_lat_delay_lclkr => [:ex8_ram_lat, :delay_lclkr]
  port :ex8_ram_lat_mpw1_b => [:ex8_ram_lat, :mpw1_b]
  port :ex8_ram_lat_mpw2_b => [:ex8_ram_lat, :mpw2_b]
  port :ram_data_si => [:ex8_ram_lat, :scin]
  port :ex8_ram_lat_din => [:ex8_ram_lat, :din]
  port [:ex8_ram_lat, :scout] => :ex8_ram_lat_scout
  port [:ex8_ram_lat, :dout] => :ex8_ram_lat_dout

  instance :ex8_ramv_lat, TriRlmregP29
  port :vdd => [:ex8_ramv_lat, :vd]
  port :gnd => [:ex8_ramv_lat, :gd]
  port :clk => [:ex8_ramv_lat, :clk]
  port :rst => [:ex8_ramv_lat, :rst]
  port :tihi => [:ex8_ramv_lat, :act]
  port :force_t => [:ex8_ramv_lat, :force_t]
  port :thold_0_b => [:ex8_ramv_lat, :thold_b]
  port :tiup => [:ex8_ramv_lat, :d_mode]
  port :sg_0 => [:ex8_ramv_lat, :sg]
  port :ex8_ramv_lat_delay_lclkr => [:ex8_ramv_lat, :delay_lclkr]
  port :ex8_ramv_lat_mpw1_b => [:ex8_ramv_lat, :mpw1_b]
  port :ex8_ramv_lat_mpw2_b => [:ex8_ramv_lat, :mpw2_b]
  port :ram_datav_si => [:ex8_ramv_lat, :scin]
  port :ex7_ram_done => [:ex8_ramv_lat, :din]
  port [:ex8_ramv_lat, :scout] => :ex8_ramv_lat_scout
  port [:ex8_ramv_lat, :dout] => :ex8_ram_done

  instance :event_mux_t0, TriEventMux1t160
  port :vdd => [:event_mux_t0, :vd]
  port :gnd => [:event_mux_t0, :gd]
  port :event_mux_t0_select_bits => [:event_mux_t0, :select_bits]
  port :unit_bus_in_t0 => [:event_mux_t0, :unit_events_in]
  port :event_bus_in => [:event_mux_t0, :event_bus_in]
  port [:event_mux_t0, :event_bus_out] => :event_mux_t0_event_bus_out

  instance :event_bus_out_lat, TriRlmregP16
  port :vdd => [:event_bus_out_lat, :vd]
  port :gnd => [:event_bus_out_lat, :gd]
  port :clk => [:event_bus_out_lat, :clk]
  port :rst => [:event_bus_out_lat, :rst]
  port :event_act => [:event_bus_out_lat, :act]
  port :force_t => [:event_bus_out_lat, :force_t]
  port :thold_0_b => [:event_bus_out_lat, :thold_b]
  port :tiup => [:event_bus_out_lat, :d_mode]
  port :sg_0 => [:event_bus_out_lat, :sg]
  port :event_bus_out_lat_delay_lclkr => [:event_bus_out_lat, :delay_lclkr]
  port :event_bus_out_lat_mpw1_b => [:event_bus_out_lat, :mpw1_b]
  port :event_bus_out_lat_mpw2_b => [:event_bus_out_lat, :mpw2_b]
  port :event_bus_out_si => [:event_bus_out_lat, :scin]
  port :event_bus_d => [:event_bus_out_lat, :din]
  port [:event_bus_out_lat, :scout] => :event_bus_out_so
  port [:event_bus_out_lat, :dout] => :event_bus_out_lat_dout

  instance :perf_data, TriRlmregP55
  port :vdd => [:perf_data, :vd]
  port :gnd => [:perf_data, :gd]
  port :clk => [:perf_data, :clk]
  port :rst => [:perf_data, :rst]
  port :event_act => [:perf_data, :act]
  port :force_t => [:perf_data, :force_t]
  port :thold_0_b => [:perf_data, :thold_b]
  port :tiup => [:perf_data, :d_mode]
  port :sg_0 => [:perf_data, :sg]
  port :perf_data_delay_lclkr => [:perf_data, :delay_lclkr]
  port :perf_data_mpw1_b => [:perf_data, :mpw1_b]
  port :perf_data_mpw2_b => [:perf_data, :mpw2_b]
  port :perf_data_si => [:perf_data, :scin]
  port :perf_data_din => [:perf_data, :din]
  port [:perf_data, :scout] => :perf_data_so
  port [:perf_data, :dout] => :perf_data_dout

  instance :dbg_group3_lat, TriRlmregP26
  port :vdd => [:dbg_group3_lat, :vd]
  port :gnd => [:dbg_group3_lat, :gd]
  port :clk => [:dbg_group3_lat, :clk]
  port :rst => [:dbg_group3_lat, :rst]
  port :tiup => [:dbg_group3_lat, :act]
  port :force_t => [:dbg_group3_lat, :force_t]
  port :thold_0_b => [:dbg_group3_lat, :thold_b]
  port :tiup => [:dbg_group3_lat, :d_mode]
  port :sg_0 => [:dbg_group3_lat, :sg]
  port :dbg_group3_lat_delay_lclkr => [:dbg_group3_lat, :delay_lclkr]
  port :dbg_group3_lat_mpw1_b => [:dbg_group3_lat, :mpw1_b]
  port :dbg_group3_lat_mpw2_b => [:dbg_group3_lat, :mpw2_b]
  port :dbg_group3_lat_si => [:dbg_group3_lat, :scin]
  port :dbg_group3_din => [:dbg_group3_lat, :din]
  port [:dbg_group3_lat, :scout] => :dbg_group3_lat_so
  port [:dbg_group3_lat, :dout] => :dbg_group3_lat_dout

  instance :dbgmux, TriDebugMux4
  port :debug_mux_ctrls_muxed => [:dbgmux, :select_bits]
  port :dbgmux_dbg_group0 => [:dbgmux, :dbg_group0]
  port :dbgmux_dbg_group1 => [:dbgmux, :dbg_group1]
  port :dbgmux_dbg_group2 => [:dbgmux, :dbg_group2]
  port :dbgmux_dbg_group3 => [:dbgmux, :dbg_group3]
  port :trace_data_in => [:dbgmux, :trace_data_in]
  port [:dbgmux, :trace_data_out] => :dbgmux_trace_data_out
  port :coretrace_ctrls_in => [:dbgmux, :coretrace_ctrls_in]
  port [:dbgmux, :coretrace_ctrls_out] => :dbgmux_coretrace_ctrls_out

  instance :dbg0_data, TriRlmregP225
  port :vdd => [:dbg0_data, :vd]
  port :gnd => [:dbg0_data, :gd]
  port :clk => [:dbg0_data, :clk]
  port :rst => [:dbg0_data, :rst]
  port :dbg0_act => [:dbg0_data, :act]
  port :func_slp_sl_force => [:dbg0_data, :force_t]
  port :func_slp_sl_thold_0_b => [:dbg0_data, :thold_b]
  port :tiup => [:dbg0_data, :d_mode]
  port :sg_0 => [:dbg0_data, :sg]
  port :dbg0_data_delay_lclkr => [:dbg0_data, :delay_lclkr]
  port :dbg0_data_mpw1_b => [:dbg0_data, :mpw1_b]
  port :dbg0_data_mpw2_b => [:dbg0_data, :mpw2_b]
  port :dbg0_data_si => [:dbg0_data, :scin]
  port :dbg0_data_din => [:dbg0_data, :din]
  port [:dbg0_data, :scout] => :dbg0_data_scout
  port [:dbg0_data, :dout] => :dbg0_data_dout

  instance :dbg1_data, TriRlmregP19
  port :vdd => [:dbg1_data, :vd]
  port :gnd => [:dbg1_data, :gd]
  port :clk => [:dbg1_data, :clk]
  port :rst => [:dbg1_data, :rst]
  port :tihi => [:dbg1_data, :act]
  port :force_t => [:dbg1_data, :force_t]
  port :thold_0_b => [:dbg1_data, :thold_b]
  port :tiup => [:dbg1_data, :d_mode]
  port :sg_0 => [:dbg1_data, :sg]
  port :dbg1_data_delay_lclkr => [:dbg1_data, :delay_lclkr]
  port :dbg1_data_mpw1_b => [:dbg1_data, :mpw1_b]
  port :dbg1_data_mpw2_b => [:dbg1_data, :mpw2_b]
  port :dbg1_data_si => [:dbg1_data, :scin]
  port :xu_fu_ex4_eff_addr => [:dbg1_data, :din]
  port [:dbg1_data, :scout] => :dbg1_data_scout
  port [:dbg1_data, :dout] => :dbg1_data_dout

  behavior do
    tilo <= lit(0, width: 1)
    tihi <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    rf0_act_b <= (~reduce_or(rv_axu0_vld))
    cfg_slat_d2clk <= lit(0, width: 1)
    cfg_slat_lclk <= lit(0, width: 1)
    msr_fp_act <= (reduce_or(msr_fp) | axucr0_q[3])
    f_dcd_msr_fp_act <= msr_fp_act
    rf0_instr_match <= iu_fu_rf0_instr_match
    rf0_instr_valid <= (rf0_instr_tid_1hot & (~xu_rf0_flush))
    rf0_instr_fra <= iu_fu_rf0_fra
    rf0_instr_frb <= iu_fu_rf0_frb
    rf0_instr_frc <= iu_fu_rf0_frc
    rf0_instr_frs <= iu_fu_rf0_frc
    ex0_is_ucode <= ((rv_axu0_ex0_ucode[2] | rv_axu0_ex0_ucode[1]) & (~rv_axu0_ex0_ucode[0]))
    ex0_ucode_preissue <= (rv_axu0_ex0_ucode[1] & ex0_instr_vld)
    ex0_itag <= rv_axu0_ex0_itag
    ex0_instr_valid <= (ex0_instr_v & (~xu_ex0_flush))
    ex1_fpscr_wen_din <= (rv_axu0_ex0_t1_v & (~ex0_ucode_preissue))
    ex0_isRam <= tidn
    ex1_instr_act <= (((ex0_instr_v[3] | ex0_instr_v[2]) | ex1_instr_v[3]) | ex1_instr_v[2])
    f_dcd_ex1_fpscr_addr <= ex1_fpscr_addr
    f_dcd_ex1_instr_frt <= ex1_instr_frt
    f_dcd_ex1_instr_tid <= (ex1_instr_v & (~xu_ex1_flush))
    f_dcd_ex1_divsqrt_cr_bf <= ex1_cr_bf
    ex1_instr_valid <= ((ex1_instr_v & (~xu_ex1_flush)) & ((~reduce_or(ex1_fdivsqrt_start)) | ex1_ucode_preissue).replicate(4))
    ex1_instr_vld <= ((ex1_instr_v[3] & (~xu_ex1_flush_3_3)) | (ex1_instr_v[2] & (~tilo)))
    ex1_str_v <= (reduce_or(ex1_instr_valid) & st_ex1)
    f_dcd_ex1_sto_v <= ex1_str_v
    _ex1_bypsel_a_res0_1 = ((cat(ex7_instr_tid, ex7_instr_frt) == cat(ex1_tid_bufw, ex1_instr_fra)) & (ex7_instr_valid & (~ex7_kill_wen)))
    ex1_bypsel_a_res0 <= (_ex1_bypsel_a_res0_1 & ex1_instr_fra_v)
    _ex1_bypsel_c_res0_2 = ((cat(ex7_instr_tid, ex7_instr_frt) == cat(ex1_tid_bufw, ex1_instr_frc)) & (ex7_instr_valid & (~ex7_kill_wen)))
    ex1_bypsel_c_res0 <= (_ex1_bypsel_c_res0_2 & ex1_instr_frc_v)
    _ex1_bypsel_b_res0_3 = ((cat(ex7_instr_tid, ex7_instr_frt) == cat(ex1_tid_bufw, ex1_instr_frb)) & (ex7_instr_valid & (~ex7_kill_wen)))
    ex1_bypsel_b_res0 <= (_ex1_bypsel_b_res0_3 & ex1_instr_frb_v)
    _ex1_bypsel_s_res0_4 = ((cat(ex7_instr_tid, ex7_instr_frt) == cat(ex1_tid_bufw, ex1_instr_frs)) & (ex7_instr_valid & (~ex7_kill_wen)))
    ex1_bypsel_s_res0 <= (_ex1_bypsel_s_res0_4 & ex1_str_v)
    _ex1_bypsel_a_res1_5 = (((cat(ex8_instr_tid, ex8_instr_frt) == cat(ex1_tid_bufw, ex1_instr_fra)) & ex8_instr_v) & (~ex8_kill_wen))
    ex1_bypsel_a_res1 <= (((_ex1_bypsel_a_res1_5 & ex1_instr_fra_v) & (~ex1_bypsel_a_res0)) & (~ex1_bypsel_a_load0))
    _ex1_bypsel_c_res1_6 = (((cat(ex8_instr_tid, ex8_instr_frt) == cat(ex1_tid_bufw, ex1_instr_frc)) & ex8_instr_v) & (~ex8_kill_wen))
    ex1_bypsel_c_res1 <= (((_ex1_bypsel_c_res1_6 & ex1_instr_frc_v) & (~ex1_bypsel_c_res0)) & (~ex1_bypsel_c_load0))
    _ex1_bypsel_b_res1_7 = (((cat(ex8_instr_tid, ex8_instr_frt) == cat(ex1_tid_bufw, ex1_instr_frb)) & ex8_instr_v) & (~ex8_kill_wen))
    ex1_bypsel_b_res1 <= (((_ex1_bypsel_b_res1_7 & ex1_instr_frb_v) & (~ex1_bypsel_b_res0)) & (~ex1_bypsel_b_load0))
    _ex1_bypsel_s_res1_8 = (((cat(ex8_instr_tid, ex8_instr_frt) == cat(ex1_tid_bufw, ex1_instr_frs)) & ex8_instr_v) & (~ex8_kill_wen))
    ex1_bypsel_s_res1 <= (_ex1_bypsel_s_res1_8 & ex1_str_v)
    _ex1_bypsel_a_res2_9 = (((cat(ex9_instr_tid, ex9_instr_frt) == cat(ex1_tid_bufw, ex1_instr_fra)) & ex9_instr_v) & (~ex9_kill_wen))
    _ex1_bypsel_a_res2_10 = ((((_ex1_bypsel_a_res2_9 & ex1_instr_fra_v) & (~ex1_bypsel_a_res0)) & (~ex1_bypsel_a_load0)) & (~ex1_bypsel_a_res1))
    ex1_bypsel_a_res2 <= (_ex1_bypsel_a_res2_10 & (~ex1_bypsel_a_load1))
    _ex1_bypsel_c_res2_11 = (((cat(ex9_instr_tid, ex9_instr_frt) == cat(ex1_tid_bufw, ex1_instr_frc)) & ex9_instr_v) & (~ex9_kill_wen))
    _ex1_bypsel_c_res2_12 = ((((_ex1_bypsel_c_res2_11 & ex1_instr_frc_v) & (~ex1_bypsel_c_res0)) & (~ex1_bypsel_c_load0)) & (~ex1_bypsel_c_res1))
    ex1_bypsel_c_res2 <= (_ex1_bypsel_c_res2_12 & (~ex1_bypsel_c_load1))
    _ex1_bypsel_b_res2_13 = (((cat(ex9_instr_tid, ex9_instr_frt) == cat(ex1_tid_bufw, ex1_instr_frb)) & ex9_instr_v) & (~ex9_kill_wen))
    _ex1_bypsel_b_res2_14 = ((((_ex1_bypsel_b_res2_13 & ex1_instr_frb_v) & (~ex1_bypsel_b_res0)) & (~ex1_bypsel_b_load0)) & (~ex1_bypsel_b_res1))
    ex1_bypsel_b_res2 <= (_ex1_bypsel_b_res2_14 & (~ex1_bypsel_b_load1))
    _ex1_bypsel_s_res2_15 = (((cat(ex9_instr_tid, ex9_instr_frt) == cat(ex1_tid_bufw, ex1_instr_frs)) & ex9_instr_v) & (~ex9_kill_wen))
    ex1_bypsel_s_res2 <= (_ex1_bypsel_s_res2_15 & ex1_str_v)
    ex6_load_addr <= f_fpr_ex6_load_addr
    ex6_reload_addr <= f_fpr_ex6_reload_addr
    ex6_load_v <= f_fpr_ex6_load_v
    ex6_reload_v <= f_fpr_ex6_reload_v
    ex1_bypsel_a_load0 <= (((ex6_load_addr == cat(ex1_tid_bufx, ex1_instr_fra)) & ex6_load_v) & ex1_instr_fra_v)
    ex1_bypsel_c_load0 <= (((ex6_load_addr == cat(ex1_tid_bufx, ex1_instr_frc)) & ex6_load_v) & ex1_instr_frc_v)
    ex1_bypsel_b_load0 <= (((ex6_load_addr == cat(ex1_tid_bufx, ex1_instr_frb)) & ex6_load_v) & ex1_instr_frb_v)
    ex1_bypsel_s_load0 <= (((ex6_load_addr == cat(ex1_tid_bufx, ex1_instr_frs)) & ex6_load_v) & ex1_str_v)
    _ex1_bypsel_a_load1_16 = ((((ex7_load_addr == cat(ex1_tid_bufx, ex1_instr_fra)) & ex7_load_v) & ex1_instr_fra_v) & (~ex1_bypsel_a_load0))
    ex1_bypsel_a_load1 <= (_ex1_bypsel_a_load1_16 & (~ex1_bypsel_a_res0))
    _ex1_bypsel_c_load1_17 = ((((ex7_load_addr == cat(ex1_tid_bufx, ex1_instr_frc)) & ex7_load_v) & ex1_instr_frc_v) & (~ex1_bypsel_c_load0))
    ex1_bypsel_c_load1 <= (_ex1_bypsel_c_load1_17 & (~ex1_bypsel_c_res0))
    _ex1_bypsel_b_load1_18 = ((((ex7_load_addr == cat(ex1_tid_bufx, ex1_instr_frb)) & ex7_load_v) & ex1_instr_frb_v) & (~ex1_bypsel_b_load0))
    ex1_bypsel_b_load1 <= (_ex1_bypsel_b_load1_18 & (~ex1_bypsel_b_res0))
    ex1_bypsel_s_load1 <= (((ex7_load_addr == cat(ex1_tid_bufx, ex1_instr_frs)) & ex7_load_v) & ex1_str_v)
    _ex1_bypsel_a_load2_19 = ((((ex8_load_addr == cat(ex1_tid_bufy, ex1_instr_fra)) & ex8_load_v) & ex1_instr_fra_v) & (~ex1_bypsel_a_load0))
    ex1_bypsel_a_load2 <= (((_ex1_bypsel_a_load2_19 & (~ex1_bypsel_a_res0)) & (~ex1_bypsel_a_load1)) & (~ex1_bypsel_a_res1))
    _ex1_bypsel_c_load2_20 = ((((ex8_load_addr == cat(ex1_tid_bufy, ex1_instr_frc)) & ex8_load_v) & ex1_instr_frc_v) & (~ex1_bypsel_c_load0))
    ex1_bypsel_c_load2 <= (((_ex1_bypsel_c_load2_20 & (~ex1_bypsel_c_res0)) & (~ex1_bypsel_c_load1)) & (~ex1_bypsel_c_res1))
    _ex1_bypsel_b_load2_21 = ((((ex8_load_addr == cat(ex1_tid_bufy, ex1_instr_frb)) & ex8_load_v) & ex1_instr_frb_v) & (~ex1_bypsel_b_load0))
    ex1_bypsel_b_load2 <= (((_ex1_bypsel_b_load2_21 & (~ex1_bypsel_b_res0)) & (~ex1_bypsel_b_load1)) & (~ex1_bypsel_b_res1))
    ex1_bypsel_s_load2 <= (((ex8_load_addr == cat(ex1_tid_bufy, ex1_instr_frs)) & ex8_load_v) & ex1_str_v)
    ex1_bypsel_a_load3 <= (((ex9_load_addr == cat(ex1_tid_bufy, ex1_instr_fra)) & ex9_load_v) & ex1_instr_fra_v)
    ex1_bypsel_c_load3 <= (((ex9_load_addr == cat(ex1_tid_bufy, ex1_instr_frc)) & ex9_load_v) & ex1_instr_frc_v)
    ex1_bypsel_b_load3 <= (((ex9_load_addr == cat(ex1_tid_bufy, ex1_instr_frb)) & ex9_load_v) & ex1_instr_frb_v)
    ex1_bypsel_s_load3 <= (((ex9_load_addr == cat(ex1_tid_bufy, ex1_instr_frs)) & ex9_load_v) & ex1_str_v)
    _ex1_bypsel_a_reload0_22 = ((((ex6_reload_addr == cat(ex1_tid_bufz, ex1_instr_fra)) & ex6_reload_v) & ex1_instr_fra_v) & (~ex1_bypsel_a_load0))
    ex1_bypsel_a_reload0 <= (((_ex1_bypsel_a_reload0_22 & (~ex1_bypsel_a_res0)) & (~ex1_bypsel_a_load1)) & (~ex1_bypsel_a_res1))
    _ex1_bypsel_c_reload0_23 = ((((ex6_reload_addr == cat(ex1_tid_bufz, ex1_instr_frc)) & ex6_reload_v) & ex1_instr_frc_v) & (~ex1_bypsel_c_load0))
    ex1_bypsel_c_reload0 <= (((_ex1_bypsel_c_reload0_23 & (~ex1_bypsel_c_res0)) & (~ex1_bypsel_c_load1)) & (~ex1_bypsel_c_res1))
    _ex1_bypsel_b_reload0_24 = ((((ex6_reload_addr == cat(ex1_tid_bufz, ex1_instr_frb)) & ex6_reload_v) & ex1_instr_frb_v) & (~ex1_bypsel_b_load0))
    ex1_bypsel_b_reload0 <= (((_ex1_bypsel_b_reload0_24 & (~ex1_bypsel_b_res0)) & (~ex1_bypsel_b_load1)) & (~ex1_bypsel_b_res1))
    ex1_bypsel_s_reload0 <= (((ex6_reload_addr == cat(ex1_tid_bufz, ex1_instr_frs)) & ex6_reload_v) & ex1_str_v)
    _ex1_bypsel_a_reload1_25 = ((((ex7_reload_addr == cat(ex1_tid_bufz, ex1_instr_fra)) & ex7_reload_v) & ex1_instr_fra_v) & (~ex1_bypsel_a_reload0))
    _ex1_bypsel_a_reload1_26 = (((_ex1_bypsel_a_reload1_25 & (~ex1_bypsel_a_res0)) & (~ex1_bypsel_a_load0)) & (~ex1_bypsel_a_res0))
    ex1_bypsel_a_reload1 <= ((_ex1_bypsel_a_reload1_26 & (~ex1_bypsel_a_load1)) & (~ex1_bypsel_a_res1))
    _ex1_bypsel_c_reload1_27 = ((((ex7_reload_addr == cat(ex1_tid_bufz, ex1_instr_frc)) & ex7_reload_v) & ex1_instr_frc_v) & (~ex1_bypsel_c_reload0))
    _ex1_bypsel_c_reload1_28 = (((_ex1_bypsel_c_reload1_27 & (~ex1_bypsel_c_res0)) & (~ex1_bypsel_c_load0)) & (~ex1_bypsel_c_res0))
    ex1_bypsel_c_reload1 <= ((_ex1_bypsel_c_reload1_28 & (~ex1_bypsel_c_load1)) & (~ex1_bypsel_c_res1))
    _ex1_bypsel_b_reload1_29 = ((((ex7_reload_addr == cat(ex1_tid_bufz, ex1_instr_frb)) & ex7_reload_v) & ex1_instr_frb_v) & (~ex1_bypsel_b_reload0))
    _ex1_bypsel_b_reload1_30 = (((_ex1_bypsel_b_reload1_29 & (~ex1_bypsel_b_res0)) & (~ex1_bypsel_b_load0)) & (~ex1_bypsel_b_res0))
    ex1_bypsel_b_reload1 <= ((_ex1_bypsel_b_reload1_30 & (~ex1_bypsel_b_load1)) & (~ex1_bypsel_b_res1))
    ex1_bypsel_s_reload1 <= (((ex7_reload_addr == cat(ex1_tid_bufz, ex1_instr_frs)) & ex7_reload_v) & ex1_str_v)
    _ex1_bypsel_a_reload2_31 = ((((ex8_reload_addr == cat(ex1_tid_bufz, ex1_instr_fra)) & ex8_reload_v) & ex1_instr_fra_v) & (~ex1_bypsel_a_reload0))
    _ex1_bypsel_a_reload2_32 = (((_ex1_bypsel_a_reload2_31 & (~ex1_bypsel_a_res0)) & (~ex1_bypsel_a_reload1)) & (~ex1_bypsel_a_res1))
    _ex1_bypsel_a_reload2_33 = (((_ex1_bypsel_a_reload2_32 & (~ex1_bypsel_a_load0)) & (~ex1_bypsel_a_res0)) & (~ex1_bypsel_a_load1))
    ex1_bypsel_a_reload2 <= (_ex1_bypsel_a_reload2_33 & (~ex1_bypsel_a_res1))
    _ex1_bypsel_c_reload2_34 = ((((ex8_reload_addr == cat(ex1_tid_bufz, ex1_instr_frc)) & ex8_reload_v) & ex1_instr_frc_v) & (~ex1_bypsel_c_reload0))
    _ex1_bypsel_c_reload2_35 = (((_ex1_bypsel_c_reload2_34 & (~ex1_bypsel_c_res0)) & (~ex1_bypsel_c_reload1)) & (~ex1_bypsel_c_res1))
    _ex1_bypsel_c_reload2_36 = (((_ex1_bypsel_c_reload2_35 & (~ex1_bypsel_c_load0)) & (~ex1_bypsel_c_res0)) & (~ex1_bypsel_c_load1))
    ex1_bypsel_c_reload2 <= (_ex1_bypsel_c_reload2_36 & (~ex1_bypsel_c_res1))
    _ex1_bypsel_b_reload2_37 = ((((ex8_reload_addr == cat(ex1_tid_bufz, ex1_instr_frb)) & ex8_reload_v) & ex1_instr_frb_v) & (~ex1_bypsel_b_reload0))
    _ex1_bypsel_b_reload2_38 = (((_ex1_bypsel_b_reload2_37 & (~ex1_bypsel_b_res0)) & (~ex1_bypsel_b_reload1)) & (~ex1_bypsel_b_res1))
    _ex1_bypsel_b_reload2_39 = (((_ex1_bypsel_b_reload2_38 & (~ex1_bypsel_b_load0)) & (~ex1_bypsel_b_res0)) & (~ex1_bypsel_b_load1))
    ex1_bypsel_b_reload2 <= (_ex1_bypsel_b_reload2_39 & (~ex1_bypsel_b_res1))
    ex1_bypsel_s_reload2 <= (((ex8_reload_addr == cat(ex1_tid_bufz, ex1_instr_frs)) & ex8_reload_v) & ex1_str_v)
    f_dcd_ex1_bypsel_a_res1 <= ex1_bypsel_a_res1
    f_dcd_ex1_bypsel_b_res1 <= ex1_bypsel_b_res1
    f_dcd_ex1_bypsel_c_res1 <= ex1_bypsel_c_res1
    f_dcd_ex1_bypsel_a_load1 <= ex1_bypsel_a_load1
    f_dcd_ex1_bypsel_b_load1 <= ex1_bypsel_b_load1
    f_dcd_ex1_bypsel_c_load1 <= ex1_bypsel_c_load1
    f_dcd_ex1_bypsel_a_reload1 <= ex1_bypsel_a_reload1
    f_dcd_ex1_bypsel_b_reload1 <= ex1_bypsel_b_reload1
    f_dcd_ex1_bypsel_c_reload1 <= ex1_bypsel_c_reload1
    f_dcd_ex1_bypsel_s_res1 <= ex1_bypsel_s_res1
    f_dcd_ex1_bypsel_s_load1 <= ex1_bypsel_s_load1
    f_dcd_ex1_bypsel_s_reload1 <= ex1_bypsel_s_reload1
    f_dcd_ex1_bypsel_a_res2 <= ex1_bypsel_a_res2
    f_dcd_ex1_bypsel_b_res2 <= ex1_bypsel_b_res2
    f_dcd_ex1_bypsel_c_res2 <= ex1_bypsel_c_res2
    f_dcd_ex1_bypsel_a_load2 <= ex1_bypsel_a_load2
    f_dcd_ex1_bypsel_b_load2 <= ex1_bypsel_b_load2
    f_dcd_ex1_bypsel_c_load2 <= ex1_bypsel_c_load2
    f_dcd_ex1_bypsel_a_reload2 <= ex1_bypsel_a_reload2
    f_dcd_ex1_bypsel_b_reload2 <= ex1_bypsel_b_reload2
    f_dcd_ex1_bypsel_c_reload2 <= ex1_bypsel_c_reload2
    f_dcd_ex1_bypsel_s_res2 <= ex1_bypsel_s_res2
    f_dcd_ex1_bypsel_s_load2 <= ex1_bypsel_s_load2
    f_dcd_ex1_bypsel_s_reload2 <= ex1_bypsel_s_reload2
    f_dcd_ex1_bypsel_a_res0 <= ex1_bypsel_a_res0
    f_dcd_ex1_bypsel_a_load0 <= ex1_bypsel_a_load0
    f_dcd_ex1_bypsel_a_reload0 <= ex1_bypsel_a_reload0
    f_dcd_ex1_bypsel_b_res0 <= ex1_bypsel_b_res0
    f_dcd_ex1_bypsel_b_load0 <= ex1_bypsel_b_load0
    f_dcd_ex1_bypsel_b_reload0 <= ex1_bypsel_b_reload0
    f_dcd_ex1_bypsel_c_res0 <= ex1_bypsel_c_res0
    f_dcd_ex1_bypsel_c_load0 <= ex1_bypsel_c_load0
    f_dcd_ex1_bypsel_c_reload0 <= ex1_bypsel_c_reload0
    f_dcd_ex1_bypsel_s_res0 <= ex1_bypsel_s_res0
    f_dcd_ex1_bypsel_s_load0 <= ex1_bypsel_s_load0
    f_dcd_ex1_bypsel_s_reload0 <= ex1_bypsel_s_reload0
    _ex1_byp_a_40 = ((((ex1_bypsel_a_res0 | ex1_bypsel_a_res1) | ex1_bypsel_a_res2) | ex1_bypsel_a_load0) | ex1_bypsel_a_load1)
    ex1_byp_a <= ((((_ex1_byp_a_40 | ex1_bypsel_a_load2) | ex1_bypsel_a_reload0) | ex1_bypsel_a_reload1) | ex1_bypsel_a_reload2)
    _ex1_byp_b_41 = ((((ex1_bypsel_b_res0 | ex1_bypsel_b_res1) | ex1_bypsel_b_res2) | ex1_bypsel_b_load0) | ex1_bypsel_b_load1)
    ex1_byp_b <= ((((_ex1_byp_b_41 | ex1_bypsel_b_load2) | ex1_bypsel_b_reload0) | ex1_bypsel_b_reload1) | ex1_bypsel_b_reload2)
    _ex1_byp_c_42 = ((((ex1_bypsel_c_res0 | ex1_bypsel_c_res1) | ex1_bypsel_c_res2) | ex1_bypsel_c_load0) | ex1_bypsel_c_load1)
    ex1_byp_c <= ((((_ex1_byp_c_42 | ex1_bypsel_c_load2) | ex1_bypsel_c_reload0) | ex1_bypsel_c_reload1) | ex1_bypsel_c_reload2)
    ex1_fra_v <= (ex1_instr_fra_v & (~ex1_byp_a))
    ex1_frb_v <= (ex1_instr_frb_v & (~ex1_byp_b))
    ex1_frc_v <= (ex1_instr_frc_v & (~ex1_byp_c))
    _ex1_frs_byp_43 = ((((ex1_bypsel_s_res0 | ex1_bypsel_s_res1) | ex1_bypsel_s_res2) | ex1_bypsel_s_load0) | ex1_bypsel_s_load1)
    ex1_frs_byp <= ((((_ex1_frs_byp_43 | ex1_bypsel_s_load2) | ex1_bypsel_s_reload0) | ex1_bypsel_s_reload1) | ex1_bypsel_s_reload2)
    ex2_frs_byp_din <= (ex1_frs_byp & ex1_str_v)
    _ex1_abort_a_din_44 = (((ex1_bypsel_a_load0 & ex6_abort_lq) | (ex1_bypsel_a_load1 & ex7_abort_lq)) | (ex1_bypsel_a_load2 & ex8_abort_lq))
    _ex1_abort_a_din_45 = (((_ex1_abort_a_din_44 | (ex1_bypsel_a_load3 & ex9_abort_lq)) | (ex1_bypsel_a_res0 & ex7_abort)) | (ex1_bypsel_a_res1 & ex8_abort))
    ex1_abort_a_din <= ((_ex1_abort_a_din_45 | (ex1_bypsel_a_res2 & ex9_abort)) & ex1_instr_vld)
    _ex1_abort_b_din_46 = (((ex1_bypsel_b_load0 & ex6_abort_lq) | (ex1_bypsel_b_load1 & ex7_abort_lq)) | (ex1_bypsel_b_load2 & ex8_abort_lq))
    _ex1_abort_b_din_47 = (((_ex1_abort_b_din_46 | (ex1_bypsel_b_load3 & ex9_abort_lq)) | (ex1_bypsel_b_res0 & ex7_abort)) | (ex1_bypsel_b_res1 & ex8_abort))
    ex1_abort_b_din <= ((_ex1_abort_b_din_47 | (ex1_bypsel_b_res2 & ex9_abort)) & ex1_instr_vld)
    _ex1_abort_c_din_48 = (((ex1_bypsel_c_load0 & ex6_abort_lq) | (ex1_bypsel_c_load1 & ex7_abort_lq)) | (ex1_bypsel_c_load2 & ex8_abort_lq))
    _ex1_abort_c_din_49 = (((_ex1_abort_c_din_48 | (ex1_bypsel_c_load3 & ex9_abort_lq)) | (ex1_bypsel_c_res0 & ex7_abort)) | (ex1_bypsel_c_res1 & ex8_abort))
    ex1_abort_c_din <= ((_ex1_abort_c_din_49 | (ex1_bypsel_c_res2 & ex9_abort)) & ex1_instr_vld)
    _ex1_abort_s_din_50 = (((ex1_bypsel_s_load0 & ex6_abort_lq) | (ex1_bypsel_s_load1 & ex7_abort_lq)) | (ex1_bypsel_s_load2 & ex8_abort_lq))
    _ex1_abort_s_din_51 = (((_ex1_abort_s_din_50 | (ex1_bypsel_s_load3 & ex9_abort_lq)) | (ex1_bypsel_s_res0 & ex7_abort)) | (ex1_bypsel_s_res1 & ex8_abort))
    ex1_abort_s_din <= ((_ex1_abort_s_din_51 | (ex1_bypsel_s_res2 & ex9_abort)) & ex1_instr_vld)
    ex1_primary <= ex1_instr[31..26]
    ex1_sec_xform <= ex1_instr[10..1]
    ex1_sec_aform <= ex1_instr[5..1]
    ex1_v <= (ex1_instr_v[3] | ex1_instr_v[2])
    ex1_axu_v <= (ex1_v | ex1_perr_sm_instr_v)
    ex1_dp <= (((ex1_primary == lit(63, width: 6)) & ex1_v) & (~ex1_perr_sm_instr_v))
    ex1_sp <= (((ex1_primary == lit(59, width: 6)) & ex1_v) & (~ex1_perr_sm_instr_v))
    ex1_dporsp <= (ex1_dp | ex1_sp)
    ex1_fabs <= (ex1_dp & (ex1_sec_xform == lit(0x108, width: 10)))
    ex1_fadd <= (ex1_dporsp & (ex1_sec_aform == lit(21, width: 5)))
    ex1_fcfid <= (ex1_dp & (ex1_sec_xform == lit(0x34e, width: 10)))
    ex1_fcfidu <= (ex1_dp & (ex1_sec_xform == lit(0x3ce, width: 10)))
    ex1_fcfids <= (ex1_sp & (ex1_sec_xform == lit(0x34e, width: 10)))
    ex1_fcfidus <= (ex1_sp & (ex1_sec_xform == lit(0x3ce, width: 10)))
    ex1_fcfiwu <= (ex1_dp & (ex1_sec_xform == lit(206, width: 10)))
    ex1_fcfiwus <= (ex1_sp & (ex1_sec_xform == lit(206, width: 10)))
    ex1_fcmpo <= (ex1_dp & (ex1_sec_xform == lit(32, width: 10)))
    ex1_fcmpu <= (ex1_dp & (ex1_sec_xform == lit(0, width: 10)))
    ex1_fcpsgn <= (ex1_dp & (ex1_sec_xform == lit(8, width: 10)))
    ex1_fctid <= (ex1_dp & (ex1_sec_xform == lit(0x32e, width: 10)))
    ex1_fctidu <= (ex1_dp & (ex1_sec_xform == lit(0x3ae, width: 10)))
    ex1_fctidz <= (ex1_dp & (ex1_sec_xform == lit(0x32f, width: 10)))
    ex1_fctiduz <= (ex1_dp & (ex1_sec_xform == lit(0x3af, width: 10)))
    ex1_fctiw <= (ex1_dp & (ex1_sec_xform == lit(14, width: 10)))
    ex1_fctiwu <= (ex1_dp & (ex1_sec_xform == lit(142, width: 10)))
    ex1_fctiwz <= (ex1_dp & (ex1_sec_xform == lit(15, width: 10)))
    ex1_fctiwuz <= (ex1_dp & (ex1_sec_xform == lit(143, width: 10)))
    ex1_fdiv <= (ex1_dp & (ex1_sec_aform == lit(18, width: 5)))
    ex1_fdivs <= (ex1_sp & (ex1_sec_aform == lit(18, width: 5)))
    ex0_fdiv <= ((rv_axu0_ex0_instr[31..26] == lit(63, width: 6)) & (rv_axu0_ex0_instr[5..1] == lit(18, width: 5)))
    ex0_fdivs <= ((rv_axu0_ex0_instr[31..26] == lit(59, width: 6)) & (rv_axu0_ex0_instr[5..1] == lit(18, width: 5)))
    ex1_fmadd <= (ex1_dporsp & (ex1_sec_aform == lit(29, width: 5)))
    ex1_fmr <= (ex1_dp & (ex1_sec_xform == lit(72, width: 10)))
    ex1_fmsub <= (ex1_dporsp & (ex1_sec_aform == lit(28, width: 5)))
    ex1_fmul <= (ex1_dporsp & ((ex1_sec_aform == lit(25, width: 5)) | (ex1_sec_aform == lit(17, width: 5))))
    ex1_fnabs <= (ex1_dp & (ex1_sec_xform == lit(136, width: 10)))
    ex1_fneg <= (ex1_dp & (ex1_sec_xform == lit(40, width: 10)))
    ex1_fnmadd <= (ex1_dporsp & (ex1_sec_aform == lit(31, width: 5)))
    ex1_fnmsub <= (ex1_dporsp & (ex1_sec_aform == lit(30, width: 5)))
    ex1_fres <= (ex1_dporsp & (ex1_sec_aform == lit(24, width: 5)))
    ex1_frim <= (ex1_dp & (ex1_sec_xform == lit(0x1e8, width: 10)))
    ex1_frin <= (ex1_dp & (ex1_sec_xform == lit(0x188, width: 10)))
    ex1_frip <= (ex1_dp & (ex1_sec_xform == lit(0x1c8, width: 10)))
    ex1_friz <= (ex1_dp & (ex1_sec_xform == lit(0x1a8, width: 10)))
    ex1_frsp <= (ex1_dp & (ex1_sec_xform == lit(12, width: 10)))
    ex1_frsqrte <= (ex1_dporsp & (ex1_sec_aform == lit(26, width: 5)))
    ex1_fsel <= ((ex1_dp & (ex1_sec_aform == lit(23, width: 5))) | (~perr_sm_l2[2]))
    ex1_fsqrt <= (ex1_dp & (ex1_sec_aform == lit(22, width: 5)))
    ex1_fsqrts <= (ex1_sp & (ex1_sec_aform == lit(22, width: 5)))
    ex0_fsqrt <= ((rv_axu0_ex0_instr[31..26] == lit(63, width: 6)) & (rv_axu0_ex0_instr[5..1] == lit(22, width: 5)))
    ex0_fsqrts <= ((rv_axu0_ex0_instr[31..26] == lit(59, width: 6)) & (rv_axu0_ex0_instr[5..1] == lit(22, width: 5)))
    ex1_fsub <= (ex1_dporsp & (ex1_sec_aform == lit(20, width: 5)))
    ex1_mcrfs <= (ex1_dp & (ex1_sec_xform == lit(64, width: 10)))
    ex1_mffs <= (ex1_dp & (ex1_sec_xform == lit(0x247, width: 10)))
    ex1_mtfsb0 <= (ex1_dp & (ex1_sec_xform == lit(70, width: 10)))
    ex1_mtfsb1 <= (ex1_dp & (ex1_sec_xform == lit(38, width: 10)))
    ex1_mtfsf <= (ex1_dp & (ex1_sec_xform == lit(0x2c7, width: 10)))
    ex1_mtfsfi <= (ex1_dp & (ex1_sec_xform == lit(134, width: 10)))
    ex1_loge <= (ex1_dporsp & (ex1_sec_xform == lit(229, width: 10)))
    ex1_expte <= (ex1_dporsp & (ex1_sec_xform == lit(197, width: 10)))
    ex1_prenorm <= (ex1_dporsp & (ex1_sec_xform[4..0] == lit(16, width: 5)))
    ex1_ftdiv <= (ex1_dp & (ex1_sec_xform == lit(128, width: 10)))
    ex1_ftsqrt <= (ex1_dp & (ex1_sec_xform == lit(160, width: 10)))
    ex1_cr_val <= (ex1_fcmpu | ex1_fcmpo)
    ex1_record <= (((((ex1_dporsp & ex1_instr[0]) & (~ex1_cr_val)) & (~ex1_mcrfs)) & (~ex1_ftdiv)) & (~ex1_ftsqrt))
    ex1_moves <= ((((ex1_fmr | ex1_fabs) | ex1_fnabs) | ex1_fneg) | ex1_fcpsgn)
    _ex1_to_ints_52 = ((((((ex1_fctid | ex1_fctidu) | ex1_fctidz) | ex1_fctiduz) | ex1_fctiw) | ex1_fctiwu) | ex1_fctiwz)
    ex1_to_ints <= (_ex1_to_ints_52 | ex1_fctiwuz)
    ex1_from_ints <= (((((ex1_fcfid | ex1_fcfidu) | ex1_fcfids) | ex1_fcfidus) | ex1_fcfiwu) | ex1_fcfiwus)
    ex1_fpscr_moves <= ((((ex1_mtfsb0 | ex1_mtfsb1) | ex1_mtfsf) | ex1_mtfsfi) | ex1_mcrfs)
    ex1_kill_wen <= ((((ex1_cr_val | ex1_fpscr_moves) | ex1_ftdiv) | ex1_ftsqrt) | ex1_ucode_preissue)
    ex1_fdivsqrt_start_din <= (ex1_fdivsqrt_start & (~ex1_ucode_preissue).replicate(2))
    ex1_mtfsf_l <= ex1_instr[25]
    ex1_mtfsf_w <= ex1_instr[16]
    ex1_fpscr_bit_data <= ((ex1_instr[15..12] | ex1_mtfsb1.replicate(4)) & (~((ex1_mtfsb0 | ex1_mtfsf) | ex1_mcrfs)).replicate(4))
    ex1_fpscr_bit_mask <= (((ex1_mtfsb_bt | ex1_mtfsfi.replicate(4)) | ex1_mtfsf.replicate(4)) | ex1_mcrfs.replicate(4))
    ex1_mtfsf_nib <= ((ex1_instr[24..17] | ex1_mtfsf_l.replicate(8)) & (~((~ex1_mtfsf_l) & ex1_mtfsf_w).replicate(8)))
    f_dcd_ex1_fpscr_bit_data_b <= (~ex1_fpscr_bit_data)
    f_dcd_ex1_fpscr_bit_mask_b <= (~ex1_fpscr_bit_mask)
    f_dcd_ex1_fpscr_nib_mask_b <= (~ex1_fpscr_nib_mask)
    f_dcd_ex1_thread <= ex1_instr_v[3..2]
    f_dcd_ex1_aop_valid <= ex1_instr_fra_v
    f_dcd_ex1_cop_valid <= (ex1_instr_frc_v | ((~perr_sm_l2[2]) & ex1_perr_sm_instr_v))
    f_dcd_ex1_bop_valid <= (ex1_instr_frb_v | ((~perr_sm_l2[2]) & ex1_perr_sm_instr_v))
    f_dcd_ex1_sp <= (ex1_sp & (~((ex1_fcfids | ex1_fcfiwus) | ex1_fcfidus)))
    f_dcd_ex1_emin_dp <= tilo
    f_dcd_ex1_emin_sp <= ex1_frsp
    f_dcd_ex1_force_pass_b <= (~(((((ex1_fmr | ex1_fabs) | ex1_fnabs) | ex1_fneg) | ex1_mtfsf) | ex1_fcpsgn))
    f_dcd_ex1_fsel_b <= (~ex1_fsel)
    f_dcd_ex1_from_integer_b <= (~ex1_from_ints)
    f_dcd_ex1_to_integer_b <= (~((((ex1_to_ints | ex1_frim) | ex1_frin) | ex1_frip) | ex1_friz))
    f_dcd_ex1_rnd_to_int_b <= (~(((ex1_frim | ex1_frin) | ex1_frip) | ex1_friz))
    f_dcd_ex1_math_b <= (~((((((ex1_fmul | ex1_fmadd) | ex1_fmsub) | ex1_fadd) | ex1_fsub) | ex1_fnmsub) | ex1_fnmadd))
    f_dcd_ex1_est_recip_b <= (~ex1_fres)
    f_dcd_ex1_est_rsqrt_b <= (~ex1_frsqrte)
    f_dcd_ex1_move_b <= (~ex1_moves)
    f_dcd_ex1_prenorm_b <= (~ex1_prenorm)
    f_dcd_ex1_frsp_b <= (~ex1_frsp)
    f_dcd_ex1_compare_b <= (~ex1_cr_val)
    f_dcd_ex1_ordered_b <= (~ex1_fcmpo)
    f_dcd_ex1_sp_conv_b <= (~((ex1_fcfids | ex1_fcfidus) | ex1_fcfiwus))
    _f_dcd_ex1_uns_b_53 = ((((((ex1_fcfidu | ex1_fcfidus) | ex1_fcfiwu) | ex1_fcfiwus) | ex1_fctidu) | ex1_fctiduz) | ex1_fctiwu)
    f_dcd_ex1_uns_b <= (~(_f_dcd_ex1_uns_b_53 | ex1_fctiwuz))
    f_dcd_ex1_word_b <= (~(((((ex1_fctiw | ex1_fctiwu) | ex1_fctiwz) | ex1_fctiwuz) | ex1_fcfiwu) | ex1_fcfiwus))
    f_dcd_ex1_sub_op_b <= (~(((ex1_fsub | ex1_fmsub) | ex1_fnmsub) | ex1_cr_val))
    f_dcd_ex1_inv_sign_b <= (~(ex1_fnmadd | ex1_fnmsub))
    f_dcd_ex1_sgncpy_b <= (~ex1_fcpsgn)
    f_dcd_ex1_mv_to_scr_b <= (~((((ex1_mcrfs | ex1_mtfsf) | ex1_mtfsfi) | ex1_mtfsb0) | ex1_mtfsb1))
    f_dcd_ex1_mv_from_scr_b <= (~ex1_mffs)
    f_dcd_ex1_mtfsbx_b <= (~(ex1_mtfsb0 | ex1_mtfsb1))
    f_dcd_ex1_mcrfs_b <= (~ex1_mcrfs)
    f_dcd_ex1_mtfsf_b <= (~ex1_mtfsf)
    f_dcd_ex1_mtfsfi_b <= (~ex1_mtfsfi)
    ex0_instr_vld <= reduce_or(ex0_instr_valid)
    f_dcd_ex0_div <= ((ex0_fdiv & ex0_instr_vld) & (~ex0_ucode_preissue))
    f_dcd_ex0_divs <= ((ex0_fdivs & ex0_instr_vld) & (~ex0_ucode_preissue))
    f_dcd_ex0_sqrt <= ((ex0_fsqrt & ex0_instr_vld) & (~ex0_ucode_preissue))
    f_dcd_ex0_sqrts <= ((ex0_fsqrts & ex0_instr_vld) & (~ex0_ucode_preissue))
    f_dcd_ex0_record_v <= rv_axu0_ex0_instr[0]
    f_dcd_ex2_divsqrt_v <= reduce_or(ex2_fdivsqrt_start)
    f_dcd_ex1_itag <= ex1_itag
    _f_dcd_flush_54 = ((cp_flush_q | cat(xu_ex3_flush_3_3, tilo)) | (ex3_fdivsqrt_start & f_ex3_b_den_flush.replicate(2)))
    f_dcd_flush <= (_f_dcd_flush_54 | (ex3_fdivsqrt_start & (ex3_abort_a | ex3_abort_b).replicate(2)))
    f_dcd_ex1_mad_act <= ((ex1_v | ex2_axu_v) | ex1_perr_sm_instr_v)
    f_dcd_ex1_sto_act <= ex1_str_v
    ex1_rnd0 <= (ex1_frim | ex1_frip)
    ex1_rnd1 <= (((((ex1_fctidz | ex1_fctiwz) | ex1_fctiduz) | ex1_fctiwuz) | ex1_friz) | ex1_frim)
    _f_dcd_ex1_op_rnd_v_b_55 = ((((((ex1_fctidz | ex1_fctiwz) | ex1_fctiduz) | ex1_fctiwuz) | ex1_frim) | ex1_frin) | ex1_frip)
    f_dcd_ex1_op_rnd_v_b <= (~(_f_dcd_ex1_op_rnd_v_b_55 | ex1_friz))
    f_dcd_ex1_op_rnd_b <= (~cat(ex1_rnd0, ex1_rnd1))
    f_dcd_ex1_thread_b <= (~ex1_instr_v)
    pri_ex1 <= ex1_instr[31..26]
    sec_ex1 <= ex1_instr[11..0]
    _st_ex1_56 = (((((((~pri_ex1[5]) & pri_ex1[4]) & pri_ex1[3]) & pri_ex1[2]) & pri_ex1[1]) & pri_ex1[0]) & sec_ex1[11])
    _st_ex1_57 = (((((_st_ex1_56 & (~sec_ex1[10])) & (~sec_ex1[9])) & (~sec_ex1[8])) & sec_ex1[7]) & (~sec_ex1[5]))
    _st_ex1_58 = (((((((~pri_ex1[5]) & pri_ex1[4]) & pri_ex1[3]) & pri_ex1[2]) & pri_ex1[1]) & pri_ex1[0]) & sec_ex1[10])
    _st_ex1_59 = ((((((_st_ex1_58 & (~sec_ex1[9])) & sec_ex1[8]) & sec_ex1[7]) & sec_ex1[6]) & sec_ex1[5]) & sec_ex1[4])
    _st_ex1_60 = (((((_st_ex1_57 & (~sec_ex1[4])) & (~sec_ex1[3])) & sec_ex1[2]) & sec_ex1[1]) | ((_st_ex1_59 & sec_ex1[3]) & sec_ex1[2]))
    _st_ex1_61 = ((((((_st_ex1_58 & (~sec_ex1[9])) & sec_ex1[8]) & sec_ex1[7]) & (~sec_ex1[6])) & sec_ex1[5]) & sec_ex1[4])
    _st_ex1_62 = ((((((_st_ex1_58 & sec_ex1[8]) & sec_ex1[7]) & (~sec_ex1[6])) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3])
    _st_ex1_63 = ((_st_ex1_60 | ((_st_ex1_61 & sec_ex1[3]) & sec_ex1[1])) | ((_st_ex1_62 & sec_ex1[2]) & sec_ex1[1]))
    _st_ex1_64 = ((((((_st_ex1_58 & (~sec_ex1[9])) & sec_ex1[8]) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3]) & sec_ex1[2])
    st_ex1 <= ((_st_ex1_63 | (_st_ex1_64 & sec_ex1[1])) | (((pri_ex1[5] & pri_ex1[4]) & (~pri_ex1[3])) & pri_ex1[2]))
    _single_precision_ldst_65 = (((((_st_ex1_58 & (~sec_ex1[9])) & sec_ex1[3]) & sec_ex1[2]) & (~sec_ex1[1])) | ((_st_ex1_58 & (~sec_ex1[9])) & (~sec_ex1[7])))
    single_precision_ldst <= (_single_precision_ldst_65 | ((pri_ex1[5] & (~pri_ex1[3])) & (~pri_ex1[1])))
    _int_word_ldst_66 = (((((_st_ex1_56 & (~sec_ex1[9])) & (~sec_ex1[8])) & (~sec_ex1[5])) & (~sec_ex1[4])) & (~sec_ex1[3]))
    _int_word_ldst_67 = (((((((~pri_ex1[5]) & pri_ex1[4]) & pri_ex1[3]) & pri_ex1[2]) & pri_ex1[1]) & pri_ex1[0]) & sec_ex1[9])
    _int_word_ldst_68 = ((((((_int_word_ldst_67 & sec_ex1[7]) & sec_ex1[5]) & (~sec_ex1[4])) & sec_ex1[3]) & sec_ex1[2]) & sec_ex1[1])
    _int_word_ldst_69 = ((((_int_word_ldst_66 & sec_ex1[2]) & sec_ex1[1]) | _int_word_ldst_68) | ((((_st_ex1_58 & (~sec_ex1[9])) & (~sec_ex1[8])) & sec_ex1[3]) & (~sec_ex1[2])))
    int_word_ldst <= (_int_word_ldst_69 | ((_st_ex1_58 & (~sec_ex1[6])) & (~sec_ex1[2])))
    f_dcd_ex1_sto_dp <= (~single_precision_ldst)
    f_dcd_ex1_sto_sp <= (single_precision_ldst & (~int_word_ldst))
    f_dcd_ex1_sto_wd <= (single_precision_ldst & int_word_ldst)
    _sign_ext_ldst_70 = (((((_st_ex1_58 & (~sec_ex1[9])) & (~sec_ex1[8])) & sec_ex1[3]) & (~sec_ex1[2])) & (~sec_ex1[1]))
    sign_ext_ldst <= (_sign_ext_ldst_70 | (((_int_word_ldst_67 & (~sec_ex1[8])) & sec_ex1[7]) & (~sec_ex1[6])))
    f_dcd_ex1_log2e_b <= (~ex1_loge)
    f_dcd_ex1_pow2e_b <= (~ex1_expte)
    f_dcd_ex1_ftdiv <= ex1_ftdiv
    f_dcd_ex1_ftsqrt <= ex1_ftsqrt
    ex2_cr_val_din <= ((ex1_cr_val | ex1_ftdiv) | ex1_ftsqrt)
    ex1_ucode_preissue_din <= (ex1_ucode_preissue & reduce_or(ex1_instr_valid))
    ex2_instr_valid <= (ex2_instr_v & (~xu_ex2_flush))
    ex2_v <= (ex2_instr_v[3] | ex2_instr_v[2])
    ex2_axu_v <= ((ex2_v | ex2_fdivsqrt_start[1]) | ex2_fdivsqrt_start[0])
    ex2_instr_vld <= ((ex2_instr_v[3] & (~xu_ex2_flush_3_3)) | (ex2_instr_v[2] & (~tilo)))
    ex2_str_valid <= (ex2_str_v & reduce_or(ex2_instr_valid))
    ex2_fra_valid <= (ex2_fra_v & (reduce_or(ex2_instr_valid) | reduce_or(ex2_fdivsqrt_start)))
    ex2_frb_valid <= (ex2_frb_v & (reduce_or(ex2_instr_valid) | reduce_or(ex2_fdivsqrt_start)))
    ex2_frc_valid <= (ex2_frc_v & reduce_or(ex2_instr_valid))
    ex2_ifar_val <= ex2_instr_valid
    fu_lq_ex2_store_data_val <= (((ex2_str_valid & ex2_instr_valid[3]) & (~ex2_ucode_preissue)) & (~ex2_abort_s))
    fu_lq_ex2_store_itag <= ex2_itag
    ex2_fdivsqrt_start_din <= (ex2_fdivsqrt_start & (~cat(xu_ex2_flush_3_3, tilo)))
    ex2_abort_a <= ex2_abort_a_q
    ex2_abort_b <= ex2_abort_b_q
    ex2_abort_c <= ex2_abort_c_q
    ex2_abort_s <= ex2_abort_s_q
    ex2_abort_a_din <= (ex2_abort_a & (ex2_instr_vld | reduce_or(ex2_fdivsqrt_start_din)))
    ex2_abort_b_din <= (ex2_abort_b & (ex2_instr_vld | reduce_or(ex2_fdivsqrt_start_din)))
    ex2_abort_c_din <= (ex2_abort_c & ex2_instr_vld)
    ex2_abort_s_din <= (ex2_abort_s & ex2_instr_vld)
    axu0_rv_ex2_s1_abort <= ex2_abort_a
    axu0_rv_ex2_s2_abort <= ex2_abort_b
    axu0_rv_ex2_s3_abort <= (ex2_abort_c | ex2_abort_s)
    ex2_ucode_preissue_din <= (ex2_ucode_preissue & reduce_or(ex2_instr_valid))
    ex3_instr_valid <= (ex3_instr_v & (~xu_ex3_flush))
    f_dcd_ex2_divsqrt_hole_v <= (((~reduce_or(ex2_instr_v)) & (~reduce_or(ex0_instr_v))) & perr_sm_l2[2])
    _ex3_n_flush_71 = ((ex3_instr_valid | reduce_or(ex3_fdivsqrt_start.replicate(4)).replicate(4)) & f_ex3_b_den_flush.replicate(4))
    ex3_n_flush <= (_ex3_n_flush_71 & (~ex3_ucode_preissue.replicate(4)))
    _ex3_flush2ucode_72 = ((ex3_instr_v | reduce_or(ex3_fdivsqrt_start.replicate(4)).replicate(4)) & f_ex3_b_den_flush.replicate(4))
    ex3_flush2ucode <= (_ex3_flush2ucode_72 & (~xu_ex3_flush))
    ex3_store_valid <= ex3_store_v
    ex3_fdivsqrt_start_din <= (ex3_fdivsqrt_start & (~cat(xu_ex3_flush_3_3, tilo)))
    _ex3_instr_vld_73 = ((ex3_instr_v[3..2] & (~cat(xu_ex3_flush_3_3, tilo))) | (ex3_fdivsqrt_start & (~cat(xu_ex3_flush_3_3, tilo))))
    ex3_instr_vld <= reduce_or(_ex3_instr_vld_73)
    ex3_abort_din <= ((((ex3_abort_a | ex3_abort_b) | ex3_abort_c) | ex3_abort_s) & ex3_instr_vld)
    fu_lq_ex3_abort <= ex3_abort_s
    ex3_ucode_preissue_din <= (ex3_ucode_preissue & reduce_or(ex3_instr_valid))
    ex4_instr_valid <= ((ex4_instr_v & (~xu_ex4_flush)) & (~ex4_store_valid.replicate(4)))
    ex4_fdivsqrt_start_din <= (ex4_fdivsqrt_start & (~cat(xu_ex4_flush_3_3, tilo)))
    _ex4_instr_vld_74 = ((ex4_instr_v[3..2] & (~cat(xu_ex4_flush_3_3, tilo))) | (ex4_fdivsqrt_start & (~cat(xu_ex4_flush_3_3, tilo))))
    ex4_instr_vld <= reduce_or(_ex4_instr_vld_74)
    ex4_abort_din <= (ex4_abort & ex4_instr_vld)
    ex4_ucode_preissue_din <= (ex4_ucode_preissue & reduce_or(ex4_instr_valid))
    ex5_cr <= f_add_ex5_fpcc_iu
    ex5_instr_valid <= (ex5_instr_v & (~xu_ex5_flush))
    ex5_record_din <= (ex5_record & reduce_or(ex5_instr_valid))
    ex5_mcrfs_din <= (ex5_mcrfs & reduce_or(ex5_instr_valid))
    ex5_cr_val_din <= (ex5_cr_val & reduce_or(ex5_instr_valid))
    ex5_kill_wen_din <= ex5_kill_wen
    ex5_instr_frt_din <= ((ex5_instr_frt & (~perr_sm_l2[0].replicate(6))) | (perr_addr_l2 & perr_sm_l2[0].replicate(6)))
    ex5_fdivsqrt_start_din <= (ex5_fdivsqrt_start & (~cat(xu_ex5_flush_3_3, tilo)))
    _ex5_instr_vld_75 = ((ex5_instr_v[3..2] & (~cat(xu_ex5_flush_3_3, tilo))) | (ex5_fdivsqrt_start & (~cat(xu_ex5_flush_3_3, tilo))))
    ex5_instr_vld <= reduce_or(_ex5_instr_vld_75)
    ex5_abort_din <= (ex5_abort_l2 & ex5_instr_vld)
    ex5_abort_lq_din <= lq_fu_ex5_abort
    ex5_ucode_preissue_din <= (ex5_ucode_preissue & reduce_or(ex5_instr_valid))
    ex6_iflush_01 <= (~(ex6_iflush_b_3_3 & ex6_iflush_b_2_2))
    ex6_iflush_23 <= (~(ex6_iflush_b_1_1 & ex6_iflush_b_0_0))
    ex6_instr_flush_b <= (~(ex6_iflush_01 | ex6_iflush_23))
    ex6_instr_flush <= (~ex6_instr_flush_b)
    ex6_divsqrt_v <= reduce_or(f_dsq_ex6_divsqrt_v)
    ex6_divsqrt_v_suppress <= f_dsq_ex6_divsqrt_v_suppress
    ex6_kill_wen <= ((ex6_kill_wen_q & (~(ex6_divsqrt_v & (~ex6_divsqrt_v_suppress)))) | (ex6_divsqrt_v & ex6_divsqrt_v_suppress))
    ex6_kill_wen_din <= ((ex6_kill_wen | ((~f_pic_ex6_fpr_wr_dis_b) & (~ex6_divsqrt_v))) & (~(perr_sm_l2[0] & ex6_perr_sm_instr_v)))
    ex6_fpr_wr_dis <= ((((~f_pic_ex6_fpr_wr_dis_b) & (~ex6_divsqrt_v)) & (~ex6_kill_wen)) | (ex6_divsqrt_v & ex6_divsqrt_v_suppress))
    f_dcd_ex6_frt_tid <= ex6_instr_tid
    ex7_record_din <= ((ex6_record | (ex6_divsqrt_v & f_dsq_ex6_divsqrt_record_v)) & (~ex6_instr_flush))
    ex7_mcrfs_din <= (ex6_mcrfs & (~ex6_instr_flush))
    ex7_cr_val_din <= (ex6_cr_val & (~ex6_instr_flush))
    ex6_cr_bf_din <= ((ex6_cr_bf & (~ex6_divsqrt_v).replicate(5)) | (f_dsq_ex6_divsqrt_cr_bf & ex6_divsqrt_v.replicate(5)))
    ex6_fpscr_move <= (~f_pic_ex6_scr_upd_move_b)
    ex6_fdivsqrt_start_din <= (ex6_fdivsqrt_start & (~cat(xu_ex6_flush_3_3, tilo)))
    _ex6_instr_vld_76 = ((ex6_instr_v[3..2] & (~cat(xu_ex6_flush_3_3, tilo))) | (ex6_fdivsqrt_start & (~cat(xu_ex6_flush_3_3, tilo))))
    ex6_instr_vld <= reduce_or(_ex6_instr_vld_76)
    ex6_abort_din <= (ex6_abort & ex6_instr_vld)
    ex7_fdivsqrt_start_din <= (ex7_fdivsqrt_start & (~cat(xu_ex7_flush_3_3, tilo)))
    ex6_ucode_preissue_din <= (ex6_ucode_preissue & reduce_or(ex6_instr_valid))
    ex7_instr_valid <= (reduce_or((ex7_instr_v[3..2] & (~cp_flush_q))) | (perr_sm_l2[0] & ex7_perr_sm_instr_v))
    f_dcd_ex7_frt_addr <= ex7_instr_frt
    f_dcd_ex7_frt_tid <= ex7_instr_tid
    _f_dcd_ex7_frt_wen_77 = ((((ex7_instr_valid & (~ex7_kill_wen)) & (~ex7_ucode_preissue)) & (~ex7_fu_unavail)) & (~ex7_abort))
    f_dcd_ex7_frt_wen <= (_f_dcd_ex7_frt_wen_77 & (~ex7_perr_cancel))
    f_dcd_ex7_fpscr_wr <= ((((ex7_fpscr_wen & ex7_instr_valid) & (~ex7_ucode_preissue)) & (~ex7_fu_unavail)) & (~ex7_abort))
    f_dcd_ex7_fpscr_addr <= ex7_fpscr_addr
    ex7_perr_cancel <= reduce_or((ex7_regfile_err_det & ex7_instr_v[3..2]))
    f_dcd_ex7_cancel <= (((((~ex7_instr_valid) | ex7_ucode_preissue) | ex7_fu_unavail) | ex7_b_den_flush) | ex7_perr_cancel)
    ex7_record_v <= (ex7_instr_valid & (ex7_record | ex7_mcrfs))
    ex8_b_den_flush_din <= (ex7_b_den_flush & (ex7_instr_valid | reduce_or(ex7_fdivsqrt_start)))
    ex8_fpr_wr_dis_din <= ((ex7_fpr_wr_dis & ex7_instr_valid) & (~ex7_fu_unavail))
    ex8_fpscr_move_din <= (ex7_fpscr_move & ex7_instr_valid)
    ex7_ucode_preissue_din <= (ex7_ucode_preissue & ex7_instr_valid)
    _ex7_instr_vld_78 = ((ex7_instr_v[3..2] & (~cat(xu_ex7_flush_3_3, tilo))) | (ex7_fdivsqrt_start & (~cat(xu_ex7_flush_3_3, tilo))))
    ex7_instr_vld <= reduce_or(_ex7_instr_vld_78)
    ex7_abort_din <= (ex7_abort & ex7_instr_vld)
    _ex8_instr_vld_79 = ((ex8_instr_valid & (~cat(xu_ex8_flush_3_3, tilo))) | (ex8_fdivsqrt_start & (~cat(xu_ex8_flush_3_3, tilo))))
    ex8_instr_vld <= reduce_or(_ex8_instr_vld_79)
    ex8_abort_din <= (ex8_abort & ex8_instr_vld)
    ex8_fdivsqrt_start_din <= (ex8_fdivsqrt_start & (~cat(xu_ex8_flush_3_3, tilo)))
    ex9_instr_valid <= cat((ex9_instr_v & (~ex9_instr_tid[0])), (ex9_instr_v & ex9_instr_tid[0]))
    _ex9_instr_vld_80 = ((ex9_instr_valid & (~cat(xu_ex9_flush_3_3, tilo))) | (ex9_fdivsqrt_start & (~cat(xu_ex9_flush_3_3, tilo))))
    ex9_instr_vld <= reduce_or(_ex9_instr_vld_80)
    ex9_abort <= (ex9_abort_q & ex9_instr_vld)
    axu0_cr_w4e <= (ex8_cr_val | ex8_record_v)
    axu0_cr_w4a <= ex8_cr_bf
    axu0_cr_w4d <= ((f_scr_ex8_cr_fld & ex8_record_v.replicate(4)) | (ex8_cr & (~ex8_record_v).replicate(4)))
    ex5_divsqrt_itag <= f_dsq_ex5_divsqrt_itag
    ex6_divsqrt_fpscr_addr <= f_dsq_ex6_divsqrt_fpscr_addr
    ex3_instr_vns_taken <= (((ex3_instr_vns[3] & (~reduce_or(ex4_instr_vns))) & (~reduce_or(ex5_cr_or_divsqrt_v))) | ((ex3_instr_vns[2] & (~reduce_or(ex4_instr_vns))) & (~reduce_or(ex5_cr_or_divsqrt_v))))
    _ex4_instr_vns_taken_din_81 = ((ex4_instr_vns[3] & (~reduce_or(ex5_cr_or_divsqrt_v))) | (ex4_instr_vns[2] & (~reduce_or(ex5_cr_or_divsqrt_v))))
    ex4_instr_vns_taken_din <= (ex4_instr_vns_taken | _ex4_instr_vns_taken_din_81)
    ex3_instr_vns <= ((ex3_instr_v & (~ex3_store_valid.replicate(4))) & (~((ex3_cr_val | ex3_record) | ex3_mcrfs)).replicate(4))
    _ex4_instr_vns_82 = ((ex4_instr_v & (~ex4_store_valid.replicate(4))) & (~((ex4_cr_val | ex4_record) | ex4_mcrfs)).replicate(4))
    ex4_instr_vns <= (_ex4_instr_vns_82 & (~ex4_instr_vns_taken.replicate(4)))
    ex5_instr_vns <= ((ex5_instr_v & (((~ex5_cr_val) | ex5_record) | ex5_mcrfs).replicate(4)) & (~ex5_instr_vns_taken.replicate(4)))
    ex5_any_cr_v <= ((reduce_or(ex5_instr_v) & (~ex5_divsqrt_v)) & ((ex5_cr_val | ex5_record) | ex5_mcrfs))
    _axu0_rv_itag_vld_83 = (((ex3_instr_vns[3] & (~ex4_instr_vns[3])) & (~ex5_cr_or_divsqrt_v_1_1)) | (ex4_instr_vns[3] & (~ex5_cr_or_divsqrt_v_1_1)))
    axu0_rv_itag_vld <= (_axu0_rv_itag_vld_83 | ex5_cr_or_divsqrt_v_1_1)
    _axu0_rv_itag_84 = (((~((ex5_divsqrt_v | ex5_any_cr_v) | reduce_or(ex5_instr_vns))) & (~reduce_or(ex4_instr_vns))) & reduce_or(ex3_instr_vns))
    _axu0_rv_itag_85 = ((~((ex5_divsqrt_v | ex5_any_cr_v) | reduce_or(ex5_instr_vns))) & reduce_or(ex4_instr_vns)).replicate(7)
    _axu0_rv_itag_86 = (((ex3_itag & _axu0_rv_itag_84.replicate(7)) | (ex4_itag & _axu0_rv_itag_85)) | (ex5_itag & ((ex5_any_cr_v | reduce_or(ex5_instr_vns)) & (~ex5_divsqrt_v)).replicate(7)))
    axu0_rv_itag <= (_axu0_rv_itag_86 | (ex5_divsqrt_itag & ex5_divsqrt_v.replicate(7)))
    _axu0_rv_itag_abort_87 = (ex4_abort & ((~((ex5_divsqrt_v | ex5_any_cr_v) | reduce_or(ex5_instr_vns))) & reduce_or(ex4_instr_vns)))
    axu0_rv_itag_abort <= (((ex3_abort_din & _axu0_rv_itag_84) | _axu0_rv_itag_abort_87) | (ex5_abort_l2 & ((ex5_any_cr_v | reduce_or(ex5_instr_vns)) & (~ex5_divsqrt_v))))
    ex5_divsqrt_v <= reduce_or(f_dsq_ex5_divsqrt_v)
    axu0_rv_ord_complete <= ex5_divsqrt_v
    ex5_itag_din <= ((ex5_itag & (~ex5_divsqrt_v).replicate(7)) | (ex5_divsqrt_itag & ex5_divsqrt_v.replicate(7)))
    ex6_fpscr_wen_din <= (ex6_fpscr_wen | ex6_divsqrt_v)
    ex6_fpscr_addr_din <= ((ex6_fpscr_addr & (~ex6_divsqrt_v).replicate(6)) | (ex6_divsqrt_fpscr_addr & ex6_divsqrt_v.replicate(6)))
    ex7_instr_frt_din <= ((ex6_instr_frt & (~ex6_divsqrt_v).replicate(6)) | (f_dsq_ex6_divsqrt_instr_frt & ex6_divsqrt_v.replicate(6)))
    axu1_rv_itag_vld <= tidn
    axu1_rv_itag <= lit(0, width: 7)
    axu1_rv_itag_abort <= lit(0, width: 1)
    ex5_fu_unavail <= reduce_or(((ex5_instr_v[3..2] | ex5_fdivsqrt_start_din) & (~msr_fp)))
    ex6_fu_unavail <= reduce_or(((ex6_instr_v[3..2] | ex6_fdivsqrt_start_din) & (~msr_fp)))
    ex7_fu_unavail <= reduce_or(((ex7_instr_v[3..2] | ex7_fdivsqrt_start_din) & (~msr_fp)))
    ex8_fu_unavail <= ((ex8_instr_valid | ex8_fdivsqrt_start_din) & (~msr_fp))
    _axu0_iu_execute_vld_88 = ((ex8_instr_valid[1] | (ex8_fdivsqrt_start[1] & (ex8_b_den_flush | ex8_regfile_err_det[1]))) & (~ex8_abort))
    axu0_iu_execute_vld <= (_axu0_iu_execute_vld_88 & (~ex8_perr_sm_instr_v))
    ex8_ucode_preissue_din <= (ex8_ucode_preissue & reduce_or(ex8_instr_valid))
    axu0_iu_itag <= ex8_itag
    axu0_iu_n_flush <= (((reduce_or(ex8_fu_unavail) | ex8_b_den_flush) | reduce_or(ex8_regfile_err_det)) & (~ex8_ucode_preissue))
    axu0_iu_np1_flush <= (((ex8_fpr_wr_dis | reduce_or(ex8_fp_enabled)) | ex8_fpscr_move) & (~ex8_ucode_preissue))
    axu0_iu_n_np1_flush <= (reduce_or(ex8_fp_enabled) & (~ex8_ucode_preissue))
    axu0_iu_flush2ucode <= ((ex8_b_den_flush & (~ex8_ucode_preissue)) & (~reduce_or(ex8_fu_unavail)))
    axu0_iu_flush2ucode_type <= lit(0, width: 1)
    ex8_fp_enabled <= ((((ex8_instr_valid & fp_except_en_q) & fp_except_fex) & (~ex8_fu_unavail)) & (~ex8_b_den_flush.replicate(2)))
    fp_async_fex_d <= (((fp_except_fex_async & fp_except_en_d) & (~fp_except_en_q)) | (fp_async_fex_q & (~(fp_except_en_q & (~fp_except_en_d)))))
    axu0_iu_exception_val <= ((reduce_or(ex8_fu_unavail) | reduce_or(ex8_fp_enabled)) & (~ex8_ucode_preissue))
    axu0_iu_exception <= cat(
      lit(0, width: 1), (reduce_or(ex8_fp_enabled) | ex8_fpr_wr_dis), lit(0, width: 1),
      (reduce_or(ex8_fu_unavail) | ex8_fpr_wr_dis)
    )
    axu0_iu_async_fex <= fp_async_fex_q[1]
    fp_except_en_d <= (msr_fe0 | msr_fe1)
    axu1_iu_execute_vld <= lit(0, width: 1)
    axu1_iu_itag <= lit(0, width: 7)
    axu1_iu_n_flush <= lit(0, width: 1)
    axu1_iu_np1_flush <= lit(0, width: 1)
    axu1_iu_exception <= lit(0, width: 4)
    axu1_iu_flush2ucode <= lit(0, width: 1)
    axu1_iu_flush2ucode_type <= lit(0, width: 1)
    axu1_iu_exception_val <= lit(0, width: 1)
    f_dcd_perr_sm_running <= perr_sm_running
    f_dcd_ex1_uc_ft_pos <= lit(0, width: 1)
    f_dcd_ex1_uc_ft_neg <= lit(0, width: 1)
    f_dcd_ex1_uc_fa_pos <= lit(0, width: 1)
    f_dcd_ex1_uc_fc_pos <= lit(0, width: 1)
    f_dcd_ex1_uc_fb_pos <= lit(0, width: 1)
    f_dcd_ex1_uc_fc_hulp <= lit(0, width: 1)
    f_dcd_ex1_uc_fc_0_5 <= lit(0, width: 1)
    f_dcd_ex1_uc_fc_1_0 <= lit(0, width: 1)
    f_dcd_ex1_uc_fc_1_minus <= lit(0, width: 1)
    f_dcd_ex1_uc_fb_1_0 <= lit(0, width: 1)
    f_dcd_ex1_uc_fb_0_75 <= lit(0, width: 1)
    f_dcd_ex1_uc_fb_0_5 <= lit(0, width: 1)
    f_dcd_ex1_uc_mid <= lit(0, width: 1)
    f_dcd_ex1_uc_end <= lit(0, width: 1)
    f_dcd_ex1_uc_special <= lit(0, width: 1)
    f_dcd_ex3_uc_inc_lsb <= lit(0, width: 1)
    f_dcd_ex3_uc_gs_v <= lit(0, width: 1)
    f_dcd_ex3_uc_gs <= lit(0, width: 2)
    f_dcd_ex3_uc_vxsnan <= lit(0, width: 1)
    f_dcd_ex3_uc_zx <= lit(0, width: 1)
    f_dcd_ex3_uc_vxidi <= lit(0, width: 1)
    f_dcd_ex3_uc_vxzdz <= lit(0, width: 1)
    f_dcd_ex3_uc_vxsqrt <= lit(0, width: 1)
    f_dcd_ex1_force_excp_dis <= axucr0_q[2]
    f_dcd_ex1_nj_deni <= axucr0_q[1]
    f_dcd_ex1_nj_deno <= axucr0_q[0]
    f_dcd_axucr0_deno <= axucr0_q[0]
    a0esr_event_mux_ctrls <= a0esr_q
    slowspr_in_val <= (slowspr_val_in & (~((cp_flush_reg0_dout & (~slowspr_etid_in[0])) | (cp_flush_reg1_dout & slowspr_etid_in[0]))))
    slowspr_in_rw <= slowspr_rw_in
    slowspr_in_etid <= slowspr_etid_in
    slowspr_in_addr <= slowspr_addr_in
    slowspr_in_data <= slowspr_data_in
    slowspr_in_done <= slowspr_done_in
    slowspr_val_in_int <= slowspr_val_in
    slowspr_data_in_int <= slowspr_in_data
    axucr0_dec <= (slowspr_out_addr == lit(0x3d0, width: 10))
    axucr0_rd <= ((slowspr_out_val & axucr0_dec) & slowspr_out_rw)
    axucr0_wr <= ((slowspr_out_val & axucr0_dec) & (~slowspr_out_rw))
    axucr0_din <= ((slowspr_out_data[3..0] & axucr0_wr.replicate(4)) | (axucr0_q & (~axucr0_wr).replicate(4)))
    axucr0_out <= cat(slowspr_out_data[31..4], axucr0_q)
    a0esr_dec <= (slowspr_out_addr == lit(0x391, width: 10))
    a0esr_rd <= ((slowspr_out_val & a0esr_dec) & slowspr_out_rw)
    a0esr_wr <= ((slowspr_out_val & a0esr_dec) & (~slowspr_out_rw))
    a0esr_din <= ((slowspr_out_data[31..0] & a0esr_wr.replicate(32)) | (a0esr_q & (~a0esr_wr).replicate(32)))
    slowspr_val_out <= slowspr_out_val
    slowspr_rw_out <= slowspr_out_rw
    slowspr_etid_out <= slowspr_out_etid
    slowspr_addr_out <= slowspr_out_addr
    slowspr_done_out_int <= ((((slowspr_out_done | axucr0_rd) | axucr0_wr) | a0esr_rd) | a0esr_wr)
    slowspr_done_out <= slowspr_done_out_int
    ex7_ram_sign <= f_rnd_ex7_res_sign
    ex7_ram_frac <= f_rnd_ex7_res_frac
    ex7_ram_expo <= f_rnd_ex7_res_expo[10..0]
    ex7_ram_done <= ((reduce_or((ex7_ram_active & (ex7_instr_v[3..2] & (~cp_flush_q)))) & (~ex7_is_ucode)) & (~ex7_is_fixperr))
    fu_pc_ram_data_val <= (ex8_ram_done & ex8_instr_v)
    fu_pc_ram_data <= ex8_ram_data
    evnt_fpu_fx <= cat(f_scr_ex8_fx_thread0[3], f_scr_ex8_fx_thread1[3])
    evnt_fpu_fex <= cat(f_scr_ex8_fx_thread0[2], f_scr_ex8_fx_thread1[2])
    evnt_fpu_cpl_fx <= cat(f_scr_cpl_fx_thread0[3], f_scr_cpl_fx_thread1[3])
    evnt_fpu_cpl_fex <= cat(f_scr_cpl_fx_thread0[2], f_scr_cpl_fx_thread1[2])
    _t0_events_89 = cat(
      evnt_axu_instr_cmt_1_1, evnt_axu_cr_cmt_1_1, evnt_axu_idle_1_1, evnt_div_sqrt_ip_1_1,
      evnt_denrm_flush_1_1, evnt_uc_instr_cmt_1_1, evnt_fpu_fx[1], evnt_fpu_fex[1],
      evnt_fpu_cpl_fx[1], evnt_fpu_cpl_fex[1], tidn, tidn, tidn, tidn, tidn
    )
    t0_events <= (_t0_events_89 & event_en_q[3].replicate(15))
    _t1_events_90 = cat(
      evnt_axu_instr_cmt_0_0, evnt_axu_cr_cmt_0_0, evnt_axu_idle_0_0, evnt_div_sqrt_ip_0_0,
      evnt_denrm_flush_0_0, evnt_uc_instr_cmt_0_0, evnt_fpu_fx[0], evnt_fpu_fex[0],
      evnt_fpu_cpl_fx[0], evnt_fpu_cpl_fex[0], tidn, tidn, tidn, tidn, tidn
    )
    t1_events <= (_t1_events_90 & event_en_q[2].replicate(15))
    unit_bus_in_t0 <= t0_events
    unit_bus_in_t1 <= t1_events
    event_bus_out <= event_bus_q[7..4]
    divsqrt_debug <= f_dsq_debug
    trace_data_in <= debug_bus_in
    dbg_group0 <= ex8_ram_data
    dbg_group1 <= divsqrt_debug
    trg_group2 <= divsqrt_debug[63..52]
    trg_group3 <= divsqrt_debug[51..40]
    debug_mux_ctrls_d <= pc_fu_debug_mux_ctrls
    debug_mux_ctrls_muxed <= debug_mux_ctrls_q
    debug_data_d <= trace_data_out
    coretrace_ctrls_out <= coretrace_ctrls_out_q
    ex5_b_den_flush_din <= ((ex4_b_den_flush & reduce_or(cat(ex4_instr_v, ex4_fdivsqrt_start))) & (~ex4_is_ucode))
    debug_bus_out <= debug_data_q
    axu0_iu_perf_events <= lit(0, width: 4)
    axu1_iu_perf_events <= lit(0, width: 4)
    ex1_iu_si <= cat(ex1_iu_so[13..0], f_dcd_si)
    act_lat_si <= cat(act_lat_so[6..0], ex1_iu_so[14])
    cp_flush_reg0_si <= act_lat_so[7]
    cp_flush_reg1_si <= cp_flush_reg0_so
    ex1_frt_si <= cat(ex1_frt_so[28..0], cp_flush_reg1_so)
    ex1_instl_si <= cat(ex1_instl_so[30..0], ex1_frt_so[29])
    ex1_itag_si <= cat(ex1_itag_so[12..0], ex1_instl_so[31])
    ex2_itag_si <= cat(ex2_itag_so[14..0], ex1_itag_so[13])
    ex3_itag_si <= cat(ex3_itag_so[14..0], ex2_itag_so[15])
    ex4_itag_si <= cat(ex4_itag_so[14..0], ex3_itag_so[15])
    ex5_itag_si <= cat(ex5_itag_so[15..0], ex4_itag_so[15])
    ex6_itag_si <= cat(ex6_itag_so[15..0], ex5_itag_so[16])
    ex7_itag_si <= cat(ex7_itag_so[16..0], ex6_itag_so[16])
    ex8_itag_si <= cat(ex8_itag_so[6..0], ex7_itag_so[17])
    ex1_crbf_si <= cat(ex1_crbf_so[3..0], ex8_itag_so[7])
    ex2_crbf_si <= cat(ex2_crbf_so[3..0], ex1_crbf_so[4])
    ex3_crbf_si <= cat(ex3_crbf_so[3..0], ex2_crbf_so[4])
    ex4_crbf_si <= cat(ex4_crbf_so[3..0], ex3_crbf_so[4])
    ex5_crbf_si <= cat(ex5_crbf_so[3..0], ex4_crbf_so[4])
    ex6_crbf_si <= cat(ex6_crbf_so[7..0], ex5_crbf_so[4])
    ex7_crbf_si <= cat(ex7_crbf_so[7..0], ex6_crbf_so[8])
    ex2_ctl_si <= cat(ex2_ctl_so[19..0], ex7_crbf_so[8])
    ex2_frt_si <= cat(ex2_frt_so[4..0], ex2_ctl_so[20])
    ex0_iu_si <= cat(ex0_iu_so[6..0], ex2_frt_so[5])
    ex0_frt_si <= cat(ex0_frt_so[22..0], ex0_iu_so[7])
    ex3_ctl_si <= cat(ex3_ctl_so[22..0], ex0_frt_so[23])
    ex3_ctlng_si <= cat(ex3_ctlng_so[5..0], ex3_ctl_so[23])
    ex3_stdv_si <= ex3_ctlng_so[6]
    ex4_ctl_si <= cat(ex4_ctl_so[28..0], ex3_stdv_so)
    ex5_ctl_si <= cat(ex5_ctl_so[20..0], ex4_ctl_so[29])
    ex6_ctl_si <= cat(ex6_ctl_so[19..0], ex5_ctl_so[21])
    ex7_ctl_si <= cat(ex7_ctl_so[21..0], ex6_ctl_so[20])
    ex8_ctl_si <= cat(ex8_ctl_so[30..0], ex7_ctl_so[22])
    ex9_ctl_si <= cat(ex9_ctl_so[12..0], ex8_ctl_so[31])
    ex7_laddr_si <= cat(ex7_laddr_so[16..0], ex9_ctl_so[13])
    ex8_laddr_si <= cat(ex8_laddr_so[16..0], ex7_laddr_so[17])
    ex9_laddr_si <= cat(ex9_laddr_so[7..0], ex8_laddr_so[17])
    axu_ex_si <= cat(axu_ex_so[2..0], ex9_laddr_so[8])
    perr_si <= axu_ex_so[3]
    spr_ctl_si <= cat(spr_ctl_so[13..0], perr_so)
    spr_data_si <= cat(spr_data_so[62..0], spr_ctl_so[14])
    ram_data_si <= cat(ram_data_so[63..0], spr_data_so[63])
    ram_datav_si <= ram_data_so[64]
    perf_data_si <= cat(perf_data_so[33..0], ram_datav_so)
    event_bus_out_si <= cat(event_bus_out_so[6..0], perf_data_so[34])
    dbg0_data_si <= cat(dbg0_data_so[66..0], event_bus_out_so[7])
    dbg1_data_si <= cat(dbg1_data_so[3..0], dbg0_data_so[67])
    dbg_group3_lat_si <= cat(dbg_group3_lat_so[30..0], dbg1_data_so[4])
    f_dcd_so <= dbg_group3_lat_so[31]
    axucr0_lat_si <= cat(axucr0_lat_so[2..0], dcfg_scan_in)
    a0esr_lat_si <= cat(a0esr_lat_so[30..0], axucr0_lat_so[3])
    dcfg_scan_out <= a0esr_lat_so[31]
    cp_flush_reg0_delay_lclkr <= delay_lclkr[0]
    cp_flush_reg0_mpw1_b <= mpw1_b[0]
    cp_flush_reg0_mpw2_b <= mpw2_b[0]
    cp_flush_reg0_din <= cp_flush
    cp_flush_reg1_delay_lclkr <= delay_lclkr[0]
    cp_flush_reg1_mpw1_b <= mpw1_b[0]
    cp_flush_reg1_mpw2_b <= mpw2_b[0]
    cp_flush_reg1_din <= tilo
    thold_reg_0_din <= cat(thold_1, cfg_sl_thold_1, func_slp_sl_thold_1)
    func_slp_sl_thold_0 <= thold_reg_0_q[0]
    cfg_sl_thold_0 <= thold_reg_0_q[1]
    thold_0 <= thold_reg_0_q[2]
    cfg_stg_scan_in <= cat(ccfg_scan_in, bcfg_scan_in)
    bcfg_scan_out <= cfg_stg_scan_out[0]
    ccfg_scan_out <= cfg_stg_scan_out[1]
    act_lat_delay_lclkr <= delay_lclkr[0]
    act_lat_mpw1_b <= mpw1_b[0]
    act_lat_mpw2_b <= mpw2_b[0]
    act_lat_din <= cat(pc_fu_trace_bus_enable, pc_fu_event_bus_enable, fu_msr_fp, fu_msr_fe0, fu_msr_fe1)
    act_lat_so <= act_lat_scout
    msr_fe1 <= act_lat_dout[1..0]
    msr_fe0 <= act_lat_dout[3..2]
    msr_fp <= act_lat_dout[5..4]
    event_act <= act_lat_dout[6]
    dbg0_act <= act_lat_dout[7]
    ex0_iu_delay_lclkr <= delay_lclkr[9]
    ex0_iu_mpw1_b <= mpw1_b[9]
    ex0_iu_mpw2_b <= mpw2_b[1]
    ex0_iu_din <= cat(iu_fu_rf0_fra_v, iu_fu_rf0_frb_v, iu_fu_rf0_frc_v, rf0_instr_valid, rf0_instr_match)
    ex0_iu_so <= ex0_iu_scout
    ex0_instr_match <= ex0_iu_dout[0]
    ex0_instr_v <= ex0_iu_dout[4..1]
    ex0_instr_frc_v <= ex0_iu_dout[5]
    ex0_instr_frb_v <= ex0_iu_dout[6]
    ex0_instr_fra_v <= ex0_iu_dout[7]
    ex0_frt_delay_lclkr <= delay_lclkr[9]
    ex0_frt_mpw1_b <= mpw1_b[9]
    ex0_frt_mpw2_b <= mpw2_b[1]
    ex0_frt_din <= cat(rf0_instr_fra, rf0_instr_frb, rf0_instr_frc, rf0_instr_frs)
    ex0_frt_so <= ex0_frt_scout
    ex0_instr_frs <= ex0_frt_dout[5..0]
    ex0_instr_frc <= ex0_frt_dout[11..6]
    ex0_instr_frb <= ex0_frt_dout[17..12]
    ex0_instr_fra <= ex0_frt_dout[23..18]
    ex1_iu_delay_lclkr <= delay_lclkr[8]
    ex1_iu_mpw1_b <= mpw1_b[8]
    ex1_iu_mpw2_b <= mpw2_b[1]
    ex1_iu_din <= cat(
      ex0_instr_fra_v, ex0_instr_frb_v, ex0_instr_frc_v, ex0_instr_valid, ex0_instr_match,
      ex0_is_ucode, ex0_ucode_preissue, ex0_isRam, ex0_instr_valid[2], ex0_instr_valid[2],
      ex0_instr_valid[2], ex0_instr_valid[2]
    )
    ex1_iu_so <= ex1_iu_scout
    ex1_instr_v1_bufz <= ex1_iu_dout[0]
    ex1_instr_v1_bufy <= ex1_iu_dout[1]
    ex1_instr_v1_bufx <= ex1_iu_dout[2]
    ex1_instr_v1_bufw <= ex1_iu_dout[3]
    ex1_isRam <= ex1_iu_dout[4]
    ex1_ucode_preissue <= ex1_iu_dout[5]
    ex1_is_ucode <= ex1_iu_dout[6]
    ex1_instr_match <= ex1_iu_dout[7]
    ex1_instr_v <= ex1_iu_dout[11..8]
    ex1_instr_frc_v <= ex1_iu_dout[12]
    ex1_instr_frb_v <= ex1_iu_dout[13]
    ex1_instr_fra_v <= ex1_iu_dout[14]
    ex1_frt_delay_lclkr <= delay_lclkr[8]
    ex1_frt_mpw1_b <= mpw1_b[8]
    ex1_frt_mpw2_b <= mpw2_b[1]
    ex1_frt_din <= cat(rv_axu0_ex0_t2_p, ex0_instr_fra, ex0_instr_frb, ex0_instr_frc, ex0_instr_frs)
    ex1_frt_so <= ex1_frt_scout
    ex1_instr_frs <= ex1_frt_dout[5..0]
    ex1_instr_frc <= ex1_frt_dout[11..6]
    ex1_instr_frb <= ex1_frt_dout[17..12]
    ex1_instr_fra <= ex1_frt_dout[23..18]
    ex1_instr_frt <= ex1_frt_dout[29..24]
    ex1_instl_delay_lclkr <= delay_lclkr[8]
    ex1_instl_mpw1_b <= mpw1_b[8]
    ex1_instl_mpw2_b <= mpw2_b[1]
    ex1_instl_so <= ex1_instl_scout
    ex1_instr <= ex1_instl_dout
    ex1_itagl_delay_lclkr <= delay_lclkr[8]
    ex1_itagl_mpw1_b <= mpw1_b[8]
    ex1_itagl_mpw2_b <= mpw2_b[1]
    ex1_itagl_din <= cat(ex0_itag, rv_axu0_ex0_t1_p, ex1_fpscr_wen_din)
    ex1_fpscr_wen <= ex1_itagl_dout[0]
    ex1_fpscr_addr <= ex1_itagl_dout[6..1]
    ex1_itag <= ex1_itagl_dout[13..7]
    ex1_crbf_delay_lclkr <= delay_lclkr[8]
    ex1_crbf_mpw1_b <= mpw1_b[8]
    ex1_crbf_mpw2_b <= mpw2_b[1]
    ex1_crbf_din <= rv_axu0_ex0_t3_p[4..0]
    ex1_crbf_so <= ex1_crbf_scout
    ex1_cr_bf <= ex1_crbf_dout
    ex2_ctl_delay_lclkr <= delay_lclkr[7]
    ex2_ctl_mpw1_b <= mpw1_b[7]
    ex2_ctl_mpw2_b <= mpw2_b[1]
    ex2_ctl_din <= cat(
      ex1_instr_valid, ex2_cr_val_din, ex1_record, ex1_kill_wen, ex1_mcrfs, ex1_instr_match,
      ex1_is_ucode, ex1_fdivsqrt_start_din, ex1_fra_v, ex1_frb_v, ex1_frc_v, ex1_str_v,
      ex2_frs_byp_din, ex1_abort_a_din, ex1_abort_b_din, ex1_abort_c_din, ex1_abort_s_din
    )
    ex2_ctl_so <= ex2_ctl_scout
    ex2_abort_s_q <= ex2_ctl_dout[0]
    ex2_abort_c_q <= ex2_ctl_dout[1]
    ex2_abort_b_q <= ex2_ctl_dout[2]
    ex2_abort_a_q <= ex2_ctl_dout[3]
    ex2_frs_byp <= ex2_ctl_dout[4]
    ex2_str_v <= ex2_ctl_dout[5]
    ex2_frc_v <= ex2_ctl_dout[6]
    ex2_frb_v <= ex2_ctl_dout[7]
    ex2_fra_v <= ex2_ctl_dout[8]
    ex2_fdivsqrt_start <= ex2_ctl_dout[10..9]
    ex2_is_ucode <= ex2_ctl_dout[11]
    ex2_instr_match <= ex2_ctl_dout[12]
    ex2_mcrfs <= ex2_ctl_dout[13]
    ex2_kill_wen <= ex2_ctl_dout[14]
    ex2_record <= ex2_ctl_dout[15]
    ex2_cr_val <= ex2_ctl_dout[16]
    ex2_instr_v <= ex2_ctl_dout[20..17]
    ex2_frt_delay_lclkr <= delay_lclkr[7]
    ex2_frt_mpw1_b <= mpw1_b[7]
    ex2_frt_mpw2_b <= mpw2_b[1]
    ex2_frt_so <= ex2_frt_scout
    ex2_instr_frt <= ex2_frt_dout
    ex2_itagl_delay_lclkr <= delay_lclkr[7]
    ex2_itagl_mpw1_b <= mpw1_b[7]
    ex2_itagl_mpw2_b <= mpw2_b[1]
    ex2_itagl_din <= cat(ex1_itag, ex1_fpscr_addr, ex1_fpscr_wen, ex1_ucode_preissue_din, ex1_isRam)
    ex2_isRam <= ex2_itagl_dout[0]
    ex2_ucode_preissue <= ex2_itagl_dout[1]
    ex2_fpscr_wen <= ex2_itagl_dout[2]
    ex2_fpscr_addr <= ex2_itagl_dout[8..3]
    ex2_itag <= ex2_itagl_dout[15..9]
    ex2_crbf_delay_lclkr <= delay_lclkr[7]
    ex2_crbf_mpw1_b <= mpw1_b[7]
    ex2_crbf_mpw2_b <= mpw2_b[1]
    ex2_crbf_so <= ex2_crbf_scout
    ex2_cr_bf <= ex2_crbf_dout
    ex3_ctlng_lat_delay_lclkr <= delay_lclkr[6]
    ex3_ctlng_lat_mpw1_b <= mpw1_b[6]
    ex3_ctlng_lat_mpw2_b <= mpw2_b[1]
    ex3_ctlng_lat_din <= cat(ex2_instr_valid, ex2_instr_match, ex2_fdivsqrt_start_din)
    ex3_ctlng_so <= ex3_ctlng_lat_scout
    ex3_fdivsqrt_start <= ex3_ctlng_lat_dout[1..0]
    ex3_instr_match <= ex3_ctlng_lat_dout[2]
    ex3_instr_v <= ex3_ctlng_lat_dout[6..3]
    ex3_ctl_lat_delay_lclkr <= delay_lclkr[6]
    ex3_ctl_lat_mpw1_b <= mpw1_b[6]
    ex3_ctl_lat_mpw2_b <= mpw2_b[1]
    ex3_ctl_lat_din <= cat(
      ex2_instr_frt, ex2_cr_val, ex2_record, ex2_str_valid, ex2_kill_wen, ex2_mcrfs, ex2_is_ucode,
      ex2_ifar_val, ex2_fra_valid, ex2_frb_valid, ex2_frc_valid, ex2_frs_byp, ex2_abort_a_din,
      ex2_abort_b_din, ex2_abort_c_din, ex2_abort_s_din
    )
    ex3_ctl_so <= ex3_ctl_lat_scout
    ex3_abort_s <= ex3_ctl_lat_dout[0]
    ex3_abort_c <= ex3_ctl_lat_dout[1]
    ex3_abort_b <= ex3_ctl_lat_dout[2]
    ex3_abort_a <= ex3_ctl_lat_dout[3]
    ex3_frs_byp <= ex3_ctl_lat_dout[4]
    ex3_frc_v <= ex3_ctl_lat_dout[5]
    ex3_frb_v <= ex3_ctl_lat_dout[6]
    ex3_fra_v <= ex3_ctl_lat_dout[7]
    ex3_ifar_val <= ex3_ctl_lat_dout[11..8]
    ex3_is_ucode <= ex3_ctl_lat_dout[12]
    ex3_mcrfs <= ex3_ctl_lat_dout[13]
    ex3_kill_wen <= ex3_ctl_lat_dout[14]
    ex3_str_v <= ex3_ctl_lat_dout[15]
    ex3_record <= ex3_ctl_lat_dout[16]
    ex3_cr_val <= ex3_ctl_lat_dout[17]
    ex3_instr_frt <= ex3_ctl_lat_dout[23..18]
    ex3_stdv_lat_delay_lclkr <= delay_lclkr[6]
    ex3_stdv_lat_mpw1_b <= mpw1_b[6]
    ex3_stdv_lat_mpw2_b <= mpw2_b[1]
    ex3_itagl_delay_lclkr <= delay_lclkr[6]
    ex3_itagl_mpw1_b <= mpw1_b[6]
    ex3_itagl_mpw2_b <= mpw2_b[1]
    ex3_itagl_din <= cat(ex2_itag, ex2_fpscr_addr, ex2_fpscr_wen, ex2_ucode_preissue_din, ex2_isRam)
    ex3_isRam <= ex3_itagl_dout[0]
    ex3_ucode_preissue <= ex3_itagl_dout[1]
    ex3_fpscr_wen <= ex3_itagl_dout[2]
    ex3_fpscr_addr <= ex3_itagl_dout[8..3]
    ex3_itag <= ex3_itagl_dout[15..9]
    ex3_crbf_delay_lclkr <= delay_lclkr[6]
    ex3_crbf_mpw1_b <= mpw1_b[6]
    ex3_crbf_mpw2_b <= mpw2_b[1]
    ex3_crbf_so <= ex3_crbf_scout
    ex3_cr_bf <= ex3_crbf_dout
    ex4_ctl_delay_lclkr <= delay_lclkr[5]
    ex4_ctl_mpw1_b <= mpw1_b[5]
    ex4_ctl_mpw2_b <= mpw2_b[1]
    ex4_ctl_din <= cat(
      ex3_instr_valid, ex3_instr_frt, ex3_cr_val, ex3_record, f_ex3_b_den_flush, ex3_kill_wen,
      ex3_mcrfs, ex3_instr_match, ex3_is_ucode, ex3_n_flush, ex3_flush2ucode, ex3_store_valid,
      ex3_fdivsqrt_start_din, ex3_instr_vns_taken, ex3_abort_din
    )
    ex4_ctl_so <= ex4_ctl_scout
    ex4_abort <= ex4_ctl_dout[0]
    ex4_instr_vns_taken <= ex4_ctl_dout[1]
    ex4_fdivsqrt_start <= ex4_ctl_dout[3..2]
    ex4_store_valid <= ex4_ctl_dout[4]
    ex4_flush2ucode <= ex4_ctl_dout[8..5]
    ex4_n_flush <= ex4_ctl_dout[12..9]
    ex4_is_ucode <= ex4_ctl_dout[13]
    ex4_instr_match <= ex4_ctl_dout[14]
    ex4_mcrfs <= ex4_ctl_dout[15]
    ex4_kill_wen <= ex4_ctl_dout[16]
    ex4_b_den_flush <= ex4_ctl_dout[17]
    ex4_record <= ex4_ctl_dout[18]
    ex4_cr_val <= ex4_ctl_dout[19]
    ex4_instr_frt <= ex4_ctl_dout[25..20]
    ex4_instr_v <= ex4_ctl_dout[29..26]
    ex4_itagl_delay_lclkr <= delay_lclkr[5]
    ex4_itagl_mpw1_b <= mpw1_b[5]
    ex4_itagl_mpw2_b <= mpw2_b[1]
    ex4_itagl_din <= cat(ex3_itag, ex3_fpscr_addr, ex3_fpscr_wen, ex3_ucode_preissue_din, ex3_isRam)
    ex4_isRam <= ex4_itagl_dout[0]
    ex4_ucode_preissue <= ex4_itagl_dout[1]
    ex4_fpscr_wen <= ex4_itagl_dout[2]
    ex4_fpscr_addr <= ex4_itagl_dout[8..3]
    ex4_itag <= ex4_itagl_dout[15..9]
    ex4_crbf_delay_lclkr <= delay_lclkr[5]
    ex4_crbf_mpw1_b <= mpw1_b[5]
    ex4_crbf_mpw2_b <= mpw2_b[1]
    ex4_crbf_so <= ex4_crbf_scout
    ex4_cr_bf <= ex4_crbf_dout
    ex5_ctl_lat_delay_lclkr <= delay_lclkr[4]
    ex5_ctl_lat_mpw1_b <= mpw1_b[4]
    ex5_ctl_lat_mpw2_b <= mpw2_b[0]
    ex5_ctl_lat_din <= cat(
      ex4_instr_valid, ex4_instr_frt, ex4_cr_val, ex4_cr_val, ex4_record, ex4_kill_wen, ex4_mcrfs,
      ex4_is_ucode, ex4_fdivsqrt_start_din, ex4_instr_vns_taken_din, ex4_abort_din,
      spare_unused_25_24
    )
    ex5_abort_l2 <= ex5_ctl_lat_dout[2]
    ex5_instr_vns_taken <= ex5_ctl_lat_dout[3]
    ex5_fdivsqrt_start <= ex5_ctl_lat_dout[5..4]
    ex5_is_ucode <= ex5_ctl_lat_dout[6]
    ex5_mcrfs <= ex5_ctl_lat_dout[7]
    ex5_kill_wen <= ex5_ctl_lat_dout[8]
    ex5_record <= ex5_ctl_lat_dout[9]
    ex5_cr_val_cp <= ex5_ctl_lat_dout[10]
    ex5_cr_val <= ex5_ctl_lat_dout[11]
    ex5_instr_frt <= ex5_ctl_lat_dout[17..12]
    ex5_instr_v <= ex5_ctl_lat_dout[21..18]
    ex5_itagl_delay_lclkr <= delay_lclkr[4]
    ex5_itagl_mpw1_b <= mpw1_b[4]
    ex5_itagl_mpw2_b <= mpw2_b[0]
    ex5_itagl_din <= cat(
      ex4_itag, ex5_b_den_flush_din, ex4_fpscr_addr, ex4_fpscr_wen, ex4_ucode_preissue_din, ex4_isRam
    )
    ex5_isRam <= ex5_itagl_dout[0]
    ex5_ucode_preissue <= ex5_itagl_dout[1]
    ex5_fpscr_wen <= ex5_itagl_dout[2]
    ex5_fpscr_addr <= ex5_itagl_dout[8..3]
    ex5_b_den_flush <= ex5_itagl_dout[9]
    ex5_itag <= ex5_itagl_dout[16..10]
    ex5_crbf_delay_lclkr <= delay_lclkr[4]
    ex5_crbf_mpw1_b <= mpw1_b[4]
    ex5_crbf_mpw2_b <= mpw2_b[0]
    ex5_crbf_so <= ex5_crbf_scout
    ex5_cr_bf <= ex5_crbf_dout
    ex6_ctl_delay_lclkr <= delay_lclkr[3]
    ex6_ctl_mpw1_b <= mpw1_b[3]
    ex6_ctl_mpw2_b <= mpw2_b[0]
    ex6_ctl_din <= cat(
      ex5_instr_valid_din, ex5_instr_frt_din, ex5_record_din, ex5_mcrfs_din, ex5_is_ucode,
      ex5_cr_val_din, ex5_kill_wen_din, ex5_fdivsqrt_start_din, ex5_abort_din, ex5_abort_lq_din,
      spare_unused_23_22
    )
    ex6_ctl_so <= ex6_ctl_scout
    ex6_abort_lq <= ex6_ctl_dout[2]
    ex6_abort <= ex6_ctl_dout[3]
    ex6_fdivsqrt_start <= ex6_ctl_dout[5..4]
    ex6_kill_wen_q <= ex6_ctl_dout[6]
    ex6_cr_val <= ex6_ctl_dout[7]
    ex6_is_ucode <= ex6_ctl_dout[8]
    ex6_mcrfs <= ex6_ctl_dout[9]
    ex6_record <= ex6_ctl_dout[10]
    ex6_instr_frt <= ex6_ctl_dout[16..11]
    ex6_instr_v <= ex6_ctl_dout[20..17]
    ex6_itagl_delay_lclkr <= delay_lclkr[3]
    ex6_itagl_mpw1_b <= mpw1_b[3]
    ex6_itagl_mpw2_b <= mpw2_b[0]
    ex6_itagl_din <= cat(
      ex5_itag_din, ex5_b_den_flush, ex5_fpscr_addr, ex5_fpscr_wen, ex5_ucode_preissue_din, ex5_isRam
    )
    ex6_isRam <= ex6_itagl_dout[0]
    ex6_ucode_preissue <= ex6_itagl_dout[1]
    ex6_fpscr_wen <= ex6_itagl_dout[2]
    ex6_fpscr_addr <= ex6_itagl_dout[8..3]
    ex6_b_den_flush <= ex6_itagl_dout[9]
    ex6_itag <= ex6_itagl_dout[16..10]
    ex6_crbf_delay_lclkr <= delay_lclkr[3]
    ex6_crbf_mpw1_b <= mpw1_b[3]
    ex6_crbf_mpw2_b <= mpw2_b[0]
    ex6_crbf_din <= cat(ex5_cr_bf, ex5_cr)
    ex6_crbf_so <= ex6_crbf_scout
    ex6_cr <= ex6_crbf_dout[3..0]
    ex6_cr_bf <= ex6_crbf_dout[8..4]
    ex7_ctl_delay_lclkr <= delay_lclkr[2]
    ex7_ctl_mpw1_b <= mpw1_b[2]
    ex7_ctl_mpw2_b <= mpw2_b[0]
    ex7_ctl_din <= cat(
      ex6_instr_valid_din, ex7_instr_frt_din, ex7_record_din, ex7_mcrfs_din, ex6_is_ucode,
      ex7_cr_val_din, ex6_kill_wen_din, ex6_fpr_wr_dis, ex6_fdivsqrt_start_din, ex6_abort_din,
      ex6_abort_lq, spare_unused_21_20, spare_unused_17_17
    )
    ex7_ctl_so <= ex7_ctl_scout
    ex7_abort_lq <= ex7_ctl_dout[3]
    ex7_abort <= ex7_ctl_dout[4]
    ex7_fdivsqrt_start <= ex7_ctl_dout[6..5]
    ex7_fpr_wr_dis <= ex7_ctl_dout[7]
    ex7_kill_wen <= ex7_ctl_dout[8]
    ex7_cr_val <= ex7_ctl_dout[9]
    ex7_is_ucode <= ex7_ctl_dout[10]
    ex7_mcrfs <= ex7_ctl_dout[11]
    ex7_record <= ex7_ctl_dout[12]
    ex7_instr_frt <= ex7_ctl_dout[18..13]
    ex7_instr_v <= ex7_ctl_dout[22..19]
    ex7_itagl_delay_lclkr <= delay_lclkr[2]
    ex7_itagl_mpw1_b <= mpw1_b[2]
    ex7_itagl_mpw2_b <= mpw2_b[0]
    ex7_itagl_din <= cat(
      ex6_itag, ex6_b_den_flush, ex6_fpscr_addr_din, ex6_fpscr_wen_din, ex6_fpscr_move,
      ex6_ucode_preissue_din, ex6_isRam
    )
    ex7_isRam <= ex7_itagl_dout[0]
    ex7_ucode_preissue <= ex7_itagl_dout[1]
    ex7_fpscr_move <= ex7_itagl_dout[2]
    ex7_fpscr_wen <= ex7_itagl_dout[3]
    ex7_fpscr_addr <= ex7_itagl_dout[9..4]
    ex7_b_den_flush <= ex7_itagl_dout[10]
    ex7_itag <= ex7_itagl_dout[17..11]
    ex7_la_delay_lclkr <= delay_lclkr[2]
    ex7_la_mpw1_b <= mpw1_b[2]
    ex7_la_mpw2_b <= mpw2_b[0]
    ex7_la_din <= cat(ex6_load_addr, ex6_reload_addr, ex6_load_v, ex6_reload_v)
    ex7_reload_v <= ex7_la_dout[0]
    ex7_load_v <= ex7_la_dout[1]
    ex7_reload_addr <= ex7_la_dout[9..2]
    ex7_load_addr <= ex7_la_dout[17..10]
    ex7_crbf_delay_lclkr <= delay_lclkr[2]
    ex7_crbf_mpw1_b <= mpw1_b[2]
    ex7_crbf_mpw2_b <= mpw2_b[0]
    ex7_crbf_din <= cat(ex6_cr_bf_din, ex6_cr)
    ex7_crbf_so <= ex7_crbf_scout
    ex7_cr <= ex7_crbf_dout[3..0]
    ex7_cr_bf <= ex7_crbf_dout[8..4]
    ex8_ctl_delay_lclkr <= delay_lclkr[1]
    ex8_ctl_mpw1_b <= mpw1_b[1]
    ex8_ctl_mpw2_b <= mpw2_b[0]
    ex8_ctl_din <= cat(
      ex7_record_v, ex7_cr_bf, ex7_instr_valid, ex7_instr_frt, ex7_cr, ex7_cr_val, ex7_instr_tid,
      ex8_fpr_wr_dis_din, ex7_kill_wen, ex8_fpscr_move_din, ex7_ucode_preissue_din,
      ex7_fdivsqrt_start_din, ex7_instr_v_din, ex7_abort_din, ex7_abort_lq, spare_unused_19_18
    )
    ex8_ctl_so <= ex8_ctl_scout
    ex8_abort_lq <= ex8_ctl_dout[2]
    ex8_abort <= ex8_ctl_dout[3]
    ex8_instr_valid <= ex8_ctl_dout[5..4]
    ex8_fdivsqrt_start <= ex8_ctl_dout[7..6]
    ex8_ucode_preissue <= ex8_ctl_dout[8]
    ex8_fpscr_move <= ex8_ctl_dout[9]
    ex8_kill_wen <= ex8_ctl_dout[10]
    ex8_fpr_wr_dis <= ex8_ctl_dout[11]
    ex8_instr_tid <= ex8_ctl_dout[13..12]
    ex8_cr_val <= ex8_ctl_dout[14]
    ex8_cr <= ex8_ctl_dout[18..15]
    ex8_instr_frt <= ex8_ctl_dout[24..19]
    ex8_instr_v <= ex8_ctl_dout[25]
    ex8_cr_bf <= ex8_ctl_dout[30..26]
    ex8_record_v <= ex8_ctl_dout[31]
    ex8_itagl_delay_lclkr <= delay_lclkr[1]
    ex8_itagl_mpw1_b <= mpw1_b[1]
    ex8_itagl_mpw2_b <= mpw2_b[0]
    ex8_itagl_din <= cat(ex7_itag, ex8_b_den_flush_din)
    ex8_b_den_flush <= ex8_itagl_dout[0]
    ex8_itag <= ex8_itagl_dout[7..1]
    ex8_la_delay_lclkr <= delay_lclkr[1]
    ex8_la_mpw1_b <= mpw1_b[1]
    ex8_la_mpw2_b <= mpw2_b[0]
    ex8_la_din <= cat(ex7_load_addr, ex7_reload_addr, ex7_load_v, ex7_reload_v)
    ex8_reload_v <= ex8_la_dout[0]
    ex8_load_v <= ex8_la_dout[1]
    ex8_reload_addr <= ex8_la_dout[9..2]
    ex8_load_addr <= ex8_la_dout[17..10]
    ex9_ctl_delay_lclkr <= delay_lclkr[0]
    ex9_ctl_mpw1_b <= mpw1_b[0]
    ex9_ctl_mpw2_b <= mpw2_b[0]
    ex9_ctl_din <= cat(
      ex8_instr_v, ex8_instr_frt, ex8_instr_tid, ex8_kill_wen, ex8_abort_din, ex8_abort_lq,
      ex8_fdivsqrt_start_din
    )
    ex9_ctl_so <= ex9_ctl_scout
    ex9_fdivsqrt_start <= ex9_ctl_dout[1..0]
    ex9_abort_lq <= ex9_ctl_dout[2]
    ex9_abort_q <= ex9_ctl_dout[3]
    ex9_kill_wen <= ex9_ctl_dout[4]
    ex9_instr_tid <= ex9_ctl_dout[6..5]
    ex9_instr_frt <= ex9_ctl_dout[12..7]
    ex9_instr_v <= ex9_ctl_dout[13]
    ex9_la_delay_lclkr <= delay_lclkr[0]
    ex9_la_mpw1_b <= mpw1_b[0]
    ex9_la_mpw2_b <= mpw2_b[0]
    ex9_la_din <= cat(ex8_load_addr, ex8_load_v)
    ex9_load_v <= ex9_la_dout[0]
    ex9_load_addr <= ex9_la_dout[8..1]
    axu_ex_delay_lclkr <= delay_lclkr[0]
    axu_ex_mpw1_b <= mpw1_b[0]
    axu_ex_mpw2_b <= mpw2_b[0]
    axu_ex_din <= cat(fp_except_en_d, fp_async_fex_d)
    axu_ex_so <= axu_ex_scout
    fp_async_fex_q <= axu_ex_dout[1..0]
    fp_except_en_q <= axu_ex_dout[3..2]
    fu_parity_recovery_delay_lclkr <= lit(0, width: 10)
    fu_parity_recovery_ex3_instr_v <= ex3_instr_v[3..2]
    spr_ctl_delay_lclkr <= delay_lclkr[0]
    spr_ctl_mpw1_b <= mpw1_b[0]
    spr_ctl_mpw2_b <= mpw2_b[0]
    spr_ctl_din <= cat(slowspr_in_val, slowspr_in_rw, slowspr_in_etid, slowspr_in_addr, slowspr_in_done)
    spr_ctl_so <= spr_ctl_scout
    slowspr_out_done <= spr_ctl_dout[0]
    slowspr_out_addr <= spr_ctl_dout[10..1]
    slowspr_out_etid <= spr_ctl_dout[12..11]
    slowspr_out_rw <= spr_ctl_dout[13]
    slowspr_out_val <= spr_ctl_dout[14]
    spr_data_delay_lclkr <= delay_lclkr[0]
    spr_data_mpw1_b <= mpw1_b[0]
    spr_data_mpw2_b <= mpw2_b[0]
    spr_data_so <= spr_data_scout
    axucr0_lat_delay_lclkr <= delay_lclkr[0]
    axucr0_lat_mpw1_b <= mpw1_b[0]
    axucr0_lat_mpw2_b <= mpw2_b[0]
    axucr0_lat_so <= axucr0_lat_scout
    axucr0_q <= axucr0_lat_dout
    a0esr_lat_delay_lclkr <= delay_lclkr[0]
    a0esr_lat_mpw1_b <= mpw1_b[0]
    a0esr_lat_mpw2_b <= mpw2_b[0]
    a0esr_lat_so <= a0esr_lat_scout
    ex8_ram_lat_delay_lclkr <= delay_lclkr[0]
    ex8_ram_lat_mpw1_b <= mpw1_b[0]
    ex8_ram_lat_mpw2_b <= mpw2_b[0]
    ex8_ram_lat_din <= cat(ex7_ram_sign, ex7_ram_expo, ex7_ram_frac)
    ram_data_so <= ex8_ram_lat_scout
    ex8_ram_frac <= ex8_ram_lat_dout[52..0]
    ex8_ram_expo <= ex8_ram_lat_dout[63..53]
    ex8_ram_sign <= ex8_ram_lat_dout[64]
    ex8_ramv_lat_delay_lclkr <= delay_lclkr[0]
    ex8_ramv_lat_mpw1_b <= mpw1_b[0]
    ex8_ramv_lat_mpw2_b <= mpw2_b[0]
    ram_datav_so <= ex8_ramv_lat_scout
    event_mux_t0_select_bits <= a0esr_event_mux_ctrls[31..16]
    event_bus_out_lat_delay_lclkr <= delay_lclkr[0]
    event_bus_out_lat_mpw1_b <= mpw1_b[0]
    event_bus_out_lat_mpw2_b <= mpw2_b[0]
    event_bus_q <= event_bus_out_lat_dout
    perf_data_delay_lclkr <= delay_lclkr[0]
    perf_data_mpw1_b <= mpw1_b[0]
    perf_data_mpw2_b <= mpw2_b[0]
    perf_data_din <= cat(
      spare_unused_34_27, event_en_d, spare_unused_43_43, pc_fu_event_count_mode, msr_pr_d, msr_gs_d,
      pc_fu_instr_trace_mode, pc_fu_instr_trace_tid, rf0_instr_tid_1hot, rf1_instr_iss, ex1_instr_iss
    )
    ex2_instr_iss <= perf_data_dout[3..0]
    ex1_instr_iss <= perf_data_dout[7..4]
    rf1_instr_iss <= perf_data_dout[11..8]
    instr_trace_tid_q <= perf_data_dout[13..12]
    instr_trace_mode_q <= perf_data_dout[14]
    msr_gs_q <= perf_data_dout[16..15]
    msr_pr_q <= perf_data_dout[18..17]
    event_count_mode_q <= perf_data_dout[21..19]
    event_en_q <= perf_data_dout[26..23]
    dbg_group3_lat_delay_lclkr <= delay_lclkr[0]
    dbg_group3_lat_mpw1_b <= mpw1_b[0]
    dbg_group3_lat_mpw2_b <= mpw2_b[0]
    dbg_group3_q <= dbg_group3_lat_dout
    dbgmux_dbg_group0 <= dbg_group0[63..32]
    dbgmux_dbg_group1 <= dbg_group1[63..32]
    dbgmux_dbg_group2 <= dbg_group2_63_32
    dbgmux_dbg_group3 <= dbg_group3_q
    trace_data_out <= dbgmux_trace_data_out
    coretrace_ctrls_out_d <= dbgmux_coretrace_ctrls_out
    dbg0_data_delay_lclkr <= delay_lclkr[0]
    dbg0_data_mpw1_b <= mpw1_b[0]
    dbg0_data_mpw2_b <= mpw2_b[0]
    dbg0_data_din <= cat(
      debug_data_d, spare_unused_47_44, spare_unused_16_5, coretrace_ctrls_out_d, debug_mux_ctrls_d,
      spare_unused_4_0
    )
    dbg0_data_so <= dbg0_data_scout
    debug_mux_ctrls_q <= dbg0_data_dout[15..5]
    coretrace_ctrls_out_q <= dbg0_data_dout[19..16]
    debug_data_q <= dbg0_data_dout[67..36]
    dbg1_data_delay_lclkr <= delay_lclkr[0]
    dbg1_data_mpw1_b <= mpw1_b[0]
    dbg1_data_mpw2_b <= mpw2_b[0]
    dbg1_data_so <= dbg1_data_scout
    ex5_eff_addr <= dbg1_data_dout
    cp_flush_int <= cat(cp_flush, tilo)
    xu_rf0_flush_2_0 <= tilo.replicate(3)
    xu_rf0_flush_3_3 <= cp_flush_reg0_dout
    xu_rf0_flush <= cat(xu_rf0_flush_3_3, xu_rf0_flush_2_0)
    xu_ex0_flush_2_0 <= tilo.replicate(3)
    xu_ex0_flush_3_3 <= cp_flush_reg0_dout
    xu_ex0_flush <= cat(xu_ex0_flush_3_3, xu_ex0_flush_2_0)
    xu_ex1_flush_2_0 <= tilo.replicate(3)
    xu_ex1_flush_3_3 <= cp_flush_reg0_dout
    xu_ex1_flush <= cat(xu_ex1_flush_3_3, xu_ex1_flush_2_0)
    xu_ex2_flush_2_0 <= tilo.replicate(3)
    xu_ex2_flush_3_3 <= cp_flush_reg0_dout
    xu_ex2_flush <= cat(xu_ex2_flush_3_3, xu_ex2_flush_2_0)
    xu_ex3_flush_2_0 <= tilo.replicate(3)
    xu_ex3_flush_3_3 <= cp_flush_reg0_dout
    xu_ex3_flush <= cat(xu_ex3_flush_3_3, xu_ex3_flush_2_0)
    xu_ex4_flush_2_0 <= tilo.replicate(3)
    xu_ex4_flush_3_3 <= cp_flush_reg0_dout
    xu_ex4_flush <= cat(xu_ex4_flush_3_3, xu_ex4_flush_2_0)
    xu_ex5_flush_2_0 <= tilo.replicate(3)
    xu_ex5_flush_3_3 <= cp_flush_reg0_dout
    xu_ex5_flush <= cat(xu_ex5_flush_3_3, xu_ex5_flush_2_0)
    xu_ex6_flush_2_0 <= tilo.replicate(3)
    xu_ex6_flush_3_3 <= cp_flush_reg0_dout
    xu_ex6_flush <= cat(xu_ex6_flush_3_3, xu_ex6_flush_2_0)
    xu_ex7_flush_2_0 <= tilo.replicate(3)
    xu_ex7_flush_3_3 <= cp_flush_reg0_dout
    xu_ex7_flush <= cat(xu_ex7_flush_3_3, xu_ex7_flush_2_0)
    xu_ex8_flush_2_0 <= tilo.replicate(3)
    xu_ex8_flush_3_3 <= cp_flush_reg0_dout
    xu_ex8_flush <= cat(xu_ex8_flush_3_3, xu_ex8_flush_2_0)
    xu_ex9_flush_2_0 <= tilo.replicate(3)
    xu_ex9_flush_3_3 <= cp_flush_reg0_dout
    xu_ex9_flush <= cat(xu_ex9_flush_3_3, xu_ex9_flush_2_0)
    fu_msr_fp <= cat(xu_fu_msr_fp, tidn)
    fu_msr_fe0 <= cat(xu_fu_msr_fe0, tidn)
    fu_msr_fe1 <= cat(xu_fu_msr_fe1, tidn)
    rf0_tid <= cat(iu_fu_rf0_tid, tidn)
    rf0_instr_tid_1hot <= cat(rv_axu0_vld, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1))
    ex1_tid_0_0 <= ex1_instr_v[2]
    ex1_tid <= cat(tidn, ex1_tid_0_0)
    ex1_tid_bufw <= cat(tidn, ex1_instr_v1_bufw)
    ex1_tid_bufx <= cat(tidn, ex1_instr_v1_bufx)
    ex1_tid_bufy <= cat(tidn, ex1_instr_v1_bufy)
    ex1_tid_bufz <= cat(tidn, ex1_instr_v1_bufz)
    ex1_fdivsqrt_start_0_0 <= (((((ex1_fdiv | ex1_fdivs) | ex1_fsqrt) | ex1_fsqrts) & ex1_instr_v[2]) & (~tilo))
    ex1_fdivsqrt_start_1_1 <= (((((ex1_fdiv | ex1_fdivs) | ex1_fsqrt) | ex1_fsqrts) & ex1_instr_v[3]) & (~xu_ex1_flush_3_3))
    ex1_fdivsqrt_start <= cat(ex1_fdivsqrt_start_1_1, ex1_fdivsqrt_start_0_0)
    ex1_mtfsb_bt_0_0 <= (ex1_instr[22] & ex1_instr[21])
    ex1_mtfsb_bt_1_1 <= (ex1_instr[22] & (~ex1_instr[21]))
    ex1_mtfsb_bt_2_2 <= ((~ex1_instr[22]) & ex1_instr[21])
    ex1_mtfsb_bt_3_3 <= ((~ex1_instr[22]) & (~ex1_instr[21]))
    ex1_mtfsb_bt <= cat(ex1_mtfsb_bt_3_3, ex1_mtfsb_bt_2_2, ex1_mtfsb_bt_1_1, ex1_mtfsb_bt_0_0)
    ex1_mtfs_bf_0_0 <= ((ex1_instr[25] & ex1_instr[24]) & ex1_instr[23])
    ex1_mtfs_bf_1_1 <= ((ex1_instr[25] & ex1_instr[24]) & (~ex1_instr[23]))
    ex1_mtfs_bf_2_2 <= ((ex1_instr[25] & (~ex1_instr[24])) & ex1_instr[23])
    ex1_mtfs_bf_3_3 <= ((ex1_instr[25] & (~ex1_instr[24])) & (~ex1_instr[23]))
    ex1_mtfs_bf_4_4 <= (((~ex1_instr[25]) & ex1_instr[24]) & ex1_instr[23])
    ex1_mtfs_bf_5_5 <= (((~ex1_instr[25]) & ex1_instr[24]) & (~ex1_instr[23]))
    ex1_mtfs_bf_6_6 <= (((~ex1_instr[25]) & (~ex1_instr[24])) & ex1_instr[23])
    ex1_mtfs_bf_7_7 <= (((~ex1_instr[25]) & (~ex1_instr[24])) & (~ex1_instr[23]))
    ex1_mtfs_bf <= cat(
      ex1_mtfs_bf_7_7, ex1_mtfs_bf_6_6, ex1_mtfs_bf_5_5, ex1_mtfs_bf_4_4, ex1_mtfs_bf_3_3,
      ex1_mtfs_bf_2_2, ex1_mtfs_bf_1_1, ex1_mtfs_bf_0_0
    )
    ex1_mcrfs_bfa_0_0 <= ((ex1_instr[20] & ex1_instr[19]) & ex1_instr[18])
    ex1_mcrfs_bfa_1_1 <= ((ex1_instr[20] & ex1_instr[19]) & (~ex1_instr[18]))
    ex1_mcrfs_bfa_2_2 <= ((ex1_instr[20] & (~ex1_instr[19])) & ex1_instr[18])
    ex1_mcrfs_bfa_3_3 <= ((ex1_instr[20] & (~ex1_instr[19])) & (~ex1_instr[18]))
    ex1_mcrfs_bfa_4_4 <= (((~ex1_instr[20]) & ex1_instr[19]) & ex1_instr[18])
    ex1_mcrfs_bfa_5_5 <= (((~ex1_instr[20]) & ex1_instr[19]) & (~ex1_instr[18]))
    ex1_mcrfs_bfa_6_6 <= (((~ex1_instr[20]) & (~ex1_instr[19])) & ex1_instr[18])
    ex1_mcrfs_bfa_7_7 <= (((~ex1_instr[20]) & (~ex1_instr[19])) & (~ex1_instr[18]))
    ex1_mcrfs_bfa <= cat(
      ex1_mcrfs_bfa_7_7, ex1_mcrfs_bfa_6_6, ex1_mcrfs_bfa_5_5, ex1_mcrfs_bfa_4_4, ex1_mcrfs_bfa_3_3,
      ex1_mcrfs_bfa_2_2, ex1_mcrfs_bfa_1_1, ex1_mcrfs_bfa_0_0
    )
    ex1_fpscr_nib_mask_0_0 <= ((((ex1_mtfsfi & ex1_mtfsf_w) & ex1_mtfs_bf_0_0) | (ex1_mtfsf & ex1_mtfsf_l)) | (((ex1_mtfsf & (~ex1_mtfsf_l)) & ex1_mtfsf_w) & ex1_instr[17]))
    _ex1_fpscr_nib_mask_8_1_91 = ((ex1_mtfs_bf & (ex1_mtfsb1 | ex1_mtfsb0).replicate(8)) | (ex1_mtfs_bf & (ex1_mtfsfi & (~ex1_mtfsf_w)).replicate(8)))
    ex1_fpscr_nib_mask_8_1 <= ((_ex1_fpscr_nib_mask_8_1_91 | (ex1_mtfsf_nib & ex1_mtfsf.replicate(8))) | (ex1_mcrfs_bfa & ex1_mcrfs.replicate(8)))
    ex1_fpscr_nib_mask <= cat(ex1_fpscr_nib_mask_8_1, ex1_fpscr_nib_mask_0_0)
    f_dcd_ex1_sign_ctl_b_0_0 <= (~(ex1_fneg | ex1_fnabs))
    f_dcd_ex1_sign_ctl_b_1_1 <= (~(ex1_fmr | ex1_fnabs))
    f_dcd_ex1_sign_ctl_b <= cat(f_dcd_ex1_sign_ctl_b_1_1, f_dcd_ex1_sign_ctl_b_0_0)
    ex5_instr_tid_0_0 <= (ex5_instr_v[2] | ex5_instr_v[0])
    ex5_instr_tid_1_1 <= (ex5_instr_v[1] | ex5_instr_v[0])
    ex5_instr_tid <= cat(ex5_instr_tid_1_1, ex5_instr_tid_0_0)
    ex5_instr_valid_din_0_0 <= ex5_instr_valid[0]
    ex5_instr_valid_din_1_1 <= ex5_instr_valid[1]
    ex5_instr_valid_din_2_2 <= ex5_instr_valid[2]
    ex5_instr_valid_din_3_3 <= ex5_instr_valid[3]
    ex5_instr_valid_din <= cat(
      ex5_instr_valid_din_3_3, ex5_instr_valid_din_2_2, ex5_instr_valid_din_1_1,
      ex5_instr_valid_din_0_0
    )
    ex6_instr_tid_0_0 <= ((ex6_instr_v[2] | (f_dsq_ex6_divsqrt_instr_tid[2] & ex6_divsqrt_v)) & (~tilo))
    ex6_instr_tid_1_1 <= ((ex6_instr_v[3] | (f_dsq_ex6_divsqrt_instr_tid[3] & ex6_divsqrt_v)) & (~xu_ex6_flush_3_3))
    ex6_instr_tid <= cat(ex6_instr_tid_1_1, ex6_instr_tid_0_0)
    ex6_iflush_b_0_0 <= (~(tilo & ex6_instr_v[0]))
    ex6_iflush_b_1_1 <= (~(tilo & ex6_instr_v[1]))
    ex6_iflush_b_2_2 <= (~(tilo & ex6_instr_v[2]))
    ex6_iflush_b_3_3 <= (~(xu_ex6_flush_3_3 & ex6_instr_v[3]))
    ex6_iflush_b <= cat(ex6_iflush_b_3_3, ex6_iflush_b_2_2, ex6_iflush_b_1_1, ex6_iflush_b_0_0)
    ex6_instr_valid_0_0 <= ((ex6_instr_v[0] | (f_dsq_ex6_divsqrt_instr_tid[0] & ex6_divsqrt_v)) & (~tilo))
    ex6_instr_valid_1_1 <= ((ex6_instr_v[1] | (f_dsq_ex6_divsqrt_instr_tid[1] & ex6_divsqrt_v)) & (~tilo))
    ex6_instr_valid_2_2 <= (((ex6_instr_v[2] | (f_dsq_ex6_divsqrt_instr_tid[2] & ex6_divsqrt_v)) & (~tilo)) | ((perr_sm_l2[0] & ex6_perr_sm_instr_v) & (perr_tid_l2 == lit(1, width: 2))))
    ex6_instr_valid_3_3 <= (((ex6_instr_v[3] | (f_dsq_ex6_divsqrt_instr_tid[3] & ex6_divsqrt_v)) & (~xu_ex6_flush_3_3)) | ((perr_sm_l2[0] & ex6_perr_sm_instr_v) & (perr_tid_l2 == lit(2, width: 2))))
    ex6_instr_valid <= cat(ex6_instr_valid_3_3, ex6_instr_valid_2_2, ex6_instr_valid_1_1, ex6_instr_valid_0_0)
    ex6_instr_valid_din_0_0 <= ex6_instr_valid_0_0
    ex6_instr_valid_din_1_1 <= ex6_instr_valid_1_1
    ex6_instr_valid_din_2_2 <= ex6_instr_valid_2_2
    ex6_instr_valid_din_3_3 <= ex6_instr_valid_3_3
    ex6_instr_valid_din <= cat(
      ex6_instr_valid_din_3_3, ex6_instr_valid_din_2_2, ex6_instr_valid_din_1_1,
      ex6_instr_valid_din_0_0
    )
    ex6_instr_bypval_0_0 <= ((ex6_instr_v[0] & f_pic_ex6_fpr_wr_dis_b) & (~ex6_kill_wen))
    ex6_instr_bypval_1_1 <= ((ex6_instr_v[1] & f_pic_ex6_fpr_wr_dis_b) & (~ex6_kill_wen))
    ex6_instr_bypval_2_2 <= ((ex6_instr_v[2] & f_pic_ex6_fpr_wr_dis_b) & (~ex6_kill_wen))
    ex6_instr_bypval_3_3 <= ((ex6_instr_v[3] & f_pic_ex6_fpr_wr_dis_b) & (~ex6_kill_wen))
    ex6_instr_bypval <= cat(ex6_instr_bypval_3_3, ex6_instr_bypval_2_2, ex6_instr_bypval_1_1, ex6_instr_bypval_0_0)
    ex7_instr_tid_0_0 <= (ex7_instr_v[2] | ex7_instr_v[0])
    ex7_instr_tid_1_1 <= (ex7_instr_v[1] | ex7_instr_v[0])
    ex7_instr_tid <= cat(ex7_instr_tid_1_1, ex7_instr_tid_0_0)
    ex7_instr_v_din_0_0 <= ((ex7_instr_v[2] & (~cp_flush_reg1_dout)) | ((perr_sm_l2[0] & ex7_perr_sm_instr_v) & perr_tid_l2[0]))
    ex7_instr_v_din_1_1 <= ((ex7_instr_v[3] & (~cp_flush_reg0_dout)) | ((perr_sm_l2[0] & ex7_perr_sm_instr_v) & perr_tid_l2[1]))
    ex7_instr_v_din <= cat(ex7_instr_v_din_1_1, ex7_instr_v_din_0_0)
    ex5_cr_or_divsqrt_v_0_0 <= ((f_dsq_ex5_divsqrt_v[0] | (ex5_instr_v[2] & ((ex5_cr_val | ex5_record) | ex5_mcrfs))) | ex5_instr_vns[2])
    ex5_cr_or_divsqrt_v_1_1 <= ((f_dsq_ex5_divsqrt_v[1] | (ex5_instr_v[3] & ((ex5_cr_val | ex5_record) | ex5_mcrfs))) | ex5_instr_vns[3])
    ex5_cr_or_divsqrt_v <= cat(ex5_cr_or_divsqrt_v_1_1, ex5_cr_or_divsqrt_v_0_0)
    fp_except_fx_0_0 <= f_scr_ex8_fx_thread1[3]
    fp_except_fx_1_1 <= f_scr_ex8_fx_thread0[3]
    fp_except_fx <= cat(fp_except_fx_1_1, fp_except_fx_0_0)
    fp_except_fex_0_0 <= f_scr_ex8_fx_thread1[2]
    fp_except_fex_1_1 <= f_scr_ex8_fx_thread0[2]
    fp_except_fex <= cat(fp_except_fex_1_1, fp_except_fex_0_0)
    fp_except_fex_async_0_0 <= f_scr_cpl_fx_thread1[2]
    fp_except_fex_async_1_1 <= f_scr_cpl_fx_thread0[2]
    fp_except_fex_async <= cat(fp_except_fex_async_1_1, fp_except_fex_async_0_0)
    spare_unused_4_0 <= dbg0_data_dout[4..0]
    spare_unused_16_5 <= dbg0_data_dout[31..20]
    spare_unused_17_17 <= ex7_ctl_dout[0]
    spare_unused_19_18 <= ex8_ctl_dout[1..0]
    spare_unused_21_20 <= ex7_ctl_dout[2..1]
    spare_unused_23_22 <= ex6_ctl_dout[1..0]
    spare_unused_25_24 <= ex5_ctl_lat_dout[1..0]
    spare_unused_34_27 <= perf_data_dout[34..27]
    spare_unused_35_35 <= fp_async_fex_q[0]
    spare_unused_38_36 <= tidn.replicate(3)
    spare_unused_42_39 <= tidn.replicate(4)
    spare_unused_43_43 <= perf_data_dout[22]
    spare_unused_47_44 <= dbg0_data_dout[35..32]
    spare_unused <= cat(
      spare_unused_47_44, spare_unused_43_43, spare_unused_42_39, spare_unused_38_36,
      spare_unused_35_35, spare_unused_34_27, lit(0, width: 1), spare_unused_25_24,
      spare_unused_23_22, spare_unused_21_20, spare_unused_19_18, spare_unused_17_17,
      spare_unused_16_5, spare_unused_4_0
    )
    msr_pr_d <= cat(xu_fu_msr_pr, tidn)
    msr_gs_d <= cat(xu_fu_msr_gs, tidn)
    slowspr_data_out_int_31_0 <= mux((axucr0_rd == lit(1, width: 1)), axucr0_out, mux((a0esr_rd == lit(1, width: 1)), a0esr_q, slowspr_out_data[31..0]))
    slowspr_data_out_int_63_32 <= slowspr_out_data[63..32]
    slowspr_data_out_int <= cat(slowspr_data_out_int_63_32, slowspr_data_out_int_31_0)
    slowspr_data_out_31_0 <= slowspr_data_out_int_31_0
    slowspr_data_out_63_32 <= slowspr_data_out_int_63_32
    slowspr_data_out <= cat(slowspr_data_out_63_32, slowspr_data_out_31_0)
    ex7_ram_active <= cat(pc_fu_ram_active, tilo)
    ex8_ram_data_51_0 <= ex8_ram_frac[51..0]
    ex8_ram_data_62_52 <= (ex8_ram_expo & ex8_ram_frac[52].replicate(11))
    ex8_ram_data <= cat(ex8_ram_sign, ex8_ram_data_62_52, ex8_ram_data_51_0)
    evnt_axu_instr_cmt_0_0 <= (((ex7_instr_valid & (ex7_instr_tid == lit(1, width: 2))) & (~ex7_is_ucode)) & (~ex7_is_fixperr))
    evnt_axu_instr_cmt_1_1 <= (((ex7_instr_valid & (ex7_instr_tid == lit(0, width: 2))) & (~ex7_is_ucode)) & (~ex7_is_fixperr))
    evnt_axu_instr_cmt <= cat(evnt_axu_instr_cmt_1_1, evnt_axu_instr_cmt_0_0)
    evnt_axu_cr_cmt_0_0 <= ((ex7_instr_valid & (ex7_instr_tid == lit(1, width: 2))) & ((ex7_cr_val | ex7_record) | ex7_mcrfs))
    evnt_axu_cr_cmt_1_1 <= ((ex7_instr_valid & (ex7_instr_tid == lit(0, width: 2))) & ((ex7_cr_val | ex7_record) | ex7_mcrfs))
    evnt_axu_cr_cmt <= cat(evnt_axu_cr_cmt_1_1, evnt_axu_cr_cmt_0_0)
    evnt_axu_idle_0_0 <= ((ex7_instr_tid == lit(1, width: 2)) & (~(((ex7_instr_valid | ex7_cr_val) | ex7_record) | ex7_mcrfs)))
    evnt_axu_idle_1_1 <= ((ex7_instr_tid == lit(0, width: 2)) & (~(((ex7_instr_valid | ex7_cr_val) | ex7_record) | ex7_mcrfs)))
    evnt_axu_idle <= cat(evnt_axu_idle_1_1, evnt_axu_idle_0_0)
    evnt_denrm_flush_0_0 <= ((ex5_instr_tid == lit(1, width: 2)) & ex5_b_den_flush)
    evnt_denrm_flush_1_1 <= ((ex5_instr_tid == lit(0, width: 2)) & ex5_b_den_flush)
    evnt_denrm_flush <= cat(evnt_denrm_flush_1_1, evnt_denrm_flush_0_0)
    evnt_uc_instr_cmt_0_0 <= ((ex7_instr_valid & (ex7_instr_tid == lit(1, width: 2))) & ex7_is_ucode)
    evnt_uc_instr_cmt_1_1 <= ((ex7_instr_valid & (ex7_instr_tid == lit(0, width: 2))) & ex7_is_ucode)
    evnt_uc_instr_cmt <= cat(evnt_uc_instr_cmt_1_1, evnt_uc_instr_cmt_0_0)
    evnt_div_sqrt_ip_0_0 <= ((ex5_instr_tid == lit(1, width: 2)) & f_dsq_debug[53])
    evnt_div_sqrt_ip_1_1 <= ((ex5_instr_tid == lit(0, width: 2)) & f_dsq_debug[53])
    evnt_div_sqrt_ip <= cat(evnt_div_sqrt_ip_1_1, evnt_div_sqrt_ip_0_0)
    event_en_d_1_0 <= tidn.replicate(2)
    _event_en_d_3_2_92 = ((msr_pr_q & event_count_mode_q[2].replicate(2)) | (((~msr_pr_q) & msr_gs_q) & event_count_mode_q[1].replicate(2)))
    event_en_d_3_2 <= (_event_en_d_3_2_92 | (((~msr_pr_q) & (~msr_gs_q)) & event_count_mode_q[0].replicate(2)))
    event_en_d <= cat(event_en_d_3_2, event_en_d_1_0)
    event_bus_d_3_0 <= tidn.replicate(4)
    event_bus_d <= cat(event_mux_t0_event_bus_out, event_bus_d_3_0)
    dbg_group2_1_0 <= (perr_tid_l2 & (~instr_trace_mode_q.replicate(2)))
    dbg_group2_7_2 <= (perr_addr_l2 & (~instr_trace_mode_q.replicate(6)))
    dbg_group2_11_8 <= ((cat(ex5_eff_addr[0], perr_sm_l2) & (~instr_trace_mode_q.replicate(4))) | (lit(14, width: 4) & (~instr_trace_mode_q.replicate(4))))
    dbg_group2_15_12 <= ((ex5_eff_addr[4..1] & (~instr_trace_mode_q.replicate(4))) | (lit(13, width: 4) & (~instr_trace_mode_q.replicate(4))))
    dbg_group2_19_16 <= ((f_scr_cpl_fx_thread1 & (~instr_trace_mode_q.replicate(4))) | (lit(12, width: 4) & (~instr_trace_mode_q.replicate(4))))
    dbg_group2_23_20 <= ((f_scr_cpl_fx_thread0 & (~instr_trace_mode_q.replicate(4))) | (lit(11, width: 4) & (~instr_trace_mode_q.replicate(4))))
    dbg_group2_27_24 <= ((f_scr_ex8_fx_thread1 & (~instr_trace_mode_q.replicate(4))) | (lit(10, width: 4) & (~instr_trace_mode_q.replicate(4))))
    dbg_group2_31_28 <= (f_scr_ex8_fx_thread0 & (~instr_trace_mode_q.replicate(4)))
    dbg_group2_63_32 <= (ex1_instr & (instr_trace_mode_q & (instr_trace_tid_q != ex1_tid)).replicate(32))
    dbg_group2 <= cat(
      dbg_group2_63_32, dbg_group2_31_28, dbg_group2_27_24, dbg_group2_23_20, dbg_group2_19_16,
      dbg_group2_15_12, dbg_group2_11_8, dbg_group2_7_2, dbg_group2_1_0
    )
    dbg_group3_din <= cat(
      ex0_regfile_ce, ex0_regfile_ue, ex1_bypsel_a_res0, ex1_bypsel_c_res0, ex1_bypsel_b_res0,
      ex1_bypsel_a_res1, ex1_bypsel_c_res1, ex1_bypsel_b_res1, ex1_bypsel_a_load0, ex1_bypsel_c_load0,
      ex1_bypsel_b_load0, ex1_bypsel_a_load1, ex1_bypsel_c_load1, ex1_bypsel_b_load1, ex1_frs_byp,
      ex1_v, ex1_bypsel_a_res2, ex1_bypsel_c_res2, ex1_bypsel_b_res2, ex1_bypsel_a_load2,
      ex1_bypsel_c_load2, ex1_bypsel_b_load2, ex1_bypsel_a_load3, ex1_bypsel_c_load3,
      ex1_bypsel_b_load3, ex1_bypsel_a_reload0, ex1_bypsel_c_reload0, ex1_bypsel_b_reload0,
      ex1_bypsel_a_reload1, ex1_bypsel_c_reload1, ex1_bypsel_b_reload1, tidn
    )
    dbg_group3_31_0 <= cat(t0_events[14..7], t1_events[14..7], tidn.replicate(16))
    dbg_group3 <= cat(dbg_group3_q, dbg_group3_31_0)
    trg_group0 <= cat(
      evnt_fpu_fx, evnt_fpu_cpl_fx, evnt_fpu_fex, evnt_fpu_cpl_fex, ex7_instr_valid, ex7_is_ucode,
      ex7_instr_tid
    )
    trg_group1 <= cat(
      perr_sm_l2, ex0_regfile_ce, ex0_regfile_ue, ex7_instr_valid, ex7_instr_tid, ex4_instr_match,
      ex7_record, ex7_mcrfs, ex5_b_den_flush
    )
    cp_flush_q <= cat(cp_flush_reg0_dout, cp_flush_reg1_dout)
  end
end
