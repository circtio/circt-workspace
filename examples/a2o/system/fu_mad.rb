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

# dev/verilog/work/fu_mad.v:33 (fixed configuration)
class FuMad < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_mad"
  end

  input :clk
  input :rst
  input :f_dcd_ex7_cancel
  input :f_dcd_ex1_bypsel_a_res0
  input :f_dcd_ex1_bypsel_a_res1
  input :f_dcd_ex1_bypsel_a_res2
  input :f_dcd_ex1_bypsel_a_load0
  input :f_dcd_ex1_bypsel_a_load1
  input :f_dcd_ex1_bypsel_a_load2
  input :f_dcd_ex1_bypsel_a_reload0
  input :f_dcd_ex1_bypsel_a_reload1
  input :f_dcd_ex1_bypsel_a_reload2
  input :f_dcd_ex1_bypsel_b_res0
  input :f_dcd_ex1_bypsel_b_res1
  input :f_dcd_ex1_bypsel_b_res2
  input :f_dcd_ex1_bypsel_b_load0
  input :f_dcd_ex1_bypsel_b_load1
  input :f_dcd_ex1_bypsel_b_load2
  input :f_dcd_ex1_bypsel_b_reload0
  input :f_dcd_ex1_bypsel_b_reload1
  input :f_dcd_ex1_bypsel_b_reload2
  input :f_dcd_ex1_bypsel_c_res0
  input :f_dcd_ex1_bypsel_c_res1
  input :f_dcd_ex1_bypsel_c_res2
  input :f_dcd_ex1_bypsel_c_load0
  input :f_dcd_ex1_bypsel_c_load1
  input :f_dcd_ex1_bypsel_c_load2
  input :f_dcd_ex1_bypsel_c_reload0
  input :f_dcd_ex1_bypsel_c_reload1
  input :f_dcd_ex1_bypsel_c_reload2
  input :f_dcd_ex1_bypsel_s_res0
  input :f_dcd_ex1_bypsel_s_res1
  input :f_dcd_ex1_bypsel_s_res2
  input :f_dcd_ex1_bypsel_s_load0
  input :f_dcd_ex1_bypsel_s_load1
  input :f_dcd_ex1_bypsel_s_load2
  input :f_dcd_ex1_bypsel_s_reload0
  input :f_dcd_ex1_bypsel_s_reload1
  input :f_dcd_ex1_bypsel_s_reload2
  input :f_dcd_ex2_perr_force_c
  input :f_dcd_ex2_perr_fsel_ovrd
  input :f_fpr_ex8_frt_sign
  input :f_fpr_ex8_frt_expo, width: 13
  input :f_fpr_ex8_frt_frac, width: 53
  input :f_fpr_ex9_frt_sign
  input :f_fpr_ex9_frt_expo, width: 13
  input :f_fpr_ex9_frt_frac, width: 53
  input :f_fpr_ex6_load_sign
  input :f_fpr_ex6_load_expo, width: 11
  input :f_fpr_ex6_load_frac, width: 53
  input :f_fpr_ex7_load_sign
  input :f_fpr_ex7_load_expo, width: 11
  input :f_fpr_ex7_load_frac, width: 53
  input :f_fpr_ex8_load_sign
  input :f_fpr_ex8_load_expo, width: 11
  input :f_fpr_ex8_load_frac, width: 53
  input :f_fpr_ex6_reload_sign
  input :f_fpr_ex6_reload_expo, width: 11
  input :f_fpr_ex6_reload_frac, width: 53
  input :f_fpr_ex7_reload_sign
  input :f_fpr_ex7_reload_expo, width: 11
  input :f_fpr_ex7_reload_frac, width: 53
  input :f_fpr_ex8_reload_sign
  input :f_fpr_ex8_reload_expo, width: 11
  input :f_fpr_ex8_reload_frac, width: 53
  input :f_fpr_ex1_s_sign
  input :f_fpr_ex1_s_expo, width: 11
  input :f_fpr_ex1_s_frac, width: 53
  output :f_byp_ex1_s_sign
  output :f_byp_ex1_s_expo, width: 11
  output :f_byp_ex1_s_frac, width: 53
  output :f_pic_ex6_scr_upd_move_b
  input :f_dcd_ex7_fpscr_wr
  input :f_dcd_ex7_fpscr_addr, width: 6
  output :f_dsq_debug, width: 64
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
  input :f_fpr_ex1_a_sign
  input :f_fpr_ex1_a_expo, width: 13
  input :f_fpr_ex1_a_frac, width: 53
  input :f_fpr_ex2_a_par, width: 8
  input :f_fpr_ex1_c_sign
  input :f_fpr_ex1_c_expo, width: 13
  input :f_fpr_ex1_c_frac, width: 53
  input :f_fpr_ex2_c_par, width: 8
  input :f_fpr_ex1_b_sign
  input :f_fpr_ex1_b_expo, width: 13
  input :f_fpr_ex1_b_frac, width: 53
  input :f_fpr_ex2_b_par, width: 8
  input :f_dcd_ex1_aop_valid
  input :f_dcd_ex1_cop_valid
  input :f_dcd_ex1_bop_valid
  input :f_dcd_ex1_thread, width: 2
  input :f_dcd_ex1_sp
  input :f_dcd_ex1_emin_dp
  input :f_dcd_ex1_emin_sp
  input :f_dcd_ex1_force_pass_b
  input :f_dcd_ex1_fsel_b
  input :f_dcd_ex1_from_integer_b
  input :f_dcd_ex1_to_integer_b
  input :f_dcd_ex1_rnd_to_int_b
  input :f_dcd_ex1_math_b
  input :f_dcd_ex1_est_recip_b
  input :f_dcd_ex1_est_rsqrt_b
  input :f_dcd_ex1_move_b
  input :f_dcd_ex1_prenorm_b
  input :f_dcd_ex1_frsp_b
  input :f_dcd_ex1_compare_b
  input :f_dcd_ex1_ordered_b
  input :f_dcd_ex1_pow2e_b
  input :f_dcd_ex1_log2e_b
  input :f_dcd_ex1_ftdiv
  input :f_dcd_ex1_ftsqrt
  input :f_dcd_ex1_nj_deno
  input :f_dcd_ex1_nj_deni
  input :f_dcd_ex1_sp_conv_b
  input :f_dcd_ex1_word_b
  input :f_dcd_ex1_uns_b
  input :f_dcd_ex1_sub_op_b
  input :f_dcd_ex1_force_excp_dis
  input :f_dcd_ex1_op_rnd_v_b
  input :f_dcd_ex1_op_rnd_b, width: 2
  input :f_dcd_ex1_inv_sign_b
  input :f_dcd_ex1_sign_ctl_b, width: 2
  input :f_dcd_ex1_sgncpy_b
  input :f_dcd_ex1_fpscr_bit_data_b, width: 4
  input :f_dcd_ex1_fpscr_bit_mask_b, width: 4
  input :f_dcd_ex1_fpscr_nib_mask_b, width: 9
  input :f_dcd_ex1_mv_to_scr_b
  input :f_dcd_ex1_mv_from_scr_b
  input :f_dcd_ex1_mtfsbx_b
  input :f_dcd_ex1_mcrfs_b
  input :f_dcd_ex1_mtfsf_b
  input :f_dcd_ex1_mtfsfi_b
  input :f_dcd_ex1_uc_fc_hulp
  input :f_dcd_ex1_uc_fa_pos
  input :f_dcd_ex1_uc_fc_pos
  input :f_dcd_ex1_uc_fb_pos
  input :f_dcd_ex1_uc_fc_0_5
  input :f_dcd_ex1_uc_fc_1_0
  input :f_dcd_ex1_uc_fc_1_minus
  input :f_dcd_ex1_uc_fb_1_0
  input :f_dcd_ex1_uc_fb_0_75
  input :f_dcd_ex1_uc_fb_0_5
  input :f_dcd_ex1_uc_ft_pos
  input :f_dcd_ex1_uc_ft_neg
  input :f_dcd_ex1_uc_mid
  input :f_dcd_ex1_uc_end
  input :f_dcd_ex1_uc_special
  input :f_dcd_ex3_uc_zx
  input :f_dcd_ex3_uc_vxidi
  input :f_dcd_ex3_uc_vxzdz
  input :f_dcd_ex3_uc_vxsqrt
  input :f_dcd_ex3_uc_vxsnan
  input :f_dcd_ex3_uc_inc_lsb
  input :f_dcd_ex3_uc_gs_v
  input :f_dcd_ex3_uc_gs, width: 2
  output :f_mad_ex7_uc_sign
  output :f_mad_ex7_uc_zero
  output :f_mad_ex4_uc_special
  output :f_mad_ex4_uc_zx
  output :f_mad_ex4_uc_vxidi
  output :f_mad_ex4_uc_vxzdz
  output :f_mad_ex4_uc_vxsqrt
  output :f_mad_ex4_uc_vxsnan
  output :f_mad_ex4_uc_res_sign
  output :f_mad_ex4_uc_round_mode, width: 2
  output :f_mad_ex3_a_parity_check
  output :f_mad_ex3_c_parity_check
  output :f_mad_ex3_b_parity_check
  input :f_dcd_ex0_div
  input :f_dcd_ex0_divs
  input :f_dcd_ex0_sqrt
  input :f_dcd_ex0_sqrts
  input :f_dcd_ex0_record_v
  input :f_dcd_ex2_divsqrt_v
  input :f_dcd_ex2_divsqrt_hole_v
  input :f_dcd_flush, width: 2
  input :f_dcd_ex1_itag, width: 7
  input :f_dcd_ex1_fpscr_addr, width: 6
  input :f_dcd_ex1_instr_frt, width: 6
  input :f_dcd_ex1_instr_tid, width: 4
  input :f_dcd_ex1_divsqrt_cr_bf, width: 5
  input :f_dcd_axucr0_deno
  output :f_dsq_ex5_divsqrt_v, width: 2
  output :f_dsq_ex6_divsqrt_v, width: 2
  output :f_dsq_ex6_divsqrt_record_v
  output :f_dsq_ex6_divsqrt_cr_bf, width: 5
  output :f_dsq_ex6_divsqrt_v_suppress
  output :f_dsq_ex5_divsqrt_itag, width: 7
  output :f_dsq_ex6_divsqrt_fpscr_addr, width: 6
  output :f_dsq_ex6_divsqrt_instr_frt, width: 6
  output :f_dsq_ex6_divsqrt_instr_tid, width: 4
  output :f_dsq_ex3_hangcounter_trigger
  output :f_ex3_b_den_flush
  output :f_scr_ex8_cr_fld, width: 4
  output :f_scr_ex6_fpscr_ni_thr0
  output :f_scr_ex6_fpscr_ni_thr1
  output :f_add_ex5_fpcc_iu, width: 4
  output :f_pic_ex6_fpr_wr_dis_b
  output :f_rnd_ex7_res_expo, width: 13
  output :f_rnd_ex7_res_frac, width: 53
  output :f_rnd_ex7_res_sign
  output :f_scr_ex8_fx_thread0, width: 4
  output :f_scr_ex8_fx_thread1, width: 4
  output :f_scr_cpl_fx_thread0, width: 4
  output :f_scr_cpl_fx_thread1, width: 4
  input :ex1_thread_b, width: 4
  input :f_dcd_ex1_act
  input :vdd
  input :gnd
  input :scan_in, width: 19
  output :scan_out, width: 19
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr, width: 7
  input :mpw1_b, width: 7
  input :mpw2_b, width: 2
  input :thold_1
  input :sg_1
  input :fpu_enable

  wire :f_fmt_ex2_inf_and_beyond_sp
  wire :perv_eie_sg_1
  wire :perv_eov_sg_1
  wire :perv_fmt_sg_1
  wire :perv_mul_sg_1
  wire :perv_alg_sg_1
  wire :perv_add_sg_1
  wire :perv_lza_sg_1
  wire :perv_nrm_sg_1
  wire :perv_rnd_sg_1
  wire :perv_scr_sg_1
  wire :perv_pic_sg_1
  wire :perv_cr2_sg_1
  wire :perv_eie_thold_1
  wire :perv_eov_thold_1
  wire :perv_fmt_thold_1
  wire :perv_mul_thold_1
  wire :perv_alg_thold_1
  wire :perv_add_thold_1
  wire :perv_lza_thold_1
  wire :perv_nrm_thold_1
  wire :perv_rnd_thold_1
  wire :perv_scr_thold_1
  wire :perv_pic_thold_1
  wire :perv_cr2_thold_1
  wire :perv_eie_fpu_enable
  wire :perv_eov_fpu_enable
  wire :perv_fmt_fpu_enable
  wire :perv_mul_fpu_enable
  wire :perv_alg_fpu_enable
  wire :perv_add_fpu_enable
  wire :perv_lza_fpu_enable
  wire :perv_nrm_fpu_enable
  wire :perv_rnd_fpu_enable
  wire :perv_scr_fpu_enable
  wire :perv_pic_fpu_enable
  wire :perv_cr2_fpu_enable
  wire :f_eov_ex5_may_ovf
  wire :f_add_ex5_flag_eq
  wire :f_add_ex5_flag_gt
  wire :f_add_ex5_flag_lt
  wire :f_add_ex5_flag_nan
  wire :f_add_ex5_res, width: 163
  wire :f_add_ex5_sign_carry
  wire :f_add_ex5_sticky
  wire :f_add_ex5_to_int_ovf_dw, width: 2
  wire :f_add_ex5_to_int_ovf_wd, width: 2
  wire :f_alg_ex3_effsub_eac_b
  wire :f_alg_ex3_prod_z
  wire :f_alg_ex3_res, width: 163
  wire :f_alg_ex3_sel_byp
  wire :f_alg_ex3_sh_ovf
  wire :f_alg_ex3_sh_unf
  wire :f_alg_ex4_frc_sel_p1
  wire :f_alg_ex4_int_fi
  wire :f_alg_ex4_int_fr
  wire :f_alg_ex4_sticky
  wire :f_scr_fpscr_ctrl_thr0, width: 8
  wire :f_scr_fpscr_ctrl_thr1, width: 8
  wire :f_byp_fmt_ex2_a_expo, width: 13
  wire :f_byp_eie_ex2_a_expo, width: 13
  wire :f_byp_alg_ex2_a_expo, width: 13
  wire :f_byp_fmt_ex2_b_expo, width: 13
  wire :f_byp_eie_ex2_b_expo, width: 13
  wire :f_byp_alg_ex2_b_expo, width: 13
  wire :f_byp_fmt_ex2_c_expo, width: 13
  wire :f_byp_eie_ex2_c_expo, width: 13
  wire :f_byp_alg_ex2_c_expo, width: 13
  wire :f_byp_fmt_ex2_a_frac, width: 53
  wire :f_byp_fmt_ex2_c_frac, width: 53
  wire :f_byp_fmt_ex2_b_frac, width: 53
  wire :f_byp_mul_ex2_a_frac, width: 53
  wire :f_byp_mul_ex2_a_frac_17
  wire :f_byp_mul_ex2_a_frac_35
  wire :f_byp_mul_ex2_c_frac, width: 54
  wire :f_byp_alg_ex2_b_frac, width: 53
  wire :f_byp_fmt_ex2_a_sign
  wire :f_byp_fmt_ex2_b_sign
  wire :f_byp_fmt_ex2_c_sign
  wire :f_byp_pic_ex2_a_sign
  wire :f_byp_pic_ex2_b_sign
  wire :f_byp_pic_ex2_c_sign
  wire :f_byp_alg_ex2_b_sign
  wire :f_cr2_ex2_fpscr_shadow, width: 8
  wire :f_pic_ex3_rnd_inf_ok
  wire :f_pic_ex3_rnd_nr
  wire :f_cr2_ex4_fpscr_bit_data_b, width: 4
  wire :f_cr2_ex4_fpscr_bit_mask_b, width: 4
  wire :f_cr2_ex4_fpscr_nib_mask_b, width: 9
  wire :f_cr2_ex4_mcrfs_b
  wire :f_cr2_ex4_mtfsbx_b
  wire :f_cr2_ex4_mtfsf_b
  wire :f_cr2_ex4_mtfsfi_b
  wire :f_cr2_ex4_thread_b, width: 4
  wire :f_pic_add_ex2_act_b
  wire :f_pic_eov_ex3_act_b
  wire :f_pic_ex2_effsub_raw
  wire :f_pic_ex2_from_integer
  wire :f_pic_ex2_fsel
  wire :f_pic_ex2_sh_ovf_do
  wire :f_pic_ex2_sh_ovf_ig_b
  wire :f_pic_ex2_sh_unf_do
  wire :f_pic_ex2_sh_unf_ig_b
  wire :f_pic_ex3_force_sel_bexp
  wire :f_pic_ex3_lzo_dis_prod
  wire :f_pic_ex3_sp_b
  wire :f_pic_ex3_sp_lzo
  wire :f_pic_ex3_to_integer
  wire :f_pic_ex3_prenorm
  wire :f_pic_ex4_cmp_sgnneg
  wire :f_pic_ex4_cmp_sgnpos
  wire :f_pic_ex4_is_eq
  wire :f_pic_ex4_is_gt
  wire :f_pic_ex4_is_lt
  wire :f_pic_ex4_is_nan
  wire :f_pic_ex4_sel_est
  wire :f_pic_ex4_sp_b
  wire :f_pic_ex5_nj_deno
  wire :f_pic_ex5_oe
  wire :f_pic_ex5_ov_en
  wire :f_pic_ex5_ovf_en_oe0_b
  wire :f_pic_ex5_ovf_en_oe1_b
  wire :f_pic_ex5_quiet_b
  wire :f_pic_ex6_uc_inc_lsb
  wire :f_pic_ex6_uc_guard
  wire :f_pic_ex6_uc_sticky
  wire :f_pic_ex6_uc_g_v
  wire :f_pic_ex6_uc_s_v
  wire :f_pic_ex5_rnd_inf_ok_b
  wire :f_pic_ex5_rnd_ni_b
  wire :f_pic_ex5_rnd_nr_b
  wire :f_pic_ex5_sel_est_b
  wire :f_pic_ex5_sel_fpscr_b
  wire :f_pic_ex5_sp_b
  wire :f_pic_ex5_spec_inf_b
  wire :f_pic_ex5_spec_sel_k_e
  wire :f_pic_ex5_spec_sel_k_f
  wire :f_pic_ex5_to_int_ov_all
  wire :f_pic_ex5_to_integer_b
  wire :f_pic_ex5_word_b
  wire :f_pic_ex5_uns_b
  wire :f_pic_ex5_ue
  wire :f_pic_ex5_uf_en
  wire :f_pic_ex5_unf_en_ue0_b
  wire :f_pic_ex5_unf_en_ue1_b
  wire :f_pic_ex6_en_exact_zero
  wire :f_pic_ex6_compare_b
  wire :f_pic_ex3_ue1
  wire :f_pic_ex3_frsp_ue1
  wire :f_pic_ex2_frsp_ue1
  wire :f_pic_ex6_frsp
  wire :f_pic_ex6_fi_pipe_v_b
  wire :f_pic_ex6_fi_spec_b
  wire :f_pic_ex6_flag_vxcvi_b
  wire :f_pic_ex6_flag_vxidi_b
  wire :f_pic_ex6_flag_vximz_b
  wire :f_pic_ex6_flag_vxisi_b
  wire :f_pic_ex6_flag_vxsnan_b
  wire :f_pic_ex6_flag_vxsqrt_b
  wire :f_pic_ex6_flag_vxvc_b
  wire :f_pic_ex6_flag_vxzdz_b
  wire :f_pic_ex6_flag_zx_b
  wire :f_pic_ex6_fprf_hold_b
  wire :f_pic_ex6_fprf_pipe_v_b
  wire :f_pic_ex6_fprf_spec_b, width: 5
  wire :f_pic_ex6_fr_pipe_v_b
  wire :f_pic_ex6_fr_spec_b
  wire :f_pic_ex6_invert_sign
  wire :f_pic_ex5_byp_prod_nz
  wire :f_pic_ex6_k_nan
  wire :f_pic_ex6_k_inf
  wire :f_pic_ex6_k_max
  wire :f_pic_ex6_k_zer
  wire :f_pic_ex6_k_one
  wire :f_pic_ex6_k_int_maxpos
  wire :f_pic_ex6_k_int_maxneg
  wire :f_pic_ex6_k_int_zer
  wire :f_pic_ex6_ox_pipe_v_b
  wire :f_pic_ex6_round_sign
  wire :f_pic_ex6_scr_upd_move_b_int
  wire :f_pic_ex6_scr_upd_pipe_b
  wire :f_pic_ex6_ux_pipe_v_b
  wire :f_pic_lza_ex2_act_b
  wire :f_pic_mul_ex2_act
  wire :f_pic_fmt_ex2_act
  wire :f_pic_eie_ex2_act
  wire :f_pic_alg_ex2_act
  wire :f_pic_cr2_ex2_act
  wire :f_fmt_ex3_be_den
  wire :f_pic_nrm_ex4_act_b
  wire :f_pic_rnd_ex4_act_b
  wire :f_pic_scr_ex3_act_b
  wire :f_eie_ex3_dw_ov
  wire :f_eie_ex3_dw_ov_if
  wire :f_eie_ex3_lzo_expo, width: 13
  wire :f_eie_ex3_b_expo, width: 13
  wire :f_eie_ex3_tbl_expo, width: 13
  wire :f_eie_ex3_wd_ov
  wire :f_eie_ex3_wd_ov_if
  wire :f_eie_ex4_iexp, width: 13
  wire :f_eov_ex6_expo_p0, width: 13
  wire :f_eov_ex6_expo_p0_ue1oe1, width: 5
  wire :f_eov_ex6_expo_p1, width: 13
  wire :f_eov_ex6_expo_p1_ue1oe1, width: 5
  wire :f_eov_ex6_ovf_expo
  wire :f_eov_ex6_ovf_if_expo
  wire :f_eov_ex6_sel_k_e
  wire :f_eov_ex6_sel_k_f
  wire :f_eov_ex6_sel_kif_e
  wire :f_eov_ex6_sel_kif_f
  wire :f_eov_ex6_unf_expo
  wire :f_fmt_ex2_a_expo_max
  wire :f_fmt_ex2_a_expo_max_dsq
  wire :f_fmt_ex2_a_zero
  wire :f_fmt_ex2_a_zero_dsq
  wire :f_fmt_ex2_a_frac_msb
  wire :f_fmt_ex2_a_frac_zero
  wire :f_fmt_ex2_b_expo_max
  wire :f_fmt_ex2_b_expo_max_dsq
  wire :f_fmt_ex2_b_zero
  wire :f_fmt_ex2_b_zero_dsq
  wire :f_fmt_ex2_b_frac_msb
  wire :f_fmt_ex2_b_frac_z32
  wire :f_fmt_ex2_b_frac_zero
  wire :f_fmt_ex2_bop_byt, width: 8
  wire :f_fmt_ex2_c_expo_max
  wire :f_fmt_ex2_c_zero
  wire :f_fmt_ex2_c_frac_msb
  wire :f_fmt_ex2_c_frac_zero
  wire :f_fmt_ex2_sp_invalid
  wire :f_fmt_ex2_pass_sel
  wire :f_fmt_ex2_prod_zero
  wire :f_fmt_ex3_fsel_bsel
  wire :f_fmt_ex3_pass_frac, width: 53
  wire :f_fmt_ex3_pass_sign
  wire :f_fmt_ex3_pass_msb
  wire :f_fmt_ex2_b_imp
  wire :f_lza_ex5_lza_amt, width: 8
  wire :f_lza_ex5_lza_dcd64_cp1, width: 3
  wire :f_lza_ex5_lza_dcd64_cp2, width: 2
  wire :f_lza_ex5_lza_dcd64_cp3
  wire :f_lza_ex5_sh_rgt_en
  wire :f_lza_ex5_sh_rgt_en_eov
  wire :f_lza_ex5_lza_amt_eov, width: 8
  wire :f_lza_ex5_no_lza_edge
  wire :f_mul_ex3_car, width: 108
  wire :f_mul_ex3_sum, width: 108
  wire :f_nrm_ex5_extra_shift
  wire :f_nrm_ex6_exact_zero
  wire :f_nrm_ex6_fpscr_wr_dat, width: 32
  wire :f_nrm_ex6_fpscr_wr_dat_dfp, width: 4
  wire :f_nrm_ex6_int_lsbs, width: 12
  wire :f_nrm_ex6_int_sign
  wire :f_nrm_ex6_nrm_guard_dp
  wire :f_nrm_ex6_nrm_guard_sp
  wire :f_nrm_ex6_nrm_lsb_dp
  wire :f_nrm_ex6_nrm_lsb_sp
  wire :f_nrm_ex6_nrm_sticky_dp
  wire :f_nrm_ex6_nrm_sticky_sp
  wire :f_nrm_ex6_res, width: 53
  wire :f_rnd_ex7_flag_den
  wire :f_rnd_ex7_flag_fi
  wire :f_rnd_ex7_flag_inf
  wire :f_rnd_ex7_flag_ox
  wire :f_rnd_ex7_flag_sgn
  wire :f_rnd_ex7_flag_up
  wire :f_rnd_ex7_flag_ux
  wire :f_rnd_ex7_flag_zer
  wire :f_sa3_ex4_c_lza, width: 109
  wire :f_sa3_ex4_s_lza, width: 163
  wire :f_sa3_ex4_c_add, width: 109
  wire :f_sa3_ex4_s_add, width: 163
  wire :f_scr_ex6_fpscr_rd_dat_dfp, width: 4
  wire :f_scr_ex6_fpscr_rd_dat, width: 32
  wire :f_scr_ex6_fpscr_rm_thr0, width: 2
  wire :f_scr_ex6_fpscr_ee_thr0, width: 5
  wire :f_scr_ex6_fpscr_ni_thr0_int
  wire :f_scr_ex6_fpscr_rm_thr1, width: 2
  wire :f_scr_ex6_fpscr_ee_thr1, width: 5
  wire :f_scr_ex6_fpscr_ni_thr1_int
  wire :f_cr2_ex6_fpscr_rd_dat, width: 8
  wire :f_cr2_ex7_fpscr_rd_dat, width: 8
  wire :f_pic_tbl_ex2_act
  wire :f_pic_ex2_ftdiv
  wire :f_pic_ex3_math_bzer_b
  wire :perv_sa3_thold_1
  wire :perv_sa3_sg_1
  wire :perv_sa3_fpu_enable
  wire :f_pic_ex3_b_valid
  wire :f_alg_ex3_byp_nonflip
  wire :f_pic_ex2_rnd_to_int
  wire :f_eie_ex3_lt_bias
  wire :f_eie_ex3_eq_bias_m1
  wire :f_pic_ex3_est_recip
  wire :f_pic_ex3_est_rsqrt
  wire :f_tbe_ex4_may_ov
  wire :f_tbe_ex4_res_expo, width: 13
  wire :perv_tbe_sg_1
  wire :perv_tbe_thold_1
  wire :perv_tbe_fpu_enable
  wire :perv_tbl_sg_1
  wire :perv_tbl_thold_1
  wire :perv_tbl_fpu_enable
  wire :f_tbe_ex4_recip_2046
  wire :f_tbe_ex4_recip_2045
  wire :f_fmt_ex2_b_frac, width: 19
  wire :f_tbl_ex6_est_frac, width: 27
  wire :f_tbl_ex6_recip_den
  wire :f_eie_ex3_use_bexp
  wire :rnd_ex7_res_sign
  wire :rnd_ex7_res_expo, width: 13
  wire :rnd_ex7_res_frac, width: 53
  wire :f_pic_ex2_flush_en_dp
  wire :f_pic_ex2_flush_en_sp
  wire :f_fmt_ex3_lu_den_recip
  wire :f_fmt_ex3_lu_den_rsqrto
  wire :f_tbe_ex4_recip_2044
  wire :f_tbe_ex4_lu_sh
  wire :f_lze_ex3_lzo_din, width: 163
  wire :f_lze_ex4_sh_rgt_amt, width: 8
  wire :f_lze_ex4_sh_rgt_en
  wire :f_alg_ex2_sign_frmw
  wire :f_tbe_ex4_match_en_sp
  wire :f_tbe_ex4_match_en_dp
  wire :f_tbl_ex5_unf_expo
  wire :f_tbe_ex4_recip_ue1
  wire :f_fmt_ex2_bexpu_le126
  wire :f_fmt_ex2_gt126
  wire :f_fmt_ex2_ge128
  wire :f_gst_ex6_logexp_v
  wire :f_gst_ex6_logexp_sign
  wire :f_gst_ex6_logexp_exp, width: 11
  wire :f_gst_ex6_logexp_fract, width: 20
  wire :f_fmt_ex2_b_sign_gst
  wire :f_fmt_ex2_b_expo_gst_b, width: 13
  wire :f_pic_ex2_log2e
  wire :f_pic_ex2_pow2e
  wire :f_fmt_ex2_a_sign_div
  wire :f_fmt_ex2_a_expo_div_b, width: 13
  wire :f_fmt_ex2_a_frac_div, width: 52
  wire :f_fmt_ex2_b_sign_div
  wire :f_fmt_ex2_b_expo_div_b, width: 13
  wire :f_fmt_ex2_b_frac_div, width: 52
  wire :f_dsq_ex6_divsqrt_v_int_suppress
  wire :f_dsq_ex6_divsqrt_v_int, width: 2
  wire :f_dsq_ex6_divsqrt_record_v_int
  wire :f_dsq_ex5_divsqrt_v_int, width: 2
  wire :f_dsq_ex5_divsqrt_itag_int, width: 7
  wire :f_dsq_ex6_divsqrt_fpscr_addr_int, width: 6
  wire :f_dsq_ex6_divsqrt_instr_frt_int, width: 6
  wire :f_dsq_ex6_divsqrt_instr_tid_int, width: 4
  wire :f_dsq_ex3_hangcounter_trigger_int
  wire :f_dsq_ex6_divsqrt_cr_bf_int, width: 5
  wire :f_dsq_ex6_divsqrt_sign
  wire :f_dsq_ex6_divsqrt_exp, width: 13
  wire :f_dsq_ex6_divsqrt_fract, width: 53
  wire :f_dsq_ex6_divsqrt_flag_fpscr, width: 16
  wire :f_mad_ex3_uc_a_expo_den
  wire :f_mad_ex3_uc_a_expo_den_sp
  wire :f_pic_ex2_nj_deni
  wire :f_fmt_ex3_ae_ge_54
  wire :f_fmt_ex3_be_ge_54
  wire :f_fmt_ex3_be_ge_2
  wire :f_fmt_ex3_be_ge_2044
  wire :f_fmt_ex3_tdiv_rng_chk
  wire :fbyp_delay_lclkr
  wire :fbyp_mpw1_b
  wire :fbyp_mpw2_b
  wire :fbyp_f_byp_si
  wire :fbyp_f_byp_so
  wire :fbyp_f_dcd_ex1_div_beg
  wire :fbyp_f_byp_fmt_ex2_a_expo, width: 13
  wire :fbyp_f_byp_fmt_ex2_c_expo, width: 13
  wire :fbyp_f_byp_fmt_ex2_b_expo, width: 13
  wire :fbyp_f_byp_eie_ex2_a_expo, width: 13
  wire :fbyp_f_byp_eie_ex2_c_expo, width: 13
  wire :fbyp_f_byp_eie_ex2_b_expo, width: 13
  wire :fbyp_f_byp_alg_ex2_a_expo, width: 13
  wire :fbyp_f_byp_alg_ex2_c_expo, width: 13
  wire :fbyp_f_byp_alg_ex2_b_expo, width: 13
  wire :fbyp_f_byp_fmt_ex2_a_frac, width: 53
  wire :fbyp_f_byp_fmt_ex2_c_frac, width: 53
  wire :fbyp_f_byp_fmt_ex2_b_frac, width: 53
  wire :fbyp_f_byp_alg_ex2_b_frac, width: 53
  wire :fbyp_f_byp_mul_ex2_a_frac, width: 53
  wire :fbyp_f_byp_mul_ex2_c_frac, width: 54
  wire :ffmt_delay_lclkr, width: 2
  wire :ffmt_mpw1_b, width: 2
  wire :ffmt_mpw2_b
  wire :ffmt_f_fmt_si
  wire :ffmt_f_fmt_so
  wire :ffmt_f_fmt_ex2_bop_byt, width: 8
  wire :ffmt_f_fmt_ex2_b_frac, width: 19
  wire :ffmt_f_fmt_ex2_b_expo_gst_b, width: 13
  wire :ffmt_f_fmt_ex3_pass_frac, width: 53
  wire :feie_delay_lclkr, width: 2
  wire :feie_mpw1_b, width: 2
  wire :feie_mpw2_b
  wire :feie_f_eie_si
  wire :feie_f_eie_so
  wire :feie_f_eie_ex3_tbl_expo, width: 13
  wire :feie_f_eie_ex3_lzo_expo, width: 13
  wire :feie_f_eie_ex3_b_expo, width: 13
  wire :feie_f_eie_ex4_iexp, width: 13
  wire :feov_delay_lclkr, width: 2
  wire :feov_mpw1_b, width: 2
  wire :feov_f_eov_si
  wire :feov_f_eov_so
  wire :feov_f_pic_ex5_sel_ov_spec
  wire :feov_f_eov_ex6_expo_p0, width: 13
  wire :feov_f_eov_ex6_expo_p1, width: 13
  wire :feov_f_eov_ex6_expo_p0_ue1oe1, width: 5
  wire :feov_f_eov_ex6_expo_p1_ue1oe1, width: 5
  wire :fmul_delay_lclkr
  wire :fmul_mpw1_b
  wire :fmul_mpw2_b
  wire :fmul_f_mul_si
  wire :fmul_f_mul_so
  wire :fmul_f_mul_ex3_sum, width: 108
  wire :fmul_f_mul_ex3_car, width: 108
  wire :falg_delay_lclkr, width: 3
  wire :falg_mpw1_b, width: 3
  wire :falg_mpw2_b
  wire :falg_f_alg_si
  wire :falg_f_alg_so
  wire :falg_f_alg_ex3_res, width: 163
  wire :fsa3_delay_lclkr, width: 2
  wire :fsa3_mpw1_b, width: 2
  wire :fsa3_mpw2_b
  wire :fsa3_f_sa3_si
  wire :fsa3_f_sa3_so
  wire :fsa3_f_sa3_ex4_s_lza, width: 163
  wire :fsa3_f_sa3_ex4_c_lza, width: 109
  wire :fsa3_f_sa3_ex4_s_add, width: 163
  wire :fsa3_f_sa3_ex4_c_add, width: 109
  wire :fadd_delay_lclkr, width: 2
  wire :fadd_mpw1_b, width: 2
  wire :fadd_mpw2_b
  wire :fadd_f_add_si
  wire :fadd_f_add_so
  wire :fadd_f_add_ex5_res, width: 163
  wire :fadd_f_add_ex5_fpcc_iu, width: 4
  wire :fadd_f_add_ex5_to_int_ovf_wd, width: 2
  wire :fadd_f_add_ex5_to_int_ovf_dw, width: 2
  wire :flze_delay_lclkr, width: 2
  wire :flze_mpw1_b, width: 2
  wire :flze_mpw2_b
  wire :flze_f_lze_si
  wire :flze_f_lze_so
  wire :flze_f_fmt_ex3_pass_msb_dp
  wire :flze_f_lze_ex3_lzo_din, width: 163
  wire :flze_f_lze_ex4_sh_rgt_amt, width: 8
  wire :flza_delay_lclkr, width: 2
  wire :flza_mpw1_b, width: 2
  wire :flza_mpw2_b
  wire :flza_f_lza_si
  wire :flza_f_lza_so
  wire :flza_f_lza_ex5_lza_amt, width: 8
  wire :flza_f_lza_ex5_lza_dcd64_cp1, width: 3
  wire :flza_f_lza_ex5_lza_dcd64_cp2, width: 2
  wire :flza_f_lza_ex5_lza_dcd64_cp3
  wire :flza_f_lza_ex5_lza_amt_eov, width: 8
  wire :fnrm_delay_lclkr, width: 2
  wire :fnrm_mpw1_b, width: 2
  wire :fnrm_f_nrm_si
  wire :fnrm_f_nrm_so
  wire :fnrm_f_nrm_ex6_res, width: 53
  wire :fnrm_f_nrm_ex6_int_lsbs, width: 12
  wire :fnrm_f_nrm_ex6_fpscr_wr_dat_dfp, width: 4
  wire :fnrm_f_nrm_ex6_fpscr_wr_dat, width: 32
  wire :frnd_delay_lclkr, width: 2
  wire :frnd_mpw1_b, width: 2
  wire :frnd_mpw2_b
  wire :frnd_f_rnd_si
  wire :frnd_f_rnd_so
  wire :frnd_f_dsq_ex6_divsqrt_flag_fpscr, width: 11
  wire :frnd_f_rnd_ex7_res_expo, width: 13
  wire :frnd_f_rnd_ex7_res_frac, width: 53
  wire :fgst_delay_lclkr, width: 4
  wire :fgst_mpw1_b, width: 4
  wire :fgst_f_gst_si
  wire :fgst_f_gst_so
  wire :fgst_f_gst_ex6_logexp_exp, width: 11
  wire :fgst_f_gst_ex6_logexp_fract, width: 20
  wire :fdsq_delay_lclkr
  wire :fdsq_mpw1_b
  wire :fdsq_mpw2_b
  wire :fdsq_f_dsq_si
  wire :fdsq_f_dsq_so
  wire :fdsq_ex0_act_b
  wire :fpic_delay_lclkr, width: 5
  wire :fpic_mpw1_b, width: 5
  wire :fpic_f_pic_si
  wire :fpic_f_pic_so
  wire :fpic_f_dcd_ex1_div_beg
  wire :fpic_f_dcd_ex1_sqrt_beg
  wire :fpic_f_add_ex5_fpcc_iu, width: 4
  wire :fpic_f_mad_ex4_uc_round_mode, width: 2
  wire :fpic_f_dcd_ex3_uc_guard
  wire :fpic_f_dcd_ex3_uc_sticky
  wire :fpic_f_pic_ex6_fprf_spec_b, width: 5
  wire :fcr2_f_cr2_si
  wire :fcr2_f_cr2_so
  wire :fcr2_f_cr2_ex4_thread_b, width: 4
  wire :fcr2_f_cr2_ex4_fpscr_bit_data_b, width: 4
  wire :fcr2_f_cr2_ex4_fpscr_bit_mask_b, width: 4
  wire :fcr2_f_cr2_ex4_fpscr_nib_mask_b, width: 9
  wire :fcr2_f_cr2_ex6_fpscr_rd_dat, width: 8
  wire :fcr2_f_cr2_ex7_fpscr_rd_dat, width: 8
  wire :fscr_delay_lclkr, width: 4
  wire :fscr_mpw1_b, width: 4
  wire :fscr_f_scr_si
  wire :fscr_f_scr_so
  wire :fscr_f_pic_ex6_ox_spec_b
  wire :fscr_f_pic_ex6_ux_spec_b
  wire :fscr_f_scr_ex6_fpscr_rd_dat_dfp, width: 4
  wire :fscr_f_scr_ex6_fpscr_rd_dat, width: 32
  wire :fscr_f_dsq_ex6_divsqrt_flag_fpscr_zx
  wire :fscr_f_dsq_ex6_divsqrt_flag_fpscr_idi
  wire :fscr_f_dsq_ex6_divsqrt_flag_fpscr_zdz
  wire :fscr_f_dsq_ex6_divsqrt_flag_fpscr_sqrt
  wire :fscr_f_dsq_ex6_divsqrt_flag_fpscr_nan
  wire :fscr_f_dsq_ex6_divsqrt_flag_fpscr_snan
  wire :fscr_f_scr_ex8_cr_fld, width: 4
  wire :fscr_f_scr_ex8_fx_thread0, width: 4
  wire :fscr_f_scr_ex8_fx_thread1, width: 4
  wire :fscr_f_scr_cpl_fx_thread0, width: 4
  wire :fscr_f_scr_cpl_fx_thread1, width: 4
  wire :ftbe_delay_lclkr, width: 2
  wire :ftbe_mpw1_b, width: 2
  wire :ftbe_mpw2_b
  wire :ftbe_si
  wire :ftbe_so
  wire :ftbe_f_tbe_ex4_res_expo, width: 13
  wire :ftbl_delay_lclkr, width: 4
  wire :ftbl_mpw1_b, width: 4
  wire :ftbl_si
  wire :ftbl_so
  wire :ftbl_f_fmt_ex2_b_frac, width: 6
  wire :ftbl_f_fmt_ex3_b_frac, width: 16
  wire :ftbl_f_tbe_ex3_expo_lsb
  wire :ftbl_f_tbl_ex6_est_frac, width: 27
  wire :f_byp_mul_ex2_c_frac_0_0
  wire :f_byp_mul_ex2_c_frac_53_1, width: 53

  instance :fbyp, FuByp
  port :vdd => [:fbyp, :vdd]
  port :gnd => [:fbyp, :gnd]
  port :clk => [:fbyp, :clk]
  port :rst => [:fbyp, :rst]
  port :clkoff_b => [:fbyp, :clkoff_b]
  port :act_dis => [:fbyp, :act_dis]
  port :flush => [:fbyp, :flush]
  port :fbyp_delay_lclkr => [:fbyp, :delay_lclkr]
  port :fbyp_mpw1_b => [:fbyp, :mpw1_b]
  port :fbyp_mpw2_b => [:fbyp, :mpw2_b]
  port :perv_fmt_sg_1 => [:fbyp, :sg_1]
  port :perv_fmt_thold_1 => [:fbyp, :thold_1]
  port :perv_fmt_fpu_enable => [:fbyp, :fpu_enable]
  port :fbyp_f_byp_si => [:fbyp, :f_byp_si]
  port [:fbyp, :f_byp_so] => :fbyp_f_byp_so
  port :f_dcd_ex1_act => [:fbyp, :ex1_act]
  port :f_dcd_ex1_bypsel_a_res0 => [:fbyp, :f_dcd_ex1_bypsel_a_res0]
  port :f_dcd_ex1_bypsel_a_res1 => [:fbyp, :f_dcd_ex1_bypsel_a_res1]
  port :f_dcd_ex1_bypsel_a_res2 => [:fbyp, :f_dcd_ex1_bypsel_a_res2]
  port :f_dcd_ex1_bypsel_a_load0 => [:fbyp, :f_dcd_ex1_bypsel_a_load0]
  port :f_dcd_ex1_bypsel_a_load1 => [:fbyp, :f_dcd_ex1_bypsel_a_load1]
  port :f_dcd_ex1_bypsel_a_load2 => [:fbyp, :f_dcd_ex1_bypsel_a_load2]
  port :f_dcd_ex1_bypsel_a_reload0 => [:fbyp, :f_dcd_ex1_bypsel_a_reload0]
  port :f_dcd_ex1_bypsel_a_reload1 => [:fbyp, :f_dcd_ex1_bypsel_a_reload1]
  port :f_dcd_ex1_bypsel_a_reload2 => [:fbyp, :f_dcd_ex1_bypsel_a_reload2]
  port :f_dcd_ex1_bypsel_b_res0 => [:fbyp, :f_dcd_ex1_bypsel_b_res0]
  port :f_dcd_ex1_bypsel_b_res1 => [:fbyp, :f_dcd_ex1_bypsel_b_res1]
  port :f_dcd_ex1_bypsel_b_res2 => [:fbyp, :f_dcd_ex1_bypsel_b_res2]
  port :f_dcd_ex1_bypsel_b_load0 => [:fbyp, :f_dcd_ex1_bypsel_b_load0]
  port :f_dcd_ex1_bypsel_b_load1 => [:fbyp, :f_dcd_ex1_bypsel_b_load1]
  port :f_dcd_ex1_bypsel_b_load2 => [:fbyp, :f_dcd_ex1_bypsel_b_load2]
  port :f_dcd_ex1_bypsel_b_reload0 => [:fbyp, :f_dcd_ex1_bypsel_b_reload0]
  port :f_dcd_ex1_bypsel_b_reload1 => [:fbyp, :f_dcd_ex1_bypsel_b_reload1]
  port :f_dcd_ex1_bypsel_b_reload2 => [:fbyp, :f_dcd_ex1_bypsel_b_reload2]
  port :f_dcd_ex1_bypsel_c_res0 => [:fbyp, :f_dcd_ex1_bypsel_c_res0]
  port :f_dcd_ex1_bypsel_c_res1 => [:fbyp, :f_dcd_ex1_bypsel_c_res1]
  port :f_dcd_ex1_bypsel_c_res2 => [:fbyp, :f_dcd_ex1_bypsel_c_res2]
  port :f_dcd_ex1_bypsel_c_load0 => [:fbyp, :f_dcd_ex1_bypsel_c_load0]
  port :f_dcd_ex1_bypsel_c_load1 => [:fbyp, :f_dcd_ex1_bypsel_c_load1]
  port :f_dcd_ex1_bypsel_c_load2 => [:fbyp, :f_dcd_ex1_bypsel_c_load2]
  port :f_dcd_ex1_bypsel_c_reload0 => [:fbyp, :f_dcd_ex1_bypsel_c_reload0]
  port :f_dcd_ex1_bypsel_c_reload1 => [:fbyp, :f_dcd_ex1_bypsel_c_reload1]
  port :f_dcd_ex1_bypsel_c_reload2 => [:fbyp, :f_dcd_ex1_bypsel_c_reload2]
  port :f_dcd_ex1_bypsel_s_res0 => [:fbyp, :f_dcd_ex1_bypsel_s_res0]
  port :f_dcd_ex1_bypsel_s_res1 => [:fbyp, :f_dcd_ex1_bypsel_s_res1]
  port :f_dcd_ex1_bypsel_s_res2 => [:fbyp, :f_dcd_ex1_bypsel_s_res2]
  port :f_dcd_ex1_bypsel_s_load0 => [:fbyp, :f_dcd_ex1_bypsel_s_load0]
  port :f_dcd_ex1_bypsel_s_load1 => [:fbyp, :f_dcd_ex1_bypsel_s_load1]
  port :f_dcd_ex1_bypsel_s_load2 => [:fbyp, :f_dcd_ex1_bypsel_s_load2]
  port :f_dcd_ex1_bypsel_s_reload0 => [:fbyp, :f_dcd_ex1_bypsel_s_reload0]
  port :f_dcd_ex1_bypsel_s_reload1 => [:fbyp, :f_dcd_ex1_bypsel_s_reload1]
  port :f_dcd_ex1_bypsel_s_reload2 => [:fbyp, :f_dcd_ex1_bypsel_s_reload2]
  port :rnd_ex7_res_sign => [:fbyp, :f_rnd_ex7_res_sign]
  port :rnd_ex7_res_expo => [:fbyp, :f_rnd_ex7_res_expo]
  port :rnd_ex7_res_frac => [:fbyp, :f_rnd_ex7_res_frac]
  port :f_dcd_ex1_uc_fc_hulp => [:fbyp, :f_dcd_ex1_uc_fc_hulp]
  port :fbyp_f_dcd_ex1_div_beg => [:fbyp, :f_dcd_ex1_div_beg]
  port :f_dcd_ex1_uc_fa_pos => [:fbyp, :f_dcd_ex1_uc_fa_pos]
  port :f_dcd_ex1_uc_fc_pos => [:fbyp, :f_dcd_ex1_uc_fc_pos]
  port :f_dcd_ex1_uc_fb_pos => [:fbyp, :f_dcd_ex1_uc_fb_pos]
  port :f_dcd_ex1_uc_fc_0_5 => [:fbyp, :f_dcd_ex1_uc_fc_0_5]
  port :f_dcd_ex1_uc_fc_1_0 => [:fbyp, :f_dcd_ex1_uc_fc_1_0]
  port :f_dcd_ex1_uc_fc_1_minus => [:fbyp, :f_dcd_ex1_uc_fc_1_minus]
  port :f_dcd_ex1_uc_fb_1_0 => [:fbyp, :f_dcd_ex1_uc_fb_1_0]
  port :f_dcd_ex1_uc_fb_0_75 => [:fbyp, :f_dcd_ex1_uc_fb_0_75]
  port :f_dcd_ex1_uc_fb_0_5 => [:fbyp, :f_dcd_ex1_uc_fb_0_5]
  port :f_fpr_ex8_frt_sign => [:fbyp, :f_fpr_ex8_frt_sign]
  port :f_fpr_ex8_frt_expo => [:fbyp, :f_fpr_ex8_frt_expo]
  port :f_fpr_ex8_frt_frac => [:fbyp, :f_fpr_ex8_frt_frac]
  port :f_fpr_ex9_frt_sign => [:fbyp, :f_fpr_ex9_frt_sign]
  port :f_fpr_ex9_frt_expo => [:fbyp, :f_fpr_ex9_frt_expo]
  port :f_fpr_ex9_frt_frac => [:fbyp, :f_fpr_ex9_frt_frac]
  port :f_fpr_ex6_load_sign => [:fbyp, :f_fpr_ex6_load_sign]
  port :f_fpr_ex6_load_expo => [:fbyp, :f_fpr_ex6_load_expo]
  port :f_fpr_ex6_load_frac => [:fbyp, :f_fpr_ex6_load_frac]
  port :f_fpr_ex7_load_sign => [:fbyp, :f_fpr_ex7_load_sign]
  port :f_fpr_ex7_load_expo => [:fbyp, :f_fpr_ex7_load_expo]
  port :f_fpr_ex7_load_frac => [:fbyp, :f_fpr_ex7_load_frac]
  port :f_fpr_ex8_load_sign => [:fbyp, :f_fpr_ex8_load_sign]
  port :f_fpr_ex8_load_expo => [:fbyp, :f_fpr_ex8_load_expo]
  port :f_fpr_ex8_load_frac => [:fbyp, :f_fpr_ex8_load_frac]
  port :f_fpr_ex6_reload_sign => [:fbyp, :f_fpr_ex6_reload_sign]
  port :f_fpr_ex6_reload_expo => [:fbyp, :f_fpr_ex6_reload_expo]
  port :f_fpr_ex6_reload_frac => [:fbyp, :f_fpr_ex6_reload_frac]
  port :f_fpr_ex7_reload_sign => [:fbyp, :f_fpr_ex7_reload_sign]
  port :f_fpr_ex7_reload_expo => [:fbyp, :f_fpr_ex7_reload_expo]
  port :f_fpr_ex7_reload_frac => [:fbyp, :f_fpr_ex7_reload_frac]
  port :f_fpr_ex8_reload_sign => [:fbyp, :f_fpr_ex8_reload_sign]
  port :f_fpr_ex8_reload_expo => [:fbyp, :f_fpr_ex8_reload_expo]
  port :f_fpr_ex8_reload_frac => [:fbyp, :f_fpr_ex8_reload_frac]
  port :f_fpr_ex1_a_sign => [:fbyp, :f_fpr_ex1_a_sign]
  port :f_fpr_ex1_a_expo => [:fbyp, :f_fpr_ex1_a_expo]
  port :f_fpr_ex1_a_frac => [:fbyp, :f_fpr_ex1_a_frac]
  port :f_fpr_ex1_c_sign => [:fbyp, :f_fpr_ex1_c_sign]
  port :f_fpr_ex1_c_expo => [:fbyp, :f_fpr_ex1_c_expo]
  port :f_fpr_ex1_c_frac => [:fbyp, :f_fpr_ex1_c_frac]
  port :f_fpr_ex1_b_sign => [:fbyp, :f_fpr_ex1_b_sign]
  port :f_fpr_ex1_b_expo => [:fbyp, :f_fpr_ex1_b_expo]
  port :f_fpr_ex1_b_frac => [:fbyp, :f_fpr_ex1_b_frac]
  port :f_fpr_ex1_s_sign => [:fbyp, :f_fpr_ex1_s_sign]
  port :f_fpr_ex1_s_expo => [:fbyp, :f_fpr_ex1_s_expo]
  port :f_fpr_ex1_s_frac => [:fbyp, :f_fpr_ex1_s_frac]
  port :f_dcd_ex1_aop_valid => [:fbyp, :f_dcd_ex1_aop_valid]
  port :f_dcd_ex1_cop_valid => [:fbyp, :f_dcd_ex1_cop_valid]
  port :f_dcd_ex1_bop_valid => [:fbyp, :f_dcd_ex1_bop_valid]
  port :f_dcd_ex1_sp => [:fbyp, :f_dcd_ex1_sp]
  port :f_dcd_ex1_to_integer_b => [:fbyp, :f_dcd_ex1_to_integer_b]
  port :f_dcd_ex1_emin_dp => [:fbyp, :f_dcd_ex1_emin_dp]
  port :f_dcd_ex1_emin_sp => [:fbyp, :f_dcd_ex1_emin_sp]
  port [:fbyp, :f_byp_ex1_s_sign] => :f_byp_ex1_s_sign
  port [:fbyp, :f_byp_ex1_s_expo] => :f_byp_ex1_s_expo
  port [:fbyp, :f_byp_ex1_s_frac] => :f_byp_ex1_s_frac
  port [:fbyp, :f_byp_fmt_ex2_a_expo] => :fbyp_f_byp_fmt_ex2_a_expo
  port [:fbyp, :f_byp_fmt_ex2_c_expo] => :fbyp_f_byp_fmt_ex2_c_expo
  port [:fbyp, :f_byp_fmt_ex2_b_expo] => :fbyp_f_byp_fmt_ex2_b_expo
  port [:fbyp, :f_byp_eie_ex2_a_expo] => :fbyp_f_byp_eie_ex2_a_expo
  port [:fbyp, :f_byp_eie_ex2_c_expo] => :fbyp_f_byp_eie_ex2_c_expo
  port [:fbyp, :f_byp_eie_ex2_b_expo] => :fbyp_f_byp_eie_ex2_b_expo
  port [:fbyp, :f_byp_alg_ex2_a_expo] => :fbyp_f_byp_alg_ex2_a_expo
  port [:fbyp, :f_byp_alg_ex2_c_expo] => :fbyp_f_byp_alg_ex2_c_expo
  port [:fbyp, :f_byp_alg_ex2_b_expo] => :fbyp_f_byp_alg_ex2_b_expo
  port [:fbyp, :f_byp_fmt_ex2_a_sign] => :f_byp_fmt_ex2_a_sign
  port [:fbyp, :f_byp_fmt_ex2_c_sign] => :f_byp_fmt_ex2_c_sign
  port [:fbyp, :f_byp_fmt_ex2_b_sign] => :f_byp_fmt_ex2_b_sign
  port [:fbyp, :f_byp_pic_ex2_a_sign] => :f_byp_pic_ex2_a_sign
  port [:fbyp, :f_byp_pic_ex2_c_sign] => :f_byp_pic_ex2_c_sign
  port [:fbyp, :f_byp_pic_ex2_b_sign] => :f_byp_pic_ex2_b_sign
  port [:fbyp, :f_byp_alg_ex2_b_sign] => :f_byp_alg_ex2_b_sign
  port [:fbyp, :f_byp_fmt_ex2_a_frac] => :fbyp_f_byp_fmt_ex2_a_frac
  port [:fbyp, :f_byp_fmt_ex2_c_frac] => :fbyp_f_byp_fmt_ex2_c_frac
  port [:fbyp, :f_byp_fmt_ex2_b_frac] => :fbyp_f_byp_fmt_ex2_b_frac
  port [:fbyp, :f_byp_alg_ex2_b_frac] => :fbyp_f_byp_alg_ex2_b_frac
  port [:fbyp, :f_byp_mul_ex2_a_frac] => :fbyp_f_byp_mul_ex2_a_frac
  port [:fbyp, :f_byp_mul_ex2_a_frac_17] => :f_byp_mul_ex2_a_frac_17
  port [:fbyp, :f_byp_mul_ex2_a_frac_35] => :f_byp_mul_ex2_a_frac_35
  port [:fbyp, :f_byp_mul_ex2_c_frac] => :fbyp_f_byp_mul_ex2_c_frac

  instance :ffmt, FuFmt
  port :vdd => [:ffmt, :vdd]
  port :gnd => [:ffmt, :gnd]
  port :clk => [:ffmt, :clk]
  port :rst => [:ffmt, :rst]
  port :clkoff_b => [:ffmt, :clkoff_b]
  port :act_dis => [:ffmt, :act_dis]
  port :flush => [:ffmt, :flush]
  port :ffmt_delay_lclkr => [:ffmt, :delay_lclkr]
  port :ffmt_mpw1_b => [:ffmt, :mpw1_b]
  port :ffmt_mpw2_b => [:ffmt, :mpw2_b]
  port :perv_fmt_sg_1 => [:ffmt, :sg_1]
  port :perv_fmt_thold_1 => [:ffmt, :thold_1]
  port :perv_fmt_fpu_enable => [:ffmt, :fpu_enable]
  port :ffmt_f_fmt_si => [:ffmt, :f_fmt_si]
  port [:ffmt, :f_fmt_so] => :ffmt_f_fmt_so
  port :f_dcd_ex1_act => [:ffmt, :ex1_act]
  port :f_pic_fmt_ex2_act => [:ffmt, :ex2_act]
  port :f_dcd_ex2_perr_force_c => [:ffmt, :f_dcd_ex2_perr_force_c]
  port :f_dcd_ex2_perr_fsel_ovrd => [:ffmt, :f_dcd_ex2_perr_fsel_ovrd]
  port :f_pic_ex2_ftdiv => [:ffmt, :f_pic_ex2_ftdiv]
  port [:ffmt, :f_fmt_ex3_be_den] => :f_fmt_ex3_be_den
  port :f_byp_fmt_ex2_a_sign => [:ffmt, :f_byp_fmt_ex2_a_sign]
  port :f_byp_fmt_ex2_c_sign => [:ffmt, :f_byp_fmt_ex2_c_sign]
  port :f_byp_fmt_ex2_b_sign => [:ffmt, :f_byp_fmt_ex2_b_sign]
  port :f_byp_fmt_ex2_a_expo => [:ffmt, :f_byp_fmt_ex2_a_expo]
  port :f_byp_fmt_ex2_c_expo => [:ffmt, :f_byp_fmt_ex2_c_expo]
  port :f_byp_fmt_ex2_b_expo => [:ffmt, :f_byp_fmt_ex2_b_expo]
  port :f_byp_fmt_ex2_a_frac => [:ffmt, :f_byp_fmt_ex2_a_frac]
  port :f_byp_fmt_ex2_c_frac => [:ffmt, :f_byp_fmt_ex2_c_frac]
  port :f_byp_fmt_ex2_b_frac => [:ffmt, :f_byp_fmt_ex2_b_frac]
  port :f_dcd_ex1_aop_valid => [:ffmt, :f_dcd_ex1_aop_valid]
  port :f_dcd_ex1_cop_valid => [:ffmt, :f_dcd_ex1_cop_valid]
  port :f_dcd_ex1_bop_valid => [:ffmt, :f_dcd_ex1_bop_valid]
  port :f_dcd_ex1_from_integer_b => [:ffmt, :f_dcd_ex1_from_integer_b]
  port :f_dcd_ex1_fsel_b => [:ffmt, :f_dcd_ex1_fsel_b]
  port :f_dcd_ex1_force_pass_b => [:ffmt, :f_dcd_ex1_force_pass_b]
  port :f_dcd_ex1_sp => [:ffmt, :f_dcd_ex1_sp]
  port :f_pic_ex2_flush_en_sp => [:ffmt, :f_pic_ex2_flush_en_sp]
  port :f_pic_ex2_flush_en_dp => [:ffmt, :f_pic_ex2_flush_en_dp]
  port :f_pic_ex2_nj_deni => [:ffmt, :f_pic_ex2_nj_deni]
  port :f_dcd_ex1_uc_end => [:ffmt, :f_dcd_ex1_uc_end]
  port :f_dcd_ex1_uc_mid => [:ffmt, :f_dcd_ex1_uc_mid]
  port :f_dcd_ex1_uc_special => [:ffmt, :f_dcd_ex1_uc_special]
  port :f_dcd_ex1_sgncpy_b => [:ffmt, :f_dcd_ex1_sgncpy_b]
  port :f_dcd_ex2_divsqrt_v => [:ffmt, :f_dcd_ex2_divsqrt_v]
  port [:ffmt, :f_fmt_ex3_lu_den_recip] => :f_fmt_ex3_lu_den_recip
  port [:ffmt, :f_fmt_ex3_lu_den_rsqrto] => :f_fmt_ex3_lu_den_rsqrto
  port [:ffmt, :f_fmt_ex2_bop_byt] => :ffmt_f_fmt_ex2_bop_byt
  port [:ffmt, :f_fmt_ex2_a_zero] => :f_fmt_ex2_a_zero
  port [:ffmt, :f_fmt_ex2_a_zero_dsq] => :f_fmt_ex2_a_zero_dsq
  port [:ffmt, :f_fmt_ex2_a_expo_max] => :f_fmt_ex2_a_expo_max
  port [:ffmt, :f_fmt_ex2_a_expo_max_dsq] => :f_fmt_ex2_a_expo_max_dsq
  port [:ffmt, :f_fmt_ex2_a_frac_zero] => :f_fmt_ex2_a_frac_zero
  port [:ffmt, :f_fmt_ex2_a_frac_msb] => :f_fmt_ex2_a_frac_msb
  port [:ffmt, :f_fmt_ex2_c_zero] => :f_fmt_ex2_c_zero
  port [:ffmt, :f_fmt_ex2_c_expo_max] => :f_fmt_ex2_c_expo_max
  port [:ffmt, :f_fmt_ex2_c_frac_zero] => :f_fmt_ex2_c_frac_zero
  port [:ffmt, :f_fmt_ex2_c_frac_msb] => :f_fmt_ex2_c_frac_msb
  port [:ffmt, :f_fmt_ex2_b_zero] => :f_fmt_ex2_b_zero
  port [:ffmt, :f_fmt_ex2_b_zero_dsq] => :f_fmt_ex2_b_zero_dsq
  port [:ffmt, :f_fmt_ex2_b_expo_max] => :f_fmt_ex2_b_expo_max
  port [:ffmt, :f_fmt_ex2_b_expo_max_dsq] => :f_fmt_ex2_b_expo_max_dsq
  port [:ffmt, :f_fmt_ex2_b_frac_zero] => :f_fmt_ex2_b_frac_zero
  port [:ffmt, :f_fmt_ex2_b_frac_msb] => :f_fmt_ex2_b_frac_msb
  port [:ffmt, :f_fmt_ex2_b_imp] => :f_fmt_ex2_b_imp
  port [:ffmt, :f_fmt_ex2_b_frac_z32] => :f_fmt_ex2_b_frac_z32
  port [:ffmt, :f_fmt_ex2_prod_zero] => :f_fmt_ex2_prod_zero
  port [:ffmt, :f_fmt_ex2_pass_sel] => :f_fmt_ex2_pass_sel
  port [:ffmt, :f_fmt_ex2_sp_invalid] => :f_fmt_ex2_sp_invalid
  port [:ffmt, :f_fmt_ex2_bexpu_le126] => :f_fmt_ex2_bexpu_le126
  port [:ffmt, :f_fmt_ex2_gt126] => :f_fmt_ex2_gt126
  port [:ffmt, :f_fmt_ex2_ge128] => :f_fmt_ex2_ge128
  port [:ffmt, :f_fmt_ex2_inf_and_beyond_sp] => :f_fmt_ex2_inf_and_beyond_sp
  port [:ffmt, :f_mad_ex3_uc_a_expo_den] => :f_mad_ex3_uc_a_expo_den
  port [:ffmt, :f_mad_ex3_uc_a_expo_den_sp] => :f_mad_ex3_uc_a_expo_den_sp
  port [:ffmt, :f_ex3_b_den_flush] => :f_ex3_b_den_flush
  port [:ffmt, :f_fmt_ex3_fsel_bsel] => :f_fmt_ex3_fsel_bsel
  port [:ffmt, :f_fmt_ex3_pass_sign] => :f_fmt_ex3_pass_sign
  port [:ffmt, :f_fmt_ex3_pass_msb] => :f_fmt_ex3_pass_msb
  port [:ffmt, :f_fmt_ex2_b_frac] => :ffmt_f_fmt_ex2_b_frac
  port [:ffmt, :f_fmt_ex2_b_sign_gst] => :f_fmt_ex2_b_sign_gst
  port [:ffmt, :f_fmt_ex2_b_expo_gst_b] => :ffmt_f_fmt_ex2_b_expo_gst_b
  port [:ffmt, :f_fmt_ex2_a_sign_div] => :f_fmt_ex2_a_sign_div
  port [:ffmt, :f_fmt_ex2_a_expo_div_b] => :f_fmt_ex2_a_expo_div_b
  port [:ffmt, :f_fmt_ex2_a_frac_div] => :f_fmt_ex2_a_frac_div
  port [:ffmt, :f_fmt_ex2_b_sign_div] => :f_fmt_ex2_b_sign_div
  port [:ffmt, :f_fmt_ex2_b_expo_div_b] => :f_fmt_ex2_b_expo_div_b
  port [:ffmt, :f_fmt_ex2_b_frac_div] => :f_fmt_ex2_b_frac_div
  port :f_fpr_ex2_a_par => [:ffmt, :f_fpr_ex2_a_par]
  port :f_fpr_ex2_c_par => [:ffmt, :f_fpr_ex2_c_par]
  port :f_fpr_ex2_b_par => [:ffmt, :f_fpr_ex2_b_par]
  port [:ffmt, :f_mad_ex3_a_parity_check] => :f_mad_ex3_a_parity_check
  port [:ffmt, :f_mad_ex3_c_parity_check] => :f_mad_ex3_c_parity_check
  port [:ffmt, :f_mad_ex3_b_parity_check] => :f_mad_ex3_b_parity_check
  port [:ffmt, :f_fmt_ex3_ae_ge_54] => :f_fmt_ex3_ae_ge_54
  port [:ffmt, :f_fmt_ex3_be_ge_54] => :f_fmt_ex3_be_ge_54
  port [:ffmt, :f_fmt_ex3_be_ge_2] => :f_fmt_ex3_be_ge_2
  port [:ffmt, :f_fmt_ex3_be_ge_2044] => :f_fmt_ex3_be_ge_2044
  port [:ffmt, :f_fmt_ex3_tdiv_rng_chk] => :f_fmt_ex3_tdiv_rng_chk
  port [:ffmt, :f_fmt_ex3_pass_frac] => :ffmt_f_fmt_ex3_pass_frac

  instance :feie, FuEie
  port :vdd => [:feie, :vdd]
  port :gnd => [:feie, :gnd]
  port :clk => [:feie, :clk]
  port :rst => [:feie, :rst]
  port :clkoff_b => [:feie, :clkoff_b]
  port :act_dis => [:feie, :act_dis]
  port :flush => [:feie, :flush]
  port :feie_delay_lclkr => [:feie, :delay_lclkr]
  port :feie_mpw1_b => [:feie, :mpw1_b]
  port :feie_mpw2_b => [:feie, :mpw2_b]
  port :perv_eie_sg_1 => [:feie, :sg_1]
  port :perv_eie_thold_1 => [:feie, :thold_1]
  port :perv_eie_fpu_enable => [:feie, :fpu_enable]
  port :feie_f_eie_si => [:feie, :f_eie_si]
  port [:feie, :f_eie_so] => :feie_f_eie_so
  port :f_pic_eie_ex2_act => [:feie, :ex2_act]
  port :f_byp_eie_ex2_a_expo => [:feie, :f_byp_eie_ex2_a_expo]
  port :f_byp_eie_ex2_c_expo => [:feie, :f_byp_eie_ex2_c_expo]
  port :f_byp_eie_ex2_b_expo => [:feie, :f_byp_eie_ex2_b_expo]
  port :f_pic_ex2_from_integer => [:feie, :f_pic_ex2_from_integer]
  port :f_pic_ex2_fsel => [:feie, :f_pic_ex2_fsel]
  port :f_pic_ex3_frsp_ue1 => [:feie, :f_pic_ex3_frsp_ue1]
  port :f_alg_ex3_sel_byp => [:feie, :f_alg_ex3_sel_byp]
  port :f_fmt_ex3_fsel_bsel => [:feie, :f_fmt_ex3_fsel_bsel]
  port :f_pic_ex3_force_sel_bexp => [:feie, :f_pic_ex3_force_sel_bexp]
  port :f_pic_ex3_sp_b => [:feie, :f_pic_ex3_sp_b]
  port :f_pic_ex3_math_bzer_b => [:feie, :f_pic_ex3_math_bzer_b]
  port [:feie, :f_eie_ex3_tbl_expo] => :feie_f_eie_ex3_tbl_expo
  port [:feie, :f_eie_ex3_lt_bias] => :f_eie_ex3_lt_bias
  port [:feie, :f_eie_ex3_eq_bias_m1] => :f_eie_ex3_eq_bias_m1
  port [:feie, :f_eie_ex3_wd_ov] => :f_eie_ex3_wd_ov
  port [:feie, :f_eie_ex3_dw_ov] => :f_eie_ex3_dw_ov
  port [:feie, :f_eie_ex3_wd_ov_if] => :f_eie_ex3_wd_ov_if
  port [:feie, :f_eie_ex3_dw_ov_if] => :f_eie_ex3_dw_ov_if
  port [:feie, :f_eie_ex3_lzo_expo] => :feie_f_eie_ex3_lzo_expo
  port [:feie, :f_eie_ex3_b_expo] => :feie_f_eie_ex3_b_expo
  port [:feie, :f_eie_ex3_use_bexp] => :f_eie_ex3_use_bexp
  port [:feie, :f_eie_ex4_iexp] => :feie_f_eie_ex4_iexp

  instance :feov, FuEov
  port :vdd => [:feov, :vdd]
  port :gnd => [:feov, :gnd]
  port :clk => [:feov, :clk]
  port :rst => [:feov, :rst]
  port :clkoff_b => [:feov, :clkoff_b]
  port :act_dis => [:feov, :act_dis]
  port :flush => [:feov, :flush]
  port :feov_delay_lclkr => [:feov, :delay_lclkr]
  port :feov_mpw1_b => [:feov, :mpw1_b]
  port :mpw2_b => [:feov, :mpw2_b]
  port :perv_eov_sg_1 => [:feov, :sg_1]
  port :perv_eov_thold_1 => [:feov, :thold_1]
  port :perv_eov_fpu_enable => [:feov, :fpu_enable]
  port :feov_f_eov_si => [:feov, :f_eov_si]
  port [:feov, :f_eov_so] => :feov_f_eov_so
  port :f_pic_eov_ex3_act_b => [:feov, :ex3_act_b]
  port :f_tbl_ex5_unf_expo => [:feov, :f_tbl_ex5_unf_expo]
  port :f_tbe_ex4_may_ov => [:feov, :f_tbe_ex4_may_ov]
  port :f_tbe_ex4_res_expo => [:feov, :f_tbe_ex4_expo]
  port :f_pic_ex4_sel_est => [:feov, :f_pic_ex4_sel_est]
  port :f_eie_ex4_iexp => [:feov, :f_eie_ex4_iexp]
  port :f_pic_ex4_sp_b => [:feov, :f_pic_ex4_sp_b]
  port :f_pic_ex5_oe => [:feov, :f_pic_ex5_oe]
  port :f_pic_ex5_ue => [:feov, :f_pic_ex5_ue]
  port :f_pic_ex5_ov_en => [:feov, :f_pic_ex5_ov_en]
  port :f_pic_ex5_uf_en => [:feov, :f_pic_ex5_uf_en]
  port :f_pic_ex5_spec_sel_k_e => [:feov, :f_pic_ex5_spec_sel_k_e]
  port :f_pic_ex5_spec_sel_k_f => [:feov, :f_pic_ex5_spec_sel_k_f]
  port :feov_f_pic_ex5_sel_ov_spec => [:feov, :f_pic_ex5_sel_ov_spec]
  port :f_pic_ex5_to_int_ov_all => [:feov, :f_pic_ex5_to_int_ov_all]
  port :f_lza_ex5_sh_rgt_en_eov => [:feov, :f_lza_ex5_sh_rgt_en_eov]
  port :f_lza_ex5_lza_amt_eov => [:feov, :f_lza_ex5_lza_amt_eov]
  port :f_lza_ex5_no_lza_edge => [:feov, :f_lza_ex5_no_lza_edge]
  port :f_nrm_ex5_extra_shift => [:feov, :f_nrm_ex5_extra_shift]
  port [:feov, :f_eov_ex5_may_ovf] => :f_eov_ex5_may_ovf
  port [:feov, :f_eov_ex6_sel_k_f] => :f_eov_ex6_sel_k_f
  port [:feov, :f_eov_ex6_sel_k_e] => :f_eov_ex6_sel_k_e
  port [:feov, :f_eov_ex6_sel_kif_f] => :f_eov_ex6_sel_kif_f
  port [:feov, :f_eov_ex6_sel_kif_e] => :f_eov_ex6_sel_kif_e
  port [:feov, :f_eov_ex6_unf_expo] => :f_eov_ex6_unf_expo
  port [:feov, :f_eov_ex6_ovf_expo] => :f_eov_ex6_ovf_expo
  port [:feov, :f_eov_ex6_ovf_if_expo] => :f_eov_ex6_ovf_if_expo
  port [:feov, :f_eov_ex6_expo_p0] => :feov_f_eov_ex6_expo_p0
  port [:feov, :f_eov_ex6_expo_p1] => :feov_f_eov_ex6_expo_p1
  port [:feov, :f_eov_ex6_expo_p0_ue1oe1] => :feov_f_eov_ex6_expo_p0_ue1oe1
  port [:feov, :f_eov_ex6_expo_p1_ue1oe1] => :feov_f_eov_ex6_expo_p1_ue1oe1

  instance :fmul, TriFuMul
  port :vdd => [:fmul, :vdd]
  port :gnd => [:fmul, :gnd]
  port :clk => [:fmul, :clk]
  port :rst => [:fmul, :rst]
  port :clkoff_b => [:fmul, :clkoff_b]
  port :act_dis => [:fmul, :act_dis]
  port :flush => [:fmul, :flush]
  port :fmul_delay_lclkr => [:fmul, :delay_lclkr]
  port :fmul_mpw1_b => [:fmul, :mpw1_b]
  port :fmul_mpw2_b => [:fmul, :mpw2_b]
  port :perv_mul_sg_1 => [:fmul, :sg_1]
  port :perv_mul_thold_1 => [:fmul, :thold_1]
  port :perv_mul_fpu_enable => [:fmul, :fpu_enable]
  port :fmul_f_mul_si => [:fmul, :f_mul_si]
  port [:fmul, :f_mul_so] => :fmul_f_mul_so
  port :f_pic_mul_ex2_act => [:fmul, :ex2_act]
  port :f_byp_mul_ex2_a_frac => [:fmul, :f_fmt_ex2_a_frac]
  port :f_byp_mul_ex2_a_frac_17 => [:fmul, :f_fmt_ex2_a_frac_17]
  port :f_byp_mul_ex2_a_frac_35 => [:fmul, :f_fmt_ex2_a_frac_35]
  port :f_byp_mul_ex2_c_frac => [:fmul, :f_fmt_ex2_c_frac]
  port [:fmul, :f_mul_ex3_sum] => :fmul_f_mul_ex3_sum
  port [:fmul, :f_mul_ex3_car] => :fmul_f_mul_ex3_car

  instance :falg, FuAlg
  port :vdd => [:falg, :vdd]
  port :gnd => [:falg, :gnd]
  port :clk => [:falg, :clk]
  port :rst => [:falg, :rst]
  port :clkoff_b => [:falg, :clkoff_b]
  port :act_dis => [:falg, :act_dis]
  port :flush => [:falg, :flush]
  port :falg_delay_lclkr => [:falg, :delay_lclkr]
  port :falg_mpw1_b => [:falg, :mpw1_b]
  port :falg_mpw2_b => [:falg, :mpw2_b]
  port :perv_alg_sg_1 => [:falg, :sg_1]
  port :perv_alg_thold_1 => [:falg, :thold_1]
  port :perv_alg_fpu_enable => [:falg, :fpu_enable]
  port :falg_f_alg_si => [:falg, :f_alg_si]
  port [:falg, :f_alg_so] => :falg_f_alg_so
  port :f_dcd_ex1_act => [:falg, :ex1_act]
  port :f_pic_alg_ex2_act => [:falg, :ex2_act]
  port :f_byp_alg_ex2_b_expo => [:falg, :f_byp_alg_ex2_b_expo]
  port :f_byp_alg_ex2_a_expo => [:falg, :f_byp_alg_ex2_a_expo]
  port :f_byp_alg_ex2_c_expo => [:falg, :f_byp_alg_ex2_c_expo]
  port :f_byp_alg_ex2_b_frac => [:falg, :f_byp_alg_ex2_b_frac]
  port :f_byp_alg_ex2_b_sign => [:falg, :f_byp_alg_ex2_b_sign]
  port :f_fmt_ex2_prod_zero => [:falg, :f_fmt_ex2_prod_zero]
  port :f_fmt_ex2_b_zero => [:falg, :f_fmt_ex2_b_zero]
  port :f_fmt_ex2_pass_sel => [:falg, :f_fmt_ex2_pass_sel]
  port :f_fmt_ex3_pass_frac => [:falg, :f_fmt_ex3_pass_frac]
  port :f_dcd_ex1_sp => [:falg, :f_dcd_ex1_sp]
  port :f_dcd_ex1_from_integer_b => [:falg, :f_dcd_ex1_from_integer_b]
  port :f_dcd_ex1_to_integer_b => [:falg, :f_dcd_ex1_to_integer_b]
  port :f_dcd_ex1_word_b => [:falg, :f_dcd_ex1_word_b]
  port :f_dcd_ex1_uns_b => [:falg, :f_dcd_ex1_uns_b]
  port :f_pic_ex2_rnd_to_int => [:falg, :f_pic_ex2_rnd_to_int]
  port :f_pic_ex2_frsp_ue1 => [:falg, :f_pic_ex2_frsp_ue1]
  port :f_pic_ex2_effsub_raw => [:falg, :f_pic_ex2_effsub_raw]
  port :f_pic_ex2_sh_unf_ig_b => [:falg, :f_pic_ex2_sh_unf_ig_b]
  port :f_pic_ex2_sh_unf_do => [:falg, :f_pic_ex2_sh_unf_do]
  port :f_pic_ex2_sh_ovf_ig_b => [:falg, :f_pic_ex2_sh_ovf_ig_b]
  port :f_pic_ex2_sh_ovf_do => [:falg, :f_pic_ex2_sh_ovf_do]
  port :f_pic_ex3_rnd_nr => [:falg, :f_pic_ex3_rnd_nr]
  port :f_pic_ex3_rnd_inf_ok => [:falg, :f_pic_ex3_rnd_inf_ok]
  port [:falg, :f_alg_ex2_sign_frmw] => :f_alg_ex2_sign_frmw
  port [:falg, :f_alg_ex3_byp_nonflip] => :f_alg_ex3_byp_nonflip
  port [:falg, :f_alg_ex3_res] => :falg_f_alg_ex3_res
  port [:falg, :f_alg_ex3_sel_byp] => :f_alg_ex3_sel_byp
  port [:falg, :f_alg_ex3_effsub_eac_b] => :f_alg_ex3_effsub_eac_b
  port [:falg, :f_alg_ex3_prod_z] => :f_alg_ex3_prod_z
  port [:falg, :f_alg_ex3_sh_unf] => :f_alg_ex3_sh_unf
  port [:falg, :f_alg_ex3_sh_ovf] => :f_alg_ex3_sh_ovf
  port [:falg, :f_alg_ex4_frc_sel_p1] => :f_alg_ex4_frc_sel_p1
  port [:falg, :f_alg_ex4_sticky] => :f_alg_ex4_sticky
  port [:falg, :f_alg_ex4_int_fr] => :f_alg_ex4_int_fr
  port [:falg, :f_alg_ex4_int_fi] => :f_alg_ex4_int_fi

  instance :fsa3, FuSa3
  port :vdd => [:fsa3, :vdd]
  port :gnd => [:fsa3, :gnd]
  port :clk => [:fsa3, :clk]
  port :rst => [:fsa3, :rst]
  port :clkoff_b => [:fsa3, :clkoff_b]
  port :act_dis => [:fsa3, :act_dis]
  port :flush => [:fsa3, :flush]
  port :fsa3_delay_lclkr => [:fsa3, :delay_lclkr]
  port :fsa3_mpw1_b => [:fsa3, :mpw1_b]
  port :fsa3_mpw2_b => [:fsa3, :mpw2_b]
  port :perv_sa3_sg_1 => [:fsa3, :sg_1]
  port :perv_sa3_thold_1 => [:fsa3, :thold_1]
  port :perv_sa3_fpu_enable => [:fsa3, :fpu_enable]
  port :fsa3_f_sa3_si => [:fsa3, :f_sa3_si]
  port [:fsa3, :f_sa3_so] => :fsa3_f_sa3_so
  port :f_pic_add_ex2_act_b => [:fsa3, :ex2_act_b]
  port :f_mul_ex3_sum => [:fsa3, :f_mul_ex3_sum]
  port :f_mul_ex3_car => [:fsa3, :f_mul_ex3_car]
  port :f_alg_ex3_res => [:fsa3, :f_alg_ex3_res]
  port [:fsa3, :f_sa3_ex4_s_lza] => :fsa3_f_sa3_ex4_s_lza
  port [:fsa3, :f_sa3_ex4_c_lza] => :fsa3_f_sa3_ex4_c_lza
  port [:fsa3, :f_sa3_ex4_s_add] => :fsa3_f_sa3_ex4_s_add
  port [:fsa3, :f_sa3_ex4_c_add] => :fsa3_f_sa3_ex4_c_add

  instance :fadd, FuAdd
  port :vdd => [:fadd, :vdd]
  port :gnd => [:fadd, :gnd]
  port :clk => [:fadd, :clk]
  port :rst => [:fadd, :rst]
  port :clkoff_b => [:fadd, :clkoff_b]
  port :act_dis => [:fadd, :act_dis]
  port :flush => [:fadd, :flush]
  port :fadd_delay_lclkr => [:fadd, :delay_lclkr]
  port :fadd_mpw1_b => [:fadd, :mpw1_b]
  port :fadd_mpw2_b => [:fadd, :mpw2_b]
  port :perv_add_sg_1 => [:fadd, :sg_1]
  port :perv_add_thold_1 => [:fadd, :thold_1]
  port :perv_add_fpu_enable => [:fadd, :fpu_enable]
  port :fadd_f_add_si => [:fadd, :f_add_si]
  port [:fadd, :f_add_so] => :fadd_f_add_so
  port :f_pic_add_ex2_act_b => [:fadd, :ex2_act_b]
  port :f_sa3_ex4_s_add => [:fadd, :f_sa3_ex4_s]
  port :f_sa3_ex4_c_add => [:fadd, :f_sa3_ex4_c]
  port :f_alg_ex4_frc_sel_p1 => [:fadd, :f_alg_ex4_frc_sel_p1]
  port :f_alg_ex4_sticky => [:fadd, :f_alg_ex4_sticky]
  port :f_alg_ex3_effsub_eac_b => [:fadd, :f_alg_ex3_effsub_eac_b]
  port :f_alg_ex3_prod_z => [:fadd, :f_alg_ex3_prod_z]
  port :f_pic_ex4_is_gt => [:fadd, :f_pic_ex4_is_gt]
  port :f_pic_ex4_is_lt => [:fadd, :f_pic_ex4_is_lt]
  port :f_pic_ex4_is_eq => [:fadd, :f_pic_ex4_is_eq]
  port :f_pic_ex4_is_nan => [:fadd, :f_pic_ex4_is_nan]
  port :f_pic_ex4_cmp_sgnpos => [:fadd, :f_pic_ex4_cmp_sgnpos]
  port :f_pic_ex4_cmp_sgnneg => [:fadd, :f_pic_ex4_cmp_sgnneg]
  port [:fadd, :f_add_ex5_res] => :fadd_f_add_ex5_res
  port [:fadd, :f_add_ex5_flag_nan] => :f_add_ex5_flag_nan
  port [:fadd, :f_add_ex5_flag_gt] => :f_add_ex5_flag_gt
  port [:fadd, :f_add_ex5_flag_lt] => :f_add_ex5_flag_lt
  port [:fadd, :f_add_ex5_flag_eq] => :f_add_ex5_flag_eq
  port [:fadd, :f_add_ex5_fpcc_iu] => :fadd_f_add_ex5_fpcc_iu
  port [:fadd, :f_add_ex5_sign_carry] => :f_add_ex5_sign_carry
  port [:fadd, :f_add_ex5_to_int_ovf_wd] => :fadd_f_add_ex5_to_int_ovf_wd
  port [:fadd, :f_add_ex5_to_int_ovf_dw] => :fadd_f_add_ex5_to_int_ovf_dw
  port [:fadd, :f_add_ex5_sticky] => :f_add_ex5_sticky

  instance :flze, FuLze
  port :vdd => [:flze, :vdd]
  port :gnd => [:flze, :gnd]
  port :clk => [:flze, :clk]
  port :rst => [:flze, :rst]
  port :clkoff_b => [:flze, :clkoff_b]
  port :act_dis => [:flze, :act_dis]
  port :flush => [:flze, :flush]
  port :flze_delay_lclkr => [:flze, :delay_lclkr]
  port :flze_mpw1_b => [:flze, :mpw1_b]
  port :flze_mpw2_b => [:flze, :mpw2_b]
  port :perv_lza_sg_1 => [:flze, :sg_1]
  port :perv_lza_thold_1 => [:flze, :thold_1]
  port :perv_lza_fpu_enable => [:flze, :fpu_enable]
  port :flze_f_lze_si => [:flze, :f_lze_si]
  port [:flze, :f_lze_so] => :flze_f_lze_so
  port :f_pic_lza_ex2_act_b => [:flze, :ex2_act_b]
  port :f_eie_ex3_lzo_expo => [:flze, :f_eie_ex3_lzo_expo]
  port :f_eie_ex3_b_expo => [:flze, :f_eie_ex3_b_expo]
  port :f_eie_ex3_use_bexp => [:flze, :f_eie_ex3_use_bexp]
  port :f_pic_ex3_lzo_dis_prod => [:flze, :f_pic_ex3_lzo_dis_prod]
  port :f_pic_ex3_sp_lzo => [:flze, :f_pic_ex3_sp_lzo]
  port :f_pic_ex3_est_recip => [:flze, :f_pic_ex3_est_recip]
  port :f_pic_ex3_est_rsqrt => [:flze, :f_pic_ex3_est_rsqrt]
  port :flze_f_fmt_ex3_pass_msb_dp => [:flze, :f_fmt_ex3_pass_msb_dp]
  port :f_pic_ex3_frsp_ue1 => [:flze, :f_pic_ex3_frsp_ue1]
  port :f_alg_ex3_byp_nonflip => [:flze, :f_alg_ex3_byp_nonflip]
  port :f_pic_ex3_b_valid => [:flze, :f_pic_ex3_b_valid]
  port :f_alg_ex3_sel_byp => [:flze, :f_alg_ex3_sel_byp]
  port :f_pic_ex3_to_integer => [:flze, :f_pic_ex3_to_integer]
  port :f_pic_ex3_prenorm => [:flze, :f_pic_ex3_prenorm]
  port [:flze, :f_lze_ex3_lzo_din] => :flze_f_lze_ex3_lzo_din
  port [:flze, :f_lze_ex4_sh_rgt_amt] => :flze_f_lze_ex4_sh_rgt_amt
  port [:flze, :f_lze_ex4_sh_rgt_en] => :f_lze_ex4_sh_rgt_en

  instance :flza, FuLza
  port :vdd => [:flza, :vdd]
  port :gnd => [:flza, :gnd]
  port :clk => [:flza, :clk]
  port :rst => [:flza, :rst]
  port :clkoff_b => [:flza, :clkoff_b]
  port :act_dis => [:flza, :act_dis]
  port :flush => [:flza, :flush]
  port :flza_delay_lclkr => [:flza, :delay_lclkr]
  port :flza_mpw1_b => [:flza, :mpw1_b]
  port :flza_mpw2_b => [:flza, :mpw2_b]
  port :perv_lza_sg_1 => [:flza, :sg_1]
  port :perv_lza_thold_1 => [:flza, :thold_1]
  port :perv_lza_fpu_enable => [:flza, :fpu_enable]
  port :flza_f_lza_si => [:flza, :f_lza_si]
  port [:flza, :f_lza_so] => :flza_f_lza_so
  port :f_pic_lza_ex2_act_b => [:flza, :ex2_act_b]
  port :f_sa3_ex4_s_lza => [:flza, :f_sa3_ex4_s]
  port :f_sa3_ex4_c_lza => [:flza, :f_sa3_ex4_c]
  port :f_alg_ex3_effsub_eac_b => [:flza, :f_alg_ex3_effsub_eac_b]
  port :f_lze_ex3_lzo_din => [:flza, :f_lze_ex3_lzo_din]
  port :f_lze_ex4_sh_rgt_amt => [:flza, :f_lze_ex4_sh_rgt_amt]
  port :f_lze_ex4_sh_rgt_en => [:flza, :f_lze_ex4_sh_rgt_en]
  port [:flza, :f_lza_ex5_no_lza_edge] => :f_lza_ex5_no_lza_edge
  port [:flza, :f_lza_ex5_lza_amt] => :flza_f_lza_ex5_lza_amt
  port [:flza, :f_lza_ex5_lza_dcd64_cp1] => :flza_f_lza_ex5_lza_dcd64_cp1
  port [:flza, :f_lza_ex5_lza_dcd64_cp2] => :flza_f_lza_ex5_lza_dcd64_cp2
  port [:flza, :f_lza_ex5_lza_dcd64_cp3] => :flza_f_lza_ex5_lza_dcd64_cp3
  port [:flza, :f_lza_ex5_sh_rgt_en] => :f_lza_ex5_sh_rgt_en
  port [:flza, :f_lza_ex5_sh_rgt_en_eov] => :f_lza_ex5_sh_rgt_en_eov
  port [:flza, :f_lza_ex5_lza_amt_eov] => :flza_f_lza_ex5_lza_amt_eov

  instance :fnrm, FuNrm
  port :vdd => [:fnrm, :vdd]
  port :gnd => [:fnrm, :gnd]
  port :clk => [:fnrm, :clk]
  port :rst => [:fnrm, :rst]
  port :clkoff_b => [:fnrm, :clkoff_b]
  port :act_dis => [:fnrm, :act_dis]
  port :flush => [:fnrm, :flush]
  port :fnrm_delay_lclkr => [:fnrm, :delay_lclkr]
  port :fnrm_mpw1_b => [:fnrm, :mpw1_b]
  port :mpw2_b => [:fnrm, :mpw2_b]
  port :perv_nrm_sg_1 => [:fnrm, :sg_1]
  port :perv_nrm_thold_1 => [:fnrm, :thold_1]
  port :perv_nrm_fpu_enable => [:fnrm, :fpu_enable]
  port :fnrm_f_nrm_si => [:fnrm, :f_nrm_si]
  port [:fnrm, :f_nrm_so] => :fnrm_f_nrm_so
  port :f_pic_nrm_ex4_act_b => [:fnrm, :ex4_act_b]
  port :f_lza_ex5_lza_amt => [:fnrm, :f_lza_ex5_lza_amt_cp1]
  port :f_lza_ex5_lza_dcd64_cp1 => [:fnrm, :f_lza_ex5_lza_dcd64_cp1]
  port :f_lza_ex5_lza_dcd64_cp2 => [:fnrm, :f_lza_ex5_lza_dcd64_cp2]
  port :f_lza_ex5_lza_dcd64_cp3 => [:fnrm, :f_lza_ex5_lza_dcd64_cp3]
  port :f_lza_ex5_sh_rgt_en => [:fnrm, :f_lza_ex5_sh_rgt_en]
  port :f_add_ex5_res => [:fnrm, :f_add_ex5_res]
  port :f_add_ex5_sticky => [:fnrm, :f_add_ex5_sticky]
  port :f_pic_ex5_byp_prod_nz => [:fnrm, :f_pic_ex5_byp_prod_nz]
  port [:fnrm, :f_nrm_ex6_res] => :fnrm_f_nrm_ex6_res
  port [:fnrm, :f_nrm_ex6_int_sign] => :f_nrm_ex6_int_sign
  port [:fnrm, :f_nrm_ex6_int_lsbs] => :fnrm_f_nrm_ex6_int_lsbs
  port [:fnrm, :f_nrm_ex6_nrm_sticky_dp] => :f_nrm_ex6_nrm_sticky_dp
  port [:fnrm, :f_nrm_ex6_nrm_guard_dp] => :f_nrm_ex6_nrm_guard_dp
  port [:fnrm, :f_nrm_ex6_nrm_lsb_dp] => :f_nrm_ex6_nrm_lsb_dp
  port [:fnrm, :f_nrm_ex6_nrm_sticky_sp] => :f_nrm_ex6_nrm_sticky_sp
  port [:fnrm, :f_nrm_ex6_nrm_guard_sp] => :f_nrm_ex6_nrm_guard_sp
  port [:fnrm, :f_nrm_ex6_nrm_lsb_sp] => :f_nrm_ex6_nrm_lsb_sp
  port [:fnrm, :f_nrm_ex6_exact_zero] => :f_nrm_ex6_exact_zero
  port [:fnrm, :f_nrm_ex5_extra_shift] => :f_nrm_ex5_extra_shift
  port [:fnrm, :f_nrm_ex6_fpscr_wr_dat_dfp] => :fnrm_f_nrm_ex6_fpscr_wr_dat_dfp
  port [:fnrm, :f_nrm_ex6_fpscr_wr_dat] => :fnrm_f_nrm_ex6_fpscr_wr_dat

  instance :frnd, FuRnd
  port :vdd => [:frnd, :vdd]
  port :gnd => [:frnd, :gnd]
  port :clk => [:frnd, :clk]
  port :rst => [:frnd, :rst]
  port :clkoff_b => [:frnd, :clkoff_b]
  port :act_dis => [:frnd, :act_dis]
  port :flush => [:frnd, :flush]
  port :frnd_delay_lclkr => [:frnd, :delay_lclkr]
  port :frnd_mpw1_b => [:frnd, :mpw1_b]
  port :frnd_mpw2_b => [:frnd, :mpw2_b]
  port :perv_rnd_sg_1 => [:frnd, :sg_1]
  port :perv_rnd_thold_1 => [:frnd, :thold_1]
  port :perv_rnd_fpu_enable => [:frnd, :fpu_enable]
  port :frnd_f_rnd_si => [:frnd, :f_rnd_si]
  port [:frnd, :f_rnd_so] => :frnd_f_rnd_so
  port :f_pic_rnd_ex4_act_b => [:frnd, :ex4_act_b]
  port :f_nrm_ex6_res => [:frnd, :f_nrm_ex6_res]
  port :f_nrm_ex6_int_lsbs => [:frnd, :f_nrm_ex6_int_lsbs]
  port :f_nrm_ex6_int_sign => [:frnd, :f_nrm_ex6_int_sign]
  port :f_nrm_ex6_nrm_sticky_dp => [:frnd, :f_nrm_ex6_nrm_sticky_dp]
  port :f_nrm_ex6_nrm_guard_dp => [:frnd, :f_nrm_ex6_nrm_guard_dp]
  port :f_nrm_ex6_nrm_lsb_dp => [:frnd, :f_nrm_ex6_nrm_lsb_dp]
  port :f_nrm_ex6_nrm_sticky_sp => [:frnd, :f_nrm_ex6_nrm_sticky_sp]
  port :f_nrm_ex6_nrm_guard_sp => [:frnd, :f_nrm_ex6_nrm_guard_sp]
  port :f_nrm_ex6_nrm_lsb_sp => [:frnd, :f_nrm_ex6_nrm_lsb_sp]
  port :f_nrm_ex6_exact_zero => [:frnd, :f_nrm_ex6_exact_zero]
  port :f_tbl_ex6_recip_den => [:frnd, :f_tbl_ex6_recip_den]
  port :f_pic_ex6_invert_sign => [:frnd, :f_pic_ex6_invert_sign]
  port :f_pic_ex6_en_exact_zero => [:frnd, :f_pic_ex6_en_exact_zero]
  port :f_pic_ex6_k_nan => [:frnd, :f_pic_ex6_k_nan]
  port :f_pic_ex6_k_inf => [:frnd, :f_pic_ex6_k_inf]
  port :f_pic_ex6_k_max => [:frnd, :f_pic_ex6_k_max]
  port :f_pic_ex6_k_zer => [:frnd, :f_pic_ex6_k_zer]
  port :f_pic_ex6_k_one => [:frnd, :f_pic_ex6_k_one]
  port :f_pic_ex6_k_int_maxpos => [:frnd, :f_pic_ex6_k_int_maxpos]
  port :f_pic_ex6_k_int_maxneg => [:frnd, :f_pic_ex6_k_int_maxneg]
  port :f_pic_ex6_k_int_zer => [:frnd, :f_pic_ex6_k_int_zer]
  port :f_pic_ex5_sel_est_b => [:frnd, :f_pic_ex5_sel_est_b]
  port :f_tbl_ex6_est_frac => [:frnd, :f_tbl_ex6_est_frac]
  port :f_pic_ex5_rnd_ni_b => [:frnd, :f_pic_ex5_rnd_ni_b]
  port :f_pic_ex5_rnd_nr_b => [:frnd, :f_pic_ex5_rnd_nr_b]
  port :f_pic_ex5_rnd_inf_ok_b => [:frnd, :f_pic_ex5_rnd_inf_ok_b]
  port :f_pic_ex6_uc_inc_lsb => [:frnd, :f_pic_ex6_uc_inc_lsb]
  port :f_pic_ex6_uc_guard => [:frnd, :f_pic_ex6_uc_guard]
  port :f_pic_ex6_uc_sticky => [:frnd, :f_pic_ex6_uc_sticky]
  port :f_pic_ex6_uc_g_v => [:frnd, :f_pic_ex6_uc_g_v]
  port :f_pic_ex6_uc_s_v => [:frnd, :f_pic_ex6_uc_s_v]
  port :f_pic_ex5_sel_fpscr_b => [:frnd, :f_pic_ex5_sel_fpscr_b]
  port :f_pic_ex5_to_integer_b => [:frnd, :f_pic_ex5_to_integer_b]
  port :f_pic_ex5_word_b => [:frnd, :f_pic_ex5_word_b]
  port :f_pic_ex5_uns_b => [:frnd, :f_pic_ex5_uns_b]
  port :f_pic_ex5_sp_b => [:frnd, :f_pic_ex5_sp_b]
  port :f_pic_ex5_spec_inf_b => [:frnd, :f_pic_ex5_spec_inf_b]
  port :f_pic_ex5_quiet_b => [:frnd, :f_pic_ex5_quiet_b]
  port :f_pic_ex5_nj_deno => [:frnd, :f_pic_ex5_nj_deno]
  port :f_pic_ex5_unf_en_ue0_b => [:frnd, :f_pic_ex5_unf_en_ue0_b]
  port :f_pic_ex5_unf_en_ue1_b => [:frnd, :f_pic_ex5_unf_en_ue1_b]
  port :f_pic_ex5_ovf_en_oe0_b => [:frnd, :f_pic_ex5_ovf_en_oe0_b]
  port :f_pic_ex5_ovf_en_oe1_b => [:frnd, :f_pic_ex5_ovf_en_oe1_b]
  port :f_pic_ex6_round_sign => [:frnd, :f_pic_ex6_round_sign]
  port :f_scr_ex6_fpscr_rd_dat_dfp => [:frnd, :f_scr_ex6_fpscr_rd_dat_dfp]
  port :f_scr_ex6_fpscr_rd_dat => [:frnd, :f_scr_ex6_fpscr_rd_dat]
  port :f_eov_ex6_sel_k_f => [:frnd, :f_eov_ex6_sel_k_f]
  port :f_eov_ex6_sel_k_e => [:frnd, :f_eov_ex6_sel_k_e]
  port :f_eov_ex6_sel_kif_f => [:frnd, :f_eov_ex6_sel_kif_f]
  port :f_eov_ex6_sel_kif_e => [:frnd, :f_eov_ex6_sel_kif_e]
  port :f_eov_ex6_ovf_expo => [:frnd, :f_eov_ex6_ovf_expo]
  port :f_eov_ex6_ovf_if_expo => [:frnd, :f_eov_ex6_ovf_if_expo]
  port :f_eov_ex6_unf_expo => [:frnd, :f_eov_ex6_unf_expo]
  port :f_eov_ex6_expo_p0 => [:frnd, :f_eov_ex6_expo_p0]
  port :f_eov_ex6_expo_p1 => [:frnd, :f_eov_ex6_expo_p1]
  port :f_eov_ex6_expo_p0_ue1oe1 => [:frnd, :f_eov_ex6_expo_p0_ue1oe1]
  port :f_eov_ex6_expo_p1_ue1oe1 => [:frnd, :f_eov_ex6_expo_p1_ue1oe1]
  port :f_pic_ex6_frsp => [:frnd, :f_pic_ex6_frsp]
  port :f_gst_ex6_logexp_v => [:frnd, :f_gst_ex6_logexp_v]
  port :f_gst_ex6_logexp_sign => [:frnd, :f_gst_ex6_logexp_sign]
  port :f_gst_ex6_logexp_exp => [:frnd, :f_gst_ex6_logexp_exp]
  port :f_gst_ex6_logexp_fract => [:frnd, :f_gst_ex6_logexp_fract]
  port :f_dsq_ex6_divsqrt_v_int => [:frnd, :f_dsq_ex6_divsqrt_v]
  port :f_dsq_ex6_divsqrt_sign => [:frnd, :f_dsq_ex6_divsqrt_sign]
  port :f_dsq_ex6_divsqrt_exp => [:frnd, :f_dsq_ex6_divsqrt_exp]
  port :f_dsq_ex6_divsqrt_fract => [:frnd, :f_dsq_ex6_divsqrt_fract]
  port :frnd_f_dsq_ex6_divsqrt_flag_fpscr => [:frnd, :f_dsq_ex6_divsqrt_flag_fpscr]
  port [:frnd, :f_rnd_ex7_res_sign] => :rnd_ex7_res_sign
  port [:frnd, :f_rnd_ex7_res_expo] => :frnd_f_rnd_ex7_res_expo
  port [:frnd, :f_rnd_ex7_res_frac] => :frnd_f_rnd_ex7_res_frac
  port [:frnd, :f_rnd_ex7_flag_up] => :f_rnd_ex7_flag_up
  port [:frnd, :f_rnd_ex7_flag_fi] => :f_rnd_ex7_flag_fi
  port [:frnd, :f_rnd_ex7_flag_ox] => :f_rnd_ex7_flag_ox
  port [:frnd, :f_rnd_ex7_flag_den] => :f_rnd_ex7_flag_den
  port [:frnd, :f_rnd_ex7_flag_sgn] => :f_rnd_ex7_flag_sgn
  port [:frnd, :f_rnd_ex7_flag_inf] => :f_rnd_ex7_flag_inf
  port [:frnd, :f_rnd_ex7_flag_zer] => :f_rnd_ex7_flag_zer
  port [:frnd, :f_rnd_ex7_flag_ux] => :f_rnd_ex7_flag_ux
  port [:frnd, :f_mad_ex7_uc_sign] => :f_mad_ex7_uc_sign
  port [:frnd, :f_mad_ex7_uc_zero] => :f_mad_ex7_uc_zero

  instance :fgst, FuGst
  port :vdd => [:fgst, :vdd]
  port :gnd => [:fgst, :gnd]
  port :clk => [:fgst, :clk]
  port :rst => [:fgst, :rst]
  port :clkoff_b => [:fgst, :clkoff_b]
  port :act_dis => [:fgst, :act_dis]
  port :flush => [:fgst, :flush]
  port :fgst_delay_lclkr => [:fgst, :delay_lclkr]
  port :fgst_mpw1_b => [:fgst, :mpw1_b]
  port :mpw2_b => [:fgst, :mpw2_b]
  port :perv_rnd_sg_1 => [:fgst, :sg_1]
  port :perv_rnd_thold_1 => [:fgst, :thold_1]
  port :perv_rnd_fpu_enable => [:fgst, :fpu_enable]
  port :fgst_f_gst_si => [:fgst, :f_gst_si]
  port [:fgst, :f_gst_so] => :fgst_f_gst_so
  port :f_dcd_ex1_act => [:fgst, :ex1_act]
  port :f_fmt_ex2_b_sign_gst => [:fgst, :f_fmt_ex2_b_sign_gst]
  port :f_fmt_ex2_b_expo_gst_b => [:fgst, :f_fmt_ex2_b_expo_gst_b]
  port :f_fmt_ex2_b_frac => [:fgst, :f_fmt_ex2_b_frac_gst]
  port :f_pic_ex2_log2e => [:fgst, :f_pic_ex2_floges]
  port :f_pic_ex2_pow2e => [:fgst, :f_pic_ex2_fexptes]
  port [:fgst, :f_gst_ex6_logexp_v] => :f_gst_ex6_logexp_v
  port [:fgst, :f_gst_ex6_logexp_sign] => :f_gst_ex6_logexp_sign
  port [:fgst, :f_gst_ex6_logexp_exp] => :fgst_f_gst_ex6_logexp_exp
  port [:fgst, :f_gst_ex6_logexp_fract] => :fgst_f_gst_ex6_logexp_fract

  instance :fdsq, FuDivsqrt
  port :vdd => [:fdsq, :vdd]
  port :gnd => [:fdsq, :gnd]
  port :clk => [:fdsq, :clk]
  port :rst => [:fdsq, :rst]
  port :clkoff_b => [:fdsq, :clkoff_b]
  port :act_dis => [:fdsq, :act_dis]
  port :flush => [:fdsq, :flush]
  port :fdsq_delay_lclkr => [:fdsq, :delay_lclkr]
  port :fdsq_mpw1_b => [:fdsq, :mpw1_b]
  port :fdsq_mpw2_b => [:fdsq, :mpw2_b]
  port :perv_rnd_sg_1 => [:fdsq, :sg_1]
  port :perv_rnd_thold_1 => [:fdsq, :thold_1]
  port :perv_rnd_fpu_enable => [:fdsq, :fpu_enable]
  port :fdsq_f_dsq_si => [:fdsq, :f_dsq_si]
  port [:fdsq, :f_dsq_so] => :fdsq_f_dsq_so
  port :fdsq_ex0_act_b => [:fdsq, :ex0_act_b]
  port :f_dcd_ex0_div => [:fdsq, :f_dcd_ex0_div]
  port :f_dcd_ex0_divs => [:fdsq, :f_dcd_ex0_divs]
  port :f_dcd_ex0_sqrt => [:fdsq, :f_dcd_ex0_sqrt]
  port :f_dcd_ex0_sqrts => [:fdsq, :f_dcd_ex0_sqrts]
  port :f_dcd_ex0_record_v => [:fdsq, :f_dcd_ex0_record_v]
  port :f_dcd_ex2_divsqrt_hole_v => [:fdsq, :f_dcd_ex2_divsqrt_hole_v]
  port :f_dcd_flush => [:fdsq, :f_dcd_flush]
  port :f_dcd_ex1_itag => [:fdsq, :f_dcd_ex1_itag]
  port :f_dcd_ex1_fpscr_addr => [:fdsq, :f_dcd_ex1_fpscr_addr]
  port :f_dcd_ex1_instr_frt => [:fdsq, :f_dcd_ex1_instr_frt]
  port :f_dcd_ex1_instr_tid => [:fdsq, :f_dcd_ex1_instr_tid]
  port :f_dcd_ex1_divsqrt_cr_bf => [:fdsq, :f_dcd_ex1_divsqrt_cr_bf]
  port :f_dcd_axucr0_deno => [:fdsq, :f_dcd_axucr0_deno]
  port :f_scr_ex6_fpscr_rm_thr0 => [:fdsq, :f_scr_ex6_fpscr_rm_thr0]
  port :f_scr_ex6_fpscr_ee_thr0 => [:fdsq, :f_scr_ex6_fpscr_ee_thr0]
  port :f_scr_ex6_fpscr_rm_thr1 => [:fdsq, :f_scr_ex6_fpscr_rm_thr1]
  port :f_scr_ex6_fpscr_ee_thr1 => [:fdsq, :f_scr_ex6_fpscr_ee_thr1]
  port :f_fmt_ex2_a_sign_div => [:fdsq, :f_fmt_ex2_a_sign_div]
  port :f_fmt_ex2_a_expo_div_b => [:fdsq, :f_fmt_ex2_a_expo_div_b]
  port :f_fmt_ex2_a_frac_div => [:fdsq, :f_fmt_ex2_a_frac_div]
  port :f_fmt_ex2_b_sign_div => [:fdsq, :f_fmt_ex2_b_sign_div]
  port :f_fmt_ex2_b_expo_div_b => [:fdsq, :f_fmt_ex2_b_expo_div_b]
  port :f_fmt_ex2_b_frac_div => [:fdsq, :f_fmt_ex2_b_frac_div]
  port :f_fmt_ex2_a_zero => [:fdsq, :f_fmt_ex2_a_zero]
  port :f_fmt_ex2_a_zero_dsq => [:fdsq, :f_fmt_ex2_a_zero_dsq]
  port :f_fmt_ex2_a_expo_max => [:fdsq, :f_fmt_ex2_a_expo_max]
  port :f_fmt_ex2_a_expo_max_dsq => [:fdsq, :f_fmt_ex2_a_expo_max_dsq]
  port :f_fmt_ex2_a_frac_zero => [:fdsq, :f_fmt_ex2_a_frac_zero]
  port :f_fmt_ex2_b_zero => [:fdsq, :f_fmt_ex2_b_zero]
  port :f_fmt_ex2_b_zero_dsq => [:fdsq, :f_fmt_ex2_b_zero_dsq]
  port :f_fmt_ex2_b_expo_max => [:fdsq, :f_fmt_ex2_b_expo_max]
  port :f_fmt_ex2_b_expo_max_dsq => [:fdsq, :f_fmt_ex2_b_expo_max_dsq]
  port :f_fmt_ex2_b_frac_zero => [:fdsq, :f_fmt_ex2_b_frac_zero]
  port [:fdsq, :f_dsq_ex3_hangcounter_trigger] => :f_dsq_ex3_hangcounter_trigger_int
  port [:fdsq, :f_dsq_ex5_divsqrt_v] => :f_dsq_ex5_divsqrt_v_int
  port [:fdsq, :f_dsq_ex6_divsqrt_v] => :f_dsq_ex6_divsqrt_v_int
  port [:fdsq, :f_dsq_ex6_divsqrt_record_v] => :f_dsq_ex6_divsqrt_record_v_int
  port [:fdsq, :f_dsq_ex6_divsqrt_v_suppress] => :f_dsq_ex6_divsqrt_v_int_suppress
  port [:fdsq, :f_dsq_ex5_divsqrt_itag] => :f_dsq_ex5_divsqrt_itag_int
  port [:fdsq, :f_dsq_ex6_divsqrt_fpscr_addr] => :f_dsq_ex6_divsqrt_fpscr_addr_int
  port [:fdsq, :f_dsq_ex6_divsqrt_instr_frt] => :f_dsq_ex6_divsqrt_instr_frt_int
  port [:fdsq, :f_dsq_ex6_divsqrt_instr_tid] => :f_dsq_ex6_divsqrt_instr_tid_int
  port [:fdsq, :f_dsq_ex6_divsqrt_cr_bf] => :f_dsq_ex6_divsqrt_cr_bf_int
  port [:fdsq, :f_dsq_ex6_divsqrt_sign] => :f_dsq_ex6_divsqrt_sign
  port [:fdsq, :f_dsq_ex6_divsqrt_exp] => :f_dsq_ex6_divsqrt_exp
  port [:fdsq, :f_dsq_ex6_divsqrt_fract] => :f_dsq_ex6_divsqrt_fract
  port [:fdsq, :f_dsq_ex6_divsqrt_flag_fpscr] => :f_dsq_ex6_divsqrt_flag_fpscr
  port [:fdsq, :f_dsq_debug] => :f_dsq_debug

  instance :fpic, FuPic
  port :vdd => [:fpic, :vdd]
  port :gnd => [:fpic, :gnd]
  port :clk => [:fpic, :clk]
  port :rst => [:fpic, :rst]
  port :clkoff_b => [:fpic, :clkoff_b]
  port :act_dis => [:fpic, :act_dis]
  port :flush => [:fpic, :flush]
  port :fpic_delay_lclkr => [:fpic, :delay_lclkr]
  port :fpic_mpw1_b => [:fpic, :mpw1_b]
  port :mpw2_b => [:fpic, :mpw2_b]
  port :perv_pic_sg_1 => [:fpic, :sg_1]
  port :perv_pic_thold_1 => [:fpic, :thold_1]
  port :perv_pic_fpu_enable => [:fpic, :fpu_enable]
  port :fpic_f_pic_si => [:fpic, :f_pic_si]
  port [:fpic, :f_pic_so] => :fpic_f_pic_so
  port :f_dcd_ex1_act => [:fpic, :f_dcd_ex1_act]
  port :f_dcd_ex1_aop_valid => [:fpic, :f_dcd_ex1_aop_valid]
  port :f_dcd_ex1_cop_valid => [:fpic, :f_dcd_ex1_cop_valid]
  port :f_dcd_ex1_bop_valid => [:fpic, :f_dcd_ex1_bop_valid]
  port :f_dcd_ex1_fsel_b => [:fpic, :f_dcd_ex1_fsel_b]
  port :f_dcd_ex1_from_integer_b => [:fpic, :f_dcd_ex1_from_integer_b]
  port :f_dcd_ex1_to_integer_b => [:fpic, :f_dcd_ex1_to_integer_b]
  port :f_dcd_ex1_rnd_to_int_b => [:fpic, :f_dcd_ex1_rnd_to_int_b]
  port :f_dcd_ex1_math_b => [:fpic, :f_dcd_ex1_math_b]
  port :f_dcd_ex1_est_recip_b => [:fpic, :f_dcd_ex1_est_recip_b]
  port :f_dcd_ex1_est_rsqrt_b => [:fpic, :f_dcd_ex1_est_rsqrt_b]
  port :f_dcd_ex1_move_b => [:fpic, :f_dcd_ex1_move_b]
  port :f_dcd_ex1_compare_b => [:fpic, :f_dcd_ex1_compare_b]
  port :f_dcd_ex1_prenorm_b => [:fpic, :f_dcd_ex1_prenorm_b]
  port :f_dcd_ex1_frsp_b => [:fpic, :f_dcd_ex1_frsp_b]
  port :f_dcd_ex1_mv_to_scr_b => [:fpic, :f_dcd_ex1_mv_to_scr_b]
  port :f_dcd_ex1_mv_from_scr_b => [:fpic, :f_dcd_ex1_mv_from_scr_b]
  port :fpic_f_dcd_ex1_div_beg => [:fpic, :f_dcd_ex1_div_beg]
  port :fpic_f_dcd_ex1_sqrt_beg => [:fpic, :f_dcd_ex1_sqrt_beg]
  port :f_dcd_ex1_force_excp_dis => [:fpic, :f_dcd_ex1_force_excp_dis]
  port :f_dcd_ex1_ftdiv => [:fpic, :f_dcd_ex1_ftdiv]
  port :f_dcd_ex1_ftsqrt => [:fpic, :f_dcd_ex1_ftsqrt]
  port :f_fmt_ex3_ae_ge_54 => [:fpic, :f_fmt_ex3_ae_ge_54]
  port :f_fmt_ex3_be_ge_54 => [:fpic, :f_fmt_ex3_be_ge_54]
  port :f_fmt_ex3_be_ge_2 => [:fpic, :f_fmt_ex3_be_ge_2]
  port :f_fmt_ex3_be_ge_2044 => [:fpic, :f_fmt_ex3_be_ge_2044]
  port :f_fmt_ex3_tdiv_rng_chk => [:fpic, :f_fmt_ex3_tdiv_rng_chk]
  port :f_dcd_ex1_sp => [:fpic, :f_dcd_ex1_sp]
  port :f_dcd_ex1_uns_b => [:fpic, :f_dcd_ex1_uns_b]
  port :f_dcd_ex1_word_b => [:fpic, :f_dcd_ex1_word_b]
  port :f_dcd_ex1_sp_conv_b => [:fpic, :f_dcd_ex1_sp_conv_b]
  port :f_dcd_ex1_pow2e_b => [:fpic, :f_dcd_ex1_pow2e_b]
  port :f_dcd_ex1_log2e_b => [:fpic, :f_dcd_ex1_log2e_b]
  port :f_dcd_ex1_ordered_b => [:fpic, :f_dcd_ex1_ordered_b]
  port :f_dcd_ex1_sub_op_b => [:fpic, :f_dcd_ex1_sub_op_b]
  port :f_dcd_ex1_op_rnd_v_b => [:fpic, :f_dcd_ex1_op_rnd_v_b]
  port :f_dcd_ex1_op_rnd_b => [:fpic, :f_dcd_ex1_op_rnd_b]
  port :f_dcd_ex1_inv_sign_b => [:fpic, :f_dcd_ex1_inv_sign_b]
  port :f_dcd_ex1_sign_ctl_b => [:fpic, :f_dcd_ex1_sign_ctl_b]
  port :f_dcd_ex1_sgncpy_b => [:fpic, :f_dcd_ex1_sgncpy_b]
  port :f_byp_pic_ex2_a_sign => [:fpic, :f_byp_pic_ex2_a_sign]
  port :f_byp_pic_ex2_c_sign => [:fpic, :f_byp_pic_ex2_c_sign]
  port :f_byp_pic_ex2_b_sign => [:fpic, :f_byp_pic_ex2_b_sign]
  port :f_dcd_ex1_thread => [:fpic, :f_dcd_ex1_thread]
  port :f_dcd_ex1_nj_deno => [:fpic, :f_dcd_ex1_nj_deno]
  port :f_dcd_ex1_nj_deni => [:fpic, :f_dcd_ex1_nj_deni]
  port :f_scr_fpscr_ctrl_thr0 => [:fpic, :f_cr2_ex2_fpscr_shadow_thr0]
  port :f_scr_fpscr_ctrl_thr1 => [:fpic, :f_cr2_ex2_fpscr_shadow_thr1]
  port :f_fmt_ex2_sp_invalid => [:fpic, :f_fmt_ex2_sp_invalid]
  port :f_fmt_ex2_a_zero => [:fpic, :f_fmt_ex2_a_zero]
  port :f_fmt_ex2_a_expo_max => [:fpic, :f_fmt_ex2_a_expo_max]
  port :f_fmt_ex2_a_frac_zero => [:fpic, :f_fmt_ex2_a_frac_zero]
  port :f_fmt_ex2_a_frac_msb => [:fpic, :f_fmt_ex2_a_frac_msb]
  port :f_fmt_ex2_c_zero => [:fpic, :f_fmt_ex2_c_zero]
  port :f_fmt_ex2_c_expo_max => [:fpic, :f_fmt_ex2_c_expo_max]
  port :f_fmt_ex2_c_frac_zero => [:fpic, :f_fmt_ex2_c_frac_zero]
  port :f_fmt_ex2_c_frac_msb => [:fpic, :f_fmt_ex2_c_frac_msb]
  port :f_fmt_ex2_b_zero => [:fpic, :f_fmt_ex2_b_zero]
  port :f_fmt_ex2_b_expo_max => [:fpic, :f_fmt_ex2_b_expo_max]
  port :f_fmt_ex2_b_frac_zero => [:fpic, :f_fmt_ex2_b_frac_zero]
  port :f_fmt_ex2_b_frac_msb => [:fpic, :f_fmt_ex2_b_frac_msb]
  port :f_fmt_ex2_prod_zero => [:fpic, :f_fmt_ex2_prod_zero]
  port :f_fmt_ex2_bexpu_le126 => [:fpic, :f_fmt_ex2_bexpu_le126]
  port :f_fmt_ex2_gt126 => [:fpic, :f_fmt_ex2_gt126]
  port :f_fmt_ex2_ge128 => [:fpic, :f_fmt_ex2_ge128]
  port :f_fmt_ex2_inf_and_beyond_sp => [:fpic, :f_fmt_ex2_inf_and_beyond_sp]
  port :f_alg_ex2_sign_frmw => [:fpic, :f_alg_ex2_sign_frmw]
  port :f_fmt_ex3_pass_sign => [:fpic, :f_fmt_ex3_pass_sign]
  port :f_fmt_ex3_pass_msb => [:fpic, :f_fmt_ex3_pass_msb]
  port :f_fmt_ex2_b_imp => [:fpic, :f_fmt_ex2_b_imp]
  port :f_fmt_ex2_b_frac_z32 => [:fpic, :f_fmt_ex2_b_frac_z32]
  port :f_eie_ex3_wd_ov => [:fpic, :f_eie_ex3_wd_ov]
  port :f_eie_ex3_dw_ov => [:fpic, :f_eie_ex3_dw_ov]
  port :f_eie_ex3_wd_ov_if => [:fpic, :f_eie_ex3_wd_ov_if]
  port :f_eie_ex3_dw_ov_if => [:fpic, :f_eie_ex3_dw_ov_if]
  port :f_eie_ex3_lt_bias => [:fpic, :f_eie_ex3_lt_bias]
  port :f_eie_ex3_eq_bias_m1 => [:fpic, :f_eie_ex3_eq_bias_m1]
  port :f_alg_ex3_sel_byp => [:fpic, :f_alg_ex3_sel_byp]
  port :f_alg_ex3_effsub_eac_b => [:fpic, :f_alg_ex3_effsub_eac_b]
  port :f_alg_ex3_sh_unf => [:fpic, :f_alg_ex3_sh_unf]
  port :f_alg_ex3_sh_ovf => [:fpic, :f_alg_ex3_sh_ovf]
  port :f_mad_ex3_uc_a_expo_den => [:fpic, :f_mad_ex3_uc_a_expo_den]
  port :f_mad_ex3_uc_a_expo_den_sp => [:fpic, :f_mad_ex3_uc_a_expo_den_sp]
  port :f_alg_ex4_int_fr => [:fpic, :f_alg_ex4_int_fr]
  port :f_alg_ex4_int_fi => [:fpic, :f_alg_ex4_int_fi]
  port :f_eov_ex5_may_ovf => [:fpic, :f_eov_ex5_may_ovf]
  port :fpic_f_add_ex5_fpcc_iu => [:fpic, :f_add_ex5_fpcc_iu]
  port :f_add_ex5_sign_carry => [:fpic, :f_add_ex5_sign_carry]
  port :f_add_ex5_to_int_ovf_wd => [:fpic, :f_add_ex5_to_int_ovf_wd]
  port :f_add_ex5_to_int_ovf_dw => [:fpic, :f_add_ex5_to_int_ovf_dw]
  port :f_fmt_ex3_be_den => [:fpic, :f_fmt_ex3_be_den]
  port [:fpic, :f_pic_fmt_ex2_act] => :f_pic_fmt_ex2_act
  port [:fpic, :f_pic_eie_ex2_act] => :f_pic_eie_ex2_act
  port [:fpic, :f_pic_mul_ex2_act] => :f_pic_mul_ex2_act
  port [:fpic, :f_pic_alg_ex2_act] => :f_pic_alg_ex2_act
  port [:fpic, :f_pic_cr2_ex2_act] => :f_pic_cr2_ex2_act
  port [:fpic, :f_pic_tbl_ex2_act] => :f_pic_tbl_ex2_act
  port [:fpic, :f_pic_ex2_ftdiv] => :f_pic_ex2_ftdiv
  port [:fpic, :f_pic_add_ex2_act_b] => :f_pic_add_ex2_act_b
  port [:fpic, :f_pic_lza_ex2_act_b] => :f_pic_lza_ex2_act_b
  port [:fpic, :f_pic_eov_ex3_act_b] => :f_pic_eov_ex3_act_b
  port [:fpic, :f_pic_nrm_ex4_act_b] => :f_pic_nrm_ex4_act_b
  port [:fpic, :f_pic_rnd_ex4_act_b] => :f_pic_rnd_ex4_act_b
  port [:fpic, :f_pic_scr_ex3_act_b] => :f_pic_scr_ex3_act_b
  port [:fpic, :f_pic_ex2_rnd_to_int] => :f_pic_ex2_rnd_to_int
  port [:fpic, :f_pic_ex2_fsel] => :f_pic_ex2_fsel
  port [:fpic, :f_pic_ex2_frsp_ue1] => :f_pic_ex2_frsp_ue1
  port [:fpic, :f_pic_ex3_frsp_ue1] => :f_pic_ex3_frsp_ue1
  port [:fpic, :f_pic_ex3_ue1] => :f_pic_ex3_ue1
  port [:fpic, :f_pic_ex2_effsub_raw] => :f_pic_ex2_effsub_raw
  port [:fpic, :f_pic_ex2_from_integer] => :f_pic_ex2_from_integer
  port [:fpic, :f_pic_ex2_sh_ovf_do] => :f_pic_ex2_sh_ovf_do
  port [:fpic, :f_pic_ex2_sh_ovf_ig_b] => :f_pic_ex2_sh_ovf_ig_b
  port [:fpic, :f_pic_ex2_sh_unf_do] => :f_pic_ex2_sh_unf_do
  port [:fpic, :f_pic_ex2_sh_unf_ig_b] => :f_pic_ex2_sh_unf_ig_b
  port [:fpic, :f_pic_ex2_log2e] => :f_pic_ex2_log2e
  port [:fpic, :f_pic_ex2_pow2e] => :f_pic_ex2_pow2e
  port [:fpic, :f_pic_ex2_flush_en_sp] => :f_pic_ex2_flush_en_sp
  port [:fpic, :f_pic_ex2_flush_en_dp] => :f_pic_ex2_flush_en_dp
  port [:fpic, :f_pic_ex3_est_recip] => :f_pic_ex3_est_recip
  port [:fpic, :f_pic_ex3_est_rsqrt] => :f_pic_ex3_est_rsqrt
  port [:fpic, :f_pic_ex3_force_sel_bexp] => :f_pic_ex3_force_sel_bexp
  port [:fpic, :f_pic_ex3_lzo_dis_prod] => :f_pic_ex3_lzo_dis_prod
  port [:fpic, :f_pic_ex3_sp_b] => :f_pic_ex3_sp_b
  port [:fpic, :f_pic_ex3_sp_lzo] => :f_pic_ex3_sp_lzo
  port [:fpic, :f_pic_ex3_to_integer] => :f_pic_ex3_to_integer
  port [:fpic, :f_pic_ex3_prenorm] => :f_pic_ex3_prenorm
  port [:fpic, :f_pic_ex3_math_bzer_b] => :f_pic_ex3_math_bzer_b
  port [:fpic, :f_pic_ex3_b_valid] => :f_pic_ex3_b_valid
  port [:fpic, :f_pic_ex3_rnd_nr] => :f_pic_ex3_rnd_nr
  port [:fpic, :f_pic_ex3_rnd_inf_ok] => :f_pic_ex3_rnd_inf_ok
  port [:fpic, :f_pic_ex4_cmp_sgnneg] => :f_pic_ex4_cmp_sgnneg
  port [:fpic, :f_pic_ex4_cmp_sgnpos] => :f_pic_ex4_cmp_sgnpos
  port [:fpic, :f_pic_ex4_is_eq] => :f_pic_ex4_is_eq
  port [:fpic, :f_pic_ex4_is_gt] => :f_pic_ex4_is_gt
  port [:fpic, :f_pic_ex4_is_lt] => :f_pic_ex4_is_lt
  port [:fpic, :f_pic_ex4_is_nan] => :f_pic_ex4_is_nan
  port [:fpic, :f_pic_ex4_sp_b] => :f_pic_ex4_sp_b
  port [:fpic, :f_pic_ex4_sel_est] => :f_pic_ex4_sel_est
  port :f_dcd_ex1_uc_ft_pos => [:fpic, :f_dcd_ex1_uc_ft_pos]
  port :f_dcd_ex1_uc_ft_neg => [:fpic, :f_dcd_ex1_uc_ft_neg]
  port :f_dcd_ex1_uc_mid => [:fpic, :f_dcd_ex1_uc_mid]
  port :f_dcd_ex1_uc_end => [:fpic, :f_dcd_ex1_uc_end]
  port :f_dcd_ex1_uc_special => [:fpic, :f_dcd_ex1_uc_special]
  port :f_dcd_ex3_uc_zx => [:fpic, :f_dcd_ex3_uc_zx]
  port :f_dcd_ex3_uc_vxidi => [:fpic, :f_dcd_ex3_uc_vxidi]
  port :f_dcd_ex3_uc_vxzdz => [:fpic, :f_dcd_ex3_uc_vxzdz]
  port :f_dcd_ex3_uc_vxsqrt => [:fpic, :f_dcd_ex3_uc_vxsqrt]
  port :f_dcd_ex3_uc_vxsnan => [:fpic, :f_dcd_ex3_uc_vxsnan]
  port [:fpic, :f_mad_ex4_uc_special] => :f_mad_ex4_uc_special
  port [:fpic, :f_mad_ex4_uc_zx] => :f_mad_ex4_uc_zx
  port [:fpic, :f_mad_ex4_uc_vxidi] => :f_mad_ex4_uc_vxidi
  port [:fpic, :f_mad_ex4_uc_vxzdz] => :f_mad_ex4_uc_vxzdz
  port [:fpic, :f_mad_ex4_uc_vxsqrt] => :f_mad_ex4_uc_vxsqrt
  port [:fpic, :f_mad_ex4_uc_vxsnan] => :f_mad_ex4_uc_vxsnan
  port [:fpic, :f_mad_ex4_uc_res_sign] => :f_mad_ex4_uc_res_sign
  port [:fpic, :f_mad_ex4_uc_round_mode] => :fpic_f_mad_ex4_uc_round_mode
  port [:fpic, :f_pic_ex5_byp_prod_nz] => :f_pic_ex5_byp_prod_nz
  port [:fpic, :f_pic_ex5_sel_est_b] => :f_pic_ex5_sel_est_b
  port [:fpic, :f_pic_ex2_nj_deni] => :f_pic_ex2_nj_deni
  port [:fpic, :f_pic_ex5_nj_deno] => :f_pic_ex5_nj_deno
  port [:fpic, :f_pic_ex5_oe] => :f_pic_ex5_oe
  port [:fpic, :f_pic_ex5_ov_en] => :f_pic_ex5_ov_en
  port [:fpic, :f_pic_ex5_ovf_en_oe0_b] => :f_pic_ex5_ovf_en_oe0_b
  port [:fpic, :f_pic_ex5_ovf_en_oe1_b] => :f_pic_ex5_ovf_en_oe1_b
  port [:fpic, :f_pic_ex5_quiet_b] => :f_pic_ex5_quiet_b
  port :f_dcd_ex3_uc_inc_lsb => [:fpic, :f_dcd_ex3_uc_inc_lsb]
  port :fpic_f_dcd_ex3_uc_guard => [:fpic, :f_dcd_ex3_uc_guard]
  port :fpic_f_dcd_ex3_uc_sticky => [:fpic, :f_dcd_ex3_uc_sticky]
  port :f_dcd_ex3_uc_gs_v => [:fpic, :f_dcd_ex3_uc_gs_v]
  port [:fpic, :f_pic_ex6_uc_inc_lsb] => :f_pic_ex6_uc_inc_lsb
  port [:fpic, :f_pic_ex6_uc_guard] => :f_pic_ex6_uc_guard
  port [:fpic, :f_pic_ex6_uc_sticky] => :f_pic_ex6_uc_sticky
  port [:fpic, :f_pic_ex6_uc_g_v] => :f_pic_ex6_uc_g_v
  port [:fpic, :f_pic_ex6_uc_s_v] => :f_pic_ex6_uc_s_v
  port [:fpic, :f_pic_ex5_rnd_inf_ok_b] => :f_pic_ex5_rnd_inf_ok_b
  port [:fpic, :f_pic_ex5_rnd_ni_b] => :f_pic_ex5_rnd_ni_b
  port [:fpic, :f_pic_ex5_rnd_nr_b] => :f_pic_ex5_rnd_nr_b
  port [:fpic, :f_pic_ex5_sel_fpscr_b] => :f_pic_ex5_sel_fpscr_b
  port [:fpic, :f_pic_ex5_sp_b] => :f_pic_ex5_sp_b
  port [:fpic, :f_pic_ex5_spec_inf_b] => :f_pic_ex5_spec_inf_b
  port [:fpic, :f_pic_ex5_spec_sel_k_e] => :f_pic_ex5_spec_sel_k_e
  port [:fpic, :f_pic_ex5_spec_sel_k_f] => :f_pic_ex5_spec_sel_k_f
  port [:fpic, :f_pic_ex5_to_int_ov_all] => :f_pic_ex5_to_int_ov_all
  port [:fpic, :f_pic_ex5_to_integer_b] => :f_pic_ex5_to_integer_b
  port [:fpic, :f_pic_ex5_word_b] => :f_pic_ex5_word_b
  port [:fpic, :f_pic_ex5_uns_b] => :f_pic_ex5_uns_b
  port [:fpic, :f_pic_ex5_ue] => :f_pic_ex5_ue
  port [:fpic, :f_pic_ex5_uf_en] => :f_pic_ex5_uf_en
  port [:fpic, :f_pic_ex5_unf_en_ue0_b] => :f_pic_ex5_unf_en_ue0_b
  port [:fpic, :f_pic_ex5_unf_en_ue1_b] => :f_pic_ex5_unf_en_ue1_b
  port [:fpic, :f_pic_ex6_en_exact_zero] => :f_pic_ex6_en_exact_zero
  port [:fpic, :f_pic_ex6_frsp] => :f_pic_ex6_frsp
  port [:fpic, :f_pic_ex6_compare_b] => :f_pic_ex6_compare_b
  port [:fpic, :f_pic_ex6_fi_pipe_v_b] => :f_pic_ex6_fi_pipe_v_b
  port [:fpic, :f_pic_ex6_fi_spec_b] => :f_pic_ex6_fi_spec_b
  port [:fpic, :f_pic_ex6_flag_vxcvi_b] => :f_pic_ex6_flag_vxcvi_b
  port [:fpic, :f_pic_ex6_flag_vxidi_b] => :f_pic_ex6_flag_vxidi_b
  port [:fpic, :f_pic_ex6_flag_vximz_b] => :f_pic_ex6_flag_vximz_b
  port [:fpic, :f_pic_ex6_flag_vxisi_b] => :f_pic_ex6_flag_vxisi_b
  port [:fpic, :f_pic_ex6_flag_vxsnan_b] => :f_pic_ex6_flag_vxsnan_b
  port [:fpic, :f_pic_ex6_flag_vxsqrt_b] => :f_pic_ex6_flag_vxsqrt_b
  port [:fpic, :f_pic_ex6_flag_vxvc_b] => :f_pic_ex6_flag_vxvc_b
  port [:fpic, :f_pic_ex6_flag_vxzdz_b] => :f_pic_ex6_flag_vxzdz_b
  port [:fpic, :f_pic_ex6_flag_zx_b] => :f_pic_ex6_flag_zx_b
  port [:fpic, :f_pic_ex6_fprf_hold_b] => :f_pic_ex6_fprf_hold_b
  port [:fpic, :f_pic_ex6_fprf_pipe_v_b] => :f_pic_ex6_fprf_pipe_v_b
  port [:fpic, :f_pic_ex6_fprf_spec_b] => :fpic_f_pic_ex6_fprf_spec_b
  port [:fpic, :f_pic_ex6_fr_pipe_v_b] => :f_pic_ex6_fr_pipe_v_b
  port [:fpic, :f_pic_ex6_fr_spec_b] => :f_pic_ex6_fr_spec_b
  port [:fpic, :f_pic_ex6_invert_sign] => :f_pic_ex6_invert_sign
  port [:fpic, :f_pic_ex6_k_nan] => :f_pic_ex6_k_nan
  port [:fpic, :f_pic_ex6_k_inf] => :f_pic_ex6_k_inf
  port [:fpic, :f_pic_ex6_k_max] => :f_pic_ex6_k_max
  port [:fpic, :f_pic_ex6_k_zer] => :f_pic_ex6_k_zer
  port [:fpic, :f_pic_ex6_k_one] => :f_pic_ex6_k_one
  port [:fpic, :f_pic_ex6_k_int_maxpos] => :f_pic_ex6_k_int_maxpos
  port [:fpic, :f_pic_ex6_k_int_maxneg] => :f_pic_ex6_k_int_maxneg
  port [:fpic, :f_pic_ex6_k_int_zer] => :f_pic_ex6_k_int_zer
  port [:fpic, :f_pic_ex6_ox_pipe_v_b] => :f_pic_ex6_ox_pipe_v_b
  port [:fpic, :f_pic_ex6_round_sign] => :f_pic_ex6_round_sign
  port [:fpic, :f_pic_ex6_ux_pipe_v_b] => :f_pic_ex6_ux_pipe_v_b
  port [:fpic, :f_pic_ex6_scr_upd_move_b] => :f_pic_ex6_scr_upd_move_b_int
  port [:fpic, :f_pic_ex6_scr_upd_pipe_b] => :f_pic_ex6_scr_upd_pipe_b
  port [:fpic, :f_pic_ex6_fpr_wr_dis_b] => :f_pic_ex6_fpr_wr_dis_b

  instance :fcr2, FuCr2
  port :vdd => [:fcr2, :vdd]
  port :gnd => [:fcr2, :gnd]
  port :clk => [:fcr2, :clk]
  port :rst => [:fcr2, :rst]
  port :clkoff_b => [:fcr2, :clkoff_b]
  port :act_dis => [:fcr2, :act_dis]
  port :flush => [:fcr2, :flush]
  port :delay_lclkr => [:fcr2, :delay_lclkr]
  port :mpw1_b => [:fcr2, :mpw1_b]
  port :mpw2_b => [:fcr2, :mpw2_b]
  port :perv_cr2_sg_1 => [:fcr2, :sg_1]
  port :perv_cr2_thold_1 => [:fcr2, :thold_1]
  port :perv_cr2_fpu_enable => [:fcr2, :fpu_enable]
  port :fcr2_f_cr2_si => [:fcr2, :f_cr2_si]
  port [:fcr2, :f_cr2_so] => :fcr2_f_cr2_so
  port :f_dcd_ex1_act => [:fcr2, :ex1_act]
  port :f_pic_cr2_ex2_act => [:fcr2, :ex2_act]
  port :ex1_thread_b => [:fcr2, :ex1_thread_b]
  port :f_dcd_ex7_cancel => [:fcr2, :f_dcd_ex7_cancel]
  port :f_fmt_ex2_bop_byt => [:fcr2, :f_fmt_ex2_bop_byt]
  port :f_dcd_ex1_fpscr_bit_data_b => [:fcr2, :f_dcd_ex1_fpscr_bit_data_b]
  port :f_dcd_ex1_fpscr_bit_mask_b => [:fcr2, :f_dcd_ex1_fpscr_bit_mask_b]
  port :f_dcd_ex1_fpscr_nib_mask_b => [:fcr2, :f_dcd_ex1_fpscr_nib_mask_b]
  port :f_dcd_ex1_mtfsbx_b => [:fcr2, :f_dcd_ex1_mtfsbx_b]
  port :f_dcd_ex1_mcrfs_b => [:fcr2, :f_dcd_ex1_mcrfs_b]
  port :f_dcd_ex1_mtfsf_b => [:fcr2, :f_dcd_ex1_mtfsf_b]
  port :f_dcd_ex1_mtfsfi_b => [:fcr2, :f_dcd_ex1_mtfsfi_b]
  port [:fcr2, :f_cr2_ex4_thread_b] => :fcr2_f_cr2_ex4_thread_b
  port [:fcr2, :f_cr2_ex4_fpscr_bit_data_b] => :fcr2_f_cr2_ex4_fpscr_bit_data_b
  port [:fcr2, :f_cr2_ex4_fpscr_bit_mask_b] => :fcr2_f_cr2_ex4_fpscr_bit_mask_b
  port [:fcr2, :f_cr2_ex4_fpscr_nib_mask_b] => :fcr2_f_cr2_ex4_fpscr_nib_mask_b
  port [:fcr2, :f_cr2_ex4_mtfsbx_b] => :f_cr2_ex4_mtfsbx_b
  port [:fcr2, :f_cr2_ex4_mcrfs_b] => :f_cr2_ex4_mcrfs_b
  port [:fcr2, :f_cr2_ex4_mtfsf_b] => :f_cr2_ex4_mtfsf_b
  port [:fcr2, :f_cr2_ex4_mtfsfi_b] => :f_cr2_ex4_mtfsfi_b
  port [:fcr2, :f_cr2_ex6_fpscr_rd_dat] => :fcr2_f_cr2_ex6_fpscr_rd_dat
  port [:fcr2, :f_cr2_ex7_fpscr_rd_dat] => :fcr2_f_cr2_ex7_fpscr_rd_dat

  instance :fscr, FuOscr
  port :vdd => [:fscr, :vdd]
  port :gnd => [:fscr, :gnd]
  port :clk => [:fscr, :clk]
  port :rst => [:fscr, :rst]
  port :clkoff_b => [:fscr, :clkoff_b]
  port :act_dis => [:fscr, :act_dis]
  port :flush => [:fscr, :flush]
  port :fscr_delay_lclkr => [:fscr, :delay_lclkr]
  port :fscr_mpw1_b => [:fscr, :mpw1_b]
  port :mpw2_b => [:fscr, :mpw2_b]
  port :perv_scr_sg_1 => [:fscr, :sg_1]
  port :perv_scr_thold_1 => [:fscr, :thold_1]
  port :perv_scr_fpu_enable => [:fscr, :fpu_enable]
  port :fscr_f_scr_si => [:fscr, :f_scr_si]
  port [:fscr, :f_scr_so] => :fscr_f_scr_so
  port :f_pic_scr_ex3_act_b => [:fscr, :ex3_act_b]
  port :f_cr2_ex4_thread_b => [:fscr, :f_cr2_ex4_thread_b]
  port :f_pic_ex6_scr_upd_move_b_int => [:fscr, :f_pic_ex6_scr_upd_move_b]
  port :f_pic_ex6_scr_upd_pipe_b => [:fscr, :f_pic_ex6_scr_upd_pipe_b]
  port :f_dcd_ex7_cancel => [:fscr, :f_dcd_ex7_cancel]
  port :f_pic_ex6_fprf_spec_b => [:fscr, :f_pic_ex6_fprf_spec_b]
  port :f_pic_ex6_compare_b => [:fscr, :f_pic_ex6_compare_b]
  port :f_pic_ex6_fprf_pipe_v_b => [:fscr, :f_pic_ex6_fprf_pipe_v_b]
  port :f_pic_ex6_fprf_hold_b => [:fscr, :f_pic_ex6_fprf_hold_b]
  port :f_pic_ex6_fi_spec_b => [:fscr, :f_pic_ex6_fi_spec_b]
  port :f_pic_ex6_fi_pipe_v_b => [:fscr, :f_pic_ex6_fi_pipe_v_b]
  port :f_pic_ex6_fr_spec_b => [:fscr, :f_pic_ex6_fr_spec_b]
  port :f_pic_ex6_fr_pipe_v_b => [:fscr, :f_pic_ex6_fr_pipe_v_b]
  port :fscr_f_pic_ex6_ox_spec_b => [:fscr, :f_pic_ex6_ox_spec_b]
  port :f_pic_ex6_ox_pipe_v_b => [:fscr, :f_pic_ex6_ox_pipe_v_b]
  port :fscr_f_pic_ex6_ux_spec_b => [:fscr, :f_pic_ex6_ux_spec_b]
  port :f_pic_ex6_ux_pipe_v_b => [:fscr, :f_pic_ex6_ux_pipe_v_b]
  port :f_pic_ex6_flag_vxsnan_b => [:fscr, :f_pic_ex6_flag_vxsnan_b]
  port :f_pic_ex6_flag_vxisi_b => [:fscr, :f_pic_ex6_flag_vxisi_b]
  port :f_pic_ex6_flag_vxidi_b => [:fscr, :f_pic_ex6_flag_vxidi_b]
  port :f_pic_ex6_flag_vxzdz_b => [:fscr, :f_pic_ex6_flag_vxzdz_b]
  port :f_pic_ex6_flag_vximz_b => [:fscr, :f_pic_ex6_flag_vximz_b]
  port :f_pic_ex6_flag_vxvc_b => [:fscr, :f_pic_ex6_flag_vxvc_b]
  port :f_pic_ex6_flag_vxsqrt_b => [:fscr, :f_pic_ex6_flag_vxsqrt_b]
  port :f_pic_ex6_flag_vxcvi_b => [:fscr, :f_pic_ex6_flag_vxcvi_b]
  port :f_pic_ex6_flag_zx_b => [:fscr, :f_pic_ex6_flag_zx_b]
  port :f_cr2_ex4_fpscr_bit_data_b => [:fscr, :f_cr2_ex4_fpscr_bit_data_b]
  port :f_cr2_ex4_fpscr_bit_mask_b => [:fscr, :f_cr2_ex4_fpscr_bit_mask_b]
  port :f_cr2_ex4_fpscr_nib_mask_b => [:fscr, :f_cr2_ex4_fpscr_nib_mask_b]
  port :f_cr2_ex4_mcrfs_b => [:fscr, :f_cr2_ex4_mcrfs_b]
  port :f_cr2_ex4_mtfsf_b => [:fscr, :f_cr2_ex4_mtfsf_b]
  port :f_cr2_ex4_mtfsfi_b => [:fscr, :f_cr2_ex4_mtfsfi_b]
  port :f_cr2_ex4_mtfsbx_b => [:fscr, :f_cr2_ex4_mtfsbx_b]
  port :f_nrm_ex6_fpscr_wr_dat_dfp => [:fscr, :f_nrm_ex6_fpscr_wr_dat_dfp]
  port [:fscr, :f_scr_ex6_fpscr_rd_dat_dfp] => :fscr_f_scr_ex6_fpscr_rd_dat_dfp
  port :f_nrm_ex6_fpscr_wr_dat => [:fscr, :f_nrm_ex6_fpscr_wr_dat]
  port :f_cr2_ex7_fpscr_rd_dat => [:fscr, :f_cr2_ex7_fpscr_rd_dat]
  port :f_cr2_ex6_fpscr_rd_dat => [:fscr, :f_cr2_ex6_fpscr_rd_dat]
  port [:fscr, :f_scr_ex6_fpscr_rd_dat] => :fscr_f_scr_ex6_fpscr_rd_dat
  port [:fscr, :f_scr_fpscr_ctrl_thr0] => :f_scr_fpscr_ctrl_thr0
  port [:fscr, :f_scr_fpscr_ctrl_thr1] => :f_scr_fpscr_ctrl_thr1
  port [:fscr, :f_scr_ex6_fpscr_rm_thr0] => :f_scr_ex6_fpscr_rm_thr0
  port [:fscr, :f_scr_ex6_fpscr_ee_thr0] => :f_scr_ex6_fpscr_ee_thr0
  port [:fscr, :f_scr_ex6_fpscr_ni_thr0] => :f_scr_ex6_fpscr_ni_thr0_int
  port [:fscr, :f_scr_ex6_fpscr_rm_thr1] => :f_scr_ex6_fpscr_rm_thr1
  port [:fscr, :f_scr_ex6_fpscr_ee_thr1] => :f_scr_ex6_fpscr_ee_thr1
  port [:fscr, :f_scr_ex6_fpscr_ni_thr1] => :f_scr_ex6_fpscr_ni_thr1_int
  port :f_dsq_ex6_divsqrt_v_int => [:fscr, :f_dsq_ex6_divsqrt_v]
  port :f_dsq_ex6_divsqrt_v_int_suppress => [:fscr, :f_dsq_ex6_divsqrt_v_suppress]
  port :fscr_f_dsq_ex6_divsqrt_flag_fpscr_zx => [:fscr, :f_dsq_ex6_divsqrt_flag_fpscr_zx]
  port :fscr_f_dsq_ex6_divsqrt_flag_fpscr_idi => [:fscr, :f_dsq_ex6_divsqrt_flag_fpscr_idi]
  port :fscr_f_dsq_ex6_divsqrt_flag_fpscr_zdz => [:fscr, :f_dsq_ex6_divsqrt_flag_fpscr_zdz]
  port :fscr_f_dsq_ex6_divsqrt_flag_fpscr_sqrt => [:fscr, :f_dsq_ex6_divsqrt_flag_fpscr_sqrt]
  port :fscr_f_dsq_ex6_divsqrt_flag_fpscr_nan => [:fscr, :f_dsq_ex6_divsqrt_flag_fpscr_nan]
  port :fscr_f_dsq_ex6_divsqrt_flag_fpscr_snan => [:fscr, :f_dsq_ex6_divsqrt_flag_fpscr_snan]
  port :f_rnd_ex7_flag_up => [:fscr, :f_rnd_ex7_flag_up]
  port :f_rnd_ex7_flag_fi => [:fscr, :f_rnd_ex7_flag_fi]
  port :f_rnd_ex7_flag_ox => [:fscr, :f_rnd_ex7_flag_ox]
  port :f_rnd_ex7_flag_den => [:fscr, :f_rnd_ex7_flag_den]
  port :f_rnd_ex7_flag_sgn => [:fscr, :f_rnd_ex7_flag_sgn]
  port :f_rnd_ex7_flag_inf => [:fscr, :f_rnd_ex7_flag_inf]
  port :f_rnd_ex7_flag_zer => [:fscr, :f_rnd_ex7_flag_zer]
  port :f_rnd_ex7_flag_ux => [:fscr, :f_rnd_ex7_flag_ux]
  port :f_dcd_ex7_fpscr_wr => [:fscr, :f_dcd_ex7_fpscr_wr]
  port :f_dcd_ex7_fpscr_addr => [:fscr, :f_dcd_ex7_fpscr_addr]
  port :cp_axu_i0_t1_v => [:fscr, :cp_axu_i0_t1_v]
  port :cp_axu_i0_t0_t1_t => [:fscr, :cp_axu_i0_t0_t1_t]
  port :cp_axu_i0_t1_t1_t => [:fscr, :cp_axu_i0_t1_t1_t]
  port :cp_axu_i0_t0_t1_p => [:fscr, :cp_axu_i0_t0_t1_p]
  port :cp_axu_i0_t1_t1_p => [:fscr, :cp_axu_i0_t1_t1_p]
  port :cp_axu_i1_t1_v => [:fscr, :cp_axu_i1_t1_v]
  port :cp_axu_i1_t0_t1_t => [:fscr, :cp_axu_i1_t0_t1_t]
  port :cp_axu_i1_t1_t1_t => [:fscr, :cp_axu_i1_t1_t1_t]
  port :cp_axu_i1_t0_t1_p => [:fscr, :cp_axu_i1_t0_t1_p]
  port :cp_axu_i1_t1_t1_p => [:fscr, :cp_axu_i1_t1_t1_p]
  port [:fscr, :f_scr_ex8_cr_fld] => :fscr_f_scr_ex8_cr_fld
  port [:fscr, :f_scr_ex8_fx_thread0] => :fscr_f_scr_ex8_fx_thread0
  port [:fscr, :f_scr_ex8_fx_thread1] => :fscr_f_scr_ex8_fx_thread1
  port [:fscr, :f_scr_cpl_fx_thread0] => :fscr_f_scr_cpl_fx_thread0
  port [:fscr, :f_scr_cpl_fx_thread1] => :fscr_f_scr_cpl_fx_thread1

  instance :ftbe, FuTblexp
  port :vdd => [:ftbe, :vdd]
  port :gnd => [:ftbe, :gnd]
  port :clk => [:ftbe, :clk]
  port :rst => [:ftbe, :rst]
  port :clkoff_b => [:ftbe, :clkoff_b]
  port :act_dis => [:ftbe, :act_dis]
  port :flush => [:ftbe, :flush]
  port :ftbe_delay_lclkr => [:ftbe, :delay_lclkr]
  port :ftbe_mpw1_b => [:ftbe, :mpw1_b]
  port :ftbe_mpw2_b => [:ftbe, :mpw2_b]
  port :perv_tbe_sg_1 => [:ftbe, :sg_1]
  port :perv_tbe_thold_1 => [:ftbe, :thold_1]
  port :perv_tbe_fpu_enable => [:ftbe, :fpu_enable]
  port :ftbe_si => [:ftbe, :si]
  port [:ftbe, :so] => :ftbe_so
  port :f_pic_lza_ex2_act_b => [:ftbe, :ex2_act_b]
  port :f_pic_ex3_ue1 => [:ftbe, :f_pic_ex3_ue1]
  port :f_pic_ex3_sp_b => [:ftbe, :f_pic_ex3_sp_b]
  port :f_pic_ex3_est_recip => [:ftbe, :f_pic_ex3_est_recip]
  port :f_pic_ex3_est_rsqrt => [:ftbe, :f_pic_ex3_est_rsqrt]
  port :f_eie_ex3_tbl_expo => [:ftbe, :f_eie_ex3_tbl_expo]
  port :f_fmt_ex3_lu_den_recip => [:ftbe, :f_fmt_ex3_lu_den_recip]
  port :f_fmt_ex3_lu_den_rsqrto => [:ftbe, :f_fmt_ex3_lu_den_rsqrto]
  port [:ftbe, :f_tbe_ex4_recip_ue1] => :f_tbe_ex4_recip_ue1
  port [:ftbe, :f_tbe_ex4_lu_sh] => :f_tbe_ex4_lu_sh
  port [:ftbe, :f_tbe_ex4_match_en_sp] => :f_tbe_ex4_match_en_sp
  port [:ftbe, :f_tbe_ex4_match_en_dp] => :f_tbe_ex4_match_en_dp
  port [:ftbe, :f_tbe_ex4_recip_2046] => :f_tbe_ex4_recip_2046
  port [:ftbe, :f_tbe_ex4_recip_2045] => :f_tbe_ex4_recip_2045
  port [:ftbe, :f_tbe_ex4_recip_2044] => :f_tbe_ex4_recip_2044
  port [:ftbe, :f_tbe_ex4_may_ov] => :f_tbe_ex4_may_ov
  port [:ftbe, :f_tbe_ex4_res_expo] => :ftbe_f_tbe_ex4_res_expo

  instance :ftbl, FuTbllut
  port :vdd => [:ftbl, :vdd]
  port :gnd => [:ftbl, :gnd]
  port :clk => [:ftbl, :clk]
  port :rst => [:ftbl, :rst]
  port :clkoff_b => [:ftbl, :clkoff_b]
  port :act_dis => [:ftbl, :act_dis]
  port :flush => [:ftbl, :flush]
  port :ftbl_delay_lclkr => [:ftbl, :delay_lclkr]
  port :ftbl_mpw1_b => [:ftbl, :mpw1_b]
  port :mpw2_b => [:ftbl, :mpw2_b]
  port :perv_tbl_sg_1 => [:ftbl, :sg_1]
  port :perv_tbl_thold_1 => [:ftbl, :thold_1]
  port :perv_tbl_fpu_enable => [:ftbl, :fpu_enable]
  port :ftbl_si => [:ftbl, :si]
  port [:ftbl, :so] => :ftbl_so
  port :f_pic_tbl_ex2_act => [:ftbl, :ex2_act]
  port :ftbl_f_fmt_ex2_b_frac => [:ftbl, :f_fmt_ex2_b_frac]
  port :ftbl_f_fmt_ex3_b_frac => [:ftbl, :f_fmt_ex3_b_frac]
  port :ftbl_f_tbe_ex3_expo_lsb => [:ftbl, :f_tbe_ex3_expo_lsb]
  port :f_pic_ex3_est_recip => [:ftbl, :f_tbe_ex3_est_recip]
  port :f_pic_ex3_est_rsqrt => [:ftbl, :f_tbe_ex3_est_rsqrt]
  port :f_tbe_ex4_recip_ue1 => [:ftbl, :f_tbe_ex4_recip_ue1]
  port :f_tbe_ex4_lu_sh => [:ftbl, :f_tbe_ex4_lu_sh]
  port :f_tbe_ex4_match_en_sp => [:ftbl, :f_tbe_ex4_match_en_sp]
  port :f_tbe_ex4_match_en_dp => [:ftbl, :f_tbe_ex4_match_en_dp]
  port :f_tbe_ex4_recip_2046 => [:ftbl, :f_tbe_ex4_recip_2046]
  port :f_tbe_ex4_recip_2045 => [:ftbl, :f_tbe_ex4_recip_2045]
  port :f_tbe_ex4_recip_2044 => [:ftbl, :f_tbe_ex4_recip_2044]
  port [:ftbl, :f_tbl_ex6_est_frac] => :ftbl_f_tbl_ex6_est_frac
  port [:ftbl, :f_tbl_ex5_unf_expo] => :f_tbl_ex5_unf_expo
  port [:ftbl, :f_tbl_ex6_recip_den] => :f_tbl_ex6_recip_den

  behavior do
    f_rnd_ex7_res_sign <= rnd_ex7_res_sign
    f_rnd_ex7_res_expo <= rnd_ex7_res_expo
    f_rnd_ex7_res_frac <= rnd_ex7_res_frac
    f_dsq_ex5_divsqrt_v <= f_dsq_ex5_divsqrt_v_int
    f_dsq_ex6_divsqrt_v <= f_dsq_ex6_divsqrt_v_int
    f_dsq_ex6_divsqrt_record_v <= f_dsq_ex6_divsqrt_record_v_int
    f_dsq_ex6_divsqrt_v_suppress <= f_dsq_ex6_divsqrt_v_int_suppress
    f_dsq_ex5_divsqrt_itag <= f_dsq_ex5_divsqrt_itag_int
    f_dsq_ex6_divsqrt_fpscr_addr <= f_dsq_ex6_divsqrt_fpscr_addr_int
    f_dsq_ex6_divsqrt_instr_frt <= f_dsq_ex6_divsqrt_instr_frt_int
    f_dsq_ex6_divsqrt_instr_tid <= f_dsq_ex6_divsqrt_instr_tid_int
    f_dsq_ex3_hangcounter_trigger <= f_dsq_ex3_hangcounter_trigger_int
    f_dsq_ex6_divsqrt_cr_bf <= f_dsq_ex6_divsqrt_cr_bf_int
    f_pic_ex6_scr_upd_move_b <= f_pic_ex6_scr_upd_move_b_int
    f_cr2_ex2_fpscr_shadow <= f_scr_ex6_fpscr_rd_dat[7..0]
    f_scr_ex6_fpscr_ni_thr0 <= f_scr_ex6_fpscr_ni_thr0_int
    f_scr_ex6_fpscr_ni_thr1 <= f_scr_ex6_fpscr_ni_thr1_int
    perv_tbl_sg_1 <= sg_1
    perv_tbe_sg_1 <= sg_1
    perv_eie_sg_1 <= sg_1
    perv_eov_sg_1 <= sg_1
    perv_fmt_sg_1 <= sg_1
    perv_mul_sg_1 <= sg_1
    perv_alg_sg_1 <= sg_1
    perv_sa3_sg_1 <= sg_1
    perv_add_sg_1 <= sg_1
    perv_lza_sg_1 <= sg_1
    perv_nrm_sg_1 <= sg_1
    perv_rnd_sg_1 <= sg_1
    perv_scr_sg_1 <= sg_1
    perv_pic_sg_1 <= sg_1
    perv_cr2_sg_1 <= sg_1
    perv_tbl_thold_1 <= thold_1
    perv_tbe_thold_1 <= thold_1
    perv_eie_thold_1 <= thold_1
    perv_eov_thold_1 <= thold_1
    perv_fmt_thold_1 <= thold_1
    perv_mul_thold_1 <= thold_1
    perv_alg_thold_1 <= thold_1
    perv_sa3_thold_1 <= thold_1
    perv_add_thold_1 <= thold_1
    perv_lza_thold_1 <= thold_1
    perv_nrm_thold_1 <= thold_1
    perv_rnd_thold_1 <= thold_1
    perv_scr_thold_1 <= thold_1
    perv_pic_thold_1 <= thold_1
    perv_cr2_thold_1 <= thold_1
    perv_tbl_fpu_enable <= fpu_enable
    perv_tbe_fpu_enable <= fpu_enable
    perv_eie_fpu_enable <= fpu_enable
    perv_eov_fpu_enable <= fpu_enable
    perv_fmt_fpu_enable <= fpu_enable
    perv_mul_fpu_enable <= fpu_enable
    perv_alg_fpu_enable <= fpu_enable
    perv_sa3_fpu_enable <= fpu_enable
    perv_add_fpu_enable <= fpu_enable
    perv_lza_fpu_enable <= fpu_enable
    perv_nrm_fpu_enable <= fpu_enable
    perv_rnd_fpu_enable <= fpu_enable
    perv_scr_fpu_enable <= fpu_enable
    perv_pic_fpu_enable <= fpu_enable
    perv_cr2_fpu_enable <= fpu_enable
    fbyp_delay_lclkr <= delay_lclkr[6]
    fbyp_mpw1_b <= mpw1_b[6]
    fbyp_mpw2_b <= mpw2_b[1]
    fbyp_f_byp_si <= scan_in[18]
    fbyp_f_dcd_ex1_div_beg <= lit(0, width: 1)
    f_byp_fmt_ex2_a_expo <= fbyp_f_byp_fmt_ex2_a_expo
    f_byp_fmt_ex2_c_expo <= fbyp_f_byp_fmt_ex2_c_expo
    f_byp_fmt_ex2_b_expo <= fbyp_f_byp_fmt_ex2_b_expo
    f_byp_eie_ex2_a_expo <= fbyp_f_byp_eie_ex2_a_expo
    f_byp_eie_ex2_c_expo <= fbyp_f_byp_eie_ex2_c_expo
    f_byp_eie_ex2_b_expo <= fbyp_f_byp_eie_ex2_b_expo
    f_byp_alg_ex2_a_expo <= fbyp_f_byp_alg_ex2_a_expo
    f_byp_alg_ex2_c_expo <= fbyp_f_byp_alg_ex2_c_expo
    f_byp_alg_ex2_b_expo <= fbyp_f_byp_alg_ex2_b_expo
    f_byp_fmt_ex2_a_frac <= fbyp_f_byp_fmt_ex2_a_frac
    f_byp_fmt_ex2_c_frac <= fbyp_f_byp_fmt_ex2_c_frac
    f_byp_fmt_ex2_b_frac <= fbyp_f_byp_fmt_ex2_b_frac
    f_byp_alg_ex2_b_frac <= fbyp_f_byp_alg_ex2_b_frac
    f_byp_mul_ex2_a_frac <= fbyp_f_byp_mul_ex2_a_frac
    ffmt_delay_lclkr <= delay_lclkr[6..5]
    ffmt_mpw1_b <= mpw1_b[6..5]
    ffmt_mpw2_b <= mpw2_b[1]
    ffmt_f_fmt_si <= scan_in[17]
    f_fmt_ex2_bop_byt <= ffmt_f_fmt_ex2_bop_byt
    f_fmt_ex2_b_frac <= ffmt_f_fmt_ex2_b_frac
    f_fmt_ex2_b_expo_gst_b <= ffmt_f_fmt_ex2_b_expo_gst_b
    f_fmt_ex3_pass_frac <= ffmt_f_fmt_ex3_pass_frac
    feie_delay_lclkr <= delay_lclkr[5..4]
    feie_mpw1_b <= mpw1_b[5..4]
    feie_mpw2_b <= mpw2_b[1]
    feie_f_eie_si <= scan_in[16]
    f_eie_ex3_tbl_expo <= feie_f_eie_ex3_tbl_expo
    f_eie_ex3_lzo_expo <= feie_f_eie_ex3_lzo_expo
    f_eie_ex3_b_expo <= feie_f_eie_ex3_b_expo
    f_eie_ex4_iexp <= feie_f_eie_ex4_iexp
    feov_delay_lclkr <= delay_lclkr[3..2]
    feov_mpw1_b <= mpw1_b[3..2]
    feov_f_eov_si <= scan_in[15]
    feov_f_pic_ex5_sel_ov_spec <= lit(0, width: 1)
    f_eov_ex6_expo_p0 <= feov_f_eov_ex6_expo_p0
    f_eov_ex6_expo_p1 <= feov_f_eov_ex6_expo_p1
    f_eov_ex6_expo_p0_ue1oe1 <= feov_f_eov_ex6_expo_p0_ue1oe1
    f_eov_ex6_expo_p1_ue1oe1 <= feov_f_eov_ex6_expo_p1_ue1oe1
    fmul_delay_lclkr <= delay_lclkr[5]
    fmul_mpw1_b <= mpw1_b[5]
    fmul_mpw2_b <= mpw2_b[1]
    fmul_f_mul_si <= scan_in[14]
    f_mul_ex3_sum <= fmul_f_mul_ex3_sum
    f_mul_ex3_car <= fmul_f_mul_ex3_car
    falg_delay_lclkr <= delay_lclkr[6..4]
    falg_mpw1_b <= mpw1_b[6..4]
    falg_mpw2_b <= mpw2_b[1]
    falg_f_alg_si <= scan_in[13]
    f_alg_ex3_res <= falg_f_alg_ex3_res
    fsa3_delay_lclkr <= delay_lclkr[5..4]
    fsa3_mpw1_b <= mpw1_b[5..4]
    fsa3_mpw2_b <= mpw2_b[1]
    fsa3_f_sa3_si <= scan_in[12]
    f_sa3_ex4_s_lza <= fsa3_f_sa3_ex4_s_lza
    f_sa3_ex4_c_lza <= fsa3_f_sa3_ex4_c_lza
    f_sa3_ex4_s_add <= fsa3_f_sa3_ex4_s_add
    f_sa3_ex4_c_add <= fsa3_f_sa3_ex4_c_add
    fadd_delay_lclkr <= delay_lclkr[4..3]
    fadd_mpw1_b <= mpw1_b[4..3]
    fadd_mpw2_b <= mpw2_b[1]
    fadd_f_add_si <= scan_in[11]
    f_add_ex5_res <= fadd_f_add_ex5_res
    f_add_ex5_fpcc_iu <= fadd_f_add_ex5_fpcc_iu
    f_add_ex5_to_int_ovf_wd <= fadd_f_add_ex5_to_int_ovf_wd
    f_add_ex5_to_int_ovf_dw <= fadd_f_add_ex5_to_int_ovf_dw
    flze_delay_lclkr <= delay_lclkr[5..4]
    flze_mpw1_b <= mpw1_b[5..4]
    flze_mpw2_b <= mpw2_b[1]
    flze_f_lze_si <= scan_in[10]
    flze_f_fmt_ex3_pass_msb_dp <= f_fmt_ex3_pass_frac[52]
    f_lze_ex3_lzo_din <= flze_f_lze_ex3_lzo_din
    f_lze_ex4_sh_rgt_amt <= flze_f_lze_ex4_sh_rgt_amt
    flza_delay_lclkr <= delay_lclkr[4..3]
    flza_mpw1_b <= mpw1_b[4..3]
    flza_mpw2_b <= mpw2_b[1]
    flza_f_lza_si <= scan_in[9]
    f_lza_ex5_lza_amt <= flza_f_lza_ex5_lza_amt
    f_lza_ex5_lza_dcd64_cp1 <= flza_f_lza_ex5_lza_dcd64_cp1
    f_lza_ex5_lza_dcd64_cp2 <= flza_f_lza_ex5_lza_dcd64_cp2
    f_lza_ex5_lza_dcd64_cp3 <= flza_f_lza_ex5_lza_dcd64_cp3
    f_lza_ex5_lza_amt_eov <= flza_f_lza_ex5_lza_amt_eov
    fnrm_delay_lclkr <= delay_lclkr[3..2]
    fnrm_mpw1_b <= mpw1_b[3..2]
    fnrm_f_nrm_si <= scan_in[8]
    f_nrm_ex6_res <= fnrm_f_nrm_ex6_res
    f_nrm_ex6_int_lsbs <= fnrm_f_nrm_ex6_int_lsbs
    f_nrm_ex6_fpscr_wr_dat_dfp <= fnrm_f_nrm_ex6_fpscr_wr_dat_dfp
    f_nrm_ex6_fpscr_wr_dat <= fnrm_f_nrm_ex6_fpscr_wr_dat
    frnd_delay_lclkr <= delay_lclkr[2..1]
    frnd_mpw1_b <= mpw1_b[2..1]
    frnd_mpw2_b <= mpw2_b[0]
    frnd_f_rnd_si <= scan_in[7]
    frnd_f_dsq_ex6_divsqrt_flag_fpscr <= f_dsq_ex6_divsqrt_flag_fpscr[15..5]
    rnd_ex7_res_expo <= frnd_f_rnd_ex7_res_expo
    rnd_ex7_res_frac <= frnd_f_rnd_ex7_res_frac
    fgst_delay_lclkr <= delay_lclkr[5..2]
    fgst_mpw1_b <= mpw1_b[5..2]
    fgst_f_gst_si <= scan_in[6]
    f_gst_ex6_logexp_exp <= fgst_f_gst_ex6_logexp_exp
    f_gst_ex6_logexp_fract <= fgst_f_gst_ex6_logexp_fract
    fdsq_delay_lclkr <= delay_lclkr[6]
    fdsq_mpw1_b <= mpw1_b[6]
    fdsq_mpw2_b <= mpw2_b[1]
    fdsq_f_dsq_si <= scan_in[5]
    fdsq_ex0_act_b <= lit(0, width: 1)
    fpic_delay_lclkr <= delay_lclkr[6..2]
    fpic_mpw1_b <= mpw1_b[6..2]
    fpic_f_pic_si <= scan_in[4]
    fpic_f_dcd_ex1_div_beg <= lit(0, width: 1)
    fpic_f_dcd_ex1_sqrt_beg <= lit(0, width: 1)
    fpic_f_add_ex5_fpcc_iu <= cat(f_add_ex5_flag_lt, f_add_ex5_flag_gt, f_add_ex5_flag_eq, f_add_ex5_flag_nan)
    f_mad_ex4_uc_round_mode <= fpic_f_mad_ex4_uc_round_mode
    fpic_f_dcd_ex3_uc_guard <= f_dcd_ex3_uc_gs[1]
    fpic_f_dcd_ex3_uc_sticky <= f_dcd_ex3_uc_gs[0]
    f_pic_ex6_fprf_spec_b <= fpic_f_pic_ex6_fprf_spec_b
    fcr2_f_cr2_si <= scan_in[3]
    f_cr2_ex4_thread_b <= fcr2_f_cr2_ex4_thread_b
    f_cr2_ex4_fpscr_bit_data_b <= fcr2_f_cr2_ex4_fpscr_bit_data_b
    f_cr2_ex4_fpscr_bit_mask_b <= fcr2_f_cr2_ex4_fpscr_bit_mask_b
    f_cr2_ex4_fpscr_nib_mask_b <= fcr2_f_cr2_ex4_fpscr_nib_mask_b
    f_cr2_ex6_fpscr_rd_dat <= fcr2_f_cr2_ex6_fpscr_rd_dat
    f_cr2_ex7_fpscr_rd_dat <= fcr2_f_cr2_ex7_fpscr_rd_dat
    fscr_delay_lclkr <= delay_lclkr[3..0]
    fscr_mpw1_b <= mpw1_b[3..0]
    fscr_f_scr_si <= scan_in[2]
    fscr_f_pic_ex6_ox_spec_b <= lit(1, width: 1)
    fscr_f_pic_ex6_ux_spec_b <= lit(1, width: 1)
    f_scr_ex6_fpscr_rd_dat_dfp <= fscr_f_scr_ex6_fpscr_rd_dat_dfp
    f_scr_ex6_fpscr_rd_dat <= fscr_f_scr_ex6_fpscr_rd_dat
    fscr_f_dsq_ex6_divsqrt_flag_fpscr_zx <= f_dsq_ex6_divsqrt_flag_fpscr[13]
    fscr_f_dsq_ex6_divsqrt_flag_fpscr_idi <= f_dsq_ex6_divsqrt_flag_fpscr[4]
    fscr_f_dsq_ex6_divsqrt_flag_fpscr_zdz <= f_dsq_ex6_divsqrt_flag_fpscr[3]
    fscr_f_dsq_ex6_divsqrt_flag_fpscr_sqrt <= f_dsq_ex6_divsqrt_flag_fpscr[2]
    fscr_f_dsq_ex6_divsqrt_flag_fpscr_nan <= f_dsq_ex6_divsqrt_flag_fpscr[1]
    fscr_f_dsq_ex6_divsqrt_flag_fpscr_snan <= f_dsq_ex6_divsqrt_flag_fpscr[0]
    f_scr_ex8_cr_fld <= fscr_f_scr_ex8_cr_fld
    f_scr_ex8_fx_thread0 <= fscr_f_scr_ex8_fx_thread0
    f_scr_ex8_fx_thread1 <= fscr_f_scr_ex8_fx_thread1
    f_scr_cpl_fx_thread0 <= fscr_f_scr_cpl_fx_thread0
    f_scr_cpl_fx_thread1 <= fscr_f_scr_cpl_fx_thread1
    ftbe_delay_lclkr <= delay_lclkr[5..4]
    ftbe_mpw1_b <= mpw1_b[5..4]
    ftbe_mpw2_b <= mpw2_b[1]
    ftbe_si <= scan_in[1]
    f_tbe_ex4_res_expo <= ftbe_f_tbe_ex4_res_expo
    ftbl_delay_lclkr <= delay_lclkr[5..2]
    ftbl_mpw1_b <= mpw1_b[5..2]
    ftbl_si <= scan_in[0]
    ftbl_f_fmt_ex2_b_frac <= f_fmt_ex2_b_frac[18..13]
    ftbl_f_fmt_ex3_b_frac <= f_fmt_ex3_pass_frac[45..30]
    ftbl_f_tbe_ex3_expo_lsb <= f_eie_ex3_tbl_expo[0]
    f_tbl_ex6_est_frac <= ftbl_f_tbl_ex6_est_frac
    scan_out <= cat(
      fbyp_f_byp_so, ffmt_f_fmt_so, feie_f_eie_so, feov_f_eov_so, fmul_f_mul_so, falg_f_alg_so,
      fsa3_f_sa3_so, fadd_f_add_so, flze_f_lze_so, flza_f_lza_so, fnrm_f_nrm_so, frnd_f_rnd_so,
      fgst_f_gst_so, fdsq_f_dsq_so, fpic_f_pic_so, fcr2_f_cr2_so, fscr_f_scr_so, ftbe_so, ftbl_so
    )
    f_byp_mul_ex2_c_frac_0_0 <= fbyp_f_byp_mul_ex2_c_frac[0]
    f_byp_mul_ex2_c_frac_53_1 <= fbyp_f_byp_mul_ex2_c_frac[53..1]
    f_byp_mul_ex2_c_frac <= cat(f_byp_mul_ex2_c_frac_53_1, f_byp_mul_ex2_c_frac_0_0)
  end
end
