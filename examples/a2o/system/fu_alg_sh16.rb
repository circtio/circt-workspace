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

# dev/verilog/work/fu_alg_sh16.v:33 (fixed configuration)
class FuAlgSh16 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_alg_sh16"
  end

  input :ex3_lvl3_shdcd000
  input :ex3_lvl3_shdcd016
  input :ex3_lvl3_shdcd032
  input :ex3_lvl3_shdcd048
  input :ex3_lvl3_shdcd064
  input :ex3_lvl3_shdcd080
  input :ex3_lvl3_shdcd096
  input :ex3_lvl3_shdcd112
  input :ex3_lvl3_shdcd128
  input :ex3_lvl3_shdcd144
  input :ex3_lvl3_shdcd160
  input :ex3_lvl3_shdcd192
  input :ex3_lvl3_shdcd208
  input :ex3_lvl3_shdcd224
  input :ex3_lvl3_shdcd240
  input :ex3_sel_special
  input :ex3_sh_lvl2, width: 68
  output :ex3_sh16_162
  output :ex3_sh16_163
  output :ex3_sh_lvl3, width: 163

  wire :ex3_sh16_r1_b, width: 163
  wire :ex3_sh16_r2_b, width: 163
  wire :ex3_sh16_r3_b, width: 163
  wire :ex3_special, width: 64
  wire :cpx_spc_b
  wire :cpx_000_b
  wire :cpx_016_b
  wire :cpx_032_b
  wire :cpx_048_b
  wire :cpx_064_b
  wire :cpx_080_b
  wire :cpx_096_b
  wire :cpx_112_b
  wire :cpx_128_b
  wire :cpx_144_b
  wire :cpx_160_b
  wire :cpx_192_b
  wire :cpx_208_b
  wire :cpx_224_b
  wire :cpx_240_b
  wire :cp1_spc
  wire :cp1_000
  wire :cp1_016
  wire :cp1_032
  wire :cp1_048
  wire :cp1_064
  wire :cp1_080
  wire :cp1_096
  wire :cp1_112
  wire :cp1_128
  wire :cp1_144
  wire :cp1_160
  wire :cp1_192
  wire :cp1_208
  wire :cp1_224
  wire :cp1_240
  wire :cp2_spc
  wire :cp2_000
  wire :cp2_016
  wire :cp2_032
  wire :cp2_048
  wire :cp2_064
  wire :cp2_080
  wire :cp2_096
  wire :cp2_112
  wire :cp2_128
  wire :cp2_144
  wire :cp2_208
  wire :cp2_224
  wire :cp2_240
  wire :cp3_spc
  wire :cp3_000
  wire :cp3_016
  wire :cp3_032
  wire :cp3_048
  wire :cp3_064
  wire :cp3_080
  wire :cp3_096
  wire :cp3_112
  wire :cp3_128
  wire :cp3_224
  wire :cp3_240
  wire :cp4_spc
  wire :cp4_000
  wire :cp4_016
  wire :cp4_032
  wire :cp4_048
  wire :cp4_064
  wire :cp4_080
  wire :cp4_096
  wire :cp4_112
  wire :cp4_240
  wire :cp5_spc
  wire :cp5_000
  wire :cp5_016
  wire :cp5_032
  wire :cp5_048
  wire :cp5_064
  wire :cp5_080
  wire :cp5_096
  wire :ex3_sh16_r1_162_b
  wire :ex3_sh16_r2_162_b
  wire :ex3_sh16_r3_162_b
  wire :ex3_sh16_r1_163_b
  wire :ex3_sh16_r2_163_b
  wire :ex3_sh16_r3_163_b
  wire :ex3_sh16_r1_b_0_0
  wire :ex3_sh16_r1_b_1_1
  wire :ex3_sh16_r1_b_2_2
  wire :ex3_sh16_r1_b_3_3
  wire :ex3_sh16_r1_b_4_4
  wire :ex3_sh16_r1_b_5_5
  wire :ex3_sh16_r1_b_6_6
  wire :ex3_sh16_r1_b_7_7
  wire :ex3_sh16_r1_b_8_8
  wire :ex3_sh16_r1_b_9_9
  wire :ex3_sh16_r1_b_10_10
  wire :ex3_sh16_r1_b_11_11
  wire :ex3_sh16_r1_b_12_12
  wire :ex3_sh16_r1_b_13_13
  wire :ex3_sh16_r1_b_14_14
  wire :ex3_sh16_r1_b_15_15
  wire :ex3_sh16_r1_b_16_16
  wire :ex3_sh16_r1_b_17_17
  wire :ex3_sh16_r1_b_18_18
  wire :ex3_sh16_r1_b_19_19
  wire :ex3_sh16_r1_b_20_20
  wire :ex3_sh16_r1_b_21_21
  wire :ex3_sh16_r1_b_22_22
  wire :ex3_sh16_r1_b_23_23
  wire :ex3_sh16_r1_b_24_24
  wire :ex3_sh16_r1_b_25_25
  wire :ex3_sh16_r1_b_26_26
  wire :ex3_sh16_r1_b_27_27
  wire :ex3_sh16_r1_b_28_28
  wire :ex3_sh16_r1_b_29_29
  wire :ex3_sh16_r1_b_30_30
  wire :ex3_sh16_r1_b_31_31
  wire :ex3_sh16_r1_b_32_32
  wire :ex3_sh16_r1_b_33_33
  wire :ex3_sh16_r1_b_34_34
  wire :ex3_sh16_r1_b_35_35
  wire :ex3_sh16_r1_b_36_36
  wire :ex3_sh16_r1_b_37_37
  wire :ex3_sh16_r1_b_38_38
  wire :ex3_sh16_r1_b_39_39
  wire :ex3_sh16_r1_b_40_40
  wire :ex3_sh16_r1_b_41_41
  wire :ex3_sh16_r1_b_42_42
  wire :ex3_sh16_r1_b_43_43
  wire :ex3_sh16_r1_b_44_44
  wire :ex3_sh16_r1_b_45_45
  wire :ex3_sh16_r1_b_46_46
  wire :ex3_sh16_r1_b_47_47
  wire :ex3_sh16_r1_b_48_48
  wire :ex3_sh16_r1_b_49_49
  wire :ex3_sh16_r1_b_50_50
  wire :ex3_sh16_r1_b_51_51
  wire :ex3_sh16_r1_b_52_52
  wire :ex3_sh16_r1_b_53_53
  wire :ex3_sh16_r1_b_54_54
  wire :ex3_sh16_r1_b_55_55
  wire :ex3_sh16_r1_b_56_56
  wire :ex3_sh16_r1_b_57_57
  wire :ex3_sh16_r1_b_58_58
  wire :ex3_sh16_r1_b_59_59
  wire :ex3_sh16_r1_b_60_60
  wire :ex3_sh16_r1_b_61_61
  wire :ex3_sh16_r1_b_62_62
  wire :ex3_sh16_r1_b_63_63
  wire :ex3_sh16_r1_b_64_64
  wire :ex3_sh16_r1_b_65_65
  wire :ex3_sh16_r1_b_66_66
  wire :ex3_sh16_r1_b_67_67
  wire :ex3_sh16_r1_b_68_68
  wire :ex3_sh16_r1_b_69_69
  wire :ex3_sh16_r1_b_70_70
  wire :ex3_sh16_r1_b_71_71
  wire :ex3_sh16_r1_b_72_72
  wire :ex3_sh16_r1_b_73_73
  wire :ex3_sh16_r1_b_74_74
  wire :ex3_sh16_r1_b_75_75
  wire :ex3_sh16_r1_b_76_76
  wire :ex3_sh16_r1_b_77_77
  wire :ex3_sh16_r1_b_78_78
  wire :ex3_sh16_r1_b_79_79
  wire :ex3_sh16_r1_b_80_80
  wire :ex3_sh16_r1_b_81_81
  wire :ex3_sh16_r1_b_82_82
  wire :ex3_sh16_r1_b_83_83
  wire :ex3_sh16_r1_b_84_84
  wire :ex3_sh16_r1_b_85_85
  wire :ex3_sh16_r1_b_86_86
  wire :ex3_sh16_r1_b_87_87
  wire :ex3_sh16_r1_b_88_88
  wire :ex3_sh16_r1_b_89_89
  wire :ex3_sh16_r1_b_90_90
  wire :ex3_sh16_r1_b_91_91
  wire :ex3_sh16_r1_b_92_92
  wire :ex3_sh16_r1_b_93_93
  wire :ex3_sh16_r1_b_94_94
  wire :ex3_sh16_r1_b_95_95
  wire :ex3_sh16_r1_b_96_96
  wire :ex3_sh16_r1_b_97_97
  wire :ex3_sh16_r1_b_98_98
  wire :ex3_sh16_r1_b_99_99
  wire :ex3_sh16_r1_b_100_100
  wire :ex3_sh16_r1_b_101_101
  wire :ex3_sh16_r1_b_102_102
  wire :ex3_sh16_r1_b_103_103
  wire :ex3_sh16_r1_b_104_104
  wire :ex3_sh16_r1_b_105_105
  wire :ex3_sh16_r1_b_106_106
  wire :ex3_sh16_r1_b_107_107
  wire :ex3_sh16_r1_b_108_108
  wire :ex3_sh16_r1_b_109_109
  wire :ex3_sh16_r1_b_110_110
  wire :ex3_sh16_r1_b_111_111
  wire :ex3_sh16_r1_b_112_112
  wire :ex3_sh16_r1_b_113_113
  wire :ex3_sh16_r1_b_114_114
  wire :ex3_sh16_r1_b_115_115
  wire :ex3_sh16_r1_b_116_116
  wire :ex3_sh16_r1_b_117_117
  wire :ex3_sh16_r1_b_118_118
  wire :ex3_sh16_r1_b_119_119
  wire :ex3_sh16_r1_b_120_120
  wire :ex3_sh16_r1_b_121_121
  wire :ex3_sh16_r1_b_122_122
  wire :ex3_sh16_r1_b_123_123
  wire :ex3_sh16_r1_b_124_124
  wire :ex3_sh16_r1_b_125_125
  wire :ex3_sh16_r1_b_126_126
  wire :ex3_sh16_r1_b_127_127
  wire :ex3_sh16_r1_b_128_128
  wire :ex3_sh16_r1_b_129_129
  wire :ex3_sh16_r1_b_130_130
  wire :ex3_sh16_r1_b_131_131
  wire :ex3_sh16_r1_b_132_132
  wire :ex3_sh16_r1_b_133_133
  wire :ex3_sh16_r1_b_134_134
  wire :ex3_sh16_r1_b_135_135
  wire :ex3_sh16_r1_b_136_136
  wire :ex3_sh16_r1_b_137_137
  wire :ex3_sh16_r1_b_138_138
  wire :ex3_sh16_r1_b_139_139
  wire :ex3_sh16_r1_b_140_140
  wire :ex3_sh16_r1_b_141_141
  wire :ex3_sh16_r1_b_142_142
  wire :ex3_sh16_r1_b_143_143
  wire :ex3_sh16_r1_b_144_144
  wire :ex3_sh16_r1_b_145_145
  wire :ex3_sh16_r1_b_146_146
  wire :ex3_sh16_r1_b_147_147
  wire :ex3_sh16_r1_b_148_148
  wire :ex3_sh16_r1_b_149_149
  wire :ex3_sh16_r1_b_150_150
  wire :ex3_sh16_r1_b_151_151
  wire :ex3_sh16_r1_b_152_152
  wire :ex3_sh16_r1_b_153_153
  wire :ex3_sh16_r1_b_154_154
  wire :ex3_sh16_r1_b_155_155
  wire :ex3_sh16_r1_b_156_156
  wire :ex3_sh16_r1_b_157_157
  wire :ex3_sh16_r1_b_158_158
  wire :ex3_sh16_r1_b_159_159
  wire :ex3_sh16_r1_b_160_160
  wire :ex3_sh16_r1_b_161_161
  wire :ex3_sh16_r1_b_162_162
  wire :ex3_sh16_r2_b_0_0
  wire :ex3_sh16_r2_b_1_1
  wire :ex3_sh16_r2_b_2_2
  wire :ex3_sh16_r2_b_3_3
  wire :ex3_sh16_r2_b_4_4
  wire :ex3_sh16_r2_b_5_5
  wire :ex3_sh16_r2_b_6_6
  wire :ex3_sh16_r2_b_7_7
  wire :ex3_sh16_r2_b_8_8
  wire :ex3_sh16_r2_b_9_9
  wire :ex3_sh16_r2_b_10_10
  wire :ex3_sh16_r2_b_11_11
  wire :ex3_sh16_r2_b_12_12
  wire :ex3_sh16_r2_b_13_13
  wire :ex3_sh16_r2_b_14_14
  wire :ex3_sh16_r2_b_15_15
  wire :ex3_sh16_r2_b_16_16
  wire :ex3_sh16_r2_b_17_17
  wire :ex3_sh16_r2_b_18_18
  wire :ex3_sh16_r2_b_19_19
  wire :ex3_sh16_r2_b_20_20
  wire :ex3_sh16_r2_b_21_21
  wire :ex3_sh16_r2_b_22_22
  wire :ex3_sh16_r2_b_23_23
  wire :ex3_sh16_r2_b_24_24
  wire :ex3_sh16_r2_b_25_25
  wire :ex3_sh16_r2_b_26_26
  wire :ex3_sh16_r2_b_27_27
  wire :ex3_sh16_r2_b_28_28
  wire :ex3_sh16_r2_b_29_29
  wire :ex3_sh16_r2_b_30_30
  wire :ex3_sh16_r2_b_31_31
  wire :ex3_sh16_r2_b_32_32
  wire :ex3_sh16_r2_b_33_33
  wire :ex3_sh16_r2_b_34_34
  wire :ex3_sh16_r2_b_35_35
  wire :ex3_sh16_r2_b_36_36
  wire :ex3_sh16_r2_b_37_37
  wire :ex3_sh16_r2_b_38_38
  wire :ex3_sh16_r2_b_39_39
  wire :ex3_sh16_r2_b_40_40
  wire :ex3_sh16_r2_b_41_41
  wire :ex3_sh16_r2_b_42_42
  wire :ex3_sh16_r2_b_43_43
  wire :ex3_sh16_r2_b_44_44
  wire :ex3_sh16_r2_b_45_45
  wire :ex3_sh16_r2_b_46_46
  wire :ex3_sh16_r2_b_47_47
  wire :ex3_sh16_r2_b_48_48
  wire :ex3_sh16_r2_b_49_49
  wire :ex3_sh16_r2_b_50_50
  wire :ex3_sh16_r2_b_51_51
  wire :ex3_sh16_r2_b_52_52
  wire :ex3_sh16_r2_b_53_53
  wire :ex3_sh16_r2_b_54_54
  wire :ex3_sh16_r2_b_55_55
  wire :ex3_sh16_r2_b_56_56
  wire :ex3_sh16_r2_b_57_57
  wire :ex3_sh16_r2_b_58_58
  wire :ex3_sh16_r2_b_59_59
  wire :ex3_sh16_r2_b_60_60
  wire :ex3_sh16_r2_b_61_61
  wire :ex3_sh16_r2_b_62_62
  wire :ex3_sh16_r2_b_63_63
  wire :ex3_sh16_r2_b_64_64
  wire :ex3_sh16_r2_b_65_65
  wire :ex3_sh16_r2_b_66_66
  wire :ex3_sh16_r2_b_67_67
  wire :ex3_sh16_r2_b_68_68
  wire :ex3_sh16_r2_b_69_69
  wire :ex3_sh16_r2_b_70_70
  wire :ex3_sh16_r2_b_71_71
  wire :ex3_sh16_r2_b_72_72
  wire :ex3_sh16_r2_b_73_73
  wire :ex3_sh16_r2_b_74_74
  wire :ex3_sh16_r2_b_75_75
  wire :ex3_sh16_r2_b_76_76
  wire :ex3_sh16_r2_b_77_77
  wire :ex3_sh16_r2_b_78_78
  wire :ex3_sh16_r2_b_79_79
  wire :ex3_sh16_r2_b_80_80
  wire :ex3_sh16_r2_b_81_81
  wire :ex3_sh16_r2_b_82_82
  wire :ex3_sh16_r2_b_83_83
  wire :ex3_sh16_r2_b_84_84
  wire :ex3_sh16_r2_b_85_85
  wire :ex3_sh16_r2_b_86_86
  wire :ex3_sh16_r2_b_87_87
  wire :ex3_sh16_r2_b_88_88
  wire :ex3_sh16_r2_b_89_89
  wire :ex3_sh16_r2_b_90_90
  wire :ex3_sh16_r2_b_91_91
  wire :ex3_sh16_r2_b_92_92
  wire :ex3_sh16_r2_b_93_93
  wire :ex3_sh16_r2_b_94_94
  wire :ex3_sh16_r2_b_95_95
  wire :ex3_sh16_r2_b_96_96
  wire :ex3_sh16_r2_b_97_97
  wire :ex3_sh16_r2_b_98_98
  wire :ex3_sh16_r2_b_99_99
  wire :ex3_sh16_r2_b_100_100
  wire :ex3_sh16_r2_b_101_101
  wire :ex3_sh16_r2_b_102_102
  wire :ex3_sh16_r2_b_103_103
  wire :ex3_sh16_r2_b_104_104
  wire :ex3_sh16_r2_b_105_105
  wire :ex3_sh16_r2_b_106_106
  wire :ex3_sh16_r2_b_107_107
  wire :ex3_sh16_r2_b_108_108
  wire :ex3_sh16_r2_b_109_109
  wire :ex3_sh16_r2_b_110_110
  wire :ex3_sh16_r2_b_111_111
  wire :ex3_sh16_r2_b_112_112
  wire :ex3_sh16_r2_b_113_113
  wire :ex3_sh16_r2_b_114_114
  wire :ex3_sh16_r2_b_115_115
  wire :ex3_sh16_r2_b_116_116
  wire :ex3_sh16_r2_b_117_117
  wire :ex3_sh16_r2_b_118_118
  wire :ex3_sh16_r2_b_119_119
  wire :ex3_sh16_r2_b_120_120
  wire :ex3_sh16_r2_b_121_121
  wire :ex3_sh16_r2_b_122_122
  wire :ex3_sh16_r2_b_123_123
  wire :ex3_sh16_r2_b_124_124
  wire :ex3_sh16_r2_b_125_125
  wire :ex3_sh16_r2_b_126_126
  wire :ex3_sh16_r2_b_127_127
  wire :ex3_sh16_r2_b_128_128
  wire :ex3_sh16_r2_b_129_129
  wire :ex3_sh16_r2_b_130_130
  wire :ex3_sh16_r2_b_131_131
  wire :ex3_sh16_r2_b_132_132
  wire :ex3_sh16_r2_b_133_133
  wire :ex3_sh16_r2_b_134_134
  wire :ex3_sh16_r2_b_135_135
  wire :ex3_sh16_r2_b_136_136
  wire :ex3_sh16_r2_b_137_137
  wire :ex3_sh16_r2_b_138_138
  wire :ex3_sh16_r2_b_139_139
  wire :ex3_sh16_r2_b_140_140
  wire :ex3_sh16_r2_b_141_141
  wire :ex3_sh16_r2_b_142_142
  wire :ex3_sh16_r2_b_143_143
  wire :ex3_sh16_r2_b_144_144
  wire :ex3_sh16_r2_b_145_145
  wire :ex3_sh16_r2_b_146_146
  wire :ex3_sh16_r2_b_147_147
  wire :ex3_sh16_r2_b_148_148
  wire :ex3_sh16_r2_b_149_149
  wire :ex3_sh16_r2_b_150_150
  wire :ex3_sh16_r2_b_151_151
  wire :ex3_sh16_r2_b_152_152
  wire :ex3_sh16_r2_b_153_153
  wire :ex3_sh16_r2_b_154_154
  wire :ex3_sh16_r2_b_155_155
  wire :ex3_sh16_r2_b_156_156
  wire :ex3_sh16_r2_b_157_157
  wire :ex3_sh16_r2_b_158_158
  wire :ex3_sh16_r2_b_159_159
  wire :ex3_sh16_r2_b_160_160
  wire :ex3_sh16_r2_b_161_161
  wire :ex3_sh16_r2_b_162_162
  wire :ex3_sh16_r3_b_0_0
  wire :ex3_sh16_r3_b_1_1
  wire :ex3_sh16_r3_b_2_2
  wire :ex3_sh16_r3_b_3_3
  wire :ex3_sh16_r3_b_4_4
  wire :ex3_sh16_r3_b_5_5
  wire :ex3_sh16_r3_b_6_6
  wire :ex3_sh16_r3_b_7_7
  wire :ex3_sh16_r3_b_8_8
  wire :ex3_sh16_r3_b_9_9
  wire :ex3_sh16_r3_b_10_10
  wire :ex3_sh16_r3_b_11_11
  wire :ex3_sh16_r3_b_12_12
  wire :ex3_sh16_r3_b_13_13
  wire :ex3_sh16_r3_b_14_14
  wire :ex3_sh16_r3_b_15_15
  wire :ex3_sh16_r3_b_16_16
  wire :ex3_sh16_r3_b_17_17
  wire :ex3_sh16_r3_b_18_18
  wire :ex3_sh16_r3_b_19_19
  wire :ex3_sh16_r3_b_20_20
  wire :ex3_sh16_r3_b_21_21
  wire :ex3_sh16_r3_b_22_22
  wire :ex3_sh16_r3_b_23_23
  wire :ex3_sh16_r3_b_24_24
  wire :ex3_sh16_r3_b_25_25
  wire :ex3_sh16_r3_b_26_26
  wire :ex3_sh16_r3_b_27_27
  wire :ex3_sh16_r3_b_28_28
  wire :ex3_sh16_r3_b_29_29
  wire :ex3_sh16_r3_b_30_30
  wire :ex3_sh16_r3_b_31_31
  wire :ex3_sh16_r3_b_32_32
  wire :ex3_sh16_r3_b_33_33
  wire :ex3_sh16_r3_b_34_34
  wire :ex3_sh16_r3_b_35_35
  wire :ex3_sh16_r3_b_36_36
  wire :ex3_sh16_r3_b_37_37
  wire :ex3_sh16_r3_b_38_38
  wire :ex3_sh16_r3_b_39_39
  wire :ex3_sh16_r3_b_40_40
  wire :ex3_sh16_r3_b_41_41
  wire :ex3_sh16_r3_b_42_42
  wire :ex3_sh16_r3_b_43_43
  wire :ex3_sh16_r3_b_44_44
  wire :ex3_sh16_r3_b_45_45
  wire :ex3_sh16_r3_b_46_46
  wire :ex3_sh16_r3_b_47_47
  wire :ex3_sh16_r3_b_48_48
  wire :ex3_sh16_r3_b_49_49
  wire :ex3_sh16_r3_b_50_50
  wire :ex3_sh16_r3_b_51_51
  wire :ex3_sh16_r3_b_52_52
  wire :ex3_sh16_r3_b_53_53
  wire :ex3_sh16_r3_b_54_54
  wire :ex3_sh16_r3_b_55_55
  wire :ex3_sh16_r3_b_56_56
  wire :ex3_sh16_r3_b_57_57
  wire :ex3_sh16_r3_b_58_58
  wire :ex3_sh16_r3_b_59_59
  wire :ex3_sh16_r3_b_60_60
  wire :ex3_sh16_r3_b_61_61
  wire :ex3_sh16_r3_b_62_62
  wire :ex3_sh16_r3_b_63_63
  wire :ex3_sh16_r3_b_64_64
  wire :ex3_sh16_r3_b_65_65
  wire :ex3_sh16_r3_b_66_66
  wire :ex3_sh16_r3_b_67_67
  wire :ex3_sh16_r3_b_68_68
  wire :ex3_sh16_r3_b_69_69
  wire :ex3_sh16_r3_b_70_70
  wire :ex3_sh16_r3_b_71_71
  wire :ex3_sh16_r3_b_72_72
  wire :ex3_sh16_r3_b_73_73
  wire :ex3_sh16_r3_b_74_74
  wire :ex3_sh16_r3_b_75_75
  wire :ex3_sh16_r3_b_76_76
  wire :ex3_sh16_r3_b_77_77
  wire :ex3_sh16_r3_b_78_78
  wire :ex3_sh16_r3_b_79_79
  wire :ex3_sh16_r3_b_80_80
  wire :ex3_sh16_r3_b_81_81
  wire :ex3_sh16_r3_b_82_82
  wire :ex3_sh16_r3_b_83_83
  wire :ex3_sh16_r3_b_84_84
  wire :ex3_sh16_r3_b_85_85
  wire :ex3_sh16_r3_b_86_86
  wire :ex3_sh16_r3_b_87_87
  wire :ex3_sh16_r3_b_88_88
  wire :ex3_sh16_r3_b_89_89
  wire :ex3_sh16_r3_b_90_90
  wire :ex3_sh16_r3_b_91_91
  wire :ex3_sh16_r3_b_92_92
  wire :ex3_sh16_r3_b_93_93
  wire :ex3_sh16_r3_b_94_94
  wire :ex3_sh16_r3_b_95_95
  wire :ex3_sh16_r3_b_96_96
  wire :ex3_sh16_r3_b_97_97
  wire :ex3_sh16_r3_b_98_98
  wire :ex3_sh16_r3_b_99_99
  wire :ex3_sh16_r3_b_100_100
  wire :ex3_sh16_r3_b_101_101
  wire :ex3_sh16_r3_b_102_102
  wire :ex3_sh16_r3_b_103_103
  wire :ex3_sh16_r3_b_104_104
  wire :ex3_sh16_r3_b_105_105
  wire :ex3_sh16_r3_b_106_106
  wire :ex3_sh16_r3_b_107_107
  wire :ex3_sh16_r3_b_108_108
  wire :ex3_sh16_r3_b_109_109
  wire :ex3_sh16_r3_b_110_110
  wire :ex3_sh16_r3_b_111_111
  wire :ex3_sh16_r3_b_112_112
  wire :ex3_sh16_r3_b_113_113
  wire :ex3_sh16_r3_b_114_114
  wire :ex3_sh16_r3_b_115_115
  wire :ex3_sh16_r3_b_116_116
  wire :ex3_sh16_r3_b_117_117
  wire :ex3_sh16_r3_b_118_118
  wire :ex3_sh16_r3_b_119_119
  wire :ex3_sh16_r3_b_120_120
  wire :ex3_sh16_r3_b_121_121
  wire :ex3_sh16_r3_b_122_122
  wire :ex3_sh16_r3_b_123_123
  wire :ex3_sh16_r3_b_124_124
  wire :ex3_sh16_r3_b_125_125
  wire :ex3_sh16_r3_b_126_126
  wire :ex3_sh16_r3_b_127_127
  wire :ex3_sh16_r3_b_128_128
  wire :ex3_sh16_r3_b_129_129
  wire :ex3_sh16_r3_b_130_130
  wire :ex3_sh16_r3_b_131_131
  wire :ex3_sh16_r3_b_132_132
  wire :ex3_sh16_r3_b_133_133
  wire :ex3_sh16_r3_b_134_134
  wire :ex3_sh16_r3_b_135_135
  wire :ex3_sh16_r3_b_136_136
  wire :ex3_sh16_r3_b_137_137
  wire :ex3_sh16_r3_b_138_138
  wire :ex3_sh16_r3_b_139_139
  wire :ex3_sh16_r3_b_140_140
  wire :ex3_sh16_r3_b_141_141
  wire :ex3_sh16_r3_b_142_142
  wire :ex3_sh16_r3_b_143_143
  wire :ex3_sh16_r3_b_144_144
  wire :ex3_sh16_r3_b_145_145
  wire :ex3_sh16_r3_b_146_146
  wire :ex3_sh16_r3_b_147_147
  wire :ex3_sh16_r3_b_148_148
  wire :ex3_sh16_r3_b_149_149
  wire :ex3_sh16_r3_b_150_150
  wire :ex3_sh16_r3_b_151_151
  wire :ex3_sh16_r3_b_152_152
  wire :ex3_sh16_r3_b_153_153
  wire :ex3_sh16_r3_b_154_154
  wire :ex3_sh16_r3_b_155_155
  wire :ex3_sh16_r3_b_156_156
  wire :ex3_sh16_r3_b_157_157
  wire :ex3_sh16_r3_b_158_158
  wire :ex3_sh16_r3_b_159_159
  wire :ex3_sh16_r3_b_160_160
  wire :ex3_sh16_r3_b_161_161
  wire :ex3_sh16_r3_b_162_162
  wire :ex3_sh_lvl3_0_0
  wire :ex3_sh_lvl3_1_1
  wire :ex3_sh_lvl3_2_2
  wire :ex3_sh_lvl3_3_3
  wire :ex3_sh_lvl3_4_4
  wire :ex3_sh_lvl3_5_5
  wire :ex3_sh_lvl3_6_6
  wire :ex3_sh_lvl3_7_7
  wire :ex3_sh_lvl3_8_8
  wire :ex3_sh_lvl3_9_9
  wire :ex3_sh_lvl3_10_10
  wire :ex3_sh_lvl3_11_11
  wire :ex3_sh_lvl3_12_12
  wire :ex3_sh_lvl3_13_13
  wire :ex3_sh_lvl3_14_14
  wire :ex3_sh_lvl3_15_15
  wire :ex3_sh_lvl3_16_16
  wire :ex3_sh_lvl3_17_17
  wire :ex3_sh_lvl3_18_18
  wire :ex3_sh_lvl3_19_19
  wire :ex3_sh_lvl3_20_20
  wire :ex3_sh_lvl3_21_21
  wire :ex3_sh_lvl3_22_22
  wire :ex3_sh_lvl3_23_23
  wire :ex3_sh_lvl3_24_24
  wire :ex3_sh_lvl3_25_25
  wire :ex3_sh_lvl3_26_26
  wire :ex3_sh_lvl3_27_27
  wire :ex3_sh_lvl3_28_28
  wire :ex3_sh_lvl3_29_29
  wire :ex3_sh_lvl3_30_30
  wire :ex3_sh_lvl3_31_31
  wire :ex3_sh_lvl3_32_32
  wire :ex3_sh_lvl3_33_33
  wire :ex3_sh_lvl3_34_34
  wire :ex3_sh_lvl3_35_35
  wire :ex3_sh_lvl3_36_36
  wire :ex3_sh_lvl3_37_37
  wire :ex3_sh_lvl3_38_38
  wire :ex3_sh_lvl3_39_39
  wire :ex3_sh_lvl3_40_40
  wire :ex3_sh_lvl3_41_41
  wire :ex3_sh_lvl3_42_42
  wire :ex3_sh_lvl3_43_43
  wire :ex3_sh_lvl3_44_44
  wire :ex3_sh_lvl3_45_45
  wire :ex3_sh_lvl3_46_46
  wire :ex3_sh_lvl3_47_47
  wire :ex3_sh_lvl3_48_48
  wire :ex3_sh_lvl3_49_49
  wire :ex3_sh_lvl3_50_50
  wire :ex3_sh_lvl3_51_51
  wire :ex3_sh_lvl3_52_52
  wire :ex3_sh_lvl3_53_53
  wire :ex3_sh_lvl3_54_54
  wire :ex3_sh_lvl3_55_55
  wire :ex3_sh_lvl3_56_56
  wire :ex3_sh_lvl3_57_57
  wire :ex3_sh_lvl3_58_58
  wire :ex3_sh_lvl3_59_59
  wire :ex3_sh_lvl3_60_60
  wire :ex3_sh_lvl3_61_61
  wire :ex3_sh_lvl3_62_62
  wire :ex3_sh_lvl3_63_63
  wire :ex3_sh_lvl3_64_64
  wire :ex3_sh_lvl3_65_65
  wire :ex3_sh_lvl3_66_66
  wire :ex3_sh_lvl3_67_67
  wire :ex3_sh_lvl3_68_68
  wire :ex3_sh_lvl3_69_69
  wire :ex3_sh_lvl3_70_70
  wire :ex3_sh_lvl3_71_71
  wire :ex3_sh_lvl3_72_72
  wire :ex3_sh_lvl3_73_73
  wire :ex3_sh_lvl3_74_74
  wire :ex3_sh_lvl3_75_75
  wire :ex3_sh_lvl3_76_76
  wire :ex3_sh_lvl3_77_77
  wire :ex3_sh_lvl3_78_78
  wire :ex3_sh_lvl3_79_79
  wire :ex3_sh_lvl3_80_80
  wire :ex3_sh_lvl3_81_81
  wire :ex3_sh_lvl3_82_82
  wire :ex3_sh_lvl3_83_83
  wire :ex3_sh_lvl3_84_84
  wire :ex3_sh_lvl3_85_85
  wire :ex3_sh_lvl3_86_86
  wire :ex3_sh_lvl3_87_87
  wire :ex3_sh_lvl3_88_88
  wire :ex3_sh_lvl3_89_89
  wire :ex3_sh_lvl3_90_90
  wire :ex3_sh_lvl3_91_91
  wire :ex3_sh_lvl3_92_92
  wire :ex3_sh_lvl3_93_93
  wire :ex3_sh_lvl3_94_94
  wire :ex3_sh_lvl3_95_95
  wire :ex3_sh_lvl3_96_96
  wire :ex3_sh_lvl3_97_97
  wire :ex3_sh_lvl3_98_98
  wire :ex3_sh_lvl3_99_99
  wire :ex3_sh_lvl3_100_100
  wire :ex3_sh_lvl3_101_101
  wire :ex3_sh_lvl3_102_102
  wire :ex3_sh_lvl3_103_103
  wire :ex3_sh_lvl3_104_104
  wire :ex3_sh_lvl3_105_105
  wire :ex3_sh_lvl3_106_106
  wire :ex3_sh_lvl3_107_107
  wire :ex3_sh_lvl3_108_108
  wire :ex3_sh_lvl3_109_109
  wire :ex3_sh_lvl3_110_110
  wire :ex3_sh_lvl3_111_111
  wire :ex3_sh_lvl3_112_112
  wire :ex3_sh_lvl3_113_113
  wire :ex3_sh_lvl3_114_114
  wire :ex3_sh_lvl3_115_115
  wire :ex3_sh_lvl3_116_116
  wire :ex3_sh_lvl3_117_117
  wire :ex3_sh_lvl3_118_118
  wire :ex3_sh_lvl3_119_119
  wire :ex3_sh_lvl3_120_120
  wire :ex3_sh_lvl3_121_121
  wire :ex3_sh_lvl3_122_122
  wire :ex3_sh_lvl3_123_123
  wire :ex3_sh_lvl3_124_124
  wire :ex3_sh_lvl3_125_125
  wire :ex3_sh_lvl3_126_126
  wire :ex3_sh_lvl3_127_127
  wire :ex3_sh_lvl3_128_128
  wire :ex3_sh_lvl3_129_129
  wire :ex3_sh_lvl3_130_130
  wire :ex3_sh_lvl3_131_131
  wire :ex3_sh_lvl3_132_132
  wire :ex3_sh_lvl3_133_133
  wire :ex3_sh_lvl3_134_134
  wire :ex3_sh_lvl3_135_135
  wire :ex3_sh_lvl3_136_136
  wire :ex3_sh_lvl3_137_137
  wire :ex3_sh_lvl3_138_138
  wire :ex3_sh_lvl3_139_139
  wire :ex3_sh_lvl3_140_140
  wire :ex3_sh_lvl3_141_141
  wire :ex3_sh_lvl3_142_142
  wire :ex3_sh_lvl3_143_143
  wire :ex3_sh_lvl3_144_144
  wire :ex3_sh_lvl3_145_145
  wire :ex3_sh_lvl3_146_146
  wire :ex3_sh_lvl3_147_147
  wire :ex3_sh_lvl3_148_148
  wire :ex3_sh_lvl3_149_149
  wire :ex3_sh_lvl3_150_150
  wire :ex3_sh_lvl3_151_151
  wire :ex3_sh_lvl3_152_152
  wire :ex3_sh_lvl3_153_153
  wire :ex3_sh_lvl3_154_154
  wire :ex3_sh_lvl3_155_155
  wire :ex3_sh_lvl3_156_156
  wire :ex3_sh_lvl3_157_157
  wire :ex3_sh_lvl3_158_158
  wire :ex3_sh_lvl3_159_159
  wire :ex3_sh_lvl3_160_160
  wire :ex3_sh_lvl3_161_161
  wire :ex3_sh_lvl3_162_162

  behavior do
    ex3_special <= ex3_sh_lvl2[67..4]
    cpx_spc_b <= (~ex3_sel_special)
    cpx_000_b <= (~ex3_lvl3_shdcd000)
    cpx_016_b <= (~ex3_lvl3_shdcd016)
    cpx_032_b <= (~ex3_lvl3_shdcd032)
    cpx_048_b <= (~ex3_lvl3_shdcd048)
    cpx_064_b <= (~ex3_lvl3_shdcd064)
    cpx_080_b <= (~ex3_lvl3_shdcd080)
    cpx_096_b <= (~ex3_lvl3_shdcd096)
    cpx_112_b <= (~ex3_lvl3_shdcd112)
    cpx_128_b <= (~ex3_lvl3_shdcd128)
    cpx_144_b <= (~ex3_lvl3_shdcd144)
    cpx_160_b <= (~ex3_lvl3_shdcd160)
    cpx_192_b <= (~ex3_lvl3_shdcd192)
    cpx_208_b <= (~ex3_lvl3_shdcd208)
    cpx_224_b <= (~ex3_lvl3_shdcd224)
    cpx_240_b <= (~ex3_lvl3_shdcd240)
    cp1_spc <= (~cpx_spc_b)
    cp1_000 <= (~cpx_000_b)
    cp1_016 <= (~cpx_016_b)
    cp1_032 <= (~cpx_032_b)
    cp1_048 <= (~cpx_048_b)
    cp1_064 <= (~cpx_064_b)
    cp1_080 <= (~cpx_080_b)
    cp1_096 <= (~cpx_096_b)
    cp1_112 <= (~cpx_112_b)
    cp1_128 <= (~cpx_128_b)
    cp1_144 <= (~cpx_144_b)
    cp1_160 <= (~cpx_160_b)
    cp1_192 <= (~cpx_192_b)
    cp1_208 <= (~cpx_208_b)
    cp1_224 <= (~cpx_224_b)
    cp1_240 <= (~cpx_240_b)
    cp2_spc <= (~cpx_spc_b)
    cp2_000 <= (~cpx_000_b)
    cp2_016 <= (~cpx_016_b)
    cp2_032 <= (~cpx_032_b)
    cp2_048 <= (~cpx_048_b)
    cp2_064 <= (~cpx_064_b)
    cp2_080 <= (~cpx_080_b)
    cp2_096 <= (~cpx_096_b)
    cp2_112 <= (~cpx_112_b)
    cp2_128 <= (~cpx_128_b)
    cp2_144 <= (~cpx_144_b)
    cp2_208 <= (~cpx_208_b)
    cp2_224 <= (~cpx_224_b)
    cp2_240 <= (~cpx_240_b)
    cp3_spc <= (~cpx_spc_b)
    cp3_000 <= (~cpx_000_b)
    cp3_016 <= (~cpx_016_b)
    cp3_032 <= (~cpx_032_b)
    cp3_048 <= (~cpx_048_b)
    cp3_064 <= (~cpx_064_b)
    cp3_080 <= (~cpx_080_b)
    cp3_096 <= (~cpx_096_b)
    cp3_112 <= (~cpx_112_b)
    cp3_128 <= (~cpx_128_b)
    cp3_224 <= (~cpx_224_b)
    cp3_240 <= (~cpx_240_b)
    cp4_spc <= (~cpx_spc_b)
    cp4_000 <= (~cpx_000_b)
    cp4_016 <= (~cpx_016_b)
    cp4_032 <= (~cpx_032_b)
    cp4_048 <= (~cpx_048_b)
    cp4_064 <= (~cpx_064_b)
    cp4_080 <= (~cpx_080_b)
    cp4_096 <= (~cpx_096_b)
    cp4_112 <= (~cpx_112_b)
    cp4_240 <= (~cpx_240_b)
    cp5_spc <= (~cpx_spc_b)
    cp5_000 <= (~cpx_000_b)
    cp5_016 <= (~cpx_016_b)
    cp5_032 <= (~cpx_032_b)
    cp5_048 <= (~cpx_048_b)
    cp5_064 <= (~cpx_064_b)
    cp5_080 <= (~cpx_080_b)
    cp5_096 <= (~cpx_096_b)
    ex3_sh16_r3_162_b <= (~((ex3_lvl3_shdcd160 & ex3_sh_lvl2[65]) | (ex3_sel_special & ex3_special[0])))
    ex3_sh16_r3_163_b <= (~(ex3_lvl3_shdcd160 & ex3_sh_lvl2[64]))
    ex3_sh16_r2_162_b <= (~((ex3_lvl3_shdcd128 & ex3_sh_lvl2[33]) | (ex3_lvl3_shdcd144 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_163_b <= (~((ex3_lvl3_shdcd128 & ex3_sh_lvl2[32]) | (ex3_lvl3_shdcd144 & ex3_sh_lvl2[48])))
    ex3_sh16_r1_162_b <= (~((ex3_lvl3_shdcd096 & ex3_sh_lvl2[1]) | (ex3_lvl3_shdcd112 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_163_b <= (~((ex3_lvl3_shdcd096 & ex3_sh_lvl2[0]) | (ex3_lvl3_shdcd112 & ex3_sh_lvl2[16])))
    ex3_sh16_162 <= (~((ex3_sh16_r1_162_b & ex3_sh16_r2_162_b) & ex3_sh16_r3_162_b))
    ex3_sh16_163 <= (~((ex3_sh16_r1_163_b & ex3_sh16_r2_163_b) & ex3_sh16_r3_163_b))
    ex3_sh16_r1_b_0_0 <= (~((cp5_096 & ex3_sh_lvl2[1]) | (cp4_112 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_1_1 <= (~((cp5_096 & ex3_sh_lvl2[2]) | (cp4_112 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_2_2 <= (~((cp5_096 & ex3_sh_lvl2[3]) | (cp4_112 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b_3_3 <= (~(cp4_096 & ex3_sh_lvl2[4]))
    ex3_sh16_r1_b_4_4 <= (~(cp4_096 & ex3_sh_lvl2[5]))
    ex3_sh16_r1_b_5_5 <= (~(cp4_096 & ex3_sh_lvl2[6]))
    ex3_sh16_r1_b_6_6 <= (~(cp4_096 & ex3_sh_lvl2[7]))
    ex3_sh16_r1_b_7_7 <= (~(cp4_096 & ex3_sh_lvl2[8]))
    ex3_sh16_r1_b_8_8 <= (~(cp4_096 & ex3_sh_lvl2[9]))
    ex3_sh16_r1_b_9_9 <= (~(cp4_096 & ex3_sh_lvl2[10]))
    ex3_sh16_r1_b_10_10 <= (~(cp4_096 & ex3_sh_lvl2[11]))
    ex3_sh16_r1_b_11_11 <= (~(cp4_096 & ex3_sh_lvl2[12]))
    ex3_sh16_r1_b_12_12 <= (~(cp4_096 & ex3_sh_lvl2[13]))
    ex3_sh16_r1_b_13_13 <= (~(cp4_096 & ex3_sh_lvl2[14]))
    ex3_sh16_r1_b_14_14 <= (~(cp4_096 & ex3_sh_lvl2[15]))
    ex3_sh16_r1_b_15_15 <= (~((cp5_080 & ex3_sh_lvl2[0]) | (cp4_096 & ex3_sh_lvl2[16])))
    ex3_sh16_r1_b_16_16 <= (~((cp5_080 & ex3_sh_lvl2[1]) | (cp4_096 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_17_17 <= (~((cp5_080 & ex3_sh_lvl2[2]) | (cp4_096 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_18_18 <= (~((cp5_080 & ex3_sh_lvl2[3]) | (cp4_096 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b_19_19 <= (~(cp4_080 & ex3_sh_lvl2[4]))
    ex3_sh16_r1_b_20_20 <= (~(cp4_080 & ex3_sh_lvl2[5]))
    ex3_sh16_r1_b_21_21 <= (~(cp4_080 & ex3_sh_lvl2[6]))
    ex3_sh16_r1_b_22_22 <= (~(cp4_080 & ex3_sh_lvl2[7]))
    ex3_sh16_r1_b_23_23 <= (~(cp4_080 & ex3_sh_lvl2[8]))
    ex3_sh16_r1_b_24_24 <= (~(cp4_080 & ex3_sh_lvl2[9]))
    ex3_sh16_r1_b_25_25 <= (~(cp4_080 & ex3_sh_lvl2[10]))
    ex3_sh16_r1_b_26_26 <= (~(cp4_080 & ex3_sh_lvl2[11]))
    ex3_sh16_r1_b_27_27 <= (~(cp4_080 & ex3_sh_lvl2[12]))
    ex3_sh16_r1_b_28_28 <= (~(cp4_080 & ex3_sh_lvl2[13]))
    ex3_sh16_r1_b_29_29 <= (~(cp4_080 & ex3_sh_lvl2[14]))
    ex3_sh16_r1_b_30_30 <= (~(cp4_080 & ex3_sh_lvl2[15]))
    ex3_sh16_r1_b_31_31 <= (~((cp5_064 & ex3_sh_lvl2[0]) | (cp4_080 & ex3_sh_lvl2[16])))
    ex3_sh16_r1_b_32_32 <= (~((cp5_064 & ex3_sh_lvl2[1]) | (cp4_080 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_33_33 <= (~((cp5_064 & ex3_sh_lvl2[2]) | (cp4_080 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_34_34 <= (~((cp5_064 & ex3_sh_lvl2[3]) | (cp4_080 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b_35_35 <= (~(cp4_064 & ex3_sh_lvl2[4]))
    ex3_sh16_r1_b_36_36 <= (~(cp4_064 & ex3_sh_lvl2[5]))
    ex3_sh16_r1_b_37_37 <= (~(cp4_064 & ex3_sh_lvl2[6]))
    ex3_sh16_r1_b_38_38 <= (~(cp4_064 & ex3_sh_lvl2[7]))
    ex3_sh16_r1_b_39_39 <= (~(cp4_064 & ex3_sh_lvl2[8]))
    ex3_sh16_r1_b_40_40 <= (~(cp4_064 & ex3_sh_lvl2[9]))
    ex3_sh16_r1_b_41_41 <= (~(cp4_064 & ex3_sh_lvl2[10]))
    ex3_sh16_r1_b_42_42 <= (~(cp4_064 & ex3_sh_lvl2[11]))
    ex3_sh16_r1_b_43_43 <= (~(cp4_064 & ex3_sh_lvl2[12]))
    ex3_sh16_r1_b_44_44 <= (~(cp4_064 & ex3_sh_lvl2[13]))
    ex3_sh16_r1_b_45_45 <= (~(cp4_064 & ex3_sh_lvl2[14]))
    ex3_sh16_r1_b_46_46 <= (~(cp4_064 & ex3_sh_lvl2[15]))
    ex3_sh16_r1_b_47_47 <= (~((cp5_048 & ex3_sh_lvl2[0]) | (cp4_064 & ex3_sh_lvl2[16])))
    ex3_sh16_r1_b_48_48 <= (~((cp5_048 & ex3_sh_lvl2[1]) | (cp4_064 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_49_49 <= (~((cp5_048 & ex3_sh_lvl2[2]) | (cp4_064 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_50_50 <= (~((cp5_048 & ex3_sh_lvl2[3]) | (cp4_064 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b_51_51 <= (~(cp4_048 & ex3_sh_lvl2[4]))
    ex3_sh16_r1_b_52_52 <= (~(cp4_048 & ex3_sh_lvl2[5]))
    ex3_sh16_r1_b_53_53 <= (~(cp4_048 & ex3_sh_lvl2[6]))
    ex3_sh16_r1_b_54_54 <= (~(cp4_048 & ex3_sh_lvl2[7]))
    ex3_sh16_r1_b_55_55 <= (~(cp4_048 & ex3_sh_lvl2[8]))
    ex3_sh16_r1_b_56_56 <= (~(cp4_048 & ex3_sh_lvl2[9]))
    ex3_sh16_r1_b_57_57 <= (~(cp4_048 & ex3_sh_lvl2[10]))
    ex3_sh16_r1_b_58_58 <= (~(cp4_048 & ex3_sh_lvl2[11]))
    ex3_sh16_r1_b_59_59 <= (~(cp4_048 & ex3_sh_lvl2[12]))
    ex3_sh16_r1_b_60_60 <= (~(cp4_048 & ex3_sh_lvl2[13]))
    ex3_sh16_r1_b_61_61 <= (~(cp4_048 & ex3_sh_lvl2[14]))
    ex3_sh16_r1_b_62_62 <= (~(cp4_048 & ex3_sh_lvl2[15]))
    ex3_sh16_r1_b_63_63 <= (~((cp5_032 & ex3_sh_lvl2[0]) | (cp4_048 & ex3_sh_lvl2[16])))
    ex3_sh16_r1_b_64_64 <= (~((cp5_032 & ex3_sh_lvl2[1]) | (cp4_048 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_65_65 <= (~((cp5_032 & ex3_sh_lvl2[2]) | (cp4_048 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_66_66 <= (~((cp5_032 & ex3_sh_lvl2[3]) | (cp4_048 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b_67_67 <= (~(cp4_032 & ex3_sh_lvl2[4]))
    ex3_sh16_r1_b_68_68 <= (~(cp4_032 & ex3_sh_lvl2[5]))
    ex3_sh16_r1_b_69_69 <= (~(cp4_032 & ex3_sh_lvl2[6]))
    ex3_sh16_r1_b_70_70 <= (~(cp4_032 & ex3_sh_lvl2[7]))
    ex3_sh16_r1_b_71_71 <= (~(cp4_032 & ex3_sh_lvl2[8]))
    ex3_sh16_r1_b_72_72 <= (~(cp4_032 & ex3_sh_lvl2[9]))
    ex3_sh16_r1_b_73_73 <= (~(cp4_032 & ex3_sh_lvl2[10]))
    ex3_sh16_r1_b_74_74 <= (~(cp4_032 & ex3_sh_lvl2[11]))
    ex3_sh16_r1_b_75_75 <= (~(cp4_032 & ex3_sh_lvl2[12]))
    ex3_sh16_r1_b_76_76 <= (~(cp4_032 & ex3_sh_lvl2[13]))
    ex3_sh16_r1_b_77_77 <= (~(cp4_032 & ex3_sh_lvl2[14]))
    ex3_sh16_r1_b_78_78 <= (~(cp4_032 & ex3_sh_lvl2[15]))
    ex3_sh16_r1_b_79_79 <= (~((cp5_016 & ex3_sh_lvl2[0]) | (cp4_032 & ex3_sh_lvl2[16])))
    ex3_sh16_r1_b_80_80 <= (~((cp5_016 & ex3_sh_lvl2[1]) | (cp4_032 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_81_81 <= (~((cp5_016 & ex3_sh_lvl2[2]) | (cp4_032 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_82_82 <= (~((cp5_016 & ex3_sh_lvl2[3]) | (cp4_032 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b_83_83 <= (~(cp4_016 & ex3_sh_lvl2[4]))
    ex3_sh16_r1_b_84_84 <= (~(cp4_016 & ex3_sh_lvl2[5]))
    ex3_sh16_r1_b_85_85 <= (~(cp4_016 & ex3_sh_lvl2[6]))
    ex3_sh16_r1_b_86_86 <= (~(cp4_016 & ex3_sh_lvl2[7]))
    ex3_sh16_r1_b_87_87 <= (~(cp4_016 & ex3_sh_lvl2[8]))
    ex3_sh16_r1_b_88_88 <= (~(cp4_016 & ex3_sh_lvl2[9]))
    ex3_sh16_r1_b_89_89 <= (~(cp4_016 & ex3_sh_lvl2[10]))
    ex3_sh16_r1_b_90_90 <= (~(cp4_016 & ex3_sh_lvl2[11]))
    ex3_sh16_r1_b_91_91 <= (~(cp4_016 & ex3_sh_lvl2[12]))
    ex3_sh16_r1_b_92_92 <= (~(cp4_016 & ex3_sh_lvl2[13]))
    ex3_sh16_r1_b_93_93 <= (~(cp4_016 & ex3_sh_lvl2[14]))
    ex3_sh16_r1_b_94_94 <= (~(cp4_016 & ex3_sh_lvl2[15]))
    ex3_sh16_r1_b_95_95 <= (~((cp5_000 & ex3_sh_lvl2[0]) | (cp4_016 & ex3_sh_lvl2[16])))
    ex3_sh16_r1_b_96_96 <= (~((cp5_000 & ex3_sh_lvl2[1]) | (cp4_016 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_97_97 <= (~((cp5_000 & ex3_sh_lvl2[2]) | (cp4_016 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_98_98 <= (~((cp5_000 & ex3_sh_lvl2[3]) | (cp4_016 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b_99_99 <= (~(cp4_000 & ex3_sh_lvl2[4]))
    ex3_sh16_r1_b_100_100 <= (~(cp4_000 & ex3_sh_lvl2[5]))
    ex3_sh16_r1_b_101_101 <= (~(cp4_000 & ex3_sh_lvl2[6]))
    ex3_sh16_r1_b_102_102 <= (~(cp4_000 & ex3_sh_lvl2[7]))
    ex3_sh16_r1_b_103_103 <= (~(cp4_000 & ex3_sh_lvl2[8]))
    ex3_sh16_r1_b_104_104 <= (~(cp4_000 & ex3_sh_lvl2[9]))
    ex3_sh16_r1_b_105_105 <= (~(cp4_000 & ex3_sh_lvl2[10]))
    ex3_sh16_r1_b_106_106 <= (~(cp4_000 & ex3_sh_lvl2[11]))
    ex3_sh16_r1_b_107_107 <= (~(cp4_000 & ex3_sh_lvl2[12]))
    ex3_sh16_r1_b_108_108 <= (~(cp4_000 & ex3_sh_lvl2[13]))
    ex3_sh16_r1_b_109_109 <= (~(cp4_000 & ex3_sh_lvl2[14]))
    ex3_sh16_r1_b_110_110 <= (~(cp4_000 & ex3_sh_lvl2[15]))
    ex3_sh16_r1_b_111_111 <= (~((cp4_240 & ex3_sh_lvl2[0]) | (cp4_000 & ex3_sh_lvl2[16])))
    ex3_sh16_r1_b_112_112 <= (~((cp4_240 & ex3_sh_lvl2[1]) | (cp4_000 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_113_113 <= (~((cp4_240 & ex3_sh_lvl2[2]) | (cp4_000 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_114_114 <= (~((cp4_240 & ex3_sh_lvl2[3]) | (cp4_000 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b_115_115 <= (~(cp3_240 & ex3_sh_lvl2[4]))
    ex3_sh16_r1_b_116_116 <= (~(cp3_240 & ex3_sh_lvl2[5]))
    ex3_sh16_r1_b_117_117 <= (~(cp3_240 & ex3_sh_lvl2[6]))
    ex3_sh16_r1_b_118_118 <= (~(cp3_240 & ex3_sh_lvl2[7]))
    ex3_sh16_r1_b_119_119 <= (~(cp3_240 & ex3_sh_lvl2[8]))
    ex3_sh16_r1_b_120_120 <= (~(cp3_240 & ex3_sh_lvl2[9]))
    ex3_sh16_r1_b_121_121 <= (~(cp3_240 & ex3_sh_lvl2[10]))
    ex3_sh16_r1_b_122_122 <= (~(cp3_240 & ex3_sh_lvl2[11]))
    ex3_sh16_r1_b_123_123 <= (~(cp3_240 & ex3_sh_lvl2[12]))
    ex3_sh16_r1_b_124_124 <= (~(cp3_240 & ex3_sh_lvl2[13]))
    ex3_sh16_r1_b_125_125 <= (~(cp3_240 & ex3_sh_lvl2[14]))
    ex3_sh16_r1_b_126_126 <= (~(cp3_240 & ex3_sh_lvl2[15]))
    ex3_sh16_r1_b_127_127 <= (~((cp3_224 & ex3_sh_lvl2[0]) | (cp3_240 & ex3_sh_lvl2[16])))
    ex3_sh16_r1_b_128_128 <= (~((cp3_224 & ex3_sh_lvl2[1]) | (cp3_240 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_129_129 <= (~((cp3_224 & ex3_sh_lvl2[2]) | (cp3_240 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_130_130 <= (~((cp3_224 & ex3_sh_lvl2[3]) | (cp3_240 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b_131_131 <= (~(cp2_224 & ex3_sh_lvl2[4]))
    ex3_sh16_r1_b_132_132 <= (~(cp2_224 & ex3_sh_lvl2[5]))
    ex3_sh16_r1_b_133_133 <= (~(cp2_224 & ex3_sh_lvl2[6]))
    ex3_sh16_r1_b_134_134 <= (~(cp2_224 & ex3_sh_lvl2[7]))
    ex3_sh16_r1_b_135_135 <= (~(cp2_224 & ex3_sh_lvl2[8]))
    ex3_sh16_r1_b_136_136 <= (~(cp2_224 & ex3_sh_lvl2[9]))
    ex3_sh16_r1_b_137_137 <= (~(cp2_224 & ex3_sh_lvl2[10]))
    ex3_sh16_r1_b_138_138 <= (~(cp2_224 & ex3_sh_lvl2[11]))
    ex3_sh16_r1_b_139_139 <= (~(cp2_224 & ex3_sh_lvl2[12]))
    ex3_sh16_r1_b_140_140 <= (~(cp2_224 & ex3_sh_lvl2[13]))
    ex3_sh16_r1_b_141_141 <= (~(cp2_224 & ex3_sh_lvl2[14]))
    ex3_sh16_r1_b_142_142 <= (~(cp2_224 & ex3_sh_lvl2[15]))
    ex3_sh16_r1_b_143_143 <= (~((cp2_208 & ex3_sh_lvl2[0]) | (cp2_224 & ex3_sh_lvl2[16])))
    ex3_sh16_r1_b_144_144 <= (~((cp2_208 & ex3_sh_lvl2[1]) | (cp2_224 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_145_145 <= (~((cp2_208 & ex3_sh_lvl2[2]) | (cp2_224 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_146_146 <= (~((cp2_208 & ex3_sh_lvl2[3]) | (cp2_224 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b_147_147 <= (~(cp1_208 & ex3_sh_lvl2[4]))
    ex3_sh16_r1_b_148_148 <= (~(cp1_208 & ex3_sh_lvl2[5]))
    ex3_sh16_r1_b_149_149 <= (~(cp1_208 & ex3_sh_lvl2[6]))
    ex3_sh16_r1_b_150_150 <= (~(cp1_208 & ex3_sh_lvl2[7]))
    ex3_sh16_r1_b_151_151 <= (~(cp1_208 & ex3_sh_lvl2[8]))
    ex3_sh16_r1_b_152_152 <= (~(cp1_208 & ex3_sh_lvl2[9]))
    ex3_sh16_r1_b_153_153 <= (~(cp1_208 & ex3_sh_lvl2[10]))
    ex3_sh16_r1_b_154_154 <= (~(cp1_208 & ex3_sh_lvl2[11]))
    ex3_sh16_r1_b_155_155 <= (~(cp1_208 & ex3_sh_lvl2[12]))
    ex3_sh16_r1_b_156_156 <= (~(cp1_208 & ex3_sh_lvl2[13]))
    ex3_sh16_r1_b_157_157 <= (~(cp1_208 & ex3_sh_lvl2[14]))
    ex3_sh16_r1_b_158_158 <= (~(cp1_208 & ex3_sh_lvl2[15]))
    ex3_sh16_r1_b_159_159 <= (~((cp1_192 & ex3_sh_lvl2[0]) | (cp1_208 & ex3_sh_lvl2[16])))
    ex3_sh16_r1_b_160_160 <= (~((cp1_192 & ex3_sh_lvl2[1]) | (cp1_208 & ex3_sh_lvl2[17])))
    ex3_sh16_r1_b_161_161 <= (~((cp1_192 & ex3_sh_lvl2[2]) | (cp1_208 & ex3_sh_lvl2[18])))
    ex3_sh16_r1_b_162_162 <= (~((cp1_192 & ex3_sh_lvl2[3]) | (cp1_208 & ex3_sh_lvl2[19])))
    ex3_sh16_r1_b <= cat(
      ex3_sh16_r1_b_162_162, ex3_sh16_r1_b_161_161, ex3_sh16_r1_b_160_160, ex3_sh16_r1_b_159_159,
      ex3_sh16_r1_b_158_158, ex3_sh16_r1_b_157_157, ex3_sh16_r1_b_156_156, ex3_sh16_r1_b_155_155,
      ex3_sh16_r1_b_154_154, ex3_sh16_r1_b_153_153, ex3_sh16_r1_b_152_152, ex3_sh16_r1_b_151_151,
      ex3_sh16_r1_b_150_150, ex3_sh16_r1_b_149_149, ex3_sh16_r1_b_148_148, ex3_sh16_r1_b_147_147,
      ex3_sh16_r1_b_146_146, ex3_sh16_r1_b_145_145, ex3_sh16_r1_b_144_144, ex3_sh16_r1_b_143_143,
      ex3_sh16_r1_b_142_142, ex3_sh16_r1_b_141_141, ex3_sh16_r1_b_140_140, ex3_sh16_r1_b_139_139,
      ex3_sh16_r1_b_138_138, ex3_sh16_r1_b_137_137, ex3_sh16_r1_b_136_136, ex3_sh16_r1_b_135_135,
      ex3_sh16_r1_b_134_134, ex3_sh16_r1_b_133_133, ex3_sh16_r1_b_132_132, ex3_sh16_r1_b_131_131,
      ex3_sh16_r1_b_130_130, ex3_sh16_r1_b_129_129, ex3_sh16_r1_b_128_128, ex3_sh16_r1_b_127_127,
      ex3_sh16_r1_b_126_126, ex3_sh16_r1_b_125_125, ex3_sh16_r1_b_124_124, ex3_sh16_r1_b_123_123,
      ex3_sh16_r1_b_122_122, ex3_sh16_r1_b_121_121, ex3_sh16_r1_b_120_120, ex3_sh16_r1_b_119_119,
      ex3_sh16_r1_b_118_118, ex3_sh16_r1_b_117_117, ex3_sh16_r1_b_116_116, ex3_sh16_r1_b_115_115,
      ex3_sh16_r1_b_114_114, ex3_sh16_r1_b_113_113, ex3_sh16_r1_b_112_112, ex3_sh16_r1_b_111_111,
      ex3_sh16_r1_b_110_110, ex3_sh16_r1_b_109_109, ex3_sh16_r1_b_108_108, ex3_sh16_r1_b_107_107,
      ex3_sh16_r1_b_106_106, ex3_sh16_r1_b_105_105, ex3_sh16_r1_b_104_104, ex3_sh16_r1_b_103_103,
      ex3_sh16_r1_b_102_102, ex3_sh16_r1_b_101_101, ex3_sh16_r1_b_100_100, ex3_sh16_r1_b_99_99,
      ex3_sh16_r1_b_98_98, ex3_sh16_r1_b_97_97, ex3_sh16_r1_b_96_96, ex3_sh16_r1_b_95_95,
      ex3_sh16_r1_b_94_94, ex3_sh16_r1_b_93_93, ex3_sh16_r1_b_92_92, ex3_sh16_r1_b_91_91,
      ex3_sh16_r1_b_90_90, ex3_sh16_r1_b_89_89, ex3_sh16_r1_b_88_88, ex3_sh16_r1_b_87_87,
      ex3_sh16_r1_b_86_86, ex3_sh16_r1_b_85_85, ex3_sh16_r1_b_84_84, ex3_sh16_r1_b_83_83,
      ex3_sh16_r1_b_82_82, ex3_sh16_r1_b_81_81, ex3_sh16_r1_b_80_80, ex3_sh16_r1_b_79_79,
      ex3_sh16_r1_b_78_78, ex3_sh16_r1_b_77_77, ex3_sh16_r1_b_76_76, ex3_sh16_r1_b_75_75,
      ex3_sh16_r1_b_74_74, ex3_sh16_r1_b_73_73, ex3_sh16_r1_b_72_72, ex3_sh16_r1_b_71_71,
      ex3_sh16_r1_b_70_70, ex3_sh16_r1_b_69_69, ex3_sh16_r1_b_68_68, ex3_sh16_r1_b_67_67,
      ex3_sh16_r1_b_66_66, ex3_sh16_r1_b_65_65, ex3_sh16_r1_b_64_64, ex3_sh16_r1_b_63_63,
      ex3_sh16_r1_b_62_62, ex3_sh16_r1_b_61_61, ex3_sh16_r1_b_60_60, ex3_sh16_r1_b_59_59,
      ex3_sh16_r1_b_58_58, ex3_sh16_r1_b_57_57, ex3_sh16_r1_b_56_56, ex3_sh16_r1_b_55_55,
      ex3_sh16_r1_b_54_54, ex3_sh16_r1_b_53_53, ex3_sh16_r1_b_52_52, ex3_sh16_r1_b_51_51,
      ex3_sh16_r1_b_50_50, ex3_sh16_r1_b_49_49, ex3_sh16_r1_b_48_48, ex3_sh16_r1_b_47_47,
      ex3_sh16_r1_b_46_46, ex3_sh16_r1_b_45_45, ex3_sh16_r1_b_44_44, ex3_sh16_r1_b_43_43,
      ex3_sh16_r1_b_42_42, ex3_sh16_r1_b_41_41, ex3_sh16_r1_b_40_40, ex3_sh16_r1_b_39_39,
      ex3_sh16_r1_b_38_38, ex3_sh16_r1_b_37_37, ex3_sh16_r1_b_36_36, ex3_sh16_r1_b_35_35,
      ex3_sh16_r1_b_34_34, ex3_sh16_r1_b_33_33, ex3_sh16_r1_b_32_32, ex3_sh16_r1_b_31_31,
      ex3_sh16_r1_b_30_30, ex3_sh16_r1_b_29_29, ex3_sh16_r1_b_28_28, ex3_sh16_r1_b_27_27,
      ex3_sh16_r1_b_26_26, ex3_sh16_r1_b_25_25, ex3_sh16_r1_b_24_24, ex3_sh16_r1_b_23_23,
      ex3_sh16_r1_b_22_22, ex3_sh16_r1_b_21_21, ex3_sh16_r1_b_20_20, ex3_sh16_r1_b_19_19,
      ex3_sh16_r1_b_18_18, ex3_sh16_r1_b_17_17, ex3_sh16_r1_b_16_16, ex3_sh16_r1_b_15_15,
      ex3_sh16_r1_b_14_14, ex3_sh16_r1_b_13_13, ex3_sh16_r1_b_12_12, ex3_sh16_r1_b_11_11,
      ex3_sh16_r1_b_10_10, ex3_sh16_r1_b_9_9, ex3_sh16_r1_b_8_8, ex3_sh16_r1_b_7_7, ex3_sh16_r1_b_6_6,
      ex3_sh16_r1_b_5_5, ex3_sh16_r1_b_4_4, ex3_sh16_r1_b_3_3, ex3_sh16_r1_b_2_2, ex3_sh16_r1_b_1_1,
      ex3_sh16_r1_b_0_0
    )
    ex3_sh16_r2_b_0_0 <= (~((cp3_128 & ex3_sh_lvl2[33]) | (cp2_144 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_1_1 <= (~((cp3_128 & ex3_sh_lvl2[34]) | (cp2_144 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_2_2 <= (~((cp3_128 & ex3_sh_lvl2[35]) | (cp2_144 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b_3_3 <= (~((cp3_112 & ex3_sh_lvl2[20]) | (cp2_128 & ex3_sh_lvl2[36])))
    ex3_sh16_r2_b_4_4 <= (~((cp3_112 & ex3_sh_lvl2[21]) | (cp2_128 & ex3_sh_lvl2[37])))
    ex3_sh16_r2_b_5_5 <= (~((cp3_112 & ex3_sh_lvl2[22]) | (cp2_128 & ex3_sh_lvl2[38])))
    ex3_sh16_r2_b_6_6 <= (~((cp3_112 & ex3_sh_lvl2[23]) | (cp2_128 & ex3_sh_lvl2[39])))
    ex3_sh16_r2_b_7_7 <= (~((cp3_112 & ex3_sh_lvl2[24]) | (cp2_128 & ex3_sh_lvl2[40])))
    ex3_sh16_r2_b_8_8 <= (~((cp3_112 & ex3_sh_lvl2[25]) | (cp2_128 & ex3_sh_lvl2[41])))
    ex3_sh16_r2_b_9_9 <= (~((cp3_112 & ex3_sh_lvl2[26]) | (cp2_128 & ex3_sh_lvl2[42])))
    ex3_sh16_r2_b_10_10 <= (~((cp3_112 & ex3_sh_lvl2[27]) | (cp2_128 & ex3_sh_lvl2[43])))
    ex3_sh16_r2_b_11_11 <= (~((cp3_112 & ex3_sh_lvl2[28]) | (cp2_128 & ex3_sh_lvl2[44])))
    ex3_sh16_r2_b_12_12 <= (~((cp3_112 & ex3_sh_lvl2[29]) | (cp2_128 & ex3_sh_lvl2[45])))
    ex3_sh16_r2_b_13_13 <= (~((cp3_112 & ex3_sh_lvl2[30]) | (cp2_128 & ex3_sh_lvl2[46])))
    ex3_sh16_r2_b_14_14 <= (~((cp3_112 & ex3_sh_lvl2[31]) | (cp2_128 & ex3_sh_lvl2[47])))
    ex3_sh16_r2_b_15_15 <= (~((cp3_112 & ex3_sh_lvl2[32]) | (cp2_128 & ex3_sh_lvl2[48])))
    ex3_sh16_r2_b_16_16 <= (~((cp3_112 & ex3_sh_lvl2[33]) | (cp2_128 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_17_17 <= (~((cp3_112 & ex3_sh_lvl2[34]) | (cp2_128 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_18_18 <= (~((cp3_112 & ex3_sh_lvl2[35]) | (cp2_128 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b_19_19 <= (~((cp3_096 & ex3_sh_lvl2[20]) | (cp2_112 & ex3_sh_lvl2[36])))
    ex3_sh16_r2_b_20_20 <= (~((cp3_096 & ex3_sh_lvl2[21]) | (cp2_112 & ex3_sh_lvl2[37])))
    ex3_sh16_r2_b_21_21 <= (~((cp3_096 & ex3_sh_lvl2[22]) | (cp2_112 & ex3_sh_lvl2[38])))
    ex3_sh16_r2_b_22_22 <= (~((cp3_096 & ex3_sh_lvl2[23]) | (cp2_112 & ex3_sh_lvl2[39])))
    ex3_sh16_r2_b_23_23 <= (~((cp3_096 & ex3_sh_lvl2[24]) | (cp2_112 & ex3_sh_lvl2[40])))
    ex3_sh16_r2_b_24_24 <= (~((cp3_096 & ex3_sh_lvl2[25]) | (cp2_112 & ex3_sh_lvl2[41])))
    ex3_sh16_r2_b_25_25 <= (~((cp3_096 & ex3_sh_lvl2[26]) | (cp2_112 & ex3_sh_lvl2[42])))
    ex3_sh16_r2_b_26_26 <= (~((cp3_096 & ex3_sh_lvl2[27]) | (cp2_112 & ex3_sh_lvl2[43])))
    ex3_sh16_r2_b_27_27 <= (~((cp3_096 & ex3_sh_lvl2[28]) | (cp2_112 & ex3_sh_lvl2[44])))
    ex3_sh16_r2_b_28_28 <= (~((cp3_096 & ex3_sh_lvl2[29]) | (cp2_112 & ex3_sh_lvl2[45])))
    ex3_sh16_r2_b_29_29 <= (~((cp3_096 & ex3_sh_lvl2[30]) | (cp2_112 & ex3_sh_lvl2[46])))
    ex3_sh16_r2_b_30_30 <= (~((cp3_096 & ex3_sh_lvl2[31]) | (cp2_112 & ex3_sh_lvl2[47])))
    ex3_sh16_r2_b_31_31 <= (~((cp3_096 & ex3_sh_lvl2[32]) | (cp2_112 & ex3_sh_lvl2[48])))
    ex3_sh16_r2_b_32_32 <= (~((cp3_096 & ex3_sh_lvl2[33]) | (cp2_112 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_33_33 <= (~((cp3_096 & ex3_sh_lvl2[34]) | (cp2_112 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_34_34 <= (~((cp3_096 & ex3_sh_lvl2[35]) | (cp2_112 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b_35_35 <= (~((cp3_080 & ex3_sh_lvl2[20]) | (cp2_096 & ex3_sh_lvl2[36])))
    ex3_sh16_r2_b_36_36 <= (~((cp3_080 & ex3_sh_lvl2[21]) | (cp2_096 & ex3_sh_lvl2[37])))
    ex3_sh16_r2_b_37_37 <= (~((cp3_080 & ex3_sh_lvl2[22]) | (cp2_096 & ex3_sh_lvl2[38])))
    ex3_sh16_r2_b_38_38 <= (~((cp3_080 & ex3_sh_lvl2[23]) | (cp2_096 & ex3_sh_lvl2[39])))
    ex3_sh16_r2_b_39_39 <= (~((cp3_080 & ex3_sh_lvl2[24]) | (cp2_096 & ex3_sh_lvl2[40])))
    ex3_sh16_r2_b_40_40 <= (~((cp3_080 & ex3_sh_lvl2[25]) | (cp2_096 & ex3_sh_lvl2[41])))
    ex3_sh16_r2_b_41_41 <= (~((cp3_080 & ex3_sh_lvl2[26]) | (cp2_096 & ex3_sh_lvl2[42])))
    ex3_sh16_r2_b_42_42 <= (~((cp3_080 & ex3_sh_lvl2[27]) | (cp2_096 & ex3_sh_lvl2[43])))
    ex3_sh16_r2_b_43_43 <= (~((cp3_080 & ex3_sh_lvl2[28]) | (cp2_096 & ex3_sh_lvl2[44])))
    ex3_sh16_r2_b_44_44 <= (~((cp3_080 & ex3_sh_lvl2[29]) | (cp2_096 & ex3_sh_lvl2[45])))
    ex3_sh16_r2_b_45_45 <= (~((cp3_080 & ex3_sh_lvl2[30]) | (cp2_096 & ex3_sh_lvl2[46])))
    ex3_sh16_r2_b_46_46 <= (~((cp3_080 & ex3_sh_lvl2[31]) | (cp2_096 & ex3_sh_lvl2[47])))
    ex3_sh16_r2_b_47_47 <= (~((cp3_080 & ex3_sh_lvl2[32]) | (cp2_096 & ex3_sh_lvl2[48])))
    ex3_sh16_r2_b_48_48 <= (~((cp3_080 & ex3_sh_lvl2[33]) | (cp2_096 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_49_49 <= (~((cp3_080 & ex3_sh_lvl2[34]) | (cp2_096 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_50_50 <= (~((cp3_080 & ex3_sh_lvl2[35]) | (cp2_096 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b_51_51 <= (~((cp3_064 & ex3_sh_lvl2[20]) | (cp2_080 & ex3_sh_lvl2[36])))
    ex3_sh16_r2_b_52_52 <= (~((cp3_064 & ex3_sh_lvl2[21]) | (cp2_080 & ex3_sh_lvl2[37])))
    ex3_sh16_r2_b_53_53 <= (~((cp3_064 & ex3_sh_lvl2[22]) | (cp2_080 & ex3_sh_lvl2[38])))
    ex3_sh16_r2_b_54_54 <= (~((cp3_064 & ex3_sh_lvl2[23]) | (cp2_080 & ex3_sh_lvl2[39])))
    ex3_sh16_r2_b_55_55 <= (~((cp3_064 & ex3_sh_lvl2[24]) | (cp2_080 & ex3_sh_lvl2[40])))
    ex3_sh16_r2_b_56_56 <= (~((cp3_064 & ex3_sh_lvl2[25]) | (cp2_080 & ex3_sh_lvl2[41])))
    ex3_sh16_r2_b_57_57 <= (~((cp3_064 & ex3_sh_lvl2[26]) | (cp2_080 & ex3_sh_lvl2[42])))
    ex3_sh16_r2_b_58_58 <= (~((cp3_064 & ex3_sh_lvl2[27]) | (cp2_080 & ex3_sh_lvl2[43])))
    ex3_sh16_r2_b_59_59 <= (~((cp3_064 & ex3_sh_lvl2[28]) | (cp2_080 & ex3_sh_lvl2[44])))
    ex3_sh16_r2_b_60_60 <= (~((cp3_064 & ex3_sh_lvl2[29]) | (cp2_080 & ex3_sh_lvl2[45])))
    ex3_sh16_r2_b_61_61 <= (~((cp3_064 & ex3_sh_lvl2[30]) | (cp2_080 & ex3_sh_lvl2[46])))
    ex3_sh16_r2_b_62_62 <= (~((cp3_064 & ex3_sh_lvl2[31]) | (cp2_080 & ex3_sh_lvl2[47])))
    ex3_sh16_r2_b_63_63 <= (~((cp3_064 & ex3_sh_lvl2[32]) | (cp2_080 & ex3_sh_lvl2[48])))
    ex3_sh16_r2_b_64_64 <= (~((cp3_064 & ex3_sh_lvl2[33]) | (cp2_080 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_65_65 <= (~((cp3_064 & ex3_sh_lvl2[34]) | (cp2_080 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_66_66 <= (~((cp3_064 & ex3_sh_lvl2[35]) | (cp2_080 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b_67_67 <= (~((cp3_048 & ex3_sh_lvl2[20]) | (cp2_064 & ex3_sh_lvl2[36])))
    ex3_sh16_r2_b_68_68 <= (~((cp3_048 & ex3_sh_lvl2[21]) | (cp2_064 & ex3_sh_lvl2[37])))
    ex3_sh16_r2_b_69_69 <= (~((cp3_048 & ex3_sh_lvl2[22]) | (cp2_064 & ex3_sh_lvl2[38])))
    ex3_sh16_r2_b_70_70 <= (~((cp3_048 & ex3_sh_lvl2[23]) | (cp2_064 & ex3_sh_lvl2[39])))
    ex3_sh16_r2_b_71_71 <= (~((cp3_048 & ex3_sh_lvl2[24]) | (cp2_064 & ex3_sh_lvl2[40])))
    ex3_sh16_r2_b_72_72 <= (~((cp3_048 & ex3_sh_lvl2[25]) | (cp2_064 & ex3_sh_lvl2[41])))
    ex3_sh16_r2_b_73_73 <= (~((cp3_048 & ex3_sh_lvl2[26]) | (cp2_064 & ex3_sh_lvl2[42])))
    ex3_sh16_r2_b_74_74 <= (~((cp3_048 & ex3_sh_lvl2[27]) | (cp2_064 & ex3_sh_lvl2[43])))
    ex3_sh16_r2_b_75_75 <= (~((cp3_048 & ex3_sh_lvl2[28]) | (cp2_064 & ex3_sh_lvl2[44])))
    ex3_sh16_r2_b_76_76 <= (~((cp3_048 & ex3_sh_lvl2[29]) | (cp2_064 & ex3_sh_lvl2[45])))
    ex3_sh16_r2_b_77_77 <= (~((cp3_048 & ex3_sh_lvl2[30]) | (cp2_064 & ex3_sh_lvl2[46])))
    ex3_sh16_r2_b_78_78 <= (~((cp3_048 & ex3_sh_lvl2[31]) | (cp2_064 & ex3_sh_lvl2[47])))
    ex3_sh16_r2_b_79_79 <= (~((cp3_048 & ex3_sh_lvl2[32]) | (cp2_064 & ex3_sh_lvl2[48])))
    ex3_sh16_r2_b_80_80 <= (~((cp3_048 & ex3_sh_lvl2[33]) | (cp2_064 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_81_81 <= (~((cp3_048 & ex3_sh_lvl2[34]) | (cp2_064 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_82_82 <= (~((cp3_048 & ex3_sh_lvl2[35]) | (cp2_064 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b_83_83 <= (~((cp3_032 & ex3_sh_lvl2[20]) | (cp2_048 & ex3_sh_lvl2[36])))
    ex3_sh16_r2_b_84_84 <= (~((cp3_032 & ex3_sh_lvl2[21]) | (cp2_048 & ex3_sh_lvl2[37])))
    ex3_sh16_r2_b_85_85 <= (~((cp3_032 & ex3_sh_lvl2[22]) | (cp2_048 & ex3_sh_lvl2[38])))
    ex3_sh16_r2_b_86_86 <= (~((cp3_032 & ex3_sh_lvl2[23]) | (cp2_048 & ex3_sh_lvl2[39])))
    ex3_sh16_r2_b_87_87 <= (~((cp3_032 & ex3_sh_lvl2[24]) | (cp2_048 & ex3_sh_lvl2[40])))
    ex3_sh16_r2_b_88_88 <= (~((cp3_032 & ex3_sh_lvl2[25]) | (cp2_048 & ex3_sh_lvl2[41])))
    ex3_sh16_r2_b_89_89 <= (~((cp3_032 & ex3_sh_lvl2[26]) | (cp2_048 & ex3_sh_lvl2[42])))
    ex3_sh16_r2_b_90_90 <= (~((cp3_032 & ex3_sh_lvl2[27]) | (cp2_048 & ex3_sh_lvl2[43])))
    ex3_sh16_r2_b_91_91 <= (~((cp3_032 & ex3_sh_lvl2[28]) | (cp2_048 & ex3_sh_lvl2[44])))
    ex3_sh16_r2_b_92_92 <= (~((cp3_032 & ex3_sh_lvl2[29]) | (cp2_048 & ex3_sh_lvl2[45])))
    ex3_sh16_r2_b_93_93 <= (~((cp3_032 & ex3_sh_lvl2[30]) | (cp2_048 & ex3_sh_lvl2[46])))
    ex3_sh16_r2_b_94_94 <= (~((cp3_032 & ex3_sh_lvl2[31]) | (cp2_048 & ex3_sh_lvl2[47])))
    ex3_sh16_r2_b_95_95 <= (~((cp3_032 & ex3_sh_lvl2[32]) | (cp2_048 & ex3_sh_lvl2[48])))
    ex3_sh16_r2_b_96_96 <= (~((cp3_032 & ex3_sh_lvl2[33]) | (cp2_048 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_97_97 <= (~((cp3_032 & ex3_sh_lvl2[34]) | (cp2_048 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_98_98 <= (~((cp3_032 & ex3_sh_lvl2[35]) | (cp2_048 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b_99_99 <= (~((cp3_016 & ex3_sh_lvl2[20]) | (cp2_032 & ex3_sh_lvl2[36])))
    ex3_sh16_r2_b_100_100 <= (~((cp3_016 & ex3_sh_lvl2[21]) | (cp2_032 & ex3_sh_lvl2[37])))
    ex3_sh16_r2_b_101_101 <= (~((cp3_016 & ex3_sh_lvl2[22]) | (cp2_032 & ex3_sh_lvl2[38])))
    ex3_sh16_r2_b_102_102 <= (~((cp3_016 & ex3_sh_lvl2[23]) | (cp2_032 & ex3_sh_lvl2[39])))
    ex3_sh16_r2_b_103_103 <= (~((cp3_016 & ex3_sh_lvl2[24]) | (cp2_032 & ex3_sh_lvl2[40])))
    ex3_sh16_r2_b_104_104 <= (~((cp3_016 & ex3_sh_lvl2[25]) | (cp2_032 & ex3_sh_lvl2[41])))
    ex3_sh16_r2_b_105_105 <= (~((cp3_016 & ex3_sh_lvl2[26]) | (cp2_032 & ex3_sh_lvl2[42])))
    ex3_sh16_r2_b_106_106 <= (~((cp3_016 & ex3_sh_lvl2[27]) | (cp2_032 & ex3_sh_lvl2[43])))
    ex3_sh16_r2_b_107_107 <= (~((cp3_016 & ex3_sh_lvl2[28]) | (cp2_032 & ex3_sh_lvl2[44])))
    ex3_sh16_r2_b_108_108 <= (~((cp3_016 & ex3_sh_lvl2[29]) | (cp2_032 & ex3_sh_lvl2[45])))
    ex3_sh16_r2_b_109_109 <= (~((cp3_016 & ex3_sh_lvl2[30]) | (cp2_032 & ex3_sh_lvl2[46])))
    ex3_sh16_r2_b_110_110 <= (~((cp3_016 & ex3_sh_lvl2[31]) | (cp2_032 & ex3_sh_lvl2[47])))
    ex3_sh16_r2_b_111_111 <= (~((cp3_016 & ex3_sh_lvl2[32]) | (cp2_032 & ex3_sh_lvl2[48])))
    ex3_sh16_r2_b_112_112 <= (~((cp3_016 & ex3_sh_lvl2[33]) | (cp2_032 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_113_113 <= (~((cp3_016 & ex3_sh_lvl2[34]) | (cp2_032 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_114_114 <= (~((cp3_016 & ex3_sh_lvl2[35]) | (cp2_032 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b_115_115 <= (~((cp3_000 & ex3_sh_lvl2[20]) | (cp2_016 & ex3_sh_lvl2[36])))
    ex3_sh16_r2_b_116_116 <= (~((cp3_000 & ex3_sh_lvl2[21]) | (cp2_016 & ex3_sh_lvl2[37])))
    ex3_sh16_r2_b_117_117 <= (~((cp3_000 & ex3_sh_lvl2[22]) | (cp2_016 & ex3_sh_lvl2[38])))
    ex3_sh16_r2_b_118_118 <= (~((cp3_000 & ex3_sh_lvl2[23]) | (cp2_016 & ex3_sh_lvl2[39])))
    ex3_sh16_r2_b_119_119 <= (~((cp3_000 & ex3_sh_lvl2[24]) | (cp2_016 & ex3_sh_lvl2[40])))
    ex3_sh16_r2_b_120_120 <= (~((cp3_000 & ex3_sh_lvl2[25]) | (cp2_016 & ex3_sh_lvl2[41])))
    ex3_sh16_r2_b_121_121 <= (~((cp3_000 & ex3_sh_lvl2[26]) | (cp2_016 & ex3_sh_lvl2[42])))
    ex3_sh16_r2_b_122_122 <= (~((cp3_000 & ex3_sh_lvl2[27]) | (cp2_016 & ex3_sh_lvl2[43])))
    ex3_sh16_r2_b_123_123 <= (~((cp3_000 & ex3_sh_lvl2[28]) | (cp2_016 & ex3_sh_lvl2[44])))
    ex3_sh16_r2_b_124_124 <= (~((cp3_000 & ex3_sh_lvl2[29]) | (cp2_016 & ex3_sh_lvl2[45])))
    ex3_sh16_r2_b_125_125 <= (~((cp3_000 & ex3_sh_lvl2[30]) | (cp2_016 & ex3_sh_lvl2[46])))
    ex3_sh16_r2_b_126_126 <= (~((cp3_000 & ex3_sh_lvl2[31]) | (cp2_016 & ex3_sh_lvl2[47])))
    ex3_sh16_r2_b_127_127 <= (~((cp3_000 & ex3_sh_lvl2[32]) | (cp2_016 & ex3_sh_lvl2[48])))
    ex3_sh16_r2_b_128_128 <= (~((cp3_000 & ex3_sh_lvl2[33]) | (cp2_016 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_129_129 <= (~((cp3_000 & ex3_sh_lvl2[34]) | (cp2_016 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_130_130 <= (~((cp3_000 & ex3_sh_lvl2[35]) | (cp2_016 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b_131_131 <= (~((cp2_240 & ex3_sh_lvl2[20]) | (cp2_000 & ex3_sh_lvl2[36])))
    ex3_sh16_r2_b_132_132 <= (~((cp2_240 & ex3_sh_lvl2[21]) | (cp2_000 & ex3_sh_lvl2[37])))
    ex3_sh16_r2_b_133_133 <= (~((cp2_240 & ex3_sh_lvl2[22]) | (cp2_000 & ex3_sh_lvl2[38])))
    ex3_sh16_r2_b_134_134 <= (~((cp2_240 & ex3_sh_lvl2[23]) | (cp2_000 & ex3_sh_lvl2[39])))
    ex3_sh16_r2_b_135_135 <= (~((cp2_240 & ex3_sh_lvl2[24]) | (cp2_000 & ex3_sh_lvl2[40])))
    ex3_sh16_r2_b_136_136 <= (~((cp2_240 & ex3_sh_lvl2[25]) | (cp2_000 & ex3_sh_lvl2[41])))
    ex3_sh16_r2_b_137_137 <= (~((cp2_240 & ex3_sh_lvl2[26]) | (cp2_000 & ex3_sh_lvl2[42])))
    ex3_sh16_r2_b_138_138 <= (~((cp2_240 & ex3_sh_lvl2[27]) | (cp2_000 & ex3_sh_lvl2[43])))
    ex3_sh16_r2_b_139_139 <= (~((cp2_240 & ex3_sh_lvl2[28]) | (cp2_000 & ex3_sh_lvl2[44])))
    ex3_sh16_r2_b_140_140 <= (~((cp2_240 & ex3_sh_lvl2[29]) | (cp2_000 & ex3_sh_lvl2[45])))
    ex3_sh16_r2_b_141_141 <= (~((cp2_240 & ex3_sh_lvl2[30]) | (cp2_000 & ex3_sh_lvl2[46])))
    ex3_sh16_r2_b_142_142 <= (~((cp2_240 & ex3_sh_lvl2[31]) | (cp2_000 & ex3_sh_lvl2[47])))
    ex3_sh16_r2_b_143_143 <= (~((cp2_240 & ex3_sh_lvl2[32]) | (cp2_000 & ex3_sh_lvl2[48])))
    ex3_sh16_r2_b_144_144 <= (~((cp2_240 & ex3_sh_lvl2[33]) | (cp2_000 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_145_145 <= (~((cp2_240 & ex3_sh_lvl2[34]) | (cp2_000 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_146_146 <= (~((cp2_240 & ex3_sh_lvl2[35]) | (cp2_000 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b_147_147 <= (~((cp1_224 & ex3_sh_lvl2[20]) | (cp1_240 & ex3_sh_lvl2[36])))
    ex3_sh16_r2_b_148_148 <= (~((cp1_224 & ex3_sh_lvl2[21]) | (cp1_240 & ex3_sh_lvl2[37])))
    ex3_sh16_r2_b_149_149 <= (~((cp1_224 & ex3_sh_lvl2[22]) | (cp1_240 & ex3_sh_lvl2[38])))
    ex3_sh16_r2_b_150_150 <= (~((cp1_224 & ex3_sh_lvl2[23]) | (cp1_240 & ex3_sh_lvl2[39])))
    ex3_sh16_r2_b_151_151 <= (~((cp1_224 & ex3_sh_lvl2[24]) | (cp1_240 & ex3_sh_lvl2[40])))
    ex3_sh16_r2_b_152_152 <= (~((cp1_224 & ex3_sh_lvl2[25]) | (cp1_240 & ex3_sh_lvl2[41])))
    ex3_sh16_r2_b_153_153 <= (~((cp1_224 & ex3_sh_lvl2[26]) | (cp1_240 & ex3_sh_lvl2[42])))
    ex3_sh16_r2_b_154_154 <= (~((cp1_224 & ex3_sh_lvl2[27]) | (cp1_240 & ex3_sh_lvl2[43])))
    ex3_sh16_r2_b_155_155 <= (~((cp1_224 & ex3_sh_lvl2[28]) | (cp1_240 & ex3_sh_lvl2[44])))
    ex3_sh16_r2_b_156_156 <= (~((cp1_224 & ex3_sh_lvl2[29]) | (cp1_240 & ex3_sh_lvl2[45])))
    ex3_sh16_r2_b_157_157 <= (~((cp1_224 & ex3_sh_lvl2[30]) | (cp1_240 & ex3_sh_lvl2[46])))
    ex3_sh16_r2_b_158_158 <= (~((cp1_224 & ex3_sh_lvl2[31]) | (cp1_240 & ex3_sh_lvl2[47])))
    ex3_sh16_r2_b_159_159 <= (~((cp1_224 & ex3_sh_lvl2[32]) | (cp1_240 & ex3_sh_lvl2[48])))
    ex3_sh16_r2_b_160_160 <= (~((cp1_224 & ex3_sh_lvl2[33]) | (cp1_240 & ex3_sh_lvl2[49])))
    ex3_sh16_r2_b_161_161 <= (~((cp1_224 & ex3_sh_lvl2[34]) | (cp1_240 & ex3_sh_lvl2[50])))
    ex3_sh16_r2_b_162_162 <= (~((cp1_224 & ex3_sh_lvl2[35]) | (cp1_240 & ex3_sh_lvl2[51])))
    ex3_sh16_r2_b <= cat(
      ex3_sh16_r2_b_162_162, ex3_sh16_r2_b_161_161, ex3_sh16_r2_b_160_160, ex3_sh16_r2_b_159_159,
      ex3_sh16_r2_b_158_158, ex3_sh16_r2_b_157_157, ex3_sh16_r2_b_156_156, ex3_sh16_r2_b_155_155,
      ex3_sh16_r2_b_154_154, ex3_sh16_r2_b_153_153, ex3_sh16_r2_b_152_152, ex3_sh16_r2_b_151_151,
      ex3_sh16_r2_b_150_150, ex3_sh16_r2_b_149_149, ex3_sh16_r2_b_148_148, ex3_sh16_r2_b_147_147,
      ex3_sh16_r2_b_146_146, ex3_sh16_r2_b_145_145, ex3_sh16_r2_b_144_144, ex3_sh16_r2_b_143_143,
      ex3_sh16_r2_b_142_142, ex3_sh16_r2_b_141_141, ex3_sh16_r2_b_140_140, ex3_sh16_r2_b_139_139,
      ex3_sh16_r2_b_138_138, ex3_sh16_r2_b_137_137, ex3_sh16_r2_b_136_136, ex3_sh16_r2_b_135_135,
      ex3_sh16_r2_b_134_134, ex3_sh16_r2_b_133_133, ex3_sh16_r2_b_132_132, ex3_sh16_r2_b_131_131,
      ex3_sh16_r2_b_130_130, ex3_sh16_r2_b_129_129, ex3_sh16_r2_b_128_128, ex3_sh16_r2_b_127_127,
      ex3_sh16_r2_b_126_126, ex3_sh16_r2_b_125_125, ex3_sh16_r2_b_124_124, ex3_sh16_r2_b_123_123,
      ex3_sh16_r2_b_122_122, ex3_sh16_r2_b_121_121, ex3_sh16_r2_b_120_120, ex3_sh16_r2_b_119_119,
      ex3_sh16_r2_b_118_118, ex3_sh16_r2_b_117_117, ex3_sh16_r2_b_116_116, ex3_sh16_r2_b_115_115,
      ex3_sh16_r2_b_114_114, ex3_sh16_r2_b_113_113, ex3_sh16_r2_b_112_112, ex3_sh16_r2_b_111_111,
      ex3_sh16_r2_b_110_110, ex3_sh16_r2_b_109_109, ex3_sh16_r2_b_108_108, ex3_sh16_r2_b_107_107,
      ex3_sh16_r2_b_106_106, ex3_sh16_r2_b_105_105, ex3_sh16_r2_b_104_104, ex3_sh16_r2_b_103_103,
      ex3_sh16_r2_b_102_102, ex3_sh16_r2_b_101_101, ex3_sh16_r2_b_100_100, ex3_sh16_r2_b_99_99,
      ex3_sh16_r2_b_98_98, ex3_sh16_r2_b_97_97, ex3_sh16_r2_b_96_96, ex3_sh16_r2_b_95_95,
      ex3_sh16_r2_b_94_94, ex3_sh16_r2_b_93_93, ex3_sh16_r2_b_92_92, ex3_sh16_r2_b_91_91,
      ex3_sh16_r2_b_90_90, ex3_sh16_r2_b_89_89, ex3_sh16_r2_b_88_88, ex3_sh16_r2_b_87_87,
      ex3_sh16_r2_b_86_86, ex3_sh16_r2_b_85_85, ex3_sh16_r2_b_84_84, ex3_sh16_r2_b_83_83,
      ex3_sh16_r2_b_82_82, ex3_sh16_r2_b_81_81, ex3_sh16_r2_b_80_80, ex3_sh16_r2_b_79_79,
      ex3_sh16_r2_b_78_78, ex3_sh16_r2_b_77_77, ex3_sh16_r2_b_76_76, ex3_sh16_r2_b_75_75,
      ex3_sh16_r2_b_74_74, ex3_sh16_r2_b_73_73, ex3_sh16_r2_b_72_72, ex3_sh16_r2_b_71_71,
      ex3_sh16_r2_b_70_70, ex3_sh16_r2_b_69_69, ex3_sh16_r2_b_68_68, ex3_sh16_r2_b_67_67,
      ex3_sh16_r2_b_66_66, ex3_sh16_r2_b_65_65, ex3_sh16_r2_b_64_64, ex3_sh16_r2_b_63_63,
      ex3_sh16_r2_b_62_62, ex3_sh16_r2_b_61_61, ex3_sh16_r2_b_60_60, ex3_sh16_r2_b_59_59,
      ex3_sh16_r2_b_58_58, ex3_sh16_r2_b_57_57, ex3_sh16_r2_b_56_56, ex3_sh16_r2_b_55_55,
      ex3_sh16_r2_b_54_54, ex3_sh16_r2_b_53_53, ex3_sh16_r2_b_52_52, ex3_sh16_r2_b_51_51,
      ex3_sh16_r2_b_50_50, ex3_sh16_r2_b_49_49, ex3_sh16_r2_b_48_48, ex3_sh16_r2_b_47_47,
      ex3_sh16_r2_b_46_46, ex3_sh16_r2_b_45_45, ex3_sh16_r2_b_44_44, ex3_sh16_r2_b_43_43,
      ex3_sh16_r2_b_42_42, ex3_sh16_r2_b_41_41, ex3_sh16_r2_b_40_40, ex3_sh16_r2_b_39_39,
      ex3_sh16_r2_b_38_38, ex3_sh16_r2_b_37_37, ex3_sh16_r2_b_36_36, ex3_sh16_r2_b_35_35,
      ex3_sh16_r2_b_34_34, ex3_sh16_r2_b_33_33, ex3_sh16_r2_b_32_32, ex3_sh16_r2_b_31_31,
      ex3_sh16_r2_b_30_30, ex3_sh16_r2_b_29_29, ex3_sh16_r2_b_28_28, ex3_sh16_r2_b_27_27,
      ex3_sh16_r2_b_26_26, ex3_sh16_r2_b_25_25, ex3_sh16_r2_b_24_24, ex3_sh16_r2_b_23_23,
      ex3_sh16_r2_b_22_22, ex3_sh16_r2_b_21_21, ex3_sh16_r2_b_20_20, ex3_sh16_r2_b_19_19,
      ex3_sh16_r2_b_18_18, ex3_sh16_r2_b_17_17, ex3_sh16_r2_b_16_16, ex3_sh16_r2_b_15_15,
      ex3_sh16_r2_b_14_14, ex3_sh16_r2_b_13_13, ex3_sh16_r2_b_12_12, ex3_sh16_r2_b_11_11,
      ex3_sh16_r2_b_10_10, ex3_sh16_r2_b_9_9, ex3_sh16_r2_b_8_8, ex3_sh16_r2_b_7_7, ex3_sh16_r2_b_6_6,
      ex3_sh16_r2_b_5_5, ex3_sh16_r2_b_4_4, ex3_sh16_r2_b_3_3, ex3_sh16_r2_b_2_2, ex3_sh16_r2_b_1_1,
      ex3_sh16_r2_b_0_0
    )
    ex3_sh16_r3_b_0_0 <= (~((cp1_160 & ex3_sh_lvl2[65]) | (cp5_spc & ex3_special[0])))
    ex3_sh16_r3_b_1_1 <= (~((cp1_160 & ex3_sh_lvl2[66]) | (cp5_spc & ex3_special[1])))
    ex3_sh16_r3_b_2_2 <= (~((cp1_160 & ex3_sh_lvl2[67]) | (cp5_spc & ex3_special[2])))
    ex3_sh16_r3_b_3_3 <= (~((cp1_144 & ex3_sh_lvl2[52]) | (cp4_spc & ex3_special[3])))
    ex3_sh16_r3_b_4_4 <= (~((cp1_144 & ex3_sh_lvl2[53]) | (cp4_spc & ex3_special[4])))
    ex3_sh16_r3_b_5_5 <= (~((cp1_144 & ex3_sh_lvl2[54]) | (cp4_spc & ex3_special[5])))
    ex3_sh16_r3_b_6_6 <= (~((cp1_144 & ex3_sh_lvl2[55]) | (cp4_spc & ex3_special[6])))
    ex3_sh16_r3_b_7_7 <= (~((cp1_144 & ex3_sh_lvl2[56]) | (cp4_spc & ex3_special[7])))
    ex3_sh16_r3_b_8_8 <= (~((cp1_144 & ex3_sh_lvl2[57]) | (cp4_spc & ex3_special[8])))
    ex3_sh16_r3_b_9_9 <= (~((cp1_144 & ex3_sh_lvl2[58]) | (cp4_spc & ex3_special[9])))
    ex3_sh16_r3_b_10_10 <= (~((cp1_144 & ex3_sh_lvl2[59]) | (cp4_spc & ex3_special[10])))
    ex3_sh16_r3_b_11_11 <= (~((cp1_144 & ex3_sh_lvl2[60]) | (cp4_spc & ex3_special[11])))
    ex3_sh16_r3_b_12_12 <= (~((cp1_144 & ex3_sh_lvl2[61]) | (cp4_spc & ex3_special[12])))
    ex3_sh16_r3_b_13_13 <= (~((cp1_144 & ex3_sh_lvl2[62]) | (cp4_spc & ex3_special[13])))
    ex3_sh16_r3_b_14_14 <= (~((cp1_144 & ex3_sh_lvl2[63]) | (cp4_spc & ex3_special[14])))
    ex3_sh16_r3_b_15_15 <= (~((cp1_144 & ex3_sh_lvl2[64]) | (cp4_spc & ex3_special[15])))
    ex3_sh16_r3_b_16_16 <= (~((cp1_144 & ex3_sh_lvl2[65]) | (cp4_spc & ex3_special[16])))
    ex3_sh16_r3_b_17_17 <= (~((cp1_144 & ex3_sh_lvl2[66]) | (cp4_spc & ex3_special[17])))
    ex3_sh16_r3_b_18_18 <= (~((cp1_144 & ex3_sh_lvl2[67]) | (cp4_spc & ex3_special[18])))
    ex3_sh16_r3_b_19_19 <= (~((cp1_128 & ex3_sh_lvl2[52]) | (cp3_spc & ex3_special[19])))
    ex3_sh16_r3_b_20_20 <= (~((cp1_128 & ex3_sh_lvl2[53]) | (cp3_spc & ex3_special[20])))
    ex3_sh16_r3_b_21_21 <= (~((cp1_128 & ex3_sh_lvl2[54]) | (cp3_spc & ex3_special[21])))
    ex3_sh16_r3_b_22_22 <= (~((cp1_128 & ex3_sh_lvl2[55]) | (cp3_spc & ex3_special[22])))
    ex3_sh16_r3_b_23_23 <= (~((cp1_128 & ex3_sh_lvl2[56]) | (cp3_spc & ex3_special[23])))
    ex3_sh16_r3_b_24_24 <= (~((cp1_128 & ex3_sh_lvl2[57]) | (cp3_spc & ex3_special[24])))
    ex3_sh16_r3_b_25_25 <= (~((cp1_128 & ex3_sh_lvl2[58]) | (cp3_spc & ex3_special[25])))
    ex3_sh16_r3_b_26_26 <= (~((cp1_128 & ex3_sh_lvl2[59]) | (cp3_spc & ex3_special[26])))
    ex3_sh16_r3_b_27_27 <= (~((cp1_128 & ex3_sh_lvl2[60]) | (cp3_spc & ex3_special[27])))
    ex3_sh16_r3_b_28_28 <= (~((cp1_128 & ex3_sh_lvl2[61]) | (cp3_spc & ex3_special[28])))
    ex3_sh16_r3_b_29_29 <= (~((cp1_128 & ex3_sh_lvl2[62]) | (cp3_spc & ex3_special[29])))
    ex3_sh16_r3_b_30_30 <= (~((cp1_128 & ex3_sh_lvl2[63]) | (cp3_spc & ex3_special[30])))
    ex3_sh16_r3_b_31_31 <= (~((cp1_128 & ex3_sh_lvl2[64]) | (cp3_spc & ex3_special[31])))
    ex3_sh16_r3_b_32_32 <= (~((cp1_128 & ex3_sh_lvl2[65]) | (cp3_spc & ex3_special[32])))
    ex3_sh16_r3_b_33_33 <= (~((cp1_128 & ex3_sh_lvl2[66]) | (cp3_spc & ex3_special[33])))
    ex3_sh16_r3_b_34_34 <= (~((cp1_128 & ex3_sh_lvl2[67]) | (cp3_spc & ex3_special[34])))
    ex3_sh16_r3_b_35_35 <= (~((cp1_112 & ex3_sh_lvl2[52]) | (cp2_spc & ex3_special[35])))
    ex3_sh16_r3_b_36_36 <= (~((cp1_112 & ex3_sh_lvl2[53]) | (cp2_spc & ex3_special[36])))
    ex3_sh16_r3_b_37_37 <= (~((cp1_112 & ex3_sh_lvl2[54]) | (cp2_spc & ex3_special[37])))
    ex3_sh16_r3_b_38_38 <= (~((cp1_112 & ex3_sh_lvl2[55]) | (cp2_spc & ex3_special[38])))
    ex3_sh16_r3_b_39_39 <= (~((cp1_112 & ex3_sh_lvl2[56]) | (cp2_spc & ex3_special[39])))
    ex3_sh16_r3_b_40_40 <= (~((cp1_112 & ex3_sh_lvl2[57]) | (cp2_spc & ex3_special[40])))
    ex3_sh16_r3_b_41_41 <= (~((cp1_112 & ex3_sh_lvl2[58]) | (cp2_spc & ex3_special[41])))
    ex3_sh16_r3_b_42_42 <= (~((cp1_112 & ex3_sh_lvl2[59]) | (cp2_spc & ex3_special[42])))
    ex3_sh16_r3_b_43_43 <= (~((cp1_112 & ex3_sh_lvl2[60]) | (cp2_spc & ex3_special[43])))
    ex3_sh16_r3_b_44_44 <= (~((cp1_112 & ex3_sh_lvl2[61]) | (cp2_spc & ex3_special[44])))
    ex3_sh16_r3_b_45_45 <= (~((cp1_112 & ex3_sh_lvl2[62]) | (cp2_spc & ex3_special[45])))
    ex3_sh16_r3_b_46_46 <= (~((cp1_112 & ex3_sh_lvl2[63]) | (cp2_spc & ex3_special[46])))
    ex3_sh16_r3_b_47_47 <= (~((cp1_112 & ex3_sh_lvl2[64]) | (cp2_spc & ex3_special[47])))
    ex3_sh16_r3_b_48_48 <= (~((cp1_112 & ex3_sh_lvl2[65]) | (cp2_spc & ex3_special[48])))
    ex3_sh16_r3_b_49_49 <= (~((cp1_112 & ex3_sh_lvl2[66]) | (cp2_spc & ex3_special[49])))
    ex3_sh16_r3_b_50_50 <= (~((cp1_112 & ex3_sh_lvl2[67]) | (cp2_spc & ex3_special[50])))
    ex3_sh16_r3_b_51_51 <= (~((cp1_096 & ex3_sh_lvl2[52]) | (cp1_spc & ex3_special[51])))
    ex3_sh16_r3_b_52_52 <= (~((cp1_096 & ex3_sh_lvl2[53]) | (cp1_spc & ex3_special[52])))
    ex3_sh16_r3_b_53_53 <= (~((cp1_096 & ex3_sh_lvl2[54]) | (cp1_spc & ex3_special[53])))
    ex3_sh16_r3_b_54_54 <= (~((cp1_096 & ex3_sh_lvl2[55]) | (cp1_spc & ex3_special[54])))
    ex3_sh16_r3_b_55_55 <= (~((cp1_096 & ex3_sh_lvl2[56]) | (cp1_spc & ex3_special[55])))
    ex3_sh16_r3_b_56_56 <= (~((cp1_096 & ex3_sh_lvl2[57]) | (cp1_spc & ex3_special[56])))
    ex3_sh16_r3_b_57_57 <= (~((cp1_096 & ex3_sh_lvl2[58]) | (cp1_spc & ex3_special[57])))
    ex3_sh16_r3_b_58_58 <= (~((cp1_096 & ex3_sh_lvl2[59]) | (cp1_spc & ex3_special[58])))
    ex3_sh16_r3_b_59_59 <= (~((cp1_096 & ex3_sh_lvl2[60]) | (cp1_spc & ex3_special[59])))
    ex3_sh16_r3_b_60_60 <= (~((cp1_096 & ex3_sh_lvl2[61]) | (cp1_spc & ex3_special[60])))
    ex3_sh16_r3_b_61_61 <= (~((cp1_096 & ex3_sh_lvl2[62]) | (cp1_spc & ex3_special[61])))
    ex3_sh16_r3_b_62_62 <= (~((cp1_096 & ex3_sh_lvl2[63]) | (cp1_spc & ex3_special[62])))
    ex3_sh16_r3_b_63_63 <= (~((cp1_096 & ex3_sh_lvl2[64]) | (cp1_spc & ex3_special[63])))
    ex3_sh16_r3_b_64_64 <= (~(cp1_096 & ex3_sh_lvl2[65]))
    ex3_sh16_r3_b_65_65 <= (~(cp1_096 & ex3_sh_lvl2[66]))
    ex3_sh16_r3_b_66_66 <= (~(cp1_096 & ex3_sh_lvl2[67]))
    ex3_sh16_r3_b_67_67 <= (~(cp1_080 & ex3_sh_lvl2[52]))
    ex3_sh16_r3_b_68_68 <= (~(cp1_080 & ex3_sh_lvl2[53]))
    ex3_sh16_r3_b_69_69 <= (~(cp1_080 & ex3_sh_lvl2[54]))
    ex3_sh16_r3_b_70_70 <= (~(cp1_080 & ex3_sh_lvl2[55]))
    ex3_sh16_r3_b_71_71 <= (~(cp1_080 & ex3_sh_lvl2[56]))
    ex3_sh16_r3_b_72_72 <= (~(cp1_080 & ex3_sh_lvl2[57]))
    ex3_sh16_r3_b_73_73 <= (~(cp1_080 & ex3_sh_lvl2[58]))
    ex3_sh16_r3_b_74_74 <= (~(cp1_080 & ex3_sh_lvl2[59]))
    ex3_sh16_r3_b_75_75 <= (~(cp1_080 & ex3_sh_lvl2[60]))
    ex3_sh16_r3_b_76_76 <= (~(cp1_080 & ex3_sh_lvl2[61]))
    ex3_sh16_r3_b_77_77 <= (~(cp1_080 & ex3_sh_lvl2[62]))
    ex3_sh16_r3_b_78_78 <= (~(cp1_080 & ex3_sh_lvl2[63]))
    ex3_sh16_r3_b_79_79 <= (~(cp1_080 & ex3_sh_lvl2[64]))
    ex3_sh16_r3_b_80_80 <= (~(cp1_080 & ex3_sh_lvl2[65]))
    ex3_sh16_r3_b_81_81 <= (~(cp1_080 & ex3_sh_lvl2[66]))
    ex3_sh16_r3_b_82_82 <= (~(cp1_080 & ex3_sh_lvl2[67]))
    ex3_sh16_r3_b_83_83 <= (~(cp1_064 & ex3_sh_lvl2[52]))
    ex3_sh16_r3_b_84_84 <= (~(cp1_064 & ex3_sh_lvl2[53]))
    ex3_sh16_r3_b_85_85 <= (~(cp1_064 & ex3_sh_lvl2[54]))
    ex3_sh16_r3_b_86_86 <= (~(cp1_064 & ex3_sh_lvl2[55]))
    ex3_sh16_r3_b_87_87 <= (~(cp1_064 & ex3_sh_lvl2[56]))
    ex3_sh16_r3_b_88_88 <= (~(cp1_064 & ex3_sh_lvl2[57]))
    ex3_sh16_r3_b_89_89 <= (~(cp1_064 & ex3_sh_lvl2[58]))
    ex3_sh16_r3_b_90_90 <= (~(cp1_064 & ex3_sh_lvl2[59]))
    ex3_sh16_r3_b_91_91 <= (~(cp1_064 & ex3_sh_lvl2[60]))
    ex3_sh16_r3_b_92_92 <= (~(cp1_064 & ex3_sh_lvl2[61]))
    ex3_sh16_r3_b_93_93 <= (~(cp1_064 & ex3_sh_lvl2[62]))
    ex3_sh16_r3_b_94_94 <= (~(cp1_064 & ex3_sh_lvl2[63]))
    ex3_sh16_r3_b_95_95 <= (~(cp1_064 & ex3_sh_lvl2[64]))
    ex3_sh16_r3_b_96_96 <= (~(cp1_064 & ex3_sh_lvl2[65]))
    ex3_sh16_r3_b_97_97 <= (~(cp1_064 & ex3_sh_lvl2[66]))
    ex3_sh16_r3_b_98_98 <= (~(cp1_064 & ex3_sh_lvl2[67]))
    ex3_sh16_r3_b_99_99 <= (~(cp1_048 & ex3_sh_lvl2[52]))
    ex3_sh16_r3_b_100_100 <= (~(cp1_048 & ex3_sh_lvl2[53]))
    ex3_sh16_r3_b_101_101 <= (~(cp1_048 & ex3_sh_lvl2[54]))
    ex3_sh16_r3_b_102_102 <= (~(cp1_048 & ex3_sh_lvl2[55]))
    ex3_sh16_r3_b_103_103 <= (~(cp1_048 & ex3_sh_lvl2[56]))
    ex3_sh16_r3_b_104_104 <= (~(cp1_048 & ex3_sh_lvl2[57]))
    ex3_sh16_r3_b_105_105 <= (~(cp1_048 & ex3_sh_lvl2[58]))
    ex3_sh16_r3_b_106_106 <= (~(cp1_048 & ex3_sh_lvl2[59]))
    ex3_sh16_r3_b_107_107 <= (~(cp1_048 & ex3_sh_lvl2[60]))
    ex3_sh16_r3_b_108_108 <= (~(cp1_048 & ex3_sh_lvl2[61]))
    ex3_sh16_r3_b_109_109 <= (~(cp1_048 & ex3_sh_lvl2[62]))
    ex3_sh16_r3_b_110_110 <= (~(cp1_048 & ex3_sh_lvl2[63]))
    ex3_sh16_r3_b_111_111 <= (~(cp1_048 & ex3_sh_lvl2[64]))
    ex3_sh16_r3_b_112_112 <= (~(cp1_048 & ex3_sh_lvl2[65]))
    ex3_sh16_r3_b_113_113 <= (~(cp1_048 & ex3_sh_lvl2[66]))
    ex3_sh16_r3_b_114_114 <= (~(cp1_048 & ex3_sh_lvl2[67]))
    ex3_sh16_r3_b_115_115 <= (~(cp1_032 & ex3_sh_lvl2[52]))
    ex3_sh16_r3_b_116_116 <= (~(cp1_032 & ex3_sh_lvl2[53]))
    ex3_sh16_r3_b_117_117 <= (~(cp1_032 & ex3_sh_lvl2[54]))
    ex3_sh16_r3_b_118_118 <= (~(cp1_032 & ex3_sh_lvl2[55]))
    ex3_sh16_r3_b_119_119 <= (~(cp1_032 & ex3_sh_lvl2[56]))
    ex3_sh16_r3_b_120_120 <= (~(cp1_032 & ex3_sh_lvl2[57]))
    ex3_sh16_r3_b_121_121 <= (~(cp1_032 & ex3_sh_lvl2[58]))
    ex3_sh16_r3_b_122_122 <= (~(cp1_032 & ex3_sh_lvl2[59]))
    ex3_sh16_r3_b_123_123 <= (~(cp1_032 & ex3_sh_lvl2[60]))
    ex3_sh16_r3_b_124_124 <= (~(cp1_032 & ex3_sh_lvl2[61]))
    ex3_sh16_r3_b_125_125 <= (~(cp1_032 & ex3_sh_lvl2[62]))
    ex3_sh16_r3_b_126_126 <= (~(cp1_032 & ex3_sh_lvl2[63]))
    ex3_sh16_r3_b_127_127 <= (~(cp1_032 & ex3_sh_lvl2[64]))
    ex3_sh16_r3_b_128_128 <= (~(cp1_032 & ex3_sh_lvl2[65]))
    ex3_sh16_r3_b_129_129 <= (~(cp1_032 & ex3_sh_lvl2[66]))
    ex3_sh16_r3_b_130_130 <= (~(cp1_032 & ex3_sh_lvl2[67]))
    ex3_sh16_r3_b_131_131 <= (~(cp1_016 & ex3_sh_lvl2[52]))
    ex3_sh16_r3_b_132_132 <= (~(cp1_016 & ex3_sh_lvl2[53]))
    ex3_sh16_r3_b_133_133 <= (~(cp1_016 & ex3_sh_lvl2[54]))
    ex3_sh16_r3_b_134_134 <= (~(cp1_016 & ex3_sh_lvl2[55]))
    ex3_sh16_r3_b_135_135 <= (~(cp1_016 & ex3_sh_lvl2[56]))
    ex3_sh16_r3_b_136_136 <= (~(cp1_016 & ex3_sh_lvl2[57]))
    ex3_sh16_r3_b_137_137 <= (~(cp1_016 & ex3_sh_lvl2[58]))
    ex3_sh16_r3_b_138_138 <= (~(cp1_016 & ex3_sh_lvl2[59]))
    ex3_sh16_r3_b_139_139 <= (~(cp1_016 & ex3_sh_lvl2[60]))
    ex3_sh16_r3_b_140_140 <= (~(cp1_016 & ex3_sh_lvl2[61]))
    ex3_sh16_r3_b_141_141 <= (~(cp1_016 & ex3_sh_lvl2[62]))
    ex3_sh16_r3_b_142_142 <= (~(cp1_016 & ex3_sh_lvl2[63]))
    ex3_sh16_r3_b_143_143 <= (~(cp1_016 & ex3_sh_lvl2[64]))
    ex3_sh16_r3_b_144_144 <= (~(cp1_016 & ex3_sh_lvl2[65]))
    ex3_sh16_r3_b_145_145 <= (~(cp1_016 & ex3_sh_lvl2[66]))
    ex3_sh16_r3_b_146_146 <= (~(cp1_016 & ex3_sh_lvl2[67]))
    ex3_sh16_r3_b_147_147 <= (~(cp1_000 & ex3_sh_lvl2[52]))
    ex3_sh16_r3_b_148_148 <= (~(cp1_000 & ex3_sh_lvl2[53]))
    ex3_sh16_r3_b_149_149 <= (~(cp1_000 & ex3_sh_lvl2[54]))
    ex3_sh16_r3_b_150_150 <= (~(cp1_000 & ex3_sh_lvl2[55]))
    ex3_sh16_r3_b_151_151 <= (~(cp1_000 & ex3_sh_lvl2[56]))
    ex3_sh16_r3_b_152_152 <= (~(cp1_000 & ex3_sh_lvl2[57]))
    ex3_sh16_r3_b_153_153 <= (~(cp1_000 & ex3_sh_lvl2[58]))
    ex3_sh16_r3_b_154_154 <= (~(cp1_000 & ex3_sh_lvl2[59]))
    ex3_sh16_r3_b_155_155 <= (~(cp1_000 & ex3_sh_lvl2[60]))
    ex3_sh16_r3_b_156_156 <= (~(cp1_000 & ex3_sh_lvl2[61]))
    ex3_sh16_r3_b_157_157 <= (~(cp1_000 & ex3_sh_lvl2[62]))
    ex3_sh16_r3_b_158_158 <= (~(cp1_000 & ex3_sh_lvl2[63]))
    ex3_sh16_r3_b_159_159 <= (~(cp1_000 & ex3_sh_lvl2[64]))
    ex3_sh16_r3_b_160_160 <= (~(cp1_000 & ex3_sh_lvl2[65]))
    ex3_sh16_r3_b_161_161 <= (~(cp1_000 & ex3_sh_lvl2[66]))
    ex3_sh16_r3_b_162_162 <= (~(cp1_000 & ex3_sh_lvl2[67]))
    ex3_sh16_r3_b <= cat(
      ex3_sh16_r3_b_162_162, ex3_sh16_r3_b_161_161, ex3_sh16_r3_b_160_160, ex3_sh16_r3_b_159_159,
      ex3_sh16_r3_b_158_158, ex3_sh16_r3_b_157_157, ex3_sh16_r3_b_156_156, ex3_sh16_r3_b_155_155,
      ex3_sh16_r3_b_154_154, ex3_sh16_r3_b_153_153, ex3_sh16_r3_b_152_152, ex3_sh16_r3_b_151_151,
      ex3_sh16_r3_b_150_150, ex3_sh16_r3_b_149_149, ex3_sh16_r3_b_148_148, ex3_sh16_r3_b_147_147,
      ex3_sh16_r3_b_146_146, ex3_sh16_r3_b_145_145, ex3_sh16_r3_b_144_144, ex3_sh16_r3_b_143_143,
      ex3_sh16_r3_b_142_142, ex3_sh16_r3_b_141_141, ex3_sh16_r3_b_140_140, ex3_sh16_r3_b_139_139,
      ex3_sh16_r3_b_138_138, ex3_sh16_r3_b_137_137, ex3_sh16_r3_b_136_136, ex3_sh16_r3_b_135_135,
      ex3_sh16_r3_b_134_134, ex3_sh16_r3_b_133_133, ex3_sh16_r3_b_132_132, ex3_sh16_r3_b_131_131,
      ex3_sh16_r3_b_130_130, ex3_sh16_r3_b_129_129, ex3_sh16_r3_b_128_128, ex3_sh16_r3_b_127_127,
      ex3_sh16_r3_b_126_126, ex3_sh16_r3_b_125_125, ex3_sh16_r3_b_124_124, ex3_sh16_r3_b_123_123,
      ex3_sh16_r3_b_122_122, ex3_sh16_r3_b_121_121, ex3_sh16_r3_b_120_120, ex3_sh16_r3_b_119_119,
      ex3_sh16_r3_b_118_118, ex3_sh16_r3_b_117_117, ex3_sh16_r3_b_116_116, ex3_sh16_r3_b_115_115,
      ex3_sh16_r3_b_114_114, ex3_sh16_r3_b_113_113, ex3_sh16_r3_b_112_112, ex3_sh16_r3_b_111_111,
      ex3_sh16_r3_b_110_110, ex3_sh16_r3_b_109_109, ex3_sh16_r3_b_108_108, ex3_sh16_r3_b_107_107,
      ex3_sh16_r3_b_106_106, ex3_sh16_r3_b_105_105, ex3_sh16_r3_b_104_104, ex3_sh16_r3_b_103_103,
      ex3_sh16_r3_b_102_102, ex3_sh16_r3_b_101_101, ex3_sh16_r3_b_100_100, ex3_sh16_r3_b_99_99,
      ex3_sh16_r3_b_98_98, ex3_sh16_r3_b_97_97, ex3_sh16_r3_b_96_96, ex3_sh16_r3_b_95_95,
      ex3_sh16_r3_b_94_94, ex3_sh16_r3_b_93_93, ex3_sh16_r3_b_92_92, ex3_sh16_r3_b_91_91,
      ex3_sh16_r3_b_90_90, ex3_sh16_r3_b_89_89, ex3_sh16_r3_b_88_88, ex3_sh16_r3_b_87_87,
      ex3_sh16_r3_b_86_86, ex3_sh16_r3_b_85_85, ex3_sh16_r3_b_84_84, ex3_sh16_r3_b_83_83,
      ex3_sh16_r3_b_82_82, ex3_sh16_r3_b_81_81, ex3_sh16_r3_b_80_80, ex3_sh16_r3_b_79_79,
      ex3_sh16_r3_b_78_78, ex3_sh16_r3_b_77_77, ex3_sh16_r3_b_76_76, ex3_sh16_r3_b_75_75,
      ex3_sh16_r3_b_74_74, ex3_sh16_r3_b_73_73, ex3_sh16_r3_b_72_72, ex3_sh16_r3_b_71_71,
      ex3_sh16_r3_b_70_70, ex3_sh16_r3_b_69_69, ex3_sh16_r3_b_68_68, ex3_sh16_r3_b_67_67,
      ex3_sh16_r3_b_66_66, ex3_sh16_r3_b_65_65, ex3_sh16_r3_b_64_64, ex3_sh16_r3_b_63_63,
      ex3_sh16_r3_b_62_62, ex3_sh16_r3_b_61_61, ex3_sh16_r3_b_60_60, ex3_sh16_r3_b_59_59,
      ex3_sh16_r3_b_58_58, ex3_sh16_r3_b_57_57, ex3_sh16_r3_b_56_56, ex3_sh16_r3_b_55_55,
      ex3_sh16_r3_b_54_54, ex3_sh16_r3_b_53_53, ex3_sh16_r3_b_52_52, ex3_sh16_r3_b_51_51,
      ex3_sh16_r3_b_50_50, ex3_sh16_r3_b_49_49, ex3_sh16_r3_b_48_48, ex3_sh16_r3_b_47_47,
      ex3_sh16_r3_b_46_46, ex3_sh16_r3_b_45_45, ex3_sh16_r3_b_44_44, ex3_sh16_r3_b_43_43,
      ex3_sh16_r3_b_42_42, ex3_sh16_r3_b_41_41, ex3_sh16_r3_b_40_40, ex3_sh16_r3_b_39_39,
      ex3_sh16_r3_b_38_38, ex3_sh16_r3_b_37_37, ex3_sh16_r3_b_36_36, ex3_sh16_r3_b_35_35,
      ex3_sh16_r3_b_34_34, ex3_sh16_r3_b_33_33, ex3_sh16_r3_b_32_32, ex3_sh16_r3_b_31_31,
      ex3_sh16_r3_b_30_30, ex3_sh16_r3_b_29_29, ex3_sh16_r3_b_28_28, ex3_sh16_r3_b_27_27,
      ex3_sh16_r3_b_26_26, ex3_sh16_r3_b_25_25, ex3_sh16_r3_b_24_24, ex3_sh16_r3_b_23_23,
      ex3_sh16_r3_b_22_22, ex3_sh16_r3_b_21_21, ex3_sh16_r3_b_20_20, ex3_sh16_r3_b_19_19,
      ex3_sh16_r3_b_18_18, ex3_sh16_r3_b_17_17, ex3_sh16_r3_b_16_16, ex3_sh16_r3_b_15_15,
      ex3_sh16_r3_b_14_14, ex3_sh16_r3_b_13_13, ex3_sh16_r3_b_12_12, ex3_sh16_r3_b_11_11,
      ex3_sh16_r3_b_10_10, ex3_sh16_r3_b_9_9, ex3_sh16_r3_b_8_8, ex3_sh16_r3_b_7_7, ex3_sh16_r3_b_6_6,
      ex3_sh16_r3_b_5_5, ex3_sh16_r3_b_4_4, ex3_sh16_r3_b_3_3, ex3_sh16_r3_b_2_2, ex3_sh16_r3_b_1_1,
      ex3_sh16_r3_b_0_0
    )
    ex3_sh_lvl3_0_0 <= (~((ex3_sh16_r1_b_0_0 & ex3_sh16_r2_b_0_0) & ex3_sh16_r3_b_0_0))
    ex3_sh_lvl3_1_1 <= (~((ex3_sh16_r1_b_1_1 & ex3_sh16_r2_b_1_1) & ex3_sh16_r3_b_1_1))
    ex3_sh_lvl3_2_2 <= (~((ex3_sh16_r1_b_2_2 & ex3_sh16_r2_b_2_2) & ex3_sh16_r3_b_2_2))
    ex3_sh_lvl3_3_3 <= (~((ex3_sh16_r1_b_3_3 & ex3_sh16_r2_b_3_3) & ex3_sh16_r3_b_3_3))
    ex3_sh_lvl3_4_4 <= (~((ex3_sh16_r1_b_4_4 & ex3_sh16_r2_b_4_4) & ex3_sh16_r3_b_4_4))
    ex3_sh_lvl3_5_5 <= (~((ex3_sh16_r1_b_5_5 & ex3_sh16_r2_b_5_5) & ex3_sh16_r3_b_5_5))
    ex3_sh_lvl3_6_6 <= (~((ex3_sh16_r1_b_6_6 & ex3_sh16_r2_b_6_6) & ex3_sh16_r3_b_6_6))
    ex3_sh_lvl3_7_7 <= (~((ex3_sh16_r1_b_7_7 & ex3_sh16_r2_b_7_7) & ex3_sh16_r3_b_7_7))
    ex3_sh_lvl3_8_8 <= (~((ex3_sh16_r1_b_8_8 & ex3_sh16_r2_b_8_8) & ex3_sh16_r3_b_8_8))
    ex3_sh_lvl3_9_9 <= (~((ex3_sh16_r1_b_9_9 & ex3_sh16_r2_b_9_9) & ex3_sh16_r3_b_9_9))
    ex3_sh_lvl3_10_10 <= (~((ex3_sh16_r1_b_10_10 & ex3_sh16_r2_b_10_10) & ex3_sh16_r3_b_10_10))
    ex3_sh_lvl3_11_11 <= (~((ex3_sh16_r1_b_11_11 & ex3_sh16_r2_b_11_11) & ex3_sh16_r3_b_11_11))
    ex3_sh_lvl3_12_12 <= (~((ex3_sh16_r1_b_12_12 & ex3_sh16_r2_b_12_12) & ex3_sh16_r3_b_12_12))
    ex3_sh_lvl3_13_13 <= (~((ex3_sh16_r1_b_13_13 & ex3_sh16_r2_b_13_13) & ex3_sh16_r3_b_13_13))
    ex3_sh_lvl3_14_14 <= (~((ex3_sh16_r1_b_14_14 & ex3_sh16_r2_b_14_14) & ex3_sh16_r3_b_14_14))
    ex3_sh_lvl3_15_15 <= (~((ex3_sh16_r1_b_15_15 & ex3_sh16_r2_b_15_15) & ex3_sh16_r3_b_15_15))
    ex3_sh_lvl3_16_16 <= (~((ex3_sh16_r1_b_16_16 & ex3_sh16_r2_b_16_16) & ex3_sh16_r3_b_16_16))
    ex3_sh_lvl3_17_17 <= (~((ex3_sh16_r1_b_17_17 & ex3_sh16_r2_b_17_17) & ex3_sh16_r3_b_17_17))
    ex3_sh_lvl3_18_18 <= (~((ex3_sh16_r1_b_18_18 & ex3_sh16_r2_b_18_18) & ex3_sh16_r3_b_18_18))
    ex3_sh_lvl3_19_19 <= (~((ex3_sh16_r1_b_19_19 & ex3_sh16_r2_b_19_19) & ex3_sh16_r3_b_19_19))
    ex3_sh_lvl3_20_20 <= (~((ex3_sh16_r1_b_20_20 & ex3_sh16_r2_b_20_20) & ex3_sh16_r3_b_20_20))
    ex3_sh_lvl3_21_21 <= (~((ex3_sh16_r1_b_21_21 & ex3_sh16_r2_b_21_21) & ex3_sh16_r3_b_21_21))
    ex3_sh_lvl3_22_22 <= (~((ex3_sh16_r1_b_22_22 & ex3_sh16_r2_b_22_22) & ex3_sh16_r3_b_22_22))
    ex3_sh_lvl3_23_23 <= (~((ex3_sh16_r1_b_23_23 & ex3_sh16_r2_b_23_23) & ex3_sh16_r3_b_23_23))
    ex3_sh_lvl3_24_24 <= (~((ex3_sh16_r1_b_24_24 & ex3_sh16_r2_b_24_24) & ex3_sh16_r3_b_24_24))
    ex3_sh_lvl3_25_25 <= (~((ex3_sh16_r1_b_25_25 & ex3_sh16_r2_b_25_25) & ex3_sh16_r3_b_25_25))
    ex3_sh_lvl3_26_26 <= (~((ex3_sh16_r1_b_26_26 & ex3_sh16_r2_b_26_26) & ex3_sh16_r3_b_26_26))
    ex3_sh_lvl3_27_27 <= (~((ex3_sh16_r1_b_27_27 & ex3_sh16_r2_b_27_27) & ex3_sh16_r3_b_27_27))
    ex3_sh_lvl3_28_28 <= (~((ex3_sh16_r1_b_28_28 & ex3_sh16_r2_b_28_28) & ex3_sh16_r3_b_28_28))
    ex3_sh_lvl3_29_29 <= (~((ex3_sh16_r1_b_29_29 & ex3_sh16_r2_b_29_29) & ex3_sh16_r3_b_29_29))
    ex3_sh_lvl3_30_30 <= (~((ex3_sh16_r1_b_30_30 & ex3_sh16_r2_b_30_30) & ex3_sh16_r3_b_30_30))
    ex3_sh_lvl3_31_31 <= (~((ex3_sh16_r1_b_31_31 & ex3_sh16_r2_b_31_31) & ex3_sh16_r3_b_31_31))
    ex3_sh_lvl3_32_32 <= (~((ex3_sh16_r1_b_32_32 & ex3_sh16_r2_b_32_32) & ex3_sh16_r3_b_32_32))
    ex3_sh_lvl3_33_33 <= (~((ex3_sh16_r1_b_33_33 & ex3_sh16_r2_b_33_33) & ex3_sh16_r3_b_33_33))
    ex3_sh_lvl3_34_34 <= (~((ex3_sh16_r1_b_34_34 & ex3_sh16_r2_b_34_34) & ex3_sh16_r3_b_34_34))
    ex3_sh_lvl3_35_35 <= (~((ex3_sh16_r1_b_35_35 & ex3_sh16_r2_b_35_35) & ex3_sh16_r3_b_35_35))
    ex3_sh_lvl3_36_36 <= (~((ex3_sh16_r1_b_36_36 & ex3_sh16_r2_b_36_36) & ex3_sh16_r3_b_36_36))
    ex3_sh_lvl3_37_37 <= (~((ex3_sh16_r1_b_37_37 & ex3_sh16_r2_b_37_37) & ex3_sh16_r3_b_37_37))
    ex3_sh_lvl3_38_38 <= (~((ex3_sh16_r1_b_38_38 & ex3_sh16_r2_b_38_38) & ex3_sh16_r3_b_38_38))
    ex3_sh_lvl3_39_39 <= (~((ex3_sh16_r1_b_39_39 & ex3_sh16_r2_b_39_39) & ex3_sh16_r3_b_39_39))
    ex3_sh_lvl3_40_40 <= (~((ex3_sh16_r1_b_40_40 & ex3_sh16_r2_b_40_40) & ex3_sh16_r3_b_40_40))
    ex3_sh_lvl3_41_41 <= (~((ex3_sh16_r1_b_41_41 & ex3_sh16_r2_b_41_41) & ex3_sh16_r3_b_41_41))
    ex3_sh_lvl3_42_42 <= (~((ex3_sh16_r1_b_42_42 & ex3_sh16_r2_b_42_42) & ex3_sh16_r3_b_42_42))
    ex3_sh_lvl3_43_43 <= (~((ex3_sh16_r1_b_43_43 & ex3_sh16_r2_b_43_43) & ex3_sh16_r3_b_43_43))
    ex3_sh_lvl3_44_44 <= (~((ex3_sh16_r1_b_44_44 & ex3_sh16_r2_b_44_44) & ex3_sh16_r3_b_44_44))
    ex3_sh_lvl3_45_45 <= (~((ex3_sh16_r1_b_45_45 & ex3_sh16_r2_b_45_45) & ex3_sh16_r3_b_45_45))
    ex3_sh_lvl3_46_46 <= (~((ex3_sh16_r1_b_46_46 & ex3_sh16_r2_b_46_46) & ex3_sh16_r3_b_46_46))
    ex3_sh_lvl3_47_47 <= (~((ex3_sh16_r1_b_47_47 & ex3_sh16_r2_b_47_47) & ex3_sh16_r3_b_47_47))
    ex3_sh_lvl3_48_48 <= (~((ex3_sh16_r1_b_48_48 & ex3_sh16_r2_b_48_48) & ex3_sh16_r3_b_48_48))
    ex3_sh_lvl3_49_49 <= (~((ex3_sh16_r1_b_49_49 & ex3_sh16_r2_b_49_49) & ex3_sh16_r3_b_49_49))
    ex3_sh_lvl3_50_50 <= (~((ex3_sh16_r1_b_50_50 & ex3_sh16_r2_b_50_50) & ex3_sh16_r3_b_50_50))
    ex3_sh_lvl3_51_51 <= (~((ex3_sh16_r1_b_51_51 & ex3_sh16_r2_b_51_51) & ex3_sh16_r3_b_51_51))
    ex3_sh_lvl3_52_52 <= (~((ex3_sh16_r1_b_52_52 & ex3_sh16_r2_b_52_52) & ex3_sh16_r3_b_52_52))
    ex3_sh_lvl3_53_53 <= (~((ex3_sh16_r1_b_53_53 & ex3_sh16_r2_b_53_53) & ex3_sh16_r3_b_53_53))
    ex3_sh_lvl3_54_54 <= (~((ex3_sh16_r1_b_54_54 & ex3_sh16_r2_b_54_54) & ex3_sh16_r3_b_54_54))
    ex3_sh_lvl3_55_55 <= (~((ex3_sh16_r1_b_55_55 & ex3_sh16_r2_b_55_55) & ex3_sh16_r3_b_55_55))
    ex3_sh_lvl3_56_56 <= (~((ex3_sh16_r1_b_56_56 & ex3_sh16_r2_b_56_56) & ex3_sh16_r3_b_56_56))
    ex3_sh_lvl3_57_57 <= (~((ex3_sh16_r1_b_57_57 & ex3_sh16_r2_b_57_57) & ex3_sh16_r3_b_57_57))
    ex3_sh_lvl3_58_58 <= (~((ex3_sh16_r1_b_58_58 & ex3_sh16_r2_b_58_58) & ex3_sh16_r3_b_58_58))
    ex3_sh_lvl3_59_59 <= (~((ex3_sh16_r1_b_59_59 & ex3_sh16_r2_b_59_59) & ex3_sh16_r3_b_59_59))
    ex3_sh_lvl3_60_60 <= (~((ex3_sh16_r1_b_60_60 & ex3_sh16_r2_b_60_60) & ex3_sh16_r3_b_60_60))
    ex3_sh_lvl3_61_61 <= (~((ex3_sh16_r1_b_61_61 & ex3_sh16_r2_b_61_61) & ex3_sh16_r3_b_61_61))
    ex3_sh_lvl3_62_62 <= (~((ex3_sh16_r1_b_62_62 & ex3_sh16_r2_b_62_62) & ex3_sh16_r3_b_62_62))
    ex3_sh_lvl3_63_63 <= (~((ex3_sh16_r1_b_63_63 & ex3_sh16_r2_b_63_63) & ex3_sh16_r3_b_63_63))
    ex3_sh_lvl3_64_64 <= (~((ex3_sh16_r1_b_64_64 & ex3_sh16_r2_b_64_64) & ex3_sh16_r3_b_64_64))
    ex3_sh_lvl3_65_65 <= (~((ex3_sh16_r1_b_65_65 & ex3_sh16_r2_b_65_65) & ex3_sh16_r3_b_65_65))
    ex3_sh_lvl3_66_66 <= (~((ex3_sh16_r1_b_66_66 & ex3_sh16_r2_b_66_66) & ex3_sh16_r3_b_66_66))
    ex3_sh_lvl3_67_67 <= (~((ex3_sh16_r1_b_67_67 & ex3_sh16_r2_b_67_67) & ex3_sh16_r3_b_67_67))
    ex3_sh_lvl3_68_68 <= (~((ex3_sh16_r1_b_68_68 & ex3_sh16_r2_b_68_68) & ex3_sh16_r3_b_68_68))
    ex3_sh_lvl3_69_69 <= (~((ex3_sh16_r1_b_69_69 & ex3_sh16_r2_b_69_69) & ex3_sh16_r3_b_69_69))
    ex3_sh_lvl3_70_70 <= (~((ex3_sh16_r1_b_70_70 & ex3_sh16_r2_b_70_70) & ex3_sh16_r3_b_70_70))
    ex3_sh_lvl3_71_71 <= (~((ex3_sh16_r1_b_71_71 & ex3_sh16_r2_b_71_71) & ex3_sh16_r3_b_71_71))
    ex3_sh_lvl3_72_72 <= (~((ex3_sh16_r1_b_72_72 & ex3_sh16_r2_b_72_72) & ex3_sh16_r3_b_72_72))
    ex3_sh_lvl3_73_73 <= (~((ex3_sh16_r1_b_73_73 & ex3_sh16_r2_b_73_73) & ex3_sh16_r3_b_73_73))
    ex3_sh_lvl3_74_74 <= (~((ex3_sh16_r1_b_74_74 & ex3_sh16_r2_b_74_74) & ex3_sh16_r3_b_74_74))
    ex3_sh_lvl3_75_75 <= (~((ex3_sh16_r1_b_75_75 & ex3_sh16_r2_b_75_75) & ex3_sh16_r3_b_75_75))
    ex3_sh_lvl3_76_76 <= (~((ex3_sh16_r1_b_76_76 & ex3_sh16_r2_b_76_76) & ex3_sh16_r3_b_76_76))
    ex3_sh_lvl3_77_77 <= (~((ex3_sh16_r1_b_77_77 & ex3_sh16_r2_b_77_77) & ex3_sh16_r3_b_77_77))
    ex3_sh_lvl3_78_78 <= (~((ex3_sh16_r1_b_78_78 & ex3_sh16_r2_b_78_78) & ex3_sh16_r3_b_78_78))
    ex3_sh_lvl3_79_79 <= (~((ex3_sh16_r1_b_79_79 & ex3_sh16_r2_b_79_79) & ex3_sh16_r3_b_79_79))
    ex3_sh_lvl3_80_80 <= (~((ex3_sh16_r1_b_80_80 & ex3_sh16_r2_b_80_80) & ex3_sh16_r3_b_80_80))
    ex3_sh_lvl3_81_81 <= (~((ex3_sh16_r1_b_81_81 & ex3_sh16_r2_b_81_81) & ex3_sh16_r3_b_81_81))
    ex3_sh_lvl3_82_82 <= (~((ex3_sh16_r1_b_82_82 & ex3_sh16_r2_b_82_82) & ex3_sh16_r3_b_82_82))
    ex3_sh_lvl3_83_83 <= (~((ex3_sh16_r1_b_83_83 & ex3_sh16_r2_b_83_83) & ex3_sh16_r3_b_83_83))
    ex3_sh_lvl3_84_84 <= (~((ex3_sh16_r1_b_84_84 & ex3_sh16_r2_b_84_84) & ex3_sh16_r3_b_84_84))
    ex3_sh_lvl3_85_85 <= (~((ex3_sh16_r1_b_85_85 & ex3_sh16_r2_b_85_85) & ex3_sh16_r3_b_85_85))
    ex3_sh_lvl3_86_86 <= (~((ex3_sh16_r1_b_86_86 & ex3_sh16_r2_b_86_86) & ex3_sh16_r3_b_86_86))
    ex3_sh_lvl3_87_87 <= (~((ex3_sh16_r1_b_87_87 & ex3_sh16_r2_b_87_87) & ex3_sh16_r3_b_87_87))
    ex3_sh_lvl3_88_88 <= (~((ex3_sh16_r1_b_88_88 & ex3_sh16_r2_b_88_88) & ex3_sh16_r3_b_88_88))
    ex3_sh_lvl3_89_89 <= (~((ex3_sh16_r1_b_89_89 & ex3_sh16_r2_b_89_89) & ex3_sh16_r3_b_89_89))
    ex3_sh_lvl3_90_90 <= (~((ex3_sh16_r1_b_90_90 & ex3_sh16_r2_b_90_90) & ex3_sh16_r3_b_90_90))
    ex3_sh_lvl3_91_91 <= (~((ex3_sh16_r1_b_91_91 & ex3_sh16_r2_b_91_91) & ex3_sh16_r3_b_91_91))
    ex3_sh_lvl3_92_92 <= (~((ex3_sh16_r1_b_92_92 & ex3_sh16_r2_b_92_92) & ex3_sh16_r3_b_92_92))
    ex3_sh_lvl3_93_93 <= (~((ex3_sh16_r1_b_93_93 & ex3_sh16_r2_b_93_93) & ex3_sh16_r3_b_93_93))
    ex3_sh_lvl3_94_94 <= (~((ex3_sh16_r1_b_94_94 & ex3_sh16_r2_b_94_94) & ex3_sh16_r3_b_94_94))
    ex3_sh_lvl3_95_95 <= (~((ex3_sh16_r1_b_95_95 & ex3_sh16_r2_b_95_95) & ex3_sh16_r3_b_95_95))
    ex3_sh_lvl3_96_96 <= (~((ex3_sh16_r1_b_96_96 & ex3_sh16_r2_b_96_96) & ex3_sh16_r3_b_96_96))
    ex3_sh_lvl3_97_97 <= (~((ex3_sh16_r1_b_97_97 & ex3_sh16_r2_b_97_97) & ex3_sh16_r3_b_97_97))
    ex3_sh_lvl3_98_98 <= (~((ex3_sh16_r1_b_98_98 & ex3_sh16_r2_b_98_98) & ex3_sh16_r3_b_98_98))
    ex3_sh_lvl3_99_99 <= (~((ex3_sh16_r1_b_99_99 & ex3_sh16_r2_b_99_99) & ex3_sh16_r3_b_99_99))
    ex3_sh_lvl3_100_100 <= (~((ex3_sh16_r1_b_100_100 & ex3_sh16_r2_b_100_100) & ex3_sh16_r3_b_100_100))
    ex3_sh_lvl3_101_101 <= (~((ex3_sh16_r1_b_101_101 & ex3_sh16_r2_b_101_101) & ex3_sh16_r3_b_101_101))
    ex3_sh_lvl3_102_102 <= (~((ex3_sh16_r1_b_102_102 & ex3_sh16_r2_b_102_102) & ex3_sh16_r3_b_102_102))
    ex3_sh_lvl3_103_103 <= (~((ex3_sh16_r1_b_103_103 & ex3_sh16_r2_b_103_103) & ex3_sh16_r3_b_103_103))
    ex3_sh_lvl3_104_104 <= (~((ex3_sh16_r1_b_104_104 & ex3_sh16_r2_b_104_104) & ex3_sh16_r3_b_104_104))
    ex3_sh_lvl3_105_105 <= (~((ex3_sh16_r1_b_105_105 & ex3_sh16_r2_b_105_105) & ex3_sh16_r3_b_105_105))
    ex3_sh_lvl3_106_106 <= (~((ex3_sh16_r1_b_106_106 & ex3_sh16_r2_b_106_106) & ex3_sh16_r3_b_106_106))
    ex3_sh_lvl3_107_107 <= (~((ex3_sh16_r1_b_107_107 & ex3_sh16_r2_b_107_107) & ex3_sh16_r3_b_107_107))
    ex3_sh_lvl3_108_108 <= (~((ex3_sh16_r1_b_108_108 & ex3_sh16_r2_b_108_108) & ex3_sh16_r3_b_108_108))
    ex3_sh_lvl3_109_109 <= (~((ex3_sh16_r1_b_109_109 & ex3_sh16_r2_b_109_109) & ex3_sh16_r3_b_109_109))
    ex3_sh_lvl3_110_110 <= (~((ex3_sh16_r1_b_110_110 & ex3_sh16_r2_b_110_110) & ex3_sh16_r3_b_110_110))
    ex3_sh_lvl3_111_111 <= (~((ex3_sh16_r1_b_111_111 & ex3_sh16_r2_b_111_111) & ex3_sh16_r3_b_111_111))
    ex3_sh_lvl3_112_112 <= (~((ex3_sh16_r1_b_112_112 & ex3_sh16_r2_b_112_112) & ex3_sh16_r3_b_112_112))
    ex3_sh_lvl3_113_113 <= (~((ex3_sh16_r1_b_113_113 & ex3_sh16_r2_b_113_113) & ex3_sh16_r3_b_113_113))
    ex3_sh_lvl3_114_114 <= (~((ex3_sh16_r1_b_114_114 & ex3_sh16_r2_b_114_114) & ex3_sh16_r3_b_114_114))
    ex3_sh_lvl3_115_115 <= (~((ex3_sh16_r1_b_115_115 & ex3_sh16_r2_b_115_115) & ex3_sh16_r3_b_115_115))
    ex3_sh_lvl3_116_116 <= (~((ex3_sh16_r1_b_116_116 & ex3_sh16_r2_b_116_116) & ex3_sh16_r3_b_116_116))
    ex3_sh_lvl3_117_117 <= (~((ex3_sh16_r1_b_117_117 & ex3_sh16_r2_b_117_117) & ex3_sh16_r3_b_117_117))
    ex3_sh_lvl3_118_118 <= (~((ex3_sh16_r1_b_118_118 & ex3_sh16_r2_b_118_118) & ex3_sh16_r3_b_118_118))
    ex3_sh_lvl3_119_119 <= (~((ex3_sh16_r1_b_119_119 & ex3_sh16_r2_b_119_119) & ex3_sh16_r3_b_119_119))
    ex3_sh_lvl3_120_120 <= (~((ex3_sh16_r1_b_120_120 & ex3_sh16_r2_b_120_120) & ex3_sh16_r3_b_120_120))
    ex3_sh_lvl3_121_121 <= (~((ex3_sh16_r1_b_121_121 & ex3_sh16_r2_b_121_121) & ex3_sh16_r3_b_121_121))
    ex3_sh_lvl3_122_122 <= (~((ex3_sh16_r1_b_122_122 & ex3_sh16_r2_b_122_122) & ex3_sh16_r3_b_122_122))
    ex3_sh_lvl3_123_123 <= (~((ex3_sh16_r1_b_123_123 & ex3_sh16_r2_b_123_123) & ex3_sh16_r3_b_123_123))
    ex3_sh_lvl3_124_124 <= (~((ex3_sh16_r1_b_124_124 & ex3_sh16_r2_b_124_124) & ex3_sh16_r3_b_124_124))
    ex3_sh_lvl3_125_125 <= (~((ex3_sh16_r1_b_125_125 & ex3_sh16_r2_b_125_125) & ex3_sh16_r3_b_125_125))
    ex3_sh_lvl3_126_126 <= (~((ex3_sh16_r1_b_126_126 & ex3_sh16_r2_b_126_126) & ex3_sh16_r3_b_126_126))
    ex3_sh_lvl3_127_127 <= (~((ex3_sh16_r1_b_127_127 & ex3_sh16_r2_b_127_127) & ex3_sh16_r3_b_127_127))
    ex3_sh_lvl3_128_128 <= (~((ex3_sh16_r1_b_128_128 & ex3_sh16_r2_b_128_128) & ex3_sh16_r3_b_128_128))
    ex3_sh_lvl3_129_129 <= (~((ex3_sh16_r1_b_129_129 & ex3_sh16_r2_b_129_129) & ex3_sh16_r3_b_129_129))
    ex3_sh_lvl3_130_130 <= (~((ex3_sh16_r1_b_130_130 & ex3_sh16_r2_b_130_130) & ex3_sh16_r3_b_130_130))
    ex3_sh_lvl3_131_131 <= (~((ex3_sh16_r1_b_131_131 & ex3_sh16_r2_b_131_131) & ex3_sh16_r3_b_131_131))
    ex3_sh_lvl3_132_132 <= (~((ex3_sh16_r1_b_132_132 & ex3_sh16_r2_b_132_132) & ex3_sh16_r3_b_132_132))
    ex3_sh_lvl3_133_133 <= (~((ex3_sh16_r1_b_133_133 & ex3_sh16_r2_b_133_133) & ex3_sh16_r3_b_133_133))
    ex3_sh_lvl3_134_134 <= (~((ex3_sh16_r1_b_134_134 & ex3_sh16_r2_b_134_134) & ex3_sh16_r3_b_134_134))
    ex3_sh_lvl3_135_135 <= (~((ex3_sh16_r1_b_135_135 & ex3_sh16_r2_b_135_135) & ex3_sh16_r3_b_135_135))
    ex3_sh_lvl3_136_136 <= (~((ex3_sh16_r1_b_136_136 & ex3_sh16_r2_b_136_136) & ex3_sh16_r3_b_136_136))
    ex3_sh_lvl3_137_137 <= (~((ex3_sh16_r1_b_137_137 & ex3_sh16_r2_b_137_137) & ex3_sh16_r3_b_137_137))
    ex3_sh_lvl3_138_138 <= (~((ex3_sh16_r1_b_138_138 & ex3_sh16_r2_b_138_138) & ex3_sh16_r3_b_138_138))
    ex3_sh_lvl3_139_139 <= (~((ex3_sh16_r1_b_139_139 & ex3_sh16_r2_b_139_139) & ex3_sh16_r3_b_139_139))
    ex3_sh_lvl3_140_140 <= (~((ex3_sh16_r1_b_140_140 & ex3_sh16_r2_b_140_140) & ex3_sh16_r3_b_140_140))
    ex3_sh_lvl3_141_141 <= (~((ex3_sh16_r1_b_141_141 & ex3_sh16_r2_b_141_141) & ex3_sh16_r3_b_141_141))
    ex3_sh_lvl3_142_142 <= (~((ex3_sh16_r1_b_142_142 & ex3_sh16_r2_b_142_142) & ex3_sh16_r3_b_142_142))
    ex3_sh_lvl3_143_143 <= (~((ex3_sh16_r1_b_143_143 & ex3_sh16_r2_b_143_143) & ex3_sh16_r3_b_143_143))
    ex3_sh_lvl3_144_144 <= (~((ex3_sh16_r1_b_144_144 & ex3_sh16_r2_b_144_144) & ex3_sh16_r3_b_144_144))
    ex3_sh_lvl3_145_145 <= (~((ex3_sh16_r1_b_145_145 & ex3_sh16_r2_b_145_145) & ex3_sh16_r3_b_145_145))
    ex3_sh_lvl3_146_146 <= (~((ex3_sh16_r1_b_146_146 & ex3_sh16_r2_b_146_146) & ex3_sh16_r3_b_146_146))
    ex3_sh_lvl3_147_147 <= (~((ex3_sh16_r1_b_147_147 & ex3_sh16_r2_b_147_147) & ex3_sh16_r3_b_147_147))
    ex3_sh_lvl3_148_148 <= (~((ex3_sh16_r1_b_148_148 & ex3_sh16_r2_b_148_148) & ex3_sh16_r3_b_148_148))
    ex3_sh_lvl3_149_149 <= (~((ex3_sh16_r1_b_149_149 & ex3_sh16_r2_b_149_149) & ex3_sh16_r3_b_149_149))
    ex3_sh_lvl3_150_150 <= (~((ex3_sh16_r1_b_150_150 & ex3_sh16_r2_b_150_150) & ex3_sh16_r3_b_150_150))
    ex3_sh_lvl3_151_151 <= (~((ex3_sh16_r1_b_151_151 & ex3_sh16_r2_b_151_151) & ex3_sh16_r3_b_151_151))
    ex3_sh_lvl3_152_152 <= (~((ex3_sh16_r1_b_152_152 & ex3_sh16_r2_b_152_152) & ex3_sh16_r3_b_152_152))
    ex3_sh_lvl3_153_153 <= (~((ex3_sh16_r1_b_153_153 & ex3_sh16_r2_b_153_153) & ex3_sh16_r3_b_153_153))
    ex3_sh_lvl3_154_154 <= (~((ex3_sh16_r1_b_154_154 & ex3_sh16_r2_b_154_154) & ex3_sh16_r3_b_154_154))
    ex3_sh_lvl3_155_155 <= (~((ex3_sh16_r1_b_155_155 & ex3_sh16_r2_b_155_155) & ex3_sh16_r3_b_155_155))
    ex3_sh_lvl3_156_156 <= (~((ex3_sh16_r1_b_156_156 & ex3_sh16_r2_b_156_156) & ex3_sh16_r3_b_156_156))
    ex3_sh_lvl3_157_157 <= (~((ex3_sh16_r1_b_157_157 & ex3_sh16_r2_b_157_157) & ex3_sh16_r3_b_157_157))
    ex3_sh_lvl3_158_158 <= (~((ex3_sh16_r1_b_158_158 & ex3_sh16_r2_b_158_158) & ex3_sh16_r3_b_158_158))
    ex3_sh_lvl3_159_159 <= (~((ex3_sh16_r1_b_159_159 & ex3_sh16_r2_b_159_159) & ex3_sh16_r3_b_159_159))
    ex3_sh_lvl3_160_160 <= (~((ex3_sh16_r1_b_160_160 & ex3_sh16_r2_b_160_160) & ex3_sh16_r3_b_160_160))
    ex3_sh_lvl3_161_161 <= (~((ex3_sh16_r1_b_161_161 & ex3_sh16_r2_b_161_161) & ex3_sh16_r3_b_161_161))
    ex3_sh_lvl3_162_162 <= (~((ex3_sh16_r1_b_162_162 & ex3_sh16_r2_b_162_162) & ex3_sh16_r3_b_162_162))
    ex3_sh_lvl3 <= cat(
      ex3_sh_lvl3_162_162, ex3_sh_lvl3_161_161, ex3_sh_lvl3_160_160, ex3_sh_lvl3_159_159,
      ex3_sh_lvl3_158_158, ex3_sh_lvl3_157_157, ex3_sh_lvl3_156_156, ex3_sh_lvl3_155_155,
      ex3_sh_lvl3_154_154, ex3_sh_lvl3_153_153, ex3_sh_lvl3_152_152, ex3_sh_lvl3_151_151,
      ex3_sh_lvl3_150_150, ex3_sh_lvl3_149_149, ex3_sh_lvl3_148_148, ex3_sh_lvl3_147_147,
      ex3_sh_lvl3_146_146, ex3_sh_lvl3_145_145, ex3_sh_lvl3_144_144, ex3_sh_lvl3_143_143,
      ex3_sh_lvl3_142_142, ex3_sh_lvl3_141_141, ex3_sh_lvl3_140_140, ex3_sh_lvl3_139_139,
      ex3_sh_lvl3_138_138, ex3_sh_lvl3_137_137, ex3_sh_lvl3_136_136, ex3_sh_lvl3_135_135,
      ex3_sh_lvl3_134_134, ex3_sh_lvl3_133_133, ex3_sh_lvl3_132_132, ex3_sh_lvl3_131_131,
      ex3_sh_lvl3_130_130, ex3_sh_lvl3_129_129, ex3_sh_lvl3_128_128, ex3_sh_lvl3_127_127,
      ex3_sh_lvl3_126_126, ex3_sh_lvl3_125_125, ex3_sh_lvl3_124_124, ex3_sh_lvl3_123_123,
      ex3_sh_lvl3_122_122, ex3_sh_lvl3_121_121, ex3_sh_lvl3_120_120, ex3_sh_lvl3_119_119,
      ex3_sh_lvl3_118_118, ex3_sh_lvl3_117_117, ex3_sh_lvl3_116_116, ex3_sh_lvl3_115_115,
      ex3_sh_lvl3_114_114, ex3_sh_lvl3_113_113, ex3_sh_lvl3_112_112, ex3_sh_lvl3_111_111,
      ex3_sh_lvl3_110_110, ex3_sh_lvl3_109_109, ex3_sh_lvl3_108_108, ex3_sh_lvl3_107_107,
      ex3_sh_lvl3_106_106, ex3_sh_lvl3_105_105, ex3_sh_lvl3_104_104, ex3_sh_lvl3_103_103,
      ex3_sh_lvl3_102_102, ex3_sh_lvl3_101_101, ex3_sh_lvl3_100_100, ex3_sh_lvl3_99_99,
      ex3_sh_lvl3_98_98, ex3_sh_lvl3_97_97, ex3_sh_lvl3_96_96, ex3_sh_lvl3_95_95, ex3_sh_lvl3_94_94,
      ex3_sh_lvl3_93_93, ex3_sh_lvl3_92_92, ex3_sh_lvl3_91_91, ex3_sh_lvl3_90_90, ex3_sh_lvl3_89_89,
      ex3_sh_lvl3_88_88, ex3_sh_lvl3_87_87, ex3_sh_lvl3_86_86, ex3_sh_lvl3_85_85, ex3_sh_lvl3_84_84,
      ex3_sh_lvl3_83_83, ex3_sh_lvl3_82_82, ex3_sh_lvl3_81_81, ex3_sh_lvl3_80_80, ex3_sh_lvl3_79_79,
      ex3_sh_lvl3_78_78, ex3_sh_lvl3_77_77, ex3_sh_lvl3_76_76, ex3_sh_lvl3_75_75, ex3_sh_lvl3_74_74,
      ex3_sh_lvl3_73_73, ex3_sh_lvl3_72_72, ex3_sh_lvl3_71_71, ex3_sh_lvl3_70_70, ex3_sh_lvl3_69_69,
      ex3_sh_lvl3_68_68, ex3_sh_lvl3_67_67, ex3_sh_lvl3_66_66, ex3_sh_lvl3_65_65, ex3_sh_lvl3_64_64,
      ex3_sh_lvl3_63_63, ex3_sh_lvl3_62_62, ex3_sh_lvl3_61_61, ex3_sh_lvl3_60_60, ex3_sh_lvl3_59_59,
      ex3_sh_lvl3_58_58, ex3_sh_lvl3_57_57, ex3_sh_lvl3_56_56, ex3_sh_lvl3_55_55, ex3_sh_lvl3_54_54,
      ex3_sh_lvl3_53_53, ex3_sh_lvl3_52_52, ex3_sh_lvl3_51_51, ex3_sh_lvl3_50_50, ex3_sh_lvl3_49_49,
      ex3_sh_lvl3_48_48, ex3_sh_lvl3_47_47, ex3_sh_lvl3_46_46, ex3_sh_lvl3_45_45, ex3_sh_lvl3_44_44,
      ex3_sh_lvl3_43_43, ex3_sh_lvl3_42_42, ex3_sh_lvl3_41_41, ex3_sh_lvl3_40_40, ex3_sh_lvl3_39_39,
      ex3_sh_lvl3_38_38, ex3_sh_lvl3_37_37, ex3_sh_lvl3_36_36, ex3_sh_lvl3_35_35, ex3_sh_lvl3_34_34,
      ex3_sh_lvl3_33_33, ex3_sh_lvl3_32_32, ex3_sh_lvl3_31_31, ex3_sh_lvl3_30_30, ex3_sh_lvl3_29_29,
      ex3_sh_lvl3_28_28, ex3_sh_lvl3_27_27, ex3_sh_lvl3_26_26, ex3_sh_lvl3_25_25, ex3_sh_lvl3_24_24,
      ex3_sh_lvl3_23_23, ex3_sh_lvl3_22_22, ex3_sh_lvl3_21_21, ex3_sh_lvl3_20_20, ex3_sh_lvl3_19_19,
      ex3_sh_lvl3_18_18, ex3_sh_lvl3_17_17, ex3_sh_lvl3_16_16, ex3_sh_lvl3_15_15, ex3_sh_lvl3_14_14,
      ex3_sh_lvl3_13_13, ex3_sh_lvl3_12_12, ex3_sh_lvl3_11_11, ex3_sh_lvl3_10_10, ex3_sh_lvl3_9_9,
      ex3_sh_lvl3_8_8, ex3_sh_lvl3_7_7, ex3_sh_lvl3_6_6, ex3_sh_lvl3_5_5, ex3_sh_lvl3_4_4,
      ex3_sh_lvl3_3_3, ex3_sh_lvl3_2_2, ex3_sh_lvl3_1_1, ex3_sh_lvl3_0_0
    )
  end
end
