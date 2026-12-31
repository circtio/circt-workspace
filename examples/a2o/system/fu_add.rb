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

# dev/verilog/work/fu_add.v:34 (fixed configuration)
class FuAdd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_add"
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
  input :f_add_si
  output :f_add_so
  input :ex2_act_b
  input :f_sa3_ex4_s, width: 163
  input :f_sa3_ex4_c, width: 109
  input :f_alg_ex4_frc_sel_p1
  input :f_alg_ex4_sticky
  input :f_alg_ex3_effsub_eac_b
  input :f_alg_ex3_prod_z
  input :f_pic_ex4_is_gt
  input :f_pic_ex4_is_lt
  input :f_pic_ex4_is_eq
  input :f_pic_ex4_is_nan
  input :f_pic_ex4_cmp_sgnpos
  input :f_pic_ex4_cmp_sgnneg
  output :f_add_ex5_res, width: 163
  output :f_add_ex5_flag_nan
  output :f_add_ex5_flag_gt
  output :f_add_ex5_flag_lt
  output :f_add_ex5_flag_eq
  output :f_add_ex5_fpcc_iu, width: 4
  output :f_add_ex5_sign_carry
  output :f_add_ex5_to_int_ovf_wd, width: 2
  output :f_add_ex5_to_int_ovf_dw, width: 2
  output :f_add_ex5_sticky

  wire :thold_0_b
  wire :thold_0
  wire :sg_0
  wire :force_t
  wire :ex2_act
  wire :ex3_act
  wire :ex4_act
  wire :act_si, width: 9
  wire :act_so, width: 9
  wire :ex5_res_so, width: 163
  wire :ex5_res_si, width: 163
  wire :ex5_cmp_so, width: 10
  wire :ex5_cmp_si, width: 10
  wire :spare_unused, width: 4
  wire :ex4_s, width: 163
  wire :ex4_c, width: 109
  wire :ex4_flag_nan
  wire :ex4_flag_gt
  wire :ex4_flag_lt
  wire :ex4_flag_eq
  wire :ex4_sign_carry
  wire :ex4_inc_all1
  wire :ex4_inc_byt_c_glb, width: 6
  wire :ex4_inc_byt_c_glb_b, width: 6
  wire :ex4_inc_p1, width: 53
  wire :ex4_inc_p0, width: 53
  wire :ex4_s_p0, width: 110
  wire :ex4_s_p1, width: 110
  wire :ex4_res, width: 163
  wire :ex3_effsub
  wire :ex4_effsub
  wire :ex3_effadd_npz
  wire :ex3_effsub_npz
  wire :ex4_effsub_npz
  wire :ex4_effadd_npz
  wire :ex4_flip_inc_p0
  wire :ex4_flip_inc_p1
  wire :ex4_inc_sel_p0
  wire :ex4_inc_sel_p1
  wire :ex5_res, width: 163
  wire :ex5_res_b, width: 163
  wire :ex5_res_l2_b, width: 163
  wire :ex5_flag_nan_b
  wire :ex5_flag_gt_b
  wire :ex5_flag_lt_b
  wire :ex5_flag_eq_b
  wire :ex5_fpcc_iu_b, width: 4
  wire :ex5_sign_carry_b
  wire :ex5_sticky_b
  wire :ex4_g16, width: 7
  wire :ex4_t16, width: 7
  wire :ex4_g128, width: 6
  wire :ex4_t128, width: 6
  wire :ex4_g128_b, width: 6
  wire :ex4_t128_b, width: 6
  wire :ex4_inc_byt_c_b, width: 7
  wire :ex4_eac_sel_p0n, width: 7
  wire :ex4_eac_sel_p0, width: 7
  wire :ex4_eac_sel_p1, width: 7
  wire :ex4_flag_nan_cp1
  wire :ex4_flag_gt_cp1
  wire :ex4_flag_lt_cp1
  wire :ex4_flag_eq_cp1
  wire :add_ex5_d1clk
  wire :add_ex5_d2clk
  wire :add_ex5_lclk
  wire :ex4_s_p0n, width: 110
  wire :ex4_res_p0n_b, width: 110
  wire :ex4_res_p0_b, width: 110
  wire :ex4_res_p1_b, width: 110
  wire :ex4_inc_p0_x, width: 53
  wire :ex4_inc_p1_x, width: 53
  wire :ex4_incx_p0_b, width: 53
  wire :ex4_incx_p1_b, width: 53
  wire :ex4_sel_a1, width: 110
  wire :ex4_sel_a2, width: 110
  wire :ex4_sel_a3, width: 110
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_din, width: 9
  wire :act_lat_dout, width: 9
  wire :add_ex5_lcb_delay_lclkr
  wire :add_ex5_lcb_mpw1_b
  wire :all1_ex4_inc_byt_c_glb, width: 6
  wire :all1_ex4_inc_byt_c_glb_b, width: 6
  wire :inc8_6_x, width: 5
  wire :inc8_6_co_b
  wire :inc8_6_s0, width: 5
  wire :inc8_6_s1, width: 5
  wire :inc8_5_x, width: 8
  wire :inc8_5_ci
  wire :inc8_5_ci_b
  wire :inc8_5_co_b
  wire :inc8_5_s0, width: 8
  wire :inc8_5_s1, width: 8
  wire :inc8_4_x, width: 8
  wire :inc8_4_ci
  wire :inc8_4_ci_b
  wire :inc8_4_co_b
  wire :inc8_4_s0, width: 8
  wire :inc8_4_s1, width: 8
  wire :inc8_3_x, width: 8
  wire :inc8_3_ci
  wire :inc8_3_ci_b
  wire :inc8_3_co_b
  wire :inc8_3_s0, width: 8
  wire :inc8_3_s1, width: 8
  wire :inc8_2_x, width: 8
  wire :inc8_2_ci
  wire :inc8_2_ci_b
  wire :inc8_2_co_b
  wire :inc8_2_s0, width: 8
  wire :inc8_2_s1, width: 8
  wire :inc8_1_x, width: 8
  wire :inc8_1_ci
  wire :inc8_1_ci_b
  wire :inc8_1_co_b
  wire :inc8_1_s0, width: 8
  wire :inc8_1_s1, width: 8
  wire :inc8_0_x, width: 8
  wire :inc8_0_ci
  wire :inc8_0_ci_b
  wire :inc8_0_co_b
  wire :inc8_0_s0, width: 8
  wire :inc8_0_s1, width: 8
  wire :hc16_0_x, width: 16
  wire :hc16_0_y, width: 16
  wire :hc16_0_ci0
  wire :hc16_0_ci0_b
  wire :hc16_0_ci1
  wire :hc16_0_ci1_b
  wire :hc16_0_s0, width: 16
  wire :hc16_0_s1, width: 16
  wire :hc16_0_g16
  wire :hc16_0_t16
  wire :hc16_1_x, width: 16
  wire :hc16_1_y, width: 16
  wire :hc16_1_ci0
  wire :hc16_1_ci0_b
  wire :hc16_1_ci1
  wire :hc16_1_ci1_b
  wire :hc16_1_s0, width: 16
  wire :hc16_1_s1, width: 16
  wire :hc16_1_g16
  wire :hc16_1_t16
  wire :hc16_2_x, width: 16
  wire :hc16_2_y, width: 16
  wire :hc16_2_ci0
  wire :hc16_2_ci0_b
  wire :hc16_2_ci1
  wire :hc16_2_ci1_b
  wire :hc16_2_s0, width: 16
  wire :hc16_2_s1, width: 16
  wire :hc16_2_g16
  wire :hc16_2_t16
  wire :hc16_3_x, width: 16
  wire :hc16_3_y, width: 16
  wire :hc16_3_ci0
  wire :hc16_3_ci0_b
  wire :hc16_3_ci1
  wire :hc16_3_ci1_b
  wire :hc16_3_s0, width: 16
  wire :hc16_3_s1, width: 16
  wire :hc16_3_g16
  wire :hc16_3_t16
  wire :hc16_4_x, width: 16
  wire :hc16_4_y, width: 16
  wire :hc16_4_ci0
  wire :hc16_4_ci0_b
  wire :hc16_4_ci1
  wire :hc16_4_ci1_b
  wire :hc16_4_s0, width: 16
  wire :hc16_4_s1, width: 16
  wire :hc16_4_g16
  wire :hc16_4_t16
  wire :hc16_5_x, width: 16
  wire :hc16_5_y, width: 16
  wire :hc16_5_ci0
  wire :hc16_5_ci0_b
  wire :hc16_5_ci1
  wire :hc16_5_ci1_b
  wire :hc16_5_s0, width: 16
  wire :hc16_5_s1, width: 16
  wire :hc16_5_g16
  wire :hc16_5_t16
  wire :hc16_6_x, width: 14
  wire :hc16_6_y, width: 13
  wire :hc16_6_s0, width: 14
  wire :hc16_6_s1, width: 14
  wire :hc16_6_g16
  wire :hc16_6_t16
  wire :glbc_ex4_g128, width: 6
  wire :glbc_ex4_g128_b, width: 6
  wire :glbc_ex4_t128, width: 6
  wire :glbc_ex4_t128_b, width: 6
  wire :ex5_res_hi_lat_scanin, width: 53
  wire :ex5_res_hi_lat_scanout, width: 53
  wire :ex5_res_hi_lat_d, width: 53
  wire :ex5_res_hi_lat_qb, width: 53
  wire :ex5_res_lo_lat_scanin, width: 110
  wire :ex5_res_lo_lat_scanout, width: 110
  wire :ex5_res_lo_lat_d, width: 110
  wire :ex5_res_lo_lat_qb, width: 110
  wire :ex5_cmp_lat_d, width: 10
  wire :ex5_cmp_lat_qb, width: 10
  wire :ex4_res_109_0, width: 110
  wire :ex4_res_162_110, width: 53
  wire :ex4_sel_a1_13_0, width: 14
  wire :ex4_sel_a1_29_14, width: 16
  wire :ex4_sel_a1_45_30, width: 16
  wire :ex4_sel_a1_61_46, width: 16
  wire :ex4_sel_a1_77_62, width: 16
  wire :ex4_sel_a1_93_78, width: 16
  wire :ex4_sel_a1_109_94, width: 16
  wire :ex4_sel_a2_13_0, width: 14
  wire :ex4_sel_a2_29_14, width: 16
  wire :ex4_sel_a2_45_30, width: 16
  wire :ex4_sel_a2_61_46, width: 16
  wire :ex4_sel_a2_77_62, width: 16
  wire :ex4_sel_a2_93_78, width: 16
  wire :ex4_sel_a2_109_94, width: 16
  wire :ex4_sel_a3_13_0, width: 14
  wire :ex4_sel_a3_29_14, width: 16
  wire :ex4_sel_a3_45_30, width: 16
  wire :ex4_sel_a3_61_46, width: 16
  wire :ex4_sel_a3_77_62, width: 16
  wire :ex4_sel_a3_93_78, width: 16
  wire :ex4_sel_a3_109_94, width: 16
  wire :f_add_ex5_to_int_ovf_wd_0_0
  wire :f_add_ex5_to_int_ovf_wd_1_1
  wire :f_add_ex5_to_int_ovf_dw_0_0
  wire :f_add_ex5_to_int_ovf_dw_1_1
  wire :spare_unused_0_0
  wire :spare_unused_1_1
  wire :spare_unused_2_2
  wire :spare_unused_3_3
  wire :ex5_fpcc_iu_b_0_0
  wire :ex5_fpcc_iu_b_1_1
  wire :ex5_fpcc_iu_b_2_2
  wire :ex5_fpcc_iu_b_3_3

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

  instance :act_lat, TriRlmregP284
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

  instance :add_ex5_lcb, TriLcbnd
  port :vdd => [:add_ex5_lcb, :vd]
  port :gnd => [:add_ex5_lcb, :gd]
  port :ex4_act => [:add_ex5_lcb, :act]
  port :add_ex5_lcb_delay_lclkr => [:add_ex5_lcb, :delay_lclkr]
  port :add_ex5_lcb_mpw1_b => [:add_ex5_lcb, :mpw1_b]
  port :mpw2_b => [:add_ex5_lcb, :mpw2_b]
  port :clk => [:add_ex5_lcb, :clk]
  port :rst => [:add_ex5_lcb, :rst]
  port :force_t => [:add_ex5_lcb, :force_t]
  port :sg_0 => [:add_ex5_lcb, :sg]
  port :thold_0_b => [:add_ex5_lcb, :thold_b]
  port [:add_ex5_lcb, :d1clk] => :add_ex5_d1clk
  port [:add_ex5_lcb, :d2clk] => :add_ex5_d2clk
  port [:add_ex5_lcb, :lclk] => :add_ex5_lclk

  instance :all1, FuAddAll1
  port :ex4_inc_byt_c_b => [:all1, :ex4_inc_byt_c_b]
  port [:all1, :ex4_inc_byt_c_glb] => :all1_ex4_inc_byt_c_glb
  port [:all1, :ex4_inc_byt_c_glb_b] => :all1_ex4_inc_byt_c_glb_b
  port [:all1, :ex4_inc_all1] => :ex4_inc_all1

  instance :inc8_6, FuLoc8incLsb
  port :inc8_6_x => [:inc8_6, :x]
  port [:inc8_6, :co_b] => :inc8_6_co_b
  port [:inc8_6, :s0] => :inc8_6_s0
  port [:inc8_6, :s1] => :inc8_6_s1

  instance :inc8_5, FuLoc8inc
  port :inc8_5_x => [:inc8_5, :x]
  port :inc8_5_ci => [:inc8_5, :ci]
  port :inc8_5_ci_b => [:inc8_5, :ci_b]
  port [:inc8_5, :co_b] => :inc8_5_co_b
  port [:inc8_5, :s0] => :inc8_5_s0
  port [:inc8_5, :s1] => :inc8_5_s1

  instance :inc8_4, FuLoc8inc
  port :inc8_4_x => [:inc8_4, :x]
  port :inc8_4_ci => [:inc8_4, :ci]
  port :inc8_4_ci_b => [:inc8_4, :ci_b]
  port [:inc8_4, :co_b] => :inc8_4_co_b
  port [:inc8_4, :s0] => :inc8_4_s0
  port [:inc8_4, :s1] => :inc8_4_s1

  instance :inc8_3, FuLoc8inc
  port :inc8_3_x => [:inc8_3, :x]
  port :inc8_3_ci => [:inc8_3, :ci]
  port :inc8_3_ci_b => [:inc8_3, :ci_b]
  port [:inc8_3, :co_b] => :inc8_3_co_b
  port [:inc8_3, :s0] => :inc8_3_s0
  port [:inc8_3, :s1] => :inc8_3_s1

  instance :inc8_2, FuLoc8inc
  port :inc8_2_x => [:inc8_2, :x]
  port :inc8_2_ci => [:inc8_2, :ci]
  port :inc8_2_ci_b => [:inc8_2, :ci_b]
  port [:inc8_2, :co_b] => :inc8_2_co_b
  port [:inc8_2, :s0] => :inc8_2_s0
  port [:inc8_2, :s1] => :inc8_2_s1

  instance :inc8_1, FuLoc8inc
  port :inc8_1_x => [:inc8_1, :x]
  port :inc8_1_ci => [:inc8_1, :ci]
  port :inc8_1_ci_b => [:inc8_1, :ci_b]
  port [:inc8_1, :co_b] => :inc8_1_co_b
  port [:inc8_1, :s0] => :inc8_1_s0
  port [:inc8_1, :s1] => :inc8_1_s1

  instance :inc8_0, FuLoc8inc
  port :inc8_0_x => [:inc8_0, :x]
  port :inc8_0_ci => [:inc8_0, :ci]
  port :inc8_0_ci_b => [:inc8_0, :ci_b]
  port [:inc8_0, :co_b] => :inc8_0_co_b
  port [:inc8_0, :s0] => :inc8_0_s0
  port [:inc8_0, :s1] => :inc8_0_s1

  instance :hc16_0, FuHc16ppMsb
  port :hc16_0_x => [:hc16_0, :x]
  port :hc16_0_y => [:hc16_0, :y]
  port :hc16_0_ci0 => [:hc16_0, :ci0]
  port :hc16_0_ci0_b => [:hc16_0, :ci0_b]
  port :hc16_0_ci1 => [:hc16_0, :ci1]
  port :hc16_0_ci1_b => [:hc16_0, :ci1_b]
  port [:hc16_0, :s0] => :hc16_0_s0
  port [:hc16_0, :s1] => :hc16_0_s1
  port [:hc16_0, :g16] => :hc16_0_g16
  port [:hc16_0, :t16] => :hc16_0_t16

  instance :hc16_1, FuHc16pp
  port :hc16_1_x => [:hc16_1, :x]
  port :hc16_1_y => [:hc16_1, :y]
  port :hc16_1_ci0 => [:hc16_1, :ci0]
  port :hc16_1_ci0_b => [:hc16_1, :ci0_b]
  port :hc16_1_ci1 => [:hc16_1, :ci1]
  port :hc16_1_ci1_b => [:hc16_1, :ci1_b]
  port [:hc16_1, :s0] => :hc16_1_s0
  port [:hc16_1, :s1] => :hc16_1_s1
  port [:hc16_1, :g16] => :hc16_1_g16
  port [:hc16_1, :t16] => :hc16_1_t16

  instance :hc16_2, FuHc16pp
  port :hc16_2_x => [:hc16_2, :x]
  port :hc16_2_y => [:hc16_2, :y]
  port :hc16_2_ci0 => [:hc16_2, :ci0]
  port :hc16_2_ci0_b => [:hc16_2, :ci0_b]
  port :hc16_2_ci1 => [:hc16_2, :ci1]
  port :hc16_2_ci1_b => [:hc16_2, :ci1_b]
  port [:hc16_2, :s0] => :hc16_2_s0
  port [:hc16_2, :s1] => :hc16_2_s1
  port [:hc16_2, :g16] => :hc16_2_g16
  port [:hc16_2, :t16] => :hc16_2_t16

  instance :hc16_3, FuHc16pp
  port :hc16_3_x => [:hc16_3, :x]
  port :hc16_3_y => [:hc16_3, :y]
  port :hc16_3_ci0 => [:hc16_3, :ci0]
  port :hc16_3_ci0_b => [:hc16_3, :ci0_b]
  port :hc16_3_ci1 => [:hc16_3, :ci1]
  port :hc16_3_ci1_b => [:hc16_3, :ci1_b]
  port [:hc16_3, :s0] => :hc16_3_s0
  port [:hc16_3, :s1] => :hc16_3_s1
  port [:hc16_3, :g16] => :hc16_3_g16
  port [:hc16_3, :t16] => :hc16_3_t16

  instance :hc16_4, FuHc16pp
  port :hc16_4_x => [:hc16_4, :x]
  port :hc16_4_y => [:hc16_4, :y]
  port :hc16_4_ci0 => [:hc16_4, :ci0]
  port :hc16_4_ci0_b => [:hc16_4, :ci0_b]
  port :hc16_4_ci1 => [:hc16_4, :ci1]
  port :hc16_4_ci1_b => [:hc16_4, :ci1_b]
  port [:hc16_4, :s0] => :hc16_4_s0
  port [:hc16_4, :s1] => :hc16_4_s1
  port [:hc16_4, :g16] => :hc16_4_g16
  port [:hc16_4, :t16] => :hc16_4_t16

  instance :hc16_5, FuHc16pp
  port :hc16_5_x => [:hc16_5, :x]
  port :hc16_5_y => [:hc16_5, :y]
  port :hc16_5_ci0 => [:hc16_5, :ci0]
  port :hc16_5_ci0_b => [:hc16_5, :ci0_b]
  port :hc16_5_ci1 => [:hc16_5, :ci1]
  port :hc16_5_ci1_b => [:hc16_5, :ci1_b]
  port [:hc16_5, :s0] => :hc16_5_s0
  port [:hc16_5, :s1] => :hc16_5_s1
  port [:hc16_5, :g16] => :hc16_5_g16
  port [:hc16_5, :t16] => :hc16_5_t16

  instance :hc16_6, FuHc16ppLsb
  port :hc16_6_x => [:hc16_6, :x]
  port :hc16_6_y => [:hc16_6, :y]
  port [:hc16_6, :s0] => :hc16_6_s0
  port [:hc16_6, :s1] => :hc16_6_s1
  port [:hc16_6, :g16] => :hc16_6_g16
  port [:hc16_6, :t16] => :hc16_6_t16

  instance :glbc, FuAddGlbc
  port :ex4_g16 => [:glbc, :ex4_g16]
  port :ex4_t16 => [:glbc, :ex4_t16]
  port :ex4_inc_all1 => [:glbc, :ex4_inc_all1]
  port :ex4_effsub => [:glbc, :ex4_effsub]
  port :ex4_effsub_npz => [:glbc, :ex4_effsub_npz]
  port :ex4_effadd_npz => [:glbc, :ex4_effadd_npz]
  port :f_alg_ex4_frc_sel_p1 => [:glbc, :f_alg_ex4_frc_sel_p1]
  port :f_alg_ex4_sticky => [:glbc, :f_alg_ex4_sticky]
  port :f_pic_ex4_is_nan => [:glbc, :f_pic_ex4_is_nan]
  port :f_pic_ex4_is_gt => [:glbc, :f_pic_ex4_is_gt]
  port :f_pic_ex4_is_lt => [:glbc, :f_pic_ex4_is_lt]
  port :f_pic_ex4_is_eq => [:glbc, :f_pic_ex4_is_eq]
  port :f_pic_ex4_cmp_sgnpos => [:glbc, :f_pic_ex4_cmp_sgnpos]
  port :f_pic_ex4_cmp_sgnneg => [:glbc, :f_pic_ex4_cmp_sgnneg]
  port [:glbc, :ex4_g128] => :glbc_ex4_g128
  port [:glbc, :ex4_g128_b] => :glbc_ex4_g128_b
  port [:glbc, :ex4_t128] => :glbc_ex4_t128
  port [:glbc, :ex4_t128_b] => :glbc_ex4_t128_b
  port [:glbc, :ex4_flip_inc_p0] => :ex4_flip_inc_p0
  port [:glbc, :ex4_flip_inc_p1] => :ex4_flip_inc_p1
  port [:glbc, :ex4_inc_sel_p0] => :ex4_inc_sel_p0
  port [:glbc, :ex4_inc_sel_p1] => :ex4_inc_sel_p1
  port [:glbc, :ex4_eac_sel_p0n] => :ex4_eac_sel_p0n
  port [:glbc, :ex4_eac_sel_p0] => :ex4_eac_sel_p0
  port [:glbc, :ex4_eac_sel_p1] => :ex4_eac_sel_p1
  port [:glbc, :ex4_sign_carry] => :ex4_sign_carry
  port [:glbc, :ex4_flag_nan_cp1] => :ex4_flag_nan_cp1
  port [:glbc, :ex4_flag_gt_cp1] => :ex4_flag_gt_cp1
  port [:glbc, :ex4_flag_lt_cp1] => :ex4_flag_lt_cp1
  port [:glbc, :ex4_flag_eq_cp1] => :ex4_flag_eq_cp1
  port [:glbc, :ex4_flag_nan] => :ex4_flag_nan
  port [:glbc, :ex4_flag_gt] => :ex4_flag_gt
  port [:glbc, :ex4_flag_lt] => :ex4_flag_lt
  port [:glbc, :ex4_flag_eq] => :ex4_flag_eq

  instance :ex5_res_hi_lat, TriInvNlats392
  port :vdd => [:ex5_res_hi_lat, :vd]
  port :gnd => [:ex5_res_hi_lat, :gd]
  port :clk => [:ex5_res_hi_lat, :clk]
  port :rst => [:ex5_res_hi_lat, :rst]
  port :add_ex5_d1clk => [:ex5_res_hi_lat, :d1clk]
  port :add_ex5_d2clk => [:ex5_res_hi_lat, :d2clk]
  port :ex5_res_hi_lat_scanin => [:ex5_res_hi_lat, :scanin]
  port [:ex5_res_hi_lat, :scanout] => :ex5_res_hi_lat_scanout
  port :ex5_res_hi_lat_d => [:ex5_res_hi_lat, :d]
  port [:ex5_res_hi_lat, :qb] => :ex5_res_hi_lat_qb

  instance :ex5_res_lo_lat, TriInvNlats407
  port :vdd => [:ex5_res_lo_lat, :vd]
  port :gnd => [:ex5_res_lo_lat, :gd]
  port :clk => [:ex5_res_lo_lat, :clk]
  port :rst => [:ex5_res_lo_lat, :rst]
  port :add_ex5_d1clk => [:ex5_res_lo_lat, :d1clk]
  port :add_ex5_d2clk => [:ex5_res_lo_lat, :d2clk]
  port :ex5_res_lo_lat_scanin => [:ex5_res_lo_lat, :scanin]
  port [:ex5_res_lo_lat, :scanout] => :ex5_res_lo_lat_scanout
  port :ex5_res_lo_lat_d => [:ex5_res_lo_lat, :d]
  port [:ex5_res_lo_lat, :qb] => :ex5_res_lo_lat_qb

  instance :ex5_cmp_lat, TriInvNlats409
  port :vdd => [:ex5_cmp_lat, :vd]
  port :gnd => [:ex5_cmp_lat, :gd]
  port :clk => [:ex5_cmp_lat, :clk]
  port :rst => [:ex5_cmp_lat, :rst]
  port :add_ex5_d1clk => [:ex5_cmp_lat, :d1clk]
  port :add_ex5_d2clk => [:ex5_cmp_lat, :d2clk]
  port :ex5_cmp_si => [:ex5_cmp_lat, :scanin]
  port [:ex5_cmp_lat, :scanout] => :ex5_cmp_so
  port :ex5_cmp_lat_d => [:ex5_cmp_lat, :d]
  port [:ex5_cmp_lat, :qb] => :ex5_cmp_lat_qb

  behavior do
    ex2_act <= (~ex2_act_b)
    ex3_effsub <= (~f_alg_ex3_effsub_eac_b)
    ex3_effsub_npz <= ((~f_alg_ex3_effsub_eac_b) & (~f_alg_ex3_prod_z))
    ex3_effadd_npz <= (f_alg_ex3_effsub_eac_b & (~f_alg_ex3_prod_z))
    ex4_s <= f_sa3_ex4_s
    ex4_c <= f_sa3_ex4_c
    ex4_inc_p0_x <= (ex4_inc_p0 ^ ex4_flip_inc_p0.replicate(53))
    ex4_inc_p1_x <= (ex4_inc_p1 ^ ex4_flip_inc_p1.replicate(53))
    ex4_incx_p0_b <= (~(ex4_inc_sel_p0.replicate(53) & ex4_inc_p0_x))
    ex4_incx_p1_b <= (~(ex4_inc_sel_p1.replicate(53) & ex4_inc_p1_x))
    ex4_s_p0n <= (~ex4_s_p0)
    ex4_res_p0n_b <= (~(ex4_sel_a1 & ex4_s_p0n))
    ex4_res_p0_b <= (~(ex4_sel_a2 & ex4_s_p0))
    ex4_res_p1_b <= (~(ex4_sel_a3 & ex4_s_p1))
    ex5_res <= (~ex5_res_l2_b)
    ex5_res_b <= (~ex5_res)
    f_add_ex5_res <= (~ex5_res_b)
    f_add_ex5_flag_nan <= (~ex5_flag_nan_b)
    f_add_ex5_flag_gt <= (~ex5_flag_gt_b)
    f_add_ex5_flag_lt <= (~ex5_flag_lt_b)
    f_add_ex5_flag_eq <= (~ex5_flag_eq_b)
    f_add_ex5_fpcc_iu <= (~ex5_fpcc_iu_b)
    f_add_ex5_sign_carry <= (~ex5_sign_carry_b)
    f_add_ex5_sticky <= (~ex5_sticky_b)
    act_si <= cat(act_so[7..0], f_add_si)
    ex5_res_si <= cat(cat(ex5_res_hi_lat_scanout[51..0], ex5_res_lo_lat_scanout), act_so[8])
    ex5_cmp_si <= cat(ex5_cmp_so[8..0], ex5_res_hi_lat_scanout[52])
    f_add_so <= ex5_cmp_so[9]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_din <= cat(
      spare_unused_3_3, spare_unused_2_2, ex2_act, ex3_act, ex3_effsub, ex3_effsub_npz,
      ex3_effadd_npz, spare_unused_1_1, spare_unused_0_0
    )
    ex4_effadd_npz <= act_lat_dout[2]
    ex4_effsub_npz <= act_lat_dout[3]
    ex4_effsub <= act_lat_dout[4]
    ex4_act <= act_lat_dout[5]
    ex3_act <= act_lat_dout[6]
    add_ex5_lcb_delay_lclkr <= delay_lclkr[0]
    add_ex5_lcb_mpw1_b <= mpw1_b[0]
    ex4_inc_byt_c_glb <= all1_ex4_inc_byt_c_glb
    ex4_inc_byt_c_glb_b <= all1_ex4_inc_byt_c_glb_b
    inc8_6_x <= ex4_s[114..110]
    inc8_5_x <= ex4_s[122..115]
    inc8_5_ci <= ex4_inc_byt_c_glb[0]
    inc8_5_ci_b <= ex4_inc_byt_c_glb_b[0]
    inc8_4_x <= ex4_s[130..123]
    inc8_4_ci <= ex4_inc_byt_c_glb[1]
    inc8_4_ci_b <= ex4_inc_byt_c_glb_b[1]
    inc8_3_x <= ex4_s[138..131]
    inc8_3_ci <= ex4_inc_byt_c_glb[2]
    inc8_3_ci_b <= ex4_inc_byt_c_glb_b[2]
    inc8_2_x <= ex4_s[146..139]
    inc8_2_ci <= ex4_inc_byt_c_glb[3]
    inc8_2_ci_b <= ex4_inc_byt_c_glb_b[3]
    inc8_1_x <= ex4_s[154..147]
    inc8_1_ci <= ex4_inc_byt_c_glb[4]
    inc8_1_ci_b <= ex4_inc_byt_c_glb_b[4]
    inc8_0_x <= ex4_s[162..155]
    inc8_0_ci <= ex4_inc_byt_c_glb[5]
    inc8_0_ci_b <= ex4_inc_byt_c_glb_b[5]
    hc16_0_x <= ex4_s[109..94]
    hc16_0_y <= ex4_c[108..93]
    hc16_0_ci0 <= ex4_g128[5]
    hc16_0_ci0_b <= ex4_g128_b[5]
    hc16_0_ci1 <= ex4_t128[5]
    hc16_0_ci1_b <= ex4_t128_b[5]
    hc16_1_x <= ex4_s[93..78]
    hc16_1_y <= ex4_c[92..77]
    hc16_1_ci0 <= ex4_g128[4]
    hc16_1_ci0_b <= ex4_g128_b[4]
    hc16_1_ci1 <= ex4_t128[4]
    hc16_1_ci1_b <= ex4_t128_b[4]
    hc16_2_x <= ex4_s[77..62]
    hc16_2_y <= ex4_c[76..61]
    hc16_2_ci0 <= ex4_g128[3]
    hc16_2_ci0_b <= ex4_g128_b[3]
    hc16_2_ci1 <= ex4_t128[3]
    hc16_2_ci1_b <= ex4_t128_b[3]
    hc16_3_x <= ex4_s[61..46]
    hc16_3_y <= ex4_c[60..45]
    hc16_3_ci0 <= ex4_g128[2]
    hc16_3_ci0_b <= ex4_g128_b[2]
    hc16_3_ci1 <= ex4_t128[2]
    hc16_3_ci1_b <= ex4_t128_b[2]
    hc16_4_x <= ex4_s[45..30]
    hc16_4_y <= ex4_c[44..29]
    hc16_4_ci0 <= ex4_g128[1]
    hc16_4_ci0_b <= ex4_g128_b[1]
    hc16_4_ci1 <= ex4_t128[1]
    hc16_4_ci1_b <= ex4_t128_b[1]
    hc16_5_x <= ex4_s[29..14]
    hc16_5_y <= ex4_c[28..13]
    hc16_5_ci0 <= ex4_g128[0]
    hc16_5_ci0_b <= ex4_g128_b[0]
    hc16_5_ci1 <= ex4_t128[0]
    hc16_5_ci1_b <= ex4_t128_b[0]
    hc16_6_x <= ex4_s[13..0]
    hc16_6_y <= ex4_c[12..0]
    ex4_g128 <= glbc_ex4_g128
    ex4_g128_b <= glbc_ex4_g128_b
    ex4_t128 <= glbc_ex4_t128
    ex4_t128_b <= glbc_ex4_t128_b
    ex5_res_hi_lat_scanin <= cat(ex5_res_hi_lat_scanout[51..0], ex5_res_lo_lat_scanout[109])
    ex5_res_hi_lat_d <= ex4_res_162_110
    ex5_res_lo_lat_scanin <= cat(ex5_res_lo_lat_scanout[108..0], act_so[8])
    ex5_res_lo_lat_d <= ex4_res_109_0
    ex5_cmp_lat_d <= cat(
      ex4_flag_lt, ex4_flag_lt_cp1, ex4_flag_gt, ex4_flag_gt_cp1, ex4_flag_eq, ex4_flag_eq_cp1,
      ex4_flag_nan, ex4_flag_nan_cp1, ex4_sign_carry, f_alg_ex4_sticky
    )
    ex5_sticky_b <= ex5_cmp_lat_qb[0]
    ex5_sign_carry_b <= ex5_cmp_lat_qb[1]
    ex5_flag_nan_b <= ex5_cmp_lat_qb[3]
    ex5_flag_eq_b <= ex5_cmp_lat_qb[5]
    ex5_flag_gt_b <= ex5_cmp_lat_qb[7]
    ex5_flag_lt_b <= ex5_cmp_lat_qb[9]
    ex4_res_109_0 <= (~((ex4_res_p0n_b & ex4_res_p0_b) & ex4_res_p1_b))
    ex4_res_162_110 <= (~(ex4_incx_p0_b & ex4_incx_p1_b))
    ex4_res <= cat(ex4_res_162_110, ex4_res_109_0)
    ex4_sel_a1_13_0 <= ex4_eac_sel_p0n[0].replicate(14)
    ex4_sel_a1_29_14 <= ex4_eac_sel_p0n[1].replicate(16)
    ex4_sel_a1_45_30 <= ex4_eac_sel_p0n[2].replicate(16)
    ex4_sel_a1_61_46 <= ex4_eac_sel_p0n[3].replicate(16)
    ex4_sel_a1_77_62 <= ex4_eac_sel_p0n[4].replicate(16)
    ex4_sel_a1_93_78 <= ex4_eac_sel_p0n[5].replicate(16)
    ex4_sel_a1_109_94 <= ex4_eac_sel_p0n[6].replicate(16)
    ex4_sel_a1 <= cat(
      ex4_sel_a1_109_94, ex4_sel_a1_93_78, ex4_sel_a1_77_62, ex4_sel_a1_61_46, ex4_sel_a1_45_30,
      ex4_sel_a1_29_14, ex4_sel_a1_13_0
    )
    ex4_sel_a2_13_0 <= ex4_eac_sel_p0[0].replicate(14)
    ex4_sel_a2_29_14 <= ex4_eac_sel_p0[1].replicate(16)
    ex4_sel_a2_45_30 <= ex4_eac_sel_p0[2].replicate(16)
    ex4_sel_a2_61_46 <= ex4_eac_sel_p0[3].replicate(16)
    ex4_sel_a2_77_62 <= ex4_eac_sel_p0[4].replicate(16)
    ex4_sel_a2_93_78 <= ex4_eac_sel_p0[5].replicate(16)
    ex4_sel_a2_109_94 <= ex4_eac_sel_p0[6].replicate(16)
    ex4_sel_a2 <= cat(
      ex4_sel_a2_109_94, ex4_sel_a2_93_78, ex4_sel_a2_77_62, ex4_sel_a2_61_46, ex4_sel_a2_45_30,
      ex4_sel_a2_29_14, ex4_sel_a2_13_0
    )
    ex4_sel_a3_13_0 <= ex4_eac_sel_p1[0].replicate(14)
    ex4_sel_a3_29_14 <= ex4_eac_sel_p1[1].replicate(16)
    ex4_sel_a3_45_30 <= ex4_eac_sel_p1[2].replicate(16)
    ex4_sel_a3_61_46 <= ex4_eac_sel_p1[3].replicate(16)
    ex4_sel_a3_77_62 <= ex4_eac_sel_p1[4].replicate(16)
    ex4_sel_a3_93_78 <= ex4_eac_sel_p1[5].replicate(16)
    ex4_sel_a3_109_94 <= ex4_eac_sel_p1[6].replicate(16)
    ex4_sel_a3 <= cat(
      ex4_sel_a3_109_94, ex4_sel_a3_93_78, ex4_sel_a3_77_62, ex4_sel_a3_61_46, ex4_sel_a3_45_30,
      ex4_sel_a3_29_14, ex4_sel_a3_13_0
    )
    f_add_ex5_to_int_ovf_wd_0_0 <= ex5_res[31]
    f_add_ex5_to_int_ovf_wd_1_1 <= ex5_res[32]
    f_add_ex5_to_int_ovf_wd <= cat(f_add_ex5_to_int_ovf_wd_1_1, f_add_ex5_to_int_ovf_wd_0_0)
    f_add_ex5_to_int_ovf_dw_0_0 <= ex5_res[63]
    f_add_ex5_to_int_ovf_dw_1_1 <= ex5_res[64]
    f_add_ex5_to_int_ovf_dw <= cat(f_add_ex5_to_int_ovf_dw_1_1, f_add_ex5_to_int_ovf_dw_0_0)
    spare_unused_0_0 <= act_lat_dout[0]
    spare_unused_1_1 <= act_lat_dout[1]
    spare_unused_2_2 <= act_lat_dout[7]
    spare_unused_3_3 <= act_lat_dout[8]
    spare_unused <= cat(spare_unused_3_3, spare_unused_2_2, spare_unused_1_1, spare_unused_0_0)
    ex4_inc_byt_c_b <= cat(inc8_0_co_b, inc8_1_co_b, inc8_2_co_b, inc8_3_co_b, inc8_4_co_b, inc8_5_co_b, inc8_6_co_b)
    ex4_inc_p0 <= cat(inc8_0_s0, inc8_1_s0, inc8_2_s0, inc8_3_s0, inc8_4_s0, inc8_5_s0, inc8_6_s0)
    ex4_inc_p1 <= cat(inc8_0_s1, inc8_1_s1, inc8_2_s1, inc8_3_s1, inc8_4_s1, inc8_5_s1, inc8_6_s1)
    ex4_s_p0 <= cat(hc16_0_s0, hc16_1_s0, hc16_2_s0, hc16_3_s0, hc16_4_s0, hc16_5_s0, hc16_6_s0)
    ex4_s_p1 <= cat(hc16_0_s1, hc16_1_s1, hc16_2_s1, hc16_3_s1, hc16_4_s1, hc16_5_s1, hc16_6_s1)
    ex4_g16 <= cat(hc16_0_g16, hc16_1_g16, hc16_2_g16, hc16_3_g16, hc16_4_g16, hc16_5_g16, hc16_6_g16)
    ex4_t16 <= cat(hc16_0_t16, hc16_1_t16, hc16_2_t16, hc16_3_t16, hc16_4_t16, hc16_5_t16, hc16_6_t16)
    ex5_res_so <= cat(ex5_res_hi_lat_scanout, ex5_res_lo_lat_scanout)
    ex5_res_l2_b <= cat(ex5_res_hi_lat_qb, ex5_res_lo_lat_qb)
    ex5_fpcc_iu_b_0_0 <= ex5_cmp_lat_qb[2]
    ex5_fpcc_iu_b_1_1 <= ex5_cmp_lat_qb[4]
    ex5_fpcc_iu_b_2_2 <= ex5_cmp_lat_qb[6]
    ex5_fpcc_iu_b_3_3 <= ex5_cmp_lat_qb[8]
    ex5_fpcc_iu_b <= cat(ex5_fpcc_iu_b_3_3, ex5_fpcc_iu_b_2_2, ex5_fpcc_iu_b_1_1, ex5_fpcc_iu_b_0_0)
  end
end
