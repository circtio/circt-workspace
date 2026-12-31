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
# //*****************************************************************************
# //  Description:  XU Determine Leftmost Zero Byte
# //
# //*****************************************************************************

# dev/verilog/work/xu0_dlmzb.v:36 (fixed configuration)
class Xu0Dlmzb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu0_dlmzb"
  end

  input :byp_dlm_ex2_rs1, width: 32
  input :byp_dlm_ex2_rs2, width: 32
  input :byp_dlm_ex2_xer, width: 3
  output :dlm_byp_ex2_xer, width: 10
  output :dlm_byp_ex2_cr, width: 4
  output :dlm_byp_ex2_rt, width: 4

  wire :a, width: 8
  wire :a0, width: 8
  wire :a1, width: 8
  wire :a2, width: 8
  wire :y, width: 4
  wire :a_0_0
  wire :a_1_1
  wire :a_2_2
  wire :a_3_3
  wire :a_4_4
  wire :a_5_5
  wire :a_6_6
  wire :a_7_7
  wire :a0_6_0, width: 7
  wire :a0_7_7
  wire :a1_5_0, width: 6
  wire :a1_7_6, width: 2
  wire :a2_3_0, width: 4
  wire :a2_7_4, width: 4
  wire :dlm_byp_ex2_cr_0_0
  wire :dlm_byp_ex2_cr_1_1
  wire :dlm_byp_ex2_cr_2_2
  wire :dlm_byp_ex2_cr_3_3

  behavior do
    y <= case_expr(a2, {
      0 => lit(1, width: 4),
      128 => lit(2, width: 4),
      192 => lit(3, width: 4),
      224 => lit(4, width: 4),
      240 => lit(5, width: 4),
      248 => lit(6, width: 4),
      252 => lit(7, width: 4)
    }, default: lit(8, width: 4), width: 4)
    dlm_byp_ex2_xer <= cat(byp_dlm_ex2_xer, lit(0, width: 3), y)
    dlm_byp_ex2_rt <= y
    a_0_0 <= reduce_or(byp_dlm_ex2_rs2[7..0])
    a_1_1 <= reduce_or(byp_dlm_ex2_rs2[15..8])
    a_2_2 <= reduce_or(byp_dlm_ex2_rs2[23..16])
    a_3_3 <= reduce_or(byp_dlm_ex2_rs2[31..24])
    a_4_4 <= reduce_or(byp_dlm_ex2_rs1[7..0])
    a_5_5 <= reduce_or(byp_dlm_ex2_rs1[15..8])
    a_6_6 <= reduce_or(byp_dlm_ex2_rs1[23..16])
    a_7_7 <= reduce_or(byp_dlm_ex2_rs1[31..24])
    a <= cat(a_7_7, a_6_6, a_5_5, a_4_4, a_3_3, a_2_2, a_1_1, a_0_0)
    a0_6_0 <= (cat(a_7_7, a_6_6, a_5_5, a_4_4, a_3_3, a_2_2, a_1_1) & cat(a_6_6, a_5_5, a_4_4, a_3_3, a_2_2, a_1_1, a_0_0))
    a0_7_7 <= a_7_7
    a0 <= cat(a0_7_7, a0_6_0)
    a1_5_0 <= (cat(a0_7_7, (cat(a_7_7, a_6_6, a_5_5, a_4_4, a_3_3) & cat(a_6_6, a_5_5, a_4_4, a_3_3, a_2_2))) & (cat(a_6_6, a_5_5, a_4_4, a_3_3, a_2_2, a_1_1) & cat(a_5_5, a_4_4, a_3_3, a_2_2, a_1_1, a_0_0)))
    a1_7_6 <= cat(a0_7_7, (a_7_7 & a_6_6))
    a1 <= cat(a1_7_6, a1_5_0)
    a2_3_0 <= (cat(a1_7_6, (cat(a0_7_7, (a_7_7 & a_6_6)) & (cat(a_6_6, a_5_5) & cat(a_5_5, a_4_4)))) & (a0_6_0[5..2] & (cat(a_4_4, a_3_3, a_2_2, a_1_1) & cat(a_3_3, a_2_2, a_1_1, a_0_0))))
    a2_7_4 <= cat(a1_7_6, (cat(a0_7_7, (a_7_7 & a_6_6)) & (cat(a_6_6, a_5_5) & cat(a_5_5, a_4_4))))
    a2 <= cat(a2_7_4, a2_3_0)
    dlm_byp_ex2_cr_0_0 <= byp_dlm_ex2_xer[2]
    dlm_byp_ex2_cr_1_1 <= (a1_5_0[4] & (a0_6_0[2] & (a_1_1 & a_0_0)))
    dlm_byp_ex2_cr_2_2 <= ((~(a1_5_0[4] & (a0_6_0[2] & (a_1_1 & a_0_0)))) & (~a1_5_0[4]))
    dlm_byp_ex2_cr_3_3 <= ((~(a1_5_0[4] & (a0_6_0[2] & (a_1_1 & a_0_0)))) & a1_5_0[4])
    dlm_byp_ex2_cr <= cat(dlm_byp_ex2_cr_3_3, dlm_byp_ex2_cr_2_2, dlm_byp_ex2_cr_1_1, dlm_byp_ex2_cr_0_0)
  end
end
