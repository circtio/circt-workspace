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
# //  Description:  Adder
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_add.v:35 (fixed configuration)
class TriStAdd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_add"
  end

  input :x_b, width: 64
  input :y_b, width: 64
  input :ci
  output :sum, width: 64
  output :cout_32
  output :cout_0

  wire :g01, width: 64
  wire :g01_b, width: 64
  wire :t01, width: 64
  wire :t01_b, width: 64
  wire :sum_0, width: 64
  wire :sum_1, width: 64
  wire :g08, width: 8
  wire :t08, width: 8
  wire :c64_b, width: 8
  wire :cout_32x
  wire :cout_32y_b
  wire :ci_cp1_lv1_b
  wire :ci_cp1_lv2
  wire :ci_cp1_lv3_b
  wire :ci_cp1_lv4
  wire :ci_cp2_lv2
  wire :ci_cp2_lv3_b
  wire :loc_0_g01_b, width: 8
  wire :loc_0_t01_b, width: 8
  wire :loc_0_sum_0, width: 8
  wire :loc_0_sum_1, width: 8
  wire :loc_1_g01_b, width: 8
  wire :loc_1_t01_b, width: 8
  wire :loc_1_sum_0, width: 8
  wire :loc_1_sum_1, width: 8
  wire :loc_2_g01_b, width: 8
  wire :loc_2_t01_b, width: 8
  wire :loc_2_sum_0, width: 8
  wire :loc_2_sum_1, width: 8
  wire :loc_3_g01_b, width: 8
  wire :loc_3_t01_b, width: 8
  wire :loc_3_sum_0, width: 8
  wire :loc_3_sum_1, width: 8
  wire :loc_4_g01_b, width: 8
  wire :loc_4_t01_b, width: 8
  wire :loc_4_sum_0, width: 8
  wire :loc_4_sum_1, width: 8
  wire :loc_5_g01_b, width: 8
  wire :loc_5_t01_b, width: 8
  wire :loc_5_sum_0, width: 8
  wire :loc_5_sum_1, width: 8
  wire :loc_6_g01_b, width: 8
  wire :loc_6_t01_b, width: 8
  wire :loc_6_sum_0, width: 8
  wire :loc_6_sum_1, width: 8
  wire :loc_7_g01_b, width: 8
  wire :loc_7_t01_b, width: 8
  wire :loc_7_sum_0, width: 8
  wire :loc_7_sum_1, width: 8
  wire :gclc_0_g01, width: 8
  wire :gclc_0_t01, width: 8
  wire :gclc_0_g08
  wire :gclc_0_t08
  wire :gclc_1_g01, width: 8
  wire :gclc_1_t01, width: 8
  wire :gclc_1_g08
  wire :gclc_1_t08
  wire :gclc_2_g01, width: 8
  wire :gclc_2_t01, width: 8
  wire :gclc_2_g08
  wire :gclc_2_t08
  wire :gclc_3_g01, width: 8
  wire :gclc_3_t01, width: 8
  wire :gclc_3_g08
  wire :gclc_3_t08
  wire :gclc_4_g01, width: 8
  wire :gclc_4_t01, width: 8
  wire :gclc_4_g08
  wire :gclc_4_t08
  wire :gclc_5_g01, width: 8
  wire :gclc_5_t01, width: 8
  wire :gclc_5_g08
  wire :gclc_5_t08
  wire :gclc_6_g01, width: 8
  wire :gclc_6_t01, width: 8
  wire :gclc_6_g08
  wire :gclc_6_t08
  wire :gclc_7_g01, width: 8
  wire :gclc_7_t01, width: 8
  wire :gclc_7_g08
  wire :gclc_7_t08
  wire :gc_c64_b, width: 8
  wire :fm_0_sum_0, width: 8
  wire :fm_0_sum_1, width: 8
  wire :fm_0_ci_b
  wire :fm_0_sum, width: 8
  wire :fm_1_sum_0, width: 8
  wire :fm_1_sum_1, width: 8
  wire :fm_1_ci_b
  wire :fm_1_sum, width: 8
  wire :fm_2_sum_0, width: 8
  wire :fm_2_sum_1, width: 8
  wire :fm_2_ci_b
  wire :fm_2_sum, width: 8
  wire :fm_3_sum_0, width: 8
  wire :fm_3_sum_1, width: 8
  wire :fm_3_ci_b
  wire :fm_3_sum, width: 8
  wire :fm_4_sum_0, width: 8
  wire :fm_4_sum_1, width: 8
  wire :fm_4_ci_b
  wire :fm_4_sum, width: 8
  wire :fm_5_sum_0, width: 8
  wire :fm_5_sum_1, width: 8
  wire :fm_5_ci_b
  wire :fm_5_sum, width: 8
  wire :fm_6_sum_0, width: 8
  wire :fm_6_sum_1, width: 8
  wire :fm_6_ci_b
  wire :fm_6_sum, width: 8
  wire :fm_7_sum_0, width: 8
  wire :fm_7_sum_1, width: 8
  wire :fm_7_sum, width: 8

  instance :loc_0, TriStAddLoc
  port :loc_0_g01_b => [:loc_0, :g01_b]
  port :loc_0_t01_b => [:loc_0, :t01_b]
  port [:loc_0, :sum_0] => :loc_0_sum_0
  port [:loc_0, :sum_1] => :loc_0_sum_1

  instance :loc_1, TriStAddLoc
  port :loc_1_g01_b => [:loc_1, :g01_b]
  port :loc_1_t01_b => [:loc_1, :t01_b]
  port [:loc_1, :sum_0] => :loc_1_sum_0
  port [:loc_1, :sum_1] => :loc_1_sum_1

  instance :loc_2, TriStAddLoc
  port :loc_2_g01_b => [:loc_2, :g01_b]
  port :loc_2_t01_b => [:loc_2, :t01_b]
  port [:loc_2, :sum_0] => :loc_2_sum_0
  port [:loc_2, :sum_1] => :loc_2_sum_1

  instance :loc_3, TriStAddLoc
  port :loc_3_g01_b => [:loc_3, :g01_b]
  port :loc_3_t01_b => [:loc_3, :t01_b]
  port [:loc_3, :sum_0] => :loc_3_sum_0
  port [:loc_3, :sum_1] => :loc_3_sum_1

  instance :loc_4, TriStAddLoc
  port :loc_4_g01_b => [:loc_4, :g01_b]
  port :loc_4_t01_b => [:loc_4, :t01_b]
  port [:loc_4, :sum_0] => :loc_4_sum_0
  port [:loc_4, :sum_1] => :loc_4_sum_1

  instance :loc_5, TriStAddLoc
  port :loc_5_g01_b => [:loc_5, :g01_b]
  port :loc_5_t01_b => [:loc_5, :t01_b]
  port [:loc_5, :sum_0] => :loc_5_sum_0
  port [:loc_5, :sum_1] => :loc_5_sum_1

  instance :loc_6, TriStAddLoc
  port :loc_6_g01_b => [:loc_6, :g01_b]
  port :loc_6_t01_b => [:loc_6, :t01_b]
  port [:loc_6, :sum_0] => :loc_6_sum_0
  port [:loc_6, :sum_1] => :loc_6_sum_1

  instance :loc_7, TriStAddLoc
  port :loc_7_g01_b => [:loc_7, :g01_b]
  port :loc_7_t01_b => [:loc_7, :t01_b]
  port [:loc_7, :sum_0] => :loc_7_sum_0
  port [:loc_7, :sum_1] => :loc_7_sum_1

  instance :gclc_0, TriStAddGlbloc
  port :gclc_0_g01 => [:gclc_0, :g01]
  port :gclc_0_t01 => [:gclc_0, :t01]
  port [:gclc_0, :g08] => :gclc_0_g08
  port [:gclc_0, :t08] => :gclc_0_t08

  instance :gclc_1, TriStAddGlbloc
  port :gclc_1_g01 => [:gclc_1, :g01]
  port :gclc_1_t01 => [:gclc_1, :t01]
  port [:gclc_1, :g08] => :gclc_1_g08
  port [:gclc_1, :t08] => :gclc_1_t08

  instance :gclc_2, TriStAddGlbloc
  port :gclc_2_g01 => [:gclc_2, :g01]
  port :gclc_2_t01 => [:gclc_2, :t01]
  port [:gclc_2, :g08] => :gclc_2_g08
  port [:gclc_2, :t08] => :gclc_2_t08

  instance :gclc_3, TriStAddGlbloc
  port :gclc_3_g01 => [:gclc_3, :g01]
  port :gclc_3_t01 => [:gclc_3, :t01]
  port [:gclc_3, :g08] => :gclc_3_g08
  port [:gclc_3, :t08] => :gclc_3_t08

  instance :gclc_4, TriStAddGlbloc
  port :gclc_4_g01 => [:gclc_4, :g01]
  port :gclc_4_t01 => [:gclc_4, :t01]
  port [:gclc_4, :g08] => :gclc_4_g08
  port [:gclc_4, :t08] => :gclc_4_t08

  instance :gclc_5, TriStAddGlbloc
  port :gclc_5_g01 => [:gclc_5, :g01]
  port :gclc_5_t01 => [:gclc_5, :t01]
  port [:gclc_5, :g08] => :gclc_5_g08
  port [:gclc_5, :t08] => :gclc_5_t08

  instance :gclc_6, TriStAddGlbloc
  port :gclc_6_g01 => [:gclc_6, :g01]
  port :gclc_6_t01 => [:gclc_6, :t01]
  port [:gclc_6, :g08] => :gclc_6_g08
  port [:gclc_6, :t08] => :gclc_6_t08

  instance :gclc_7, TriStAddGlbloc
  port :gclc_7_g01 => [:gclc_7, :g01]
  port :gclc_7_t01 => [:gclc_7, :t01]
  port [:gclc_7, :g08] => :gclc_7_g08
  port [:gclc_7, :t08] => :gclc_7_t08

  instance :gc, TriStAddGlbglbci
  port :g08 => [:gc, :g08]
  port :t08 => [:gc, :t08]
  port :ci_cp1_lv4 => [:gc, :ci]
  port [:gc, :c64_b] => :gc_c64_b

  instance :fm_0, TriStAddCsmux
  port :fm_0_sum_0 => [:fm_0, :sum_0]
  port :fm_0_sum_1 => [:fm_0, :sum_1]
  port :fm_0_ci_b => [:fm_0, :ci_b]
  port [:fm_0, :sum] => :fm_0_sum

  instance :fm_1, TriStAddCsmux
  port :fm_1_sum_0 => [:fm_1, :sum_0]
  port :fm_1_sum_1 => [:fm_1, :sum_1]
  port :fm_1_ci_b => [:fm_1, :ci_b]
  port [:fm_1, :sum] => :fm_1_sum

  instance :fm_2, TriStAddCsmux
  port :fm_2_sum_0 => [:fm_2, :sum_0]
  port :fm_2_sum_1 => [:fm_2, :sum_1]
  port :fm_2_ci_b => [:fm_2, :ci_b]
  port [:fm_2, :sum] => :fm_2_sum

  instance :fm_3, TriStAddCsmux
  port :fm_3_sum_0 => [:fm_3, :sum_0]
  port :fm_3_sum_1 => [:fm_3, :sum_1]
  port :fm_3_ci_b => [:fm_3, :ci_b]
  port [:fm_3, :sum] => :fm_3_sum

  instance :fm_4, TriStAddCsmux
  port :fm_4_sum_0 => [:fm_4, :sum_0]
  port :fm_4_sum_1 => [:fm_4, :sum_1]
  port :fm_4_ci_b => [:fm_4, :ci_b]
  port [:fm_4, :sum] => :fm_4_sum

  instance :fm_5, TriStAddCsmux
  port :fm_5_sum_0 => [:fm_5, :sum_0]
  port :fm_5_sum_1 => [:fm_5, :sum_1]
  port :fm_5_ci_b => [:fm_5, :ci_b]
  port [:fm_5, :sum] => :fm_5_sum

  instance :fm_6, TriStAddCsmux
  port :fm_6_sum_0 => [:fm_6, :sum_0]
  port :fm_6_sum_1 => [:fm_6, :sum_1]
  port :fm_6_ci_b => [:fm_6, :ci_b]
  port [:fm_6, :sum] => :fm_6_sum

  instance :fm_7, TriStAddCsmux
  port :fm_7_sum_0 => [:fm_7, :sum_0]
  port :fm_7_sum_1 => [:fm_7, :sum_1]
  port :ci_cp2_lv3_b => [:fm_7, :ci_b]
  port [:fm_7, :sum] => :fm_7_sum

  behavior do
    ci_cp1_lv1_b <= (~ci)
    ci_cp1_lv2 <= (~ci_cp1_lv1_b)
    ci_cp1_lv3_b <= (~ci_cp1_lv2)
    ci_cp1_lv4 <= (~ci_cp1_lv3_b)
    ci_cp2_lv2 <= (~ci_cp1_lv1_b)
    ci_cp2_lv3_b <= (~ci_cp2_lv2)
    g01 <= (~(x_b | y_b))
    t01 <= (~(x_b & y_b))
    g01_b <= (~g01)
    t01_b <= (~t01)
    cout_32x <= (~c64_b[3])
    cout_32y_b <= (~cout_32x)
    cout_32 <= (~cout_32y_b)
    cout_0 <= (~c64_b[7])
    loc_0_g01_b <= g01_b[63..56]
    loc_0_t01_b <= t01_b[63..56]
    loc_1_g01_b <= g01_b[55..48]
    loc_1_t01_b <= t01_b[55..48]
    loc_2_g01_b <= g01_b[47..40]
    loc_2_t01_b <= t01_b[47..40]
    loc_3_g01_b <= g01_b[39..32]
    loc_3_t01_b <= t01_b[39..32]
    loc_4_g01_b <= g01_b[31..24]
    loc_4_t01_b <= t01_b[31..24]
    loc_5_g01_b <= g01_b[23..16]
    loc_5_t01_b <= t01_b[23..16]
    loc_6_g01_b <= g01_b[15..8]
    loc_6_t01_b <= t01_b[15..8]
    loc_7_g01_b <= g01_b[7..0]
    loc_7_t01_b <= t01_b[7..0]
    gclc_0_g01 <= g01[63..56]
    gclc_0_t01 <= t01[63..56]
    gclc_1_g01 <= g01[55..48]
    gclc_1_t01 <= t01[55..48]
    gclc_2_g01 <= g01[47..40]
    gclc_2_t01 <= t01[47..40]
    gclc_3_g01 <= g01[39..32]
    gclc_3_t01 <= t01[39..32]
    gclc_4_g01 <= g01[31..24]
    gclc_4_t01 <= t01[31..24]
    gclc_5_g01 <= g01[23..16]
    gclc_5_t01 <= t01[23..16]
    gclc_6_g01 <= g01[15..8]
    gclc_6_t01 <= t01[15..8]
    gclc_7_g01 <= g01[7..0]
    gclc_7_t01 <= t01[7..0]
    c64_b <= gc_c64_b
    fm_0_sum_0 <= loc_0_sum_0
    fm_0_sum_1 <= loc_0_sum_1
    fm_0_ci_b <= c64_b[6]
    fm_1_sum_0 <= loc_1_sum_0
    fm_1_sum_1 <= loc_1_sum_1
    fm_1_ci_b <= c64_b[5]
    fm_2_sum_0 <= loc_2_sum_0
    fm_2_sum_1 <= loc_2_sum_1
    fm_2_ci_b <= c64_b[4]
    fm_3_sum_0 <= loc_3_sum_0
    fm_3_sum_1 <= loc_3_sum_1
    fm_3_ci_b <= c64_b[3]
    fm_4_sum_0 <= loc_4_sum_0
    fm_4_sum_1 <= loc_4_sum_1
    fm_4_ci_b <= c64_b[2]
    fm_5_sum_0 <= loc_5_sum_0
    fm_5_sum_1 <= loc_5_sum_1
    fm_5_ci_b <= c64_b[1]
    fm_6_sum_0 <= loc_6_sum_0
    fm_6_sum_1 <= loc_6_sum_1
    fm_6_ci_b <= c64_b[0]
    fm_7_sum_0 <= loc_7_sum_0
    fm_7_sum_1 <= loc_7_sum_1
    sum_0 <= cat(
      loc_0_sum_0, loc_1_sum_0, loc_2_sum_0, loc_3_sum_0, loc_4_sum_0, loc_5_sum_0, loc_6_sum_0,
      loc_7_sum_0
    )
    sum_1 <= cat(
      loc_0_sum_1, loc_1_sum_1, loc_2_sum_1, loc_3_sum_1, loc_4_sum_1, loc_5_sum_1, loc_6_sum_1,
      loc_7_sum_1
    )
    g08 <= cat(
      gclc_0_g08, gclc_1_g08, gclc_2_g08, gclc_3_g08, gclc_4_g08, gclc_5_g08, gclc_6_g08, gclc_7_g08
    )
    t08 <= cat(
      gclc_0_t08, gclc_1_t08, gclc_2_t08, gclc_3_t08, gclc_4_t08, gclc_5_t08, gclc_6_t08, gclc_7_t08
    )
    sum <= cat(fm_0_sum, fm_1_sum, fm_2_sum, fm_3_sum, fm_4_sum, fm_5_sum, fm_6_sum, fm_7_sum)
  end
end
