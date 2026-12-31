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

# dev/verilog/work/fu_hc16pp_lsb.v:34 (fixed configuration)
class FuHc16ppLsb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_hc16pp_lsb"
  end

  input :x, width: 14
  input :y, width: 13
  output :s0, width: 14
  output :s1, width: 14
  output :g16
  output :t16

  wire :g01_b, width: 13
  wire :t01_b, width: 14
  wire :p01_b, width: 14
  wire :p01, width: 14
  wire :g01od, width: 6
  wire :t01od, width: 7
  wire :g02ev, width: 7
  wire :t02ev, width: 7
  wire :g02ev_b, width: 6
  wire :t02ev_b, width: 6
  wire :g04ev, width: 6
  wire :t04ev, width: 6
  wire :g08ev_b, width: 6
  wire :t08ev_b, width: 6
  wire :g16ev, width: 6
  wire :t16ev, width: 6
  wire :c0_b, width: 12
  wire :c1_b, width: 13
  wire :glb_g04_e01_b
  wire :glb_g04_e23_b
  wire :glb_g04_e45_b
  wire :glb_g04_e67_b
  wire :glb_t04_e01_b
  wire :glb_t04_e23_b
  wire :glb_t04_e45_b
  wire :glb_t04_e67_b
  wire :glb_g08_e03
  wire :glb_g08_e47
  wire :glb_t08_e03
  wire :glb_t08_e47
  wire :glb_g16_e07_b
  wire :glb_t16_e07_b
  wire :g01_b_0_0
  wire :g01_b_1_1
  wire :g01_b_2_2
  wire :g01_b_3_3
  wire :g01_b_4_4
  wire :g01_b_5_5
  wire :g01_b_6_6
  wire :g01_b_7_7
  wire :g01_b_8_8
  wire :g01_b_9_9
  wire :g01_b_10_10
  wire :g01_b_11_11
  wire :g01_b_12_12
  wire :t01_b_0_0
  wire :t01_b_1_1
  wire :t01_b_2_2
  wire :t01_b_3_3
  wire :t01_b_4_4
  wire :t01_b_5_5
  wire :t01_b_6_6
  wire :t01_b_7_7
  wire :t01_b_8_8
  wire :t01_b_9_9
  wire :t01_b_10_10
  wire :t01_b_11_11
  wire :t01_b_12_12
  wire :t01_b_13_13
  wire :p01_0_0
  wire :p01_1_1
  wire :p01_2_2
  wire :p01_3_3
  wire :p01_4_4
  wire :p01_5_5
  wire :p01_6_6
  wire :p01_7_7
  wire :p01_8_8
  wire :p01_9_9
  wire :p01_10_10
  wire :p01_11_11
  wire :p01_12_12
  wire :p01_13_13
  wire :p01_b_0_0
  wire :p01_b_1_1
  wire :p01_b_2_2
  wire :p01_b_3_3
  wire :p01_b_4_4
  wire :p01_b_5_5
  wire :p01_b_6_6
  wire :p01_b_7_7
  wire :p01_b_8_8
  wire :p01_b_9_9
  wire :p01_b_10_10
  wire :p01_b_11_11
  wire :p01_b_12_12
  wire :p01_b_13_13
  wire :g01od_0_0
  wire :g01od_1_1
  wire :g01od_2_2
  wire :g01od_3_3
  wire :g01od_4_4
  wire :g01od_5_5
  wire :t01od_0_0
  wire :t01od_1_1
  wire :t01od_2_2
  wire :t01od_3_3
  wire :t01od_4_4
  wire :t01od_5_5
  wire :t01od_6_6
  wire :g02ev_0_0
  wire :g02ev_1_1
  wire :g02ev_2_2
  wire :g02ev_3_3
  wire :g02ev_4_4
  wire :g02ev_5_5
  wire :g02ev_6_6
  wire :t02ev_0_0
  wire :t02ev_1_1
  wire :t02ev_2_2
  wire :t02ev_3_3
  wire :t02ev_4_4
  wire :t02ev_5_5
  wire :t02ev_6_6
  wire :g02ev_b_0_0
  wire :g02ev_b_1_1
  wire :g02ev_b_2_2
  wire :g02ev_b_3_3
  wire :g02ev_b_4_4
  wire :g02ev_b_5_5
  wire :t02ev_b_0_0
  wire :t02ev_b_1_1
  wire :t02ev_b_2_2
  wire :t02ev_b_3_3
  wire :t02ev_b_4_4
  wire :t02ev_b_5_5
  wire :g04ev_0_0
  wire :g04ev_1_1
  wire :g04ev_2_2
  wire :g04ev_3_3
  wire :g04ev_4_4
  wire :g04ev_5_5
  wire :t04ev_0_0
  wire :t04ev_1_1
  wire :t04ev_2_2
  wire :t04ev_3_3
  wire :t04ev_4_4
  wire :t04ev_5_5
  wire :g08ev_b_0_0
  wire :g08ev_b_1_1
  wire :g08ev_b_2_2
  wire :g08ev_b_3_3
  wire :g08ev_b_4_4
  wire :g08ev_b_5_5
  wire :t08ev_b_0_0
  wire :t08ev_b_1_1
  wire :t08ev_b_2_2
  wire :t08ev_b_3_3
  wire :t08ev_b_4_4
  wire :t08ev_b_5_5
  wire :g16ev_0_0
  wire :g16ev_1_1
  wire :g16ev_2_2
  wire :g16ev_3_3
  wire :g16ev_4_4
  wire :g16ev_5_5
  wire :t16ev_0_0
  wire :t16ev_1_1
  wire :t16ev_2_2
  wire :t16ev_3_3
  wire :t16ev_4_4
  wire :t16ev_5_5
  wire :c0_b_0_0
  wire :c0_b_1_1
  wire :c0_b_2_2
  wire :c0_b_3_3
  wire :c0_b_4_4
  wire :c0_b_5_5
  wire :c0_b_6_6
  wire :c0_b_7_7
  wire :c0_b_8_8
  wire :c0_b_9_9
  wire :c0_b_10_10
  wire :c0_b_11_11
  wire :c1_b_0_0
  wire :c1_b_1_1
  wire :c1_b_2_2
  wire :c1_b_3_3
  wire :c1_b_4_4
  wire :c1_b_5_5
  wire :c1_b_6_6
  wire :c1_b_7_7
  wire :c1_b_8_8
  wire :c1_b_9_9
  wire :c1_b_10_10
  wire :c1_b_11_11
  wire :c1_b_12_12
  wire :s0_0_0
  wire :s0_1_1
  wire :s0_2_2
  wire :s0_3_3
  wire :s0_4_4
  wire :s0_5_5
  wire :s0_6_6
  wire :s0_7_7
  wire :s0_8_8
  wire :s0_9_9
  wire :s0_10_10
  wire :s0_11_11
  wire :s0_12_12
  wire :s0_13_13
  wire :s1_0_0
  wire :s1_1_1
  wire :s1_2_2
  wire :s1_3_3
  wire :s1_4_4
  wire :s1_5_5
  wire :s1_6_6
  wire :s1_7_7
  wire :s1_8_8
  wire :s1_9_9
  wire :s1_10_10
  wire :s1_11_11
  wire :s1_12_12
  wire :s1_13_13

  behavior do
    glb_g04_e01_b <= (~(g02ev_6_6 | (t02ev_6_6 & g02ev_5_5)))
    glb_g04_e23_b <= (~(g02ev_4_4 | (t02ev_4_4 & g02ev_3_3)))
    glb_g04_e45_b <= (~(g02ev_2_2 | (t02ev_2_2 & g02ev_1_1)))
    glb_g04_e67_b <= (~g02ev_0_0)
    glb_t04_e01_b <= (~(t02ev_6_6 & t02ev_5_5))
    glb_t04_e23_b <= (~(t02ev_4_4 & t02ev_3_3))
    glb_t04_e45_b <= (~(t02ev_2_2 & t02ev_1_1))
    glb_t04_e67_b <= (~t02ev_0_0)
    glb_g08_e03 <= (~(glb_g04_e01_b & (glb_t04_e01_b | glb_g04_e23_b)))
    glb_g08_e47 <= (~(glb_g04_e45_b & (glb_t04_e45_b | glb_g04_e67_b)))
    glb_t08_e03 <= (~(glb_t04_e01_b | glb_t04_e23_b))
    glb_t08_e47 <= (~(glb_g04_e45_b & (glb_t04_e45_b | glb_t04_e67_b)))
    glb_g16_e07_b <= (~(glb_g08_e03 | (glb_t08_e03 & glb_g08_e47)))
    glb_t16_e07_b <= (~(glb_g08_e03 | (glb_t08_e03 & glb_t08_e47)))
    g16 <= (~glb_g16_e07_b)
    t16 <= (~glb_t16_e07_b)
    g01_b_0_0 <= (~(x[1] & y[0]))
    g01_b_1_1 <= (~(x[2] & y[1]))
    g01_b_2_2 <= (~(x[3] & y[2]))
    g01_b_3_3 <= (~(x[4] & y[3]))
    g01_b_4_4 <= (~(x[5] & y[4]))
    g01_b_5_5 <= (~(x[6] & y[5]))
    g01_b_6_6 <= (~(x[7] & y[6]))
    g01_b_7_7 <= (~(x[8] & y[7]))
    g01_b_8_8 <= (~(x[9] & y[8]))
    g01_b_9_9 <= (~(x[10] & y[9]))
    g01_b_10_10 <= (~(x[11] & y[10]))
    g01_b_11_11 <= (~(x[12] & y[11]))
    g01_b_12_12 <= (~(x[13] & y[12]))
    g01_b <= cat(
      g01_b_12_12, g01_b_11_11, g01_b_10_10, g01_b_9_9, g01_b_8_8, g01_b_7_7, g01_b_6_6, g01_b_5_5,
      g01_b_4_4, g01_b_3_3, g01_b_2_2, g01_b_1_1, g01_b_0_0
    )
    t01_b_0_0 <= (~x[0])
    t01_b_1_1 <= (~(x[1] | y[0]))
    t01_b_2_2 <= (~(x[2] | y[1]))
    t01_b_3_3 <= (~(x[3] | y[2]))
    t01_b_4_4 <= (~(x[4] | y[3]))
    t01_b_5_5 <= (~(x[5] | y[4]))
    t01_b_6_6 <= (~(x[6] | y[5]))
    t01_b_7_7 <= (~(x[7] | y[6]))
    t01_b_8_8 <= (~(x[8] | y[7]))
    t01_b_9_9 <= (~(x[9] | y[8]))
    t01_b_10_10 <= (~(x[10] | y[9]))
    t01_b_11_11 <= (~(x[11] | y[10]))
    t01_b_12_12 <= (~(x[12] | y[11]))
    t01_b_13_13 <= (~(x[13] | y[12]))
    t01_b <= cat(
      t01_b_13_13, t01_b_12_12, t01_b_11_11, t01_b_10_10, t01_b_9_9, t01_b_8_8, t01_b_7_7, t01_b_6_6,
      t01_b_5_5, t01_b_4_4, t01_b_3_3, t01_b_2_2, t01_b_1_1, t01_b_0_0
    )
    p01_0_0 <= (~p01_b_0_0)
    p01_1_1 <= (x[1] ^ y[0])
    p01_2_2 <= (x[2] ^ y[1])
    p01_3_3 <= (x[3] ^ y[2])
    p01_4_4 <= (x[4] ^ y[3])
    p01_5_5 <= (x[5] ^ y[4])
    p01_6_6 <= (x[6] ^ y[5])
    p01_7_7 <= (x[7] ^ y[6])
    p01_8_8 <= (x[8] ^ y[7])
    p01_9_9 <= (x[9] ^ y[8])
    p01_10_10 <= (x[10] ^ y[9])
    p01_11_11 <= (x[11] ^ y[10])
    p01_12_12 <= (x[12] ^ y[11])
    p01_13_13 <= (x[13] ^ y[12])
    p01 <= cat(
      p01_13_13, p01_12_12, p01_11_11, p01_10_10, p01_9_9, p01_8_8, p01_7_7, p01_6_6, p01_5_5,
      p01_4_4, p01_3_3, p01_2_2, p01_1_1, p01_0_0
    )
    p01_b_0_0 <= (~x[0])
    p01_b_1_1 <= (~p01_1_1)
    p01_b_2_2 <= (~p01_2_2)
    p01_b_3_3 <= (~p01_3_3)
    p01_b_4_4 <= (~p01_4_4)
    p01_b_5_5 <= (~p01_5_5)
    p01_b_6_6 <= (~p01_6_6)
    p01_b_7_7 <= (~p01_7_7)
    p01_b_8_8 <= (~p01_8_8)
    p01_b_9_9 <= (~p01_9_9)
    p01_b_10_10 <= (~p01_10_10)
    p01_b_11_11 <= (~p01_11_11)
    p01_b_12_12 <= (~p01_12_12)
    p01_b_13_13 <= (~p01_13_13)
    p01_b <= cat(
      p01_b_13_13, p01_b_12_12, p01_b_11_11, p01_b_10_10, p01_b_9_9, p01_b_8_8, p01_b_7_7, p01_b_6_6,
      p01_b_5_5, p01_b_4_4, p01_b_3_3, p01_b_2_2, p01_b_1_1, p01_b_0_0
    )
    g01od_0_0 <= (~g01_b_1_1)
    g01od_1_1 <= (~g01_b_3_3)
    g01od_2_2 <= (~g01_b_5_5)
    g01od_3_3 <= (~g01_b_7_7)
    g01od_4_4 <= (~g01_b_9_9)
    g01od_5_5 <= (~g01_b_11_11)
    g01od <= cat(g01od_5_5, g01od_4_4, g01od_3_3, g01od_2_2, g01od_1_1, g01od_0_0)
    t01od_0_0 <= (~t01_b_0_0)
    t01od_1_1 <= (~t01_b_2_2)
    t01od_2_2 <= (~t01_b_4_4)
    t01od_3_3 <= (~t01_b_6_6)
    t01od_4_4 <= (~t01_b_8_8)
    t01od_5_5 <= (~t01_b_10_10)
    t01od_6_6 <= (~t01_b_12_12)
    t01od <= cat(t01od_6_6, t01od_5_5, t01od_4_4, t01od_3_3, t01od_2_2, t01od_1_1, t01od_0_0)
    g02ev_0_0 <= (~g01_b_0_0)
    g02ev_1_1 <= (~((t01_b_3_3 | g01_b_1_1) & g01_b_2_2))
    g02ev_2_2 <= (~((t01_b_5_5 | g01_b_3_3) & g01_b_4_4))
    g02ev_3_3 <= (~((t01_b_7_7 | g01_b_5_5) & g01_b_6_6))
    g02ev_4_4 <= (~((t01_b_9_9 | g01_b_7_7) & g01_b_8_8))
    g02ev_5_5 <= (~((t01_b_11_11 | g01_b_9_9) & g01_b_10_10))
    g02ev_6_6 <= (~((t01_b_13_13 | g01_b_11_11) & g01_b_12_12))
    g02ev <= cat(g02ev_6_6, g02ev_5_5, g02ev_4_4, g02ev_3_3, g02ev_2_2, g02ev_1_1, g02ev_0_0)
    t02ev_0_0 <= (~((t01_b_1_1 | t01_b_0_0) & g01_b_0_0))
    t02ev_1_1 <= (~(t01_b_3_3 | t01_b_2_2))
    t02ev_2_2 <= (~(t01_b_5_5 | t01_b_4_4))
    t02ev_3_3 <= (~(t01_b_7_7 | t01_b_6_6))
    t02ev_4_4 <= (~(t01_b_9_9 | t01_b_8_8))
    t02ev_5_5 <= (~(t01_b_11_11 | t01_b_10_10))
    t02ev_6_6 <= (~(t01_b_13_13 | t01_b_12_12))
    t02ev <= cat(t02ev_6_6, t02ev_5_5, t02ev_4_4, t02ev_3_3, t02ev_2_2, t02ev_1_1, t02ev_0_0)
    g02ev_b_0_0 <= (~g02ev_0_0)
    g02ev_b_1_1 <= (~g02ev_1_1)
    g02ev_b_2_2 <= (~g02ev_2_2)
    g02ev_b_3_3 <= (~g02ev_3_3)
    g02ev_b_4_4 <= (~g02ev_4_4)
    g02ev_b_5_5 <= (~g02ev_5_5)
    g02ev_b <= cat(g02ev_b_5_5, g02ev_b_4_4, g02ev_b_3_3, g02ev_b_2_2, g02ev_b_1_1, g02ev_b_0_0)
    t02ev_b_0_0 <= (~t02ev_0_0)
    t02ev_b_1_1 <= (~t02ev_1_1)
    t02ev_b_2_2 <= (~t02ev_2_2)
    t02ev_b_3_3 <= (~t02ev_3_3)
    t02ev_b_4_4 <= (~t02ev_4_4)
    t02ev_b_5_5 <= (~t02ev_5_5)
    t02ev_b <= cat(t02ev_b_5_5, t02ev_b_4_4, t02ev_b_3_3, t02ev_b_2_2, t02ev_b_1_1, t02ev_b_0_0)
    g04ev_0_0 <= (~g02ev_b_0_0)
    g04ev_1_1 <= (~((t02ev_b_1_1 | g02ev_b_0_0) & g02ev_b_1_1))
    g04ev_2_2 <= (~((t02ev_b_2_2 | g02ev_b_1_1) & g02ev_b_2_2))
    g04ev_3_3 <= (~((t02ev_b_3_3 | g02ev_b_2_2) & g02ev_b_3_3))
    g04ev_4_4 <= (~((t02ev_b_4_4 | g02ev_b_3_3) & g02ev_b_4_4))
    g04ev_5_5 <= (~((t02ev_b_5_5 | g02ev_b_4_4) & g02ev_b_5_5))
    g04ev <= cat(g04ev_5_5, g04ev_4_4, g04ev_3_3, g04ev_2_2, g04ev_1_1, g04ev_0_0)
    t04ev_0_0 <= (~t02ev_b_0_0)
    t04ev_1_1 <= (~((t02ev_b_1_1 | t02ev_b_0_0) & g02ev_b_1_1))
    t04ev_2_2 <= (~(t02ev_b_2_2 | t02ev_b_1_1))
    t04ev_3_3 <= (~(t02ev_b_3_3 | t02ev_b_2_2))
    t04ev_4_4 <= (~(t02ev_b_4_4 | t02ev_b_3_3))
    t04ev_5_5 <= (~(t02ev_b_5_5 | t02ev_b_4_4))
    t04ev <= cat(t04ev_5_5, t04ev_4_4, t04ev_3_3, t04ev_2_2, t04ev_1_1, t04ev_0_0)
    g08ev_b_0_0 <= (~g04ev_0_0)
    g08ev_b_1_1 <= (~g04ev_1_1)
    g08ev_b_2_2 <= (~(g04ev_2_2 | (t04ev_2_2 & g04ev_0_0)))
    g08ev_b_3_3 <= (~(g04ev_3_3 | (t04ev_3_3 & g04ev_1_1)))
    g08ev_b_4_4 <= (~(g04ev_4_4 | (t04ev_4_4 & g04ev_2_2)))
    g08ev_b_5_5 <= (~(g04ev_5_5 | (t04ev_5_5 & g04ev_3_3)))
    g08ev_b <= cat(g08ev_b_5_5, g08ev_b_4_4, g08ev_b_3_3, g08ev_b_2_2, g08ev_b_1_1, g08ev_b_0_0)
    t08ev_b_0_0 <= (~t04ev_0_0)
    t08ev_b_1_1 <= (~t04ev_1_1)
    t08ev_b_2_2 <= (~(g04ev_2_2 | (t04ev_2_2 & t04ev_0_0)))
    t08ev_b_3_3 <= (~(g04ev_3_3 | (t04ev_3_3 & t04ev_1_1)))
    t08ev_b_4_4 <= (~(t04ev_4_4 & t04ev_2_2))
    t08ev_b_5_5 <= (~(t04ev_5_5 & t04ev_3_3))
    t08ev_b <= cat(t08ev_b_5_5, t08ev_b_4_4, t08ev_b_3_3, t08ev_b_2_2, t08ev_b_1_1, t08ev_b_0_0)
    g16ev_0_0 <= (~g08ev_b_0_0)
    g16ev_1_1 <= (~g08ev_b_1_1)
    g16ev_2_2 <= (~g08ev_b_2_2)
    g16ev_3_3 <= (~g08ev_b_3_3)
    g16ev_4_4 <= (~((t08ev_b_4_4 | g08ev_b_0_0) & g08ev_b_4_4))
    g16ev_5_5 <= (~((t08ev_b_5_5 | g08ev_b_1_1) & g08ev_b_5_5))
    g16ev <= cat(g16ev_5_5, g16ev_4_4, g16ev_3_3, g16ev_2_2, g16ev_1_1, g16ev_0_0)
    t16ev_0_0 <= (~t08ev_b_0_0)
    t16ev_1_1 <= (~t08ev_b_1_1)
    t16ev_2_2 <= (~t08ev_b_2_2)
    t16ev_3_3 <= (~t08ev_b_3_3)
    t16ev_4_4 <= (~((t08ev_b_4_4 | t08ev_b_0_0) & g08ev_b_4_4))
    t16ev_5_5 <= (~((t08ev_b_5_5 | t08ev_b_1_1) & g08ev_b_5_5))
    t16ev <= cat(t16ev_5_5, t16ev_4_4, t16ev_3_3, t16ev_2_2, t16ev_1_1, t16ev_0_0)
    c0_b_0_0 <= (~g16ev_0_0)
    c0_b_1_1 <= (~((t01od_1_1 & g16ev_0_0) | g01od_0_0))
    c0_b_2_2 <= (~g16ev_1_1)
    c0_b_3_3 <= (~((t01od_2_2 & g16ev_1_1) | g01od_1_1))
    c0_b_4_4 <= (~g16ev_2_2)
    c0_b_5_5 <= (~((t01od_3_3 & g16ev_2_2) | g01od_2_2))
    c0_b_6_6 <= (~g16ev_3_3)
    c0_b_7_7 <= (~((t01od_4_4 & g16ev_3_3) | g01od_3_3))
    c0_b_8_8 <= (~g16ev_4_4)
    c0_b_9_9 <= (~((t01od_5_5 & g16ev_4_4) | g01od_4_4))
    c0_b_10_10 <= (~g16ev_5_5)
    c0_b_11_11 <= (~((t01od_6_6 & g16ev_5_5) | g01od_5_5))
    c0_b <= cat(
      c0_b_11_11, c0_b_10_10, c0_b_9_9, c0_b_8_8, c0_b_7_7, c0_b_6_6, c0_b_5_5, c0_b_4_4, c0_b_3_3,
      c0_b_2_2, c0_b_1_1, c0_b_0_0
    )
    c1_b_0_0 <= (~t01od_0_0)
    c1_b_1_1 <= (~t16ev_0_0)
    c1_b_2_2 <= (~((t01od_1_1 & t16ev_0_0) | g01od_0_0))
    c1_b_3_3 <= (~t16ev_1_1)
    c1_b_4_4 <= (~((t01od_2_2 & t16ev_1_1) | g01od_1_1))
    c1_b_5_5 <= (~t16ev_2_2)
    c1_b_6_6 <= (~((t01od_3_3 & t16ev_2_2) | g01od_2_2))
    c1_b_7_7 <= (~t16ev_3_3)
    c1_b_8_8 <= (~((t01od_4_4 & t16ev_3_3) | g01od_3_3))
    c1_b_9_9 <= (~t16ev_4_4)
    c1_b_10_10 <= (~((t01od_5_5 & t16ev_4_4) | g01od_4_4))
    c1_b_11_11 <= (~t16ev_5_5)
    c1_b_12_12 <= (~((t01od_6_6 & t16ev_5_5) | g01od_5_5))
    c1_b <= cat(
      c1_b_12_12, c1_b_11_11, c1_b_10_10, c1_b_9_9, c1_b_8_8, c1_b_7_7, c1_b_6_6, c1_b_5_5, c1_b_4_4,
      c1_b_3_3, c1_b_2_2, c1_b_1_1, c1_b_0_0
    )
    s0_0_0 <= (~p01_b_0_0)
    s0_1_1 <= (~p01_b_1_1)
    s0_2_2 <= (p01_b_2_2 ^ c0_b_0_0)
    s0_3_3 <= (p01_b_3_3 ^ c0_b_1_1)
    s0_4_4 <= (p01_b_4_4 ^ c0_b_2_2)
    s0_5_5 <= (p01_b_5_5 ^ c0_b_3_3)
    s0_6_6 <= (p01_b_6_6 ^ c0_b_4_4)
    s0_7_7 <= (p01_b_7_7 ^ c0_b_5_5)
    s0_8_8 <= (p01_b_8_8 ^ c0_b_6_6)
    s0_9_9 <= (p01_b_9_9 ^ c0_b_7_7)
    s0_10_10 <= (p01_b_10_10 ^ c0_b_8_8)
    s0_11_11 <= (p01_b_11_11 ^ c0_b_9_9)
    s0_12_12 <= (p01_b_12_12 ^ c0_b_10_10)
    s0_13_13 <= (p01_b_13_13 ^ c0_b_11_11)
    s0 <= cat(
      s0_13_13, s0_12_12, s0_11_11, s0_10_10, s0_9_9, s0_8_8, s0_7_7, s0_6_6, s0_5_5, s0_4_4, s0_3_3,
      s0_2_2, s0_1_1, s0_0_0
    )
    s1_0_0 <= (~p01_0_0)
    s1_1_1 <= (p01_b_1_1 ^ c1_b_0_0)
    s1_2_2 <= (p01_b_2_2 ^ c1_b_1_1)
    s1_3_3 <= (p01_b_3_3 ^ c1_b_2_2)
    s1_4_4 <= (p01_b_4_4 ^ c1_b_3_3)
    s1_5_5 <= (p01_b_5_5 ^ c1_b_4_4)
    s1_6_6 <= (p01_b_6_6 ^ c1_b_5_5)
    s1_7_7 <= (p01_b_7_7 ^ c1_b_6_6)
    s1_8_8 <= (p01_b_8_8 ^ c1_b_7_7)
    s1_9_9 <= (p01_b_9_9 ^ c1_b_8_8)
    s1_10_10 <= (p01_b_10_10 ^ c1_b_9_9)
    s1_11_11 <= (p01_b_11_11 ^ c1_b_10_10)
    s1_12_12 <= (p01_b_12_12 ^ c1_b_11_11)
    s1_13_13 <= (p01_b_13_13 ^ c1_b_12_12)
    s1 <= cat(
      s1_13_13, s1_12_12, s1_11_11, s1_10_10, s1_9_9, s1_8_8, s1_7_7, s1_6_6, s1_5_5, s1_4_4, s1_3_3,
      s1_2_2, s1_1_1, s1_0_0
    )
  end
end
