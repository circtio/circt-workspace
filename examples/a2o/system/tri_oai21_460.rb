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
# // *!****************************************************************
# // *! FILENAME    : tri_oai21.v
# // *! DESCRIPTION : OAI21 gate
# // *!****************************************************************

# dev/verilog/trilib/tri_oai21.v:38 (fixed configuration)
class TriOai21460 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_oai21_460"
  end

  output :y, width: 3
  input :a0, width: 3
  input :a1, width: 3
  input :b0, width: 3

  wire :outA, width: 3
  wire :outA_0_0
  wire :outA_1_1
  wire :outA_2_2
  wire :y_0_0
  wire :y_1_1
  wire :y_2_2

  behavior do
    outA_0_0 <= (a0[0] | a1[0])
    outA_1_1 <= (a0[1] | a1[1])
    outA_2_2 <= (a0[2] | a1[2])
    outA <= cat(outA_2_2, outA_1_1, outA_0_0)
    y_0_0 <= (~(outA_0_0 & b0[0]))
    y_1_1 <= (~(outA_1_1 & b0[1]))
    y_2_2 <= (~(outA_2_2 & b0[2]))
    y <= cat(y_2_2, y_1_1, y_0_0)
  end
end
