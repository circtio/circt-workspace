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

# dev/verilog/work/fu_eov.v:33 (fixed configuration)
class FuEov < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_eov"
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
  input :mpw2_b, width: 2
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_eov_si
  output :f_eov_so
  input :ex3_act_b
  input :f_tbl_ex5_unf_expo
  input :f_tbe_ex4_may_ov
  input :f_tbe_ex4_expo, width: 13
  input :f_pic_ex4_sel_est
  input :f_eie_ex4_iexp, width: 13
  input :f_pic_ex4_sp_b
  input :f_pic_ex5_oe
  input :f_pic_ex5_ue
  input :f_pic_ex5_ov_en
  input :f_pic_ex5_uf_en
  input :f_pic_ex5_spec_sel_k_e
  input :f_pic_ex5_spec_sel_k_f
  input :f_pic_ex5_sel_ov_spec
  input :f_pic_ex5_to_int_ov_all
  input :f_lza_ex5_sh_rgt_en_eov
  input :f_lza_ex5_lza_amt_eov, width: 8
  input :f_lza_ex5_no_lza_edge
  input :f_nrm_ex5_extra_shift
  output :f_eov_ex5_may_ovf
  output :f_eov_ex6_sel_k_f
  output :f_eov_ex6_sel_k_e
  output :f_eov_ex6_sel_kif_f
  output :f_eov_ex6_sel_kif_e
  output :f_eov_ex6_unf_expo
  output :f_eov_ex6_ovf_expo
  output :f_eov_ex6_ovf_if_expo
  output :f_eov_ex6_expo_p0, width: 13
  output :f_eov_ex6_expo_p1, width: 13
  output :f_eov_ex6_expo_p0_ue1oe1, width: 5
  output :f_eov_ex6_expo_p1_ue1oe1, width: 5

  wire :sg_0
  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :ex4_act
  wire :ex3_act
  wire :ex5_act
  wire :act_spare_unused, width: 3
  wire :act_so, width: 5
  wire :act_si, width: 5
  wire :ex5_iexp_so, width: 16
  wire :ex5_iexp_si, width: 16
  wire :ex6_ovctl_so, width: 3
  wire :ex6_ovctl_si, width: 3
  wire :ex6_misc_so, width: 13
  wire :ex6_misc_si, width: 13
  wire :ex6_urnd0_so, width: 13
  wire :ex6_urnd0_si, width: 13
  wire :ex6_urnd1_so, width: 13
  wire :ex6_urnd1_si, width: 13
  wire :ex5_sp
  wire :ex5_unf_m1_co12
  wire :ex5_unf_p0_co12
  wire :ex5_ovf_m1_co12
  wire :ex5_ovf_p0_co12
  wire :ex5_ovf_p1_co12
  wire :ex5_ovf_m1
  wire :ex5_ovf_p0
  wire :ex5_ovf_p1
  wire :ex5_unf_m1
  wire :ex5_unf_p0
  wire :ex5_i_exp, width: 13
  wire :ex5_ue1oe1_k, width: 5
  wire :ex5_lzasub_sum, width: 13
  wire :ex5_lzasub_car, width: 12
  wire :ex5_lzasub_p, width: 12
  wire :ex5_lzasub_t, width: 11
  wire :ex5_lzasub_g, width: 11
  wire :ex5_lzasub_m1, width: 13
  wire :ex5_lzasub_p0, width: 13
  wire :ex5_lzasub_p1, width: 13
  wire :ex5_lzasub_c0, width: 10
  wire :ex5_lzasub_c1, width: 10
  wire :ex5_lzasub_s0, width: 11
  wire :ex5_lzasub_s1, width: 11
  wire :ex5_ovf_sum, width: 13
  wire :ex5_ovf_car, width: 12
  wire :ex5_ovf_g, width: 11
  wire :ex5_ovf_t, width: 11
  wire :ex5_ovf_p
  wire :ex5_unf_sum, width: 13
  wire :ex5_unf_car, width: 12
  wire :ex5_unf_g, width: 11
  wire :ex5_unf_t, width: 11
  wire :ex5_unf_p
  wire :ex5_unf_ci0_02t11
  wire :ex5_unf_ci1_02t11
  wire :ex5_expo_p0, width: 13
  wire :ex5_expo_p1, width: 13
  wire :ex6_expo_p0, width: 13
  wire :ex6_expo_p1, width: 13
  wire :ex6_ue1oe1_k, width: 5
  wire :ex6_ue1oe1_p0_p, width: 5
  wire :ex6_ue1oe1_p0_t, width: 3
  wire :ex6_ue1oe1_p0_g, width: 4
  wire :ex6_ue1oe1_p0_c, width: 4
  wire :ex6_ue1oe1_p1_p, width: 5
  wire :ex6_ue1oe1_p1_t, width: 3
  wire :ex6_ue1oe1_p1_g, width: 4
  wire :ex6_ue1oe1_p1_c, width: 4
  wire :ex5_lzasub_m1_c12
  wire :ex5_lzasub_p0_c12
  wire :ex5_lzasub_p1_c12
  wire :ex5_may_ovf
  wire :ex5_lza_amt_b, width: 8
  wire :ex5_lza_amt, width: 8
  wire :ex4_iexp, width: 13
  wire :ex4_sp
  wire :ex4_may_ovf
  wire :ex5_unf_c2_m1
  wire :ex5_unf_c2_p0
  wire :ex5_c2_m1
  wire :ex5_c2_p0
  wire :ex5_c2_p1
  wire :ex6_ue1oe1_p0_g2_b, width: 4
  wire :ex6_ue1oe1_p0_t2_b, width: 2
  wire :ex6_ue1oe1_p1_g2_b, width: 4
  wire :ex6_ue1oe1_p1_t2_b, width: 2
  wire :ex5_unf_g2_02t03
  wire :ex5_unf_g2_04t05
  wire :ex5_unf_g2_06t07
  wire :ex5_unf_g2_08t09
  wire :ex5_unf_g2_10t11
  wire :ex5_unf_ci0_g2
  wire :ex5_unf_ci1_g2
  wire :ex5_unf_t2_02t03
  wire :ex5_unf_t2_04t05
  wire :ex5_unf_t2_06t07
  wire :ex5_unf_t2_08t09
  wire :ex5_unf_t2_10t11
  wire :ex5_unf_g4_02t05
  wire :ex5_unf_g4_06t09
  wire :ex5_unf_ci0_g4
  wire :ex5_unf_ci1_g4
  wire :ex5_unf_t4_02t05
  wire :ex5_unf_t4_06t09
  wire :ex5_unf_g8_02t09
  wire :ex5_unf_ci0_g8
  wire :ex5_unf_ci1_g8
  wire :ex5_unf_t8_02t09
  wire :ex5_ovf_ci0_02t11
  wire :ex5_ovf_ci1_02t11
  wire :ex5_ovf_g2_02t03
  wire :ex5_ovf_g2_04t05
  wire :ex5_ovf_g2_06t07
  wire :ex5_ovf_g2_08t09
  wire :ex5_ovf_g2_ci0
  wire :ex5_ovf_g2_ci1
  wire :ex5_ovf_t2_02t03
  wire :ex5_ovf_t2_04t05
  wire :ex5_ovf_t2_06t07
  wire :ex5_ovf_t2_08t09
  wire :ex5_ovf_g4_02t05
  wire :ex5_ovf_g4_06t09
  wire :ex5_ovf_g4_ci0
  wire :ex5_ovf_g4_ci1
  wire :ex5_ovf_t4_02t05
  wire :ex5_ovf_t4_06t09
  wire :ex5_ovf_g8_02t09
  wire :ex5_ovf_g8_ci0
  wire :ex5_ovf_g8_ci1
  wire :ex5_ovf_t8_02t09
  wire :ex5_lzasub_gg02, width: 10
  wire :ex5_lzasub_gt02, width: 10
  wire :ex5_lzasub_gg04, width: 10
  wire :ex5_lzasub_gt04, width: 10
  wire :ex5_lzasub_gg08, width: 10
  wire :ex5_lzasub_gt08, width: 10
  wire :ex5_sh_rgt_en_b
  wire :ex4_may_ov_usual
  wire :ex5_ovf_calc
  wire :ex5_ovf_if_calc
  wire :ex5_unf_calc
  wire :ex5_unf_tbl
  wire :ex5_unf_tbl_spec_e
  wire :ex5_ov_en
  wire :ex5_ov_en_oe0
  wire :ex5_sel_ov_spec
  wire :ex5_unf_en_nedge
  wire :ex5_unf_ue0_nestsp
  wire :ex5_sel_k_part_f
  wire :ex5_sel_k_part_e
  wire :ex6_ovf_calc
  wire :ex6_ovf_if_calc
  wire :ex6_unf_calc
  wire :ex6_unf_tbl
  wire :ex6_unf_tbl_b
  wire :ex6_unf_tbl_spec_e
  wire :ex6_ov_en
  wire :ex6_ov_en_oe0
  wire :ex6_sel_ov_spec
  wire :ex6_unf_en_nedge
  wire :ex6_unf_ue0_nestsp
  wire :ex6_sel_k_part_f
  wire :ex6_sel_ov_spec_b
  wire :ex6_ovf_b
  wire :ex6_ovf_if_b
  wire :ex6_ovf_oe0_b
  wire :ex6_ovf_if_oe0_b
  wire :ex6_unf_b
  wire :ex6_unf_ue0_b
  wire :ex6_sel_k_part_f_b
  wire :ex6_unf_tbl_spec_e_b
  wire :ex5_sel_est
  wire :ex5_est_sp
  wire :ex5_expo_p0_0_b, width: 13
  wire :ex5_expo_p0_1_b, width: 13
  wire :ex5_expo_p1_0_b, width: 13
  wire :ex5_expo_p1_1_b, width: 13
  wire :ex5_ovf_calc_0_b
  wire :ex5_ovf_calc_1_b
  wire :ex5_ovf_if_calc_0_b
  wire :ex5_ovf_if_calc_1_b
  wire :ex5_unf_calc_0_b
  wire :ex5_unf_calc_1_b
  wire :ex6_d1clk
  wire :ex6_d2clk
  wire :ex6_lclk
  wire :unused
  wire :ex6_lcb_delay_lclkr
  wire :ex6_lcb_mpw1_b
  wire :ex6_lcb_mpw2_b
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_mpw2_b
  wire :act_lat_din, width: 5
  wire :act_lat_dout, width: 5
  wire :ex5_iexp_lat_d_mode
  wire :ex5_iexp_lat_delay_lclkr
  wire :ex5_iexp_lat_mpw1_b
  wire :ex5_iexp_lat_mpw2_b
  wire :ex5_iexp_lat_din, width: 16
  wire :ex5_iexp_lat_dout, width: 16
  wire :ex6_urnd0_lat_qb, width: 13
  wire :ex6_urnd1_lat_qb, width: 13
  wire :ex6_ovctl_lat_a1, width: 3
  wire :ex6_ovctl_lat_a2, width: 3
  wire :ex6_ovctl_lat_qb, width: 3
  wire :ex6_misc_lat_d_mode
  wire :ex6_misc_lat_delay_lclkr
  wire :ex6_misc_lat_mpw1_b
  wire :ex6_misc_lat_mpw2_b
  wire :ex6_misc_lat_din, width: 13
  wire :ex6_misc_lat_dout, width: 13
  wire :ex5_ue1oe1_k_1_1
  wire :ex5_ue1oe1_k_2_2
  wire :ex5_ue1oe1_k_3_3
  wire :ex5_ue1oe1_k_4_4
  wire :ex5_lzasub_sum_0_0
  wire :ex5_lzasub_sum_1_1
  wire :ex5_lzasub_sum_2_2
  wire :ex5_lzasub_sum_3_3
  wire :ex5_lzasub_sum_4_4
  wire :ex5_lzasub_sum_5_5
  wire :ex5_lzasub_sum_6_6
  wire :ex5_lzasub_sum_7_7
  wire :ex5_lzasub_sum_8_8
  wire :ex5_lzasub_sum_9_9
  wire :ex5_lzasub_sum_10_10
  wire :ex5_lzasub_sum_11_11
  wire :ex5_lzasub_sum_12_12
  wire :ex5_lzasub_car_0_0
  wire :ex5_lzasub_car_1_1
  wire :ex5_lzasub_car_2_2
  wire :ex5_lzasub_car_3_3
  wire :ex5_lzasub_car_4_4
  wire :ex5_lzasub_car_5_5
  wire :ex5_lzasub_car_6_6
  wire :ex5_lzasub_car_7_7
  wire :ex5_lzasub_car_8_8
  wire :ex5_lzasub_car_9_9
  wire :ex5_lzasub_car_10_10
  wire :ex5_lzasub_car_11_11
  wire :ex5_lzasub_m1_0_0
  wire :ex5_lzasub_m1_1_1
  wire :ex5_lzasub_m1_12_2, width: 11
  wire :ex5_lzasub_p0_0_0
  wire :ex5_lzasub_p0_1_1
  wire :ex5_lzasub_p0_12_2, width: 11
  wire :ex5_lzasub_p1_0_0
  wire :ex5_lzasub_p1_1_1
  wire :ex5_lzasub_p1_12_2, width: 11
  wire :ex5_lzasub_gg02_0_0
  wire :ex5_lzasub_gg02_1_1
  wire :ex5_lzasub_gg02_2_2
  wire :ex5_lzasub_gg02_3_3
  wire :ex5_lzasub_gg02_4_4
  wire :ex5_lzasub_gg02_5_5
  wire :ex5_lzasub_gg02_6_6
  wire :ex5_lzasub_gg02_7_7
  wire :ex5_lzasub_gg02_8_8
  wire :ex5_lzasub_gg02_9_9
  wire :ex5_lzasub_gt02_0_0
  wire :ex5_lzasub_gt02_1_1
  wire :ex5_lzasub_gt02_2_2
  wire :ex5_lzasub_gt02_3_3
  wire :ex5_lzasub_gt02_4_4
  wire :ex5_lzasub_gt02_5_5
  wire :ex5_lzasub_gt02_6_6
  wire :ex5_lzasub_gt02_7_7
  wire :ex5_lzasub_gt02_8_8
  wire :ex5_lzasub_gt02_9_9
  wire :ex5_lzasub_gg04_0_0
  wire :ex5_lzasub_gg04_1_1
  wire :ex5_lzasub_gg04_2_2
  wire :ex5_lzasub_gg04_3_3
  wire :ex5_lzasub_gg04_4_4
  wire :ex5_lzasub_gg04_5_5
  wire :ex5_lzasub_gg04_6_6
  wire :ex5_lzasub_gg04_7_7
  wire :ex5_lzasub_gg04_8_8
  wire :ex5_lzasub_gg04_9_9
  wire :ex5_lzasub_gt04_0_0
  wire :ex5_lzasub_gt04_1_1
  wire :ex5_lzasub_gt04_2_2
  wire :ex5_lzasub_gt04_3_3
  wire :ex5_lzasub_gt04_4_4
  wire :ex5_lzasub_gt04_5_5
  wire :ex5_lzasub_gt04_6_6
  wire :ex5_lzasub_gt04_7_7
  wire :ex5_lzasub_gt04_8_8
  wire :ex5_lzasub_gt04_9_9
  wire :ex5_lzasub_gg08_0_0
  wire :ex5_lzasub_gg08_1_1
  wire :ex5_lzasub_gg08_2_2
  wire :ex5_lzasub_gg08_3_3
  wire :ex5_lzasub_gg08_4_4
  wire :ex5_lzasub_gg08_5_5
  wire :ex5_lzasub_gg08_6_6
  wire :ex5_lzasub_gg08_7_7
  wire :ex5_lzasub_gg08_8_8
  wire :ex5_lzasub_gg08_9_9
  wire :ex5_lzasub_gt08_0_0
  wire :ex5_lzasub_gt08_1_1
  wire :ex5_lzasub_gt08_2_2
  wire :ex5_lzasub_gt08_3_3
  wire :ex5_lzasub_gt08_4_4
  wire :ex5_lzasub_gt08_5_5
  wire :ex5_lzasub_gt08_6_6
  wire :ex5_lzasub_gt08_7_7
  wire :ex5_lzasub_gt08_8_8
  wire :ex5_lzasub_gt08_9_9
  wire :ex5_lzasub_c0_0_0
  wire :ex5_lzasub_c0_1_1
  wire :ex5_lzasub_c0_2_2
  wire :ex5_lzasub_c0_3_3
  wire :ex5_lzasub_c0_4_4
  wire :ex5_lzasub_c0_5_5
  wire :ex5_lzasub_c0_6_6
  wire :ex5_lzasub_c0_7_7
  wire :ex5_lzasub_c0_8_8
  wire :ex5_lzasub_c0_9_9
  wire :ex5_lzasub_c1_0_0
  wire :ex5_lzasub_c1_1_1
  wire :ex5_lzasub_c1_2_2
  wire :ex5_lzasub_c1_3_3
  wire :ex5_lzasub_c1_4_4
  wire :ex5_lzasub_c1_5_5
  wire :ex5_lzasub_c1_6_6
  wire :ex5_lzasub_c1_7_7
  wire :ex5_lzasub_c1_8_8
  wire :ex5_lzasub_c1_9_9
  wire :ex5_ovf_sum_0_0
  wire :ex5_ovf_sum_1_1
  wire :ex5_ovf_sum_2_2
  wire :ex5_ovf_sum_3_3
  wire :ex5_ovf_sum_4_4
  wire :ex5_ovf_sum_5_5
  wire :ex5_ovf_sum_6_6
  wire :ex5_ovf_sum_7_7
  wire :ex5_ovf_sum_8_8
  wire :ex5_ovf_sum_9_9
  wire :ex5_ovf_sum_10_10
  wire :ex5_ovf_sum_11_11
  wire :ex5_ovf_sum_12_12
  wire :ex5_ovf_car_0_0
  wire :ex5_ovf_car_1_1
  wire :ex5_ovf_car_2_2
  wire :ex5_ovf_car_3_3
  wire :ex5_ovf_car_4_4
  wire :ex5_ovf_car_5_5
  wire :ex5_ovf_car_6_6
  wire :ex5_ovf_car_7_7
  wire :ex5_ovf_car_8_8
  wire :ex5_ovf_car_9_9
  wire :ex5_ovf_car_10_10
  wire :ex5_ovf_car_11_11
  wire :ex5_unf_sum_0_0
  wire :ex5_unf_sum_1_1
  wire :ex5_unf_sum_2_2
  wire :ex5_unf_sum_3_3
  wire :ex5_unf_sum_4_4
  wire :ex5_unf_sum_5_5
  wire :ex5_unf_sum_6_6
  wire :ex5_unf_sum_7_7
  wire :ex5_unf_sum_8_8
  wire :ex5_unf_sum_9_9
  wire :ex5_unf_sum_10_10
  wire :ex5_unf_sum_11_11
  wire :ex5_unf_sum_12_12
  wire :ex5_unf_car_0_0
  wire :ex5_unf_car_1_1
  wire :ex5_unf_car_2_2
  wire :ex5_unf_car_3_3
  wire :ex5_unf_car_4_4
  wire :ex5_unf_car_5_5
  wire :ex5_unf_car_6_6
  wire :ex5_unf_car_7_7
  wire :ex5_unf_car_8_8
  wire :ex5_unf_car_9_9
  wire :ex5_unf_car_10_10
  wire :ex5_unf_car_11_11
  wire :f_eov_ex6_expo_p0_ue1oe1_0_0
  wire :f_eov_ex6_expo_p0_ue1oe1_4_1, width: 4
  wire :ex6_ue1oe1_p0_g2_b_0_0
  wire :ex6_ue1oe1_p0_g2_b_1_1
  wire :ex6_ue1oe1_p0_g2_b_2_2
  wire :ex6_ue1oe1_p0_g2_b_3_3
  wire :ex6_ue1oe1_p0_t2_b_0_0
  wire :ex6_ue1oe1_p0_t2_b_1_1
  wire :ex6_ue1oe1_p0_c_0_0
  wire :ex6_ue1oe1_p0_c_1_1
  wire :ex6_ue1oe1_p0_c_2_2
  wire :ex6_ue1oe1_p0_c_3_3
  wire :f_eov_ex6_expo_p1_ue1oe1_0_0
  wire :f_eov_ex6_expo_p1_ue1oe1_4_1, width: 4
  wire :ex6_ue1oe1_p1_g2_b_0_0
  wire :ex6_ue1oe1_p1_g2_b_1_1
  wire :ex6_ue1oe1_p1_g2_b_2_2
  wire :ex6_ue1oe1_p1_g2_b_3_3
  wire :ex6_ue1oe1_p1_t2_b_0_0
  wire :ex6_ue1oe1_p1_t2_b_1_1
  wire :ex6_ue1oe1_p1_c_0_0
  wire :ex6_ue1oe1_p1_c_1_1
  wire :ex6_ue1oe1_p1_c_2_2
  wire :ex6_ue1oe1_p1_c_3_3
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

  instance :ex6_lcb, TriLcbnd
  port :vdd => [:ex6_lcb, :vd]
  port :gnd => [:ex6_lcb, :gd]
  port :ex5_act => [:ex6_lcb, :act]
  port :ex6_lcb_delay_lclkr => [:ex6_lcb, :delay_lclkr]
  port :ex6_lcb_mpw1_b => [:ex6_lcb, :mpw1_b]
  port :ex6_lcb_mpw2_b => [:ex6_lcb, :mpw2_b]
  port :clk => [:ex6_lcb, :clk]
  port :rst => [:ex6_lcb, :rst]
  port :force_t => [:ex6_lcb, :force_t]
  port :sg_0 => [:ex6_lcb, :sg]
  port :thold_0_b => [:ex6_lcb, :thold_b]
  port [:ex6_lcb, :d1clk] => :ex6_d1clk
  port [:ex6_lcb, :d2clk] => :ex6_d2clk
  port [:ex6_lcb, :lclk] => :ex6_lclk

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
  port :act_lat_mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_so
  port [:act_lat, :dout] => :act_lat_dout

  instance :ex5_iexp_lat, TriRlmregP400
  port :vdd => [:ex5_iexp_lat, :vd]
  port :gnd => [:ex5_iexp_lat, :gd]
  port :clk => [:ex5_iexp_lat, :clk]
  port :rst => [:ex5_iexp_lat, :rst]
  port :ex4_act => [:ex5_iexp_lat, :act]
  port :force_t => [:ex5_iexp_lat, :force_t]
  port :thold_0_b => [:ex5_iexp_lat, :thold_b]
  port :ex5_iexp_lat_d_mode => [:ex5_iexp_lat, :d_mode]
  port :sg_0 => [:ex5_iexp_lat, :sg]
  port :ex5_iexp_lat_delay_lclkr => [:ex5_iexp_lat, :delay_lclkr]
  port :ex5_iexp_lat_mpw1_b => [:ex5_iexp_lat, :mpw1_b]
  port :ex5_iexp_lat_mpw2_b => [:ex5_iexp_lat, :mpw2_b]
  port :ex5_iexp_si => [:ex5_iexp_lat, :scin]
  port :ex5_iexp_lat_din => [:ex5_iexp_lat, :din]
  port [:ex5_iexp_lat, :scout] => :ex5_iexp_so
  port [:ex5_iexp_lat, :dout] => :ex5_iexp_lat_dout

  instance :ex6_urnd0_lat, TriNand2Nlats
  port :vdd => [:ex6_urnd0_lat, :vd]
  port :gnd => [:ex6_urnd0_lat, :gd]
  port :clk => [:ex6_urnd0_lat, :clk]
  port :rst => [:ex6_urnd0_lat, :rst]
  port :ex6_d1clk => [:ex6_urnd0_lat, :d1clk]
  port :ex6_d2clk => [:ex6_urnd0_lat, :d2clk]
  port :ex6_urnd0_si => [:ex6_urnd0_lat, :scanin]
  port [:ex6_urnd0_lat, :scanout] => :ex6_urnd0_so
  port :ex5_expo_p0_0_b => [:ex6_urnd0_lat, :a1]
  port :ex5_expo_p0_1_b => [:ex6_urnd0_lat, :a2]
  port [:ex6_urnd0_lat, :qb] => :ex6_urnd0_lat_qb

  instance :ex6_urnd1_lat, TriNand2Nlats
  port :vdd => [:ex6_urnd1_lat, :vd]
  port :gnd => [:ex6_urnd1_lat, :gd]
  port :clk => [:ex6_urnd1_lat, :clk]
  port :rst => [:ex6_urnd1_lat, :rst]
  port :ex6_d1clk => [:ex6_urnd1_lat, :d1clk]
  port :ex6_d2clk => [:ex6_urnd1_lat, :d2clk]
  port :ex6_urnd1_si => [:ex6_urnd1_lat, :scanin]
  port [:ex6_urnd1_lat, :scanout] => :ex6_urnd1_so
  port :ex5_expo_p1_0_b => [:ex6_urnd1_lat, :a1]
  port :ex5_expo_p1_1_b => [:ex6_urnd1_lat, :a2]
  port [:ex6_urnd1_lat, :qb] => :ex6_urnd1_lat_qb

  instance :ex6_ovctl_lat, TriNand2Nlats401
  port :vdd => [:ex6_ovctl_lat, :vd]
  port :gnd => [:ex6_ovctl_lat, :gd]
  port :clk => [:ex6_ovctl_lat, :clk]
  port :rst => [:ex6_ovctl_lat, :rst]
  port :ex6_d1clk => [:ex6_ovctl_lat, :d1clk]
  port :ex6_d2clk => [:ex6_ovctl_lat, :d2clk]
  port :ex6_ovctl_si => [:ex6_ovctl_lat, :scanin]
  port [:ex6_ovctl_lat, :scanout] => :ex6_ovctl_so
  port :ex6_ovctl_lat_a1 => [:ex6_ovctl_lat, :a1]
  port :ex6_ovctl_lat_a2 => [:ex6_ovctl_lat, :a2]
  port [:ex6_ovctl_lat, :qb] => :ex6_ovctl_lat_qb

  instance :ex6_misc_lat, TriRlmregP398
  port :vdd => [:ex6_misc_lat, :vd]
  port :gnd => [:ex6_misc_lat, :gd]
  port :clk => [:ex6_misc_lat, :clk]
  port :rst => [:ex6_misc_lat, :rst]
  port :ex5_act => [:ex6_misc_lat, :act]
  port :force_t => [:ex6_misc_lat, :force_t]
  port :thold_0_b => [:ex6_misc_lat, :thold_b]
  port :ex6_misc_lat_d_mode => [:ex6_misc_lat, :d_mode]
  port :sg_0 => [:ex6_misc_lat, :sg]
  port :ex6_misc_lat_delay_lclkr => [:ex6_misc_lat, :delay_lclkr]
  port :ex6_misc_lat_mpw1_b => [:ex6_misc_lat, :mpw1_b]
  port :ex6_misc_lat_mpw2_b => [:ex6_misc_lat, :mpw2_b]
  port :ex6_misc_si => [:ex6_misc_lat, :scin]
  port :ex6_misc_lat_din => [:ex6_misc_lat, :din]
  port [:ex6_misc_lat, :scout] => :ex6_misc_so
  port [:ex6_misc_lat, :dout] => :ex6_misc_lat_dout

  behavior do
    unused <= ((((reduce_or(ex5_expo_p0) | reduce_or(ex5_expo_p1)) | ex5_ovf_calc) | ex5_ovf_if_calc) | ex5_unf_calc)
    ex3_act <= (~ex3_act_b)
    ex4_iexp <= (((~f_pic_ex4_sel_est).replicate(13) & f_eie_ex4_iexp) | (f_pic_ex4_sel_est.replicate(13) & f_tbe_ex4_expo))
    ex4_sp <= (~f_pic_ex4_sp_b)
    ex4_may_ovf <= ((ex4_may_ov_usual & (~f_pic_ex4_sel_est)) | (f_tbe_ex4_may_ov & f_pic_ex4_sel_est))
    _ex4_may_ov_usual_1 = (((~f_eie_ex4_iexp[12]) & f_eie_ex4_iexp[11]) | (((~f_eie_ex4_iexp[12]) & f_eie_ex4_iexp[10]) & f_eie_ex4_iexp[9]))
    _ex4_may_ov_usual_2 = ((_ex4_may_ov_usual_1 | (((~f_eie_ex4_iexp[12]) & f_eie_ex4_iexp[10]) & f_eie_ex4_iexp[8])) | (((~f_eie_ex4_iexp[12]) & f_eie_ex4_iexp[10]) & f_eie_ex4_iexp[7]))
    ex4_may_ov_usual <= ((_ex4_may_ov_usual_2 | (((~f_eie_ex4_iexp[12]) & f_eie_ex4_iexp[10]) & f_eie_ex4_iexp[6])) | ((((~f_eie_ex4_iexp[12]) & f_eie_ex4_iexp[10]) & f_eie_ex4_iexp[5]) & f_eie_ex4_iexp[4]))
    f_eov_ex5_may_ovf <= ex5_may_ovf
    ex5_lza_amt_b <= (~f_lza_ex5_lza_amt_eov)
    ex5_lza_amt <= f_lza_ex5_lza_amt_eov
    ex5_sh_rgt_en_b <= (~f_lza_ex5_sh_rgt_en_eov)
    _ex5_lzasub_p_3 = cat(
      ex5_lzasub_sum_12_12, ex5_lzasub_sum_11_11, ex5_lzasub_sum_10_10, ex5_lzasub_sum_9_9,
      ex5_lzasub_sum_8_8, ex5_lzasub_sum_7_7, ex5_lzasub_sum_6_6, ex5_lzasub_sum_5_5,
      ex5_lzasub_sum_4_4, ex5_lzasub_sum_3_3, ex5_lzasub_sum_2_2, ex5_lzasub_sum_1_1
    )
    ex5_lzasub_p <= (ex5_lzasub_car ^ _ex5_lzasub_p_3)
    _ex5_lzasub_t_4 = cat(
      ex5_lzasub_car_10_10, ex5_lzasub_car_9_9, ex5_lzasub_car_8_8, ex5_lzasub_car_7_7,
      ex5_lzasub_car_6_6, ex5_lzasub_car_5_5, ex5_lzasub_car_4_4, ex5_lzasub_car_3_3,
      ex5_lzasub_car_2_2, ex5_lzasub_car_1_1, ex5_lzasub_car_0_0
    )
    _ex5_lzasub_t_5 = cat(
      ex5_lzasub_sum_11_11, ex5_lzasub_sum_10_10, ex5_lzasub_sum_9_9, ex5_lzasub_sum_8_8,
      ex5_lzasub_sum_7_7, ex5_lzasub_sum_6_6, ex5_lzasub_sum_5_5, ex5_lzasub_sum_4_4,
      ex5_lzasub_sum_3_3, ex5_lzasub_sum_2_2, ex5_lzasub_sum_1_1
    )
    ex5_lzasub_t <= (_ex5_lzasub_t_4 | _ex5_lzasub_t_5)
    ex5_lzasub_g <= (_ex5_lzasub_t_4 & _ex5_lzasub_t_5)
    ex5_lzasub_m1_c12 <= ex5_lzasub_g[0]
    ex5_lzasub_p0_c12 <= (ex5_lzasub_g[0] | (ex5_lzasub_t[0] & ex5_lzasub_sum_0_0))
    ex5_lzasub_p1_c12 <= ex5_lzasub_t[0]
    ex5_lzasub_s0 <= (ex5_lzasub_p[11..1] ^ cat(ex5_lzasub_c0, lit(0, width: 1)))
    ex5_lzasub_s1 <= (ex5_lzasub_p[11..1] ^ cat(ex5_lzasub_c1, lit(1, width: 1)))
    _ex5_ovf_g_6 = cat(
      ex5_ovf_car_10_10, ex5_ovf_car_9_9, ex5_ovf_car_8_8, ex5_ovf_car_7_7, ex5_ovf_car_6_6,
      ex5_ovf_car_5_5, ex5_ovf_car_4_4, ex5_ovf_car_3_3, ex5_ovf_car_2_2, ex5_ovf_car_1_1,
      ex5_ovf_car_0_0
    )
    _ex5_ovf_g_7 = cat(
      ex5_ovf_sum_11_11, ex5_ovf_sum_10_10, ex5_ovf_sum_9_9, ex5_ovf_sum_8_8, ex5_ovf_sum_7_7,
      ex5_ovf_sum_6_6, ex5_ovf_sum_5_5, ex5_ovf_sum_4_4, ex5_ovf_sum_3_3, ex5_ovf_sum_2_2,
      ex5_ovf_sum_1_1
    )
    ex5_ovf_g <= (_ex5_ovf_g_6 & _ex5_ovf_g_7)
    ex5_ovf_t <= (_ex5_ovf_g_6 | _ex5_ovf_g_7)
    ex5_ovf_p <= (ex5_ovf_car_11_11 ^ ex5_ovf_sum_12_12)
    ex5_ovf_m1_co12 <= ex5_ovf_g[0]
    ex5_ovf_p0_co12 <= (ex5_ovf_g[0] | (ex5_ovf_t[0] & ex5_ovf_sum_0_0))
    ex5_ovf_p1_co12 <= ex5_ovf_t[0]
    ex5_ovf_g2_02t03 <= (ex5_ovf_g[10] | (ex5_ovf_t[10] & ex5_ovf_g[9]))
    ex5_ovf_g2_04t05 <= (ex5_ovf_g[8] | (ex5_ovf_t[8] & ex5_ovf_g[7]))
    ex5_ovf_g2_06t07 <= (ex5_ovf_g[6] | (ex5_ovf_t[6] & ex5_ovf_g[5]))
    ex5_ovf_g2_08t09 <= (ex5_ovf_g[4] | (ex5_ovf_t[4] & ex5_ovf_g[3]))
    ex5_ovf_g2_ci0 <= (ex5_ovf_g[2] | (ex5_ovf_t[2] & ex5_ovf_g[1]))
    ex5_ovf_g2_ci1 <= (ex5_ovf_g[2] | (ex5_ovf_t[2] & ex5_ovf_t[1]))
    ex5_ovf_t2_02t03 <= (ex5_ovf_t[10] & ex5_ovf_t[9])
    ex5_ovf_t2_04t05 <= (ex5_ovf_t[8] & ex5_ovf_t[7])
    ex5_ovf_t2_06t07 <= (ex5_ovf_t[6] & ex5_ovf_t[5])
    ex5_ovf_t2_08t09 <= (ex5_ovf_t[4] & ex5_ovf_t[3])
    ex5_ovf_g4_02t05 <= (ex5_ovf_g2_02t03 | (ex5_ovf_t2_02t03 & ex5_ovf_g2_04t05))
    ex5_ovf_g4_06t09 <= (ex5_ovf_g2_06t07 | (ex5_ovf_t2_06t07 & ex5_ovf_g2_08t09))
    ex5_ovf_g4_ci0 <= ex5_ovf_g2_ci0
    ex5_ovf_g4_ci1 <= ex5_ovf_g2_ci1
    ex5_ovf_t4_02t05 <= (ex5_ovf_t2_02t03 & ex5_ovf_t2_04t05)
    ex5_ovf_t4_06t09 <= (ex5_ovf_t2_06t07 & ex5_ovf_t2_08t09)
    ex5_ovf_g8_02t09 <= (ex5_ovf_g4_02t05 | (ex5_ovf_t4_02t05 & ex5_ovf_g4_06t09))
    ex5_ovf_g8_ci0 <= ex5_ovf_g4_ci0
    ex5_ovf_g8_ci1 <= ex5_ovf_g4_ci1
    ex5_ovf_t8_02t09 <= (ex5_ovf_t4_02t05 & ex5_ovf_t4_06t09)
    ex5_ovf_ci0_02t11 <= (ex5_ovf_g8_02t09 | (ex5_ovf_t8_02t09 & ex5_ovf_g8_ci0))
    ex5_ovf_ci1_02t11 <= (ex5_ovf_g8_02t09 | (ex5_ovf_t8_02t09 & ex5_ovf_g8_ci1))
    ex5_c2_m1 <= (ex5_ovf_ci0_02t11 | (ex5_ovf_ci1_02t11 & ex5_ovf_m1_co12))
    ex5_c2_p0 <= (ex5_ovf_ci0_02t11 | (ex5_ovf_ci1_02t11 & ex5_ovf_p0_co12))
    ex5_c2_p1 <= (ex5_ovf_ci0_02t11 | (ex5_ovf_ci1_02t11 & ex5_ovf_p1_co12))
    ex5_ovf_m1 <= ((~ex5_ovf_p) ^ ex5_c2_m1)
    ex5_ovf_p0 <= ((~ex5_ovf_p) ^ ex5_c2_p0)
    ex5_ovf_p1 <= ((~ex5_ovf_p) ^ ex5_c2_p1)
    _ex5_unf_g_8 = cat(
      ex5_unf_car_10_10, ex5_unf_car_9_9, ex5_unf_car_8_8, ex5_unf_car_7_7, ex5_unf_car_6_6,
      ex5_unf_car_5_5, ex5_unf_car_4_4, ex5_unf_car_3_3, ex5_unf_car_2_2, ex5_unf_car_1_1,
      ex5_unf_car_0_0
    )
    _ex5_unf_g_9 = cat(
      ex5_unf_sum_11_11, ex5_unf_sum_10_10, ex5_unf_sum_9_9, ex5_unf_sum_8_8, ex5_unf_sum_7_7,
      ex5_unf_sum_6_6, ex5_unf_sum_5_5, ex5_unf_sum_4_4, ex5_unf_sum_3_3, ex5_unf_sum_2_2,
      ex5_unf_sum_1_1
    )
    ex5_unf_g <= (_ex5_unf_g_8 & _ex5_unf_g_9)
    ex5_unf_t <= (_ex5_unf_g_8 | _ex5_unf_g_9)
    ex5_unf_p <= (ex5_unf_car_11_11 ^ ex5_unf_sum_12_12)
    ex5_unf_m1_co12 <= ex5_unf_g[0]
    ex5_unf_p0_co12 <= (ex5_unf_g[0] | (ex5_unf_t[0] & ex5_unf_sum_0_0))
    ex5_unf_g2_02t03 <= (ex5_unf_g[10] | (ex5_unf_t[10] & ex5_unf_g[9]))
    ex5_unf_g2_04t05 <= (ex5_unf_g[8] | (ex5_unf_t[8] & ex5_unf_g[7]))
    ex5_unf_g2_06t07 <= (ex5_unf_g[6] | (ex5_unf_t[6] & ex5_unf_g[5]))
    ex5_unf_g2_08t09 <= (ex5_unf_g[4] | (ex5_unf_t[4] & ex5_unf_g[3]))
    ex5_unf_g2_10t11 <= (ex5_unf_g[2] | (ex5_unf_t[2] & ex5_unf_g[1]))
    ex5_unf_ci0_g2 <= ex5_unf_g[0]
    ex5_unf_ci1_g2 <= ex5_unf_t[0]
    ex5_unf_t2_02t03 <= (ex5_unf_t[10] & ex5_unf_t[9])
    ex5_unf_t2_04t05 <= (ex5_unf_t[8] & ex5_unf_t[7])
    ex5_unf_t2_06t07 <= (ex5_unf_t[6] & ex5_unf_t[5])
    ex5_unf_t2_08t09 <= (ex5_unf_t[4] & ex5_unf_t[3])
    ex5_unf_t2_10t11 <= (ex5_unf_t[2] & ex5_unf_t[1])
    ex5_unf_g4_02t05 <= (ex5_unf_g2_02t03 | (ex5_unf_t2_02t03 & ex5_unf_g2_04t05))
    ex5_unf_g4_06t09 <= (ex5_unf_g2_06t07 | (ex5_unf_t2_06t07 & ex5_unf_g2_08t09))
    ex5_unf_ci0_g4 <= (ex5_unf_g2_10t11 | (ex5_unf_t2_10t11 & ex5_unf_ci0_g2))
    ex5_unf_ci1_g4 <= (ex5_unf_g2_10t11 | (ex5_unf_t2_10t11 & ex5_unf_ci1_g2))
    ex5_unf_t4_02t05 <= (ex5_unf_t2_02t03 & ex5_unf_t2_04t05)
    ex5_unf_t4_06t09 <= (ex5_unf_t2_06t07 & ex5_unf_t2_08t09)
    ex5_unf_g8_02t09 <= (ex5_unf_g4_02t05 | (ex5_unf_t4_02t05 & ex5_unf_g4_06t09))
    ex5_unf_ci0_g8 <= ex5_unf_ci0_g4
    ex5_unf_ci1_g8 <= ex5_unf_ci1_g4
    ex5_unf_t8_02t09 <= (ex5_unf_t4_02t05 & ex5_unf_t4_06t09)
    ex5_unf_ci0_02t11 <= (ex5_unf_g8_02t09 | (ex5_unf_t8_02t09 & ex5_unf_ci0_g8))
    ex5_unf_ci1_02t11 <= (ex5_unf_g8_02t09 | (ex5_unf_t8_02t09 & ex5_unf_ci1_g8))
    ex5_unf_c2_m1 <= (ex5_unf_ci0_02t11 | (ex5_unf_ci1_02t11 & ex5_unf_m1_co12))
    ex5_unf_c2_p0 <= (ex5_unf_ci0_02t11 | (ex5_unf_ci1_02t11 & ex5_unf_p0_co12))
    ex5_unf_m1 <= (ex5_unf_p ^ ex5_unf_c2_m1)
    ex5_unf_p0 <= (ex5_unf_p ^ ex5_unf_c2_p0)
    ex5_expo_p0_0_b <= (~(ex5_lzasub_m1 & f_nrm_ex5_extra_shift.replicate(13)))
    ex5_expo_p0_1_b <= (~(ex5_lzasub_p0 & (~f_nrm_ex5_extra_shift).replicate(13)))
    ex5_expo_p0 <= (~(ex5_expo_p0_0_b & ex5_expo_p0_1_b))
    ex5_expo_p1_0_b <= (~(ex5_lzasub_p0 & f_nrm_ex5_extra_shift.replicate(13)))
    ex5_expo_p1_1_b <= (~(ex5_lzasub_p1 & (~f_nrm_ex5_extra_shift).replicate(13)))
    ex5_expo_p1 <= (~(ex5_expo_p1_0_b & ex5_expo_p1_1_b))
    ex5_ovf_calc_0_b <= (~(ex5_ovf_m1 & f_nrm_ex5_extra_shift))
    ex5_ovf_calc_1_b <= (~(ex5_ovf_p0 & (~f_nrm_ex5_extra_shift)))
    ex5_ovf_calc <= (~(ex5_ovf_calc_0_b & ex5_ovf_calc_1_b))
    ex5_ovf_if_calc_0_b <= (~(ex5_ovf_p0 & f_nrm_ex5_extra_shift))
    ex5_ovf_if_calc_1_b <= (~(ex5_ovf_p1 & (~f_nrm_ex5_extra_shift)))
    ex5_ovf_if_calc <= (~(ex5_ovf_if_calc_0_b & ex5_ovf_if_calc_1_b))
    ex5_unf_calc_0_b <= (~(ex5_unf_m1 & f_nrm_ex5_extra_shift))
    ex5_unf_calc_1_b <= (~(ex5_unf_p0 & (~f_nrm_ex5_extra_shift)))
    ex5_unf_calc <= (~(ex5_unf_calc_0_b & ex5_unf_calc_1_b))
    ex5_est_sp <= (ex5_sel_est & ex5_sp)
    ex5_unf_tbl <= (f_pic_ex5_uf_en & f_tbl_ex5_unf_expo)
    ex5_unf_tbl_spec_e <= (((ex5_unf_tbl & (~ex5_est_sp)) & (~f_pic_ex5_ue)) | ex5_sel_k_part_e)
    ex5_ov_en <= f_pic_ex5_ov_en
    ex5_ov_en_oe0 <= (f_pic_ex5_ov_en & (~f_pic_ex5_oe))
    ex5_sel_ov_spec <= f_pic_ex5_sel_ov_spec
    ex5_unf_en_nedge <= (f_pic_ex5_uf_en & (~f_lza_ex5_no_lza_edge))
    ex5_unf_ue0_nestsp <= (((f_pic_ex5_uf_en & (~f_lza_ex5_no_lza_edge)) & (~f_pic_ex5_ue)) & (~ex5_est_sp))
    ex5_sel_k_part_e <= (f_pic_ex5_spec_sel_k_e | f_pic_ex5_to_int_ov_all)
    ex5_sel_k_part_f <= (f_pic_ex5_spec_sel_k_f | f_pic_ex5_to_int_ov_all)
    f_eov_ex6_expo_p0 <= ex6_expo_p0
    f_eov_ex6_expo_p1 <= ex6_expo_p1
    ex6_sel_ov_spec_b <= (~ex6_sel_ov_spec)
    ex6_ovf_b <= (~(ex6_ovf_calc & ex6_ov_en))
    ex6_ovf_if_b <= (~(ex6_ovf_if_calc & ex6_ov_en))
    ex6_ovf_oe0_b <= (~(ex6_ovf_calc & ex6_ov_en_oe0))
    ex6_ovf_if_oe0_b <= (~(ex6_ovf_if_calc & ex6_ov_en_oe0))
    ex6_unf_b <= (~(ex6_unf_calc & ex6_unf_en_nedge))
    ex6_unf_ue0_b <= (~(ex6_unf_calc & ex6_unf_ue0_nestsp))
    ex6_sel_k_part_f_b <= (~ex6_sel_k_part_f)
    ex6_unf_tbl_spec_e_b <= (~ex6_unf_tbl_spec_e)
    ex6_unf_tbl_b <= (~ex6_unf_tbl)
    f_eov_ex6_ovf_expo <= (~(ex6_ovf_b & ex6_sel_ov_spec_b))
    f_eov_ex6_ovf_if_expo <= (~(ex6_ovf_if_b & ex6_sel_ov_spec_b))
    f_eov_ex6_sel_k_f <= (~(ex6_ovf_oe0_b & ex6_sel_k_part_f_b))
    f_eov_ex6_sel_kif_f <= (~(ex6_ovf_if_oe0_b & ex6_sel_k_part_f_b))
    f_eov_ex6_unf_expo <= (~(ex6_unf_b & ex6_unf_tbl_b))
    f_eov_ex6_sel_k_e <= (~((ex6_unf_ue0_b & ex6_unf_tbl_spec_e_b) & ex6_ovf_oe0_b))
    f_eov_ex6_sel_kif_e <= (~((ex6_unf_ue0_b & ex6_unf_tbl_spec_e_b) & ex6_ovf_if_oe0_b))
    ex6_ue1oe1_p0_p <= (ex6_expo_p0[10..6] ^ ex6_ue1oe1_k)
    ex6_ue1oe1_p0_g <= (ex6_expo_p0[9..6] & ex6_ue1oe1_k[3..0])
    ex6_ue1oe1_p0_t <= (ex6_expo_p0[9..7] | ex6_ue1oe1_k[3..1])
    ex6_ue1oe1_p1_p <= (ex6_expo_p1[10..6] ^ ex6_ue1oe1_k)
    ex6_ue1oe1_p1_g <= (ex6_expo_p1[9..6] & ex6_ue1oe1_k[3..0])
    ex6_ue1oe1_p1_t <= (ex6_expo_p1[9..7] | ex6_ue1oe1_k[3..1])
    act_si <= cat(act_so[3..0], f_eov_si)
    ex5_iexp_si <= cat(ex5_iexp_so[14..0], act_so[4])
    ex6_ovctl_si <= cat(ex6_ovctl_so[1..0], ex5_iexp_so[15])
    ex6_misc_si <= cat(ex6_misc_so[11..0], ex6_ovctl_so[2])
    ex6_urnd0_si <= cat(ex6_urnd0_so[11..0], ex6_misc_so[12])
    ex6_urnd1_si <= cat(ex6_urnd1_so[11..0], ex6_urnd0_so[12])
    f_eov_so <= ex6_urnd1_so[12]
    ex6_lcb_delay_lclkr <= delay_lclkr[0]
    ex6_lcb_mpw1_b <= mpw1_b[0]
    ex6_lcb_mpw2_b <= mpw2_b[0]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_mpw2_b <= mpw2_b[1]
    act_lat_din <= cat(act_spare_unused_2_2, act_spare_unused_1_1, ex3_act, ex4_act, act_spare_unused_0_0)
    ex5_act <= act_lat_dout[1]
    ex4_act <= act_lat_dout[2]
    ex5_iexp_lat_d_mode <= lit(1, width: 1)
    ex5_iexp_lat_delay_lclkr <= delay_lclkr[1]
    ex5_iexp_lat_mpw1_b <= mpw1_b[1]
    ex5_iexp_lat_mpw2_b <= mpw2_b[1]
    ex5_iexp_lat_din <= cat(ex4_sp, ex4_iexp, ex4_may_ovf, f_pic_ex4_sel_est)
    ex5_sel_est <= ex5_iexp_lat_dout[0]
    ex5_may_ovf <= ex5_iexp_lat_dout[1]
    ex5_i_exp <= ex5_iexp_lat_dout[14..2]
    ex5_sp <= ex5_iexp_lat_dout[15]
    ex6_expo_p0 <= ex6_urnd0_lat_qb
    ex6_expo_p1 <= ex6_urnd1_lat_qb
    ex6_ovctl_lat_a1 <= cat(ex5_ovf_calc_0_b, ex5_ovf_if_calc_0_b, ex5_unf_calc_0_b)
    ex6_ovctl_lat_a2 <= cat(ex5_ovf_calc_1_b, ex5_ovf_if_calc_1_b, ex5_unf_calc_1_b)
    ex6_unf_calc <= ex6_ovctl_lat_qb[0]
    ex6_ovf_if_calc <= ex6_ovctl_lat_qb[1]
    ex6_ovf_calc <= ex6_ovctl_lat_qb[2]
    ex6_misc_lat_d_mode <= lit(1, width: 1)
    ex6_misc_lat_delay_lclkr <= delay_lclkr[0]
    ex6_misc_lat_mpw1_b <= mpw1_b[0]
    ex6_misc_lat_mpw2_b <= mpw2_b[0]
    ex6_misc_lat_din <= cat(
      ex5_unf_tbl, ex5_unf_tbl_spec_e, ex5_ov_en, ex5_ov_en_oe0, ex5_sel_ov_spec, ex5_unf_en_nedge,
      ex5_unf_ue0_nestsp, ex5_sel_k_part_f, ex5_ue1oe1_k
    )
    ex6_ue1oe1_k <= ex6_misc_lat_dout[4..0]
    ex6_sel_k_part_f <= ex6_misc_lat_dout[5]
    ex6_unf_ue0_nestsp <= ex6_misc_lat_dout[6]
    ex6_unf_en_nedge <= ex6_misc_lat_dout[7]
    ex6_sel_ov_spec <= ex6_misc_lat_dout[8]
    ex6_ov_en_oe0 <= ex6_misc_lat_dout[9]
    ex6_ov_en <= ex6_misc_lat_dout[10]
    ex6_unf_tbl_spec_e <= ex6_misc_lat_dout[11]
    ex6_unf_tbl <= ex6_misc_lat_dout[12]
    ex5_ue1oe1_k_1_1 <= ((~ex5_may_ovf) & ex5_sp)
    ex5_ue1oe1_k_2_2 <= (ex5_may_ovf & ex5_sp)
    ex5_ue1oe1_k_3_3 <= ((~ex5_sp) | (ex5_may_ovf & ex5_sp))
    ex5_ue1oe1_k_4_4 <= (((~ex5_may_ovf) & (~ex5_sp)) | (ex5_may_ovf & ex5_sp))
    ex5_ue1oe1_k <= cat(ex5_ue1oe1_k_4_4, ex5_ue1oe1_k_3_3, ex5_ue1oe1_k_2_2, ex5_ue1oe1_k_1_1, ex5_sp)
    ex5_lzasub_sum_0_0 <= (~(ex5_lza_amt_b[0] ^ ex5_i_exp[0]))
    ex5_lzasub_sum_1_1 <= (ex5_lza_amt_b[1] ^ ex5_i_exp[1])
    ex5_lzasub_sum_2_2 <= (ex5_lza_amt_b[2] ^ ex5_i_exp[2])
    ex5_lzasub_sum_3_3 <= (ex5_lza_amt_b[3] ^ ex5_i_exp[3])
    ex5_lzasub_sum_4_4 <= (ex5_lza_amt_b[4] ^ ex5_i_exp[4])
    ex5_lzasub_sum_5_5 <= (ex5_lza_amt_b[5] ^ ex5_i_exp[5])
    ex5_lzasub_sum_6_6 <= (ex5_lza_amt_b[6] ^ ex5_i_exp[6])
    ex5_lzasub_sum_7_7 <= (ex5_lza_amt_b[7] ^ ex5_i_exp[7])
    ex5_lzasub_sum_8_8 <= (ex5_sh_rgt_en_b ^ ex5_i_exp[8])
    ex5_lzasub_sum_9_9 <= (ex5_sh_rgt_en_b ^ ex5_i_exp[9])
    ex5_lzasub_sum_10_10 <= (ex5_sh_rgt_en_b ^ ex5_i_exp[10])
    ex5_lzasub_sum_11_11 <= (ex5_sh_rgt_en_b ^ ex5_i_exp[11])
    ex5_lzasub_sum_12_12 <= (ex5_sh_rgt_en_b ^ ex5_i_exp[12])
    ex5_lzasub_sum <= cat(
      ex5_lzasub_sum_12_12, ex5_lzasub_sum_11_11, ex5_lzasub_sum_10_10, ex5_lzasub_sum_9_9,
      ex5_lzasub_sum_8_8, ex5_lzasub_sum_7_7, ex5_lzasub_sum_6_6, ex5_lzasub_sum_5_5,
      ex5_lzasub_sum_4_4, ex5_lzasub_sum_3_3, ex5_lzasub_sum_2_2, ex5_lzasub_sum_1_1,
      ex5_lzasub_sum_0_0
    )
    ex5_lzasub_car_0_0 <= (ex5_lza_amt_b[0] | ex5_i_exp[0])
    ex5_lzasub_car_1_1 <= (ex5_lza_amt_b[1] & ex5_i_exp[1])
    ex5_lzasub_car_2_2 <= (ex5_lza_amt_b[2] & ex5_i_exp[2])
    ex5_lzasub_car_3_3 <= (ex5_lza_amt_b[3] & ex5_i_exp[3])
    ex5_lzasub_car_4_4 <= (ex5_lza_amt_b[4] & ex5_i_exp[4])
    ex5_lzasub_car_5_5 <= (ex5_lza_amt_b[5] & ex5_i_exp[5])
    ex5_lzasub_car_6_6 <= (ex5_lza_amt_b[6] & ex5_i_exp[6])
    ex5_lzasub_car_7_7 <= (ex5_lza_amt_b[7] & ex5_i_exp[7])
    ex5_lzasub_car_8_8 <= (ex5_sh_rgt_en_b & ex5_i_exp[8])
    ex5_lzasub_car_9_9 <= (ex5_sh_rgt_en_b & ex5_i_exp[9])
    ex5_lzasub_car_10_10 <= (ex5_sh_rgt_en_b & ex5_i_exp[10])
    ex5_lzasub_car_11_11 <= (ex5_sh_rgt_en_b & ex5_i_exp[11])
    ex5_lzasub_car <= cat(
      ex5_lzasub_car_11_11, ex5_lzasub_car_10_10, ex5_lzasub_car_9_9, ex5_lzasub_car_8_8,
      ex5_lzasub_car_7_7, ex5_lzasub_car_6_6, ex5_lzasub_car_5_5, ex5_lzasub_car_4_4,
      ex5_lzasub_car_3_3, ex5_lzasub_car_2_2, ex5_lzasub_car_1_1, ex5_lzasub_car_0_0
    )
    ex5_lzasub_m1_0_0 <= ex5_lzasub_sum_0_0
    ex5_lzasub_m1_1_1 <= ex5_lzasub_p[0]
    ex5_lzasub_m1_12_2 <= ((ex5_lzasub_s0 & (~ex5_lzasub_m1_c12).replicate(11)) | (ex5_lzasub_s1 & ex5_lzasub_m1_c12.replicate(11)))
    ex5_lzasub_m1 <= cat(ex5_lzasub_m1_12_2, ex5_lzasub_m1_1_1, ex5_lzasub_m1_0_0)
    ex5_lzasub_p0_0_0 <= (~ex5_lzasub_sum_0_0)
    ex5_lzasub_p0_1_1 <= (ex5_lzasub_p[0] ^ ex5_lzasub_sum_0_0)
    ex5_lzasub_p0_12_2 <= ((ex5_lzasub_s0 & (~ex5_lzasub_p0_c12).replicate(11)) | (ex5_lzasub_s1 & ex5_lzasub_p0_c12.replicate(11)))
    ex5_lzasub_p0 <= cat(ex5_lzasub_p0_12_2, ex5_lzasub_p0_1_1, ex5_lzasub_p0_0_0)
    ex5_lzasub_p1_0_0 <= ex5_lzasub_sum_0_0
    ex5_lzasub_p1_1_1 <= (~ex5_lzasub_p[0])
    ex5_lzasub_p1_12_2 <= ((ex5_lzasub_s0 & (~ex5_lzasub_p1_c12).replicate(11)) | (ex5_lzasub_s1 & ex5_lzasub_p1_c12.replicate(11)))
    ex5_lzasub_p1 <= cat(ex5_lzasub_p1_12_2, ex5_lzasub_p1_1_1, ex5_lzasub_p1_0_0)
    ex5_lzasub_gg02_0_0 <= ex5_lzasub_g[1]
    ex5_lzasub_gg02_1_1 <= (ex5_lzasub_g[2] | (ex5_lzasub_t[2] & ex5_lzasub_g[1]))
    ex5_lzasub_gg02_2_2 <= (ex5_lzasub_g[3] | (ex5_lzasub_t[3] & ex5_lzasub_g[2]))
    ex5_lzasub_gg02_3_3 <= (ex5_lzasub_g[4] | (ex5_lzasub_t[4] & ex5_lzasub_g[3]))
    ex5_lzasub_gg02_4_4 <= (ex5_lzasub_g[5] | (ex5_lzasub_t[5] & ex5_lzasub_g[4]))
    ex5_lzasub_gg02_5_5 <= (ex5_lzasub_g[6] | (ex5_lzasub_t[6] & ex5_lzasub_g[5]))
    ex5_lzasub_gg02_6_6 <= (ex5_lzasub_g[7] | (ex5_lzasub_t[7] & ex5_lzasub_g[6]))
    ex5_lzasub_gg02_7_7 <= (ex5_lzasub_g[8] | (ex5_lzasub_t[8] & ex5_lzasub_g[7]))
    ex5_lzasub_gg02_8_8 <= (ex5_lzasub_g[9] | (ex5_lzasub_t[9] & ex5_lzasub_g[8]))
    ex5_lzasub_gg02_9_9 <= (ex5_lzasub_g[10] | (ex5_lzasub_t[10] & ex5_lzasub_g[9]))
    ex5_lzasub_gg02 <= cat(
      ex5_lzasub_gg02_9_9, ex5_lzasub_gg02_8_8, ex5_lzasub_gg02_7_7, ex5_lzasub_gg02_6_6,
      ex5_lzasub_gg02_5_5, ex5_lzasub_gg02_4_4, ex5_lzasub_gg02_3_3, ex5_lzasub_gg02_2_2,
      ex5_lzasub_gg02_1_1, ex5_lzasub_gg02_0_0
    )
    ex5_lzasub_gt02_0_0 <= ex5_lzasub_t[1]
    ex5_lzasub_gt02_1_1 <= (ex5_lzasub_g[2] | (ex5_lzasub_t[2] & ex5_lzasub_t[1]))
    ex5_lzasub_gt02_2_2 <= (ex5_lzasub_t[3] & ex5_lzasub_t[2])
    ex5_lzasub_gt02_3_3 <= (ex5_lzasub_t[4] & ex5_lzasub_t[3])
    ex5_lzasub_gt02_4_4 <= (ex5_lzasub_t[5] & ex5_lzasub_t[4])
    ex5_lzasub_gt02_5_5 <= (ex5_lzasub_t[6] & ex5_lzasub_t[5])
    ex5_lzasub_gt02_6_6 <= (ex5_lzasub_t[7] & ex5_lzasub_t[6])
    ex5_lzasub_gt02_7_7 <= (ex5_lzasub_t[8] & ex5_lzasub_t[7])
    ex5_lzasub_gt02_8_8 <= (ex5_lzasub_t[9] & ex5_lzasub_t[8])
    ex5_lzasub_gt02_9_9 <= (ex5_lzasub_t[10] & ex5_lzasub_t[9])
    ex5_lzasub_gt02 <= cat(
      ex5_lzasub_gt02_9_9, ex5_lzasub_gt02_8_8, ex5_lzasub_gt02_7_7, ex5_lzasub_gt02_6_6,
      ex5_lzasub_gt02_5_5, ex5_lzasub_gt02_4_4, ex5_lzasub_gt02_3_3, ex5_lzasub_gt02_2_2,
      ex5_lzasub_gt02_1_1, ex5_lzasub_gt02_0_0
    )
    ex5_lzasub_gg04_0_0 <= ex5_lzasub_gg02_0_0
    ex5_lzasub_gg04_1_1 <= ex5_lzasub_gg02_1_1
    ex5_lzasub_gg04_2_2 <= (ex5_lzasub_gg02_2_2 | (ex5_lzasub_gt02_2_2 & ex5_lzasub_gg02_0_0))
    ex5_lzasub_gg04_3_3 <= (ex5_lzasub_gg02_3_3 | (ex5_lzasub_gt02_3_3 & ex5_lzasub_gg02_1_1))
    ex5_lzasub_gg04_4_4 <= (ex5_lzasub_gg02_4_4 | (ex5_lzasub_gt02_4_4 & ex5_lzasub_gg02_2_2))
    ex5_lzasub_gg04_5_5 <= (ex5_lzasub_gg02_5_5 | (ex5_lzasub_gt02_5_5 & ex5_lzasub_gg02_3_3))
    ex5_lzasub_gg04_6_6 <= (ex5_lzasub_gg02_6_6 | (ex5_lzasub_gt02_6_6 & ex5_lzasub_gg02_4_4))
    ex5_lzasub_gg04_7_7 <= (ex5_lzasub_gg02_7_7 | (ex5_lzasub_gt02_7_7 & ex5_lzasub_gg02_5_5))
    ex5_lzasub_gg04_8_8 <= (ex5_lzasub_gg02_8_8 | (ex5_lzasub_gt02_8_8 & ex5_lzasub_gg02_6_6))
    ex5_lzasub_gg04_9_9 <= (ex5_lzasub_gg02_9_9 | (ex5_lzasub_gt02_9_9 & ex5_lzasub_gg02_7_7))
    ex5_lzasub_gg04 <= cat(
      ex5_lzasub_gg04_9_9, ex5_lzasub_gg04_8_8, ex5_lzasub_gg04_7_7, ex5_lzasub_gg04_6_6,
      ex5_lzasub_gg04_5_5, ex5_lzasub_gg04_4_4, ex5_lzasub_gg04_3_3, ex5_lzasub_gg04_2_2,
      ex5_lzasub_gg04_1_1, ex5_lzasub_gg04_0_0
    )
    ex5_lzasub_gt04_0_0 <= ex5_lzasub_gt02_0_0
    ex5_lzasub_gt04_1_1 <= ex5_lzasub_gt02_1_1
    ex5_lzasub_gt04_2_2 <= (ex5_lzasub_gg02_2_2 | (ex5_lzasub_gt02_2_2 & ex5_lzasub_gt02_0_0))
    ex5_lzasub_gt04_3_3 <= (ex5_lzasub_gg02_3_3 | (ex5_lzasub_gt02_3_3 & ex5_lzasub_gt02_1_1))
    ex5_lzasub_gt04_4_4 <= (ex5_lzasub_gt02_4_4 & ex5_lzasub_gt02_2_2)
    ex5_lzasub_gt04_5_5 <= (ex5_lzasub_gt02_5_5 & ex5_lzasub_gt02_3_3)
    ex5_lzasub_gt04_6_6 <= (ex5_lzasub_gt02_6_6 & ex5_lzasub_gt02_4_4)
    ex5_lzasub_gt04_7_7 <= (ex5_lzasub_gt02_7_7 & ex5_lzasub_gt02_5_5)
    ex5_lzasub_gt04_8_8 <= (ex5_lzasub_gt02_8_8 & ex5_lzasub_gt02_6_6)
    ex5_lzasub_gt04_9_9 <= (ex5_lzasub_gt02_9_9 & ex5_lzasub_gt02_7_7)
    ex5_lzasub_gt04 <= cat(
      ex5_lzasub_gt04_9_9, ex5_lzasub_gt04_8_8, ex5_lzasub_gt04_7_7, ex5_lzasub_gt04_6_6,
      ex5_lzasub_gt04_5_5, ex5_lzasub_gt04_4_4, ex5_lzasub_gt04_3_3, ex5_lzasub_gt04_2_2,
      ex5_lzasub_gt04_1_1, ex5_lzasub_gt04_0_0
    )
    ex5_lzasub_gg08_0_0 <= ex5_lzasub_gg04_0_0
    ex5_lzasub_gg08_1_1 <= ex5_lzasub_gg04_1_1
    ex5_lzasub_gg08_2_2 <= ex5_lzasub_gg04_2_2
    ex5_lzasub_gg08_3_3 <= ex5_lzasub_gg04_3_3
    ex5_lzasub_gg08_4_4 <= (ex5_lzasub_gg04_4_4 | (ex5_lzasub_gt04_4_4 & ex5_lzasub_gg04_0_0))
    ex5_lzasub_gg08_5_5 <= (ex5_lzasub_gg04_5_5 | (ex5_lzasub_gt04_5_5 & ex5_lzasub_gg04_1_1))
    ex5_lzasub_gg08_6_6 <= (ex5_lzasub_gg04_6_6 | (ex5_lzasub_gt04_6_6 & ex5_lzasub_gg04_2_2))
    ex5_lzasub_gg08_7_7 <= (ex5_lzasub_gg04_7_7 | (ex5_lzasub_gt04_7_7 & ex5_lzasub_gg04_3_3))
    ex5_lzasub_gg08_8_8 <= (ex5_lzasub_gg04_8_8 | (ex5_lzasub_gt04_8_8 & ex5_lzasub_gg04_4_4))
    ex5_lzasub_gg08_9_9 <= (ex5_lzasub_gg04_9_9 | (ex5_lzasub_gt04_9_9 & ex5_lzasub_gg04_5_5))
    ex5_lzasub_gg08 <= cat(
      ex5_lzasub_gg08_9_9, ex5_lzasub_gg08_8_8, ex5_lzasub_gg08_7_7, ex5_lzasub_gg08_6_6,
      ex5_lzasub_gg08_5_5, ex5_lzasub_gg08_4_4, ex5_lzasub_gg08_3_3, ex5_lzasub_gg08_2_2,
      ex5_lzasub_gg08_1_1, ex5_lzasub_gg08_0_0
    )
    ex5_lzasub_gt08_0_0 <= ex5_lzasub_gt04_0_0
    ex5_lzasub_gt08_1_1 <= ex5_lzasub_gt04_1_1
    ex5_lzasub_gt08_2_2 <= ex5_lzasub_gt04_2_2
    ex5_lzasub_gt08_3_3 <= ex5_lzasub_gt04_3_3
    ex5_lzasub_gt08_4_4 <= (ex5_lzasub_gg04_4_4 | (ex5_lzasub_gt04_4_4 & ex5_lzasub_gt04_0_0))
    ex5_lzasub_gt08_5_5 <= (ex5_lzasub_gg04_5_5 | (ex5_lzasub_gt04_5_5 & ex5_lzasub_gt04_1_1))
    ex5_lzasub_gt08_6_6 <= (ex5_lzasub_gg04_6_6 | (ex5_lzasub_gt04_6_6 & ex5_lzasub_gt04_2_2))
    ex5_lzasub_gt08_7_7 <= (ex5_lzasub_gg04_7_7 | (ex5_lzasub_gt04_7_7 & ex5_lzasub_gt04_3_3))
    ex5_lzasub_gt08_8_8 <= (ex5_lzasub_gt04_8_8 & ex5_lzasub_gt04_4_4)
    ex5_lzasub_gt08_9_9 <= (ex5_lzasub_gt04_9_9 & ex5_lzasub_gt04_5_5)
    ex5_lzasub_gt08 <= cat(
      ex5_lzasub_gt08_9_9, ex5_lzasub_gt08_8_8, ex5_lzasub_gt08_7_7, ex5_lzasub_gt08_6_6,
      ex5_lzasub_gt08_5_5, ex5_lzasub_gt08_4_4, ex5_lzasub_gt08_3_3, ex5_lzasub_gt08_2_2,
      ex5_lzasub_gt08_1_1, ex5_lzasub_gt08_0_0
    )
    ex5_lzasub_c0_0_0 <= ex5_lzasub_gg08_0_0
    ex5_lzasub_c0_1_1 <= ex5_lzasub_gg08_1_1
    ex5_lzasub_c0_2_2 <= ex5_lzasub_gg08_2_2
    ex5_lzasub_c0_3_3 <= ex5_lzasub_gg08_3_3
    ex5_lzasub_c0_4_4 <= ex5_lzasub_gg08_4_4
    ex5_lzasub_c0_5_5 <= ex5_lzasub_gg08_5_5
    ex5_lzasub_c0_6_6 <= ex5_lzasub_gg08_6_6
    ex5_lzasub_c0_7_7 <= ex5_lzasub_gg08_7_7
    ex5_lzasub_c0_8_8 <= (ex5_lzasub_gg08_8_8 | (ex5_lzasub_gt08_8_8 & ex5_lzasub_gg08_0_0))
    ex5_lzasub_c0_9_9 <= (ex5_lzasub_gg08_9_9 | (ex5_lzasub_gt08_9_9 & ex5_lzasub_gg08_1_1))
    ex5_lzasub_c0 <= cat(
      ex5_lzasub_c0_9_9, ex5_lzasub_c0_8_8, ex5_lzasub_c0_7_7, ex5_lzasub_c0_6_6, ex5_lzasub_c0_5_5,
      ex5_lzasub_c0_4_4, ex5_lzasub_c0_3_3, ex5_lzasub_c0_2_2, ex5_lzasub_c0_1_1, ex5_lzasub_c0_0_0
    )
    ex5_lzasub_c1_0_0 <= ex5_lzasub_gt08_0_0
    ex5_lzasub_c1_1_1 <= ex5_lzasub_gt08_1_1
    ex5_lzasub_c1_2_2 <= ex5_lzasub_gt08_2_2
    ex5_lzasub_c1_3_3 <= ex5_lzasub_gt08_3_3
    ex5_lzasub_c1_4_4 <= ex5_lzasub_gt08_4_4
    ex5_lzasub_c1_5_5 <= ex5_lzasub_gt08_5_5
    ex5_lzasub_c1_6_6 <= ex5_lzasub_gt08_6_6
    ex5_lzasub_c1_7_7 <= ex5_lzasub_gt08_7_7
    ex5_lzasub_c1_8_8 <= (ex5_lzasub_gg08_8_8 | (ex5_lzasub_gt08_8_8 & ex5_lzasub_gt08_0_0))
    ex5_lzasub_c1_9_9 <= (ex5_lzasub_gg08_9_9 | (ex5_lzasub_gt08_9_9 & ex5_lzasub_gt08_1_1))
    ex5_lzasub_c1 <= cat(
      ex5_lzasub_c1_9_9, ex5_lzasub_c1_8_8, ex5_lzasub_c1_7_7, ex5_lzasub_c1_6_6, ex5_lzasub_c1_5_5,
      ex5_lzasub_c1_4_4, ex5_lzasub_c1_3_3, ex5_lzasub_c1_2_2, ex5_lzasub_c1_1_1, ex5_lzasub_c1_0_0
    )
    ex5_ovf_sum_0_0 <= ((~ex5_lza_amt[0]) ^ ex5_i_exp[0])
    ex5_ovf_sum_1_1 <= ((~ex5_lza_amt[1]) ^ (~ex5_i_exp[1]))
    ex5_ovf_sum_2_2 <= ((~ex5_lza_amt[2]) ^ ex5_i_exp[2])
    ex5_ovf_sum_3_3 <= ((~ex5_lza_amt[3]) ^ ex5_i_exp[3])
    ex5_ovf_sum_4_4 <= ((~ex5_lza_amt[4]) ^ ex5_i_exp[4])
    ex5_ovf_sum_5_5 <= ((~ex5_lza_amt[5]) ^ ex5_i_exp[5])
    ex5_ovf_sum_6_6 <= ((~ex5_lza_amt[6]) ^ ex5_i_exp[6])
    ex5_ovf_sum_7_7 <= (((~ex5_lza_amt[7]) ^ ex5_i_exp[7]) ^ ex5_sp)
    ex5_ovf_sum_8_8 <= ((ex5_sh_rgt_en_b ^ ex5_i_exp[8]) ^ ex5_sp)
    ex5_ovf_sum_9_9 <= ((ex5_sh_rgt_en_b ^ ex5_i_exp[9]) ^ ex5_sp)
    ex5_ovf_sum_10_10 <= (ex5_sh_rgt_en_b ^ ex5_i_exp[10])
    ex5_ovf_sum_11_11 <= (ex5_sh_rgt_en_b ^ (~ex5_i_exp[11]))
    ex5_ovf_sum_12_12 <= (ex5_sh_rgt_en_b ^ (~ex5_i_exp[12]))
    ex5_ovf_sum <= cat(
      ex5_ovf_sum_12_12, ex5_ovf_sum_11_11, ex5_ovf_sum_10_10, ex5_ovf_sum_9_9, ex5_ovf_sum_8_8,
      ex5_ovf_sum_7_7, ex5_ovf_sum_6_6, ex5_ovf_sum_5_5, ex5_ovf_sum_4_4, ex5_ovf_sum_3_3,
      ex5_ovf_sum_2_2, ex5_ovf_sum_1_1, ex5_ovf_sum_0_0
    )
    ex5_ovf_car_0_0 <= ((~ex5_lza_amt[0]) & ex5_i_exp[0])
    ex5_ovf_car_1_1 <= ((~ex5_lza_amt[1]) | ex5_i_exp[1])
    ex5_ovf_car_2_2 <= ((~ex5_lza_amt[2]) & ex5_i_exp[2])
    ex5_ovf_car_3_3 <= ((~ex5_lza_amt[3]) & ex5_i_exp[3])
    ex5_ovf_car_4_4 <= ((~ex5_lza_amt[4]) & ex5_i_exp[4])
    ex5_ovf_car_5_5 <= ((~ex5_lza_amt[5]) & ex5_i_exp[5])
    ex5_ovf_car_6_6 <= ((~ex5_lza_amt[6]) & ex5_i_exp[6])
    ex5_ovf_car_7_7 <= ((((~ex5_lza_amt[7]) & ex5_i_exp[7]) | ((~ex5_lza_amt[7]) & ex5_sp)) | (ex5_sp & ex5_i_exp[7]))
    ex5_ovf_car_8_8 <= (((ex5_sp & ex5_i_exp[8]) | (ex5_sh_rgt_en_b & ex5_i_exp[8])) | (ex5_sh_rgt_en_b & ex5_sp))
    ex5_ovf_car_9_9 <= (((ex5_sp & ex5_i_exp[9]) | (ex5_sh_rgt_en_b & ex5_i_exp[9])) | (ex5_sh_rgt_en_b & ex5_sp))
    ex5_ovf_car_10_10 <= (ex5_sh_rgt_en_b & ex5_i_exp[10])
    ex5_ovf_car_11_11 <= (ex5_sh_rgt_en_b | ex5_i_exp[11])
    ex5_ovf_car <= cat(
      ex5_ovf_car_11_11, ex5_ovf_car_10_10, ex5_ovf_car_9_9, ex5_ovf_car_8_8, ex5_ovf_car_7_7,
      ex5_ovf_car_6_6, ex5_ovf_car_5_5, ex5_ovf_car_4_4, ex5_ovf_car_3_3, ex5_ovf_car_2_2,
      ex5_ovf_car_1_1, ex5_ovf_car_0_0
    )
    ex5_unf_sum_0_0 <= ((~ex5_lza_amt[0]) ^ ex5_i_exp[0])
    ex5_unf_sum_1_1 <= ((~ex5_lza_amt[1]) ^ ex5_i_exp[1])
    ex5_unf_sum_2_2 <= ((~ex5_lza_amt[2]) ^ ex5_i_exp[2])
    ex5_unf_sum_3_3 <= ((~ex5_lza_amt[3]) ^ ex5_i_exp[3])
    ex5_unf_sum_4_4 <= ((~ex5_lza_amt[4]) ^ ex5_i_exp[4])
    ex5_unf_sum_5_5 <= ((~ex5_lza_amt[5]) ^ ex5_i_exp[5])
    ex5_unf_sum_6_6 <= ((~ex5_lza_amt[6]) ^ ex5_i_exp[6])
    ex5_unf_sum_7_7 <= (((~ex5_lza_amt[7]) ^ ex5_i_exp[7]) ^ ex5_sp)
    ex5_unf_sum_8_8 <= (ex5_sh_rgt_en_b ^ ex5_i_exp[8])
    ex5_unf_sum_9_9 <= (ex5_sh_rgt_en_b ^ ex5_i_exp[9])
    ex5_unf_sum_10_10 <= ((ex5_sh_rgt_en_b ^ ex5_i_exp[10]) ^ ex5_sp)
    ex5_unf_sum_11_11 <= ((ex5_sh_rgt_en_b ^ ex5_i_exp[11]) ^ ex5_sp)
    ex5_unf_sum_12_12 <= ((ex5_sh_rgt_en_b ^ ex5_i_exp[12]) ^ ex5_sp)
    ex5_unf_sum <= cat(
      ex5_unf_sum_12_12, ex5_unf_sum_11_11, ex5_unf_sum_10_10, ex5_unf_sum_9_9, ex5_unf_sum_8_8,
      ex5_unf_sum_7_7, ex5_unf_sum_6_6, ex5_unf_sum_5_5, ex5_unf_sum_4_4, ex5_unf_sum_3_3,
      ex5_unf_sum_2_2, ex5_unf_sum_1_1, ex5_unf_sum_0_0
    )
    ex5_unf_car_0_0 <= ((~ex5_lza_amt[0]) & ex5_i_exp[0])
    ex5_unf_car_1_1 <= ((~ex5_lza_amt[1]) & ex5_i_exp[1])
    ex5_unf_car_2_2 <= ((~ex5_lza_amt[2]) & ex5_i_exp[2])
    ex5_unf_car_3_3 <= ((~ex5_lza_amt[3]) & ex5_i_exp[3])
    ex5_unf_car_4_4 <= ((~ex5_lza_amt[4]) & ex5_i_exp[4])
    ex5_unf_car_5_5 <= ((~ex5_lza_amt[5]) & ex5_i_exp[5])
    ex5_unf_car_6_6 <= ((~ex5_lza_amt[6]) & ex5_i_exp[6])
    ex5_unf_car_7_7 <= ((((~ex5_lza_amt[7]) & ex5_i_exp[7]) | ((~ex5_lza_amt[7]) & ex5_sp)) | (ex5_sp & ex5_i_exp[7]))
    ex5_unf_car_8_8 <= (ex5_sh_rgt_en_b & ex5_i_exp[8])
    ex5_unf_car_9_9 <= (ex5_sh_rgt_en_b & ex5_i_exp[9])
    ex5_unf_car_10_10 <= (((ex5_sp & ex5_i_exp[10]) | (ex5_sh_rgt_en_b & ex5_i_exp[10])) | (ex5_sh_rgt_en_b & ex5_sp))
    ex5_unf_car_11_11 <= (((ex5_sp & ex5_i_exp[11]) | (ex5_sh_rgt_en_b & ex5_i_exp[11])) | (ex5_sh_rgt_en_b & ex5_sp))
    ex5_unf_car <= cat(
      ex5_unf_car_11_11, ex5_unf_car_10_10, ex5_unf_car_9_9, ex5_unf_car_8_8, ex5_unf_car_7_7,
      ex5_unf_car_6_6, ex5_unf_car_5_5, ex5_unf_car_4_4, ex5_unf_car_3_3, ex5_unf_car_2_2,
      ex5_unf_car_1_1, ex5_unf_car_0_0
    )
    f_eov_ex6_expo_p0_ue1oe1_0_0 <= ex6_ue1oe1_p0_p[0]
    f_eov_ex6_expo_p0_ue1oe1_4_1 <= (ex6_ue1oe1_p0_p[4..1] ^ ex6_ue1oe1_p0_c)
    f_eov_ex6_expo_p0_ue1oe1 <= cat(f_eov_ex6_expo_p0_ue1oe1_4_1, f_eov_ex6_expo_p0_ue1oe1_0_0)
    ex6_ue1oe1_p0_g2_b_0_0 <= (~ex6_ue1oe1_p0_g[0])
    ex6_ue1oe1_p0_g2_b_1_1 <= (~(ex6_ue1oe1_p0_g[1] | (ex6_ue1oe1_p0_t[0] & ex6_ue1oe1_p0_g[0])))
    ex6_ue1oe1_p0_g2_b_2_2 <= (~ex6_ue1oe1_p0_g[2])
    ex6_ue1oe1_p0_g2_b_3_3 <= (~(ex6_ue1oe1_p0_g[3] | (ex6_ue1oe1_p0_t[2] & ex6_ue1oe1_p0_g[2])))
    ex6_ue1oe1_p0_g2_b <= cat(
      ex6_ue1oe1_p0_g2_b_3_3, ex6_ue1oe1_p0_g2_b_2_2, ex6_ue1oe1_p0_g2_b_1_1, ex6_ue1oe1_p0_g2_b_0_0
    )
    ex6_ue1oe1_p0_t2_b_0_0 <= (~ex6_ue1oe1_p0_t[1])
    ex6_ue1oe1_p0_t2_b_1_1 <= (~(ex6_ue1oe1_p0_t[2] & ex6_ue1oe1_p0_t[1]))
    ex6_ue1oe1_p0_t2_b <= cat(ex6_ue1oe1_p0_t2_b_1_1, ex6_ue1oe1_p0_t2_b_0_0)
    ex6_ue1oe1_p0_c_0_0 <= (~ex6_ue1oe1_p0_g2_b_0_0)
    ex6_ue1oe1_p0_c_1_1 <= (~ex6_ue1oe1_p0_g2_b_1_1)
    ex6_ue1oe1_p0_c_2_2 <= (~(ex6_ue1oe1_p0_g2_b_2_2 & (ex6_ue1oe1_p0_t2_b_0_0 | ex6_ue1oe1_p0_g2_b_1_1)))
    ex6_ue1oe1_p0_c_3_3 <= (~(ex6_ue1oe1_p0_g2_b_3_3 & (ex6_ue1oe1_p0_t2_b_1_1 | ex6_ue1oe1_p0_g2_b_1_1)))
    ex6_ue1oe1_p0_c <= cat(ex6_ue1oe1_p0_c_3_3, ex6_ue1oe1_p0_c_2_2, ex6_ue1oe1_p0_c_1_1, ex6_ue1oe1_p0_c_0_0)
    f_eov_ex6_expo_p1_ue1oe1_0_0 <= ex6_ue1oe1_p1_p[0]
    f_eov_ex6_expo_p1_ue1oe1_4_1 <= (ex6_ue1oe1_p1_p[4..1] ^ ex6_ue1oe1_p1_c)
    f_eov_ex6_expo_p1_ue1oe1 <= cat(f_eov_ex6_expo_p1_ue1oe1_4_1, f_eov_ex6_expo_p1_ue1oe1_0_0)
    ex6_ue1oe1_p1_g2_b_0_0 <= (~ex6_ue1oe1_p1_g[0])
    ex6_ue1oe1_p1_g2_b_1_1 <= (~(ex6_ue1oe1_p1_g[1] | (ex6_ue1oe1_p1_t[0] & ex6_ue1oe1_p1_g[0])))
    ex6_ue1oe1_p1_g2_b_2_2 <= (~ex6_ue1oe1_p1_g[2])
    ex6_ue1oe1_p1_g2_b_3_3 <= (~(ex6_ue1oe1_p1_g[3] | (ex6_ue1oe1_p1_t[2] & ex6_ue1oe1_p1_g[2])))
    ex6_ue1oe1_p1_g2_b <= cat(
      ex6_ue1oe1_p1_g2_b_3_3, ex6_ue1oe1_p1_g2_b_2_2, ex6_ue1oe1_p1_g2_b_1_1, ex6_ue1oe1_p1_g2_b_0_0
    )
    ex6_ue1oe1_p1_t2_b_0_0 <= (~ex6_ue1oe1_p1_t[1])
    ex6_ue1oe1_p1_t2_b_1_1 <= (~(ex6_ue1oe1_p1_t[2] & ex6_ue1oe1_p1_t[1]))
    ex6_ue1oe1_p1_t2_b <= cat(ex6_ue1oe1_p1_t2_b_1_1, ex6_ue1oe1_p1_t2_b_0_0)
    ex6_ue1oe1_p1_c_0_0 <= (~ex6_ue1oe1_p1_g2_b_0_0)
    ex6_ue1oe1_p1_c_1_1 <= (~ex6_ue1oe1_p1_g2_b_1_1)
    ex6_ue1oe1_p1_c_2_2 <= (~(ex6_ue1oe1_p1_g2_b_2_2 & (ex6_ue1oe1_p1_t2_b_0_0 | ex6_ue1oe1_p1_g2_b_1_1)))
    ex6_ue1oe1_p1_c_3_3 <= (~(ex6_ue1oe1_p1_g2_b_3_3 & (ex6_ue1oe1_p1_t2_b_1_1 | ex6_ue1oe1_p1_g2_b_1_1)))
    ex6_ue1oe1_p1_c <= cat(ex6_ue1oe1_p1_c_3_3, ex6_ue1oe1_p1_c_2_2, ex6_ue1oe1_p1_c_1_1, ex6_ue1oe1_p1_c_0_0)
    act_spare_unused_0_0 <= act_lat_dout[0]
    act_spare_unused_1_1 <= act_lat_dout[3]
    act_spare_unused_2_2 <= act_lat_dout[4]
    act_spare_unused <= cat(act_spare_unused_2_2, act_spare_unused_1_1, act_spare_unused_0_0)
  end
end
