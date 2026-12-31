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

# dev/verilog/work/lq_agen_glbloc.v:33 (fixed configuration)
class LqAgenGlbloc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_agen_glbloc"
  end

  input :x_b, width: 8
  input :y_b, width: 8
  output :g08
  output :t08

  wire :g01, width: 8
  wire :t01, width: 8
  wire :g02_b, width: 4
  wire :t02_b, width: 4
  wire :g04, width: 2
  wire :t04, width: 2
  wire :g08_b
  wire :t08_b
  wire :g01_0_y, width: 8
  wire :t01_0_y, width: 8
  wire :g02_b_0_y
  wire :g02_b_0_a0
  wire :g02_b_0_a1
  wire :g02_b_0_b0
  wire :g02_b_1_y
  wire :g02_b_1_a0
  wire :g02_b_1_a1
  wire :g02_b_1_b0
  wire :g02_b_2_y
  wire :g02_b_2_a0
  wire :g02_b_2_a1
  wire :g02_b_2_b0
  wire :g02_b_3_y
  wire :g02_b_3_a0
  wire :g02_b_3_a1
  wire :g02_b_3_b0
  wire :t02_b_0_y
  wire :t02_b_0_a
  wire :t02_b_0_b
  wire :t02_b_1_y
  wire :t02_b_1_a
  wire :t02_b_1_b
  wire :t02_b_2_y
  wire :t02_b_2_a
  wire :t02_b_2_b
  wire :t02_b_3_y
  wire :t02_b_3_a
  wire :t02_b_3_b
  wire :g04_0_y
  wire :g04_0_a0
  wire :g04_0_a1
  wire :g04_0_b0
  wire :g04_1_y
  wire :g04_1_a0
  wire :g04_1_a1
  wire :g04_1_b0
  wire :t04_0_y
  wire :t04_0_a
  wire :t04_0_b
  wire :t04_1_y
  wire :t04_1_a
  wire :t04_1_b
  wire :g08_b_0_a0
  wire :g08_b_0_a1
  wire :g08_b_0_b0
  wire :t08_b_0_a
  wire :t08_b_0_b

  instance :g01_0, TriNor2463
  port [:g01_0, :y] => :g01_0_y
  port :x_b => [:g01_0, :a]
  port :y_b => [:g01_0, :b]

  instance :t01_0, TriNand2370
  port [:t01_0, :y] => :t01_0_y
  port :x_b => [:t01_0, :a]
  port :y_b => [:t01_0, :b]

  instance :g02_b_0, TriAoi21464
  port [:g02_b_0, :y] => :g02_b_0_y
  port :g02_b_0_a0 => [:g02_b_0, :a0]
  port :g02_b_0_a1 => [:g02_b_0, :a1]
  port :g02_b_0_b0 => [:g02_b_0, :b0]

  instance :g02_b_1, TriAoi21464
  port [:g02_b_1, :y] => :g02_b_1_y
  port :g02_b_1_a0 => [:g02_b_1, :a0]
  port :g02_b_1_a1 => [:g02_b_1, :a1]
  port :g02_b_1_b0 => [:g02_b_1, :b0]

  instance :g02_b_2, TriAoi21464
  port [:g02_b_2, :y] => :g02_b_2_y
  port :g02_b_2_a0 => [:g02_b_2, :a0]
  port :g02_b_2_a1 => [:g02_b_2, :a1]
  port :g02_b_2_b0 => [:g02_b_2, :b0]

  instance :g02_b_3, TriAoi21464
  port [:g02_b_3, :y] => :g02_b_3_y
  port :g02_b_3_a0 => [:g02_b_3, :a0]
  port :g02_b_3_a1 => [:g02_b_3, :a1]
  port :g02_b_3_b0 => [:g02_b_3, :b0]

  instance :t02_b_0, TriNand2
  port [:t02_b_0, :y] => :t02_b_0_y
  port :t02_b_0_a => [:t02_b_0, :a]
  port :t02_b_0_b => [:t02_b_0, :b]

  instance :t02_b_1, TriNand2
  port [:t02_b_1, :y] => :t02_b_1_y
  port :t02_b_1_a => [:t02_b_1, :a]
  port :t02_b_1_b => [:t02_b_1, :b]

  instance :t02_b_2, TriNand2
  port [:t02_b_2, :y] => :t02_b_2_y
  port :t02_b_2_a => [:t02_b_2, :a]
  port :t02_b_2_b => [:t02_b_2, :b]

  instance :t02_b_3, TriNand2
  port [:t02_b_3, :y] => :t02_b_3_y
  port :t02_b_3_a => [:t02_b_3, :a]
  port :t02_b_3_b => [:t02_b_3, :b]

  instance :g04_0, TriOai21456
  port [:g04_0, :y] => :g04_0_y
  port :g04_0_a0 => [:g04_0, :a0]
  port :g04_0_a1 => [:g04_0, :a1]
  port :g04_0_b0 => [:g04_0, :b0]

  instance :g04_1, TriOai21456
  port [:g04_1, :y] => :g04_1_y
  port :g04_1_a0 => [:g04_1, :a0]
  port :g04_1_a1 => [:g04_1, :a1]
  port :g04_1_b0 => [:g04_1, :b0]

  instance :t04_0, TriNor2
  port [:t04_0, :y] => :t04_0_y
  port :t04_0_a => [:t04_0, :a]
  port :t04_0_b => [:t04_0, :b]

  instance :t04_1, TriNor2
  port [:t04_1, :y] => :t04_1_y
  port :t04_1_a => [:t04_1, :a]
  port :t04_1_b => [:t04_1, :b]

  instance :g08_b_0, TriAoi21464
  port [:g08_b_0, :y] => :g08_b
  port :g08_b_0_a0 => [:g08_b_0, :a0]
  port :g08_b_0_a1 => [:g08_b_0, :a1]
  port :g08_b_0_b0 => [:g08_b_0, :b0]

  instance :t08_b_0, TriNand2
  port [:t08_b_0, :y] => :t08_b
  port :t08_b_0_a => [:t08_b_0, :a]
  port :t08_b_0_b => [:t08_b_0, :b]

  instance :g08_0, TriInv
  port [:g08_0, :y] => :g08
  port :g08_b => [:g08_0, :a]

  instance :t08_0, TriInv
  port [:t08_0, :y] => :t08
  port :t08_b => [:t08_0, :a]

  behavior do
    g01 <= g01_0_y
    t01 <= t01_0_y
    g02_b_0_a0 <= t01[7]
    g02_b_0_a1 <= g01[6]
    g02_b_0_b0 <= g01[7]
    g02_b_1_a0 <= t01[5]
    g02_b_1_a1 <= g01[4]
    g02_b_1_b0 <= g01[5]
    g02_b_2_a0 <= t01[3]
    g02_b_2_a1 <= g01[2]
    g02_b_2_b0 <= g01[3]
    g02_b_3_a0 <= t01[1]
    g02_b_3_a1 <= g01[0]
    g02_b_3_b0 <= g01[1]
    t02_b_0_a <= t01[7]
    t02_b_0_b <= t01[6]
    t02_b_1_a <= t01[5]
    t02_b_1_b <= t01[4]
    t02_b_2_a <= t01[3]
    t02_b_2_b <= t01[2]
    t02_b_3_a <= t01[1]
    t02_b_3_b <= t01[0]
    g04_0_a0 <= t02_b_0_y
    g04_0_a1 <= g02_b_1_y
    g04_0_b0 <= g02_b_0_y
    g04_1_a0 <= t02_b_2_y
    g04_1_a1 <= g02_b_3_y
    g04_1_b0 <= g02_b_2_y
    t04_0_a <= t02_b_0_y
    t04_0_b <= t02_b_1_y
    t04_1_a <= t02_b_2_y
    t04_1_b <= t02_b_3_y
    g08_b_0_a0 <= t04_0_y
    g08_b_0_a1 <= g04_1_y
    g08_b_0_b0 <= g04_0_y
    t08_b_0_a <= t04_0_y
    t08_b_0_b <= t04_1_y
    g02_b <= cat(g02_b_0_y, g02_b_1_y, g02_b_2_y, g02_b_3_y)
    t02_b <= cat(t02_b_0_y, t02_b_1_y, t02_b_2_y, t02_b_3_y)
    g04 <= cat(g04_0_y, g04_1_y)
    t04 <= cat(t04_0_y, t04_1_y)
  end
end
