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

# dev/verilog/trilib/tri_csa32.v:31 (fixed configuration)
class TriCsa32 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_csa32"
  end

  input :a
  input :b
  input :c
  output :car
  output :sum
  input :vd
  input :gd

  wire :carn1
  wire :carn2
  wire :carn3

  instance :CSA42_XOR3_1, TriXor3
  port [:CSA42_XOR3_1, :y] => :sum
  port :a => [:CSA42_XOR3_1, :a]
  port :b => [:CSA42_XOR3_1, :b]
  port :c => [:CSA42_XOR3_1, :c]

  instance :CSA42_NAND2_1, TriNand2
  port [:CSA42_NAND2_1, :y] => :carn1
  port :a => [:CSA42_NAND2_1, :a]
  port :b => [:CSA42_NAND2_1, :b]

  instance :CSA42_NAND2_2, TriNand2
  port [:CSA42_NAND2_2, :y] => :carn2
  port :a => [:CSA42_NAND2_2, :a]
  port :c => [:CSA42_NAND2_2, :b]

  instance :CSA42_NAND2_3, TriNand2
  port [:CSA42_NAND2_3, :y] => :carn3
  port :b => [:CSA42_NAND2_3, :a]
  port :c => [:CSA42_NAND2_3, :b]

  instance :CSA42_NAND3_4, TriNand3
  port [:CSA42_NAND3_4, :y] => :car
  port :carn1 => [:CSA42_NAND3_4, :a]
  port :carn2 => [:CSA42_NAND3_4, :b]
  port :carn3 => [:CSA42_NAND3_4, :c]
end
