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

# dev/verilog/work/fu_pic.v:33 (fixed configuration)
class FuPic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_pic"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr, width: 5
  input :mpw1_b, width: 5
  input :mpw2_b, width: 2
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_pic_si
  output :f_pic_so
  input :f_dcd_ex1_act
  input :f_dcd_ex1_aop_valid
  input :f_dcd_ex1_cop_valid
  input :f_dcd_ex1_bop_valid
  input :f_dcd_ex1_fsel_b
  input :f_dcd_ex1_from_integer_b
  input :f_dcd_ex1_to_integer_b
  input :f_dcd_ex1_rnd_to_int_b
  input :f_dcd_ex1_math_b
  input :f_dcd_ex1_est_recip_b
  input :f_dcd_ex1_est_rsqrt_b
  input :f_dcd_ex1_move_b
  input :f_dcd_ex1_compare_b
  input :f_dcd_ex1_prenorm_b
  input :f_dcd_ex1_frsp_b
  input :f_dcd_ex1_mv_to_scr_b
  input :f_dcd_ex1_mv_from_scr_b
  input :f_dcd_ex1_div_beg
  input :f_dcd_ex1_sqrt_beg
  input :f_dcd_ex1_force_excp_dis
  input :f_dcd_ex1_ftdiv
  input :f_dcd_ex1_ftsqrt
  input :f_fmt_ex3_ae_ge_54
  input :f_fmt_ex3_be_ge_54
  input :f_fmt_ex3_be_ge_2
  input :f_fmt_ex3_be_ge_2044
  input :f_fmt_ex3_tdiv_rng_chk
  input :f_dcd_ex1_sp
  input :f_dcd_ex1_uns_b
  input :f_dcd_ex1_word_b
  input :f_dcd_ex1_sp_conv_b
  input :f_dcd_ex1_pow2e_b
  input :f_dcd_ex1_log2e_b
  input :f_dcd_ex1_ordered_b
  input :f_dcd_ex1_sub_op_b
  input :f_dcd_ex1_op_rnd_v_b
  input :f_dcd_ex1_op_rnd_b, width: 2
  input :f_dcd_ex1_inv_sign_b
  input :f_dcd_ex1_sign_ctl_b, width: 2
  input :f_dcd_ex1_sgncpy_b
  input :f_byp_pic_ex2_a_sign
  input :f_byp_pic_ex2_c_sign
  input :f_byp_pic_ex2_b_sign
  input :f_dcd_ex1_thread, width: 2
  input :f_dcd_ex1_nj_deno
  input :f_dcd_ex1_nj_deni
  input :f_cr2_ex2_fpscr_shadow_thr0, width: 8
  input :f_cr2_ex2_fpscr_shadow_thr1, width: 8
  input :f_fmt_ex2_sp_invalid
  input :f_fmt_ex2_a_zero
  input :f_fmt_ex2_a_expo_max
  input :f_fmt_ex2_a_frac_zero
  input :f_fmt_ex2_a_frac_msb
  input :f_fmt_ex2_c_zero
  input :f_fmt_ex2_c_expo_max
  input :f_fmt_ex2_c_frac_zero
  input :f_fmt_ex2_c_frac_msb
  input :f_fmt_ex2_b_zero
  input :f_fmt_ex2_b_expo_max
  input :f_fmt_ex2_b_frac_zero
  input :f_fmt_ex2_b_frac_msb
  input :f_fmt_ex2_prod_zero
  input :f_fmt_ex2_bexpu_le126
  input :f_fmt_ex2_gt126
  input :f_fmt_ex2_ge128
  input :f_fmt_ex2_inf_and_beyond_sp
  input :f_alg_ex2_sign_frmw
  input :f_fmt_ex3_pass_sign
  input :f_fmt_ex3_pass_msb
  input :f_fmt_ex2_b_imp
  input :f_fmt_ex2_b_frac_z32
  input :f_eie_ex3_wd_ov
  input :f_eie_ex3_dw_ov
  input :f_eie_ex3_wd_ov_if
  input :f_eie_ex3_dw_ov_if
  input :f_eie_ex3_lt_bias
  input :f_eie_ex3_eq_bias_m1
  input :f_alg_ex3_sel_byp
  input :f_alg_ex3_effsub_eac_b
  input :f_alg_ex3_sh_unf
  input :f_alg_ex3_sh_ovf
  input :f_mad_ex3_uc_a_expo_den
  input :f_mad_ex3_uc_a_expo_den_sp
  input :f_alg_ex4_int_fr
  input :f_alg_ex4_int_fi
  input :f_eov_ex5_may_ovf
  input :f_add_ex5_fpcc_iu, width: 4
  input :f_add_ex5_sign_carry
  input :f_add_ex5_to_int_ovf_wd, width: 2
  input :f_add_ex5_to_int_ovf_dw, width: 2
  input :f_fmt_ex3_be_den
  output :f_pic_fmt_ex2_act
  output :f_pic_eie_ex2_act
  output :f_pic_mul_ex2_act
  output :f_pic_alg_ex2_act
  output :f_pic_cr2_ex2_act
  output :f_pic_tbl_ex2_act
  output :f_pic_ex2_ftdiv
  output :f_pic_add_ex2_act_b
  output :f_pic_lza_ex2_act_b
  output :f_pic_eov_ex3_act_b
  output :f_pic_nrm_ex4_act_b
  output :f_pic_rnd_ex4_act_b
  output :f_pic_scr_ex3_act_b
  output :f_pic_ex2_rnd_to_int
  output :f_pic_ex2_fsel
  output :f_pic_ex2_frsp_ue1
  output :f_pic_ex3_frsp_ue1
  output :f_pic_ex3_ue1
  output :f_pic_ex2_effsub_raw
  output :f_pic_ex2_from_integer
  output :f_pic_ex2_sh_ovf_do
  output :f_pic_ex2_sh_ovf_ig_b
  output :f_pic_ex2_sh_unf_do
  output :f_pic_ex2_sh_unf_ig_b
  output :f_pic_ex2_log2e
  output :f_pic_ex2_pow2e
  output :f_pic_ex2_flush_en_sp
  output :f_pic_ex2_flush_en_dp
  output :f_pic_ex3_est_recip
  output :f_pic_ex3_est_rsqrt
  output :f_pic_ex3_force_sel_bexp
  output :f_pic_ex3_lzo_dis_prod
  output :f_pic_ex3_sp_b
  output :f_pic_ex3_sp_lzo
  output :f_pic_ex3_to_integer
  output :f_pic_ex3_prenorm
  output :f_pic_ex3_math_bzer_b
  output :f_pic_ex3_b_valid
  output :f_pic_ex3_rnd_nr
  output :f_pic_ex3_rnd_inf_ok
  output :f_pic_ex4_cmp_sgnneg
  output :f_pic_ex4_cmp_sgnpos
  output :f_pic_ex4_is_eq
  output :f_pic_ex4_is_gt
  output :f_pic_ex4_is_lt
  output :f_pic_ex4_is_nan
  output :f_pic_ex4_sp_b
  output :f_pic_ex4_sel_est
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
  output :f_mad_ex4_uc_special
  output :f_mad_ex4_uc_zx
  output :f_mad_ex4_uc_vxidi
  output :f_mad_ex4_uc_vxzdz
  output :f_mad_ex4_uc_vxsqrt
  output :f_mad_ex4_uc_vxsnan
  output :f_mad_ex4_uc_res_sign
  output :f_mad_ex4_uc_round_mode, width: 2
  output :f_pic_ex5_byp_prod_nz
  output :f_pic_ex5_sel_est_b
  output :f_pic_ex2_nj_deni
  output :f_pic_ex5_nj_deno
  output :f_pic_ex5_oe
  output :f_pic_ex5_ov_en
  output :f_pic_ex5_ovf_en_oe0_b
  output :f_pic_ex5_ovf_en_oe1_b
  output :f_pic_ex5_quiet_b
  input :f_dcd_ex3_uc_inc_lsb
  input :f_dcd_ex3_uc_guard
  input :f_dcd_ex3_uc_sticky
  input :f_dcd_ex3_uc_gs_v
  output :f_pic_ex6_uc_inc_lsb
  output :f_pic_ex6_uc_guard
  output :f_pic_ex6_uc_sticky
  output :f_pic_ex6_uc_g_v
  output :f_pic_ex6_uc_s_v
  output :f_pic_ex5_rnd_inf_ok_b
  output :f_pic_ex5_rnd_ni_b
  output :f_pic_ex5_rnd_nr_b
  output :f_pic_ex5_sel_fpscr_b
  output :f_pic_ex5_sp_b
  output :f_pic_ex5_spec_inf_b
  output :f_pic_ex5_spec_sel_k_e
  output :f_pic_ex5_spec_sel_k_f
  output :f_pic_ex5_to_int_ov_all
  output :f_pic_ex5_to_integer_b
  output :f_pic_ex5_word_b
  output :f_pic_ex5_uns_b
  output :f_pic_ex5_ue
  output :f_pic_ex5_uf_en
  output :f_pic_ex5_unf_en_ue0_b
  output :f_pic_ex5_unf_en_ue1_b
  output :f_pic_ex6_en_exact_zero
  output :f_pic_ex6_frsp
  output :f_pic_ex6_compare_b
  output :f_pic_ex6_fi_pipe_v_b
  output :f_pic_ex6_fi_spec_b
  output :f_pic_ex6_flag_vxcvi_b
  output :f_pic_ex6_flag_vxidi_b
  output :f_pic_ex6_flag_vximz_b
  output :f_pic_ex6_flag_vxisi_b
  output :f_pic_ex6_flag_vxsnan_b
  output :f_pic_ex6_flag_vxsqrt_b
  output :f_pic_ex6_flag_vxvc_b
  output :f_pic_ex6_flag_vxzdz_b
  output :f_pic_ex6_flag_zx_b
  output :f_pic_ex6_fprf_hold_b
  output :f_pic_ex6_fprf_pipe_v_b
  output :f_pic_ex6_fprf_spec_b, width: 5
  output :f_pic_ex6_fr_pipe_v_b
  output :f_pic_ex6_fr_spec_b
  output :f_pic_ex6_invert_sign
  output :f_pic_ex6_k_nan
  output :f_pic_ex6_k_inf
  output :f_pic_ex6_k_max
  output :f_pic_ex6_k_zer
  output :f_pic_ex6_k_one
  output :f_pic_ex6_k_int_maxpos
  output :f_pic_ex6_k_int_maxneg
  output :f_pic_ex6_k_int_zer
  output :f_pic_ex6_ox_pipe_v_b
  output :f_pic_ex6_round_sign
  output :f_pic_ex6_ux_pipe_v_b
  output :f_pic_ex6_scr_upd_move_b
  output :f_pic_ex6_scr_upd_pipe_b
  output :f_pic_ex6_fpr_wr_dis_b

  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :sg_0
  wire :ex1_act
  wire :ex2_act
  wire :ex3_act
  wire :ex4_act
  wire :ex5_act
  wire :ex2_act_add
  wire :ex2_act_lza
  wire :ex3_act_eov
  wire :ex3_act_scr
  wire :ex4_act_nrm
  wire :ex4_act_rnd
  wire :spare_unused, width: 4
  wire :act_so, width: 21
  wire :act_si, width: 21
  wire :ex2_ctl_so, width: 45
  wire :ex2_ctl_si, width: 45
  wire :ex3_ctl_so, width: 57
  wire :ex3_ctl_si, width: 57
  wire :ex4_ctl_so, width: 34
  wire :ex4_ctl_si, width: 34
  wire :ex5_ctl_so, width: 29
  wire :ex5_ctl_si, width: 29
  wire :ex3_flg_so, width: 18
  wire :ex3_flg_si, width: 18
  wire :ex4_scr_so, width: 8
  wire :ex4_scr_si, width: 8
  wire :ex4_flg_so, width: 47
  wire :ex4_flg_si, width: 47
  wire :ex5_scr_so, width: 8
  wire :ex5_scr_si, width: 8
  wire :ex5_flg_so, width: 38
  wire :ex5_flg_si, width: 38
  wire :ex6_flg_so, width: 42
  wire :ex6_flg_si, width: 42
  wire :ex5_may_ovf
  wire :ex6_unused
  wire :ex3_a_sign
  wire :ex4_pass_nan
  wire :ex3_pass_x
  wire :ex2_rnd_fpscr, width: 2
  wire :ex3_rnd_fpscr, width: 2
  wire :ex4_rnd_fpscr, width: 2
  wire :ex2_div_sign
  wire :ex3_div_sign
  wire :ex4_div_sign
  wire :ex1_thread, width: 2
  wire :ex4_ve
  wire :ex4_oe
  wire :ex4_ue
  wire :ex4_ze
  wire :ex4_xe
  wire :ex4_nonieee
  wire :ex4_rnd0
  wire :ex4_rnd1
  wire :ex5_ve
  wire :ex5_oe
  wire :ex5_ue
  wire :ex5_ze
  wire :ex5_xe
  wire :ex5_nonieee
  wire :ex5_rnd0
  wire :ex5_rnd1
  wire :ex3_toint_nan_sign
  wire :ex2_uc_ft_neg
  wire :ex3_uc_ft_neg
  wire :ex4_uc_ft_neg
  wire :ex2_uc_ft_pos
  wire :ex3_uc_ft_pos
  wire :ex4_uc_ft_pos
  wire :ex2_a_inf
  wire :ex2_a_nan
  wire :ex2_a_sign
  wire :ex2_b_inf
  wire :ex2_b_nan
  wire :ex2_b_sign
  wire :ex2_b_sign_adj
  wire :ex2_b_sign_adj_x
  wire :ex2_b_sign_alt
  wire :ex2_a_valid
  wire :ex2_c_valid
  wire :ex2_b_valid
  wire :ex2_c_inf
  wire :ex2_sp_invalid
  wire :ex3_sp_invalid
  wire :ex2_c_nan
  wire :ex2_c_sign
  wire :ex2_compare
  wire :ex2_div_beg
  wire :ex2_est_recip
  wire :ex2_est_rsqrt
  wire :ex2_op_rnd_v
  wire :ex2_op_rnd, width: 2
  wire :ex2_from_integer
  wire :ex2_frsp
  wire :ex2_fsel
  wire :ex2_inv_sign
  wire :ex2_lzo_dis
  wire :ex2_uc_mid
  wire :ex3_uc_mid
  wire :ex4_uc_mid
  wire :ex5_uc_mid
  wire :ex2_math
  wire :ex2_move
  wire :ex2_mv_from_scr
  wire :ex2_mv_to_scr
  wire :ex2_p_sign
  wire :ex2_prenorm
  wire :ex2_sign_ctl, width: 2
  wire :ex2_sp
  wire :ex2_sp_b
  wire :ex2_sqrt_beg
  wire :ex2_sub_op
  wire :ex2_to_integer
  wire :ex2_ordered
  wire :ex2_word
  wire :ex1_uns
  wire :ex1_sp_conv
  wire :ex2_uns
  wire :ex3_uns
  wire :ex4_uns
  wire :ex5_uns
  wire :ex2_sp_conv
  wire :ex3_a_frac_msb
  wire :ex3_a_inf
  wire :ex3_a_nan
  wire :ex3_a_zero
  wire :ex3_any_inf
  wire :ex3_b_frac_msb
  wire :ex3_b_inf
  wire :ex3_b_nan
  wire :ex3_b_sign_adj
  wire :ex3_to_int_uns_neg
  wire :ex4_to_int_uns_neg
  wire :ex5_to_int_uns_neg
  wire :ex3_wd_ov_x
  wire :ex3_dw_ov_x
  wire :ex3_b_sign_alt
  wire :ex3_b_zero
  wire :ex4_b_zero
  wire :ex3_c_frac_msb
  wire :ex3_c_inf
  wire :ex3_c_nan
  wire :ex3_c_zero
  wire :ex3_cmp_sgnneg
  wire :ex3_cmp_sgnpos
  wire :ex3_cmp_zero
  wire :ex3_compare
  wire :ex3_div_beg
  wire :ex4_div_beg
  wire :ex5_div_beg
  wire :ex3_est_recip
  wire :ex3_est_rsqrt
  wire :ex3_rnd_dis
  wire :ex3_op_rnd, width: 2
  wire :ex3_from_integer
  wire :ex3_frsp
  wire :ex3_fsel
  wire :ex3_gen_inf
  wire :ex3_gen_max
  wire :ex3_gen_nan
  wire :ex3_gen_zero
  wire :ex3_inf_sign
  wire :ex3_inv_sign
  wire :ex3_is_eq
  wire :ex3_is_gt
  wire :ex3_is_lt
  wire :ex3_is_nan
  wire :ex3_lzo_dis
  wire :ex3_math
  wire :ex3_move
  wire :ex3_mv_from_scr
  wire :ex3_mv_to_scr
  wire :ex3_neg_sqrt_nz
  wire :ex3_p_inf
  wire :ex3_p_sign
  wire :ex3_p_zero
  wire :ex3_pass_en
  wire :ex3_pass_nan
  wire :ex3_prenorm
  wire :ex3_quiet
  wire :ex3_rnd0
  wire :ex3_rnd1
  wire :ex3_rnd_inf_ok
  wire :ex3_rnd_nr
  wire :ex3_sp
  wire :ex3_sp_notrunc
  wire :ex3_sp_o_frsp
  wire :ex3_spec_sign
  wire :ex3_sqrt_beg
  wire :ex4_sqrt_beg
  wire :ex5_sqrt_beg
  wire :ex3_sub_op
  wire :ex3_to_integer
  wire :ex3_ue
  wire :ex3_ordered
  wire :ex3_nonieee
  wire :ex3_ze
  wire :ex3_ve
  wire :ex3_oe
  wire :ex3_xe
  wire :ex3_vxcvi
  wire :ex3_vxidi
  wire :ex3_vximz
  wire :ex3_vxisi
  wire :ex3_vxsnan
  wire :ex3_vxsqrt
  wire :ex3_vxvc
  wire :ex3_vxzdz
  wire :ex3_word
  wire :ex3_zx
  wire :ex4_b_sign_adj
  wire :ex4_b_sign_alt
  wire :ex4_cmp_sgnneg
  wire :ex4_cmp_sgnpos
  wire :ex4_compare
  wire :ex4_dw_ov
  wire :ex4_dw_ov_if
  wire :ex4_effsub_eac
  wire :ex5_effsub_eac
  wire :ex4_est_recip
  wire :ex4_est_rsqrt
  wire :ex4_rnd_dis
  wire :ex4_from_integer
  wire :ex4_frsp
  wire :ex4_fsel
  wire :ex4_gen_inf
  wire :ex4_gen_inf_mutex
  wire :ex4_gen_max_mutex
  wire :ex4_gen_max
  wire :ex4_gen_nan
  wire :ex4_gen_nan_mutex
  wire :ex4_gen_zer_mutex
  wire :ex4_gen_zero
  wire :ex4_inv_sign
  wire :ex4_is_eq
  wire :ex4_is_gt
  wire :ex4_is_lt
  wire :ex4_is_nan
  wire :ex4_math
  wire :ex4_move
  wire :ex4_mv_from_scr
  wire :ex4_mv_to_scr
  wire :ex4_oe_x
  wire :ex4_ov_en
  wire :ex4_ovf_en_oe0
  wire :ex4_ovf_en_oe1
  wire :ex4_p_sign
  wire :ex4_p_sign_may
  wire :ex4_prenorm
  wire :ex4_quiet
  wire :ex4_sel_byp
  wire :ex4_sh_ovf
  wire :ex4_sh_unf
  wire :ex4_sign_nco
  wire :ex4_sign_pco
  wire :ex4_sp
  wire :ex4_sp_x
  wire :ex4_sp_conv
  wire :ex3_sp_conv
  wire :ex4_spec_sel_e
  wire :ex4_spec_sel_f
  wire :ex4_spec_sign
  wire :ex4_spec_sign_x
  wire :ex4_spec_sign_sel
  wire :ex4_sub_op
  wire :ex4_to_int_dw
  wire :ex4_to_int_ov
  wire :ex4_to_int_ov_if
  wire :ex4_to_int_wd
  wire :ex4_to_integer
  wire :ex4_ue_x
  wire :ex4_uf_en
  wire :ex4_unf_en_oe0
  wire :ex4_unf_en_oe1
  wire :ex4_vxcvi
  wire :ex4_vxidi
  wire :ex4_vximz
  wire :ex4_vxisi
  wire :ex4_vxsnan
  wire :ex4_vxsqrt
  wire :ex4_vxvc
  wire :ex4_vxzdz
  wire :ex4_wd_ov
  wire :ex4_wd_ov_if
  wire :ex4_word
  wire :ex4_word_to
  wire :ex4_zx
  wire :ex5_compare
  wire :ex6_compare
  wire :ex5_en_exact_zero
  wire :ex5_est_recip
  wire :ex5_est_rsqrt
  wire :ex5_rnd_dis
  wire :ex5_fpr_wr_dis
  wire :ex5_fprf_pipe_v
  wire :ex5_fprf_spec, width: 5
  wire :ex5_fprf_spec_x, width: 5
  wire :ex5_fr_pipe_v
  wire :ex5_from_integer
  wire :ex5_frsp
  wire :ex6_frsp
  wire :ex5_fsel
  wire :ex5_gen_inf
  wire :ex5_gen_inf_sign
  wire :ex5_gen_max
  wire :ex5_gen_nan
  wire :ex5_pass_nan
  wire :ex5_gen_zero
  wire :ex5_inv_sign
  wire :ex5_invert_sign
  wire :ex5_k_max_fp
  wire :ex5_math
  wire :ex5_move
  wire :ex5_mv_from_scr
  wire :ex5_mv_to_scr
  wire :ex5_ov_en
  wire :ex5_ovf_en_oe0
  wire :ex5_ovf_en_oe1
  wire :ex5_ox_pipe_v
  wire :ex5_prenorm
  wire :ex5_quiet
  wire :ex5_rnd_en
  wire :ex5_rnd_inf_ok
  wire :ex5_rnd_pi
  wire :ex5_rnd_ni
  wire :ex5_rnd_nr
  wire :ex5_rnd_zr
  wire :ex5_rnd_nr_ok
  wire :ex5_round_sign
  wire :ex5_round_sign_x
  wire :ex5_scr_upd_move
  wire :ex5_scr_upd_pipe
  wire :ex5_sel_spec_e
  wire :ex5_sel_spec_f
  wire :ex5_sel_spec_fr
  wire :ex5_sign_nco
  wire :ex5_sign_pco
  wire :ex5_sign_nco_x
  wire :ex5_sign_pco_x
  wire :ex5_sign_nco_xx
  wire :ex5_sign_pco_xx
  wire :ex5_sp
  wire :ex5_spec_sel_e
  wire :ex5_spec_sel_f
  wire :ex5_sub_op
  wire :ex5_to_int_dw
  wire :ex5_to_int_ov
  wire :ex5_to_int_ov_if
  wire :ex5_to_int_wd
  wire :ex5_to_integer
  wire :ex5_uf_en
  wire :ex5_unf_en_oe0
  wire :ex5_unf_en_oe1
  wire :ex5_upd_fpscr_ops
  wire :ex5_vx
  wire :ex5_vxidi
  wire :ex5_vximz
  wire :ex5_vxisi
  wire :ex5_vxsnan
  wire :ex5_vxsqrt
  wire :ex5_vxvc
  wire :ex5_vxcvi
  wire :ex5_vxcvi_ov
  wire :ex5_to_int_ov_all_x
  wire :ex5_to_int_ov_all
  wire :ex5_to_int_ov_all_gt
  wire :ex5_to_int_k_sign
  wire :ex5_vxzdz
  wire :ex5_word
  wire :ex5_zx
  wire :ex6_en_exact_zero
  wire :ex6_fpr_wr_dis
  wire :ex6_fprf_pipe_v
  wire :ex6_fprf_spec, width: 5
  wire :ex6_fr_pipe_v
  wire :ex6_invert_sign
  wire :ex6_ox_pipe_v
  wire :ex6_round_sign
  wire :ex6_scr_upd_move
  wire :ex6_scr_upd_pipe
  wire :ex6_vxcvi
  wire :ex6_vxidi
  wire :ex6_vximz
  wire :ex6_vxisi
  wire :ex6_vxsnan
  wire :ex6_vxsqrt
  wire :ex6_vxvc
  wire :ex6_vxzdz
  wire :ex6_zx
  wire :ex6_k_nan
  wire :ex6_k_inf
  wire :ex6_k_max
  wire :ex6_k_zer
  wire :ex6_k_int_maxpos
  wire :ex6_k_int_maxneg
  wire :ex6_k_int_zer
  wire :ex5_gen_any
  wire :ex5_k_nan
  wire :ex5_k_inf
  wire :ex5_k_max
  wire :ex5_k_zer
  wire :ex5_k_int_maxpos
  wire :ex5_k_int_maxneg
  wire :ex5_k_int_zer
  wire :ex5_k_nan_x
  wire :ex5_k_inf_x
  wire :ex5_k_max_x
  wire :ex5_k_zer_x
  wire :ex3_a_valid
  wire :ex3_c_valid
  wire :ex3_b_valid
  wire :ex3_prod_zero
  wire :ex5_byp_prod_nz
  wire :ex4_byp_prod_nz
  wire :ex4_byp_prod_nz_sub
  wire :ex4_a_valid
  wire :ex4_c_valid
  wire :ex4_b_valid
  wire :ex4_prod_zero
  wire :ex5_int_fr
  wire :ex5_int_fi
  wire :ex5_fi_spec
  wire :ex5_fr_spec
  wire :ex6_fi_spec
  wire :ex6_fr_spec
  wire :ex3_toint_genz
  wire :ex3_a_snan
  wire :ex3_b_snan
  wire :ex3_c_snan
  wire :ex3_a_qnan
  wire :ex3_b_qnan
  wire :ex3_nan_op_grp1
  wire :ex3_nan_op_grp2
  wire :ex3_compo
  wire :ex6_fprf_hold
  wire :ex5_fprf_hold
  wire :ex5_fprf_hold_ops
  wire :ex2_bf_10000
  wire :ex3_bf_10000
  wire :ex4_bf_10000
  wire :ex2_rnd_to_int
  wire :ex3_rnd_to_int
  wire :ex4_rnd_to_int
  wire :ex5_rnd_to_int
  wire :ex4_lt_bias
  wire :ex4_eq_bias_m1
  wire :ex4_gen_rnd2int
  wire :ex4_gen_one_rnd2int
  wire :ex4_gen_zer_rnd2int
  wire :ex3_gen_one
  wire :ex4_gen_one
  wire :ex4_gen_one_mutex
  wire :ex5_gen_one
  wire :ex5_k_one
  wire :ex6_k_one
  wire :ex5_k_one_x
  wire :ex4_rnd2int_up
  wire :ex5_sel_est
  wire :ex2_ve
  wire :ex2_oe
  wire :ex2_ue
  wire :ex2_ze
  wire :ex2_xe
  wire :ex2_nonieee
  wire :ex2_rnd0
  wire :ex2_rnd1
  wire :ex2_rnd_dis
  wire :ex1_fsel
  wire :ex1_from_integer
  wire :ex1_to_integer
  wire :ex1_math
  wire :ex1_est_recip
  wire :ex1_est_rsqrt
  wire :ex1_move
  wire :ex1_compare
  wire :ex1_prenorm
  wire :ex1_frsp
  wire :ex1_mv_to_scr
  wire :ex1_mv_from_scr
  wire :ex1_div_beg
  wire :ex1_sqrt_beg
  wire :ex1_sp
  wire :ex1_word
  wire :ex1_ordered
  wire :ex1_sub_op
  wire :ex1_op_rnd_v
  wire :ex1_inv_sign
  wire :ex1_sign_ctl, width: 2
  wire :ex1_sgncpy
  wire :ex2_sgncpy
  wire :ex1_op_rnd, width: 2
  wire :ex1_rnd_to_int
  wire :ex3_effsub_eac
  wire :ex2_flush_dis_dp
  wire :ex2_flush_dis_sp
  wire :ex5_to_integer_ken
  wire :ex1_log2e
  wire :ex1_pow2e
  wire :ex2_log2e
  wire :ex2_pow2e
  wire :ex3_log2e
  wire :ex3_pow2e
  wire :ex4_log2e
  wire :ex4_pow2e
  wire :ex5_log2e
  wire :ex5_pow2e
  wire :ex3_log_ofzero
  wire :ex3_bexpu_le126
  wire :ex3_gt126
  wire :ex3_ge128
  wire :ex3_gen_nan_log
  wire :ex3_gen_inf_log
  wire :ex3_gen_inf_pow
  wire :ex3_gen_zero_pow
  wire :ex2_ovf_unf_dis
  wire :ex3_ovf_unf_dis
  wire :ex4_ovf_unf_dis
  wire :ex5_ovf_unf_dis
  wire :ex3_exact_zero_sign
  wire :ex3_rnd_ni
  wire :ex3_gen_inf_sq
  wire :ex3_gen_inf_dv
  wire :ex3_gen_zer_sq
  wire :ex3_gen_zer_dv
  wire :ex3_gen_nan_sq
  wire :ex3_gen_nan_dv
  wire :ex3_prenorm_special
  wire :ex3_prenorm_sign
  wire :ex4_uc_inc_lsb
  wire :ex5_uc_inc_lsb
  wire :ex6_uc_inc_lsb
  wire :ex4_uc_guard
  wire :ex5_uc_guard
  wire :ex6_uc_guard
  wire :ex4_uc_sticky
  wire :ex5_uc_sticky
  wire :ex6_uc_sticky
  wire :ex4_uc_gs_v
  wire :ex5_uc_gs_v
  wire :ex5_uc_s_v
  wire :ex5_uc_g_v
  wire :ex6_uc_s_v
  wire :ex6_uc_g_v
  wire :ex3_uc_g_ig
  wire :ex4_uc_g_ig
  wire :ex5_uc_g_ig
  wire :ex2_force_excp_dis
  wire :ex1_uc_end_nspec
  wire :ex2_uc_end_nspec
  wire :ex1_uc_end_spec
  wire :ex2_uc_end_spec
  wire :ex3_uc_end_spec
  wire :ex4_uc_end_spec
  wire :ex5_uc_end_spec
  wire :unused
  wire :ex1_nj_deno_x
  wire :ex2_nj_deno
  wire :ex3_nj_deno
  wire :ex4_nj_deno
  wire :ex4_nj_deno_x
  wire :ex5_nj_deno
  wire :ex1_nj_deni_x
  wire :ex2_nj_deni
  wire :ex1_den_ok
  wire :ex3_gen_nan_pow
  wire :ex3_inf_and_beyond_sp
  wire :ex2_ftdiv
  wire :ex2_ftsqrt
  wire :ex3_ftdiv
  wire :ex3_ftsqrt
  wire :ex3_accuracy
  wire :ex3_b_imp
  wire :ex2_fpscr_shadow, width: 8
  wire :ex2_thread, width: 2
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_mpw2_b
  wire :act_lat_din, width: 21
  wire :act_lat_dout, width: 21
  wire :ex2_ctl_lat_d_mode
  wire :ex2_ctl_lat_delay_lclkr
  wire :ex2_ctl_lat_mpw1_b
  wire :ex2_ctl_lat_mpw2_b
  wire :ex2_ctl_lat_din, width: 45
  wire :ex2_ctl_lat_dout, width: 45
  wire :ex3_ctl_lat_d_mode
  wire :ex3_ctl_lat_delay_lclkr
  wire :ex3_ctl_lat_mpw1_b
  wire :ex3_ctl_lat_mpw2_b
  wire :ex3_ctl_lat_din, width: 57
  wire :ex3_ctl_lat_dout, width: 57
  wire :ex3_flg_lat_d_mode
  wire :ex3_flg_lat_delay_lclkr
  wire :ex3_flg_lat_mpw1_b
  wire :ex3_flg_lat_mpw2_b
  wire :ex3_flg_lat_din, width: 18
  wire :ex3_flg_lat_dout, width: 18
  wire :ex4_scr_lat_d_mode
  wire :ex4_scr_lat_delay_lclkr
  wire :ex4_scr_lat_mpw1_b
  wire :ex4_scr_lat_mpw2_b
  wire :ex4_scr_lat_din, width: 8
  wire :ex4_scr_lat_dout, width: 8
  wire :ex4_ctl_lat_d_mode
  wire :ex4_ctl_lat_delay_lclkr
  wire :ex4_ctl_lat_mpw1_b
  wire :ex4_ctl_lat_mpw2_b
  wire :ex4_ctl_lat_din, width: 34
  wire :ex4_ctl_lat_dout, width: 34
  wire :ex4_flg_lat_d_mode
  wire :ex4_flg_lat_delay_lclkr
  wire :ex4_flg_lat_mpw1_b
  wire :ex4_flg_lat_mpw2_b
  wire :ex4_flg_lat_din, width: 47
  wire :ex4_flg_lat_dout, width: 47
  wire :ex5_scr_lat_d_mode
  wire :ex5_scr_lat_delay_lclkr
  wire :ex5_scr_lat_mpw1_b
  wire :ex5_scr_lat_mpw2_b
  wire :ex5_scr_lat_din, width: 8
  wire :ex5_scr_lat_dout, width: 8
  wire :ex5_ctl_lat_d_mode
  wire :ex5_ctl_lat_delay_lclkr
  wire :ex5_ctl_lat_mpw1_b
  wire :ex5_ctl_lat_mpw2_b
  wire :ex5_ctl_lat_din, width: 29
  wire :ex5_ctl_lat_dout, width: 29
  wire :ex5_flg_lat_d_mode
  wire :ex5_flg_lat_delay_lclkr
  wire :ex5_flg_lat_mpw1_b
  wire :ex5_flg_lat_mpw2_b
  wire :ex5_flg_lat_din, width: 38
  wire :ex5_flg_lat_dout, width: 38
  wire :ex6_flg_lat_d_mode
  wire :ex6_flg_lat_delay_lclkr
  wire :ex6_flg_lat_mpw1_b
  wire :ex6_flg_lat_mpw2_b
  wire :ex6_flg_lat_din, width: 42
  wire :ex6_flg_lat_dout, width: 42
  wire :ex1_sign_ctl_0_0
  wire :ex1_sign_ctl_1_1
  wire :ex1_op_rnd_0_0
  wire :ex1_op_rnd_1_1
  wire :ex5_fprf_spec_x_0_0
  wire :ex5_fprf_spec_x_2_2
  wire :ex5_fprf_spec_x_3_3
  wire :ex5_fprf_spec_x_4_4
  wire :spare_unused_0_0
  wire :spare_unused_1_1
  wire :spare_unused_2_2
  wire :spare_unused_3_3
  wire :ex2_op_rnd_0_0
  wire :ex2_op_rnd_1_1
  wire :ex2_sign_ctl_0_0
  wire :ex2_sign_ctl_1_1
  wire :ex3_rnd_fpscr_0_0
  wire :ex3_rnd_fpscr_1_1
  wire :ex3_op_rnd_0_0
  wire :ex3_op_rnd_1_1
  wire :ex4_rnd_fpscr_0_0
  wire :ex4_rnd_fpscr_1_1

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

  instance :act_lat, TriRlmregP67
  port :vdd => [:act_lat, :vd]
  port :gnd => [:act_lat, :gd]
  port :clk => [:act_lat, :clk]
  port :rst => [:act_lat, :rst]
  port :fpu_enable => [:act_lat, :act]
  port :force_t => [:act_lat, :force_t]
  port :thold_0_b => [:act_lat, :thold_b]
  port :act_lat_d_mode => [:act_lat, :d_mode]
  port :sg_0 => [:act_lat, :sg]
  port :act_lat_delay_lclkr => [:act_lat, :delay_lclkr]
  port :act_lat_mpw1_b => [:act_lat, :mpw1_b]
  port :act_lat_mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_so
  port [:act_lat, :dout] => :act_lat_dout

  instance :ex2_ctl_lat, TriRlmregP433
  port :vdd => [:ex2_ctl_lat, :vd]
  port :gnd => [:ex2_ctl_lat, :gd]
  port :clk => [:ex2_ctl_lat, :clk]
  port :rst => [:ex2_ctl_lat, :rst]
  port :f_dcd_ex1_act => [:ex2_ctl_lat, :act]
  port :force_t => [:ex2_ctl_lat, :force_t]
  port :thold_0_b => [:ex2_ctl_lat, :thold_b]
  port :ex2_ctl_lat_d_mode => [:ex2_ctl_lat, :d_mode]
  port :sg_0 => [:ex2_ctl_lat, :sg]
  port :ex2_ctl_lat_delay_lclkr => [:ex2_ctl_lat, :delay_lclkr]
  port :ex2_ctl_lat_mpw1_b => [:ex2_ctl_lat, :mpw1_b]
  port :ex2_ctl_lat_mpw2_b => [:ex2_ctl_lat, :mpw2_b]
  port :ex2_ctl_si => [:ex2_ctl_lat, :scin]
  port :ex2_ctl_lat_din => [:ex2_ctl_lat, :din]
  port [:ex2_ctl_lat, :scout] => :ex2_ctl_so
  port [:ex2_ctl_lat, :dout] => :ex2_ctl_lat_dout

  instance :ex3_ctl_lat, TriRlmregP434
  port :vdd => [:ex3_ctl_lat, :vd]
  port :gnd => [:ex3_ctl_lat, :gd]
  port :clk => [:ex3_ctl_lat, :clk]
  port :rst => [:ex3_ctl_lat, :rst]
  port :ex2_act => [:ex3_ctl_lat, :act]
  port :force_t => [:ex3_ctl_lat, :force_t]
  port :thold_0_b => [:ex3_ctl_lat, :thold_b]
  port :ex3_ctl_lat_d_mode => [:ex3_ctl_lat, :d_mode]
  port :sg_0 => [:ex3_ctl_lat, :sg]
  port :ex3_ctl_lat_delay_lclkr => [:ex3_ctl_lat, :delay_lclkr]
  port :ex3_ctl_lat_mpw1_b => [:ex3_ctl_lat, :mpw1_b]
  port :ex3_ctl_lat_mpw2_b => [:ex3_ctl_lat, :mpw2_b]
  port :ex3_ctl_si => [:ex3_ctl_lat, :scin]
  port :ex3_ctl_lat_din => [:ex3_ctl_lat, :din]
  port [:ex3_ctl_lat, :scout] => :ex3_ctl_so
  port [:ex3_ctl_lat, :dout] => :ex3_ctl_lat_dout

  instance :ex3_flg_lat, TriRlmregP120
  port :vdd => [:ex3_flg_lat, :vd]
  port :gnd => [:ex3_flg_lat, :gd]
  port :clk => [:ex3_flg_lat, :clk]
  port :rst => [:ex3_flg_lat, :rst]
  port :ex2_act => [:ex3_flg_lat, :act]
  port :force_t => [:ex3_flg_lat, :force_t]
  port :thold_0_b => [:ex3_flg_lat, :thold_b]
  port :ex3_flg_lat_d_mode => [:ex3_flg_lat, :d_mode]
  port :sg_0 => [:ex3_flg_lat, :sg]
  port :ex3_flg_lat_delay_lclkr => [:ex3_flg_lat, :delay_lclkr]
  port :ex3_flg_lat_mpw1_b => [:ex3_flg_lat, :mpw1_b]
  port :ex3_flg_lat_mpw2_b => [:ex3_flg_lat, :mpw2_b]
  port :ex3_flg_si => [:ex3_flg_lat, :scin]
  port :ex3_flg_lat_din => [:ex3_flg_lat, :din]
  port [:ex3_flg_lat, :scout] => :ex3_flg_so
  port [:ex3_flg_lat, :dout] => :ex3_flg_lat_dout

  instance :ex4_scr_lat, TriRlmregP16
  port :vdd => [:ex4_scr_lat, :vd]
  port :gnd => [:ex4_scr_lat, :gd]
  port :clk => [:ex4_scr_lat, :clk]
  port :rst => [:ex4_scr_lat, :rst]
  port :ex3_act => [:ex4_scr_lat, :act]
  port :force_t => [:ex4_scr_lat, :force_t]
  port :thold_0_b => [:ex4_scr_lat, :thold_b]
  port :ex4_scr_lat_d_mode => [:ex4_scr_lat, :d_mode]
  port :sg_0 => [:ex4_scr_lat, :sg]
  port :ex4_scr_lat_delay_lclkr => [:ex4_scr_lat, :delay_lclkr]
  port :ex4_scr_lat_mpw1_b => [:ex4_scr_lat, :mpw1_b]
  port :ex4_scr_lat_mpw2_b => [:ex4_scr_lat, :mpw2_b]
  port :ex4_scr_si => [:ex4_scr_lat, :scin]
  port :ex4_scr_lat_din => [:ex4_scr_lat, :din]
  port [:ex4_scr_lat, :scout] => :ex4_scr_so
  port [:ex4_scr_lat, :dout] => :ex4_scr_lat_dout

  instance :ex4_ctl_lat, TriRlmregP88
  port :vdd => [:ex4_ctl_lat, :vd]
  port :gnd => [:ex4_ctl_lat, :gd]
  port :clk => [:ex4_ctl_lat, :clk]
  port :rst => [:ex4_ctl_lat, :rst]
  port :ex3_act => [:ex4_ctl_lat, :act]
  port :force_t => [:ex4_ctl_lat, :force_t]
  port :thold_0_b => [:ex4_ctl_lat, :thold_b]
  port :ex4_ctl_lat_d_mode => [:ex4_ctl_lat, :d_mode]
  port :sg_0 => [:ex4_ctl_lat, :sg]
  port :ex4_ctl_lat_delay_lclkr => [:ex4_ctl_lat, :delay_lclkr]
  port :ex4_ctl_lat_mpw1_b => [:ex4_ctl_lat, :mpw1_b]
  port :ex4_ctl_lat_mpw2_b => [:ex4_ctl_lat, :mpw2_b]
  port :ex4_ctl_si => [:ex4_ctl_lat, :scin]
  port :ex4_ctl_lat_din => [:ex4_ctl_lat, :din]
  port [:ex4_ctl_lat, :scout] => :ex4_ctl_so
  port [:ex4_ctl_lat, :dout] => :ex4_ctl_lat_dout

  instance :ex4_flg_lat, TriRlmregP435
  port :vdd => [:ex4_flg_lat, :vd]
  port :gnd => [:ex4_flg_lat, :gd]
  port :clk => [:ex4_flg_lat, :clk]
  port :rst => [:ex4_flg_lat, :rst]
  port :ex3_act => [:ex4_flg_lat, :act]
  port :force_t => [:ex4_flg_lat, :force_t]
  port :thold_0_b => [:ex4_flg_lat, :thold_b]
  port :ex4_flg_lat_d_mode => [:ex4_flg_lat, :d_mode]
  port :sg_0 => [:ex4_flg_lat, :sg]
  port :ex4_flg_lat_delay_lclkr => [:ex4_flg_lat, :delay_lclkr]
  port :ex4_flg_lat_mpw1_b => [:ex4_flg_lat, :mpw1_b]
  port :ex4_flg_lat_mpw2_b => [:ex4_flg_lat, :mpw2_b]
  port :ex4_flg_si => [:ex4_flg_lat, :scin]
  port :ex4_flg_lat_din => [:ex4_flg_lat, :din]
  port [:ex4_flg_lat, :scout] => :ex4_flg_so
  port [:ex4_flg_lat, :dout] => :ex4_flg_lat_dout

  instance :ex5_scr_lat, TriRlmregP16
  port :vdd => [:ex5_scr_lat, :vd]
  port :gnd => [:ex5_scr_lat, :gd]
  port :clk => [:ex5_scr_lat, :clk]
  port :rst => [:ex5_scr_lat, :rst]
  port :ex4_act => [:ex5_scr_lat, :act]
  port :force_t => [:ex5_scr_lat, :force_t]
  port :thold_0_b => [:ex5_scr_lat, :thold_b]
  port :ex5_scr_lat_d_mode => [:ex5_scr_lat, :d_mode]
  port :sg_0 => [:ex5_scr_lat, :sg]
  port :ex5_scr_lat_delay_lclkr => [:ex5_scr_lat, :delay_lclkr]
  port :ex5_scr_lat_mpw1_b => [:ex5_scr_lat, :mpw1_b]
  port :ex5_scr_lat_mpw2_b => [:ex5_scr_lat, :mpw2_b]
  port :ex5_scr_si => [:ex5_scr_lat, :scin]
  port :ex5_scr_lat_din => [:ex5_scr_lat, :din]
  port [:ex5_scr_lat, :scout] => :ex5_scr_so
  port [:ex5_scr_lat, :dout] => :ex5_scr_lat_dout

  instance :ex5_ctl_lat, TriRlmregP44
  port :vdd => [:ex5_ctl_lat, :vd]
  port :gnd => [:ex5_ctl_lat, :gd]
  port :clk => [:ex5_ctl_lat, :clk]
  port :rst => [:ex5_ctl_lat, :rst]
  port :ex4_act => [:ex5_ctl_lat, :act]
  port :force_t => [:ex5_ctl_lat, :force_t]
  port :thold_0_b => [:ex5_ctl_lat, :thold_b]
  port :ex5_ctl_lat_d_mode => [:ex5_ctl_lat, :d_mode]
  port :sg_0 => [:ex5_ctl_lat, :sg]
  port :ex5_ctl_lat_delay_lclkr => [:ex5_ctl_lat, :delay_lclkr]
  port :ex5_ctl_lat_mpw1_b => [:ex5_ctl_lat, :mpw1_b]
  port :ex5_ctl_lat_mpw2_b => [:ex5_ctl_lat, :mpw2_b]
  port :ex5_ctl_si => [:ex5_ctl_lat, :scin]
  port :ex5_ctl_lat_din => [:ex5_ctl_lat, :din]
  port [:ex5_ctl_lat, :scout] => :ex5_ctl_so
  port [:ex5_ctl_lat, :dout] => :ex5_ctl_lat_dout

  instance :ex5_flg_lat, TriRlmregP46
  port :vdd => [:ex5_flg_lat, :vd]
  port :gnd => [:ex5_flg_lat, :gd]
  port :clk => [:ex5_flg_lat, :clk]
  port :rst => [:ex5_flg_lat, :rst]
  port :ex4_act => [:ex5_flg_lat, :act]
  port :force_t => [:ex5_flg_lat, :force_t]
  port :thold_0_b => [:ex5_flg_lat, :thold_b]
  port :ex5_flg_lat_d_mode => [:ex5_flg_lat, :d_mode]
  port :sg_0 => [:ex5_flg_lat, :sg]
  port :ex5_flg_lat_delay_lclkr => [:ex5_flg_lat, :delay_lclkr]
  port :ex5_flg_lat_mpw1_b => [:ex5_flg_lat, :mpw1_b]
  port :ex5_flg_lat_mpw2_b => [:ex5_flg_lat, :mpw2_b]
  port :ex5_flg_si => [:ex5_flg_lat, :scin]
  port :ex5_flg_lat_din => [:ex5_flg_lat, :din]
  port [:ex5_flg_lat, :scout] => :ex5_flg_so
  port [:ex5_flg_lat, :dout] => :ex5_flg_lat_dout

  instance :ex6_flg_lat, TriRlmregP50
  port :vdd => [:ex6_flg_lat, :vd]
  port :gnd => [:ex6_flg_lat, :gd]
  port :clk => [:ex6_flg_lat, :clk]
  port :rst => [:ex6_flg_lat, :rst]
  port :ex5_act => [:ex6_flg_lat, :act]
  port :force_t => [:ex6_flg_lat, :force_t]
  port :thold_0_b => [:ex6_flg_lat, :thold_b]
  port :ex6_flg_lat_d_mode => [:ex6_flg_lat, :d_mode]
  port :sg_0 => [:ex6_flg_lat, :sg]
  port :ex6_flg_lat_delay_lclkr => [:ex6_flg_lat, :delay_lclkr]
  port :ex6_flg_lat_mpw1_b => [:ex6_flg_lat, :mpw1_b]
  port :ex6_flg_lat_mpw2_b => [:ex6_flg_lat, :mpw2_b]
  port :ex6_flg_si => [:ex6_flg_lat, :scin]
  port :ex6_flg_lat_din => [:ex6_flg_lat, :din]
  port [:ex6_flg_lat, :scout] => :ex6_flg_so
  port [:ex6_flg_lat, :dout] => :ex6_flg_lat_dout

  behavior do
    _unused_1 = (((((ex4_byp_prod_nz_sub | ex5_sel_spec_f) | ex1_act) | ex3_op_rnd_1_1) | ex3_op_rnd_0_0) | ex4_b_sign_adj)
    _unused_2 = ((((((_unused_1 | ex4_b_valid) | ex4_gen_max) | ex4_sh_unf) | ex4_sh_ovf) | ex5_nonieee) | ex5_xe)
    _unused_3 = ((((((_unused_2 | ex5_fsel) | ex5_move) | ex5_prenorm) | ex5_div_beg) | ex5_sqrt_beg) | ex5_sub_op)
    unused <= (((_unused_3 | ex5_log2e) | ex5_pow2e) | ex6_unused)
    f_pic_add_ex2_act_b <= (~ex2_act_add)
    f_pic_lza_ex2_act_b <= (~ex2_act_lza)
    f_pic_eov_ex3_act_b <= (~ex3_act_eov)
    f_pic_scr_ex3_act_b <= (~ex3_act_scr)
    f_pic_nrm_ex4_act_b <= (~ex4_act_nrm)
    f_pic_rnd_ex4_act_b <= (~ex4_act_rnd)
    ex1_fsel <= (~f_dcd_ex1_fsel_b)
    ex1_from_integer <= (~f_dcd_ex1_from_integer_b)
    ex1_to_integer <= (~f_dcd_ex1_to_integer_b)
    ex1_math <= (~f_dcd_ex1_math_b)
    ex1_est_recip <= (~f_dcd_ex1_est_recip_b)
    ex1_est_rsqrt <= (~f_dcd_ex1_est_rsqrt_b)
    ex1_move <= (~f_dcd_ex1_move_b)
    ex1_compare <= (~f_dcd_ex1_compare_b)
    ex1_prenorm <= (((~f_dcd_ex1_prenorm_b) | f_dcd_ex1_div_beg) | f_dcd_ex1_sqrt_beg)
    ex1_frsp <= (~f_dcd_ex1_frsp_b)
    ex1_mv_to_scr <= (~f_dcd_ex1_mv_to_scr_b)
    ex1_mv_from_scr <= (~f_dcd_ex1_mv_from_scr_b)
    ex1_div_beg <= f_dcd_ex1_div_beg
    ex1_sqrt_beg <= f_dcd_ex1_sqrt_beg
    ex1_sp <= (~f_dcd_ex1_sp)
    ex1_word <= (~f_dcd_ex1_word_b)
    ex1_uns <= (~f_dcd_ex1_uns_b)
    ex1_sp_conv <= (~f_dcd_ex1_sp_conv_b)
    ex1_ordered <= (~f_dcd_ex1_ordered_b)
    ex1_sub_op <= (~f_dcd_ex1_sub_op_b)
    ex1_op_rnd_v <= (~f_dcd_ex1_op_rnd_v_b)
    ex1_inv_sign <= (~f_dcd_ex1_inv_sign_b)
    ex1_sgncpy <= (~f_dcd_ex1_sgncpy_b)
    ex1_rnd_to_int <= (~f_dcd_ex1_rnd_to_int_b)
    ex1_log2e <= (~f_dcd_ex1_log2e_b)
    ex1_pow2e <= (~f_dcd_ex1_pow2e_b)
    ex1_uc_end_nspec <= (f_dcd_ex1_uc_end & (~f_dcd_ex1_uc_special))
    ex1_uc_end_spec <= (f_dcd_ex1_uc_end & f_dcd_ex1_uc_special)
    ex1_den_ok <= ((((ex1_move | ex1_mv_to_scr) | ex1_mv_from_scr) | ex1_fsel) | f_dcd_ex1_uc_mid)
    ex1_nj_deno_x <= ((((f_dcd_ex1_nj_deno & (~f_dcd_ex1_div_beg)) & (~f_dcd_ex1_sqrt_beg)) & (~ex1_to_integer)) & (~ex1_den_ok))
    ex1_nj_deni_x <= (f_dcd_ex1_nj_deni & (~ex1_den_ok))
    ex1_thread <= f_dcd_ex1_thread
    f_pic_ex2_nj_deni <= ex2_nj_deni
    ex2_ovf_unf_dis <= (((((ex2_uc_mid | ex2_prenorm) | ex2_move) | ex2_fsel) | ex2_mv_to_scr) | ex2_mv_from_scr)
    ex2_fpscr_shadow <= ((f_cr2_ex2_fpscr_shadow_thr0 & ex2_thread[1].replicate(8)) | (f_cr2_ex2_fpscr_shadow_thr1 & ex2_thread[0].replicate(8)))
    ex2_ve <= (ex2_fpscr_shadow[7] & (~ex2_force_excp_dis))
    ex2_oe <= (ex2_fpscr_shadow[6] & (~ex2_force_excp_dis))
    ex2_ue <= (ex2_fpscr_shadow[5] & (~ex2_force_excp_dis))
    ex2_ze <= (ex2_fpscr_shadow[4] & (~ex2_force_excp_dis))
    ex2_xe <= (ex2_fpscr_shadow[3] & (~ex2_force_excp_dis))
    ex2_nonieee <= ex2_fpscr_shadow[2]
    ex2_rnd_fpscr <= ex2_fpscr_shadow[1..0]
    ex2_rnd0 <= ((ex2_fpscr_shadow[1] & (~ex2_op_rnd_v)) | (ex2_op_rnd_1_1 & ex2_op_rnd_v))
    ex2_rnd1 <= ((ex2_fpscr_shadow[0] & (~ex2_op_rnd_v)) | (ex2_op_rnd_0_0 & ex2_op_rnd_v))
    ex2_rnd_dis <= lit(0, width: 1)
    f_pic_ex2_rnd_to_int <= ex2_rnd_to_int
    _ex2_flush_dis_sp_4 = ((((((ex2_uc_mid | ex2_fsel) | ex2_log2e) | ex2_pow2e) | ex2_prenorm) | ex2_move) | ex2_to_integer)
    ex2_flush_dis_sp <= (_ex2_flush_dis_sp_4 | ex2_frsp)
    ex2_flush_dis_dp <= ((((ex2_flush_dis_sp | ex2_from_integer) | ex2_ftdiv) | ex2_ftsqrt) | ex2_mv_to_scr)
    f_pic_ex2_flush_en_sp <= (~ex2_flush_dis_sp)
    f_pic_ex2_flush_en_dp <= (~ex2_flush_dis_dp)
    f_pic_ex2_log2e <= ex2_log2e
    f_pic_ex2_pow2e <= ex2_pow2e
    f_pic_ex2_from_integer <= ex2_from_integer
    f_pic_ex2_fsel <= ex2_fsel
    f_pic_ex2_sh_ovf_do <= ((((ex2_fsel | ex2_move) | ex2_prenorm) | ex2_mv_to_scr) | ex2_mv_from_scr)
    f_pic_ex2_sh_ovf_ig_b <= (~(ex2_from_integer | (~ex2_b_valid)))
    f_pic_ex2_sh_unf_do <= (((~ex2_b_valid) | ex2_est_recip) | ex2_est_rsqrt)
    f_pic_ex2_sh_unf_ig_b <= (~ex2_from_integer)
    ex2_a_sign <= f_byp_pic_ex2_a_sign
    ex2_c_sign <= f_byp_pic_ex2_c_sign
    ex2_b_sign <= f_byp_pic_ex2_b_sign
    ex2_b_sign_adj_x <= (ex2_b_sign ^ ex2_sub_op)
    ex2_p_sign <= (ex2_a_sign ^ ex2_c_sign)
    ex2_b_sign_adj <= ((ex2_b_sign_adj_x & ex2_b_valid) | (ex2_p_sign & (~ex2_b_valid)))
    ex2_div_sign <= ((ex2_a_sign ^ ex2_b_sign) & ex2_div_beg)
    f_pic_ex2_effsub_raw <= ((ex2_math | ex2_compare) & (ex2_b_sign_adj ^ ex2_p_sign))
    _ex2_b_sign_alt_5 = ((((ex2_a_sign & ex2_move) & ex2_sgncpy) & ex2_b_valid) | ((((ex2_b_sign & ex2_move) & ex2_sign_ctl_1_1) & ex2_b_valid) & (~ex2_sgncpy)))
    _ex2_b_sign_alt_6 = (_ex2_b_sign_alt_5 | (((((~ex2_b_sign) & ex2_move) & ex2_sign_ctl_0_0) & ex2_b_valid) & (~ex2_sgncpy)))
    _ex2_b_sign_alt_7 = ((_ex2_b_sign_alt_6 | (((f_alg_ex2_sign_frmw & ex2_from_integer) & (~ex2_uns)) & ex2_word)) | (((ex2_b_sign & ex2_from_integer) & (~ex2_uns)) & (~ex2_word)))
    _ex2_b_sign_alt_8 = ((((ex2_b_sign & (~ex2_move)) & (~(ex2_math | ex2_compare))) & ex2_b_valid) & (~ex2_from_integer))
    ex2_b_sign_alt <= ((_ex2_b_sign_alt_7 | (ex2_b_sign_adj & (ex2_math | ex2_compare))) | _ex2_b_sign_alt_8)
    _ex2_lzo_dis_9 = ((((((ex2_uc_mid | ex2_prenorm) | ex2_fsel) | ex2_move) | ex2_from_integer) | ex2_est_recip) | ex2_est_rsqrt)
    ex2_lzo_dis <= (_ex2_lzo_dis_9 | (ex2_to_integer & (~ex2_rnd_to_int)))
    ex2_a_nan <= (((f_fmt_ex2_a_expo_max & (~f_fmt_ex2_a_frac_zero)) & (~ex2_uc_end_nspec)) & (~ex2_uc_mid))
    ex2_c_nan <= (((f_fmt_ex2_c_expo_max & (~f_fmt_ex2_c_frac_zero)) & (~ex2_uc_end_nspec)) & (~ex2_uc_mid))
    ex2_b_nan <= (((f_fmt_ex2_b_expo_max & (~f_fmt_ex2_b_frac_zero)) & (~ex2_uc_end_nspec)) & (~ex2_uc_mid))
    ex2_a_inf <= (((f_fmt_ex2_a_expo_max & f_fmt_ex2_a_frac_zero) & (~ex2_uc_end_nspec)) & (~ex2_uc_mid))
    ex2_c_inf <= (((f_fmt_ex2_c_expo_max & f_fmt_ex2_c_frac_zero) & (~ex2_uc_end_nspec)) & (~ex2_uc_mid))
    ex2_b_inf <= (((f_fmt_ex2_b_expo_max & f_fmt_ex2_b_frac_zero) & (~ex2_uc_end_nspec)) & (~ex2_uc_mid))
    ex2_bf_10000 <= ((f_fmt_ex2_b_imp & f_fmt_ex2_b_frac_zero) | ((f_fmt_ex2_b_imp & f_fmt_ex2_b_frac_z32) & ex2_word))
    f_pic_ex2_frsp_ue1 <= (ex2_frsp & ex2_ue)
    ex2_sp <= (~ex2_sp_b)
    f_pic_ex2_ftdiv <= ex2_ftdiv
    ex3_to_int_uns_neg <= (((ex3_to_integer & (~ex3_rnd_to_int)) & ex3_uns) & ex3_b_sign_alt)
    ex3_wd_ov_x <= f_eie_ex3_wd_ov
    ex3_dw_ov_x <= f_eie_ex3_dw_ov
    f_pic_ex3_frsp_ue1 <= (ex3_frsp & ex3_ue)
    f_pic_ex3_b_valid <= ex3_b_valid
    f_pic_ex3_ue1 <= (ex3_ue | ex3_ovf_unf_dis)
    ex2_sp_invalid <= ((((f_fmt_ex2_sp_invalid & ex2_sp) & (~ex2_from_integer)) & (~ex2_uc_mid)) & (~ex2_uc_end_nspec))
    f_pic_ex3_sp_b <= (~ex3_sp)
    f_pic_ex3_to_integer <= (ex3_to_integer & (~ex3_rnd_to_int))
    f_pic_ex3_prenorm <= ex3_prenorm
    _f_pic_ex3_force_sel_bexp_10 = (((((ex3_from_integer | ex3_move) | ex3_mv_to_scr) | ex3_mv_from_scr) | ex3_prenorm) | ex3_est_recip)
    f_pic_ex3_force_sel_bexp <= (_f_pic_ex3_force_sel_bexp_10 | ex3_est_rsqrt)
    f_pic_ex3_est_recip <= ex3_est_recip
    f_pic_ex3_est_rsqrt <= ex3_est_rsqrt
    f_pic_ex3_sp_lzo <= (ex3_frsp | (ex3_math & ex3_sp))
    f_pic_ex3_lzo_dis_prod <= (((ex3_math & ex3_ue) | (ex3_frsp & ex3_ue)) | ex3_lzo_dis)
    f_pic_ex3_math_bzer_b <= (~(ex3_math & ex3_b_zero))
    ex3_rnd_nr <= (((~ex3_rnd_dis) & (~ex3_rnd0)) & (~ex3_rnd1))
    ex3_rnd_inf_ok <= (((~ex3_rnd_dis) & ex3_rnd0) & (~(ex3_rnd1 ^ ex3_b_sign_alt)))
    f_pic_ex3_rnd_nr <= ex3_rnd_nr
    f_pic_ex3_rnd_inf_ok <= ex3_rnd_inf_ok
    ex3_a_snan <= (ex3_a_nan & (~ex3_a_frac_msb))
    ex3_b_snan <= (ex3_b_nan & (~ex3_b_frac_msb))
    ex3_c_snan <= (ex3_c_nan & (~ex3_c_frac_msb))
    ex3_a_qnan <= (ex3_a_nan & ex3_a_frac_msb)
    ex3_b_qnan <= (ex3_b_nan & ex3_b_frac_msb)
    _ex3_nan_op_grp1_11 = ((((((ex3_math | ex3_est_recip) | ex3_est_rsqrt) | ex3_frsp) | ex3_compare) | ex3_rnd_to_int) | ex3_div_beg)
    ex3_nan_op_grp1 <= (_ex3_nan_op_grp1_11 | ex3_sqrt_beg)
    ex3_nan_op_grp2 <= ((ex3_nan_op_grp1 | ex3_to_integer) | ex3_div_beg)
    ex3_compo <= (ex3_compare & ex3_ordered)
    ex3_pass_en <= ((ex3_a_nan | ex3_c_nan) | ex3_b_nan)
    ex3_pass_nan <= (ex3_nan_op_grp1 & ex3_pass_en)
    _ex3_vxsnan_12 = (((ex3_a_snan & ex3_nan_op_grp1) | (ex3_c_snan & ex3_nan_op_grp1)) | (ex3_b_snan & ex3_nan_op_grp2))
    ex3_vxsnan <= (_ex3_vxsnan_12 | f_dcd_ex3_uc_vxsnan)
    _ex3_vxvc_13 = ((((ex3_compo & ex3_a_qnan) & (~ex3_b_snan)) | ((ex3_compo & ex3_b_qnan) & (~ex3_a_snan))) | ((ex3_compo & ex3_a_snan) & (~ex3_ve)))
    ex3_vxvc <= (_ex3_vxvc_13 | ((ex3_compo & ex3_b_snan) & (~ex3_ve)))
    ex3_vxcvi <= (((ex3_to_integer & ex3_b_nan) & (~ex3_rnd_to_int)) & (~ex3_sp_invalid))
    ex3_vxzdz <= (f_dcd_ex3_uc_vxzdz | (((ex3_a_zero & ex3_b_zero) & ex3_div_beg) & (~ex3_sp_invalid)))
    ex3_vxidi <= (f_dcd_ex3_uc_vxidi | (((ex3_a_inf & ex3_b_inf) & ex3_div_beg) & (~ex3_sp_invalid)))
    ex3_p_inf <= (ex3_a_inf | ex3_c_inf)
    ex3_p_zero <= (ex3_a_zero | ex3_c_zero)
    ex3_vximz <= (((ex3_math & ex3_p_inf) & ex3_p_zero) & (~ex3_sp_invalid))
    ex3_vxisi <= (((((ex3_math & ex3_b_inf) & ex3_p_inf) & (~ex3_p_zero)) & (~f_alg_ex3_effsub_eac_b)) & (~ex3_sp_invalid))
    _ex3_vxsqrt_14 = (((((ex3_est_rsqrt | ex3_sqrt_beg) & ex3_b_sign_alt) & (~ex3_b_zero)) & (~ex3_b_nan)) & (~ex3_sp_invalid))
    ex3_vxsqrt <= (f_dcd_ex3_uc_vxsqrt | _ex3_vxsqrt_14)
    ex3_gen_nan_dv <= (((ex3_a_zero & ex3_b_zero) & ex3_div_beg) | ((ex3_vxidi | ex3_sp_invalid) & ex3_div_beg))
    ex3_gen_nan_sq <= ((ex3_vxsqrt | ex3_sp_invalid) & ex3_sqrt_beg)
    _ex3_gen_nan_15 = (((((ex3_b_nan & ex3_to_integer) & (~ex3_rnd_to_int)) | ex3_gen_nan_log) | ex3_gen_nan_pow) | ex3_vxisi)
    _ex3_gen_nan_16 = ((((_ex3_gen_nan_15 | ex3_vximz) | ((ex3_a_zero & ex3_b_zero) & ex3_div_beg)) | ex3_vxsqrt) | ex3_vxidi)
    ex3_gen_nan <= (_ex3_gen_nan_16 | ((ex3_sp_invalid & (~ex3_pow2e)) & (~ex3_log2e)))
    ex3_log_ofzero <= ((ex3_log2e & ex3_b_zero) | (ex3_log2e & ex3_bexpu_le126))
    ex3_gen_one <= ((ex3_pow2e & ex3_b_zero) | (ex3_pow2e & ex3_bexpu_le126))
    ex3_gen_nan_log <= ((((ex3_log2e & ex3_b_sign_alt) & (~ex3_b_zero)) & (~ex3_bexpu_le126)) | (ex3_log2e & ex3_b_nan))
    ex3_gen_inf_log <= ((ex3_log_ofzero | ((ex3_log2e & (~ex3_b_sign_alt)) & ex3_b_inf)) | ((ex3_log2e & (~ex3_b_sign_alt)) & ex3_inf_and_beyond_sp))
    ex3_gen_inf_pow <= (((ex3_pow2e & (~ex3_b_sign_alt)) & ex3_b_inf) | ((ex3_pow2e & (~ex3_b_sign_alt)) & ex3_ge128))
    ex3_gen_zero_pow <= (((ex3_pow2e & ex3_b_sign_alt) & ex3_b_inf) | ((ex3_pow2e & ex3_b_sign_alt) & ex3_gt126))
    ex3_gen_nan_pow <= (ex3_pow2e & ex3_b_nan)
    _ex3_zx_17 = (((((ex3_b_zero & (~ex3_a_zero)) & (~ex3_a_inf)) & (~ex3_a_nan)) & (~ex3_sp_invalid)) & ((ex3_est_recip | ex3_est_rsqrt) | ex3_div_beg))
    ex3_zx <= (f_dcd_ex3_uc_zx | _ex3_zx_17)
    ex3_gen_inf_sq <= ((ex3_sqrt_beg & ex3_b_inf) & (~ex3_b_sign_alt))
    ex3_gen_inf_dv <= ((((ex3_div_beg & ex3_a_inf) & (~ex3_b_inf)) & (~ex3_b_nan)) | (((ex3_div_beg & ex3_zx) & (~ex3_a_inf)) & (~ex3_a_nan)))
    _ex3_gen_inf_18 = ((((ex3_gen_inf_log | ex3_gen_inf_pow) | (ex3_to_integer & ex3_b_inf)) | ex3_zx) | (ex3_frsp & ex3_b_inf))
    ex3_gen_inf <= (((_ex3_gen_inf_18 | (ex3_math & ex3_any_inf)) | ex3_gen_inf_sq) | ex3_gen_inf_dv)
    ex3_inf_sign <= ((ex3_p_inf & ex3_p_sign) | (((~ex3_p_inf) & ex3_b_inf) & ex3_b_sign_adj))
    ex3_any_inf <= ((ex3_a_inf | ex3_c_inf) | ex3_b_inf)
    ex3_gen_max <= ((ex3_to_integer & ex3_b_inf) & (~ex3_rnd_to_int))
    ex3_gen_zer_sq <= (ex3_sqrt_beg & ex3_b_zero)
    ex3_gen_zer_dv <= (((ex3_div_beg & ex3_b_inf) & (~ex3_a_nan)) & (~ex3_a_inf))
    _ex3_gen_zero_19 = ((ex3_gen_zero_pow | ((ex3_math & (ex3_a_zero | ex3_c_zero)) & ex3_b_zero)) | (ex3_to_integer & ex3_b_zero))
    _ex3_gen_zero_20 = ((_ex3_gen_zero_19 | ((ex3_from_integer & (~ex3_b_sign_alt)) & ex3_b_zero)) | (ex3_frsp & ex3_b_zero))
    _ex3_gen_zero_21 = ((_ex3_gen_zero_20 | ((ex3_prenorm & (~ex3_div_beg)) & ex3_b_zero)) | (ex3_est_recip & ex3_b_inf))
    ex3_gen_zero <= (((_ex3_gen_zero_21 | ((ex3_est_rsqrt & (~ex3_b_sign_alt)) & ex3_b_inf)) | ex3_gen_zer_sq) | ex3_gen_zer_dv)
    ex3_neg_sqrt_nz <= ((ex3_est_rsqrt & ex3_b_sign_alt) & (~ex3_b_zero))
    ex3_toint_genz <= (ex3_to_integer & ex3_b_zero)
    ex3_toint_nan_sign <= (((ex3_to_integer & (~ex3_rnd_to_int)) & (ex3_pass_nan | ex3_gen_nan)) & (~ex3_uns))
    ex3_pass_x <= (ex3_pass_nan | ex3_fsel)
    ex3_rnd_ni <= (ex3_rnd0 & ex3_rnd1)
    ex3_exact_zero_sign <= ((ex3_effsub_eac & (ex3_rnd_ni ^ ex3_inv_sign)) | ((~ex3_effsub_eac) & ex3_p_sign))
    ex3_prenorm_special <= (((((ex3_gen_zer_dv | ex3_gen_inf_dv) | ex3_gen_nan_dv) | ex3_gen_zer_sq) | ex3_gen_inf_sq) | ex3_gen_nan_sq)
    _ex3_prenorm_sign_22 = (((ex3_div_sign & ex3_gen_zer_dv) | (ex3_div_sign & ex3_gen_inf_dv)) | (ex3_b_sign_alt & ex3_gen_zer_sq))
    ex3_prenorm_sign <= (_ex3_prenorm_sign_22 | (ex3_b_sign_alt & (~ex3_prenorm_special)))
    _ex3_spec_sign_23 = ((ex3_pass_x & f_fmt_ex3_pass_sign) | ((((~ex3_pass_x) & ex3_prenorm) & ex3_prenorm_sign) & (~ex3_gen_nan)))
    _ex3_spec_sign_24 = ((((((~ex3_pass_x) & ex3_math) & (ex3_a_zero | ex3_c_zero)) & ex3_b_zero) & ex3_exact_zero_sign) & (~ex3_inf_sign))
    _ex3_spec_sign_25 = ((_ex3_spec_sign_23 | (_ex3_spec_sign_24 & (~ex3_gen_nan))) | (((~ex3_pass_x) & ex3_log_ofzero) & (~ex3_gen_nan)))
    _ex3_spec_sign_26 = ((((((~ex3_pass_x) & (~ex3_math)) & ex3_b_sign_alt) & (~ex3_neg_sqrt_nz)) & (~ex3_prenorm)) & (~ex3_log2e))
    _ex3_spec_sign_27 = (_ex3_spec_sign_25 | (((_ex3_spec_sign_26 & (~ex3_pow2e)) & (~ex3_toint_genz)) & (~ex3_gen_nan)))
    _ex3_spec_sign_28 = ((_ex3_spec_sign_27 | ((((~ex3_pass_x) & ex3_math) & ex3_inf_sign) & (~ex3_gen_nan))) | ex3_toint_nan_sign)
    ex3_spec_sign <= (_ex3_spec_sign_28 | ((ex3_b_sign_alt & ex3_rnd_to_int) & (~ex3_gen_nan)))
    ex3_quiet <= ((ex3_pass_nan & (~f_fmt_ex3_pass_msb)) & ((((ex3_math | ex3_frsp) | ex3_rnd_to_int) | ex3_est_recip) | ex3_est_rsqrt))
    ex3_cmp_zero <= (ex3_a_zero & ex3_b_zero)
    ex3_is_nan <= (ex3_compare & ex3_pass_nan)
    _ex3_is_eq_29 = ((((ex3_compare & (~ex3_pass_nan)) & ex3_cmp_zero) | ((ex3_ftsqrt | ex3_ftdiv) & ex3_b_zero)) | ((ex3_ftsqrt | ex3_ftdiv) & ex3_b_inf))
    _ex3_is_eq_30 = (((_ex3_is_eq_29 | ((ex3_ftsqrt | ex3_ftdiv) & ex3_b_nan)) | (ex3_ftdiv & ex3_a_inf)) | (ex3_ftdiv & ex3_a_nan))
    _ex3_is_eq_31 = (((_ex3_is_eq_30 | (ex3_ftsqrt & ex3_b_sign_alt)) | (ex3_ftsqrt & (~f_fmt_ex3_be_ge_54))) | ((ex3_ftdiv & (~f_fmt_ex3_ae_ge_54)) & (~ex3_a_zero)))
    ex3_is_eq <= (((_ex3_is_eq_31 | (ex3_ftdiv & (~f_fmt_ex3_be_ge_2))) | (ex3_ftdiv & f_fmt_ex3_be_ge_2044)) | ((ex3_ftdiv & f_fmt_ex3_tdiv_rng_chk) & (~ex3_a_zero)))
    _ex3_is_gt_32 = (((((ex3_compare & (~ex3_pass_nan)) & (~ex3_cmp_zero)) & (~ex3_a_sign)) & (~ex3_b_sign_alt)) | ((ex3_ftsqrt | ex3_ftdiv) & (~ex3_b_imp)))
    _ex3_is_gt_33 = ((_ex3_is_gt_32 | ((ex3_ftsqrt | ex3_ftdiv) & f_fmt_ex3_be_den)) | ((ex3_ftsqrt | ex3_ftdiv) & ex3_b_zero))
    ex3_is_gt <= ((_ex3_is_gt_33 | ((ex3_ftsqrt | ex3_ftdiv) & ex3_b_inf)) | (ex3_ftdiv & ex3_a_inf))
    _ex3_is_lt_34 = (((((ex3_compare & (~ex3_pass_nan)) & (~ex3_cmp_zero)) & ex3_a_sign) & ex3_b_sign_alt) | (ex3_ftdiv & ex3_accuracy))
    ex3_is_lt <= (_ex3_is_lt_34 | (ex3_ftsqrt & ex3_accuracy))
    ex3_cmp_sgnneg <= ((((ex3_compare & (~ex3_pass_nan)) & (~ex3_cmp_zero)) & ex3_a_sign) & (~ex3_b_sign_alt))
    ex3_cmp_sgnpos <= ((((ex3_compare & (~ex3_pass_nan)) & (~ex3_cmp_zero)) & (~ex3_a_sign)) & ex3_b_sign_alt)
    ex3_sp_notrunc <= (ex3_sp & (~((ex3_div_beg & (ex3_a_nan | ex3_b_nan)) | (ex3_sqrt_beg & ex3_b_nan))))
    ex3_sp_o_frsp <= (ex3_sp_notrunc | ex3_frsp)
    ex4_nj_deno_x <= (ex4_nj_deno & (~ex4_ue))
    ex4_byp_prod_nz <= ((((ex4_math & (~ex4_b_zero)) & (~ex4_prod_zero)) & (ex4_a_valid | ex4_c_valid)) & ex4_sel_byp)
    _ex4_byp_prod_nz_sub_35 = ((((ex4_math & ex4_effsub_eac) & (~ex4_b_zero)) & (~ex4_prod_zero)) & (ex4_a_valid | ex4_c_valid))
    ex4_byp_prod_nz_sub <= (_ex4_byp_prod_nz_sub_35 & ex4_sel_byp)
    ex3_uc_g_ig <= ((f_mad_ex3_uc_a_expo_den & (~ex3_ue)) | ((f_mad_ex3_uc_a_expo_den_sp & (~ex3_ue)) & ex3_sp))
    ex3_effsub_eac <= (~f_alg_ex3_effsub_eac_b)
    f_mad_ex4_uc_round_mode <= ex4_rnd_fpscr
    f_mad_ex4_uc_res_sign <= ex4_div_sign
    f_mad_ex4_uc_zx <= (ex4_zx & (~ex4_pass_nan))
    f_mad_ex4_uc_special <= (((ex4_pass_nan | ex4_gen_nan) | ex4_gen_zero) | ex4_gen_inf)
    f_mad_ex4_uc_vxidi <= ex4_vxidi
    f_mad_ex4_uc_vxzdz <= ex4_vxzdz
    f_mad_ex4_uc_vxsqrt <= ex4_vxsqrt
    f_mad_ex4_uc_vxsnan <= ex4_vxsnan
    f_pic_ex4_cmp_sgnneg <= ex4_cmp_sgnneg
    f_pic_ex4_cmp_sgnpos <= ex4_cmp_sgnpos
    f_pic_ex4_is_eq <= ex4_is_eq
    f_pic_ex4_is_gt <= ex4_is_gt
    f_pic_ex4_is_lt <= ex4_is_lt
    f_pic_ex4_is_nan <= ex4_is_nan
    f_pic_ex4_sel_est <= (ex4_est_recip | ex4_est_rsqrt)
    f_pic_ex4_sp_b <= (~ex4_sp)
    ex4_gen_rnd2int <= (ex4_rnd_to_int & ex4_lt_bias)
    ex4_gen_one_rnd2int <= (ex4_gen_rnd2int & ex4_rnd2int_up)
    ex4_gen_zer_rnd2int <= (ex4_gen_rnd2int & (~ex4_rnd2int_up))
    _ex4_rnd2int_up_36 = (((((~ex4_rnd0) & (~ex4_rnd1)) & ex4_eq_bias_m1) & (~ex4_b_zero)) | (((ex4_rnd0 & (~ex4_rnd1)) & (~ex4_b_sign_alt)) & (~ex4_b_zero)))
    ex4_rnd2int_up <= (_ex4_rnd2int_up_36 | (((ex4_rnd0 & ex4_rnd1) & ex4_b_sign_alt) & (~ex4_b_zero)))
    ex4_gen_nan_mutex <= (ex4_gen_nan & (~ex4_pass_nan))
    ex4_gen_inf_mutex <= ((ex4_gen_inf & (~ex4_pass_nan)) & (~ex4_gen_nan))
    ex4_gen_max_mutex <= (((ex4_gen_inf & (~ex4_pass_nan)) & (~ex4_gen_nan)) & (~ex4_gen_inf))
    ex4_gen_zer_mutex <= ((((ex4_gen_zero | ex4_gen_zer_rnd2int) & (~ex4_pass_nan)) & (~ex4_gen_nan)) & (~ex4_gen_one_rnd2int))
    ex4_gen_one_mutex <= (((ex4_gen_one | ex4_gen_one_rnd2int) & (~ex4_pass_nan)) & (~ex4_gen_nan))
    ex4_word_to <= (ex4_word & ex4_to_integer)
    ex4_to_int_wd <= ((ex4_to_integer & ex4_word) & (~ex4_rnd_to_int))
    ex4_to_int_dw <= ((ex4_to_integer & (~ex4_word)) & (~ex4_rnd_to_int))
    _ex4_to_int_ov_37 = (((ex4_to_int_wd & ex4_wd_ov) | (ex4_to_int_dw & ex4_dw_ov)) | (((ex4_to_int_wd & ex4_wd_ov_if) & (~ex4_b_sign_alt)) & (~ex4_uns)))
    _ex4_to_int_ov_38 = ((((ex4_to_int_wd & ex4_wd_ov_if) & ex4_b_sign_alt) & (~(ex4_bf_10000 & (~f_alg_ex4_int_fr)))) & (~ex4_uns))
    _ex4_to_int_ov_39 = ((_ex4_to_int_ov_37 | (((ex4_to_int_dw & ex4_dw_ov_if) & (~ex4_b_sign_alt)) & (~ex4_uns))) | _ex4_to_int_ov_38)
    _ex4_to_int_ov_40 = ((((ex4_to_int_dw & ex4_dw_ov_if) & ex4_b_sign_alt) & (~(ex4_bf_10000 & (~f_alg_ex4_int_fr)))) & (~ex4_uns))
    ex4_to_int_ov <= (_ex4_to_int_ov_39 | _ex4_to_int_ov_40)
    ex4_to_int_ov_if <= (ex4_to_integer & (~ex4_b_sign_alt))
    ex4_spec_sel_e <= (((((ex4_gen_rnd2int | ex4_pass_nan) | ex4_gen_nan) | ex4_gen_inf) | ex4_gen_zero) | ex4_mv_from_scr)
    _ex4_spec_sel_f_41 = (((ex4_gen_rnd2int & (~ex4_pass_nan)) | (ex4_gen_nan & (~ex4_pass_nan))) | (ex4_gen_inf & (~ex4_pass_nan)))
    ex4_spec_sel_f <= (_ex4_spec_sel_f_41 | (ex4_gen_zero & (~ex4_pass_nan)))
    ex4_ov_en <= (((ex4_math | ex4_frsp) | ex4_est_recip) & (~ex4_ovf_unf_dis))
    ex4_uf_en <= ex4_ov_en
    ex4_oe_x <= (ex4_oe & ex4_ov_en)
    ex4_ue_x <= (ex4_ue & ex4_uf_en)
    ex4_ovf_en_oe0 <= (ex4_ov_en & (~ex4_oe))
    ex4_ovf_en_oe1 <= (ex4_ov_en & ex4_oe)
    ex4_unf_en_oe0 <= (ex4_uf_en & (~ex4_ue))
    ex4_unf_en_oe1 <= (ex4_uf_en & ex4_ue)
    _ex4_spec_sign_sel_42 = (((((ex4_spec_sel_e | ex4_prenorm) | ex4_fsel) | ex4_mv_from_scr) | ex4_rnd_to_int) | ex4_log2e)
    ex4_spec_sign_sel <= (((_ex4_spec_sign_sel_42 | ex4_pow2e) | ex4_uc_ft_pos) | ex4_uc_ft_neg)
    ex4_p_sign_may <= (ex4_math & ex4_effsub_eac)
    ex4_spec_sign_x <= ((ex4_spec_sign & (~ex4_uc_ft_pos)) | ex4_uc_ft_neg)
    _ex4_sign_pco_43 = ((ex4_spec_sign_sel & ex4_spec_sign_x) | (((~ex4_spec_sign_sel) & ex4_b_sign_alt) & (~ex4_p_sign_may)))
    _ex4_sign_pco_44 = (_ex4_sign_pco_43 | ((((~ex4_spec_sign_sel) & ex4_p_sign) & ex4_p_sign_may) & (~(ex4_prod_zero & ex4_math))))
    ex4_sign_pco <= (_ex4_sign_pco_44 | ((((~ex4_spec_sign_sel) & ex4_b_sign_alt) & ex4_p_sign_may) & (ex4_prod_zero & ex4_math)))
    _ex4_sign_nco_45 = ((ex4_spec_sign_sel & ex4_spec_sign_x) | (((~ex4_spec_sign_sel) & ex4_b_sign_alt) & (~(ex4_b_zero & ex4_math))))
    ex4_sign_nco <= (_ex4_sign_nco_45 | (((~ex4_spec_sign_sel) & ex4_p_sign) & (ex4_b_zero & ex4_math)))
    ex4_sp_x <= (ex4_sp | ex4_sp_conv)
    f_pic_ex5_byp_prod_nz <= ex5_byp_prod_nz
    _ex5_to_int_ov_all_x_46 = (ex5_to_int_ov | (((f_add_ex5_to_int_ovf_wd[1] & ex5_to_int_wd) & ex5_uns) & (~ex5_to_int_uns_neg)))
    _ex5_to_int_ov_all_x_47 = (_ex5_to_int_ov_all_x_46 | (((f_add_ex5_to_int_ovf_dw[1] & ex5_to_int_dw) & ex5_uns) & (~ex5_to_int_uns_neg)))
    _ex5_to_int_ov_all_x_48 = (_ex5_to_int_ov_all_x_47 | (((f_add_ex5_to_int_ovf_wd[0] & ex5_to_int_wd) & (~ex5_uns)) & ex5_to_int_ov_if))
    ex5_to_int_ov_all_x <= (_ex5_to_int_ov_all_x_48 | (((f_add_ex5_to_int_ovf_dw[0] & ex5_to_int_dw) & (~ex5_uns)) & ex5_to_int_ov_if))
    ex5_to_int_ov_all <= (ex5_to_int_uns_neg | ex5_to_int_ov_all_x)
    _ex5_vxcvi_ov_49 = ((ex5_vxcvi | ex5_to_int_ov_all_x) | ((ex5_to_int_uns_neg & (~f_add_ex5_to_int_ovf_dw[1])) & ex5_to_int_dw))
    ex5_vxcvi_ov <= (_ex5_vxcvi_ov_49 | ((ex5_to_int_uns_neg & (~f_add_ex5_to_int_ovf_dw[1])) & ex5_to_int_wd))
    ex5_fr_spec <= (((ex5_int_fr & ex5_to_integer) & (~ex5_rnd_to_int)) & (~ex5_vxcvi_ov))
    ex5_fi_spec <= (((ex5_int_fi & ex5_to_integer) & (~ex5_rnd_to_int)) & (~ex5_vxcvi_ov))
    ex5_sel_est <= ((ex5_est_recip | ex5_est_rsqrt) & (~ex5_pass_nan))
    f_pic_ex5_quiet_b <= (~ex5_quiet)
    f_pic_ex5_sp_b <= (~ex5_sp)
    f_pic_ex5_sel_est_b <= (~ex5_sel_est)
    f_pic_ex5_to_int_ov_all <= ex5_to_int_ov_all
    f_pic_ex5_to_integer_b <= (~(ex5_to_integer & (~ex5_rnd_to_int)))
    f_pic_ex5_word_b <= (~ex5_word)
    f_pic_ex5_uns_b <= (~ex5_uns)
    f_pic_ex5_spec_sel_k_e <= ex5_spec_sel_e
    f_pic_ex5_spec_sel_k_f <= ex5_spec_sel_f
    f_pic_ex5_sel_fpscr_b <= (~ex5_mv_from_scr)
    f_pic_ex5_spec_inf_b <= (~ex5_gen_inf)
    f_pic_ex5_oe <= ex5_oe
    f_pic_ex5_ue <= ex5_ue
    f_pic_ex5_ov_en <= (ex5_ov_en & (~ex5_spec_sel_e))
    f_pic_ex5_uf_en <= (ex5_uf_en & (~ex5_spec_sel_e))
    f_pic_ex5_ovf_en_oe0_b <= (~ex5_ovf_en_oe0)
    f_pic_ex5_unf_en_ue0_b <= (~ex5_unf_en_oe0)
    f_pic_ex5_ovf_en_oe1_b <= (~(ex5_ovf_en_oe1 & (~ex5_uc_mid)))
    f_pic_ex5_unf_en_ue1_b <= (~(ex5_unf_en_oe1 & (~ex5_uc_mid)))
    ex5_rnd_nr <= ((~ex5_rnd0) & (~ex5_rnd1))
    ex5_rnd_zr <= ((~ex5_rnd0) & ex5_rnd1)
    ex5_rnd_pi <= (ex5_rnd0 & (~ex5_rnd1))
    ex5_rnd_ni <= (ex5_rnd0 & ex5_rnd1)
    ex5_rnd_en <= (((~ex5_rnd_dis) & (~ex5_sel_spec_e)) & ((ex5_math | ex5_frsp) | ex5_from_integer))
    ex5_rnd_inf_ok <= (((ex5_rnd_en & ex5_rnd_pi) & (~ex5_round_sign)) | ((ex5_rnd_en & ex5_rnd_ni) & ex5_round_sign))
    ex5_rnd_nr_ok <= (ex5_rnd_en & ex5_rnd_nr)
    f_pic_ex5_rnd_inf_ok_b <= (~ex5_rnd_inf_ok)
    f_pic_ex5_rnd_ni_b <= (~ex5_rnd_ni)
    f_pic_ex5_rnd_nr_b <= (~ex5_rnd_nr_ok)
    ex5_uc_g_v <= (ex5_uc_gs_v & (~ex5_uc_g_ig))
    ex5_uc_s_v <= ex5_uc_gs_v
    f_pic_ex5_nj_deno <= ex5_nj_deno
    f_pic_ex6_uc_inc_lsb <= ex6_uc_inc_lsb
    f_pic_ex6_uc_guard <= ex6_uc_guard
    f_pic_ex6_uc_sticky <= ex6_uc_sticky
    f_pic_ex6_uc_g_v <= ex6_uc_g_v
    f_pic_ex6_uc_s_v <= ex6_uc_s_v
    ex5_vx <= (((((((ex5_vxsnan | ex5_vxisi) | ex5_vxidi) | ex5_vxzdz) | ex5_vximz) | ex5_vxvc) | ex5_vxsqrt) | ex5_vxcvi_ov)
    _ex5_upd_fpscr_ops_50 = (((((ex5_math & (~ex5_uc_mid)) | ex5_est_recip) | ex5_est_rsqrt) | ex5_to_integer) | ex5_from_integer)
    ex5_upd_fpscr_ops <= (((_ex5_upd_fpscr_ops_50 | ex5_frsp) | ex5_rnd_to_int) | ex5_compare)
    ex5_scr_upd_pipe <= (ex5_upd_fpscr_ops & (~ex5_ovf_unf_dis))
    ex5_scr_upd_move <= ex5_mv_to_scr
    ex5_fpr_wr_dis <= ex5_fprf_hold
    ex5_sel_spec_e <= ((((ex5_gen_one | ex5_pass_nan) | ex5_gen_nan) | ex5_gen_inf) | ex5_gen_zero)
    ex5_sel_spec_f <= (((ex5_gen_one | ex5_gen_nan) | ex5_gen_inf) | ex5_gen_zero)
    ex5_sel_spec_fr <= ((((ex5_gen_one | ex5_sel_spec_e) | ex5_est_recip) | ex5_est_rsqrt) | ex5_rnd_to_int)
    _ex5_ox_pipe_v_51 = (((((~ex5_sel_spec_e) & (~ex5_compare)) & (~ex5_to_integer)) & (~ex5_from_integer)) & (~ex5_rnd_to_int))
    ex5_ox_pipe_v <= (_ex5_ox_pipe_v_51 & (~ex5_uc_end_spec))
    ex5_fr_pipe_v <= (((((~ex5_sel_spec_fr) & (~ex5_compare)) & (~ex5_to_integer)) & (~ex5_rnd_to_int)) & (~ex5_uc_end_spec))
    ex5_fprf_pipe_v <= ((((~ex5_sel_spec_e) & (~ex5_compare)) & (~(ex5_to_integer & (~ex5_rnd_to_int)))) & (~ex5_fprf_hold))
    _ex5_fprf_hold_ops_52 = ((((ex5_to_integer | ex5_frsp) | ex5_rnd_to_int) | (ex5_math & (~ex5_uc_mid))) | (ex5_est_recip & (~ex5_uc_mid)))
    ex5_fprf_hold_ops <= (_ex5_fprf_hold_ops_52 | (ex5_est_rsqrt & (~ex5_uc_mid)))
    ex5_fprf_hold <= (((ex5_ve & ex5_vx) & ex5_fprf_hold_ops) | ((ex5_ze & ex5_zx) & ex5_fprf_hold_ops))
    ex5_gen_inf_sign <= (ex5_round_sign ^ ((ex5_inv_sign & (~ex5_pass_nan)) & (~ex5_gen_nan)))
    _ex5_fprf_spec_53 = ((ex5_fprf_spec_x & (~ex5_to_integer_ken).replicate(5)) & (~(ex5_compare | ex5_fprf_hold).replicate(5)))
    ex5_fprf_spec <= ((cat(lit(0, width: 1), f_add_ex5_fpcc_iu) & ex5_compare.replicate(5)) | _ex5_fprf_spec_53)
    ex5_may_ovf <= f_eov_ex5_may_ovf
    ex5_k_max_fp <= (((ex5_may_ovf & ex5_rnd_zr) | ((ex5_may_ovf & ex5_rnd_pi) & ex5_round_sign)) | ((ex5_may_ovf & ex5_rnd_ni) & (~ex5_round_sign)))
    ex5_gen_any <= (((ex5_gen_nan | ex5_gen_inf) | ex5_gen_zero) | ex5_gen_one)
    ex5_k_nan <= ((ex5_gen_nan | ex5_pass_nan) & (~ex5_to_integer_ken))
    ex5_k_inf <= ((ex5_gen_inf & (~ex5_to_integer_ken)) | ((((~ex5_gen_any) & (~ex5_to_integer_ken)) & ex5_may_ovf) & (~ex5_k_max_fp)))
    ex5_k_max <= ((ex5_gen_max & (~ex5_to_integer_ken)) | ((((~ex5_gen_any) & (~ex5_to_integer_ken)) & ex5_may_ovf) & ex5_k_max_fp))
    ex5_k_zer <= ((ex5_gen_zero & (~ex5_to_integer_ken)) | (((~ex5_gen_any) & (~ex5_to_integer_ken)) & (~ex5_may_ovf)))
    ex5_k_one <= ex5_gen_one
    ex5_to_integer_ken <= (ex5_to_integer & (~ex5_rnd_to_int))
    _ex5_k_int_zer_54 = (((ex5_to_integer_ken & ex5_uns) & ex5_gen_zero) | ((ex5_to_integer_ken & ex5_uns) & ex5_gen_nan))
    ex5_k_int_zer <= ((_ex5_k_int_zer_54 | ((ex5_to_integer_ken & ex5_uns) & ex5_sign_nco)) | ((ex5_to_integer_ken & (~ex5_uns)) & ex5_gen_zero))
    ex5_k_int_maxpos <= (((((ex5_to_integer_ken & ex5_uns) & (~ex5_gen_zero)) & (~ex5_gen_nan)) & (~ex5_sign_nco)) | ((((ex5_to_integer_ken & (~ex5_uns)) & (~ex5_gen_zero)) & (~ex5_gen_nan)) & (~ex5_sign_nco)))
    ex5_k_int_maxneg <= ((((ex5_to_integer_ken & (~ex5_uns)) & (~ex5_gen_zero)) & ex5_gen_nan) | (((ex5_to_integer_ken & (~ex5_uns)) & (~ex5_gen_zero)) & ex5_sign_nco))
    ex5_en_exact_zero <= ((ex5_math & ex5_effsub_eac) & (~ex5_sel_spec_e))
    ex5_invert_sign <= (((ex5_inv_sign & (~ex5_pass_nan)) & (~ex5_gen_nan)) & (~(ex5_gen_zero & ex5_effsub_eac)))
    ex5_sign_pco_x <= (((~((ex5_gen_zero & ex5_math) & ex5_effsub_eac)) & ex5_sign_pco) | (((ex5_gen_zero & ex5_math) & ex5_effsub_eac) & (ex5_rnd_ni ^ ex5_inv_sign)))
    ex5_sign_nco_x <= (((~((ex5_gen_zero & ex5_math) & ex5_effsub_eac)) & ex5_sign_nco) | (((ex5_gen_zero & ex5_math) & ex5_effsub_eac) & (ex5_rnd_ni ^ ex5_inv_sign)))
    ex5_round_sign <= ((f_add_ex5_sign_carry & ex5_sign_pco) | ((~f_add_ex5_sign_carry) & ex5_sign_nco))
    ex5_to_int_k_sign <= (((((~ex5_word) & (~ex5_k_int_zer)) & ex5_uns) & (~ex5_sign_nco)) | ((((~ex5_word) & (~ex5_k_int_zer)) & (~ex5_uns)) & ex5_sign_nco))
    ex5_to_int_ov_all_gt <= (ex5_to_int_ov_all | ex5_k_int_zer)
    ex5_sign_pco_xx <= ((ex5_sign_pco_x & (~ex5_to_int_ov_all_gt)) | (ex5_to_int_k_sign & ex5_to_int_ov_all_gt))
    ex5_sign_nco_xx <= ((ex5_sign_nco_x & (~ex5_to_int_ov_all_gt)) | (ex5_to_int_k_sign & ex5_to_int_ov_all_gt))
    ex5_round_sign_x <= ((f_add_ex5_sign_carry & ex5_sign_pco_xx) | ((~f_add_ex5_sign_carry) & ex5_sign_nco_xx))
    ex5_k_nan_x <= (ex5_k_nan & (~ex5_mv_from_scr))
    ex5_k_inf_x <= (ex5_k_inf & (~ex5_mv_from_scr))
    ex5_k_max_x <= (ex5_k_max & (~ex5_mv_from_scr))
    ex5_k_zer_x <= (ex5_k_zer | ex5_mv_from_scr)
    ex5_k_one_x <= (ex5_k_one & (~ex5_mv_from_scr))
    f_pic_ex6_frsp <= ex6_frsp
    f_pic_ex6_flag_zx_b <= (~ex6_zx)
    f_pic_ex6_flag_vxsnan_b <= (~ex6_vxsnan)
    f_pic_ex6_flag_vxisi_b <= (~ex6_vxisi)
    f_pic_ex6_flag_vxidi_b <= (~ex6_vxidi)
    f_pic_ex6_flag_vxzdz_b <= (~ex6_vxzdz)
    f_pic_ex6_flag_vximz_b <= (~ex6_vximz)
    f_pic_ex6_flag_vxvc_b <= (~ex6_vxvc)
    f_pic_ex6_flag_vxsqrt_b <= (~ex6_vxsqrt)
    f_pic_ex6_flag_vxcvi_b <= (~ex6_vxcvi)
    f_pic_ex6_scr_upd_move_b <= (~ex6_scr_upd_move)
    f_pic_ex6_scr_upd_pipe_b <= (~ex6_scr_upd_pipe)
    f_pic_ex6_fpr_wr_dis_b <= (~ex6_fpr_wr_dis)
    f_pic_ex6_compare_b <= (~ex6_compare)
    f_pic_ex6_ox_pipe_v_b <= (~ex6_ox_pipe_v)
    f_pic_ex6_fr_pipe_v_b <= (~ex6_fr_pipe_v)
    f_pic_ex6_fprf_pipe_v_b <= (~ex6_fprf_pipe_v)
    f_pic_ex6_fprf_spec_b <= (~ex6_fprf_spec)
    f_pic_ex6_k_nan <= ex6_k_nan
    f_pic_ex6_k_inf <= ex6_k_inf
    f_pic_ex6_k_max <= ex6_k_max
    f_pic_ex6_k_zer <= ex6_k_zer
    f_pic_ex6_k_one <= ex6_k_one
    f_pic_ex6_k_int_maxpos <= ex6_k_int_maxpos
    f_pic_ex6_k_int_maxneg <= ex6_k_int_maxneg
    f_pic_ex6_k_int_zer <= ex6_k_int_zer
    f_pic_ex6_en_exact_zero <= ex6_en_exact_zero
    f_pic_ex6_invert_sign <= ex6_invert_sign
    f_pic_ex6_round_sign <= ex6_round_sign
    f_pic_ex6_fi_pipe_v_b <= (~ex6_fr_pipe_v)
    f_pic_ex6_ux_pipe_v_b <= (~ex6_ox_pipe_v)
    f_pic_ex6_fprf_hold_b <= (~ex6_fprf_hold)
    f_pic_ex6_fi_spec_b <= (~ex6_fi_spec)
    f_pic_ex6_fr_spec_b <= (~ex6_fr_spec)
    ex2_ctl_si <= cat(ex2_ctl_so[43..0], f_pic_si)
    ex3_ctl_si <= cat(ex3_ctl_so[55..0], ex2_ctl_so[44])
    ex3_flg_si <= cat(ex3_flg_so[16..0], ex3_ctl_so[56])
    ex4_scr_si <= cat(ex4_scr_so[6..0], ex3_flg_so[17])
    ex4_ctl_si <= cat(ex4_ctl_so[32..0], ex4_scr_so[7])
    ex4_flg_si <= cat(ex4_flg_so[45..0], ex4_ctl_so[33])
    ex5_scr_si <= cat(ex5_scr_so[6..0], ex4_flg_so[46])
    ex5_ctl_si <= cat(ex5_ctl_so[27..0], ex5_scr_so[7])
    ex5_flg_si <= cat(ex5_flg_so[36..0], ex5_ctl_so[28])
    ex6_flg_si <= cat(ex6_flg_so[40..0], ex5_flg_so[37])
    act_si <= cat(act_so[19..0], ex6_flg_so[41])
    f_pic_so <= act_so[20]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_mpw2_b <= mpw2_b[1]
    act_lat_din <= cat(
      spare_unused_3_3, spare_unused_2_2, lit(1, width: 1), f_dcd_ex1_act, f_dcd_ex1_act,
      f_dcd_ex1_act, f_dcd_ex1_act, lit(1, width: 1), f_dcd_ex1_act, f_dcd_ex1_act, f_dcd_ex1_act,
      f_dcd_ex1_act, ex2_act, ex2_act, ex2_act, ex3_act, ex3_act, ex3_act, ex4_act, spare_unused_1_1,
      spare_unused_0_0
    )
    ex5_act <= act_lat_dout[2]
    ex4_act_rnd <= act_lat_dout[3]
    ex4_act_nrm <= act_lat_dout[4]
    ex4_act <= act_lat_dout[5]
    ex3_act_scr <= act_lat_dout[6]
    ex3_act_eov <= act_lat_dout[7]
    ex3_act <= act_lat_dout[8]
    ex2_act_lza <= act_lat_dout[9]
    ex2_act_add <= act_lat_dout[10]
    ex2_act <= act_lat_dout[11]
    f_pic_tbl_ex2_act <= act_lat_dout[12]
    ex1_act <= act_lat_dout[13]
    f_pic_cr2_ex2_act <= act_lat_dout[14]
    f_pic_alg_ex2_act <= act_lat_dout[15]
    f_pic_mul_ex2_act <= act_lat_dout[16]
    f_pic_eie_ex2_act <= act_lat_dout[17]
    f_pic_fmt_ex2_act <= act_lat_dout[18]
    ex2_ctl_lat_d_mode <= lit(1, width: 1)
    ex2_ctl_lat_delay_lclkr <= delay_lclkr[4]
    ex2_ctl_lat_mpw1_b <= mpw1_b[4]
    ex2_ctl_lat_mpw2_b <= mpw2_b[1]
    ex2_ctl_lat_din <= cat(
      ex1_fsel, ex1_from_integer, ex1_to_integer, ex1_math, ex1_est_recip, ex1_est_rsqrt, ex1_move,
      ex1_compare, ex1_prenorm, ex1_frsp, ex1_mv_to_scr, ex1_mv_from_scr, ex1_div_beg, ex1_sqrt_beg,
      ex1_sp, ex1_word, ex1_ordered, ex1_sub_op, f_dcd_ex1_uc_mid, ex1_op_rnd_v, ex1_inv_sign,
      ex1_sign_ctl_1_1, ex1_sign_ctl_0_0, f_dcd_ex1_aop_valid, f_dcd_ex1_cop_valid,
      f_dcd_ex1_bop_valid, ex1_op_rnd_1_1, ex1_op_rnd_0_0, ex1_rnd_to_int, ex1_uns, ex1_sp_conv,
      ex1_sgncpy, ex1_log2e, ex1_pow2e, f_dcd_ex1_uc_ft_pos, f_dcd_ex1_uc_ft_neg,
      f_dcd_ex1_force_excp_dis, ex1_uc_end_nspec, ex1_uc_end_spec, ex1_nj_deno_x, ex1_nj_deni_x,
      f_dcd_ex1_ftdiv, f_dcd_ex1_ftsqrt, ex1_thread
    )
    ex2_thread <= ex2_ctl_lat_dout[1..0]
    ex2_ftsqrt <= ex2_ctl_lat_dout[2]
    ex2_ftdiv <= ex2_ctl_lat_dout[3]
    ex2_nj_deni <= ex2_ctl_lat_dout[4]
    ex2_nj_deno <= ex2_ctl_lat_dout[5]
    ex2_uc_end_spec <= ex2_ctl_lat_dout[6]
    ex2_uc_end_nspec <= ex2_ctl_lat_dout[7]
    ex2_force_excp_dis <= ex2_ctl_lat_dout[8]
    ex2_uc_ft_neg <= ex2_ctl_lat_dout[9]
    ex2_uc_ft_pos <= ex2_ctl_lat_dout[10]
    ex2_pow2e <= ex2_ctl_lat_dout[11]
    ex2_log2e <= ex2_ctl_lat_dout[12]
    ex2_sgncpy <= ex2_ctl_lat_dout[13]
    ex2_sp_conv <= ex2_ctl_lat_dout[14]
    ex2_uns <= ex2_ctl_lat_dout[15]
    ex2_rnd_to_int <= ex2_ctl_lat_dout[16]
    ex2_b_valid <= ex2_ctl_lat_dout[19]
    ex2_c_valid <= ex2_ctl_lat_dout[20]
    ex2_a_valid <= ex2_ctl_lat_dout[21]
    ex2_inv_sign <= ex2_ctl_lat_dout[24]
    ex2_op_rnd_v <= ex2_ctl_lat_dout[25]
    ex2_uc_mid <= ex2_ctl_lat_dout[26]
    ex2_sub_op <= ex2_ctl_lat_dout[27]
    ex2_ordered <= ex2_ctl_lat_dout[28]
    ex2_word <= ex2_ctl_lat_dout[29]
    ex2_sp_b <= ex2_ctl_lat_dout[30]
    ex2_sqrt_beg <= ex2_ctl_lat_dout[31]
    ex2_div_beg <= ex2_ctl_lat_dout[32]
    ex2_mv_from_scr <= ex2_ctl_lat_dout[33]
    ex2_mv_to_scr <= ex2_ctl_lat_dout[34]
    ex2_frsp <= ex2_ctl_lat_dout[35]
    ex2_prenorm <= ex2_ctl_lat_dout[36]
    ex2_compare <= ex2_ctl_lat_dout[37]
    ex2_move <= ex2_ctl_lat_dout[38]
    ex2_est_rsqrt <= ex2_ctl_lat_dout[39]
    ex2_est_recip <= ex2_ctl_lat_dout[40]
    ex2_math <= ex2_ctl_lat_dout[41]
    ex2_to_integer <= ex2_ctl_lat_dout[42]
    ex2_from_integer <= ex2_ctl_lat_dout[43]
    ex2_fsel <= ex2_ctl_lat_dout[44]
    ex3_ctl_lat_d_mode <= lit(1, width: 1)
    ex3_ctl_lat_delay_lclkr <= delay_lclkr[3]
    ex3_ctl_lat_mpw1_b <= mpw1_b[3]
    ex3_ctl_lat_mpw2_b <= mpw2_b[1]
    ex3_ctl_lat_din <= cat(
      ex2_fsel, ex2_from_integer, ex2_to_integer, ex2_math, ex2_est_recip, ex2_est_rsqrt, ex2_move,
      ex2_compare, ex2_prenorm, ex2_frsp, ex2_mv_to_scr, ex2_mv_from_scr, ex2_div_beg, ex2_sqrt_beg,
      ex2_sp, ex2_word, ex2_ordered, ex2_sub_op, ex2_lzo_dis, ex2_rnd_dis, ex2_inv_sign, ex2_p_sign,
      ex2_b_sign_adj, ex2_b_sign_alt, ex2_a_sign, ex2_a_valid, ex2_c_valid, ex2_b_valid,
      f_fmt_ex2_prod_zero, ex2_rnd0, ex2_rnd1, ex2_rnd_to_int, ex2_ve, ex2_oe, ex2_ue, ex2_ze, ex2_xe,
      ex2_nonieee, ex2_rnd0, ex2_rnd1, ex2_sp_conv, ex2_uns, ex2_log2e, ex2_pow2e, ex2_ovf_unf_dis,
      ex2_rnd_fpscr[1], ex2_rnd_fpscr[0], ex2_div_sign, ex2_uc_ft_pos, ex2_uc_ft_neg, ex2_uc_mid,
      ex2_uc_end_spec, ex2_nj_deno, ex2_ftdiv, ex2_ftsqrt, lit(1, width: 1), f_fmt_ex2_b_imp
    )
    ex3_b_imp <= ex3_ctl_lat_dout[0]
    ex3_accuracy <= ex3_ctl_lat_dout[1]
    ex3_ftsqrt <= ex3_ctl_lat_dout[2]
    ex3_ftdiv <= ex3_ctl_lat_dout[3]
    ex3_nj_deno <= ex3_ctl_lat_dout[4]
    ex3_uc_end_spec <= ex3_ctl_lat_dout[5]
    ex3_uc_mid <= ex3_ctl_lat_dout[6]
    ex3_uc_ft_neg <= ex3_ctl_lat_dout[7]
    ex3_uc_ft_pos <= ex3_ctl_lat_dout[8]
    ex3_div_sign <= ex3_ctl_lat_dout[9]
    ex3_ovf_unf_dis <= ex3_ctl_lat_dout[12]
    ex3_pow2e <= ex3_ctl_lat_dout[13]
    ex3_log2e <= ex3_ctl_lat_dout[14]
    ex3_uns <= ex3_ctl_lat_dout[15]
    ex3_sp_conv <= ex3_ctl_lat_dout[16]
    ex3_rnd1 <= ex3_ctl_lat_dout[17]
    ex3_rnd0 <= ex3_ctl_lat_dout[18]
    ex3_nonieee <= ex3_ctl_lat_dout[19]
    ex3_xe <= ex3_ctl_lat_dout[20]
    ex3_ze <= ex3_ctl_lat_dout[21]
    ex3_ue <= ex3_ctl_lat_dout[22]
    ex3_oe <= ex3_ctl_lat_dout[23]
    ex3_ve <= ex3_ctl_lat_dout[24]
    ex3_rnd_to_int <= ex3_ctl_lat_dout[25]
    ex3_prod_zero <= ex3_ctl_lat_dout[28]
    ex3_b_valid <= ex3_ctl_lat_dout[29]
    ex3_c_valid <= ex3_ctl_lat_dout[30]
    ex3_a_valid <= ex3_ctl_lat_dout[31]
    ex3_a_sign <= ex3_ctl_lat_dout[32]
    ex3_b_sign_alt <= ex3_ctl_lat_dout[33]
    ex3_b_sign_adj <= ex3_ctl_lat_dout[34]
    ex3_p_sign <= ex3_ctl_lat_dout[35]
    ex3_inv_sign <= ex3_ctl_lat_dout[36]
    ex3_rnd_dis <= ex3_ctl_lat_dout[37]
    ex3_lzo_dis <= ex3_ctl_lat_dout[38]
    ex3_sub_op <= ex3_ctl_lat_dout[39]
    ex3_ordered <= ex3_ctl_lat_dout[40]
    ex3_word <= ex3_ctl_lat_dout[41]
    ex3_sp <= ex3_ctl_lat_dout[42]
    ex3_sqrt_beg <= ex3_ctl_lat_dout[43]
    ex3_div_beg <= ex3_ctl_lat_dout[44]
    ex3_mv_from_scr <= ex3_ctl_lat_dout[45]
    ex3_mv_to_scr <= ex3_ctl_lat_dout[46]
    ex3_frsp <= ex3_ctl_lat_dout[47]
    ex3_prenorm <= ex3_ctl_lat_dout[48]
    ex3_compare <= ex3_ctl_lat_dout[49]
    ex3_move <= ex3_ctl_lat_dout[50]
    ex3_est_rsqrt <= ex3_ctl_lat_dout[51]
    ex3_est_recip <= ex3_ctl_lat_dout[52]
    ex3_math <= ex3_ctl_lat_dout[53]
    ex3_to_integer <= ex3_ctl_lat_dout[54]
    ex3_from_integer <= ex3_ctl_lat_dout[55]
    ex3_fsel <= ex3_ctl_lat_dout[56]
    ex3_flg_lat_d_mode <= lit(1, width: 1)
    ex3_flg_lat_delay_lclkr <= lit(0, width: 1)
    ex3_flg_lat_mpw1_b <= lit(0, width: 1)
    ex3_flg_lat_mpw2_b <= lit(0, width: 1)
    ex3_flg_lat_din <= cat(
      f_fmt_ex2_a_frac_msb, f_fmt_ex2_c_frac_msb, f_fmt_ex2_b_frac_msb, f_fmt_ex2_a_zero,
      f_fmt_ex2_c_zero, f_fmt_ex2_b_zero, ex2_a_nan, ex2_c_nan, ex2_b_nan, ex2_a_inf, ex2_b_inf,
      ex2_c_inf, ex2_sp_invalid, ex2_bf_10000, f_fmt_ex2_bexpu_le126, f_fmt_ex2_gt126,
      f_fmt_ex2_ge128, f_fmt_ex2_inf_and_beyond_sp
    )
    ex3_inf_and_beyond_sp <= ex3_flg_lat_dout[0]
    ex3_ge128 <= ex3_flg_lat_dout[1]
    ex3_gt126 <= ex3_flg_lat_dout[2]
    ex3_bexpu_le126 <= ex3_flg_lat_dout[3]
    ex3_bf_10000 <= ex3_flg_lat_dout[4]
    ex3_sp_invalid <= ex3_flg_lat_dout[5]
    ex3_c_inf <= ex3_flg_lat_dout[6]
    ex3_b_inf <= ex3_flg_lat_dout[7]
    ex3_a_inf <= ex3_flg_lat_dout[8]
    ex3_b_nan <= ex3_flg_lat_dout[9]
    ex3_c_nan <= ex3_flg_lat_dout[10]
    ex3_a_nan <= ex3_flg_lat_dout[11]
    ex3_b_zero <= ex3_flg_lat_dout[12]
    ex3_c_zero <= ex3_flg_lat_dout[13]
    ex3_a_zero <= ex3_flg_lat_dout[14]
    ex3_b_frac_msb <= ex3_flg_lat_dout[15]
    ex3_c_frac_msb <= ex3_flg_lat_dout[16]
    ex3_a_frac_msb <= ex3_flg_lat_dout[17]
    ex4_scr_lat_d_mode <= lit(1, width: 1)
    ex4_scr_lat_delay_lclkr <= delay_lclkr[2]
    ex4_scr_lat_mpw1_b <= mpw1_b[2]
    ex4_scr_lat_mpw2_b <= mpw2_b[1]
    ex4_scr_lat_din <= cat(ex3_ve, ex3_oe, ex3_ue, ex3_ze, ex3_xe, ex3_nonieee, ex3_rnd0, ex3_rnd1)
    ex4_rnd1 <= ex4_scr_lat_dout[0]
    ex4_rnd0 <= ex4_scr_lat_dout[1]
    ex4_nonieee <= ex4_scr_lat_dout[2]
    ex4_xe <= ex4_scr_lat_dout[3]
    ex4_ze <= ex4_scr_lat_dout[4]
    ex4_ue <= ex4_scr_lat_dout[5]
    ex4_oe <= ex4_scr_lat_dout[6]
    ex4_ve <= ex4_scr_lat_dout[7]
    ex4_ctl_lat_d_mode <= lit(1, width: 1)
    ex4_ctl_lat_delay_lclkr <= delay_lclkr[2]
    ex4_ctl_lat_mpw1_b <= mpw1_b[2]
    ex4_ctl_lat_mpw2_b <= mpw2_b[1]
    ex4_ctl_lat_din <= cat(
      ex3_fsel, ex3_from_integer, ex3_to_integer, ex3_math, ex3_est_recip, ex3_est_rsqrt, ex3_move,
      ex3_compare, ex3_prenorm, ex3_frsp, ex3_mv_to_scr, ex3_mv_from_scr, ex3_div_beg, ex3_sqrt_beg,
      ex3_sp_o_frsp, ex3_word, ex3_sub_op, ex3_rnd_dis, ex3_inv_sign, ex3_p_sign, ex3_b_sign_adj,
      ex3_b_sign_alt, ex3_a_valid, ex3_c_valid, ex3_b_valid, ex3_prod_zero, ex3_b_zero,
      ex3_rnd_to_int, ex3_sp_conv, ex3_uns, ex3_log2e, ex3_pow2e, ex3_ovf_unf_dis, ex3_nj_deno
    )
    ex4_nj_deno <= ex4_ctl_lat_dout[0]
    ex4_ovf_unf_dis <= ex4_ctl_lat_dout[1]
    ex4_pow2e <= ex4_ctl_lat_dout[2]
    ex4_log2e <= ex4_ctl_lat_dout[3]
    ex4_uns <= ex4_ctl_lat_dout[4]
    ex4_sp_conv <= ex4_ctl_lat_dout[5]
    ex4_rnd_to_int <= ex4_ctl_lat_dout[6]
    ex4_b_zero <= ex4_ctl_lat_dout[7]
    ex4_prod_zero <= ex4_ctl_lat_dout[8]
    ex4_b_valid <= ex4_ctl_lat_dout[9]
    ex4_c_valid <= ex4_ctl_lat_dout[10]
    ex4_a_valid <= ex4_ctl_lat_dout[11]
    ex4_b_sign_alt <= ex4_ctl_lat_dout[12]
    ex4_b_sign_adj <= ex4_ctl_lat_dout[13]
    ex4_p_sign <= ex4_ctl_lat_dout[14]
    ex4_inv_sign <= ex4_ctl_lat_dout[15]
    ex4_rnd_dis <= ex4_ctl_lat_dout[16]
    ex4_sub_op <= ex4_ctl_lat_dout[17]
    ex4_word <= ex4_ctl_lat_dout[18]
    ex4_sp <= ex4_ctl_lat_dout[19]
    ex4_sqrt_beg <= ex4_ctl_lat_dout[20]
    ex4_div_beg <= ex4_ctl_lat_dout[21]
    ex4_mv_from_scr <= ex4_ctl_lat_dout[22]
    ex4_mv_to_scr <= ex4_ctl_lat_dout[23]
    ex4_frsp <= ex4_ctl_lat_dout[24]
    ex4_prenorm <= ex4_ctl_lat_dout[25]
    ex4_compare <= ex4_ctl_lat_dout[26]
    ex4_move <= ex4_ctl_lat_dout[27]
    ex4_est_rsqrt <= ex4_ctl_lat_dout[28]
    ex4_est_recip <= ex4_ctl_lat_dout[29]
    ex4_math <= ex4_ctl_lat_dout[30]
    ex4_to_integer <= ex4_ctl_lat_dout[31]
    ex4_from_integer <= ex4_ctl_lat_dout[32]
    ex4_fsel <= ex4_ctl_lat_dout[33]
    ex4_flg_lat_d_mode <= lit(1, width: 1)
    ex4_flg_lat_delay_lclkr <= delay_lclkr[2]
    ex4_flg_lat_mpw1_b <= mpw1_b[2]
    ex4_flg_lat_mpw2_b <= mpw2_b[1]
    ex4_flg_lat_din <= cat(
      ex3_vxsnan, ex3_vxvc, ex3_vxcvi, ex3_vxzdz, ex3_vxidi, ex3_vximz, ex3_vxisi, ex3_vxsqrt, ex3_zx,
      ex3_gen_nan, ex3_gen_inf, ex3_gen_max, ex3_gen_zero, ex3_spec_sign, ex3_quiet, ex3_is_nan,
      ex3_is_eq, ex3_is_gt, ex3_is_lt, ex3_cmp_sgnneg, ex3_cmp_sgnpos, ex3_wd_ov_x, ex3_dw_ov_x,
      f_eie_ex3_wd_ov_if, f_eie_ex3_dw_ov_if, ex3_to_int_uns_neg, f_alg_ex3_sel_byp, ex3_effsub_eac,
      f_alg_ex3_sh_unf, f_alg_ex3_sh_ovf, ex3_pass_nan, ex3_bf_10000, f_eie_ex3_lt_bias,
      f_eie_ex3_eq_bias_m1, ex3_gen_one, ex3_rnd_fpscr_1_1, ex3_rnd_fpscr_0_0, ex3_div_sign,
      ex3_uc_ft_pos, ex3_uc_ft_neg, f_dcd_ex3_uc_inc_lsb, f_dcd_ex3_uc_guard, f_dcd_ex3_uc_sticky,
      f_dcd_ex3_uc_gs_v, ex3_uc_g_ig, ex3_uc_mid, ex3_uc_end_spec
    )
    ex4_uc_end_spec <= ex4_flg_lat_dout[0]
    ex4_uc_mid <= ex4_flg_lat_dout[1]
    ex4_uc_g_ig <= ex4_flg_lat_dout[2]
    ex4_uc_gs_v <= ex4_flg_lat_dout[3]
    ex4_uc_sticky <= ex4_flg_lat_dout[4]
    ex4_uc_guard <= ex4_flg_lat_dout[5]
    ex4_uc_inc_lsb <= ex4_flg_lat_dout[6]
    ex4_uc_ft_neg <= ex4_flg_lat_dout[7]
    ex4_uc_ft_pos <= ex4_flg_lat_dout[8]
    ex4_div_sign <= ex4_flg_lat_dout[9]
    ex4_gen_one <= ex4_flg_lat_dout[12]
    ex4_eq_bias_m1 <= ex4_flg_lat_dout[13]
    ex4_lt_bias <= ex4_flg_lat_dout[14]
    ex4_bf_10000 <= ex4_flg_lat_dout[15]
    ex4_pass_nan <= ex4_flg_lat_dout[16]
    ex4_sh_ovf <= ex4_flg_lat_dout[17]
    ex4_sh_unf <= ex4_flg_lat_dout[18]
    ex4_effsub_eac <= ex4_flg_lat_dout[19]
    ex4_sel_byp <= ex4_flg_lat_dout[20]
    ex4_to_int_uns_neg <= ex4_flg_lat_dout[21]
    ex4_dw_ov_if <= ex4_flg_lat_dout[22]
    ex4_wd_ov_if <= ex4_flg_lat_dout[23]
    ex4_dw_ov <= ex4_flg_lat_dout[24]
    ex4_wd_ov <= ex4_flg_lat_dout[25]
    ex4_cmp_sgnpos <= ex4_flg_lat_dout[26]
    ex4_cmp_sgnneg <= ex4_flg_lat_dout[27]
    ex4_is_lt <= ex4_flg_lat_dout[28]
    ex4_is_gt <= ex4_flg_lat_dout[29]
    ex4_is_eq <= ex4_flg_lat_dout[30]
    ex4_is_nan <= ex4_flg_lat_dout[31]
    ex4_quiet <= ex4_flg_lat_dout[32]
    ex4_spec_sign <= ex4_flg_lat_dout[33]
    ex4_gen_zero <= ex4_flg_lat_dout[34]
    ex4_gen_max <= ex4_flg_lat_dout[35]
    ex4_gen_inf <= ex4_flg_lat_dout[36]
    ex4_gen_nan <= ex4_flg_lat_dout[37]
    ex4_zx <= ex4_flg_lat_dout[38]
    ex4_vxsqrt <= ex4_flg_lat_dout[39]
    ex4_vxisi <= ex4_flg_lat_dout[40]
    ex4_vximz <= ex4_flg_lat_dout[41]
    ex4_vxidi <= ex4_flg_lat_dout[42]
    ex4_vxzdz <= ex4_flg_lat_dout[43]
    ex4_vxcvi <= ex4_flg_lat_dout[44]
    ex4_vxvc <= ex4_flg_lat_dout[45]
    ex4_vxsnan <= ex4_flg_lat_dout[46]
    ex5_scr_lat_d_mode <= lit(1, width: 1)
    ex5_scr_lat_delay_lclkr <= delay_lclkr[1]
    ex5_scr_lat_mpw1_b <= mpw1_b[1]
    ex5_scr_lat_mpw2_b <= mpw2_b[1]
    ex5_scr_lat_din <= cat(ex4_ve, ex4_oe_x, ex4_ue_x, ex4_ze, ex4_xe, ex4_nonieee, ex4_rnd0, ex4_rnd1)
    ex5_rnd1 <= ex5_scr_lat_dout[0]
    ex5_rnd0 <= ex5_scr_lat_dout[1]
    ex5_nonieee <= ex5_scr_lat_dout[2]
    ex5_xe <= ex5_scr_lat_dout[3]
    ex5_ze <= ex5_scr_lat_dout[4]
    ex5_ue <= ex5_scr_lat_dout[5]
    ex5_oe <= ex5_scr_lat_dout[6]
    ex5_ve <= ex5_scr_lat_dout[7]
    ex5_ctl_lat_d_mode <= lit(1, width: 1)
    ex5_ctl_lat_delay_lclkr <= delay_lclkr[1]
    ex5_ctl_lat_mpw1_b <= mpw1_b[1]
    ex5_ctl_lat_mpw2_b <= mpw2_b[1]
    ex5_ctl_lat_din <= cat(
      ex4_fsel, ex4_from_integer, ex4_to_integer, ex4_math, ex4_est_recip, ex4_est_rsqrt, ex4_move,
      ex4_compare, ex4_prenorm, ex4_frsp, ex4_mv_to_scr, ex4_mv_from_scr, ex4_div_beg, ex4_sqrt_beg,
      ex4_sp_x, ex4_word_to, ex4_sub_op, ex4_rnd_dis, ex4_inv_sign, ex4_sign_pco, ex4_sign_nco,
      ex4_byp_prod_nz, ex4_effsub_eac, ex4_rnd_to_int, ex4_uns, ex4_log2e, ex4_pow2e, ex4_ovf_unf_dis,
      ex4_nj_deno_x
    )
    ex5_nj_deno <= ex5_ctl_lat_dout[0]
    ex5_ovf_unf_dis <= ex5_ctl_lat_dout[1]
    ex5_pow2e <= ex5_ctl_lat_dout[2]
    ex5_log2e <= ex5_ctl_lat_dout[3]
    ex5_uns <= ex5_ctl_lat_dout[4]
    ex5_rnd_to_int <= ex5_ctl_lat_dout[5]
    ex5_effsub_eac <= ex5_ctl_lat_dout[6]
    ex5_byp_prod_nz <= ex5_ctl_lat_dout[7]
    ex5_sign_nco <= ex5_ctl_lat_dout[8]
    ex5_sign_pco <= ex5_ctl_lat_dout[9]
    ex5_inv_sign <= ex5_ctl_lat_dout[10]
    ex5_rnd_dis <= ex5_ctl_lat_dout[11]
    ex5_sub_op <= ex5_ctl_lat_dout[12]
    ex5_word <= ex5_ctl_lat_dout[13]
    ex5_sp <= ex5_ctl_lat_dout[14]
    ex5_sqrt_beg <= ex5_ctl_lat_dout[15]
    ex5_div_beg <= ex5_ctl_lat_dout[16]
    ex5_mv_from_scr <= ex5_ctl_lat_dout[17]
    ex5_mv_to_scr <= ex5_ctl_lat_dout[18]
    ex5_frsp <= ex5_ctl_lat_dout[19]
    ex5_prenorm <= ex5_ctl_lat_dout[20]
    ex5_compare <= ex5_ctl_lat_dout[21]
    ex5_move <= ex5_ctl_lat_dout[22]
    ex5_est_rsqrt <= ex5_ctl_lat_dout[23]
    ex5_est_recip <= ex5_ctl_lat_dout[24]
    ex5_math <= ex5_ctl_lat_dout[25]
    ex5_to_integer <= ex5_ctl_lat_dout[26]
    ex5_from_integer <= ex5_ctl_lat_dout[27]
    ex5_fsel <= ex5_ctl_lat_dout[28]
    ex5_flg_lat_d_mode <= lit(1, width: 1)
    ex5_flg_lat_delay_lclkr <= delay_lclkr[1]
    ex5_flg_lat_mpw1_b <= mpw1_b[1]
    ex5_flg_lat_mpw2_b <= mpw2_b[1]
    ex5_flg_lat_din <= cat(
      ex4_vxsnan, ex4_vxvc, ex4_vxcvi, ex4_vxzdz, ex4_vxidi, ex4_vximz, ex4_vxisi, ex4_vxsqrt, ex4_zx,
      ex4_gen_nan_mutex, ex4_gen_inf_mutex, ex4_gen_max_mutex, ex4_gen_zer_mutex, ex4_gen_one_mutex,
      ex4_quiet, ex4_to_int_wd, ex4_to_int_dw, ex4_to_int_ov, ex4_to_int_ov_if, ex4_to_int_uns_neg,
      ex4_spec_sel_e, ex4_spec_sel_f, ex4_ov_en, ex4_uf_en, ex4_ovf_en_oe0, ex4_ovf_en_oe1,
      ex4_unf_en_oe0, ex4_unf_en_oe1, ex4_pass_nan, f_alg_ex4_int_fr, f_alg_ex4_int_fi,
      ex4_uc_inc_lsb, ex4_uc_guard, ex4_uc_sticky, ex4_uc_gs_v, ex4_uc_g_ig, ex4_uc_mid,
      ex4_uc_end_spec
    )
    ex5_uc_end_spec <= ex5_flg_lat_dout[0]
    ex5_uc_mid <= ex5_flg_lat_dout[1]
    ex5_uc_g_ig <= ex5_flg_lat_dout[2]
    ex5_uc_gs_v <= ex5_flg_lat_dout[3]
    ex5_uc_sticky <= ex5_flg_lat_dout[4]
    ex5_uc_guard <= ex5_flg_lat_dout[5]
    ex5_uc_inc_lsb <= ex5_flg_lat_dout[6]
    ex5_int_fi <= ex5_flg_lat_dout[7]
    ex5_int_fr <= ex5_flg_lat_dout[8]
    ex5_pass_nan <= ex5_flg_lat_dout[9]
    ex5_unf_en_oe1 <= ex5_flg_lat_dout[10]
    ex5_unf_en_oe0 <= ex5_flg_lat_dout[11]
    ex5_ovf_en_oe1 <= ex5_flg_lat_dout[12]
    ex5_ovf_en_oe0 <= ex5_flg_lat_dout[13]
    ex5_uf_en <= ex5_flg_lat_dout[14]
    ex5_ov_en <= ex5_flg_lat_dout[15]
    ex5_spec_sel_f <= ex5_flg_lat_dout[16]
    ex5_spec_sel_e <= ex5_flg_lat_dout[17]
    ex5_to_int_uns_neg <= ex5_flg_lat_dout[18]
    ex5_to_int_ov_if <= ex5_flg_lat_dout[19]
    ex5_to_int_ov <= ex5_flg_lat_dout[20]
    ex5_to_int_dw <= ex5_flg_lat_dout[21]
    ex5_to_int_wd <= ex5_flg_lat_dout[22]
    ex5_quiet <= ex5_flg_lat_dout[23]
    ex5_gen_one <= ex5_flg_lat_dout[24]
    ex5_gen_zero <= ex5_flg_lat_dout[25]
    ex5_gen_max <= ex5_flg_lat_dout[26]
    ex5_gen_inf <= ex5_flg_lat_dout[27]
    ex5_gen_nan <= ex5_flg_lat_dout[28]
    ex5_zx <= ex5_flg_lat_dout[29]
    ex5_vxsqrt <= ex5_flg_lat_dout[30]
    ex5_vxisi <= ex5_flg_lat_dout[31]
    ex5_vximz <= ex5_flg_lat_dout[32]
    ex5_vxidi <= ex5_flg_lat_dout[33]
    ex5_vxzdz <= ex5_flg_lat_dout[34]
    ex5_vxcvi <= ex5_flg_lat_dout[35]
    ex5_vxvc <= ex5_flg_lat_dout[36]
    ex5_vxsnan <= ex5_flg_lat_dout[37]
    ex6_flg_lat_d_mode <= lit(1, width: 1)
    ex6_flg_lat_delay_lclkr <= delay_lclkr[0]
    ex6_flg_lat_mpw1_b <= mpw1_b[0]
    ex6_flg_lat_mpw2_b <= mpw2_b[0]
    ex6_flg_lat_din <= cat(
      ex5_zx, ex5_vxsnan, ex5_vxisi, ex5_vxidi, ex5_vxzdz, ex5_vximz, ex5_vxvc, ex5_vxsqrt,
      ex5_vxcvi_ov, ex5_scr_upd_move, ex5_scr_upd_pipe, ex5_fpr_wr_dis, ex5_ox_pipe_v, ex5_fr_pipe_v,
      ex5_fprf_pipe_v, ex5_fprf_spec, ex5_k_nan_x, ex5_k_inf_x, ex5_k_max_x, ex5_k_zer_x, ex5_k_one_x,
      ex5_k_int_maxpos, ex5_k_int_maxneg, ex5_k_int_zer, ex5_en_exact_zero, ex5_invert_sign,
      ex5_round_sign_x, lit(0, width: 1), ex5_compare, ex5_frsp, ex5_fr_spec, ex5_fi_spec,
      ex5_fprf_hold, ex5_uc_inc_lsb, ex5_uc_guard, ex5_uc_sticky, ex5_uc_g_v, ex5_uc_s_v
    )
    ex6_uc_s_v <= ex6_flg_lat_dout[0]
    ex6_uc_g_v <= ex6_flg_lat_dout[1]
    ex6_uc_sticky <= ex6_flg_lat_dout[2]
    ex6_uc_guard <= ex6_flg_lat_dout[3]
    ex6_uc_inc_lsb <= ex6_flg_lat_dout[4]
    ex6_fprf_hold <= ex6_flg_lat_dout[5]
    ex6_fi_spec <= ex6_flg_lat_dout[6]
    ex6_fr_spec <= ex6_flg_lat_dout[7]
    ex6_frsp <= ex6_flg_lat_dout[8]
    ex6_compare <= ex6_flg_lat_dout[9]
    ex6_unused <= ex6_flg_lat_dout[10]
    ex6_round_sign <= ex6_flg_lat_dout[11]
    ex6_invert_sign <= ex6_flg_lat_dout[12]
    ex6_en_exact_zero <= ex6_flg_lat_dout[13]
    ex6_k_int_zer <= ex6_flg_lat_dout[14]
    ex6_k_int_maxneg <= ex6_flg_lat_dout[15]
    ex6_k_int_maxpos <= ex6_flg_lat_dout[16]
    ex6_k_one <= ex6_flg_lat_dout[17]
    ex6_k_zer <= ex6_flg_lat_dout[18]
    ex6_k_max <= ex6_flg_lat_dout[19]
    ex6_k_inf <= ex6_flg_lat_dout[20]
    ex6_k_nan <= ex6_flg_lat_dout[21]
    ex6_fprf_spec <= ex6_flg_lat_dout[26..22]
    ex6_fprf_pipe_v <= ex6_flg_lat_dout[27]
    ex6_fr_pipe_v <= ex6_flg_lat_dout[28]
    ex6_ox_pipe_v <= ex6_flg_lat_dout[29]
    ex6_fpr_wr_dis <= ex6_flg_lat_dout[30]
    ex6_scr_upd_pipe <= ex6_flg_lat_dout[31]
    ex6_scr_upd_move <= ex6_flg_lat_dout[32]
    ex6_vxcvi <= ex6_flg_lat_dout[33]
    ex6_vxsqrt <= ex6_flg_lat_dout[34]
    ex6_vxvc <= ex6_flg_lat_dout[35]
    ex6_vximz <= ex6_flg_lat_dout[36]
    ex6_vxzdz <= ex6_flg_lat_dout[37]
    ex6_vxidi <= ex6_flg_lat_dout[38]
    ex6_vxisi <= ex6_flg_lat_dout[39]
    ex6_vxsnan <= ex6_flg_lat_dout[40]
    ex6_zx <= ex6_flg_lat_dout[41]
    ex1_sign_ctl_0_0 <= (~f_dcd_ex1_sign_ctl_b[0])
    ex1_sign_ctl_1_1 <= (~f_dcd_ex1_sign_ctl_b[1])
    ex1_sign_ctl <= cat(ex1_sign_ctl_1_1, ex1_sign_ctl_0_0)
    ex1_op_rnd_0_0 <= (~f_dcd_ex1_op_rnd_b[0])
    ex1_op_rnd_1_1 <= (~f_dcd_ex1_op_rnd_b[1])
    ex1_op_rnd <= cat(ex1_op_rnd_1_1, ex1_op_rnd_0_0)
    ex5_fprf_spec_x_0_0 <= ((ex5_pass_nan | ex5_gen_nan) | ex5_gen_inf)
    ex5_fprf_spec_x_2_2 <= ((ex5_gen_inf & (~ex5_gen_inf_sign)) | (ex5_gen_one & (~ex5_round_sign)))
    ex5_fprf_spec_x_3_3 <= ((ex5_gen_inf & ex5_gen_inf_sign) | (ex5_gen_one & ex5_round_sign))
    _ex5_fprf_spec_x_4_4_55 = ((ex5_pass_nan | ex5_gen_nan) | ((ex5_gen_zero & (ex5_math & ex5_effsub_eac)) & (ex5_rnd_ni ^ ex5_inv_sign)))
    ex5_fprf_spec_x_4_4 <= (_ex5_fprf_spec_x_4_4_55 | ((ex5_gen_zero & (~(ex5_math & ex5_effsub_eac))) & (ex5_round_sign ^ ex5_inv_sign)))
    ex5_fprf_spec_x <= cat(
      ex5_fprf_spec_x_4_4, ex5_fprf_spec_x_3_3, ex5_fprf_spec_x_2_2, ex5_gen_zero,
      ex5_fprf_spec_x_0_0
    )
    spare_unused_0_0 <= act_lat_dout[0]
    spare_unused_1_1 <= act_lat_dout[1]
    spare_unused_2_2 <= act_lat_dout[19]
    spare_unused_3_3 <= act_lat_dout[20]
    spare_unused <= cat(spare_unused_3_3, spare_unused_2_2, spare_unused_1_1, spare_unused_0_0)
    ex2_op_rnd_0_0 <= ex2_ctl_lat_dout[17]
    ex2_op_rnd_1_1 <= ex2_ctl_lat_dout[18]
    ex2_op_rnd <= cat(ex2_op_rnd_1_1, ex2_op_rnd_0_0)
    ex2_sign_ctl_0_0 <= ex2_ctl_lat_dout[22]
    ex2_sign_ctl_1_1 <= ex2_ctl_lat_dout[23]
    ex2_sign_ctl <= cat(ex2_sign_ctl_1_1, ex2_sign_ctl_0_0)
    ex3_rnd_fpscr_0_0 <= ex3_ctl_lat_dout[10]
    ex3_rnd_fpscr_1_1 <= ex3_ctl_lat_dout[11]
    ex3_rnd_fpscr <= cat(ex3_rnd_fpscr_1_1, ex3_rnd_fpscr_0_0)
    ex3_op_rnd_0_0 <= ex3_ctl_lat_dout[26]
    ex3_op_rnd_1_1 <= ex3_ctl_lat_dout[27]
    ex3_op_rnd <= cat(ex3_op_rnd_1_1, ex3_op_rnd_0_0)
    ex4_rnd_fpscr_0_0 <= ex4_flg_lat_dout[10]
    ex4_rnd_fpscr_1_1 <= ex4_flg_lat_dout[11]
    ex4_rnd_fpscr <= cat(ex4_rnd_fpscr_1_1, ex4_rnd_fpscr_0_0)
  end
end
