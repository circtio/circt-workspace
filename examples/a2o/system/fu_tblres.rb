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

# dev/verilog/work/fu_tblres.v:99 (fixed configuration)
class FuTblres < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_tblres"
  end

  input :f, width: 6
  output :est, width: 20
  output :rng, width: 15

  wire :dcd_00x
  wire :dcd_01x
  wire :dcd_10x
  wire :dcd_11x
  wire :dcd_000
  wire :dcd_001
  wire :dcd_010
  wire :dcd_011
  wire :dcd_100
  wire :dcd_101
  wire :dcd_110
  wire :dcd_111
  wire :combo2_1000
  wire :combo2_0100
  wire :combo2_1100
  wire :combo2_0010
  wire :combo2_1010
  wire :combo2_0110
  wire :combo2_1110
  wire :combo2_0001
  wire :combo2_1001
  wire :combo2_0101
  wire :combo2_1101
  wire :combo2_0011
  wire :combo2_1011
  wire :combo2_0111
  wire :combo2_1000_xxxx_b
  wire :combo2_0100_xxxx_b
  wire :combo2_1100_xxxx_b
  wire :combo2_0010_xxxx_b
  wire :combo2_1010_xxxx_b
  wire :combo2_0110_xxxx_b
  wire :combo2_1110_xxxx_b
  wire :combo2_0001_xxxx_b
  wire :combo2_1001_xxxx_b
  wire :combo2_0101_xxxx_b
  wire :combo2_1101_xxxx_b
  wire :combo2_0011_xxxx_b
  wire :combo2_1011_xxxx_b
  wire :combo2_0111_xxxx_b
  wire :combo2_xxxx_1000_b
  wire :combo2_xxxx_0100_b
  wire :combo2_xxxx_1100_b
  wire :combo2_xxxx_0010_b
  wire :combo2_xxxx_1010_b
  wire :combo2_xxxx_0110_b
  wire :combo2_xxxx_1110_b
  wire :combo2_xxxx_0001_b
  wire :combo2_xxxx_1001_b
  wire :combo2_xxxx_0101_b
  wire :combo2_xxxx_1101_b
  wire :combo2_xxxx_0011_b
  wire :combo2_xxxx_1011_b
  wire :combo2_xxxx_0111_b
  wire :combo3_0000_0001
  wire :combo3_0000_0010
  wire :combo3_0000_0011
  wire :combo3_0000_0100
  wire :combo3_0000_0101
  wire :combo3_0000_0110
  wire :combo3_0000_1001
  wire :combo3_0000_1010
  wire :combo3_0000_1011
  wire :combo3_0000_1110
  wire :combo3_0000_1111
  wire :combo3_0001_0001
  wire :combo3_0001_0010
  wire :combo3_0001_0100
  wire :combo3_0001_0101
  wire :combo3_0001_0111
  wire :combo3_0001_1000
  wire :combo3_0001_1010
  wire :combo3_0001_1011
  wire :combo3_0001_1100
  wire :combo3_0001_1110
  wire :combo3_0001_1111
  wire :combo3_0010_0000
  wire :combo3_0010_0100
  wire :combo3_0010_0101
  wire :combo3_0010_0110
  wire :combo3_0010_0111
  wire :combo3_0010_1000
  wire :combo3_0010_1001
  wire :combo3_0010_1101
  wire :combo3_0011_0000
  wire :combo3_0011_0001
  wire :combo3_0011_0011
  wire :combo3_0011_0101
  wire :combo3_0011_1000
  wire :combo3_0011_1001
  wire :combo3_0011_1010
  wire :combo3_0011_1011
  wire :combo3_0011_1100
  wire :combo3_0011_1110
  wire :combo3_0011_1111
  wire :combo3_0100_0000
  wire :combo3_0100_0011
  wire :combo3_0100_0110
  wire :combo3_0100_1000
  wire :combo3_0100_1001
  wire :combo3_0100_1010
  wire :combo3_0100_1100
  wire :combo3_0100_1101
  wire :combo3_0100_1110
  wire :combo3_0101_0000
  wire :combo3_0101_0001
  wire :combo3_0101_0010
  wire :combo3_0101_0100
  wire :combo3_0101_0101
  wire :combo3_0101_0110
  wire :combo3_0101_1000
  wire :combo3_0101_1011
  wire :combo3_0101_1111
  wire :combo3_0110_0000
  wire :combo3_0110_0010
  wire :combo3_0110_0011
  wire :combo3_0110_0110
  wire :combo3_0110_0111
  wire :combo3_0110_1000
  wire :combo3_0110_1010
  wire :combo3_0110_1011
  wire :combo3_0110_1100
  wire :combo3_0110_1101
  wire :combo3_0111_0000
  wire :combo3_0111_0001
  wire :combo3_0111_0101
  wire :combo3_0111_0110
  wire :combo3_0111_1000
  wire :combo3_0111_1001
  wire :combo3_0111_1010
  wire :combo3_0111_1011
  wire :combo3_0111_1101
  wire :combo3_0111_1111
  wire :combo3_1000_0000
  wire :combo3_1000_0001
  wire :combo3_1000_0011
  wire :combo3_1000_0100
  wire :combo3_1000_0101
  wire :combo3_1000_1010
  wire :combo3_1000_1100
  wire :combo3_1000_1101
  wire :combo3_1001_0100
  wire :combo3_1001_0110
  wire :combo3_1001_0111
  wire :combo3_1001_1000
  wire :combo3_1001_1001
  wire :combo3_1001_1010
  wire :combo3_1001_1011
  wire :combo3_1001_1111
  wire :combo3_1010_0100
  wire :combo3_1010_0110
  wire :combo3_1010_1000
  wire :combo3_1010_1001
  wire :combo3_1010_1010
  wire :combo3_1010_1011
  wire :combo3_1010_1100
  wire :combo3_1010_1101
  wire :combo3_1011_0010
  wire :combo3_1011_0011
  wire :combo3_1011_0100
  wire :combo3_1011_0101
  wire :combo3_1011_0110
  wire :combo3_1011_0111
  wire :combo3_1100_0000
  wire :combo3_1100_0001
  wire :combo3_1100_0010
  wire :combo3_1100_0011
  wire :combo3_1100_0100
  wire :combo3_1100_0111
  wire :combo3_1100_1000
  wire :combo3_1100_1001
  wire :combo3_1100_1010
  wire :combo3_1100_1101
  wire :combo3_1100_1110
  wire :combo3_1100_1111
  wire :combo3_1101_0010
  wire :combo3_1101_0011
  wire :combo3_1101_0100
  wire :combo3_1101_0101
  wire :combo3_1101_0110
  wire :combo3_1101_0111
  wire :combo3_1101_1100
  wire :combo3_1101_1101
  wire :combo3_1101_1110
  wire :combo3_1110_0000
  wire :combo3_1110_0100
  wire :combo3_1110_0101
  wire :combo3_1110_0110
  wire :combo3_1110_1000
  wire :combo3_1110_1010
  wire :combo3_1110_1101
  wire :combo3_1111_0000
  wire :combo3_1111_0001
  wire :combo3_1111_0010
  wire :combo3_1111_0100
  wire :combo3_1111_1000
  wire :combo3_1111_1001
  wire :combo3_1111_1010
  wire :combo3_1111_1100
  wire :combo3_1111_1110
  wire :e_00_b, width: 8
  wire :e_01_b, width: 8
  wire :e_02_b, width: 8
  wire :e_03_b, width: 8
  wire :e_04_b, width: 8
  wire :e_05_b, width: 8
  wire :e_06_b, width: 8
  wire :e_07_b, width: 8
  wire :e_08_b, width: 8
  wire :e_09_b, width: 8
  wire :e_10_b, width: 8
  wire :e_11_b, width: 8
  wire :e_12_b, width: 8
  wire :e_13_b, width: 8
  wire :e_14_b, width: 8
  wire :e_15_b, width: 8
  wire :e_16_b, width: 8
  wire :e_17_b, width: 8
  wire :e_18_b, width: 8
  wire :e_19_b, width: 8
  wire :e, width: 20
  wire :r_00_b, width: 8
  wire :r_01_b, width: 8
  wire :r_02_b, width: 8
  wire :r_03_b, width: 8
  wire :r_04_b, width: 8
  wire :r_05_b, width: 8
  wire :r_06_b, width: 8
  wire :r_07_b, width: 8
  wire :r_08_b, width: 8
  wire :r_09_b, width: 8
  wire :r_10_b, width: 8
  wire :r_11_b, width: 8
  wire :r_12_b, width: 8
  wire :r_13_b, width: 8
  wire :r_14_b, width: 8
  wire :r, width: 15
  wire :e_00_b_5_5
  wire :e_00_b_6_6
  wire :e_00_b_7_7
  wire :e_0_0
  wire :e_1_1
  wire :e_2_2
  wire :e_3_3
  wire :e_4_4
  wire :e_5_5
  wire :e_6_6
  wire :e_7_7
  wire :e_8_8
  wire :e_9_9
  wire :e_10_10
  wire :e_11_11
  wire :e_12_12
  wire :e_13_13
  wire :e_14_14
  wire :e_15_15
  wire :e_16_16
  wire :e_17_17
  wire :e_18_18
  wire :e_19_19
  wire :e_01_b_3_3
  wire :e_01_b_4_4
  wire :e_01_b_5_5
  wire :e_01_b_6_6
  wire :e_01_b_7_7
  wire :e_02_b_1_1
  wire :e_02_b_2_2
  wire :e_02_b_3_3
  wire :e_02_b_4_4
  wire :e_02_b_5_5
  wire :e_02_b_6_6
  wire :e_02_b_7_7
  wire :e_03_b_0_0
  wire :e_03_b_1_1
  wire :e_03_b_2_2
  wire :e_03_b_3_3
  wire :e_03_b_4_4
  wire :e_03_b_5_5
  wire :e_03_b_6_6
  wire :e_03_b_7_7
  wire :e_04_b_0_0
  wire :e_04_b_1_1
  wire :e_04_b_2_2
  wire :e_04_b_3_3
  wire :e_04_b_4_4
  wire :e_04_b_5_5
  wire :e_04_b_6_6
  wire :e_04_b_7_7
  wire :e_05_b_0_0
  wire :e_05_b_1_1
  wire :e_05_b_2_2
  wire :e_05_b_3_3
  wire :e_05_b_4_4
  wire :e_05_b_5_5
  wire :e_05_b_6_6
  wire :e_05_b_7_7
  wire :e_06_b_0_0
  wire :e_06_b_1_1
  wire :e_06_b_2_2
  wire :e_06_b_3_3
  wire :e_06_b_5_5
  wire :e_06_b_6_6
  wire :e_06_b_7_7
  wire :e_07_b_0_0
  wire :e_07_b_1_1
  wire :e_07_b_2_2
  wire :e_07_b_3_3
  wire :e_07_b_5_5
  wire :e_07_b_6_6
  wire :e_07_b_7_7
  wire :e_08_b_0_0
  wire :e_08_b_1_1
  wire :e_08_b_2_2
  wire :e_08_b_3_3
  wire :e_08_b_4_4
  wire :e_08_b_5_5
  wire :e_08_b_6_6
  wire :e_08_b_7_7
  wire :e_09_b_0_0
  wire :e_09_b_1_1
  wire :e_09_b_2_2
  wire :e_09_b_3_3
  wire :e_09_b_4_4
  wire :e_09_b_5_5
  wire :e_09_b_6_6
  wire :e_09_b_7_7
  wire :e_10_b_0_0
  wire :e_10_b_1_1
  wire :e_10_b_2_2
  wire :e_10_b_3_3
  wire :e_10_b_4_4
  wire :e_10_b_5_5
  wire :e_10_b_6_6
  wire :e_10_b_7_7
  wire :e_11_b_0_0
  wire :e_11_b_1_1
  wire :e_11_b_2_2
  wire :e_11_b_3_3
  wire :e_11_b_4_4
  wire :e_11_b_5_5
  wire :e_11_b_6_6
  wire :e_11_b_7_7
  wire :e_12_b_0_0
  wire :e_12_b_1_1
  wire :e_12_b_2_2
  wire :e_12_b_3_3
  wire :e_12_b_4_4
  wire :e_12_b_5_5
  wire :e_12_b_6_6
  wire :e_12_b_7_7
  wire :e_13_b_0_0
  wire :e_13_b_1_1
  wire :e_13_b_2_2
  wire :e_13_b_3_3
  wire :e_13_b_4_4
  wire :e_13_b_5_5
  wire :e_13_b_6_6
  wire :e_13_b_7_7
  wire :e_14_b_0_0
  wire :e_14_b_1_1
  wire :e_14_b_2_2
  wire :e_14_b_3_3
  wire :e_14_b_4_4
  wire :e_14_b_5_5
  wire :e_14_b_6_6
  wire :e_14_b_7_7
  wire :e_15_b_0_0
  wire :e_15_b_1_1
  wire :e_15_b_2_2
  wire :e_15_b_3_3
  wire :e_15_b_4_4
  wire :e_15_b_5_5
  wire :e_15_b_6_6
  wire :e_15_b_7_7
  wire :e_16_b_0_0
  wire :e_16_b_1_1
  wire :e_16_b_2_2
  wire :e_16_b_3_3
  wire :e_16_b_4_4
  wire :e_16_b_5_5
  wire :e_16_b_6_6
  wire :e_16_b_7_7
  wire :e_17_b_0_0
  wire :e_17_b_1_1
  wire :e_17_b_2_2
  wire :e_17_b_3_3
  wire :e_17_b_4_4
  wire :e_17_b_5_5
  wire :e_17_b_6_6
  wire :e_17_b_7_7
  wire :e_18_b_1_1
  wire :e_18_b_2_2
  wire :e_18_b_3_3
  wire :e_18_b_4_4
  wire :e_18_b_5_5
  wire :e_18_b_6_6
  wire :e_18_b_7_7
  wire :e_19_b_0_0
  wire :e_19_b_1_1
  wire :e_19_b_2_2
  wire :e_19_b_3_3
  wire :e_19_b_4_4
  wire :e_19_b_5_5
  wire :e_19_b_6_6
  wire :e_19_b_7_7
  wire :r_00_b_4_4
  wire :r_00_b_5_5
  wire :r_00_b_6_6
  wire :r_00_b_7_7
  wire :r_0_0
  wire :r_1_1
  wire :r_2_2
  wire :r_3_3
  wire :r_4_4
  wire :r_5_5
  wire :r_6_6
  wire :r_7_7
  wire :r_8_8
  wire :r_9_9
  wire :r_10_10
  wire :r_11_11
  wire :r_12_12
  wire :r_13_13
  wire :r_14_14
  wire :r_01_b_0_0
  wire :r_01_b_1_1
  wire :r_01_b_2_2
  wire :r_01_b_3_3
  wire :r_01_b_4_4
  wire :r_01_b_6_6
  wire :r_01_b_7_7
  wire :r_02_b_2_2
  wire :r_02_b_3_3
  wire :r_02_b_4_4
  wire :r_02_b_5_5
  wire :r_02_b_6_6
  wire :r_02_b_7_7
  wire :r_03_b_1_1
  wire :r_03_b_2_2
  wire :r_03_b_3_3
  wire :r_03_b_4_4
  wire :r_03_b_5_5
  wire :r_03_b_6_6
  wire :r_03_b_7_7
  wire :r_04_b_0_0
  wire :r_04_b_1_1
  wire :r_04_b_2_2
  wire :r_04_b_3_3
  wire :r_04_b_4_4
  wire :r_04_b_5_5
  wire :r_04_b_6_6
  wire :r_04_b_7_7
  wire :r_05_b_0_0
  wire :r_05_b_1_1
  wire :r_05_b_2_2
  wire :r_05_b_3_3
  wire :r_05_b_4_4
  wire :r_05_b_5_5
  wire :r_05_b_6_6
  wire :r_05_b_7_7
  wire :r_06_b_0_0
  wire :r_06_b_1_1
  wire :r_06_b_2_2
  wire :r_06_b_3_3
  wire :r_06_b_4_4
  wire :r_06_b_5_5
  wire :r_06_b_6_6
  wire :r_06_b_7_7
  wire :r_07_b_0_0
  wire :r_07_b_1_1
  wire :r_07_b_2_2
  wire :r_07_b_3_3
  wire :r_07_b_4_4
  wire :r_07_b_5_5
  wire :r_07_b_6_6
  wire :r_07_b_7_7
  wire :r_08_b_0_0
  wire :r_08_b_1_1
  wire :r_08_b_2_2
  wire :r_08_b_3_3
  wire :r_08_b_4_4
  wire :r_08_b_5_5
  wire :r_08_b_6_6
  wire :r_08_b_7_7
  wire :r_09_b_0_0
  wire :r_09_b_1_1
  wire :r_09_b_2_2
  wire :r_09_b_3_3
  wire :r_09_b_4_4
  wire :r_09_b_5_5
  wire :r_09_b_6_6
  wire :r_09_b_7_7
  wire :r_10_b_0_0
  wire :r_10_b_1_1
  wire :r_10_b_2_2
  wire :r_10_b_3_3
  wire :r_10_b_4_4
  wire :r_10_b_5_5
  wire :r_10_b_6_6
  wire :r_10_b_7_7
  wire :r_11_b_0_0
  wire :r_11_b_1_1
  wire :r_11_b_2_2
  wire :r_11_b_3_3
  wire :r_11_b_4_4
  wire :r_11_b_5_5
  wire :r_11_b_6_6
  wire :r_11_b_7_7
  wire :r_12_b_0_0
  wire :r_12_b_1_1
  wire :r_12_b_2_2
  wire :r_12_b_3_3
  wire :r_12_b_4_4
  wire :r_12_b_5_5
  wire :r_12_b_6_6
  wire :r_12_b_7_7
  wire :r_13_b_0_0
  wire :r_13_b_1_1
  wire :r_13_b_2_2
  wire :r_13_b_3_3
  wire :r_13_b_4_4
  wire :r_13_b_5_5
  wire :r_13_b_6_6
  wire :r_13_b_7_7
  wire :r_14_b_7_7

  behavior do
    dcd_00x <= ((~f[5]) & (~f[4]))
    dcd_01x <= ((~f[5]) & f[4])
    dcd_10x <= (f[5] & (~f[4]))
    dcd_11x <= (f[5] & f[4])
    dcd_000 <= ((~f[3]) & dcd_00x)
    dcd_001 <= (f[3] & dcd_00x)
    dcd_010 <= ((~f[3]) & dcd_01x)
    dcd_011 <= (f[3] & dcd_01x)
    dcd_100 <= ((~f[3]) & dcd_10x)
    dcd_101 <= (f[3] & dcd_10x)
    dcd_110 <= ((~f[3]) & dcd_11x)
    dcd_111 <= (f[3] & dcd_11x)
    combo2_1000 <= ((~f[1]) & (~f[0]))
    combo2_0100 <= ((~f[1]) & f[0])
    combo2_1100 <= (~f[1])
    combo2_0010 <= (f[1] & (~f[0]))
    combo2_1010 <= (~f[0])
    combo2_0110 <= (f[1] ^ f[0])
    combo2_1110 <= (~(f[1] & f[0]))
    combo2_0001 <= (f[1] & f[0])
    combo2_1001 <= (~(f[1] ^ f[0]))
    combo2_0101 <= f[0]
    combo2_1101 <= (~(f[1] & (~f[0])))
    combo2_0011 <= f[1]
    combo2_1011 <= (~((~f[1]) & f[0]))
    combo2_0111 <= (~((~f[1]) & (~f[0])))
    combo2_1000_xxxx_b <= (~((~f[2]) & combo2_1000))
    combo2_0100_xxxx_b <= (~((~f[2]) & combo2_0100))
    combo2_1100_xxxx_b <= (~((~f[2]) & combo2_1100))
    combo2_0010_xxxx_b <= (~((~f[2]) & combo2_0010))
    combo2_1010_xxxx_b <= (~((~f[2]) & combo2_1010))
    combo2_0110_xxxx_b <= (~((~f[2]) & combo2_0110))
    combo2_1110_xxxx_b <= (~((~f[2]) & combo2_1110))
    combo2_0001_xxxx_b <= (~((~f[2]) & combo2_0001))
    combo2_1001_xxxx_b <= (~((~f[2]) & combo2_1001))
    combo2_0101_xxxx_b <= (~((~f[2]) & combo2_0101))
    combo2_1101_xxxx_b <= (~((~f[2]) & combo2_1101))
    combo2_0011_xxxx_b <= (~((~f[2]) & combo2_0011))
    combo2_1011_xxxx_b <= (~((~f[2]) & combo2_1011))
    combo2_0111_xxxx_b <= (~((~f[2]) & combo2_0111))
    combo2_xxxx_1000_b <= (~(f[2] & combo2_1000))
    combo2_xxxx_0100_b <= (~(f[2] & combo2_0100))
    combo2_xxxx_1100_b <= (~(f[2] & combo2_1100))
    combo2_xxxx_0010_b <= (~(f[2] & combo2_0010))
    combo2_xxxx_1010_b <= (~(f[2] & combo2_1010))
    combo2_xxxx_0110_b <= (~(f[2] & combo2_0110))
    combo2_xxxx_1110_b <= (~(f[2] & combo2_1110))
    combo2_xxxx_0001_b <= (~(f[2] & combo2_0001))
    combo2_xxxx_1001_b <= (~(f[2] & combo2_1001))
    combo2_xxxx_0101_b <= (~(f[2] & combo2_0101))
    combo2_xxxx_1101_b <= (~(f[2] & combo2_1101))
    combo2_xxxx_0011_b <= (~(f[2] & combo2_0011))
    combo2_xxxx_1011_b <= (~(f[2] & combo2_1011))
    combo2_xxxx_0111_b <= (~(f[2] & combo2_0111))
    combo3_0000_0001 <= (~combo2_xxxx_0001_b)
    combo3_0000_0010 <= (~combo2_xxxx_0010_b)
    combo3_0000_0011 <= (~combo2_xxxx_0011_b)
    combo3_0000_0100 <= (~combo2_xxxx_0100_b)
    combo3_0000_0101 <= (~combo2_xxxx_0101_b)
    combo3_0000_0110 <= (~combo2_xxxx_0110_b)
    combo3_0000_1001 <= (~combo2_xxxx_1001_b)
    combo3_0000_1010 <= (~combo2_xxxx_1010_b)
    combo3_0000_1011 <= (~combo2_xxxx_1011_b)
    combo3_0000_1110 <= (~combo2_xxxx_1110_b)
    combo3_0000_1111 <= f[2]
    combo3_0001_0001 <= combo2_0001
    combo3_0001_0010 <= (~(combo2_0001_xxxx_b & combo2_xxxx_0010_b))
    combo3_0001_0100 <= (~(combo2_0001_xxxx_b & combo2_xxxx_0100_b))
    combo3_0001_0101 <= (~(combo2_0001_xxxx_b & combo2_xxxx_0101_b))
    combo3_0001_0111 <= (~(combo2_0001_xxxx_b & combo2_xxxx_0111_b))
    combo3_0001_1000 <= (~(combo2_0001_xxxx_b & combo2_xxxx_1000_b))
    combo3_0001_1010 <= (~(combo2_0001_xxxx_b & combo2_xxxx_1010_b))
    combo3_0001_1011 <= (~(combo2_0001_xxxx_b & combo2_xxxx_1011_b))
    combo3_0001_1100 <= (~(combo2_0001_xxxx_b & combo2_xxxx_1100_b))
    combo3_0001_1110 <= (~(combo2_0001_xxxx_b & combo2_xxxx_1110_b))
    combo3_0001_1111 <= (~(combo2_0001_xxxx_b & (~f[2])))
    combo3_0010_0000 <= (~combo2_0010_xxxx_b)
    combo3_0010_0100 <= (~(combo2_0010_xxxx_b & combo2_xxxx_0100_b))
    combo3_0010_0101 <= (~(combo2_0010_xxxx_b & combo2_xxxx_0101_b))
    combo3_0010_0110 <= (~(combo2_0010_xxxx_b & combo2_xxxx_0110_b))
    combo3_0010_0111 <= (~(combo2_0010_xxxx_b & combo2_xxxx_0111_b))
    combo3_0010_1000 <= (~(combo2_0010_xxxx_b & combo2_xxxx_1000_b))
    combo3_0010_1001 <= (~(combo2_0010_xxxx_b & combo2_xxxx_1001_b))
    combo3_0010_1101 <= (~(combo2_0010_xxxx_b & combo2_xxxx_1101_b))
    combo3_0011_0000 <= (~combo2_0011_xxxx_b)
    combo3_0011_0001 <= (~(combo2_0011_xxxx_b & combo2_xxxx_0001_b))
    combo3_0011_0011 <= combo2_0011
    combo3_0011_0101 <= (~(combo2_0011_xxxx_b & combo2_xxxx_0101_b))
    combo3_0011_1000 <= (~(combo2_0011_xxxx_b & combo2_xxxx_1000_b))
    combo3_0011_1001 <= (~(combo2_0011_xxxx_b & combo2_xxxx_1001_b))
    combo3_0011_1010 <= (~(combo2_0011_xxxx_b & combo2_xxxx_1010_b))
    combo3_0011_1011 <= (~(combo2_0011_xxxx_b & combo2_xxxx_1011_b))
    combo3_0011_1100 <= (~(combo2_0011_xxxx_b & combo2_xxxx_1100_b))
    combo3_0011_1110 <= (~(combo2_0011_xxxx_b & combo2_xxxx_1110_b))
    combo3_0011_1111 <= (~(combo2_0011_xxxx_b & (~f[2])))
    combo3_0100_0000 <= (~combo2_0100_xxxx_b)
    combo3_0100_0011 <= (~(combo2_0100_xxxx_b & combo2_xxxx_0011_b))
    combo3_0100_0110 <= (~(combo2_0100_xxxx_b & combo2_xxxx_0110_b))
    combo3_0100_1000 <= (~(combo2_0100_xxxx_b & combo2_xxxx_1000_b))
    combo3_0100_1001 <= (~(combo2_0100_xxxx_b & combo2_xxxx_1001_b))
    combo3_0100_1010 <= (~(combo2_0100_xxxx_b & combo2_xxxx_1010_b))
    combo3_0100_1100 <= (~(combo2_0100_xxxx_b & combo2_xxxx_1100_b))
    combo3_0100_1101 <= (~(combo2_0100_xxxx_b & combo2_xxxx_1101_b))
    combo3_0100_1110 <= (~(combo2_0100_xxxx_b & combo2_xxxx_1110_b))
    combo3_0101_0000 <= (~combo2_0101_xxxx_b)
    combo3_0101_0001 <= (~(combo2_0101_xxxx_b & combo2_xxxx_0001_b))
    combo3_0101_0010 <= (~(combo2_0101_xxxx_b & combo2_xxxx_0010_b))
    combo3_0101_0100 <= (~(combo2_0101_xxxx_b & combo2_xxxx_0100_b))
    combo3_0101_0101 <= combo2_0101
    combo3_0101_0110 <= (~(combo2_0101_xxxx_b & combo2_xxxx_0110_b))
    combo3_0101_1000 <= (~(combo2_0101_xxxx_b & combo2_xxxx_1000_b))
    combo3_0101_1011 <= (~(combo2_0101_xxxx_b & combo2_xxxx_1011_b))
    combo3_0101_1111 <= (~(combo2_0101_xxxx_b & (~f[2])))
    combo3_0110_0000 <= (~combo2_0110_xxxx_b)
    combo3_0110_0010 <= (~(combo2_0110_xxxx_b & combo2_xxxx_0010_b))
    combo3_0110_0011 <= (~(combo2_0110_xxxx_b & combo2_xxxx_0011_b))
    combo3_0110_0110 <= combo2_0110
    combo3_0110_0111 <= (~(combo2_0110_xxxx_b & combo2_xxxx_0111_b))
    combo3_0110_1000 <= (~(combo2_0110_xxxx_b & combo2_xxxx_1000_b))
    combo3_0110_1010 <= (~(combo2_0110_xxxx_b & combo2_xxxx_1010_b))
    combo3_0110_1011 <= (~(combo2_0110_xxxx_b & combo2_xxxx_1011_b))
    combo3_0110_1100 <= (~(combo2_0110_xxxx_b & combo2_xxxx_1100_b))
    combo3_0110_1101 <= (~(combo2_0110_xxxx_b & combo2_xxxx_1101_b))
    combo3_0111_0000 <= (~combo2_0111_xxxx_b)
    combo3_0111_0001 <= (~(combo2_0111_xxxx_b & combo2_xxxx_0001_b))
    combo3_0111_0101 <= (~(combo2_0111_xxxx_b & combo2_xxxx_0101_b))
    combo3_0111_0110 <= (~(combo2_0111_xxxx_b & combo2_xxxx_0110_b))
    combo3_0111_1000 <= (~(combo2_0111_xxxx_b & combo2_xxxx_1000_b))
    combo3_0111_1001 <= (~(combo2_0111_xxxx_b & combo2_xxxx_1001_b))
    combo3_0111_1010 <= (~(combo2_0111_xxxx_b & combo2_xxxx_1010_b))
    combo3_0111_1011 <= (~(combo2_0111_xxxx_b & combo2_xxxx_1011_b))
    combo3_0111_1101 <= (~(combo2_0111_xxxx_b & combo2_xxxx_1101_b))
    combo3_0111_1111 <= (~(combo2_0111_xxxx_b & (~f[2])))
    combo3_1000_0000 <= (~combo2_1000_xxxx_b)
    combo3_1000_0001 <= (~(combo2_1000_xxxx_b & combo2_xxxx_0001_b))
    combo3_1000_0011 <= (~(combo2_1000_xxxx_b & combo2_xxxx_0011_b))
    combo3_1000_0100 <= (~(combo2_1000_xxxx_b & combo2_xxxx_0100_b))
    combo3_1000_0101 <= (~(combo2_1000_xxxx_b & combo2_xxxx_0101_b))
    combo3_1000_1010 <= (~(combo2_1000_xxxx_b & combo2_xxxx_1010_b))
    combo3_1000_1100 <= (~(combo2_1000_xxxx_b & combo2_xxxx_1100_b))
    combo3_1000_1101 <= (~(combo2_1000_xxxx_b & combo2_xxxx_1101_b))
    combo3_1001_0100 <= (~(combo2_1001_xxxx_b & combo2_xxxx_0100_b))
    combo3_1001_0110 <= (~(combo2_1001_xxxx_b & combo2_xxxx_0110_b))
    combo3_1001_0111 <= (~(combo2_1001_xxxx_b & combo2_xxxx_0111_b))
    combo3_1001_1000 <= (~(combo2_1001_xxxx_b & combo2_xxxx_1000_b))
    combo3_1001_1001 <= combo2_1001
    combo3_1001_1010 <= (~(combo2_1001_xxxx_b & combo2_xxxx_1010_b))
    combo3_1001_1011 <= (~(combo2_1001_xxxx_b & combo2_xxxx_1011_b))
    combo3_1001_1111 <= (~(combo2_1001_xxxx_b & (~f[2])))
    combo3_1010_0100 <= (~(combo2_1010_xxxx_b & combo2_xxxx_0100_b))
    combo3_1010_0110 <= (~(combo2_1010_xxxx_b & combo2_xxxx_0110_b))
    combo3_1010_1000 <= (~(combo2_1010_xxxx_b & combo2_xxxx_1000_b))
    combo3_1010_1001 <= (~(combo2_1010_xxxx_b & combo2_xxxx_1001_b))
    combo3_1010_1010 <= combo2_1010
    combo3_1010_1011 <= (~(combo2_1010_xxxx_b & combo2_xxxx_1011_b))
    combo3_1010_1100 <= (~(combo2_1010_xxxx_b & combo2_xxxx_1100_b))
    combo3_1010_1101 <= (~(combo2_1010_xxxx_b & combo2_xxxx_1101_b))
    combo3_1011_0010 <= (~(combo2_1011_xxxx_b & combo2_xxxx_0010_b))
    combo3_1011_0011 <= (~(combo2_1011_xxxx_b & combo2_xxxx_0011_b))
    combo3_1011_0100 <= (~(combo2_1011_xxxx_b & combo2_xxxx_0100_b))
    combo3_1011_0101 <= (~(combo2_1011_xxxx_b & combo2_xxxx_0101_b))
    combo3_1011_0110 <= (~(combo2_1011_xxxx_b & combo2_xxxx_0110_b))
    combo3_1011_0111 <= (~(combo2_1011_xxxx_b & combo2_xxxx_0111_b))
    combo3_1100_0000 <= (~combo2_1100_xxxx_b)
    combo3_1100_0001 <= (~(combo2_1100_xxxx_b & combo2_xxxx_0001_b))
    combo3_1100_0010 <= (~(combo2_1100_xxxx_b & combo2_xxxx_0010_b))
    combo3_1100_0011 <= (~(combo2_1100_xxxx_b & combo2_xxxx_0011_b))
    combo3_1100_0100 <= (~(combo2_1100_xxxx_b & combo2_xxxx_0100_b))
    combo3_1100_0111 <= (~(combo2_1100_xxxx_b & combo2_xxxx_0111_b))
    combo3_1100_1000 <= (~(combo2_1100_xxxx_b & combo2_xxxx_1000_b))
    combo3_1100_1001 <= (~(combo2_1100_xxxx_b & combo2_xxxx_1001_b))
    combo3_1100_1010 <= (~(combo2_1100_xxxx_b & combo2_xxxx_1010_b))
    combo3_1100_1101 <= (~(combo2_1100_xxxx_b & combo2_xxxx_1101_b))
    combo3_1100_1110 <= (~(combo2_1100_xxxx_b & combo2_xxxx_1110_b))
    combo3_1100_1111 <= (~(combo2_1100_xxxx_b & (~f[2])))
    combo3_1101_0010 <= (~(combo2_1101_xxxx_b & combo2_xxxx_0010_b))
    combo3_1101_0011 <= (~(combo2_1101_xxxx_b & combo2_xxxx_0011_b))
    combo3_1101_0100 <= (~(combo2_1101_xxxx_b & combo2_xxxx_0100_b))
    combo3_1101_0101 <= (~(combo2_1101_xxxx_b & combo2_xxxx_0101_b))
    combo3_1101_0110 <= (~(combo2_1101_xxxx_b & combo2_xxxx_0110_b))
    combo3_1101_0111 <= (~(combo2_1101_xxxx_b & combo2_xxxx_0111_b))
    combo3_1101_1100 <= (~(combo2_1101_xxxx_b & combo2_xxxx_1100_b))
    combo3_1101_1101 <= combo2_1101
    combo3_1101_1110 <= (~(combo2_1101_xxxx_b & combo2_xxxx_1110_b))
    combo3_1110_0000 <= (~combo2_1110_xxxx_b)
    combo3_1110_0100 <= (~(combo2_1110_xxxx_b & combo2_xxxx_0100_b))
    combo3_1110_0101 <= (~(combo2_1110_xxxx_b & combo2_xxxx_0101_b))
    combo3_1110_0110 <= (~(combo2_1110_xxxx_b & combo2_xxxx_0110_b))
    combo3_1110_1000 <= (~(combo2_1110_xxxx_b & combo2_xxxx_1000_b))
    combo3_1110_1010 <= (~(combo2_1110_xxxx_b & combo2_xxxx_1010_b))
    combo3_1110_1101 <= (~(combo2_1110_xxxx_b & combo2_xxxx_1101_b))
    combo3_1111_0000 <= (~f[2])
    combo3_1111_0001 <= (~(f[2] & combo2_xxxx_0001_b))
    combo3_1111_0010 <= (~(f[2] & combo2_xxxx_0010_b))
    combo3_1111_0100 <= (~(f[2] & combo2_xxxx_0100_b))
    combo3_1111_1000 <= (~(f[2] & combo2_xxxx_1000_b))
    combo3_1111_1001 <= (~(f[2] & combo2_xxxx_1001_b))
    combo3_1111_1010 <= (~(f[2] & combo2_xxxx_1010_b))
    combo3_1111_1100 <= (~(f[2] & combo2_xxxx_1100_b))
    combo3_1111_1110 <= (~(f[2] & combo2_xxxx_1110_b))
    est <= e
    rng <= r
    e_00_b_5_5 <= (~(dcd_010 & combo3_1111_1100))
    e_00_b_6_6 <= (~dcd_001)
    e_00_b_7_7 <= (~dcd_000)
    e_00_b <= cat(
      e_00_b_7_7, e_00_b_6_6, e_00_b_5_5, lit(1, width: 1), lit(1, width: 1), lit(1, width: 1),
      lit(1, width: 1), lit(1, width: 1)
    )
    _e_0_0_1 = ((((((e_19_b_7_7 & e_19_b_6_6) & e_19_b_5_5) & e_19_b_4_4) & e_19_b_3_3) & e_19_b_2_2) & e_19_b_1_1)
    e_0_0 <= (~(_e_0_0_1 & e_19_b_0_0))
    _e_1_1_2 = ((((((e_18_b_7_7 & e_18_b_6_6) & e_18_b_5_5) & e_18_b_4_4) & e_18_b_3_3) & e_18_b_2_2) & e_18_b_1_1)
    e_1_1 <= (~(_e_1_1_2 & lit(1, width: 1)))
    _e_2_2_3 = ((((((e_17_b_7_7 & e_17_b_6_6) & e_17_b_5_5) & e_17_b_4_4) & e_17_b_3_3) & e_17_b_2_2) & e_17_b_1_1)
    e_2_2 <= (~(_e_2_2_3 & e_17_b_0_0))
    _e_3_3_4 = ((((((e_16_b_7_7 & e_16_b_6_6) & e_16_b_5_5) & e_16_b_4_4) & e_16_b_3_3) & e_16_b_2_2) & e_16_b_1_1)
    e_3_3 <= (~(_e_3_3_4 & e_16_b_0_0))
    _e_4_4_5 = ((((((e_15_b_7_7 & e_15_b_6_6) & e_15_b_5_5) & e_15_b_4_4) & e_15_b_3_3) & e_15_b_2_2) & e_15_b_1_1)
    e_4_4 <= (~(_e_4_4_5 & e_15_b_0_0))
    _e_5_5_6 = ((((((e_14_b_7_7 & e_14_b_6_6) & e_14_b_5_5) & e_14_b_4_4) & e_14_b_3_3) & e_14_b_2_2) & e_14_b_1_1)
    e_5_5 <= (~(_e_5_5_6 & e_14_b_0_0))
    _e_6_6_7 = ((((((e_13_b_7_7 & e_13_b_6_6) & e_13_b_5_5) & e_13_b_4_4) & e_13_b_3_3) & e_13_b_2_2) & e_13_b_1_1)
    e_6_6 <= (~(_e_6_6_7 & e_13_b_0_0))
    _e_7_7_8 = ((((((e_12_b_7_7 & e_12_b_6_6) & e_12_b_5_5) & e_12_b_4_4) & e_12_b_3_3) & e_12_b_2_2) & e_12_b_1_1)
    e_7_7 <= (~(_e_7_7_8 & e_12_b_0_0))
    _e_8_8_9 = ((((((e_11_b_7_7 & e_11_b_6_6) & e_11_b_5_5) & e_11_b_4_4) & e_11_b_3_3) & e_11_b_2_2) & e_11_b_1_1)
    e_8_8 <= (~(_e_8_8_9 & e_11_b_0_0))
    _e_9_9_10 = ((((((e_10_b_7_7 & e_10_b_6_6) & e_10_b_5_5) & e_10_b_4_4) & e_10_b_3_3) & e_10_b_2_2) & e_10_b_1_1)
    e_9_9 <= (~(_e_9_9_10 & e_10_b_0_0))
    _e_10_10_11 = ((((((e_09_b_7_7 & e_09_b_6_6) & e_09_b_5_5) & e_09_b_4_4) & e_09_b_3_3) & e_09_b_2_2) & e_09_b_1_1)
    e_10_10 <= (~(_e_10_10_11 & e_09_b_0_0))
    _e_11_11_12 = ((((((e_08_b_7_7 & e_08_b_6_6) & e_08_b_5_5) & e_08_b_4_4) & e_08_b_3_3) & e_08_b_2_2) & e_08_b_1_1)
    e_11_11 <= (~(_e_11_11_12 & e_08_b_0_0))
    _e_12_12_13 = ((((((e_07_b_7_7 & e_07_b_6_6) & e_07_b_5_5) & lit(1, width: 1)) & e_07_b_3_3) & e_07_b_2_2) & e_07_b_1_1)
    e_12_12 <= (~(_e_12_12_13 & e_07_b_0_0))
    _e_13_13_14 = ((((((e_06_b_7_7 & e_06_b_6_6) & e_06_b_5_5) & lit(1, width: 1)) & e_06_b_3_3) & e_06_b_2_2) & e_06_b_1_1)
    e_13_13 <= (~(_e_13_13_14 & e_06_b_0_0))
    _e_14_14_15 = ((((((e_05_b_7_7 & e_05_b_6_6) & e_05_b_5_5) & e_05_b_4_4) & e_05_b_3_3) & e_05_b_2_2) & e_05_b_1_1)
    e_14_14 <= (~(_e_14_14_15 & e_05_b_0_0))
    _e_15_15_16 = ((((((e_04_b_7_7 & e_04_b_6_6) & e_04_b_5_5) & e_04_b_4_4) & e_04_b_3_3) & e_04_b_2_2) & e_04_b_1_1)
    e_15_15 <= (~(_e_15_15_16 & e_04_b_0_0))
    _e_16_16_17 = ((((((e_03_b_7_7 & e_03_b_6_6) & e_03_b_5_5) & e_03_b_4_4) & e_03_b_3_3) & e_03_b_2_2) & e_03_b_1_1)
    e_16_16 <= (~(_e_16_16_17 & e_03_b_0_0))
    _e_17_17_18 = ((((((e_02_b_7_7 & e_02_b_6_6) & e_02_b_5_5) & e_02_b_4_4) & e_02_b_3_3) & e_02_b_2_2) & e_02_b_1_1)
    e_17_17 <= (~(_e_17_17_18 & lit(1, width: 1)))
    _e_18_18_19 = ((((((e_01_b_7_7 & e_01_b_6_6) & e_01_b_5_5) & e_01_b_4_4) & e_01_b_3_3) & lit(1, width: 1)) & lit(1, width: 1))
    e_18_18 <= (~(_e_18_18_19 & lit(1, width: 1)))
    _e_19_19_20 = (((((e_00_b_7_7 & e_00_b_6_6) & e_00_b_5_5) & lit(1, width: 1)) & lit(1, width: 1)) & lit(1, width: 1))
    e_19_19 <= (~((_e_19_19_20 & lit(1, width: 1)) & lit(1, width: 1)))
    e <= cat(
      e_19_19, e_18_18, e_17_17, e_16_16, e_15_15, e_14_14, e_13_13, e_12_12, e_11_11, e_10_10, e_9_9,
      e_8_8, e_7_7, e_6_6, e_5_5, e_4_4, e_3_3, e_2_2, e_1_1, e_0_0
    )
    e_01_b_3_3 <= (~(dcd_100 & combo3_1111_1110))
    e_01_b_4_4 <= (~dcd_011)
    e_01_b_5_5 <= (~(dcd_010 & combo3_0000_0011))
    e_01_b_6_6 <= (~(dcd_001 & combo3_1100_0000))
    e_01_b_7_7 <= (~dcd_000)
    e_01_b <= cat(
      e_01_b_7_7, e_01_b_6_6, e_01_b_5_5, e_01_b_4_4, e_01_b_3_3, lit(1, width: 1), lit(1, width: 1),
      lit(1, width: 1)
    )
    e_02_b_1_1 <= (~(dcd_110 & combo3_1100_0000))
    e_02_b_2_2 <= (~dcd_101)
    e_02_b_3_3 <= (~(dcd_100 & combo3_0000_0001))
    e_02_b_4_4 <= (~(dcd_011 & combo3_1111_1100))
    e_02_b_5_5 <= (~(dcd_010 & combo3_0000_0011))
    e_02_b_6_6 <= (~(dcd_001 & combo3_0011_1110))
    e_02_b_7_7 <= (~(dcd_000 & combo3_1111_1000))
    e_02_b <= cat(
      e_02_b_7_7, e_02_b_6_6, e_02_b_5_5, e_02_b_4_4, e_02_b_3_3, e_02_b_2_2, e_02_b_1_1,
      lit(1, width: 1)
    )
    e_03_b_0_0 <= (~(dcd_111 & combo3_1000_0000))
    e_03_b_1_1 <= (~(dcd_110 & combo3_0011_1111))
    e_03_b_2_2 <= (~(dcd_101 & combo3_1111_0000))
    e_03_b_3_3 <= (~(dcd_100 & combo3_1100_0001))
    e_03_b_4_4 <= (~(dcd_011 & combo3_1100_0011))
    e_03_b_5_5 <= (~(dcd_010 & combo3_1100_0011))
    e_03_b_6_6 <= (~(dcd_001 & combo3_0011_0001))
    e_03_b_7_7 <= (~(dcd_000 & combo3_1110_0110))
    e_03_b <= cat(
      e_03_b_7_7, e_03_b_6_6, e_03_b_5_5, e_03_b_4_4, e_03_b_3_3, e_03_b_2_2, e_03_b_1_1, e_03_b_0_0
    )
    e_04_b_0_0 <= (~(dcd_111 & combo3_0111_1000))
    e_04_b_1_1 <= (~(dcd_110 & combo3_0011_1100))
    e_04_b_2_2 <= (~(dcd_101 & combo3_1100_1110))
    e_04_b_3_3 <= (~(dcd_100 & combo3_0011_0001))
    e_04_b_4_4 <= (~(dcd_011 & combo3_0011_0011))
    e_04_b_5_5 <= (~(dcd_010 & combo3_1011_0011))
    e_04_b_6_6 <= (~(dcd_001 & combo3_0010_1101))
    e_04_b_7_7 <= (~(dcd_000 & combo3_1101_0101))
    e_04_b <= cat(
      e_04_b_7_7, e_04_b_6_6, e_04_b_5_5, e_04_b_4_4, e_04_b_3_3, e_04_b_2_2, e_04_b_1_1, e_04_b_0_0
    )
    e_05_b_0_0 <= (~(dcd_111 & combo3_0110_0110))
    e_05_b_1_1 <= (~(dcd_110 & combo3_1011_0010))
    e_05_b_2_2 <= (~(dcd_101 & combo3_0010_1101))
    e_05_b_3_3 <= (~(dcd_100 & combo3_1010_1101))
    e_05_b_4_4 <= (~(dcd_011 & combo3_1010_1010))
    e_05_b_5_5 <= (~(dcd_010 & combo3_0110_1010))
    e_05_b_6_6 <= (~(dcd_001 & combo3_1001_1011))
    e_05_b_7_7 <= (~(dcd_000 & combo3_1000_0011))
    e_05_b <= cat(
      e_05_b_7_7, e_05_b_6_6, e_05_b_5_5, e_05_b_4_4, e_05_b_3_3, e_05_b_2_2, e_05_b_1_1, e_05_b_0_0
    )
    e_06_b_0_0 <= (~(dcd_111 & combo3_0101_0101))
    e_06_b_1_1 <= (~(dcd_110 & combo3_0010_1001))
    e_06_b_2_2 <= (~(dcd_101 & combo3_1001_1001))
    e_06_b_3_3 <= (~(dcd_100 & combo3_0011_1001))
    e_06_b_5_5 <= (~(dcd_010 & combo3_0011_1000))
    e_06_b_6_6 <= (~(dcd_001 & combo3_1010_1001))
    e_06_b_7_7 <= (~(dcd_000 & combo3_1000_0100))
    e_06_b <= cat(
      e_06_b_7_7, e_06_b_6_6, e_06_b_5_5, lit(1, width: 1), e_06_b_3_3, e_06_b_2_2, e_06_b_1_1,
      e_06_b_0_0
    )
    e_07_b_0_0 <= (~(dcd_111 & combo3_1000_0000))
    e_07_b_1_1 <= (~(dcd_110 & combo3_0110_0011))
    e_07_b_2_2 <= (~(dcd_101 & combo3_1010_1011))
    e_07_b_3_3 <= (~(dcd_100 & combo3_1100_1010))
    e_07_b_5_5 <= (~(dcd_010 & combo3_1010_0110))
    e_07_b_6_6 <= (~(dcd_001 & combo3_1000_1100))
    e_07_b_7_7 <= (~(dcd_000 & combo3_1001_1001))
    e_07_b <= cat(
      e_07_b_7_7, e_07_b_6_6, e_07_b_5_5, lit(1, width: 1), e_07_b_3_3, e_07_b_2_2, e_07_b_1_1,
      e_07_b_0_0
    )
    e_08_b_0_0 <= (~(dcd_111 & combo3_0110_0000))
    e_08_b_1_1 <= (~(dcd_110 & combo3_1101_0010))
    e_08_b_2_2 <= (~(dcd_101 & combo3_0000_0110))
    e_08_b_3_3 <= (~(dcd_100 & combo3_0101_1000))
    e_08_b_4_4 <= (~(dcd_011 & combo3_0000_0011))
    e_08_b_5_5 <= (~(dcd_010 & combo3_1111_0001))
    e_08_b_6_6 <= (~(dcd_001 & combo3_0111_0101))
    e_08_b_7_7 <= (~(dcd_000 & combo3_1000_1101))
    e_08_b <= cat(
      e_08_b_7_7, e_08_b_6_6, e_08_b_5_5, e_08_b_4_4, e_08_b_3_3, e_08_b_2_2, e_08_b_1_1, e_08_b_0_0
    )
    e_09_b_0_0 <= (~(dcd_111 & combo3_0101_0000))
    e_09_b_1_1 <= (~(dcd_110 & combo3_0111_1001))
    e_09_b_2_2 <= (~(dcd_101 & combo3_0000_1010))
    e_09_b_3_3 <= (~(dcd_100 & combo3_1111_0100))
    e_09_b_4_4 <= (~(dcd_011 & combo3_1000_0101))
    e_09_b_5_5 <= (~(dcd_010 & combo3_0001_0100))
    e_09_b_6_6 <= (~(dcd_001 & combo3_0111_0001))
    e_09_b_7_7 <= (~(dcd_000 & combo3_1010_1100))
    e_09_b <= cat(
      e_09_b_7_7, e_09_b_6_6, e_09_b_5_5, e_09_b_4_4, e_09_b_3_3, e_09_b_2_2, e_09_b_1_1, e_09_b_0_0
    )
    e_10_b_0_0 <= (~(dcd_111 & combo3_0001_1100))
    e_10_b_1_1 <= (~(dcd_110 & combo3_0111_1010))
    e_10_b_2_2 <= (~(dcd_101 & combo3_0001_1011))
    e_10_b_3_3 <= (~(dcd_100 & combo3_0001_1110))
    e_10_b_4_4 <= (~(dcd_011 & combo3_0100_1001))
    e_10_b_5_5 <= (~(dcd_010 & combo3_0000_0101))
    e_10_b_6_6 <= (~(dcd_001 & combo3_0001_1000))
    e_10_b_7_7 <= (~(dcd_000 & combo3_1010_0100))
    e_10_b <= cat(
      e_10_b_7_7, e_10_b_6_6, e_10_b_5_5, e_10_b_4_4, e_10_b_3_3, e_10_b_2_2, e_10_b_1_1, e_10_b_0_0
    )
    e_11_b_0_0 <= (~(dcd_111 & combo3_0010_1000))
    e_11_b_1_1 <= (~(dcd_110 & combo3_0100_1001))
    e_11_b_2_2 <= (~(dcd_101 & combo3_0011_0101))
    e_11_b_3_3 <= (~(dcd_100 & combo3_1011_0011))
    e_11_b_4_4 <= (~(dcd_011 & combo3_1011_0110))
    e_11_b_5_5 <= (~(dcd_010 & combo3_1010_1100))
    e_11_b_6_6 <= (~(dcd_001 & combo3_1100_0010))
    e_11_b_7_7 <= (~(dcd_000 & combo3_1110_1010))
    e_11_b <= cat(
      e_11_b_7_7, e_11_b_6_6, e_11_b_5_5, e_11_b_4_4, e_11_b_3_3, e_11_b_2_2, e_11_b_1_1, e_11_b_0_0
    )
    e_12_b_0_0 <= (~(dcd_111 & combo3_1100_1010))
    e_12_b_1_1 <= (~(dcd_110 & combo3_1011_0111))
    e_12_b_2_2 <= (~(dcd_101 & combo3_1111_0100))
    e_12_b_3_3 <= (~(dcd_100 & combo3_0111_1111))
    e_12_b_4_4 <= (~(dcd_011 & combo3_1100_1001))
    e_12_b_5_5 <= (~(dcd_010 & combo3_0010_0100))
    e_12_b_6_6 <= (~(dcd_001 & combo3_1110_0100))
    e_12_b_7_7 <= (~(dcd_000 & combo3_1111_1010))
    e_12_b <= cat(
      e_12_b_7_7, e_12_b_6_6, e_12_b_5_5, e_12_b_4_4, e_12_b_3_3, e_12_b_2_2, e_12_b_1_1, e_12_b_0_0
    )
    e_13_b_0_0 <= (~(dcd_111 & combo3_1001_1010))
    e_13_b_1_1 <= (~(dcd_110 & combo3_1111_1110))
    e_13_b_2_2 <= (~(dcd_101 & combo3_1110_1000))
    e_13_b_3_3 <= (~(dcd_100 & combo3_0100_0011))
    e_13_b_4_4 <= (~(dcd_011 & combo3_0000_0110))
    e_13_b_5_5 <= (~(dcd_010 & combo3_1101_1100))
    e_13_b_6_6 <= (~(dcd_001 & combo3_0101_1011))
    e_13_b_7_7 <= (~(dcd_000 & combo3_1001_1000))
    e_13_b <= cat(
      e_13_b_7_7, e_13_b_6_6, e_13_b_5_5, e_13_b_4_4, e_13_b_3_3, e_13_b_2_2, e_13_b_1_1, e_13_b_0_0
    )
    e_14_b_0_0 <= (~(dcd_111 & combo3_0110_1000))
    e_14_b_1_1 <= (~(dcd_110 & combo3_1100_1000))
    e_14_b_2_2 <= (~(dcd_101 & combo3_1101_0100))
    e_14_b_3_3 <= (~(dcd_100 & combo3_0010_1101))
    e_14_b_4_4 <= (~(dcd_011 & combo3_0111_0000))
    e_14_b_5_5 <= (~(dcd_010 & combo3_0101_0000))
    e_14_b_6_6 <= (~(dcd_001 & combo3_0010_0110))
    e_14_b_7_7 <= (~(dcd_000 & combo3_0101_0100))
    e_14_b <= cat(
      e_14_b_7_7, e_14_b_6_6, e_14_b_5_5, e_14_b_4_4, e_14_b_3_3, e_14_b_2_2, e_14_b_1_1, e_14_b_0_0
    )
    e_15_b_0_0 <= (~(dcd_111 & combo3_1110_0000))
    e_15_b_1_1 <= (~(dcd_110 & combo3_0100_1110))
    e_15_b_2_2 <= (~(dcd_101 & combo3_1110_0101))
    e_15_b_3_3 <= (~(dcd_100 & combo3_1001_0110))
    e_15_b_4_4 <= (~(dcd_011 & combo3_1000_0001))
    e_15_b_5_5 <= (~(dcd_010 & combo3_1101_0110))
    e_15_b_6_6 <= (~(dcd_001 & combo3_0010_0000))
    e_15_b_7_7 <= (~(dcd_000 & combo3_0101_1011))
    e_15_b <= cat(
      e_15_b_7_7, e_15_b_6_6, e_15_b_5_5, e_15_b_4_4, e_15_b_3_3, e_15_b_2_2, e_15_b_1_1, e_15_b_0_0
    )
    e_16_b_0_0 <= (~(dcd_111 & combo3_0000_0100))
    e_16_b_1_1 <= (~(dcd_110 & combo3_0000_1111))
    e_16_b_2_2 <= (~(dcd_101 & combo3_1110_0100))
    e_16_b_3_3 <= (~(dcd_100 & combo3_0000_0101))
    e_16_b_4_4 <= (~(dcd_011 & combo3_0011_1010))
    e_16_b_5_5 <= (~(dcd_010 & combo3_1001_0111))
    e_16_b_6_6 <= (~(dcd_001 & combo3_0010_0101))
    e_16_b_7_7 <= (~(dcd_000 & combo3_0100_1000))
    e_16_b <= cat(
      e_16_b_7_7, e_16_b_6_6, e_16_b_5_5, e_16_b_4_4, e_16_b_3_3, e_16_b_2_2, e_16_b_1_1, e_16_b_0_0
    )
    e_17_b_0_0 <= (~(dcd_111 & combo3_0100_0110))
    e_17_b_1_1 <= (~(dcd_110 & combo3_1111_0010))
    e_17_b_2_2 <= (~(dcd_101 & combo3_0010_1000))
    e_17_b_3_3 <= (~(dcd_100 & combo3_1101_0011))
    e_17_b_4_4 <= (~(dcd_011 & combo3_0010_0000))
    e_17_b_5_5 <= (~(dcd_010 & combo3_0000_1011))
    e_17_b_6_6 <= (~(dcd_001 & combo3_1100_1111))
    e_17_b_7_7 <= (~(dcd_000 & combo3_0000_1011))
    e_17_b <= cat(
      e_17_b_7_7, e_17_b_6_6, e_17_b_5_5, e_17_b_4_4, e_17_b_3_3, e_17_b_2_2, e_17_b_1_1, e_17_b_0_0
    )
    e_18_b_1_1 <= (~(dcd_110 & combo3_0101_0010))
    e_18_b_2_2 <= (~(dcd_101 & combo3_1001_0100))
    e_18_b_3_3 <= (~(dcd_100 & combo3_0101_0000))
    e_18_b_4_4 <= (~(dcd_011 & combo3_0000_0001))
    e_18_b_5_5 <= (~(dcd_010 & combo3_0000_1010))
    e_18_b_6_6 <= (~(dcd_001 & combo3_1100_1101))
    e_18_b_7_7 <= (~(dcd_000 & combo3_0000_1001))
    e_18_b <= cat(
      e_18_b_7_7, e_18_b_6_6, e_18_b_5_5, e_18_b_4_4, e_18_b_3_3, e_18_b_2_2, e_18_b_1_1,
      lit(1, width: 1)
    )
    e_19_b_0_0 <= (~dcd_111)
    e_19_b_1_1 <= (~dcd_110)
    e_19_b_2_2 <= (~dcd_101)
    e_19_b_3_3 <= (~dcd_100)
    e_19_b_4_4 <= (~dcd_011)
    e_19_b_5_5 <= (~dcd_010)
    e_19_b_6_6 <= (~dcd_001)
    e_19_b_7_7 <= (~(dcd_000 & combo3_0111_1111))
    e_19_b <= cat(
      e_19_b_7_7, e_19_b_6_6, e_19_b_5_5, e_19_b_4_4, e_19_b_3_3, e_19_b_2_2, e_19_b_1_1, e_19_b_0_0
    )
    r_00_b_4_4 <= (~(dcd_011 & combo3_1110_0000))
    r_00_b_5_5 <= (~dcd_010)
    r_00_b_6_6 <= (~dcd_001)
    r_00_b_7_7 <= (~dcd_000)
    r_00_b <= cat(
      r_00_b_7_7, r_00_b_6_6, r_00_b_5_5, r_00_b_4_4, lit(1, width: 1), lit(1, width: 1),
      lit(1, width: 1), lit(1, width: 1)
    )
    _r_0_0_21 = (((((r_14_b_7_7 & lit(1, width: 1)) & lit(1, width: 1)) & lit(1, width: 1)) & lit(1, width: 1)) & lit(1, width: 1))
    r_0_0 <= (~((_r_0_0_21 & lit(1, width: 1)) & lit(1, width: 1)))
    _r_1_1_22 = ((((((r_13_b_7_7 & r_13_b_6_6) & r_13_b_5_5) & r_13_b_4_4) & r_13_b_3_3) & r_13_b_2_2) & r_13_b_1_1)
    r_1_1 <= (~(_r_1_1_22 & r_13_b_0_0))
    _r_2_2_23 = ((((((r_12_b_7_7 & r_12_b_6_6) & r_12_b_5_5) & r_12_b_4_4) & r_12_b_3_3) & r_12_b_2_2) & r_12_b_1_1)
    r_2_2 <= (~(_r_2_2_23 & r_12_b_0_0))
    _r_3_3_24 = ((((((r_11_b_7_7 & r_11_b_6_6) & r_11_b_5_5) & r_11_b_4_4) & r_11_b_3_3) & r_11_b_2_2) & r_11_b_1_1)
    r_3_3 <= (~(_r_3_3_24 & r_11_b_0_0))
    _r_4_4_25 = ((((((r_10_b_7_7 & r_10_b_6_6) & r_10_b_5_5) & r_10_b_4_4) & r_10_b_3_3) & r_10_b_2_2) & r_10_b_1_1)
    r_4_4 <= (~(_r_4_4_25 & r_10_b_0_0))
    _r_5_5_26 = ((((((r_09_b_7_7 & r_09_b_6_6) & r_09_b_5_5) & r_09_b_4_4) & r_09_b_3_3) & r_09_b_2_2) & r_09_b_1_1)
    r_5_5 <= (~(_r_5_5_26 & r_09_b_0_0))
    _r_6_6_27 = ((((((r_08_b_7_7 & r_08_b_6_6) & r_08_b_5_5) & r_08_b_4_4) & r_08_b_3_3) & r_08_b_2_2) & r_08_b_1_1)
    r_6_6 <= (~(_r_6_6_27 & r_08_b_0_0))
    _r_7_7_28 = ((((((r_07_b_7_7 & r_07_b_6_6) & r_07_b_5_5) & r_07_b_4_4) & r_07_b_3_3) & r_07_b_2_2) & r_07_b_1_1)
    r_7_7 <= (~(_r_7_7_28 & r_07_b_0_0))
    _r_8_8_29 = ((((((r_06_b_7_7 & r_06_b_6_6) & r_06_b_5_5) & r_06_b_4_4) & r_06_b_3_3) & r_06_b_2_2) & r_06_b_1_1)
    r_8_8 <= (~(_r_8_8_29 & r_06_b_0_0))
    _r_9_9_30 = ((((((r_05_b_7_7 & r_05_b_6_6) & r_05_b_5_5) & r_05_b_4_4) & r_05_b_3_3) & r_05_b_2_2) & r_05_b_1_1)
    r_9_9 <= (~(_r_9_9_30 & r_05_b_0_0))
    _r_10_10_31 = ((((((r_04_b_7_7 & r_04_b_6_6) & r_04_b_5_5) & r_04_b_4_4) & r_04_b_3_3) & r_04_b_2_2) & r_04_b_1_1)
    r_10_10 <= (~(_r_10_10_31 & r_04_b_0_0))
    _r_11_11_32 = ((((((r_03_b_7_7 & r_03_b_6_6) & r_03_b_5_5) & r_03_b_4_4) & r_03_b_3_3) & r_03_b_2_2) & r_03_b_1_1)
    r_11_11 <= (~(_r_11_11_32 & lit(1, width: 1)))
    _r_12_12_33 = ((((((r_02_b_7_7 & r_02_b_6_6) & r_02_b_5_5) & r_02_b_4_4) & r_02_b_3_3) & r_02_b_2_2) & lit(1, width: 1))
    r_12_12 <= (~(_r_12_12_33 & lit(1, width: 1)))
    _r_13_13_34 = ((((((r_01_b_7_7 & r_01_b_6_6) & lit(1, width: 1)) & r_01_b_4_4) & r_01_b_3_3) & r_01_b_2_2) & r_01_b_1_1)
    r_13_13 <= (~(_r_13_13_34 & r_01_b_0_0))
    _r_14_14_35 = (((((r_00_b_7_7 & r_00_b_6_6) & r_00_b_5_5) & r_00_b_4_4) & lit(1, width: 1)) & lit(1, width: 1))
    r_14_14 <= (~((_r_14_14_35 & lit(1, width: 1)) & lit(1, width: 1)))
    r <= cat(
      r_14_14, r_13_13, r_12_12, r_11_11, r_10_10, r_9_9, r_8_8, r_7_7, r_6_6, r_5_5, r_4_4, r_3_3,
      r_2_2, r_1_1, r_0_0
    )
    r_01_b_0_0 <= (~dcd_111)
    r_01_b_1_1 <= (~dcd_110)
    r_01_b_2_2 <= (~dcd_101)
    r_01_b_3_3 <= (~dcd_100)
    r_01_b_4_4 <= (~(dcd_011 & combo3_0001_1111))
    r_01_b_6_6 <= (~(dcd_001 & combo3_1100_0000))
    r_01_b_7_7 <= (~dcd_000)
    r_01_b <= cat(
      r_01_b_7_7, r_01_b_6_6, lit(1, width: 1), r_01_b_4_4, r_01_b_3_3, r_01_b_2_2, r_01_b_1_1,
      r_01_b_0_0
    )
    r_02_b_2_2 <= (~(dcd_101 & combo3_1000_0000))
    r_02_b_3_3 <= (~dcd_100)
    r_02_b_4_4 <= (~(dcd_011 & combo3_0001_1111))
    r_02_b_5_5 <= (~(dcd_010 & combo3_1000_0000))
    r_02_b_6_6 <= (~(dcd_001 & combo3_0011_1111))
    r_02_b_7_7 <= (~(dcd_000 & combo3_1111_0000))
    r_02_b <= cat(
      r_02_b_7_7, r_02_b_6_6, r_02_b_5_5, r_02_b_4_4, r_02_b_3_3, r_02_b_2_2, lit(1, width: 1),
      lit(1, width: 1)
    )
    r_03_b_1_1 <= (~(dcd_110 & combo3_1100_0000))
    r_03_b_2_2 <= (~(dcd_101 & combo3_0111_1111))
    r_03_b_3_3 <= (~(dcd_100 & combo3_1000_0000))
    r_03_b_4_4 <= (~(dcd_011 & combo3_0001_1111))
    r_03_b_5_5 <= (~(dcd_010 & combo3_0111_1000))
    r_03_b_6_6 <= (~(dcd_001 & combo3_0011_1000))
    r_03_b_7_7 <= (~(dcd_000 & combo3_1100_1110))
    r_03_b <= cat(
      r_03_b_7_7, r_03_b_6_6, r_03_b_5_5, r_03_b_4_4, r_03_b_3_3, r_03_b_2_2, r_03_b_1_1,
      lit(1, width: 1)
    )
    r_04_b_0_0 <= (~(dcd_111 & combo3_1000_0000))
    r_04_b_1_1 <= (~(dcd_110 & combo3_0011_1111))
    r_04_b_2_2 <= (~(dcd_101 & combo3_0111_1000))
    r_04_b_3_3 <= (~(dcd_100 & combo3_0111_0000))
    r_04_b_4_4 <= (~(dcd_011 & combo3_0001_1000))
    r_04_b_5_5 <= (~(dcd_010 & combo3_0110_0111))
    r_04_b_6_6 <= (~(dcd_001 & combo3_0010_0110))
    r_04_b_7_7 <= (~(dcd_000 & combo3_1010_1101))
    r_04_b <= cat(
      r_04_b_7_7, r_04_b_6_6, r_04_b_5_5, r_04_b_4_4, r_04_b_3_3, r_04_b_2_2, r_04_b_1_1, r_04_b_0_0
    )
    r_05_b_0_0 <= (~(dcd_111 & combo3_0111_0000))
    r_05_b_1_1 <= (~(dcd_110 & combo3_0011_1000))
    r_05_b_2_2 <= (~(dcd_101 & combo3_0110_0111))
    r_05_b_3_3 <= (~(dcd_100 & combo3_0110_1100))
    r_05_b_4_4 <= (~(dcd_011 & combo3_1001_0110))
    r_05_b_5_5 <= (~(dcd_010 & combo3_0101_0110))
    r_05_b_6_6 <= (~(dcd_001 & combo3_1011_0101))
    r_05_b_7_7 <= (~(dcd_000 & combo3_1111_1001))
    r_05_b <= cat(
      r_05_b_7_7, r_05_b_6_6, r_05_b_5_5, r_05_b_4_4, r_05_b_3_3, r_05_b_2_2, r_05_b_1_1, r_05_b_0_0
    )
    r_06_b_0_0 <= (~(dcd_111 & combo3_0100_1100))
    r_06_b_1_1 <= (~(dcd_110 & combo3_1011_0110))
    r_06_b_2_2 <= (~(dcd_101 & combo3_0101_0100))
    r_06_b_3_3 <= (~(dcd_100 & combo3_0100_1010))
    r_06_b_4_4 <= (~(dcd_011 & combo3_0100_1101))
    r_06_b_5_5 <= (~(dcd_010 & combo3_0011_1100))
    r_06_b_6_6 <= (~(dcd_001 & combo3_1101_1110))
    r_06_b_7_7 <= (~(dcd_000 & combo3_0001_1010))
    r_06_b <= cat(
      r_06_b_7_7, r_06_b_6_6, r_06_b_5_5, r_06_b_4_4, r_06_b_3_3, r_06_b_2_2, r_06_b_1_1, r_06_b_0_0
    )
    r_07_b_0_0 <= (~(dcd_111 & combo3_0110_1010))
    r_07_b_1_1 <= (~(dcd_110 & combo3_0110_1101))
    r_07_b_2_2 <= (~(dcd_101 & combo3_0000_1110))
    r_07_b_3_3 <= (~(dcd_100 & combo3_0001_1111))
    r_07_b_4_4 <= (~(dcd_011 & combo3_1001_0110))
    r_07_b_5_5 <= (~(dcd_010 & combo3_1100_0100))
    r_07_b_6_6 <= (~(dcd_001 & combo3_1001_1001))
    r_07_b_7_7 <= (~(dcd_000 & combo3_0010_1101))
    r_07_b <= cat(
      r_07_b_7_7, r_07_b_6_6, r_07_b_5_5, r_07_b_4_4, r_07_b_3_3, r_07_b_2_2, r_07_b_1_1, r_07_b_0_0
    )
    r_08_b_0_0 <= (~(dcd_111 & combo3_0011_1111))
    r_08_b_1_1 <= (~(dcd_110 & combo3_1011_0110))
    r_08_b_2_2 <= (~(dcd_101 & combo3_0001_0010))
    r_08_b_3_3 <= (~(dcd_100 & combo3_1001_1111))
    r_08_b_4_4 <= (~(dcd_011 & combo3_1100_1101))
    r_08_b_5_5 <= (~(dcd_010 & combo3_1100_1001))
    r_08_b_6_6 <= (~(dcd_001 & combo3_1011_0101))
    r_08_b_7_7 <= (~(dcd_000 & combo3_0000_0010))
    r_08_b <= cat(
      r_08_b_7_7, r_08_b_6_6, r_08_b_5_5, r_08_b_4_4, r_08_b_3_3, r_08_b_2_2, r_08_b_1_1, r_08_b_0_0
    )
    r_09_b_0_0 <= (~(dcd_111 & combo3_0011_0000))
    r_09_b_1_1 <= (~(dcd_110 & combo3_1110_1101))
    r_09_b_2_2 <= (~(dcd_101 & combo3_0010_0111))
    r_09_b_3_3 <= (~(dcd_100 & combo3_0101_1111))
    r_09_b_4_4 <= (~(dcd_011 & combo3_1100_0111))
    r_09_b_5_5 <= (~(dcd_010 & combo3_1101_1101))
    r_09_b_6_6 <= (~(dcd_001 & combo3_0011_0001))
    r_09_b_7_7 <= (~(dcd_000 & combo3_0100_1010))
    r_09_b <= cat(
      r_09_b_7_7, r_09_b_6_6, r_09_b_5_5, r_09_b_4_4, r_09_b_3_3, r_09_b_2_2, r_09_b_1_1, r_09_b_0_0
    )
    r_10_b_0_0 <= (~(dcd_111 & combo3_1010_1000))
    r_10_b_1_1 <= (~(dcd_110 & combo3_0110_0111))
    r_10_b_2_2 <= (~(dcd_101 & combo3_0111_0110))
    r_10_b_3_3 <= (~(dcd_100 & combo3_0001_0001))
    r_10_b_4_4 <= (~(dcd_011 & combo3_1101_0111))
    r_10_b_5_5 <= (~(dcd_010 & combo3_0001_0111))
    r_10_b_6_6 <= (~(dcd_001 & combo3_0011_1011))
    r_10_b_7_7 <= (~(dcd_000 & combo3_0111_1010))
    r_10_b <= cat(
      r_10_b_7_7, r_10_b_6_6, r_10_b_5_5, r_10_b_4_4, r_10_b_3_3, r_10_b_2_2, r_10_b_1_1, r_10_b_0_0
    )
    r_11_b_0_0 <= (~(dcd_111 & combo3_1000_0100))
    r_11_b_1_1 <= (~(dcd_110 & combo3_1011_0100))
    r_11_b_2_2 <= (~(dcd_101 & combo3_0111_1101))
    r_11_b_3_3 <= (~(dcd_100 & combo3_1010_1000))
    r_11_b_4_4 <= (~(dcd_011 & combo3_0001_0101))
    r_11_b_5_5 <= (~(dcd_010 & combo3_1110_1101))
    r_11_b_6_6 <= (~(dcd_001 & combo3_0101_0100))
    r_11_b_7_7 <= (~(dcd_000 & combo3_0000_1111))
    r_11_b <= cat(
      r_11_b_7_7, r_11_b_6_6, r_11_b_5_5, r_11_b_4_4, r_11_b_3_3, r_11_b_2_2, r_11_b_1_1, r_11_b_0_0
    )
    r_12_b_0_0 <= (~(dcd_111 & combo3_0100_0000))
    r_12_b_1_1 <= (~(dcd_110 & combo3_1011_0011))
    r_12_b_2_2 <= (~(dcd_101 & combo3_0001_0001))
    r_12_b_3_3 <= (~(dcd_100 & combo3_1101_0110))
    r_12_b_4_4 <= (~(dcd_011 & combo3_0111_1011))
    r_12_b_5_5 <= (~(dcd_010 & combo3_0100_1000))
    r_12_b_6_6 <= (~(dcd_001 & combo3_0110_1011))
    r_12_b_7_7 <= (~(dcd_000 & combo3_1100_1111))
    r_12_b <= cat(
      r_12_b_7_7, r_12_b_6_6, r_12_b_5_5, r_12_b_4_4, r_12_b_3_3, r_12_b_2_2, r_12_b_1_1, r_12_b_0_0
    )
    r_13_b_0_0 <= (~(dcd_111 & combo3_1000_1010))
    r_13_b_1_1 <= (~(dcd_110 & combo3_0100_0011))
    r_13_b_2_2 <= (~(dcd_101 & combo3_1101_0100))
    r_13_b_3_3 <= (~(dcd_100 & combo3_0110_0010))
    r_13_b_4_4 <= (~(dcd_011 & combo3_0001_1000))
    r_13_b_5_5 <= (~(dcd_010 & combo3_0101_1011))
    r_13_b_6_6 <= (~(dcd_001 & combo3_0011_1100))
    r_13_b_7_7 <= (~(dcd_000 & combo3_0101_0001))
    r_13_b <= cat(
      r_13_b_7_7, r_13_b_6_6, r_13_b_5_5, r_13_b_4_4, r_13_b_3_3, r_13_b_2_2, r_13_b_1_1, r_13_b_0_0
    )
    r_14_b_7_7 <= (~(dcd_000 & combo3_1000_0000))
    r_14_b <= cat(
      r_14_b_7_7, lit(1, width: 1), lit(1, width: 1), lit(1, width: 1), lit(1, width: 1),
      lit(1, width: 1), lit(1, width: 1), lit(1, width: 1)
    )
  end
end
