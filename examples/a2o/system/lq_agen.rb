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

# dev/verilog/work/lq_agen.v:33 (fixed configuration)
class LqAgen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_agen"
  end

  input :x, width: 64
  input :y, width: 64
  input :mode64
  input :dir_ig_57_b
  output :sum_non_erat, width: 64
  output :sum, width: 52
  output :sum_arr_dir01, width: 6
  output :sum_arr_dir23, width: 6
  output :sum_arr_dir45, width: 6
  output :sum_arr_dir67, width: 6
  input :way, width: 8
  input :rel4_dir_wr_val
  output :ary_write_act_01
  output :ary_write_act_23
  output :ary_write_act_45
  output :ary_write_act_67

  wire :sum_int, width: 52
  wire :sum_non_erat_b, width: 52
  wire :sum_erat, width: 52
  wire :sum_erat_b, width: 52
  wire :sum_0, width: 52
  wire :sum_1, width: 52
  wire :g08, width: 7
  wire :t08, width: 6
  wire :c64_b, width: 7
  wire :addr_sel_64
  wire :x_b, width: 64
  wire :y_b, width: 64
  wire :sum_arr, width: 6
  wire :sum_arr_lv1_0_b, width: 6
  wire :sum_arr_lv1_1_b, width: 6
  wire :x_b_0_y, width: 64
  wire :y_b_0_y, width: 64
  wire :loc_0_x_b, width: 8
  wire :loc_0_y_b, width: 8
  wire :loc_0_sum_0, width: 8
  wire :loc_0_sum_1, width: 8
  wire :loc_1_x_b, width: 8
  wire :loc_1_y_b, width: 8
  wire :loc_1_sum_0, width: 8
  wire :loc_1_sum_1, width: 8
  wire :loc_2_x_b, width: 8
  wire :loc_2_y_b, width: 8
  wire :loc_2_sum_0, width: 8
  wire :loc_2_sum_1, width: 8
  wire :loc_3_x_b, width: 8
  wire :loc_3_y_b, width: 8
  wire :loc_3_sum_0, width: 8
  wire :loc_3_sum_1, width: 8
  wire :loc_4_x_b, width: 8
  wire :loc_4_y_b, width: 8
  wire :loc_4_sum_0, width: 8
  wire :loc_4_sum_1, width: 8
  wire :loc_5_x_b, width: 8
  wire :loc_5_y_b, width: 8
  wire :loc_5_sum_0, width: 8
  wire :loc_5_sum_1, width: 8
  wire :loc_6_x_b, width: 8
  wire :loc_6_y_b, width: 8
  wire :loc_6_sum_0, width: 4
  wire :loc_6_sum_1, width: 4
  wire :gclc_1_x_b, width: 8
  wire :gclc_1_y_b, width: 8
  wire :gclc_1_g08
  wire :gclc_1_t08
  wire :gclc_2_x_b, width: 8
  wire :gclc_2_y_b, width: 8
  wire :gclc_2_g08
  wire :gclc_2_t08
  wire :gclc_3_x_b, width: 8
  wire :gclc_3_y_b, width: 8
  wire :gclc_3_g08
  wire :gclc_3_t08
  wire :gclc_4_x_b, width: 8
  wire :gclc_4_y_b, width: 8
  wire :gclc_4_g08
  wire :gclc_4_t08
  wire :gclc_5_x_b, width: 8
  wire :gclc_5_y_b, width: 8
  wire :gclc_5_g08
  wire :gclc_5_t08
  wire :gclc_6_x_b, width: 8
  wire :gclc_6_y_b, width: 8
  wire :gclc_6_g08
  wire :gclc_6_t08
  wire :gclc_7_x_b, width: 8
  wire :gclc_7_y_b, width: 8
  wire :gclc_7_g08
  wire :gc_c64_b, width: 7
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
  wire :fm_6_sum_0, width: 4
  wire :fm_6_sum_1, width: 4
  wire :fm_6_ci_b
  wire :fm_6_sum, width: 4
  wire :kog_x_b, width: 12
  wire :kog_y_b, width: 12
  wire :kog_sum, width: 12
  wire :kog_sum_arr, width: 6
  wire :sum_non_erat_b_0_y, width: 52
  wire :sum_non_erat_0_y, width: 52
  wire :sum_erat_b_0_y, width: 32
  wire :sum_erat_b_0_a, width: 32
  wire :sum_erat_b_0_b, width: 32
  wire :sum_erat_b_32_y, width: 20
  wire :sum_erat_b_32_a, width: 20
  wire :sum_erat_0_y, width: 52
  wire :sum_arr_lv1_1_b_52_y, width: 6
  wire :sum_arr_dir01_52_y, width: 6
  wire :sum_arr_dir45_52_y, width: 6
  wire :sum_arr_lv1_0_b_52_y, width: 6
  wire :sum_arr_dir23_52_y, width: 6
  wire :sum_arr_dir67_52_y, width: 6

  instance :x_b_0, TriInv359
  port [:x_b_0, :y] => :x_b_0_y
  port :x => [:x_b_0, :a]

  instance :y_b_0, TriInv359
  port [:y_b_0, :y] => :y_b_0_y
  port :y => [:y_b_0, :a]

  instance :loc_0, LqAgenLoca
  port :loc_0_x_b => [:loc_0, :x_b]
  port :loc_0_y_b => [:loc_0, :y_b]
  port [:loc_0, :sum_0] => :loc_0_sum_0
  port [:loc_0, :sum_1] => :loc_0_sum_1

  instance :loc_1, LqAgenLoca
  port :loc_1_x_b => [:loc_1, :x_b]
  port :loc_1_y_b => [:loc_1, :y_b]
  port [:loc_1, :sum_0] => :loc_1_sum_0
  port [:loc_1, :sum_1] => :loc_1_sum_1

  instance :loc_2, LqAgenLoca
  port :loc_2_x_b => [:loc_2, :x_b]
  port :loc_2_y_b => [:loc_2, :y_b]
  port [:loc_2, :sum_0] => :loc_2_sum_0
  port [:loc_2, :sum_1] => :loc_2_sum_1

  instance :loc_3, LqAgenLoca
  port :loc_3_x_b => [:loc_3, :x_b]
  port :loc_3_y_b => [:loc_3, :y_b]
  port [:loc_3, :sum_0] => :loc_3_sum_0
  port [:loc_3, :sum_1] => :loc_3_sum_1

  instance :loc_4, LqAgenLoca
  port :loc_4_x_b => [:loc_4, :x_b]
  port :loc_4_y_b => [:loc_4, :y_b]
  port [:loc_4, :sum_0] => :loc_4_sum_0
  port [:loc_4, :sum_1] => :loc_4_sum_1

  instance :loc_5, LqAgenLoca
  port :loc_5_x_b => [:loc_5, :x_b]
  port :loc_5_y_b => [:loc_5, :y_b]
  port [:loc_5, :sum_0] => :loc_5_sum_0
  port [:loc_5, :sum_1] => :loc_5_sum_1

  instance :loc_6, LqAgenLocae
  port :loc_6_x_b => [:loc_6, :x_b]
  port :loc_6_y_b => [:loc_6, :y_b]
  port [:loc_6, :sum_0] => :loc_6_sum_0
  port [:loc_6, :sum_1] => :loc_6_sum_1

  instance :gclc_1, LqAgenGlbloc
  port :gclc_1_x_b => [:gclc_1, :x_b]
  port :gclc_1_y_b => [:gclc_1, :y_b]
  port [:gclc_1, :g08] => :gclc_1_g08
  port [:gclc_1, :t08] => :gclc_1_t08

  instance :gclc_2, LqAgenGlbloc
  port :gclc_2_x_b => [:gclc_2, :x_b]
  port :gclc_2_y_b => [:gclc_2, :y_b]
  port [:gclc_2, :g08] => :gclc_2_g08
  port [:gclc_2, :t08] => :gclc_2_t08

  instance :gclc_3, LqAgenGlbloc
  port :gclc_3_x_b => [:gclc_3, :x_b]
  port :gclc_3_y_b => [:gclc_3, :y_b]
  port [:gclc_3, :g08] => :gclc_3_g08
  port [:gclc_3, :t08] => :gclc_3_t08

  instance :gclc_4, LqAgenGlbloc
  port :gclc_4_x_b => [:gclc_4, :x_b]
  port :gclc_4_y_b => [:gclc_4, :y_b]
  port [:gclc_4, :g08] => :gclc_4_g08
  port [:gclc_4, :t08] => :gclc_4_t08

  instance :gclc_5, LqAgenGlbloc
  port :gclc_5_x_b => [:gclc_5, :x_b]
  port :gclc_5_y_b => [:gclc_5, :y_b]
  port [:gclc_5, :g08] => :gclc_5_g08
  port [:gclc_5, :t08] => :gclc_5_t08

  instance :gclc_6, LqAgenGlbloc
  port :gclc_6_x_b => [:gclc_6, :x_b]
  port :gclc_6_y_b => [:gclc_6, :y_b]
  port [:gclc_6, :g08] => :gclc_6_g08
  port [:gclc_6, :t08] => :gclc_6_t08

  instance :gclc_7, LqAgenGlblocLsb
  port :gclc_7_x_b => [:gclc_7, :x_b]
  port :gclc_7_y_b => [:gclc_7, :y_b]
  port [:gclc_7, :g08] => :gclc_7_g08

  instance :gc, LqAgenGlbglb
  port :g08 => [:gc, :g08]
  port :t08 => [:gc, :t08]
  port [:gc, :c64_b] => :gc_c64_b

  instance :fm_0, LqAgenCsmux
  port :fm_0_sum_0 => [:fm_0, :sum_0]
  port :fm_0_sum_1 => [:fm_0, :sum_1]
  port :fm_0_ci_b => [:fm_0, :ci_b]
  port [:fm_0, :sum] => :fm_0_sum

  instance :fm_1, LqAgenCsmux
  port :fm_1_sum_0 => [:fm_1, :sum_0]
  port :fm_1_sum_1 => [:fm_1, :sum_1]
  port :fm_1_ci_b => [:fm_1, :ci_b]
  port [:fm_1, :sum] => :fm_1_sum

  instance :fm_2, LqAgenCsmux
  port :fm_2_sum_0 => [:fm_2, :sum_0]
  port :fm_2_sum_1 => [:fm_2, :sum_1]
  port :fm_2_ci_b => [:fm_2, :ci_b]
  port [:fm_2, :sum] => :fm_2_sum

  instance :fm_3, LqAgenCsmux
  port :fm_3_sum_0 => [:fm_3, :sum_0]
  port :fm_3_sum_1 => [:fm_3, :sum_1]
  port :fm_3_ci_b => [:fm_3, :ci_b]
  port [:fm_3, :sum] => :fm_3_sum

  instance :fm_4, LqAgenCsmux
  port :fm_4_sum_0 => [:fm_4, :sum_0]
  port :fm_4_sum_1 => [:fm_4, :sum_1]
  port :fm_4_ci_b => [:fm_4, :ci_b]
  port [:fm_4, :sum] => :fm_4_sum

  instance :fm_5, LqAgenCsmux
  port :fm_5_sum_0 => [:fm_5, :sum_0]
  port :fm_5_sum_1 => [:fm_5, :sum_1]
  port :fm_5_ci_b => [:fm_5, :ci_b]
  port [:fm_5, :sum] => :fm_5_sum

  instance :fm_6, LqAgenCsmuxe
  port :fm_6_sum_0 => [:fm_6, :sum_0]
  port :fm_6_sum_1 => [:fm_6, :sum_1]
  port :fm_6_ci_b => [:fm_6, :ci_b]
  port [:fm_6, :sum] => :fm_6_sum

  instance :kog, LqAgenLo
  port :kog_x_b => [:kog, :x_b]
  port :kog_y_b => [:kog, :y_b]
  port [:kog, :sum] => :kog_sum
  port [:kog, :sum_arr] => :kog_sum_arr
  port :dir_ig_57_b => [:kog, :dir_ig_57_b]

  instance :sum_non_erat_b_0, TriInv360
  port [:sum_non_erat_b_0, :y] => :sum_non_erat_b_0_y
  port :sum_int => [:sum_non_erat_b_0, :a]

  instance :sum_non_erat_0, TriInv360
  port [:sum_non_erat_0, :y] => :sum_non_erat_0_y
  port :sum_non_erat_b => [:sum_non_erat_0, :a]

  instance :sum_erat_b_0, TriNand2361
  port [:sum_erat_b_0, :y] => :sum_erat_b_0_y
  port :sum_erat_b_0_a => [:sum_erat_b_0, :a]
  port :sum_erat_b_0_b => [:sum_erat_b_0, :b]

  instance :sum_erat_b_32, TriInv362
  port [:sum_erat_b_32, :y] => :sum_erat_b_32_y
  port :sum_erat_b_32_a => [:sum_erat_b_32, :a]

  instance :sum_erat_0, TriInv360
  port [:sum_erat_0, :y] => :sum_erat_0_y
  port :sum_erat_b => [:sum_erat_0, :a]

  instance :sum_arr_lv1_1_b_52, TriInv363
  port [:sum_arr_lv1_1_b_52, :y] => :sum_arr_lv1_1_b_52_y
  port :sum_arr => [:sum_arr_lv1_1_b_52, :a]

  instance :sum_arr_dir01_52, TriInv363
  port [:sum_arr_dir01_52, :y] => :sum_arr_dir01_52_y
  port :sum_arr_lv1_1_b => [:sum_arr_dir01_52, :a]

  instance :sum_arr_dir45_52, TriInv363
  port [:sum_arr_dir45_52, :y] => :sum_arr_dir45_52_y
  port :sum_arr_lv1_1_b => [:sum_arr_dir45_52, :a]

  instance :sum_arr_lv1_0_b_52, TriInv363
  port [:sum_arr_lv1_0_b_52, :y] => :sum_arr_lv1_0_b_52_y
  port :sum_arr => [:sum_arr_lv1_0_b_52, :a]

  instance :sum_arr_dir23_52, TriInv363
  port [:sum_arr_dir23_52, :y] => :sum_arr_dir23_52_y
  port :sum_arr_lv1_0_b => [:sum_arr_dir23_52, :a]

  instance :sum_arr_dir67_52, TriInv363
  port [:sum_arr_dir67_52, :y] => :sum_arr_dir67_52_y
  port :sum_arr_lv1_0_b => [:sum_arr_dir67_52, :a]

  behavior do
    addr_sel_64 <= mode64
    sum <= sum_erat
    ary_write_act_01 <= (rel4_dir_wr_val & (way[7] | way[6]))
    ary_write_act_23 <= (rel4_dir_wr_val & (way[5] | way[4]))
    ary_write_act_45 <= (rel4_dir_wr_val & (way[3] | way[2]))
    ary_write_act_67 <= (rel4_dir_wr_val & (way[1] | way[0]))
    x_b <= x_b_0_y
    y_b <= y_b_0_y
    loc_0_x_b <= x_b[63..56]
    loc_0_y_b <= y_b[63..56]
    loc_1_x_b <= x_b[55..48]
    loc_1_y_b <= y_b[55..48]
    loc_2_x_b <= x_b[47..40]
    loc_2_y_b <= y_b[47..40]
    loc_3_x_b <= x_b[39..32]
    loc_3_y_b <= y_b[39..32]
    loc_4_x_b <= x_b[31..24]
    loc_4_y_b <= y_b[31..24]
    loc_5_x_b <= x_b[23..16]
    loc_5_y_b <= y_b[23..16]
    loc_6_x_b <= x_b[15..8]
    loc_6_y_b <= y_b[15..8]
    gclc_1_x_b <= x_b[55..48]
    gclc_1_y_b <= y_b[55..48]
    gclc_2_x_b <= x_b[47..40]
    gclc_2_y_b <= y_b[47..40]
    gclc_3_x_b <= x_b[39..32]
    gclc_3_y_b <= y_b[39..32]
    gclc_4_x_b <= x_b[31..24]
    gclc_4_y_b <= y_b[31..24]
    gclc_5_x_b <= x_b[23..16]
    gclc_5_y_b <= y_b[23..16]
    gclc_6_x_b <= x_b[15..8]
    gclc_6_y_b <= y_b[15..8]
    gclc_7_x_b <= x_b[7..0]
    gclc_7_y_b <= y_b[7..0]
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
    kog_x_b <= x_b[11..0]
    kog_y_b <= y_b[11..0]
    sum_arr <= kog_sum_arr
    sum_non_erat_b <= sum_non_erat_b_0_y
    sum_erat_b_0_a <= cat(fm_0_sum, fm_1_sum, fm_2_sum, fm_3_sum)
    sum_erat_b_0_b <= addr_sel_64.replicate(32)
    sum_erat_b_32_a <= cat(fm_4_sum, fm_5_sum, fm_6_sum)
    sum_erat <= sum_erat_0_y
    sum_arr_lv1_1_b <= sum_arr_lv1_1_b_52_y
    sum_arr_dir01 <= sum_arr_dir01_52_y
    sum_arr_dir45 <= sum_arr_dir45_52_y
    sum_arr_lv1_0_b <= sum_arr_lv1_0_b_52_y
    sum_arr_dir23 <= sum_arr_dir23_52_y
    sum_arr_dir67 <= sum_arr_dir67_52_y
    sum_0 <= cat(loc_0_sum_0, loc_1_sum_0, loc_2_sum_0, loc_3_sum_0, loc_4_sum_0, loc_5_sum_0, loc_6_sum_0)
    sum_1 <= cat(loc_0_sum_1, loc_1_sum_1, loc_2_sum_1, loc_3_sum_1, loc_4_sum_1, loc_5_sum_1, loc_6_sum_1)
    g08 <= cat(gclc_1_g08, gclc_2_g08, gclc_3_g08, gclc_4_g08, gclc_5_g08, gclc_6_g08, gclc_7_g08)
    t08 <= cat(gclc_1_t08, gclc_2_t08, gclc_3_t08, gclc_4_t08, gclc_5_t08, gclc_6_t08)
    sum_int <= cat(fm_0_sum, fm_1_sum, fm_2_sum, fm_3_sum, fm_4_sum, fm_5_sum, fm_6_sum)
    sum_non_erat <= cat(sum_non_erat_0_y, kog_sum)
    sum_erat_b <= cat(sum_erat_b_0_y, sum_erat_b_32_y)
  end
end
