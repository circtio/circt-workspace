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

# dev/verilog/work/fu_lze.v:34 (fixed configuration)
class FuLze < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_lze"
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
  input :f_lze_si
  output :f_lze_so
  input :ex2_act_b
  input :f_eie_ex3_lzo_expo, width: 13
  input :f_eie_ex3_b_expo, width: 13
  input :f_eie_ex3_use_bexp
  input :f_pic_ex3_lzo_dis_prod
  input :f_pic_ex3_sp_lzo
  input :f_pic_ex3_est_recip
  input :f_pic_ex3_est_rsqrt
  input :f_fmt_ex3_pass_msb_dp
  input :f_pic_ex3_frsp_ue1
  input :f_alg_ex3_byp_nonflip
  input :f_pic_ex3_b_valid
  input :f_alg_ex3_sel_byp
  input :f_pic_ex3_to_integer
  input :f_pic_ex3_prenorm
  output :f_lze_ex3_lzo_din, width: 163
  output :f_lze_ex4_sh_rgt_amt, width: 8
  output :f_lze_ex4_sh_rgt_en

  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :sg_0
  wire :ex2_act
  wire :ex3_act
  wire :spare_unused, width: 4
  wire :ex3_dp_001_by
  wire :ex3_sp_001_by
  wire :ex3_addr_dp_by
  wire :ex3_addr_sp_by
  wire :ex3_en_addr_dp_by
  wire :ex3_en_addr_sp_by
  wire :ex3_lzo_en
  wire :ex3_lzo_en_rapsp
  wire :ex3_lzo_en_by
  wire :ex3_expo_neg_dp_by
  wire :ex3_expo_neg_sp_by
  wire :ex3_expo_6_adj_by
  wire :ex3_addr_dp
  wire :ex3_addr_sp
  wire :ex3_addr_sp_rap
  wire :ex3_en_addr_dp
  wire :ex3_en_addr_sp
  wire :ex3_en_addr_sp_rap
  wire :ex3_lzo_cont
  wire :ex3_lzo_cont_dp
  wire :ex3_lzo_cont_sp
  wire :ex3_expo_neg_dp
  wire :ex3_expo_neg_sp
  wire :ex3_expo_6_adj
  wire :ex3_ins_est
  wire :ex3_sh_rgt_en_by
  wire :ex3_sh_rgt_en_p
  wire :ex3_sh_rgt_en
  wire :ex3_lzo_forbyp_0
  wire :ex3_lzo_nonbyp_0
  wire :ex4_sh_rgt_en
  wire :ex3_expo_by, width: 13
  wire :ex3_lzo_dcd_hi_by
  wire :ex3_lzo_dcd_lo_by
  wire :ex3_expo, width: 13
  wire :ex3_lzo_dcd_hi, width: 11
  wire :ex3_lzo_dcd_lo, width: 16
  wire :ex3_expo_p_sim_p, width: 6
  wire :ex3_expo_p_sim_g, width: 5
  wire :ex3_expo_p_sim, width: 6
  wire :ex3_expo_sim_p, width: 6
  wire :ex3_expo_sim_g, width: 5
  wire :ex3_expo_sim, width: 6
  wire :ex3_sh_rgt_amt, width: 8
  wire :ex4_shr_so, width: 9
  wire :ex4_shr_si, width: 9
  wire :act_so, width: 5
  wire :act_si, width: 5
  wire :ex4_sh_rgt_amt, width: 8
  wire :ex3_lzo_dcd_0
  wire :ex3_lzo_dcd_b, width: 163
  wire :unused
  wire :f_alg_ex3_sel_byp_b
  wire :ex3_lzo_nonbyp_0_b
  wire :ex3_lzo_forbyp_0_b
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_din, width: 5
  wire :act_lat_dout, width: 5
  wire :ex4_shr_lat_d_mode
  wire :ex4_shr_lat_delay_lclkr
  wire :ex4_shr_lat_mpw1_b
  wire :ex4_shr_lat_din, width: 9
  wire :ex4_shr_lat_dout, width: 9
  wire :ex3_lzo_dcd_hi_0_0
  wire :ex3_lzo_dcd_hi_1_1
  wire :ex3_lzo_dcd_hi_2_2
  wire :ex3_lzo_dcd_hi_3_3
  wire :ex3_lzo_dcd_hi_4_4
  wire :ex3_lzo_dcd_hi_5_5
  wire :ex3_lzo_dcd_hi_6_6
  wire :ex3_lzo_dcd_hi_7_7
  wire :ex3_lzo_dcd_hi_8_8
  wire :ex3_lzo_dcd_hi_9_9
  wire :ex3_lzo_dcd_hi_10_10
  wire :ex3_lzo_dcd_lo_0_0
  wire :ex3_lzo_dcd_lo_1_1
  wire :ex3_lzo_dcd_lo_2_2
  wire :ex3_lzo_dcd_lo_3_3
  wire :ex3_lzo_dcd_lo_4_4
  wire :ex3_lzo_dcd_lo_5_5
  wire :ex3_lzo_dcd_lo_6_6
  wire :ex3_lzo_dcd_lo_7_7
  wire :ex3_lzo_dcd_lo_8_8
  wire :ex3_lzo_dcd_lo_9_9
  wire :ex3_lzo_dcd_lo_10_10
  wire :ex3_lzo_dcd_lo_11_11
  wire :ex3_lzo_dcd_lo_12_12
  wire :ex3_lzo_dcd_lo_13_13
  wire :ex3_lzo_dcd_lo_14_14
  wire :ex3_lzo_dcd_lo_15_15
  wire :ex3_lzo_dcd_b_0_0
  wire :ex3_lzo_dcd_b_1_1
  wire :ex3_lzo_dcd_b_2_2
  wire :ex3_lzo_dcd_b_3_3
  wire :ex3_lzo_dcd_b_4_4
  wire :ex3_lzo_dcd_b_5_5
  wire :ex3_lzo_dcd_b_6_6
  wire :ex3_lzo_dcd_b_7_7
  wire :ex3_lzo_dcd_b_8_8
  wire :ex3_lzo_dcd_b_9_9
  wire :ex3_lzo_dcd_b_10_10
  wire :ex3_lzo_dcd_b_11_11
  wire :ex3_lzo_dcd_b_12_12
  wire :ex3_lzo_dcd_b_13_13
  wire :ex3_lzo_dcd_b_14_14
  wire :ex3_lzo_dcd_b_15_15
  wire :ex3_lzo_dcd_b_16_16
  wire :ex3_lzo_dcd_b_17_17
  wire :ex3_lzo_dcd_b_18_18
  wire :ex3_lzo_dcd_b_19_19
  wire :ex3_lzo_dcd_b_20_20
  wire :ex3_lzo_dcd_b_21_21
  wire :ex3_lzo_dcd_b_22_22
  wire :ex3_lzo_dcd_b_23_23
  wire :ex3_lzo_dcd_b_24_24
  wire :ex3_lzo_dcd_b_25_25
  wire :ex3_lzo_dcd_b_26_26
  wire :ex3_lzo_dcd_b_27_27
  wire :ex3_lzo_dcd_b_28_28
  wire :ex3_lzo_dcd_b_29_29
  wire :ex3_lzo_dcd_b_30_30
  wire :ex3_lzo_dcd_b_31_31
  wire :ex3_lzo_dcd_b_32_32
  wire :ex3_lzo_dcd_b_33_33
  wire :ex3_lzo_dcd_b_34_34
  wire :ex3_lzo_dcd_b_35_35
  wire :ex3_lzo_dcd_b_36_36
  wire :ex3_lzo_dcd_b_37_37
  wire :ex3_lzo_dcd_b_38_38
  wire :ex3_lzo_dcd_b_39_39
  wire :ex3_lzo_dcd_b_40_40
  wire :ex3_lzo_dcd_b_41_41
  wire :ex3_lzo_dcd_b_42_42
  wire :ex3_lzo_dcd_b_43_43
  wire :ex3_lzo_dcd_b_44_44
  wire :ex3_lzo_dcd_b_45_45
  wire :ex3_lzo_dcd_b_46_46
  wire :ex3_lzo_dcd_b_47_47
  wire :ex3_lzo_dcd_b_48_48
  wire :ex3_lzo_dcd_b_49_49
  wire :ex3_lzo_dcd_b_50_50
  wire :ex3_lzo_dcd_b_51_51
  wire :ex3_lzo_dcd_b_52_52
  wire :ex3_lzo_dcd_b_53_53
  wire :ex3_lzo_dcd_b_54_54
  wire :ex3_lzo_dcd_b_55_55
  wire :ex3_lzo_dcd_b_56_56
  wire :ex3_lzo_dcd_b_57_57
  wire :ex3_lzo_dcd_b_58_58
  wire :ex3_lzo_dcd_b_59_59
  wire :ex3_lzo_dcd_b_60_60
  wire :ex3_lzo_dcd_b_61_61
  wire :ex3_lzo_dcd_b_62_62
  wire :ex3_lzo_dcd_b_63_63
  wire :ex3_lzo_dcd_b_64_64
  wire :ex3_lzo_dcd_b_65_65
  wire :ex3_lzo_dcd_b_66_66
  wire :ex3_lzo_dcd_b_67_67
  wire :ex3_lzo_dcd_b_68_68
  wire :ex3_lzo_dcd_b_69_69
  wire :ex3_lzo_dcd_b_70_70
  wire :ex3_lzo_dcd_b_71_71
  wire :ex3_lzo_dcd_b_72_72
  wire :ex3_lzo_dcd_b_73_73
  wire :ex3_lzo_dcd_b_74_74
  wire :ex3_lzo_dcd_b_75_75
  wire :ex3_lzo_dcd_b_76_76
  wire :ex3_lzo_dcd_b_77_77
  wire :ex3_lzo_dcd_b_78_78
  wire :ex3_lzo_dcd_b_79_79
  wire :ex3_lzo_dcd_b_80_80
  wire :ex3_lzo_dcd_b_81_81
  wire :ex3_lzo_dcd_b_82_82
  wire :ex3_lzo_dcd_b_83_83
  wire :ex3_lzo_dcd_b_84_84
  wire :ex3_lzo_dcd_b_85_85
  wire :ex3_lzo_dcd_b_86_86
  wire :ex3_lzo_dcd_b_87_87
  wire :ex3_lzo_dcd_b_88_88
  wire :ex3_lzo_dcd_b_89_89
  wire :ex3_lzo_dcd_b_90_90
  wire :ex3_lzo_dcd_b_91_91
  wire :ex3_lzo_dcd_b_92_92
  wire :ex3_lzo_dcd_b_93_93
  wire :ex3_lzo_dcd_b_94_94
  wire :ex3_lzo_dcd_b_95_95
  wire :ex3_lzo_dcd_b_96_96
  wire :ex3_lzo_dcd_b_97_97
  wire :ex3_lzo_dcd_b_98_98
  wire :ex3_lzo_dcd_b_99_99
  wire :ex3_lzo_dcd_b_100_100
  wire :ex3_lzo_dcd_b_101_101
  wire :ex3_lzo_dcd_b_102_102
  wire :ex3_lzo_dcd_b_103_103
  wire :ex3_lzo_dcd_b_104_104
  wire :ex3_lzo_dcd_b_105_105
  wire :ex3_lzo_dcd_b_106_106
  wire :ex3_lzo_dcd_b_107_107
  wire :ex3_lzo_dcd_b_108_108
  wire :ex3_lzo_dcd_b_109_109
  wire :ex3_lzo_dcd_b_110_110
  wire :ex3_lzo_dcd_b_111_111
  wire :ex3_lzo_dcd_b_112_112
  wire :ex3_lzo_dcd_b_113_113
  wire :ex3_lzo_dcd_b_114_114
  wire :ex3_lzo_dcd_b_115_115
  wire :ex3_lzo_dcd_b_116_116
  wire :ex3_lzo_dcd_b_117_117
  wire :ex3_lzo_dcd_b_118_118
  wire :ex3_lzo_dcd_b_119_119
  wire :ex3_lzo_dcd_b_120_120
  wire :ex3_lzo_dcd_b_121_121
  wire :ex3_lzo_dcd_b_122_122
  wire :ex3_lzo_dcd_b_123_123
  wire :ex3_lzo_dcd_b_124_124
  wire :ex3_lzo_dcd_b_125_125
  wire :ex3_lzo_dcd_b_126_126
  wire :ex3_lzo_dcd_b_127_127
  wire :ex3_lzo_dcd_b_128_128
  wire :ex3_lzo_dcd_b_129_129
  wire :ex3_lzo_dcd_b_130_130
  wire :ex3_lzo_dcd_b_131_131
  wire :ex3_lzo_dcd_b_132_132
  wire :ex3_lzo_dcd_b_133_133
  wire :ex3_lzo_dcd_b_134_134
  wire :ex3_lzo_dcd_b_135_135
  wire :ex3_lzo_dcd_b_136_136
  wire :ex3_lzo_dcd_b_137_137
  wire :ex3_lzo_dcd_b_138_138
  wire :ex3_lzo_dcd_b_139_139
  wire :ex3_lzo_dcd_b_140_140
  wire :ex3_lzo_dcd_b_141_141
  wire :ex3_lzo_dcd_b_142_142
  wire :ex3_lzo_dcd_b_143_143
  wire :ex3_lzo_dcd_b_144_144
  wire :ex3_lzo_dcd_b_145_145
  wire :ex3_lzo_dcd_b_146_146
  wire :ex3_lzo_dcd_b_147_147
  wire :ex3_lzo_dcd_b_148_148
  wire :ex3_lzo_dcd_b_149_149
  wire :ex3_lzo_dcd_b_150_150
  wire :ex3_lzo_dcd_b_151_151
  wire :ex3_lzo_dcd_b_152_152
  wire :ex3_lzo_dcd_b_153_153
  wire :ex3_lzo_dcd_b_154_154
  wire :ex3_lzo_dcd_b_155_155
  wire :ex3_lzo_dcd_b_156_156
  wire :ex3_lzo_dcd_b_157_157
  wire :ex3_lzo_dcd_b_158_158
  wire :ex3_lzo_dcd_b_159_159
  wire :ex3_lzo_dcd_b_160_160
  wire :ex3_lzo_dcd_b_161_161
  wire :ex3_lzo_dcd_b_162_162
  wire :f_lze_ex3_lzo_din_0_0
  wire :f_lze_ex3_lzo_din_1_1
  wire :f_lze_ex3_lzo_din_2_2
  wire :f_lze_ex3_lzo_din_3_3
  wire :f_lze_ex3_lzo_din_4_4
  wire :f_lze_ex3_lzo_din_5_5
  wire :f_lze_ex3_lzo_din_6_6
  wire :f_lze_ex3_lzo_din_7_7
  wire :f_lze_ex3_lzo_din_8_8
  wire :f_lze_ex3_lzo_din_9_9
  wire :f_lze_ex3_lzo_din_10_10
  wire :f_lze_ex3_lzo_din_11_11
  wire :f_lze_ex3_lzo_din_12_12
  wire :f_lze_ex3_lzo_din_13_13
  wire :f_lze_ex3_lzo_din_14_14
  wire :f_lze_ex3_lzo_din_15_15
  wire :f_lze_ex3_lzo_din_16_16
  wire :f_lze_ex3_lzo_din_17_17
  wire :f_lze_ex3_lzo_din_18_18
  wire :f_lze_ex3_lzo_din_19_19
  wire :f_lze_ex3_lzo_din_20_20
  wire :f_lze_ex3_lzo_din_21_21
  wire :f_lze_ex3_lzo_din_22_22
  wire :f_lze_ex3_lzo_din_23_23
  wire :f_lze_ex3_lzo_din_24_24
  wire :f_lze_ex3_lzo_din_25_25
  wire :f_lze_ex3_lzo_din_26_26
  wire :f_lze_ex3_lzo_din_27_27
  wire :f_lze_ex3_lzo_din_28_28
  wire :f_lze_ex3_lzo_din_29_29
  wire :f_lze_ex3_lzo_din_30_30
  wire :f_lze_ex3_lzo_din_31_31
  wire :f_lze_ex3_lzo_din_32_32
  wire :f_lze_ex3_lzo_din_33_33
  wire :f_lze_ex3_lzo_din_34_34
  wire :f_lze_ex3_lzo_din_35_35
  wire :f_lze_ex3_lzo_din_36_36
  wire :f_lze_ex3_lzo_din_37_37
  wire :f_lze_ex3_lzo_din_38_38
  wire :f_lze_ex3_lzo_din_39_39
  wire :f_lze_ex3_lzo_din_40_40
  wire :f_lze_ex3_lzo_din_41_41
  wire :f_lze_ex3_lzo_din_42_42
  wire :f_lze_ex3_lzo_din_43_43
  wire :f_lze_ex3_lzo_din_44_44
  wire :f_lze_ex3_lzo_din_45_45
  wire :f_lze_ex3_lzo_din_46_46
  wire :f_lze_ex3_lzo_din_47_47
  wire :f_lze_ex3_lzo_din_48_48
  wire :f_lze_ex3_lzo_din_49_49
  wire :f_lze_ex3_lzo_din_50_50
  wire :f_lze_ex3_lzo_din_51_51
  wire :f_lze_ex3_lzo_din_52_52
  wire :f_lze_ex3_lzo_din_53_53
  wire :f_lze_ex3_lzo_din_54_54
  wire :f_lze_ex3_lzo_din_55_55
  wire :f_lze_ex3_lzo_din_56_56
  wire :f_lze_ex3_lzo_din_57_57
  wire :f_lze_ex3_lzo_din_58_58
  wire :f_lze_ex3_lzo_din_59_59
  wire :f_lze_ex3_lzo_din_60_60
  wire :f_lze_ex3_lzo_din_61_61
  wire :f_lze_ex3_lzo_din_62_62
  wire :f_lze_ex3_lzo_din_63_63
  wire :f_lze_ex3_lzo_din_64_64
  wire :f_lze_ex3_lzo_din_65_65
  wire :f_lze_ex3_lzo_din_66_66
  wire :f_lze_ex3_lzo_din_67_67
  wire :f_lze_ex3_lzo_din_68_68
  wire :f_lze_ex3_lzo_din_69_69
  wire :f_lze_ex3_lzo_din_70_70
  wire :f_lze_ex3_lzo_din_71_71
  wire :f_lze_ex3_lzo_din_72_72
  wire :f_lze_ex3_lzo_din_73_73
  wire :f_lze_ex3_lzo_din_74_74
  wire :f_lze_ex3_lzo_din_75_75
  wire :f_lze_ex3_lzo_din_76_76
  wire :f_lze_ex3_lzo_din_77_77
  wire :f_lze_ex3_lzo_din_78_78
  wire :f_lze_ex3_lzo_din_79_79
  wire :f_lze_ex3_lzo_din_80_80
  wire :f_lze_ex3_lzo_din_81_81
  wire :f_lze_ex3_lzo_din_82_82
  wire :f_lze_ex3_lzo_din_83_83
  wire :f_lze_ex3_lzo_din_84_84
  wire :f_lze_ex3_lzo_din_85_85
  wire :f_lze_ex3_lzo_din_86_86
  wire :f_lze_ex3_lzo_din_87_87
  wire :f_lze_ex3_lzo_din_88_88
  wire :f_lze_ex3_lzo_din_89_89
  wire :f_lze_ex3_lzo_din_90_90
  wire :f_lze_ex3_lzo_din_91_91
  wire :f_lze_ex3_lzo_din_92_92
  wire :f_lze_ex3_lzo_din_93_93
  wire :f_lze_ex3_lzo_din_94_94
  wire :f_lze_ex3_lzo_din_95_95
  wire :f_lze_ex3_lzo_din_96_96
  wire :f_lze_ex3_lzo_din_97_97
  wire :f_lze_ex3_lzo_din_98_98
  wire :f_lze_ex3_lzo_din_99_99
  wire :f_lze_ex3_lzo_din_100_100
  wire :f_lze_ex3_lzo_din_101_101
  wire :f_lze_ex3_lzo_din_102_102
  wire :f_lze_ex3_lzo_din_103_103
  wire :f_lze_ex3_lzo_din_104_104
  wire :f_lze_ex3_lzo_din_105_105
  wire :f_lze_ex3_lzo_din_106_106
  wire :f_lze_ex3_lzo_din_107_107
  wire :f_lze_ex3_lzo_din_108_108
  wire :f_lze_ex3_lzo_din_109_109
  wire :f_lze_ex3_lzo_din_110_110
  wire :f_lze_ex3_lzo_din_111_111
  wire :f_lze_ex3_lzo_din_112_112
  wire :f_lze_ex3_lzo_din_113_113
  wire :f_lze_ex3_lzo_din_114_114
  wire :f_lze_ex3_lzo_din_115_115
  wire :f_lze_ex3_lzo_din_116_116
  wire :f_lze_ex3_lzo_din_117_117
  wire :f_lze_ex3_lzo_din_118_118
  wire :f_lze_ex3_lzo_din_119_119
  wire :f_lze_ex3_lzo_din_120_120
  wire :f_lze_ex3_lzo_din_121_121
  wire :f_lze_ex3_lzo_din_122_122
  wire :f_lze_ex3_lzo_din_123_123
  wire :f_lze_ex3_lzo_din_124_124
  wire :f_lze_ex3_lzo_din_125_125
  wire :f_lze_ex3_lzo_din_126_126
  wire :f_lze_ex3_lzo_din_127_127
  wire :f_lze_ex3_lzo_din_128_128
  wire :f_lze_ex3_lzo_din_129_129
  wire :f_lze_ex3_lzo_din_130_130
  wire :f_lze_ex3_lzo_din_131_131
  wire :f_lze_ex3_lzo_din_132_132
  wire :f_lze_ex3_lzo_din_133_133
  wire :f_lze_ex3_lzo_din_134_134
  wire :f_lze_ex3_lzo_din_135_135
  wire :f_lze_ex3_lzo_din_136_136
  wire :f_lze_ex3_lzo_din_137_137
  wire :f_lze_ex3_lzo_din_138_138
  wire :f_lze_ex3_lzo_din_139_139
  wire :f_lze_ex3_lzo_din_140_140
  wire :f_lze_ex3_lzo_din_141_141
  wire :f_lze_ex3_lzo_din_142_142
  wire :f_lze_ex3_lzo_din_143_143
  wire :f_lze_ex3_lzo_din_144_144
  wire :f_lze_ex3_lzo_din_145_145
  wire :f_lze_ex3_lzo_din_146_146
  wire :f_lze_ex3_lzo_din_147_147
  wire :f_lze_ex3_lzo_din_148_148
  wire :f_lze_ex3_lzo_din_149_149
  wire :f_lze_ex3_lzo_din_150_150
  wire :f_lze_ex3_lzo_din_151_151
  wire :f_lze_ex3_lzo_din_152_152
  wire :f_lze_ex3_lzo_din_153_153
  wire :f_lze_ex3_lzo_din_154_154
  wire :f_lze_ex3_lzo_din_155_155
  wire :f_lze_ex3_lzo_din_156_156
  wire :f_lze_ex3_lzo_din_157_157
  wire :f_lze_ex3_lzo_din_158_158
  wire :f_lze_ex3_lzo_din_159_159
  wire :f_lze_ex3_lzo_din_160_160
  wire :f_lze_ex3_lzo_din_161_161
  wire :f_lze_ex3_lzo_din_162_162
  wire :ex3_expo_p_sim_g_0_0
  wire :ex3_expo_p_sim_g_1_1
  wire :ex3_expo_p_sim_g_2_2
  wire :ex3_expo_p_sim_g_3_3
  wire :ex3_expo_p_sim_g_4_4
  wire :ex3_expo_p_sim_0_0
  wire :ex3_expo_p_sim_1_1
  wire :ex3_expo_p_sim_2_2
  wire :ex3_expo_p_sim_3_3
  wire :ex3_expo_p_sim_4_4
  wire :ex3_expo_p_sim_5_5
  wire :ex3_expo_sim_g_0_0
  wire :ex3_expo_sim_g_1_1
  wire :ex3_expo_sim_g_2_2
  wire :ex3_expo_sim_g_3_3
  wire :ex3_expo_sim_g_4_4
  wire :ex3_expo_sim_0_0
  wire :ex3_expo_sim_1_1
  wire :ex3_expo_sim_2_2
  wire :ex3_expo_sim_3_3
  wire :ex3_expo_sim_4_4
  wire :ex3_expo_sim_5_5
  wire :ex3_sh_rgt_amt_0_0
  wire :ex3_sh_rgt_amt_1_1
  wire :ex3_sh_rgt_amt_2_2
  wire :ex3_sh_rgt_amt_3_3
  wire :ex3_sh_rgt_amt_4_4
  wire :ex3_sh_rgt_amt_5_5
  wire :spare_unused_0_0
  wire :spare_unused_1_1
  wire :spare_unused_2_2
  wire :spare_unused_3_3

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

  instance :ex4_shr_lat, TriRlmregP284
  port :vdd => [:ex4_shr_lat, :vd]
  port :gnd => [:ex4_shr_lat, :gd]
  port :clk => [:ex4_shr_lat, :clk]
  port :rst => [:ex4_shr_lat, :rst]
  port :ex3_act => [:ex4_shr_lat, :act]
  port :force_t => [:ex4_shr_lat, :force_t]
  port :thold_0_b => [:ex4_shr_lat, :thold_b]
  port :ex4_shr_lat_d_mode => [:ex4_shr_lat, :d_mode]
  port :sg_0 => [:ex4_shr_lat, :sg]
  port :ex4_shr_lat_delay_lclkr => [:ex4_shr_lat, :delay_lclkr]
  port :ex4_shr_lat_mpw1_b => [:ex4_shr_lat, :mpw1_b]
  port :mpw2_b => [:ex4_shr_lat, :mpw2_b]
  port :ex4_shr_si => [:ex4_shr_lat, :scin]
  port :ex4_shr_lat_din => [:ex4_shr_lat, :din]
  port [:ex4_shr_lat, :scout] => :ex4_shr_so
  port [:ex4_shr_lat, :dout] => :ex4_shr_lat_dout

  behavior do
    unused <= ex3_lzo_dcd_b_162_162
    ex2_act <= (~ex2_act_b)
    _ex3_dp_001_by_1 = (((((~ex3_expo_by[12]) & (~ex3_expo_by[11])) & (~ex3_expo_by[10])) & (~ex3_expo_by[9])) & (~ex3_expo_by[8]))
    _ex3_dp_001_by_2 = ((((_ex3_dp_001_by_1 & (~ex3_expo_by[7])) & (~ex3_expo_by[6])) & (~ex3_expo_by[5])) & (~ex3_expo_by[4]))
    ex3_dp_001_by <= ((((_ex3_dp_001_by_2 & (~ex3_expo_by[3])) & (~ex3_expo_by[2])) & (~ex3_expo_by[1])) & ex3_expo_by[0])
    _ex3_sp_001_by_3 = (((((~ex3_expo_by[12]) & (~ex3_expo_by[11])) & (~ex3_expo_by[10])) & ex3_expo_by[9]) & ex3_expo_by[8])
    _ex3_sp_001_by_4 = ((((_ex3_sp_001_by_3 & ex3_expo_by[7]) & (~ex3_expo_by[6])) & (~ex3_expo_by[5])) & (~ex3_expo_by[4]))
    ex3_sp_001_by <= ((((_ex3_sp_001_by_4 & (~ex3_expo_by[3])) & (~ex3_expo_by[2])) & (~ex3_expo_by[1])) & ex3_expo_by[0])
    ex3_expo_by <= f_eie_ex3_b_expo
    ex3_addr_dp_by <= _ex3_dp_001_by_1
    ex3_addr_sp_by <= _ex3_sp_001_by_3
    ex3_en_addr_dp_by <= (ex3_addr_dp_by & ex3_lzo_cont_dp)
    ex3_en_addr_sp_by <= (ex3_addr_sp_by & ex3_lzo_cont_sp)
    ex3_lzo_en_by <= ((ex3_en_addr_dp_by | ex3_en_addr_sp_by) & ex3_lzo_cont)
    ex3_expo_neg_dp_by <= (((ex3_lzo_en_by & ex3_lzo_dcd_hi_by) & ex3_lzo_dcd_lo_by) | ex3_expo_by[12])
    _ex3_expo_neg_sp_by_5 = ((ex3_expo_by[12] | (((~ex3_expo_by[11]) & (~ex3_expo_by[10])) & (~ex3_expo_by[9]))) | (((~ex3_expo_by[11]) & (~ex3_expo_by[10])) & (~ex3_expo_by[8])))
    _ex3_expo_neg_sp_by_6 = (((((~ex3_expo_by[11]) & (~ex3_expo_by[10])) & ex3_expo_by[9]) & ex3_expo_by[8]) & ex3_expo_by[7])
    _ex3_expo_neg_sp_by_7 = (((((ex3_expo_by[6] | ex3_expo_by[5]) | ex3_expo_by[4]) | ex3_expo_by[3]) | ex3_expo_by[2]) | ex3_expo_by[1])
    ex3_expo_neg_sp_by <= ((_ex3_expo_neg_sp_by_5 | (((~ex3_expo_by[11]) & (~ex3_expo_by[10])) & (~ex3_expo_by[7]))) | (_ex3_expo_neg_sp_by_6 & (~(_ex3_expo_neg_sp_by_7 | ex3_expo_by[0]))))
    ex3_expo_6_adj_by <= (((~ex3_expo_by[7]) & f_pic_ex3_sp_lzo) | (ex3_expo_by[7] & (~f_pic_ex3_sp_lzo)))
    ex3_lzo_dcd_0 <= (ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_14_14)
    ex3_lzo_dcd_hi_by <= (((((~ex3_expo_6_adj_by) & (~ex3_expo_by[6])) & (~ex3_expo_by[5])) & (~ex3_expo_by[4])) & ex3_lzo_en_by)
    ex3_lzo_dcd_lo_by <= ((((~ex3_expo_by[3]) & (~ex3_expo_by[2])) & (~ex3_expo_by[1])) & (~ex3_expo_by[0]))
    ex3_expo <= f_eie_ex3_lzo_expo
    ex3_addr_dp <= (((((~ex3_expo[12]) & (~ex3_expo[11])) & (~ex3_expo[10])) & (~ex3_expo[9])) & (~ex3_expo[8]))
    ex3_addr_sp <= (((((~ex3_expo[12]) & (~ex3_expo[11])) & (~ex3_expo[10])) & ex3_expo[9]) & ex3_expo[8])
    ex3_addr_sp_rap <= (((((~ex3_expo[12]) & (~ex3_expo[11])) & ex3_expo[10]) & (~ex3_expo[9])) & (~ex3_expo[8]))
    ex3_en_addr_dp <= (ex3_addr_dp & ex3_lzo_cont_dp)
    ex3_en_addr_sp <= (ex3_addr_sp & ex3_lzo_cont_sp)
    ex3_en_addr_sp_rap <= (ex3_addr_sp_rap & ex3_lzo_cont_sp)
    ex3_lzo_cont <= (~f_pic_ex3_lzo_dis_prod)
    ex3_lzo_cont_dp <= ((~f_pic_ex3_lzo_dis_prod) & (~f_pic_ex3_sp_lzo))
    ex3_lzo_cont_sp <= ((~f_pic_ex3_lzo_dis_prod) & f_pic_ex3_sp_lzo)
    ex3_lzo_en <= ((ex3_en_addr_dp | ex3_en_addr_sp) & ex3_lzo_cont)
    ex3_lzo_en_rapsp <= ((ex3_en_addr_dp | ex3_en_addr_sp_rap) & ex3_lzo_cont)
    ex3_expo_neg_dp <= (((ex3_lzo_en & ex3_lzo_dcd_hi_10_10) & ex3_lzo_dcd_lo_15_15) | ex3_expo[12])
    _ex3_expo_neg_sp_8 = ((ex3_expo[12] | (((~ex3_expo[11]) & (~ex3_expo[10])) & (~ex3_expo[9]))) | (((~ex3_expo[11]) & (~ex3_expo[10])) & (~ex3_expo[8])))
    _ex3_expo_neg_sp_9 = ((((((ex3_expo[6] | ex3_expo[5]) | ex3_expo[4]) | ex3_expo[3]) | ex3_expo[2]) | ex3_expo[1]) | ex3_expo[0])
    _ex3_expo_neg_sp_10 = ((((((~ex3_expo[11]) & (~ex3_expo[10])) & ex3_expo[9]) & ex3_expo[8]) & ex3_expo[7]) & (~_ex3_expo_neg_sp_9))
    ex3_expo_neg_sp <= ((_ex3_expo_neg_sp_8 | (((~ex3_expo[11]) & (~ex3_expo[10])) & (~ex3_expo[7]))) | _ex3_expo_neg_sp_10)
    ex3_expo_6_adj <= (((~ex3_expo[7]) & f_pic_ex3_sp_lzo) | (ex3_expo[7] & (~f_pic_ex3_sp_lzo)))
    f_alg_ex3_sel_byp_b <= (~f_alg_ex3_sel_byp)
    ex3_lzo_nonbyp_0_b <= (~ex3_lzo_nonbyp_0)
    ex3_lzo_forbyp_0_b <= (~ex3_lzo_forbyp_0)
    ex3_ins_est <= (f_pic_ex3_est_recip | f_pic_ex3_est_rsqrt)
    _ex3_sh_rgt_en_by_11 = ((((f_eie_ex3_use_bexp & ex3_expo_neg_sp_by) & ex3_lzo_cont_sp) & (~f_alg_ex3_byp_nonflip)) & (~ex3_ins_est))
    _ex3_sh_rgt_en_by_12 = ((((f_eie_ex3_use_bexp & ex3_expo_neg_dp_by) & ex3_lzo_cont_dp) & (~f_alg_ex3_byp_nonflip)) & (~ex3_ins_est))
    ex3_sh_rgt_en_by <= (_ex3_sh_rgt_en_by_11 | _ex3_sh_rgt_en_by_12)
    ex3_sh_rgt_en_p <= (((((~f_eie_ex3_use_bexp) & ex3_expo_neg_sp) & ex3_lzo_cont_sp) & (~f_alg_ex3_byp_nonflip)) | ((((~f_eie_ex3_use_bexp) & ex3_expo_neg_dp) & ex3_lzo_cont_dp) & (~f_alg_ex3_byp_nonflip)))
    ex3_sh_rgt_en <= (ex3_sh_rgt_en_by | ex3_sh_rgt_en_p)
    ex3_expo_p_sim_p <= (~ex3_expo[5..0])
    ex3_expo_sim_p <= (~ex3_expo_by[5..0])
    _ex3_lzo_forbyp_0_13 = (((f_pic_ex3_est_recip | f_pic_ex3_est_rsqrt) | (f_alg_ex3_byp_nonflip & (~f_pic_ex3_prenorm))) | ((~f_fmt_ex3_pass_msb_dp) & (~f_pic_ex3_lzo_dis_prod)))
    ex3_lzo_forbyp_0 <= ((_ex3_lzo_forbyp_0_13 | ((ex3_expo_neg_dp_by | ex3_dp_001_by) & ex3_lzo_cont_dp)) | ((ex3_expo_neg_sp_by | ex3_sp_001_by) & ex3_lzo_cont_sp))
    _ex3_lzo_nonbyp_0_14 = (((ex3_lzo_dcd_0 | (ex3_expo_neg_dp & ex3_lzo_cont_dp)) | (ex3_expo_neg_sp & ex3_lzo_cont_sp)) | f_pic_ex3_est_recip)
    ex3_lzo_nonbyp_0 <= (_ex3_lzo_nonbyp_0_14 | f_pic_ex3_est_rsqrt)
    f_lze_ex4_sh_rgt_amt <= ex4_sh_rgt_amt
    f_lze_ex4_sh_rgt_en <= ex4_sh_rgt_en
    ex4_shr_si <= cat(ex4_shr_so[7..0], f_lze_si)
    act_si <= cat(act_so[3..0], ex4_shr_so[8])
    f_lze_so <= act_so[4]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_din <= cat(spare_unused_3_3, spare_unused_2_2, ex2_act, spare_unused_1_1, spare_unused_0_0)
    ex3_act <= act_lat_dout[2]
    ex4_shr_lat_d_mode <= lit(1, width: 1)
    ex4_shr_lat_delay_lclkr <= delay_lclkr[0]
    ex4_shr_lat_mpw1_b <= mpw1_b[0]
    ex4_shr_lat_din <= cat(ex3_sh_rgt_amt, ex3_sh_rgt_en)
    ex4_sh_rgt_en <= ex4_shr_lat_dout[0]
    ex4_sh_rgt_amt <= ex4_shr_lat_dout[8..1]
    ex3_lzo_dcd_hi_0_0 <= ((((ex3_expo_6_adj & (~ex3_expo[6])) & ex3_expo[5]) & (~ex3_expo[4])) & ex3_lzo_en_rapsp)
    ex3_lzo_dcd_hi_1_1 <= ((((ex3_expo_6_adj & (~ex3_expo[6])) & (~ex3_expo[5])) & ex3_expo[4]) & ex3_lzo_en_rapsp)
    ex3_lzo_dcd_hi_2_2 <= ((((ex3_expo_6_adj & (~ex3_expo[6])) & (~ex3_expo[5])) & (~ex3_expo[4])) & ex3_lzo_en_rapsp)
    ex3_lzo_dcd_hi_3_3 <= (((((~ex3_expo_6_adj) & ex3_expo[6]) & ex3_expo[5]) & ex3_expo[4]) & ex3_lzo_en)
    ex3_lzo_dcd_hi_4_4 <= (((((~ex3_expo_6_adj) & ex3_expo[6]) & ex3_expo[5]) & (~ex3_expo[4])) & ex3_lzo_en)
    ex3_lzo_dcd_hi_5_5 <= (((((~ex3_expo_6_adj) & ex3_expo[6]) & (~ex3_expo[5])) & ex3_expo[4]) & ex3_lzo_en)
    ex3_lzo_dcd_hi_6_6 <= (((((~ex3_expo_6_adj) & ex3_expo[6]) & (~ex3_expo[5])) & (~ex3_expo[4])) & ex3_lzo_en)
    ex3_lzo_dcd_hi_7_7 <= (((((~ex3_expo_6_adj) & (~ex3_expo[6])) & ex3_expo[5]) & ex3_expo[4]) & ex3_lzo_en)
    ex3_lzo_dcd_hi_8_8 <= (((((~ex3_expo_6_adj) & (~ex3_expo[6])) & ex3_expo[5]) & (~ex3_expo[4])) & ex3_lzo_en)
    ex3_lzo_dcd_hi_9_9 <= (((((~ex3_expo_6_adj) & (~ex3_expo[6])) & (~ex3_expo[5])) & ex3_expo[4]) & ex3_lzo_en)
    ex3_lzo_dcd_hi_10_10 <= (((((~ex3_expo_6_adj) & (~ex3_expo[6])) & (~ex3_expo[5])) & (~ex3_expo[4])) & ex3_lzo_en)
    ex3_lzo_dcd_hi <= cat(
      ex3_lzo_dcd_hi_10_10, ex3_lzo_dcd_hi_9_9, ex3_lzo_dcd_hi_8_8, ex3_lzo_dcd_hi_7_7,
      ex3_lzo_dcd_hi_6_6, ex3_lzo_dcd_hi_5_5, ex3_lzo_dcd_hi_4_4, ex3_lzo_dcd_hi_3_3,
      ex3_lzo_dcd_hi_2_2, ex3_lzo_dcd_hi_1_1, ex3_lzo_dcd_hi_0_0
    )
    ex3_lzo_dcd_lo_0_0 <= (((ex3_expo[3] & ex3_expo[2]) & ex3_expo[1]) & ex3_expo[0])
    ex3_lzo_dcd_lo_1_1 <= (((ex3_expo[3] & ex3_expo[2]) & ex3_expo[1]) & (~ex3_expo[0]))
    ex3_lzo_dcd_lo_2_2 <= (((ex3_expo[3] & ex3_expo[2]) & (~ex3_expo[1])) & ex3_expo[0])
    ex3_lzo_dcd_lo_3_3 <= (((ex3_expo[3] & ex3_expo[2]) & (~ex3_expo[1])) & (~ex3_expo[0]))
    ex3_lzo_dcd_lo_4_4 <= (((ex3_expo[3] & (~ex3_expo[2])) & ex3_expo[1]) & ex3_expo[0])
    ex3_lzo_dcd_lo_5_5 <= (((ex3_expo[3] & (~ex3_expo[2])) & ex3_expo[1]) & (~ex3_expo[0]))
    ex3_lzo_dcd_lo_6_6 <= (((ex3_expo[3] & (~ex3_expo[2])) & (~ex3_expo[1])) & ex3_expo[0])
    ex3_lzo_dcd_lo_7_7 <= (((ex3_expo[3] & (~ex3_expo[2])) & (~ex3_expo[1])) & (~ex3_expo[0]))
    ex3_lzo_dcd_lo_8_8 <= ((((~ex3_expo[3]) & ex3_expo[2]) & ex3_expo[1]) & ex3_expo[0])
    ex3_lzo_dcd_lo_9_9 <= ((((~ex3_expo[3]) & ex3_expo[2]) & ex3_expo[1]) & (~ex3_expo[0]))
    ex3_lzo_dcd_lo_10_10 <= ((((~ex3_expo[3]) & ex3_expo[2]) & (~ex3_expo[1])) & ex3_expo[0])
    ex3_lzo_dcd_lo_11_11 <= ((((~ex3_expo[3]) & ex3_expo[2]) & (~ex3_expo[1])) & (~ex3_expo[0]))
    ex3_lzo_dcd_lo_12_12 <= ((((~ex3_expo[3]) & (~ex3_expo[2])) & ex3_expo[1]) & ex3_expo[0])
    ex3_lzo_dcd_lo_13_13 <= ((((~ex3_expo[3]) & (~ex3_expo[2])) & ex3_expo[1]) & (~ex3_expo[0]))
    ex3_lzo_dcd_lo_14_14 <= ((((~ex3_expo[3]) & (~ex3_expo[2])) & (~ex3_expo[1])) & ex3_expo[0])
    ex3_lzo_dcd_lo_15_15 <= ((((~ex3_expo[3]) & (~ex3_expo[2])) & (~ex3_expo[1])) & (~ex3_expo[0]))
    ex3_lzo_dcd_lo <= cat(
      ex3_lzo_dcd_lo_15_15, ex3_lzo_dcd_lo_14_14, ex3_lzo_dcd_lo_13_13, ex3_lzo_dcd_lo_12_12,
      ex3_lzo_dcd_lo_11_11, ex3_lzo_dcd_lo_10_10, ex3_lzo_dcd_lo_9_9, ex3_lzo_dcd_lo_8_8,
      ex3_lzo_dcd_lo_7_7, ex3_lzo_dcd_lo_6_6, ex3_lzo_dcd_lo_5_5, ex3_lzo_dcd_lo_4_4,
      ex3_lzo_dcd_lo_3_3, ex3_lzo_dcd_lo_2_2, ex3_lzo_dcd_lo_1_1, ex3_lzo_dcd_lo_0_0
    )
    ex3_lzo_dcd_b_0_0 <= (~(ex3_lzo_dcd_hi_0_0 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_1_1 <= (~(ex3_lzo_dcd_hi_0_0 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_2_2 <= (~(ex3_lzo_dcd_hi_0_0 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b_3_3 <= (~(ex3_lzo_dcd_hi_0_0 & ex3_lzo_dcd_lo_15_15))
    ex3_lzo_dcd_b_4_4 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_0_0))
    ex3_lzo_dcd_b_5_5 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_1_1))
    ex3_lzo_dcd_b_6_6 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_2_2))
    ex3_lzo_dcd_b_7_7 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_3_3))
    ex3_lzo_dcd_b_8_8 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_4_4))
    ex3_lzo_dcd_b_9_9 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_5_5))
    ex3_lzo_dcd_b_10_10 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_6_6))
    ex3_lzo_dcd_b_11_11 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_7_7))
    ex3_lzo_dcd_b_12_12 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_8_8))
    ex3_lzo_dcd_b_13_13 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_9_9))
    ex3_lzo_dcd_b_14_14 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_10_10))
    ex3_lzo_dcd_b_15_15 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_11_11))
    ex3_lzo_dcd_b_16_16 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_17_17 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_18_18 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b_19_19 <= (~(ex3_lzo_dcd_hi_1_1 & ex3_lzo_dcd_lo_15_15))
    ex3_lzo_dcd_b_20_20 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_0_0))
    ex3_lzo_dcd_b_21_21 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_1_1))
    ex3_lzo_dcd_b_22_22 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_2_2))
    ex3_lzo_dcd_b_23_23 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_3_3))
    ex3_lzo_dcd_b_24_24 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_4_4))
    ex3_lzo_dcd_b_25_25 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_5_5))
    ex3_lzo_dcd_b_26_26 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_6_6))
    ex3_lzo_dcd_b_27_27 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_7_7))
    ex3_lzo_dcd_b_28_28 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_8_8))
    ex3_lzo_dcd_b_29_29 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_9_9))
    ex3_lzo_dcd_b_30_30 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_10_10))
    ex3_lzo_dcd_b_31_31 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_11_11))
    ex3_lzo_dcd_b_32_32 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_33_33 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_34_34 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b_35_35 <= (~(ex3_lzo_dcd_hi_2_2 & ex3_lzo_dcd_lo_15_15))
    ex3_lzo_dcd_b_36_36 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_0_0))
    ex3_lzo_dcd_b_37_37 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_1_1))
    ex3_lzo_dcd_b_38_38 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_2_2))
    ex3_lzo_dcd_b_39_39 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_3_3))
    ex3_lzo_dcd_b_40_40 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_4_4))
    ex3_lzo_dcd_b_41_41 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_5_5))
    ex3_lzo_dcd_b_42_42 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_6_6))
    ex3_lzo_dcd_b_43_43 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_7_7))
    ex3_lzo_dcd_b_44_44 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_8_8))
    ex3_lzo_dcd_b_45_45 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_9_9))
    ex3_lzo_dcd_b_46_46 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_10_10))
    ex3_lzo_dcd_b_47_47 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_11_11))
    ex3_lzo_dcd_b_48_48 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_49_49 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_50_50 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b_51_51 <= (~(ex3_lzo_dcd_hi_3_3 & ex3_lzo_dcd_lo_15_15))
    ex3_lzo_dcd_b_52_52 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_0_0))
    ex3_lzo_dcd_b_53_53 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_1_1))
    ex3_lzo_dcd_b_54_54 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_2_2))
    ex3_lzo_dcd_b_55_55 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_3_3))
    ex3_lzo_dcd_b_56_56 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_4_4))
    ex3_lzo_dcd_b_57_57 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_5_5))
    ex3_lzo_dcd_b_58_58 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_6_6))
    ex3_lzo_dcd_b_59_59 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_7_7))
    ex3_lzo_dcd_b_60_60 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_8_8))
    ex3_lzo_dcd_b_61_61 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_9_9))
    ex3_lzo_dcd_b_62_62 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_10_10))
    ex3_lzo_dcd_b_63_63 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_11_11))
    ex3_lzo_dcd_b_64_64 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_65_65 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_66_66 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b_67_67 <= (~(ex3_lzo_dcd_hi_4_4 & ex3_lzo_dcd_lo_15_15))
    ex3_lzo_dcd_b_68_68 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_0_0))
    ex3_lzo_dcd_b_69_69 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_1_1))
    ex3_lzo_dcd_b_70_70 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_2_2))
    ex3_lzo_dcd_b_71_71 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_3_3))
    ex3_lzo_dcd_b_72_72 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_4_4))
    ex3_lzo_dcd_b_73_73 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_5_5))
    ex3_lzo_dcd_b_74_74 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_6_6))
    ex3_lzo_dcd_b_75_75 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_7_7))
    ex3_lzo_dcd_b_76_76 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_8_8))
    ex3_lzo_dcd_b_77_77 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_9_9))
    ex3_lzo_dcd_b_78_78 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_10_10))
    ex3_lzo_dcd_b_79_79 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_11_11))
    ex3_lzo_dcd_b_80_80 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_81_81 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_82_82 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b_83_83 <= (~(ex3_lzo_dcd_hi_5_5 & ex3_lzo_dcd_lo_15_15))
    ex3_lzo_dcd_b_84_84 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_0_0))
    ex3_lzo_dcd_b_85_85 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_1_1))
    ex3_lzo_dcd_b_86_86 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_2_2))
    ex3_lzo_dcd_b_87_87 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_3_3))
    ex3_lzo_dcd_b_88_88 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_4_4))
    ex3_lzo_dcd_b_89_89 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_5_5))
    ex3_lzo_dcd_b_90_90 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_6_6))
    ex3_lzo_dcd_b_91_91 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_7_7))
    ex3_lzo_dcd_b_92_92 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_8_8))
    ex3_lzo_dcd_b_93_93 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_9_9))
    ex3_lzo_dcd_b_94_94 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_10_10))
    ex3_lzo_dcd_b_95_95 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_11_11))
    ex3_lzo_dcd_b_96_96 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_97_97 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_98_98 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b_99_99 <= (~(ex3_lzo_dcd_hi_6_6 & ex3_lzo_dcd_lo_15_15))
    ex3_lzo_dcd_b_100_100 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_0_0))
    ex3_lzo_dcd_b_101_101 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_1_1))
    ex3_lzo_dcd_b_102_102 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_2_2))
    ex3_lzo_dcd_b_103_103 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_3_3))
    ex3_lzo_dcd_b_104_104 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_4_4))
    ex3_lzo_dcd_b_105_105 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_5_5))
    ex3_lzo_dcd_b_106_106 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_6_6))
    ex3_lzo_dcd_b_107_107 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_7_7))
    ex3_lzo_dcd_b_108_108 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_8_8))
    ex3_lzo_dcd_b_109_109 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_9_9))
    ex3_lzo_dcd_b_110_110 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_10_10))
    ex3_lzo_dcd_b_111_111 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_11_11))
    ex3_lzo_dcd_b_112_112 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_113_113 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_114_114 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b_115_115 <= (~(ex3_lzo_dcd_hi_7_7 & ex3_lzo_dcd_lo_15_15))
    ex3_lzo_dcd_b_116_116 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_0_0))
    ex3_lzo_dcd_b_117_117 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_1_1))
    ex3_lzo_dcd_b_118_118 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_2_2))
    ex3_lzo_dcd_b_119_119 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_3_3))
    ex3_lzo_dcd_b_120_120 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_4_4))
    ex3_lzo_dcd_b_121_121 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_5_5))
    ex3_lzo_dcd_b_122_122 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_6_6))
    ex3_lzo_dcd_b_123_123 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_7_7))
    ex3_lzo_dcd_b_124_124 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_8_8))
    ex3_lzo_dcd_b_125_125 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_9_9))
    ex3_lzo_dcd_b_126_126 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_10_10))
    ex3_lzo_dcd_b_127_127 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_11_11))
    ex3_lzo_dcd_b_128_128 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_129_129 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_130_130 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b_131_131 <= (~(ex3_lzo_dcd_hi_8_8 & ex3_lzo_dcd_lo_15_15))
    ex3_lzo_dcd_b_132_132 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_0_0))
    ex3_lzo_dcd_b_133_133 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_1_1))
    ex3_lzo_dcd_b_134_134 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_2_2))
    ex3_lzo_dcd_b_135_135 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_3_3))
    ex3_lzo_dcd_b_136_136 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_4_4))
    ex3_lzo_dcd_b_137_137 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_5_5))
    ex3_lzo_dcd_b_138_138 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_6_6))
    ex3_lzo_dcd_b_139_139 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_7_7))
    ex3_lzo_dcd_b_140_140 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_8_8))
    ex3_lzo_dcd_b_141_141 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_9_9))
    ex3_lzo_dcd_b_142_142 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_10_10))
    ex3_lzo_dcd_b_143_143 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_11_11))
    ex3_lzo_dcd_b_144_144 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_145_145 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_146_146 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b_147_147 <= (~(ex3_lzo_dcd_hi_9_9 & ex3_lzo_dcd_lo_15_15))
    ex3_lzo_dcd_b_148_148 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_0_0))
    ex3_lzo_dcd_b_149_149 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_1_1))
    ex3_lzo_dcd_b_150_150 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_2_2))
    ex3_lzo_dcd_b_151_151 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_3_3))
    ex3_lzo_dcd_b_152_152 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_4_4))
    ex3_lzo_dcd_b_153_153 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_5_5))
    ex3_lzo_dcd_b_154_154 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_6_6))
    ex3_lzo_dcd_b_155_155 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_7_7))
    ex3_lzo_dcd_b_156_156 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_8_8))
    ex3_lzo_dcd_b_157_157 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_9_9))
    ex3_lzo_dcd_b_158_158 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_10_10))
    ex3_lzo_dcd_b_159_159 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_11_11))
    ex3_lzo_dcd_b_160_160 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_12_12))
    ex3_lzo_dcd_b_161_161 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_13_13))
    ex3_lzo_dcd_b_162_162 <= (~(ex3_lzo_dcd_hi_10_10 & ex3_lzo_dcd_lo_14_14))
    ex3_lzo_dcd_b <= cat(
      ex3_lzo_dcd_b_162_162, ex3_lzo_dcd_b_161_161, ex3_lzo_dcd_b_160_160, ex3_lzo_dcd_b_159_159,
      ex3_lzo_dcd_b_158_158, ex3_lzo_dcd_b_157_157, ex3_lzo_dcd_b_156_156, ex3_lzo_dcd_b_155_155,
      ex3_lzo_dcd_b_154_154, ex3_lzo_dcd_b_153_153, ex3_lzo_dcd_b_152_152, ex3_lzo_dcd_b_151_151,
      ex3_lzo_dcd_b_150_150, ex3_lzo_dcd_b_149_149, ex3_lzo_dcd_b_148_148, ex3_lzo_dcd_b_147_147,
      ex3_lzo_dcd_b_146_146, ex3_lzo_dcd_b_145_145, ex3_lzo_dcd_b_144_144, ex3_lzo_dcd_b_143_143,
      ex3_lzo_dcd_b_142_142, ex3_lzo_dcd_b_141_141, ex3_lzo_dcd_b_140_140, ex3_lzo_dcd_b_139_139,
      ex3_lzo_dcd_b_138_138, ex3_lzo_dcd_b_137_137, ex3_lzo_dcd_b_136_136, ex3_lzo_dcd_b_135_135,
      ex3_lzo_dcd_b_134_134, ex3_lzo_dcd_b_133_133, ex3_lzo_dcd_b_132_132, ex3_lzo_dcd_b_131_131,
      ex3_lzo_dcd_b_130_130, ex3_lzo_dcd_b_129_129, ex3_lzo_dcd_b_128_128, ex3_lzo_dcd_b_127_127,
      ex3_lzo_dcd_b_126_126, ex3_lzo_dcd_b_125_125, ex3_lzo_dcd_b_124_124, ex3_lzo_dcd_b_123_123,
      ex3_lzo_dcd_b_122_122, ex3_lzo_dcd_b_121_121, ex3_lzo_dcd_b_120_120, ex3_lzo_dcd_b_119_119,
      ex3_lzo_dcd_b_118_118, ex3_lzo_dcd_b_117_117, ex3_lzo_dcd_b_116_116, ex3_lzo_dcd_b_115_115,
      ex3_lzo_dcd_b_114_114, ex3_lzo_dcd_b_113_113, ex3_lzo_dcd_b_112_112, ex3_lzo_dcd_b_111_111,
      ex3_lzo_dcd_b_110_110, ex3_lzo_dcd_b_109_109, ex3_lzo_dcd_b_108_108, ex3_lzo_dcd_b_107_107,
      ex3_lzo_dcd_b_106_106, ex3_lzo_dcd_b_105_105, ex3_lzo_dcd_b_104_104, ex3_lzo_dcd_b_103_103,
      ex3_lzo_dcd_b_102_102, ex3_lzo_dcd_b_101_101, ex3_lzo_dcd_b_100_100, ex3_lzo_dcd_b_99_99,
      ex3_lzo_dcd_b_98_98, ex3_lzo_dcd_b_97_97, ex3_lzo_dcd_b_96_96, ex3_lzo_dcd_b_95_95,
      ex3_lzo_dcd_b_94_94, ex3_lzo_dcd_b_93_93, ex3_lzo_dcd_b_92_92, ex3_lzo_dcd_b_91_91,
      ex3_lzo_dcd_b_90_90, ex3_lzo_dcd_b_89_89, ex3_lzo_dcd_b_88_88, ex3_lzo_dcd_b_87_87,
      ex3_lzo_dcd_b_86_86, ex3_lzo_dcd_b_85_85, ex3_lzo_dcd_b_84_84, ex3_lzo_dcd_b_83_83,
      ex3_lzo_dcd_b_82_82, ex3_lzo_dcd_b_81_81, ex3_lzo_dcd_b_80_80, ex3_lzo_dcd_b_79_79,
      ex3_lzo_dcd_b_78_78, ex3_lzo_dcd_b_77_77, ex3_lzo_dcd_b_76_76, ex3_lzo_dcd_b_75_75,
      ex3_lzo_dcd_b_74_74, ex3_lzo_dcd_b_73_73, ex3_lzo_dcd_b_72_72, ex3_lzo_dcd_b_71_71,
      ex3_lzo_dcd_b_70_70, ex3_lzo_dcd_b_69_69, ex3_lzo_dcd_b_68_68, ex3_lzo_dcd_b_67_67,
      ex3_lzo_dcd_b_66_66, ex3_lzo_dcd_b_65_65, ex3_lzo_dcd_b_64_64, ex3_lzo_dcd_b_63_63,
      ex3_lzo_dcd_b_62_62, ex3_lzo_dcd_b_61_61, ex3_lzo_dcd_b_60_60, ex3_lzo_dcd_b_59_59,
      ex3_lzo_dcd_b_58_58, ex3_lzo_dcd_b_57_57, ex3_lzo_dcd_b_56_56, ex3_lzo_dcd_b_55_55,
      ex3_lzo_dcd_b_54_54, ex3_lzo_dcd_b_53_53, ex3_lzo_dcd_b_52_52, ex3_lzo_dcd_b_51_51,
      ex3_lzo_dcd_b_50_50, ex3_lzo_dcd_b_49_49, ex3_lzo_dcd_b_48_48, ex3_lzo_dcd_b_47_47,
      ex3_lzo_dcd_b_46_46, ex3_lzo_dcd_b_45_45, ex3_lzo_dcd_b_44_44, ex3_lzo_dcd_b_43_43,
      ex3_lzo_dcd_b_42_42, ex3_lzo_dcd_b_41_41, ex3_lzo_dcd_b_40_40, ex3_lzo_dcd_b_39_39,
      ex3_lzo_dcd_b_38_38, ex3_lzo_dcd_b_37_37, ex3_lzo_dcd_b_36_36, ex3_lzo_dcd_b_35_35,
      ex3_lzo_dcd_b_34_34, ex3_lzo_dcd_b_33_33, ex3_lzo_dcd_b_32_32, ex3_lzo_dcd_b_31_31,
      ex3_lzo_dcd_b_30_30, ex3_lzo_dcd_b_29_29, ex3_lzo_dcd_b_28_28, ex3_lzo_dcd_b_27_27,
      ex3_lzo_dcd_b_26_26, ex3_lzo_dcd_b_25_25, ex3_lzo_dcd_b_24_24, ex3_lzo_dcd_b_23_23,
      ex3_lzo_dcd_b_22_22, ex3_lzo_dcd_b_21_21, ex3_lzo_dcd_b_20_20, ex3_lzo_dcd_b_19_19,
      ex3_lzo_dcd_b_18_18, ex3_lzo_dcd_b_17_17, ex3_lzo_dcd_b_16_16, ex3_lzo_dcd_b_15_15,
      ex3_lzo_dcd_b_14_14, ex3_lzo_dcd_b_13_13, ex3_lzo_dcd_b_12_12, ex3_lzo_dcd_b_11_11,
      ex3_lzo_dcd_b_10_10, ex3_lzo_dcd_b_9_9, ex3_lzo_dcd_b_8_8, ex3_lzo_dcd_b_7_7, ex3_lzo_dcd_b_6_6,
      ex3_lzo_dcd_b_5_5, ex3_lzo_dcd_b_4_4, ex3_lzo_dcd_b_3_3, ex3_lzo_dcd_b_2_2, ex3_lzo_dcd_b_1_1,
      ex3_lzo_dcd_b_0_0
    )
    f_lze_ex3_lzo_din_0_0 <= (~ex3_lzo_dcd_b_0_0)
    f_lze_ex3_lzo_din_1_1 <= (~ex3_lzo_dcd_b_1_1)
    f_lze_ex3_lzo_din_2_2 <= (~ex3_lzo_dcd_b_2_2)
    f_lze_ex3_lzo_din_3_3 <= (~ex3_lzo_dcd_b_3_3)
    f_lze_ex3_lzo_din_4_4 <= (~ex3_lzo_dcd_b_4_4)
    f_lze_ex3_lzo_din_5_5 <= (~ex3_lzo_dcd_b_5_5)
    f_lze_ex3_lzo_din_6_6 <= (~ex3_lzo_dcd_b_6_6)
    f_lze_ex3_lzo_din_7_7 <= (~ex3_lzo_dcd_b_7_7)
    f_lze_ex3_lzo_din_8_8 <= (~ex3_lzo_dcd_b_8_8)
    f_lze_ex3_lzo_din_9_9 <= (~ex3_lzo_dcd_b_9_9)
    f_lze_ex3_lzo_din_10_10 <= (~ex3_lzo_dcd_b_10_10)
    f_lze_ex3_lzo_din_11_11 <= (~ex3_lzo_dcd_b_11_11)
    f_lze_ex3_lzo_din_12_12 <= (~ex3_lzo_dcd_b_12_12)
    f_lze_ex3_lzo_din_13_13 <= (~ex3_lzo_dcd_b_13_13)
    f_lze_ex3_lzo_din_14_14 <= (~ex3_lzo_dcd_b_14_14)
    f_lze_ex3_lzo_din_15_15 <= (~ex3_lzo_dcd_b_15_15)
    f_lze_ex3_lzo_din_16_16 <= (~ex3_lzo_dcd_b_16_16)
    f_lze_ex3_lzo_din_17_17 <= (~ex3_lzo_dcd_b_17_17)
    f_lze_ex3_lzo_din_18_18 <= (~ex3_lzo_dcd_b_18_18)
    f_lze_ex3_lzo_din_19_19 <= (~ex3_lzo_dcd_b_19_19)
    f_lze_ex3_lzo_din_20_20 <= (~ex3_lzo_dcd_b_20_20)
    f_lze_ex3_lzo_din_21_21 <= (~ex3_lzo_dcd_b_21_21)
    f_lze_ex3_lzo_din_22_22 <= (~ex3_lzo_dcd_b_22_22)
    f_lze_ex3_lzo_din_23_23 <= (~ex3_lzo_dcd_b_23_23)
    f_lze_ex3_lzo_din_24_24 <= (~ex3_lzo_dcd_b_24_24)
    f_lze_ex3_lzo_din_25_25 <= (~ex3_lzo_dcd_b_25_25)
    f_lze_ex3_lzo_din_26_26 <= (~ex3_lzo_dcd_b_26_26)
    f_lze_ex3_lzo_din_27_27 <= (~ex3_lzo_dcd_b_27_27)
    f_lze_ex3_lzo_din_28_28 <= (~ex3_lzo_dcd_b_28_28)
    f_lze_ex3_lzo_din_29_29 <= (~ex3_lzo_dcd_b_29_29)
    f_lze_ex3_lzo_din_30_30 <= (~ex3_lzo_dcd_b_30_30)
    f_lze_ex3_lzo_din_31_31 <= (~ex3_lzo_dcd_b_31_31)
    f_lze_ex3_lzo_din_32_32 <= (~ex3_lzo_dcd_b_32_32)
    f_lze_ex3_lzo_din_33_33 <= (~ex3_lzo_dcd_b_33_33)
    f_lze_ex3_lzo_din_34_34 <= (~ex3_lzo_dcd_b_34_34)
    f_lze_ex3_lzo_din_35_35 <= (~ex3_lzo_dcd_b_35_35)
    f_lze_ex3_lzo_din_36_36 <= (~ex3_lzo_dcd_b_36_36)
    f_lze_ex3_lzo_din_37_37 <= (~ex3_lzo_dcd_b_37_37)
    f_lze_ex3_lzo_din_38_38 <= (~ex3_lzo_dcd_b_38_38)
    f_lze_ex3_lzo_din_39_39 <= (~ex3_lzo_dcd_b_39_39)
    f_lze_ex3_lzo_din_40_40 <= (~ex3_lzo_dcd_b_40_40)
    f_lze_ex3_lzo_din_41_41 <= (~ex3_lzo_dcd_b_41_41)
    f_lze_ex3_lzo_din_42_42 <= (~ex3_lzo_dcd_b_42_42)
    f_lze_ex3_lzo_din_43_43 <= (~ex3_lzo_dcd_b_43_43)
    f_lze_ex3_lzo_din_44_44 <= (~ex3_lzo_dcd_b_44_44)
    f_lze_ex3_lzo_din_45_45 <= (~ex3_lzo_dcd_b_45_45)
    f_lze_ex3_lzo_din_46_46 <= (~ex3_lzo_dcd_b_46_46)
    f_lze_ex3_lzo_din_47_47 <= (~ex3_lzo_dcd_b_47_47)
    f_lze_ex3_lzo_din_48_48 <= (~ex3_lzo_dcd_b_48_48)
    f_lze_ex3_lzo_din_49_49 <= (~ex3_lzo_dcd_b_49_49)
    f_lze_ex3_lzo_din_50_50 <= (~ex3_lzo_dcd_b_50_50)
    f_lze_ex3_lzo_din_51_51 <= (~ex3_lzo_dcd_b_51_51)
    f_lze_ex3_lzo_din_52_52 <= (~ex3_lzo_dcd_b_52_52)
    f_lze_ex3_lzo_din_53_53 <= (~ex3_lzo_dcd_b_53_53)
    f_lze_ex3_lzo_din_54_54 <= (~ex3_lzo_dcd_b_54_54)
    f_lze_ex3_lzo_din_55_55 <= (~ex3_lzo_dcd_b_55_55)
    f_lze_ex3_lzo_din_56_56 <= (~ex3_lzo_dcd_b_56_56)
    f_lze_ex3_lzo_din_57_57 <= (~ex3_lzo_dcd_b_57_57)
    f_lze_ex3_lzo_din_58_58 <= (~ex3_lzo_dcd_b_58_58)
    f_lze_ex3_lzo_din_59_59 <= (~ex3_lzo_dcd_b_59_59)
    f_lze_ex3_lzo_din_60_60 <= (~ex3_lzo_dcd_b_60_60)
    f_lze_ex3_lzo_din_61_61 <= (~ex3_lzo_dcd_b_61_61)
    f_lze_ex3_lzo_din_62_62 <= (~ex3_lzo_dcd_b_62_62)
    f_lze_ex3_lzo_din_63_63 <= (~(ex3_lzo_dcd_b_63_63 & (~f_pic_ex3_to_integer)))
    f_lze_ex3_lzo_din_64_64 <= (~ex3_lzo_dcd_b_64_64)
    f_lze_ex3_lzo_din_65_65 <= (~ex3_lzo_dcd_b_65_65)
    f_lze_ex3_lzo_din_66_66 <= (~ex3_lzo_dcd_b_66_66)
    f_lze_ex3_lzo_din_67_67 <= (~ex3_lzo_dcd_b_67_67)
    f_lze_ex3_lzo_din_68_68 <= (~ex3_lzo_dcd_b_68_68)
    f_lze_ex3_lzo_din_69_69 <= (~ex3_lzo_dcd_b_69_69)
    f_lze_ex3_lzo_din_70_70 <= (~ex3_lzo_dcd_b_70_70)
    f_lze_ex3_lzo_din_71_71 <= (~ex3_lzo_dcd_b_71_71)
    f_lze_ex3_lzo_din_72_72 <= (~ex3_lzo_dcd_b_72_72)
    f_lze_ex3_lzo_din_73_73 <= (~ex3_lzo_dcd_b_73_73)
    f_lze_ex3_lzo_din_74_74 <= (~ex3_lzo_dcd_b_74_74)
    f_lze_ex3_lzo_din_75_75 <= (~ex3_lzo_dcd_b_75_75)
    f_lze_ex3_lzo_din_76_76 <= (~ex3_lzo_dcd_b_76_76)
    f_lze_ex3_lzo_din_77_77 <= (~ex3_lzo_dcd_b_77_77)
    f_lze_ex3_lzo_din_78_78 <= (~ex3_lzo_dcd_b_78_78)
    f_lze_ex3_lzo_din_79_79 <= (~ex3_lzo_dcd_b_79_79)
    f_lze_ex3_lzo_din_80_80 <= (~ex3_lzo_dcd_b_80_80)
    f_lze_ex3_lzo_din_81_81 <= (~ex3_lzo_dcd_b_81_81)
    f_lze_ex3_lzo_din_82_82 <= (~ex3_lzo_dcd_b_82_82)
    f_lze_ex3_lzo_din_83_83 <= (~ex3_lzo_dcd_b_83_83)
    f_lze_ex3_lzo_din_84_84 <= (~ex3_lzo_dcd_b_84_84)
    f_lze_ex3_lzo_din_85_85 <= (~ex3_lzo_dcd_b_85_85)
    f_lze_ex3_lzo_din_86_86 <= (~ex3_lzo_dcd_b_86_86)
    f_lze_ex3_lzo_din_87_87 <= (~ex3_lzo_dcd_b_87_87)
    f_lze_ex3_lzo_din_88_88 <= (~ex3_lzo_dcd_b_88_88)
    f_lze_ex3_lzo_din_89_89 <= (~ex3_lzo_dcd_b_89_89)
    f_lze_ex3_lzo_din_90_90 <= (~ex3_lzo_dcd_b_90_90)
    f_lze_ex3_lzo_din_91_91 <= (~ex3_lzo_dcd_b_91_91)
    f_lze_ex3_lzo_din_92_92 <= (~ex3_lzo_dcd_b_92_92)
    f_lze_ex3_lzo_din_93_93 <= (~ex3_lzo_dcd_b_93_93)
    f_lze_ex3_lzo_din_94_94 <= (~ex3_lzo_dcd_b_94_94)
    f_lze_ex3_lzo_din_95_95 <= (~ex3_lzo_dcd_b_95_95)
    f_lze_ex3_lzo_din_96_96 <= (~ex3_lzo_dcd_b_96_96)
    f_lze_ex3_lzo_din_97_97 <= (~ex3_lzo_dcd_b_97_97)
    f_lze_ex3_lzo_din_98_98 <= (~ex3_lzo_dcd_b_98_98)
    f_lze_ex3_lzo_din_99_99 <= (~ex3_lzo_dcd_b_99_99)
    f_lze_ex3_lzo_din_100_100 <= (~ex3_lzo_dcd_b_100_100)
    f_lze_ex3_lzo_din_101_101 <= (~ex3_lzo_dcd_b_101_101)
    f_lze_ex3_lzo_din_102_102 <= (~ex3_lzo_dcd_b_102_102)
    f_lze_ex3_lzo_din_103_103 <= (~ex3_lzo_dcd_b_103_103)
    f_lze_ex3_lzo_din_104_104 <= (~ex3_lzo_dcd_b_104_104)
    f_lze_ex3_lzo_din_105_105 <= (~ex3_lzo_dcd_b_105_105)
    f_lze_ex3_lzo_din_106_106 <= (~ex3_lzo_dcd_b_106_106)
    f_lze_ex3_lzo_din_107_107 <= (~ex3_lzo_dcd_b_107_107)
    f_lze_ex3_lzo_din_108_108 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_108_108))
    f_lze_ex3_lzo_din_109_109 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_109_109))
    f_lze_ex3_lzo_din_110_110 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_110_110))
    f_lze_ex3_lzo_din_111_111 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_111_111))
    f_lze_ex3_lzo_din_112_112 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_112_112))
    f_lze_ex3_lzo_din_113_113 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_113_113))
    f_lze_ex3_lzo_din_114_114 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_114_114))
    f_lze_ex3_lzo_din_115_115 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_115_115))
    f_lze_ex3_lzo_din_116_116 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_116_116))
    f_lze_ex3_lzo_din_117_117 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_117_117))
    f_lze_ex3_lzo_din_118_118 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_118_118))
    f_lze_ex3_lzo_din_119_119 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_119_119))
    f_lze_ex3_lzo_din_120_120 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_120_120))
    f_lze_ex3_lzo_din_121_121 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_121_121))
    f_lze_ex3_lzo_din_122_122 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_122_122))
    f_lze_ex3_lzo_din_123_123 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_123_123))
    f_lze_ex3_lzo_din_124_124 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_124_124))
    f_lze_ex3_lzo_din_125_125 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_125_125))
    f_lze_ex3_lzo_din_126_126 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_126_126))
    f_lze_ex3_lzo_din_127_127 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_127_127))
    f_lze_ex3_lzo_din_128_128 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_128_128))
    f_lze_ex3_lzo_din_129_129 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_129_129))
    f_lze_ex3_lzo_din_130_130 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_130_130))
    f_lze_ex3_lzo_din_131_131 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_131_131))
    f_lze_ex3_lzo_din_132_132 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_132_132))
    f_lze_ex3_lzo_din_133_133 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_133_133))
    f_lze_ex3_lzo_din_134_134 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_134_134))
    f_lze_ex3_lzo_din_135_135 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_135_135))
    f_lze_ex3_lzo_din_136_136 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_136_136))
    f_lze_ex3_lzo_din_137_137 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_137_137))
    f_lze_ex3_lzo_din_138_138 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_138_138))
    f_lze_ex3_lzo_din_139_139 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_139_139))
    f_lze_ex3_lzo_din_140_140 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_140_140))
    f_lze_ex3_lzo_din_141_141 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_141_141))
    f_lze_ex3_lzo_din_142_142 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_142_142))
    f_lze_ex3_lzo_din_143_143 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_143_143))
    f_lze_ex3_lzo_din_144_144 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_144_144))
    f_lze_ex3_lzo_din_145_145 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_145_145))
    f_lze_ex3_lzo_din_146_146 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_146_146))
    f_lze_ex3_lzo_din_147_147 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_147_147))
    f_lze_ex3_lzo_din_148_148 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_148_148))
    f_lze_ex3_lzo_din_149_149 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_149_149))
    f_lze_ex3_lzo_din_150_150 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_150_150))
    f_lze_ex3_lzo_din_151_151 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_151_151))
    f_lze_ex3_lzo_din_152_152 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_152_152))
    f_lze_ex3_lzo_din_153_153 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_153_153))
    f_lze_ex3_lzo_din_154_154 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_154_154))
    f_lze_ex3_lzo_din_155_155 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_155_155))
    f_lze_ex3_lzo_din_156_156 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_156_156))
    f_lze_ex3_lzo_din_157_157 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_157_157))
    f_lze_ex3_lzo_din_158_158 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_158_158))
    f_lze_ex3_lzo_din_159_159 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_159_159))
    f_lze_ex3_lzo_din_160_160 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_160_160))
    f_lze_ex3_lzo_din_161_161 <= (~(f_alg_ex3_sel_byp | ex3_lzo_dcd_b_161_161))
    f_lze_ex3_lzo_din_162_162 <= (~((f_alg_ex3_sel_byp | ex3_lzo_nonbyp_0_b) & (f_alg_ex3_sel_byp_b | ex3_lzo_forbyp_0_b)))
    f_lze_ex3_lzo_din <= cat(
      f_lze_ex3_lzo_din_162_162, f_lze_ex3_lzo_din_161_161, f_lze_ex3_lzo_din_160_160,
      f_lze_ex3_lzo_din_159_159, f_lze_ex3_lzo_din_158_158, f_lze_ex3_lzo_din_157_157,
      f_lze_ex3_lzo_din_156_156, f_lze_ex3_lzo_din_155_155, f_lze_ex3_lzo_din_154_154,
      f_lze_ex3_lzo_din_153_153, f_lze_ex3_lzo_din_152_152, f_lze_ex3_lzo_din_151_151,
      f_lze_ex3_lzo_din_150_150, f_lze_ex3_lzo_din_149_149, f_lze_ex3_lzo_din_148_148,
      f_lze_ex3_lzo_din_147_147, f_lze_ex3_lzo_din_146_146, f_lze_ex3_lzo_din_145_145,
      f_lze_ex3_lzo_din_144_144, f_lze_ex3_lzo_din_143_143, f_lze_ex3_lzo_din_142_142,
      f_lze_ex3_lzo_din_141_141, f_lze_ex3_lzo_din_140_140, f_lze_ex3_lzo_din_139_139,
      f_lze_ex3_lzo_din_138_138, f_lze_ex3_lzo_din_137_137, f_lze_ex3_lzo_din_136_136,
      f_lze_ex3_lzo_din_135_135, f_lze_ex3_lzo_din_134_134, f_lze_ex3_lzo_din_133_133,
      f_lze_ex3_lzo_din_132_132, f_lze_ex3_lzo_din_131_131, f_lze_ex3_lzo_din_130_130,
      f_lze_ex3_lzo_din_129_129, f_lze_ex3_lzo_din_128_128, f_lze_ex3_lzo_din_127_127,
      f_lze_ex3_lzo_din_126_126, f_lze_ex3_lzo_din_125_125, f_lze_ex3_lzo_din_124_124,
      f_lze_ex3_lzo_din_123_123, f_lze_ex3_lzo_din_122_122, f_lze_ex3_lzo_din_121_121,
      f_lze_ex3_lzo_din_120_120, f_lze_ex3_lzo_din_119_119, f_lze_ex3_lzo_din_118_118,
      f_lze_ex3_lzo_din_117_117, f_lze_ex3_lzo_din_116_116, f_lze_ex3_lzo_din_115_115,
      f_lze_ex3_lzo_din_114_114, f_lze_ex3_lzo_din_113_113, f_lze_ex3_lzo_din_112_112,
      f_lze_ex3_lzo_din_111_111, f_lze_ex3_lzo_din_110_110, f_lze_ex3_lzo_din_109_109,
      f_lze_ex3_lzo_din_108_108, f_lze_ex3_lzo_din_107_107, f_lze_ex3_lzo_din_106_106,
      f_lze_ex3_lzo_din_105_105, f_lze_ex3_lzo_din_104_104, f_lze_ex3_lzo_din_103_103,
      f_lze_ex3_lzo_din_102_102, f_lze_ex3_lzo_din_101_101, f_lze_ex3_lzo_din_100_100,
      f_lze_ex3_lzo_din_99_99, f_lze_ex3_lzo_din_98_98, f_lze_ex3_lzo_din_97_97,
      f_lze_ex3_lzo_din_96_96, f_lze_ex3_lzo_din_95_95, f_lze_ex3_lzo_din_94_94,
      f_lze_ex3_lzo_din_93_93, f_lze_ex3_lzo_din_92_92, f_lze_ex3_lzo_din_91_91,
      f_lze_ex3_lzo_din_90_90, f_lze_ex3_lzo_din_89_89, f_lze_ex3_lzo_din_88_88,
      f_lze_ex3_lzo_din_87_87, f_lze_ex3_lzo_din_86_86, f_lze_ex3_lzo_din_85_85,
      f_lze_ex3_lzo_din_84_84, f_lze_ex3_lzo_din_83_83, f_lze_ex3_lzo_din_82_82,
      f_lze_ex3_lzo_din_81_81, f_lze_ex3_lzo_din_80_80, f_lze_ex3_lzo_din_79_79,
      f_lze_ex3_lzo_din_78_78, f_lze_ex3_lzo_din_77_77, f_lze_ex3_lzo_din_76_76,
      f_lze_ex3_lzo_din_75_75, f_lze_ex3_lzo_din_74_74, f_lze_ex3_lzo_din_73_73,
      f_lze_ex3_lzo_din_72_72, f_lze_ex3_lzo_din_71_71, f_lze_ex3_lzo_din_70_70,
      f_lze_ex3_lzo_din_69_69, f_lze_ex3_lzo_din_68_68, f_lze_ex3_lzo_din_67_67,
      f_lze_ex3_lzo_din_66_66, f_lze_ex3_lzo_din_65_65, f_lze_ex3_lzo_din_64_64,
      f_lze_ex3_lzo_din_63_63, f_lze_ex3_lzo_din_62_62, f_lze_ex3_lzo_din_61_61,
      f_lze_ex3_lzo_din_60_60, f_lze_ex3_lzo_din_59_59, f_lze_ex3_lzo_din_58_58,
      f_lze_ex3_lzo_din_57_57, f_lze_ex3_lzo_din_56_56, f_lze_ex3_lzo_din_55_55,
      f_lze_ex3_lzo_din_54_54, f_lze_ex3_lzo_din_53_53, f_lze_ex3_lzo_din_52_52,
      f_lze_ex3_lzo_din_51_51, f_lze_ex3_lzo_din_50_50, f_lze_ex3_lzo_din_49_49,
      f_lze_ex3_lzo_din_48_48, f_lze_ex3_lzo_din_47_47, f_lze_ex3_lzo_din_46_46,
      f_lze_ex3_lzo_din_45_45, f_lze_ex3_lzo_din_44_44, f_lze_ex3_lzo_din_43_43,
      f_lze_ex3_lzo_din_42_42, f_lze_ex3_lzo_din_41_41, f_lze_ex3_lzo_din_40_40,
      f_lze_ex3_lzo_din_39_39, f_lze_ex3_lzo_din_38_38, f_lze_ex3_lzo_din_37_37,
      f_lze_ex3_lzo_din_36_36, f_lze_ex3_lzo_din_35_35, f_lze_ex3_lzo_din_34_34,
      f_lze_ex3_lzo_din_33_33, f_lze_ex3_lzo_din_32_32, f_lze_ex3_lzo_din_31_31,
      f_lze_ex3_lzo_din_30_30, f_lze_ex3_lzo_din_29_29, f_lze_ex3_lzo_din_28_28,
      f_lze_ex3_lzo_din_27_27, f_lze_ex3_lzo_din_26_26, f_lze_ex3_lzo_din_25_25,
      f_lze_ex3_lzo_din_24_24, f_lze_ex3_lzo_din_23_23, f_lze_ex3_lzo_din_22_22,
      f_lze_ex3_lzo_din_21_21, f_lze_ex3_lzo_din_20_20, f_lze_ex3_lzo_din_19_19,
      f_lze_ex3_lzo_din_18_18, f_lze_ex3_lzo_din_17_17, f_lze_ex3_lzo_din_16_16,
      f_lze_ex3_lzo_din_15_15, f_lze_ex3_lzo_din_14_14, f_lze_ex3_lzo_din_13_13,
      f_lze_ex3_lzo_din_12_12, f_lze_ex3_lzo_din_11_11, f_lze_ex3_lzo_din_10_10,
      f_lze_ex3_lzo_din_9_9, f_lze_ex3_lzo_din_8_8, f_lze_ex3_lzo_din_7_7, f_lze_ex3_lzo_din_6_6,
      f_lze_ex3_lzo_din_5_5, f_lze_ex3_lzo_din_4_4, f_lze_ex3_lzo_din_3_3, f_lze_ex3_lzo_din_2_2,
      f_lze_ex3_lzo_din_1_1, f_lze_ex3_lzo_din_0_0
    )
    ex3_expo_p_sim_g_0_0 <= ex3_expo[0]
    ex3_expo_p_sim_g_1_1 <= (ex3_expo[0] | ex3_expo[1])
    ex3_expo_p_sim_g_2_2 <= ((ex3_expo[0] | ex3_expo[1]) | ex3_expo[2])
    ex3_expo_p_sim_g_3_3 <= (((ex3_expo[0] | ex3_expo[1]) | ex3_expo[2]) | ex3_expo[3])
    ex3_expo_p_sim_g_4_4 <= ((((ex3_expo[0] | ex3_expo[1]) | ex3_expo[2]) | ex3_expo[3]) | ex3_expo[4])
    ex3_expo_p_sim_g <= cat(
      ex3_expo_p_sim_g_4_4, ex3_expo_p_sim_g_3_3, ex3_expo_p_sim_g_2_2, ex3_expo_p_sim_g_1_1,
      ex3_expo_p_sim_g_0_0
    )
    ex3_expo_p_sim_0_0 <= ex3_expo_p_sim_p[0]
    ex3_expo_p_sim_1_1 <= (ex3_expo_p_sim_p[1] ^ ex3_expo_p_sim_g_0_0)
    ex3_expo_p_sim_2_2 <= (ex3_expo_p_sim_p[2] ^ ex3_expo_p_sim_g_1_1)
    ex3_expo_p_sim_3_3 <= (ex3_expo_p_sim_p[3] ^ ex3_expo_p_sim_g_2_2)
    ex3_expo_p_sim_4_4 <= (ex3_expo_p_sim_p[4] ^ ex3_expo_p_sim_g_3_3)
    ex3_expo_p_sim_5_5 <= (ex3_expo_p_sim_p[5] ^ ex3_expo_p_sim_g_4_4)
    ex3_expo_p_sim <= cat(
      ex3_expo_p_sim_5_5, ex3_expo_p_sim_4_4, ex3_expo_p_sim_3_3, ex3_expo_p_sim_2_2,
      ex3_expo_p_sim_1_1, ex3_expo_p_sim_0_0
    )
    ex3_expo_sim_g_0_0 <= ex3_expo_by[0]
    ex3_expo_sim_g_1_1 <= (ex3_expo_by[0] | ex3_expo_by[1])
    ex3_expo_sim_g_2_2 <= ((ex3_expo_by[0] | ex3_expo_by[1]) | ex3_expo_by[2])
    ex3_expo_sim_g_3_3 <= (((ex3_expo_by[0] | ex3_expo_by[1]) | ex3_expo_by[2]) | ex3_expo_by[3])
    ex3_expo_sim_g_4_4 <= ((((ex3_expo_by[0] | ex3_expo_by[1]) | ex3_expo_by[2]) | ex3_expo_by[3]) | ex3_expo_by[4])
    ex3_expo_sim_g <= cat(
      ex3_expo_sim_g_4_4, ex3_expo_sim_g_3_3, ex3_expo_sim_g_2_2, ex3_expo_sim_g_1_1,
      ex3_expo_sim_g_0_0
    )
    ex3_expo_sim_0_0 <= ex3_expo_sim_p[0]
    ex3_expo_sim_1_1 <= (ex3_expo_sim_p[1] ^ ex3_expo_sim_g_0_0)
    ex3_expo_sim_2_2 <= (ex3_expo_sim_p[2] ^ ex3_expo_sim_g_1_1)
    ex3_expo_sim_3_3 <= (ex3_expo_sim_p[3] ^ ex3_expo_sim_g_2_2)
    ex3_expo_sim_4_4 <= (ex3_expo_sim_p[4] ^ ex3_expo_sim_g_3_3)
    ex3_expo_sim_5_5 <= (ex3_expo_sim_p[5] ^ ex3_expo_sim_g_4_4)
    ex3_expo_sim <= cat(
      ex3_expo_sim_5_5, ex3_expo_sim_4_4, ex3_expo_sim_3_3, ex3_expo_sim_2_2, ex3_expo_sim_1_1,
      ex3_expo_sim_0_0
    )
    ex3_sh_rgt_amt_0_0 <= ((ex3_sh_rgt_en_p & ex3_expo_p_sim_0_0) | (ex3_sh_rgt_en_by & ex3_expo_sim_0_0))
    ex3_sh_rgt_amt_1_1 <= ((ex3_sh_rgt_en_p & ex3_expo_p_sim_1_1) | (ex3_sh_rgt_en_by & ex3_expo_sim_1_1))
    ex3_sh_rgt_amt_2_2 <= ((ex3_sh_rgt_en_p & ex3_expo_p_sim_2_2) | (ex3_sh_rgt_en_by & ex3_expo_sim_2_2))
    ex3_sh_rgt_amt_3_3 <= ((ex3_sh_rgt_en_p & ex3_expo_p_sim_3_3) | (ex3_sh_rgt_en_by & ex3_expo_sim_3_3))
    ex3_sh_rgt_amt_4_4 <= ((ex3_sh_rgt_en_p & ex3_expo_p_sim_4_4) | (ex3_sh_rgt_en_by & ex3_expo_sim_4_4))
    ex3_sh_rgt_amt_5_5 <= ((ex3_sh_rgt_en_p & ex3_expo_p_sim_5_5) | (ex3_sh_rgt_en_by & ex3_expo_sim_5_5))
    ex3_sh_rgt_amt <= cat(
      ex3_sh_rgt_en, ex3_sh_rgt_en, ex3_sh_rgt_amt_5_5, ex3_sh_rgt_amt_4_4, ex3_sh_rgt_amt_3_3,
      ex3_sh_rgt_amt_2_2, ex3_sh_rgt_amt_1_1, ex3_sh_rgt_amt_0_0
    )
    spare_unused_0_0 <= act_lat_dout[0]
    spare_unused_1_1 <= act_lat_dout[1]
    spare_unused_2_2 <= act_lat_dout[3]
    spare_unused_3_3 <= act_lat_dout[4]
    spare_unused <= cat(spare_unused_3_3, spare_unused_2_2, spare_unused_1_1, spare_unused_0_0)
  end
end
