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
# //
# //  Description:  XU LSU Load Data Rotator
# //*****************************************************************************
#
# // ##########################################################################################
# // Contents
# // 1) 16 bit Unaligned Rotate to the Right Rotator
# // 2) Algebraic Sign Extension support
# // 3) Little/Big Endian Support
# // ##########################################################################################

# dev/verilog/trilib/tri_rot16s_ru.v:44 (fixed configuration)
class TriRot16sRu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_rot16s_ru"
  end

  input :opsize, width: 5
  input :le
  input :le_rotate_sel, width: 4
  input :be_rotate_sel, width: 4
  input :algebraic
  input :le_algebraic_sel, width: 4
  input :be_algebraic_sel, width: 4
  input :arr_data, width: 16
  input :stq7_byp_val
  input :stq_byp_val
  input :stq7_rmw_data, width: 16
  input :stq8_rmw_data, width: 16
  output :data_latched, width: 16
  output :data_rot, width: 16
  output :algebraic_bit, width: 6
  input :clk
  input :rst
  input :vdd
  input :gnd
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :act
  input :scan_in
  output :scan_out

  wire :my_d1clk
  wire :my_d2clk
  wire :my_lclk
  wire :data_latched_b, width: 16
  wire :bele_gp0_q_b
  wire :bele_gp0_q
  wire :bele_gp0_din
  wire :be_shx04_gp0_q_b, width: 4
  wire :be_shx04_gp0_q, width: 4
  wire :be_shx04_gp0_din, width: 4
  wire :le_shx04_gp0_q_b, width: 4
  wire :le_shx04_gp0_q, width: 4
  wire :le_shx04_gp0_din, width: 4
  wire :be_shx01_gp0_q_b, width: 4
  wire :be_shx01_gp0_q, width: 4
  wire :be_shx01_gp0_din, width: 4
  wire :le_shx01_gp0_q_b, width: 4
  wire :le_shx01_gp0_q, width: 4
  wire :le_shx01_gp0_din, width: 4
  wire :mask_q_b, width: 5
  wire :mask_q, width: 5
  wire :mask_din, width: 5
  wire :be_shx04_sgn0_q_b, width: 4
  wire :be_shx04_sgn0_q, width: 4
  wire :be_shx04_sgn0_din, width: 4
  wire :le_shx04_sgn0_q_b, width: 4
  wire :le_shx04_sgn0_q, width: 4
  wire :le_shx04_sgn0_din, width: 4
  wire :be_shx01_sgn0_q_b, width: 4
  wire :be_shx01_sgn0_q, width: 4
  wire :be_shx01_sgn0_din, width: 4
  wire :le_shx01_sgn0_q_b, width: 4
  wire :le_shx01_sgn0_q, width: 4
  wire :le_shx01_sgn0_din, width: 4
  wire :mxbele_b, width: 16
  wire :mxbele, width: 16
  wire :mx1_0_b, width: 16
  wire :mx1_1_b, width: 16
  wire :mx1, width: 16
  wire :mx2_0_b, width: 16
  wire :mx2_1_b, width: 16
  wire :mx2, width: 16
  wire :sx1_0_b, width: 8
  wire :sx1_1_b, width: 8
  wire :sx1, width: 8
  wire :sx2_0_b, width: 6
  wire :sx2_1_b, width: 6
  wire :sx2, width: 6
  wire :do_b, width: 16
  wire :sign_copy_b, width: 6
  wire :mxbele_d0, width: 16
  wire :mxbele_d1, width: 16
  wire :bele_s0, width: 16
  wire :bele_s1, width: 16
  wire :shx04_gp0_sel_b, width: 4
  wire :shx04_gp0_sel, width: 4
  wire :shx04_sgn0_sel_b, width: 4
  wire :shx04_sgn0_sel, width: 4
  wire :shx01_gp0_sel_b, width: 4
  wire :shx01_gp0_sel, width: 4
  wire :shx01_sgn0_sel_b, width: 4
  wire :shx01_sgn0_sel, width: 4
  wire :mx1_d0, width: 16
  wire :mx1_d1, width: 16
  wire :mx1_d2, width: 16
  wire :mx1_d3, width: 16
  wire :mx2_d0, width: 16
  wire :mx2_d1, width: 16
  wire :mx2_d2, width: 16
  wire :mx2_d3, width: 16
  wire :mx1_s0, width: 16
  wire :mx1_s1, width: 16
  wire :mx1_s2, width: 16
  wire :mx1_s3, width: 16
  wire :mx2_s0, width: 16
  wire :mx2_s1, width: 16
  wire :mx2_s2, width: 16
  wire :mx2_s3, width: 16
  wire :sx1_d0, width: 8
  wire :sx1_d1, width: 8
  wire :sx1_d2, width: 8
  wire :sx1_d3, width: 8
  wire :sx2_d0, width: 6
  wire :sx2_d1, width: 6
  wire :sx2_d2, width: 6
  wire :sx2_d3, width: 6
  wire :sx1_s0, width: 8
  wire :sx1_s1, width: 8
  wire :sx1_s2, width: 8
  wire :sx1_s3, width: 8
  wire :sx2_s0, width: 6
  wire :sx2_s1, width: 6
  wire :sx2_s2, width: 6
  wire :sx2_s3, width: 6
  wire :mask_en, width: 16
  wire :be_shx04_sel, width: 4
  wire :be_shx01_sel, width: 4
  wire :le_shx04_sel, width: 4
  wire :le_shx01_sel, width: 4
  wire :be_shx04_sgn, width: 4
  wire :be_shx01_sgn, width: 4
  wire :le_shx04_sgn, width: 4
  wire :le_shx01_sgn, width: 4
  wire :stq_byp_data, width: 16
  wire :rotate_data, width: 16
  wire :siv, width: 38
  wire :sov, width: 38
  wire :be_shx04_gp0_q_0_y, width: 4
  wire :le_shx04_gp0_q_0_y, width: 4
  wire :be_shx01_gp0_q_0_y, width: 4
  wire :le_shx01_gp0_q_0_y, width: 4
  wire :be_shx04_sgn0_q_0_y, width: 4
  wire :le_shx04_sgn0_q_0_y, width: 4
  wire :be_shx01_sgn0_q_0_y, width: 4
  wire :le_shx01_sgn0_q_0_y, width: 4
  wire :shx04_gp0_sel_b_0_y, width: 4
  wire :shx04_gp0_sel_b_0_a1, width: 4
  wire :shx04_gp0_sel_b_0_b1, width: 4
  wire :shx01_gp0_sel_b_0_y, width: 4
  wire :shx01_gp0_sel_b_0_a1, width: 4
  wire :shx01_gp0_sel_b_0_b1, width: 4
  wire :shx04_sgn0_sel_b_0_y, width: 4
  wire :shx04_sgn0_sel_b_0_a1, width: 4
  wire :shx04_sgn0_sel_b_0_b1, width: 4
  wire :shx01_sgn0_sel_b_0_y, width: 4
  wire :shx01_sgn0_sel_b_0_a1, width: 4
  wire :shx01_sgn0_sel_b_0_b1, width: 4
  wire :mxbele_b_0_y, width: 16
  wire :mxbele_0_y, width: 16
  wire :mx1_0_b_0_y, width: 16
  wire :mx1_1_b_0_y, width: 16
  wire :mx1_0_y, width: 16
  wire :sx1_0_b_0_y, width: 8
  wire :sx1_1_b_0_y, width: 8
  wire :sx1_0_y, width: 8
  wire :mx2_0_b_0_y, width: 16
  wire :mx2_1_b_0_y, width: 16
  wire :mx2_0_y, width: 16
  wire :do_b_0_y, width: 16
  wire :data_rot_0_y, width: 16
  wire :sx2_0_b_0_y, width: 6
  wire :sx2_1_b_0_y, width: 6
  wire :sx2_0_y, width: 6
  wire :sign_copy_b_0_y, width: 6
  wire :algebraic_bit_0_y, width: 6
  wire :bele_gp0_lat_scanin
  wire :bele_gp0_lat_scanout
  wire :be_shx04_gp0_lat_scanin, width: 4
  wire :be_shx04_gp0_lat_scanout, width: 4
  wire :be_shx04_gp0_lat_qb, width: 4
  wire :le_shx04_gp0_lat_scanin, width: 4
  wire :le_shx04_gp0_lat_scanout, width: 4
  wire :le_shx04_gp0_lat_qb, width: 4
  wire :be_shx01_gp0_lat_scanin, width: 4
  wire :be_shx01_gp0_lat_scanout, width: 4
  wire :be_shx01_gp0_lat_qb, width: 4
  wire :le_shx01_gp0_lat_scanin, width: 4
  wire :le_shx01_gp0_lat_scanout, width: 4
  wire :le_shx01_gp0_lat_qb, width: 4
  wire :mask_lat_scanin, width: 5
  wire :mask_lat_scanout, width: 5
  wire :mask_lat_qb, width: 5
  wire :be_shx04_sgn0_lat_scanin, width: 4
  wire :be_shx04_sgn0_lat_scanout, width: 4
  wire :be_shx01_sgn0_lat_scanin, width: 4
  wire :be_shx01_sgn0_lat_scanout, width: 4
  wire :le_shx04_sgn0_lat_scanin, width: 4
  wire :le_shx04_sgn0_lat_scanout, width: 4
  wire :le_shx01_sgn0_lat_scanin, width: 4
  wire :le_shx01_sgn0_lat_scanout, width: 4
  wire :be_shx04_sel_0_0
  wire :be_shx04_sel_1_1
  wire :be_shx04_sel_2_2
  wire :be_shx04_sel_3_3
  wire :be_shx01_sel_0_0
  wire :be_shx01_sel_1_1
  wire :be_shx01_sel_2_2
  wire :be_shx01_sel_3_3
  wire :le_shx04_sel_0_0
  wire :le_shx04_sel_1_1
  wire :le_shx04_sel_2_2
  wire :le_shx04_sel_3_3
  wire :le_shx01_sel_0_0
  wire :le_shx01_sel_1_1
  wire :le_shx01_sel_2_2
  wire :le_shx01_sel_3_3
  wire :be_shx04_sgn_0_0
  wire :be_shx04_sgn_1_1
  wire :be_shx04_sgn_2_2
  wire :be_shx04_sgn_3_3
  wire :le_shx04_sgn_0_0
  wire :le_shx04_sgn_1_1
  wire :le_shx04_sgn_2_2
  wire :le_shx04_sgn_3_3
  wire :be_shx01_sgn_0_0
  wire :be_shx01_sgn_1_1
  wire :be_shx01_sgn_2_2
  wire :be_shx01_sgn_3_3
  wire :le_shx01_sgn_0_0
  wire :le_shx01_sgn_1_1
  wire :le_shx01_sgn_2_2
  wire :le_shx01_sgn_3_3
  wire :mask_din_0_0
  wire :mask_din_1_1
  wire :mask_din_2_2
  wire :mask_din_3_3
  wire :mask_din_4_4
  wire :mxbele_d0_0_0
  wire :mxbele_d0_1_1
  wire :mxbele_d0_2_2
  wire :mxbele_d0_3_3
  wire :mxbele_d0_4_4
  wire :mxbele_d0_5_5
  wire :mxbele_d0_6_6
  wire :mxbele_d0_7_7
  wire :mxbele_d0_8_8
  wire :mxbele_d0_9_9
  wire :mxbele_d0_10_10
  wire :mxbele_d0_11_11
  wire :mxbele_d0_12_12
  wire :mxbele_d0_13_13
  wire :mxbele_d0_14_14
  wire :mxbele_d0_15_15
  wire :mxbele_d1_0_0
  wire :mxbele_d1_1_1
  wire :mxbele_d1_2_2
  wire :mxbele_d1_3_3
  wire :mxbele_d1_4_4
  wire :mxbele_d1_5_5
  wire :mxbele_d1_6_6
  wire :mxbele_d1_7_7
  wire :mxbele_d1_8_8
  wire :mxbele_d1_9_9
  wire :mxbele_d1_10_10
  wire :mxbele_d1_11_11
  wire :mxbele_d1_12_12
  wire :mxbele_d1_13_13
  wire :mxbele_d1_14_14
  wire :mxbele_d1_15_15
  wire :mx1_d0_0_0
  wire :mx1_d0_1_1
  wire :mx1_d0_2_2
  wire :mx1_d0_3_3
  wire :mx1_d0_4_4
  wire :mx1_d0_5_5
  wire :mx1_d0_6_6
  wire :mx1_d0_7_7
  wire :mx1_d0_8_8
  wire :mx1_d0_9_9
  wire :mx1_d0_10_10
  wire :mx1_d0_11_11
  wire :mx1_d0_12_12
  wire :mx1_d0_13_13
  wire :mx1_d0_14_14
  wire :mx1_d0_15_15
  wire :mx1_d1_0_0
  wire :mx1_d1_1_1
  wire :mx1_d1_2_2
  wire :mx1_d1_3_3
  wire :mx1_d1_4_4
  wire :mx1_d1_5_5
  wire :mx1_d1_6_6
  wire :mx1_d1_7_7
  wire :mx1_d1_8_8
  wire :mx1_d1_9_9
  wire :mx1_d1_10_10
  wire :mx1_d1_11_11
  wire :mx1_d1_12_12
  wire :mx1_d1_13_13
  wire :mx1_d1_14_14
  wire :mx1_d1_15_15
  wire :mx1_d2_0_0
  wire :mx1_d2_1_1
  wire :mx1_d2_2_2
  wire :mx1_d2_3_3
  wire :mx1_d2_4_4
  wire :mx1_d2_5_5
  wire :mx1_d2_6_6
  wire :mx1_d2_7_7
  wire :mx1_d2_8_8
  wire :mx1_d2_9_9
  wire :mx1_d2_10_10
  wire :mx1_d2_11_11
  wire :mx1_d2_12_12
  wire :mx1_d2_13_13
  wire :mx1_d2_14_14
  wire :mx1_d2_15_15
  wire :mx1_d3_0_0
  wire :mx1_d3_1_1
  wire :mx1_d3_2_2
  wire :mx1_d3_3_3
  wire :mx1_d3_4_4
  wire :mx1_d3_5_5
  wire :mx1_d3_6_6
  wire :mx1_d3_7_7
  wire :mx1_d3_8_8
  wire :mx1_d3_9_9
  wire :mx1_d3_10_10
  wire :mx1_d3_11_11
  wire :mx1_d3_12_12
  wire :mx1_d3_13_13
  wire :mx1_d3_14_14
  wire :mx1_d3_15_15
  wire :sx1_d0_0_0
  wire :sx1_d0_1_1
  wire :sx1_d0_2_2
  wire :sx1_d0_3_3
  wire :sx1_d0_4_4
  wire :sx1_d0_5_5
  wire :sx1_d0_6_6
  wire :sx1_d0_7_7
  wire :sx1_d1_0_0
  wire :sx1_d1_1_1
  wire :sx1_d1_2_2
  wire :sx1_d1_3_3
  wire :sx1_d1_4_4
  wire :sx1_d1_5_5
  wire :sx1_d1_6_6
  wire :sx1_d1_7_7
  wire :sx1_d2_0_0
  wire :sx1_d2_1_1
  wire :sx1_d2_2_2
  wire :sx1_d2_3_3
  wire :sx1_d2_4_4
  wire :sx1_d2_5_5
  wire :sx1_d2_6_6
  wire :sx1_d2_7_7
  wire :sx1_d3_0_0
  wire :sx1_d3_1_1
  wire :sx1_d3_2_2
  wire :sx1_d3_3_3
  wire :sx1_d3_4_4
  wire :sx1_d3_5_5
  wire :sx1_d3_6_6
  wire :sx1_d3_7_7
  wire :mask_en_0_0
  wire :mask_en_1_1
  wire :mask_en_3_2, width: 2
  wire :mask_en_7_4, width: 4
  wire :mask_en_15_8, width: 8
  wire :mx2_s0_7_0, width: 8
  wire :mx2_s0_15_8, width: 8
  wire :mx2_s1_7_0, width: 8
  wire :mx2_s1_15_8, width: 8
  wire :mx2_s2_7_0, width: 8
  wire :mx2_s2_15_8, width: 8
  wire :mx2_s3_7_0, width: 8
  wire :mx2_s3_15_8, width: 8
  wire :mx2_d0_0_0
  wire :mx2_d0_1_1
  wire :mx2_d0_2_2
  wire :mx2_d0_3_3
  wire :mx2_d0_4_4
  wire :mx2_d0_5_5
  wire :mx2_d0_6_6
  wire :mx2_d0_7_7
  wire :mx2_d0_8_8
  wire :mx2_d0_9_9
  wire :mx2_d0_10_10
  wire :mx2_d0_11_11
  wire :mx2_d0_12_12
  wire :mx2_d0_13_13
  wire :mx2_d0_14_14
  wire :mx2_d0_15_15
  wire :mx2_d1_0_0
  wire :mx2_d1_1_1
  wire :mx2_d1_2_2
  wire :mx2_d1_3_3
  wire :mx2_d1_4_4
  wire :mx2_d1_5_5
  wire :mx2_d1_6_6
  wire :mx2_d1_7_7
  wire :mx2_d1_8_8
  wire :mx2_d1_9_9
  wire :mx2_d1_10_10
  wire :mx2_d1_11_11
  wire :mx2_d1_12_12
  wire :mx2_d1_13_13
  wire :mx2_d1_14_14
  wire :mx2_d1_15_15
  wire :mx2_d2_0_0
  wire :mx2_d2_1_1
  wire :mx2_d2_2_2
  wire :mx2_d2_3_3
  wire :mx2_d2_4_4
  wire :mx2_d2_5_5
  wire :mx2_d2_6_6
  wire :mx2_d2_7_7
  wire :mx2_d2_8_8
  wire :mx2_d2_9_9
  wire :mx2_d2_10_10
  wire :mx2_d2_11_11
  wire :mx2_d2_12_12
  wire :mx2_d2_13_13
  wire :mx2_d2_14_14
  wire :mx2_d2_15_15
  wire :mx2_d3_0_0
  wire :mx2_d3_1_1
  wire :mx2_d3_2_2
  wire :mx2_d3_3_3
  wire :mx2_d3_4_4
  wire :mx2_d3_5_5
  wire :mx2_d3_6_6
  wire :mx2_d3_7_7
  wire :mx2_d3_8_8
  wire :mx2_d3_9_9
  wire :mx2_d3_10_10
  wire :mx2_d3_11_11
  wire :mx2_d3_12_12
  wire :mx2_d3_13_13
  wire :mx2_d3_14_14
  wire :mx2_d3_15_15
  wire :sx2_s0_1_0, width: 2
  wire :sx2_s0_5_2, width: 4
  wire :sx2_s1_1_0, width: 2
  wire :sx2_s1_5_2, width: 4
  wire :sx2_s2_1_0, width: 2
  wire :sx2_s2_5_2, width: 4
  wire :sx2_s3_1_0, width: 2
  wire :sx2_s3_5_2, width: 4
  wire :sx2_d0_0_0
  wire :sx2_d0_1_1
  wire :sx2_d0_2_2
  wire :sx2_d0_3_3
  wire :sx2_d0_4_4
  wire :sx2_d0_5_5
  wire :sx2_d1_0_0
  wire :sx2_d1_1_1
  wire :sx2_d1_2_2
  wire :sx2_d1_3_3
  wire :sx2_d1_4_4
  wire :sx2_d1_5_5
  wire :sx2_d2_0_0
  wire :sx2_d2_1_1
  wire :sx2_d2_2_2
  wire :sx2_d2_3_3
  wire :sx2_d2_4_4
  wire :sx2_d2_5_5
  wire :sx2_d3_0_0
  wire :sx2_d3_1_1
  wire :sx2_d3_2_2
  wire :sx2_d3_3_3
  wire :sx2_d3_4_4
  wire :sx2_d3_5_5

  instance :bele_gp0_q_0, TriInv
  port [:bele_gp0_q_0, :y] => :bele_gp0_q
  port :bele_gp0_q_b => [:bele_gp0_q_0, :a]

  instance :be_shx04_gp0_q_0, TriInv367
  port [:be_shx04_gp0_q_0, :y] => :be_shx04_gp0_q_0_y
  port :be_shx04_gp0_q_b => [:be_shx04_gp0_q_0, :a]

  instance :le_shx04_gp0_q_0, TriInv367
  port [:le_shx04_gp0_q_0, :y] => :le_shx04_gp0_q_0_y
  port :le_shx04_gp0_q_b => [:le_shx04_gp0_q_0, :a]

  instance :be_shx01_gp0_q_0, TriInv367
  port [:be_shx01_gp0_q_0, :y] => :be_shx01_gp0_q_0_y
  port :be_shx01_gp0_q_b => [:be_shx01_gp0_q_0, :a]

  instance :le_shx01_gp0_q_0, TriInv367
  port [:le_shx01_gp0_q_0, :y] => :le_shx01_gp0_q_0_y
  port :le_shx01_gp0_q_b => [:le_shx01_gp0_q_0, :a]

  instance :be_shx04_sgn0_q_0, TriInv367
  port [:be_shx04_sgn0_q_0, :y] => :be_shx04_sgn0_q_0_y
  port :be_shx04_sgn0_q_b => [:be_shx04_sgn0_q_0, :a]

  instance :le_shx04_sgn0_q_0, TriInv367
  port [:le_shx04_sgn0_q_0, :y] => :le_shx04_sgn0_q_0_y
  port :le_shx04_sgn0_q_b => [:le_shx04_sgn0_q_0, :a]

  instance :be_shx01_sgn0_q_0, TriInv367
  port [:be_shx01_sgn0_q_0, :y] => :be_shx01_sgn0_q_0_y
  port :be_shx01_sgn0_q_b => [:be_shx01_sgn0_q_0, :a]

  instance :le_shx01_sgn0_q_0, TriInv367
  port [:le_shx01_sgn0_q_0, :y] => :le_shx01_sgn0_q_0_y
  port :le_shx01_sgn0_q_b => [:le_shx01_sgn0_q_0, :a]

  instance :shx04_gp0_sel_b_0, TriAoi22368
  port [:shx04_gp0_sel_b_0, :y] => :shx04_gp0_sel_b_0_y
  port :be_shx04_gp0_q => [:shx04_gp0_sel_b_0, :a0]
  port :shx04_gp0_sel_b_0_a1 => [:shx04_gp0_sel_b_0, :a1]
  port :le_shx04_gp0_q => [:shx04_gp0_sel_b_0, :b0]
  port :shx04_gp0_sel_b_0_b1 => [:shx04_gp0_sel_b_0, :b1]

  instance :shx01_gp0_sel_b_0, TriAoi22368
  port [:shx01_gp0_sel_b_0, :y] => :shx01_gp0_sel_b_0_y
  port :be_shx01_gp0_q => [:shx01_gp0_sel_b_0, :a0]
  port :shx01_gp0_sel_b_0_a1 => [:shx01_gp0_sel_b_0, :a1]
  port :le_shx01_gp0_q => [:shx01_gp0_sel_b_0, :b0]
  port :shx01_gp0_sel_b_0_b1 => [:shx01_gp0_sel_b_0, :b1]

  instance :shx04_sgn0_sel_b_0, TriAoi22368
  port [:shx04_sgn0_sel_b_0, :y] => :shx04_sgn0_sel_b_0_y
  port :be_shx04_sgn0_q => [:shx04_sgn0_sel_b_0, :a0]
  port :shx04_sgn0_sel_b_0_a1 => [:shx04_sgn0_sel_b_0, :a1]
  port :le_shx04_sgn0_q => [:shx04_sgn0_sel_b_0, :b0]
  port :shx04_sgn0_sel_b_0_b1 => [:shx04_sgn0_sel_b_0, :b1]

  instance :shx01_sgn0_sel_b_0, TriAoi22368
  port [:shx01_sgn0_sel_b_0, :y] => :shx01_sgn0_sel_b_0_y
  port :be_shx01_sgn0_q => [:shx01_sgn0_sel_b_0, :a0]
  port :shx01_sgn0_sel_b_0_a1 => [:shx01_sgn0_sel_b_0, :a1]
  port :le_shx01_sgn0_q => [:shx01_sgn0_sel_b_0, :b0]
  port :shx01_sgn0_sel_b_0_b1 => [:shx01_sgn0_sel_b_0, :b1]

  instance :mxbele_b_0, TriAoi22
  port [:mxbele_b_0, :y] => :mxbele_b_0_y
  port :mxbele_d0 => [:mxbele_b_0, :a0]
  port :bele_s0 => [:mxbele_b_0, :a1]
  port :mxbele_d1 => [:mxbele_b_0, :b0]
  port :bele_s1 => [:mxbele_b_0, :b1]

  instance :mxbele_0, TriInv365
  port [:mxbele_0, :y] => :mxbele_0_y
  port :mxbele_b => [:mxbele_0, :a]

  instance :mx1_0_b_0, TriAoi22
  port [:mx1_0_b_0, :y] => :mx1_0_b_0_y
  port :mx1_s0 => [:mx1_0_b_0, :a0]
  port :mx1_d0 => [:mx1_0_b_0, :a1]
  port :mx1_s1 => [:mx1_0_b_0, :b0]
  port :mx1_d1 => [:mx1_0_b_0, :b1]

  instance :mx1_1_b_0, TriAoi22
  port [:mx1_1_b_0, :y] => :mx1_1_b_0_y
  port :mx1_s2 => [:mx1_1_b_0, :a0]
  port :mx1_d2 => [:mx1_1_b_0, :a1]
  port :mx1_s3 => [:mx1_1_b_0, :b0]
  port :mx1_d3 => [:mx1_1_b_0, :b1]

  instance :mx1_0, TriNand2366
  port [:mx1_0, :y] => :mx1_0_y
  port :mx1_0_b => [:mx1_0, :a]
  port :mx1_1_b => [:mx1_0, :b]

  instance :sx1_0_b_0, TriAoi22369
  port [:sx1_0_b_0, :y] => :sx1_0_b_0_y
  port :sx1_s0 => [:sx1_0_b_0, :a0]
  port :sx1_d0 => [:sx1_0_b_0, :a1]
  port :sx1_s1 => [:sx1_0_b_0, :b0]
  port :sx1_d1 => [:sx1_0_b_0, :b1]

  instance :sx1_1_b_0, TriAoi22369
  port [:sx1_1_b_0, :y] => :sx1_1_b_0_y
  port :sx1_s2 => [:sx1_1_b_0, :a0]
  port :sx1_d2 => [:sx1_1_b_0, :a1]
  port :sx1_s3 => [:sx1_1_b_0, :b0]
  port :sx1_d3 => [:sx1_1_b_0, :b1]

  instance :sx1_0, TriNand2370
  port [:sx1_0, :y] => :sx1_0_y
  port :sx1_0_b => [:sx1_0, :a]
  port :sx1_1_b => [:sx1_0, :b]

  instance :mx2_0_b_0, TriAoi22
  port [:mx2_0_b_0, :y] => :mx2_0_b_0_y
  port :mx2_s0 => [:mx2_0_b_0, :a0]
  port :mx2_d0 => [:mx2_0_b_0, :a1]
  port :mx2_s1 => [:mx2_0_b_0, :b0]
  port :mx2_d1 => [:mx2_0_b_0, :b1]

  instance :mx2_1_b_0, TriAoi22
  port [:mx2_1_b_0, :y] => :mx2_1_b_0_y
  port :mx2_s2 => [:mx2_1_b_0, :a0]
  port :mx2_d2 => [:mx2_1_b_0, :a1]
  port :mx2_s3 => [:mx2_1_b_0, :b0]
  port :mx2_d3 => [:mx2_1_b_0, :b1]

  instance :mx2_0, TriNand2366
  port [:mx2_0, :y] => :mx2_0_y
  port :mx2_0_b => [:mx2_0, :a]
  port :mx2_1_b => [:mx2_0, :b]

  instance :do_b_0, TriInv365
  port [:do_b_0, :y] => :do_b_0_y
  port :mx2 => [:do_b_0, :a]

  instance :data_rot_0, TriInv365
  port [:data_rot_0, :y] => :data_rot_0_y
  port :do_b => [:data_rot_0, :a]

  instance :data_latched_b_0, TriInv365
  port [:data_latched_b_0, :y] => :data_latched_b
  port :arr_data => [:data_latched_b_0, :a]

  instance :data_latched_0, TriInv365
  port [:data_latched_0, :y] => :data_latched
  port :data_latched_b => [:data_latched_0, :a]

  instance :sx2_0_b_0, TriAoi22371
  port [:sx2_0_b_0, :y] => :sx2_0_b_0_y
  port :sx2_s0 => [:sx2_0_b_0, :a0]
  port :sx2_d0 => [:sx2_0_b_0, :a1]
  port :sx2_s1 => [:sx2_0_b_0, :b0]
  port :sx2_d1 => [:sx2_0_b_0, :b1]

  instance :sx2_1_b_0, TriAoi22371
  port [:sx2_1_b_0, :y] => :sx2_1_b_0_y
  port :sx2_s2 => [:sx2_1_b_0, :a0]
  port :sx2_d2 => [:sx2_1_b_0, :a1]
  port :sx2_s3 => [:sx2_1_b_0, :b0]
  port :sx2_d3 => [:sx2_1_b_0, :b1]

  instance :sx2_0, TriNand2372
  port [:sx2_0, :y] => :sx2_0_y
  port :sx2_0_b => [:sx2_0, :a]
  port :sx2_1_b => [:sx2_0, :b]

  instance :sign_copy_b_0, TriInv363
  port [:sign_copy_b_0, :y] => :sign_copy_b_0_y
  port :sx2 => [:sign_copy_b_0, :a]

  instance :algebraic_bit_0, TriInv363
  port [:algebraic_bit_0, :y] => :algebraic_bit_0_y
  port :sign_copy_b => [:algebraic_bit_0, :a]

  instance :my_lcb, TriLcbnd
  port :vdd => [:my_lcb, :vd]
  port :gnd => [:my_lcb, :gd]
  port :act => [:my_lcb, :act]
  port :delay_lclkr_dc => [:my_lcb, :delay_lclkr]
  port :mpw1_dc_b => [:my_lcb, :mpw1_b]
  port :mpw2_dc_b => [:my_lcb, :mpw2_b]
  port :clk => [:my_lcb, :clk]
  port :rst => [:my_lcb, :rst]
  port :func_sl_force => [:my_lcb, :force_t]
  port :sg_0 => [:my_lcb, :sg]
  port :func_sl_thold_0_b => [:my_lcb, :thold_b]
  port [:my_lcb, :d1clk] => :my_d1clk
  port [:my_lcb, :d2clk] => :my_d2clk
  port [:my_lcb, :lclk] => :my_lclk

  instance :bele_gp0_lat, TriInvNlats373
  port :vdd => [:bele_gp0_lat, :vd]
  port :gnd => [:bele_gp0_lat, :gd]
  port :clk => [:bele_gp0_lat, :clk]
  port :rst => [:bele_gp0_lat, :rst]
  port :my_d1clk => [:bele_gp0_lat, :d1clk]
  port :my_d2clk => [:bele_gp0_lat, :d2clk]
  port :bele_gp0_lat_scanin => [:bele_gp0_lat, :scanin]
  port [:bele_gp0_lat, :scanout] => :bele_gp0_lat_scanout
  port :bele_gp0_din => [:bele_gp0_lat, :d]
  port [:bele_gp0_lat, :qb] => :bele_gp0_q_b

  instance :be_shx04_gp0_lat, TriInvNlats374
  port :vdd => [:be_shx04_gp0_lat, :vd]
  port :gnd => [:be_shx04_gp0_lat, :gd]
  port :clk => [:be_shx04_gp0_lat, :clk]
  port :rst => [:be_shx04_gp0_lat, :rst]
  port :my_d1clk => [:be_shx04_gp0_lat, :d1clk]
  port :my_d2clk => [:be_shx04_gp0_lat, :d2clk]
  port :be_shx04_gp0_lat_scanin => [:be_shx04_gp0_lat, :scanin]
  port [:be_shx04_gp0_lat, :scanout] => :be_shx04_gp0_lat_scanout
  port :be_shx04_gp0_din => [:be_shx04_gp0_lat, :d]
  port [:be_shx04_gp0_lat, :qb] => :be_shx04_gp0_lat_qb

  instance :le_shx04_gp0_lat, TriInvNlats374
  port :vdd => [:le_shx04_gp0_lat, :vd]
  port :gnd => [:le_shx04_gp0_lat, :gd]
  port :clk => [:le_shx04_gp0_lat, :clk]
  port :rst => [:le_shx04_gp0_lat, :rst]
  port :my_d1clk => [:le_shx04_gp0_lat, :d1clk]
  port :my_d2clk => [:le_shx04_gp0_lat, :d2clk]
  port :le_shx04_gp0_lat_scanin => [:le_shx04_gp0_lat, :scanin]
  port [:le_shx04_gp0_lat, :scanout] => :le_shx04_gp0_lat_scanout
  port :le_shx04_gp0_din => [:le_shx04_gp0_lat, :d]
  port [:le_shx04_gp0_lat, :qb] => :le_shx04_gp0_lat_qb

  instance :be_shx01_gp0_lat, TriInvNlats375
  port :vdd => [:be_shx01_gp0_lat, :vd]
  port :gnd => [:be_shx01_gp0_lat, :gd]
  port :clk => [:be_shx01_gp0_lat, :clk]
  port :rst => [:be_shx01_gp0_lat, :rst]
  port :my_d1clk => [:be_shx01_gp0_lat, :d1clk]
  port :my_d2clk => [:be_shx01_gp0_lat, :d2clk]
  port :be_shx01_gp0_lat_scanin => [:be_shx01_gp0_lat, :scanin]
  port [:be_shx01_gp0_lat, :scanout] => :be_shx01_gp0_lat_scanout
  port :be_shx01_gp0_din => [:be_shx01_gp0_lat, :d]
  port [:be_shx01_gp0_lat, :qb] => :be_shx01_gp0_lat_qb

  instance :le_shx01_gp0_lat, TriInvNlats375
  port :vdd => [:le_shx01_gp0_lat, :vd]
  port :gnd => [:le_shx01_gp0_lat, :gd]
  port :clk => [:le_shx01_gp0_lat, :clk]
  port :rst => [:le_shx01_gp0_lat, :rst]
  port :my_d1clk => [:le_shx01_gp0_lat, :d1clk]
  port :my_d2clk => [:le_shx01_gp0_lat, :d2clk]
  port :le_shx01_gp0_lat_scanin => [:le_shx01_gp0_lat, :scanin]
  port [:le_shx01_gp0_lat, :scanout] => :le_shx01_gp0_lat_scanout
  port :le_shx01_gp0_din => [:le_shx01_gp0_lat, :d]
  port [:le_shx01_gp0_lat, :qb] => :le_shx01_gp0_lat_qb

  instance :mask_lat, TriInvNlats376
  port :vdd => [:mask_lat, :vd]
  port :gnd => [:mask_lat, :gd]
  port :clk => [:mask_lat, :clk]
  port :rst => [:mask_lat, :rst]
  port :my_d1clk => [:mask_lat, :d1clk]
  port :my_d2clk => [:mask_lat, :d2clk]
  port :mask_lat_scanin => [:mask_lat, :scanin]
  port [:mask_lat, :scanout] => :mask_lat_scanout
  port :mask_din => [:mask_lat, :d]
  port [:mask_lat, :qb] => :mask_lat_qb

  instance :be_shx04_sgn0_lat, TriInvNlats374
  port :vdd => [:be_shx04_sgn0_lat, :vd]
  port :gnd => [:be_shx04_sgn0_lat, :gd]
  port :clk => [:be_shx04_sgn0_lat, :clk]
  port :rst => [:be_shx04_sgn0_lat, :rst]
  port :my_d1clk => [:be_shx04_sgn0_lat, :d1clk]
  port :my_d2clk => [:be_shx04_sgn0_lat, :d2clk]
  port :be_shx04_sgn0_lat_scanin => [:be_shx04_sgn0_lat, :scanin]
  port [:be_shx04_sgn0_lat, :scanout] => :be_shx04_sgn0_lat_scanout
  port :be_shx04_sgn0_din => [:be_shx04_sgn0_lat, :d]
  port [:be_shx04_sgn0_lat, :qb] => :be_shx04_sgn0_q_b

  instance :be_shx01_sgn0_lat, TriInvNlats375
  port :vdd => [:be_shx01_sgn0_lat, :vd]
  port :gnd => [:be_shx01_sgn0_lat, :gd]
  port :clk => [:be_shx01_sgn0_lat, :clk]
  port :rst => [:be_shx01_sgn0_lat, :rst]
  port :my_d1clk => [:be_shx01_sgn0_lat, :d1clk]
  port :my_d2clk => [:be_shx01_sgn0_lat, :d2clk]
  port :be_shx01_sgn0_lat_scanin => [:be_shx01_sgn0_lat, :scanin]
  port [:be_shx01_sgn0_lat, :scanout] => :be_shx01_sgn0_lat_scanout
  port :be_shx01_sgn0_din => [:be_shx01_sgn0_lat, :d]
  port [:be_shx01_sgn0_lat, :qb] => :be_shx01_sgn0_q_b

  instance :le_shx04_sgn0_lat, TriInvNlats374
  port :vdd => [:le_shx04_sgn0_lat, :vd]
  port :gnd => [:le_shx04_sgn0_lat, :gd]
  port :clk => [:le_shx04_sgn0_lat, :clk]
  port :rst => [:le_shx04_sgn0_lat, :rst]
  port :my_d1clk => [:le_shx04_sgn0_lat, :d1clk]
  port :my_d2clk => [:le_shx04_sgn0_lat, :d2clk]
  port :le_shx04_sgn0_lat_scanin => [:le_shx04_sgn0_lat, :scanin]
  port [:le_shx04_sgn0_lat, :scanout] => :le_shx04_sgn0_lat_scanout
  port :le_shx04_sgn0_din => [:le_shx04_sgn0_lat, :d]
  port [:le_shx04_sgn0_lat, :qb] => :le_shx04_sgn0_q_b

  instance :le_shx01_sgn0_lat, TriInvNlats375
  port :vdd => [:le_shx01_sgn0_lat, :vd]
  port :gnd => [:le_shx01_sgn0_lat, :gd]
  port :clk => [:le_shx01_sgn0_lat, :clk]
  port :rst => [:le_shx01_sgn0_lat, :rst]
  port :my_d1clk => [:le_shx01_sgn0_lat, :d1clk]
  port :my_d2clk => [:le_shx01_sgn0_lat, :d2clk]
  port :le_shx01_sgn0_lat_scanin => [:le_shx01_sgn0_lat, :scanin]
  port [:le_shx01_sgn0_lat, :scanout] => :le_shx01_sgn0_lat_scanout
  port :le_shx01_sgn0_din => [:le_shx01_sgn0_lat, :d]
  port [:le_shx01_sgn0_lat, :qb] => :le_shx01_sgn0_q_b

  behavior do
    bele_gp0_din <= le
    be_shx04_gp0_din <= be_shx04_sel
    le_shx04_gp0_din <= le_shx04_sel
    be_shx01_gp0_din <= be_shx01_sel
    le_shx01_gp0_din <= le_shx01_sel
    be_shx04_sgn0_din <= be_shx04_sgn
    be_shx01_sgn0_din <= be_shx01_sgn
    le_shx04_sgn0_din <= le_shx04_sgn
    le_shx01_sgn0_din <= le_shx01_sgn
    mask_q <= (~mask_q_b)
    stq_byp_data <= ((stq7_byp_val.replicate(16) & stq7_rmw_data) | ((~stq7_byp_val).replicate(16) & stq8_rmw_data))
    rotate_data <= ((stq_byp_val.replicate(16) & stq_byp_data) | ((~stq_byp_val).replicate(16) & arr_data))
    bele_s0 <= (~bele_gp0_q).replicate(16)
    bele_s1 <= bele_gp0_q.replicate(16)
    shx04_gp0_sel <= (~shx04_gp0_sel_b)
    shx01_gp0_sel <= (~shx01_gp0_sel_b)
    shx04_sgn0_sel <= (~shx04_sgn0_sel_b)
    shx01_sgn0_sel <= (~shx01_sgn0_sel_b)
    mx1_s0 <= shx04_gp0_sel[3].replicate(16)
    mx1_s1 <= shx04_gp0_sel[2].replicate(16)
    mx1_s2 <= shx04_gp0_sel[1].replicate(16)
    mx1_s3 <= shx04_gp0_sel[0].replicate(16)
    sx1_s0 <= shx04_sgn0_sel[3].replicate(8)
    sx1_s1 <= shx04_sgn0_sel[2].replicate(8)
    sx1_s2 <= shx04_sgn0_sel[1].replicate(8)
    sx1_s3 <= shx04_sgn0_sel[0].replicate(8)
    _siv_1 = cat(
      be_shx04_gp0_lat_scanout, le_shx04_gp0_lat_scanout, be_shx01_gp0_lat_scanout,
      le_shx01_gp0_lat_scanout, mask_lat_scanout, be_shx04_sgn0_lat_scanout,
      be_shx01_sgn0_lat_scanout, le_shx04_sgn0_lat_scanout, le_shx01_sgn0_lat_scanout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= bele_gp0_lat_scanout
    be_shx04_gp0_q <= be_shx04_gp0_q_0_y
    le_shx04_gp0_q <= le_shx04_gp0_q_0_y
    be_shx01_gp0_q <= be_shx01_gp0_q_0_y
    le_shx01_gp0_q <= le_shx01_gp0_q_0_y
    be_shx04_sgn0_q <= be_shx04_sgn0_q_0_y
    le_shx04_sgn0_q <= le_shx04_sgn0_q_0_y
    be_shx01_sgn0_q <= be_shx01_sgn0_q_0_y
    le_shx01_sgn0_q <= le_shx01_sgn0_q_0_y
    shx04_gp0_sel_b <= shx04_gp0_sel_b_0_y
    shx04_gp0_sel_b_0_a1 <= bele_s0[15..12]
    shx04_gp0_sel_b_0_b1 <= bele_s1[15..12]
    shx01_gp0_sel_b <= shx01_gp0_sel_b_0_y
    shx01_gp0_sel_b_0_a1 <= bele_s0[11..8]
    shx01_gp0_sel_b_0_b1 <= bele_s1[11..8]
    shx04_sgn0_sel_b <= shx04_sgn0_sel_b_0_y
    shx04_sgn0_sel_b_0_a1 <= bele_s0[7..4]
    shx04_sgn0_sel_b_0_b1 <= bele_s1[7..4]
    shx01_sgn0_sel_b <= shx01_sgn0_sel_b_0_y
    shx01_sgn0_sel_b_0_a1 <= bele_s0[3..0]
    shx01_sgn0_sel_b_0_b1 <= bele_s1[3..0]
    mxbele_b <= mxbele_b_0_y
    mxbele <= mxbele_0_y
    mx1_0_b <= mx1_0_b_0_y
    mx1_1_b <= mx1_1_b_0_y
    mx1 <= mx1_0_y
    sx1_0_b <= sx1_0_b_0_y
    sx1_1_b <= sx1_1_b_0_y
    sx1 <= sx1_0_y
    mx2_0_b <= mx2_0_b_0_y
    mx2_1_b <= mx2_1_b_0_y
    mx2 <= mx2_0_y
    do_b <= do_b_0_y
    data_rot <= data_rot_0_y
    sx2_0_b <= sx2_0_b_0_y
    sx2_1_b <= sx2_1_b_0_y
    sx2 <= sx2_0_y
    sign_copy_b <= sign_copy_b_0_y
    algebraic_bit <= algebraic_bit_0_y
    bele_gp0_lat_scanin <= be_shx04_gp0_lat_scanout[3]
    be_shx04_gp0_lat_scanin <= cat(be_shx04_gp0_lat_scanout[2..0], le_shx04_gp0_lat_scanout[3])
    be_shx04_gp0_q_b <= be_shx04_gp0_lat_qb
    le_shx04_gp0_lat_scanin <= cat(le_shx04_gp0_lat_scanout[2..0], be_shx01_gp0_lat_scanout[3])
    le_shx04_gp0_q_b <= le_shx04_gp0_lat_qb
    be_shx01_gp0_lat_scanin <= cat(be_shx01_gp0_lat_scanout[2..0], le_shx01_gp0_lat_scanout[3])
    be_shx01_gp0_q_b <= be_shx01_gp0_lat_qb
    le_shx01_gp0_lat_scanin <= cat(le_shx01_gp0_lat_scanout[2..0], mask_lat_scanout[4])
    le_shx01_gp0_q_b <= le_shx01_gp0_lat_qb
    mask_lat_scanin <= cat(mask_lat_scanout[3..0], be_shx04_sgn0_lat_scanout[3])
    mask_q_b <= mask_lat_qb
    be_shx04_sgn0_lat_scanin <= cat(be_shx04_sgn0_lat_scanout[2..0], be_shx01_sgn0_lat_scanout[3])
    be_shx01_sgn0_lat_scanin <= cat(be_shx01_sgn0_lat_scanout[2..0], le_shx04_sgn0_lat_scanout[3])
    le_shx04_sgn0_lat_scanin <= cat(le_shx04_sgn0_lat_scanout[2..0], le_shx01_sgn0_lat_scanout[3])
    le_shx01_sgn0_lat_scanin <= cat(le_shx01_sgn0_lat_scanout[2..0], scan_in)
    be_shx04_sel_0_0 <= (be_rotate_sel[3] & be_rotate_sel[2])
    be_shx04_sel_1_1 <= (be_rotate_sel[3] & (~be_rotate_sel[2]))
    be_shx04_sel_2_2 <= ((~be_rotate_sel[3]) & be_rotate_sel[2])
    be_shx04_sel_3_3 <= ((~be_rotate_sel[3]) & (~be_rotate_sel[2]))
    be_shx04_sel <= cat(be_shx04_sel_3_3, be_shx04_sel_2_2, be_shx04_sel_1_1, be_shx04_sel_0_0)
    be_shx01_sel_0_0 <= (be_rotate_sel[1] & be_rotate_sel[0])
    be_shx01_sel_1_1 <= (be_rotate_sel[1] & (~be_rotate_sel[0]))
    be_shx01_sel_2_2 <= ((~be_rotate_sel[1]) & be_rotate_sel[0])
    be_shx01_sel_3_3 <= ((~be_rotate_sel[1]) & (~be_rotate_sel[0]))
    be_shx01_sel <= cat(be_shx01_sel_3_3, be_shx01_sel_2_2, be_shx01_sel_1_1, be_shx01_sel_0_0)
    le_shx04_sel_0_0 <= (le_rotate_sel[3] & le_rotate_sel[2])
    le_shx04_sel_1_1 <= (le_rotate_sel[3] & (~le_rotate_sel[2]))
    le_shx04_sel_2_2 <= ((~le_rotate_sel[3]) & le_rotate_sel[2])
    le_shx04_sel_3_3 <= ((~le_rotate_sel[3]) & (~le_rotate_sel[2]))
    le_shx04_sel <= cat(le_shx04_sel_3_3, le_shx04_sel_2_2, le_shx04_sel_1_1, le_shx04_sel_0_0)
    le_shx01_sel_0_0 <= (le_rotate_sel[1] & le_rotate_sel[0])
    le_shx01_sel_1_1 <= (le_rotate_sel[1] & (~le_rotate_sel[0]))
    le_shx01_sel_2_2 <= ((~le_rotate_sel[1]) & le_rotate_sel[0])
    le_shx01_sel_3_3 <= ((~le_rotate_sel[1]) & (~le_rotate_sel[0]))
    le_shx01_sel <= cat(le_shx01_sel_3_3, le_shx01_sel_2_2, le_shx01_sel_1_1, le_shx01_sel_0_0)
    be_shx04_sgn_0_0 <= (be_algebraic_sel[3] & be_algebraic_sel[2])
    be_shx04_sgn_1_1 <= (be_algebraic_sel[3] & (~be_algebraic_sel[2]))
    be_shx04_sgn_2_2 <= ((~be_algebraic_sel[3]) & be_algebraic_sel[2])
    be_shx04_sgn_3_3 <= ((~be_algebraic_sel[3]) & (~be_algebraic_sel[2]))
    be_shx04_sgn <= cat(be_shx04_sgn_3_3, be_shx04_sgn_2_2, be_shx04_sgn_1_1, be_shx04_sgn_0_0)
    le_shx04_sgn_0_0 <= (le_algebraic_sel[3] & le_algebraic_sel[2])
    le_shx04_sgn_1_1 <= (le_algebraic_sel[3] & (~le_algebraic_sel[2]))
    le_shx04_sgn_2_2 <= ((~le_algebraic_sel[3]) & le_algebraic_sel[2])
    le_shx04_sgn_3_3 <= ((~le_algebraic_sel[3]) & (~le_algebraic_sel[2]))
    le_shx04_sgn <= cat(le_shx04_sgn_3_3, le_shx04_sgn_2_2, le_shx04_sgn_1_1, le_shx04_sgn_0_0)
    be_shx01_sgn_0_0 <= ((be_algebraic_sel[1] & be_algebraic_sel[0]) & algebraic)
    be_shx01_sgn_1_1 <= ((be_algebraic_sel[1] & (~be_algebraic_sel[0])) & algebraic)
    be_shx01_sgn_2_2 <= (((~be_algebraic_sel[1]) & be_algebraic_sel[0]) & algebraic)
    be_shx01_sgn_3_3 <= (((~be_algebraic_sel[1]) & (~be_algebraic_sel[0])) & algebraic)
    be_shx01_sgn <= cat(be_shx01_sgn_3_3, be_shx01_sgn_2_2, be_shx01_sgn_1_1, be_shx01_sgn_0_0)
    le_shx01_sgn_0_0 <= ((le_algebraic_sel[1] & le_algebraic_sel[0]) & algebraic)
    le_shx01_sgn_1_1 <= ((le_algebraic_sel[1] & (~le_algebraic_sel[0])) & algebraic)
    le_shx01_sgn_2_2 <= (((~le_algebraic_sel[1]) & le_algebraic_sel[0]) & algebraic)
    le_shx01_sgn_3_3 <= (((~le_algebraic_sel[1]) & (~le_algebraic_sel[0])) & algebraic)
    le_shx01_sgn <= cat(le_shx01_sgn_3_3, le_shx01_sgn_2_2, le_shx01_sgn_1_1, le_shx01_sgn_0_0)
    mask_din_0_0 <= ((((opsize[4] | opsize[3]) | opsize[2]) | opsize[1]) | opsize[0])
    mask_din_1_1 <= (((opsize[4] | opsize[3]) | opsize[2]) | opsize[1])
    mask_din_2_2 <= ((opsize[4] | opsize[3]) | opsize[2])
    mask_din_3_3 <= (opsize[4] | opsize[3])
    mask_din_4_4 <= opsize[4]
    mask_din <= cat(mask_din_4_4, mask_din_3_3, mask_din_2_2, mask_din_1_1, mask_din_0_0)
    mxbele_d0_0_0 <= rotate_data[0]
    mxbele_d0_1_1 <= rotate_data[1]
    mxbele_d0_2_2 <= rotate_data[2]
    mxbele_d0_3_3 <= rotate_data[3]
    mxbele_d0_4_4 <= rotate_data[4]
    mxbele_d0_5_5 <= rotate_data[5]
    mxbele_d0_6_6 <= rotate_data[6]
    mxbele_d0_7_7 <= rotate_data[7]
    mxbele_d0_8_8 <= rotate_data[8]
    mxbele_d0_9_9 <= rotate_data[9]
    mxbele_d0_10_10 <= rotate_data[10]
    mxbele_d0_11_11 <= rotate_data[11]
    mxbele_d0_12_12 <= rotate_data[12]
    mxbele_d0_13_13 <= rotate_data[13]
    mxbele_d0_14_14 <= rotate_data[14]
    mxbele_d0_15_15 <= rotate_data[15]
    mxbele_d0 <= cat(
      mxbele_d0_15_15, mxbele_d0_14_14, mxbele_d0_13_13, mxbele_d0_12_12, mxbele_d0_11_11,
      mxbele_d0_10_10, mxbele_d0_9_9, mxbele_d0_8_8, mxbele_d0_7_7, mxbele_d0_6_6, mxbele_d0_5_5,
      mxbele_d0_4_4, mxbele_d0_3_3, mxbele_d0_2_2, mxbele_d0_1_1, mxbele_d0_0_0
    )
    mxbele_d1_0_0 <= rotate_data[15]
    mxbele_d1_1_1 <= rotate_data[14]
    mxbele_d1_2_2 <= rotate_data[13]
    mxbele_d1_3_3 <= rotate_data[12]
    mxbele_d1_4_4 <= rotate_data[11]
    mxbele_d1_5_5 <= rotate_data[10]
    mxbele_d1_6_6 <= rotate_data[9]
    mxbele_d1_7_7 <= rotate_data[8]
    mxbele_d1_8_8 <= rotate_data[7]
    mxbele_d1_9_9 <= rotate_data[6]
    mxbele_d1_10_10 <= rotate_data[5]
    mxbele_d1_11_11 <= rotate_data[4]
    mxbele_d1_12_12 <= rotate_data[3]
    mxbele_d1_13_13 <= rotate_data[2]
    mxbele_d1_14_14 <= rotate_data[1]
    mxbele_d1_15_15 <= rotate_data[0]
    mxbele_d1 <= cat(
      mxbele_d1_15_15, mxbele_d1_14_14, mxbele_d1_13_13, mxbele_d1_12_12, mxbele_d1_11_11,
      mxbele_d1_10_10, mxbele_d1_9_9, mxbele_d1_8_8, mxbele_d1_7_7, mxbele_d1_6_6, mxbele_d1_5_5,
      mxbele_d1_4_4, mxbele_d1_3_3, mxbele_d1_2_2, mxbele_d1_1_1, mxbele_d1_0_0
    )
    mx1_d0_0_0 <= mxbele[0]
    mx1_d0_1_1 <= mxbele[1]
    mx1_d0_2_2 <= mxbele[2]
    mx1_d0_3_3 <= mxbele[3]
    mx1_d0_4_4 <= mxbele[4]
    mx1_d0_5_5 <= mxbele[5]
    mx1_d0_6_6 <= mxbele[6]
    mx1_d0_7_7 <= mxbele[7]
    mx1_d0_8_8 <= mxbele[8]
    mx1_d0_9_9 <= mxbele[9]
    mx1_d0_10_10 <= mxbele[10]
    mx1_d0_11_11 <= mxbele[11]
    mx1_d0_12_12 <= mxbele[12]
    mx1_d0_13_13 <= mxbele[13]
    mx1_d0_14_14 <= mxbele[14]
    mx1_d0_15_15 <= mxbele[15]
    mx1_d0 <= cat(
      mx1_d0_15_15, mx1_d0_14_14, mx1_d0_13_13, mx1_d0_12_12, mx1_d0_11_11, mx1_d0_10_10, mx1_d0_9_9,
      mx1_d0_8_8, mx1_d0_7_7, mx1_d0_6_6, mx1_d0_5_5, mx1_d0_4_4, mx1_d0_3_3, mx1_d0_2_2, mx1_d0_1_1,
      mx1_d0_0_0
    )
    mx1_d1_0_0 <= mxbele[4]
    mx1_d1_1_1 <= mxbele[5]
    mx1_d1_2_2 <= mxbele[6]
    mx1_d1_3_3 <= mxbele[7]
    mx1_d1_4_4 <= mxbele[8]
    mx1_d1_5_5 <= mxbele[9]
    mx1_d1_6_6 <= mxbele[10]
    mx1_d1_7_7 <= mxbele[11]
    mx1_d1_8_8 <= mxbele[12]
    mx1_d1_9_9 <= mxbele[13]
    mx1_d1_10_10 <= mxbele[14]
    mx1_d1_11_11 <= mxbele[15]
    mx1_d1_12_12 <= mxbele[0]
    mx1_d1_13_13 <= mxbele[1]
    mx1_d1_14_14 <= mxbele[2]
    mx1_d1_15_15 <= mxbele[3]
    mx1_d1 <= cat(
      mx1_d1_15_15, mx1_d1_14_14, mx1_d1_13_13, mx1_d1_12_12, mx1_d1_11_11, mx1_d1_10_10, mx1_d1_9_9,
      mx1_d1_8_8, mx1_d1_7_7, mx1_d1_6_6, mx1_d1_5_5, mx1_d1_4_4, mx1_d1_3_3, mx1_d1_2_2, mx1_d1_1_1,
      mx1_d1_0_0
    )
    mx1_d2_0_0 <= mxbele[8]
    mx1_d2_1_1 <= mxbele[9]
    mx1_d2_2_2 <= mxbele[10]
    mx1_d2_3_3 <= mxbele[11]
    mx1_d2_4_4 <= mxbele[12]
    mx1_d2_5_5 <= mxbele[13]
    mx1_d2_6_6 <= mxbele[14]
    mx1_d2_7_7 <= mxbele[15]
    mx1_d2_8_8 <= mxbele[0]
    mx1_d2_9_9 <= mxbele[1]
    mx1_d2_10_10 <= mxbele[2]
    mx1_d2_11_11 <= mxbele[3]
    mx1_d2_12_12 <= mxbele[4]
    mx1_d2_13_13 <= mxbele[5]
    mx1_d2_14_14 <= mxbele[6]
    mx1_d2_15_15 <= mxbele[7]
    mx1_d2 <= cat(
      mx1_d2_15_15, mx1_d2_14_14, mx1_d2_13_13, mx1_d2_12_12, mx1_d2_11_11, mx1_d2_10_10, mx1_d2_9_9,
      mx1_d2_8_8, mx1_d2_7_7, mx1_d2_6_6, mx1_d2_5_5, mx1_d2_4_4, mx1_d2_3_3, mx1_d2_2_2, mx1_d2_1_1,
      mx1_d2_0_0
    )
    mx1_d3_0_0 <= mxbele[12]
    mx1_d3_1_1 <= mxbele[13]
    mx1_d3_2_2 <= mxbele[14]
    mx1_d3_3_3 <= mxbele[15]
    mx1_d3_4_4 <= mxbele[0]
    mx1_d3_5_5 <= mxbele[1]
    mx1_d3_6_6 <= mxbele[2]
    mx1_d3_7_7 <= mxbele[3]
    mx1_d3_8_8 <= mxbele[4]
    mx1_d3_9_9 <= mxbele[5]
    mx1_d3_10_10 <= mxbele[6]
    mx1_d3_11_11 <= mxbele[7]
    mx1_d3_12_12 <= mxbele[8]
    mx1_d3_13_13 <= mxbele[9]
    mx1_d3_14_14 <= mxbele[10]
    mx1_d3_15_15 <= mxbele[11]
    mx1_d3 <= cat(
      mx1_d3_15_15, mx1_d3_14_14, mx1_d3_13_13, mx1_d3_12_12, mx1_d3_11_11, mx1_d3_10_10, mx1_d3_9_9,
      mx1_d3_8_8, mx1_d3_7_7, mx1_d3_6_6, mx1_d3_5_5, mx1_d3_4_4, mx1_d3_3_3, mx1_d3_2_2, mx1_d3_1_1,
      mx1_d3_0_0
    )
    sx1_d0_0_0 <= rotate_data[12]
    sx1_d0_1_1 <= rotate_data[13]
    sx1_d0_2_2 <= rotate_data[14]
    sx1_d0_3_3 <= rotate_data[15]
    sx1_d0_4_4 <= rotate_data[12]
    sx1_d0_5_5 <= rotate_data[13]
    sx1_d0_6_6 <= rotate_data[14]
    sx1_d0_7_7 <= rotate_data[15]
    sx1_d0 <= cat(
      sx1_d0_7_7, sx1_d0_6_6, sx1_d0_5_5, sx1_d0_4_4, sx1_d0_3_3, sx1_d0_2_2, sx1_d0_1_1, sx1_d0_0_0
    )
    sx1_d1_0_0 <= rotate_data[8]
    sx1_d1_1_1 <= rotate_data[9]
    sx1_d1_2_2 <= rotate_data[10]
    sx1_d1_3_3 <= rotate_data[11]
    sx1_d1_4_4 <= rotate_data[8]
    sx1_d1_5_5 <= rotate_data[9]
    sx1_d1_6_6 <= rotate_data[10]
    sx1_d1_7_7 <= rotate_data[11]
    sx1_d1 <= cat(
      sx1_d1_7_7, sx1_d1_6_6, sx1_d1_5_5, sx1_d1_4_4, sx1_d1_3_3, sx1_d1_2_2, sx1_d1_1_1, sx1_d1_0_0
    )
    sx1_d2_0_0 <= rotate_data[4]
    sx1_d2_1_1 <= rotate_data[5]
    sx1_d2_2_2 <= rotate_data[6]
    sx1_d2_3_3 <= rotate_data[7]
    sx1_d2_4_4 <= rotate_data[4]
    sx1_d2_5_5 <= rotate_data[5]
    sx1_d2_6_6 <= rotate_data[6]
    sx1_d2_7_7 <= rotate_data[7]
    sx1_d2 <= cat(
      sx1_d2_7_7, sx1_d2_6_6, sx1_d2_5_5, sx1_d2_4_4, sx1_d2_3_3, sx1_d2_2_2, sx1_d2_1_1, sx1_d2_0_0
    )
    sx1_d3_0_0 <= rotate_data[0]
    sx1_d3_1_1 <= rotate_data[1]
    sx1_d3_2_2 <= rotate_data[2]
    sx1_d3_3_3 <= rotate_data[3]
    sx1_d3_4_4 <= rotate_data[0]
    sx1_d3_5_5 <= rotate_data[1]
    sx1_d3_6_6 <= rotate_data[2]
    sx1_d3_7_7 <= rotate_data[3]
    sx1_d3 <= cat(
      sx1_d3_7_7, sx1_d3_6_6, sx1_d3_5_5, sx1_d3_4_4, sx1_d3_3_3, sx1_d3_2_2, sx1_d3_1_1, sx1_d3_0_0
    )
    mask_en_0_0 <= mask_q[0]
    mask_en_1_1 <= mask_q[1]
    mask_en_3_2 <= mask_q[2].replicate(2)
    mask_en_7_4 <= mask_q[3].replicate(4)
    mask_en_15_8 <= mask_q[4].replicate(8)
    mask_en <= cat(mask_en_15_8, mask_en_7_4, mask_en_3_2, mask_en_1_1, mask_en_0_0)
    mx2_s0_7_0 <= (shx01_gp0_sel[3].replicate(8) & cat(mask_en_7_4, mask_en_3_2, mask_en_1_1, mask_en_0_0))
    mx2_s0_15_8 <= (shx01_gp0_sel[3].replicate(8) & mask_en_15_8)
    mx2_s0 <= cat(mx2_s0_15_8, mx2_s0_7_0)
    mx2_s1_7_0 <= (shx01_gp0_sel[2].replicate(8) & cat(mask_en_7_4, mask_en_3_2, mask_en_1_1, mask_en_0_0))
    mx2_s1_15_8 <= (shx01_gp0_sel[2].replicate(8) & mask_en_15_8)
    mx2_s1 <= cat(mx2_s1_15_8, mx2_s1_7_0)
    mx2_s2_7_0 <= (shx01_gp0_sel[1].replicate(8) & cat(mask_en_7_4, mask_en_3_2, mask_en_1_1, mask_en_0_0))
    mx2_s2_15_8 <= (shx01_gp0_sel[1].replicate(8) & mask_en_15_8)
    mx2_s2 <= cat(mx2_s2_15_8, mx2_s2_7_0)
    mx2_s3_7_0 <= (shx01_gp0_sel[0].replicate(8) & cat(mask_en_7_4, mask_en_3_2, mask_en_1_1, mask_en_0_0))
    mx2_s3_15_8 <= (shx01_gp0_sel[0].replicate(8) & mask_en_15_8)
    mx2_s3 <= cat(mx2_s3_15_8, mx2_s3_7_0)
    mx2_d0_0_0 <= mx1[0]
    mx2_d0_1_1 <= mx1[1]
    mx2_d0_2_2 <= mx1[2]
    mx2_d0_3_3 <= mx1[3]
    mx2_d0_4_4 <= mx1[4]
    mx2_d0_5_5 <= mx1[5]
    mx2_d0_6_6 <= mx1[6]
    mx2_d0_7_7 <= mx1[7]
    mx2_d0_8_8 <= mx1[8]
    mx2_d0_9_9 <= mx1[9]
    mx2_d0_10_10 <= mx1[10]
    mx2_d0_11_11 <= mx1[11]
    mx2_d0_12_12 <= mx1[12]
    mx2_d0_13_13 <= mx1[13]
    mx2_d0_14_14 <= mx1[14]
    mx2_d0_15_15 <= mx1[15]
    mx2_d0 <= cat(
      mx2_d0_15_15, mx2_d0_14_14, mx2_d0_13_13, mx2_d0_12_12, mx2_d0_11_11, mx2_d0_10_10, mx2_d0_9_9,
      mx2_d0_8_8, mx2_d0_7_7, mx2_d0_6_6, mx2_d0_5_5, mx2_d0_4_4, mx2_d0_3_3, mx2_d0_2_2, mx2_d0_1_1,
      mx2_d0_0_0
    )
    mx2_d1_0_0 <= mx1[1]
    mx2_d1_1_1 <= mx1[2]
    mx2_d1_2_2 <= mx1[3]
    mx2_d1_3_3 <= mx1[4]
    mx2_d1_4_4 <= mx1[5]
    mx2_d1_5_5 <= mx1[6]
    mx2_d1_6_6 <= mx1[7]
    mx2_d1_7_7 <= mx1[8]
    mx2_d1_8_8 <= mx1[9]
    mx2_d1_9_9 <= mx1[10]
    mx2_d1_10_10 <= mx1[11]
    mx2_d1_11_11 <= mx1[12]
    mx2_d1_12_12 <= mx1[13]
    mx2_d1_13_13 <= mx1[14]
    mx2_d1_14_14 <= mx1[15]
    mx2_d1_15_15 <= mx1[0]
    mx2_d1 <= cat(
      mx2_d1_15_15, mx2_d1_14_14, mx2_d1_13_13, mx2_d1_12_12, mx2_d1_11_11, mx2_d1_10_10, mx2_d1_9_9,
      mx2_d1_8_8, mx2_d1_7_7, mx2_d1_6_6, mx2_d1_5_5, mx2_d1_4_4, mx2_d1_3_3, mx2_d1_2_2, mx2_d1_1_1,
      mx2_d1_0_0
    )
    mx2_d2_0_0 <= mx1[2]
    mx2_d2_1_1 <= mx1[3]
    mx2_d2_2_2 <= mx1[4]
    mx2_d2_3_3 <= mx1[5]
    mx2_d2_4_4 <= mx1[6]
    mx2_d2_5_5 <= mx1[7]
    mx2_d2_6_6 <= mx1[8]
    mx2_d2_7_7 <= mx1[9]
    mx2_d2_8_8 <= mx1[10]
    mx2_d2_9_9 <= mx1[11]
    mx2_d2_10_10 <= mx1[12]
    mx2_d2_11_11 <= mx1[13]
    mx2_d2_12_12 <= mx1[14]
    mx2_d2_13_13 <= mx1[15]
    mx2_d2_14_14 <= mx1[0]
    mx2_d2_15_15 <= mx1[1]
    mx2_d2 <= cat(
      mx2_d2_15_15, mx2_d2_14_14, mx2_d2_13_13, mx2_d2_12_12, mx2_d2_11_11, mx2_d2_10_10, mx2_d2_9_9,
      mx2_d2_8_8, mx2_d2_7_7, mx2_d2_6_6, mx2_d2_5_5, mx2_d2_4_4, mx2_d2_3_3, mx2_d2_2_2, mx2_d2_1_1,
      mx2_d2_0_0
    )
    mx2_d3_0_0 <= mx1[3]
    mx2_d3_1_1 <= mx1[4]
    mx2_d3_2_2 <= mx1[5]
    mx2_d3_3_3 <= mx1[6]
    mx2_d3_4_4 <= mx1[7]
    mx2_d3_5_5 <= mx1[8]
    mx2_d3_6_6 <= mx1[9]
    mx2_d3_7_7 <= mx1[10]
    mx2_d3_8_8 <= mx1[11]
    mx2_d3_9_9 <= mx1[12]
    mx2_d3_10_10 <= mx1[13]
    mx2_d3_11_11 <= mx1[14]
    mx2_d3_12_12 <= mx1[15]
    mx2_d3_13_13 <= mx1[0]
    mx2_d3_14_14 <= mx1[1]
    mx2_d3_15_15 <= mx1[2]
    mx2_d3 <= cat(
      mx2_d3_15_15, mx2_d3_14_14, mx2_d3_13_13, mx2_d3_12_12, mx2_d3_11_11, mx2_d3_10_10, mx2_d3_9_9,
      mx2_d3_8_8, mx2_d3_7_7, mx2_d3_6_6, mx2_d3_5_5, mx2_d3_4_4, mx2_d3_3_3, mx2_d3_2_2, mx2_d3_1_1,
      mx2_d3_0_0
    )
    sx2_s0_1_0 <= (shx01_sgn0_sel[3] & (~mask_q[2])).replicate(2)
    sx2_s0_5_2 <= shx01_sgn0_sel[3].replicate(4)
    sx2_s0 <= cat(sx2_s0_5_2, sx2_s0_1_0)
    sx2_s1_1_0 <= (shx01_sgn0_sel[2] & (~mask_q[2])).replicate(2)
    sx2_s1_5_2 <= shx01_sgn0_sel[2].replicate(4)
    sx2_s1 <= cat(sx2_s1_5_2, sx2_s1_1_0)
    sx2_s2_1_0 <= (shx01_sgn0_sel[1] & (~mask_q[2])).replicate(2)
    sx2_s2_5_2 <= shx01_sgn0_sel[1].replicate(4)
    sx2_s2 <= cat(sx2_s2_5_2, sx2_s2_1_0)
    sx2_s3_1_0 <= (shx01_sgn0_sel[0] & (~mask_q[2])).replicate(2)
    sx2_s3_5_2 <= shx01_sgn0_sel[0].replicate(4)
    sx2_s3 <= cat(sx2_s3_5_2, sx2_s3_1_0)
    sx2_d0_0_0 <= sx1[3]
    sx2_d0_1_1 <= sx1[3]
    sx2_d0_2_2 <= sx1[3]
    sx2_d0_3_3 <= sx1[7]
    sx2_d0_4_4 <= sx1[7]
    sx2_d0_5_5 <= sx1[7]
    sx2_d0 <= cat(sx2_d0_5_5, sx2_d0_4_4, sx2_d0_3_3, sx2_d0_2_2, sx2_d0_1_1, sx2_d0_0_0)
    sx2_d1_0_0 <= sx1[2]
    sx2_d1_1_1 <= sx1[2]
    sx2_d1_2_2 <= sx1[2]
    sx2_d1_3_3 <= sx1[6]
    sx2_d1_4_4 <= sx1[6]
    sx2_d1_5_5 <= sx1[6]
    sx2_d1 <= cat(sx2_d1_5_5, sx2_d1_4_4, sx2_d1_3_3, sx2_d1_2_2, sx2_d1_1_1, sx2_d1_0_0)
    sx2_d2_0_0 <= sx1[1]
    sx2_d2_1_1 <= sx1[1]
    sx2_d2_2_2 <= sx1[1]
    sx2_d2_3_3 <= sx1[5]
    sx2_d2_4_4 <= sx1[5]
    sx2_d2_5_5 <= sx1[5]
    sx2_d2 <= cat(sx2_d2_5_5, sx2_d2_4_4, sx2_d2_3_3, sx2_d2_2_2, sx2_d2_1_1, sx2_d2_0_0)
    sx2_d3_0_0 <= sx1[0]
    sx2_d3_1_1 <= sx1[0]
    sx2_d3_2_2 <= sx1[0]
    sx2_d3_3_3 <= sx1[4]
    sx2_d3_4_4 <= sx1[4]
    sx2_d3_5_5 <= sx1[4]
    sx2_d3 <= cat(sx2_d3_5_5, sx2_d3_4_4, sx2_d3_3_3, sx2_d3_2_2, sx2_d3_1_1, sx2_d3_0_0)
    sov <= cat(
      bele_gp0_lat_scanout, be_shx04_gp0_lat_scanout, le_shx04_gp0_lat_scanout,
      be_shx01_gp0_lat_scanout, le_shx01_gp0_lat_scanout, mask_lat_scanout, be_shx04_sgn0_lat_scanout,
      be_shx01_sgn0_lat_scanout, le_shx04_sgn0_lat_scanout, le_shx01_sgn0_lat_scanout
    )
  end
end
