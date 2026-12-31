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
# ////############################################################################
# ////#####  FUQ_GEST_inc19.VHDL                                         #########
# ////#####  side pipe for graphics estimates                            #########
# ////#####  flogefp, fexptefp                                           #########
# ////#####                                                              #########
# ////############################################################################

# dev/verilog/work/fu_gst_inc19.v:38 (fixed configuration)
class FuGstInc19 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_gst_inc19"
  end

  input :a, width: 19
  output :o, width: 19

  wire :a_sum, width: 19
  wire :a_cout_b, width: 18
  wire :g2_b, width: 18
  wire :g4, width: 18
  wire :g8_b, width: 18
  wire :g16, width: 18
  wire :g2_b_0_0
  wire :g2_b_1_1
  wire :g2_b_2_2
  wire :g2_b_3_3
  wire :g2_b_4_4
  wire :g2_b_5_5
  wire :g2_b_6_6
  wire :g2_b_7_7
  wire :g2_b_8_8
  wire :g2_b_9_9
  wire :g2_b_10_10
  wire :g2_b_11_11
  wire :g2_b_12_12
  wire :g2_b_13_13
  wire :g2_b_14_14
  wire :g2_b_15_15
  wire :g2_b_16_16
  wire :g2_b_17_17
  wire :g4_0_0
  wire :g4_1_1
  wire :g4_2_2
  wire :g4_3_3
  wire :g4_4_4
  wire :g4_5_5
  wire :g4_6_6
  wire :g4_7_7
  wire :g4_8_8
  wire :g4_9_9
  wire :g4_10_10
  wire :g4_11_11
  wire :g4_12_12
  wire :g4_13_13
  wire :g4_14_14
  wire :g4_15_15
  wire :g4_16_16
  wire :g4_17_17
  wire :g8_b_0_0
  wire :g8_b_1_1
  wire :g8_b_2_2
  wire :g8_b_3_3
  wire :g8_b_4_4
  wire :g8_b_5_5
  wire :g8_b_6_6
  wire :g8_b_7_7
  wire :g8_b_8_8
  wire :g8_b_9_9
  wire :g8_b_10_10
  wire :g8_b_11_11
  wire :g8_b_12_12
  wire :g8_b_13_13
  wire :g8_b_14_14
  wire :g8_b_15_15
  wire :g8_b_16_16
  wire :g8_b_17_17
  wire :g16_0_0
  wire :g16_1_1
  wire :g16_2_2
  wire :g16_3_3
  wire :g16_4_4
  wire :g16_5_5
  wire :g16_6_6
  wire :g16_7_7
  wire :g16_8_8
  wire :g16_9_9
  wire :g16_10_10
  wire :g16_11_11
  wire :g16_12_12
  wire :g16_13_13
  wire :g16_14_14
  wire :g16_15_15
  wire :g16_16_16
  wire :g16_17_17
  wire :a_cout_b_0_0
  wire :a_cout_b_1_1
  wire :a_cout_b_2_2
  wire :a_cout_b_3_3
  wire :a_cout_b_4_4
  wire :a_cout_b_5_5
  wire :a_cout_b_6_6
  wire :a_cout_b_7_7
  wire :a_cout_b_8_8
  wire :a_cout_b_9_9
  wire :a_cout_b_10_10
  wire :a_cout_b_11_11
  wire :a_cout_b_12_12
  wire :a_cout_b_13_13
  wire :a_cout_b_14_14
  wire :a_cout_b_15_15
  wire :a_cout_b_16_16
  wire :a_cout_b_17_17
  wire :a_sum_0_0
  wire :a_sum_18_1, width: 18
  wire :o_0_0
  wire :o_18_1, width: 18

  behavior do
    g2_b_0_0 <= (~a[0])
    g2_b_1_1 <= (~(a[1] & a[0]))
    g2_b_2_2 <= (~(a[2] & a[1]))
    g2_b_3_3 <= (~(a[3] & a[2]))
    g2_b_4_4 <= (~(a[4] & a[3]))
    g2_b_5_5 <= (~(a[5] & a[4]))
    g2_b_6_6 <= (~(a[6] & a[5]))
    g2_b_7_7 <= (~(a[7] & a[6]))
    g2_b_8_8 <= (~(a[8] & a[7]))
    g2_b_9_9 <= (~(a[9] & a[8]))
    g2_b_10_10 <= (~(a[10] & a[9]))
    g2_b_11_11 <= (~(a[11] & a[10]))
    g2_b_12_12 <= (~(a[12] & a[11]))
    g2_b_13_13 <= (~(a[13] & a[12]))
    g2_b_14_14 <= (~(a[14] & a[13]))
    g2_b_15_15 <= (~(a[15] & a[14]))
    g2_b_16_16 <= (~(a[16] & a[15]))
    g2_b_17_17 <= (~(a[17] & a[16]))
    g2_b <= cat(
      g2_b_17_17, g2_b_16_16, g2_b_15_15, g2_b_14_14, g2_b_13_13, g2_b_12_12, g2_b_11_11, g2_b_10_10,
      g2_b_9_9, g2_b_8_8, g2_b_7_7, g2_b_6_6, g2_b_5_5, g2_b_4_4, g2_b_3_3, g2_b_2_2, g2_b_1_1,
      g2_b_0_0
    )
    g4_0_0 <= (~g2_b_0_0)
    g4_1_1 <= (~g2_b_1_1)
    g4_2_2 <= (~(g2_b_2_2 | g2_b_0_0))
    g4_3_3 <= (~(g2_b_3_3 | g2_b_1_1))
    g4_4_4 <= (~(g2_b_4_4 | g2_b_2_2))
    g4_5_5 <= (~(g2_b_5_5 | g2_b_3_3))
    g4_6_6 <= (~(g2_b_6_6 | g2_b_4_4))
    g4_7_7 <= (~(g2_b_7_7 | g2_b_5_5))
    g4_8_8 <= (~(g2_b_8_8 | g2_b_6_6))
    g4_9_9 <= (~(g2_b_9_9 | g2_b_7_7))
    g4_10_10 <= (~(g2_b_10_10 | g2_b_8_8))
    g4_11_11 <= (~(g2_b_11_11 | g2_b_9_9))
    g4_12_12 <= (~(g2_b_12_12 | g2_b_10_10))
    g4_13_13 <= (~(g2_b_13_13 | g2_b_11_11))
    g4_14_14 <= (~(g2_b_14_14 | g2_b_12_12))
    g4_15_15 <= (~(g2_b_15_15 | g2_b_13_13))
    g4_16_16 <= (~(g2_b_16_16 | g2_b_14_14))
    g4_17_17 <= (~(g2_b_17_17 | g2_b_15_15))
    g4 <= cat(
      g4_17_17, g4_16_16, g4_15_15, g4_14_14, g4_13_13, g4_12_12, g4_11_11, g4_10_10, g4_9_9, g4_8_8,
      g4_7_7, g4_6_6, g4_5_5, g4_4_4, g4_3_3, g4_2_2, g4_1_1, g4_0_0
    )
    g8_b_0_0 <= (~g4_0_0)
    g8_b_1_1 <= (~g4_1_1)
    g8_b_2_2 <= (~g4_2_2)
    g8_b_3_3 <= (~g4_3_3)
    g8_b_4_4 <= (~(g4_4_4 & g4_0_0))
    g8_b_5_5 <= (~(g4_5_5 & g4_1_1))
    g8_b_6_6 <= (~(g4_6_6 & g4_2_2))
    g8_b_7_7 <= (~(g4_7_7 & g4_3_3))
    g8_b_8_8 <= (~(g4_8_8 & g4_4_4))
    g8_b_9_9 <= (~(g4_9_9 & g4_5_5))
    g8_b_10_10 <= (~(g4_10_10 & g4_6_6))
    g8_b_11_11 <= (~(g4_11_11 & g4_7_7))
    g8_b_12_12 <= (~(g4_12_12 & g4_8_8))
    g8_b_13_13 <= (~(g4_13_13 & g4_9_9))
    g8_b_14_14 <= (~(g4_14_14 & g4_10_10))
    g8_b_15_15 <= (~(g4_15_15 & g4_11_11))
    g8_b_16_16 <= (~(g4_16_16 & g4_12_12))
    g8_b_17_17 <= (~(g4_17_17 & g4_13_13))
    g8_b <= cat(
      g8_b_17_17, g8_b_16_16, g8_b_15_15, g8_b_14_14, g8_b_13_13, g8_b_12_12, g8_b_11_11, g8_b_10_10,
      g8_b_9_9, g8_b_8_8, g8_b_7_7, g8_b_6_6, g8_b_5_5, g8_b_4_4, g8_b_3_3, g8_b_2_2, g8_b_1_1,
      g8_b_0_0
    )
    g16_0_0 <= (~g8_b_0_0)
    g16_1_1 <= (~g8_b_1_1)
    g16_2_2 <= (~g8_b_2_2)
    g16_3_3 <= (~g8_b_3_3)
    g16_4_4 <= (~g8_b_4_4)
    g16_5_5 <= (~g8_b_5_5)
    g16_6_6 <= (~g8_b_6_6)
    g16_7_7 <= (~g8_b_7_7)
    g16_8_8 <= (~(g8_b_8_8 | g8_b_0_0))
    g16_9_9 <= (~(g8_b_9_9 | g8_b_1_1))
    g16_10_10 <= (~(g8_b_10_10 | g8_b_2_2))
    g16_11_11 <= (~(g8_b_11_11 | g8_b_3_3))
    g16_12_12 <= (~(g8_b_12_12 | g8_b_4_4))
    g16_13_13 <= (~(g8_b_13_13 | g8_b_5_5))
    g16_14_14 <= (~(g8_b_14_14 | g8_b_6_6))
    g16_15_15 <= (~(g8_b_15_15 | g8_b_7_7))
    g16_16_16 <= (~(g8_b_16_16 | g8_b_8_8))
    g16_17_17 <= (~(g8_b_17_17 | g8_b_9_9))
    g16 <= cat(
      g16_17_17, g16_16_16, g16_15_15, g16_14_14, g16_13_13, g16_12_12, g16_11_11, g16_10_10, g16_9_9,
      g16_8_8, g16_7_7, g16_6_6, g16_5_5, g16_4_4, g16_3_3, g16_2_2, g16_1_1, g16_0_0
    )
    a_cout_b_0_0 <= (~g16_0_0)
    a_cout_b_1_1 <= (~g16_1_1)
    a_cout_b_2_2 <= (~g16_2_2)
    a_cout_b_3_3 <= (~g16_3_3)
    a_cout_b_4_4 <= (~g16_4_4)
    a_cout_b_5_5 <= (~g16_5_5)
    a_cout_b_6_6 <= (~g16_6_6)
    a_cout_b_7_7 <= (~g16_7_7)
    a_cout_b_8_8 <= (~g16_8_8)
    a_cout_b_9_9 <= (~g16_9_9)
    a_cout_b_10_10 <= (~g16_10_10)
    a_cout_b_11_11 <= (~g16_11_11)
    a_cout_b_12_12 <= (~g16_12_12)
    a_cout_b_13_13 <= (~g16_13_13)
    a_cout_b_14_14 <= (~g16_14_14)
    a_cout_b_15_15 <= (~g16_15_15)
    a_cout_b_16_16 <= (~(g16_16_16 & g16_0_0))
    a_cout_b_17_17 <= (~(g16_17_17 & g16_1_1))
    a_cout_b <= cat(
      a_cout_b_17_17, a_cout_b_16_16, a_cout_b_15_15, a_cout_b_14_14, a_cout_b_13_13, a_cout_b_12_12,
      a_cout_b_11_11, a_cout_b_10_10, a_cout_b_9_9, a_cout_b_8_8, a_cout_b_7_7, a_cout_b_6_6,
      a_cout_b_5_5, a_cout_b_4_4, a_cout_b_3_3, a_cout_b_2_2, a_cout_b_1_1, a_cout_b_0_0
    )
    a_sum_0_0 <= (~a[0])
    a_sum_18_1 <= a[18..1]
    a_sum <= cat(a_sum_18_1, a_sum_0_0)
    o_0_0 <= a_sum_0_0
    o_18_1 <= (~(a_sum_18_1 ^ a_cout_b))
    o <= cat(o_18_1, o_0_0)
  end
end
