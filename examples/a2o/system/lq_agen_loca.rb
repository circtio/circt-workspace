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

# dev/verilog/work/lq_agen_loca.v:36 (fixed configuration)
class LqAgenLoca < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_agen_loca"
  end

  input :x_b, width: 8
  input :y_b, width: 8
  output :sum_0, width: 8
  output :sum_1, width: 8

  wire :h01, width: 8
  wire :h01_b, width: 8
  wire :x, width: 8
  wire :y, width: 8
  wire :g01_b, width: 7
  wire :t01_b, width: 7
  wire :p01, width: 8
  wire :p01_b, width: 8
  wire :g08_b, width: 7
  wire :g08, width: 7
  wire :g04_b, width: 7
  wire :g02, width: 7
  wire :t02, width: 7
  wire :t04_b, width: 7
  wire :t08, width: 7
  wire :t08_b, width: 7
  wire :x_0_y, width: 8
  wire :y_0_y, width: 8
  wire :g01_b_1_y, width: 7
  wire :g01_b_1_a, width: 7
  wire :g01_b_1_b, width: 7
  wire :t01_b_1_y, width: 7
  wire :t01_b_1_a, width: 7
  wire :t01_b_1_b, width: 7
  wire :p01_b_0_y, width: 8
  wire :p01_0_y, width: 8
  wire :h01_0_y, width: 8
  wire :h01_b_0_y, width: 8
  wire :g02_1_y, width: 6
  wire :g02_1_a0, width: 6
  wire :g02_1_a1, width: 6
  wire :g02_1_b0, width: 6
  wire :g02_7_y
  wire :g02_7_a
  wire :t02_1_y, width: 5
  wire :t02_1_a, width: 5
  wire :t02_1_b, width: 5
  wire :t02_6_y
  wire :t02_6_a0
  wire :t02_6_a1
  wire :t02_6_b0
  wire :t02_7_y
  wire :t02_7_a
  wire :g04_b_1_y, width: 5
  wire :g04_b_1_a0, width: 5
  wire :g04_b_1_a1, width: 5
  wire :g04_b_1_b0, width: 5
  wire :g04_b_6_y, width: 2
  wire :g04_b_6_a, width: 2
  wire :t04_b_1_y, width: 3
  wire :t04_b_1_a, width: 3
  wire :t04_b_1_b, width: 3
  wire :t04_b_4_y, width: 2
  wire :t04_b_4_a0, width: 2
  wire :t04_b_4_a1, width: 2
  wire :t04_b_4_b0, width: 2
  wire :t04_b_6_y, width: 2
  wire :t04_b_6_a, width: 2
  wire :g08_1_y, width: 3
  wire :g08_1_a0, width: 3
  wire :g08_1_a1, width: 3
  wire :g08_1_b0, width: 3
  wire :g08_4_y, width: 4
  wire :g08_4_a, width: 4
  wire :t08_1_y, width: 3
  wire :t08_1_a0, width: 3
  wire :t08_1_a1, width: 3
  wire :t08_1_b0, width: 3
  wire :t08_4_y, width: 4
  wire :t08_4_a, width: 4
  wire :g08_b_1_y, width: 7
  wire :t08_b_1_y, width: 7
  wire :sum_0_0_y, width: 7
  wire :sum_0_0_a0, width: 7
  wire :sum_0_0_b0, width: 7
  wire :sum_0_7_y
  wire :sum_0_7_a
  wire :sum_1_0_y, width: 7
  wire :sum_1_0_a0, width: 7
  wire :sum_1_0_b0, width: 7
  wire :sum_1_7_y
  wire :sum_1_7_a

  instance :x_0, TriInv452
  port [:x_0, :y] => :x_0_y
  port :x_b => [:x_0, :a]

  instance :y_0, TriInv452
  port [:y_0, :y] => :y_0_y
  port :y_b => [:y_0, :a]

  instance :g01_b_1, TriNand2453
  port [:g01_b_1, :y] => :g01_b_1_y
  port :g01_b_1_a => [:g01_b_1, :a]
  port :g01_b_1_b => [:g01_b_1, :b]

  instance :t01_b_1, TriNor2454
  port [:t01_b_1, :y] => :t01_b_1_y
  port :t01_b_1_a => [:t01_b_1, :a]
  port :t01_b_1_b => [:t01_b_1, :b]

  instance :p01_b_0, TriXnor2
  port [:p01_b_0, :y] => :p01_b_0_y
  port :x => [:p01_b_0, :a]
  port :y => [:p01_b_0, :b]

  instance :p01_0, TriInv452
  port [:p01_0, :y] => :p01_0_y
  port :p01_b => [:p01_0, :a]

  instance :h01_0, TriInv452
  port [:h01_0, :y] => :h01_0_y
  port :p01_b => [:h01_0, :a]

  instance :h01_b_0, TriInv452
  port [:h01_b_0, :y] => :h01_b_0_y
  port :p01 => [:h01_b_0, :a]

  instance :g02_1, TriOai21
  port [:g02_1, :y] => :g02_1_y
  port :g02_1_a0 => [:g02_1, :a0]
  port :g02_1_a1 => [:g02_1, :a1]
  port :g02_1_b0 => [:g02_1, :b0]

  instance :g02_7, TriInv
  port [:g02_7, :y] => :g02_7_y
  port :g02_7_a => [:g02_7, :a]

  instance :t02_1, TriNor2455
  port [:t02_1, :y] => :t02_1_y
  port :t02_1_a => [:t02_1, :a]
  port :t02_1_b => [:t02_1, :b]

  instance :t02_6, TriOai21456
  port [:t02_6, :y] => :t02_6_y
  port :t02_6_a0 => [:t02_6, :a0]
  port :t02_6_a1 => [:t02_6, :a1]
  port :t02_6_b0 => [:t02_6, :b0]

  instance :t02_7, TriInv
  port [:t02_7, :y] => :t02_7_y
  port :t02_7_a => [:t02_7, :a]

  instance :g04_b_1, TriAoi21
  port [:g04_b_1, :y] => :g04_b_1_y
  port :g04_b_1_a0 => [:g04_b_1, :a0]
  port :g04_b_1_a1 => [:g04_b_1, :a1]
  port :g04_b_1_b0 => [:g04_b_1, :b0]

  instance :g04_b_6, TriInv457
  port [:g04_b_6, :y] => :g04_b_6_y
  port :g04_b_6_a => [:g04_b_6, :a]

  instance :t04_b_1, TriNand2458
  port [:t04_b_1, :y] => :t04_b_1_y
  port :t04_b_1_a => [:t04_b_1, :a]
  port :t04_b_1_b => [:t04_b_1, :b]

  instance :t04_b_4, TriAoi21459
  port [:t04_b_4, :y] => :t04_b_4_y
  port :t04_b_4_a0 => [:t04_b_4, :a0]
  port :t04_b_4_a1 => [:t04_b_4, :a1]
  port :t04_b_4_b0 => [:t04_b_4, :b0]

  instance :t04_b_6, TriInv457
  port [:t04_b_6, :y] => :t04_b_6_y
  port :t04_b_6_a => [:t04_b_6, :a]

  instance :g08_1, TriOai21460
  port [:g08_1, :y] => :g08_1_y
  port :g08_1_a0 => [:g08_1, :a0]
  port :g08_1_a1 => [:g08_1, :a1]
  port :g08_1_b0 => [:g08_1, :b0]

  instance :g08_4, TriInv367
  port [:g08_4, :y] => :g08_4_y
  port :g08_4_a => [:g08_4, :a]

  instance :t08_1, TriOai21460
  port [:t08_1, :y] => :t08_1_y
  port :t08_1_a0 => [:t08_1, :a0]
  port :t08_1_a1 => [:t08_1, :a1]
  port :t08_1_b0 => [:t08_1, :b0]

  instance :t08_4, TriInv367
  port [:t08_4, :y] => :t08_4_y
  port :t08_4_a => [:t08_4, :a]

  instance :g08_b_1, TriInv198
  port [:g08_b_1, :y] => :g08_b_1_y
  port :g08 => [:g08_b_1, :a]

  instance :t08_b_1, TriInv198
  port [:t08_b_1, :y] => :t08_b_1_y
  port :t08 => [:t08_b_1, :a]

  instance :sum_0_0, TriAoi22461
  port [:sum_0_0, :y] => :sum_0_0_y
  port :sum_0_0_a0 => [:sum_0_0, :a0]
  port :g08 => [:sum_0_0, :a1]
  port :sum_0_0_b0 => [:sum_0_0, :b0]
  port :g08_b => [:sum_0_0, :b1]

  instance :sum_0_7, TriInv
  port [:sum_0_7, :y] => :sum_0_7_y
  port :sum_0_7_a => [:sum_0_7, :a]

  instance :sum_1_0, TriAoi22461
  port [:sum_1_0, :y] => :sum_1_0_y
  port :sum_1_0_a0 => [:sum_1_0, :a0]
  port :t08 => [:sum_1_0, :a1]
  port :sum_1_0_b0 => [:sum_1_0, :b0]
  port :t08_b => [:sum_1_0, :b1]

  instance :sum_1_7, TriInv
  port [:sum_1_7, :y] => :sum_1_7_y
  port :sum_1_7_a => [:sum_1_7, :a]

  behavior do
    x <= x_0_y
    y <= y_0_y
    g01_b <= g01_b_1_y
    g01_b_1_a <= x[6..0]
    g01_b_1_b <= y[6..0]
    t01_b <= t01_b_1_y
    t01_b_1_a <= x[6..0]
    t01_b_1_b <= y[6..0]
    p01_b <= p01_b_0_y
    p01 <= p01_0_y
    h01 <= h01_0_y
    h01_b <= h01_b_0_y
    g02_1_a0 <= t01_b[6..1]
    g02_1_a1 <= g01_b[5..0]
    g02_1_b0 <= g01_b[6..1]
    g02_7_a <= g01_b[0]
    t02_1_a <= t01_b[6..2]
    t02_1_b <= t01_b[5..1]
    t02_6_a0 <= t01_b[1]
    t02_6_a1 <= t01_b[0]
    t02_6_b0 <= g01_b[1]
    t02_7_a <= t01_b[0]
    g04_b_1_a0 <= t02_1_y
    g04_b_1_a1 <= cat(g02_1_y[3..0], g02_7_y)
    g04_b_1_b0 <= g02_1_y[5..1]
    g04_b_6_a <= cat(g02_1_y[0], g02_7_y)
    t04_b_1_a <= t02_1_y[4..2]
    t04_b_1_b <= t02_1_y[2..0]
    t04_b_4_a0 <= t02_1_y[1..0]
    t04_b_4_a1 <= cat(t02_6_y, t02_7_y)
    t04_b_4_b0 <= g02_1_y[2..1]
    t04_b_6_a <= cat(t02_6_y, t02_7_y)
    g08_1_a0 <= t04_b_1_y
    g08_1_a1 <= cat(g04_b_1_y[0], g04_b_6_y)
    g08_1_b0 <= g04_b_1_y[4..2]
    g08_4_a <= cat(g04_b_1_y[1..0], g04_b_6_y)
    t08_1_a0 <= t04_b_1_y
    t08_1_a1 <= cat(t04_b_4_y[0], t04_b_6_y)
    t08_1_b0 <= g04_b_1_y[4..2]
    t08_4_a <= cat(t04_b_4_y, t04_b_6_y)
    g08_b <= g08_b_1_y
    t08_b <= t08_b_1_y
    sum_0_0_a0 <= h01[7..1]
    sum_0_0_b0 <= h01_b[7..1]
    sum_0_7_a <= h01_b[0]
    sum_1_0_a0 <= h01[7..1]
    sum_1_0_b0 <= h01_b[7..1]
    sum_1_7_a <= h01[0]
    g02 <= cat(g02_1_y, g02_7_y)
    t02 <= cat(t02_1_y, t02_6_y, t02_7_y)
    g04_b <= cat(g04_b_1_y, g04_b_6_y)
    t04_b <= cat(t04_b_1_y, t04_b_4_y, t04_b_6_y)
    g08 <= cat(g08_1_y, g08_4_y)
    t08 <= cat(t08_1_y, t08_4_y)
    sum_0 <= cat(sum_0_0_y, sum_0_7_y)
    sum_1 <= cat(sum_1_0_y, sum_1_7_y)
  end
end
