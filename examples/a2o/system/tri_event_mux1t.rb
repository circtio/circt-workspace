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
# //* TITLE: Performance Event Mux Component - 1 Thread; 4 bits
# //*
# //* NAME:  tri_event_mux1t.v
# //*
# //********************************************************************

# dev/verilog/trilib/tri_event_mux1t.v:39 (fixed configuration)
class TriEventMux1t < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_event_mux1t"
  end

  input :vd
  input :gd
  input :select_bits, width: 20
  input :unit_events_in, width: 31
  input :event_bus_in, width: 4
  output :event_bus_out, width: 4

  wire :inMuxDec, width: 128
  wire :inMuxOut, width: 128
  wire :inMuxDec_31_0, width: 32
  wire :inMuxDec_63_32, width: 32
  wire :inMuxDec_95_64, width: 32
  wire :inMuxDec_127_96, width: 32
  wire :inMuxOut_0_0
  wire :inMuxOut_1_1
  wire :inMuxOut_2_2
  wire :inMuxOut_3_3
  wire :inMuxOut_4_4
  wire :inMuxOut_5_5
  wire :inMuxOut_6_6
  wire :inMuxOut_7_7
  wire :inMuxOut_8_8
  wire :inMuxOut_9_9
  wire :inMuxOut_10_10
  wire :inMuxOut_11_11
  wire :inMuxOut_12_12
  wire :inMuxOut_13_13
  wire :inMuxOut_14_14
  wire :inMuxOut_15_15
  wire :inMuxOut_16_16
  wire :inMuxOut_17_17
  wire :inMuxOut_18_18
  wire :inMuxOut_19_19
  wire :inMuxOut_20_20
  wire :inMuxOut_21_21
  wire :inMuxOut_22_22
  wire :inMuxOut_23_23
  wire :inMuxOut_24_24
  wire :inMuxOut_25_25
  wire :inMuxOut_26_26
  wire :inMuxOut_27_27
  wire :inMuxOut_28_28
  wire :inMuxOut_29_29
  wire :inMuxOut_30_30
  wire :inMuxOut_31_31
  wire :inMuxOut_32_32
  wire :inMuxOut_33_33
  wire :inMuxOut_34_34
  wire :inMuxOut_35_35
  wire :inMuxOut_36_36
  wire :inMuxOut_37_37
  wire :inMuxOut_38_38
  wire :inMuxOut_39_39
  wire :inMuxOut_40_40
  wire :inMuxOut_41_41
  wire :inMuxOut_42_42
  wire :inMuxOut_43_43
  wire :inMuxOut_44_44
  wire :inMuxOut_45_45
  wire :inMuxOut_46_46
  wire :inMuxOut_47_47
  wire :inMuxOut_48_48
  wire :inMuxOut_49_49
  wire :inMuxOut_50_50
  wire :inMuxOut_51_51
  wire :inMuxOut_52_52
  wire :inMuxOut_53_53
  wire :inMuxOut_54_54
  wire :inMuxOut_55_55
  wire :inMuxOut_56_56
  wire :inMuxOut_57_57
  wire :inMuxOut_58_58
  wire :inMuxOut_59_59
  wire :inMuxOut_60_60
  wire :inMuxOut_61_61
  wire :inMuxOut_62_62
  wire :inMuxOut_63_63
  wire :inMuxOut_64_64
  wire :inMuxOut_65_65
  wire :inMuxOut_66_66
  wire :inMuxOut_67_67
  wire :inMuxOut_68_68
  wire :inMuxOut_69_69
  wire :inMuxOut_70_70
  wire :inMuxOut_71_71
  wire :inMuxOut_72_72
  wire :inMuxOut_73_73
  wire :inMuxOut_74_74
  wire :inMuxOut_75_75
  wire :inMuxOut_76_76
  wire :inMuxOut_77_77
  wire :inMuxOut_78_78
  wire :inMuxOut_79_79
  wire :inMuxOut_80_80
  wire :inMuxOut_81_81
  wire :inMuxOut_82_82
  wire :inMuxOut_83_83
  wire :inMuxOut_84_84
  wire :inMuxOut_85_85
  wire :inMuxOut_86_86
  wire :inMuxOut_87_87
  wire :inMuxOut_88_88
  wire :inMuxOut_89_89
  wire :inMuxOut_90_90
  wire :inMuxOut_91_91
  wire :inMuxOut_92_92
  wire :inMuxOut_93_93
  wire :inMuxOut_94_94
  wire :inMuxOut_95_95
  wire :inMuxOut_96_96
  wire :inMuxOut_97_97
  wire :inMuxOut_98_98
  wire :inMuxOut_99_99
  wire :inMuxOut_100_100
  wire :inMuxOut_101_101
  wire :inMuxOut_102_102
  wire :inMuxOut_103_103
  wire :inMuxOut_104_104
  wire :inMuxOut_105_105
  wire :inMuxOut_106_106
  wire :inMuxOut_107_107
  wire :inMuxOut_108_108
  wire :inMuxOut_109_109
  wire :inMuxOut_110_110
  wire :inMuxOut_111_111
  wire :inMuxOut_112_112
  wire :inMuxOut_113_113
  wire :inMuxOut_114_114
  wire :inMuxOut_115_115
  wire :inMuxOut_116_116
  wire :inMuxOut_117_117
  wire :inMuxOut_118_118
  wire :inMuxOut_119_119
  wire :inMuxOut_120_120
  wire :inMuxOut_121_121
  wire :inMuxOut_122_122
  wire :inMuxOut_123_123
  wire :inMuxOut_124_124
  wire :inMuxOut_125_125
  wire :inMuxOut_126_126
  wire :inMuxOut_127_127
  wire :event_bus_out_0_0
  wire :event_bus_out_1_1
  wire :event_bus_out_2_2
  wire :event_bus_out_3_3

  behavior do
    _inmuxdec_31_0_1 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(0, width: 32)), lit(0x80000000, width: 32), lit(0, width: 32))
    _inmuxdec_31_0_2 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(1, width: 32)), cat(_inmuxdec_31_0_1[31], lit(1, width: 1), _inmuxdec_31_0_1[29..0]), cat(_inmuxdec_31_0_1[31], lit(0, width: 1), _inmuxdec_31_0_1[29..0]))
    _inmuxdec_31_0_3 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(2, width: 32)), cat(_inmuxdec_31_0_2[31..30], lit(1, width: 1), _inmuxdec_31_0_2[28..0]), cat(_inmuxdec_31_0_2[31..30], lit(0, width: 1), _inmuxdec_31_0_2[28..0]))
    _inmuxdec_31_0_4 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(3, width: 32)), cat(_inmuxdec_31_0_3[31..29], lit(1, width: 1), _inmuxdec_31_0_3[27..0]), cat(_inmuxdec_31_0_3[31..29], lit(0, width: 1), _inmuxdec_31_0_3[27..0]))
    _inmuxdec_31_0_5 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(4, width: 32)), cat(_inmuxdec_31_0_4[31..28], lit(1, width: 1), _inmuxdec_31_0_4[26..0]), cat(_inmuxdec_31_0_4[31..28], lit(0, width: 1), _inmuxdec_31_0_4[26..0]))
    _inmuxdec_31_0_6 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(5, width: 32)), cat(_inmuxdec_31_0_5[31..27], lit(1, width: 1), _inmuxdec_31_0_5[25..0]), cat(_inmuxdec_31_0_5[31..27], lit(0, width: 1), _inmuxdec_31_0_5[25..0]))
    _inmuxdec_31_0_7 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(6, width: 32)), cat(_inmuxdec_31_0_6[31..26], lit(1, width: 1), _inmuxdec_31_0_6[24..0]), cat(_inmuxdec_31_0_6[31..26], lit(0, width: 1), _inmuxdec_31_0_6[24..0]))
    _inmuxdec_31_0_8 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(7, width: 32)), cat(_inmuxdec_31_0_7[31..25], lit(1, width: 1), _inmuxdec_31_0_7[23..0]), cat(_inmuxdec_31_0_7[31..25], lit(0, width: 1), _inmuxdec_31_0_7[23..0]))
    _inmuxdec_31_0_9 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(8, width: 32)), cat(_inmuxdec_31_0_8[31..24], lit(1, width: 1), _inmuxdec_31_0_8[22..0]), cat(_inmuxdec_31_0_8[31..24], lit(0, width: 1), _inmuxdec_31_0_8[22..0]))
    _inmuxdec_31_0_10 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(9, width: 32)), cat(_inmuxdec_31_0_9[31..23], lit(1, width: 1), _inmuxdec_31_0_9[21..0]), cat(_inmuxdec_31_0_9[31..23], lit(0, width: 1), _inmuxdec_31_0_9[21..0]))
    _inmuxdec_31_0_11 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(10, width: 32)), cat(_inmuxdec_31_0_10[31..22], lit(1, width: 1), _inmuxdec_31_0_10[20..0]), cat(_inmuxdec_31_0_10[31..22], lit(0, width: 1), _inmuxdec_31_0_10[20..0]))
    _inmuxdec_31_0_12 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(11, width: 32)), cat(_inmuxdec_31_0_11[31..21], lit(1, width: 1), _inmuxdec_31_0_11[19..0]), cat(_inmuxdec_31_0_11[31..21], lit(0, width: 1), _inmuxdec_31_0_11[19..0]))
    _inmuxdec_31_0_13 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(12, width: 32)), cat(_inmuxdec_31_0_12[31..20], lit(1, width: 1), _inmuxdec_31_0_12[18..0]), cat(_inmuxdec_31_0_12[31..20], lit(0, width: 1), _inmuxdec_31_0_12[18..0]))
    _inmuxdec_31_0_14 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(13, width: 32)), cat(_inmuxdec_31_0_13[31..19], lit(1, width: 1), _inmuxdec_31_0_13[17..0]), cat(_inmuxdec_31_0_13[31..19], lit(0, width: 1), _inmuxdec_31_0_13[17..0]))
    _inmuxdec_31_0_15 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(14, width: 32)), cat(_inmuxdec_31_0_14[31..18], lit(1, width: 1), _inmuxdec_31_0_14[16..0]), cat(_inmuxdec_31_0_14[31..18], lit(0, width: 1), _inmuxdec_31_0_14[16..0]))
    _inmuxdec_31_0_16 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(15, width: 32)), cat(_inmuxdec_31_0_15[31..17], lit(1, width: 1), _inmuxdec_31_0_15[15..0]), cat(_inmuxdec_31_0_15[31..17], lit(0, width: 1), _inmuxdec_31_0_15[15..0]))
    _inmuxdec_31_0_17 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(16, width: 32)), cat(_inmuxdec_31_0_16[31..16], lit(1, width: 1), _inmuxdec_31_0_16[14..0]), cat(_inmuxdec_31_0_16[31..16], lit(0, width: 1), _inmuxdec_31_0_16[14..0]))
    _inmuxdec_31_0_18 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(17, width: 32)), cat(_inmuxdec_31_0_17[31..15], lit(1, width: 1), _inmuxdec_31_0_17[13..0]), cat(_inmuxdec_31_0_17[31..15], lit(0, width: 1), _inmuxdec_31_0_17[13..0]))
    _inmuxdec_31_0_19 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(18, width: 32)), cat(_inmuxdec_31_0_18[31..14], lit(1, width: 1), _inmuxdec_31_0_18[12..0]), cat(_inmuxdec_31_0_18[31..14], lit(0, width: 1), _inmuxdec_31_0_18[12..0]))
    _inmuxdec_31_0_20 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(19, width: 32)), cat(_inmuxdec_31_0_19[31..13], lit(1, width: 1), _inmuxdec_31_0_19[11..0]), cat(_inmuxdec_31_0_19[31..13], lit(0, width: 1), _inmuxdec_31_0_19[11..0]))
    _inmuxdec_31_0_21 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(20, width: 32)), cat(_inmuxdec_31_0_20[31..12], lit(1, width: 1), _inmuxdec_31_0_20[10..0]), cat(_inmuxdec_31_0_20[31..12], lit(0, width: 1), _inmuxdec_31_0_20[10..0]))
    _inmuxdec_31_0_22 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(21, width: 32)), cat(_inmuxdec_31_0_21[31..11], lit(1, width: 1), _inmuxdec_31_0_21[9..0]), cat(_inmuxdec_31_0_21[31..11], lit(0, width: 1), _inmuxdec_31_0_21[9..0]))
    _inmuxdec_31_0_23 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(22, width: 32)), cat(_inmuxdec_31_0_22[31..10], lit(1, width: 1), _inmuxdec_31_0_22[8..0]), cat(_inmuxdec_31_0_22[31..10], lit(0, width: 1), _inmuxdec_31_0_22[8..0]))
    _inmuxdec_31_0_24 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(23, width: 32)), cat(_inmuxdec_31_0_23[31..9], lit(1, width: 1), _inmuxdec_31_0_23[7..0]), cat(_inmuxdec_31_0_23[31..9], lit(0, width: 1), _inmuxdec_31_0_23[7..0]))
    _inmuxdec_31_0_25 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(24, width: 32)), cat(_inmuxdec_31_0_24[31..8], lit(1, width: 1), _inmuxdec_31_0_24[6..0]), cat(_inmuxdec_31_0_24[31..8], lit(0, width: 1), _inmuxdec_31_0_24[6..0]))
    _inmuxdec_31_0_26 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(25, width: 32)), cat(_inmuxdec_31_0_25[31..7], lit(1, width: 1), _inmuxdec_31_0_25[5..0]), cat(_inmuxdec_31_0_25[31..7], lit(0, width: 1), _inmuxdec_31_0_25[5..0]))
    _inmuxdec_31_0_27 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(26, width: 32)), cat(_inmuxdec_31_0_26[31..6], lit(1, width: 1), _inmuxdec_31_0_26[4..0]), cat(_inmuxdec_31_0_26[31..6], lit(0, width: 1), _inmuxdec_31_0_26[4..0]))
    _inmuxdec_31_0_28 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(27, width: 32)), cat(_inmuxdec_31_0_27[31..5], lit(1, width: 1), _inmuxdec_31_0_27[3..0]), cat(_inmuxdec_31_0_27[31..5], lit(0, width: 1), _inmuxdec_31_0_27[3..0]))
    _inmuxdec_31_0_29 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(28, width: 32)), cat(_inmuxdec_31_0_28[31..4], lit(1, width: 1), _inmuxdec_31_0_28[2..0]), cat(_inmuxdec_31_0_28[31..4], lit(0, width: 1), _inmuxdec_31_0_28[2..0]))
    _inmuxdec_31_0_30 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(29, width: 32)), cat(_inmuxdec_31_0_29[31..3], lit(1, width: 1), _inmuxdec_31_0_29[1..0]), cat(_inmuxdec_31_0_29[31..3], lit(0, width: 1), _inmuxdec_31_0_29[1..0]))
    _inmuxdec_31_0_31 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(30, width: 32)), cat(_inmuxdec_31_0_30[31..2], lit(1, width: 1), _inmuxdec_31_0_30[0]), cat(_inmuxdec_31_0_30[31..2], lit(0, width: 1), _inmuxdec_31_0_30[0]))
    inMuxDec_31_0 <= mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(31, width: 32)), cat(_inmuxdec_31_0_31[31..1], lit(1, width: 1)), cat(_inmuxdec_31_0_31[31..1], lit(0, width: 1)))
    _inmuxdec_63_32_32 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(0, width: 32)), lit(0x80000000, width: 32), lit(0, width: 32))
    _inmuxdec_63_32_33 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(1, width: 32)), cat(_inmuxdec_63_32_32[31], lit(1, width: 1), _inmuxdec_63_32_32[29..0]), cat(_inmuxdec_63_32_32[31], lit(0, width: 1), _inmuxdec_63_32_32[29..0]))
    _inmuxdec_63_32_34 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(2, width: 32)), cat(_inmuxdec_63_32_33[31..30], lit(1, width: 1), _inmuxdec_63_32_33[28..0]), cat(_inmuxdec_63_32_33[31..30], lit(0, width: 1), _inmuxdec_63_32_33[28..0]))
    _inmuxdec_63_32_35 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(3, width: 32)), cat(_inmuxdec_63_32_34[31..29], lit(1, width: 1), _inmuxdec_63_32_34[27..0]), cat(_inmuxdec_63_32_34[31..29], lit(0, width: 1), _inmuxdec_63_32_34[27..0]))
    _inmuxdec_63_32_36 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(4, width: 32)), cat(_inmuxdec_63_32_35[31..28], lit(1, width: 1), _inmuxdec_63_32_35[26..0]), cat(_inmuxdec_63_32_35[31..28], lit(0, width: 1), _inmuxdec_63_32_35[26..0]))
    _inmuxdec_63_32_37 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(5, width: 32)), cat(_inmuxdec_63_32_36[31..27], lit(1, width: 1), _inmuxdec_63_32_36[25..0]), cat(_inmuxdec_63_32_36[31..27], lit(0, width: 1), _inmuxdec_63_32_36[25..0]))
    _inmuxdec_63_32_38 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(6, width: 32)), cat(_inmuxdec_63_32_37[31..26], lit(1, width: 1), _inmuxdec_63_32_37[24..0]), cat(_inmuxdec_63_32_37[31..26], lit(0, width: 1), _inmuxdec_63_32_37[24..0]))
    _inmuxdec_63_32_39 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(7, width: 32)), cat(_inmuxdec_63_32_38[31..25], lit(1, width: 1), _inmuxdec_63_32_38[23..0]), cat(_inmuxdec_63_32_38[31..25], lit(0, width: 1), _inmuxdec_63_32_38[23..0]))
    _inmuxdec_63_32_40 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(8, width: 32)), cat(_inmuxdec_63_32_39[31..24], lit(1, width: 1), _inmuxdec_63_32_39[22..0]), cat(_inmuxdec_63_32_39[31..24], lit(0, width: 1), _inmuxdec_63_32_39[22..0]))
    _inmuxdec_63_32_41 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(9, width: 32)), cat(_inmuxdec_63_32_40[31..23], lit(1, width: 1), _inmuxdec_63_32_40[21..0]), cat(_inmuxdec_63_32_40[31..23], lit(0, width: 1), _inmuxdec_63_32_40[21..0]))
    _inmuxdec_63_32_42 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(10, width: 32)), cat(_inmuxdec_63_32_41[31..22], lit(1, width: 1), _inmuxdec_63_32_41[20..0]), cat(_inmuxdec_63_32_41[31..22], lit(0, width: 1), _inmuxdec_63_32_41[20..0]))
    _inmuxdec_63_32_43 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(11, width: 32)), cat(_inmuxdec_63_32_42[31..21], lit(1, width: 1), _inmuxdec_63_32_42[19..0]), cat(_inmuxdec_63_32_42[31..21], lit(0, width: 1), _inmuxdec_63_32_42[19..0]))
    _inmuxdec_63_32_44 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(12, width: 32)), cat(_inmuxdec_63_32_43[31..20], lit(1, width: 1), _inmuxdec_63_32_43[18..0]), cat(_inmuxdec_63_32_43[31..20], lit(0, width: 1), _inmuxdec_63_32_43[18..0]))
    _inmuxdec_63_32_45 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(13, width: 32)), cat(_inmuxdec_63_32_44[31..19], lit(1, width: 1), _inmuxdec_63_32_44[17..0]), cat(_inmuxdec_63_32_44[31..19], lit(0, width: 1), _inmuxdec_63_32_44[17..0]))
    _inmuxdec_63_32_46 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(14, width: 32)), cat(_inmuxdec_63_32_45[31..18], lit(1, width: 1), _inmuxdec_63_32_45[16..0]), cat(_inmuxdec_63_32_45[31..18], lit(0, width: 1), _inmuxdec_63_32_45[16..0]))
    _inmuxdec_63_32_47 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(15, width: 32)), cat(_inmuxdec_63_32_46[31..17], lit(1, width: 1), _inmuxdec_63_32_46[15..0]), cat(_inmuxdec_63_32_46[31..17], lit(0, width: 1), _inmuxdec_63_32_46[15..0]))
    _inmuxdec_63_32_48 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(16, width: 32)), cat(_inmuxdec_63_32_47[31..16], lit(1, width: 1), _inmuxdec_63_32_47[14..0]), cat(_inmuxdec_63_32_47[31..16], lit(0, width: 1), _inmuxdec_63_32_47[14..0]))
    _inmuxdec_63_32_49 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(17, width: 32)), cat(_inmuxdec_63_32_48[31..15], lit(1, width: 1), _inmuxdec_63_32_48[13..0]), cat(_inmuxdec_63_32_48[31..15], lit(0, width: 1), _inmuxdec_63_32_48[13..0]))
    _inmuxdec_63_32_50 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(18, width: 32)), cat(_inmuxdec_63_32_49[31..14], lit(1, width: 1), _inmuxdec_63_32_49[12..0]), cat(_inmuxdec_63_32_49[31..14], lit(0, width: 1), _inmuxdec_63_32_49[12..0]))
    _inmuxdec_63_32_51 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(19, width: 32)), cat(_inmuxdec_63_32_50[31..13], lit(1, width: 1), _inmuxdec_63_32_50[11..0]), cat(_inmuxdec_63_32_50[31..13], lit(0, width: 1), _inmuxdec_63_32_50[11..0]))
    _inmuxdec_63_32_52 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(20, width: 32)), cat(_inmuxdec_63_32_51[31..12], lit(1, width: 1), _inmuxdec_63_32_51[10..0]), cat(_inmuxdec_63_32_51[31..12], lit(0, width: 1), _inmuxdec_63_32_51[10..0]))
    _inmuxdec_63_32_53 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(21, width: 32)), cat(_inmuxdec_63_32_52[31..11], lit(1, width: 1), _inmuxdec_63_32_52[9..0]), cat(_inmuxdec_63_32_52[31..11], lit(0, width: 1), _inmuxdec_63_32_52[9..0]))
    _inmuxdec_63_32_54 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(22, width: 32)), cat(_inmuxdec_63_32_53[31..10], lit(1, width: 1), _inmuxdec_63_32_53[8..0]), cat(_inmuxdec_63_32_53[31..10], lit(0, width: 1), _inmuxdec_63_32_53[8..0]))
    _inmuxdec_63_32_55 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(23, width: 32)), cat(_inmuxdec_63_32_54[31..9], lit(1, width: 1), _inmuxdec_63_32_54[7..0]), cat(_inmuxdec_63_32_54[31..9], lit(0, width: 1), _inmuxdec_63_32_54[7..0]))
    _inmuxdec_63_32_56 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(24, width: 32)), cat(_inmuxdec_63_32_55[31..8], lit(1, width: 1), _inmuxdec_63_32_55[6..0]), cat(_inmuxdec_63_32_55[31..8], lit(0, width: 1), _inmuxdec_63_32_55[6..0]))
    _inmuxdec_63_32_57 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(25, width: 32)), cat(_inmuxdec_63_32_56[31..7], lit(1, width: 1), _inmuxdec_63_32_56[5..0]), cat(_inmuxdec_63_32_56[31..7], lit(0, width: 1), _inmuxdec_63_32_56[5..0]))
    _inmuxdec_63_32_58 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(26, width: 32)), cat(_inmuxdec_63_32_57[31..6], lit(1, width: 1), _inmuxdec_63_32_57[4..0]), cat(_inmuxdec_63_32_57[31..6], lit(0, width: 1), _inmuxdec_63_32_57[4..0]))
    _inmuxdec_63_32_59 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(27, width: 32)), cat(_inmuxdec_63_32_58[31..5], lit(1, width: 1), _inmuxdec_63_32_58[3..0]), cat(_inmuxdec_63_32_58[31..5], lit(0, width: 1), _inmuxdec_63_32_58[3..0]))
    _inmuxdec_63_32_60 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(28, width: 32)), cat(_inmuxdec_63_32_59[31..4], lit(1, width: 1), _inmuxdec_63_32_59[2..0]), cat(_inmuxdec_63_32_59[31..4], lit(0, width: 1), _inmuxdec_63_32_59[2..0]))
    _inmuxdec_63_32_61 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(29, width: 32)), cat(_inmuxdec_63_32_60[31..3], lit(1, width: 1), _inmuxdec_63_32_60[1..0]), cat(_inmuxdec_63_32_60[31..3], lit(0, width: 1), _inmuxdec_63_32_60[1..0]))
    _inmuxdec_63_32_62 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(30, width: 32)), cat(_inmuxdec_63_32_61[31..2], lit(1, width: 1), _inmuxdec_63_32_61[0]), cat(_inmuxdec_63_32_61[31..2], lit(0, width: 1), _inmuxdec_63_32_61[0]))
    inMuxDec_63_32 <= mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(31, width: 32)), cat(_inmuxdec_63_32_62[31..1], lit(1, width: 1)), cat(_inmuxdec_63_32_62[31..1], lit(0, width: 1)))
    _inmuxdec_95_64_63 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(0, width: 32)), lit(0x80000000, width: 32), lit(0, width: 32))
    _inmuxdec_95_64_64 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(1, width: 32)), cat(_inmuxdec_95_64_63[31], lit(1, width: 1), _inmuxdec_95_64_63[29..0]), cat(_inmuxdec_95_64_63[31], lit(0, width: 1), _inmuxdec_95_64_63[29..0]))
    _inmuxdec_95_64_65 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(2, width: 32)), cat(_inmuxdec_95_64_64[31..30], lit(1, width: 1), _inmuxdec_95_64_64[28..0]), cat(_inmuxdec_95_64_64[31..30], lit(0, width: 1), _inmuxdec_95_64_64[28..0]))
    _inmuxdec_95_64_66 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(3, width: 32)), cat(_inmuxdec_95_64_65[31..29], lit(1, width: 1), _inmuxdec_95_64_65[27..0]), cat(_inmuxdec_95_64_65[31..29], lit(0, width: 1), _inmuxdec_95_64_65[27..0]))
    _inmuxdec_95_64_67 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(4, width: 32)), cat(_inmuxdec_95_64_66[31..28], lit(1, width: 1), _inmuxdec_95_64_66[26..0]), cat(_inmuxdec_95_64_66[31..28], lit(0, width: 1), _inmuxdec_95_64_66[26..0]))
    _inmuxdec_95_64_68 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(5, width: 32)), cat(_inmuxdec_95_64_67[31..27], lit(1, width: 1), _inmuxdec_95_64_67[25..0]), cat(_inmuxdec_95_64_67[31..27], lit(0, width: 1), _inmuxdec_95_64_67[25..0]))
    _inmuxdec_95_64_69 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(6, width: 32)), cat(_inmuxdec_95_64_68[31..26], lit(1, width: 1), _inmuxdec_95_64_68[24..0]), cat(_inmuxdec_95_64_68[31..26], lit(0, width: 1), _inmuxdec_95_64_68[24..0]))
    _inmuxdec_95_64_70 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(7, width: 32)), cat(_inmuxdec_95_64_69[31..25], lit(1, width: 1), _inmuxdec_95_64_69[23..0]), cat(_inmuxdec_95_64_69[31..25], lit(0, width: 1), _inmuxdec_95_64_69[23..0]))
    _inmuxdec_95_64_71 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(8, width: 32)), cat(_inmuxdec_95_64_70[31..24], lit(1, width: 1), _inmuxdec_95_64_70[22..0]), cat(_inmuxdec_95_64_70[31..24], lit(0, width: 1), _inmuxdec_95_64_70[22..0]))
    _inmuxdec_95_64_72 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(9, width: 32)), cat(_inmuxdec_95_64_71[31..23], lit(1, width: 1), _inmuxdec_95_64_71[21..0]), cat(_inmuxdec_95_64_71[31..23], lit(0, width: 1), _inmuxdec_95_64_71[21..0]))
    _inmuxdec_95_64_73 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(10, width: 32)), cat(_inmuxdec_95_64_72[31..22], lit(1, width: 1), _inmuxdec_95_64_72[20..0]), cat(_inmuxdec_95_64_72[31..22], lit(0, width: 1), _inmuxdec_95_64_72[20..0]))
    _inmuxdec_95_64_74 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(11, width: 32)), cat(_inmuxdec_95_64_73[31..21], lit(1, width: 1), _inmuxdec_95_64_73[19..0]), cat(_inmuxdec_95_64_73[31..21], lit(0, width: 1), _inmuxdec_95_64_73[19..0]))
    _inmuxdec_95_64_75 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(12, width: 32)), cat(_inmuxdec_95_64_74[31..20], lit(1, width: 1), _inmuxdec_95_64_74[18..0]), cat(_inmuxdec_95_64_74[31..20], lit(0, width: 1), _inmuxdec_95_64_74[18..0]))
    _inmuxdec_95_64_76 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(13, width: 32)), cat(_inmuxdec_95_64_75[31..19], lit(1, width: 1), _inmuxdec_95_64_75[17..0]), cat(_inmuxdec_95_64_75[31..19], lit(0, width: 1), _inmuxdec_95_64_75[17..0]))
    _inmuxdec_95_64_77 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(14, width: 32)), cat(_inmuxdec_95_64_76[31..18], lit(1, width: 1), _inmuxdec_95_64_76[16..0]), cat(_inmuxdec_95_64_76[31..18], lit(0, width: 1), _inmuxdec_95_64_76[16..0]))
    _inmuxdec_95_64_78 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(15, width: 32)), cat(_inmuxdec_95_64_77[31..17], lit(1, width: 1), _inmuxdec_95_64_77[15..0]), cat(_inmuxdec_95_64_77[31..17], lit(0, width: 1), _inmuxdec_95_64_77[15..0]))
    _inmuxdec_95_64_79 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(16, width: 32)), cat(_inmuxdec_95_64_78[31..16], lit(1, width: 1), _inmuxdec_95_64_78[14..0]), cat(_inmuxdec_95_64_78[31..16], lit(0, width: 1), _inmuxdec_95_64_78[14..0]))
    _inmuxdec_95_64_80 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(17, width: 32)), cat(_inmuxdec_95_64_79[31..15], lit(1, width: 1), _inmuxdec_95_64_79[13..0]), cat(_inmuxdec_95_64_79[31..15], lit(0, width: 1), _inmuxdec_95_64_79[13..0]))
    _inmuxdec_95_64_81 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(18, width: 32)), cat(_inmuxdec_95_64_80[31..14], lit(1, width: 1), _inmuxdec_95_64_80[12..0]), cat(_inmuxdec_95_64_80[31..14], lit(0, width: 1), _inmuxdec_95_64_80[12..0]))
    _inmuxdec_95_64_82 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(19, width: 32)), cat(_inmuxdec_95_64_81[31..13], lit(1, width: 1), _inmuxdec_95_64_81[11..0]), cat(_inmuxdec_95_64_81[31..13], lit(0, width: 1), _inmuxdec_95_64_81[11..0]))
    _inmuxdec_95_64_83 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(20, width: 32)), cat(_inmuxdec_95_64_82[31..12], lit(1, width: 1), _inmuxdec_95_64_82[10..0]), cat(_inmuxdec_95_64_82[31..12], lit(0, width: 1), _inmuxdec_95_64_82[10..0]))
    _inmuxdec_95_64_84 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(21, width: 32)), cat(_inmuxdec_95_64_83[31..11], lit(1, width: 1), _inmuxdec_95_64_83[9..0]), cat(_inmuxdec_95_64_83[31..11], lit(0, width: 1), _inmuxdec_95_64_83[9..0]))
    _inmuxdec_95_64_85 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(22, width: 32)), cat(_inmuxdec_95_64_84[31..10], lit(1, width: 1), _inmuxdec_95_64_84[8..0]), cat(_inmuxdec_95_64_84[31..10], lit(0, width: 1), _inmuxdec_95_64_84[8..0]))
    _inmuxdec_95_64_86 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(23, width: 32)), cat(_inmuxdec_95_64_85[31..9], lit(1, width: 1), _inmuxdec_95_64_85[7..0]), cat(_inmuxdec_95_64_85[31..9], lit(0, width: 1), _inmuxdec_95_64_85[7..0]))
    _inmuxdec_95_64_87 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(24, width: 32)), cat(_inmuxdec_95_64_86[31..8], lit(1, width: 1), _inmuxdec_95_64_86[6..0]), cat(_inmuxdec_95_64_86[31..8], lit(0, width: 1), _inmuxdec_95_64_86[6..0]))
    _inmuxdec_95_64_88 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(25, width: 32)), cat(_inmuxdec_95_64_87[31..7], lit(1, width: 1), _inmuxdec_95_64_87[5..0]), cat(_inmuxdec_95_64_87[31..7], lit(0, width: 1), _inmuxdec_95_64_87[5..0]))
    _inmuxdec_95_64_89 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(26, width: 32)), cat(_inmuxdec_95_64_88[31..6], lit(1, width: 1), _inmuxdec_95_64_88[4..0]), cat(_inmuxdec_95_64_88[31..6], lit(0, width: 1), _inmuxdec_95_64_88[4..0]))
    _inmuxdec_95_64_90 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(27, width: 32)), cat(_inmuxdec_95_64_89[31..5], lit(1, width: 1), _inmuxdec_95_64_89[3..0]), cat(_inmuxdec_95_64_89[31..5], lit(0, width: 1), _inmuxdec_95_64_89[3..0]))
    _inmuxdec_95_64_91 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(28, width: 32)), cat(_inmuxdec_95_64_90[31..4], lit(1, width: 1), _inmuxdec_95_64_90[2..0]), cat(_inmuxdec_95_64_90[31..4], lit(0, width: 1), _inmuxdec_95_64_90[2..0]))
    _inmuxdec_95_64_92 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(29, width: 32)), cat(_inmuxdec_95_64_91[31..3], lit(1, width: 1), _inmuxdec_95_64_91[1..0]), cat(_inmuxdec_95_64_91[31..3], lit(0, width: 1), _inmuxdec_95_64_91[1..0]))
    _inmuxdec_95_64_93 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(30, width: 32)), cat(_inmuxdec_95_64_92[31..2], lit(1, width: 1), _inmuxdec_95_64_92[0]), cat(_inmuxdec_95_64_92[31..2], lit(0, width: 1), _inmuxdec_95_64_92[0]))
    inMuxDec_95_64 <= mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(31, width: 32)), cat(_inmuxdec_95_64_93[31..1], lit(1, width: 1)), cat(_inmuxdec_95_64_93[31..1], lit(0, width: 1)))
    _inmuxdec_127_96_94 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(0, width: 32)), lit(0x80000000, width: 32), lit(0, width: 32))
    _inmuxdec_127_96_95 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(1, width: 32)), cat(_inmuxdec_127_96_94[31], lit(1, width: 1), _inmuxdec_127_96_94[29..0]), cat(_inmuxdec_127_96_94[31], lit(0, width: 1), _inmuxdec_127_96_94[29..0]))
    _inmuxdec_127_96_96 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(2, width: 32)), cat(_inmuxdec_127_96_95[31..30], lit(1, width: 1), _inmuxdec_127_96_95[28..0]), cat(_inmuxdec_127_96_95[31..30], lit(0, width: 1), _inmuxdec_127_96_95[28..0]))
    _inmuxdec_127_96_97 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(3, width: 32)), cat(_inmuxdec_127_96_96[31..29], lit(1, width: 1), _inmuxdec_127_96_96[27..0]), cat(_inmuxdec_127_96_96[31..29], lit(0, width: 1), _inmuxdec_127_96_96[27..0]))
    _inmuxdec_127_96_98 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(4, width: 32)), cat(_inmuxdec_127_96_97[31..28], lit(1, width: 1), _inmuxdec_127_96_97[26..0]), cat(_inmuxdec_127_96_97[31..28], lit(0, width: 1), _inmuxdec_127_96_97[26..0]))
    _inmuxdec_127_96_99 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(5, width: 32)), cat(_inmuxdec_127_96_98[31..27], lit(1, width: 1), _inmuxdec_127_96_98[25..0]), cat(_inmuxdec_127_96_98[31..27], lit(0, width: 1), _inmuxdec_127_96_98[25..0]))
    _inmuxdec_127_96_100 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(6, width: 32)), cat(_inmuxdec_127_96_99[31..26], lit(1, width: 1), _inmuxdec_127_96_99[24..0]), cat(_inmuxdec_127_96_99[31..26], lit(0, width: 1), _inmuxdec_127_96_99[24..0]))
    _inmuxdec_127_96_101 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(7, width: 32)), cat(_inmuxdec_127_96_100[31..25], lit(1, width: 1), _inmuxdec_127_96_100[23..0]), cat(_inmuxdec_127_96_100[31..25], lit(0, width: 1), _inmuxdec_127_96_100[23..0]))
    _inmuxdec_127_96_102 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(8, width: 32)), cat(_inmuxdec_127_96_101[31..24], lit(1, width: 1), _inmuxdec_127_96_101[22..0]), cat(_inmuxdec_127_96_101[31..24], lit(0, width: 1), _inmuxdec_127_96_101[22..0]))
    _inmuxdec_127_96_103 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(9, width: 32)), cat(_inmuxdec_127_96_102[31..23], lit(1, width: 1), _inmuxdec_127_96_102[21..0]), cat(_inmuxdec_127_96_102[31..23], lit(0, width: 1), _inmuxdec_127_96_102[21..0]))
    _inmuxdec_127_96_104 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(10, width: 32)), cat(_inmuxdec_127_96_103[31..22], lit(1, width: 1), _inmuxdec_127_96_103[20..0]), cat(_inmuxdec_127_96_103[31..22], lit(0, width: 1), _inmuxdec_127_96_103[20..0]))
    _inmuxdec_127_96_105 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(11, width: 32)), cat(_inmuxdec_127_96_104[31..21], lit(1, width: 1), _inmuxdec_127_96_104[19..0]), cat(_inmuxdec_127_96_104[31..21], lit(0, width: 1), _inmuxdec_127_96_104[19..0]))
    _inmuxdec_127_96_106 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(12, width: 32)), cat(_inmuxdec_127_96_105[31..20], lit(1, width: 1), _inmuxdec_127_96_105[18..0]), cat(_inmuxdec_127_96_105[31..20], lit(0, width: 1), _inmuxdec_127_96_105[18..0]))
    _inmuxdec_127_96_107 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(13, width: 32)), cat(_inmuxdec_127_96_106[31..19], lit(1, width: 1), _inmuxdec_127_96_106[17..0]), cat(_inmuxdec_127_96_106[31..19], lit(0, width: 1), _inmuxdec_127_96_106[17..0]))
    _inmuxdec_127_96_108 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(14, width: 32)), cat(_inmuxdec_127_96_107[31..18], lit(1, width: 1), _inmuxdec_127_96_107[16..0]), cat(_inmuxdec_127_96_107[31..18], lit(0, width: 1), _inmuxdec_127_96_107[16..0]))
    _inmuxdec_127_96_109 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(15, width: 32)), cat(_inmuxdec_127_96_108[31..17], lit(1, width: 1), _inmuxdec_127_96_108[15..0]), cat(_inmuxdec_127_96_108[31..17], lit(0, width: 1), _inmuxdec_127_96_108[15..0]))
    _inmuxdec_127_96_110 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(16, width: 32)), cat(_inmuxdec_127_96_109[31..16], lit(1, width: 1), _inmuxdec_127_96_109[14..0]), cat(_inmuxdec_127_96_109[31..16], lit(0, width: 1), _inmuxdec_127_96_109[14..0]))
    _inmuxdec_127_96_111 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(17, width: 32)), cat(_inmuxdec_127_96_110[31..15], lit(1, width: 1), _inmuxdec_127_96_110[13..0]), cat(_inmuxdec_127_96_110[31..15], lit(0, width: 1), _inmuxdec_127_96_110[13..0]))
    _inmuxdec_127_96_112 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(18, width: 32)), cat(_inmuxdec_127_96_111[31..14], lit(1, width: 1), _inmuxdec_127_96_111[12..0]), cat(_inmuxdec_127_96_111[31..14], lit(0, width: 1), _inmuxdec_127_96_111[12..0]))
    _inmuxdec_127_96_113 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(19, width: 32)), cat(_inmuxdec_127_96_112[31..13], lit(1, width: 1), _inmuxdec_127_96_112[11..0]), cat(_inmuxdec_127_96_112[31..13], lit(0, width: 1), _inmuxdec_127_96_112[11..0]))
    _inmuxdec_127_96_114 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(20, width: 32)), cat(_inmuxdec_127_96_113[31..12], lit(1, width: 1), _inmuxdec_127_96_113[10..0]), cat(_inmuxdec_127_96_113[31..12], lit(0, width: 1), _inmuxdec_127_96_113[10..0]))
    _inmuxdec_127_96_115 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(21, width: 32)), cat(_inmuxdec_127_96_114[31..11], lit(1, width: 1), _inmuxdec_127_96_114[9..0]), cat(_inmuxdec_127_96_114[31..11], lit(0, width: 1), _inmuxdec_127_96_114[9..0]))
    _inmuxdec_127_96_116 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(22, width: 32)), cat(_inmuxdec_127_96_115[31..10], lit(1, width: 1), _inmuxdec_127_96_115[8..0]), cat(_inmuxdec_127_96_115[31..10], lit(0, width: 1), _inmuxdec_127_96_115[8..0]))
    _inmuxdec_127_96_117 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(23, width: 32)), cat(_inmuxdec_127_96_116[31..9], lit(1, width: 1), _inmuxdec_127_96_116[7..0]), cat(_inmuxdec_127_96_116[31..9], lit(0, width: 1), _inmuxdec_127_96_116[7..0]))
    _inmuxdec_127_96_118 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(24, width: 32)), cat(_inmuxdec_127_96_117[31..8], lit(1, width: 1), _inmuxdec_127_96_117[6..0]), cat(_inmuxdec_127_96_117[31..8], lit(0, width: 1), _inmuxdec_127_96_117[6..0]))
    _inmuxdec_127_96_119 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(25, width: 32)), cat(_inmuxdec_127_96_118[31..7], lit(1, width: 1), _inmuxdec_127_96_118[5..0]), cat(_inmuxdec_127_96_118[31..7], lit(0, width: 1), _inmuxdec_127_96_118[5..0]))
    _inmuxdec_127_96_120 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(26, width: 32)), cat(_inmuxdec_127_96_119[31..6], lit(1, width: 1), _inmuxdec_127_96_119[4..0]), cat(_inmuxdec_127_96_119[31..6], lit(0, width: 1), _inmuxdec_127_96_119[4..0]))
    _inmuxdec_127_96_121 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(27, width: 32)), cat(_inmuxdec_127_96_120[31..5], lit(1, width: 1), _inmuxdec_127_96_120[3..0]), cat(_inmuxdec_127_96_120[31..5], lit(0, width: 1), _inmuxdec_127_96_120[3..0]))
    _inmuxdec_127_96_122 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(28, width: 32)), cat(_inmuxdec_127_96_121[31..4], lit(1, width: 1), _inmuxdec_127_96_121[2..0]), cat(_inmuxdec_127_96_121[31..4], lit(0, width: 1), _inmuxdec_127_96_121[2..0]))
    _inmuxdec_127_96_123 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(29, width: 32)), cat(_inmuxdec_127_96_122[31..3], lit(1, width: 1), _inmuxdec_127_96_122[1..0]), cat(_inmuxdec_127_96_122[31..3], lit(0, width: 1), _inmuxdec_127_96_122[1..0]))
    _inmuxdec_127_96_124 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(30, width: 32)), cat(_inmuxdec_127_96_123[31..2], lit(1, width: 1), _inmuxdec_127_96_123[0]), cat(_inmuxdec_127_96_123[31..2], lit(0, width: 1), _inmuxdec_127_96_123[0]))
    inMuxDec_127_96 <= mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(31, width: 32)), cat(_inmuxdec_127_96_124[31..1], lit(1, width: 1)), cat(_inmuxdec_127_96_124[31..1], lit(0, width: 1)))
    inMuxDec <= cat(inMuxDec_127_96, inMuxDec_95_64, inMuxDec_63_32, inMuxDec_31_0)
    _inmuxout_0_0_125 = mux((cat(lit(0, width: 27), select_bits[4..0]) == lit(31, width: 32)), cat(_inmuxdec_31_0_31[31..1], lit(1, width: 1)), cat(_inmuxdec_31_0_31[31..1], lit(0, width: 1)))
    inMuxOut_0_0 <= (_inmuxout_0_0_125[0] & unit_events_in[0])
    inMuxOut_1_1 <= (_inmuxout_0_0_125[1] & unit_events_in[1])
    inMuxOut_2_2 <= (_inmuxout_0_0_125[2] & unit_events_in[2])
    inMuxOut_3_3 <= (_inmuxout_0_0_125[3] & unit_events_in[3])
    inMuxOut_4_4 <= (_inmuxout_0_0_125[4] & unit_events_in[4])
    inMuxOut_5_5 <= (_inmuxout_0_0_125[5] & unit_events_in[5])
    inMuxOut_6_6 <= (_inmuxout_0_0_125[6] & unit_events_in[6])
    inMuxOut_7_7 <= (_inmuxout_0_0_125[7] & unit_events_in[7])
    inMuxOut_8_8 <= (_inmuxout_0_0_125[8] & unit_events_in[8])
    inMuxOut_9_9 <= (_inmuxout_0_0_125[9] & unit_events_in[9])
    inMuxOut_10_10 <= (_inmuxout_0_0_125[10] & unit_events_in[10])
    inMuxOut_11_11 <= (_inmuxout_0_0_125[11] & unit_events_in[11])
    inMuxOut_12_12 <= (_inmuxout_0_0_125[12] & unit_events_in[12])
    inMuxOut_13_13 <= (_inmuxout_0_0_125[13] & unit_events_in[13])
    inMuxOut_14_14 <= (_inmuxout_0_0_125[14] & unit_events_in[14])
    inMuxOut_15_15 <= (_inmuxout_0_0_125[15] & unit_events_in[15])
    inMuxOut_16_16 <= (_inmuxout_0_0_125[16] & unit_events_in[16])
    inMuxOut_17_17 <= (_inmuxout_0_0_125[17] & unit_events_in[17])
    inMuxOut_18_18 <= (_inmuxout_0_0_125[18] & unit_events_in[18])
    inMuxOut_19_19 <= (_inmuxout_0_0_125[19] & unit_events_in[19])
    inMuxOut_20_20 <= (_inmuxout_0_0_125[20] & unit_events_in[20])
    inMuxOut_21_21 <= (_inmuxout_0_0_125[21] & unit_events_in[21])
    inMuxOut_22_22 <= (_inmuxout_0_0_125[22] & unit_events_in[22])
    inMuxOut_23_23 <= (_inmuxout_0_0_125[23] & unit_events_in[23])
    inMuxOut_24_24 <= (_inmuxout_0_0_125[24] & unit_events_in[24])
    inMuxOut_25_25 <= (_inmuxout_0_0_125[25] & unit_events_in[25])
    inMuxOut_26_26 <= (_inmuxout_0_0_125[26] & unit_events_in[26])
    inMuxOut_27_27 <= (_inmuxout_0_0_125[27] & unit_events_in[27])
    inMuxOut_28_28 <= (_inmuxout_0_0_125[28] & unit_events_in[28])
    inMuxOut_29_29 <= (_inmuxout_0_0_125[29] & unit_events_in[29])
    inMuxOut_30_30 <= (_inmuxout_0_0_125[30] & unit_events_in[30])
    inMuxOut_31_31 <= (_inmuxout_0_0_125[31] & event_bus_in[0])
    _inmuxout_32_32_126 = mux((cat(lit(0, width: 27), select_bits[9..5]) == lit(31, width: 32)), cat(_inmuxdec_63_32_62[31..1], lit(1, width: 1)), cat(_inmuxdec_63_32_62[31..1], lit(0, width: 1)))
    inMuxOut_32_32 <= (_inmuxout_32_32_126[0] & unit_events_in[0])
    inMuxOut_33_33 <= (_inmuxout_32_32_126[1] & unit_events_in[1])
    inMuxOut_34_34 <= (_inmuxout_32_32_126[2] & unit_events_in[2])
    inMuxOut_35_35 <= (_inmuxout_32_32_126[3] & unit_events_in[3])
    inMuxOut_36_36 <= (_inmuxout_32_32_126[4] & unit_events_in[4])
    inMuxOut_37_37 <= (_inmuxout_32_32_126[5] & unit_events_in[5])
    inMuxOut_38_38 <= (_inmuxout_32_32_126[6] & unit_events_in[6])
    inMuxOut_39_39 <= (_inmuxout_32_32_126[7] & unit_events_in[7])
    inMuxOut_40_40 <= (_inmuxout_32_32_126[8] & unit_events_in[8])
    inMuxOut_41_41 <= (_inmuxout_32_32_126[9] & unit_events_in[9])
    inMuxOut_42_42 <= (_inmuxout_32_32_126[10] & unit_events_in[10])
    inMuxOut_43_43 <= (_inmuxout_32_32_126[11] & unit_events_in[11])
    inMuxOut_44_44 <= (_inmuxout_32_32_126[12] & unit_events_in[12])
    inMuxOut_45_45 <= (_inmuxout_32_32_126[13] & unit_events_in[13])
    inMuxOut_46_46 <= (_inmuxout_32_32_126[14] & unit_events_in[14])
    inMuxOut_47_47 <= (_inmuxout_32_32_126[15] & unit_events_in[15])
    inMuxOut_48_48 <= (_inmuxout_32_32_126[16] & unit_events_in[16])
    inMuxOut_49_49 <= (_inmuxout_32_32_126[17] & unit_events_in[17])
    inMuxOut_50_50 <= (_inmuxout_32_32_126[18] & unit_events_in[18])
    inMuxOut_51_51 <= (_inmuxout_32_32_126[19] & unit_events_in[19])
    inMuxOut_52_52 <= (_inmuxout_32_32_126[20] & unit_events_in[20])
    inMuxOut_53_53 <= (_inmuxout_32_32_126[21] & unit_events_in[21])
    inMuxOut_54_54 <= (_inmuxout_32_32_126[22] & unit_events_in[22])
    inMuxOut_55_55 <= (_inmuxout_32_32_126[23] & unit_events_in[23])
    inMuxOut_56_56 <= (_inmuxout_32_32_126[24] & unit_events_in[24])
    inMuxOut_57_57 <= (_inmuxout_32_32_126[25] & unit_events_in[25])
    inMuxOut_58_58 <= (_inmuxout_32_32_126[26] & unit_events_in[26])
    inMuxOut_59_59 <= (_inmuxout_32_32_126[27] & unit_events_in[27])
    inMuxOut_60_60 <= (_inmuxout_32_32_126[28] & unit_events_in[28])
    inMuxOut_61_61 <= (_inmuxout_32_32_126[29] & unit_events_in[29])
    inMuxOut_62_62 <= (_inmuxout_32_32_126[30] & unit_events_in[30])
    inMuxOut_63_63 <= (_inmuxout_32_32_126[31] & event_bus_in[1])
    _inmuxout_64_64_127 = mux((cat(lit(0, width: 27), select_bits[14..10]) == lit(31, width: 32)), cat(_inmuxdec_95_64_93[31..1], lit(1, width: 1)), cat(_inmuxdec_95_64_93[31..1], lit(0, width: 1)))
    inMuxOut_64_64 <= (_inmuxout_64_64_127[0] & unit_events_in[0])
    inMuxOut_65_65 <= (_inmuxout_64_64_127[1] & unit_events_in[1])
    inMuxOut_66_66 <= (_inmuxout_64_64_127[2] & unit_events_in[2])
    inMuxOut_67_67 <= (_inmuxout_64_64_127[3] & unit_events_in[3])
    inMuxOut_68_68 <= (_inmuxout_64_64_127[4] & unit_events_in[4])
    inMuxOut_69_69 <= (_inmuxout_64_64_127[5] & unit_events_in[5])
    inMuxOut_70_70 <= (_inmuxout_64_64_127[6] & unit_events_in[6])
    inMuxOut_71_71 <= (_inmuxout_64_64_127[7] & unit_events_in[7])
    inMuxOut_72_72 <= (_inmuxout_64_64_127[8] & unit_events_in[8])
    inMuxOut_73_73 <= (_inmuxout_64_64_127[9] & unit_events_in[9])
    inMuxOut_74_74 <= (_inmuxout_64_64_127[10] & unit_events_in[10])
    inMuxOut_75_75 <= (_inmuxout_64_64_127[11] & unit_events_in[11])
    inMuxOut_76_76 <= (_inmuxout_64_64_127[12] & unit_events_in[12])
    inMuxOut_77_77 <= (_inmuxout_64_64_127[13] & unit_events_in[13])
    inMuxOut_78_78 <= (_inmuxout_64_64_127[14] & unit_events_in[14])
    inMuxOut_79_79 <= (_inmuxout_64_64_127[15] & unit_events_in[15])
    inMuxOut_80_80 <= (_inmuxout_64_64_127[16] & unit_events_in[16])
    inMuxOut_81_81 <= (_inmuxout_64_64_127[17] & unit_events_in[17])
    inMuxOut_82_82 <= (_inmuxout_64_64_127[18] & unit_events_in[18])
    inMuxOut_83_83 <= (_inmuxout_64_64_127[19] & unit_events_in[19])
    inMuxOut_84_84 <= (_inmuxout_64_64_127[20] & unit_events_in[20])
    inMuxOut_85_85 <= (_inmuxout_64_64_127[21] & unit_events_in[21])
    inMuxOut_86_86 <= (_inmuxout_64_64_127[22] & unit_events_in[22])
    inMuxOut_87_87 <= (_inmuxout_64_64_127[23] & unit_events_in[23])
    inMuxOut_88_88 <= (_inmuxout_64_64_127[24] & unit_events_in[24])
    inMuxOut_89_89 <= (_inmuxout_64_64_127[25] & unit_events_in[25])
    inMuxOut_90_90 <= (_inmuxout_64_64_127[26] & unit_events_in[26])
    inMuxOut_91_91 <= (_inmuxout_64_64_127[27] & unit_events_in[27])
    inMuxOut_92_92 <= (_inmuxout_64_64_127[28] & unit_events_in[28])
    inMuxOut_93_93 <= (_inmuxout_64_64_127[29] & unit_events_in[29])
    inMuxOut_94_94 <= (_inmuxout_64_64_127[30] & unit_events_in[30])
    inMuxOut_95_95 <= (_inmuxout_64_64_127[31] & event_bus_in[2])
    _inmuxout_96_96_128 = mux((cat(lit(0, width: 27), select_bits[19..15]) == lit(31, width: 32)), cat(_inmuxdec_127_96_124[31..1], lit(1, width: 1)), cat(_inmuxdec_127_96_124[31..1], lit(0, width: 1)))
    inMuxOut_96_96 <= (_inmuxout_96_96_128[0] & unit_events_in[0])
    inMuxOut_97_97 <= (_inmuxout_96_96_128[1] & unit_events_in[1])
    inMuxOut_98_98 <= (_inmuxout_96_96_128[2] & unit_events_in[2])
    inMuxOut_99_99 <= (_inmuxout_96_96_128[3] & unit_events_in[3])
    inMuxOut_100_100 <= (_inmuxout_96_96_128[4] & unit_events_in[4])
    inMuxOut_101_101 <= (_inmuxout_96_96_128[5] & unit_events_in[5])
    inMuxOut_102_102 <= (_inmuxout_96_96_128[6] & unit_events_in[6])
    inMuxOut_103_103 <= (_inmuxout_96_96_128[7] & unit_events_in[7])
    inMuxOut_104_104 <= (_inmuxout_96_96_128[8] & unit_events_in[8])
    inMuxOut_105_105 <= (_inmuxout_96_96_128[9] & unit_events_in[9])
    inMuxOut_106_106 <= (_inmuxout_96_96_128[10] & unit_events_in[10])
    inMuxOut_107_107 <= (_inmuxout_96_96_128[11] & unit_events_in[11])
    inMuxOut_108_108 <= (_inmuxout_96_96_128[12] & unit_events_in[12])
    inMuxOut_109_109 <= (_inmuxout_96_96_128[13] & unit_events_in[13])
    inMuxOut_110_110 <= (_inmuxout_96_96_128[14] & unit_events_in[14])
    inMuxOut_111_111 <= (_inmuxout_96_96_128[15] & unit_events_in[15])
    inMuxOut_112_112 <= (_inmuxout_96_96_128[16] & unit_events_in[16])
    inMuxOut_113_113 <= (_inmuxout_96_96_128[17] & unit_events_in[17])
    inMuxOut_114_114 <= (_inmuxout_96_96_128[18] & unit_events_in[18])
    inMuxOut_115_115 <= (_inmuxout_96_96_128[19] & unit_events_in[19])
    inMuxOut_116_116 <= (_inmuxout_96_96_128[20] & unit_events_in[20])
    inMuxOut_117_117 <= (_inmuxout_96_96_128[21] & unit_events_in[21])
    inMuxOut_118_118 <= (_inmuxout_96_96_128[22] & unit_events_in[22])
    inMuxOut_119_119 <= (_inmuxout_96_96_128[23] & unit_events_in[23])
    inMuxOut_120_120 <= (_inmuxout_96_96_128[24] & unit_events_in[24])
    inMuxOut_121_121 <= (_inmuxout_96_96_128[25] & unit_events_in[25])
    inMuxOut_122_122 <= (_inmuxout_96_96_128[26] & unit_events_in[26])
    inMuxOut_123_123 <= (_inmuxout_96_96_128[27] & unit_events_in[27])
    inMuxOut_124_124 <= (_inmuxout_96_96_128[28] & unit_events_in[28])
    inMuxOut_125_125 <= (_inmuxout_96_96_128[29] & unit_events_in[29])
    inMuxOut_126_126 <= (_inmuxout_96_96_128[30] & unit_events_in[30])
    inMuxOut_127_127 <= (_inmuxout_96_96_128[31] & event_bus_in[3])
    inMuxOut <= cat(
      inMuxOut_127_127, inMuxOut_126_126, inMuxOut_125_125, inMuxOut_124_124, inMuxOut_123_123,
      inMuxOut_122_122, inMuxOut_121_121, inMuxOut_120_120, inMuxOut_119_119, inMuxOut_118_118,
      inMuxOut_117_117, inMuxOut_116_116, inMuxOut_115_115, inMuxOut_114_114, inMuxOut_113_113,
      inMuxOut_112_112, inMuxOut_111_111, inMuxOut_110_110, inMuxOut_109_109, inMuxOut_108_108,
      inMuxOut_107_107, inMuxOut_106_106, inMuxOut_105_105, inMuxOut_104_104, inMuxOut_103_103,
      inMuxOut_102_102, inMuxOut_101_101, inMuxOut_100_100, inMuxOut_99_99, inMuxOut_98_98,
      inMuxOut_97_97, inMuxOut_96_96, inMuxOut_95_95, inMuxOut_94_94, inMuxOut_93_93, inMuxOut_92_92,
      inMuxOut_91_91, inMuxOut_90_90, inMuxOut_89_89, inMuxOut_88_88, inMuxOut_87_87, inMuxOut_86_86,
      inMuxOut_85_85, inMuxOut_84_84, inMuxOut_83_83, inMuxOut_82_82, inMuxOut_81_81, inMuxOut_80_80,
      inMuxOut_79_79, inMuxOut_78_78, inMuxOut_77_77, inMuxOut_76_76, inMuxOut_75_75, inMuxOut_74_74,
      inMuxOut_73_73, inMuxOut_72_72, inMuxOut_71_71, inMuxOut_70_70, inMuxOut_69_69, inMuxOut_68_68,
      inMuxOut_67_67, inMuxOut_66_66, inMuxOut_65_65, inMuxOut_64_64, inMuxOut_63_63, inMuxOut_62_62,
      inMuxOut_61_61, inMuxOut_60_60, inMuxOut_59_59, inMuxOut_58_58, inMuxOut_57_57, inMuxOut_56_56,
      inMuxOut_55_55, inMuxOut_54_54, inMuxOut_53_53, inMuxOut_52_52, inMuxOut_51_51, inMuxOut_50_50,
      inMuxOut_49_49, inMuxOut_48_48, inMuxOut_47_47, inMuxOut_46_46, inMuxOut_45_45, inMuxOut_44_44,
      inMuxOut_43_43, inMuxOut_42_42, inMuxOut_41_41, inMuxOut_40_40, inMuxOut_39_39, inMuxOut_38_38,
      inMuxOut_37_37, inMuxOut_36_36, inMuxOut_35_35, inMuxOut_34_34, inMuxOut_33_33, inMuxOut_32_32,
      inMuxOut_31_31, inMuxOut_30_30, inMuxOut_29_29, inMuxOut_28_28, inMuxOut_27_27, inMuxOut_26_26,
      inMuxOut_25_25, inMuxOut_24_24, inMuxOut_23_23, inMuxOut_22_22, inMuxOut_21_21, inMuxOut_20_20,
      inMuxOut_19_19, inMuxOut_18_18, inMuxOut_17_17, inMuxOut_16_16, inMuxOut_15_15, inMuxOut_14_14,
      inMuxOut_13_13, inMuxOut_12_12, inMuxOut_11_11, inMuxOut_10_10, inMuxOut_9_9, inMuxOut_8_8,
      inMuxOut_7_7, inMuxOut_6_6, inMuxOut_5_5, inMuxOut_4_4, inMuxOut_3_3, inMuxOut_2_2,
      inMuxOut_1_1, inMuxOut_0_0
    )
    _event_bus_out_0_0_129 = cat(
      inMuxOut_31_31, inMuxOut_30_30, inMuxOut_29_29, inMuxOut_28_28, inMuxOut_27_27, inMuxOut_26_26,
      inMuxOut_25_25, inMuxOut_24_24, inMuxOut_23_23, inMuxOut_22_22, inMuxOut_21_21, inMuxOut_20_20,
      inMuxOut_19_19, inMuxOut_18_18, inMuxOut_17_17, inMuxOut_16_16, inMuxOut_15_15, inMuxOut_14_14,
      inMuxOut_13_13, inMuxOut_12_12, inMuxOut_11_11, inMuxOut_10_10, inMuxOut_9_9, inMuxOut_8_8,
      inMuxOut_7_7, inMuxOut_6_6, inMuxOut_5_5, inMuxOut_4_4, inMuxOut_3_3, inMuxOut_2_2,
      inMuxOut_1_1, inMuxOut_0_0
    )
    event_bus_out_0_0 <= reduce_or(_event_bus_out_0_0_129)
    _event_bus_out_1_1_130 = cat(
      inMuxOut_63_63, inMuxOut_62_62, inMuxOut_61_61, inMuxOut_60_60, inMuxOut_59_59, inMuxOut_58_58,
      inMuxOut_57_57, inMuxOut_56_56, inMuxOut_55_55, inMuxOut_54_54, inMuxOut_53_53, inMuxOut_52_52,
      inMuxOut_51_51, inMuxOut_50_50, inMuxOut_49_49, inMuxOut_48_48, inMuxOut_47_47, inMuxOut_46_46,
      inMuxOut_45_45, inMuxOut_44_44, inMuxOut_43_43, inMuxOut_42_42, inMuxOut_41_41, inMuxOut_40_40,
      inMuxOut_39_39, inMuxOut_38_38, inMuxOut_37_37, inMuxOut_36_36, inMuxOut_35_35, inMuxOut_34_34,
      inMuxOut_33_33, inMuxOut_32_32
    )
    event_bus_out_1_1 <= reduce_or(_event_bus_out_1_1_130)
    _event_bus_out_2_2_131 = cat(
      inMuxOut_95_95, inMuxOut_94_94, inMuxOut_93_93, inMuxOut_92_92, inMuxOut_91_91, inMuxOut_90_90,
      inMuxOut_89_89, inMuxOut_88_88, inMuxOut_87_87, inMuxOut_86_86, inMuxOut_85_85, inMuxOut_84_84,
      inMuxOut_83_83, inMuxOut_82_82, inMuxOut_81_81, inMuxOut_80_80, inMuxOut_79_79, inMuxOut_78_78,
      inMuxOut_77_77, inMuxOut_76_76, inMuxOut_75_75, inMuxOut_74_74, inMuxOut_73_73, inMuxOut_72_72,
      inMuxOut_71_71, inMuxOut_70_70, inMuxOut_69_69, inMuxOut_68_68, inMuxOut_67_67, inMuxOut_66_66,
      inMuxOut_65_65, inMuxOut_64_64
    )
    event_bus_out_2_2 <= reduce_or(_event_bus_out_2_2_131)
    _event_bus_out_3_3_132 = cat(
      inMuxOut_127_127, inMuxOut_126_126, inMuxOut_125_125, inMuxOut_124_124, inMuxOut_123_123,
      inMuxOut_122_122, inMuxOut_121_121, inMuxOut_120_120, inMuxOut_119_119, inMuxOut_118_118,
      inMuxOut_117_117, inMuxOut_116_116, inMuxOut_115_115, inMuxOut_114_114, inMuxOut_113_113,
      inMuxOut_112_112, inMuxOut_111_111, inMuxOut_110_110, inMuxOut_109_109, inMuxOut_108_108,
      inMuxOut_107_107, inMuxOut_106_106, inMuxOut_105_105, inMuxOut_104_104, inMuxOut_103_103,
      inMuxOut_102_102, inMuxOut_101_101, inMuxOut_100_100, inMuxOut_99_99, inMuxOut_98_98,
      inMuxOut_97_97, inMuxOut_96_96
    )
    event_bus_out_3_3 <= reduce_or(_event_bus_out_3_3_132)
    event_bus_out <= cat(event_bus_out_3_3, event_bus_out_2_2, event_bus_out_1_1, event_bus_out_0_0)
  end
end
