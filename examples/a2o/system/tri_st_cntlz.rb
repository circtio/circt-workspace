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
# //  Description:  XU 64 bit Count Leading Zeros Macro
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_cntlz.v:36 (fixed configuration)
class TriStCntlz < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_cntlz"
  end

  input :dword
  input :a, width: 64
  output :y, width: 7

  wire :ys, width: 24
  wire :z, width: 8
  wire :zh, width: 8
  wire :yh, width: 3
  wire :yh_sel, width: 3
  wire :zero_b
  wire :clz_h_y, width: 3
  wire :clz_l0_a, width: 8
  wire :clz_l0_y, width: 3
  wire :clz_l0_z_b
  wire :clz_l1_a, width: 8
  wire :clz_l1_y, width: 3
  wire :clz_l1_z_b
  wire :clz_l2_a, width: 8
  wire :clz_l2_y, width: 3
  wire :clz_l2_z_b
  wire :clz_l3_a, width: 8
  wire :clz_l3_y, width: 3
  wire :clz_l3_z_b
  wire :clz_l4_a, width: 8
  wire :clz_l4_y, width: 3
  wire :clz_l4_z_b
  wire :clz_l5_a, width: 8
  wire :clz_l5_y, width: 3
  wire :clz_l5_z_b
  wire :clz_l6_a, width: 8
  wire :clz_l6_y, width: 3
  wire :clz_l6_z_b
  wire :clz_l7_a, width: 8
  wire :clz_l7_y, width: 3
  wire :clz_l7_z_b
  wire :y_2_0, width: 3
  wire :y_4_3, width: 2
  wire :y_5_5
  wire :y_6_6
  wire :yh_sel_1_0, width: 2
  wire :yh_sel_2_2
  wire :zh_3_0, width: 4
  wire :zh_7_4, width: 4

  instance :clz_h, TriStCntlz8b
  port :zh => [:clz_h, :a]
  port [:clz_h, :y] => :clz_h_y
  port [:clz_h, :z_b] => :zero_b

  instance :clz_l0, TriStCntlz8b
  port :clz_l0_a => [:clz_l0, :a]
  port [:clz_l0, :y] => :clz_l0_y
  port [:clz_l0, :z_b] => :clz_l0_z_b

  instance :clz_l1, TriStCntlz8b
  port :clz_l1_a => [:clz_l1, :a]
  port [:clz_l1, :y] => :clz_l1_y
  port [:clz_l1, :z_b] => :clz_l1_z_b

  instance :clz_l2, TriStCntlz8b
  port :clz_l2_a => [:clz_l2, :a]
  port [:clz_l2, :y] => :clz_l2_y
  port [:clz_l2, :z_b] => :clz_l2_z_b

  instance :clz_l3, TriStCntlz8b
  port :clz_l3_a => [:clz_l3, :a]
  port [:clz_l3, :y] => :clz_l3_y
  port [:clz_l3, :z_b] => :clz_l3_z_b

  instance :clz_l4, TriStCntlz8b
  port :clz_l4_a => [:clz_l4, :a]
  port [:clz_l4, :y] => :clz_l4_y
  port [:clz_l4, :z_b] => :clz_l4_z_b

  instance :clz_l5, TriStCntlz8b
  port :clz_l5_a => [:clz_l5, :a]
  port [:clz_l5, :y] => :clz_l5_y
  port [:clz_l5, :z_b] => :clz_l5_z_b

  instance :clz_l6, TriStCntlz8b
  port :clz_l6_a => [:clz_l6, :a]
  port [:clz_l6, :y] => :clz_l6_y
  port [:clz_l6, :z_b] => :clz_l6_z_b

  instance :clz_l7, TriStCntlz8b
  port :clz_l7_a => [:clz_l7, :a]
  port [:clz_l7, :y] => :clz_l7_y
  port [:clz_l7, :z_b] => :clz_l7_z_b

  behavior do
    yh <= clz_h_y
    clz_l0_a <= a[63..56]
    clz_l1_a <= a[55..48]
    clz_l2_a <= a[47..40]
    clz_l3_a <= a[39..32]
    clz_l4_a <= a[31..24]
    clz_l5_a <= a[23..16]
    clz_l6_a <= a[15..8]
    clz_l7_a <= a[7..0]
    y_2_0 <= case_expr(yh_sel, {
      0 => clz_l0_y,
      1 => clz_l1_y,
      2 => clz_l2_y,
      3 => clz_l3_y,
      4 => clz_l4_y,
      5 => clz_l5_y,
      6 => clz_l6_y
    }, default: clz_l7_y, width: 3)
    y_4_3 <= yh[1..0]
    y_5_5 <= mux((dword == lit(1, width: 1)), yh[2], (~zero_b))
    y_6_6 <= mux((dword == lit(1, width: 1)), (~zero_b), lit(0, width: 1))
    y <= cat(y_6_6, y_5_5, y_4_3, y_2_0)
    yh_sel_1_0 <= yh[1..0]
    yh_sel_2_2 <= (yh[2] | (~dword))
    yh_sel <= cat(yh_sel_2_2, yh_sel_1_0)
    zh_3_0 <= cat(clz_l4_z_b, clz_l5_z_b, clz_l6_z_b, clz_l7_z_b)
    zh_7_4 <= (cat(clz_l0_z_b, clz_l1_z_b, clz_l2_z_b, clz_l3_z_b) & dword.replicate(4))
    zh <= cat(zh_7_4, zh_3_0)
    ys <= cat(clz_l0_y, clz_l1_y, clz_l2_y, clz_l3_y, clz_l4_y, clz_l5_y, clz_l6_y, clz_l7_y)
    z <= cat(
      clz_l0_z_b, clz_l1_z_b, clz_l2_z_b, clz_l3_z_b, clz_l4_z_b, clz_l5_z_b, clz_l6_z_b, clz_l7_z_b
    )
  end
end
