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

# dev/verilog/work/fu_alg_or16.v:33 (fixed configuration)
class FuAlgOr16 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_alg_or16"
  end

  input :ex3_sh_lvl2, width: 68
  output :ex3_sticky_or16, width: 5

  wire :ex3_g1o2_b, width: 8
  wire :ex3_g2o2_b, width: 8
  wire :ex3_g3o2_b, width: 8
  wire :ex3_g4o2_b, width: 8
  wire :ex3_g1o4, width: 4
  wire :ex3_g2o4, width: 4
  wire :ex3_g3o4, width: 4
  wire :ex3_g4o4, width: 4
  wire :ex3_g0o8_b, width: 2
  wire :ex3_g1o8_b, width: 2
  wire :ex3_g2o8_b, width: 2
  wire :ex3_g3o8_b, width: 2
  wire :ex3_g4o8_b, width: 2
  wire :ex3_o16, width: 5
  wire :ex3_o16_b, width: 5
  wire :ex3_g1o2_b_0_0
  wire :ex3_g1o2_b_1_1
  wire :ex3_g1o2_b_2_2
  wire :ex3_g1o2_b_3_3
  wire :ex3_g1o2_b_4_4
  wire :ex3_g1o2_b_5_5
  wire :ex3_g1o2_b_6_6
  wire :ex3_g1o2_b_7_7
  wire :ex3_g2o2_b_0_0
  wire :ex3_g2o2_b_1_1
  wire :ex3_g2o2_b_2_2
  wire :ex3_g2o2_b_3_3
  wire :ex3_g2o2_b_4_4
  wire :ex3_g2o2_b_5_5
  wire :ex3_g2o2_b_6_6
  wire :ex3_g2o2_b_7_7
  wire :ex3_g3o2_b_0_0
  wire :ex3_g3o2_b_1_1
  wire :ex3_g3o2_b_2_2
  wire :ex3_g3o2_b_3_3
  wire :ex3_g3o2_b_4_4
  wire :ex3_g3o2_b_5_5
  wire :ex3_g3o2_b_6_6
  wire :ex3_g3o2_b_7_7
  wire :ex3_g4o2_b_0_0
  wire :ex3_g4o2_b_1_1
  wire :ex3_g4o2_b_2_2
  wire :ex3_g4o2_b_3_3
  wire :ex3_g4o2_b_4_4
  wire :ex3_g4o2_b_5_5
  wire :ex3_g4o2_b_6_6
  wire :ex3_g4o2_b_7_7
  wire :ex3_g1o4_0_0
  wire :ex3_g1o4_1_1
  wire :ex3_g1o4_2_2
  wire :ex3_g1o4_3_3
  wire :ex3_g2o4_0_0
  wire :ex3_g2o4_1_1
  wire :ex3_g2o4_2_2
  wire :ex3_g2o4_3_3
  wire :ex3_g3o4_0_0
  wire :ex3_g3o4_1_1
  wire :ex3_g3o4_2_2
  wire :ex3_g3o4_3_3
  wire :ex3_g4o4_0_0
  wire :ex3_g4o4_1_1
  wire :ex3_g4o4_2_2
  wire :ex3_g4o4_3_3
  wire :ex3_g0o8_b_0_0
  wire :ex3_g0o8_b_1_1
  wire :ex3_g1o8_b_0_0
  wire :ex3_g1o8_b_1_1
  wire :ex3_g2o8_b_0_0
  wire :ex3_g2o8_b_1_1
  wire :ex3_g3o8_b_0_0
  wire :ex3_g3o8_b_1_1
  wire :ex3_g4o8_b_0_0
  wire :ex3_g4o8_b_1_1
  wire :ex3_o16_0_0
  wire :ex3_o16_1_1
  wire :ex3_o16_2_2
  wire :ex3_o16_3_3
  wire :ex3_o16_4_4
  wire :ex3_o16_b_0_0
  wire :ex3_o16_b_1_1
  wire :ex3_o16_b_2_2
  wire :ex3_o16_b_3_3
  wire :ex3_o16_b_4_4
  wire :ex3_sticky_or16_0_0
  wire :ex3_sticky_or16_1_1
  wire :ex3_sticky_or16_2_2
  wire :ex3_sticky_or16_3_3
  wire :ex3_sticky_or16_4_4

  behavior do
    ex3_g1o2_b_0_0 <= (~(ex3_sh_lvl2[49] | ex3_sh_lvl2[48]))
    ex3_g1o2_b_1_1 <= (~(ex3_sh_lvl2[51] | ex3_sh_lvl2[50]))
    ex3_g1o2_b_2_2 <= (~(ex3_sh_lvl2[53] | ex3_sh_lvl2[52]))
    ex3_g1o2_b_3_3 <= (~(ex3_sh_lvl2[55] | ex3_sh_lvl2[54]))
    ex3_g1o2_b_4_4 <= (~(ex3_sh_lvl2[57] | ex3_sh_lvl2[56]))
    ex3_g1o2_b_5_5 <= (~(ex3_sh_lvl2[59] | ex3_sh_lvl2[58]))
    ex3_g1o2_b_6_6 <= (~(ex3_sh_lvl2[61] | ex3_sh_lvl2[60]))
    ex3_g1o2_b_7_7 <= (~(ex3_sh_lvl2[63] | ex3_sh_lvl2[62]))
    ex3_g1o2_b <= cat(
      ex3_g1o2_b_7_7, ex3_g1o2_b_6_6, ex3_g1o2_b_5_5, ex3_g1o2_b_4_4, ex3_g1o2_b_3_3, ex3_g1o2_b_2_2,
      ex3_g1o2_b_1_1, ex3_g1o2_b_0_0
    )
    ex3_g2o2_b_0_0 <= (~(ex3_sh_lvl2[33] | ex3_sh_lvl2[32]))
    ex3_g2o2_b_1_1 <= (~(ex3_sh_lvl2[35] | ex3_sh_lvl2[34]))
    ex3_g2o2_b_2_2 <= (~(ex3_sh_lvl2[37] | ex3_sh_lvl2[36]))
    ex3_g2o2_b_3_3 <= (~(ex3_sh_lvl2[39] | ex3_sh_lvl2[38]))
    ex3_g2o2_b_4_4 <= (~(ex3_sh_lvl2[41] | ex3_sh_lvl2[40]))
    ex3_g2o2_b_5_5 <= (~(ex3_sh_lvl2[43] | ex3_sh_lvl2[42]))
    ex3_g2o2_b_6_6 <= (~(ex3_sh_lvl2[45] | ex3_sh_lvl2[44]))
    ex3_g2o2_b_7_7 <= (~(ex3_sh_lvl2[47] | ex3_sh_lvl2[46]))
    ex3_g2o2_b <= cat(
      ex3_g2o2_b_7_7, ex3_g2o2_b_6_6, ex3_g2o2_b_5_5, ex3_g2o2_b_4_4, ex3_g2o2_b_3_3, ex3_g2o2_b_2_2,
      ex3_g2o2_b_1_1, ex3_g2o2_b_0_0
    )
    ex3_g3o2_b_0_0 <= (~(ex3_sh_lvl2[17] | ex3_sh_lvl2[16]))
    ex3_g3o2_b_1_1 <= (~(ex3_sh_lvl2[19] | ex3_sh_lvl2[18]))
    ex3_g3o2_b_2_2 <= (~(ex3_sh_lvl2[21] | ex3_sh_lvl2[20]))
    ex3_g3o2_b_3_3 <= (~(ex3_sh_lvl2[23] | ex3_sh_lvl2[22]))
    ex3_g3o2_b_4_4 <= (~(ex3_sh_lvl2[25] | ex3_sh_lvl2[24]))
    ex3_g3o2_b_5_5 <= (~(ex3_sh_lvl2[27] | ex3_sh_lvl2[26]))
    ex3_g3o2_b_6_6 <= (~(ex3_sh_lvl2[29] | ex3_sh_lvl2[28]))
    ex3_g3o2_b_7_7 <= (~(ex3_sh_lvl2[31] | ex3_sh_lvl2[30]))
    ex3_g3o2_b <= cat(
      ex3_g3o2_b_7_7, ex3_g3o2_b_6_6, ex3_g3o2_b_5_5, ex3_g3o2_b_4_4, ex3_g3o2_b_3_3, ex3_g3o2_b_2_2,
      ex3_g3o2_b_1_1, ex3_g3o2_b_0_0
    )
    ex3_g4o2_b_0_0 <= (~(ex3_sh_lvl2[1] | ex3_sh_lvl2[0]))
    ex3_g4o2_b_1_1 <= (~(ex3_sh_lvl2[3] | ex3_sh_lvl2[2]))
    ex3_g4o2_b_2_2 <= (~(ex3_sh_lvl2[5] | ex3_sh_lvl2[4]))
    ex3_g4o2_b_3_3 <= (~(ex3_sh_lvl2[7] | ex3_sh_lvl2[6]))
    ex3_g4o2_b_4_4 <= (~(ex3_sh_lvl2[9] | ex3_sh_lvl2[8]))
    ex3_g4o2_b_5_5 <= (~(ex3_sh_lvl2[11] | ex3_sh_lvl2[10]))
    ex3_g4o2_b_6_6 <= (~(ex3_sh_lvl2[13] | ex3_sh_lvl2[12]))
    ex3_g4o2_b_7_7 <= (~(ex3_sh_lvl2[15] | ex3_sh_lvl2[14]))
    ex3_g4o2_b <= cat(
      ex3_g4o2_b_7_7, ex3_g4o2_b_6_6, ex3_g4o2_b_5_5, ex3_g4o2_b_4_4, ex3_g4o2_b_3_3, ex3_g4o2_b_2_2,
      ex3_g4o2_b_1_1, ex3_g4o2_b_0_0
    )
    ex3_g1o4_0_0 <= (~(ex3_g1o2_b_1_1 & ex3_g1o2_b_0_0))
    ex3_g1o4_1_1 <= (~(ex3_g1o2_b_3_3 & ex3_g1o2_b_2_2))
    ex3_g1o4_2_2 <= (~(ex3_g1o2_b_5_5 & ex3_g1o2_b_4_4))
    ex3_g1o4_3_3 <= (~(ex3_g1o2_b_7_7 & ex3_g1o2_b_6_6))
    ex3_g1o4 <= cat(ex3_g1o4_3_3, ex3_g1o4_2_2, ex3_g1o4_1_1, ex3_g1o4_0_0)
    ex3_g2o4_0_0 <= (~(ex3_g2o2_b_1_1 & ex3_g2o2_b_0_0))
    ex3_g2o4_1_1 <= (~(ex3_g2o2_b_3_3 & ex3_g2o2_b_2_2))
    ex3_g2o4_2_2 <= (~(ex3_g2o2_b_5_5 & ex3_g2o2_b_4_4))
    ex3_g2o4_3_3 <= (~(ex3_g2o2_b_7_7 & ex3_g2o2_b_6_6))
    ex3_g2o4 <= cat(ex3_g2o4_3_3, ex3_g2o4_2_2, ex3_g2o4_1_1, ex3_g2o4_0_0)
    ex3_g3o4_0_0 <= (~(ex3_g3o2_b_1_1 & ex3_g3o2_b_0_0))
    ex3_g3o4_1_1 <= (~(ex3_g3o2_b_3_3 & ex3_g3o2_b_2_2))
    ex3_g3o4_2_2 <= (~(ex3_g3o2_b_5_5 & ex3_g3o2_b_4_4))
    ex3_g3o4_3_3 <= (~(ex3_g3o2_b_7_7 & ex3_g3o2_b_6_6))
    ex3_g3o4 <= cat(ex3_g3o4_3_3, ex3_g3o4_2_2, ex3_g3o4_1_1, ex3_g3o4_0_0)
    ex3_g4o4_0_0 <= (~(ex3_g4o2_b_1_1 & ex3_g4o2_b_0_0))
    ex3_g4o4_1_1 <= (~(ex3_g4o2_b_3_3 & ex3_g4o2_b_2_2))
    ex3_g4o4_2_2 <= (~(ex3_g4o2_b_5_5 & ex3_g4o2_b_4_4))
    ex3_g4o4_3_3 <= (~(ex3_g4o2_b_7_7 & ex3_g4o2_b_6_6))
    ex3_g4o4 <= cat(ex3_g4o4_3_3, ex3_g4o4_2_2, ex3_g4o4_1_1, ex3_g4o4_0_0)
    ex3_g0o8_b_0_0 <= (~(ex3_sh_lvl2[65] | ex3_sh_lvl2[64]))
    ex3_g0o8_b_1_1 <= (~(ex3_sh_lvl2[67] | ex3_sh_lvl2[66]))
    ex3_g0o8_b <= cat(ex3_g0o8_b_1_1, ex3_g0o8_b_0_0)
    ex3_g1o8_b_0_0 <= (~(ex3_g1o4_1_1 | ex3_g1o4_0_0))
    ex3_g1o8_b_1_1 <= (~(ex3_g1o4_3_3 | ex3_g1o4_2_2))
    ex3_g1o8_b <= cat(ex3_g1o8_b_1_1, ex3_g1o8_b_0_0)
    ex3_g2o8_b_0_0 <= (~(ex3_g2o4_1_1 | ex3_g2o4_0_0))
    ex3_g2o8_b_1_1 <= (~(ex3_g2o4_3_3 | ex3_g2o4_2_2))
    ex3_g2o8_b <= cat(ex3_g2o8_b_1_1, ex3_g2o8_b_0_0)
    ex3_g3o8_b_0_0 <= (~(ex3_g3o4_1_1 | ex3_g3o4_0_0))
    ex3_g3o8_b_1_1 <= (~(ex3_g3o4_3_3 | ex3_g3o4_2_2))
    ex3_g3o8_b <= cat(ex3_g3o8_b_1_1, ex3_g3o8_b_0_0)
    ex3_g4o8_b_0_0 <= (~(ex3_g4o4_1_1 | ex3_g4o4_0_0))
    ex3_g4o8_b_1_1 <= (~(ex3_g4o4_3_3 | ex3_g4o4_2_2))
    ex3_g4o8_b <= cat(ex3_g4o8_b_1_1, ex3_g4o8_b_0_0)
    ex3_o16_0_0 <= (~(ex3_g4o8_b_1_1 & ex3_g4o8_b_0_0))
    ex3_o16_1_1 <= (~(ex3_g3o8_b_1_1 & ex3_g3o8_b_0_0))
    ex3_o16_2_2 <= (~(ex3_g2o8_b_1_1 & ex3_g2o8_b_0_0))
    ex3_o16_3_3 <= (~(ex3_g1o8_b_1_1 & ex3_g1o8_b_0_0))
    ex3_o16_4_4 <= (~(ex3_g0o8_b_1_1 & ex3_g0o8_b_0_0))
    ex3_o16 <= cat(ex3_o16_4_4, ex3_o16_3_3, ex3_o16_2_2, ex3_o16_1_1, ex3_o16_0_0)
    ex3_o16_b_0_0 <= (~ex3_o16_0_0)
    ex3_o16_b_1_1 <= (~ex3_o16_1_1)
    ex3_o16_b_2_2 <= (~ex3_o16_2_2)
    ex3_o16_b_3_3 <= (~ex3_o16_3_3)
    ex3_o16_b_4_4 <= (~ex3_o16_4_4)
    ex3_o16_b <= cat(ex3_o16_b_4_4, ex3_o16_b_3_3, ex3_o16_b_2_2, ex3_o16_b_1_1, ex3_o16_b_0_0)
    ex3_sticky_or16_0_0 <= (~ex3_o16_b_0_0)
    ex3_sticky_or16_1_1 <= (~ex3_o16_b_1_1)
    ex3_sticky_or16_2_2 <= (~ex3_o16_b_2_2)
    ex3_sticky_or16_3_3 <= (~ex3_o16_b_3_3)
    ex3_sticky_or16_4_4 <= (~ex3_o16_b_4_4)
    ex3_sticky_or16 <= cat(
      ex3_sticky_or16_4_4, ex3_sticky_or16_3_3, ex3_sticky_or16_2_2, ex3_sticky_or16_1_1,
      ex3_sticky_or16_0_0
    )
  end
end
