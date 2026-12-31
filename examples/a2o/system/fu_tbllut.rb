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

# dev/verilog/work/fu_tbllut.v:33 (fixed configuration)
class FuTbllut < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_tbllut"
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
  input :si
  output :so
  input :ex2_act
  input :f_fmt_ex2_b_frac, width: 6
  input :f_fmt_ex3_b_frac, width: 16
  input :f_tbe_ex3_expo_lsb
  input :f_tbe_ex3_est_recip
  input :f_tbe_ex3_est_rsqrt
  input :f_tbe_ex4_recip_ue1
  input :f_tbe_ex4_lu_sh
  input :f_tbe_ex4_match_en_sp
  input :f_tbe_ex4_match_en_dp
  input :f_tbe_ex4_recip_2046
  input :f_tbe_ex4_recip_2045
  input :f_tbe_ex4_recip_2044
  output :f_tbl_ex6_est_frac, width: 27
  output :f_tbl_ex5_unf_expo
  output :f_tbl_ex6_recip_den

  wire :ex5_unf_expo
  wire :ex3_f, width: 6
  wire :ex3_sel_recip
  wire :ex3_sel_rsqte
  wire :ex3_sel_rsqto
  wire :ex3_est, width: 20
  wire :ex3_est_recip, width: 20
  wire :ex3_est_rsqte, width: 20
  wire :ex3_est_rsqto, width: 20
  wire :ex3_rng, width: 15
  wire :ex3_rng_recip, width: 15
  wire :ex3_rng_rsqte, width: 15
  wire :ex3_rng_rsqto, width: 15
  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :sg_0
  wire :ex3_act
  wire :ex4_act
  wire :ex5_act
  wire :spare_unused, width: 4
  wire :ex3_lut_so, width: 6
  wire :ex3_lut_si, width: 6
  wire :act_so, width: 7
  wire :act_si, width: 7
  wire :ex4_lut_e_so, width: 20
  wire :ex4_lut_e_si, width: 20
  wire :ex4_lut_r_so, width: 15
  wire :ex4_lut_r_si, width: 15
  wire :ex4_lut_b_so, width: 16
  wire :ex4_lut_b_si, width: 16
  wire :ex4_rng, width: 15
  wire :ex4_rng_b, width: 15
  wire :ex4_est, width: 20
  wire :ex4_est_b, width: 20
  wire :ex4_bop, width: 16
  wire :ex4_bop_b, width: 16
  wire :ex4_tbl_sum, width: 37
  wire :ex4_tbl_car, width: 36
  wire :ex5_tbl_sum, width: 39
  wire :ex5_tbl_car, width: 39
  wire :ex5_lut_so, width: 80
  wire :ex5_lut_si, width: 80
  wire :ex6_lut_so, width: 28
  wire :ex6_lut_si, width: 28
  wire :ex5_lu, width: 28
  wire :ex5_lux, width: 28
  wire :ex5_lu_nrm, width: 27
  wire :ex6_lu, width: 27
  wire :lua_p, width: 28
  wire :lua_t, width: 37
  wire :lua_g, width: 38
  wire :lua_g2, width: 38
  wire :lua_g4, width: 36
  wire :lua_g8, width: 32
  wire :lua_t2, width: 36
  wire :lua_t4, width: 32
  wire :lua_t8, width: 28
  wire :lua_gt8, width: 28
  wire :lua_s0_b, width: 28
  wire :lua_s1_b, width: 28
  wire :lua_g16, width: 4
  wire :lua_t16, width: 2
  wire :lua_c32
  wire :lua_c24
  wire :lua_c16
  wire :lua_c08
  wire :ex5_recip_den
  wire :ex6_recip_den
  wire :ex5_lu_sh
  wire :ex5_recip_ue1
  wire :ex5_recip_2044
  wire :ex5_recip_2046
  wire :ex5_recip_2045
  wire :ex5_recip_2044_dp
  wire :ex5_recip_2046_dp
  wire :ex5_recip_2045_dp
  wire :ex5_recip_2044_sp
  wire :ex5_recip_2046_sp
  wire :ex5_recip_2045_sp
  wire :ex5_shlft_1
  wire :ex5_shlft_0
  wire :ex5_shrgt_1
  wire :ex5_shrgt_2
  wire :ex5_match_en_sp
  wire :ex5_match_en_dp
  wire :tbl_ex4_d1clk
  wire :tbl_ex4_d2clk
  wire :tbl_ex5_d1clk
  wire :tbl_ex5_d2clk
  wire :tbl_ex4_lclk
  wire :tbl_ex5_lclk
  wire :unused
  wire :ex5_tbl_sum_b, width: 37
  wire :ex5_tbl_car_b, width: 36
  wire :ex5_match_en_sp_b
  wire :ex5_match_en_dp_b
  wire :ex5_recip_2046_b
  wire :ex5_recip_2045_b
  wire :ex5_recip_2044_b
  wire :ex5_lu_sh_b
  wire :ex5_recip_ue1_b
  wire :ex5_sp_chop_24
  wire :ex5_sp_chop_23
  wire :ex5_sp_chop_22
  wire :ex5_sp_chop_21
  wire :ex3_lut_lat_d_mode
  wire :ex3_lut_lat_delay_lclkr
  wire :ex3_lut_lat_mpw1_b
  wire :ex3_lut_lat_mpw2_b
  wire :ex3_lut_lat_dout, width: 6
  wire :ftbe_est, width: 20
  wire :ftbe_rng, width: 15
  wire :ftbo_est, width: 20
  wire :ftbo_rng, width: 15
  wire :ftbr_est, width: 20
  wire :ftbr_rng, width: 15
  wire :ex4_lut_e_lat_qb, width: 20
  wire :ex4_lut_r_lat_qb, width: 15
  wire :ex4_lut_b_lat_qb, width: 16
  wire :ftbm_z, width: 21
  wire :ftbm_tbl_sum, width: 37
  wire :ftbm_tbl_car, width: 36
  wire :ex5_lut_lat_d, width: 80
  wire :ex5_lut_lat_qb, width: 80
  wire :ex6_lut_lat_d_mode
  wire :ex6_lut_lat_delay_lclkr
  wire :ex6_lut_lat_mpw1_b
  wire :ex6_lut_lat_mpw2_b
  wire :ex6_lut_lat_din, width: 28
  wire :ex6_lut_lat_dout, width: 28
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_mpw2_b
  wire :act_lat_din, width: 7
  wire :act_lat_dout, width: 7
  wire :tbl_ex4_lcb_delay_lclkr
  wire :tbl_ex4_lcb_mpw1_b
  wire :tbl_ex4_lcb_mpw2_b
  wire :tbl_ex5_lcb_delay_lclkr
  wire :tbl_ex5_lcb_mpw1_b
  wire :tbl_ex5_lcb_mpw2_b
  wire :ex5_tbl_sum_38_2, width: 37
  wire :ex5_tbl_car_38_3, width: 36
  wire :lua_g2_0_0
  wire :lua_g2_1_1
  wire :lua_g2_2_2
  wire :lua_g2_3_3
  wire :lua_g2_4_4
  wire :lua_g2_5_5
  wire :lua_g2_6_6
  wire :lua_g2_7_7
  wire :lua_g2_8_8
  wire :lua_g2_9_9
  wire :lua_g2_10_10
  wire :lua_g2_11_11
  wire :lua_g2_12_12
  wire :lua_g2_13_13
  wire :lua_g2_14_14
  wire :lua_g2_15_15
  wire :lua_g2_16_16
  wire :lua_g2_17_17
  wire :lua_g2_18_18
  wire :lua_g2_19_19
  wire :lua_g2_20_20
  wire :lua_g2_21_21
  wire :lua_g2_22_22
  wire :lua_g2_23_23
  wire :lua_g2_24_24
  wire :lua_g2_25_25
  wire :lua_g2_26_26
  wire :lua_g2_27_27
  wire :lua_g2_28_28
  wire :lua_g2_29_29
  wire :lua_g2_30_30
  wire :lua_g2_31_31
  wire :lua_g2_32_32
  wire :lua_g2_33_33
  wire :lua_g2_34_34
  wire :lua_g2_35_35
  wire :lua_g2_36_36
  wire :lua_g2_37_37
  wire :lua_t2_0_0
  wire :lua_t2_1_1
  wire :lua_t2_2_2
  wire :lua_t2_3_3
  wire :lua_t2_4_4
  wire :lua_t2_5_5
  wire :lua_t2_6_6
  wire :lua_t2_7_7
  wire :lua_t2_8_8
  wire :lua_t2_9_9
  wire :lua_t2_10_10
  wire :lua_t2_11_11
  wire :lua_t2_12_12
  wire :lua_t2_13_13
  wire :lua_t2_14_14
  wire :lua_t2_15_15
  wire :lua_t2_16_16
  wire :lua_t2_17_17
  wire :lua_t2_18_18
  wire :lua_t2_19_19
  wire :lua_t2_20_20
  wire :lua_t2_21_21
  wire :lua_t2_22_22
  wire :lua_t2_23_23
  wire :lua_t2_24_24
  wire :lua_t2_25_25
  wire :lua_t2_26_26
  wire :lua_t2_27_27
  wire :lua_t2_28_28
  wire :lua_t2_29_29
  wire :lua_t2_30_30
  wire :lua_t2_31_31
  wire :lua_t2_32_32
  wire :lua_t2_33_33
  wire :lua_t2_34_34
  wire :lua_t2_35_35
  wire :lua_g4_0_0
  wire :lua_g4_1_1
  wire :lua_g4_2_2
  wire :lua_g4_3_3
  wire :lua_g4_4_4
  wire :lua_g4_5_5
  wire :lua_g4_6_6
  wire :lua_g4_7_7
  wire :lua_g4_8_8
  wire :lua_g4_9_9
  wire :lua_g4_10_10
  wire :lua_g4_11_11
  wire :lua_g4_12_12
  wire :lua_g4_13_13
  wire :lua_g4_14_14
  wire :lua_g4_15_15
  wire :lua_g4_16_16
  wire :lua_g4_17_17
  wire :lua_g4_18_18
  wire :lua_g4_19_19
  wire :lua_g4_20_20
  wire :lua_g4_21_21
  wire :lua_g4_22_22
  wire :lua_g4_23_23
  wire :lua_g4_24_24
  wire :lua_g4_25_25
  wire :lua_g4_26_26
  wire :lua_g4_27_27
  wire :lua_g4_28_28
  wire :lua_g4_29_29
  wire :lua_g4_30_30
  wire :lua_g4_31_31
  wire :lua_g4_32_32
  wire :lua_g4_33_33
  wire :lua_g4_34_34
  wire :lua_g4_35_35
  wire :lua_t4_0_0
  wire :lua_t4_1_1
  wire :lua_t4_2_2
  wire :lua_t4_3_3
  wire :lua_t4_4_4
  wire :lua_t4_5_5
  wire :lua_t4_6_6
  wire :lua_t4_7_7
  wire :lua_t4_8_8
  wire :lua_t4_9_9
  wire :lua_t4_10_10
  wire :lua_t4_11_11
  wire :lua_t4_12_12
  wire :lua_t4_13_13
  wire :lua_t4_14_14
  wire :lua_t4_15_15
  wire :lua_t4_16_16
  wire :lua_t4_17_17
  wire :lua_t4_18_18
  wire :lua_t4_19_19
  wire :lua_t4_20_20
  wire :lua_t4_21_21
  wire :lua_t4_22_22
  wire :lua_t4_23_23
  wire :lua_t4_24_24
  wire :lua_t4_25_25
  wire :lua_t4_26_26
  wire :lua_t4_27_27
  wire :lua_t4_28_28
  wire :lua_t4_29_29
  wire :lua_t4_30_30
  wire :lua_t4_31_31
  wire :lua_g8_0_0
  wire :lua_g8_1_1
  wire :lua_g8_2_2
  wire :lua_g8_3_3
  wire :lua_g8_4_4
  wire :lua_g8_5_5
  wire :lua_g8_6_6
  wire :lua_g8_7_7
  wire :lua_g8_8_8
  wire :lua_g8_9_9
  wire :lua_g8_10_10
  wire :lua_g8_11_11
  wire :lua_g8_12_12
  wire :lua_g8_13_13
  wire :lua_g8_14_14
  wire :lua_g8_15_15
  wire :lua_g8_16_16
  wire :lua_g8_17_17
  wire :lua_g8_18_18
  wire :lua_g8_19_19
  wire :lua_g8_20_20
  wire :lua_g8_21_21
  wire :lua_g8_22_22
  wire :lua_g8_23_23
  wire :lua_g8_24_24
  wire :lua_g8_25_25
  wire :lua_g8_26_26
  wire :lua_g8_27_27
  wire :lua_g8_28_28
  wire :lua_g8_29_29
  wire :lua_g8_30_30
  wire :lua_g8_31_31
  wire :lua_t8_0_0
  wire :lua_t8_1_1
  wire :lua_t8_2_2
  wire :lua_t8_3_3
  wire :lua_t8_4_4
  wire :lua_t8_5_5
  wire :lua_t8_6_6
  wire :lua_t8_7_7
  wire :lua_t8_8_8
  wire :lua_t8_9_9
  wire :lua_t8_10_10
  wire :lua_t8_11_11
  wire :lua_t8_12_12
  wire :lua_t8_13_13
  wire :lua_t8_14_14
  wire :lua_t8_15_15
  wire :lua_t8_16_16
  wire :lua_t8_17_17
  wire :lua_t8_18_18
  wire :lua_t8_19_19
  wire :lua_t8_20_20
  wire :lua_t8_21_21
  wire :lua_t8_22_22
  wire :lua_t8_23_23
  wire :lua_t8_24_24
  wire :lua_t8_25_25
  wire :lua_t8_26_26
  wire :lua_t8_27_27
  wire :ex5_lu_0_0
  wire :ex5_lu_1_1
  wire :ex5_lu_2_2
  wire :ex5_lu_3_3
  wire :ex5_lu_4_4
  wire :ex5_lu_5_5
  wire :ex5_lu_6_6
  wire :ex5_lu_7_7
  wire :ex5_lu_8_8
  wire :ex5_lu_9_9
  wire :ex5_lu_10_10
  wire :ex5_lu_11_11
  wire :ex5_lu_12_12
  wire :ex5_lu_13_13
  wire :ex5_lu_14_14
  wire :ex5_lu_15_15
  wire :ex5_lu_16_16
  wire :ex5_lu_17_17
  wire :ex5_lu_18_18
  wire :ex5_lu_19_19
  wire :ex5_lu_20_20
  wire :ex5_lu_21_21
  wire :ex5_lu_22_22
  wire :ex5_lu_23_23
  wire :ex5_lu_24_24
  wire :ex5_lu_25_25
  wire :ex5_lu_26_26
  wire :ex5_lu_27_27
  wire :lua_g16_0_0
  wire :lua_g16_1_1
  wire :lua_g16_2_2
  wire :lua_g16_3_3
  wire :lua_t16_0_0
  wire :lua_t16_1_1
  wire :ex5_lux_2_0, width: 3
  wire :ex5_lux_3_3
  wire :ex5_lux_4_4
  wire :ex5_lux_5_5
  wire :ex5_lux_6_6
  wire :ex5_lux_27_7, width: 21
  wire :spare_unused_0_0
  wire :spare_unused_1_1
  wire :spare_unused_2_2
  wire :spare_unused_3_3

  instance :ex3_lut_lat, TriRlmregP3
  port :vdd => [:ex3_lut_lat, :vd]
  port :gnd => [:ex3_lut_lat, :gd]
  port :clk => [:ex3_lut_lat, :clk]
  port :rst => [:ex3_lut_lat, :rst]
  port :ex2_act => [:ex3_lut_lat, :act]
  port :force_t => [:ex3_lut_lat, :force_t]
  port :thold_0_b => [:ex3_lut_lat, :thold_b]
  port :ex3_lut_lat_d_mode => [:ex3_lut_lat, :d_mode]
  port :sg_0 => [:ex3_lut_lat, :sg]
  port :ex3_lut_lat_delay_lclkr => [:ex3_lut_lat, :delay_lclkr]
  port :ex3_lut_lat_mpw1_b => [:ex3_lut_lat, :mpw1_b]
  port :ex3_lut_lat_mpw2_b => [:ex3_lut_lat, :mpw2_b]
  port :ex3_lut_si => [:ex3_lut_lat, :scin]
  port :f_fmt_ex2_b_frac => [:ex3_lut_lat, :din]
  port [:ex3_lut_lat, :scout] => :ex3_lut_so
  port [:ex3_lut_lat, :dout] => :ex3_lut_lat_dout

  instance :ftbe, FuTblsqe
  port :ex3_f => [:ftbe, :f]
  port [:ftbe, :est] => :ftbe_est
  port [:ftbe, :rng] => :ftbe_rng

  instance :ftbo, FuTblsqo
  port :ex3_f => [:ftbo, :f]
  port [:ftbo, :est] => :ftbo_est
  port [:ftbo, :rng] => :ftbo_rng

  instance :ftbr, FuTblres
  port :ex3_f => [:ftbr, :f]
  port [:ftbr, :est] => :ftbr_est
  port [:ftbr, :rng] => :ftbr_rng

  instance :ex4_lut_e_lat, TriInvNlats437
  port :vdd => [:ex4_lut_e_lat, :vd]
  port :gnd => [:ex4_lut_e_lat, :gd]
  port :clk => [:ex4_lut_e_lat, :clk]
  port :rst => [:ex4_lut_e_lat, :rst]
  port :tbl_ex4_d1clk => [:ex4_lut_e_lat, :d1clk]
  port :tbl_ex4_d2clk => [:ex4_lut_e_lat, :d2clk]
  port :ex4_lut_e_si => [:ex4_lut_e_lat, :scanin]
  port [:ex4_lut_e_lat, :scanout] => :ex4_lut_e_so
  port :ex3_est => [:ex4_lut_e_lat, :d]
  port [:ex4_lut_e_lat, :qb] => :ex4_lut_e_lat_qb

  instance :ex4_lut_r_lat, TriInvNlats406
  port :vdd => [:ex4_lut_r_lat, :vd]
  port :gnd => [:ex4_lut_r_lat, :gd]
  port :clk => [:ex4_lut_r_lat, :clk]
  port :rst => [:ex4_lut_r_lat, :rst]
  port :tbl_ex4_d1clk => [:ex4_lut_r_lat, :d1clk]
  port :tbl_ex4_d2clk => [:ex4_lut_r_lat, :d2clk]
  port :ex4_lut_r_si => [:ex4_lut_r_lat, :scanin]
  port [:ex4_lut_r_lat, :scanout] => :ex4_lut_r_so
  port :ex3_rng => [:ex4_lut_r_lat, :d]
  port [:ex4_lut_r_lat, :qb] => :ex4_lut_r_lat_qb

  instance :ex4_lut_b_lat, TriInvNlats438
  port :vdd => [:ex4_lut_b_lat, :vd]
  port :gnd => [:ex4_lut_b_lat, :gd]
  port :clk => [:ex4_lut_b_lat, :clk]
  port :rst => [:ex4_lut_b_lat, :rst]
  port :tbl_ex4_d1clk => [:ex4_lut_b_lat, :d1clk]
  port :tbl_ex4_d2clk => [:ex4_lut_b_lat, :d2clk]
  port :ex4_lut_b_si => [:ex4_lut_b_lat, :scanin]
  port [:ex4_lut_b_lat, :scanout] => :ex4_lut_b_so
  port :f_fmt_ex3_b_frac => [:ex4_lut_b_lat, :d]
  port [:ex4_lut_b_lat, :qb] => :ex4_lut_b_lat_qb

  instance :ftbm, TriFuTblmul
  port :vdd => [:ftbm, :vdd]
  port :gnd => [:ftbm, :gnd]
  port :ex4_rng => [:ftbm, :x]
  port :ex4_bop => [:ftbm, :y]
  port :ftbm_z => [:ftbm, :z]
  port [:ftbm, :tbl_sum] => :ftbm_tbl_sum
  port [:ftbm, :tbl_car] => :ftbm_tbl_car

  instance :ex5_lut_lat, TriInvNlats439
  port :vdd => [:ex5_lut_lat, :vd]
  port :gnd => [:ex5_lut_lat, :gd]
  port :clk => [:ex5_lut_lat, :clk]
  port :rst => [:ex5_lut_lat, :rst]
  port :tbl_ex5_d1clk => [:ex5_lut_lat, :d1clk]
  port :tbl_ex5_d2clk => [:ex5_lut_lat, :d2clk]
  port :ex5_lut_si => [:ex5_lut_lat, :scanin]
  port [:ex5_lut_lat, :scanout] => :ex5_lut_so
  port :ex5_lut_lat_d => [:ex5_lut_lat, :d]
  port [:ex5_lut_lat, :qb] => :ex5_lut_lat_qb

  instance :ex6_lut_lat, TriRlmregP424
  port :vdd => [:ex6_lut_lat, :vd]
  port :gnd => [:ex6_lut_lat, :gd]
  port :clk => [:ex6_lut_lat, :clk]
  port :rst => [:ex6_lut_lat, :rst]
  port :ex5_act => [:ex6_lut_lat, :act]
  port :force_t => [:ex6_lut_lat, :force_t]
  port :thold_0_b => [:ex6_lut_lat, :thold_b]
  port :ex6_lut_lat_d_mode => [:ex6_lut_lat, :d_mode]
  port :sg_0 => [:ex6_lut_lat, :sg]
  port :ex6_lut_lat_delay_lclkr => [:ex6_lut_lat, :delay_lclkr]
  port :ex6_lut_lat_mpw1_b => [:ex6_lut_lat, :mpw1_b]
  port :ex6_lut_lat_mpw2_b => [:ex6_lut_lat, :mpw2_b]
  port :ex6_lut_si => [:ex6_lut_lat, :scin]
  port :ex6_lut_lat_din => [:ex6_lut_lat, :din]
  port [:ex6_lut_lat, :scout] => :ex6_lut_so
  port [:ex6_lut_lat, :dout] => :ex6_lut_lat_dout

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

  instance :act_lat, TriRlmregP31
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

  instance :tbl_ex4_lcb, TriLcbnd
  port :vdd => [:tbl_ex4_lcb, :vd]
  port :gnd => [:tbl_ex4_lcb, :gd]
  port :ex3_act => [:tbl_ex4_lcb, :act]
  port :tbl_ex4_lcb_delay_lclkr => [:tbl_ex4_lcb, :delay_lclkr]
  port :tbl_ex4_lcb_mpw1_b => [:tbl_ex4_lcb, :mpw1_b]
  port :tbl_ex4_lcb_mpw2_b => [:tbl_ex4_lcb, :mpw2_b]
  port :clk => [:tbl_ex4_lcb, :clk]
  port :rst => [:tbl_ex4_lcb, :rst]
  port :force_t => [:tbl_ex4_lcb, :force_t]
  port :sg_0 => [:tbl_ex4_lcb, :sg]
  port :thold_0_b => [:tbl_ex4_lcb, :thold_b]
  port [:tbl_ex4_lcb, :d1clk] => :tbl_ex4_d1clk
  port [:tbl_ex4_lcb, :d2clk] => :tbl_ex4_d2clk
  port [:tbl_ex4_lcb, :lclk] => :tbl_ex4_lclk

  instance :tbl_ex5_lcb, TriLcbnd
  port :vdd => [:tbl_ex5_lcb, :vd]
  port :gnd => [:tbl_ex5_lcb, :gd]
  port :ex4_act => [:tbl_ex5_lcb, :act]
  port :tbl_ex5_lcb_delay_lclkr => [:tbl_ex5_lcb, :delay_lclkr]
  port :tbl_ex5_lcb_mpw1_b => [:tbl_ex5_lcb, :mpw1_b]
  port :tbl_ex5_lcb_mpw2_b => [:tbl_ex5_lcb, :mpw2_b]
  port :clk => [:tbl_ex5_lcb, :clk]
  port :rst => [:tbl_ex5_lcb, :rst]
  port :force_t => [:tbl_ex5_lcb, :force_t]
  port :sg_0 => [:tbl_ex5_lcb, :sg]
  port :thold_0_b => [:tbl_ex5_lcb, :thold_b]
  port [:tbl_ex5_lcb, :d1clk] => :tbl_ex5_d1clk
  port [:tbl_ex5_lcb, :d2clk] => :tbl_ex5_d2clk
  port [:tbl_ex5_lcb, :lclk] => :tbl_ex5_lclk

  behavior do
    unused <= (reduce_or(cat(lua_g8_3_3, lua_g8_2_2, lua_g8_1_1)) | reduce_or(cat(lua_g4_3_3, lua_g4_2_2, lua_g4_1_1)))
    ex3_sel_recip <= f_tbe_ex3_est_recip
    ex3_sel_rsqte <= (f_tbe_ex3_est_rsqrt & (~f_tbe_ex3_expo_lsb))
    ex3_sel_rsqto <= (f_tbe_ex3_est_rsqrt & f_tbe_ex3_expo_lsb)
    ex3_est <= (((ex3_sel_recip.replicate(20) & ex3_est_recip) | (ex3_sel_rsqte.replicate(20) & ex3_est_rsqte)) | (ex3_sel_rsqto.replicate(20) & ex3_est_rsqto))
    ex3_rng <= (((ex3_sel_recip.replicate(15) & ex3_rng_recip) | (ex3_sel_rsqte.replicate(15) & ex3_rng_rsqte)) | (ex3_sel_rsqto.replicate(15) & ex3_rng_rsqto))
    ex4_est <= (~ex4_est_b)
    ex4_rng <= (~ex4_rng_b)
    ex4_bop <= (~ex4_bop_b)
    ex5_match_en_sp <= (~ex5_match_en_sp_b)
    ex5_match_en_dp <= (~ex5_match_en_dp_b)
    ex5_recip_2046 <= (~ex5_recip_2046_b)
    ex5_recip_2045 <= (~ex5_recip_2045_b)
    ex5_recip_2044 <= (~ex5_recip_2044_b)
    ex5_lu_sh <= (~ex5_lu_sh_b)
    ex5_recip_ue1 <= (~ex5_recip_ue1_b)
    lua_p <= ((~ex5_tbl_sum_b[36..9]) ^ (~ex5_tbl_car_b[35..8]))
    lua_t <= (cat((~ex5_tbl_sum_b[35..0]), lit(0, width: 1)) | cat((~ex5_tbl_car_b[34..0]), lit(0, width: 1), lit(0, width: 1)))
    lua_g <= (cat((~ex5_tbl_sum_b[35..0]), lit(0, width: 1), lit(0, width: 1)) & cat((~ex5_tbl_car_b[34..0]), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1)))
    _lua_gt8_1 = cat(
      lua_g8_31_31, lua_g8_30_30, lua_g8_29_29, lua_g8_28_28, lua_g8_27_27, lua_g8_26_26,
      lua_g8_25_25, lua_g8_24_24, lua_g8_23_23, lua_g8_22_22, lua_g8_21_21, lua_g8_20_20,
      lua_g8_19_19, lua_g8_18_18, lua_g8_17_17, lua_g8_16_16, lua_g8_15_15, lua_g8_14_14,
      lua_g8_13_13, lua_g8_12_12, lua_g8_11_11, lua_g8_10_10, lua_g8_9_9, lua_g8_8_8, lua_g8_7_7,
      lua_g8_6_6, lua_g8_5_5, lua_g8_4_4
    )
    lua_gt8 <= (_lua_gt8_1 | lua_t8)
    lua_s1_b <= (~(lua_p ^ lua_gt8))
    lua_s0_b <= (~(lua_p ^ _lua_gt8_1))
    lua_c32 <= lua_g16_0_0
    lua_c24 <= lua_g16_1_1
    lua_c16 <= (lua_g16_2_2 | (lua_t16_0_0 & lua_g16_0_0))
    lua_c08 <= (lua_g16_3_3 | (lua_t16_1_1 & lua_g16_1_1))
    ex5_recip_2044_dp <= ((ex5_recip_2044 & ex5_match_en_dp) & (~ex5_recip_ue1))
    ex5_recip_2045_dp <= ((ex5_recip_2045 & ex5_match_en_dp) & (~ex5_recip_ue1))
    ex5_recip_2046_dp <= ((ex5_recip_2046 & ex5_match_en_dp) & (~ex5_recip_ue1))
    ex5_recip_2044_sp <= ((ex5_recip_2044 & ex5_match_en_sp) & (~ex5_recip_ue1))
    ex5_recip_2045_sp <= ((ex5_recip_2045 & ex5_match_en_sp) & (~ex5_recip_ue1))
    ex5_recip_2046_sp <= ((ex5_recip_2046 & ex5_match_en_sp) & (~ex5_recip_ue1))
    _ex5_recip_den_2 = (((ex5_recip_2046_sp | ex5_recip_2045_sp) | (ex5_lu_sh & ex5_recip_2044_sp)) | ex5_recip_2046_dp)
    ex5_recip_den <= ((_ex5_recip_den_2 | ex5_recip_2045_dp) | (ex5_lu_sh & ex5_recip_2044_dp))
    ex5_unf_expo <= ((ex5_match_en_sp | ex5_match_en_dp) & ((ex5_recip_2046 | ex5_recip_2045) | (ex5_recip_2044 & ex5_lu_sh)))
    f_tbl_ex5_unf_expo <= ex5_unf_expo
    ex5_shlft_1 <= (((~ex5_recip_2046_dp) & (~ex5_recip_2045_dp)) & (ex5_lu_sh & (~ex5_recip_2044_dp)))
    ex5_shlft_0 <= (((~ex5_recip_2046_dp) & (~ex5_recip_2045_dp)) & (~(ex5_lu_sh & (~ex5_recip_2044_dp))))
    ex5_shrgt_1 <= ex5_recip_2045_dp
    ex5_shrgt_2 <= ex5_recip_2046_dp
    ex5_sp_chop_24 <= ((ex5_recip_2046_sp | ex5_recip_2045_sp) | ex5_recip_2044_sp)
    ex5_sp_chop_23 <= (ex5_recip_2046_sp | ex5_recip_2045_sp)
    ex5_sp_chop_22 <= ex5_recip_2046_sp
    ex5_sp_chop_21 <= lit(0, width: 1)
    _ex5_lu_nrm_3 = cat(
      ex5_lu_26_26, ex5_lu_25_25, ex5_lu_24_24, ex5_lu_23_23, ex5_lu_22_22, ex5_lu_21_21,
      ex5_lu_20_20, ex5_lu_19_19, ex5_lu_18_18, ex5_lu_17_17, ex5_lu_16_16, ex5_lu_15_15,
      ex5_lu_14_14, ex5_lu_13_13, ex5_lu_12_12, ex5_lu_11_11, ex5_lu_10_10, ex5_lu_9_9, ex5_lu_8_8,
      ex5_lu_7_7
    )
    _ex5_lu_nrm_4 = (ex5_shlft_1.replicate(27) & cat(_ex5_lu_nrm_3, ex5_lux_6_6, ex5_lux_5_5, ex5_lux_4_4, ex5_lux_3_3, ex5_lux_2_0))
    _ex5_lu_nrm_5 = cat(
      ex5_lux_27_7, ex5_lux_6_6, ex5_lux_5_5, ex5_lux_4_4, ex5_lux_3_3, cat(ex5_lu_2_2, ex5_lu_1_1)
    )
    _ex5_lu_nrm_6 = cat(
      lit(0, width: 1),
      cat(ex5_lux_27_7, ex5_lux_6_6, ex5_lux_5_5, ex5_lux_4_4, ex5_lux_3_3, ex5_lu_2_2)
    )
    _ex5_lu_nrm_7 = ((_ex5_lu_nrm_4 | (ex5_shlft_0.replicate(27) & _ex5_lu_nrm_5)) | (ex5_shrgt_1.replicate(27) & _ex5_lu_nrm_6))
    _ex5_lu_nrm_8 = cat(
      lit(0, width: 1), lit(0, width: 1),
      cat(ex5_lux_27_7, ex5_lux_6_6, ex5_lux_5_5, ex5_lux_4_4, ex5_lux_3_3)
    )
    ex5_lu_nrm <= (_ex5_lu_nrm_7 | (ex5_shrgt_2.replicate(27) & _ex5_lu_nrm_8))
    f_tbl_ex6_est_frac <= ex6_lu
    f_tbl_ex6_recip_den <= ex6_recip_den
    ex3_lut_si <= cat(ex3_lut_so[4..0], si)
    ex4_lut_e_si <= cat(ex4_lut_e_so[18..0], ex3_lut_so[5])
    ex4_lut_r_si <= cat(ex4_lut_r_so[13..0], ex4_lut_e_so[19])
    ex4_lut_b_si <= cat(ex4_lut_b_so[14..0], ex4_lut_r_so[14])
    ex5_lut_si <= cat(ex5_lut_so[78..0], ex4_lut_b_so[15])
    ex6_lut_si <= cat(ex6_lut_so[26..0], ex5_lut_so[79])
    act_si <= cat(act_so[5..0], ex6_lut_so[27])
    so <= act_so[6]
    ex3_lut_lat_d_mode <= lit(1, width: 1)
    ex3_lut_lat_delay_lclkr <= delay_lclkr[3]
    ex3_lut_lat_mpw1_b <= mpw1_b[3]
    ex3_lut_lat_mpw2_b <= mpw2_b[1]
    ex3_f <= ex3_lut_lat_dout
    ex3_est_rsqte <= ftbe_est
    ex3_rng_rsqte <= ftbe_rng
    ex3_est_rsqto <= ftbo_est
    ex3_rng_rsqto <= ftbo_rng
    ex3_est_recip <= ftbr_est
    ex3_rng_recip <= ftbr_rng
    ex4_est_b <= ex4_lut_e_lat_qb
    ex4_rng_b <= ex4_lut_r_lat_qb
    ex4_bop_b <= ex4_lut_b_lat_qb
    ftbm_z <= cat(lit(1, width: 1), ex4_est)
    ex4_tbl_sum <= ftbm_tbl_sum
    ex4_tbl_car <= ftbm_tbl_car
    ex5_lut_lat_d <= cat(
      ex4_tbl_sum, ex4_tbl_car, f_tbe_ex4_match_en_sp, f_tbe_ex4_match_en_dp, f_tbe_ex4_recip_2046,
      f_tbe_ex4_recip_2045, f_tbe_ex4_recip_2044, f_tbe_ex4_lu_sh, f_tbe_ex4_recip_ue1
    )
    ex5_recip_ue1_b <= ex5_lut_lat_qb[0]
    ex5_lu_sh_b <= ex5_lut_lat_qb[1]
    ex5_recip_2044_b <= ex5_lut_lat_qb[2]
    ex5_recip_2045_b <= ex5_lut_lat_qb[3]
    ex5_recip_2046_b <= ex5_lut_lat_qb[4]
    ex5_match_en_dp_b <= ex5_lut_lat_qb[5]
    ex5_match_en_sp_b <= ex5_lut_lat_qb[6]
    ex5_tbl_car_b <= ex5_lut_lat_qb[42..7]
    ex5_tbl_sum_b <= ex5_lut_lat_qb[79..43]
    ex6_lut_lat_d_mode <= lit(1, width: 1)
    ex6_lut_lat_delay_lclkr <= delay_lclkr[0]
    ex6_lut_lat_mpw1_b <= mpw1_b[0]
    ex6_lut_lat_mpw2_b <= mpw2_b[0]
    ex6_lut_lat_din <= cat(ex5_lu_nrm, ex5_recip_den)
    ex6_recip_den <= ex6_lut_lat_dout[0]
    ex6_lu <= ex6_lut_lat_dout[27..1]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_mpw2_b <= mpw2_b[1]
    act_lat_din <= cat(
      spare_unused_3_3, spare_unused_2_2, ex2_act, ex3_act, ex4_act, spare_unused_1_1,
      spare_unused_0_0
    )
    ex5_act <= act_lat_dout[2]
    ex4_act <= act_lat_dout[3]
    ex3_act <= act_lat_dout[4]
    tbl_ex4_lcb_delay_lclkr <= delay_lclkr[2]
    tbl_ex4_lcb_mpw1_b <= mpw1_b[2]
    tbl_ex4_lcb_mpw2_b <= mpw2_b[1]
    tbl_ex5_lcb_delay_lclkr <= delay_lclkr[1]
    tbl_ex5_lcb_mpw1_b <= mpw1_b[1]
    tbl_ex5_lcb_mpw2_b <= mpw2_b[1]
    ex5_tbl_sum_38_2 <= (~ex5_tbl_sum_b)
    ex5_tbl_sum <= cat(ex5_tbl_sum_38_2, lit(0, width: 1), lit(0, width: 1))
    ex5_tbl_car_38_3 <= (~ex5_tbl_car_b)
    ex5_tbl_car <= cat(ex5_tbl_car_38_3, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1))
    lua_g2_0_0 <= lua_g[0]
    lua_g2_1_1 <= (lua_g[1] | (lua_t[0] & lua_g[0]))
    lua_g2_2_2 <= (lua_g[2] | (lua_t[1] & lua_g[1]))
    lua_g2_3_3 <= (lua_g[3] | (lua_t[2] & lua_g[2]))
    lua_g2_4_4 <= (lua_g[4] | (lua_t[3] & lua_g[3]))
    lua_g2_5_5 <= (lua_g[5] | (lua_t[4] & lua_g[4]))
    lua_g2_6_6 <= (lua_g[6] | (lua_t[5] & lua_g[5]))
    lua_g2_7_7 <= lua_g[7]
    lua_g2_8_8 <= (lua_g[8] | (lua_t[7] & lua_g[7]))
    lua_g2_9_9 <= (lua_g[9] | (lua_t[8] & lua_g[8]))
    lua_g2_10_10 <= (lua_g[10] | (lua_t[9] & lua_g[9]))
    lua_g2_11_11 <= (lua_g[11] | (lua_t[10] & lua_g[10]))
    lua_g2_12_12 <= (lua_g[12] | (lua_t[11] & lua_g[11]))
    lua_g2_13_13 <= (lua_g[13] | (lua_t[12] & lua_g[12]))
    lua_g2_14_14 <= (lua_g[14] | (lua_t[13] & lua_g[13]))
    lua_g2_15_15 <= lua_g[15]
    lua_g2_16_16 <= (lua_g[16] | (lua_t[15] & lua_g[15]))
    lua_g2_17_17 <= (lua_g[17] | (lua_t[16] & lua_g[16]))
    lua_g2_18_18 <= (lua_g[18] | (lua_t[17] & lua_g[17]))
    lua_g2_19_19 <= (lua_g[19] | (lua_t[18] & lua_g[18]))
    lua_g2_20_20 <= (lua_g[20] | (lua_t[19] & lua_g[19]))
    lua_g2_21_21 <= (lua_g[21] | (lua_t[20] & lua_g[20]))
    lua_g2_22_22 <= (lua_g[22] | (lua_t[21] & lua_g[21]))
    lua_g2_23_23 <= lua_g[23]
    lua_g2_24_24 <= (lua_g[24] | (lua_t[23] & lua_g[23]))
    lua_g2_25_25 <= (lua_g[25] | (lua_t[24] & lua_g[24]))
    lua_g2_26_26 <= (lua_g[26] | (lua_t[25] & lua_g[25]))
    lua_g2_27_27 <= (lua_g[27] | (lua_t[26] & lua_g[26]))
    lua_g2_28_28 <= (lua_g[28] | (lua_t[27] & lua_g[27]))
    lua_g2_29_29 <= (lua_g[29] | (lua_t[28] & lua_g[28]))
    lua_g2_30_30 <= (lua_g[30] | (lua_t[29] & lua_g[29]))
    lua_g2_31_31 <= lua_g[31]
    lua_g2_32_32 <= (lua_g[32] | (lua_t[31] & lua_g[31]))
    lua_g2_33_33 <= (lua_g[33] | (lua_t[32] & lua_g[32]))
    lua_g2_34_34 <= (lua_g[34] | (lua_t[33] & lua_g[33]))
    lua_g2_35_35 <= (lua_g[35] | (lua_t[34] & lua_g[34]))
    lua_g2_36_36 <= (lua_g[36] | (lua_t[35] & lua_g[35]))
    lua_g2_37_37 <= (lua_g[37] | (lua_t[36] & lua_g[36]))
    lua_g2 <= cat(
      lua_g2_37_37, lua_g2_36_36, lua_g2_35_35, lua_g2_34_34, lua_g2_33_33, lua_g2_32_32,
      lua_g2_31_31, lua_g2_30_30, lua_g2_29_29, lua_g2_28_28, lua_g2_27_27, lua_g2_26_26,
      lua_g2_25_25, lua_g2_24_24, lua_g2_23_23, lua_g2_22_22, lua_g2_21_21, lua_g2_20_20,
      lua_g2_19_19, lua_g2_18_18, lua_g2_17_17, lua_g2_16_16, lua_g2_15_15, lua_g2_14_14,
      lua_g2_13_13, lua_g2_12_12, lua_g2_11_11, lua_g2_10_10, lua_g2_9_9, lua_g2_8_8, lua_g2_7_7,
      lua_g2_6_6, lua_g2_5_5, lua_g2_4_4, lua_g2_3_3, lua_g2_2_2, lua_g2_1_1, lua_g2_0_0
    )
    lua_t2_0_0 <= (lua_t[1] & lua_t[0])
    lua_t2_1_1 <= (lua_t[2] & lua_t[1])
    lua_t2_2_2 <= (lua_t[3] & lua_t[2])
    lua_t2_3_3 <= (lua_t[4] & lua_t[3])
    lua_t2_4_4 <= (lua_t[5] & lua_t[4])
    lua_t2_5_5 <= lua_t[6]
    lua_t2_6_6 <= (lua_t[7] & lua_t[6])
    lua_t2_7_7 <= (lua_t[8] & lua_t[7])
    lua_t2_8_8 <= (lua_t[9] & lua_t[8])
    lua_t2_9_9 <= (lua_t[10] & lua_t[9])
    lua_t2_10_10 <= (lua_t[11] & lua_t[10])
    lua_t2_11_11 <= (lua_t[12] & lua_t[11])
    lua_t2_12_12 <= (lua_t[13] & lua_t[12])
    lua_t2_13_13 <= lua_t[14]
    lua_t2_14_14 <= (lua_t[15] & lua_t[14])
    lua_t2_15_15 <= (lua_t[16] & lua_t[15])
    lua_t2_16_16 <= (lua_t[17] & lua_t[16])
    lua_t2_17_17 <= (lua_t[18] & lua_t[17])
    lua_t2_18_18 <= (lua_t[19] & lua_t[18])
    lua_t2_19_19 <= (lua_t[20] & lua_t[19])
    lua_t2_20_20 <= (lua_t[21] & lua_t[20])
    lua_t2_21_21 <= lua_t[22]
    lua_t2_22_22 <= (lua_t[23] & lua_t[22])
    lua_t2_23_23 <= (lua_t[24] & lua_t[23])
    lua_t2_24_24 <= (lua_t[25] & lua_t[24])
    lua_t2_25_25 <= (lua_t[26] & lua_t[25])
    lua_t2_26_26 <= (lua_t[27] & lua_t[26])
    lua_t2_27_27 <= (lua_t[28] & lua_t[27])
    lua_t2_28_28 <= (lua_t[29] & lua_t[28])
    lua_t2_29_29 <= lua_t[30]
    lua_t2_30_30 <= (lua_t[31] & lua_t[30])
    lua_t2_31_31 <= (lua_t[32] & lua_t[31])
    lua_t2_32_32 <= (lua_t[33] & lua_t[32])
    lua_t2_33_33 <= (lua_t[34] & lua_t[33])
    lua_t2_34_34 <= (lua_t[35] & lua_t[34])
    lua_t2_35_35 <= (lua_t[36] & lua_t[35])
    lua_t2 <= cat(
      lua_t2_35_35, lua_t2_34_34, lua_t2_33_33, lua_t2_32_32, lua_t2_31_31, lua_t2_30_30,
      lua_t2_29_29, lua_t2_28_28, lua_t2_27_27, lua_t2_26_26, lua_t2_25_25, lua_t2_24_24,
      lua_t2_23_23, lua_t2_22_22, lua_t2_21_21, lua_t2_20_20, lua_t2_19_19, lua_t2_18_18,
      lua_t2_17_17, lua_t2_16_16, lua_t2_15_15, lua_t2_14_14, lua_t2_13_13, lua_t2_12_12,
      lua_t2_11_11, lua_t2_10_10, lua_t2_9_9, lua_t2_8_8, lua_t2_7_7, lua_t2_6_6, lua_t2_5_5,
      lua_t2_4_4, lua_t2_3_3, lua_t2_2_2, lua_t2_1_1, lua_t2_0_0
    )
    lua_g4_0_0 <= (lua_g2_2_2 | (lua_t2_0_0 & lua_g2_0_0))
    lua_g4_1_1 <= (lua_g2_3_3 | (lua_t2_1_1 & lua_g2_1_1))
    lua_g4_2_2 <= (lua_g2_4_4 | (lua_t2_2_2 & lua_g2_2_2))
    lua_g4_3_3 <= (lua_g2_5_5 | (lua_t2_3_3 & lua_g2_3_3))
    lua_g4_4_4 <= (lua_g2_6_6 | (lua_t2_4_4 & lua_g2_4_4))
    lua_g4_5_5 <= lua_g2_7_7
    lua_g4_6_6 <= lua_g2_8_8
    lua_g4_7_7 <= (lua_g2_9_9 | (lua_t2_7_7 & lua_g2_7_7))
    lua_g4_8_8 <= (lua_g2_10_10 | (lua_t2_8_8 & lua_g2_8_8))
    lua_g4_9_9 <= (lua_g2_11_11 | (lua_t2_9_9 & lua_g2_9_9))
    lua_g4_10_10 <= (lua_g2_12_12 | (lua_t2_10_10 & lua_g2_10_10))
    lua_g4_11_11 <= (lua_g2_13_13 | (lua_t2_11_11 & lua_g2_11_11))
    lua_g4_12_12 <= (lua_g2_14_14 | (lua_t2_12_12 & lua_g2_12_12))
    lua_g4_13_13 <= lua_g2_15_15
    lua_g4_14_14 <= lua_g2_16_16
    lua_g4_15_15 <= (lua_g2_17_17 | (lua_t2_15_15 & lua_g2_15_15))
    lua_g4_16_16 <= (lua_g2_18_18 | (lua_t2_16_16 & lua_g2_16_16))
    lua_g4_17_17 <= (lua_g2_19_19 | (lua_t2_17_17 & lua_g2_17_17))
    lua_g4_18_18 <= (lua_g2_20_20 | (lua_t2_18_18 & lua_g2_18_18))
    lua_g4_19_19 <= (lua_g2_21_21 | (lua_t2_19_19 & lua_g2_19_19))
    lua_g4_20_20 <= (lua_g2_22_22 | (lua_t2_20_20 & lua_g2_20_20))
    lua_g4_21_21 <= lua_g2_23_23
    lua_g4_22_22 <= lua_g2_24_24
    lua_g4_23_23 <= (lua_g2_25_25 | (lua_t2_23_23 & lua_g2_23_23))
    lua_g4_24_24 <= (lua_g2_26_26 | (lua_t2_24_24 & lua_g2_24_24))
    lua_g4_25_25 <= (lua_g2_27_27 | (lua_t2_25_25 & lua_g2_25_25))
    lua_g4_26_26 <= (lua_g2_28_28 | (lua_t2_26_26 & lua_g2_26_26))
    lua_g4_27_27 <= (lua_g2_29_29 | (lua_t2_27_27 & lua_g2_27_27))
    lua_g4_28_28 <= (lua_g2_30_30 | (lua_t2_28_28 & lua_g2_28_28))
    lua_g4_29_29 <= lua_g2_31_31
    lua_g4_30_30 <= lua_g2_32_32
    lua_g4_31_31 <= (lua_g2_33_33 | (lua_t2_31_31 & lua_g2_31_31))
    lua_g4_32_32 <= (lua_g2_34_34 | (lua_t2_32_32 & lua_g2_32_32))
    lua_g4_33_33 <= (lua_g2_35_35 | (lua_t2_33_33 & lua_g2_33_33))
    lua_g4_34_34 <= (lua_g2_36_36 | (lua_t2_34_34 & lua_g2_34_34))
    lua_g4_35_35 <= (lua_g2_37_37 | (lua_t2_35_35 & lua_g2_35_35))
    lua_g4 <= cat(
      lua_g4_35_35, lua_g4_34_34, lua_g4_33_33, lua_g4_32_32, lua_g4_31_31, lua_g4_30_30,
      lua_g4_29_29, lua_g4_28_28, lua_g4_27_27, lua_g4_26_26, lua_g4_25_25, lua_g4_24_24,
      lua_g4_23_23, lua_g4_22_22, lua_g4_21_21, lua_g4_20_20, lua_g4_19_19, lua_g4_18_18,
      lua_g4_17_17, lua_g4_16_16, lua_g4_15_15, lua_g4_14_14, lua_g4_13_13, lua_g4_12_12,
      lua_g4_11_11, lua_g4_10_10, lua_g4_9_9, lua_g4_8_8, lua_g4_7_7, lua_g4_6_6, lua_g4_5_5,
      lua_g4_4_4, lua_g4_3_3, lua_g4_2_2, lua_g4_1_1, lua_g4_0_0
    )
    lua_t4_0_0 <= (lua_t2_4_4 & lua_t2_2_2)
    lua_t4_1_1 <= lua_t2_5_5
    lua_t4_2_2 <= lua_t2_6_6
    lua_t4_3_3 <= (lua_t2_7_7 & lua_t2_5_5)
    lua_t4_4_4 <= (lua_t2_8_8 & lua_t2_6_6)
    lua_t4_5_5 <= (lua_t2_9_9 & lua_t2_7_7)
    lua_t4_6_6 <= (lua_t2_10_10 & lua_t2_8_8)
    lua_t4_7_7 <= (lua_t2_11_11 & lua_t2_9_9)
    lua_t4_8_8 <= (lua_t2_12_12 & lua_t2_10_10)
    lua_t4_9_9 <= lua_t2_13_13
    lua_t4_10_10 <= lua_t2_14_14
    lua_t4_11_11 <= (lua_t2_15_15 & lua_t2_13_13)
    lua_t4_12_12 <= (lua_t2_16_16 & lua_t2_14_14)
    lua_t4_13_13 <= (lua_t2_17_17 & lua_t2_15_15)
    lua_t4_14_14 <= (lua_t2_18_18 & lua_t2_16_16)
    lua_t4_15_15 <= (lua_t2_19_19 & lua_t2_17_17)
    lua_t4_16_16 <= (lua_t2_20_20 & lua_t2_18_18)
    lua_t4_17_17 <= lua_t2_21_21
    lua_t4_18_18 <= lua_t2_22_22
    lua_t4_19_19 <= (lua_t2_23_23 & lua_t2_21_21)
    lua_t4_20_20 <= (lua_t2_24_24 & lua_t2_22_22)
    lua_t4_21_21 <= (lua_t2_25_25 & lua_t2_23_23)
    lua_t4_22_22 <= (lua_t2_26_26 & lua_t2_24_24)
    lua_t4_23_23 <= (lua_t2_27_27 & lua_t2_25_25)
    lua_t4_24_24 <= (lua_t2_28_28 & lua_t2_26_26)
    lua_t4_25_25 <= lua_t2_29_29
    lua_t4_26_26 <= lua_t2_30_30
    lua_t4_27_27 <= (lua_t2_31_31 & lua_t2_29_29)
    lua_t4_28_28 <= (lua_t2_32_32 & lua_t2_30_30)
    lua_t4_29_29 <= (lua_t2_33_33 & lua_t2_31_31)
    lua_t4_30_30 <= (lua_t2_34_34 & lua_t2_32_32)
    lua_t4_31_31 <= (lua_t2_35_35 & lua_t2_33_33)
    lua_t4 <= cat(
      lua_t4_31_31, lua_t4_30_30, lua_t4_29_29, lua_t4_28_28, lua_t4_27_27, lua_t4_26_26,
      lua_t4_25_25, lua_t4_24_24, lua_t4_23_23, lua_t4_22_22, lua_t4_21_21, lua_t4_20_20,
      lua_t4_19_19, lua_t4_18_18, lua_t4_17_17, lua_t4_16_16, lua_t4_15_15, lua_t4_14_14,
      lua_t4_13_13, lua_t4_12_12, lua_t4_11_11, lua_t4_10_10, lua_t4_9_9, lua_t4_8_8, lua_t4_7_7,
      lua_t4_6_6, lua_t4_5_5, lua_t4_4_4, lua_t4_3_3, lua_t4_2_2, lua_t4_1_1, lua_t4_0_0
    )
    lua_g8_0_0 <= (lua_g4_4_4 | (lua_t4_0_0 & lua_g4_0_0))
    lua_g8_1_1 <= lua_g4_5_5
    lua_g8_2_2 <= lua_g4_6_6
    lua_g8_3_3 <= lua_g4_7_7
    lua_g8_4_4 <= lua_g4_8_8
    lua_g8_5_5 <= (lua_g4_9_9 | (lua_t4_5_5 & lua_g4_5_5))
    lua_g8_6_6 <= (lua_g4_10_10 | (lua_t4_6_6 & lua_g4_6_6))
    lua_g8_7_7 <= (lua_g4_11_11 | (lua_t4_7_7 & lua_g4_7_7))
    lua_g8_8_8 <= (lua_g4_12_12 | (lua_t4_8_8 & lua_g4_8_8))
    lua_g8_9_9 <= lua_g4_13_13
    lua_g8_10_10 <= lua_g4_14_14
    lua_g8_11_11 <= lua_g4_15_15
    lua_g8_12_12 <= lua_g4_16_16
    lua_g8_13_13 <= (lua_g4_17_17 | (lua_t4_13_13 & lua_g4_13_13))
    lua_g8_14_14 <= (lua_g4_18_18 | (lua_t4_14_14 & lua_g4_14_14))
    lua_g8_15_15 <= (lua_g4_19_19 | (lua_t4_15_15 & lua_g4_15_15))
    lua_g8_16_16 <= (lua_g4_20_20 | (lua_t4_16_16 & lua_g4_16_16))
    lua_g8_17_17 <= lua_g4_21_21
    lua_g8_18_18 <= lua_g4_22_22
    lua_g8_19_19 <= lua_g4_23_23
    lua_g8_20_20 <= lua_g4_24_24
    lua_g8_21_21 <= (lua_g4_25_25 | (lua_t4_21_21 & lua_g4_21_21))
    lua_g8_22_22 <= (lua_g4_26_26 | (lua_t4_22_22 & lua_g4_22_22))
    lua_g8_23_23 <= (lua_g4_27_27 | (lua_t4_23_23 & lua_g4_23_23))
    lua_g8_24_24 <= (lua_g4_28_28 | (lua_t4_24_24 & lua_g4_24_24))
    lua_g8_25_25 <= lua_g4_29_29
    lua_g8_26_26 <= lua_g4_30_30
    lua_g8_27_27 <= lua_g4_31_31
    lua_g8_28_28 <= lua_g4_32_32
    lua_g8_29_29 <= (lua_g4_33_33 | (lua_t4_29_29 & lua_g4_29_29))
    lua_g8_30_30 <= (lua_g4_34_34 | (lua_t4_30_30 & lua_g4_30_30))
    lua_g8_31_31 <= (lua_g4_35_35 | (lua_t4_31_31 & lua_g4_31_31))
    lua_g8 <= cat(
      lua_g8_31_31, lua_g8_30_30, lua_g8_29_29, lua_g8_28_28, lua_g8_27_27, lua_g8_26_26,
      lua_g8_25_25, lua_g8_24_24, lua_g8_23_23, lua_g8_22_22, lua_g8_21_21, lua_g8_20_20,
      lua_g8_19_19, lua_g8_18_18, lua_g8_17_17, lua_g8_16_16, lua_g8_15_15, lua_g8_14_14,
      lua_g8_13_13, lua_g8_12_12, lua_g8_11_11, lua_g8_10_10, lua_g8_9_9, lua_g8_8_8, lua_g8_7_7,
      lua_g8_6_6, lua_g8_5_5, lua_g8_4_4, lua_g8_3_3, lua_g8_2_2, lua_g8_1_1, lua_g8_0_0
    )
    lua_t8_0_0 <= lua_t4_4_4
    lua_t8_1_1 <= (lua_t4_5_5 & lua_t4_1_1)
    lua_t8_2_2 <= (lua_t4_6_6 & lua_t4_2_2)
    lua_t8_3_3 <= (lua_t4_7_7 & lua_t4_3_3)
    lua_t8_4_4 <= (lua_t4_8_8 & lua_t4_4_4)
    lua_t8_5_5 <= lua_t4_9_9
    lua_t8_6_6 <= lua_t4_10_10
    lua_t8_7_7 <= lua_t4_11_11
    lua_t8_8_8 <= lua_t4_12_12
    lua_t8_9_9 <= (lua_t4_13_13 & lua_t4_9_9)
    lua_t8_10_10 <= (lua_t4_14_14 & lua_t4_10_10)
    lua_t8_11_11 <= (lua_t4_15_15 & lua_t4_11_11)
    lua_t8_12_12 <= (lua_t4_16_16 & lua_t4_12_12)
    lua_t8_13_13 <= lua_t4_17_17
    lua_t8_14_14 <= lua_t4_18_18
    lua_t8_15_15 <= lua_t4_19_19
    lua_t8_16_16 <= lua_t4_20_20
    lua_t8_17_17 <= (lua_t4_21_21 & lua_t4_17_17)
    lua_t8_18_18 <= (lua_t4_22_22 & lua_t4_18_18)
    lua_t8_19_19 <= (lua_t4_23_23 & lua_t4_19_19)
    lua_t8_20_20 <= (lua_t4_24_24 & lua_t4_20_20)
    lua_t8_21_21 <= lua_t4_25_25
    lua_t8_22_22 <= lua_t4_26_26
    lua_t8_23_23 <= lua_t4_27_27
    lua_t8_24_24 <= lua_t4_28_28
    lua_t8_25_25 <= (lua_t4_29_29 & lua_t4_25_25)
    lua_t8_26_26 <= (lua_t4_30_30 & lua_t4_26_26)
    lua_t8_27_27 <= (lua_t4_31_31 & lua_t4_27_27)
    lua_t8 <= cat(
      lua_t8_27_27, lua_t8_26_26, lua_t8_25_25, lua_t8_24_24, lua_t8_23_23, lua_t8_22_22,
      lua_t8_21_21, lua_t8_20_20, lua_t8_19_19, lua_t8_18_18, lua_t8_17_17, lua_t8_16_16,
      lua_t8_15_15, lua_t8_14_14, lua_t8_13_13, lua_t8_12_12, lua_t8_11_11, lua_t8_10_10, lua_t8_9_9,
      lua_t8_8_8, lua_t8_7_7, lua_t8_6_6, lua_t8_5_5, lua_t8_4_4, lua_t8_3_3, lua_t8_2_2, lua_t8_1_1,
      lua_t8_0_0
    )
    ex5_lu_0_0 <= ((lua_s0_b[0] & (~lua_c32)) | (lua_s1_b[0] & lua_c32))
    ex5_lu_1_1 <= ((lua_s0_b[1] & (~lua_c32)) | (lua_s1_b[1] & lua_c32))
    ex5_lu_2_2 <= ((lua_s0_b[2] & (~lua_c32)) | (lua_s1_b[2] & lua_c32))
    ex5_lu_3_3 <= ((lua_s0_b[3] & (~lua_c32)) | (lua_s1_b[3] & lua_c32))
    ex5_lu_4_4 <= ((lua_s0_b[4] & (~lua_c24)) | (lua_s1_b[4] & lua_c24))
    ex5_lu_5_5 <= ((lua_s0_b[5] & (~lua_c24)) | (lua_s1_b[5] & lua_c24))
    ex5_lu_6_6 <= ((lua_s0_b[6] & (~lua_c24)) | (lua_s1_b[6] & lua_c24))
    ex5_lu_7_7 <= ((lua_s0_b[7] & (~lua_c24)) | (lua_s1_b[7] & lua_c24))
    ex5_lu_8_8 <= ((lua_s0_b[8] & (~lua_c24)) | (lua_s1_b[8] & lua_c24))
    ex5_lu_9_9 <= ((lua_s0_b[9] & (~lua_c24)) | (lua_s1_b[9] & lua_c24))
    ex5_lu_10_10 <= ((lua_s0_b[10] & (~lua_c24)) | (lua_s1_b[10] & lua_c24))
    ex5_lu_11_11 <= ((lua_s0_b[11] & (~lua_c24)) | (lua_s1_b[11] & lua_c24))
    ex5_lu_12_12 <= ((lua_s0_b[12] & (~lua_c16)) | (lua_s1_b[12] & lua_c16))
    ex5_lu_13_13 <= ((lua_s0_b[13] & (~lua_c16)) | (lua_s1_b[13] & lua_c16))
    ex5_lu_14_14 <= ((lua_s0_b[14] & (~lua_c16)) | (lua_s1_b[14] & lua_c16))
    ex5_lu_15_15 <= ((lua_s0_b[15] & (~lua_c16)) | (lua_s1_b[15] & lua_c16))
    ex5_lu_16_16 <= ((lua_s0_b[16] & (~lua_c16)) | (lua_s1_b[16] & lua_c16))
    ex5_lu_17_17 <= ((lua_s0_b[17] & (~lua_c16)) | (lua_s1_b[17] & lua_c16))
    ex5_lu_18_18 <= ((lua_s0_b[18] & (~lua_c16)) | (lua_s1_b[18] & lua_c16))
    ex5_lu_19_19 <= ((lua_s0_b[19] & (~lua_c16)) | (lua_s1_b[19] & lua_c16))
    ex5_lu_20_20 <= ((lua_s0_b[20] & (~lua_c08)) | (lua_s1_b[20] & lua_c08))
    ex5_lu_21_21 <= ((lua_s0_b[21] & (~lua_c08)) | (lua_s1_b[21] & lua_c08))
    ex5_lu_22_22 <= ((lua_s0_b[22] & (~lua_c08)) | (lua_s1_b[22] & lua_c08))
    ex5_lu_23_23 <= ((lua_s0_b[23] & (~lua_c08)) | (lua_s1_b[23] & lua_c08))
    ex5_lu_24_24 <= ((lua_s0_b[24] & (~lua_c08)) | (lua_s1_b[24] & lua_c08))
    ex5_lu_25_25 <= ((lua_s0_b[25] & (~lua_c08)) | (lua_s1_b[25] & lua_c08))
    ex5_lu_26_26 <= ((lua_s0_b[26] & (~lua_c08)) | (lua_s1_b[26] & lua_c08))
    ex5_lu_27_27 <= ((lua_s0_b[27] & (~lua_c08)) | (lua_s1_b[27] & lua_c08))
    ex5_lu <= cat(
      ex5_lu_27_27, ex5_lu_26_26, ex5_lu_25_25, ex5_lu_24_24, ex5_lu_23_23, ex5_lu_22_22,
      ex5_lu_21_21, ex5_lu_20_20, ex5_lu_19_19, ex5_lu_18_18, ex5_lu_17_17, ex5_lu_16_16,
      ex5_lu_15_15, ex5_lu_14_14, ex5_lu_13_13, ex5_lu_12_12, ex5_lu_11_11, ex5_lu_10_10, ex5_lu_9_9,
      ex5_lu_8_8, ex5_lu_7_7, ex5_lu_6_6, ex5_lu_5_5, ex5_lu_4_4, ex5_lu_3_3, ex5_lu_2_2, ex5_lu_1_1,
      ex5_lu_0_0
    )
    lua_g16_0_0 <= lua_g8_0_0
    lua_g16_1_1 <= (lua_g8_8_8 | (lua_t8_4_4 & lua_g8_0_0))
    lua_g16_2_2 <= (lua_g8_16_16 | (lua_t8_12_12 & lua_g8_8_8))
    lua_g16_3_3 <= (lua_g8_24_24 | (lua_t8_20_20 & lua_g8_16_16))
    lua_g16 <= cat(lua_g16_3_3, lua_g16_2_2, lua_g16_1_1, lua_g16_0_0)
    lua_t16_0_0 <= (lua_t8_12_12 & lua_t8_4_4)
    lua_t16_1_1 <= (lua_t8_20_20 & lua_t8_12_12)
    lua_t16 <= cat(lua_t16_1_1, lua_t16_0_0)
    ex5_lux_2_0 <= cat(ex5_lu_2_2, ex5_lu_1_1, ex5_lu_0_0)
    ex5_lux_3_3 <= (ex5_lu_3_3 & (~ex5_sp_chop_24))
    ex5_lux_4_4 <= (ex5_lu_4_4 & (~ex5_sp_chop_23))
    ex5_lux_5_5 <= (ex5_lu_5_5 & (~ex5_sp_chop_22))
    ex5_lux_6_6 <= (ex5_lu_6_6 & (~ex5_sp_chop_21))
    ex5_lux_27_7 <= cat(
      ex5_lu_27_27, ex5_lu_26_26, ex5_lu_25_25, ex5_lu_24_24, ex5_lu_23_23, ex5_lu_22_22,
      ex5_lu_21_21, ex5_lu_20_20, ex5_lu_19_19, ex5_lu_18_18, ex5_lu_17_17, ex5_lu_16_16,
      ex5_lu_15_15, ex5_lu_14_14, ex5_lu_13_13, ex5_lu_12_12, ex5_lu_11_11, ex5_lu_10_10, ex5_lu_9_9,
      ex5_lu_8_8, ex5_lu_7_7
    )
    ex5_lux <= cat(ex5_lux_27_7, ex5_lux_6_6, ex5_lux_5_5, ex5_lux_4_4, ex5_lux_3_3, ex5_lux_2_0)
    spare_unused_0_0 <= act_lat_dout[0]
    spare_unused_1_1 <= act_lat_dout[1]
    spare_unused_2_2 <= act_lat_dout[5]
    spare_unused_3_3 <= act_lat_dout[6]
    spare_unused <= cat(spare_unused_3_3, spare_unused_2_2, spare_unused_1_1, spare_unused_0_0)
  end
end
