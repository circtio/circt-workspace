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

# dev/verilog/trilib/tri_csa42.v:31 (fixed configuration)
class TriCsa42 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_csa42"
  end

  input :a
  input :b
  input :c
  input :d
  input :ki
  output :ko
  output :car
  output :sum
  input :vd
  input :gd

  wire :s1
  wire :carn1
  wire :carn2
  wire :carn3
  wire :kon1
  wire :kon2
  wire :kon3

  instance :CSA42_XOR3_1, TriXor3
  port [:CSA42_XOR3_1, :y] => :s1
  port :b => [:CSA42_XOR3_1, :a]
  port :c => [:CSA42_XOR3_1, :b]
  port :d => [:CSA42_XOR3_1, :c]

  instance :CSA42_XOR3_2, TriXor3
  port [:CSA42_XOR3_2, :y] => :sum
  port :s1 => [:CSA42_XOR3_2, :a]
  port :a => [:CSA42_XOR3_2, :b]
  port :ki => [:CSA42_XOR3_2, :c]

  instance :CSA42_NAND2_1, TriNand2
  port [:CSA42_NAND2_1, :y] => :carn1
  port :s1 => [:CSA42_NAND2_1, :a]
  port :a => [:CSA42_NAND2_1, :b]

  instance :CSA42_NAND2_2, TriNand2
  port [:CSA42_NAND2_2, :y] => :carn2
  port :s1 => [:CSA42_NAND2_2, :a]
  port :ki => [:CSA42_NAND2_2, :b]

  instance :CSA42_NAND2_3, TriNand2
  port [:CSA42_NAND2_3, :y] => :carn3
  port :a => [:CSA42_NAND2_3, :a]
  port :ki => [:CSA42_NAND2_3, :b]

  instance :CSA42_NAND3_4, TriNand3
  port [:CSA42_NAND3_4, :y] => :car
  port :carn1 => [:CSA42_NAND3_4, :a]
  port :carn2 => [:CSA42_NAND3_4, :b]
  port :carn3 => [:CSA42_NAND3_4, :c]

  instance :CSA42_NAND2_5, TriNand2
  port [:CSA42_NAND2_5, :y] => :kon1
  port :b => [:CSA42_NAND2_5, :a]
  port :c => [:CSA42_NAND2_5, :b]

  instance :CSA42_NAND2_6, TriNand2
  port [:CSA42_NAND2_6, :y] => :kon2
  port :b => [:CSA42_NAND2_6, :a]
  port :d => [:CSA42_NAND2_6, :b]

  instance :CSA42_NAND2_7, TriNand2
  port [:CSA42_NAND2_7, :y] => :kon3
  port :c => [:CSA42_NAND2_7, :a]
  port :d => [:CSA42_NAND2_7, :b]

  instance :CSA42_NAND3_8, TriNand3
  port [:CSA42_NAND3_8, :y] => :ko
  port :kon1 => [:CSA42_NAND3_8, :a]
  port :kon2 => [:CSA42_NAND3_8, :b]
  port :kon3 => [:CSA42_NAND3_8, :c]
end
