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

# dev/verilog/work/fu_eie.v:34 (fixed configuration)
class FuEie < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_eie"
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
  input :f_eie_si
  output :f_eie_so
  input :ex2_act
  input :f_byp_eie_ex2_a_expo, width: 13
  input :f_byp_eie_ex2_c_expo, width: 13
  input :f_byp_eie_ex2_b_expo, width: 13
  input :f_pic_ex2_from_integer
  input :f_pic_ex2_fsel
  input :f_pic_ex3_frsp_ue1
  input :f_alg_ex3_sel_byp
  input :f_fmt_ex3_fsel_bsel
  input :f_pic_ex3_force_sel_bexp
  input :f_pic_ex3_sp_b
  input :f_pic_ex3_math_bzer_b
  output :f_eie_ex3_tbl_expo, width: 13
  output :f_eie_ex3_lt_bias
  output :f_eie_ex3_eq_bias_m1
  output :f_eie_ex3_wd_ov
  output :f_eie_ex3_dw_ov
  output :f_eie_ex3_wd_ov_if
  output :f_eie_ex3_dw_ov_if
  output :f_eie_ex3_lzo_expo, width: 13
  output :f_eie_ex3_b_expo, width: 13
  output :f_eie_ex3_use_bexp
  output :f_eie_ex4_iexp, width: 13

  wire :sg_0
  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :ex3_act
  wire :act_spare_unused, width: 4
  wire :act_so, width: 5
  wire :act_si, width: 5
  wire :ex3_bop_so, width: 13
  wire :ex3_bop_si, width: 13
  wire :ex3_pop_so, width: 13
  wire :ex3_pop_si, width: 13
  wire :ex3_ctl_so, width: 7
  wire :ex3_ctl_si, width: 7
  wire :ex4_iexp_so, width: 14
  wire :ex4_iexp_si, width: 14
  wire :ex2_a_expo, width: 13
  wire :ex2_c_expo, width: 13
  wire :ex2_b_expo, width: 13
  wire :ex2_ep56_sum, width: 13
  wire :ex2_ep56_car, width: 12
  wire :ex2_ep56_p, width: 13
  wire :ex2_ep56_g, width: 11
  wire :ex2_ep56_t, width: 10
  wire :ex2_ep56_s, width: 13
  wire :ex2_ep56_c, width: 11
  wire :ex2_p_expo_adj, width: 13
  wire :ex2_from_k, width: 13
  wire :ex2_b_expo_adj, width: 13
  wire :ex3_p_expo, width: 13
  wire :ex3_b_expo, width: 13
  wire :ex3_iexp, width: 13
  wire :ex3_b_expo_adj, width: 13
  wire :ex3_p_expo_adj, width: 13
  wire :ex4_iexp, width: 13
  wire :ex2_wd_ge_bot
  wire :ex2_dw_ge_bot
  wire :ex2_ge_2048
  wire :ex2_ge_1024
  wire :ex2_dw_ge_mid
  wire :ex2_wd_ge_mid
  wire :ex2_dw_ge
  wire :ex2_wd_ge
  wire :ex2_dw_eq_top
  wire :ex2_wd_eq_bot
  wire :ex2_wd_eq
  wire :ex2_dw_eq
  wire :ex3_iexp_b_sel
  wire :ex3_dw_ge
  wire :ex3_wd_ge
  wire :ex3_wd_eq
  wire :ex3_dw_eq
  wire :ex3_fsel
  wire :ex4_sp_b
  wire :ex3_b_expo_fixed, width: 13
  wire :ex2_ge_bias
  wire :ex2_lt_bias
  wire :ex2_eq_bias_m1
  wire :ex3_lt_bias
  wire :ex3_eq_bias_m1
  wire :ex2_ep56_g2, width: 11
  wire :ex2_ep56_t2, width: 9
  wire :ex2_ep56_g4, width: 11
  wire :ex2_ep56_t4, width: 7
  wire :ex2_ep56_g8, width: 11
  wire :ex2_ep56_t8, width: 3
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_din, width: 5
  wire :act_lat_dout, width: 5
  wire :ex3_bop_lat_d_mode
  wire :ex3_bop_lat_delay_lclkr
  wire :ex3_bop_lat_mpw1_b
  wire :ex3_bop_lat_dout, width: 13
  wire :ex3_pop_lat_d_mode
  wire :ex3_pop_lat_delay_lclkr
  wire :ex3_pop_lat_mpw1_b
  wire :ex3_pop_lat_dout, width: 13
  wire :ex3_ctl_lat_d_mode
  wire :ex3_ctl_lat_delay_lclkr
  wire :ex3_ctl_lat_mpw1_b
  wire :ex3_ctl_lat_din, width: 7
  wire :ex3_ctl_lat_dout, width: 7
  wire :ex4_iexp_lat_d_mode
  wire :ex4_iexp_lat_delay_lclkr
  wire :ex4_iexp_lat_mpw1_b
  wire :ex4_iexp_lat_din, width: 14
  wire :ex4_iexp_lat_dout, width: 14
  wire :ex2_ep56_sum_0_0
  wire :ex2_ep56_sum_1_1
  wire :ex2_ep56_sum_2_2
  wire :ex2_ep56_sum_3_3
  wire :ex2_ep56_sum_4_4
  wire :ex2_ep56_sum_5_5
  wire :ex2_ep56_sum_6_6
  wire :ex2_ep56_sum_7_7
  wire :ex2_ep56_sum_8_8
  wire :ex2_ep56_sum_9_9
  wire :ex2_ep56_sum_10_10
  wire :ex2_ep56_sum_11_11
  wire :ex2_ep56_sum_12_12
  wire :ex2_ep56_car_0_0
  wire :ex2_ep56_car_1_1
  wire :ex2_ep56_car_2_2
  wire :ex2_ep56_car_3_3
  wire :ex2_ep56_car_4_4
  wire :ex2_ep56_car_5_5
  wire :ex2_ep56_car_6_6
  wire :ex2_ep56_car_7_7
  wire :ex2_ep56_car_8_8
  wire :ex2_ep56_car_9_9
  wire :ex2_ep56_car_10_10
  wire :ex2_ep56_car_11_11
  wire :ex2_ep56_p_0_0
  wire :ex2_ep56_p_12_1, width: 12
  wire :ex2_ep56_s_0_0
  wire :ex2_ep56_s_1_1
  wire :ex2_ep56_s_12_2, width: 11
  wire :ex2_ep56_g2_0_0
  wire :ex2_ep56_g2_1_1
  wire :ex2_ep56_g2_2_2
  wire :ex2_ep56_g2_3_3
  wire :ex2_ep56_g2_4_4
  wire :ex2_ep56_g2_5_5
  wire :ex2_ep56_g2_6_6
  wire :ex2_ep56_g2_7_7
  wire :ex2_ep56_g2_8_8
  wire :ex2_ep56_g2_9_9
  wire :ex2_ep56_g2_10_10
  wire :ex2_ep56_t2_0_0
  wire :ex2_ep56_t2_1_1
  wire :ex2_ep56_t2_2_2
  wire :ex2_ep56_t2_3_3
  wire :ex2_ep56_t2_4_4
  wire :ex2_ep56_t2_5_5
  wire :ex2_ep56_t2_6_6
  wire :ex2_ep56_t2_7_7
  wire :ex2_ep56_t2_8_8
  wire :ex2_ep56_g4_0_0
  wire :ex2_ep56_g4_1_1
  wire :ex2_ep56_g4_2_2
  wire :ex2_ep56_g4_3_3
  wire :ex2_ep56_g4_4_4
  wire :ex2_ep56_g4_5_5
  wire :ex2_ep56_g4_6_6
  wire :ex2_ep56_g4_7_7
  wire :ex2_ep56_g4_8_8
  wire :ex2_ep56_g4_9_9
  wire :ex2_ep56_g4_10_10
  wire :ex2_ep56_t4_0_0
  wire :ex2_ep56_t4_1_1
  wire :ex2_ep56_t4_2_2
  wire :ex2_ep56_t4_3_3
  wire :ex2_ep56_t4_4_4
  wire :ex2_ep56_t4_5_5
  wire :ex2_ep56_t4_6_6
  wire :ex2_ep56_g8_0_0
  wire :ex2_ep56_g8_1_1
  wire :ex2_ep56_g8_2_2
  wire :ex2_ep56_g8_3_3
  wire :ex2_ep56_g8_4_4
  wire :ex2_ep56_g8_5_5
  wire :ex2_ep56_g8_6_6
  wire :ex2_ep56_g8_7_7
  wire :ex2_ep56_g8_8_8
  wire :ex2_ep56_g8_9_9
  wire :ex2_ep56_g8_10_10
  wire :ex2_ep56_t8_0_0
  wire :ex2_ep56_t8_1_1
  wire :ex2_ep56_t8_2_2
  wire :ex2_ep56_c_0_0
  wire :ex2_ep56_c_1_1
  wire :ex2_ep56_c_2_2
  wire :ex2_ep56_c_3_3
  wire :ex2_ep56_c_4_4
  wire :ex2_ep56_c_5_5
  wire :ex2_ep56_c_6_6
  wire :ex2_ep56_c_7_7
  wire :ex2_ep56_c_8_8
  wire :ex2_ep56_c_9_9
  wire :ex2_ep56_c_10_10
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

  instance :ex3_bop_lat, TriRlmregP398
  port :vdd => [:ex3_bop_lat, :vd]
  port :gnd => [:ex3_bop_lat, :gd]
  port :clk => [:ex3_bop_lat, :clk]
  port :rst => [:ex3_bop_lat, :rst]
  port :ex2_act => [:ex3_bop_lat, :act]
  port :force_t => [:ex3_bop_lat, :force_t]
  port :thold_0_b => [:ex3_bop_lat, :thold_b]
  port :ex3_bop_lat_d_mode => [:ex3_bop_lat, :d_mode]
  port :sg_0 => [:ex3_bop_lat, :sg]
  port :ex3_bop_lat_delay_lclkr => [:ex3_bop_lat, :delay_lclkr]
  port :ex3_bop_lat_mpw1_b => [:ex3_bop_lat, :mpw1_b]
  port :mpw2_b => [:ex3_bop_lat, :mpw2_b]
  port :ex3_bop_si => [:ex3_bop_lat, :scin]
  port :ex2_b_expo_adj => [:ex3_bop_lat, :din]
  port [:ex3_bop_lat, :scout] => :ex3_bop_so
  port [:ex3_bop_lat, :dout] => :ex3_bop_lat_dout

  instance :ex3_pop_lat, TriRlmregP398
  port :vdd => [:ex3_pop_lat, :vd]
  port :gnd => [:ex3_pop_lat, :gd]
  port :clk => [:ex3_pop_lat, :clk]
  port :rst => [:ex3_pop_lat, :rst]
  port :ex2_act => [:ex3_pop_lat, :act]
  port :force_t => [:ex3_pop_lat, :force_t]
  port :thold_0_b => [:ex3_pop_lat, :thold_b]
  port :ex3_pop_lat_d_mode => [:ex3_pop_lat, :d_mode]
  port :sg_0 => [:ex3_pop_lat, :sg]
  port :ex3_pop_lat_delay_lclkr => [:ex3_pop_lat, :delay_lclkr]
  port :ex3_pop_lat_mpw1_b => [:ex3_pop_lat, :mpw1_b]
  port :mpw2_b => [:ex3_pop_lat, :mpw2_b]
  port :ex3_pop_si => [:ex3_pop_lat, :scin]
  port :ex2_p_expo_adj => [:ex3_pop_lat, :din]
  port [:ex3_pop_lat, :scout] => :ex3_pop_so
  port [:ex3_pop_lat, :dout] => :ex3_pop_lat_dout

  instance :ex3_ctl_lat, TriRlmregP276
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
  port :mpw2_b => [:ex3_ctl_lat, :mpw2_b]
  port :ex3_ctl_si => [:ex3_ctl_lat, :scin]
  port :ex3_ctl_lat_din => [:ex3_ctl_lat, :din]
  port [:ex3_ctl_lat, :scout] => :ex3_ctl_so
  port [:ex3_ctl_lat, :dout] => :ex3_ctl_lat_dout

  instance :ex4_iexp_lat, TriRlmregP399
  port :vdd => [:ex4_iexp_lat, :vd]
  port :gnd => [:ex4_iexp_lat, :gd]
  port :clk => [:ex4_iexp_lat, :clk]
  port :rst => [:ex4_iexp_lat, :rst]
  port :ex3_act => [:ex4_iexp_lat, :act]
  port :force_t => [:ex4_iexp_lat, :force_t]
  port :thold_0_b => [:ex4_iexp_lat, :thold_b]
  port :ex4_iexp_lat_d_mode => [:ex4_iexp_lat, :d_mode]
  port :sg_0 => [:ex4_iexp_lat, :sg]
  port :ex4_iexp_lat_delay_lclkr => [:ex4_iexp_lat, :delay_lclkr]
  port :ex4_iexp_lat_mpw1_b => [:ex4_iexp_lat, :mpw1_b]
  port :mpw2_b => [:ex4_iexp_lat, :mpw2_b]
  port :ex4_iexp_si => [:ex4_iexp_lat, :scin]
  port :ex4_iexp_lat_din => [:ex4_iexp_lat, :din]
  port [:ex4_iexp_lat, :scout] => :ex4_iexp_so
  port [:ex4_iexp_lat, :dout] => :ex4_iexp_lat_dout

  behavior do
    ex2_a_expo <= f_byp_eie_ex2_a_expo
    ex2_c_expo <= f_byp_eie_ex2_c_expo
    ex2_b_expo <= f_byp_eie_ex2_b_expo
    _ex2_ep56_g_1 = cat(
      ex2_ep56_sum_11_11, ex2_ep56_sum_10_10, ex2_ep56_sum_9_9, ex2_ep56_sum_8_8, ex2_ep56_sum_7_7,
      ex2_ep56_sum_6_6, ex2_ep56_sum_5_5, ex2_ep56_sum_4_4, ex2_ep56_sum_3_3, ex2_ep56_sum_2_2,
      ex2_ep56_sum_1_1
    )
    _ex2_ep56_g_2 = cat(
      ex2_ep56_car_10_10, ex2_ep56_car_9_9, ex2_ep56_car_8_8, ex2_ep56_car_7_7, ex2_ep56_car_6_6,
      ex2_ep56_car_5_5, ex2_ep56_car_4_4, ex2_ep56_car_3_3, ex2_ep56_car_2_2, ex2_ep56_car_1_1,
      ex2_ep56_car_0_0
    )
    ex2_ep56_g <= (_ex2_ep56_g_1 & _ex2_ep56_g_2)
    _ex2_ep56_t_3 = cat(
      ex2_ep56_sum_11_11, ex2_ep56_sum_10_10, ex2_ep56_sum_9_9, ex2_ep56_sum_8_8, ex2_ep56_sum_7_7,
      ex2_ep56_sum_6_6, ex2_ep56_sum_5_5, ex2_ep56_sum_4_4, ex2_ep56_sum_3_3, ex2_ep56_sum_2_2
    )
    _ex2_ep56_t_4 = cat(
      ex2_ep56_car_10_10, ex2_ep56_car_9_9, ex2_ep56_car_8_8, ex2_ep56_car_7_7, ex2_ep56_car_6_6,
      ex2_ep56_car_5_5, ex2_ep56_car_4_4, ex2_ep56_car_3_3, ex2_ep56_car_2_2, ex2_ep56_car_1_1
    )
    ex2_ep56_t <= (_ex2_ep56_t_3 | _ex2_ep56_t_4)
    ex2_p_expo_adj <= ((ex2_ep56_s & (~f_pic_ex2_fsel).replicate(13)) | (ex2_c_expo & f_pic_ex2_fsel.replicate(13)))
    ex2_b_expo_adj <= ((ex2_from_k & f_pic_ex2_from_integer.replicate(13)) | (ex2_b_expo & (~f_pic_ex2_from_integer).replicate(13)))
    ex2_wd_ge_bot <= ((((ex2_b_expo[4] & ex2_b_expo[3]) & ex2_b_expo[2]) & ex2_b_expo[1]) & ex2_b_expo[0])
    ex2_dw_ge_bot <= (ex2_b_expo[5] & ex2_wd_ge_bot)
    ex2_ge_2048 <= ((~ex2_b_expo[12]) & ex2_b_expo[11])
    ex2_ge_1024 <= ((~ex2_b_expo[12]) & ex2_b_expo[10])
    ex2_dw_ge_mid <= (((ex2_b_expo[9] | ex2_b_expo[8]) | ex2_b_expo[7]) | ex2_b_expo[6])
    ex2_wd_ge_mid <= (ex2_b_expo[5] | ex2_dw_ge_mid)
    ex2_dw_ge <= ((ex2_ge_2048 | (ex2_ge_1024 & ex2_dw_ge_mid)) | (ex2_ge_1024 & ex2_dw_ge_bot))
    ex2_wd_ge <= ((ex2_ge_2048 | (ex2_ge_1024 & ex2_wd_ge_mid)) | (ex2_ge_1024 & ex2_wd_ge_bot))
    _ex2_dw_eq_top_5 = (((((~ex2_b_expo[12]) & (~ex2_b_expo[11])) & ex2_b_expo[10]) & (~ex2_b_expo[9])) & (~ex2_b_expo[8]))
    ex2_dw_eq_top <= ((_ex2_dw_eq_top_5 & (~ex2_b_expo[7])) & (~ex2_b_expo[6]))
    ex2_wd_eq_bot <= ((((ex2_b_expo[4] & ex2_b_expo[3]) & ex2_b_expo[2]) & ex2_b_expo[1]) & (~ex2_b_expo[0]))
    ex2_wd_eq <= ((ex2_dw_eq_top & (~ex2_b_expo[5])) & ex2_wd_eq_bot)
    ex2_dw_eq <= ((ex2_dw_eq_top & ex2_b_expo[5]) & ex2_wd_eq_bot)
    _ex2_ge_bias_6 = ((((((~ex2_b_expo[12]) & ex2_b_expo[9]) & ex2_b_expo[8]) & ex2_b_expo[7]) & ex2_b_expo[6]) & ex2_b_expo[5])
    _ex2_ge_bias_7 = (((((_ex2_ge_bias_6 & ex2_b_expo[4]) & ex2_b_expo[3]) & ex2_b_expo[2]) & ex2_b_expo[1]) & ex2_b_expo[0])
    ex2_ge_bias <= ((((~ex2_b_expo[12]) & ex2_b_expo[11]) | ((~ex2_b_expo[12]) & ex2_b_expo[10])) | _ex2_ge_bias_7)
    ex2_lt_bias <= (~ex2_ge_bias)
    _ex2_eq_bias_m1_8 = (((((~ex2_b_expo[12]) & (~ex2_b_expo[11])) & (~ex2_b_expo[10])) & ex2_b_expo[9]) & ex2_b_expo[8])
    _ex2_eq_bias_m1_9 = (((((_ex2_eq_bias_m1_8 & ex2_b_expo[7]) & ex2_b_expo[6]) & ex2_b_expo[5]) & ex2_b_expo[4]) & ex2_b_expo[3])
    ex2_eq_bias_m1 <= (((_ex2_eq_bias_m1_9 & ex2_b_expo[2]) & ex2_b_expo[1]) & (~ex2_b_expo[0]))
    f_eie_ex3_lt_bias <= ex3_lt_bias
    f_eie_ex3_eq_bias_m1 <= ex3_eq_bias_m1
    ex3_p_expo <= ex3_p_expo_adj
    ex3_b_expo <= ex3_b_expo_adj
    f_eie_ex3_wd_ov <= ex3_wd_ge
    f_eie_ex3_dw_ov <= ex3_dw_ge
    f_eie_ex3_wd_ov_if <= ex3_wd_eq
    f_eie_ex3_dw_ov_if <= ex3_dw_eq
    f_eie_ex3_lzo_expo <= ex3_p_expo_adj
    f_eie_ex3_b_expo <= ex3_b_expo
    f_eie_ex3_tbl_expo <= ex3_b_expo
    ex3_b_expo_fixed <= ex3_b_expo
    f_eie_ex3_use_bexp <= ex3_iexp_b_sel
    _ex3_iexp_b_sel_10 = ((((f_alg_ex3_sel_byp & (~ex3_fsel)) & f_pic_ex3_math_bzer_b) | f_fmt_ex3_fsel_bsel) | f_pic_ex3_force_sel_bexp)
    ex3_iexp_b_sel <= (_ex3_iexp_b_sel_10 | f_pic_ex3_frsp_ue1)
    ex3_iexp <= ((ex3_b_expo_fixed & ex3_iexp_b_sel.replicate(13)) | (ex3_p_expo & (~ex3_iexp_b_sel).replicate(13)))
    f_eie_ex4_iexp <= ex4_iexp
    ex3_bop_si <= cat(ex3_bop_so[11..0], f_eie_si)
    ex3_pop_si <= cat(ex3_pop_so[11..0], ex3_bop_so[12])
    ex3_ctl_si <= cat(ex3_ctl_so[5..0], ex3_pop_so[12])
    ex4_iexp_si <= cat(ex4_iexp_so[12..0], ex3_ctl_so[6])
    act_si <= cat(act_so[3..0], ex4_iexp_so[13])
    f_eie_so <= act_so[4]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_din <= cat(
      act_spare_unused_3_3, act_spare_unused_2_2, ex2_act, act_spare_unused_1_1, act_spare_unused_0_0
    )
    ex3_act <= act_lat_dout[2]
    ex3_bop_lat_d_mode <= lit(1, width: 1)
    ex3_bop_lat_delay_lclkr <= delay_lclkr[1]
    ex3_bop_lat_mpw1_b <= mpw1_b[1]
    ex3_b_expo_adj <= ex3_bop_lat_dout
    ex3_pop_lat_d_mode <= lit(1, width: 1)
    ex3_pop_lat_delay_lclkr <= delay_lclkr[1]
    ex3_pop_lat_mpw1_b <= mpw1_b[1]
    ex3_p_expo_adj <= ex3_pop_lat_dout
    ex3_ctl_lat_d_mode <= lit(1, width: 1)
    ex3_ctl_lat_delay_lclkr <= delay_lclkr[1]
    ex3_ctl_lat_mpw1_b <= mpw1_b[1]
    ex3_ctl_lat_din <= cat(ex2_dw_ge, ex2_wd_ge, ex2_wd_eq, ex2_dw_eq, f_pic_ex2_fsel, ex2_lt_bias, ex2_eq_bias_m1)
    ex3_eq_bias_m1 <= ex3_ctl_lat_dout[0]
    ex3_lt_bias <= ex3_ctl_lat_dout[1]
    ex3_fsel <= ex3_ctl_lat_dout[2]
    ex3_dw_eq <= ex3_ctl_lat_dout[3]
    ex3_wd_eq <= ex3_ctl_lat_dout[4]
    ex3_wd_ge <= ex3_ctl_lat_dout[5]
    ex3_dw_ge <= ex3_ctl_lat_dout[6]
    ex4_iexp_lat_d_mode <= lit(1, width: 1)
    ex4_iexp_lat_delay_lclkr <= delay_lclkr[0]
    ex4_iexp_lat_mpw1_b <= mpw1_b[0]
    ex4_iexp_lat_din <= cat(f_pic_ex3_sp_b, ex3_iexp)
    ex4_iexp <= ex4_iexp_lat_dout[12..0]
    ex4_sp_b <= ex4_iexp_lat_dout[13]
    ex2_ep56_sum_0_0 <= (~(ex2_a_expo[0] ^ ex2_c_expo[0]))
    ex2_ep56_sum_1_1 <= (ex2_a_expo[1] ^ ex2_c_expo[1])
    ex2_ep56_sum_2_2 <= (ex2_a_expo[2] ^ ex2_c_expo[2])
    ex2_ep56_sum_3_3 <= (~(ex2_a_expo[3] ^ ex2_c_expo[3]))
    ex2_ep56_sum_4_4 <= (~(ex2_a_expo[4] ^ ex2_c_expo[4]))
    ex2_ep56_sum_5_5 <= (~(ex2_a_expo[5] ^ ex2_c_expo[5]))
    ex2_ep56_sum_6_6 <= (ex2_a_expo[6] ^ ex2_c_expo[6])
    ex2_ep56_sum_7_7 <= (ex2_a_expo[7] ^ ex2_c_expo[7])
    ex2_ep56_sum_8_8 <= (ex2_a_expo[8] ^ ex2_c_expo[8])
    ex2_ep56_sum_9_9 <= (ex2_a_expo[9] ^ ex2_c_expo[9])
    ex2_ep56_sum_10_10 <= (~(ex2_a_expo[10] ^ ex2_c_expo[10]))
    ex2_ep56_sum_11_11 <= (~(ex2_a_expo[11] ^ ex2_c_expo[11]))
    ex2_ep56_sum_12_12 <= (~(ex2_a_expo[12] ^ ex2_c_expo[12]))
    ex2_ep56_sum <= cat(
      ex2_ep56_sum_12_12, ex2_ep56_sum_11_11, ex2_ep56_sum_10_10, ex2_ep56_sum_9_9, ex2_ep56_sum_8_8,
      ex2_ep56_sum_7_7, ex2_ep56_sum_6_6, ex2_ep56_sum_5_5, ex2_ep56_sum_4_4, ex2_ep56_sum_3_3,
      ex2_ep56_sum_2_2, ex2_ep56_sum_1_1, ex2_ep56_sum_0_0
    )
    ex2_ep56_car_0_0 <= (ex2_a_expo[0] | ex2_c_expo[0])
    ex2_ep56_car_1_1 <= (ex2_a_expo[1] & ex2_c_expo[1])
    ex2_ep56_car_2_2 <= (ex2_a_expo[2] & ex2_c_expo[2])
    ex2_ep56_car_3_3 <= (ex2_a_expo[3] | ex2_c_expo[3])
    ex2_ep56_car_4_4 <= (ex2_a_expo[4] | ex2_c_expo[4])
    ex2_ep56_car_5_5 <= (ex2_a_expo[5] | ex2_c_expo[5])
    ex2_ep56_car_6_6 <= (ex2_a_expo[6] & ex2_c_expo[6])
    ex2_ep56_car_7_7 <= (ex2_a_expo[7] & ex2_c_expo[7])
    ex2_ep56_car_8_8 <= (ex2_a_expo[8] & ex2_c_expo[8])
    ex2_ep56_car_9_9 <= (ex2_a_expo[9] & ex2_c_expo[9])
    ex2_ep56_car_10_10 <= (ex2_a_expo[10] | ex2_c_expo[10])
    ex2_ep56_car_11_11 <= (ex2_a_expo[11] | ex2_c_expo[11])
    ex2_ep56_car <= cat(
      ex2_ep56_car_11_11, ex2_ep56_car_10_10, ex2_ep56_car_9_9, ex2_ep56_car_8_8, ex2_ep56_car_7_7,
      ex2_ep56_car_6_6, ex2_ep56_car_5_5, ex2_ep56_car_4_4, ex2_ep56_car_3_3, ex2_ep56_car_2_2,
      ex2_ep56_car_1_1, ex2_ep56_car_0_0
    )
    ex2_ep56_p_0_0 <= ex2_ep56_sum_0_0
    _ex2_ep56_p_12_1_11 = cat(
      ex2_ep56_sum_12_12, ex2_ep56_sum_11_11, ex2_ep56_sum_10_10, ex2_ep56_sum_9_9, ex2_ep56_sum_8_8,
      ex2_ep56_sum_7_7, ex2_ep56_sum_6_6, ex2_ep56_sum_5_5, ex2_ep56_sum_4_4, ex2_ep56_sum_3_3,
      ex2_ep56_sum_2_2, ex2_ep56_sum_1_1
    )
    ex2_ep56_p_12_1 <= (_ex2_ep56_p_12_1_11 ^ ex2_ep56_car)
    ex2_ep56_p <= cat(ex2_ep56_p_12_1, ex2_ep56_p_0_0)
    ex2_ep56_s_0_0 <= ex2_ep56_p_0_0
    ex2_ep56_s_1_1 <= (ex2_ep56_sum_1_1 ^ ex2_ep56_car[0])
    _ex2_ep56_s_12_2_12 = cat(
      ex2_ep56_sum_12_12, ex2_ep56_sum_11_11, ex2_ep56_sum_10_10, ex2_ep56_sum_9_9, ex2_ep56_sum_8_8,
      ex2_ep56_sum_7_7, ex2_ep56_sum_6_6, ex2_ep56_sum_5_5, ex2_ep56_sum_4_4, ex2_ep56_sum_3_3,
      ex2_ep56_sum_2_2
    )
    ex2_ep56_s_12_2 <= ((_ex2_ep56_s_12_2_12 ^ ex2_ep56_car[11..1]) ^ ex2_ep56_c)
    ex2_ep56_s <= cat(ex2_ep56_s_12_2, ex2_ep56_s_1_1, ex2_ep56_s_0_0)
    ex2_ep56_g2_0_0 <= ex2_ep56_g[0]
    ex2_ep56_g2_1_1 <= (ex2_ep56_g[1] | (ex2_ep56_t[0] & ex2_ep56_g[0]))
    ex2_ep56_g2_2_2 <= (ex2_ep56_g[2] | (ex2_ep56_t[1] & ex2_ep56_g[1]))
    ex2_ep56_g2_3_3 <= (ex2_ep56_g[3] | (ex2_ep56_t[2] & ex2_ep56_g[2]))
    ex2_ep56_g2_4_4 <= (ex2_ep56_g[4] | (ex2_ep56_t[3] & ex2_ep56_g[3]))
    ex2_ep56_g2_5_5 <= (ex2_ep56_g[5] | (ex2_ep56_t[4] & ex2_ep56_g[4]))
    ex2_ep56_g2_6_6 <= (ex2_ep56_g[6] | (ex2_ep56_t[5] & ex2_ep56_g[5]))
    ex2_ep56_g2_7_7 <= (ex2_ep56_g[7] | (ex2_ep56_t[6] & ex2_ep56_g[6]))
    ex2_ep56_g2_8_8 <= (ex2_ep56_g[8] | (ex2_ep56_t[7] & ex2_ep56_g[7]))
    ex2_ep56_g2_9_9 <= (ex2_ep56_g[9] | (ex2_ep56_t[8] & ex2_ep56_g[8]))
    ex2_ep56_g2_10_10 <= (ex2_ep56_g[10] | (ex2_ep56_t[9] & ex2_ep56_g[9]))
    ex2_ep56_g2 <= cat(
      ex2_ep56_g2_10_10, ex2_ep56_g2_9_9, ex2_ep56_g2_8_8, ex2_ep56_g2_7_7, ex2_ep56_g2_6_6,
      ex2_ep56_g2_5_5, ex2_ep56_g2_4_4, ex2_ep56_g2_3_3, ex2_ep56_g2_2_2, ex2_ep56_g2_1_1,
      ex2_ep56_g2_0_0
    )
    ex2_ep56_t2_0_0 <= (ex2_ep56_t[1] & ex2_ep56_t[0])
    ex2_ep56_t2_1_1 <= (ex2_ep56_t[2] & ex2_ep56_t[1])
    ex2_ep56_t2_2_2 <= (ex2_ep56_t[3] & ex2_ep56_t[2])
    ex2_ep56_t2_3_3 <= (ex2_ep56_t[4] & ex2_ep56_t[3])
    ex2_ep56_t2_4_4 <= (ex2_ep56_t[5] & ex2_ep56_t[4])
    ex2_ep56_t2_5_5 <= (ex2_ep56_t[6] & ex2_ep56_t[5])
    ex2_ep56_t2_6_6 <= (ex2_ep56_t[7] & ex2_ep56_t[6])
    ex2_ep56_t2_7_7 <= (ex2_ep56_t[8] & ex2_ep56_t[7])
    ex2_ep56_t2_8_8 <= (ex2_ep56_t[9] & ex2_ep56_t[8])
    ex2_ep56_t2 <= cat(
      ex2_ep56_t2_8_8, ex2_ep56_t2_7_7, ex2_ep56_t2_6_6, ex2_ep56_t2_5_5, ex2_ep56_t2_4_4,
      ex2_ep56_t2_3_3, ex2_ep56_t2_2_2, ex2_ep56_t2_1_1, ex2_ep56_t2_0_0
    )
    ex2_ep56_g4_0_0 <= ex2_ep56_g2_0_0
    ex2_ep56_g4_1_1 <= ex2_ep56_g2_1_1
    ex2_ep56_g4_2_2 <= (ex2_ep56_g2_2_2 | (ex2_ep56_t2_0_0 & ex2_ep56_g2_0_0))
    ex2_ep56_g4_3_3 <= (ex2_ep56_g2_3_3 | (ex2_ep56_t2_1_1 & ex2_ep56_g2_1_1))
    ex2_ep56_g4_4_4 <= (ex2_ep56_g2_4_4 | (ex2_ep56_t2_2_2 & ex2_ep56_g2_2_2))
    ex2_ep56_g4_5_5 <= (ex2_ep56_g2_5_5 | (ex2_ep56_t2_3_3 & ex2_ep56_g2_3_3))
    ex2_ep56_g4_6_6 <= (ex2_ep56_g2_6_6 | (ex2_ep56_t2_4_4 & ex2_ep56_g2_4_4))
    ex2_ep56_g4_7_7 <= (ex2_ep56_g2_7_7 | (ex2_ep56_t2_5_5 & ex2_ep56_g2_5_5))
    ex2_ep56_g4_8_8 <= (ex2_ep56_g2_8_8 | (ex2_ep56_t2_6_6 & ex2_ep56_g2_6_6))
    ex2_ep56_g4_9_9 <= (ex2_ep56_g2_9_9 | (ex2_ep56_t2_7_7 & ex2_ep56_g2_7_7))
    ex2_ep56_g4_10_10 <= (ex2_ep56_g2_10_10 | (ex2_ep56_t2_8_8 & ex2_ep56_g2_8_8))
    ex2_ep56_g4 <= cat(
      ex2_ep56_g4_10_10, ex2_ep56_g4_9_9, ex2_ep56_g4_8_8, ex2_ep56_g4_7_7, ex2_ep56_g4_6_6,
      ex2_ep56_g4_5_5, ex2_ep56_g4_4_4, ex2_ep56_g4_3_3, ex2_ep56_g4_2_2, ex2_ep56_g4_1_1,
      ex2_ep56_g4_0_0
    )
    ex2_ep56_t4_0_0 <= (ex2_ep56_t2_2_2 & ex2_ep56_t2_0_0)
    ex2_ep56_t4_1_1 <= (ex2_ep56_t2_3_3 & ex2_ep56_t2_1_1)
    ex2_ep56_t4_2_2 <= (ex2_ep56_t2_4_4 & ex2_ep56_t2_2_2)
    ex2_ep56_t4_3_3 <= (ex2_ep56_t2_5_5 & ex2_ep56_t2_3_3)
    ex2_ep56_t4_4_4 <= (ex2_ep56_t2_6_6 & ex2_ep56_t2_4_4)
    ex2_ep56_t4_5_5 <= (ex2_ep56_t2_7_7 & ex2_ep56_t2_5_5)
    ex2_ep56_t4_6_6 <= (ex2_ep56_t2_8_8 & ex2_ep56_t2_6_6)
    ex2_ep56_t4 <= cat(
      ex2_ep56_t4_6_6, ex2_ep56_t4_5_5, ex2_ep56_t4_4_4, ex2_ep56_t4_3_3, ex2_ep56_t4_2_2,
      ex2_ep56_t4_1_1, ex2_ep56_t4_0_0
    )
    ex2_ep56_g8_0_0 <= ex2_ep56_g4_0_0
    ex2_ep56_g8_1_1 <= ex2_ep56_g4_1_1
    ex2_ep56_g8_2_2 <= ex2_ep56_g4_2_2
    ex2_ep56_g8_3_3 <= ex2_ep56_g4_3_3
    ex2_ep56_g8_4_4 <= (ex2_ep56_g4_4_4 | (ex2_ep56_t4_0_0 & ex2_ep56_g4_0_0))
    ex2_ep56_g8_5_5 <= (ex2_ep56_g4_5_5 | (ex2_ep56_t4_1_1 & ex2_ep56_g4_1_1))
    ex2_ep56_g8_6_6 <= (ex2_ep56_g4_6_6 | (ex2_ep56_t4_2_2 & ex2_ep56_g4_2_2))
    ex2_ep56_g8_7_7 <= (ex2_ep56_g4_7_7 | (ex2_ep56_t4_3_3 & ex2_ep56_g4_3_3))
    ex2_ep56_g8_8_8 <= (ex2_ep56_g4_8_8 | (ex2_ep56_t4_4_4 & ex2_ep56_g4_4_4))
    ex2_ep56_g8_9_9 <= (ex2_ep56_g4_9_9 | (ex2_ep56_t4_5_5 & ex2_ep56_g4_5_5))
    ex2_ep56_g8_10_10 <= (ex2_ep56_g4_10_10 | (ex2_ep56_t4_6_6 & ex2_ep56_g4_6_6))
    ex2_ep56_g8 <= cat(
      ex2_ep56_g8_10_10, ex2_ep56_g8_9_9, ex2_ep56_g8_8_8, ex2_ep56_g8_7_7, ex2_ep56_g8_6_6,
      ex2_ep56_g8_5_5, ex2_ep56_g8_4_4, ex2_ep56_g8_3_3, ex2_ep56_g8_2_2, ex2_ep56_g8_1_1,
      ex2_ep56_g8_0_0
    )
    ex2_ep56_t8_0_0 <= (ex2_ep56_t4_4_4 & ex2_ep56_t4_0_0)
    ex2_ep56_t8_1_1 <= (ex2_ep56_t4_5_5 & ex2_ep56_t4_1_1)
    ex2_ep56_t8_2_2 <= (ex2_ep56_t4_6_6 & ex2_ep56_t4_2_2)
    ex2_ep56_t8 <= cat(ex2_ep56_t8_2_2, ex2_ep56_t8_1_1, ex2_ep56_t8_0_0)
    ex2_ep56_c_0_0 <= ex2_ep56_g8_0_0
    ex2_ep56_c_1_1 <= ex2_ep56_g8_1_1
    ex2_ep56_c_2_2 <= ex2_ep56_g8_2_2
    ex2_ep56_c_3_3 <= ex2_ep56_g8_3_3
    ex2_ep56_c_4_4 <= ex2_ep56_g8_4_4
    ex2_ep56_c_5_5 <= ex2_ep56_g8_5_5
    ex2_ep56_c_6_6 <= ex2_ep56_g8_6_6
    ex2_ep56_c_7_7 <= ex2_ep56_g8_7_7
    ex2_ep56_c_8_8 <= (ex2_ep56_g8_8_8 | (ex2_ep56_t8_0_0 & ex2_ep56_g8_0_0))
    ex2_ep56_c_9_9 <= (ex2_ep56_g8_9_9 | (ex2_ep56_t8_1_1 & ex2_ep56_g8_1_1))
    ex2_ep56_c_10_10 <= (ex2_ep56_g8_10_10 | (ex2_ep56_t8_2_2 & ex2_ep56_g8_2_2))
    ex2_ep56_c <= cat(
      ex2_ep56_c_10_10, ex2_ep56_c_9_9, ex2_ep56_c_8_8, ex2_ep56_c_7_7, ex2_ep56_c_6_6,
      ex2_ep56_c_5_5, ex2_ep56_c_4_4, ex2_ep56_c_3_3, ex2_ep56_c_2_2, ex2_ep56_c_1_1, ex2_ep56_c_0_0
    )
    ex2_from_k <= lit(0x4a1, width: 13)
    act_spare_unused_0_0 <= act_lat_dout[0]
    act_spare_unused_1_1 <= act_lat_dout[1]
    act_spare_unused_2_2 <= act_lat_dout[3]
    act_spare_unused_3_3 <= act_lat_dout[4]
    act_spare_unused <= cat(act_spare_unused_3_3, act_spare_unused_2_2, act_spare_unused_1_1, act_spare_unused_0_0)
  end
end
