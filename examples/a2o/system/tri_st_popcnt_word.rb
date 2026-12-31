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
# //  Description:  XU Population Count - Word Phase
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_popcnt_word.v:36 (fixed configuration)
class TriStPopcntWord < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_popcnt_word"
  end

  input :b0, width: 4
  input :b1, width: 4
  input :b2, width: 4
  input :b3, width: 4
  output :y, width: 6
  input :vdd
  input :gnd

  wire :s0
  wire :c1, width: 2
  wire :s1, width: 2
  wire :c2, width: 3
  wire :s2, width: 2
  wire :c3, width: 3
  wire :s3, width: 2
  wire :c4, width: 3
  wire :csa_l0_0_a
  wire :csa_l0_0_b
  wire :csa_l0_0_c
  wire :csa_l0_0_car
  wire :csa_l0_0_sum
  wire :csa_l0_1_a
  wire :csa_l0_1_car
  wire :csa_l0_1_sum
  wire :csa_l1_0_a
  wire :csa_l1_0_b
  wire :csa_l1_0_c
  wire :csa_l1_0_car
  wire :csa_l1_0_sum
  wire :csa_l1_1_a
  wire :csa_l1_1_b
  wire :csa_l1_1_c
  wire :csa_l1_1_car
  wire :csa_l1_1_sum
  wire :csa_l1_2_a
  wire :csa_l1_2_b
  wire :csa_l1_2_car
  wire :csa_l1_2_sum
  wire :csa_l2_0_a
  wire :csa_l2_0_b
  wire :csa_l2_0_c
  wire :csa_l2_0_car
  wire :csa_l2_0_sum
  wire :csa_l2_1_a
  wire :csa_l2_1_b
  wire :csa_l2_1_c
  wire :csa_l2_1_car
  wire :csa_l2_1_sum
  wire :csa_l2_2_a
  wire :csa_l2_2_b
  wire :csa_l2_2_c
  wire :csa_l2_2_car
  wire :csa_l2_2_sum
  wire :csa_l3_0_a
  wire :csa_l3_0_b
  wire :csa_l3_0_c
  wire :csa_l3_0_car
  wire :csa_l3_0_sum
  wire :csa_l3_1_a
  wire :csa_l3_1_b
  wire :csa_l3_1_c
  wire :csa_l3_1_car
  wire :csa_l3_1_sum
  wire :csa_l3_2_a
  wire :csa_l3_2_b
  wire :csa_l3_2_c
  wire :csa_l3_2_car
  wire :csa_l3_2_sum
  wire :csa_l4_0_a
  wire :csa_l4_0_b
  wire :csa_l4_0_c
  wire :csa_l4_0_car
  wire :csa_l4_0_sum

  instance :csa_l0_0, TriCsa32
  port :csa_l0_0_a => [:csa_l0_0, :a]
  port :csa_l0_0_b => [:csa_l0_0, :b]
  port :csa_l0_0_c => [:csa_l0_0, :c]
  port [:csa_l0_0, :car] => :csa_l0_0_car
  port [:csa_l0_0, :sum] => :csa_l0_0_sum
  port :vdd => [:csa_l0_0, :vd]
  port :gnd => [:csa_l0_0, :gd]

  instance :csa_l0_1, TriCsa22
  port :csa_l0_1_a => [:csa_l0_1, :a]
  port :s0 => [:csa_l0_1, :b]
  port [:csa_l0_1, :car] => :csa_l0_1_car
  port [:csa_l0_1, :sum] => :csa_l0_1_sum

  instance :csa_l1_0, TriCsa32
  port :csa_l1_0_a => [:csa_l1_0, :a]
  port :csa_l1_0_b => [:csa_l1_0, :b]
  port :csa_l1_0_c => [:csa_l1_0, :c]
  port [:csa_l1_0, :car] => :csa_l1_0_car
  port [:csa_l1_0, :sum] => :csa_l1_0_sum
  port :vdd => [:csa_l1_0, :vd]
  port :gnd => [:csa_l1_0, :gd]

  instance :csa_l1_1, TriCsa32
  port :csa_l1_1_a => [:csa_l1_1, :a]
  port :csa_l1_1_b => [:csa_l1_1, :b]
  port :csa_l1_1_c => [:csa_l1_1, :c]
  port [:csa_l1_1, :car] => :csa_l1_1_car
  port [:csa_l1_1, :sum] => :csa_l1_1_sum
  port :vdd => [:csa_l1_1, :vd]
  port :gnd => [:csa_l1_1, :gd]

  instance :csa_l1_2, TriCsa22
  port :csa_l1_2_a => [:csa_l1_2, :a]
  port :csa_l1_2_b => [:csa_l1_2, :b]
  port [:csa_l1_2, :car] => :csa_l1_2_car
  port [:csa_l1_2, :sum] => :csa_l1_2_sum

  instance :csa_l2_0, TriCsa32
  port :csa_l2_0_a => [:csa_l2_0, :a]
  port :csa_l2_0_b => [:csa_l2_0, :b]
  port :csa_l2_0_c => [:csa_l2_0, :c]
  port [:csa_l2_0, :car] => :csa_l2_0_car
  port [:csa_l2_0, :sum] => :csa_l2_0_sum
  port :vdd => [:csa_l2_0, :vd]
  port :gnd => [:csa_l2_0, :gd]

  instance :csa_l2_1, TriCsa32
  port :csa_l2_1_a => [:csa_l2_1, :a]
  port :csa_l2_1_b => [:csa_l2_1, :b]
  port :csa_l2_1_c => [:csa_l2_1, :c]
  port [:csa_l2_1, :car] => :csa_l2_1_car
  port [:csa_l2_1, :sum] => :csa_l2_1_sum
  port :vdd => [:csa_l2_1, :vd]
  port :gnd => [:csa_l2_1, :gd]

  instance :csa_l2_2, TriCsa32
  port :csa_l2_2_a => [:csa_l2_2, :a]
  port :csa_l2_2_b => [:csa_l2_2, :b]
  port :csa_l2_2_c => [:csa_l2_2, :c]
  port [:csa_l2_2, :car] => :csa_l2_2_car
  port [:csa_l2_2, :sum] => :csa_l2_2_sum
  port :vdd => [:csa_l2_2, :vd]
  port :gnd => [:csa_l2_2, :gd]

  instance :csa_l3_0, TriCsa32
  port :csa_l3_0_a => [:csa_l3_0, :a]
  port :csa_l3_0_b => [:csa_l3_0, :b]
  port :csa_l3_0_c => [:csa_l3_0, :c]
  port [:csa_l3_0, :car] => :csa_l3_0_car
  port [:csa_l3_0, :sum] => :csa_l3_0_sum
  port :vdd => [:csa_l3_0, :vd]
  port :gnd => [:csa_l3_0, :gd]

  instance :csa_l3_1, TriCsa32
  port :csa_l3_1_a => [:csa_l3_1, :a]
  port :csa_l3_1_b => [:csa_l3_1, :b]
  port :csa_l3_1_c => [:csa_l3_1, :c]
  port [:csa_l3_1, :car] => :csa_l3_1_car
  port [:csa_l3_1, :sum] => :csa_l3_1_sum
  port :vdd => [:csa_l3_1, :vd]
  port :gnd => [:csa_l3_1, :gd]

  instance :csa_l3_2, TriCsa32
  port :csa_l3_2_a => [:csa_l3_2, :a]
  port :csa_l3_2_b => [:csa_l3_2, :b]
  port :csa_l3_2_c => [:csa_l3_2, :c]
  port [:csa_l3_2, :car] => :csa_l3_2_car
  port [:csa_l3_2, :sum] => :csa_l3_2_sum
  port :vdd => [:csa_l3_2, :vd]
  port :gnd => [:csa_l3_2, :gd]

  instance :csa_l4_0, TriCsa32
  port :csa_l4_0_a => [:csa_l4_0, :a]
  port :csa_l4_0_b => [:csa_l4_0, :b]
  port :csa_l4_0_c => [:csa_l4_0, :c]
  port [:csa_l4_0, :car] => :csa_l4_0_car
  port [:csa_l4_0, :sum] => :csa_l4_0_sum
  port :vdd => [:csa_l4_0, :vd]
  port :gnd => [:csa_l4_0, :gd]

  behavior do
    csa_l0_0_a <= b0[3]
    csa_l0_0_b <= b0[2]
    csa_l0_0_c <= b0[1]
    s0 <= csa_l0_0_sum
    csa_l0_1_a <= b0[0]
    csa_l1_0_a <= b1[3]
    csa_l1_0_b <= b1[2]
    csa_l1_0_c <= b1[1]
    csa_l1_1_a <= b1[0]
    csa_l1_1_b <= csa_l0_0_car
    csa_l1_1_c <= csa_l0_1_car
    csa_l1_2_a <= csa_l1_0_sum
    csa_l1_2_b <= csa_l1_1_sum
    csa_l2_0_a <= b2[3]
    csa_l2_0_b <= b2[2]
    csa_l2_0_c <= b2[1]
    csa_l2_1_a <= b2[0]
    csa_l2_1_b <= csa_l1_0_car
    csa_l2_1_c <= csa_l1_1_car
    csa_l2_2_a <= csa_l1_2_car
    csa_l2_2_b <= csa_l2_0_sum
    csa_l2_2_c <= csa_l2_1_sum
    csa_l3_0_a <= b3[3]
    csa_l3_0_b <= b3[2]
    csa_l3_0_c <= b3[1]
    csa_l3_1_a <= b3[0]
    csa_l3_1_b <= csa_l2_0_car
    csa_l3_1_c <= csa_l2_1_car
    csa_l3_2_a <= csa_l2_2_car
    csa_l3_2_b <= csa_l3_0_sum
    csa_l3_2_c <= csa_l3_1_sum
    csa_l4_0_a <= csa_l3_0_car
    csa_l4_0_b <= csa_l3_1_car
    csa_l4_0_c <= csa_l3_2_car
    c1 <= cat(csa_l0_0_car, csa_l0_1_car)
    y <= cat(csa_l4_0_car, csa_l4_0_sum, csa_l3_2_sum, csa_l2_2_sum, csa_l1_2_sum, csa_l0_1_sum)
    c2 <= cat(csa_l1_0_car, csa_l1_1_car, csa_l1_2_car)
    s1 <= cat(csa_l1_0_sum, csa_l1_1_sum)
    c3 <= cat(csa_l2_0_car, csa_l2_1_car, csa_l2_2_car)
    s2 <= cat(csa_l2_0_sum, csa_l2_1_sum)
    c4 <= cat(csa_l3_0_car, csa_l3_1_car, csa_l3_2_car)
    s3 <= cat(csa_l3_0_sum, csa_l3_1_sum)
  end
end
