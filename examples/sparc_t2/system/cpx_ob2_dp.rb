# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cpx_ob2_dp.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/ccx/rtl/cpx_ob2_dp.v:156 (fixed configuration)
class CpxOb2Dp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_ob2_dp"
  end

  output :cpx_spc_data_cx2, width: 146
  input :cpx_spc_data_cx2_prebuf, width: 146

  wire :_in, width: 146
  wire :in_swz, width: 146
  wire :in_px2, width: 146
  wire :out_swz, width: 146
  wire :i_buf_data_0_din, width: 73
  wire :i_buf_data_0_dout, width: 73
  wire :i_buf_data_1_din, width: 73
  wire :i_buf_data_1_dout, width: 73
  wire :in_swz_72_0, width: 73
  wire :in_swz_145_73, width: 73
  wire :out_swz_0_0
  wire :out_swz_1_1
  wire :out_swz_2_2
  wire :out_swz_3_3
  wire :out_swz_4_4
  wire :out_swz_5_5
  wire :out_swz_6_6
  wire :out_swz_7_7
  wire :out_swz_8_8
  wire :out_swz_9_9
  wire :out_swz_10_10
  wire :out_swz_11_11
  wire :out_swz_12_12
  wire :out_swz_13_13
  wire :out_swz_14_14
  wire :out_swz_15_15
  wire :out_swz_16_16
  wire :out_swz_17_17
  wire :out_swz_18_18
  wire :out_swz_19_19
  wire :out_swz_20_20
  wire :out_swz_21_21
  wire :out_swz_22_22
  wire :out_swz_23_23
  wire :out_swz_24_24
  wire :out_swz_25_25
  wire :out_swz_26_26
  wire :out_swz_27_27
  wire :out_swz_28_28
  wire :out_swz_29_29
  wire :out_swz_30_30
  wire :out_swz_31_31
  wire :out_swz_32_32
  wire :out_swz_33_33
  wire :out_swz_34_34
  wire :out_swz_35_35
  wire :out_swz_36_36
  wire :out_swz_37_37
  wire :out_swz_38_38
  wire :out_swz_39_39
  wire :out_swz_40_40
  wire :out_swz_41_41
  wire :out_swz_42_42
  wire :out_swz_43_43
  wire :out_swz_44_44
  wire :out_swz_45_45
  wire :out_swz_46_46
  wire :out_swz_47_47
  wire :out_swz_48_48
  wire :out_swz_49_49
  wire :out_swz_50_50
  wire :out_swz_51_51
  wire :out_swz_52_52
  wire :out_swz_53_53
  wire :out_swz_54_54
  wire :out_swz_55_55
  wire :out_swz_56_56
  wire :out_swz_57_57
  wire :out_swz_58_58
  wire :out_swz_59_59
  wire :out_swz_60_60
  wire :out_swz_61_61
  wire :out_swz_62_62
  wire :out_swz_63_63
  wire :out_swz_64_64
  wire :out_swz_65_65
  wire :out_swz_66_66
  wire :out_swz_67_67
  wire :out_swz_68_68
  wire :out_swz_69_69
  wire :out_swz_70_70
  wire :out_swz_71_71
  wire :out_swz_72_72
  wire :out_swz_73_73
  wire :out_swz_74_74
  wire :out_swz_75_75
  wire :out_swz_76_76
  wire :out_swz_77_77
  wire :out_swz_78_78
  wire :out_swz_79_79
  wire :out_swz_80_80
  wire :out_swz_81_81
  wire :out_swz_82_82
  wire :out_swz_83_83
  wire :out_swz_84_84
  wire :out_swz_85_85
  wire :out_swz_86_86
  wire :out_swz_87_87
  wire :out_swz_88_88
  wire :out_swz_89_89
  wire :out_swz_90_90
  wire :out_swz_91_91
  wire :out_swz_92_92
  wire :out_swz_93_93
  wire :out_swz_94_94
  wire :out_swz_95_95
  wire :out_swz_96_96
  wire :out_swz_97_97
  wire :out_swz_98_98
  wire :out_swz_99_99
  wire :out_swz_100_100
  wire :out_swz_101_101
  wire :out_swz_102_102
  wire :out_swz_103_103
  wire :out_swz_104_104
  wire :out_swz_105_105
  wire :out_swz_106_106
  wire :out_swz_107_107
  wire :out_swz_108_108
  wire :out_swz_109_109
  wire :out_swz_110_110
  wire :out_swz_111_111
  wire :out_swz_112_112
  wire :out_swz_113_113
  wire :out_swz_114_114
  wire :out_swz_115_115
  wire :out_swz_116_116
  wire :out_swz_117_117
  wire :out_swz_118_118
  wire :out_swz_119_119
  wire :out_swz_120_120
  wire :out_swz_121_121
  wire :out_swz_122_122
  wire :out_swz_123_123
  wire :out_swz_124_124
  wire :out_swz_125_125
  wire :out_swz_126_126
  wire :out_swz_127_127
  wire :out_swz_128_128
  wire :out_swz_129_129
  wire :out_swz_130_130
  wire :out_swz_131_131
  wire :out_swz_132_132
  wire :out_swz_133_133
  wire :out_swz_134_134
  wire :out_swz_135_135
  wire :out_swz_136_136
  wire :out_swz_137_137
  wire :out_swz_138_138
  wire :out_swz_139_139
  wire :out_swz_140_140
  wire :out_swz_141_141
  wire :out_swz_142_142
  wire :out_swz_143_143
  wire :out_swz_144_144
  wire :out_swz_145_145

  instance :i_buf_data_0, BuffMacroDbuff32xRep1Stack74cWidth73
  port :i_buf_data_0_din => [:i_buf_data_0, :din]
  port [:i_buf_data_0, :dout] => :i_buf_data_0_dout

  instance :i_buf_data_1, BuffMacroDbuff32xRep1Stack74cWidth73
  port :i_buf_data_1_din => [:i_buf_data_1, :din]
  port [:i_buf_data_1, :dout] => :i_buf_data_1_dout

  behavior do
    _in <= cpx_spc_data_cx2_prebuf
    cpx_spc_data_cx2 <= out_swz
    i_buf_data_0_din <= in_swz_72_0
    i_buf_data_1_din <= in_swz_145_73
    in_swz_72_0 <= cat(
      _in[0], _in[2], _in[4], _in[6], _in[8], _in[10], _in[12], _in[14], _in[16], _in[18], _in[20],
      _in[22], _in[24], _in[26], _in[28], _in[30], _in[32], _in[34], _in[36], _in[38], _in[40],
      _in[42], _in[44], _in[46], _in[48], _in[50], _in[52], _in[54], _in[56], _in[58], _in[60],
      _in[62], _in[64], _in[66], _in[68], _in[70], _in[72], _in[74], _in[76], _in[78], _in[80],
      _in[82], _in[84], _in[86], _in[88], _in[90], _in[92], _in[94], _in[96], _in[98], _in[100],
      _in[102], _in[104], _in[106], _in[108], _in[110], _in[112], _in[114], _in[116], _in[118],
      _in[120], _in[122], _in[124], _in[126], _in[128], _in[130], _in[132], _in[134], _in[136],
      _in[138], _in[140], _in[142], _in[144]
    )
    in_swz_145_73 <= cat(
      _in[1], _in[3], _in[5], _in[7], _in[9], _in[11], _in[13], _in[15], _in[17], _in[19], _in[21],
      _in[23], _in[25], _in[27], _in[29], _in[31], _in[33], _in[35], _in[37], _in[39], _in[41],
      _in[43], _in[45], _in[47], _in[49], _in[51], _in[53], _in[55], _in[57], _in[59], _in[61],
      _in[63], _in[65], _in[67], _in[69], _in[71], _in[73], _in[75], _in[77], _in[79], _in[81],
      _in[83], _in[85], _in[87], _in[89], _in[91], _in[93], _in[95], _in[97], _in[99], _in[101],
      _in[103], _in[105], _in[107], _in[109], _in[111], _in[113], _in[115], _in[117], _in[119],
      _in[121], _in[123], _in[125], _in[127], _in[129], _in[131], _in[133], _in[135], _in[137],
      _in[139], _in[141], _in[143], _in[145]
    )
    in_swz <= cat(in_swz_145_73, in_swz_72_0)
    out_swz_0_0 <= i_buf_data_0_dout[72]
    out_swz_1_1 <= i_buf_data_1_dout[72]
    out_swz_2_2 <= i_buf_data_0_dout[71]
    out_swz_3_3 <= i_buf_data_1_dout[71]
    out_swz_4_4 <= i_buf_data_0_dout[70]
    out_swz_5_5 <= i_buf_data_1_dout[70]
    out_swz_6_6 <= i_buf_data_0_dout[69]
    out_swz_7_7 <= i_buf_data_1_dout[69]
    out_swz_8_8 <= i_buf_data_0_dout[68]
    out_swz_9_9 <= i_buf_data_1_dout[68]
    out_swz_10_10 <= i_buf_data_0_dout[67]
    out_swz_11_11 <= i_buf_data_1_dout[67]
    out_swz_12_12 <= i_buf_data_0_dout[66]
    out_swz_13_13 <= i_buf_data_1_dout[66]
    out_swz_14_14 <= i_buf_data_0_dout[65]
    out_swz_15_15 <= i_buf_data_1_dout[65]
    out_swz_16_16 <= i_buf_data_0_dout[64]
    out_swz_17_17 <= i_buf_data_1_dout[64]
    out_swz_18_18 <= i_buf_data_0_dout[63]
    out_swz_19_19 <= i_buf_data_1_dout[63]
    out_swz_20_20 <= i_buf_data_0_dout[62]
    out_swz_21_21 <= i_buf_data_1_dout[62]
    out_swz_22_22 <= i_buf_data_0_dout[61]
    out_swz_23_23 <= i_buf_data_1_dout[61]
    out_swz_24_24 <= i_buf_data_0_dout[60]
    out_swz_25_25 <= i_buf_data_1_dout[60]
    out_swz_26_26 <= i_buf_data_0_dout[59]
    out_swz_27_27 <= i_buf_data_1_dout[59]
    out_swz_28_28 <= i_buf_data_0_dout[58]
    out_swz_29_29 <= i_buf_data_1_dout[58]
    out_swz_30_30 <= i_buf_data_0_dout[57]
    out_swz_31_31 <= i_buf_data_1_dout[57]
    out_swz_32_32 <= i_buf_data_0_dout[56]
    out_swz_33_33 <= i_buf_data_1_dout[56]
    out_swz_34_34 <= i_buf_data_0_dout[55]
    out_swz_35_35 <= i_buf_data_1_dout[55]
    out_swz_36_36 <= i_buf_data_0_dout[54]
    out_swz_37_37 <= i_buf_data_1_dout[54]
    out_swz_38_38 <= i_buf_data_0_dout[53]
    out_swz_39_39 <= i_buf_data_1_dout[53]
    out_swz_40_40 <= i_buf_data_0_dout[52]
    out_swz_41_41 <= i_buf_data_1_dout[52]
    out_swz_42_42 <= i_buf_data_0_dout[51]
    out_swz_43_43 <= i_buf_data_1_dout[51]
    out_swz_44_44 <= i_buf_data_0_dout[50]
    out_swz_45_45 <= i_buf_data_1_dout[50]
    out_swz_46_46 <= i_buf_data_0_dout[49]
    out_swz_47_47 <= i_buf_data_1_dout[49]
    out_swz_48_48 <= i_buf_data_0_dout[48]
    out_swz_49_49 <= i_buf_data_1_dout[48]
    out_swz_50_50 <= i_buf_data_0_dout[47]
    out_swz_51_51 <= i_buf_data_1_dout[47]
    out_swz_52_52 <= i_buf_data_0_dout[46]
    out_swz_53_53 <= i_buf_data_1_dout[46]
    out_swz_54_54 <= i_buf_data_0_dout[45]
    out_swz_55_55 <= i_buf_data_1_dout[45]
    out_swz_56_56 <= i_buf_data_0_dout[44]
    out_swz_57_57 <= i_buf_data_1_dout[44]
    out_swz_58_58 <= i_buf_data_0_dout[43]
    out_swz_59_59 <= i_buf_data_1_dout[43]
    out_swz_60_60 <= i_buf_data_0_dout[42]
    out_swz_61_61 <= i_buf_data_1_dout[42]
    out_swz_62_62 <= i_buf_data_0_dout[41]
    out_swz_63_63 <= i_buf_data_1_dout[41]
    out_swz_64_64 <= i_buf_data_0_dout[40]
    out_swz_65_65 <= i_buf_data_1_dout[40]
    out_swz_66_66 <= i_buf_data_0_dout[39]
    out_swz_67_67 <= i_buf_data_1_dout[39]
    out_swz_68_68 <= i_buf_data_0_dout[38]
    out_swz_69_69 <= i_buf_data_1_dout[38]
    out_swz_70_70 <= i_buf_data_0_dout[37]
    out_swz_71_71 <= i_buf_data_1_dout[37]
    out_swz_72_72 <= i_buf_data_0_dout[36]
    out_swz_73_73 <= i_buf_data_1_dout[36]
    out_swz_74_74 <= i_buf_data_0_dout[35]
    out_swz_75_75 <= i_buf_data_1_dout[35]
    out_swz_76_76 <= i_buf_data_0_dout[34]
    out_swz_77_77 <= i_buf_data_1_dout[34]
    out_swz_78_78 <= i_buf_data_0_dout[33]
    out_swz_79_79 <= i_buf_data_1_dout[33]
    out_swz_80_80 <= i_buf_data_0_dout[32]
    out_swz_81_81 <= i_buf_data_1_dout[32]
    out_swz_82_82 <= i_buf_data_0_dout[31]
    out_swz_83_83 <= i_buf_data_1_dout[31]
    out_swz_84_84 <= i_buf_data_0_dout[30]
    out_swz_85_85 <= i_buf_data_1_dout[30]
    out_swz_86_86 <= i_buf_data_0_dout[29]
    out_swz_87_87 <= i_buf_data_1_dout[29]
    out_swz_88_88 <= i_buf_data_0_dout[28]
    out_swz_89_89 <= i_buf_data_1_dout[28]
    out_swz_90_90 <= i_buf_data_0_dout[27]
    out_swz_91_91 <= i_buf_data_1_dout[27]
    out_swz_92_92 <= i_buf_data_0_dout[26]
    out_swz_93_93 <= i_buf_data_1_dout[26]
    out_swz_94_94 <= i_buf_data_0_dout[25]
    out_swz_95_95 <= i_buf_data_1_dout[25]
    out_swz_96_96 <= i_buf_data_0_dout[24]
    out_swz_97_97 <= i_buf_data_1_dout[24]
    out_swz_98_98 <= i_buf_data_0_dout[23]
    out_swz_99_99 <= i_buf_data_1_dout[23]
    out_swz_100_100 <= i_buf_data_0_dout[22]
    out_swz_101_101 <= i_buf_data_1_dout[22]
    out_swz_102_102 <= i_buf_data_0_dout[21]
    out_swz_103_103 <= i_buf_data_1_dout[21]
    out_swz_104_104 <= i_buf_data_0_dout[20]
    out_swz_105_105 <= i_buf_data_1_dout[20]
    out_swz_106_106 <= i_buf_data_0_dout[19]
    out_swz_107_107 <= i_buf_data_1_dout[19]
    out_swz_108_108 <= i_buf_data_0_dout[18]
    out_swz_109_109 <= i_buf_data_1_dout[18]
    out_swz_110_110 <= i_buf_data_0_dout[17]
    out_swz_111_111 <= i_buf_data_1_dout[17]
    out_swz_112_112 <= i_buf_data_0_dout[16]
    out_swz_113_113 <= i_buf_data_1_dout[16]
    out_swz_114_114 <= i_buf_data_0_dout[15]
    out_swz_115_115 <= i_buf_data_1_dout[15]
    out_swz_116_116 <= i_buf_data_0_dout[14]
    out_swz_117_117 <= i_buf_data_1_dout[14]
    out_swz_118_118 <= i_buf_data_0_dout[13]
    out_swz_119_119 <= i_buf_data_1_dout[13]
    out_swz_120_120 <= i_buf_data_0_dout[12]
    out_swz_121_121 <= i_buf_data_1_dout[12]
    out_swz_122_122 <= i_buf_data_0_dout[11]
    out_swz_123_123 <= i_buf_data_1_dout[11]
    out_swz_124_124 <= i_buf_data_0_dout[10]
    out_swz_125_125 <= i_buf_data_1_dout[10]
    out_swz_126_126 <= i_buf_data_0_dout[9]
    out_swz_127_127 <= i_buf_data_1_dout[9]
    out_swz_128_128 <= i_buf_data_0_dout[8]
    out_swz_129_129 <= i_buf_data_1_dout[8]
    out_swz_130_130 <= i_buf_data_0_dout[7]
    out_swz_131_131 <= i_buf_data_1_dout[7]
    out_swz_132_132 <= i_buf_data_0_dout[6]
    out_swz_133_133 <= i_buf_data_1_dout[6]
    out_swz_134_134 <= i_buf_data_0_dout[5]
    out_swz_135_135 <= i_buf_data_1_dout[5]
    out_swz_136_136 <= i_buf_data_0_dout[4]
    out_swz_137_137 <= i_buf_data_1_dout[4]
    out_swz_138_138 <= i_buf_data_0_dout[3]
    out_swz_139_139 <= i_buf_data_1_dout[3]
    out_swz_140_140 <= i_buf_data_0_dout[2]
    out_swz_141_141 <= i_buf_data_1_dout[2]
    out_swz_142_142 <= i_buf_data_0_dout[1]
    out_swz_143_143 <= i_buf_data_1_dout[1]
    out_swz_144_144 <= i_buf_data_0_dout[0]
    out_swz_145_145 <= i_buf_data_1_dout[0]
    out_swz <= cat(
      out_swz_145_145, out_swz_144_144, out_swz_143_143, out_swz_142_142, out_swz_141_141,
      out_swz_140_140, out_swz_139_139, out_swz_138_138, out_swz_137_137, out_swz_136_136,
      out_swz_135_135, out_swz_134_134, out_swz_133_133, out_swz_132_132, out_swz_131_131,
      out_swz_130_130, out_swz_129_129, out_swz_128_128, out_swz_127_127, out_swz_126_126,
      out_swz_125_125, out_swz_124_124, out_swz_123_123, out_swz_122_122, out_swz_121_121,
      out_swz_120_120, out_swz_119_119, out_swz_118_118, out_swz_117_117, out_swz_116_116,
      out_swz_115_115, out_swz_114_114, out_swz_113_113, out_swz_112_112, out_swz_111_111,
      out_swz_110_110, out_swz_109_109, out_swz_108_108, out_swz_107_107, out_swz_106_106,
      out_swz_105_105, out_swz_104_104, out_swz_103_103, out_swz_102_102, out_swz_101_101,
      out_swz_100_100, out_swz_99_99, out_swz_98_98, out_swz_97_97, out_swz_96_96, out_swz_95_95,
      out_swz_94_94, out_swz_93_93, out_swz_92_92, out_swz_91_91, out_swz_90_90, out_swz_89_89,
      out_swz_88_88, out_swz_87_87, out_swz_86_86, out_swz_85_85, out_swz_84_84, out_swz_83_83,
      out_swz_82_82, out_swz_81_81, out_swz_80_80, out_swz_79_79, out_swz_78_78, out_swz_77_77,
      out_swz_76_76, out_swz_75_75, out_swz_74_74, out_swz_73_73, out_swz_72_72, out_swz_71_71,
      out_swz_70_70, out_swz_69_69, out_swz_68_68, out_swz_67_67, out_swz_66_66, out_swz_65_65,
      out_swz_64_64, out_swz_63_63, out_swz_62_62, out_swz_61_61, out_swz_60_60, out_swz_59_59,
      out_swz_58_58, out_swz_57_57, out_swz_56_56, out_swz_55_55, out_swz_54_54, out_swz_53_53,
      out_swz_52_52, out_swz_51_51, out_swz_50_50, out_swz_49_49, out_swz_48_48, out_swz_47_47,
      out_swz_46_46, out_swz_45_45, out_swz_44_44, out_swz_43_43, out_swz_42_42, out_swz_41_41,
      out_swz_40_40, out_swz_39_39, out_swz_38_38, out_swz_37_37, out_swz_36_36, out_swz_35_35,
      out_swz_34_34, out_swz_33_33, out_swz_32_32, out_swz_31_31, out_swz_30_30, out_swz_29_29,
      out_swz_28_28, out_swz_27_27, out_swz_26_26, out_swz_25_25, out_swz_24_24, out_swz_23_23,
      out_swz_22_22, out_swz_21_21, out_swz_20_20, out_swz_19_19, out_swz_18_18, out_swz_17_17,
      out_swz_16_16, out_swz_15_15, out_swz_14_14, out_swz_13_13, out_swz_12_12, out_swz_11_11,
      out_swz_10_10, out_swz_9_9, out_swz_8_8, out_swz_7_7, out_swz_6_6, out_swz_5_5, out_swz_4_4,
      out_swz_3_3, out_swz_2_2, out_swz_1_1, out_swz_0_0
    )
    in_px2 <= cat(i_buf_data_1_dout, i_buf_data_0_dout)
  end
end
