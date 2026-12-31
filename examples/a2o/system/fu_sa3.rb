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

# dev/verilog/work/fu_sa3.v:34 (fixed configuration)
class FuSa3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_sa3"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr, width: 2
  input :mpw1_b, width: 2
  input :mpw2_b
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_sa3_si
  output :f_sa3_so
  input :ex2_act_b
  input :f_mul_ex3_sum, width: 108
  input :f_mul_ex3_car, width: 108
  input :f_alg_ex3_res, width: 163
  output :f_sa3_ex4_s_lza, width: 163
  output :f_sa3_ex4_c_lza, width: 109
  output :f_sa3_ex4_s_add, width: 163
  output :f_sa3_ex4_c_add, width: 109

  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :sg_0
  wire :act_spare_unused, width: 4
  wire :ex3_act
  wire :act_so, width: 5
  wire :act_si, width: 5
  wire :ex4_sum, width: 163
  wire :ex4_car, width: 109
  wire :ex2_act
  wire :ex4_053_sum_si, width: 110
  wire :ex4_053_sum_so, width: 110
  wire :ex4_053_car_si, width: 109
  wire :ex4_053_car_so, width: 109
  wire :ex4_000_si, width: 53
  wire :ex4_000_so, width: 53
  wire :ex4_sum_lza_b, width: 163
  wire :ex4_sum_add_b, width: 163
  wire :ex4_car_lza_b, width: 109
  wire :ex4_car_add_b, width: 109
  wire :sa3_ex4_d2clk
  wire :sa3_ex4_d1clk
  wire :sa3_ex4_lclk
  wire :ex3_alg_b, width: 53
  wire :ex3_sum_b, width: 110
  wire :ex3_car_b, width: 109
  wire :f_alg_ex3_res_b, width: 107
  wire :f_mul_ex3_sum_b, width: 107
  wire :f_mul_ex3_car_b, width: 107
  wire :res_csa_55_a
  wire :res_csa_55_b
  wire :res_csa_55_c
  wire :res_csa_55_car
  wire :res_csa_55_sum
  wire :res_csa_56_a
  wire :res_csa_56_b
  wire :res_csa_56_c
  wire :res_csa_56_car
  wire :res_csa_56_sum
  wire :res_csa_57_a
  wire :res_csa_57_b
  wire :res_csa_57_c
  wire :res_csa_57_car
  wire :res_csa_57_sum
  wire :res_csa_58_a
  wire :res_csa_58_b
  wire :res_csa_58_c
  wire :res_csa_58_car
  wire :res_csa_58_sum
  wire :res_csa_59_a
  wire :res_csa_59_b
  wire :res_csa_59_c
  wire :res_csa_59_car
  wire :res_csa_59_sum
  wire :res_csa_60_a
  wire :res_csa_60_b
  wire :res_csa_60_c
  wire :res_csa_60_car
  wire :res_csa_60_sum
  wire :res_csa_61_a
  wire :res_csa_61_b
  wire :res_csa_61_c
  wire :res_csa_61_car
  wire :res_csa_61_sum
  wire :res_csa_62_a
  wire :res_csa_62_b
  wire :res_csa_62_c
  wire :res_csa_62_car
  wire :res_csa_62_sum
  wire :res_csa_63_a
  wire :res_csa_63_b
  wire :res_csa_63_c
  wire :res_csa_63_car
  wire :res_csa_63_sum
  wire :res_csa_64_a
  wire :res_csa_64_b
  wire :res_csa_64_c
  wire :res_csa_64_car
  wire :res_csa_64_sum
  wire :res_csa_65_a
  wire :res_csa_65_b
  wire :res_csa_65_c
  wire :res_csa_65_car
  wire :res_csa_65_sum
  wire :res_csa_66_a
  wire :res_csa_66_b
  wire :res_csa_66_c
  wire :res_csa_66_car
  wire :res_csa_66_sum
  wire :res_csa_67_a
  wire :res_csa_67_b
  wire :res_csa_67_c
  wire :res_csa_67_car
  wire :res_csa_67_sum
  wire :res_csa_68_a
  wire :res_csa_68_b
  wire :res_csa_68_c
  wire :res_csa_68_car
  wire :res_csa_68_sum
  wire :res_csa_69_a
  wire :res_csa_69_b
  wire :res_csa_69_c
  wire :res_csa_69_car
  wire :res_csa_69_sum
  wire :res_csa_70_a
  wire :res_csa_70_b
  wire :res_csa_70_c
  wire :res_csa_70_car
  wire :res_csa_70_sum
  wire :res_csa_71_a
  wire :res_csa_71_b
  wire :res_csa_71_c
  wire :res_csa_71_car
  wire :res_csa_71_sum
  wire :res_csa_72_a
  wire :res_csa_72_b
  wire :res_csa_72_c
  wire :res_csa_72_car
  wire :res_csa_72_sum
  wire :res_csa_73_a
  wire :res_csa_73_b
  wire :res_csa_73_c
  wire :res_csa_73_car
  wire :res_csa_73_sum
  wire :res_csa_74_a
  wire :res_csa_74_b
  wire :res_csa_74_c
  wire :res_csa_74_car
  wire :res_csa_74_sum
  wire :res_csa_75_a
  wire :res_csa_75_b
  wire :res_csa_75_c
  wire :res_csa_75_car
  wire :res_csa_75_sum
  wire :res_csa_76_a
  wire :res_csa_76_b
  wire :res_csa_76_c
  wire :res_csa_76_car
  wire :res_csa_76_sum
  wire :res_csa_77_a
  wire :res_csa_77_b
  wire :res_csa_77_c
  wire :res_csa_77_car
  wire :res_csa_77_sum
  wire :res_csa_78_a
  wire :res_csa_78_b
  wire :res_csa_78_c
  wire :res_csa_78_car
  wire :res_csa_78_sum
  wire :res_csa_79_a
  wire :res_csa_79_b
  wire :res_csa_79_c
  wire :res_csa_79_car
  wire :res_csa_79_sum
  wire :res_csa_80_a
  wire :res_csa_80_b
  wire :res_csa_80_c
  wire :res_csa_80_car
  wire :res_csa_80_sum
  wire :res_csa_81_a
  wire :res_csa_81_b
  wire :res_csa_81_c
  wire :res_csa_81_car
  wire :res_csa_81_sum
  wire :res_csa_82_a
  wire :res_csa_82_b
  wire :res_csa_82_c
  wire :res_csa_82_car
  wire :res_csa_82_sum
  wire :res_csa_83_a
  wire :res_csa_83_b
  wire :res_csa_83_c
  wire :res_csa_83_car
  wire :res_csa_83_sum
  wire :res_csa_84_a
  wire :res_csa_84_b
  wire :res_csa_84_c
  wire :res_csa_84_car
  wire :res_csa_84_sum
  wire :res_csa_85_a
  wire :res_csa_85_b
  wire :res_csa_85_c
  wire :res_csa_85_car
  wire :res_csa_85_sum
  wire :res_csa_86_a
  wire :res_csa_86_b
  wire :res_csa_86_c
  wire :res_csa_86_car
  wire :res_csa_86_sum
  wire :res_csa_87_a
  wire :res_csa_87_b
  wire :res_csa_87_c
  wire :res_csa_87_car
  wire :res_csa_87_sum
  wire :res_csa_88_a
  wire :res_csa_88_b
  wire :res_csa_88_c
  wire :res_csa_88_car
  wire :res_csa_88_sum
  wire :res_csa_89_a
  wire :res_csa_89_b
  wire :res_csa_89_c
  wire :res_csa_89_car
  wire :res_csa_89_sum
  wire :res_csa_90_a
  wire :res_csa_90_b
  wire :res_csa_90_c
  wire :res_csa_90_car
  wire :res_csa_90_sum
  wire :res_csa_91_a
  wire :res_csa_91_b
  wire :res_csa_91_c
  wire :res_csa_91_car
  wire :res_csa_91_sum
  wire :res_csa_92_a
  wire :res_csa_92_b
  wire :res_csa_92_c
  wire :res_csa_92_car
  wire :res_csa_92_sum
  wire :res_csa_93_a
  wire :res_csa_93_b
  wire :res_csa_93_c
  wire :res_csa_93_car
  wire :res_csa_93_sum
  wire :res_csa_94_a
  wire :res_csa_94_b
  wire :res_csa_94_c
  wire :res_csa_94_car
  wire :res_csa_94_sum
  wire :res_csa_95_a
  wire :res_csa_95_b
  wire :res_csa_95_c
  wire :res_csa_95_car
  wire :res_csa_95_sum
  wire :res_csa_96_a
  wire :res_csa_96_b
  wire :res_csa_96_c
  wire :res_csa_96_car
  wire :res_csa_96_sum
  wire :res_csa_97_a
  wire :res_csa_97_b
  wire :res_csa_97_c
  wire :res_csa_97_car
  wire :res_csa_97_sum
  wire :res_csa_98_a
  wire :res_csa_98_b
  wire :res_csa_98_c
  wire :res_csa_98_car
  wire :res_csa_98_sum
  wire :res_csa_99_a
  wire :res_csa_99_b
  wire :res_csa_99_c
  wire :res_csa_99_car
  wire :res_csa_99_sum
  wire :res_csa_100_a
  wire :res_csa_100_b
  wire :res_csa_100_c
  wire :res_csa_100_car
  wire :res_csa_100_sum
  wire :res_csa_101_a
  wire :res_csa_101_b
  wire :res_csa_101_c
  wire :res_csa_101_car
  wire :res_csa_101_sum
  wire :res_csa_102_a
  wire :res_csa_102_b
  wire :res_csa_102_c
  wire :res_csa_102_car
  wire :res_csa_102_sum
  wire :res_csa_103_a
  wire :res_csa_103_b
  wire :res_csa_103_c
  wire :res_csa_103_car
  wire :res_csa_103_sum
  wire :res_csa_104_a
  wire :res_csa_104_b
  wire :res_csa_104_c
  wire :res_csa_104_car
  wire :res_csa_104_sum
  wire :res_csa_105_a
  wire :res_csa_105_b
  wire :res_csa_105_c
  wire :res_csa_105_car
  wire :res_csa_105_sum
  wire :res_csa_106_a
  wire :res_csa_106_b
  wire :res_csa_106_c
  wire :res_csa_106_car
  wire :res_csa_106_sum
  wire :res_csa_107_a
  wire :res_csa_107_b
  wire :res_csa_107_c
  wire :res_csa_107_car
  wire :res_csa_107_sum
  wire :res_csa_108_a
  wire :res_csa_108_b
  wire :res_csa_108_c
  wire :res_csa_108_car
  wire :res_csa_108_sum
  wire :res_csa_109_a
  wire :res_csa_109_b
  wire :res_csa_109_c
  wire :res_csa_109_car
  wire :res_csa_109_sum
  wire :res_csa_110_a
  wire :res_csa_110_b
  wire :res_csa_110_c
  wire :res_csa_110_car
  wire :res_csa_110_sum
  wire :res_csa_111_a
  wire :res_csa_111_b
  wire :res_csa_111_c
  wire :res_csa_111_car
  wire :res_csa_111_sum
  wire :res_csa_112_a
  wire :res_csa_112_b
  wire :res_csa_112_c
  wire :res_csa_112_car
  wire :res_csa_112_sum
  wire :res_csa_113_a
  wire :res_csa_113_b
  wire :res_csa_113_c
  wire :res_csa_113_car
  wire :res_csa_113_sum
  wire :res_csa_114_a
  wire :res_csa_114_b
  wire :res_csa_114_c
  wire :res_csa_114_car
  wire :res_csa_114_sum
  wire :res_csa_115_a
  wire :res_csa_115_b
  wire :res_csa_115_c
  wire :res_csa_115_car
  wire :res_csa_115_sum
  wire :res_csa_116_a
  wire :res_csa_116_b
  wire :res_csa_116_c
  wire :res_csa_116_car
  wire :res_csa_116_sum
  wire :res_csa_117_a
  wire :res_csa_117_b
  wire :res_csa_117_c
  wire :res_csa_117_car
  wire :res_csa_117_sum
  wire :res_csa_118_a
  wire :res_csa_118_b
  wire :res_csa_118_c
  wire :res_csa_118_car
  wire :res_csa_118_sum
  wire :res_csa_119_a
  wire :res_csa_119_b
  wire :res_csa_119_c
  wire :res_csa_119_car
  wire :res_csa_119_sum
  wire :res_csa_120_a
  wire :res_csa_120_b
  wire :res_csa_120_c
  wire :res_csa_120_car
  wire :res_csa_120_sum
  wire :res_csa_121_a
  wire :res_csa_121_b
  wire :res_csa_121_c
  wire :res_csa_121_car
  wire :res_csa_121_sum
  wire :res_csa_122_a
  wire :res_csa_122_b
  wire :res_csa_122_c
  wire :res_csa_122_car
  wire :res_csa_122_sum
  wire :res_csa_123_a
  wire :res_csa_123_b
  wire :res_csa_123_c
  wire :res_csa_123_car
  wire :res_csa_123_sum
  wire :res_csa_124_a
  wire :res_csa_124_b
  wire :res_csa_124_c
  wire :res_csa_124_car
  wire :res_csa_124_sum
  wire :res_csa_125_a
  wire :res_csa_125_b
  wire :res_csa_125_c
  wire :res_csa_125_car
  wire :res_csa_125_sum
  wire :res_csa_126_a
  wire :res_csa_126_b
  wire :res_csa_126_c
  wire :res_csa_126_car
  wire :res_csa_126_sum
  wire :res_csa_127_a
  wire :res_csa_127_b
  wire :res_csa_127_c
  wire :res_csa_127_car
  wire :res_csa_127_sum
  wire :res_csa_128_a
  wire :res_csa_128_b
  wire :res_csa_128_c
  wire :res_csa_128_car
  wire :res_csa_128_sum
  wire :res_csa_129_a
  wire :res_csa_129_b
  wire :res_csa_129_c
  wire :res_csa_129_car
  wire :res_csa_129_sum
  wire :res_csa_130_a
  wire :res_csa_130_b
  wire :res_csa_130_c
  wire :res_csa_130_car
  wire :res_csa_130_sum
  wire :res_csa_131_a
  wire :res_csa_131_b
  wire :res_csa_131_c
  wire :res_csa_131_car
  wire :res_csa_131_sum
  wire :res_csa_132_a
  wire :res_csa_132_b
  wire :res_csa_132_c
  wire :res_csa_132_car
  wire :res_csa_132_sum
  wire :res_csa_133_a
  wire :res_csa_133_b
  wire :res_csa_133_c
  wire :res_csa_133_car
  wire :res_csa_133_sum
  wire :res_csa_134_a
  wire :res_csa_134_b
  wire :res_csa_134_c
  wire :res_csa_134_car
  wire :res_csa_134_sum
  wire :res_csa_135_a
  wire :res_csa_135_b
  wire :res_csa_135_c
  wire :res_csa_135_car
  wire :res_csa_135_sum
  wire :res_csa_136_a
  wire :res_csa_136_b
  wire :res_csa_136_c
  wire :res_csa_136_car
  wire :res_csa_136_sum
  wire :res_csa_137_a
  wire :res_csa_137_b
  wire :res_csa_137_c
  wire :res_csa_137_car
  wire :res_csa_137_sum
  wire :res_csa_138_a
  wire :res_csa_138_b
  wire :res_csa_138_c
  wire :res_csa_138_car
  wire :res_csa_138_sum
  wire :res_csa_139_a
  wire :res_csa_139_b
  wire :res_csa_139_c
  wire :res_csa_139_car
  wire :res_csa_139_sum
  wire :res_csa_140_a
  wire :res_csa_140_b
  wire :res_csa_140_c
  wire :res_csa_140_car
  wire :res_csa_140_sum
  wire :res_csa_141_a
  wire :res_csa_141_b
  wire :res_csa_141_c
  wire :res_csa_141_car
  wire :res_csa_141_sum
  wire :res_csa_142_a
  wire :res_csa_142_b
  wire :res_csa_142_c
  wire :res_csa_142_car
  wire :res_csa_142_sum
  wire :res_csa_143_a
  wire :res_csa_143_b
  wire :res_csa_143_c
  wire :res_csa_143_car
  wire :res_csa_143_sum
  wire :res_csa_144_a
  wire :res_csa_144_b
  wire :res_csa_144_c
  wire :res_csa_144_car
  wire :res_csa_144_sum
  wire :res_csa_145_a
  wire :res_csa_145_b
  wire :res_csa_145_c
  wire :res_csa_145_car
  wire :res_csa_145_sum
  wire :res_csa_146_a
  wire :res_csa_146_b
  wire :res_csa_146_c
  wire :res_csa_146_car
  wire :res_csa_146_sum
  wire :res_csa_147_a
  wire :res_csa_147_b
  wire :res_csa_147_c
  wire :res_csa_147_car
  wire :res_csa_147_sum
  wire :res_csa_148_a
  wire :res_csa_148_b
  wire :res_csa_148_c
  wire :res_csa_148_car
  wire :res_csa_148_sum
  wire :res_csa_149_a
  wire :res_csa_149_b
  wire :res_csa_149_c
  wire :res_csa_149_car
  wire :res_csa_149_sum
  wire :res_csa_150_a
  wire :res_csa_150_b
  wire :res_csa_150_c
  wire :res_csa_150_car
  wire :res_csa_150_sum
  wire :res_csa_151_a
  wire :res_csa_151_b
  wire :res_csa_151_c
  wire :res_csa_151_car
  wire :res_csa_151_sum
  wire :res_csa_152_a
  wire :res_csa_152_b
  wire :res_csa_152_c
  wire :res_csa_152_car
  wire :res_csa_152_sum
  wire :res_csa_153_a
  wire :res_csa_153_b
  wire :res_csa_153_c
  wire :res_csa_153_car
  wire :res_csa_153_sum
  wire :res_csa_154_a
  wire :res_csa_154_b
  wire :res_csa_154_c
  wire :res_csa_154_car
  wire :res_csa_154_sum
  wire :res_csa_155_a
  wire :res_csa_155_b
  wire :res_csa_155_c
  wire :res_csa_155_car
  wire :res_csa_155_sum
  wire :res_csa_156_a
  wire :res_csa_156_b
  wire :res_csa_156_c
  wire :res_csa_156_car
  wire :res_csa_156_sum
  wire :res_csa_157_a
  wire :res_csa_157_b
  wire :res_csa_157_c
  wire :res_csa_157_car
  wire :res_csa_157_sum
  wire :res_csa_158_a
  wire :res_csa_158_b
  wire :res_csa_158_c
  wire :res_csa_158_car
  wire :res_csa_158_sum
  wire :res_csa_159_a
  wire :res_csa_159_b
  wire :res_csa_159_c
  wire :res_csa_159_car
  wire :res_csa_159_sum
  wire :res_csa_160_a
  wire :res_csa_160_b
  wire :res_csa_160_c
  wire :res_csa_160_car
  wire :res_csa_160_sum
  wire :res_csa_161_a
  wire :res_csa_161_b
  wire :res_csa_161_c
  wire :res_csa_161_car
  wire :res_csa_161_sum
  wire :ex4_000_lat_qb, width: 53
  wire :ex4_053_sum_lat_qb, width: 110
  wire :ex4_053_car_lat_qb, width: 109
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_din, width: 5
  wire :act_lat_dout, width: 5
  wire :sa3_ex4_lcb_delay_lclkr
  wire :sa3_ex4_lcb_mpw1_b
  wire :ex3_sum_b_0_0
  wire :ex3_sum_b_108_108
  wire :ex3_sum_b_109_109
  wire :ex3_car_b_108_108
  wire :act_spare_unused_0_0
  wire :act_spare_unused_1_1
  wire :act_spare_unused_2_2
  wire :act_spare_unused_3_3

  instance :res_csa_55, TriCsa32
  port :res_csa_55_a => [:res_csa_55, :a]
  port :res_csa_55_b => [:res_csa_55, :b]
  port :res_csa_55_c => [:res_csa_55, :c]
  port [:res_csa_55, :car] => :res_csa_55_car
  port [:res_csa_55, :sum] => :res_csa_55_sum
  port :vdd => [:res_csa_55, :vd]
  port :gnd => [:res_csa_55, :gd]

  instance :res_csa_56, TriCsa32
  port :res_csa_56_a => [:res_csa_56, :a]
  port :res_csa_56_b => [:res_csa_56, :b]
  port :res_csa_56_c => [:res_csa_56, :c]
  port [:res_csa_56, :car] => :res_csa_56_car
  port [:res_csa_56, :sum] => :res_csa_56_sum
  port :vdd => [:res_csa_56, :vd]
  port :gnd => [:res_csa_56, :gd]

  instance :res_csa_57, TriCsa32
  port :res_csa_57_a => [:res_csa_57, :a]
  port :res_csa_57_b => [:res_csa_57, :b]
  port :res_csa_57_c => [:res_csa_57, :c]
  port [:res_csa_57, :car] => :res_csa_57_car
  port [:res_csa_57, :sum] => :res_csa_57_sum
  port :vdd => [:res_csa_57, :vd]
  port :gnd => [:res_csa_57, :gd]

  instance :res_csa_58, TriCsa32
  port :res_csa_58_a => [:res_csa_58, :a]
  port :res_csa_58_b => [:res_csa_58, :b]
  port :res_csa_58_c => [:res_csa_58, :c]
  port [:res_csa_58, :car] => :res_csa_58_car
  port [:res_csa_58, :sum] => :res_csa_58_sum
  port :vdd => [:res_csa_58, :vd]
  port :gnd => [:res_csa_58, :gd]

  instance :res_csa_59, TriCsa32
  port :res_csa_59_a => [:res_csa_59, :a]
  port :res_csa_59_b => [:res_csa_59, :b]
  port :res_csa_59_c => [:res_csa_59, :c]
  port [:res_csa_59, :car] => :res_csa_59_car
  port [:res_csa_59, :sum] => :res_csa_59_sum
  port :vdd => [:res_csa_59, :vd]
  port :gnd => [:res_csa_59, :gd]

  instance :res_csa_60, TriCsa32
  port :res_csa_60_a => [:res_csa_60, :a]
  port :res_csa_60_b => [:res_csa_60, :b]
  port :res_csa_60_c => [:res_csa_60, :c]
  port [:res_csa_60, :car] => :res_csa_60_car
  port [:res_csa_60, :sum] => :res_csa_60_sum
  port :vdd => [:res_csa_60, :vd]
  port :gnd => [:res_csa_60, :gd]

  instance :res_csa_61, TriCsa32
  port :res_csa_61_a => [:res_csa_61, :a]
  port :res_csa_61_b => [:res_csa_61, :b]
  port :res_csa_61_c => [:res_csa_61, :c]
  port [:res_csa_61, :car] => :res_csa_61_car
  port [:res_csa_61, :sum] => :res_csa_61_sum
  port :vdd => [:res_csa_61, :vd]
  port :gnd => [:res_csa_61, :gd]

  instance :res_csa_62, TriCsa32
  port :res_csa_62_a => [:res_csa_62, :a]
  port :res_csa_62_b => [:res_csa_62, :b]
  port :res_csa_62_c => [:res_csa_62, :c]
  port [:res_csa_62, :car] => :res_csa_62_car
  port [:res_csa_62, :sum] => :res_csa_62_sum
  port :vdd => [:res_csa_62, :vd]
  port :gnd => [:res_csa_62, :gd]

  instance :res_csa_63, TriCsa32
  port :res_csa_63_a => [:res_csa_63, :a]
  port :res_csa_63_b => [:res_csa_63, :b]
  port :res_csa_63_c => [:res_csa_63, :c]
  port [:res_csa_63, :car] => :res_csa_63_car
  port [:res_csa_63, :sum] => :res_csa_63_sum
  port :vdd => [:res_csa_63, :vd]
  port :gnd => [:res_csa_63, :gd]

  instance :res_csa_64, TriCsa32
  port :res_csa_64_a => [:res_csa_64, :a]
  port :res_csa_64_b => [:res_csa_64, :b]
  port :res_csa_64_c => [:res_csa_64, :c]
  port [:res_csa_64, :car] => :res_csa_64_car
  port [:res_csa_64, :sum] => :res_csa_64_sum
  port :vdd => [:res_csa_64, :vd]
  port :gnd => [:res_csa_64, :gd]

  instance :res_csa_65, TriCsa32
  port :res_csa_65_a => [:res_csa_65, :a]
  port :res_csa_65_b => [:res_csa_65, :b]
  port :res_csa_65_c => [:res_csa_65, :c]
  port [:res_csa_65, :car] => :res_csa_65_car
  port [:res_csa_65, :sum] => :res_csa_65_sum
  port :vdd => [:res_csa_65, :vd]
  port :gnd => [:res_csa_65, :gd]

  instance :res_csa_66, TriCsa32
  port :res_csa_66_a => [:res_csa_66, :a]
  port :res_csa_66_b => [:res_csa_66, :b]
  port :res_csa_66_c => [:res_csa_66, :c]
  port [:res_csa_66, :car] => :res_csa_66_car
  port [:res_csa_66, :sum] => :res_csa_66_sum
  port :vdd => [:res_csa_66, :vd]
  port :gnd => [:res_csa_66, :gd]

  instance :res_csa_67, TriCsa32
  port :res_csa_67_a => [:res_csa_67, :a]
  port :res_csa_67_b => [:res_csa_67, :b]
  port :res_csa_67_c => [:res_csa_67, :c]
  port [:res_csa_67, :car] => :res_csa_67_car
  port [:res_csa_67, :sum] => :res_csa_67_sum
  port :vdd => [:res_csa_67, :vd]
  port :gnd => [:res_csa_67, :gd]

  instance :res_csa_68, TriCsa32
  port :res_csa_68_a => [:res_csa_68, :a]
  port :res_csa_68_b => [:res_csa_68, :b]
  port :res_csa_68_c => [:res_csa_68, :c]
  port [:res_csa_68, :car] => :res_csa_68_car
  port [:res_csa_68, :sum] => :res_csa_68_sum
  port :vdd => [:res_csa_68, :vd]
  port :gnd => [:res_csa_68, :gd]

  instance :res_csa_69, TriCsa32
  port :res_csa_69_a => [:res_csa_69, :a]
  port :res_csa_69_b => [:res_csa_69, :b]
  port :res_csa_69_c => [:res_csa_69, :c]
  port [:res_csa_69, :car] => :res_csa_69_car
  port [:res_csa_69, :sum] => :res_csa_69_sum
  port :vdd => [:res_csa_69, :vd]
  port :gnd => [:res_csa_69, :gd]

  instance :res_csa_70, TriCsa32
  port :res_csa_70_a => [:res_csa_70, :a]
  port :res_csa_70_b => [:res_csa_70, :b]
  port :res_csa_70_c => [:res_csa_70, :c]
  port [:res_csa_70, :car] => :res_csa_70_car
  port [:res_csa_70, :sum] => :res_csa_70_sum
  port :vdd => [:res_csa_70, :vd]
  port :gnd => [:res_csa_70, :gd]

  instance :res_csa_71, TriCsa32
  port :res_csa_71_a => [:res_csa_71, :a]
  port :res_csa_71_b => [:res_csa_71, :b]
  port :res_csa_71_c => [:res_csa_71, :c]
  port [:res_csa_71, :car] => :res_csa_71_car
  port [:res_csa_71, :sum] => :res_csa_71_sum
  port :vdd => [:res_csa_71, :vd]
  port :gnd => [:res_csa_71, :gd]

  instance :res_csa_72, TriCsa32
  port :res_csa_72_a => [:res_csa_72, :a]
  port :res_csa_72_b => [:res_csa_72, :b]
  port :res_csa_72_c => [:res_csa_72, :c]
  port [:res_csa_72, :car] => :res_csa_72_car
  port [:res_csa_72, :sum] => :res_csa_72_sum
  port :vdd => [:res_csa_72, :vd]
  port :gnd => [:res_csa_72, :gd]

  instance :res_csa_73, TriCsa32
  port :res_csa_73_a => [:res_csa_73, :a]
  port :res_csa_73_b => [:res_csa_73, :b]
  port :res_csa_73_c => [:res_csa_73, :c]
  port [:res_csa_73, :car] => :res_csa_73_car
  port [:res_csa_73, :sum] => :res_csa_73_sum
  port :vdd => [:res_csa_73, :vd]
  port :gnd => [:res_csa_73, :gd]

  instance :res_csa_74, TriCsa32
  port :res_csa_74_a => [:res_csa_74, :a]
  port :res_csa_74_b => [:res_csa_74, :b]
  port :res_csa_74_c => [:res_csa_74, :c]
  port [:res_csa_74, :car] => :res_csa_74_car
  port [:res_csa_74, :sum] => :res_csa_74_sum
  port :vdd => [:res_csa_74, :vd]
  port :gnd => [:res_csa_74, :gd]

  instance :res_csa_75, TriCsa32
  port :res_csa_75_a => [:res_csa_75, :a]
  port :res_csa_75_b => [:res_csa_75, :b]
  port :res_csa_75_c => [:res_csa_75, :c]
  port [:res_csa_75, :car] => :res_csa_75_car
  port [:res_csa_75, :sum] => :res_csa_75_sum
  port :vdd => [:res_csa_75, :vd]
  port :gnd => [:res_csa_75, :gd]

  instance :res_csa_76, TriCsa32
  port :res_csa_76_a => [:res_csa_76, :a]
  port :res_csa_76_b => [:res_csa_76, :b]
  port :res_csa_76_c => [:res_csa_76, :c]
  port [:res_csa_76, :car] => :res_csa_76_car
  port [:res_csa_76, :sum] => :res_csa_76_sum
  port :vdd => [:res_csa_76, :vd]
  port :gnd => [:res_csa_76, :gd]

  instance :res_csa_77, TriCsa32
  port :res_csa_77_a => [:res_csa_77, :a]
  port :res_csa_77_b => [:res_csa_77, :b]
  port :res_csa_77_c => [:res_csa_77, :c]
  port [:res_csa_77, :car] => :res_csa_77_car
  port [:res_csa_77, :sum] => :res_csa_77_sum
  port :vdd => [:res_csa_77, :vd]
  port :gnd => [:res_csa_77, :gd]

  instance :res_csa_78, TriCsa32
  port :res_csa_78_a => [:res_csa_78, :a]
  port :res_csa_78_b => [:res_csa_78, :b]
  port :res_csa_78_c => [:res_csa_78, :c]
  port [:res_csa_78, :car] => :res_csa_78_car
  port [:res_csa_78, :sum] => :res_csa_78_sum
  port :vdd => [:res_csa_78, :vd]
  port :gnd => [:res_csa_78, :gd]

  instance :res_csa_79, TriCsa32
  port :res_csa_79_a => [:res_csa_79, :a]
  port :res_csa_79_b => [:res_csa_79, :b]
  port :res_csa_79_c => [:res_csa_79, :c]
  port [:res_csa_79, :car] => :res_csa_79_car
  port [:res_csa_79, :sum] => :res_csa_79_sum
  port :vdd => [:res_csa_79, :vd]
  port :gnd => [:res_csa_79, :gd]

  instance :res_csa_80, TriCsa32
  port :res_csa_80_a => [:res_csa_80, :a]
  port :res_csa_80_b => [:res_csa_80, :b]
  port :res_csa_80_c => [:res_csa_80, :c]
  port [:res_csa_80, :car] => :res_csa_80_car
  port [:res_csa_80, :sum] => :res_csa_80_sum
  port :vdd => [:res_csa_80, :vd]
  port :gnd => [:res_csa_80, :gd]

  instance :res_csa_81, TriCsa32
  port :res_csa_81_a => [:res_csa_81, :a]
  port :res_csa_81_b => [:res_csa_81, :b]
  port :res_csa_81_c => [:res_csa_81, :c]
  port [:res_csa_81, :car] => :res_csa_81_car
  port [:res_csa_81, :sum] => :res_csa_81_sum
  port :vdd => [:res_csa_81, :vd]
  port :gnd => [:res_csa_81, :gd]

  instance :res_csa_82, TriCsa32
  port :res_csa_82_a => [:res_csa_82, :a]
  port :res_csa_82_b => [:res_csa_82, :b]
  port :res_csa_82_c => [:res_csa_82, :c]
  port [:res_csa_82, :car] => :res_csa_82_car
  port [:res_csa_82, :sum] => :res_csa_82_sum
  port :vdd => [:res_csa_82, :vd]
  port :gnd => [:res_csa_82, :gd]

  instance :res_csa_83, TriCsa32
  port :res_csa_83_a => [:res_csa_83, :a]
  port :res_csa_83_b => [:res_csa_83, :b]
  port :res_csa_83_c => [:res_csa_83, :c]
  port [:res_csa_83, :car] => :res_csa_83_car
  port [:res_csa_83, :sum] => :res_csa_83_sum
  port :vdd => [:res_csa_83, :vd]
  port :gnd => [:res_csa_83, :gd]

  instance :res_csa_84, TriCsa32
  port :res_csa_84_a => [:res_csa_84, :a]
  port :res_csa_84_b => [:res_csa_84, :b]
  port :res_csa_84_c => [:res_csa_84, :c]
  port [:res_csa_84, :car] => :res_csa_84_car
  port [:res_csa_84, :sum] => :res_csa_84_sum
  port :vdd => [:res_csa_84, :vd]
  port :gnd => [:res_csa_84, :gd]

  instance :res_csa_85, TriCsa32
  port :res_csa_85_a => [:res_csa_85, :a]
  port :res_csa_85_b => [:res_csa_85, :b]
  port :res_csa_85_c => [:res_csa_85, :c]
  port [:res_csa_85, :car] => :res_csa_85_car
  port [:res_csa_85, :sum] => :res_csa_85_sum
  port :vdd => [:res_csa_85, :vd]
  port :gnd => [:res_csa_85, :gd]

  instance :res_csa_86, TriCsa32
  port :res_csa_86_a => [:res_csa_86, :a]
  port :res_csa_86_b => [:res_csa_86, :b]
  port :res_csa_86_c => [:res_csa_86, :c]
  port [:res_csa_86, :car] => :res_csa_86_car
  port [:res_csa_86, :sum] => :res_csa_86_sum
  port :vdd => [:res_csa_86, :vd]
  port :gnd => [:res_csa_86, :gd]

  instance :res_csa_87, TriCsa32
  port :res_csa_87_a => [:res_csa_87, :a]
  port :res_csa_87_b => [:res_csa_87, :b]
  port :res_csa_87_c => [:res_csa_87, :c]
  port [:res_csa_87, :car] => :res_csa_87_car
  port [:res_csa_87, :sum] => :res_csa_87_sum
  port :vdd => [:res_csa_87, :vd]
  port :gnd => [:res_csa_87, :gd]

  instance :res_csa_88, TriCsa32
  port :res_csa_88_a => [:res_csa_88, :a]
  port :res_csa_88_b => [:res_csa_88, :b]
  port :res_csa_88_c => [:res_csa_88, :c]
  port [:res_csa_88, :car] => :res_csa_88_car
  port [:res_csa_88, :sum] => :res_csa_88_sum
  port :vdd => [:res_csa_88, :vd]
  port :gnd => [:res_csa_88, :gd]

  instance :res_csa_89, TriCsa32
  port :res_csa_89_a => [:res_csa_89, :a]
  port :res_csa_89_b => [:res_csa_89, :b]
  port :res_csa_89_c => [:res_csa_89, :c]
  port [:res_csa_89, :car] => :res_csa_89_car
  port [:res_csa_89, :sum] => :res_csa_89_sum
  port :vdd => [:res_csa_89, :vd]
  port :gnd => [:res_csa_89, :gd]

  instance :res_csa_90, TriCsa32
  port :res_csa_90_a => [:res_csa_90, :a]
  port :res_csa_90_b => [:res_csa_90, :b]
  port :res_csa_90_c => [:res_csa_90, :c]
  port [:res_csa_90, :car] => :res_csa_90_car
  port [:res_csa_90, :sum] => :res_csa_90_sum
  port :vdd => [:res_csa_90, :vd]
  port :gnd => [:res_csa_90, :gd]

  instance :res_csa_91, TriCsa32
  port :res_csa_91_a => [:res_csa_91, :a]
  port :res_csa_91_b => [:res_csa_91, :b]
  port :res_csa_91_c => [:res_csa_91, :c]
  port [:res_csa_91, :car] => :res_csa_91_car
  port [:res_csa_91, :sum] => :res_csa_91_sum
  port :vdd => [:res_csa_91, :vd]
  port :gnd => [:res_csa_91, :gd]

  instance :res_csa_92, TriCsa32
  port :res_csa_92_a => [:res_csa_92, :a]
  port :res_csa_92_b => [:res_csa_92, :b]
  port :res_csa_92_c => [:res_csa_92, :c]
  port [:res_csa_92, :car] => :res_csa_92_car
  port [:res_csa_92, :sum] => :res_csa_92_sum
  port :vdd => [:res_csa_92, :vd]
  port :gnd => [:res_csa_92, :gd]

  instance :res_csa_93, TriCsa32
  port :res_csa_93_a => [:res_csa_93, :a]
  port :res_csa_93_b => [:res_csa_93, :b]
  port :res_csa_93_c => [:res_csa_93, :c]
  port [:res_csa_93, :car] => :res_csa_93_car
  port [:res_csa_93, :sum] => :res_csa_93_sum
  port :vdd => [:res_csa_93, :vd]
  port :gnd => [:res_csa_93, :gd]

  instance :res_csa_94, TriCsa32
  port :res_csa_94_a => [:res_csa_94, :a]
  port :res_csa_94_b => [:res_csa_94, :b]
  port :res_csa_94_c => [:res_csa_94, :c]
  port [:res_csa_94, :car] => :res_csa_94_car
  port [:res_csa_94, :sum] => :res_csa_94_sum
  port :vdd => [:res_csa_94, :vd]
  port :gnd => [:res_csa_94, :gd]

  instance :res_csa_95, TriCsa32
  port :res_csa_95_a => [:res_csa_95, :a]
  port :res_csa_95_b => [:res_csa_95, :b]
  port :res_csa_95_c => [:res_csa_95, :c]
  port [:res_csa_95, :car] => :res_csa_95_car
  port [:res_csa_95, :sum] => :res_csa_95_sum
  port :vdd => [:res_csa_95, :vd]
  port :gnd => [:res_csa_95, :gd]

  instance :res_csa_96, TriCsa32
  port :res_csa_96_a => [:res_csa_96, :a]
  port :res_csa_96_b => [:res_csa_96, :b]
  port :res_csa_96_c => [:res_csa_96, :c]
  port [:res_csa_96, :car] => :res_csa_96_car
  port [:res_csa_96, :sum] => :res_csa_96_sum
  port :vdd => [:res_csa_96, :vd]
  port :gnd => [:res_csa_96, :gd]

  instance :res_csa_97, TriCsa32
  port :res_csa_97_a => [:res_csa_97, :a]
  port :res_csa_97_b => [:res_csa_97, :b]
  port :res_csa_97_c => [:res_csa_97, :c]
  port [:res_csa_97, :car] => :res_csa_97_car
  port [:res_csa_97, :sum] => :res_csa_97_sum
  port :vdd => [:res_csa_97, :vd]
  port :gnd => [:res_csa_97, :gd]

  instance :res_csa_98, TriCsa32
  port :res_csa_98_a => [:res_csa_98, :a]
  port :res_csa_98_b => [:res_csa_98, :b]
  port :res_csa_98_c => [:res_csa_98, :c]
  port [:res_csa_98, :car] => :res_csa_98_car
  port [:res_csa_98, :sum] => :res_csa_98_sum
  port :vdd => [:res_csa_98, :vd]
  port :gnd => [:res_csa_98, :gd]

  instance :res_csa_99, TriCsa32
  port :res_csa_99_a => [:res_csa_99, :a]
  port :res_csa_99_b => [:res_csa_99, :b]
  port :res_csa_99_c => [:res_csa_99, :c]
  port [:res_csa_99, :car] => :res_csa_99_car
  port [:res_csa_99, :sum] => :res_csa_99_sum
  port :vdd => [:res_csa_99, :vd]
  port :gnd => [:res_csa_99, :gd]

  instance :res_csa_100, TriCsa32
  port :res_csa_100_a => [:res_csa_100, :a]
  port :res_csa_100_b => [:res_csa_100, :b]
  port :res_csa_100_c => [:res_csa_100, :c]
  port [:res_csa_100, :car] => :res_csa_100_car
  port [:res_csa_100, :sum] => :res_csa_100_sum
  port :vdd => [:res_csa_100, :vd]
  port :gnd => [:res_csa_100, :gd]

  instance :res_csa_101, TriCsa32
  port :res_csa_101_a => [:res_csa_101, :a]
  port :res_csa_101_b => [:res_csa_101, :b]
  port :res_csa_101_c => [:res_csa_101, :c]
  port [:res_csa_101, :car] => :res_csa_101_car
  port [:res_csa_101, :sum] => :res_csa_101_sum
  port :vdd => [:res_csa_101, :vd]
  port :gnd => [:res_csa_101, :gd]

  instance :res_csa_102, TriCsa32
  port :res_csa_102_a => [:res_csa_102, :a]
  port :res_csa_102_b => [:res_csa_102, :b]
  port :res_csa_102_c => [:res_csa_102, :c]
  port [:res_csa_102, :car] => :res_csa_102_car
  port [:res_csa_102, :sum] => :res_csa_102_sum
  port :vdd => [:res_csa_102, :vd]
  port :gnd => [:res_csa_102, :gd]

  instance :res_csa_103, TriCsa32
  port :res_csa_103_a => [:res_csa_103, :a]
  port :res_csa_103_b => [:res_csa_103, :b]
  port :res_csa_103_c => [:res_csa_103, :c]
  port [:res_csa_103, :car] => :res_csa_103_car
  port [:res_csa_103, :sum] => :res_csa_103_sum
  port :vdd => [:res_csa_103, :vd]
  port :gnd => [:res_csa_103, :gd]

  instance :res_csa_104, TriCsa32
  port :res_csa_104_a => [:res_csa_104, :a]
  port :res_csa_104_b => [:res_csa_104, :b]
  port :res_csa_104_c => [:res_csa_104, :c]
  port [:res_csa_104, :car] => :res_csa_104_car
  port [:res_csa_104, :sum] => :res_csa_104_sum
  port :vdd => [:res_csa_104, :vd]
  port :gnd => [:res_csa_104, :gd]

  instance :res_csa_105, TriCsa32
  port :res_csa_105_a => [:res_csa_105, :a]
  port :res_csa_105_b => [:res_csa_105, :b]
  port :res_csa_105_c => [:res_csa_105, :c]
  port [:res_csa_105, :car] => :res_csa_105_car
  port [:res_csa_105, :sum] => :res_csa_105_sum
  port :vdd => [:res_csa_105, :vd]
  port :gnd => [:res_csa_105, :gd]

  instance :res_csa_106, TriCsa32
  port :res_csa_106_a => [:res_csa_106, :a]
  port :res_csa_106_b => [:res_csa_106, :b]
  port :res_csa_106_c => [:res_csa_106, :c]
  port [:res_csa_106, :car] => :res_csa_106_car
  port [:res_csa_106, :sum] => :res_csa_106_sum
  port :vdd => [:res_csa_106, :vd]
  port :gnd => [:res_csa_106, :gd]

  instance :res_csa_107, TriCsa32
  port :res_csa_107_a => [:res_csa_107, :a]
  port :res_csa_107_b => [:res_csa_107, :b]
  port :res_csa_107_c => [:res_csa_107, :c]
  port [:res_csa_107, :car] => :res_csa_107_car
  port [:res_csa_107, :sum] => :res_csa_107_sum
  port :vdd => [:res_csa_107, :vd]
  port :gnd => [:res_csa_107, :gd]

  instance :res_csa_108, TriCsa32
  port :res_csa_108_a => [:res_csa_108, :a]
  port :res_csa_108_b => [:res_csa_108, :b]
  port :res_csa_108_c => [:res_csa_108, :c]
  port [:res_csa_108, :car] => :res_csa_108_car
  port [:res_csa_108, :sum] => :res_csa_108_sum
  port :vdd => [:res_csa_108, :vd]
  port :gnd => [:res_csa_108, :gd]

  instance :res_csa_109, TriCsa32
  port :res_csa_109_a => [:res_csa_109, :a]
  port :res_csa_109_b => [:res_csa_109, :b]
  port :res_csa_109_c => [:res_csa_109, :c]
  port [:res_csa_109, :car] => :res_csa_109_car
  port [:res_csa_109, :sum] => :res_csa_109_sum
  port :vdd => [:res_csa_109, :vd]
  port :gnd => [:res_csa_109, :gd]

  instance :res_csa_110, TriCsa32
  port :res_csa_110_a => [:res_csa_110, :a]
  port :res_csa_110_b => [:res_csa_110, :b]
  port :res_csa_110_c => [:res_csa_110, :c]
  port [:res_csa_110, :car] => :res_csa_110_car
  port [:res_csa_110, :sum] => :res_csa_110_sum
  port :vdd => [:res_csa_110, :vd]
  port :gnd => [:res_csa_110, :gd]

  instance :res_csa_111, TriCsa32
  port :res_csa_111_a => [:res_csa_111, :a]
  port :res_csa_111_b => [:res_csa_111, :b]
  port :res_csa_111_c => [:res_csa_111, :c]
  port [:res_csa_111, :car] => :res_csa_111_car
  port [:res_csa_111, :sum] => :res_csa_111_sum
  port :vdd => [:res_csa_111, :vd]
  port :gnd => [:res_csa_111, :gd]

  instance :res_csa_112, TriCsa32
  port :res_csa_112_a => [:res_csa_112, :a]
  port :res_csa_112_b => [:res_csa_112, :b]
  port :res_csa_112_c => [:res_csa_112, :c]
  port [:res_csa_112, :car] => :res_csa_112_car
  port [:res_csa_112, :sum] => :res_csa_112_sum
  port :vdd => [:res_csa_112, :vd]
  port :gnd => [:res_csa_112, :gd]

  instance :res_csa_113, TriCsa32
  port :res_csa_113_a => [:res_csa_113, :a]
  port :res_csa_113_b => [:res_csa_113, :b]
  port :res_csa_113_c => [:res_csa_113, :c]
  port [:res_csa_113, :car] => :res_csa_113_car
  port [:res_csa_113, :sum] => :res_csa_113_sum
  port :vdd => [:res_csa_113, :vd]
  port :gnd => [:res_csa_113, :gd]

  instance :res_csa_114, TriCsa32
  port :res_csa_114_a => [:res_csa_114, :a]
  port :res_csa_114_b => [:res_csa_114, :b]
  port :res_csa_114_c => [:res_csa_114, :c]
  port [:res_csa_114, :car] => :res_csa_114_car
  port [:res_csa_114, :sum] => :res_csa_114_sum
  port :vdd => [:res_csa_114, :vd]
  port :gnd => [:res_csa_114, :gd]

  instance :res_csa_115, TriCsa32
  port :res_csa_115_a => [:res_csa_115, :a]
  port :res_csa_115_b => [:res_csa_115, :b]
  port :res_csa_115_c => [:res_csa_115, :c]
  port [:res_csa_115, :car] => :res_csa_115_car
  port [:res_csa_115, :sum] => :res_csa_115_sum
  port :vdd => [:res_csa_115, :vd]
  port :gnd => [:res_csa_115, :gd]

  instance :res_csa_116, TriCsa32
  port :res_csa_116_a => [:res_csa_116, :a]
  port :res_csa_116_b => [:res_csa_116, :b]
  port :res_csa_116_c => [:res_csa_116, :c]
  port [:res_csa_116, :car] => :res_csa_116_car
  port [:res_csa_116, :sum] => :res_csa_116_sum
  port :vdd => [:res_csa_116, :vd]
  port :gnd => [:res_csa_116, :gd]

  instance :res_csa_117, TriCsa32
  port :res_csa_117_a => [:res_csa_117, :a]
  port :res_csa_117_b => [:res_csa_117, :b]
  port :res_csa_117_c => [:res_csa_117, :c]
  port [:res_csa_117, :car] => :res_csa_117_car
  port [:res_csa_117, :sum] => :res_csa_117_sum
  port :vdd => [:res_csa_117, :vd]
  port :gnd => [:res_csa_117, :gd]

  instance :res_csa_118, TriCsa32
  port :res_csa_118_a => [:res_csa_118, :a]
  port :res_csa_118_b => [:res_csa_118, :b]
  port :res_csa_118_c => [:res_csa_118, :c]
  port [:res_csa_118, :car] => :res_csa_118_car
  port [:res_csa_118, :sum] => :res_csa_118_sum
  port :vdd => [:res_csa_118, :vd]
  port :gnd => [:res_csa_118, :gd]

  instance :res_csa_119, TriCsa32
  port :res_csa_119_a => [:res_csa_119, :a]
  port :res_csa_119_b => [:res_csa_119, :b]
  port :res_csa_119_c => [:res_csa_119, :c]
  port [:res_csa_119, :car] => :res_csa_119_car
  port [:res_csa_119, :sum] => :res_csa_119_sum
  port :vdd => [:res_csa_119, :vd]
  port :gnd => [:res_csa_119, :gd]

  instance :res_csa_120, TriCsa32
  port :res_csa_120_a => [:res_csa_120, :a]
  port :res_csa_120_b => [:res_csa_120, :b]
  port :res_csa_120_c => [:res_csa_120, :c]
  port [:res_csa_120, :car] => :res_csa_120_car
  port [:res_csa_120, :sum] => :res_csa_120_sum
  port :vdd => [:res_csa_120, :vd]
  port :gnd => [:res_csa_120, :gd]

  instance :res_csa_121, TriCsa32
  port :res_csa_121_a => [:res_csa_121, :a]
  port :res_csa_121_b => [:res_csa_121, :b]
  port :res_csa_121_c => [:res_csa_121, :c]
  port [:res_csa_121, :car] => :res_csa_121_car
  port [:res_csa_121, :sum] => :res_csa_121_sum
  port :vdd => [:res_csa_121, :vd]
  port :gnd => [:res_csa_121, :gd]

  instance :res_csa_122, TriCsa32
  port :res_csa_122_a => [:res_csa_122, :a]
  port :res_csa_122_b => [:res_csa_122, :b]
  port :res_csa_122_c => [:res_csa_122, :c]
  port [:res_csa_122, :car] => :res_csa_122_car
  port [:res_csa_122, :sum] => :res_csa_122_sum
  port :vdd => [:res_csa_122, :vd]
  port :gnd => [:res_csa_122, :gd]

  instance :res_csa_123, TriCsa32
  port :res_csa_123_a => [:res_csa_123, :a]
  port :res_csa_123_b => [:res_csa_123, :b]
  port :res_csa_123_c => [:res_csa_123, :c]
  port [:res_csa_123, :car] => :res_csa_123_car
  port [:res_csa_123, :sum] => :res_csa_123_sum
  port :vdd => [:res_csa_123, :vd]
  port :gnd => [:res_csa_123, :gd]

  instance :res_csa_124, TriCsa32
  port :res_csa_124_a => [:res_csa_124, :a]
  port :res_csa_124_b => [:res_csa_124, :b]
  port :res_csa_124_c => [:res_csa_124, :c]
  port [:res_csa_124, :car] => :res_csa_124_car
  port [:res_csa_124, :sum] => :res_csa_124_sum
  port :vdd => [:res_csa_124, :vd]
  port :gnd => [:res_csa_124, :gd]

  instance :res_csa_125, TriCsa32
  port :res_csa_125_a => [:res_csa_125, :a]
  port :res_csa_125_b => [:res_csa_125, :b]
  port :res_csa_125_c => [:res_csa_125, :c]
  port [:res_csa_125, :car] => :res_csa_125_car
  port [:res_csa_125, :sum] => :res_csa_125_sum
  port :vdd => [:res_csa_125, :vd]
  port :gnd => [:res_csa_125, :gd]

  instance :res_csa_126, TriCsa32
  port :res_csa_126_a => [:res_csa_126, :a]
  port :res_csa_126_b => [:res_csa_126, :b]
  port :res_csa_126_c => [:res_csa_126, :c]
  port [:res_csa_126, :car] => :res_csa_126_car
  port [:res_csa_126, :sum] => :res_csa_126_sum
  port :vdd => [:res_csa_126, :vd]
  port :gnd => [:res_csa_126, :gd]

  instance :res_csa_127, TriCsa32
  port :res_csa_127_a => [:res_csa_127, :a]
  port :res_csa_127_b => [:res_csa_127, :b]
  port :res_csa_127_c => [:res_csa_127, :c]
  port [:res_csa_127, :car] => :res_csa_127_car
  port [:res_csa_127, :sum] => :res_csa_127_sum
  port :vdd => [:res_csa_127, :vd]
  port :gnd => [:res_csa_127, :gd]

  instance :res_csa_128, TriCsa32
  port :res_csa_128_a => [:res_csa_128, :a]
  port :res_csa_128_b => [:res_csa_128, :b]
  port :res_csa_128_c => [:res_csa_128, :c]
  port [:res_csa_128, :car] => :res_csa_128_car
  port [:res_csa_128, :sum] => :res_csa_128_sum
  port :vdd => [:res_csa_128, :vd]
  port :gnd => [:res_csa_128, :gd]

  instance :res_csa_129, TriCsa32
  port :res_csa_129_a => [:res_csa_129, :a]
  port :res_csa_129_b => [:res_csa_129, :b]
  port :res_csa_129_c => [:res_csa_129, :c]
  port [:res_csa_129, :car] => :res_csa_129_car
  port [:res_csa_129, :sum] => :res_csa_129_sum
  port :vdd => [:res_csa_129, :vd]
  port :gnd => [:res_csa_129, :gd]

  instance :res_csa_130, TriCsa32
  port :res_csa_130_a => [:res_csa_130, :a]
  port :res_csa_130_b => [:res_csa_130, :b]
  port :res_csa_130_c => [:res_csa_130, :c]
  port [:res_csa_130, :car] => :res_csa_130_car
  port [:res_csa_130, :sum] => :res_csa_130_sum
  port :vdd => [:res_csa_130, :vd]
  port :gnd => [:res_csa_130, :gd]

  instance :res_csa_131, TriCsa32
  port :res_csa_131_a => [:res_csa_131, :a]
  port :res_csa_131_b => [:res_csa_131, :b]
  port :res_csa_131_c => [:res_csa_131, :c]
  port [:res_csa_131, :car] => :res_csa_131_car
  port [:res_csa_131, :sum] => :res_csa_131_sum
  port :vdd => [:res_csa_131, :vd]
  port :gnd => [:res_csa_131, :gd]

  instance :res_csa_132, TriCsa32
  port :res_csa_132_a => [:res_csa_132, :a]
  port :res_csa_132_b => [:res_csa_132, :b]
  port :res_csa_132_c => [:res_csa_132, :c]
  port [:res_csa_132, :car] => :res_csa_132_car
  port [:res_csa_132, :sum] => :res_csa_132_sum
  port :vdd => [:res_csa_132, :vd]
  port :gnd => [:res_csa_132, :gd]

  instance :res_csa_133, TriCsa32
  port :res_csa_133_a => [:res_csa_133, :a]
  port :res_csa_133_b => [:res_csa_133, :b]
  port :res_csa_133_c => [:res_csa_133, :c]
  port [:res_csa_133, :car] => :res_csa_133_car
  port [:res_csa_133, :sum] => :res_csa_133_sum
  port :vdd => [:res_csa_133, :vd]
  port :gnd => [:res_csa_133, :gd]

  instance :res_csa_134, TriCsa32
  port :res_csa_134_a => [:res_csa_134, :a]
  port :res_csa_134_b => [:res_csa_134, :b]
  port :res_csa_134_c => [:res_csa_134, :c]
  port [:res_csa_134, :car] => :res_csa_134_car
  port [:res_csa_134, :sum] => :res_csa_134_sum
  port :vdd => [:res_csa_134, :vd]
  port :gnd => [:res_csa_134, :gd]

  instance :res_csa_135, TriCsa32
  port :res_csa_135_a => [:res_csa_135, :a]
  port :res_csa_135_b => [:res_csa_135, :b]
  port :res_csa_135_c => [:res_csa_135, :c]
  port [:res_csa_135, :car] => :res_csa_135_car
  port [:res_csa_135, :sum] => :res_csa_135_sum
  port :vdd => [:res_csa_135, :vd]
  port :gnd => [:res_csa_135, :gd]

  instance :res_csa_136, TriCsa32
  port :res_csa_136_a => [:res_csa_136, :a]
  port :res_csa_136_b => [:res_csa_136, :b]
  port :res_csa_136_c => [:res_csa_136, :c]
  port [:res_csa_136, :car] => :res_csa_136_car
  port [:res_csa_136, :sum] => :res_csa_136_sum
  port :vdd => [:res_csa_136, :vd]
  port :gnd => [:res_csa_136, :gd]

  instance :res_csa_137, TriCsa32
  port :res_csa_137_a => [:res_csa_137, :a]
  port :res_csa_137_b => [:res_csa_137, :b]
  port :res_csa_137_c => [:res_csa_137, :c]
  port [:res_csa_137, :car] => :res_csa_137_car
  port [:res_csa_137, :sum] => :res_csa_137_sum
  port :vdd => [:res_csa_137, :vd]
  port :gnd => [:res_csa_137, :gd]

  instance :res_csa_138, TriCsa32
  port :res_csa_138_a => [:res_csa_138, :a]
  port :res_csa_138_b => [:res_csa_138, :b]
  port :res_csa_138_c => [:res_csa_138, :c]
  port [:res_csa_138, :car] => :res_csa_138_car
  port [:res_csa_138, :sum] => :res_csa_138_sum
  port :vdd => [:res_csa_138, :vd]
  port :gnd => [:res_csa_138, :gd]

  instance :res_csa_139, TriCsa32
  port :res_csa_139_a => [:res_csa_139, :a]
  port :res_csa_139_b => [:res_csa_139, :b]
  port :res_csa_139_c => [:res_csa_139, :c]
  port [:res_csa_139, :car] => :res_csa_139_car
  port [:res_csa_139, :sum] => :res_csa_139_sum
  port :vdd => [:res_csa_139, :vd]
  port :gnd => [:res_csa_139, :gd]

  instance :res_csa_140, TriCsa32
  port :res_csa_140_a => [:res_csa_140, :a]
  port :res_csa_140_b => [:res_csa_140, :b]
  port :res_csa_140_c => [:res_csa_140, :c]
  port [:res_csa_140, :car] => :res_csa_140_car
  port [:res_csa_140, :sum] => :res_csa_140_sum
  port :vdd => [:res_csa_140, :vd]
  port :gnd => [:res_csa_140, :gd]

  instance :res_csa_141, TriCsa32
  port :res_csa_141_a => [:res_csa_141, :a]
  port :res_csa_141_b => [:res_csa_141, :b]
  port :res_csa_141_c => [:res_csa_141, :c]
  port [:res_csa_141, :car] => :res_csa_141_car
  port [:res_csa_141, :sum] => :res_csa_141_sum
  port :vdd => [:res_csa_141, :vd]
  port :gnd => [:res_csa_141, :gd]

  instance :res_csa_142, TriCsa32
  port :res_csa_142_a => [:res_csa_142, :a]
  port :res_csa_142_b => [:res_csa_142, :b]
  port :res_csa_142_c => [:res_csa_142, :c]
  port [:res_csa_142, :car] => :res_csa_142_car
  port [:res_csa_142, :sum] => :res_csa_142_sum
  port :vdd => [:res_csa_142, :vd]
  port :gnd => [:res_csa_142, :gd]

  instance :res_csa_143, TriCsa32
  port :res_csa_143_a => [:res_csa_143, :a]
  port :res_csa_143_b => [:res_csa_143, :b]
  port :res_csa_143_c => [:res_csa_143, :c]
  port [:res_csa_143, :car] => :res_csa_143_car
  port [:res_csa_143, :sum] => :res_csa_143_sum
  port :vdd => [:res_csa_143, :vd]
  port :gnd => [:res_csa_143, :gd]

  instance :res_csa_144, TriCsa32
  port :res_csa_144_a => [:res_csa_144, :a]
  port :res_csa_144_b => [:res_csa_144, :b]
  port :res_csa_144_c => [:res_csa_144, :c]
  port [:res_csa_144, :car] => :res_csa_144_car
  port [:res_csa_144, :sum] => :res_csa_144_sum
  port :vdd => [:res_csa_144, :vd]
  port :gnd => [:res_csa_144, :gd]

  instance :res_csa_145, TriCsa32
  port :res_csa_145_a => [:res_csa_145, :a]
  port :res_csa_145_b => [:res_csa_145, :b]
  port :res_csa_145_c => [:res_csa_145, :c]
  port [:res_csa_145, :car] => :res_csa_145_car
  port [:res_csa_145, :sum] => :res_csa_145_sum
  port :vdd => [:res_csa_145, :vd]
  port :gnd => [:res_csa_145, :gd]

  instance :res_csa_146, TriCsa32
  port :res_csa_146_a => [:res_csa_146, :a]
  port :res_csa_146_b => [:res_csa_146, :b]
  port :res_csa_146_c => [:res_csa_146, :c]
  port [:res_csa_146, :car] => :res_csa_146_car
  port [:res_csa_146, :sum] => :res_csa_146_sum
  port :vdd => [:res_csa_146, :vd]
  port :gnd => [:res_csa_146, :gd]

  instance :res_csa_147, TriCsa32
  port :res_csa_147_a => [:res_csa_147, :a]
  port :res_csa_147_b => [:res_csa_147, :b]
  port :res_csa_147_c => [:res_csa_147, :c]
  port [:res_csa_147, :car] => :res_csa_147_car
  port [:res_csa_147, :sum] => :res_csa_147_sum
  port :vdd => [:res_csa_147, :vd]
  port :gnd => [:res_csa_147, :gd]

  instance :res_csa_148, TriCsa32
  port :res_csa_148_a => [:res_csa_148, :a]
  port :res_csa_148_b => [:res_csa_148, :b]
  port :res_csa_148_c => [:res_csa_148, :c]
  port [:res_csa_148, :car] => :res_csa_148_car
  port [:res_csa_148, :sum] => :res_csa_148_sum
  port :vdd => [:res_csa_148, :vd]
  port :gnd => [:res_csa_148, :gd]

  instance :res_csa_149, TriCsa32
  port :res_csa_149_a => [:res_csa_149, :a]
  port :res_csa_149_b => [:res_csa_149, :b]
  port :res_csa_149_c => [:res_csa_149, :c]
  port [:res_csa_149, :car] => :res_csa_149_car
  port [:res_csa_149, :sum] => :res_csa_149_sum
  port :vdd => [:res_csa_149, :vd]
  port :gnd => [:res_csa_149, :gd]

  instance :res_csa_150, TriCsa32
  port :res_csa_150_a => [:res_csa_150, :a]
  port :res_csa_150_b => [:res_csa_150, :b]
  port :res_csa_150_c => [:res_csa_150, :c]
  port [:res_csa_150, :car] => :res_csa_150_car
  port [:res_csa_150, :sum] => :res_csa_150_sum
  port :vdd => [:res_csa_150, :vd]
  port :gnd => [:res_csa_150, :gd]

  instance :res_csa_151, TriCsa32
  port :res_csa_151_a => [:res_csa_151, :a]
  port :res_csa_151_b => [:res_csa_151, :b]
  port :res_csa_151_c => [:res_csa_151, :c]
  port [:res_csa_151, :car] => :res_csa_151_car
  port [:res_csa_151, :sum] => :res_csa_151_sum
  port :vdd => [:res_csa_151, :vd]
  port :gnd => [:res_csa_151, :gd]

  instance :res_csa_152, TriCsa32
  port :res_csa_152_a => [:res_csa_152, :a]
  port :res_csa_152_b => [:res_csa_152, :b]
  port :res_csa_152_c => [:res_csa_152, :c]
  port [:res_csa_152, :car] => :res_csa_152_car
  port [:res_csa_152, :sum] => :res_csa_152_sum
  port :vdd => [:res_csa_152, :vd]
  port :gnd => [:res_csa_152, :gd]

  instance :res_csa_153, TriCsa32
  port :res_csa_153_a => [:res_csa_153, :a]
  port :res_csa_153_b => [:res_csa_153, :b]
  port :res_csa_153_c => [:res_csa_153, :c]
  port [:res_csa_153, :car] => :res_csa_153_car
  port [:res_csa_153, :sum] => :res_csa_153_sum
  port :vdd => [:res_csa_153, :vd]
  port :gnd => [:res_csa_153, :gd]

  instance :res_csa_154, TriCsa32
  port :res_csa_154_a => [:res_csa_154, :a]
  port :res_csa_154_b => [:res_csa_154, :b]
  port :res_csa_154_c => [:res_csa_154, :c]
  port [:res_csa_154, :car] => :res_csa_154_car
  port [:res_csa_154, :sum] => :res_csa_154_sum
  port :vdd => [:res_csa_154, :vd]
  port :gnd => [:res_csa_154, :gd]

  instance :res_csa_155, TriCsa32
  port :res_csa_155_a => [:res_csa_155, :a]
  port :res_csa_155_b => [:res_csa_155, :b]
  port :res_csa_155_c => [:res_csa_155, :c]
  port [:res_csa_155, :car] => :res_csa_155_car
  port [:res_csa_155, :sum] => :res_csa_155_sum
  port :vdd => [:res_csa_155, :vd]
  port :gnd => [:res_csa_155, :gd]

  instance :res_csa_156, TriCsa32
  port :res_csa_156_a => [:res_csa_156, :a]
  port :res_csa_156_b => [:res_csa_156, :b]
  port :res_csa_156_c => [:res_csa_156, :c]
  port [:res_csa_156, :car] => :res_csa_156_car
  port [:res_csa_156, :sum] => :res_csa_156_sum
  port :vdd => [:res_csa_156, :vd]
  port :gnd => [:res_csa_156, :gd]

  instance :res_csa_157, TriCsa32
  port :res_csa_157_a => [:res_csa_157, :a]
  port :res_csa_157_b => [:res_csa_157, :b]
  port :res_csa_157_c => [:res_csa_157, :c]
  port [:res_csa_157, :car] => :res_csa_157_car
  port [:res_csa_157, :sum] => :res_csa_157_sum
  port :vdd => [:res_csa_157, :vd]
  port :gnd => [:res_csa_157, :gd]

  instance :res_csa_158, TriCsa32
  port :res_csa_158_a => [:res_csa_158, :a]
  port :res_csa_158_b => [:res_csa_158, :b]
  port :res_csa_158_c => [:res_csa_158, :c]
  port [:res_csa_158, :car] => :res_csa_158_car
  port [:res_csa_158, :sum] => :res_csa_158_sum
  port :vdd => [:res_csa_158, :vd]
  port :gnd => [:res_csa_158, :gd]

  instance :res_csa_159, TriCsa32
  port :res_csa_159_a => [:res_csa_159, :a]
  port :res_csa_159_b => [:res_csa_159, :b]
  port :res_csa_159_c => [:res_csa_159, :c]
  port [:res_csa_159, :car] => :res_csa_159_car
  port [:res_csa_159, :sum] => :res_csa_159_sum
  port :vdd => [:res_csa_159, :vd]
  port :gnd => [:res_csa_159, :gd]

  instance :res_csa_160, TriCsa32
  port :res_csa_160_a => [:res_csa_160, :a]
  port :res_csa_160_b => [:res_csa_160, :b]
  port :res_csa_160_c => [:res_csa_160, :c]
  port [:res_csa_160, :car] => :res_csa_160_car
  port [:res_csa_160, :sum] => :res_csa_160_sum
  port :vdd => [:res_csa_160, :vd]
  port :gnd => [:res_csa_160, :gd]

  instance :res_csa_161, TriCsa32
  port :res_csa_161_a => [:res_csa_161, :a]
  port :res_csa_161_b => [:res_csa_161, :b]
  port :res_csa_161_c => [:res_csa_161, :c]
  port [:res_csa_161, :car] => :res_csa_161_car
  port [:res_csa_161, :sum] => :res_csa_161_sum
  port :vdd => [:res_csa_161, :vd]
  port :gnd => [:res_csa_161, :gd]

  instance :ex4_000_lat, TriInvNlats392
  port :vdd => [:ex4_000_lat, :vd]
  port :gnd => [:ex4_000_lat, :gd]
  port :clk => [:ex4_000_lat, :clk]
  port :rst => [:ex4_000_lat, :rst]
  port :sa3_ex4_d1clk => [:ex4_000_lat, :d1clk]
  port :sa3_ex4_d2clk => [:ex4_000_lat, :d2clk]
  port :ex4_000_si => [:ex4_000_lat, :scanin]
  port [:ex4_000_lat, :scanout] => :ex4_000_so
  port :ex3_alg_b => [:ex4_000_lat, :d]
  port [:ex4_000_lat, :qb] => :ex4_000_lat_qb

  instance :ex4_053_sum_lat, TriInvNlats407
  port :vdd => [:ex4_053_sum_lat, :vd]
  port :gnd => [:ex4_053_sum_lat, :gd]
  port :clk => [:ex4_053_sum_lat, :clk]
  port :rst => [:ex4_053_sum_lat, :rst]
  port :sa3_ex4_d1clk => [:ex4_053_sum_lat, :d1clk]
  port :sa3_ex4_d2clk => [:ex4_053_sum_lat, :d2clk]
  port :ex4_053_sum_si => [:ex4_053_sum_lat, :scanin]
  port [:ex4_053_sum_lat, :scanout] => :ex4_053_sum_so
  port :ex3_sum_b => [:ex4_053_sum_lat, :d]
  port [:ex4_053_sum_lat, :qb] => :ex4_053_sum_lat_qb

  instance :ex4_053_car_lat, TriInvNlats408
  port :vdd => [:ex4_053_car_lat, :vd]
  port :gnd => [:ex4_053_car_lat, :gd]
  port :clk => [:ex4_053_car_lat, :clk]
  port :rst => [:ex4_053_car_lat, :rst]
  port :sa3_ex4_d1clk => [:ex4_053_car_lat, :d1clk]
  port :sa3_ex4_d2clk => [:ex4_053_car_lat, :d2clk]
  port :ex4_053_car_si => [:ex4_053_car_lat, :scanin]
  port [:ex4_053_car_lat, :scanout] => :ex4_053_car_so
  port :ex3_car_b => [:ex4_053_car_lat, :d]
  port [:ex4_053_car_lat, :qb] => :ex4_053_car_lat_qb

  instance :thold_reg_0, TriPlat28
  port :vdd => [:thold_reg_0, :vd]
  port :gnd => [:thold_reg_0, :gd]
  port :clk => [:thold_reg_0, :clk]
  port :rst => [:thold_reg_0, :rst]
  port :flush => [:thold_reg_0, :flush]
  port :thold_1 => [:thold_reg_0, :din]
  port [:thold_reg_0, :q] => :thold_0

  instance :sg_reg_0, TriPlat28
  port :vdd => [:sg_reg_0, :vd]
  port :gnd => [:sg_reg_0, :gd]
  port :clk => [:sg_reg_0, :clk]
  port :rst => [:sg_reg_0, :rst]
  port :flush => [:sg_reg_0, :flush]
  port :sg_1 => [:sg_reg_0, :din]
  port [:sg_reg_0, :q] => :sg_0

  instance :lcbor_0, TriLcbor
  port :clkoff_b => [:lcbor_0, :clkoff_b]
  port :thold_0 => [:lcbor_0, :thold]
  port :sg_0 => [:lcbor_0, :sg]
  port :act_dis => [:lcbor_0, :act_dis]
  port [:lcbor_0, :force_t] => :force_t
  port [:lcbor_0, :thold_b] => :thold_0_b

  instance :act_lat, TriRlmregP285
  port :vdd => [:act_lat, :vd]
  port :gnd => [:act_lat, :gd]
  port :clk => [:act_lat, :clk]
  port :rst => [:act_lat, :rst]
  port :fpu_enable => [:act_lat, :act]
  port :force_t => [:act_lat, :force_t]
  port :thold_0_b => [:act_lat, :thold_b]
  port :act_lat_d_mode => [:act_lat, :d_mode]
  port :sg_0 => [:act_lat, :sg]
  port :act_lat_delay_lclkr => [:act_lat, :delay_lclkr]
  port :act_lat_mpw1_b => [:act_lat, :mpw1_b]
  port :mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_so
  port [:act_lat, :dout] => :act_lat_dout

  instance :sa3_ex4_lcb, TriLcbnd
  port :vdd => [:sa3_ex4_lcb, :vd]
  port :gnd => [:sa3_ex4_lcb, :gd]
  port :ex3_act => [:sa3_ex4_lcb, :act]
  port :sa3_ex4_lcb_delay_lclkr => [:sa3_ex4_lcb, :delay_lclkr]
  port :sa3_ex4_lcb_mpw1_b => [:sa3_ex4_lcb, :mpw1_b]
  port :mpw2_b => [:sa3_ex4_lcb, :mpw2_b]
  port :clk => [:sa3_ex4_lcb, :clk]
  port :rst => [:sa3_ex4_lcb, :rst]
  port :force_t => [:sa3_ex4_lcb, :force_t]
  port :sg_0 => [:sa3_ex4_lcb, :sg]
  port :thold_0_b => [:sa3_ex4_lcb, :thold_b]
  port [:sa3_ex4_lcb, :d1clk] => :sa3_ex4_d1clk
  port [:sa3_ex4_lcb, :d2clk] => :sa3_ex4_d2clk
  port [:sa3_ex4_lcb, :lclk] => :sa3_ex4_lclk

  behavior do
    ex3_alg_b <= (~f_alg_ex3_res[162..110])
    f_alg_ex3_res_b <= (~f_alg_ex3_res[107..1])
    f_mul_ex3_sum_b <= (~f_mul_ex3_sum[106..0])
    f_mul_ex3_car_b <= (~f_mul_ex3_car[106..0])
    ex4_sum_lza_b <= (~ex4_sum)
    ex4_car_lza_b <= (~ex4_car)
    ex4_sum_add_b <= (~ex4_sum)
    ex4_car_add_b <= (~ex4_car)
    f_sa3_ex4_s_lza <= (~ex4_sum_lza_b)
    f_sa3_ex4_c_lza <= (~ex4_car_lza_b)
    f_sa3_ex4_s_add <= (~ex4_sum_add_b)
    f_sa3_ex4_c_add <= (~ex4_car_add_b)
    ex2_act <= (~ex2_act_b)
    ex4_053_car_si <= cat(ex4_053_car_so[107..0], f_sa3_si)
    ex4_053_sum_si <= cat(ex4_053_sum_so[108..0], ex4_053_car_so[108])
    ex4_000_si <= cat(ex4_000_so[51..0], ex4_053_sum_so[109])
    act_si <= cat(act_so[3..0], ex4_000_so[52])
    f_sa3_so <= act_so[4]
    res_csa_55_a <= f_alg_ex3_res_b[106]
    res_csa_55_b <= f_mul_ex3_sum_b[106]
    res_csa_55_c <= f_mul_ex3_car_b[106]
    res_csa_56_a <= f_alg_ex3_res_b[105]
    res_csa_56_b <= f_mul_ex3_sum_b[105]
    res_csa_56_c <= f_mul_ex3_car_b[105]
    res_csa_57_a <= f_alg_ex3_res_b[104]
    res_csa_57_b <= f_mul_ex3_sum_b[104]
    res_csa_57_c <= f_mul_ex3_car_b[104]
    res_csa_58_a <= f_alg_ex3_res_b[103]
    res_csa_58_b <= f_mul_ex3_sum_b[103]
    res_csa_58_c <= f_mul_ex3_car_b[103]
    res_csa_59_a <= f_alg_ex3_res_b[102]
    res_csa_59_b <= f_mul_ex3_sum_b[102]
    res_csa_59_c <= f_mul_ex3_car_b[102]
    res_csa_60_a <= f_alg_ex3_res_b[101]
    res_csa_60_b <= f_mul_ex3_sum_b[101]
    res_csa_60_c <= f_mul_ex3_car_b[101]
    res_csa_61_a <= f_alg_ex3_res_b[100]
    res_csa_61_b <= f_mul_ex3_sum_b[100]
    res_csa_61_c <= f_mul_ex3_car_b[100]
    res_csa_62_a <= f_alg_ex3_res_b[99]
    res_csa_62_b <= f_mul_ex3_sum_b[99]
    res_csa_62_c <= f_mul_ex3_car_b[99]
    res_csa_63_a <= f_alg_ex3_res_b[98]
    res_csa_63_b <= f_mul_ex3_sum_b[98]
    res_csa_63_c <= f_mul_ex3_car_b[98]
    res_csa_64_a <= f_alg_ex3_res_b[97]
    res_csa_64_b <= f_mul_ex3_sum_b[97]
    res_csa_64_c <= f_mul_ex3_car_b[97]
    res_csa_65_a <= f_alg_ex3_res_b[96]
    res_csa_65_b <= f_mul_ex3_sum_b[96]
    res_csa_65_c <= f_mul_ex3_car_b[96]
    res_csa_66_a <= f_alg_ex3_res_b[95]
    res_csa_66_b <= f_mul_ex3_sum_b[95]
    res_csa_66_c <= f_mul_ex3_car_b[95]
    res_csa_67_a <= f_alg_ex3_res_b[94]
    res_csa_67_b <= f_mul_ex3_sum_b[94]
    res_csa_67_c <= f_mul_ex3_car_b[94]
    res_csa_68_a <= f_alg_ex3_res_b[93]
    res_csa_68_b <= f_mul_ex3_sum_b[93]
    res_csa_68_c <= f_mul_ex3_car_b[93]
    res_csa_69_a <= f_alg_ex3_res_b[92]
    res_csa_69_b <= f_mul_ex3_sum_b[92]
    res_csa_69_c <= f_mul_ex3_car_b[92]
    res_csa_70_a <= f_alg_ex3_res_b[91]
    res_csa_70_b <= f_mul_ex3_sum_b[91]
    res_csa_70_c <= f_mul_ex3_car_b[91]
    res_csa_71_a <= f_alg_ex3_res_b[90]
    res_csa_71_b <= f_mul_ex3_sum_b[90]
    res_csa_71_c <= f_mul_ex3_car_b[90]
    res_csa_72_a <= f_alg_ex3_res_b[89]
    res_csa_72_b <= f_mul_ex3_sum_b[89]
    res_csa_72_c <= f_mul_ex3_car_b[89]
    res_csa_73_a <= f_alg_ex3_res_b[88]
    res_csa_73_b <= f_mul_ex3_sum_b[88]
    res_csa_73_c <= f_mul_ex3_car_b[88]
    res_csa_74_a <= f_alg_ex3_res_b[87]
    res_csa_74_b <= f_mul_ex3_sum_b[87]
    res_csa_74_c <= f_mul_ex3_car_b[87]
    res_csa_75_a <= f_alg_ex3_res_b[86]
    res_csa_75_b <= f_mul_ex3_sum_b[86]
    res_csa_75_c <= f_mul_ex3_car_b[86]
    res_csa_76_a <= f_alg_ex3_res_b[85]
    res_csa_76_b <= f_mul_ex3_sum_b[85]
    res_csa_76_c <= f_mul_ex3_car_b[85]
    res_csa_77_a <= f_alg_ex3_res_b[84]
    res_csa_77_b <= f_mul_ex3_sum_b[84]
    res_csa_77_c <= f_mul_ex3_car_b[84]
    res_csa_78_a <= f_alg_ex3_res_b[83]
    res_csa_78_b <= f_mul_ex3_sum_b[83]
    res_csa_78_c <= f_mul_ex3_car_b[83]
    res_csa_79_a <= f_alg_ex3_res_b[82]
    res_csa_79_b <= f_mul_ex3_sum_b[82]
    res_csa_79_c <= f_mul_ex3_car_b[82]
    res_csa_80_a <= f_alg_ex3_res_b[81]
    res_csa_80_b <= f_mul_ex3_sum_b[81]
    res_csa_80_c <= f_mul_ex3_car_b[81]
    res_csa_81_a <= f_alg_ex3_res_b[80]
    res_csa_81_b <= f_mul_ex3_sum_b[80]
    res_csa_81_c <= f_mul_ex3_car_b[80]
    res_csa_82_a <= f_alg_ex3_res_b[79]
    res_csa_82_b <= f_mul_ex3_sum_b[79]
    res_csa_82_c <= f_mul_ex3_car_b[79]
    res_csa_83_a <= f_alg_ex3_res_b[78]
    res_csa_83_b <= f_mul_ex3_sum_b[78]
    res_csa_83_c <= f_mul_ex3_car_b[78]
    res_csa_84_a <= f_alg_ex3_res_b[77]
    res_csa_84_b <= f_mul_ex3_sum_b[77]
    res_csa_84_c <= f_mul_ex3_car_b[77]
    res_csa_85_a <= f_alg_ex3_res_b[76]
    res_csa_85_b <= f_mul_ex3_sum_b[76]
    res_csa_85_c <= f_mul_ex3_car_b[76]
    res_csa_86_a <= f_alg_ex3_res_b[75]
    res_csa_86_b <= f_mul_ex3_sum_b[75]
    res_csa_86_c <= f_mul_ex3_car_b[75]
    res_csa_87_a <= f_alg_ex3_res_b[74]
    res_csa_87_b <= f_mul_ex3_sum_b[74]
    res_csa_87_c <= f_mul_ex3_car_b[74]
    res_csa_88_a <= f_alg_ex3_res_b[73]
    res_csa_88_b <= f_mul_ex3_sum_b[73]
    res_csa_88_c <= f_mul_ex3_car_b[73]
    res_csa_89_a <= f_alg_ex3_res_b[72]
    res_csa_89_b <= f_mul_ex3_sum_b[72]
    res_csa_89_c <= f_mul_ex3_car_b[72]
    res_csa_90_a <= f_alg_ex3_res_b[71]
    res_csa_90_b <= f_mul_ex3_sum_b[71]
    res_csa_90_c <= f_mul_ex3_car_b[71]
    res_csa_91_a <= f_alg_ex3_res_b[70]
    res_csa_91_b <= f_mul_ex3_sum_b[70]
    res_csa_91_c <= f_mul_ex3_car_b[70]
    res_csa_92_a <= f_alg_ex3_res_b[69]
    res_csa_92_b <= f_mul_ex3_sum_b[69]
    res_csa_92_c <= f_mul_ex3_car_b[69]
    res_csa_93_a <= f_alg_ex3_res_b[68]
    res_csa_93_b <= f_mul_ex3_sum_b[68]
    res_csa_93_c <= f_mul_ex3_car_b[68]
    res_csa_94_a <= f_alg_ex3_res_b[67]
    res_csa_94_b <= f_mul_ex3_sum_b[67]
    res_csa_94_c <= f_mul_ex3_car_b[67]
    res_csa_95_a <= f_alg_ex3_res_b[66]
    res_csa_95_b <= f_mul_ex3_sum_b[66]
    res_csa_95_c <= f_mul_ex3_car_b[66]
    res_csa_96_a <= f_alg_ex3_res_b[65]
    res_csa_96_b <= f_mul_ex3_sum_b[65]
    res_csa_96_c <= f_mul_ex3_car_b[65]
    res_csa_97_a <= f_alg_ex3_res_b[64]
    res_csa_97_b <= f_mul_ex3_sum_b[64]
    res_csa_97_c <= f_mul_ex3_car_b[64]
    res_csa_98_a <= f_alg_ex3_res_b[63]
    res_csa_98_b <= f_mul_ex3_sum_b[63]
    res_csa_98_c <= f_mul_ex3_car_b[63]
    res_csa_99_a <= f_alg_ex3_res_b[62]
    res_csa_99_b <= f_mul_ex3_sum_b[62]
    res_csa_99_c <= f_mul_ex3_car_b[62]
    res_csa_100_a <= f_alg_ex3_res_b[61]
    res_csa_100_b <= f_mul_ex3_sum_b[61]
    res_csa_100_c <= f_mul_ex3_car_b[61]
    res_csa_101_a <= f_alg_ex3_res_b[60]
    res_csa_101_b <= f_mul_ex3_sum_b[60]
    res_csa_101_c <= f_mul_ex3_car_b[60]
    res_csa_102_a <= f_alg_ex3_res_b[59]
    res_csa_102_b <= f_mul_ex3_sum_b[59]
    res_csa_102_c <= f_mul_ex3_car_b[59]
    res_csa_103_a <= f_alg_ex3_res_b[58]
    res_csa_103_b <= f_mul_ex3_sum_b[58]
    res_csa_103_c <= f_mul_ex3_car_b[58]
    res_csa_104_a <= f_alg_ex3_res_b[57]
    res_csa_104_b <= f_mul_ex3_sum_b[57]
    res_csa_104_c <= f_mul_ex3_car_b[57]
    res_csa_105_a <= f_alg_ex3_res_b[56]
    res_csa_105_b <= f_mul_ex3_sum_b[56]
    res_csa_105_c <= f_mul_ex3_car_b[56]
    res_csa_106_a <= f_alg_ex3_res_b[55]
    res_csa_106_b <= f_mul_ex3_sum_b[55]
    res_csa_106_c <= f_mul_ex3_car_b[55]
    res_csa_107_a <= f_alg_ex3_res_b[54]
    res_csa_107_b <= f_mul_ex3_sum_b[54]
    res_csa_107_c <= f_mul_ex3_car_b[54]
    res_csa_108_a <= f_alg_ex3_res_b[53]
    res_csa_108_b <= f_mul_ex3_sum_b[53]
    res_csa_108_c <= f_mul_ex3_car_b[53]
    res_csa_109_a <= f_alg_ex3_res_b[52]
    res_csa_109_b <= f_mul_ex3_sum_b[52]
    res_csa_109_c <= f_mul_ex3_car_b[52]
    res_csa_110_a <= f_alg_ex3_res_b[51]
    res_csa_110_b <= f_mul_ex3_sum_b[51]
    res_csa_110_c <= f_mul_ex3_car_b[51]
    res_csa_111_a <= f_alg_ex3_res_b[50]
    res_csa_111_b <= f_mul_ex3_sum_b[50]
    res_csa_111_c <= f_mul_ex3_car_b[50]
    res_csa_112_a <= f_alg_ex3_res_b[49]
    res_csa_112_b <= f_mul_ex3_sum_b[49]
    res_csa_112_c <= f_mul_ex3_car_b[49]
    res_csa_113_a <= f_alg_ex3_res_b[48]
    res_csa_113_b <= f_mul_ex3_sum_b[48]
    res_csa_113_c <= f_mul_ex3_car_b[48]
    res_csa_114_a <= f_alg_ex3_res_b[47]
    res_csa_114_b <= f_mul_ex3_sum_b[47]
    res_csa_114_c <= f_mul_ex3_car_b[47]
    res_csa_115_a <= f_alg_ex3_res_b[46]
    res_csa_115_b <= f_mul_ex3_sum_b[46]
    res_csa_115_c <= f_mul_ex3_car_b[46]
    res_csa_116_a <= f_alg_ex3_res_b[45]
    res_csa_116_b <= f_mul_ex3_sum_b[45]
    res_csa_116_c <= f_mul_ex3_car_b[45]
    res_csa_117_a <= f_alg_ex3_res_b[44]
    res_csa_117_b <= f_mul_ex3_sum_b[44]
    res_csa_117_c <= f_mul_ex3_car_b[44]
    res_csa_118_a <= f_alg_ex3_res_b[43]
    res_csa_118_b <= f_mul_ex3_sum_b[43]
    res_csa_118_c <= f_mul_ex3_car_b[43]
    res_csa_119_a <= f_alg_ex3_res_b[42]
    res_csa_119_b <= f_mul_ex3_sum_b[42]
    res_csa_119_c <= f_mul_ex3_car_b[42]
    res_csa_120_a <= f_alg_ex3_res_b[41]
    res_csa_120_b <= f_mul_ex3_sum_b[41]
    res_csa_120_c <= f_mul_ex3_car_b[41]
    res_csa_121_a <= f_alg_ex3_res_b[40]
    res_csa_121_b <= f_mul_ex3_sum_b[40]
    res_csa_121_c <= f_mul_ex3_car_b[40]
    res_csa_122_a <= f_alg_ex3_res_b[39]
    res_csa_122_b <= f_mul_ex3_sum_b[39]
    res_csa_122_c <= f_mul_ex3_car_b[39]
    res_csa_123_a <= f_alg_ex3_res_b[38]
    res_csa_123_b <= f_mul_ex3_sum_b[38]
    res_csa_123_c <= f_mul_ex3_car_b[38]
    res_csa_124_a <= f_alg_ex3_res_b[37]
    res_csa_124_b <= f_mul_ex3_sum_b[37]
    res_csa_124_c <= f_mul_ex3_car_b[37]
    res_csa_125_a <= f_alg_ex3_res_b[36]
    res_csa_125_b <= f_mul_ex3_sum_b[36]
    res_csa_125_c <= f_mul_ex3_car_b[36]
    res_csa_126_a <= f_alg_ex3_res_b[35]
    res_csa_126_b <= f_mul_ex3_sum_b[35]
    res_csa_126_c <= f_mul_ex3_car_b[35]
    res_csa_127_a <= f_alg_ex3_res_b[34]
    res_csa_127_b <= f_mul_ex3_sum_b[34]
    res_csa_127_c <= f_mul_ex3_car_b[34]
    res_csa_128_a <= f_alg_ex3_res_b[33]
    res_csa_128_b <= f_mul_ex3_sum_b[33]
    res_csa_128_c <= f_mul_ex3_car_b[33]
    res_csa_129_a <= f_alg_ex3_res_b[32]
    res_csa_129_b <= f_mul_ex3_sum_b[32]
    res_csa_129_c <= f_mul_ex3_car_b[32]
    res_csa_130_a <= f_alg_ex3_res_b[31]
    res_csa_130_b <= f_mul_ex3_sum_b[31]
    res_csa_130_c <= f_mul_ex3_car_b[31]
    res_csa_131_a <= f_alg_ex3_res_b[30]
    res_csa_131_b <= f_mul_ex3_sum_b[30]
    res_csa_131_c <= f_mul_ex3_car_b[30]
    res_csa_132_a <= f_alg_ex3_res_b[29]
    res_csa_132_b <= f_mul_ex3_sum_b[29]
    res_csa_132_c <= f_mul_ex3_car_b[29]
    res_csa_133_a <= f_alg_ex3_res_b[28]
    res_csa_133_b <= f_mul_ex3_sum_b[28]
    res_csa_133_c <= f_mul_ex3_car_b[28]
    res_csa_134_a <= f_alg_ex3_res_b[27]
    res_csa_134_b <= f_mul_ex3_sum_b[27]
    res_csa_134_c <= f_mul_ex3_car_b[27]
    res_csa_135_a <= f_alg_ex3_res_b[26]
    res_csa_135_b <= f_mul_ex3_sum_b[26]
    res_csa_135_c <= f_mul_ex3_car_b[26]
    res_csa_136_a <= f_alg_ex3_res_b[25]
    res_csa_136_b <= f_mul_ex3_sum_b[25]
    res_csa_136_c <= f_mul_ex3_car_b[25]
    res_csa_137_a <= f_alg_ex3_res_b[24]
    res_csa_137_b <= f_mul_ex3_sum_b[24]
    res_csa_137_c <= f_mul_ex3_car_b[24]
    res_csa_138_a <= f_alg_ex3_res_b[23]
    res_csa_138_b <= f_mul_ex3_sum_b[23]
    res_csa_138_c <= f_mul_ex3_car_b[23]
    res_csa_139_a <= f_alg_ex3_res_b[22]
    res_csa_139_b <= f_mul_ex3_sum_b[22]
    res_csa_139_c <= f_mul_ex3_car_b[22]
    res_csa_140_a <= f_alg_ex3_res_b[21]
    res_csa_140_b <= f_mul_ex3_sum_b[21]
    res_csa_140_c <= f_mul_ex3_car_b[21]
    res_csa_141_a <= f_alg_ex3_res_b[20]
    res_csa_141_b <= f_mul_ex3_sum_b[20]
    res_csa_141_c <= f_mul_ex3_car_b[20]
    res_csa_142_a <= f_alg_ex3_res_b[19]
    res_csa_142_b <= f_mul_ex3_sum_b[19]
    res_csa_142_c <= f_mul_ex3_car_b[19]
    res_csa_143_a <= f_alg_ex3_res_b[18]
    res_csa_143_b <= f_mul_ex3_sum_b[18]
    res_csa_143_c <= f_mul_ex3_car_b[18]
    res_csa_144_a <= f_alg_ex3_res_b[17]
    res_csa_144_b <= f_mul_ex3_sum_b[17]
    res_csa_144_c <= f_mul_ex3_car_b[17]
    res_csa_145_a <= f_alg_ex3_res_b[16]
    res_csa_145_b <= f_mul_ex3_sum_b[16]
    res_csa_145_c <= f_mul_ex3_car_b[16]
    res_csa_146_a <= f_alg_ex3_res_b[15]
    res_csa_146_b <= f_mul_ex3_sum_b[15]
    res_csa_146_c <= f_mul_ex3_car_b[15]
    res_csa_147_a <= f_alg_ex3_res_b[14]
    res_csa_147_b <= f_mul_ex3_sum_b[14]
    res_csa_147_c <= f_mul_ex3_car_b[14]
    res_csa_148_a <= f_alg_ex3_res_b[13]
    res_csa_148_b <= f_mul_ex3_sum_b[13]
    res_csa_148_c <= f_mul_ex3_car_b[13]
    res_csa_149_a <= f_alg_ex3_res_b[12]
    res_csa_149_b <= f_mul_ex3_sum_b[12]
    res_csa_149_c <= f_mul_ex3_car_b[12]
    res_csa_150_a <= f_alg_ex3_res_b[11]
    res_csa_150_b <= f_mul_ex3_sum_b[11]
    res_csa_150_c <= f_mul_ex3_car_b[11]
    res_csa_151_a <= f_alg_ex3_res_b[10]
    res_csa_151_b <= f_mul_ex3_sum_b[10]
    res_csa_151_c <= f_mul_ex3_car_b[10]
    res_csa_152_a <= f_alg_ex3_res_b[9]
    res_csa_152_b <= f_mul_ex3_sum_b[9]
    res_csa_152_c <= f_mul_ex3_car_b[9]
    res_csa_153_a <= f_alg_ex3_res_b[8]
    res_csa_153_b <= f_mul_ex3_sum_b[8]
    res_csa_153_c <= f_mul_ex3_car_b[8]
    res_csa_154_a <= f_alg_ex3_res_b[7]
    res_csa_154_b <= f_mul_ex3_sum_b[7]
    res_csa_154_c <= f_mul_ex3_car_b[7]
    res_csa_155_a <= f_alg_ex3_res_b[6]
    res_csa_155_b <= f_mul_ex3_sum_b[6]
    res_csa_155_c <= f_mul_ex3_car_b[6]
    res_csa_156_a <= f_alg_ex3_res_b[5]
    res_csa_156_b <= f_mul_ex3_sum_b[5]
    res_csa_156_c <= f_mul_ex3_car_b[5]
    res_csa_157_a <= f_alg_ex3_res_b[4]
    res_csa_157_b <= f_mul_ex3_sum_b[4]
    res_csa_157_c <= f_mul_ex3_car_b[4]
    res_csa_158_a <= f_alg_ex3_res_b[3]
    res_csa_158_b <= f_mul_ex3_sum_b[3]
    res_csa_158_c <= f_mul_ex3_car_b[3]
    res_csa_159_a <= f_alg_ex3_res_b[2]
    res_csa_159_b <= f_mul_ex3_sum_b[2]
    res_csa_159_c <= f_mul_ex3_car_b[2]
    res_csa_160_a <= f_alg_ex3_res_b[1]
    res_csa_160_b <= f_mul_ex3_sum_b[1]
    res_csa_160_c <= f_mul_ex3_car_b[1]
    res_csa_161_a <= f_alg_ex3_res_b[0]
    res_csa_161_b <= f_mul_ex3_sum_b[0]
    res_csa_161_c <= f_mul_ex3_car_b[0]
    ex4_car <= ex4_053_car_lat_qb
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_din <= cat(
      act_spare_unused_3_3, act_spare_unused_2_2, ex2_act, act_spare_unused_1_1, act_spare_unused_0_0
    )
    ex3_act <= act_lat_dout[2]
    sa3_ex4_lcb_delay_lclkr <= delay_lclkr[0]
    sa3_ex4_lcb_mpw1_b <= mpw1_b[0]
    ex3_sum_b_0_0 <= (~f_alg_ex3_res[0])
    ex3_sum_b_108_108 <= (~((~(f_mul_ex3_sum[107] | f_mul_ex3_car[107])) ^ f_alg_ex3_res[108]))
    ex3_sum_b_109_109 <= (~f_alg_ex3_res[109])
    ex3_sum_b <= cat(
      ex3_sum_b_109_109, ex3_sum_b_108_108, res_csa_55_sum, res_csa_56_sum, res_csa_57_sum,
      res_csa_58_sum, res_csa_59_sum, res_csa_60_sum, res_csa_61_sum, res_csa_62_sum, res_csa_63_sum,
      res_csa_64_sum, res_csa_65_sum, res_csa_66_sum, res_csa_67_sum, res_csa_68_sum, res_csa_69_sum,
      res_csa_70_sum, res_csa_71_sum, res_csa_72_sum, res_csa_73_sum, res_csa_74_sum, res_csa_75_sum,
      res_csa_76_sum, res_csa_77_sum, res_csa_78_sum, res_csa_79_sum, res_csa_80_sum, res_csa_81_sum,
      res_csa_82_sum, res_csa_83_sum, res_csa_84_sum, res_csa_85_sum, res_csa_86_sum, res_csa_87_sum,
      res_csa_88_sum, res_csa_89_sum, res_csa_90_sum, res_csa_91_sum, res_csa_92_sum, res_csa_93_sum,
      res_csa_94_sum, res_csa_95_sum, res_csa_96_sum, res_csa_97_sum, res_csa_98_sum, res_csa_99_sum,
      res_csa_100_sum, res_csa_101_sum, res_csa_102_sum, res_csa_103_sum, res_csa_104_sum,
      res_csa_105_sum, res_csa_106_sum, res_csa_107_sum, res_csa_108_sum, res_csa_109_sum,
      res_csa_110_sum, res_csa_111_sum, res_csa_112_sum, res_csa_113_sum, res_csa_114_sum,
      res_csa_115_sum, res_csa_116_sum, res_csa_117_sum, res_csa_118_sum, res_csa_119_sum,
      res_csa_120_sum, res_csa_121_sum, res_csa_122_sum, res_csa_123_sum, res_csa_124_sum,
      res_csa_125_sum, res_csa_126_sum, res_csa_127_sum, res_csa_128_sum, res_csa_129_sum,
      res_csa_130_sum, res_csa_131_sum, res_csa_132_sum, res_csa_133_sum, res_csa_134_sum,
      res_csa_135_sum, res_csa_136_sum, res_csa_137_sum, res_csa_138_sum, res_csa_139_sum,
      res_csa_140_sum, res_csa_141_sum, res_csa_142_sum, res_csa_143_sum, res_csa_144_sum,
      res_csa_145_sum, res_csa_146_sum, res_csa_147_sum, res_csa_148_sum, res_csa_149_sum,
      res_csa_150_sum, res_csa_151_sum, res_csa_152_sum, res_csa_153_sum, res_csa_154_sum,
      res_csa_155_sum, res_csa_156_sum, res_csa_157_sum, res_csa_158_sum, res_csa_159_sum,
      res_csa_160_sum, res_csa_161_sum, ex3_sum_b_0_0
    )
    ex3_car_b_108_108 <= (~((f_mul_ex3_sum[107] | f_mul_ex3_car[107]) | f_alg_ex3_res[108]))
    ex3_car_b <= cat(
      ex3_car_b_108_108, res_csa_55_car, res_csa_56_car, res_csa_57_car, res_csa_58_car,
      res_csa_59_car, res_csa_60_car, res_csa_61_car, res_csa_62_car, res_csa_63_car, res_csa_64_car,
      res_csa_65_car, res_csa_66_car, res_csa_67_car, res_csa_68_car, res_csa_69_car, res_csa_70_car,
      res_csa_71_car, res_csa_72_car, res_csa_73_car, res_csa_74_car, res_csa_75_car, res_csa_76_car,
      res_csa_77_car, res_csa_78_car, res_csa_79_car, res_csa_80_car, res_csa_81_car, res_csa_82_car,
      res_csa_83_car, res_csa_84_car, res_csa_85_car, res_csa_86_car, res_csa_87_car, res_csa_88_car,
      res_csa_89_car, res_csa_90_car, res_csa_91_car, res_csa_92_car, res_csa_93_car, res_csa_94_car,
      res_csa_95_car, res_csa_96_car, res_csa_97_car, res_csa_98_car, res_csa_99_car, res_csa_100_car,
      res_csa_101_car, res_csa_102_car, res_csa_103_car, res_csa_104_car, res_csa_105_car,
      res_csa_106_car, res_csa_107_car, res_csa_108_car, res_csa_109_car, res_csa_110_car,
      res_csa_111_car, res_csa_112_car, res_csa_113_car, res_csa_114_car, res_csa_115_car,
      res_csa_116_car, res_csa_117_car, res_csa_118_car, res_csa_119_car, res_csa_120_car,
      res_csa_121_car, res_csa_122_car, res_csa_123_car, res_csa_124_car, res_csa_125_car,
      res_csa_126_car, res_csa_127_car, res_csa_128_car, res_csa_129_car, res_csa_130_car,
      res_csa_131_car, res_csa_132_car, res_csa_133_car, res_csa_134_car, res_csa_135_car,
      res_csa_136_car, res_csa_137_car, res_csa_138_car, res_csa_139_car, res_csa_140_car,
      res_csa_141_car, res_csa_142_car, res_csa_143_car, res_csa_144_car, res_csa_145_car,
      res_csa_146_car, res_csa_147_car, res_csa_148_car, res_csa_149_car, res_csa_150_car,
      res_csa_151_car, res_csa_152_car, res_csa_153_car, res_csa_154_car, res_csa_155_car,
      res_csa_156_car, res_csa_157_car, res_csa_158_car, res_csa_159_car, res_csa_160_car,
      res_csa_161_car, lit(1, width: 1)
    )
    ex4_sum <= cat(ex4_000_lat_qb, ex4_053_sum_lat_qb)
    act_spare_unused_0_0 <= act_lat_dout[0]
    act_spare_unused_1_1 <= act_lat_dout[1]
    act_spare_unused_2_2 <= act_lat_dout[3]
    act_spare_unused_3_3 <= act_lat_dout[4]
    act_spare_unused <= cat(act_spare_unused_3_3, act_spare_unused_2_2, act_spare_unused_1_1, act_spare_unused_0_0)
  end
end
