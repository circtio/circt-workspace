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
# //********************************************************************
# //*
# //* TITLE: IU Microcode Code
# //*
# //* NAME: iuq_uc_rom_odd.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_uc_rom_odd.v:42 (fixed configuration)
class IuqUcRomOdd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_uc_rom_odd"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_func_sl_thold_0_b
  input :pc_iu_sg_0
  input :force_t
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out
  input :rom_act
  input :rom_addr, width: 10
  output :rom_data, width: 72

  wire :rom_instr_pt, width: 200
  wire :count_src, width: 3
  wire :cr_bf2fxm
  wire :ep
  wire :ext_rt
  wire :ext_s1
  wire :ext_s2
  wire :ext_s3
  wire :loop_addr, width: 10
  wire :loop_begin
  wire :loop_end
  wire :loop_init, width: 3
  wire :sel0_5
  wire :sel11_15, width: 2
  wire :sel16_20, width: 2
  wire :sel21_25, width: 2
  wire :sel26_30
  wire :sel31
  wire :sel6_10, width: 2
  wire :skip_cond
  wire :skip_nop
  wire :skip_zero
  wire :template, width: 32
  wire :ucode_end
  wire :ucode_end_early
  wire :rom_addr_d, width: 10
  wire :rom_addr_l2, width: 10
  wire :siv, width: 10
  wire :sov, width: 10
  wire :rom_addr_latch_scout, width: 10
  wire :rom_instr_pt_0_0
  wire :rom_instr_pt_1_1
  wire :rom_instr_pt_2_2
  wire :rom_instr_pt_3_3
  wire :rom_instr_pt_4_4
  wire :rom_instr_pt_5_5
  wire :rom_instr_pt_6_6
  wire :rom_instr_pt_7_7
  wire :rom_instr_pt_8_8
  wire :rom_instr_pt_9_9
  wire :rom_instr_pt_10_10
  wire :rom_instr_pt_11_11
  wire :rom_instr_pt_12_12
  wire :rom_instr_pt_13_13
  wire :rom_instr_pt_14_14
  wire :rom_instr_pt_15_15
  wire :rom_instr_pt_16_16
  wire :rom_instr_pt_17_17
  wire :rom_instr_pt_18_18
  wire :rom_instr_pt_19_19
  wire :rom_instr_pt_20_20
  wire :rom_instr_pt_21_21
  wire :rom_instr_pt_22_22
  wire :rom_instr_pt_23_23
  wire :rom_instr_pt_24_24
  wire :rom_instr_pt_25_25
  wire :rom_instr_pt_26_26
  wire :rom_instr_pt_27_27
  wire :rom_instr_pt_28_28
  wire :rom_instr_pt_29_29
  wire :rom_instr_pt_30_30
  wire :rom_instr_pt_31_31
  wire :rom_instr_pt_32_32
  wire :rom_instr_pt_33_33
  wire :rom_instr_pt_34_34
  wire :rom_instr_pt_35_35
  wire :rom_instr_pt_36_36
  wire :rom_instr_pt_37_37
  wire :rom_instr_pt_38_38
  wire :rom_instr_pt_39_39
  wire :rom_instr_pt_40_40
  wire :rom_instr_pt_41_41
  wire :rom_instr_pt_42_42
  wire :rom_instr_pt_43_43
  wire :rom_instr_pt_44_44
  wire :rom_instr_pt_45_45
  wire :rom_instr_pt_46_46
  wire :rom_instr_pt_47_47
  wire :rom_instr_pt_48_48
  wire :rom_instr_pt_49_49
  wire :rom_instr_pt_50_50
  wire :rom_instr_pt_51_51
  wire :rom_instr_pt_52_52
  wire :rom_instr_pt_53_53
  wire :rom_instr_pt_54_54
  wire :rom_instr_pt_55_55
  wire :rom_instr_pt_56_56
  wire :rom_instr_pt_57_57
  wire :rom_instr_pt_58_58
  wire :rom_instr_pt_59_59
  wire :rom_instr_pt_60_60
  wire :rom_instr_pt_61_61
  wire :rom_instr_pt_62_62
  wire :rom_instr_pt_63_63
  wire :rom_instr_pt_64_64
  wire :rom_instr_pt_65_65
  wire :rom_instr_pt_66_66
  wire :rom_instr_pt_67_67
  wire :rom_instr_pt_68_68
  wire :rom_instr_pt_69_69
  wire :rom_instr_pt_70_70
  wire :rom_instr_pt_71_71
  wire :rom_instr_pt_72_72
  wire :rom_instr_pt_73_73
  wire :rom_instr_pt_74_74
  wire :rom_instr_pt_75_75
  wire :rom_instr_pt_76_76
  wire :rom_instr_pt_77_77
  wire :rom_instr_pt_78_78
  wire :rom_instr_pt_79_79
  wire :rom_instr_pt_80_80
  wire :rom_instr_pt_81_81
  wire :rom_instr_pt_82_82
  wire :rom_instr_pt_83_83
  wire :rom_instr_pt_84_84
  wire :rom_instr_pt_85_85
  wire :rom_instr_pt_86_86
  wire :rom_instr_pt_87_87
  wire :rom_instr_pt_88_88
  wire :rom_instr_pt_89_89
  wire :rom_instr_pt_90_90
  wire :rom_instr_pt_91_91
  wire :rom_instr_pt_92_92
  wire :rom_instr_pt_93_93
  wire :rom_instr_pt_94_94
  wire :rom_instr_pt_95_95
  wire :rom_instr_pt_96_96
  wire :rom_instr_pt_97_97
  wire :rom_instr_pt_98_98
  wire :rom_instr_pt_99_99
  wire :rom_instr_pt_100_100
  wire :rom_instr_pt_101_101
  wire :rom_instr_pt_102_102
  wire :rom_instr_pt_103_103
  wire :rom_instr_pt_104_104
  wire :rom_instr_pt_105_105
  wire :rom_instr_pt_106_106
  wire :rom_instr_pt_107_107
  wire :rom_instr_pt_108_108
  wire :rom_instr_pt_109_109
  wire :rom_instr_pt_110_110
  wire :rom_instr_pt_111_111
  wire :rom_instr_pt_112_112
  wire :rom_instr_pt_113_113
  wire :rom_instr_pt_114_114
  wire :rom_instr_pt_115_115
  wire :rom_instr_pt_116_116
  wire :rom_instr_pt_117_117
  wire :rom_instr_pt_118_118
  wire :rom_instr_pt_119_119
  wire :rom_instr_pt_120_120
  wire :rom_instr_pt_121_121
  wire :rom_instr_pt_122_122
  wire :rom_instr_pt_123_123
  wire :rom_instr_pt_124_124
  wire :rom_instr_pt_125_125
  wire :rom_instr_pt_126_126
  wire :rom_instr_pt_127_127
  wire :rom_instr_pt_128_128
  wire :rom_instr_pt_129_129
  wire :rom_instr_pt_130_130
  wire :rom_instr_pt_131_131
  wire :rom_instr_pt_132_132
  wire :rom_instr_pt_133_133
  wire :rom_instr_pt_134_134
  wire :rom_instr_pt_135_135
  wire :rom_instr_pt_136_136
  wire :rom_instr_pt_137_137
  wire :rom_instr_pt_138_138
  wire :rom_instr_pt_139_139
  wire :rom_instr_pt_140_140
  wire :rom_instr_pt_141_141
  wire :rom_instr_pt_142_142
  wire :rom_instr_pt_143_143
  wire :rom_instr_pt_144_144
  wire :rom_instr_pt_145_145
  wire :rom_instr_pt_146_146
  wire :rom_instr_pt_147_147
  wire :rom_instr_pt_148_148
  wire :rom_instr_pt_149_149
  wire :rom_instr_pt_150_150
  wire :rom_instr_pt_151_151
  wire :rom_instr_pt_152_152
  wire :rom_instr_pt_153_153
  wire :rom_instr_pt_154_154
  wire :rom_instr_pt_155_155
  wire :rom_instr_pt_156_156
  wire :rom_instr_pt_157_157
  wire :rom_instr_pt_158_158
  wire :rom_instr_pt_159_159
  wire :rom_instr_pt_160_160
  wire :rom_instr_pt_161_161
  wire :rom_instr_pt_162_162
  wire :rom_instr_pt_163_163
  wire :rom_instr_pt_164_164
  wire :rom_instr_pt_165_165
  wire :rom_instr_pt_166_166
  wire :rom_instr_pt_167_167
  wire :rom_instr_pt_168_168
  wire :rom_instr_pt_169_169
  wire :rom_instr_pt_170_170
  wire :rom_instr_pt_171_171
  wire :rom_instr_pt_172_172
  wire :rom_instr_pt_173_173
  wire :rom_instr_pt_174_174
  wire :rom_instr_pt_175_175
  wire :rom_instr_pt_176_176
  wire :rom_instr_pt_177_177
  wire :rom_instr_pt_178_178
  wire :rom_instr_pt_179_179
  wire :rom_instr_pt_180_180
  wire :rom_instr_pt_181_181
  wire :rom_instr_pt_182_182
  wire :rom_instr_pt_183_183
  wire :rom_instr_pt_184_184
  wire :rom_instr_pt_185_185
  wire :rom_instr_pt_186_186
  wire :rom_instr_pt_187_187
  wire :rom_instr_pt_188_188
  wire :rom_instr_pt_189_189
  wire :rom_instr_pt_190_190
  wire :rom_instr_pt_191_191
  wire :rom_instr_pt_192_192
  wire :rom_instr_pt_193_193
  wire :rom_instr_pt_194_194
  wire :rom_instr_pt_195_195
  wire :rom_instr_pt_196_196
  wire :rom_instr_pt_197_197
  wire :rom_instr_pt_198_198
  wire :rom_instr_pt_199_199
  wire :template_0_0
  wire :template_1_1
  wire :template_2_2
  wire :template_3_3
  wire :template_4_4
  wire :template_5_5
  wire :template_6_6
  wire :template_7_7
  wire :template_8_8
  wire :template_9_9
  wire :template_10_10
  wire :template_11_11
  wire :template_12_12
  wire :template_13_13
  wire :template_14_14
  wire :template_15_15
  wire :template_16_16
  wire :template_17_17
  wire :template_18_18
  wire :template_20_20
  wire :template_21_21
  wire :template_22_22
  wire :template_26_26
  wire :template_27_27
  wire :template_28_28
  wire :template_29_29
  wire :template_30_30
  wire :template_31_31
  wire :count_src_0_0
  wire :count_src_1_1
  wire :count_src_2_2
  wire :sel6_10_0_0
  wire :sel6_10_1_1
  wire :sel11_15_0_0
  wire :sel11_15_1_1
  wire :sel16_20_0_0
  wire :sel16_20_1_1
  wire :sel21_25_0_0
  wire :loop_addr_1_1
  wire :loop_addr_2_2
  wire :loop_addr_3_3
  wire :loop_addr_4_4
  wire :loop_addr_5_5
  wire :loop_addr_6_6
  wire :loop_addr_7_7
  wire :loop_addr_8_8
  wire :loop_addr_9_9

  instance :rom_addr_latch, TriRlmregP279
  port :vdd => [:rom_addr_latch, :vd]
  port :gnd => [:rom_addr_latch, :gd]
  port :clk => [:rom_addr_latch, :clk]
  port :rst => [:rom_addr_latch, :rst]
  port :rom_act => [:rom_addr_latch, :act]
  port :force_t => [:rom_addr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:rom_addr_latch, :thold_b]
  port :d_mode => [:rom_addr_latch, :d_mode]
  port :pc_iu_sg_0 => [:rom_addr_latch, :sg]
  port :delay_lclkr => [:rom_addr_latch, :delay_lclkr]
  port :mpw1_b => [:rom_addr_latch, :mpw1_b]
  port :mpw2_b => [:rom_addr_latch, :mpw2_b]
  port :siv => [:rom_addr_latch, :scin]
  port :rom_addr_d => [:rom_addr_latch, :din]
  port [:rom_addr_latch, :scout] => :rom_addr_latch_scout
  port [:rom_addr_latch, :dout] => :rom_addr_l2

  behavior do
    _ucode_end_1 = ((((rom_instr_pt_102_102 | rom_instr_pt_93_93) | rom_instr_pt_80_80) | rom_instr_pt_72_72) | rom_instr_pt_71_71)
    _ucode_end_2 = ((((_ucode_end_1 | rom_instr_pt_69_69) | rom_instr_pt_44_44) | rom_instr_pt_41_41) | rom_instr_pt_38_38)
    ucode_end <= (((_ucode_end_2 | rom_instr_pt_36_36) | rom_instr_pt_25_25) | rom_instr_pt_22_22)
    ucode_end_early <= ((rom_instr_pt_89_89 | rom_instr_pt_16_16) | rom_instr_pt_14_14)
    loop_begin <= lit(0, width: 1)
    _loop_end_3 = ((((rom_instr_pt_163_163 | rom_instr_pt_136_136) | rom_instr_pt_135_135) | rom_instr_pt_131_131) | rom_instr_pt_74_74)
    loop_end <= (_loop_end_3 | rom_instr_pt_70_70)
    _ext_rt_4 = ((((rom_instr_pt_189_189 | rom_instr_pt_182_182) | rom_instr_pt_172_172) | rom_instr_pt_167_167) | rom_instr_pt_155_155)
    _ext_rt_5 = ((((_ext_rt_4 | rom_instr_pt_153_153) | rom_instr_pt_145_145) | rom_instr_pt_133_133) | rom_instr_pt_115_115)
    _ext_rt_6 = ((((_ext_rt_5 | rom_instr_pt_113_113) | rom_instr_pt_98_98) | rom_instr_pt_85_85) | rom_instr_pt_82_82)
    _ext_rt_7 = ((((_ext_rt_6 | rom_instr_pt_64_64) | rom_instr_pt_63_63) | rom_instr_pt_56_56) | rom_instr_pt_54_54)
    _ext_rt_8 = ((((_ext_rt_7 | rom_instr_pt_50_50) | rom_instr_pt_42_42) | rom_instr_pt_40_40) | rom_instr_pt_39_39)
    ext_rt <= (((_ext_rt_8 | rom_instr_pt_26_26) | rom_instr_pt_10_10) | rom_instr_pt_3_3)
    _ext_s1_9 = ((((rom_instr_pt_167_167 | rom_instr_pt_164_164) | rom_instr_pt_155_155) | rom_instr_pt_145_145) | rom_instr_pt_137_137)
    _ext_s1_10 = ((((_ext_s1_9 | rom_instr_pt_133_133) | rom_instr_pt_126_126) | rom_instr_pt_115_115) | rom_instr_pt_104_104)
    _ext_s1_11 = ((((_ext_s1_10 | rom_instr_pt_99_99) | rom_instr_pt_85_85) | rom_instr_pt_82_82) | rom_instr_pt_65_65)
    _ext_s1_12 = ((((_ext_s1_11 | rom_instr_pt_64_64) | rom_instr_pt_63_63) | rom_instr_pt_56_56) | rom_instr_pt_50_50)
    _ext_s1_13 = ((((_ext_s1_12 | rom_instr_pt_49_49) | rom_instr_pt_48_48) | rom_instr_pt_43_43) | rom_instr_pt_40_40)
    _ext_s1_14 = ((((_ext_s1_13 | rom_instr_pt_27_27) | rom_instr_pt_21_21) | rom_instr_pt_18_18) | rom_instr_pt_15_15)
    ext_s1 <= (_ext_s1_14 | rom_instr_pt_11_11)
    _ext_s2_15 = ((((rom_instr_pt_193_193 | rom_instr_pt_164_164) | rom_instr_pt_155_155) | rom_instr_pt_153_153) | rom_instr_pt_148_148)
    _ext_s2_16 = ((((_ext_s2_15 | rom_instr_pt_133_133) | rom_instr_pt_113_113) | rom_instr_pt_85_85) | rom_instr_pt_63_63)
    _ext_s2_17 = ((((_ext_s2_16 | rom_instr_pt_62_62) | rom_instr_pt_54_54) | rom_instr_pt_44_44) | rom_instr_pt_42_42)
    ext_s2 <= ((_ext_s2_17 | rom_instr_pt_21_21) | rom_instr_pt_2_2)
    _ext_s3_18 = ((((rom_instr_pt_178_178 | rom_instr_pt_84_84) | rom_instr_pt_39_39) | rom_instr_pt_32_32) | rom_instr_pt_18_18)
    ext_s3 <= ((_ext_s3_18 | rom_instr_pt_7_7) | rom_instr_pt_3_3)
    sel0_5 <= rom_instr_pt_44_44
    _sel26_30_19 = ((((rom_instr_pt_198_198 | rom_instr_pt_195_195) | rom_instr_pt_174_174) | rom_instr_pt_103_103) | rom_instr_pt_101_101)
    _sel26_30_20 = ((((_sel26_30_19 | rom_instr_pt_80_80) | rom_instr_pt_44_44) | rom_instr_pt_41_41) | rom_instr_pt_38_38)
    sel26_30 <= ((_sel26_30_20 | rom_instr_pt_37_37) | rom_instr_pt_32_32)
    _sel31_21 = ((((_sel26_30_19 | rom_instr_pt_81_81) | rom_instr_pt_60_60) | rom_instr_pt_46_46) | rom_instr_pt_44_44)
    sel31 <= ((_sel31_21 | rom_instr_pt_41_41) | rom_instr_pt_37_37)
    cr_bf2fxm <= rom_instr_pt_35_35
    _skip_cond_22 = ((((rom_instr_pt_156_156 | rom_instr_pt_153_153) | rom_instr_pt_148_148) | rom_instr_pt_142_142) | rom_instr_pt_126_126)
    _skip_cond_23 = ((((_skip_cond_22 | rom_instr_pt_117_117) | rom_instr_pt_96_96) | rom_instr_pt_88_88) | rom_instr_pt_83_83)
    skip_cond <= (_skip_cond_23 | rom_instr_pt_62_62)
    skip_zero <= lit(0, width: 1)
    _skip_nop_24 = ((((rom_instr_pt_187_187 | rom_instr_pt_185_185) | rom_instr_pt_166_166) | rom_instr_pt_125_125) | rom_instr_pt_107_107)
    skip_nop <= ((_skip_nop_24 | rom_instr_pt_67_67) | rom_instr_pt_13_13)
    ep <= ((((rom_instr_pt_193_193 | rom_instr_pt_178_178) | rom_instr_pt_159_159) | rom_instr_pt_84_84) | rom_instr_pt_54_54)
    rom_addr_d <= rom_addr
    rom_data <= cat(
      template, ucode_end, ucode_end_early, loop_begin, loop_end, count_src, ext_rt, ext_s1, ext_s2,
      ext_s3, sel0_5, sel6_10, sel11_15, sel16_20, sel21_25, sel26_30, sel31, cr_bf2fxm, skip_cond,
      skip_zero, skip_nop, loop_addr, loop_init, ep
    )
    siv <= cat(sov[8..0], scan_in)
    scan_out <= sov[9]
    sov <= rom_addr_latch_scout
    rom_instr_pt_0_0 <= (rom_addr_l2[9] == lit(1, width: 1))
    rom_instr_pt_1_1 <= (rom_addr_l2[7] == lit(0, width: 1))
    rom_instr_pt_2_2 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6]) == lit(1, width: 3))
    rom_instr_pt_3_3 <= (cat(rom_addr_l2[8], rom_addr_l2[5]) == lit(3, width: 2))
    rom_instr_pt_4_4 <= (cat(rom_addr_l2[6], rom_addr_l2[5]) == lit(3, width: 2))
    rom_instr_pt_5_5 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5]) == lit(7, width: 3))
    rom_instr_pt_6_6 <= (cat(rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5]) == lit(8, width: 4))
    rom_instr_pt_7_7 <= (cat(rom_addr_l2[6], rom_addr_l2[4]) == lit(3, width: 2))
    rom_instr_pt_8_8 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[4]) == lit(11, width: 5))
    rom_instr_pt_9_9 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4]) == lit(15, width: 4))
    rom_instr_pt_10_10 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4]) == lit(9, width: 5))
    rom_instr_pt_11_11 <= (cat(rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4]) == lit(14, width: 4))
    rom_instr_pt_12_12 <= (cat(rom_addr_l2[8], rom_addr_l2[5], rom_addr_l2[4]) == lit(0, width: 3))
    _rom_instr_pt_13_13_25 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4]
    )
    rom_instr_pt_13_13 <= (_rom_instr_pt_13_13_25 == lit(12, width: 6))
    rom_instr_pt_14_14 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[3]) == lit(3, width: 3))
    rom_instr_pt_15_15 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[3]) == lit(7, width: 4))
    rom_instr_pt_16_16 <= (cat(rom_addr_l2[7], rom_addr_l2[3]) == lit(1, width: 2))
    rom_instr_pt_17_17 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[3]) == lit(1, width: 4))
    rom_instr_pt_18_18 <= (cat(rom_addr_l2[9], rom_addr_l2[6], rom_addr_l2[3]) == lit(7, width: 3))
    rom_instr_pt_19_19 <= (cat(rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3]) == lit(15, width: 4))
    rom_instr_pt_20_20 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3]) == lit(31, width: 5))
    rom_instr_pt_21_21 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[5], rom_addr_l2[3]) == lit(11, width: 4))
    rom_instr_pt_22_22 <= (cat(rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3]) == lit(11, width: 4))
    rom_instr_pt_23_23 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3]) == lit(19, width: 5))
    rom_instr_pt_24_24 <= (cat(rom_addr_l2[5], rom_addr_l2[3]) == lit(1, width: 2))
    rom_instr_pt_25_25 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3]) == lit(9, width: 5))
    rom_instr_pt_26_26 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3]) == lit(1, width: 4))
    rom_instr_pt_27_27 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[4], rom_addr_l2[3]) == lit(27, width: 5))
    rom_instr_pt_28_28 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[4], rom_addr_l2[3]) == lit(23, width: 5))
    rom_instr_pt_29_29 <= (cat(rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3]) == lit(31, width: 5))
    rom_instr_pt_30_30 <= (cat(rom_addr_l2[9], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3]) == lit(31, width: 5))
    _rom_instr_pt_31_31_26 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3]
    )
    rom_instr_pt_31_31 <= (_rom_instr_pt_31_31_26 == lit(19, width: 6))
    rom_instr_pt_32_32 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[4], rom_addr_l2[3]) == lit(13, width: 5))
    rom_instr_pt_33_33 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[4], rom_addr_l2[3]) == lit(25, width: 5))
    rom_instr_pt_34_34 <= (cat(rom_addr_l2[9], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3]) == lit(13, width: 4))
    rom_instr_pt_35_35 <= (cat(rom_addr_l2[8], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3]) == lit(13, width: 4))
    rom_instr_pt_36_36 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3]) == lit(5, width: 5))
    rom_instr_pt_37_37 <= (_rom_instr_pt_31_31_26 == lit(17, width: 6))
    rom_instr_pt_38_38 <= (cat(rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3]) == lit(14, width: 4))
    rom_instr_pt_39_39 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3]) == lit(2, width: 3))
    rom_instr_pt_40_40 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3]) == lit(28, width: 5))
    rom_instr_pt_41_41 <= (cat(rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3]) == lit(14, width: 4))
    rom_instr_pt_42_42 <= (cat(rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3]) == lit(10, width: 4))
    rom_instr_pt_43_43 <= (cat(rom_addr_l2[9], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3]) == lit(2, width: 4))
    rom_instr_pt_44_44 <= (cat(rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3]) == lit(16, width: 5))
    _rom_instr_pt_45_45_27 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3]
    )
    rom_instr_pt_45_45 <= (_rom_instr_pt_45_45_27 == lit(22, width: 6))
    rom_instr_pt_46_46 <= (cat(rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[4], rom_addr_l2[3]) == lit(28, width: 5))
    rom_instr_pt_47_47 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3]) == lit(20, width: 5))
    rom_instr_pt_48_48 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[2]) == lit(3, width: 3))
    rom_instr_pt_49_49 <= (cat(rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[2]) == lit(3, width: 3))
    rom_instr_pt_50_50 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[2]) == lit(27, width: 5))
    rom_instr_pt_51_51 <= (cat(rom_addr_l2[8], rom_addr_l2[3], rom_addr_l2[2]) == lit(7, width: 3))
    rom_instr_pt_52_52 <= (cat(rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[2]) == lit(15, width: 4))
    rom_instr_pt_53_53 <= (cat(rom_addr_l2[6], rom_addr_l2[2]) == lit(0, width: 2))
    _rom_instr_pt_54_54_28 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[2]
    )
    rom_instr_pt_54_54 <= (_rom_instr_pt_54_54_28 == lit(2, width: 6))
    rom_instr_pt_55_55 <= (cat(rom_addr_l2[3], rom_addr_l2[2]) == lit(2, width: 2))
    rom_instr_pt_56_56 <= (cat(rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2]) == lit(14, width: 5))
    _rom_instr_pt_57_57_29 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2]
    )
    rom_instr_pt_57_57 <= (_rom_instr_pt_57_57_29 == lit(14, width: 6))
    rom_instr_pt_58_58 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[2]) == lit(6, width: 5))
    rom_instr_pt_59_59 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2]) == lit(12, width: 5))
    _rom_instr_pt_60_60_30 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[2]
    )
    rom_instr_pt_60_60 <= (_rom_instr_pt_60_60_30 == lit(56, width: 6))
    _rom_instr_pt_61_61_31 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3],
      rom_addr_l2[2]
    )
    rom_instr_pt_61_61 <= (_rom_instr_pt_61_61_31 == lit(56, width: 7))
    rom_instr_pt_62_62 <= (_rom_instr_pt_61_61_31 == lit(40, width: 7))
    rom_instr_pt_63_63 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[2]) == lit(0, width: 5))
    _rom_instr_pt_64_64_32 = cat(
      rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[2]
    )
    rom_instr_pt_64_64 <= (_rom_instr_pt_64_64_32 == lit(0, width: 6))
    rom_instr_pt_65_65 <= (cat(rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[1]) == lit(3, width: 3))
    rom_instr_pt_66_66 <= (cat(rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[1]) == lit(7, width: 3))
    rom_instr_pt_67_67 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[1]) == lit(15, width: 5))
    _rom_instr_pt_68_68_33 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[1]
    )
    rom_instr_pt_68_68 <= (_rom_instr_pt_68_68_33 == lit(3, width: 6))
    rom_instr_pt_69_69 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[4], rom_addr_l2[1]) == lit(29, width: 5))
    rom_instr_pt_70_70 <= (cat(rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[1]) == lit(13, width: 4))
    rom_instr_pt_71_71 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[3], rom_addr_l2[1]) == lit(15, width: 4))
    rom_instr_pt_72_72 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[3], rom_addr_l2[1]) == lit(3, width: 4))
    rom_instr_pt_73_73 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[1]) == lit(31, width: 5))
    rom_instr_pt_74_74 <= (cat(rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[1]) == lit(3, width: 4))
    rom_instr_pt_75_75 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[1]) == lit(15, width: 5))
    rom_instr_pt_76_76 <= (cat(rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[1]) == lit(31, width: 5))
    rom_instr_pt_77_77 <= (cat(rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[1]) == lit(3, width: 4))
    rom_instr_pt_78_78 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[1]) == lit(31, width: 5))
    _rom_instr_pt_79_79_34 = cat(
      rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[1]
    )
    rom_instr_pt_79_79 <= (_rom_instr_pt_79_79_34 == lit(7, width: 6))
    rom_instr_pt_80_80 <= (cat(rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[1]) == lit(3, width: 3))
    rom_instr_pt_81_81 <= (cat(rom_addr_l2[9], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[1]) == lit(11, width: 4))
    rom_instr_pt_82_82 <= (cat(rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[1]) == lit(9, width: 4))
    rom_instr_pt_83_83 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[2], rom_addr_l2[1]) == lit(11, width: 4))
    rom_instr_pt_84_84 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[2], rom_addr_l2[1]) == lit(31, width: 5))
    rom_instr_pt_85_85 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[2], rom_addr_l2[1]) == lit(7, width: 4))
    rom_instr_pt_86_86 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[2], rom_addr_l2[1]) == lit(27, width: 5))
    rom_instr_pt_87_87 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[2], rom_addr_l2[1]) == lit(19, width: 5))
    rom_instr_pt_88_88 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[2], rom_addr_l2[1]) == lit(7, width: 5))
    rom_instr_pt_89_89 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[2], rom_addr_l2[1]) == lit(3, width: 4))
    rom_instr_pt_90_90 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[2], rom_addr_l2[1]) == lit(19, width: 5))
    _rom_instr_pt_91_91_35 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_91_91 <= (_rom_instr_pt_91_91_35 == lit(3, width: 6))
    _rom_instr_pt_92_92_36 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_92_92 <= (_rom_instr_pt_92_92_36 == lit(23, width: 6))
    rom_instr_pt_93_93 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[2], rom_addr_l2[1]) == lit(31, width: 5))
    rom_instr_pt_94_94 <= (_rom_instr_pt_92_92_36 == lit(27, width: 6))
    _rom_instr_pt_95_95_37 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_95_95 <= (_rom_instr_pt_95_95_37 == lit(43, width: 7))
    _rom_instr_pt_96_96_38 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_96_96 <= (_rom_instr_pt_96_96_38 == lit(19, width: 6))
    _rom_instr_pt_97_97_39 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[4], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_97_97 <= (_rom_instr_pt_97_97_39 == lit(63, width: 6))
    _rom_instr_pt_98_98_40 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[4], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_98_98 <= (_rom_instr_pt_98_98_40 == lit(39, width: 7))
    rom_instr_pt_99_99 <= (_rom_instr_pt_98_98_40 == lit(7, width: 7))
    _rom_instr_pt_100_100_41 = cat(
      rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_100_100 <= (_rom_instr_pt_100_100_41 == lit(15, width: 7))
    rom_instr_pt_101_101 <= (_rom_instr_pt_97_97_39 == lit(59, width: 6))
    rom_instr_pt_102_102 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[4], rom_addr_l2[2], rom_addr_l2[1]) == lit(3, width: 5))
    _rom_instr_pt_103_103_42 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[4], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_103_103 <= (_rom_instr_pt_103_103_42 == lit(35, width: 6))
    rom_instr_pt_104_104 <= (_rom_instr_pt_103_103_42 == lit(3, width: 6))
    rom_instr_pt_105_105 <= (cat(rom_addr_l2[8], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[2], rom_addr_l2[1]) == lit(27, width: 5))
    rom_instr_pt_106_106 <= (cat(rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]) == lit(15, width: 4))
    rom_instr_pt_107_107 <= (cat(rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]) == lit(31, width: 5))
    _rom_instr_pt_108_108_43 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_108_108 <= (_rom_instr_pt_108_108_43 == lit(27, width: 6))
    _rom_instr_pt_109_109_44 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_109_109 <= (_rom_instr_pt_109_109_44 == lit(27, width: 6))
    _rom_instr_pt_110_110_45 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_110_110 <= (_rom_instr_pt_110_110_45 == lit(43, width: 7))
    rom_instr_pt_111_111 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[2], rom_addr_l2[1]) == lit(25, width: 5))
    rom_instr_pt_112_112 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[2], rom_addr_l2[1]) == lit(13, width: 5))
    rom_instr_pt_113_113 <= (_rom_instr_pt_91_91_35 == lit(17, width: 6))
    rom_instr_pt_114_114 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[5], rom_addr_l2[2], rom_addr_l2[1]) == lit(21, width: 5))
    rom_instr_pt_115_115 <= (cat(rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[2], rom_addr_l2[1]) == lit(5, width: 4))
    rom_instr_pt_116_116 <= (_rom_instr_pt_95_95_37 == lit(41, width: 7))
    _rom_instr_pt_117_117_46 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_117_117 <= (_rom_instr_pt_117_117_46 == lit(17, width: 6))
    _rom_instr_pt_118_118_47 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_118_118 <= (_rom_instr_pt_118_118_47 == lit(29, width: 6))
    _rom_instr_pt_119_119_48 = cat(
      rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_119_119 <= (_rom_instr_pt_119_119_48 == lit(61, width: 6))
    rom_instr_pt_120_120 <= (_rom_instr_pt_100_100_41 == lit(13, width: 7))
    _rom_instr_pt_121_121_49 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_121_121 <= (_rom_instr_pt_121_121_49 == lit(5, width: 7))
    rom_instr_pt_122_122 <= (_rom_instr_pt_103_103_42 == lit(1, width: 6))
    rom_instr_pt_123_123 <= (_rom_instr_pt_118_118_47 == lit(41, width: 6))
    rom_instr_pt_124_124 <= (_rom_instr_pt_108_108_43 == lit(29, width: 6))
    rom_instr_pt_125_125 <= (cat(rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]) == lit(29, width: 5))
    rom_instr_pt_126_126 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]) == lit(25, width: 5))
    rom_instr_pt_127_127 <= (_rom_instr_pt_108_108_43 == lit(9, width: 6))
    _rom_instr_pt_128_128_50 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_128_128 <= (_rom_instr_pt_128_128_50 == lit(97, width: 7))
    rom_instr_pt_129_129 <= (_rom_instr_pt_128_128_50 == lit(33, width: 7))
    _rom_instr_pt_130_130_51 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_130_130 <= (_rom_instr_pt_130_130_51 == lit(41, width: 6))
    rom_instr_pt_131_131 <= (cat(rom_addr_l2[7], rom_addr_l2[1]) == lit(0, width: 2))
    rom_instr_pt_132_132 <= (cat(rom_addr_l2[6], rom_addr_l2[1]) == lit(0, width: 2))
    rom_instr_pt_133_133 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[1]) == lit(6, width: 5))
    rom_instr_pt_134_134 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[1]) == lit(10, width: 5))
    rom_instr_pt_135_135 <= (cat(rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[1]) == lit(0, width: 4))
    rom_instr_pt_136_136 <= (cat(rom_addr_l2[8], rom_addr_l2[4], rom_addr_l2[1]) == lit(0, width: 3))
    rom_instr_pt_137_137 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[3], rom_addr_l2[1]) == lit(2, width: 5))
    rom_instr_pt_138_138 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[1]) == lit(22, width: 5))
    _rom_instr_pt_139_139_52 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[1]
    )
    rom_instr_pt_139_139 <= (_rom_instr_pt_139_139_52 == lit(58, width: 6))
    _rom_instr_pt_140_140_53 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[1]
    )
    rom_instr_pt_140_140 <= (_rom_instr_pt_140_140_53 == lit(6, width: 6))
    rom_instr_pt_141_141 <= (_rom_instr_pt_140_140_53 == lit(34, width: 6))
    rom_instr_pt_142_142 <= (cat(rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[1]) == lit(2, width: 5))
    _rom_instr_pt_143_143_54 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[1]
    )
    rom_instr_pt_143_143 <= (_rom_instr_pt_143_143_54 == lit(34, width: 6))
    rom_instr_pt_144_144 <= (_rom_instr_pt_143_143_54 == lit(2, width: 6))
    rom_instr_pt_145_145 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[1]) == lit(18, width: 5))
    rom_instr_pt_146_146 <= (_rom_instr_pt_139_139_52 == lit(56, width: 6))
    _rom_instr_pt_147_147_55 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3],
      rom_addr_l2[1]
    )
    rom_instr_pt_147_147 <= (_rom_instr_pt_147_147_55 == lit(56, width: 7))
    rom_instr_pt_148_148 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[2], rom_addr_l2[1]) == lit(14, width: 4))
    rom_instr_pt_149_149 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[2], rom_addr_l2[1]) == lit(10, width: 4))
    rom_instr_pt_150_150 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[2], rom_addr_l2[1]) == lit(26, width: 5))
    rom_instr_pt_151_151 <= (cat(rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[2], rom_addr_l2[1]) == lit(6, width: 5))
    rom_instr_pt_152_152 <= (_rom_instr_pt_91_91_35 == lit(18, width: 6))
    rom_instr_pt_153_153 <= (_rom_instr_pt_91_91_35 == lit(2, width: 6))
    rom_instr_pt_154_154 <= (cat(rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[2], rom_addr_l2[1]) == lit(30, width: 5))
    rom_instr_pt_155_155 <= (cat(rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[2], rom_addr_l2[1]) == lit(2, width: 4))
    rom_instr_pt_156_156 <= (_rom_instr_pt_96_96_38 == lit(50, width: 6))
    rom_instr_pt_157_157 <= (_rom_instr_pt_96_96_38 == lit(18, width: 6))
    rom_instr_pt_158_158 <= (_rom_instr_pt_98_98_40 == lit(6, width: 7))
    _rom_instr_pt_159_159_56 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4],
      rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_159_159 <= (_rom_instr_pt_159_159_56 == lit(86, width: 8))
    rom_instr_pt_160_160 <= (cat(rom_addr_l2[8], rom_addr_l2[4], rom_addr_l2[2], rom_addr_l2[1]) == lit(2, width: 4))
    rom_instr_pt_161_161 <= (cat(rom_addr_l2[8], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[2], rom_addr_l2[1]) == lit(26, width: 5))
    _rom_instr_pt_162_162_57 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_162_162 <= (_rom_instr_pt_162_162_57 == lit(50, width: 7))
    rom_instr_pt_163_163 <= (cat(rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]) == lit(14, width: 4))
    rom_instr_pt_164_164 <= (cat(rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]) == lit(14, width: 5))
    rom_instr_pt_165_165 <= (cat(rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]) == lit(6, width: 4))
    rom_instr_pt_166_166 <= (cat(rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]) == lit(22, width: 5))
    rom_instr_pt_167_167 <= (_rom_instr_pt_108_108_43 == lit(26, width: 6))
    rom_instr_pt_168_168 <= (_rom_instr_pt_109_109_44 == lit(26, width: 6))
    _rom_instr_pt_169_169_58 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3],
      rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_169_169 <= (_rom_instr_pt_169_169_58 == lit(90, width: 8))
    rom_instr_pt_170_170 <= (_rom_instr_pt_91_91_35 == lit(16, width: 6))
    rom_instr_pt_171_171 <= (_rom_instr_pt_117_117_46 == lit(20, width: 6))
    rom_instr_pt_172_172 <= (_rom_instr_pt_100_100_41 == lit(12, width: 7))
    rom_instr_pt_173_173 <= (_rom_instr_pt_121_121_49 == lit(4, width: 7))
    rom_instr_pt_174_174 <= (_rom_instr_pt_98_98_40 == lit(32, width: 7))
    rom_instr_pt_175_175 <= (_rom_instr_pt_103_103_42 == lit(0, width: 6))
    _rom_instr_pt_176_176_59 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_176_176 <= (_rom_instr_pt_176_176_59 == lit(20, width: 6))
    _rom_instr_pt_177_177_60 = cat(
      rom_addr_l2[8], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_177_177 <= (_rom_instr_pt_177_177_60 == lit(44, width: 6))
    rom_instr_pt_178_178 <= (_rom_instr_pt_169_169_58 == lit(108, width: 8))
    rom_instr_pt_179_179 <= (cat(rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]) == lit(24, width: 5))
    rom_instr_pt_180_180 <= (_rom_instr_pt_108_108_43 == lit(56, width: 6))
    rom_instr_pt_181_181 <= (cat(rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]) == lit(16, width: 5))
    _rom_instr_pt_182_182_61 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_182_182 <= (_rom_instr_pt_182_182_61 == lit(16, width: 6))
    _rom_instr_pt_183_183_62 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[3], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_183_183 <= (_rom_instr_pt_183_183_62 == lit(64, width: 7))
    _rom_instr_pt_184_184_63 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_184_184 <= (_rom_instr_pt_184_184_63 == lit(24, width: 7))
    _rom_instr_pt_185_185_64 = cat(
      rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_185_185 <= (_rom_instr_pt_185_185_64 == lit(40, width: 7))
    rom_instr_pt_186_186 <= (_rom_instr_pt_110_110_45 == lit(48, width: 7))
    _rom_instr_pt_187_187_65 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[3],
      rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_187_187 <= (_rom_instr_pt_187_187_65 == lit(112, width: 8))
    _rom_instr_pt_188_188_66 = cat(
      rom_addr_l2[9], rom_addr_l2[7], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_188_188 <= (_rom_instr_pt_188_188_66 == lit(40, width: 6))
    _rom_instr_pt_189_189_67 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[6], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_189_189 <= (_rom_instr_pt_189_189_67 == lit(24, width: 7))
    _rom_instr_pt_190_190_68 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_190_190 <= (_rom_instr_pt_190_190_68 == lit(24, width: 7))
    _rom_instr_pt_191_191_69 = cat(
      rom_addr_l2[9], rom_addr_l2[8], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_191_191 <= (_rom_instr_pt_191_191_69 == lit(56, width: 7))
    _rom_instr_pt_192_192_70 = cat(
      rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_192_192 <= (_rom_instr_pt_192_192_70 == lit(56, width: 6))
    rom_instr_pt_193_193 <= (_rom_instr_pt_177_177_60 == lit(8, width: 6))
    _rom_instr_pt_194_194_71 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[6], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3],
      rom_addr_l2[2], rom_addr_l2[1]
    )
    rom_instr_pt_194_194 <= (_rom_instr_pt_194_194_71 == lit(72, width: 8))
    rom_instr_pt_195_195 <= (_rom_instr_pt_189_189_67 == lit(112, width: 7))
    rom_instr_pt_196_196 <= (_rom_instr_pt_190_190_68 == lit(16, width: 7))
    _rom_instr_pt_197_197_72 = cat(
      rom_addr_l2[8], rom_addr_l2[7], rom_addr_l2[5], rom_addr_l2[4], rom_addr_l2[3], rom_addr_l2[2],
      rom_addr_l2[1]
    )
    rom_instr_pt_197_197 <= (_rom_instr_pt_197_197_72 == lit(80, width: 7))
    rom_instr_pt_198_198 <= (_rom_instr_pt_194_194_71 == lit(48, width: 8))
    rom_instr_pt_199_199 <= (_rom_instr_pt_194_194_71 == lit(64, width: 8))
    rom_instr_pt <= cat(
      rom_instr_pt_199_199, rom_instr_pt_198_198, rom_instr_pt_197_197, rom_instr_pt_196_196,
      rom_instr_pt_195_195, rom_instr_pt_194_194, rom_instr_pt_193_193, rom_instr_pt_192_192,
      rom_instr_pt_191_191, rom_instr_pt_190_190, rom_instr_pt_189_189, rom_instr_pt_188_188,
      rom_instr_pt_187_187, rom_instr_pt_186_186, rom_instr_pt_185_185, rom_instr_pt_184_184,
      rom_instr_pt_183_183, rom_instr_pt_182_182, rom_instr_pt_181_181, rom_instr_pt_180_180,
      rom_instr_pt_179_179, rom_instr_pt_178_178, rom_instr_pt_177_177, rom_instr_pt_176_176,
      rom_instr_pt_175_175, rom_instr_pt_174_174, rom_instr_pt_173_173, rom_instr_pt_172_172,
      rom_instr_pt_171_171, rom_instr_pt_170_170, rom_instr_pt_169_169, rom_instr_pt_168_168,
      rom_instr_pt_167_167, rom_instr_pt_166_166, rom_instr_pt_165_165, rom_instr_pt_164_164,
      rom_instr_pt_163_163, rom_instr_pt_162_162, rom_instr_pt_161_161, rom_instr_pt_160_160,
      rom_instr_pt_159_159, rom_instr_pt_158_158, rom_instr_pt_157_157, rom_instr_pt_156_156,
      rom_instr_pt_155_155, rom_instr_pt_154_154, rom_instr_pt_153_153, rom_instr_pt_152_152,
      rom_instr_pt_151_151, rom_instr_pt_150_150, rom_instr_pt_149_149, rom_instr_pt_148_148,
      rom_instr_pt_147_147, rom_instr_pt_146_146, rom_instr_pt_145_145, rom_instr_pt_144_144,
      rom_instr_pt_143_143, rom_instr_pt_142_142, rom_instr_pt_141_141, rom_instr_pt_140_140,
      rom_instr_pt_139_139, rom_instr_pt_138_138, rom_instr_pt_137_137, rom_instr_pt_136_136,
      rom_instr_pt_135_135, rom_instr_pt_134_134, rom_instr_pt_133_133, rom_instr_pt_132_132,
      rom_instr_pt_131_131, rom_instr_pt_130_130, rom_instr_pt_129_129, rom_instr_pt_128_128,
      rom_instr_pt_127_127, rom_instr_pt_126_126, rom_instr_pt_125_125, rom_instr_pt_124_124,
      rom_instr_pt_123_123, rom_instr_pt_122_122, rom_instr_pt_121_121, rom_instr_pt_120_120,
      rom_instr_pt_119_119, rom_instr_pt_118_118, rom_instr_pt_117_117, rom_instr_pt_116_116,
      rom_instr_pt_115_115, rom_instr_pt_114_114, rom_instr_pt_113_113, rom_instr_pt_112_112,
      rom_instr_pt_111_111, rom_instr_pt_110_110, rom_instr_pt_109_109, rom_instr_pt_108_108,
      rom_instr_pt_107_107, rom_instr_pt_106_106, rom_instr_pt_105_105, rom_instr_pt_104_104,
      rom_instr_pt_103_103, rom_instr_pt_102_102, rom_instr_pt_101_101, rom_instr_pt_100_100,
      rom_instr_pt_99_99, rom_instr_pt_98_98, rom_instr_pt_97_97, rom_instr_pt_96_96,
      rom_instr_pt_95_95, rom_instr_pt_94_94, rom_instr_pt_93_93, rom_instr_pt_92_92,
      rom_instr_pt_91_91, rom_instr_pt_90_90, rom_instr_pt_89_89, rom_instr_pt_88_88,
      rom_instr_pt_87_87, rom_instr_pt_86_86, rom_instr_pt_85_85, rom_instr_pt_84_84,
      rom_instr_pt_83_83, rom_instr_pt_82_82, rom_instr_pt_81_81, rom_instr_pt_80_80,
      rom_instr_pt_79_79, rom_instr_pt_78_78, rom_instr_pt_77_77, rom_instr_pt_76_76,
      rom_instr_pt_75_75, rom_instr_pt_74_74, rom_instr_pt_73_73, rom_instr_pt_72_72,
      rom_instr_pt_71_71, rom_instr_pt_70_70, rom_instr_pt_69_69, rom_instr_pt_68_68,
      rom_instr_pt_67_67, rom_instr_pt_66_66, rom_instr_pt_65_65, rom_instr_pt_64_64,
      rom_instr_pt_63_63, rom_instr_pt_62_62, rom_instr_pt_61_61, rom_instr_pt_60_60,
      rom_instr_pt_59_59, rom_instr_pt_58_58, rom_instr_pt_57_57, rom_instr_pt_56_56,
      rom_instr_pt_55_55, rom_instr_pt_54_54, rom_instr_pt_53_53, rom_instr_pt_52_52,
      rom_instr_pt_51_51, rom_instr_pt_50_50, rom_instr_pt_49_49, rom_instr_pt_48_48,
      rom_instr_pt_47_47, rom_instr_pt_46_46, rom_instr_pt_45_45, rom_instr_pt_44_44,
      rom_instr_pt_43_43, rom_instr_pt_42_42, rom_instr_pt_41_41, rom_instr_pt_40_40,
      rom_instr_pt_39_39, rom_instr_pt_38_38, rom_instr_pt_37_37, rom_instr_pt_36_36,
      rom_instr_pt_35_35, rom_instr_pt_34_34, rom_instr_pt_33_33, rom_instr_pt_32_32,
      rom_instr_pt_31_31, rom_instr_pt_30_30, rom_instr_pt_29_29, rom_instr_pt_28_28,
      rom_instr_pt_27_27, rom_instr_pt_26_26, rom_instr_pt_25_25, rom_instr_pt_24_24,
      rom_instr_pt_23_23, rom_instr_pt_22_22, rom_instr_pt_21_21, rom_instr_pt_20_20,
      rom_instr_pt_19_19, rom_instr_pt_18_18, rom_instr_pt_17_17, rom_instr_pt_16_16,
      rom_instr_pt_15_15, rom_instr_pt_14_14, rom_instr_pt_13_13, rom_instr_pt_12_12,
      rom_instr_pt_11_11, rom_instr_pt_10_10, rom_instr_pt_9_9, rom_instr_pt_8_8, rom_instr_pt_7_7,
      rom_instr_pt_6_6, rom_instr_pt_5_5, rom_instr_pt_4_4, rom_instr_pt_3_3, rom_instr_pt_2_2,
      rom_instr_pt_1_1, rom_instr_pt_0_0
    )
    _template_0_0_73 = ((((rom_instr_pt_180_180 | rom_instr_pt_170_170) | rom_instr_pt_134_134) | rom_instr_pt_120_120) | rom_instr_pt_112_112)
    _template_0_0_74 = ((((_template_0_0_73 | rom_instr_pt_94_94) | rom_instr_pt_86_86) | rom_instr_pt_79_79) | rom_instr_pt_57_57)
    template_0_0 <= (_template_0_0_74 | rom_instr_pt_51_51)
    _template_1_1_75 = ((((rom_instr_pt_197_197 | rom_instr_pt_194_194) | rom_instr_pt_190_190) | rom_instr_pt_186_186) | rom_instr_pt_183_183)
    _template_1_1_76 = ((((_template_1_1_75 | rom_instr_pt_178_178) | rom_instr_pt_173_173) | rom_instr_pt_171_171) | rom_instr_pt_168_168)
    _template_1_1_77 = ((((_template_1_1_76 | rom_instr_pt_167_167) | rom_instr_pt_165_165) | rom_instr_pt_161_161) | rom_instr_pt_159_159)
    _template_1_1_78 = ((((_template_1_1_77 | rom_instr_pt_158_158) | rom_instr_pt_152_152) | rom_instr_pt_150_150) | rom_instr_pt_147_147)
    _template_1_1_79 = ((((_template_1_1_78 | rom_instr_pt_127_127) | rom_instr_pt_124_124) | rom_instr_pt_123_123) | rom_instr_pt_122_122)
    _template_1_1_80 = ((((_template_1_1_79 | rom_instr_pt_121_121) | rom_instr_pt_118_118) | rom_instr_pt_116_116) | rom_instr_pt_114_114)
    _template_1_1_81 = ((((_template_1_1_80 | rom_instr_pt_113_113) | rom_instr_pt_111_111) | rom_instr_pt_110_110) | rom_instr_pt_109_109)
    _template_1_1_82 = ((((_template_1_1_81 | rom_instr_pt_108_108) | rom_instr_pt_106_106) | rom_instr_pt_105_105) | rom_instr_pt_97_97)
    _template_1_1_83 = ((((_template_1_1_82 | rom_instr_pt_95_95) | rom_instr_pt_88_88) | rom_instr_pt_87_87) | rom_instr_pt_73_73)
    template_1_1 <= ((((_template_1_1_83 | rom_instr_pt_61_61) | rom_instr_pt_30_30) | rom_instr_pt_27_27) | rom_instr_pt_8_8)
    _template_2_2_84 = ((((_template_1_1_75 | rom_instr_pt_178_178) | rom_instr_pt_173_173) | rom_instr_pt_172_172) | rom_instr_pt_168_168)
    _template_2_2_85 = ((((_template_2_2_84 | rom_instr_pt_167_167) | rom_instr_pt_165_165) | rom_instr_pt_161_161) | rom_instr_pt_159_159)
    _template_2_2_86 = ((((_template_2_2_85 | rom_instr_pt_158_158) | rom_instr_pt_152_152) | rom_instr_pt_150_150) | rom_instr_pt_147_147)
    _template_2_2_87 = ((((_template_2_2_86 | rom_instr_pt_141_141) | rom_instr_pt_129_129) | rom_instr_pt_127_127) | rom_instr_pt_124_124)
    _template_2_2_88 = ((((_template_2_2_87 | rom_instr_pt_123_123) | rom_instr_pt_122_122) | rom_instr_pt_121_121) | rom_instr_pt_118_118)
    _template_2_2_89 = ((((_template_2_2_88 | rom_instr_pt_116_116) | rom_instr_pt_114_114) | rom_instr_pt_113_113) | rom_instr_pt_111_111)
    _template_2_2_90 = ((((_template_2_2_89 | rom_instr_pt_109_109) | rom_instr_pt_108_108) | rom_instr_pt_106_106) | rom_instr_pt_105_105)
    _template_2_2_91 = ((((_template_2_2_90 | rom_instr_pt_100_100) | rom_instr_pt_97_97) | rom_instr_pt_95_95) | rom_instr_pt_88_88)
    _template_2_2_92 = ((((_template_2_2_91 | rom_instr_pt_87_87) | rom_instr_pt_78_78) | rom_instr_pt_73_73) | rom_instr_pt_72_72)
    _template_2_2_93 = ((((_template_2_2_92 | rom_instr_pt_61_61) | rom_instr_pt_58_58) | rom_instr_pt_47_47) | rom_instr_pt_31_31)
    template_2_2 <= ((_template_2_2_93 | rom_instr_pt_27_27) | rom_instr_pt_8_8)
    _template_3_3_94 = ((((rom_instr_pt_194_194 | rom_instr_pt_190_190) | rom_instr_pt_186_186) | rom_instr_pt_184_184) | rom_instr_pt_183_183)
    _template_3_3_95 = ((((_template_3_3_94 | rom_instr_pt_178_178) | rom_instr_pt_173_173) | rom_instr_pt_168_168) | rom_instr_pt_167_167)
    _template_3_3_96 = ((((_template_3_3_95 | rom_instr_pt_165_165) | rom_instr_pt_164_164) | rom_instr_pt_161_161) | rom_instr_pt_160_160)
    _template_3_3_97 = ((((_template_3_3_96 | rom_instr_pt_159_159) | rom_instr_pt_158_158) | rom_instr_pt_157_157) | rom_instr_pt_152_152)
    _template_3_3_98 = ((((_template_3_3_97 | rom_instr_pt_151_151) | rom_instr_pt_150_150) | rom_instr_pt_149_149) | rom_instr_pt_147_147)
    _template_3_3_99 = ((((_template_3_3_98 | rom_instr_pt_141_141) | rom_instr_pt_127_127) | rom_instr_pt_124_124) | rom_instr_pt_123_123)
    _template_3_3_100 = ((((_template_3_3_99 | rom_instr_pt_122_122) | rom_instr_pt_121_121) | rom_instr_pt_118_118) | rom_instr_pt_116_116)
    _template_3_3_101 = ((((_template_3_3_100 | rom_instr_pt_114_114) | rom_instr_pt_113_113) | rom_instr_pt_111_111) | rom_instr_pt_109_109)
    _template_3_3_102 = ((((_template_3_3_101 | rom_instr_pt_108_108) | rom_instr_pt_106_106) | rom_instr_pt_105_105) | rom_instr_pt_97_97)
    _template_3_3_103 = ((((_template_3_3_102 | rom_instr_pt_95_95) | rom_instr_pt_88_88) | rom_instr_pt_87_87) | rom_instr_pt_79_79)
    _template_3_3_104 = ((((_template_3_3_103 | rom_instr_pt_75_75) | rom_instr_pt_73_73) | rom_instr_pt_61_61) | rom_instr_pt_27_27)
    template_3_3 <= (_template_3_3_104 | rom_instr_pt_23_23)
    _template_4_4_105 = ((((rom_instr_pt_186_186 | rom_instr_pt_184_184) | rom_instr_pt_172_172) | rom_instr_pt_168_168) | rom_instr_pt_164_164)
    _template_4_4_106 = ((((_template_4_4_105 | rom_instr_pt_161_161) | rom_instr_pt_160_160) | rom_instr_pt_157_157) | rom_instr_pt_152_152)
    _template_4_4_107 = ((((_template_4_4_106 | rom_instr_pt_151_151) | rom_instr_pt_149_149) | rom_instr_pt_147_147) | rom_instr_pt_141_141)
    _template_4_4_108 = ((((_template_4_4_107 | rom_instr_pt_140_140) | rom_instr_pt_127_127) | rom_instr_pt_123_123) | rom_instr_pt_118_118)
    _template_4_4_109 = ((((_template_4_4_108 | rom_instr_pt_114_114) | rom_instr_pt_113_113) | rom_instr_pt_111_111) | rom_instr_pt_108_108)
    _template_4_4_110 = ((((_template_4_4_109 | rom_instr_pt_105_105) | rom_instr_pt_100_100) | rom_instr_pt_95_95) | rom_instr_pt_77_77)
    _template_4_4_111 = ((((_template_4_4_110 | rom_instr_pt_75_75) | rom_instr_pt_73_73) | rom_instr_pt_72_72) | rom_instr_pt_31_31)
    template_4_4 <= (_template_4_4_111 | rom_instr_pt_23_23)
    _template_5_5_112 = ((((rom_instr_pt_194_194 | rom_instr_pt_191_191) | rom_instr_pt_190_190) | rom_instr_pt_186_186) | rom_instr_pt_184_184)
    _template_5_5_113 = ((((_template_5_5_112 | rom_instr_pt_183_183) | rom_instr_pt_178_178) | rom_instr_pt_173_173) | rom_instr_pt_167_167)
    _template_5_5_114 = ((((_template_5_5_113 | rom_instr_pt_165_165) | rom_instr_pt_164_164) | rom_instr_pt_161_161) | rom_instr_pt_160_160)
    _template_5_5_115 = ((((_template_5_5_114 | rom_instr_pt_159_159) | rom_instr_pt_158_158) | rom_instr_pt_157_157) | rom_instr_pt_154_154)
    _template_5_5_116 = ((((_template_5_5_115 | rom_instr_pt_152_152) | rom_instr_pt_151_151) | rom_instr_pt_149_149) | rom_instr_pt_147_147)
    _template_5_5_117 = ((((_template_5_5_116 | rom_instr_pt_141_141) | rom_instr_pt_140_140) | rom_instr_pt_129_129) | rom_instr_pt_127_127)
    _template_5_5_118 = ((((_template_5_5_117 | rom_instr_pt_124_124) | rom_instr_pt_123_123) | rom_instr_pt_122_122) | rom_instr_pt_121_121)
    _template_5_5_119 = ((((_template_5_5_118 | rom_instr_pt_119_119) | rom_instr_pt_118_118) | rom_instr_pt_114_114) | rom_instr_pt_113_113)
    _template_5_5_120 = ((((_template_5_5_119 | rom_instr_pt_111_111) | rom_instr_pt_109_109) | rom_instr_pt_106_106) | rom_instr_pt_105_105)
    _template_5_5_121 = ((((_template_5_5_120 | rom_instr_pt_100_100) | rom_instr_pt_97_97) | rom_instr_pt_95_95) | rom_instr_pt_93_93)
    _template_5_5_122 = ((((_template_5_5_121 | rom_instr_pt_88_88) | rom_instr_pt_87_87) | rom_instr_pt_79_79) | rom_instr_pt_75_75)
    _template_5_5_123 = ((((_template_5_5_122 | rom_instr_pt_73_73) | rom_instr_pt_61_61) | rom_instr_pt_35_35) | rom_instr_pt_27_27)
    template_5_5 <= (((_template_5_5_123 | rom_instr_pt_23_23) | rom_instr_pt_8_8) | rom_instr_pt_6_6)
    _template_6_6_124 = ((((rom_instr_pt_184_184 | rom_instr_pt_164_164) | rom_instr_pt_160_160) | rom_instr_pt_157_157) | rom_instr_pt_151_151)
    _template_6_6_125 = ((((_template_6_6_124 | rom_instr_pt_149_149) | rom_instr_pt_141_141) | rom_instr_pt_129_129) | rom_instr_pt_79_79)
    template_6_6 <= ((_template_6_6_125 | rom_instr_pt_75_75) | rom_instr_pt_23_23)
    _template_7_7_126 = ((((rom_instr_pt_194_194 | rom_instr_pt_190_190) | rom_instr_pt_183_183) | rom_instr_pt_178_178) | rom_instr_pt_173_173)
    _template_7_7_127 = ((((_template_7_7_126 | rom_instr_pt_167_167) | rom_instr_pt_159_159) | rom_instr_pt_141_141) | rom_instr_pt_140_140)
    _template_7_7_128 = ((((_template_7_7_127 | rom_instr_pt_129_129) | rom_instr_pt_124_124) | rom_instr_pt_121_121) | rom_instr_pt_97_97)
    template_7_7 <= ((((_template_7_7_128 | rom_instr_pt_79_79) | rom_instr_pt_61_61) | rom_instr_pt_27_27) | rom_instr_pt_23_23)
    _template_8_8_129 = ((((rom_instr_pt_192_192 | rom_instr_pt_184_184) | rom_instr_pt_178_178) | rom_instr_pt_164_164) | rom_instr_pt_160_160)
    _template_8_8_130 = ((((_template_8_8_129 | rom_instr_pt_159_159) | rom_instr_pt_157_157) | rom_instr_pt_154_154) | rom_instr_pt_151_151)
    _template_8_8_131 = ((((_template_8_8_130 | rom_instr_pt_149_149) | rom_instr_pt_140_140) | rom_instr_pt_129_129) | rom_instr_pt_123_123)
    _template_8_8_132 = ((((_template_8_8_131 | rom_instr_pt_119_119) | rom_instr_pt_100_100) | rom_instr_pt_97_97) | rom_instr_pt_93_93)
    _template_8_8_133 = ((((_template_8_8_132 | rom_instr_pt_79_79) | rom_instr_pt_75_75) | rom_instr_pt_61_61) | rom_instr_pt_35_35)
    template_8_8 <= (_template_8_8_133 | rom_instr_pt_27_27)
    _template_9_9_134 = ((((rom_instr_pt_184_184 | rom_instr_pt_172_172) | rom_instr_pt_168_168) | rom_instr_pt_164_164) | rom_instr_pt_161_161)
    _template_9_9_135 = ((((_template_9_9_134 | rom_instr_pt_160_160) | rom_instr_pt_157_157) | rom_instr_pt_151_151) | rom_instr_pt_149_149)
    _template_9_9_136 = ((((_template_9_9_135 | rom_instr_pt_140_140) | rom_instr_pt_113_113) | rom_instr_pt_108_108) | rom_instr_pt_100_100)
    template_9_9 <= ((((_template_9_9_136 | rom_instr_pt_77_77) | rom_instr_pt_75_75) | rom_instr_pt_72_72) | rom_instr_pt_31_31)
    _template_10_10_137 = ((((rom_instr_pt_158_158 | rom_instr_pt_141_141) | rom_instr_pt_140_140) | rom_instr_pt_129_129) | rom_instr_pt_122_122)
    _template_10_10_138 = ((((_template_10_10_137 | rom_instr_pt_113_113) | rom_instr_pt_109_109) | rom_instr_pt_105_105) | rom_instr_pt_100_100)
    template_10_10 <= ((((_template_10_10_138 | rom_instr_pt_88_88) | rom_instr_pt_87_87) | rom_instr_pt_79_79) | rom_instr_pt_23_23)
    _template_11_11_139 = ((((_template_6_6_124 | rom_instr_pt_149_149) | rom_instr_pt_121_121) | rom_instr_pt_79_79) | rom_instr_pt_75_75)
    template_11_11 <= (_template_11_11_139 | rom_instr_pt_6_6)
    _template_12_12_140 = ((((rom_instr_pt_141_141 | rom_instr_pt_121_121) | rom_instr_pt_93_93) | rom_instr_pt_79_79) | rom_instr_pt_52_52)
    template_12_12 <= (_template_12_12_140 | rom_instr_pt_23_23)
    template_13_13 <= ((rom_instr_pt_123_123 | rom_instr_pt_79_79) | rom_instr_pt_76_76)
    _template_14_14_141 = ((((rom_instr_pt_176_176 | rom_instr_pt_165_165) | rom_instr_pt_161_161) | rom_instr_pt_158_158) | rom_instr_pt_156_156)
    _template_14_14_142 = ((((_template_14_14_141 | rom_instr_pt_154_154) | rom_instr_pt_152_152) | rom_instr_pt_147_147) | rom_instr_pt_146_146)
    _template_14_14_143 = ((((_template_14_14_142 | rom_instr_pt_139_139) | rom_instr_pt_129_129) | rom_instr_pt_128_128) | rom_instr_pt_127_127)
    _template_14_14_144 = ((((_template_14_14_143 | rom_instr_pt_123_123) | rom_instr_pt_122_122) | rom_instr_pt_118_118) | rom_instr_pt_114_114)
    _template_14_14_145 = ((((_template_14_14_144 | rom_instr_pt_109_109) | rom_instr_pt_106_106) | rom_instr_pt_96_96) | rom_instr_pt_95_95)
    template_14_14 <= ((_template_14_14_145 | rom_instr_pt_79_79) | rom_instr_pt_73_73)
    _template_15_15_146 = ((((rom_instr_pt_168_168 | rom_instr_pt_161_161) | rom_instr_pt_150_150) | rom_instr_pt_123_123) | rom_instr_pt_118_118)
    _template_15_15_147 = ((((_template_15_15_146 | rom_instr_pt_116_116) | rom_instr_pt_108_108) | rom_instr_pt_92_92) | rom_instr_pt_88_88)
    template_15_15 <= ((_template_15_15_147 | rom_instr_pt_87_87) | rom_instr_pt_79_79)
    _template_16_16_148 = ((((rom_instr_pt_197_197 | rom_instr_pt_169_169) | rom_instr_pt_144_144) | rom_instr_pt_128_128) | rom_instr_pt_119_119)
    template_16_16 <= ((_template_16_16_148 | rom_instr_pt_96_96) | rom_instr_pt_72_72)
    _template_17_17_149 = ((((rom_instr_pt_186_186 | rom_instr_pt_184_184) | rom_instr_pt_168_168) | rom_instr_pt_165_165) | rom_instr_pt_160_160)
    _template_17_17_150 = ((((_template_17_17_149 | rom_instr_pt_158_158) | rom_instr_pt_157_157) | rom_instr_pt_156_156) | rom_instr_pt_152_152)
    _template_17_17_151 = ((((_template_17_17_150 | rom_instr_pt_151_151) | rom_instr_pt_150_150) | rom_instr_pt_149_149) | rom_instr_pt_147_147)
    _template_17_17_152 = ((((_template_17_17_151 | rom_instr_pt_146_146) | rom_instr_pt_143_143) | rom_instr_pt_139_139) | rom_instr_pt_130_130)
    _template_17_17_153 = ((((_template_17_17_152 | rom_instr_pt_129_129) | rom_instr_pt_127_127) | rom_instr_pt_122_122) | rom_instr_pt_118_118)
    _template_17_17_154 = ((((_template_17_17_153 | rom_instr_pt_116_116) | rom_instr_pt_114_114) | rom_instr_pt_113_113) | rom_instr_pt_111_111)
    _template_17_17_155 = ((((_template_17_17_154 | rom_instr_pt_109_109) | rom_instr_pt_108_108) | rom_instr_pt_106_106) | rom_instr_pt_95_95)
    template_17_17 <= ((((_template_17_17_155 | rom_instr_pt_88_88) | rom_instr_pt_87_87) | rom_instr_pt_75_75) | rom_instr_pt_73_73)
    template_18_18 <= rom_instr_pt_191_191
    template_20_20 <= ((((rom_instr_pt_191_191 | rom_instr_pt_154_154) | rom_instr_pt_119_119) | rom_instr_pt_93_93) | rom_instr_pt_8_8)
    _template_21_21_156 = ((((rom_instr_pt_175_175 | rom_instr_pt_173_173) | rom_instr_pt_168_168) | rom_instr_pt_167_167) | rom_instr_pt_161_161)
    _template_21_21_157 = ((((_template_21_21_156 | rom_instr_pt_156_156) | rom_instr_pt_150_150) | rom_instr_pt_146_146) | rom_instr_pt_143_143)
    _template_21_21_158 = ((((_template_21_21_157 | rom_instr_pt_128_128) | rom_instr_pt_124_124) | rom_instr_pt_123_123) | rom_instr_pt_122_122)
    _template_21_21_159 = ((((_template_21_21_158 | rom_instr_pt_111_111) | rom_instr_pt_109_109) | rom_instr_pt_108_108) | rom_instr_pt_105_105)
    template_21_21 <= (((_template_21_21_159 | rom_instr_pt_96_96) | rom_instr_pt_79_79) | rom_instr_pt_35_35)
    _template_22_22_160 = ((((rom_instr_pt_199_199 | rom_instr_pt_196_196) | rom_instr_pt_194_194) | rom_instr_pt_190_190) | rom_instr_pt_184_184)
    _template_22_22_161 = ((((_template_22_22_160 | rom_instr_pt_183_183) | rom_instr_pt_177_177) | rom_instr_pt_171_171) | rom_instr_pt_165_165)
    _template_22_22_162 = ((((_template_22_22_161 | rom_instr_pt_164_164) | rom_instr_pt_162_162) | rom_instr_pt_160_160) | rom_instr_pt_159_159)
    _template_22_22_163 = ((((_template_22_22_162 | rom_instr_pt_158_158) | rom_instr_pt_157_157) | rom_instr_pt_152_152) | rom_instr_pt_151_151)
    _template_22_22_164 = ((((_template_22_22_163 | rom_instr_pt_149_149) | rom_instr_pt_147_147) | rom_instr_pt_144_144) | rom_instr_pt_139_139)
    _template_22_22_165 = ((((_template_22_22_164 | rom_instr_pt_129_129) | rom_instr_pt_127_127) | rom_instr_pt_120_120) | rom_instr_pt_118_118)
    _template_22_22_166 = ((((_template_22_22_165 | rom_instr_pt_114_114) | rom_instr_pt_106_106) | rom_instr_pt_101_101) | rom_instr_pt_100_100)
    _template_22_22_167 = ((((_template_22_22_166 | rom_instr_pt_97_97) | rom_instr_pt_95_95) | rom_instr_pt_88_88) | rom_instr_pt_87_87)
    _template_22_22_168 = ((((_template_22_22_167 | rom_instr_pt_75_75) | rom_instr_pt_73_73) | rom_instr_pt_68_68) | rom_instr_pt_61_61)
    _template_22_22_169 = ((((_template_22_22_168 | rom_instr_pt_45_45) | rom_instr_pt_33_33) | rom_instr_pt_32_32) | rom_instr_pt_27_27)
    template_22_22 <= (_template_22_22_169 | rom_instr_pt_17_17)
    _template_26_26_170 = ((((rom_instr_pt_197_197 | rom_instr_pt_194_194) | rom_instr_pt_191_191) | rom_instr_pt_190_190) | rom_instr_pt_186_186)
    _template_26_26_171 = ((((_template_26_26_170 | rom_instr_pt_184_184) | rom_instr_pt_183_183) | rom_instr_pt_178_178) | rom_instr_pt_173_173)
    _template_26_26_172 = ((((_template_26_26_171 | rom_instr_pt_172_172) | rom_instr_pt_167_167) | rom_instr_pt_165_165) | rom_instr_pt_164_164)
    _template_26_26_173 = ((((_template_26_26_172 | rom_instr_pt_161_161) | rom_instr_pt_160_160) | rom_instr_pt_159_159) | rom_instr_pt_158_158)
    _template_26_26_174 = ((((_template_26_26_173 | rom_instr_pt_157_157) | rom_instr_pt_154_154) | rom_instr_pt_152_152) | rom_instr_pt_151_151)
    _template_26_26_175 = ((((_template_26_26_174 | rom_instr_pt_149_149) | rom_instr_pt_147_147) | rom_instr_pt_141_141) | rom_instr_pt_140_140)
    _template_26_26_176 = ((((_template_26_26_175 | rom_instr_pt_127_127) | rom_instr_pt_124_124) | rom_instr_pt_123_123) | rom_instr_pt_121_121)
    _template_26_26_177 = ((((_template_26_26_176 | rom_instr_pt_119_119) | rom_instr_pt_118_118) | rom_instr_pt_114_114) | rom_instr_pt_111_111)
    _template_26_26_178 = ((((_template_26_26_177 | rom_instr_pt_106_106) | rom_instr_pt_105_105) | rom_instr_pt_100_100) | rom_instr_pt_97_97)
    _template_26_26_179 = ((((_template_26_26_178 | rom_instr_pt_95_95) | rom_instr_pt_93_93) | rom_instr_pt_78_78) | rom_instr_pt_75_75)
    _template_26_26_180 = ((((_template_26_26_179 | rom_instr_pt_73_73) | rom_instr_pt_72_72) | rom_instr_pt_61_61) | rom_instr_pt_35_35)
    _template_26_26_181 = ((((_template_26_26_180 | rom_instr_pt_31_31) | rom_instr_pt_27_27) | rom_instr_pt_23_23) | rom_instr_pt_8_8)
    template_26_26 <= (_template_26_26_181 | rom_instr_pt_6_6)
    _template_27_27_182 = ((((rom_instr_pt_199_199 | rom_instr_pt_196_196) | rom_instr_pt_194_194) | rom_instr_pt_192_192) | rom_instr_pt_190_190)
    _template_27_27_183 = ((((_template_27_27_182 | rom_instr_pt_183_183) | rom_instr_pt_181_181) | rom_instr_pt_180_180) | rom_instr_pt_179_179)
    _template_27_27_184 = ((((_template_27_27_183 | rom_instr_pt_177_177) | rom_instr_pt_176_176) | rom_instr_pt_175_175) | rom_instr_pt_173_173)
    _template_27_27_185 = ((((_template_27_27_184 | rom_instr_pt_172_172) | rom_instr_pt_171_171) | rom_instr_pt_167_167) | rom_instr_pt_164_164)
    _template_27_27_186 = ((((_template_27_27_185 | rom_instr_pt_162_162) | rom_instr_pt_160_160) | rom_instr_pt_159_159) | rom_instr_pt_157_157)
    _template_27_27_187 = ((((_template_27_27_186 | rom_instr_pt_156_156) | rom_instr_pt_154_154) | rom_instr_pt_151_151) | rom_instr_pt_149_149)
    _template_27_27_188 = ((((_template_27_27_187 | rom_instr_pt_144_144) | rom_instr_pt_143_143) | rom_instr_pt_141_141) | rom_instr_pt_139_139)
    _template_27_27_189 = ((((_template_27_27_188 | rom_instr_pt_129_129) | rom_instr_pt_128_128) | rom_instr_pt_120_120) | rom_instr_pt_119_119)
    _template_27_27_190 = ((((_template_27_27_189 | rom_instr_pt_101_101) | rom_instr_pt_97_97) | rom_instr_pt_96_96) | rom_instr_pt_94_94)
    _template_27_27_191 = ((((_template_27_27_190 | rom_instr_pt_93_93) | rom_instr_pt_91_91) | rom_instr_pt_90_90) | rom_instr_pt_86_86)
    _template_27_27_192 = ((((_template_27_27_191 | rom_instr_pt_77_77) | rom_instr_pt_75_75) | rom_instr_pt_68_68) | rom_instr_pt_61_61)
    _template_27_27_193 = ((((_template_27_27_192 | rom_instr_pt_59_59) | rom_instr_pt_58_58) | rom_instr_pt_57_57) | rom_instr_pt_51_51)
    _template_27_27_194 = ((((_template_27_27_193 | rom_instr_pt_47_47) | rom_instr_pt_45_45) | rom_instr_pt_34_34) | rom_instr_pt_33_33)
    _template_27_27_195 = ((((_template_27_27_194 | rom_instr_pt_32_32) | rom_instr_pt_28_28) | rom_instr_pt_27_27) | rom_instr_pt_23_23)
    template_27_27 <= ((_template_27_27_195 | rom_instr_pt_17_17) | rom_instr_pt_8_8)
    _template_28_28_196 = ((((rom_instr_pt_197_197 | rom_instr_pt_194_194) | rom_instr_pt_192_192) | rom_instr_pt_190_190) | rom_instr_pt_186_186)
    _template_28_28_197 = ((((_template_28_28_196 | rom_instr_pt_183_183) | rom_instr_pt_181_181) | rom_instr_pt_180_180) | rom_instr_pt_179_179)
    _template_28_28_198 = ((((_template_28_28_197 | rom_instr_pt_178_178) | rom_instr_pt_176_176) | rom_instr_pt_173_173) | rom_instr_pt_172_172)
    _template_28_28_199 = ((((_template_28_28_198 | rom_instr_pt_171_171) | rom_instr_pt_168_168) | rom_instr_pt_167_167) | rom_instr_pt_165_165)
    _template_28_28_200 = ((((_template_28_28_199 | rom_instr_pt_164_164) | rom_instr_pt_162_162) | rom_instr_pt_161_161) | rom_instr_pt_160_160)
    _template_28_28_201 = ((((_template_28_28_200 | rom_instr_pt_159_159) | rom_instr_pt_158_158) | rom_instr_pt_157_157) | rom_instr_pt_156_156)
    _template_28_28_202 = ((((_template_28_28_201 | rom_instr_pt_154_154) | rom_instr_pt_152_152) | rom_instr_pt_151_151) | rom_instr_pt_150_150)
    _template_28_28_203 = ((((_template_28_28_202 | rom_instr_pt_149_149) | rom_instr_pt_147_147) | rom_instr_pt_144_144) | rom_instr_pt_141_141)
    _template_28_28_204 = ((((_template_28_28_203 | rom_instr_pt_139_139) | rom_instr_pt_129_129) | rom_instr_pt_128_128) | rom_instr_pt_127_127)
    _template_28_28_205 = ((((_template_28_28_204 | rom_instr_pt_123_123) | rom_instr_pt_122_122) | rom_instr_pt_121_121) | rom_instr_pt_119_119)
    _template_28_28_206 = ((((_template_28_28_205 | rom_instr_pt_118_118) | rom_instr_pt_116_116) | rom_instr_pt_114_114) | rom_instr_pt_113_113)
    _template_28_28_207 = ((((_template_28_28_206 | rom_instr_pt_111_111) | rom_instr_pt_109_109) | rom_instr_pt_108_108) | rom_instr_pt_106_106)
    _template_28_28_208 = ((((_template_28_28_207 | rom_instr_pt_105_105) | rom_instr_pt_101_101) | rom_instr_pt_100_100) | rom_instr_pt_97_97)
    _template_28_28_209 = ((((_template_28_28_208 | rom_instr_pt_96_96) | rom_instr_pt_95_95) | rom_instr_pt_94_94) | rom_instr_pt_93_93)
    _template_28_28_210 = ((((_template_28_28_209 | rom_instr_pt_90_90) | rom_instr_pt_88_88) | rom_instr_pt_87_87) | rom_instr_pt_86_86)
    _template_28_28_211 = ((((_template_28_28_210 | rom_instr_pt_77_77) | rom_instr_pt_75_75) | rom_instr_pt_73_73) | rom_instr_pt_72_72)
    _template_28_28_212 = ((((_template_28_28_211 | rom_instr_pt_61_61) | rom_instr_pt_59_59) | rom_instr_pt_58_58) | rom_instr_pt_57_57)
    _template_28_28_213 = ((((_template_28_28_212 | rom_instr_pt_51_51) | rom_instr_pt_47_47) | rom_instr_pt_45_45) | rom_instr_pt_33_33)
    template_28_28 <= ((((_template_28_28_213 | rom_instr_pt_32_32) | rom_instr_pt_27_27) | rom_instr_pt_23_23) | rom_instr_pt_8_8)
    _template_29_29_214 = ((((rom_instr_pt_194_194 | rom_instr_pt_192_192) | rom_instr_pt_190_190) | rom_instr_pt_183_183) | rom_instr_pt_181_181)
    _template_29_29_215 = ((((_template_29_29_214 | rom_instr_pt_179_179) | rom_instr_pt_178_178) | rom_instr_pt_176_176) | rom_instr_pt_173_173)
    _template_29_29_216 = ((((_template_29_29_215 | rom_instr_pt_172_172) | rom_instr_pt_167_167) | rom_instr_pt_164_164) | rom_instr_pt_160_160)
    _template_29_29_217 = ((((_template_29_29_216 | rom_instr_pt_159_159) | rom_instr_pt_157_157) | rom_instr_pt_156_156) | rom_instr_pt_151_151)
    _template_29_29_218 = ((((_template_29_29_217 | rom_instr_pt_149_149) | rom_instr_pt_144_144) | rom_instr_pt_143_143) | rom_instr_pt_141_141)
    _template_29_29_219 = ((((_template_29_29_218 | rom_instr_pt_139_139) | rom_instr_pt_129_129) | rom_instr_pt_128_128) | rom_instr_pt_97_97)
    _template_29_29_220 = ((((_template_29_29_219 | rom_instr_pt_96_96) | rom_instr_pt_94_94) | rom_instr_pt_91_91) | rom_instr_pt_90_90)
    _template_29_29_221 = ((((_template_29_29_220 | rom_instr_pt_86_86) | rom_instr_pt_77_77) | rom_instr_pt_75_75) | rom_instr_pt_68_68)
    _template_29_29_222 = ((((_template_29_29_221 | rom_instr_pt_61_61) | rom_instr_pt_59_59) | rom_instr_pt_58_58) | rom_instr_pt_57_57)
    _template_29_29_223 = ((((_template_29_29_222 | rom_instr_pt_51_51) | rom_instr_pt_47_47) | rom_instr_pt_29_29) | rom_instr_pt_28_28)
    _template_29_29_224 = ((((_template_29_29_223 | rom_instr_pt_27_27) | rom_instr_pt_23_23) | rom_instr_pt_17_17) | rom_instr_pt_8_8)
    template_29_29 <= ((_template_29_29_224 | rom_instr_pt_6_6) | rom_instr_pt_5_5)
    _template_30_30_225 = ((((_template_26_26_170 | rom_instr_pt_184_184) | rom_instr_pt_183_183) | rom_instr_pt_177_177) | rom_instr_pt_173_173)
    _template_30_30_226 = ((((_template_30_30_225 | rom_instr_pt_172_172) | rom_instr_pt_168_168) | rom_instr_pt_167_167) | rom_instr_pt_165_165)
    _template_30_30_227 = ((((_template_30_30_226 | rom_instr_pt_164_164) | rom_instr_pt_161_161) | rom_instr_pt_160_160) | rom_instr_pt_159_159)
    _template_30_30_228 = ((((_template_30_30_227 | rom_instr_pt_158_158) | rom_instr_pt_157_157) | rom_instr_pt_156_156) | rom_instr_pt_154_154)
    _template_30_30_229 = ((((_template_30_30_228 | rom_instr_pt_152_152) | rom_instr_pt_151_151) | rom_instr_pt_150_150) | rom_instr_pt_149_149)
    _template_30_30_230 = ((((_template_30_30_229 | rom_instr_pt_147_147) | rom_instr_pt_146_146) | rom_instr_pt_143_143) | rom_instr_pt_141_141)
    _template_30_30_231 = ((((_template_30_30_230 | rom_instr_pt_139_139) | rom_instr_pt_129_129) | rom_instr_pt_128_128) | rom_instr_pt_127_127)
    _template_30_30_232 = ((((_template_30_30_231 | rom_instr_pt_124_124) | rom_instr_pt_122_122) | rom_instr_pt_118_118) | rom_instr_pt_116_116)
    _template_30_30_233 = ((((_template_30_30_232 | rom_instr_pt_114_114) | rom_instr_pt_113_113) | rom_instr_pt_111_111) | rom_instr_pt_109_109)
    _template_30_30_234 = ((((_template_30_30_233 | rom_instr_pt_108_108) | rom_instr_pt_106_106) | rom_instr_pt_97_97) | rom_instr_pt_96_96)
    _template_30_30_235 = ((((_template_30_30_234 | rom_instr_pt_95_95) | rom_instr_pt_91_91) | rom_instr_pt_88_88) | rom_instr_pt_87_87)
    _template_30_30_236 = ((((_template_30_30_235 | rom_instr_pt_78_78) | rom_instr_pt_75_75) | rom_instr_pt_73_73) | rom_instr_pt_68_68)
    _template_30_30_237 = ((((_template_30_30_236 | rom_instr_pt_66_66) | rom_instr_pt_61_61) | rom_instr_pt_35_35) | rom_instr_pt_28_28)
    _template_30_30_238 = ((((_template_30_30_237 | rom_instr_pt_27_27) | rom_instr_pt_23_23) | rom_instr_pt_20_20) | rom_instr_pt_17_17)
    template_30_30 <= ((_template_30_30_238 | rom_instr_pt_8_8) | rom_instr_pt_6_6)
    _template_31_31_239 = ((((rom_instr_pt_199_199 | rom_instr_pt_196_196) | rom_instr_pt_175_175) | rom_instr_pt_171_171) | rom_instr_pt_162_162)
    _template_31_31_240 = ((((_template_31_31_239 | rom_instr_pt_120_120) | rom_instr_pt_101_101) | rom_instr_pt_45_45) | rom_instr_pt_34_34)
    template_31_31 <= ((((_template_31_31_240 | rom_instr_pt_33_33) | rom_instr_pt_32_32) | rom_instr_pt_29_29) | rom_instr_pt_19_19)
    template <= cat(
      template_31_31, template_30_30, template_29_29, template_28_28, template_27_27, template_26_26,
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), template_22_22, template_21_21,
      template_20_20, lit(0, width: 1), template_18_18, template_17_17, template_16_16,
      template_15_15, template_14_14, template_13_13, template_12_12, template_11_11, template_10_10,
      template_9_9, template_8_8, template_7_7, template_6_6, template_5_5, template_4_4,
      template_3_3, template_2_2, template_1_1, template_0_0
    )
    count_src_0_0 <= ((((rom_instr_pt_132_132 | rom_instr_pt_65_65) | rom_instr_pt_55_55) | rom_instr_pt_12_12) | rom_instr_pt_1_1)
    count_src_1_1 <= (((rom_instr_pt_132_132 | rom_instr_pt_24_24) | rom_instr_pt_4_4) | rom_instr_pt_1_1)
    count_src_2_2 <= (((rom_instr_pt_132_132 | rom_instr_pt_53_53) | rom_instr_pt_24_24) | rom_instr_pt_1_1)
    count_src <= cat(count_src_2_2, count_src_1_1, count_src_0_0)
    _sel6_10_0_0_241 = ((((rom_instr_pt_138_138 | rom_instr_pt_113_113) | rom_instr_pt_62_62) | rom_instr_pt_44_44) | rom_instr_pt_21_21)
    sel6_10_0_0 <= ((_sel6_10_0_0_241 | rom_instr_pt_19_19) | rom_instr_pt_9_9)
    _sel6_10_1_1_242 = ((((rom_instr_pt_103_103 | rom_instr_pt_80_80) | rom_instr_pt_78_78) | rom_instr_pt_72_72) | rom_instr_pt_41_41)
    sel6_10_1_1 <= ((_sel6_10_1_1_242 | rom_instr_pt_38_38) | rom_instr_pt_25_25)
    sel6_10 <= cat(sel6_10_1_1, sel6_10_0_0)
    _sel11_15_0_0_243 = ((((rom_instr_pt_195_195 | rom_instr_pt_193_193) | rom_instr_pt_189_189) | rom_instr_pt_188_188) | rom_instr_pt_182_182)
    _sel11_15_0_0_244 = ((((_sel11_15_0_0_243 | rom_instr_pt_164_164) | rom_instr_pt_137_137) | rom_instr_pt_104_104) | rom_instr_pt_103_103)
    _sel11_15_0_0_245 = ((((_sel11_15_0_0_244 | rom_instr_pt_99_99) | rom_instr_pt_98_98) | rom_instr_pt_77_77) | rom_instr_pt_54_54)
    _sel11_15_0_0_246 = ((((_sel11_15_0_0_245 | rom_instr_pt_44_44) | rom_instr_pt_41_41) | rom_instr_pt_38_38) | rom_instr_pt_35_35)
    sel11_15_0_0 <= (_sel11_15_0_0_246 | rom_instr_pt_25_25)
    sel11_15_1_1 <= ((rom_instr_pt_164_164 | rom_instr_pt_137_137) | rom_instr_pt_99_99)
    sel11_15 <= cat(sel11_15_1_1, sel11_15_0_0)
    _sel16_20_0_0_247 = ((((rom_instr_pt_198_198 | rom_instr_pt_195_195) | rom_instr_pt_178_178) | rom_instr_pt_174_174) | rom_instr_pt_172_172)
    _sel16_20_0_0_248 = ((((_sel16_20_0_0_247 | rom_instr_pt_167_167) | rom_instr_pt_159_159) | rom_instr_pt_124_124) | rom_instr_pt_103_103)
    _sel16_20_0_0_249 = ((((_sel16_20_0_0_248 | rom_instr_pt_84_84) | rom_instr_pt_80_80) | rom_instr_pt_78_78) | rom_instr_pt_60_60)
    _sel16_20_0_0_250 = ((((_sel16_20_0_0_249 | rom_instr_pt_41_41) | rom_instr_pt_38_38) | rom_instr_pt_35_35) | rom_instr_pt_32_32)
    sel16_20_0_0 <= (((_sel16_20_0_0_250 | rom_instr_pt_27_27) | rom_instr_pt_26_26) | rom_instr_pt_25_25)
    sel16_20_1_1 <= rom_instr_pt_26_26
    sel16_20 <= cat(sel16_20_1_1, sel16_20_0_0)
    sel21_25_0_0 <= ((_sel26_30_20 | rom_instr_pt_37_37) | rom_instr_pt_32_32)
    sel21_25 <= cat(lit(0, width: 1), sel21_25_0_0)
    _loop_addr_1_1_251 = ((((rom_instr_pt_178_178 | rom_instr_pt_155_155) | rom_instr_pt_142_142) | rom_instr_pt_133_133) | rom_instr_pt_125_125)
    _loop_addr_1_1_252 = ((((_loop_addr_1_1_251 | rom_instr_pt_67_67) | rom_instr_pt_60_60) | rom_instr_pt_43_43) | rom_instr_pt_42_42)
    _loop_addr_1_1_253 = ((((_loop_addr_1_1_252 | rom_instr_pt_37_37) | rom_instr_pt_32_32) | rom_instr_pt_27_27) | rom_instr_pt_18_18)
    loop_addr_1_1 <= ((_loop_addr_1_1_253 | rom_instr_pt_7_7) | rom_instr_pt_2_2)
    _loop_addr_2_2_254 = ((((rom_instr_pt_178_178 | rom_instr_pt_142_142) | rom_instr_pt_133_133) | rom_instr_pt_85_85) | rom_instr_pt_60_60)
    loop_addr_2_2 <= ((((_loop_addr_2_2_254 | rom_instr_pt_32_32) | rom_instr_pt_27_27) | rom_instr_pt_25_25) | rom_instr_pt_18_18)
    loop_addr_3_3 <= ((((rom_instr_pt_133_133 | rom_instr_pt_85_85) | rom_instr_pt_81_81) | rom_instr_pt_78_78) | rom_instr_pt_60_60)
    _loop_addr_4_4_255 = ((((rom_instr_pt_178_178 | rom_instr_pt_133_133) | rom_instr_pt_125_125) | rom_instr_pt_85_85) | rom_instr_pt_78_78)
    _loop_addr_4_4_256 = ((((_loop_addr_4_4_255 | rom_instr_pt_60_60) | rom_instr_pt_50_50) | rom_instr_pt_42_42) | rom_instr_pt_27_27)
    loop_addr_4_4 <= ((_loop_addr_4_4_256 | rom_instr_pt_10_10) | rom_instr_pt_7_7)
    _loop_addr_5_5_257 = ((((rom_instr_pt_125_125 | rom_instr_pt_85_85) | rom_instr_pt_67_67) | rom_instr_pt_60_60) | rom_instr_pt_49_49)
    loop_addr_5_5 <= ((_loop_addr_5_5_257 | rom_instr_pt_43_43) | rom_instr_pt_3_3)
    _loop_addr_6_6_258 = ((((rom_instr_pt_133_133 | rom_instr_pt_67_67) | rom_instr_pt_37_37) | rom_instr_pt_18_18) | rom_instr_pt_13_13)
    loop_addr_6_6 <= (((_loop_addr_6_6_258 | rom_instr_pt_11_11) | rom_instr_pt_7_7) | rom_instr_pt_2_2)
    _loop_addr_7_7_259 = ((((rom_instr_pt_164_164 | rom_instr_pt_155_155) | rom_instr_pt_142_142) | rom_instr_pt_133_133) | rom_instr_pt_125_125)
    _loop_addr_7_7_260 = ((((_loop_addr_7_7_259 | rom_instr_pt_85_85) | rom_instr_pt_81_81) | rom_instr_pt_78_78) | rom_instr_pt_67_67)
    _loop_addr_7_7_261 = ((((_loop_addr_7_7_260 | rom_instr_pt_60_60) | rom_instr_pt_43_43) | rom_instr_pt_15_15) | rom_instr_pt_13_13)
    loop_addr_7_7 <= (_loop_addr_7_7_261 | rom_instr_pt_11_11)
    _loop_addr_8_8_262 = ((((rom_instr_pt_156_156 | rom_instr_pt_81_81) | rom_instr_pt_78_78) | rom_instr_pt_60_60) | rom_instr_pt_25_25)
    loop_addr_8_8 <= (((_loop_addr_8_8_262 | rom_instr_pt_18_18) | rom_instr_pt_15_15) | rom_instr_pt_3_3)
    loop_addr_9_9 <= rom_instr_pt_0_0
    loop_addr <= cat(
      loop_addr_9_9, loop_addr_8_8, loop_addr_7_7, loop_addr_6_6, loop_addr_5_5, loop_addr_4_4,
      loop_addr_3_3, loop_addr_2_2, loop_addr_1_1, lit(0, width: 1)
    )
    loop_init <= lit(0, width: 3)
  end
end
