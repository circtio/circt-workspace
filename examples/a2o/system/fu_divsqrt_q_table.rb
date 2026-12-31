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
# ////#####  Q Quotient digit selection logic                              #######
# ////############################################################################

# dev/verilog/work/fu_divsqrt_q_table.v:35 (fixed configuration)
class FuDivsqrtQTable < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_divsqrt_q_table"
  end

  input :x, width: 4
  input :cin
  output :q

  wire :nor123
  wire :nor123_b
  wire :x0_b
  wire :not0and1or2or3_b
  wire :nor01
  wire :nor23
  wire :not0or1or2or3_and_cin_b
  wire :DIVSQRT_N_TABLE_NOR3_01_a
  wire :DIVSQRT_N_TABLE_NOR3_01_b
  wire :DIVSQRT_N_TABLE_NOR3_01_c
  wire :DIVSQRT_N_TABLE_INV_02b_a
  wire :DIVSQRT_N_TABLE_NOR2_01a_a
  wire :DIVSQRT_N_TABLE_NOR2_01a_b
  wire :DIVSQRT_N_TABLE_NOR2_01b_a
  wire :DIVSQRT_N_TABLE_NOR2_01b_b

  instance :DIVSQRT_N_TABLE_NOR3_01, TriNor3
  port [:DIVSQRT_N_TABLE_NOR3_01, :y] => :nor123
  port :DIVSQRT_N_TABLE_NOR3_01_a => [:DIVSQRT_N_TABLE_NOR3_01, :a]
  port :DIVSQRT_N_TABLE_NOR3_01_b => [:DIVSQRT_N_TABLE_NOR3_01, :b]
  port :DIVSQRT_N_TABLE_NOR3_01_c => [:DIVSQRT_N_TABLE_NOR3_01, :c]

  instance :DIVSQRT_N_TABLE_INV_02a, TriInv498
  port [:DIVSQRT_N_TABLE_INV_02a, :y] => :nor123_b
  port :nor123 => [:DIVSQRT_N_TABLE_INV_02a, :a]

  instance :DIVSQRT_N_TABLE_INV_02b, TriInv499
  port [:DIVSQRT_N_TABLE_INV_02b, :y] => :x0_b
  port :DIVSQRT_N_TABLE_INV_02b_a => [:DIVSQRT_N_TABLE_INV_02b, :a]

  instance :DIVSQRT_N_TABLE_NAND2_03, TriNand2500
  port [:DIVSQRT_N_TABLE_NAND2_03, :y] => :not0and1or2or3_b
  port :x0_b => [:DIVSQRT_N_TABLE_NAND2_03, :a]
  port :nor123_b => [:DIVSQRT_N_TABLE_NAND2_03, :b]

  instance :DIVSQRT_N_TABLE_NOR2_01a, TriNor2501
  port [:DIVSQRT_N_TABLE_NOR2_01a, :y] => :nor01
  port :DIVSQRT_N_TABLE_NOR2_01a_a => [:DIVSQRT_N_TABLE_NOR2_01a, :a]
  port :DIVSQRT_N_TABLE_NOR2_01a_b => [:DIVSQRT_N_TABLE_NOR2_01a, :b]

  instance :DIVSQRT_N_TABLE_NOR2_01b, TriNor2502
  port [:DIVSQRT_N_TABLE_NOR2_01b, :y] => :nor23
  port :DIVSQRT_N_TABLE_NOR2_01b_a => [:DIVSQRT_N_TABLE_NOR2_01b, :a]
  port :DIVSQRT_N_TABLE_NOR2_01b_b => [:DIVSQRT_N_TABLE_NOR2_01b, :b]

  instance :DIVSQRT_N_TABLE_NAND3_02, TriNand3503
  port [:DIVSQRT_N_TABLE_NAND3_02, :y] => :not0or1or2or3_and_cin_b
  port :nor01 => [:DIVSQRT_N_TABLE_NAND3_02, :a]
  port :nor23 => [:DIVSQRT_N_TABLE_NAND3_02, :b]
  port :cin => [:DIVSQRT_N_TABLE_NAND3_02, :c]

  instance :DIVSQRT_N_TABLE_NAND2_04, TriNand2504
  port [:DIVSQRT_N_TABLE_NAND2_04, :y] => :q
  port :not0or1or2or3_and_cin_b => [:DIVSQRT_N_TABLE_NAND2_04, :a]
  port :not0and1or2or3_b => [:DIVSQRT_N_TABLE_NAND2_04, :b]

  behavior do
    self.DIVSQRT_N_TABLE_NOR3_01_a <= x[2]
    self.DIVSQRT_N_TABLE_NOR3_01_b <= x[1]
    self.DIVSQRT_N_TABLE_NOR3_01_c <= x[0]
    self.DIVSQRT_N_TABLE_INV_02b_a <= x[3]
    self.DIVSQRT_N_TABLE_NOR2_01a_a <= x[3]
    self.DIVSQRT_N_TABLE_NOR2_01a_b <= x[2]
    self.DIVSQRT_N_TABLE_NOR2_01b_a <= x[1]
    self.DIVSQRT_N_TABLE_NOR2_01b_b <= x[0]
  end
end
