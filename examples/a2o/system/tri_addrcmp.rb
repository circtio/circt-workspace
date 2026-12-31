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
# //  Description:  Address Decoder
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_addrcmp.v:35 (fixed configuration)
class TriAddrcmp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_addrcmp"
  end

  input :enable_lsb
  input :d0, width: 36
  input :d1, width: 36
  output :eq

  wire :eq01_b, width: 36
  wire :eq02, width: 19
  wire :eq04_b, width: 10
  wire :eq08, width: 5
  wire :eq24_b, width: 2
  wire :eq02_0_0
  wire :eq02_1_1
  wire :eq02_2_2
  wire :eq02_3_3
  wire :eq02_4_4
  wire :eq02_5_5
  wire :eq02_6_6
  wire :eq02_7_7
  wire :eq02_8_8
  wire :eq02_9_9
  wire :eq02_10_10
  wire :eq02_11_11
  wire :eq02_12_12
  wire :eq02_13_13
  wire :eq02_14_14
  wire :eq02_15_15
  wire :eq02_16_16
  wire :eq02_17_17
  wire :eq02_18_18
  wire :eq04_b_0_0
  wire :eq04_b_1_1
  wire :eq04_b_2_2
  wire :eq04_b_3_3
  wire :eq04_b_4_4
  wire :eq04_b_5_5
  wire :eq04_b_6_6
  wire :eq04_b_7_7
  wire :eq04_b_8_8
  wire :eq04_b_9_9
  wire :eq08_0_0
  wire :eq08_1_1
  wire :eq08_2_2
  wire :eq08_3_3
  wire :eq08_4_4
  wire :eq24_b_0_0
  wire :eq24_b_1_1

  behavior do
    eq01_b <= (d0 ^ d1)
    eq <= (~(eq24_b_1_1 | eq24_b_0_0))
    eq02_0_0 <= (~(eq01_b[0] & enable_lsb))
    eq02_1_1 <= (~eq01_b[1])
    eq02_2_2 <= (~(eq01_b[3] | eq01_b[2]))
    eq02_3_3 <= (~(eq01_b[5] | eq01_b[4]))
    eq02_4_4 <= (~(eq01_b[7] | eq01_b[6]))
    eq02_5_5 <= (~(eq01_b[9] | eq01_b[8]))
    eq02_6_6 <= (~(eq01_b[11] | eq01_b[10]))
    eq02_7_7 <= (~(eq01_b[13] | eq01_b[12]))
    eq02_8_8 <= (~(eq01_b[15] | eq01_b[14]))
    eq02_9_9 <= (~(eq01_b[17] | eq01_b[16]))
    eq02_10_10 <= (~(eq01_b[19] | eq01_b[18]))
    eq02_11_11 <= (~(eq01_b[21] | eq01_b[20]))
    eq02_12_12 <= (~(eq01_b[23] | eq01_b[22]))
    eq02_13_13 <= (~(eq01_b[25] | eq01_b[24]))
    eq02_14_14 <= (~(eq01_b[27] | eq01_b[26]))
    eq02_15_15 <= (~(eq01_b[29] | eq01_b[28]))
    eq02_16_16 <= (~(eq01_b[31] | eq01_b[30]))
    eq02_17_17 <= (~(eq01_b[33] | eq01_b[32]))
    eq02_18_18 <= (~(eq01_b[35] | eq01_b[34]))
    eq02 <= cat(
      eq02_18_18, eq02_17_17, eq02_16_16, eq02_15_15, eq02_14_14, eq02_13_13, eq02_12_12, eq02_11_11,
      eq02_10_10, eq02_9_9, eq02_8_8, eq02_7_7, eq02_6_6, eq02_5_5, eq02_4_4, eq02_3_3, eq02_2_2,
      eq02_1_1, eq02_0_0
    )
    eq04_b_0_0 <= (~eq02_0_0)
    eq04_b_1_1 <= (~(eq02_2_2 & eq02_1_1))
    eq04_b_2_2 <= (~(eq02_4_4 & eq02_3_3))
    eq04_b_3_3 <= (~(eq02_6_6 & eq02_5_5))
    eq04_b_4_4 <= (~(eq02_8_8 & eq02_7_7))
    eq04_b_5_5 <= (~(eq02_10_10 & eq02_9_9))
    eq04_b_6_6 <= (~(eq02_12_12 & eq02_11_11))
    eq04_b_7_7 <= (~(eq02_14_14 & eq02_13_13))
    eq04_b_8_8 <= (~(eq02_16_16 & eq02_15_15))
    eq04_b_9_9 <= (~(eq02_18_18 & eq02_17_17))
    eq04_b <= cat(
      eq04_b_9_9, eq04_b_8_8, eq04_b_7_7, eq04_b_6_6, eq04_b_5_5, eq04_b_4_4, eq04_b_3_3, eq04_b_2_2,
      eq04_b_1_1, eq04_b_0_0
    )
    eq08_0_0 <= (~(eq04_b_1_1 | eq04_b_0_0))
    eq08_1_1 <= (~(eq04_b_3_3 | eq04_b_2_2))
    eq08_2_2 <= (~(eq04_b_5_5 | eq04_b_4_4))
    eq08_3_3 <= (~(eq04_b_7_7 | eq04_b_6_6))
    eq08_4_4 <= (~(eq04_b_9_9 | eq04_b_8_8))
    eq08 <= cat(eq08_4_4, eq08_3_3, eq08_2_2, eq08_1_1, eq08_0_0)
    eq24_b_0_0 <= (~(eq08_1_1 & eq08_0_0))
    eq24_b_1_1 <= (~((eq08_4_4 & eq08_3_3) & eq08_2_2))
    eq24_b <= cat(eq24_b_1_1, eq24_b_0_0)
  end
end
