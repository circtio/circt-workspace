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
# ////#####  Quotient digit selection logic                              #########
# ////############################################################################

# dev/verilog/work/fu_divsqrt_add4.v:35 (fixed configuration)
class FuDivsqrtAdd4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_divsqrt_add4"
  end

  input :x, width: 4
  input :y, width: 4
  output :s, width: 4

  wire :h, width: 4
  wire :g_b, width: 3
  wire :t_b, width: 2
  wire :g2_3t3
  wire :g2_2t3
  wire :g2_1t2
  wire :t2_1t2
  wire :g4_1t3_b
  wire :g8_1t3
  wire :DIVSQRT_XOR2_00_y, width: 4
  wire :DIVSQRT_NOR2_t_b_1_y
  wire :DIVSQRT_NOR2_t_b_1_a
  wire :DIVSQRT_NOR2_t_b_1_b
  wire :DIVSQRT_NOR2_t_b_2_y
  wire :DIVSQRT_NOR2_t_b_2_a
  wire :DIVSQRT_NOR2_t_b_2_b
  wire :DIVSQRT_NAND2_g_b_1_y
  wire :DIVSQRT_NAND2_g_b_1_a
  wire :DIVSQRT_NAND2_g_b_1_b
  wire :DIVSQRT_NAND2_g_b_2_y
  wire :DIVSQRT_NAND2_g_b_2_a
  wire :DIVSQRT_NAND2_g_b_2_b
  wire :DIVSQRT_NAND2_g_b_3_y
  wire :DIVSQRT_NAND2_g_b_3_a
  wire :DIVSQRT_NAND2_g_b_3_b
  wire :DIVSQRT_INV_g2_3t3_a
  wire :DIVSQRT_OAI21_g2_2t3_a0
  wire :DIVSQRT_OAI21_g2_2t3_a1
  wire :DIVSQRT_OAI21_g2_2t3_b0
  wire :DIVSQRT_OAI21_g2_1t2_a0
  wire :DIVSQRT_OAI21_g2_1t2_a1
  wire :DIVSQRT_OAI21_g2_1t2_b0
  wire :DIVSQRT_NOR2_t2_1t2_a
  wire :DIVSQRT_NOR2_t2_1t2_b
  wire :DIVSQRT_XOR2_10_y
  wire :DIVSQRT_XOR2_10_b
  wire :DIVSQRT_XOR2_11_y
  wire :DIVSQRT_XOR2_11_b
  wire :DIVSQRT_XOR2_12_y
  wire :DIVSQRT_XOR2_12_b
  wire :s_0_0

  instance :DIVSQRT_XOR2_00, TriXor2487
  port [:DIVSQRT_XOR2_00, :y] => :DIVSQRT_XOR2_00_y
  port :x => [:DIVSQRT_XOR2_00, :a]
  port :y => [:DIVSQRT_XOR2_00, :b]

  instance :DIVSQRT_NOR2_t_b_1, TriNor2488
  port [:DIVSQRT_NOR2_t_b_1, :y] => :DIVSQRT_NOR2_t_b_1_y
  port :DIVSQRT_NOR2_t_b_1_a => [:DIVSQRT_NOR2_t_b_1, :a]
  port :DIVSQRT_NOR2_t_b_1_b => [:DIVSQRT_NOR2_t_b_1, :b]

  instance :DIVSQRT_NOR2_t_b_2, TriNor2489
  port [:DIVSQRT_NOR2_t_b_2, :y] => :DIVSQRT_NOR2_t_b_2_y
  port :DIVSQRT_NOR2_t_b_2_a => [:DIVSQRT_NOR2_t_b_2, :a]
  port :DIVSQRT_NOR2_t_b_2_b => [:DIVSQRT_NOR2_t_b_2, :b]

  instance :DIVSQRT_NAND2_g_b_1, TriNand2490
  port [:DIVSQRT_NAND2_g_b_1, :y] => :DIVSQRT_NAND2_g_b_1_y
  port :DIVSQRT_NAND2_g_b_1_a => [:DIVSQRT_NAND2_g_b_1, :a]
  port :DIVSQRT_NAND2_g_b_1_b => [:DIVSQRT_NAND2_g_b_1, :b]

  instance :DIVSQRT_NAND2_g_b_2, TriNand2491
  port [:DIVSQRT_NAND2_g_b_2, :y] => :DIVSQRT_NAND2_g_b_2_y
  port :DIVSQRT_NAND2_g_b_2_a => [:DIVSQRT_NAND2_g_b_2, :a]
  port :DIVSQRT_NAND2_g_b_2_b => [:DIVSQRT_NAND2_g_b_2, :b]

  instance :DIVSQRT_NAND2_g_b_3, TriNand2492
  port [:DIVSQRT_NAND2_g_b_3, :y] => :DIVSQRT_NAND2_g_b_3_y
  port :DIVSQRT_NAND2_g_b_3_a => [:DIVSQRT_NAND2_g_b_3, :a]
  port :DIVSQRT_NAND2_g_b_3_b => [:DIVSQRT_NAND2_g_b_3, :b]

  instance :DIVSQRT_INV_g2_3t3, TriInv493
  port [:DIVSQRT_INV_g2_3t3, :y] => :g2_3t3
  port :DIVSQRT_INV_g2_3t3_a => [:DIVSQRT_INV_g2_3t3, :a]

  instance :DIVSQRT_OAI21_g2_2t3, TriOai21494
  port [:DIVSQRT_OAI21_g2_2t3, :y] => :g2_2t3
  port :DIVSQRT_OAI21_g2_2t3_a0 => [:DIVSQRT_OAI21_g2_2t3, :a0]
  port :DIVSQRT_OAI21_g2_2t3_a1 => [:DIVSQRT_OAI21_g2_2t3, :a1]
  port :DIVSQRT_OAI21_g2_2t3_b0 => [:DIVSQRT_OAI21_g2_2t3, :b0]

  instance :DIVSQRT_OAI21_g2_1t2, TriOai21495
  port [:DIVSQRT_OAI21_g2_1t2, :y] => :g2_1t2
  port :DIVSQRT_OAI21_g2_1t2_a0 => [:DIVSQRT_OAI21_g2_1t2, :a0]
  port :DIVSQRT_OAI21_g2_1t2_a1 => [:DIVSQRT_OAI21_g2_1t2, :a1]
  port :DIVSQRT_OAI21_g2_1t2_b0 => [:DIVSQRT_OAI21_g2_1t2, :b0]

  instance :DIVSQRT_NOR2_t2_1t2, TriNor2489
  port [:DIVSQRT_NOR2_t2_1t2, :y] => :t2_1t2
  port :DIVSQRT_NOR2_t2_1t2_a => [:DIVSQRT_NOR2_t2_1t2, :a]
  port :DIVSQRT_NOR2_t2_1t2_b => [:DIVSQRT_NOR2_t2_1t2, :b]

  instance :DIVSQRT_AOI21_g4_1t3_b, TriAoi21496
  port [:DIVSQRT_AOI21_g4_1t3_b, :y] => :g4_1t3_b
  port :t2_1t2 => [:DIVSQRT_AOI21_g4_1t3_b, :a0]
  port :g2_3t3 => [:DIVSQRT_AOI21_g4_1t3_b, :a1]
  port :g2_1t2 => [:DIVSQRT_AOI21_g4_1t3_b, :b0]

  instance :DIVSQRT_INV_g8_1t3, TriInv493
  port [:DIVSQRT_INV_g8_1t3, :y] => :g8_1t3
  port :g4_1t3_b => [:DIVSQRT_INV_g8_1t3, :a]

  instance :DIVSQRT_XOR2_10, TriXor2497
  port [:DIVSQRT_XOR2_10, :y] => :DIVSQRT_XOR2_10_y
  port :g8_1t3 => [:DIVSQRT_XOR2_10, :a]
  port :DIVSQRT_XOR2_10_b => [:DIVSQRT_XOR2_10, :b]

  instance :DIVSQRT_XOR2_11, TriXor2497
  port [:DIVSQRT_XOR2_11, :y] => :DIVSQRT_XOR2_11_y
  port :g2_2t3 => [:DIVSQRT_XOR2_11, :a]
  port :DIVSQRT_XOR2_11_b => [:DIVSQRT_XOR2_11, :b]

  instance :DIVSQRT_XOR2_12, TriXor2497
  port [:DIVSQRT_XOR2_12, :y] => :DIVSQRT_XOR2_12_y
  port :g2_3t3 => [:DIVSQRT_XOR2_12, :a]
  port :DIVSQRT_XOR2_12_b => [:DIVSQRT_XOR2_12, :b]

  behavior do
    h <= self.DIVSQRT_XOR2_00_y
    self.DIVSQRT_NOR2_t_b_1_a <= x[2]
    self.DIVSQRT_NOR2_t_b_1_b <= y[2]
    self.DIVSQRT_NOR2_t_b_2_a <= x[1]
    self.DIVSQRT_NOR2_t_b_2_b <= y[1]
    self.DIVSQRT_NAND2_g_b_1_a <= x[2]
    self.DIVSQRT_NAND2_g_b_1_b <= y[2]
    self.DIVSQRT_NAND2_g_b_2_a <= x[1]
    self.DIVSQRT_NAND2_g_b_2_b <= y[1]
    self.DIVSQRT_NAND2_g_b_3_a <= x[0]
    self.DIVSQRT_NAND2_g_b_3_b <= y[0]
    self.DIVSQRT_INV_g2_3t3_a <= self.DIVSQRT_NAND2_g_b_3_y
    self.DIVSQRT_OAI21_g2_2t3_a0 <= self.DIVSQRT_NOR2_t_b_2_y
    self.DIVSQRT_OAI21_g2_2t3_a1 <= self.DIVSQRT_NAND2_g_b_3_y
    self.DIVSQRT_OAI21_g2_2t3_b0 <= self.DIVSQRT_NAND2_g_b_2_y
    self.DIVSQRT_OAI21_g2_1t2_a0 <= self.DIVSQRT_NOR2_t_b_1_y
    self.DIVSQRT_OAI21_g2_1t2_a1 <= self.DIVSQRT_NAND2_g_b_2_y
    self.DIVSQRT_OAI21_g2_1t2_b0 <= self.DIVSQRT_NAND2_g_b_1_y
    self.DIVSQRT_NOR2_t2_1t2_a <= self.DIVSQRT_NOR2_t_b_1_y
    self.DIVSQRT_NOR2_t2_1t2_b <= self.DIVSQRT_NOR2_t_b_2_y
    self.DIVSQRT_XOR2_10_b <= h[3]
    self.DIVSQRT_XOR2_11_b <= h[2]
    self.DIVSQRT_XOR2_12_b <= h[1]
    s_0_0 <= h[0]
    s <= cat(self.DIVSQRT_XOR2_10_y, self.DIVSQRT_XOR2_11_y, self.DIVSQRT_XOR2_12_y, s_0_0)
    t_b <= cat(self.DIVSQRT_NOR2_t_b_1_y, self.DIVSQRT_NOR2_t_b_2_y)
    g_b <= cat(self.DIVSQRT_NAND2_g_b_1_y, self.DIVSQRT_NAND2_g_b_2_y, self.DIVSQRT_NAND2_g_b_3_y)
  end
end
