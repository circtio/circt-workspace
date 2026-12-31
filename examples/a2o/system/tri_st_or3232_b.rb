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
# //  Description:  XU Merge Or-Reduce Component
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_or3232_b.v:34 (fixed configuration)
class TriStOr3232B < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_or3232_b"
  end

  input :d_b, width: 64
  output :or_hi
  output :or_lo

  wire :ca_or_lv1, width: 32
  wire :ca_or_lv2_b, width: 16
  wire :ca_or_lv3, width: 8
  wire :ca_or_lv4_b, width: 4
  wire :ca_or_lv5, width: 2
  wire :ca_or_lv1_0_0
  wire :ca_or_lv1_1_1
  wire :ca_or_lv1_2_2
  wire :ca_or_lv1_3_3
  wire :ca_or_lv1_4_4
  wire :ca_or_lv1_5_5
  wire :ca_or_lv1_6_6
  wire :ca_or_lv1_7_7
  wire :ca_or_lv1_8_8
  wire :ca_or_lv1_9_9
  wire :ca_or_lv1_10_10
  wire :ca_or_lv1_11_11
  wire :ca_or_lv1_12_12
  wire :ca_or_lv1_13_13
  wire :ca_or_lv1_14_14
  wire :ca_or_lv1_15_15
  wire :ca_or_lv1_16_16
  wire :ca_or_lv1_17_17
  wire :ca_or_lv1_18_18
  wire :ca_or_lv1_19_19
  wire :ca_or_lv1_20_20
  wire :ca_or_lv1_21_21
  wire :ca_or_lv1_22_22
  wire :ca_or_lv1_23_23
  wire :ca_or_lv1_24_24
  wire :ca_or_lv1_25_25
  wire :ca_or_lv1_26_26
  wire :ca_or_lv1_27_27
  wire :ca_or_lv1_28_28
  wire :ca_or_lv1_29_29
  wire :ca_or_lv1_30_30
  wire :ca_or_lv1_31_31
  wire :ca_or_lv2_b_0_0
  wire :ca_or_lv2_b_1_1
  wire :ca_or_lv2_b_2_2
  wire :ca_or_lv2_b_3_3
  wire :ca_or_lv2_b_4_4
  wire :ca_or_lv2_b_5_5
  wire :ca_or_lv2_b_6_6
  wire :ca_or_lv2_b_7_7
  wire :ca_or_lv2_b_8_8
  wire :ca_or_lv2_b_9_9
  wire :ca_or_lv2_b_10_10
  wire :ca_or_lv2_b_11_11
  wire :ca_or_lv2_b_12_12
  wire :ca_or_lv2_b_13_13
  wire :ca_or_lv2_b_14_14
  wire :ca_or_lv2_b_15_15
  wire :ca_or_lv3_0_0
  wire :ca_or_lv3_1_1
  wire :ca_or_lv3_2_2
  wire :ca_or_lv3_3_3
  wire :ca_or_lv3_4_4
  wire :ca_or_lv3_5_5
  wire :ca_or_lv3_6_6
  wire :ca_or_lv3_7_7
  wire :ca_or_lv4_b_0_0
  wire :ca_or_lv4_b_1_1
  wire :ca_or_lv4_b_2_2
  wire :ca_or_lv4_b_3_3
  wire :ca_or_lv5_0_0
  wire :ca_or_lv5_1_1

  behavior do
    or_hi <= ca_or_lv5_1_1
    or_lo <= ca_or_lv5_0_0
    ca_or_lv1_0_0 <= (~(d_b[1] & d_b[0]))
    ca_or_lv1_1_1 <= (~(d_b[3] & d_b[2]))
    ca_or_lv1_2_2 <= (~(d_b[5] & d_b[4]))
    ca_or_lv1_3_3 <= (~(d_b[7] & d_b[6]))
    ca_or_lv1_4_4 <= (~(d_b[9] & d_b[8]))
    ca_or_lv1_5_5 <= (~(d_b[11] & d_b[10]))
    ca_or_lv1_6_6 <= (~(d_b[13] & d_b[12]))
    ca_or_lv1_7_7 <= (~(d_b[15] & d_b[14]))
    ca_or_lv1_8_8 <= (~(d_b[17] & d_b[16]))
    ca_or_lv1_9_9 <= (~(d_b[19] & d_b[18]))
    ca_or_lv1_10_10 <= (~(d_b[21] & d_b[20]))
    ca_or_lv1_11_11 <= (~(d_b[23] & d_b[22]))
    ca_or_lv1_12_12 <= (~(d_b[25] & d_b[24]))
    ca_or_lv1_13_13 <= (~(d_b[27] & d_b[26]))
    ca_or_lv1_14_14 <= (~(d_b[29] & d_b[28]))
    ca_or_lv1_15_15 <= (~(d_b[31] & d_b[30]))
    ca_or_lv1_16_16 <= (~(d_b[33] & d_b[32]))
    ca_or_lv1_17_17 <= (~(d_b[35] & d_b[34]))
    ca_or_lv1_18_18 <= (~(d_b[37] & d_b[36]))
    ca_or_lv1_19_19 <= (~(d_b[39] & d_b[38]))
    ca_or_lv1_20_20 <= (~(d_b[41] & d_b[40]))
    ca_or_lv1_21_21 <= (~(d_b[43] & d_b[42]))
    ca_or_lv1_22_22 <= (~(d_b[45] & d_b[44]))
    ca_or_lv1_23_23 <= (~(d_b[47] & d_b[46]))
    ca_or_lv1_24_24 <= (~(d_b[49] & d_b[48]))
    ca_or_lv1_25_25 <= (~(d_b[51] & d_b[50]))
    ca_or_lv1_26_26 <= (~(d_b[53] & d_b[52]))
    ca_or_lv1_27_27 <= (~(d_b[55] & d_b[54]))
    ca_or_lv1_28_28 <= (~(d_b[57] & d_b[56]))
    ca_or_lv1_29_29 <= (~(d_b[59] & d_b[58]))
    ca_or_lv1_30_30 <= (~(d_b[61] & d_b[60]))
    ca_or_lv1_31_31 <= (~(d_b[63] & d_b[62]))
    ca_or_lv1 <= cat(
      ca_or_lv1_31_31, ca_or_lv1_30_30, ca_or_lv1_29_29, ca_or_lv1_28_28, ca_or_lv1_27_27,
      ca_or_lv1_26_26, ca_or_lv1_25_25, ca_or_lv1_24_24, ca_or_lv1_23_23, ca_or_lv1_22_22,
      ca_or_lv1_21_21, ca_or_lv1_20_20, ca_or_lv1_19_19, ca_or_lv1_18_18, ca_or_lv1_17_17,
      ca_or_lv1_16_16, ca_or_lv1_15_15, ca_or_lv1_14_14, ca_or_lv1_13_13, ca_or_lv1_12_12,
      ca_or_lv1_11_11, ca_or_lv1_10_10, ca_or_lv1_9_9, ca_or_lv1_8_8, ca_or_lv1_7_7, ca_or_lv1_6_6,
      ca_or_lv1_5_5, ca_or_lv1_4_4, ca_or_lv1_3_3, ca_or_lv1_2_2, ca_or_lv1_1_1, ca_or_lv1_0_0
    )
    ca_or_lv2_b_0_0 <= (~(ca_or_lv1_1_1 | ca_or_lv1_0_0))
    ca_or_lv2_b_1_1 <= (~(ca_or_lv1_3_3 | ca_or_lv1_2_2))
    ca_or_lv2_b_2_2 <= (~(ca_or_lv1_5_5 | ca_or_lv1_4_4))
    ca_or_lv2_b_3_3 <= (~(ca_or_lv1_7_7 | ca_or_lv1_6_6))
    ca_or_lv2_b_4_4 <= (~(ca_or_lv1_9_9 | ca_or_lv1_8_8))
    ca_or_lv2_b_5_5 <= (~(ca_or_lv1_11_11 | ca_or_lv1_10_10))
    ca_or_lv2_b_6_6 <= (~(ca_or_lv1_13_13 | ca_or_lv1_12_12))
    ca_or_lv2_b_7_7 <= (~(ca_or_lv1_15_15 | ca_or_lv1_14_14))
    ca_or_lv2_b_8_8 <= (~(ca_or_lv1_17_17 | ca_or_lv1_16_16))
    ca_or_lv2_b_9_9 <= (~(ca_or_lv1_19_19 | ca_or_lv1_18_18))
    ca_or_lv2_b_10_10 <= (~(ca_or_lv1_21_21 | ca_or_lv1_20_20))
    ca_or_lv2_b_11_11 <= (~(ca_or_lv1_23_23 | ca_or_lv1_22_22))
    ca_or_lv2_b_12_12 <= (~(ca_or_lv1_25_25 | ca_or_lv1_24_24))
    ca_or_lv2_b_13_13 <= (~(ca_or_lv1_27_27 | ca_or_lv1_26_26))
    ca_or_lv2_b_14_14 <= (~(ca_or_lv1_29_29 | ca_or_lv1_28_28))
    ca_or_lv2_b_15_15 <= (~(ca_or_lv1_31_31 | ca_or_lv1_30_30))
    ca_or_lv2_b <= cat(
      ca_or_lv2_b_15_15, ca_or_lv2_b_14_14, ca_or_lv2_b_13_13, ca_or_lv2_b_12_12, ca_or_lv2_b_11_11,
      ca_or_lv2_b_10_10, ca_or_lv2_b_9_9, ca_or_lv2_b_8_8, ca_or_lv2_b_7_7, ca_or_lv2_b_6_6,
      ca_or_lv2_b_5_5, ca_or_lv2_b_4_4, ca_or_lv2_b_3_3, ca_or_lv2_b_2_2, ca_or_lv2_b_1_1,
      ca_or_lv2_b_0_0
    )
    ca_or_lv3_0_0 <= (~(ca_or_lv2_b_1_1 & ca_or_lv2_b_0_0))
    ca_or_lv3_1_1 <= (~(ca_or_lv2_b_3_3 & ca_or_lv2_b_2_2))
    ca_or_lv3_2_2 <= (~(ca_or_lv2_b_5_5 & ca_or_lv2_b_4_4))
    ca_or_lv3_3_3 <= (~(ca_or_lv2_b_7_7 & ca_or_lv2_b_6_6))
    ca_or_lv3_4_4 <= (~(ca_or_lv2_b_9_9 & ca_or_lv2_b_8_8))
    ca_or_lv3_5_5 <= (~(ca_or_lv2_b_11_11 & ca_or_lv2_b_10_10))
    ca_or_lv3_6_6 <= (~(ca_or_lv2_b_13_13 & ca_or_lv2_b_12_12))
    ca_or_lv3_7_7 <= (~(ca_or_lv2_b_15_15 & ca_or_lv2_b_14_14))
    ca_or_lv3 <= cat(
      ca_or_lv3_7_7, ca_or_lv3_6_6, ca_or_lv3_5_5, ca_or_lv3_4_4, ca_or_lv3_3_3, ca_or_lv3_2_2,
      ca_or_lv3_1_1, ca_or_lv3_0_0
    )
    ca_or_lv4_b_0_0 <= (~(ca_or_lv3_1_1 | ca_or_lv3_0_0))
    ca_or_lv4_b_1_1 <= (~(ca_or_lv3_3_3 | ca_or_lv3_2_2))
    ca_or_lv4_b_2_2 <= (~(ca_or_lv3_5_5 | ca_or_lv3_4_4))
    ca_or_lv4_b_3_3 <= (~(ca_or_lv3_7_7 | ca_or_lv3_6_6))
    ca_or_lv4_b <= cat(ca_or_lv4_b_3_3, ca_or_lv4_b_2_2, ca_or_lv4_b_1_1, ca_or_lv4_b_0_0)
    ca_or_lv5_0_0 <= (~(ca_or_lv4_b_1_1 & ca_or_lv4_b_0_0))
    ca_or_lv5_1_1 <= (~(ca_or_lv4_b_3_3 & ca_or_lv4_b_2_2))
    ca_or_lv5 <= cat(ca_or_lv5_1_1, ca_or_lv5_0_0)
  end
end
