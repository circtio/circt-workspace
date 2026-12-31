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

# dev/verilog/work/fu_loc8inc_lsb.v:34 (fixed configuration)
class FuLoc8incLsb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_loc8inc_lsb"
  end

  input :x, width: 5
  output :co_b
  output :s0, width: 5
  output :s1, width: 5

  wire :x_b, width: 5
  wire :t2_b, width: 5
  wire :t4, width: 5
  wire :x_b_0_0
  wire :x_b_1_1
  wire :x_b_2_2
  wire :x_b_3_3
  wire :x_b_4_4
  wire :t2_b_0_0
  wire :t2_b_1_1
  wire :t2_b_2_2
  wire :t2_b_3_3
  wire :t2_b_4_4
  wire :t4_0_0
  wire :t4_1_1
  wire :t4_2_2
  wire :t4_3_3
  wire :t4_4_4
  wire :s0_0_0
  wire :s0_1_1
  wire :s0_2_2
  wire :s0_3_3
  wire :s0_4_4
  wire :s1_0_0
  wire :s1_1_1
  wire :s1_2_2
  wire :s1_3_3
  wire :s1_4_4

  behavior do
    co_b <= (~(t4_4_4 & t4_3_3))
    x_b_0_0 <= (~x[0])
    x_b_1_1 <= (~x[1])
    x_b_2_2 <= (~x[2])
    x_b_3_3 <= (~x[3])
    x_b_4_4 <= (~x[4])
    x_b <= cat(x_b_4_4, x_b_3_3, x_b_2_2, x_b_1_1, x_b_0_0)
    t2_b_0_0 <= (~x[0])
    t2_b_1_1 <= (~(x[1] & x[0]))
    t2_b_2_2 <= (~(x[2] & x[1]))
    t2_b_3_3 <= (~(x[3] & x[2]))
    t2_b_4_4 <= (~x[4])
    t2_b <= cat(t2_b_4_4, t2_b_3_3, t2_b_2_2, t2_b_1_1, t2_b_0_0)
    t4_0_0 <= (~t2_b_0_0)
    t4_1_1 <= (~t2_b_1_1)
    t4_2_2 <= (~(t2_b_2_2 | t2_b_0_0))
    t4_3_3 <= (~(t2_b_3_3 | t2_b_1_1))
    t4_4_4 <= (~t2_b_4_4)
    t4 <= cat(t4_4_4, t4_3_3, t4_2_2, t4_1_1, t4_0_0)
    s0_0_0 <= (~x_b_0_0)
    s0_1_1 <= (~x_b_1_1)
    s0_2_2 <= (~x_b_2_2)
    s0_3_3 <= (~x_b_3_3)
    s0_4_4 <= (~x_b_4_4)
    s0 <= cat(s0_4_4, s0_3_3, s0_2_2, s0_1_1, s0_0_0)
    s1_0_0 <= (~t4_0_0)
    s1_1_1 <= (~(x_b_1_1 ^ t4_0_0))
    s1_2_2 <= (~(x_b_2_2 ^ t4_1_1))
    s1_3_3 <= (~(x_b_3_3 ^ t4_2_2))
    s1_4_4 <= (~(x_b_4_4 ^ t4_3_3))
    s1 <= cat(s1_4_4, s1_3_3, s1_2_2, s1_1_1, s1_0_0)
  end
end
