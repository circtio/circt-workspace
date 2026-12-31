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
# //  Description:  Unaligned Data Rotate to the Left
# //
# //*****************************************************************************
#
# // ##########################################################################################
# // Contents
# // 1) 16 bit Unaligned Rotate to the Left Rotator
# // 2) Little/Big Endian Support
# // ##########################################################################################

# dev/verilog/trilib/tri_rot16_lu.v:41 (fixed configuration)
class TriRot16Lu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_rot16_lu"
  end

  input :rot_sel1, width: 8
  input :rot_sel2, width: 8
  input :rot_sel3, width: 8
  input :rot_data, width: 16
  output :data_rot, width: 16
  input :vdd
  input :gnd

  wire :mxbele_d0, width: 16
  wire :mxbele_d1, width: 16
  wire :bele_s0, width: 16
  wire :bele_s1, width: 16
  wire :mxbele_b, width: 16
  wire :mxbele, width: 16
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
  wire :mx1_0_b, width: 16
  wire :mx1_1_b, width: 16
  wire :mx1, width: 16
  wire :mx2_0_b, width: 16
  wire :mx2_1_b, width: 16
  wire :mx2, width: 16
  wire :unused
  wire :mxbele_b_0_y, width: 16
  wire :mxbele_0_y, width: 16
  wire :mx1_0_b_0_y, width: 16
  wire :mx1_1_b_0_y, width: 16
  wire :mx1_0_y, width: 16
  wire :mx2_0_b_0_y, width: 16
  wire :mx2_1_b_0_y, width: 16
  wire :mx2_0_y, width: 16
  wire :bele_s0_3_0, width: 4
  wire :bele_s0_7_4, width: 4
  wire :bele_s0_11_8, width: 4
  wire :bele_s0_15_12, width: 4
  wire :bele_s1_3_0, width: 4
  wire :bele_s1_7_4, width: 4
  wire :bele_s1_11_8, width: 4
  wire :bele_s1_15_12, width: 4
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
  wire :mx1_s0_7_0, width: 8
  wire :mx1_s0_15_8, width: 8
  wire :mx1_s1_7_0, width: 8
  wire :mx1_s1_15_8, width: 8
  wire :mx1_s2_7_0, width: 8
  wire :mx1_s2_15_8, width: 8
  wire :mx1_s3_7_0, width: 8
  wire :mx1_s3_15_8, width: 8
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

  behavior do
    unused <= (vdd | gnd)
    data_rot <= mx2
    mxbele_b <= mxbele_b_0_y
    mxbele <= mxbele_0_y
    mx1_0_b <= mx1_0_b_0_y
    mx1_1_b <= mx1_1_b_0_y
    mx1 <= mx1_0_y
    mx2_0_b <= mx2_0_b_0_y
    mx2_1_b <= mx2_1_b_0_y
    mx2 <= mx2_0_y
    bele_s0_3_0 <= rot_sel1[1].replicate(4)
    bele_s0_7_4 <= rot_sel1[3].replicate(4)
    bele_s0_11_8 <= rot_sel1[5].replicate(4)
    bele_s0_15_12 <= rot_sel1[7].replicate(4)
    bele_s0 <= cat(bele_s0_15_12, bele_s0_11_8, bele_s0_7_4, bele_s0_3_0)
    bele_s1_3_0 <= rot_sel1[0].replicate(4)
    bele_s1_7_4 <= rot_sel1[2].replicate(4)
    bele_s1_11_8 <= rot_sel1[4].replicate(4)
    bele_s1_15_12 <= rot_sel1[6].replicate(4)
    bele_s1 <= cat(bele_s1_15_12, bele_s1_11_8, bele_s1_7_4, bele_s1_3_0)
    mxbele_d0_0_0 <= rot_data[0]
    mxbele_d0_1_1 <= rot_data[1]
    mxbele_d0_2_2 <= rot_data[2]
    mxbele_d0_3_3 <= rot_data[3]
    mxbele_d0_4_4 <= rot_data[4]
    mxbele_d0_5_5 <= rot_data[5]
    mxbele_d0_6_6 <= rot_data[6]
    mxbele_d0_7_7 <= rot_data[7]
    mxbele_d0_8_8 <= rot_data[8]
    mxbele_d0_9_9 <= rot_data[9]
    mxbele_d0_10_10 <= rot_data[10]
    mxbele_d0_11_11 <= rot_data[11]
    mxbele_d0_12_12 <= rot_data[12]
    mxbele_d0_13_13 <= rot_data[13]
    mxbele_d0_14_14 <= rot_data[14]
    mxbele_d0_15_15 <= rot_data[15]
    mxbele_d0 <= cat(
      mxbele_d0_15_15, mxbele_d0_14_14, mxbele_d0_13_13, mxbele_d0_12_12, mxbele_d0_11_11,
      mxbele_d0_10_10, mxbele_d0_9_9, mxbele_d0_8_8, mxbele_d0_7_7, mxbele_d0_6_6, mxbele_d0_5_5,
      mxbele_d0_4_4, mxbele_d0_3_3, mxbele_d0_2_2, mxbele_d0_1_1, mxbele_d0_0_0
    )
    mxbele_d1_0_0 <= rot_data[15]
    mxbele_d1_1_1 <= rot_data[14]
    mxbele_d1_2_2 <= rot_data[13]
    mxbele_d1_3_3 <= rot_data[12]
    mxbele_d1_4_4 <= rot_data[11]
    mxbele_d1_5_5 <= rot_data[10]
    mxbele_d1_6_6 <= rot_data[9]
    mxbele_d1_7_7 <= rot_data[8]
    mxbele_d1_8_8 <= rot_data[7]
    mxbele_d1_9_9 <= rot_data[6]
    mxbele_d1_10_10 <= rot_data[5]
    mxbele_d1_11_11 <= rot_data[4]
    mxbele_d1_12_12 <= rot_data[3]
    mxbele_d1_13_13 <= rot_data[2]
    mxbele_d1_14_14 <= rot_data[1]
    mxbele_d1_15_15 <= rot_data[0]
    mxbele_d1 <= cat(
      mxbele_d1_15_15, mxbele_d1_14_14, mxbele_d1_13_13, mxbele_d1_12_12, mxbele_d1_11_11,
      mxbele_d1_10_10, mxbele_d1_9_9, mxbele_d1_8_8, mxbele_d1_7_7, mxbele_d1_6_6, mxbele_d1_5_5,
      mxbele_d1_4_4, mxbele_d1_3_3, mxbele_d1_2_2, mxbele_d1_1_1, mxbele_d1_0_0
    )
    mx1_s0_7_0 <= rot_sel2[3].replicate(8)
    mx1_s0_15_8 <= rot_sel2[7].replicate(8)
    mx1_s0 <= cat(mx1_s0_15_8, mx1_s0_7_0)
    mx1_s1_7_0 <= rot_sel2[2].replicate(8)
    mx1_s1_15_8 <= rot_sel2[6].replicate(8)
    mx1_s1 <= cat(mx1_s1_15_8, mx1_s1_7_0)
    mx1_s2_7_0 <= rot_sel2[1].replicate(8)
    mx1_s2_15_8 <= rot_sel2[5].replicate(8)
    mx1_s2 <= cat(mx1_s2_15_8, mx1_s2_7_0)
    mx1_s3_7_0 <= rot_sel2[0].replicate(8)
    mx1_s3_15_8 <= rot_sel2[4].replicate(8)
    mx1_s3 <= cat(mx1_s3_15_8, mx1_s3_7_0)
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
    mx1_d1_0_0 <= mxbele[12]
    mx1_d1_1_1 <= mxbele[13]
    mx1_d1_2_2 <= mxbele[14]
    mx1_d1_3_3 <= mxbele[15]
    mx1_d1_4_4 <= mxbele[0]
    mx1_d1_5_5 <= mxbele[1]
    mx1_d1_6_6 <= mxbele[2]
    mx1_d1_7_7 <= mxbele[3]
    mx1_d1_8_8 <= mxbele[4]
    mx1_d1_9_9 <= mxbele[5]
    mx1_d1_10_10 <= mxbele[6]
    mx1_d1_11_11 <= mxbele[7]
    mx1_d1_12_12 <= mxbele[8]
    mx1_d1_13_13 <= mxbele[9]
    mx1_d1_14_14 <= mxbele[10]
    mx1_d1_15_15 <= mxbele[11]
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
    mx1_d3_0_0 <= mxbele[4]
    mx1_d3_1_1 <= mxbele[5]
    mx1_d3_2_2 <= mxbele[6]
    mx1_d3_3_3 <= mxbele[7]
    mx1_d3_4_4 <= mxbele[8]
    mx1_d3_5_5 <= mxbele[9]
    mx1_d3_6_6 <= mxbele[10]
    mx1_d3_7_7 <= mxbele[11]
    mx1_d3_8_8 <= mxbele[12]
    mx1_d3_9_9 <= mxbele[13]
    mx1_d3_10_10 <= mxbele[14]
    mx1_d3_11_11 <= mxbele[15]
    mx1_d3_12_12 <= mxbele[0]
    mx1_d3_13_13 <= mxbele[1]
    mx1_d3_14_14 <= mxbele[2]
    mx1_d3_15_15 <= mxbele[3]
    mx1_d3 <= cat(
      mx1_d3_15_15, mx1_d3_14_14, mx1_d3_13_13, mx1_d3_12_12, mx1_d3_11_11, mx1_d3_10_10, mx1_d3_9_9,
      mx1_d3_8_8, mx1_d3_7_7, mx1_d3_6_6, mx1_d3_5_5, mx1_d3_4_4, mx1_d3_3_3, mx1_d3_2_2, mx1_d3_1_1,
      mx1_d3_0_0
    )
    mx2_s0_7_0 <= rot_sel3[3].replicate(8)
    mx2_s0_15_8 <= rot_sel3[7].replicate(8)
    mx2_s0 <= cat(mx2_s0_15_8, mx2_s0_7_0)
    mx2_s1_7_0 <= rot_sel3[2].replicate(8)
    mx2_s1_15_8 <= rot_sel3[6].replicate(8)
    mx2_s1 <= cat(mx2_s1_15_8, mx2_s1_7_0)
    mx2_s2_7_0 <= rot_sel3[1].replicate(8)
    mx2_s2_15_8 <= rot_sel3[5].replicate(8)
    mx2_s2 <= cat(mx2_s2_15_8, mx2_s2_7_0)
    mx2_s3_7_0 <= rot_sel3[0].replicate(8)
    mx2_s3_15_8 <= rot_sel3[4].replicate(8)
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
    mx2_d1_0_0 <= mx1[15]
    mx2_d1_1_1 <= mx1[0]
    mx2_d1_2_2 <= mx1[1]
    mx2_d1_3_3 <= mx1[2]
    mx2_d1_4_4 <= mx1[3]
    mx2_d1_5_5 <= mx1[4]
    mx2_d1_6_6 <= mx1[5]
    mx2_d1_7_7 <= mx1[6]
    mx2_d1_8_8 <= mx1[7]
    mx2_d1_9_9 <= mx1[8]
    mx2_d1_10_10 <= mx1[9]
    mx2_d1_11_11 <= mx1[10]
    mx2_d1_12_12 <= mx1[11]
    mx2_d1_13_13 <= mx1[12]
    mx2_d1_14_14 <= mx1[13]
    mx2_d1_15_15 <= mx1[14]
    mx2_d1 <= cat(
      mx2_d1_15_15, mx2_d1_14_14, mx2_d1_13_13, mx2_d1_12_12, mx2_d1_11_11, mx2_d1_10_10, mx2_d1_9_9,
      mx2_d1_8_8, mx2_d1_7_7, mx2_d1_6_6, mx2_d1_5_5, mx2_d1_4_4, mx2_d1_3_3, mx2_d1_2_2, mx2_d1_1_1,
      mx2_d1_0_0
    )
    mx2_d2_0_0 <= mx1[14]
    mx2_d2_1_1 <= mx1[15]
    mx2_d2_2_2 <= mx1[0]
    mx2_d2_3_3 <= mx1[1]
    mx2_d2_4_4 <= mx1[2]
    mx2_d2_5_5 <= mx1[3]
    mx2_d2_6_6 <= mx1[4]
    mx2_d2_7_7 <= mx1[5]
    mx2_d2_8_8 <= mx1[6]
    mx2_d2_9_9 <= mx1[7]
    mx2_d2_10_10 <= mx1[8]
    mx2_d2_11_11 <= mx1[9]
    mx2_d2_12_12 <= mx1[10]
    mx2_d2_13_13 <= mx1[11]
    mx2_d2_14_14 <= mx1[12]
    mx2_d2_15_15 <= mx1[13]
    mx2_d2 <= cat(
      mx2_d2_15_15, mx2_d2_14_14, mx2_d2_13_13, mx2_d2_12_12, mx2_d2_11_11, mx2_d2_10_10, mx2_d2_9_9,
      mx2_d2_8_8, mx2_d2_7_7, mx2_d2_6_6, mx2_d2_5_5, mx2_d2_4_4, mx2_d2_3_3, mx2_d2_2_2, mx2_d2_1_1,
      mx2_d2_0_0
    )
    mx2_d3_0_0 <= mx1[13]
    mx2_d3_1_1 <= mx1[14]
    mx2_d3_2_2 <= mx1[15]
    mx2_d3_3_3 <= mx1[0]
    mx2_d3_4_4 <= mx1[1]
    mx2_d3_5_5 <= mx1[2]
    mx2_d3_6_6 <= mx1[3]
    mx2_d3_7_7 <= mx1[4]
    mx2_d3_8_8 <= mx1[5]
    mx2_d3_9_9 <= mx1[6]
    mx2_d3_10_10 <= mx1[7]
    mx2_d3_11_11 <= mx1[8]
    mx2_d3_12_12 <= mx1[9]
    mx2_d3_13_13 <= mx1[10]
    mx2_d3_14_14 <= mx1[11]
    mx2_d3_15_15 <= mx1[12]
    mx2_d3 <= cat(
      mx2_d3_15_15, mx2_d3_14_14, mx2_d3_13_13, mx2_d3_12_12, mx2_d3_11_11, mx2_d3_10_10, mx2_d3_9_9,
      mx2_d3_8_8, mx2_d3_7_7, mx2_d3_6_6, mx2_d3_5_5, mx2_d3_4_4, mx2_d3_3_3, mx2_d3_2_2, mx2_d3_1_1,
      mx2_d3_0_0
    )
  end
end
