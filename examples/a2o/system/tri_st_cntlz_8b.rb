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
# //*****************************************************************************
# //  Description:  XU 8 bit Count Leading Zeros Macro
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_cntlz_8b.v:36 (fixed configuration)
class TriStCntlz8b < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_cntlz_8b"
  end

  input :a, width: 8
  output :y, width: 3
  output :z_b

  wire :a0, width: 8
  wire :a1, width: 8
  wire :a2, width: 8
  wire :ax, width: 7
  wire :a0_6_0, width: 7
  wire :a0_7_7
  wire :a1_5_0, width: 6
  wire :a1_7_6, width: 2
  wire :a2_3_0, width: 4
  wire :a2_7_4, width: 4
  wire :y_0_0
  wire :y_1_1
  wire :y_2_2

  behavior do
    _ax_1 = cat(
      a2_7_4,
      (~(cat(a1_7_6, (~(a0_7_7 & (~(a[6] | a[5]))))) | (~(a0_6_0[5..3] & (~(a[4..2] | a[3..1]))))))
    )
    ax <= (~(_ax_1 & a[6..0]))
    z_b <= (~(~(a1_5_0[4] | (~(a0_6_0[2] & (~(a[1] | a[0])))))))
    a0_6_0 <= (~(a[7..1] | a[6..0]))
    a0_7_7 <= (~a[7])
    a0 <= cat(a0_7_7, a0_6_0)
    a1_5_0 <= (~(cat(a0_7_7, (~(a[7..3] | a[6..2]))) & (~(a[6..1] | a[5..0]))))
    a1_7_6 <= (~cat(a0_7_7, (~(a[7] | a[6]))))
    a1 <= cat(a1_7_6, a1_5_0)
    _a2_3_0_2 = (cat(a1_7_6, (~(cat(a0_7_7, (~(a[7] | a[6]))) & (~(a[6..5] | a[5..4]))))) | (~(a0_6_0[5..2] & (~(a[4..1] | a[3..0])))))
    a2_3_0 <= (~_a2_3_0_2)
    a2_7_4 <= (~cat(a1_7_6, (~(cat(a0_7_7, (~(a[7] | a[6]))) & (~(a[6..5] | a[5..4]))))))
    a2 <= cat(a2_7_4, a2_3_0)
    y_0_0 <= ((~(ax[6] & ax[4])) | (~(ax[2] & ax[0])))
    y_1_1 <= ((~(ax[5] & ax[4])) | (~(ax[1] & ax[0])))
    y_2_2 <= ((~(ax[3] & ax[2])) | (~(ax[1] & ax[0])))
    y <= cat(y_2_2, y_1_1, y_0_0)
  end
end
