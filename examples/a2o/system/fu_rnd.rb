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

# dev/verilog/work/fu_rnd.v:34 (fixed configuration)
class FuRnd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_rnd"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr, width: 2
  input :mpw1_b, width: 2
  input :mpw2_b
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_rnd_si
  output :f_rnd_so
  input :ex4_act_b
  input :f_nrm_ex6_res, width: 53
  input :f_nrm_ex6_int_lsbs, width: 12
  input :f_nrm_ex6_int_sign
  input :f_nrm_ex6_nrm_sticky_dp
  input :f_nrm_ex6_nrm_guard_dp
  input :f_nrm_ex6_nrm_lsb_dp
  input :f_nrm_ex6_nrm_sticky_sp
  input :f_nrm_ex6_nrm_guard_sp
  input :f_nrm_ex6_nrm_lsb_sp
  input :f_nrm_ex6_exact_zero
  input :f_tbl_ex6_recip_den
  input :f_pic_ex6_invert_sign
  input :f_pic_ex6_en_exact_zero
  input :f_pic_ex6_k_nan
  input :f_pic_ex6_k_inf
  input :f_pic_ex6_k_max
  input :f_pic_ex6_k_zer
  input :f_pic_ex6_k_one
  input :f_pic_ex6_k_int_maxpos
  input :f_pic_ex6_k_int_maxneg
  input :f_pic_ex6_k_int_zer
  input :f_pic_ex5_sel_est_b
  input :f_tbl_ex6_est_frac, width: 27
  input :f_pic_ex5_rnd_ni_b
  input :f_pic_ex5_rnd_nr_b
  input :f_pic_ex5_rnd_inf_ok_b
  input :f_pic_ex6_uc_inc_lsb
  input :f_pic_ex6_uc_guard
  input :f_pic_ex6_uc_sticky
  input :f_pic_ex6_uc_g_v
  input :f_pic_ex6_uc_s_v
  input :f_pic_ex5_sel_fpscr_b
  input :f_pic_ex5_to_integer_b
  input :f_pic_ex5_word_b
  input :f_pic_ex5_uns_b
  input :f_pic_ex5_sp_b
  input :f_pic_ex5_spec_inf_b
  input :f_pic_ex5_quiet_b
  input :f_pic_ex5_nj_deno
  input :f_pic_ex5_unf_en_ue0_b
  input :f_pic_ex5_unf_en_ue1_b
  input :f_pic_ex5_ovf_en_oe0_b
  input :f_pic_ex5_ovf_en_oe1_b
  input :f_pic_ex6_round_sign
  input :f_scr_ex6_fpscr_rd_dat_dfp, width: 4
  input :f_scr_ex6_fpscr_rd_dat, width: 32
  input :f_eov_ex6_sel_k_f
  input :f_eov_ex6_sel_k_e
  input :f_eov_ex6_sel_kif_f
  input :f_eov_ex6_sel_kif_e
  input :f_eov_ex6_ovf_expo
  input :f_eov_ex6_ovf_if_expo
  input :f_eov_ex6_unf_expo
  input :f_eov_ex6_expo_p0, width: 13
  input :f_eov_ex6_expo_p1, width: 13
  input :f_eov_ex6_expo_p0_ue1oe1, width: 5
  input :f_eov_ex6_expo_p1_ue1oe1, width: 5
  input :f_pic_ex6_frsp
  input :f_gst_ex6_logexp_v
  input :f_gst_ex6_logexp_sign
  input :f_gst_ex6_logexp_exp, width: 11
  input :f_gst_ex6_logexp_fract, width: 20
  input :f_dsq_ex6_divsqrt_v, width: 2
  input :f_dsq_ex6_divsqrt_sign
  input :f_dsq_ex6_divsqrt_exp, width: 13
  input :f_dsq_ex6_divsqrt_fract, width: 53
  input :f_dsq_ex6_divsqrt_flag_fpscr, width: 11
  output :f_rnd_ex7_res_sign
  output :f_rnd_ex7_res_expo, width: 13
  output :f_rnd_ex7_res_frac, width: 53
  output :f_rnd_ex7_flag_up
  output :f_rnd_ex7_flag_fi
  output :f_rnd_ex7_flag_ox
  output :f_rnd_ex7_flag_den
  output :f_rnd_ex7_flag_sgn
  output :f_rnd_ex7_flag_inf
  output :f_rnd_ex7_flag_zer
  output :f_rnd_ex7_flag_ux
  output :f_mad_ex7_uc_sign
  output :f_mad_ex7_uc_zero

  wire :sg_0
  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :ex5_act
  wire :ex4_act
  wire :ex6_act
  wire :ex6_act_temp
  wire :act_spare_unused, width: 3
  wire :flag_spare_unused
  wire :act_so, width: 5
  wire :act_si, width: 5
  wire :ex6_ctl_so, width: 16
  wire :ex6_ctl_si, width: 16
  wire :ex7_frac_so, width: 53
  wire :ex7_frac_si, width: 53
  wire :ex7_expo_so, width: 14
  wire :ex7_expo_si, width: 14
  wire :ex7_flag_so, width: 10
  wire :ex7_flag_si, width: 10
  wire :ex6_quiet
  wire :ex6_quiet_l2
  wire :ex6_rnd_ni
  wire :ex6_rnd_nr
  wire :ex6_rnd_inf_ok
  wire :ex6_rnd_frc_up
  wire :ex6_sel_fpscr
  wire :ex6_to_integer
  wire :ex6_to_integer_l2
  wire :ex6_word
  wire :ex6_sp
  wire :ex6_spec_inf
  wire :ex6_flag_den
  wire :ex6_flag_inf
  wire :ex6_flag_zer
  wire :ex6_flag_ux
  wire :ex6_flag_up
  wire :ex6_flag_fi
  wire :ex6_flag_ox
  wire :ex6_all0_lo
  wire :ex6_all0_sp
  wire :ex6_all0
  wire :ex6_all1
  wire :ex6_frac_c, width: 53
  wire :ex6_frac_p1, width: 53
  wire :ex6_frac_p0, width: 53
  wire :ex6_frac_px, width: 53
  wire :ex6_frac_k, width: 53
  wire :ex6_frac_misc, width: 53
  wire :ex6_to_int_data, width: 64
  wire :ex6_to_int_imp
  wire :ex6_p0_sel_dflt
  wire :ex6_up
  wire :ex6_up_sp
  wire :ex6_up_dp
  wire :ex6_sel_est_v
  wire :ex6_logexp_v
  wire :ex6_divsqrt_v
  wire :ex6_sel_fpscr_v
  wire :ex6_res_frac, width: 53
  wire :ex6_res_sign
  wire :ex6_res_expo, width: 13
  wire :ex7_res_frac, width: 53
  wire :ex7_res_sign
  wire :ex7_res_expo, width: 13
  wire :ex7_flag_sgn
  wire :ex7_flag_den
  wire :ex7_flag_inf
  wire :ex7_flag_zer
  wire :ex7_flag_ux
  wire :ex7_flag_up
  wire :ex7_flag_fi
  wire :ex7_flag_ox
  wire :ex6_sel_up
  wire :ex6_sel_up_b
  wire :ex6_sel_up_dp
  wire :ex6_sel_up_dp_b
  wire :ex6_gox
  wire :ex6_sgn_result_fp
  wire :ex6_res_sign_prez
  wire :ex6_exact_sgn_rst
  wire :ex6_exact_sgn_set
  wire :ex6_res_sel_k_f
  wire :ex6_res_sel_p1_e
  wire :ex6_res_clip_e
  wire :ex6_expo_sel_k
  wire :ex6_expo_sel_k_both
  wire :ex6_expo_p0_sel_k
  wire :ex6_expo_p0_sel_int
  wire :ex6_expo_p0_sel_gst
  wire :ex6_expo_p0_sel_divsqrt
  wire :ex6_expo_p0_sel_dflt
  wire :ex6_expo_p1_sel_k
  wire :ex6_expo_p1_sel_dflt
  wire :ex6_sel_p0_joke
  wire :ex6_sel_p1_joke
  wire :ex6_expo_k, width: 13
  wire :ex6_expo_p0k, width: 13
  wire :ex6_expo_p1k, width: 13
  wire :ex6_expo_p0kx, width: 13
  wire :ex6_expo_p1kx, width: 13
  wire :ex6_unf_en_ue0
  wire :ex6_unf_en_ue1
  wire :ex6_ovf_en_oe0
  wire :ex6_ovf_en_oe1
  wire :ex6_ov_oe0
  wire :ex6_k_zero
  wire :ex6_sel_est
  wire :ex6_k_inf_nan_maxdp
  wire :ex6_k_inf_nan_max
  wire :ex6_k_inf_nan_zer
  wire :ex6_k_zer_sp
  wire :ex6_k_notzer
  wire :ex6_k_max_intmax_nan
  wire :ex6_k_max_intmax
  wire :ex6_k_max_intsgn
  wire :ex6_k_max_intmax_nsp
  wire :ex6_pwr4_spec_frsp
  wire :ex6_exact_zero_rnd
  wire :ex6_rnd_ni_adj
  wire :ex6_nrm_res_b, width: 53
  wire :ex6_all0_gp2, width: 28
  wire :ex6_all0_gp4, width: 14
  wire :ex6_all0_gp8, width: 7
  wire :ex6_all0_gp16, width: 4
  wire :ex6_frac_c_gp2, width: 53
  wire :ex6_frac_c_gp4, width: 53
  wire :ex6_frac_c_gp8, width: 53
  wire :ex6_frac_g16, width: 7
  wire :ex6_frac_g32, width: 7
  wire :ex6_frac_g, width: 6
  wire :ex5_quiet
  wire :ex5_rnd_ni
  wire :ex5_rnd_nr
  wire :ex5_rnd_inf_ok
  wire :ex5_sel_fpscr
  wire :ex5_to_integer
  wire :ex5_word
  wire :ex5_uns
  wire :ex6_uns
  wire :ex5_sp
  wire :ex5_spec_inf
  wire :ex5_nj_deno
  wire :ex5_unf_en_ue0
  wire :ex5_unf_en_ue1
  wire :ex5_ovf_en_oe0
  wire :ex5_ovf_en_oe1
  wire :ex5_sel_est
  wire :ex6_guard_dp
  wire :ex6_guard_sp
  wire :ex6_sticky_dp
  wire :ex6_sticky_sp
  wire :unused
  wire :ex6_nj_deno
  wire :ex7_nj_deno
  wire :ex6_clip_deno
  wire :ex6_est_log_pow_divsqrt
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_din, width: 5
  wire :act_lat_dout, width: 5
  wire :ex6_ctl_lat_d_mode
  wire :ex6_ctl_lat_delay_lclkr
  wire :ex6_ctl_lat_mpw1_b
  wire :ex6_ctl_lat_din, width: 16
  wire :ex6_ctl_lat_dout, width: 16
  wire :ex7_frac_lat_d_mode
  wire :ex7_frac_lat_delay_lclkr
  wire :ex7_frac_lat_mpw1_b
  wire :ex7_frac_lat_dout, width: 53
  wire :ex7_expo_lat_d_mode
  wire :ex7_expo_lat_delay_lclkr
  wire :ex7_expo_lat_mpw1_b
  wire :ex7_expo_lat_din, width: 14
  wire :ex7_expo_lat_dout, width: 14
  wire :ex7_flag_lat_d_mode
  wire :ex7_flag_lat_delay_lclkr
  wire :ex7_flag_lat_mpw1_b
  wire :ex7_flag_lat_din, width: 10
  wire :ex7_flag_lat_dout, width: 10
  wire :ex6_all0_gp2_0_0
  wire :ex6_all0_gp2_1_1
  wire :ex6_all0_gp2_2_2
  wire :ex6_all0_gp2_3_3
  wire :ex6_all0_gp2_4_4
  wire :ex6_all0_gp2_5_5
  wire :ex6_all0_gp2_6_6
  wire :ex6_all0_gp2_7_7
  wire :ex6_all0_gp2_8_8
  wire :ex6_all0_gp2_9_9
  wire :ex6_all0_gp2_10_10
  wire :ex6_all0_gp2_11_11
  wire :ex6_all0_gp2_12_12
  wire :ex6_all0_gp2_13_13
  wire :ex6_all0_gp2_14_14
  wire :ex6_all0_gp2_15_15
  wire :ex6_all0_gp2_16_16
  wire :ex6_all0_gp2_17_17
  wire :ex6_all0_gp2_18_18
  wire :ex6_all0_gp2_19_19
  wire :ex6_all0_gp2_20_20
  wire :ex6_all0_gp2_21_21
  wire :ex6_all0_gp2_22_22
  wire :ex6_all0_gp2_23_23
  wire :ex6_all0_gp2_24_24
  wire :ex6_all0_gp2_25_25
  wire :ex6_all0_gp2_26_26
  wire :ex6_all0_gp2_27_27
  wire :ex6_all0_gp4_0_0
  wire :ex6_all0_gp4_1_1
  wire :ex6_all0_gp4_2_2
  wire :ex6_all0_gp4_3_3
  wire :ex6_all0_gp4_4_4
  wire :ex6_all0_gp4_5_5
  wire :ex6_all0_gp4_6_6
  wire :ex6_all0_gp4_7_7
  wire :ex6_all0_gp4_8_8
  wire :ex6_all0_gp4_9_9
  wire :ex6_all0_gp4_10_10
  wire :ex6_all0_gp4_11_11
  wire :ex6_all0_gp4_12_12
  wire :ex6_all0_gp4_13_13
  wire :ex6_all0_gp8_0_0
  wire :ex6_all0_gp8_1_1
  wire :ex6_all0_gp8_2_2
  wire :ex6_all0_gp8_3_3
  wire :ex6_all0_gp8_4_4
  wire :ex6_all0_gp8_5_5
  wire :ex6_all0_gp8_6_6
  wire :ex6_all0_gp16_0_0
  wire :ex6_all0_gp16_1_1
  wire :ex6_all0_gp16_2_2
  wire :ex6_all0_gp16_3_3
  wire :ex6_frac_c_gp2_0_0
  wire :ex6_frac_c_gp2_1_1
  wire :ex6_frac_c_gp2_2_2
  wire :ex6_frac_c_gp2_3_3
  wire :ex6_frac_c_gp2_4_4
  wire :ex6_frac_c_gp2_5_5
  wire :ex6_frac_c_gp2_6_6
  wire :ex6_frac_c_gp2_7_7
  wire :ex6_frac_c_gp2_8_8
  wire :ex6_frac_c_gp2_9_9
  wire :ex6_frac_c_gp2_10_10
  wire :ex6_frac_c_gp2_11_11
  wire :ex6_frac_c_gp2_12_12
  wire :ex6_frac_c_gp2_13_13
  wire :ex6_frac_c_gp2_14_14
  wire :ex6_frac_c_gp2_15_15
  wire :ex6_frac_c_gp2_16_16
  wire :ex6_frac_c_gp2_17_17
  wire :ex6_frac_c_gp2_18_18
  wire :ex6_frac_c_gp2_19_19
  wire :ex6_frac_c_gp2_20_20
  wire :ex6_frac_c_gp2_21_21
  wire :ex6_frac_c_gp2_22_22
  wire :ex6_frac_c_gp2_23_23
  wire :ex6_frac_c_gp2_24_24
  wire :ex6_frac_c_gp2_25_25
  wire :ex6_frac_c_gp2_26_26
  wire :ex6_frac_c_gp2_27_27
  wire :ex6_frac_c_gp2_28_28
  wire :ex6_frac_c_gp2_29_29
  wire :ex6_frac_c_gp2_30_30
  wire :ex6_frac_c_gp2_31_31
  wire :ex6_frac_c_gp2_32_32
  wire :ex6_frac_c_gp2_33_33
  wire :ex6_frac_c_gp2_34_34
  wire :ex6_frac_c_gp2_35_35
  wire :ex6_frac_c_gp2_36_36
  wire :ex6_frac_c_gp2_37_37
  wire :ex6_frac_c_gp2_38_38
  wire :ex6_frac_c_gp2_39_39
  wire :ex6_frac_c_gp2_40_40
  wire :ex6_frac_c_gp2_41_41
  wire :ex6_frac_c_gp2_42_42
  wire :ex6_frac_c_gp2_43_43
  wire :ex6_frac_c_gp2_44_44
  wire :ex6_frac_c_gp2_45_45
  wire :ex6_frac_c_gp2_46_46
  wire :ex6_frac_c_gp2_47_47
  wire :ex6_frac_c_gp2_48_48
  wire :ex6_frac_c_gp2_49_49
  wire :ex6_frac_c_gp2_50_50
  wire :ex6_frac_c_gp2_51_51
  wire :ex6_frac_c_gp2_52_52
  wire :ex6_frac_c_gp4_0_0
  wire :ex6_frac_c_gp4_1_1
  wire :ex6_frac_c_gp4_2_2
  wire :ex6_frac_c_gp4_3_3
  wire :ex6_frac_c_gp4_4_4
  wire :ex6_frac_c_gp4_5_5
  wire :ex6_frac_c_gp4_6_6
  wire :ex6_frac_c_gp4_7_7
  wire :ex6_frac_c_gp4_8_8
  wire :ex6_frac_c_gp4_9_9
  wire :ex6_frac_c_gp4_10_10
  wire :ex6_frac_c_gp4_11_11
  wire :ex6_frac_c_gp4_12_12
  wire :ex6_frac_c_gp4_13_13
  wire :ex6_frac_c_gp4_14_14
  wire :ex6_frac_c_gp4_15_15
  wire :ex6_frac_c_gp4_16_16
  wire :ex6_frac_c_gp4_17_17
  wire :ex6_frac_c_gp4_18_18
  wire :ex6_frac_c_gp4_19_19
  wire :ex6_frac_c_gp4_20_20
  wire :ex6_frac_c_gp4_21_21
  wire :ex6_frac_c_gp4_22_22
  wire :ex6_frac_c_gp4_23_23
  wire :ex6_frac_c_gp4_24_24
  wire :ex6_frac_c_gp4_25_25
  wire :ex6_frac_c_gp4_26_26
  wire :ex6_frac_c_gp4_27_27
  wire :ex6_frac_c_gp4_28_28
  wire :ex6_frac_c_gp4_29_29
  wire :ex6_frac_c_gp4_30_30
  wire :ex6_frac_c_gp4_31_31
  wire :ex6_frac_c_gp4_32_32
  wire :ex6_frac_c_gp4_33_33
  wire :ex6_frac_c_gp4_34_34
  wire :ex6_frac_c_gp4_35_35
  wire :ex6_frac_c_gp4_36_36
  wire :ex6_frac_c_gp4_37_37
  wire :ex6_frac_c_gp4_38_38
  wire :ex6_frac_c_gp4_39_39
  wire :ex6_frac_c_gp4_40_40
  wire :ex6_frac_c_gp4_41_41
  wire :ex6_frac_c_gp4_42_42
  wire :ex6_frac_c_gp4_43_43
  wire :ex6_frac_c_gp4_44_44
  wire :ex6_frac_c_gp4_45_45
  wire :ex6_frac_c_gp4_46_46
  wire :ex6_frac_c_gp4_47_47
  wire :ex6_frac_c_gp4_48_48
  wire :ex6_frac_c_gp4_49_49
  wire :ex6_frac_c_gp4_50_50
  wire :ex6_frac_c_gp4_51_51
  wire :ex6_frac_c_gp4_52_52
  wire :ex6_frac_c_gp8_0_0
  wire :ex6_frac_c_gp8_1_1
  wire :ex6_frac_c_gp8_2_2
  wire :ex6_frac_c_gp8_3_3
  wire :ex6_frac_c_gp8_4_4
  wire :ex6_frac_c_gp8_5_5
  wire :ex6_frac_c_gp8_6_6
  wire :ex6_frac_c_gp8_7_7
  wire :ex6_frac_c_gp8_8_8
  wire :ex6_frac_c_gp8_9_9
  wire :ex6_frac_c_gp8_10_10
  wire :ex6_frac_c_gp8_11_11
  wire :ex6_frac_c_gp8_12_12
  wire :ex6_frac_c_gp8_13_13
  wire :ex6_frac_c_gp8_14_14
  wire :ex6_frac_c_gp8_15_15
  wire :ex6_frac_c_gp8_16_16
  wire :ex6_frac_c_gp8_17_17
  wire :ex6_frac_c_gp8_18_18
  wire :ex6_frac_c_gp8_19_19
  wire :ex6_frac_c_gp8_20_20
  wire :ex6_frac_c_gp8_21_21
  wire :ex6_frac_c_gp8_22_22
  wire :ex6_frac_c_gp8_23_23
  wire :ex6_frac_c_gp8_24_24
  wire :ex6_frac_c_gp8_25_25
  wire :ex6_frac_c_gp8_26_26
  wire :ex6_frac_c_gp8_27_27
  wire :ex6_frac_c_gp8_28_28
  wire :ex6_frac_c_gp8_29_29
  wire :ex6_frac_c_gp8_30_30
  wire :ex6_frac_c_gp8_31_31
  wire :ex6_frac_c_gp8_32_32
  wire :ex6_frac_c_gp8_33_33
  wire :ex6_frac_c_gp8_34_34
  wire :ex6_frac_c_gp8_35_35
  wire :ex6_frac_c_gp8_36_36
  wire :ex6_frac_c_gp8_37_37
  wire :ex6_frac_c_gp8_38_38
  wire :ex6_frac_c_gp8_39_39
  wire :ex6_frac_c_gp8_40_40
  wire :ex6_frac_c_gp8_41_41
  wire :ex6_frac_c_gp8_42_42
  wire :ex6_frac_c_gp8_43_43
  wire :ex6_frac_c_gp8_44_44
  wire :ex6_frac_c_gp8_45_45
  wire :ex6_frac_c_gp8_46_46
  wire :ex6_frac_c_gp8_47_47
  wire :ex6_frac_c_gp8_48_48
  wire :ex6_frac_c_gp8_49_49
  wire :ex6_frac_c_gp8_50_50
  wire :ex6_frac_c_gp8_51_51
  wire :ex6_frac_c_gp8_52_52
  wire :ex6_frac_c_4_0, width: 5
  wire :ex6_frac_c_12_5, width: 8
  wire :ex6_frac_c_20_13, width: 8
  wire :ex6_frac_c_27_21, width: 7
  wire :ex6_frac_c_28_28
  wire :ex6_frac_c_36_29, width: 8
  wire :ex6_frac_c_44_37, width: 8
  wire :ex6_frac_c_52_45, width: 8
  wire :ex6_frac_g16_0_0
  wire :ex6_frac_g16_1_1
  wire :ex6_frac_g16_2_2
  wire :ex6_frac_g16_3_3
  wire :ex6_frac_g16_4_4
  wire :ex6_frac_g16_5_5
  wire :ex6_frac_g16_6_6
  wire :ex6_frac_g32_0_0
  wire :ex6_frac_g32_1_1
  wire :ex6_frac_g32_2_2
  wire :ex6_frac_g32_3_3
  wire :ex6_frac_g32_4_4
  wire :ex6_frac_g32_5_5
  wire :ex6_frac_g32_6_6
  wire :ex6_frac_g_0_0
  wire :ex6_frac_g_1_1
  wire :ex6_frac_g_2_2
  wire :ex6_frac_g_3_3
  wire :ex6_frac_g_4_4
  wire :ex6_frac_g_5_5
  wire :ex6_frac_p1_0_0
  wire :ex6_frac_p1_51_1, width: 51
  wire :ex6_frac_p1_52_52
  wire :ex6_to_int_data_10_0, width: 11
  wire :ex6_to_int_data_31_11, width: 21
  wire :ex6_to_int_data_50_32, width: 19
  wire :ex6_to_int_data_51_51
  wire :ex6_to_int_data_52_52
  wire :ex6_to_int_data_62_53, width: 10
  wire :ex6_frac_misc_25_0, width: 26
  wire :ex6_frac_misc_31_26, width: 6
  wire :ex6_frac_misc_32_32
  wire :ex6_frac_misc_35_33, width: 3
  wire :ex6_frac_misc_51_36, width: 16
  wire :ex6_frac_misc_52_52
  wire :ex6_frac_p0_32_0, width: 33
  wire :ex6_frac_p0_50_33, width: 18
  wire :ex6_frac_p0_51_51
  wire :ex6_frac_p0_52_52
  wire :ex6_frac_px_28_0, width: 29
  wire :ex6_frac_px_52_29, width: 24
  wire :ex6_frac_k_28_0, width: 29
  wire :ex6_frac_k_50_32, width: 19
  wire :ex6_frac_k_51_51
  wire :ex6_frac_k_52_52
  wire :ex6_res_frac_51_0, width: 52
  wire :ex6_res_frac_52_52
  wire :ex6_expo_k_0_0
  wire :ex6_expo_k_1_1
  wire :ex6_expo_k_2_2
  wire :ex6_expo_k_3_3
  wire :ex6_expo_k_4_4
  wire :ex6_expo_k_5_5
  wire :ex6_expo_k_6_6
  wire :ex6_expo_k_7_7
  wire :ex6_expo_k_8_8
  wire :ex6_expo_k_9_9
  wire :ex6_expo_k_10_10
  wire :ex6_expo_p0kx_0_0
  wire :ex6_expo_p0kx_5_1, width: 5
  wire :ex6_expo_p0kx_12_6, width: 7
  wire :ex6_expo_p1kx_0_0
  wire :ex6_expo_p1kx_5_1, width: 5
  wire :ex6_expo_p1kx_12_6, width: 7
  wire :ex6_res_expo_0_0
  wire :ex6_res_expo_1_1
  wire :ex6_res_expo_2_2
  wire :ex6_res_expo_3_3
  wire :ex6_res_expo_4_4
  wire :ex6_res_expo_5_5
  wire :ex6_res_expo_6_6
  wire :ex6_res_expo_7_7
  wire :ex6_res_expo_8_8
  wire :ex6_res_expo_9_9
  wire :ex6_res_expo_10_10
  wire :ex6_res_expo_11_11
  wire :ex6_res_expo_12_12
  wire :act_spare_unused_0_0
  wire :act_spare_unused_1_1
  wire :act_spare_unused_2_2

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

  instance :act_lat, TriRlmregP285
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
  port :mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_so
  port [:act_lat, :dout] => :act_lat_dout

  instance :ex6_ctl_lat, TriRlmregP400
  port :vdd => [:ex6_ctl_lat, :vd]
  port :gnd => [:ex6_ctl_lat, :gd]
  port :clk => [:ex6_ctl_lat, :clk]
  port :rst => [:ex6_ctl_lat, :rst]
  port :ex5_act => [:ex6_ctl_lat, :act]
  port :force_t => [:ex6_ctl_lat, :force_t]
  port :thold_0_b => [:ex6_ctl_lat, :thold_b]
  port :ex6_ctl_lat_d_mode => [:ex6_ctl_lat, :d_mode]
  port :sg_0 => [:ex6_ctl_lat, :sg]
  port :ex6_ctl_lat_delay_lclkr => [:ex6_ctl_lat, :delay_lclkr]
  port :ex6_ctl_lat_mpw1_b => [:ex6_ctl_lat, :mpw1_b]
  port :mpw2_b => [:ex6_ctl_lat, :mpw2_b]
  port :ex6_ctl_si => [:ex6_ctl_lat, :scin]
  port :ex6_ctl_lat_din => [:ex6_ctl_lat, :din]
  port [:ex6_ctl_lat, :scout] => :ex6_ctl_so
  port [:ex6_ctl_lat, :dout] => :ex6_ctl_lat_dout

  instance :ex7_frac_lat, TriRlmregP260
  port :vdd => [:ex7_frac_lat, :vd]
  port :gnd => [:ex7_frac_lat, :gd]
  port :clk => [:ex7_frac_lat, :clk]
  port :rst => [:ex7_frac_lat, :rst]
  port :ex6_act => [:ex7_frac_lat, :act]
  port :force_t => [:ex7_frac_lat, :force_t]
  port :thold_0_b => [:ex7_frac_lat, :thold_b]
  port :ex7_frac_lat_d_mode => [:ex7_frac_lat, :d_mode]
  port :sg_0 => [:ex7_frac_lat, :sg]
  port :ex7_frac_lat_delay_lclkr => [:ex7_frac_lat, :delay_lclkr]
  port :ex7_frac_lat_mpw1_b => [:ex7_frac_lat, :mpw1_b]
  port :mpw2_b => [:ex7_frac_lat, :mpw2_b]
  port :ex7_frac_si => [:ex7_frac_lat, :scin]
  port :ex6_res_frac => [:ex7_frac_lat, :din]
  port [:ex7_frac_lat, :scout] => :ex7_frac_so
  port [:ex7_frac_lat, :dout] => :ex7_frac_lat_dout

  instance :ex7_expo_lat, TriRlmregP399
  port :vdd => [:ex7_expo_lat, :vd]
  port :gnd => [:ex7_expo_lat, :gd]
  port :clk => [:ex7_expo_lat, :clk]
  port :rst => [:ex7_expo_lat, :rst]
  port :ex6_act => [:ex7_expo_lat, :act]
  port :force_t => [:ex7_expo_lat, :force_t]
  port :thold_0_b => [:ex7_expo_lat, :thold_b]
  port :ex7_expo_lat_d_mode => [:ex7_expo_lat, :d_mode]
  port :sg_0 => [:ex7_expo_lat, :sg]
  port :ex7_expo_lat_delay_lclkr => [:ex7_expo_lat, :delay_lclkr]
  port :ex7_expo_lat_mpw1_b => [:ex7_expo_lat, :mpw1_b]
  port :mpw2_b => [:ex7_expo_lat, :mpw2_b]
  port :ex7_expo_si => [:ex7_expo_lat, :scin]
  port :ex7_expo_lat_din => [:ex7_expo_lat, :din]
  port [:ex7_expo_lat, :scout] => :ex7_expo_so
  port [:ex7_expo_lat, :dout] => :ex7_expo_lat_dout

  instance :ex7_flag_lat, TriRlmregP15
  port :vdd => [:ex7_flag_lat, :vd]
  port :gnd => [:ex7_flag_lat, :gd]
  port :clk => [:ex7_flag_lat, :clk]
  port :rst => [:ex7_flag_lat, :rst]
  port :ex6_act => [:ex7_flag_lat, :act]
  port :force_t => [:ex7_flag_lat, :force_t]
  port :thold_0_b => [:ex7_flag_lat, :thold_b]
  port :ex7_flag_lat_d_mode => [:ex7_flag_lat, :d_mode]
  port :sg_0 => [:ex7_flag_lat, :sg]
  port :ex7_flag_lat_delay_lclkr => [:ex7_flag_lat, :delay_lclkr]
  port :ex7_flag_lat_mpw1_b => [:ex7_flag_lat, :mpw1_b]
  port :mpw2_b => [:ex7_flag_lat, :mpw2_b]
  port :ex7_flag_si => [:ex7_flag_lat, :scin]
  port :ex7_flag_lat_din => [:ex7_flag_lat, :din]
  port [:ex7_flag_lat, :scout] => :ex7_flag_so
  port [:ex7_flag_lat, :dout] => :ex7_flag_lat_dout

  behavior do
    unused <= ((ex6_frac_c_gp8_52_52 & ex6_frac_g_5_5) | f_nrm_ex6_int_lsbs[11])
    ex4_act <= (~ex4_act_b)
    ex6_act <= (ex6_act_temp | ex6_divsqrt_v)
    ex5_quiet <= (~f_pic_ex5_quiet_b)
    ex5_rnd_ni <= (~f_pic_ex5_rnd_ni_b)
    ex5_rnd_nr <= (~f_pic_ex5_rnd_nr_b)
    ex5_rnd_inf_ok <= (~f_pic_ex5_rnd_inf_ok_b)
    ex5_sel_fpscr <= (~f_pic_ex5_sel_fpscr_b)
    ex5_to_integer <= (~f_pic_ex5_to_integer_b)
    ex5_word <= (~f_pic_ex5_word_b)
    ex5_uns <= (~f_pic_ex5_uns_b)
    ex5_sp <= (~f_pic_ex5_sp_b)
    ex5_spec_inf <= (~f_pic_ex5_spec_inf_b)
    ex5_nj_deno <= f_pic_ex5_nj_deno
    ex5_unf_en_ue0 <= (~f_pic_ex5_unf_en_ue0_b)
    ex5_unf_en_ue1 <= (~f_pic_ex5_unf_en_ue1_b)
    ex5_ovf_en_oe0 <= (~f_pic_ex5_ovf_en_oe0_b)
    ex5_ovf_en_oe1 <= (~f_pic_ex5_ovf_en_oe1_b)
    ex5_sel_est <= (~f_pic_ex5_sel_est_b)
    ex6_rnd_frc_up <= f_pic_ex6_uc_inc_lsb
    ex6_to_integer <= (ex6_to_integer_l2 & (~ex6_divsqrt_v))
    ex6_quiet <= (ex6_quiet_l2 & (~ex6_divsqrt_v))
    ex6_guard_dp <= ((f_nrm_ex6_nrm_guard_dp & (~f_pic_ex6_uc_g_v)) | (f_pic_ex6_uc_guard & f_pic_ex6_uc_g_v))
    ex6_guard_sp <= ((f_nrm_ex6_nrm_guard_sp & (~f_pic_ex6_uc_g_v)) | (f_pic_ex6_uc_guard & f_pic_ex6_uc_g_v))
    ex6_sticky_dp <= (f_nrm_ex6_nrm_sticky_dp | (f_pic_ex6_uc_sticky & f_pic_ex6_uc_s_v))
    ex6_sticky_sp <= (f_nrm_ex6_nrm_sticky_sp | (f_pic_ex6_uc_sticky & f_pic_ex6_uc_s_v))
    _ex6_up_sp_1 = ((ex6_rnd_frc_up | ((ex6_rnd_nr & ex6_guard_sp) & ex6_sticky_sp)) | ((ex6_rnd_nr & ex6_guard_sp) & f_nrm_ex6_nrm_lsb_sp))
    ex6_up_sp <= ((_ex6_up_sp_1 | (ex6_rnd_inf_ok & ex6_guard_sp)) | (ex6_rnd_inf_ok & ex6_sticky_sp))
    _ex6_up_dp_2 = ((ex6_rnd_frc_up | ((ex6_rnd_nr & ex6_guard_dp) & ex6_sticky_dp)) | ((ex6_rnd_nr & ex6_guard_dp) & f_nrm_ex6_nrm_lsb_dp))
    ex6_up_dp <= (((_ex6_up_dp_2 | (ex6_rnd_inf_ok & ex6_guard_dp)) | (ex6_rnd_inf_ok & ex6_sticky_dp)) & (~ex6_divsqrt_v))
    ex6_up <= ((ex6_up_sp & ex6_sp) | (ex6_up_dp & (~ex6_sp)))
    ex6_sel_up <= (ex6_up & (~ex6_divsqrt_v))
    ex6_sel_up_b <= ((~ex6_up) | ex6_divsqrt_v)
    ex6_sel_up_dp <= (ex6_up_dp & (~ex6_sp))
    ex6_sel_up_dp_b <= (((~ex6_up_dp) & (~ex6_sp)) | ex6_divsqrt_v)
    ex6_gox <= ((((ex6_sp & ex6_guard_sp) | (ex6_sp & ex6_sticky_sp)) | ((~ex6_sp) & ex6_guard_dp)) | ((~ex6_sp) & ex6_sticky_dp))
    ex6_nrm_res_b <= (~f_nrm_ex6_res)
    ex6_all0_sp <= (ex6_all0_gp16_3_3 & ex6_all0_gp16_2_2)
    ex6_all0_lo <= (ex6_all0_gp16_1_1 & ex6_all0_gp16_0_0)
    ex6_all0 <= (ex6_all0_sp & (ex6_sp | ex6_all0_lo))
    ex6_all1 <= (ex6_frac_g32_6_6 & (ex6_sp | ex6_frac_g32_3_3))
    _ex6_to_int_imp_3 = ((((f_nrm_ex6_res[51] | f_nrm_ex6_res[50]) | f_nrm_ex6_res[49]) | f_nrm_ex6_res[48]) | f_nrm_ex6_res[47])
    _ex6_to_int_imp_4 = ((((_ex6_to_int_imp_3 | f_nrm_ex6_res[46]) | f_nrm_ex6_res[45]) | f_nrm_ex6_res[44]) | f_nrm_ex6_res[43])
    ex6_to_int_imp <= (((_ex6_to_int_imp_4 | f_nrm_ex6_res[42]) | f_nrm_ex6_res[41]) | ex6_word)
    ex6_p0_sel_dflt <= (((((~ex6_to_integer) & (~ex6_sel_est)) & (~f_gst_ex6_logexp_v)) & (~ex6_divsqrt_v)) & (~ex6_sel_fpscr))
    ex6_sel_est_v <= (ex6_sel_est & (~ex6_divsqrt_v))
    ex6_logexp_v <= (f_gst_ex6_logexp_v & (~ex6_divsqrt_v))
    ex6_divsqrt_v <= reduce_or(f_dsq_ex6_divsqrt_v)
    ex6_sel_fpscr_v <= (ex6_sel_fpscr & (~ex6_divsqrt_v))
    ex6_k_notzer <= (~((f_pic_ex6_k_zer | f_pic_ex6_k_int_zer) | f_pic_ex6_k_int_maxneg))
    ex6_k_max_intmax_nan <= ((f_pic_ex6_k_max | f_pic_ex6_k_int_maxpos) | f_pic_ex6_k_nan)
    ex6_k_max_intmax <= (f_pic_ex6_k_max | f_pic_ex6_k_int_maxpos)
    ex6_k_max_intmax_nsp <= ((f_pic_ex6_k_max | f_pic_ex6_k_int_maxpos) & (~ex6_sp))
    _ex6_k_max_intsgn_5 = ((f_pic_ex6_k_max | (f_pic_ex6_k_int_maxpos & (~ex6_word))) | ((f_pic_ex6_k_int_maxneg & ex6_word) & (~ex6_uns)))
    ex6_k_max_intsgn <= (_ex6_k_max_intsgn_5 | ((f_pic_ex6_k_int_maxpos & ex6_word) & ex6_uns))
    ex6_k_inf_nan_max <= ((f_pic_ex6_k_nan | f_pic_ex6_k_inf) | f_pic_ex6_k_max)
    ex6_k_inf_nan_maxdp <= ((f_pic_ex6_k_nan | f_pic_ex6_k_inf) | (f_pic_ex6_k_max & (~ex6_sp)))
    ex6_k_inf_nan_zer <= ((f_pic_ex6_k_nan | f_pic_ex6_k_inf) | f_pic_ex6_k_zer)
    ex6_k_zer_sp <= (f_pic_ex6_k_zer & ex6_sp)
    _ex6_expo_p0k_6 = (cat(lit(0, width: 1), lit(0, width: 1), cat(ex6_to_int_data_62_53, ex6_to_int_data_52_52)) & ex6_expo_p0_sel_int.replicate(13))
    _ex6_expo_p0k_7 = (cat(lit(0, width: 1), lit(0, width: 1), f_gst_ex6_logexp_exp) & ex6_expo_p0_sel_gst.replicate(13))
    _ex6_expo_p0k_8 = ((((ex6_expo_k & ex6_expo_p0_sel_k.replicate(13)) | _ex6_expo_p0k_6) | _ex6_expo_p0k_7) | (f_dsq_ex6_divsqrt_exp & ex6_expo_p0_sel_divsqrt.replicate(13)))
    _ex6_expo_p0k_9 = (_ex6_expo_p0k_8 | (cat(lit(0, width: 1).replicate(12), lit(1, width: 1)) & ex6_sel_fpscr_v.replicate(13)))
    ex6_expo_p0k <= (_ex6_expo_p0k_9 | (f_eov_ex6_expo_p0 & ex6_expo_p0_sel_dflt.replicate(13)))
    ex6_expo_p1k <= ((ex6_expo_k & ex6_expo_p1_sel_k.replicate(13)) | (f_eov_ex6_expo_p1 & ex6_expo_p1_sel_dflt.replicate(13)))
    ex6_sgn_result_fp <= (f_pic_ex6_round_sign ^ f_pic_ex6_invert_sign)
    _ex6_res_sign_prez_10 = (ex6_sgn_result_fp & (~(((ex6_to_integer | f_gst_ex6_logexp_v) | ex6_divsqrt_v) & (~ex6_expo_sel_k))))
    _ex6_res_sign_prez_11 = (_ex6_res_sign_prez_10 | ((f_nrm_ex6_int_sign & (ex6_to_integer & (~ex6_expo_sel_k))) & (~ex6_word)))
    ex6_res_sign_prez <= ((_ex6_res_sign_prez_11 | (f_gst_ex6_logexp_sign & (f_gst_ex6_logexp_v & (~ex6_expo_sel_k)))) | (f_dsq_ex6_divsqrt_sign & (ex6_divsqrt_v & (~ex6_expo_sel_k))))
    ex6_exact_zero_rnd <= (f_nrm_ex6_exact_zero & (~f_nrm_ex6_nrm_sticky_dp))
    ex6_rnd_ni_adj <= (ex6_rnd_ni ^ f_pic_ex6_invert_sign)
    ex6_exact_sgn_rst <= ((f_pic_ex6_en_exact_zero & ex6_exact_zero_rnd) & (~ex6_rnd_ni_adj))
    ex6_exact_sgn_set <= ((f_pic_ex6_en_exact_zero & ex6_exact_zero_rnd) & ex6_rnd_ni_adj)
    ex6_res_sign <= ((((ex6_res_sign_prez & (~ex6_exact_sgn_rst)) | ex6_exact_sgn_set) & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr[4] & ex6_divsqrt_v))
    _ex6_res_sel_k_f_12 = (((((f_eov_ex6_sel_kif_f & ex6_all1) & ex6_up) | f_eov_ex6_sel_k_f) | ex6_clip_deno) | ((ex6_sel_est_v & f_tbl_ex6_recip_den) & ex6_nj_deno))
    ex6_res_sel_k_f <= (_ex6_res_sel_k_f_12 & (~ex6_divsqrt_v))
    ex6_res_sel_p1_e <= ((ex6_all1 & ex6_up) & (~ex6_divsqrt_v))
    ex6_est_log_pow_divsqrt <= ((f_gst_ex6_logexp_v | ex6_sel_est) | ex6_divsqrt_v)
    _ex6_res_clip_e_13 = ((((ex6_unf_en_ue0 & (~f_nrm_ex6_res[52])) & (~ex6_expo_sel_k)) & (~ex6_est_log_pow_divsqrt)) | (((ex6_unf_en_ue0 & f_eov_ex6_unf_expo) & (~ex6_expo_sel_k)) & (~ex6_est_log_pow_divsqrt)))
    _ex6_res_clip_e_14 = (_ex6_res_clip_e_13 | (((ex6_all0 & (~ex6_to_integer)) & (~ex6_expo_sel_k)) & (~ex6_est_log_pow_divsqrt)))
    ex6_res_clip_e <= (_ex6_res_clip_e_14 | (((ex6_nj_deno & (~f_nrm_ex6_res[52])) & (~ex6_expo_sel_k)) & (~ex6_est_log_pow_divsqrt)))
    ex6_clip_deno <= (((ex6_nj_deno & (~f_nrm_ex6_res[52])) & (~ex6_expo_sel_k)) & (~ex6_est_log_pow_divsqrt))
    ex6_expo_sel_k <= f_eov_ex6_sel_k_e
    ex6_expo_sel_k_both <= (f_eov_ex6_sel_k_e | f_eov_ex6_sel_kif_e)
    ex6_expo_p0_sel_k <= (ex6_expo_sel_k & (~ex6_divsqrt_v))
    ex6_expo_p0_sel_gst <= (((~ex6_expo_sel_k) & f_gst_ex6_logexp_v) & (~ex6_divsqrt_v))
    ex6_expo_p0_sel_int <= (((~ex6_expo_sel_k) & ex6_to_integer) & (~ex6_divsqrt_v))
    ex6_expo_p0_sel_dflt <= ((((~ex6_expo_sel_k) & (~ex6_to_integer)) & (~f_gst_ex6_logexp_v)) & (~ex6_divsqrt_v))
    ex6_expo_p0_sel_divsqrt <= ex6_divsqrt_v
    ex6_expo_p1_sel_k <= ex6_expo_sel_k_both
    ex6_expo_p1_sel_dflt <= (~ex6_expo_sel_k_both)
    ex6_sel_p0_joke <= (((ex6_unf_en_ue1 & f_eov_ex6_unf_expo) | (ex6_ovf_en_oe1 & f_eov_ex6_ovf_expo)) & (~ex6_divsqrt_v))
    ex6_sel_p1_joke <= (((ex6_unf_en_ue1 & f_eov_ex6_unf_expo) | (ex6_ovf_en_oe1 & f_eov_ex6_ovf_expo)) | (ex6_ovf_en_oe1 & f_eov_ex6_ovf_if_expo))
    ex6_pwr4_spec_frsp <= ((ex6_unf_en_ue1 & (~f_nrm_ex6_res[52])) & f_pic_ex6_frsp)
    _ex6_flag_ox_15 = ((f_eov_ex6_ovf_expo & (~ex6_divsqrt_v)) | (((f_eov_ex6_ovf_if_expo & ex6_all1) & ex6_up) & (~ex6_divsqrt_v)))
    ex6_flag_ox <= (_ex6_flag_ox_15 | (f_dsq_ex6_divsqrt_flag_fpscr[10] & ex6_divsqrt_v))
    ex6_ov_oe0 <= (ex6_flag_ox & ex6_ovf_en_oe0)
    ex6_flag_inf <= (((ex6_spec_inf | (ex6_ov_oe0 & (~f_pic_ex6_k_max))) & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr[1] & ex6_divsqrt_v))
    ex6_flag_up <= (((ex6_ov_oe0 | ex6_up) & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr[6] & ex6_divsqrt_v))
    ex6_flag_fi <= (((ex6_ov_oe0 | ex6_gox) & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr[5] & ex6_divsqrt_v))
    _ex6_flag_ux_16 = ((((ex6_unf_en_ue0 & (~f_nrm_ex6_res[52])) & (~ex6_exact_zero_rnd)) & ex6_gox) & (~ex6_sel_est))
    _ex6_flag_ux_17 = ((_ex6_flag_ux_16 | (((ex6_unf_en_ue0 & f_eov_ex6_unf_expo) & (~ex6_exact_zero_rnd)) & ex6_gox)) | ((ex6_unf_en_ue1 & f_eov_ex6_unf_expo) & (~ex6_exact_zero_rnd)))
    _ex6_flag_ux_18 = ((_ex6_flag_ux_17 | ((ex6_unf_en_ue1 & f_eov_ex6_unf_expo) & ex6_sel_est)) | ((ex6_unf_en_ue0 & f_eov_ex6_unf_expo) & ex6_sel_est))
    ex6_flag_ux <= (((_ex6_flag_ux_18 | ex6_pwr4_spec_frsp) & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr[9] & ex6_divsqrt_v))
    ex6_k_zero <= (f_pic_ex6_k_zer | f_pic_ex6_k_int_zer)
    _ex6_flag_zer_19 = (((((~ex6_sel_est) & (~ex6_res_sel_k_f)) & ex6_all0) & (~ex6_up)) | (ex6_res_sel_k_f & ex6_k_zero))
    ex6_flag_zer <= ((_ex6_flag_zer_19 & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr[2] & ex6_divsqrt_v))
    _ex6_flag_den_20 = ((((~ex6_sel_est) & (~ex6_res_frac_52_52)) | (ex6_sel_est & f_tbl_ex6_recip_den)) | ((ex6_sel_est & ex6_unf_en_ue0) & f_eov_ex6_unf_expo))
    ex6_flag_den <= ((_ex6_flag_den_20 & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr[0] & ex6_divsqrt_v))
    f_rnd_ex7_res_sign <= ex7_res_sign
    f_rnd_ex7_res_expo <= ex7_res_expo
    f_rnd_ex7_res_frac <= ex7_res_frac
    f_rnd_ex7_flag_sgn <= ex7_flag_sgn
    f_rnd_ex7_flag_den <= (ex7_flag_den & (~ex7_nj_deno))
    f_rnd_ex7_flag_inf <= ex7_flag_inf
    f_rnd_ex7_flag_zer <= (ex7_flag_zer | (ex7_flag_den & ex7_nj_deno))
    f_rnd_ex7_flag_ux <= (ex7_flag_ux & (~(ex7_flag_den & ex7_nj_deno)))
    f_rnd_ex7_flag_up <= (ex7_flag_up & (~(ex7_flag_den & ex7_nj_deno)))
    f_rnd_ex7_flag_fi <= (ex7_flag_fi & (~(ex7_flag_den & ex7_nj_deno)))
    f_rnd_ex7_flag_ox <= ex7_flag_ox
    f_mad_ex7_uc_sign <= ex7_res_sign
    f_mad_ex7_uc_zero <= (ex7_flag_zer & (~ex7_flag_fi))
    act_si <= cat(act_so[3..0], f_rnd_si)
    ex6_ctl_si <= cat(ex6_ctl_so[14..0], act_so[4])
    ex7_frac_si <= cat(ex7_frac_so[51..0], ex6_ctl_so[15])
    ex7_expo_si <= cat(ex7_expo_so[12..0], ex7_frac_so[52])
    ex7_flag_si <= cat(ex7_flag_so[8..0], ex7_expo_so[13])
    f_rnd_so <= ex7_flag_so[9]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_din <= cat(act_spare_unused_2_2, act_spare_unused_1_1, ex4_act, ex5_act, act_spare_unused_0_0)
    ex6_act_temp <= act_lat_dout[1]
    ex5_act <= act_lat_dout[2]
    ex6_ctl_lat_d_mode <= lit(1, width: 1)
    ex6_ctl_lat_delay_lclkr <= delay_lclkr[1]
    ex6_ctl_lat_mpw1_b <= mpw1_b[1]
    ex6_ctl_lat_din <= cat(
      ex5_quiet, ex5_rnd_ni, ex5_rnd_nr, ex5_rnd_inf_ok, ex5_sel_fpscr, ex5_to_integer, ex5_word,
      ex5_sp, ex5_spec_inf, ex5_nj_deno, ex5_unf_en_ue0, ex5_unf_en_ue1, ex5_ovf_en_oe0,
      ex5_ovf_en_oe1, ex5_sel_est, ex5_uns
    )
    ex6_uns <= ex6_ctl_lat_dout[0]
    ex6_sel_est <= ex6_ctl_lat_dout[1]
    ex6_ovf_en_oe1 <= ex6_ctl_lat_dout[2]
    ex6_ovf_en_oe0 <= ex6_ctl_lat_dout[3]
    ex6_unf_en_ue1 <= ex6_ctl_lat_dout[4]
    ex6_unf_en_ue0 <= ex6_ctl_lat_dout[5]
    ex6_nj_deno <= ex6_ctl_lat_dout[6]
    ex6_spec_inf <= ex6_ctl_lat_dout[7]
    ex6_sp <= ex6_ctl_lat_dout[8]
    ex6_word <= ex6_ctl_lat_dout[9]
    ex6_to_integer_l2 <= ex6_ctl_lat_dout[10]
    ex6_sel_fpscr <= ex6_ctl_lat_dout[11]
    ex6_rnd_inf_ok <= ex6_ctl_lat_dout[12]
    ex6_rnd_nr <= ex6_ctl_lat_dout[13]
    ex6_rnd_ni <= ex6_ctl_lat_dout[14]
    ex6_quiet_l2 <= ex6_ctl_lat_dout[15]
    ex7_frac_lat_d_mode <= lit(1, width: 1)
    ex7_frac_lat_delay_lclkr <= delay_lclkr[0]
    ex7_frac_lat_mpw1_b <= mpw1_b[0]
    ex7_res_frac <= ex7_frac_lat_dout
    ex7_expo_lat_d_mode <= lit(1, width: 1)
    ex7_expo_lat_delay_lclkr <= delay_lclkr[0]
    ex7_expo_lat_mpw1_b <= mpw1_b[0]
    ex7_expo_lat_din <= cat(ex6_res_sign, ex6_res_expo)
    ex7_res_expo <= ex7_expo_lat_dout[12..0]
    ex7_res_sign <= ex7_expo_lat_dout[13]
    ex7_flag_lat_d_mode <= lit(1, width: 1)
    ex7_flag_lat_delay_lclkr <= delay_lclkr[0]
    ex7_flag_lat_mpw1_b <= mpw1_b[0]
    ex7_flag_lat_din <= cat(
      flag_spare_unused, ex6_res_sign, ex6_flag_den, ex6_flag_inf, ex6_flag_zer, ex6_flag_ux,
      ex6_flag_up, ex6_flag_fi, ex6_flag_ox, ex6_nj_deno
    )
    ex7_nj_deno <= ex7_flag_lat_dout[0]
    ex7_flag_ox <= ex7_flag_lat_dout[1]
    ex7_flag_fi <= ex7_flag_lat_dout[2]
    ex7_flag_up <= ex7_flag_lat_dout[3]
    ex7_flag_ux <= ex7_flag_lat_dout[4]
    ex7_flag_zer <= ex7_flag_lat_dout[5]
    ex7_flag_inf <= ex7_flag_lat_dout[6]
    ex7_flag_den <= ex7_flag_lat_dout[7]
    ex7_flag_sgn <= ex7_flag_lat_dout[8]
    flag_spare_unused <= ex7_flag_lat_dout[9]
    ex6_all0_gp2_0_0 <= ex6_nrm_res_b[0]
    ex6_all0_gp2_1_1 <= (ex6_nrm_res_b[2] & ex6_nrm_res_b[1])
    ex6_all0_gp2_2_2 <= (ex6_nrm_res_b[4] & ex6_nrm_res_b[3])
    ex6_all0_gp2_3_3 <= (ex6_nrm_res_b[6] & ex6_nrm_res_b[5])
    ex6_all0_gp2_4_4 <= (ex6_nrm_res_b[8] & ex6_nrm_res_b[7])
    ex6_all0_gp2_5_5 <= (ex6_nrm_res_b[10] & ex6_nrm_res_b[9])
    ex6_all0_gp2_6_6 <= (ex6_nrm_res_b[12] & ex6_nrm_res_b[11])
    ex6_all0_gp2_7_7 <= (ex6_nrm_res_b[12] & ex6_nrm_res_b[11])
    ex6_all0_gp2_8_8 <= (ex6_nrm_res_b[14] & ex6_nrm_res_b[13])
    ex6_all0_gp2_9_9 <= (ex6_nrm_res_b[16] & ex6_nrm_res_b[15])
    ex6_all0_gp2_10_10 <= (ex6_nrm_res_b[18] & ex6_nrm_res_b[17])
    ex6_all0_gp2_11_11 <= (ex6_nrm_res_b[20] & ex6_nrm_res_b[19])
    ex6_all0_gp2_12_12 <= (ex6_nrm_res_b[22] & ex6_nrm_res_b[21])
    ex6_all0_gp2_13_13 <= (ex6_nrm_res_b[24] & ex6_nrm_res_b[23])
    ex6_all0_gp2_14_14 <= (ex6_nrm_res_b[26] & ex6_nrm_res_b[25])
    ex6_all0_gp2_15_15 <= (ex6_nrm_res_b[28] & ex6_nrm_res_b[27])
    ex6_all0_gp2_16_16 <= (ex6_nrm_res_b[30] & ex6_nrm_res_b[29])
    ex6_all0_gp2_17_17 <= (ex6_nrm_res_b[32] & ex6_nrm_res_b[31])
    ex6_all0_gp2_18_18 <= (ex6_nrm_res_b[34] & ex6_nrm_res_b[33])
    ex6_all0_gp2_19_19 <= (ex6_nrm_res_b[36] & ex6_nrm_res_b[35])
    ex6_all0_gp2_20_20 <= (ex6_nrm_res_b[38] & ex6_nrm_res_b[37])
    ex6_all0_gp2_21_21 <= (ex6_nrm_res_b[40] & ex6_nrm_res_b[39])
    ex6_all0_gp2_22_22 <= (ex6_nrm_res_b[42] & ex6_nrm_res_b[41])
    ex6_all0_gp2_23_23 <= (ex6_nrm_res_b[44] & ex6_nrm_res_b[43])
    ex6_all0_gp2_24_24 <= (ex6_nrm_res_b[46] & ex6_nrm_res_b[45])
    ex6_all0_gp2_25_25 <= (ex6_nrm_res_b[48] & ex6_nrm_res_b[47])
    ex6_all0_gp2_26_26 <= (ex6_nrm_res_b[50] & ex6_nrm_res_b[49])
    ex6_all0_gp2_27_27 <= (ex6_nrm_res_b[52] & ex6_nrm_res_b[51])
    ex6_all0_gp2 <= cat(
      ex6_all0_gp2_27_27, ex6_all0_gp2_26_26, ex6_all0_gp2_25_25, ex6_all0_gp2_24_24,
      ex6_all0_gp2_23_23, ex6_all0_gp2_22_22, ex6_all0_gp2_21_21, ex6_all0_gp2_20_20,
      ex6_all0_gp2_19_19, ex6_all0_gp2_18_18, ex6_all0_gp2_17_17, ex6_all0_gp2_16_16,
      ex6_all0_gp2_15_15, ex6_all0_gp2_14_14, ex6_all0_gp2_13_13, ex6_all0_gp2_12_12,
      ex6_all0_gp2_11_11, ex6_all0_gp2_10_10, ex6_all0_gp2_9_9, ex6_all0_gp2_8_8, ex6_all0_gp2_7_7,
      ex6_all0_gp2_6_6, ex6_all0_gp2_5_5, ex6_all0_gp2_4_4, ex6_all0_gp2_3_3, ex6_all0_gp2_2_2,
      ex6_all0_gp2_1_1, ex6_all0_gp2_0_0
    )
    ex6_all0_gp4_0_0 <= (ex6_all0_gp2_1_1 & ex6_all0_gp2_0_0)
    ex6_all0_gp4_1_1 <= (ex6_all0_gp2_3_3 & ex6_all0_gp2_2_2)
    ex6_all0_gp4_2_2 <= (ex6_all0_gp2_5_5 & ex6_all0_gp2_4_4)
    ex6_all0_gp4_3_3 <= (ex6_all0_gp2_7_7 & ex6_all0_gp2_6_6)
    ex6_all0_gp4_4_4 <= (ex6_all0_gp2_9_9 & ex6_all0_gp2_8_8)
    ex6_all0_gp4_5_5 <= (ex6_all0_gp2_11_11 & ex6_all0_gp2_10_10)
    ex6_all0_gp4_6_6 <= (ex6_all0_gp2_13_13 & ex6_all0_gp2_12_12)
    ex6_all0_gp4_7_7 <= (ex6_all0_gp2_15_15 & ex6_all0_gp2_14_14)
    ex6_all0_gp4_8_8 <= (ex6_all0_gp2_17_17 & ex6_all0_gp2_16_16)
    ex6_all0_gp4_9_9 <= (ex6_all0_gp2_19_19 & ex6_all0_gp2_18_18)
    ex6_all0_gp4_10_10 <= (ex6_all0_gp2_21_21 & ex6_all0_gp2_20_20)
    ex6_all0_gp4_11_11 <= (ex6_all0_gp2_23_23 & ex6_all0_gp2_22_22)
    ex6_all0_gp4_12_12 <= (ex6_all0_gp2_25_25 & ex6_all0_gp2_24_24)
    ex6_all0_gp4_13_13 <= (ex6_all0_gp2_27_27 & ex6_all0_gp2_26_26)
    ex6_all0_gp4 <= cat(
      ex6_all0_gp4_13_13, ex6_all0_gp4_12_12, ex6_all0_gp4_11_11, ex6_all0_gp4_10_10,
      ex6_all0_gp4_9_9, ex6_all0_gp4_8_8, ex6_all0_gp4_7_7, ex6_all0_gp4_6_6, ex6_all0_gp4_5_5,
      ex6_all0_gp4_4_4, ex6_all0_gp4_3_3, ex6_all0_gp4_2_2, ex6_all0_gp4_1_1, ex6_all0_gp4_0_0
    )
    ex6_all0_gp8_0_0 <= (ex6_all0_gp4_1_1 & ex6_all0_gp4_0_0)
    ex6_all0_gp8_1_1 <= (ex6_all0_gp4_3_3 & ex6_all0_gp4_2_2)
    ex6_all0_gp8_2_2 <= (ex6_all0_gp4_5_5 & ex6_all0_gp4_4_4)
    ex6_all0_gp8_3_3 <= (ex6_all0_gp4_7_7 & ex6_all0_gp4_6_6)
    ex6_all0_gp8_4_4 <= (ex6_all0_gp4_9_9 & ex6_all0_gp4_8_8)
    ex6_all0_gp8_5_5 <= (ex6_all0_gp4_11_11 & ex6_all0_gp4_10_10)
    ex6_all0_gp8_6_6 <= (ex6_all0_gp4_13_13 & ex6_all0_gp4_12_12)
    ex6_all0_gp8 <= cat(
      ex6_all0_gp8_6_6, ex6_all0_gp8_5_5, ex6_all0_gp8_4_4, ex6_all0_gp8_3_3, ex6_all0_gp8_2_2,
      ex6_all0_gp8_1_1, ex6_all0_gp8_0_0
    )
    ex6_all0_gp16_0_0 <= (ex6_all0_gp8_1_1 & ex6_all0_gp8_0_0)
    ex6_all0_gp16_1_1 <= (ex6_all0_gp8_3_3 & ex6_all0_gp8_2_2)
    ex6_all0_gp16_2_2 <= ex6_all0_gp8_4_4
    ex6_all0_gp16_3_3 <= (ex6_all0_gp8_6_6 & ex6_all0_gp8_5_5)
    ex6_all0_gp16 <= cat(ex6_all0_gp16_3_3, ex6_all0_gp16_2_2, ex6_all0_gp16_1_1, ex6_all0_gp16_0_0)
    ex6_frac_c_gp2_0_0 <= f_nrm_ex6_res[0]
    ex6_frac_c_gp2_1_1 <= (f_nrm_ex6_res[1] & f_nrm_ex6_res[0])
    ex6_frac_c_gp2_2_2 <= (f_nrm_ex6_res[2] & f_nrm_ex6_res[1])
    ex6_frac_c_gp2_3_3 <= (f_nrm_ex6_res[3] & f_nrm_ex6_res[2])
    ex6_frac_c_gp2_4_4 <= (f_nrm_ex6_res[4] & f_nrm_ex6_res[3])
    ex6_frac_c_gp2_5_5 <= f_nrm_ex6_res[5]
    ex6_frac_c_gp2_6_6 <= (f_nrm_ex6_res[6] & f_nrm_ex6_res[5])
    ex6_frac_c_gp2_7_7 <= (f_nrm_ex6_res[7] & f_nrm_ex6_res[6])
    ex6_frac_c_gp2_8_8 <= (f_nrm_ex6_res[8] & f_nrm_ex6_res[7])
    ex6_frac_c_gp2_9_9 <= (f_nrm_ex6_res[9] & f_nrm_ex6_res[8])
    ex6_frac_c_gp2_10_10 <= (f_nrm_ex6_res[10] & f_nrm_ex6_res[9])
    ex6_frac_c_gp2_11_11 <= (f_nrm_ex6_res[11] & f_nrm_ex6_res[10])
    ex6_frac_c_gp2_12_12 <= (f_nrm_ex6_res[12] & f_nrm_ex6_res[11])
    ex6_frac_c_gp2_13_13 <= f_nrm_ex6_res[13]
    ex6_frac_c_gp2_14_14 <= (f_nrm_ex6_res[14] & f_nrm_ex6_res[13])
    ex6_frac_c_gp2_15_15 <= (f_nrm_ex6_res[15] & f_nrm_ex6_res[14])
    ex6_frac_c_gp2_16_16 <= (f_nrm_ex6_res[16] & f_nrm_ex6_res[15])
    ex6_frac_c_gp2_17_17 <= (f_nrm_ex6_res[17] & f_nrm_ex6_res[16])
    ex6_frac_c_gp2_18_18 <= (f_nrm_ex6_res[18] & f_nrm_ex6_res[17])
    ex6_frac_c_gp2_19_19 <= (f_nrm_ex6_res[19] & f_nrm_ex6_res[18])
    ex6_frac_c_gp2_20_20 <= (f_nrm_ex6_res[20] & f_nrm_ex6_res[19])
    ex6_frac_c_gp2_21_21 <= f_nrm_ex6_res[21]
    ex6_frac_c_gp2_22_22 <= (f_nrm_ex6_res[22] & f_nrm_ex6_res[21])
    ex6_frac_c_gp2_23_23 <= (f_nrm_ex6_res[23] & f_nrm_ex6_res[22])
    ex6_frac_c_gp2_24_24 <= (f_nrm_ex6_res[24] & f_nrm_ex6_res[23])
    ex6_frac_c_gp2_25_25 <= (f_nrm_ex6_res[25] & f_nrm_ex6_res[24])
    ex6_frac_c_gp2_26_26 <= (f_nrm_ex6_res[26] & f_nrm_ex6_res[25])
    ex6_frac_c_gp2_27_27 <= (f_nrm_ex6_res[27] & f_nrm_ex6_res[26])
    ex6_frac_c_gp2_28_28 <= (f_nrm_ex6_res[28] & f_nrm_ex6_res[27])
    ex6_frac_c_gp2_29_29 <= f_nrm_ex6_res[29]
    ex6_frac_c_gp2_30_30 <= (f_nrm_ex6_res[30] & f_nrm_ex6_res[29])
    ex6_frac_c_gp2_31_31 <= (f_nrm_ex6_res[31] & f_nrm_ex6_res[30])
    ex6_frac_c_gp2_32_32 <= (f_nrm_ex6_res[32] & f_nrm_ex6_res[31])
    ex6_frac_c_gp2_33_33 <= (f_nrm_ex6_res[33] & f_nrm_ex6_res[32])
    ex6_frac_c_gp2_34_34 <= (f_nrm_ex6_res[34] & f_nrm_ex6_res[33])
    ex6_frac_c_gp2_35_35 <= (f_nrm_ex6_res[35] & f_nrm_ex6_res[34])
    ex6_frac_c_gp2_36_36 <= (f_nrm_ex6_res[36] & f_nrm_ex6_res[35])
    ex6_frac_c_gp2_37_37 <= f_nrm_ex6_res[37]
    ex6_frac_c_gp2_38_38 <= (f_nrm_ex6_res[38] & f_nrm_ex6_res[37])
    ex6_frac_c_gp2_39_39 <= (f_nrm_ex6_res[39] & f_nrm_ex6_res[38])
    ex6_frac_c_gp2_40_40 <= (f_nrm_ex6_res[40] & f_nrm_ex6_res[39])
    ex6_frac_c_gp2_41_41 <= (f_nrm_ex6_res[41] & f_nrm_ex6_res[40])
    ex6_frac_c_gp2_42_42 <= (f_nrm_ex6_res[42] & f_nrm_ex6_res[41])
    ex6_frac_c_gp2_43_43 <= (f_nrm_ex6_res[43] & f_nrm_ex6_res[42])
    ex6_frac_c_gp2_44_44 <= (f_nrm_ex6_res[44] & f_nrm_ex6_res[43])
    ex6_frac_c_gp2_45_45 <= f_nrm_ex6_res[45]
    ex6_frac_c_gp2_46_46 <= (f_nrm_ex6_res[46] & f_nrm_ex6_res[45])
    ex6_frac_c_gp2_47_47 <= (f_nrm_ex6_res[47] & f_nrm_ex6_res[46])
    ex6_frac_c_gp2_48_48 <= (f_nrm_ex6_res[48] & f_nrm_ex6_res[47])
    ex6_frac_c_gp2_49_49 <= (f_nrm_ex6_res[49] & f_nrm_ex6_res[48])
    ex6_frac_c_gp2_50_50 <= (f_nrm_ex6_res[50] & f_nrm_ex6_res[49])
    ex6_frac_c_gp2_51_51 <= (f_nrm_ex6_res[51] & f_nrm_ex6_res[50])
    ex6_frac_c_gp2_52_52 <= (f_nrm_ex6_res[52] & f_nrm_ex6_res[51])
    ex6_frac_c_gp2 <= cat(
      ex6_frac_c_gp2_52_52, ex6_frac_c_gp2_51_51, ex6_frac_c_gp2_50_50, ex6_frac_c_gp2_49_49,
      ex6_frac_c_gp2_48_48, ex6_frac_c_gp2_47_47, ex6_frac_c_gp2_46_46, ex6_frac_c_gp2_45_45,
      ex6_frac_c_gp2_44_44, ex6_frac_c_gp2_43_43, ex6_frac_c_gp2_42_42, ex6_frac_c_gp2_41_41,
      ex6_frac_c_gp2_40_40, ex6_frac_c_gp2_39_39, ex6_frac_c_gp2_38_38, ex6_frac_c_gp2_37_37,
      ex6_frac_c_gp2_36_36, ex6_frac_c_gp2_35_35, ex6_frac_c_gp2_34_34, ex6_frac_c_gp2_33_33,
      ex6_frac_c_gp2_32_32, ex6_frac_c_gp2_31_31, ex6_frac_c_gp2_30_30, ex6_frac_c_gp2_29_29,
      ex6_frac_c_gp2_28_28, ex6_frac_c_gp2_27_27, ex6_frac_c_gp2_26_26, ex6_frac_c_gp2_25_25,
      ex6_frac_c_gp2_24_24, ex6_frac_c_gp2_23_23, ex6_frac_c_gp2_22_22, ex6_frac_c_gp2_21_21,
      ex6_frac_c_gp2_20_20, ex6_frac_c_gp2_19_19, ex6_frac_c_gp2_18_18, ex6_frac_c_gp2_17_17,
      ex6_frac_c_gp2_16_16, ex6_frac_c_gp2_15_15, ex6_frac_c_gp2_14_14, ex6_frac_c_gp2_13_13,
      ex6_frac_c_gp2_12_12, ex6_frac_c_gp2_11_11, ex6_frac_c_gp2_10_10, ex6_frac_c_gp2_9_9,
      ex6_frac_c_gp2_8_8, ex6_frac_c_gp2_7_7, ex6_frac_c_gp2_6_6, ex6_frac_c_gp2_5_5,
      ex6_frac_c_gp2_4_4, ex6_frac_c_gp2_3_3, ex6_frac_c_gp2_2_2, ex6_frac_c_gp2_1_1,
      ex6_frac_c_gp2_0_0
    )
    ex6_frac_c_gp4_0_0 <= ex6_frac_c_gp2_0_0
    ex6_frac_c_gp4_1_1 <= ex6_frac_c_gp2_1_1
    ex6_frac_c_gp4_2_2 <= (ex6_frac_c_gp2_2_2 & ex6_frac_c_gp2_0_0)
    ex6_frac_c_gp4_3_3 <= (ex6_frac_c_gp2_3_3 & ex6_frac_c_gp2_1_1)
    ex6_frac_c_gp4_4_4 <= (ex6_frac_c_gp2_4_4 & ex6_frac_c_gp2_2_2)
    ex6_frac_c_gp4_5_5 <= ex6_frac_c_gp2_5_5
    ex6_frac_c_gp4_6_6 <= ex6_frac_c_gp2_6_6
    ex6_frac_c_gp4_7_7 <= (ex6_frac_c_gp2_7_7 & ex6_frac_c_gp2_5_5)
    ex6_frac_c_gp4_8_8 <= (ex6_frac_c_gp2_8_8 & ex6_frac_c_gp2_6_6)
    ex6_frac_c_gp4_9_9 <= (ex6_frac_c_gp2_9_9 & ex6_frac_c_gp2_7_7)
    ex6_frac_c_gp4_10_10 <= (ex6_frac_c_gp2_10_10 & ex6_frac_c_gp2_8_8)
    ex6_frac_c_gp4_11_11 <= (ex6_frac_c_gp2_11_11 & ex6_frac_c_gp2_9_9)
    ex6_frac_c_gp4_12_12 <= (ex6_frac_c_gp2_12_12 & ex6_frac_c_gp2_10_10)
    ex6_frac_c_gp4_13_13 <= ex6_frac_c_gp2_13_13
    ex6_frac_c_gp4_14_14 <= ex6_frac_c_gp2_14_14
    ex6_frac_c_gp4_15_15 <= (ex6_frac_c_gp2_15_15 & ex6_frac_c_gp2_13_13)
    ex6_frac_c_gp4_16_16 <= (ex6_frac_c_gp2_16_16 & ex6_frac_c_gp2_14_14)
    ex6_frac_c_gp4_17_17 <= (ex6_frac_c_gp2_17_17 & ex6_frac_c_gp2_15_15)
    ex6_frac_c_gp4_18_18 <= (ex6_frac_c_gp2_18_18 & ex6_frac_c_gp2_16_16)
    ex6_frac_c_gp4_19_19 <= (ex6_frac_c_gp2_19_19 & ex6_frac_c_gp2_17_17)
    ex6_frac_c_gp4_20_20 <= (ex6_frac_c_gp2_20_20 & ex6_frac_c_gp2_18_18)
    ex6_frac_c_gp4_21_21 <= ex6_frac_c_gp2_21_21
    ex6_frac_c_gp4_22_22 <= ex6_frac_c_gp2_22_22
    ex6_frac_c_gp4_23_23 <= (ex6_frac_c_gp2_23_23 & ex6_frac_c_gp2_21_21)
    ex6_frac_c_gp4_24_24 <= (ex6_frac_c_gp2_24_24 & ex6_frac_c_gp2_22_22)
    ex6_frac_c_gp4_25_25 <= (ex6_frac_c_gp2_25_25 & ex6_frac_c_gp2_23_23)
    ex6_frac_c_gp4_26_26 <= (ex6_frac_c_gp2_26_26 & ex6_frac_c_gp2_24_24)
    ex6_frac_c_gp4_27_27 <= (ex6_frac_c_gp2_27_27 & ex6_frac_c_gp2_25_25)
    ex6_frac_c_gp4_28_28 <= (ex6_frac_c_gp2_28_28 & ex6_frac_c_gp2_26_26)
    ex6_frac_c_gp4_29_29 <= ex6_frac_c_gp2_29_29
    ex6_frac_c_gp4_30_30 <= ex6_frac_c_gp2_30_30
    ex6_frac_c_gp4_31_31 <= (ex6_frac_c_gp2_31_31 & ex6_frac_c_gp2_29_29)
    ex6_frac_c_gp4_32_32 <= (ex6_frac_c_gp2_32_32 & ex6_frac_c_gp2_30_30)
    ex6_frac_c_gp4_33_33 <= (ex6_frac_c_gp2_33_33 & ex6_frac_c_gp2_31_31)
    ex6_frac_c_gp4_34_34 <= (ex6_frac_c_gp2_34_34 & ex6_frac_c_gp2_32_32)
    ex6_frac_c_gp4_35_35 <= (ex6_frac_c_gp2_35_35 & ex6_frac_c_gp2_33_33)
    ex6_frac_c_gp4_36_36 <= (ex6_frac_c_gp2_36_36 & ex6_frac_c_gp2_34_34)
    ex6_frac_c_gp4_37_37 <= ex6_frac_c_gp2_37_37
    ex6_frac_c_gp4_38_38 <= ex6_frac_c_gp2_38_38
    ex6_frac_c_gp4_39_39 <= (ex6_frac_c_gp2_39_39 & ex6_frac_c_gp2_37_37)
    ex6_frac_c_gp4_40_40 <= (ex6_frac_c_gp2_40_40 & ex6_frac_c_gp2_38_38)
    ex6_frac_c_gp4_41_41 <= (ex6_frac_c_gp2_41_41 & ex6_frac_c_gp2_39_39)
    ex6_frac_c_gp4_42_42 <= (ex6_frac_c_gp2_42_42 & ex6_frac_c_gp2_40_40)
    ex6_frac_c_gp4_43_43 <= (ex6_frac_c_gp2_43_43 & ex6_frac_c_gp2_41_41)
    ex6_frac_c_gp4_44_44 <= (ex6_frac_c_gp2_44_44 & ex6_frac_c_gp2_42_42)
    ex6_frac_c_gp4_45_45 <= ex6_frac_c_gp2_45_45
    ex6_frac_c_gp4_46_46 <= ex6_frac_c_gp2_46_46
    ex6_frac_c_gp4_47_47 <= (ex6_frac_c_gp2_47_47 & ex6_frac_c_gp2_45_45)
    ex6_frac_c_gp4_48_48 <= (ex6_frac_c_gp2_48_48 & ex6_frac_c_gp2_46_46)
    ex6_frac_c_gp4_49_49 <= (ex6_frac_c_gp2_49_49 & ex6_frac_c_gp2_47_47)
    ex6_frac_c_gp4_50_50 <= (ex6_frac_c_gp2_50_50 & ex6_frac_c_gp2_48_48)
    ex6_frac_c_gp4_51_51 <= (ex6_frac_c_gp2_51_51 & ex6_frac_c_gp2_49_49)
    ex6_frac_c_gp4_52_52 <= (ex6_frac_c_gp2_52_52 & ex6_frac_c_gp2_50_50)
    ex6_frac_c_gp4 <= cat(
      ex6_frac_c_gp4_52_52, ex6_frac_c_gp4_51_51, ex6_frac_c_gp4_50_50, ex6_frac_c_gp4_49_49,
      ex6_frac_c_gp4_48_48, ex6_frac_c_gp4_47_47, ex6_frac_c_gp4_46_46, ex6_frac_c_gp4_45_45,
      ex6_frac_c_gp4_44_44, ex6_frac_c_gp4_43_43, ex6_frac_c_gp4_42_42, ex6_frac_c_gp4_41_41,
      ex6_frac_c_gp4_40_40, ex6_frac_c_gp4_39_39, ex6_frac_c_gp4_38_38, ex6_frac_c_gp4_37_37,
      ex6_frac_c_gp4_36_36, ex6_frac_c_gp4_35_35, ex6_frac_c_gp4_34_34, ex6_frac_c_gp4_33_33,
      ex6_frac_c_gp4_32_32, ex6_frac_c_gp4_31_31, ex6_frac_c_gp4_30_30, ex6_frac_c_gp4_29_29,
      ex6_frac_c_gp4_28_28, ex6_frac_c_gp4_27_27, ex6_frac_c_gp4_26_26, ex6_frac_c_gp4_25_25,
      ex6_frac_c_gp4_24_24, ex6_frac_c_gp4_23_23, ex6_frac_c_gp4_22_22, ex6_frac_c_gp4_21_21,
      ex6_frac_c_gp4_20_20, ex6_frac_c_gp4_19_19, ex6_frac_c_gp4_18_18, ex6_frac_c_gp4_17_17,
      ex6_frac_c_gp4_16_16, ex6_frac_c_gp4_15_15, ex6_frac_c_gp4_14_14, ex6_frac_c_gp4_13_13,
      ex6_frac_c_gp4_12_12, ex6_frac_c_gp4_11_11, ex6_frac_c_gp4_10_10, ex6_frac_c_gp4_9_9,
      ex6_frac_c_gp4_8_8, ex6_frac_c_gp4_7_7, ex6_frac_c_gp4_6_6, ex6_frac_c_gp4_5_5,
      ex6_frac_c_gp4_4_4, ex6_frac_c_gp4_3_3, ex6_frac_c_gp4_2_2, ex6_frac_c_gp4_1_1,
      ex6_frac_c_gp4_0_0
    )
    ex6_frac_c_gp8_0_0 <= ex6_frac_c_gp4_0_0
    ex6_frac_c_gp8_1_1 <= ex6_frac_c_gp4_1_1
    ex6_frac_c_gp8_2_2 <= ex6_frac_c_gp4_2_2
    ex6_frac_c_gp8_3_3 <= ex6_frac_c_gp4_3_3
    ex6_frac_c_gp8_4_4 <= (ex6_frac_c_gp4_4_4 & ex6_frac_c_gp4_0_0)
    ex6_frac_c_gp8_5_5 <= ex6_frac_c_gp4_5_5
    ex6_frac_c_gp8_6_6 <= ex6_frac_c_gp4_6_6
    ex6_frac_c_gp8_7_7 <= ex6_frac_c_gp4_7_7
    ex6_frac_c_gp8_8_8 <= ex6_frac_c_gp4_8_8
    ex6_frac_c_gp8_9_9 <= (ex6_frac_c_gp4_9_9 & ex6_frac_c_gp4_5_5)
    ex6_frac_c_gp8_10_10 <= (ex6_frac_c_gp4_10_10 & ex6_frac_c_gp4_6_6)
    ex6_frac_c_gp8_11_11 <= (ex6_frac_c_gp4_11_11 & ex6_frac_c_gp4_7_7)
    ex6_frac_c_gp8_12_12 <= (ex6_frac_c_gp4_12_12 & ex6_frac_c_gp4_8_8)
    ex6_frac_c_gp8_13_13 <= ex6_frac_c_gp4_13_13
    ex6_frac_c_gp8_14_14 <= ex6_frac_c_gp4_14_14
    ex6_frac_c_gp8_15_15 <= ex6_frac_c_gp4_15_15
    ex6_frac_c_gp8_16_16 <= ex6_frac_c_gp4_16_16
    ex6_frac_c_gp8_17_17 <= (ex6_frac_c_gp4_17_17 & ex6_frac_c_gp4_13_13)
    ex6_frac_c_gp8_18_18 <= (ex6_frac_c_gp4_18_18 & ex6_frac_c_gp4_14_14)
    ex6_frac_c_gp8_19_19 <= (ex6_frac_c_gp4_19_19 & ex6_frac_c_gp4_15_15)
    ex6_frac_c_gp8_20_20 <= (ex6_frac_c_gp4_20_20 & ex6_frac_c_gp4_16_16)
    ex6_frac_c_gp8_21_21 <= ex6_frac_c_gp4_21_21
    ex6_frac_c_gp8_22_22 <= ex6_frac_c_gp4_22_22
    ex6_frac_c_gp8_23_23 <= ex6_frac_c_gp4_23_23
    ex6_frac_c_gp8_24_24 <= ex6_frac_c_gp4_24_24
    ex6_frac_c_gp8_25_25 <= (ex6_frac_c_gp4_25_25 & ex6_frac_c_gp4_21_21)
    ex6_frac_c_gp8_26_26 <= (ex6_frac_c_gp4_26_26 & ex6_frac_c_gp4_22_22)
    ex6_frac_c_gp8_27_27 <= (ex6_frac_c_gp4_27_27 & ex6_frac_c_gp4_23_23)
    ex6_frac_c_gp8_28_28 <= (ex6_frac_c_gp4_28_28 & ex6_frac_c_gp4_24_24)
    ex6_frac_c_gp8_29_29 <= ex6_frac_c_gp4_29_29
    ex6_frac_c_gp8_30_30 <= ex6_frac_c_gp4_30_30
    ex6_frac_c_gp8_31_31 <= ex6_frac_c_gp4_31_31
    ex6_frac_c_gp8_32_32 <= ex6_frac_c_gp4_32_32
    ex6_frac_c_gp8_33_33 <= (ex6_frac_c_gp4_33_33 & ex6_frac_c_gp4_29_29)
    ex6_frac_c_gp8_34_34 <= (ex6_frac_c_gp4_34_34 & ex6_frac_c_gp4_30_30)
    ex6_frac_c_gp8_35_35 <= (ex6_frac_c_gp4_35_35 & ex6_frac_c_gp4_31_31)
    ex6_frac_c_gp8_36_36 <= (ex6_frac_c_gp4_36_36 & ex6_frac_c_gp4_32_32)
    ex6_frac_c_gp8_37_37 <= ex6_frac_c_gp4_37_37
    ex6_frac_c_gp8_38_38 <= ex6_frac_c_gp4_38_38
    ex6_frac_c_gp8_39_39 <= ex6_frac_c_gp4_39_39
    ex6_frac_c_gp8_40_40 <= ex6_frac_c_gp4_40_40
    ex6_frac_c_gp8_41_41 <= (ex6_frac_c_gp4_41_41 & ex6_frac_c_gp4_37_37)
    ex6_frac_c_gp8_42_42 <= (ex6_frac_c_gp4_42_42 & ex6_frac_c_gp4_38_38)
    ex6_frac_c_gp8_43_43 <= (ex6_frac_c_gp4_43_43 & ex6_frac_c_gp4_39_39)
    ex6_frac_c_gp8_44_44 <= (ex6_frac_c_gp4_44_44 & ex6_frac_c_gp4_40_40)
    ex6_frac_c_gp8_45_45 <= ex6_frac_c_gp4_45_45
    ex6_frac_c_gp8_46_46 <= ex6_frac_c_gp4_46_46
    ex6_frac_c_gp8_47_47 <= ex6_frac_c_gp4_47_47
    ex6_frac_c_gp8_48_48 <= ex6_frac_c_gp4_48_48
    ex6_frac_c_gp8_49_49 <= (ex6_frac_c_gp4_49_49 & ex6_frac_c_gp4_45_45)
    ex6_frac_c_gp8_50_50 <= (ex6_frac_c_gp4_50_50 & ex6_frac_c_gp4_46_46)
    ex6_frac_c_gp8_51_51 <= (ex6_frac_c_gp4_51_51 & ex6_frac_c_gp4_47_47)
    ex6_frac_c_gp8_52_52 <= (ex6_frac_c_gp4_52_52 & ex6_frac_c_gp4_48_48)
    ex6_frac_c_gp8 <= cat(
      ex6_frac_c_gp8_52_52, ex6_frac_c_gp8_51_51, ex6_frac_c_gp8_50_50, ex6_frac_c_gp8_49_49,
      ex6_frac_c_gp8_48_48, ex6_frac_c_gp8_47_47, ex6_frac_c_gp8_46_46, ex6_frac_c_gp8_45_45,
      ex6_frac_c_gp8_44_44, ex6_frac_c_gp8_43_43, ex6_frac_c_gp8_42_42, ex6_frac_c_gp8_41_41,
      ex6_frac_c_gp8_40_40, ex6_frac_c_gp8_39_39, ex6_frac_c_gp8_38_38, ex6_frac_c_gp8_37_37,
      ex6_frac_c_gp8_36_36, ex6_frac_c_gp8_35_35, ex6_frac_c_gp8_34_34, ex6_frac_c_gp8_33_33,
      ex6_frac_c_gp8_32_32, ex6_frac_c_gp8_31_31, ex6_frac_c_gp8_30_30, ex6_frac_c_gp8_29_29,
      ex6_frac_c_gp8_28_28, ex6_frac_c_gp8_27_27, ex6_frac_c_gp8_26_26, ex6_frac_c_gp8_25_25,
      ex6_frac_c_gp8_24_24, ex6_frac_c_gp8_23_23, ex6_frac_c_gp8_22_22, ex6_frac_c_gp8_21_21,
      ex6_frac_c_gp8_20_20, ex6_frac_c_gp8_19_19, ex6_frac_c_gp8_18_18, ex6_frac_c_gp8_17_17,
      ex6_frac_c_gp8_16_16, ex6_frac_c_gp8_15_15, ex6_frac_c_gp8_14_14, ex6_frac_c_gp8_13_13,
      ex6_frac_c_gp8_12_12, ex6_frac_c_gp8_11_11, ex6_frac_c_gp8_10_10, ex6_frac_c_gp8_9_9,
      ex6_frac_c_gp8_8_8, ex6_frac_c_gp8_7_7, ex6_frac_c_gp8_6_6, ex6_frac_c_gp8_5_5,
      ex6_frac_c_gp8_4_4, ex6_frac_c_gp8_3_3, ex6_frac_c_gp8_2_2, ex6_frac_c_gp8_1_1,
      ex6_frac_c_gp8_0_0
    )
    ex6_frac_c_4_0 <= cat(
      ex6_frac_c_gp8_4_4, ex6_frac_c_gp8_3_3, ex6_frac_c_gp8_2_2, ex6_frac_c_gp8_1_1,
      ex6_frac_c_gp8_0_0
    )
    _ex6_frac_c_12_5_21 = cat(
      ex6_frac_c_gp8_12_12, ex6_frac_c_gp8_11_11, ex6_frac_c_gp8_10_10, ex6_frac_c_gp8_9_9,
      ex6_frac_c_gp8_8_8, ex6_frac_c_gp8_7_7, ex6_frac_c_gp8_6_6, ex6_frac_c_gp8_5_5
    )
    ex6_frac_c_12_5 <= (_ex6_frac_c_12_5_21 & ex6_frac_g_0_0.replicate(8))
    _ex6_frac_c_20_13_22 = cat(
      ex6_frac_c_gp8_20_20, ex6_frac_c_gp8_19_19, ex6_frac_c_gp8_18_18, ex6_frac_c_gp8_17_17,
      ex6_frac_c_gp8_16_16, ex6_frac_c_gp8_15_15, ex6_frac_c_gp8_14_14, ex6_frac_c_gp8_13_13
    )
    ex6_frac_c_20_13 <= (_ex6_frac_c_20_13_22 & ex6_frac_g_1_1.replicate(8))
    _ex6_frac_c_27_21_23 = cat(
      ex6_frac_c_gp8_27_27, ex6_frac_c_gp8_26_26, ex6_frac_c_gp8_25_25, ex6_frac_c_gp8_24_24,
      ex6_frac_c_gp8_23_23, ex6_frac_c_gp8_22_22, ex6_frac_c_gp8_21_21
    )
    ex6_frac_c_27_21 <= (_ex6_frac_c_27_21_23 & ex6_frac_g_2_2.replicate(7))
    ex6_frac_c_28_28 <= ((ex6_frac_c_gp8_28_28 & ex6_frac_g_2_2) | ex6_sp)
    _ex6_frac_c_36_29_24 = cat(
      ex6_frac_c_gp8_36_36, ex6_frac_c_gp8_35_35, ex6_frac_c_gp8_34_34, ex6_frac_c_gp8_33_33,
      ex6_frac_c_gp8_32_32, ex6_frac_c_gp8_31_31, ex6_frac_c_gp8_30_30, ex6_frac_c_gp8_29_29
    )
    ex6_frac_c_36_29 <= (_ex6_frac_c_36_29_24 & ex6_frac_g_3_3.replicate(8))
    _ex6_frac_c_44_37_25 = cat(
      ex6_frac_c_gp8_44_44, ex6_frac_c_gp8_43_43, ex6_frac_c_gp8_42_42, ex6_frac_c_gp8_41_41,
      ex6_frac_c_gp8_40_40, ex6_frac_c_gp8_39_39, ex6_frac_c_gp8_38_38, ex6_frac_c_gp8_37_37
    )
    ex6_frac_c_44_37 <= (_ex6_frac_c_44_37_25 & ex6_frac_g_4_4.replicate(8))
    _ex6_frac_c_52_45_26 = cat(
      ex6_frac_c_gp8_52_52, ex6_frac_c_gp8_51_51, ex6_frac_c_gp8_50_50, ex6_frac_c_gp8_49_49,
      ex6_frac_c_gp8_48_48, ex6_frac_c_gp8_47_47, ex6_frac_c_gp8_46_46, ex6_frac_c_gp8_45_45
    )
    ex6_frac_c_52_45 <= (_ex6_frac_c_52_45_26 & ex6_frac_g_5_5.replicate(8))
    ex6_frac_c <= cat(
      ex6_frac_c_52_45, ex6_frac_c_44_37, ex6_frac_c_36_29, ex6_frac_c_28_28, ex6_frac_c_27_21,
      ex6_frac_c_20_13, ex6_frac_c_12_5, ex6_frac_c_4_0
    )
    ex6_frac_g16_0_0 <= ex6_frac_c_gp8_4_4
    ex6_frac_g16_1_1 <= (ex6_frac_c_gp8_12_12 & ex6_frac_c_gp8_4_4)
    ex6_frac_g16_2_2 <= (ex6_frac_c_gp8_20_20 & ex6_frac_c_gp8_12_12)
    ex6_frac_g16_3_3 <= (ex6_frac_c_gp8_28_28 & ex6_frac_c_gp8_20_20)
    ex6_frac_g16_4_4 <= ex6_frac_c_gp8_36_36
    ex6_frac_g16_5_5 <= (ex6_frac_c_gp8_44_44 & ex6_frac_c_gp8_36_36)
    ex6_frac_g16_6_6 <= (ex6_frac_c_gp8_52_52 & ex6_frac_c_gp8_44_44)
    ex6_frac_g16 <= cat(
      ex6_frac_g16_6_6, ex6_frac_g16_5_5, ex6_frac_g16_4_4, ex6_frac_g16_3_3, ex6_frac_g16_2_2,
      ex6_frac_g16_1_1, ex6_frac_g16_0_0
    )
    ex6_frac_g32_0_0 <= ex6_frac_g16_0_0
    ex6_frac_g32_1_1 <= ex6_frac_g16_1_1
    ex6_frac_g32_2_2 <= (ex6_frac_g16_2_2 & ex6_frac_g16_0_0)
    ex6_frac_g32_3_3 <= (ex6_frac_g16_3_3 & ex6_frac_g16_1_1)
    ex6_frac_g32_4_4 <= ex6_frac_g16_4_4
    ex6_frac_g32_5_5 <= ex6_frac_g16_5_5
    ex6_frac_g32_6_6 <= (ex6_frac_g16_6_6 & ex6_frac_g16_4_4)
    ex6_frac_g32 <= cat(
      ex6_frac_g32_6_6, ex6_frac_g32_5_5, ex6_frac_g32_4_4, ex6_frac_g32_3_3, ex6_frac_g32_2_2,
      ex6_frac_g32_1_1, ex6_frac_g32_0_0
    )
    ex6_frac_g_0_0 <= ex6_frac_g32_0_0
    ex6_frac_g_1_1 <= ex6_frac_g32_1_1
    ex6_frac_g_2_2 <= ex6_frac_g32_2_2
    ex6_frac_g_3_3 <= (ex6_frac_g32_3_3 | ex6_sp)
    ex6_frac_g_4_4 <= (ex6_frac_g32_4_4 & (ex6_sp | ex6_frac_g32_3_3))
    ex6_frac_g_5_5 <= (ex6_frac_g32_5_5 & (ex6_sp | ex6_frac_g32_3_3))
    ex6_frac_g <= cat(
      ex6_frac_g_5_5, ex6_frac_g_4_4, ex6_frac_g_3_3, ex6_frac_g_2_2, ex6_frac_g_1_1, ex6_frac_g_0_0
    )
    ex6_frac_p1_0_0 <= (~f_nrm_ex6_res[0])
    _ex6_frac_p1_51_1_27 = cat(
      ex6_frac_c_gp8_50_50, ex6_frac_c_gp8_49_49, ex6_frac_c_gp8_48_48, ex6_frac_c_gp8_47_47,
      ex6_frac_c_gp8_46_46, ex6_frac_c_gp8_45_45
    )
    _ex6_frac_p1_51_1_28 = cat(
      (_ex6_frac_p1_51_1_27 & ex6_frac_g_5_5.replicate(6)), ex6_frac_c_44_37, ex6_frac_c_36_29,
      ex6_frac_c_28_28, ex6_frac_c_27_21, ex6_frac_c_20_13, ex6_frac_c_12_5, ex6_frac_c_4_0
    )
    ex6_frac_p1_51_1 <= (f_nrm_ex6_res[51..1] ^ _ex6_frac_p1_51_1_28)
    ex6_frac_p1_52_52 <= (f_nrm_ex6_res[52] | (ex6_frac_c_gp8_51_51 & ex6_frac_g_5_5))
    ex6_frac_p1 <= cat(ex6_frac_p1_52_52, ex6_frac_p1_51_1, ex6_frac_p1_0_0)
    ex6_to_int_data_10_0 <= f_nrm_ex6_int_lsbs[10..0]
    ex6_to_int_data_31_11 <= f_nrm_ex6_res[20..0]
    ex6_to_int_data_50_32 <= (f_nrm_ex6_res[39..21] & (~ex6_word).replicate(19))
    ex6_to_int_data_51_51 <= (f_nrm_ex6_res[40] | ex6_word)
    ex6_to_int_data_52_52 <= ((f_nrm_ex6_res[41] | (~ex6_to_int_imp)) | ex6_word)
    ex6_to_int_data_62_53 <= (f_nrm_ex6_res[51..42] | ex6_word.replicate(10))
    ex6_to_int_data <= cat(
      f_nrm_ex6_int_sign, ex6_to_int_data_62_53, ex6_to_int_data_52_52, ex6_to_int_data_51_51,
      ex6_to_int_data_50_32, ex6_to_int_data_31_11, ex6_to_int_data_10_0
    )
    ex6_frac_misc_25_0 <= ((ex6_sel_fpscr_v.replicate(26) & f_scr_ex6_fpscr_rd_dat[25..0]) | (ex6_divsqrt_v.replicate(26) & f_dsq_ex6_divsqrt_fract[25..0]))
    _ex6_frac_misc_31_26_29 = ((ex6_sel_est_v.replicate(6) & f_tbl_ex6_est_frac[5..0]) | (ex6_sel_fpscr_v.replicate(6) & f_scr_ex6_fpscr_rd_dat[31..26]))
    ex6_frac_misc_31_26 <= (_ex6_frac_misc_31_26_29 | (ex6_divsqrt_v.replicate(6) & f_dsq_ex6_divsqrt_fract[31..26]))
    ex6_frac_misc_32_32 <= (((ex6_sel_est_v & f_tbl_ex6_est_frac[6]) | (ex6_sel_fpscr_v & f_scr_ex6_fpscr_rd_dat_dfp[0])) | (ex6_divsqrt_v & f_dsq_ex6_divsqrt_fract[32]))
    _ex6_frac_misc_35_33_30 = ((ex6_sel_est_v.replicate(3) & f_tbl_ex6_est_frac[9..7]) | (ex6_sel_fpscr_v.replicate(3) & f_scr_ex6_fpscr_rd_dat_dfp[3..1]))
    ex6_frac_misc_35_33 <= ((_ex6_frac_misc_35_33_30 | (ex6_logexp_v.replicate(3) & f_gst_ex6_logexp_fract[2..0])) | (ex6_divsqrt_v.replicate(3) & f_dsq_ex6_divsqrt_fract[35..33]))
    _ex6_frac_misc_51_36_31 = ((ex6_sel_est_v.replicate(16) & f_tbl_ex6_est_frac[25..10]) | (ex6_logexp_v.replicate(16) & f_gst_ex6_logexp_fract[18..3]))
    ex6_frac_misc_51_36 <= (_ex6_frac_misc_51_36_31 | (ex6_divsqrt_v.replicate(16) & f_dsq_ex6_divsqrt_fract[51..36]))
    ex6_frac_misc_52_52 <= (((ex6_sel_est_v & f_tbl_ex6_est_frac[26]) | (ex6_logexp_v & f_gst_ex6_logexp_fract[19])) | (ex6_divsqrt_v & f_dsq_ex6_divsqrt_fract[52]))
    ex6_frac_misc <= cat(
      ex6_frac_misc_52_52, ex6_frac_misc_51_36, ex6_frac_misc_35_33, ex6_frac_misc_32_32,
      ex6_frac_misc_31_26, ex6_frac_misc_25_0
    )
    _ex6_frac_p0_32_0_32 = (ex6_to_integer.replicate(33) & cat((f_nrm_ex6_res[21] & (~ex6_word)), ex6_to_int_data_31_11, ex6_to_int_data_10_0))
    ex6_frac_p0_32_0 <= (((ex6_p0_sel_dflt.replicate(33) & f_nrm_ex6_res[32..0]) | _ex6_frac_p0_32_0_32) | cat(ex6_frac_misc_32_32, ex6_frac_misc_31_26, ex6_frac_misc_25_0))
    _ex6_frac_p0_50_33_33 = ((ex6_p0_sel_dflt.replicate(18) & f_nrm_ex6_res[50..33]) | (ex6_to_integer.replicate(18) & (f_nrm_ex6_res[39..22] & (~ex6_word).replicate(18))))
    _ex6_frac_p0_50_33_34 = ((ex6_sel_est_v.replicate(15) & f_tbl_ex6_est_frac[24..10]) | (ex6_logexp_v.replicate(15) & f_gst_ex6_logexp_fract[17..3]))
    _ex6_frac_p0_50_33_35 = cat(
      (_ex6_frac_p0_50_33_34 | (ex6_divsqrt_v.replicate(15) & f_dsq_ex6_divsqrt_fract[50..36])),
      ex6_frac_misc_35_33
    )
    ex6_frac_p0_50_33 <= (_ex6_frac_p0_50_33_33 | _ex6_frac_p0_50_33_35)
    _ex6_frac_p0_51_51_36 = (((ex6_sel_est_v & f_tbl_ex6_est_frac[25]) | (ex6_logexp_v & f_gst_ex6_logexp_fract[18])) | (ex6_divsqrt_v & f_dsq_ex6_divsqrt_fract[51]))
    _ex6_frac_p0_51_51_37 = (((ex6_p0_sel_dflt & f_nrm_ex6_res[51]) | (ex6_to_integer & ex6_to_int_data_51_51)) | _ex6_frac_p0_51_51_36)
    ex6_frac_p0_51_51 <= (_ex6_frac_p0_51_51_37 | ex6_quiet)
    ex6_frac_p0_52_52 <= (((ex6_p0_sel_dflt & f_nrm_ex6_res[52]) | (ex6_to_integer & ex6_to_int_imp)) | ex6_frac_misc_52_52)
    ex6_frac_p0 <= cat(ex6_frac_p0_52_52, ex6_frac_p0_51_51, ex6_frac_p0_50_33, ex6_frac_p0_32_0)
    _ex6_frac_px_28_0_38 = ((ex6_p0_sel_dflt.replicate(29) & f_nrm_ex6_res[28..0]) | (ex6_to_integer.replicate(29) & cat(ex6_to_int_data_31_11[17..0], ex6_to_int_data_10_0)))
    _ex6_frac_px_28_0_39 = (ex6_sel_up_dp_b.replicate(29) & (_ex6_frac_px_28_0_38 | cat(ex6_frac_misc_31_26[2..0], ex6_frac_misc_25_0)))
    _ex6_frac_px_28_0_40 = (f_nrm_ex6_res[28..1] ^ cat(ex6_frac_c_27_21, ex6_frac_c_20_13, ex6_frac_c_12_5, ex6_frac_c_4_0))
    ex6_frac_px_28_0 <= (_ex6_frac_px_28_0_39 | (ex6_sel_up_dp.replicate(29) & cat(_ex6_frac_px_28_0_40, ex6_frac_p1_0_0)))
    _ex6_frac_px_52_29_41 = (ex6_to_integer.replicate(4) & cat((f_nrm_ex6_res[21] & (~ex6_word)), ex6_to_int_data_31_11[20..18]))
    _ex6_frac_px_52_29_42 = (((ex6_p0_sel_dflt.replicate(4) & f_nrm_ex6_res[32..29]) | _ex6_frac_px_52_29_41) | cat(ex6_frac_misc_32_32, ex6_frac_misc_31_26[5..3]))
    _ex6_frac_px_52_29_43 = (ex6_sel_up_b.replicate(24) & cat(ex6_frac_p0_52_52, ex6_frac_p0_51_51, ex6_frac_p0_50_33, _ex6_frac_px_52_29_42))
    _ex6_frac_px_52_29_44 = cat(
      (_ex6_frac_p1_51_1_27 & ex6_frac_g_5_5.replicate(6)), ex6_frac_c_44_37, ex6_frac_c_36_29,
      ex6_frac_c_28_28
    )
    _ex6_frac_px_52_29_45 = (ex6_sel_up.replicate(24) & cat(ex6_frac_p1_52_52, (f_nrm_ex6_res[51..29] ^ _ex6_frac_px_52_29_44)))
    ex6_frac_px_52_29 <= (_ex6_frac_px_52_29_43 | _ex6_frac_px_52_29_45)
    ex6_frac_px <= cat(ex6_frac_px_52_29, ex6_frac_px_28_0)
    ex6_frac_k_28_0 <= ex6_k_max_intmax_nsp.replicate(29)
    ex6_frac_k_50_32 <= (ex6_k_max_intmax & (~ex6_word)).replicate(19)
    ex6_frac_k_51_51 <= (ex6_k_max_intmax_nan | ex6_word)
    ex6_frac_k_52_52 <= (ex6_k_notzer | ex6_word)
    ex6_frac_k <= cat(
      ex6_frac_k_52_52, ex6_frac_k_51_51, ex6_frac_k_50_32, ex6_k_max_intsgn, ex6_k_max_intmax,
      ex6_k_max_intmax, ex6_frac_k_28_0
    )
    _ex6_res_frac_51_0_46 = cat(
      ex6_frac_k_51_51, ex6_frac_k_50_32, ex6_k_max_intsgn, ex6_k_max_intmax, ex6_k_max_intmax,
      ex6_frac_k_28_0
    )
    _ex6_res_frac_51_0_47 = ((ex6_sel_up_b.replicate(23) & cat(ex6_frac_p0_51_51, ex6_frac_p0_50_33, _ex6_frac_px_52_29_42)) | (ex6_sel_up.replicate(23) & (f_nrm_ex6_res[51..29] ^ _ex6_frac_px_52_29_44)))
    ex6_res_frac_51_0 <= ((_ex6_res_frac_51_0_46 & ex6_res_sel_k_f.replicate(52)) | (cat(_ex6_res_frac_51_0_47, ex6_frac_px_28_0) & (~ex6_res_sel_k_f).replicate(52)))
    ex6_res_frac_52_52 <= ((ex6_frac_k_52_52 & ex6_res_sel_k_f) | (((ex6_sel_up_b & ex6_frac_p0_52_52) | (ex6_sel_up & ex6_frac_p1_52_52)) & (~ex6_res_sel_k_f)))
    ex6_res_frac <= cat(ex6_res_frac_52_52, ex6_res_frac_51_0)
    _ex6_expo_k_0_0_48 = ((((ex6_k_inf_nan_zer | f_pic_ex6_k_int_maxpos) | ex6_k_zero) | f_pic_ex6_k_int_maxneg) | ex6_word)
    ex6_expo_k_0_0 <= (_ex6_expo_k_0_0_48 | f_pic_ex6_k_one)
    ex6_expo_k_1_1 <= (((ex6_k_inf_nan_max | f_pic_ex6_k_int_maxpos) | ex6_word) | f_pic_ex6_k_one)
    ex6_expo_k_2_2 <= (((ex6_k_inf_nan_max | f_pic_ex6_k_int_maxpos) | ex6_word) | f_pic_ex6_k_one)
    ex6_expo_k_3_3 <= (((ex6_k_inf_nan_max | f_pic_ex6_k_int_maxpos) | ex6_word) | f_pic_ex6_k_one)
    ex6_expo_k_4_4 <= (((ex6_k_inf_nan_max | f_pic_ex6_k_int_maxpos) | ex6_word) | f_pic_ex6_k_one)
    ex6_expo_k_5_5 <= (((ex6_k_inf_nan_max | f_pic_ex6_k_int_maxpos) | ex6_word) | f_pic_ex6_k_one)
    ex6_expo_k_6_6 <= (((ex6_k_inf_nan_max | f_pic_ex6_k_int_maxpos) | ex6_word) | f_pic_ex6_k_one)
    ex6_expo_k_7_7 <= ((((ex6_k_inf_nan_maxdp | f_pic_ex6_k_int_maxpos) | ex6_k_zer_sp) | ex6_word) | f_pic_ex6_k_one)
    ex6_expo_k_8_8 <= ((((ex6_k_inf_nan_maxdp | f_pic_ex6_k_int_maxpos) | ex6_k_zer_sp) | ex6_word) | f_pic_ex6_k_one)
    ex6_expo_k_9_9 <= ((((ex6_k_inf_nan_maxdp | f_pic_ex6_k_int_maxpos) | ex6_k_zer_sp) | ex6_word) | f_pic_ex6_k_one)
    ex6_expo_k_10_10 <= ((ex6_k_inf_nan_max | f_pic_ex6_k_int_maxpos) | ex6_word)
    ex6_expo_k <= cat(
      lit(0, width: 1), lit(0, width: 1), ex6_expo_k_10_10, ex6_expo_k_9_9, ex6_expo_k_8_8,
      ex6_expo_k_7_7, ex6_expo_k_6_6, ex6_expo_k_5_5, ex6_expo_k_4_4, ex6_expo_k_3_3, ex6_expo_k_2_2,
      ex6_expo_k_1_1, ex6_expo_k_0_0
    )
    ex6_expo_p0kx_0_0 <= ex6_expo_p0k[0]
    ex6_expo_p0kx_5_1 <= ex6_expo_p0k[5..1]
    _ex6_expo_p0kx_12_6_49 = (cat(lit(0, width: 1), lit(0, width: 1), f_eov_ex6_expo_p0_ue1oe1) & ex6_sel_p0_joke.replicate(7))
    ex6_expo_p0kx_12_6 <= ((ex6_expo_p0k[12..6] & (~ex6_sel_p0_joke).replicate(7)) | _ex6_expo_p0kx_12_6_49)
    ex6_expo_p0kx <= cat(ex6_expo_p0kx_12_6, ex6_expo_p0kx_5_1, ex6_expo_p0kx_0_0)
    ex6_expo_p1kx_0_0 <= ex6_expo_p1k[0]
    ex6_expo_p1kx_5_1 <= ex6_expo_p1k[5..1]
    _ex6_expo_p1kx_12_6_50 = (cat(lit(0, width: 1), lit(0, width: 1), f_eov_ex6_expo_p1_ue1oe1) & ex6_sel_p1_joke.replicate(7))
    ex6_expo_p1kx_12_6 <= ((ex6_expo_p1k[12..6] & (~ex6_sel_p1_joke).replicate(7)) | _ex6_expo_p1kx_12_6_50)
    ex6_expo_p1kx <= cat(ex6_expo_p1kx_12_6, ex6_expo_p1kx_5_1, ex6_expo_p1kx_0_0)
    ex6_res_expo_0_0 <= (((ex6_expo_p0kx_0_0 & (~ex6_res_sel_p1_e)) | ((~ex6_res_sel_p1_e) & ex6_res_clip_e)) | (ex6_expo_p1kx_0_0 & ex6_res_sel_p1_e))
    ex6_res_expo_1_1 <= (((ex6_expo_p0k[1] & (~ex6_res_sel_p1_e)) & (~ex6_res_clip_e)) | (ex6_expo_p1k[1] & ex6_res_sel_p1_e))
    ex6_res_expo_2_2 <= (((ex6_expo_p0k[2] & (~ex6_res_sel_p1_e)) & (~ex6_res_clip_e)) | (ex6_expo_p1k[2] & ex6_res_sel_p1_e))
    ex6_res_expo_3_3 <= (((ex6_expo_p0k[3] & (~ex6_res_sel_p1_e)) & (~ex6_res_clip_e)) | (ex6_expo_p1k[3] & ex6_res_sel_p1_e))
    ex6_res_expo_4_4 <= (((ex6_expo_p0k[4] & (~ex6_res_sel_p1_e)) & (~ex6_res_clip_e)) | (ex6_expo_p1k[4] & ex6_res_sel_p1_e))
    ex6_res_expo_5_5 <= (((ex6_expo_p0k[5] & (~ex6_res_sel_p1_e)) & (~ex6_res_clip_e)) | (ex6_expo_p1k[5] & ex6_res_sel_p1_e))
    _ex6_res_expo_6_6_51 = (((ex6_expo_p0k[6] & (~ex6_sel_p0_joke)) | (f_eov_ex6_expo_p0_ue1oe1[0] & ex6_sel_p0_joke)) & (~ex6_res_sel_p1_e))
    _ex6_res_expo_6_6_52 = (((ex6_expo_p1k[6] & (~ex6_sel_p1_joke)) | (f_eov_ex6_expo_p1_ue1oe1[0] & ex6_sel_p1_joke)) & ex6_res_sel_p1_e)
    ex6_res_expo_6_6 <= ((_ex6_res_expo_6_6_51 & (~ex6_res_clip_e)) | _ex6_res_expo_6_6_52)
    _ex6_res_expo_7_7_53 = (((ex6_expo_p0k[7] & (~ex6_sel_p0_joke)) | (f_eov_ex6_expo_p0_ue1oe1[1] & ex6_sel_p0_joke)) & (~ex6_res_sel_p1_e))
    _ex6_res_expo_7_7_54 = ((_ex6_res_expo_7_7_53 & (~ex6_res_clip_e)) | ((ex6_sp & (~ex6_res_sel_p1_e)) & ex6_res_clip_e))
    _ex6_res_expo_7_7_55 = (((ex6_expo_p1k[7] & (~ex6_sel_p1_joke)) | (f_eov_ex6_expo_p1_ue1oe1[1] & ex6_sel_p1_joke)) & ex6_res_sel_p1_e)
    ex6_res_expo_7_7 <= (_ex6_res_expo_7_7_54 | _ex6_res_expo_7_7_55)
    _ex6_res_expo_8_8_56 = (((ex6_expo_p0k[8] & (~ex6_sel_p0_joke)) | (f_eov_ex6_expo_p0_ue1oe1[2] & ex6_sel_p0_joke)) & (~ex6_res_sel_p1_e))
    _ex6_res_expo_8_8_57 = ((_ex6_res_expo_8_8_56 & (~ex6_res_clip_e)) | ((ex6_sp & (~ex6_res_sel_p1_e)) & ex6_res_clip_e))
    _ex6_res_expo_8_8_58 = (((ex6_expo_p1k[8] & (~ex6_sel_p1_joke)) | (f_eov_ex6_expo_p1_ue1oe1[2] & ex6_sel_p1_joke)) & ex6_res_sel_p1_e)
    ex6_res_expo_8_8 <= (_ex6_res_expo_8_8_57 | _ex6_res_expo_8_8_58)
    _ex6_res_expo_9_9_59 = (((ex6_expo_p0k[9] & (~ex6_sel_p0_joke)) | (f_eov_ex6_expo_p0_ue1oe1[3] & ex6_sel_p0_joke)) & (~ex6_res_sel_p1_e))
    _ex6_res_expo_9_9_60 = ((_ex6_res_expo_9_9_59 & (~ex6_res_clip_e)) | ((ex6_sp & (~ex6_res_sel_p1_e)) & ex6_res_clip_e))
    _ex6_res_expo_9_9_61 = (((ex6_expo_p1k[9] & (~ex6_sel_p1_joke)) | (f_eov_ex6_expo_p1_ue1oe1[3] & ex6_sel_p1_joke)) & ex6_res_sel_p1_e)
    ex6_res_expo_9_9 <= (_ex6_res_expo_9_9_60 | _ex6_res_expo_9_9_61)
    _ex6_res_expo_10_10_62 = (((ex6_expo_p0k[10] & (~ex6_sel_p0_joke)) | (f_eov_ex6_expo_p0_ue1oe1[4] & ex6_sel_p0_joke)) & (~ex6_res_sel_p1_e))
    _ex6_res_expo_10_10_63 = (((ex6_expo_p1k[10] & (~ex6_sel_p1_joke)) | (f_eov_ex6_expo_p1_ue1oe1[4] & ex6_sel_p1_joke)) & ex6_res_sel_p1_e)
    ex6_res_expo_10_10 <= ((_ex6_res_expo_10_10_62 & (~ex6_res_clip_e)) | _ex6_res_expo_10_10_63)
    _ex6_res_expo_11_11_64 = (((ex6_expo_p0k[11] & (~ex6_sel_p0_joke)) | (lit(0, width: 1) & ex6_sel_p0_joke)) & (~ex6_res_sel_p1_e))
    _ex6_res_expo_11_11_65 = (((ex6_expo_p1k[11] & (~ex6_sel_p1_joke)) | (lit(0, width: 1) & ex6_sel_p1_joke)) & ex6_res_sel_p1_e)
    ex6_res_expo_11_11 <= ((_ex6_res_expo_11_11_64 & (~ex6_res_clip_e)) | _ex6_res_expo_11_11_65)
    _ex6_res_expo_12_12_66 = (((ex6_expo_p0k[12] & (~ex6_sel_p0_joke)) | (lit(0, width: 1) & ex6_sel_p0_joke)) & (~ex6_res_sel_p1_e))
    _ex6_res_expo_12_12_67 = (((ex6_expo_p1k[12] & (~ex6_sel_p1_joke)) | (lit(0, width: 1) & ex6_sel_p1_joke)) & ex6_res_sel_p1_e)
    ex6_res_expo_12_12 <= ((_ex6_res_expo_12_12_66 & (~ex6_res_clip_e)) | _ex6_res_expo_12_12_67)
    ex6_res_expo <= cat(
      ex6_res_expo_12_12, ex6_res_expo_11_11, ex6_res_expo_10_10, ex6_res_expo_9_9, ex6_res_expo_8_8,
      ex6_res_expo_7_7, ex6_res_expo_6_6, ex6_res_expo_5_5, ex6_res_expo_4_4, ex6_res_expo_3_3,
      ex6_res_expo_2_2, ex6_res_expo_1_1, ex6_res_expo_0_0
    )
    act_spare_unused_0_0 <= act_lat_dout[0]
    act_spare_unused_1_1 <= act_lat_dout[3]
    act_spare_unused_2_2 <= act_lat_dout[4]
    act_spare_unused <= cat(act_spare_unused_2_2, act_spare_unused_1_1, act_spare_unused_0_0)
  end
end
