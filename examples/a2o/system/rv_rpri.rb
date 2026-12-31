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
# //  Description:  Prioritizer
# //
# //*****************************************************************************

# dev/verilog/work/rv_rpri.v:35 (fixed configuration)
class RvRpri < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_rpri"
  end

  input :cond, width: 8
  output :pri, width: 8

  wire :or_l1, width: 8
  wire :or_l2, width: 8
  wire :or_l3, width: 8
  wire :or_l4, width: 8
  wire :or_l5, width: 8
  wire :or_l1_0_0
  wire :or_l1_7_1, width: 7
  wire :or_l2_1_0, width: 2
  wire :or_l2_7_2, width: 6
  wire :or_l3_3_0, width: 4
  wire :or_l3_7_4, width: 4
  wire :pri_0_0
  wire :pri_7_1, width: 7

  behavior do
    or_l4 <= (~or_l3)
    or_l5 <= (~or_l4)
    or_l1_0_0 <= (~cond[0])
    or_l1_7_1 <= (~(cond[7..1] | cond[6..0]))
    or_l1 <= cat(or_l1_7_1, or_l1_0_0)
    or_l2_1_0 <= (~cat((~(cond[1] | cond[0])), or_l1_0_0))
    or_l2_7_2 <= (~(cat((~(cond[5..1] | cond[4..0])), or_l1_0_0) & (~(cond[7..2] | cond[6..1]))))
    or_l2 <= cat(or_l2_7_2, or_l2_1_0)
    or_l3_3_0 <= (~cat((~(cat((~(cond[1] | cond[0])), or_l1_0_0) & (~(cond[3..2] | cond[2..1])))), or_l2_1_0))
    _or_l3_7_4_1 = (cat((~(cat((~(cond[1] | cond[0])), or_l1_0_0) & (~(cond[3..2] | cond[2..1])))), or_l2_1_0) | (~(or_l1_7_1[4..1] & (~(cond[7..4] | cond[6..3])))))
    or_l3_7_4 <= (~_or_l3_7_4_1)
    or_l3 <= cat(or_l3_7_4, or_l3_3_0)
    pri_0_0 <= cond[0]
    pri_7_1 <= (cond[7..1] & or_l5[6..0])
    pri <= cat(pri_7_1, pri_0_0)
  end
end
