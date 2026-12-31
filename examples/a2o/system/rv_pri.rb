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

# dev/verilog/work/rv_pri.v:35 (fixed configuration)
class RvPri < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_pri"
  end

  input :cond, width: 11
  output :pri, width: 11

  wire :or_l1, width: 11
  wire :or_l2, width: 11
  wire :or_l3, width: 11
  wire :or_l4, width: 11
  wire :or_l5, width: 11
  wire :or_cond
  wire :or_l1_9_0, width: 10
  wire :or_l1_10_10
  wire :or_l2_8_0, width: 9
  wire :or_l2_10_9, width: 2
  wire :or_l3_6_0, width: 7
  wire :or_l3_10_7, width: 4
  wire :or_l4_2_0, width: 3
  wire :or_l4_10_3, width: 8
  wire :pri_9_0, width: 10
  wire :pri_10_10

  behavior do
    or_l5 <= (~or_l4)
    or_cond <= (~or_l5[0])
    or_l1_9_0 <= (~(cond[10..1] | cond[9..0]))
    or_l1_10_10 <= (~cond[10])
    or_l1 <= cat(or_l1_10_10, or_l1_9_0)
    or_l2_8_0 <= (~((~(cond[9..1] | cond[8..0])) & cat(or_l1_10_10, (~(cond[10..3] | cond[9..2])))))
    or_l2_10_9 <= (~cat(or_l1_10_10, (~(cond[10] | cond[9]))))
    or_l2 <= cat(or_l2_10_9, or_l2_8_0)
    _or_l3_6_0_1 = cat(
      or_l2_10_9, (~((~(cond[9..5] | cond[8..4])) & cat(or_l1_10_10, (~(cond[10..7] | cond[9..6])))))
    )
    or_l3_6_0 <= (~((~((~(cond[7..1] | cond[6..0])) & or_l1_9_0[8..2])) | _or_l3_6_0_1))
    or_l3_10_7 <= (~cat(or_l2_10_9, (~((~(cond[9..8] | cond[8..7])) & cat(or_l1_10_10, (~(cond[10] | cond[9])))))))
    or_l3 <= cat(or_l3_10_7, or_l3_6_0)
    _or_l4_2_0_2 = ((~((~((~(cond[3..1] | cond[2..0])) & or_l1_9_0[4..2])) | or_l2_8_0[6..4])) & (~cat(or_l2_10_9, or_l2_8_0[8])))
    or_l4_2_0 <= (~_or_l4_2_0_2)
    _or_l4_10_3_3 = ((~((~(cond[7..4] | cond[6..3])) & or_l1_9_0[8..5])) | cat(or_l2_10_9, (~((~(cond[9..8] | cond[8..7])) & cat(or_l1_10_10, (~(cond[10] | cond[9])))))))
    or_l4_10_3 <= (~cat(or_l3_10_7, (~_or_l4_10_3_3)))
    or_l4 <= cat(or_l4_10_3, or_l4_2_0)
    pri_9_0 <= (cond[9..0] & or_l5[10..1])
    pri_10_10 <= cond[10]
    pri <= cat(pri_10_10, pri_9_0)
  end
end
