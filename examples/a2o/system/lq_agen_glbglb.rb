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
# // input phase is importent
# // (change X (B) by switching xor/xnor )

# dev/verilog/work/lq_agen_glbglb.v:36 (fixed configuration)
class LqAgenGlbglb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_agen_glbglb"
  end

  input :g08, width: 7
  input :t08, width: 6
  output :c64_b, width: 7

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
  wire :b1_g16_b_0_y
  wire :b1_g16_b_0_a0
  wire :b1_g16_b_0_a1
  wire :b1_g16_b_0_b0
  wire :b1_g16_b_1_y
  wire :b1_g16_b_1_a0
  wire :b1_g16_b_1_a1
  wire :b1_g16_b_1_b0
  wire :b1_g16_b_2_y
  wire :b1_g16_b_2_a0
  wire :b1_g16_b_2_a1
  wire :b1_g16_b_2_b0
  wire :b1_g16_b_3_y
  wire :b1_g16_b_3_a
  wire :b1_t16_b_0_y
  wire :b1_t16_b_0_a
  wire :b1_t16_b_0_b
  wire :b1_t16_b_1_y
  wire :b1_t16_b_1_a
  wire :b1_t16_b_1_b
  wire :b1_t16_b_2_y
  wire :b1_t16_b_2_a
  wire :b1_t16_b_2_b
  wire :b1_g32_0_y
  wire :b1_g32_0_a0
  wire :b1_g32_0_a1
  wire :b1_g32_0_b0
  wire :b1_g32_1_y
  wire :b1_g32_1_a0
  wire :b1_g32_1_a1
  wire :b1_g32_1_b0
  wire :b1_t32_0_y
  wire :b1_t32_0_a
  wire :b1_t32_0_b
  wire :c64_b_1_y
  wire :c64_b_1_a1
  wire :c64_b_1_b0
  wire :b2_g16_b_0_y
  wire :b2_g16_b_0_a0
  wire :b2_g16_b_0_a1
  wire :b2_g16_b_0_b0
  wire :b2_g16_b_1_y
  wire :b2_g16_b_1_a0
  wire :b2_g16_b_1_a1
  wire :b2_g16_b_1_b0
  wire :b2_g16_b_2_y, width: 2
  wire :b2_g16_b_2_a, width: 2
  wire :b2_t16_b_0_y
  wire :b2_t16_b_0_a
  wire :b2_t16_b_0_b
  wire :b2_t16_b_1_y
  wire :b2_t16_b_1_a
  wire :b2_t16_b_1_b
  wire :b2_t16_b_2_y
  wire :b2_t16_b_2_a
  wire :b2_g32_0_y
  wire :b2_g32_0_a0
  wire :b2_g32_0_a1
  wire :b2_g32_0_b0
  wire :b2_g32_1_y
  wire :b2_g32_1_a0
  wire :b2_g32_1_a1
  wire :b2_g32_1_b0
  wire :b2_t32_0_y
  wire :b2_t32_0_a
  wire :b2_t32_0_b
  wire :c64_b_2_y
  wire :c64_b_2_a1
  wire :c64_b_2_b0
  wire :b3_g16_b_0_y
  wire :b3_g16_b_0_a0
  wire :b3_g16_b_0_a1
  wire :b3_g16_b_0_b0
  wire :b3_g16_b_3_y, width: 3
  wire :b3_g16_b_3_a, width: 3
  wire :b3_t16_b_0_y
  wire :b3_t16_b_0_a
  wire :b3_t16_b_0_b
  wire :b3_t16_b_1_y, width: 2
  wire :b3_t16_b_1_a, width: 2
  wire :b3_g32_0_y
  wire :b3_g32_0_a0
  wire :b3_g32_0_a1
  wire :b3_g32_0_b0
  wire :b3_g32_1_y
  wire :b3_g32_1_a0
  wire :b3_g32_1_a1
  wire :b3_g32_1_b0
  wire :b3_t32_0_y
  wire :b3_t32_0_a
  wire :b3_t32_0_b
  wire :c64_b_3_y
  wire :c64_b_3_a1
  wire :c64_b_3_b0
  wire :b4_g16_b_0_y, width: 4
  wire :b4_g16_b_0_a, width: 4
  wire :b4_t16_b_0_y, width: 3
  wire :b4_t16_b_0_a, width: 3
  wire :b4_g32_0_y
  wire :b4_g32_0_a0
  wire :b4_g32_0_a1
  wire :b4_g32_0_b0
  wire :b4_g32_1_y
  wire :b4_g32_1_a0
  wire :b4_g32_1_a1
  wire :b4_g32_1_b0
  wire :b4_t32_0_y
  wire :b4_t32_0_a
  wire :b4_t32_0_b
  wire :c64_b_4_y
  wire :c64_b_4_a1
  wire :c64_b_4_b0
  wire :b5_g16_b_0_y, width: 3
  wire :b5_g16_b_0_a, width: 3
  wire :b5_t16_b_0_y, width: 2
  wire :b5_t16_b_0_a, width: 2
  wire :b5_g32_0_y
  wire :b5_g32_0_a0
  wire :b5_g32_0_a1
  wire :b5_g32_0_b0
  wire :b5_g32_1_y
  wire :b5_g32_1_a
  wire :b5_t32_0_y
  wire :b5_t32_0_a
  wire :b5_t32_0_b
  wire :c64_b_5_y
  wire :c64_b_5_a1
  wire :c64_b_5_b0
  wire :b6_g16_b_0_y, width: 2
  wire :b6_g16_b_0_a, width: 2
  wire :b6_t16_b_0_y
  wire :b6_t16_b_0_a
  wire :b6_g32_0_y
  wire :b6_g32_0_a1
  wire :b6_g32_0_b0
  wire :c64_b_6_y
  wire :b7_g16_b_0_y
  wire :b7_g16_b_0_a
  wire :b7_g32_0_y
  wire :c64_b_7_y

  instance :b1_g16_b_0, TriAoi21464
  port [:b1_g16_b_0, :y] => :b1_g16_b_0_y
  port :b1_g16_b_0_a0 => [:b1_g16_b_0, :a0]
  port :b1_g16_b_0_a1 => [:b1_g16_b_0, :a1]
  port :b1_g16_b_0_b0 => [:b1_g16_b_0, :b0]

  instance :b1_g16_b_1, TriAoi21464
  port [:b1_g16_b_1, :y] => :b1_g16_b_1_y
  port :b1_g16_b_1_a0 => [:b1_g16_b_1, :a0]
  port :b1_g16_b_1_a1 => [:b1_g16_b_1, :a1]
  port :b1_g16_b_1_b0 => [:b1_g16_b_1, :b0]

  instance :b1_g16_b_2, TriAoi21464
  port [:b1_g16_b_2, :y] => :b1_g16_b_2_y
  port :b1_g16_b_2_a0 => [:b1_g16_b_2, :a0]
  port :b1_g16_b_2_a1 => [:b1_g16_b_2, :a1]
  port :b1_g16_b_2_b0 => [:b1_g16_b_2, :b0]

  instance :b1_g16_b_3, TriInv
  port [:b1_g16_b_3, :y] => :b1_g16_b_3_y
  port :b1_g16_b_3_a => [:b1_g16_b_3, :a]

  instance :b1_t16_b_0, TriNand2
  port [:b1_t16_b_0, :y] => :b1_t16_b_0_y
  port :b1_t16_b_0_a => [:b1_t16_b_0, :a]
  port :b1_t16_b_0_b => [:b1_t16_b_0, :b]

  instance :b1_t16_b_1, TriNand2
  port [:b1_t16_b_1, :y] => :b1_t16_b_1_y
  port :b1_t16_b_1_a => [:b1_t16_b_1, :a]
  port :b1_t16_b_1_b => [:b1_t16_b_1, :b]

  instance :b1_t16_b_2, TriNand2
  port [:b1_t16_b_2, :y] => :b1_t16_b_2_y
  port :b1_t16_b_2_a => [:b1_t16_b_2, :a]
  port :b1_t16_b_2_b => [:b1_t16_b_2, :b]

  instance :b1_g32_0, TriOai21456
  port [:b1_g32_0, :y] => :b1_g32_0_y
  port :b1_g32_0_a0 => [:b1_g32_0, :a0]
  port :b1_g32_0_a1 => [:b1_g32_0, :a1]
  port :b1_g32_0_b0 => [:b1_g32_0, :b0]

  instance :b1_g32_1, TriOai21456
  port [:b1_g32_1, :y] => :b1_g32_1_y
  port :b1_g32_1_a0 => [:b1_g32_1, :a0]
  port :b1_g32_1_a1 => [:b1_g32_1, :a1]
  port :b1_g32_1_b0 => [:b1_g32_1, :b0]

  instance :b1_t32_0, TriNor2
  port [:b1_t32_0, :y] => :b1_t32_0_y
  port :b1_t32_0_a => [:b1_t32_0, :a]
  port :b1_t32_0_b => [:b1_t32_0, :b]

  instance :c64_b_1, TriAoi21464
  port [:c64_b_1, :y] => :c64_b_1_y
  port :b1_t32 => [:c64_b_1, :a0]
  port :c64_b_1_a1 => [:c64_b_1, :a1]
  port :c64_b_1_b0 => [:c64_b_1, :b0]

  instance :b2_g16_b_0, TriAoi21464
  port [:b2_g16_b_0, :y] => :b2_g16_b_0_y
  port :b2_g16_b_0_a0 => [:b2_g16_b_0, :a0]
  port :b2_g16_b_0_a1 => [:b2_g16_b_0, :a1]
  port :b2_g16_b_0_b0 => [:b2_g16_b_0, :b0]

  instance :b2_g16_b_1, TriAoi21464
  port [:b2_g16_b_1, :y] => :b2_g16_b_1_y
  port :b2_g16_b_1_a0 => [:b2_g16_b_1, :a0]
  port :b2_g16_b_1_a1 => [:b2_g16_b_1, :a1]
  port :b2_g16_b_1_b0 => [:b2_g16_b_1, :b0]

  instance :b2_g16_b_2, TriInv457
  port [:b2_g16_b_2, :y] => :b2_g16_b_2_y
  port :b2_g16_b_2_a => [:b2_g16_b_2, :a]

  instance :b2_t16_b_0, TriNand2
  port [:b2_t16_b_0, :y] => :b2_t16_b_0_y
  port :b2_t16_b_0_a => [:b2_t16_b_0, :a]
  port :b2_t16_b_0_b => [:b2_t16_b_0, :b]

  instance :b2_t16_b_1, TriNand2
  port [:b2_t16_b_1, :y] => :b2_t16_b_1_y
  port :b2_t16_b_1_a => [:b2_t16_b_1, :a]
  port :b2_t16_b_1_b => [:b2_t16_b_1, :b]

  instance :b2_t16_b_2, TriInv
  port [:b2_t16_b_2, :y] => :b2_t16_b_2_y
  port :b2_t16_b_2_a => [:b2_t16_b_2, :a]

  instance :b2_g32_0, TriOai21456
  port [:b2_g32_0, :y] => :b2_g32_0_y
  port :b2_g32_0_a0 => [:b2_g32_0, :a0]
  port :b2_g32_0_a1 => [:b2_g32_0, :a1]
  port :b2_g32_0_b0 => [:b2_g32_0, :b0]

  instance :b2_g32_1, TriOai21456
  port [:b2_g32_1, :y] => :b2_g32_1_y
  port :b2_g32_1_a0 => [:b2_g32_1, :a0]
  port :b2_g32_1_a1 => [:b2_g32_1, :a1]
  port :b2_g32_1_b0 => [:b2_g32_1, :b0]

  instance :b2_t32_0, TriNor2
  port [:b2_t32_0, :y] => :b2_t32_0_y
  port :b2_t32_0_a => [:b2_t32_0, :a]
  port :b2_t32_0_b => [:b2_t32_0, :b]

  instance :c64_b_2, TriAoi21464
  port [:c64_b_2, :y] => :c64_b_2_y
  port :b2_t32 => [:c64_b_2, :a0]
  port :c64_b_2_a1 => [:c64_b_2, :a1]
  port :c64_b_2_b0 => [:c64_b_2, :b0]

  instance :b3_g16_b_0, TriAoi21464
  port [:b3_g16_b_0, :y] => :b3_g16_b_0_y
  port :b3_g16_b_0_a0 => [:b3_g16_b_0, :a0]
  port :b3_g16_b_0_a1 => [:b3_g16_b_0, :a1]
  port :b3_g16_b_0_b0 => [:b3_g16_b_0, :b0]

  instance :b3_g16_b_3, TriInv465
  port [:b3_g16_b_3, :y] => :b3_g16_b_3_y
  port :b3_g16_b_3_a => [:b3_g16_b_3, :a]

  instance :b3_t16_b_0, TriNand2
  port [:b3_t16_b_0, :y] => :b3_t16_b_0_y
  port :b3_t16_b_0_a => [:b3_t16_b_0, :a]
  port :b3_t16_b_0_b => [:b3_t16_b_0, :b]

  instance :b3_t16_b_1, TriInv457
  port [:b3_t16_b_1, :y] => :b3_t16_b_1_y
  port :b3_t16_b_1_a => [:b3_t16_b_1, :a]

  instance :b3_g32_0, TriOai21456
  port [:b3_g32_0, :y] => :b3_g32_0_y
  port :b3_g32_0_a0 => [:b3_g32_0, :a0]
  port :b3_g32_0_a1 => [:b3_g32_0, :a1]
  port :b3_g32_0_b0 => [:b3_g32_0, :b0]

  instance :b3_g32_1, TriOai21456
  port [:b3_g32_1, :y] => :b3_g32_1_y
  port :b3_g32_1_a0 => [:b3_g32_1, :a0]
  port :b3_g32_1_a1 => [:b3_g32_1, :a1]
  port :b3_g32_1_b0 => [:b3_g32_1, :b0]

  instance :b3_t32_0, TriNor2
  port [:b3_t32_0, :y] => :b3_t32_0_y
  port :b3_t32_0_a => [:b3_t32_0, :a]
  port :b3_t32_0_b => [:b3_t32_0, :b]

  instance :c64_b_3, TriAoi21464
  port [:c64_b_3, :y] => :c64_b_3_y
  port :b3_t32 => [:c64_b_3, :a0]
  port :c64_b_3_a1 => [:c64_b_3, :a1]
  port :c64_b_3_b0 => [:c64_b_3, :b0]

  instance :b4_g16_b_0, TriInv367
  port [:b4_g16_b_0, :y] => :b4_g16_b_0_y
  port :b4_g16_b_0_a => [:b4_g16_b_0, :a]

  instance :b4_t16_b_0, TriInv465
  port [:b4_t16_b_0, :y] => :b4_t16_b_0_y
  port :b4_t16_b_0_a => [:b4_t16_b_0, :a]

  instance :b4_g32_0, TriOai21456
  port [:b4_g32_0, :y] => :b4_g32_0_y
  port :b4_g32_0_a0 => [:b4_g32_0, :a0]
  port :b4_g32_0_a1 => [:b4_g32_0, :a1]
  port :b4_g32_0_b0 => [:b4_g32_0, :b0]

  instance :b4_g32_1, TriOai21456
  port [:b4_g32_1, :y] => :b4_g32_1_y
  port :b4_g32_1_a0 => [:b4_g32_1, :a0]
  port :b4_g32_1_a1 => [:b4_g32_1, :a1]
  port :b4_g32_1_b0 => [:b4_g32_1, :b0]

  instance :b4_t32_0, TriNor2
  port [:b4_t32_0, :y] => :b4_t32_0_y
  port :b4_t32_0_a => [:b4_t32_0, :a]
  port :b4_t32_0_b => [:b4_t32_0, :b]

  instance :c64_b_4, TriAoi21464
  port [:c64_b_4, :y] => :c64_b_4_y
  port :b4_t32 => [:c64_b_4, :a0]
  port :c64_b_4_a1 => [:c64_b_4, :a1]
  port :c64_b_4_b0 => [:c64_b_4, :b0]

  instance :b5_g16_b_0, TriInv465
  port [:b5_g16_b_0, :y] => :b5_g16_b_0_y
  port :b5_g16_b_0_a => [:b5_g16_b_0, :a]

  instance :b5_t16_b_0, TriInv457
  port [:b5_t16_b_0, :y] => :b5_t16_b_0_y
  port :b5_t16_b_0_a => [:b5_t16_b_0, :a]

  instance :b5_g32_0, TriOai21456
  port [:b5_g32_0, :y] => :b5_g32_0_y
  port :b5_g32_0_a0 => [:b5_g32_0, :a0]
  port :b5_g32_0_a1 => [:b5_g32_0, :a1]
  port :b5_g32_0_b0 => [:b5_g32_0, :b0]

  instance :b5_g32_1, TriInv
  port [:b5_g32_1, :y] => :b5_g32_1_y
  port :b5_g32_1_a => [:b5_g32_1, :a]

  instance :b5_t32_0, TriNor2
  port [:b5_t32_0, :y] => :b5_t32_0_y
  port :b5_t32_0_a => [:b5_t32_0, :a]
  port :b5_t32_0_b => [:b5_t32_0, :b]

  instance :c64_b_5, TriAoi21464
  port [:c64_b_5, :y] => :c64_b_5_y
  port :b5_t32 => [:c64_b_5, :a0]
  port :c64_b_5_a1 => [:c64_b_5, :a1]
  port :c64_b_5_b0 => [:c64_b_5, :b0]

  instance :b6_g16_b_0, TriInv457
  port [:b6_g16_b_0, :y] => :b6_g16_b_0_y
  port :b6_g16_b_0_a => [:b6_g16_b_0, :a]

  instance :b6_t16_b_0, TriInv
  port [:b6_t16_b_0, :y] => :b6_t16_b_0_y
  port :b6_t16_b_0_a => [:b6_t16_b_0, :a]

  instance :b6_g32_0, TriOai21456
  port [:b6_g32_0, :y] => :b6_g32_0_y
  port :b6_t16_b => [:b6_g32_0, :a0]
  port :b6_g32_0_a1 => [:b6_g32_0, :a1]
  port :b6_g32_0_b0 => [:b6_g32_0, :b0]

  instance :c64_b_6, TriInv
  port [:c64_b_6, :y] => :c64_b_6_y
  port :b6_g32 => [:c64_b_6, :a]

  instance :b7_g16_b_0, TriInv
  port [:b7_g16_b_0, :y] => :b7_g16_b_0_y
  port :b7_g16_b_0_a => [:b7_g16_b_0, :a]

  instance :b7_g32_0, TriInv
  port [:b7_g32_0, :y] => :b7_g32_0_y
  port :b7_g16_b => [:b7_g32_0, :a]

  instance :c64_b_7, TriInv
  port [:c64_b_7, :y] => :c64_b_7_y
  port :b7_g32 => [:c64_b_7, :a]

  behavior do
    b1_g16_b_0_a0 <= t08[5]
    b1_g16_b_0_a1 <= g08[5]
    b1_g16_b_0_b0 <= g08[6]
    b1_g16_b_1_a0 <= t08[3]
    b1_g16_b_1_a1 <= g08[3]
    b1_g16_b_1_b0 <= g08[4]
    b1_g16_b_2_a0 <= t08[1]
    b1_g16_b_2_a1 <= g08[1]
    b1_g16_b_2_b0 <= g08[2]
    b1_g16_b_3_a <= g08[0]
    b1_t16_b_0_a <= t08[5]
    b1_t16_b_0_b <= t08[4]
    b1_t16_b_1_a <= t08[3]
    b1_t16_b_1_b <= t08[2]
    b1_t16_b_2_a <= t08[1]
    b1_t16_b_2_b <= t08[0]
    b1_g32_0_a0 <= b1_t16_b_0_y
    b1_g32_0_a1 <= b1_g16_b_1_y
    b1_g32_0_b0 <= b1_g16_b_0_y
    b1_g32_1_a0 <= b1_t16_b_2_y
    b1_g32_1_a1 <= b1_g16_b_3_y
    b1_g32_1_b0 <= b1_g16_b_2_y
    b1_t32 <= b1_t32_0_y
    b1_t32_0_a <= b1_t16_b_0_y
    b1_t32_0_b <= b1_t16_b_1_y
    c64_b_1_a1 <= b1_g32_1_y
    c64_b_1_b0 <= b1_g32_0_y
    b2_g16_b_0_a0 <= t08[4]
    b2_g16_b_0_a1 <= g08[4]
    b2_g16_b_0_b0 <= g08[5]
    b2_g16_b_1_a0 <= t08[2]
    b2_g16_b_1_a1 <= g08[2]
    b2_g16_b_1_b0 <= g08[3]
    b2_g16_b_2_a <= g08[1..0]
    b2_t16_b_0_a <= t08[4]
    b2_t16_b_0_b <= t08[3]
    b2_t16_b_1_a <= t08[2]
    b2_t16_b_1_b <= t08[1]
    b2_t16_b_2_a <= t08[0]
    b2_g32_0_a0 <= b2_t16_b_0_y
    b2_g32_0_a1 <= b2_g16_b_1_y
    b2_g32_0_b0 <= b2_g16_b_0_y
    b2_g32_1_a0 <= b2_t16_b_2_y
    b2_g32_1_a1 <= b2_g16_b_2_y[0]
    b2_g32_1_b0 <= b2_g16_b_2_y[1]
    b2_t32 <= b2_t32_0_y
    b2_t32_0_a <= b2_t16_b_0_y
    b2_t32_0_b <= b2_t16_b_1_y
    c64_b_2_a1 <= b2_g32_1_y
    c64_b_2_b0 <= b2_g32_0_y
    b3_g16_b_0_a0 <= t08[3]
    b3_g16_b_0_a1 <= g08[3]
    b3_g16_b_0_b0 <= g08[4]
    b3_g16_b_3_a <= g08[2..0]
    b3_t16_b_0_a <= t08[3]
    b3_t16_b_0_b <= t08[2]
    b3_t16_b_1_a <= t08[1..0]
    b3_g32_0_a0 <= b3_t16_b_0_y
    b3_g32_0_a1 <= b3_g16_b_3_y[2]
    b3_g32_0_b0 <= b3_g16_b_0_y
    b3_g32_1_a0 <= b3_t16_b_1_y[0]
    b3_g32_1_a1 <= b3_g16_b_3_y[0]
    b3_g32_1_b0 <= b3_g16_b_3_y[1]
    b3_t32 <= b3_t32_0_y
    b3_t32_0_a <= b3_t16_b_0_y
    b3_t32_0_b <= b3_t16_b_1_y[1]
    c64_b_3_a1 <= b3_g32_1_y
    c64_b_3_b0 <= b3_g32_0_y
    b4_g16_b <= b4_g16_b_0_y
    b4_g16_b_0_a <= g08[3..0]
    b4_t16_b <= b4_t16_b_0_y
    b4_t16_b_0_a <= t08[2..0]
    b4_g32_0_a0 <= b4_t16_b[2]
    b4_g32_0_a1 <= b4_g16_b[2]
    b4_g32_0_b0 <= b4_g16_b[3]
    b4_g32_1_a0 <= b4_t16_b[0]
    b4_g32_1_a1 <= b4_g16_b[0]
    b4_g32_1_b0 <= b4_g16_b[1]
    b4_t32 <= b4_t32_0_y
    b4_t32_0_a <= b4_t16_b[2]
    b4_t32_0_b <= b4_t16_b[1]
    c64_b_4_a1 <= b4_g32_1_y
    c64_b_4_b0 <= b4_g32_0_y
    b5_g16_b <= b5_g16_b_0_y
    b5_g16_b_0_a <= g08[2..0]
    b5_t16_b <= b5_t16_b_0_y
    b5_t16_b_0_a <= t08[1..0]
    b5_g32_0_a0 <= b5_t16_b[1]
    b5_g32_0_a1 <= b5_g16_b[1]
    b5_g32_0_b0 <= b5_g16_b[2]
    b5_g32_1_a <= b5_g16_b[0]
    b5_t32 <= b5_t32_0_y
    b5_t32_0_a <= b5_t16_b[1]
    b5_t32_0_b <= b5_t16_b[0]
    c64_b_5_a1 <= b5_g32_1_y
    c64_b_5_b0 <= b5_g32_0_y
    b6_g16_b <= b6_g16_b_0_y
    b6_g16_b_0_a <= g08[1..0]
    b6_t16_b <= b6_t16_b_0_y
    b6_t16_b_0_a <= t08[0]
    b6_g32 <= b6_g32_0_y
    b6_g32_0_a1 <= b6_g16_b[0]
    b6_g32_0_b0 <= b6_g16_b[1]
    b7_g16_b <= b7_g16_b_0_y
    b7_g16_b_0_a <= g08[0]
    b7_g32 <= b7_g32_0_y
    b1_g16_b <= cat(b1_g16_b_0_y, b1_g16_b_1_y, b1_g16_b_2_y, b1_g16_b_3_y)
    b1_t16_b <= cat(b1_t16_b_0_y, b1_t16_b_1_y, b1_t16_b_2_y)
    b1_g32 <= cat(b1_g32_0_y, b1_g32_1_y)
    c64_b <= cat(c64_b_1_y, c64_b_2_y, c64_b_3_y, c64_b_4_y, c64_b_5_y, c64_b_6_y, c64_b_7_y)
    b2_g16_b <= cat(b2_g16_b_0_y, b2_g16_b_1_y, b2_g16_b_2_y)
    b2_t16_b <= cat(b2_t16_b_0_y, b2_t16_b_1_y, b2_t16_b_2_y)
    b2_g32 <= cat(b2_g32_0_y, b2_g32_1_y)
    b3_g16_b <= cat(b3_g16_b_0_y, b3_g16_b_3_y)
    b3_t16_b <= cat(b3_t16_b_0_y, b3_t16_b_1_y)
    b3_g32 <= cat(b3_g32_0_y, b3_g32_1_y)
    b4_g32 <= cat(b4_g32_0_y, b4_g32_1_y)
    b5_g32 <= cat(b5_g32_0_y, b5_g32_1_y)
  end
end
