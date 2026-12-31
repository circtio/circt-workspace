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
# // bias  127     0_0000_0111_1111
# // bias 1023     0_0011_1111_1111 infinity=> 0_0111_1111_1111 2047
# // bias 2047     0_0111_1111_1111 infinity=> 0_1111_1111_1111 4095
# // bias 4095     0_1111_1111_1111 infinity=> 1_1111_1111_1111 8191

# dev/verilog/work/fu_fmt.v:39 (fixed configuration)
class FuFmt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_fmt"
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
  input :f_fmt_si
  output :f_fmt_so
  input :ex1_act
  input :ex2_act
  input :f_dcd_ex2_perr_force_c
  input :f_dcd_ex2_perr_fsel_ovrd
  input :f_pic_ex2_ftdiv
  output :f_fmt_ex3_be_den
  input :f_byp_fmt_ex2_a_sign
  input :f_byp_fmt_ex2_c_sign
  input :f_byp_fmt_ex2_b_sign
  input :f_byp_fmt_ex2_a_expo, width: 13
  input :f_byp_fmt_ex2_c_expo, width: 13
  input :f_byp_fmt_ex2_b_expo, width: 13
  input :f_byp_fmt_ex2_a_frac, width: 53
  input :f_byp_fmt_ex2_c_frac, width: 53
  input :f_byp_fmt_ex2_b_frac, width: 53
  input :f_dcd_ex1_aop_valid
  input :f_dcd_ex1_cop_valid
  input :f_dcd_ex1_bop_valid
  input :f_dcd_ex1_from_integer_b
  input :f_dcd_ex1_fsel_b
  input :f_dcd_ex1_force_pass_b
  input :f_dcd_ex1_sp
  input :f_pic_ex2_flush_en_sp
  input :f_pic_ex2_flush_en_dp
  input :f_pic_ex2_nj_deni
  input :f_dcd_ex1_uc_end
  input :f_dcd_ex1_uc_mid
  input :f_dcd_ex1_uc_special
  input :f_dcd_ex1_sgncpy_b
  input :f_dcd_ex2_divsqrt_v
  output :f_fmt_ex3_lu_den_recip
  output :f_fmt_ex3_lu_den_rsqrto
  output :f_fmt_ex2_bop_byt, width: 8
  output :f_fmt_ex2_a_zero
  output :f_fmt_ex2_a_zero_dsq
  output :f_fmt_ex2_a_expo_max
  output :f_fmt_ex2_a_expo_max_dsq
  output :f_fmt_ex2_a_frac_zero
  output :f_fmt_ex2_a_frac_msb
  output :f_fmt_ex2_c_zero
  output :f_fmt_ex2_c_expo_max
  output :f_fmt_ex2_c_frac_zero
  output :f_fmt_ex2_c_frac_msb
  output :f_fmt_ex2_b_zero
  output :f_fmt_ex2_b_zero_dsq
  output :f_fmt_ex2_b_expo_max
  output :f_fmt_ex2_b_expo_max_dsq
  output :f_fmt_ex2_b_frac_zero
  output :f_fmt_ex2_b_frac_msb
  output :f_fmt_ex2_b_imp
  output :f_fmt_ex2_b_frac_z32
  output :f_fmt_ex2_prod_zero
  output :f_fmt_ex2_pass_sel
  output :f_fmt_ex2_sp_invalid
  output :f_fmt_ex2_bexpu_le126
  output :f_fmt_ex2_gt126
  output :f_fmt_ex2_ge128
  output :f_fmt_ex2_inf_and_beyond_sp
  output :f_mad_ex3_uc_a_expo_den
  output :f_mad_ex3_uc_a_expo_den_sp
  output :f_ex3_b_den_flush
  output :f_fmt_ex3_fsel_bsel
  output :f_fmt_ex3_pass_sign
  output :f_fmt_ex3_pass_msb
  output :f_fmt_ex2_b_frac, width: 19
  output :f_fmt_ex2_b_sign_gst
  output :f_fmt_ex2_b_expo_gst_b, width: 13
  output :f_fmt_ex2_a_sign_div
  output :f_fmt_ex2_a_expo_div_b, width: 13
  output :f_fmt_ex2_a_frac_div, width: 52
  output :f_fmt_ex2_b_sign_div
  output :f_fmt_ex2_b_expo_div_b, width: 13
  output :f_fmt_ex2_b_frac_div, width: 52
  input :f_fpr_ex2_a_par, width: 8
  input :f_fpr_ex2_c_par, width: 8
  input :f_fpr_ex2_b_par, width: 8
  output :f_mad_ex3_a_parity_check
  output :f_mad_ex3_c_parity_check
  output :f_mad_ex3_b_parity_check
  output :f_fmt_ex3_ae_ge_54
  output :f_fmt_ex3_be_ge_54
  output :f_fmt_ex3_be_ge_2
  output :f_fmt_ex3_be_ge_2044
  output :f_fmt_ex3_tdiv_rng_chk
  output :f_fmt_ex3_pass_frac, width: 53

  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :sg_0
  wire :spare_unused, width: 4
  wire :act_si, width: 7
  wire :act_so, width: 7
  wire :ex2_ctl_si, width: 9
  wire :ex2_ctl_so, width: 9
  wire :ex3_pass_si, width: 80
  wire :ex3_pass_so, width: 80
  wire :ex3_pass_frac, width: 53
  wire :ex2_from_integer
  wire :ex2_fsel
  wire :ex2_force_pass
  wire :ex2_a_sign
  wire :ex2_c_sign
  wire :ex2_b_sign
  wire :ex3_fsel_bsel
  wire :ex3_pass_sign
  wire :ex2_a_frac, width: 53
  wire :ex2_c_frac, width: 53
  wire :ex2_b_frac, width: 53
  wire :ex2_pass_frac_ac, width: 53
  wire :ex2_pass_frac, width: 53
  wire :ex2_a_frac_msb
  wire :ex2_a_expo_min
  wire :ex2_a_expo_max
  wire :ex2_a_expo_max_dsq
  wire :ex2_a_frac_zero
  wire :ex2_c_frac_msb
  wire :ex2_c_expo_min
  wire :ex2_c_expo_max
  wire :ex2_c_frac_zero
  wire :ex2_b_frac_msb
  wire :ex2_b_expo_min
  wire :ex2_b_expo_max
  wire :ex2_b_expo_max_dsq
  wire :ex2_b_frac_zero
  wire :ex2_b_frac_z32
  wire :ex2_a_nan
  wire :ex2_c_nan
  wire :ex2_b_nan
  wire :ex2_nan_pass
  wire :ex2_pass_sel
  wire :ex2_fsel_cif
  wire :ex2_fsel_bsel
  wire :ex2_mux_a_sel
  wire :ex2_mux_c_sel
  wire :ex2_pass_sign_ac
  wire :ex2_pass_sign
  wire :ex2_a_expo, width: 13
  wire :ex2_b_expo, width: 13
  wire :ex2_c_expo, width: 13
  wire :ex2_a_expo_b, width: 13
  wire :ex2_c_expo_b, width: 13
  wire :ex2_b_expo_b, width: 13
  wire :ex1_aop_valid_b
  wire :ex1_cop_valid_b
  wire :ex1_bop_valid_b
  wire :ex2_aop_valid
  wire :ex2_cop_valid
  wire :ex2_bop_valid
  wire :ex2_a_zero
  wire :ex2_c_zero
  wire :ex2_b_zero
  wire :ex2_a_zero_x
  wire :ex2_c_zero_x
  wire :ex2_b_zero_x
  wire :ex2_a_sp_expo_ok_1
  wire :ex2_c_sp_expo_ok_1
  wire :ex2_b_sp_expo_ok_1
  wire :ex2_a_sp_expo_ok_2
  wire :ex2_c_sp_expo_ok_2
  wire :ex2_b_sp_expo_ok_2
  wire :ex2_a_sp_expo_ok_3
  wire :ex2_c_sp_expo_ok_3
  wire :ex2_b_sp_expo_ok_3
  wire :ex2_a_sp_expo_ok_4
  wire :ex2_c_sp_expo_ok_4
  wire :ex2_b_sp_expo_ok_4
  wire :ex3_pass_dp, width: 53
  wire :ex2_from_integer_b
  wire :ex2_fsel_b
  wire :ex2_aop_valid_b
  wire :ex2_cop_valid_b
  wire :ex2_bop_valid_b
  wire :ex2_b_den_flush
  wire :ex2_b_den_sp
  wire :ex2_b_den_dp
  wire :ex2_a_den_sp
  wire :ex2_be_den
  wire :ex3_be_den
  wire :ex3_b_den_flush
  wire :ex2_a_den_flush
  wire :ex2_a_den_sp_ftdiv
  wire :ex2_a_den_dp
  wire :ex2_lu_den_part
  wire :ex2_lu_den_recip
  wire :ex2_lu_den_rsqrto
  wire :ex3_lu_den_recip
  wire :ex3_lu_den_rsqrto
  wire :ex2_recip_lo
  wire :ex2_rsqrt_lo
  wire :ex2_bfrac_eq_126
  wire :ex2_bfrac_126_nz
  wire :ex2_bexpo_ge897_hi
  wire :ex2_bexpo_ge897_mid1
  wire :ex2_bexpo_ge897_mid2
  wire :ex2_bexpo_ge897_lo
  wire :ex2_bexpo_ge897
  wire :ex2_bexpu_eq6
  wire :ex2_bexpu_ge7
  wire :ex2_bexpu_ge7_lo
  wire :ex2_bexpu_ge7_mid
  wire :ex2_a_sp
  wire :ex2_c_sp
  wire :ex2_b_sp
  wire :ex2_b_frac_zero_sp
  wire :ex2_b_frac_zero_dp
  wire :ex2_a_denz
  wire :ex2_c_denz
  wire :ex2_b_denz
  wire :ex2_a_frac_chop, width: 53
  wire :ex2_c_frac_chop, width: 53
  wire :ex2_b_frac_chop, width: 53
  wire :ex1_sgncpy
  wire :ex2_sgncpy
  wire :ex2_uc_mid
  wire :ex1_force_pass
  wire :ex1_uc_end_nspec
  wire :ex1_uc_end_spec
  wire :ex2_uc_end_nspec
  wire :ex2_uc_a_expo_den
  wire :ex3_uc_a_expo_den
  wire :ex2_uc_a_expo_den_sp
  wire :ex3_uc_a_expo_den_sp
  wire :ex2_a_expo_ltx381_sp
  wire :ex2_a_expo_ltx381
  wire :ex2_a_expo_00xx_xxxx_xxxx
  wire :ex2_a_expo_xx11_1xxx_xxxx
  wire :ex2_a_expo_xxxx_x000_0000
  wire :ex2_c_expo_ltx381_sp
  wire :ex2_c_expo_ltx381
  wire :ex2_c_expo_00xx_xxxx_xxxx
  wire :ex2_c_expo_xx11_1xxx_xxxx
  wire :ex2_c_expo_xxxx_x000_0000
  wire :ex2_b_expo_ltx381_sp
  wire :ex2_b_expo_ltx381
  wire :ex2_b_expo_00xx_xxxx_xxxx
  wire :ex2_b_expo_xx11_1xxx_xxxx
  wire :ex2_b_expo_xxxx_x000_0000
  wire :ex2_a_expo_ltx36A_sp
  wire :ex2_b_expo_ltx36A_sp
  wire :ex2_a_sp_inf_alias_tail
  wire :ex2_c_sp_inf_alias_tail
  wire :ex2_b_sp_inf_alias_tail
  wire :ex3_a_party_chick
  wire :ex3_c_party_chick
  wire :ex3_b_party_chick
  wire :ex2_a_party_chick
  wire :ex2_c_party_chick
  wire :ex2_b_party_chick
  wire :ex2_a_party, width: 8
  wire :ex2_c_party, width: 8
  wire :ex2_b_party, width: 8
  wire :ex2_b_expo_ge1151
  wire :ex2_ae_234567
  wire :ex2_ae_89
  wire :ex2_ae_abc
  wire :ex2_ae_ge_54
  wire :ex3_ae_ge_54
  wire :ex2_be_234567
  wire :ex2_be_89
  wire :ex2_be_abc
  wire :ex2_be_ge_54
  wire :ex3_be_ge_54
  wire :ex2_be_ge_2
  wire :ex3_be_ge_2
  wire :ex2_be_or_23456789abc
  wire :ex2_be_ge_2044
  wire :ex3_be_ge_2044
  wire :ex2_be_and_3456789ab
  wire :ex2_aembex_car_b, width: 13
  wire :ex2_aembey_car_b, width: 13
  wire :ex2_aembex_sum_b, width: 13
  wire :ex2_aembey_sum_b, width: 13
  wire :ex2_aembex_g1, width: 11
  wire :ex2_aembey_g1, width: 11
  wire :ex2_aembex_t1, width: 11
  wire :ex2_aembey_t1, width: 11
  wire :ex2_aembex_g2, width: 6
  wire :ex2_aembey_g2, width: 6
  wire :ex2_aembex_t2, width: 5
  wire :ex2_aembey_t2, width: 5
  wire :ex2_aembex_g4, width: 3
  wire :ex2_aembey_g4, width: 3
  wire :ex2_aembex_t4, width: 2
  wire :ex2_aembey_t4, width: 2
  wire :ex3_aembex_g4, width: 3
  wire :ex3_aembey_g4, width: 3
  wire :ex3_aembex_t4, width: 2
  wire :ex3_aembey_t4, width: 2
  wire :ex3_aembex_g8, width: 2
  wire :ex3_aembey_g8, width: 2
  wire :ex3_aembex_t8
  wire :ex3_aembey_t8
  wire :ex3_aembex_c2
  wire :ex3_aembey_c2
  wire :ex2_aembex_sgn
  wire :ex2_aembey_sgn
  wire :ex3_aembex_sgn
  wire :ex3_aembey_sgn
  wire :ex3_aembex_res_sgn
  wire :ex3_aembey_res_sgn
  wire :unused
  wire :ex2_divsqrt
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_din, width: 7
  wire :act_lat_dout, width: 7
  wire :ex2_ctl_lat_d_mode
  wire :ex2_ctl_lat_delay_lclkr
  wire :ex2_ctl_lat_mpw1_b
  wire :ex2_ctl_lat_din, width: 9
  wire :ex2_ctl_lat_dout, width: 9
  wire :ex3_pass_lat_d_mode
  wire :ex3_pass_lat_delay_lclkr
  wire :ex3_pass_lat_mpw1_b
  wire :ex3_pass_lat_din, width: 80
  wire :ex3_pass_lat_dout, width: 80
  wire :ex2_a_frac_chop_28_0, width: 29
  wire :ex2_a_frac_chop_52_29, width: 24
  wire :ex2_c_frac_chop_28_0, width: 29
  wire :ex2_c_frac_chop_52_29, width: 24
  wire :ex2_b_frac_chop_28_0, width: 29
  wire :ex2_b_frac_chop_52_29, width: 24
  wire :ex2_a_party_0_0
  wire :ex2_a_party_1_1
  wire :ex2_a_party_2_2
  wire :ex2_a_party_3_3
  wire :ex2_a_party_4_4
  wire :ex2_a_party_5_5
  wire :ex2_a_party_6_6
  wire :ex2_a_party_7_7
  wire :ex2_c_party_0_0
  wire :ex2_c_party_1_1
  wire :ex2_c_party_2_2
  wire :ex2_c_party_3_3
  wire :ex2_c_party_4_4
  wire :ex2_c_party_5_5
  wire :ex2_c_party_6_6
  wire :ex2_c_party_7_7
  wire :ex2_b_party_0_0
  wire :ex2_b_party_1_1
  wire :ex2_b_party_2_2
  wire :ex2_b_party_3_3
  wire :ex2_b_party_4_4
  wire :ex2_b_party_5_5
  wire :ex2_b_party_6_6
  wire :ex2_b_party_7_7
  wire :ex2_aembex_car_b_0_0
  wire :ex2_aembex_car_b_1_1
  wire :ex2_aembex_car_b_2_2
  wire :ex2_aembex_car_b_3_3
  wire :ex2_aembex_car_b_4_4
  wire :ex2_aembex_car_b_5_5
  wire :ex2_aembex_car_b_6_6
  wire :ex2_aembex_car_b_7_7
  wire :ex2_aembex_car_b_8_8
  wire :ex2_aembex_car_b_9_9
  wire :ex2_aembex_car_b_10_10
  wire :ex2_aembex_car_b_11_11
  wire :ex2_aembex_car_b_12_12
  wire :ex2_aembex_sum_b_0_0
  wire :ex2_aembex_sum_b_1_1
  wire :ex2_aembex_sum_b_2_2
  wire :ex2_aembex_sum_b_3_3
  wire :ex2_aembex_sum_b_4_4
  wire :ex2_aembex_sum_b_5_5
  wire :ex2_aembex_sum_b_6_6
  wire :ex2_aembex_sum_b_7_7
  wire :ex2_aembex_sum_b_8_8
  wire :ex2_aembex_sum_b_9_9
  wire :ex2_aembex_sum_b_10_10
  wire :ex2_aembex_sum_b_11_11
  wire :ex2_aembex_sum_b_12_12
  wire :ex2_aembex_g2_0_0
  wire :ex2_aembex_g2_1_1
  wire :ex2_aembex_g2_2_2
  wire :ex2_aembex_g2_3_3
  wire :ex2_aembex_g2_4_4
  wire :ex2_aembex_g2_5_5
  wire :ex2_aembex_t2_0_0
  wire :ex2_aembex_t2_1_1
  wire :ex2_aembex_t2_2_2
  wire :ex2_aembex_t2_3_3
  wire :ex2_aembex_t2_4_4
  wire :ex2_aembex_g4_0_0
  wire :ex2_aembex_g4_1_1
  wire :ex2_aembex_g4_2_2
  wire :ex2_aembex_t4_0_0
  wire :ex2_aembex_t4_1_1
  wire :ex2_aembey_car_b_0_0
  wire :ex2_aembey_car_b_1_1
  wire :ex2_aembey_car_b_2_2
  wire :ex2_aembey_car_b_3_3
  wire :ex2_aembey_car_b_4_4
  wire :ex2_aembey_car_b_5_5
  wire :ex2_aembey_car_b_6_6
  wire :ex2_aembey_car_b_7_7
  wire :ex2_aembey_car_b_8_8
  wire :ex2_aembey_car_b_9_9
  wire :ex2_aembey_car_b_10_10
  wire :ex2_aembey_car_b_11_11
  wire :ex2_aembey_car_b_12_12
  wire :ex2_aembey_sum_b_0_0
  wire :ex2_aembey_sum_b_1_1
  wire :ex2_aembey_sum_b_2_2
  wire :ex2_aembey_sum_b_3_3
  wire :ex2_aembey_sum_b_4_4
  wire :ex2_aembey_sum_b_5_5
  wire :ex2_aembey_sum_b_6_6
  wire :ex2_aembey_sum_b_7_7
  wire :ex2_aembey_sum_b_8_8
  wire :ex2_aembey_sum_b_9_9
  wire :ex2_aembey_sum_b_10_10
  wire :ex2_aembey_sum_b_11_11
  wire :ex2_aembey_sum_b_12_12
  wire :ex2_aembey_g2_0_0
  wire :ex2_aembey_g2_1_1
  wire :ex2_aembey_g2_2_2
  wire :ex2_aembey_g2_3_3
  wire :ex2_aembey_g2_4_4
  wire :ex2_aembey_g2_5_5
  wire :ex2_aembey_t2_0_0
  wire :ex2_aembey_t2_1_1
  wire :ex2_aembey_t2_2_2
  wire :ex2_aembey_t2_3_3
  wire :ex2_aembey_t2_4_4
  wire :ex2_aembey_g4_0_0
  wire :ex2_aembey_g4_1_1
  wire :ex2_aembey_g4_2_2
  wire :ex2_aembey_t4_0_0
  wire :ex2_aembey_t4_1_1
  wire :ex3_aembex_g8_0_0
  wire :ex3_aembex_g8_1_1
  wire :ex3_aembey_g8_0_0
  wire :ex3_aembey_g8_1_1
  wire :spare_unused_0_0
  wire :spare_unused_1_1
  wire :spare_unused_2_2
  wire :spare_unused_3_3
  wire :ex3_aembey_g4_0_0
  wire :ex3_aembey_g4_1_1
  wire :ex3_aembey_g4_2_2
  wire :ex3_aembey_t4_0_0
  wire :ex3_aembey_t4_1_1
  wire :ex3_aembex_g4_0_0
  wire :ex3_aembex_g4_1_1
  wire :ex3_aembex_g4_2_2
  wire :ex3_aembex_t4_0_0
  wire :ex3_aembex_t4_1_1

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

  instance :act_lat, TriRlmregP276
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

  instance :ex2_ctl_lat, TriRlmregP284
  port :vdd => [:ex2_ctl_lat, :vd]
  port :gnd => [:ex2_ctl_lat, :gd]
  port :clk => [:ex2_ctl_lat, :clk]
  port :rst => [:ex2_ctl_lat, :rst]
  port :ex1_act => [:ex2_ctl_lat, :act]
  port :force_t => [:ex2_ctl_lat, :force_t]
  port :thold_0_b => [:ex2_ctl_lat, :thold_b]
  port :ex2_ctl_lat_d_mode => [:ex2_ctl_lat, :d_mode]
  port :sg_0 => [:ex2_ctl_lat, :sg]
  port :ex2_ctl_lat_delay_lclkr => [:ex2_ctl_lat, :delay_lclkr]
  port :ex2_ctl_lat_mpw1_b => [:ex2_ctl_lat, :mpw1_b]
  port :mpw2_b => [:ex2_ctl_lat, :mpw2_b]
  port :ex2_ctl_si => [:ex2_ctl_lat, :scin]
  port :ex2_ctl_lat_din => [:ex2_ctl_lat, :din]
  port [:ex2_ctl_lat, :scout] => :ex2_ctl_so
  port [:ex2_ctl_lat, :dout] => :ex2_ctl_lat_dout

  instance :ex3_pass_lat, TriRlmregP397
  port :vdd => [:ex3_pass_lat, :vd]
  port :gnd => [:ex3_pass_lat, :gd]
  port :clk => [:ex3_pass_lat, :clk]
  port :rst => [:ex3_pass_lat, :rst]
  port :ex2_act => [:ex3_pass_lat, :act]
  port :force_t => [:ex3_pass_lat, :force_t]
  port :thold_0_b => [:ex3_pass_lat, :thold_b]
  port :ex3_pass_lat_d_mode => [:ex3_pass_lat, :d_mode]
  port :sg_0 => [:ex3_pass_lat, :sg]
  port :ex3_pass_lat_delay_lclkr => [:ex3_pass_lat, :delay_lclkr]
  port :ex3_pass_lat_mpw1_b => [:ex3_pass_lat, :mpw1_b]
  port :mpw2_b => [:ex3_pass_lat, :mpw2_b]
  port :ex3_pass_si => [:ex3_pass_lat, :scin]
  port :ex3_pass_lat_din => [:ex3_pass_lat, :din]
  port [:ex3_pass_lat, :scout] => :ex3_pass_so
  port [:ex3_pass_lat, :dout] => :ex3_pass_lat_dout

  behavior do
    _unused_1 = ((((ex2_aembex_car_b_12_12 | ex2_aembex_sum_b_0_0) | ex2_aembex_t1[0]) | ex2_aembey_car_b_12_12) | ex2_aembey_sum_b_0_0)
    unused <= (_unused_1 | ex2_aembey_t1[0])
    ex1_aop_valid_b <= (~f_dcd_ex1_aop_valid)
    ex1_cop_valid_b <= (~f_dcd_ex1_cop_valid)
    ex1_bop_valid_b <= (~f_dcd_ex1_bop_valid)
    ex2_a_frac <= f_byp_fmt_ex2_a_frac
    ex2_c_frac <= f_byp_fmt_ex2_c_frac
    ex2_b_frac <= f_byp_fmt_ex2_b_frac
    ex2_a_sign <= f_byp_fmt_ex2_a_sign
    ex2_c_sign <= f_byp_fmt_ex2_c_sign
    ex2_b_sign <= f_byp_fmt_ex2_b_sign
    ex2_a_expo <= f_byp_fmt_ex2_a_expo
    ex2_c_expo <= f_byp_fmt_ex2_c_expo
    ex2_b_expo <= f_byp_fmt_ex2_b_expo
    ex2_a_expo_b <= (~ex2_a_expo)
    ex2_c_expo_b <= (~ex2_c_expo)
    ex2_b_expo_b <= (~ex2_b_expo)
    f_fmt_ex2_b_sign_gst <= ex2_b_sign
    ex1_sgncpy <= (~f_dcd_ex1_sgncpy_b)
    ex1_uc_end_nspec <= (f_dcd_ex1_uc_end & (~f_dcd_ex1_uc_special))
    ex1_uc_end_spec <= (f_dcd_ex1_uc_end & f_dcd_ex1_uc_special)
    ex1_force_pass <= ((~f_dcd_ex1_force_pass_b) | ex1_uc_end_spec)
    ex2_from_integer <= (~ex2_from_integer_b)
    ex2_fsel <= (~ex2_fsel_b)
    ex2_aop_valid <= (~ex2_aop_valid_b)
    ex2_cop_valid <= (~ex2_cop_valid_b)
    ex2_bop_valid <= (~ex2_bop_valid_b)
    f_fmt_ex2_bop_byt <= ex2_b_frac[7..0]
    f_fmt_ex2_b_expo_gst_b <= (~ex2_b_expo)
    ex2_bexpo_ge897_hi <= ((~ex2_b_expo[12]) & ex2_b_frac[52])
    ex2_bexpo_ge897_mid1 <= (ex2_b_expo[11] | ex2_b_expo[10])
    ex2_bexpo_ge897_mid2 <= ((ex2_b_expo[9] & ex2_b_expo[8]) & ex2_b_expo[7])
    _ex2_bexpo_ge897_lo_2 = (((((ex2_b_expo[6] | ex2_b_expo[5]) | ex2_b_expo[4]) | ex2_b_expo[3]) | ex2_b_expo[2]) | ex2_b_expo[1])
    ex2_bexpo_ge897_lo <= (_ex2_bexpo_ge897_lo_2 | ex2_b_expo[0])
    ex2_bexpo_ge897 <= ((ex2_bexpo_ge897_hi & ex2_bexpo_ge897_mid1) | ((ex2_bexpo_ge897_hi & ex2_bexpo_ge897_mid2) & ex2_bexpo_ge897_lo))
    _ex2_bexpu_ge7_mid_3 = (((((ex2_b_expo[9] | ex2_b_expo[8]) | ex2_b_expo[7]) | ex2_b_expo[6]) | ex2_b_expo[5]) | ex2_b_expo[4])
    ex2_bexpu_ge7_mid <= (_ex2_bexpu_ge7_mid_3 | ex2_b_expo[3])
    ex2_bexpu_ge7_lo <= (ex2_b_expo[2] & ex2_b_expo[1])
    _ex2_bexpu_ge7_4 = (((~ex2_b_expo[12]) & ex2_b_expo[11]) | (((~ex2_b_expo[12]) & ex2_b_expo[10]) & ex2_bexpu_ge7_mid))
    ex2_bexpu_ge7 <= (_ex2_bexpu_ge7_4 | (((~ex2_b_expo[12]) & ex2_b_expo[10]) & ex2_bexpu_ge7_lo))
    _ex2_bexpu_eq6_5 = (((((~ex2_b_expo[12]) & (~ex2_b_expo[11])) & ex2_b_expo[10]) & (~ex2_b_expo[9])) & (~ex2_b_expo[8]))
    _ex2_bexpu_eq6_6 = ((((_ex2_bexpu_eq6_5 & (~ex2_b_expo[7])) & (~ex2_b_expo[6])) & (~ex2_b_expo[5])) & (~ex2_b_expo[4]))
    ex2_bexpu_eq6 <= ((((_ex2_bexpu_eq6_6 & (~ex2_b_expo[3])) & ex2_b_expo[2]) & (~ex2_b_expo[1])) & ex2_b_expo[0])
    f_fmt_ex2_bexpu_le126 <= (~ex2_bexpo_ge897)
    f_fmt_ex2_gt126 <= (ex2_bexpu_ge7 | ((ex2_bexpu_eq6 & ex2_bfrac_eq_126) & ex2_bfrac_126_nz))
    f_fmt_ex2_ge128 <= ex2_bexpu_ge7
    _ex2_b_expo_ge1151_7 = ((ex2_b_expo_b[12] & (~ex2_b_expo_b[11])) | ((ex2_b_expo_b[12] & (~ex2_b_expo_b[10])) & (~ex2_b_expo_b[9])))
    _ex2_b_expo_ge1151_8 = ((_ex2_b_expo_ge1151_7 | ((ex2_b_expo_b[12] & (~ex2_b_expo_b[10])) & (~ex2_b_expo_b[8]))) | ((ex2_b_expo_b[12] & (~ex2_b_expo_b[10])) & (~ex2_b_expo_b[7])))
    _ex2_b_expo_ge1151_9 = ((((ex2_b_expo_b[12] & (~ex2_b_expo_b[10])) & (~ex2_b_expo_b[6])) & (~ex2_b_expo_b[5])) & (~ex2_b_expo_b[4]))
    _ex2_b_expo_ge1151_10 = ((((_ex2_b_expo_ge1151_9 & (~ex2_b_expo_b[3])) & (~ex2_b_expo_b[2])) & (~ex2_b_expo_b[1])) & (~ex2_b_expo_b[0]))
    ex2_b_expo_ge1151 <= (_ex2_b_expo_ge1151_8 | _ex2_b_expo_ge1151_10)
    f_fmt_ex2_inf_and_beyond_sp <= (ex2_b_expo_max | ex2_b_expo_ge1151)
    ex2_bfrac_eq_126 <= (((((ex2_b_frac[52] & ex2_b_frac[51]) & ex2_b_frac[50]) & ex2_b_frac[49]) & ex2_b_frac[48]) & ex2_b_frac[47])
    _ex2_bfrac_126_nz_11 = (((((ex2_b_frac[46] | ex2_b_frac[45]) | ex2_b_frac[44]) | ex2_b_frac[43]) | ex2_b_frac[42]) | ex2_b_frac[41])
    _ex2_bfrac_126_nz_12 = ((((_ex2_bfrac_126_nz_11 | ex2_b_frac[40]) | ex2_b_frac[39]) | ex2_b_frac[38]) | ex2_b_frac[37])
    _ex2_bfrac_126_nz_13 = ((((_ex2_bfrac_126_nz_12 | ex2_b_frac[36]) | ex2_b_frac[35]) | ex2_b_frac[34]) | ex2_b_frac[33])
    ex2_bfrac_126_nz <= ((((_ex2_bfrac_126_nz_13 | ex2_b_frac[32]) | ex2_b_frac[31]) | ex2_b_frac[30]) | ex2_b_frac[29])
    ex2_a_frac_msb <= ex2_a_frac[51]
    ex2_c_frac_msb <= ex2_c_frac[51]
    ex2_b_frac_msb <= ex2_b_frac[51]
    ex2_a_expo_min <= (~ex2_a_frac[52])
    ex2_c_expo_min <= (~ex2_c_frac[52])
    ex2_b_expo_min <= (~ex2_b_frac[52])
    _ex2_a_expo_max_14 = ((((ex2_a_expo_b[12] & ex2_a_expo_b[11]) & (~ex2_a_expo_b[10])) & (~ex2_a_expo_b[9])) & (~ex2_a_expo_b[8]))
    _ex2_a_expo_max_15 = ((((_ex2_a_expo_max_14 & (~ex2_a_expo_b[7])) & (~ex2_a_expo_b[6])) & (~ex2_a_expo_b[5])) & (~ex2_a_expo_b[4]))
    ex2_a_expo_max <= ((((_ex2_a_expo_max_15 & (~ex2_a_expo_b[3])) & (~ex2_a_expo_b[2])) & (~ex2_a_expo_b[1])) & (~ex2_a_expo_b[0]))
    _ex2_c_expo_max_16 = ((((ex2_c_expo_b[12] & ex2_c_expo_b[11]) & (~ex2_c_expo_b[10])) & (~ex2_c_expo_b[9])) & (~ex2_c_expo_b[8]))
    _ex2_c_expo_max_17 = ((((_ex2_c_expo_max_16 & (~ex2_c_expo_b[7])) & (~ex2_c_expo_b[6])) & (~ex2_c_expo_b[5])) & (~ex2_c_expo_b[4]))
    ex2_c_expo_max <= ((((_ex2_c_expo_max_17 & (~ex2_c_expo_b[3])) & (~ex2_c_expo_b[2])) & (~ex2_c_expo_b[1])) & (~ex2_c_expo_b[0]))
    _ex2_b_expo_max_18 = ((((ex2_b_expo_b[12] & ex2_b_expo_b[11]) & (~ex2_b_expo_b[10])) & (~ex2_b_expo_b[9])) & (~ex2_b_expo_b[8]))
    _ex2_b_expo_max_19 = ((((_ex2_b_expo_max_18 & (~ex2_b_expo_b[7])) & (~ex2_b_expo_b[6])) & (~ex2_b_expo_b[5])) & (~ex2_b_expo_b[4]))
    ex2_b_expo_max <= ((((_ex2_b_expo_max_19 & (~ex2_b_expo_b[3])) & (~ex2_b_expo_b[2])) & (~ex2_b_expo_b[1])) & (~ex2_b_expo_b[0]))
    _ex2_a_frac_zero_20 = (((((~ex2_a_frac[51]) & (~ex2_a_frac[50])) & (~ex2_a_frac[49])) & (~ex2_a_frac[48])) & (~ex2_a_frac[47]))
    _ex2_a_frac_zero_21 = ((((_ex2_a_frac_zero_20 & (~ex2_a_frac[46])) & (~ex2_a_frac[45])) & (~ex2_a_frac[44])) & (~ex2_a_frac[43]))
    _ex2_a_frac_zero_22 = ((((_ex2_a_frac_zero_21 & (~ex2_a_frac[42])) & (~ex2_a_frac[41])) & (~ex2_a_frac[40])) & (~ex2_a_frac[39]))
    _ex2_a_frac_zero_23 = ((((_ex2_a_frac_zero_22 & (~ex2_a_frac[38])) & (~ex2_a_frac[37])) & (~ex2_a_frac[36])) & (~ex2_a_frac[35]))
    _ex2_a_frac_zero_24 = ((((_ex2_a_frac_zero_23 & (~ex2_a_frac[34])) & (~ex2_a_frac[33])) & (~ex2_a_frac[32])) & (~ex2_a_frac[31]))
    _ex2_a_frac_zero_25 = ((((_ex2_a_frac_zero_24 & (~ex2_a_frac[30])) & (~ex2_a_frac[29])) & (~ex2_a_frac[28])) & (~ex2_a_frac[27]))
    _ex2_a_frac_zero_26 = ((((_ex2_a_frac_zero_25 & (~ex2_a_frac[26])) & (~ex2_a_frac[25])) & (~ex2_a_frac[24])) & (~ex2_a_frac[23]))
    _ex2_a_frac_zero_27 = ((((_ex2_a_frac_zero_26 & (~ex2_a_frac[22])) & (~ex2_a_frac[21])) & (~ex2_a_frac[20])) & (~ex2_a_frac[19]))
    _ex2_a_frac_zero_28 = ((((_ex2_a_frac_zero_27 & (~ex2_a_frac[18])) & (~ex2_a_frac[17])) & (~ex2_a_frac[16])) & (~ex2_a_frac[15]))
    _ex2_a_frac_zero_29 = ((((_ex2_a_frac_zero_28 & (~ex2_a_frac[14])) & (~ex2_a_frac[13])) & (~ex2_a_frac[12])) & (~ex2_a_frac[11]))
    _ex2_a_frac_zero_30 = ((((_ex2_a_frac_zero_29 & (~ex2_a_frac[10])) & (~ex2_a_frac[9])) & (~ex2_a_frac[8])) & (~ex2_a_frac[7]))
    _ex2_a_frac_zero_31 = ((((_ex2_a_frac_zero_30 & (~ex2_a_frac[6])) & (~ex2_a_frac[5])) & (~ex2_a_frac[4])) & (~ex2_a_frac[3]))
    ex2_a_frac_zero <= (((_ex2_a_frac_zero_31 & (~ex2_a_frac[2])) & (~ex2_a_frac[1])) & (~ex2_a_frac[0]))
    _ex2_c_frac_zero_32 = (((((~ex2_c_frac[51]) & (~ex2_c_frac[50])) & (~ex2_c_frac[49])) & (~ex2_c_frac[48])) & (~ex2_c_frac[47]))
    _ex2_c_frac_zero_33 = ((((_ex2_c_frac_zero_32 & (~ex2_c_frac[46])) & (~ex2_c_frac[45])) & (~ex2_c_frac[44])) & (~ex2_c_frac[43]))
    _ex2_c_frac_zero_34 = ((((_ex2_c_frac_zero_33 & (~ex2_c_frac[42])) & (~ex2_c_frac[41])) & (~ex2_c_frac[40])) & (~ex2_c_frac[39]))
    _ex2_c_frac_zero_35 = ((((_ex2_c_frac_zero_34 & (~ex2_c_frac[38])) & (~ex2_c_frac[37])) & (~ex2_c_frac[36])) & (~ex2_c_frac[35]))
    _ex2_c_frac_zero_36 = ((((_ex2_c_frac_zero_35 & (~ex2_c_frac[34])) & (~ex2_c_frac[33])) & (~ex2_c_frac[32])) & (~ex2_c_frac[31]))
    _ex2_c_frac_zero_37 = ((((_ex2_c_frac_zero_36 & (~ex2_c_frac[30])) & (~ex2_c_frac[29])) & (~ex2_c_frac[28])) & (~ex2_c_frac[27]))
    _ex2_c_frac_zero_38 = ((((_ex2_c_frac_zero_37 & (~ex2_c_frac[26])) & (~ex2_c_frac[25])) & (~ex2_c_frac[24])) & (~ex2_c_frac[23]))
    _ex2_c_frac_zero_39 = ((((_ex2_c_frac_zero_38 & (~ex2_c_frac[22])) & (~ex2_c_frac[21])) & (~ex2_c_frac[20])) & (~ex2_c_frac[19]))
    _ex2_c_frac_zero_40 = ((((_ex2_c_frac_zero_39 & (~ex2_c_frac[18])) & (~ex2_c_frac[17])) & (~ex2_c_frac[16])) & (~ex2_c_frac[15]))
    _ex2_c_frac_zero_41 = ((((_ex2_c_frac_zero_40 & (~ex2_c_frac[14])) & (~ex2_c_frac[13])) & (~ex2_c_frac[12])) & (~ex2_c_frac[11]))
    _ex2_c_frac_zero_42 = ((((_ex2_c_frac_zero_41 & (~ex2_c_frac[10])) & (~ex2_c_frac[9])) & (~ex2_c_frac[8])) & (~ex2_c_frac[7]))
    _ex2_c_frac_zero_43 = ((((_ex2_c_frac_zero_42 & (~ex2_c_frac[6])) & (~ex2_c_frac[5])) & (~ex2_c_frac[4])) & (~ex2_c_frac[3]))
    ex2_c_frac_zero <= (((_ex2_c_frac_zero_43 & (~ex2_c_frac[2])) & (~ex2_c_frac[1])) & (~ex2_c_frac[0]))
    _ex2_b_frac_zero_sp_44 = (((((~ex2_b_frac[51]) & (~ex2_b_frac[50])) & (~ex2_b_frac[49])) & (~ex2_b_frac[48])) & (~ex2_b_frac[47]))
    _ex2_b_frac_zero_sp_45 = ((((_ex2_b_frac_zero_sp_44 & (~ex2_b_frac[46])) & (~ex2_b_frac[45])) & (~ex2_b_frac[44])) & (~ex2_b_frac[43]))
    _ex2_b_frac_zero_sp_46 = ((((_ex2_b_frac_zero_sp_45 & (~ex2_b_frac[42])) & (~ex2_b_frac[41])) & (~ex2_b_frac[40])) & (~ex2_b_frac[39]))
    _ex2_b_frac_zero_sp_47 = ((((_ex2_b_frac_zero_sp_46 & (~ex2_b_frac[38])) & (~ex2_b_frac[37])) & (~ex2_b_frac[36])) & (~ex2_b_frac[35]))
    _ex2_b_frac_zero_sp_48 = ((((_ex2_b_frac_zero_sp_47 & (~ex2_b_frac[34])) & (~ex2_b_frac[33])) & (~ex2_b_frac[32])) & (~ex2_b_frac[31]))
    ex2_b_frac_zero_sp <= ((_ex2_b_frac_zero_sp_48 & (~ex2_b_frac[30])) & (~ex2_b_frac[29]))
    ex2_b_frac_zero <= (ex2_b_frac_zero_sp & ex2_b_frac_zero_dp)
    _ex2_b_frac_z32_49 = (((((~ex2_b_frac[28]) & (~ex2_b_frac[27])) & (~ex2_b_frac[26])) & (~ex2_b_frac[25])) & (~ex2_b_frac[24]))
    ex2_b_frac_z32 <= (((_ex2_b_frac_z32_49 & (~ex2_b_frac[23])) & (~ex2_b_frac[22])) & (~ex2_b_frac[21]))
    f_fmt_ex2_b_frac_z32 <= (ex2_b_frac_zero_sp & ex2_b_frac_z32)
    _ex2_b_frac_zero_dp_50 = ((((ex2_b_frac_z32 & (~ex2_b_frac[20])) & (~ex2_b_frac[19])) & (~ex2_b_frac[18])) & (~ex2_b_frac[17]))
    _ex2_b_frac_zero_dp_51 = ((((_ex2_b_frac_zero_dp_50 & (~ex2_b_frac[16])) & (~ex2_b_frac[15])) & (~ex2_b_frac[14])) & (~ex2_b_frac[13]))
    _ex2_b_frac_zero_dp_52 = ((((_ex2_b_frac_zero_dp_51 & (~ex2_b_frac[12])) & (~ex2_b_frac[11])) & (~ex2_b_frac[10])) & (~ex2_b_frac[9]))
    _ex2_b_frac_zero_dp_53 = ((((_ex2_b_frac_zero_dp_52 & (~ex2_b_frac[8])) & (~ex2_b_frac[7])) & (~ex2_b_frac[6])) & (~ex2_b_frac[5]))
    _ex2_b_frac_zero_dp_54 = ((((_ex2_b_frac_zero_dp_53 & (~ex2_b_frac[4])) & (~ex2_b_frac[3])) & (~ex2_b_frac[2])) & (~ex2_b_frac[1]))
    ex2_b_frac_zero_dp <= (_ex2_b_frac_zero_dp_54 & (~ex2_b_frac[0]))
    f_fmt_ex2_b_frac <= ex2_b_frac[51..33]
    f_fmt_ex2_a_sign_div <= ex2_a_sign
    f_fmt_ex2_a_expo_div_b <= (~ex2_a_expo)
    f_fmt_ex2_a_frac_div <= ex2_a_frac[51..0]
    f_fmt_ex2_b_sign_div <= ex2_b_sign
    f_fmt_ex2_b_expo_div_b <= (~ex2_b_expo)
    f_fmt_ex2_b_frac_div <= ex2_b_frac[51..0]
    ex2_a_denz <= (((~ex2_a_frac[52]) | ex2_a_expo_ltx381_sp) & f_pic_ex2_nj_deni)
    ex2_c_denz <= (((~ex2_c_frac[52]) | ex2_c_expo_ltx381_sp) & f_pic_ex2_nj_deni)
    ex2_b_denz <= ((((~ex2_b_frac[52]) | ex2_b_expo_ltx381_sp) & f_pic_ex2_nj_deni) & (~ex2_from_integer))
    ex2_a_zero_x <= (ex2_a_denz | (ex2_a_expo_min & ex2_a_frac_zero))
    ex2_c_zero_x <= (ex2_c_denz | (ex2_c_expo_min & ex2_c_frac_zero))
    ex2_b_zero_x <= ((ex2_b_denz | (ex2_b_expo_min & ex2_b_frac_zero)) & ((~ex2_from_integer) | (~ex2_b_sign)))
    ex2_divsqrt <= f_dcd_ex2_divsqrt_v
    ex2_b_den_flush <= (((ex2_b_den_sp | ex2_b_den_dp) | ex2_a_den_sp_ftdiv) | (ex2_divsqrt & (ex2_a_den_dp | ex2_a_den_sp)))
    _ex2_a_den_sp_ftdiv_55 = ((((f_pic_ex2_ftdiv & ex2_aop_valid) & ex2_a_expo_min) & (~ex2_a_frac_zero)) & (~f_pic_ex2_nj_deni))
    ex2_a_den_sp_ftdiv <= (_ex2_a_den_sp_ftdiv_55 & ex2_a_expo[8])
    _ex2_b_den_dp_56 = ((((f_pic_ex2_flush_en_dp & ex2_bop_valid) & ex2_b_expo_min) & (~ex2_b_frac_zero)) & (~f_pic_ex2_nj_deni))
    ex2_b_den_dp <= (_ex2_b_den_dp_56 & (~ex2_b_expo[8]))
    _ex2_b_den_sp_57 = ((((f_pic_ex2_flush_en_sp & ex2_bop_valid) & ex2_b_expo_min) & (~ex2_b_frac_zero)) & (~(f_pic_ex2_nj_deni & (~ex2_from_integer))))
    ex2_b_den_sp <= (_ex2_b_den_sp_57 & ex2_b_expo[8])
    ex2_a_den_flush <= (ex2_a_den_sp | ex2_a_den_dp)
    _ex2_a_den_dp_58 = ((((f_pic_ex2_flush_en_dp & ex2_aop_valid) & ex2_a_expo_min) & (~ex2_a_frac_zero)) & (~f_pic_ex2_nj_deni))
    ex2_a_den_dp <= (_ex2_a_den_dp_58 & (~ex2_a_expo[8]))
    _ex2_a_den_sp_59 = ((((f_pic_ex2_flush_en_sp & ex2_aop_valid) & ex2_a_expo_min) & (~ex2_a_frac_zero)) & (~(f_pic_ex2_nj_deni & (~ex2_from_integer))))
    ex2_a_den_sp <= (_ex2_a_den_sp_59 & ex2_a_expo[8])
    _ex2_lu_den_part_60 = (((((ex2_b_frac[51] & ex2_b_frac[50]) & ex2_b_frac[49]) & ex2_b_frac[48]) & ex2_b_frac[47]) & ex2_b_frac[46])
    _ex2_lu_den_part_61 = (((((_ex2_lu_den_part_60 & ex2_b_frac[45]) & ex2_b_frac[44]) & ex2_b_frac[43]) & ex2_b_frac[42]) & ex2_b_frac[41])
    ex2_lu_den_part <= (_ex2_lu_den_part_61 & ex2_b_frac[40])
    _ex2_recip_lo_62 = ((((ex2_b_frac[38] | ex2_b_frac[37]) | ex2_b_frac[36]) | ex2_b_frac[35]) | (ex2_b_frac[34] & ex2_b_frac[33]))
    ex2_recip_lo <= (_ex2_recip_lo_62 | (ex2_b_frac[34] & ex2_b_frac[32]))
    _ex2_rsqrt_lo_63 = ((((ex2_b_frac[39] | ex2_b_frac[38]) | ex2_b_frac[37]) | ex2_b_frac[36]) | (ex2_b_frac[35] & ex2_b_frac[34]))
    ex2_rsqrt_lo <= ((_ex2_rsqrt_lo_63 | (ex2_b_frac[35] & ex2_b_frac[33])) | ((ex2_b_frac[35] & ex2_b_frac[32]) & ex2_b_frac[31]))
    ex2_lu_den_recip <= ((ex2_lu_den_part & ex2_b_frac[39]) & ex2_recip_lo)
    ex2_lu_den_rsqrto <= (ex2_lu_den_part & ex2_rsqrt_lo)
    f_fmt_ex3_lu_den_recip <= ex3_lu_den_recip
    f_fmt_ex3_lu_den_rsqrto <= ex3_lu_den_rsqrto
    ex2_a_zero <= (ex2_aop_valid & ex2_a_zero_x)
    ex2_c_zero <= (ex2_cop_valid & ex2_c_zero_x)
    ex2_b_zero <= (ex2_bop_valid & ex2_b_zero_x)
    ex2_a_expo_ltx36A_sp <= (ex2_a_expo < lit(0x36a, width: 13))
    ex2_b_expo_ltx36A_sp <= (ex2_b_expo < lit(0x36a, width: 13))
    ex2_a_expo_max_dsq <= (ex2_a_expo > lit(0x47e, width: 13))
    ex2_b_expo_max_dsq <= (ex2_b_expo > lit(0x47e, width: 13))
    f_fmt_ex2_a_zero <= ex2_a_zero
    f_fmt_ex2_a_zero_dsq <= (((~ex2_a_frac[52]) | ex2_a_expo_ltx36A_sp) | (ex2_a_expo_min & ex2_a_frac_zero))
    f_fmt_ex2_a_expo_max <= (ex2_aop_valid & ex2_a_expo_max)
    f_fmt_ex2_a_expo_max_dsq <= ex2_a_expo_max_dsq
    f_fmt_ex2_a_frac_zero <= ex2_a_frac_zero
    f_fmt_ex2_a_frac_msb <= ex2_a_frac_msb
    f_fmt_ex2_c_zero <= ex2_c_zero
    f_fmt_ex2_c_expo_max <= (ex2_cop_valid & ex2_c_expo_max)
    f_fmt_ex2_c_frac_zero <= ex2_c_frac_zero
    f_fmt_ex2_c_frac_msb <= ex2_c_frac_msb
    f_fmt_ex2_b_zero <= ex2_b_zero
    f_fmt_ex2_b_zero_dsq <= (((~ex2_b_frac[52]) | ex2_b_expo_ltx36A_sp) | (ex2_b_expo_min & ex2_b_frac_zero))
    f_fmt_ex2_b_expo_max <= (ex2_bop_valid & ex2_b_expo_max)
    f_fmt_ex2_b_expo_max_dsq <= ex2_b_expo_max_dsq
    f_fmt_ex2_b_frac_zero <= ex2_b_frac_zero
    f_fmt_ex2_b_frac_msb <= ex2_b_frac_msb
    f_fmt_ex2_b_imp <= ex2_b_frac[52]
    f_fmt_ex2_prod_zero <= (ex2_a_zero | ex2_c_zero)
    _ex2_a_nan_64 = ((((ex2_a_expo_max & (~ex2_a_frac_zero)) & (~ex2_from_integer)) & (~ex2_sgncpy)) & (~ex2_uc_end_nspec))
    ex2_a_nan <= ((_ex2_a_nan_64 & (~ex2_uc_mid)) & (~f_dcd_ex2_perr_fsel_ovrd))
    _ex2_c_nan_65 = ((((ex2_c_expo_max & (~ex2_c_frac_zero)) & (~ex2_from_integer)) & (~ex2_fsel)) & (~ex2_uc_end_nspec))
    ex2_c_nan <= (_ex2_c_nan_65 & (~ex2_uc_mid))
    _ex2_b_nan_66 = ((((ex2_b_expo_max & (~ex2_b_frac_zero)) & (~ex2_from_integer)) & (~ex2_fsel)) & (~ex2_uc_end_nspec))
    ex2_b_nan <= (_ex2_b_nan_66 & (~ex2_uc_mid))
    ex2_nan_pass <= ((ex2_a_nan | ex2_c_nan) | ex2_b_nan)
    ex2_pass_sel <= ((ex2_nan_pass | ex2_fsel) | ex2_force_pass)
    f_fmt_ex2_pass_sel <= ex2_pass_sel
    _ex2_fsel_cif_67 = (((ex2_fsel & (~ex2_a_sign)) & (~f_dcd_ex2_perr_fsel_ovrd)) | ((ex2_fsel & ex2_a_zero) & (~f_dcd_ex2_perr_fsel_ovrd)))
    ex2_fsel_cif <= (_ex2_fsel_cif_67 | (f_dcd_ex2_perr_force_c & f_dcd_ex2_perr_fsel_ovrd))
    _ex2_be_den_68 = (((((~ex2_b_expo[11]) & (~ex2_b_expo[10])) & (~ex2_b_expo[9])) & (~ex2_b_expo[8])) & (~ex2_b_expo[7]))
    _ex2_be_den_69 = ((((_ex2_be_den_68 & (~ex2_b_expo[6])) & (~ex2_b_expo[5])) & (~ex2_b_expo[4])) & (~ex2_b_expo[3]))
    ex2_be_den <= (ex2_b_expo[12] | (((_ex2_be_den_69 & (~ex2_b_expo[2])) & (~ex2_b_expo[1])) & (~ex2_b_expo[0])))
    ex2_fsel_bsel <= (ex2_fsel & (ex2_a_nan | (~ex2_fsel_cif)))
    ex2_mux_a_sel <= (ex2_a_nan & (~ex2_fsel))
    ex2_mux_c_sel <= (((((~ex2_a_nan) & (~ex2_b_nan)) & ex2_c_nan) | (ex2_a_nan & (~ex2_fsel))) | (((~ex2_a_nan) & ex2_fsel) & ex2_fsel_cif))
    ex2_pass_sign_ac <= ((ex2_mux_a_sel & ex2_a_sign) | ((~ex2_mux_a_sel) & ex2_c_sign))
    ex2_pass_sign <= ((ex2_mux_c_sel & ex2_pass_sign_ac) | ((~ex2_mux_c_sel) & ex2_b_sign))
    ex2_a_expo_ltx381_sp <= (ex2_a_expo_ltx381 & ex2_a_sp)
    ex2_c_expo_ltx381_sp <= (ex2_c_expo_ltx381 & ex2_c_sp)
    ex2_b_expo_ltx381_sp <= (ex2_b_expo_ltx381 & ex2_b_sp)
    ex2_a_expo_ltx381 <= (((~ex2_a_expo_b[12]) | (ex2_a_expo_00xx_xxxx_xxxx & (~ex2_a_expo_xx11_1xxx_xxxx))) | ((ex2_a_expo_00xx_xxxx_xxxx & ex2_a_expo_xx11_1xxx_xxxx) & ex2_a_expo_xxxx_x000_0000))
    ex2_a_expo_00xx_xxxx_xxxx <= (ex2_a_expo_b[11] & ex2_a_expo_b[10])
    ex2_a_expo_xx11_1xxx_xxxx <= (((~ex2_a_expo_b[9]) & (~ex2_a_expo_b[8])) & (~ex2_a_expo_b[7]))
    _ex2_a_expo_xxxx_x000_0000_70 = (((((ex2_a_expo_b[6] & ex2_a_expo_b[5]) & ex2_a_expo_b[4]) & ex2_a_expo_b[3]) & ex2_a_expo_b[2]) & ex2_a_expo_b[1])
    ex2_a_expo_xxxx_x000_0000 <= (_ex2_a_expo_xxxx_x000_0000_70 & ex2_a_expo_b[0])
    ex2_c_expo_ltx381 <= (((~ex2_c_expo_b[12]) | (ex2_c_expo_00xx_xxxx_xxxx & (~ex2_c_expo_xx11_1xxx_xxxx))) | ((ex2_c_expo_00xx_xxxx_xxxx & ex2_c_expo_xx11_1xxx_xxxx) & ex2_c_expo_xxxx_x000_0000))
    ex2_c_expo_00xx_xxxx_xxxx <= (ex2_c_expo_b[11] & ex2_c_expo_b[10])
    ex2_c_expo_xx11_1xxx_xxxx <= (((~ex2_c_expo_b[9]) & (~ex2_c_expo_b[8])) & (~ex2_c_expo_b[7]))
    _ex2_c_expo_xxxx_x000_0000_71 = (((((ex2_c_expo_b[6] & ex2_c_expo_b[5]) & ex2_c_expo_b[4]) & ex2_c_expo_b[3]) & ex2_c_expo_b[2]) & ex2_c_expo_b[1])
    ex2_c_expo_xxxx_x000_0000 <= (_ex2_c_expo_xxxx_x000_0000_71 & ex2_c_expo_b[0])
    ex2_b_expo_ltx381 <= (((~ex2_b_expo_b[12]) | (ex2_b_expo_00xx_xxxx_xxxx & (~ex2_b_expo_xx11_1xxx_xxxx))) | ((ex2_b_expo_00xx_xxxx_xxxx & ex2_b_expo_xx11_1xxx_xxxx) & ex2_b_expo_xxxx_x000_0000))
    ex2_b_expo_00xx_xxxx_xxxx <= (ex2_b_expo_b[11] & ex2_b_expo_b[10])
    ex2_b_expo_xx11_1xxx_xxxx <= (((~ex2_b_expo_b[9]) & (~ex2_b_expo_b[8])) & (~ex2_b_expo_b[7]))
    _ex2_b_expo_xxxx_x000_0000_72 = (((((ex2_b_expo_b[6] & ex2_b_expo_b[5]) & ex2_b_expo_b[4]) & ex2_b_expo_b[3]) & ex2_b_expo_b[2]) & ex2_b_expo_b[1])
    ex2_b_expo_xxxx_x000_0000 <= (_ex2_b_expo_xxxx_x000_0000_72 & ex2_b_expo_b[0])
    ex2_pass_frac_ac <= ((ex2_mux_a_sel.replicate(53) & ex2_a_frac_chop) | ((~ex2_mux_a_sel).replicate(53) & ex2_c_frac_chop))
    ex2_pass_frac <= ((ex2_mux_c_sel.replicate(53) & ex2_pass_frac_ac) | ((~ex2_mux_c_sel).replicate(53) & ex2_b_frac_chop))
    _ex2_uc_a_expo_den_73 = ((((ex2_a_expo_b[11] & ex2_a_expo_b[10]) & ex2_a_expo_b[9]) & ex2_a_expo_b[8]) & ex2_a_expo_b[7])
    _ex2_uc_a_expo_den_74 = ((((_ex2_uc_a_expo_den_73 & ex2_a_expo_b[6]) & ex2_a_expo_b[5]) & ex2_a_expo_b[4]) & ex2_a_expo_b[3])
    ex2_uc_a_expo_den <= ((~ex2_a_expo_b[12]) | (((_ex2_uc_a_expo_den_74 & ex2_a_expo_b[2]) & ex2_a_expo_b[1]) & ex2_a_expo_b[0]))
    ex2_uc_a_expo_den_sp <= ex2_a_expo_ltx381
    _ex2_a_sp_inf_alias_tail_75 = (((((~ex2_a_expo_b[6]) & (~ex2_a_expo_b[5])) & (~ex2_a_expo_b[4])) & (~ex2_a_expo_b[3])) & (~ex2_a_expo_b[2]))
    ex2_a_sp_inf_alias_tail <= ((_ex2_a_sp_inf_alias_tail_75 & (~ex2_a_expo_b[1])) & (~ex2_a_expo_b[0]))
    _ex2_c_sp_inf_alias_tail_76 = (((((~ex2_c_expo_b[6]) & (~ex2_c_expo_b[5])) & (~ex2_c_expo_b[4])) & (~ex2_c_expo_b[3])) & (~ex2_c_expo_b[2]))
    ex2_c_sp_inf_alias_tail <= ((_ex2_c_sp_inf_alias_tail_76 & (~ex2_c_expo_b[1])) & (~ex2_c_expo_b[0]))
    _ex2_b_sp_inf_alias_tail_77 = (((((~ex2_b_expo_b[6]) & (~ex2_b_expo_b[5])) & (~ex2_b_expo_b[4])) & (~ex2_b_expo_b[3])) & (~ex2_b_expo_b[2]))
    ex2_b_sp_inf_alias_tail <= ((_ex2_b_sp_inf_alias_tail_77 & (~ex2_b_expo_b[1])) & (~ex2_b_expo_b[0]))
    _ex2_a_sp_expo_ok_1_78 = ((((ex2_a_expo_b[12] & ex2_a_expo_b[11]) & (~ex2_a_expo_b[10])) & ex2_a_expo_b[9]) & ex2_a_expo_b[8])
    ex2_a_sp_expo_ok_1 <= ((_ex2_a_sp_expo_ok_1_78 & ex2_a_expo_b[7]) & (~ex2_a_sp_inf_alias_tail))
    _ex2_c_sp_expo_ok_1_79 = ((((ex2_c_expo_b[12] & ex2_c_expo_b[11]) & (~ex2_c_expo_b[10])) & ex2_c_expo_b[9]) & ex2_c_expo_b[8])
    ex2_c_sp_expo_ok_1 <= ((_ex2_c_sp_expo_ok_1_79 & ex2_c_expo_b[7]) & (~ex2_c_sp_inf_alias_tail))
    _ex2_b_sp_expo_ok_1_80 = ((((ex2_b_expo_b[12] & ex2_b_expo_b[11]) & (~ex2_b_expo_b[10])) & ex2_b_expo_b[9]) & ex2_b_expo_b[8])
    ex2_b_sp_expo_ok_1 <= ((_ex2_b_sp_expo_ok_1_80 & ex2_b_expo_b[7]) & (~ex2_b_sp_inf_alias_tail))
    _ex2_a_sp_expo_ok_2_81 = ((((ex2_a_expo_b[12] & ex2_a_expo_b[11]) & ex2_a_expo_b[10]) & (~ex2_a_expo_b[9])) & (~ex2_a_expo_b[8]))
    ex2_a_sp_expo_ok_2 <= (_ex2_a_sp_expo_ok_2_81 & (~ex2_a_expo_b[7]))
    _ex2_c_sp_expo_ok_2_82 = ((((ex2_c_expo_b[12] & ex2_c_expo_b[11]) & ex2_c_expo_b[10]) & (~ex2_c_expo_b[9])) & (~ex2_c_expo_b[8]))
    ex2_c_sp_expo_ok_2 <= (_ex2_c_sp_expo_ok_2_82 & (~ex2_c_expo_b[7]))
    _ex2_b_sp_expo_ok_2_83 = ((((ex2_b_expo_b[12] & ex2_b_expo_b[11]) & ex2_b_expo_b[10]) & (~ex2_b_expo_b[9])) & (~ex2_b_expo_b[8]))
    ex2_b_sp_expo_ok_2 <= (_ex2_b_sp_expo_ok_2_83 & (~ex2_b_expo_b[7]))
    ex2_a_sp_expo_ok_3 <= ((((_ex2_a_sp_expo_ok_2_81 & ex2_a_expo_b[7]) & (~ex2_a_expo_b[6])) & (~ex2_a_expo_b[5])) & (~ex2_a_expo_b[4]))
    ex2_c_sp_expo_ok_3 <= ((((_ex2_c_sp_expo_ok_2_82 & ex2_c_expo_b[7]) & (~ex2_c_expo_b[6])) & (~ex2_c_expo_b[5])) & (~ex2_c_expo_b[4]))
    ex2_b_sp_expo_ok_3 <= ((((_ex2_b_sp_expo_ok_2_83 & ex2_b_expo_b[7]) & (~ex2_b_expo_b[6])) & (~ex2_b_expo_b[5])) & (~ex2_b_expo_b[4]))
    _ex2_a_sp_expo_ok_4_84 = ((((_ex2_a_sp_expo_ok_2_81 & ex2_a_expo_b[7]) & (~ex2_a_expo_b[6])) & (~ex2_a_expo_b[5])) & ex2_a_expo_b[4])
    ex2_a_sp_expo_ok_4 <= (_ex2_a_sp_expo_ok_4_84 & (((~ex2_a_expo_b[3]) & (~ex2_a_expo_b[2])) | ((~ex2_a_expo_b[3]) & (~ex2_a_expo_b[1]))))
    _ex2_c_sp_expo_ok_4_85 = ((((_ex2_c_sp_expo_ok_2_82 & ex2_c_expo_b[7]) & (~ex2_c_expo_b[6])) & (~ex2_c_expo_b[5])) & ex2_c_expo_b[4])
    ex2_c_sp_expo_ok_4 <= (_ex2_c_sp_expo_ok_4_85 & (((~ex2_c_expo_b[3]) & (~ex2_c_expo_b[2])) | ((~ex2_c_expo_b[3]) & (~ex2_c_expo_b[1]))))
    _ex2_b_sp_expo_ok_4_86 = ((((_ex2_b_sp_expo_ok_2_83 & ex2_b_expo_b[7]) & (~ex2_b_expo_b[6])) & (~ex2_b_expo_b[5])) & ex2_b_expo_b[4])
    ex2_b_sp_expo_ok_4 <= (_ex2_b_sp_expo_ok_4_86 & (((~ex2_b_expo_b[3]) & (~ex2_b_expo_b[2])) | ((~ex2_b_expo_b[3]) & (~ex2_b_expo_b[1]))))
    _f_fmt_ex2_sp_invalid_87 = ((((~ex2_a_sp_expo_ok_1) & (~ex2_a_sp_expo_ok_2)) & (~ex2_a_sp_expo_ok_3)) & (~ex2_a_sp_expo_ok_4))
    _f_fmt_ex2_sp_invalid_88 = ((((~ex2_c_sp_expo_ok_1) & (~ex2_c_sp_expo_ok_2)) & (~ex2_c_sp_expo_ok_3)) & (~ex2_c_sp_expo_ok_4))
    _f_fmt_ex2_sp_invalid_89 = (((_f_fmt_ex2_sp_invalid_87 & (~ex2_a_expo_max)) & (~ex2_a_zero_x)) | ((_f_fmt_ex2_sp_invalid_88 & (~ex2_c_expo_max)) & (~ex2_c_zero_x)))
    _f_fmt_ex2_sp_invalid_90 = ((((~ex2_b_sp_expo_ok_1) & (~ex2_b_sp_expo_ok_2)) & (~ex2_b_sp_expo_ok_3)) & (~ex2_b_sp_expo_ok_4))
    f_fmt_ex2_sp_invalid <= (_f_fmt_ex2_sp_invalid_89 | ((_f_fmt_ex2_sp_invalid_90 & (~ex2_b_expo_max)) & (~ex2_b_zero_x)))
    _ex2_a_party_chick_91 = (((ex2_a_party_7_7 ^ f_fpr_ex2_a_par[7]) | (ex2_a_party_6_6 ^ f_fpr_ex2_a_par[6])) | (ex2_a_party_5_5 ^ f_fpr_ex2_a_par[5]))
    _ex2_a_party_chick_92 = ((_ex2_a_party_chick_91 | (ex2_a_party_4_4 ^ f_fpr_ex2_a_par[4])) | (ex2_a_party_3_3 ^ f_fpr_ex2_a_par[3]))
    _ex2_a_party_chick_93 = ((_ex2_a_party_chick_92 | (ex2_a_party_2_2 ^ f_fpr_ex2_a_par[2])) | (ex2_a_party_1_1 ^ f_fpr_ex2_a_par[1]))
    ex2_a_party_chick <= (_ex2_a_party_chick_93 | (ex2_a_party_0_0 ^ f_fpr_ex2_a_par[0]))
    _ex2_c_party_chick_94 = (((ex2_c_party_7_7 ^ f_fpr_ex2_c_par[7]) | (ex2_c_party_6_6 ^ f_fpr_ex2_c_par[6])) | (ex2_c_party_5_5 ^ f_fpr_ex2_c_par[5]))
    _ex2_c_party_chick_95 = ((_ex2_c_party_chick_94 | (ex2_c_party_4_4 ^ f_fpr_ex2_c_par[4])) | (ex2_c_party_3_3 ^ f_fpr_ex2_c_par[3]))
    _ex2_c_party_chick_96 = ((_ex2_c_party_chick_95 | (ex2_c_party_2_2 ^ f_fpr_ex2_c_par[2])) | (ex2_c_party_1_1 ^ f_fpr_ex2_c_par[1]))
    ex2_c_party_chick <= (_ex2_c_party_chick_96 | (ex2_c_party_0_0 ^ f_fpr_ex2_c_par[0]))
    _ex2_b_party_chick_97 = (((ex2_b_party_7_7 ^ f_fpr_ex2_b_par[7]) | (ex2_b_party_6_6 ^ f_fpr_ex2_b_par[6])) | (ex2_b_party_5_5 ^ f_fpr_ex2_b_par[5]))
    _ex2_b_party_chick_98 = ((_ex2_b_party_chick_97 | (ex2_b_party_4_4 ^ f_fpr_ex2_b_par[4])) | (ex2_b_party_3_3 ^ f_fpr_ex2_b_par[3]))
    _ex2_b_party_chick_99 = ((_ex2_b_party_chick_98 | (ex2_b_party_2_2 ^ f_fpr_ex2_b_par[2])) | (ex2_b_party_1_1 ^ f_fpr_ex2_b_par[1]))
    ex2_b_party_chick <= (_ex2_b_party_chick_99 | (ex2_b_party_0_0 ^ f_fpr_ex2_b_par[0]))
    ex2_ae_234567 <= (((((ex2_a_expo[11] | ex2_a_expo[10]) | ex2_a_expo[9]) | ex2_a_expo[8]) | ex2_a_expo[7]) | ex2_a_expo[6])
    ex2_ae_89 <= (ex2_a_expo[5] & ex2_a_expo[4])
    ex2_ae_abc <= (ex2_a_expo[3] | (ex2_a_expo[2] & ex2_a_expo[1]))
    ex2_ae_ge_54 <= (((~ex2_a_expo[12]) & ex2_ae_234567) | (((~ex2_a_expo[12]) & ex2_ae_89) & ex2_ae_abc))
    ex2_be_234567 <= (((((ex2_b_expo[11] | ex2_b_expo[10]) | ex2_b_expo[9]) | ex2_b_expo[8]) | ex2_b_expo[7]) | ex2_b_expo[6])
    ex2_be_89 <= (ex2_b_expo[5] & ex2_b_expo[4])
    ex2_be_abc <= (ex2_b_expo[3] | (ex2_b_expo[2] & ex2_b_expo[1]))
    ex2_be_ge_54 <= (((~ex2_b_expo[12]) & ex2_be_234567) | (((~ex2_b_expo[12]) & ex2_be_89) & ex2_be_abc))
    _ex2_be_or_23456789abc_100 = (((((ex2_b_expo[11] | ex2_b_expo[10]) | ex2_b_expo[9]) | ex2_b_expo[8]) | ex2_b_expo[7]) | ex2_b_expo[6])
    _ex2_be_or_23456789abc_101 = ((((_ex2_be_or_23456789abc_100 | ex2_b_expo[5]) | ex2_b_expo[4]) | ex2_b_expo[3]) | ex2_b_expo[2])
    ex2_be_or_23456789abc <= (_ex2_be_or_23456789abc_101 | ex2_b_expo[1])
    _ex2_be_and_3456789ab_102 = (((((ex2_b_expo[10] & ex2_b_expo[9]) & ex2_b_expo[8]) & ex2_b_expo[7]) & ex2_b_expo[6]) & ex2_b_expo[5])
    ex2_be_and_3456789ab <= (((_ex2_be_and_3456789ab_102 & ex2_b_expo[4]) & ex2_b_expo[3]) & ex2_b_expo[2])
    ex2_be_ge_2 <= ((~ex2_b_expo[12]) & ex2_be_or_23456789abc)
    ex2_be_ge_2044 <= (((~ex2_b_expo[12]) & ex2_be_and_3456789ab) | ((~ex2_b_expo[12]) & ex2_b_expo[11]))
    ex2_aembex_sgn <= (ex2_aembex_sum_b_12_12 ^ ex2_aembex_car_b_11_11)
    _ex2_aembex_g1_103 = cat(
      ex2_aembex_sum_b_11_11, ex2_aembex_sum_b_10_10, ex2_aembex_sum_b_9_9, ex2_aembex_sum_b_8_8,
      ex2_aembex_sum_b_7_7, ex2_aembex_sum_b_6_6, ex2_aembex_sum_b_5_5, ex2_aembex_sum_b_4_4,
      ex2_aembex_sum_b_3_3, ex2_aembex_sum_b_2_2, ex2_aembex_sum_b_1_1
    )
    _ex2_aembex_g1_104 = cat(
      ex2_aembex_car_b_10_10, ex2_aembex_car_b_9_9, ex2_aembex_car_b_8_8, ex2_aembex_car_b_7_7,
      ex2_aembex_car_b_6_6, ex2_aembex_car_b_5_5, ex2_aembex_car_b_4_4, ex2_aembex_car_b_3_3,
      ex2_aembex_car_b_2_2, ex2_aembex_car_b_1_1, ex2_aembex_car_b_0_0
    )
    ex2_aembex_g1 <= (~(_ex2_aembex_g1_103 | _ex2_aembex_g1_104))
    ex2_aembex_t1 <= (~(_ex2_aembex_g1_103 & _ex2_aembex_g1_104))
    ex2_aembey_sgn <= (ex2_aembey_sum_b_12_12 ^ ex2_aembey_car_b_11_11)
    _ex2_aembey_g1_105 = cat(
      ex2_aembey_sum_b_11_11, ex2_aembey_sum_b_10_10, ex2_aembey_sum_b_9_9, ex2_aembey_sum_b_8_8,
      ex2_aembey_sum_b_7_7, ex2_aembey_sum_b_6_6, ex2_aembey_sum_b_5_5, ex2_aembey_sum_b_4_4,
      ex2_aembey_sum_b_3_3, ex2_aembey_sum_b_2_2, ex2_aembey_sum_b_1_1
    )
    _ex2_aembey_g1_106 = cat(
      ex2_aembey_car_b_10_10, ex2_aembey_car_b_9_9, ex2_aembey_car_b_8_8, ex2_aembey_car_b_7_7,
      ex2_aembey_car_b_6_6, ex2_aembey_car_b_5_5, ex2_aembey_car_b_4_4, ex2_aembey_car_b_3_3,
      ex2_aembey_car_b_2_2, ex2_aembey_car_b_1_1, ex2_aembey_car_b_0_0
    )
    ex2_aembey_g1 <= (~(_ex2_aembey_g1_105 | _ex2_aembey_g1_106))
    ex2_aembey_t1 <= (~(_ex2_aembey_g1_105 & _ex2_aembey_g1_106))
    f_fmt_ex3_be_den <= ex3_be_den
    f_mad_ex3_a_parity_check <= ex3_a_party_chick
    f_mad_ex3_c_parity_check <= ex3_c_party_chick
    f_mad_ex3_b_parity_check <= ex3_b_party_chick
    f_mad_ex3_uc_a_expo_den <= ex3_uc_a_expo_den
    f_mad_ex3_uc_a_expo_den_sp <= ex3_uc_a_expo_den_sp
    f_ex3_b_den_flush <= ex3_b_den_flush
    f_fmt_ex3_fsel_bsel <= ex3_fsel_bsel
    f_fmt_ex3_pass_sign <= ex3_pass_sign
    f_fmt_ex3_pass_msb <= ex3_pass_frac[51]
    ex3_pass_dp <= ex3_pass_frac
    f_fmt_ex3_pass_frac <= ex3_pass_dp
    ex3_aembex_t8 <= (ex3_aembex_t4_1_1 & ex3_aembex_t4_0_0)
    ex3_aembex_c2 <= (ex3_aembex_g8_1_1 | (ex3_aembex_t8 & ex3_aembex_g8_0_0))
    ex3_aembey_t8 <= (ex3_aembey_t4_1_1 & ex3_aembey_t4_0_0)
    ex3_aembey_c2 <= (ex3_aembey_g8_1_1 | (ex3_aembey_t8 & ex3_aembey_g8_0_0))
    ex3_aembex_res_sgn <= (ex3_aembex_c2 ^ ex3_aembex_sgn)
    ex3_aembey_res_sgn <= (ex3_aembey_c2 ^ ex3_aembey_sgn)
    f_fmt_ex3_tdiv_rng_chk <= ((~ex3_aembex_res_sgn) | ex3_aembey_res_sgn)
    f_fmt_ex3_ae_ge_54 <= ex3_ae_ge_54
    f_fmt_ex3_be_ge_54 <= ex3_be_ge_54
    f_fmt_ex3_be_ge_2 <= ex3_be_ge_2
    f_fmt_ex3_be_ge_2044 <= ex3_be_ge_2044
    ex2_ctl_si <= cat(ex2_ctl_so[7..0], f_fmt_si)
    ex3_pass_si <= cat(ex3_pass_so[78..0], ex2_ctl_so[8])
    act_si <= cat(act_so[5..0], ex3_pass_so[79])
    f_fmt_so <= act_so[6]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_din <= cat(
      spare_unused_3_3, spare_unused_2_2, f_dcd_ex1_sp, f_dcd_ex1_sp, f_dcd_ex1_sp, spare_unused_1_1,
      spare_unused_0_0
    )
    ex2_b_sp <= act_lat_dout[2]
    ex2_c_sp <= act_lat_dout[3]
    ex2_a_sp <= act_lat_dout[4]
    ex2_ctl_lat_d_mode <= lit(1, width: 1)
    ex2_ctl_lat_delay_lclkr <= delay_lclkr[1]
    ex2_ctl_lat_mpw1_b <= mpw1_b[1]
    ex2_ctl_lat_din <= cat(
      f_dcd_ex1_from_integer_b, f_dcd_ex1_fsel_b, ex1_force_pass, ex1_aop_valid_b, ex1_cop_valid_b,
      ex1_bop_valid_b, ex1_sgncpy, ex1_uc_end_nspec, f_dcd_ex1_uc_mid
    )
    ex2_uc_mid <= ex2_ctl_lat_dout[0]
    ex2_uc_end_nspec <= ex2_ctl_lat_dout[1]
    ex2_sgncpy <= ex2_ctl_lat_dout[2]
    ex2_bop_valid_b <= ex2_ctl_lat_dout[3]
    ex2_cop_valid_b <= ex2_ctl_lat_dout[4]
    ex2_aop_valid_b <= ex2_ctl_lat_dout[5]
    ex2_force_pass <= ex2_ctl_lat_dout[6]
    ex2_fsel_b <= ex2_ctl_lat_dout[7]
    ex2_from_integer_b <= ex2_ctl_lat_dout[8]
    ex3_pass_lat_d_mode <= lit(1, width: 1)
    ex3_pass_lat_delay_lclkr <= delay_lclkr[0]
    ex3_pass_lat_mpw1_b <= mpw1_b[0]
    ex3_pass_lat_din <= cat(
      ex2_fsel_bsel, ex2_pass_sign, ex2_pass_frac, ex2_b_den_flush, ex2_lu_den_recip,
      ex2_lu_den_rsqrto, ex2_uc_a_expo_den, ex2_uc_a_expo_den_sp, ex2_a_party_chick,
      ex2_c_party_chick, ex2_b_party_chick, ex2_ae_ge_54, ex2_be_ge_54, ex2_be_ge_2, ex2_be_ge_2044,
      ex2_aembex_g4_2_2, ex2_aembex_t4_1_1, ex2_aembex_g4_1_1, ex2_aembex_t4_0_0, ex2_aembex_g4_0_0,
      ex2_aembey_g4_2_2, ex2_aembey_t4_1_1, ex2_aembey_g4_1_1, ex2_aembey_t4_0_0, ex2_aembey_g4_0_0,
      ex2_aembex_sgn, ex2_aembey_sgn, ex2_be_den
    )
    ex3_be_den <= ex3_pass_lat_dout[0]
    ex3_aembey_sgn <= ex3_pass_lat_dout[1]
    ex3_aembex_sgn <= ex3_pass_lat_dout[2]
    ex3_be_ge_2044 <= ex3_pass_lat_dout[13]
    ex3_be_ge_2 <= ex3_pass_lat_dout[14]
    ex3_be_ge_54 <= ex3_pass_lat_dout[15]
    ex3_ae_ge_54 <= ex3_pass_lat_dout[16]
    ex3_b_party_chick <= ex3_pass_lat_dout[17]
    ex3_c_party_chick <= ex3_pass_lat_dout[18]
    ex3_a_party_chick <= ex3_pass_lat_dout[19]
    ex3_uc_a_expo_den_sp <= ex3_pass_lat_dout[20]
    ex3_uc_a_expo_den <= ex3_pass_lat_dout[21]
    ex3_lu_den_rsqrto <= ex3_pass_lat_dout[22]
    ex3_lu_den_recip <= ex3_pass_lat_dout[23]
    ex3_b_den_flush <= ex3_pass_lat_dout[24]
    ex3_pass_frac <= ex3_pass_lat_dout[77..25]
    ex3_pass_sign <= ex3_pass_lat_dout[78]
    ex3_fsel_bsel <= ex3_pass_lat_dout[79]
    ex2_a_frac_chop_28_0 <= ex2_a_frac[28..0]
    ex2_a_frac_chop_52_29 <= ex2_a_frac[52..29]
    ex2_a_frac_chop <= cat(ex2_a_frac_chop_52_29, ex2_a_frac_chop_28_0)
    ex2_c_frac_chop_28_0 <= ex2_c_frac[28..0]
    ex2_c_frac_chop_52_29 <= ex2_c_frac[52..29]
    ex2_c_frac_chop <= cat(ex2_c_frac_chop_52_29, ex2_c_frac_chop_28_0)
    ex2_b_frac_chop_28_0 <= ex2_b_frac[28..0]
    ex2_b_frac_chop_52_29 <= ex2_b_frac[52..29]
    ex2_b_frac_chop <= cat(ex2_b_frac_chop_52_29, ex2_b_frac_chop_28_0)
    _ex2_a_party_0_0_107 = (((((ex2_a_frac[7] ^ ex2_a_frac[6]) ^ ex2_a_frac[5]) ^ ex2_a_frac[4]) ^ ex2_a_frac[3]) ^ ex2_a_frac[2])
    ex2_a_party_0_0 <= ((_ex2_a_party_0_0_107 ^ ex2_a_frac[1]) ^ ex2_a_frac[0])
    _ex2_a_party_1_1_108 = (((((ex2_a_frac[15] ^ ex2_a_frac[14]) ^ ex2_a_frac[13]) ^ ex2_a_frac[12]) ^ ex2_a_frac[11]) ^ ex2_a_frac[10])
    ex2_a_party_1_1 <= ((_ex2_a_party_1_1_108 ^ ex2_a_frac[9]) ^ ex2_a_frac[8])
    _ex2_a_party_2_2_109 = (((((ex2_a_frac[23] ^ ex2_a_frac[22]) ^ ex2_a_frac[21]) ^ ex2_a_frac[20]) ^ ex2_a_frac[19]) ^ ex2_a_frac[18])
    ex2_a_party_2_2 <= ((_ex2_a_party_2_2_109 ^ ex2_a_frac[17]) ^ ex2_a_frac[16])
    _ex2_a_party_3_3_110 = (((((ex2_a_frac[31] ^ ex2_a_frac[30]) ^ ex2_a_frac[29]) ^ ex2_a_frac[28]) ^ ex2_a_frac[27]) ^ ex2_a_frac[26])
    ex2_a_party_3_3 <= ((_ex2_a_party_3_3_110 ^ ex2_a_frac[25]) ^ ex2_a_frac[24])
    _ex2_a_party_4_4_111 = (((((ex2_a_frac[39] ^ ex2_a_frac[38]) ^ ex2_a_frac[37]) ^ ex2_a_frac[36]) ^ ex2_a_frac[35]) ^ ex2_a_frac[34])
    ex2_a_party_4_4 <= ((_ex2_a_party_4_4_111 ^ ex2_a_frac[33]) ^ ex2_a_frac[32])
    _ex2_a_party_5_5_112 = (((((ex2_a_frac[47] ^ ex2_a_frac[46]) ^ ex2_a_frac[45]) ^ ex2_a_frac[44]) ^ ex2_a_frac[43]) ^ ex2_a_frac[42])
    ex2_a_party_5_5 <= ((_ex2_a_party_5_5_112 ^ ex2_a_frac[41]) ^ ex2_a_frac[40])
    _ex2_a_party_6_6_113 = (((((ex2_a_expo[3] ^ ex2_a_expo[2]) ^ ex2_a_expo[1]) ^ ex2_a_expo[0]) ^ ex2_a_frac[52]) ^ ex2_a_frac[51])
    ex2_a_party_6_6 <= (((_ex2_a_party_6_6_113 ^ ex2_a_frac[50]) ^ ex2_a_frac[49]) ^ ex2_a_frac[48])
    _ex2_a_party_7_7_114 = (((((ex2_a_sign ^ ex2_a_expo[12]) ^ ex2_a_expo[11]) ^ ex2_a_expo[10]) ^ ex2_a_expo[9]) ^ ex2_a_expo[8])
    ex2_a_party_7_7 <= ((((_ex2_a_party_7_7_114 ^ ex2_a_expo[7]) ^ ex2_a_expo[6]) ^ ex2_a_expo[5]) ^ ex2_a_expo[4])
    ex2_a_party <= cat(
      ex2_a_party_7_7, ex2_a_party_6_6, ex2_a_party_5_5, ex2_a_party_4_4, ex2_a_party_3_3,
      ex2_a_party_2_2, ex2_a_party_1_1, ex2_a_party_0_0
    )
    _ex2_c_party_0_0_115 = (((((ex2_c_frac[7] ^ ex2_c_frac[6]) ^ ex2_c_frac[5]) ^ ex2_c_frac[4]) ^ ex2_c_frac[3]) ^ ex2_c_frac[2])
    ex2_c_party_0_0 <= ((_ex2_c_party_0_0_115 ^ ex2_c_frac[1]) ^ ex2_c_frac[0])
    _ex2_c_party_1_1_116 = (((((ex2_c_frac[15] ^ ex2_c_frac[14]) ^ ex2_c_frac[13]) ^ ex2_c_frac[12]) ^ ex2_c_frac[11]) ^ ex2_c_frac[10])
    ex2_c_party_1_1 <= ((_ex2_c_party_1_1_116 ^ ex2_c_frac[9]) ^ ex2_c_frac[8])
    _ex2_c_party_2_2_117 = (((((ex2_c_frac[23] ^ ex2_c_frac[22]) ^ ex2_c_frac[21]) ^ ex2_c_frac[20]) ^ ex2_c_frac[19]) ^ ex2_c_frac[18])
    ex2_c_party_2_2 <= ((_ex2_c_party_2_2_117 ^ ex2_c_frac[17]) ^ ex2_c_frac[16])
    _ex2_c_party_3_3_118 = (((((ex2_c_frac[31] ^ ex2_c_frac[30]) ^ ex2_c_frac[29]) ^ ex2_c_frac[28]) ^ ex2_c_frac[27]) ^ ex2_c_frac[26])
    ex2_c_party_3_3 <= ((_ex2_c_party_3_3_118 ^ ex2_c_frac[25]) ^ ex2_c_frac[24])
    _ex2_c_party_4_4_119 = (((((ex2_c_frac[39] ^ ex2_c_frac[38]) ^ ex2_c_frac[37]) ^ ex2_c_frac[36]) ^ ex2_c_frac[35]) ^ ex2_c_frac[34])
    ex2_c_party_4_4 <= ((_ex2_c_party_4_4_119 ^ ex2_c_frac[33]) ^ ex2_c_frac[32])
    _ex2_c_party_5_5_120 = (((((ex2_c_frac[47] ^ ex2_c_frac[46]) ^ ex2_c_frac[45]) ^ ex2_c_frac[44]) ^ ex2_c_frac[43]) ^ ex2_c_frac[42])
    ex2_c_party_5_5 <= ((_ex2_c_party_5_5_120 ^ ex2_c_frac[41]) ^ ex2_c_frac[40])
    _ex2_c_party_6_6_121 = (((((ex2_c_expo[3] ^ ex2_c_expo[2]) ^ ex2_c_expo[1]) ^ ex2_c_expo[0]) ^ ex2_c_frac[52]) ^ ex2_c_frac[51])
    ex2_c_party_6_6 <= (((_ex2_c_party_6_6_121 ^ ex2_c_frac[50]) ^ ex2_c_frac[49]) ^ ex2_c_frac[48])
    _ex2_c_party_7_7_122 = (((((ex2_c_sign ^ ex2_c_expo[12]) ^ ex2_c_expo[11]) ^ ex2_c_expo[10]) ^ ex2_c_expo[9]) ^ ex2_c_expo[8])
    ex2_c_party_7_7 <= ((((_ex2_c_party_7_7_122 ^ ex2_c_expo[7]) ^ ex2_c_expo[6]) ^ ex2_c_expo[5]) ^ ex2_c_expo[4])
    ex2_c_party <= cat(
      ex2_c_party_7_7, ex2_c_party_6_6, ex2_c_party_5_5, ex2_c_party_4_4, ex2_c_party_3_3,
      ex2_c_party_2_2, ex2_c_party_1_1, ex2_c_party_0_0
    )
    _ex2_b_party_0_0_123 = (((((ex2_b_frac[7] ^ ex2_b_frac[6]) ^ ex2_b_frac[5]) ^ ex2_b_frac[4]) ^ ex2_b_frac[3]) ^ ex2_b_frac[2])
    ex2_b_party_0_0 <= ((_ex2_b_party_0_0_123 ^ ex2_b_frac[1]) ^ ex2_b_frac[0])
    _ex2_b_party_1_1_124 = (((((ex2_b_frac[15] ^ ex2_b_frac[14]) ^ ex2_b_frac[13]) ^ ex2_b_frac[12]) ^ ex2_b_frac[11]) ^ ex2_b_frac[10])
    ex2_b_party_1_1 <= ((_ex2_b_party_1_1_124 ^ ex2_b_frac[9]) ^ ex2_b_frac[8])
    _ex2_b_party_2_2_125 = (((((ex2_b_frac[23] ^ ex2_b_frac[22]) ^ ex2_b_frac[21]) ^ ex2_b_frac[20]) ^ ex2_b_frac[19]) ^ ex2_b_frac[18])
    ex2_b_party_2_2 <= ((_ex2_b_party_2_2_125 ^ ex2_b_frac[17]) ^ ex2_b_frac[16])
    _ex2_b_party_3_3_126 = (((((ex2_b_frac[31] ^ ex2_b_frac[30]) ^ ex2_b_frac[29]) ^ ex2_b_frac[28]) ^ ex2_b_frac[27]) ^ ex2_b_frac[26])
    ex2_b_party_3_3 <= ((_ex2_b_party_3_3_126 ^ ex2_b_frac[25]) ^ ex2_b_frac[24])
    _ex2_b_party_4_4_127 = (((((ex2_b_frac[39] ^ ex2_b_frac[38]) ^ ex2_b_frac[37]) ^ ex2_b_frac[36]) ^ ex2_b_frac[35]) ^ ex2_b_frac[34])
    ex2_b_party_4_4 <= ((_ex2_b_party_4_4_127 ^ ex2_b_frac[33]) ^ ex2_b_frac[32])
    _ex2_b_party_5_5_128 = (((((ex2_b_frac[47] ^ ex2_b_frac[46]) ^ ex2_b_frac[45]) ^ ex2_b_frac[44]) ^ ex2_b_frac[43]) ^ ex2_b_frac[42])
    ex2_b_party_5_5 <= ((_ex2_b_party_5_5_128 ^ ex2_b_frac[41]) ^ ex2_b_frac[40])
    _ex2_b_party_6_6_129 = (((((ex2_b_expo[3] ^ ex2_b_expo[2]) ^ ex2_b_expo[1]) ^ ex2_b_expo[0]) ^ ex2_b_frac[52]) ^ ex2_b_frac[51])
    ex2_b_party_6_6 <= (((_ex2_b_party_6_6_129 ^ ex2_b_frac[50]) ^ ex2_b_frac[49]) ^ ex2_b_frac[48])
    _ex2_b_party_7_7_130 = (((((ex2_b_sign ^ ex2_b_expo[12]) ^ ex2_b_expo[11]) ^ ex2_b_expo[10]) ^ ex2_b_expo[9]) ^ ex2_b_expo[8])
    ex2_b_party_7_7 <= ((((_ex2_b_party_7_7_130 ^ ex2_b_expo[7]) ^ ex2_b_expo[6]) ^ ex2_b_expo[5]) ^ ex2_b_expo[4])
    ex2_b_party <= cat(
      ex2_b_party_7_7, ex2_b_party_6_6, ex2_b_party_5_5, ex2_b_party_4_4, ex2_b_party_3_3,
      ex2_b_party_2_2, ex2_b_party_1_1, ex2_b_party_0_0
    )
    ex2_aembex_car_b_0_0 <= (~(ex2_a_expo[0] & ex2_b_expo_b[0]))
    ex2_aembex_car_b_1_1 <= (~(ex2_a_expo[1] | ex2_b_expo_b[1]))
    ex2_aembex_car_b_2_2 <= (~(ex2_a_expo[2] & ex2_b_expo_b[2]))
    ex2_aembex_car_b_3_3 <= (~(ex2_a_expo[3] & ex2_b_expo_b[3]))
    ex2_aembex_car_b_4_4 <= (~(ex2_a_expo[4] & ex2_b_expo_b[4]))
    ex2_aembex_car_b_5_5 <= (~(ex2_a_expo[5] & ex2_b_expo_b[5]))
    ex2_aembex_car_b_6_6 <= (~(ex2_a_expo[6] & ex2_b_expo_b[6]))
    ex2_aembex_car_b_7_7 <= (~(ex2_a_expo[7] & ex2_b_expo_b[7]))
    ex2_aembex_car_b_8_8 <= (~(ex2_a_expo[8] & ex2_b_expo_b[8]))
    ex2_aembex_car_b_9_9 <= (~(ex2_a_expo[9] & ex2_b_expo_b[9]))
    ex2_aembex_car_b_10_10 <= (~(ex2_a_expo[10] | ex2_b_expo_b[10]))
    ex2_aembex_car_b_11_11 <= (~(ex2_a_expo[11] | ex2_b_expo_b[11]))
    ex2_aembex_car_b_12_12 <= (~(ex2_a_expo[12] | ex2_b_expo_b[12]))
    ex2_aembex_car_b <= cat(
      ex2_aembex_car_b_12_12, ex2_aembex_car_b_11_11, ex2_aembex_car_b_10_10, ex2_aembex_car_b_9_9,
      ex2_aembex_car_b_8_8, ex2_aembex_car_b_7_7, ex2_aembex_car_b_6_6, ex2_aembex_car_b_5_5,
      ex2_aembex_car_b_4_4, ex2_aembex_car_b_3_3, ex2_aembex_car_b_2_2, ex2_aembex_car_b_1_1,
      ex2_aembex_car_b_0_0
    )
    ex2_aembex_sum_b_0_0 <= (~(ex2_a_expo[0] ^ ex2_b_expo_b[0]))
    ex2_aembex_sum_b_1_1 <= (ex2_a_expo[1] ^ ex2_b_expo_b[1])
    ex2_aembex_sum_b_2_2 <= (~(ex2_a_expo[2] ^ ex2_b_expo_b[2]))
    ex2_aembex_sum_b_3_3 <= (~(ex2_a_expo[3] ^ ex2_b_expo_b[3]))
    ex2_aembex_sum_b_4_4 <= (~(ex2_a_expo[4] ^ ex2_b_expo_b[4]))
    ex2_aembex_sum_b_5_5 <= (~(ex2_a_expo[5] ^ ex2_b_expo_b[5]))
    ex2_aembex_sum_b_6_6 <= (~(ex2_a_expo[6] ^ ex2_b_expo_b[6]))
    ex2_aembex_sum_b_7_7 <= (~(ex2_a_expo[7] ^ ex2_b_expo_b[7]))
    ex2_aembex_sum_b_8_8 <= (~(ex2_a_expo[8] ^ ex2_b_expo_b[8]))
    ex2_aembex_sum_b_9_9 <= (~(ex2_a_expo[9] ^ ex2_b_expo_b[9]))
    ex2_aembex_sum_b_10_10 <= (ex2_a_expo[10] ^ ex2_b_expo_b[10])
    ex2_aembex_sum_b_11_11 <= (ex2_a_expo[11] ^ ex2_b_expo_b[11])
    ex2_aembex_sum_b_12_12 <= (ex2_a_expo[12] ^ ex2_b_expo_b[12])
    ex2_aembex_sum_b <= cat(
      ex2_aembex_sum_b_12_12, ex2_aembex_sum_b_11_11, ex2_aembex_sum_b_10_10, ex2_aembex_sum_b_9_9,
      ex2_aembex_sum_b_8_8, ex2_aembex_sum_b_7_7, ex2_aembex_sum_b_6_6, ex2_aembex_sum_b_5_5,
      ex2_aembex_sum_b_4_4, ex2_aembex_sum_b_3_3, ex2_aembex_sum_b_2_2, ex2_aembex_sum_b_1_1,
      ex2_aembex_sum_b_0_0
    )
    ex2_aembex_g2_0_0 <= ex2_aembex_g1[0]
    ex2_aembex_g2_1_1 <= (ex2_aembex_g1[2] | (ex2_aembex_t1[2] & ex2_aembex_g1[1]))
    ex2_aembex_g2_2_2 <= (ex2_aembex_g1[4] | (ex2_aembex_t1[4] & ex2_aembex_g1[3]))
    ex2_aembex_g2_3_3 <= (ex2_aembex_g1[6] | (ex2_aembex_t1[6] & ex2_aembex_g1[5]))
    ex2_aembex_g2_4_4 <= (ex2_aembex_g1[8] | (ex2_aembex_t1[8] & ex2_aembex_g1[7]))
    ex2_aembex_g2_5_5 <= (ex2_aembex_g1[10] | (ex2_aembex_t1[10] & ex2_aembex_g1[9]))
    ex2_aembex_g2 <= cat(
      ex2_aembex_g2_5_5, ex2_aembex_g2_4_4, ex2_aembex_g2_3_3, ex2_aembex_g2_2_2, ex2_aembex_g2_1_1,
      ex2_aembex_g2_0_0
    )
    ex2_aembex_t2_0_0 <= (ex2_aembex_t1[2] & ex2_aembex_t1[1])
    ex2_aembex_t2_1_1 <= (ex2_aembex_t1[4] & ex2_aembex_t1[3])
    ex2_aembex_t2_2_2 <= (ex2_aembex_t1[6] & ex2_aembex_t1[5])
    ex2_aembex_t2_3_3 <= (ex2_aembex_t1[8] & ex2_aembex_t1[7])
    ex2_aembex_t2_4_4 <= (ex2_aembex_t1[10] & ex2_aembex_t1[9])
    ex2_aembex_t2 <= cat(
      ex2_aembex_t2_4_4, ex2_aembex_t2_3_3, ex2_aembex_t2_2_2, ex2_aembex_t2_1_1, ex2_aembex_t2_0_0
    )
    ex2_aembex_g4_0_0 <= (ex2_aembex_g2_1_1 | (ex2_aembex_t2_0_0 & ex2_aembex_g2_0_0))
    ex2_aembex_g4_1_1 <= (ex2_aembex_g2_3_3 | (ex2_aembex_t2_2_2 & ex2_aembex_g2_2_2))
    ex2_aembex_g4_2_2 <= (ex2_aembex_g2_5_5 | (ex2_aembex_t2_4_4 & ex2_aembex_g2_4_4))
    ex2_aembex_g4 <= cat(ex2_aembex_g4_2_2, ex2_aembex_g4_1_1, ex2_aembex_g4_0_0)
    ex2_aembex_t4_0_0 <= (ex2_aembex_t2_2_2 & ex2_aembex_t2_1_1)
    ex2_aembex_t4_1_1 <= (ex2_aembex_t2_4_4 & ex2_aembex_t2_3_3)
    ex2_aembex_t4 <= cat(ex2_aembex_t4_1_1, ex2_aembex_t4_0_0)
    ex2_aembey_car_b_0_0 <= (~(ex2_a_expo[0] | ex2_b_expo_b[0]))
    ex2_aembey_car_b_1_1 <= (~(ex2_a_expo[1] & ex2_b_expo_b[1]))
    ex2_aembey_car_b_2_2 <= (~(ex2_a_expo[2] | ex2_b_expo_b[2]))
    ex2_aembey_car_b_3_3 <= (~(ex2_a_expo[3] | ex2_b_expo_b[3]))
    ex2_aembey_car_b_4_4 <= (~(ex2_a_expo[4] | ex2_b_expo_b[4]))
    ex2_aembey_car_b_5_5 <= (~(ex2_a_expo[5] | ex2_b_expo_b[5]))
    ex2_aembey_car_b_6_6 <= (~(ex2_a_expo[6] | ex2_b_expo_b[6]))
    ex2_aembey_car_b_7_7 <= (~(ex2_a_expo[7] | ex2_b_expo_b[7]))
    ex2_aembey_car_b_8_8 <= (~(ex2_a_expo[8] | ex2_b_expo_b[8]))
    ex2_aembey_car_b_9_9 <= (~(ex2_a_expo[9] | ex2_b_expo_b[9]))
    ex2_aembey_car_b_10_10 <= (~(ex2_a_expo[10] & ex2_b_expo_b[10]))
    ex2_aembey_car_b_11_11 <= (~(ex2_a_expo[11] & ex2_b_expo_b[11]))
    ex2_aembey_car_b_12_12 <= (~(ex2_a_expo[12] & ex2_b_expo_b[12]))
    ex2_aembey_car_b <= cat(
      ex2_aembey_car_b_12_12, ex2_aembey_car_b_11_11, ex2_aembey_car_b_10_10, ex2_aembey_car_b_9_9,
      ex2_aembey_car_b_8_8, ex2_aembey_car_b_7_7, ex2_aembey_car_b_6_6, ex2_aembey_car_b_5_5,
      ex2_aembey_car_b_4_4, ex2_aembey_car_b_3_3, ex2_aembey_car_b_2_2, ex2_aembey_car_b_1_1,
      ex2_aembey_car_b_0_0
    )
    ex2_aembey_sum_b_0_0 <= (ex2_a_expo[0] ^ ex2_b_expo_b[0])
    ex2_aembey_sum_b_1_1 <= (~(ex2_a_expo[1] ^ ex2_b_expo_b[1]))
    ex2_aembey_sum_b_2_2 <= (ex2_a_expo[2] ^ ex2_b_expo_b[2])
    ex2_aembey_sum_b_3_3 <= (ex2_a_expo[3] ^ ex2_b_expo_b[3])
    ex2_aembey_sum_b_4_4 <= (ex2_a_expo[4] ^ ex2_b_expo_b[4])
    ex2_aembey_sum_b_5_5 <= (ex2_a_expo[5] ^ ex2_b_expo_b[5])
    ex2_aembey_sum_b_6_6 <= (ex2_a_expo[6] ^ ex2_b_expo_b[6])
    ex2_aembey_sum_b_7_7 <= (ex2_a_expo[7] ^ ex2_b_expo_b[7])
    ex2_aembey_sum_b_8_8 <= (ex2_a_expo[8] ^ ex2_b_expo_b[8])
    ex2_aembey_sum_b_9_9 <= (ex2_a_expo[9] ^ ex2_b_expo_b[9])
    ex2_aembey_sum_b_10_10 <= (~(ex2_a_expo[10] ^ ex2_b_expo_b[10]))
    ex2_aembey_sum_b_11_11 <= (~(ex2_a_expo[11] ^ ex2_b_expo_b[11]))
    ex2_aembey_sum_b_12_12 <= (~(ex2_a_expo[12] ^ ex2_b_expo_b[12]))
    ex2_aembey_sum_b <= cat(
      ex2_aembey_sum_b_12_12, ex2_aembey_sum_b_11_11, ex2_aembey_sum_b_10_10, ex2_aembey_sum_b_9_9,
      ex2_aembey_sum_b_8_8, ex2_aembey_sum_b_7_7, ex2_aembey_sum_b_6_6, ex2_aembey_sum_b_5_5,
      ex2_aembey_sum_b_4_4, ex2_aembey_sum_b_3_3, ex2_aembey_sum_b_2_2, ex2_aembey_sum_b_1_1,
      ex2_aembey_sum_b_0_0
    )
    ex2_aembey_g2_0_0 <= ex2_aembey_g1[0]
    ex2_aembey_g2_1_1 <= (ex2_aembey_g1[2] | (ex2_aembey_t1[2] & ex2_aembey_g1[1]))
    ex2_aembey_g2_2_2 <= (ex2_aembey_g1[4] | (ex2_aembey_t1[4] & ex2_aembey_g1[3]))
    ex2_aembey_g2_3_3 <= (ex2_aembey_g1[6] | (ex2_aembey_t1[6] & ex2_aembey_g1[5]))
    ex2_aembey_g2_4_4 <= (ex2_aembey_g1[8] | (ex2_aembey_t1[8] & ex2_aembey_g1[7]))
    ex2_aembey_g2_5_5 <= (ex2_aembey_g1[10] | (ex2_aembey_t1[10] & ex2_aembey_g1[9]))
    ex2_aembey_g2 <= cat(
      ex2_aembey_g2_5_5, ex2_aembey_g2_4_4, ex2_aembey_g2_3_3, ex2_aembey_g2_2_2, ex2_aembey_g2_1_1,
      ex2_aembey_g2_0_0
    )
    ex2_aembey_t2_0_0 <= (ex2_aembey_t1[2] & ex2_aembey_t1[1])
    ex2_aembey_t2_1_1 <= (ex2_aembey_t1[4] & ex2_aembey_t1[3])
    ex2_aembey_t2_2_2 <= (ex2_aembey_t1[6] & ex2_aembey_t1[5])
    ex2_aembey_t2_3_3 <= (ex2_aembey_t1[8] & ex2_aembey_t1[7])
    ex2_aembey_t2_4_4 <= (ex2_aembey_t1[10] & ex2_aembey_t1[9])
    ex2_aembey_t2 <= cat(
      ex2_aembey_t2_4_4, ex2_aembey_t2_3_3, ex2_aembey_t2_2_2, ex2_aembey_t2_1_1, ex2_aembey_t2_0_0
    )
    ex2_aembey_g4_0_0 <= (ex2_aembey_g2_1_1 | (ex2_aembey_t2_0_0 & ex2_aembey_g2_0_0))
    ex2_aembey_g4_1_1 <= (ex2_aembey_g2_3_3 | (ex2_aembey_t2_2_2 & ex2_aembey_g2_2_2))
    ex2_aembey_g4_2_2 <= (ex2_aembey_g2_5_5 | (ex2_aembey_t2_4_4 & ex2_aembey_g2_4_4))
    ex2_aembey_g4 <= cat(ex2_aembey_g4_2_2, ex2_aembey_g4_1_1, ex2_aembey_g4_0_0)
    ex2_aembey_t4_0_0 <= (ex2_aembey_t2_2_2 & ex2_aembey_t2_1_1)
    ex2_aembey_t4_1_1 <= (ex2_aembey_t2_4_4 & ex2_aembey_t2_3_3)
    ex2_aembey_t4 <= cat(ex2_aembey_t4_1_1, ex2_aembey_t4_0_0)
    ex3_aembex_g8_0_0 <= ex3_aembex_g4_0_0
    ex3_aembex_g8_1_1 <= (ex3_aembex_g4_2_2 | (ex3_aembex_t4_1_1 & ex3_aembex_g4_1_1))
    ex3_aembex_g8 <= cat(ex3_aembex_g8_1_1, ex3_aembex_g8_0_0)
    ex3_aembey_g8_0_0 <= ex3_aembey_g4_0_0
    ex3_aembey_g8_1_1 <= (ex3_aembey_g4_2_2 | (ex3_aembey_t4_1_1 & ex3_aembey_g4_1_1))
    ex3_aembey_g8 <= cat(ex3_aembey_g8_1_1, ex3_aembey_g8_0_0)
    spare_unused_0_0 <= act_lat_dout[0]
    spare_unused_1_1 <= act_lat_dout[1]
    spare_unused_2_2 <= act_lat_dout[5]
    spare_unused_3_3 <= act_lat_dout[6]
    spare_unused <= cat(spare_unused_3_3, spare_unused_2_2, spare_unused_1_1, spare_unused_0_0)
    ex3_aembey_g4_0_0 <= ex3_pass_lat_dout[3]
    ex3_aembey_g4_1_1 <= ex3_pass_lat_dout[5]
    ex3_aembey_g4_2_2 <= ex3_pass_lat_dout[7]
    ex3_aembey_g4 <= cat(ex3_aembey_g4_2_2, ex3_aembey_g4_1_1, ex3_aembey_g4_0_0)
    ex3_aembey_t4_0_0 <= ex3_pass_lat_dout[4]
    ex3_aembey_t4_1_1 <= ex3_pass_lat_dout[6]
    ex3_aembey_t4 <= cat(ex3_aembey_t4_1_1, ex3_aembey_t4_0_0)
    ex3_aembex_g4_0_0 <= ex3_pass_lat_dout[8]
    ex3_aembex_g4_1_1 <= ex3_pass_lat_dout[10]
    ex3_aembex_g4_2_2 <= ex3_pass_lat_dout[12]
    ex3_aembex_g4 <= cat(ex3_aembex_g4_2_2, ex3_aembex_g4_1_1, ex3_aembex_g4_0_0)
    ex3_aembex_t4_0_0 <= ex3_pass_lat_dout[9]
    ex3_aembex_t4_1_1 <= ex3_pass_lat_dout[11]
    ex3_aembex_t4 <= cat(ex3_aembex_t4_1_1, ex3_aembex_t4_0_0)
  end
end
