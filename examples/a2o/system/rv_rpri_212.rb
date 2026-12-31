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
class RvRpri212 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_rpri_212"
  end

  input :cond, width: 16
  output :pri, width: 16

  wire :or_l1, width: 16
  wire :or_l2, width: 16
  wire :or_l3, width: 16
  wire :or_l4, width: 16
  wire :or_l5, width: 16
  wire :or_l1_0_0
  wire :or_l1_15_1, width: 15
  wire :or_l2_1_0, width: 2
  wire :or_l2_15_2, width: 14
  wire :or_l3_3_0, width: 4
  wire :or_l3_15_4, width: 12
  wire :or_l4_7_0, width: 8
  wire :or_l4_15_8, width: 8
  wire :pri_0_0
  wire :pri_15_1, width: 15

  behavior do
    or_l5 <= (~or_l4)
    or_l1_0_0 <= (~cond[0])
    or_l1_15_1 <= (~(cond[15..1] | cond[14..0]))
    or_l1 <= cat(or_l1_15_1, or_l1_0_0)
    or_l2_1_0 <= (~cat((~(cond[1] | cond[0])), or_l1_0_0))
    or_l2_15_2 <= (~(cat((~(cond[13..1] | cond[12..0])), or_l1_0_0) & (~(cond[15..2] | cond[14..1]))))
    or_l2 <= cat(or_l2_15_2, or_l2_1_0)
    or_l3_3_0 <= (~cat((~(cat((~(cond[1] | cond[0])), or_l1_0_0) & (~(cond[3..2] | cond[2..1])))), or_l2_1_0))
    _or_l3_15_4_1 = cat(
      (~(cat((~(cond[9..1] | cond[8..0])), or_l1_0_0) & (~(cond[11..2] | cond[10..1])))), or_l2_1_0
    )
    or_l3_15_4 <= (~(_or_l3_15_4_1 | (~(or_l1_15_1[12..1] & (~(cond[15..4] | cond[14..3]))))))
    or_l3 <= cat(or_l3_15_4, or_l3_3_0)
    _or_l4_7_0_2 = (cat((~(cat((~(cond[1] | cond[0])), or_l1_0_0) & (~(cond[3..2] | cond[2..1])))), or_l2_1_0) | (~(or_l1_15_1[4..1] & (~(cond[7..4] | cond[6..3])))))
    or_l4_7_0 <= (~cat((~_or_l4_7_0_2), or_l3_3_0))
    _or_l4_15_8_3 = (cat((~_or_l4_7_0_2), or_l3_3_0) & (~(or_l2_15_2[9..2] | (~(or_l1_15_1[12..5] & (~(cond[15..8] | cond[14..7])))))))
    or_l4_15_8 <= (~_or_l4_15_8_3)
    or_l4 <= cat(or_l4_15_8, or_l4_7_0)
    pri_0_0 <= cond[0]
    pri_15_1 <= (cond[15..1] & or_l5[14..0])
    pri <= cat(pri_15_1, pri_0_0)
  end
end
