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
# // *!****************************************************************
# // *! FILENAME    : tri_aoi22.v
# // *! DESCRIPTION : AOI22 gate
# // *!
# // *!****************************************************************

# dev/verilog/trilib/tri_aoi22.v:39 (fixed configuration)
class TriAoi22 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_aoi22"
  end

  output :y, width: 16
  input :a0, width: 16
  input :a1, width: 16
  input :b0, width: 16
  input :b1, width: 16

  wire :outA, width: 16
  wire :outB, width: 16
  wire :outA_0_0
  wire :outA_1_1
  wire :outA_2_2
  wire :outA_3_3
  wire :outA_4_4
  wire :outA_5_5
  wire :outA_6_6
  wire :outA_7_7
  wire :outA_8_8
  wire :outA_9_9
  wire :outA_10_10
  wire :outA_11_11
  wire :outA_12_12
  wire :outA_13_13
  wire :outA_14_14
  wire :outA_15_15
  wire :outB_0_0
  wire :outB_1_1
  wire :outB_2_2
  wire :outB_3_3
  wire :outB_4_4
  wire :outB_5_5
  wire :outB_6_6
  wire :outB_7_7
  wire :outB_8_8
  wire :outB_9_9
  wire :outB_10_10
  wire :outB_11_11
  wire :outB_12_12
  wire :outB_13_13
  wire :outB_14_14
  wire :outB_15_15
  wire :y_0_0
  wire :y_1_1
  wire :y_2_2
  wire :y_3_3
  wire :y_4_4
  wire :y_5_5
  wire :y_6_6
  wire :y_7_7
  wire :y_8_8
  wire :y_9_9
  wire :y_10_10
  wire :y_11_11
  wire :y_12_12
  wire :y_13_13
  wire :y_14_14
  wire :y_15_15

  behavior do
    outA_0_0 <= (a0[0] & a1[0])
    outA_1_1 <= (a0[1] & a1[1])
    outA_2_2 <= (a0[2] & a1[2])
    outA_3_3 <= (a0[3] & a1[3])
    outA_4_4 <= (a0[4] & a1[4])
    outA_5_5 <= (a0[5] & a1[5])
    outA_6_6 <= (a0[6] & a1[6])
    outA_7_7 <= (a0[7] & a1[7])
    outA_8_8 <= (a0[8] & a1[8])
    outA_9_9 <= (a0[9] & a1[9])
    outA_10_10 <= (a0[10] & a1[10])
    outA_11_11 <= (a0[11] & a1[11])
    outA_12_12 <= (a0[12] & a1[12])
    outA_13_13 <= (a0[13] & a1[13])
    outA_14_14 <= (a0[14] & a1[14])
    outA_15_15 <= (a0[15] & a1[15])
    outA <= cat(
      outA_15_15, outA_14_14, outA_13_13, outA_12_12, outA_11_11, outA_10_10, outA_9_9, outA_8_8,
      outA_7_7, outA_6_6, outA_5_5, outA_4_4, outA_3_3, outA_2_2, outA_1_1, outA_0_0
    )
    outB_0_0 <= (b0[0] & b1[0])
    outB_1_1 <= (b0[1] & b1[1])
    outB_2_2 <= (b0[2] & b1[2])
    outB_3_3 <= (b0[3] & b1[3])
    outB_4_4 <= (b0[4] & b1[4])
    outB_5_5 <= (b0[5] & b1[5])
    outB_6_6 <= (b0[6] & b1[6])
    outB_7_7 <= (b0[7] & b1[7])
    outB_8_8 <= (b0[8] & b1[8])
    outB_9_9 <= (b0[9] & b1[9])
    outB_10_10 <= (b0[10] & b1[10])
    outB_11_11 <= (b0[11] & b1[11])
    outB_12_12 <= (b0[12] & b1[12])
    outB_13_13 <= (b0[13] & b1[13])
    outB_14_14 <= (b0[14] & b1[14])
    outB_15_15 <= (b0[15] & b1[15])
    outB <= cat(
      outB_15_15, outB_14_14, outB_13_13, outB_12_12, outB_11_11, outB_10_10, outB_9_9, outB_8_8,
      outB_7_7, outB_6_6, outB_5_5, outB_4_4, outB_3_3, outB_2_2, outB_1_1, outB_0_0
    )
    y_0_0 <= (~(outA_0_0 | outB_0_0))
    y_1_1 <= (~(outA_1_1 | outB_1_1))
    y_2_2 <= (~(outA_2_2 | outB_2_2))
    y_3_3 <= (~(outA_3_3 | outB_3_3))
    y_4_4 <= (~(outA_4_4 | outB_4_4))
    y_5_5 <= (~(outA_5_5 | outB_5_5))
    y_6_6 <= (~(outA_6_6 | outB_6_6))
    y_7_7 <= (~(outA_7_7 | outB_7_7))
    y_8_8 <= (~(outA_8_8 | outB_8_8))
    y_9_9 <= (~(outA_9_9 | outB_9_9))
    y_10_10 <= (~(outA_10_10 | outB_10_10))
    y_11_11 <= (~(outA_11_11 | outB_11_11))
    y_12_12 <= (~(outA_12_12 | outB_12_12))
    y_13_13 <= (~(outA_13_13 | outB_13_13))
    y_14_14 <= (~(outA_14_14 | outB_14_14))
    y_15_15 <= (~(outA_15_15 | outB_15_15))
    y <= cat(
      y_15_15, y_14_14, y_13_13, y_12_12, y_11_11, y_10_10, y_9_9, y_8_8, y_7_7, y_6_6, y_5_5, y_4_4,
      y_3_3, y_2_2, y_1_1, y_0_0
    )
  end
end
