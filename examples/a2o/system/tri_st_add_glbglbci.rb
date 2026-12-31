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
# // input phase is important
# // (change X (B) by switching xor/xnor )

# dev/verilog/trilib/tri_st_add_glbglbci.v:38 (fixed configuration)
class TriStAddGlbglbci < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_add_glbglbci"
  end

  input :g08, width: 8
  input :t08, width: 8
  input :ci
  output :c64_b, width: 8

  wire :b0_g16_b, width: 4
  wire :b0_t16_b, width: 3
  wire :b0_g32, width: 2
  wire :b0_t32
  wire :b1_g16_b, width: 4
  wire :b1_t16_b, width: 3
  wire :b1_g32, width: 2
  wire :b1_t32
  wire :b2_g16_b, width: 4
  wire :b2_t16_b, width: 3
  wire :b2_g32, width: 2
  wire :b2_t32
  wire :b3_g16_b, width: 4
  wire :b3_t16_b, width: 3
  wire :b3_g32, width: 2
  wire :b3_t32
  wire :b4_g16_b, width: 4
  wire :b4_t16_b, width: 3
  wire :b4_g32, width: 2
  wire :b4_t32
  wire :b5_g16_b, width: 3
  wire :b5_t16_b, width: 2
  wire :b5_g32, width: 2
  wire :b5_t32
  wire :b6_g16_b, width: 2
  wire :b6_t16_b
  wire :b6_g32
  wire :b7_g16_b
  wire :b7_g32
  wire :b0_g56_b
  wire :b0_c64
  wire :g08_b
  wire :t08_b
  wire :b0_g16_b_0_0
  wire :b0_g16_b_1_1
  wire :b0_g16_b_2_2
  wire :b0_g16_b_3_3
  wire :b0_t16_b_0_0
  wire :b0_t16_b_1_1
  wire :b0_t16_b_2_2
  wire :b0_g32_0_0
  wire :b0_g32_1_1
  wire :c64_b_0_0
  wire :c64_b_1_1
  wire :c64_b_2_2
  wire :c64_b_3_3
  wire :c64_b_4_4
  wire :c64_b_5_5
  wire :c64_b_6_6
  wire :c64_b_7_7
  wire :b1_g16_b_0_0
  wire :b1_g16_b_1_1
  wire :b1_g16_b_2_2
  wire :b1_g16_b_3_3
  wire :b1_t16_b_0_0
  wire :b1_t16_b_1_1
  wire :b1_t16_b_2_2
  wire :b1_g32_0_0
  wire :b1_g32_1_1
  wire :b2_g16_b_0_0
  wire :b2_g16_b_1_1
  wire :b2_g16_b_2_2
  wire :b2_g16_b_3_3
  wire :b2_t16_b_0_0
  wire :b2_t16_b_1_1
  wire :b2_t16_b_2_2
  wire :b2_g32_0_0
  wire :b2_g32_1_1
  wire :b3_g16_b_0_0
  wire :b3_g16_b_1_1
  wire :b3_g16_b_2_2
  wire :b3_g16_b_3_3
  wire :b3_t16_b_0_0
  wire :b3_t16_b_1_1
  wire :b3_t16_b_2_2
  wire :b3_g32_0_0
  wire :b3_g32_1_1
  wire :b4_g16_b_0_0
  wire :b4_g16_b_1_1
  wire :b4_g16_b_2_2
  wire :b4_g16_b_3_3
  wire :b4_t16_b_0_0
  wire :b4_t16_b_1_1
  wire :b4_t16_b_2_2
  wire :b4_g32_0_0
  wire :b4_g32_1_1
  wire :b5_g16_b_0_0
  wire :b5_g16_b_1_1
  wire :b5_g16_b_2_2
  wire :b5_t16_b_0_0
  wire :b5_t16_b_1_1
  wire :b5_g32_0_0
  wire :b5_g32_1_1
  wire :b6_g16_b_0_0
  wire :b6_g16_b_1_1

  behavior do
    b0_t32 <= (~(b0_t16_b_2_2 | b0_t16_b_1_1))
    g08_b <= (~g08[7])
    t08_b <= (~t08[7])
    b0_g56_b <= (~(b0_g32_1_1 | (b0_t32 & b0_g32_0_0)))
    b0_c64 <= (~(g08_b & (t08_b | b0_g56_b)))
    b1_t32 <= (~(b1_t16_b_2_2 | b1_t16_b_1_1))
    b2_t32 <= (~(b2_t16_b_2_2 | b2_t16_b_1_1))
    b3_t32 <= (~(b3_t16_b_2_2 | b3_t16_b_1_1))
    b4_t32 <= (~(b4_t16_b_2_2 | b4_t16_b_1_1))
    b5_t32 <= (~(b5_t16_b_1_1 | b5_t16_b_0_0))
    b6_t16_b <= (~t08[1])
    b6_g32 <= (~(b6_g16_b_1_1 & (b6_t16_b | b6_g16_b_0_0)))
    b7_g16_b <= (~(g08[0] | (t08[0] & ci)))
    b7_g32 <= (~b7_g16_b)
    b0_g16_b_0_0 <= (~(g08[0] | (t08[0] & ci)))
    b0_g16_b_1_1 <= (~(g08[2] | (t08[2] & g08[1])))
    b0_g16_b_2_2 <= (~(g08[4] | (t08[4] & g08[3])))
    b0_g16_b_3_3 <= (~(g08[6] | (t08[6] & g08[5])))
    b0_g16_b <= cat(b0_g16_b_3_3, b0_g16_b_2_2, b0_g16_b_1_1, b0_g16_b_0_0)
    b0_t16_b_0_0 <= (~(t08[2] & t08[1]))
    b0_t16_b_1_1 <= (~(t08[4] & t08[3]))
    b0_t16_b_2_2 <= (~(t08[6] & t08[5]))
    b0_t16_b <= cat(b0_t16_b_2_2, b0_t16_b_1_1, b0_t16_b_0_0)
    b0_g32_0_0 <= (~(b0_g16_b_1_1 & (b0_t16_b_0_0 | b0_g16_b_0_0)))
    b0_g32_1_1 <= (~(b0_g16_b_3_3 & (b0_t16_b_2_2 | b0_g16_b_2_2)))
    b0_g32 <= cat(b0_g32_1_1, b0_g32_0_0)
    c64_b_0_0 <= (~b7_g32)
    c64_b_1_1 <= (~b6_g32)
    c64_b_2_2 <= (~(b5_g32_1_1 | (b5_t32 & b5_g32_0_0)))
    c64_b_3_3 <= (~(b4_g32_1_1 | (b4_t32 & b4_g32_0_0)))
    c64_b_4_4 <= (~(b3_g32_1_1 | (b3_t32 & b3_g32_0_0)))
    c64_b_5_5 <= (~(b2_g32_1_1 | (b2_t32 & b2_g32_0_0)))
    c64_b_6_6 <= (~(b1_g32_1_1 | (b1_t32 & b1_g32_0_0)))
    c64_b_7_7 <= (~b0_c64)
    c64_b <= cat(c64_b_7_7, c64_b_6_6, c64_b_5_5, c64_b_4_4, c64_b_3_3, c64_b_2_2, c64_b_1_1, c64_b_0_0)
    b1_g16_b_0_0 <= (~(g08[0] | (t08[0] & ci)))
    b1_g16_b_1_1 <= (~(g08[2] | (t08[2] & g08[1])))
    b1_g16_b_2_2 <= (~(g08[4] | (t08[4] & g08[3])))
    b1_g16_b_3_3 <= (~(g08[6] | (t08[6] & g08[5])))
    b1_g16_b <= cat(b1_g16_b_3_3, b1_g16_b_2_2, b1_g16_b_1_1, b1_g16_b_0_0)
    b1_t16_b_0_0 <= (~(t08[2] & t08[1]))
    b1_t16_b_1_1 <= (~(t08[4] & t08[3]))
    b1_t16_b_2_2 <= (~(t08[6] & t08[5]))
    b1_t16_b <= cat(b1_t16_b_2_2, b1_t16_b_1_1, b1_t16_b_0_0)
    b1_g32_0_0 <= (~(b1_g16_b_1_1 & (b1_t16_b_0_0 | b1_g16_b_0_0)))
    b1_g32_1_1 <= (~(b1_g16_b_3_3 & (b1_t16_b_2_2 | b1_g16_b_2_2)))
    b1_g32 <= cat(b1_g32_1_1, b1_g32_0_0)
    b2_g16_b_0_0 <= (~(g08[0] | (t08[0] & ci)))
    b2_g16_b_1_1 <= (~g08[1])
    b2_g16_b_2_2 <= (~(g08[3] | (t08[3] & g08[2])))
    b2_g16_b_3_3 <= (~(g08[5] | (t08[5] & g08[4])))
    b2_g16_b <= cat(b2_g16_b_3_3, b2_g16_b_2_2, b2_g16_b_1_1, b2_g16_b_0_0)
    b2_t16_b_0_0 <= (~t08[1])
    b2_t16_b_1_1 <= (~(t08[3] & t08[2]))
    b2_t16_b_2_2 <= (~(t08[5] & t08[4]))
    b2_t16_b <= cat(b2_t16_b_2_2, b2_t16_b_1_1, b2_t16_b_0_0)
    b2_g32_0_0 <= (~(b2_g16_b_1_1 & (b2_t16_b_0_0 | b2_g16_b_0_0)))
    b2_g32_1_1 <= (~(b2_g16_b_3_3 & (b2_t16_b_2_2 | b2_g16_b_2_2)))
    b2_g32 <= cat(b2_g32_1_1, b2_g32_0_0)
    b3_g16_b_0_0 <= (~(g08[0] | (t08[0] & ci)))
    b3_g16_b_1_1 <= (~g08[1])
    b3_g16_b_2_2 <= (~g08[2])
    b3_g16_b_3_3 <= (~(g08[4] | (t08[4] & g08[3])))
    b3_g16_b <= cat(b3_g16_b_3_3, b3_g16_b_2_2, b3_g16_b_1_1, b3_g16_b_0_0)
    b3_t16_b_0_0 <= (~t08[1])
    b3_t16_b_1_1 <= (~t08[2])
    b3_t16_b_2_2 <= (~(t08[4] & t08[3]))
    b3_t16_b <= cat(b3_t16_b_2_2, b3_t16_b_1_1, b3_t16_b_0_0)
    b3_g32_0_0 <= (~(b3_g16_b_1_1 & (b3_t16_b_0_0 | b3_g16_b_0_0)))
    b3_g32_1_1 <= (~(b3_g16_b_3_3 & (b3_t16_b_2_2 | b3_g16_b_2_2)))
    b3_g32 <= cat(b3_g32_1_1, b3_g32_0_0)
    b4_g16_b_0_0 <= (~(g08[0] | (t08[0] & ci)))
    b4_g16_b_1_1 <= (~g08[1])
    b4_g16_b_2_2 <= (~g08[2])
    b4_g16_b_3_3 <= (~g08[3])
    b4_g16_b <= cat(b4_g16_b_3_3, b4_g16_b_2_2, b4_g16_b_1_1, b4_g16_b_0_0)
    b4_t16_b_0_0 <= (~t08[1])
    b4_t16_b_1_1 <= (~t08[2])
    b4_t16_b_2_2 <= (~t08[3])
    b4_t16_b <= cat(b4_t16_b_2_2, b4_t16_b_1_1, b4_t16_b_0_0)
    b4_g32_0_0 <= (~(b4_g16_b_1_1 & (b4_t16_b_0_0 | b4_g16_b_0_0)))
    b4_g32_1_1 <= (~(b4_g16_b_3_3 & (b4_t16_b_2_2 | b4_g16_b_2_2)))
    b4_g32 <= cat(b4_g32_1_1, b4_g32_0_0)
    b5_g16_b_0_0 <= (~(g08[0] | (t08[0] & ci)))
    b5_g16_b_1_1 <= (~g08[1])
    b5_g16_b_2_2 <= (~g08[2])
    b5_g16_b <= cat(b5_g16_b_2_2, b5_g16_b_1_1, b5_g16_b_0_0)
    b5_t16_b_0_0 <= (~t08[1])
    b5_t16_b_1_1 <= (~t08[2])
    b5_t16_b <= cat(b5_t16_b_1_1, b5_t16_b_0_0)
    b5_g32_0_0 <= (~b5_g16_b_0_0)
    b5_g32_1_1 <= (~(b5_g16_b_2_2 & (b5_t16_b_1_1 | b5_g16_b_1_1)))
    b5_g32 <= cat(b5_g32_1_1, b5_g32_0_0)
    b6_g16_b_0_0 <= (~(g08[0] | (t08[0] & ci)))
    b6_g16_b_1_1 <= (~g08[1])
    b6_g16_b <= cat(b6_g16_b_1_1, b6_g16_b_0_0)
  end
end
