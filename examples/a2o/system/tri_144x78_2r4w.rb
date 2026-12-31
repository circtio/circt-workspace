# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2022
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
# //  Description:  Tri-Lam Array Wrapper
# //
# //*****************************************************************************
#
# // sim version, clk1x

# dev/verilog/trilib/tri_144x78_2r4w.v:40 (fixed configuration)
class Tri144x782r4w < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "tri_144x78_2r4w"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :func_slp_sl_force
  input :func_slp_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :r_late_en_1
  input :r_addr_in_1, width: 6
  output :r_data_out_1, width: 78
  input :r_late_en_2
  input :r_addr_in_2, width: 6
  output :r_data_out_2, width: 78
  input :w_late_en_1
  input :w_addr_in_1, width: 6
  input :w_data_in_1, width: 78
  input :w_late_en_2
  input :w_addr_in_2, width: 6
  input :w_data_in_2, width: 78
  input :w_late_en_3
  input :w_addr_in_3, width: 6
  input :w_data_in_3, width: 78
  input :w_late_en_4
  input :w_addr_in_4, width: 6
  input :w_data_in_4, width: 78

  wire :unused
  wire :r1a_q, width: 6
  wire :r1a_d, width: 6
  wire :r2a_q, width: 6
  wire :r2a_d, width: 6
  wire :r1d_q, width: 78
  wire :r1d_d, width: 78
  wire :r2d_q, width: 78
  wire :r2d_d, width: 78
  wire :i, width: 32
  wire :loc_0_dat, width: 64
  wire :loc_0_par, width: 8
  wire :loc_1_dat, width: 64
  wire :loc_1_par, width: 8
  wire :loc_2_dat, width: 64
  wire :loc_2_par, width: 8
  wire :loc_3_dat, width: 64
  wire :loc_3_par, width: 8
  wire :loc_4_dat, width: 64
  wire :loc_4_par, width: 8
  wire :loc_5_dat, width: 64
  wire :loc_5_par, width: 8
  wire :loc_6_dat, width: 64
  wire :loc_6_par, width: 8
  wire :loc_7_dat, width: 64
  wire :loc_7_par, width: 8
  wire :loc_8_dat, width: 64
  wire :loc_8_par, width: 8
  wire :loc_9_dat, width: 64
  wire :loc_9_par, width: 8
  wire :loc_10_dat, width: 64
  wire :loc_10_par, width: 8
  wire :loc_11_dat, width: 64
  wire :loc_11_par, width: 8
  wire :loc_12_dat, width: 64
  wire :loc_12_par, width: 8
  wire :loc_13_dat, width: 64
  wire :loc_13_par, width: 8
  wire :loc_14_dat, width: 64
  wire :loc_14_par, width: 8
  wire :loc_15_dat, width: 64
  wire :loc_15_par, width: 8
  wire :loc_16_dat, width: 64
  wire :loc_16_par, width: 8
  wire :loc_17_dat, width: 64
  wire :loc_17_par, width: 8
  wire :loc_18_dat, width: 64
  wire :loc_18_par, width: 8
  wire :loc_19_dat, width: 64
  wire :loc_19_par, width: 8
  wire :loc_20_dat, width: 64
  wire :loc_20_par, width: 8
  wire :loc_21_dat, width: 64
  wire :loc_21_par, width: 8
  wire :loc_22_dat, width: 64
  wire :loc_22_par, width: 8
  wire :loc_23_dat, width: 64
  wire :loc_23_par, width: 8
  wire :loc_24_dat, width: 64
  wire :loc_24_par, width: 8
  wire :loc_25_dat, width: 64
  wire :loc_25_par, width: 8
  wire :loc_26_dat, width: 64
  wire :loc_26_par, width: 8
  wire :loc_27_dat, width: 64
  wire :loc_27_par, width: 8
  wire :loc_28_dat, width: 64
  wire :loc_28_par, width: 8
  wire :loc_29_dat, width: 64
  wire :loc_29_par, width: 8
  wire :loc_30_dat, width: 64
  wire :loc_30_par, width: 8
  wire :loc_31_dat, width: 64
  wire :loc_31_par, width: 8
  wire :loc_32_dat, width: 64
  wire :loc_32_par, width: 8
  wire :loc_33_dat, width: 64
  wire :loc_33_par, width: 8
  wire :loc_34_dat, width: 64
  wire :loc_34_par, width: 8
  wire :loc_35_dat, width: 64
  wire :loc_35_par, width: 8
  wire :loc_36_dat, width: 64
  wire :loc_36_par, width: 8
  wire :loc_37_dat, width: 64
  wire :loc_37_par, width: 8
  wire :loc_38_dat, width: 64
  wire :loc_38_par, width: 8
  wire :loc_39_dat, width: 64
  wire :loc_39_par, width: 8
  wire :loc_40_dat, width: 64
  wire :loc_40_par, width: 8
  wire :loc_41_dat, width: 64
  wire :loc_41_par, width: 8
  wire :loc_42_dat, width: 64
  wire :loc_42_par, width: 8
  wire :loc_43_dat, width: 64
  wire :loc_43_par, width: 8
  wire :loc_44_dat, width: 64
  wire :loc_44_par, width: 8
  wire :loc_45_dat, width: 64
  wire :loc_45_par, width: 8
  wire :loc_46_dat, width: 64
  wire :loc_46_par, width: 8
  wire :loc_47_dat, width: 64
  wire :loc_47_par, width: 8
  wire :loc_48_dat, width: 64
  wire :loc_48_par, width: 8
  wire :loc_49_dat, width: 64
  wire :loc_49_par, width: 8
  wire :loc_50_dat, width: 64
  wire :loc_50_par, width: 8
  wire :loc_51_dat, width: 64
  wire :loc_51_par, width: 8
  wire :loc_52_dat, width: 64
  wire :loc_52_par, width: 8
  wire :loc_53_dat, width: 64
  wire :loc_53_par, width: 8
  wire :loc_54_dat, width: 64
  wire :loc_54_par, width: 8
  wire :loc_55_dat, width: 64
  wire :loc_55_par, width: 8
  wire :loc_56_dat, width: 64
  wire :loc_56_par, width: 8
  wire :loc_57_dat, width: 64
  wire :loc_57_par, width: 8
  wire :loc_58_dat, width: 64
  wire :loc_58_par, width: 8
  wire :loc_59_dat, width: 64
  wire :loc_59_par, width: 8
  wire :loc_60_dat, width: 64
  wire :loc_60_par, width: 8
  wire :loc_61_dat, width: 64
  wire :loc_61_par, width: 8
  wire :loc_62_dat, width: 64
  wire :loc_62_par, width: 8
  wire :loc_63_dat, width: 64
  wire :loc_63_par, width: 8
  wire :loc_64_dat, width: 64
  wire :loc_64_par, width: 8
  wire :loc_65_dat, width: 64
  wire :loc_65_par, width: 8
  wire :loc_66_dat, width: 64
  wire :loc_66_par, width: 8
  wire :loc_67_dat, width: 64
  wire :loc_67_par, width: 8
  wire :loc_68_dat, width: 64
  wire :loc_68_par, width: 8
  wire :loc_69_dat, width: 64
  wire :loc_69_par, width: 8
  wire :loc_70_dat, width: 64
  wire :loc_70_par, width: 8
  wire :loc_71_dat, width: 64
  wire :loc_71_par, width: 8
  wire :loc_72_dat, width: 64
  wire :loc_72_par, width: 8
  wire :loc_73_dat, width: 64
  wire :loc_73_par, width: 8
  wire :loc_74_dat, width: 64
  wire :loc_74_par, width: 8
  wire :loc_75_dat, width: 64
  wire :loc_75_par, width: 8
  wire :loc_76_dat, width: 64
  wire :loc_76_par, width: 8
  wire :loc_77_dat, width: 64
  wire :loc_77_par, width: 8
  wire :loc_78_dat, width: 64
  wire :loc_78_par, width: 8
  wire :loc_79_dat, width: 64
  wire :loc_79_par, width: 8
  wire :loc_80_dat, width: 64
  wire :loc_80_par, width: 8
  wire :loc_81_dat, width: 64
  wire :loc_81_par, width: 8
  wire :loc_82_dat, width: 64
  wire :loc_82_par, width: 8
  wire :loc_83_dat, width: 64
  wire :loc_83_par, width: 8
  wire :loc_84_dat, width: 64
  wire :loc_84_par, width: 8
  wire :loc_85_dat, width: 64
  wire :loc_85_par, width: 8
  wire :loc_86_dat, width: 64
  wire :loc_86_par, width: 8
  wire :loc_87_dat, width: 64
  wire :loc_87_par, width: 8
  wire :loc_88_dat, width: 64
  wire :loc_88_par, width: 8
  wire :loc_89_dat, width: 64
  wire :loc_89_par, width: 8
  wire :loc_90_dat, width: 64
  wire :loc_90_par, width: 8
  wire :loc_91_dat, width: 64
  wire :loc_91_par, width: 8
  wire :loc_92_dat, width: 64
  wire :loc_92_par, width: 8
  wire :loc_93_dat, width: 64
  wire :loc_93_par, width: 8
  wire :loc_94_dat, width: 64
  wire :loc_94_par, width: 8
  wire :loc_95_dat, width: 64
  wire :loc_95_par, width: 8
  wire :loc_96_dat, width: 64
  wire :loc_96_par, width: 8
  wire :loc_97_dat, width: 64
  wire :loc_97_par, width: 8
  wire :loc_98_dat, width: 64
  wire :loc_98_par, width: 8
  wire :loc_99_dat, width: 64
  wire :loc_99_par, width: 8
  wire :loc_100_dat, width: 64
  wire :loc_100_par, width: 8
  wire :loc_101_dat, width: 64
  wire :loc_101_par, width: 8
  wire :loc_102_dat, width: 64
  wire :loc_102_par, width: 8
  wire :loc_103_dat, width: 64
  wire :loc_103_par, width: 8
  wire :loc_104_dat, width: 64
  wire :loc_104_par, width: 8
  wire :loc_105_dat, width: 64
  wire :loc_105_par, width: 8
  wire :loc_106_dat, width: 64
  wire :loc_106_par, width: 8
  wire :loc_107_dat, width: 64
  wire :loc_107_par, width: 8
  wire :loc_108_dat, width: 64
  wire :loc_108_par, width: 8
  wire :loc_109_dat, width: 64
  wire :loc_109_par, width: 8
  wire :loc_110_dat, width: 64
  wire :loc_110_par, width: 8
  wire :loc_111_dat, width: 64
  wire :loc_111_par, width: 8
  wire :loc_112_dat, width: 64
  wire :loc_112_par, width: 8
  wire :loc_113_dat, width: 64
  wire :loc_113_par, width: 8
  wire :loc_114_dat, width: 64
  wire :loc_114_par, width: 8
  wire :loc_115_dat, width: 64
  wire :loc_115_par, width: 8
  wire :loc_116_dat, width: 64
  wire :loc_116_par, width: 8
  wire :loc_117_dat, width: 64
  wire :loc_117_par, width: 8
  wire :loc_118_dat, width: 64
  wire :loc_118_par, width: 8
  wire :loc_119_dat, width: 64
  wire :loc_119_par, width: 8
  wire :loc_120_dat, width: 64
  wire :loc_120_par, width: 8
  wire :loc_121_dat, width: 64
  wire :loc_121_par, width: 8
  wire :loc_122_dat, width: 64
  wire :loc_122_par, width: 8
  wire :loc_123_dat, width: 64
  wire :loc_123_par, width: 8
  wire :loc_124_dat, width: 64
  wire :loc_124_par, width: 8
  wire :loc_125_dat, width: 64
  wire :loc_125_par, width: 8
  wire :loc_126_dat, width: 64
  wire :loc_126_par, width: 8
  wire :loc_127_dat, width: 64
  wire :loc_127_par, width: 8
  wire :loc_128_dat, width: 64
  wire :loc_128_par, width: 8
  wire :loc_129_dat, width: 64
  wire :loc_129_par, width: 8
  wire :loc_130_dat, width: 64
  wire :loc_130_par, width: 8
  wire :loc_131_dat, width: 64
  wire :loc_131_par, width: 8
  wire :loc_132_dat, width: 64
  wire :loc_132_par, width: 8
  wire :loc_133_dat, width: 64
  wire :loc_133_par, width: 8
  wire :loc_134_dat, width: 64
  wire :loc_134_par, width: 8
  wire :loc_135_dat, width: 64
  wire :loc_135_par, width: 8
  wire :loc_136_dat, width: 64
  wire :loc_136_par, width: 8
  wire :loc_137_dat, width: 64
  wire :loc_137_par, width: 8
  wire :loc_138_dat, width: 64
  wire :loc_138_par, width: 8
  wire :loc_139_dat, width: 64
  wire :loc_139_par, width: 8
  wire :loc_140_dat, width: 64
  wire :loc_140_par, width: 8
  wire :loc_141_dat, width: 64
  wire :loc_141_par, width: 8
  wire :loc_142_dat, width: 64
  wire :loc_142_par, width: 8
  wire :loc_143_dat, width: 64
  wire :loc_143_par, width: 8

  memory :mem, depth: 144, width: 78, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :mem, clock: :clk, enable: :w_late_en_1,
             addr: :w_addr_in_1, data: :w_data_in_1
  sync_write :mem, clock: :clk, enable: :w_late_en_2,
             addr: :w_addr_in_2, data: :w_data_in_2
  sync_write :mem, clock: :clk, enable: :w_late_en_3,
             addr: :w_addr_in_3, data: :w_data_in_3
  sync_write :mem, clock: :clk, enable: :w_late_en_4,
             addr: :w_addr_in_4, data: :w_data_in_4

  sequential clock: :clk do
    r1a_q <= r1a_d
    r2a_q <= r2a_d
    r1d_q <= r1d_d
    r2d_q <= r2d_d
  end

  behavior do
    loc_0_dat <= mem_read_expr(:mem, lit(0, width: 32), width: 78)[77..14]
    loc_0_par <= mem_read_expr(:mem, lit(0, width: 32), width: 78)[13..6]
    loc_1_dat <= mem_read_expr(:mem, lit(1, width: 32), width: 78)[77..14]
    loc_1_par <= mem_read_expr(:mem, lit(1, width: 32), width: 78)[13..6]
    loc_2_dat <= mem_read_expr(:mem, lit(2, width: 32), width: 78)[77..14]
    loc_2_par <= mem_read_expr(:mem, lit(2, width: 32), width: 78)[13..6]
    loc_3_dat <= mem_read_expr(:mem, lit(3, width: 32), width: 78)[77..14]
    loc_3_par <= mem_read_expr(:mem, lit(3, width: 32), width: 78)[13..6]
    loc_4_dat <= mem_read_expr(:mem, lit(4, width: 32), width: 78)[77..14]
    loc_4_par <= mem_read_expr(:mem, lit(4, width: 32), width: 78)[13..6]
    loc_5_dat <= mem_read_expr(:mem, lit(5, width: 32), width: 78)[77..14]
    loc_5_par <= mem_read_expr(:mem, lit(5, width: 32), width: 78)[13..6]
    loc_6_dat <= mem_read_expr(:mem, lit(6, width: 32), width: 78)[77..14]
    loc_6_par <= mem_read_expr(:mem, lit(6, width: 32), width: 78)[13..6]
    loc_7_dat <= mem_read_expr(:mem, lit(7, width: 32), width: 78)[77..14]
    loc_7_par <= mem_read_expr(:mem, lit(7, width: 32), width: 78)[13..6]
    loc_8_dat <= mem_read_expr(:mem, lit(8, width: 32), width: 78)[77..14]
    loc_8_par <= mem_read_expr(:mem, lit(8, width: 32), width: 78)[13..6]
    loc_9_dat <= mem_read_expr(:mem, lit(9, width: 32), width: 78)[77..14]
    loc_9_par <= mem_read_expr(:mem, lit(9, width: 32), width: 78)[13..6]
    loc_10_dat <= mem_read_expr(:mem, lit(10, width: 32), width: 78)[77..14]
    loc_10_par <= mem_read_expr(:mem, lit(10, width: 32), width: 78)[13..6]
    loc_11_dat <= mem_read_expr(:mem, lit(11, width: 32), width: 78)[77..14]
    loc_11_par <= mem_read_expr(:mem, lit(11, width: 32), width: 78)[13..6]
    loc_12_dat <= mem_read_expr(:mem, lit(12, width: 32), width: 78)[77..14]
    loc_12_par <= mem_read_expr(:mem, lit(12, width: 32), width: 78)[13..6]
    loc_13_dat <= mem_read_expr(:mem, lit(13, width: 32), width: 78)[77..14]
    loc_13_par <= mem_read_expr(:mem, lit(13, width: 32), width: 78)[13..6]
    loc_14_dat <= mem_read_expr(:mem, lit(14, width: 32), width: 78)[77..14]
    loc_14_par <= mem_read_expr(:mem, lit(14, width: 32), width: 78)[13..6]
    loc_15_dat <= mem_read_expr(:mem, lit(15, width: 32), width: 78)[77..14]
    loc_15_par <= mem_read_expr(:mem, lit(15, width: 32), width: 78)[13..6]
    loc_16_dat <= mem_read_expr(:mem, lit(16, width: 32), width: 78)[77..14]
    loc_16_par <= mem_read_expr(:mem, lit(16, width: 32), width: 78)[13..6]
    loc_17_dat <= mem_read_expr(:mem, lit(17, width: 32), width: 78)[77..14]
    loc_17_par <= mem_read_expr(:mem, lit(17, width: 32), width: 78)[13..6]
    loc_18_dat <= mem_read_expr(:mem, lit(18, width: 32), width: 78)[77..14]
    loc_18_par <= mem_read_expr(:mem, lit(18, width: 32), width: 78)[13..6]
    loc_19_dat <= mem_read_expr(:mem, lit(19, width: 32), width: 78)[77..14]
    loc_19_par <= mem_read_expr(:mem, lit(19, width: 32), width: 78)[13..6]
    loc_20_dat <= mem_read_expr(:mem, lit(20, width: 32), width: 78)[77..14]
    loc_20_par <= mem_read_expr(:mem, lit(20, width: 32), width: 78)[13..6]
    loc_21_dat <= mem_read_expr(:mem, lit(21, width: 32), width: 78)[77..14]
    loc_21_par <= mem_read_expr(:mem, lit(21, width: 32), width: 78)[13..6]
    loc_22_dat <= mem_read_expr(:mem, lit(22, width: 32), width: 78)[77..14]
    loc_22_par <= mem_read_expr(:mem, lit(22, width: 32), width: 78)[13..6]
    loc_23_dat <= mem_read_expr(:mem, lit(23, width: 32), width: 78)[77..14]
    loc_23_par <= mem_read_expr(:mem, lit(23, width: 32), width: 78)[13..6]
    loc_24_dat <= mem_read_expr(:mem, lit(24, width: 32), width: 78)[77..14]
    loc_24_par <= mem_read_expr(:mem, lit(24, width: 32), width: 78)[13..6]
    loc_25_dat <= mem_read_expr(:mem, lit(25, width: 32), width: 78)[77..14]
    loc_25_par <= mem_read_expr(:mem, lit(25, width: 32), width: 78)[13..6]
    loc_26_dat <= mem_read_expr(:mem, lit(26, width: 32), width: 78)[77..14]
    loc_26_par <= mem_read_expr(:mem, lit(26, width: 32), width: 78)[13..6]
    loc_27_dat <= mem_read_expr(:mem, lit(27, width: 32), width: 78)[77..14]
    loc_27_par <= mem_read_expr(:mem, lit(27, width: 32), width: 78)[13..6]
    loc_28_dat <= mem_read_expr(:mem, lit(28, width: 32), width: 78)[77..14]
    loc_28_par <= mem_read_expr(:mem, lit(28, width: 32), width: 78)[13..6]
    loc_29_dat <= mem_read_expr(:mem, lit(29, width: 32), width: 78)[77..14]
    loc_29_par <= mem_read_expr(:mem, lit(29, width: 32), width: 78)[13..6]
    loc_30_dat <= mem_read_expr(:mem, lit(30, width: 32), width: 78)[77..14]
    loc_30_par <= mem_read_expr(:mem, lit(30, width: 32), width: 78)[13..6]
    loc_31_dat <= mem_read_expr(:mem, lit(31, width: 32), width: 78)[77..14]
    loc_31_par <= mem_read_expr(:mem, lit(31, width: 32), width: 78)[13..6]
    loc_32_dat <= mem_read_expr(:mem, lit(32, width: 32), width: 78)[77..14]
    loc_32_par <= mem_read_expr(:mem, lit(32, width: 32), width: 78)[13..6]
    loc_33_dat <= mem_read_expr(:mem, lit(33, width: 32), width: 78)[77..14]
    loc_33_par <= mem_read_expr(:mem, lit(33, width: 32), width: 78)[13..6]
    loc_34_dat <= mem_read_expr(:mem, lit(34, width: 32), width: 78)[77..14]
    loc_34_par <= mem_read_expr(:mem, lit(34, width: 32), width: 78)[13..6]
    loc_35_dat <= mem_read_expr(:mem, lit(35, width: 32), width: 78)[77..14]
    loc_35_par <= mem_read_expr(:mem, lit(35, width: 32), width: 78)[13..6]
    loc_36_dat <= mem_read_expr(:mem, lit(36, width: 32), width: 78)[77..14]
    loc_36_par <= mem_read_expr(:mem, lit(36, width: 32), width: 78)[13..6]
    loc_37_dat <= mem_read_expr(:mem, lit(37, width: 32), width: 78)[77..14]
    loc_37_par <= mem_read_expr(:mem, lit(37, width: 32), width: 78)[13..6]
    loc_38_dat <= mem_read_expr(:mem, lit(38, width: 32), width: 78)[77..14]
    loc_38_par <= mem_read_expr(:mem, lit(38, width: 32), width: 78)[13..6]
    loc_39_dat <= mem_read_expr(:mem, lit(39, width: 32), width: 78)[77..14]
    loc_39_par <= mem_read_expr(:mem, lit(39, width: 32), width: 78)[13..6]
    loc_40_dat <= mem_read_expr(:mem, lit(40, width: 32), width: 78)[77..14]
    loc_40_par <= mem_read_expr(:mem, lit(40, width: 32), width: 78)[13..6]
    loc_41_dat <= mem_read_expr(:mem, lit(41, width: 32), width: 78)[77..14]
    loc_41_par <= mem_read_expr(:mem, lit(41, width: 32), width: 78)[13..6]
    loc_42_dat <= mem_read_expr(:mem, lit(42, width: 32), width: 78)[77..14]
    loc_42_par <= mem_read_expr(:mem, lit(42, width: 32), width: 78)[13..6]
    loc_43_dat <= mem_read_expr(:mem, lit(43, width: 32), width: 78)[77..14]
    loc_43_par <= mem_read_expr(:mem, lit(43, width: 32), width: 78)[13..6]
    loc_44_dat <= mem_read_expr(:mem, lit(44, width: 32), width: 78)[77..14]
    loc_44_par <= mem_read_expr(:mem, lit(44, width: 32), width: 78)[13..6]
    loc_45_dat <= mem_read_expr(:mem, lit(45, width: 32), width: 78)[77..14]
    loc_45_par <= mem_read_expr(:mem, lit(45, width: 32), width: 78)[13..6]
    loc_46_dat <= mem_read_expr(:mem, lit(46, width: 32), width: 78)[77..14]
    loc_46_par <= mem_read_expr(:mem, lit(46, width: 32), width: 78)[13..6]
    loc_47_dat <= mem_read_expr(:mem, lit(47, width: 32), width: 78)[77..14]
    loc_47_par <= mem_read_expr(:mem, lit(47, width: 32), width: 78)[13..6]
    loc_48_dat <= mem_read_expr(:mem, lit(48, width: 32), width: 78)[77..14]
    loc_48_par <= mem_read_expr(:mem, lit(48, width: 32), width: 78)[13..6]
    loc_49_dat <= mem_read_expr(:mem, lit(49, width: 32), width: 78)[77..14]
    loc_49_par <= mem_read_expr(:mem, lit(49, width: 32), width: 78)[13..6]
    loc_50_dat <= mem_read_expr(:mem, lit(50, width: 32), width: 78)[77..14]
    loc_50_par <= mem_read_expr(:mem, lit(50, width: 32), width: 78)[13..6]
    loc_51_dat <= mem_read_expr(:mem, lit(51, width: 32), width: 78)[77..14]
    loc_51_par <= mem_read_expr(:mem, lit(51, width: 32), width: 78)[13..6]
    loc_52_dat <= mem_read_expr(:mem, lit(52, width: 32), width: 78)[77..14]
    loc_52_par <= mem_read_expr(:mem, lit(52, width: 32), width: 78)[13..6]
    loc_53_dat <= mem_read_expr(:mem, lit(53, width: 32), width: 78)[77..14]
    loc_53_par <= mem_read_expr(:mem, lit(53, width: 32), width: 78)[13..6]
    loc_54_dat <= mem_read_expr(:mem, lit(54, width: 32), width: 78)[77..14]
    loc_54_par <= mem_read_expr(:mem, lit(54, width: 32), width: 78)[13..6]
    loc_55_dat <= mem_read_expr(:mem, lit(55, width: 32), width: 78)[77..14]
    loc_55_par <= mem_read_expr(:mem, lit(55, width: 32), width: 78)[13..6]
    loc_56_dat <= mem_read_expr(:mem, lit(56, width: 32), width: 78)[77..14]
    loc_56_par <= mem_read_expr(:mem, lit(56, width: 32), width: 78)[13..6]
    loc_57_dat <= mem_read_expr(:mem, lit(57, width: 32), width: 78)[77..14]
    loc_57_par <= mem_read_expr(:mem, lit(57, width: 32), width: 78)[13..6]
    loc_58_dat <= mem_read_expr(:mem, lit(58, width: 32), width: 78)[77..14]
    loc_58_par <= mem_read_expr(:mem, lit(58, width: 32), width: 78)[13..6]
    loc_59_dat <= mem_read_expr(:mem, lit(59, width: 32), width: 78)[77..14]
    loc_59_par <= mem_read_expr(:mem, lit(59, width: 32), width: 78)[13..6]
    loc_60_dat <= mem_read_expr(:mem, lit(60, width: 32), width: 78)[77..14]
    loc_60_par <= mem_read_expr(:mem, lit(60, width: 32), width: 78)[13..6]
    loc_61_dat <= mem_read_expr(:mem, lit(61, width: 32), width: 78)[77..14]
    loc_61_par <= mem_read_expr(:mem, lit(61, width: 32), width: 78)[13..6]
    loc_62_dat <= mem_read_expr(:mem, lit(62, width: 32), width: 78)[77..14]
    loc_62_par <= mem_read_expr(:mem, lit(62, width: 32), width: 78)[13..6]
    loc_63_dat <= mem_read_expr(:mem, lit(63, width: 32), width: 78)[77..14]
    loc_63_par <= mem_read_expr(:mem, lit(63, width: 32), width: 78)[13..6]
    loc_64_dat <= mem_read_expr(:mem, lit(64, width: 32), width: 78)[77..14]
    loc_64_par <= mem_read_expr(:mem, lit(64, width: 32), width: 78)[13..6]
    loc_65_dat <= mem_read_expr(:mem, lit(65, width: 32), width: 78)[77..14]
    loc_65_par <= mem_read_expr(:mem, lit(65, width: 32), width: 78)[13..6]
    loc_66_dat <= mem_read_expr(:mem, lit(66, width: 32), width: 78)[77..14]
    loc_66_par <= mem_read_expr(:mem, lit(66, width: 32), width: 78)[13..6]
    loc_67_dat <= mem_read_expr(:mem, lit(67, width: 32), width: 78)[77..14]
    loc_67_par <= mem_read_expr(:mem, lit(67, width: 32), width: 78)[13..6]
    loc_68_dat <= mem_read_expr(:mem, lit(68, width: 32), width: 78)[77..14]
    loc_68_par <= mem_read_expr(:mem, lit(68, width: 32), width: 78)[13..6]
    loc_69_dat <= mem_read_expr(:mem, lit(69, width: 32), width: 78)[77..14]
    loc_69_par <= mem_read_expr(:mem, lit(69, width: 32), width: 78)[13..6]
    loc_70_dat <= mem_read_expr(:mem, lit(70, width: 32), width: 78)[77..14]
    loc_70_par <= mem_read_expr(:mem, lit(70, width: 32), width: 78)[13..6]
    loc_71_dat <= mem_read_expr(:mem, lit(71, width: 32), width: 78)[77..14]
    loc_71_par <= mem_read_expr(:mem, lit(71, width: 32), width: 78)[13..6]
    loc_72_dat <= mem_read_expr(:mem, lit(72, width: 32), width: 78)[77..14]
    loc_72_par <= mem_read_expr(:mem, lit(72, width: 32), width: 78)[13..6]
    loc_73_dat <= mem_read_expr(:mem, lit(73, width: 32), width: 78)[77..14]
    loc_73_par <= mem_read_expr(:mem, lit(73, width: 32), width: 78)[13..6]
    loc_74_dat <= mem_read_expr(:mem, lit(74, width: 32), width: 78)[77..14]
    loc_74_par <= mem_read_expr(:mem, lit(74, width: 32), width: 78)[13..6]
    loc_75_dat <= mem_read_expr(:mem, lit(75, width: 32), width: 78)[77..14]
    loc_75_par <= mem_read_expr(:mem, lit(75, width: 32), width: 78)[13..6]
    loc_76_dat <= mem_read_expr(:mem, lit(76, width: 32), width: 78)[77..14]
    loc_76_par <= mem_read_expr(:mem, lit(76, width: 32), width: 78)[13..6]
    loc_77_dat <= mem_read_expr(:mem, lit(77, width: 32), width: 78)[77..14]
    loc_77_par <= mem_read_expr(:mem, lit(77, width: 32), width: 78)[13..6]
    loc_78_dat <= mem_read_expr(:mem, lit(78, width: 32), width: 78)[77..14]
    loc_78_par <= mem_read_expr(:mem, lit(78, width: 32), width: 78)[13..6]
    loc_79_dat <= mem_read_expr(:mem, lit(79, width: 32), width: 78)[77..14]
    loc_79_par <= mem_read_expr(:mem, lit(79, width: 32), width: 78)[13..6]
    loc_80_dat <= mem_read_expr(:mem, lit(80, width: 32), width: 78)[77..14]
    loc_80_par <= mem_read_expr(:mem, lit(80, width: 32), width: 78)[13..6]
    loc_81_dat <= mem_read_expr(:mem, lit(81, width: 32), width: 78)[77..14]
    loc_81_par <= mem_read_expr(:mem, lit(81, width: 32), width: 78)[13..6]
    loc_82_dat <= mem_read_expr(:mem, lit(82, width: 32), width: 78)[77..14]
    loc_82_par <= mem_read_expr(:mem, lit(82, width: 32), width: 78)[13..6]
    loc_83_dat <= mem_read_expr(:mem, lit(83, width: 32), width: 78)[77..14]
    loc_83_par <= mem_read_expr(:mem, lit(83, width: 32), width: 78)[13..6]
    loc_84_dat <= mem_read_expr(:mem, lit(84, width: 32), width: 78)[77..14]
    loc_84_par <= mem_read_expr(:mem, lit(84, width: 32), width: 78)[13..6]
    loc_85_dat <= mem_read_expr(:mem, lit(85, width: 32), width: 78)[77..14]
    loc_85_par <= mem_read_expr(:mem, lit(85, width: 32), width: 78)[13..6]
    loc_86_dat <= mem_read_expr(:mem, lit(86, width: 32), width: 78)[77..14]
    loc_86_par <= mem_read_expr(:mem, lit(86, width: 32), width: 78)[13..6]
    loc_87_dat <= mem_read_expr(:mem, lit(87, width: 32), width: 78)[77..14]
    loc_87_par <= mem_read_expr(:mem, lit(87, width: 32), width: 78)[13..6]
    loc_88_dat <= mem_read_expr(:mem, lit(88, width: 32), width: 78)[77..14]
    loc_88_par <= mem_read_expr(:mem, lit(88, width: 32), width: 78)[13..6]
    loc_89_dat <= mem_read_expr(:mem, lit(89, width: 32), width: 78)[77..14]
    loc_89_par <= mem_read_expr(:mem, lit(89, width: 32), width: 78)[13..6]
    loc_90_dat <= mem_read_expr(:mem, lit(90, width: 32), width: 78)[77..14]
    loc_90_par <= mem_read_expr(:mem, lit(90, width: 32), width: 78)[13..6]
    loc_91_dat <= mem_read_expr(:mem, lit(91, width: 32), width: 78)[77..14]
    loc_91_par <= mem_read_expr(:mem, lit(91, width: 32), width: 78)[13..6]
    loc_92_dat <= mem_read_expr(:mem, lit(92, width: 32), width: 78)[77..14]
    loc_92_par <= mem_read_expr(:mem, lit(92, width: 32), width: 78)[13..6]
    loc_93_dat <= mem_read_expr(:mem, lit(93, width: 32), width: 78)[77..14]
    loc_93_par <= mem_read_expr(:mem, lit(93, width: 32), width: 78)[13..6]
    loc_94_dat <= mem_read_expr(:mem, lit(94, width: 32), width: 78)[77..14]
    loc_94_par <= mem_read_expr(:mem, lit(94, width: 32), width: 78)[13..6]
    loc_95_dat <= mem_read_expr(:mem, lit(95, width: 32), width: 78)[77..14]
    loc_95_par <= mem_read_expr(:mem, lit(95, width: 32), width: 78)[13..6]
    loc_96_dat <= mem_read_expr(:mem, lit(96, width: 32), width: 78)[77..14]
    loc_96_par <= mem_read_expr(:mem, lit(96, width: 32), width: 78)[13..6]
    loc_97_dat <= mem_read_expr(:mem, lit(97, width: 32), width: 78)[77..14]
    loc_97_par <= mem_read_expr(:mem, lit(97, width: 32), width: 78)[13..6]
    loc_98_dat <= mem_read_expr(:mem, lit(98, width: 32), width: 78)[77..14]
    loc_98_par <= mem_read_expr(:mem, lit(98, width: 32), width: 78)[13..6]
    loc_99_dat <= mem_read_expr(:mem, lit(99, width: 32), width: 78)[77..14]
    loc_99_par <= mem_read_expr(:mem, lit(99, width: 32), width: 78)[13..6]
    loc_100_dat <= mem_read_expr(:mem, lit(100, width: 32), width: 78)[77..14]
    loc_100_par <= mem_read_expr(:mem, lit(100, width: 32), width: 78)[13..6]
    loc_101_dat <= mem_read_expr(:mem, lit(101, width: 32), width: 78)[77..14]
    loc_101_par <= mem_read_expr(:mem, lit(101, width: 32), width: 78)[13..6]
    loc_102_dat <= mem_read_expr(:mem, lit(102, width: 32), width: 78)[77..14]
    loc_102_par <= mem_read_expr(:mem, lit(102, width: 32), width: 78)[13..6]
    loc_103_dat <= mem_read_expr(:mem, lit(103, width: 32), width: 78)[77..14]
    loc_103_par <= mem_read_expr(:mem, lit(103, width: 32), width: 78)[13..6]
    loc_104_dat <= mem_read_expr(:mem, lit(104, width: 32), width: 78)[77..14]
    loc_104_par <= mem_read_expr(:mem, lit(104, width: 32), width: 78)[13..6]
    loc_105_dat <= mem_read_expr(:mem, lit(105, width: 32), width: 78)[77..14]
    loc_105_par <= mem_read_expr(:mem, lit(105, width: 32), width: 78)[13..6]
    loc_106_dat <= mem_read_expr(:mem, lit(106, width: 32), width: 78)[77..14]
    loc_106_par <= mem_read_expr(:mem, lit(106, width: 32), width: 78)[13..6]
    loc_107_dat <= mem_read_expr(:mem, lit(107, width: 32), width: 78)[77..14]
    loc_107_par <= mem_read_expr(:mem, lit(107, width: 32), width: 78)[13..6]
    loc_108_dat <= mem_read_expr(:mem, lit(108, width: 32), width: 78)[77..14]
    loc_108_par <= mem_read_expr(:mem, lit(108, width: 32), width: 78)[13..6]
    loc_109_dat <= mem_read_expr(:mem, lit(109, width: 32), width: 78)[77..14]
    loc_109_par <= mem_read_expr(:mem, lit(109, width: 32), width: 78)[13..6]
    loc_110_dat <= mem_read_expr(:mem, lit(110, width: 32), width: 78)[77..14]
    loc_110_par <= mem_read_expr(:mem, lit(110, width: 32), width: 78)[13..6]
    loc_111_dat <= mem_read_expr(:mem, lit(111, width: 32), width: 78)[77..14]
    loc_111_par <= mem_read_expr(:mem, lit(111, width: 32), width: 78)[13..6]
    loc_112_dat <= mem_read_expr(:mem, lit(112, width: 32), width: 78)[77..14]
    loc_112_par <= mem_read_expr(:mem, lit(112, width: 32), width: 78)[13..6]
    loc_113_dat <= mem_read_expr(:mem, lit(113, width: 32), width: 78)[77..14]
    loc_113_par <= mem_read_expr(:mem, lit(113, width: 32), width: 78)[13..6]
    loc_114_dat <= mem_read_expr(:mem, lit(114, width: 32), width: 78)[77..14]
    loc_114_par <= mem_read_expr(:mem, lit(114, width: 32), width: 78)[13..6]
    loc_115_dat <= mem_read_expr(:mem, lit(115, width: 32), width: 78)[77..14]
    loc_115_par <= mem_read_expr(:mem, lit(115, width: 32), width: 78)[13..6]
    loc_116_dat <= mem_read_expr(:mem, lit(116, width: 32), width: 78)[77..14]
    loc_116_par <= mem_read_expr(:mem, lit(116, width: 32), width: 78)[13..6]
    loc_117_dat <= mem_read_expr(:mem, lit(117, width: 32), width: 78)[77..14]
    loc_117_par <= mem_read_expr(:mem, lit(117, width: 32), width: 78)[13..6]
    loc_118_dat <= mem_read_expr(:mem, lit(118, width: 32), width: 78)[77..14]
    loc_118_par <= mem_read_expr(:mem, lit(118, width: 32), width: 78)[13..6]
    loc_119_dat <= mem_read_expr(:mem, lit(119, width: 32), width: 78)[77..14]
    loc_119_par <= mem_read_expr(:mem, lit(119, width: 32), width: 78)[13..6]
    loc_120_dat <= mem_read_expr(:mem, lit(120, width: 32), width: 78)[77..14]
    loc_120_par <= mem_read_expr(:mem, lit(120, width: 32), width: 78)[13..6]
    loc_121_dat <= mem_read_expr(:mem, lit(121, width: 32), width: 78)[77..14]
    loc_121_par <= mem_read_expr(:mem, lit(121, width: 32), width: 78)[13..6]
    loc_122_dat <= mem_read_expr(:mem, lit(122, width: 32), width: 78)[77..14]
    loc_122_par <= mem_read_expr(:mem, lit(122, width: 32), width: 78)[13..6]
    loc_123_dat <= mem_read_expr(:mem, lit(123, width: 32), width: 78)[77..14]
    loc_123_par <= mem_read_expr(:mem, lit(123, width: 32), width: 78)[13..6]
    loc_124_dat <= mem_read_expr(:mem, lit(124, width: 32), width: 78)[77..14]
    loc_124_par <= mem_read_expr(:mem, lit(124, width: 32), width: 78)[13..6]
    loc_125_dat <= mem_read_expr(:mem, lit(125, width: 32), width: 78)[77..14]
    loc_125_par <= mem_read_expr(:mem, lit(125, width: 32), width: 78)[13..6]
    loc_126_dat <= mem_read_expr(:mem, lit(126, width: 32), width: 78)[77..14]
    loc_126_par <= mem_read_expr(:mem, lit(126, width: 32), width: 78)[13..6]
    loc_127_dat <= mem_read_expr(:mem, lit(127, width: 32), width: 78)[77..14]
    loc_127_par <= mem_read_expr(:mem, lit(127, width: 32), width: 78)[13..6]
    loc_128_dat <= mem_read_expr(:mem, lit(128, width: 32), width: 78)[77..14]
    loc_128_par <= mem_read_expr(:mem, lit(128, width: 32), width: 78)[13..6]
    loc_129_dat <= mem_read_expr(:mem, lit(129, width: 32), width: 78)[77..14]
    loc_129_par <= mem_read_expr(:mem, lit(129, width: 32), width: 78)[13..6]
    loc_130_dat <= mem_read_expr(:mem, lit(130, width: 32), width: 78)[77..14]
    loc_130_par <= mem_read_expr(:mem, lit(130, width: 32), width: 78)[13..6]
    loc_131_dat <= mem_read_expr(:mem, lit(131, width: 32), width: 78)[77..14]
    loc_131_par <= mem_read_expr(:mem, lit(131, width: 32), width: 78)[13..6]
    loc_132_dat <= mem_read_expr(:mem, lit(132, width: 32), width: 78)[77..14]
    loc_132_par <= mem_read_expr(:mem, lit(132, width: 32), width: 78)[13..6]
    loc_133_dat <= mem_read_expr(:mem, lit(133, width: 32), width: 78)[77..14]
    loc_133_par <= mem_read_expr(:mem, lit(133, width: 32), width: 78)[13..6]
    loc_134_dat <= mem_read_expr(:mem, lit(134, width: 32), width: 78)[77..14]
    loc_134_par <= mem_read_expr(:mem, lit(134, width: 32), width: 78)[13..6]
    loc_135_dat <= mem_read_expr(:mem, lit(135, width: 32), width: 78)[77..14]
    loc_135_par <= mem_read_expr(:mem, lit(135, width: 32), width: 78)[13..6]
    loc_136_dat <= mem_read_expr(:mem, lit(136, width: 32), width: 78)[77..14]
    loc_136_par <= mem_read_expr(:mem, lit(136, width: 32), width: 78)[13..6]
    loc_137_dat <= mem_read_expr(:mem, lit(137, width: 32), width: 78)[77..14]
    loc_137_par <= mem_read_expr(:mem, lit(137, width: 32), width: 78)[13..6]
    loc_138_dat <= mem_read_expr(:mem, lit(138, width: 32), width: 78)[77..14]
    loc_138_par <= mem_read_expr(:mem, lit(138, width: 32), width: 78)[13..6]
    loc_139_dat <= mem_read_expr(:mem, lit(139, width: 32), width: 78)[77..14]
    loc_139_par <= mem_read_expr(:mem, lit(139, width: 32), width: 78)[13..6]
    loc_140_dat <= mem_read_expr(:mem, lit(140, width: 32), width: 78)[77..14]
    loc_140_par <= mem_read_expr(:mem, lit(140, width: 32), width: 78)[13..6]
    loc_141_dat <= mem_read_expr(:mem, lit(141, width: 32), width: 78)[77..14]
    loc_141_par <= mem_read_expr(:mem, lit(141, width: 32), width: 78)[13..6]
    loc_142_dat <= mem_read_expr(:mem, lit(142, width: 32), width: 78)[77..14]
    loc_142_par <= mem_read_expr(:mem, lit(142, width: 32), width: 78)[13..6]
    loc_143_dat <= mem_read_expr(:mem, lit(143, width: 32), width: 78)[77..14]
    loc_143_par <= mem_read_expr(:mem, lit(143, width: 32), width: 78)[13..6]
    r1a_d <= r_addr_in_1
    r2a_d <= r_addr_in_2
    r1d_d <= mem_read_expr(:mem, r1a_q, width: 78)
    r2d_d <= mem_read_expr(:mem, r2a_q, width: 78)
    r_data_out_1 <= r1d_q
    r_data_out_2 <= r2d_q
    unused <= reduce_or(cat(func_slp_sl_force, func_slp_sl_thold_0_b))
    scan_out <= lit(0, width: 1)
  end
end
