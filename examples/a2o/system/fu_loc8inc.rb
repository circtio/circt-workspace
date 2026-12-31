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

# dev/verilog/work/fu_loc8inc.v:33 (fixed configuration)
class FuLoc8inc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_loc8inc"
  end

  input :x, width: 8
  input :ci
  input :ci_b
  output :co_b
  output :s0, width: 8
  output :s1, width: 8

  wire :x_if_ci, width: 8
  wire :x_b, width: 8
  wire :x_p, width: 8
  wire :g2_6t7_b
  wire :g2_4t5_b
  wire :g2_2t3_b
  wire :g2_0t1_b
  wire :g4_4t7
  wire :g4_0t3
  wire :t2_6t7
  wire :t2_4t5
  wire :t2_2t3
  wire :t4_6t7_b
  wire :t4_4t7_b
  wire :t4_2t5_b
  wire :t8_6t7
  wire :t8_4t7
  wire :t8_2t7
  wire :t8_7t7_b
  wire :t8_6t7_b
  wire :t8_5t7_b
  wire :t8_4t7_b
  wire :t8_3t7_b
  wire :t8_2t7_b
  wire :t8_1t7_b
  wire :s1x_b, width: 8
  wire :s1y_b, width: 8
  wire :s0_b, width: 8
  wire :x_b_0_0
  wire :x_b_1_1
  wire :x_b_2_2
  wire :x_b_3_3
  wire :x_b_4_4
  wire :x_b_5_5
  wire :x_b_6_6
  wire :x_b_7_7
  wire :x_p_0_0
  wire :x_p_1_1
  wire :x_p_2_2
  wire :x_p_3_3
  wire :x_p_4_4
  wire :x_p_5_5
  wire :x_p_6_6
  wire :x_p_7_7
  wire :x_if_ci_0_0
  wire :x_if_ci_1_1
  wire :x_if_ci_2_2
  wire :x_if_ci_3_3
  wire :x_if_ci_4_4
  wire :x_if_ci_5_5
  wire :x_if_ci_6_6
  wire :x_if_ci_7_7
  wire :s1x_b_0_0
  wire :s1x_b_1_1
  wire :s1x_b_2_2
  wire :s1x_b_3_3
  wire :s1x_b_4_4
  wire :s1x_b_5_5
  wire :s1x_b_6_6
  wire :s1x_b_7_7
  wire :s1y_b_0_0
  wire :s1y_b_1_1
  wire :s1y_b_2_2
  wire :s1y_b_3_3
  wire :s1y_b_4_4
  wire :s1y_b_5_5
  wire :s1y_b_6_6
  wire :s1y_b_7_7
  wire :s1_0_0
  wire :s1_1_1
  wire :s1_2_2
  wire :s1_3_3
  wire :s1_4_4
  wire :s1_5_5
  wire :s1_6_6
  wire :s1_7_7
  wire :s0_b_0_0
  wire :s0_b_1_1
  wire :s0_b_2_2
  wire :s0_b_3_3
  wire :s0_b_4_4
  wire :s0_b_5_5
  wire :s0_b_6_6
  wire :s0_b_7_7
  wire :s0_0_0
  wire :s0_1_1
  wire :s0_2_2
  wire :s0_3_3
  wire :s0_4_4
  wire :s0_5_5
  wire :s0_6_6
  wire :s0_7_7

  behavior do
    g2_0t1_b <= (~(x[7] & x[6]))
    g2_2t3_b <= (~(x[5] & x[4]))
    g2_4t5_b <= (~(x[3] & x[2]))
    g2_6t7_b <= (~(x[1] & x[0]))
    g4_0t3 <= (~(g2_0t1_b | g2_2t3_b))
    g4_4t7 <= (~(g2_4t5_b | g2_6t7_b))
    co_b <= (~(g4_0t3 & g4_4t7))
    t2_2t3 <= (~(x_b_5_5 | x_b_4_4))
    t2_4t5 <= (~(x_b_3_3 | x_b_2_2))
    t2_6t7 <= (~(x_b_1_1 | x_b_0_0))
    t4_2t5_b <= (~(t2_2t3 & t2_4t5))
    t4_4t7_b <= (~(t2_4t5 & t2_6t7))
    t4_6t7_b <= (~t2_6t7)
    t8_2t7 <= (~(t4_2t5_b | t4_6t7_b))
    t8_4t7 <= (~t4_4t7_b)
    t8_6t7 <= (~t4_6t7_b)
    t8_1t7_b <= (~(t8_2t7 & x_p_6_6))
    t8_2t7_b <= (~t8_2t7)
    t8_3t7_b <= (~(t8_4t7 & x_p_4_4))
    t8_4t7_b <= (~t8_4t7)
    t8_5t7_b <= (~(t8_6t7 & x_p_2_2))
    t8_6t7_b <= (~t8_6t7)
    t8_7t7_b <= (~x_p_0_0)
    x_b_0_0 <= (~x[0])
    x_b_1_1 <= (~x[1])
    x_b_2_2 <= (~x[2])
    x_b_3_3 <= (~x[3])
    x_b_4_4 <= (~x[4])
    x_b_5_5 <= (~x[5])
    x_b_6_6 <= (~x[6])
    x_b_7_7 <= (~x[7])
    x_b <= cat(x_b_7_7, x_b_6_6, x_b_5_5, x_b_4_4, x_b_3_3, x_b_2_2, x_b_1_1, x_b_0_0)
    x_p_0_0 <= (~x_b_0_0)
    x_p_1_1 <= (~x_b_1_1)
    x_p_2_2 <= (~x_b_2_2)
    x_p_3_3 <= (~x_b_3_3)
    x_p_4_4 <= (~x_b_4_4)
    x_p_5_5 <= (~x_b_5_5)
    x_p_6_6 <= (~x_b_6_6)
    x_p_7_7 <= (~x_b_7_7)
    x_p <= cat(x_p_7_7, x_p_6_6, x_p_5_5, x_p_4_4, x_p_3_3, x_p_2_2, x_p_1_1, x_p_0_0)
    x_if_ci_0_0 <= (~x_p_0_0)
    x_if_ci_1_1 <= (~(x_p_1_1 ^ t8_7t7_b))
    x_if_ci_2_2 <= (~(x_p_2_2 ^ t8_6t7_b))
    x_if_ci_3_3 <= (~(x_p_3_3 ^ t8_5t7_b))
    x_if_ci_4_4 <= (~(x_p_4_4 ^ t8_4t7_b))
    x_if_ci_5_5 <= (~(x_p_5_5 ^ t8_3t7_b))
    x_if_ci_6_6 <= (~(x_p_6_6 ^ t8_2t7_b))
    x_if_ci_7_7 <= (~(x_p_7_7 ^ t8_1t7_b))
    x_if_ci <= cat(
      x_if_ci_7_7, x_if_ci_6_6, x_if_ci_5_5, x_if_ci_4_4, x_if_ci_3_3, x_if_ci_2_2, x_if_ci_1_1,
      x_if_ci_0_0
    )
    s1x_b_0_0 <= (~(x_p_0_0 & ci_b))
    s1x_b_1_1 <= (~(x_p_1_1 & ci_b))
    s1x_b_2_2 <= (~(x_p_2_2 & ci_b))
    s1x_b_3_3 <= (~(x_p_3_3 & ci_b))
    s1x_b_4_4 <= (~(x_p_4_4 & ci_b))
    s1x_b_5_5 <= (~(x_p_5_5 & ci_b))
    s1x_b_6_6 <= (~(x_p_6_6 & ci_b))
    s1x_b_7_7 <= (~(x_p_7_7 & ci_b))
    s1x_b <= cat(s1x_b_7_7, s1x_b_6_6, s1x_b_5_5, s1x_b_4_4, s1x_b_3_3, s1x_b_2_2, s1x_b_1_1, s1x_b_0_0)
    s1y_b_0_0 <= (~(x_if_ci_0_0 & ci))
    s1y_b_1_1 <= (~(x_if_ci_1_1 & ci))
    s1y_b_2_2 <= (~(x_if_ci_2_2 & ci))
    s1y_b_3_3 <= (~(x_if_ci_3_3 & ci))
    s1y_b_4_4 <= (~(x_if_ci_4_4 & ci))
    s1y_b_5_5 <= (~(x_if_ci_5_5 & ci))
    s1y_b_6_6 <= (~(x_if_ci_6_6 & ci))
    s1y_b_7_7 <= (~(x_if_ci_7_7 & ci))
    s1y_b <= cat(s1y_b_7_7, s1y_b_6_6, s1y_b_5_5, s1y_b_4_4, s1y_b_3_3, s1y_b_2_2, s1y_b_1_1, s1y_b_0_0)
    s1_0_0 <= (~(s1x_b_0_0 & s1y_b_0_0))
    s1_1_1 <= (~(s1x_b_1_1 & s1y_b_1_1))
    s1_2_2 <= (~(s1x_b_2_2 & s1y_b_2_2))
    s1_3_3 <= (~(s1x_b_3_3 & s1y_b_3_3))
    s1_4_4 <= (~(s1x_b_4_4 & s1y_b_4_4))
    s1_5_5 <= (~(s1x_b_5_5 & s1y_b_5_5))
    s1_6_6 <= (~(s1x_b_6_6 & s1y_b_6_6))
    s1_7_7 <= (~(s1x_b_7_7 & s1y_b_7_7))
    s1 <= cat(s1_7_7, s1_6_6, s1_5_5, s1_4_4, s1_3_3, s1_2_2, s1_1_1, s1_0_0)
    s0_b_0_0 <= (~x_p_0_0)
    s0_b_1_1 <= (~x_p_1_1)
    s0_b_2_2 <= (~x_p_2_2)
    s0_b_3_3 <= (~x_p_3_3)
    s0_b_4_4 <= (~x_p_4_4)
    s0_b_5_5 <= (~x_p_5_5)
    s0_b_6_6 <= (~x_p_6_6)
    s0_b_7_7 <= (~x_p_7_7)
    s0_b <= cat(s0_b_7_7, s0_b_6_6, s0_b_5_5, s0_b_4_4, s0_b_3_3, s0_b_2_2, s0_b_1_1, s0_b_0_0)
    s0_0_0 <= (~s0_b_0_0)
    s0_1_1 <= (~s0_b_1_1)
    s0_2_2 <= (~s0_b_2_2)
    s0_3_3 <= (~s0_b_3_3)
    s0_4_4 <= (~s0_b_4_4)
    s0_5_5 <= (~s0_b_5_5)
    s0_6_6 <= (~s0_b_6_6)
    s0_7_7 <= (~s0_b_7_7)
    s0 <= cat(s0_7_7, s0_6_6, s0_5_5, s0_4_4, s0_3_3, s0_2_2, s0_1_1, s0_0_0)
  end
end
