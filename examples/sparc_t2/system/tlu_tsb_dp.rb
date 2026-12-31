# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_tsb_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_tsb_dp.v:35 (fixed configuration)
class TluTsbDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_tsb_dp"
  end

  input :tsb_in, width: 136
  input :wr_en_in
  input :ecc_error
  output :tsb_out, width: 136
  output :wr_en_out

  wire :evb_in, width: 68
  wire :evb_out, width: 68
  wire :tsb_ou, width: 136
  wire :odb_in, width: 68
  wire :odb_out, width: 68
  wire :wr_en_in_
  wire :even_data_bits_buf_dout, width: 68
  wire :odd_data_bits_buf_dout, width: 68
  wire :tsb_ou_0_0
  wire :tsb_ou_1_1
  wire :tsb_ou_2_2
  wire :tsb_ou_3_3
  wire :tsb_ou_4_4
  wire :tsb_ou_5_5
  wire :tsb_ou_6_6
  wire :tsb_ou_7_7
  wire :tsb_ou_8_8
  wire :tsb_ou_9_9
  wire :tsb_ou_10_10
  wire :tsb_ou_11_11
  wire :tsb_ou_12_12
  wire :tsb_ou_13_13
  wire :tsb_ou_14_14
  wire :tsb_ou_15_15
  wire :tsb_ou_16_16
  wire :tsb_ou_17_17
  wire :tsb_ou_18_18
  wire :tsb_ou_19_19
  wire :tsb_ou_20_20
  wire :tsb_ou_21_21
  wire :tsb_ou_22_22
  wire :tsb_ou_23_23
  wire :tsb_ou_24_24
  wire :tsb_ou_25_25
  wire :tsb_ou_26_26
  wire :tsb_ou_27_27
  wire :tsb_ou_28_28
  wire :tsb_ou_29_29
  wire :tsb_ou_30_30
  wire :tsb_ou_31_31
  wire :tsb_ou_32_32
  wire :tsb_ou_33_33
  wire :tsb_ou_34_34
  wire :tsb_ou_35_35
  wire :tsb_ou_36_36
  wire :tsb_ou_37_37
  wire :tsb_ou_38_38
  wire :tsb_ou_39_39
  wire :tsb_ou_40_40
  wire :tsb_ou_41_41
  wire :tsb_ou_42_42
  wire :tsb_ou_43_43
  wire :tsb_ou_44_44
  wire :tsb_ou_45_45
  wire :tsb_ou_46_46
  wire :tsb_ou_47_47
  wire :tsb_ou_48_48
  wire :tsb_ou_49_49
  wire :tsb_ou_50_50
  wire :tsb_ou_51_51
  wire :tsb_ou_52_52
  wire :tsb_ou_53_53
  wire :tsb_ou_54_54
  wire :tsb_ou_55_55
  wire :tsb_ou_56_56
  wire :tsb_ou_57_57
  wire :tsb_ou_58_58
  wire :tsb_ou_59_59
  wire :tsb_ou_60_60
  wire :tsb_ou_61_61
  wire :tsb_ou_62_62
  wire :tsb_ou_63_63
  wire :tsb_ou_64_64
  wire :tsb_ou_65_65
  wire :tsb_ou_66_66
  wire :tsb_ou_67_67
  wire :tsb_ou_68_68
  wire :tsb_ou_69_69
  wire :tsb_ou_70_70
  wire :tsb_ou_71_71
  wire :tsb_ou_72_72
  wire :tsb_ou_73_73
  wire :tsb_ou_74_74
  wire :tsb_ou_75_75
  wire :tsb_ou_76_76
  wire :tsb_ou_77_77
  wire :tsb_ou_78_78
  wire :tsb_ou_79_79
  wire :tsb_ou_80_80
  wire :tsb_ou_81_81
  wire :tsb_ou_82_82
  wire :tsb_ou_83_83
  wire :tsb_ou_84_84
  wire :tsb_ou_85_85
  wire :tsb_ou_86_86
  wire :tsb_ou_87_87
  wire :tsb_ou_88_88
  wire :tsb_ou_89_89
  wire :tsb_ou_90_90
  wire :tsb_ou_91_91
  wire :tsb_ou_92_92
  wire :tsb_ou_93_93
  wire :tsb_ou_94_94
  wire :tsb_ou_95_95
  wire :tsb_ou_96_96
  wire :tsb_ou_97_97
  wire :tsb_ou_98_98
  wire :tsb_ou_99_99
  wire :tsb_ou_100_100
  wire :tsb_ou_101_101
  wire :tsb_ou_102_102
  wire :tsb_ou_103_103
  wire :tsb_ou_104_104
  wire :tsb_ou_105_105
  wire :tsb_ou_106_106
  wire :tsb_ou_107_107
  wire :tsb_ou_108_108
  wire :tsb_ou_109_109
  wire :tsb_ou_110_110
  wire :tsb_ou_111_111
  wire :tsb_ou_112_112
  wire :tsb_ou_113_113
  wire :tsb_ou_114_114
  wire :tsb_ou_115_115
  wire :tsb_ou_116_116
  wire :tsb_ou_117_117
  wire :tsb_ou_118_118
  wire :tsb_ou_119_119
  wire :tsb_ou_120_120
  wire :tsb_ou_121_121
  wire :tsb_ou_122_122
  wire :tsb_ou_123_123
  wire :tsb_ou_124_124
  wire :tsb_ou_125_125
  wire :tsb_ou_126_126
  wire :tsb_ou_127_127
  wire :tsb_ou_128_128
  wire :tsb_ou_129_129
  wire :tsb_ou_130_130
  wire :tsb_ou_131_131
  wire :tsb_ou_132_132
  wire :tsb_ou_133_133
  wire :tsb_ou_134_134
  wire :tsb_ou_135_135

  instance :even_data_bits_buf, TluTsbDpBuffMacroMinbuff1StackNoneWidth68
  port :evb_in => [:even_data_bits_buf, :din]
  port [:even_data_bits_buf, :dout] => :even_data_bits_buf_dout

  instance :odd_data_bits_buf, TluTsbDpBuffMacroMinbuff1StackNoneWidth68
  port :odb_in => [:odd_data_bits_buf, :din]
  port [:odd_data_bits_buf, :dout] => :odd_data_bits_buf_dout

  instance :wr_en_in_b_inv, TluTsbDpInvMacroStack2rWidth1
  port :wr_en_in => [:wr_en_in_b_inv, :din]
  port [:wr_en_in_b_inv, :dout] => :wr_en_in_

  instance :wr_en_out_nor, TluTsbDpNorMacroPorts2Stack2rWidth1
  port :ecc_error => [:wr_en_out_nor, :din0]
  port :wr_en_in_ => [:wr_en_out_nor, :din1]
  port [:wr_en_out_nor, :dout] => :wr_en_out

  behavior do
    evb_in <= cat(
      tsb_in[134], tsb_in[132], tsb_in[130], tsb_in[128], tsb_in[126], tsb_in[124], tsb_in[122],
      tsb_in[120], tsb_in[118], tsb_in[116], tsb_in[114], tsb_in[112], tsb_in[110], tsb_in[108],
      tsb_in[106], tsb_in[104], tsb_in[102], tsb_in[100], tsb_in[98], tsb_in[96], tsb_in[94],
      tsb_in[92], tsb_in[90], tsb_in[88], tsb_in[86], tsb_in[84], tsb_in[82], tsb_in[80], tsb_in[78],
      tsb_in[76], tsb_in[74], tsb_in[72], tsb_in[70], tsb_in[68], tsb_in[66], tsb_in[64], tsb_in[62],
      tsb_in[60], tsb_in[58], tsb_in[56], tsb_in[54], tsb_in[52], tsb_in[50], tsb_in[48], tsb_in[46],
      tsb_in[44], tsb_in[42], tsb_in[40], tsb_in[38], tsb_in[36], tsb_in[34], tsb_in[32], tsb_in[30],
      tsb_in[28], tsb_in[26], tsb_in[24], tsb_in[22], tsb_in[20], tsb_in[18], tsb_in[16], tsb_in[14],
      tsb_in[12], tsb_in[10], tsb_in[8], tsb_in[6], tsb_in[4], tsb_in[2], tsb_in[0]
    )
    odb_in <= cat(
      tsb_in[135], tsb_in[133], tsb_in[131], tsb_in[129], tsb_in[127], tsb_in[125], tsb_in[123],
      tsb_in[121], tsb_in[119], tsb_in[117], tsb_in[115], tsb_in[113], tsb_in[111], tsb_in[109],
      tsb_in[107], tsb_in[105], tsb_in[103], tsb_in[101], tsb_in[99], tsb_in[97], tsb_in[95],
      tsb_in[93], tsb_in[91], tsb_in[89], tsb_in[87], tsb_in[85], tsb_in[83], tsb_in[81], tsb_in[79],
      tsb_in[77], tsb_in[75], tsb_in[73], tsb_in[71], tsb_in[69], tsb_in[67], tsb_in[65], tsb_in[63],
      tsb_in[61], tsb_in[59], tsb_in[57], tsb_in[55], tsb_in[53], tsb_in[51], tsb_in[49], tsb_in[47],
      tsb_in[45], tsb_in[43], tsb_in[41], tsb_in[39], tsb_in[37], tsb_in[35], tsb_in[33], tsb_in[31],
      tsb_in[29], tsb_in[27], tsb_in[25], tsb_in[23], tsb_in[21], tsb_in[19], tsb_in[17], tsb_in[15],
      tsb_in[13], tsb_in[11], tsb_in[9], tsb_in[7], tsb_in[5], tsb_in[3], tsb_in[1]
    )
    tsb_out <= tsb_ou
    evb_out <= even_data_bits_buf_dout
    odb_out <= odd_data_bits_buf_dout
    tsb_ou_0_0 <= evb_out[0]
    tsb_ou_1_1 <= odb_out[0]
    tsb_ou_2_2 <= evb_out[1]
    tsb_ou_3_3 <= odb_out[1]
    tsb_ou_4_4 <= evb_out[2]
    tsb_ou_5_5 <= odb_out[2]
    tsb_ou_6_6 <= evb_out[3]
    tsb_ou_7_7 <= odb_out[3]
    tsb_ou_8_8 <= evb_out[4]
    tsb_ou_9_9 <= odb_out[4]
    tsb_ou_10_10 <= evb_out[5]
    tsb_ou_11_11 <= odb_out[5]
    tsb_ou_12_12 <= evb_out[6]
    tsb_ou_13_13 <= odb_out[6]
    tsb_ou_14_14 <= evb_out[7]
    tsb_ou_15_15 <= odb_out[7]
    tsb_ou_16_16 <= evb_out[8]
    tsb_ou_17_17 <= odb_out[8]
    tsb_ou_18_18 <= evb_out[9]
    tsb_ou_19_19 <= odb_out[9]
    tsb_ou_20_20 <= evb_out[10]
    tsb_ou_21_21 <= odb_out[10]
    tsb_ou_22_22 <= evb_out[11]
    tsb_ou_23_23 <= odb_out[11]
    tsb_ou_24_24 <= evb_out[12]
    tsb_ou_25_25 <= odb_out[12]
    tsb_ou_26_26 <= evb_out[13]
    tsb_ou_27_27 <= odb_out[13]
    tsb_ou_28_28 <= evb_out[14]
    tsb_ou_29_29 <= odb_out[14]
    tsb_ou_30_30 <= evb_out[15]
    tsb_ou_31_31 <= odb_out[15]
    tsb_ou_32_32 <= evb_out[16]
    tsb_ou_33_33 <= odb_out[16]
    tsb_ou_34_34 <= evb_out[17]
    tsb_ou_35_35 <= odb_out[17]
    tsb_ou_36_36 <= evb_out[18]
    tsb_ou_37_37 <= odb_out[18]
    tsb_ou_38_38 <= evb_out[19]
    tsb_ou_39_39 <= odb_out[19]
    tsb_ou_40_40 <= evb_out[20]
    tsb_ou_41_41 <= odb_out[20]
    tsb_ou_42_42 <= evb_out[21]
    tsb_ou_43_43 <= odb_out[21]
    tsb_ou_44_44 <= evb_out[22]
    tsb_ou_45_45 <= odb_out[22]
    tsb_ou_46_46 <= evb_out[23]
    tsb_ou_47_47 <= odb_out[23]
    tsb_ou_48_48 <= evb_out[24]
    tsb_ou_49_49 <= odb_out[24]
    tsb_ou_50_50 <= evb_out[25]
    tsb_ou_51_51 <= odb_out[25]
    tsb_ou_52_52 <= evb_out[26]
    tsb_ou_53_53 <= odb_out[26]
    tsb_ou_54_54 <= evb_out[27]
    tsb_ou_55_55 <= odb_out[27]
    tsb_ou_56_56 <= evb_out[28]
    tsb_ou_57_57 <= odb_out[28]
    tsb_ou_58_58 <= evb_out[29]
    tsb_ou_59_59 <= odb_out[29]
    tsb_ou_60_60 <= evb_out[30]
    tsb_ou_61_61 <= odb_out[30]
    tsb_ou_62_62 <= evb_out[31]
    tsb_ou_63_63 <= odb_out[31]
    tsb_ou_64_64 <= evb_out[32]
    tsb_ou_65_65 <= odb_out[32]
    tsb_ou_66_66 <= evb_out[33]
    tsb_ou_67_67 <= odb_out[33]
    tsb_ou_68_68 <= evb_out[34]
    tsb_ou_69_69 <= odb_out[34]
    tsb_ou_70_70 <= evb_out[35]
    tsb_ou_71_71 <= odb_out[35]
    tsb_ou_72_72 <= evb_out[36]
    tsb_ou_73_73 <= odb_out[36]
    tsb_ou_74_74 <= evb_out[37]
    tsb_ou_75_75 <= odb_out[37]
    tsb_ou_76_76 <= evb_out[38]
    tsb_ou_77_77 <= odb_out[38]
    tsb_ou_78_78 <= evb_out[39]
    tsb_ou_79_79 <= odb_out[39]
    tsb_ou_80_80 <= evb_out[40]
    tsb_ou_81_81 <= odb_out[40]
    tsb_ou_82_82 <= evb_out[41]
    tsb_ou_83_83 <= odb_out[41]
    tsb_ou_84_84 <= evb_out[42]
    tsb_ou_85_85 <= odb_out[42]
    tsb_ou_86_86 <= evb_out[43]
    tsb_ou_87_87 <= odb_out[43]
    tsb_ou_88_88 <= evb_out[44]
    tsb_ou_89_89 <= odb_out[44]
    tsb_ou_90_90 <= evb_out[45]
    tsb_ou_91_91 <= odb_out[45]
    tsb_ou_92_92 <= evb_out[46]
    tsb_ou_93_93 <= odb_out[46]
    tsb_ou_94_94 <= evb_out[47]
    tsb_ou_95_95 <= odb_out[47]
    tsb_ou_96_96 <= evb_out[48]
    tsb_ou_97_97 <= odb_out[48]
    tsb_ou_98_98 <= evb_out[49]
    tsb_ou_99_99 <= odb_out[49]
    tsb_ou_100_100 <= evb_out[50]
    tsb_ou_101_101 <= odb_out[50]
    tsb_ou_102_102 <= evb_out[51]
    tsb_ou_103_103 <= odb_out[51]
    tsb_ou_104_104 <= evb_out[52]
    tsb_ou_105_105 <= odb_out[52]
    tsb_ou_106_106 <= evb_out[53]
    tsb_ou_107_107 <= odb_out[53]
    tsb_ou_108_108 <= evb_out[54]
    tsb_ou_109_109 <= odb_out[54]
    tsb_ou_110_110 <= evb_out[55]
    tsb_ou_111_111 <= odb_out[55]
    tsb_ou_112_112 <= evb_out[56]
    tsb_ou_113_113 <= odb_out[56]
    tsb_ou_114_114 <= evb_out[57]
    tsb_ou_115_115 <= odb_out[57]
    tsb_ou_116_116 <= evb_out[58]
    tsb_ou_117_117 <= odb_out[58]
    tsb_ou_118_118 <= evb_out[59]
    tsb_ou_119_119 <= odb_out[59]
    tsb_ou_120_120 <= evb_out[60]
    tsb_ou_121_121 <= odb_out[60]
    tsb_ou_122_122 <= evb_out[61]
    tsb_ou_123_123 <= odb_out[61]
    tsb_ou_124_124 <= evb_out[62]
    tsb_ou_125_125 <= odb_out[62]
    tsb_ou_126_126 <= evb_out[63]
    tsb_ou_127_127 <= odb_out[63]
    tsb_ou_128_128 <= evb_out[64]
    tsb_ou_129_129 <= odb_out[64]
    tsb_ou_130_130 <= evb_out[65]
    tsb_ou_131_131 <= odb_out[65]
    tsb_ou_132_132 <= evb_out[66]
    tsb_ou_133_133 <= odb_out[66]
    tsb_ou_134_134 <= evb_out[67]
    tsb_ou_135_135 <= odb_out[67]
    tsb_ou <= cat(
      tsb_ou_135_135, tsb_ou_134_134, tsb_ou_133_133, tsb_ou_132_132, tsb_ou_131_131, tsb_ou_130_130,
      tsb_ou_129_129, tsb_ou_128_128, tsb_ou_127_127, tsb_ou_126_126, tsb_ou_125_125, tsb_ou_124_124,
      tsb_ou_123_123, tsb_ou_122_122, tsb_ou_121_121, tsb_ou_120_120, tsb_ou_119_119, tsb_ou_118_118,
      tsb_ou_117_117, tsb_ou_116_116, tsb_ou_115_115, tsb_ou_114_114, tsb_ou_113_113, tsb_ou_112_112,
      tsb_ou_111_111, tsb_ou_110_110, tsb_ou_109_109, tsb_ou_108_108, tsb_ou_107_107, tsb_ou_106_106,
      tsb_ou_105_105, tsb_ou_104_104, tsb_ou_103_103, tsb_ou_102_102, tsb_ou_101_101, tsb_ou_100_100,
      tsb_ou_99_99, tsb_ou_98_98, tsb_ou_97_97, tsb_ou_96_96, tsb_ou_95_95, tsb_ou_94_94,
      tsb_ou_93_93, tsb_ou_92_92, tsb_ou_91_91, tsb_ou_90_90, tsb_ou_89_89, tsb_ou_88_88,
      tsb_ou_87_87, tsb_ou_86_86, tsb_ou_85_85, tsb_ou_84_84, tsb_ou_83_83, tsb_ou_82_82,
      tsb_ou_81_81, tsb_ou_80_80, tsb_ou_79_79, tsb_ou_78_78, tsb_ou_77_77, tsb_ou_76_76,
      tsb_ou_75_75, tsb_ou_74_74, tsb_ou_73_73, tsb_ou_72_72, tsb_ou_71_71, tsb_ou_70_70,
      tsb_ou_69_69, tsb_ou_68_68, tsb_ou_67_67, tsb_ou_66_66, tsb_ou_65_65, tsb_ou_64_64,
      tsb_ou_63_63, tsb_ou_62_62, tsb_ou_61_61, tsb_ou_60_60, tsb_ou_59_59, tsb_ou_58_58,
      tsb_ou_57_57, tsb_ou_56_56, tsb_ou_55_55, tsb_ou_54_54, tsb_ou_53_53, tsb_ou_52_52,
      tsb_ou_51_51, tsb_ou_50_50, tsb_ou_49_49, tsb_ou_48_48, tsb_ou_47_47, tsb_ou_46_46,
      tsb_ou_45_45, tsb_ou_44_44, tsb_ou_43_43, tsb_ou_42_42, tsb_ou_41_41, tsb_ou_40_40,
      tsb_ou_39_39, tsb_ou_38_38, tsb_ou_37_37, tsb_ou_36_36, tsb_ou_35_35, tsb_ou_34_34,
      tsb_ou_33_33, tsb_ou_32_32, tsb_ou_31_31, tsb_ou_30_30, tsb_ou_29_29, tsb_ou_28_28,
      tsb_ou_27_27, tsb_ou_26_26, tsb_ou_25_25, tsb_ou_24_24, tsb_ou_23_23, tsb_ou_22_22,
      tsb_ou_21_21, tsb_ou_20_20, tsb_ou_19_19, tsb_ou_18_18, tsb_ou_17_17, tsb_ou_16_16,
      tsb_ou_15_15, tsb_ou_14_14, tsb_ou_13_13, tsb_ou_12_12, tsb_ou_11_11, tsb_ou_10_10, tsb_ou_9_9,
      tsb_ou_8_8, tsb_ou_7_7, tsb_ou_6_6, tsb_ou_5_5, tsb_ou_4_4, tsb_ou_3_3, tsb_ou_2_2, tsb_ou_1_1,
      tsb_ou_0_0
    )
  end
end
