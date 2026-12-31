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
# // input phase is importent
# // (change X (B) by switching xor/xnor )

# dev/verilog/work/lq_agen_lo.v:36 (fixed configuration)
class LqAgenLo < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_agen_lo"
  end

  input :x_b, width: 12
  input :y_b, width: 12
  output :sum, width: 12
  output :sum_arr, width: 6
  input :dir_ig_57_b

  wire :p01_b, width: 12
  wire :p01, width: 12
  wire :g01, width: 11
  wire :t01, width: 10
  wire :sum_x, width: 12
  wire :sum_b, width: 12
  wire :sum_x_11_b
  wire :g12_x_b, width: 11
  wire :g02_b, width: 11
  wire :g04, width: 11
  wire :c, width: 11
  wire :g12_y_b, width: 7
  wire :g12_z_b, width: 3
  wire :t02_b, width: 9
  wire :t04, width: 7
  wire :g01_1_y, width: 11
  wire :g01_1_a, width: 11
  wire :g01_1_b, width: 11
  wire :t01_1_y, width: 10
  wire :t01_1_a, width: 10
  wire :t01_1_b, width: 10
  wire :p01_b_1_y, width: 12
  wire :p01_0_y, width: 12
  wire :sum_x_0_y, width: 11
  wire :sum_x_0_a, width: 11
  wire :sum_x_11_b_11_a
  wire :sum_x_11_y
  wire :sum_b_0_y, width: 12
  wire :sum_0_y, width: 12
  wire :sum_arr_0_y, width: 5
  wire :sum_arr_0_a, width: 5
  wire :sum_arr_5_y
  wire :sum_arr_5_a
  wire :g02_b_1_y, width: 10
  wire :g02_b_1_a1, width: 10
  wire :g02_b_1_b0, width: 10
  wire :g02_b_11_y
  wire :g02_b_11_a
  wire :t02_b_1_y, width: 9
  wire :t02_b_1_a, width: 9
  wire :t02_b_1_b, width: 9
  wire :g04_1_y, width: 9
  wire :g04_1_a1, width: 9
  wire :g04_1_b0, width: 9
  wire :g04_10_y, width: 2
  wire :g04_10_a, width: 2
  wire :t04_1_y, width: 7
  wire :t04_1_a, width: 7
  wire :t04_1_b, width: 7
  wire :g12_x_b_1_y
  wire :g12_x_b_1_a
  wire :g12_y_b_1_y
  wire :g12_y_b_1_a
  wire :g12_y_b_1_b
  wire :g12_z_b_1_y
  wire :g12_z_b_1_a
  wire :g12_z_b_1_b
  wire :g12_z_b_1_c
  wire :c_1_y
  wire :c_1_a
  wire :c_1_b
  wire :c_1_c
  wire :g12_x_b_2_y
  wire :g12_x_b_2_a
  wire :g12_y_b_2_y
  wire :g12_y_b_2_a
  wire :g12_y_b_2_b
  wire :g12_z_b_2_y
  wire :g12_z_b_2_a
  wire :g12_z_b_2_b
  wire :g12_z_b_2_c
  wire :c_2_y
  wire :c_2_a
  wire :c_2_b
  wire :c_2_c
  wire :g12_x_b_3_y
  wire :g12_x_b_3_a
  wire :g12_y_b_3_y
  wire :g12_y_b_3_a
  wire :g12_y_b_3_b
  wire :g12_z_b_3_y
  wire :g12_z_b_3_a
  wire :g12_z_b_3_b
  wire :g12_z_b_3_c
  wire :c_3_y
  wire :c_3_a
  wire :c_3_b
  wire :c_3_c
  wire :g12_x_b_4_y
  wire :g12_x_b_4_a
  wire :g12_y_b_4_y
  wire :g12_y_b_4_a
  wire :g12_y_b_4_b
  wire :c_4_y
  wire :c_4_a
  wire :c_4_b
  wire :g12_x_b_5_y
  wire :g12_x_b_5_a
  wire :g12_y_b_5_y
  wire :g12_y_b_5_a
  wire :g12_y_b_5_b
  wire :c_5_y
  wire :c_5_a
  wire :c_5_b
  wire :g12_x_b_6_y
  wire :g12_x_b_6_a
  wire :g12_y_b_6_y
  wire :g12_y_b_6_a
  wire :g12_y_b_6_b
  wire :c_6_y
  wire :c_6_a
  wire :c_6_b
  wire :g12_x_b_7_y
  wire :g12_x_b_7_a
  wire :g12_y_b_7_y
  wire :g12_y_b_7_a
  wire :g12_y_b_7_b
  wire :c_7_y
  wire :c_7_a
  wire :c_7_b
  wire :g12_x_b_8_y
  wire :g12_x_b_8_a
  wire :c_8_y
  wire :c_8_a
  wire :g12_x_b_9_y
  wire :g12_x_b_9_a
  wire :c_9_y
  wire :c_9_a
  wire :g12_x_b_10_y
  wire :g12_x_b_10_a
  wire :c_10_y
  wire :c_10_a
  wire :g12_x_b_11_y
  wire :g12_x_b_11_a
  wire :c_11_y
  wire :c_11_a

  instance :g01_1, TriNor2467
  port [:g01_1, :y] => :g01_1_y
  port :g01_1_a => [:g01_1, :a]
  port :g01_1_b => [:g01_1, :b]

  instance :t01_1, TriNand2468
  port [:t01_1, :y] => :t01_1_y
  port :t01_1_a => [:t01_1, :a]
  port :t01_1_b => [:t01_1, :b]

  instance :p01_b_1, TriXnor2469
  port [:p01_b_1, :y] => :p01_b_1_y
  port :x_b => [:p01_b_1, :a]
  port :y_b => [:p01_b_1, :b]

  instance :p01_0, TriInv470
  port [:p01_0, :y] => :p01_0_y
  port :p01_b => [:p01_0, :a]

  instance :sum_x_0, TriXor2471
  port [:sum_x_0, :y] => :sum_x_0_y
  port :sum_x_0_a => [:sum_x_0, :a]
  port :c => [:sum_x_0, :b]

  instance :sum_x_11_b_11, TriInv
  port [:sum_x_11_b_11, :y] => :sum_x_11_b
  port :sum_x_11_b_11_a => [:sum_x_11_b_11, :a]

  instance :sum_x_11, TriInv
  port [:sum_x_11, :y] => :sum_x_11_y
  port :sum_x_11_b => [:sum_x_11, :a]

  instance :sum_b_0, TriInv470
  port [:sum_b_0, :y] => :sum_b_0_y
  port :sum_x => [:sum_b_0, :a]

  instance :sum_0, TriInv470
  port [:sum_0, :y] => :sum_0_y
  port :sum_b => [:sum_0, :a]

  instance :sum_arr_0, TriInv472
  port [:sum_arr_0, :y] => :sum_arr_0_y
  port :sum_arr_0_a => [:sum_arr_0, :a]

  instance :sum_arr_5, TriNand2
  port [:sum_arr_5, :y] => :sum_arr_5_y
  port :sum_arr_5_a => [:sum_arr_5, :a]
  port :dir_ig_57_b => [:sum_arr_5, :b]

  instance :g02_b_1, TriAoi21473
  port [:g02_b_1, :y] => :g02_b_1_y
  port :t01 => [:g02_b_1, :a0]
  port :g02_b_1_a1 => [:g02_b_1, :a1]
  port :g02_b_1_b0 => [:g02_b_1, :b0]

  instance :g02_b_11, TriInv
  port [:g02_b_11, :y] => :g02_b_11_y
  port :g02_b_11_a => [:g02_b_11, :a]

  instance :t02_b_1, TriNand2474
  port [:t02_b_1, :y] => :t02_b_1_y
  port :t02_b_1_a => [:t02_b_1, :a]
  port :t02_b_1_b => [:t02_b_1, :b]

  instance :g04_1, TriOai21475
  port [:g04_1, :y] => :g04_1_y
  port :t02_b => [:g04_1, :a0]
  port :g04_1_a1 => [:g04_1, :a1]
  port :g04_1_b0 => [:g04_1, :b0]

  instance :g04_10, TriInv457
  port [:g04_10, :y] => :g04_10_y
  port :g04_10_a => [:g04_10, :a]

  instance :t04_1, TriNor2454
  port [:t04_1, :y] => :t04_1_y
  port :t04_1_a => [:t04_1, :a]
  port :t04_1_b => [:t04_1, :b]

  instance :g12_x_b_1, TriInv
  port [:g12_x_b_1, :y] => :g12_x_b_1_y
  port :g12_x_b_1_a => [:g12_x_b_1, :a]

  instance :g12_y_b_1, TriNand2
  port [:g12_y_b_1, :y] => :g12_y_b_1_y
  port :g12_y_b_1_a => [:g12_y_b_1, :a]
  port :g12_y_b_1_b => [:g12_y_b_1, :b]

  instance :g12_z_b_1, TriNand3
  port [:g12_z_b_1, :y] => :g12_z_b_1_y
  port :g12_z_b_1_a => [:g12_z_b_1, :a]
  port :g12_z_b_1_b => [:g12_z_b_1, :b]
  port :g12_z_b_1_c => [:g12_z_b_1, :c]

  instance :c_1, TriNand3
  port [:c_1, :y] => :c_1_y
  port :c_1_a => [:c_1, :a]
  port :c_1_b => [:c_1, :b]
  port :c_1_c => [:c_1, :c]

  instance :g12_x_b_2, TriInv
  port [:g12_x_b_2, :y] => :g12_x_b_2_y
  port :g12_x_b_2_a => [:g12_x_b_2, :a]

  instance :g12_y_b_2, TriNand2
  port [:g12_y_b_2, :y] => :g12_y_b_2_y
  port :g12_y_b_2_a => [:g12_y_b_2, :a]
  port :g12_y_b_2_b => [:g12_y_b_2, :b]

  instance :g12_z_b_2, TriNand3
  port [:g12_z_b_2, :y] => :g12_z_b_2_y
  port :g12_z_b_2_a => [:g12_z_b_2, :a]
  port :g12_z_b_2_b => [:g12_z_b_2, :b]
  port :g12_z_b_2_c => [:g12_z_b_2, :c]

  instance :c_2, TriNand3
  port [:c_2, :y] => :c_2_y
  port :c_2_a => [:c_2, :a]
  port :c_2_b => [:c_2, :b]
  port :c_2_c => [:c_2, :c]

  instance :g12_x_b_3, TriInv
  port [:g12_x_b_3, :y] => :g12_x_b_3_y
  port :g12_x_b_3_a => [:g12_x_b_3, :a]

  instance :g12_y_b_3, TriNand2
  port [:g12_y_b_3, :y] => :g12_y_b_3_y
  port :g12_y_b_3_a => [:g12_y_b_3, :a]
  port :g12_y_b_3_b => [:g12_y_b_3, :b]

  instance :g12_z_b_3, TriNand3
  port [:g12_z_b_3, :y] => :g12_z_b_3_y
  port :g12_z_b_3_a => [:g12_z_b_3, :a]
  port :g12_z_b_3_b => [:g12_z_b_3, :b]
  port :g12_z_b_3_c => [:g12_z_b_3, :c]

  instance :c_3, TriNand3
  port [:c_3, :y] => :c_3_y
  port :c_3_a => [:c_3, :a]
  port :c_3_b => [:c_3, :b]
  port :c_3_c => [:c_3, :c]

  instance :g12_x_b_4, TriInv
  port [:g12_x_b_4, :y] => :g12_x_b_4_y
  port :g12_x_b_4_a => [:g12_x_b_4, :a]

  instance :g12_y_b_4, TriNand2
  port [:g12_y_b_4, :y] => :g12_y_b_4_y
  port :g12_y_b_4_a => [:g12_y_b_4, :a]
  port :g12_y_b_4_b => [:g12_y_b_4, :b]

  instance :c_4, TriNand2
  port [:c_4, :y] => :c_4_y
  port :c_4_a => [:c_4, :a]
  port :c_4_b => [:c_4, :b]

  instance :g12_x_b_5, TriInv
  port [:g12_x_b_5, :y] => :g12_x_b_5_y
  port :g12_x_b_5_a => [:g12_x_b_5, :a]

  instance :g12_y_b_5, TriNand2
  port [:g12_y_b_5, :y] => :g12_y_b_5_y
  port :g12_y_b_5_a => [:g12_y_b_5, :a]
  port :g12_y_b_5_b => [:g12_y_b_5, :b]

  instance :c_5, TriNand2
  port [:c_5, :y] => :c_5_y
  port :c_5_a => [:c_5, :a]
  port :c_5_b => [:c_5, :b]

  instance :g12_x_b_6, TriInv
  port [:g12_x_b_6, :y] => :g12_x_b_6_y
  port :g12_x_b_6_a => [:g12_x_b_6, :a]

  instance :g12_y_b_6, TriNand2
  port [:g12_y_b_6, :y] => :g12_y_b_6_y
  port :g12_y_b_6_a => [:g12_y_b_6, :a]
  port :g12_y_b_6_b => [:g12_y_b_6, :b]

  instance :c_6, TriNand2
  port [:c_6, :y] => :c_6_y
  port :c_6_a => [:c_6, :a]
  port :c_6_b => [:c_6, :b]

  instance :g12_x_b_7, TriInv
  port [:g12_x_b_7, :y] => :g12_x_b_7_y
  port :g12_x_b_7_a => [:g12_x_b_7, :a]

  instance :g12_y_b_7, TriNand2
  port [:g12_y_b_7, :y] => :g12_y_b_7_y
  port :g12_y_b_7_a => [:g12_y_b_7, :a]
  port :g12_y_b_7_b => [:g12_y_b_7, :b]

  instance :c_7, TriNand2
  port [:c_7, :y] => :c_7_y
  port :c_7_a => [:c_7, :a]
  port :c_7_b => [:c_7, :b]

  instance :g12_x_b_8, TriInv
  port [:g12_x_b_8, :y] => :g12_x_b_8_y
  port :g12_x_b_8_a => [:g12_x_b_8, :a]

  instance :c_8, TriInv
  port [:c_8, :y] => :c_8_y
  port :c_8_a => [:c_8, :a]

  instance :g12_x_b_9, TriInv
  port [:g12_x_b_9, :y] => :g12_x_b_9_y
  port :g12_x_b_9_a => [:g12_x_b_9, :a]

  instance :c_9, TriInv
  port [:c_9, :y] => :c_9_y
  port :c_9_a => [:c_9, :a]

  instance :g12_x_b_10, TriInv
  port [:g12_x_b_10, :y] => :g12_x_b_10_y
  port :g12_x_b_10_a => [:g12_x_b_10, :a]

  instance :c_10, TriInv
  port [:c_10, :y] => :c_10_y
  port :c_10_a => [:c_10, :a]

  instance :g12_x_b_11, TriInv
  port [:g12_x_b_11, :y] => :g12_x_b_11_y
  port :g12_x_b_11_a => [:g12_x_b_11, :a]

  instance :c_11, TriInv
  port [:c_11, :y] => :c_11_y
  port :c_11_a => [:c_11, :a]

  behavior do
    g01 <= g01_1_y
    g01_1_a <= x_b[10..0]
    g01_1_b <= y_b[10..0]
    t01 <= t01_1_y
    t01_1_a <= x_b[10..1]
    t01_1_b <= y_b[10..1]
    p01_b <= p01_b_1_y
    p01 <= p01_0_y
    sum_x_0_a <= p01[11..1]
    sum_x_11_b_11_a <= p01[0]
    sum_b <= sum_b_0_y
    sum <= sum_0_y
    sum_arr_0_a <= sum_b[11..7]
    sum_arr_5_a <= sum_b[6]
    g02_b_1_a1 <= g01[9..0]
    g02_b_1_b0 <= g01[10..1]
    g02_b_11_a <= g01[0]
    t02_b <= t02_b_1_y
    t02_b_1_a <= t01[9..1]
    t02_b_1_b <= t01[8..0]
    g04_1_a1 <= cat(g02_b_1_y[7..0], g02_b_11_y)
    g04_1_b0 <= g02_b_1_y[9..1]
    g04_10_a <= cat(g02_b_1_y[0], g02_b_11_y)
    t04 <= t04_1_y
    t04_1_a <= t02_b[8..2]
    t04_1_b <= t02_b[6..0]
    g12_x_b_1_a <= g04_1_y[8]
    g12_y_b_1_a <= t04[6]
    g12_y_b_1_b <= g04_1_y[4]
    g12_z_b_1_a <= t04[6]
    g12_z_b_1_b <= t04[2]
    g12_z_b_1_c <= g04_1_y[0]
    c_1_a <= g12_x_b_1_y
    c_1_b <= g12_y_b_1_y
    c_1_c <= g12_z_b_1_y
    g12_x_b_2_a <= g04_1_y[7]
    g12_y_b_2_a <= t04[5]
    g12_y_b_2_b <= g04_1_y[3]
    g12_z_b_2_a <= t04[5]
    g12_z_b_2_b <= t04[1]
    g12_z_b_2_c <= g04_10_y[1]
    c_2_a <= g12_x_b_2_y
    c_2_b <= g12_y_b_2_y
    c_2_c <= g12_z_b_2_y
    g12_x_b_3_a <= g04_1_y[6]
    g12_y_b_3_a <= t04[4]
    g12_y_b_3_b <= g04_1_y[2]
    g12_z_b_3_a <= t04[4]
    g12_z_b_3_b <= t04[0]
    g12_z_b_3_c <= g04_10_y[0]
    c_3_a <= g12_x_b_3_y
    c_3_b <= g12_y_b_3_y
    c_3_c <= g12_z_b_3_y
    g12_x_b_4_a <= g04_1_y[5]
    g12_y_b_4_a <= t04[3]
    g12_y_b_4_b <= g04_1_y[1]
    c_4_a <= g12_x_b_4_y
    c_4_b <= g12_y_b_4_y
    g12_x_b_5_a <= g04_1_y[4]
    g12_y_b_5_a <= t04[2]
    g12_y_b_5_b <= g04_1_y[0]
    c_5_a <= g12_x_b_5_y
    c_5_b <= g12_y_b_5_y
    g12_x_b_6_a <= g04_1_y[3]
    g12_y_b_6_a <= t04[1]
    g12_y_b_6_b <= g04_10_y[1]
    c_6_a <= g12_x_b_6_y
    c_6_b <= g12_y_b_6_y
    g12_x_b_7_a <= g04_1_y[2]
    g12_y_b_7_a <= t04[0]
    g12_y_b_7_b <= g04_10_y[0]
    c_7_a <= g12_x_b_7_y
    c_7_b <= g12_y_b_7_y
    g12_x_b_8_a <= g04_1_y[1]
    c_8_a <= g12_x_b_8_y
    g12_x_b_9_a <= g04_1_y[0]
    c_9_a <= g12_x_b_9_y
    g12_x_b_10_a <= g04_10_y[1]
    c_10_a <= g12_x_b_10_y
    g12_x_b_11_a <= g04_10_y[0]
    c_11_a <= g12_x_b_11_y
    sum_x <= cat(sum_x_0_y, sum_x_11_y)
    sum_arr <= cat(sum_arr_0_y, sum_arr_5_y)
    g02_b <= cat(g02_b_1_y, g02_b_11_y)
    g04 <= cat(g04_1_y, g04_10_y)
    g12_x_b <= cat(
      g12_x_b_1_y, g12_x_b_2_y, g12_x_b_3_y, g12_x_b_4_y, g12_x_b_5_y, g12_x_b_6_y, g12_x_b_7_y,
      g12_x_b_8_y, g12_x_b_9_y, g12_x_b_10_y, g12_x_b_11_y
    )
    g12_y_b <= cat(g12_y_b_1_y, g12_y_b_2_y, g12_y_b_3_y, g12_y_b_4_y, g12_y_b_5_y, g12_y_b_6_y, g12_y_b_7_y)
    g12_z_b <= cat(g12_z_b_1_y, g12_z_b_2_y, g12_z_b_3_y)
    c <= cat(c_1_y, c_2_y, c_3_y, c_4_y, c_5_y, c_6_y, c_7_y, c_8_y, c_9_y, c_10_y, c_11_y)
  end
end
