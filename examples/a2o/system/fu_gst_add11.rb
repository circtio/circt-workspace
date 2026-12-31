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
# ////#####  FUQ_GEST_add11.VHDL                                         #########
# ////#####  side pipe for graphics estimates                            #########
# ////#####  flogefp, fexptefp                                           #########
# ////#####                                                              #########
# ////############################################################################

# dev/verilog/work/fu_gst_add11.v:38 (fixed configuration)
class FuGstAdd11 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_gst_add11"
  end

  input :a_b, width: 11
  input :b_b, width: 11
  output :s0, width: 11

  wire :p1, width: 11
  wire :g1, width: 10
  wire :t1, width: 9
  wire :g2_b, width: 10
  wire :g4, width: 10
  wire :g8_b, width: 10
  wire :c16, width: 10
  wire :t2_b, width: 8
  wire :t4, width: 6
  wire :t8_b, width: 2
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
  wire :t2_b_0_0
  wire :t2_b_1_1
  wire :t2_b_2_2
  wire :t2_b_3_3
  wire :t2_b_4_4
  wire :t2_b_5_5
  wire :t2_b_6_6
  wire :t2_b_7_7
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
  wire :t4_0_0
  wire :t4_1_1
  wire :t4_2_2
  wire :t4_3_3
  wire :t4_4_4
  wire :t4_5_5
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
  wire :t8_b_0_0
  wire :t8_b_1_1
  wire :c16_0_0
  wire :c16_1_1
  wire :c16_2_2
  wire :c16_3_3
  wire :c16_4_4
  wire :c16_5_5
  wire :c16_6_6
  wire :c16_7_7
  wire :c16_8_8
  wire :c16_9_9
  wire :s0_0_0
  wire :s0_10_1, width: 10

  behavior do
    p1 <= (a_b ^ b_b)
    g1 <= (~(a_b[9..0] | b_b[9..0]))
    t1 <= (~(a_b[9..1] & b_b[9..1]))
    g2_b_0_0 <= (~g1[0])
    g2_b_1_1 <= (~(g1[1] | (t1[0] & g1[0])))
    g2_b_2_2 <= (~(g1[2] | (t1[1] & g1[1])))
    g2_b_3_3 <= (~(g1[3] | (t1[2] & g1[2])))
    g2_b_4_4 <= (~(g1[4] | (t1[3] & g1[3])))
    g2_b_5_5 <= (~(g1[5] | (t1[4] & g1[4])))
    g2_b_6_6 <= (~(g1[6] | (t1[5] & g1[5])))
    g2_b_7_7 <= (~(g1[7] | (t1[6] & g1[6])))
    g2_b_8_8 <= (~(g1[8] | (t1[7] & g1[7])))
    g2_b_9_9 <= (~(g1[9] | (t1[8] & g1[8])))
    g2_b <= cat(
      g2_b_9_9, g2_b_8_8, g2_b_7_7, g2_b_6_6, g2_b_5_5, g2_b_4_4, g2_b_3_3, g2_b_2_2, g2_b_1_1,
      g2_b_0_0
    )
    t2_b_0_0 <= (~(t1[1] & t1[0]))
    t2_b_1_1 <= (~(t1[2] & t1[1]))
    t2_b_2_2 <= (~(t1[3] & t1[2]))
    t2_b_3_3 <= (~(t1[4] & t1[3]))
    t2_b_4_4 <= (~(t1[5] & t1[4]))
    t2_b_5_5 <= (~(t1[6] & t1[5]))
    t2_b_6_6 <= (~(t1[7] & t1[6]))
    t2_b_7_7 <= (~(t1[8] & t1[7]))
    t2_b <= cat(t2_b_7_7, t2_b_6_6, t2_b_5_5, t2_b_4_4, t2_b_3_3, t2_b_2_2, t2_b_1_1, t2_b_0_0)
    g4_0_0 <= (~g2_b_0_0)
    g4_1_1 <= (~g2_b_1_1)
    g4_2_2 <= (~(g2_b_2_2 & (t2_b_0_0 | g2_b_0_0)))
    g4_3_3 <= (~(g2_b_3_3 & (t2_b_1_1 | g2_b_1_1)))
    g4_4_4 <= (~(g2_b_4_4 & (t2_b_2_2 | g2_b_2_2)))
    g4_5_5 <= (~(g2_b_5_5 & (t2_b_3_3 | g2_b_3_3)))
    g4_6_6 <= (~(g2_b_6_6 & (t2_b_4_4 | g2_b_4_4)))
    g4_7_7 <= (~(g2_b_7_7 & (t2_b_5_5 | g2_b_5_5)))
    g4_8_8 <= (~(g2_b_8_8 & (t2_b_6_6 | g2_b_6_6)))
    g4_9_9 <= (~(g2_b_9_9 & (t2_b_7_7 | g2_b_7_7)))
    g4 <= cat(g4_9_9, g4_8_8, g4_7_7, g4_6_6, g4_5_5, g4_4_4, g4_3_3, g4_2_2, g4_1_1, g4_0_0)
    t4_0_0 <= (~(t2_b_2_2 | t2_b_0_0))
    t4_1_1 <= (~(t2_b_3_3 | t2_b_1_1))
    t4_2_2 <= (~(t2_b_4_4 | t2_b_2_2))
    t4_3_3 <= (~(t2_b_5_5 | t2_b_3_3))
    t4_4_4 <= (~(t2_b_6_6 | t2_b_4_4))
    t4_5_5 <= (~(t2_b_7_7 | t2_b_5_5))
    t4 <= cat(t4_5_5, t4_4_4, t4_3_3, t4_2_2, t4_1_1, t4_0_0)
    g8_b_0_0 <= (~g4_0_0)
    g8_b_1_1 <= (~g4_1_1)
    g8_b_2_2 <= (~g4_2_2)
    g8_b_3_3 <= (~g4_3_3)
    g8_b_4_4 <= (~(g4_4_4 | (t4_0_0 & g4_0_0)))
    g8_b_5_5 <= (~(g4_5_5 | (t4_1_1 & g4_1_1)))
    g8_b_6_6 <= (~(g4_6_6 | (t4_2_2 & g4_2_2)))
    g8_b_7_7 <= (~(g4_7_7 | (t4_3_3 & g4_3_3)))
    g8_b_8_8 <= (~(g4_8_8 | (t4_4_4 & g4_4_4)))
    g8_b_9_9 <= (~(g4_9_9 | (t4_5_5 & g4_5_5)))
    g8_b <= cat(
      g8_b_9_9, g8_b_8_8, g8_b_7_7, g8_b_6_6, g8_b_5_5, g8_b_4_4, g8_b_3_3, g8_b_2_2, g8_b_1_1,
      g8_b_0_0
    )
    t8_b_0_0 <= (~(t4_4_4 & t4_0_0))
    t8_b_1_1 <= (~(t4_5_5 & t4_1_1))
    t8_b <= cat(t8_b_1_1, t8_b_0_0)
    c16_0_0 <= (~g8_b_0_0)
    c16_1_1 <= (~g8_b_1_1)
    c16_2_2 <= (~g8_b_2_2)
    c16_3_3 <= (~g8_b_3_3)
    c16_4_4 <= (~g8_b_4_4)
    c16_5_5 <= (~g8_b_5_5)
    c16_6_6 <= (~g8_b_6_6)
    c16_7_7 <= (~g8_b_7_7)
    c16_8_8 <= (~(g8_b_8_8 & (t8_b_0_0 | g8_b_0_0)))
    c16_9_9 <= (~(g8_b_9_9 & (t8_b_1_1 | g8_b_1_1)))
    c16 <= cat(c16_9_9, c16_8_8, c16_7_7, c16_6_6, c16_5_5, c16_4_4, c16_3_3, c16_2_2, c16_1_1, c16_0_0)
    s0_0_0 <= p1[0]
    s0_10_1 <= (p1[10..1] ^ c16)
    s0 <= cat(s0_10_1, s0_0_0)
  end
end
