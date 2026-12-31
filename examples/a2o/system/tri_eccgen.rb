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
# //  Description:  XU ECC Generation Macro
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_eccgen.v:35 (fixed configuration)
class TriEccgen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_eccgen"
  end

  input :din, width: 72
  output :syn, width: 8

  wire :ecc64_e, width: 72
  wire :ecc64_l1term, width: 23
  wire :ecc64_l1term_0_0
  wire :ecc64_l1term_1_1
  wire :ecc64_l1term_2_2
  wire :ecc64_l1term_3_3
  wire :ecc64_l1term_4_4
  wire :ecc64_l1term_5_5
  wire :ecc64_l1term_6_6
  wire :ecc64_l1term_7_7
  wire :ecc64_l1term_8_8
  wire :ecc64_l1term_9_9
  wire :ecc64_l1term_10_10
  wire :ecc64_l1term_11_11
  wire :ecc64_l1term_12_12
  wire :ecc64_l1term_13_13
  wire :ecc64_l1term_14_14
  wire :ecc64_l1term_15_15
  wire :ecc64_l1term_16_16
  wire :ecc64_l1term_17_17
  wire :ecc64_l1term_18_18
  wire :ecc64_l1term_19_19
  wire :ecc64_l1term_20_20
  wire :ecc64_l1term_21_21
  wire :ecc64_l1term_22_22
  wire :syn_0_0
  wire :syn_1_1
  wire :syn_2_2
  wire :syn_3_3
  wire :syn_4_4
  wire :syn_5_5
  wire :syn_6_6
  wire :syn_7_7

  behavior do
    ecc64_e <= din
    _ecc64_l1term_0_0_1 = ((((((ecc64_e[14] ^ ecc64_e[13]) ^ ecc64_e[12]) ^ ecc64_e[11]) ^ ecc64_e[10]) ^ ecc64_e[9]) ^ ecc64_e[8])
    ecc64_l1term_0_0 <= (_ecc64_l1term_0_0_1 ^ ecc64_e[0])
    _ecc64_l1term_1_1_2 = ((((((ecc64_e[21] ^ ecc64_e[20]) ^ ecc64_e[19]) ^ ecc64_e[18]) ^ ecc64_e[17]) ^ ecc64_e[16]) ^ ecc64_e[15])
    ecc64_l1term_1_1 <= (_ecc64_l1term_1_1_2 ^ ecc64_e[1])
    _ecc64_l1term_2_2_3 = ((((((ecc64_e[29] ^ ecc64_e[28]) ^ ecc64_e[27]) ^ ecc64_e[26]) ^ ecc64_e[25]) ^ ecc64_e[24]) ^ ecc64_e[23])
    ecc64_l1term_2_2 <= (_ecc64_l1term_2_2_3 ^ ecc64_e[22])
    _ecc64_l1term_3_3_4 = ((((((ecc64_e[37] ^ ecc64_e[36]) ^ ecc64_e[35]) ^ ecc64_e[34]) ^ ecc64_e[33]) ^ ecc64_e[32]) ^ ecc64_e[31])
    ecc64_l1term_3_3 <= (_ecc64_l1term_3_3_4 ^ ecc64_e[30])
    _ecc64_l1term_4_4_5 = ((((((ecc64_e[45] ^ ecc64_e[44]) ^ ecc64_e[43]) ^ ecc64_e[42]) ^ ecc64_e[41]) ^ ecc64_e[40]) ^ ecc64_e[39])
    ecc64_l1term_4_4 <= (_ecc64_l1term_4_4_5 ^ ecc64_e[38])
    _ecc64_l1term_5_5_6 = ((((((ecc64_e[60] ^ ecc64_e[59]) ^ ecc64_e[58]) ^ ecc64_e[30]) ^ ecc64_e[29]) ^ ecc64_e[28]) ^ ecc64_e[27])
    ecc64_l1term_5_5 <= (_ecc64_l1term_5_5_6 ^ ecc64_e[2])
    _ecc64_l1term_6_6_7 = ((((((ecc64_e[67] ^ ecc64_e[66]) ^ ecc64_e[65]) ^ ecc64_e[38]) ^ ecc64_e[37]) ^ ecc64_e[36]) ^ ecc64_e[35])
    ecc64_l1term_6_6 <= (_ecc64_l1term_6_6_7 ^ ecc64_e[3])
    ecc64_l1term_7_7 <= (((ecc64_e[10] ^ ecc64_e[9]) ^ ecc64_e[8]) ^ ecc64_e[4])
    _ecc64_l1term_8_8_8 = ((((((ecc64_e[70] ^ ecc64_e[69]) ^ ecc64_e[68]) ^ ecc64_e[42]) ^ ecc64_e[41]) ^ ecc64_e[40]) ^ ecc64_e[39])
    ecc64_l1term_8_8 <= (_ecc64_l1term_8_8_8 ^ ecc64_e[11])
    ecc64_l1term_9_9 <= (((ecc64_e[12] ^ ecc64_e[9]) ^ ecc64_e[8]) ^ ecc64_e[5])
    _ecc64_l1term_10_10_9 = ((((((ecc64_e[62] ^ ecc64_e[55]) ^ ecc64_e[51]) ^ ecc64_e[40]) ^ ecc64_e[36]) ^ ecc64_e[28]) ^ ecc64_e[16])
    ecc64_l1term_10_10 <= (_ecc64_l1term_10_10_9 ^ ecc64_e[13])
    ecc64_l1term_11_11 <= (((ecc64_e[12] ^ ecc64_e[10]) ^ ecc64_e[8]) ^ ecc64_e[6])
    _ecc64_l1term_12_12_10 = ((((((ecc64_e[63] ^ ecc64_e[56]) ^ ecc64_e[52]) ^ ecc64_e[41]) ^ ecc64_e[37]) ^ ecc64_e[29]) ^ ecc64_e[17])
    ecc64_l1term_12_12 <= (_ecc64_l1term_12_12_10 ^ ecc64_e[14])
    ecc64_l1term_13_13 <= (((ecc64_e[13] ^ ecc64_e[11]) ^ ecc64_e[8]) ^ ecc64_e[7])
    _ecc64_l1term_14_14_11 = ((((((ecc64_e[64] ^ ecc64_e[57]) ^ ecc64_e[53]) ^ ecc64_e[42]) ^ ecc64_e[38]) ^ ecc64_e[30]) ^ ecc64_e[18])
    ecc64_l1term_14_14 <= (_ecc64_l1term_14_14_11 ^ ecc64_e[14])
    _ecc64_l1term_15_15_12 = ((((((ecc64_e[53] ^ ecc64_e[52]) ^ ecc64_e[51]) ^ ecc64_e[50]) ^ ecc64_e[22]) ^ ecc64_e[21]) ^ ecc64_e[20])
    ecc64_l1term_15_15 <= (_ecc64_l1term_15_15_12 ^ ecc64_e[19])
    _ecc64_l1term_16_16_13 = ((((((ecc64_e[57] ^ ecc64_e[56]) ^ ecc64_e[55]) ^ ecc64_e[54]) ^ ecc64_e[26]) ^ ecc64_e[25]) ^ ecc64_e[24])
    ecc64_l1term_16_16 <= (_ecc64_l1term_16_16_13 ^ ecc64_e[23])
    _ecc64_l1term_17_17_14 = ((((((ecc64_e[64] ^ ecc64_e[63]) ^ ecc64_e[62]) ^ ecc64_e[61]) ^ ecc64_e[34]) ^ ecc64_e[33]) ^ ecc64_e[32])
    ecc64_l1term_17_17 <= (_ecc64_l1term_17_17_14 ^ ecc64_e[31])
    _ecc64_l1term_18_18_15 = ((((((ecc64_e[68] ^ ecc64_e[65]) ^ ecc64_e[58]) ^ ecc64_e[46]) ^ ecc64_e[43]) ^ ecc64_e[31]) ^ ecc64_e[23])
    ecc64_l1term_18_18 <= (_ecc64_l1term_18_18_15 ^ ecc64_e[19])
    _ecc64_l1term_19_19_16 = ((((((ecc64_e[69] ^ ecc64_e[66]) ^ ecc64_e[59]) ^ ecc64_e[47]) ^ ecc64_e[44]) ^ ecc64_e[32]) ^ ecc64_e[24])
    ecc64_l1term_19_19 <= (_ecc64_l1term_19_19_16 ^ ecc64_e[20])
    _ecc64_l1term_20_20_17 = ((((((ecc64_e[70] ^ ecc64_e[67]) ^ ecc64_e[60]) ^ ecc64_e[48]) ^ ecc64_e[45]) ^ ecc64_e[33]) ^ ecc64_e[25])
    ecc64_l1term_20_20 <= (_ecc64_l1term_20_20_17 ^ ecc64_e[21])
    _ecc64_l1term_21_21_18 = ((((((ecc64_e[49] ^ ecc64_e[48]) ^ ecc64_e[47]) ^ ecc64_e[46]) ^ ecc64_e[18]) ^ ecc64_e[17]) ^ ecc64_e[16])
    ecc64_l1term_21_21 <= (_ecc64_l1term_21_21_18 ^ ecc64_e[15])
    _ecc64_l1term_22_22_19 = ((((((ecc64_e[71] ^ ecc64_e[61]) ^ ecc64_e[54]) ^ ecc64_e[50]) ^ ecc64_e[39]) ^ ecc64_e[35]) ^ ecc64_e[27])
    ecc64_l1term_22_22 <= (_ecc64_l1term_22_22_19 ^ ecc64_e[15])
    ecc64_l1term <= cat(
      ecc64_l1term_22_22, ecc64_l1term_21_21, ecc64_l1term_20_20, ecc64_l1term_19_19,
      ecc64_l1term_18_18, ecc64_l1term_17_17, ecc64_l1term_16_16, ecc64_l1term_15_15,
      ecc64_l1term_14_14, ecc64_l1term_13_13, ecc64_l1term_12_12, ecc64_l1term_11_11,
      ecc64_l1term_10_10, ecc64_l1term_9_9, ecc64_l1term_8_8, ecc64_l1term_7_7, ecc64_l1term_6_6,
      ecc64_l1term_5_5, ecc64_l1term_4_4, ecc64_l1term_3_3, ecc64_l1term_2_2, ecc64_l1term_1_1,
      ecc64_l1term_0_0
    )
    syn_0_0 <= ecc64_l1term_0_0
    syn_1_1 <= (((ecc64_l1term_4_4 ^ ecc64_l1term_3_3) ^ ecc64_l1term_2_2) ^ ecc64_l1term_1_1)
    syn_2_2 <= (((ecc64_l1term_21_21 ^ ecc64_l1term_16_16) ^ ecc64_l1term_15_15) ^ ecc64_l1term_5_5)
    syn_3_3 <= (((ecc64_l1term_21_21 ^ ecc64_l1term_17_17) ^ ecc64_l1term_15_15) ^ ecc64_l1term_6_6)
    syn_4_4 <= ((((ecc64_l1term_21_21 ^ ecc64_l1term_17_17) ^ ecc64_l1term_16_16) ^ ecc64_l1term_8_8) ^ ecc64_l1term_7_7)
    syn_5_5 <= ((((ecc64_l1term_22_22 ^ ecc64_l1term_19_19) ^ ecc64_l1term_18_18) ^ ecc64_l1term_10_10) ^ ecc64_l1term_9_9)
    syn_6_6 <= ((((ecc64_l1term_22_22 ^ ecc64_l1term_20_20) ^ ecc64_l1term_18_18) ^ ecc64_l1term_12_12) ^ ecc64_l1term_11_11)
    syn_7_7 <= ((((ecc64_l1term_22_22 ^ ecc64_l1term_20_20) ^ ecc64_l1term_19_19) ^ ecc64_l1term_14_14) ^ ecc64_l1term_13_13)
    syn <= cat(syn_7_7, syn_6_6, syn_5_5, syn_4_4, syn_3_3, syn_2_2, syn_1_1, syn_0_0)
  end
end
