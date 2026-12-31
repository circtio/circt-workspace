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
class RvPri37 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_pri_37"
  end

  input :cond, width: 10
  output :pri, width: 10

  wire :or_l1, width: 10
  wire :or_l2, width: 10
  wire :or_l3, width: 10
  wire :or_l4, width: 10
  wire :or_l5, width: 10
  wire :or_cond
  wire :or_l1_8_0, width: 9
  wire :or_l1_9_9
  wire :or_l2_7_0, width: 8
  wire :or_l2_9_8, width: 2
  wire :or_l3_5_0, width: 6
  wire :or_l3_9_6, width: 4
  wire :or_l4_1_0, width: 2
  wire :or_l4_9_2, width: 8
  wire :pri_8_0, width: 9
  wire :pri_9_9

  behavior do
    or_l5 <= (~or_l4)
    or_cond <= (~or_l5[0])
    or_l1_8_0 <= (~(cond[9..1] | cond[8..0]))
    or_l1_9_9 <= (~cond[9])
    or_l1 <= cat(or_l1_9_9, or_l1_8_0)
    or_l2_7_0 <= (~((~(cond[8..1] | cond[7..0])) & cat(or_l1_9_9, (~(cond[9..3] | cond[8..2])))))
    or_l2_9_8 <= (~cat(or_l1_9_9, (~(cond[9] | cond[8]))))
    or_l2 <= cat(or_l2_9_8, or_l2_7_0)
    _or_l3_5_0_1 = cat(
      or_l2_9_8, (~((~(cond[8..5] | cond[7..4])) & cat(or_l1_9_9, (~(cond[9..7] | cond[8..6])))))
    )
    or_l3_5_0 <= (~((~((~(cond[6..1] | cond[5..0])) & or_l1_8_0[7..2])) | _or_l3_5_0_1))
    or_l3_9_6 <= (~cat(or_l2_9_8, (~((~(cond[8..7] | cond[7..6])) & cat(or_l1_9_9, (~(cond[9] | cond[8])))))))
    or_l3 <= cat(or_l3_9_6, or_l3_5_0)
    or_l4_1_0 <= (~((~((~((~(cond[2..1] | cond[1..0])) & or_l1_8_0[3..2])) | or_l2_7_0[5..4])) & (~or_l2_9_8)))
    _or_l4_9_2_2 = ((~((~(cond[6..3] | cond[5..2])) & or_l1_8_0[7..4])) | cat(or_l2_9_8, (~((~(cond[8..7] | cond[7..6])) & cat(or_l1_9_9, (~(cond[9] | cond[8])))))))
    or_l4_9_2 <= (~cat(or_l3_9_6, (~_or_l4_9_2_2)))
    or_l4 <= cat(or_l4_9_2, or_l4_1_0)
    pri_8_0 <= (cond[8..0] & or_l5[9..1])
    pri_9_9 <= cond[9]
    pri <= cat(pri_9_9, pri_8_0)
  end
end
