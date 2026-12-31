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

# dev/verilog/work/fu_byp.v:34 (fixed configuration)
class FuByp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_byp"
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
  input :f_byp_si
  output :f_byp_so
  input :ex1_act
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
  input :f_rnd_ex7_res_sign
  input :f_rnd_ex7_res_expo, width: 13
  input :f_rnd_ex7_res_frac, width: 53
  input :f_dcd_ex1_uc_fc_hulp
  input :f_dcd_ex1_div_beg
  input :f_dcd_ex1_uc_fa_pos
  input :f_dcd_ex1_uc_fc_pos
  input :f_dcd_ex1_uc_fb_pos
  input :f_dcd_ex1_uc_fc_0_5
  input :f_dcd_ex1_uc_fc_1_0
  input :f_dcd_ex1_uc_fc_1_minus
  input :f_dcd_ex1_uc_fb_1_0
  input :f_dcd_ex1_uc_fb_0_75
  input :f_dcd_ex1_uc_fb_0_5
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
  input :f_fpr_ex1_a_sign
  input :f_fpr_ex1_a_expo, width: 13
  input :f_fpr_ex1_a_frac, width: 53
  input :f_fpr_ex1_c_sign
  input :f_fpr_ex1_c_expo, width: 13
  input :f_fpr_ex1_c_frac, width: 53
  input :f_fpr_ex1_b_sign
  input :f_fpr_ex1_b_expo, width: 13
  input :f_fpr_ex1_b_frac, width: 53
  input :f_fpr_ex1_s_sign
  input :f_fpr_ex1_s_expo, width: 11
  input :f_fpr_ex1_s_frac, width: 53
  input :f_dcd_ex1_aop_valid
  input :f_dcd_ex1_cop_valid
  input :f_dcd_ex1_bop_valid
  input :f_dcd_ex1_sp
  input :f_dcd_ex1_to_integer_b
  input :f_dcd_ex1_emin_dp
  input :f_dcd_ex1_emin_sp
  output :f_byp_ex1_s_sign
  output :f_byp_ex1_s_expo, width: 11
  output :f_byp_ex1_s_frac, width: 53
  output :f_byp_fmt_ex2_a_expo, width: 13
  output :f_byp_fmt_ex2_c_expo, width: 13
  output :f_byp_fmt_ex2_b_expo, width: 13
  output :f_byp_eie_ex2_a_expo, width: 13
  output :f_byp_eie_ex2_c_expo, width: 13
  output :f_byp_eie_ex2_b_expo, width: 13
  output :f_byp_alg_ex2_a_expo, width: 13
  output :f_byp_alg_ex2_c_expo, width: 13
  output :f_byp_alg_ex2_b_expo, width: 13
  output :f_byp_fmt_ex2_a_sign
  output :f_byp_fmt_ex2_c_sign
  output :f_byp_fmt_ex2_b_sign
  output :f_byp_pic_ex2_a_sign
  output :f_byp_pic_ex2_c_sign
  output :f_byp_pic_ex2_b_sign
  output :f_byp_alg_ex2_b_sign
  output :f_byp_fmt_ex2_a_frac, width: 53
  output :f_byp_fmt_ex2_c_frac, width: 53
  output :f_byp_fmt_ex2_b_frac, width: 53
  output :f_byp_alg_ex2_b_frac, width: 53
  output :f_byp_mul_ex2_a_frac, width: 53
  output :f_byp_mul_ex2_a_frac_17
  output :f_byp_mul_ex2_a_frac_35
  output :f_byp_mul_ex2_c_frac, width: 54

  wire :ex1_c_k_expo, width: 13
  wire :ex1_b_k_expo, width: 13
  wire :ex1_a_k_expo, width: 13
  wire :ex1_a_k_frac, width: 53
  wire :ex1_c_k_frac, width: 53
  wire :ex1_b_k_frac, width: 53
  wire :ex1_a_expo_prebyp, width: 13
  wire :ex1_c_expo_prebyp, width: 13
  wire :ex1_b_expo_prebyp, width: 13
  wire :ex1_s_expo_prebyp, width: 13
  wire :ex1_a_frac_prebyp, width: 53
  wire :ex1_c_frac_prebyp, width: 53
  wire :ex1_b_frac_prebyp, width: 53
  wire :ex1_s_frac_prebyp, width: 53
  wire :ex1_a_sign_prebyp
  wire :ex1_c_sign_prebyp
  wire :ex1_b_sign_prebyp
  wire :ex1_s_sign_prebyp
  wire :ex1_a_sign_pre1_b
  wire :ex1_a_sign_pre2_b
  wire :ex1_a_sign_pre
  wire :ex1_c_sign_pre1_b
  wire :ex1_c_sign_pre2_b
  wire :ex1_c_sign_pre
  wire :ex1_b_sign_pre1_b
  wire :ex1_b_sign_pre2_b
  wire :ex1_b_sign_pre
  wire :ex1_s_sign_pre1_b
  wire :ex1_s_sign_pre2_b
  wire :ex1_s_sign_pre
  wire :aop_valid_sign
  wire :cop_valid_sign
  wire :bop_valid_sign
  wire :aop_valid_plus
  wire :cop_valid_plus
  wire :bop_valid_plus
  wire :spare_unused, width: 4
  wire :unused
  wire :thold_0
  wire :force_t
  wire :thold_0_b
  wire :sg_0
  wire :ex2_b_frac_si, width: 53
  wire :ex2_b_frac_so, width: 53
  wire :ex2_frac_a_fmt_si, width: 53
  wire :ex2_frac_a_fmt_so, width: 53
  wire :ex2_frac_c_fmt_si, width: 53
  wire :ex2_frac_c_fmt_so, width: 53
  wire :ex2_frac_b_fmt_si, width: 53
  wire :ex2_frac_b_fmt_so, width: 53
  wire :frac_mul_c_si, width: 54
  wire :frac_mul_c_so, width: 54
  wire :frac_mul_a_si, width: 55
  wire :frac_mul_a_so, width: 55
  wire :ex2_expo_a_eie_si, width: 14
  wire :ex2_expo_a_eie_so, width: 14
  wire :ex2_expo_b_eie_si, width: 14
  wire :ex2_expo_b_eie_so, width: 14
  wire :ex2_expo_c_eie_si, width: 14
  wire :ex2_expo_c_eie_so, width: 14
  wire :ex2_expo_a_fmt_si, width: 14
  wire :ex2_expo_a_fmt_so, width: 14
  wire :ex2_expo_b_fmt_si, width: 14
  wire :ex2_expo_b_fmt_so, width: 14
  wire :ex2_expo_c_fmt_si, width: 14
  wire :ex2_expo_c_fmt_so, width: 14
  wire :ex2_expo_b_alg_si, width: 14
  wire :ex2_expo_b_alg_so, width: 14
  wire :ex2_expo_a_alg_si, width: 13
  wire :ex2_expo_a_alg_so, width: 13
  wire :ex2_expo_c_alg_si, width: 13
  wire :ex2_expo_c_alg_so, width: 13
  wire :act_si, width: 4
  wire :act_so, width: 4
  wire :sel_a_no_byp_s
  wire :sel_c_no_byp_s
  wire :sel_b_no_byp_s
  wire :sel_s_no_byp_s
  wire :sel_a_res0_s
  wire :sel_a_res1_s
  wire :sel_a_load0_s
  wire :sel_a_reload0_s
  wire :sel_a_load1_s
  wire :sel_c_res0_s
  wire :sel_c_res1_s
  wire :sel_c_load0_s
  wire :sel_c_reload0_s
  wire :sel_c_load1_s
  wire :sel_b_res0_s
  wire :sel_b_res1_s
  wire :sel_b_load0_s
  wire :sel_b_reload0_s
  wire :sel_b_load1_s
  wire :sel_s_res0_s
  wire :sel_s_res1_s
  wire :sel_s_load0_s
  wire :sel_s_reload0_s
  wire :sel_s_load1_s
  wire :sel_a_no_byp
  wire :sel_c_no_byp
  wire :sel_b_no_byp
  wire :sel_s_no_byp
  wire :sel_a_imm
  wire :sel_a_res0
  wire :sel_a_res1
  wire :sel_a_load0
  wire :sel_a_reload0
  wire :sel_b_reload0
  wire :sel_c_reload0
  wire :sel_s_reload0
  wire :sel_a_load1
  wire :sel_c_imm
  wire :sel_c_res0
  wire :sel_c_res1
  wire :sel_c_load0
  wire :sel_c_load1
  wire :sel_b_imm
  wire :sel_b_res0
  wire :sel_b_res1
  wire :sel_b_load0
  wire :sel_b_load1
  wire :sel_s_imm
  wire :sel_s_res0
  wire :sel_s_res1
  wire :sel_s_load0
  wire :sel_s_load1
  wire :ex6_load_expo, width: 13
  wire :ex6_reload_expo, width: 13
  wire :ex1_b_frac_alg_b, width: 53
  wire :ex2_b_frac_alg_b, width: 53
  wire :ex1_a_frac_fmt_b, width: 53
  wire :ex2_a_frac_fmt_b, width: 53
  wire :ex1_c_frac_fmt_b, width: 53
  wire :ex2_c_frac_fmt_b, width: 53
  wire :ex1_b_frac_fmt_b, width: 53
  wire :ex2_b_frac_fmt_b, width: 53
  wire :ex2_a_frac_mul_17_b
  wire :ex2_a_frac_mul_35_b
  wire :ex2_a_frac_mul_b, width: 53
  wire :ex2_c_frac_mul_b, width: 54
  wire :ex1_a_frac_mul_17_b
  wire :ex1_a_frac_mul_35_b
  wire :ex1_a_frac_mul_b, width: 53
  wire :ex1_c_frac_mul_b, width: 54
  wire :ex1_b_sign_alg_b
  wire :ex2_b_sign_alg_b
  wire :ex1_b_expo_alg_b, width: 13
  wire :ex2_b_expo_alg_b, width: 13
  wire :ex1_c_expo_alg_b, width: 13
  wire :ex2_c_expo_alg_b, width: 13
  wire :ex1_a_expo_alg_b, width: 13
  wire :ex2_a_expo_alg_b, width: 13
  wire :ex1_a_sign_fmt_b
  wire :ex2_a_sign_fmt_b
  wire :ex1_a_expo_fmt_b, width: 13
  wire :ex2_a_expo_fmt_b, width: 13
  wire :ex1_c_sign_fmt_b
  wire :ex2_c_sign_fmt_b
  wire :ex1_c_expo_fmt_b, width: 13
  wire :ex2_c_expo_fmt_b, width: 13
  wire :ex1_b_sign_fmt_b
  wire :ex2_b_sign_fmt_b
  wire :ex1_b_expo_fmt_b, width: 13
  wire :ex2_b_expo_fmt_b, width: 13
  wire :ex1_a_sign_pic_b
  wire :ex2_a_sign_pic_b
  wire :ex1_a_expo_eie_b, width: 13
  wire :ex2_a_expo_eie_b, width: 13
  wire :ex1_c_sign_pic_b
  wire :ex2_c_sign_pic_b
  wire :ex1_c_expo_eie_b, width: 13
  wire :ex2_c_expo_eie_b, width: 13
  wire :ex1_b_sign_pic_b
  wire :ex2_b_sign_pic_b
  wire :ex1_b_expo_eie_b, width: 13
  wire :ex2_b_expo_eie_b, width: 13
  wire :cop_uc_imm
  wire :bop_uc_imm
  wire :ex1_a_sign_fpr
  wire :ex1_c_sign_fpr
  wire :ex1_b_sign_fpr
  wire :ex1_s_sign_fpr
  wire :ex1_a_expo_fpr, width: 13
  wire :ex1_c_expo_fpr, width: 13
  wire :ex1_b_expo_fpr, width: 13
  wire :ex1_s_expo_fpr, width: 13
  wire :ex1_a_frac_fpr, width: 53
  wire :ex1_c_frac_fpr, width: 53
  wire :ex1_b_frac_fpr, width: 53
  wire :ex1_s_frac_fpr, width: 53
  wire :ex7_sign_res_ear
  wire :ex7_sign_a_res_dly
  wire :ex7_sign_c_res_dly
  wire :ex7_sign_b_res_dly
  wire :ex7_sign_s_res_dly
  wire :ex6_sign_lod_ear
  wire :ex6_sign_relod_ear
  wire :ex7_sign_a_lod_dly
  wire :ex7_sign_c_lod_dly
  wire :ex7_sign_b_lod_dly
  wire :ex7_sign_s_lod_dly
  wire :ex7_expo_res_ear, width: 13
  wire :ex7_expo_a_res_dly, width: 13
  wire :ex7_expo_c_res_dly, width: 13
  wire :ex7_expo_b_res_dly, width: 13
  wire :ex7_expo_s_res_dly, width: 13
  wire :ex6_expo_lod_ear, width: 13
  wire :ex6_expo_relod_ear, width: 13
  wire :ex7_expo_a_lod_dly, width: 13
  wire :ex7_expo_c_lod_dly, width: 13
  wire :ex7_expo_b_lod_dly, width: 13
  wire :ex7_expo_s_lod_dly, width: 13
  wire :ex7_frac_res_ear, width: 53
  wire :ex7_frac_a_res_dly, width: 53
  wire :ex7_frac_c_res_dly, width: 53
  wire :ex7_frac_b_res_dly, width: 53
  wire :ex7_frac_s_res_dly, width: 53
  wire :ex6_frac_lod_ear, width: 53
  wire :ex6_frac_relod_ear, width: 53
  wire :ex7_frac_a_lod_dly, width: 53
  wire :ex7_frac_c_lod_dly, width: 53
  wire :ex7_frac_b_lod_dly, width: 53
  wire :ex7_frac_s_lod_dly, width: 53
  wire :ex1_a_expo_pre1_b, width: 13
  wire :ex1_c_expo_pre1_b, width: 13
  wire :ex1_b_expo_pre1_b, width: 13
  wire :ex1_s_expo_pre1_b, width: 13
  wire :ex1_a_expo_pre2_b, width: 13
  wire :ex1_c_expo_pre2_b, width: 13
  wire :ex1_b_expo_pre2_b, width: 13
  wire :ex1_s_expo_pre2_b, width: 13
  wire :ex1_a_expo_pre3_b, width: 13
  wire :ex1_c_expo_pre3_b, width: 13
  wire :ex1_b_expo_pre3_b, width: 13
  wire :ex1_s_expo_pre3_b, width: 13
  wire :ex1_a_expo_pre, width: 13
  wire :ex1_c_expo_pre, width: 13
  wire :ex1_s_expo_pre, width: 13
  wire :ex1_b_expo_pre, width: 13
  wire :ex1_a_frac_pre, width: 53
  wire :ex1_c_frac_pre, width: 53
  wire :ex1_b_frac_pre, width: 53
  wire :ex1_s_frac_pre, width: 53
  wire :ex1_a_frac_pre1_b, width: 53
  wire :ex1_a_frac_pre2_b, width: 53
  wire :ex1_c_frac_pre1_b, width: 53
  wire :ex1_c_frac_pre2_b, width: 53
  wire :ex1_c_frac_pre3_b, width: 53
  wire :ex1_b_frac_pre1_b, width: 53
  wire :ex1_b_frac_pre2_b, width: 53
  wire :ex1_b_frac_pre3_b, width: 2
  wire :ex1_s_frac_pre1_b, width: 53
  wire :ex1_s_frac_pre2_b, width: 53
  wire :byp_ex2_d1clk
  wire :byp_ex2_d2clk
  wire :byp_ex2_lclk
  wire :ex1_c_frac_pre3_hulp_b
  wire :ex1_hulp_sp
  wire :ex1_c_frac_pre_hulp
  wire :ex1_c_frac_prebyp_hulp
  wire :temp_ex1_c_frac_mul, width: 54
  wire :temp_ex1_a_frac_mul, width: 53
  wire :temp_ex1_a_frac_mul_17
  wire :temp_ex1_a_frac_mul_35
  wire :ex2_b_frac_alg, width: 53
  wire :ex2_b_frac_fmt, width: 53
  wire :ex2_a_frac_fmt, width: 53
  wire :ex2_c_frac_fmt, width: 53
  wire :ex2_b_sign_alg
  wire :ex2_b_sign_fmt
  wire :ex2_a_sign_fmt
  wire :ex2_c_sign_fmt
  wire :ex2_b_sign_pic
  wire :ex2_a_sign_pic
  wire :ex2_c_sign_pic
  wire :ex2_b_expo_alg, width: 13
  wire :ex2_a_expo_alg, width: 13
  wire :ex2_c_expo_alg, width: 13
  wire :ex2_b_expo_fmt, width: 13
  wire :ex2_a_expo_fmt, width: 13
  wire :ex2_c_expo_fmt, width: 13
  wire :ex2_b_expo_eie, width: 13
  wire :ex2_a_expo_eie, width: 13
  wire :ex2_c_expo_eie, width: 13
  wire :act_lat_d_mode
  wire :act_lat_din, width: 4
  wire :act_lat_dout, width: 4
  wire :ex2_frac_b_alg_lat_qb, width: 53
  wire :ex2_frac_a_fmt_lat_qb, width: 53
  wire :ex2_frac_c_fmt_lat_qb, width: 53
  wire :ex2_frac_b_fmt_lat_qb, width: 53
  wire :ex2_frac_c_mul_lat_d, width: 54
  wire :ex2_frac_c_mul_lat_qb, width: 54
  wire :ex2_frac_a_mul_lat_d, width: 55
  wire :ex2_frac_a_mul_lat_qb, width: 55
  wire :ex2_expo_b_alg_lat_d, width: 14
  wire :ex2_expo_b_alg_lat_qb, width: 14
  wire :ex2_expo_c_alg_lat_qb, width: 13
  wire :ex2_expo_a_alg_lat_qb, width: 13
  wire :ex2_expo_b_fmt_lat_d, width: 14
  wire :ex2_expo_b_fmt_lat_qb, width: 14
  wire :ex2_expo_a_fmt_lat_d, width: 14
  wire :ex2_expo_a_fmt_lat_qb, width: 14
  wire :ex2_expo_c_fmt_lat_d, width: 14
  wire :ex2_expo_c_fmt_lat_qb, width: 14
  wire :ex2_expo_b_eie_lat_d, width: 14
  wire :ex2_expo_b_eie_lat_qb, width: 14
  wire :ex2_expo_a_eie_lat_d, width: 14
  wire :ex2_expo_a_eie_lat_qb, width: 14
  wire :ex2_expo_c_eie_lat_d, width: 14
  wire :ex2_expo_c_eie_lat_qb, width: 14
  wire :ex1_a_k_expo_10_0, width: 11
  wire :ex1_c_k_expo_0_0
  wire :ex1_b_k_expo_9_0, width: 10
  wire :ex1_c_k_frac_51_0, width: 52
  wire :ex1_c_k_frac_52_52
  wire :ex1_a_expo_pre1_b_0_0
  wire :ex1_a_expo_pre1_b_1_1
  wire :ex1_a_expo_pre1_b_2_2
  wire :ex1_a_expo_pre1_b_3_3
  wire :ex1_a_expo_pre1_b_4_4
  wire :ex1_a_expo_pre1_b_5_5
  wire :ex1_a_expo_pre1_b_6_6
  wire :ex1_a_expo_pre1_b_7_7
  wire :ex1_a_expo_pre1_b_8_8
  wire :ex1_a_expo_pre1_b_9_9
  wire :ex1_a_expo_pre1_b_10_10
  wire :ex1_a_expo_pre1_b_11_11
  wire :ex1_a_expo_pre1_b_12_12
  wire :ex1_c_expo_pre1_b_0_0
  wire :ex1_c_expo_pre1_b_1_1
  wire :ex1_c_expo_pre1_b_2_2
  wire :ex1_c_expo_pre1_b_3_3
  wire :ex1_c_expo_pre1_b_4_4
  wire :ex1_c_expo_pre1_b_5_5
  wire :ex1_c_expo_pre1_b_6_6
  wire :ex1_c_expo_pre1_b_7_7
  wire :ex1_c_expo_pre1_b_8_8
  wire :ex1_c_expo_pre1_b_9_9
  wire :ex1_c_expo_pre1_b_10_10
  wire :ex1_c_expo_pre1_b_11_11
  wire :ex1_c_expo_pre1_b_12_12
  wire :ex1_b_expo_pre1_b_0_0
  wire :ex1_b_expo_pre1_b_1_1
  wire :ex1_b_expo_pre1_b_2_2
  wire :ex1_b_expo_pre1_b_3_3
  wire :ex1_b_expo_pre1_b_4_4
  wire :ex1_b_expo_pre1_b_5_5
  wire :ex1_b_expo_pre1_b_6_6
  wire :ex1_b_expo_pre1_b_7_7
  wire :ex1_b_expo_pre1_b_8_8
  wire :ex1_b_expo_pre1_b_9_9
  wire :ex1_b_expo_pre1_b_10_10
  wire :ex1_b_expo_pre1_b_11_11
  wire :ex1_b_expo_pre1_b_12_12
  wire :ex1_s_expo_pre1_b_0_0
  wire :ex1_s_expo_pre1_b_1_1
  wire :ex1_s_expo_pre1_b_2_2
  wire :ex1_s_expo_pre1_b_3_3
  wire :ex1_s_expo_pre1_b_4_4
  wire :ex1_s_expo_pre1_b_5_5
  wire :ex1_s_expo_pre1_b_6_6
  wire :ex1_s_expo_pre1_b_7_7
  wire :ex1_s_expo_pre1_b_8_8
  wire :ex1_s_expo_pre1_b_9_9
  wire :ex1_s_expo_pre1_b_10_10
  wire :ex1_s_expo_pre1_b_11_11
  wire :ex1_s_expo_pre1_b_12_12
  wire :ex1_a_expo_pre2_b_0_0
  wire :ex1_a_expo_pre2_b_1_1
  wire :ex1_a_expo_pre2_b_2_2
  wire :ex1_a_expo_pre2_b_3_3
  wire :ex1_a_expo_pre2_b_4_4
  wire :ex1_a_expo_pre2_b_5_5
  wire :ex1_a_expo_pre2_b_6_6
  wire :ex1_a_expo_pre2_b_7_7
  wire :ex1_a_expo_pre2_b_8_8
  wire :ex1_a_expo_pre2_b_9_9
  wire :ex1_a_expo_pre2_b_10_10
  wire :ex1_a_expo_pre2_b_11_11
  wire :ex1_a_expo_pre2_b_12_12
  wire :ex1_c_expo_pre2_b_0_0
  wire :ex1_c_expo_pre2_b_1_1
  wire :ex1_c_expo_pre2_b_2_2
  wire :ex1_c_expo_pre2_b_3_3
  wire :ex1_c_expo_pre2_b_4_4
  wire :ex1_c_expo_pre2_b_5_5
  wire :ex1_c_expo_pre2_b_6_6
  wire :ex1_c_expo_pre2_b_7_7
  wire :ex1_c_expo_pre2_b_8_8
  wire :ex1_c_expo_pre2_b_9_9
  wire :ex1_c_expo_pre2_b_10_10
  wire :ex1_c_expo_pre2_b_11_11
  wire :ex1_c_expo_pre2_b_12_12
  wire :ex1_b_expo_pre2_b_0_0
  wire :ex1_b_expo_pre2_b_1_1
  wire :ex1_b_expo_pre2_b_2_2
  wire :ex1_b_expo_pre2_b_3_3
  wire :ex1_b_expo_pre2_b_4_4
  wire :ex1_b_expo_pre2_b_5_5
  wire :ex1_b_expo_pre2_b_6_6
  wire :ex1_b_expo_pre2_b_7_7
  wire :ex1_b_expo_pre2_b_8_8
  wire :ex1_b_expo_pre2_b_9_9
  wire :ex1_b_expo_pre2_b_10_10
  wire :ex1_b_expo_pre2_b_11_11
  wire :ex1_b_expo_pre2_b_12_12
  wire :ex1_s_expo_pre2_b_0_0
  wire :ex1_s_expo_pre2_b_1_1
  wire :ex1_s_expo_pre2_b_2_2
  wire :ex1_s_expo_pre2_b_3_3
  wire :ex1_s_expo_pre2_b_4_4
  wire :ex1_s_expo_pre2_b_5_5
  wire :ex1_s_expo_pre2_b_6_6
  wire :ex1_s_expo_pre2_b_7_7
  wire :ex1_s_expo_pre2_b_8_8
  wire :ex1_s_expo_pre2_b_9_9
  wire :ex1_s_expo_pre2_b_10_10
  wire :ex1_s_expo_pre2_b_11_11
  wire :ex1_s_expo_pre2_b_12_12
  wire :ex1_a_expo_pre3_b_0_0
  wire :ex1_a_expo_pre3_b_1_1
  wire :ex1_a_expo_pre3_b_2_2
  wire :ex1_a_expo_pre3_b_3_3
  wire :ex1_a_expo_pre3_b_4_4
  wire :ex1_a_expo_pre3_b_5_5
  wire :ex1_a_expo_pre3_b_6_6
  wire :ex1_a_expo_pre3_b_7_7
  wire :ex1_a_expo_pre3_b_8_8
  wire :ex1_a_expo_pre3_b_9_9
  wire :ex1_a_expo_pre3_b_10_10
  wire :ex1_c_expo_pre3_b_0_0
  wire :ex1_c_expo_pre3_b_1_1
  wire :ex1_c_expo_pre3_b_2_2
  wire :ex1_c_expo_pre3_b_3_3
  wire :ex1_c_expo_pre3_b_4_4
  wire :ex1_c_expo_pre3_b_5_5
  wire :ex1_c_expo_pre3_b_6_6
  wire :ex1_c_expo_pre3_b_7_7
  wire :ex1_c_expo_pre3_b_8_8
  wire :ex1_c_expo_pre3_b_9_9
  wire :ex1_b_expo_pre3_b_0_0
  wire :ex1_b_expo_pre3_b_1_1
  wire :ex1_b_expo_pre3_b_2_2
  wire :ex1_b_expo_pre3_b_3_3
  wire :ex1_b_expo_pre3_b_4_4
  wire :ex1_b_expo_pre3_b_5_5
  wire :ex1_b_expo_pre3_b_6_6
  wire :ex1_b_expo_pre3_b_7_7
  wire :ex1_b_expo_pre3_b_8_8
  wire :ex1_b_expo_pre3_b_9_9
  wire :ex1_a_expo_pre_0_0
  wire :ex1_a_expo_pre_1_1
  wire :ex1_a_expo_pre_2_2
  wire :ex1_a_expo_pre_3_3
  wire :ex1_a_expo_pre_4_4
  wire :ex1_a_expo_pre_5_5
  wire :ex1_a_expo_pre_6_6
  wire :ex1_a_expo_pre_7_7
  wire :ex1_a_expo_pre_8_8
  wire :ex1_a_expo_pre_9_9
  wire :ex1_a_expo_pre_10_10
  wire :ex1_a_expo_pre_11_11
  wire :ex1_a_expo_pre_12_12
  wire :ex1_c_expo_pre_0_0
  wire :ex1_c_expo_pre_1_1
  wire :ex1_c_expo_pre_2_2
  wire :ex1_c_expo_pre_3_3
  wire :ex1_c_expo_pre_4_4
  wire :ex1_c_expo_pre_5_5
  wire :ex1_c_expo_pre_6_6
  wire :ex1_c_expo_pre_7_7
  wire :ex1_c_expo_pre_8_8
  wire :ex1_c_expo_pre_9_9
  wire :ex1_c_expo_pre_10_10
  wire :ex1_c_expo_pre_11_11
  wire :ex1_c_expo_pre_12_12
  wire :ex1_b_expo_pre_0_0
  wire :ex1_b_expo_pre_1_1
  wire :ex1_b_expo_pre_2_2
  wire :ex1_b_expo_pre_3_3
  wire :ex1_b_expo_pre_4_4
  wire :ex1_b_expo_pre_5_5
  wire :ex1_b_expo_pre_6_6
  wire :ex1_b_expo_pre_7_7
  wire :ex1_b_expo_pre_8_8
  wire :ex1_b_expo_pre_9_9
  wire :ex1_b_expo_pre_10_10
  wire :ex1_b_expo_pre_11_11
  wire :ex1_b_expo_pre_12_12
  wire :ex1_s_expo_pre_0_0
  wire :ex1_s_expo_pre_1_1
  wire :ex1_s_expo_pre_2_2
  wire :ex1_s_expo_pre_3_3
  wire :ex1_s_expo_pre_4_4
  wire :ex1_s_expo_pre_5_5
  wire :ex1_s_expo_pre_6_6
  wire :ex1_s_expo_pre_7_7
  wire :ex1_s_expo_pre_8_8
  wire :ex1_s_expo_pre_9_9
  wire :ex1_s_expo_pre_10_10
  wire :ex1_s_expo_pre_11_11
  wire :ex1_s_expo_pre_12_12
  wire :ex1_c_frac_pre3_b_0_0
  wire :ex1_c_frac_pre3_b_1_1
  wire :ex1_c_frac_pre3_b_2_2
  wire :ex1_c_frac_pre3_b_3_3
  wire :ex1_c_frac_pre3_b_4_4
  wire :ex1_c_frac_pre3_b_5_5
  wire :ex1_c_frac_pre3_b_6_6
  wire :ex1_c_frac_pre3_b_7_7
  wire :ex1_c_frac_pre3_b_8_8
  wire :ex1_c_frac_pre3_b_9_9
  wire :ex1_c_frac_pre3_b_10_10
  wire :ex1_c_frac_pre3_b_11_11
  wire :ex1_c_frac_pre3_b_12_12
  wire :ex1_c_frac_pre3_b_13_13
  wire :ex1_c_frac_pre3_b_14_14
  wire :ex1_c_frac_pre3_b_15_15
  wire :ex1_c_frac_pre3_b_16_16
  wire :ex1_c_frac_pre3_b_17_17
  wire :ex1_c_frac_pre3_b_18_18
  wire :ex1_c_frac_pre3_b_19_19
  wire :ex1_c_frac_pre3_b_20_20
  wire :ex1_c_frac_pre3_b_21_21
  wire :ex1_c_frac_pre3_b_22_22
  wire :ex1_c_frac_pre3_b_23_23
  wire :ex1_c_frac_pre3_b_24_24
  wire :ex1_c_frac_pre3_b_25_25
  wire :ex1_c_frac_pre3_b_26_26
  wire :ex1_c_frac_pre3_b_27_27
  wire :ex1_c_frac_pre3_b_28_28
  wire :ex1_c_frac_pre3_b_29_29
  wire :ex1_c_frac_pre3_b_30_30
  wire :ex1_c_frac_pre3_b_31_31
  wire :ex1_c_frac_pre3_b_32_32
  wire :ex1_c_frac_pre3_b_33_33
  wire :ex1_c_frac_pre3_b_34_34
  wire :ex1_c_frac_pre3_b_35_35
  wire :ex1_c_frac_pre3_b_36_36
  wire :ex1_c_frac_pre3_b_37_37
  wire :ex1_c_frac_pre3_b_38_38
  wire :ex1_c_frac_pre3_b_39_39
  wire :ex1_c_frac_pre3_b_40_40
  wire :ex1_c_frac_pre3_b_41_41
  wire :ex1_c_frac_pre3_b_42_42
  wire :ex1_c_frac_pre3_b_43_43
  wire :ex1_c_frac_pre3_b_44_44
  wire :ex1_c_frac_pre3_b_45_45
  wire :ex1_c_frac_pre3_b_46_46
  wire :ex1_c_frac_pre3_b_47_47
  wire :ex1_c_frac_pre3_b_48_48
  wire :ex1_c_frac_pre3_b_49_49
  wire :ex1_c_frac_pre3_b_50_50
  wire :ex1_c_frac_pre3_b_51_51
  wire :ex1_c_frac_pre3_b_52_52
  wire :ex1_b_frac_pre3_b_0_0
  wire :ex1_b_frac_pre3_b_1_1
  wire :ex1_a_frac_pre1_b_0_0
  wire :ex1_a_frac_pre1_b_1_1
  wire :ex1_a_frac_pre1_b_2_2
  wire :ex1_a_frac_pre1_b_3_3
  wire :ex1_a_frac_pre1_b_4_4
  wire :ex1_a_frac_pre1_b_5_5
  wire :ex1_a_frac_pre1_b_6_6
  wire :ex1_a_frac_pre1_b_7_7
  wire :ex1_a_frac_pre1_b_8_8
  wire :ex1_a_frac_pre1_b_9_9
  wire :ex1_a_frac_pre1_b_10_10
  wire :ex1_a_frac_pre1_b_11_11
  wire :ex1_a_frac_pre1_b_12_12
  wire :ex1_a_frac_pre1_b_13_13
  wire :ex1_a_frac_pre1_b_14_14
  wire :ex1_a_frac_pre1_b_15_15
  wire :ex1_a_frac_pre1_b_16_16
  wire :ex1_a_frac_pre1_b_17_17
  wire :ex1_a_frac_pre1_b_18_18
  wire :ex1_a_frac_pre1_b_19_19
  wire :ex1_a_frac_pre1_b_20_20
  wire :ex1_a_frac_pre1_b_21_21
  wire :ex1_a_frac_pre1_b_22_22
  wire :ex1_a_frac_pre1_b_23_23
  wire :ex1_a_frac_pre1_b_24_24
  wire :ex1_a_frac_pre1_b_25_25
  wire :ex1_a_frac_pre1_b_26_26
  wire :ex1_a_frac_pre1_b_27_27
  wire :ex1_a_frac_pre1_b_28_28
  wire :ex1_a_frac_pre1_b_29_29
  wire :ex1_a_frac_pre1_b_30_30
  wire :ex1_a_frac_pre1_b_31_31
  wire :ex1_a_frac_pre1_b_32_32
  wire :ex1_a_frac_pre1_b_33_33
  wire :ex1_a_frac_pre1_b_34_34
  wire :ex1_a_frac_pre1_b_35_35
  wire :ex1_a_frac_pre1_b_36_36
  wire :ex1_a_frac_pre1_b_37_37
  wire :ex1_a_frac_pre1_b_38_38
  wire :ex1_a_frac_pre1_b_39_39
  wire :ex1_a_frac_pre1_b_40_40
  wire :ex1_a_frac_pre1_b_41_41
  wire :ex1_a_frac_pre1_b_42_42
  wire :ex1_a_frac_pre1_b_43_43
  wire :ex1_a_frac_pre1_b_44_44
  wire :ex1_a_frac_pre1_b_45_45
  wire :ex1_a_frac_pre1_b_46_46
  wire :ex1_a_frac_pre1_b_47_47
  wire :ex1_a_frac_pre1_b_48_48
  wire :ex1_a_frac_pre1_b_49_49
  wire :ex1_a_frac_pre1_b_50_50
  wire :ex1_a_frac_pre1_b_51_51
  wire :ex1_a_frac_pre1_b_52_52
  wire :ex1_c_frac_pre1_b_0_0
  wire :ex1_c_frac_pre1_b_1_1
  wire :ex1_c_frac_pre1_b_2_2
  wire :ex1_c_frac_pre1_b_3_3
  wire :ex1_c_frac_pre1_b_4_4
  wire :ex1_c_frac_pre1_b_5_5
  wire :ex1_c_frac_pre1_b_6_6
  wire :ex1_c_frac_pre1_b_7_7
  wire :ex1_c_frac_pre1_b_8_8
  wire :ex1_c_frac_pre1_b_9_9
  wire :ex1_c_frac_pre1_b_10_10
  wire :ex1_c_frac_pre1_b_11_11
  wire :ex1_c_frac_pre1_b_12_12
  wire :ex1_c_frac_pre1_b_13_13
  wire :ex1_c_frac_pre1_b_14_14
  wire :ex1_c_frac_pre1_b_15_15
  wire :ex1_c_frac_pre1_b_16_16
  wire :ex1_c_frac_pre1_b_17_17
  wire :ex1_c_frac_pre1_b_18_18
  wire :ex1_c_frac_pre1_b_19_19
  wire :ex1_c_frac_pre1_b_20_20
  wire :ex1_c_frac_pre1_b_21_21
  wire :ex1_c_frac_pre1_b_22_22
  wire :ex1_c_frac_pre1_b_23_23
  wire :ex1_c_frac_pre1_b_24_24
  wire :ex1_c_frac_pre1_b_25_25
  wire :ex1_c_frac_pre1_b_26_26
  wire :ex1_c_frac_pre1_b_27_27
  wire :ex1_c_frac_pre1_b_28_28
  wire :ex1_c_frac_pre1_b_29_29
  wire :ex1_c_frac_pre1_b_30_30
  wire :ex1_c_frac_pre1_b_31_31
  wire :ex1_c_frac_pre1_b_32_32
  wire :ex1_c_frac_pre1_b_33_33
  wire :ex1_c_frac_pre1_b_34_34
  wire :ex1_c_frac_pre1_b_35_35
  wire :ex1_c_frac_pre1_b_36_36
  wire :ex1_c_frac_pre1_b_37_37
  wire :ex1_c_frac_pre1_b_38_38
  wire :ex1_c_frac_pre1_b_39_39
  wire :ex1_c_frac_pre1_b_40_40
  wire :ex1_c_frac_pre1_b_41_41
  wire :ex1_c_frac_pre1_b_42_42
  wire :ex1_c_frac_pre1_b_43_43
  wire :ex1_c_frac_pre1_b_44_44
  wire :ex1_c_frac_pre1_b_45_45
  wire :ex1_c_frac_pre1_b_46_46
  wire :ex1_c_frac_pre1_b_47_47
  wire :ex1_c_frac_pre1_b_48_48
  wire :ex1_c_frac_pre1_b_49_49
  wire :ex1_c_frac_pre1_b_50_50
  wire :ex1_c_frac_pre1_b_51_51
  wire :ex1_c_frac_pre1_b_52_52
  wire :ex1_b_frac_pre1_b_0_0
  wire :ex1_b_frac_pre1_b_1_1
  wire :ex1_b_frac_pre1_b_2_2
  wire :ex1_b_frac_pre1_b_3_3
  wire :ex1_b_frac_pre1_b_4_4
  wire :ex1_b_frac_pre1_b_5_5
  wire :ex1_b_frac_pre1_b_6_6
  wire :ex1_b_frac_pre1_b_7_7
  wire :ex1_b_frac_pre1_b_8_8
  wire :ex1_b_frac_pre1_b_9_9
  wire :ex1_b_frac_pre1_b_10_10
  wire :ex1_b_frac_pre1_b_11_11
  wire :ex1_b_frac_pre1_b_12_12
  wire :ex1_b_frac_pre1_b_13_13
  wire :ex1_b_frac_pre1_b_14_14
  wire :ex1_b_frac_pre1_b_15_15
  wire :ex1_b_frac_pre1_b_16_16
  wire :ex1_b_frac_pre1_b_17_17
  wire :ex1_b_frac_pre1_b_18_18
  wire :ex1_b_frac_pre1_b_19_19
  wire :ex1_b_frac_pre1_b_20_20
  wire :ex1_b_frac_pre1_b_21_21
  wire :ex1_b_frac_pre1_b_22_22
  wire :ex1_b_frac_pre1_b_23_23
  wire :ex1_b_frac_pre1_b_24_24
  wire :ex1_b_frac_pre1_b_25_25
  wire :ex1_b_frac_pre1_b_26_26
  wire :ex1_b_frac_pre1_b_27_27
  wire :ex1_b_frac_pre1_b_28_28
  wire :ex1_b_frac_pre1_b_29_29
  wire :ex1_b_frac_pre1_b_30_30
  wire :ex1_b_frac_pre1_b_31_31
  wire :ex1_b_frac_pre1_b_32_32
  wire :ex1_b_frac_pre1_b_33_33
  wire :ex1_b_frac_pre1_b_34_34
  wire :ex1_b_frac_pre1_b_35_35
  wire :ex1_b_frac_pre1_b_36_36
  wire :ex1_b_frac_pre1_b_37_37
  wire :ex1_b_frac_pre1_b_38_38
  wire :ex1_b_frac_pre1_b_39_39
  wire :ex1_b_frac_pre1_b_40_40
  wire :ex1_b_frac_pre1_b_41_41
  wire :ex1_b_frac_pre1_b_42_42
  wire :ex1_b_frac_pre1_b_43_43
  wire :ex1_b_frac_pre1_b_44_44
  wire :ex1_b_frac_pre1_b_45_45
  wire :ex1_b_frac_pre1_b_46_46
  wire :ex1_b_frac_pre1_b_47_47
  wire :ex1_b_frac_pre1_b_48_48
  wire :ex1_b_frac_pre1_b_49_49
  wire :ex1_b_frac_pre1_b_50_50
  wire :ex1_b_frac_pre1_b_51_51
  wire :ex1_b_frac_pre1_b_52_52
  wire :ex1_s_frac_pre1_b_0_0
  wire :ex1_s_frac_pre1_b_1_1
  wire :ex1_s_frac_pre1_b_2_2
  wire :ex1_s_frac_pre1_b_3_3
  wire :ex1_s_frac_pre1_b_4_4
  wire :ex1_s_frac_pre1_b_5_5
  wire :ex1_s_frac_pre1_b_6_6
  wire :ex1_s_frac_pre1_b_7_7
  wire :ex1_s_frac_pre1_b_8_8
  wire :ex1_s_frac_pre1_b_9_9
  wire :ex1_s_frac_pre1_b_10_10
  wire :ex1_s_frac_pre1_b_11_11
  wire :ex1_s_frac_pre1_b_12_12
  wire :ex1_s_frac_pre1_b_13_13
  wire :ex1_s_frac_pre1_b_14_14
  wire :ex1_s_frac_pre1_b_15_15
  wire :ex1_s_frac_pre1_b_16_16
  wire :ex1_s_frac_pre1_b_17_17
  wire :ex1_s_frac_pre1_b_18_18
  wire :ex1_s_frac_pre1_b_19_19
  wire :ex1_s_frac_pre1_b_20_20
  wire :ex1_s_frac_pre1_b_21_21
  wire :ex1_s_frac_pre1_b_22_22
  wire :ex1_s_frac_pre1_b_23_23
  wire :ex1_s_frac_pre1_b_24_24
  wire :ex1_s_frac_pre1_b_25_25
  wire :ex1_s_frac_pre1_b_26_26
  wire :ex1_s_frac_pre1_b_27_27
  wire :ex1_s_frac_pre1_b_28_28
  wire :ex1_s_frac_pre1_b_29_29
  wire :ex1_s_frac_pre1_b_30_30
  wire :ex1_s_frac_pre1_b_31_31
  wire :ex1_s_frac_pre1_b_32_32
  wire :ex1_s_frac_pre1_b_33_33
  wire :ex1_s_frac_pre1_b_34_34
  wire :ex1_s_frac_pre1_b_35_35
  wire :ex1_s_frac_pre1_b_36_36
  wire :ex1_s_frac_pre1_b_37_37
  wire :ex1_s_frac_pre1_b_38_38
  wire :ex1_s_frac_pre1_b_39_39
  wire :ex1_s_frac_pre1_b_40_40
  wire :ex1_s_frac_pre1_b_41_41
  wire :ex1_s_frac_pre1_b_42_42
  wire :ex1_s_frac_pre1_b_43_43
  wire :ex1_s_frac_pre1_b_44_44
  wire :ex1_s_frac_pre1_b_45_45
  wire :ex1_s_frac_pre1_b_46_46
  wire :ex1_s_frac_pre1_b_47_47
  wire :ex1_s_frac_pre1_b_48_48
  wire :ex1_s_frac_pre1_b_49_49
  wire :ex1_s_frac_pre1_b_50_50
  wire :ex1_s_frac_pre1_b_51_51
  wire :ex1_s_frac_pre1_b_52_52
  wire :ex1_a_frac_pre2_b_0_0
  wire :ex1_a_frac_pre2_b_1_1
  wire :ex1_a_frac_pre2_b_2_2
  wire :ex1_a_frac_pre2_b_3_3
  wire :ex1_a_frac_pre2_b_4_4
  wire :ex1_a_frac_pre2_b_5_5
  wire :ex1_a_frac_pre2_b_6_6
  wire :ex1_a_frac_pre2_b_7_7
  wire :ex1_a_frac_pre2_b_8_8
  wire :ex1_a_frac_pre2_b_9_9
  wire :ex1_a_frac_pre2_b_10_10
  wire :ex1_a_frac_pre2_b_11_11
  wire :ex1_a_frac_pre2_b_12_12
  wire :ex1_a_frac_pre2_b_13_13
  wire :ex1_a_frac_pre2_b_14_14
  wire :ex1_a_frac_pre2_b_15_15
  wire :ex1_a_frac_pre2_b_16_16
  wire :ex1_a_frac_pre2_b_17_17
  wire :ex1_a_frac_pre2_b_18_18
  wire :ex1_a_frac_pre2_b_19_19
  wire :ex1_a_frac_pre2_b_20_20
  wire :ex1_a_frac_pre2_b_21_21
  wire :ex1_a_frac_pre2_b_22_22
  wire :ex1_a_frac_pre2_b_23_23
  wire :ex1_a_frac_pre2_b_24_24
  wire :ex1_a_frac_pre2_b_25_25
  wire :ex1_a_frac_pre2_b_26_26
  wire :ex1_a_frac_pre2_b_27_27
  wire :ex1_a_frac_pre2_b_28_28
  wire :ex1_a_frac_pre2_b_29_29
  wire :ex1_a_frac_pre2_b_30_30
  wire :ex1_a_frac_pre2_b_31_31
  wire :ex1_a_frac_pre2_b_32_32
  wire :ex1_a_frac_pre2_b_33_33
  wire :ex1_a_frac_pre2_b_34_34
  wire :ex1_a_frac_pre2_b_35_35
  wire :ex1_a_frac_pre2_b_36_36
  wire :ex1_a_frac_pre2_b_37_37
  wire :ex1_a_frac_pre2_b_38_38
  wire :ex1_a_frac_pre2_b_39_39
  wire :ex1_a_frac_pre2_b_40_40
  wire :ex1_a_frac_pre2_b_41_41
  wire :ex1_a_frac_pre2_b_42_42
  wire :ex1_a_frac_pre2_b_43_43
  wire :ex1_a_frac_pre2_b_44_44
  wire :ex1_a_frac_pre2_b_45_45
  wire :ex1_a_frac_pre2_b_46_46
  wire :ex1_a_frac_pre2_b_47_47
  wire :ex1_a_frac_pre2_b_48_48
  wire :ex1_a_frac_pre2_b_49_49
  wire :ex1_a_frac_pre2_b_50_50
  wire :ex1_a_frac_pre2_b_51_51
  wire :ex1_a_frac_pre2_b_52_52
  wire :ex1_c_frac_pre2_b_0_0
  wire :ex1_c_frac_pre2_b_1_1
  wire :ex1_c_frac_pre2_b_2_2
  wire :ex1_c_frac_pre2_b_3_3
  wire :ex1_c_frac_pre2_b_4_4
  wire :ex1_c_frac_pre2_b_5_5
  wire :ex1_c_frac_pre2_b_6_6
  wire :ex1_c_frac_pre2_b_7_7
  wire :ex1_c_frac_pre2_b_8_8
  wire :ex1_c_frac_pre2_b_9_9
  wire :ex1_c_frac_pre2_b_10_10
  wire :ex1_c_frac_pre2_b_11_11
  wire :ex1_c_frac_pre2_b_12_12
  wire :ex1_c_frac_pre2_b_13_13
  wire :ex1_c_frac_pre2_b_14_14
  wire :ex1_c_frac_pre2_b_15_15
  wire :ex1_c_frac_pre2_b_16_16
  wire :ex1_c_frac_pre2_b_17_17
  wire :ex1_c_frac_pre2_b_18_18
  wire :ex1_c_frac_pre2_b_19_19
  wire :ex1_c_frac_pre2_b_20_20
  wire :ex1_c_frac_pre2_b_21_21
  wire :ex1_c_frac_pre2_b_22_22
  wire :ex1_c_frac_pre2_b_23_23
  wire :ex1_c_frac_pre2_b_24_24
  wire :ex1_c_frac_pre2_b_25_25
  wire :ex1_c_frac_pre2_b_26_26
  wire :ex1_c_frac_pre2_b_27_27
  wire :ex1_c_frac_pre2_b_28_28
  wire :ex1_c_frac_pre2_b_29_29
  wire :ex1_c_frac_pre2_b_30_30
  wire :ex1_c_frac_pre2_b_31_31
  wire :ex1_c_frac_pre2_b_32_32
  wire :ex1_c_frac_pre2_b_33_33
  wire :ex1_c_frac_pre2_b_34_34
  wire :ex1_c_frac_pre2_b_35_35
  wire :ex1_c_frac_pre2_b_36_36
  wire :ex1_c_frac_pre2_b_37_37
  wire :ex1_c_frac_pre2_b_38_38
  wire :ex1_c_frac_pre2_b_39_39
  wire :ex1_c_frac_pre2_b_40_40
  wire :ex1_c_frac_pre2_b_41_41
  wire :ex1_c_frac_pre2_b_42_42
  wire :ex1_c_frac_pre2_b_43_43
  wire :ex1_c_frac_pre2_b_44_44
  wire :ex1_c_frac_pre2_b_45_45
  wire :ex1_c_frac_pre2_b_46_46
  wire :ex1_c_frac_pre2_b_47_47
  wire :ex1_c_frac_pre2_b_48_48
  wire :ex1_c_frac_pre2_b_49_49
  wire :ex1_c_frac_pre2_b_50_50
  wire :ex1_c_frac_pre2_b_51_51
  wire :ex1_c_frac_pre2_b_52_52
  wire :ex1_b_frac_pre2_b_0_0
  wire :ex1_b_frac_pre2_b_1_1
  wire :ex1_b_frac_pre2_b_2_2
  wire :ex1_b_frac_pre2_b_3_3
  wire :ex1_b_frac_pre2_b_4_4
  wire :ex1_b_frac_pre2_b_5_5
  wire :ex1_b_frac_pre2_b_6_6
  wire :ex1_b_frac_pre2_b_7_7
  wire :ex1_b_frac_pre2_b_8_8
  wire :ex1_b_frac_pre2_b_9_9
  wire :ex1_b_frac_pre2_b_10_10
  wire :ex1_b_frac_pre2_b_11_11
  wire :ex1_b_frac_pre2_b_12_12
  wire :ex1_b_frac_pre2_b_13_13
  wire :ex1_b_frac_pre2_b_14_14
  wire :ex1_b_frac_pre2_b_15_15
  wire :ex1_b_frac_pre2_b_16_16
  wire :ex1_b_frac_pre2_b_17_17
  wire :ex1_b_frac_pre2_b_18_18
  wire :ex1_b_frac_pre2_b_19_19
  wire :ex1_b_frac_pre2_b_20_20
  wire :ex1_b_frac_pre2_b_21_21
  wire :ex1_b_frac_pre2_b_22_22
  wire :ex1_b_frac_pre2_b_23_23
  wire :ex1_b_frac_pre2_b_24_24
  wire :ex1_b_frac_pre2_b_25_25
  wire :ex1_b_frac_pre2_b_26_26
  wire :ex1_b_frac_pre2_b_27_27
  wire :ex1_b_frac_pre2_b_28_28
  wire :ex1_b_frac_pre2_b_29_29
  wire :ex1_b_frac_pre2_b_30_30
  wire :ex1_b_frac_pre2_b_31_31
  wire :ex1_b_frac_pre2_b_32_32
  wire :ex1_b_frac_pre2_b_33_33
  wire :ex1_b_frac_pre2_b_34_34
  wire :ex1_b_frac_pre2_b_35_35
  wire :ex1_b_frac_pre2_b_36_36
  wire :ex1_b_frac_pre2_b_37_37
  wire :ex1_b_frac_pre2_b_38_38
  wire :ex1_b_frac_pre2_b_39_39
  wire :ex1_b_frac_pre2_b_40_40
  wire :ex1_b_frac_pre2_b_41_41
  wire :ex1_b_frac_pre2_b_42_42
  wire :ex1_b_frac_pre2_b_43_43
  wire :ex1_b_frac_pre2_b_44_44
  wire :ex1_b_frac_pre2_b_45_45
  wire :ex1_b_frac_pre2_b_46_46
  wire :ex1_b_frac_pre2_b_47_47
  wire :ex1_b_frac_pre2_b_48_48
  wire :ex1_b_frac_pre2_b_49_49
  wire :ex1_b_frac_pre2_b_50_50
  wire :ex1_b_frac_pre2_b_51_51
  wire :ex1_b_frac_pre2_b_52_52
  wire :ex1_s_frac_pre2_b_0_0
  wire :ex1_s_frac_pre2_b_1_1
  wire :ex1_s_frac_pre2_b_2_2
  wire :ex1_s_frac_pre2_b_3_3
  wire :ex1_s_frac_pre2_b_4_4
  wire :ex1_s_frac_pre2_b_5_5
  wire :ex1_s_frac_pre2_b_6_6
  wire :ex1_s_frac_pre2_b_7_7
  wire :ex1_s_frac_pre2_b_8_8
  wire :ex1_s_frac_pre2_b_9_9
  wire :ex1_s_frac_pre2_b_10_10
  wire :ex1_s_frac_pre2_b_11_11
  wire :ex1_s_frac_pre2_b_12_12
  wire :ex1_s_frac_pre2_b_13_13
  wire :ex1_s_frac_pre2_b_14_14
  wire :ex1_s_frac_pre2_b_15_15
  wire :ex1_s_frac_pre2_b_16_16
  wire :ex1_s_frac_pre2_b_17_17
  wire :ex1_s_frac_pre2_b_18_18
  wire :ex1_s_frac_pre2_b_19_19
  wire :ex1_s_frac_pre2_b_20_20
  wire :ex1_s_frac_pre2_b_21_21
  wire :ex1_s_frac_pre2_b_22_22
  wire :ex1_s_frac_pre2_b_23_23
  wire :ex1_s_frac_pre2_b_24_24
  wire :ex1_s_frac_pre2_b_25_25
  wire :ex1_s_frac_pre2_b_26_26
  wire :ex1_s_frac_pre2_b_27_27
  wire :ex1_s_frac_pre2_b_28_28
  wire :ex1_s_frac_pre2_b_29_29
  wire :ex1_s_frac_pre2_b_30_30
  wire :ex1_s_frac_pre2_b_31_31
  wire :ex1_s_frac_pre2_b_32_32
  wire :ex1_s_frac_pre2_b_33_33
  wire :ex1_s_frac_pre2_b_34_34
  wire :ex1_s_frac_pre2_b_35_35
  wire :ex1_s_frac_pre2_b_36_36
  wire :ex1_s_frac_pre2_b_37_37
  wire :ex1_s_frac_pre2_b_38_38
  wire :ex1_s_frac_pre2_b_39_39
  wire :ex1_s_frac_pre2_b_40_40
  wire :ex1_s_frac_pre2_b_41_41
  wire :ex1_s_frac_pre2_b_42_42
  wire :ex1_s_frac_pre2_b_43_43
  wire :ex1_s_frac_pre2_b_44_44
  wire :ex1_s_frac_pre2_b_45_45
  wire :ex1_s_frac_pre2_b_46_46
  wire :ex1_s_frac_pre2_b_47_47
  wire :ex1_s_frac_pre2_b_48_48
  wire :ex1_s_frac_pre2_b_49_49
  wire :ex1_s_frac_pre2_b_50_50
  wire :ex1_s_frac_pre2_b_51_51
  wire :ex1_s_frac_pre2_b_52_52
  wire :ex1_a_frac_pre_0_0
  wire :ex1_a_frac_pre_1_1
  wire :ex1_a_frac_pre_2_2
  wire :ex1_a_frac_pre_3_3
  wire :ex1_a_frac_pre_4_4
  wire :ex1_a_frac_pre_5_5
  wire :ex1_a_frac_pre_6_6
  wire :ex1_a_frac_pre_7_7
  wire :ex1_a_frac_pre_8_8
  wire :ex1_a_frac_pre_9_9
  wire :ex1_a_frac_pre_10_10
  wire :ex1_a_frac_pre_11_11
  wire :ex1_a_frac_pre_12_12
  wire :ex1_a_frac_pre_13_13
  wire :ex1_a_frac_pre_14_14
  wire :ex1_a_frac_pre_15_15
  wire :ex1_a_frac_pre_16_16
  wire :ex1_a_frac_pre_17_17
  wire :ex1_a_frac_pre_18_18
  wire :ex1_a_frac_pre_19_19
  wire :ex1_a_frac_pre_20_20
  wire :ex1_a_frac_pre_21_21
  wire :ex1_a_frac_pre_22_22
  wire :ex1_a_frac_pre_23_23
  wire :ex1_a_frac_pre_24_24
  wire :ex1_a_frac_pre_25_25
  wire :ex1_a_frac_pre_26_26
  wire :ex1_a_frac_pre_27_27
  wire :ex1_a_frac_pre_28_28
  wire :ex1_a_frac_pre_29_29
  wire :ex1_a_frac_pre_30_30
  wire :ex1_a_frac_pre_31_31
  wire :ex1_a_frac_pre_32_32
  wire :ex1_a_frac_pre_33_33
  wire :ex1_a_frac_pre_34_34
  wire :ex1_a_frac_pre_35_35
  wire :ex1_a_frac_pre_36_36
  wire :ex1_a_frac_pre_37_37
  wire :ex1_a_frac_pre_38_38
  wire :ex1_a_frac_pre_39_39
  wire :ex1_a_frac_pre_40_40
  wire :ex1_a_frac_pre_41_41
  wire :ex1_a_frac_pre_42_42
  wire :ex1_a_frac_pre_43_43
  wire :ex1_a_frac_pre_44_44
  wire :ex1_a_frac_pre_45_45
  wire :ex1_a_frac_pre_46_46
  wire :ex1_a_frac_pre_47_47
  wire :ex1_a_frac_pre_48_48
  wire :ex1_a_frac_pre_49_49
  wire :ex1_a_frac_pre_50_50
  wire :ex1_a_frac_pre_51_51
  wire :ex1_a_frac_pre_52_52
  wire :ex1_c_frac_pre_0_0
  wire :ex1_c_frac_pre_1_1
  wire :ex1_c_frac_pre_2_2
  wire :ex1_c_frac_pre_3_3
  wire :ex1_c_frac_pre_4_4
  wire :ex1_c_frac_pre_5_5
  wire :ex1_c_frac_pre_6_6
  wire :ex1_c_frac_pre_7_7
  wire :ex1_c_frac_pre_8_8
  wire :ex1_c_frac_pre_9_9
  wire :ex1_c_frac_pre_10_10
  wire :ex1_c_frac_pre_11_11
  wire :ex1_c_frac_pre_12_12
  wire :ex1_c_frac_pre_13_13
  wire :ex1_c_frac_pre_14_14
  wire :ex1_c_frac_pre_15_15
  wire :ex1_c_frac_pre_16_16
  wire :ex1_c_frac_pre_17_17
  wire :ex1_c_frac_pre_18_18
  wire :ex1_c_frac_pre_19_19
  wire :ex1_c_frac_pre_20_20
  wire :ex1_c_frac_pre_21_21
  wire :ex1_c_frac_pre_22_22
  wire :ex1_c_frac_pre_23_23
  wire :ex1_c_frac_pre_24_24
  wire :ex1_c_frac_pre_25_25
  wire :ex1_c_frac_pre_26_26
  wire :ex1_c_frac_pre_27_27
  wire :ex1_c_frac_pre_28_28
  wire :ex1_c_frac_pre_29_29
  wire :ex1_c_frac_pre_30_30
  wire :ex1_c_frac_pre_31_31
  wire :ex1_c_frac_pre_32_32
  wire :ex1_c_frac_pre_33_33
  wire :ex1_c_frac_pre_34_34
  wire :ex1_c_frac_pre_35_35
  wire :ex1_c_frac_pre_36_36
  wire :ex1_c_frac_pre_37_37
  wire :ex1_c_frac_pre_38_38
  wire :ex1_c_frac_pre_39_39
  wire :ex1_c_frac_pre_40_40
  wire :ex1_c_frac_pre_41_41
  wire :ex1_c_frac_pre_42_42
  wire :ex1_c_frac_pre_43_43
  wire :ex1_c_frac_pre_44_44
  wire :ex1_c_frac_pre_45_45
  wire :ex1_c_frac_pre_46_46
  wire :ex1_c_frac_pre_47_47
  wire :ex1_c_frac_pre_48_48
  wire :ex1_c_frac_pre_49_49
  wire :ex1_c_frac_pre_50_50
  wire :ex1_c_frac_pre_51_51
  wire :ex1_c_frac_pre_52_52
  wire :ex1_b_frac_pre_0_0
  wire :ex1_b_frac_pre_1_1
  wire :ex1_b_frac_pre_2_2
  wire :ex1_b_frac_pre_3_3
  wire :ex1_b_frac_pre_4_4
  wire :ex1_b_frac_pre_5_5
  wire :ex1_b_frac_pre_6_6
  wire :ex1_b_frac_pre_7_7
  wire :ex1_b_frac_pre_8_8
  wire :ex1_b_frac_pre_9_9
  wire :ex1_b_frac_pre_10_10
  wire :ex1_b_frac_pre_11_11
  wire :ex1_b_frac_pre_12_12
  wire :ex1_b_frac_pre_13_13
  wire :ex1_b_frac_pre_14_14
  wire :ex1_b_frac_pre_15_15
  wire :ex1_b_frac_pre_16_16
  wire :ex1_b_frac_pre_17_17
  wire :ex1_b_frac_pre_18_18
  wire :ex1_b_frac_pre_19_19
  wire :ex1_b_frac_pre_20_20
  wire :ex1_b_frac_pre_21_21
  wire :ex1_b_frac_pre_22_22
  wire :ex1_b_frac_pre_23_23
  wire :ex1_b_frac_pre_24_24
  wire :ex1_b_frac_pre_25_25
  wire :ex1_b_frac_pre_26_26
  wire :ex1_b_frac_pre_27_27
  wire :ex1_b_frac_pre_28_28
  wire :ex1_b_frac_pre_29_29
  wire :ex1_b_frac_pre_30_30
  wire :ex1_b_frac_pre_31_31
  wire :ex1_b_frac_pre_32_32
  wire :ex1_b_frac_pre_33_33
  wire :ex1_b_frac_pre_34_34
  wire :ex1_b_frac_pre_35_35
  wire :ex1_b_frac_pre_36_36
  wire :ex1_b_frac_pre_37_37
  wire :ex1_b_frac_pre_38_38
  wire :ex1_b_frac_pre_39_39
  wire :ex1_b_frac_pre_40_40
  wire :ex1_b_frac_pre_41_41
  wire :ex1_b_frac_pre_42_42
  wire :ex1_b_frac_pre_43_43
  wire :ex1_b_frac_pre_44_44
  wire :ex1_b_frac_pre_45_45
  wire :ex1_b_frac_pre_46_46
  wire :ex1_b_frac_pre_47_47
  wire :ex1_b_frac_pre_48_48
  wire :ex1_b_frac_pre_49_49
  wire :ex1_b_frac_pre_50_50
  wire :ex1_b_frac_pre_51_51
  wire :ex1_b_frac_pre_52_52
  wire :ex1_s_frac_pre_0_0
  wire :ex1_s_frac_pre_1_1
  wire :ex1_s_frac_pre_2_2
  wire :ex1_s_frac_pre_3_3
  wire :ex1_s_frac_pre_4_4
  wire :ex1_s_frac_pre_5_5
  wire :ex1_s_frac_pre_6_6
  wire :ex1_s_frac_pre_7_7
  wire :ex1_s_frac_pre_8_8
  wire :ex1_s_frac_pre_9_9
  wire :ex1_s_frac_pre_10_10
  wire :ex1_s_frac_pre_11_11
  wire :ex1_s_frac_pre_12_12
  wire :ex1_s_frac_pre_13_13
  wire :ex1_s_frac_pre_14_14
  wire :ex1_s_frac_pre_15_15
  wire :ex1_s_frac_pre_16_16
  wire :ex1_s_frac_pre_17_17
  wire :ex1_s_frac_pre_18_18
  wire :ex1_s_frac_pre_19_19
  wire :ex1_s_frac_pre_20_20
  wire :ex1_s_frac_pre_21_21
  wire :ex1_s_frac_pre_22_22
  wire :ex1_s_frac_pre_23_23
  wire :ex1_s_frac_pre_24_24
  wire :ex1_s_frac_pre_25_25
  wire :ex1_s_frac_pre_26_26
  wire :ex1_s_frac_pre_27_27
  wire :ex1_s_frac_pre_28_28
  wire :ex1_s_frac_pre_29_29
  wire :ex1_s_frac_pre_30_30
  wire :ex1_s_frac_pre_31_31
  wire :ex1_s_frac_pre_32_32
  wire :ex1_s_frac_pre_33_33
  wire :ex1_s_frac_pre_34_34
  wire :ex1_s_frac_pre_35_35
  wire :ex1_s_frac_pre_36_36
  wire :ex1_s_frac_pre_37_37
  wire :ex1_s_frac_pre_38_38
  wire :ex1_s_frac_pre_39_39
  wire :ex1_s_frac_pre_40_40
  wire :ex1_s_frac_pre_41_41
  wire :ex1_s_frac_pre_42_42
  wire :ex1_s_frac_pre_43_43
  wire :ex1_s_frac_pre_44_44
  wire :ex1_s_frac_pre_45_45
  wire :ex1_s_frac_pre_46_46
  wire :ex1_s_frac_pre_47_47
  wire :ex1_s_frac_pre_48_48
  wire :ex1_s_frac_pre_49_49
  wire :ex1_s_frac_pre_50_50
  wire :ex1_s_frac_pre_51_51
  wire :ex1_s_frac_pre_52_52
  wire :ex1_a_frac_fmt_b_28_0, width: 29
  wire :ex1_a_frac_fmt_b_52_29, width: 24
  wire :ex1_a_frac_mul_b_28_0, width: 29
  wire :ex1_a_frac_mul_b_52_29, width: 24
  wire :ex1_c_frac_fmt_b_27_0, width: 28
  wire :ex1_c_frac_fmt_b_28_28
  wire :ex1_c_frac_fmt_b_52_29, width: 24
  wire :ex1_c_frac_mul_b_0_0
  wire :ex1_c_frac_mul_b_28_1, width: 28
  wire :ex1_c_frac_mul_b_29_29
  wire :ex1_c_frac_mul_b_53_30, width: 24
  wire :ex1_b_frac_fmt_b_28_0, width: 29
  wire :ex1_b_frac_fmt_b_52_29, width: 24
  wire :ex1_b_frac_alg_b_28_0, width: 29
  wire :ex1_b_frac_alg_b_52_29, width: 24
  wire :f_byp_ex1_s_frac_28_0, width: 29
  wire :f_byp_ex1_s_frac_52_29, width: 24
  wire :spare_unused_0_0
  wire :spare_unused_1_1
  wire :spare_unused_2_2
  wire :spare_unused_3_3
  wire :ex2_a_frac_mul_b_0_0
  wire :ex2_a_frac_mul_b_1_1
  wire :ex2_a_frac_mul_b_2_2
  wire :ex2_a_frac_mul_b_3_3
  wire :ex2_a_frac_mul_b_4_4
  wire :ex2_a_frac_mul_b_5_5
  wire :ex2_a_frac_mul_b_6_6
  wire :ex2_a_frac_mul_b_7_7
  wire :ex2_a_frac_mul_b_8_8
  wire :ex2_a_frac_mul_b_9_9
  wire :ex2_a_frac_mul_b_10_10
  wire :ex2_a_frac_mul_b_11_11
  wire :ex2_a_frac_mul_b_12_12
  wire :ex2_a_frac_mul_b_13_13
  wire :ex2_a_frac_mul_b_14_14
  wire :ex2_a_frac_mul_b_15_15
  wire :ex2_a_frac_mul_b_16_16
  wire :ex2_a_frac_mul_b_17_17
  wire :ex2_a_frac_mul_b_18_18
  wire :ex2_a_frac_mul_b_19_19
  wire :ex2_a_frac_mul_b_20_20
  wire :ex2_a_frac_mul_b_21_21
  wire :ex2_a_frac_mul_b_22_22
  wire :ex2_a_frac_mul_b_23_23
  wire :ex2_a_frac_mul_b_24_24
  wire :ex2_a_frac_mul_b_25_25
  wire :ex2_a_frac_mul_b_26_26
  wire :ex2_a_frac_mul_b_27_27
  wire :ex2_a_frac_mul_b_28_28
  wire :ex2_a_frac_mul_b_29_29
  wire :ex2_a_frac_mul_b_30_30
  wire :ex2_a_frac_mul_b_31_31
  wire :ex2_a_frac_mul_b_32_32
  wire :ex2_a_frac_mul_b_33_33
  wire :ex2_a_frac_mul_b_34_34
  wire :ex2_a_frac_mul_b_35_35
  wire :ex2_a_frac_mul_b_36_36
  wire :ex2_a_frac_mul_b_37_37
  wire :ex2_a_frac_mul_b_38_38
  wire :ex2_a_frac_mul_b_39_39
  wire :ex2_a_frac_mul_b_40_40
  wire :ex2_a_frac_mul_b_41_41
  wire :ex2_a_frac_mul_b_42_42
  wire :ex2_a_frac_mul_b_43_43
  wire :ex2_a_frac_mul_b_44_44
  wire :ex2_a_frac_mul_b_45_45
  wire :ex2_a_frac_mul_b_46_46
  wire :ex2_a_frac_mul_b_47_47
  wire :ex2_a_frac_mul_b_48_48
  wire :ex2_a_frac_mul_b_49_49
  wire :ex2_a_frac_mul_b_50_50
  wire :ex2_a_frac_mul_b_51_51
  wire :ex2_a_frac_mul_b_52_52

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

  instance :act_lat, TriRlmregP125
  port :vdd => [:act_lat, :vd]
  port :gnd => [:act_lat, :gd]
  port :clk => [:act_lat, :clk]
  port :rst => [:act_lat, :rst]
  port :fpu_enable => [:act_lat, :act]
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

  instance :byp_ex2_lcb, TriLcbnd
  port :vdd => [:byp_ex2_lcb, :vd]
  port :gnd => [:byp_ex2_lcb, :gd]
  port :ex1_act => [:byp_ex2_lcb, :act]
  port :delay_lclkr => [:byp_ex2_lcb, :delay_lclkr]
  port :mpw1_b => [:byp_ex2_lcb, :mpw1_b]
  port :mpw2_b => [:byp_ex2_lcb, :mpw2_b]
  port :clk => [:byp_ex2_lcb, :clk]
  port :rst => [:byp_ex2_lcb, :rst]
  port :force_t => [:byp_ex2_lcb, :force_t]
  port :sg_0 => [:byp_ex2_lcb, :sg]
  port :thold_0_b => [:byp_ex2_lcb, :thold_b]
  port [:byp_ex2_lcb, :d1clk] => :byp_ex2_d1clk
  port [:byp_ex2_lcb, :d2clk] => :byp_ex2_d2clk
  port [:byp_ex2_lcb, :lclk] => :byp_ex2_lclk

  instance :ex2_frac_b_alg_lat, TriInvNlats392
  port :vdd => [:ex2_frac_b_alg_lat, :vd]
  port :gnd => [:ex2_frac_b_alg_lat, :gd]
  port :clk => [:ex2_frac_b_alg_lat, :clk]
  port :rst => [:ex2_frac_b_alg_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_frac_b_alg_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_frac_b_alg_lat, :d2clk]
  port :ex2_b_frac_si => [:ex2_frac_b_alg_lat, :scanin]
  port [:ex2_frac_b_alg_lat, :scanout] => :ex2_b_frac_so
  port :ex1_b_frac_alg_b => [:ex2_frac_b_alg_lat, :d]
  port [:ex2_frac_b_alg_lat, :qb] => :ex2_frac_b_alg_lat_qb

  instance :ex2_frac_a_fmt_lat, TriInvNlats392
  port :vdd => [:ex2_frac_a_fmt_lat, :vd]
  port :gnd => [:ex2_frac_a_fmt_lat, :gd]
  port :clk => [:ex2_frac_a_fmt_lat, :clk]
  port :rst => [:ex2_frac_a_fmt_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_frac_a_fmt_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_frac_a_fmt_lat, :d2clk]
  port :ex2_frac_a_fmt_si => [:ex2_frac_a_fmt_lat, :scanin]
  port [:ex2_frac_a_fmt_lat, :scanout] => :ex2_frac_a_fmt_so
  port :ex1_a_frac_fmt_b => [:ex2_frac_a_fmt_lat, :d]
  port [:ex2_frac_a_fmt_lat, :qb] => :ex2_frac_a_fmt_lat_qb

  instance :ex2_frac_c_fmt_lat, TriInvNlats392
  port :vdd => [:ex2_frac_c_fmt_lat, :vd]
  port :gnd => [:ex2_frac_c_fmt_lat, :gd]
  port :clk => [:ex2_frac_c_fmt_lat, :clk]
  port :rst => [:ex2_frac_c_fmt_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_frac_c_fmt_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_frac_c_fmt_lat, :d2clk]
  port :ex2_frac_c_fmt_si => [:ex2_frac_c_fmt_lat, :scanin]
  port [:ex2_frac_c_fmt_lat, :scanout] => :ex2_frac_c_fmt_so
  port :ex1_c_frac_fmt_b => [:ex2_frac_c_fmt_lat, :d]
  port [:ex2_frac_c_fmt_lat, :qb] => :ex2_frac_c_fmt_lat_qb

  instance :ex2_frac_b_fmt_lat, TriInvNlats392
  port :vdd => [:ex2_frac_b_fmt_lat, :vd]
  port :gnd => [:ex2_frac_b_fmt_lat, :gd]
  port :clk => [:ex2_frac_b_fmt_lat, :clk]
  port :rst => [:ex2_frac_b_fmt_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_frac_b_fmt_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_frac_b_fmt_lat, :d2clk]
  port :ex2_frac_b_fmt_si => [:ex2_frac_b_fmt_lat, :scanin]
  port [:ex2_frac_b_fmt_lat, :scanout] => :ex2_frac_b_fmt_so
  port :ex1_b_frac_fmt_b => [:ex2_frac_b_fmt_lat, :d]
  port [:ex2_frac_b_fmt_lat, :qb] => :ex2_frac_b_fmt_lat_qb

  instance :ex2_frac_c_mul_lat, TriInvNlats393
  port :vdd => [:ex2_frac_c_mul_lat, :vd]
  port :gnd => [:ex2_frac_c_mul_lat, :gd]
  port :clk => [:ex2_frac_c_mul_lat, :clk]
  port :rst => [:ex2_frac_c_mul_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_frac_c_mul_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_frac_c_mul_lat, :d2clk]
  port :frac_mul_c_si => [:ex2_frac_c_mul_lat, :scanin]
  port [:ex2_frac_c_mul_lat, :scanout] => :frac_mul_c_so
  port :ex2_frac_c_mul_lat_d => [:ex2_frac_c_mul_lat, :d]
  port [:ex2_frac_c_mul_lat, :qb] => :ex2_frac_c_mul_lat_qb

  instance :ex2_frac_a_mul_lat, TriInvNlats394
  port :vdd => [:ex2_frac_a_mul_lat, :vd]
  port :gnd => [:ex2_frac_a_mul_lat, :gd]
  port :clk => [:ex2_frac_a_mul_lat, :clk]
  port :rst => [:ex2_frac_a_mul_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_frac_a_mul_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_frac_a_mul_lat, :d2clk]
  port :frac_mul_a_si => [:ex2_frac_a_mul_lat, :scanin]
  port [:ex2_frac_a_mul_lat, :scanout] => :frac_mul_a_so
  port :ex2_frac_a_mul_lat_d => [:ex2_frac_a_mul_lat, :d]
  port [:ex2_frac_a_mul_lat, :qb] => :ex2_frac_a_mul_lat_qb

  instance :ex2_expo_b_alg_lat, TriInvNlats395
  port :vdd => [:ex2_expo_b_alg_lat, :vd]
  port :gnd => [:ex2_expo_b_alg_lat, :gd]
  port :clk => [:ex2_expo_b_alg_lat, :clk]
  port :rst => [:ex2_expo_b_alg_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_expo_b_alg_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_expo_b_alg_lat, :d2clk]
  port :ex2_expo_b_alg_si => [:ex2_expo_b_alg_lat, :scanin]
  port [:ex2_expo_b_alg_lat, :scanout] => :ex2_expo_b_alg_so
  port :ex2_expo_b_alg_lat_d => [:ex2_expo_b_alg_lat, :d]
  port [:ex2_expo_b_alg_lat, :qb] => :ex2_expo_b_alg_lat_qb

  instance :ex2_expo_c_alg_lat, TriInvNlats396
  port :vdd => [:ex2_expo_c_alg_lat, :vd]
  port :gnd => [:ex2_expo_c_alg_lat, :gd]
  port :clk => [:ex2_expo_c_alg_lat, :clk]
  port :rst => [:ex2_expo_c_alg_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_expo_c_alg_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_expo_c_alg_lat, :d2clk]
  port :ex2_expo_c_alg_si => [:ex2_expo_c_alg_lat, :scanin]
  port [:ex2_expo_c_alg_lat, :scanout] => :ex2_expo_c_alg_so
  port :ex1_c_expo_alg_b => [:ex2_expo_c_alg_lat, :d]
  port [:ex2_expo_c_alg_lat, :qb] => :ex2_expo_c_alg_lat_qb

  instance :ex2_expo_a_alg_lat, TriInvNlats396
  port :vdd => [:ex2_expo_a_alg_lat, :vd]
  port :gnd => [:ex2_expo_a_alg_lat, :gd]
  port :clk => [:ex2_expo_a_alg_lat, :clk]
  port :rst => [:ex2_expo_a_alg_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_expo_a_alg_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_expo_a_alg_lat, :d2clk]
  port :ex2_expo_a_alg_si => [:ex2_expo_a_alg_lat, :scanin]
  port [:ex2_expo_a_alg_lat, :scanout] => :ex2_expo_a_alg_so
  port :ex1_a_expo_alg_b => [:ex2_expo_a_alg_lat, :d]
  port [:ex2_expo_a_alg_lat, :qb] => :ex2_expo_a_alg_lat_qb

  instance :ex2_expo_b_fmt_lat, TriInvNlats395
  port :vdd => [:ex2_expo_b_fmt_lat, :vd]
  port :gnd => [:ex2_expo_b_fmt_lat, :gd]
  port :clk => [:ex2_expo_b_fmt_lat, :clk]
  port :rst => [:ex2_expo_b_fmt_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_expo_b_fmt_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_expo_b_fmt_lat, :d2clk]
  port :ex2_expo_b_fmt_si => [:ex2_expo_b_fmt_lat, :scanin]
  port [:ex2_expo_b_fmt_lat, :scanout] => :ex2_expo_b_fmt_so
  port :ex2_expo_b_fmt_lat_d => [:ex2_expo_b_fmt_lat, :d]
  port [:ex2_expo_b_fmt_lat, :qb] => :ex2_expo_b_fmt_lat_qb

  instance :ex2_expo_a_fmt_lat, TriInvNlats395
  port :vdd => [:ex2_expo_a_fmt_lat, :vd]
  port :gnd => [:ex2_expo_a_fmt_lat, :gd]
  port :clk => [:ex2_expo_a_fmt_lat, :clk]
  port :rst => [:ex2_expo_a_fmt_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_expo_a_fmt_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_expo_a_fmt_lat, :d2clk]
  port :ex2_expo_a_fmt_si => [:ex2_expo_a_fmt_lat, :scanin]
  port [:ex2_expo_a_fmt_lat, :scanout] => :ex2_expo_a_fmt_so
  port :ex2_expo_a_fmt_lat_d => [:ex2_expo_a_fmt_lat, :d]
  port [:ex2_expo_a_fmt_lat, :qb] => :ex2_expo_a_fmt_lat_qb

  instance :ex2_expo_c_fmt_lat, TriInvNlats395
  port :vdd => [:ex2_expo_c_fmt_lat, :vd]
  port :gnd => [:ex2_expo_c_fmt_lat, :gd]
  port :clk => [:ex2_expo_c_fmt_lat, :clk]
  port :rst => [:ex2_expo_c_fmt_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_expo_c_fmt_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_expo_c_fmt_lat, :d2clk]
  port :ex2_expo_c_fmt_si => [:ex2_expo_c_fmt_lat, :scanin]
  port [:ex2_expo_c_fmt_lat, :scanout] => :ex2_expo_c_fmt_so
  port :ex2_expo_c_fmt_lat_d => [:ex2_expo_c_fmt_lat, :d]
  port [:ex2_expo_c_fmt_lat, :qb] => :ex2_expo_c_fmt_lat_qb

  instance :ex2_expo_b_eie_lat, TriInvNlats395
  port :vdd => [:ex2_expo_b_eie_lat, :vd]
  port :gnd => [:ex2_expo_b_eie_lat, :gd]
  port :clk => [:ex2_expo_b_eie_lat, :clk]
  port :rst => [:ex2_expo_b_eie_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_expo_b_eie_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_expo_b_eie_lat, :d2clk]
  port :ex2_expo_b_eie_si => [:ex2_expo_b_eie_lat, :scanin]
  port [:ex2_expo_b_eie_lat, :scanout] => :ex2_expo_b_eie_so
  port :ex2_expo_b_eie_lat_d => [:ex2_expo_b_eie_lat, :d]
  port [:ex2_expo_b_eie_lat, :qb] => :ex2_expo_b_eie_lat_qb

  instance :ex2_expo_a_eie_lat, TriInvNlats395
  port :vdd => [:ex2_expo_a_eie_lat, :vd]
  port :gnd => [:ex2_expo_a_eie_lat, :gd]
  port :clk => [:ex2_expo_a_eie_lat, :clk]
  port :rst => [:ex2_expo_a_eie_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_expo_a_eie_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_expo_a_eie_lat, :d2clk]
  port :ex2_expo_a_eie_si => [:ex2_expo_a_eie_lat, :scanin]
  port [:ex2_expo_a_eie_lat, :scanout] => :ex2_expo_a_eie_so
  port :ex2_expo_a_eie_lat_d => [:ex2_expo_a_eie_lat, :d]
  port [:ex2_expo_a_eie_lat, :qb] => :ex2_expo_a_eie_lat_qb

  instance :ex2_expo_c_eie_lat, TriInvNlats395
  port :vdd => [:ex2_expo_c_eie_lat, :vd]
  port :gnd => [:ex2_expo_c_eie_lat, :gd]
  port :clk => [:ex2_expo_c_eie_lat, :clk]
  port :rst => [:ex2_expo_c_eie_lat, :rst]
  port :byp_ex2_d1clk => [:ex2_expo_c_eie_lat, :d1clk]
  port :byp_ex2_d2clk => [:ex2_expo_c_eie_lat, :d2clk]
  port :ex2_expo_c_eie_si => [:ex2_expo_c_eie_lat, :scanin]
  port [:ex2_expo_c_eie_lat, :scanout] => :ex2_expo_c_eie_so
  port :ex2_expo_c_eie_lat_d => [:ex2_expo_c_eie_lat, :d]
  port [:ex2_expo_c_eie_lat, :qb] => :ex2_expo_c_eie_lat_qb

  behavior do
    _unused_1 = ((((lit(1, width: 1) | lit(1, width: 1)) | lit(1, width: 1)) | lit(1, width: 1)) | lit(1, width: 1))
    _unused_2 = (((((_unused_1 | lit(1, width: 1)) | lit(1, width: 1)) | lit(1, width: 1)) | lit(0, width: 1)) | lit(0, width: 1))
    _unused_3 = (((_unused_2 | reduce_or(lit(0x1ff, width: 12))) | reduce_or(lit(0, width: 3))) | reduce_or(ex1_a_k_frac))
    unused <= (_unused_3 | reduce_or(lit(0, width: 51)))
    ex1_a_k_frac <= lit(0, width: 53)
    cop_uc_imm <= ((f_dcd_ex1_uc_fc_0_5 | f_dcd_ex1_uc_fc_1_0) | f_dcd_ex1_uc_fc_1_minus)
    bop_uc_imm <= ((f_dcd_ex1_uc_fb_0_5 | f_dcd_ex1_uc_fb_1_0) | f_dcd_ex1_uc_fb_0_75)
    aop_valid_sign <= (f_dcd_ex1_aop_valid & (~f_dcd_ex1_uc_fa_pos))
    cop_valid_sign <= ((f_dcd_ex1_cop_valid & (~f_dcd_ex1_uc_fc_pos)) & (~cop_uc_imm))
    bop_valid_sign <= ((f_dcd_ex1_bop_valid & (~f_dcd_ex1_uc_fb_pos)) & (~bop_uc_imm))
    aop_valid_plus <= f_dcd_ex1_aop_valid
    cop_valid_plus <= (f_dcd_ex1_cop_valid & (~cop_uc_imm))
    bop_valid_plus <= (f_dcd_ex1_bop_valid & (~bop_uc_imm))
    _sel_a_no_byp_s_4 = (((f_dcd_ex1_bypsel_a_res0 | f_dcd_ex1_bypsel_a_res1) | f_dcd_ex1_bypsel_a_res2) | f_dcd_ex1_bypsel_a_reload0)
    _sel_a_no_byp_s_5 = (((_sel_a_no_byp_s_4 | f_dcd_ex1_bypsel_a_reload1) | f_dcd_ex1_bypsel_a_reload2) | f_dcd_ex1_bypsel_a_load0)
    _sel_a_no_byp_s_6 = (((_sel_a_no_byp_s_5 | f_dcd_ex1_bypsel_a_load1) | f_dcd_ex1_bypsel_a_load2) | (~aop_valid_sign))
    sel_a_no_byp_s <= (~_sel_a_no_byp_s_6)
    _sel_c_no_byp_s_7 = (((f_dcd_ex1_bypsel_c_res0 | f_dcd_ex1_bypsel_c_res1) | f_dcd_ex1_bypsel_c_res2) | f_dcd_ex1_bypsel_c_reload0)
    _sel_c_no_byp_s_8 = (((_sel_c_no_byp_s_7 | f_dcd_ex1_bypsel_c_reload1) | f_dcd_ex1_bypsel_c_reload2) | f_dcd_ex1_bypsel_c_load0)
    _sel_c_no_byp_s_9 = (((_sel_c_no_byp_s_8 | f_dcd_ex1_bypsel_c_load1) | f_dcd_ex1_bypsel_c_load2) | (~cop_valid_sign))
    sel_c_no_byp_s <= (~_sel_c_no_byp_s_9)
    _sel_b_no_byp_s_10 = (((f_dcd_ex1_bypsel_b_res0 | f_dcd_ex1_bypsel_b_res1) | f_dcd_ex1_bypsel_b_res2) | f_dcd_ex1_bypsel_b_reload0)
    _sel_b_no_byp_s_11 = (((_sel_b_no_byp_s_10 | f_dcd_ex1_bypsel_b_reload1) | f_dcd_ex1_bypsel_b_reload2) | f_dcd_ex1_bypsel_b_load0)
    _sel_b_no_byp_s_12 = (((_sel_b_no_byp_s_11 | f_dcd_ex1_bypsel_b_load1) | f_dcd_ex1_bypsel_b_load2) | (~bop_valid_sign))
    sel_b_no_byp_s <= (~_sel_b_no_byp_s_12)
    _sel_s_no_byp_s_13 = (((f_dcd_ex1_bypsel_s_res0 | f_dcd_ex1_bypsel_s_res1) | f_dcd_ex1_bypsel_s_res2) | f_dcd_ex1_bypsel_s_reload0)
    _sel_s_no_byp_s_14 = (((_sel_s_no_byp_s_13 | f_dcd_ex1_bypsel_s_reload1) | f_dcd_ex1_bypsel_s_reload2) | f_dcd_ex1_bypsel_s_load0)
    sel_s_no_byp_s <= (~((_sel_s_no_byp_s_14 | f_dcd_ex1_bypsel_s_load1) | f_dcd_ex1_bypsel_s_load2))
    _sel_a_no_byp_15 = (((_sel_a_no_byp_s_5 | f_dcd_ex1_bypsel_a_load1) | f_dcd_ex1_bypsel_a_load2) | (~aop_valid_plus))
    sel_a_no_byp <= (~_sel_a_no_byp_15)
    _sel_c_no_byp_16 = (((_sel_c_no_byp_s_8 | f_dcd_ex1_bypsel_c_load1) | f_dcd_ex1_bypsel_c_load2) | (~cop_valid_plus))
    sel_c_no_byp <= (~_sel_c_no_byp_16)
    _sel_b_no_byp_17 = (((_sel_b_no_byp_s_11 | f_dcd_ex1_bypsel_b_load1) | f_dcd_ex1_bypsel_b_load2) | (~bop_valid_plus))
    sel_b_no_byp <= (~_sel_b_no_byp_17)
    sel_s_no_byp <= (~((_sel_s_no_byp_s_14 | f_dcd_ex1_bypsel_s_load1) | f_dcd_ex1_bypsel_s_load2))
    sel_a_res0_s <= (aop_valid_sign & f_dcd_ex1_bypsel_a_res0)
    sel_a_res1_s <= (aop_valid_sign & (f_dcd_ex1_bypsel_a_res1 | f_dcd_ex1_bypsel_a_res2))
    sel_a_load0_s <= (aop_valid_sign & f_dcd_ex1_bypsel_a_load0)
    sel_a_reload0_s <= (aop_valid_sign & f_dcd_ex1_bypsel_a_reload0)
    _sel_a_load1_s_18 = (((f_dcd_ex1_bypsel_a_load1 | f_dcd_ex1_bypsel_a_load2) | f_dcd_ex1_bypsel_a_reload1) | f_dcd_ex1_bypsel_a_reload2)
    sel_a_load1_s <= (aop_valid_sign & _sel_a_load1_s_18)
    sel_c_res0_s <= (cop_valid_sign & f_dcd_ex1_bypsel_c_res0)
    sel_c_res1_s <= (cop_valid_sign & (f_dcd_ex1_bypsel_c_res1 | f_dcd_ex1_bypsel_c_res2))
    sel_c_load0_s <= (cop_valid_sign & f_dcd_ex1_bypsel_c_load0)
    sel_c_reload0_s <= (cop_valid_sign & f_dcd_ex1_bypsel_c_reload0)
    _sel_c_load1_s_19 = (((f_dcd_ex1_bypsel_c_load1 | f_dcd_ex1_bypsel_c_load2) | f_dcd_ex1_bypsel_c_reload1) | f_dcd_ex1_bypsel_c_reload2)
    sel_c_load1_s <= (cop_valid_sign & _sel_c_load1_s_19)
    sel_b_res0_s <= (bop_valid_sign & f_dcd_ex1_bypsel_b_res0)
    sel_b_res1_s <= (bop_valid_sign & (f_dcd_ex1_bypsel_b_res1 | f_dcd_ex1_bypsel_b_res2))
    sel_b_load0_s <= (bop_valid_sign & f_dcd_ex1_bypsel_b_load0)
    sel_b_reload0_s <= (bop_valid_sign & f_dcd_ex1_bypsel_b_reload0)
    _sel_b_load1_s_20 = (((f_dcd_ex1_bypsel_b_load1 | f_dcd_ex1_bypsel_b_load2) | f_dcd_ex1_bypsel_b_reload1) | f_dcd_ex1_bypsel_b_reload2)
    sel_b_load1_s <= (bop_valid_sign & _sel_b_load1_s_20)
    sel_s_res0_s <= f_dcd_ex1_bypsel_s_res0
    sel_s_res1_s <= (f_dcd_ex1_bypsel_s_res1 | f_dcd_ex1_bypsel_s_res2)
    sel_s_load0_s <= f_dcd_ex1_bypsel_s_load0
    sel_s_reload0_s <= f_dcd_ex1_bypsel_s_reload0
    sel_s_load1_s <= (((f_dcd_ex1_bypsel_s_load1 | f_dcd_ex1_bypsel_s_load2) | f_dcd_ex1_bypsel_s_reload1) | f_dcd_ex1_bypsel_s_reload2)
    sel_a_imm <= (~aop_valid_plus)
    sel_a_res0 <= (aop_valid_plus & f_dcd_ex1_bypsel_a_res0)
    sel_a_res1 <= (aop_valid_plus & (f_dcd_ex1_bypsel_a_res1 | f_dcd_ex1_bypsel_a_res2))
    sel_a_load0 <= (aop_valid_plus & f_dcd_ex1_bypsel_a_load0)
    sel_a_reload0 <= (aop_valid_plus & f_dcd_ex1_bypsel_a_reload0)
    sel_a_load1 <= (aop_valid_plus & _sel_a_load1_s_18)
    sel_c_imm <= (~cop_valid_plus)
    sel_c_res0 <= (cop_valid_plus & f_dcd_ex1_bypsel_c_res0)
    sel_c_res1 <= (cop_valid_plus & (f_dcd_ex1_bypsel_c_res1 | f_dcd_ex1_bypsel_c_res2))
    sel_c_load0 <= (cop_valid_plus & f_dcd_ex1_bypsel_c_load0)
    sel_c_reload0 <= (cop_valid_plus & f_dcd_ex1_bypsel_c_reload0)
    sel_c_load1 <= (cop_valid_plus & _sel_c_load1_s_19)
    sel_b_imm <= (~bop_valid_plus)
    sel_b_res0 <= (bop_valid_plus & f_dcd_ex1_bypsel_b_res0)
    sel_b_res1 <= (bop_valid_plus & (f_dcd_ex1_bypsel_b_res1 | f_dcd_ex1_bypsel_b_res2))
    sel_b_load0 <= (bop_valid_plus & f_dcd_ex1_bypsel_b_load0)
    sel_b_reload0 <= (bop_valid_plus & f_dcd_ex1_bypsel_b_reload0)
    sel_b_load1 <= (bop_valid_plus & _sel_b_load1_s_20)
    sel_s_imm <= lit(0, width: 1)
    sel_s_res0 <= f_dcd_ex1_bypsel_s_res0
    sel_s_res1 <= (f_dcd_ex1_bypsel_s_res1 | f_dcd_ex1_bypsel_s_res2)
    sel_s_load0 <= f_dcd_ex1_bypsel_s_load0
    sel_s_reload0 <= f_dcd_ex1_bypsel_s_reload0
    sel_s_load1 <= (((f_dcd_ex1_bypsel_s_load1 | f_dcd_ex1_bypsel_s_load2) | f_dcd_ex1_bypsel_s_reload1) | f_dcd_ex1_bypsel_s_reload2)
    ex7_sign_res_ear <= f_rnd_ex7_res_sign
    ex7_sign_a_res_dly <= ((f_fpr_ex8_frt_sign & f_dcd_ex1_bypsel_a_res1) | (f_fpr_ex9_frt_sign & f_dcd_ex1_bypsel_a_res2))
    ex7_sign_b_res_dly <= ((f_fpr_ex8_frt_sign & f_dcd_ex1_bypsel_b_res1) | (f_fpr_ex9_frt_sign & f_dcd_ex1_bypsel_b_res2))
    ex7_sign_c_res_dly <= ((f_fpr_ex8_frt_sign & f_dcd_ex1_bypsel_c_res1) | (f_fpr_ex9_frt_sign & f_dcd_ex1_bypsel_c_res2))
    ex7_sign_s_res_dly <= ((f_fpr_ex8_frt_sign & f_dcd_ex1_bypsel_s_res1) | (f_fpr_ex9_frt_sign & f_dcd_ex1_bypsel_s_res2))
    ex6_sign_lod_ear <= f_fpr_ex6_load_sign
    ex6_sign_relod_ear <= f_fpr_ex6_reload_sign
    _ex7_sign_a_lod_dly_21 = ((f_fpr_ex8_load_sign & f_dcd_ex1_bypsel_a_load2) | (f_fpr_ex7_reload_sign & f_dcd_ex1_bypsel_a_reload1))
    ex7_sign_a_lod_dly <= (((f_fpr_ex7_load_sign & f_dcd_ex1_bypsel_a_load1) | _ex7_sign_a_lod_dly_21) | (f_fpr_ex8_reload_sign & f_dcd_ex1_bypsel_a_reload2))
    _ex7_sign_b_lod_dly_22 = ((f_fpr_ex8_load_sign & f_dcd_ex1_bypsel_b_load2) | (f_fpr_ex7_reload_sign & f_dcd_ex1_bypsel_b_reload1))
    ex7_sign_b_lod_dly <= (((f_fpr_ex7_load_sign & f_dcd_ex1_bypsel_b_load1) | _ex7_sign_b_lod_dly_22) | (f_fpr_ex8_reload_sign & f_dcd_ex1_bypsel_b_reload2))
    _ex7_sign_c_lod_dly_23 = ((f_fpr_ex8_load_sign & f_dcd_ex1_bypsel_c_load2) | (f_fpr_ex7_reload_sign & f_dcd_ex1_bypsel_c_reload1))
    ex7_sign_c_lod_dly <= (((f_fpr_ex7_load_sign & f_dcd_ex1_bypsel_c_load1) | _ex7_sign_c_lod_dly_23) | (f_fpr_ex8_reload_sign & f_dcd_ex1_bypsel_c_reload2))
    _ex7_sign_s_lod_dly_24 = ((f_fpr_ex8_load_sign & f_dcd_ex1_bypsel_s_load2) | (f_fpr_ex7_reload_sign & f_dcd_ex1_bypsel_s_reload1))
    ex7_sign_s_lod_dly <= (((f_fpr_ex7_load_sign & f_dcd_ex1_bypsel_s_load1) | _ex7_sign_s_lod_dly_24) | (f_fpr_ex8_reload_sign & f_dcd_ex1_bypsel_s_reload2))
    ex1_a_sign_pre1_b <= (~((sel_a_res0_s & ex7_sign_res_ear) | (sel_a_res1_s & ex7_sign_a_res_dly)))
    _ex1_a_sign_pre2_b_25 = (((sel_a_load0_s & ex6_sign_lod_ear) | (sel_a_reload0_s & ex6_sign_relod_ear)) | (sel_a_load1_s & ex7_sign_a_lod_dly))
    ex1_a_sign_pre2_b <= (~_ex1_a_sign_pre2_b_25)
    ex1_a_sign_pre <= (~(ex1_a_sign_pre1_b & ex1_a_sign_pre2_b))
    ex1_c_sign_pre1_b <= (~((sel_c_res0_s & ex7_sign_res_ear) | (sel_c_res1_s & ex7_sign_c_res_dly)))
    _ex1_c_sign_pre2_b_26 = (((sel_c_load0_s & ex6_sign_lod_ear) | (sel_c_reload0_s & ex6_sign_relod_ear)) | (sel_c_load1_s & ex7_sign_c_lod_dly))
    ex1_c_sign_pre2_b <= (~_ex1_c_sign_pre2_b_26)
    ex1_c_sign_pre <= (~(ex1_c_sign_pre1_b & ex1_c_sign_pre2_b))
    ex1_b_sign_pre1_b <= (~((sel_b_res0_s & ex7_sign_res_ear) | (sel_b_res1_s & ex7_sign_b_res_dly)))
    _ex1_b_sign_pre2_b_27 = (((sel_b_load0_s & ex6_sign_lod_ear) | (sel_b_reload0_s & ex6_sign_relod_ear)) | (sel_b_load1_s & ex7_sign_b_lod_dly))
    ex1_b_sign_pre2_b <= (~_ex1_b_sign_pre2_b_27)
    ex1_b_sign_pre <= (~(ex1_b_sign_pre1_b & ex1_b_sign_pre2_b))
    ex1_s_sign_pre1_b <= (~((sel_s_res0_s & ex7_sign_res_ear) | (sel_s_res1_s & ex7_sign_s_res_dly)))
    _ex1_s_sign_pre2_b_28 = (((sel_s_load0_s & ex6_sign_lod_ear) | (sel_s_reload0_s & ex6_sign_relod_ear)) | (sel_s_load1_s & ex7_sign_s_lod_dly))
    ex1_s_sign_pre2_b <= (~_ex1_s_sign_pre2_b_28)
    ex1_s_sign_pre <= (~(ex1_s_sign_pre1_b & ex1_s_sign_pre2_b))
    ex1_a_sign_prebyp <= ex1_a_sign_pre
    ex1_c_sign_prebyp <= ex1_c_sign_pre
    ex1_b_sign_prebyp <= ex1_b_sign_pre
    ex1_s_sign_prebyp <= ex1_s_sign_pre
    ex6_load_expo <= cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex6_load_expo)
    ex6_reload_expo <= cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex6_reload_expo)
    ex7_expo_res_ear <= f_rnd_ex7_res_expo
    ex7_expo_a_res_dly <= ((f_fpr_ex8_frt_expo & f_dcd_ex1_bypsel_a_res1.replicate(13)) | (f_fpr_ex9_frt_expo & f_dcd_ex1_bypsel_a_res2.replicate(13)))
    ex7_expo_c_res_dly <= ((f_fpr_ex8_frt_expo & f_dcd_ex1_bypsel_c_res1.replicate(13)) | (f_fpr_ex9_frt_expo & f_dcd_ex1_bypsel_c_res2.replicate(13)))
    ex7_expo_b_res_dly <= ((f_fpr_ex8_frt_expo & f_dcd_ex1_bypsel_b_res1.replicate(13)) | (f_fpr_ex9_frt_expo & f_dcd_ex1_bypsel_b_res2.replicate(13)))
    ex7_expo_s_res_dly <= ((f_fpr_ex8_frt_expo & f_dcd_ex1_bypsel_s_res1.replicate(13)) | (f_fpr_ex9_frt_expo & f_dcd_ex1_bypsel_s_res2.replicate(13)))
    ex6_expo_lod_ear <= ex6_load_expo
    ex6_expo_relod_ear <= ex6_reload_expo
    _ex7_expo_a_lod_dly_29 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex7_load_expo) & f_dcd_ex1_bypsel_a_load1.replicate(13))
    _ex7_expo_a_lod_dly_30 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex8_load_expo) & f_dcd_ex1_bypsel_a_load2.replicate(13))
    _ex7_expo_a_lod_dly_31 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex7_reload_expo) & f_dcd_ex1_bypsel_a_reload1.replicate(13))
    _ex7_expo_a_lod_dly_32 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex8_reload_expo) & f_dcd_ex1_bypsel_a_reload2.replicate(13))
    ex7_expo_a_lod_dly <= (((_ex7_expo_a_lod_dly_29 | _ex7_expo_a_lod_dly_30) | _ex7_expo_a_lod_dly_31) | _ex7_expo_a_lod_dly_32)
    _ex7_expo_c_lod_dly_33 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex7_load_expo) & f_dcd_ex1_bypsel_c_load1.replicate(13))
    _ex7_expo_c_lod_dly_34 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex8_load_expo) & f_dcd_ex1_bypsel_c_load2.replicate(13))
    _ex7_expo_c_lod_dly_35 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex7_reload_expo) & f_dcd_ex1_bypsel_c_reload1.replicate(13))
    _ex7_expo_c_lod_dly_36 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex8_reload_expo) & f_dcd_ex1_bypsel_c_reload2.replicate(13))
    ex7_expo_c_lod_dly <= (((_ex7_expo_c_lod_dly_33 | _ex7_expo_c_lod_dly_34) | _ex7_expo_c_lod_dly_35) | _ex7_expo_c_lod_dly_36)
    _ex7_expo_b_lod_dly_37 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex7_load_expo) & f_dcd_ex1_bypsel_b_load1.replicate(13))
    _ex7_expo_b_lod_dly_38 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex8_load_expo) & f_dcd_ex1_bypsel_b_load2.replicate(13))
    _ex7_expo_b_lod_dly_39 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex7_reload_expo) & f_dcd_ex1_bypsel_b_reload1.replicate(13))
    _ex7_expo_b_lod_dly_40 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex8_reload_expo) & f_dcd_ex1_bypsel_b_reload2.replicate(13))
    ex7_expo_b_lod_dly <= (((_ex7_expo_b_lod_dly_37 | _ex7_expo_b_lod_dly_38) | _ex7_expo_b_lod_dly_39) | _ex7_expo_b_lod_dly_40)
    _ex7_expo_s_lod_dly_41 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex7_load_expo) & f_dcd_ex1_bypsel_s_load1.replicate(13))
    _ex7_expo_s_lod_dly_42 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex8_load_expo) & f_dcd_ex1_bypsel_s_load2.replicate(13))
    _ex7_expo_s_lod_dly_43 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex7_reload_expo) & f_dcd_ex1_bypsel_s_reload1.replicate(13))
    _ex7_expo_s_lod_dly_44 = (cat(lit(0, width: 1), lit(0, width: 1), f_fpr_ex8_reload_expo) & f_dcd_ex1_bypsel_s_reload2.replicate(13))
    ex7_expo_s_lod_dly <= (((_ex7_expo_s_lod_dly_41 | _ex7_expo_s_lod_dly_42) | _ex7_expo_s_lod_dly_43) | _ex7_expo_s_lod_dly_44)
    ex1_s_expo_pre3_b <= lit(0x1fff, width: 13)
    ex1_a_expo_prebyp <= ex1_a_expo_pre
    ex1_c_expo_prebyp <= ex1_c_expo_pre
    ex1_b_expo_prebyp <= ex1_b_expo_pre
    ex1_s_expo_prebyp <= ex1_s_expo_pre
    ex7_frac_res_ear <= f_rnd_ex7_res_frac
    ex7_frac_a_res_dly <= ((f_fpr_ex8_frt_frac & f_dcd_ex1_bypsel_a_res1.replicate(53)) | (f_fpr_ex9_frt_frac & f_dcd_ex1_bypsel_a_res2.replicate(53)))
    ex7_frac_c_res_dly <= ((f_fpr_ex8_frt_frac & f_dcd_ex1_bypsel_c_res1.replicate(53)) | (f_fpr_ex9_frt_frac & f_dcd_ex1_bypsel_c_res2.replicate(53)))
    ex7_frac_b_res_dly <= ((f_fpr_ex8_frt_frac & f_dcd_ex1_bypsel_b_res1.replicate(53)) | (f_fpr_ex9_frt_frac & f_dcd_ex1_bypsel_b_res2.replicate(53)))
    ex7_frac_s_res_dly <= ((f_fpr_ex8_frt_frac & f_dcd_ex1_bypsel_s_res1.replicate(53)) | (f_fpr_ex9_frt_frac & f_dcd_ex1_bypsel_s_res2.replicate(53)))
    ex6_frac_lod_ear <= f_fpr_ex6_load_frac
    ex6_frac_relod_ear <= f_fpr_ex6_reload_frac
    _ex7_frac_a_lod_dly_45 = ((f_fpr_ex7_load_frac & f_dcd_ex1_bypsel_a_load1.replicate(53)) | (f_fpr_ex8_load_frac & f_dcd_ex1_bypsel_a_load2.replicate(53)))
    ex7_frac_a_lod_dly <= ((_ex7_frac_a_lod_dly_45 | (f_fpr_ex7_reload_frac & f_dcd_ex1_bypsel_a_reload1.replicate(53))) | (f_fpr_ex8_reload_frac & f_dcd_ex1_bypsel_a_reload2.replicate(53)))
    _ex7_frac_c_lod_dly_46 = ((f_fpr_ex7_load_frac & f_dcd_ex1_bypsel_c_load1.replicate(53)) | (f_fpr_ex8_load_frac & f_dcd_ex1_bypsel_c_load2.replicate(53)))
    ex7_frac_c_lod_dly <= ((_ex7_frac_c_lod_dly_46 | (f_fpr_ex7_reload_frac & f_dcd_ex1_bypsel_c_reload1.replicate(53))) | (f_fpr_ex8_reload_frac & f_dcd_ex1_bypsel_c_reload2.replicate(53)))
    _ex7_frac_b_lod_dly_47 = ((f_fpr_ex7_load_frac & f_dcd_ex1_bypsel_b_load1.replicate(53)) | (f_fpr_ex8_load_frac & f_dcd_ex1_bypsel_b_load2.replicate(53)))
    ex7_frac_b_lod_dly <= ((_ex7_frac_b_lod_dly_47 | (f_fpr_ex7_reload_frac & f_dcd_ex1_bypsel_b_reload1.replicate(53))) | (f_fpr_ex8_reload_frac & f_dcd_ex1_bypsel_b_reload2.replicate(53)))
    _ex7_frac_s_lod_dly_48 = ((f_fpr_ex7_load_frac & f_dcd_ex1_bypsel_s_load1.replicate(53)) | (f_fpr_ex8_load_frac & f_dcd_ex1_bypsel_s_load2.replicate(53)))
    ex7_frac_s_lod_dly <= ((_ex7_frac_s_lod_dly_48 | (f_fpr_ex7_reload_frac & f_dcd_ex1_bypsel_s_reload1.replicate(53))) | (f_fpr_ex8_reload_frac & f_dcd_ex1_bypsel_s_reload2.replicate(53)))
    ex1_c_frac_pre3_hulp_b <= (~((sel_c_imm & f_dcd_ex1_uc_fc_1_minus) | ex1_hulp_sp))
    ex1_hulp_sp <= (f_dcd_ex1_sp & f_dcd_ex1_uc_fc_hulp)
    ex1_c_frac_pre_hulp <= (~((ex1_c_frac_pre1_b_28_28 & ex1_c_frac_pre2_b_28_28) & ex1_c_frac_pre3_hulp_b))
    ex1_a_frac_prebyp <= ex1_a_frac_pre
    ex1_c_frac_prebyp <= ex1_c_frac_pre
    ex1_b_frac_prebyp <= ex1_b_frac_pre
    ex1_s_frac_prebyp <= ex1_s_frac_pre
    ex1_c_frac_prebyp_hulp <= ex1_c_frac_pre_hulp
    ex1_a_sign_fpr <= f_fpr_ex1_a_sign
    ex1_c_sign_fpr <= f_fpr_ex1_c_sign
    ex1_b_sign_fpr <= f_fpr_ex1_b_sign
    ex1_s_sign_fpr <= f_fpr_ex1_s_sign
    ex1_a_expo_fpr <= f_fpr_ex1_a_expo
    ex1_c_expo_fpr <= f_fpr_ex1_c_expo
    ex1_b_expo_fpr <= f_fpr_ex1_b_expo
    ex1_s_expo_fpr <= cat(lit(0, width: 2), f_fpr_ex1_s_expo)
    ex1_a_frac_fpr <= f_fpr_ex1_a_frac
    ex1_c_frac_fpr <= f_fpr_ex1_c_frac
    ex1_b_frac_fpr <= f_fpr_ex1_b_frac
    ex1_s_frac_fpr <= f_fpr_ex1_s_frac
    ex1_a_sign_fmt_b <= (~((sel_a_no_byp_s & ex1_a_sign_fpr) | ex1_a_sign_prebyp))
    ex1_a_sign_pic_b <= (~((sel_a_no_byp_s & ex1_a_sign_fpr) | ex1_a_sign_prebyp))
    ex1_c_sign_fmt_b <= (~((sel_c_no_byp_s & ex1_c_sign_fpr) | ex1_c_sign_prebyp))
    ex1_c_sign_pic_b <= (~((sel_c_no_byp_s & ex1_c_sign_fpr) | ex1_c_sign_prebyp))
    ex1_b_sign_fmt_b <= (~((sel_b_no_byp_s & ex1_b_sign_fpr) | ex1_b_sign_prebyp))
    ex1_b_sign_pic_b <= (~((sel_b_no_byp_s & ex1_b_sign_fpr) | ex1_b_sign_prebyp))
    ex1_b_sign_alg_b <= (~((sel_b_no_byp_s & ex1_b_sign_fpr) | ex1_b_sign_prebyp))
    ex1_a_expo_fmt_b <= (~((sel_a_no_byp.replicate(13) & ex1_a_expo_fpr) | ex1_a_expo_prebyp))
    ex1_a_expo_eie_b <= (~((sel_a_no_byp.replicate(13) & ex1_a_expo_fpr) | ex1_a_expo_prebyp))
    ex1_a_expo_alg_b <= (~((sel_a_no_byp.replicate(13) & ex1_a_expo_fpr) | ex1_a_expo_prebyp))
    ex1_c_expo_fmt_b <= (~((sel_c_no_byp.replicate(13) & ex1_c_expo_fpr) | ex1_c_expo_prebyp))
    ex1_c_expo_eie_b <= (~((sel_c_no_byp.replicate(13) & ex1_c_expo_fpr) | ex1_c_expo_prebyp))
    ex1_c_expo_alg_b <= (~((sel_c_no_byp.replicate(13) & ex1_c_expo_fpr) | ex1_c_expo_prebyp))
    ex1_b_expo_fmt_b <= (~((sel_b_no_byp.replicate(13) & ex1_b_expo_fpr) | ex1_b_expo_prebyp))
    ex1_b_expo_eie_b <= (~((sel_b_no_byp.replicate(13) & ex1_b_expo_fpr) | ex1_b_expo_prebyp))
    ex1_b_expo_alg_b <= (~((sel_b_no_byp.replicate(13) & ex1_b_expo_fpr) | ex1_b_expo_prebyp))
    ex1_a_frac_mul_17_b <= (~((sel_a_no_byp & ex1_a_frac_fpr[35]) | ex1_a_frac_prebyp[35]))
    ex1_a_frac_mul_35_b <= (~((sel_a_no_byp & ex1_a_frac_fpr[17]) | ex1_a_frac_prebyp[17]))
    f_byp_ex1_s_sign <= ((sel_s_no_byp_s & ex1_s_sign_fpr) | ex1_s_sign_prebyp)
    f_byp_ex1_s_expo <= ((sel_s_no_byp.replicate(11) & ex1_s_expo_fpr[10..0]) | ex1_s_expo_prebyp[10..0])
    ex2_b_frac_alg_b <= (~ex2_b_frac_alg)
    ex2_b_frac_fmt_b <= (~ex2_b_frac_fmt)
    ex2_c_frac_fmt_b <= (~ex2_c_frac_fmt)
    ex2_a_frac_fmt_b <= (~ex2_a_frac_fmt)
    temp_ex1_c_frac_mul <= (~ex1_c_frac_mul_b)
    temp_ex1_a_frac_mul <= (~ex1_a_frac_mul_b)
    temp_ex1_a_frac_mul_17 <= (~ex1_a_frac_mul_17_b)
    temp_ex1_a_frac_mul_35 <= (~ex1_a_frac_mul_35_b)
    f_byp_alg_ex2_b_frac <= (~ex2_b_frac_alg_b)
    f_byp_fmt_ex2_a_frac <= (~ex2_a_frac_fmt_b)
    f_byp_fmt_ex2_c_frac <= (~ex2_c_frac_fmt_b)
    f_byp_fmt_ex2_b_frac <= (~ex2_b_frac_fmt_b)
    f_byp_mul_ex2_a_frac <= (~ex2_a_frac_mul_b)
    f_byp_mul_ex2_a_frac_17 <= (~ex2_a_frac_mul_17_b)
    f_byp_mul_ex2_a_frac_35 <= (~ex2_a_frac_mul_35_b)
    f_byp_mul_ex2_c_frac <= (~ex2_c_frac_mul_b)
    ex2_b_sign_alg_b <= (~ex2_b_sign_alg)
    ex2_b_sign_fmt_b <= (~ex2_b_sign_fmt)
    ex2_a_sign_fmt_b <= (~ex2_a_sign_fmt)
    ex2_c_sign_fmt_b <= (~ex2_c_sign_fmt)
    ex2_b_sign_pic_b <= (~ex2_b_sign_pic)
    ex2_a_sign_pic_b <= (~ex2_a_sign_pic)
    ex2_c_sign_pic_b <= (~ex2_c_sign_pic)
    ex2_b_expo_alg_b <= (~ex2_b_expo_alg)
    ex2_c_expo_alg_b <= (~ex2_c_expo_alg)
    ex2_a_expo_alg_b <= (~ex2_a_expo_alg)
    ex2_b_expo_fmt_b <= (~ex2_b_expo_fmt)
    ex2_c_expo_fmt_b <= (~ex2_c_expo_fmt)
    ex2_a_expo_fmt_b <= (~ex2_a_expo_fmt)
    ex2_b_expo_eie_b <= (~ex2_b_expo_eie)
    ex2_c_expo_eie_b <= (~ex2_c_expo_eie)
    ex2_a_expo_eie_b <= (~ex2_a_expo_eie)
    f_byp_alg_ex2_b_sign <= (~ex2_b_sign_alg_b)
    f_byp_alg_ex2_b_expo <= (~ex2_b_expo_alg_b)
    f_byp_alg_ex2_c_expo <= (~ex2_c_expo_alg_b)
    f_byp_alg_ex2_a_expo <= (~ex2_a_expo_alg_b)
    f_byp_fmt_ex2_a_sign <= (~ex2_a_sign_fmt_b)
    f_byp_fmt_ex2_a_expo <= (~ex2_a_expo_fmt_b)
    f_byp_fmt_ex2_c_sign <= (~ex2_c_sign_fmt_b)
    f_byp_fmt_ex2_c_expo <= (~ex2_c_expo_fmt_b)
    f_byp_fmt_ex2_b_sign <= (~ex2_b_sign_fmt_b)
    f_byp_fmt_ex2_b_expo <= (~ex2_b_expo_fmt_b)
    f_byp_pic_ex2_a_sign <= (~ex2_a_sign_pic_b)
    f_byp_eie_ex2_a_expo <= (~ex2_a_expo_eie_b)
    f_byp_pic_ex2_c_sign <= (~ex2_c_sign_pic_b)
    f_byp_eie_ex2_c_expo <= (~ex2_c_expo_eie_b)
    f_byp_pic_ex2_b_sign <= (~ex2_b_sign_pic_b)
    f_byp_eie_ex2_b_expo <= (~ex2_b_expo_eie_b)
    act_si <= cat(act_so[2..0], f_byp_si)
    ex2_b_frac_si <= cat(ex2_b_frac_so[51..0], act_so[3])
    ex2_frac_a_fmt_si <= cat(ex2_frac_a_fmt_so[51..0], ex2_b_frac_so[52])
    ex2_frac_c_fmt_si <= cat(ex2_frac_c_fmt_so[51..0], ex2_frac_a_fmt_so[52])
    ex2_frac_b_fmt_si <= cat(ex2_frac_b_fmt_so[51..0], ex2_frac_c_fmt_so[52])
    frac_mul_c_si <= cat(frac_mul_c_so[52..0], ex2_frac_b_fmt_so[52])
    frac_mul_a_si <= cat(frac_mul_a_so[53..0], frac_mul_c_so[53])
    ex2_expo_a_eie_si <= cat(ex2_expo_a_eie_so[12..0], frac_mul_a_so[54])
    ex2_expo_c_eie_si <= cat(ex2_expo_c_eie_so[12..0], ex2_expo_a_eie_so[13])
    ex2_expo_b_eie_si <= cat(ex2_expo_b_eie_so[12..0], ex2_expo_c_eie_so[13])
    ex2_expo_a_fmt_si <= cat(ex2_expo_a_fmt_so[12..0], ex2_expo_b_eie_so[13])
    ex2_expo_c_fmt_si <= cat(ex2_expo_c_fmt_so[12..0], ex2_expo_a_fmt_so[13])
    ex2_expo_b_fmt_si <= cat(ex2_expo_b_fmt_so[12..0], ex2_expo_c_fmt_so[13])
    ex2_expo_b_alg_si <= cat(ex2_expo_b_alg_so[12..0], ex2_expo_b_fmt_so[13])
    ex2_expo_a_alg_si <= cat(ex2_expo_a_alg_so[11..0], ex2_expo_b_alg_so[13])
    ex2_expo_c_alg_si <= cat(ex2_expo_c_alg_so[11..0], ex2_expo_a_alg_so[12])
    f_byp_so <= ex2_expo_c_alg_so[12]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_din <= cat(spare_unused_3_3, spare_unused_2_2, spare_unused_1_1, spare_unused_0_0)
    ex2_b_frac_alg <= ex2_frac_b_alg_lat_qb
    ex2_a_frac_fmt <= ex2_frac_a_fmt_lat_qb
    ex2_c_frac_fmt <= ex2_frac_c_fmt_lat_qb
    ex2_b_frac_fmt <= ex2_frac_b_fmt_lat_qb
    ex2_frac_c_mul_lat_d <= cat(temp_ex1_c_frac_mul[53..1], temp_ex1_c_frac_mul[0])
    ex2_c_frac_mul_b <= ex2_frac_c_mul_lat_qb
    ex2_frac_a_mul_lat_d <= cat(
      temp_ex1_a_frac_mul[52], temp_ex1_a_frac_mul[35], temp_ex1_a_frac_mul[17],
      temp_ex1_a_frac_mul[51], temp_ex1_a_frac_mul[34], temp_ex1_a_frac_mul[16],
      temp_ex1_a_frac_mul[50], temp_ex1_a_frac_mul[33], temp_ex1_a_frac_mul[15],
      temp_ex1_a_frac_mul[49], temp_ex1_a_frac_mul[32], temp_ex1_a_frac_mul[14],
      temp_ex1_a_frac_mul[48], temp_ex1_a_frac_mul[31], temp_ex1_a_frac_mul[13],
      temp_ex1_a_frac_mul[47], temp_ex1_a_frac_mul[30], temp_ex1_a_frac_mul[12],
      temp_ex1_a_frac_mul[46], temp_ex1_a_frac_mul[29], temp_ex1_a_frac_mul[11],
      temp_ex1_a_frac_mul[45], temp_ex1_a_frac_mul[28], temp_ex1_a_frac_mul[10],
      temp_ex1_a_frac_mul[44], temp_ex1_a_frac_mul[27], temp_ex1_a_frac_mul[9],
      temp_ex1_a_frac_mul[43], temp_ex1_a_frac_mul[26], temp_ex1_a_frac_mul[8],
      temp_ex1_a_frac_mul[42], temp_ex1_a_frac_mul[25], temp_ex1_a_frac_mul[7],
      temp_ex1_a_frac_mul[41], temp_ex1_a_frac_mul[24], temp_ex1_a_frac_mul[6],
      temp_ex1_a_frac_mul[40], temp_ex1_a_frac_mul[23], temp_ex1_a_frac_mul[5],
      temp_ex1_a_frac_mul[39], temp_ex1_a_frac_mul[22], temp_ex1_a_frac_mul[4],
      temp_ex1_a_frac_mul[38], temp_ex1_a_frac_mul[21], temp_ex1_a_frac_mul[3],
      temp_ex1_a_frac_mul[37], temp_ex1_a_frac_mul[20], temp_ex1_a_frac_mul[2],
      temp_ex1_a_frac_mul[36], temp_ex1_a_frac_mul[19], temp_ex1_a_frac_mul[1],
      temp_ex1_a_frac_mul_17, temp_ex1_a_frac_mul[18], temp_ex1_a_frac_mul[0], temp_ex1_a_frac_mul_35
    )
    ex2_a_frac_mul_35_b <= ex2_frac_a_mul_lat_qb[0]
    ex2_a_frac_mul_17_b <= ex2_frac_a_mul_lat_qb[3]
    ex2_expo_b_alg_lat_d <= cat(ex1_b_sign_alg_b, ex1_b_expo_alg_b)
    ex2_b_expo_alg <= ex2_expo_b_alg_lat_qb[12..0]
    ex2_b_sign_alg <= ex2_expo_b_alg_lat_qb[13]
    ex2_c_expo_alg <= ex2_expo_c_alg_lat_qb
    ex2_a_expo_alg <= ex2_expo_a_alg_lat_qb
    ex2_expo_b_fmt_lat_d <= cat(ex1_b_sign_fmt_b, ex1_b_expo_fmt_b)
    ex2_b_expo_fmt <= ex2_expo_b_fmt_lat_qb[12..0]
    ex2_b_sign_fmt <= ex2_expo_b_fmt_lat_qb[13]
    ex2_expo_a_fmt_lat_d <= cat(ex1_a_sign_fmt_b, ex1_a_expo_fmt_b)
    ex2_a_expo_fmt <= ex2_expo_a_fmt_lat_qb[12..0]
    ex2_a_sign_fmt <= ex2_expo_a_fmt_lat_qb[13]
    ex2_expo_c_fmt_lat_d <= cat(ex1_c_sign_fmt_b, ex1_c_expo_fmt_b)
    ex2_c_expo_fmt <= ex2_expo_c_fmt_lat_qb[12..0]
    ex2_c_sign_fmt <= ex2_expo_c_fmt_lat_qb[13]
    ex2_expo_b_eie_lat_d <= cat(ex1_b_sign_pic_b, ex1_b_expo_eie_b)
    ex2_b_expo_eie <= ex2_expo_b_eie_lat_qb[12..0]
    ex2_b_sign_pic <= ex2_expo_b_eie_lat_qb[13]
    ex2_expo_a_eie_lat_d <= cat(ex1_a_sign_pic_b, ex1_a_expo_eie_b)
    ex2_a_expo_eie <= ex2_expo_a_eie_lat_qb[12..0]
    ex2_a_sign_pic <= ex2_expo_a_eie_lat_qb[13]
    ex2_expo_c_eie_lat_d <= cat(ex1_c_sign_pic_b, ex1_c_expo_eie_b)
    ex2_c_expo_eie <= ex2_expo_c_eie_lat_qb[12..0]
    ex2_c_sign_pic <= ex2_expo_c_eie_lat_qb[13]
    _ex1_a_k_expo_10_0_49 = (((~f_dcd_ex1_to_integer_b).replicate(11) & lit(0x469, width: 11)) | (f_dcd_ex1_emin_dp.replicate(11) & lit(1, width: 11)))
    ex1_a_k_expo_10_0 <= (_ex1_a_k_expo_10_0_49 | (f_dcd_ex1_emin_sp.replicate(11) & lit(0x381, width: 11)))
    ex1_a_k_expo <= cat(lit(0, width: 2), ex1_a_k_expo_10_0)
    ex1_c_k_expo_0_0 <= ((~cop_uc_imm) | f_dcd_ex1_uc_fc_1_0)
    ex1_c_k_expo <= cat(lit(0, width: 3), lit(0x1ff, width: 9), ex1_c_k_expo_0_0)
    _ex1_b_k_expo_9_0_50 = (((~bop_uc_imm).replicate(10) & lit(1, width: 10)) | (f_dcd_ex1_uc_fb_1_0.replicate(10) & lit(0x3ff, width: 10)))
    ex1_b_k_expo_9_0 <= ((_ex1_b_k_expo_9_0_50 | (f_dcd_ex1_uc_fb_0_5.replicate(10) & lit(0x3fe, width: 10))) | (f_dcd_ex1_uc_fb_0_75.replicate(10) & lit(0x3fe, width: 10)))
    ex1_b_k_expo <= cat(lit(0, width: 3), ex1_b_k_expo_9_0)
    ex1_c_k_frac_51_0 <= f_dcd_ex1_uc_fc_1_minus.replicate(52)
    ex1_c_k_frac_52_52 <= (~f_dcd_ex1_div_beg)
    ex1_c_k_frac <= cat(ex1_c_k_frac_52_52, ex1_c_k_frac_51_0)
    ex1_b_k_frac <= cat(bop_uc_imm, f_dcd_ex1_uc_fb_0_75, lit(0, width: 51))
    ex1_a_expo_pre1_b_0_0 <= (~((sel_a_res0 & ex7_expo_res_ear[0]) | (sel_a_res1 & ex7_expo_a_res_dly[0])))
    ex1_a_expo_pre1_b_1_1 <= (~((sel_a_res0 & ex7_expo_res_ear[1]) | (sel_a_res1 & ex7_expo_a_res_dly[1])))
    ex1_a_expo_pre1_b_2_2 <= (~((sel_a_res0 & ex7_expo_res_ear[2]) | (sel_a_res1 & ex7_expo_a_res_dly[2])))
    ex1_a_expo_pre1_b_3_3 <= (~((sel_a_res0 & ex7_expo_res_ear[3]) | (sel_a_res1 & ex7_expo_a_res_dly[3])))
    ex1_a_expo_pre1_b_4_4 <= (~((sel_a_res0 & ex7_expo_res_ear[4]) | (sel_a_res1 & ex7_expo_a_res_dly[4])))
    ex1_a_expo_pre1_b_5_5 <= (~((sel_a_res0 & ex7_expo_res_ear[5]) | (sel_a_res1 & ex7_expo_a_res_dly[5])))
    ex1_a_expo_pre1_b_6_6 <= (~((sel_a_res0 & ex7_expo_res_ear[6]) | (sel_a_res1 & ex7_expo_a_res_dly[6])))
    ex1_a_expo_pre1_b_7_7 <= (~((sel_a_res0 & ex7_expo_res_ear[7]) | (sel_a_res1 & ex7_expo_a_res_dly[7])))
    ex1_a_expo_pre1_b_8_8 <= (~((sel_a_res0 & ex7_expo_res_ear[8]) | (sel_a_res1 & ex7_expo_a_res_dly[8])))
    ex1_a_expo_pre1_b_9_9 <= (~((sel_a_res0 & ex7_expo_res_ear[9]) | (sel_a_res1 & ex7_expo_a_res_dly[9])))
    ex1_a_expo_pre1_b_10_10 <= (~((sel_a_res0 & ex7_expo_res_ear[10]) | (sel_a_res1 & ex7_expo_a_res_dly[10])))
    ex1_a_expo_pre1_b_11_11 <= (~((sel_a_res0 & ex7_expo_res_ear[11]) | (sel_a_res1 & ex7_expo_a_res_dly[11])))
    ex1_a_expo_pre1_b_12_12 <= (~((sel_a_res0 & ex7_expo_res_ear[12]) | (sel_a_res1 & ex7_expo_a_res_dly[12])))
    ex1_a_expo_pre1_b <= cat(
      ex1_a_expo_pre1_b_12_12, ex1_a_expo_pre1_b_11_11, ex1_a_expo_pre1_b_10_10,
      ex1_a_expo_pre1_b_9_9, ex1_a_expo_pre1_b_8_8, ex1_a_expo_pre1_b_7_7, ex1_a_expo_pre1_b_6_6,
      ex1_a_expo_pre1_b_5_5, ex1_a_expo_pre1_b_4_4, ex1_a_expo_pre1_b_3_3, ex1_a_expo_pre1_b_2_2,
      ex1_a_expo_pre1_b_1_1, ex1_a_expo_pre1_b_0_0
    )
    ex1_c_expo_pre1_b_0_0 <= (~((sel_c_res0 & ex7_expo_res_ear[0]) | (sel_c_res1 & ex7_expo_c_res_dly[0])))
    ex1_c_expo_pre1_b_1_1 <= (~((sel_c_res0 & ex7_expo_res_ear[1]) | (sel_c_res1 & ex7_expo_c_res_dly[1])))
    ex1_c_expo_pre1_b_2_2 <= (~((sel_c_res0 & ex7_expo_res_ear[2]) | (sel_c_res1 & ex7_expo_c_res_dly[2])))
    ex1_c_expo_pre1_b_3_3 <= (~((sel_c_res0 & ex7_expo_res_ear[3]) | (sel_c_res1 & ex7_expo_c_res_dly[3])))
    ex1_c_expo_pre1_b_4_4 <= (~((sel_c_res0 & ex7_expo_res_ear[4]) | (sel_c_res1 & ex7_expo_c_res_dly[4])))
    ex1_c_expo_pre1_b_5_5 <= (~((sel_c_res0 & ex7_expo_res_ear[5]) | (sel_c_res1 & ex7_expo_c_res_dly[5])))
    ex1_c_expo_pre1_b_6_6 <= (~((sel_c_res0 & ex7_expo_res_ear[6]) | (sel_c_res1 & ex7_expo_c_res_dly[6])))
    ex1_c_expo_pre1_b_7_7 <= (~((sel_c_res0 & ex7_expo_res_ear[7]) | (sel_c_res1 & ex7_expo_c_res_dly[7])))
    ex1_c_expo_pre1_b_8_8 <= (~((sel_c_res0 & ex7_expo_res_ear[8]) | (sel_c_res1 & ex7_expo_c_res_dly[8])))
    ex1_c_expo_pre1_b_9_9 <= (~((sel_c_res0 & ex7_expo_res_ear[9]) | (sel_c_res1 & ex7_expo_c_res_dly[9])))
    ex1_c_expo_pre1_b_10_10 <= (~((sel_c_res0 & ex7_expo_res_ear[10]) | (sel_c_res1 & ex7_expo_c_res_dly[10])))
    ex1_c_expo_pre1_b_11_11 <= (~((sel_c_res0 & ex7_expo_res_ear[11]) | (sel_c_res1 & ex7_expo_c_res_dly[11])))
    ex1_c_expo_pre1_b_12_12 <= (~((sel_c_res0 & ex7_expo_res_ear[12]) | (sel_c_res1 & ex7_expo_c_res_dly[12])))
    ex1_c_expo_pre1_b <= cat(
      ex1_c_expo_pre1_b_12_12, ex1_c_expo_pre1_b_11_11, ex1_c_expo_pre1_b_10_10,
      ex1_c_expo_pre1_b_9_9, ex1_c_expo_pre1_b_8_8, ex1_c_expo_pre1_b_7_7, ex1_c_expo_pre1_b_6_6,
      ex1_c_expo_pre1_b_5_5, ex1_c_expo_pre1_b_4_4, ex1_c_expo_pre1_b_3_3, ex1_c_expo_pre1_b_2_2,
      ex1_c_expo_pre1_b_1_1, ex1_c_expo_pre1_b_0_0
    )
    ex1_b_expo_pre1_b_0_0 <= (~((sel_b_res0 & ex7_expo_res_ear[0]) | (sel_b_res1 & ex7_expo_b_res_dly[0])))
    ex1_b_expo_pre1_b_1_1 <= (~((sel_b_res0 & ex7_expo_res_ear[1]) | (sel_b_res1 & ex7_expo_b_res_dly[1])))
    ex1_b_expo_pre1_b_2_2 <= (~((sel_b_res0 & ex7_expo_res_ear[2]) | (sel_b_res1 & ex7_expo_b_res_dly[2])))
    ex1_b_expo_pre1_b_3_3 <= (~((sel_b_res0 & ex7_expo_res_ear[3]) | (sel_b_res1 & ex7_expo_b_res_dly[3])))
    ex1_b_expo_pre1_b_4_4 <= (~((sel_b_res0 & ex7_expo_res_ear[4]) | (sel_b_res1 & ex7_expo_b_res_dly[4])))
    ex1_b_expo_pre1_b_5_5 <= (~((sel_b_res0 & ex7_expo_res_ear[5]) | (sel_b_res1 & ex7_expo_b_res_dly[5])))
    ex1_b_expo_pre1_b_6_6 <= (~((sel_b_res0 & ex7_expo_res_ear[6]) | (sel_b_res1 & ex7_expo_b_res_dly[6])))
    ex1_b_expo_pre1_b_7_7 <= (~((sel_b_res0 & ex7_expo_res_ear[7]) | (sel_b_res1 & ex7_expo_b_res_dly[7])))
    ex1_b_expo_pre1_b_8_8 <= (~((sel_b_res0 & ex7_expo_res_ear[8]) | (sel_b_res1 & ex7_expo_b_res_dly[8])))
    ex1_b_expo_pre1_b_9_9 <= (~((sel_b_res0 & ex7_expo_res_ear[9]) | (sel_b_res1 & ex7_expo_b_res_dly[9])))
    ex1_b_expo_pre1_b_10_10 <= (~((sel_b_res0 & ex7_expo_res_ear[10]) | (sel_b_res1 & ex7_expo_b_res_dly[10])))
    ex1_b_expo_pre1_b_11_11 <= (~((sel_b_res0 & ex7_expo_res_ear[11]) | (sel_b_res1 & ex7_expo_b_res_dly[11])))
    ex1_b_expo_pre1_b_12_12 <= (~((sel_b_res0 & ex7_expo_res_ear[12]) | (sel_b_res1 & ex7_expo_b_res_dly[12])))
    ex1_b_expo_pre1_b <= cat(
      ex1_b_expo_pre1_b_12_12, ex1_b_expo_pre1_b_11_11, ex1_b_expo_pre1_b_10_10,
      ex1_b_expo_pre1_b_9_9, ex1_b_expo_pre1_b_8_8, ex1_b_expo_pre1_b_7_7, ex1_b_expo_pre1_b_6_6,
      ex1_b_expo_pre1_b_5_5, ex1_b_expo_pre1_b_4_4, ex1_b_expo_pre1_b_3_3, ex1_b_expo_pre1_b_2_2,
      ex1_b_expo_pre1_b_1_1, ex1_b_expo_pre1_b_0_0
    )
    ex1_s_expo_pre1_b_0_0 <= (~((sel_s_res0 & ex7_expo_res_ear[0]) | (sel_s_res1 & ex7_expo_s_res_dly[0])))
    ex1_s_expo_pre1_b_1_1 <= (~((sel_s_res0 & ex7_expo_res_ear[1]) | (sel_s_res1 & ex7_expo_s_res_dly[1])))
    ex1_s_expo_pre1_b_2_2 <= (~((sel_s_res0 & ex7_expo_res_ear[2]) | (sel_s_res1 & ex7_expo_s_res_dly[2])))
    ex1_s_expo_pre1_b_3_3 <= (~((sel_s_res0 & ex7_expo_res_ear[3]) | (sel_s_res1 & ex7_expo_s_res_dly[3])))
    ex1_s_expo_pre1_b_4_4 <= (~((sel_s_res0 & ex7_expo_res_ear[4]) | (sel_s_res1 & ex7_expo_s_res_dly[4])))
    ex1_s_expo_pre1_b_5_5 <= (~((sel_s_res0 & ex7_expo_res_ear[5]) | (sel_s_res1 & ex7_expo_s_res_dly[5])))
    ex1_s_expo_pre1_b_6_6 <= (~((sel_s_res0 & ex7_expo_res_ear[6]) | (sel_s_res1 & ex7_expo_s_res_dly[6])))
    ex1_s_expo_pre1_b_7_7 <= (~((sel_s_res0 & ex7_expo_res_ear[7]) | (sel_s_res1 & ex7_expo_s_res_dly[7])))
    ex1_s_expo_pre1_b_8_8 <= (~((sel_s_res0 & ex7_expo_res_ear[8]) | (sel_s_res1 & ex7_expo_s_res_dly[8])))
    ex1_s_expo_pre1_b_9_9 <= (~((sel_s_res0 & ex7_expo_res_ear[9]) | (sel_s_res1 & ex7_expo_s_res_dly[9])))
    ex1_s_expo_pre1_b_10_10 <= (~((sel_s_res0 & ex7_expo_res_ear[10]) | (sel_s_res1 & ex7_expo_s_res_dly[10])))
    ex1_s_expo_pre1_b_11_11 <= (~((sel_s_res0 & ex7_expo_res_ear[11]) | (sel_s_res1 & ex7_expo_s_res_dly[11])))
    ex1_s_expo_pre1_b_12_12 <= (~((sel_s_res0 & ex7_expo_res_ear[12]) | (sel_s_res1 & ex7_expo_s_res_dly[12])))
    ex1_s_expo_pre1_b <= cat(
      ex1_s_expo_pre1_b_12_12, ex1_s_expo_pre1_b_11_11, ex1_s_expo_pre1_b_10_10,
      ex1_s_expo_pre1_b_9_9, ex1_s_expo_pre1_b_8_8, ex1_s_expo_pre1_b_7_7, ex1_s_expo_pre1_b_6_6,
      ex1_s_expo_pre1_b_5_5, ex1_s_expo_pre1_b_4_4, ex1_s_expo_pre1_b_3_3, ex1_s_expo_pre1_b_2_2,
      ex1_s_expo_pre1_b_1_1, ex1_s_expo_pre1_b_0_0
    )
    _ex1_a_expo_pre2_b_0_0_51 = (((sel_a_load0 & ex6_expo_lod_ear[0]) | (sel_a_reload0 & ex6_expo_relod_ear[0])) | (sel_a_load1 & ex7_expo_a_lod_dly[0]))
    ex1_a_expo_pre2_b_0_0 <= (~_ex1_a_expo_pre2_b_0_0_51)
    _ex1_a_expo_pre2_b_1_1_52 = (((sel_a_load0 & ex6_expo_lod_ear[1]) | (sel_a_reload0 & ex6_expo_relod_ear[1])) | (sel_a_load1 & ex7_expo_a_lod_dly[1]))
    ex1_a_expo_pre2_b_1_1 <= (~_ex1_a_expo_pre2_b_1_1_52)
    _ex1_a_expo_pre2_b_2_2_53 = (((sel_a_load0 & ex6_expo_lod_ear[2]) | (sel_a_reload0 & ex6_expo_relod_ear[2])) | (sel_a_load1 & ex7_expo_a_lod_dly[2]))
    ex1_a_expo_pre2_b_2_2 <= (~_ex1_a_expo_pre2_b_2_2_53)
    _ex1_a_expo_pre2_b_3_3_54 = (((sel_a_load0 & ex6_expo_lod_ear[3]) | (sel_a_reload0 & ex6_expo_relod_ear[3])) | (sel_a_load1 & ex7_expo_a_lod_dly[3]))
    ex1_a_expo_pre2_b_3_3 <= (~_ex1_a_expo_pre2_b_3_3_54)
    _ex1_a_expo_pre2_b_4_4_55 = (((sel_a_load0 & ex6_expo_lod_ear[4]) | (sel_a_reload0 & ex6_expo_relod_ear[4])) | (sel_a_load1 & ex7_expo_a_lod_dly[4]))
    ex1_a_expo_pre2_b_4_4 <= (~_ex1_a_expo_pre2_b_4_4_55)
    _ex1_a_expo_pre2_b_5_5_56 = (((sel_a_load0 & ex6_expo_lod_ear[5]) | (sel_a_reload0 & ex6_expo_relod_ear[5])) | (sel_a_load1 & ex7_expo_a_lod_dly[5]))
    ex1_a_expo_pre2_b_5_5 <= (~_ex1_a_expo_pre2_b_5_5_56)
    _ex1_a_expo_pre2_b_6_6_57 = (((sel_a_load0 & ex6_expo_lod_ear[6]) | (sel_a_reload0 & ex6_expo_relod_ear[6])) | (sel_a_load1 & ex7_expo_a_lod_dly[6]))
    ex1_a_expo_pre2_b_6_6 <= (~_ex1_a_expo_pre2_b_6_6_57)
    _ex1_a_expo_pre2_b_7_7_58 = (((sel_a_load0 & ex6_expo_lod_ear[7]) | (sel_a_reload0 & ex6_expo_relod_ear[7])) | (sel_a_load1 & ex7_expo_a_lod_dly[7]))
    ex1_a_expo_pre2_b_7_7 <= (~_ex1_a_expo_pre2_b_7_7_58)
    _ex1_a_expo_pre2_b_8_8_59 = (((sel_a_load0 & ex6_expo_lod_ear[8]) | (sel_a_reload0 & ex6_expo_relod_ear[8])) | (sel_a_load1 & ex7_expo_a_lod_dly[8]))
    ex1_a_expo_pre2_b_8_8 <= (~_ex1_a_expo_pre2_b_8_8_59)
    _ex1_a_expo_pre2_b_9_9_60 = (((sel_a_load0 & ex6_expo_lod_ear[9]) | (sel_a_reload0 & ex6_expo_relod_ear[9])) | (sel_a_load1 & ex7_expo_a_lod_dly[9]))
    ex1_a_expo_pre2_b_9_9 <= (~_ex1_a_expo_pre2_b_9_9_60)
    _ex1_a_expo_pre2_b_10_10_61 = (((sel_a_load0 & ex6_expo_lod_ear[10]) | (sel_a_reload0 & ex6_expo_relod_ear[10])) | (sel_a_load1 & ex7_expo_a_lod_dly[10]))
    ex1_a_expo_pre2_b_10_10 <= (~_ex1_a_expo_pre2_b_10_10_61)
    _ex1_a_expo_pre2_b_11_11_62 = (((sel_a_load0 & ex6_expo_lod_ear[11]) | (sel_a_reload0 & ex6_expo_relod_ear[11])) | (sel_a_load1 & ex7_expo_a_lod_dly[11]))
    ex1_a_expo_pre2_b_11_11 <= (~_ex1_a_expo_pre2_b_11_11_62)
    _ex1_a_expo_pre2_b_12_12_63 = (((sel_a_load0 & ex6_expo_lod_ear[12]) | (sel_a_reload0 & ex6_expo_relod_ear[12])) | (sel_a_load1 & ex7_expo_a_lod_dly[12]))
    ex1_a_expo_pre2_b_12_12 <= (~_ex1_a_expo_pre2_b_12_12_63)
    ex1_a_expo_pre2_b <= cat(
      ex1_a_expo_pre2_b_12_12, ex1_a_expo_pre2_b_11_11, ex1_a_expo_pre2_b_10_10,
      ex1_a_expo_pre2_b_9_9, ex1_a_expo_pre2_b_8_8, ex1_a_expo_pre2_b_7_7, ex1_a_expo_pre2_b_6_6,
      ex1_a_expo_pre2_b_5_5, ex1_a_expo_pre2_b_4_4, ex1_a_expo_pre2_b_3_3, ex1_a_expo_pre2_b_2_2,
      ex1_a_expo_pre2_b_1_1, ex1_a_expo_pre2_b_0_0
    )
    _ex1_c_expo_pre2_b_0_0_64 = (((sel_c_load0 & ex6_expo_lod_ear[0]) | (sel_c_reload0 & ex6_expo_relod_ear[0])) | (sel_c_load1 & ex7_expo_c_lod_dly[0]))
    ex1_c_expo_pre2_b_0_0 <= (~_ex1_c_expo_pre2_b_0_0_64)
    _ex1_c_expo_pre2_b_1_1_65 = (((sel_c_load0 & ex6_expo_lod_ear[1]) | (sel_c_reload0 & ex6_expo_relod_ear[1])) | (sel_c_load1 & ex7_expo_c_lod_dly[1]))
    ex1_c_expo_pre2_b_1_1 <= (~_ex1_c_expo_pre2_b_1_1_65)
    _ex1_c_expo_pre2_b_2_2_66 = (((sel_c_load0 & ex6_expo_lod_ear[2]) | (sel_c_reload0 & ex6_expo_relod_ear[2])) | (sel_c_load1 & ex7_expo_c_lod_dly[2]))
    ex1_c_expo_pre2_b_2_2 <= (~_ex1_c_expo_pre2_b_2_2_66)
    _ex1_c_expo_pre2_b_3_3_67 = (((sel_c_load0 & ex6_expo_lod_ear[3]) | (sel_c_reload0 & ex6_expo_relod_ear[3])) | (sel_c_load1 & ex7_expo_c_lod_dly[3]))
    ex1_c_expo_pre2_b_3_3 <= (~_ex1_c_expo_pre2_b_3_3_67)
    _ex1_c_expo_pre2_b_4_4_68 = (((sel_c_load0 & ex6_expo_lod_ear[4]) | (sel_c_reload0 & ex6_expo_relod_ear[4])) | (sel_c_load1 & ex7_expo_c_lod_dly[4]))
    ex1_c_expo_pre2_b_4_4 <= (~_ex1_c_expo_pre2_b_4_4_68)
    _ex1_c_expo_pre2_b_5_5_69 = (((sel_c_load0 & ex6_expo_lod_ear[5]) | (sel_c_reload0 & ex6_expo_relod_ear[5])) | (sel_c_load1 & ex7_expo_c_lod_dly[5]))
    ex1_c_expo_pre2_b_5_5 <= (~_ex1_c_expo_pre2_b_5_5_69)
    _ex1_c_expo_pre2_b_6_6_70 = (((sel_c_load0 & ex6_expo_lod_ear[6]) | (sel_c_reload0 & ex6_expo_relod_ear[6])) | (sel_c_load1 & ex7_expo_c_lod_dly[6]))
    ex1_c_expo_pre2_b_6_6 <= (~_ex1_c_expo_pre2_b_6_6_70)
    _ex1_c_expo_pre2_b_7_7_71 = (((sel_c_load0 & ex6_expo_lod_ear[7]) | (sel_c_reload0 & ex6_expo_relod_ear[7])) | (sel_c_load1 & ex7_expo_c_lod_dly[7]))
    ex1_c_expo_pre2_b_7_7 <= (~_ex1_c_expo_pre2_b_7_7_71)
    _ex1_c_expo_pre2_b_8_8_72 = (((sel_c_load0 & ex6_expo_lod_ear[8]) | (sel_c_reload0 & ex6_expo_relod_ear[8])) | (sel_c_load1 & ex7_expo_c_lod_dly[8]))
    ex1_c_expo_pre2_b_8_8 <= (~_ex1_c_expo_pre2_b_8_8_72)
    _ex1_c_expo_pre2_b_9_9_73 = (((sel_c_load0 & ex6_expo_lod_ear[9]) | (sel_c_reload0 & ex6_expo_relod_ear[9])) | (sel_c_load1 & ex7_expo_c_lod_dly[9]))
    ex1_c_expo_pre2_b_9_9 <= (~_ex1_c_expo_pre2_b_9_9_73)
    _ex1_c_expo_pre2_b_10_10_74 = (((sel_c_load0 & ex6_expo_lod_ear[10]) | (sel_c_reload0 & ex6_expo_relod_ear[10])) | (sel_c_load1 & ex7_expo_c_lod_dly[10]))
    ex1_c_expo_pre2_b_10_10 <= (~_ex1_c_expo_pre2_b_10_10_74)
    _ex1_c_expo_pre2_b_11_11_75 = (((sel_c_load0 & ex6_expo_lod_ear[11]) | (sel_c_reload0 & ex6_expo_relod_ear[11])) | (sel_c_load1 & ex7_expo_c_lod_dly[11]))
    ex1_c_expo_pre2_b_11_11 <= (~_ex1_c_expo_pre2_b_11_11_75)
    _ex1_c_expo_pre2_b_12_12_76 = (((sel_c_load0 & ex6_expo_lod_ear[12]) | (sel_c_reload0 & ex6_expo_relod_ear[12])) | (sel_c_load1 & ex7_expo_c_lod_dly[12]))
    ex1_c_expo_pre2_b_12_12 <= (~_ex1_c_expo_pre2_b_12_12_76)
    ex1_c_expo_pre2_b <= cat(
      ex1_c_expo_pre2_b_12_12, ex1_c_expo_pre2_b_11_11, ex1_c_expo_pre2_b_10_10,
      ex1_c_expo_pre2_b_9_9, ex1_c_expo_pre2_b_8_8, ex1_c_expo_pre2_b_7_7, ex1_c_expo_pre2_b_6_6,
      ex1_c_expo_pre2_b_5_5, ex1_c_expo_pre2_b_4_4, ex1_c_expo_pre2_b_3_3, ex1_c_expo_pre2_b_2_2,
      ex1_c_expo_pre2_b_1_1, ex1_c_expo_pre2_b_0_0
    )
    _ex1_b_expo_pre2_b_0_0_77 = (((sel_b_load0 & ex6_expo_lod_ear[0]) | (sel_b_reload0 & ex6_expo_relod_ear[0])) | (sel_b_load1 & ex7_expo_b_lod_dly[0]))
    ex1_b_expo_pre2_b_0_0 <= (~_ex1_b_expo_pre2_b_0_0_77)
    _ex1_b_expo_pre2_b_1_1_78 = (((sel_b_load0 & ex6_expo_lod_ear[1]) | (sel_b_reload0 & ex6_expo_relod_ear[1])) | (sel_b_load1 & ex7_expo_b_lod_dly[1]))
    ex1_b_expo_pre2_b_1_1 <= (~_ex1_b_expo_pre2_b_1_1_78)
    _ex1_b_expo_pre2_b_2_2_79 = (((sel_b_load0 & ex6_expo_lod_ear[2]) | (sel_b_reload0 & ex6_expo_relod_ear[2])) | (sel_b_load1 & ex7_expo_b_lod_dly[2]))
    ex1_b_expo_pre2_b_2_2 <= (~_ex1_b_expo_pre2_b_2_2_79)
    _ex1_b_expo_pre2_b_3_3_80 = (((sel_b_load0 & ex6_expo_lod_ear[3]) | (sel_b_reload0 & ex6_expo_relod_ear[3])) | (sel_b_load1 & ex7_expo_b_lod_dly[3]))
    ex1_b_expo_pre2_b_3_3 <= (~_ex1_b_expo_pre2_b_3_3_80)
    _ex1_b_expo_pre2_b_4_4_81 = (((sel_b_load0 & ex6_expo_lod_ear[4]) | (sel_b_reload0 & ex6_expo_relod_ear[4])) | (sel_b_load1 & ex7_expo_b_lod_dly[4]))
    ex1_b_expo_pre2_b_4_4 <= (~_ex1_b_expo_pre2_b_4_4_81)
    _ex1_b_expo_pre2_b_5_5_82 = (((sel_b_load0 & ex6_expo_lod_ear[5]) | (sel_b_reload0 & ex6_expo_relod_ear[5])) | (sel_b_load1 & ex7_expo_b_lod_dly[5]))
    ex1_b_expo_pre2_b_5_5 <= (~_ex1_b_expo_pre2_b_5_5_82)
    _ex1_b_expo_pre2_b_6_6_83 = (((sel_b_load0 & ex6_expo_lod_ear[6]) | (sel_b_reload0 & ex6_expo_relod_ear[6])) | (sel_b_load1 & ex7_expo_b_lod_dly[6]))
    ex1_b_expo_pre2_b_6_6 <= (~_ex1_b_expo_pre2_b_6_6_83)
    _ex1_b_expo_pre2_b_7_7_84 = (((sel_b_load0 & ex6_expo_lod_ear[7]) | (sel_b_reload0 & ex6_expo_relod_ear[7])) | (sel_b_load1 & ex7_expo_b_lod_dly[7]))
    ex1_b_expo_pre2_b_7_7 <= (~_ex1_b_expo_pre2_b_7_7_84)
    _ex1_b_expo_pre2_b_8_8_85 = (((sel_b_load0 & ex6_expo_lod_ear[8]) | (sel_b_reload0 & ex6_expo_relod_ear[8])) | (sel_b_load1 & ex7_expo_b_lod_dly[8]))
    ex1_b_expo_pre2_b_8_8 <= (~_ex1_b_expo_pre2_b_8_8_85)
    _ex1_b_expo_pre2_b_9_9_86 = (((sel_b_load0 & ex6_expo_lod_ear[9]) | (sel_b_reload0 & ex6_expo_relod_ear[9])) | (sel_b_load1 & ex7_expo_b_lod_dly[9]))
    ex1_b_expo_pre2_b_9_9 <= (~_ex1_b_expo_pre2_b_9_9_86)
    _ex1_b_expo_pre2_b_10_10_87 = (((sel_b_load0 & ex6_expo_lod_ear[10]) | (sel_b_reload0 & ex6_expo_relod_ear[10])) | (sel_b_load1 & ex7_expo_b_lod_dly[10]))
    ex1_b_expo_pre2_b_10_10 <= (~_ex1_b_expo_pre2_b_10_10_87)
    _ex1_b_expo_pre2_b_11_11_88 = (((sel_b_load0 & ex6_expo_lod_ear[11]) | (sel_b_reload0 & ex6_expo_relod_ear[11])) | (sel_b_load1 & ex7_expo_b_lod_dly[11]))
    ex1_b_expo_pre2_b_11_11 <= (~_ex1_b_expo_pre2_b_11_11_88)
    _ex1_b_expo_pre2_b_12_12_89 = (((sel_b_load0 & ex6_expo_lod_ear[12]) | (sel_b_reload0 & ex6_expo_relod_ear[12])) | (sel_b_load1 & ex7_expo_b_lod_dly[12]))
    ex1_b_expo_pre2_b_12_12 <= (~_ex1_b_expo_pre2_b_12_12_89)
    ex1_b_expo_pre2_b <= cat(
      ex1_b_expo_pre2_b_12_12, ex1_b_expo_pre2_b_11_11, ex1_b_expo_pre2_b_10_10,
      ex1_b_expo_pre2_b_9_9, ex1_b_expo_pre2_b_8_8, ex1_b_expo_pre2_b_7_7, ex1_b_expo_pre2_b_6_6,
      ex1_b_expo_pre2_b_5_5, ex1_b_expo_pre2_b_4_4, ex1_b_expo_pre2_b_3_3, ex1_b_expo_pre2_b_2_2,
      ex1_b_expo_pre2_b_1_1, ex1_b_expo_pre2_b_0_0
    )
    _ex1_s_expo_pre2_b_0_0_90 = (((sel_s_load0 & ex6_expo_lod_ear[0]) | (sel_s_reload0 & ex6_expo_relod_ear[0])) | (sel_s_load1 & ex7_expo_s_lod_dly[0]))
    ex1_s_expo_pre2_b_0_0 <= (~_ex1_s_expo_pre2_b_0_0_90)
    _ex1_s_expo_pre2_b_1_1_91 = (((sel_s_load0 & ex6_expo_lod_ear[1]) | (sel_s_reload0 & ex6_expo_relod_ear[1])) | (sel_s_load1 & ex7_expo_s_lod_dly[1]))
    ex1_s_expo_pre2_b_1_1 <= (~_ex1_s_expo_pre2_b_1_1_91)
    _ex1_s_expo_pre2_b_2_2_92 = (((sel_s_load0 & ex6_expo_lod_ear[2]) | (sel_s_reload0 & ex6_expo_relod_ear[2])) | (sel_s_load1 & ex7_expo_s_lod_dly[2]))
    ex1_s_expo_pre2_b_2_2 <= (~_ex1_s_expo_pre2_b_2_2_92)
    _ex1_s_expo_pre2_b_3_3_93 = (((sel_s_load0 & ex6_expo_lod_ear[3]) | (sel_s_reload0 & ex6_expo_relod_ear[3])) | (sel_s_load1 & ex7_expo_s_lod_dly[3]))
    ex1_s_expo_pre2_b_3_3 <= (~_ex1_s_expo_pre2_b_3_3_93)
    _ex1_s_expo_pre2_b_4_4_94 = (((sel_s_load0 & ex6_expo_lod_ear[4]) | (sel_s_reload0 & ex6_expo_relod_ear[4])) | (sel_s_load1 & ex7_expo_s_lod_dly[4]))
    ex1_s_expo_pre2_b_4_4 <= (~_ex1_s_expo_pre2_b_4_4_94)
    _ex1_s_expo_pre2_b_5_5_95 = (((sel_s_load0 & ex6_expo_lod_ear[5]) | (sel_s_reload0 & ex6_expo_relod_ear[5])) | (sel_s_load1 & ex7_expo_s_lod_dly[5]))
    ex1_s_expo_pre2_b_5_5 <= (~_ex1_s_expo_pre2_b_5_5_95)
    _ex1_s_expo_pre2_b_6_6_96 = (((sel_s_load0 & ex6_expo_lod_ear[6]) | (sel_s_reload0 & ex6_expo_relod_ear[6])) | (sel_s_load1 & ex7_expo_s_lod_dly[6]))
    ex1_s_expo_pre2_b_6_6 <= (~_ex1_s_expo_pre2_b_6_6_96)
    _ex1_s_expo_pre2_b_7_7_97 = (((sel_s_load0 & ex6_expo_lod_ear[7]) | (sel_s_reload0 & ex6_expo_relod_ear[7])) | (sel_s_load1 & ex7_expo_s_lod_dly[7]))
    ex1_s_expo_pre2_b_7_7 <= (~_ex1_s_expo_pre2_b_7_7_97)
    _ex1_s_expo_pre2_b_8_8_98 = (((sel_s_load0 & ex6_expo_lod_ear[8]) | (sel_s_reload0 & ex6_expo_relod_ear[8])) | (sel_s_load1 & ex7_expo_s_lod_dly[8]))
    ex1_s_expo_pre2_b_8_8 <= (~_ex1_s_expo_pre2_b_8_8_98)
    _ex1_s_expo_pre2_b_9_9_99 = (((sel_s_load0 & ex6_expo_lod_ear[9]) | (sel_s_reload0 & ex6_expo_relod_ear[9])) | (sel_s_load1 & ex7_expo_s_lod_dly[9]))
    ex1_s_expo_pre2_b_9_9 <= (~_ex1_s_expo_pre2_b_9_9_99)
    _ex1_s_expo_pre2_b_10_10_100 = (((sel_s_load0 & ex6_expo_lod_ear[10]) | (sel_s_reload0 & ex6_expo_relod_ear[10])) | (sel_s_load1 & ex7_expo_s_lod_dly[10]))
    ex1_s_expo_pre2_b_10_10 <= (~_ex1_s_expo_pre2_b_10_10_100)
    _ex1_s_expo_pre2_b_11_11_101 = (((sel_s_load0 & ex6_expo_lod_ear[11]) | (sel_s_reload0 & ex6_expo_relod_ear[11])) | (sel_s_load1 & ex7_expo_s_lod_dly[11]))
    ex1_s_expo_pre2_b_11_11 <= (~_ex1_s_expo_pre2_b_11_11_101)
    _ex1_s_expo_pre2_b_12_12_102 = (((sel_s_load0 & ex6_expo_lod_ear[12]) | (sel_s_reload0 & ex6_expo_relod_ear[12])) | (sel_s_load1 & ex7_expo_s_lod_dly[12]))
    ex1_s_expo_pre2_b_12_12 <= (~_ex1_s_expo_pre2_b_12_12_102)
    ex1_s_expo_pre2_b <= cat(
      ex1_s_expo_pre2_b_12_12, ex1_s_expo_pre2_b_11_11, ex1_s_expo_pre2_b_10_10,
      ex1_s_expo_pre2_b_9_9, ex1_s_expo_pre2_b_8_8, ex1_s_expo_pre2_b_7_7, ex1_s_expo_pre2_b_6_6,
      ex1_s_expo_pre2_b_5_5, ex1_s_expo_pre2_b_4_4, ex1_s_expo_pre2_b_3_3, ex1_s_expo_pre2_b_2_2,
      ex1_s_expo_pre2_b_1_1, ex1_s_expo_pre2_b_0_0
    )
    _ex1_a_expo_pre3_b_0_0_103 = ((((~f_dcd_ex1_to_integer_b) & lit(1, width: 1)) | (f_dcd_ex1_emin_dp & lit(1, width: 1))) | (f_dcd_ex1_emin_sp & lit(1, width: 1)))
    ex1_a_expo_pre3_b_0_0 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_0_0_103))
    _ex1_a_expo_pre3_b_1_1_104 = ((((~f_dcd_ex1_to_integer_b) & lit(0, width: 1)) | (f_dcd_ex1_emin_dp & lit(0, width: 1))) | (f_dcd_ex1_emin_sp & lit(0, width: 1)))
    ex1_a_expo_pre3_b_1_1 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_1_1_104))
    _ex1_a_expo_pre3_b_2_2_105 = ((((~f_dcd_ex1_to_integer_b) & lit(0, width: 1)) | (f_dcd_ex1_emin_dp & lit(0, width: 1))) | (f_dcd_ex1_emin_sp & lit(0, width: 1)))
    ex1_a_expo_pre3_b_2_2 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_2_2_105))
    _ex1_a_expo_pre3_b_3_3_106 = ((((~f_dcd_ex1_to_integer_b) & lit(1, width: 1)) | (f_dcd_ex1_emin_dp & lit(0, width: 1))) | (f_dcd_ex1_emin_sp & lit(0, width: 1)))
    ex1_a_expo_pre3_b_3_3 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_3_3_106))
    _ex1_a_expo_pre3_b_4_4_107 = ((((~f_dcd_ex1_to_integer_b) & lit(0, width: 1)) | (f_dcd_ex1_emin_dp & lit(0, width: 1))) | (f_dcd_ex1_emin_sp & lit(0, width: 1)))
    ex1_a_expo_pre3_b_4_4 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_4_4_107))
    _ex1_a_expo_pre3_b_5_5_108 = ((((~f_dcd_ex1_to_integer_b) & lit(1, width: 1)) | (f_dcd_ex1_emin_dp & lit(0, width: 1))) | (f_dcd_ex1_emin_sp & lit(0, width: 1)))
    ex1_a_expo_pre3_b_5_5 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_5_5_108))
    _ex1_a_expo_pre3_b_6_6_109 = ((((~f_dcd_ex1_to_integer_b) & lit(1, width: 1)) | (f_dcd_ex1_emin_dp & lit(0, width: 1))) | (f_dcd_ex1_emin_sp & lit(0, width: 1)))
    ex1_a_expo_pre3_b_6_6 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_6_6_109))
    _ex1_a_expo_pre3_b_7_7_110 = ((((~f_dcd_ex1_to_integer_b) & lit(0, width: 1)) | (f_dcd_ex1_emin_dp & lit(0, width: 1))) | (f_dcd_ex1_emin_sp & lit(1, width: 1)))
    ex1_a_expo_pre3_b_7_7 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_7_7_110))
    _ex1_a_expo_pre3_b_8_8_111 = ((((~f_dcd_ex1_to_integer_b) & lit(0, width: 1)) | (f_dcd_ex1_emin_dp & lit(0, width: 1))) | (f_dcd_ex1_emin_sp & lit(1, width: 1)))
    ex1_a_expo_pre3_b_8_8 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_8_8_111))
    _ex1_a_expo_pre3_b_9_9_112 = ((((~f_dcd_ex1_to_integer_b) & lit(0, width: 1)) | (f_dcd_ex1_emin_dp & lit(0, width: 1))) | (f_dcd_ex1_emin_sp & lit(1, width: 1)))
    ex1_a_expo_pre3_b_9_9 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_9_9_112))
    _ex1_a_expo_pre3_b_10_10_113 = ((((~f_dcd_ex1_to_integer_b) & lit(1, width: 1)) | (f_dcd_ex1_emin_dp & lit(0, width: 1))) | (f_dcd_ex1_emin_sp & lit(0, width: 1)))
    ex1_a_expo_pre3_b_10_10 <= (~(sel_a_imm & _ex1_a_expo_pre3_b_10_10_113))
    ex1_a_expo_pre3_b <= cat(
      lit(1, width: 1), lit(1, width: 1), ex1_a_expo_pre3_b_10_10, ex1_a_expo_pre3_b_9_9,
      ex1_a_expo_pre3_b_8_8, ex1_a_expo_pre3_b_7_7, ex1_a_expo_pre3_b_6_6, ex1_a_expo_pre3_b_5_5,
      ex1_a_expo_pre3_b_4_4, ex1_a_expo_pre3_b_3_3, ex1_a_expo_pre3_b_2_2, ex1_a_expo_pre3_b_1_1,
      ex1_a_expo_pre3_b_0_0
    )
    ex1_c_expo_pre3_b_0_0 <= (~(sel_c_imm & ex1_c_k_expo_0_0))
    ex1_c_expo_pre3_b_1_1 <= (~sel_c_imm)
    ex1_c_expo_pre3_b_2_2 <= (~sel_c_imm)
    ex1_c_expo_pre3_b_3_3 <= (~sel_c_imm)
    ex1_c_expo_pre3_b_4_4 <= (~sel_c_imm)
    ex1_c_expo_pre3_b_5_5 <= (~sel_c_imm)
    ex1_c_expo_pre3_b_6_6 <= (~sel_c_imm)
    ex1_c_expo_pre3_b_7_7 <= (~sel_c_imm)
    ex1_c_expo_pre3_b_8_8 <= (~sel_c_imm)
    ex1_c_expo_pre3_b_9_9 <= (~sel_c_imm)
    ex1_c_expo_pre3_b <= cat(
      lit(1, width: 1), lit(1, width: 1), lit(1, width: 1), ex1_c_expo_pre3_b_9_9,
      ex1_c_expo_pre3_b_8_8, ex1_c_expo_pre3_b_7_7, ex1_c_expo_pre3_b_6_6, ex1_c_expo_pre3_b_5_5,
      ex1_c_expo_pre3_b_4_4, ex1_c_expo_pre3_b_3_3, ex1_c_expo_pre3_b_2_2, ex1_c_expo_pre3_b_1_1,
      ex1_c_expo_pre3_b_0_0
    )
    _ex1_b_expo_pre3_b_0_0_114 = ((((~bop_uc_imm) & lit(1, width: 1)) | (f_dcd_ex1_uc_fb_1_0 & lit(1, width: 1))) | (f_dcd_ex1_uc_fb_0_5 & lit(0, width: 1)))
    ex1_b_expo_pre3_b_0_0 <= (~(sel_b_imm & (_ex1_b_expo_pre3_b_0_0_114 | (f_dcd_ex1_uc_fb_0_75 & lit(0, width: 1)))))
    _ex1_b_expo_pre3_b_1_1_115 = ((((~bop_uc_imm) & lit(0, width: 1)) | (f_dcd_ex1_uc_fb_1_0 & lit(1, width: 1))) | (f_dcd_ex1_uc_fb_0_5 & lit(1, width: 1)))
    ex1_b_expo_pre3_b_1_1 <= (~(sel_b_imm & (_ex1_b_expo_pre3_b_1_1_115 | (f_dcd_ex1_uc_fb_0_75 & lit(1, width: 1)))))
    ex1_b_expo_pre3_b_2_2 <= (~(sel_b_imm & (_ex1_b_expo_pre3_b_1_1_115 | (f_dcd_ex1_uc_fb_0_75 & lit(1, width: 1)))))
    ex1_b_expo_pre3_b_3_3 <= (~(sel_b_imm & (_ex1_b_expo_pre3_b_1_1_115 | (f_dcd_ex1_uc_fb_0_75 & lit(1, width: 1)))))
    ex1_b_expo_pre3_b_4_4 <= (~(sel_b_imm & (_ex1_b_expo_pre3_b_1_1_115 | (f_dcd_ex1_uc_fb_0_75 & lit(1, width: 1)))))
    ex1_b_expo_pre3_b_5_5 <= (~(sel_b_imm & (_ex1_b_expo_pre3_b_1_1_115 | (f_dcd_ex1_uc_fb_0_75 & lit(1, width: 1)))))
    ex1_b_expo_pre3_b_6_6 <= (~(sel_b_imm & (_ex1_b_expo_pre3_b_1_1_115 | (f_dcd_ex1_uc_fb_0_75 & lit(1, width: 1)))))
    ex1_b_expo_pre3_b_7_7 <= (~(sel_b_imm & (_ex1_b_expo_pre3_b_1_1_115 | (f_dcd_ex1_uc_fb_0_75 & lit(1, width: 1)))))
    ex1_b_expo_pre3_b_8_8 <= (~(sel_b_imm & (_ex1_b_expo_pre3_b_1_1_115 | (f_dcd_ex1_uc_fb_0_75 & lit(1, width: 1)))))
    ex1_b_expo_pre3_b_9_9 <= (~(sel_b_imm & (_ex1_b_expo_pre3_b_1_1_115 | (f_dcd_ex1_uc_fb_0_75 & lit(1, width: 1)))))
    ex1_b_expo_pre3_b <= cat(
      lit(1, width: 1), lit(1, width: 1), lit(1, width: 1), ex1_b_expo_pre3_b_9_9,
      ex1_b_expo_pre3_b_8_8, ex1_b_expo_pre3_b_7_7, ex1_b_expo_pre3_b_6_6, ex1_b_expo_pre3_b_5_5,
      ex1_b_expo_pre3_b_4_4, ex1_b_expo_pre3_b_3_3, ex1_b_expo_pre3_b_2_2, ex1_b_expo_pre3_b_1_1,
      ex1_b_expo_pre3_b_0_0
    )
    ex1_a_expo_pre_0_0 <= (~((ex1_a_expo_pre1_b_0_0 & ex1_a_expo_pre2_b_0_0) & ex1_a_expo_pre3_b_0_0))
    ex1_a_expo_pre_1_1 <= (~((ex1_a_expo_pre1_b_1_1 & ex1_a_expo_pre2_b_1_1) & ex1_a_expo_pre3_b_1_1))
    ex1_a_expo_pre_2_2 <= (~((ex1_a_expo_pre1_b_2_2 & ex1_a_expo_pre2_b_2_2) & ex1_a_expo_pre3_b_2_2))
    ex1_a_expo_pre_3_3 <= (~((ex1_a_expo_pre1_b_3_3 & ex1_a_expo_pre2_b_3_3) & ex1_a_expo_pre3_b_3_3))
    ex1_a_expo_pre_4_4 <= (~((ex1_a_expo_pre1_b_4_4 & ex1_a_expo_pre2_b_4_4) & ex1_a_expo_pre3_b_4_4))
    ex1_a_expo_pre_5_5 <= (~((ex1_a_expo_pre1_b_5_5 & ex1_a_expo_pre2_b_5_5) & ex1_a_expo_pre3_b_5_5))
    ex1_a_expo_pre_6_6 <= (~((ex1_a_expo_pre1_b_6_6 & ex1_a_expo_pre2_b_6_6) & ex1_a_expo_pre3_b_6_6))
    ex1_a_expo_pre_7_7 <= (~((ex1_a_expo_pre1_b_7_7 & ex1_a_expo_pre2_b_7_7) & ex1_a_expo_pre3_b_7_7))
    ex1_a_expo_pre_8_8 <= (~((ex1_a_expo_pre1_b_8_8 & ex1_a_expo_pre2_b_8_8) & ex1_a_expo_pre3_b_8_8))
    ex1_a_expo_pre_9_9 <= (~((ex1_a_expo_pre1_b_9_9 & ex1_a_expo_pre2_b_9_9) & ex1_a_expo_pre3_b_9_9))
    ex1_a_expo_pre_10_10 <= (~((ex1_a_expo_pre1_b_10_10 & ex1_a_expo_pre2_b_10_10) & ex1_a_expo_pre3_b_10_10))
    ex1_a_expo_pre_11_11 <= (~(ex1_a_expo_pre1_b_11_11 & ex1_a_expo_pre2_b_11_11))
    ex1_a_expo_pre_12_12 <= (~(ex1_a_expo_pre1_b_12_12 & ex1_a_expo_pre2_b_12_12))
    ex1_a_expo_pre <= cat(
      ex1_a_expo_pre_12_12, ex1_a_expo_pre_11_11, ex1_a_expo_pre_10_10, ex1_a_expo_pre_9_9,
      ex1_a_expo_pre_8_8, ex1_a_expo_pre_7_7, ex1_a_expo_pre_6_6, ex1_a_expo_pre_5_5,
      ex1_a_expo_pre_4_4, ex1_a_expo_pre_3_3, ex1_a_expo_pre_2_2, ex1_a_expo_pre_1_1,
      ex1_a_expo_pre_0_0
    )
    ex1_c_expo_pre_0_0 <= (~((ex1_c_expo_pre1_b_0_0 & ex1_c_expo_pre2_b_0_0) & ex1_c_expo_pre3_b_0_0))
    ex1_c_expo_pre_1_1 <= (~((ex1_c_expo_pre1_b_1_1 & ex1_c_expo_pre2_b_1_1) & ex1_c_expo_pre3_b_1_1))
    ex1_c_expo_pre_2_2 <= (~((ex1_c_expo_pre1_b_2_2 & ex1_c_expo_pre2_b_2_2) & ex1_c_expo_pre3_b_2_2))
    ex1_c_expo_pre_3_3 <= (~((ex1_c_expo_pre1_b_3_3 & ex1_c_expo_pre2_b_3_3) & ex1_c_expo_pre3_b_3_3))
    ex1_c_expo_pre_4_4 <= (~((ex1_c_expo_pre1_b_4_4 & ex1_c_expo_pre2_b_4_4) & ex1_c_expo_pre3_b_4_4))
    ex1_c_expo_pre_5_5 <= (~((ex1_c_expo_pre1_b_5_5 & ex1_c_expo_pre2_b_5_5) & ex1_c_expo_pre3_b_5_5))
    ex1_c_expo_pre_6_6 <= (~((ex1_c_expo_pre1_b_6_6 & ex1_c_expo_pre2_b_6_6) & ex1_c_expo_pre3_b_6_6))
    ex1_c_expo_pre_7_7 <= (~((ex1_c_expo_pre1_b_7_7 & ex1_c_expo_pre2_b_7_7) & ex1_c_expo_pre3_b_7_7))
    ex1_c_expo_pre_8_8 <= (~((ex1_c_expo_pre1_b_8_8 & ex1_c_expo_pre2_b_8_8) & ex1_c_expo_pre3_b_8_8))
    ex1_c_expo_pre_9_9 <= (~((ex1_c_expo_pre1_b_9_9 & ex1_c_expo_pre2_b_9_9) & ex1_c_expo_pre3_b_9_9))
    ex1_c_expo_pre_10_10 <= (~(ex1_c_expo_pre1_b_10_10 & ex1_c_expo_pre2_b_10_10))
    ex1_c_expo_pre_11_11 <= (~(ex1_c_expo_pre1_b_11_11 & ex1_c_expo_pre2_b_11_11))
    ex1_c_expo_pre_12_12 <= (~(ex1_c_expo_pre1_b_12_12 & ex1_c_expo_pre2_b_12_12))
    ex1_c_expo_pre <= cat(
      ex1_c_expo_pre_12_12, ex1_c_expo_pre_11_11, ex1_c_expo_pre_10_10, ex1_c_expo_pre_9_9,
      ex1_c_expo_pre_8_8, ex1_c_expo_pre_7_7, ex1_c_expo_pre_6_6, ex1_c_expo_pre_5_5,
      ex1_c_expo_pre_4_4, ex1_c_expo_pre_3_3, ex1_c_expo_pre_2_2, ex1_c_expo_pre_1_1,
      ex1_c_expo_pre_0_0
    )
    ex1_b_expo_pre_0_0 <= (~((ex1_b_expo_pre1_b_0_0 & ex1_b_expo_pre2_b_0_0) & ex1_b_expo_pre3_b_0_0))
    ex1_b_expo_pre_1_1 <= (~((ex1_b_expo_pre1_b_1_1 & ex1_b_expo_pre2_b_1_1) & ex1_b_expo_pre3_b_1_1))
    ex1_b_expo_pre_2_2 <= (~((ex1_b_expo_pre1_b_2_2 & ex1_b_expo_pre2_b_2_2) & ex1_b_expo_pre3_b_2_2))
    ex1_b_expo_pre_3_3 <= (~((ex1_b_expo_pre1_b_3_3 & ex1_b_expo_pre2_b_3_3) & ex1_b_expo_pre3_b_3_3))
    ex1_b_expo_pre_4_4 <= (~((ex1_b_expo_pre1_b_4_4 & ex1_b_expo_pre2_b_4_4) & ex1_b_expo_pre3_b_4_4))
    ex1_b_expo_pre_5_5 <= (~((ex1_b_expo_pre1_b_5_5 & ex1_b_expo_pre2_b_5_5) & ex1_b_expo_pre3_b_5_5))
    ex1_b_expo_pre_6_6 <= (~((ex1_b_expo_pre1_b_6_6 & ex1_b_expo_pre2_b_6_6) & ex1_b_expo_pre3_b_6_6))
    ex1_b_expo_pre_7_7 <= (~((ex1_b_expo_pre1_b_7_7 & ex1_b_expo_pre2_b_7_7) & ex1_b_expo_pre3_b_7_7))
    ex1_b_expo_pre_8_8 <= (~((ex1_b_expo_pre1_b_8_8 & ex1_b_expo_pre2_b_8_8) & ex1_b_expo_pre3_b_8_8))
    ex1_b_expo_pre_9_9 <= (~((ex1_b_expo_pre1_b_9_9 & ex1_b_expo_pre2_b_9_9) & ex1_b_expo_pre3_b_9_9))
    ex1_b_expo_pre_10_10 <= (~(ex1_b_expo_pre1_b_10_10 & ex1_b_expo_pre2_b_10_10))
    ex1_b_expo_pre_11_11 <= (~(ex1_b_expo_pre1_b_11_11 & ex1_b_expo_pre2_b_11_11))
    ex1_b_expo_pre_12_12 <= (~(ex1_b_expo_pre1_b_12_12 & ex1_b_expo_pre2_b_12_12))
    ex1_b_expo_pre <= cat(
      ex1_b_expo_pre_12_12, ex1_b_expo_pre_11_11, ex1_b_expo_pre_10_10, ex1_b_expo_pre_9_9,
      ex1_b_expo_pre_8_8, ex1_b_expo_pre_7_7, ex1_b_expo_pre_6_6, ex1_b_expo_pre_5_5,
      ex1_b_expo_pre_4_4, ex1_b_expo_pre_3_3, ex1_b_expo_pre_2_2, ex1_b_expo_pre_1_1,
      ex1_b_expo_pre_0_0
    )
    ex1_s_expo_pre_0_0 <= (~((ex1_s_expo_pre1_b_0_0 & ex1_s_expo_pre2_b_0_0) & ex1_s_expo_pre3_b[0]))
    ex1_s_expo_pre_1_1 <= (~((ex1_s_expo_pre1_b_1_1 & ex1_s_expo_pre2_b_1_1) & ex1_s_expo_pre3_b[1]))
    ex1_s_expo_pre_2_2 <= (~((ex1_s_expo_pre1_b_2_2 & ex1_s_expo_pre2_b_2_2) & ex1_s_expo_pre3_b[2]))
    ex1_s_expo_pre_3_3 <= (~((ex1_s_expo_pre1_b_3_3 & ex1_s_expo_pre2_b_3_3) & ex1_s_expo_pre3_b[3]))
    ex1_s_expo_pre_4_4 <= (~((ex1_s_expo_pre1_b_4_4 & ex1_s_expo_pre2_b_4_4) & ex1_s_expo_pre3_b[4]))
    ex1_s_expo_pre_5_5 <= (~((ex1_s_expo_pre1_b_5_5 & ex1_s_expo_pre2_b_5_5) & ex1_s_expo_pre3_b[5]))
    ex1_s_expo_pre_6_6 <= (~((ex1_s_expo_pre1_b_6_6 & ex1_s_expo_pre2_b_6_6) & ex1_s_expo_pre3_b[6]))
    ex1_s_expo_pre_7_7 <= (~((ex1_s_expo_pre1_b_7_7 & ex1_s_expo_pre2_b_7_7) & ex1_s_expo_pre3_b[7]))
    ex1_s_expo_pre_8_8 <= (~((ex1_s_expo_pre1_b_8_8 & ex1_s_expo_pre2_b_8_8) & ex1_s_expo_pre3_b[8]))
    ex1_s_expo_pre_9_9 <= (~((ex1_s_expo_pre1_b_9_9 & ex1_s_expo_pre2_b_9_9) & ex1_s_expo_pre3_b[9]))
    ex1_s_expo_pre_10_10 <= (~(ex1_s_expo_pre1_b_10_10 & ex1_s_expo_pre2_b_10_10))
    ex1_s_expo_pre_11_11 <= (~(ex1_s_expo_pre1_b_11_11 & ex1_s_expo_pre2_b_11_11))
    ex1_s_expo_pre_12_12 <= (~(ex1_s_expo_pre1_b_12_12 & ex1_s_expo_pre2_b_12_12))
    ex1_s_expo_pre <= cat(
      ex1_s_expo_pre_12_12, ex1_s_expo_pre_11_11, ex1_s_expo_pre_10_10, ex1_s_expo_pre_9_9,
      ex1_s_expo_pre_8_8, ex1_s_expo_pre_7_7, ex1_s_expo_pre_6_6, ex1_s_expo_pre_5_5,
      ex1_s_expo_pre_4_4, ex1_s_expo_pre_3_3, ex1_s_expo_pre_2_2, ex1_s_expo_pre_1_1,
      ex1_s_expo_pre_0_0
    )
    ex1_c_frac_pre3_b_0_0 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_1_1 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_2_2 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_3_3 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_4_4 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_5_5 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_6_6 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_7_7 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_8_8 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_9_9 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_10_10 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_11_11 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_12_12 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_13_13 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_14_14 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_15_15 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_16_16 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_17_17 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_18_18 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_19_19 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_20_20 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_21_21 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_22_22 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_23_23 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_24_24 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_25_25 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_26_26 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_27_27 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_28_28 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_29_29 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_30_30 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_31_31 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_32_32 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_33_33 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_34_34 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_35_35 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_36_36 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_37_37 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_38_38 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_39_39 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_40_40 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_41_41 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_42_42 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_43_43 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_44_44 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_45_45 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_46_46 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_47_47 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_48_48 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_49_49 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_50_50 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_51_51 <= (~(sel_c_imm & f_dcd_ex1_uc_fc_1_minus))
    ex1_c_frac_pre3_b_52_52 <= (~(sel_c_imm & ex1_c_k_frac_52_52))
    ex1_c_frac_pre3_b <= cat(
      ex1_c_frac_pre3_b_52_52, ex1_c_frac_pre3_b_51_51, ex1_c_frac_pre3_b_50_50,
      ex1_c_frac_pre3_b_49_49, ex1_c_frac_pre3_b_48_48, ex1_c_frac_pre3_b_47_47,
      ex1_c_frac_pre3_b_46_46, ex1_c_frac_pre3_b_45_45, ex1_c_frac_pre3_b_44_44,
      ex1_c_frac_pre3_b_43_43, ex1_c_frac_pre3_b_42_42, ex1_c_frac_pre3_b_41_41,
      ex1_c_frac_pre3_b_40_40, ex1_c_frac_pre3_b_39_39, ex1_c_frac_pre3_b_38_38,
      ex1_c_frac_pre3_b_37_37, ex1_c_frac_pre3_b_36_36, ex1_c_frac_pre3_b_35_35,
      ex1_c_frac_pre3_b_34_34, ex1_c_frac_pre3_b_33_33, ex1_c_frac_pre3_b_32_32,
      ex1_c_frac_pre3_b_31_31, ex1_c_frac_pre3_b_30_30, ex1_c_frac_pre3_b_29_29,
      ex1_c_frac_pre3_b_28_28, ex1_c_frac_pre3_b_27_27, ex1_c_frac_pre3_b_26_26,
      ex1_c_frac_pre3_b_25_25, ex1_c_frac_pre3_b_24_24, ex1_c_frac_pre3_b_23_23,
      ex1_c_frac_pre3_b_22_22, ex1_c_frac_pre3_b_21_21, ex1_c_frac_pre3_b_20_20,
      ex1_c_frac_pre3_b_19_19, ex1_c_frac_pre3_b_18_18, ex1_c_frac_pre3_b_17_17,
      ex1_c_frac_pre3_b_16_16, ex1_c_frac_pre3_b_15_15, ex1_c_frac_pre3_b_14_14,
      ex1_c_frac_pre3_b_13_13, ex1_c_frac_pre3_b_12_12, ex1_c_frac_pre3_b_11_11,
      ex1_c_frac_pre3_b_10_10, ex1_c_frac_pre3_b_9_9, ex1_c_frac_pre3_b_8_8, ex1_c_frac_pre3_b_7_7,
      ex1_c_frac_pre3_b_6_6, ex1_c_frac_pre3_b_5_5, ex1_c_frac_pre3_b_4_4, ex1_c_frac_pre3_b_3_3,
      ex1_c_frac_pre3_b_2_2, ex1_c_frac_pre3_b_1_1, ex1_c_frac_pre3_b_0_0
    )
    ex1_b_frac_pre3_b_0_0 <= (~(sel_b_imm & f_dcd_ex1_uc_fb_0_75))
    ex1_b_frac_pre3_b_1_1 <= (~(sel_b_imm & bop_uc_imm))
    ex1_b_frac_pre3_b <= cat(ex1_b_frac_pre3_b_1_1, ex1_b_frac_pre3_b_0_0)
    ex1_a_frac_pre1_b_0_0 <= (~((sel_a_res0 & ex7_frac_res_ear[0]) | (sel_a_res1 & ex7_frac_a_res_dly[0])))
    ex1_a_frac_pre1_b_1_1 <= (~((sel_a_res0 & ex7_frac_res_ear[1]) | (sel_a_res1 & ex7_frac_a_res_dly[1])))
    ex1_a_frac_pre1_b_2_2 <= (~((sel_a_res0 & ex7_frac_res_ear[2]) | (sel_a_res1 & ex7_frac_a_res_dly[2])))
    ex1_a_frac_pre1_b_3_3 <= (~((sel_a_res0 & ex7_frac_res_ear[3]) | (sel_a_res1 & ex7_frac_a_res_dly[3])))
    ex1_a_frac_pre1_b_4_4 <= (~((sel_a_res0 & ex7_frac_res_ear[4]) | (sel_a_res1 & ex7_frac_a_res_dly[4])))
    ex1_a_frac_pre1_b_5_5 <= (~((sel_a_res0 & ex7_frac_res_ear[5]) | (sel_a_res1 & ex7_frac_a_res_dly[5])))
    ex1_a_frac_pre1_b_6_6 <= (~((sel_a_res0 & ex7_frac_res_ear[6]) | (sel_a_res1 & ex7_frac_a_res_dly[6])))
    ex1_a_frac_pre1_b_7_7 <= (~((sel_a_res0 & ex7_frac_res_ear[7]) | (sel_a_res1 & ex7_frac_a_res_dly[7])))
    ex1_a_frac_pre1_b_8_8 <= (~((sel_a_res0 & ex7_frac_res_ear[8]) | (sel_a_res1 & ex7_frac_a_res_dly[8])))
    ex1_a_frac_pre1_b_9_9 <= (~((sel_a_res0 & ex7_frac_res_ear[9]) | (sel_a_res1 & ex7_frac_a_res_dly[9])))
    ex1_a_frac_pre1_b_10_10 <= (~((sel_a_res0 & ex7_frac_res_ear[10]) | (sel_a_res1 & ex7_frac_a_res_dly[10])))
    ex1_a_frac_pre1_b_11_11 <= (~((sel_a_res0 & ex7_frac_res_ear[11]) | (sel_a_res1 & ex7_frac_a_res_dly[11])))
    ex1_a_frac_pre1_b_12_12 <= (~((sel_a_res0 & ex7_frac_res_ear[12]) | (sel_a_res1 & ex7_frac_a_res_dly[12])))
    ex1_a_frac_pre1_b_13_13 <= (~((sel_a_res0 & ex7_frac_res_ear[13]) | (sel_a_res1 & ex7_frac_a_res_dly[13])))
    ex1_a_frac_pre1_b_14_14 <= (~((sel_a_res0 & ex7_frac_res_ear[14]) | (sel_a_res1 & ex7_frac_a_res_dly[14])))
    ex1_a_frac_pre1_b_15_15 <= (~((sel_a_res0 & ex7_frac_res_ear[15]) | (sel_a_res1 & ex7_frac_a_res_dly[15])))
    ex1_a_frac_pre1_b_16_16 <= (~((sel_a_res0 & ex7_frac_res_ear[16]) | (sel_a_res1 & ex7_frac_a_res_dly[16])))
    ex1_a_frac_pre1_b_17_17 <= (~((sel_a_res0 & ex7_frac_res_ear[17]) | (sel_a_res1 & ex7_frac_a_res_dly[17])))
    ex1_a_frac_pre1_b_18_18 <= (~((sel_a_res0 & ex7_frac_res_ear[18]) | (sel_a_res1 & ex7_frac_a_res_dly[18])))
    ex1_a_frac_pre1_b_19_19 <= (~((sel_a_res0 & ex7_frac_res_ear[19]) | (sel_a_res1 & ex7_frac_a_res_dly[19])))
    ex1_a_frac_pre1_b_20_20 <= (~((sel_a_res0 & ex7_frac_res_ear[20]) | (sel_a_res1 & ex7_frac_a_res_dly[20])))
    ex1_a_frac_pre1_b_21_21 <= (~((sel_a_res0 & ex7_frac_res_ear[21]) | (sel_a_res1 & ex7_frac_a_res_dly[21])))
    ex1_a_frac_pre1_b_22_22 <= (~((sel_a_res0 & ex7_frac_res_ear[22]) | (sel_a_res1 & ex7_frac_a_res_dly[22])))
    ex1_a_frac_pre1_b_23_23 <= (~((sel_a_res0 & ex7_frac_res_ear[23]) | (sel_a_res1 & ex7_frac_a_res_dly[23])))
    ex1_a_frac_pre1_b_24_24 <= (~((sel_a_res0 & ex7_frac_res_ear[24]) | (sel_a_res1 & ex7_frac_a_res_dly[24])))
    ex1_a_frac_pre1_b_25_25 <= (~((sel_a_res0 & ex7_frac_res_ear[25]) | (sel_a_res1 & ex7_frac_a_res_dly[25])))
    ex1_a_frac_pre1_b_26_26 <= (~((sel_a_res0 & ex7_frac_res_ear[26]) | (sel_a_res1 & ex7_frac_a_res_dly[26])))
    ex1_a_frac_pre1_b_27_27 <= (~((sel_a_res0 & ex7_frac_res_ear[27]) | (sel_a_res1 & ex7_frac_a_res_dly[27])))
    ex1_a_frac_pre1_b_28_28 <= (~((sel_a_res0 & ex7_frac_res_ear[28]) | (sel_a_res1 & ex7_frac_a_res_dly[28])))
    ex1_a_frac_pre1_b_29_29 <= (~((sel_a_res0 & ex7_frac_res_ear[29]) | (sel_a_res1 & ex7_frac_a_res_dly[29])))
    ex1_a_frac_pre1_b_30_30 <= (~((sel_a_res0 & ex7_frac_res_ear[30]) | (sel_a_res1 & ex7_frac_a_res_dly[30])))
    ex1_a_frac_pre1_b_31_31 <= (~((sel_a_res0 & ex7_frac_res_ear[31]) | (sel_a_res1 & ex7_frac_a_res_dly[31])))
    ex1_a_frac_pre1_b_32_32 <= (~((sel_a_res0 & ex7_frac_res_ear[32]) | (sel_a_res1 & ex7_frac_a_res_dly[32])))
    ex1_a_frac_pre1_b_33_33 <= (~((sel_a_res0 & ex7_frac_res_ear[33]) | (sel_a_res1 & ex7_frac_a_res_dly[33])))
    ex1_a_frac_pre1_b_34_34 <= (~((sel_a_res0 & ex7_frac_res_ear[34]) | (sel_a_res1 & ex7_frac_a_res_dly[34])))
    ex1_a_frac_pre1_b_35_35 <= (~((sel_a_res0 & ex7_frac_res_ear[35]) | (sel_a_res1 & ex7_frac_a_res_dly[35])))
    ex1_a_frac_pre1_b_36_36 <= (~((sel_a_res0 & ex7_frac_res_ear[36]) | (sel_a_res1 & ex7_frac_a_res_dly[36])))
    ex1_a_frac_pre1_b_37_37 <= (~((sel_a_res0 & ex7_frac_res_ear[37]) | (sel_a_res1 & ex7_frac_a_res_dly[37])))
    ex1_a_frac_pre1_b_38_38 <= (~((sel_a_res0 & ex7_frac_res_ear[38]) | (sel_a_res1 & ex7_frac_a_res_dly[38])))
    ex1_a_frac_pre1_b_39_39 <= (~((sel_a_res0 & ex7_frac_res_ear[39]) | (sel_a_res1 & ex7_frac_a_res_dly[39])))
    ex1_a_frac_pre1_b_40_40 <= (~((sel_a_res0 & ex7_frac_res_ear[40]) | (sel_a_res1 & ex7_frac_a_res_dly[40])))
    ex1_a_frac_pre1_b_41_41 <= (~((sel_a_res0 & ex7_frac_res_ear[41]) | (sel_a_res1 & ex7_frac_a_res_dly[41])))
    ex1_a_frac_pre1_b_42_42 <= (~((sel_a_res0 & ex7_frac_res_ear[42]) | (sel_a_res1 & ex7_frac_a_res_dly[42])))
    ex1_a_frac_pre1_b_43_43 <= (~((sel_a_res0 & ex7_frac_res_ear[43]) | (sel_a_res1 & ex7_frac_a_res_dly[43])))
    ex1_a_frac_pre1_b_44_44 <= (~((sel_a_res0 & ex7_frac_res_ear[44]) | (sel_a_res1 & ex7_frac_a_res_dly[44])))
    ex1_a_frac_pre1_b_45_45 <= (~((sel_a_res0 & ex7_frac_res_ear[45]) | (sel_a_res1 & ex7_frac_a_res_dly[45])))
    ex1_a_frac_pre1_b_46_46 <= (~((sel_a_res0 & ex7_frac_res_ear[46]) | (sel_a_res1 & ex7_frac_a_res_dly[46])))
    ex1_a_frac_pre1_b_47_47 <= (~((sel_a_res0 & ex7_frac_res_ear[47]) | (sel_a_res1 & ex7_frac_a_res_dly[47])))
    ex1_a_frac_pre1_b_48_48 <= (~((sel_a_res0 & ex7_frac_res_ear[48]) | (sel_a_res1 & ex7_frac_a_res_dly[48])))
    ex1_a_frac_pre1_b_49_49 <= (~((sel_a_res0 & ex7_frac_res_ear[49]) | (sel_a_res1 & ex7_frac_a_res_dly[49])))
    ex1_a_frac_pre1_b_50_50 <= (~((sel_a_res0 & ex7_frac_res_ear[50]) | (sel_a_res1 & ex7_frac_a_res_dly[50])))
    ex1_a_frac_pre1_b_51_51 <= (~((sel_a_res0 & ex7_frac_res_ear[51]) | (sel_a_res1 & ex7_frac_a_res_dly[51])))
    ex1_a_frac_pre1_b_52_52 <= (~((sel_a_res0 & ex7_frac_res_ear[52]) | (sel_a_res1 & ex7_frac_a_res_dly[52])))
    ex1_a_frac_pre1_b <= cat(
      ex1_a_frac_pre1_b_52_52, ex1_a_frac_pre1_b_51_51, ex1_a_frac_pre1_b_50_50,
      ex1_a_frac_pre1_b_49_49, ex1_a_frac_pre1_b_48_48, ex1_a_frac_pre1_b_47_47,
      ex1_a_frac_pre1_b_46_46, ex1_a_frac_pre1_b_45_45, ex1_a_frac_pre1_b_44_44,
      ex1_a_frac_pre1_b_43_43, ex1_a_frac_pre1_b_42_42, ex1_a_frac_pre1_b_41_41,
      ex1_a_frac_pre1_b_40_40, ex1_a_frac_pre1_b_39_39, ex1_a_frac_pre1_b_38_38,
      ex1_a_frac_pre1_b_37_37, ex1_a_frac_pre1_b_36_36, ex1_a_frac_pre1_b_35_35,
      ex1_a_frac_pre1_b_34_34, ex1_a_frac_pre1_b_33_33, ex1_a_frac_pre1_b_32_32,
      ex1_a_frac_pre1_b_31_31, ex1_a_frac_pre1_b_30_30, ex1_a_frac_pre1_b_29_29,
      ex1_a_frac_pre1_b_28_28, ex1_a_frac_pre1_b_27_27, ex1_a_frac_pre1_b_26_26,
      ex1_a_frac_pre1_b_25_25, ex1_a_frac_pre1_b_24_24, ex1_a_frac_pre1_b_23_23,
      ex1_a_frac_pre1_b_22_22, ex1_a_frac_pre1_b_21_21, ex1_a_frac_pre1_b_20_20,
      ex1_a_frac_pre1_b_19_19, ex1_a_frac_pre1_b_18_18, ex1_a_frac_pre1_b_17_17,
      ex1_a_frac_pre1_b_16_16, ex1_a_frac_pre1_b_15_15, ex1_a_frac_pre1_b_14_14,
      ex1_a_frac_pre1_b_13_13, ex1_a_frac_pre1_b_12_12, ex1_a_frac_pre1_b_11_11,
      ex1_a_frac_pre1_b_10_10, ex1_a_frac_pre1_b_9_9, ex1_a_frac_pre1_b_8_8, ex1_a_frac_pre1_b_7_7,
      ex1_a_frac_pre1_b_6_6, ex1_a_frac_pre1_b_5_5, ex1_a_frac_pre1_b_4_4, ex1_a_frac_pre1_b_3_3,
      ex1_a_frac_pre1_b_2_2, ex1_a_frac_pre1_b_1_1, ex1_a_frac_pre1_b_0_0
    )
    ex1_c_frac_pre1_b_0_0 <= (~((sel_c_res0 & ex7_frac_res_ear[0]) | (sel_c_res1 & ex7_frac_c_res_dly[0])))
    ex1_c_frac_pre1_b_1_1 <= (~((sel_c_res0 & ex7_frac_res_ear[1]) | (sel_c_res1 & ex7_frac_c_res_dly[1])))
    ex1_c_frac_pre1_b_2_2 <= (~((sel_c_res0 & ex7_frac_res_ear[2]) | (sel_c_res1 & ex7_frac_c_res_dly[2])))
    ex1_c_frac_pre1_b_3_3 <= (~((sel_c_res0 & ex7_frac_res_ear[3]) | (sel_c_res1 & ex7_frac_c_res_dly[3])))
    ex1_c_frac_pre1_b_4_4 <= (~((sel_c_res0 & ex7_frac_res_ear[4]) | (sel_c_res1 & ex7_frac_c_res_dly[4])))
    ex1_c_frac_pre1_b_5_5 <= (~((sel_c_res0 & ex7_frac_res_ear[5]) | (sel_c_res1 & ex7_frac_c_res_dly[5])))
    ex1_c_frac_pre1_b_6_6 <= (~((sel_c_res0 & ex7_frac_res_ear[6]) | (sel_c_res1 & ex7_frac_c_res_dly[6])))
    ex1_c_frac_pre1_b_7_7 <= (~((sel_c_res0 & ex7_frac_res_ear[7]) | (sel_c_res1 & ex7_frac_c_res_dly[7])))
    ex1_c_frac_pre1_b_8_8 <= (~((sel_c_res0 & ex7_frac_res_ear[8]) | (sel_c_res1 & ex7_frac_c_res_dly[8])))
    ex1_c_frac_pre1_b_9_9 <= (~((sel_c_res0 & ex7_frac_res_ear[9]) | (sel_c_res1 & ex7_frac_c_res_dly[9])))
    ex1_c_frac_pre1_b_10_10 <= (~((sel_c_res0 & ex7_frac_res_ear[10]) | (sel_c_res1 & ex7_frac_c_res_dly[10])))
    ex1_c_frac_pre1_b_11_11 <= (~((sel_c_res0 & ex7_frac_res_ear[11]) | (sel_c_res1 & ex7_frac_c_res_dly[11])))
    ex1_c_frac_pre1_b_12_12 <= (~((sel_c_res0 & ex7_frac_res_ear[12]) | (sel_c_res1 & ex7_frac_c_res_dly[12])))
    ex1_c_frac_pre1_b_13_13 <= (~((sel_c_res0 & ex7_frac_res_ear[13]) | (sel_c_res1 & ex7_frac_c_res_dly[13])))
    ex1_c_frac_pre1_b_14_14 <= (~((sel_c_res0 & ex7_frac_res_ear[14]) | (sel_c_res1 & ex7_frac_c_res_dly[14])))
    ex1_c_frac_pre1_b_15_15 <= (~((sel_c_res0 & ex7_frac_res_ear[15]) | (sel_c_res1 & ex7_frac_c_res_dly[15])))
    ex1_c_frac_pre1_b_16_16 <= (~((sel_c_res0 & ex7_frac_res_ear[16]) | (sel_c_res1 & ex7_frac_c_res_dly[16])))
    ex1_c_frac_pre1_b_17_17 <= (~((sel_c_res0 & ex7_frac_res_ear[17]) | (sel_c_res1 & ex7_frac_c_res_dly[17])))
    ex1_c_frac_pre1_b_18_18 <= (~((sel_c_res0 & ex7_frac_res_ear[18]) | (sel_c_res1 & ex7_frac_c_res_dly[18])))
    ex1_c_frac_pre1_b_19_19 <= (~((sel_c_res0 & ex7_frac_res_ear[19]) | (sel_c_res1 & ex7_frac_c_res_dly[19])))
    ex1_c_frac_pre1_b_20_20 <= (~((sel_c_res0 & ex7_frac_res_ear[20]) | (sel_c_res1 & ex7_frac_c_res_dly[20])))
    ex1_c_frac_pre1_b_21_21 <= (~((sel_c_res0 & ex7_frac_res_ear[21]) | (sel_c_res1 & ex7_frac_c_res_dly[21])))
    ex1_c_frac_pre1_b_22_22 <= (~((sel_c_res0 & ex7_frac_res_ear[22]) | (sel_c_res1 & ex7_frac_c_res_dly[22])))
    ex1_c_frac_pre1_b_23_23 <= (~((sel_c_res0 & ex7_frac_res_ear[23]) | (sel_c_res1 & ex7_frac_c_res_dly[23])))
    ex1_c_frac_pre1_b_24_24 <= (~((sel_c_res0 & ex7_frac_res_ear[24]) | (sel_c_res1 & ex7_frac_c_res_dly[24])))
    ex1_c_frac_pre1_b_25_25 <= (~((sel_c_res0 & ex7_frac_res_ear[25]) | (sel_c_res1 & ex7_frac_c_res_dly[25])))
    ex1_c_frac_pre1_b_26_26 <= (~((sel_c_res0 & ex7_frac_res_ear[26]) | (sel_c_res1 & ex7_frac_c_res_dly[26])))
    ex1_c_frac_pre1_b_27_27 <= (~((sel_c_res0 & ex7_frac_res_ear[27]) | (sel_c_res1 & ex7_frac_c_res_dly[27])))
    ex1_c_frac_pre1_b_28_28 <= (~((sel_c_res0 & ex7_frac_res_ear[28]) | (sel_c_res1 & ex7_frac_c_res_dly[28])))
    ex1_c_frac_pre1_b_29_29 <= (~((sel_c_res0 & ex7_frac_res_ear[29]) | (sel_c_res1 & ex7_frac_c_res_dly[29])))
    ex1_c_frac_pre1_b_30_30 <= (~((sel_c_res0 & ex7_frac_res_ear[30]) | (sel_c_res1 & ex7_frac_c_res_dly[30])))
    ex1_c_frac_pre1_b_31_31 <= (~((sel_c_res0 & ex7_frac_res_ear[31]) | (sel_c_res1 & ex7_frac_c_res_dly[31])))
    ex1_c_frac_pre1_b_32_32 <= (~((sel_c_res0 & ex7_frac_res_ear[32]) | (sel_c_res1 & ex7_frac_c_res_dly[32])))
    ex1_c_frac_pre1_b_33_33 <= (~((sel_c_res0 & ex7_frac_res_ear[33]) | (sel_c_res1 & ex7_frac_c_res_dly[33])))
    ex1_c_frac_pre1_b_34_34 <= (~((sel_c_res0 & ex7_frac_res_ear[34]) | (sel_c_res1 & ex7_frac_c_res_dly[34])))
    ex1_c_frac_pre1_b_35_35 <= (~((sel_c_res0 & ex7_frac_res_ear[35]) | (sel_c_res1 & ex7_frac_c_res_dly[35])))
    ex1_c_frac_pre1_b_36_36 <= (~((sel_c_res0 & ex7_frac_res_ear[36]) | (sel_c_res1 & ex7_frac_c_res_dly[36])))
    ex1_c_frac_pre1_b_37_37 <= (~((sel_c_res0 & ex7_frac_res_ear[37]) | (sel_c_res1 & ex7_frac_c_res_dly[37])))
    ex1_c_frac_pre1_b_38_38 <= (~((sel_c_res0 & ex7_frac_res_ear[38]) | (sel_c_res1 & ex7_frac_c_res_dly[38])))
    ex1_c_frac_pre1_b_39_39 <= (~((sel_c_res0 & ex7_frac_res_ear[39]) | (sel_c_res1 & ex7_frac_c_res_dly[39])))
    ex1_c_frac_pre1_b_40_40 <= (~((sel_c_res0 & ex7_frac_res_ear[40]) | (sel_c_res1 & ex7_frac_c_res_dly[40])))
    ex1_c_frac_pre1_b_41_41 <= (~((sel_c_res0 & ex7_frac_res_ear[41]) | (sel_c_res1 & ex7_frac_c_res_dly[41])))
    ex1_c_frac_pre1_b_42_42 <= (~((sel_c_res0 & ex7_frac_res_ear[42]) | (sel_c_res1 & ex7_frac_c_res_dly[42])))
    ex1_c_frac_pre1_b_43_43 <= (~((sel_c_res0 & ex7_frac_res_ear[43]) | (sel_c_res1 & ex7_frac_c_res_dly[43])))
    ex1_c_frac_pre1_b_44_44 <= (~((sel_c_res0 & ex7_frac_res_ear[44]) | (sel_c_res1 & ex7_frac_c_res_dly[44])))
    ex1_c_frac_pre1_b_45_45 <= (~((sel_c_res0 & ex7_frac_res_ear[45]) | (sel_c_res1 & ex7_frac_c_res_dly[45])))
    ex1_c_frac_pre1_b_46_46 <= (~((sel_c_res0 & ex7_frac_res_ear[46]) | (sel_c_res1 & ex7_frac_c_res_dly[46])))
    ex1_c_frac_pre1_b_47_47 <= (~((sel_c_res0 & ex7_frac_res_ear[47]) | (sel_c_res1 & ex7_frac_c_res_dly[47])))
    ex1_c_frac_pre1_b_48_48 <= (~((sel_c_res0 & ex7_frac_res_ear[48]) | (sel_c_res1 & ex7_frac_c_res_dly[48])))
    ex1_c_frac_pre1_b_49_49 <= (~((sel_c_res0 & ex7_frac_res_ear[49]) | (sel_c_res1 & ex7_frac_c_res_dly[49])))
    ex1_c_frac_pre1_b_50_50 <= (~((sel_c_res0 & ex7_frac_res_ear[50]) | (sel_c_res1 & ex7_frac_c_res_dly[50])))
    ex1_c_frac_pre1_b_51_51 <= (~((sel_c_res0 & ex7_frac_res_ear[51]) | (sel_c_res1 & ex7_frac_c_res_dly[51])))
    ex1_c_frac_pre1_b_52_52 <= (~((sel_c_res0 & ex7_frac_res_ear[52]) | (sel_c_res1 & ex7_frac_c_res_dly[52])))
    ex1_c_frac_pre1_b <= cat(
      ex1_c_frac_pre1_b_52_52, ex1_c_frac_pre1_b_51_51, ex1_c_frac_pre1_b_50_50,
      ex1_c_frac_pre1_b_49_49, ex1_c_frac_pre1_b_48_48, ex1_c_frac_pre1_b_47_47,
      ex1_c_frac_pre1_b_46_46, ex1_c_frac_pre1_b_45_45, ex1_c_frac_pre1_b_44_44,
      ex1_c_frac_pre1_b_43_43, ex1_c_frac_pre1_b_42_42, ex1_c_frac_pre1_b_41_41,
      ex1_c_frac_pre1_b_40_40, ex1_c_frac_pre1_b_39_39, ex1_c_frac_pre1_b_38_38,
      ex1_c_frac_pre1_b_37_37, ex1_c_frac_pre1_b_36_36, ex1_c_frac_pre1_b_35_35,
      ex1_c_frac_pre1_b_34_34, ex1_c_frac_pre1_b_33_33, ex1_c_frac_pre1_b_32_32,
      ex1_c_frac_pre1_b_31_31, ex1_c_frac_pre1_b_30_30, ex1_c_frac_pre1_b_29_29,
      ex1_c_frac_pre1_b_28_28, ex1_c_frac_pre1_b_27_27, ex1_c_frac_pre1_b_26_26,
      ex1_c_frac_pre1_b_25_25, ex1_c_frac_pre1_b_24_24, ex1_c_frac_pre1_b_23_23,
      ex1_c_frac_pre1_b_22_22, ex1_c_frac_pre1_b_21_21, ex1_c_frac_pre1_b_20_20,
      ex1_c_frac_pre1_b_19_19, ex1_c_frac_pre1_b_18_18, ex1_c_frac_pre1_b_17_17,
      ex1_c_frac_pre1_b_16_16, ex1_c_frac_pre1_b_15_15, ex1_c_frac_pre1_b_14_14,
      ex1_c_frac_pre1_b_13_13, ex1_c_frac_pre1_b_12_12, ex1_c_frac_pre1_b_11_11,
      ex1_c_frac_pre1_b_10_10, ex1_c_frac_pre1_b_9_9, ex1_c_frac_pre1_b_8_8, ex1_c_frac_pre1_b_7_7,
      ex1_c_frac_pre1_b_6_6, ex1_c_frac_pre1_b_5_5, ex1_c_frac_pre1_b_4_4, ex1_c_frac_pre1_b_3_3,
      ex1_c_frac_pre1_b_2_2, ex1_c_frac_pre1_b_1_1, ex1_c_frac_pre1_b_0_0
    )
    ex1_b_frac_pre1_b_0_0 <= (~((sel_b_res0 & ex7_frac_res_ear[0]) | (sel_b_res1 & ex7_frac_b_res_dly[0])))
    ex1_b_frac_pre1_b_1_1 <= (~((sel_b_res0 & ex7_frac_res_ear[1]) | (sel_b_res1 & ex7_frac_b_res_dly[1])))
    ex1_b_frac_pre1_b_2_2 <= (~((sel_b_res0 & ex7_frac_res_ear[2]) | (sel_b_res1 & ex7_frac_b_res_dly[2])))
    ex1_b_frac_pre1_b_3_3 <= (~((sel_b_res0 & ex7_frac_res_ear[3]) | (sel_b_res1 & ex7_frac_b_res_dly[3])))
    ex1_b_frac_pre1_b_4_4 <= (~((sel_b_res0 & ex7_frac_res_ear[4]) | (sel_b_res1 & ex7_frac_b_res_dly[4])))
    ex1_b_frac_pre1_b_5_5 <= (~((sel_b_res0 & ex7_frac_res_ear[5]) | (sel_b_res1 & ex7_frac_b_res_dly[5])))
    ex1_b_frac_pre1_b_6_6 <= (~((sel_b_res0 & ex7_frac_res_ear[6]) | (sel_b_res1 & ex7_frac_b_res_dly[6])))
    ex1_b_frac_pre1_b_7_7 <= (~((sel_b_res0 & ex7_frac_res_ear[7]) | (sel_b_res1 & ex7_frac_b_res_dly[7])))
    ex1_b_frac_pre1_b_8_8 <= (~((sel_b_res0 & ex7_frac_res_ear[8]) | (sel_b_res1 & ex7_frac_b_res_dly[8])))
    ex1_b_frac_pre1_b_9_9 <= (~((sel_b_res0 & ex7_frac_res_ear[9]) | (sel_b_res1 & ex7_frac_b_res_dly[9])))
    ex1_b_frac_pre1_b_10_10 <= (~((sel_b_res0 & ex7_frac_res_ear[10]) | (sel_b_res1 & ex7_frac_b_res_dly[10])))
    ex1_b_frac_pre1_b_11_11 <= (~((sel_b_res0 & ex7_frac_res_ear[11]) | (sel_b_res1 & ex7_frac_b_res_dly[11])))
    ex1_b_frac_pre1_b_12_12 <= (~((sel_b_res0 & ex7_frac_res_ear[12]) | (sel_b_res1 & ex7_frac_b_res_dly[12])))
    ex1_b_frac_pre1_b_13_13 <= (~((sel_b_res0 & ex7_frac_res_ear[13]) | (sel_b_res1 & ex7_frac_b_res_dly[13])))
    ex1_b_frac_pre1_b_14_14 <= (~((sel_b_res0 & ex7_frac_res_ear[14]) | (sel_b_res1 & ex7_frac_b_res_dly[14])))
    ex1_b_frac_pre1_b_15_15 <= (~((sel_b_res0 & ex7_frac_res_ear[15]) | (sel_b_res1 & ex7_frac_b_res_dly[15])))
    ex1_b_frac_pre1_b_16_16 <= (~((sel_b_res0 & ex7_frac_res_ear[16]) | (sel_b_res1 & ex7_frac_b_res_dly[16])))
    ex1_b_frac_pre1_b_17_17 <= (~((sel_b_res0 & ex7_frac_res_ear[17]) | (sel_b_res1 & ex7_frac_b_res_dly[17])))
    ex1_b_frac_pre1_b_18_18 <= (~((sel_b_res0 & ex7_frac_res_ear[18]) | (sel_b_res1 & ex7_frac_b_res_dly[18])))
    ex1_b_frac_pre1_b_19_19 <= (~((sel_b_res0 & ex7_frac_res_ear[19]) | (sel_b_res1 & ex7_frac_b_res_dly[19])))
    ex1_b_frac_pre1_b_20_20 <= (~((sel_b_res0 & ex7_frac_res_ear[20]) | (sel_b_res1 & ex7_frac_b_res_dly[20])))
    ex1_b_frac_pre1_b_21_21 <= (~((sel_b_res0 & ex7_frac_res_ear[21]) | (sel_b_res1 & ex7_frac_b_res_dly[21])))
    ex1_b_frac_pre1_b_22_22 <= (~((sel_b_res0 & ex7_frac_res_ear[22]) | (sel_b_res1 & ex7_frac_b_res_dly[22])))
    ex1_b_frac_pre1_b_23_23 <= (~((sel_b_res0 & ex7_frac_res_ear[23]) | (sel_b_res1 & ex7_frac_b_res_dly[23])))
    ex1_b_frac_pre1_b_24_24 <= (~((sel_b_res0 & ex7_frac_res_ear[24]) | (sel_b_res1 & ex7_frac_b_res_dly[24])))
    ex1_b_frac_pre1_b_25_25 <= (~((sel_b_res0 & ex7_frac_res_ear[25]) | (sel_b_res1 & ex7_frac_b_res_dly[25])))
    ex1_b_frac_pre1_b_26_26 <= (~((sel_b_res0 & ex7_frac_res_ear[26]) | (sel_b_res1 & ex7_frac_b_res_dly[26])))
    ex1_b_frac_pre1_b_27_27 <= (~((sel_b_res0 & ex7_frac_res_ear[27]) | (sel_b_res1 & ex7_frac_b_res_dly[27])))
    ex1_b_frac_pre1_b_28_28 <= (~((sel_b_res0 & ex7_frac_res_ear[28]) | (sel_b_res1 & ex7_frac_b_res_dly[28])))
    ex1_b_frac_pre1_b_29_29 <= (~((sel_b_res0 & ex7_frac_res_ear[29]) | (sel_b_res1 & ex7_frac_b_res_dly[29])))
    ex1_b_frac_pre1_b_30_30 <= (~((sel_b_res0 & ex7_frac_res_ear[30]) | (sel_b_res1 & ex7_frac_b_res_dly[30])))
    ex1_b_frac_pre1_b_31_31 <= (~((sel_b_res0 & ex7_frac_res_ear[31]) | (sel_b_res1 & ex7_frac_b_res_dly[31])))
    ex1_b_frac_pre1_b_32_32 <= (~((sel_b_res0 & ex7_frac_res_ear[32]) | (sel_b_res1 & ex7_frac_b_res_dly[32])))
    ex1_b_frac_pre1_b_33_33 <= (~((sel_b_res0 & ex7_frac_res_ear[33]) | (sel_b_res1 & ex7_frac_b_res_dly[33])))
    ex1_b_frac_pre1_b_34_34 <= (~((sel_b_res0 & ex7_frac_res_ear[34]) | (sel_b_res1 & ex7_frac_b_res_dly[34])))
    ex1_b_frac_pre1_b_35_35 <= (~((sel_b_res0 & ex7_frac_res_ear[35]) | (sel_b_res1 & ex7_frac_b_res_dly[35])))
    ex1_b_frac_pre1_b_36_36 <= (~((sel_b_res0 & ex7_frac_res_ear[36]) | (sel_b_res1 & ex7_frac_b_res_dly[36])))
    ex1_b_frac_pre1_b_37_37 <= (~((sel_b_res0 & ex7_frac_res_ear[37]) | (sel_b_res1 & ex7_frac_b_res_dly[37])))
    ex1_b_frac_pre1_b_38_38 <= (~((sel_b_res0 & ex7_frac_res_ear[38]) | (sel_b_res1 & ex7_frac_b_res_dly[38])))
    ex1_b_frac_pre1_b_39_39 <= (~((sel_b_res0 & ex7_frac_res_ear[39]) | (sel_b_res1 & ex7_frac_b_res_dly[39])))
    ex1_b_frac_pre1_b_40_40 <= (~((sel_b_res0 & ex7_frac_res_ear[40]) | (sel_b_res1 & ex7_frac_b_res_dly[40])))
    ex1_b_frac_pre1_b_41_41 <= (~((sel_b_res0 & ex7_frac_res_ear[41]) | (sel_b_res1 & ex7_frac_b_res_dly[41])))
    ex1_b_frac_pre1_b_42_42 <= (~((sel_b_res0 & ex7_frac_res_ear[42]) | (sel_b_res1 & ex7_frac_b_res_dly[42])))
    ex1_b_frac_pre1_b_43_43 <= (~((sel_b_res0 & ex7_frac_res_ear[43]) | (sel_b_res1 & ex7_frac_b_res_dly[43])))
    ex1_b_frac_pre1_b_44_44 <= (~((sel_b_res0 & ex7_frac_res_ear[44]) | (sel_b_res1 & ex7_frac_b_res_dly[44])))
    ex1_b_frac_pre1_b_45_45 <= (~((sel_b_res0 & ex7_frac_res_ear[45]) | (sel_b_res1 & ex7_frac_b_res_dly[45])))
    ex1_b_frac_pre1_b_46_46 <= (~((sel_b_res0 & ex7_frac_res_ear[46]) | (sel_b_res1 & ex7_frac_b_res_dly[46])))
    ex1_b_frac_pre1_b_47_47 <= (~((sel_b_res0 & ex7_frac_res_ear[47]) | (sel_b_res1 & ex7_frac_b_res_dly[47])))
    ex1_b_frac_pre1_b_48_48 <= (~((sel_b_res0 & ex7_frac_res_ear[48]) | (sel_b_res1 & ex7_frac_b_res_dly[48])))
    ex1_b_frac_pre1_b_49_49 <= (~((sel_b_res0 & ex7_frac_res_ear[49]) | (sel_b_res1 & ex7_frac_b_res_dly[49])))
    ex1_b_frac_pre1_b_50_50 <= (~((sel_b_res0 & ex7_frac_res_ear[50]) | (sel_b_res1 & ex7_frac_b_res_dly[50])))
    ex1_b_frac_pre1_b_51_51 <= (~((sel_b_res0 & ex7_frac_res_ear[51]) | (sel_b_res1 & ex7_frac_b_res_dly[51])))
    ex1_b_frac_pre1_b_52_52 <= (~((sel_b_res0 & ex7_frac_res_ear[52]) | (sel_b_res1 & ex7_frac_b_res_dly[52])))
    ex1_b_frac_pre1_b <= cat(
      ex1_b_frac_pre1_b_52_52, ex1_b_frac_pre1_b_51_51, ex1_b_frac_pre1_b_50_50,
      ex1_b_frac_pre1_b_49_49, ex1_b_frac_pre1_b_48_48, ex1_b_frac_pre1_b_47_47,
      ex1_b_frac_pre1_b_46_46, ex1_b_frac_pre1_b_45_45, ex1_b_frac_pre1_b_44_44,
      ex1_b_frac_pre1_b_43_43, ex1_b_frac_pre1_b_42_42, ex1_b_frac_pre1_b_41_41,
      ex1_b_frac_pre1_b_40_40, ex1_b_frac_pre1_b_39_39, ex1_b_frac_pre1_b_38_38,
      ex1_b_frac_pre1_b_37_37, ex1_b_frac_pre1_b_36_36, ex1_b_frac_pre1_b_35_35,
      ex1_b_frac_pre1_b_34_34, ex1_b_frac_pre1_b_33_33, ex1_b_frac_pre1_b_32_32,
      ex1_b_frac_pre1_b_31_31, ex1_b_frac_pre1_b_30_30, ex1_b_frac_pre1_b_29_29,
      ex1_b_frac_pre1_b_28_28, ex1_b_frac_pre1_b_27_27, ex1_b_frac_pre1_b_26_26,
      ex1_b_frac_pre1_b_25_25, ex1_b_frac_pre1_b_24_24, ex1_b_frac_pre1_b_23_23,
      ex1_b_frac_pre1_b_22_22, ex1_b_frac_pre1_b_21_21, ex1_b_frac_pre1_b_20_20,
      ex1_b_frac_pre1_b_19_19, ex1_b_frac_pre1_b_18_18, ex1_b_frac_pre1_b_17_17,
      ex1_b_frac_pre1_b_16_16, ex1_b_frac_pre1_b_15_15, ex1_b_frac_pre1_b_14_14,
      ex1_b_frac_pre1_b_13_13, ex1_b_frac_pre1_b_12_12, ex1_b_frac_pre1_b_11_11,
      ex1_b_frac_pre1_b_10_10, ex1_b_frac_pre1_b_9_9, ex1_b_frac_pre1_b_8_8, ex1_b_frac_pre1_b_7_7,
      ex1_b_frac_pre1_b_6_6, ex1_b_frac_pre1_b_5_5, ex1_b_frac_pre1_b_4_4, ex1_b_frac_pre1_b_3_3,
      ex1_b_frac_pre1_b_2_2, ex1_b_frac_pre1_b_1_1, ex1_b_frac_pre1_b_0_0
    )
    ex1_s_frac_pre1_b_0_0 <= (~((sel_s_res0 & ex7_frac_res_ear[0]) | (sel_s_res1 & ex7_frac_s_res_dly[0])))
    ex1_s_frac_pre1_b_1_1 <= (~((sel_s_res0 & ex7_frac_res_ear[1]) | (sel_s_res1 & ex7_frac_s_res_dly[1])))
    ex1_s_frac_pre1_b_2_2 <= (~((sel_s_res0 & ex7_frac_res_ear[2]) | (sel_s_res1 & ex7_frac_s_res_dly[2])))
    ex1_s_frac_pre1_b_3_3 <= (~((sel_s_res0 & ex7_frac_res_ear[3]) | (sel_s_res1 & ex7_frac_s_res_dly[3])))
    ex1_s_frac_pre1_b_4_4 <= (~((sel_s_res0 & ex7_frac_res_ear[4]) | (sel_s_res1 & ex7_frac_s_res_dly[4])))
    ex1_s_frac_pre1_b_5_5 <= (~((sel_s_res0 & ex7_frac_res_ear[5]) | (sel_s_res1 & ex7_frac_s_res_dly[5])))
    ex1_s_frac_pre1_b_6_6 <= (~((sel_s_res0 & ex7_frac_res_ear[6]) | (sel_s_res1 & ex7_frac_s_res_dly[6])))
    ex1_s_frac_pre1_b_7_7 <= (~((sel_s_res0 & ex7_frac_res_ear[7]) | (sel_s_res1 & ex7_frac_s_res_dly[7])))
    ex1_s_frac_pre1_b_8_8 <= (~((sel_s_res0 & ex7_frac_res_ear[8]) | (sel_s_res1 & ex7_frac_s_res_dly[8])))
    ex1_s_frac_pre1_b_9_9 <= (~((sel_s_res0 & ex7_frac_res_ear[9]) | (sel_s_res1 & ex7_frac_s_res_dly[9])))
    ex1_s_frac_pre1_b_10_10 <= (~((sel_s_res0 & ex7_frac_res_ear[10]) | (sel_s_res1 & ex7_frac_s_res_dly[10])))
    ex1_s_frac_pre1_b_11_11 <= (~((sel_s_res0 & ex7_frac_res_ear[11]) | (sel_s_res1 & ex7_frac_s_res_dly[11])))
    ex1_s_frac_pre1_b_12_12 <= (~((sel_s_res0 & ex7_frac_res_ear[12]) | (sel_s_res1 & ex7_frac_s_res_dly[12])))
    ex1_s_frac_pre1_b_13_13 <= (~((sel_s_res0 & ex7_frac_res_ear[13]) | (sel_s_res1 & ex7_frac_s_res_dly[13])))
    ex1_s_frac_pre1_b_14_14 <= (~((sel_s_res0 & ex7_frac_res_ear[14]) | (sel_s_res1 & ex7_frac_s_res_dly[14])))
    ex1_s_frac_pre1_b_15_15 <= (~((sel_s_res0 & ex7_frac_res_ear[15]) | (sel_s_res1 & ex7_frac_s_res_dly[15])))
    ex1_s_frac_pre1_b_16_16 <= (~((sel_s_res0 & ex7_frac_res_ear[16]) | (sel_s_res1 & ex7_frac_s_res_dly[16])))
    ex1_s_frac_pre1_b_17_17 <= (~((sel_s_res0 & ex7_frac_res_ear[17]) | (sel_s_res1 & ex7_frac_s_res_dly[17])))
    ex1_s_frac_pre1_b_18_18 <= (~((sel_s_res0 & ex7_frac_res_ear[18]) | (sel_s_res1 & ex7_frac_s_res_dly[18])))
    ex1_s_frac_pre1_b_19_19 <= (~((sel_s_res0 & ex7_frac_res_ear[19]) | (sel_s_res1 & ex7_frac_s_res_dly[19])))
    ex1_s_frac_pre1_b_20_20 <= (~((sel_s_res0 & ex7_frac_res_ear[20]) | (sel_s_res1 & ex7_frac_s_res_dly[20])))
    ex1_s_frac_pre1_b_21_21 <= (~((sel_s_res0 & ex7_frac_res_ear[21]) | (sel_s_res1 & ex7_frac_s_res_dly[21])))
    ex1_s_frac_pre1_b_22_22 <= (~((sel_s_res0 & ex7_frac_res_ear[22]) | (sel_s_res1 & ex7_frac_s_res_dly[22])))
    ex1_s_frac_pre1_b_23_23 <= (~((sel_s_res0 & ex7_frac_res_ear[23]) | (sel_s_res1 & ex7_frac_s_res_dly[23])))
    ex1_s_frac_pre1_b_24_24 <= (~((sel_s_res0 & ex7_frac_res_ear[24]) | (sel_s_res1 & ex7_frac_s_res_dly[24])))
    ex1_s_frac_pre1_b_25_25 <= (~((sel_s_res0 & ex7_frac_res_ear[25]) | (sel_s_res1 & ex7_frac_s_res_dly[25])))
    ex1_s_frac_pre1_b_26_26 <= (~((sel_s_res0 & ex7_frac_res_ear[26]) | (sel_s_res1 & ex7_frac_s_res_dly[26])))
    ex1_s_frac_pre1_b_27_27 <= (~((sel_s_res0 & ex7_frac_res_ear[27]) | (sel_s_res1 & ex7_frac_s_res_dly[27])))
    ex1_s_frac_pre1_b_28_28 <= (~((sel_s_res0 & ex7_frac_res_ear[28]) | (sel_s_res1 & ex7_frac_s_res_dly[28])))
    ex1_s_frac_pre1_b_29_29 <= (~((sel_s_res0 & ex7_frac_res_ear[29]) | (sel_s_res1 & ex7_frac_s_res_dly[29])))
    ex1_s_frac_pre1_b_30_30 <= (~((sel_s_res0 & ex7_frac_res_ear[30]) | (sel_s_res1 & ex7_frac_s_res_dly[30])))
    ex1_s_frac_pre1_b_31_31 <= (~((sel_s_res0 & ex7_frac_res_ear[31]) | (sel_s_res1 & ex7_frac_s_res_dly[31])))
    ex1_s_frac_pre1_b_32_32 <= (~((sel_s_res0 & ex7_frac_res_ear[32]) | (sel_s_res1 & ex7_frac_s_res_dly[32])))
    ex1_s_frac_pre1_b_33_33 <= (~((sel_s_res0 & ex7_frac_res_ear[33]) | (sel_s_res1 & ex7_frac_s_res_dly[33])))
    ex1_s_frac_pre1_b_34_34 <= (~((sel_s_res0 & ex7_frac_res_ear[34]) | (sel_s_res1 & ex7_frac_s_res_dly[34])))
    ex1_s_frac_pre1_b_35_35 <= (~((sel_s_res0 & ex7_frac_res_ear[35]) | (sel_s_res1 & ex7_frac_s_res_dly[35])))
    ex1_s_frac_pre1_b_36_36 <= (~((sel_s_res0 & ex7_frac_res_ear[36]) | (sel_s_res1 & ex7_frac_s_res_dly[36])))
    ex1_s_frac_pre1_b_37_37 <= (~((sel_s_res0 & ex7_frac_res_ear[37]) | (sel_s_res1 & ex7_frac_s_res_dly[37])))
    ex1_s_frac_pre1_b_38_38 <= (~((sel_s_res0 & ex7_frac_res_ear[38]) | (sel_s_res1 & ex7_frac_s_res_dly[38])))
    ex1_s_frac_pre1_b_39_39 <= (~((sel_s_res0 & ex7_frac_res_ear[39]) | (sel_s_res1 & ex7_frac_s_res_dly[39])))
    ex1_s_frac_pre1_b_40_40 <= (~((sel_s_res0 & ex7_frac_res_ear[40]) | (sel_s_res1 & ex7_frac_s_res_dly[40])))
    ex1_s_frac_pre1_b_41_41 <= (~((sel_s_res0 & ex7_frac_res_ear[41]) | (sel_s_res1 & ex7_frac_s_res_dly[41])))
    ex1_s_frac_pre1_b_42_42 <= (~((sel_s_res0 & ex7_frac_res_ear[42]) | (sel_s_res1 & ex7_frac_s_res_dly[42])))
    ex1_s_frac_pre1_b_43_43 <= (~((sel_s_res0 & ex7_frac_res_ear[43]) | (sel_s_res1 & ex7_frac_s_res_dly[43])))
    ex1_s_frac_pre1_b_44_44 <= (~((sel_s_res0 & ex7_frac_res_ear[44]) | (sel_s_res1 & ex7_frac_s_res_dly[44])))
    ex1_s_frac_pre1_b_45_45 <= (~((sel_s_res0 & ex7_frac_res_ear[45]) | (sel_s_res1 & ex7_frac_s_res_dly[45])))
    ex1_s_frac_pre1_b_46_46 <= (~((sel_s_res0 & ex7_frac_res_ear[46]) | (sel_s_res1 & ex7_frac_s_res_dly[46])))
    ex1_s_frac_pre1_b_47_47 <= (~((sel_s_res0 & ex7_frac_res_ear[47]) | (sel_s_res1 & ex7_frac_s_res_dly[47])))
    ex1_s_frac_pre1_b_48_48 <= (~((sel_s_res0 & ex7_frac_res_ear[48]) | (sel_s_res1 & ex7_frac_s_res_dly[48])))
    ex1_s_frac_pre1_b_49_49 <= (~((sel_s_res0 & ex7_frac_res_ear[49]) | (sel_s_res1 & ex7_frac_s_res_dly[49])))
    ex1_s_frac_pre1_b_50_50 <= (~((sel_s_res0 & ex7_frac_res_ear[50]) | (sel_s_res1 & ex7_frac_s_res_dly[50])))
    ex1_s_frac_pre1_b_51_51 <= (~((sel_s_res0 & ex7_frac_res_ear[51]) | (sel_s_res1 & ex7_frac_s_res_dly[51])))
    ex1_s_frac_pre1_b_52_52 <= (~((sel_s_res0 & ex7_frac_res_ear[52]) | (sel_s_res1 & ex7_frac_s_res_dly[52])))
    ex1_s_frac_pre1_b <= cat(
      ex1_s_frac_pre1_b_52_52, ex1_s_frac_pre1_b_51_51, ex1_s_frac_pre1_b_50_50,
      ex1_s_frac_pre1_b_49_49, ex1_s_frac_pre1_b_48_48, ex1_s_frac_pre1_b_47_47,
      ex1_s_frac_pre1_b_46_46, ex1_s_frac_pre1_b_45_45, ex1_s_frac_pre1_b_44_44,
      ex1_s_frac_pre1_b_43_43, ex1_s_frac_pre1_b_42_42, ex1_s_frac_pre1_b_41_41,
      ex1_s_frac_pre1_b_40_40, ex1_s_frac_pre1_b_39_39, ex1_s_frac_pre1_b_38_38,
      ex1_s_frac_pre1_b_37_37, ex1_s_frac_pre1_b_36_36, ex1_s_frac_pre1_b_35_35,
      ex1_s_frac_pre1_b_34_34, ex1_s_frac_pre1_b_33_33, ex1_s_frac_pre1_b_32_32,
      ex1_s_frac_pre1_b_31_31, ex1_s_frac_pre1_b_30_30, ex1_s_frac_pre1_b_29_29,
      ex1_s_frac_pre1_b_28_28, ex1_s_frac_pre1_b_27_27, ex1_s_frac_pre1_b_26_26,
      ex1_s_frac_pre1_b_25_25, ex1_s_frac_pre1_b_24_24, ex1_s_frac_pre1_b_23_23,
      ex1_s_frac_pre1_b_22_22, ex1_s_frac_pre1_b_21_21, ex1_s_frac_pre1_b_20_20,
      ex1_s_frac_pre1_b_19_19, ex1_s_frac_pre1_b_18_18, ex1_s_frac_pre1_b_17_17,
      ex1_s_frac_pre1_b_16_16, ex1_s_frac_pre1_b_15_15, ex1_s_frac_pre1_b_14_14,
      ex1_s_frac_pre1_b_13_13, ex1_s_frac_pre1_b_12_12, ex1_s_frac_pre1_b_11_11,
      ex1_s_frac_pre1_b_10_10, ex1_s_frac_pre1_b_9_9, ex1_s_frac_pre1_b_8_8, ex1_s_frac_pre1_b_7_7,
      ex1_s_frac_pre1_b_6_6, ex1_s_frac_pre1_b_5_5, ex1_s_frac_pre1_b_4_4, ex1_s_frac_pre1_b_3_3,
      ex1_s_frac_pre1_b_2_2, ex1_s_frac_pre1_b_1_1, ex1_s_frac_pre1_b_0_0
    )
    _ex1_a_frac_pre2_b_0_0_116 = (((sel_a_load0 & ex6_frac_lod_ear[0]) | (sel_a_reload0 & ex6_frac_relod_ear[0])) | (sel_a_load1 & ex7_frac_a_lod_dly[0]))
    ex1_a_frac_pre2_b_0_0 <= (~_ex1_a_frac_pre2_b_0_0_116)
    _ex1_a_frac_pre2_b_1_1_117 = (((sel_a_load0 & ex6_frac_lod_ear[1]) | (sel_a_reload0 & ex6_frac_relod_ear[1])) | (sel_a_load1 & ex7_frac_a_lod_dly[1]))
    ex1_a_frac_pre2_b_1_1 <= (~_ex1_a_frac_pre2_b_1_1_117)
    _ex1_a_frac_pre2_b_2_2_118 = (((sel_a_load0 & ex6_frac_lod_ear[2]) | (sel_a_reload0 & ex6_frac_relod_ear[2])) | (sel_a_load1 & ex7_frac_a_lod_dly[2]))
    ex1_a_frac_pre2_b_2_2 <= (~_ex1_a_frac_pre2_b_2_2_118)
    _ex1_a_frac_pre2_b_3_3_119 = (((sel_a_load0 & ex6_frac_lod_ear[3]) | (sel_a_reload0 & ex6_frac_relod_ear[3])) | (sel_a_load1 & ex7_frac_a_lod_dly[3]))
    ex1_a_frac_pre2_b_3_3 <= (~_ex1_a_frac_pre2_b_3_3_119)
    _ex1_a_frac_pre2_b_4_4_120 = (((sel_a_load0 & ex6_frac_lod_ear[4]) | (sel_a_reload0 & ex6_frac_relod_ear[4])) | (sel_a_load1 & ex7_frac_a_lod_dly[4]))
    ex1_a_frac_pre2_b_4_4 <= (~_ex1_a_frac_pre2_b_4_4_120)
    _ex1_a_frac_pre2_b_5_5_121 = (((sel_a_load0 & ex6_frac_lod_ear[5]) | (sel_a_reload0 & ex6_frac_relod_ear[5])) | (sel_a_load1 & ex7_frac_a_lod_dly[5]))
    ex1_a_frac_pre2_b_5_5 <= (~_ex1_a_frac_pre2_b_5_5_121)
    _ex1_a_frac_pre2_b_6_6_122 = (((sel_a_load0 & ex6_frac_lod_ear[6]) | (sel_a_reload0 & ex6_frac_relod_ear[6])) | (sel_a_load1 & ex7_frac_a_lod_dly[6]))
    ex1_a_frac_pre2_b_6_6 <= (~_ex1_a_frac_pre2_b_6_6_122)
    _ex1_a_frac_pre2_b_7_7_123 = (((sel_a_load0 & ex6_frac_lod_ear[7]) | (sel_a_reload0 & ex6_frac_relod_ear[7])) | (sel_a_load1 & ex7_frac_a_lod_dly[7]))
    ex1_a_frac_pre2_b_7_7 <= (~_ex1_a_frac_pre2_b_7_7_123)
    _ex1_a_frac_pre2_b_8_8_124 = (((sel_a_load0 & ex6_frac_lod_ear[8]) | (sel_a_reload0 & ex6_frac_relod_ear[8])) | (sel_a_load1 & ex7_frac_a_lod_dly[8]))
    ex1_a_frac_pre2_b_8_8 <= (~_ex1_a_frac_pre2_b_8_8_124)
    _ex1_a_frac_pre2_b_9_9_125 = (((sel_a_load0 & ex6_frac_lod_ear[9]) | (sel_a_reload0 & ex6_frac_relod_ear[9])) | (sel_a_load1 & ex7_frac_a_lod_dly[9]))
    ex1_a_frac_pre2_b_9_9 <= (~_ex1_a_frac_pre2_b_9_9_125)
    _ex1_a_frac_pre2_b_10_10_126 = (((sel_a_load0 & ex6_frac_lod_ear[10]) | (sel_a_reload0 & ex6_frac_relod_ear[10])) | (sel_a_load1 & ex7_frac_a_lod_dly[10]))
    ex1_a_frac_pre2_b_10_10 <= (~_ex1_a_frac_pre2_b_10_10_126)
    _ex1_a_frac_pre2_b_11_11_127 = (((sel_a_load0 & ex6_frac_lod_ear[11]) | (sel_a_reload0 & ex6_frac_relod_ear[11])) | (sel_a_load1 & ex7_frac_a_lod_dly[11]))
    ex1_a_frac_pre2_b_11_11 <= (~_ex1_a_frac_pre2_b_11_11_127)
    _ex1_a_frac_pre2_b_12_12_128 = (((sel_a_load0 & ex6_frac_lod_ear[12]) | (sel_a_reload0 & ex6_frac_relod_ear[12])) | (sel_a_load1 & ex7_frac_a_lod_dly[12]))
    ex1_a_frac_pre2_b_12_12 <= (~_ex1_a_frac_pre2_b_12_12_128)
    _ex1_a_frac_pre2_b_13_13_129 = (((sel_a_load0 & ex6_frac_lod_ear[13]) | (sel_a_reload0 & ex6_frac_relod_ear[13])) | (sel_a_load1 & ex7_frac_a_lod_dly[13]))
    ex1_a_frac_pre2_b_13_13 <= (~_ex1_a_frac_pre2_b_13_13_129)
    _ex1_a_frac_pre2_b_14_14_130 = (((sel_a_load0 & ex6_frac_lod_ear[14]) | (sel_a_reload0 & ex6_frac_relod_ear[14])) | (sel_a_load1 & ex7_frac_a_lod_dly[14]))
    ex1_a_frac_pre2_b_14_14 <= (~_ex1_a_frac_pre2_b_14_14_130)
    _ex1_a_frac_pre2_b_15_15_131 = (((sel_a_load0 & ex6_frac_lod_ear[15]) | (sel_a_reload0 & ex6_frac_relod_ear[15])) | (sel_a_load1 & ex7_frac_a_lod_dly[15]))
    ex1_a_frac_pre2_b_15_15 <= (~_ex1_a_frac_pre2_b_15_15_131)
    _ex1_a_frac_pre2_b_16_16_132 = (((sel_a_load0 & ex6_frac_lod_ear[16]) | (sel_a_reload0 & ex6_frac_relod_ear[16])) | (sel_a_load1 & ex7_frac_a_lod_dly[16]))
    ex1_a_frac_pre2_b_16_16 <= (~_ex1_a_frac_pre2_b_16_16_132)
    _ex1_a_frac_pre2_b_17_17_133 = (((sel_a_load0 & ex6_frac_lod_ear[17]) | (sel_a_reload0 & ex6_frac_relod_ear[17])) | (sel_a_load1 & ex7_frac_a_lod_dly[17]))
    ex1_a_frac_pre2_b_17_17 <= (~_ex1_a_frac_pre2_b_17_17_133)
    _ex1_a_frac_pre2_b_18_18_134 = (((sel_a_load0 & ex6_frac_lod_ear[18]) | (sel_a_reload0 & ex6_frac_relod_ear[18])) | (sel_a_load1 & ex7_frac_a_lod_dly[18]))
    ex1_a_frac_pre2_b_18_18 <= (~_ex1_a_frac_pre2_b_18_18_134)
    _ex1_a_frac_pre2_b_19_19_135 = (((sel_a_load0 & ex6_frac_lod_ear[19]) | (sel_a_reload0 & ex6_frac_relod_ear[19])) | (sel_a_load1 & ex7_frac_a_lod_dly[19]))
    ex1_a_frac_pre2_b_19_19 <= (~_ex1_a_frac_pre2_b_19_19_135)
    _ex1_a_frac_pre2_b_20_20_136 = (((sel_a_load0 & ex6_frac_lod_ear[20]) | (sel_a_reload0 & ex6_frac_relod_ear[20])) | (sel_a_load1 & ex7_frac_a_lod_dly[20]))
    ex1_a_frac_pre2_b_20_20 <= (~_ex1_a_frac_pre2_b_20_20_136)
    _ex1_a_frac_pre2_b_21_21_137 = (((sel_a_load0 & ex6_frac_lod_ear[21]) | (sel_a_reload0 & ex6_frac_relod_ear[21])) | (sel_a_load1 & ex7_frac_a_lod_dly[21]))
    ex1_a_frac_pre2_b_21_21 <= (~_ex1_a_frac_pre2_b_21_21_137)
    _ex1_a_frac_pre2_b_22_22_138 = (((sel_a_load0 & ex6_frac_lod_ear[22]) | (sel_a_reload0 & ex6_frac_relod_ear[22])) | (sel_a_load1 & ex7_frac_a_lod_dly[22]))
    ex1_a_frac_pre2_b_22_22 <= (~_ex1_a_frac_pre2_b_22_22_138)
    _ex1_a_frac_pre2_b_23_23_139 = (((sel_a_load0 & ex6_frac_lod_ear[23]) | (sel_a_reload0 & ex6_frac_relod_ear[23])) | (sel_a_load1 & ex7_frac_a_lod_dly[23]))
    ex1_a_frac_pre2_b_23_23 <= (~_ex1_a_frac_pre2_b_23_23_139)
    _ex1_a_frac_pre2_b_24_24_140 = (((sel_a_load0 & ex6_frac_lod_ear[24]) | (sel_a_reload0 & ex6_frac_relod_ear[24])) | (sel_a_load1 & ex7_frac_a_lod_dly[24]))
    ex1_a_frac_pre2_b_24_24 <= (~_ex1_a_frac_pre2_b_24_24_140)
    _ex1_a_frac_pre2_b_25_25_141 = (((sel_a_load0 & ex6_frac_lod_ear[25]) | (sel_a_reload0 & ex6_frac_relod_ear[25])) | (sel_a_load1 & ex7_frac_a_lod_dly[25]))
    ex1_a_frac_pre2_b_25_25 <= (~_ex1_a_frac_pre2_b_25_25_141)
    _ex1_a_frac_pre2_b_26_26_142 = (((sel_a_load0 & ex6_frac_lod_ear[26]) | (sel_a_reload0 & ex6_frac_relod_ear[26])) | (sel_a_load1 & ex7_frac_a_lod_dly[26]))
    ex1_a_frac_pre2_b_26_26 <= (~_ex1_a_frac_pre2_b_26_26_142)
    _ex1_a_frac_pre2_b_27_27_143 = (((sel_a_load0 & ex6_frac_lod_ear[27]) | (sel_a_reload0 & ex6_frac_relod_ear[27])) | (sel_a_load1 & ex7_frac_a_lod_dly[27]))
    ex1_a_frac_pre2_b_27_27 <= (~_ex1_a_frac_pre2_b_27_27_143)
    _ex1_a_frac_pre2_b_28_28_144 = (((sel_a_load0 & ex6_frac_lod_ear[28]) | (sel_a_reload0 & ex6_frac_relod_ear[28])) | (sel_a_load1 & ex7_frac_a_lod_dly[28]))
    ex1_a_frac_pre2_b_28_28 <= (~_ex1_a_frac_pre2_b_28_28_144)
    _ex1_a_frac_pre2_b_29_29_145 = (((sel_a_load0 & ex6_frac_lod_ear[29]) | (sel_a_reload0 & ex6_frac_relod_ear[29])) | (sel_a_load1 & ex7_frac_a_lod_dly[29]))
    ex1_a_frac_pre2_b_29_29 <= (~_ex1_a_frac_pre2_b_29_29_145)
    _ex1_a_frac_pre2_b_30_30_146 = (((sel_a_load0 & ex6_frac_lod_ear[30]) | (sel_a_reload0 & ex6_frac_relod_ear[30])) | (sel_a_load1 & ex7_frac_a_lod_dly[30]))
    ex1_a_frac_pre2_b_30_30 <= (~_ex1_a_frac_pre2_b_30_30_146)
    _ex1_a_frac_pre2_b_31_31_147 = (((sel_a_load0 & ex6_frac_lod_ear[31]) | (sel_a_reload0 & ex6_frac_relod_ear[31])) | (sel_a_load1 & ex7_frac_a_lod_dly[31]))
    ex1_a_frac_pre2_b_31_31 <= (~_ex1_a_frac_pre2_b_31_31_147)
    _ex1_a_frac_pre2_b_32_32_148 = (((sel_a_load0 & ex6_frac_lod_ear[32]) | (sel_a_reload0 & ex6_frac_relod_ear[32])) | (sel_a_load1 & ex7_frac_a_lod_dly[32]))
    ex1_a_frac_pre2_b_32_32 <= (~_ex1_a_frac_pre2_b_32_32_148)
    _ex1_a_frac_pre2_b_33_33_149 = (((sel_a_load0 & ex6_frac_lod_ear[33]) | (sel_a_reload0 & ex6_frac_relod_ear[33])) | (sel_a_load1 & ex7_frac_a_lod_dly[33]))
    ex1_a_frac_pre2_b_33_33 <= (~_ex1_a_frac_pre2_b_33_33_149)
    _ex1_a_frac_pre2_b_34_34_150 = (((sel_a_load0 & ex6_frac_lod_ear[34]) | (sel_a_reload0 & ex6_frac_relod_ear[34])) | (sel_a_load1 & ex7_frac_a_lod_dly[34]))
    ex1_a_frac_pre2_b_34_34 <= (~_ex1_a_frac_pre2_b_34_34_150)
    _ex1_a_frac_pre2_b_35_35_151 = (((sel_a_load0 & ex6_frac_lod_ear[35]) | (sel_a_reload0 & ex6_frac_relod_ear[35])) | (sel_a_load1 & ex7_frac_a_lod_dly[35]))
    ex1_a_frac_pre2_b_35_35 <= (~_ex1_a_frac_pre2_b_35_35_151)
    _ex1_a_frac_pre2_b_36_36_152 = (((sel_a_load0 & ex6_frac_lod_ear[36]) | (sel_a_reload0 & ex6_frac_relod_ear[36])) | (sel_a_load1 & ex7_frac_a_lod_dly[36]))
    ex1_a_frac_pre2_b_36_36 <= (~_ex1_a_frac_pre2_b_36_36_152)
    _ex1_a_frac_pre2_b_37_37_153 = (((sel_a_load0 & ex6_frac_lod_ear[37]) | (sel_a_reload0 & ex6_frac_relod_ear[37])) | (sel_a_load1 & ex7_frac_a_lod_dly[37]))
    ex1_a_frac_pre2_b_37_37 <= (~_ex1_a_frac_pre2_b_37_37_153)
    _ex1_a_frac_pre2_b_38_38_154 = (((sel_a_load0 & ex6_frac_lod_ear[38]) | (sel_a_reload0 & ex6_frac_relod_ear[38])) | (sel_a_load1 & ex7_frac_a_lod_dly[38]))
    ex1_a_frac_pre2_b_38_38 <= (~_ex1_a_frac_pre2_b_38_38_154)
    _ex1_a_frac_pre2_b_39_39_155 = (((sel_a_load0 & ex6_frac_lod_ear[39]) | (sel_a_reload0 & ex6_frac_relod_ear[39])) | (sel_a_load1 & ex7_frac_a_lod_dly[39]))
    ex1_a_frac_pre2_b_39_39 <= (~_ex1_a_frac_pre2_b_39_39_155)
    _ex1_a_frac_pre2_b_40_40_156 = (((sel_a_load0 & ex6_frac_lod_ear[40]) | (sel_a_reload0 & ex6_frac_relod_ear[40])) | (sel_a_load1 & ex7_frac_a_lod_dly[40]))
    ex1_a_frac_pre2_b_40_40 <= (~_ex1_a_frac_pre2_b_40_40_156)
    _ex1_a_frac_pre2_b_41_41_157 = (((sel_a_load0 & ex6_frac_lod_ear[41]) | (sel_a_reload0 & ex6_frac_relod_ear[41])) | (sel_a_load1 & ex7_frac_a_lod_dly[41]))
    ex1_a_frac_pre2_b_41_41 <= (~_ex1_a_frac_pre2_b_41_41_157)
    _ex1_a_frac_pre2_b_42_42_158 = (((sel_a_load0 & ex6_frac_lod_ear[42]) | (sel_a_reload0 & ex6_frac_relod_ear[42])) | (sel_a_load1 & ex7_frac_a_lod_dly[42]))
    ex1_a_frac_pre2_b_42_42 <= (~_ex1_a_frac_pre2_b_42_42_158)
    _ex1_a_frac_pre2_b_43_43_159 = (((sel_a_load0 & ex6_frac_lod_ear[43]) | (sel_a_reload0 & ex6_frac_relod_ear[43])) | (sel_a_load1 & ex7_frac_a_lod_dly[43]))
    ex1_a_frac_pre2_b_43_43 <= (~_ex1_a_frac_pre2_b_43_43_159)
    _ex1_a_frac_pre2_b_44_44_160 = (((sel_a_load0 & ex6_frac_lod_ear[44]) | (sel_a_reload0 & ex6_frac_relod_ear[44])) | (sel_a_load1 & ex7_frac_a_lod_dly[44]))
    ex1_a_frac_pre2_b_44_44 <= (~_ex1_a_frac_pre2_b_44_44_160)
    _ex1_a_frac_pre2_b_45_45_161 = (((sel_a_load0 & ex6_frac_lod_ear[45]) | (sel_a_reload0 & ex6_frac_relod_ear[45])) | (sel_a_load1 & ex7_frac_a_lod_dly[45]))
    ex1_a_frac_pre2_b_45_45 <= (~_ex1_a_frac_pre2_b_45_45_161)
    _ex1_a_frac_pre2_b_46_46_162 = (((sel_a_load0 & ex6_frac_lod_ear[46]) | (sel_a_reload0 & ex6_frac_relod_ear[46])) | (sel_a_load1 & ex7_frac_a_lod_dly[46]))
    ex1_a_frac_pre2_b_46_46 <= (~_ex1_a_frac_pre2_b_46_46_162)
    _ex1_a_frac_pre2_b_47_47_163 = (((sel_a_load0 & ex6_frac_lod_ear[47]) | (sel_a_reload0 & ex6_frac_relod_ear[47])) | (sel_a_load1 & ex7_frac_a_lod_dly[47]))
    ex1_a_frac_pre2_b_47_47 <= (~_ex1_a_frac_pre2_b_47_47_163)
    _ex1_a_frac_pre2_b_48_48_164 = (((sel_a_load0 & ex6_frac_lod_ear[48]) | (sel_a_reload0 & ex6_frac_relod_ear[48])) | (sel_a_load1 & ex7_frac_a_lod_dly[48]))
    ex1_a_frac_pre2_b_48_48 <= (~_ex1_a_frac_pre2_b_48_48_164)
    _ex1_a_frac_pre2_b_49_49_165 = (((sel_a_load0 & ex6_frac_lod_ear[49]) | (sel_a_reload0 & ex6_frac_relod_ear[49])) | (sel_a_load1 & ex7_frac_a_lod_dly[49]))
    ex1_a_frac_pre2_b_49_49 <= (~_ex1_a_frac_pre2_b_49_49_165)
    _ex1_a_frac_pre2_b_50_50_166 = (((sel_a_load0 & ex6_frac_lod_ear[50]) | (sel_a_reload0 & ex6_frac_relod_ear[50])) | (sel_a_load1 & ex7_frac_a_lod_dly[50]))
    ex1_a_frac_pre2_b_50_50 <= (~_ex1_a_frac_pre2_b_50_50_166)
    _ex1_a_frac_pre2_b_51_51_167 = (((sel_a_load0 & ex6_frac_lod_ear[51]) | (sel_a_reload0 & ex6_frac_relod_ear[51])) | (sel_a_load1 & ex7_frac_a_lod_dly[51]))
    ex1_a_frac_pre2_b_51_51 <= (~_ex1_a_frac_pre2_b_51_51_167)
    _ex1_a_frac_pre2_b_52_52_168 = (((sel_a_load0 & ex6_frac_lod_ear[52]) | (sel_a_reload0 & ex6_frac_relod_ear[52])) | (sel_a_load1 & ex7_frac_a_lod_dly[52]))
    ex1_a_frac_pre2_b_52_52 <= (~_ex1_a_frac_pre2_b_52_52_168)
    ex1_a_frac_pre2_b <= cat(
      ex1_a_frac_pre2_b_52_52, ex1_a_frac_pre2_b_51_51, ex1_a_frac_pre2_b_50_50,
      ex1_a_frac_pre2_b_49_49, ex1_a_frac_pre2_b_48_48, ex1_a_frac_pre2_b_47_47,
      ex1_a_frac_pre2_b_46_46, ex1_a_frac_pre2_b_45_45, ex1_a_frac_pre2_b_44_44,
      ex1_a_frac_pre2_b_43_43, ex1_a_frac_pre2_b_42_42, ex1_a_frac_pre2_b_41_41,
      ex1_a_frac_pre2_b_40_40, ex1_a_frac_pre2_b_39_39, ex1_a_frac_pre2_b_38_38,
      ex1_a_frac_pre2_b_37_37, ex1_a_frac_pre2_b_36_36, ex1_a_frac_pre2_b_35_35,
      ex1_a_frac_pre2_b_34_34, ex1_a_frac_pre2_b_33_33, ex1_a_frac_pre2_b_32_32,
      ex1_a_frac_pre2_b_31_31, ex1_a_frac_pre2_b_30_30, ex1_a_frac_pre2_b_29_29,
      ex1_a_frac_pre2_b_28_28, ex1_a_frac_pre2_b_27_27, ex1_a_frac_pre2_b_26_26,
      ex1_a_frac_pre2_b_25_25, ex1_a_frac_pre2_b_24_24, ex1_a_frac_pre2_b_23_23,
      ex1_a_frac_pre2_b_22_22, ex1_a_frac_pre2_b_21_21, ex1_a_frac_pre2_b_20_20,
      ex1_a_frac_pre2_b_19_19, ex1_a_frac_pre2_b_18_18, ex1_a_frac_pre2_b_17_17,
      ex1_a_frac_pre2_b_16_16, ex1_a_frac_pre2_b_15_15, ex1_a_frac_pre2_b_14_14,
      ex1_a_frac_pre2_b_13_13, ex1_a_frac_pre2_b_12_12, ex1_a_frac_pre2_b_11_11,
      ex1_a_frac_pre2_b_10_10, ex1_a_frac_pre2_b_9_9, ex1_a_frac_pre2_b_8_8, ex1_a_frac_pre2_b_7_7,
      ex1_a_frac_pre2_b_6_6, ex1_a_frac_pre2_b_5_5, ex1_a_frac_pre2_b_4_4, ex1_a_frac_pre2_b_3_3,
      ex1_a_frac_pre2_b_2_2, ex1_a_frac_pre2_b_1_1, ex1_a_frac_pre2_b_0_0
    )
    _ex1_c_frac_pre2_b_0_0_169 = (((sel_c_load0 & ex6_frac_lod_ear[0]) | (sel_c_reload0 & ex6_frac_relod_ear[0])) | (sel_c_load1 & ex7_frac_c_lod_dly[0]))
    ex1_c_frac_pre2_b_0_0 <= (~_ex1_c_frac_pre2_b_0_0_169)
    _ex1_c_frac_pre2_b_1_1_170 = (((sel_c_load0 & ex6_frac_lod_ear[1]) | (sel_c_reload0 & ex6_frac_relod_ear[1])) | (sel_c_load1 & ex7_frac_c_lod_dly[1]))
    ex1_c_frac_pre2_b_1_1 <= (~_ex1_c_frac_pre2_b_1_1_170)
    _ex1_c_frac_pre2_b_2_2_171 = (((sel_c_load0 & ex6_frac_lod_ear[2]) | (sel_c_reload0 & ex6_frac_relod_ear[2])) | (sel_c_load1 & ex7_frac_c_lod_dly[2]))
    ex1_c_frac_pre2_b_2_2 <= (~_ex1_c_frac_pre2_b_2_2_171)
    _ex1_c_frac_pre2_b_3_3_172 = (((sel_c_load0 & ex6_frac_lod_ear[3]) | (sel_c_reload0 & ex6_frac_relod_ear[3])) | (sel_c_load1 & ex7_frac_c_lod_dly[3]))
    ex1_c_frac_pre2_b_3_3 <= (~_ex1_c_frac_pre2_b_3_3_172)
    _ex1_c_frac_pre2_b_4_4_173 = (((sel_c_load0 & ex6_frac_lod_ear[4]) | (sel_c_reload0 & ex6_frac_relod_ear[4])) | (sel_c_load1 & ex7_frac_c_lod_dly[4]))
    ex1_c_frac_pre2_b_4_4 <= (~_ex1_c_frac_pre2_b_4_4_173)
    _ex1_c_frac_pre2_b_5_5_174 = (((sel_c_load0 & ex6_frac_lod_ear[5]) | (sel_c_reload0 & ex6_frac_relod_ear[5])) | (sel_c_load1 & ex7_frac_c_lod_dly[5]))
    ex1_c_frac_pre2_b_5_5 <= (~_ex1_c_frac_pre2_b_5_5_174)
    _ex1_c_frac_pre2_b_6_6_175 = (((sel_c_load0 & ex6_frac_lod_ear[6]) | (sel_c_reload0 & ex6_frac_relod_ear[6])) | (sel_c_load1 & ex7_frac_c_lod_dly[6]))
    ex1_c_frac_pre2_b_6_6 <= (~_ex1_c_frac_pre2_b_6_6_175)
    _ex1_c_frac_pre2_b_7_7_176 = (((sel_c_load0 & ex6_frac_lod_ear[7]) | (sel_c_reload0 & ex6_frac_relod_ear[7])) | (sel_c_load1 & ex7_frac_c_lod_dly[7]))
    ex1_c_frac_pre2_b_7_7 <= (~_ex1_c_frac_pre2_b_7_7_176)
    _ex1_c_frac_pre2_b_8_8_177 = (((sel_c_load0 & ex6_frac_lod_ear[8]) | (sel_c_reload0 & ex6_frac_relod_ear[8])) | (sel_c_load1 & ex7_frac_c_lod_dly[8]))
    ex1_c_frac_pre2_b_8_8 <= (~_ex1_c_frac_pre2_b_8_8_177)
    _ex1_c_frac_pre2_b_9_9_178 = (((sel_c_load0 & ex6_frac_lod_ear[9]) | (sel_c_reload0 & ex6_frac_relod_ear[9])) | (sel_c_load1 & ex7_frac_c_lod_dly[9]))
    ex1_c_frac_pre2_b_9_9 <= (~_ex1_c_frac_pre2_b_9_9_178)
    _ex1_c_frac_pre2_b_10_10_179 = (((sel_c_load0 & ex6_frac_lod_ear[10]) | (sel_c_reload0 & ex6_frac_relod_ear[10])) | (sel_c_load1 & ex7_frac_c_lod_dly[10]))
    ex1_c_frac_pre2_b_10_10 <= (~_ex1_c_frac_pre2_b_10_10_179)
    _ex1_c_frac_pre2_b_11_11_180 = (((sel_c_load0 & ex6_frac_lod_ear[11]) | (sel_c_reload0 & ex6_frac_relod_ear[11])) | (sel_c_load1 & ex7_frac_c_lod_dly[11]))
    ex1_c_frac_pre2_b_11_11 <= (~_ex1_c_frac_pre2_b_11_11_180)
    _ex1_c_frac_pre2_b_12_12_181 = (((sel_c_load0 & ex6_frac_lod_ear[12]) | (sel_c_reload0 & ex6_frac_relod_ear[12])) | (sel_c_load1 & ex7_frac_c_lod_dly[12]))
    ex1_c_frac_pre2_b_12_12 <= (~_ex1_c_frac_pre2_b_12_12_181)
    _ex1_c_frac_pre2_b_13_13_182 = (((sel_c_load0 & ex6_frac_lod_ear[13]) | (sel_c_reload0 & ex6_frac_relod_ear[13])) | (sel_c_load1 & ex7_frac_c_lod_dly[13]))
    ex1_c_frac_pre2_b_13_13 <= (~_ex1_c_frac_pre2_b_13_13_182)
    _ex1_c_frac_pre2_b_14_14_183 = (((sel_c_load0 & ex6_frac_lod_ear[14]) | (sel_c_reload0 & ex6_frac_relod_ear[14])) | (sel_c_load1 & ex7_frac_c_lod_dly[14]))
    ex1_c_frac_pre2_b_14_14 <= (~_ex1_c_frac_pre2_b_14_14_183)
    _ex1_c_frac_pre2_b_15_15_184 = (((sel_c_load0 & ex6_frac_lod_ear[15]) | (sel_c_reload0 & ex6_frac_relod_ear[15])) | (sel_c_load1 & ex7_frac_c_lod_dly[15]))
    ex1_c_frac_pre2_b_15_15 <= (~_ex1_c_frac_pre2_b_15_15_184)
    _ex1_c_frac_pre2_b_16_16_185 = (((sel_c_load0 & ex6_frac_lod_ear[16]) | (sel_c_reload0 & ex6_frac_relod_ear[16])) | (sel_c_load1 & ex7_frac_c_lod_dly[16]))
    ex1_c_frac_pre2_b_16_16 <= (~_ex1_c_frac_pre2_b_16_16_185)
    _ex1_c_frac_pre2_b_17_17_186 = (((sel_c_load0 & ex6_frac_lod_ear[17]) | (sel_c_reload0 & ex6_frac_relod_ear[17])) | (sel_c_load1 & ex7_frac_c_lod_dly[17]))
    ex1_c_frac_pre2_b_17_17 <= (~_ex1_c_frac_pre2_b_17_17_186)
    _ex1_c_frac_pre2_b_18_18_187 = (((sel_c_load0 & ex6_frac_lod_ear[18]) | (sel_c_reload0 & ex6_frac_relod_ear[18])) | (sel_c_load1 & ex7_frac_c_lod_dly[18]))
    ex1_c_frac_pre2_b_18_18 <= (~_ex1_c_frac_pre2_b_18_18_187)
    _ex1_c_frac_pre2_b_19_19_188 = (((sel_c_load0 & ex6_frac_lod_ear[19]) | (sel_c_reload0 & ex6_frac_relod_ear[19])) | (sel_c_load1 & ex7_frac_c_lod_dly[19]))
    ex1_c_frac_pre2_b_19_19 <= (~_ex1_c_frac_pre2_b_19_19_188)
    _ex1_c_frac_pre2_b_20_20_189 = (((sel_c_load0 & ex6_frac_lod_ear[20]) | (sel_c_reload0 & ex6_frac_relod_ear[20])) | (sel_c_load1 & ex7_frac_c_lod_dly[20]))
    ex1_c_frac_pre2_b_20_20 <= (~_ex1_c_frac_pre2_b_20_20_189)
    _ex1_c_frac_pre2_b_21_21_190 = (((sel_c_load0 & ex6_frac_lod_ear[21]) | (sel_c_reload0 & ex6_frac_relod_ear[21])) | (sel_c_load1 & ex7_frac_c_lod_dly[21]))
    ex1_c_frac_pre2_b_21_21 <= (~_ex1_c_frac_pre2_b_21_21_190)
    _ex1_c_frac_pre2_b_22_22_191 = (((sel_c_load0 & ex6_frac_lod_ear[22]) | (sel_c_reload0 & ex6_frac_relod_ear[22])) | (sel_c_load1 & ex7_frac_c_lod_dly[22]))
    ex1_c_frac_pre2_b_22_22 <= (~_ex1_c_frac_pre2_b_22_22_191)
    _ex1_c_frac_pre2_b_23_23_192 = (((sel_c_load0 & ex6_frac_lod_ear[23]) | (sel_c_reload0 & ex6_frac_relod_ear[23])) | (sel_c_load1 & ex7_frac_c_lod_dly[23]))
    ex1_c_frac_pre2_b_23_23 <= (~_ex1_c_frac_pre2_b_23_23_192)
    _ex1_c_frac_pre2_b_24_24_193 = (((sel_c_load0 & ex6_frac_lod_ear[24]) | (sel_c_reload0 & ex6_frac_relod_ear[24])) | (sel_c_load1 & ex7_frac_c_lod_dly[24]))
    ex1_c_frac_pre2_b_24_24 <= (~_ex1_c_frac_pre2_b_24_24_193)
    _ex1_c_frac_pre2_b_25_25_194 = (((sel_c_load0 & ex6_frac_lod_ear[25]) | (sel_c_reload0 & ex6_frac_relod_ear[25])) | (sel_c_load1 & ex7_frac_c_lod_dly[25]))
    ex1_c_frac_pre2_b_25_25 <= (~_ex1_c_frac_pre2_b_25_25_194)
    _ex1_c_frac_pre2_b_26_26_195 = (((sel_c_load0 & ex6_frac_lod_ear[26]) | (sel_c_reload0 & ex6_frac_relod_ear[26])) | (sel_c_load1 & ex7_frac_c_lod_dly[26]))
    ex1_c_frac_pre2_b_26_26 <= (~_ex1_c_frac_pre2_b_26_26_195)
    _ex1_c_frac_pre2_b_27_27_196 = (((sel_c_load0 & ex6_frac_lod_ear[27]) | (sel_c_reload0 & ex6_frac_relod_ear[27])) | (sel_c_load1 & ex7_frac_c_lod_dly[27]))
    ex1_c_frac_pre2_b_27_27 <= (~_ex1_c_frac_pre2_b_27_27_196)
    _ex1_c_frac_pre2_b_28_28_197 = (((sel_c_load0 & ex6_frac_lod_ear[28]) | (sel_c_reload0 & ex6_frac_relod_ear[28])) | (sel_c_load1 & ex7_frac_c_lod_dly[28]))
    ex1_c_frac_pre2_b_28_28 <= (~_ex1_c_frac_pre2_b_28_28_197)
    _ex1_c_frac_pre2_b_29_29_198 = (((sel_c_load0 & ex6_frac_lod_ear[29]) | (sel_c_reload0 & ex6_frac_relod_ear[29])) | (sel_c_load1 & ex7_frac_c_lod_dly[29]))
    ex1_c_frac_pre2_b_29_29 <= (~_ex1_c_frac_pre2_b_29_29_198)
    _ex1_c_frac_pre2_b_30_30_199 = (((sel_c_load0 & ex6_frac_lod_ear[30]) | (sel_c_reload0 & ex6_frac_relod_ear[30])) | (sel_c_load1 & ex7_frac_c_lod_dly[30]))
    ex1_c_frac_pre2_b_30_30 <= (~_ex1_c_frac_pre2_b_30_30_199)
    _ex1_c_frac_pre2_b_31_31_200 = (((sel_c_load0 & ex6_frac_lod_ear[31]) | (sel_c_reload0 & ex6_frac_relod_ear[31])) | (sel_c_load1 & ex7_frac_c_lod_dly[31]))
    ex1_c_frac_pre2_b_31_31 <= (~_ex1_c_frac_pre2_b_31_31_200)
    _ex1_c_frac_pre2_b_32_32_201 = (((sel_c_load0 & ex6_frac_lod_ear[32]) | (sel_c_reload0 & ex6_frac_relod_ear[32])) | (sel_c_load1 & ex7_frac_c_lod_dly[32]))
    ex1_c_frac_pre2_b_32_32 <= (~_ex1_c_frac_pre2_b_32_32_201)
    _ex1_c_frac_pre2_b_33_33_202 = (((sel_c_load0 & ex6_frac_lod_ear[33]) | (sel_c_reload0 & ex6_frac_relod_ear[33])) | (sel_c_load1 & ex7_frac_c_lod_dly[33]))
    ex1_c_frac_pre2_b_33_33 <= (~_ex1_c_frac_pre2_b_33_33_202)
    _ex1_c_frac_pre2_b_34_34_203 = (((sel_c_load0 & ex6_frac_lod_ear[34]) | (sel_c_reload0 & ex6_frac_relod_ear[34])) | (sel_c_load1 & ex7_frac_c_lod_dly[34]))
    ex1_c_frac_pre2_b_34_34 <= (~_ex1_c_frac_pre2_b_34_34_203)
    _ex1_c_frac_pre2_b_35_35_204 = (((sel_c_load0 & ex6_frac_lod_ear[35]) | (sel_c_reload0 & ex6_frac_relod_ear[35])) | (sel_c_load1 & ex7_frac_c_lod_dly[35]))
    ex1_c_frac_pre2_b_35_35 <= (~_ex1_c_frac_pre2_b_35_35_204)
    _ex1_c_frac_pre2_b_36_36_205 = (((sel_c_load0 & ex6_frac_lod_ear[36]) | (sel_c_reload0 & ex6_frac_relod_ear[36])) | (sel_c_load1 & ex7_frac_c_lod_dly[36]))
    ex1_c_frac_pre2_b_36_36 <= (~_ex1_c_frac_pre2_b_36_36_205)
    _ex1_c_frac_pre2_b_37_37_206 = (((sel_c_load0 & ex6_frac_lod_ear[37]) | (sel_c_reload0 & ex6_frac_relod_ear[37])) | (sel_c_load1 & ex7_frac_c_lod_dly[37]))
    ex1_c_frac_pre2_b_37_37 <= (~_ex1_c_frac_pre2_b_37_37_206)
    _ex1_c_frac_pre2_b_38_38_207 = (((sel_c_load0 & ex6_frac_lod_ear[38]) | (sel_c_reload0 & ex6_frac_relod_ear[38])) | (sel_c_load1 & ex7_frac_c_lod_dly[38]))
    ex1_c_frac_pre2_b_38_38 <= (~_ex1_c_frac_pre2_b_38_38_207)
    _ex1_c_frac_pre2_b_39_39_208 = (((sel_c_load0 & ex6_frac_lod_ear[39]) | (sel_c_reload0 & ex6_frac_relod_ear[39])) | (sel_c_load1 & ex7_frac_c_lod_dly[39]))
    ex1_c_frac_pre2_b_39_39 <= (~_ex1_c_frac_pre2_b_39_39_208)
    _ex1_c_frac_pre2_b_40_40_209 = (((sel_c_load0 & ex6_frac_lod_ear[40]) | (sel_c_reload0 & ex6_frac_relod_ear[40])) | (sel_c_load1 & ex7_frac_c_lod_dly[40]))
    ex1_c_frac_pre2_b_40_40 <= (~_ex1_c_frac_pre2_b_40_40_209)
    _ex1_c_frac_pre2_b_41_41_210 = (((sel_c_load0 & ex6_frac_lod_ear[41]) | (sel_c_reload0 & ex6_frac_relod_ear[41])) | (sel_c_load1 & ex7_frac_c_lod_dly[41]))
    ex1_c_frac_pre2_b_41_41 <= (~_ex1_c_frac_pre2_b_41_41_210)
    _ex1_c_frac_pre2_b_42_42_211 = (((sel_c_load0 & ex6_frac_lod_ear[42]) | (sel_c_reload0 & ex6_frac_relod_ear[42])) | (sel_c_load1 & ex7_frac_c_lod_dly[42]))
    ex1_c_frac_pre2_b_42_42 <= (~_ex1_c_frac_pre2_b_42_42_211)
    _ex1_c_frac_pre2_b_43_43_212 = (((sel_c_load0 & ex6_frac_lod_ear[43]) | (sel_c_reload0 & ex6_frac_relod_ear[43])) | (sel_c_load1 & ex7_frac_c_lod_dly[43]))
    ex1_c_frac_pre2_b_43_43 <= (~_ex1_c_frac_pre2_b_43_43_212)
    _ex1_c_frac_pre2_b_44_44_213 = (((sel_c_load0 & ex6_frac_lod_ear[44]) | (sel_c_reload0 & ex6_frac_relod_ear[44])) | (sel_c_load1 & ex7_frac_c_lod_dly[44]))
    ex1_c_frac_pre2_b_44_44 <= (~_ex1_c_frac_pre2_b_44_44_213)
    _ex1_c_frac_pre2_b_45_45_214 = (((sel_c_load0 & ex6_frac_lod_ear[45]) | (sel_c_reload0 & ex6_frac_relod_ear[45])) | (sel_c_load1 & ex7_frac_c_lod_dly[45]))
    ex1_c_frac_pre2_b_45_45 <= (~_ex1_c_frac_pre2_b_45_45_214)
    _ex1_c_frac_pre2_b_46_46_215 = (((sel_c_load0 & ex6_frac_lod_ear[46]) | (sel_c_reload0 & ex6_frac_relod_ear[46])) | (sel_c_load1 & ex7_frac_c_lod_dly[46]))
    ex1_c_frac_pre2_b_46_46 <= (~_ex1_c_frac_pre2_b_46_46_215)
    _ex1_c_frac_pre2_b_47_47_216 = (((sel_c_load0 & ex6_frac_lod_ear[47]) | (sel_c_reload0 & ex6_frac_relod_ear[47])) | (sel_c_load1 & ex7_frac_c_lod_dly[47]))
    ex1_c_frac_pre2_b_47_47 <= (~_ex1_c_frac_pre2_b_47_47_216)
    _ex1_c_frac_pre2_b_48_48_217 = (((sel_c_load0 & ex6_frac_lod_ear[48]) | (sel_c_reload0 & ex6_frac_relod_ear[48])) | (sel_c_load1 & ex7_frac_c_lod_dly[48]))
    ex1_c_frac_pre2_b_48_48 <= (~_ex1_c_frac_pre2_b_48_48_217)
    _ex1_c_frac_pre2_b_49_49_218 = (((sel_c_load0 & ex6_frac_lod_ear[49]) | (sel_c_reload0 & ex6_frac_relod_ear[49])) | (sel_c_load1 & ex7_frac_c_lod_dly[49]))
    ex1_c_frac_pre2_b_49_49 <= (~_ex1_c_frac_pre2_b_49_49_218)
    _ex1_c_frac_pre2_b_50_50_219 = (((sel_c_load0 & ex6_frac_lod_ear[50]) | (sel_c_reload0 & ex6_frac_relod_ear[50])) | (sel_c_load1 & ex7_frac_c_lod_dly[50]))
    ex1_c_frac_pre2_b_50_50 <= (~_ex1_c_frac_pre2_b_50_50_219)
    _ex1_c_frac_pre2_b_51_51_220 = (((sel_c_load0 & ex6_frac_lod_ear[51]) | (sel_c_reload0 & ex6_frac_relod_ear[51])) | (sel_c_load1 & ex7_frac_c_lod_dly[51]))
    ex1_c_frac_pre2_b_51_51 <= (~_ex1_c_frac_pre2_b_51_51_220)
    _ex1_c_frac_pre2_b_52_52_221 = (((sel_c_load0 & ex6_frac_lod_ear[52]) | (sel_c_reload0 & ex6_frac_relod_ear[52])) | (sel_c_load1 & ex7_frac_c_lod_dly[52]))
    ex1_c_frac_pre2_b_52_52 <= (~_ex1_c_frac_pre2_b_52_52_221)
    ex1_c_frac_pre2_b <= cat(
      ex1_c_frac_pre2_b_52_52, ex1_c_frac_pre2_b_51_51, ex1_c_frac_pre2_b_50_50,
      ex1_c_frac_pre2_b_49_49, ex1_c_frac_pre2_b_48_48, ex1_c_frac_pre2_b_47_47,
      ex1_c_frac_pre2_b_46_46, ex1_c_frac_pre2_b_45_45, ex1_c_frac_pre2_b_44_44,
      ex1_c_frac_pre2_b_43_43, ex1_c_frac_pre2_b_42_42, ex1_c_frac_pre2_b_41_41,
      ex1_c_frac_pre2_b_40_40, ex1_c_frac_pre2_b_39_39, ex1_c_frac_pre2_b_38_38,
      ex1_c_frac_pre2_b_37_37, ex1_c_frac_pre2_b_36_36, ex1_c_frac_pre2_b_35_35,
      ex1_c_frac_pre2_b_34_34, ex1_c_frac_pre2_b_33_33, ex1_c_frac_pre2_b_32_32,
      ex1_c_frac_pre2_b_31_31, ex1_c_frac_pre2_b_30_30, ex1_c_frac_pre2_b_29_29,
      ex1_c_frac_pre2_b_28_28, ex1_c_frac_pre2_b_27_27, ex1_c_frac_pre2_b_26_26,
      ex1_c_frac_pre2_b_25_25, ex1_c_frac_pre2_b_24_24, ex1_c_frac_pre2_b_23_23,
      ex1_c_frac_pre2_b_22_22, ex1_c_frac_pre2_b_21_21, ex1_c_frac_pre2_b_20_20,
      ex1_c_frac_pre2_b_19_19, ex1_c_frac_pre2_b_18_18, ex1_c_frac_pre2_b_17_17,
      ex1_c_frac_pre2_b_16_16, ex1_c_frac_pre2_b_15_15, ex1_c_frac_pre2_b_14_14,
      ex1_c_frac_pre2_b_13_13, ex1_c_frac_pre2_b_12_12, ex1_c_frac_pre2_b_11_11,
      ex1_c_frac_pre2_b_10_10, ex1_c_frac_pre2_b_9_9, ex1_c_frac_pre2_b_8_8, ex1_c_frac_pre2_b_7_7,
      ex1_c_frac_pre2_b_6_6, ex1_c_frac_pre2_b_5_5, ex1_c_frac_pre2_b_4_4, ex1_c_frac_pre2_b_3_3,
      ex1_c_frac_pre2_b_2_2, ex1_c_frac_pre2_b_1_1, ex1_c_frac_pre2_b_0_0
    )
    _ex1_b_frac_pre2_b_0_0_222 = (((sel_b_load0 & ex6_frac_lod_ear[0]) | (sel_b_reload0 & ex6_frac_relod_ear[0])) | (sel_b_load1 & ex7_frac_b_lod_dly[0]))
    ex1_b_frac_pre2_b_0_0 <= (~_ex1_b_frac_pre2_b_0_0_222)
    _ex1_b_frac_pre2_b_1_1_223 = (((sel_b_load0 & ex6_frac_lod_ear[1]) | (sel_b_reload0 & ex6_frac_relod_ear[1])) | (sel_b_load1 & ex7_frac_b_lod_dly[1]))
    ex1_b_frac_pre2_b_1_1 <= (~_ex1_b_frac_pre2_b_1_1_223)
    _ex1_b_frac_pre2_b_2_2_224 = (((sel_b_load0 & ex6_frac_lod_ear[2]) | (sel_b_reload0 & ex6_frac_relod_ear[2])) | (sel_b_load1 & ex7_frac_b_lod_dly[2]))
    ex1_b_frac_pre2_b_2_2 <= (~_ex1_b_frac_pre2_b_2_2_224)
    _ex1_b_frac_pre2_b_3_3_225 = (((sel_b_load0 & ex6_frac_lod_ear[3]) | (sel_b_reload0 & ex6_frac_relod_ear[3])) | (sel_b_load1 & ex7_frac_b_lod_dly[3]))
    ex1_b_frac_pre2_b_3_3 <= (~_ex1_b_frac_pre2_b_3_3_225)
    _ex1_b_frac_pre2_b_4_4_226 = (((sel_b_load0 & ex6_frac_lod_ear[4]) | (sel_b_reload0 & ex6_frac_relod_ear[4])) | (sel_b_load1 & ex7_frac_b_lod_dly[4]))
    ex1_b_frac_pre2_b_4_4 <= (~_ex1_b_frac_pre2_b_4_4_226)
    _ex1_b_frac_pre2_b_5_5_227 = (((sel_b_load0 & ex6_frac_lod_ear[5]) | (sel_b_reload0 & ex6_frac_relod_ear[5])) | (sel_b_load1 & ex7_frac_b_lod_dly[5]))
    ex1_b_frac_pre2_b_5_5 <= (~_ex1_b_frac_pre2_b_5_5_227)
    _ex1_b_frac_pre2_b_6_6_228 = (((sel_b_load0 & ex6_frac_lod_ear[6]) | (sel_b_reload0 & ex6_frac_relod_ear[6])) | (sel_b_load1 & ex7_frac_b_lod_dly[6]))
    ex1_b_frac_pre2_b_6_6 <= (~_ex1_b_frac_pre2_b_6_6_228)
    _ex1_b_frac_pre2_b_7_7_229 = (((sel_b_load0 & ex6_frac_lod_ear[7]) | (sel_b_reload0 & ex6_frac_relod_ear[7])) | (sel_b_load1 & ex7_frac_b_lod_dly[7]))
    ex1_b_frac_pre2_b_7_7 <= (~_ex1_b_frac_pre2_b_7_7_229)
    _ex1_b_frac_pre2_b_8_8_230 = (((sel_b_load0 & ex6_frac_lod_ear[8]) | (sel_b_reload0 & ex6_frac_relod_ear[8])) | (sel_b_load1 & ex7_frac_b_lod_dly[8]))
    ex1_b_frac_pre2_b_8_8 <= (~_ex1_b_frac_pre2_b_8_8_230)
    _ex1_b_frac_pre2_b_9_9_231 = (((sel_b_load0 & ex6_frac_lod_ear[9]) | (sel_b_reload0 & ex6_frac_relod_ear[9])) | (sel_b_load1 & ex7_frac_b_lod_dly[9]))
    ex1_b_frac_pre2_b_9_9 <= (~_ex1_b_frac_pre2_b_9_9_231)
    _ex1_b_frac_pre2_b_10_10_232 = (((sel_b_load0 & ex6_frac_lod_ear[10]) | (sel_b_reload0 & ex6_frac_relod_ear[10])) | (sel_b_load1 & ex7_frac_b_lod_dly[10]))
    ex1_b_frac_pre2_b_10_10 <= (~_ex1_b_frac_pre2_b_10_10_232)
    _ex1_b_frac_pre2_b_11_11_233 = (((sel_b_load0 & ex6_frac_lod_ear[11]) | (sel_b_reload0 & ex6_frac_relod_ear[11])) | (sel_b_load1 & ex7_frac_b_lod_dly[11]))
    ex1_b_frac_pre2_b_11_11 <= (~_ex1_b_frac_pre2_b_11_11_233)
    _ex1_b_frac_pre2_b_12_12_234 = (((sel_b_load0 & ex6_frac_lod_ear[12]) | (sel_b_reload0 & ex6_frac_relod_ear[12])) | (sel_b_load1 & ex7_frac_b_lod_dly[12]))
    ex1_b_frac_pre2_b_12_12 <= (~_ex1_b_frac_pre2_b_12_12_234)
    _ex1_b_frac_pre2_b_13_13_235 = (((sel_b_load0 & ex6_frac_lod_ear[13]) | (sel_b_reload0 & ex6_frac_relod_ear[13])) | (sel_b_load1 & ex7_frac_b_lod_dly[13]))
    ex1_b_frac_pre2_b_13_13 <= (~_ex1_b_frac_pre2_b_13_13_235)
    _ex1_b_frac_pre2_b_14_14_236 = (((sel_b_load0 & ex6_frac_lod_ear[14]) | (sel_b_reload0 & ex6_frac_relod_ear[14])) | (sel_b_load1 & ex7_frac_b_lod_dly[14]))
    ex1_b_frac_pre2_b_14_14 <= (~_ex1_b_frac_pre2_b_14_14_236)
    _ex1_b_frac_pre2_b_15_15_237 = (((sel_b_load0 & ex6_frac_lod_ear[15]) | (sel_b_reload0 & ex6_frac_relod_ear[15])) | (sel_b_load1 & ex7_frac_b_lod_dly[15]))
    ex1_b_frac_pre2_b_15_15 <= (~_ex1_b_frac_pre2_b_15_15_237)
    _ex1_b_frac_pre2_b_16_16_238 = (((sel_b_load0 & ex6_frac_lod_ear[16]) | (sel_b_reload0 & ex6_frac_relod_ear[16])) | (sel_b_load1 & ex7_frac_b_lod_dly[16]))
    ex1_b_frac_pre2_b_16_16 <= (~_ex1_b_frac_pre2_b_16_16_238)
    _ex1_b_frac_pre2_b_17_17_239 = (((sel_b_load0 & ex6_frac_lod_ear[17]) | (sel_b_reload0 & ex6_frac_relod_ear[17])) | (sel_b_load1 & ex7_frac_b_lod_dly[17]))
    ex1_b_frac_pre2_b_17_17 <= (~_ex1_b_frac_pre2_b_17_17_239)
    _ex1_b_frac_pre2_b_18_18_240 = (((sel_b_load0 & ex6_frac_lod_ear[18]) | (sel_b_reload0 & ex6_frac_relod_ear[18])) | (sel_b_load1 & ex7_frac_b_lod_dly[18]))
    ex1_b_frac_pre2_b_18_18 <= (~_ex1_b_frac_pre2_b_18_18_240)
    _ex1_b_frac_pre2_b_19_19_241 = (((sel_b_load0 & ex6_frac_lod_ear[19]) | (sel_b_reload0 & ex6_frac_relod_ear[19])) | (sel_b_load1 & ex7_frac_b_lod_dly[19]))
    ex1_b_frac_pre2_b_19_19 <= (~_ex1_b_frac_pre2_b_19_19_241)
    _ex1_b_frac_pre2_b_20_20_242 = (((sel_b_load0 & ex6_frac_lod_ear[20]) | (sel_b_reload0 & ex6_frac_relod_ear[20])) | (sel_b_load1 & ex7_frac_b_lod_dly[20]))
    ex1_b_frac_pre2_b_20_20 <= (~_ex1_b_frac_pre2_b_20_20_242)
    _ex1_b_frac_pre2_b_21_21_243 = (((sel_b_load0 & ex6_frac_lod_ear[21]) | (sel_b_reload0 & ex6_frac_relod_ear[21])) | (sel_b_load1 & ex7_frac_b_lod_dly[21]))
    ex1_b_frac_pre2_b_21_21 <= (~_ex1_b_frac_pre2_b_21_21_243)
    _ex1_b_frac_pre2_b_22_22_244 = (((sel_b_load0 & ex6_frac_lod_ear[22]) | (sel_b_reload0 & ex6_frac_relod_ear[22])) | (sel_b_load1 & ex7_frac_b_lod_dly[22]))
    ex1_b_frac_pre2_b_22_22 <= (~_ex1_b_frac_pre2_b_22_22_244)
    _ex1_b_frac_pre2_b_23_23_245 = (((sel_b_load0 & ex6_frac_lod_ear[23]) | (sel_b_reload0 & ex6_frac_relod_ear[23])) | (sel_b_load1 & ex7_frac_b_lod_dly[23]))
    ex1_b_frac_pre2_b_23_23 <= (~_ex1_b_frac_pre2_b_23_23_245)
    _ex1_b_frac_pre2_b_24_24_246 = (((sel_b_load0 & ex6_frac_lod_ear[24]) | (sel_b_reload0 & ex6_frac_relod_ear[24])) | (sel_b_load1 & ex7_frac_b_lod_dly[24]))
    ex1_b_frac_pre2_b_24_24 <= (~_ex1_b_frac_pre2_b_24_24_246)
    _ex1_b_frac_pre2_b_25_25_247 = (((sel_b_load0 & ex6_frac_lod_ear[25]) | (sel_b_reload0 & ex6_frac_relod_ear[25])) | (sel_b_load1 & ex7_frac_b_lod_dly[25]))
    ex1_b_frac_pre2_b_25_25 <= (~_ex1_b_frac_pre2_b_25_25_247)
    _ex1_b_frac_pre2_b_26_26_248 = (((sel_b_load0 & ex6_frac_lod_ear[26]) | (sel_b_reload0 & ex6_frac_relod_ear[26])) | (sel_b_load1 & ex7_frac_b_lod_dly[26]))
    ex1_b_frac_pre2_b_26_26 <= (~_ex1_b_frac_pre2_b_26_26_248)
    _ex1_b_frac_pre2_b_27_27_249 = (((sel_b_load0 & ex6_frac_lod_ear[27]) | (sel_b_reload0 & ex6_frac_relod_ear[27])) | (sel_b_load1 & ex7_frac_b_lod_dly[27]))
    ex1_b_frac_pre2_b_27_27 <= (~_ex1_b_frac_pre2_b_27_27_249)
    _ex1_b_frac_pre2_b_28_28_250 = (((sel_b_load0 & ex6_frac_lod_ear[28]) | (sel_b_reload0 & ex6_frac_relod_ear[28])) | (sel_b_load1 & ex7_frac_b_lod_dly[28]))
    ex1_b_frac_pre2_b_28_28 <= (~_ex1_b_frac_pre2_b_28_28_250)
    _ex1_b_frac_pre2_b_29_29_251 = (((sel_b_load0 & ex6_frac_lod_ear[29]) | (sel_b_reload0 & ex6_frac_relod_ear[29])) | (sel_b_load1 & ex7_frac_b_lod_dly[29]))
    ex1_b_frac_pre2_b_29_29 <= (~_ex1_b_frac_pre2_b_29_29_251)
    _ex1_b_frac_pre2_b_30_30_252 = (((sel_b_load0 & ex6_frac_lod_ear[30]) | (sel_b_reload0 & ex6_frac_relod_ear[30])) | (sel_b_load1 & ex7_frac_b_lod_dly[30]))
    ex1_b_frac_pre2_b_30_30 <= (~_ex1_b_frac_pre2_b_30_30_252)
    _ex1_b_frac_pre2_b_31_31_253 = (((sel_b_load0 & ex6_frac_lod_ear[31]) | (sel_b_reload0 & ex6_frac_relod_ear[31])) | (sel_b_load1 & ex7_frac_b_lod_dly[31]))
    ex1_b_frac_pre2_b_31_31 <= (~_ex1_b_frac_pre2_b_31_31_253)
    _ex1_b_frac_pre2_b_32_32_254 = (((sel_b_load0 & ex6_frac_lod_ear[32]) | (sel_b_reload0 & ex6_frac_relod_ear[32])) | (sel_b_load1 & ex7_frac_b_lod_dly[32]))
    ex1_b_frac_pre2_b_32_32 <= (~_ex1_b_frac_pre2_b_32_32_254)
    _ex1_b_frac_pre2_b_33_33_255 = (((sel_b_load0 & ex6_frac_lod_ear[33]) | (sel_b_reload0 & ex6_frac_relod_ear[33])) | (sel_b_load1 & ex7_frac_b_lod_dly[33]))
    ex1_b_frac_pre2_b_33_33 <= (~_ex1_b_frac_pre2_b_33_33_255)
    _ex1_b_frac_pre2_b_34_34_256 = (((sel_b_load0 & ex6_frac_lod_ear[34]) | (sel_b_reload0 & ex6_frac_relod_ear[34])) | (sel_b_load1 & ex7_frac_b_lod_dly[34]))
    ex1_b_frac_pre2_b_34_34 <= (~_ex1_b_frac_pre2_b_34_34_256)
    _ex1_b_frac_pre2_b_35_35_257 = (((sel_b_load0 & ex6_frac_lod_ear[35]) | (sel_b_reload0 & ex6_frac_relod_ear[35])) | (sel_b_load1 & ex7_frac_b_lod_dly[35]))
    ex1_b_frac_pre2_b_35_35 <= (~_ex1_b_frac_pre2_b_35_35_257)
    _ex1_b_frac_pre2_b_36_36_258 = (((sel_b_load0 & ex6_frac_lod_ear[36]) | (sel_b_reload0 & ex6_frac_relod_ear[36])) | (sel_b_load1 & ex7_frac_b_lod_dly[36]))
    ex1_b_frac_pre2_b_36_36 <= (~_ex1_b_frac_pre2_b_36_36_258)
    _ex1_b_frac_pre2_b_37_37_259 = (((sel_b_load0 & ex6_frac_lod_ear[37]) | (sel_b_reload0 & ex6_frac_relod_ear[37])) | (sel_b_load1 & ex7_frac_b_lod_dly[37]))
    ex1_b_frac_pre2_b_37_37 <= (~_ex1_b_frac_pre2_b_37_37_259)
    _ex1_b_frac_pre2_b_38_38_260 = (((sel_b_load0 & ex6_frac_lod_ear[38]) | (sel_b_reload0 & ex6_frac_relod_ear[38])) | (sel_b_load1 & ex7_frac_b_lod_dly[38]))
    ex1_b_frac_pre2_b_38_38 <= (~_ex1_b_frac_pre2_b_38_38_260)
    _ex1_b_frac_pre2_b_39_39_261 = (((sel_b_load0 & ex6_frac_lod_ear[39]) | (sel_b_reload0 & ex6_frac_relod_ear[39])) | (sel_b_load1 & ex7_frac_b_lod_dly[39]))
    ex1_b_frac_pre2_b_39_39 <= (~_ex1_b_frac_pre2_b_39_39_261)
    _ex1_b_frac_pre2_b_40_40_262 = (((sel_b_load0 & ex6_frac_lod_ear[40]) | (sel_b_reload0 & ex6_frac_relod_ear[40])) | (sel_b_load1 & ex7_frac_b_lod_dly[40]))
    ex1_b_frac_pre2_b_40_40 <= (~_ex1_b_frac_pre2_b_40_40_262)
    _ex1_b_frac_pre2_b_41_41_263 = (((sel_b_load0 & ex6_frac_lod_ear[41]) | (sel_b_reload0 & ex6_frac_relod_ear[41])) | (sel_b_load1 & ex7_frac_b_lod_dly[41]))
    ex1_b_frac_pre2_b_41_41 <= (~_ex1_b_frac_pre2_b_41_41_263)
    _ex1_b_frac_pre2_b_42_42_264 = (((sel_b_load0 & ex6_frac_lod_ear[42]) | (sel_b_reload0 & ex6_frac_relod_ear[42])) | (sel_b_load1 & ex7_frac_b_lod_dly[42]))
    ex1_b_frac_pre2_b_42_42 <= (~_ex1_b_frac_pre2_b_42_42_264)
    _ex1_b_frac_pre2_b_43_43_265 = (((sel_b_load0 & ex6_frac_lod_ear[43]) | (sel_b_reload0 & ex6_frac_relod_ear[43])) | (sel_b_load1 & ex7_frac_b_lod_dly[43]))
    ex1_b_frac_pre2_b_43_43 <= (~_ex1_b_frac_pre2_b_43_43_265)
    _ex1_b_frac_pre2_b_44_44_266 = (((sel_b_load0 & ex6_frac_lod_ear[44]) | (sel_b_reload0 & ex6_frac_relod_ear[44])) | (sel_b_load1 & ex7_frac_b_lod_dly[44]))
    ex1_b_frac_pre2_b_44_44 <= (~_ex1_b_frac_pre2_b_44_44_266)
    _ex1_b_frac_pre2_b_45_45_267 = (((sel_b_load0 & ex6_frac_lod_ear[45]) | (sel_b_reload0 & ex6_frac_relod_ear[45])) | (sel_b_load1 & ex7_frac_b_lod_dly[45]))
    ex1_b_frac_pre2_b_45_45 <= (~_ex1_b_frac_pre2_b_45_45_267)
    _ex1_b_frac_pre2_b_46_46_268 = (((sel_b_load0 & ex6_frac_lod_ear[46]) | (sel_b_reload0 & ex6_frac_relod_ear[46])) | (sel_b_load1 & ex7_frac_b_lod_dly[46]))
    ex1_b_frac_pre2_b_46_46 <= (~_ex1_b_frac_pre2_b_46_46_268)
    _ex1_b_frac_pre2_b_47_47_269 = (((sel_b_load0 & ex6_frac_lod_ear[47]) | (sel_b_reload0 & ex6_frac_relod_ear[47])) | (sel_b_load1 & ex7_frac_b_lod_dly[47]))
    ex1_b_frac_pre2_b_47_47 <= (~_ex1_b_frac_pre2_b_47_47_269)
    _ex1_b_frac_pre2_b_48_48_270 = (((sel_b_load0 & ex6_frac_lod_ear[48]) | (sel_b_reload0 & ex6_frac_relod_ear[48])) | (sel_b_load1 & ex7_frac_b_lod_dly[48]))
    ex1_b_frac_pre2_b_48_48 <= (~_ex1_b_frac_pre2_b_48_48_270)
    _ex1_b_frac_pre2_b_49_49_271 = (((sel_b_load0 & ex6_frac_lod_ear[49]) | (sel_b_reload0 & ex6_frac_relod_ear[49])) | (sel_b_load1 & ex7_frac_b_lod_dly[49]))
    ex1_b_frac_pre2_b_49_49 <= (~_ex1_b_frac_pre2_b_49_49_271)
    _ex1_b_frac_pre2_b_50_50_272 = (((sel_b_load0 & ex6_frac_lod_ear[50]) | (sel_b_reload0 & ex6_frac_relod_ear[50])) | (sel_b_load1 & ex7_frac_b_lod_dly[50]))
    ex1_b_frac_pre2_b_50_50 <= (~_ex1_b_frac_pre2_b_50_50_272)
    _ex1_b_frac_pre2_b_51_51_273 = (((sel_b_load0 & ex6_frac_lod_ear[51]) | (sel_b_reload0 & ex6_frac_relod_ear[51])) | (sel_b_load1 & ex7_frac_b_lod_dly[51]))
    ex1_b_frac_pre2_b_51_51 <= (~_ex1_b_frac_pre2_b_51_51_273)
    _ex1_b_frac_pre2_b_52_52_274 = (((sel_b_load0 & ex6_frac_lod_ear[52]) | (sel_b_reload0 & ex6_frac_relod_ear[52])) | (sel_b_load1 & ex7_frac_b_lod_dly[52]))
    ex1_b_frac_pre2_b_52_52 <= (~_ex1_b_frac_pre2_b_52_52_274)
    ex1_b_frac_pre2_b <= cat(
      ex1_b_frac_pre2_b_52_52, ex1_b_frac_pre2_b_51_51, ex1_b_frac_pre2_b_50_50,
      ex1_b_frac_pre2_b_49_49, ex1_b_frac_pre2_b_48_48, ex1_b_frac_pre2_b_47_47,
      ex1_b_frac_pre2_b_46_46, ex1_b_frac_pre2_b_45_45, ex1_b_frac_pre2_b_44_44,
      ex1_b_frac_pre2_b_43_43, ex1_b_frac_pre2_b_42_42, ex1_b_frac_pre2_b_41_41,
      ex1_b_frac_pre2_b_40_40, ex1_b_frac_pre2_b_39_39, ex1_b_frac_pre2_b_38_38,
      ex1_b_frac_pre2_b_37_37, ex1_b_frac_pre2_b_36_36, ex1_b_frac_pre2_b_35_35,
      ex1_b_frac_pre2_b_34_34, ex1_b_frac_pre2_b_33_33, ex1_b_frac_pre2_b_32_32,
      ex1_b_frac_pre2_b_31_31, ex1_b_frac_pre2_b_30_30, ex1_b_frac_pre2_b_29_29,
      ex1_b_frac_pre2_b_28_28, ex1_b_frac_pre2_b_27_27, ex1_b_frac_pre2_b_26_26,
      ex1_b_frac_pre2_b_25_25, ex1_b_frac_pre2_b_24_24, ex1_b_frac_pre2_b_23_23,
      ex1_b_frac_pre2_b_22_22, ex1_b_frac_pre2_b_21_21, ex1_b_frac_pre2_b_20_20,
      ex1_b_frac_pre2_b_19_19, ex1_b_frac_pre2_b_18_18, ex1_b_frac_pre2_b_17_17,
      ex1_b_frac_pre2_b_16_16, ex1_b_frac_pre2_b_15_15, ex1_b_frac_pre2_b_14_14,
      ex1_b_frac_pre2_b_13_13, ex1_b_frac_pre2_b_12_12, ex1_b_frac_pre2_b_11_11,
      ex1_b_frac_pre2_b_10_10, ex1_b_frac_pre2_b_9_9, ex1_b_frac_pre2_b_8_8, ex1_b_frac_pre2_b_7_7,
      ex1_b_frac_pre2_b_6_6, ex1_b_frac_pre2_b_5_5, ex1_b_frac_pre2_b_4_4, ex1_b_frac_pre2_b_3_3,
      ex1_b_frac_pre2_b_2_2, ex1_b_frac_pre2_b_1_1, ex1_b_frac_pre2_b_0_0
    )
    _ex1_s_frac_pre2_b_0_0_275 = (((sel_s_load0 & ex6_frac_lod_ear[0]) | (sel_s_reload0 & ex6_frac_relod_ear[0])) | (sel_s_load1 & ex7_frac_s_lod_dly[0]))
    ex1_s_frac_pre2_b_0_0 <= (~_ex1_s_frac_pre2_b_0_0_275)
    _ex1_s_frac_pre2_b_1_1_276 = (((sel_s_load0 & ex6_frac_lod_ear[1]) | (sel_s_reload0 & ex6_frac_relod_ear[1])) | (sel_s_load1 & ex7_frac_s_lod_dly[1]))
    ex1_s_frac_pre2_b_1_1 <= (~_ex1_s_frac_pre2_b_1_1_276)
    _ex1_s_frac_pre2_b_2_2_277 = (((sel_s_load0 & ex6_frac_lod_ear[2]) | (sel_s_reload0 & ex6_frac_relod_ear[2])) | (sel_s_load1 & ex7_frac_s_lod_dly[2]))
    ex1_s_frac_pre2_b_2_2 <= (~_ex1_s_frac_pre2_b_2_2_277)
    _ex1_s_frac_pre2_b_3_3_278 = (((sel_s_load0 & ex6_frac_lod_ear[3]) | (sel_s_reload0 & ex6_frac_relod_ear[3])) | (sel_s_load1 & ex7_frac_s_lod_dly[3]))
    ex1_s_frac_pre2_b_3_3 <= (~_ex1_s_frac_pre2_b_3_3_278)
    _ex1_s_frac_pre2_b_4_4_279 = (((sel_s_load0 & ex6_frac_lod_ear[4]) | (sel_s_reload0 & ex6_frac_relod_ear[4])) | (sel_s_load1 & ex7_frac_s_lod_dly[4]))
    ex1_s_frac_pre2_b_4_4 <= (~_ex1_s_frac_pre2_b_4_4_279)
    _ex1_s_frac_pre2_b_5_5_280 = (((sel_s_load0 & ex6_frac_lod_ear[5]) | (sel_s_reload0 & ex6_frac_relod_ear[5])) | (sel_s_load1 & ex7_frac_s_lod_dly[5]))
    ex1_s_frac_pre2_b_5_5 <= (~_ex1_s_frac_pre2_b_5_5_280)
    _ex1_s_frac_pre2_b_6_6_281 = (((sel_s_load0 & ex6_frac_lod_ear[6]) | (sel_s_reload0 & ex6_frac_relod_ear[6])) | (sel_s_load1 & ex7_frac_s_lod_dly[6]))
    ex1_s_frac_pre2_b_6_6 <= (~_ex1_s_frac_pre2_b_6_6_281)
    _ex1_s_frac_pre2_b_7_7_282 = (((sel_s_load0 & ex6_frac_lod_ear[7]) | (sel_s_reload0 & ex6_frac_relod_ear[7])) | (sel_s_load1 & ex7_frac_s_lod_dly[7]))
    ex1_s_frac_pre2_b_7_7 <= (~_ex1_s_frac_pre2_b_7_7_282)
    _ex1_s_frac_pre2_b_8_8_283 = (((sel_s_load0 & ex6_frac_lod_ear[8]) | (sel_s_reload0 & ex6_frac_relod_ear[8])) | (sel_s_load1 & ex7_frac_s_lod_dly[8]))
    ex1_s_frac_pre2_b_8_8 <= (~_ex1_s_frac_pre2_b_8_8_283)
    _ex1_s_frac_pre2_b_9_9_284 = (((sel_s_load0 & ex6_frac_lod_ear[9]) | (sel_s_reload0 & ex6_frac_relod_ear[9])) | (sel_s_load1 & ex7_frac_s_lod_dly[9]))
    ex1_s_frac_pre2_b_9_9 <= (~_ex1_s_frac_pre2_b_9_9_284)
    _ex1_s_frac_pre2_b_10_10_285 = (((sel_s_load0 & ex6_frac_lod_ear[10]) | (sel_s_reload0 & ex6_frac_relod_ear[10])) | (sel_s_load1 & ex7_frac_s_lod_dly[10]))
    ex1_s_frac_pre2_b_10_10 <= (~_ex1_s_frac_pre2_b_10_10_285)
    _ex1_s_frac_pre2_b_11_11_286 = (((sel_s_load0 & ex6_frac_lod_ear[11]) | (sel_s_reload0 & ex6_frac_relod_ear[11])) | (sel_s_load1 & ex7_frac_s_lod_dly[11]))
    ex1_s_frac_pre2_b_11_11 <= (~_ex1_s_frac_pre2_b_11_11_286)
    _ex1_s_frac_pre2_b_12_12_287 = (((sel_s_load0 & ex6_frac_lod_ear[12]) | (sel_s_reload0 & ex6_frac_relod_ear[12])) | (sel_s_load1 & ex7_frac_s_lod_dly[12]))
    ex1_s_frac_pre2_b_12_12 <= (~_ex1_s_frac_pre2_b_12_12_287)
    _ex1_s_frac_pre2_b_13_13_288 = (((sel_s_load0 & ex6_frac_lod_ear[13]) | (sel_s_reload0 & ex6_frac_relod_ear[13])) | (sel_s_load1 & ex7_frac_s_lod_dly[13]))
    ex1_s_frac_pre2_b_13_13 <= (~_ex1_s_frac_pre2_b_13_13_288)
    _ex1_s_frac_pre2_b_14_14_289 = (((sel_s_load0 & ex6_frac_lod_ear[14]) | (sel_s_reload0 & ex6_frac_relod_ear[14])) | (sel_s_load1 & ex7_frac_s_lod_dly[14]))
    ex1_s_frac_pre2_b_14_14 <= (~_ex1_s_frac_pre2_b_14_14_289)
    _ex1_s_frac_pre2_b_15_15_290 = (((sel_s_load0 & ex6_frac_lod_ear[15]) | (sel_s_reload0 & ex6_frac_relod_ear[15])) | (sel_s_load1 & ex7_frac_s_lod_dly[15]))
    ex1_s_frac_pre2_b_15_15 <= (~_ex1_s_frac_pre2_b_15_15_290)
    _ex1_s_frac_pre2_b_16_16_291 = (((sel_s_load0 & ex6_frac_lod_ear[16]) | (sel_s_reload0 & ex6_frac_relod_ear[16])) | (sel_s_load1 & ex7_frac_s_lod_dly[16]))
    ex1_s_frac_pre2_b_16_16 <= (~_ex1_s_frac_pre2_b_16_16_291)
    _ex1_s_frac_pre2_b_17_17_292 = (((sel_s_load0 & ex6_frac_lod_ear[17]) | (sel_s_reload0 & ex6_frac_relod_ear[17])) | (sel_s_load1 & ex7_frac_s_lod_dly[17]))
    ex1_s_frac_pre2_b_17_17 <= (~_ex1_s_frac_pre2_b_17_17_292)
    _ex1_s_frac_pre2_b_18_18_293 = (((sel_s_load0 & ex6_frac_lod_ear[18]) | (sel_s_reload0 & ex6_frac_relod_ear[18])) | (sel_s_load1 & ex7_frac_s_lod_dly[18]))
    ex1_s_frac_pre2_b_18_18 <= (~_ex1_s_frac_pre2_b_18_18_293)
    _ex1_s_frac_pre2_b_19_19_294 = (((sel_s_load0 & ex6_frac_lod_ear[19]) | (sel_s_reload0 & ex6_frac_relod_ear[19])) | (sel_s_load1 & ex7_frac_s_lod_dly[19]))
    ex1_s_frac_pre2_b_19_19 <= (~_ex1_s_frac_pre2_b_19_19_294)
    _ex1_s_frac_pre2_b_20_20_295 = (((sel_s_load0 & ex6_frac_lod_ear[20]) | (sel_s_reload0 & ex6_frac_relod_ear[20])) | (sel_s_load1 & ex7_frac_s_lod_dly[20]))
    ex1_s_frac_pre2_b_20_20 <= (~_ex1_s_frac_pre2_b_20_20_295)
    _ex1_s_frac_pre2_b_21_21_296 = (((sel_s_load0 & ex6_frac_lod_ear[21]) | (sel_s_reload0 & ex6_frac_relod_ear[21])) | (sel_s_load1 & ex7_frac_s_lod_dly[21]))
    ex1_s_frac_pre2_b_21_21 <= (~_ex1_s_frac_pre2_b_21_21_296)
    _ex1_s_frac_pre2_b_22_22_297 = (((sel_s_load0 & ex6_frac_lod_ear[22]) | (sel_s_reload0 & ex6_frac_relod_ear[22])) | (sel_s_load1 & ex7_frac_s_lod_dly[22]))
    ex1_s_frac_pre2_b_22_22 <= (~_ex1_s_frac_pre2_b_22_22_297)
    _ex1_s_frac_pre2_b_23_23_298 = (((sel_s_load0 & ex6_frac_lod_ear[23]) | (sel_s_reload0 & ex6_frac_relod_ear[23])) | (sel_s_load1 & ex7_frac_s_lod_dly[23]))
    ex1_s_frac_pre2_b_23_23 <= (~_ex1_s_frac_pre2_b_23_23_298)
    _ex1_s_frac_pre2_b_24_24_299 = (((sel_s_load0 & ex6_frac_lod_ear[24]) | (sel_s_reload0 & ex6_frac_relod_ear[24])) | (sel_s_load1 & ex7_frac_s_lod_dly[24]))
    ex1_s_frac_pre2_b_24_24 <= (~_ex1_s_frac_pre2_b_24_24_299)
    _ex1_s_frac_pre2_b_25_25_300 = (((sel_s_load0 & ex6_frac_lod_ear[25]) | (sel_s_reload0 & ex6_frac_relod_ear[25])) | (sel_s_load1 & ex7_frac_s_lod_dly[25]))
    ex1_s_frac_pre2_b_25_25 <= (~_ex1_s_frac_pre2_b_25_25_300)
    _ex1_s_frac_pre2_b_26_26_301 = (((sel_s_load0 & ex6_frac_lod_ear[26]) | (sel_s_reload0 & ex6_frac_relod_ear[26])) | (sel_s_load1 & ex7_frac_s_lod_dly[26]))
    ex1_s_frac_pre2_b_26_26 <= (~_ex1_s_frac_pre2_b_26_26_301)
    _ex1_s_frac_pre2_b_27_27_302 = (((sel_s_load0 & ex6_frac_lod_ear[27]) | (sel_s_reload0 & ex6_frac_relod_ear[27])) | (sel_s_load1 & ex7_frac_s_lod_dly[27]))
    ex1_s_frac_pre2_b_27_27 <= (~_ex1_s_frac_pre2_b_27_27_302)
    _ex1_s_frac_pre2_b_28_28_303 = (((sel_s_load0 & ex6_frac_lod_ear[28]) | (sel_s_reload0 & ex6_frac_relod_ear[28])) | (sel_s_load1 & ex7_frac_s_lod_dly[28]))
    ex1_s_frac_pre2_b_28_28 <= (~_ex1_s_frac_pre2_b_28_28_303)
    _ex1_s_frac_pre2_b_29_29_304 = (((sel_s_load0 & ex6_frac_lod_ear[29]) | (sel_s_reload0 & ex6_frac_relod_ear[29])) | (sel_s_load1 & ex7_frac_s_lod_dly[29]))
    ex1_s_frac_pre2_b_29_29 <= (~_ex1_s_frac_pre2_b_29_29_304)
    _ex1_s_frac_pre2_b_30_30_305 = (((sel_s_load0 & ex6_frac_lod_ear[30]) | (sel_s_reload0 & ex6_frac_relod_ear[30])) | (sel_s_load1 & ex7_frac_s_lod_dly[30]))
    ex1_s_frac_pre2_b_30_30 <= (~_ex1_s_frac_pre2_b_30_30_305)
    _ex1_s_frac_pre2_b_31_31_306 = (((sel_s_load0 & ex6_frac_lod_ear[31]) | (sel_s_reload0 & ex6_frac_relod_ear[31])) | (sel_s_load1 & ex7_frac_s_lod_dly[31]))
    ex1_s_frac_pre2_b_31_31 <= (~_ex1_s_frac_pre2_b_31_31_306)
    _ex1_s_frac_pre2_b_32_32_307 = (((sel_s_load0 & ex6_frac_lod_ear[32]) | (sel_s_reload0 & ex6_frac_relod_ear[32])) | (sel_s_load1 & ex7_frac_s_lod_dly[32]))
    ex1_s_frac_pre2_b_32_32 <= (~_ex1_s_frac_pre2_b_32_32_307)
    _ex1_s_frac_pre2_b_33_33_308 = (((sel_s_load0 & ex6_frac_lod_ear[33]) | (sel_s_reload0 & ex6_frac_relod_ear[33])) | (sel_s_load1 & ex7_frac_s_lod_dly[33]))
    ex1_s_frac_pre2_b_33_33 <= (~_ex1_s_frac_pre2_b_33_33_308)
    _ex1_s_frac_pre2_b_34_34_309 = (((sel_s_load0 & ex6_frac_lod_ear[34]) | (sel_s_reload0 & ex6_frac_relod_ear[34])) | (sel_s_load1 & ex7_frac_s_lod_dly[34]))
    ex1_s_frac_pre2_b_34_34 <= (~_ex1_s_frac_pre2_b_34_34_309)
    _ex1_s_frac_pre2_b_35_35_310 = (((sel_s_load0 & ex6_frac_lod_ear[35]) | (sel_s_reload0 & ex6_frac_relod_ear[35])) | (sel_s_load1 & ex7_frac_s_lod_dly[35]))
    ex1_s_frac_pre2_b_35_35 <= (~_ex1_s_frac_pre2_b_35_35_310)
    _ex1_s_frac_pre2_b_36_36_311 = (((sel_s_load0 & ex6_frac_lod_ear[36]) | (sel_s_reload0 & ex6_frac_relod_ear[36])) | (sel_s_load1 & ex7_frac_s_lod_dly[36]))
    ex1_s_frac_pre2_b_36_36 <= (~_ex1_s_frac_pre2_b_36_36_311)
    _ex1_s_frac_pre2_b_37_37_312 = (((sel_s_load0 & ex6_frac_lod_ear[37]) | (sel_s_reload0 & ex6_frac_relod_ear[37])) | (sel_s_load1 & ex7_frac_s_lod_dly[37]))
    ex1_s_frac_pre2_b_37_37 <= (~_ex1_s_frac_pre2_b_37_37_312)
    _ex1_s_frac_pre2_b_38_38_313 = (((sel_s_load0 & ex6_frac_lod_ear[38]) | (sel_s_reload0 & ex6_frac_relod_ear[38])) | (sel_s_load1 & ex7_frac_s_lod_dly[38]))
    ex1_s_frac_pre2_b_38_38 <= (~_ex1_s_frac_pre2_b_38_38_313)
    _ex1_s_frac_pre2_b_39_39_314 = (((sel_s_load0 & ex6_frac_lod_ear[39]) | (sel_s_reload0 & ex6_frac_relod_ear[39])) | (sel_s_load1 & ex7_frac_s_lod_dly[39]))
    ex1_s_frac_pre2_b_39_39 <= (~_ex1_s_frac_pre2_b_39_39_314)
    _ex1_s_frac_pre2_b_40_40_315 = (((sel_s_load0 & ex6_frac_lod_ear[40]) | (sel_s_reload0 & ex6_frac_relod_ear[40])) | (sel_s_load1 & ex7_frac_s_lod_dly[40]))
    ex1_s_frac_pre2_b_40_40 <= (~_ex1_s_frac_pre2_b_40_40_315)
    _ex1_s_frac_pre2_b_41_41_316 = (((sel_s_load0 & ex6_frac_lod_ear[41]) | (sel_s_reload0 & ex6_frac_relod_ear[41])) | (sel_s_load1 & ex7_frac_s_lod_dly[41]))
    ex1_s_frac_pre2_b_41_41 <= (~_ex1_s_frac_pre2_b_41_41_316)
    _ex1_s_frac_pre2_b_42_42_317 = (((sel_s_load0 & ex6_frac_lod_ear[42]) | (sel_s_reload0 & ex6_frac_relod_ear[42])) | (sel_s_load1 & ex7_frac_s_lod_dly[42]))
    ex1_s_frac_pre2_b_42_42 <= (~_ex1_s_frac_pre2_b_42_42_317)
    _ex1_s_frac_pre2_b_43_43_318 = (((sel_s_load0 & ex6_frac_lod_ear[43]) | (sel_s_reload0 & ex6_frac_relod_ear[43])) | (sel_s_load1 & ex7_frac_s_lod_dly[43]))
    ex1_s_frac_pre2_b_43_43 <= (~_ex1_s_frac_pre2_b_43_43_318)
    _ex1_s_frac_pre2_b_44_44_319 = (((sel_s_load0 & ex6_frac_lod_ear[44]) | (sel_s_reload0 & ex6_frac_relod_ear[44])) | (sel_s_load1 & ex7_frac_s_lod_dly[44]))
    ex1_s_frac_pre2_b_44_44 <= (~_ex1_s_frac_pre2_b_44_44_319)
    _ex1_s_frac_pre2_b_45_45_320 = (((sel_s_load0 & ex6_frac_lod_ear[45]) | (sel_s_reload0 & ex6_frac_relod_ear[45])) | (sel_s_load1 & ex7_frac_s_lod_dly[45]))
    ex1_s_frac_pre2_b_45_45 <= (~_ex1_s_frac_pre2_b_45_45_320)
    _ex1_s_frac_pre2_b_46_46_321 = (((sel_s_load0 & ex6_frac_lod_ear[46]) | (sel_s_reload0 & ex6_frac_relod_ear[46])) | (sel_s_load1 & ex7_frac_s_lod_dly[46]))
    ex1_s_frac_pre2_b_46_46 <= (~_ex1_s_frac_pre2_b_46_46_321)
    _ex1_s_frac_pre2_b_47_47_322 = (((sel_s_load0 & ex6_frac_lod_ear[47]) | (sel_s_reload0 & ex6_frac_relod_ear[47])) | (sel_s_load1 & ex7_frac_s_lod_dly[47]))
    ex1_s_frac_pre2_b_47_47 <= (~_ex1_s_frac_pre2_b_47_47_322)
    _ex1_s_frac_pre2_b_48_48_323 = (((sel_s_load0 & ex6_frac_lod_ear[48]) | (sel_s_reload0 & ex6_frac_relod_ear[48])) | (sel_s_load1 & ex7_frac_s_lod_dly[48]))
    ex1_s_frac_pre2_b_48_48 <= (~_ex1_s_frac_pre2_b_48_48_323)
    _ex1_s_frac_pre2_b_49_49_324 = (((sel_s_load0 & ex6_frac_lod_ear[49]) | (sel_s_reload0 & ex6_frac_relod_ear[49])) | (sel_s_load1 & ex7_frac_s_lod_dly[49]))
    ex1_s_frac_pre2_b_49_49 <= (~_ex1_s_frac_pre2_b_49_49_324)
    _ex1_s_frac_pre2_b_50_50_325 = (((sel_s_load0 & ex6_frac_lod_ear[50]) | (sel_s_reload0 & ex6_frac_relod_ear[50])) | (sel_s_load1 & ex7_frac_s_lod_dly[50]))
    ex1_s_frac_pre2_b_50_50 <= (~_ex1_s_frac_pre2_b_50_50_325)
    _ex1_s_frac_pre2_b_51_51_326 = (((sel_s_load0 & ex6_frac_lod_ear[51]) | (sel_s_reload0 & ex6_frac_relod_ear[51])) | (sel_s_load1 & ex7_frac_s_lod_dly[51]))
    ex1_s_frac_pre2_b_51_51 <= (~_ex1_s_frac_pre2_b_51_51_326)
    _ex1_s_frac_pre2_b_52_52_327 = (((sel_s_load0 & ex6_frac_lod_ear[52]) | (sel_s_reload0 & ex6_frac_relod_ear[52])) | (sel_s_load1 & ex7_frac_s_lod_dly[52]))
    ex1_s_frac_pre2_b_52_52 <= (~_ex1_s_frac_pre2_b_52_52_327)
    ex1_s_frac_pre2_b <= cat(
      ex1_s_frac_pre2_b_52_52, ex1_s_frac_pre2_b_51_51, ex1_s_frac_pre2_b_50_50,
      ex1_s_frac_pre2_b_49_49, ex1_s_frac_pre2_b_48_48, ex1_s_frac_pre2_b_47_47,
      ex1_s_frac_pre2_b_46_46, ex1_s_frac_pre2_b_45_45, ex1_s_frac_pre2_b_44_44,
      ex1_s_frac_pre2_b_43_43, ex1_s_frac_pre2_b_42_42, ex1_s_frac_pre2_b_41_41,
      ex1_s_frac_pre2_b_40_40, ex1_s_frac_pre2_b_39_39, ex1_s_frac_pre2_b_38_38,
      ex1_s_frac_pre2_b_37_37, ex1_s_frac_pre2_b_36_36, ex1_s_frac_pre2_b_35_35,
      ex1_s_frac_pre2_b_34_34, ex1_s_frac_pre2_b_33_33, ex1_s_frac_pre2_b_32_32,
      ex1_s_frac_pre2_b_31_31, ex1_s_frac_pre2_b_30_30, ex1_s_frac_pre2_b_29_29,
      ex1_s_frac_pre2_b_28_28, ex1_s_frac_pre2_b_27_27, ex1_s_frac_pre2_b_26_26,
      ex1_s_frac_pre2_b_25_25, ex1_s_frac_pre2_b_24_24, ex1_s_frac_pre2_b_23_23,
      ex1_s_frac_pre2_b_22_22, ex1_s_frac_pre2_b_21_21, ex1_s_frac_pre2_b_20_20,
      ex1_s_frac_pre2_b_19_19, ex1_s_frac_pre2_b_18_18, ex1_s_frac_pre2_b_17_17,
      ex1_s_frac_pre2_b_16_16, ex1_s_frac_pre2_b_15_15, ex1_s_frac_pre2_b_14_14,
      ex1_s_frac_pre2_b_13_13, ex1_s_frac_pre2_b_12_12, ex1_s_frac_pre2_b_11_11,
      ex1_s_frac_pre2_b_10_10, ex1_s_frac_pre2_b_9_9, ex1_s_frac_pre2_b_8_8, ex1_s_frac_pre2_b_7_7,
      ex1_s_frac_pre2_b_6_6, ex1_s_frac_pre2_b_5_5, ex1_s_frac_pre2_b_4_4, ex1_s_frac_pre2_b_3_3,
      ex1_s_frac_pre2_b_2_2, ex1_s_frac_pre2_b_1_1, ex1_s_frac_pre2_b_0_0
    )
    ex1_a_frac_pre_0_0 <= (~(ex1_a_frac_pre1_b_0_0 & ex1_a_frac_pre2_b_0_0))
    ex1_a_frac_pre_1_1 <= (~(ex1_a_frac_pre1_b_1_1 & ex1_a_frac_pre2_b_1_1))
    ex1_a_frac_pre_2_2 <= (~(ex1_a_frac_pre1_b_2_2 & ex1_a_frac_pre2_b_2_2))
    ex1_a_frac_pre_3_3 <= (~(ex1_a_frac_pre1_b_3_3 & ex1_a_frac_pre2_b_3_3))
    ex1_a_frac_pre_4_4 <= (~(ex1_a_frac_pre1_b_4_4 & ex1_a_frac_pre2_b_4_4))
    ex1_a_frac_pre_5_5 <= (~(ex1_a_frac_pre1_b_5_5 & ex1_a_frac_pre2_b_5_5))
    ex1_a_frac_pre_6_6 <= (~(ex1_a_frac_pre1_b_6_6 & ex1_a_frac_pre2_b_6_6))
    ex1_a_frac_pre_7_7 <= (~(ex1_a_frac_pre1_b_7_7 & ex1_a_frac_pre2_b_7_7))
    ex1_a_frac_pre_8_8 <= (~(ex1_a_frac_pre1_b_8_8 & ex1_a_frac_pre2_b_8_8))
    ex1_a_frac_pre_9_9 <= (~(ex1_a_frac_pre1_b_9_9 & ex1_a_frac_pre2_b_9_9))
    ex1_a_frac_pre_10_10 <= (~(ex1_a_frac_pre1_b_10_10 & ex1_a_frac_pre2_b_10_10))
    ex1_a_frac_pre_11_11 <= (~(ex1_a_frac_pre1_b_11_11 & ex1_a_frac_pre2_b_11_11))
    ex1_a_frac_pre_12_12 <= (~(ex1_a_frac_pre1_b_12_12 & ex1_a_frac_pre2_b_12_12))
    ex1_a_frac_pre_13_13 <= (~(ex1_a_frac_pre1_b_13_13 & ex1_a_frac_pre2_b_13_13))
    ex1_a_frac_pre_14_14 <= (~(ex1_a_frac_pre1_b_14_14 & ex1_a_frac_pre2_b_14_14))
    ex1_a_frac_pre_15_15 <= (~(ex1_a_frac_pre1_b_15_15 & ex1_a_frac_pre2_b_15_15))
    ex1_a_frac_pre_16_16 <= (~(ex1_a_frac_pre1_b_16_16 & ex1_a_frac_pre2_b_16_16))
    ex1_a_frac_pre_17_17 <= (~(ex1_a_frac_pre1_b_17_17 & ex1_a_frac_pre2_b_17_17))
    ex1_a_frac_pre_18_18 <= (~(ex1_a_frac_pre1_b_18_18 & ex1_a_frac_pre2_b_18_18))
    ex1_a_frac_pre_19_19 <= (~(ex1_a_frac_pre1_b_19_19 & ex1_a_frac_pre2_b_19_19))
    ex1_a_frac_pre_20_20 <= (~(ex1_a_frac_pre1_b_20_20 & ex1_a_frac_pre2_b_20_20))
    ex1_a_frac_pre_21_21 <= (~(ex1_a_frac_pre1_b_21_21 & ex1_a_frac_pre2_b_21_21))
    ex1_a_frac_pre_22_22 <= (~(ex1_a_frac_pre1_b_22_22 & ex1_a_frac_pre2_b_22_22))
    ex1_a_frac_pre_23_23 <= (~(ex1_a_frac_pre1_b_23_23 & ex1_a_frac_pre2_b_23_23))
    ex1_a_frac_pre_24_24 <= (~(ex1_a_frac_pre1_b_24_24 & ex1_a_frac_pre2_b_24_24))
    ex1_a_frac_pre_25_25 <= (~(ex1_a_frac_pre1_b_25_25 & ex1_a_frac_pre2_b_25_25))
    ex1_a_frac_pre_26_26 <= (~(ex1_a_frac_pre1_b_26_26 & ex1_a_frac_pre2_b_26_26))
    ex1_a_frac_pre_27_27 <= (~(ex1_a_frac_pre1_b_27_27 & ex1_a_frac_pre2_b_27_27))
    ex1_a_frac_pre_28_28 <= (~(ex1_a_frac_pre1_b_28_28 & ex1_a_frac_pre2_b_28_28))
    ex1_a_frac_pre_29_29 <= (~(ex1_a_frac_pre1_b_29_29 & ex1_a_frac_pre2_b_29_29))
    ex1_a_frac_pre_30_30 <= (~(ex1_a_frac_pre1_b_30_30 & ex1_a_frac_pre2_b_30_30))
    ex1_a_frac_pre_31_31 <= (~(ex1_a_frac_pre1_b_31_31 & ex1_a_frac_pre2_b_31_31))
    ex1_a_frac_pre_32_32 <= (~(ex1_a_frac_pre1_b_32_32 & ex1_a_frac_pre2_b_32_32))
    ex1_a_frac_pre_33_33 <= (~(ex1_a_frac_pre1_b_33_33 & ex1_a_frac_pre2_b_33_33))
    ex1_a_frac_pre_34_34 <= (~(ex1_a_frac_pre1_b_34_34 & ex1_a_frac_pre2_b_34_34))
    ex1_a_frac_pre_35_35 <= (~(ex1_a_frac_pre1_b_35_35 & ex1_a_frac_pre2_b_35_35))
    ex1_a_frac_pre_36_36 <= (~(ex1_a_frac_pre1_b_36_36 & ex1_a_frac_pre2_b_36_36))
    ex1_a_frac_pre_37_37 <= (~(ex1_a_frac_pre1_b_37_37 & ex1_a_frac_pre2_b_37_37))
    ex1_a_frac_pre_38_38 <= (~(ex1_a_frac_pre1_b_38_38 & ex1_a_frac_pre2_b_38_38))
    ex1_a_frac_pre_39_39 <= (~(ex1_a_frac_pre1_b_39_39 & ex1_a_frac_pre2_b_39_39))
    ex1_a_frac_pre_40_40 <= (~(ex1_a_frac_pre1_b_40_40 & ex1_a_frac_pre2_b_40_40))
    ex1_a_frac_pre_41_41 <= (~(ex1_a_frac_pre1_b_41_41 & ex1_a_frac_pre2_b_41_41))
    ex1_a_frac_pre_42_42 <= (~(ex1_a_frac_pre1_b_42_42 & ex1_a_frac_pre2_b_42_42))
    ex1_a_frac_pre_43_43 <= (~(ex1_a_frac_pre1_b_43_43 & ex1_a_frac_pre2_b_43_43))
    ex1_a_frac_pre_44_44 <= (~(ex1_a_frac_pre1_b_44_44 & ex1_a_frac_pre2_b_44_44))
    ex1_a_frac_pre_45_45 <= (~(ex1_a_frac_pre1_b_45_45 & ex1_a_frac_pre2_b_45_45))
    ex1_a_frac_pre_46_46 <= (~(ex1_a_frac_pre1_b_46_46 & ex1_a_frac_pre2_b_46_46))
    ex1_a_frac_pre_47_47 <= (~(ex1_a_frac_pre1_b_47_47 & ex1_a_frac_pre2_b_47_47))
    ex1_a_frac_pre_48_48 <= (~(ex1_a_frac_pre1_b_48_48 & ex1_a_frac_pre2_b_48_48))
    ex1_a_frac_pre_49_49 <= (~(ex1_a_frac_pre1_b_49_49 & ex1_a_frac_pre2_b_49_49))
    ex1_a_frac_pre_50_50 <= (~(ex1_a_frac_pre1_b_50_50 & ex1_a_frac_pre2_b_50_50))
    ex1_a_frac_pre_51_51 <= (~(ex1_a_frac_pre1_b_51_51 & ex1_a_frac_pre2_b_51_51))
    ex1_a_frac_pre_52_52 <= (~(ex1_a_frac_pre1_b_52_52 & ex1_a_frac_pre2_b_52_52))
    ex1_a_frac_pre <= cat(
      ex1_a_frac_pre_52_52, ex1_a_frac_pre_51_51, ex1_a_frac_pre_50_50, ex1_a_frac_pre_49_49,
      ex1_a_frac_pre_48_48, ex1_a_frac_pre_47_47, ex1_a_frac_pre_46_46, ex1_a_frac_pre_45_45,
      ex1_a_frac_pre_44_44, ex1_a_frac_pre_43_43, ex1_a_frac_pre_42_42, ex1_a_frac_pre_41_41,
      ex1_a_frac_pre_40_40, ex1_a_frac_pre_39_39, ex1_a_frac_pre_38_38, ex1_a_frac_pre_37_37,
      ex1_a_frac_pre_36_36, ex1_a_frac_pre_35_35, ex1_a_frac_pre_34_34, ex1_a_frac_pre_33_33,
      ex1_a_frac_pre_32_32, ex1_a_frac_pre_31_31, ex1_a_frac_pre_30_30, ex1_a_frac_pre_29_29,
      ex1_a_frac_pre_28_28, ex1_a_frac_pre_27_27, ex1_a_frac_pre_26_26, ex1_a_frac_pre_25_25,
      ex1_a_frac_pre_24_24, ex1_a_frac_pre_23_23, ex1_a_frac_pre_22_22, ex1_a_frac_pre_21_21,
      ex1_a_frac_pre_20_20, ex1_a_frac_pre_19_19, ex1_a_frac_pre_18_18, ex1_a_frac_pre_17_17,
      ex1_a_frac_pre_16_16, ex1_a_frac_pre_15_15, ex1_a_frac_pre_14_14, ex1_a_frac_pre_13_13,
      ex1_a_frac_pre_12_12, ex1_a_frac_pre_11_11, ex1_a_frac_pre_10_10, ex1_a_frac_pre_9_9,
      ex1_a_frac_pre_8_8, ex1_a_frac_pre_7_7, ex1_a_frac_pre_6_6, ex1_a_frac_pre_5_5,
      ex1_a_frac_pre_4_4, ex1_a_frac_pre_3_3, ex1_a_frac_pre_2_2, ex1_a_frac_pre_1_1,
      ex1_a_frac_pre_0_0
    )
    ex1_c_frac_pre_0_0 <= (~((ex1_c_frac_pre1_b_0_0 & ex1_c_frac_pre2_b_0_0) & ex1_c_frac_pre3_b_0_0))
    ex1_c_frac_pre_1_1 <= (~((ex1_c_frac_pre1_b_1_1 & ex1_c_frac_pre2_b_1_1) & ex1_c_frac_pre3_b_1_1))
    ex1_c_frac_pre_2_2 <= (~((ex1_c_frac_pre1_b_2_2 & ex1_c_frac_pre2_b_2_2) & ex1_c_frac_pre3_b_2_2))
    ex1_c_frac_pre_3_3 <= (~((ex1_c_frac_pre1_b_3_3 & ex1_c_frac_pre2_b_3_3) & ex1_c_frac_pre3_b_3_3))
    ex1_c_frac_pre_4_4 <= (~((ex1_c_frac_pre1_b_4_4 & ex1_c_frac_pre2_b_4_4) & ex1_c_frac_pre3_b_4_4))
    ex1_c_frac_pre_5_5 <= (~((ex1_c_frac_pre1_b_5_5 & ex1_c_frac_pre2_b_5_5) & ex1_c_frac_pre3_b_5_5))
    ex1_c_frac_pre_6_6 <= (~((ex1_c_frac_pre1_b_6_6 & ex1_c_frac_pre2_b_6_6) & ex1_c_frac_pre3_b_6_6))
    ex1_c_frac_pre_7_7 <= (~((ex1_c_frac_pre1_b_7_7 & ex1_c_frac_pre2_b_7_7) & ex1_c_frac_pre3_b_7_7))
    ex1_c_frac_pre_8_8 <= (~((ex1_c_frac_pre1_b_8_8 & ex1_c_frac_pre2_b_8_8) & ex1_c_frac_pre3_b_8_8))
    ex1_c_frac_pre_9_9 <= (~((ex1_c_frac_pre1_b_9_9 & ex1_c_frac_pre2_b_9_9) & ex1_c_frac_pre3_b_9_9))
    ex1_c_frac_pre_10_10 <= (~((ex1_c_frac_pre1_b_10_10 & ex1_c_frac_pre2_b_10_10) & ex1_c_frac_pre3_b_10_10))
    ex1_c_frac_pre_11_11 <= (~((ex1_c_frac_pre1_b_11_11 & ex1_c_frac_pre2_b_11_11) & ex1_c_frac_pre3_b_11_11))
    ex1_c_frac_pre_12_12 <= (~((ex1_c_frac_pre1_b_12_12 & ex1_c_frac_pre2_b_12_12) & ex1_c_frac_pre3_b_12_12))
    ex1_c_frac_pre_13_13 <= (~((ex1_c_frac_pre1_b_13_13 & ex1_c_frac_pre2_b_13_13) & ex1_c_frac_pre3_b_13_13))
    ex1_c_frac_pre_14_14 <= (~((ex1_c_frac_pre1_b_14_14 & ex1_c_frac_pre2_b_14_14) & ex1_c_frac_pre3_b_14_14))
    ex1_c_frac_pre_15_15 <= (~((ex1_c_frac_pre1_b_15_15 & ex1_c_frac_pre2_b_15_15) & ex1_c_frac_pre3_b_15_15))
    ex1_c_frac_pre_16_16 <= (~((ex1_c_frac_pre1_b_16_16 & ex1_c_frac_pre2_b_16_16) & ex1_c_frac_pre3_b_16_16))
    ex1_c_frac_pre_17_17 <= (~((ex1_c_frac_pre1_b_17_17 & ex1_c_frac_pre2_b_17_17) & ex1_c_frac_pre3_b_17_17))
    ex1_c_frac_pre_18_18 <= (~((ex1_c_frac_pre1_b_18_18 & ex1_c_frac_pre2_b_18_18) & ex1_c_frac_pre3_b_18_18))
    ex1_c_frac_pre_19_19 <= (~((ex1_c_frac_pre1_b_19_19 & ex1_c_frac_pre2_b_19_19) & ex1_c_frac_pre3_b_19_19))
    ex1_c_frac_pre_20_20 <= (~((ex1_c_frac_pre1_b_20_20 & ex1_c_frac_pre2_b_20_20) & ex1_c_frac_pre3_b_20_20))
    ex1_c_frac_pre_21_21 <= (~((ex1_c_frac_pre1_b_21_21 & ex1_c_frac_pre2_b_21_21) & ex1_c_frac_pre3_b_21_21))
    ex1_c_frac_pre_22_22 <= (~((ex1_c_frac_pre1_b_22_22 & ex1_c_frac_pre2_b_22_22) & ex1_c_frac_pre3_b_22_22))
    ex1_c_frac_pre_23_23 <= (~((ex1_c_frac_pre1_b_23_23 & ex1_c_frac_pre2_b_23_23) & ex1_c_frac_pre3_b_23_23))
    ex1_c_frac_pre_24_24 <= (~((ex1_c_frac_pre1_b_24_24 & ex1_c_frac_pre2_b_24_24) & ex1_c_frac_pre3_b_24_24))
    ex1_c_frac_pre_25_25 <= (~((ex1_c_frac_pre1_b_25_25 & ex1_c_frac_pre2_b_25_25) & ex1_c_frac_pre3_b_25_25))
    ex1_c_frac_pre_26_26 <= (~((ex1_c_frac_pre1_b_26_26 & ex1_c_frac_pre2_b_26_26) & ex1_c_frac_pre3_b_26_26))
    ex1_c_frac_pre_27_27 <= (~((ex1_c_frac_pre1_b_27_27 & ex1_c_frac_pre2_b_27_27) & ex1_c_frac_pre3_b_27_27))
    ex1_c_frac_pre_28_28 <= (~((ex1_c_frac_pre1_b_28_28 & ex1_c_frac_pre2_b_28_28) & ex1_c_frac_pre3_b_28_28))
    ex1_c_frac_pre_29_29 <= (~((ex1_c_frac_pre1_b_29_29 & ex1_c_frac_pre2_b_29_29) & ex1_c_frac_pre3_b_29_29))
    ex1_c_frac_pre_30_30 <= (~((ex1_c_frac_pre1_b_30_30 & ex1_c_frac_pre2_b_30_30) & ex1_c_frac_pre3_b_30_30))
    ex1_c_frac_pre_31_31 <= (~((ex1_c_frac_pre1_b_31_31 & ex1_c_frac_pre2_b_31_31) & ex1_c_frac_pre3_b_31_31))
    ex1_c_frac_pre_32_32 <= (~((ex1_c_frac_pre1_b_32_32 & ex1_c_frac_pre2_b_32_32) & ex1_c_frac_pre3_b_32_32))
    ex1_c_frac_pre_33_33 <= (~((ex1_c_frac_pre1_b_33_33 & ex1_c_frac_pre2_b_33_33) & ex1_c_frac_pre3_b_33_33))
    ex1_c_frac_pre_34_34 <= (~((ex1_c_frac_pre1_b_34_34 & ex1_c_frac_pre2_b_34_34) & ex1_c_frac_pre3_b_34_34))
    ex1_c_frac_pre_35_35 <= (~((ex1_c_frac_pre1_b_35_35 & ex1_c_frac_pre2_b_35_35) & ex1_c_frac_pre3_b_35_35))
    ex1_c_frac_pre_36_36 <= (~((ex1_c_frac_pre1_b_36_36 & ex1_c_frac_pre2_b_36_36) & ex1_c_frac_pre3_b_36_36))
    ex1_c_frac_pre_37_37 <= (~((ex1_c_frac_pre1_b_37_37 & ex1_c_frac_pre2_b_37_37) & ex1_c_frac_pre3_b_37_37))
    ex1_c_frac_pre_38_38 <= (~((ex1_c_frac_pre1_b_38_38 & ex1_c_frac_pre2_b_38_38) & ex1_c_frac_pre3_b_38_38))
    ex1_c_frac_pre_39_39 <= (~((ex1_c_frac_pre1_b_39_39 & ex1_c_frac_pre2_b_39_39) & ex1_c_frac_pre3_b_39_39))
    ex1_c_frac_pre_40_40 <= (~((ex1_c_frac_pre1_b_40_40 & ex1_c_frac_pre2_b_40_40) & ex1_c_frac_pre3_b_40_40))
    ex1_c_frac_pre_41_41 <= (~((ex1_c_frac_pre1_b_41_41 & ex1_c_frac_pre2_b_41_41) & ex1_c_frac_pre3_b_41_41))
    ex1_c_frac_pre_42_42 <= (~((ex1_c_frac_pre1_b_42_42 & ex1_c_frac_pre2_b_42_42) & ex1_c_frac_pre3_b_42_42))
    ex1_c_frac_pre_43_43 <= (~((ex1_c_frac_pre1_b_43_43 & ex1_c_frac_pre2_b_43_43) & ex1_c_frac_pre3_b_43_43))
    ex1_c_frac_pre_44_44 <= (~((ex1_c_frac_pre1_b_44_44 & ex1_c_frac_pre2_b_44_44) & ex1_c_frac_pre3_b_44_44))
    ex1_c_frac_pre_45_45 <= (~((ex1_c_frac_pre1_b_45_45 & ex1_c_frac_pre2_b_45_45) & ex1_c_frac_pre3_b_45_45))
    ex1_c_frac_pre_46_46 <= (~((ex1_c_frac_pre1_b_46_46 & ex1_c_frac_pre2_b_46_46) & ex1_c_frac_pre3_b_46_46))
    ex1_c_frac_pre_47_47 <= (~((ex1_c_frac_pre1_b_47_47 & ex1_c_frac_pre2_b_47_47) & ex1_c_frac_pre3_b_47_47))
    ex1_c_frac_pre_48_48 <= (~((ex1_c_frac_pre1_b_48_48 & ex1_c_frac_pre2_b_48_48) & ex1_c_frac_pre3_b_48_48))
    ex1_c_frac_pre_49_49 <= (~((ex1_c_frac_pre1_b_49_49 & ex1_c_frac_pre2_b_49_49) & ex1_c_frac_pre3_b_49_49))
    ex1_c_frac_pre_50_50 <= (~((ex1_c_frac_pre1_b_50_50 & ex1_c_frac_pre2_b_50_50) & ex1_c_frac_pre3_b_50_50))
    ex1_c_frac_pre_51_51 <= (~((ex1_c_frac_pre1_b_51_51 & ex1_c_frac_pre2_b_51_51) & ex1_c_frac_pre3_b_51_51))
    ex1_c_frac_pre_52_52 <= (~((ex1_c_frac_pre1_b_52_52 & ex1_c_frac_pre2_b_52_52) & ex1_c_frac_pre3_b_52_52))
    ex1_c_frac_pre <= cat(
      ex1_c_frac_pre_52_52, ex1_c_frac_pre_51_51, ex1_c_frac_pre_50_50, ex1_c_frac_pre_49_49,
      ex1_c_frac_pre_48_48, ex1_c_frac_pre_47_47, ex1_c_frac_pre_46_46, ex1_c_frac_pre_45_45,
      ex1_c_frac_pre_44_44, ex1_c_frac_pre_43_43, ex1_c_frac_pre_42_42, ex1_c_frac_pre_41_41,
      ex1_c_frac_pre_40_40, ex1_c_frac_pre_39_39, ex1_c_frac_pre_38_38, ex1_c_frac_pre_37_37,
      ex1_c_frac_pre_36_36, ex1_c_frac_pre_35_35, ex1_c_frac_pre_34_34, ex1_c_frac_pre_33_33,
      ex1_c_frac_pre_32_32, ex1_c_frac_pre_31_31, ex1_c_frac_pre_30_30, ex1_c_frac_pre_29_29,
      ex1_c_frac_pre_28_28, ex1_c_frac_pre_27_27, ex1_c_frac_pre_26_26, ex1_c_frac_pre_25_25,
      ex1_c_frac_pre_24_24, ex1_c_frac_pre_23_23, ex1_c_frac_pre_22_22, ex1_c_frac_pre_21_21,
      ex1_c_frac_pre_20_20, ex1_c_frac_pre_19_19, ex1_c_frac_pre_18_18, ex1_c_frac_pre_17_17,
      ex1_c_frac_pre_16_16, ex1_c_frac_pre_15_15, ex1_c_frac_pre_14_14, ex1_c_frac_pre_13_13,
      ex1_c_frac_pre_12_12, ex1_c_frac_pre_11_11, ex1_c_frac_pre_10_10, ex1_c_frac_pre_9_9,
      ex1_c_frac_pre_8_8, ex1_c_frac_pre_7_7, ex1_c_frac_pre_6_6, ex1_c_frac_pre_5_5,
      ex1_c_frac_pre_4_4, ex1_c_frac_pre_3_3, ex1_c_frac_pre_2_2, ex1_c_frac_pre_1_1,
      ex1_c_frac_pre_0_0
    )
    ex1_b_frac_pre_0_0 <= (~(ex1_b_frac_pre1_b_0_0 & ex1_b_frac_pre2_b_0_0))
    ex1_b_frac_pre_1_1 <= (~(ex1_b_frac_pre1_b_1_1 & ex1_b_frac_pre2_b_1_1))
    ex1_b_frac_pre_2_2 <= (~(ex1_b_frac_pre1_b_2_2 & ex1_b_frac_pre2_b_2_2))
    ex1_b_frac_pre_3_3 <= (~(ex1_b_frac_pre1_b_3_3 & ex1_b_frac_pre2_b_3_3))
    ex1_b_frac_pre_4_4 <= (~(ex1_b_frac_pre1_b_4_4 & ex1_b_frac_pre2_b_4_4))
    ex1_b_frac_pre_5_5 <= (~(ex1_b_frac_pre1_b_5_5 & ex1_b_frac_pre2_b_5_5))
    ex1_b_frac_pre_6_6 <= (~(ex1_b_frac_pre1_b_6_6 & ex1_b_frac_pre2_b_6_6))
    ex1_b_frac_pre_7_7 <= (~(ex1_b_frac_pre1_b_7_7 & ex1_b_frac_pre2_b_7_7))
    ex1_b_frac_pre_8_8 <= (~(ex1_b_frac_pre1_b_8_8 & ex1_b_frac_pre2_b_8_8))
    ex1_b_frac_pre_9_9 <= (~(ex1_b_frac_pre1_b_9_9 & ex1_b_frac_pre2_b_9_9))
    ex1_b_frac_pre_10_10 <= (~(ex1_b_frac_pre1_b_10_10 & ex1_b_frac_pre2_b_10_10))
    ex1_b_frac_pre_11_11 <= (~(ex1_b_frac_pre1_b_11_11 & ex1_b_frac_pre2_b_11_11))
    ex1_b_frac_pre_12_12 <= (~(ex1_b_frac_pre1_b_12_12 & ex1_b_frac_pre2_b_12_12))
    ex1_b_frac_pre_13_13 <= (~(ex1_b_frac_pre1_b_13_13 & ex1_b_frac_pre2_b_13_13))
    ex1_b_frac_pre_14_14 <= (~(ex1_b_frac_pre1_b_14_14 & ex1_b_frac_pre2_b_14_14))
    ex1_b_frac_pre_15_15 <= (~(ex1_b_frac_pre1_b_15_15 & ex1_b_frac_pre2_b_15_15))
    ex1_b_frac_pre_16_16 <= (~(ex1_b_frac_pre1_b_16_16 & ex1_b_frac_pre2_b_16_16))
    ex1_b_frac_pre_17_17 <= (~(ex1_b_frac_pre1_b_17_17 & ex1_b_frac_pre2_b_17_17))
    ex1_b_frac_pre_18_18 <= (~(ex1_b_frac_pre1_b_18_18 & ex1_b_frac_pre2_b_18_18))
    ex1_b_frac_pre_19_19 <= (~(ex1_b_frac_pre1_b_19_19 & ex1_b_frac_pre2_b_19_19))
    ex1_b_frac_pre_20_20 <= (~(ex1_b_frac_pre1_b_20_20 & ex1_b_frac_pre2_b_20_20))
    ex1_b_frac_pre_21_21 <= (~(ex1_b_frac_pre1_b_21_21 & ex1_b_frac_pre2_b_21_21))
    ex1_b_frac_pre_22_22 <= (~(ex1_b_frac_pre1_b_22_22 & ex1_b_frac_pre2_b_22_22))
    ex1_b_frac_pre_23_23 <= (~(ex1_b_frac_pre1_b_23_23 & ex1_b_frac_pre2_b_23_23))
    ex1_b_frac_pre_24_24 <= (~(ex1_b_frac_pre1_b_24_24 & ex1_b_frac_pre2_b_24_24))
    ex1_b_frac_pre_25_25 <= (~(ex1_b_frac_pre1_b_25_25 & ex1_b_frac_pre2_b_25_25))
    ex1_b_frac_pre_26_26 <= (~(ex1_b_frac_pre1_b_26_26 & ex1_b_frac_pre2_b_26_26))
    ex1_b_frac_pre_27_27 <= (~(ex1_b_frac_pre1_b_27_27 & ex1_b_frac_pre2_b_27_27))
    ex1_b_frac_pre_28_28 <= (~(ex1_b_frac_pre1_b_28_28 & ex1_b_frac_pre2_b_28_28))
    ex1_b_frac_pre_29_29 <= (~(ex1_b_frac_pre1_b_29_29 & ex1_b_frac_pre2_b_29_29))
    ex1_b_frac_pre_30_30 <= (~(ex1_b_frac_pre1_b_30_30 & ex1_b_frac_pre2_b_30_30))
    ex1_b_frac_pre_31_31 <= (~(ex1_b_frac_pre1_b_31_31 & ex1_b_frac_pre2_b_31_31))
    ex1_b_frac_pre_32_32 <= (~(ex1_b_frac_pre1_b_32_32 & ex1_b_frac_pre2_b_32_32))
    ex1_b_frac_pre_33_33 <= (~(ex1_b_frac_pre1_b_33_33 & ex1_b_frac_pre2_b_33_33))
    ex1_b_frac_pre_34_34 <= (~(ex1_b_frac_pre1_b_34_34 & ex1_b_frac_pre2_b_34_34))
    ex1_b_frac_pre_35_35 <= (~(ex1_b_frac_pre1_b_35_35 & ex1_b_frac_pre2_b_35_35))
    ex1_b_frac_pre_36_36 <= (~(ex1_b_frac_pre1_b_36_36 & ex1_b_frac_pre2_b_36_36))
    ex1_b_frac_pre_37_37 <= (~(ex1_b_frac_pre1_b_37_37 & ex1_b_frac_pre2_b_37_37))
    ex1_b_frac_pre_38_38 <= (~(ex1_b_frac_pre1_b_38_38 & ex1_b_frac_pre2_b_38_38))
    ex1_b_frac_pre_39_39 <= (~(ex1_b_frac_pre1_b_39_39 & ex1_b_frac_pre2_b_39_39))
    ex1_b_frac_pre_40_40 <= (~(ex1_b_frac_pre1_b_40_40 & ex1_b_frac_pre2_b_40_40))
    ex1_b_frac_pre_41_41 <= (~(ex1_b_frac_pre1_b_41_41 & ex1_b_frac_pre2_b_41_41))
    ex1_b_frac_pre_42_42 <= (~(ex1_b_frac_pre1_b_42_42 & ex1_b_frac_pre2_b_42_42))
    ex1_b_frac_pre_43_43 <= (~(ex1_b_frac_pre1_b_43_43 & ex1_b_frac_pre2_b_43_43))
    ex1_b_frac_pre_44_44 <= (~(ex1_b_frac_pre1_b_44_44 & ex1_b_frac_pre2_b_44_44))
    ex1_b_frac_pre_45_45 <= (~(ex1_b_frac_pre1_b_45_45 & ex1_b_frac_pre2_b_45_45))
    ex1_b_frac_pre_46_46 <= (~(ex1_b_frac_pre1_b_46_46 & ex1_b_frac_pre2_b_46_46))
    ex1_b_frac_pre_47_47 <= (~(ex1_b_frac_pre1_b_47_47 & ex1_b_frac_pre2_b_47_47))
    ex1_b_frac_pre_48_48 <= (~(ex1_b_frac_pre1_b_48_48 & ex1_b_frac_pre2_b_48_48))
    ex1_b_frac_pre_49_49 <= (~(ex1_b_frac_pre1_b_49_49 & ex1_b_frac_pre2_b_49_49))
    ex1_b_frac_pre_50_50 <= (~(ex1_b_frac_pre1_b_50_50 & ex1_b_frac_pre2_b_50_50))
    ex1_b_frac_pre_51_51 <= (~((ex1_b_frac_pre1_b_51_51 & ex1_b_frac_pre2_b_51_51) & ex1_b_frac_pre3_b_0_0))
    ex1_b_frac_pre_52_52 <= (~((ex1_b_frac_pre1_b_52_52 & ex1_b_frac_pre2_b_52_52) & ex1_b_frac_pre3_b_1_1))
    ex1_b_frac_pre <= cat(
      ex1_b_frac_pre_52_52, ex1_b_frac_pre_51_51, ex1_b_frac_pre_50_50, ex1_b_frac_pre_49_49,
      ex1_b_frac_pre_48_48, ex1_b_frac_pre_47_47, ex1_b_frac_pre_46_46, ex1_b_frac_pre_45_45,
      ex1_b_frac_pre_44_44, ex1_b_frac_pre_43_43, ex1_b_frac_pre_42_42, ex1_b_frac_pre_41_41,
      ex1_b_frac_pre_40_40, ex1_b_frac_pre_39_39, ex1_b_frac_pre_38_38, ex1_b_frac_pre_37_37,
      ex1_b_frac_pre_36_36, ex1_b_frac_pre_35_35, ex1_b_frac_pre_34_34, ex1_b_frac_pre_33_33,
      ex1_b_frac_pre_32_32, ex1_b_frac_pre_31_31, ex1_b_frac_pre_30_30, ex1_b_frac_pre_29_29,
      ex1_b_frac_pre_28_28, ex1_b_frac_pre_27_27, ex1_b_frac_pre_26_26, ex1_b_frac_pre_25_25,
      ex1_b_frac_pre_24_24, ex1_b_frac_pre_23_23, ex1_b_frac_pre_22_22, ex1_b_frac_pre_21_21,
      ex1_b_frac_pre_20_20, ex1_b_frac_pre_19_19, ex1_b_frac_pre_18_18, ex1_b_frac_pre_17_17,
      ex1_b_frac_pre_16_16, ex1_b_frac_pre_15_15, ex1_b_frac_pre_14_14, ex1_b_frac_pre_13_13,
      ex1_b_frac_pre_12_12, ex1_b_frac_pre_11_11, ex1_b_frac_pre_10_10, ex1_b_frac_pre_9_9,
      ex1_b_frac_pre_8_8, ex1_b_frac_pre_7_7, ex1_b_frac_pre_6_6, ex1_b_frac_pre_5_5,
      ex1_b_frac_pre_4_4, ex1_b_frac_pre_3_3, ex1_b_frac_pre_2_2, ex1_b_frac_pre_1_1,
      ex1_b_frac_pre_0_0
    )
    ex1_s_frac_pre_0_0 <= (~(ex1_s_frac_pre1_b_0_0 & ex1_s_frac_pre2_b_0_0))
    ex1_s_frac_pre_1_1 <= (~(ex1_s_frac_pre1_b_1_1 & ex1_s_frac_pre2_b_1_1))
    ex1_s_frac_pre_2_2 <= (~(ex1_s_frac_pre1_b_2_2 & ex1_s_frac_pre2_b_2_2))
    ex1_s_frac_pre_3_3 <= (~(ex1_s_frac_pre1_b_3_3 & ex1_s_frac_pre2_b_3_3))
    ex1_s_frac_pre_4_4 <= (~(ex1_s_frac_pre1_b_4_4 & ex1_s_frac_pre2_b_4_4))
    ex1_s_frac_pre_5_5 <= (~(ex1_s_frac_pre1_b_5_5 & ex1_s_frac_pre2_b_5_5))
    ex1_s_frac_pre_6_6 <= (~(ex1_s_frac_pre1_b_6_6 & ex1_s_frac_pre2_b_6_6))
    ex1_s_frac_pre_7_7 <= (~(ex1_s_frac_pre1_b_7_7 & ex1_s_frac_pre2_b_7_7))
    ex1_s_frac_pre_8_8 <= (~(ex1_s_frac_pre1_b_8_8 & ex1_s_frac_pre2_b_8_8))
    ex1_s_frac_pre_9_9 <= (~(ex1_s_frac_pre1_b_9_9 & ex1_s_frac_pre2_b_9_9))
    ex1_s_frac_pre_10_10 <= (~(ex1_s_frac_pre1_b_10_10 & ex1_s_frac_pre2_b_10_10))
    ex1_s_frac_pre_11_11 <= (~(ex1_s_frac_pre1_b_11_11 & ex1_s_frac_pre2_b_11_11))
    ex1_s_frac_pre_12_12 <= (~(ex1_s_frac_pre1_b_12_12 & ex1_s_frac_pre2_b_12_12))
    ex1_s_frac_pre_13_13 <= (~(ex1_s_frac_pre1_b_13_13 & ex1_s_frac_pre2_b_13_13))
    ex1_s_frac_pre_14_14 <= (~(ex1_s_frac_pre1_b_14_14 & ex1_s_frac_pre2_b_14_14))
    ex1_s_frac_pre_15_15 <= (~(ex1_s_frac_pre1_b_15_15 & ex1_s_frac_pre2_b_15_15))
    ex1_s_frac_pre_16_16 <= (~(ex1_s_frac_pre1_b_16_16 & ex1_s_frac_pre2_b_16_16))
    ex1_s_frac_pre_17_17 <= (~(ex1_s_frac_pre1_b_17_17 & ex1_s_frac_pre2_b_17_17))
    ex1_s_frac_pre_18_18 <= (~(ex1_s_frac_pre1_b_18_18 & ex1_s_frac_pre2_b_18_18))
    ex1_s_frac_pre_19_19 <= (~(ex1_s_frac_pre1_b_19_19 & ex1_s_frac_pre2_b_19_19))
    ex1_s_frac_pre_20_20 <= (~(ex1_s_frac_pre1_b_20_20 & ex1_s_frac_pre2_b_20_20))
    ex1_s_frac_pre_21_21 <= (~(ex1_s_frac_pre1_b_21_21 & ex1_s_frac_pre2_b_21_21))
    ex1_s_frac_pre_22_22 <= (~(ex1_s_frac_pre1_b_22_22 & ex1_s_frac_pre2_b_22_22))
    ex1_s_frac_pre_23_23 <= (~(ex1_s_frac_pre1_b_23_23 & ex1_s_frac_pre2_b_23_23))
    ex1_s_frac_pre_24_24 <= (~(ex1_s_frac_pre1_b_24_24 & ex1_s_frac_pre2_b_24_24))
    ex1_s_frac_pre_25_25 <= (~(ex1_s_frac_pre1_b_25_25 & ex1_s_frac_pre2_b_25_25))
    ex1_s_frac_pre_26_26 <= (~(ex1_s_frac_pre1_b_26_26 & ex1_s_frac_pre2_b_26_26))
    ex1_s_frac_pre_27_27 <= (~(ex1_s_frac_pre1_b_27_27 & ex1_s_frac_pre2_b_27_27))
    ex1_s_frac_pre_28_28 <= (~(ex1_s_frac_pre1_b_28_28 & ex1_s_frac_pre2_b_28_28))
    ex1_s_frac_pre_29_29 <= (~(ex1_s_frac_pre1_b_29_29 & ex1_s_frac_pre2_b_29_29))
    ex1_s_frac_pre_30_30 <= (~(ex1_s_frac_pre1_b_30_30 & ex1_s_frac_pre2_b_30_30))
    ex1_s_frac_pre_31_31 <= (~(ex1_s_frac_pre1_b_31_31 & ex1_s_frac_pre2_b_31_31))
    ex1_s_frac_pre_32_32 <= (~(ex1_s_frac_pre1_b_32_32 & ex1_s_frac_pre2_b_32_32))
    ex1_s_frac_pre_33_33 <= (~(ex1_s_frac_pre1_b_33_33 & ex1_s_frac_pre2_b_33_33))
    ex1_s_frac_pre_34_34 <= (~(ex1_s_frac_pre1_b_34_34 & ex1_s_frac_pre2_b_34_34))
    ex1_s_frac_pre_35_35 <= (~(ex1_s_frac_pre1_b_35_35 & ex1_s_frac_pre2_b_35_35))
    ex1_s_frac_pre_36_36 <= (~(ex1_s_frac_pre1_b_36_36 & ex1_s_frac_pre2_b_36_36))
    ex1_s_frac_pre_37_37 <= (~(ex1_s_frac_pre1_b_37_37 & ex1_s_frac_pre2_b_37_37))
    ex1_s_frac_pre_38_38 <= (~(ex1_s_frac_pre1_b_38_38 & ex1_s_frac_pre2_b_38_38))
    ex1_s_frac_pre_39_39 <= (~(ex1_s_frac_pre1_b_39_39 & ex1_s_frac_pre2_b_39_39))
    ex1_s_frac_pre_40_40 <= (~(ex1_s_frac_pre1_b_40_40 & ex1_s_frac_pre2_b_40_40))
    ex1_s_frac_pre_41_41 <= (~(ex1_s_frac_pre1_b_41_41 & ex1_s_frac_pre2_b_41_41))
    ex1_s_frac_pre_42_42 <= (~(ex1_s_frac_pre1_b_42_42 & ex1_s_frac_pre2_b_42_42))
    ex1_s_frac_pre_43_43 <= (~(ex1_s_frac_pre1_b_43_43 & ex1_s_frac_pre2_b_43_43))
    ex1_s_frac_pre_44_44 <= (~(ex1_s_frac_pre1_b_44_44 & ex1_s_frac_pre2_b_44_44))
    ex1_s_frac_pre_45_45 <= (~(ex1_s_frac_pre1_b_45_45 & ex1_s_frac_pre2_b_45_45))
    ex1_s_frac_pre_46_46 <= (~(ex1_s_frac_pre1_b_46_46 & ex1_s_frac_pre2_b_46_46))
    ex1_s_frac_pre_47_47 <= (~(ex1_s_frac_pre1_b_47_47 & ex1_s_frac_pre2_b_47_47))
    ex1_s_frac_pre_48_48 <= (~(ex1_s_frac_pre1_b_48_48 & ex1_s_frac_pre2_b_48_48))
    ex1_s_frac_pre_49_49 <= (~(ex1_s_frac_pre1_b_49_49 & ex1_s_frac_pre2_b_49_49))
    ex1_s_frac_pre_50_50 <= (~(ex1_s_frac_pre1_b_50_50 & ex1_s_frac_pre2_b_50_50))
    ex1_s_frac_pre_51_51 <= (~(ex1_s_frac_pre1_b_51_51 & ex1_s_frac_pre2_b_51_51))
    ex1_s_frac_pre_52_52 <= (~(ex1_s_frac_pre1_b_52_52 & ex1_s_frac_pre2_b_52_52))
    ex1_s_frac_pre <= cat(
      ex1_s_frac_pre_52_52, ex1_s_frac_pre_51_51, ex1_s_frac_pre_50_50, ex1_s_frac_pre_49_49,
      ex1_s_frac_pre_48_48, ex1_s_frac_pre_47_47, ex1_s_frac_pre_46_46, ex1_s_frac_pre_45_45,
      ex1_s_frac_pre_44_44, ex1_s_frac_pre_43_43, ex1_s_frac_pre_42_42, ex1_s_frac_pre_41_41,
      ex1_s_frac_pre_40_40, ex1_s_frac_pre_39_39, ex1_s_frac_pre_38_38, ex1_s_frac_pre_37_37,
      ex1_s_frac_pre_36_36, ex1_s_frac_pre_35_35, ex1_s_frac_pre_34_34, ex1_s_frac_pre_33_33,
      ex1_s_frac_pre_32_32, ex1_s_frac_pre_31_31, ex1_s_frac_pre_30_30, ex1_s_frac_pre_29_29,
      ex1_s_frac_pre_28_28, ex1_s_frac_pre_27_27, ex1_s_frac_pre_26_26, ex1_s_frac_pre_25_25,
      ex1_s_frac_pre_24_24, ex1_s_frac_pre_23_23, ex1_s_frac_pre_22_22, ex1_s_frac_pre_21_21,
      ex1_s_frac_pre_20_20, ex1_s_frac_pre_19_19, ex1_s_frac_pre_18_18, ex1_s_frac_pre_17_17,
      ex1_s_frac_pre_16_16, ex1_s_frac_pre_15_15, ex1_s_frac_pre_14_14, ex1_s_frac_pre_13_13,
      ex1_s_frac_pre_12_12, ex1_s_frac_pre_11_11, ex1_s_frac_pre_10_10, ex1_s_frac_pre_9_9,
      ex1_s_frac_pre_8_8, ex1_s_frac_pre_7_7, ex1_s_frac_pre_6_6, ex1_s_frac_pre_5_5,
      ex1_s_frac_pre_4_4, ex1_s_frac_pre_3_3, ex1_s_frac_pre_2_2, ex1_s_frac_pre_1_1,
      ex1_s_frac_pre_0_0
    )
    ex1_a_frac_fmt_b_28_0 <= (~((sel_a_no_byp.replicate(29) & ex1_a_frac_fpr[28..0]) | ex1_a_frac_prebyp[28..0]))
    ex1_a_frac_fmt_b_52_29 <= (~((sel_a_no_byp.replicate(24) & ex1_a_frac_fpr[52..29]) | ex1_a_frac_prebyp[52..29]))
    ex1_a_frac_fmt_b <= cat(ex1_a_frac_fmt_b_52_29, ex1_a_frac_fmt_b_28_0)
    ex1_a_frac_mul_b_28_0 <= (~((sel_a_no_byp.replicate(29) & ex1_a_frac_fpr[28..0]) | ex1_a_frac_prebyp[28..0]))
    ex1_a_frac_mul_b_52_29 <= (~((sel_a_no_byp.replicate(24) & ex1_a_frac_fpr[52..29]) | ex1_a_frac_prebyp[52..29]))
    ex1_a_frac_mul_b <= cat(ex1_a_frac_mul_b_52_29, ex1_a_frac_mul_b_28_0)
    ex1_c_frac_fmt_b_27_0 <= (~((sel_c_no_byp.replicate(28) & ex1_c_frac_fpr[27..0]) | ex1_c_frac_prebyp[27..0]))
    ex1_c_frac_fmt_b_28_28 <= (~((sel_c_no_byp & ex1_c_frac_fpr[28]) | ex1_c_frac_prebyp[28]))
    ex1_c_frac_fmt_b_52_29 <= (~((sel_c_no_byp.replicate(24) & ex1_c_frac_fpr[52..29]) | ex1_c_frac_prebyp[52..29]))
    ex1_c_frac_fmt_b <= cat(ex1_c_frac_fmt_b_52_29, ex1_c_frac_fmt_b_28_28, ex1_c_frac_fmt_b_27_0)
    ex1_c_frac_mul_b_0_0 <= (~(f_dcd_ex1_uc_fc_hulp & (~f_dcd_ex1_sp)))
    ex1_c_frac_mul_b_28_1 <= (~((sel_c_no_byp.replicate(28) & ex1_c_frac_fpr[27..0]) | ex1_c_frac_prebyp[27..0]))
    ex1_c_frac_mul_b_29_29 <= (~((sel_c_no_byp & ex1_c_frac_fpr[28]) | ex1_c_frac_prebyp_hulp))
    ex1_c_frac_mul_b_53_30 <= (~((sel_c_no_byp.replicate(24) & ex1_c_frac_fpr[52..29]) | ex1_c_frac_prebyp[52..29]))
    ex1_c_frac_mul_b <= cat(
      ex1_c_frac_mul_b_53_30, ex1_c_frac_mul_b_29_29, ex1_c_frac_mul_b_28_1, ex1_c_frac_mul_b_0_0
    )
    ex1_b_frac_fmt_b_28_0 <= (~((sel_b_no_byp.replicate(29) & ex1_b_frac_fpr[28..0]) | ex1_b_frac_prebyp[28..0]))
    ex1_b_frac_fmt_b_52_29 <= (~((sel_b_no_byp.replicate(24) & ex1_b_frac_fpr[52..29]) | ex1_b_frac_prebyp[52..29]))
    ex1_b_frac_fmt_b <= cat(ex1_b_frac_fmt_b_52_29, ex1_b_frac_fmt_b_28_0)
    ex1_b_frac_alg_b_28_0 <= (~((sel_b_no_byp.replicate(29) & ex1_b_frac_fpr[28..0]) | ex1_b_frac_prebyp[28..0]))
    ex1_b_frac_alg_b_52_29 <= (~((sel_b_no_byp.replicate(24) & ex1_b_frac_fpr[52..29]) | ex1_b_frac_prebyp[52..29]))
    ex1_b_frac_alg_b <= cat(ex1_b_frac_alg_b_52_29, ex1_b_frac_alg_b_28_0)
    f_byp_ex1_s_frac_28_0 <= ((sel_s_no_byp.replicate(29) & ex1_s_frac_fpr[28..0]) | ex1_s_frac_prebyp[28..0])
    f_byp_ex1_s_frac_52_29 <= ((sel_s_no_byp.replicate(24) & ex1_s_frac_fpr[52..29]) | ex1_s_frac_prebyp[52..29])
    f_byp_ex1_s_frac <= cat(f_byp_ex1_s_frac_52_29, f_byp_ex1_s_frac_28_0)
    spare_unused_0_0 <= act_lat_dout[0]
    spare_unused_1_1 <= act_lat_dout[1]
    spare_unused_2_2 <= act_lat_dout[2]
    spare_unused_3_3 <= act_lat_dout[3]
    spare_unused <= cat(spare_unused_3_3, spare_unused_2_2, spare_unused_1_1, spare_unused_0_0)
    ex2_a_frac_mul_b_0_0 <= ex2_frac_a_mul_lat_qb[1]
    ex2_a_frac_mul_b_1_1 <= ex2_frac_a_mul_lat_qb[4]
    ex2_a_frac_mul_b_2_2 <= ex2_frac_a_mul_lat_qb[7]
    ex2_a_frac_mul_b_3_3 <= ex2_frac_a_mul_lat_qb[10]
    ex2_a_frac_mul_b_4_4 <= ex2_frac_a_mul_lat_qb[13]
    ex2_a_frac_mul_b_5_5 <= ex2_frac_a_mul_lat_qb[16]
    ex2_a_frac_mul_b_6_6 <= ex2_frac_a_mul_lat_qb[19]
    ex2_a_frac_mul_b_7_7 <= ex2_frac_a_mul_lat_qb[22]
    ex2_a_frac_mul_b_8_8 <= ex2_frac_a_mul_lat_qb[25]
    ex2_a_frac_mul_b_9_9 <= ex2_frac_a_mul_lat_qb[28]
    ex2_a_frac_mul_b_10_10 <= ex2_frac_a_mul_lat_qb[31]
    ex2_a_frac_mul_b_11_11 <= ex2_frac_a_mul_lat_qb[34]
    ex2_a_frac_mul_b_12_12 <= ex2_frac_a_mul_lat_qb[37]
    ex2_a_frac_mul_b_13_13 <= ex2_frac_a_mul_lat_qb[40]
    ex2_a_frac_mul_b_14_14 <= ex2_frac_a_mul_lat_qb[43]
    ex2_a_frac_mul_b_15_15 <= ex2_frac_a_mul_lat_qb[46]
    ex2_a_frac_mul_b_16_16 <= ex2_frac_a_mul_lat_qb[49]
    ex2_a_frac_mul_b_17_17 <= ex2_frac_a_mul_lat_qb[52]
    ex2_a_frac_mul_b_18_18 <= ex2_frac_a_mul_lat_qb[2]
    ex2_a_frac_mul_b_19_19 <= ex2_frac_a_mul_lat_qb[5]
    ex2_a_frac_mul_b_20_20 <= ex2_frac_a_mul_lat_qb[8]
    ex2_a_frac_mul_b_21_21 <= ex2_frac_a_mul_lat_qb[11]
    ex2_a_frac_mul_b_22_22 <= ex2_frac_a_mul_lat_qb[14]
    ex2_a_frac_mul_b_23_23 <= ex2_frac_a_mul_lat_qb[17]
    ex2_a_frac_mul_b_24_24 <= ex2_frac_a_mul_lat_qb[20]
    ex2_a_frac_mul_b_25_25 <= ex2_frac_a_mul_lat_qb[23]
    ex2_a_frac_mul_b_26_26 <= ex2_frac_a_mul_lat_qb[26]
    ex2_a_frac_mul_b_27_27 <= ex2_frac_a_mul_lat_qb[29]
    ex2_a_frac_mul_b_28_28 <= ex2_frac_a_mul_lat_qb[32]
    ex2_a_frac_mul_b_29_29 <= ex2_frac_a_mul_lat_qb[35]
    ex2_a_frac_mul_b_30_30 <= ex2_frac_a_mul_lat_qb[38]
    ex2_a_frac_mul_b_31_31 <= ex2_frac_a_mul_lat_qb[41]
    ex2_a_frac_mul_b_32_32 <= ex2_frac_a_mul_lat_qb[44]
    ex2_a_frac_mul_b_33_33 <= ex2_frac_a_mul_lat_qb[47]
    ex2_a_frac_mul_b_34_34 <= ex2_frac_a_mul_lat_qb[50]
    ex2_a_frac_mul_b_35_35 <= ex2_frac_a_mul_lat_qb[53]
    ex2_a_frac_mul_b_36_36 <= ex2_frac_a_mul_lat_qb[6]
    ex2_a_frac_mul_b_37_37 <= ex2_frac_a_mul_lat_qb[9]
    ex2_a_frac_mul_b_38_38 <= ex2_frac_a_mul_lat_qb[12]
    ex2_a_frac_mul_b_39_39 <= ex2_frac_a_mul_lat_qb[15]
    ex2_a_frac_mul_b_40_40 <= ex2_frac_a_mul_lat_qb[18]
    ex2_a_frac_mul_b_41_41 <= ex2_frac_a_mul_lat_qb[21]
    ex2_a_frac_mul_b_42_42 <= ex2_frac_a_mul_lat_qb[24]
    ex2_a_frac_mul_b_43_43 <= ex2_frac_a_mul_lat_qb[27]
    ex2_a_frac_mul_b_44_44 <= ex2_frac_a_mul_lat_qb[30]
    ex2_a_frac_mul_b_45_45 <= ex2_frac_a_mul_lat_qb[33]
    ex2_a_frac_mul_b_46_46 <= ex2_frac_a_mul_lat_qb[36]
    ex2_a_frac_mul_b_47_47 <= ex2_frac_a_mul_lat_qb[39]
    ex2_a_frac_mul_b_48_48 <= ex2_frac_a_mul_lat_qb[42]
    ex2_a_frac_mul_b_49_49 <= ex2_frac_a_mul_lat_qb[45]
    ex2_a_frac_mul_b_50_50 <= ex2_frac_a_mul_lat_qb[48]
    ex2_a_frac_mul_b_51_51 <= ex2_frac_a_mul_lat_qb[51]
    ex2_a_frac_mul_b_52_52 <= ex2_frac_a_mul_lat_qb[54]
    ex2_a_frac_mul_b <= cat(
      ex2_a_frac_mul_b_52_52, ex2_a_frac_mul_b_51_51, ex2_a_frac_mul_b_50_50, ex2_a_frac_mul_b_49_49,
      ex2_a_frac_mul_b_48_48, ex2_a_frac_mul_b_47_47, ex2_a_frac_mul_b_46_46, ex2_a_frac_mul_b_45_45,
      ex2_a_frac_mul_b_44_44, ex2_a_frac_mul_b_43_43, ex2_a_frac_mul_b_42_42, ex2_a_frac_mul_b_41_41,
      ex2_a_frac_mul_b_40_40, ex2_a_frac_mul_b_39_39, ex2_a_frac_mul_b_38_38, ex2_a_frac_mul_b_37_37,
      ex2_a_frac_mul_b_36_36, ex2_a_frac_mul_b_35_35, ex2_a_frac_mul_b_34_34, ex2_a_frac_mul_b_33_33,
      ex2_a_frac_mul_b_32_32, ex2_a_frac_mul_b_31_31, ex2_a_frac_mul_b_30_30, ex2_a_frac_mul_b_29_29,
      ex2_a_frac_mul_b_28_28, ex2_a_frac_mul_b_27_27, ex2_a_frac_mul_b_26_26, ex2_a_frac_mul_b_25_25,
      ex2_a_frac_mul_b_24_24, ex2_a_frac_mul_b_23_23, ex2_a_frac_mul_b_22_22, ex2_a_frac_mul_b_21_21,
      ex2_a_frac_mul_b_20_20, ex2_a_frac_mul_b_19_19, ex2_a_frac_mul_b_18_18, ex2_a_frac_mul_b_17_17,
      ex2_a_frac_mul_b_16_16, ex2_a_frac_mul_b_15_15, ex2_a_frac_mul_b_14_14, ex2_a_frac_mul_b_13_13,
      ex2_a_frac_mul_b_12_12, ex2_a_frac_mul_b_11_11, ex2_a_frac_mul_b_10_10, ex2_a_frac_mul_b_9_9,
      ex2_a_frac_mul_b_8_8, ex2_a_frac_mul_b_7_7, ex2_a_frac_mul_b_6_6, ex2_a_frac_mul_b_5_5,
      ex2_a_frac_mul_b_4_4, ex2_a_frac_mul_b_3_3, ex2_a_frac_mul_b_2_2, ex2_a_frac_mul_b_1_1,
      ex2_a_frac_mul_b_0_0
    )
  end
end
