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
# //  Description:  XU Bit Permute
# //
# //*****************************************************************************

# dev/verilog/work/xu0_bprm.v:35 (fixed configuration)
class Xu0Bprm < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu0_bprm"
  end

  input :a, width: 64
  input :s, width: 8
  output :y

  wire :mh, width: 8
  wire :ml, width: 8
  wire :a1, width: 64
  wire :a2, width: 64
  wire :a1_7_0, width: 8
  wire :a1_15_8, width: 8
  wire :a1_23_16, width: 8
  wire :a1_31_24, width: 8
  wire :a1_39_32, width: 8
  wire :a1_47_40, width: 8
  wire :a1_55_48, width: 8
  wire :a1_63_56, width: 8
  wire :a2_7_0, width: 8
  wire :a2_15_8, width: 8
  wire :a2_23_16, width: 8
  wire :a2_31_24, width: 8
  wire :a2_39_32, width: 8
  wire :a2_47_40, width: 8
  wire :a2_55_48, width: 8
  wire :a2_63_56, width: 8

  behavior do
    mh <= case_expr(s[7..3], {
      0 => lit(128, width: 8),
      1 => lit(64, width: 8),
      2 => lit(32, width: 8),
      3 => lit(16, width: 8),
      4 => lit(8, width: 8),
      5 => lit(4, width: 8),
      6 => lit(2, width: 8),
      7 => lit(1, width: 8)
    }, default: lit(0, width: 8), width: 8)
    ml <= case_expr(s[2..0], {
      0 => lit(128, width: 8),
      1 => lit(64, width: 8),
      2 => lit(32, width: 8),
      3 => lit(16, width: 8),
      4 => lit(8, width: 8),
      5 => lit(4, width: 8),
      6 => lit(2, width: 8)
    }, default: lit(1, width: 8), width: 8)
    y <= reduce_or(a2)
    a1_7_0 <= (a[7..0] & ml)
    a1_15_8 <= (a[15..8] & ml)
    a1_23_16 <= (a[23..16] & ml)
    a1_31_24 <= (a[31..24] & ml)
    a1_39_32 <= (a[39..32] & ml)
    a1_47_40 <= (a[47..40] & ml)
    a1_55_48 <= (a[55..48] & ml)
    a1_63_56 <= (a[63..56] & ml)
    a1 <= cat(a1_63_56, a1_55_48, a1_47_40, a1_39_32, a1_31_24, a1_23_16, a1_15_8, a1_7_0)
    a2_7_0 <= (a1_7_0 & mh[0].replicate(8))
    a2_15_8 <= (a1_15_8 & mh[1].replicate(8))
    a2_23_16 <= (a1_23_16 & mh[2].replicate(8))
    a2_31_24 <= (a1_31_24 & mh[3].replicate(8))
    a2_39_32 <= (a1_39_32 & mh[4].replicate(8))
    a2_47_40 <= (a1_47_40 & mh[5].replicate(8))
    a2_55_48 <= (a1_55_48 & mh[6].replicate(8))
    a2_63_56 <= (a1_63_56 & mh[7].replicate(8))
    a2 <= cat(a2_63_56, a2_55_48, a2_47_40, a2_39_32, a2_31_24, a2_23_16, a2_15_8, a2_7_0)
  end
end
