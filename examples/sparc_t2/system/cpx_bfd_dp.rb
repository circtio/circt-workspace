# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cpx_bfd_dp.v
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

# design/sys/iop/ccx/rtl/cpx_bfd_dp.v:614 (fixed configuration)
class CpxBfdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_bfd_dp"
  end

  output :cpx_spc_data_cx2, width: 146
  input :cpx_spc_data_x_, width: 146
  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :ccx_aclk
  input :ccx_bclk
  output :scan_out
  output :ccx_aclk_out
  output :ccx_bclk_out
  output :tcu_pce_ov_out
  output :tcu_scan_en_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :_in, width: 146
  wire :in_swz, width: 146
  wire :i_dff_data_0_scanin
  wire :i_dff_data_0_scanout
  wire :in_x2, width: 146
  wire :i_dff_data_1_scanin
  wire :i_dff_data_1_scanout
  wire :i_dff_data_2_scanin
  wire :i_dff_data_2_scanout
  wire :i_dff_data_3_scanin
  wire :i_dff_data_3_scanout
  wire :in_px2, width: 146
  wire :out_swz, width: 146
  wire :scan_out_prebuf
  wire :buf_hfn_din, width: 4
  wire :buf_hfn_dout, width: 4
  wire :i_dff_data_0_din, width: 64
  wire :i_dff_data_0_en
  wire :i_dff_data_0_dout_l, width: 64
  wire :i_dff_data_1_din, width: 64
  wire :i_dff_data_1_en
  wire :i_dff_data_1_dout_l, width: 64
  wire :i_dff_data_2_din, width: 9
  wire :i_dff_data_2_en
  wire :i_dff_data_2_dout_l, width: 9
  wire :i_dff_data_3_din, width: 9
  wire :i_dff_data_3_en
  wire :i_dff_data_3_dout_l, width: 9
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

  instance :buf_hfn, BuffMacroDbuff8xStackNoneWidth4
  port :buf_hfn_din => [:buf_hfn, :din]
  port [:buf_hfn, :dout] => :buf_hfn_dout

  instance :i_dff_data_0, MsffizMacroDmsffi32xStack64cWidth64
  port :i_dff_data_0_din => [:i_dff_data_0, :din]
  port :l2clk => [:i_dff_data_0, :clk]
  port :i_dff_data_0_en => [:i_dff_data_0, :en]
  port :se => [:i_dff_data_0, :se]
  port :i_dff_data_0_scanin => [:i_dff_data_0, :scan_in]
  port :siclk => [:i_dff_data_0, :siclk]
  port :soclk => [:i_dff_data_0, :soclk]
  port :pce_ov => [:i_dff_data_0, :pce_ov]
  port :stop => [:i_dff_data_0, :stop]
  port [:i_dff_data_0, :dout_l] => :i_dff_data_0_dout_l
  port [:i_dff_data_0, :scan_out] => :i_dff_data_0_scanout

  instance :i_dff_data_1, MsffizMacroDmsffi32xScanreverse1Stack64cWidth64
  port :i_dff_data_1_din => [:i_dff_data_1, :din]
  port :l2clk => [:i_dff_data_1, :clk]
  port :i_dff_data_1_en => [:i_dff_data_1, :en]
  port :se => [:i_dff_data_1, :se]
  port :i_dff_data_1_scanin => [:i_dff_data_1, :scan_in]
  port :siclk => [:i_dff_data_1, :siclk]
  port :soclk => [:i_dff_data_1, :soclk]
  port :pce_ov => [:i_dff_data_1, :pce_ov]
  port :stop => [:i_dff_data_1, :stop]
  port [:i_dff_data_1, :dout_l] => :i_dff_data_1_dout_l
  port [:i_dff_data_1, :scan_out] => :i_dff_data_1_scanout

  instance :i_dff_data_2, MsffizMacroDmsffi32xStack10lWidth9
  port :i_dff_data_2_din => [:i_dff_data_2, :din]
  port :l2clk => [:i_dff_data_2, :clk]
  port :i_dff_data_2_en => [:i_dff_data_2, :en]
  port :se => [:i_dff_data_2, :se]
  port :i_dff_data_2_scanin => [:i_dff_data_2, :scan_in]
  port :siclk => [:i_dff_data_2, :siclk]
  port :soclk => [:i_dff_data_2, :soclk]
  port :pce_ov => [:i_dff_data_2, :pce_ov]
  port :stop => [:i_dff_data_2, :stop]
  port [:i_dff_data_2, :dout_l] => :i_dff_data_2_dout_l
  port [:i_dff_data_2, :scan_out] => :i_dff_data_2_scanout

  instance :i_dff_data_3, MsffizMacroDmsffi32xStack10lWidth9
  port :i_dff_data_3_din => [:i_dff_data_3, :din]
  port :l2clk => [:i_dff_data_3, :clk]
  port :i_dff_data_3_en => [:i_dff_data_3, :en]
  port :se => [:i_dff_data_3, :se]
  port :i_dff_data_3_scanin => [:i_dff_data_3, :scan_in]
  port :siclk => [:i_dff_data_3, :siclk]
  port :soclk => [:i_dff_data_3, :soclk]
  port :pce_ov => [:i_dff_data_3, :pce_ov]
  port :stop => [:i_dff_data_3, :stop]
  port [:i_dff_data_3, :dout_l] => :i_dff_data_3_dout_l
  port [:i_dff_data_3, :scan_out] => :i_dff_data_3_scanout

  instance :buf_scanout, BuffMacroDbuff8xStackNoneWidth1
  port :scan_out_prebuf => [:buf_scanout, :din]
  port [:buf_scanout, :dout] => :scan_out

  behavior do
    pce_ov <= tcu_pce_ov_out
    stop <= lit(0, width: 1)
    siclk <= ccx_aclk_out
    soclk <= ccx_bclk_out
    se <= tcu_scan_en_out
    _in <= cpx_spc_data_x_
    in_px2 <= in_x2
    cpx_spc_data_cx2 <= out_swz
    i_dff_data_0_scanin <= scan_in
    i_dff_data_1_scanin <= i_dff_data_0_scanout
    i_dff_data_2_scanin <= i_dff_data_1_scanout
    i_dff_data_3_scanin <= i_dff_data_2_scanout
    scan_out_prebuf <= i_dff_data_3_scanout
    buf_hfn_din <= cat(ccx_aclk, ccx_bclk, tcu_pce_ov, tcu_scan_en)
    tcu_scan_en_out <= buf_hfn_dout[0]
    tcu_pce_ov_out <= buf_hfn_dout[1]
    ccx_bclk_out <= buf_hfn_dout[2]
    ccx_aclk_out <= buf_hfn_dout[3]
    i_dff_data_0_din <= cat(
      _in[126], _in[124], _in[122], _in[120], _in[118], _in[116], _in[114], _in[112], _in[110],
      _in[108], _in[106], _in[104], _in[102], _in[100], _in[98], _in[96], _in[94], _in[92], _in[90],
      _in[88], _in[86], _in[84], _in[82], _in[80], _in[78], _in[76], _in[74], _in[72], _in[70],
      _in[68], _in[66], _in[64], _in[62], _in[60], _in[58], _in[56], _in[54], _in[52], _in[50],
      _in[48], _in[46], _in[44], _in[42], _in[40], _in[38], _in[36], _in[34], _in[32], _in[30],
      _in[28], _in[26], _in[24], _in[22], _in[20], _in[18], _in[16], _in[14], _in[12], _in[10],
      _in[8], _in[6], _in[4], _in[2], _in[0]
    )
    i_dff_data_0_en <= lit(1, width: 1)
    i_dff_data_1_din <= cat(
      _in[127], _in[125], _in[123], _in[121], _in[119], _in[117], _in[115], _in[113], _in[111],
      _in[109], _in[107], _in[105], _in[103], _in[101], _in[99], _in[97], _in[95], _in[93], _in[91],
      _in[89], _in[87], _in[85], _in[83], _in[81], _in[79], _in[77], _in[75], _in[73], _in[71],
      _in[69], _in[67], _in[65], _in[63], _in[61], _in[59], _in[57], _in[55], _in[53], _in[51],
      _in[49], _in[47], _in[45], _in[43], _in[41], _in[39], _in[37], _in[35], _in[33], _in[31],
      _in[29], _in[27], _in[25], _in[23], _in[21], _in[19], _in[17], _in[15], _in[13], _in[11],
      _in[9], _in[7], _in[5], _in[3], _in[1]
    )
    i_dff_data_1_en <= lit(1, width: 1)
    i_dff_data_2_din <= cat(_in[144], _in[142], _in[140], _in[138], _in[136], _in[134], _in[132], _in[130], _in[128])
    i_dff_data_2_en <= lit(1, width: 1)
    i_dff_data_3_din <= cat(_in[145], _in[143], _in[141], _in[139], _in[137], _in[135], _in[133], _in[131], _in[129])
    i_dff_data_3_en <= lit(1, width: 1)
    in_swz_72_0 <= cat(
      _in[144], _in[142], _in[140], _in[138], _in[136], _in[134], _in[132], _in[130], _in[128],
      _in[126], _in[124], _in[122], _in[120], _in[118], _in[116], _in[114], _in[112], _in[110],
      _in[108], _in[106], _in[104], _in[102], _in[100], _in[98], _in[96], _in[94], _in[92], _in[90],
      _in[88], _in[86], _in[84], _in[82], _in[80], _in[78], _in[76], _in[74], _in[72], _in[70],
      _in[68], _in[66], _in[64], _in[62], _in[60], _in[58], _in[56], _in[54], _in[52], _in[50],
      _in[48], _in[46], _in[44], _in[42], _in[40], _in[38], _in[36], _in[34], _in[32], _in[30],
      _in[28], _in[26], _in[24], _in[22], _in[20], _in[18], _in[16], _in[14], _in[12], _in[10],
      _in[8], _in[6], _in[4], _in[2], _in[0]
    )
    in_swz_145_73 <= cat(
      _in[145], _in[143], _in[141], _in[139], _in[137], _in[135], _in[133], _in[131], _in[129],
      _in[127], _in[125], _in[123], _in[121], _in[119], _in[117], _in[115], _in[113], _in[111],
      _in[109], _in[107], _in[105], _in[103], _in[101], _in[99], _in[97], _in[95], _in[93], _in[91],
      _in[89], _in[87], _in[85], _in[83], _in[81], _in[79], _in[77], _in[75], _in[73], _in[71],
      _in[69], _in[67], _in[65], _in[63], _in[61], _in[59], _in[57], _in[55], _in[53], _in[51],
      _in[49], _in[47], _in[45], _in[43], _in[41], _in[39], _in[37], _in[35], _in[33], _in[31],
      _in[29], _in[27], _in[25], _in[23], _in[21], _in[19], _in[17], _in[15], _in[13], _in[11],
      _in[9], _in[7], _in[5], _in[3], _in[1]
    )
    in_swz <= cat(in_swz_145_73, in_swz_72_0)
    out_swz_0_0 <= in_px2[0]
    out_swz_1_1 <= in_px2[73]
    out_swz_2_2 <= in_px2[1]
    out_swz_3_3 <= in_px2[74]
    out_swz_4_4 <= in_px2[2]
    out_swz_5_5 <= in_px2[75]
    out_swz_6_6 <= in_px2[3]
    out_swz_7_7 <= in_px2[76]
    out_swz_8_8 <= in_px2[4]
    out_swz_9_9 <= in_px2[77]
    out_swz_10_10 <= in_px2[5]
    out_swz_11_11 <= in_px2[78]
    out_swz_12_12 <= in_px2[6]
    out_swz_13_13 <= in_px2[79]
    out_swz_14_14 <= in_px2[7]
    out_swz_15_15 <= in_px2[80]
    out_swz_16_16 <= in_px2[8]
    out_swz_17_17 <= in_px2[81]
    out_swz_18_18 <= in_px2[9]
    out_swz_19_19 <= in_px2[82]
    out_swz_20_20 <= in_px2[10]
    out_swz_21_21 <= in_px2[83]
    out_swz_22_22 <= in_px2[11]
    out_swz_23_23 <= in_px2[84]
    out_swz_24_24 <= in_px2[12]
    out_swz_25_25 <= in_px2[85]
    out_swz_26_26 <= in_px2[13]
    out_swz_27_27 <= in_px2[86]
    out_swz_28_28 <= in_px2[14]
    out_swz_29_29 <= in_px2[87]
    out_swz_30_30 <= in_px2[15]
    out_swz_31_31 <= in_px2[88]
    out_swz_32_32 <= in_px2[16]
    out_swz_33_33 <= in_px2[89]
    out_swz_34_34 <= in_px2[17]
    out_swz_35_35 <= in_px2[90]
    out_swz_36_36 <= in_px2[18]
    out_swz_37_37 <= in_px2[91]
    out_swz_38_38 <= in_px2[19]
    out_swz_39_39 <= in_px2[92]
    out_swz_40_40 <= in_px2[20]
    out_swz_41_41 <= in_px2[93]
    out_swz_42_42 <= in_px2[21]
    out_swz_43_43 <= in_px2[94]
    out_swz_44_44 <= in_px2[22]
    out_swz_45_45 <= in_px2[95]
    out_swz_46_46 <= in_px2[23]
    out_swz_47_47 <= in_px2[96]
    out_swz_48_48 <= in_px2[24]
    out_swz_49_49 <= in_px2[97]
    out_swz_50_50 <= in_px2[25]
    out_swz_51_51 <= in_px2[98]
    out_swz_52_52 <= in_px2[26]
    out_swz_53_53 <= in_px2[99]
    out_swz_54_54 <= in_px2[27]
    out_swz_55_55 <= in_px2[100]
    out_swz_56_56 <= in_px2[28]
    out_swz_57_57 <= in_px2[101]
    out_swz_58_58 <= in_px2[29]
    out_swz_59_59 <= in_px2[102]
    out_swz_60_60 <= in_px2[30]
    out_swz_61_61 <= in_px2[103]
    out_swz_62_62 <= in_px2[31]
    out_swz_63_63 <= in_px2[104]
    out_swz_64_64 <= in_px2[32]
    out_swz_65_65 <= in_px2[105]
    out_swz_66_66 <= in_px2[33]
    out_swz_67_67 <= in_px2[106]
    out_swz_68_68 <= in_px2[34]
    out_swz_69_69 <= in_px2[107]
    out_swz_70_70 <= in_px2[35]
    out_swz_71_71 <= in_px2[108]
    out_swz_72_72 <= in_px2[36]
    out_swz_73_73 <= in_px2[109]
    out_swz_74_74 <= in_px2[37]
    out_swz_75_75 <= in_px2[110]
    out_swz_76_76 <= in_px2[38]
    out_swz_77_77 <= in_px2[111]
    out_swz_78_78 <= in_px2[39]
    out_swz_79_79 <= in_px2[112]
    out_swz_80_80 <= in_px2[40]
    out_swz_81_81 <= in_px2[113]
    out_swz_82_82 <= in_px2[41]
    out_swz_83_83 <= in_px2[114]
    out_swz_84_84 <= in_px2[42]
    out_swz_85_85 <= in_px2[115]
    out_swz_86_86 <= in_px2[43]
    out_swz_87_87 <= in_px2[116]
    out_swz_88_88 <= in_px2[44]
    out_swz_89_89 <= in_px2[117]
    out_swz_90_90 <= in_px2[45]
    out_swz_91_91 <= in_px2[118]
    out_swz_92_92 <= in_px2[46]
    out_swz_93_93 <= in_px2[119]
    out_swz_94_94 <= in_px2[47]
    out_swz_95_95 <= in_px2[120]
    out_swz_96_96 <= in_px2[48]
    out_swz_97_97 <= in_px2[121]
    out_swz_98_98 <= in_px2[49]
    out_swz_99_99 <= in_px2[122]
    out_swz_100_100 <= in_px2[50]
    out_swz_101_101 <= in_px2[123]
    out_swz_102_102 <= in_px2[51]
    out_swz_103_103 <= in_px2[124]
    out_swz_104_104 <= in_px2[52]
    out_swz_105_105 <= in_px2[125]
    out_swz_106_106 <= in_px2[53]
    out_swz_107_107 <= in_px2[126]
    out_swz_108_108 <= in_px2[54]
    out_swz_109_109 <= in_px2[127]
    out_swz_110_110 <= in_px2[55]
    out_swz_111_111 <= in_px2[128]
    out_swz_112_112 <= in_px2[56]
    out_swz_113_113 <= in_px2[129]
    out_swz_114_114 <= in_px2[57]
    out_swz_115_115 <= in_px2[130]
    out_swz_116_116 <= in_px2[58]
    out_swz_117_117 <= in_px2[131]
    out_swz_118_118 <= in_px2[59]
    out_swz_119_119 <= in_px2[132]
    out_swz_120_120 <= in_px2[60]
    out_swz_121_121 <= in_px2[133]
    out_swz_122_122 <= in_px2[61]
    out_swz_123_123 <= in_px2[134]
    out_swz_124_124 <= in_px2[62]
    out_swz_125_125 <= in_px2[135]
    out_swz_126_126 <= in_px2[63]
    out_swz_127_127 <= in_px2[136]
    out_swz_128_128 <= in_px2[64]
    out_swz_129_129 <= in_px2[137]
    out_swz_130_130 <= in_px2[65]
    out_swz_131_131 <= in_px2[138]
    out_swz_132_132 <= in_px2[66]
    out_swz_133_133 <= in_px2[139]
    out_swz_134_134 <= in_px2[67]
    out_swz_135_135 <= in_px2[140]
    out_swz_136_136 <= in_px2[68]
    out_swz_137_137 <= in_px2[141]
    out_swz_138_138 <= in_px2[69]
    out_swz_139_139 <= in_px2[142]
    out_swz_140_140 <= in_px2[70]
    out_swz_141_141 <= in_px2[143]
    out_swz_142_142 <= in_px2[71]
    out_swz_143_143 <= in_px2[144]
    out_swz_144_144 <= in_px2[72]
    out_swz_145_145 <= in_px2[145]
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
    in_x2 <= cat(i_dff_data_3_dout_l, i_dff_data_1_dout_l, i_dff_data_2_dout_l, i_dff_data_0_dout_l)
  end
end
