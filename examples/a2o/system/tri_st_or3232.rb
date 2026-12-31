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
# //  Description:  XU ALU or reduce component
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_or3232.v:34 (fixed configuration)
class TriStOr3232 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_or3232"
  end

  input :d, width: 64
  output :or_hi_b
  output :or_lo_b

  wire :or_lv1_b, width: 32
  wire :or_lv2, width: 16
  wire :or_lv3_b, width: 8
  wire :or_lv4, width: 4
  wire :or_lv5_b, width: 2
  wire :or_lv1_b_0_0
  wire :or_lv1_b_1_1
  wire :or_lv1_b_2_2
  wire :or_lv1_b_3_3
  wire :or_lv1_b_4_4
  wire :or_lv1_b_5_5
  wire :or_lv1_b_6_6
  wire :or_lv1_b_7_7
  wire :or_lv1_b_8_8
  wire :or_lv1_b_9_9
  wire :or_lv1_b_10_10
  wire :or_lv1_b_11_11
  wire :or_lv1_b_12_12
  wire :or_lv1_b_13_13
  wire :or_lv1_b_14_14
  wire :or_lv1_b_15_15
  wire :or_lv1_b_16_16
  wire :or_lv1_b_17_17
  wire :or_lv1_b_18_18
  wire :or_lv1_b_19_19
  wire :or_lv1_b_20_20
  wire :or_lv1_b_21_21
  wire :or_lv1_b_22_22
  wire :or_lv1_b_23_23
  wire :or_lv1_b_24_24
  wire :or_lv1_b_25_25
  wire :or_lv1_b_26_26
  wire :or_lv1_b_27_27
  wire :or_lv1_b_28_28
  wire :or_lv1_b_29_29
  wire :or_lv1_b_30_30
  wire :or_lv1_b_31_31
  wire :or_lv2_0_0
  wire :or_lv2_1_1
  wire :or_lv2_2_2
  wire :or_lv2_3_3
  wire :or_lv2_4_4
  wire :or_lv2_5_5
  wire :or_lv2_6_6
  wire :or_lv2_7_7
  wire :or_lv2_8_8
  wire :or_lv2_9_9
  wire :or_lv2_10_10
  wire :or_lv2_11_11
  wire :or_lv2_12_12
  wire :or_lv2_13_13
  wire :or_lv2_14_14
  wire :or_lv2_15_15
  wire :or_lv3_b_0_0
  wire :or_lv3_b_1_1
  wire :or_lv3_b_2_2
  wire :or_lv3_b_3_3
  wire :or_lv3_b_4_4
  wire :or_lv3_b_5_5
  wire :or_lv3_b_6_6
  wire :or_lv3_b_7_7
  wire :or_lv4_0_0
  wire :or_lv4_1_1
  wire :or_lv4_2_2
  wire :or_lv4_3_3
  wire :or_lv5_b_0_0
  wire :or_lv5_b_1_1

  behavior do
    or_hi_b <= or_lv5_b_1_1
    or_lo_b <= or_lv5_b_0_0
    or_lv1_b_0_0 <= (~(d[1] | d[0]))
    or_lv1_b_1_1 <= (~(d[3] | d[2]))
    or_lv1_b_2_2 <= (~(d[5] | d[4]))
    or_lv1_b_3_3 <= (~(d[7] | d[6]))
    or_lv1_b_4_4 <= (~(d[9] | d[8]))
    or_lv1_b_5_5 <= (~(d[11] | d[10]))
    or_lv1_b_6_6 <= (~(d[13] | d[12]))
    or_lv1_b_7_7 <= (~(d[15] | d[14]))
    or_lv1_b_8_8 <= (~(d[17] | d[16]))
    or_lv1_b_9_9 <= (~(d[19] | d[18]))
    or_lv1_b_10_10 <= (~(d[21] | d[20]))
    or_lv1_b_11_11 <= (~(d[23] | d[22]))
    or_lv1_b_12_12 <= (~(d[25] | d[24]))
    or_lv1_b_13_13 <= (~(d[27] | d[26]))
    or_lv1_b_14_14 <= (~(d[29] | d[28]))
    or_lv1_b_15_15 <= (~(d[31] | d[30]))
    or_lv1_b_16_16 <= (~(d[33] | d[32]))
    or_lv1_b_17_17 <= (~(d[35] | d[34]))
    or_lv1_b_18_18 <= (~(d[37] | d[36]))
    or_lv1_b_19_19 <= (~(d[39] | d[38]))
    or_lv1_b_20_20 <= (~(d[41] | d[40]))
    or_lv1_b_21_21 <= (~(d[43] | d[42]))
    or_lv1_b_22_22 <= (~(d[45] | d[44]))
    or_lv1_b_23_23 <= (~(d[47] | d[46]))
    or_lv1_b_24_24 <= (~(d[49] | d[48]))
    or_lv1_b_25_25 <= (~(d[51] | d[50]))
    or_lv1_b_26_26 <= (~(d[53] | d[52]))
    or_lv1_b_27_27 <= (~(d[55] | d[54]))
    or_lv1_b_28_28 <= (~(d[57] | d[56]))
    or_lv1_b_29_29 <= (~(d[59] | d[58]))
    or_lv1_b_30_30 <= (~(d[61] | d[60]))
    or_lv1_b_31_31 <= (~(d[63] | d[62]))
    or_lv1_b <= cat(
      or_lv1_b_31_31, or_lv1_b_30_30, or_lv1_b_29_29, or_lv1_b_28_28, or_lv1_b_27_27, or_lv1_b_26_26,
      or_lv1_b_25_25, or_lv1_b_24_24, or_lv1_b_23_23, or_lv1_b_22_22, or_lv1_b_21_21, or_lv1_b_20_20,
      or_lv1_b_19_19, or_lv1_b_18_18, or_lv1_b_17_17, or_lv1_b_16_16, or_lv1_b_15_15, or_lv1_b_14_14,
      or_lv1_b_13_13, or_lv1_b_12_12, or_lv1_b_11_11, or_lv1_b_10_10, or_lv1_b_9_9, or_lv1_b_8_8,
      or_lv1_b_7_7, or_lv1_b_6_6, or_lv1_b_5_5, or_lv1_b_4_4, or_lv1_b_3_3, or_lv1_b_2_2,
      or_lv1_b_1_1, or_lv1_b_0_0
    )
    or_lv2_0_0 <= (~(or_lv1_b_1_1 & or_lv1_b_0_0))
    or_lv2_1_1 <= (~(or_lv1_b_3_3 & or_lv1_b_2_2))
    or_lv2_2_2 <= (~(or_lv1_b_5_5 & or_lv1_b_4_4))
    or_lv2_3_3 <= (~(or_lv1_b_7_7 & or_lv1_b_6_6))
    or_lv2_4_4 <= (~(or_lv1_b_9_9 & or_lv1_b_8_8))
    or_lv2_5_5 <= (~(or_lv1_b_11_11 & or_lv1_b_10_10))
    or_lv2_6_6 <= (~(or_lv1_b_13_13 & or_lv1_b_12_12))
    or_lv2_7_7 <= (~(or_lv1_b_15_15 & or_lv1_b_14_14))
    or_lv2_8_8 <= (~(or_lv1_b_17_17 & or_lv1_b_16_16))
    or_lv2_9_9 <= (~(or_lv1_b_19_19 & or_lv1_b_18_18))
    or_lv2_10_10 <= (~(or_lv1_b_21_21 & or_lv1_b_20_20))
    or_lv2_11_11 <= (~(or_lv1_b_23_23 & or_lv1_b_22_22))
    or_lv2_12_12 <= (~(or_lv1_b_25_25 & or_lv1_b_24_24))
    or_lv2_13_13 <= (~(or_lv1_b_27_27 & or_lv1_b_26_26))
    or_lv2_14_14 <= (~(or_lv1_b_29_29 & or_lv1_b_28_28))
    or_lv2_15_15 <= (~(or_lv1_b_31_31 & or_lv1_b_30_30))
    or_lv2 <= cat(
      or_lv2_15_15, or_lv2_14_14, or_lv2_13_13, or_lv2_12_12, or_lv2_11_11, or_lv2_10_10, or_lv2_9_9,
      or_lv2_8_8, or_lv2_7_7, or_lv2_6_6, or_lv2_5_5, or_lv2_4_4, or_lv2_3_3, or_lv2_2_2, or_lv2_1_1,
      or_lv2_0_0
    )
    or_lv3_b_0_0 <= (~(or_lv2_1_1 | or_lv2_0_0))
    or_lv3_b_1_1 <= (~(or_lv2_3_3 | or_lv2_2_2))
    or_lv3_b_2_2 <= (~(or_lv2_5_5 | or_lv2_4_4))
    or_lv3_b_3_3 <= (~(or_lv2_7_7 | or_lv2_6_6))
    or_lv3_b_4_4 <= (~(or_lv2_9_9 | or_lv2_8_8))
    or_lv3_b_5_5 <= (~(or_lv2_11_11 | or_lv2_10_10))
    or_lv3_b_6_6 <= (~(or_lv2_13_13 | or_lv2_12_12))
    or_lv3_b_7_7 <= (~(or_lv2_15_15 | or_lv2_14_14))
    or_lv3_b <= cat(
      or_lv3_b_7_7, or_lv3_b_6_6, or_lv3_b_5_5, or_lv3_b_4_4, or_lv3_b_3_3, or_lv3_b_2_2,
      or_lv3_b_1_1, or_lv3_b_0_0
    )
    or_lv4_0_0 <= (~(or_lv3_b_1_1 & or_lv3_b_0_0))
    or_lv4_1_1 <= (~(or_lv3_b_3_3 & or_lv3_b_2_2))
    or_lv4_2_2 <= (~(or_lv3_b_5_5 & or_lv3_b_4_4))
    or_lv4_3_3 <= (~(or_lv3_b_7_7 & or_lv3_b_6_6))
    or_lv4 <= cat(or_lv4_3_3, or_lv4_2_2, or_lv4_1_1, or_lv4_0_0)
    or_lv5_b_0_0 <= (~(or_lv4_1_1 | or_lv4_0_0))
    or_lv5_b_1_1 <= (~(or_lv4_3_3 | or_lv4_2_2))
    or_lv5_b <= cat(or_lv5_b_1_1, or_lv5_b_0_0)
  end
end
