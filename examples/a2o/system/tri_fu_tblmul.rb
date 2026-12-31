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

# dev/verilog/trilib/tri_fu_tblmul.v:33 (fixed configuration)
class TriFuTblmul < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_fu_tblmul"
  end

  input :vdd
  input :gnd
  input :x, width: 15
  input :y, width: 16
  input :z, width: 21
  output :tbl_sum, width: 37
  output :tbl_car, width: 36

  wire :sub_adj_lsb, width: 7
  wire :sub_adj_lsb_b, width: 7
  wire :sub_adj_msb_b, width: 7
  wire :sub_adj_msb_7x_b
  wire :sub_adj_msb_7x
  wire :sub_adj_msb_7y
  wire :s_x, width: 8
  wire :s_x2, width: 8
  wire :s_neg, width: 8
  wire :pp0_0, width: 19
  wire :pp0_1, width: 21
  wire :pp0_2, width: 21
  wire :pp0_3, width: 21
  wire :pp0_4, width: 21
  wire :pp0_5, width: 21
  wire :pp0_6, width: 21
  wire :pp0_7, width: 20
  wire :pp1_0_sum, width: 27
  wire :pp1_0_car, width: 25
  wire :pp1_1_sum, width: 25
  wire :pp1_1_car, width: 22
  wire :pp1_2_sum, width: 23
  wire :pp1_2_car, width: 22
  wire :pp1_0_car_unused
  wire :pp2_0_sum, width: 33
  wire :pp2_0_car, width: 27
  wire :pp2_1_sum, width: 28
  wire :pp2_1_car, width: 24
  wire :pp2_0_car_unused
  wire :pp3_0_sum, width: 37
  wire :pp3_0_ko, width: 18
  wire :pp3_0_car, width: 36
  wire :pp3_0_car_unused
  wire :z_b, width: 21
  wire :unused
  wire :bd0_i0
  wire :bd0_i1
  wire :bd0_i2
  wire :bd0_s_neg
  wire :bd0_s_x
  wire :bd0_s_x2
  wire :bd1_i0
  wire :bd1_i1
  wire :bd1_i2
  wire :bd1_s_neg
  wire :bd1_s_x
  wire :bd1_s_x2
  wire :bd2_i0
  wire :bd2_i1
  wire :bd2_i2
  wire :bd2_s_neg
  wire :bd2_s_x
  wire :bd2_s_x2
  wire :bd3_i0
  wire :bd3_i1
  wire :bd3_i2
  wire :bd3_s_neg
  wire :bd3_s_x
  wire :bd3_s_x2
  wire :bd4_i0
  wire :bd4_i1
  wire :bd4_i2
  wire :bd4_s_neg
  wire :bd4_s_x
  wire :bd4_s_x2
  wire :bd5_i0
  wire :bd5_i1
  wire :bd5_i2
  wire :bd5_s_neg
  wire :bd5_s_x
  wire :bd5_s_x2
  wire :bd6_i0
  wire :bd6_i1
  wire :bd6_i2
  wire :bd6_s_neg
  wire :bd6_s_x
  wire :bd6_s_x2
  wire :bd7_i0
  wire :bd7_i1
  wire :bd7_i2
  wire :bd7_s_neg
  wire :bd7_s_x
  wire :bd7_s_x2
  wire :bm0_s_neg
  wire :bm0_s_x
  wire :bm0_s_x2
  wire :bm0_q, width: 17
  wire :bm1_s_neg
  wire :bm1_s_x
  wire :bm1_s_x2
  wire :bm1_q, width: 17
  wire :bm2_s_neg
  wire :bm2_s_x
  wire :bm2_s_x2
  wire :bm2_q, width: 17
  wire :bm3_s_neg
  wire :bm3_s_x
  wire :bm3_s_x2
  wire :bm3_q, width: 17
  wire :bm4_s_neg
  wire :bm4_s_x
  wire :bm4_s_x2
  wire :bm4_q, width: 17
  wire :bm5_s_neg
  wire :bm5_s_x
  wire :bm5_s_x2
  wire :bm5_q, width: 17
  wire :bm6_s_neg
  wire :bm6_s_x
  wire :bm6_s_x2
  wire :bm6_q, width: 17
  wire :bm7_s_neg
  wire :bm7_s_x
  wire :bm7_s_x2
  wire :bm7_q, width: 17
  wire :pp1_0_csa_20_a
  wire :pp1_0_csa_20_b
  wire :pp1_0_csa_20_c
  wire :pp1_0_csa_20_car
  wire :pp1_0_csa_20_sum
  wire :pp1_0_csa_19_a
  wire :pp1_0_csa_19_b
  wire :pp1_0_csa_19_c
  wire :pp1_0_csa_19_car
  wire :pp1_0_csa_19_sum
  wire :pp1_0_csa_18_a
  wire :pp1_0_csa_18_b
  wire :pp1_0_csa_18_c
  wire :pp1_0_csa_18_car
  wire :pp1_0_csa_18_sum
  wire :pp1_0_csa_17_a
  wire :pp1_0_csa_17_b
  wire :pp1_0_csa_17_c
  wire :pp1_0_csa_17_car
  wire :pp1_0_csa_17_sum
  wire :pp1_0_csa_16_a
  wire :pp1_0_csa_16_b
  wire :pp1_0_csa_16_c
  wire :pp1_0_csa_16_car
  wire :pp1_0_csa_16_sum
  wire :pp1_0_csa_15_a
  wire :pp1_0_csa_15_b
  wire :pp1_0_csa_15_c
  wire :pp1_0_csa_15_car
  wire :pp1_0_csa_15_sum
  wire :pp1_0_csa_14_a
  wire :pp1_0_csa_14_b
  wire :pp1_0_csa_14_c
  wire :pp1_0_csa_14_car
  wire :pp1_0_csa_14_sum
  wire :pp1_0_csa_13_a
  wire :pp1_0_csa_13_b
  wire :pp1_0_csa_13_c
  wire :pp1_0_csa_13_car
  wire :pp1_0_csa_13_sum
  wire :pp1_0_csa_12_a
  wire :pp1_0_csa_12_b
  wire :pp1_0_csa_12_c
  wire :pp1_0_csa_12_car
  wire :pp1_0_csa_12_sum
  wire :pp1_0_csa_11_a
  wire :pp1_0_csa_11_b
  wire :pp1_0_csa_11_c
  wire :pp1_0_csa_11_car
  wire :pp1_0_csa_11_sum
  wire :pp1_0_csa_10_a
  wire :pp1_0_csa_10_b
  wire :pp1_0_csa_10_c
  wire :pp1_0_csa_10_car
  wire :pp1_0_csa_10_sum
  wire :pp1_0_csa_9_a
  wire :pp1_0_csa_9_b
  wire :pp1_0_csa_9_c
  wire :pp1_0_csa_9_car
  wire :pp1_0_csa_9_sum
  wire :pp1_0_csa_8_a
  wire :pp1_0_csa_8_b
  wire :pp1_0_csa_8_c
  wire :pp1_0_csa_8_car
  wire :pp1_0_csa_8_sum
  wire :pp1_0_csa_7_a
  wire :pp1_0_csa_7_b
  wire :pp1_0_csa_7_c
  wire :pp1_0_csa_7_car
  wire :pp1_0_csa_7_sum
  wire :pp1_0_csa_6_a
  wire :pp1_0_csa_6_b
  wire :pp1_0_csa_6_c
  wire :pp1_0_csa_6_car
  wire :pp1_0_csa_6_sum
  wire :pp1_0_csa_5_a
  wire :pp1_0_csa_5_b
  wire :pp1_0_csa_5_car
  wire :pp1_0_csa_5_sum
  wire :pp1_0_csa_4_a
  wire :pp1_0_csa_4_b
  wire :pp1_0_csa_4_car
  wire :pp1_0_csa_4_sum
  wire :pp1_0_csa_3_a
  wire :pp1_0_csa_3_b
  wire :pp1_0_csa_3_car
  wire :pp1_0_csa_3_sum
  wire :pp1_0_csa_2_a
  wire :pp1_0_csa_2_b
  wire :pp1_0_csa_2_car
  wire :pp1_0_csa_2_sum
  wire :pp1_0_csa_1_a
  wire :pp1_0_csa_1_b
  wire :pp1_0_csa_1_car
  wire :pp1_0_csa_1_sum
  wire :pp1_0_csa_0_a
  wire :pp1_0_csa_0_b
  wire :pp1_0_csa_0_sum
  wire :pp1_1_csa_28_a
  wire :pp1_1_csa_28_b
  wire :pp1_1_csa_28_c
  wire :pp1_1_csa_28_car
  wire :pp1_1_csa_28_sum
  wire :pp1_1_csa_27_a
  wire :pp1_1_csa_27_b
  wire :pp1_1_csa_27_car
  wire :pp1_1_csa_27_sum
  wire :pp1_1_csa_26_a
  wire :pp1_1_csa_26_b
  wire :pp1_1_csa_26_c
  wire :pp1_1_csa_26_car
  wire :pp1_1_csa_26_sum
  wire :pp1_1_csa_25_a
  wire :pp1_1_csa_25_b
  wire :pp1_1_csa_25_c
  wire :pp1_1_csa_25_car
  wire :pp1_1_csa_25_sum
  wire :pp1_1_csa_24_a
  wire :pp1_1_csa_24_b
  wire :pp1_1_csa_24_c
  wire :pp1_1_csa_24_car
  wire :pp1_1_csa_24_sum
  wire :pp1_1_csa_23_a
  wire :pp1_1_csa_23_b
  wire :pp1_1_csa_23_c
  wire :pp1_1_csa_23_car
  wire :pp1_1_csa_23_sum
  wire :pp1_1_csa_22_a
  wire :pp1_1_csa_22_b
  wire :pp1_1_csa_22_c
  wire :pp1_1_csa_22_car
  wire :pp1_1_csa_22_sum
  wire :pp1_1_csa_21_a
  wire :pp1_1_csa_21_b
  wire :pp1_1_csa_21_c
  wire :pp1_1_csa_21_car
  wire :pp1_1_csa_21_sum
  wire :pp1_1_csa_20_a
  wire :pp1_1_csa_20_b
  wire :pp1_1_csa_20_c
  wire :pp1_1_csa_20_car
  wire :pp1_1_csa_20_sum
  wire :pp1_1_csa_19_a
  wire :pp1_1_csa_19_b
  wire :pp1_1_csa_19_c
  wire :pp1_1_csa_19_car
  wire :pp1_1_csa_19_sum
  wire :pp1_1_csa_18_a
  wire :pp1_1_csa_18_b
  wire :pp1_1_csa_18_c
  wire :pp1_1_csa_18_car
  wire :pp1_1_csa_18_sum
  wire :pp1_1_csa_17_a
  wire :pp1_1_csa_17_b
  wire :pp1_1_csa_17_c
  wire :pp1_1_csa_17_car
  wire :pp1_1_csa_17_sum
  wire :pp1_1_csa_16_a
  wire :pp1_1_csa_16_b
  wire :pp1_1_csa_16_c
  wire :pp1_1_csa_16_car
  wire :pp1_1_csa_16_sum
  wire :pp1_1_csa_15_a
  wire :pp1_1_csa_15_b
  wire :pp1_1_csa_15_c
  wire :pp1_1_csa_15_car
  wire :pp1_1_csa_15_sum
  wire :pp1_1_csa_14_a
  wire :pp1_1_csa_14_b
  wire :pp1_1_csa_14_c
  wire :pp1_1_csa_14_car
  wire :pp1_1_csa_14_sum
  wire :pp1_1_csa_13_a
  wire :pp1_1_csa_13_b
  wire :pp1_1_csa_13_c
  wire :pp1_1_csa_13_car
  wire :pp1_1_csa_13_sum
  wire :pp1_1_csa_12_a
  wire :pp1_1_csa_12_b
  wire :pp1_1_csa_12_c
  wire :pp1_1_csa_12_car
  wire :pp1_1_csa_12_sum
  wire :pp1_1_csa_11_a
  wire :pp1_1_csa_11_b
  wire :pp1_1_csa_11_car
  wire :pp1_1_csa_11_sum
  wire :pp1_1_csa_10_a
  wire :pp1_1_csa_10_b
  wire :pp1_1_csa_10_car
  wire :pp1_1_csa_10_sum
  wire :pp1_2_csa_34_a
  wire :pp1_2_csa_34_b
  wire :pp1_2_csa_34_c
  wire :pp1_2_csa_34_car
  wire :pp1_2_csa_34_sum
  wire :pp1_2_csa_33_a
  wire :pp1_2_csa_33_b
  wire :pp1_2_csa_33_car
  wire :pp1_2_csa_33_sum
  wire :pp1_2_csa_32_a
  wire :pp1_2_csa_32_b
  wire :pp1_2_csa_32_c
  wire :pp1_2_csa_32_car
  wire :pp1_2_csa_32_sum
  wire :pp1_2_csa_31_a
  wire :pp1_2_csa_31_b
  wire :pp1_2_csa_31_c
  wire :pp1_2_csa_31_car
  wire :pp1_2_csa_31_sum
  wire :pp1_2_csa_30_a
  wire :pp1_2_csa_30_b
  wire :pp1_2_csa_30_c
  wire :pp1_2_csa_30_car
  wire :pp1_2_csa_30_sum
  wire :pp1_2_csa_29_a
  wire :pp1_2_csa_29_b
  wire :pp1_2_csa_29_c
  wire :pp1_2_csa_29_car
  wire :pp1_2_csa_29_sum
  wire :pp1_2_csa_28_a
  wire :pp1_2_csa_28_b
  wire :pp1_2_csa_28_c
  wire :pp1_2_csa_28_car
  wire :pp1_2_csa_28_sum
  wire :pp1_2_csa_27_a
  wire :pp1_2_csa_27_b
  wire :pp1_2_csa_27_c
  wire :pp1_2_csa_27_car
  wire :pp1_2_csa_27_sum
  wire :pp1_2_csa_26_a
  wire :pp1_2_csa_26_b
  wire :pp1_2_csa_26_c
  wire :pp1_2_csa_26_car
  wire :pp1_2_csa_26_sum
  wire :pp1_2_csa_25_a
  wire :pp1_2_csa_25_b
  wire :pp1_2_csa_25_c
  wire :pp1_2_csa_25_car
  wire :pp1_2_csa_25_sum
  wire :pp1_2_csa_24_a
  wire :pp1_2_csa_24_b
  wire :pp1_2_csa_24_c
  wire :pp1_2_csa_24_car
  wire :pp1_2_csa_24_sum
  wire :pp1_2_csa_23_a
  wire :pp1_2_csa_23_b
  wire :pp1_2_csa_23_c
  wire :pp1_2_csa_23_car
  wire :pp1_2_csa_23_sum
  wire :pp1_2_csa_22_a
  wire :pp1_2_csa_22_b
  wire :pp1_2_csa_22_c
  wire :pp1_2_csa_22_car
  wire :pp1_2_csa_22_sum
  wire :pp1_2_csa_21_a
  wire :pp1_2_csa_21_b
  wire :pp1_2_csa_21_c
  wire :pp1_2_csa_21_car
  wire :pp1_2_csa_21_sum
  wire :pp1_2_csa_20_a
  wire :pp1_2_csa_20_b
  wire :pp1_2_csa_20_c
  wire :pp1_2_csa_20_car
  wire :pp1_2_csa_20_sum
  wire :pp1_2_csa_19_a
  wire :pp1_2_csa_19_b
  wire :pp1_2_csa_19_c
  wire :pp1_2_csa_19_car
  wire :pp1_2_csa_19_sum
  wire :pp1_2_csa_18_a
  wire :pp1_2_csa_18_b
  wire :pp1_2_csa_18_c
  wire :pp1_2_csa_18_car
  wire :pp1_2_csa_18_sum
  wire :pp1_2_csa_17_a
  wire :pp1_2_csa_17_b
  wire :pp1_2_csa_17_c
  wire :pp1_2_csa_17_car
  wire :pp1_2_csa_17_sum
  wire :pp1_2_csa_16_a
  wire :pp1_2_csa_16_b
  wire :pp1_2_csa_16_car
  wire :pp1_2_csa_16_sum
  wire :pp2_0_csa_24_a
  wire :pp2_0_csa_24_b
  wire :pp2_0_csa_24_c
  wire :pp2_0_csa_24_car
  wire :pp2_0_csa_24_sum
  wire :pp2_0_csa_23_a
  wire :pp2_0_csa_23_b
  wire :pp2_0_csa_23_car
  wire :pp2_0_csa_23_sum
  wire :pp2_0_csa_22_a
  wire :pp2_0_csa_22_b
  wire :pp2_0_csa_22_c
  wire :pp2_0_csa_22_car
  wire :pp2_0_csa_22_sum
  wire :pp2_0_csa_21_a
  wire :pp2_0_csa_21_b
  wire :pp2_0_csa_21_c
  wire :pp2_0_csa_21_car
  wire :pp2_0_csa_21_sum
  wire :pp2_0_csa_20_a
  wire :pp2_0_csa_20_b
  wire :pp2_0_csa_20_c
  wire :pp2_0_csa_20_car
  wire :pp2_0_csa_20_sum
  wire :pp2_0_csa_19_a
  wire :pp2_0_csa_19_b
  wire :pp2_0_csa_19_c
  wire :pp2_0_csa_19_car
  wire :pp2_0_csa_19_sum
  wire :pp2_0_csa_18_a
  wire :pp2_0_csa_18_b
  wire :pp2_0_csa_18_c
  wire :pp2_0_csa_18_car
  wire :pp2_0_csa_18_sum
  wire :pp2_0_csa_17_a
  wire :pp2_0_csa_17_b
  wire :pp2_0_csa_17_c
  wire :pp2_0_csa_17_car
  wire :pp2_0_csa_17_sum
  wire :pp2_0_csa_16_a
  wire :pp2_0_csa_16_b
  wire :pp2_0_csa_16_c
  wire :pp2_0_csa_16_car
  wire :pp2_0_csa_16_sum
  wire :pp2_0_csa_15_a
  wire :pp2_0_csa_15_b
  wire :pp2_0_csa_15_c
  wire :pp2_0_csa_15_car
  wire :pp2_0_csa_15_sum
  wire :pp2_0_csa_14_a
  wire :pp2_0_csa_14_b
  wire :pp2_0_csa_14_c
  wire :pp2_0_csa_14_car
  wire :pp2_0_csa_14_sum
  wire :pp2_0_csa_13_a
  wire :pp2_0_csa_13_b
  wire :pp2_0_csa_13_c
  wire :pp2_0_csa_13_car
  wire :pp2_0_csa_13_sum
  wire :pp2_0_csa_12_a
  wire :pp2_0_csa_12_b
  wire :pp2_0_csa_12_c
  wire :pp2_0_csa_12_car
  wire :pp2_0_csa_12_sum
  wire :pp2_0_csa_11_a
  wire :pp2_0_csa_11_b
  wire :pp2_0_csa_11_c
  wire :pp2_0_csa_11_car
  wire :pp2_0_csa_11_sum
  wire :pp2_0_csa_10_a
  wire :pp2_0_csa_10_b
  wire :pp2_0_csa_10_c
  wire :pp2_0_csa_10_car
  wire :pp2_0_csa_10_sum
  wire :pp2_0_csa_9_a
  wire :pp2_0_csa_9_b
  wire :pp2_0_csa_9_c
  wire :pp2_0_csa_9_car
  wire :pp2_0_csa_9_sum
  wire :pp2_0_csa_8_a
  wire :pp2_0_csa_8_b
  wire :pp2_0_csa_8_c
  wire :pp2_0_csa_8_car
  wire :pp2_0_csa_8_sum
  wire :pp2_0_csa_7_a
  wire :pp2_0_csa_7_b
  wire :pp2_0_csa_7_car
  wire :pp2_0_csa_7_sum
  wire :pp2_0_csa_6_a
  wire :pp2_0_csa_6_b
  wire :pp2_0_csa_6_car
  wire :pp2_0_csa_6_sum
  wire :pp2_0_csa_5_a
  wire :pp2_0_csa_5_b
  wire :pp2_0_csa_5_car
  wire :pp2_0_csa_5_sum
  wire :pp2_0_csa_4_a
  wire :pp2_0_csa_4_b
  wire :pp2_0_csa_4_car
  wire :pp2_0_csa_4_sum
  wire :pp2_0_csa_3_a
  wire :pp2_0_csa_3_b
  wire :pp2_0_csa_3_car
  wire :pp2_0_csa_3_sum
  wire :pp2_0_csa_2_a
  wire :pp2_0_csa_2_b
  wire :pp2_0_csa_2_car
  wire :pp2_0_csa_2_sum
  wire :pp2_0_csa_1_a
  wire :pp2_0_csa_1_b
  wire :pp2_0_csa_1_car
  wire :pp2_0_csa_1_sum
  wire :pp2_0_csa_0_a
  wire :pp2_0_csa_0_b
  wire :pp2_0_csa_0_sum
  wire :pp2_1_csa_30_a
  wire :pp2_1_csa_30_b
  wire :pp2_1_csa_30_c
  wire :pp2_1_csa_30_car
  wire :pp2_1_csa_30_sum
  wire :pp2_1_csa_29_a
  wire :pp2_1_csa_29_b
  wire :pp2_1_csa_29_car
  wire :pp2_1_csa_29_sum
  wire :pp2_1_csa_28_a
  wire :pp2_1_csa_28_b
  wire :pp2_1_csa_28_car
  wire :pp2_1_csa_28_sum
  wire :pp2_1_csa_27_a
  wire :pp2_1_csa_27_b
  wire :pp2_1_csa_27_c
  wire :pp2_1_csa_27_car
  wire :pp2_1_csa_27_sum
  wire :pp2_1_csa_26_a
  wire :pp2_1_csa_26_b
  wire :pp2_1_csa_26_c
  wire :pp2_1_csa_26_car
  wire :pp2_1_csa_26_sum
  wire :pp2_1_csa_25_a
  wire :pp2_1_csa_25_b
  wire :pp2_1_csa_25_c
  wire :pp2_1_csa_25_car
  wire :pp2_1_csa_25_sum
  wire :pp2_1_csa_24_a
  wire :pp2_1_csa_24_b
  wire :pp2_1_csa_24_c
  wire :pp2_1_csa_24_car
  wire :pp2_1_csa_24_sum
  wire :pp2_1_csa_23_a
  wire :pp2_1_csa_23_b
  wire :pp2_1_csa_23_c
  wire :pp2_1_csa_23_car
  wire :pp2_1_csa_23_sum
  wire :pp2_1_csa_22_a
  wire :pp2_1_csa_22_b
  wire :pp2_1_csa_22_c
  wire :pp2_1_csa_22_car
  wire :pp2_1_csa_22_sum
  wire :pp2_1_csa_21_a
  wire :pp2_1_csa_21_b
  wire :pp2_1_csa_21_c
  wire :pp2_1_csa_21_car
  wire :pp2_1_csa_21_sum
  wire :pp2_1_csa_20_a
  wire :pp2_1_csa_20_b
  wire :pp2_1_csa_20_c
  wire :pp2_1_csa_20_car
  wire :pp2_1_csa_20_sum
  wire :pp2_1_csa_19_a
  wire :pp2_1_csa_19_b
  wire :pp2_1_csa_19_c
  wire :pp2_1_csa_19_car
  wire :pp2_1_csa_19_sum
  wire :pp2_1_csa_18_a
  wire :pp2_1_csa_18_b
  wire :pp2_1_csa_18_c
  wire :pp2_1_csa_18_car
  wire :pp2_1_csa_18_sum
  wire :pp2_1_csa_17_a
  wire :pp2_1_csa_17_b
  wire :pp2_1_csa_17_c
  wire :pp2_1_csa_17_car
  wire :pp2_1_csa_17_sum
  wire :pp2_1_csa_16_a
  wire :pp2_1_csa_16_b
  wire :pp2_1_csa_16_c
  wire :pp2_1_csa_16_car
  wire :pp2_1_csa_16_sum
  wire :pp2_1_csa_15_a
  wire :pp2_1_csa_15_b
  wire :pp2_1_csa_15_c
  wire :pp2_1_csa_15_car
  wire :pp2_1_csa_15_sum
  wire :pp2_1_csa_14_a
  wire :pp2_1_csa_14_b
  wire :pp2_1_csa_14_car
  wire :pp2_1_csa_14_sum
  wire :pp3_0_csa_36_a
  wire :pp3_0_csa_36_b
  wire :pp3_0_csa_36_car
  wire :pp3_0_csa_36_sum
  wire :pp3_0_csa_32_a
  wire :pp3_0_csa_32_b
  wire :pp3_0_csa_32_c
  wire :pp3_0_csa_32_car
  wire :pp3_0_csa_32_sum
  wire :pp3_0_csa_31_a
  wire :pp3_0_csa_31_b
  wire :pp3_0_csa_31_car
  wire :pp3_0_csa_31_sum
  wire :pp3_0_csa_30_a
  wire :pp3_0_csa_30_b
  wire :pp3_0_csa_30_car
  wire :pp3_0_csa_30_sum
  wire :pp3_0_csa_29_a
  wire :pp3_0_csa_29_b
  wire :pp3_0_csa_29_c
  wire :pp3_0_csa_29_car
  wire :pp3_0_csa_29_sum
  wire :pp3_0_csa_28_a
  wire :pp3_0_csa_28_b
  wire :pp3_0_csa_28_c
  wire :pp3_0_csa_28_car
  wire :pp3_0_csa_28_sum
  wire :pp3_0_csa_27_a
  wire :pp3_0_csa_27_b
  wire :pp3_0_csa_27_c
  wire :pp3_0_csa_27_car
  wire :pp3_0_csa_27_sum
  wire :pp3_0_csa_26_a
  wire :pp3_0_csa_26_b
  wire :pp3_0_csa_26_c
  wire :pp3_0_csa_26_d
  wire :pp3_0_csa_26_ki
  wire :pp3_0_csa_26_ko
  wire :pp3_0_csa_26_car
  wire :pp3_0_csa_26_sum
  wire :pp3_0_csa_25_a
  wire :pp3_0_csa_25_b
  wire :pp3_0_csa_25_c
  wire :pp3_0_csa_25_d
  wire :pp3_0_csa_25_ki
  wire :pp3_0_csa_25_ko
  wire :pp3_0_csa_25_car
  wire :pp3_0_csa_25_sum
  wire :pp3_0_csa_24_a
  wire :pp3_0_csa_24_b
  wire :pp3_0_csa_24_c
  wire :pp3_0_csa_24_d
  wire :pp3_0_csa_24_ki
  wire :pp3_0_csa_24_ko
  wire :pp3_0_csa_24_car
  wire :pp3_0_csa_24_sum
  wire :pp3_0_csa_23_a
  wire :pp3_0_csa_23_b
  wire :pp3_0_csa_23_c
  wire :pp3_0_csa_23_d
  wire :pp3_0_csa_23_ki
  wire :pp3_0_csa_23_ko
  wire :pp3_0_csa_23_car
  wire :pp3_0_csa_23_sum
  wire :pp3_0_csa_22_a
  wire :pp3_0_csa_22_b
  wire :pp3_0_csa_22_c
  wire :pp3_0_csa_22_d
  wire :pp3_0_csa_22_ki
  wire :pp3_0_csa_22_ko
  wire :pp3_0_csa_22_car
  wire :pp3_0_csa_22_sum
  wire :pp3_0_csa_21_a
  wire :pp3_0_csa_21_b
  wire :pp3_0_csa_21_c
  wire :pp3_0_csa_21_d
  wire :pp3_0_csa_21_ki
  wire :pp3_0_csa_21_ko
  wire :pp3_0_csa_21_car
  wire :pp3_0_csa_21_sum
  wire :pp3_0_csa_20_a
  wire :pp3_0_csa_20_b
  wire :pp3_0_csa_20_c
  wire :pp3_0_csa_20_d
  wire :pp3_0_csa_20_ki
  wire :pp3_0_csa_20_ko
  wire :pp3_0_csa_20_car
  wire :pp3_0_csa_20_sum
  wire :pp3_0_csa_19_a
  wire :pp3_0_csa_19_b
  wire :pp3_0_csa_19_c
  wire :pp3_0_csa_19_d
  wire :pp3_0_csa_19_ki
  wire :pp3_0_csa_19_ko
  wire :pp3_0_csa_19_car
  wire :pp3_0_csa_19_sum
  wire :pp3_0_csa_18_a
  wire :pp3_0_csa_18_b
  wire :pp3_0_csa_18_c
  wire :pp3_0_csa_18_d
  wire :pp3_0_csa_18_ki
  wire :pp3_0_csa_18_ko
  wire :pp3_0_csa_18_car
  wire :pp3_0_csa_18_sum
  wire :pp3_0_csa_17_a
  wire :pp3_0_csa_17_b
  wire :pp3_0_csa_17_c
  wire :pp3_0_csa_17_d
  wire :pp3_0_csa_17_ki
  wire :pp3_0_csa_17_ko
  wire :pp3_0_csa_17_car
  wire :pp3_0_csa_17_sum
  wire :pp3_0_csa_16_a
  wire :pp3_0_csa_16_b
  wire :pp3_0_csa_16_c
  wire :pp3_0_csa_16_d
  wire :pp3_0_csa_16_ki
  wire :pp3_0_csa_16_ko
  wire :pp3_0_csa_16_car
  wire :pp3_0_csa_16_sum
  wire :pp3_0_csa_15_a
  wire :pp3_0_csa_15_b
  wire :pp3_0_csa_15_c
  wire :pp3_0_csa_15_d
  wire :pp3_0_csa_15_ki
  wire :pp3_0_csa_15_ko
  wire :pp3_0_csa_15_car
  wire :pp3_0_csa_15_sum
  wire :pp3_0_csa_14_a
  wire :pp3_0_csa_14_b
  wire :pp3_0_csa_14_c
  wire :pp3_0_csa_14_d
  wire :pp3_0_csa_14_ki
  wire :pp3_0_csa_14_ko
  wire :pp3_0_csa_14_car
  wire :pp3_0_csa_14_sum
  wire :pp3_0_csa_13_a
  wire :pp3_0_csa_13_b
  wire :pp3_0_csa_13_c
  wire :pp3_0_csa_13_d
  wire :pp3_0_csa_13_ki
  wire :pp3_0_csa_13_ko
  wire :pp3_0_csa_13_car
  wire :pp3_0_csa_13_sum
  wire :pp3_0_csa_12_a
  wire :pp3_0_csa_12_b
  wire :pp3_0_csa_12_c
  wire :pp3_0_csa_12_d
  wire :pp3_0_csa_12_ki
  wire :pp3_0_csa_12_ko
  wire :pp3_0_csa_12_car
  wire :pp3_0_csa_12_sum
  wire :pp3_0_csa_11_a
  wire :pp3_0_csa_11_b
  wire :pp3_0_csa_11_c
  wire :pp3_0_csa_11_d
  wire :pp3_0_csa_11_ki
  wire :pp3_0_csa_11_ko
  wire :pp3_0_csa_11_car
  wire :pp3_0_csa_11_sum
  wire :pp3_0_csa_10_a
  wire :pp3_0_csa_10_b
  wire :pp3_0_csa_10_c
  wire :pp3_0_csa_10_d
  wire :pp3_0_csa_10_ki
  wire :pp3_0_csa_10_ko
  wire :pp3_0_csa_10_car
  wire :pp3_0_csa_10_sum
  wire :pp3_0_csa_9_a
  wire :pp3_0_csa_9_b
  wire :pp3_0_csa_9_c
  wire :pp3_0_csa_9_d
  wire :pp3_0_csa_9_ki
  wire :pp3_0_csa_9_ko
  wire :pp3_0_csa_9_car
  wire :pp3_0_csa_9_sum
  wire :pp3_0_csa_8_a
  wire :pp3_0_csa_8_b
  wire :pp3_0_csa_8_c
  wire :pp3_0_csa_8_car
  wire :pp3_0_csa_8_sum
  wire :pp3_0_csa_7_a
  wire :pp3_0_csa_7_b
  wire :pp3_0_csa_7_car
  wire :pp3_0_csa_7_sum
  wire :pp3_0_csa_6_a
  wire :pp3_0_csa_6_b
  wire :pp3_0_csa_6_car
  wire :pp3_0_csa_6_sum
  wire :pp3_0_csa_5_a
  wire :pp3_0_csa_5_b
  wire :pp3_0_csa_5_car
  wire :pp3_0_csa_5_sum
  wire :pp3_0_csa_4_a
  wire :pp3_0_csa_4_b
  wire :pp3_0_csa_4_car
  wire :pp3_0_csa_4_sum
  wire :pp3_0_csa_3_a
  wire :pp3_0_csa_3_b
  wire :pp3_0_csa_3_car
  wire :pp3_0_csa_3_sum
  wire :pp3_0_csa_2_a
  wire :pp3_0_csa_2_b
  wire :pp3_0_csa_2_car
  wire :pp3_0_csa_2_sum
  wire :pp3_0_csa_1_a
  wire :pp3_0_csa_1_b
  wire :pp3_0_csa_1_car
  wire :pp3_0_csa_1_sum
  wire :pp3_0_csa_0_a
  wire :pp3_0_csa_0_b
  wire :pp3_0_csa_0_sum
  wire :sub_adj_lsb_b_0_0
  wire :sub_adj_lsb_b_1_1
  wire :sub_adj_lsb_b_2_2
  wire :sub_adj_lsb_b_3_3
  wire :sub_adj_lsb_b_4_4
  wire :sub_adj_lsb_b_5_5
  wire :sub_adj_lsb_b_6_6
  wire :sub_adj_lsb_0_0
  wire :sub_adj_lsb_1_1
  wire :sub_adj_lsb_2_2
  wire :sub_adj_lsb_3_3
  wire :sub_adj_lsb_4_4
  wire :sub_adj_lsb_5_5
  wire :sub_adj_lsb_6_6
  wire :sub_adj_msb_b_0_0
  wire :sub_adj_msb_b_1_1
  wire :sub_adj_msb_b_2_2
  wire :sub_adj_msb_b_3_3
  wire :sub_adj_msb_b_4_4
  wire :sub_adj_msb_b_5_5
  wire :sub_adj_msb_b_6_6
  wire :pp0_0_0_0
  wire :pp0_1_0_0
  wire :pp0_1_19_19
  wire :pp0_2_0_0
  wire :pp0_2_19_19
  wire :pp0_3_0_0
  wire :pp0_3_19_19
  wire :pp0_4_0_0
  wire :pp0_4_19_19
  wire :pp0_5_0_0
  wire :pp0_5_19_19
  wire :pp0_6_0_0
  wire :pp0_6_19_19
  wire :pp0_7_19_19
  wire :pp1_0_sum_0_0
  wire :pp1_0_sum_2_2
  wire :pp1_0_sum_3_3
  wire :pp1_0_sum_4_4
  wire :pp1_0_sum_5_5
  wire :pp1_0_car_0_0
  wire :pp1_0_car_2_2
  wire :pp1_0_car_3_3
  wire :pp1_1_sum_0_0
  wire :pp1_1_sum_2_2
  wire :pp1_1_sum_3_3
  wire :pp1_1_sum_23_23
  wire :pp1_1_sum_24_24
  wire :pp1_1_car_0_0
  wire :pp1_2_sum_0_0
  wire :pp1_2_sum_1_1
  wire :pp1_2_sum_21_21
  wire :pp1_2_sum_22_22
  wire :pp1_2_car_0_0
  wire :pp2_0_sum_0_0
  wire :pp2_0_sum_2_2
  wire :pp2_0_sum_3_3
  wire :pp2_0_sum_4_4
  wire :pp2_0_sum_5_5
  wire :pp2_0_sum_6_6
  wire :pp2_0_sum_7_7
  wire :pp2_0_car_0_0
  wire :pp2_1_sum_0_0
  wire :pp2_1_sum_1_1
  wire :pp2_1_sum_2_2
  wire :pp2_1_sum_3_3
  wire :pp2_1_sum_4_4
  wire :pp2_1_sum_5_5
  wire :pp2_1_sum_23_23
  wire :pp2_1_sum_24_24
  wire :pp2_1_sum_25_25
  wire :pp2_1_sum_26_26
  wire :pp2_1_sum_27_27
  wire :pp2_1_car_0_0
  wire :pp2_1_car_3_3
  wire :pp2_1_car_4_4
  wire :pp2_1_car_5_5
  wire :pp3_0_sum_1_1
  wire :pp3_0_sum_2_2
  wire :pp3_0_sum_3_3
  wire :pp3_0_car_2_2

  instance :bd0, TriFuTblmulBthdcd
  port :bd0_i0 => [:bd0, :i0]
  port :bd0_i1 => [:bd0, :i1]
  port :bd0_i2 => [:bd0, :i2]
  port [:bd0, :s_neg] => :bd0_s_neg
  port [:bd0, :s_x] => :bd0_s_x
  port [:bd0, :s_x2] => :bd0_s_x2

  instance :bd1, TriFuTblmulBthdcd
  port :bd1_i0 => [:bd1, :i0]
  port :bd1_i1 => [:bd1, :i1]
  port :bd1_i2 => [:bd1, :i2]
  port [:bd1, :s_neg] => :bd1_s_neg
  port [:bd1, :s_x] => :bd1_s_x
  port [:bd1, :s_x2] => :bd1_s_x2

  instance :bd2, TriFuTblmulBthdcd
  port :bd2_i0 => [:bd2, :i0]
  port :bd2_i1 => [:bd2, :i1]
  port :bd2_i2 => [:bd2, :i2]
  port [:bd2, :s_neg] => :bd2_s_neg
  port [:bd2, :s_x] => :bd2_s_x
  port [:bd2, :s_x2] => :bd2_s_x2

  instance :bd3, TriFuTblmulBthdcd
  port :bd3_i0 => [:bd3, :i0]
  port :bd3_i1 => [:bd3, :i1]
  port :bd3_i2 => [:bd3, :i2]
  port [:bd3, :s_neg] => :bd3_s_neg
  port [:bd3, :s_x] => :bd3_s_x
  port [:bd3, :s_x2] => :bd3_s_x2

  instance :bd4, TriFuTblmulBthdcd
  port :bd4_i0 => [:bd4, :i0]
  port :bd4_i1 => [:bd4, :i1]
  port :bd4_i2 => [:bd4, :i2]
  port [:bd4, :s_neg] => :bd4_s_neg
  port [:bd4, :s_x] => :bd4_s_x
  port [:bd4, :s_x2] => :bd4_s_x2

  instance :bd5, TriFuTblmulBthdcd
  port :bd5_i0 => [:bd5, :i0]
  port :bd5_i1 => [:bd5, :i1]
  port :bd5_i2 => [:bd5, :i2]
  port [:bd5, :s_neg] => :bd5_s_neg
  port [:bd5, :s_x] => :bd5_s_x
  port [:bd5, :s_x2] => :bd5_s_x2

  instance :bd6, TriFuTblmulBthdcd
  port :bd6_i0 => [:bd6, :i0]
  port :bd6_i1 => [:bd6, :i1]
  port :bd6_i2 => [:bd6, :i2]
  port [:bd6, :s_neg] => :bd6_s_neg
  port [:bd6, :s_x] => :bd6_s_x
  port [:bd6, :s_x2] => :bd6_s_x2

  instance :bd7, TriFuTblmulBthdcd
  port :bd7_i0 => [:bd7, :i0]
  port :bd7_i1 => [:bd7, :i1]
  port :bd7_i2 => [:bd7, :i2]
  port [:bd7, :s_neg] => :bd7_s_neg
  port [:bd7, :s_x] => :bd7_s_x
  port [:bd7, :s_x2] => :bd7_s_x2

  instance :bm0, TriFuTblmulBthrow
  port :y => [:bm0, :x]
  port :bm0_s_neg => [:bm0, :s_neg]
  port :bm0_s_x => [:bm0, :s_x]
  port :bm0_s_x2 => [:bm0, :s_x2]
  port [:bm0, :q] => :bm0_q

  instance :bm1, TriFuTblmulBthrow
  port :y => [:bm1, :x]
  port :bm1_s_neg => [:bm1, :s_neg]
  port :bm1_s_x => [:bm1, :s_x]
  port :bm1_s_x2 => [:bm1, :s_x2]
  port [:bm1, :q] => :bm1_q

  instance :bm2, TriFuTblmulBthrow
  port :y => [:bm2, :x]
  port :bm2_s_neg => [:bm2, :s_neg]
  port :bm2_s_x => [:bm2, :s_x]
  port :bm2_s_x2 => [:bm2, :s_x2]
  port [:bm2, :q] => :bm2_q

  instance :bm3, TriFuTblmulBthrow
  port :y => [:bm3, :x]
  port :bm3_s_neg => [:bm3, :s_neg]
  port :bm3_s_x => [:bm3, :s_x]
  port :bm3_s_x2 => [:bm3, :s_x2]
  port [:bm3, :q] => :bm3_q

  instance :bm4, TriFuTblmulBthrow
  port :y => [:bm4, :x]
  port :bm4_s_neg => [:bm4, :s_neg]
  port :bm4_s_x => [:bm4, :s_x]
  port :bm4_s_x2 => [:bm4, :s_x2]
  port [:bm4, :q] => :bm4_q

  instance :bm5, TriFuTblmulBthrow
  port :y => [:bm5, :x]
  port :bm5_s_neg => [:bm5, :s_neg]
  port :bm5_s_x => [:bm5, :s_x]
  port :bm5_s_x2 => [:bm5, :s_x2]
  port [:bm5, :q] => :bm5_q

  instance :bm6, TriFuTblmulBthrow
  port :y => [:bm6, :x]
  port :bm6_s_neg => [:bm6, :s_neg]
  port :bm6_s_x => [:bm6, :s_x]
  port :bm6_s_x2 => [:bm6, :s_x2]
  port [:bm6, :q] => :bm6_q

  instance :bm7, TriFuTblmulBthrow
  port :y => [:bm7, :x]
  port :bm7_s_neg => [:bm7, :s_neg]
  port :bm7_s_x => [:bm7, :s_x]
  port :bm7_s_x2 => [:bm7, :s_x2]
  port [:bm7, :q] => :bm7_q

  instance :pp1_0_csa_20, TriCsa32
  port :pp1_0_csa_20_a => [:pp1_0_csa_20, :a]
  port :pp1_0_csa_20_b => [:pp1_0_csa_20, :b]
  port :pp1_0_csa_20_c => [:pp1_0_csa_20, :c]
  port [:pp1_0_csa_20, :car] => :pp1_0_csa_20_car
  port [:pp1_0_csa_20, :sum] => :pp1_0_csa_20_sum
  port :vdd => [:pp1_0_csa_20, :vd]
  port :gnd => [:pp1_0_csa_20, :gd]

  instance :pp1_0_csa_19, TriCsa32
  port :pp1_0_csa_19_a => [:pp1_0_csa_19, :a]
  port :pp1_0_csa_19_b => [:pp1_0_csa_19, :b]
  port :pp1_0_csa_19_c => [:pp1_0_csa_19, :c]
  port [:pp1_0_csa_19, :car] => :pp1_0_csa_19_car
  port [:pp1_0_csa_19, :sum] => :pp1_0_csa_19_sum
  port :vdd => [:pp1_0_csa_19, :vd]
  port :gnd => [:pp1_0_csa_19, :gd]

  instance :pp1_0_csa_18, TriCsa32
  port :pp1_0_csa_18_a => [:pp1_0_csa_18, :a]
  port :pp1_0_csa_18_b => [:pp1_0_csa_18, :b]
  port :pp1_0_csa_18_c => [:pp1_0_csa_18, :c]
  port [:pp1_0_csa_18, :car] => :pp1_0_csa_18_car
  port [:pp1_0_csa_18, :sum] => :pp1_0_csa_18_sum
  port :vdd => [:pp1_0_csa_18, :vd]
  port :gnd => [:pp1_0_csa_18, :gd]

  instance :pp1_0_csa_17, TriCsa32
  port :pp1_0_csa_17_a => [:pp1_0_csa_17, :a]
  port :pp1_0_csa_17_b => [:pp1_0_csa_17, :b]
  port :pp1_0_csa_17_c => [:pp1_0_csa_17, :c]
  port [:pp1_0_csa_17, :car] => :pp1_0_csa_17_car
  port [:pp1_0_csa_17, :sum] => :pp1_0_csa_17_sum
  port :vdd => [:pp1_0_csa_17, :vd]
  port :gnd => [:pp1_0_csa_17, :gd]

  instance :pp1_0_csa_16, TriCsa32
  port :pp1_0_csa_16_a => [:pp1_0_csa_16, :a]
  port :pp1_0_csa_16_b => [:pp1_0_csa_16, :b]
  port :pp1_0_csa_16_c => [:pp1_0_csa_16, :c]
  port [:pp1_0_csa_16, :car] => :pp1_0_csa_16_car
  port [:pp1_0_csa_16, :sum] => :pp1_0_csa_16_sum
  port :vdd => [:pp1_0_csa_16, :vd]
  port :gnd => [:pp1_0_csa_16, :gd]

  instance :pp1_0_csa_15, TriCsa32
  port :pp1_0_csa_15_a => [:pp1_0_csa_15, :a]
  port :pp1_0_csa_15_b => [:pp1_0_csa_15, :b]
  port :pp1_0_csa_15_c => [:pp1_0_csa_15, :c]
  port [:pp1_0_csa_15, :car] => :pp1_0_csa_15_car
  port [:pp1_0_csa_15, :sum] => :pp1_0_csa_15_sum
  port :vdd => [:pp1_0_csa_15, :vd]
  port :gnd => [:pp1_0_csa_15, :gd]

  instance :pp1_0_csa_14, TriCsa32
  port :pp1_0_csa_14_a => [:pp1_0_csa_14, :a]
  port :pp1_0_csa_14_b => [:pp1_0_csa_14, :b]
  port :pp1_0_csa_14_c => [:pp1_0_csa_14, :c]
  port [:pp1_0_csa_14, :car] => :pp1_0_csa_14_car
  port [:pp1_0_csa_14, :sum] => :pp1_0_csa_14_sum
  port :vdd => [:pp1_0_csa_14, :vd]
  port :gnd => [:pp1_0_csa_14, :gd]

  instance :pp1_0_csa_13, TriCsa32
  port :pp1_0_csa_13_a => [:pp1_0_csa_13, :a]
  port :pp1_0_csa_13_b => [:pp1_0_csa_13, :b]
  port :pp1_0_csa_13_c => [:pp1_0_csa_13, :c]
  port [:pp1_0_csa_13, :car] => :pp1_0_csa_13_car
  port [:pp1_0_csa_13, :sum] => :pp1_0_csa_13_sum
  port :vdd => [:pp1_0_csa_13, :vd]
  port :gnd => [:pp1_0_csa_13, :gd]

  instance :pp1_0_csa_12, TriCsa32
  port :pp1_0_csa_12_a => [:pp1_0_csa_12, :a]
  port :pp1_0_csa_12_b => [:pp1_0_csa_12, :b]
  port :pp1_0_csa_12_c => [:pp1_0_csa_12, :c]
  port [:pp1_0_csa_12, :car] => :pp1_0_csa_12_car
  port [:pp1_0_csa_12, :sum] => :pp1_0_csa_12_sum
  port :vdd => [:pp1_0_csa_12, :vd]
  port :gnd => [:pp1_0_csa_12, :gd]

  instance :pp1_0_csa_11, TriCsa32
  port :pp1_0_csa_11_a => [:pp1_0_csa_11, :a]
  port :pp1_0_csa_11_b => [:pp1_0_csa_11, :b]
  port :pp1_0_csa_11_c => [:pp1_0_csa_11, :c]
  port [:pp1_0_csa_11, :car] => :pp1_0_csa_11_car
  port [:pp1_0_csa_11, :sum] => :pp1_0_csa_11_sum
  port :vdd => [:pp1_0_csa_11, :vd]
  port :gnd => [:pp1_0_csa_11, :gd]

  instance :pp1_0_csa_10, TriCsa32
  port :pp1_0_csa_10_a => [:pp1_0_csa_10, :a]
  port :pp1_0_csa_10_b => [:pp1_0_csa_10, :b]
  port :pp1_0_csa_10_c => [:pp1_0_csa_10, :c]
  port [:pp1_0_csa_10, :car] => :pp1_0_csa_10_car
  port [:pp1_0_csa_10, :sum] => :pp1_0_csa_10_sum
  port :vdd => [:pp1_0_csa_10, :vd]
  port :gnd => [:pp1_0_csa_10, :gd]

  instance :pp1_0_csa_9, TriCsa32
  port :pp1_0_csa_9_a => [:pp1_0_csa_9, :a]
  port :pp1_0_csa_9_b => [:pp1_0_csa_9, :b]
  port :pp1_0_csa_9_c => [:pp1_0_csa_9, :c]
  port [:pp1_0_csa_9, :car] => :pp1_0_csa_9_car
  port [:pp1_0_csa_9, :sum] => :pp1_0_csa_9_sum
  port :vdd => [:pp1_0_csa_9, :vd]
  port :gnd => [:pp1_0_csa_9, :gd]

  instance :pp1_0_csa_8, TriCsa32
  port :pp1_0_csa_8_a => [:pp1_0_csa_8, :a]
  port :pp1_0_csa_8_b => [:pp1_0_csa_8, :b]
  port :pp1_0_csa_8_c => [:pp1_0_csa_8, :c]
  port [:pp1_0_csa_8, :car] => :pp1_0_csa_8_car
  port [:pp1_0_csa_8, :sum] => :pp1_0_csa_8_sum
  port :vdd => [:pp1_0_csa_8, :vd]
  port :gnd => [:pp1_0_csa_8, :gd]

  instance :pp1_0_csa_7, TriCsa32
  port :pp1_0_csa_7_a => [:pp1_0_csa_7, :a]
  port :pp1_0_csa_7_b => [:pp1_0_csa_7, :b]
  port :pp1_0_csa_7_c => [:pp1_0_csa_7, :c]
  port [:pp1_0_csa_7, :car] => :pp1_0_csa_7_car
  port [:pp1_0_csa_7, :sum] => :pp1_0_csa_7_sum
  port :vdd => [:pp1_0_csa_7, :vd]
  port :gnd => [:pp1_0_csa_7, :gd]

  instance :pp1_0_csa_6, TriCsa32
  port :pp1_0_csa_6_a => [:pp1_0_csa_6, :a]
  port :pp1_0_csa_6_b => [:pp1_0_csa_6, :b]
  port :pp1_0_csa_6_c => [:pp1_0_csa_6, :c]
  port [:pp1_0_csa_6, :car] => :pp1_0_csa_6_car
  port [:pp1_0_csa_6, :sum] => :pp1_0_csa_6_sum
  port :vdd => [:pp1_0_csa_6, :vd]
  port :gnd => [:pp1_0_csa_6, :gd]

  instance :pp1_0_csa_5, TriFuCsa22H2
  port :pp1_0_csa_5_a => [:pp1_0_csa_5, :a]
  port :pp1_0_csa_5_b => [:pp1_0_csa_5, :b]
  port [:pp1_0_csa_5, :car] => :pp1_0_csa_5_car
  port [:pp1_0_csa_5, :sum] => :pp1_0_csa_5_sum

  instance :pp1_0_csa_4, TriFuCsa22H2
  port :pp1_0_csa_4_a => [:pp1_0_csa_4, :a]
  port :pp1_0_csa_4_b => [:pp1_0_csa_4, :b]
  port [:pp1_0_csa_4, :car] => :pp1_0_csa_4_car
  port [:pp1_0_csa_4, :sum] => :pp1_0_csa_4_sum

  instance :pp1_0_csa_3, TriFuCsa22H2
  port :pp1_0_csa_3_a => [:pp1_0_csa_3, :a]
  port :pp1_0_csa_3_b => [:pp1_0_csa_3, :b]
  port [:pp1_0_csa_3, :car] => :pp1_0_csa_3_car
  port [:pp1_0_csa_3, :sum] => :pp1_0_csa_3_sum

  instance :pp1_0_csa_2, TriFuCsa22H2
  port :pp1_0_csa_2_a => [:pp1_0_csa_2, :a]
  port :pp1_0_csa_2_b => [:pp1_0_csa_2, :b]
  port [:pp1_0_csa_2, :car] => :pp1_0_csa_2_car
  port [:pp1_0_csa_2, :sum] => :pp1_0_csa_2_sum

  instance :pp1_0_csa_1, TriFuCsa22H2
  port :pp1_0_csa_1_a => [:pp1_0_csa_1, :a]
  port :pp1_0_csa_1_b => [:pp1_0_csa_1, :b]
  port [:pp1_0_csa_1, :car] => :pp1_0_csa_1_car
  port [:pp1_0_csa_1, :sum] => :pp1_0_csa_1_sum

  instance :pp1_0_csa_0, TriFuCsa22H2
  port :pp1_0_csa_0_a => [:pp1_0_csa_0, :a]
  port :pp1_0_csa_0_b => [:pp1_0_csa_0, :b]
  port [:pp1_0_csa_0, :car] => :pp1_0_car_unused
  port [:pp1_0_csa_0, :sum] => :pp1_0_csa_0_sum

  instance :pp1_1_csa_28, TriCsa32
  port :pp1_1_csa_28_a => [:pp1_1_csa_28, :a]
  port :pp1_1_csa_28_b => [:pp1_1_csa_28, :b]
  port :pp1_1_csa_28_c => [:pp1_1_csa_28, :c]
  port [:pp1_1_csa_28, :car] => :pp1_1_csa_28_car
  port [:pp1_1_csa_28, :sum] => :pp1_1_csa_28_sum
  port :vdd => [:pp1_1_csa_28, :vd]
  port :gnd => [:pp1_1_csa_28, :gd]

  instance :pp1_1_csa_27, TriFuCsa22H2
  port :pp1_1_csa_27_a => [:pp1_1_csa_27, :a]
  port :pp1_1_csa_27_b => [:pp1_1_csa_27, :b]
  port [:pp1_1_csa_27, :car] => :pp1_1_csa_27_car
  port [:pp1_1_csa_27, :sum] => :pp1_1_csa_27_sum

  instance :pp1_1_csa_26, TriCsa32
  port :pp1_1_csa_26_a => [:pp1_1_csa_26, :a]
  port :pp1_1_csa_26_b => [:pp1_1_csa_26, :b]
  port :pp1_1_csa_26_c => [:pp1_1_csa_26, :c]
  port [:pp1_1_csa_26, :car] => :pp1_1_csa_26_car
  port [:pp1_1_csa_26, :sum] => :pp1_1_csa_26_sum
  port :vdd => [:pp1_1_csa_26, :vd]
  port :gnd => [:pp1_1_csa_26, :gd]

  instance :pp1_1_csa_25, TriCsa32
  port :pp1_1_csa_25_a => [:pp1_1_csa_25, :a]
  port :pp1_1_csa_25_b => [:pp1_1_csa_25, :b]
  port :pp1_1_csa_25_c => [:pp1_1_csa_25, :c]
  port [:pp1_1_csa_25, :car] => :pp1_1_csa_25_car
  port [:pp1_1_csa_25, :sum] => :pp1_1_csa_25_sum
  port :vdd => [:pp1_1_csa_25, :vd]
  port :gnd => [:pp1_1_csa_25, :gd]

  instance :pp1_1_csa_24, TriCsa32
  port :pp1_1_csa_24_a => [:pp1_1_csa_24, :a]
  port :pp1_1_csa_24_b => [:pp1_1_csa_24, :b]
  port :pp1_1_csa_24_c => [:pp1_1_csa_24, :c]
  port [:pp1_1_csa_24, :car] => :pp1_1_csa_24_car
  port [:pp1_1_csa_24, :sum] => :pp1_1_csa_24_sum
  port :vdd => [:pp1_1_csa_24, :vd]
  port :gnd => [:pp1_1_csa_24, :gd]

  instance :pp1_1_csa_23, TriCsa32
  port :pp1_1_csa_23_a => [:pp1_1_csa_23, :a]
  port :pp1_1_csa_23_b => [:pp1_1_csa_23, :b]
  port :pp1_1_csa_23_c => [:pp1_1_csa_23, :c]
  port [:pp1_1_csa_23, :car] => :pp1_1_csa_23_car
  port [:pp1_1_csa_23, :sum] => :pp1_1_csa_23_sum
  port :vdd => [:pp1_1_csa_23, :vd]
  port :gnd => [:pp1_1_csa_23, :gd]

  instance :pp1_1_csa_22, TriCsa32
  port :pp1_1_csa_22_a => [:pp1_1_csa_22, :a]
  port :pp1_1_csa_22_b => [:pp1_1_csa_22, :b]
  port :pp1_1_csa_22_c => [:pp1_1_csa_22, :c]
  port [:pp1_1_csa_22, :car] => :pp1_1_csa_22_car
  port [:pp1_1_csa_22, :sum] => :pp1_1_csa_22_sum
  port :vdd => [:pp1_1_csa_22, :vd]
  port :gnd => [:pp1_1_csa_22, :gd]

  instance :pp1_1_csa_21, TriCsa32
  port :pp1_1_csa_21_a => [:pp1_1_csa_21, :a]
  port :pp1_1_csa_21_b => [:pp1_1_csa_21, :b]
  port :pp1_1_csa_21_c => [:pp1_1_csa_21, :c]
  port [:pp1_1_csa_21, :car] => :pp1_1_csa_21_car
  port [:pp1_1_csa_21, :sum] => :pp1_1_csa_21_sum
  port :vdd => [:pp1_1_csa_21, :vd]
  port :gnd => [:pp1_1_csa_21, :gd]

  instance :pp1_1_csa_20, TriCsa32
  port :pp1_1_csa_20_a => [:pp1_1_csa_20, :a]
  port :pp1_1_csa_20_b => [:pp1_1_csa_20, :b]
  port :pp1_1_csa_20_c => [:pp1_1_csa_20, :c]
  port [:pp1_1_csa_20, :car] => :pp1_1_csa_20_car
  port [:pp1_1_csa_20, :sum] => :pp1_1_csa_20_sum
  port :vdd => [:pp1_1_csa_20, :vd]
  port :gnd => [:pp1_1_csa_20, :gd]

  instance :pp1_1_csa_19, TriCsa32
  port :pp1_1_csa_19_a => [:pp1_1_csa_19, :a]
  port :pp1_1_csa_19_b => [:pp1_1_csa_19, :b]
  port :pp1_1_csa_19_c => [:pp1_1_csa_19, :c]
  port [:pp1_1_csa_19, :car] => :pp1_1_csa_19_car
  port [:pp1_1_csa_19, :sum] => :pp1_1_csa_19_sum
  port :vdd => [:pp1_1_csa_19, :vd]
  port :gnd => [:pp1_1_csa_19, :gd]

  instance :pp1_1_csa_18, TriCsa32
  port :pp1_1_csa_18_a => [:pp1_1_csa_18, :a]
  port :pp1_1_csa_18_b => [:pp1_1_csa_18, :b]
  port :pp1_1_csa_18_c => [:pp1_1_csa_18, :c]
  port [:pp1_1_csa_18, :car] => :pp1_1_csa_18_car
  port [:pp1_1_csa_18, :sum] => :pp1_1_csa_18_sum
  port :vdd => [:pp1_1_csa_18, :vd]
  port :gnd => [:pp1_1_csa_18, :gd]

  instance :pp1_1_csa_17, TriCsa32
  port :pp1_1_csa_17_a => [:pp1_1_csa_17, :a]
  port :pp1_1_csa_17_b => [:pp1_1_csa_17, :b]
  port :pp1_1_csa_17_c => [:pp1_1_csa_17, :c]
  port [:pp1_1_csa_17, :car] => :pp1_1_csa_17_car
  port [:pp1_1_csa_17, :sum] => :pp1_1_csa_17_sum
  port :vdd => [:pp1_1_csa_17, :vd]
  port :gnd => [:pp1_1_csa_17, :gd]

  instance :pp1_1_csa_16, TriCsa32
  port :pp1_1_csa_16_a => [:pp1_1_csa_16, :a]
  port :pp1_1_csa_16_b => [:pp1_1_csa_16, :b]
  port :pp1_1_csa_16_c => [:pp1_1_csa_16, :c]
  port [:pp1_1_csa_16, :car] => :pp1_1_csa_16_car
  port [:pp1_1_csa_16, :sum] => :pp1_1_csa_16_sum
  port :vdd => [:pp1_1_csa_16, :vd]
  port :gnd => [:pp1_1_csa_16, :gd]

  instance :pp1_1_csa_15, TriCsa32
  port :pp1_1_csa_15_a => [:pp1_1_csa_15, :a]
  port :pp1_1_csa_15_b => [:pp1_1_csa_15, :b]
  port :pp1_1_csa_15_c => [:pp1_1_csa_15, :c]
  port [:pp1_1_csa_15, :car] => :pp1_1_csa_15_car
  port [:pp1_1_csa_15, :sum] => :pp1_1_csa_15_sum
  port :vdd => [:pp1_1_csa_15, :vd]
  port :gnd => [:pp1_1_csa_15, :gd]

  instance :pp1_1_csa_14, TriCsa32
  port :pp1_1_csa_14_a => [:pp1_1_csa_14, :a]
  port :pp1_1_csa_14_b => [:pp1_1_csa_14, :b]
  port :pp1_1_csa_14_c => [:pp1_1_csa_14, :c]
  port [:pp1_1_csa_14, :car] => :pp1_1_csa_14_car
  port [:pp1_1_csa_14, :sum] => :pp1_1_csa_14_sum
  port :vdd => [:pp1_1_csa_14, :vd]
  port :gnd => [:pp1_1_csa_14, :gd]

  instance :pp1_1_csa_13, TriCsa32
  port :pp1_1_csa_13_a => [:pp1_1_csa_13, :a]
  port :pp1_1_csa_13_b => [:pp1_1_csa_13, :b]
  port :pp1_1_csa_13_c => [:pp1_1_csa_13, :c]
  port [:pp1_1_csa_13, :car] => :pp1_1_csa_13_car
  port [:pp1_1_csa_13, :sum] => :pp1_1_csa_13_sum
  port :vdd => [:pp1_1_csa_13, :vd]
  port :gnd => [:pp1_1_csa_13, :gd]

  instance :pp1_1_csa_12, TriCsa32
  port :pp1_1_csa_12_a => [:pp1_1_csa_12, :a]
  port :pp1_1_csa_12_b => [:pp1_1_csa_12, :b]
  port :pp1_1_csa_12_c => [:pp1_1_csa_12, :c]
  port [:pp1_1_csa_12, :car] => :pp1_1_csa_12_car
  port [:pp1_1_csa_12, :sum] => :pp1_1_csa_12_sum
  port :vdd => [:pp1_1_csa_12, :vd]
  port :gnd => [:pp1_1_csa_12, :gd]

  instance :pp1_1_csa_11, TriFuCsa22H2
  port :pp1_1_csa_11_a => [:pp1_1_csa_11, :a]
  port :pp1_1_csa_11_b => [:pp1_1_csa_11, :b]
  port [:pp1_1_csa_11, :car] => :pp1_1_csa_11_car
  port [:pp1_1_csa_11, :sum] => :pp1_1_csa_11_sum

  instance :pp1_1_csa_10, TriFuCsa22H2
  port :pp1_1_csa_10_a => [:pp1_1_csa_10, :a]
  port :pp1_1_csa_10_b => [:pp1_1_csa_10, :b]
  port [:pp1_1_csa_10, :car] => :pp1_1_csa_10_car
  port [:pp1_1_csa_10, :sum] => :pp1_1_csa_10_sum

  instance :pp1_2_csa_34, TriCsa32
  port :pp1_2_csa_34_a => [:pp1_2_csa_34, :a]
  port :pp1_2_csa_34_b => [:pp1_2_csa_34, :b]
  port :pp1_2_csa_34_c => [:pp1_2_csa_34, :c]
  port [:pp1_2_csa_34, :car] => :pp1_2_csa_34_car
  port [:pp1_2_csa_34, :sum] => :pp1_2_csa_34_sum
  port :vdd => [:pp1_2_csa_34, :vd]
  port :gnd => [:pp1_2_csa_34, :gd]

  instance :pp1_2_csa_33, TriFuCsa22H2
  port :pp1_2_csa_33_a => [:pp1_2_csa_33, :a]
  port :pp1_2_csa_33_b => [:pp1_2_csa_33, :b]
  port [:pp1_2_csa_33, :car] => :pp1_2_csa_33_car
  port [:pp1_2_csa_33, :sum] => :pp1_2_csa_33_sum

  instance :pp1_2_csa_32, TriCsa32
  port :pp1_2_csa_32_a => [:pp1_2_csa_32, :a]
  port :pp1_2_csa_32_b => [:pp1_2_csa_32, :b]
  port :pp1_2_csa_32_c => [:pp1_2_csa_32, :c]
  port [:pp1_2_csa_32, :car] => :pp1_2_csa_32_car
  port [:pp1_2_csa_32, :sum] => :pp1_2_csa_32_sum
  port :vdd => [:pp1_2_csa_32, :vd]
  port :gnd => [:pp1_2_csa_32, :gd]

  instance :pp1_2_csa_31, TriCsa32
  port :pp1_2_csa_31_a => [:pp1_2_csa_31, :a]
  port :pp1_2_csa_31_b => [:pp1_2_csa_31, :b]
  port :pp1_2_csa_31_c => [:pp1_2_csa_31, :c]
  port [:pp1_2_csa_31, :car] => :pp1_2_csa_31_car
  port [:pp1_2_csa_31, :sum] => :pp1_2_csa_31_sum
  port :vdd => [:pp1_2_csa_31, :vd]
  port :gnd => [:pp1_2_csa_31, :gd]

  instance :pp1_2_csa_30, TriCsa32
  port :pp1_2_csa_30_a => [:pp1_2_csa_30, :a]
  port :pp1_2_csa_30_b => [:pp1_2_csa_30, :b]
  port :pp1_2_csa_30_c => [:pp1_2_csa_30, :c]
  port [:pp1_2_csa_30, :car] => :pp1_2_csa_30_car
  port [:pp1_2_csa_30, :sum] => :pp1_2_csa_30_sum
  port :vdd => [:pp1_2_csa_30, :vd]
  port :gnd => [:pp1_2_csa_30, :gd]

  instance :pp1_2_csa_29, TriCsa32
  port :pp1_2_csa_29_a => [:pp1_2_csa_29, :a]
  port :pp1_2_csa_29_b => [:pp1_2_csa_29, :b]
  port :pp1_2_csa_29_c => [:pp1_2_csa_29, :c]
  port [:pp1_2_csa_29, :car] => :pp1_2_csa_29_car
  port [:pp1_2_csa_29, :sum] => :pp1_2_csa_29_sum
  port :vdd => [:pp1_2_csa_29, :vd]
  port :gnd => [:pp1_2_csa_29, :gd]

  instance :pp1_2_csa_28, TriCsa32
  port :pp1_2_csa_28_a => [:pp1_2_csa_28, :a]
  port :pp1_2_csa_28_b => [:pp1_2_csa_28, :b]
  port :pp1_2_csa_28_c => [:pp1_2_csa_28, :c]
  port [:pp1_2_csa_28, :car] => :pp1_2_csa_28_car
  port [:pp1_2_csa_28, :sum] => :pp1_2_csa_28_sum
  port :vdd => [:pp1_2_csa_28, :vd]
  port :gnd => [:pp1_2_csa_28, :gd]

  instance :pp1_2_csa_27, TriCsa32
  port :pp1_2_csa_27_a => [:pp1_2_csa_27, :a]
  port :pp1_2_csa_27_b => [:pp1_2_csa_27, :b]
  port :pp1_2_csa_27_c => [:pp1_2_csa_27, :c]
  port [:pp1_2_csa_27, :car] => :pp1_2_csa_27_car
  port [:pp1_2_csa_27, :sum] => :pp1_2_csa_27_sum
  port :vdd => [:pp1_2_csa_27, :vd]
  port :gnd => [:pp1_2_csa_27, :gd]

  instance :pp1_2_csa_26, TriCsa32
  port :pp1_2_csa_26_a => [:pp1_2_csa_26, :a]
  port :pp1_2_csa_26_b => [:pp1_2_csa_26, :b]
  port :pp1_2_csa_26_c => [:pp1_2_csa_26, :c]
  port [:pp1_2_csa_26, :car] => :pp1_2_csa_26_car
  port [:pp1_2_csa_26, :sum] => :pp1_2_csa_26_sum
  port :vdd => [:pp1_2_csa_26, :vd]
  port :gnd => [:pp1_2_csa_26, :gd]

  instance :pp1_2_csa_25, TriCsa32
  port :pp1_2_csa_25_a => [:pp1_2_csa_25, :a]
  port :pp1_2_csa_25_b => [:pp1_2_csa_25, :b]
  port :pp1_2_csa_25_c => [:pp1_2_csa_25, :c]
  port [:pp1_2_csa_25, :car] => :pp1_2_csa_25_car
  port [:pp1_2_csa_25, :sum] => :pp1_2_csa_25_sum
  port :vdd => [:pp1_2_csa_25, :vd]
  port :gnd => [:pp1_2_csa_25, :gd]

  instance :pp1_2_csa_24, TriCsa32
  port :pp1_2_csa_24_a => [:pp1_2_csa_24, :a]
  port :pp1_2_csa_24_b => [:pp1_2_csa_24, :b]
  port :pp1_2_csa_24_c => [:pp1_2_csa_24, :c]
  port [:pp1_2_csa_24, :car] => :pp1_2_csa_24_car
  port [:pp1_2_csa_24, :sum] => :pp1_2_csa_24_sum
  port :vdd => [:pp1_2_csa_24, :vd]
  port :gnd => [:pp1_2_csa_24, :gd]

  instance :pp1_2_csa_23, TriCsa32
  port :pp1_2_csa_23_a => [:pp1_2_csa_23, :a]
  port :pp1_2_csa_23_b => [:pp1_2_csa_23, :b]
  port :pp1_2_csa_23_c => [:pp1_2_csa_23, :c]
  port [:pp1_2_csa_23, :car] => :pp1_2_csa_23_car
  port [:pp1_2_csa_23, :sum] => :pp1_2_csa_23_sum
  port :vdd => [:pp1_2_csa_23, :vd]
  port :gnd => [:pp1_2_csa_23, :gd]

  instance :pp1_2_csa_22, TriCsa32
  port :pp1_2_csa_22_a => [:pp1_2_csa_22, :a]
  port :pp1_2_csa_22_b => [:pp1_2_csa_22, :b]
  port :pp1_2_csa_22_c => [:pp1_2_csa_22, :c]
  port [:pp1_2_csa_22, :car] => :pp1_2_csa_22_car
  port [:pp1_2_csa_22, :sum] => :pp1_2_csa_22_sum
  port :vdd => [:pp1_2_csa_22, :vd]
  port :gnd => [:pp1_2_csa_22, :gd]

  instance :pp1_2_csa_21, TriCsa32
  port :pp1_2_csa_21_a => [:pp1_2_csa_21, :a]
  port :pp1_2_csa_21_b => [:pp1_2_csa_21, :b]
  port :pp1_2_csa_21_c => [:pp1_2_csa_21, :c]
  port [:pp1_2_csa_21, :car] => :pp1_2_csa_21_car
  port [:pp1_2_csa_21, :sum] => :pp1_2_csa_21_sum
  port :vdd => [:pp1_2_csa_21, :vd]
  port :gnd => [:pp1_2_csa_21, :gd]

  instance :pp1_2_csa_20, TriCsa32
  port :pp1_2_csa_20_a => [:pp1_2_csa_20, :a]
  port :pp1_2_csa_20_b => [:pp1_2_csa_20, :b]
  port :pp1_2_csa_20_c => [:pp1_2_csa_20, :c]
  port [:pp1_2_csa_20, :car] => :pp1_2_csa_20_car
  port [:pp1_2_csa_20, :sum] => :pp1_2_csa_20_sum
  port :vdd => [:pp1_2_csa_20, :vd]
  port :gnd => [:pp1_2_csa_20, :gd]

  instance :pp1_2_csa_19, TriCsa32
  port :pp1_2_csa_19_a => [:pp1_2_csa_19, :a]
  port :pp1_2_csa_19_b => [:pp1_2_csa_19, :b]
  port :pp1_2_csa_19_c => [:pp1_2_csa_19, :c]
  port [:pp1_2_csa_19, :car] => :pp1_2_csa_19_car
  port [:pp1_2_csa_19, :sum] => :pp1_2_csa_19_sum
  port :vdd => [:pp1_2_csa_19, :vd]
  port :gnd => [:pp1_2_csa_19, :gd]

  instance :pp1_2_csa_18, TriCsa32
  port :pp1_2_csa_18_a => [:pp1_2_csa_18, :a]
  port :pp1_2_csa_18_b => [:pp1_2_csa_18, :b]
  port :pp1_2_csa_18_c => [:pp1_2_csa_18, :c]
  port [:pp1_2_csa_18, :car] => :pp1_2_csa_18_car
  port [:pp1_2_csa_18, :sum] => :pp1_2_csa_18_sum
  port :vdd => [:pp1_2_csa_18, :vd]
  port :gnd => [:pp1_2_csa_18, :gd]

  instance :pp1_2_csa_17, TriCsa32
  port :pp1_2_csa_17_a => [:pp1_2_csa_17, :a]
  port :pp1_2_csa_17_b => [:pp1_2_csa_17, :b]
  port :pp1_2_csa_17_c => [:pp1_2_csa_17, :c]
  port [:pp1_2_csa_17, :car] => :pp1_2_csa_17_car
  port [:pp1_2_csa_17, :sum] => :pp1_2_csa_17_sum
  port :vdd => [:pp1_2_csa_17, :vd]
  port :gnd => [:pp1_2_csa_17, :gd]

  instance :pp1_2_csa_16, TriFuCsa22H2
  port :pp1_2_csa_16_a => [:pp1_2_csa_16, :a]
  port :pp1_2_csa_16_b => [:pp1_2_csa_16, :b]
  port [:pp1_2_csa_16, :car] => :pp1_2_csa_16_car
  port [:pp1_2_csa_16, :sum] => :pp1_2_csa_16_sum

  instance :pp2_0_csa_24, TriCsa32
  port :pp2_0_csa_24_a => [:pp2_0_csa_24, :a]
  port :pp2_0_csa_24_b => [:pp2_0_csa_24, :b]
  port :pp2_0_csa_24_c => [:pp2_0_csa_24, :c]
  port [:pp2_0_csa_24, :car] => :pp2_0_csa_24_car
  port [:pp2_0_csa_24, :sum] => :pp2_0_csa_24_sum
  port :vdd => [:pp2_0_csa_24, :vd]
  port :gnd => [:pp2_0_csa_24, :gd]

  instance :pp2_0_csa_23, TriFuCsa22H2
  port :pp2_0_csa_23_a => [:pp2_0_csa_23, :a]
  port :pp2_0_csa_23_b => [:pp2_0_csa_23, :b]
  port [:pp2_0_csa_23, :car] => :pp2_0_csa_23_car
  port [:pp2_0_csa_23, :sum] => :pp2_0_csa_23_sum

  instance :pp2_0_csa_22, TriCsa32
  port :pp2_0_csa_22_a => [:pp2_0_csa_22, :a]
  port :pp2_0_csa_22_b => [:pp2_0_csa_22, :b]
  port :pp2_0_csa_22_c => [:pp2_0_csa_22, :c]
  port [:pp2_0_csa_22, :car] => :pp2_0_csa_22_car
  port [:pp2_0_csa_22, :sum] => :pp2_0_csa_22_sum
  port :vdd => [:pp2_0_csa_22, :vd]
  port :gnd => [:pp2_0_csa_22, :gd]

  instance :pp2_0_csa_21, TriCsa32
  port :pp2_0_csa_21_a => [:pp2_0_csa_21, :a]
  port :pp2_0_csa_21_b => [:pp2_0_csa_21, :b]
  port :pp2_0_csa_21_c => [:pp2_0_csa_21, :c]
  port [:pp2_0_csa_21, :car] => :pp2_0_csa_21_car
  port [:pp2_0_csa_21, :sum] => :pp2_0_csa_21_sum
  port :vdd => [:pp2_0_csa_21, :vd]
  port :gnd => [:pp2_0_csa_21, :gd]

  instance :pp2_0_csa_20, TriCsa32
  port :pp2_0_csa_20_a => [:pp2_0_csa_20, :a]
  port :pp2_0_csa_20_b => [:pp2_0_csa_20, :b]
  port :pp2_0_csa_20_c => [:pp2_0_csa_20, :c]
  port [:pp2_0_csa_20, :car] => :pp2_0_csa_20_car
  port [:pp2_0_csa_20, :sum] => :pp2_0_csa_20_sum
  port :vdd => [:pp2_0_csa_20, :vd]
  port :gnd => [:pp2_0_csa_20, :gd]

  instance :pp2_0_csa_19, TriCsa32
  port :pp2_0_csa_19_a => [:pp2_0_csa_19, :a]
  port :pp2_0_csa_19_b => [:pp2_0_csa_19, :b]
  port :pp2_0_csa_19_c => [:pp2_0_csa_19, :c]
  port [:pp2_0_csa_19, :car] => :pp2_0_csa_19_car
  port [:pp2_0_csa_19, :sum] => :pp2_0_csa_19_sum
  port :vdd => [:pp2_0_csa_19, :vd]
  port :gnd => [:pp2_0_csa_19, :gd]

  instance :pp2_0_csa_18, TriCsa32
  port :pp2_0_csa_18_a => [:pp2_0_csa_18, :a]
  port :pp2_0_csa_18_b => [:pp2_0_csa_18, :b]
  port :pp2_0_csa_18_c => [:pp2_0_csa_18, :c]
  port [:pp2_0_csa_18, :car] => :pp2_0_csa_18_car
  port [:pp2_0_csa_18, :sum] => :pp2_0_csa_18_sum
  port :vdd => [:pp2_0_csa_18, :vd]
  port :gnd => [:pp2_0_csa_18, :gd]

  instance :pp2_0_csa_17, TriCsa32
  port :pp2_0_csa_17_a => [:pp2_0_csa_17, :a]
  port :pp2_0_csa_17_b => [:pp2_0_csa_17, :b]
  port :pp2_0_csa_17_c => [:pp2_0_csa_17, :c]
  port [:pp2_0_csa_17, :car] => :pp2_0_csa_17_car
  port [:pp2_0_csa_17, :sum] => :pp2_0_csa_17_sum
  port :vdd => [:pp2_0_csa_17, :vd]
  port :gnd => [:pp2_0_csa_17, :gd]

  instance :pp2_0_csa_16, TriCsa32
  port :pp2_0_csa_16_a => [:pp2_0_csa_16, :a]
  port :pp2_0_csa_16_b => [:pp2_0_csa_16, :b]
  port :pp2_0_csa_16_c => [:pp2_0_csa_16, :c]
  port [:pp2_0_csa_16, :car] => :pp2_0_csa_16_car
  port [:pp2_0_csa_16, :sum] => :pp2_0_csa_16_sum
  port :vdd => [:pp2_0_csa_16, :vd]
  port :gnd => [:pp2_0_csa_16, :gd]

  instance :pp2_0_csa_15, TriCsa32
  port :pp2_0_csa_15_a => [:pp2_0_csa_15, :a]
  port :pp2_0_csa_15_b => [:pp2_0_csa_15, :b]
  port :pp2_0_csa_15_c => [:pp2_0_csa_15, :c]
  port [:pp2_0_csa_15, :car] => :pp2_0_csa_15_car
  port [:pp2_0_csa_15, :sum] => :pp2_0_csa_15_sum
  port :vdd => [:pp2_0_csa_15, :vd]
  port :gnd => [:pp2_0_csa_15, :gd]

  instance :pp2_0_csa_14, TriCsa32
  port :pp2_0_csa_14_a => [:pp2_0_csa_14, :a]
  port :pp2_0_csa_14_b => [:pp2_0_csa_14, :b]
  port :pp2_0_csa_14_c => [:pp2_0_csa_14, :c]
  port [:pp2_0_csa_14, :car] => :pp2_0_csa_14_car
  port [:pp2_0_csa_14, :sum] => :pp2_0_csa_14_sum
  port :vdd => [:pp2_0_csa_14, :vd]
  port :gnd => [:pp2_0_csa_14, :gd]

  instance :pp2_0_csa_13, TriCsa32
  port :pp2_0_csa_13_a => [:pp2_0_csa_13, :a]
  port :pp2_0_csa_13_b => [:pp2_0_csa_13, :b]
  port :pp2_0_csa_13_c => [:pp2_0_csa_13, :c]
  port [:pp2_0_csa_13, :car] => :pp2_0_csa_13_car
  port [:pp2_0_csa_13, :sum] => :pp2_0_csa_13_sum
  port :vdd => [:pp2_0_csa_13, :vd]
  port :gnd => [:pp2_0_csa_13, :gd]

  instance :pp2_0_csa_12, TriCsa32
  port :pp2_0_csa_12_a => [:pp2_0_csa_12, :a]
  port :pp2_0_csa_12_b => [:pp2_0_csa_12, :b]
  port :pp2_0_csa_12_c => [:pp2_0_csa_12, :c]
  port [:pp2_0_csa_12, :car] => :pp2_0_csa_12_car
  port [:pp2_0_csa_12, :sum] => :pp2_0_csa_12_sum
  port :vdd => [:pp2_0_csa_12, :vd]
  port :gnd => [:pp2_0_csa_12, :gd]

  instance :pp2_0_csa_11, TriCsa32
  port :pp2_0_csa_11_a => [:pp2_0_csa_11, :a]
  port :pp2_0_csa_11_b => [:pp2_0_csa_11, :b]
  port :pp2_0_csa_11_c => [:pp2_0_csa_11, :c]
  port [:pp2_0_csa_11, :car] => :pp2_0_csa_11_car
  port [:pp2_0_csa_11, :sum] => :pp2_0_csa_11_sum
  port :vdd => [:pp2_0_csa_11, :vd]
  port :gnd => [:pp2_0_csa_11, :gd]

  instance :pp2_0_csa_10, TriCsa32
  port :pp2_0_csa_10_a => [:pp2_0_csa_10, :a]
  port :pp2_0_csa_10_b => [:pp2_0_csa_10, :b]
  port :pp2_0_csa_10_c => [:pp2_0_csa_10, :c]
  port [:pp2_0_csa_10, :car] => :pp2_0_csa_10_car
  port [:pp2_0_csa_10, :sum] => :pp2_0_csa_10_sum
  port :vdd => [:pp2_0_csa_10, :vd]
  port :gnd => [:pp2_0_csa_10, :gd]

  instance :pp2_0_csa_9, TriCsa32
  port :pp2_0_csa_9_a => [:pp2_0_csa_9, :a]
  port :pp2_0_csa_9_b => [:pp2_0_csa_9, :b]
  port :pp2_0_csa_9_c => [:pp2_0_csa_9, :c]
  port [:pp2_0_csa_9, :car] => :pp2_0_csa_9_car
  port [:pp2_0_csa_9, :sum] => :pp2_0_csa_9_sum
  port :vdd => [:pp2_0_csa_9, :vd]
  port :gnd => [:pp2_0_csa_9, :gd]

  instance :pp2_0_csa_8, TriCsa32
  port :pp2_0_csa_8_a => [:pp2_0_csa_8, :a]
  port :pp2_0_csa_8_b => [:pp2_0_csa_8, :b]
  port :pp2_0_csa_8_c => [:pp2_0_csa_8, :c]
  port [:pp2_0_csa_8, :car] => :pp2_0_csa_8_car
  port [:pp2_0_csa_8, :sum] => :pp2_0_csa_8_sum
  port :vdd => [:pp2_0_csa_8, :vd]
  port :gnd => [:pp2_0_csa_8, :gd]

  instance :pp2_0_csa_7, TriFuCsa22H2
  port :pp2_0_csa_7_a => [:pp2_0_csa_7, :a]
  port :pp2_0_csa_7_b => [:pp2_0_csa_7, :b]
  port [:pp2_0_csa_7, :car] => :pp2_0_csa_7_car
  port [:pp2_0_csa_7, :sum] => :pp2_0_csa_7_sum

  instance :pp2_0_csa_6, TriFuCsa22H2
  port :pp2_0_csa_6_a => [:pp2_0_csa_6, :a]
  port :pp2_0_csa_6_b => [:pp2_0_csa_6, :b]
  port [:pp2_0_csa_6, :car] => :pp2_0_csa_6_car
  port [:pp2_0_csa_6, :sum] => :pp2_0_csa_6_sum

  instance :pp2_0_csa_5, TriFuCsa22H2
  port :pp2_0_csa_5_a => [:pp2_0_csa_5, :a]
  port :pp2_0_csa_5_b => [:pp2_0_csa_5, :b]
  port [:pp2_0_csa_5, :car] => :pp2_0_csa_5_car
  port [:pp2_0_csa_5, :sum] => :pp2_0_csa_5_sum

  instance :pp2_0_csa_4, TriFuCsa22H2
  port :pp2_0_csa_4_a => [:pp2_0_csa_4, :a]
  port :pp2_0_csa_4_b => [:pp2_0_csa_4, :b]
  port [:pp2_0_csa_4, :car] => :pp2_0_csa_4_car
  port [:pp2_0_csa_4, :sum] => :pp2_0_csa_4_sum

  instance :pp2_0_csa_3, TriFuCsa22H2
  port :pp2_0_csa_3_a => [:pp2_0_csa_3, :a]
  port :pp2_0_csa_3_b => [:pp2_0_csa_3, :b]
  port [:pp2_0_csa_3, :car] => :pp2_0_csa_3_car
  port [:pp2_0_csa_3, :sum] => :pp2_0_csa_3_sum

  instance :pp2_0_csa_2, TriFuCsa22H2
  port :pp2_0_csa_2_a => [:pp2_0_csa_2, :a]
  port :pp2_0_csa_2_b => [:pp2_0_csa_2, :b]
  port [:pp2_0_csa_2, :car] => :pp2_0_csa_2_car
  port [:pp2_0_csa_2, :sum] => :pp2_0_csa_2_sum

  instance :pp2_0_csa_1, TriFuCsa22H2
  port :pp2_0_csa_1_a => [:pp2_0_csa_1, :a]
  port :pp2_0_csa_1_b => [:pp2_0_csa_1, :b]
  port [:pp2_0_csa_1, :car] => :pp2_0_csa_1_car
  port [:pp2_0_csa_1, :sum] => :pp2_0_csa_1_sum

  instance :pp2_0_csa_0, TriFuCsa22H2
  port :pp2_0_csa_0_a => [:pp2_0_csa_0, :a]
  port :pp2_0_csa_0_b => [:pp2_0_csa_0, :b]
  port [:pp2_0_csa_0, :car] => :pp2_0_car_unused
  port [:pp2_0_csa_0, :sum] => :pp2_0_csa_0_sum

  instance :pp2_1_csa_30, TriCsa32
  port :pp2_1_csa_30_a => [:pp2_1_csa_30, :a]
  port :pp2_1_csa_30_b => [:pp2_1_csa_30, :b]
  port :pp2_1_csa_30_c => [:pp2_1_csa_30, :c]
  port [:pp2_1_csa_30, :car] => :pp2_1_csa_30_car
  port [:pp2_1_csa_30, :sum] => :pp2_1_csa_30_sum
  port :vdd => [:pp2_1_csa_30, :vd]
  port :gnd => [:pp2_1_csa_30, :gd]

  instance :pp2_1_csa_29, TriFuCsa22H2
  port :pp2_1_csa_29_a => [:pp2_1_csa_29, :a]
  port :pp2_1_csa_29_b => [:pp2_1_csa_29, :b]
  port [:pp2_1_csa_29, :car] => :pp2_1_csa_29_car
  port [:pp2_1_csa_29, :sum] => :pp2_1_csa_29_sum

  instance :pp2_1_csa_28, TriFuCsa22H2
  port :pp2_1_csa_28_a => [:pp2_1_csa_28, :a]
  port :pp2_1_csa_28_b => [:pp2_1_csa_28, :b]
  port [:pp2_1_csa_28, :car] => :pp2_1_csa_28_car
  port [:pp2_1_csa_28, :sum] => :pp2_1_csa_28_sum

  instance :pp2_1_csa_27, TriCsa32
  port :pp2_1_csa_27_a => [:pp2_1_csa_27, :a]
  port :pp2_1_csa_27_b => [:pp2_1_csa_27, :b]
  port :pp2_1_csa_27_c => [:pp2_1_csa_27, :c]
  port [:pp2_1_csa_27, :car] => :pp2_1_csa_27_car
  port [:pp2_1_csa_27, :sum] => :pp2_1_csa_27_sum
  port :vdd => [:pp2_1_csa_27, :vd]
  port :gnd => [:pp2_1_csa_27, :gd]

  instance :pp2_1_csa_26, TriCsa32
  port :pp2_1_csa_26_a => [:pp2_1_csa_26, :a]
  port :pp2_1_csa_26_b => [:pp2_1_csa_26, :b]
  port :pp2_1_csa_26_c => [:pp2_1_csa_26, :c]
  port [:pp2_1_csa_26, :car] => :pp2_1_csa_26_car
  port [:pp2_1_csa_26, :sum] => :pp2_1_csa_26_sum
  port :vdd => [:pp2_1_csa_26, :vd]
  port :gnd => [:pp2_1_csa_26, :gd]

  instance :pp2_1_csa_25, TriCsa32
  port :pp2_1_csa_25_a => [:pp2_1_csa_25, :a]
  port :pp2_1_csa_25_b => [:pp2_1_csa_25, :b]
  port :pp2_1_csa_25_c => [:pp2_1_csa_25, :c]
  port [:pp2_1_csa_25, :car] => :pp2_1_csa_25_car
  port [:pp2_1_csa_25, :sum] => :pp2_1_csa_25_sum
  port :vdd => [:pp2_1_csa_25, :vd]
  port :gnd => [:pp2_1_csa_25, :gd]

  instance :pp2_1_csa_24, TriCsa32
  port :pp2_1_csa_24_a => [:pp2_1_csa_24, :a]
  port :pp2_1_csa_24_b => [:pp2_1_csa_24, :b]
  port :pp2_1_csa_24_c => [:pp2_1_csa_24, :c]
  port [:pp2_1_csa_24, :car] => :pp2_1_csa_24_car
  port [:pp2_1_csa_24, :sum] => :pp2_1_csa_24_sum
  port :vdd => [:pp2_1_csa_24, :vd]
  port :gnd => [:pp2_1_csa_24, :gd]

  instance :pp2_1_csa_23, TriCsa32
  port :pp2_1_csa_23_a => [:pp2_1_csa_23, :a]
  port :pp2_1_csa_23_b => [:pp2_1_csa_23, :b]
  port :pp2_1_csa_23_c => [:pp2_1_csa_23, :c]
  port [:pp2_1_csa_23, :car] => :pp2_1_csa_23_car
  port [:pp2_1_csa_23, :sum] => :pp2_1_csa_23_sum
  port :vdd => [:pp2_1_csa_23, :vd]
  port :gnd => [:pp2_1_csa_23, :gd]

  instance :pp2_1_csa_22, TriCsa32
  port :pp2_1_csa_22_a => [:pp2_1_csa_22, :a]
  port :pp2_1_csa_22_b => [:pp2_1_csa_22, :b]
  port :pp2_1_csa_22_c => [:pp2_1_csa_22, :c]
  port [:pp2_1_csa_22, :car] => :pp2_1_csa_22_car
  port [:pp2_1_csa_22, :sum] => :pp2_1_csa_22_sum
  port :vdd => [:pp2_1_csa_22, :vd]
  port :gnd => [:pp2_1_csa_22, :gd]

  instance :pp2_1_csa_21, TriCsa32
  port :pp2_1_csa_21_a => [:pp2_1_csa_21, :a]
  port :pp2_1_csa_21_b => [:pp2_1_csa_21, :b]
  port :pp2_1_csa_21_c => [:pp2_1_csa_21, :c]
  port [:pp2_1_csa_21, :car] => :pp2_1_csa_21_car
  port [:pp2_1_csa_21, :sum] => :pp2_1_csa_21_sum
  port :vdd => [:pp2_1_csa_21, :vd]
  port :gnd => [:pp2_1_csa_21, :gd]

  instance :pp2_1_csa_20, TriCsa32
  port :pp2_1_csa_20_a => [:pp2_1_csa_20, :a]
  port :pp2_1_csa_20_b => [:pp2_1_csa_20, :b]
  port :pp2_1_csa_20_c => [:pp2_1_csa_20, :c]
  port [:pp2_1_csa_20, :car] => :pp2_1_csa_20_car
  port [:pp2_1_csa_20, :sum] => :pp2_1_csa_20_sum
  port :vdd => [:pp2_1_csa_20, :vd]
  port :gnd => [:pp2_1_csa_20, :gd]

  instance :pp2_1_csa_19, TriCsa32
  port :pp2_1_csa_19_a => [:pp2_1_csa_19, :a]
  port :pp2_1_csa_19_b => [:pp2_1_csa_19, :b]
  port :pp2_1_csa_19_c => [:pp2_1_csa_19, :c]
  port [:pp2_1_csa_19, :car] => :pp2_1_csa_19_car
  port [:pp2_1_csa_19, :sum] => :pp2_1_csa_19_sum
  port :vdd => [:pp2_1_csa_19, :vd]
  port :gnd => [:pp2_1_csa_19, :gd]

  instance :pp2_1_csa_18, TriCsa32
  port :pp2_1_csa_18_a => [:pp2_1_csa_18, :a]
  port :pp2_1_csa_18_b => [:pp2_1_csa_18, :b]
  port :pp2_1_csa_18_c => [:pp2_1_csa_18, :c]
  port [:pp2_1_csa_18, :car] => :pp2_1_csa_18_car
  port [:pp2_1_csa_18, :sum] => :pp2_1_csa_18_sum
  port :vdd => [:pp2_1_csa_18, :vd]
  port :gnd => [:pp2_1_csa_18, :gd]

  instance :pp2_1_csa_17, TriCsa32
  port :pp2_1_csa_17_a => [:pp2_1_csa_17, :a]
  port :pp2_1_csa_17_b => [:pp2_1_csa_17, :b]
  port :pp2_1_csa_17_c => [:pp2_1_csa_17, :c]
  port [:pp2_1_csa_17, :car] => :pp2_1_csa_17_car
  port [:pp2_1_csa_17, :sum] => :pp2_1_csa_17_sum
  port :vdd => [:pp2_1_csa_17, :vd]
  port :gnd => [:pp2_1_csa_17, :gd]

  instance :pp2_1_csa_16, TriCsa32
  port :pp2_1_csa_16_a => [:pp2_1_csa_16, :a]
  port :pp2_1_csa_16_b => [:pp2_1_csa_16, :b]
  port :pp2_1_csa_16_c => [:pp2_1_csa_16, :c]
  port [:pp2_1_csa_16, :car] => :pp2_1_csa_16_car
  port [:pp2_1_csa_16, :sum] => :pp2_1_csa_16_sum
  port :vdd => [:pp2_1_csa_16, :vd]
  port :gnd => [:pp2_1_csa_16, :gd]

  instance :pp2_1_csa_15, TriCsa32
  port :pp2_1_csa_15_a => [:pp2_1_csa_15, :a]
  port :pp2_1_csa_15_b => [:pp2_1_csa_15, :b]
  port :pp2_1_csa_15_c => [:pp2_1_csa_15, :c]
  port [:pp2_1_csa_15, :car] => :pp2_1_csa_15_car
  port [:pp2_1_csa_15, :sum] => :pp2_1_csa_15_sum
  port :vdd => [:pp2_1_csa_15, :vd]
  port :gnd => [:pp2_1_csa_15, :gd]

  instance :pp2_1_csa_14, TriFuCsa22H2
  port :pp2_1_csa_14_a => [:pp2_1_csa_14, :a]
  port :pp2_1_csa_14_b => [:pp2_1_csa_14, :b]
  port [:pp2_1_csa_14, :car] => :pp2_1_csa_14_car
  port [:pp2_1_csa_14, :sum] => :pp2_1_csa_14_sum

  instance :pp3_0_csa_36, TriFuCsa22H2
  port :pp3_0_csa_36_a => [:pp3_0_csa_36, :a]
  port :pp3_0_csa_36_b => [:pp3_0_csa_36, :b]
  port [:pp3_0_csa_36, :car] => :pp3_0_csa_36_car
  port [:pp3_0_csa_36, :sum] => :pp3_0_csa_36_sum

  instance :pp3_0_csa_32, TriCsa32
  port :pp3_0_csa_32_a => [:pp3_0_csa_32, :a]
  port :pp3_0_csa_32_b => [:pp3_0_csa_32, :b]
  port :pp3_0_csa_32_c => [:pp3_0_csa_32, :c]
  port [:pp3_0_csa_32, :car] => :pp3_0_csa_32_car
  port [:pp3_0_csa_32, :sum] => :pp3_0_csa_32_sum
  port :vdd => [:pp3_0_csa_32, :vd]
  port :gnd => [:pp3_0_csa_32, :gd]

  instance :pp3_0_csa_31, TriFuCsa22H2
  port :pp3_0_csa_31_a => [:pp3_0_csa_31, :a]
  port :pp3_0_csa_31_b => [:pp3_0_csa_31, :b]
  port [:pp3_0_csa_31, :car] => :pp3_0_csa_31_car
  port [:pp3_0_csa_31, :sum] => :pp3_0_csa_31_sum

  instance :pp3_0_csa_30, TriFuCsa22H2
  port :pp3_0_csa_30_a => [:pp3_0_csa_30, :a]
  port :pp3_0_csa_30_b => [:pp3_0_csa_30, :b]
  port [:pp3_0_csa_30, :car] => :pp3_0_csa_30_car
  port [:pp3_0_csa_30, :sum] => :pp3_0_csa_30_sum

  instance :pp3_0_csa_29, TriCsa32
  port :pp3_0_csa_29_a => [:pp3_0_csa_29, :a]
  port :pp3_0_csa_29_b => [:pp3_0_csa_29, :b]
  port :pp3_0_csa_29_c => [:pp3_0_csa_29, :c]
  port [:pp3_0_csa_29, :car] => :pp3_0_csa_29_car
  port [:pp3_0_csa_29, :sum] => :pp3_0_csa_29_sum
  port :vdd => [:pp3_0_csa_29, :vd]
  port :gnd => [:pp3_0_csa_29, :gd]

  instance :pp3_0_csa_28, TriCsa32
  port :pp3_0_csa_28_a => [:pp3_0_csa_28, :a]
  port :pp3_0_csa_28_b => [:pp3_0_csa_28, :b]
  port :pp3_0_csa_28_c => [:pp3_0_csa_28, :c]
  port [:pp3_0_csa_28, :car] => :pp3_0_csa_28_car
  port [:pp3_0_csa_28, :sum] => :pp3_0_csa_28_sum
  port :vdd => [:pp3_0_csa_28, :vd]
  port :gnd => [:pp3_0_csa_28, :gd]

  instance :pp3_0_csa_27, TriCsa32
  port :pp3_0_csa_27_a => [:pp3_0_csa_27, :a]
  port :pp3_0_csa_27_b => [:pp3_0_csa_27, :b]
  port :pp3_0_csa_27_c => [:pp3_0_csa_27, :c]
  port [:pp3_0_csa_27, :car] => :pp3_0_csa_27_car
  port [:pp3_0_csa_27, :sum] => :pp3_0_csa_27_sum
  port :vdd => [:pp3_0_csa_27, :vd]
  port :gnd => [:pp3_0_csa_27, :gd]

  instance :pp3_0_csa_26, TriCsa42
  port :pp3_0_csa_26_a => [:pp3_0_csa_26, :a]
  port :pp3_0_csa_26_b => [:pp3_0_csa_26, :b]
  port :pp3_0_csa_26_c => [:pp3_0_csa_26, :c]
  port :pp3_0_csa_26_d => [:pp3_0_csa_26, :d]
  port :pp3_0_csa_26_ki => [:pp3_0_csa_26, :ki]
  port [:pp3_0_csa_26, :ko] => :pp3_0_csa_26_ko
  port [:pp3_0_csa_26, :car] => :pp3_0_csa_26_car
  port [:pp3_0_csa_26, :sum] => :pp3_0_csa_26_sum
  port :vdd => [:pp3_0_csa_26, :vd]
  port :gnd => [:pp3_0_csa_26, :gd]

  instance :pp3_0_csa_25, TriCsa42
  port :pp3_0_csa_25_a => [:pp3_0_csa_25, :a]
  port :pp3_0_csa_25_b => [:pp3_0_csa_25, :b]
  port :pp3_0_csa_25_c => [:pp3_0_csa_25, :c]
  port :pp3_0_csa_25_d => [:pp3_0_csa_25, :d]
  port :pp3_0_csa_25_ki => [:pp3_0_csa_25, :ki]
  port [:pp3_0_csa_25, :ko] => :pp3_0_csa_25_ko
  port [:pp3_0_csa_25, :car] => :pp3_0_csa_25_car
  port [:pp3_0_csa_25, :sum] => :pp3_0_csa_25_sum
  port :vdd => [:pp3_0_csa_25, :vd]
  port :gnd => [:pp3_0_csa_25, :gd]

  instance :pp3_0_csa_24, TriCsa42
  port :pp3_0_csa_24_a => [:pp3_0_csa_24, :a]
  port :pp3_0_csa_24_b => [:pp3_0_csa_24, :b]
  port :pp3_0_csa_24_c => [:pp3_0_csa_24, :c]
  port :pp3_0_csa_24_d => [:pp3_0_csa_24, :d]
  port :pp3_0_csa_24_ki => [:pp3_0_csa_24, :ki]
  port [:pp3_0_csa_24, :ko] => :pp3_0_csa_24_ko
  port [:pp3_0_csa_24, :car] => :pp3_0_csa_24_car
  port [:pp3_0_csa_24, :sum] => :pp3_0_csa_24_sum
  port :vdd => [:pp3_0_csa_24, :vd]
  port :gnd => [:pp3_0_csa_24, :gd]

  instance :pp3_0_csa_23, TriCsa42
  port :pp3_0_csa_23_a => [:pp3_0_csa_23, :a]
  port :pp3_0_csa_23_b => [:pp3_0_csa_23, :b]
  port :pp3_0_csa_23_c => [:pp3_0_csa_23, :c]
  port :pp3_0_csa_23_d => [:pp3_0_csa_23, :d]
  port :pp3_0_csa_23_ki => [:pp3_0_csa_23, :ki]
  port [:pp3_0_csa_23, :ko] => :pp3_0_csa_23_ko
  port [:pp3_0_csa_23, :car] => :pp3_0_csa_23_car
  port [:pp3_0_csa_23, :sum] => :pp3_0_csa_23_sum
  port :vdd => [:pp3_0_csa_23, :vd]
  port :gnd => [:pp3_0_csa_23, :gd]

  instance :pp3_0_csa_22, TriCsa42
  port :pp3_0_csa_22_a => [:pp3_0_csa_22, :a]
  port :pp3_0_csa_22_b => [:pp3_0_csa_22, :b]
  port :pp3_0_csa_22_c => [:pp3_0_csa_22, :c]
  port :pp3_0_csa_22_d => [:pp3_0_csa_22, :d]
  port :pp3_0_csa_22_ki => [:pp3_0_csa_22, :ki]
  port [:pp3_0_csa_22, :ko] => :pp3_0_csa_22_ko
  port [:pp3_0_csa_22, :car] => :pp3_0_csa_22_car
  port [:pp3_0_csa_22, :sum] => :pp3_0_csa_22_sum
  port :vdd => [:pp3_0_csa_22, :vd]
  port :gnd => [:pp3_0_csa_22, :gd]

  instance :pp3_0_csa_21, TriCsa42
  port :pp3_0_csa_21_a => [:pp3_0_csa_21, :a]
  port :pp3_0_csa_21_b => [:pp3_0_csa_21, :b]
  port :pp3_0_csa_21_c => [:pp3_0_csa_21, :c]
  port :pp3_0_csa_21_d => [:pp3_0_csa_21, :d]
  port :pp3_0_csa_21_ki => [:pp3_0_csa_21, :ki]
  port [:pp3_0_csa_21, :ko] => :pp3_0_csa_21_ko
  port [:pp3_0_csa_21, :car] => :pp3_0_csa_21_car
  port [:pp3_0_csa_21, :sum] => :pp3_0_csa_21_sum
  port :vdd => [:pp3_0_csa_21, :vd]
  port :gnd => [:pp3_0_csa_21, :gd]

  instance :pp3_0_csa_20, TriCsa42
  port :pp3_0_csa_20_a => [:pp3_0_csa_20, :a]
  port :pp3_0_csa_20_b => [:pp3_0_csa_20, :b]
  port :pp3_0_csa_20_c => [:pp3_0_csa_20, :c]
  port :pp3_0_csa_20_d => [:pp3_0_csa_20, :d]
  port :pp3_0_csa_20_ki => [:pp3_0_csa_20, :ki]
  port [:pp3_0_csa_20, :ko] => :pp3_0_csa_20_ko
  port [:pp3_0_csa_20, :car] => :pp3_0_csa_20_car
  port [:pp3_0_csa_20, :sum] => :pp3_0_csa_20_sum
  port :vdd => [:pp3_0_csa_20, :vd]
  port :gnd => [:pp3_0_csa_20, :gd]

  instance :pp3_0_csa_19, TriCsa42
  port :pp3_0_csa_19_a => [:pp3_0_csa_19, :a]
  port :pp3_0_csa_19_b => [:pp3_0_csa_19, :b]
  port :pp3_0_csa_19_c => [:pp3_0_csa_19, :c]
  port :pp3_0_csa_19_d => [:pp3_0_csa_19, :d]
  port :pp3_0_csa_19_ki => [:pp3_0_csa_19, :ki]
  port [:pp3_0_csa_19, :ko] => :pp3_0_csa_19_ko
  port [:pp3_0_csa_19, :car] => :pp3_0_csa_19_car
  port [:pp3_0_csa_19, :sum] => :pp3_0_csa_19_sum
  port :vdd => [:pp3_0_csa_19, :vd]
  port :gnd => [:pp3_0_csa_19, :gd]

  instance :pp3_0_csa_18, TriCsa42
  port :pp3_0_csa_18_a => [:pp3_0_csa_18, :a]
  port :pp3_0_csa_18_b => [:pp3_0_csa_18, :b]
  port :pp3_0_csa_18_c => [:pp3_0_csa_18, :c]
  port :pp3_0_csa_18_d => [:pp3_0_csa_18, :d]
  port :pp3_0_csa_18_ki => [:pp3_0_csa_18, :ki]
  port [:pp3_0_csa_18, :ko] => :pp3_0_csa_18_ko
  port [:pp3_0_csa_18, :car] => :pp3_0_csa_18_car
  port [:pp3_0_csa_18, :sum] => :pp3_0_csa_18_sum
  port :vdd => [:pp3_0_csa_18, :vd]
  port :gnd => [:pp3_0_csa_18, :gd]

  instance :pp3_0_csa_17, TriCsa42
  port :pp3_0_csa_17_a => [:pp3_0_csa_17, :a]
  port :pp3_0_csa_17_b => [:pp3_0_csa_17, :b]
  port :pp3_0_csa_17_c => [:pp3_0_csa_17, :c]
  port :pp3_0_csa_17_d => [:pp3_0_csa_17, :d]
  port :pp3_0_csa_17_ki => [:pp3_0_csa_17, :ki]
  port [:pp3_0_csa_17, :ko] => :pp3_0_csa_17_ko
  port [:pp3_0_csa_17, :car] => :pp3_0_csa_17_car
  port [:pp3_0_csa_17, :sum] => :pp3_0_csa_17_sum
  port :vdd => [:pp3_0_csa_17, :vd]
  port :gnd => [:pp3_0_csa_17, :gd]

  instance :pp3_0_csa_16, TriCsa42
  port :pp3_0_csa_16_a => [:pp3_0_csa_16, :a]
  port :pp3_0_csa_16_b => [:pp3_0_csa_16, :b]
  port :pp3_0_csa_16_c => [:pp3_0_csa_16, :c]
  port :pp3_0_csa_16_d => [:pp3_0_csa_16, :d]
  port :pp3_0_csa_16_ki => [:pp3_0_csa_16, :ki]
  port [:pp3_0_csa_16, :ko] => :pp3_0_csa_16_ko
  port [:pp3_0_csa_16, :car] => :pp3_0_csa_16_car
  port [:pp3_0_csa_16, :sum] => :pp3_0_csa_16_sum
  port :vdd => [:pp3_0_csa_16, :vd]
  port :gnd => [:pp3_0_csa_16, :gd]

  instance :pp3_0_csa_15, TriCsa42
  port :pp3_0_csa_15_a => [:pp3_0_csa_15, :a]
  port :pp3_0_csa_15_b => [:pp3_0_csa_15, :b]
  port :pp3_0_csa_15_c => [:pp3_0_csa_15, :c]
  port :pp3_0_csa_15_d => [:pp3_0_csa_15, :d]
  port :pp3_0_csa_15_ki => [:pp3_0_csa_15, :ki]
  port [:pp3_0_csa_15, :ko] => :pp3_0_csa_15_ko
  port [:pp3_0_csa_15, :car] => :pp3_0_csa_15_car
  port [:pp3_0_csa_15, :sum] => :pp3_0_csa_15_sum
  port :vdd => [:pp3_0_csa_15, :vd]
  port :gnd => [:pp3_0_csa_15, :gd]

  instance :pp3_0_csa_14, TriCsa42
  port :pp3_0_csa_14_a => [:pp3_0_csa_14, :a]
  port :pp3_0_csa_14_b => [:pp3_0_csa_14, :b]
  port :pp3_0_csa_14_c => [:pp3_0_csa_14, :c]
  port :pp3_0_csa_14_d => [:pp3_0_csa_14, :d]
  port :pp3_0_csa_14_ki => [:pp3_0_csa_14, :ki]
  port [:pp3_0_csa_14, :ko] => :pp3_0_csa_14_ko
  port [:pp3_0_csa_14, :car] => :pp3_0_csa_14_car
  port [:pp3_0_csa_14, :sum] => :pp3_0_csa_14_sum
  port :vdd => [:pp3_0_csa_14, :vd]
  port :gnd => [:pp3_0_csa_14, :gd]

  instance :pp3_0_csa_13, TriCsa42
  port :pp3_0_csa_13_a => [:pp3_0_csa_13, :a]
  port :pp3_0_csa_13_b => [:pp3_0_csa_13, :b]
  port :pp3_0_csa_13_c => [:pp3_0_csa_13, :c]
  port :pp3_0_csa_13_d => [:pp3_0_csa_13, :d]
  port :pp3_0_csa_13_ki => [:pp3_0_csa_13, :ki]
  port [:pp3_0_csa_13, :ko] => :pp3_0_csa_13_ko
  port [:pp3_0_csa_13, :car] => :pp3_0_csa_13_car
  port [:pp3_0_csa_13, :sum] => :pp3_0_csa_13_sum
  port :vdd => [:pp3_0_csa_13, :vd]
  port :gnd => [:pp3_0_csa_13, :gd]

  instance :pp3_0_csa_12, TriCsa42
  port :pp3_0_csa_12_a => [:pp3_0_csa_12, :a]
  port :pp3_0_csa_12_b => [:pp3_0_csa_12, :b]
  port :pp3_0_csa_12_c => [:pp3_0_csa_12, :c]
  port :pp3_0_csa_12_d => [:pp3_0_csa_12, :d]
  port :pp3_0_csa_12_ki => [:pp3_0_csa_12, :ki]
  port [:pp3_0_csa_12, :ko] => :pp3_0_csa_12_ko
  port [:pp3_0_csa_12, :car] => :pp3_0_csa_12_car
  port [:pp3_0_csa_12, :sum] => :pp3_0_csa_12_sum
  port :vdd => [:pp3_0_csa_12, :vd]
  port :gnd => [:pp3_0_csa_12, :gd]

  instance :pp3_0_csa_11, TriCsa42
  port :pp3_0_csa_11_a => [:pp3_0_csa_11, :a]
  port :pp3_0_csa_11_b => [:pp3_0_csa_11, :b]
  port :pp3_0_csa_11_c => [:pp3_0_csa_11, :c]
  port :pp3_0_csa_11_d => [:pp3_0_csa_11, :d]
  port :pp3_0_csa_11_ki => [:pp3_0_csa_11, :ki]
  port [:pp3_0_csa_11, :ko] => :pp3_0_csa_11_ko
  port [:pp3_0_csa_11, :car] => :pp3_0_csa_11_car
  port [:pp3_0_csa_11, :sum] => :pp3_0_csa_11_sum
  port :vdd => [:pp3_0_csa_11, :vd]
  port :gnd => [:pp3_0_csa_11, :gd]

  instance :pp3_0_csa_10, TriCsa42
  port :pp3_0_csa_10_a => [:pp3_0_csa_10, :a]
  port :pp3_0_csa_10_b => [:pp3_0_csa_10, :b]
  port :pp3_0_csa_10_c => [:pp3_0_csa_10, :c]
  port :pp3_0_csa_10_d => [:pp3_0_csa_10, :d]
  port :pp3_0_csa_10_ki => [:pp3_0_csa_10, :ki]
  port [:pp3_0_csa_10, :ko] => :pp3_0_csa_10_ko
  port [:pp3_0_csa_10, :car] => :pp3_0_csa_10_car
  port [:pp3_0_csa_10, :sum] => :pp3_0_csa_10_sum
  port :vdd => [:pp3_0_csa_10, :vd]
  port :gnd => [:pp3_0_csa_10, :gd]

  instance :pp3_0_csa_9, TriCsa42
  port :pp3_0_csa_9_a => [:pp3_0_csa_9, :a]
  port :pp3_0_csa_9_b => [:pp3_0_csa_9, :b]
  port :pp3_0_csa_9_c => [:pp3_0_csa_9, :c]
  port :pp3_0_csa_9_d => [:pp3_0_csa_9, :d]
  port :pp3_0_csa_9_ki => [:pp3_0_csa_9, :ki]
  port [:pp3_0_csa_9, :ko] => :pp3_0_csa_9_ko
  port [:pp3_0_csa_9, :car] => :pp3_0_csa_9_car
  port [:pp3_0_csa_9, :sum] => :pp3_0_csa_9_sum
  port :vdd => [:pp3_0_csa_9, :vd]
  port :gnd => [:pp3_0_csa_9, :gd]

  instance :pp3_0_csa_8, TriCsa32
  port :pp3_0_csa_8_a => [:pp3_0_csa_8, :a]
  port :pp3_0_csa_8_b => [:pp3_0_csa_8, :b]
  port :pp3_0_csa_8_c => [:pp3_0_csa_8, :c]
  port [:pp3_0_csa_8, :car] => :pp3_0_csa_8_car
  port [:pp3_0_csa_8, :sum] => :pp3_0_csa_8_sum
  port :vdd => [:pp3_0_csa_8, :vd]
  port :gnd => [:pp3_0_csa_8, :gd]

  instance :pp3_0_csa_7, TriFuCsa22H2
  port :pp3_0_csa_7_a => [:pp3_0_csa_7, :a]
  port :pp3_0_csa_7_b => [:pp3_0_csa_7, :b]
  port [:pp3_0_csa_7, :car] => :pp3_0_csa_7_car
  port [:pp3_0_csa_7, :sum] => :pp3_0_csa_7_sum

  instance :pp3_0_csa_6, TriFuCsa22H2
  port :pp3_0_csa_6_a => [:pp3_0_csa_6, :a]
  port :pp3_0_csa_6_b => [:pp3_0_csa_6, :b]
  port [:pp3_0_csa_6, :car] => :pp3_0_csa_6_car
  port [:pp3_0_csa_6, :sum] => :pp3_0_csa_6_sum

  instance :pp3_0_csa_5, TriFuCsa22H2
  port :pp3_0_csa_5_a => [:pp3_0_csa_5, :a]
  port :pp3_0_csa_5_b => [:pp3_0_csa_5, :b]
  port [:pp3_0_csa_5, :car] => :pp3_0_csa_5_car
  port [:pp3_0_csa_5, :sum] => :pp3_0_csa_5_sum

  instance :pp3_0_csa_4, TriFuCsa22H2
  port :pp3_0_csa_4_a => [:pp3_0_csa_4, :a]
  port :pp3_0_csa_4_b => [:pp3_0_csa_4, :b]
  port [:pp3_0_csa_4, :car] => :pp3_0_csa_4_car
  port [:pp3_0_csa_4, :sum] => :pp3_0_csa_4_sum

  instance :pp3_0_csa_3, TriFuCsa22H2
  port :pp3_0_csa_3_a => [:pp3_0_csa_3, :a]
  port :pp3_0_csa_3_b => [:pp3_0_csa_3, :b]
  port [:pp3_0_csa_3, :car] => :pp3_0_csa_3_car
  port [:pp3_0_csa_3, :sum] => :pp3_0_csa_3_sum

  instance :pp3_0_csa_2, TriFuCsa22H2
  port :pp3_0_csa_2_a => [:pp3_0_csa_2, :a]
  port :pp3_0_csa_2_b => [:pp3_0_csa_2, :b]
  port [:pp3_0_csa_2, :car] => :pp3_0_csa_2_car
  port [:pp3_0_csa_2, :sum] => :pp3_0_csa_2_sum

  instance :pp3_0_csa_1, TriFuCsa22H2
  port :pp3_0_csa_1_a => [:pp3_0_csa_1, :a]
  port :pp3_0_csa_1_b => [:pp3_0_csa_1, :b]
  port [:pp3_0_csa_1, :car] => :pp3_0_csa_1_car
  port [:pp3_0_csa_1, :sum] => :pp3_0_csa_1_sum

  instance :pp3_0_csa_0, TriFuCsa22H2
  port :pp3_0_csa_0_a => [:pp3_0_csa_0, :a]
  port :pp3_0_csa_0_b => [:pp3_0_csa_0, :b]
  port [:pp3_0_csa_0, :car] => :pp3_0_car_unused
  port [:pp3_0_csa_0, :sum] => :pp3_0_csa_0_sum

  behavior do
    _unused_1 = ((((pp1_0_car_unused | pp2_0_car_unused) | pp3_0_car_unused) | lit(0, width: 1)) | lit(0, width: 1))
    _unused_2 = (((((_unused_1 | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1))
    _unused_3 = (((((_unused_2 | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1))
    _unused_4 = (((((_unused_3 | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1)) | bd0_s_neg)
    unused <= ((((_unused_4 | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1))
    sub_adj_msb_7x_b <= (~(bd7_s_neg & (bd7_s_x | bd7_s_x2)))
    sub_adj_msb_7x <= (~sub_adj_msb_7x_b)
    sub_adj_msb_7y <= (~sub_adj_msb_7x_b)
    z_b <= (~z)
    tbl_sum <= pp3_0_sum
    tbl_car <= pp3_0_car
    bd0_i0 <= lit(0, width: 1)
    bd0_i1 <= x[14]
    bd0_i2 <= x[13]
    bd1_i0 <= x[13]
    bd1_i1 <= x[12]
    bd1_i2 <= x[11]
    bd2_i0 <= x[11]
    bd2_i1 <= x[10]
    bd2_i2 <= x[9]
    bd3_i0 <= x[9]
    bd3_i1 <= x[8]
    bd3_i2 <= x[7]
    bd4_i0 <= x[7]
    bd4_i1 <= x[6]
    bd4_i2 <= x[5]
    bd5_i0 <= x[5]
    bd5_i1 <= x[4]
    bd5_i2 <= x[3]
    bd6_i0 <= x[3]
    bd6_i1 <= x[2]
    bd6_i2 <= x[1]
    bd7_i0 <= x[1]
    bd7_i1 <= x[0]
    bd7_i2 <= lit(0, width: 1)
    bm0_s_neg <= lit(0, width: 1)
    bm0_s_x <= bd0_s_x
    bm0_s_x2 <= bd0_s_x2
    bm1_s_neg <= bd1_s_neg
    bm1_s_x <= bd1_s_x
    bm1_s_x2 <= bd1_s_x2
    bm2_s_neg <= bd2_s_neg
    bm2_s_x <= bd2_s_x
    bm2_s_x2 <= bd2_s_x2
    bm3_s_neg <= bd3_s_neg
    bm3_s_x <= bd3_s_x
    bm3_s_x2 <= bd3_s_x2
    bm4_s_neg <= bd4_s_neg
    bm4_s_x <= bd4_s_x
    bm4_s_x2 <= bd4_s_x2
    bm5_s_neg <= bd5_s_neg
    bm5_s_x <= bd5_s_x
    bm5_s_x2 <= bd5_s_x2
    bm6_s_neg <= bd6_s_neg
    bm6_s_x <= bd6_s_x
    bm6_s_x2 <= bd6_s_x2
    bm7_s_neg <= bd7_s_neg
    bm7_s_x <= bd7_s_x
    bm7_s_x2 <= bd7_s_x2
    pp1_0_csa_20_a <= z_b[0]
    pp1_0_csa_20_b <= bm0_q[2]
    pp1_0_csa_20_c <= bm1_q[4]
    pp1_0_csa_19_a <= z_b[1]
    pp1_0_csa_19_b <= bm0_q[3]
    pp1_0_csa_19_c <= bm1_q[5]
    pp1_0_csa_18_a <= z_b[2]
    pp1_0_csa_18_b <= bm0_q[4]
    pp1_0_csa_18_c <= bm1_q[6]
    pp1_0_csa_17_a <= z_b[3]
    pp1_0_csa_17_b <= bm0_q[5]
    pp1_0_csa_17_c <= bm1_q[7]
    pp1_0_csa_16_a <= z_b[4]
    pp1_0_csa_16_b <= bm0_q[6]
    pp1_0_csa_16_c <= bm1_q[8]
    pp1_0_csa_15_a <= z_b[5]
    pp1_0_csa_15_b <= bm0_q[7]
    pp1_0_csa_15_c <= bm1_q[9]
    pp1_0_csa_14_a <= z_b[6]
    pp1_0_csa_14_b <= bm0_q[8]
    pp1_0_csa_14_c <= bm1_q[10]
    pp1_0_csa_13_a <= z_b[7]
    pp1_0_csa_13_b <= bm0_q[9]
    pp1_0_csa_13_c <= bm1_q[11]
    pp1_0_csa_12_a <= z_b[8]
    pp1_0_csa_12_b <= bm0_q[10]
    pp1_0_csa_12_c <= bm1_q[12]
    pp1_0_csa_11_a <= z_b[9]
    pp1_0_csa_11_b <= bm0_q[11]
    pp1_0_csa_11_c <= bm1_q[13]
    pp1_0_csa_10_a <= z_b[10]
    pp1_0_csa_10_b <= bm0_q[12]
    pp1_0_csa_10_c <= bm1_q[14]
    pp1_0_csa_9_a <= z_b[11]
    pp1_0_csa_9_b <= bm0_q[13]
    pp1_0_csa_9_c <= bm1_q[15]
    pp1_0_csa_8_a <= z_b[12]
    pp1_0_csa_8_b <= bm0_q[14]
    pp1_0_csa_8_c <= bm1_q[16]
    pp1_0_csa_7_a <= z_b[13]
    pp1_0_csa_7_b <= bm0_q[15]
    pp1_0_csa_7_c <= pp0_1_19_19
    pp1_0_csa_6_a <= z_b[14]
    pp1_0_csa_6_b <= bm0_q[16]
    pp1_0_csa_6_c <= lit(1, width: 1)
    pp1_0_csa_5_a <= z_b[15]
    pp1_0_csa_5_b <= lit(1, width: 1)
    pp1_0_csa_4_a <= z_b[16]
    pp1_0_csa_4_b <= lit(1, width: 1)
    pp1_0_csa_3_a <= z_b[17]
    pp1_0_csa_3_b <= lit(1, width: 1)
    pp1_0_csa_2_a <= z_b[18]
    pp1_0_csa_2_b <= lit(1, width: 1)
    pp1_0_csa_1_a <= z_b[19]
    pp1_0_csa_1_b <= lit(1, width: 1)
    pp1_0_csa_0_a <= z_b[20]
    pp1_0_csa_0_b <= lit(1, width: 1)
    pp1_1_csa_28_a <= pp0_2_0_0
    pp1_1_csa_28_b <= bm3_q[0]
    pp1_1_csa_28_c <= bm4_q[2]
    pp1_1_csa_27_a <= bm3_q[1]
    pp1_1_csa_27_b <= bm4_q[3]
    pp1_1_csa_26_a <= bm2_q[0]
    pp1_1_csa_26_b <= bm3_q[2]
    pp1_1_csa_26_c <= bm4_q[4]
    pp1_1_csa_25_a <= bm2_q[1]
    pp1_1_csa_25_b <= bm3_q[3]
    pp1_1_csa_25_c <= bm4_q[5]
    pp1_1_csa_24_a <= bm2_q[2]
    pp1_1_csa_24_b <= bm3_q[4]
    pp1_1_csa_24_c <= bm4_q[6]
    pp1_1_csa_23_a <= bm2_q[3]
    pp1_1_csa_23_b <= bm3_q[5]
    pp1_1_csa_23_c <= bm4_q[7]
    pp1_1_csa_22_a <= bm2_q[4]
    pp1_1_csa_22_b <= bm3_q[6]
    pp1_1_csa_22_c <= bm4_q[8]
    pp1_1_csa_21_a <= bm2_q[5]
    pp1_1_csa_21_b <= bm3_q[7]
    pp1_1_csa_21_c <= bm4_q[9]
    pp1_1_csa_20_a <= bm2_q[6]
    pp1_1_csa_20_b <= bm3_q[8]
    pp1_1_csa_20_c <= bm4_q[10]
    pp1_1_csa_19_a <= bm2_q[7]
    pp1_1_csa_19_b <= bm3_q[9]
    pp1_1_csa_19_c <= bm4_q[11]
    pp1_1_csa_18_a <= bm2_q[8]
    pp1_1_csa_18_b <= bm3_q[10]
    pp1_1_csa_18_c <= bm4_q[12]
    pp1_1_csa_17_a <= bm2_q[9]
    pp1_1_csa_17_b <= bm3_q[11]
    pp1_1_csa_17_c <= bm4_q[13]
    pp1_1_csa_16_a <= bm2_q[10]
    pp1_1_csa_16_b <= bm3_q[12]
    pp1_1_csa_16_c <= bm4_q[14]
    pp1_1_csa_15_a <= bm2_q[11]
    pp1_1_csa_15_b <= bm3_q[13]
    pp1_1_csa_15_c <= bm4_q[15]
    pp1_1_csa_14_a <= bm2_q[12]
    pp1_1_csa_14_b <= bm3_q[14]
    pp1_1_csa_14_c <= bm4_q[16]
    pp1_1_csa_13_a <= bm2_q[13]
    pp1_1_csa_13_b <= bm3_q[15]
    pp1_1_csa_13_c <= pp0_4_19_19
    pp1_1_csa_12_a <= bm2_q[14]
    pp1_1_csa_12_b <= bm3_q[16]
    pp1_1_csa_12_c <= lit(1, width: 1)
    pp1_1_csa_11_a <= bm2_q[15]
    pp1_1_csa_11_b <= pp0_3_19_19
    pp1_1_csa_10_a <= bm2_q[16]
    pp1_1_csa_10_b <= lit(1, width: 1)
    pp1_2_csa_34_a <= pp0_5_0_0
    pp1_2_csa_34_b <= bm6_q[0]
    pp1_2_csa_34_c <= bm7_q[2]
    pp1_2_csa_33_a <= bm6_q[1]
    pp1_2_csa_33_b <= bm7_q[3]
    pp1_2_csa_32_a <= bm5_q[0]
    pp1_2_csa_32_b <= bm6_q[2]
    pp1_2_csa_32_c <= bm7_q[4]
    pp1_2_csa_31_a <= bm5_q[1]
    pp1_2_csa_31_b <= bm6_q[3]
    pp1_2_csa_31_c <= bm7_q[5]
    pp1_2_csa_30_a <= bm5_q[2]
    pp1_2_csa_30_b <= bm6_q[4]
    pp1_2_csa_30_c <= bm7_q[6]
    pp1_2_csa_29_a <= bm5_q[3]
    pp1_2_csa_29_b <= bm6_q[5]
    pp1_2_csa_29_c <= bm7_q[7]
    pp1_2_csa_28_a <= bm5_q[4]
    pp1_2_csa_28_b <= bm6_q[6]
    pp1_2_csa_28_c <= bm7_q[8]
    pp1_2_csa_27_a <= bm5_q[5]
    pp1_2_csa_27_b <= bm6_q[7]
    pp1_2_csa_27_c <= bm7_q[9]
    pp1_2_csa_26_a <= bm5_q[6]
    pp1_2_csa_26_b <= bm6_q[8]
    pp1_2_csa_26_c <= bm7_q[10]
    pp1_2_csa_25_a <= bm5_q[7]
    pp1_2_csa_25_b <= bm6_q[9]
    pp1_2_csa_25_c <= bm7_q[11]
    pp1_2_csa_24_a <= bm5_q[8]
    pp1_2_csa_24_b <= bm6_q[10]
    pp1_2_csa_24_c <= bm7_q[12]
    pp1_2_csa_23_a <= bm5_q[9]
    pp1_2_csa_23_b <= bm6_q[11]
    pp1_2_csa_23_c <= bm7_q[13]
    pp1_2_csa_22_a <= bm5_q[10]
    pp1_2_csa_22_b <= bm6_q[12]
    pp1_2_csa_22_c <= bm7_q[14]
    pp1_2_csa_21_a <= bm5_q[11]
    pp1_2_csa_21_b <= bm6_q[13]
    pp1_2_csa_21_c <= bm7_q[15]
    pp1_2_csa_20_a <= bm5_q[12]
    pp1_2_csa_20_b <= bm6_q[14]
    pp1_2_csa_20_c <= bm7_q[16]
    pp1_2_csa_19_a <= bm5_q[13]
    pp1_2_csa_19_b <= bm6_q[15]
    pp1_2_csa_19_c <= sub_adj_msb_7y
    pp1_2_csa_18_a <= bm5_q[14]
    pp1_2_csa_18_b <= bm6_q[16]
    pp1_2_csa_18_c <= sub_adj_msb_7x
    pp1_2_csa_17_a <= bm5_q[15]
    pp1_2_csa_17_b <= pp0_6_19_19
    pp1_2_csa_17_c <= pp0_7_19_19
    pp1_2_csa_16_a <= bm5_q[16]
    pp1_2_csa_16_b <= lit(1, width: 1)
    pp2_0_csa_24_a <= pp1_0_sum_2_2
    pp2_0_csa_24_b <= pp1_0_car_0_0
    pp2_0_csa_24_c <= pp1_1_csa_24_sum
    pp2_0_csa_23_a <= pp1_0_sum_3_3
    pp2_0_csa_23_b <= pp1_1_csa_23_sum
    pp2_0_csa_22_a <= pp1_0_sum_4_4
    pp2_0_csa_22_b <= pp1_0_car_2_2
    pp2_0_csa_22_c <= pp1_1_csa_22_sum
    pp2_0_csa_21_a <= pp1_0_sum_5_5
    pp2_0_csa_21_b <= pp1_0_car_3_3
    pp2_0_csa_21_c <= pp1_1_csa_21_sum
    pp2_0_csa_20_a <= pp1_0_csa_20_sum
    pp2_0_csa_20_b <= lit(0, width: 1)
    pp2_0_csa_20_c <= pp1_1_csa_20_sum
    pp2_0_csa_19_a <= pp1_0_csa_19_sum
    pp2_0_csa_19_b <= pp1_0_csa_20_car
    pp2_0_csa_19_c <= pp1_1_csa_19_sum
    pp2_0_csa_18_a <= pp1_0_csa_18_sum
    pp2_0_csa_18_b <= pp1_0_csa_19_car
    pp2_0_csa_18_c <= pp1_1_csa_18_sum
    pp2_0_csa_17_a <= pp1_0_csa_17_sum
    pp2_0_csa_17_b <= pp1_0_csa_18_car
    pp2_0_csa_17_c <= pp1_1_csa_17_sum
    pp2_0_csa_16_a <= pp1_0_csa_16_sum
    pp2_0_csa_16_b <= pp1_0_csa_17_car
    pp2_0_csa_16_c <= pp1_1_csa_16_sum
    pp2_0_csa_15_a <= pp1_0_csa_15_sum
    pp2_0_csa_15_b <= pp1_0_csa_16_car
    pp2_0_csa_15_c <= pp1_1_csa_15_sum
    pp2_0_csa_14_a <= pp1_0_csa_14_sum
    pp2_0_csa_14_b <= pp1_0_csa_15_car
    pp2_0_csa_14_c <= pp1_1_csa_14_sum
    pp2_0_csa_13_a <= pp1_0_csa_13_sum
    pp2_0_csa_13_b <= pp1_0_csa_14_car
    pp2_0_csa_13_c <= pp1_1_csa_13_sum
    pp2_0_csa_12_a <= pp1_0_csa_12_sum
    pp2_0_csa_12_b <= pp1_0_csa_13_car
    pp2_0_csa_12_c <= pp1_1_csa_12_sum
    pp2_0_csa_11_a <= pp1_0_csa_11_sum
    pp2_0_csa_11_b <= pp1_0_csa_12_car
    pp2_0_csa_11_c <= pp1_1_csa_11_sum
    pp2_0_csa_10_a <= pp1_0_csa_10_sum
    pp2_0_csa_10_b <= pp1_0_csa_11_car
    pp2_0_csa_10_c <= pp1_1_csa_10_sum
    pp2_0_csa_9_a <= pp1_0_csa_9_sum
    pp2_0_csa_9_b <= pp1_0_csa_10_car
    pp2_0_csa_9_c <= pp1_1_sum_23_23
    pp2_0_csa_8_a <= pp1_0_csa_8_sum
    pp2_0_csa_8_b <= pp1_0_csa_9_car
    pp2_0_csa_8_c <= pp1_1_sum_24_24
    pp2_0_csa_7_a <= pp1_0_csa_7_sum
    pp2_0_csa_7_b <= pp1_0_csa_8_car
    pp2_0_csa_6_a <= pp1_0_csa_6_sum
    pp2_0_csa_6_b <= pp1_0_csa_7_car
    pp2_0_csa_5_a <= pp1_0_csa_5_sum
    pp2_0_csa_5_b <= pp1_0_csa_6_car
    pp2_0_csa_4_a <= pp1_0_csa_4_sum
    pp2_0_csa_4_b <= pp1_0_csa_5_car
    pp2_0_csa_3_a <= pp1_0_csa_3_sum
    pp2_0_csa_3_b <= pp1_0_csa_4_car
    pp2_0_csa_2_a <= pp1_0_csa_2_sum
    pp2_0_csa_2_b <= pp1_0_csa_3_car
    pp2_0_csa_1_a <= pp1_0_csa_1_sum
    pp2_0_csa_1_b <= pp1_0_csa_2_car
    pp2_0_csa_0_a <= pp1_0_csa_0_sum
    pp2_0_csa_0_b <= pp1_0_csa_1_car
    pp2_1_csa_30_a <= pp1_1_car_0_0
    pp2_1_csa_30_b <= pp1_2_csa_30_sum
    pp2_1_csa_30_c <= pp1_2_csa_31_car
    pp2_1_csa_29_a <= pp1_2_csa_29_sum
    pp2_1_csa_29_b <= pp1_2_csa_30_car
    pp2_1_csa_28_a <= pp1_2_csa_28_sum
    pp2_1_csa_28_b <= pp1_2_csa_29_car
    pp2_1_csa_27_a <= pp1_1_csa_28_car
    pp2_1_csa_27_b <= pp1_2_csa_27_sum
    pp2_1_csa_27_c <= pp1_2_csa_28_car
    pp2_1_csa_26_a <= pp1_1_csa_27_car
    pp2_1_csa_26_b <= pp1_2_csa_26_sum
    pp2_1_csa_26_c <= pp1_2_csa_27_car
    pp2_1_csa_25_a <= pp1_1_csa_26_car
    pp2_1_csa_25_b <= pp1_2_csa_25_sum
    pp2_1_csa_25_c <= pp1_2_csa_26_car
    pp2_1_csa_24_a <= pp1_1_csa_25_car
    pp2_1_csa_24_b <= pp1_2_csa_24_sum
    pp2_1_csa_24_c <= pp1_2_csa_25_car
    pp2_1_csa_23_a <= pp1_1_csa_24_car
    pp2_1_csa_23_b <= pp1_2_csa_23_sum
    pp2_1_csa_23_c <= pp1_2_csa_24_car
    pp2_1_csa_22_a <= pp1_1_csa_23_car
    pp2_1_csa_22_b <= pp1_2_csa_22_sum
    pp2_1_csa_22_c <= pp1_2_csa_23_car
    pp2_1_csa_21_a <= pp1_1_csa_22_car
    pp2_1_csa_21_b <= pp1_2_csa_21_sum
    pp2_1_csa_21_c <= pp1_2_csa_22_car
    pp2_1_csa_20_a <= pp1_1_csa_21_car
    pp2_1_csa_20_b <= pp1_2_csa_20_sum
    pp2_1_csa_20_c <= pp1_2_csa_21_car
    pp2_1_csa_19_a <= pp1_1_csa_20_car
    pp2_1_csa_19_b <= pp1_2_csa_19_sum
    pp2_1_csa_19_c <= pp1_2_csa_20_car
    pp2_1_csa_18_a <= pp1_1_csa_19_car
    pp2_1_csa_18_b <= pp1_2_csa_18_sum
    pp2_1_csa_18_c <= pp1_2_csa_19_car
    pp2_1_csa_17_a <= pp1_1_csa_18_car
    pp2_1_csa_17_b <= pp1_2_csa_17_sum
    pp2_1_csa_17_c <= pp1_2_csa_18_car
    pp2_1_csa_16_a <= pp1_1_csa_17_car
    pp2_1_csa_16_b <= pp1_2_csa_16_sum
    pp2_1_csa_16_c <= pp1_2_csa_17_car
    pp2_1_csa_15_a <= pp1_1_csa_16_car
    pp2_1_csa_15_b <= pp1_2_sum_21_21
    pp2_1_csa_15_c <= pp1_2_csa_16_car
    pp2_1_csa_14_a <= pp1_1_csa_15_car
    pp2_1_csa_14_b <= pp1_2_sum_22_22
    pp3_0_csa_36_a <= pp2_1_sum_0_0
    pp3_0_csa_36_b <= pp2_1_car_0_0
    pp3_0_csa_32_a <= pp2_0_sum_0_0
    pp3_0_csa_32_b <= pp2_1_sum_4_4
    pp3_0_csa_32_c <= pp2_1_car_4_4
    pp3_0_csa_31_a <= pp2_1_sum_5_5
    pp3_0_csa_31_b <= pp2_1_car_5_5
    pp3_0_csa_30_a <= pp2_0_sum_2_2
    pp3_0_csa_30_b <= pp2_1_csa_30_sum
    pp3_0_csa_29_a <= pp2_0_sum_3_3
    pp3_0_csa_29_b <= pp2_1_csa_29_sum
    pp3_0_csa_29_c <= pp2_1_csa_30_car
    pp3_0_csa_28_a <= pp2_0_sum_4_4
    pp3_0_csa_28_b <= pp2_1_csa_28_sum
    pp3_0_csa_28_c <= pp2_1_csa_29_car
    pp3_0_csa_27_a <= pp2_0_sum_5_5
    pp3_0_csa_27_b <= pp2_1_csa_27_sum
    pp3_0_csa_27_c <= pp2_1_csa_28_car
    pp3_0_csa_26_a <= pp2_0_sum_6_6
    pp3_0_csa_26_b <= pp2_0_car_0_0
    pp3_0_csa_26_c <= pp2_1_csa_26_sum
    pp3_0_csa_26_d <= pp2_1_csa_27_car
    pp3_0_csa_26_ki <= lit(0, width: 1)
    pp3_0_csa_25_a <= pp2_0_sum_7_7
    pp3_0_csa_25_b <= lit(0, width: 1)
    pp3_0_csa_25_c <= pp2_1_csa_25_sum
    pp3_0_csa_25_d <= pp2_1_csa_26_car
    pp3_0_csa_25_ki <= pp3_0_csa_26_ko
    pp3_0_csa_24_a <= pp2_0_csa_24_sum
    pp3_0_csa_24_b <= lit(0, width: 1)
    pp3_0_csa_24_c <= pp2_1_csa_24_sum
    pp3_0_csa_24_d <= pp2_1_csa_25_car
    pp3_0_csa_24_ki <= pp3_0_csa_25_ko
    pp3_0_csa_23_a <= pp2_0_csa_23_sum
    pp3_0_csa_23_b <= pp2_0_csa_24_car
    pp3_0_csa_23_c <= pp2_1_csa_23_sum
    pp3_0_csa_23_d <= pp2_1_csa_24_car
    pp3_0_csa_23_ki <= pp3_0_csa_24_ko
    pp3_0_csa_22_a <= pp2_0_csa_22_sum
    pp3_0_csa_22_b <= pp2_0_csa_23_car
    pp3_0_csa_22_c <= pp2_1_csa_22_sum
    pp3_0_csa_22_d <= pp2_1_csa_23_car
    pp3_0_csa_22_ki <= pp3_0_csa_23_ko
    pp3_0_csa_21_a <= pp2_0_csa_21_sum
    pp3_0_csa_21_b <= pp2_0_csa_22_car
    pp3_0_csa_21_c <= pp2_1_csa_21_sum
    pp3_0_csa_21_d <= pp2_1_csa_22_car
    pp3_0_csa_21_ki <= pp3_0_csa_22_ko
    pp3_0_csa_20_a <= pp2_0_csa_20_sum
    pp3_0_csa_20_b <= pp2_0_csa_21_car
    pp3_0_csa_20_c <= pp2_1_csa_20_sum
    pp3_0_csa_20_d <= pp2_1_csa_21_car
    pp3_0_csa_20_ki <= pp3_0_csa_21_ko
    pp3_0_csa_19_a <= pp2_0_csa_19_sum
    pp3_0_csa_19_b <= pp2_0_csa_20_car
    pp3_0_csa_19_c <= pp2_1_csa_19_sum
    pp3_0_csa_19_d <= pp2_1_csa_20_car
    pp3_0_csa_19_ki <= pp3_0_csa_20_ko
    pp3_0_csa_18_a <= pp2_0_csa_18_sum
    pp3_0_csa_18_b <= pp2_0_csa_19_car
    pp3_0_csa_18_c <= pp2_1_csa_18_sum
    pp3_0_csa_18_d <= pp2_1_csa_19_car
    pp3_0_csa_18_ki <= pp3_0_csa_19_ko
    pp3_0_csa_17_a <= pp2_0_csa_17_sum
    pp3_0_csa_17_b <= pp2_0_csa_18_car
    pp3_0_csa_17_c <= pp2_1_csa_17_sum
    pp3_0_csa_17_d <= pp2_1_csa_18_car
    pp3_0_csa_17_ki <= pp3_0_csa_18_ko
    pp3_0_csa_16_a <= pp2_0_csa_16_sum
    pp3_0_csa_16_b <= pp2_0_csa_17_car
    pp3_0_csa_16_c <= pp2_1_csa_16_sum
    pp3_0_csa_16_d <= pp2_1_csa_17_car
    pp3_0_csa_16_ki <= pp3_0_csa_17_ko
    pp3_0_csa_15_a <= pp2_0_csa_15_sum
    pp3_0_csa_15_b <= pp2_0_csa_16_car
    pp3_0_csa_15_c <= pp2_1_csa_15_sum
    pp3_0_csa_15_d <= pp2_1_csa_16_car
    pp3_0_csa_15_ki <= pp3_0_csa_16_ko
    pp3_0_csa_14_a <= pp2_0_csa_14_sum
    pp3_0_csa_14_b <= pp2_0_csa_15_car
    pp3_0_csa_14_c <= pp2_1_csa_14_sum
    pp3_0_csa_14_d <= pp2_1_csa_15_car
    pp3_0_csa_14_ki <= pp3_0_csa_15_ko
    pp3_0_csa_13_a <= pp2_0_csa_13_sum
    pp3_0_csa_13_b <= pp2_0_csa_14_car
    pp3_0_csa_13_c <= pp2_1_sum_23_23
    pp3_0_csa_13_d <= pp2_1_csa_14_car
    pp3_0_csa_13_ki <= pp3_0_csa_14_ko
    pp3_0_csa_12_a <= pp2_0_csa_12_sum
    pp3_0_csa_12_b <= pp2_0_csa_13_car
    pp3_0_csa_12_c <= pp2_1_sum_24_24
    pp3_0_csa_12_d <= lit(0, width: 1)
    pp3_0_csa_12_ki <= pp3_0_csa_13_ko
    pp3_0_csa_11_a <= pp2_0_csa_11_sum
    pp3_0_csa_11_b <= pp2_0_csa_12_car
    pp3_0_csa_11_c <= pp2_1_sum_25_25
    pp3_0_csa_11_d <= lit(0, width: 1)
    pp3_0_csa_11_ki <= pp3_0_csa_12_ko
    pp3_0_csa_10_a <= pp2_0_csa_10_sum
    pp3_0_csa_10_b <= pp2_0_csa_11_car
    pp3_0_csa_10_c <= pp2_1_sum_26_26
    pp3_0_csa_10_d <= lit(0, width: 1)
    pp3_0_csa_10_ki <= pp3_0_csa_11_ko
    pp3_0_csa_9_a <= pp2_0_csa_9_sum
    pp3_0_csa_9_b <= pp2_0_csa_10_car
    pp3_0_csa_9_c <= pp2_1_sum_27_27
    pp3_0_csa_9_d <= lit(0, width: 1)
    pp3_0_csa_9_ki <= pp3_0_csa_10_ko
    pp3_0_csa_8_a <= pp2_0_csa_8_sum
    pp3_0_csa_8_b <= pp2_0_csa_9_car
    pp3_0_csa_8_c <= pp3_0_csa_9_ko
    pp3_0_csa_7_a <= pp2_0_csa_7_sum
    pp3_0_csa_7_b <= pp2_0_csa_8_car
    pp3_0_csa_6_a <= pp2_0_csa_6_sum
    pp3_0_csa_6_b <= pp2_0_csa_7_car
    pp3_0_csa_5_a <= pp2_0_csa_5_sum
    pp3_0_csa_5_b <= pp2_0_csa_6_car
    pp3_0_csa_4_a <= pp2_0_csa_4_sum
    pp3_0_csa_4_b <= pp2_0_csa_5_car
    pp3_0_csa_3_a <= pp2_0_csa_3_sum
    pp3_0_csa_3_b <= pp2_0_csa_4_car
    pp3_0_csa_2_a <= pp2_0_csa_2_sum
    pp3_0_csa_2_b <= pp2_0_csa_3_car
    pp3_0_csa_1_a <= pp2_0_csa_1_sum
    pp3_0_csa_1_b <= pp2_0_csa_2_car
    pp3_0_csa_0_a <= pp2_0_csa_0_sum
    pp3_0_csa_0_b <= pp2_0_csa_1_car
    sub_adj_lsb_b_0_0 <= (~(bd7_s_neg & (bd7_s_x | bd7_s_x2)))
    sub_adj_lsb_b_1_1 <= (~(bd6_s_neg & (bd6_s_x | bd6_s_x2)))
    sub_adj_lsb_b_2_2 <= (~(bd5_s_neg & (bd5_s_x | bd5_s_x2)))
    sub_adj_lsb_b_3_3 <= (~(bd4_s_neg & (bd4_s_x | bd4_s_x2)))
    sub_adj_lsb_b_4_4 <= (~(bd3_s_neg & (bd3_s_x | bd3_s_x2)))
    sub_adj_lsb_b_5_5 <= (~(bd2_s_neg & (bd2_s_x | bd2_s_x2)))
    sub_adj_lsb_b_6_6 <= (~(bd1_s_neg & (bd1_s_x | bd1_s_x2)))
    sub_adj_lsb_b <= cat(
      sub_adj_lsb_b_6_6, sub_adj_lsb_b_5_5, sub_adj_lsb_b_4_4, sub_adj_lsb_b_3_3, sub_adj_lsb_b_2_2,
      sub_adj_lsb_b_1_1, sub_adj_lsb_b_0_0
    )
    sub_adj_lsb_0_0 <= (~sub_adj_lsb_b_0_0)
    sub_adj_lsb_1_1 <= (~sub_adj_lsb_b_1_1)
    sub_adj_lsb_2_2 <= (~sub_adj_lsb_b_2_2)
    sub_adj_lsb_3_3 <= (~sub_adj_lsb_b_3_3)
    sub_adj_lsb_4_4 <= (~sub_adj_lsb_b_4_4)
    sub_adj_lsb_5_5 <= (~sub_adj_lsb_b_5_5)
    sub_adj_lsb_6_6 <= (~sub_adj_lsb_b_6_6)
    sub_adj_lsb <= cat(
      sub_adj_lsb_6_6, sub_adj_lsb_5_5, sub_adj_lsb_4_4, sub_adj_lsb_3_3, sub_adj_lsb_2_2,
      sub_adj_lsb_1_1, sub_adj_lsb_0_0
    )
    sub_adj_msb_b_0_0 <= (~(bd7_s_neg & (bd7_s_x | bd7_s_x2)))
    sub_adj_msb_b_1_1 <= (~(bd6_s_neg & (bd6_s_x | bd6_s_x2)))
    sub_adj_msb_b_2_2 <= (~(bd5_s_neg & (bd5_s_x | bd5_s_x2)))
    sub_adj_msb_b_3_3 <= (~(bd4_s_neg & (bd4_s_x | bd4_s_x2)))
    sub_adj_msb_b_4_4 <= (~(bd3_s_neg & (bd3_s_x | bd3_s_x2)))
    sub_adj_msb_b_5_5 <= (~(bd2_s_neg & (bd2_s_x | bd2_s_x2)))
    sub_adj_msb_b_6_6 <= (~(bd1_s_neg & (bd1_s_x | bd1_s_x2)))
    sub_adj_msb_b <= cat(
      sub_adj_msb_b_6_6, sub_adj_msb_b_5_5, sub_adj_msb_b_4_4, sub_adj_msb_b_3_3, sub_adj_msb_b_2_2,
      sub_adj_msb_b_1_1, sub_adj_msb_b_0_0
    )
    pp0_0_0_0 <= sub_adj_lsb_6_6
    pp0_0 <= cat(bm0_q, lit(0, width: 1), pp0_0_0_0)
    pp0_1_0_0 <= sub_adj_lsb_5_5
    pp0_1_19_19 <= sub_adj_msb_b_6_6
    pp0_1 <= cat(lit(1, width: 1), pp0_1_19_19, bm1_q, lit(0, width: 1), pp0_1_0_0)
    pp0_2_0_0 <= sub_adj_lsb_4_4
    pp0_2_19_19 <= sub_adj_msb_b_5_5
    pp0_2 <= cat(lit(1, width: 1), pp0_2_19_19, bm2_q, lit(0, width: 1), pp0_2_0_0)
    pp0_3_0_0 <= sub_adj_lsb_3_3
    pp0_3_19_19 <= sub_adj_msb_b_4_4
    pp0_3 <= cat(lit(1, width: 1), pp0_3_19_19, bm3_q, lit(0, width: 1), pp0_3_0_0)
    pp0_4_0_0 <= sub_adj_lsb_2_2
    pp0_4_19_19 <= sub_adj_msb_b_3_3
    pp0_4 <= cat(lit(1, width: 1), pp0_4_19_19, bm4_q, lit(0, width: 1), pp0_4_0_0)
    pp0_5_0_0 <= sub_adj_lsb_1_1
    pp0_5_19_19 <= sub_adj_msb_b_2_2
    pp0_5 <= cat(lit(1, width: 1), pp0_5_19_19, bm5_q, lit(0, width: 1), pp0_5_0_0)
    pp0_6_0_0 <= sub_adj_lsb_0_0
    pp0_6_19_19 <= sub_adj_msb_b_1_1
    pp0_6 <= cat(lit(1, width: 1), pp0_6_19_19, bm6_q, lit(0, width: 1), pp0_6_0_0)
    pp0_7_19_19 <= sub_adj_msb_b_0_0
    pp0_7 <= cat(pp0_7_19_19, sub_adj_msb_7x, sub_adj_msb_7y, bm7_q)
    pp1_0_sum_0_0 <= pp0_1_0_0
    pp1_0_sum_2_2 <= pp0_0_0_0
    pp1_0_sum_3_3 <= bm1_q[1]
    pp1_0_sum_4_4 <= bm0_q[0]
    pp1_0_sum_5_5 <= bm0_q[1]
    pp1_0_sum <= cat(
      pp1_0_csa_0_sum, pp1_0_csa_1_sum, pp1_0_csa_2_sum, pp1_0_csa_3_sum, pp1_0_csa_4_sum,
      pp1_0_csa_5_sum, pp1_0_csa_6_sum, pp1_0_csa_7_sum, pp1_0_csa_8_sum, pp1_0_csa_9_sum,
      pp1_0_csa_10_sum, pp1_0_csa_11_sum, pp1_0_csa_12_sum, pp1_0_csa_13_sum, pp1_0_csa_14_sum,
      pp1_0_csa_15_sum, pp1_0_csa_16_sum, pp1_0_csa_17_sum, pp1_0_csa_18_sum, pp1_0_csa_19_sum,
      pp1_0_csa_20_sum, pp1_0_sum_5_5, pp1_0_sum_4_4, pp1_0_sum_3_3, pp1_0_sum_2_2, lit(0, width: 1),
      pp1_0_sum_0_0
    )
    pp1_0_car_0_0 <= bm1_q[0]
    pp1_0_car_2_2 <= bm1_q[2]
    pp1_0_car_3_3 <= bm1_q[3]
    pp1_0_car <= cat(
      pp1_0_csa_1_car, pp1_0_csa_2_car, pp1_0_csa_3_car, pp1_0_csa_4_car, pp1_0_csa_5_car,
      pp1_0_csa_6_car, pp1_0_csa_7_car, pp1_0_csa_8_car, pp1_0_csa_9_car, pp1_0_csa_10_car,
      pp1_0_csa_11_car, pp1_0_csa_12_car, pp1_0_csa_13_car, pp1_0_csa_14_car, pp1_0_csa_15_car,
      pp1_0_csa_16_car, pp1_0_csa_17_car, pp1_0_csa_18_car, pp1_0_csa_19_car, pp1_0_csa_20_car,
      lit(0, width: 1), pp1_0_car_3_3, pp1_0_car_2_2, lit(0, width: 1), pp1_0_car_0_0
    )
    pp1_1_sum_0_0 <= pp0_4_0_0
    pp1_1_sum_2_2 <= pp0_3_0_0
    pp1_1_sum_3_3 <= bm4_q[1]
    pp1_1_sum_23_23 <= pp0_2_19_19
    pp1_1_sum_24_24 <= lit(1, width: 1)
    pp1_1_sum <= cat(
      pp1_1_sum_24_24, pp1_1_sum_23_23, pp1_1_csa_10_sum, pp1_1_csa_11_sum, pp1_1_csa_12_sum,
      pp1_1_csa_13_sum, pp1_1_csa_14_sum, pp1_1_csa_15_sum, pp1_1_csa_16_sum, pp1_1_csa_17_sum,
      pp1_1_csa_18_sum, pp1_1_csa_19_sum, pp1_1_csa_20_sum, pp1_1_csa_21_sum, pp1_1_csa_22_sum,
      pp1_1_csa_23_sum, pp1_1_csa_24_sum, pp1_1_csa_25_sum, pp1_1_csa_26_sum, pp1_1_csa_27_sum,
      pp1_1_csa_28_sum, pp1_1_sum_3_3, pp1_1_sum_2_2, lit(0, width: 1), pp1_1_sum_0_0
    )
    pp1_1_car_0_0 <= bm4_q[0]
    pp1_1_car <= cat(
      pp1_1_csa_10_car, pp1_1_csa_11_car, pp1_1_csa_12_car, pp1_1_csa_13_car, pp1_1_csa_14_car,
      pp1_1_csa_15_car, pp1_1_csa_16_car, pp1_1_csa_17_car, pp1_1_csa_18_car, pp1_1_csa_19_car,
      pp1_1_csa_20_car, pp1_1_csa_21_car, pp1_1_csa_22_car, pp1_1_csa_23_car, pp1_1_csa_24_car,
      pp1_1_csa_25_car, pp1_1_csa_26_car, pp1_1_csa_27_car, pp1_1_csa_28_car, lit(0, width: 1),
      lit(0, width: 1), pp1_1_car_0_0
    )
    pp1_2_sum_0_0 <= pp0_6_0_0
    pp1_2_sum_1_1 <= bm7_q[1]
    pp1_2_sum_21_21 <= pp0_5_19_19
    pp1_2_sum_22_22 <= lit(1, width: 1)
    pp1_2_sum <= cat(
      pp1_2_sum_22_22, pp1_2_sum_21_21, pp1_2_csa_16_sum, pp1_2_csa_17_sum, pp1_2_csa_18_sum,
      pp1_2_csa_19_sum, pp1_2_csa_20_sum, pp1_2_csa_21_sum, pp1_2_csa_22_sum, pp1_2_csa_23_sum,
      pp1_2_csa_24_sum, pp1_2_csa_25_sum, pp1_2_csa_26_sum, pp1_2_csa_27_sum, pp1_2_csa_28_sum,
      pp1_2_csa_29_sum, pp1_2_csa_30_sum, pp1_2_csa_31_sum, pp1_2_csa_32_sum, pp1_2_csa_33_sum,
      pp1_2_csa_34_sum, pp1_2_sum_1_1, pp1_2_sum_0_0
    )
    pp1_2_car_0_0 <= bm7_q[0]
    pp1_2_car <= cat(
      pp1_2_csa_16_car, pp1_2_csa_17_car, pp1_2_csa_18_car, pp1_2_csa_19_car, pp1_2_csa_20_car,
      pp1_2_csa_21_car, pp1_2_csa_22_car, pp1_2_csa_23_car, pp1_2_csa_24_car, pp1_2_csa_25_car,
      pp1_2_csa_26_car, pp1_2_csa_27_car, pp1_2_csa_28_car, pp1_2_csa_29_car, pp1_2_csa_30_car,
      pp1_2_csa_31_car, pp1_2_csa_32_car, pp1_2_csa_33_car, pp1_2_csa_34_car, lit(0, width: 1),
      lit(0, width: 1), pp1_2_car_0_0
    )
    pp2_0_sum_0_0 <= pp1_1_sum_0_0
    pp2_0_sum_2_2 <= pp1_1_sum_2_2
    pp2_0_sum_3_3 <= pp1_1_sum_3_3
    pp2_0_sum_4_4 <= pp1_1_csa_28_sum
    pp2_0_sum_5_5 <= pp1_1_csa_27_sum
    pp2_0_sum_6_6 <= pp1_0_sum_0_0
    pp2_0_sum_7_7 <= pp1_1_csa_25_sum
    pp2_0_sum <= cat(
      pp2_0_csa_0_sum, pp2_0_csa_1_sum, pp2_0_csa_2_sum, pp2_0_csa_3_sum, pp2_0_csa_4_sum,
      pp2_0_csa_5_sum, pp2_0_csa_6_sum, pp2_0_csa_7_sum, pp2_0_csa_8_sum, pp2_0_csa_9_sum,
      pp2_0_csa_10_sum, pp2_0_csa_11_sum, pp2_0_csa_12_sum, pp2_0_csa_13_sum, pp2_0_csa_14_sum,
      pp2_0_csa_15_sum, pp2_0_csa_16_sum, pp2_0_csa_17_sum, pp2_0_csa_18_sum, pp2_0_csa_19_sum,
      pp2_0_csa_20_sum, pp2_0_csa_21_sum, pp2_0_csa_22_sum, pp2_0_csa_23_sum, pp2_0_csa_24_sum,
      pp2_0_sum_7_7, pp2_0_sum_6_6, pp2_0_sum_5_5, pp2_0_sum_4_4, pp2_0_sum_3_3, pp2_0_sum_2_2,
      lit(0, width: 1), pp2_0_sum_0_0
    )
    pp2_0_car_0_0 <= pp1_1_csa_26_sum
    pp2_0_car <= cat(
      pp2_0_csa_1_car, pp2_0_csa_2_car, pp2_0_csa_3_car, pp2_0_csa_4_car, pp2_0_csa_5_car,
      pp2_0_csa_6_car, pp2_0_csa_7_car, pp2_0_csa_8_car, pp2_0_csa_9_car, pp2_0_csa_10_car,
      pp2_0_csa_11_car, pp2_0_csa_12_car, pp2_0_csa_13_car, pp2_0_csa_14_car, pp2_0_csa_15_car,
      pp2_0_csa_16_car, pp2_0_csa_17_car, pp2_0_csa_18_car, pp2_0_csa_19_car, pp2_0_csa_20_car,
      pp2_0_csa_21_car, pp2_0_csa_22_car, pp2_0_csa_23_car, pp2_0_csa_24_car, lit(0, width: 1),
      lit(0, width: 1), pp2_0_car_0_0
    )
    pp2_1_sum_0_0 <= pp1_2_sum_0_0
    pp2_1_sum_1_1 <= pp1_2_sum_1_1
    pp2_1_sum_2_2 <= pp1_2_csa_34_sum
    pp2_1_sum_3_3 <= pp1_2_csa_33_sum
    pp2_1_sum_4_4 <= pp1_2_csa_32_sum
    pp2_1_sum_5_5 <= pp1_2_csa_31_sum
    pp2_1_sum_23_23 <= pp1_1_csa_14_car
    pp2_1_sum_24_24 <= pp1_1_csa_13_car
    pp2_1_sum_25_25 <= pp1_1_csa_12_car
    pp2_1_sum_26_26 <= pp1_1_csa_11_car
    pp2_1_sum_27_27 <= pp1_1_csa_10_car
    pp2_1_sum <= cat(
      pp2_1_sum_27_27, pp2_1_sum_26_26, pp2_1_sum_25_25, pp2_1_sum_24_24, pp2_1_sum_23_23,
      pp2_1_csa_14_sum, pp2_1_csa_15_sum, pp2_1_csa_16_sum, pp2_1_csa_17_sum, pp2_1_csa_18_sum,
      pp2_1_csa_19_sum, pp2_1_csa_20_sum, pp2_1_csa_21_sum, pp2_1_csa_22_sum, pp2_1_csa_23_sum,
      pp2_1_csa_24_sum, pp2_1_csa_25_sum, pp2_1_csa_26_sum, pp2_1_csa_27_sum, pp2_1_csa_28_sum,
      pp2_1_csa_29_sum, pp2_1_csa_30_sum, pp2_1_sum_5_5, pp2_1_sum_4_4, pp2_1_sum_3_3, pp2_1_sum_2_2,
      pp2_1_sum_1_1, pp2_1_sum_0_0
    )
    pp2_1_car_0_0 <= pp1_2_car_0_0
    pp2_1_car_3_3 <= pp1_2_csa_34_car
    pp2_1_car_4_4 <= pp1_2_csa_33_car
    pp2_1_car_5_5 <= pp1_2_csa_32_car
    pp2_1_car <= cat(
      pp2_1_csa_14_car, pp2_1_csa_15_car, pp2_1_csa_16_car, pp2_1_csa_17_car, pp2_1_csa_18_car,
      pp2_1_csa_19_car, pp2_1_csa_20_car, pp2_1_csa_21_car, pp2_1_csa_22_car, pp2_1_csa_23_car,
      pp2_1_csa_24_car, pp2_1_csa_25_car, pp2_1_csa_26_car, pp2_1_csa_27_car, pp2_1_csa_28_car,
      pp2_1_csa_29_car, pp2_1_csa_30_car, lit(0, width: 1), pp2_1_car_5_5, pp2_1_car_4_4,
      pp2_1_car_3_3, lit(0, width: 1), lit(0, width: 1), pp2_1_car_0_0
    )
    pp3_0_sum_1_1 <= pp2_1_sum_1_1
    pp3_0_sum_2_2 <= pp2_1_sum_2_2
    pp3_0_sum_3_3 <= pp2_1_sum_3_3
    pp3_0_sum <= cat(
      pp3_0_csa_0_sum, pp3_0_csa_1_sum, pp3_0_csa_2_sum, pp3_0_csa_3_sum, pp3_0_csa_4_sum,
      pp3_0_csa_5_sum, pp3_0_csa_6_sum, pp3_0_csa_7_sum, pp3_0_csa_8_sum, pp3_0_csa_9_sum,
      pp3_0_csa_10_sum, pp3_0_csa_11_sum, pp3_0_csa_12_sum, pp3_0_csa_13_sum, pp3_0_csa_14_sum,
      pp3_0_csa_15_sum, pp3_0_csa_16_sum, pp3_0_csa_17_sum, pp3_0_csa_18_sum, pp3_0_csa_19_sum,
      pp3_0_csa_20_sum, pp3_0_csa_21_sum, pp3_0_csa_22_sum, pp3_0_csa_23_sum, pp3_0_csa_24_sum,
      pp3_0_csa_25_sum, pp3_0_csa_26_sum, pp3_0_csa_27_sum, pp3_0_csa_28_sum, pp3_0_csa_29_sum,
      pp3_0_csa_30_sum, pp3_0_csa_31_sum, pp3_0_csa_32_sum, pp3_0_sum_3_3, pp3_0_sum_2_2,
      pp3_0_sum_1_1, pp3_0_csa_36_sum
    )
    pp3_0_car_2_2 <= pp2_1_car_3_3
    pp3_0_car <= cat(
      pp3_0_csa_1_car, pp3_0_csa_2_car, pp3_0_csa_3_car, pp3_0_csa_4_car, pp3_0_csa_5_car,
      pp3_0_csa_6_car, pp3_0_csa_7_car, pp3_0_csa_8_car, pp3_0_csa_9_car, pp3_0_csa_10_car,
      pp3_0_csa_11_car, pp3_0_csa_12_car, pp3_0_csa_13_car, pp3_0_csa_14_car, pp3_0_csa_15_car,
      pp3_0_csa_16_car, pp3_0_csa_17_car, pp3_0_csa_18_car, pp3_0_csa_19_car, pp3_0_csa_20_car,
      pp3_0_csa_21_car, pp3_0_csa_22_car, pp3_0_csa_23_car, pp3_0_csa_24_car, pp3_0_csa_25_car,
      pp3_0_csa_26_car, pp3_0_csa_27_car, pp3_0_csa_28_car, pp3_0_csa_29_car, pp3_0_csa_30_car,
      pp3_0_csa_31_car, pp3_0_csa_32_car, lit(0, width: 1), pp3_0_car_2_2, lit(0, width: 1),
      pp3_0_csa_36_car
    )
    s_neg <= cat(bd0_s_neg, bd1_s_neg, bd2_s_neg, bd3_s_neg, bd4_s_neg, bd5_s_neg, bd6_s_neg, bd7_s_neg)
    s_x <= cat(bd0_s_x, bd1_s_x, bd2_s_x, bd3_s_x, bd4_s_x, bd5_s_x, bd6_s_x, bd7_s_x)
    s_x2 <= cat(bd0_s_x2, bd1_s_x2, bd2_s_x2, bd3_s_x2, bd4_s_x2, bd5_s_x2, bd6_s_x2, bd7_s_x2)
    pp3_0_ko <= cat(
      pp3_0_csa_9_ko, pp3_0_csa_10_ko, pp3_0_csa_11_ko, pp3_0_csa_12_ko, pp3_0_csa_13_ko,
      pp3_0_csa_14_ko, pp3_0_csa_15_ko, pp3_0_csa_16_ko, pp3_0_csa_17_ko, pp3_0_csa_18_ko,
      pp3_0_csa_19_ko, pp3_0_csa_20_ko, pp3_0_csa_21_ko, pp3_0_csa_22_ko, pp3_0_csa_23_ko,
      pp3_0_csa_24_ko, pp3_0_csa_25_ko, pp3_0_csa_26_ko
    )
  end
end
