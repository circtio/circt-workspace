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

# dev/verilog/trilib/tri_pri.v:35 (fixed configuration)
class TriPri < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_pri"
  end

  input :cond, width: 17
  output :pri, width: 17
  output :or_cond

  wire :l0, width: 17
  wire :or_l1, width: 17
  wire :or_l2, width: 17
  wire :or_l3, width: 17
  wire :or_l4, width: 17
  wire :or_l5, width: 17
  wire :or_l1_15_0, width: 16
  wire :or_l1_16_16
  wire :or_l2_14_0, width: 15
  wire :or_l2_16_15, width: 2
  wire :or_l3_12_0, width: 13
  wire :or_l3_16_13, width: 4
  wire :or_l4_8_0, width: 9
  wire :or_l4_16_9, width: 8
  wire :or_l5_0_0
  wire :or_l5_16_1, width: 16
  wire :pri_15_0, width: 16
  wire :pri_16_16

  behavior do
    l0 <= cond
    or_cond <= (~or_l5_0_0)
    or_l1_15_0 <= (~(l0[16..1] | l0[15..0]))
    or_l1_16_16 <= (~l0[16])
    or_l1 <= cat(or_l1_16_16, or_l1_15_0)
    or_l2_14_0 <= (~((~(l0[15..1] | l0[14..0])) & cat(or_l1_16_16, (~(l0[16..3] | l0[15..2])))))
    or_l2_16_15 <= (~cat(or_l1_16_16, (~(l0[16] | l0[15]))))
    or_l2 <= cat(or_l2_16_15, or_l2_14_0)
    _or_l3_12_0_1 = cat(
      or_l2_16_15, (~((~(l0[15..5] | l0[14..4])) & cat(or_l1_16_16, (~(l0[16..7] | l0[15..6])))))
    )
    or_l3_12_0 <= (~((~((~(l0[13..1] | l0[12..0])) & or_l1_15_0[14..2])) | _or_l3_12_0_1))
    or_l3_16_13 <= (~cat(or_l2_16_15, (~((~(l0[15..14] | l0[14..13])) & cat(or_l1_16_16, (~(l0[16] | l0[15])))))))
    or_l3 <= cat(or_l3_16_13, or_l3_12_0)
    _or_l4_8_0_2 = cat(
      or_l2_16_15, (~((~(l0[15..13] | l0[14..12])) & cat(or_l1_16_16, (~(l0[16..15] | l0[15..14])))))
    )
    _or_l4_8_0_3 = ((~((~((~(l0[9..1] | l0[8..0])) & or_l1_15_0[10..2])) | or_l2_14_0[12..4])) & cat(or_l3_16_13, (~((~((~(l0[13..9] | l0[12..8])) & or_l1_15_0[14..10])) | _or_l4_8_0_2))))
    or_l4_8_0 <= (~_or_l4_8_0_3)
    _or_l4_16_9_4 = ((~((~(l0[13..10] | l0[12..9])) & or_l1_15_0[14..11])) | cat(or_l2_16_15, (~((~(l0[15..14] | l0[14..13])) & cat(or_l1_16_16, (~(l0[16] | l0[15])))))))
    or_l4_16_9 <= (~cat(or_l3_16_13, (~_or_l4_16_9_4)))
    or_l4 <= cat(or_l4_16_9, or_l4_8_0)
    _or_l5_0_0_5 = ((~((~((~((~(l0[1] | l0[0])) & or_l1_15_0[2])) | or_l2_14_0[4])) & or_l3_12_0[8])) | (~or_l3_16_13[3]))
    or_l5_0_0 <= (~_or_l5_0_0_5)
    _or_l5_16_1_6 = ((~((~((~(l0[9..2] | l0[8..1])) & or_l1_15_0[10..3])) | or_l2_14_0[12..5])) & cat(or_l3_16_13, (~_or_l4_16_9_4)))
    or_l5_16_1 <= (~cat(or_l4_16_9, (~_or_l5_16_1_6)))
    or_l5 <= cat(or_l5_16_1, or_l5_0_0)
    pri_15_0 <= (cond[15..0] & or_l5_16_1)
    pri_16_16 <= cond[16]
    pri <= cat(pri_16_16, pri_15_0)
  end
end
