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
# //  Description:  Adder Component
# //
# //*****************************************************************************
#
#
# // input phase is importent
# // (change X (B) by switching xor/xnor )

# dev/verilog/trilib/tri_st_add_loc.v:38 (fixed configuration)
class TriStAddLoc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_add_loc"
  end

  input :g01_b, width: 8
  input :t01_b, width: 8
  output :sum_0, width: 8
  output :sum_1, width: 8

  wire :g01_t, width: 8
  wire :g01_not, width: 8
  wire :z01_b, width: 8
  wire :p01, width: 8
  wire :p01_b, width: 8
  wire :g02, width: 8
  wire :t02, width: 8
  wire :g04_b, width: 8
  wire :t04_b, width: 8
  wire :g08, width: 8
  wire :t08, width: 8
  wire :g08_b, width: 8
  wire :t08_b, width: 8
  wire :g08_b_0_0
  wire :g08_b_1_1
  wire :g08_b_2_2
  wire :g08_b_3_3
  wire :g08_b_4_4
  wire :g08_b_5_5
  wire :g08_b_6_6
  wire :g08_b_7_7
  wire :t08_b_0_0
  wire :t08_b_1_1
  wire :t08_b_2_2
  wire :t08_b_3_3
  wire :t08_b_4_4
  wire :t08_b_5_5
  wire :t08_b_6_6
  wire :t08_b_7_7
  wire :sum_0_0_0
  wire :sum_0_1_1
  wire :sum_0_2_2
  wire :sum_0_3_3
  wire :sum_0_4_4
  wire :sum_0_5_5
  wire :sum_0_6_6
  wire :sum_0_7_7
  wire :sum_1_0_0
  wire :sum_1_1_1
  wire :sum_1_2_2
  wire :sum_1_3_3
  wire :sum_1_4_4
  wire :sum_1_5_5
  wire :sum_1_6_6
  wire :sum_1_7_7
  wire :g02_0_0
  wire :g02_1_1
  wire :g02_2_2
  wire :g02_3_3
  wire :g02_4_4
  wire :g02_5_5
  wire :g02_6_6
  wire :g02_7_7
  wire :t02_0_0
  wire :t02_1_1
  wire :t02_2_2
  wire :t02_3_3
  wire :t02_4_4
  wire :t02_5_5
  wire :t02_6_6
  wire :t02_7_7
  wire :g04_b_0_0
  wire :g04_b_1_1
  wire :g04_b_2_2
  wire :g04_b_3_3
  wire :g04_b_4_4
  wire :g04_b_5_5
  wire :g04_b_6_6
  wire :g04_b_7_7
  wire :t04_b_0_0
  wire :t04_b_1_1
  wire :t04_b_2_2
  wire :t04_b_3_3
  wire :t04_b_4_4
  wire :t04_b_5_5
  wire :t04_b_6_6
  wire :t04_b_7_7
  wire :g08_0_0
  wire :g08_1_1
  wire :g08_2_2
  wire :g08_3_3
  wire :g08_4_4
  wire :g08_5_5
  wire :g08_6_6
  wire :g08_7_7
  wire :t08_0_0
  wire :t08_1_1
  wire :t08_2_2
  wire :t08_3_3
  wire :t08_4_4
  wire :t08_5_5
  wire :t08_6_6
  wire :t08_7_7

  behavior do
    g01_t <= (~g01_b)
    g01_not <= (~g01_t)
    z01_b <= (~t01_b)
    p01_b <= (~(g01_not & z01_b))
    p01 <= (~p01_b)
    g08_b_0_0 <= (~g08_0_0)
    g08_b_1_1 <= (~g08_1_1)
    g08_b_2_2 <= (~g08_2_2)
    g08_b_3_3 <= (~g08_3_3)
    g08_b_4_4 <= (~g08_4_4)
    g08_b_5_5 <= (~g08_5_5)
    g08_b_6_6 <= (~g08_6_6)
    g08_b_7_7 <= (~g08_7_7)
    g08_b <= cat(g08_b_7_7, g08_b_6_6, g08_b_5_5, g08_b_4_4, g08_b_3_3, g08_b_2_2, g08_b_1_1, g08_b_0_0)
    t08_b_0_0 <= (~t08_0_0)
    t08_b_1_1 <= (~t08_1_1)
    t08_b_2_2 <= (~t08_2_2)
    t08_b_3_3 <= (~t08_3_3)
    t08_b_4_4 <= (~t08_4_4)
    t08_b_5_5 <= (~t08_5_5)
    t08_b_6_6 <= (~t08_6_6)
    t08_b_7_7 <= (~t08_7_7)
    t08_b <= cat(t08_b_7_7, t08_b_6_6, t08_b_5_5, t08_b_4_4, t08_b_3_3, t08_b_2_2, t08_b_1_1, t08_b_0_0)
    sum_0_0_0 <= (~p01_b[0])
    sum_0_1_1 <= (~((p01[1] & g08_0_0) | (p01_b[1] & g08_b_0_0)))
    sum_0_2_2 <= (~((p01[2] & g08_1_1) | (p01_b[2] & g08_b_1_1)))
    sum_0_3_3 <= (~((p01[3] & g08_2_2) | (p01_b[3] & g08_b_2_2)))
    sum_0_4_4 <= (~((p01[4] & g08_3_3) | (p01_b[4] & g08_b_3_3)))
    sum_0_5_5 <= (~((p01[5] & g08_4_4) | (p01_b[5] & g08_b_4_4)))
    sum_0_6_6 <= (~((p01[6] & g08_5_5) | (p01_b[6] & g08_b_5_5)))
    sum_0_7_7 <= (~((p01[7] & g08_6_6) | (p01_b[7] & g08_b_6_6)))
    sum_0 <= cat(sum_0_7_7, sum_0_6_6, sum_0_5_5, sum_0_4_4, sum_0_3_3, sum_0_2_2, sum_0_1_1, sum_0_0_0)
    sum_1_0_0 <= (~p01[0])
    sum_1_1_1 <= (~((p01[1] & t08_0_0) | (p01_b[1] & t08_b_0_0)))
    sum_1_2_2 <= (~((p01[2] & t08_1_1) | (p01_b[2] & t08_b_1_1)))
    sum_1_3_3 <= (~((p01[3] & t08_2_2) | (p01_b[3] & t08_b_2_2)))
    sum_1_4_4 <= (~((p01[4] & t08_3_3) | (p01_b[4] & t08_b_3_3)))
    sum_1_5_5 <= (~((p01[5] & t08_4_4) | (p01_b[5] & t08_b_4_4)))
    sum_1_6_6 <= (~((p01[6] & t08_5_5) | (p01_b[6] & t08_b_5_5)))
    sum_1_7_7 <= (~((p01[7] & t08_6_6) | (p01_b[7] & t08_b_6_6)))
    sum_1 <= cat(sum_1_7_7, sum_1_6_6, sum_1_5_5, sum_1_4_4, sum_1_3_3, sum_1_2_2, sum_1_1_1, sum_1_0_0)
    g02_0_0 <= (~g01_b[0])
    g02_1_1 <= (~(g01_b[1] & (t01_b[1] | g01_b[0])))
    g02_2_2 <= (~(g01_b[2] & (t01_b[2] | g01_b[1])))
    g02_3_3 <= (~(g01_b[3] & (t01_b[3] | g01_b[2])))
    g02_4_4 <= (~(g01_b[4] & (t01_b[4] | g01_b[3])))
    g02_5_5 <= (~(g01_b[5] & (t01_b[5] | g01_b[4])))
    g02_6_6 <= (~(g01_b[6] & (t01_b[6] | g01_b[5])))
    g02_7_7 <= (~(g01_b[7] & (t01_b[7] | g01_b[6])))
    g02 <= cat(g02_7_7, g02_6_6, g02_5_5, g02_4_4, g02_3_3, g02_2_2, g02_1_1, g02_0_0)
    t02_0_0 <= (~t01_b[0])
    t02_1_1 <= (~(g01_b[1] & (t01_b[1] | t01_b[0])))
    t02_2_2 <= (~(t01_b[2] | t01_b[1]))
    t02_3_3 <= (~(t01_b[3] | t01_b[2]))
    t02_4_4 <= (~(t01_b[4] | t01_b[3]))
    t02_5_5 <= (~(t01_b[5] | t01_b[4]))
    t02_6_6 <= (~(t01_b[6] | t01_b[5]))
    t02_7_7 <= (~(t01_b[7] | t01_b[6]))
    t02 <= cat(t02_7_7, t02_6_6, t02_5_5, t02_4_4, t02_3_3, t02_2_2, t02_1_1, t02_0_0)
    g04_b_0_0 <= (~g02_0_0)
    g04_b_1_1 <= (~g02_1_1)
    g04_b_2_2 <= (~(g02_2_2 | (t02_2_2 & g02_0_0)))
    g04_b_3_3 <= (~(g02_3_3 | (t02_3_3 & g02_1_1)))
    g04_b_4_4 <= (~(g02_4_4 | (t02_4_4 & g02_2_2)))
    g04_b_5_5 <= (~(g02_5_5 | (t02_5_5 & g02_3_3)))
    g04_b_6_6 <= (~(g02_6_6 | (t02_6_6 & g02_4_4)))
    g04_b_7_7 <= (~(g02_7_7 | (t02_7_7 & g02_5_5)))
    g04_b <= cat(g04_b_7_7, g04_b_6_6, g04_b_5_5, g04_b_4_4, g04_b_3_3, g04_b_2_2, g04_b_1_1, g04_b_0_0)
    t04_b_0_0 <= (~t02_0_0)
    t04_b_1_1 <= (~t02_1_1)
    t04_b_2_2 <= (~(g02_2_2 | (t02_2_2 & t02_0_0)))
    t04_b_3_3 <= (~(g02_3_3 | (t02_3_3 & t02_1_1)))
    t04_b_4_4 <= (~(t02_4_4 & t02_2_2))
    t04_b_5_5 <= (~(t02_5_5 & t02_3_3))
    t04_b_6_6 <= (~(t02_6_6 & t02_4_4))
    t04_b_7_7 <= (~(t02_7_7 & t02_5_5))
    t04_b <= cat(t04_b_7_7, t04_b_6_6, t04_b_5_5, t04_b_4_4, t04_b_3_3, t04_b_2_2, t04_b_1_1, t04_b_0_0)
    g08_0_0 <= (~g04_b_0_0)
    g08_1_1 <= (~g04_b_1_1)
    g08_2_2 <= (~g04_b_2_2)
    g08_3_3 <= (~g04_b_3_3)
    g08_4_4 <= (~(g04_b_4_4 & (t04_b_4_4 | g04_b_0_0)))
    g08_5_5 <= (~(g04_b_5_5 & (t04_b_5_5 | g04_b_1_1)))
    g08_6_6 <= (~(g04_b_6_6 & (t04_b_6_6 | g04_b_2_2)))
    g08_7_7 <= (~(g04_b_7_7 & (t04_b_7_7 | g04_b_3_3)))
    g08 <= cat(g08_7_7, g08_6_6, g08_5_5, g08_4_4, g08_3_3, g08_2_2, g08_1_1, g08_0_0)
    t08_0_0 <= (~t04_b_0_0)
    t08_1_1 <= (~t04_b_1_1)
    t08_2_2 <= (~t04_b_2_2)
    t08_3_3 <= (~t04_b_3_3)
    t08_4_4 <= (~(g04_b_4_4 & (t04_b_4_4 | t04_b_0_0)))
    t08_5_5 <= (~(g04_b_5_5 & (t04_b_5_5 | t04_b_1_1)))
    t08_6_6 <= (~(g04_b_6_6 & (t04_b_6_6 | t04_b_2_2)))
    t08_7_7 <= (~(g04_b_7_7 & (t04_b_7_7 | t04_b_3_3)))
    t08 <= cat(t08_7_7, t08_6_6, t08_5_5, t08_4_4, t08_3_3, t08_2_2, t08_1_1, t08_0_0)
  end
end
