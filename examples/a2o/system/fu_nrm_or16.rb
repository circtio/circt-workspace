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

# dev/verilog/work/fu_nrm_or16.v:34 (fixed configuration)
class FuNrmOr16 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_nrm_or16"
  end

  input :f_add_ex5_res, width: 163
  output :ex5_or_grp16, width: 11

  wire :ex5_res_b, width: 163
  wire :g00_or02, width: 4
  wire :g01_or02, width: 8
  wire :g02_or02, width: 8
  wire :g03_or02, width: 8
  wire :g04_or02, width: 8
  wire :g05_or02, width: 8
  wire :g06_or02, width: 8
  wire :g07_or02, width: 8
  wire :g08_or02, width: 8
  wire :g09_or02, width: 8
  wire :g10_or02, width: 6
  wire :g00_or04_b, width: 2
  wire :g01_or04_b, width: 4
  wire :g02_or04_b, width: 4
  wire :g03_or04_b, width: 4
  wire :g04_or04_b, width: 4
  wire :g05_or04_b, width: 4
  wire :g06_or04_b, width: 4
  wire :g07_or04_b, width: 4
  wire :g08_or04_b, width: 4
  wire :g09_or04_b, width: 4
  wire :g10_or04_b, width: 3
  wire :g00_or08
  wire :g01_or08, width: 2
  wire :g02_or08, width: 2
  wire :g03_or08, width: 2
  wire :g04_or08, width: 2
  wire :g05_or08, width: 2
  wire :g06_or08, width: 2
  wire :g07_or08, width: 2
  wire :g08_or08, width: 2
  wire :g09_or08, width: 2
  wire :g10_or08, width: 2
  wire :g00_or16_b
  wire :g01_or16_b
  wire :g02_or16_b
  wire :g03_or16_b
  wire :g04_or16_b
  wire :g05_or16_b
  wire :g06_or16_b
  wire :g07_or16_b
  wire :g08_or16_b
  wire :g09_or16_b
  wire :g10_or16_b
  wire :g00_or02_0_0
  wire :g00_or02_1_1
  wire :g00_or02_2_2
  wire :g00_or02_3_3
  wire :g01_or02_0_0
  wire :g01_or02_1_1
  wire :g01_or02_2_2
  wire :g01_or02_3_3
  wire :g01_or02_4_4
  wire :g01_or02_5_5
  wire :g01_or02_6_6
  wire :g01_or02_7_7
  wire :g02_or02_0_0
  wire :g02_or02_1_1
  wire :g02_or02_2_2
  wire :g02_or02_3_3
  wire :g02_or02_4_4
  wire :g02_or02_5_5
  wire :g02_or02_6_6
  wire :g02_or02_7_7
  wire :g03_or02_0_0
  wire :g03_or02_1_1
  wire :g03_or02_2_2
  wire :g03_or02_3_3
  wire :g03_or02_4_4
  wire :g03_or02_5_5
  wire :g03_or02_6_6
  wire :g03_or02_7_7
  wire :g04_or02_0_0
  wire :g04_or02_1_1
  wire :g04_or02_2_2
  wire :g04_or02_3_3
  wire :g04_or02_4_4
  wire :g04_or02_5_5
  wire :g04_or02_6_6
  wire :g04_or02_7_7
  wire :g05_or02_0_0
  wire :g05_or02_1_1
  wire :g05_or02_2_2
  wire :g05_or02_3_3
  wire :g05_or02_4_4
  wire :g05_or02_5_5
  wire :g05_or02_6_6
  wire :g05_or02_7_7
  wire :g06_or02_0_0
  wire :g06_or02_1_1
  wire :g06_or02_2_2
  wire :g06_or02_3_3
  wire :g06_or02_4_4
  wire :g06_or02_5_5
  wire :g06_or02_6_6
  wire :g06_or02_7_7
  wire :g07_or02_0_0
  wire :g07_or02_1_1
  wire :g07_or02_2_2
  wire :g07_or02_3_3
  wire :g07_or02_4_4
  wire :g07_or02_5_5
  wire :g07_or02_6_6
  wire :g07_or02_7_7
  wire :g08_or02_0_0
  wire :g08_or02_1_1
  wire :g08_or02_2_2
  wire :g08_or02_3_3
  wire :g08_or02_4_4
  wire :g08_or02_5_5
  wire :g08_or02_6_6
  wire :g08_or02_7_7
  wire :g09_or02_0_0
  wire :g09_or02_1_1
  wire :g09_or02_2_2
  wire :g09_or02_3_3
  wire :g09_or02_4_4
  wire :g09_or02_5_5
  wire :g09_or02_6_6
  wire :g09_or02_7_7
  wire :g10_or02_0_0
  wire :g10_or02_1_1
  wire :g10_or02_2_2
  wire :g10_or02_3_3
  wire :g10_or02_4_4
  wire :g10_or02_5_5
  wire :g00_or04_b_0_0
  wire :g00_or04_b_1_1
  wire :g01_or04_b_0_0
  wire :g01_or04_b_1_1
  wire :g01_or04_b_2_2
  wire :g01_or04_b_3_3
  wire :g02_or04_b_0_0
  wire :g02_or04_b_1_1
  wire :g02_or04_b_2_2
  wire :g02_or04_b_3_3
  wire :g03_or04_b_0_0
  wire :g03_or04_b_1_1
  wire :g03_or04_b_2_2
  wire :g03_or04_b_3_3
  wire :g04_or04_b_0_0
  wire :g04_or04_b_1_1
  wire :g04_or04_b_2_2
  wire :g04_or04_b_3_3
  wire :g05_or04_b_0_0
  wire :g05_or04_b_1_1
  wire :g05_or04_b_2_2
  wire :g05_or04_b_3_3
  wire :g06_or04_b_0_0
  wire :g06_or04_b_1_1
  wire :g06_or04_b_2_2
  wire :g06_or04_b_3_3
  wire :g07_or04_b_0_0
  wire :g07_or04_b_1_1
  wire :g07_or04_b_2_2
  wire :g07_or04_b_3_3
  wire :g08_or04_b_0_0
  wire :g08_or04_b_1_1
  wire :g08_or04_b_2_2
  wire :g08_or04_b_3_3
  wire :g09_or04_b_0_0
  wire :g09_or04_b_1_1
  wire :g09_or04_b_2_2
  wire :g09_or04_b_3_3
  wire :g10_or04_b_0_0
  wire :g10_or04_b_1_1
  wire :g10_or04_b_2_2
  wire :g01_or08_0_0
  wire :g01_or08_1_1
  wire :g02_or08_0_0
  wire :g02_or08_1_1
  wire :g03_or08_0_0
  wire :g03_or08_1_1
  wire :g04_or08_0_0
  wire :g04_or08_1_1
  wire :g05_or08_0_0
  wire :g05_or08_1_1
  wire :g06_or08_0_0
  wire :g06_or08_1_1
  wire :g07_or08_0_0
  wire :g07_or08_1_1
  wire :g08_or08_0_0
  wire :g08_or08_1_1
  wire :g09_or08_0_0
  wire :g09_or08_1_1
  wire :g10_or08_0_0
  wire :g10_or08_1_1
  wire :ex5_or_grp16_0_0
  wire :ex5_or_grp16_1_1
  wire :ex5_or_grp16_2_2
  wire :ex5_or_grp16_3_3
  wire :ex5_or_grp16_4_4
  wire :ex5_or_grp16_5_5
  wire :ex5_or_grp16_6_6
  wire :ex5_or_grp16_7_7
  wire :ex5_or_grp16_8_8
  wire :ex5_or_grp16_9_9
  wire :ex5_or_grp16_10_10

  behavior do
    ex5_res_b <= (~f_add_ex5_res)
    g00_or08 <= (~(g00_or04_b_1_1 & g00_or04_b_0_0))
    g00_or16_b <= (~g00_or08)
    g01_or16_b <= (~(g01_or08_1_1 | g01_or08_0_0))
    g02_or16_b <= (~(g02_or08_1_1 | g02_or08_0_0))
    g03_or16_b <= (~(g03_or08_1_1 | g03_or08_0_0))
    g04_or16_b <= (~(g04_or08_1_1 | g04_or08_0_0))
    g05_or16_b <= (~(g05_or08_1_1 | g05_or08_0_0))
    g06_or16_b <= (~(g06_or08_1_1 | g06_or08_0_0))
    g07_or16_b <= (~(g07_or08_1_1 | g07_or08_0_0))
    g08_or16_b <= (~(g08_or08_1_1 | g08_or08_0_0))
    g09_or16_b <= (~(g09_or08_1_1 | g09_or08_0_0))
    g10_or16_b <= (~(g10_or08_1_1 | g10_or08_0_0))
    g00_or02_0_0 <= (~(ex5_res_b[156] & ex5_res_b[155]))
    g00_or02_1_1 <= (~(ex5_res_b[158] & ex5_res_b[157]))
    g00_or02_2_2 <= (~(ex5_res_b[160] & ex5_res_b[159]))
    g00_or02_3_3 <= (~(ex5_res_b[162] & ex5_res_b[161]))
    g00_or02 <= cat(g00_or02_3_3, g00_or02_2_2, g00_or02_1_1, g00_or02_0_0)
    g01_or02_0_0 <= (~(ex5_res_b[140] & ex5_res_b[139]))
    g01_or02_1_1 <= (~(ex5_res_b[142] & ex5_res_b[141]))
    g01_or02_2_2 <= (~(ex5_res_b[144] & ex5_res_b[143]))
    g01_or02_3_3 <= (~(ex5_res_b[146] & ex5_res_b[145]))
    g01_or02_4_4 <= (~(ex5_res_b[148] & ex5_res_b[147]))
    g01_or02_5_5 <= (~(ex5_res_b[150] & ex5_res_b[149]))
    g01_or02_6_6 <= (~(ex5_res_b[152] & ex5_res_b[151]))
    g01_or02_7_7 <= (~(ex5_res_b[154] & ex5_res_b[153]))
    g01_or02 <= cat(
      g01_or02_7_7, g01_or02_6_6, g01_or02_5_5, g01_or02_4_4, g01_or02_3_3, g01_or02_2_2,
      g01_or02_1_1, g01_or02_0_0
    )
    g02_or02_0_0 <= (~(ex5_res_b[124] & ex5_res_b[123]))
    g02_or02_1_1 <= (~(ex5_res_b[126] & ex5_res_b[125]))
    g02_or02_2_2 <= (~(ex5_res_b[128] & ex5_res_b[127]))
    g02_or02_3_3 <= (~(ex5_res_b[130] & ex5_res_b[129]))
    g02_or02_4_4 <= (~(ex5_res_b[132] & ex5_res_b[131]))
    g02_or02_5_5 <= (~(ex5_res_b[134] & ex5_res_b[133]))
    g02_or02_6_6 <= (~(ex5_res_b[136] & ex5_res_b[135]))
    g02_or02_7_7 <= (~(ex5_res_b[138] & ex5_res_b[137]))
    g02_or02 <= cat(
      g02_or02_7_7, g02_or02_6_6, g02_or02_5_5, g02_or02_4_4, g02_or02_3_3, g02_or02_2_2,
      g02_or02_1_1, g02_or02_0_0
    )
    g03_or02_0_0 <= (~(ex5_res_b[108] & ex5_res_b[107]))
    g03_or02_1_1 <= (~(ex5_res_b[110] & ex5_res_b[109]))
    g03_or02_2_2 <= (~(ex5_res_b[112] & ex5_res_b[111]))
    g03_or02_3_3 <= (~(ex5_res_b[114] & ex5_res_b[113]))
    g03_or02_4_4 <= (~(ex5_res_b[116] & ex5_res_b[115]))
    g03_or02_5_5 <= (~(ex5_res_b[118] & ex5_res_b[117]))
    g03_or02_6_6 <= (~(ex5_res_b[120] & ex5_res_b[119]))
    g03_or02_7_7 <= (~(ex5_res_b[122] & ex5_res_b[121]))
    g03_or02 <= cat(
      g03_or02_7_7, g03_or02_6_6, g03_or02_5_5, g03_or02_4_4, g03_or02_3_3, g03_or02_2_2,
      g03_or02_1_1, g03_or02_0_0
    )
    g04_or02_0_0 <= (~(ex5_res_b[92] & ex5_res_b[91]))
    g04_or02_1_1 <= (~(ex5_res_b[94] & ex5_res_b[93]))
    g04_or02_2_2 <= (~(ex5_res_b[96] & ex5_res_b[95]))
    g04_or02_3_3 <= (~(ex5_res_b[98] & ex5_res_b[97]))
    g04_or02_4_4 <= (~(ex5_res_b[100] & ex5_res_b[99]))
    g04_or02_5_5 <= (~(ex5_res_b[102] & ex5_res_b[101]))
    g04_or02_6_6 <= (~(ex5_res_b[104] & ex5_res_b[103]))
    g04_or02_7_7 <= (~(ex5_res_b[106] & ex5_res_b[105]))
    g04_or02 <= cat(
      g04_or02_7_7, g04_or02_6_6, g04_or02_5_5, g04_or02_4_4, g04_or02_3_3, g04_or02_2_2,
      g04_or02_1_1, g04_or02_0_0
    )
    g05_or02_0_0 <= (~(ex5_res_b[76] & ex5_res_b[75]))
    g05_or02_1_1 <= (~(ex5_res_b[78] & ex5_res_b[77]))
    g05_or02_2_2 <= (~(ex5_res_b[80] & ex5_res_b[79]))
    g05_or02_3_3 <= (~(ex5_res_b[82] & ex5_res_b[81]))
    g05_or02_4_4 <= (~(ex5_res_b[84] & ex5_res_b[83]))
    g05_or02_5_5 <= (~(ex5_res_b[86] & ex5_res_b[85]))
    g05_or02_6_6 <= (~(ex5_res_b[88] & ex5_res_b[87]))
    g05_or02_7_7 <= (~(ex5_res_b[90] & ex5_res_b[89]))
    g05_or02 <= cat(
      g05_or02_7_7, g05_or02_6_6, g05_or02_5_5, g05_or02_4_4, g05_or02_3_3, g05_or02_2_2,
      g05_or02_1_1, g05_or02_0_0
    )
    g06_or02_0_0 <= (~(ex5_res_b[60] & ex5_res_b[59]))
    g06_or02_1_1 <= (~(ex5_res_b[62] & ex5_res_b[61]))
    g06_or02_2_2 <= (~(ex5_res_b[64] & ex5_res_b[63]))
    g06_or02_3_3 <= (~(ex5_res_b[66] & ex5_res_b[65]))
    g06_or02_4_4 <= (~(ex5_res_b[68] & ex5_res_b[67]))
    g06_or02_5_5 <= (~(ex5_res_b[70] & ex5_res_b[69]))
    g06_or02_6_6 <= (~(ex5_res_b[72] & ex5_res_b[71]))
    g06_or02_7_7 <= (~(ex5_res_b[74] & ex5_res_b[73]))
    g06_or02 <= cat(
      g06_or02_7_7, g06_or02_6_6, g06_or02_5_5, g06_or02_4_4, g06_or02_3_3, g06_or02_2_2,
      g06_or02_1_1, g06_or02_0_0
    )
    g07_or02_0_0 <= (~(ex5_res_b[44] & ex5_res_b[43]))
    g07_or02_1_1 <= (~(ex5_res_b[46] & ex5_res_b[45]))
    g07_or02_2_2 <= (~(ex5_res_b[48] & ex5_res_b[47]))
    g07_or02_3_3 <= (~(ex5_res_b[50] & ex5_res_b[49]))
    g07_or02_4_4 <= (~(ex5_res_b[52] & ex5_res_b[51]))
    g07_or02_5_5 <= (~(ex5_res_b[54] & ex5_res_b[53]))
    g07_or02_6_6 <= (~(ex5_res_b[56] & ex5_res_b[55]))
    g07_or02_7_7 <= (~(ex5_res_b[58] & ex5_res_b[57]))
    g07_or02 <= cat(
      g07_or02_7_7, g07_or02_6_6, g07_or02_5_5, g07_or02_4_4, g07_or02_3_3, g07_or02_2_2,
      g07_or02_1_1, g07_or02_0_0
    )
    g08_or02_0_0 <= (~(ex5_res_b[28] & ex5_res_b[27]))
    g08_or02_1_1 <= (~(ex5_res_b[30] & ex5_res_b[29]))
    g08_or02_2_2 <= (~(ex5_res_b[32] & ex5_res_b[31]))
    g08_or02_3_3 <= (~(ex5_res_b[34] & ex5_res_b[33]))
    g08_or02_4_4 <= (~(ex5_res_b[36] & ex5_res_b[35]))
    g08_or02_5_5 <= (~(ex5_res_b[38] & ex5_res_b[37]))
    g08_or02_6_6 <= (~(ex5_res_b[40] & ex5_res_b[39]))
    g08_or02_7_7 <= (~(ex5_res_b[42] & ex5_res_b[41]))
    g08_or02 <= cat(
      g08_or02_7_7, g08_or02_6_6, g08_or02_5_5, g08_or02_4_4, g08_or02_3_3, g08_or02_2_2,
      g08_or02_1_1, g08_or02_0_0
    )
    g09_or02_0_0 <= (~(ex5_res_b[12] & ex5_res_b[11]))
    g09_or02_1_1 <= (~(ex5_res_b[14] & ex5_res_b[13]))
    g09_or02_2_2 <= (~(ex5_res_b[16] & ex5_res_b[15]))
    g09_or02_3_3 <= (~(ex5_res_b[18] & ex5_res_b[17]))
    g09_or02_4_4 <= (~(ex5_res_b[20] & ex5_res_b[19]))
    g09_or02_5_5 <= (~(ex5_res_b[22] & ex5_res_b[21]))
    g09_or02_6_6 <= (~(ex5_res_b[24] & ex5_res_b[23]))
    g09_or02_7_7 <= (~(ex5_res_b[26] & ex5_res_b[25]))
    g09_or02 <= cat(
      g09_or02_7_7, g09_or02_6_6, g09_or02_5_5, g09_or02_4_4, g09_or02_3_3, g09_or02_2_2,
      g09_or02_1_1, g09_or02_0_0
    )
    g10_or02_0_0 <= (~ex5_res_b[0])
    g10_or02_1_1 <= (~(ex5_res_b[2] & ex5_res_b[1]))
    g10_or02_2_2 <= (~(ex5_res_b[4] & ex5_res_b[3]))
    g10_or02_3_3 <= (~(ex5_res_b[6] & ex5_res_b[5]))
    g10_or02_4_4 <= (~(ex5_res_b[8] & ex5_res_b[7]))
    g10_or02_5_5 <= (~(ex5_res_b[10] & ex5_res_b[9]))
    g10_or02 <= cat(g10_or02_5_5, g10_or02_4_4, g10_or02_3_3, g10_or02_2_2, g10_or02_1_1, g10_or02_0_0)
    g00_or04_b_0_0 <= (~(g00_or02_1_1 | g00_or02_0_0))
    g00_or04_b_1_1 <= (~(g00_or02_3_3 | g00_or02_2_2))
    g00_or04_b <= cat(g00_or04_b_1_1, g00_or04_b_0_0)
    g01_or04_b_0_0 <= (~(g01_or02_1_1 | g01_or02_0_0))
    g01_or04_b_1_1 <= (~(g01_or02_3_3 | g01_or02_2_2))
    g01_or04_b_2_2 <= (~(g01_or02_5_5 | g01_or02_4_4))
    g01_or04_b_3_3 <= (~(g01_or02_7_7 | g01_or02_6_6))
    g01_or04_b <= cat(g01_or04_b_3_3, g01_or04_b_2_2, g01_or04_b_1_1, g01_or04_b_0_0)
    g02_or04_b_0_0 <= (~(g02_or02_1_1 | g02_or02_0_0))
    g02_or04_b_1_1 <= (~(g02_or02_3_3 | g02_or02_2_2))
    g02_or04_b_2_2 <= (~(g02_or02_5_5 | g02_or02_4_4))
    g02_or04_b_3_3 <= (~(g02_or02_7_7 | g02_or02_6_6))
    g02_or04_b <= cat(g02_or04_b_3_3, g02_or04_b_2_2, g02_or04_b_1_1, g02_or04_b_0_0)
    g03_or04_b_0_0 <= (~(g03_or02_1_1 | g03_or02_0_0))
    g03_or04_b_1_1 <= (~(g03_or02_3_3 | g03_or02_2_2))
    g03_or04_b_2_2 <= (~(g03_or02_5_5 | g03_or02_4_4))
    g03_or04_b_3_3 <= (~(g03_or02_7_7 | g03_or02_6_6))
    g03_or04_b <= cat(g03_or04_b_3_3, g03_or04_b_2_2, g03_or04_b_1_1, g03_or04_b_0_0)
    g04_or04_b_0_0 <= (~(g04_or02_1_1 | g04_or02_0_0))
    g04_or04_b_1_1 <= (~(g04_or02_3_3 | g04_or02_2_2))
    g04_or04_b_2_2 <= (~(g04_or02_5_5 | g04_or02_4_4))
    g04_or04_b_3_3 <= (~(g04_or02_7_7 | g04_or02_6_6))
    g04_or04_b <= cat(g04_or04_b_3_3, g04_or04_b_2_2, g04_or04_b_1_1, g04_or04_b_0_0)
    g05_or04_b_0_0 <= (~(g05_or02_1_1 | g05_or02_0_0))
    g05_or04_b_1_1 <= (~(g05_or02_3_3 | g05_or02_2_2))
    g05_or04_b_2_2 <= (~(g05_or02_5_5 | g05_or02_4_4))
    g05_or04_b_3_3 <= (~(g05_or02_7_7 | g05_or02_6_6))
    g05_or04_b <= cat(g05_or04_b_3_3, g05_or04_b_2_2, g05_or04_b_1_1, g05_or04_b_0_0)
    g06_or04_b_0_0 <= (~(g06_or02_1_1 | g06_or02_0_0))
    g06_or04_b_1_1 <= (~(g06_or02_3_3 | g06_or02_2_2))
    g06_or04_b_2_2 <= (~(g06_or02_5_5 | g06_or02_4_4))
    g06_or04_b_3_3 <= (~(g06_or02_7_7 | g06_or02_6_6))
    g06_or04_b <= cat(g06_or04_b_3_3, g06_or04_b_2_2, g06_or04_b_1_1, g06_or04_b_0_0)
    g07_or04_b_0_0 <= (~(g07_or02_1_1 | g07_or02_0_0))
    g07_or04_b_1_1 <= (~(g07_or02_3_3 | g07_or02_2_2))
    g07_or04_b_2_2 <= (~(g07_or02_5_5 | g07_or02_4_4))
    g07_or04_b_3_3 <= (~(g07_or02_7_7 | g07_or02_6_6))
    g07_or04_b <= cat(g07_or04_b_3_3, g07_or04_b_2_2, g07_or04_b_1_1, g07_or04_b_0_0)
    g08_or04_b_0_0 <= (~(g08_or02_1_1 | g08_or02_0_0))
    g08_or04_b_1_1 <= (~(g08_or02_3_3 | g08_or02_2_2))
    g08_or04_b_2_2 <= (~(g08_or02_5_5 | g08_or02_4_4))
    g08_or04_b_3_3 <= (~(g08_or02_7_7 | g08_or02_6_6))
    g08_or04_b <= cat(g08_or04_b_3_3, g08_or04_b_2_2, g08_or04_b_1_1, g08_or04_b_0_0)
    g09_or04_b_0_0 <= (~(g09_or02_1_1 | g09_or02_0_0))
    g09_or04_b_1_1 <= (~(g09_or02_3_3 | g09_or02_2_2))
    g09_or04_b_2_2 <= (~(g09_or02_5_5 | g09_or02_4_4))
    g09_or04_b_3_3 <= (~(g09_or02_7_7 | g09_or02_6_6))
    g09_or04_b <= cat(g09_or04_b_3_3, g09_or04_b_2_2, g09_or04_b_1_1, g09_or04_b_0_0)
    g10_or04_b_0_0 <= (~(g10_or02_1_1 | g10_or02_0_0))
    g10_or04_b_1_1 <= (~(g10_or02_3_3 | g10_or02_2_2))
    g10_or04_b_2_2 <= (~(g10_or02_5_5 | g10_or02_4_4))
    g10_or04_b <= cat(g10_or04_b_2_2, g10_or04_b_1_1, g10_or04_b_0_0)
    g01_or08_0_0 <= (~(g01_or04_b_1_1 & g01_or04_b_0_0))
    g01_or08_1_1 <= (~(g01_or04_b_3_3 & g01_or04_b_2_2))
    g01_or08 <= cat(g01_or08_1_1, g01_or08_0_0)
    g02_or08_0_0 <= (~(g02_or04_b_1_1 & g02_or04_b_0_0))
    g02_or08_1_1 <= (~(g02_or04_b_3_3 & g02_or04_b_2_2))
    g02_or08 <= cat(g02_or08_1_1, g02_or08_0_0)
    g03_or08_0_0 <= (~(g03_or04_b_1_1 & g03_or04_b_0_0))
    g03_or08_1_1 <= (~(g03_or04_b_3_3 & g03_or04_b_2_2))
    g03_or08 <= cat(g03_or08_1_1, g03_or08_0_0)
    g04_or08_0_0 <= (~(g04_or04_b_1_1 & g04_or04_b_0_0))
    g04_or08_1_1 <= (~(g04_or04_b_3_3 & g04_or04_b_2_2))
    g04_or08 <= cat(g04_or08_1_1, g04_or08_0_0)
    g05_or08_0_0 <= (~(g05_or04_b_1_1 & g05_or04_b_0_0))
    g05_or08_1_1 <= (~(g05_or04_b_3_3 & g05_or04_b_2_2))
    g05_or08 <= cat(g05_or08_1_1, g05_or08_0_0)
    g06_or08_0_0 <= (~(g06_or04_b_1_1 & g06_or04_b_0_0))
    g06_or08_1_1 <= (~(g06_or04_b_3_3 & g06_or04_b_2_2))
    g06_or08 <= cat(g06_or08_1_1, g06_or08_0_0)
    g07_or08_0_0 <= (~(g07_or04_b_1_1 & g07_or04_b_0_0))
    g07_or08_1_1 <= (~(g07_or04_b_3_3 & g07_or04_b_2_2))
    g07_or08 <= cat(g07_or08_1_1, g07_or08_0_0)
    g08_or08_0_0 <= (~(g08_or04_b_1_1 & g08_or04_b_0_0))
    g08_or08_1_1 <= (~(g08_or04_b_3_3 & g08_or04_b_2_2))
    g08_or08 <= cat(g08_or08_1_1, g08_or08_0_0)
    g09_or08_0_0 <= (~(g09_or04_b_1_1 & g09_or04_b_0_0))
    g09_or08_1_1 <= (~(g09_or04_b_3_3 & g09_or04_b_2_2))
    g09_or08 <= cat(g09_or08_1_1, g09_or08_0_0)
    g10_or08_0_0 <= (~g10_or04_b_0_0)
    g10_or08_1_1 <= (~(g10_or04_b_2_2 & g10_or04_b_1_1))
    g10_or08 <= cat(g10_or08_1_1, g10_or08_0_0)
    ex5_or_grp16_0_0 <= (~g10_or16_b)
    ex5_or_grp16_1_1 <= (~g09_or16_b)
    ex5_or_grp16_2_2 <= (~g08_or16_b)
    ex5_or_grp16_3_3 <= (~g07_or16_b)
    ex5_or_grp16_4_4 <= (~g06_or16_b)
    ex5_or_grp16_5_5 <= (~g05_or16_b)
    ex5_or_grp16_6_6 <= (~g04_or16_b)
    ex5_or_grp16_7_7 <= (~g03_or16_b)
    ex5_or_grp16_8_8 <= (~g02_or16_b)
    ex5_or_grp16_9_9 <= (~g01_or16_b)
    ex5_or_grp16_10_10 <= (~g00_or16_b)
    ex5_or_grp16 <= cat(
      ex5_or_grp16_10_10, ex5_or_grp16_9_9, ex5_or_grp16_8_8, ex5_or_grp16_7_7, ex5_or_grp16_6_6,
      ex5_or_grp16_5_5, ex5_or_grp16_4_4, ex5_or_grp16_3_3, ex5_or_grp16_2_2, ex5_or_grp16_1_1,
      ex5_or_grp16_0_0
    )
  end
end
