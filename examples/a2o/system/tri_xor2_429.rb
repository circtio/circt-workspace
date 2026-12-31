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
# // *! FILENAME    : tri_xor2.v
# // *! DESCRIPTION : Two input XOR gate
# // *!
# // *!****************************************************************

# dev/verilog/trilib/tri_xor2.v:39 (fixed configuration)
class TriXor2429 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_xor2_429"
  end

  output :y, width: 57
  input :a, width: 57
  input :b, width: 57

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
  wire :y_16_16
  wire :y_17_17
  wire :y_18_18
  wire :y_19_19
  wire :y_20_20
  wire :y_21_21
  wire :y_22_22
  wire :y_23_23
  wire :y_24_24
  wire :y_25_25
  wire :y_26_26
  wire :y_27_27
  wire :y_28_28
  wire :y_29_29
  wire :y_30_30
  wire :y_31_31
  wire :y_32_32
  wire :y_33_33
  wire :y_34_34
  wire :y_35_35
  wire :y_36_36
  wire :y_37_37
  wire :y_38_38
  wire :y_39_39
  wire :y_40_40
  wire :y_41_41
  wire :y_42_42
  wire :y_43_43
  wire :y_44_44
  wire :y_45_45
  wire :y_46_46
  wire :y_47_47
  wire :y_48_48
  wire :y_49_49
  wire :y_50_50
  wire :y_51_51
  wire :y_52_52
  wire :y_53_53
  wire :y_54_54
  wire :y_55_55
  wire :y_56_56

  behavior do
    y_0_0 <= (a[0] ^ b[0])
    y_1_1 <= (a[1] ^ b[1])
    y_2_2 <= (a[2] ^ b[2])
    y_3_3 <= (a[3] ^ b[3])
    y_4_4 <= (a[4] ^ b[4])
    y_5_5 <= (a[5] ^ b[5])
    y_6_6 <= (a[6] ^ b[6])
    y_7_7 <= (a[7] ^ b[7])
    y_8_8 <= (a[8] ^ b[8])
    y_9_9 <= (a[9] ^ b[9])
    y_10_10 <= (a[10] ^ b[10])
    y_11_11 <= (a[11] ^ b[11])
    y_12_12 <= (a[12] ^ b[12])
    y_13_13 <= (a[13] ^ b[13])
    y_14_14 <= (a[14] ^ b[14])
    y_15_15 <= (a[15] ^ b[15])
    y_16_16 <= (a[16] ^ b[16])
    y_17_17 <= (a[17] ^ b[17])
    y_18_18 <= (a[18] ^ b[18])
    y_19_19 <= (a[19] ^ b[19])
    y_20_20 <= (a[20] ^ b[20])
    y_21_21 <= (a[21] ^ b[21])
    y_22_22 <= (a[22] ^ b[22])
    y_23_23 <= (a[23] ^ b[23])
    y_24_24 <= (a[24] ^ b[24])
    y_25_25 <= (a[25] ^ b[25])
    y_26_26 <= (a[26] ^ b[26])
    y_27_27 <= (a[27] ^ b[27])
    y_28_28 <= (a[28] ^ b[28])
    y_29_29 <= (a[29] ^ b[29])
    y_30_30 <= (a[30] ^ b[30])
    y_31_31 <= (a[31] ^ b[31])
    y_32_32 <= (a[32] ^ b[32])
    y_33_33 <= (a[33] ^ b[33])
    y_34_34 <= (a[34] ^ b[34])
    y_35_35 <= (a[35] ^ b[35])
    y_36_36 <= (a[36] ^ b[36])
    y_37_37 <= (a[37] ^ b[37])
    y_38_38 <= (a[38] ^ b[38])
    y_39_39 <= (a[39] ^ b[39])
    y_40_40 <= (a[40] ^ b[40])
    y_41_41 <= (a[41] ^ b[41])
    y_42_42 <= (a[42] ^ b[42])
    y_43_43 <= (a[43] ^ b[43])
    y_44_44 <= (a[44] ^ b[44])
    y_45_45 <= (a[45] ^ b[45])
    y_46_46 <= (a[46] ^ b[46])
    y_47_47 <= (a[47] ^ b[47])
    y_48_48 <= (a[48] ^ b[48])
    y_49_49 <= (a[49] ^ b[49])
    y_50_50 <= (a[50] ^ b[50])
    y_51_51 <= (a[51] ^ b[51])
    y_52_52 <= (a[52] ^ b[52])
    y_53_53 <= (a[53] ^ b[53])
    y_54_54 <= (a[54] ^ b[54])
    y_55_55 <= (a[55] ^ b[55])
    y_56_56 <= (a[56] ^ b[56])
    y <= cat(
      y_56_56, y_55_55, y_54_54, y_53_53, y_52_52, y_51_51, y_50_50, y_49_49, y_48_48, y_47_47,
      y_46_46, y_45_45, y_44_44, y_43_43, y_42_42, y_41_41, y_40_40, y_39_39, y_38_38, y_37_37,
      y_36_36, y_35_35, y_34_34, y_33_33, y_32_32, y_31_31, y_30_30, y_29_29, y_28_28, y_27_27,
      y_26_26, y_25_25, y_24_24, y_23_23, y_22_22, y_21_21, y_20_20, y_19_19, y_18_18, y_17_17,
      y_16_16, y_15_15, y_14_14, y_13_13, y_12_12, y_11_11, y_10_10, y_9_9, y_8_8, y_7_7, y_6_6,
      y_5_5, y_4_4, y_3_3, y_2_2, y_1_1, y_0_0
    )
  end
end
