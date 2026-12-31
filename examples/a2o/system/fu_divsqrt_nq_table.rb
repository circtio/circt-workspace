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
# ////#####  NQ Quotient digit selection logic                              #########
# ////############################################################################

# dev/verilog/work/fu_divsqrt_nq_table.v:35 (fixed configuration)
class FuDivsqrtNqTable < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_divsqrt_nq_table"
  end

  input :x, width: 4
  output :nq

  wire :not1111
  wire :nq_b
  wire :DIVSQRT_NQ_TABLE_NAND4_00_a
  wire :DIVSQRT_NQ_TABLE_NAND4_00_b
  wire :DIVSQRT_NQ_TABLE_NAND4_00_c
  wire :DIVSQRT_NQ_TABLE_NAND4_00_d
  wire :DIVSQRT_NQ_TABLE_NAND2_00_a

  instance :DIVSQRT_NQ_TABLE_NAND4_00, TriNand4
  port [:DIVSQRT_NQ_TABLE_NAND4_00, :y] => :not1111
  port :DIVSQRT_NQ_TABLE_NAND4_00_a => [:DIVSQRT_NQ_TABLE_NAND4_00, :a]
  port :DIVSQRT_NQ_TABLE_NAND4_00_b => [:DIVSQRT_NQ_TABLE_NAND4_00, :b]
  port :DIVSQRT_NQ_TABLE_NAND4_00_c => [:DIVSQRT_NQ_TABLE_NAND4_00, :c]
  port :DIVSQRT_NQ_TABLE_NAND4_00_d => [:DIVSQRT_NQ_TABLE_NAND4_00, :d]

  instance :DIVSQRT_NQ_TABLE_NAND2_00, TriNand2505
  port [:DIVSQRT_NQ_TABLE_NAND2_00, :y] => :nq_b
  port :DIVSQRT_NQ_TABLE_NAND2_00_a => [:DIVSQRT_NQ_TABLE_NAND2_00, :a]
  port :not1111 => [:DIVSQRT_NQ_TABLE_NAND2_00, :b]

  instance :DIVSQRT_NQ_TABLE_INV_00, TriInv506
  port [:DIVSQRT_NQ_TABLE_INV_00, :y] => :nq
  port :nq_b => [:DIVSQRT_NQ_TABLE_INV_00, :a]

  behavior do
    self.DIVSQRT_NQ_TABLE_NAND4_00_a <= x[3]
    self.DIVSQRT_NQ_TABLE_NAND4_00_b <= x[2]
    self.DIVSQRT_NQ_TABLE_NAND4_00_c <= x[1]
    self.DIVSQRT_NQ_TABLE_NAND4_00_d <= x[0]
    self.DIVSQRT_NQ_TABLE_NAND2_00_a <= x[3]
  end
end
