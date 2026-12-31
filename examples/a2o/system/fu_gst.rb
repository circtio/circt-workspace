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
# //==###  FU_GST.VHDL                                                #########
# //==###  side pipe for graphics estimates                            #########
# //==###  flogefp, fexptefp                                           #########
# //==###                                                              #########
# //==##########################################################################

# dev/verilog/work/fu_gst.v:38 (fixed configuration)
class FuGst < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_gst"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr, width: 4
  input :mpw1_b, width: 4
  input :mpw2_b, width: 2
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_gst_si
  output :f_gst_so
  input :ex1_act
  input :f_fmt_ex2_b_sign_gst
  input :f_fmt_ex2_b_expo_gst_b, width: 13
  input :f_fmt_ex2_b_frac_gst, width: 19
  input :f_pic_ex2_floges
  input :f_pic_ex2_fexptes
  output :f_gst_ex6_logexp_v
  output :f_gst_ex6_logexp_sign
  output :f_gst_ex6_logexp_exp, width: 11
  output :f_gst_ex6_logexp_fract, width: 20

  wire :sg_0
  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :ex3_gst_ctrl_lat_scout, width: 2
  wire :ex3_gst_ctrl_lat_scin, width: 2
  wire :ex4_gst_ctrl_lat_scout, width: 2
  wire :ex4_gst_ctrl_lat_scin, width: 2
  wire :ex5_gst_ctrl_lat_scout, width: 4
  wire :ex5_gst_ctrl_lat_scin, width: 4
  wire :ex6_gst_ctrl_lat_scout, width: 2
  wire :ex6_gst_ctrl_lat_scin, width: 2
  wire :ex3_gst_stage_lat_scout, width: 33
  wire :ex3_gst_stage_lat_scin, width: 33
  wire :ex4_gst_stage_lat_scout, width: 20
  wire :ex4_gst_stage_lat_scin, width: 20
  wire :ex5_gst_stage_lat_scout, width: 24
  wire :ex5_gst_stage_lat_scin, width: 24
  wire :ex6_gst_stage_lat_scout, width: 32
  wire :ex6_gst_stage_lat_scin, width: 32
  wire :ex5_log_dp_bias, width: 11
  wire :ex5_logof1_specialcase
  wire :ex4_logof1_specialcase
  wire :ex5_signbit_din
  wire :ex6_signbit
  wire :ex5_log_signbit
  wire :f1
  wire :f2
  wire :f3
  wire :f4
  wire :f5
  wire :f6
  wire :f7
  wire :f8
  wire :f9
  wire :f10
  wire :s1
  wire :s2
  wire :s3
  wire :c4
  wire :c5
  wire :c6
  wire :c7
  wire :a4
  wire :a5
  wire :a6
  wire :a7
  wire :a8
  wire :a9
  wire :a10
  wire :a11
  wire :ex3_f, width: 11
  wire :ex3_a, width: 8
  wire :ex3_c, width: 8
  wire :ex3_log_fsum, width: 4
  wire :ex3_log_fcarryin, width: 4
  wire :ex3_b_sign
  wire :ex3_b_biased_13exp, width: 13
  wire :ex3_b_biased_11exp, width: 11
  wire :ex3_b_ubexp_sum, width: 11
  wire :ex3_b_ubexp_cout, width: 10
  wire :ex3_b_ubexp, width: 11
  wire :ex3_b_fract, width: 19
  wire :f_fmt_ex2_b_expo_gst, width: 13
  wire :ex2_floges
  wire :ex2_fexptes
  wire :ex3_floges
  wire :ex3_fexptes
  wire :ex4_floges
  wire :ex4_fexptes
  wire :ex5_floges
  wire :ex5_fexptes
  wire :ex6_floges
  wire :ex6_fexptes
  wire :ex3_log_a_addend_b, width: 11
  wire :ex3_log_b_addend_b, width: 11
  wire :ex4_mantissa, width: 19
  wire :ex5_mantissa, width: 19
  wire :ex4_mantissa_precomp, width: 19
  wire :ex4_mantissa_precomp_b, width: 19
  wire :ex3_log_mantissa_precomp, width: 19
  wire :ex4_mantissa_neg, width: 19
  wire :ex3_mantissa_din, width: 19
  wire :ex3_shamt, width: 5
  wire :ex4_shamt, width: 5
  wire :ex5_shamt, width: 5
  wire :ex4_negate
  wire :ex5_negate
  wire :ex4_b_sign
  wire :ex3_mantissa_shlev0, width: 20
  wire :ex3_mantissa_shlev1, width: 23
  wire :ex3_mantissa_shlev2, width: 35
  wire :ex3_mantissa_shlev3, width: 51
  wire :ex3_pow_int, width: 8
  wire :ex3_pow_frac, width: 11
  wire :ex5_mantissa_shlev0, width: 19
  wire :ex5_mantissa_shlev1, width: 22
  wire :ex5_mantissa_shlev2, width: 34
  wire :ex5_mantissa_shlev3, width: 50
  wire :ex5_exponent_a_addend_b, width: 11
  wire :ex5_exponent_b_addend_b, width: 11
  wire :ex5_log_a_addend_b, width: 11
  wire :ex5_log_b_addend_b, width: 11
  wire :ex5_pow_a_addend_b, width: 11
  wire :ex5_pow_b_addend_b, width: 11
  wire :ex5_biased_exponent_result, width: 11
  wire :ex6_biased_exponent_result, width: 11
  wire :ex5_log_mantissa_postsh, width: 19
  wire :ex5_log_fract, width: 19
  wire :ex5_pow_fract, width: 11
  wire :ex5_pow_fract_b, width: 11
  wire :ex5_fract_din, width: 20
  wire :ex6_fract, width: 20
  wire :l1_enc00
  wire :l1_enc01
  wire :l1_enc10
  wire :l1_enc11
  wire :l2_enc00
  wire :l2_enc01
  wire :l2_enc10
  wire :l2_enc11
  wire :l3_enc00
  wire :l3_enc01
  wire :l1_e00
  wire :l1_e01
  wire :l1_e10
  wire :l1_e11
  wire :l2_e00
  wire :l2_e01
  wire :l2_e10
  wire :l2_e11
  wire :l3_e00
  wire :l3_e01
  wire :ex5_f, width: 11
  wire :ex5_f_b, width: 11
  wire :eb1
  wire :eb2
  wire :eb3
  wire :eb4
  wire :eb5
  wire :eb6
  wire :eb7
  wire :eb8
  wire :eb9
  wire :eb10
  wire :ea4
  wire :ea5
  wire :ea6
  wire :ea7
  wire :ea8
  wire :ea9
  wire :ea10
  wire :ea11
  wire :ec4
  wire :ec5
  wire :ec6
  wire :ec7
  wire :es1
  wire :es2
  wire :es3
  wire :ex5_ea, width: 8
  wire :ex5_ec, width: 8
  wire :ex5_addend1, width: 11
  wire :ex5_addend2, width: 11
  wire :ex5_addend3, width: 11
  wire :ex5_fsum, width: 11
  wire :ex5_fcarryin, width: 11
  wire :ex5_powf_a_addend_b, width: 11
  wire :ex5_powf_b_addend_b, width: 11
  wire :zeros, width: 16
  wire :ex3_powsh_no_sat_lft
  wire :ex3_powsh_no_sat_rgt
  wire :ex2_act
  wire :ex3_act
  wire :ex4_act
  wire :ex5_act
  wire :act_so, width: 8
  wire :act_si, width: 8
  wire :act_spare_unused, width: 4
  wire :unused
  wire :ex3_ube_g2_b, width: 10
  wire :ex3_ube_g4, width: 10
  wire :ex3_ube_g8_b, width: 10
  wire :s2_0
  wire :s2_1
  wire :s3_0
  wire :s3_1
  wire :sx
  wire :s7_if_s1
  wire :s7_if_s20
  wire :s7_if_s30
  wire :s7_if_sx
  wire :s7_if_s31
  wire :s7_if_s21
  wire :c6_if_s1
  wire :c6_if_s20
  wire :c6_if_s30
  wire :c6_if_sx
  wire :c6_if_s31
  wire :c6_if_s21
  wire :s6_if_s1
  wire :s6_if_s20
  wire :s6_if_s30
  wire :s6_if_sx
  wire :s6_if_s31
  wire :s6_if_s21
  wire :c5_if_s1
  wire :c5_if_s20
  wire :c5_if_s30
  wire :c5_if_sx
  wire :c5_if_s31
  wire :c5_if_s21
  wire :s5_if_s1
  wire :s5_if_s20
  wire :s5_if_s30
  wire :s5_if_sx
  wire :s5_if_s31
  wire :s5_if_s21
  wire :c4_if_s1
  wire :c4_if_s20
  wire :c4_if_s30
  wire :c4_if_sx
  wire :c4_if_s31
  wire :c4_if_s21
  wire :s4_if_s1
  wire :s4_if_s20
  wire :s4_if_s30
  wire :s4_if_sx
  wire :s4_if_s31
  wire :s4_if_s21
  wire :c3_if_s1
  wire :c3_if_s20
  wire :c3_if_s30
  wire :c3_if_sx
  wire :c3_if_s31
  wire :c3_if_s21
  wire :es4_if_s1
  wire :es4_if_s20
  wire :es4_if_s30
  wire :es4_if_sx
  wire :es4_if_s31
  wire :es4_if_s21
  wire :ec3_if_s1
  wire :ec3_if_s20
  wire :ec3_if_s30
  wire :ec3_if_sx
  wire :ec3_if_s31
  wire :ec3_if_s21
  wire :es5_if_s1
  wire :es5_if_s20
  wire :es5_if_s30
  wire :es5_if_sx
  wire :es5_if_s31
  wire :es5_if_s21
  wire :ec4_if_s1
  wire :ec4_if_s20
  wire :ec4_if_s30
  wire :ec4_if_sx
  wire :ec4_if_s31
  wire :ec4_if_s21
  wire :es6_if_s1
  wire :es6_if_s20
  wire :es6_if_s30
  wire :es6_if_sx
  wire :es6_if_s31
  wire :es6_if_s21
  wire :ec5_if_s1
  wire :ec5_if_s20
  wire :ec5_if_s30
  wire :ec5_if_sx
  wire :ec5_if_s31
  wire :ec5_if_s21
  wire :es7_if_s1
  wire :es7_if_s20
  wire :es7_if_s30
  wire :es7_if_sx
  wire :es7_if_s31
  wire :es7_if_s21
  wire :ec6_if_s1
  wire :ec6_if_s20
  wire :ec6_if_s30
  wire :ec6_if_sx
  wire :ec6_if_s31
  wire :ec6_if_s21
  wire :es2_0
  wire :es2_1
  wire :esx
  wire :es3_0
  wire :es3_1
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_mpw2_b
  wire :act_lat_din, width: 8
  wire :act_lat_dout, width: 8
  wire :ex3_gst_ctrl_lat_d_mode
  wire :ex3_gst_ctrl_lat_delay_lclkr
  wire :ex3_gst_ctrl_lat_mpw1_b
  wire :ex3_gst_ctrl_lat_mpw2_b
  wire :ex3_gst_ctrl_lat_din, width: 2
  wire :ex3_gst_ctrl_lat_dout, width: 2
  wire :ex3_gst_stage_lat_d_mode
  wire :ex3_gst_stage_lat_delay_lclkr
  wire :ex3_gst_stage_lat_mpw1_b
  wire :ex3_gst_stage_lat_mpw2_b
  wire :ex3_gst_stage_lat_din, width: 33
  wire :ex3_gst_stage_lat_dout, width: 33
  wire :ex3_logadd11_s0, width: 11
  wire :ex4_gst_ctrl_lat_d_mode
  wire :ex4_gst_ctrl_lat_delay_lclkr
  wire :ex4_gst_ctrl_lat_mpw1_b
  wire :ex4_gst_ctrl_lat_mpw2_b
  wire :ex4_gst_ctrl_lat_din, width: 2
  wire :ex4_gst_ctrl_lat_dout, width: 2
  wire :ex4_gst_stage_lat_d_mode
  wire :ex4_gst_stage_lat_delay_lclkr
  wire :ex4_gst_stage_lat_mpw1_b
  wire :ex4_gst_stage_lat_mpw2_b
  wire :ex4_gst_stage_lat_din, width: 20
  wire :ex4_gst_stage_lat_dout, width: 20
  wire :ex4_log_inc_o, width: 19
  wire :ex4_log_loa_shamt, width: 5
  wire :ex5_gst_ctrl_lat_d_mode
  wire :ex5_gst_ctrl_lat_delay_lclkr
  wire :ex5_gst_ctrl_lat_mpw1_b
  wire :ex5_gst_ctrl_lat_mpw2_b
  wire :ex5_gst_ctrl_lat_din, width: 4
  wire :ex5_gst_ctrl_lat_dout, width: 4
  wire :ex5_gst_stage_lat_d_mode
  wire :ex5_gst_stage_lat_delay_lclkr
  wire :ex5_gst_stage_lat_mpw1_b
  wire :ex5_gst_stage_lat_mpw2_b
  wire :ex5_gst_stage_lat_din, width: 24
  wire :ex5_gst_stage_lat_dout, width: 24
  wire :ex6_gst_ctrl_lat_d_mode
  wire :ex6_gst_ctrl_lat_delay_lclkr
  wire :ex6_gst_ctrl_lat_mpw1_b
  wire :ex6_gst_ctrl_lat_mpw2_b
  wire :ex6_gst_ctrl_lat_din, width: 2
  wire :ex6_gst_ctrl_lat_dout, width: 2
  wire :ex6_gst_stage_lat_d_mode
  wire :ex6_gst_stage_lat_delay_lclkr
  wire :ex6_gst_stage_lat_mpw1_b
  wire :ex6_gst_stage_lat_mpw2_b
  wire :ex6_gst_stage_lat_din, width: 32
  wire :ex6_gst_stage_lat_dout, width: 32
  wire :ex3_log_fsum_0_0
  wire :ex3_log_fsum_1_1
  wire :ex3_log_fsum_2_2
  wire :ex3_log_fsum_3_3
  wire :ex3_log_fcarryin_0_0
  wire :ex3_log_fcarryin_1_1
  wire :ex3_log_fcarryin_2_2
  wire :ex3_log_fcarryin_3_3
  wire :ex3_log_a_addend_b_0_0
  wire :ex3_log_a_addend_b_1_1
  wire :ex3_log_a_addend_b_2_2
  wire :ex3_log_a_addend_b_3_3
  wire :ex3_log_a_addend_b_4_4
  wire :ex3_log_a_addend_b_5_5
  wire :ex3_log_a_addend_b_6_6
  wire :ex3_log_a_addend_b_7_7
  wire :ex3_log_a_addend_b_8_8
  wire :ex3_log_a_addend_b_9_9
  wire :ex3_log_a_addend_b_10_10
  wire :ex3_log_b_addend_b_0_0
  wire :ex3_log_b_addend_b_1_1
  wire :ex3_log_b_addend_b_2_2
  wire :ex3_log_b_addend_b_3_3
  wire :ex3_log_b_addend_b_5_5
  wire :ex3_log_b_addend_b_6_6
  wire :ex3_log_b_addend_b_7_7
  wire :ex3_log_b_addend_b_8_8
  wire :ex3_b_ubexp_sum_0_0
  wire :ex3_b_ubexp_sum_9_1, width: 9
  wire :ex3_b_ubexp_sum_10_10
  wire :ex3_ube_g2_b_0_0
  wire :ex3_ube_g2_b_1_1
  wire :ex3_ube_g2_b_2_2
  wire :ex3_ube_g2_b_3_3
  wire :ex3_ube_g2_b_4_4
  wire :ex3_ube_g2_b_5_5
  wire :ex3_ube_g2_b_6_6
  wire :ex3_ube_g2_b_7_7
  wire :ex3_ube_g2_b_8_8
  wire :ex3_ube_g2_b_9_9
  wire :ex3_ube_g4_0_0
  wire :ex3_ube_g4_1_1
  wire :ex3_ube_g4_2_2
  wire :ex3_ube_g4_3_3
  wire :ex3_ube_g4_4_4
  wire :ex3_ube_g4_5_5
  wire :ex3_ube_g4_6_6
  wire :ex3_ube_g4_7_7
  wire :ex3_ube_g4_8_8
  wire :ex3_ube_g4_9_9
  wire :ex3_ube_g8_b_0_0
  wire :ex3_ube_g8_b_1_1
  wire :ex3_ube_g8_b_2_2
  wire :ex3_ube_g8_b_3_3
  wire :ex3_ube_g8_b_4_4
  wire :ex3_ube_g8_b_5_5
  wire :ex3_ube_g8_b_6_6
  wire :ex3_ube_g8_b_7_7
  wire :ex3_ube_g8_b_8_8
  wire :ex3_ube_g8_b_9_9
  wire :ex3_b_ubexp_cout_0_0
  wire :ex3_b_ubexp_cout_1_1
  wire :ex3_b_ubexp_cout_2_2
  wire :ex3_b_ubexp_cout_3_3
  wire :ex3_b_ubexp_cout_4_4
  wire :ex3_b_ubexp_cout_5_5
  wire :ex3_b_ubexp_cout_6_6
  wire :ex3_b_ubexp_cout_7_7
  wire :ex3_b_ubexp_cout_8_8
  wire :ex3_b_ubexp_cout_9_9
  wire :ex3_b_ubexp_0_0
  wire :ex3_b_ubexp_10_1, width: 10
  wire :ex3_log_mantissa_precomp_18_11, width: 8
  wire :ex5_fsum_0_0
  wire :ex5_fsum_1_1
  wire :ex5_fsum_2_2
  wire :ex5_fsum_3_3
  wire :ex5_fsum_4_4
  wire :ex5_fsum_5_5
  wire :ex5_fsum_6_6
  wire :ex5_fsum_7_7
  wire :ex5_fsum_8_8
  wire :ex5_fsum_9_9
  wire :ex5_fsum_10_10
  wire :ex5_fcarryin_5_5
  wire :ex5_fcarryin_6_6
  wire :ex5_fcarryin_7_7
  wire :ex5_fcarryin_8_8
  wire :act_spare_unused_0_0
  wire :act_spare_unused_1_1
  wire :act_spare_unused_2_2
  wire :act_spare_unused_3_3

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

  instance :ex3_gst_ctrl_lat, TriRlmregP420
  port :vdd => [:ex3_gst_ctrl_lat, :vd]
  port :gnd => [:ex3_gst_ctrl_lat, :gd]
  port :clk => [:ex3_gst_ctrl_lat, :clk]
  port :rst => [:ex3_gst_ctrl_lat, :rst]
  port :ex2_act => [:ex3_gst_ctrl_lat, :act]
  port :force_t => [:ex3_gst_ctrl_lat, :force_t]
  port :thold_0_b => [:ex3_gst_ctrl_lat, :thold_b]
  port :ex3_gst_ctrl_lat_d_mode => [:ex3_gst_ctrl_lat, :d_mode]
  port :sg_0 => [:ex3_gst_ctrl_lat, :sg]
  port :ex3_gst_ctrl_lat_delay_lclkr => [:ex3_gst_ctrl_lat, :delay_lclkr]
  port :ex3_gst_ctrl_lat_mpw1_b => [:ex3_gst_ctrl_lat, :mpw1_b]
  port :ex3_gst_ctrl_lat_mpw2_b => [:ex3_gst_ctrl_lat, :mpw2_b]
  port :ex3_gst_ctrl_lat_scin => [:ex3_gst_ctrl_lat, :scin]
  port :ex3_gst_ctrl_lat_din => [:ex3_gst_ctrl_lat, :din]
  port [:ex3_gst_ctrl_lat, :scout] => :ex3_gst_ctrl_lat_scout
  port [:ex3_gst_ctrl_lat, :dout] => :ex3_gst_ctrl_lat_dout

  instance :ex3_gst_stage_lat, TriRlmregP421
  port :vdd => [:ex3_gst_stage_lat, :vd]
  port :gnd => [:ex3_gst_stage_lat, :gd]
  port :clk => [:ex3_gst_stage_lat, :clk]
  port :rst => [:ex3_gst_stage_lat, :rst]
  port :ex2_act => [:ex3_gst_stage_lat, :act]
  port :force_t => [:ex3_gst_stage_lat, :force_t]
  port :thold_0_b => [:ex3_gst_stage_lat, :thold_b]
  port :ex3_gst_stage_lat_d_mode => [:ex3_gst_stage_lat, :d_mode]
  port :sg_0 => [:ex3_gst_stage_lat, :sg]
  port :ex3_gst_stage_lat_delay_lclkr => [:ex3_gst_stage_lat, :delay_lclkr]
  port :ex3_gst_stage_lat_mpw1_b => [:ex3_gst_stage_lat, :mpw1_b]
  port :ex3_gst_stage_lat_mpw2_b => [:ex3_gst_stage_lat, :mpw2_b]
  port :ex3_gst_stage_lat_scin => [:ex3_gst_stage_lat, :scin]
  port :ex3_gst_stage_lat_din => [:ex3_gst_stage_lat, :din]
  port [:ex3_gst_stage_lat, :scout] => :ex3_gst_stage_lat_scout
  port [:ex3_gst_stage_lat, :dout] => :ex3_gst_stage_lat_dout

  instance :ex3_logadd11, FuGstAdd11
  port :ex3_log_a_addend_b => [:ex3_logadd11, :a_b]
  port :ex3_log_b_addend_b => [:ex3_logadd11, :b_b]
  port [:ex3_logadd11, :s0] => :ex3_logadd11_s0

  instance :ex4_gst_ctrl_lat, TriRlmregP420
  port :vdd => [:ex4_gst_ctrl_lat, :vd]
  port :gnd => [:ex4_gst_ctrl_lat, :gd]
  port :clk => [:ex4_gst_ctrl_lat, :clk]
  port :rst => [:ex4_gst_ctrl_lat, :rst]
  port :ex3_act => [:ex4_gst_ctrl_lat, :act]
  port :force_t => [:ex4_gst_ctrl_lat, :force_t]
  port :thold_0_b => [:ex4_gst_ctrl_lat, :thold_b]
  port :ex4_gst_ctrl_lat_d_mode => [:ex4_gst_ctrl_lat, :d_mode]
  port :sg_0 => [:ex4_gst_ctrl_lat, :sg]
  port :ex4_gst_ctrl_lat_delay_lclkr => [:ex4_gst_ctrl_lat, :delay_lclkr]
  port :ex4_gst_ctrl_lat_mpw1_b => [:ex4_gst_ctrl_lat, :mpw1_b]
  port :ex4_gst_ctrl_lat_mpw2_b => [:ex4_gst_ctrl_lat, :mpw2_b]
  port :ex4_gst_ctrl_lat_scin => [:ex4_gst_ctrl_lat, :scin]
  port :ex4_gst_ctrl_lat_din => [:ex4_gst_ctrl_lat, :din]
  port [:ex4_gst_ctrl_lat, :scout] => :ex4_gst_ctrl_lat_scout
  port [:ex4_gst_ctrl_lat, :dout] => :ex4_gst_ctrl_lat_dout

  instance :ex4_gst_stage_lat, TriRlmregP121
  port :vdd => [:ex4_gst_stage_lat, :vd]
  port :gnd => [:ex4_gst_stage_lat, :gd]
  port :clk => [:ex4_gst_stage_lat, :clk]
  port :rst => [:ex4_gst_stage_lat, :rst]
  port :ex3_act => [:ex4_gst_stage_lat, :act]
  port :force_t => [:ex4_gst_stage_lat, :force_t]
  port :thold_0_b => [:ex4_gst_stage_lat, :thold_b]
  port :ex4_gst_stage_lat_d_mode => [:ex4_gst_stage_lat, :d_mode]
  port :sg_0 => [:ex4_gst_stage_lat, :sg]
  port :ex4_gst_stage_lat_delay_lclkr => [:ex4_gst_stage_lat, :delay_lclkr]
  port :ex4_gst_stage_lat_mpw1_b => [:ex4_gst_stage_lat, :mpw1_b]
  port :ex4_gst_stage_lat_mpw2_b => [:ex4_gst_stage_lat, :mpw2_b]
  port :ex4_gst_stage_lat_scin => [:ex4_gst_stage_lat, :scin]
  port :ex4_gst_stage_lat_din => [:ex4_gst_stage_lat, :din]
  port [:ex4_gst_stage_lat, :scout] => :ex4_gst_stage_lat_scout
  port [:ex4_gst_stage_lat, :dout] => :ex4_gst_stage_lat_dout

  instance :ex4_log_inc, FuGstInc19
  port :ex4_mantissa_precomp_b => [:ex4_log_inc, :a]
  port [:ex4_log_inc, :o] => :ex4_log_inc_o

  instance :ex4_log_loa, FuGstLoa
  port :ex4_mantissa => [:ex4_log_loa, :a]
  port [:ex4_log_loa, :shamt] => :ex4_log_loa_shamt

  instance :ex5_gst_ctrl_lat, TriRlmregP125
  port :vdd => [:ex5_gst_ctrl_lat, :vd]
  port :gnd => [:ex5_gst_ctrl_lat, :gd]
  port :clk => [:ex5_gst_ctrl_lat, :clk]
  port :rst => [:ex5_gst_ctrl_lat, :rst]
  port :ex4_act => [:ex5_gst_ctrl_lat, :act]
  port :force_t => [:ex5_gst_ctrl_lat, :force_t]
  port :thold_0_b => [:ex5_gst_ctrl_lat, :thold_b]
  port :ex5_gst_ctrl_lat_d_mode => [:ex5_gst_ctrl_lat, :d_mode]
  port :sg_0 => [:ex5_gst_ctrl_lat, :sg]
  port :ex5_gst_ctrl_lat_delay_lclkr => [:ex5_gst_ctrl_lat, :delay_lclkr]
  port :ex5_gst_ctrl_lat_mpw1_b => [:ex5_gst_ctrl_lat, :mpw1_b]
  port :ex5_gst_ctrl_lat_mpw2_b => [:ex5_gst_ctrl_lat, :mpw2_b]
  port :ex5_gst_ctrl_lat_scin => [:ex5_gst_ctrl_lat, :scin]
  port :ex5_gst_ctrl_lat_din => [:ex5_gst_ctrl_lat, :din]
  port [:ex5_gst_ctrl_lat, :scout] => :ex5_gst_ctrl_lat_scout
  port [:ex5_gst_ctrl_lat, :dout] => :ex5_gst_ctrl_lat_dout

  instance :ex5_gst_stage_lat, TriRlmregP422
  port :vdd => [:ex5_gst_stage_lat, :vd]
  port :gnd => [:ex5_gst_stage_lat, :gd]
  port :clk => [:ex5_gst_stage_lat, :clk]
  port :rst => [:ex5_gst_stage_lat, :rst]
  port :ex4_act => [:ex5_gst_stage_lat, :act]
  port :force_t => [:ex5_gst_stage_lat, :force_t]
  port :thold_0_b => [:ex5_gst_stage_lat, :thold_b]
  port :ex5_gst_stage_lat_d_mode => [:ex5_gst_stage_lat, :d_mode]
  port :sg_0 => [:ex5_gst_stage_lat, :sg]
  port :ex5_gst_stage_lat_delay_lclkr => [:ex5_gst_stage_lat, :delay_lclkr]
  port :ex5_gst_stage_lat_mpw1_b => [:ex5_gst_stage_lat, :mpw1_b]
  port :ex5_gst_stage_lat_mpw2_b => [:ex5_gst_stage_lat, :mpw2_b]
  port :ex5_gst_stage_lat_scin => [:ex5_gst_stage_lat, :scin]
  port :ex5_gst_stage_lat_din => [:ex5_gst_stage_lat, :din]
  port [:ex5_gst_stage_lat, :scout] => :ex5_gst_stage_lat_scout
  port [:ex5_gst_stage_lat, :dout] => :ex5_gst_stage_lat_dout

  instance :ex5_powfractadd11, FuGstAdd11
  port :ex5_powf_a_addend_b => [:ex5_powfractadd11, :a_b]
  port :ex5_powf_b_addend_b => [:ex5_powfractadd11, :b_b]
  port [:ex5_powfractadd11, :s0] => :ex5_pow_fract_b

  instance :ex5_explogadd11, FuGstAdd11
  port :ex5_exponent_a_addend_b => [:ex5_explogadd11, :a_b]
  port :ex5_exponent_b_addend_b => [:ex5_explogadd11, :b_b]
  port [:ex5_explogadd11, :s0] => :ex5_biased_exponent_result

  instance :ex6_gst_ctrl_lat, TriRlmregP420
  port :vdd => [:ex6_gst_ctrl_lat, :vd]
  port :gnd => [:ex6_gst_ctrl_lat, :gd]
  port :clk => [:ex6_gst_ctrl_lat, :clk]
  port :rst => [:ex6_gst_ctrl_lat, :rst]
  port :ex5_act => [:ex6_gst_ctrl_lat, :act]
  port :force_t => [:ex6_gst_ctrl_lat, :force_t]
  port :thold_0_b => [:ex6_gst_ctrl_lat, :thold_b]
  port :ex6_gst_ctrl_lat_d_mode => [:ex6_gst_ctrl_lat, :d_mode]
  port :sg_0 => [:ex6_gst_ctrl_lat, :sg]
  port :ex6_gst_ctrl_lat_delay_lclkr => [:ex6_gst_ctrl_lat, :delay_lclkr]
  port :ex6_gst_ctrl_lat_mpw1_b => [:ex6_gst_ctrl_lat, :mpw1_b]
  port :ex6_gst_ctrl_lat_mpw2_b => [:ex6_gst_ctrl_lat, :mpw2_b]
  port :ex6_gst_ctrl_lat_scin => [:ex6_gst_ctrl_lat, :scin]
  port :ex6_gst_ctrl_lat_din => [:ex6_gst_ctrl_lat, :din]
  port [:ex6_gst_ctrl_lat, :scout] => :ex6_gst_ctrl_lat_scout
  port [:ex6_gst_ctrl_lat, :dout] => :ex6_gst_ctrl_lat_dout

  instance :ex6_gst_stage_lat, TriRlmregP124
  port :vdd => [:ex6_gst_stage_lat, :vd]
  port :gnd => [:ex6_gst_stage_lat, :gd]
  port :clk => [:ex6_gst_stage_lat, :clk]
  port :rst => [:ex6_gst_stage_lat, :rst]
  port :ex5_act => [:ex6_gst_stage_lat, :act]
  port :force_t => [:ex6_gst_stage_lat, :force_t]
  port :thold_0_b => [:ex6_gst_stage_lat, :thold_b]
  port :ex6_gst_stage_lat_d_mode => [:ex6_gst_stage_lat, :d_mode]
  port :sg_0 => [:ex6_gst_stage_lat, :sg]
  port :ex6_gst_stage_lat_delay_lclkr => [:ex6_gst_stage_lat, :delay_lclkr]
  port :ex6_gst_stage_lat_mpw1_b => [:ex6_gst_stage_lat, :mpw1_b]
  port :ex6_gst_stage_lat_mpw2_b => [:ex6_gst_stage_lat, :mpw2_b]
  port :ex6_gst_stage_lat_scin => [:ex6_gst_stage_lat, :scin]
  port :ex6_gst_stage_lat_din => [:ex6_gst_stage_lat, :din]
  port [:ex6_gst_stage_lat, :scout] => :ex6_gst_stage_lat_scout
  port [:ex6_gst_stage_lat, :dout] => :ex6_gst_stage_lat_dout

  behavior do
    _unused_1 = ((ex3_b_biased_13exp[12] | ex3_b_biased_13exp[11]) | (ex3_b_ubexp_sum_9_1[8] ^ ex3_b_ubexp_cout_8_8))
    _unused_2 = (((_unused_1 | (ex3_b_ubexp_sum_9_1[7] ^ ex3_b_ubexp_cout_7_7)) | ex3_mantissa_shlev3[50]) | ex3_mantissa_shlev3[49])
    _unused_3 = ((((_unused_2 | ex3_mantissa_shlev3[48]) | ex3_mantissa_shlev3[47]) | ex3_mantissa_shlev3[46]) | ex3_mantissa_shlev3[45])
    _unused_4 = ((((_unused_3 | ex3_mantissa_shlev3[44]) | ex3_mantissa_shlev3[43]) | ex3_mantissa_shlev3[23]) | ex3_mantissa_shlev3[22])
    _unused_5 = ((((_unused_4 | ex3_mantissa_shlev3[21]) | ex3_mantissa_shlev3[20]) | ex3_mantissa_shlev3[19]) | ex3_mantissa_shlev3[18])
    _unused_6 = ((((_unused_5 | ex3_mantissa_shlev3[17]) | ex3_mantissa_shlev3[16]) | ex3_mantissa_shlev3[15]) | ex3_mantissa_shlev3[14])
    _unused_7 = ((((_unused_6 | ex3_mantissa_shlev3[13]) | ex3_mantissa_shlev3[12]) | ex3_mantissa_shlev3[11]) | ex3_mantissa_shlev3[10])
    _unused_8 = ((((_unused_7 | ex3_mantissa_shlev3[9]) | ex3_mantissa_shlev3[8]) | ex3_mantissa_shlev3[7]) | ex3_mantissa_shlev3[6])
    _unused_9 = ((((_unused_8 | ex3_mantissa_shlev3[5]) | ex3_mantissa_shlev3[4]) | ex3_mantissa_shlev3[3]) | ex3_mantissa_shlev3[2])
    _unused_10 = (((_unused_9 | ex3_mantissa_shlev3[1]) | ex3_mantissa_shlev3[0]) | reduce_or(ex5_mantissa_shlev3[49..19]))
    _unused_11 = ((((_unused_10 | reduce_or(cat(a4, a5, a6, a7))) | reduce_or(ex3_c)) | reduce_or(ex5_addend1)) | reduce_or(ex5_addend2))
    unused <= (((((_unused_11 | reduce_or(ex5_addend3)) | s2) | s3) | es2) | es3)
    zeros <= lit(0, width: 16)
    ex2_floges <= f_pic_ex2_floges
    ex2_fexptes <= f_pic_ex2_fexptes
    f_fmt_ex2_b_expo_gst <= (~f_fmt_ex2_b_expo_gst_b)
    ex3_f <= ex3_b_fract[18..8]
    f1 <= ex3_f[10]
    f2 <= ex3_f[9]
    f3 <= ex3_f[8]
    f4 <= ex3_f[7]
    f5 <= ex3_f[6]
    f6 <= ex3_f[5]
    f7 <= ex3_f[4]
    f8 <= ex3_f[3]
    f9 <= ex3_f[2]
    f10 <= ex3_f[1]
    s1 <= ((((~f1) & (~f2)) & (~f3)) & (~f4))
    s2_0 <= (((((~f1) & (~f2)) & (~f3)) & f4) | ((((~f1) & (~f2)) & f3) & (~f4)))
    s3_0 <= (((((~f1) & (~f2)) & f3) & f4) | (((~f1) & f2) & (~f3)))
    sx <= ((((~f1) & f2) & f3) | (((f1 & (~f2)) & (~f3)) & (~f4)))
    s3_1 <= ((((f1 & (~f2)) & (~f3)) & f4) | ((f1 & (~f2)) & f3))
    s2_1 <= (f1 & f2)
    s2 <= (s2_0 | s2_1)
    s3 <= (s3_0 | s3_1)
    c4 <= sx
    c5 <= (s3_0 | s3_1)
    c6 <= (sx | s2_0)
    c7 <= (sx | s3_0)
    a4 <= (((s1 & f3) | (s2_0 & f2)) | (s2_1 & (~f2)))
    a5 <= (((((s1 & f4) | (s2_0 & f3)) | (s2_1 & (~f3))) | (s3_0 & f2)) | (s3_1 & (~f2)))
    a6 <= (((((s1 & f5) | (s2_0 & f4)) | (s2_1 & (~f4))) | (s3_0 & f3)) | (s3_1 & (~f3)))
    a7 <= (((((s1 & f6) | (s2_0 & f5)) | (s2_1 & (~f5))) | (s3_0 & f4)) | (s3_1 & (~f4)))
    a8 <= (((((s1 & f7) | (s2_0 & f6)) | (s2_1 & (~f6))) | (s3_0 & f5)) | (s3_1 & (~f5)))
    a9 <= (((((s1 & f8) | (s2_0 & f7)) | (s2_1 & (~f7))) | (s3_0 & f6)) | (s3_1 & (~f6)))
    a10 <= (((((s1 & f9) | (s2_0 & f8)) | (s2_1 & (~f8))) | (s3_0 & f7)) | (s3_1 & (~f7)))
    a11 <= (((((s1 & f10) | (s2_0 & f9)) | (s2_1 & (~f9))) | (s3_0 & f8)) | (s3_1 & (~f8)))
    ex3_a <= cat(a4, a5, a6, a7, a8, a9, a10, a11)
    ex3_c <= cat(c4, c5, c6, c7, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1))
    c3_if_s1 <= (f4 & f3)
    c3_if_s20 <= (f4 & f2)
    c3_if_s30 <= lit(0, width: 1)
    c3_if_sx <= f4
    c3_if_s31 <= lit(0, width: 1)
    c3_if_s21 <= (f4 & (~f2))
    s4_if_s1 <= (f4 ^ f3)
    s4_if_s20 <= (f4 ^ f2)
    s4_if_s30 <= f4
    s4_if_sx <= (~f4)
    s4_if_s31 <= f4
    s4_if_s21 <= (f4 ^ (~f2))
    c4_if_s1 <= (f5 & f4)
    c4_if_s20 <= (f5 & f3)
    c4_if_s30 <= (f5 | f2)
    c4_if_sx <= lit(0, width: 1)
    c4_if_s31 <= (f5 | (~f2))
    c4_if_s21 <= (f5 & (~f3))
    s5_if_s1 <= (f5 ^ f4)
    s5_if_s20 <= (f5 ^ f3)
    s5_if_s30 <= (f5 ^ (~f2))
    s5_if_sx <= f5
    s5_if_s31 <= (f5 ^ f2)
    s5_if_s21 <= (f5 ^ (~f3))
    c5_if_s1 <= (f6 & f5)
    c5_if_s20 <= (f6 | f4)
    c5_if_s30 <= (f6 & f3)
    c5_if_sx <= f6
    c5_if_s31 <= (f6 & (~f3))
    c5_if_s21 <= (f6 & (~f4))
    s6_if_s1 <= (f6 ^ f5)
    s6_if_s20 <= (f6 ^ (~f4))
    s6_if_s30 <= (f6 ^ f3)
    s6_if_sx <= (~f6)
    s6_if_s31 <= (f6 ^ (~f3))
    s6_if_s21 <= (f6 ^ (~f4))
    c6_if_s1 <= (f7 & f6)
    c6_if_s20 <= (f7 & f5)
    c6_if_s30 <= (f7 | f4)
    c6_if_sx <= f7
    c6_if_s31 <= (f7 & (~f4))
    c6_if_s21 <= (f7 & (~f5))
    s7_if_s1 <= (f7 ^ f6)
    s7_if_s20 <= (f7 ^ f5)
    s7_if_s30 <= (f7 ^ (~f4))
    s7_if_sx <= (~f7)
    s7_if_s31 <= (f7 ^ (~f4))
    s7_if_s21 <= (f7 ^ (~f5))
    ex3_b_biased_11exp <= ex3_b_biased_13exp[10..0]
    ex3_mantissa_shlev0 <= cat(lit(1, width: 1), ex3_b_fract)
    _ex3_shamt_12 = (ex3_b_ubexp_sum_9_1[2..0] ^ cat(ex3_b_ubexp_cout_2_2, ex3_b_ubexp_cout_1_1, ex3_b_ubexp_cout_0_0))
    ex3_shamt <= cat((ex3_b_ubexp_sum_10_10 ^ ex3_b_ubexp_cout_9_9), cat(_ex3_shamt_12, ex3_b_ubexp_0_0))
    _ex3_powsh_no_sat_lft_13 = ((~(ex3_b_ubexp_sum_9_1[8] ^ ex3_b_ubexp_cout_8_8)) & (~(ex3_b_ubexp_sum_9_1[7] ^ ex3_b_ubexp_cout_7_7)))
    _ex3_powsh_no_sat_lft_14 = ((_ex3_powsh_no_sat_lft_13 & (~(ex3_b_ubexp_sum_9_1[6] ^ ex3_b_ubexp_cout_6_6))) & (~(ex3_b_ubexp_sum_9_1[5] ^ ex3_b_ubexp_cout_5_5)))
    ex3_powsh_no_sat_lft <= ((_ex3_powsh_no_sat_lft_14 & (~(ex3_b_ubexp_sum_9_1[4] ^ ex3_b_ubexp_cout_4_4))) & (~(ex3_b_ubexp_sum_9_1[3] ^ ex3_b_ubexp_cout_3_3)))
    _ex3_powsh_no_sat_rgt_15 = ((ex3_b_ubexp_sum_9_1[8] ^ ex3_b_ubexp_cout_8_8) & (ex3_b_ubexp_sum_9_1[7] ^ ex3_b_ubexp_cout_7_7))
    _ex3_powsh_no_sat_rgt_16 = ((_ex3_powsh_no_sat_rgt_15 & (ex3_b_ubexp_sum_9_1[6] ^ ex3_b_ubexp_cout_6_6)) & (ex3_b_ubexp_sum_9_1[5] ^ ex3_b_ubexp_cout_5_5))
    ex3_powsh_no_sat_rgt <= ((_ex3_powsh_no_sat_rgt_16 & (ex3_b_ubexp_sum_9_1[4] ^ ex3_b_ubexp_cout_4_4)) & (ex3_b_ubexp_sum_9_1[3] ^ ex3_b_ubexp_cout_3_3))
    l1_e00 <= ((~(ex3_b_ubexp_sum_9_1[0] ^ ex3_b_ubexp_cout[0])) & (~ex3_b_ubexp_0_0))
    l1_e01 <= ((~(ex3_b_ubexp_sum_9_1[0] ^ ex3_b_ubexp_cout[0])) & ex3_b_ubexp_0_0)
    l1_e10 <= ((ex3_b_ubexp_sum_9_1[0] ^ ex3_b_ubexp_cout[0]) & (~ex3_b_ubexp_0_0))
    l1_e11 <= ((ex3_b_ubexp_sum_9_1[0] ^ ex3_b_ubexp_cout[0]) & ex3_b_ubexp_0_0)
    l2_e00 <= ((~(ex3_b_ubexp_sum_9_1[2] ^ ex3_b_ubexp_cout[2])) & (~(ex3_b_ubexp_sum_9_1[1] ^ ex3_b_ubexp_cout[1])))
    l2_e01 <= ((~(ex3_b_ubexp_sum_9_1[2] ^ ex3_b_ubexp_cout[2])) & (ex3_b_ubexp_sum_9_1[1] ^ ex3_b_ubexp_cout[1]))
    l2_e10 <= ((ex3_b_ubexp_sum_9_1[2] ^ ex3_b_ubexp_cout[2]) & (~(ex3_b_ubexp_sum_9_1[1] ^ ex3_b_ubexp_cout[1])))
    l2_e11 <= ((ex3_b_ubexp_sum_9_1[2] ^ ex3_b_ubexp_cout[2]) & (ex3_b_ubexp_sum_9_1[1] ^ ex3_b_ubexp_cout[1]))
    l3_e00 <= ((~(ex3_b_ubexp_sum_10_10 ^ ex3_b_ubexp_cout_9_9)) & ex3_powsh_no_sat_lft)
    l3_e01 <= ((ex3_b_ubexp_sum_10_10 ^ ex3_b_ubexp_cout_9_9) & ex3_powsh_no_sat_rgt)
    _ex3_mantissa_shlev1_17 = ((cat(zeros[15..13], ex3_mantissa_shlev0) & l1_e00.replicate(23)) | (cat(zeros[15..14], cat(ex3_mantissa_shlev0, zeros[15])) & l1_e01.replicate(23)))
    _ex3_mantissa_shlev1_18 = (_ex3_mantissa_shlev1_17 | (cat(zeros[15], cat(ex3_mantissa_shlev0, zeros[15..14])) & l1_e10.replicate(23)))
    ex3_mantissa_shlev1 <= (_ex3_mantissa_shlev1_18 | (cat(ex3_mantissa_shlev0, zeros[15..13]) & l1_e11.replicate(23)))
    _ex3_mantissa_shlev2_19 = ((cat(zeros[15..4], ex3_mantissa_shlev1) & l2_e00.replicate(35)) | (cat(zeros[15..8], cat(ex3_mantissa_shlev1, zeros[15..12])) & l2_e01.replicate(35)))
    _ex3_mantissa_shlev2_20 = (_ex3_mantissa_shlev2_19 | (cat(zeros[15..12], cat(ex3_mantissa_shlev1, zeros[15..8])) & l2_e10.replicate(35)))
    ex3_mantissa_shlev2 <= (_ex3_mantissa_shlev2_20 | (cat(ex3_mantissa_shlev1, zeros[15..4]) & l2_e11.replicate(35)))
    ex3_mantissa_shlev3 <= ((cat(ex3_mantissa_shlev2, zeros) & l3_e00.replicate(51)) | (cat(zeros, ex3_mantissa_shlev2) & l3_e01.replicate(51)))
    ex3_pow_int <= ex3_mantissa_shlev3[42..35]
    ex3_pow_frac <= ex3_mantissa_shlev3[34..24]
    ex3_mantissa_din <= ((cat(ex3_pow_int, ex3_pow_frac) & ex3_fexptes.replicate(19)) | (ex3_log_mantissa_precomp & ex3_floges.replicate(19)))
    ex4_mantissa_precomp_b <= (~ex4_mantissa_precomp)
    ex4_negate <= ((ex4_mantissa_precomp[18] & ex4_floges) | (ex4_fexptes & ex4_b_sign))
    ex4_mantissa <= ((ex4_mantissa_neg & ex4_negate.replicate(19)) | (ex4_mantissa_precomp & (~ex4_negate).replicate(19)))
    ex4_logof1_specialcase <= (~reduce_or(ex4_shamt))
    ex5_mantissa_shlev0 <= ex5_mantissa
    l1_enc00 <= ((~ex5_shamt[1]) & (~ex5_shamt[0]))
    l1_enc01 <= ((~ex5_shamt[1]) & ex5_shamt[0])
    l1_enc10 <= (ex5_shamt[1] & (~ex5_shamt[0]))
    l1_enc11 <= (ex5_shamt[1] & ex5_shamt[0])
    l2_enc00 <= ((~ex5_shamt[3]) & (~ex5_shamt[2]))
    l2_enc01 <= ((~ex5_shamt[3]) & ex5_shamt[2])
    l2_enc10 <= (ex5_shamt[3] & (~ex5_shamt[2]))
    l2_enc11 <= (ex5_shamt[3] & ex5_shamt[2])
    l3_enc00 <= (~ex5_shamt[4])
    l3_enc01 <= ex5_shamt[4]
    _ex5_mantissa_shlev1_21 = ((cat(zeros[15..13], ex5_mantissa_shlev0) & l1_enc00.replicate(22)) | (cat(zeros[15..14], cat(ex5_mantissa_shlev0, zeros[15])) & l1_enc01.replicate(22)))
    _ex5_mantissa_shlev1_22 = (_ex5_mantissa_shlev1_21 | (cat(zeros[15], cat(ex5_mantissa_shlev0, zeros[15..14])) & l1_enc10.replicate(22)))
    ex5_mantissa_shlev1 <= (_ex5_mantissa_shlev1_22 | (cat(ex5_mantissa_shlev0, zeros[15..13]) & l1_enc11.replicate(22)))
    _ex5_mantissa_shlev2_23 = ((cat(zeros[15..4], ex5_mantissa_shlev1) & l2_enc00.replicate(34)) | (cat(zeros[15..8], cat(ex5_mantissa_shlev1, zeros[15..12])) & l2_enc01.replicate(34)))
    _ex5_mantissa_shlev2_24 = (_ex5_mantissa_shlev2_23 | (cat(zeros[15..12], cat(ex5_mantissa_shlev1, zeros[15..8])) & l2_enc10.replicate(34)))
    ex5_mantissa_shlev2 <= (_ex5_mantissa_shlev2_24 | (cat(ex5_mantissa_shlev1, zeros[15..4]) & l2_enc11.replicate(34)))
    ex5_mantissa_shlev3 <= ((cat(zeros, ex5_mantissa_shlev2) & l3_enc00.replicate(50)) | (cat(ex5_mantissa_shlev2, zeros) & l3_enc01.replicate(50)))
    ex5_log_mantissa_postsh <= ex5_mantissa_shlev3[18..0]
    ex5_f <= ex5_mantissa[10..0]
    eb1 <= ex5_f[10]
    eb2 <= ex5_f[9]
    eb3 <= ex5_f[8]
    eb4 <= ex5_f[7]
    eb5 <= ex5_f[6]
    eb6 <= ex5_f[5]
    eb7 <= ex5_f[4]
    eb8 <= ex5_f[3]
    eb9 <= ex5_f[2]
    eb10 <= ex5_f[1]
    ex5_f_b <= (~ex5_f)
    es2_0 <= ((~eb1) & (~eb2))
    es3_0 <= ((((~eb1) & eb2) & (~eb3)) | ((((~eb1) & eb2) & eb3) & (~eb4)))
    esx <= (((((~eb1) & eb2) & eb3) & eb4) | ((eb1 & (~eb2)) & (~eb3)))
    es3_1 <= (((eb1 & (~eb2)) & eb3) | (((eb1 & eb2) & (~eb3)) & (~eb4)))
    es2_1 <= ((((eb1 & eb2) & (~eb3)) & eb4) | (((eb1 & eb2) & eb3) & (~eb4)))
    es1 <= (((eb1 & eb2) & eb3) & eb4)
    es2 <= (es2_0 | es2_1)
    es3 <= (es3_0 | es3_1)
    ec4 <= esx
    ec5 <= (es3_0 | es3_1)
    ec6 <= (esx | es2_1)
    ec7 <= (esx | es3_1)
    ec3_if_s20 <= ((~eb4) & eb2)
    ec3_if_s30 <= lit(0, width: 1)
    ec3_if_sx <= (~eb4)
    ec3_if_s31 <= lit(0, width: 1)
    ec3_if_s21 <= ((~eb4) & (~eb2))
    ec3_if_s1 <= ((~eb4) & (~eb3))
    es4_if_s20 <= ((~eb4) ^ eb2)
    es4_if_s30 <= (~eb4)
    es4_if_sx <= eb4
    es4_if_s31 <= (~eb4)
    es4_if_s21 <= ((~eb4) ^ (~eb2))
    es4_if_s1 <= ((~eb4) ^ (~eb3))
    ec4_if_s20 <= ((~eb5) & eb3)
    ec4_if_s30 <= ((~eb5) | eb2)
    ec4_if_sx <= lit(0, width: 1)
    ec4_if_s31 <= ((~eb5) | (~eb2))
    ec4_if_s21 <= ((~eb5) & (~eb3))
    ec4_if_s1 <= ((~eb5) & (~eb4))
    es5_if_s20 <= ((~eb5) ^ eb3)
    es5_if_s30 <= ((~eb5) ^ (~eb2))
    es5_if_sx <= (~eb5)
    es5_if_s31 <= ((~eb5) ^ eb2)
    es5_if_s21 <= ((~eb5) ^ (~eb3))
    es5_if_s1 <= ((~eb5) ^ (~eb4))
    ec5_if_s20 <= ((~eb6) & eb4)
    ec5_if_s30 <= ((~eb6) & eb3)
    ec5_if_sx <= (~eb6)
    ec5_if_s31 <= ((~eb6) & (~eb3))
    ec5_if_s21 <= ((~eb6) | (~eb4))
    ec5_if_s1 <= ((~eb6) & (~eb5))
    es6_if_s20 <= ((~eb6) ^ eb4)
    es6_if_s30 <= ((~eb6) ^ eb3)
    es6_if_sx <= eb6
    es6_if_s31 <= ((~eb6) ^ (~eb3))
    es6_if_s21 <= ((~eb6) ^ eb4)
    es6_if_s1 <= ((~eb6) ^ (~eb5))
    ec6_if_s20 <= ((~eb7) & eb5)
    ec6_if_s30 <= ((~eb7) & eb4)
    ec6_if_sx <= (~eb7)
    ec6_if_s31 <= ((~eb7) | (~eb4))
    ec6_if_s21 <= ((~eb7) & (~eb5))
    ec6_if_s1 <= ((~eb7) & (~eb6))
    es7_if_s20 <= ((~eb7) ^ eb5)
    es7_if_s30 <= ((~eb7) ^ eb4)
    es7_if_sx <= eb7
    es7_if_s31 <= ((~eb7) ^ eb4)
    es7_if_s21 <= ((~eb7) ^ (~eb5))
    es7_if_s1 <= ((~eb7) ^ (~eb6))
    ea4 <= (((es1 & (~eb3)) | (es2_0 & eb2)) | (es2_1 & (~eb2)))
    ea5 <= (((((es1 & (~eb4)) | (es2_0 & eb3)) | (es2_1 & (~eb3))) | (es3_0 & eb2)) | (es3_1 & (~eb2)))
    ea6 <= (((((es1 & (~eb5)) | (es2_0 & eb4)) | (es2_1 & (~eb4))) | (es3_0 & eb3)) | (es3_1 & (~eb3)))
    ea7 <= (((((es1 & (~eb6)) | (es2_0 & eb5)) | (es2_1 & (~eb5))) | (es3_0 & eb4)) | (es3_1 & (~eb4)))
    ea8 <= (((((es1 & (~eb7)) | (es2_0 & eb6)) | (es2_1 & (~eb6))) | (es3_0 & eb5)) | (es3_1 & (~eb5)))
    ea9 <= (((((es1 & (~eb8)) | (es2_0 & eb7)) | (es2_1 & (~eb7))) | (es3_0 & eb6)) | (es3_1 & (~eb6)))
    ea10 <= (((((es1 & (~eb9)) | (es2_0 & eb8)) | (es2_1 & (~eb8))) | (es3_0 & eb7)) | (es3_1 & (~eb7)))
    ea11 <= (((((es1 & (~eb10)) | (es2_0 & eb9)) | (es2_1 & (~eb9))) | (es3_0 & eb8)) | (es3_1 & (~eb8)))
    ex5_ea <= cat(ea4, ea5, ea6, ea7, ea8, ea9, ea10, ea11)
    ex5_ec <= cat(ec4, ec5, ec6, ec7, zeros[15..12])
    ex5_addend1 <= ex5_f_b
    ex5_addend2 <= cat(zeros[15..13], ex5_ea)
    ex5_addend3 <= cat(zeros[15..13], ex5_ec)
    ex5_powf_a_addend_b <= (~ex5_fsum)
    ex5_powf_b_addend_b <= (~ex5_fcarryin)
    ex5_pow_fract <= (~ex5_pow_fract_b)
    ex5_log_dp_bias <= ((lit(0x3f7, width: 11) & (~ex5_logof1_specialcase).replicate(11)) | (lit(0x7fd, width: 11) & ex5_logof1_specialcase.replicate(11)))
    ex5_log_a_addend_b <= cat(zeros[15..10], ex5_shamt)
    ex5_log_b_addend_b <= ex5_log_dp_bias
    ex5_pow_a_addend_b <= (~cat(ex5_mantissa[18], ex5_mantissa[18], ex5_mantissa[18], ex5_mantissa[18..11]))
    ex5_pow_b_addend_b <= lit(0x400, width: 11)
    ex5_exponent_a_addend_b <= ((ex5_log_a_addend_b & ex5_floges.replicate(11)) | (ex5_pow_a_addend_b & ex5_fexptes.replicate(11)))
    ex5_exponent_b_addend_b <= ((ex5_log_b_addend_b & ex5_floges.replicate(11)) | (ex5_pow_b_addend_b & ex5_fexptes.replicate(11)))
    ex5_log_fract <= ex5_log_mantissa_postsh
    ex5_log_signbit <= ex5_negate
    ex5_signbit_din <= (ex5_log_signbit & ex5_floges)
    ex5_fract_din <= ((cat((~ex5_logof1_specialcase), ex5_log_fract) & ex5_floges.replicate(20)) | (cat(lit(1, width: 1), ex5_pow_fract, zeros[15..8]) & ex5_fexptes.replicate(20)))
    f_gst_ex6_logexp_sign <= ex6_signbit
    f_gst_ex6_logexp_exp <= ex6_biased_exponent_result
    f_gst_ex6_logexp_fract <= ex6_fract
    f_gst_ex6_logexp_v <= (ex6_floges | ex6_fexptes)
    ex3_gst_ctrl_lat_scin <= cat(f_gst_si, ex3_gst_ctrl_lat_scout[1])
    ex4_gst_ctrl_lat_scin <= cat(ex3_gst_ctrl_lat_scout[0], ex4_gst_ctrl_lat_scout[1])
    ex5_gst_ctrl_lat_scin <= cat(ex4_gst_ctrl_lat_scout[0], ex5_gst_ctrl_lat_scout[3..1])
    ex6_gst_ctrl_lat_scin <= cat(ex5_gst_ctrl_lat_scout[0], ex6_gst_ctrl_lat_scout[1])
    ex3_gst_stage_lat_scin <= cat(ex6_gst_ctrl_lat_scout[0], ex3_gst_stage_lat_scout[32..1])
    ex4_gst_stage_lat_scin <= cat(ex3_gst_stage_lat_scout[0], ex4_gst_stage_lat_scout[19..1])
    ex5_gst_stage_lat_scin <= cat(ex4_gst_stage_lat_scout[0], ex5_gst_stage_lat_scout[23..1])
    ex6_gst_stage_lat_scin <= cat(ex5_gst_stage_lat_scout[0], ex6_gst_stage_lat_scout[31..1])
    act_si <= cat(act_so[6..0], ex6_gst_stage_lat_scout[0])
    f_gst_so <= act_so[7]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_mpw2_b <= mpw2_b[1]
    act_lat_din <= cat(
      act_spare_unused_3_3, act_spare_unused_2_2, ex1_act, ex2_act, ex3_act, ex4_act,
      act_spare_unused_1_1, act_spare_unused_0_0
    )
    ex5_act <= act_lat_dout[2]
    ex4_act <= act_lat_dout[3]
    ex3_act <= act_lat_dout[4]
    ex2_act <= act_lat_dout[5]
    ex3_gst_ctrl_lat_d_mode <= lit(1, width: 1)
    ex3_gst_ctrl_lat_delay_lclkr <= delay_lclkr[3]
    ex3_gst_ctrl_lat_mpw1_b <= mpw1_b[3]
    ex3_gst_ctrl_lat_mpw2_b <= mpw2_b[1]
    ex3_gst_ctrl_lat_din <= cat(ex2_floges, ex2_fexptes)
    ex3_fexptes <= ex3_gst_ctrl_lat_dout[0]
    ex3_floges <= ex3_gst_ctrl_lat_dout[1]
    ex3_gst_stage_lat_d_mode <= lit(1, width: 1)
    ex3_gst_stage_lat_delay_lclkr <= delay_lclkr[3]
    ex3_gst_stage_lat_mpw1_b <= mpw1_b[3]
    ex3_gst_stage_lat_mpw2_b <= mpw2_b[1]
    ex3_gst_stage_lat_din <= cat(f_fmt_ex2_b_sign_gst, f_fmt_ex2_b_expo_gst, f_fmt_ex2_b_frac_gst)
    ex3_b_fract <= ex3_gst_stage_lat_dout[18..0]
    ex3_b_biased_13exp <= ex3_gst_stage_lat_dout[31..19]
    ex3_b_sign <= ex3_gst_stage_lat_dout[32]
    ex4_gst_ctrl_lat_d_mode <= lit(1, width: 1)
    ex4_gst_ctrl_lat_delay_lclkr <= delay_lclkr[2]
    ex4_gst_ctrl_lat_mpw1_b <= mpw1_b[2]
    ex4_gst_ctrl_lat_mpw2_b <= mpw2_b[1]
    ex4_gst_ctrl_lat_din <= cat(ex3_floges, ex3_fexptes)
    ex4_fexptes <= ex4_gst_ctrl_lat_dout[0]
    ex4_floges <= ex4_gst_ctrl_lat_dout[1]
    ex4_gst_stage_lat_d_mode <= lit(1, width: 1)
    ex4_gst_stage_lat_delay_lclkr <= delay_lclkr[2]
    ex4_gst_stage_lat_mpw1_b <= mpw1_b[2]
    ex4_gst_stage_lat_mpw2_b <= mpw2_b[1]
    ex4_gst_stage_lat_din <= cat(ex3_mantissa_din, ex3_b_sign)
    ex4_b_sign <= ex4_gst_stage_lat_dout[0]
    ex4_mantissa_precomp <= ex4_gst_stage_lat_dout[19..1]
    ex4_mantissa_neg <= ex4_log_inc_o
    ex4_shamt <= ex4_log_loa_shamt
    ex5_gst_ctrl_lat_d_mode <= lit(1, width: 1)
    ex5_gst_ctrl_lat_delay_lclkr <= delay_lclkr[1]
    ex5_gst_ctrl_lat_mpw1_b <= mpw1_b[1]
    ex5_gst_ctrl_lat_mpw2_b <= mpw2_b[1]
    ex5_gst_ctrl_lat_din <= cat(ex4_floges, ex4_fexptes, ex4_negate, ex4_logof1_specialcase)
    ex5_logof1_specialcase <= ex5_gst_ctrl_lat_dout[0]
    ex5_negate <= ex5_gst_ctrl_lat_dout[1]
    ex5_fexptes <= ex5_gst_ctrl_lat_dout[2]
    ex5_floges <= ex5_gst_ctrl_lat_dout[3]
    ex5_gst_stage_lat_d_mode <= lit(1, width: 1)
    ex5_gst_stage_lat_delay_lclkr <= delay_lclkr[1]
    ex5_gst_stage_lat_mpw1_b <= mpw1_b[1]
    ex5_gst_stage_lat_mpw2_b <= mpw2_b[1]
    ex5_gst_stage_lat_din <= cat(ex4_mantissa, ex4_shamt)
    ex5_shamt <= ex5_gst_stage_lat_dout[4..0]
    ex5_mantissa <= ex5_gst_stage_lat_dout[23..5]
    ex6_gst_ctrl_lat_d_mode <= lit(1, width: 1)
    ex6_gst_ctrl_lat_delay_lclkr <= delay_lclkr[0]
    ex6_gst_ctrl_lat_mpw1_b <= mpw1_b[0]
    ex6_gst_ctrl_lat_mpw2_b <= mpw2_b[0]
    ex6_gst_ctrl_lat_din <= cat(ex5_floges, ex5_fexptes)
    ex6_fexptes <= ex6_gst_ctrl_lat_dout[0]
    ex6_floges <= ex6_gst_ctrl_lat_dout[1]
    ex6_gst_stage_lat_d_mode <= lit(1, width: 1)
    ex6_gst_stage_lat_delay_lclkr <= delay_lclkr[0]
    ex6_gst_stage_lat_mpw1_b <= mpw1_b[0]
    ex6_gst_stage_lat_mpw2_b <= mpw2_b[0]
    ex6_gst_stage_lat_din <= cat(ex5_signbit_din, ex5_biased_exponent_result, ex5_fract_din)
    ex6_fract <= ex6_gst_stage_lat_dout[19..0]
    ex6_biased_exponent_result <= ex6_gst_stage_lat_dout[30..20]
    ex6_signbit <= ex6_gst_stage_lat_dout[31]
    _ex3_log_fsum_0_0_25 = (((((s1 & s7_if_s1) | (s2_0 & s7_if_s20)) | (s3_0 & s7_if_s30)) | (sx & s7_if_sx)) | (s3_1 & s7_if_s31))
    ex3_log_fsum_0_0 <= (_ex3_log_fsum_0_0_25 | (s2_1 & s7_if_s21))
    _ex3_log_fsum_1_1_26 = (((((s1 & s6_if_s1) | (s2_0 & s6_if_s20)) | (s3_0 & s6_if_s30)) | (sx & s6_if_sx)) | (s3_1 & s6_if_s31))
    ex3_log_fsum_1_1 <= (_ex3_log_fsum_1_1_26 | (s2_1 & s6_if_s21))
    _ex3_log_fsum_2_2_27 = (((((s1 & s5_if_s1) | (s2_0 & s5_if_s20)) | (s3_0 & s5_if_s30)) | (sx & s5_if_sx)) | (s3_1 & s5_if_s31))
    ex3_log_fsum_2_2 <= (_ex3_log_fsum_2_2_27 | (s2_1 & s5_if_s21))
    _ex3_log_fsum_3_3_28 = (((((s1 & s4_if_s1) | (s2_0 & s4_if_s20)) | (s3_0 & s4_if_s30)) | (sx & s4_if_sx)) | (s3_1 & s4_if_s31))
    ex3_log_fsum_3_3 <= (_ex3_log_fsum_3_3_28 | (s2_1 & s4_if_s21))
    ex3_log_fsum <= cat(ex3_log_fsum_3_3, ex3_log_fsum_2_2, ex3_log_fsum_1_1, ex3_log_fsum_0_0)
    _ex3_log_fcarryin_0_0_29 = (((((s1 & c6_if_s1) | (s2_0 & c6_if_s20)) | (s3_0 & c6_if_s30)) | (sx & c6_if_sx)) | (s3_1 & c6_if_s31))
    ex3_log_fcarryin_0_0 <= (_ex3_log_fcarryin_0_0_29 | (s2_1 & c6_if_s21))
    _ex3_log_fcarryin_1_1_30 = (((((s1 & c5_if_s1) | (s2_0 & c5_if_s20)) | (s3_0 & c5_if_s30)) | (sx & c5_if_sx)) | (s3_1 & c5_if_s31))
    ex3_log_fcarryin_1_1 <= (_ex3_log_fcarryin_1_1_30 | (s2_1 & c5_if_s21))
    _ex3_log_fcarryin_2_2_31 = (((((s1 & c4_if_s1) | (s2_0 & c4_if_s20)) | (s3_0 & c4_if_s30)) | (sx & c4_if_sx)) | (s3_1 & c4_if_s31))
    ex3_log_fcarryin_2_2 <= (_ex3_log_fcarryin_2_2_31 | (s2_1 & c4_if_s21))
    _ex3_log_fcarryin_3_3_32 = (((((s1 & c3_if_s1) | (s2_0 & c3_if_s20)) | (s3_0 & c3_if_s30)) | (sx & c3_if_sx)) | (s3_1 & c3_if_s31))
    ex3_log_fcarryin_3_3 <= (_ex3_log_fcarryin_3_3_32 | (s2_1 & c3_if_s21))
    ex3_log_fcarryin <= cat(ex3_log_fcarryin_3_3, ex3_log_fcarryin_2_2, ex3_log_fcarryin_1_1, ex3_log_fcarryin_0_0)
    ex3_log_a_addend_b_0_0 <= (~ex3_f[0])
    ex3_log_a_addend_b_1_1 <= (~ex3_f[1])
    ex3_log_a_addend_b_2_2 <= (~ex3_f[2])
    ex3_log_a_addend_b_3_3 <= (~ex3_f[3])
    ex3_log_a_addend_b_4_4 <= (~ex3_log_fsum_0_0)
    ex3_log_a_addend_b_5_5 <= (~ex3_log_fsum_1_1)
    ex3_log_a_addend_b_6_6 <= (~ex3_log_fsum_2_2)
    ex3_log_a_addend_b_7_7 <= (~ex3_log_fsum_3_3)
    ex3_log_a_addend_b_8_8 <= (~ex3_f[8])
    ex3_log_a_addend_b_9_9 <= (~ex3_f[9])
    ex3_log_a_addend_b_10_10 <= (~ex3_f[10])
    ex3_log_a_addend_b <= cat(
      ex3_log_a_addend_b_10_10, ex3_log_a_addend_b_9_9, ex3_log_a_addend_b_8_8,
      ex3_log_a_addend_b_7_7, ex3_log_a_addend_b_6_6, ex3_log_a_addend_b_5_5, ex3_log_a_addend_b_4_4,
      ex3_log_a_addend_b_3_3, ex3_log_a_addend_b_2_2, ex3_log_a_addend_b_1_1, ex3_log_a_addend_b_0_0
    )
    ex3_log_b_addend_b_0_0 <= (~a11)
    ex3_log_b_addend_b_1_1 <= (~a10)
    ex3_log_b_addend_b_2_2 <= (~a9)
    ex3_log_b_addend_b_3_3 <= (~a8)
    ex3_log_b_addend_b_5_5 <= (~ex3_log_fcarryin_0_0)
    ex3_log_b_addend_b_6_6 <= (~ex3_log_fcarryin_1_1)
    ex3_log_b_addend_b_7_7 <= (~ex3_log_fcarryin_2_2)
    ex3_log_b_addend_b_8_8 <= (~ex3_log_fcarryin_3_3)
    ex3_log_b_addend_b <= cat(
      lit(1, width: 1), lit(1, width: 1), ex3_log_b_addend_b_8_8, ex3_log_b_addend_b_7_7,
      ex3_log_b_addend_b_6_6, ex3_log_b_addend_b_5_5, lit(1, width: 1), ex3_log_b_addend_b_3_3,
      ex3_log_b_addend_b_2_2, ex3_log_b_addend_b_1_1, ex3_log_b_addend_b_0_0
    )
    ex3_b_ubexp_sum_0_0 <= (~ex3_b_biased_11exp[0])
    ex3_b_ubexp_sum_9_1 <= ex3_b_biased_11exp[9..1]
    ex3_b_ubexp_sum_10_10 <= (~ex3_b_biased_11exp[10])
    ex3_b_ubexp_sum <= cat(ex3_b_ubexp_sum_10_10, ex3_b_ubexp_sum_9_1, ex3_b_ubexp_sum_0_0)
    ex3_ube_g2_b_0_0 <= (~ex3_b_biased_11exp[0])
    ex3_ube_g2_b_1_1 <= (~(ex3_b_biased_11exp[1] & ex3_b_biased_11exp[0]))
    ex3_ube_g2_b_2_2 <= (~(ex3_b_biased_11exp[2] & ex3_b_biased_11exp[1]))
    ex3_ube_g2_b_3_3 <= (~(ex3_b_biased_11exp[3] & ex3_b_biased_11exp[2]))
    ex3_ube_g2_b_4_4 <= (~(ex3_b_biased_11exp[4] & ex3_b_biased_11exp[3]))
    ex3_ube_g2_b_5_5 <= (~(ex3_b_biased_11exp[5] & ex3_b_biased_11exp[4]))
    ex3_ube_g2_b_6_6 <= (~(ex3_b_biased_11exp[6] & ex3_b_biased_11exp[5]))
    ex3_ube_g2_b_7_7 <= (~(ex3_b_biased_11exp[7] & ex3_b_biased_11exp[6]))
    ex3_ube_g2_b_8_8 <= (~(ex3_b_biased_11exp[8] & ex3_b_biased_11exp[7]))
    ex3_ube_g2_b_9_9 <= (~(ex3_b_biased_11exp[9] & ex3_b_biased_11exp[8]))
    ex3_ube_g2_b <= cat(
      ex3_ube_g2_b_9_9, ex3_ube_g2_b_8_8, ex3_ube_g2_b_7_7, ex3_ube_g2_b_6_6, ex3_ube_g2_b_5_5,
      ex3_ube_g2_b_4_4, ex3_ube_g2_b_3_3, ex3_ube_g2_b_2_2, ex3_ube_g2_b_1_1, ex3_ube_g2_b_0_0
    )
    ex3_ube_g4_0_0 <= (~ex3_ube_g2_b_0_0)
    ex3_ube_g4_1_1 <= (~ex3_ube_g2_b_1_1)
    ex3_ube_g4_2_2 <= (~(ex3_ube_g2_b_2_2 | ex3_ube_g2_b_0_0))
    ex3_ube_g4_3_3 <= (~(ex3_ube_g2_b_3_3 | ex3_ube_g2_b_1_1))
    ex3_ube_g4_4_4 <= (~(ex3_ube_g2_b_4_4 | ex3_ube_g2_b_2_2))
    ex3_ube_g4_5_5 <= (~(ex3_ube_g2_b_5_5 | ex3_ube_g2_b_3_3))
    ex3_ube_g4_6_6 <= (~(ex3_ube_g2_b_6_6 | ex3_ube_g2_b_4_4))
    ex3_ube_g4_7_7 <= (~(ex3_ube_g2_b_7_7 | ex3_ube_g2_b_5_5))
    ex3_ube_g4_8_8 <= (~(ex3_ube_g2_b_8_8 | ex3_ube_g2_b_6_6))
    ex3_ube_g4_9_9 <= (~(ex3_ube_g2_b_9_9 | ex3_ube_g2_b_7_7))
    ex3_ube_g4 <= cat(
      ex3_ube_g4_9_9, ex3_ube_g4_8_8, ex3_ube_g4_7_7, ex3_ube_g4_6_6, ex3_ube_g4_5_5, ex3_ube_g4_4_4,
      ex3_ube_g4_3_3, ex3_ube_g4_2_2, ex3_ube_g4_1_1, ex3_ube_g4_0_0
    )
    ex3_ube_g8_b_0_0 <= (~ex3_ube_g4_0_0)
    ex3_ube_g8_b_1_1 <= (~ex3_ube_g4_1_1)
    ex3_ube_g8_b_2_2 <= (~ex3_ube_g4_2_2)
    ex3_ube_g8_b_3_3 <= (~ex3_ube_g4_3_3)
    ex3_ube_g8_b_4_4 <= (~(ex3_ube_g4_4_4 & ex3_ube_g4_0_0))
    ex3_ube_g8_b_5_5 <= (~(ex3_ube_g4_5_5 & ex3_ube_g4_1_1))
    ex3_ube_g8_b_6_6 <= (~(ex3_ube_g4_6_6 & ex3_ube_g4_2_2))
    ex3_ube_g8_b_7_7 <= (~(ex3_ube_g4_7_7 & ex3_ube_g4_3_3))
    ex3_ube_g8_b_8_8 <= (~(ex3_ube_g4_8_8 & ex3_ube_g4_4_4))
    ex3_ube_g8_b_9_9 <= (~(ex3_ube_g4_9_9 & ex3_ube_g4_5_5))
    ex3_ube_g8_b <= cat(
      ex3_ube_g8_b_9_9, ex3_ube_g8_b_8_8, ex3_ube_g8_b_7_7, ex3_ube_g8_b_6_6, ex3_ube_g8_b_5_5,
      ex3_ube_g8_b_4_4, ex3_ube_g8_b_3_3, ex3_ube_g8_b_2_2, ex3_ube_g8_b_1_1, ex3_ube_g8_b_0_0
    )
    ex3_b_ubexp_cout_0_0 <= (~ex3_ube_g8_b_0_0)
    ex3_b_ubexp_cout_1_1 <= (~ex3_ube_g8_b_1_1)
    ex3_b_ubexp_cout_2_2 <= (~ex3_ube_g8_b_2_2)
    ex3_b_ubexp_cout_3_3 <= (~ex3_ube_g8_b_3_3)
    ex3_b_ubexp_cout_4_4 <= (~ex3_ube_g8_b_4_4)
    ex3_b_ubexp_cout_5_5 <= (~ex3_ube_g8_b_5_5)
    ex3_b_ubexp_cout_6_6 <= (~ex3_ube_g8_b_6_6)
    ex3_b_ubexp_cout_7_7 <= (~ex3_ube_g8_b_7_7)
    ex3_b_ubexp_cout_8_8 <= (~(ex3_ube_g8_b_8_8 | ex3_ube_g8_b_0_0))
    ex3_b_ubexp_cout_9_9 <= (~(ex3_ube_g8_b_9_9 | ex3_ube_g8_b_1_1))
    ex3_b_ubexp_cout <= cat(
      ex3_b_ubexp_cout_9_9, ex3_b_ubexp_cout_8_8, ex3_b_ubexp_cout_7_7, ex3_b_ubexp_cout_6_6,
      ex3_b_ubexp_cout_5_5, ex3_b_ubexp_cout_4_4, ex3_b_ubexp_cout_3_3, ex3_b_ubexp_cout_2_2,
      ex3_b_ubexp_cout_1_1, ex3_b_ubexp_cout_0_0
    )
    ex3_b_ubexp_0_0 <= ex3_b_ubexp_sum_0_0
    ex3_b_ubexp_10_1 <= (cat(ex3_b_ubexp_sum_10_10, ex3_b_ubexp_sum_9_1) ^ ex3_b_ubexp_cout)
    ex3_b_ubexp <= cat(ex3_b_ubexp_10_1, ex3_b_ubexp_0_0)
    _ex3_log_mantissa_precomp_18_11_33 = cat(
      ex3_b_ubexp_cout_6_6, ex3_b_ubexp_cout_5_5, ex3_b_ubexp_cout_4_4, ex3_b_ubexp_cout_3_3,
      ex3_b_ubexp_cout_2_2, ex3_b_ubexp_cout_1_1, ex3_b_ubexp_cout_0_0
    )
    ex3_log_mantissa_precomp_18_11 <= cat((ex3_b_ubexp_sum_9_1[6..0] ^ _ex3_log_mantissa_precomp_18_11_33), ex3_b_ubexp_0_0)
    ex3_log_mantissa_precomp <= cat(ex3_log_mantissa_precomp_18_11, ex3_logadd11_s0)
    ex5_fsum_0_0 <= ex5_f_b[0]
    ex5_fsum_1_1 <= ex5_f_b[1]
    ex5_fsum_2_2 <= ex5_f_b[2]
    ex5_fsum_3_3 <= ex5_f_b[3]
    _ex5_fsum_4_4_34 = (((((es1 & es7_if_s1) | (es2_0 & es7_if_s20)) | (es3_0 & es7_if_s30)) | (esx & es7_if_sx)) | (es3_1 & es7_if_s31))
    ex5_fsum_4_4 <= (_ex5_fsum_4_4_34 | (es2_1 & es7_if_s21))
    _ex5_fsum_5_5_35 = (((((es1 & es6_if_s1) | (es2_0 & es6_if_s20)) | (es3_0 & es6_if_s30)) | (esx & es6_if_sx)) | (es3_1 & es6_if_s31))
    ex5_fsum_5_5 <= (_ex5_fsum_5_5_35 | (es2_1 & es6_if_s21))
    _ex5_fsum_6_6_36 = (((((es1 & es5_if_s1) | (es2_0 & es5_if_s20)) | (es3_0 & es5_if_s30)) | (esx & es5_if_sx)) | (es3_1 & es5_if_s31))
    ex5_fsum_6_6 <= (_ex5_fsum_6_6_36 | (es2_1 & es5_if_s21))
    _ex5_fsum_7_7_37 = (((((es1 & es4_if_s1) | (es2_0 & es4_if_s20)) | (es3_0 & es4_if_s30)) | (esx & es4_if_sx)) | (es3_1 & es4_if_s31))
    ex5_fsum_7_7 <= (_ex5_fsum_7_7_37 | (es2_1 & es4_if_s21))
    ex5_fsum_8_8 <= ex5_f_b[8]
    ex5_fsum_9_9 <= ex5_f_b[9]
    ex5_fsum_10_10 <= ex5_f_b[10]
    ex5_fsum <= cat(
      ex5_fsum_10_10, ex5_fsum_9_9, ex5_fsum_8_8, ex5_fsum_7_7, ex5_fsum_6_6, ex5_fsum_5_5,
      ex5_fsum_4_4, ex5_fsum_3_3, ex5_fsum_2_2, ex5_fsum_1_1, ex5_fsum_0_0
    )
    _ex5_fcarryin_5_5_38 = (((((es1 & ec6_if_s1) | (es2_0 & ec6_if_s20)) | (es3_0 & ec6_if_s30)) | (esx & ec6_if_sx)) | (es3_1 & ec6_if_s31))
    ex5_fcarryin_5_5 <= (_ex5_fcarryin_5_5_38 | (es2_1 & ec6_if_s21))
    _ex5_fcarryin_6_6_39 = (((((es1 & ec5_if_s1) | (es2_0 & ec5_if_s20)) | (es3_0 & ec5_if_s30)) | (esx & ec5_if_sx)) | (es3_1 & ec5_if_s31))
    ex5_fcarryin_6_6 <= (_ex5_fcarryin_6_6_39 | (es2_1 & ec5_if_s21))
    _ex5_fcarryin_7_7_40 = (((((es1 & ec4_if_s1) | (es2_0 & ec4_if_s20)) | (es3_0 & ec4_if_s30)) | (esx & ec4_if_sx)) | (es3_1 & ec4_if_s31))
    ex5_fcarryin_7_7 <= (_ex5_fcarryin_7_7_40 | (es2_1 & ec4_if_s21))
    _ex5_fcarryin_8_8_41 = (((((es1 & ec3_if_s1) | (es2_0 & ec3_if_s20)) | (es3_0 & ec3_if_s30)) | (esx & ec3_if_sx)) | (es3_1 & ec3_if_s31))
    ex5_fcarryin_8_8 <= (_ex5_fcarryin_8_8_41 | (es2_1 & ec3_if_s21))
    ex5_fcarryin <= cat(
      lit(0, width: 1), lit(0, width: 1), ex5_fcarryin_8_8, ex5_fcarryin_7_7, ex5_fcarryin_6_6,
      ex5_fcarryin_5_5, lit(0, width: 1), ea8, ea9, ea10, ea11
    )
    act_spare_unused_0_0 <= act_lat_dout[0]
    act_spare_unused_1_1 <= act_lat_dout[1]
    act_spare_unused_2_2 <= act_lat_dout[6]
    act_spare_unused_3_3 <= act_lat_dout[7]
    act_spare_unused <= cat(act_spare_unused_3_3, act_spare_unused_2_2, act_spare_unused_1_1, act_spare_unused_0_0)
  end
end
