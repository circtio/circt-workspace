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
# //==##########################################################################
# //==###  FU_DIVSQRT.VHDL                                            #########
# //==###                                                              #########
# //==##########################################################################

# dev/verilog/work/fu_divsqrt.v:38 (fixed configuration)
class FuDivsqrt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_divsqrt"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_dsq_si
  output :f_dsq_so
  input :ex0_act_b
  input :f_dcd_ex0_div
  input :f_dcd_ex0_divs
  input :f_dcd_ex0_sqrt
  input :f_dcd_ex0_sqrts
  input :f_dcd_ex0_record_v
  input :f_dcd_ex2_divsqrt_hole_v
  input :f_dcd_flush, width: 2
  input :f_dcd_ex1_itag, width: 7
  input :f_dcd_ex1_fpscr_addr, width: 6
  input :f_dcd_ex1_instr_frt, width: 6
  input :f_dcd_ex1_instr_tid, width: 4
  input :f_dcd_ex1_divsqrt_cr_bf, width: 5
  input :f_dcd_axucr0_deno
  input :f_scr_ex6_fpscr_rm_thr0, width: 2
  input :f_scr_ex6_fpscr_ee_thr0, width: 5
  input :f_scr_ex6_fpscr_rm_thr1, width: 2
  input :f_scr_ex6_fpscr_ee_thr1, width: 5
  input :f_fmt_ex2_a_sign_div
  input :f_fmt_ex2_a_expo_div_b, width: 13
  input :f_fmt_ex2_a_frac_div, width: 52
  input :f_fmt_ex2_b_sign_div
  input :f_fmt_ex2_b_expo_div_b, width: 13
  input :f_fmt_ex2_b_frac_div, width: 52
  input :f_fmt_ex2_a_zero
  input :f_fmt_ex2_a_zero_dsq
  input :f_fmt_ex2_a_expo_max
  input :f_fmt_ex2_a_expo_max_dsq
  input :f_fmt_ex2_a_frac_zero
  input :f_fmt_ex2_b_zero
  input :f_fmt_ex2_b_zero_dsq
  input :f_fmt_ex2_b_expo_max
  input :f_fmt_ex2_b_expo_max_dsq
  input :f_fmt_ex2_b_frac_zero
  output :f_dsq_ex3_hangcounter_trigger
  output :f_dsq_ex5_divsqrt_v, width: 2
  output :f_dsq_ex6_divsqrt_v, width: 2
  output :f_dsq_ex6_divsqrt_record_v
  output :f_dsq_ex6_divsqrt_v_suppress
  output :f_dsq_ex5_divsqrt_itag, width: 7
  output :f_dsq_ex6_divsqrt_fpscr_addr, width: 6
  output :f_dsq_ex6_divsqrt_instr_frt, width: 6
  output :f_dsq_ex6_divsqrt_instr_tid, width: 4
  output :f_dsq_ex6_divsqrt_cr_bf, width: 5
  output :f_dsq_ex6_divsqrt_sign
  output :f_dsq_ex6_divsqrt_exp, width: 13
  output :f_dsq_ex6_divsqrt_fract, width: 53
  output :f_dsq_ex6_divsqrt_flag_fpscr, width: 16
  output :f_dsq_debug, width: 64

  wire :sg_0
  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :zeros, width: 57
  wire :ones, width: 28
  wire :ex0_act
  wire :ex1_act
  wire :ex2_act
  wire :ex3_act
  wire :ex4_act
  wire :act_so, width: 8
  wire :act_si, width: 8
  wire :ex1_div_instr_lat_scin, width: 15
  wire :ex1_div_instr_lat_scout, width: 15
  wire :ex2_div_instr_lat_scin, width: 6
  wire :ex2_div_instr_lat_scout, width: 6
  wire :ex2_itag_lat_scin, width: 9
  wire :ex2_itag_lat_scout, width: 9
  wire :ex2_fpscr_addr_lat_scin, width: 28
  wire :ex2_fpscr_addr_lat_scout, width: 28
  wire :ex1_div_ctr_lat_scin, width: 19
  wire :ex1_div_ctr_lat_scout, width: 19
  wire :ex5_div_result_lat_scin, width: 96
  wire :ex5_div_result_lat_scout, width: 96
  wire :ex6_div_result_lat_scin, width: 66
  wire :ex6_div_result_lat_scout, width: 66
  wire :ex5_special_case_lat_scin, width: 163
  wire :ex5_special_case_lat_scout, width: 163
  wire :ex5_div_done_lat_scout, width: 4
  wire :ex5_div_done_lat_scin, width: 4
  wire :HW165073_bits
  wire :HW165073_hit
  wire :ex1_divsqrt_running_d
  wire :exx_divsqrt_running_q
  wire :ex1_divsqrt_done
  wire :ex2_divsqrt_done
  wire :ex2_divsqrt_done_din
  wire :ex2_waiting_for_hole
  wire :ex2_divsqrt_zero
  wire :ex3_divsqrt_done_din
  wire :ex4_divsqrt_done_din
  wire :ex5_divsqrt_done_din
  wire :ex3_divsqrt_done
  wire :ex4_divsqrt_done
  wire :ex4_divsqrt_done_q
  wire :ex5_divsqrt_done
  wire :ex6_divsqrt_done
  wire :ex4_start_a_denorm_result
  wire :ex4_start_denorm_result
  wire :ex4_denormalizing_result
  wire :ex4_denormalizing_result_done
  wire :ex4_denormalizing_result_done_din
  wire :ex5_denormalizing_result_done
  wire :ex4_denormalizing_result_shifting
  wire :ex4_divsqrt_denorm_hold
  wire :ex4_denormalizing_result_rounding
  wire :ex4_start_sp_denorm_result
  wire :exp_eq_369
  wire :exp_eq_380
  wire :exp_eq_368
  wire :exp_eq_367
  wire :exp_eq_367to9
  wire :ex4_force_36A
  wire :ex4_force
  wire :ex4_dnr_roundup_incexp
  wire :ex4_roundup_incexp
  wire :ex4_x_roundup_incexp
  wire :ex5_x_roundup_incexp
  wire :ex2_div_a_stage_lat_scout, width: 71
  wire :ex2_div_a_stage_lat_scin, width: 71
  wire :ex2_div_b_stage_lat_scout, width: 71
  wire :ex2_div_b_stage_lat_scin, width: 71
  wire :ex3_div_PR_sumcarry_lat_scout, width: 114
  wire :ex3_div_PR_sumcarry_lat_scin, width: 114
  wire :ex3_div_PR_sum4carry4_lat_scout, width: 8
  wire :ex3_div_PR_sum4carry4_lat_scin, width: 8
  wire :ex3_div_Q_QM_lat_scin, width: 114
  wire :ex3_div_Q_QM_lat_scout, width: 114
  wire :ex3_div_bQ_QM_lat_scin, width: 114
  wire :ex3_div_bQ_QM_lat_scout, width: 114
  wire :ex3_sqrt_bitmask_lat_scin, width: 168
  wire :ex3_sqrt_bitmask_lat_scout, width: 168
  wire :ex2_div_exp_lat_scout, width: 52
  wire :ex2_div_exp_lat_scin, width: 52
  wire :ex3_denom_lat_scout, width: 56
  wire :ex3_denom_lat_scin, width: 56
  wire :exx_div_denorm_lat_scout, width: 27
  wire :exx_div_denorm_lat_scin, width: 27
  wire :ex4_deno_force_zero
  wire :exx_running_act_d
  wire :exx_running_act_q
  wire :act_spare_unused, width: 4
  wire :spare_unused, width: 881
  wire :ex0_record_v
  wire :ex1_record_v
  wire :ex2_record_v
  wire :exx_record_v_din
  wire :exx_record_v_q
  wire :ex0_div
  wire :ex0_divs
  wire :ex0_sqrt
  wire :ex0_sqrts
  wire :ex1_div
  wire :ex1_divs
  wire :ex1_sqrt
  wire :ex1_sqrts
  wire :ex1_div_dout
  wire :ex1_divs_dout
  wire :ex1_sqrt_dout
  wire :ex1_sqrts_dout
  wire :ex2_div
  wire :ex2_divs
  wire :ex2_sqrt
  wire :ex2_sqrts
  wire :ex2_sp
  wire :ex1_instr_v
  wire :ex2_div_or_divs
  wire :ex2_sqrt_or_sqrts
  wire :ex0_anydivsqrt
  wire :ex1_anydivsqrt
  wire :ex2_anydivsqrt
  wire :ex3_anydivsqrt
  wire :ex4_anydivsqrt
  wire :ex5_anydivsqrt
  wire :ex6_anydivsqrt
  wire :ex1_itag_din, width: 7
  wire :exx_itag_q, width: 7
  wire :ex1_fpscr_addr_din, width: 6
  wire :exx_fpscr_addr_q, width: 6
  wire :ex1_instr_frt_din, width: 6
  wire :exx_instr_frt_q, width: 6
  wire :ex1_instr_tid_din, width: 4
  wire :exx_instr_tid_q, width: 4
  wire :tid_init, width: 2
  wire :tid_hold, width: 2
  wire :tid_clear, width: 2
  wire :ex1_cr_bf_din, width: 5
  wire :exx_cr_bf_q, width: 5
  wire :ex0_op_cyc_count_din, width: 8
  wire :ex1_op_cyc_count, width: 8
  wire :ex2_hangcounter_din, width: 8
  wire :ex3_hangcounter_q, width: 8
  wire :ex3_div_hangcounter_lat_scout, width: 8
  wire :ex3_div_hangcounter_lat_scin, width: 8
  wire :f_dsq_debug_din, width: 64
  wire :f_dsq_debug_q, width: 64
  wire :f_dsq_debug_lat_scin, width: 64
  wire :f_dsq_debug_lat_scout, width: 64
  wire :ex2_hangcounter_clear
  wire :ex2_hangcounter_incr
  wire :ex3_hangcounter_trigger
  wire :ex4_sp
  wire :ex4_dp
  wire :exx_sp
  wire :exx_dp
  wire :ex1_cycles_init
  wire :ex1_cycles_decr
  wire :ex1_cycles_hold
  wire :ex1_cycles_clear
  wire :exx_single_precision_d
  wire :exx_single_precision_q
  wire :ex2_a_zero
  wire :ex2_a_SPunderflow_zero
  wire :ex2_a_expo_max
  wire :ex2_a_SPoverflow_expo_max
  wire :ex2_b_SPoverflow_expo_max
  wire :ex2_a_frac_zero
  wire :ex2_b_zero
  wire :ex2_b_SPunderflow_zero
  wire :ex2_b_expo_max
  wire :ex2_b_frac_zero
  wire :exx_a_zero_d
  wire :exx_a_expo_max_d
  wire :exx_a_frac_zero_d
  wire :exx_b_zero_d
  wire :exx_a_SPunderflow_zero_d
  wire :exx_b_SPunderflow_zero_d
  wire :exx_a_SPoverflow_expo_max_d
  wire :exx_b_SPoverflow_expo_max_d
  wire :exx_a_SPoverflow_expo_max_q
  wire :exx_b_SPoverflow_expo_max_q
  wire :exx_b_expo_max_d
  wire :exx_b_frac_zero_d
  wire :exx_a_zero_q
  wire :exx_b_SPunderflow_zero_q
  wire :exx_a_SPunderflow_zero_q
  wire :exx_a_expo_max_q
  wire :exx_a_frac_zero_q
  wire :exx_b_zero_q
  wire :exx_b_expo_max_q
  wire :exx_b_frac_zero_q
  wire :exx_a_NAN
  wire :exx_b_NAN
  wire :exx_a_INF
  wire :exx_b_INF
  wire :exx_a_SPoverflowINF
  wire :exx_b_SPoverflowINF
  wire :exx_b_ZER
  wire :exx_a_ZER
  wire :exx_b_SPunderflowZER
  wire :exx_a_SPunderflowZER
  wire :ex4_a_snan
  wire :ex4_b_snan
  wire :ex4_snan
  wire :exx_hard_spec_case
  wire :ex4_div_by_zero_zx
  wire :ex4_zero_div_zero
  wire :ex4_inf_div_inf
  wire :ex4_sqrt_neg
  wire :ex4_pass_a_nan
  wire :ex4_pass_b_nan
  wire :ex4_pass_nan
  wire :ex4_pass_a_nan_sp
  wire :ex4_pass_b_nan_sp
  wire :ex4_pass_a_nan_dp
  wire :ex4_pass_b_nan_dp
  wire :exx_divsqrt_v_suppress_d
  wire :exx_divsqrt_v_suppress_q
  wire :ex4_force_zero
  wire :ex4_force_zeroone
  wire :ex4_force_inf
  wire :ex5_force_inf
  wire :ex4_force_maxnorm
  wire :ex4_force_maxnorm_sp
  wire :ex4_force_maxnorm_dp
  wire :ex4_force_qnan
  wire :ex4_div_special_case
  wire :ex5_div_special_case
  wire :exx_sqrt_d
  wire :exx_div_d
  wire :exx_div_q, width: 4
  wire :exx_sqrt_q, width: 4
  wire :exx_fpscr_din, width: 7
  wire :exx_fpscr_q, width: 7
  wire :ex4_divsqrt_fract, width: 53
  wire :ex4_divsqrt_fract_cur, width: 57
  wire :ex4_divsqrt_fract_shifted, width: 57
  wire :ex4_divsqrt_fract_shifted_dp, width: 57
  wire :ex4_divsqrt_fract_shifted_spmasked, width: 57
  wire :ex4_divsqrt_fract_stickymask, width: 57
  wire :ex4_divsqrt_fract_dnr, width: 54
  wire :dn_lv1sh00
  wire :dn_lv1sh01
  wire :dn_lv1sh10
  wire :dn_lv1sh11
  wire :dn_lv2sh00
  wire :dn_lv2sh01
  wire :dn_lv2sh10
  wire :dn_lv2sh11
  wire :dn_lv3sh00
  wire :dn_lv3sh01
  wire :dn_lv3sh10
  wire :dn_lv3sh11
  wire :dnsp_lv1sh00
  wire :dnsp_lv1sh01
  wire :dnsp_lv1sh10
  wire :dnsp_lv1sh11
  wire :dnsp_lv2sh00
  wire :dnsp_lv2sh01
  wire :dnsp_lv2sh10
  wire :dnsp_lv2sh11
  wire :dnsp_lv3sh00
  wire :dnsp_lv3sh01
  wire :dnsp_lv3sh10
  wire :dnsp_lv3sh11
  wire :ex4_divsqrt_fract_shifted_00to03, width: 60
  wire :ex4_divsqrt_fract_shifted_00to12, width: 72
  wire :ex4_divsqrt_fract_shifted_00to48, width: 120
  wire :ex4_spdenorm_mask, width: 57
  wire :ex4_spdenorm_mask_shifted_00to03, width: 60
  wire :ex4_spdenorm_mask_shifted_00to12, width: 72
  wire :ex4_spdenorm_mask_shifted_00to48, width: 120
  wire :ex4_spdenorm_mask_lsb, width: 57
  wire :ex4_spdenorm_mask_lsb_shifted_00to03, width: 60
  wire :ex4_spdenorm_mask_lsb_shifted_00to12, width: 72
  wire :ex4_spdenorm_mask_lsb_shifted_00to48, width: 120
  wire :ex4_spdenorm_mask_guard, width: 57
  wire :ex4_spdenorm_mask_guard_shifted_00to03, width: 60
  wire :ex4_spdenorm_mask_guard_shifted_00to12, width: 72
  wire :ex4_spdenorm_mask_guard_shifted_00to48, width: 120
  wire :ex4_spdenorm_mask_round, width: 57
  wire :ex4_spdenorm_mask_round_shifted_00to03, width: 60
  wire :ex4_spdenorm_mask_round_shifted_00to12, width: 72
  wire :ex4_spdenorm_mask_round_shifted_00to48, width: 120
  wire :ex4_divsqrt_fract_special, width: 53
  wire :ex5_divsqrt_fract_special, width: 53
  wire :ex5_divsqrt_fract_d, width: 53
  wire :ex6_divsqrt_fract_q, width: 53
  wire :ex4_divsqrt_exp, width: 13
  wire :ex4_divsqrt_exp_special, width: 13
  wire :ex5_divsqrt_exp_special, width: 13
  wire :ex5_divsqrt_exp_d, width: 13
  wire :ex6_divsqrt_exp_q, width: 13
  wire :ex4_maxnorm_sign
  wire :ex4_divsqrt_sign
  wire :ex4_divsqrt_sign_special
  wire :ex2_b_fract, width: 52
  wire :ex2_a_fract, width: 52
  wire :exx_a_sign_d
  wire :exx_a_biased_13exp_d, width: 13
  wire :exx_a_fract_d, width: 52
  wire :exx_b_sign_d
  wire :exx_b_biased_13exp_d, width: 13
  wire :exx_b_fract_d, width: 52
  wire :exx_a_sign_q
  wire :exx_a_biased_13exp_q, width: 13
  wire :exx_a_fract_q, width: 52
  wire :exx_b_sign_q
  wire :exx_b_biased_13exp_q, width: 13
  wire :exx_b_fract_q, width: 52
  wire :exx_exp_ux_adj, width: 13
  wire :exx_exp_ux_adj_dp, width: 13
  wire :exx_exp_ux_adj_sp, width: 13
  wire :exx_exp_ox_adj, width: 13
  wire :exx_exp_ox_adj_dp, width: 13
  wire :exx_exp_ox_adj_sp, width: 13
  wire :exx_invalid_mixed_precision
  wire :exx_b_ubexp, width: 13
  wire :exy_b_ubexp, width: 13
  wire :exx_exp_adj, width: 13
  wire :exx_exp_adj_p1, width: 13
  wire :exz_exp_addres_x0, width: 13
  wire :exx_exp_addres_ux, width: 13
  wire :exx_exp_addres_ox, width: 13
  wire :exx_exp_addres, width: 13
  wire :exx_exp_addres_div_x0, width: 13
  wire :exx_exp_addres_sqrt_x0, width: 13
  wire :exy_exp_addres_div_x0, width: 13
  wire :exy_exp_addres_div_x0_m1, width: 13
  wire :exz_exp_addres_div_x0_m1, width: 13
  wire :exz_exp_addres_div_x0_adj, width: 13
  wire :exy_exp_addres_sqrt_x0, width: 13
  wire :exx_exp_addres_x0_p1, width: 13
  wire :exx_exp_addres_ux_p1, width: 13
  wire :exx_exp_addres_ox_p1, width: 13
  wire :exy_exp_addres_x0_p1, width: 13
  wire :exy_exp_addres_ux_p1, width: 13
  wire :exy_exp_addres_ox_p1, width: 13
  wire :exy_exp_addres_p1, width: 13
  wire :exx_exp_addres_div_x0_p1, width: 13
  wire :exx_exp_addres_sqrt_x0_p1, width: 13
  wire :ex4_expresult_zero
  wire :denorm_count_start, width: 6
  wire :denorm_shift_amt, width: 6
  wire :denorm_shift_amt_din, width: 6
  wire :denorm_shift_amt_q, width: 6
  wire :sp_denorm_shift_amt, width: 6
  wire :sp_denorm_shift_amt_din, width: 6
  wire :sp_denorm_shift_amt_q, width: 6
  wire :ex2_divsqrt_hole_v_b
  wire :overflow
  wire :underflow
  wire :ueux
  wire :oeox
  wire :zezx
  wire :vevx
  wire :not_ueux_or_oeox
  wire :exy_not_ueux_or_oeox
  wire :exy_oeox
  wire :exy_ueux
  wire :overflow_sp
  wire :sp_overflow_brink_x47E
  wire :ex4_incexp_to_sp_overflow
  wire :dp_overflow_brink_x7FE
  wire :ex4_incexp_to_dp_overflow
  wire :ex4_incexp_to_overflow
  wire :underflow_sp
  wire :overflow_dp
  wire :underflow_dp
  wire :underflow_denorm
  wire :underflow_denorm_dp
  wire :underflow_denorm_sp
  wire :underflow_force_zero
  wire :underflow_force_36A
  wire :underflow_force_zeroone
  wire :overflow_force_inf
  wire :special_force_zero
  wire :special_force_inf
  wire :overflow_force_maxnorm
  wire :underflow_sp_denorm
  wire :sp_denorm_0x369roundup
  wire :sp_denorm_underflow_zero
  wire :sp_denorm_0x380roundup
  wire :exx_q_bit0
  wire :exx_q_bit0_cin
  wire :exx_q_bit1
  wire :exx_q_bit1_div
  wire :exx_q_bit1_sqrt
  wire :exx_q_bit1_cin_div
  wire :exx_q_bit1_cin_sqrt
  wire :exx_q_bit2
  wire :exx_q_bit2_cin
  wire :exx_q_bit3_div
  wire :exx_q_bit3_cin_div
  wire :exx_q_bit3_sqrt
  wire :exx_q_bit3_cin_sqrt
  wire :exx_q_bit3
  wire :exx_nq_bit3
  wire :exx_q_bit22_sel, width: 2
  wire :exx_nq_bit0
  wire :exx_nq_bit1
  wire :exx_nq_bit1_div
  wire :exx_nq_bit1_sqrt
  wire :exx_nq_bit2
  wire :exx_nq_bit3_div
  wire :exx_nq_bit3_sqrt
  wire :exx_notqornq_bit1_sqrt
  wire :exx_notqornq_bit2
  wire :exx_notqornq_bit3_sqrt
  wire :exx_notqornq_bit1_div
  wire :exx_notqornq_bit3_div
  wire :exx_q_bit22
  wire :exx_nq_bit22
  wire :exx_q_bit22_div
  wire :exx_nq_bit22_div
  wire :exx_q_bit22_sqrt
  wire :exx_nq_bit22_sqrt
  wire :exx_notqornq_bit22_sqrt
  wire :exx_notqornq_bit22_div
  wire :exx_q_bit0_b
  wire :exx_nq_bit0_b
  wire :exx_q_bit0_prebuf
  wire :exx_nq_bit0_prebuf
  wire :exx_Q_q, width: 57
  wire :exx_Q_d, width: 57
  wire :exx_QM_q, width: 57
  wire :exx_QM_d, width: 57
  wire :exx_bQ_q, width: 57
  wire :exx_bQ_d, width: 57
  wire :exx_bQM_q, width: 57
  wire :exx_bQM_d, width: 57
  wire :exx_lev0_csaout_sum, width: 57
  wire :exx_lev0_csaout_carry, width: 57
  wire :exx_lev0_csaoutsh_sum, width: 57
  wire :exx_lev0_csaoutsh_carry, width: 57
  wire :exx_lev0_selD
  wire :exx_lev0_selnD
  wire :exx_lev0_selneg
  wire :exx_lev0_selD_b
  wire :exx_lev0_selnD_b
  wire :exx_lev0_selQ
  wire :exx_lev0_selMQ
  wire :exx_lev0_selQ_b
  wire :exx_lev0_selMQ_b
  wire :exx_lev22_selD
  wire :exx_lev22_selnD
  wire :exx_lev22_selneg
  wire :exx_lev22_selQ
  wire :exx_lev22_selMQ
  wire :exx_lev0_csaout_carryout, width: 57
  wire :exx_lev0_divsqrt_csaout_xor, width: 57
  wire :exx_lev1_divsqrt_csaout_xor, width: 57
  wire :exx_lev3_divsqrt_csaout_xor, width: 57
  wire :exx_lev1_div_oper, width: 57
  wire :exx_lev1_sqrt_oper, width: 57
  wire :exx_lev3_div_oper, width: 57
  wire :exx_lev3_sqrt_oper, width: 57
  wire :exx_lev1_div_csaout_sum, width: 57
  wire :exx_lev1_div_csaout_carry, width: 57
  wire :exx_lev1_sqrt_csaout_sum, width: 57
  wire :exx_lev1_sqrt_csaout_carry, width: 57
  wire :exx_lev2_csaout_sum, width: 57
  wire :exx_lev2_csaout_carry, width: 57
  wire :exx_lev3_div_csaout_sum, width: 57
  wire :exx_lev3_div_csaout_carry, width: 57
  wire :exx_lev3_sqrt_csaout_sum, width: 57
  wire :exx_lev3_sqrt_csaout_carry, width: 57
  wire :exx_lev1_div_csaout_carryout, width: 57
  wire :exx_lev1_sqrt_csaout_carryout, width: 57
  wire :exx_lev2_csaout_carryout, width: 57
  wire :exx_lev3_div_csaout_carryout, width: 57
  wire :exx_lev3_sqrt_csaout_carryout, width: 57
  wire :exx_lev22_csaout_carryout_div, width: 57
  wire :exx_lev22_csaout_carryout_sqrt, width: 57
  wire :exx_lev22_csaout_sum_sqrt, width: 57
  wire :exx_lev22_csaout_carry_sqrt, width: 57
  wire :exx_lev22_csaout_sum_div, width: 57
  wire :exx_lev22_csaout_carry_div, width: 57
  wire :exx_lev22_csaout_sum_xor, width: 57
  wire :exx_PR_sum_d, width: 57
  wire :exx_PR_sum_q, width: 57
  wire :exx_PR_sum_d_late, width: 57
  wire :exx_PR_sum_d_early, width: 57
  wire :exx_PR_sum4_q, width: 4
  wire :ex3_divsqrt_remainder, width: 57
  wire :ex4_divsqrt_remainder, width: 57
  wire :ex3_rem_neg
  wire :ex3_rem_neg_b
  wire :ex4_rem_neg, width: 4
  wire :ex4_rem_neg_b, width: 4
  wire :ex4_rem_neg_buf, width: 57
  wire :ex4_rem_neg_buf_b, width: 57
  wire :ex4_rem_nonzero
  wire :ex4_rem_nonzero_fi
  wire :underflow_fi
  wire :ex4_round_up
  wire :ex4_round_up_underflow
  wire :ex4_round_up_dnr
  wire :ex3_norm_shl1
  wire :ex3_norm_shl1_dp
  wire :ex3_norm_shl1_sp
  wire :ex4_norm_shl1
  wire :ex4_norm_shl1_q
  wire :ex4_norm_shl1_d
  wire :ex4_norm_shl1_test
  wire :exx_PR_carry_d, width: 57
  wire :exx_PR_carry_q, width: 57
  wire :exx_PR_carry4_q, width: 4
  wire :exx_PR_sum_shift, width: 57
  wire :exx_PR_sum_final, width: 57
  wire :exx_PR_carry_shift, width: 57
  wire :exx_PR_carry_final, width: 57
  wire :exx_PR_sum_q_shifted, width: 57
  wire :exx_PR_carry_q_shifted, width: 57
  wire :exx_Qin_lev0, width: 57
  wire :exx_QMin_lev0, width: 57
  wire :exx_Qin_lev1_sqrt, width: 57
  wire :exx_QMin_lev1_sqrt, width: 57
  wire :exx_Qin_lev1_div, width: 57
  wire :exx_QMin_lev1_div, width: 57
  wire :exx_bQin_lev1_sqrt, width: 57
  wire :exx_bQMin_lev1_sqrt, width: 57
  wire :exx_bQ_q_t, width: 57
  wire :exx_bQM_q_t, width: 57
  wire :exx_Qin_lev0_sel0
  wire :exx_Qin_lev0_sel1
  wire :exx_QMin_lev0_sel0
  wire :exx_QMin_lev0_sel1
  wire :exx_QMin_lev0_sel2
  wire :exx_Qin_lev1_sel0_sqrt
  wire :exx_Qin_lev1_sel1_sqrt
  wire :exx_Qin_lev1_sel0_div
  wire :exx_Qin_lev1_sel1_div
  wire :exx_QMin_lev1_sel0_div
  wire :exx_QMin_lev1_sel1_div
  wire :exx_QMin_lev1_sel2_div
  wire :exx_QMin_lev1_sel0_sqrt
  wire :exx_QMin_lev1_sel1_sqrt
  wire :exx_QMin_lev1_sel2_sqrt
  wire :exx_sum4, width: 4
  wire :exx_sum4_lev1_div, width: 4
  wire :exx_sum4_lev1_sqrt, width: 4
  wire :exx_sum4_lev2, width: 4
  wire :exx_sum4_lev3_div, width: 4
  wire :exx_sum4_lev3_sqrt, width: 4
  wire :exx_denom_d, width: 56
  wire :exx_denom_q, width: 56
  wire :exx_denomQ_lev0, width: 56
  wire :exx_denomQ_lev22_div, width: 56
  wire :exx_denomQ_lev22_sqrt, width: 56
  wire :exx_denomQ_lev0_nD_b, width: 56
  wire :exx_denomQ_lev0_D_b, width: 56
  wire :exx_denomQ_lev0_Q_b, width: 56
  wire :exx_denomQ_lev0_MQ_b, width: 56
  wire :exx_sqrtlev0_Q, width: 56
  wire :exx_sqrtlev0_MQ, width: 56
  wire :exx_sqrt_newbitmask_din, width: 56
  wire :exx_sqrt_newbitmask_q, width: 56
  wire :exx_sqrt_Qbitmask_din, width: 56
  wire :exx_sqrt_Qbitmask_q, width: 56
  wire :exx_sqrt_QMbitmask_din, width: 56
  wire :exx_sqrt_QMbitmask_q, width: 56
  wire :exx_sqrt_Qmaskvec, width: 56
  wire :exx_sqrt_QMmaskvec, width: 56
  wire :wQ
  wire :wMQ
  wire :exx_sqrtlev22_Q, width: 56
  wire :exx_sqrtlev22_MQ, width: 56
  wire :exx_bQin_lev0, width: 56
  wire :exx_bQMin_lev0, width: 56
  wire :exx_bQin_lev0_t, width: 56
  wire :exx_bQMin_lev0_t, width: 56
  wire :ex2_PR_sum_sel0
  wire :ex2_PR_sum_sel1
  wire :ex2_PR_sum_sel2
  wire :ex2_PR_sum_sel3
  wire :ex2_PR_sum_sel4
  wire :ex2_PR_sum_sel_late
  wire :ex2_PR_sum_sel_early
  wire :ex2_PR_carry_sel0
  wire :ex2_PR_carry_sel1
  wire :ex2_PR_carry_sel2
  wire :ex4_divsqrt_fract_preround, width: 57
  wire :ex4_divsqrt_fract_preround_prenorm, width: 57
  wire :ex4_divsqrt_fract_p0, width: 54
  wire :ex4_divsqrt_fract_p1, width: 54
  wire :ex5_divsqrt_fract_p1, width: 54
  wire :ex5_round_up
  wire :ex4_divsqrt_fract_dnr_p0, width: 54
  wire :ex4_divsqrt_fract_dnr_p1, width: 54
  wire :ex4_divsqrt_fract_dnr_sp_p0, width: 54
  wire :ex4_divsqrt_fract_dnr_sp_p1, width: 54
  wire :ex4_divsqrt_fract_dnr_dp, width: 54
  wire :ex4_divsqrt_fract_dnr_sp, width: 54
  wire :ex4_divsqrt_fract_dnr_sp_prem, width: 54
  wire :denorm_res_shiftoff_exp
  wire :denorm_res_shiftoff_din
  wire :denorm_res_shiftoff_q
  wire :ex4_denorm_res_shiftoff_zero
  wire :ex4_divsqrt_fract_p0_sp, width: 54
  wire :ex4_divsqrt_fract_p1_sp, width: 54
  wire :ex4_divsqrt_fract_p0_dp, width: 54
  wire :ex4_divsqrt_fract_p1_dp, width: 54
  wire :ex4_divsqrt_fract_rounded, width: 54
  wire :exx_divsqrt_sign_d
  wire :exx_divsqrt_exp_d, width: 13
  wire :exx_divsqrt_fract_d, width: 57
  wire :exx_divsqrt_flag_fpscr_d, width: 16
  wire :exx_divsqrt_sign_q
  wire :exx_divsqrt_exp_q, width: 13
  wire :exx_divsqrt_fract_q, width: 57
  wire :exx_divsqrt_flag_fpscr_q, width: 16
  wire :n_flush_d
  wire :n_flush
  wire :f_fmt_ex2_b_expo_div, width: 13
  wire :f_fmt_ex2_a_expo_div, width: 13
  wire :ex1_cycles_d, width: 8
  wire :ex2_cycles_q, width: 8
  wire :lsb
  wire :guard
  wire :round
  wire :sticky
  wire :sticky_w_underflow
  wire :denorm_sticky
  wire :denorm_sticky_q
  wire :denorm_sticky_din
  wire :sign
  wire :denorm_sticky_sp
  wire :denorm_sticky_sp_q
  wire :denorm_sticky_sp_din
  wire :lsb_dnr
  wire :guard_dnr
  wire :round_dnr
  wire :sticky_dnr
  wire :lsb_dnr_sp
  wire :guard_dnr_sp
  wire :round_dnr_sp
  wire :sticky_dnr_sp
  wire :ex4_round_up_dnr_sp
  wire :RNEmode
  wire :RTZmode
  wire :RPImode
  wire :RNImode
  wire :ex4_sp_inexact_roundbits
  wire :ex4_denorm_result_det
  wire :exp_gt_cap
  wire :ex4_sp_denorm_result_det
  wire :ex4_exp_le_896
  wire :denorm_exp_addres, width: 14
  wire :denorm_exp_addres_sp, width: 14
  wire :denorm_count_din, width: 6
  wire :denorm_count_q, width: 6
  wire :VE
  wire :OE
  wire :UE
  wire :ZE
  wire :XE
  wire :act_lat_act
  wire :act_lat_d_mode
  wire :act_lat_din, width: 8
  wire :act_lat_dout, width: 8
  wire :ex1_div_instr_lat_act
  wire :ex1_div_instr_lat_d_mode
  wire :ex1_div_instr_lat_din, width: 15
  wire :ex1_div_instr_lat_dout, width: 15
  wire :ex2_div_instr_lat_act
  wire :ex2_div_instr_lat_d_mode
  wire :ex2_div_instr_lat_din, width: 6
  wire :ex2_div_instr_lat_dout, width: 6
  wire :ex2_div_itag_lat_act
  wire :ex2_div_itag_lat_d_mode
  wire :ex2_div_itag_lat_din, width: 9
  wire :ex2_div_itag_lat_dout, width: 9
  wire :ex2_div_fpscr_addr_cr_bf_lat_act
  wire :ex2_div_fpscr_addr_cr_bf_lat_d_mode
  wire :ex2_div_fpscr_addr_cr_bf_lat_din, width: 28
  wire :ex2_div_fpscr_addr_cr_bf_lat_dout, width: 28
  wire :ex2_div_a_stage_lat_d_mode
  wire :ex2_div_a_stage_lat_din, width: 71
  wire :ex2_div_a_stage_lat_dout, width: 71
  wire :ex2_div_b_stage_lat_d_mode
  wire :ex2_div_b_stage_lat_din, width: 71
  wire :ex2_div_b_stage_lat_dout, width: 71
  wire :ex2_div_exp_lat_d_mode
  wire :ex2_div_exp_lat_din, width: 52
  wire :ex2_div_exp_lat_dout, width: 52
  wire :ex3_div_hangcounter_lat_act
  wire :ex3_div_hangcounter_lat_d_mode
  wire :ex3_div_hangcounter_lat_dout, width: 8
  wire :ex1_div_ctr_lat_act
  wire :ex1_div_ctr_lat_d_mode
  wire :ex1_div_ctr_lat_din, width: 19
  wire :ex1_div_ctr_lat_dout, width: 19
  wire :ex3_div_PR_sumcarry_lat_d_mode
  wire :ex3_div_PR_sumcarry_lat_din, width: 114
  wire :ex3_div_PR_sumcarry_lat_dout, width: 114
  wire :ex3_div_PR_sum4carry4_lat_act
  wire :ex3_div_PR_sum4carry4_lat_d_mode
  wire :ex3_div_PR_sum4carry4_lat_din, width: 8
  wire :ex3_div_PR_sum4carry4_lat_dout, width: 8
  wire :ex3_div_Q_QM_lat_d_mode
  wire :ex3_div_Q_QM_lat_din, width: 114
  wire :ex3_div_Q_QM_lat_dout, width: 114
  wire :ex3_div_bQ_QM_lat_d_mode
  wire :ex3_div_bQ_QM_lat_din, width: 114
  wire :ex3_div_bQ_QM_lat_dout, width: 114
  wire :ex3_sqrt_bitmask_lat_d_mode
  wire :ex3_sqrt_bitmask_lat_din, width: 168
  wire :ex3_sqrt_bitmask_lat_dout, width: 168
  wire :ex3_div_denom_lat_d_mode
  wire :DIVSQRT_XOR2_exx_lev0_div_csaout_sum_a, width: 57
  wire :lev1_div_add4_x, width: 4
  wire :lev1_div_add4_y, width: 4
  wire :lev1_sqrt_add4_x, width: 4
  wire :lev1_sqrt_add4_y, width: 4
  wire :lev2_add4_x, width: 4
  wire :lev2_add4_y, width: 4
  wire :lev3_div_add4_x, width: 4
  wire :lev3_div_add4_y, width: 4
  wire :lev3_sqrt_add4_x, width: 4
  wire :lev3_sqrt_add4_y, width: 4
  wire :DIVSQRT_XOR2_exx_lev22_csaout_sum_div_a, width: 57
  wire :DIVSQRT_XOR2_exx_lev22_csaout_sum_sqrt_a, width: 57
  wire :ex4_div_done_lat_act
  wire :ex4_div_done_lat_d_mode
  wire :ex4_div_done_lat_din, width: 4
  wire :ex4_div_done_lat_dout, width: 4
  wire :exx_div_denorm_lat_act
  wire :exx_div_denorm_lat_d_mode
  wire :exx_div_denorm_lat_din, width: 27
  wire :exx_div_denorm_lat_dout, width: 27
  wire :ex5_div_result_lat_d_mode
  wire :ex5_div_result_lat_din, width: 96
  wire :ex5_div_result_lat_dout, width: 96
  wire :ex5_special_case_lat_d_mode
  wire :ex5_special_case_lat_din, width: 163
  wire :ex5_special_case_lat_dout, width: 163
  wire :ex6_div_result_lat_act
  wire :ex6_div_result_lat_d_mode
  wire :ex6_div_result_lat_din, width: 66
  wire :ex6_div_result_lat_dout, width: 66
  wire :f_dsq_debug_lat_act
  wire :f_dsq_debug_lat_d_mode
  wire :act_spare_unused_0_0
  wire :act_spare_unused_2_2
  wire :ex1_instr_tid_din_3_2, width: 2
  wire :spare_unused_2_2
  wire :spare_unused_69_3, width: 67
  wire :spare_unused_136_70, width: 67
  wire :spare_unused_203_137, width: 67
  wire :spare_unused_266_204, width: 63
  wire :spare_unused_282_270, width: 13
  wire :spare_unused_283_283
  wire :spare_unused_338_286, width: 53
  wire :spare_unused_339_339
  wire :spare_unused_340_340
  wire :spare_unused_341_341
  wire :spare_unused_395_345, width: 51
  wire :spare_unused_396_396
  wire :spare_unused_447_397, width: 51
  wire :spare_unused_448_448
  wire :spare_unused_499_449, width: 51
  wire :spare_unused_500_500
  wire :spare_unused_551_501, width: 51
  wire :spare_unused_552_552
  wire :spare_unused_553_553
  wire :spare_unused_554_554
  wire :spare_unused_605_555, width: 51
  wire :spare_unused_606_606
  wire :spare_unused_607_607
  wire :spare_unused_658_608, width: 51
  wire :spare_unused_659_659
  wire :spare_unused_712_662, width: 51
  wire :spare_unused_713_713
  wire :spare_unused_764_714, width: 51
  wire :spare_unused_765_765
  wire :spare_unused_816_766, width: 51
  wire :spare_unused_817_817
  wire :spare_unused_868_818, width: 51
  wire :spare_unused_869_869
  wire :spare_unused_870_870
  wire :spare_unused_871_871
  wire :spare_unused_872_872
  wire :spare_unused_874_874
  wire :spare_unused_875_875
  wire :spare_unused_876_876
  wire :spare_unused_877_877
  wire :spare_unused_878_878
  wire :ex4_rem_neg_buf_13_0, width: 14
  wire :ex4_rem_neg_buf_27_14, width: 14
  wire :ex4_rem_neg_buf_41_28, width: 14
  wire :ex4_rem_neg_buf_56_42, width: 15
  wire :ex4_rem_neg_buf_b_13_0, width: 14
  wire :ex4_rem_neg_buf_b_27_14, width: 14
  wire :ex4_rem_neg_buf_b_41_28, width: 14
  wire :ex4_rem_neg_buf_b_56_42, width: 15
  wire :exx_divsqrt_flag_fpscr_d_1_1
  wire :exx_divsqrt_flag_fpscr_d_2_2
  wire :exx_divsqrt_flag_fpscr_d_5_5
  wire :exx_divsqrt_flag_fpscr_d_7_7
  wire :exx_divsqrt_flag_fpscr_d_8_8
  wire :exx_divsqrt_flag_fpscr_d_10_10
  wire :exx_divsqrt_flag_fpscr_d_11_11
  wire :exx_divsqrt_flag_fpscr_d_12_12
  wire :exx_divsqrt_flag_fpscr_d_14_14
  wire :exx_divsqrt_flag_fpscr_d_15_15
  wire :f_dsq_ex5_divsqrt_v_0_0
  wire :f_dsq_ex5_divsqrt_v_1_1
  wire :f_dsq_ex6_divsqrt_v_0_0
  wire :f_dsq_ex6_divsqrt_v_1_1
  wire :f_dsq_debug_din_34_0, width: 35
  wire :f_dsq_debug_din_36_36
  wire :f_dsq_debug_din_37_37
  wire :f_dsq_debug_din_38_38
  wire :f_dsq_debug_din_39_39
  wire :f_dsq_debug_din_44_44
  wire :f_dsq_debug_din_45_45
  wire :f_dsq_debug_din_46_46
  wire :f_dsq_debug_din_47_47
  wire :f_dsq_debug_din_48_48
  wire :f_dsq_debug_din_49_49
  wire :f_dsq_debug_din_50_50
  wire :f_dsq_debug_din_51_51
  wire :ex4_rem_neg_b_0_0
  wire :ex4_rem_neg_b_1_1
  wire :ex4_rem_neg_b_2_2
  wire :ex4_rem_neg_b_3_3
  wire :ex4_rem_neg_0_0
  wire :ex4_rem_neg_1_1
  wire :ex4_rem_neg_2_2
  wire :ex4_rem_neg_3_3

  instance :thold_reg_0, TriPlat28
  port :vdd => [:thold_reg_0, :vd]
  port :gnd => [:thold_reg_0, :gd]
  port :clk => [:thold_reg_0, :clk]
  port :rst => [:thold_reg_0, :rst]
  port :flush => [:thold_reg_0, :flush]
  port :thold_1 => [:thold_reg_0, :din]
  port [:thold_reg_0, :q] => :thold_0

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

  instance :act_lat, TriRlmregP419
  port :vdd => [:act_lat, :vd]
  port :gnd => [:act_lat, :gd]
  port :clk => [:act_lat, :clk]
  port :rst => [:act_lat, :rst]
  port :act_lat_act => [:act_lat, :act]
  port :force_t => [:act_lat, :force_t]
  port :thold_0_b => [:act_lat, :thold_b]
  port :act_lat_d_mode => [:act_lat, :d_mode]
  port :sg_0 => [:act_lat, :sg]
  port :delay_lclkr => [:act_lat, :delay_lclkr]
  port :mpw1_b => [:act_lat, :mpw1_b]
  port :mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_so
  port [:act_lat, :dout] => :act_lat_dout

  instance :ex1_div_instr_lat, TriRlmregP423
  port :vdd => [:ex1_div_instr_lat, :vd]
  port :gnd => [:ex1_div_instr_lat, :gd]
  port :clk => [:ex1_div_instr_lat, :clk]
  port :rst => [:ex1_div_instr_lat, :rst]
  port :ex1_div_instr_lat_act => [:ex1_div_instr_lat, :act]
  port :force_t => [:ex1_div_instr_lat, :force_t]
  port :thold_0_b => [:ex1_div_instr_lat, :thold_b]
  port :ex1_div_instr_lat_d_mode => [:ex1_div_instr_lat, :d_mode]
  port :sg_0 => [:ex1_div_instr_lat, :sg]
  port :delay_lclkr => [:ex1_div_instr_lat, :delay_lclkr]
  port :mpw1_b => [:ex1_div_instr_lat, :mpw1_b]
  port :mpw2_b => [:ex1_div_instr_lat, :mpw2_b]
  port :ex1_div_instr_lat_scin => [:ex1_div_instr_lat, :scin]
  port :ex1_div_instr_lat_din => [:ex1_div_instr_lat, :din]
  port [:ex1_div_instr_lat, :scout] => :ex1_div_instr_lat_scout
  port [:ex1_div_instr_lat, :dout] => :ex1_div_instr_lat_dout

  instance :ex2_div_instr_lat, TriRlmregP410
  port :vdd => [:ex2_div_instr_lat, :vd]
  port :gnd => [:ex2_div_instr_lat, :gd]
  port :clk => [:ex2_div_instr_lat, :clk]
  port :rst => [:ex2_div_instr_lat, :rst]
  port :ex2_div_instr_lat_act => [:ex2_div_instr_lat, :act]
  port :force_t => [:ex2_div_instr_lat, :force_t]
  port :thold_0_b => [:ex2_div_instr_lat, :thold_b]
  port :ex2_div_instr_lat_d_mode => [:ex2_div_instr_lat, :d_mode]
  port :sg_0 => [:ex2_div_instr_lat, :sg]
  port :delay_lclkr => [:ex2_div_instr_lat, :delay_lclkr]
  port :mpw1_b => [:ex2_div_instr_lat, :mpw1_b]
  port :mpw2_b => [:ex2_div_instr_lat, :mpw2_b]
  port :ex2_div_instr_lat_scin => [:ex2_div_instr_lat, :scin]
  port :ex2_div_instr_lat_din => [:ex2_div_instr_lat, :din]
  port [:ex2_div_instr_lat, :scout] => :ex2_div_instr_lat_scout
  port [:ex2_div_instr_lat, :dout] => :ex2_div_instr_lat_dout

  instance :ex2_div_itag_lat, TriRlmregP284
  port :vdd => [:ex2_div_itag_lat, :vd]
  port :gnd => [:ex2_div_itag_lat, :gd]
  port :clk => [:ex2_div_itag_lat, :clk]
  port :rst => [:ex2_div_itag_lat, :rst]
  port :ex2_div_itag_lat_act => [:ex2_div_itag_lat, :act]
  port :force_t => [:ex2_div_itag_lat, :force_t]
  port :thold_0_b => [:ex2_div_itag_lat, :thold_b]
  port :ex2_div_itag_lat_d_mode => [:ex2_div_itag_lat, :d_mode]
  port :sg_0 => [:ex2_div_itag_lat, :sg]
  port :delay_lclkr => [:ex2_div_itag_lat, :delay_lclkr]
  port :mpw1_b => [:ex2_div_itag_lat, :mpw1_b]
  port :mpw2_b => [:ex2_div_itag_lat, :mpw2_b]
  port :ex2_itag_lat_scin => [:ex2_div_itag_lat, :scin]
  port :ex2_div_itag_lat_din => [:ex2_div_itag_lat, :din]
  port [:ex2_div_itag_lat, :scout] => :ex2_itag_lat_scout
  port [:ex2_div_itag_lat, :dout] => :ex2_div_itag_lat_dout

  instance :ex2_div_fpscr_addr_cr_bf_lat, TriRlmregP424
  port :vdd => [:ex2_div_fpscr_addr_cr_bf_lat, :vd]
  port :gnd => [:ex2_div_fpscr_addr_cr_bf_lat, :gd]
  port :clk => [:ex2_div_fpscr_addr_cr_bf_lat, :clk]
  port :rst => [:ex2_div_fpscr_addr_cr_bf_lat, :rst]
  port :ex2_div_fpscr_addr_cr_bf_lat_act => [:ex2_div_fpscr_addr_cr_bf_lat, :act]
  port :force_t => [:ex2_div_fpscr_addr_cr_bf_lat, :force_t]
  port :thold_0_b => [:ex2_div_fpscr_addr_cr_bf_lat, :thold_b]
  port :ex2_div_fpscr_addr_cr_bf_lat_d_mode => [:ex2_div_fpscr_addr_cr_bf_lat, :d_mode]
  port :sg_0 => [:ex2_div_fpscr_addr_cr_bf_lat, :sg]
  port :delay_lclkr => [:ex2_div_fpscr_addr_cr_bf_lat, :delay_lclkr]
  port :mpw1_b => [:ex2_div_fpscr_addr_cr_bf_lat, :mpw1_b]
  port :mpw2_b => [:ex2_div_fpscr_addr_cr_bf_lat, :mpw2_b]
  port :ex2_fpscr_addr_lat_scin => [:ex2_div_fpscr_addr_cr_bf_lat, :scin]
  port :ex2_div_fpscr_addr_cr_bf_lat_din => [:ex2_div_fpscr_addr_cr_bf_lat, :din]
  port [:ex2_div_fpscr_addr_cr_bf_lat, :scout] => :ex2_fpscr_addr_lat_scout
  port [:ex2_div_fpscr_addr_cr_bf_lat, :dout] => :ex2_div_fpscr_addr_cr_bf_lat_dout

  instance :ex2_div_a_stage_lat, TriRlmregP425
  port :vdd => [:ex2_div_a_stage_lat, :vd]
  port :gnd => [:ex2_div_a_stage_lat, :gd]
  port :clk => [:ex2_div_a_stage_lat, :clk]
  port :rst => [:ex2_div_a_stage_lat, :rst]
  port :exx_running_act_q => [:ex2_div_a_stage_lat, :act]
  port :force_t => [:ex2_div_a_stage_lat, :force_t]
  port :thold_0_b => [:ex2_div_a_stage_lat, :thold_b]
  port :ex2_div_a_stage_lat_d_mode => [:ex2_div_a_stage_lat, :d_mode]
  port :sg_0 => [:ex2_div_a_stage_lat, :sg]
  port :delay_lclkr => [:ex2_div_a_stage_lat, :delay_lclkr]
  port :mpw1_b => [:ex2_div_a_stage_lat, :mpw1_b]
  port :mpw2_b => [:ex2_div_a_stage_lat, :mpw2_b]
  port :ex2_div_a_stage_lat_scin => [:ex2_div_a_stage_lat, :scin]
  port :ex2_div_a_stage_lat_din => [:ex2_div_a_stage_lat, :din]
  port [:ex2_div_a_stage_lat, :scout] => :ex2_div_a_stage_lat_scout
  port [:ex2_div_a_stage_lat, :dout] => :ex2_div_a_stage_lat_dout

  instance :ex2_div_b_stage_lat, TriRlmregP425
  port :vdd => [:ex2_div_b_stage_lat, :vd]
  port :gnd => [:ex2_div_b_stage_lat, :gd]
  port :clk => [:ex2_div_b_stage_lat, :clk]
  port :rst => [:ex2_div_b_stage_lat, :rst]
  port :exx_running_act_q => [:ex2_div_b_stage_lat, :act]
  port :force_t => [:ex2_div_b_stage_lat, :force_t]
  port :thold_0_b => [:ex2_div_b_stage_lat, :thold_b]
  port :ex2_div_b_stage_lat_d_mode => [:ex2_div_b_stage_lat, :d_mode]
  port :sg_0 => [:ex2_div_b_stage_lat, :sg]
  port :delay_lclkr => [:ex2_div_b_stage_lat, :delay_lclkr]
  port :mpw1_b => [:ex2_div_b_stage_lat, :mpw1_b]
  port :mpw2_b => [:ex2_div_b_stage_lat, :mpw2_b]
  port :ex2_div_b_stage_lat_scin => [:ex2_div_b_stage_lat, :scin]
  port :ex2_div_b_stage_lat_din => [:ex2_div_b_stage_lat, :din]
  port [:ex2_div_b_stage_lat, :scout] => :ex2_div_b_stage_lat_scout
  port [:ex2_div_b_stage_lat, :dout] => :ex2_div_b_stage_lat_dout

  instance :ex2_div_exp_lat, TriRlmregP278
  port :vdd => [:ex2_div_exp_lat, :vd]
  port :gnd => [:ex2_div_exp_lat, :gd]
  port :clk => [:ex2_div_exp_lat, :clk]
  port :rst => [:ex2_div_exp_lat, :rst]
  port :exx_running_act_q => [:ex2_div_exp_lat, :act]
  port :force_t => [:ex2_div_exp_lat, :force_t]
  port :thold_0_b => [:ex2_div_exp_lat, :thold_b]
  port :ex2_div_exp_lat_d_mode => [:ex2_div_exp_lat, :d_mode]
  port :sg_0 => [:ex2_div_exp_lat, :sg]
  port :delay_lclkr => [:ex2_div_exp_lat, :delay_lclkr]
  port :mpw1_b => [:ex2_div_exp_lat, :mpw1_b]
  port :mpw2_b => [:ex2_div_exp_lat, :mpw2_b]
  port :ex2_div_exp_lat_scin => [:ex2_div_exp_lat, :scin]
  port :ex2_div_exp_lat_din => [:ex2_div_exp_lat, :din]
  port [:ex2_div_exp_lat, :scout] => :ex2_div_exp_lat_scout
  port [:ex2_div_exp_lat, :dout] => :ex2_div_exp_lat_dout

  instance :ex3_div_hangcounter_lat, TriRlmregP16
  port :vdd => [:ex3_div_hangcounter_lat, :vd]
  port :gnd => [:ex3_div_hangcounter_lat, :gd]
  port :clk => [:ex3_div_hangcounter_lat, :clk]
  port :rst => [:ex3_div_hangcounter_lat, :rst]
  port :ex3_div_hangcounter_lat_act => [:ex3_div_hangcounter_lat, :act]
  port :force_t => [:ex3_div_hangcounter_lat, :force_t]
  port :thold_0_b => [:ex3_div_hangcounter_lat, :thold_b]
  port :ex3_div_hangcounter_lat_d_mode => [:ex3_div_hangcounter_lat, :d_mode]
  port :sg_0 => [:ex3_div_hangcounter_lat, :sg]
  port :delay_lclkr => [:ex3_div_hangcounter_lat, :delay_lclkr]
  port :mpw1_b => [:ex3_div_hangcounter_lat, :mpw1_b]
  port :mpw2_b => [:ex3_div_hangcounter_lat, :mpw2_b]
  port :ex3_div_hangcounter_lat_scin => [:ex3_div_hangcounter_lat, :scin]
  port :ex2_hangcounter_din => [:ex3_div_hangcounter_lat, :din]
  port [:ex3_div_hangcounter_lat, :scout] => :ex3_div_hangcounter_lat_scout
  port [:ex3_div_hangcounter_lat, :dout] => :ex3_div_hangcounter_lat_dout

  instance :ex1_div_ctr_lat, TriRlmregP195
  port :vdd => [:ex1_div_ctr_lat, :vd]
  port :gnd => [:ex1_div_ctr_lat, :gd]
  port :clk => [:ex1_div_ctr_lat, :clk]
  port :rst => [:ex1_div_ctr_lat, :rst]
  port :ex1_div_ctr_lat_act => [:ex1_div_ctr_lat, :act]
  port :force_t => [:ex1_div_ctr_lat, :force_t]
  port :thold_0_b => [:ex1_div_ctr_lat, :thold_b]
  port :ex1_div_ctr_lat_d_mode => [:ex1_div_ctr_lat, :d_mode]
  port :sg_0 => [:ex1_div_ctr_lat, :sg]
  port :delay_lclkr => [:ex1_div_ctr_lat, :delay_lclkr]
  port :mpw1_b => [:ex1_div_ctr_lat, :mpw1_b]
  port :mpw2_b => [:ex1_div_ctr_lat, :mpw2_b]
  port :ex1_div_ctr_lat_scin => [:ex1_div_ctr_lat, :scin]
  port :ex1_div_ctr_lat_din => [:ex1_div_ctr_lat, :din]
  port [:ex1_div_ctr_lat, :scout] => :ex1_div_ctr_lat_scout
  port [:ex1_div_ctr_lat, :dout] => :ex1_div_ctr_lat_dout

  instance :ex3_div_PR_sumcarry_lat, TriRlmregP426
  port :vdd => [:ex3_div_PR_sumcarry_lat, :vd]
  port :gnd => [:ex3_div_PR_sumcarry_lat, :gd]
  port :clk => [:ex3_div_PR_sumcarry_lat, :clk]
  port :rst => [:ex3_div_PR_sumcarry_lat, :rst]
  port :exx_running_act_q => [:ex3_div_PR_sumcarry_lat, :act]
  port :force_t => [:ex3_div_PR_sumcarry_lat, :force_t]
  port :thold_0_b => [:ex3_div_PR_sumcarry_lat, :thold_b]
  port :ex3_div_PR_sumcarry_lat_d_mode => [:ex3_div_PR_sumcarry_lat, :d_mode]
  port :sg_0 => [:ex3_div_PR_sumcarry_lat, :sg]
  port :delay_lclkr => [:ex3_div_PR_sumcarry_lat, :delay_lclkr]
  port :mpw1_b => [:ex3_div_PR_sumcarry_lat, :mpw1_b]
  port :mpw2_b => [:ex3_div_PR_sumcarry_lat, :mpw2_b]
  port :ex3_div_PR_sumcarry_lat_scin => [:ex3_div_PR_sumcarry_lat, :scin]
  port :ex3_div_PR_sumcarry_lat_din => [:ex3_div_PR_sumcarry_lat, :din]
  port [:ex3_div_PR_sumcarry_lat, :scout] => :ex3_div_PR_sumcarry_lat_scout
  port [:ex3_div_PR_sumcarry_lat, :dout] => :ex3_div_PR_sumcarry_lat_dout

  instance :ex3_div_PR_sum4carry4_lat, TriRlmregP419
  port :vdd => [:ex3_div_PR_sum4carry4_lat, :vd]
  port :gnd => [:ex3_div_PR_sum4carry4_lat, :gd]
  port :clk => [:ex3_div_PR_sum4carry4_lat, :clk]
  port :rst => [:ex3_div_PR_sum4carry4_lat, :rst]
  port :ex3_div_PR_sum4carry4_lat_act => [:ex3_div_PR_sum4carry4_lat, :act]
  port :force_t => [:ex3_div_PR_sum4carry4_lat, :force_t]
  port :thold_0_b => [:ex3_div_PR_sum4carry4_lat, :thold_b]
  port :ex3_div_PR_sum4carry4_lat_d_mode => [:ex3_div_PR_sum4carry4_lat, :d_mode]
  port :sg_0 => [:ex3_div_PR_sum4carry4_lat, :sg]
  port :delay_lclkr => [:ex3_div_PR_sum4carry4_lat, :delay_lclkr]
  port :mpw1_b => [:ex3_div_PR_sum4carry4_lat, :mpw1_b]
  port :mpw2_b => [:ex3_div_PR_sum4carry4_lat, :mpw2_b]
  port :ex3_div_PR_sum4carry4_lat_scin => [:ex3_div_PR_sum4carry4_lat, :scin]
  port :ex3_div_PR_sum4carry4_lat_din => [:ex3_div_PR_sum4carry4_lat, :din]
  port [:ex3_div_PR_sum4carry4_lat, :scout] => :ex3_div_PR_sum4carry4_lat_scout
  port [:ex3_div_PR_sum4carry4_lat, :dout] => :ex3_div_PR_sum4carry4_lat_dout

  instance :ex3_div_Q_QM_lat, TriRlmregP426
  port :vdd => [:ex3_div_Q_QM_lat, :vd]
  port :gnd => [:ex3_div_Q_QM_lat, :gd]
  port :clk => [:ex3_div_Q_QM_lat, :clk]
  port :rst => [:ex3_div_Q_QM_lat, :rst]
  port :exx_running_act_q => [:ex3_div_Q_QM_lat, :act]
  port :force_t => [:ex3_div_Q_QM_lat, :force_t]
  port :thold_0_b => [:ex3_div_Q_QM_lat, :thold_b]
  port :ex3_div_Q_QM_lat_d_mode => [:ex3_div_Q_QM_lat, :d_mode]
  port :sg_0 => [:ex3_div_Q_QM_lat, :sg]
  port :delay_lclkr => [:ex3_div_Q_QM_lat, :delay_lclkr]
  port :mpw1_b => [:ex3_div_Q_QM_lat, :mpw1_b]
  port :mpw2_b => [:ex3_div_Q_QM_lat, :mpw2_b]
  port :ex3_div_Q_QM_lat_scin => [:ex3_div_Q_QM_lat, :scin]
  port :ex3_div_Q_QM_lat_din => [:ex3_div_Q_QM_lat, :din]
  port [:ex3_div_Q_QM_lat, :scout] => :ex3_div_Q_QM_lat_scout
  port [:ex3_div_Q_QM_lat, :dout] => :ex3_div_Q_QM_lat_dout

  instance :ex3_div_bQ_QM_lat, TriRlmregP426
  port :vdd => [:ex3_div_bQ_QM_lat, :vd]
  port :gnd => [:ex3_div_bQ_QM_lat, :gd]
  port :clk => [:ex3_div_bQ_QM_lat, :clk]
  port :rst => [:ex3_div_bQ_QM_lat, :rst]
  port :exx_running_act_q => [:ex3_div_bQ_QM_lat, :act]
  port :force_t => [:ex3_div_bQ_QM_lat, :force_t]
  port :thold_0_b => [:ex3_div_bQ_QM_lat, :thold_b]
  port :ex3_div_bQ_QM_lat_d_mode => [:ex3_div_bQ_QM_lat, :d_mode]
  port :sg_0 => [:ex3_div_bQ_QM_lat, :sg]
  port :delay_lclkr => [:ex3_div_bQ_QM_lat, :delay_lclkr]
  port :mpw1_b => [:ex3_div_bQ_QM_lat, :mpw1_b]
  port :mpw2_b => [:ex3_div_bQ_QM_lat, :mpw2_b]
  port :ex3_div_bQ_QM_lat_scin => [:ex3_div_bQ_QM_lat, :scin]
  port :ex3_div_bQ_QM_lat_din => [:ex3_div_bQ_QM_lat, :din]
  port [:ex3_div_bQ_QM_lat, :scout] => :ex3_div_bQ_QM_lat_scout
  port [:ex3_div_bQ_QM_lat, :dout] => :ex3_div_bQ_QM_lat_dout

  instance :ex3_sqrt_bitmask_lat, TriRlmregP427
  port :vdd => [:ex3_sqrt_bitmask_lat, :vd]
  port :gnd => [:ex3_sqrt_bitmask_lat, :gd]
  port :clk => [:ex3_sqrt_bitmask_lat, :clk]
  port :rst => [:ex3_sqrt_bitmask_lat, :rst]
  port :exx_running_act_q => [:ex3_sqrt_bitmask_lat, :act]
  port :force_t => [:ex3_sqrt_bitmask_lat, :force_t]
  port :thold_0_b => [:ex3_sqrt_bitmask_lat, :thold_b]
  port :ex3_sqrt_bitmask_lat_d_mode => [:ex3_sqrt_bitmask_lat, :d_mode]
  port :sg_0 => [:ex3_sqrt_bitmask_lat, :sg]
  port :delay_lclkr => [:ex3_sqrt_bitmask_lat, :delay_lclkr]
  port :mpw1_b => [:ex3_sqrt_bitmask_lat, :mpw1_b]
  port :mpw2_b => [:ex3_sqrt_bitmask_lat, :mpw2_b]
  port :ex3_sqrt_bitmask_lat_scin => [:ex3_sqrt_bitmask_lat, :scin]
  port :ex3_sqrt_bitmask_lat_din => [:ex3_sqrt_bitmask_lat, :din]
  port [:ex3_sqrt_bitmask_lat, :scout] => :ex3_sqrt_bitmask_lat_scout
  port [:ex3_sqrt_bitmask_lat, :dout] => :ex3_sqrt_bitmask_lat_dout

  instance :ex3_div_denom_lat, TriRlmregP428
  port :vdd => [:ex3_div_denom_lat, :vd]
  port :gnd => [:ex3_div_denom_lat, :gd]
  port :clk => [:ex3_div_denom_lat, :clk]
  port :rst => [:ex3_div_denom_lat, :rst]
  port :exx_running_act_q => [:ex3_div_denom_lat, :act]
  port :force_t => [:ex3_div_denom_lat, :force_t]
  port :thold_0_b => [:ex3_div_denom_lat, :thold_b]
  port :ex3_div_denom_lat_d_mode => [:ex3_div_denom_lat, :d_mode]
  port :sg_0 => [:ex3_div_denom_lat, :sg]
  port :delay_lclkr => [:ex3_div_denom_lat, :delay_lclkr]
  port :mpw1_b => [:ex3_div_denom_lat, :mpw1_b]
  port :mpw2_b => [:ex3_div_denom_lat, :mpw2_b]
  port :ex3_denom_lat_scin => [:ex3_div_denom_lat, :scin]
  port :exx_denom_d => [:ex3_div_denom_lat, :din]
  port [:ex3_div_denom_lat, :scout] => :ex3_denom_lat_scout
  port [:ex3_div_denom_lat, :dout] => :exx_denom_q

  instance :lev0_add4, FuDivsqrtAdd4
  port :exx_PR_sum4_q => [:lev0_add4, :x]
  port :exx_PR_carry4_q => [:lev0_add4, :y]
  port [:lev0_add4, :s] => :exx_sum4

  instance :lev0_div_q_table, FuDivsqrtQTable
  port :exx_sum4 => [:lev0_div_q_table, :x]
  port :exx_q_bit0_cin => [:lev0_div_q_table, :cin]
  port [:lev0_div_q_table, :q] => :exx_q_bit0_prebuf

  instance :lev0_div_nq_table, FuDivsqrtNqTable
  port :exx_sum4 => [:lev0_div_nq_table, :x]
  port [:lev0_div_nq_table, :nq] => :exx_nq_bit0_prebuf

  instance :DIVSQRT_XOR2_exx_lev0_div_csaout_sum, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev0_div_csaout_sum, :y] => :exx_lev0_csaoutsh_sum
  port :DIVSQRT_XOR2_exx_lev0_div_csaout_sum_a => [:DIVSQRT_XOR2_exx_lev0_div_csaout_sum, :a]
  port :exx_lev0_divsqrt_csaout_xor => [:DIVSQRT_XOR2_exx_lev0_div_csaout_sum, :b]

  instance :DIVSQRT_XOR2_exx_lev0_div_csaout_xor, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev0_div_csaout_xor, :y] => :exx_lev0_divsqrt_csaout_xor
  port :exx_PR_sum_q_shifted => [:DIVSQRT_XOR2_exx_lev0_div_csaout_xor, :a]
  port :exx_PR_carry_q_shifted => [:DIVSQRT_XOR2_exx_lev0_div_csaout_xor, :b]

  instance :DIVSQRT_XOR2_exx_lev1_div_csaout_xor, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev1_div_csaout_xor, :y] => :exx_lev1_divsqrt_csaout_xor
  port :exx_PR_sum_q_shifted => [:DIVSQRT_XOR2_exx_lev1_div_csaout_xor, :a]
  port :exx_PR_carry_q_shifted => [:DIVSQRT_XOR2_exx_lev1_div_csaout_xor, :b]

  instance :DIVSQRT_XOR2_exx_lev3_div_csaout_xor, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev3_div_csaout_xor, :y] => :exx_lev3_divsqrt_csaout_xor
  port :exx_PR_sum_q_shifted => [:DIVSQRT_XOR2_exx_lev3_div_csaout_xor, :a]
  port :exx_PR_carry_q_shifted => [:DIVSQRT_XOR2_exx_lev3_div_csaout_xor, :b]

  instance :DIVSQRT_XOR2_exx_lev1_div_csaout_sum, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev1_div_csaout_sum, :y] => :exx_lev1_div_csaout_sum
  port :exx_lev1_div_oper => [:DIVSQRT_XOR2_exx_lev1_div_csaout_sum, :a]
  port :exx_lev1_divsqrt_csaout_xor => [:DIVSQRT_XOR2_exx_lev1_div_csaout_sum, :b]

  instance :DIVSQRT_XOR2_exx_lev1_sqrt_csaout_sum, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev1_sqrt_csaout_sum, :y] => :exx_lev1_sqrt_csaout_sum
  port :exx_lev1_sqrt_oper => [:DIVSQRT_XOR2_exx_lev1_sqrt_csaout_sum, :a]
  port :exx_lev1_divsqrt_csaout_xor => [:DIVSQRT_XOR2_exx_lev1_sqrt_csaout_sum, :b]

  instance :lev1_div_add4, FuDivsqrtAdd4
  port :lev1_div_add4_x => [:lev1_div_add4, :x]
  port :lev1_div_add4_y => [:lev1_div_add4, :y]
  port [:lev1_div_add4, :s] => :exx_sum4_lev1_div

  instance :lev1_sqrt_add4, FuDivsqrtAdd4
  port :lev1_sqrt_add4_x => [:lev1_sqrt_add4, :x]
  port :lev1_sqrt_add4_y => [:lev1_sqrt_add4, :y]
  port [:lev1_sqrt_add4, :s] => :exx_sum4_lev1_sqrt

  instance :lev1_div_q_table, FuDivsqrtQTable
  port :exx_sum4_lev1_div => [:lev1_div_q_table, :x]
  port :exx_q_bit1_cin_div => [:lev1_div_q_table, :cin]
  port [:lev1_div_q_table, :q] => :exx_q_bit1_div

  instance :lev1_sqrt_q_table, FuDivsqrtQTable
  port :exx_sum4_lev1_sqrt => [:lev1_sqrt_q_table, :x]
  port :exx_q_bit1_cin_sqrt => [:lev1_sqrt_q_table, :cin]
  port [:lev1_sqrt_q_table, :q] => :exx_q_bit1_sqrt

  instance :lev1_div_nq_table, FuDivsqrtNqTable
  port :exx_sum4_lev1_div => [:lev1_div_nq_table, :x]
  port [:lev1_div_nq_table, :nq] => :exx_nq_bit1_div

  instance :lev1_sqrt_nq_table, FuDivsqrtNqTable
  port :exx_sum4_lev1_sqrt => [:lev1_sqrt_nq_table, :x]
  port [:lev1_sqrt_nq_table, :nq] => :exx_nq_bit1_sqrt

  instance :lev2_add4, FuDivsqrtAdd4
  port :lev2_add4_x => [:lev2_add4, :x]
  port :lev2_add4_y => [:lev2_add4, :y]
  port [:lev2_add4, :s] => :exx_sum4_lev2

  instance :lev2_div_q_table, FuDivsqrtQTable
  port :exx_sum4_lev2 => [:lev2_div_q_table, :x]
  port :exx_q_bit2_cin => [:lev2_div_q_table, :cin]
  port [:lev2_div_q_table, :q] => :exx_q_bit2

  instance :lev2_nq_table, FuDivsqrtNqTable
  port :exx_sum4_lev2 => [:lev2_nq_table, :x]
  port [:lev2_nq_table, :nq] => :exx_nq_bit2

  instance :DIVSQRT_XOR2_exx_lev3_div_csaout_sum, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev3_div_csaout_sum, :y] => :exx_lev3_div_csaout_sum
  port :exx_lev3_div_oper => [:DIVSQRT_XOR2_exx_lev3_div_csaout_sum, :a]
  port :exx_lev3_divsqrt_csaout_xor => [:DIVSQRT_XOR2_exx_lev3_div_csaout_sum, :b]

  instance :DIVSQRT_XOR2_exx_lev3_sqrt_csaout_sum, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev3_sqrt_csaout_sum, :y] => :exx_lev3_sqrt_csaout_sum
  port :exx_lev3_sqrt_oper => [:DIVSQRT_XOR2_exx_lev3_sqrt_csaout_sum, :a]
  port :exx_lev3_divsqrt_csaout_xor => [:DIVSQRT_XOR2_exx_lev3_sqrt_csaout_sum, :b]

  instance :lev3_div_add4, FuDivsqrtAdd4
  port :lev3_div_add4_x => [:lev3_div_add4, :x]
  port :lev3_div_add4_y => [:lev3_div_add4, :y]
  port [:lev3_div_add4, :s] => :exx_sum4_lev3_div

  instance :lev3_sqrt_add4, FuDivsqrtAdd4
  port :lev3_sqrt_add4_x => [:lev3_sqrt_add4, :x]
  port :lev3_sqrt_add4_y => [:lev3_sqrt_add4, :y]
  port [:lev3_sqrt_add4, :s] => :exx_sum4_lev3_sqrt

  instance :lev3_div_q_table, FuDivsqrtQTable
  port :exx_sum4_lev3_div => [:lev3_div_q_table, :x]
  port :exx_q_bit3_cin_div => [:lev3_div_q_table, :cin]
  port [:lev3_div_q_table, :q] => :exx_q_bit3_div

  instance :lev3_sqrt_q_table, FuDivsqrtQTable
  port :exx_sum4_lev3_sqrt => [:lev3_sqrt_q_table, :x]
  port :exx_q_bit3_cin_sqrt => [:lev3_sqrt_q_table, :cin]
  port [:lev3_sqrt_q_table, :q] => :exx_q_bit3_sqrt

  instance :lev3_div_nq_table, FuDivsqrtNqTable
  port :exx_sum4_lev3_div => [:lev3_div_nq_table, :x]
  port [:lev3_div_nq_table, :nq] => :exx_nq_bit3_div

  instance :lev3_sqrt_nq_table, FuDivsqrtNqTable
  port :exx_sum4_lev3_sqrt => [:lev3_sqrt_nq_table, :x]
  port [:lev3_sqrt_nq_table, :nq] => :exx_nq_bit3_sqrt

  instance :DIVSQRT_XOR2_exx_lev22_csaout_sum_xor, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev22_csaout_sum_xor, :y] => :exx_lev22_csaout_sum_xor
  port :exx_lev0_csaout_sum => [:DIVSQRT_XOR2_exx_lev22_csaout_sum_xor, :a]
  port :exx_lev0_csaout_carry => [:DIVSQRT_XOR2_exx_lev22_csaout_sum_xor, :b]

  instance :DIVSQRT_XOR2_exx_lev22_csaout_sum_div, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev22_csaout_sum_div, :y] => :exx_lev22_csaout_sum_div
  port :DIVSQRT_XOR2_exx_lev22_csaout_sum_div_a => [:DIVSQRT_XOR2_exx_lev22_csaout_sum_div, :a]
  port :exx_lev22_csaout_sum_xor => [:DIVSQRT_XOR2_exx_lev22_csaout_sum_div, :b]

  instance :DIVSQRT_XOR2_exx_lev22_csaout_sum_sqrt, TriXor2429
  port [:DIVSQRT_XOR2_exx_lev22_csaout_sum_sqrt, :y] => :exx_lev22_csaout_sum_sqrt
  port :DIVSQRT_XOR2_exx_lev22_csaout_sum_sqrt_a => [:DIVSQRT_XOR2_exx_lev22_csaout_sum_sqrt, :a]
  port :exx_lev22_csaout_sum_xor => [:DIVSQRT_XOR2_exx_lev22_csaout_sum_sqrt, :b]

  instance :ex4_div_done_lat, TriRlmregP125
  port :vdd => [:ex4_div_done_lat, :vd]
  port :gnd => [:ex4_div_done_lat, :gd]
  port :clk => [:ex4_div_done_lat, :clk]
  port :rst => [:ex4_div_done_lat, :rst]
  port :ex4_div_done_lat_act => [:ex4_div_done_lat, :act]
  port :force_t => [:ex4_div_done_lat, :force_t]
  port :thold_0_b => [:ex4_div_done_lat, :thold_b]
  port :ex4_div_done_lat_d_mode => [:ex4_div_done_lat, :d_mode]
  port :sg_0 => [:ex4_div_done_lat, :sg]
  port :delay_lclkr => [:ex4_div_done_lat, :delay_lclkr]
  port :mpw1_b => [:ex4_div_done_lat, :mpw1_b]
  port :mpw2_b => [:ex4_div_done_lat, :mpw2_b]
  port :ex5_div_done_lat_scin => [:ex4_div_done_lat, :scin]
  port :ex4_div_done_lat_din => [:ex4_div_done_lat, :din]
  port [:ex4_div_done_lat, :scout] => :ex5_div_done_lat_scout
  port [:ex4_div_done_lat, :dout] => :ex4_div_done_lat_dout

  instance :exx_div_denorm_lat, TriRlmregP251
  port :vdd => [:exx_div_denorm_lat, :vd]
  port :gnd => [:exx_div_denorm_lat, :gd]
  port :clk => [:exx_div_denorm_lat, :clk]
  port :rst => [:exx_div_denorm_lat, :rst]
  port :exx_div_denorm_lat_act => [:exx_div_denorm_lat, :act]
  port :force_t => [:exx_div_denorm_lat, :force_t]
  port :thold_0_b => [:exx_div_denorm_lat, :thold_b]
  port :exx_div_denorm_lat_d_mode => [:exx_div_denorm_lat, :d_mode]
  port :sg_0 => [:exx_div_denorm_lat, :sg]
  port :delay_lclkr => [:exx_div_denorm_lat, :delay_lclkr]
  port :mpw1_b => [:exx_div_denorm_lat, :mpw1_b]
  port :mpw2_b => [:exx_div_denorm_lat, :mpw2_b]
  port :exx_div_denorm_lat_scin => [:exx_div_denorm_lat, :scin]
  port :exx_div_denorm_lat_din => [:exx_div_denorm_lat, :din]
  port [:exx_div_denorm_lat, :scout] => :exx_div_denorm_lat_scout
  port [:exx_div_denorm_lat, :dout] => :exx_div_denorm_lat_dout

  instance :ex5_div_result_lat, TriRlmregP430
  port :vdd => [:ex5_div_result_lat, :vd]
  port :gnd => [:ex5_div_result_lat, :gd]
  port :clk => [:ex5_div_result_lat, :clk]
  port :rst => [:ex5_div_result_lat, :rst]
  port :exx_running_act_q => [:ex5_div_result_lat, :act]
  port :force_t => [:ex5_div_result_lat, :force_t]
  port :thold_0_b => [:ex5_div_result_lat, :thold_b]
  port :ex5_div_result_lat_d_mode => [:ex5_div_result_lat, :d_mode]
  port :sg_0 => [:ex5_div_result_lat, :sg]
  port :delay_lclkr => [:ex5_div_result_lat, :delay_lclkr]
  port :mpw1_b => [:ex5_div_result_lat, :mpw1_b]
  port :mpw2_b => [:ex5_div_result_lat, :mpw2_b]
  port :ex5_div_result_lat_scin => [:ex5_div_result_lat, :scin]
  port :ex5_div_result_lat_din => [:ex5_div_result_lat, :din]
  port [:ex5_div_result_lat, :scout] => :ex5_div_result_lat_scout
  port [:ex5_div_result_lat, :dout] => :ex5_div_result_lat_dout

  instance :ex5_special_case_lat, TriRlmregP431
  port :vdd => [:ex5_special_case_lat, :vd]
  port :gnd => [:ex5_special_case_lat, :gd]
  port :clk => [:ex5_special_case_lat, :clk]
  port :rst => [:ex5_special_case_lat, :rst]
  port :exx_running_act_q => [:ex5_special_case_lat, :act]
  port :force_t => [:ex5_special_case_lat, :force_t]
  port :thold_0_b => [:ex5_special_case_lat, :thold_b]
  port :ex5_special_case_lat_d_mode => [:ex5_special_case_lat, :d_mode]
  port :sg_0 => [:ex5_special_case_lat, :sg]
  port :delay_lclkr => [:ex5_special_case_lat, :delay_lclkr]
  port :mpw1_b => [:ex5_special_case_lat, :mpw1_b]
  port :mpw2_b => [:ex5_special_case_lat, :mpw2_b]
  port :ex5_special_case_lat_scin => [:ex5_special_case_lat, :scin]
  port :ex5_special_case_lat_din => [:ex5_special_case_lat, :din]
  port [:ex5_special_case_lat, :scout] => :ex5_special_case_lat_scout
  port [:ex5_special_case_lat, :dout] => :ex5_special_case_lat_dout

  instance :ex6_div_result_lat, TriRlmregP432
  port :vdd => [:ex6_div_result_lat, :vd]
  port :gnd => [:ex6_div_result_lat, :gd]
  port :clk => [:ex6_div_result_lat, :clk]
  port :rst => [:ex6_div_result_lat, :rst]
  port :ex6_div_result_lat_act => [:ex6_div_result_lat, :act]
  port :force_t => [:ex6_div_result_lat, :force_t]
  port :thold_0_b => [:ex6_div_result_lat, :thold_b]
  port :ex6_div_result_lat_d_mode => [:ex6_div_result_lat, :d_mode]
  port :sg_0 => [:ex6_div_result_lat, :sg]
  port :delay_lclkr => [:ex6_div_result_lat, :delay_lclkr]
  port :mpw1_b => [:ex6_div_result_lat, :mpw1_b]
  port :mpw2_b => [:ex6_div_result_lat, :mpw2_b]
  port :ex6_div_result_lat_scin => [:ex6_div_result_lat, :scin]
  port :ex6_div_result_lat_din => [:ex6_div_result_lat, :din]
  port [:ex6_div_result_lat, :scout] => :ex6_div_result_lat_scout
  port [:ex6_div_result_lat, :dout] => :ex6_div_result_lat_dout

  instance :f_dsq_debug_lat, TriRlmregP259
  port :vdd => [:f_dsq_debug_lat, :vd]
  port :gnd => [:f_dsq_debug_lat, :gd]
  port :clk => [:f_dsq_debug_lat, :clk]
  port :rst => [:f_dsq_debug_lat, :rst]
  port :f_dsq_debug_lat_act => [:f_dsq_debug_lat, :act]
  port :force_t => [:f_dsq_debug_lat, :force_t]
  port :thold_0_b => [:f_dsq_debug_lat, :thold_b]
  port :f_dsq_debug_lat_d_mode => [:f_dsq_debug_lat, :d_mode]
  port :sg_0 => [:f_dsq_debug_lat, :sg]
  port :delay_lclkr => [:f_dsq_debug_lat, :delay_lclkr]
  port :mpw1_b => [:f_dsq_debug_lat, :mpw1_b]
  port :mpw2_b => [:f_dsq_debug_lat, :mpw2_b]
  port :f_dsq_debug_lat_scin => [:f_dsq_debug_lat, :scin]
  port :f_dsq_debug_din => [:f_dsq_debug_lat, :din]
  port [:f_dsq_debug_lat, :scout] => :f_dsq_debug_lat_scout
  port [:f_dsq_debug_lat, :dout] => :f_dsq_debug_q

  behavior do
    ex0_act <= (~ex0_act_b)
    n_flush_d <= ((f_dcd_flush[1] & exx_instr_tid_q[3]) | (f_dcd_flush[0] & exx_instr_tid_q[2]))
    exx_running_act_d <= ((ex0_anydivsqrt | exx_running_act_q) & (~(ex4_divsqrt_done | n_flush)))
    zeros <= lit(0, width: 57)
    ones <= lit(0xfffffff, width: 28)
    ex0_div <= f_dcd_ex0_div
    ex0_divs <= f_dcd_ex0_divs
    ex0_sqrt <= f_dcd_ex0_sqrt
    ex0_sqrts <= f_dcd_ex0_sqrts
    ex0_record_v <= f_dcd_ex0_record_v
    ex0_anydivsqrt <= (((ex0_div | ex0_sqrt) | ex0_divs) | ex0_sqrts)
    _ex0_op_cyc_count_din_1 = (((lit(30, width: 8) & ex0_div.replicate(8)) | (lit(16, width: 8) & ex0_divs.replicate(8))) | (lit(29, width: 8) & ex0_sqrt.replicate(8)))
    ex0_op_cyc_count_din <= (_ex0_op_cyc_count_din_1 | (lit(15, width: 8) & ex0_sqrts.replicate(8)))
    ex1_instr_v <= reduce_or(f_dcd_ex1_instr_tid)
    ex1_div <= (ex1_div_dout & ex1_instr_v)
    ex1_divs <= (ex1_divs_dout & ex1_instr_v)
    ex1_sqrt <= (ex1_sqrt_dout & ex1_instr_v)
    ex1_sqrts <= (ex1_sqrts_dout & ex1_instr_v)
    ex1_anydivsqrt <= (((ex1_div | ex1_sqrt) | ex1_divs) | ex1_sqrts)
    ex2_div_or_divs <= (ex2_div | ex2_divs)
    ex2_sqrt_or_sqrts <= (ex2_sqrt | ex2_sqrts)
    ex2_sp <= (ex2_divs | ex2_sqrts)
    ex1_itag_din <= ((f_dcd_ex1_itag & ex1_anydivsqrt.replicate(7)) | (exx_itag_q & (~ex1_anydivsqrt).replicate(7)))
    ex1_fpscr_addr_din <= ((f_dcd_ex1_fpscr_addr & ex1_anydivsqrt.replicate(6)) | (exx_fpscr_addr_q & (~ex1_anydivsqrt).replicate(6)))
    _exx_fpscr_din_2 = (cat(f_scr_ex6_fpscr_ee_thr0, f_scr_ex6_fpscr_rm_thr0) & (ex6_anydivsqrt & exx_instr_tid_q[3]).replicate(7))
    _exx_fpscr_din_3 = (cat(f_scr_ex6_fpscr_ee_thr1, f_scr_ex6_fpscr_rm_thr1) & (ex6_anydivsqrt & exx_instr_tid_q[2]).replicate(7))
    exx_fpscr_din <= ((_exx_fpscr_din_2 | _exx_fpscr_din_3) | (exx_fpscr_q & (~ex6_anydivsqrt).replicate(7)))
    ex1_instr_frt_din <= ((f_dcd_ex1_instr_frt & ex1_anydivsqrt.replicate(6)) | (exx_instr_frt_q & (~ex1_anydivsqrt).replicate(6)))
    tid_init <= (ex1_anydivsqrt.replicate(2) & (~f_dcd_flush))
    tid_hold <= (((~ex1_anydivsqrt) & (~ex6_divsqrt_done)).replicate(2) & (~f_dcd_flush))
    tid_clear <= (((~ex1_anydivsqrt).replicate(2) & ex6_divsqrt_done.replicate(2)) | f_dcd_flush)
    ex1_cr_bf_din <= ((f_dcd_ex1_divsqrt_cr_bf & ex1_anydivsqrt.replicate(5)) | (exx_cr_bf_q & (~ex1_anydivsqrt).replicate(5)))
    f_fmt_ex2_a_expo_div <= (~f_fmt_ex2_a_expo_div_b)
    f_fmt_ex2_b_expo_div <= (~f_fmt_ex2_b_expo_div_b)
    exx_a_sign_d <= ((f_fmt_ex2_a_sign_div & ex2_anydivsqrt) | (exx_a_sign_q & (~ex2_anydivsqrt)))
    exx_a_biased_13exp_d <= ((f_fmt_ex2_a_expo_div & ex2_anydivsqrt.replicate(13)) | (exx_a_biased_13exp_q & (~ex2_anydivsqrt).replicate(13)))
    exx_a_fract_d <= ((f_fmt_ex2_a_frac_div & ex2_anydivsqrt.replicate(52)) | (exx_a_fract_q & (~ex2_anydivsqrt).replicate(52)))
    ex2_a_zero <= f_fmt_ex2_a_zero
    ex2_a_SPunderflow_zero <= ((f_fmt_ex2_a_zero_dsq & ex2_sp) & (~f_fmt_ex2_a_zero))
    ex2_a_expo_max <= f_fmt_ex2_a_expo_max
    ex2_a_SPoverflow_expo_max <= ((f_fmt_ex2_a_expo_max_dsq & ex2_sp) & (~ex2_a_expo_max))
    ex2_a_frac_zero <= f_fmt_ex2_a_frac_zero
    exx_a_zero_d <= ((ex2_a_zero & ex2_anydivsqrt) | (exx_a_zero_q & (~ex2_anydivsqrt)))
    exx_a_SPunderflow_zero_d <= ((ex2_a_SPunderflow_zero & ex2_anydivsqrt) | (exx_a_SPunderflow_zero_q & (~ex2_anydivsqrt)))
    exx_a_expo_max_d <= ((ex2_a_expo_max & ex2_anydivsqrt) | (exx_a_expo_max_q & (~ex2_anydivsqrt)))
    exx_a_SPoverflow_expo_max_d <= ((ex2_a_SPoverflow_expo_max & ex2_anydivsqrt) | (exx_a_SPoverflow_expo_max_q & (~ex2_anydivsqrt)))
    exx_a_frac_zero_d <= ((ex2_a_frac_zero & ex2_anydivsqrt) | (exx_a_frac_zero_q & (~ex2_anydivsqrt)))
    self.VE <= exx_fpscr_q[6]
    self.OE <= exx_fpscr_q[5]
    self.UE <= exx_fpscr_q[4]
    self.ZE <= exx_fpscr_q[3]
    self.XE <= exx_fpscr_q[2]
    ex2_a_fract <= f_fmt_ex2_a_frac_div
    exx_b_sign_d <= ((f_fmt_ex2_b_sign_div & ex2_anydivsqrt) | (exx_b_sign_q & (~ex2_anydivsqrt)))
    exx_b_biased_13exp_d <= ((f_fmt_ex2_b_expo_div & ex2_anydivsqrt.replicate(13)) | (exx_b_biased_13exp_q & (~ex2_anydivsqrt).replicate(13)))
    exx_b_fract_d <= ((f_fmt_ex2_b_frac_div & ex2_anydivsqrt.replicate(52)) | (exx_b_fract_q & (~ex2_anydivsqrt).replicate(52)))
    ex2_b_zero <= f_fmt_ex2_b_zero
    ex2_b_SPunderflow_zero <= ((f_fmt_ex2_b_zero_dsq & ex2_sp) & (~f_fmt_ex2_b_zero))
    ex2_b_expo_max <= f_fmt_ex2_b_expo_max
    ex2_b_SPoverflow_expo_max <= ((f_fmt_ex2_b_expo_max_dsq & ex2_sp) & (~ex2_b_expo_max))
    ex2_b_frac_zero <= f_fmt_ex2_b_frac_zero
    exx_b_zero_d <= ((ex2_b_zero & ex2_anydivsqrt) | (exx_b_zero_q & (~ex2_anydivsqrt)))
    exx_b_SPunderflow_zero_d <= ((ex2_b_SPunderflow_zero & ex2_anydivsqrt) | (exx_b_SPunderflow_zero_q & (~ex2_anydivsqrt)))
    exx_b_expo_max_d <= ((ex2_b_expo_max & ex2_anydivsqrt) | (exx_b_expo_max_q & (~ex2_anydivsqrt)))
    exx_b_SPoverflow_expo_max_d <= ((ex2_b_SPoverflow_expo_max & ex2_anydivsqrt) | (exx_b_SPoverflow_expo_max_q & (~ex2_anydivsqrt)))
    exx_b_frac_zero_d <= ((ex2_b_frac_zero & ex2_anydivsqrt) | (exx_b_frac_zero_q & (~ex2_anydivsqrt)))
    ex2_b_fract <= f_fmt_ex2_b_frac_div
    exx_b_ubexp <= (exx_b_biased_13exp_q + lit(0x1c01, width: 13)).resize(13)
    ex2_divsqrt_hole_v_b <= (~f_dcd_ex2_divsqrt_hole_v)
    ex1_cycles_init <= ((((ex1_div | ex1_divs) | ex1_sqrt) | ex1_sqrts) & (~n_flush))
    ex1_cycles_hold <= (((ex2_divsqrt_zero | (ex2_divsqrt_done & ex2_divsqrt_hole_v_b)) & (~ex1_cycles_init)) & (~n_flush))
    ex1_cycles_decr <= (((exx_divsqrt_running_q & (~ex1_cycles_hold)) & (~ex1_cycles_init)) & (~n_flush))
    ex1_cycles_clear <= n_flush
    _ex1_cycles_d_4 = ((ex1_op_cyc_count & ex1_cycles_init.replicate(8)) | (ex2_cycles_q & ex1_cycles_hold.replicate(8)))
    ex1_cycles_d <= ((_ex1_cycles_d_4 | (lit(0, width: 8) & ex1_cycles_clear.replicate(8))) | ((ex2_cycles_q - lit(1, width: 8)) & ex1_cycles_decr.replicate(8)))
    ex2_divsqrt_zero <= (ex2_cycles_q == lit(0, width: 8))
    ex1_divsqrt_done <= (ex2_cycles_q == lit(2, width: 8))
    ex2_divsqrt_done <= (ex2_cycles_q == lit(1, width: 8))
    ex2_divsqrt_done_din <= ((ex2_divsqrt_done & (~ex2_divsqrt_hole_v_b)) & (~n_flush))
    ex2_waiting_for_hole <= (((ex2_divsqrt_done & ex2_divsqrt_hole_v_b) & (~ex1_cycles_init)) & (~n_flush))
    ex2_hangcounter_incr <= (ex2_waiting_for_hole & (~ex3_hangcounter_trigger))
    ex2_hangcounter_clear <= ((((ex2_divsqrt_done & (~ex2_divsqrt_hole_v_b)) | ex1_cycles_init) | ex3_hangcounter_trigger) | n_flush)
    ex3_hangcounter_trigger <= (ex3_hangcounter_q == lit(32, width: 8))
    f_dsq_ex3_hangcounter_trigger <= ex3_hangcounter_trigger
    ex2_hangcounter_din <= ((lit(0, width: 8) & ex2_hangcounter_clear.replicate(8)) | ((ex3_hangcounter_q + lit(1, width: 8)).resize(8) & ex2_hangcounter_incr.replicate(8)))
    ex1_divsqrt_running_d <= (((((ex1_div | ex1_divs) | ex1_sqrt) | ex1_sqrts) | exx_divsqrt_running_q) & (~(ex2_divsqrt_done_din | n_flush)))
    exx_single_precision_d <= (((ex1_divs | ex1_sqrts) | (exx_single_precision_q & (~ex1_anydivsqrt))) & (~n_flush))
    exx_record_v_din <= (((ex1_record_v & ex1_anydivsqrt) | (exx_record_v_q & (~ex1_anydivsqrt))) & (~n_flush))
    ex4_sp <= exx_single_precision_q
    ex4_dp <= (~exx_single_precision_q)
    exx_sp <= exx_single_precision_q
    exx_dp <= (~exx_single_precision_q)
    exx_sqrt_d <= (((ex1_sqrt | ex1_sqrts) | (exx_sqrt_q[3] & (~ex1_anydivsqrt))) & (~n_flush))
    exx_div_d <= (((ex1_div | ex1_divs) | (exx_div_q[3] & (~ex1_anydivsqrt))) & (~n_flush))
    exx_denom_d <= ((exx_denom_q & (exx_divsqrt_running_q & (~ex2_anydivsqrt)).replicate(56)) | (cat(lit(1, width: 1), ex2_b_fract, lit(0, width: 3)) & ex2_anydivsqrt.replicate(56)))
    exx_PR_sum_shift <= exx_PR_sum_final
    ex2_PR_sum_sel0 <= ex2_div_or_divs
    ex2_PR_sum_sel1 <= (ex2_sqrt_or_sqrts & (~f_fmt_ex2_b_expo_div_b[0]))
    ex2_PR_sum_sel2 <= (ex2_sqrt_or_sqrts & f_fmt_ex2_b_expo_div_b[0])
    ex2_PR_sum_sel3 <= ((~ex2_anydivsqrt) & (~(ex2_divsqrt_done & ex2_divsqrt_hole_v_b)))
    ex2_PR_sum_sel4 <= (ex2_divsqrt_done & ex2_divsqrt_hole_v_b)
    ex2_PR_sum_sel_late <= ex2_PR_sum_sel3
    ex2_PR_sum_sel_early <= (((ex2_PR_sum_sel0 | ex2_PR_sum_sel1) | ex2_PR_sum_sel2) | ex2_PR_sum_sel4)
    _exx_pr_sum_d_early_5 = ((cat(lit(1, width: 4), ex2_a_fract, lit(0, width: 1)) & ex2_PR_sum_sel0.replicate(57)) | (cat(lit(1, width: 4), ex2_b_fract, lit(0, width: 1)) & ex2_PR_sum_sel1.replicate(57)))
    _exx_pr_sum_d_early_6 = (_exx_pr_sum_d_early_5 | (cat(lit(1, width: 3), ex2_b_fract, lit(0, width: 2)) & ex2_PR_sum_sel2.replicate(57)))
    exx_PR_sum_d_early <= (_exx_pr_sum_d_early_6 | (exx_PR_sum_q & ex2_PR_sum_sel4.replicate(57)))
    exx_PR_sum_d_late <= exx_PR_sum_shift
    exx_PR_sum_d <= ((exx_PR_sum_d_late & ex2_PR_sum_sel_late.replicate(57)) | (exx_PR_sum_d_early & ex2_PR_sum_sel_early.replicate(57)))
    exx_PR_carry_shift <= exx_PR_carry_final
    ex2_PR_carry_sel0 <= ex2_anydivsqrt
    ex2_PR_carry_sel1 <= ((~ex2_anydivsqrt) & (~(ex2_divsqrt_done & ex2_divsqrt_hole_v_b)))
    ex2_PR_carry_sel2 <= (ex2_divsqrt_done & ex2_divsqrt_hole_v_b)
    _exx_pr_carry_d_7 = ((lit(0, width: 57) & ex2_PR_carry_sel0.replicate(57)) | (exx_PR_carry_shift & ex2_PR_carry_sel1.replicate(57)))
    exx_PR_carry_d <= (_exx_pr_carry_d_7 | (exx_PR_carry_q & ex2_PR_carry_sel2.replicate(57)))
    exx_q_bit0_cin <= (exx_PR_sum_q[51] | exx_PR_carry_q[51])
    exx_q_bit0_b <= (~exx_q_bit0_prebuf)
    exx_nq_bit0_b <= (~exx_nq_bit0_prebuf)
    exx_q_bit0 <= (~exx_q_bit0_b)
    exx_nq_bit0 <= (~exx_nq_bit0_b)
    exx_Qin_lev0_sel0 <= (exx_q_bit0 | (~exx_nq_bit0))
    exx_Qin_lev0_sel1 <= exx_nq_bit0
    exx_Qin_lev0 <= ((cat(exx_Q_q[55..0], exx_q_bit0) & exx_Qin_lev0_sel0.replicate(57)) | (cat(exx_QM_q[55..0], lit(1, width: 1)) & exx_Qin_lev0_sel1.replicate(57)))
    exx_QMin_lev0_sel0 <= exx_q_bit0
    exx_QMin_lev0_sel1 <= exx_nq_bit0
    exx_QMin_lev0_sel2 <= (~(exx_nq_bit0 | exx_q_bit0))
    _exx_qmin_lev0_8 = ((cat(exx_Q_q[55..0], lit(0, width: 1)) & exx_QMin_lev0_sel0.replicate(57)) | (cat(exx_QM_q[55..0], lit(0, width: 1)) & exx_QMin_lev0_sel1.replicate(57)))
    exx_QMin_lev0 <= (_exx_qmin_lev0_8 | (cat(exx_QM_q[55..0], lit(1, width: 1)) & exx_QMin_lev0_sel2.replicate(57)))
    exx_sqrtlev0_Q <= exx_bQ_q_t[56..1]
    exx_sqrtlev0_MQ <= exx_bQM_q_t[56..1]
    exx_PR_sum_q_shifted <= cat(exx_PR_sum_q[55..0], lit(0, width: 1))
    exx_PR_carry_q_shifted <= cat(exx_PR_carry_q[55..0], lit(0, width: 1))
    exx_lev0_selneg <= (exx_q_bit0 & (~exx_nq_bit0))
    exx_lev0_selD_b <= (~(exx_nq_bit0 & exx_div_q[3]))
    exx_lev0_selnD_b <= (~(exx_q_bit0 & exx_div_q[3]))
    exx_lev0_selD <= (~exx_lev0_selD_b)
    exx_lev0_selnD <= (~exx_lev0_selnD_b)
    exx_lev0_selQ_b <= (~(exx_q_bit0 & exx_sqrt_q[3]))
    exx_lev0_selMQ_b <= (~(exx_nq_bit0 & exx_sqrt_q[3]))
    exx_lev0_selQ <= (~exx_lev0_selQ_b)
    exx_lev0_selMQ <= (~exx_lev0_selMQ_b)
    exx_denomQ_lev0_nD_b <= (~((~exx_denom_q) & exx_lev0_selnD.replicate(56)))
    exx_denomQ_lev0_D_b <= (~(exx_denom_q & exx_lev0_selD.replicate(56)))
    exx_denomQ_lev0_Q_b <= (~((~exx_sqrtlev0_Q) & exx_lev0_selQ.replicate(56)))
    exx_denomQ_lev0_MQ_b <= (~(exx_sqrtlev0_MQ & exx_lev0_selMQ.replicate(56)))
    exx_denomQ_lev0 <= (~(((exx_denomQ_lev0_nD_b & exx_denomQ_lev0_D_b) & exx_denomQ_lev0_Q_b) & exx_denomQ_lev0_MQ_b))
    _exx_lev0_csaout_carryout_9 = ((cat(exx_lev0_selneg, exx_denomQ_lev0) & exx_PR_sum_q_shifted) | (cat(exx_lev0_selneg, exx_denomQ_lev0) & exx_PR_carry_q_shifted))
    exx_lev0_csaout_carryout <= (_exx_lev0_csaout_carryout_9 | (exx_PR_sum_q_shifted & exx_PR_carry_q_shifted))
    exx_lev0_csaoutsh_carry <= cat(exx_lev0_csaout_carryout[55..0], exx_lev0_selneg)
    exx_lev1_div_oper <= cat(lit(1, width: 1), (~exx_denom_q))
    exx_lev1_sqrt_oper <= cat(lit(1, width: 1), (~exx_sqrtlev0_Q))
    exx_lev1_div_csaout_carryout <= (((exx_lev1_div_oper & exx_PR_sum_q_shifted) | (exx_lev1_div_oper & exx_PR_carry_q_shifted)) | (exx_PR_sum_q_shifted & exx_PR_carry_q_shifted))
    exx_lev1_sqrt_csaout_carryout <= (((exx_lev1_sqrt_oper & exx_PR_sum_q_shifted) | (exx_lev1_sqrt_oper & exx_PR_carry_q_shifted)) | (exx_PR_sum_q_shifted & exx_PR_carry_q_shifted))
    exx_lev1_div_csaout_carry <= cat(exx_lev1_div_csaout_carryout[55..0], lit(1, width: 1))
    exx_lev1_sqrt_csaout_carry <= cat(exx_lev1_sqrt_csaout_carryout[55..0], lit(1, width: 1))
    exx_q_bit1_cin_div <= (exx_lev1_div_csaout_sum[51] | exx_lev1_div_csaout_carryout[50])
    exx_q_bit1_cin_sqrt <= (exx_lev1_sqrt_csaout_sum[51] | exx_lev1_sqrt_csaout_carryout[50])
    exx_notqornq_bit1_sqrt <= (((exx_sum4_lev1_sqrt == lit(0, width: 4)) & (~exx_q_bit1_cin_sqrt)) | (exx_sum4_lev1_sqrt == lit(15, width: 4)))
    exx_notqornq_bit1_div <= (((exx_sum4_lev1_div == lit(0, width: 4)) & (~exx_q_bit1_cin_div)) | (exx_sum4_lev1_div == lit(15, width: 4)))
    exx_q_bit1 <= ((exx_q_bit1_div & exx_div_q[2]) | (exx_q_bit1_sqrt & exx_sqrt_q[2]))
    exx_nq_bit1 <= ((exx_nq_bit1_div & exx_div_q[2]) | (exx_nq_bit1_sqrt & exx_sqrt_q[2]))
    exx_lev2_csaout_sum <= (exx_PR_sum_q_shifted ^ exx_PR_carry_q_shifted)
    exx_lev2_csaout_carryout <= (exx_PR_sum_q_shifted & exx_PR_carry_q_shifted)
    exx_lev2_csaout_carry <= cat(exx_lev2_csaout_carryout[55..0], lit(0, width: 1))
    exx_q_bit2_cin <= (exx_lev2_csaout_sum[51] | exx_lev2_csaout_carryout[50])
    exx_notqornq_bit2 <= (((exx_sum4_lev2 == lit(0, width: 4)) & (~exx_q_bit2_cin)) | (exx_sum4_lev2 == lit(15, width: 4)))
    exx_lev3_div_oper <= cat(lit(0, width: 1), exx_denom_q)
    exx_lev3_sqrt_oper <= cat(lit(0, width: 1), exx_sqrtlev0_MQ)
    exx_lev3_div_csaout_carryout <= (((exx_lev3_div_oper & exx_PR_sum_q_shifted) | (exx_lev3_div_oper & exx_PR_carry_q_shifted)) | (exx_PR_sum_q_shifted & exx_PR_carry_q_shifted))
    exx_lev3_sqrt_csaout_carryout <= (((exx_lev3_sqrt_oper & exx_PR_sum_q_shifted) | (exx_lev3_sqrt_oper & exx_PR_carry_q_shifted)) | (exx_PR_sum_q_shifted & exx_PR_carry_q_shifted))
    exx_lev3_div_csaout_carry <= cat(exx_lev3_div_csaout_carryout[55..0], lit(0, width: 1))
    exx_lev3_sqrt_csaout_carry <= cat(exx_lev3_sqrt_csaout_carryout[55..0], lit(0, width: 1))
    exx_q_bit3_cin_div <= (exx_lev3_div_csaout_sum[51] | exx_lev3_div_csaout_carryout[50])
    exx_q_bit3_cin_sqrt <= (exx_lev3_sqrt_csaout_sum[51] | exx_lev3_sqrt_csaout_carryout[50])
    exx_notqornq_bit3_sqrt <= (((exx_sum4_lev3_sqrt == lit(0, width: 4)) & (~exx_q_bit3_cin_sqrt)) | (exx_sum4_lev3_sqrt == lit(15, width: 4)))
    exx_notqornq_bit3_div <= (((exx_sum4_lev3_div == lit(0, width: 4)) & (~exx_q_bit3_cin_div)) | (exx_sum4_lev3_div == lit(15, width: 4)))
    exx_q_bit3 <= ((exx_q_bit3_div & exx_div_q[1]) | (exx_q_bit3_sqrt & exx_sqrt_q[1]))
    exx_nq_bit3 <= ((exx_nq_bit3_div & exx_div_q[1]) | (exx_nq_bit3_sqrt & exx_sqrt_q[1]))
    exx_q_bit22_sel <= cat(exx_q_bit0, exx_nq_bit0)
    exx_q_bit22_sqrt <= case_expr(exx_q_bit22_sel, {
      2 => exx_q_bit1_sqrt,
      0 => exx_q_bit2,
      1 => exx_q_bit3_sqrt
    }, default: lit(0, width: 1), width: 1)
    exx_nq_bit22_sqrt <= case_expr(exx_q_bit22_sel, {
      2 => exx_nq_bit1_sqrt,
      0 => exx_nq_bit2,
      1 => exx_nq_bit3_sqrt
    }, default: lit(0, width: 1), width: 1)
    exx_notqornq_bit22_sqrt <= case_expr(exx_q_bit22_sel, {
      2 => exx_notqornq_bit1_sqrt,
      0 => exx_notqornq_bit2,
      1 => exx_notqornq_bit3_sqrt
    }, default: lit(0, width: 1), width: 1)
    exx_q_bit22_div <= case_expr(exx_q_bit22_sel, {
      2 => exx_q_bit1_div,
      0 => exx_q_bit2,
      1 => exx_q_bit3_div
    }, default: lit(0, width: 1), width: 1)
    exx_nq_bit22_div <= case_expr(exx_q_bit22_sel, {
      2 => exx_nq_bit1_div,
      0 => exx_nq_bit2,
      1 => exx_nq_bit3_div
    }, default: lit(0, width: 1), width: 1)
    exx_notqornq_bit22_div <= case_expr(exx_q_bit22_sel, {
      2 => exx_notqornq_bit1_div,
      0 => exx_notqornq_bit2,
      1 => exx_notqornq_bit3_div
    }, default: lit(0, width: 1), width: 1)
    exx_q_bit22 <= ((exx_q_bit22_div & exx_div_q[1]) | (exx_q_bit22_sqrt & exx_sqrt_q[1]))
    exx_nq_bit22 <= ((exx_nq_bit22_div & exx_div_q[1]) | (exx_nq_bit22_sqrt & exx_sqrt_q[1]))
    exx_bQin_lev0 <= ((exx_bQ_q[56..1] & exx_Qin_lev0_sel0.replicate(56)) | (exx_bQM_q[56..1] & exx_Qin_lev0_sel1.replicate(56)))
    exx_bQMin_lev0 <= ((exx_bQ_q[56..1] & exx_QMin_lev0_sel0.replicate(56)) | (exx_bQM_q[56..1] & (~exx_QMin_lev0_sel0).replicate(56)))
    exx_bQin_lev0_t <= (exx_bQin_lev0 | cat(exx_sqrt_Qbitmask_q[54..0], lit(0, width: 1)))
    exx_bQMin_lev0_t <= (exx_bQMin_lev0 | cat(exx_sqrt_QMbitmask_q[54..0], lit(0, width: 1)))
    _exx_sqrtlev22_q_10 = ((exx_sqrt_Qmaskvec & exx_sqrt_newbitmask_q) | (lit(0xffffffffffffff, width: 56) & exx_sqrt_Qbitmask_q))
    exx_sqrtlev22_Q <= (_exx_sqrtlev22_q_10 | (exx_bQin_lev0_t & (~(exx_sqrt_newbitmask_q | exx_sqrt_QMbitmask_q))))
    _exx_sqrtlev22_mq_11 = ((exx_sqrt_QMmaskvec & exx_sqrt_newbitmask_q) | (lit(0xffffffffffffff, width: 56) & exx_sqrt_QMbitmask_q))
    exx_sqrtlev22_MQ <= (_exx_sqrtlev22_mq_11 | (exx_bQMin_lev0_t & (~(exx_sqrt_newbitmask_q | exx_sqrt_QMbitmask_q))))
    exx_sqrt_Qmaskvec <= wQ.replicate(56)
    exx_sqrt_QMmaskvec <= wMQ.replicate(56)
    wQ <= exx_Qin_lev0[0]
    wMQ <= exx_QMin_lev0[0]
    exx_lev0_csaout_sum <= cat(exx_lev0_csaoutsh_sum[55..0], lit(0, width: 1))
    exx_lev0_csaout_carry <= cat(cat(exx_lev0_csaout_carryout[54..0], exx_lev0_selneg), lit(0, width: 1))
    exx_lev22_selneg <= exx_q_bit22
    exx_lev22_selD <= exx_nq_bit22_div
    exx_lev22_selnD <= exx_q_bit22_div
    exx_lev22_selQ <= exx_q_bit22_sqrt
    exx_lev22_selMQ <= exx_nq_bit22_sqrt
    exx_denomQ_lev22_div <= (((~exx_denom_q) & exx_lev22_selnD.replicate(56)) | (exx_denom_q & exx_lev22_selD.replicate(56)))
    exx_denomQ_lev22_sqrt <= (((~exx_sqrtlev22_Q) & exx_lev22_selQ.replicate(56)) | (exx_sqrtlev22_MQ & exx_lev22_selMQ.replicate(56)))
    _exx_lev22_csaout_carryout_div_12 = ((cat(exx_lev22_selneg, exx_denomQ_lev22_div) & exx_lev0_csaout_sum) | (cat(exx_lev22_selneg, exx_denomQ_lev22_div) & exx_lev0_csaout_carry))
    exx_lev22_csaout_carryout_div <= (_exx_lev22_csaout_carryout_div_12 | (exx_lev0_csaout_sum & exx_lev0_csaout_carry))
    _exx_lev22_csaout_carryout_sqrt_13 = ((cat(exx_lev22_selneg, exx_denomQ_lev22_sqrt) & exx_lev0_csaout_sum) | (cat(exx_lev22_selneg, exx_denomQ_lev22_sqrt) & exx_lev0_csaout_carry))
    exx_lev22_csaout_carryout_sqrt <= (_exx_lev22_csaout_carryout_sqrt_13 | (exx_lev0_csaout_sum & exx_lev0_csaout_carry))
    exx_lev22_csaout_carry_div <= cat(exx_lev22_csaout_carryout_div[55..0], exx_lev22_selneg)
    exx_lev22_csaout_carry_sqrt <= cat(exx_lev22_csaout_carryout_sqrt[55..0], exx_lev22_selneg)
    exx_PR_sum_final <= ((exx_lev22_csaout_sum_div & exx_div_q[3].replicate(57)) | (exx_lev22_csaout_sum_sqrt & exx_sqrt_q[3].replicate(57)))
    exx_PR_carry_final <= ((exx_lev22_csaout_carry_div & exx_div_q[3].replicate(57)) | (exx_lev22_csaout_carry_sqrt & exx_sqrt_q[3].replicate(57)))
    exx_Qin_lev1_sel0_div <= (~exx_nq_bit22_div)
    exx_Qin_lev1_sel1_div <= exx_nq_bit22_div
    exx_Qin_lev1_sel0_sqrt <= (~exx_nq_bit22_sqrt)
    exx_Qin_lev1_sel1_sqrt <= exx_nq_bit22_sqrt
    exx_Qin_lev1_div <= ((cat(exx_Qin_lev0[55..0], exx_q_bit22_div) & exx_Qin_lev1_sel0_div.replicate(57)) | (cat(exx_QMin_lev0[55..0], lit(1, width: 1)) & exx_Qin_lev1_sel1_div.replicate(57)))
    exx_Qin_lev1_sqrt <= ((cat(exx_Qin_lev0[55..0], exx_q_bit22_sqrt) & exx_Qin_lev1_sel0_sqrt.replicate(57)) | (cat(exx_QMin_lev0[55..0], lit(1, width: 1)) & exx_Qin_lev1_sel1_sqrt.replicate(57)))
    exx_QMin_lev1_sel0_div <= exx_q_bit22_div
    exx_QMin_lev1_sel1_div <= exx_nq_bit22_div
    exx_QMin_lev1_sel2_div <= exx_notqornq_bit22_div
    exx_QMin_lev1_sel0_sqrt <= exx_q_bit22_sqrt
    exx_QMin_lev1_sel1_sqrt <= exx_nq_bit22_sqrt
    exx_QMin_lev1_sel2_sqrt <= exx_notqornq_bit22_sqrt
    _exx_qmin_lev1_div_14 = ((cat(exx_Qin_lev0[55..0], lit(0, width: 1)) & exx_QMin_lev1_sel0_div.replicate(57)) | (cat(exx_QMin_lev0[55..0], lit(0, width: 1)) & exx_QMin_lev1_sel1_div.replicate(57)))
    exx_QMin_lev1_div <= (_exx_qmin_lev1_div_14 | (cat(exx_QMin_lev0[55..0], lit(1, width: 1)) & exx_QMin_lev1_sel2_div.replicate(57)))
    _exx_qmin_lev1_sqrt_15 = ((cat(exx_Qin_lev0[55..0], lit(0, width: 1)) & exx_QMin_lev1_sel0_sqrt.replicate(57)) | (cat(exx_QMin_lev0[55..0], lit(0, width: 1)) & exx_QMin_lev1_sel1_sqrt.replicate(57)))
    exx_QMin_lev1_sqrt <= (_exx_qmin_lev1_sqrt_15 | (cat(exx_QMin_lev0[55..0], lit(1, width: 1)) & exx_QMin_lev1_sel2_sqrt.replicate(57)))
    _exx_q_d_16 = ((((exx_div_q[3] & exx_divsqrt_running_q) & (~ex3_divsqrt_done)) & (~ex2_anydivsqrt)) & (~(ex2_divsqrt_done & ex2_divsqrt_hole_v_b)))
    _exx_q_d_17 = ((((exx_sqrt_q[3] & exx_divsqrt_running_q) & (~ex3_divsqrt_done)) & (~ex2_anydivsqrt)) & (~(ex2_divsqrt_done & ex2_divsqrt_hole_v_b)))
    _exx_q_d_18 = ((exx_Qin_lev1_div & _exx_q_d_16.replicate(57)) | (exx_Qin_lev1_sqrt & _exx_q_d_17.replicate(57)))
    _exx_q_d_19 = ((_exx_q_d_18 | (exx_Q_q & (ex2_divsqrt_done & ex2_divsqrt_hole_v_b).replicate(57))) | (exx_Q_q & (ex3_divsqrt_done & (~ex2_anydivsqrt)).replicate(57)))
    exx_Q_d <= (_exx_q_d_19 | (lit(0, width: 57) & ex2_anydivsqrt.replicate(57)))
    _exx_qm_d_20 = ((exx_QMin_lev1_div & _exx_q_d_16.replicate(57)) | (exx_QMin_lev1_sqrt & _exx_q_d_17.replicate(57)))
    _exx_qm_d_21 = ((_exx_qm_d_20 | (exx_QM_q & (ex2_divsqrt_done & ex2_divsqrt_hole_v_b).replicate(57))) | (exx_QM_q & (ex3_divsqrt_done & (~ex2_anydivsqrt)).replicate(57)))
    exx_QM_d <= (_exx_qm_d_21 | (lit(0x1ffffffffffffff, width: 57) & ex2_anydivsqrt.replicate(57)))
    exx_bQ_q_t <= (exx_bQ_q | cat(exx_sqrt_Qbitmask_q[54..0], lit(0, width: 2)))
    exx_bQM_q_t <= (exx_bQM_q | cat(exx_sqrt_QMbitmask_q[54..0], lit(0, width: 2)))
    exx_bQin_lev1_sqrt <= ((cat(exx_bQin_lev0, lit(0, width: 1)) & exx_Qin_lev1_sel0_sqrt.replicate(57)) | (cat(exx_bQMin_lev0, lit(0, width: 1)) & exx_Qin_lev1_sel1_sqrt.replicate(57)))
    _exx_bqmin_lev1_sqrt_22 = ((cat(exx_bQin_lev0, lit(0, width: 1)) & exx_QMin_lev1_sel0_sqrt.replicate(57)) | (cat(exx_bQMin_lev0, lit(0, width: 1)) & exx_QMin_lev1_sel1_sqrt.replicate(57)))
    exx_bQMin_lev1_sqrt <= (_exx_bqmin_lev1_sqrt_22 | (cat(exx_bQMin_lev0, lit(0, width: 1)) & exx_QMin_lev1_sel2_sqrt.replicate(57)))
    _exx_bq_d_23 = ((cat(exx_sqrt_newbitmask_q, lit(0, width: 1)) & exx_Qin_lev1_sqrt[1].replicate(57)) | (cat(lit(0, width: 1), exx_sqrt_newbitmask_q) & exx_Qin_lev1_sqrt[0].replicate(57)))
    exx_bQ_d <= (_exx_bq_d_23 | (exx_bQin_lev1_sqrt & (exx_divsqrt_running_q & (~ex2_anydivsqrt)).replicate(57)))
    _exx_bqm_d_24 = ((cat(exx_sqrt_newbitmask_q, lit(0, width: 1)) & exx_QMin_lev1_sqrt[1].replicate(57)) | (cat(lit(0, width: 1), exx_sqrt_newbitmask_q) & exx_QMin_lev1_sqrt[0].replicate(57)))
    exx_bQM_d <= (_exx_bqm_d_24 | (exx_bQMin_lev1_sqrt & (exx_divsqrt_running_q & (~ex2_anydivsqrt)).replicate(57)))
    _exx_sqrt_newbitmask_din_25 = (cat(lit(0, width: 2), exx_sqrt_newbitmask_q[55..2]) & (exx_divsqrt_running_q & (~ex2_anydivsqrt)).replicate(56))
    exx_sqrt_newbitmask_din <= (_exx_sqrt_newbitmask_din_25 | (cat(lit(1, width: 1), zeros[55..1]) & ex2_anydivsqrt.replicate(56)))
    _exx_sqrt_qbitmask_din_26 = (cat(lit(0, width: 2), exx_sqrt_Qbitmask_q[55..2]) & (exx_divsqrt_running_q & (~ex2_anydivsqrt)).replicate(56))
    exx_sqrt_Qbitmask_din <= (_exx_sqrt_qbitmask_din_26 | (cat(lit(1, width: 3), zeros[53..1]) & ex2_anydivsqrt.replicate(56)))
    _exx_sqrt_qmbitmask_din_27 = (cat(lit(0, width: 2), exx_sqrt_QMbitmask_q[55..2]) & (exx_divsqrt_running_q & (~ex2_anydivsqrt)).replicate(56))
    exx_sqrt_QMbitmask_din <= (_exx_sqrt_qmbitmask_din_27 | (cat(lit(3, width: 3), zeros[53..1]) & ex2_anydivsqrt.replicate(56)))
    exx_exp_adj <= ((lit(0x1fff, width: 13) & ex4_norm_shl1_d.replicate(13)) | (lit(0, width: 13) & (~ex4_norm_shl1_d).replicate(13)))
    exx_exp_addres_div_x0 <= (exx_a_biased_13exp_q - exy_b_ubexp)
    exy_exp_addres_div_x0_m1 <= (exy_exp_addres_div_x0 - lit(1, width: 13))
    exz_exp_addres_div_x0_adj <= ((exz_exp_addres_div_x0_m1 & ex4_norm_shl1_d.replicate(13)) | (exy_exp_addres_div_x0 & (~ex4_norm_shl1_d).replicate(13)))
    exx_exp_addres_sqrt_x0 <= (cat(exy_b_ubexp[12], exy_b_ubexp[12..1]) + lit(0x3ff, width: 13)).resize(13)
    exz_exp_addres_x0 <= ((exz_exp_addres_div_x0_adj & exx_div_q[3].replicate(13)) | (exy_exp_addres_sqrt_x0 & exx_sqrt_q[3].replicate(13)))
    exx_exp_addres_ux <= (((exx_a_biased_13exp_q - exy_b_ubexp) + exx_exp_adj).resize(13) + exx_exp_ux_adj).resize(13)
    exx_exp_addres_ox <= (((exx_a_biased_13exp_q - exy_b_ubexp) + exx_exp_adj).resize(13) + exx_exp_ox_adj).resize(13)
    exx_exp_adj_p1 <= ((lit(0, width: 13) & ex4_norm_shl1_d.replicate(13)) | (lit(1, width: 13) & (~ex4_norm_shl1_d).replicate(13)))
    exx_exp_addres_div_x0_p1 <= ((exx_a_biased_13exp_q - exy_b_ubexp) + exx_exp_adj_p1).resize(13)
    exx_exp_addres_sqrt_x0_p1 <= (cat(exy_b_ubexp[12], exy_b_ubexp[12..1]) + lit(0x400, width: 13)).resize(13)
    exx_exp_addres_x0_p1 <= ((exx_exp_addres_div_x0_p1 & exx_div_q[3].replicate(13)) | (exx_exp_addres_sqrt_x0_p1 & exx_sqrt_q[3].replicate(13)))
    exx_exp_addres_ux_p1 <= (((exx_a_biased_13exp_q - exy_b_ubexp) + exx_exp_adj_p1).resize(13) + exx_exp_ux_adj).resize(13)
    exx_exp_addres_ox_p1 <= (((exx_a_biased_13exp_q - exy_b_ubexp) + exx_exp_adj_p1).resize(13) + exx_exp_ox_adj).resize(13)
    ueux <= ((underflow & (~special_force_zero)) & self.UE)
    oeox <= ((overflow & (~exx_hard_spec_case)) & self.OE)
    zezx <= (ex4_div_by_zero_zx & self.ZE)
    vevx <= ((((ex4_zero_div_zero | ex4_inf_div_inf) | ex4_sqrt_neg) | ex4_snan) & self.VE)
    not_ueux_or_oeox <= (~(ueux | oeox))
    _exx_exp_addres_28 = ((exz_exp_addres_x0 & (~(ueux | oeox)).replicate(13)) | (exx_exp_addres_ux & ueux.replicate(13)))
    exx_exp_addres <= (_exx_exp_addres_28 | (exx_exp_addres_ox & oeox.replicate(13)))
    ex4_expresult_zero <= (~reduce_or(exz_exp_addres_x0))
    exx_exp_ux_adj_dp <= lit(0x600, width: 13)
    exx_exp_ux_adj_sp <= lit(192, width: 13)
    exx_exp_ox_adj_dp <= lit(0x1a00, width: 13)
    exx_exp_ox_adj_sp <= lit(0x1f40, width: 13)
    exx_exp_ux_adj <= ((exx_exp_ux_adj_dp & exx_dp.replicate(13)) | (exx_exp_ux_adj_sp & exx_sp.replicate(13)))
    exx_exp_ox_adj <= ((exx_exp_ox_adj_dp & exx_dp.replicate(13)) | (exx_exp_ox_adj_sp & exx_sp.replicate(13)))
    underflow_dp <= (exz_exp_addres_x0[12] | ex4_expresult_zero)
    _underflow_sp_29 = ((((~exz_exp_addres_x0[12]) & (~exz_exp_addres_x0[11])) & (~exz_exp_addres_x0[10])) & (~exz_exp_addres_x0[9]))
    _underflow_sp_30 = ((((exz_exp_addres_x0[6] | exz_exp_addres_x0[5]) | exz_exp_addres_x0[4]) | exz_exp_addres_x0[3]) | exz_exp_addres_x0[2])
    _underflow_sp_31 = (((_underflow_sp_29 & (~exz_exp_addres_x0[8])) & (~exz_exp_addres_x0[7])) & ((_underflow_sp_30 | exz_exp_addres_x0[1]) | exz_exp_addres_x0[0]))
    _underflow_sp_32 = (((exz_exp_addres_x0[9] | exz_exp_addres_x0[8]) & (~exz_exp_addres_x0[7])) | ((exz_exp_addres_x0[7] | exz_exp_addres_x0[9]) & (~exz_exp_addres_x0[8])))
    _underflow_sp_33 = ((((~exz_exp_addres_x0[12]) & (~exz_exp_addres_x0[11])) & (~exz_exp_addres_x0[10])) & (_underflow_sp_32 | ((exz_exp_addres_x0[8] | exz_exp_addres_x0[7]) & (~exz_exp_addres_x0[9]))))
    _underflow_sp_34 = ((((~exz_exp_addres_x0[12]) & (~exz_exp_addres_x0[11])) & (~exz_exp_addres_x0[10])) & exz_exp_addres_x0[9])
    _underflow_sp_35 = ((((_underflow_sp_34 & exz_exp_addres_x0[8]) & exz_exp_addres_x0[7]) & (~exz_exp_addres_x0[6])) & (~exz_exp_addres_x0[5]))
    _underflow_sp_36 = (((_underflow_sp_35 & (~exz_exp_addres_x0[4])) & (~exz_exp_addres_x0[3])) & (~exz_exp_addres_x0[2]))
    underflow_sp <= (((exz_exp_addres_x0[12] | _underflow_sp_31) | _underflow_sp_33) | ((_underflow_sp_36 & (~exz_exp_addres_x0[1])) & (~exz_exp_addres_x0[0])))
    underflow_denorm_dp <= (denorm_sticky | exx_divsqrt_fract_q[3])
    underflow_denorm_sp <= ((denorm_sticky_sp | guard_dnr_sp) | round_dnr_sp)
    underflow_denorm <= ((underflow_denorm_dp & exx_dp) | (underflow_denorm_sp & exx_sp))
    underflow_fi <= ((underflow & (~ex4_denormalizing_result_done)) | (underflow_denorm & ex4_denormalizing_result_done))
    _sp_overflow_brink_x47e_37 = ((((~exz_exp_addres_x0[12]) & (~exz_exp_addres_x0[11])) & exz_exp_addres_x0[10]) & (~exz_exp_addres_x0[9]))
    _sp_overflow_brink_x47e_38 = (((_sp_overflow_brink_x47e_37 & (~exz_exp_addres_x0[8])) & (~exz_exp_addres_x0[7])) & exz_exp_addres_x0[6])
    _sp_overflow_brink_x47e_39 = (((_sp_overflow_brink_x47e_38 & exz_exp_addres_x0[5]) & exz_exp_addres_x0[4]) & exz_exp_addres_x0[3])
    sp_overflow_brink_x47E <= (((_sp_overflow_brink_x47e_39 & exz_exp_addres_x0[2]) & exz_exp_addres_x0[1]) & (~exz_exp_addres_x0[0]))
    ex4_incexp_to_sp_overflow <= ((ex4_divsqrt_fract_rounded[53] & sp_overflow_brink_x47E) & exx_sp)
    _dp_overflow_brink_x7fe_40 = ((((~exz_exp_addres_x0[12]) & (~exz_exp_addres_x0[11])) & exz_exp_addres_x0[10]) & exz_exp_addres_x0[9])
    _dp_overflow_brink_x7fe_41 = (((_dp_overflow_brink_x7fe_40 & exz_exp_addres_x0[8]) & exz_exp_addres_x0[7]) & exz_exp_addres_x0[6])
    _dp_overflow_brink_x7fe_42 = (((_dp_overflow_brink_x7fe_41 & exz_exp_addres_x0[5]) & exz_exp_addres_x0[4]) & exz_exp_addres_x0[3])
    dp_overflow_brink_x7FE <= (((_dp_overflow_brink_x7fe_42 & exz_exp_addres_x0[2]) & exz_exp_addres_x0[1]) & (~exz_exp_addres_x0[0]))
    ex4_incexp_to_dp_overflow <= ((ex4_divsqrt_fract_rounded[53] & dp_overflow_brink_x7FE) & exx_dp)
    ex4_incexp_to_overflow <= (ex4_incexp_to_sp_overflow | ex4_incexp_to_dp_overflow)
    _overflow_dp_43 = (((_dp_overflow_brink_x7fe_42 & exz_exp_addres_x0[2]) & exz_exp_addres_x0[1]) & exz_exp_addres_x0[0])
    overflow_dp <= (ex4_incexp_to_dp_overflow | (((~exz_exp_addres_x0[12]) & exz_exp_addres_x0[11]) | _overflow_dp_43))
    _overflow_sp_44 = ((((~exz_exp_addres_x0[12]) & (~exz_exp_addres_x0[11])) & exz_exp_addres_x0[10]) & ((exz_exp_addres_x0[9] | exz_exp_addres_x0[8]) | exz_exp_addres_x0[7]))
    _overflow_sp_45 = (((_sp_overflow_brink_x47e_39 & exz_exp_addres_x0[2]) & exz_exp_addres_x0[1]) & exz_exp_addres_x0[0])
    overflow_sp <= (ex4_incexp_to_sp_overflow | ((_overflow_sp_44 | ((~exz_exp_addres_x0[12]) & exz_exp_addres_x0[11])) | _overflow_sp_45))
    overflow <= ((overflow_sp & exx_sp) | (overflow_dp & exx_dp))
    underflow <= ((underflow_sp & exx_sp) | (underflow_dp & exx_dp))
    ex3_divsqrt_done_din <= (ex3_divsqrt_done & (~n_flush))
    ex4_divsqrt_done_din <= (ex4_divsqrt_done & (~n_flush))
    ex5_divsqrt_done_din <= (ex5_divsqrt_done & (~n_flush))
    ex3_divsqrt_remainder <= (exx_PR_sum_q + exx_PR_carry_q).resize(57)
    ex4_divsqrt_remainder <= exx_divsqrt_fract_q
    ex4_rem_nonzero <= reduce_or(ex4_divsqrt_remainder)
    ex4_rem_nonzero_fi <= ((ex4_rem_nonzero | ex4_sp_inexact_roundbits) & (~ex4_denormalizing_result_done))
    ex4_divsqrt_fract_preround_prenorm <= ((exx_Q_q & ex4_rem_neg_buf_b) | (exx_QM_q & ex4_rem_neg_buf))
    ex4_norm_shl1_test <= (((~ex4_divsqrt_fract_preround_prenorm[56]) & exx_dp) | ((~ex4_divsqrt_fract_preround_prenorm[28]) & exx_sp))
    ex3_norm_shl1_dp <= ((exx_Q_d[56] & (~ex3_divsqrt_remainder[56])) | (exx_QM_d[56] & ex3_divsqrt_remainder[56]))
    ex3_norm_shl1_sp <= ((exx_Q_d[28] & (~ex3_divsqrt_remainder[56])) | (exx_QM_d[28] & ex3_divsqrt_remainder[56]))
    ex3_norm_shl1 <= (~((ex3_norm_shl1_dp & exx_dp) | (ex3_norm_shl1_sp & exx_sp)))
    ex4_norm_shl1_d <= (((ex4_norm_shl1 & ex4_divsqrt_done_q) | ex4_norm_shl1_q) & (~((n_flush | ex2_anydivsqrt) | ex6_divsqrt_done)))
    _ex4_divsqrt_fract_preround_46 = (cat(ex4_divsqrt_fract_preround_prenorm[55..0], lit(0, width: 1)) & ex4_norm_shl1.replicate(57))
    ex4_divsqrt_fract_preround <= ((ex4_divsqrt_fract_preround_prenorm & (~ex4_norm_shl1).replicate(57)) | _ex4_divsqrt_fract_preround_46)
    ex4_divsqrt_fract_p0_dp <= cat(lit(0, width: 1), ex4_divsqrt_fract_preround[56..4])
    ex4_divsqrt_fract_p1_dp <= (cat(lit(0, width: 1), ex4_divsqrt_fract_preround[56..4]) + lit(1, width: 54)).resize(54)
    ex4_divsqrt_fract_p0_sp <= cat(lit(0, width: 1), ex4_divsqrt_fract_preround[28..5], lit(0, width: 1).replicate(29))
    ex4_divsqrt_fract_p1_sp <= (cat(lit(0, width: 1), ex4_divsqrt_fract_preround[28..5], lit(0, width: 1).replicate(29)) + lit(0x20000000, width: 54)).resize(54)
    self.HW165073_bits <= (ex4_divsqrt_fract_preround_prenorm[4..0] == lit(16, width: 5))
    self.HW165073_hit <= (((self.HW165073_bits & exx_sp) & ex4_divsqrt_done) & ex4_norm_shl1)
    ex4_sp_inexact_roundbits <= (reduce_or(ex4_divsqrt_fract_preround[4..0]) & ex4_sp)
    ex4_divsqrt_fract_p0 <= ((ex4_divsqrt_fract_p0_sp & exx_sp.replicate(54)) | (ex4_divsqrt_fract_p0_dp & exx_dp.replicate(54)))
    ex4_divsqrt_fract_p1 <= ((ex4_divsqrt_fract_p1_sp & exx_sp.replicate(54)) | (ex4_divsqrt_fract_p1_dp & exx_dp.replicate(54)))
    sign <= ex4_divsqrt_sign
    lsb <= ((ex4_divsqrt_fract_preround[4] & ex4_dp) | (ex4_divsqrt_fract_preround[5] & ex4_sp))
    guard <= ((ex4_divsqrt_fract_preround[3] & ex4_dp) | (ex4_divsqrt_fract_preround[4] & ex4_sp))
    round <= (sticky | ((ex4_divsqrt_fract_preround[2] & ex4_dp) | (ex4_divsqrt_fract_preround[3] & ex4_sp)))
    sticky <= ex4_rem_nonzero
    sticky_w_underflow <= (ex4_rem_nonzero | ((underflow & (~exx_hard_spec_case)) & (~self.UE)))
    self.RNEmode <= ((~exx_fpscr_q[1]) & (~exx_fpscr_q[0]))
    self.RTZmode <= ((~exx_fpscr_q[1]) & exx_fpscr_q[0])
    self.RPImode <= (exx_fpscr_q[1] & (~exx_fpscr_q[0]))
    self.RNImode <= (exx_fpscr_q[1] & exx_fpscr_q[0])
    ex4_round_up <= ((((guard & (lsb | round)) & self.RNEmode) | (((guard | round) & (~sign)) & self.RPImode)) | (((guard | round) & sign) & self.RNImode))
    ex4_round_up_underflow <= (((sticky_w_underflow & (~sign)) & self.RPImode) | ((sticky_w_underflow & sign) & self.RNImode))
    ex4_divsqrt_fract_rounded <= ((ex4_divsqrt_fract_p0 & (~ex4_round_up).replicate(54)) | (ex4_divsqrt_fract_p1 & ex4_round_up.replicate(54)))
    ex4_roundup_incexp <= (((ex4_divsqrt_fract_rounded[53] & (~ex4_start_a_denorm_result)) & (~exx_hard_spec_case)) & (~ex4_force))
    ex4_x_roundup_incexp <= (ex4_dnr_roundup_incexp | ex4_roundup_incexp)
    denorm_exp_addres <= (cat(exz_exp_addres_x0[12], exz_exp_addres_x0) + lit(53, width: 14)).resize(14)
    denorm_exp_addres_sp <= (cat(exz_exp_addres_x0[12], exz_exp_addres_x0) + lit(0x3c99, width: 14)).resize(14)
    denorm_res_shiftoff_exp <= (denorm_exp_addres[13..1] == lit(0, width: 13))
    denorm_res_shiftoff_din <= (((denorm_res_shiftoff_exp & ex4_start_denorm_result) | denorm_res_shiftoff_q) & (~ex2_anydivsqrt))
    exp_gt_cap <= ((denorm_exp_addres[13] & ex4_dp) | (denorm_exp_addres_sp[13] & ex4_sp))
    ex4_denorm_result_det <= ((exx_dp & (exz_exp_addres_x0[12] | ex4_expresult_zero)) & (~exp_gt_cap))
    ex4_sp_denorm_result_det <= ((exx_sp & ex4_exp_le_896) & (~exp_gt_cap))
    _ex4_exp_le_896_47 = (((_underflow_sp_34 & exz_exp_addres_x0[8]) & exz_exp_addres_x0[7]) & (~reduce_or(exz_exp_addres_x0[6..0])))
    _ex4_exp_le_896_48 = ((~((exz_exp_addres_x0[9] & exz_exp_addres_x0[8]) & exz_exp_addres_x0[7])) & ((exz_exp_addres_x0[9] | exz_exp_addres_x0[8]) | exz_exp_addres_x0[7]))
    ex4_exp_le_896 <= (_ex4_exp_le_896_47 | ((~reduce_or(exz_exp_addres_x0[12..10])) & _ex4_exp_le_896_48))
    exp_eq_369 <= (exz_exp_addres_x0 == lit(0x369, width: 13))
    exp_eq_368 <= (exz_exp_addres_x0 == lit(0x368, width: 13))
    exp_eq_367 <= (exz_exp_addres_x0 == lit(0x367, width: 13))
    exp_eq_367to9 <= ((exp_eq_367 | exp_eq_368) | exp_eq_369)
    exp_eq_380 <= (exz_exp_addres_x0 == lit(0x380, width: 13))
    ex4_start_denorm_result <= ((((ex4_denorm_result_det & (~self.UE)) & ex4_divsqrt_done_q) & (~exx_hard_spec_case)) & (~n_flush))
    ex4_start_sp_denorm_result <= ((((ex4_sp_denorm_result_det & (~self.UE)) & ex4_divsqrt_done_q) & (~exx_hard_spec_case)) & (~n_flush))
    _ex4_start_a_denorm_result_49 = ((((ex4_sp_denorm_result_det | ex4_denorm_result_det) & (~self.UE)) & ex4_divsqrt_done_q) & (~exx_hard_spec_case))
    ex4_start_a_denorm_result <= (_ex4_start_a_denorm_result_49 & (~n_flush))
    ex4_denormalizing_result <= reduce_or(denorm_count_q)
    ex4_denormalizing_result_shifting <= (denorm_count_q == lit(2, width: 6))
    ex4_denormalizing_result_rounding <= (denorm_count_q == lit(1, width: 6))
    ex4_denormalizing_result_done <= (denorm_count_q == lit(1, width: 6))
    ex4_divsqrt_denorm_hold <= ex4_denormalizing_result
    ex4_denormalizing_result_done_din <= (ex4_denormalizing_result_done & (~f_dcd_axucr0_deno))
    _denorm_sticky_din_50 = ((ex4_denormalizing_result & reduce_or(ex4_divsqrt_fract_shifted_00to48[65..0])) | denorm_sticky_q)
    denorm_sticky_din <= ((_denorm_sticky_din_50 | (ex4_rem_nonzero & ex4_start_denorm_result)) & (~ex2_anydivsqrt))
    _denorm_sticky_sp_din_51 = (((ex4_denormalizing_result & reduce_or(ex4_divsqrt_fract_stickymask)) | denorm_sticky_sp_q) | (ex4_rem_nonzero & ex4_start_sp_denorm_result))
    denorm_sticky_sp_din <= (_denorm_sticky_sp_din_51 & (~ex2_anydivsqrt))
    denorm_sticky <= denorm_sticky_q
    denorm_sticky_sp <= denorm_sticky_sp_q
    denorm_count_start <= lit(2, width: 6)
    denorm_shift_amt_din <= ((~exz_exp_addres_x0[5..0]) + lit(2, width: 6)).resize(6)
    sp_denorm_shift_amt_din <= ((~exz_exp_addres_x0[5..0]) + lit(4, width: 6)).resize(6)
    denorm_shift_amt <= denorm_shift_amt_q
    sp_denorm_shift_amt <= sp_denorm_shift_amt_q
    _denorm_count_din_52 = ((denorm_count_start & ex4_start_a_denorm_result.replicate(6)) | ((denorm_count_q - lit(1, width: 6)) & ex4_denormalizing_result.replicate(6)))
    denorm_count_din <= (_denorm_count_din_52 | (lit(0, width: 6) & ex4_denormalizing_result_done.replicate(6)))
    ex4_divsqrt_fract_cur <= exx_divsqrt_fract_q
    dn_lv1sh00 <= ((~denorm_shift_amt[1]) & (~denorm_shift_amt[0]))
    dn_lv1sh01 <= ((~denorm_shift_amt[1]) & denorm_shift_amt[0])
    dn_lv1sh10 <= (denorm_shift_amt[1] & (~denorm_shift_amt[0]))
    dn_lv1sh11 <= (denorm_shift_amt[1] & denorm_shift_amt[0])
    _ex4_divsqrt_fract_shifted_00to03_53 = ((cat(ex4_divsqrt_fract_cur, lit(0, width: 3)) & dn_lv1sh00.replicate(60)) | (cat(lit(0, width: 1), ex4_divsqrt_fract_cur, lit(0, width: 2)) & dn_lv1sh01.replicate(60)))
    _ex4_divsqrt_fract_shifted_00to03_54 = (_ex4_divsqrt_fract_shifted_00to03_53 | (cat(lit(0, width: 2), ex4_divsqrt_fract_cur, lit(0, width: 1)) & dn_lv1sh10.replicate(60)))
    ex4_divsqrt_fract_shifted_00to03 <= (_ex4_divsqrt_fract_shifted_00to03_54 | (cat(lit(0, width: 3), ex4_divsqrt_fract_cur) & dn_lv1sh11.replicate(60)))
    dn_lv2sh00 <= ((~denorm_shift_amt[3]) & (~denorm_shift_amt[2]))
    dn_lv2sh01 <= ((~denorm_shift_amt[3]) & denorm_shift_amt[2])
    dn_lv2sh10 <= (denorm_shift_amt[3] & (~denorm_shift_amt[2]))
    dn_lv2sh11 <= (denorm_shift_amt[3] & denorm_shift_amt[2])
    _ex4_divsqrt_fract_shifted_00to12_55 = (cat(lit(0, width: 4), ex4_divsqrt_fract_shifted_00to03, lit(0, width: 8)) & dn_lv2sh01.replicate(72))
    _ex4_divsqrt_fract_shifted_00to12_56 = ((cat(ex4_divsqrt_fract_shifted_00to03, lit(0, width: 12)) & dn_lv2sh00.replicate(72)) | _ex4_divsqrt_fract_shifted_00to12_55)
    _ex4_divsqrt_fract_shifted_00to12_57 = (cat(lit(0, width: 8), ex4_divsqrt_fract_shifted_00to03, lit(0, width: 4)) & dn_lv2sh10.replicate(72))
    ex4_divsqrt_fract_shifted_00to12 <= ((_ex4_divsqrt_fract_shifted_00to12_56 | _ex4_divsqrt_fract_shifted_00to12_57) | (cat(lit(0, width: 12), ex4_divsqrt_fract_shifted_00to03) & dn_lv2sh11.replicate(72)))
    dn_lv3sh00 <= ((~denorm_shift_amt[5]) & (~denorm_shift_amt[4]))
    dn_lv3sh01 <= ((~denorm_shift_amt[5]) & denorm_shift_amt[4])
    dn_lv3sh10 <= (denorm_shift_amt[5] & (~denorm_shift_amt[4]))
    dn_lv3sh11 <= (denorm_shift_amt[5] & denorm_shift_amt[4])
    _ex4_divsqrt_fract_shifted_00to48_58 = (cat(ex4_divsqrt_fract_shifted_00to12, lit(0, width: 1).replicate(48)) & dn_lv3sh00.replicate(120))
    _ex4_divsqrt_fract_shifted_00to48_59 = cat(
      lit(0, width: 1).replicate(16),
      cat(ex4_divsqrt_fract_shifted_00to12, lit(0, width: 1).replicate(32))
    )
    _ex4_divsqrt_fract_shifted_00to48_60 = (_ex4_divsqrt_fract_shifted_00to48_58 | (_ex4_divsqrt_fract_shifted_00to48_59 & dn_lv3sh01.replicate(120)))
    _ex4_divsqrt_fract_shifted_00to48_61 = cat(
      lit(0, width: 1).replicate(32),
      cat(ex4_divsqrt_fract_shifted_00to12, lit(0, width: 1).replicate(16))
    )
    _ex4_divsqrt_fract_shifted_00to48_62 = (_ex4_divsqrt_fract_shifted_00to48_60 | (_ex4_divsqrt_fract_shifted_00to48_61 & dn_lv3sh10.replicate(120)))
    _ex4_divsqrt_fract_shifted_00to48_63 = (cat(lit(0, width: 1).replicate(48), ex4_divsqrt_fract_shifted_00to12) & dn_lv3sh11.replicate(120))
    ex4_divsqrt_fract_shifted_00to48 <= (_ex4_divsqrt_fract_shifted_00to48_62 | _ex4_divsqrt_fract_shifted_00to48_63)
    ex4_divsqrt_fract_shifted_dp <= ex4_divsqrt_fract_shifted_00to48[119..63]
    ex4_spdenorm_mask <= cat(ones, zeros[28..0])
    ex4_spdenorm_mask_lsb <= cat(zeros[56..32], lit(1, width: 1), zeros[30..0])
    ex4_spdenorm_mask_guard <= cat(zeros[56..31], lit(1, width: 1), zeros[29..0])
    ex4_spdenorm_mask_round <= cat(zeros[56..30], lit(1, width: 1), zeros[28..0])
    dnsp_lv1sh00 <= ((~sp_denorm_shift_amt[1]) & (~sp_denorm_shift_amt[0]))
    dnsp_lv1sh01 <= ((~sp_denorm_shift_amt[1]) & sp_denorm_shift_amt[0])
    dnsp_lv1sh10 <= (sp_denorm_shift_amt[1] & (~sp_denorm_shift_amt[0]))
    dnsp_lv1sh11 <= (sp_denorm_shift_amt[1] & sp_denorm_shift_amt[0])
    _ex4_spdenorm_mask_shifted_00to03_64 = ((cat(ex4_spdenorm_mask, lit(0, width: 3)) & dnsp_lv1sh00.replicate(60)) | (cat(ex4_spdenorm_mask[55..0], lit(0, width: 4)) & dnsp_lv1sh01.replicate(60)))
    _ex4_spdenorm_mask_shifted_00to03_65 = (_ex4_spdenorm_mask_shifted_00to03_64 | (cat(ex4_spdenorm_mask[54..0], lit(0, width: 5)) & dnsp_lv1sh10.replicate(60)))
    ex4_spdenorm_mask_shifted_00to03 <= (_ex4_spdenorm_mask_shifted_00to03_65 | (cat(ex4_spdenorm_mask[53..0], lit(0, width: 6)) & dnsp_lv1sh11.replicate(60)))
    _ex4_spdenorm_mask_lsb_shifted_00to03_66 = ((cat(ex4_spdenorm_mask_lsb, lit(0, width: 3)) & dnsp_lv1sh00.replicate(60)) | (cat(ex4_spdenorm_mask_lsb[55..0], lit(0, width: 4)) & dnsp_lv1sh01.replicate(60)))
    _ex4_spdenorm_mask_lsb_shifted_00to03_67 = (_ex4_spdenorm_mask_lsb_shifted_00to03_66 | (cat(ex4_spdenorm_mask_lsb[54..0], lit(0, width: 5)) & dnsp_lv1sh10.replicate(60)))
    ex4_spdenorm_mask_lsb_shifted_00to03 <= (_ex4_spdenorm_mask_lsb_shifted_00to03_67 | (cat(ex4_spdenorm_mask_lsb[53..0], lit(0, width: 6)) & dnsp_lv1sh11.replicate(60)))
    _ex4_spdenorm_mask_guard_shifted_00to03_68 = ((cat(ex4_spdenorm_mask_guard, lit(0, width: 3)) & dnsp_lv1sh00.replicate(60)) | (cat(ex4_spdenorm_mask_guard[55..0], lit(0, width: 4)) & dnsp_lv1sh01.replicate(60)))
    _ex4_spdenorm_mask_guard_shifted_00to03_69 = (_ex4_spdenorm_mask_guard_shifted_00to03_68 | (cat(ex4_spdenorm_mask_guard[54..0], lit(0, width: 5)) & dnsp_lv1sh10.replicate(60)))
    ex4_spdenorm_mask_guard_shifted_00to03 <= (_ex4_spdenorm_mask_guard_shifted_00to03_69 | (cat(ex4_spdenorm_mask_guard[53..0], lit(0, width: 6)) & dnsp_lv1sh11.replicate(60)))
    _ex4_spdenorm_mask_round_shifted_00to03_70 = ((cat(ex4_spdenorm_mask_round, lit(0, width: 3)) & dnsp_lv1sh00.replicate(60)) | (cat(ex4_spdenorm_mask_round[55..0], lit(0, width: 4)) & dnsp_lv1sh01.replicate(60)))
    _ex4_spdenorm_mask_round_shifted_00to03_71 = (_ex4_spdenorm_mask_round_shifted_00to03_70 | (cat(ex4_spdenorm_mask_round[54..0], lit(0, width: 5)) & dnsp_lv1sh10.replicate(60)))
    ex4_spdenorm_mask_round_shifted_00to03 <= (_ex4_spdenorm_mask_round_shifted_00to03_71 | (cat(ex4_spdenorm_mask_round[53..0], lit(0, width: 6)) & dnsp_lv1sh11.replicate(60)))
    dnsp_lv2sh00 <= ((~sp_denorm_shift_amt[3]) & (~sp_denorm_shift_amt[2]))
    dnsp_lv2sh01 <= ((~sp_denorm_shift_amt[3]) & sp_denorm_shift_amt[2])
    dnsp_lv2sh10 <= (sp_denorm_shift_amt[3] & (~sp_denorm_shift_amt[2]))
    dnsp_lv2sh11 <= (sp_denorm_shift_amt[3] & sp_denorm_shift_amt[2])
    _ex4_spdenorm_mask_shifted_00to12_72 = ((cat(ex4_spdenorm_mask_shifted_00to03, lit(0, width: 12)) & dnsp_lv2sh00.replicate(72)) | (cat(ex4_spdenorm_mask_shifted_00to03[55..0], lit(0, width: 16)) & dnsp_lv2sh01.replicate(72)))
    _ex4_spdenorm_mask_shifted_00to12_73 = (_ex4_spdenorm_mask_shifted_00to12_72 | (cat(ex4_spdenorm_mask_shifted_00to03[51..0], lit(0, width: 20)) & dnsp_lv2sh10.replicate(72)))
    ex4_spdenorm_mask_shifted_00to12 <= (_ex4_spdenorm_mask_shifted_00to12_73 | (cat(ex4_spdenorm_mask_shifted_00to03[47..0], lit(0, width: 24)) & dnsp_lv2sh11.replicate(72)))
    _ex4_spdenorm_mask_lsb_shifted_00to12_74 = (cat(ex4_spdenorm_mask_lsb_shifted_00to03[55..0], lit(0, width: 16)) & dnsp_lv2sh01.replicate(72))
    _ex4_spdenorm_mask_lsb_shifted_00to12_75 = ((cat(ex4_spdenorm_mask_lsb_shifted_00to03, lit(0, width: 12)) & dnsp_lv2sh00.replicate(72)) | _ex4_spdenorm_mask_lsb_shifted_00to12_74)
    _ex4_spdenorm_mask_lsb_shifted_00to12_76 = (cat(ex4_spdenorm_mask_lsb_shifted_00to03[51..0], lit(0, width: 20)) & dnsp_lv2sh10.replicate(72))
    _ex4_spdenorm_mask_lsb_shifted_00to12_77 = (cat(ex4_spdenorm_mask_lsb_shifted_00to03[47..0], lit(0, width: 24)) & dnsp_lv2sh11.replicate(72))
    ex4_spdenorm_mask_lsb_shifted_00to12 <= ((_ex4_spdenorm_mask_lsb_shifted_00to12_75 | _ex4_spdenorm_mask_lsb_shifted_00to12_76) | _ex4_spdenorm_mask_lsb_shifted_00to12_77)
    _ex4_spdenorm_mask_guard_shifted_00to12_78 = (cat(ex4_spdenorm_mask_guard_shifted_00to03[55..0], lit(0, width: 16)) & dnsp_lv2sh01.replicate(72))
    _ex4_spdenorm_mask_guard_shifted_00to12_79 = ((cat(ex4_spdenorm_mask_guard_shifted_00to03, lit(0, width: 12)) & dnsp_lv2sh00.replicate(72)) | _ex4_spdenorm_mask_guard_shifted_00to12_78)
    _ex4_spdenorm_mask_guard_shifted_00to12_80 = (cat(ex4_spdenorm_mask_guard_shifted_00to03[51..0], lit(0, width: 20)) & dnsp_lv2sh10.replicate(72))
    _ex4_spdenorm_mask_guard_shifted_00to12_81 = (cat(ex4_spdenorm_mask_guard_shifted_00to03[47..0], lit(0, width: 24)) & dnsp_lv2sh11.replicate(72))
    ex4_spdenorm_mask_guard_shifted_00to12 <= ((_ex4_spdenorm_mask_guard_shifted_00to12_79 | _ex4_spdenorm_mask_guard_shifted_00to12_80) | _ex4_spdenorm_mask_guard_shifted_00to12_81)
    _ex4_spdenorm_mask_round_shifted_00to12_82 = (cat(ex4_spdenorm_mask_round_shifted_00to03[55..0], lit(0, width: 16)) & dnsp_lv2sh01.replicate(72))
    _ex4_spdenorm_mask_round_shifted_00to12_83 = ((cat(ex4_spdenorm_mask_round_shifted_00to03, lit(0, width: 12)) & dnsp_lv2sh00.replicate(72)) | _ex4_spdenorm_mask_round_shifted_00to12_82)
    _ex4_spdenorm_mask_round_shifted_00to12_84 = (cat(ex4_spdenorm_mask_round_shifted_00to03[51..0], lit(0, width: 20)) & dnsp_lv2sh10.replicate(72))
    _ex4_spdenorm_mask_round_shifted_00to12_85 = (cat(ex4_spdenorm_mask_round_shifted_00to03[47..0], lit(0, width: 24)) & dnsp_lv2sh11.replicate(72))
    ex4_spdenorm_mask_round_shifted_00to12 <= ((_ex4_spdenorm_mask_round_shifted_00to12_83 | _ex4_spdenorm_mask_round_shifted_00to12_84) | _ex4_spdenorm_mask_round_shifted_00to12_85)
    dnsp_lv3sh00 <= ((~sp_denorm_shift_amt[5]) & (~sp_denorm_shift_amt[4]))
    dnsp_lv3sh01 <= ((~sp_denorm_shift_amt[5]) & sp_denorm_shift_amt[4])
    dnsp_lv3sh10 <= (sp_denorm_shift_amt[5] & (~sp_denorm_shift_amt[4]))
    dnsp_lv3sh11 <= (sp_denorm_shift_amt[5] & sp_denorm_shift_amt[4])
    _ex4_spdenorm_mask_shifted_00to48_86 = (cat(ex4_spdenorm_mask_shifted_00to12, lit(0, width: 1).replicate(48)) & dnsp_lv3sh00.replicate(120))
    _ex4_spdenorm_mask_shifted_00to48_87 = (cat(ex4_spdenorm_mask_shifted_00to12[55..0], lit(0, width: 1).replicate(64)) & dnsp_lv3sh01.replicate(120))
    ex4_spdenorm_mask_shifted_00to48 <= (_ex4_spdenorm_mask_shifted_00to48_86 | _ex4_spdenorm_mask_shifted_00to48_87)
    _ex4_spdenorm_mask_lsb_shifted_00to48_88 = (cat(ex4_spdenorm_mask_lsb_shifted_00to12, lit(0, width: 1).replicate(48)) & dnsp_lv3sh00.replicate(120))
    _ex4_spdenorm_mask_lsb_shifted_00to48_89 = (cat(ex4_spdenorm_mask_lsb_shifted_00to12[55..0], lit(0, width: 1).replicate(64)) & dnsp_lv3sh01.replicate(120))
    ex4_spdenorm_mask_lsb_shifted_00to48 <= (_ex4_spdenorm_mask_lsb_shifted_00to48_88 | _ex4_spdenorm_mask_lsb_shifted_00to48_89)
    _ex4_spdenorm_mask_guard_shifted_00to48_90 = (cat(ex4_spdenorm_mask_guard_shifted_00to12, lit(0, width: 1).replicate(48)) & dnsp_lv3sh00.replicate(120))
    _ex4_spdenorm_mask_guard_shifted_00to48_91 = (cat(ex4_spdenorm_mask_guard_shifted_00to12[55..0], lit(0, width: 1).replicate(64)) & dnsp_lv3sh01.replicate(120))
    ex4_spdenorm_mask_guard_shifted_00to48 <= (_ex4_spdenorm_mask_guard_shifted_00to48_90 | _ex4_spdenorm_mask_guard_shifted_00to48_91)
    _ex4_spdenorm_mask_round_shifted_00to48_92 = (cat(ex4_spdenorm_mask_round_shifted_00to12, lit(0, width: 1).replicate(48)) & dnsp_lv3sh00.replicate(120))
    _ex4_spdenorm_mask_round_shifted_00to48_93 = (cat(ex4_spdenorm_mask_round_shifted_00to12[55..0], lit(0, width: 1).replicate(64)) & dnsp_lv3sh01.replicate(120))
    ex4_spdenorm_mask_round_shifted_00to48 <= (_ex4_spdenorm_mask_round_shifted_00to48_92 | _ex4_spdenorm_mask_round_shifted_00to48_93)
    ex4_divsqrt_fract_shifted_spmasked <= (ex4_spdenorm_mask_shifted_00to48[119..63] & ex4_divsqrt_fract_cur)
    ex4_divsqrt_fract_stickymask <= ((~ex4_spdenorm_mask_shifted_00to48[119..63]) & ex4_divsqrt_fract_cur)
    ex4_divsqrt_fract_shifted <= ((ex4_divsqrt_fract_shifted_spmasked & ex4_sp.replicate(57)) | (ex4_divsqrt_fract_shifted_dp & ex4_dp.replicate(57)))
    ex4_divsqrt_fract_dnr_p0 <= cat(lit(0, width: 1), exx_divsqrt_fract_q[56..4])
    ex4_divsqrt_fract_dnr_p1 <= (cat(lit(0, width: 1), exx_divsqrt_fract_q[56..4]) + lit(1, width: 54)).resize(54)
    lsb_dnr <= exx_divsqrt_fract_q[4]
    guard_dnr <= exx_divsqrt_fract_q[3]
    round_dnr <= (sticky_dnr | exx_divsqrt_fract_q[2])
    sticky_dnr <= denorm_sticky
    _ex4_round_up_dnr_94 = (((guard_dnr & ((lsb_dnr | sticky_dnr) | round_dnr)) & self.RNEmode) | (((guard_dnr | round_dnr) & (~sign)) & self.RPImode))
    ex4_round_up_dnr <= (_ex4_round_up_dnr_94 | (((guard_dnr | round_dnr) & sign) & self.RNImode))
    ex4_divsqrt_fract_dnr_dp <= ((ex4_divsqrt_fract_dnr_p0 & (~ex4_round_up_dnr).replicate(54)) | (ex4_divsqrt_fract_dnr_p1 & ex4_round_up_dnr.replicate(54)))
    ex4_divsqrt_fract_dnr_sp_p0 <= cat(lit(0, width: 1), exx_divsqrt_fract_q[56..4])
    ex4_divsqrt_fract_dnr_sp_p1 <= (cat(lit(0, width: 1), exx_divsqrt_fract_q[56..4]) + cat(lit(0, width: 1), ex4_spdenorm_mask_lsb_shifted_00to48[119..67])).resize(54)
    lsb_dnr_sp <= reduce_or((ex4_spdenorm_mask_lsb_shifted_00to48[119..94] & exx_divsqrt_fract_q[56..31]))
    guard_dnr_sp <= reduce_or((ex4_spdenorm_mask_guard_shifted_00to48[119..93] & exx_divsqrt_fract_q[56..30]))
    round_dnr_sp <= (sticky_dnr_sp | reduce_or((ex4_spdenorm_mask_round_shifted_00to48[119..92] & exx_divsqrt_fract_q[56..29])))
    sticky_dnr_sp <= denorm_sticky_sp
    _ex4_round_up_dnr_sp_95 = (((guard_dnr_sp & ((lsb_dnr_sp | sticky_dnr_sp) | round_dnr_sp)) & self.RNEmode) | (((guard_dnr_sp | round_dnr_sp) & (~sign)) & self.RPImode))
    ex4_round_up_dnr_sp <= (_ex4_round_up_dnr_sp_95 | (((guard_dnr_sp | round_dnr_sp) & sign) & self.RNImode))
    ex4_divsqrt_fract_dnr_sp_prem <= ((ex4_divsqrt_fract_dnr_sp_p0 & (~ex4_round_up_dnr_sp).replicate(54)) | (ex4_divsqrt_fract_dnr_sp_p1 & ex4_round_up_dnr_sp.replicate(54)))
    _ex4_divsqrt_fract_dnr_sp_96 = (ex4_divsqrt_fract_dnr_sp_prem & (~cat(lit(0, width: 1), ex4_spdenorm_mask_guard_shifted_00to48[119..67])))
    ex4_divsqrt_fract_dnr_sp <= (_ex4_divsqrt_fract_dnr_sp_96 & (~cat(lit(0, width: 1), ex4_spdenorm_mask_round_shifted_00to48[119..67])))
    ex4_divsqrt_fract_dnr <= ((ex4_divsqrt_fract_dnr_sp & exx_sp.replicate(54)) | (ex4_divsqrt_fract_dnr_dp & exx_dp.replicate(54)))
    ex4_dnr_roundup_incexp <= (((ex4_divsqrt_fract_dnr[53] & ex4_denormalizing_result_done) & (~exx_hard_spec_case)) & (~ex4_force))
    ex4_denorm_res_shiftoff_zero <= ((denorm_res_shiftoff_q & (~ex4_round_up_dnr)) & ex4_denormalizing_result_done)
    exx_a_NAN <= (exx_a_expo_max_q & (~exx_a_frac_zero_q))
    exx_b_NAN <= (exx_b_expo_max_q & (~exx_b_frac_zero_q))
    exx_a_INF <= (exx_a_expo_max_q & exx_a_frac_zero_q)
    exx_b_INF <= (exx_b_expo_max_q & exx_b_frac_zero_q)
    exx_a_SPoverflowINF <= exx_a_SPoverflow_expo_max_q
    exx_b_SPoverflowINF <= exx_b_SPoverflow_expo_max_q
    exx_b_ZER <= exx_b_zero_q
    exx_a_ZER <= exx_a_zero_q
    exx_a_SPunderflowZER <= exx_a_SPunderflow_zero_q
    exx_b_SPunderflowZER <= exx_b_SPunderflow_zero_q
    _exx_invalid_mixed_precision_97 = ((exx_b_SPunderflowZER | exx_b_SPoverflowINF) | (exx_div_q[0] & (exx_a_SPunderflowZER | exx_a_SPoverflowINF)))
    _exx_invalid_mixed_precision_98 = ((exx_div_q[0] & ((exx_a_NAN | exx_a_INF) | exx_a_ZER)) | ((exx_b_NAN | exx_b_INF) | exx_b_ZER))
    exx_invalid_mixed_precision <= (_exx_invalid_mixed_precision_97 & (~_exx_invalid_mixed_precision_98))
    _exx_hard_spec_case_99 = (exx_div_q[0] & ((((exx_a_NAN | exx_a_INF) | exx_a_ZER) | exx_a_SPunderflowZER) | exx_a_SPoverflowINF))
    _exx_hard_spec_case_100 = (_exx_hard_spec_case_99 | ((((exx_b_NAN | exx_b_INF) | exx_b_ZER) | exx_b_SPunderflowZER) | exx_b_SPoverflowINF))
    exx_hard_spec_case <= (_exx_hard_spec_case_100 | (exx_sqrt_q[0] & exx_b_sign_q))
    _ex4_div_by_zero_zx_101 = (((exx_b_ZER & (~(exx_div_q[0] & exx_a_INF))) & (~(exx_a_SPunderflowZER | exx_a_SPoverflowINF))) & (~exx_sqrt_q[0]))
    ex4_div_by_zero_zx <= ((_ex4_div_by_zero_zx_101 & (~ex4_zero_div_zero)) & (~ex4_pass_nan))
    ex4_zero_div_zero <= ((exx_a_ZER & exx_b_ZER) & exx_div_q[0])
    ex4_inf_div_inf <= ((exx_a_INF & exx_b_INF) & exx_div_q[0])
    ex4_sqrt_neg <= (((exx_sqrt_q[0] & exx_b_sign_q) & (~exx_b_ZER)) & (~ex4_pass_nan))
    _ex4_div_special_case_102 = (((((ex4_pass_a_nan | ex4_pass_b_nan) | ex4_force_qnan) | ex4_force_zero) | ex4_force_zeroone) | ex4_force_36A)
    ex4_div_special_case <= (_ex4_div_special_case_102 | ex4_force_maxnorm)
    underflow_force_zero <= ((((underflow & exp_gt_cap) & (~ex4_round_up_underflow)) & (~self.UE)) & (~exx_hard_spec_case))
    underflow_force_zeroone <= (((((underflow_dp & exp_gt_cap) & ex4_round_up_underflow) & exx_dp) & (~self.UE)) & (~exx_hard_spec_case))
    underflow_force_36A <= (((((underflow_sp & exp_gt_cap) & ex4_round_up_underflow) & exx_sp) & (~self.UE)) & (~exx_hard_spec_case))
    sp_denorm_0x369roundup <= (((ex4_denormalizing_result_rounding & ex4_round_up_dnr_sp) & exx_sp) & exp_eq_367to9)
    sp_denorm_0x380roundup <= (((ex4_denormalizing_result_rounding & ex4_divsqrt_fract_dnr[53]) & exx_sp) & exp_eq_380)
    sp_denorm_underflow_zero <= ((((ex4_denormalizing_result_rounding & (~ex4_round_up_dnr_sp)) & exx_sp) & exp_eq_367to9) & (~self.UE))
    underflow_sp_denorm <= ((((underflow & (~exp_gt_cap)) & (~self.UE)) & (~exx_hard_spec_case)) & ex4_sp)
    _overflow_force_inf_103 = (((overflow & self.RNEmode) | ((overflow & self.RPImode) & (~ex4_divsqrt_sign))) | ((overflow & self.RNImode) & ex4_divsqrt_sign))
    overflow_force_inf <= ((_overflow_force_inf_103 & (~exx_hard_spec_case)) & (~self.OE))
    _overflow_force_maxnorm_104 = (((overflow & self.RTZmode) | ((overflow & self.RPImode) & ex4_divsqrt_sign)) | ((overflow & self.RNImode) & (~ex4_divsqrt_sign)))
    overflow_force_maxnorm <= ((_overflow_force_maxnorm_104 & (~exx_hard_spec_case)) & (~self.OE))
    ex4_maxnorm_sign <= ex4_divsqrt_sign
    special_force_zero <= (((exx_b_INF & (~exx_sqrt_q[0])) | (exx_a_ZER & (~exx_sqrt_q[0]))) | (exx_b_ZER & exx_sqrt_q[0]))
    special_force_inf <= (((exx_a_INF & (~exx_sqrt_q[0])) | (exx_b_ZER & (~exx_sqrt_q[0]))) | (exx_b_INF & exx_sqrt_q[0]))
    ex4_force_36A <= ((sp_denorm_0x369roundup | underflow_force_36A) & (~(ex4_force_qnan | ex4_pass_nan)))
    ex4_force_zeroone <= (underflow_force_zeroone & (~(ex4_force_qnan | ex4_pass_nan)))
    _ex4_force_zero_105 = (((underflow_force_zero | special_force_zero) | sp_denorm_underflow_zero) | ex4_deno_force_zero)
    ex4_force_zero <= (_ex4_force_zero_105 & (~(ex4_force_qnan | ex4_pass_nan)))
    ex4_force_inf <= ((overflow_force_inf | special_force_inf) & (~(ex4_force_qnan | ex4_pass_nan)))
    ex4_force_maxnorm <= (overflow_force_maxnorm & (~(ex4_force_qnan | ex4_pass_nan)))
    ex4_force_maxnorm_dp <= (ex4_force_maxnorm & ex4_dp)
    ex4_force_maxnorm_sp <= (ex4_force_maxnorm & ex4_sp)
    _ex4_force_qnan_106 = ((((ex4_zero_div_zero | ex4_inf_div_inf) | ex4_sqrt_neg) | exx_b_SPunderflowZER) | exx_b_SPoverflowINF)
    ex4_force_qnan <= (_ex4_force_qnan_106 | ((exx_a_SPunderflowZER | exx_a_SPoverflowINF) & exx_div_q[0]))
    ex4_force <= ((((ex4_force_36A | ex4_force_zeroone) | ex4_force_zero) | ex4_force_maxnorm) | ex4_force_qnan)
    ex4_deno_force_zero <= (ex4_denormalizing_result_done & f_dcd_axucr0_deno)
    ex4_pass_a_nan <= (exx_a_NAN & (~exx_sqrt_q[0]))
    ex4_pass_b_nan <= (exx_b_NAN & (~ex4_pass_a_nan))
    ex4_pass_a_nan_sp <= (ex4_pass_a_nan & exx_sp)
    ex4_pass_b_nan_sp <= (ex4_pass_b_nan & exx_sp)
    ex4_pass_a_nan_dp <= (ex4_pass_a_nan & exx_dp)
    ex4_pass_b_nan_dp <= (ex4_pass_b_nan & exx_dp)
    ex4_a_snan <= ((exx_a_NAN & (~exx_a_fract_q[51])) & (~exx_sqrt_q[0]))
    ex4_b_snan <= (exx_b_NAN & (~exx_b_fract_q[51]))
    ex4_pass_nan <= (ex4_pass_a_nan | ex4_pass_b_nan)
    ex4_snan <= (ex4_a_snan | ex4_b_snan)
    _ex4_divsqrt_sign_special_107 = (((exx_a_sign_q & ex4_pass_a_nan) | (exx_b_sign_q & ex4_pass_b_nan)) | (ex4_divsqrt_sign & ex4_force_zero))
    _ex4_divsqrt_sign_special_108 = ((_ex4_divsqrt_sign_special_107 | (ex4_divsqrt_sign & ex4_force_zeroone)) | (ex4_divsqrt_sign & ex4_force_36A))
    _ex4_divsqrt_sign_special_109 = ((_ex4_divsqrt_sign_special_108 | (ex4_divsqrt_sign & ex4_force_inf)) | (ex4_divsqrt_sign & ex4_dnr_roundup_incexp))
    ex4_divsqrt_sign_special <= ((_ex4_divsqrt_sign_special_109 | (ex4_divsqrt_sign & ex4_roundup_incexp)) | (ex4_maxnorm_sign & ex4_force_maxnorm))
    _ex4_divsqrt_exp_special_110 = ((lit(0, width: 13) & ex4_force_zero.replicate(13)) | (lit(1, width: 13) & ex4_force_zeroone.replicate(13)))
    _ex4_divsqrt_exp_special_111 = (_ex4_divsqrt_exp_special_110 | (cat(lit(0, width: 2), ones[24..14]) & ex4_pass_nan.replicate(13)))
    _ex4_divsqrt_exp_special_112 = (_ex4_divsqrt_exp_special_111 | (cat(lit(0, width: 2), ones[24..14]) & ex4_force_qnan.replicate(13)))
    _ex4_divsqrt_exp_special_113 = (_ex4_divsqrt_exp_special_112 | (cat(lit(0, width: 2), ones[24..15], lit(0, width: 1)) & ex4_force_maxnorm_dp.replicate(13)))
    ex4_divsqrt_exp_special <= ((_ex4_divsqrt_exp_special_113 | (lit(0x36a, width: 13) & ex4_force_36A.replicate(13))) | (lit(0x47e, width: 13) & ex4_force_maxnorm_sp.replicate(13)))
    _ex4_divsqrt_fract_special_114 = ((lit(0, width: 53) & ex4_force_zero.replicate(53)) | (lit(1, width: 53) & ex4_force_zeroone.replicate(53)))
    _ex4_divsqrt_fract_special_115 = (_ex4_divsqrt_fract_special_114 | (lit(0x10000000000000, width: 53) & ex4_force_36A.replicate(53)))
    _ex4_divsqrt_fract_special_116 = (_ex4_divsqrt_fract_special_115 | (cat(lit(3, width: 2), zeros[54..4]) & ex4_force_qnan.replicate(53)))
    _ex4_divsqrt_fract_special_117 = (_ex4_divsqrt_fract_special_116 | (cat(lit(3, width: 2), exx_a_fract_q[50..29], zeros[32..4]) & ex4_pass_a_nan_sp.replicate(53)))
    _ex4_divsqrt_fract_special_118 = (_ex4_divsqrt_fract_special_117 | (cat(lit(3, width: 2), exx_b_fract_q[50..29], zeros[32..4]) & ex4_pass_b_nan_sp.replicate(53)))
    _ex4_divsqrt_fract_special_119 = (_ex4_divsqrt_fract_special_118 | (cat(lit(3, width: 2), exx_a_fract_q[50..0]) & ex4_pass_a_nan_dp.replicate(53)))
    _ex4_divsqrt_fract_special_120 = (_ex4_divsqrt_fract_special_119 | (cat(lit(3, width: 2), exx_b_fract_q[50..0]) & ex4_pass_b_nan_dp.replicate(53)))
    _ex4_divsqrt_fract_special_121 = (_ex4_divsqrt_fract_special_120 | (lit(0x1fffffffffffff, width: 53) & ex4_force_maxnorm_dp.replicate(53)))
    ex4_divsqrt_fract_special <= (_ex4_divsqrt_fract_special_121 | (lit(0x1fffffe0000000, width: 53) & ex4_force_maxnorm_sp.replicate(53)))
    ex4_divsqrt_sign <= (exx_a_sign_q ^ exx_b_sign_q)
    exx_divsqrt_sign_d <= ((ex4_divsqrt_sign & (~ex4_div_special_case)) | (ex4_divsqrt_sign_special & ex4_div_special_case))
    _ex4_divsqrt_exp_122 = ((exx_exp_addres & (ex4_divsqrt_done_q & (~ex4_denormalizing_result_done)).replicate(13)) | (exx_exp_addres & (ex4_denormalizing_result_done & ex4_sp).replicate(13)))
    ex4_divsqrt_exp <= (_ex4_divsqrt_exp_122 | (lit(1, width: 13) & (ex4_denormalizing_result_done & (~ex4_sp)).replicate(13)))
    exx_divsqrt_exp_d <= ex4_divsqrt_exp
    ex4_divsqrt_fract <= ex4_divsqrt_fract_p0[52..0]
    _exx_divsqrt_fract_d_123 = (ex3_divsqrt_remainder & ((ex3_divsqrt_done & (~ex4_denormalizing_result)) & (~ex4_start_a_denorm_result)).replicate(57))
    _exx_divsqrt_fract_d_124 = ((ex4_divsqrt_done_q & (~ex4_denormalizing_result)) & (~ex4_start_a_denorm_result)).replicate(57)
    _exx_divsqrt_fract_d_125 = (_exx_divsqrt_fract_d_123 | (cat(ex4_divsqrt_fract, lit(0, width: 4)) & _exx_divsqrt_fract_d_124))
    _exx_divsqrt_fract_d_126 = ((ex4_denormalizing_result_rounding & (~ex4_denormalizing_result_shifting)) & (~ex4_start_a_denorm_result))
    _exx_divsqrt_fract_d_127 = (_exx_divsqrt_fract_d_125 | (cat(ex4_divsqrt_fract_dnr[52..0], lit(0, width: 4)) & _exx_divsqrt_fract_d_126.replicate(57)))
    _exx_divsqrt_fract_d_128 = ((ex4_denormalizing_result_shifting & (~ex4_denormalizing_result_rounding)) & (~ex4_start_a_denorm_result))
    _exx_divsqrt_fract_d_129 = (_exx_divsqrt_fract_d_127 | (ex4_divsqrt_fract_shifted & _exx_divsqrt_fract_d_128.replicate(57)))
    _exx_divsqrt_fract_d_130 = (_exx_divsqrt_fract_d_129 | (ex4_divsqrt_fract_preround & ex4_start_denorm_result.replicate(57)))
    _exx_divsqrt_fract_d_131 = (cat(ex4_divsqrt_fract_preround[28..0], zeros[56..29]) & ex4_start_sp_denorm_result.replicate(57))
    exx_divsqrt_fract_d <= (_exx_divsqrt_fract_d_130 | _exx_divsqrt_fract_d_131)
    exx_divsqrt_v_suppress_d <= ((zezx | vevx) & (~exx_invalid_mixed_precision))
    ex3_rem_neg <= ex3_divsqrt_remainder[56]
    ex3_rem_neg_b <= (~ex3_divsqrt_remainder[56])
    _exy_exp_addres_p1_132 = ((exy_exp_addres_x0_p1 & exy_not_ueux_or_oeox.replicate(13)) | (exy_exp_addres_ux_p1 & exy_ueux.replicate(13)))
    exy_exp_addres_p1 <= (_exy_exp_addres_p1_132 | (exy_exp_addres_ox_p1 & exy_oeox.replicate(13)))
    _ex5_divsqrt_fract_d_133 = ((~(((ex5_div_special_case | ex5_force_inf) | ex5_round_up) | ex5_x_roundup_incexp)) | ex5_denormalizing_result_done)
    _ex5_divsqrt_fract_d_134 = ((exx_divsqrt_fract_q[56..4] & _ex5_divsqrt_fract_d_133.replicate(53)) | (ex5_divsqrt_fract_special & (ex5_div_special_case & (~ex5_force_inf)).replicate(53)))
    _ex5_divsqrt_fract_d_135 = (_ex5_divsqrt_fract_d_134 | (lit(0x10000000000000, width: 53) & ex5_x_roundup_incexp.replicate(53)))
    _ex5_divsqrt_fract_d_136 = (((~((ex5_div_special_case | ex5_force_inf) | ex5_x_roundup_incexp)) & ex5_round_up) & (~ex5_denormalizing_result_done))
    ex5_divsqrt_fract_d <= ((_ex5_divsqrt_fract_d_135 | (lit(0x10000000000000, width: 53) & ex5_force_inf.replicate(53))) | (ex5_divsqrt_fract_p1[52..0] & _ex5_divsqrt_fract_d_136.replicate(53)))
    _ex5_divsqrt_exp_d_137 = ((~ex5_denormalizing_result_done) & (~((ex5_div_special_case | ex5_force_inf) | ex5_x_roundup_incexp)))
    _ex5_divsqrt_exp_d_138 = (ex5_denormalizing_result_done & (~((ex5_div_special_case | ex5_force_inf) | ex5_x_roundup_incexp)))
    _ex5_divsqrt_exp_d_139 = ((exx_divsqrt_exp_q & _ex5_divsqrt_exp_d_137.replicate(13)) | (exx_divsqrt_exp_q & _ex5_divsqrt_exp_d_138.replicate(13)))
    _ex5_divsqrt_exp_d_140 = (_ex5_divsqrt_exp_d_139 | (exy_exp_addres_p1 & (ex5_x_roundup_incexp & (~ex5_force_inf)).replicate(13)))
    ex5_divsqrt_exp_d <= ((_ex5_divsqrt_exp_d_140 | (cat(lit(0, width: 2), ones[24..14]) & ex5_force_inf.replicate(13))) | (ex5_divsqrt_exp_special & (ex5_div_special_case & (~ex5_force_inf)).replicate(13)))
    ex4_divsqrt_done <= ((ex4_divsqrt_done_q | ex4_denormalizing_result_done) & (~ex4_start_a_denorm_result))
    f_dsq_ex6_divsqrt_record_v <= (exx_record_v_q & ex6_divsqrt_done)
    f_dsq_ex6_divsqrt_v_suppress <= exx_divsqrt_v_suppress_q
    f_dsq_ex5_divsqrt_itag <= exx_itag_q
    f_dsq_ex6_divsqrt_fpscr_addr <= exx_fpscr_addr_q
    f_dsq_ex6_divsqrt_instr_frt <= exx_instr_frt_q
    f_dsq_ex6_divsqrt_instr_tid <= exx_instr_tid_q
    f_dsq_ex6_divsqrt_cr_bf <= exx_cr_bf_q
    f_dsq_ex6_divsqrt_sign <= exx_divsqrt_sign_q
    f_dsq_ex6_divsqrt_exp <= ex6_divsqrt_exp_q
    f_dsq_ex6_divsqrt_fract <= ex6_divsqrt_fract_q
    f_dsq_ex6_divsqrt_flag_fpscr <= exx_divsqrt_flag_fpscr_q
    f_dsq_debug <= f_dsq_debug_q
    ex1_div_ctr_lat_scin <= cat(ex1_div_ctr_lat_scout[17..0], f_dsq_si)
    ex3_div_hangcounter_lat_scin <= cat(ex3_div_hangcounter_lat_scout[6..0], ex1_div_ctr_lat_scout[18])
    ex2_div_b_stage_lat_scin <= cat(ex2_div_b_stage_lat_scout[69..0], ex3_div_hangcounter_lat_scout[7])
    ex2_div_exp_lat_scin <= cat(ex2_div_exp_lat_scout[50..0], ex2_div_b_stage_lat_scout[70])
    ex2_div_a_stage_lat_scin <= cat(ex2_div_a_stage_lat_scout[69..0], ex2_div_exp_lat_scout[51])
    ex1_div_instr_lat_scin <= cat(ex1_div_instr_lat_scout[13..0], ex2_div_a_stage_lat_scout[70])
    ex2_div_instr_lat_scin <= cat(ex2_div_instr_lat_scout[4..0], ex1_div_instr_lat_scout[14])
    ex2_itag_lat_scin <= cat(ex2_itag_lat_scout[7..0], ex2_div_instr_lat_scout[5])
    ex2_fpscr_addr_lat_scin <= cat(ex2_fpscr_addr_lat_scout[26..0], ex2_itag_lat_scout[8])
    exx_div_denorm_lat_scin <= cat(exx_div_denorm_lat_scout[25..0], ex2_fpscr_addr_lat_scout[27])
    ex3_div_PR_sumcarry_lat_scin <= cat(ex3_div_PR_sumcarry_lat_scout[112..0], exx_div_denorm_lat_scout[26])
    ex3_div_PR_sum4carry4_lat_scin <= cat(ex3_div_PR_sum4carry4_lat_scout[6..0], ex3_div_PR_sumcarry_lat_scout[113])
    ex3_div_Q_QM_lat_scin <= cat(ex3_div_Q_QM_lat_scout[112..0], ex3_div_PR_sum4carry4_lat_scout[7])
    ex3_div_bQ_QM_lat_scin <= cat(ex3_div_bQ_QM_lat_scout[112..0], ex3_div_Q_QM_lat_scout[113])
    ex3_sqrt_bitmask_lat_scin <= cat(ex3_sqrt_bitmask_lat_scout[166..0], ex3_div_bQ_QM_lat_scout[113])
    ex3_denom_lat_scin <= cat(ex3_denom_lat_scout[54..0], ex3_sqrt_bitmask_lat_scout[167])
    ex5_div_result_lat_scin <= cat(ex5_div_result_lat_scout[94..0], ex3_denom_lat_scout[55])
    ex6_div_result_lat_scin <= cat(ex6_div_result_lat_scout[64..0], ex5_div_result_lat_scout[95])
    ex5_special_case_lat_scin <= cat(ex5_special_case_lat_scout[161..0], ex6_div_result_lat_scout[65])
    ex5_div_done_lat_scin <= cat(ex5_div_done_lat_scout[2..0], ex5_special_case_lat_scout[162])
    act_si <= cat(act_so[6..0], ex5_div_done_lat_scout[3])
    f_dsq_debug_lat_scin <= cat(f_dsq_debug_lat_scout[62..0], act_so[7])
    f_dsq_so <= f_dsq_debug_lat_scout[63]
    act_lat_act <= lit(1, width: 1)
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_din <= cat(
      exx_running_act_d, lit(0, width: 1), ex0_act, ex1_act, ex2_act, ex3_act, n_flush_d,
      lit(0, width: 1)
    )
    n_flush <= act_lat_dout[1]
    ex4_act <= act_lat_dout[2]
    ex3_act <= act_lat_dout[3]
    ex2_act <= act_lat_dout[4]
    ex1_act <= act_lat_dout[5]
    exx_running_act_q <= act_lat_dout[7]
    ex1_div_instr_lat_act <= lit(1, width: 1)
    ex1_div_instr_lat_d_mode <= lit(1, width: 1)
    ex1_div_instr_lat_din <= cat(
      ex0_div, ex0_divs, ex0_sqrt, ex0_sqrts, ex0_record_v, ex0_op_cyc_count_din, ex4_anydivsqrt,
      ex5_anydivsqrt
    )
    ex6_anydivsqrt <= ex1_div_instr_lat_dout[0]
    ex5_anydivsqrt <= ex1_div_instr_lat_dout[1]
    ex1_op_cyc_count <= ex1_div_instr_lat_dout[9..2]
    ex1_record_v <= ex1_div_instr_lat_dout[10]
    ex1_sqrts_dout <= ex1_div_instr_lat_dout[11]
    ex1_sqrt_dout <= ex1_div_instr_lat_dout[12]
    ex1_divs_dout <= ex1_div_instr_lat_dout[13]
    ex1_div_dout <= ex1_div_instr_lat_dout[14]
    ex2_div_instr_lat_act <= lit(1, width: 1)
    ex2_div_instr_lat_d_mode <= lit(1, width: 1)
    ex2_div_instr_lat_din <= cat(ex1_div, ex1_divs, ex1_sqrt, ex1_sqrts, ex1_record_v, ex1_anydivsqrt)
    ex2_anydivsqrt <= ex2_div_instr_lat_dout[0]
    ex2_record_v <= ex2_div_instr_lat_dout[1]
    ex2_sqrts <= ex2_div_instr_lat_dout[2]
    ex2_sqrt <= ex2_div_instr_lat_dout[3]
    ex2_divs <= ex2_div_instr_lat_dout[4]
    ex2_div <= ex2_div_instr_lat_dout[5]
    ex2_div_itag_lat_act <= lit(1, width: 1)
    ex2_div_itag_lat_d_mode <= lit(1, width: 1)
    ex2_div_itag_lat_din <= cat(ex1_itag_din, ex2_anydivsqrt, ex3_anydivsqrt)
    ex4_anydivsqrt <= ex2_div_itag_lat_dout[0]
    ex3_anydivsqrt <= ex2_div_itag_lat_dout[1]
    exx_itag_q <= ex2_div_itag_lat_dout[8..2]
    ex2_div_fpscr_addr_cr_bf_lat_act <= lit(1, width: 1)
    ex2_div_fpscr_addr_cr_bf_lat_d_mode <= lit(1, width: 1)
    ex2_div_fpscr_addr_cr_bf_lat_din <= cat(ex1_fpscr_addr_din, ex1_cr_bf_din, ex1_instr_frt_din, ex1_instr_tid_din, exx_fpscr_din)
    exx_fpscr_q <= ex2_div_fpscr_addr_cr_bf_lat_dout[6..0]
    exx_instr_tid_q <= ex2_div_fpscr_addr_cr_bf_lat_dout[10..7]
    exx_instr_frt_q <= ex2_div_fpscr_addr_cr_bf_lat_dout[16..11]
    exx_cr_bf_q <= ex2_div_fpscr_addr_cr_bf_lat_dout[21..17]
    exx_fpscr_addr_q <= ex2_div_fpscr_addr_cr_bf_lat_dout[27..22]
    ex2_div_a_stage_lat_d_mode <= lit(1, width: 1)
    ex2_div_a_stage_lat_din <= cat(
      exx_a_sign_d, exx_a_biased_13exp_d, exx_a_fract_d, exx_a_zero_d, exx_a_expo_max_d,
      exx_a_frac_zero_d, exx_a_SPunderflow_zero_d, exx_a_SPoverflow_expo_max_d
    )
    exx_a_SPoverflow_expo_max_q <= ex2_div_a_stage_lat_dout[0]
    exx_a_SPunderflow_zero_q <= ex2_div_a_stage_lat_dout[1]
    exx_a_frac_zero_q <= ex2_div_a_stage_lat_dout[2]
    exx_a_expo_max_q <= ex2_div_a_stage_lat_dout[3]
    exx_a_zero_q <= ex2_div_a_stage_lat_dout[4]
    exx_a_fract_q <= ex2_div_a_stage_lat_dout[56..5]
    exx_a_biased_13exp_q <= ex2_div_a_stage_lat_dout[69..57]
    exx_a_sign_q <= ex2_div_a_stage_lat_dout[70]
    ex2_div_b_stage_lat_d_mode <= lit(1, width: 1)
    ex2_div_b_stage_lat_din <= cat(
      exx_b_sign_d, exx_b_biased_13exp_d, exx_b_fract_d, exx_b_zero_d, exx_b_expo_max_d,
      exx_b_frac_zero_d, exx_b_SPunderflow_zero_d, exx_b_SPoverflow_expo_max_d
    )
    exx_b_SPoverflow_expo_max_q <= ex2_div_b_stage_lat_dout[0]
    exx_b_SPunderflow_zero_q <= ex2_div_b_stage_lat_dout[1]
    exx_b_frac_zero_q <= ex2_div_b_stage_lat_dout[2]
    exx_b_expo_max_q <= ex2_div_b_stage_lat_dout[3]
    exx_b_zero_q <= ex2_div_b_stage_lat_dout[4]
    exx_b_fract_q <= ex2_div_b_stage_lat_dout[56..5]
    exx_b_biased_13exp_q <= ex2_div_b_stage_lat_dout[69..57]
    exx_b_sign_q <= ex2_div_b_stage_lat_dout[70]
    ex2_div_exp_lat_d_mode <= lit(1, width: 1)
    ex2_div_exp_lat_din <= cat(exx_b_ubexp, exx_exp_addres_div_x0, exx_exp_addres_sqrt_x0, exy_exp_addres_div_x0_m1)
    exz_exp_addres_div_x0_m1 <= ex2_div_exp_lat_dout[12..0]
    exy_exp_addres_sqrt_x0 <= ex2_div_exp_lat_dout[25..13]
    exy_exp_addres_div_x0 <= ex2_div_exp_lat_dout[38..26]
    exy_b_ubexp <= ex2_div_exp_lat_dout[51..39]
    ex3_div_hangcounter_lat_act <= lit(1, width: 1)
    ex3_div_hangcounter_lat_d_mode <= lit(1, width: 1)
    ex3_hangcounter_q <= ex3_div_hangcounter_lat_dout
    ex1_div_ctr_lat_act <= lit(1, width: 1)
    ex1_div_ctr_lat_d_mode <= lit(1, width: 1)
    ex1_div_ctr_lat_din <= cat(
      ex1_cycles_d, ex1_divsqrt_running_d, exx_single_precision_d, exx_sqrt_d, exx_sqrt_d, exx_sqrt_d,
      exx_sqrt_d, exx_div_d, exx_div_d, exx_div_d, exx_div_d, exx_record_v_din
    )
    exx_record_v_q <= ex1_div_ctr_lat_dout[0]
    exx_div_q <= ex1_div_ctr_lat_dout[4..1]
    exx_sqrt_q <= ex1_div_ctr_lat_dout[8..5]
    exx_single_precision_q <= ex1_div_ctr_lat_dout[9]
    exx_divsqrt_running_q <= ex1_div_ctr_lat_dout[10]
    ex2_cycles_q <= ex1_div_ctr_lat_dout[18..11]
    ex3_div_PR_sumcarry_lat_d_mode <= lit(1, width: 1)
    ex3_div_PR_sumcarry_lat_din <= cat(exx_PR_sum_d, exx_PR_carry_d)
    exx_PR_carry_q <= ex3_div_PR_sumcarry_lat_dout[56..0]
    exx_PR_sum_q <= ex3_div_PR_sumcarry_lat_dout[113..57]
    ex3_div_PR_sum4carry4_lat_act <= lit(1, width: 1)
    ex3_div_PR_sum4carry4_lat_d_mode <= lit(1, width: 1)
    ex3_div_PR_sum4carry4_lat_din <= cat(exx_PR_sum_d[56..53], exx_PR_carry_d[56..53])
    exx_PR_carry4_q <= ex3_div_PR_sum4carry4_lat_dout[3..0]
    exx_PR_sum4_q <= ex3_div_PR_sum4carry4_lat_dout[7..4]
    ex3_div_Q_QM_lat_d_mode <= lit(1, width: 1)
    ex3_div_Q_QM_lat_din <= cat(exx_Q_d, exx_QM_d)
    exx_QM_q <= ex3_div_Q_QM_lat_dout[56..0]
    exx_Q_q <= ex3_div_Q_QM_lat_dout[113..57]
    ex3_div_bQ_QM_lat_d_mode <= lit(1, width: 1)
    ex3_div_bQ_QM_lat_din <= cat(exx_bQ_d, exx_bQM_d)
    exx_bQM_q <= ex3_div_bQ_QM_lat_dout[56..0]
    exx_bQ_q <= ex3_div_bQ_QM_lat_dout[113..57]
    ex3_sqrt_bitmask_lat_d_mode <= lit(1, width: 1)
    ex3_sqrt_bitmask_lat_din <= cat(exx_sqrt_newbitmask_din, exx_sqrt_Qbitmask_din, exx_sqrt_QMbitmask_din)
    exx_sqrt_QMbitmask_q <= ex3_sqrt_bitmask_lat_dout[55..0]
    exx_sqrt_Qbitmask_q <= ex3_sqrt_bitmask_lat_dout[111..56]
    exx_sqrt_newbitmask_q <= ex3_sqrt_bitmask_lat_dout[167..112]
    ex3_div_denom_lat_d_mode <= lit(1, width: 1)
    self.DIVSQRT_XOR2_exx_lev0_div_csaout_sum_a <= cat(exx_lev0_selneg, exx_denomQ_lev0)
    lev1_div_add4_x <= exx_lev1_div_csaout_sum[56..53]
    lev1_div_add4_y <= exx_lev1_div_csaout_carryout[55..52]
    lev1_sqrt_add4_x <= exx_lev1_sqrt_csaout_sum[56..53]
    lev1_sqrt_add4_y <= exx_lev1_sqrt_csaout_carryout[55..52]
    lev2_add4_x <= exx_lev2_csaout_sum[56..53]
    lev2_add4_y <= exx_lev2_csaout_carryout[55..52]
    lev3_div_add4_x <= exx_lev3_div_csaout_sum[56..53]
    lev3_div_add4_y <= exx_lev3_div_csaout_carryout[55..52]
    lev3_sqrt_add4_x <= exx_lev3_sqrt_csaout_sum[56..53]
    lev3_sqrt_add4_y <= exx_lev3_sqrt_csaout_carryout[55..52]
    self.DIVSQRT_XOR2_exx_lev22_csaout_sum_div_a <= cat(exx_lev22_selneg, exx_denomQ_lev22_div)
    self.DIVSQRT_XOR2_exx_lev22_csaout_sum_sqrt_a <= cat(exx_lev22_selneg, exx_denomQ_lev22_sqrt)
    ex4_div_done_lat_act <= lit(1, width: 1)
    ex4_div_done_lat_d_mode <= lit(1, width: 1)
    ex4_div_done_lat_din <= cat(ex2_divsqrt_done_din, ex3_divsqrt_done_din, ex4_divsqrt_done_din, ex5_divsqrt_done_din)
    ex6_divsqrt_done <= ex4_div_done_lat_dout[0]
    ex5_divsqrt_done <= ex4_div_done_lat_dout[1]
    ex4_divsqrt_done_q <= ex4_div_done_lat_dout[2]
    ex3_divsqrt_done <= ex4_div_done_lat_dout[3]
    exx_div_denorm_lat_act <= lit(1, width: 1)
    exx_div_denorm_lat_d_mode <= lit(1, width: 1)
    exx_div_denorm_lat_din <= cat(
      denorm_sticky_sp_din, ex4_norm_shl1_d, denorm_res_shiftoff_din, denorm_sticky_din,
      denorm_count_din, denorm_shift_amt_din, sp_denorm_shift_amt_din, ex3_norm_shl1,
      ex4_div_special_case, ex4_round_up, ex4_denormalizing_result_done_din, ex4_force_inf
    )
    ex5_force_inf <= exx_div_denorm_lat_dout[0]
    ex5_denormalizing_result_done <= exx_div_denorm_lat_dout[1]
    ex5_round_up <= exx_div_denorm_lat_dout[2]
    ex5_div_special_case <= exx_div_denorm_lat_dout[3]
    ex4_norm_shl1 <= exx_div_denorm_lat_dout[4]
    sp_denorm_shift_amt_q <= exx_div_denorm_lat_dout[10..5]
    denorm_shift_amt_q <= exx_div_denorm_lat_dout[16..11]
    denorm_count_q <= exx_div_denorm_lat_dout[22..17]
    denorm_sticky_q <= exx_div_denorm_lat_dout[23]
    denorm_res_shiftoff_q <= exx_div_denorm_lat_dout[24]
    ex4_norm_shl1_q <= exx_div_denorm_lat_dout[25]
    denorm_sticky_sp_q <= exx_div_denorm_lat_dout[26]
    ex5_div_result_lat_d_mode <= lit(1, width: 1)
    ex5_div_result_lat_din <= cat(
      exx_divsqrt_sign_d, exx_divsqrt_exp_d, exx_divsqrt_fract_d, exx_divsqrt_flag_fpscr_d,
      exx_divsqrt_v_suppress_d, ex3_rem_neg, ex3_rem_neg, ex3_rem_neg, ex3_rem_neg, ex3_rem_neg_b,
      ex3_rem_neg_b, ex3_rem_neg_b, ex3_rem_neg_b
    )
    exx_divsqrt_v_suppress_q <= ex5_div_result_lat_dout[8]
    exx_divsqrt_flag_fpscr_q <= ex5_div_result_lat_dout[24..9]
    exx_divsqrt_fract_q <= ex5_div_result_lat_dout[81..25]
    exx_divsqrt_exp_q <= ex5_div_result_lat_dout[94..82]
    exx_divsqrt_sign_q <= ex5_div_result_lat_dout[95]
    ex5_special_case_lat_d_mode <= lit(1, width: 1)
    ex5_special_case_lat_din <= cat(
      ex4_divsqrt_fract_special, ex4_divsqrt_fract_p1, ex4_divsqrt_exp_special, exx_exp_addres_x0_p1,
      exx_exp_addres_ux_p1, exx_exp_addres_ox_p1, ueux, oeox, not_ueux_or_oeox, ex4_x_roundup_incexp
    )
    ex5_x_roundup_incexp <= ex5_special_case_lat_dout[0]
    exy_not_ueux_or_oeox <= ex5_special_case_lat_dout[1]
    exy_oeox <= ex5_special_case_lat_dout[2]
    exy_ueux <= ex5_special_case_lat_dout[3]
    exy_exp_addres_ox_p1 <= ex5_special_case_lat_dout[16..4]
    exy_exp_addres_ux_p1 <= ex5_special_case_lat_dout[29..17]
    exy_exp_addres_x0_p1 <= ex5_special_case_lat_dout[42..30]
    ex5_divsqrt_exp_special <= ex5_special_case_lat_dout[55..43]
    ex5_divsqrt_fract_p1 <= ex5_special_case_lat_dout[109..56]
    ex5_divsqrt_fract_special <= ex5_special_case_lat_dout[162..110]
    ex6_div_result_lat_act <= lit(1, width: 1)
    ex6_div_result_lat_d_mode <= lit(1, width: 1)
    ex6_div_result_lat_din <= cat(ex5_divsqrt_fract_d, ex5_divsqrt_exp_d)
    ex6_divsqrt_exp_q <= ex6_div_result_lat_dout[12..0]
    ex6_divsqrt_fract_q <= ex6_div_result_lat_dout[65..13]
    f_dsq_debug_lat_act <= lit(1, width: 1)
    f_dsq_debug_lat_d_mode <= lit(1, width: 1)
    act_spare_unused_0_0 <= act_lat_dout[0]
    act_spare_unused_2_2 <= act_lat_dout[6]
    act_spare_unused <= cat(lit(0, width: 1), act_spare_unused_2_2, lit(0, width: 1), act_spare_unused_0_0)
    ex1_instr_tid_din_3_2 <= (((f_dcd_ex1_instr_tid[3..2] & tid_init) | (exx_instr_tid_q[3..2] & tid_hold)) | (lit(0, width: 2) & tid_clear))
    ex1_instr_tid_din <= cat(ex1_instr_tid_din_3_2, lit(0, width: 2))
    spare_unused_2_2 <= ex5_divsqrt_fract_p1[53]
    spare_unused_69_3 <= ex4_spdenorm_mask_round_shifted_00to48[66..0]
    spare_unused_136_70 <= ex4_spdenorm_mask_guard_shifted_00to48[66..0]
    spare_unused_203_137 <= ex4_spdenorm_mask_lsb_shifted_00to48[66..0]
    spare_unused_266_204 <= ex4_spdenorm_mask_shifted_00to48[62..0]
    spare_unused_282_270 <= denorm_exp_addres_sp[12..0]
    spare_unused_283_283 <= denorm_exp_addres[0]
    spare_unused_338_286 <= ex4_divsqrt_fract_rounded[52..0]
    spare_unused_339_339 <= exx_lev22_csaout_carryout_sqrt[56]
    spare_unused_340_340 <= exx_lev22_csaout_carryout_div[56]
    spare_unused_341_341 <= exx_lev0_csaoutsh_sum[56]
    spare_unused_395_345 <= exx_lev3_sqrt_csaout_sum[50..0]
    spare_unused_396_396 <= exx_lev3_sqrt_csaout_sum[52]
    spare_unused_447_397 <= exx_lev3_div_csaout_sum[50..0]
    spare_unused_448_448 <= exx_lev3_div_csaout_sum[52]
    spare_unused_499_449 <= cat(exx_lev3_sqrt_csaout_carryout[49..0], lit(0, width: 1))
    spare_unused_500_500 <= exx_lev3_sqrt_csaout_carryout[51]
    spare_unused_551_501 <= cat(exx_lev3_div_csaout_carryout[49..0], lit(0, width: 1))
    spare_unused_552_552 <= exx_lev3_div_csaout_carryout[51]
    spare_unused_553_553 <= exx_lev3_sqrt_csaout_carryout[56]
    spare_unused_554_554 <= exx_lev3_div_csaout_carryout[56]
    spare_unused_605_555 <= cat(exx_lev2_csaout_carryout[49..0], lit(0, width: 1))
    spare_unused_606_606 <= exx_lev2_csaout_carryout[51]
    spare_unused_607_607 <= exx_lev2_csaout_carryout[56]
    spare_unused_658_608 <= exx_lev2_csaout_sum[50..0]
    spare_unused_659_659 <= exx_lev2_csaout_sum[52]
    spare_unused_712_662 <= exx_lev1_sqrt_csaout_sum[50..0]
    spare_unused_713_713 <= exx_lev1_sqrt_csaout_sum[52]
    spare_unused_764_714 <= exx_lev1_div_csaout_sum[50..0]
    spare_unused_765_765 <= exx_lev1_div_csaout_sum[52]
    spare_unused_816_766 <= cat(exx_lev1_sqrt_csaout_carryout[49..0], lit(1, width: 1))
    spare_unused_817_817 <= exx_lev1_sqrt_csaout_carryout[51]
    spare_unused_868_818 <= cat(exx_lev1_div_csaout_carryout[49..0], lit(1, width: 1))
    spare_unused_869_869 <= exx_lev1_div_csaout_carryout[51]
    spare_unused_870_870 <= exx_lev1_sqrt_csaout_carryout[56]
    spare_unused_871_871 <= exx_lev1_div_csaout_carryout[56]
    spare_unused_872_872 <= exx_lev0_csaout_carryout[55]
    spare_unused_874_874 <= exx_lev0_csaout_carryout[56]
    spare_unused_875_875 <= exx_bQM_q_t[0]
    spare_unused_876_876 <= exx_bQ_q_t[0]
    spare_unused_877_877 <= exx_QMin_lev0[56]
    spare_unused_878_878 <= exx_Qin_lev0[56]
    spare_unused <= cat(
      self.XE, self.HW165073_hit, spare_unused_878_878, spare_unused_877_877, spare_unused_876_876,
      spare_unused_875_875, spare_unused_874_874, fpu_enable, spare_unused_872_872,
      spare_unused_871_871, spare_unused_870_870, spare_unused_869_869, spare_unused_868_818,
      spare_unused_817_817, spare_unused_816_766, spare_unused_765_765, spare_unused_764_714,
      spare_unused_713_713, spare_unused_712_662, exx_q_bit1, exx_nq_bit1, spare_unused_659_659,
      spare_unused_658_608, spare_unused_607_607, spare_unused_606_606, spare_unused_605_555,
      spare_unused_554_554, spare_unused_553_553, spare_unused_552_552, spare_unused_551_501,
      spare_unused_500_500, spare_unused_499_449, spare_unused_448_448, spare_unused_447_397,
      spare_unused_396_396, spare_unused_395_345, exx_q_bit3, exx_nq_bit3, exx_nq_bit22,
      spare_unused_341_341, spare_unused_340_340, spare_unused_339_339, spare_unused_338_286,
      ex4_incexp_to_overflow, ex4_norm_shl1_test, spare_unused_283_283, spare_unused_282_270,
      ex4_divsqrt_denorm_hold, dnsp_lv3sh10, dnsp_lv3sh11, spare_unused_266_204, spare_unused_203_137,
      spare_unused_136_70, spare_unused_69_3, spare_unused_2_2, ex4_act, ex2_record_v
    )
    ex4_rem_neg_buf_13_0 <= ex4_rem_neg_0_0.replicate(14)
    ex4_rem_neg_buf_27_14 <= ex4_rem_neg_1_1.replicate(14)
    ex4_rem_neg_buf_41_28 <= ex4_rem_neg_2_2.replicate(14)
    ex4_rem_neg_buf_56_42 <= ex4_rem_neg_3_3.replicate(15)
    ex4_rem_neg_buf <= cat(ex4_rem_neg_buf_56_42, ex4_rem_neg_buf_41_28, ex4_rem_neg_buf_27_14, ex4_rem_neg_buf_13_0)
    ex4_rem_neg_buf_b_13_0 <= ex4_rem_neg_b_0_0.replicate(14)
    ex4_rem_neg_buf_b_27_14 <= ex4_rem_neg_b_1_1.replicate(14)
    ex4_rem_neg_buf_b_41_28 <= ex4_rem_neg_b_2_2.replicate(14)
    ex4_rem_neg_buf_b_56_42 <= ex4_rem_neg_b_3_3.replicate(15)
    ex4_rem_neg_buf_b <= cat(
      ex4_rem_neg_buf_b_56_42, ex4_rem_neg_buf_b_41_28, ex4_rem_neg_buf_b_27_14,
      ex4_rem_neg_buf_b_13_0
    )
    exx_divsqrt_flag_fpscr_d_1_1 <= (ex4_force_qnan | ex4_pass_nan)
    exx_divsqrt_flag_fpscr_d_2_2 <= ((ex4_sqrt_neg & (~exx_b_SPunderflow_zero_q)) & (~exx_b_SPoverflow_expo_max_q))
    _exx_divsqrt_flag_fpscr_d_5_5_141 = (((ex4_denormalizing_result_done & ((~exx_divsqrt_fract_d[56]) & exx_dp)) | underflow_sp_denorm) & (~sp_denorm_0x380roundup))
    exx_divsqrt_flag_fpscr_d_5_5 <= (((_exx_divsqrt_flag_fpscr_d_5_5_141 | ex4_force_zeroone) | ex4_force_36A) & (~ex4_deno_force_zero))
    exx_divsqrt_flag_fpscr_d_7_7 <= ((ex4_force_zero | ex4_denorm_res_shiftoff_zero) & (~(ex4_pass_nan | ex4_force_qnan)))
    exx_divsqrt_flag_fpscr_d_8_8 <= (((~exx_divsqrt_sign_d) & (~ex4_force_zero)) & (~(ex4_pass_nan | ex4_force_qnan)))
    _exx_divsqrt_flag_fpscr_d_10_10_142 = (((ex4_rem_nonzero_fi | (overflow & (~self.OE))) | (underflow_fi & (~self.UE))) & (~exx_hard_spec_case))
    exx_divsqrt_flag_fpscr_d_10_10 <= (_exx_divsqrt_flag_fpscr_d_10_10_142 & (~ex4_deno_force_zero))
    _exx_divsqrt_flag_fpscr_d_11_11_143 = ((((ex4_round_up & (~(underflow & (~self.UE)))) | ex4_force_zeroone) | ex4_force_36A) & (~ex4_denormalizing_result_done))
    _exx_divsqrt_flag_fpscr_d_11_11_144 = (((ex4_round_up_dnr & exx_dp) | (ex4_round_up_dnr_sp & exx_sp)) & ex4_denormalizing_result_done)
    _exx_divsqrt_flag_fpscr_d_11_11_145 = ((_exx_divsqrt_flag_fpscr_d_11_11_143 | _exx_divsqrt_flag_fpscr_d_11_11_144) | (overflow & (~self.OE)))
    exx_divsqrt_flag_fpscr_d_11_11 <= ((_exx_divsqrt_flag_fpscr_d_11_11_145 & (~exx_hard_spec_case)) & (~ex4_deno_force_zero))
    exx_divsqrt_flag_fpscr_d_12_12 <= ((ex4_rem_nonzero_fi & (~exx_hard_spec_case)) & (~ex4_deno_force_zero))
    exx_divsqrt_flag_fpscr_d_14_14 <= ((underflow_fi & (~exx_hard_spec_case)) & (~ex4_deno_force_zero))
    exx_divsqrt_flag_fpscr_d_15_15 <= (overflow & (~exx_hard_spec_case))
    exx_divsqrt_flag_fpscr_d <= cat(
      exx_divsqrt_flag_fpscr_d_15_15, exx_divsqrt_flag_fpscr_d_14_14, ex4_div_by_zero_zx,
      exx_divsqrt_flag_fpscr_d_12_12, exx_divsqrt_flag_fpscr_d_11_11, exx_divsqrt_flag_fpscr_d_10_10,
      exx_divsqrt_sign_d, exx_divsqrt_flag_fpscr_d_8_8, exx_divsqrt_flag_fpscr_d_7_7, ex4_force_inf,
      exx_divsqrt_flag_fpscr_d_5_5, ex4_inf_div_inf, ex4_zero_div_zero, exx_divsqrt_flag_fpscr_d_2_2,
      exx_divsqrt_flag_fpscr_d_1_1, ex4_snan
    )
    f_dsq_ex5_divsqrt_v_0_0 <= (ex5_divsqrt_done & exx_instr_tid_q[2])
    f_dsq_ex5_divsqrt_v_1_1 <= (ex5_divsqrt_done & exx_instr_tid_q[3])
    f_dsq_ex5_divsqrt_v <= cat(f_dsq_ex5_divsqrt_v_1_1, f_dsq_ex5_divsqrt_v_0_0)
    f_dsq_ex6_divsqrt_v_0_0 <= (ex6_divsqrt_done & exx_instr_tid_q[2])
    f_dsq_ex6_divsqrt_v_1_1 <= (ex6_divsqrt_done & exx_instr_tid_q[3])
    f_dsq_ex6_divsqrt_v <= cat(f_dsq_ex6_divsqrt_v_1_1, f_dsq_ex6_divsqrt_v_0_0)
    f_dsq_debug_din_34_0 <= exx_Q_q[34..0]
    f_dsq_debug_din_36_36 <= exx_sum4[0]
    f_dsq_debug_din_37_37 <= exx_sum4[1]
    f_dsq_debug_din_38_38 <= exx_sum4[2]
    f_dsq_debug_din_39_39 <= exx_sum4[3]
    f_dsq_debug_din_44_44 <= ex2_cycles_q[0]
    f_dsq_debug_din_45_45 <= ex2_cycles_q[1]
    f_dsq_debug_din_46_46 <= ex2_cycles_q[2]
    f_dsq_debug_din_47_47 <= ex2_cycles_q[3]
    f_dsq_debug_din_48_48 <= ex2_cycles_q[4]
    f_dsq_debug_din_49_49 <= ex2_cycles_q[5]
    f_dsq_debug_din_50_50 <= ex2_cycles_q[6]
    f_dsq_debug_din_51_51 <= ex2_cycles_q[7]
    f_dsq_debug_din <= cat(
      ex1_cycles_init, ex1_cycles_hold, ex1_divsqrt_done, ex2_divsqrt_done, ex3_divsqrt_done,
      ex4_divsqrt_done, ex5_divsqrt_done, ex6_divsqrt_done, ex1_cycles_clear, exx_divsqrt_running_q,
      exx_running_act_q, ex1_sqrt, f_dsq_debug_din_51_51, f_dsq_debug_din_50_50,
      f_dsq_debug_din_49_49, f_dsq_debug_din_48_48, f_dsq_debug_din_47_47, f_dsq_debug_din_46_46,
      f_dsq_debug_din_45_45, f_dsq_debug_din_44_44, ex1_cycles_hold, ex1_cycles_init,
      exx_single_precision_d, exx_sqrt_d, f_dsq_debug_din_39_39, f_dsq_debug_din_38_38,
      f_dsq_debug_din_37_37, f_dsq_debug_din_36_36, exx_q_bit0_cin, f_dsq_debug_din_34_0
    )
    ex4_rem_neg_b_0_0 <= ex5_div_result_lat_dout[0]
    ex4_rem_neg_b_1_1 <= ex5_div_result_lat_dout[1]
    ex4_rem_neg_b_2_2 <= ex5_div_result_lat_dout[2]
    ex4_rem_neg_b_3_3 <= ex5_div_result_lat_dout[3]
    ex4_rem_neg_b <= cat(ex4_rem_neg_b_3_3, ex4_rem_neg_b_2_2, ex4_rem_neg_b_1_1, ex4_rem_neg_b_0_0)
    ex4_rem_neg_0_0 <= ex5_div_result_lat_dout[4]
    ex4_rem_neg_1_1 <= ex5_div_result_lat_dout[5]
    ex4_rem_neg_2_2 <= ex5_div_result_lat_dout[6]
    ex4_rem_neg_3_3 <= ex5_div_result_lat_dout[7]
    ex4_rem_neg <= cat(ex4_rem_neg_3_3, ex4_rem_neg_2_2, ex4_rem_neg_1_1, ex4_rem_neg_0_0)
  end
end
