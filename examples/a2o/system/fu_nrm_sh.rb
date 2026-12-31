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

# dev/verilog/work/fu_nrm_sh.v:34 (fixed configuration)
class FuNrmSh < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_nrm_sh"
  end

  input :f_lza_ex5_sh_rgt_en
  input :f_lza_ex5_lza_amt_cp1, width: 6
  input :f_lza_ex5_lza_dcd64_cp1, width: 3
  input :f_lza_ex5_lza_dcd64_cp2, width: 2
  input :f_lza_ex5_lza_dcd64_cp3
  input :f_add_ex5_res, width: 163
  output :ex5_sh2_o, width: 47
  output :ex5_sh4_25
  output :ex5_sh4_54
  output :ex5_shift_extra_cp1
  output :ex5_shift_extra_cp2
  output :ex5_sh5_x_b, width: 54
  output :ex5_sh5_y_b, width: 54

  wire :ex5_sh1_x_b, width: 121
  wire :ex5_sh1_y_b, width: 100
  wire :ex5_sh1_u_b, width: 36
  wire :ex5_sh1_z_b, width: 54
  wire :ex5_sh2_x_b, width: 73
  wire :ex5_sh2_y_b, width: 73
  wire :ex5_sh3_x_b, width: 58
  wire :ex5_sh3_y_b, width: 58
  wire :ex5_sh4_x_b, width: 55
  wire :ex5_sh4_y_b, width: 55
  wire :ex5_sh4_x_00_b
  wire :ex5_sh4_y_00_b
  wire :ex5_shift_extra_cp1_b
  wire :ex5_shift_extra_cp2_b
  wire :ex5_shift_extra_cp3_b
  wire :ex5_shift_extra_cp4_b
  wire :ex5_shift_extra_cp3
  wire :ex5_shift_extra_cp4
  wire :ex5_sh4, width: 55
  wire :ex5_sh3, width: 58
  wire :ex5_sh2, width: 73
  wire :ex5_sh1, width: 121
  wire :ex5_shctl_64, width: 3
  wire :ex5_shctl_64_cp2, width: 2
  wire :ex5_shctl_64_cp3
  wire :ex5_shctl_16, width: 4
  wire :ex5_shctl_04, width: 4
  wire :ex5_shctl_01, width: 4
  wire :ex5_shift_extra_10_cp3
  wire :ex5_shift_extra_20_cp3_b
  wire :ex5_shift_extra_11_cp3
  wire :ex5_shift_extra_21_cp3_b
  wire :ex5_shift_extra_31_cp3
  wire :ex5_shift_extra_10_cp4
  wire :ex5_shift_extra_20_cp4_b
  wire :ex5_shift_extra_11_cp4
  wire :ex5_shift_extra_21_cp4_b
  wire :ex5_shift_extra_31_cp4
  wire :ex5_shift_extra_00_cp3_b
  wire :ex5_shift_extra_00_cp4_b
  wire :ex5_shctl_16_0_0
  wire :ex5_shctl_16_1_1
  wire :ex5_shctl_16_2_2
  wire :ex5_shctl_16_3_3
  wire :ex5_shctl_04_0_0
  wire :ex5_shctl_04_1_1
  wire :ex5_shctl_04_2_2
  wire :ex5_shctl_04_3_3
  wire :ex5_shctl_01_0_0
  wire :ex5_shctl_01_1_1
  wire :ex5_shctl_01_2_2
  wire :ex5_shctl_01_3_3
  wire :ex5_sh1_x_b_0_0
  wire :ex5_sh1_x_b_1_1
  wire :ex5_sh1_x_b_2_2
  wire :ex5_sh1_x_b_3_3
  wire :ex5_sh1_x_b_4_4
  wire :ex5_sh1_x_b_5_5
  wire :ex5_sh1_x_b_6_6
  wire :ex5_sh1_x_b_7_7
  wire :ex5_sh1_x_b_8_8
  wire :ex5_sh1_x_b_9_9
  wire :ex5_sh1_x_b_10_10
  wire :ex5_sh1_x_b_11_11
  wire :ex5_sh1_x_b_12_12
  wire :ex5_sh1_x_b_13_13
  wire :ex5_sh1_x_b_14_14
  wire :ex5_sh1_x_b_15_15
  wire :ex5_sh1_x_b_16_16
  wire :ex5_sh1_x_b_17_17
  wire :ex5_sh1_x_b_18_18
  wire :ex5_sh1_x_b_19_19
  wire :ex5_sh1_x_b_20_20
  wire :ex5_sh1_x_b_21_21
  wire :ex5_sh1_x_b_22_22
  wire :ex5_sh1_x_b_23_23
  wire :ex5_sh1_x_b_24_24
  wire :ex5_sh1_x_b_25_25
  wire :ex5_sh1_x_b_26_26
  wire :ex5_sh1_x_b_27_27
  wire :ex5_sh1_x_b_28_28
  wire :ex5_sh1_x_b_29_29
  wire :ex5_sh1_x_b_30_30
  wire :ex5_sh1_x_b_31_31
  wire :ex5_sh1_x_b_32_32
  wire :ex5_sh1_x_b_33_33
  wire :ex5_sh1_x_b_34_34
  wire :ex5_sh1_x_b_35_35
  wire :ex5_sh1_x_b_36_36
  wire :ex5_sh1_x_b_37_37
  wire :ex5_sh1_x_b_38_38
  wire :ex5_sh1_x_b_39_39
  wire :ex5_sh1_x_b_40_40
  wire :ex5_sh1_x_b_41_41
  wire :ex5_sh1_x_b_42_42
  wire :ex5_sh1_x_b_43_43
  wire :ex5_sh1_x_b_44_44
  wire :ex5_sh1_x_b_45_45
  wire :ex5_sh1_x_b_46_46
  wire :ex5_sh1_x_b_47_47
  wire :ex5_sh1_x_b_48_48
  wire :ex5_sh1_x_b_49_49
  wire :ex5_sh1_x_b_50_50
  wire :ex5_sh1_x_b_51_51
  wire :ex5_sh1_x_b_52_52
  wire :ex5_sh1_x_b_53_53
  wire :ex5_sh1_x_b_54_54
  wire :ex5_sh1_x_b_55_55
  wire :ex5_sh1_x_b_56_56
  wire :ex5_sh1_x_b_57_57
  wire :ex5_sh1_x_b_58_58
  wire :ex5_sh1_x_b_59_59
  wire :ex5_sh1_x_b_60_60
  wire :ex5_sh1_x_b_61_61
  wire :ex5_sh1_x_b_62_62
  wire :ex5_sh1_x_b_63_63
  wire :ex5_sh1_x_b_64_64
  wire :ex5_sh1_x_b_65_65
  wire :ex5_sh1_x_b_66_66
  wire :ex5_sh1_x_b_67_67
  wire :ex5_sh1_x_b_68_68
  wire :ex5_sh1_x_b_69_69
  wire :ex5_sh1_x_b_70_70
  wire :ex5_sh1_x_b_71_71
  wire :ex5_sh1_x_b_72_72
  wire :ex5_sh1_x_b_73_73
  wire :ex5_sh1_x_b_74_74
  wire :ex5_sh1_x_b_75_75
  wire :ex5_sh1_x_b_76_76
  wire :ex5_sh1_x_b_77_77
  wire :ex5_sh1_x_b_78_78
  wire :ex5_sh1_x_b_79_79
  wire :ex5_sh1_x_b_80_80
  wire :ex5_sh1_x_b_81_81
  wire :ex5_sh1_x_b_82_82
  wire :ex5_sh1_x_b_83_83
  wire :ex5_sh1_x_b_84_84
  wire :ex5_sh1_x_b_85_85
  wire :ex5_sh1_x_b_86_86
  wire :ex5_sh1_x_b_87_87
  wire :ex5_sh1_x_b_88_88
  wire :ex5_sh1_x_b_89_89
  wire :ex5_sh1_x_b_90_90
  wire :ex5_sh1_x_b_91_91
  wire :ex5_sh1_x_b_92_92
  wire :ex5_sh1_x_b_93_93
  wire :ex5_sh1_x_b_94_94
  wire :ex5_sh1_x_b_95_95
  wire :ex5_sh1_x_b_96_96
  wire :ex5_sh1_x_b_97_97
  wire :ex5_sh1_x_b_98_98
  wire :ex5_sh1_x_b_99_99
  wire :ex5_sh1_x_b_100_100
  wire :ex5_sh1_x_b_101_101
  wire :ex5_sh1_x_b_102_102
  wire :ex5_sh1_x_b_103_103
  wire :ex5_sh1_x_b_104_104
  wire :ex5_sh1_x_b_105_105
  wire :ex5_sh1_x_b_106_106
  wire :ex5_sh1_x_b_107_107
  wire :ex5_sh1_x_b_108_108
  wire :ex5_sh1_x_b_109_109
  wire :ex5_sh1_x_b_110_110
  wire :ex5_sh1_x_b_111_111
  wire :ex5_sh1_x_b_112_112
  wire :ex5_sh1_x_b_113_113
  wire :ex5_sh1_x_b_114_114
  wire :ex5_sh1_x_b_115_115
  wire :ex5_sh1_x_b_116_116
  wire :ex5_sh1_x_b_117_117
  wire :ex5_sh1_x_b_118_118
  wire :ex5_sh1_x_b_119_119
  wire :ex5_sh1_y_b_0_0
  wire :ex5_sh1_y_b_1_1
  wire :ex5_sh1_y_b_2_2
  wire :ex5_sh1_y_b_3_3
  wire :ex5_sh1_y_b_4_4
  wire :ex5_sh1_y_b_5_5
  wire :ex5_sh1_y_b_6_6
  wire :ex5_sh1_y_b_7_7
  wire :ex5_sh1_y_b_8_8
  wire :ex5_sh1_y_b_9_9
  wire :ex5_sh1_y_b_10_10
  wire :ex5_sh1_y_b_11_11
  wire :ex5_sh1_y_b_12_12
  wire :ex5_sh1_y_b_13_13
  wire :ex5_sh1_y_b_14_14
  wire :ex5_sh1_y_b_15_15
  wire :ex5_sh1_y_b_16_16
  wire :ex5_sh1_y_b_17_17
  wire :ex5_sh1_y_b_18_18
  wire :ex5_sh1_y_b_19_19
  wire :ex5_sh1_y_b_20_20
  wire :ex5_sh1_y_b_21_21
  wire :ex5_sh1_y_b_22_22
  wire :ex5_sh1_y_b_23_23
  wire :ex5_sh1_y_b_24_24
  wire :ex5_sh1_y_b_25_25
  wire :ex5_sh1_y_b_26_26
  wire :ex5_sh1_y_b_27_27
  wire :ex5_sh1_y_b_28_28
  wire :ex5_sh1_y_b_29_29
  wire :ex5_sh1_y_b_30_30
  wire :ex5_sh1_y_b_31_31
  wire :ex5_sh1_y_b_32_32
  wire :ex5_sh1_y_b_33_33
  wire :ex5_sh1_y_b_34_34
  wire :ex5_sh1_y_b_35_35
  wire :ex5_sh1_y_b_36_36
  wire :ex5_sh1_y_b_37_37
  wire :ex5_sh1_y_b_38_38
  wire :ex5_sh1_y_b_39_39
  wire :ex5_sh1_y_b_40_40
  wire :ex5_sh1_y_b_41_41
  wire :ex5_sh1_y_b_42_42
  wire :ex5_sh1_y_b_43_43
  wire :ex5_sh1_y_b_44_44
  wire :ex5_sh1_y_b_45_45
  wire :ex5_sh1_y_b_46_46
  wire :ex5_sh1_y_b_47_47
  wire :ex5_sh1_y_b_48_48
  wire :ex5_sh1_y_b_49_49
  wire :ex5_sh1_y_b_50_50
  wire :ex5_sh1_y_b_51_51
  wire :ex5_sh1_y_b_52_52
  wire :ex5_sh1_y_b_53_53
  wire :ex5_sh1_y_b_54_54
  wire :ex5_sh1_y_b_55_55
  wire :ex5_sh1_y_b_56_56
  wire :ex5_sh1_y_b_57_57
  wire :ex5_sh1_y_b_58_58
  wire :ex5_sh1_y_b_59_59
  wire :ex5_sh1_y_b_60_60
  wire :ex5_sh1_y_b_61_61
  wire :ex5_sh1_y_b_62_62
  wire :ex5_sh1_y_b_63_63
  wire :ex5_sh1_y_b_64_64
  wire :ex5_sh1_y_b_65_65
  wire :ex5_sh1_y_b_66_66
  wire :ex5_sh1_y_b_67_67
  wire :ex5_sh1_y_b_68_68
  wire :ex5_sh1_y_b_69_69
  wire :ex5_sh1_y_b_70_70
  wire :ex5_sh1_y_b_71_71
  wire :ex5_sh1_y_b_72_72
  wire :ex5_sh1_y_b_73_73
  wire :ex5_sh1_y_b_74_74
  wire :ex5_sh1_y_b_75_75
  wire :ex5_sh1_y_b_76_76
  wire :ex5_sh1_y_b_77_77
  wire :ex5_sh1_y_b_78_78
  wire :ex5_sh1_y_b_79_79
  wire :ex5_sh1_y_b_80_80
  wire :ex5_sh1_y_b_81_81
  wire :ex5_sh1_y_b_82_82
  wire :ex5_sh1_y_b_83_83
  wire :ex5_sh1_y_b_84_84
  wire :ex5_sh1_y_b_85_85
  wire :ex5_sh1_y_b_86_86
  wire :ex5_sh1_y_b_87_87
  wire :ex5_sh1_y_b_88_88
  wire :ex5_sh1_y_b_89_89
  wire :ex5_sh1_y_b_90_90
  wire :ex5_sh1_y_b_91_91
  wire :ex5_sh1_y_b_92_92
  wire :ex5_sh1_y_b_93_93
  wire :ex5_sh1_y_b_94_94
  wire :ex5_sh1_y_b_95_95
  wire :ex5_sh1_y_b_96_96
  wire :ex5_sh1_y_b_97_97
  wire :ex5_sh1_y_b_98_98
  wire :ex5_sh1_y_b_99_99
  wire :ex5_sh1_u_b_0_0
  wire :ex5_sh1_u_b_1_1
  wire :ex5_sh1_u_b_2_2
  wire :ex5_sh1_u_b_3_3
  wire :ex5_sh1_u_b_4_4
  wire :ex5_sh1_u_b_5_5
  wire :ex5_sh1_u_b_6_6
  wire :ex5_sh1_u_b_7_7
  wire :ex5_sh1_u_b_8_8
  wire :ex5_sh1_u_b_9_9
  wire :ex5_sh1_u_b_10_10
  wire :ex5_sh1_u_b_11_11
  wire :ex5_sh1_u_b_12_12
  wire :ex5_sh1_u_b_13_13
  wire :ex5_sh1_u_b_14_14
  wire :ex5_sh1_u_b_15_15
  wire :ex5_sh1_u_b_16_16
  wire :ex5_sh1_u_b_17_17
  wire :ex5_sh1_u_b_18_18
  wire :ex5_sh1_u_b_19_19
  wire :ex5_sh1_u_b_20_20
  wire :ex5_sh1_u_b_21_21
  wire :ex5_sh1_u_b_22_22
  wire :ex5_sh1_u_b_23_23
  wire :ex5_sh1_u_b_24_24
  wire :ex5_sh1_u_b_25_25
  wire :ex5_sh1_u_b_26_26
  wire :ex5_sh1_u_b_27_27
  wire :ex5_sh1_u_b_28_28
  wire :ex5_sh1_u_b_29_29
  wire :ex5_sh1_u_b_30_30
  wire :ex5_sh1_u_b_31_31
  wire :ex5_sh1_u_b_32_32
  wire :ex5_sh1_u_b_33_33
  wire :ex5_sh1_u_b_34_34
  wire :ex5_sh1_u_b_35_35
  wire :ex5_sh1_z_b_0_0
  wire :ex5_sh1_z_b_1_1
  wire :ex5_sh1_z_b_2_2
  wire :ex5_sh1_z_b_3_3
  wire :ex5_sh1_z_b_4_4
  wire :ex5_sh1_z_b_5_5
  wire :ex5_sh1_z_b_6_6
  wire :ex5_sh1_z_b_7_7
  wire :ex5_sh1_z_b_8_8
  wire :ex5_sh1_z_b_9_9
  wire :ex5_sh1_z_b_10_10
  wire :ex5_sh1_z_b_11_11
  wire :ex5_sh1_z_b_12_12
  wire :ex5_sh1_z_b_13_13
  wire :ex5_sh1_z_b_14_14
  wire :ex5_sh1_z_b_15_15
  wire :ex5_sh1_z_b_16_16
  wire :ex5_sh1_z_b_17_17
  wire :ex5_sh1_z_b_18_18
  wire :ex5_sh1_z_b_19_19
  wire :ex5_sh1_z_b_20_20
  wire :ex5_sh1_z_b_21_21
  wire :ex5_sh1_z_b_22_22
  wire :ex5_sh1_z_b_23_23
  wire :ex5_sh1_z_b_24_24
  wire :ex5_sh1_z_b_25_25
  wire :ex5_sh1_z_b_26_26
  wire :ex5_sh1_z_b_27_27
  wire :ex5_sh1_z_b_28_28
  wire :ex5_sh1_z_b_29_29
  wire :ex5_sh1_z_b_30_30
  wire :ex5_sh1_z_b_31_31
  wire :ex5_sh1_z_b_32_32
  wire :ex5_sh1_z_b_33_33
  wire :ex5_sh1_z_b_34_34
  wire :ex5_sh1_z_b_35_35
  wire :ex5_sh1_z_b_36_36
  wire :ex5_sh1_z_b_37_37
  wire :ex5_sh1_z_b_38_38
  wire :ex5_sh1_z_b_39_39
  wire :ex5_sh1_z_b_40_40
  wire :ex5_sh1_z_b_41_41
  wire :ex5_sh1_z_b_42_42
  wire :ex5_sh1_z_b_43_43
  wire :ex5_sh1_z_b_44_44
  wire :ex5_sh1_z_b_45_45
  wire :ex5_sh1_z_b_46_46
  wire :ex5_sh1_z_b_47_47
  wire :ex5_sh1_z_b_48_48
  wire :ex5_sh1_z_b_49_49
  wire :ex5_sh1_z_b_50_50
  wire :ex5_sh1_z_b_51_51
  wire :ex5_sh1_z_b_52_52
  wire :ex5_sh1_z_b_53_53
  wire :ex5_sh1_0_0
  wire :ex5_sh1_1_1
  wire :ex5_sh1_2_2
  wire :ex5_sh1_3_3
  wire :ex5_sh1_4_4
  wire :ex5_sh1_5_5
  wire :ex5_sh1_6_6
  wire :ex5_sh1_7_7
  wire :ex5_sh1_8_8
  wire :ex5_sh1_9_9
  wire :ex5_sh1_10_10
  wire :ex5_sh1_11_11
  wire :ex5_sh1_12_12
  wire :ex5_sh1_13_13
  wire :ex5_sh1_14_14
  wire :ex5_sh1_15_15
  wire :ex5_sh1_16_16
  wire :ex5_sh1_17_17
  wire :ex5_sh1_18_18
  wire :ex5_sh1_19_19
  wire :ex5_sh1_20_20
  wire :ex5_sh1_21_21
  wire :ex5_sh1_22_22
  wire :ex5_sh1_23_23
  wire :ex5_sh1_24_24
  wire :ex5_sh1_25_25
  wire :ex5_sh1_26_26
  wire :ex5_sh1_27_27
  wire :ex5_sh1_28_28
  wire :ex5_sh1_29_29
  wire :ex5_sh1_30_30
  wire :ex5_sh1_31_31
  wire :ex5_sh1_32_32
  wire :ex5_sh1_33_33
  wire :ex5_sh1_34_34
  wire :ex5_sh1_35_35
  wire :ex5_sh1_36_36
  wire :ex5_sh1_37_37
  wire :ex5_sh1_38_38
  wire :ex5_sh1_39_39
  wire :ex5_sh1_40_40
  wire :ex5_sh1_41_41
  wire :ex5_sh1_42_42
  wire :ex5_sh1_43_43
  wire :ex5_sh1_44_44
  wire :ex5_sh1_45_45
  wire :ex5_sh1_46_46
  wire :ex5_sh1_47_47
  wire :ex5_sh1_48_48
  wire :ex5_sh1_49_49
  wire :ex5_sh1_50_50
  wire :ex5_sh1_51_51
  wire :ex5_sh1_52_52
  wire :ex5_sh1_53_53
  wire :ex5_sh1_54_54
  wire :ex5_sh1_55_55
  wire :ex5_sh1_56_56
  wire :ex5_sh1_57_57
  wire :ex5_sh1_58_58
  wire :ex5_sh1_59_59
  wire :ex5_sh1_60_60
  wire :ex5_sh1_61_61
  wire :ex5_sh1_62_62
  wire :ex5_sh1_63_63
  wire :ex5_sh1_64_64
  wire :ex5_sh1_65_65
  wire :ex5_sh1_66_66
  wire :ex5_sh1_67_67
  wire :ex5_sh1_68_68
  wire :ex5_sh1_69_69
  wire :ex5_sh1_70_70
  wire :ex5_sh1_71_71
  wire :ex5_sh1_72_72
  wire :ex5_sh1_73_73
  wire :ex5_sh1_74_74
  wire :ex5_sh1_75_75
  wire :ex5_sh1_76_76
  wire :ex5_sh1_77_77
  wire :ex5_sh1_78_78
  wire :ex5_sh1_79_79
  wire :ex5_sh1_80_80
  wire :ex5_sh1_81_81
  wire :ex5_sh1_82_82
  wire :ex5_sh1_83_83
  wire :ex5_sh1_84_84
  wire :ex5_sh1_85_85
  wire :ex5_sh1_86_86
  wire :ex5_sh1_87_87
  wire :ex5_sh1_88_88
  wire :ex5_sh1_89_89
  wire :ex5_sh1_90_90
  wire :ex5_sh1_91_91
  wire :ex5_sh1_92_92
  wire :ex5_sh1_93_93
  wire :ex5_sh1_94_94
  wire :ex5_sh1_95_95
  wire :ex5_sh1_96_96
  wire :ex5_sh1_97_97
  wire :ex5_sh1_98_98
  wire :ex5_sh1_99_99
  wire :ex5_sh1_100_100
  wire :ex5_sh1_101_101
  wire :ex5_sh1_102_102
  wire :ex5_sh1_103_103
  wire :ex5_sh1_104_104
  wire :ex5_sh1_105_105
  wire :ex5_sh1_106_106
  wire :ex5_sh1_107_107
  wire :ex5_sh1_108_108
  wire :ex5_sh1_109_109
  wire :ex5_sh1_110_110
  wire :ex5_sh1_111_111
  wire :ex5_sh1_112_112
  wire :ex5_sh1_113_113
  wire :ex5_sh1_114_114
  wire :ex5_sh1_115_115
  wire :ex5_sh1_116_116
  wire :ex5_sh1_117_117
  wire :ex5_sh1_118_118
  wire :ex5_sh1_119_119
  wire :ex5_sh1_120_120
  wire :ex5_sh2_x_b_0_0
  wire :ex5_sh2_x_b_1_1
  wire :ex5_sh2_x_b_2_2
  wire :ex5_sh2_x_b_3_3
  wire :ex5_sh2_x_b_4_4
  wire :ex5_sh2_x_b_5_5
  wire :ex5_sh2_x_b_6_6
  wire :ex5_sh2_x_b_7_7
  wire :ex5_sh2_x_b_8_8
  wire :ex5_sh2_x_b_9_9
  wire :ex5_sh2_x_b_10_10
  wire :ex5_sh2_x_b_11_11
  wire :ex5_sh2_x_b_12_12
  wire :ex5_sh2_x_b_13_13
  wire :ex5_sh2_x_b_14_14
  wire :ex5_sh2_x_b_15_15
  wire :ex5_sh2_x_b_16_16
  wire :ex5_sh2_x_b_17_17
  wire :ex5_sh2_x_b_18_18
  wire :ex5_sh2_x_b_19_19
  wire :ex5_sh2_x_b_20_20
  wire :ex5_sh2_x_b_21_21
  wire :ex5_sh2_x_b_22_22
  wire :ex5_sh2_x_b_23_23
  wire :ex5_sh2_x_b_24_24
  wire :ex5_sh2_x_b_25_25
  wire :ex5_sh2_x_b_26_26
  wire :ex5_sh2_x_b_27_27
  wire :ex5_sh2_x_b_28_28
  wire :ex5_sh2_x_b_29_29
  wire :ex5_sh2_x_b_30_30
  wire :ex5_sh2_x_b_31_31
  wire :ex5_sh2_x_b_32_32
  wire :ex5_sh2_x_b_33_33
  wire :ex5_sh2_x_b_34_34
  wire :ex5_sh2_x_b_35_35
  wire :ex5_sh2_x_b_36_36
  wire :ex5_sh2_x_b_37_37
  wire :ex5_sh2_x_b_38_38
  wire :ex5_sh2_x_b_39_39
  wire :ex5_sh2_x_b_40_40
  wire :ex5_sh2_x_b_41_41
  wire :ex5_sh2_x_b_42_42
  wire :ex5_sh2_x_b_43_43
  wire :ex5_sh2_x_b_44_44
  wire :ex5_sh2_x_b_45_45
  wire :ex5_sh2_x_b_46_46
  wire :ex5_sh2_x_b_47_47
  wire :ex5_sh2_x_b_48_48
  wire :ex5_sh2_x_b_49_49
  wire :ex5_sh2_x_b_50_50
  wire :ex5_sh2_x_b_51_51
  wire :ex5_sh2_x_b_52_52
  wire :ex5_sh2_x_b_53_53
  wire :ex5_sh2_x_b_54_54
  wire :ex5_sh2_x_b_55_55
  wire :ex5_sh2_x_b_56_56
  wire :ex5_sh2_x_b_57_57
  wire :ex5_sh2_x_b_58_58
  wire :ex5_sh2_x_b_59_59
  wire :ex5_sh2_x_b_60_60
  wire :ex5_sh2_x_b_61_61
  wire :ex5_sh2_x_b_62_62
  wire :ex5_sh2_x_b_63_63
  wire :ex5_sh2_x_b_64_64
  wire :ex5_sh2_x_b_65_65
  wire :ex5_sh2_x_b_66_66
  wire :ex5_sh2_x_b_67_67
  wire :ex5_sh2_x_b_68_68
  wire :ex5_sh2_x_b_69_69
  wire :ex5_sh2_x_b_70_70
  wire :ex5_sh2_x_b_71_71
  wire :ex5_sh2_x_b_72_72
  wire :ex5_sh2_y_b_0_0
  wire :ex5_sh2_y_b_1_1
  wire :ex5_sh2_y_b_2_2
  wire :ex5_sh2_y_b_3_3
  wire :ex5_sh2_y_b_4_4
  wire :ex5_sh2_y_b_5_5
  wire :ex5_sh2_y_b_6_6
  wire :ex5_sh2_y_b_7_7
  wire :ex5_sh2_y_b_8_8
  wire :ex5_sh2_y_b_9_9
  wire :ex5_sh2_y_b_10_10
  wire :ex5_sh2_y_b_11_11
  wire :ex5_sh2_y_b_12_12
  wire :ex5_sh2_y_b_13_13
  wire :ex5_sh2_y_b_14_14
  wire :ex5_sh2_y_b_15_15
  wire :ex5_sh2_y_b_16_16
  wire :ex5_sh2_y_b_17_17
  wire :ex5_sh2_y_b_18_18
  wire :ex5_sh2_y_b_19_19
  wire :ex5_sh2_y_b_20_20
  wire :ex5_sh2_y_b_21_21
  wire :ex5_sh2_y_b_22_22
  wire :ex5_sh2_y_b_23_23
  wire :ex5_sh2_y_b_24_24
  wire :ex5_sh2_y_b_25_25
  wire :ex5_sh2_y_b_26_26
  wire :ex5_sh2_y_b_27_27
  wire :ex5_sh2_y_b_28_28
  wire :ex5_sh2_y_b_29_29
  wire :ex5_sh2_y_b_30_30
  wire :ex5_sh2_y_b_31_31
  wire :ex5_sh2_y_b_32_32
  wire :ex5_sh2_y_b_33_33
  wire :ex5_sh2_y_b_34_34
  wire :ex5_sh2_y_b_35_35
  wire :ex5_sh2_y_b_36_36
  wire :ex5_sh2_y_b_37_37
  wire :ex5_sh2_y_b_38_38
  wire :ex5_sh2_y_b_39_39
  wire :ex5_sh2_y_b_40_40
  wire :ex5_sh2_y_b_41_41
  wire :ex5_sh2_y_b_42_42
  wire :ex5_sh2_y_b_43_43
  wire :ex5_sh2_y_b_44_44
  wire :ex5_sh2_y_b_45_45
  wire :ex5_sh2_y_b_46_46
  wire :ex5_sh2_y_b_47_47
  wire :ex5_sh2_y_b_48_48
  wire :ex5_sh2_y_b_49_49
  wire :ex5_sh2_y_b_50_50
  wire :ex5_sh2_y_b_51_51
  wire :ex5_sh2_y_b_52_52
  wire :ex5_sh2_y_b_53_53
  wire :ex5_sh2_y_b_54_54
  wire :ex5_sh2_y_b_55_55
  wire :ex5_sh2_y_b_56_56
  wire :ex5_sh2_y_b_57_57
  wire :ex5_sh2_y_b_58_58
  wire :ex5_sh2_y_b_59_59
  wire :ex5_sh2_y_b_60_60
  wire :ex5_sh2_y_b_61_61
  wire :ex5_sh2_y_b_62_62
  wire :ex5_sh2_y_b_63_63
  wire :ex5_sh2_y_b_64_64
  wire :ex5_sh2_y_b_65_65
  wire :ex5_sh2_y_b_66_66
  wire :ex5_sh2_y_b_67_67
  wire :ex5_sh2_y_b_68_68
  wire :ex5_sh2_y_b_69_69
  wire :ex5_sh2_y_b_70_70
  wire :ex5_sh2_y_b_71_71
  wire :ex5_sh2_y_b_72_72
  wire :ex5_sh2_0_0
  wire :ex5_sh2_1_1
  wire :ex5_sh2_2_2
  wire :ex5_sh2_3_3
  wire :ex5_sh2_4_4
  wire :ex5_sh2_5_5
  wire :ex5_sh2_6_6
  wire :ex5_sh2_7_7
  wire :ex5_sh2_8_8
  wire :ex5_sh2_9_9
  wire :ex5_sh2_10_10
  wire :ex5_sh2_11_11
  wire :ex5_sh2_12_12
  wire :ex5_sh2_13_13
  wire :ex5_sh2_14_14
  wire :ex5_sh2_15_15
  wire :ex5_sh2_16_16
  wire :ex5_sh2_17_17
  wire :ex5_sh2_18_18
  wire :ex5_sh2_19_19
  wire :ex5_sh2_20_20
  wire :ex5_sh2_21_21
  wire :ex5_sh2_22_22
  wire :ex5_sh2_23_23
  wire :ex5_sh2_24_24
  wire :ex5_sh2_25_25
  wire :ex5_sh2_26_26
  wire :ex5_sh2_27_27
  wire :ex5_sh2_28_28
  wire :ex5_sh2_29_29
  wire :ex5_sh2_30_30
  wire :ex5_sh2_31_31
  wire :ex5_sh2_32_32
  wire :ex5_sh2_33_33
  wire :ex5_sh2_34_34
  wire :ex5_sh2_35_35
  wire :ex5_sh2_36_36
  wire :ex5_sh2_37_37
  wire :ex5_sh2_38_38
  wire :ex5_sh2_39_39
  wire :ex5_sh2_40_40
  wire :ex5_sh2_41_41
  wire :ex5_sh2_42_42
  wire :ex5_sh2_43_43
  wire :ex5_sh2_44_44
  wire :ex5_sh2_45_45
  wire :ex5_sh2_46_46
  wire :ex5_sh2_47_47
  wire :ex5_sh2_48_48
  wire :ex5_sh2_49_49
  wire :ex5_sh2_50_50
  wire :ex5_sh2_51_51
  wire :ex5_sh2_52_52
  wire :ex5_sh2_53_53
  wire :ex5_sh2_54_54
  wire :ex5_sh2_55_55
  wire :ex5_sh2_56_56
  wire :ex5_sh2_57_57
  wire :ex5_sh2_58_58
  wire :ex5_sh2_59_59
  wire :ex5_sh2_60_60
  wire :ex5_sh2_61_61
  wire :ex5_sh2_62_62
  wire :ex5_sh2_63_63
  wire :ex5_sh2_64_64
  wire :ex5_sh2_65_65
  wire :ex5_sh2_66_66
  wire :ex5_sh2_67_67
  wire :ex5_sh2_68_68
  wire :ex5_sh2_69_69
  wire :ex5_sh2_70_70
  wire :ex5_sh2_71_71
  wire :ex5_sh2_72_72
  wire :ex5_sh3_x_b_0_0
  wire :ex5_sh3_x_b_1_1
  wire :ex5_sh3_x_b_2_2
  wire :ex5_sh3_x_b_3_3
  wire :ex5_sh3_x_b_4_4
  wire :ex5_sh3_x_b_5_5
  wire :ex5_sh3_x_b_6_6
  wire :ex5_sh3_x_b_7_7
  wire :ex5_sh3_x_b_8_8
  wire :ex5_sh3_x_b_9_9
  wire :ex5_sh3_x_b_10_10
  wire :ex5_sh3_x_b_11_11
  wire :ex5_sh3_x_b_12_12
  wire :ex5_sh3_x_b_13_13
  wire :ex5_sh3_x_b_14_14
  wire :ex5_sh3_x_b_15_15
  wire :ex5_sh3_x_b_16_16
  wire :ex5_sh3_x_b_17_17
  wire :ex5_sh3_x_b_18_18
  wire :ex5_sh3_x_b_19_19
  wire :ex5_sh3_x_b_20_20
  wire :ex5_sh3_x_b_21_21
  wire :ex5_sh3_x_b_22_22
  wire :ex5_sh3_x_b_23_23
  wire :ex5_sh3_x_b_24_24
  wire :ex5_sh3_x_b_25_25
  wire :ex5_sh3_x_b_26_26
  wire :ex5_sh3_x_b_27_27
  wire :ex5_sh3_x_b_28_28
  wire :ex5_sh3_x_b_29_29
  wire :ex5_sh3_x_b_30_30
  wire :ex5_sh3_x_b_31_31
  wire :ex5_sh3_x_b_32_32
  wire :ex5_sh3_x_b_33_33
  wire :ex5_sh3_x_b_34_34
  wire :ex5_sh3_x_b_35_35
  wire :ex5_sh3_x_b_36_36
  wire :ex5_sh3_x_b_37_37
  wire :ex5_sh3_x_b_38_38
  wire :ex5_sh3_x_b_39_39
  wire :ex5_sh3_x_b_40_40
  wire :ex5_sh3_x_b_41_41
  wire :ex5_sh3_x_b_42_42
  wire :ex5_sh3_x_b_43_43
  wire :ex5_sh3_x_b_44_44
  wire :ex5_sh3_x_b_45_45
  wire :ex5_sh3_x_b_46_46
  wire :ex5_sh3_x_b_47_47
  wire :ex5_sh3_x_b_48_48
  wire :ex5_sh3_x_b_49_49
  wire :ex5_sh3_x_b_50_50
  wire :ex5_sh3_x_b_51_51
  wire :ex5_sh3_x_b_52_52
  wire :ex5_sh3_x_b_53_53
  wire :ex5_sh3_x_b_54_54
  wire :ex5_sh3_x_b_55_55
  wire :ex5_sh3_x_b_56_56
  wire :ex5_sh3_x_b_57_57
  wire :ex5_sh3_y_b_0_0
  wire :ex5_sh3_y_b_1_1
  wire :ex5_sh3_y_b_2_2
  wire :ex5_sh3_y_b_3_3
  wire :ex5_sh3_y_b_4_4
  wire :ex5_sh3_y_b_5_5
  wire :ex5_sh3_y_b_6_6
  wire :ex5_sh3_y_b_7_7
  wire :ex5_sh3_y_b_8_8
  wire :ex5_sh3_y_b_9_9
  wire :ex5_sh3_y_b_10_10
  wire :ex5_sh3_y_b_11_11
  wire :ex5_sh3_y_b_12_12
  wire :ex5_sh3_y_b_13_13
  wire :ex5_sh3_y_b_14_14
  wire :ex5_sh3_y_b_15_15
  wire :ex5_sh3_y_b_16_16
  wire :ex5_sh3_y_b_17_17
  wire :ex5_sh3_y_b_18_18
  wire :ex5_sh3_y_b_19_19
  wire :ex5_sh3_y_b_20_20
  wire :ex5_sh3_y_b_21_21
  wire :ex5_sh3_y_b_22_22
  wire :ex5_sh3_y_b_23_23
  wire :ex5_sh3_y_b_24_24
  wire :ex5_sh3_y_b_25_25
  wire :ex5_sh3_y_b_26_26
  wire :ex5_sh3_y_b_27_27
  wire :ex5_sh3_y_b_28_28
  wire :ex5_sh3_y_b_29_29
  wire :ex5_sh3_y_b_30_30
  wire :ex5_sh3_y_b_31_31
  wire :ex5_sh3_y_b_32_32
  wire :ex5_sh3_y_b_33_33
  wire :ex5_sh3_y_b_34_34
  wire :ex5_sh3_y_b_35_35
  wire :ex5_sh3_y_b_36_36
  wire :ex5_sh3_y_b_37_37
  wire :ex5_sh3_y_b_38_38
  wire :ex5_sh3_y_b_39_39
  wire :ex5_sh3_y_b_40_40
  wire :ex5_sh3_y_b_41_41
  wire :ex5_sh3_y_b_42_42
  wire :ex5_sh3_y_b_43_43
  wire :ex5_sh3_y_b_44_44
  wire :ex5_sh3_y_b_45_45
  wire :ex5_sh3_y_b_46_46
  wire :ex5_sh3_y_b_47_47
  wire :ex5_sh3_y_b_48_48
  wire :ex5_sh3_y_b_49_49
  wire :ex5_sh3_y_b_50_50
  wire :ex5_sh3_y_b_51_51
  wire :ex5_sh3_y_b_52_52
  wire :ex5_sh3_y_b_53_53
  wire :ex5_sh3_y_b_54_54
  wire :ex5_sh3_y_b_55_55
  wire :ex5_sh3_y_b_56_56
  wire :ex5_sh3_y_b_57_57
  wire :ex5_sh3_0_0
  wire :ex5_sh3_1_1
  wire :ex5_sh3_2_2
  wire :ex5_sh3_3_3
  wire :ex5_sh3_4_4
  wire :ex5_sh3_5_5
  wire :ex5_sh3_6_6
  wire :ex5_sh3_7_7
  wire :ex5_sh3_8_8
  wire :ex5_sh3_9_9
  wire :ex5_sh3_10_10
  wire :ex5_sh3_11_11
  wire :ex5_sh3_12_12
  wire :ex5_sh3_13_13
  wire :ex5_sh3_14_14
  wire :ex5_sh3_15_15
  wire :ex5_sh3_16_16
  wire :ex5_sh3_17_17
  wire :ex5_sh3_18_18
  wire :ex5_sh3_19_19
  wire :ex5_sh3_20_20
  wire :ex5_sh3_21_21
  wire :ex5_sh3_22_22
  wire :ex5_sh3_23_23
  wire :ex5_sh3_24_24
  wire :ex5_sh3_25_25
  wire :ex5_sh3_26_26
  wire :ex5_sh3_27_27
  wire :ex5_sh3_28_28
  wire :ex5_sh3_29_29
  wire :ex5_sh3_30_30
  wire :ex5_sh3_31_31
  wire :ex5_sh3_32_32
  wire :ex5_sh3_33_33
  wire :ex5_sh3_34_34
  wire :ex5_sh3_35_35
  wire :ex5_sh3_36_36
  wire :ex5_sh3_37_37
  wire :ex5_sh3_38_38
  wire :ex5_sh3_39_39
  wire :ex5_sh3_40_40
  wire :ex5_sh3_41_41
  wire :ex5_sh3_42_42
  wire :ex5_sh3_43_43
  wire :ex5_sh3_44_44
  wire :ex5_sh3_45_45
  wire :ex5_sh3_46_46
  wire :ex5_sh3_47_47
  wire :ex5_sh3_48_48
  wire :ex5_sh3_49_49
  wire :ex5_sh3_50_50
  wire :ex5_sh3_51_51
  wire :ex5_sh3_52_52
  wire :ex5_sh3_53_53
  wire :ex5_sh3_54_54
  wire :ex5_sh3_55_55
  wire :ex5_sh3_56_56
  wire :ex5_sh3_57_57
  wire :ex5_sh4_x_b_0_0
  wire :ex5_sh4_x_b_1_1
  wire :ex5_sh4_x_b_2_2
  wire :ex5_sh4_x_b_3_3
  wire :ex5_sh4_x_b_4_4
  wire :ex5_sh4_x_b_5_5
  wire :ex5_sh4_x_b_6_6
  wire :ex5_sh4_x_b_7_7
  wire :ex5_sh4_x_b_8_8
  wire :ex5_sh4_x_b_9_9
  wire :ex5_sh4_x_b_10_10
  wire :ex5_sh4_x_b_11_11
  wire :ex5_sh4_x_b_12_12
  wire :ex5_sh4_x_b_13_13
  wire :ex5_sh4_x_b_14_14
  wire :ex5_sh4_x_b_15_15
  wire :ex5_sh4_x_b_16_16
  wire :ex5_sh4_x_b_17_17
  wire :ex5_sh4_x_b_18_18
  wire :ex5_sh4_x_b_19_19
  wire :ex5_sh4_x_b_20_20
  wire :ex5_sh4_x_b_21_21
  wire :ex5_sh4_x_b_22_22
  wire :ex5_sh4_x_b_23_23
  wire :ex5_sh4_x_b_24_24
  wire :ex5_sh4_x_b_25_25
  wire :ex5_sh4_x_b_26_26
  wire :ex5_sh4_x_b_27_27
  wire :ex5_sh4_x_b_28_28
  wire :ex5_sh4_x_b_29_29
  wire :ex5_sh4_x_b_30_30
  wire :ex5_sh4_x_b_31_31
  wire :ex5_sh4_x_b_32_32
  wire :ex5_sh4_x_b_33_33
  wire :ex5_sh4_x_b_34_34
  wire :ex5_sh4_x_b_35_35
  wire :ex5_sh4_x_b_36_36
  wire :ex5_sh4_x_b_37_37
  wire :ex5_sh4_x_b_38_38
  wire :ex5_sh4_x_b_39_39
  wire :ex5_sh4_x_b_40_40
  wire :ex5_sh4_x_b_41_41
  wire :ex5_sh4_x_b_42_42
  wire :ex5_sh4_x_b_43_43
  wire :ex5_sh4_x_b_44_44
  wire :ex5_sh4_x_b_45_45
  wire :ex5_sh4_x_b_46_46
  wire :ex5_sh4_x_b_47_47
  wire :ex5_sh4_x_b_48_48
  wire :ex5_sh4_x_b_49_49
  wire :ex5_sh4_x_b_50_50
  wire :ex5_sh4_x_b_51_51
  wire :ex5_sh4_x_b_52_52
  wire :ex5_sh4_x_b_53_53
  wire :ex5_sh4_x_b_54_54
  wire :ex5_sh4_y_b_0_0
  wire :ex5_sh4_y_b_1_1
  wire :ex5_sh4_y_b_2_2
  wire :ex5_sh4_y_b_3_3
  wire :ex5_sh4_y_b_4_4
  wire :ex5_sh4_y_b_5_5
  wire :ex5_sh4_y_b_6_6
  wire :ex5_sh4_y_b_7_7
  wire :ex5_sh4_y_b_8_8
  wire :ex5_sh4_y_b_9_9
  wire :ex5_sh4_y_b_10_10
  wire :ex5_sh4_y_b_11_11
  wire :ex5_sh4_y_b_12_12
  wire :ex5_sh4_y_b_13_13
  wire :ex5_sh4_y_b_14_14
  wire :ex5_sh4_y_b_15_15
  wire :ex5_sh4_y_b_16_16
  wire :ex5_sh4_y_b_17_17
  wire :ex5_sh4_y_b_18_18
  wire :ex5_sh4_y_b_19_19
  wire :ex5_sh4_y_b_20_20
  wire :ex5_sh4_y_b_21_21
  wire :ex5_sh4_y_b_22_22
  wire :ex5_sh4_y_b_23_23
  wire :ex5_sh4_y_b_24_24
  wire :ex5_sh4_y_b_25_25
  wire :ex5_sh4_y_b_26_26
  wire :ex5_sh4_y_b_27_27
  wire :ex5_sh4_y_b_28_28
  wire :ex5_sh4_y_b_29_29
  wire :ex5_sh4_y_b_30_30
  wire :ex5_sh4_y_b_31_31
  wire :ex5_sh4_y_b_32_32
  wire :ex5_sh4_y_b_33_33
  wire :ex5_sh4_y_b_34_34
  wire :ex5_sh4_y_b_35_35
  wire :ex5_sh4_y_b_36_36
  wire :ex5_sh4_y_b_37_37
  wire :ex5_sh4_y_b_38_38
  wire :ex5_sh4_y_b_39_39
  wire :ex5_sh4_y_b_40_40
  wire :ex5_sh4_y_b_41_41
  wire :ex5_sh4_y_b_42_42
  wire :ex5_sh4_y_b_43_43
  wire :ex5_sh4_y_b_44_44
  wire :ex5_sh4_y_b_45_45
  wire :ex5_sh4_y_b_46_46
  wire :ex5_sh4_y_b_47_47
  wire :ex5_sh4_y_b_48_48
  wire :ex5_sh4_y_b_49_49
  wire :ex5_sh4_y_b_50_50
  wire :ex5_sh4_y_b_51_51
  wire :ex5_sh4_y_b_52_52
  wire :ex5_sh4_y_b_53_53
  wire :ex5_sh4_y_b_54_54
  wire :ex5_sh4_0_0
  wire :ex5_sh4_1_1
  wire :ex5_sh4_2_2
  wire :ex5_sh4_3_3
  wire :ex5_sh4_4_4
  wire :ex5_sh4_5_5
  wire :ex5_sh4_6_6
  wire :ex5_sh4_7_7
  wire :ex5_sh4_8_8
  wire :ex5_sh4_9_9
  wire :ex5_sh4_10_10
  wire :ex5_sh4_11_11
  wire :ex5_sh4_12_12
  wire :ex5_sh4_13_13
  wire :ex5_sh4_14_14
  wire :ex5_sh4_15_15
  wire :ex5_sh4_16_16
  wire :ex5_sh4_17_17
  wire :ex5_sh4_18_18
  wire :ex5_sh4_19_19
  wire :ex5_sh4_20_20
  wire :ex5_sh4_21_21
  wire :ex5_sh4_22_22
  wire :ex5_sh4_23_23
  wire :ex5_sh4_24_24
  wire :ex5_sh4_25_25
  wire :ex5_sh4_26_26
  wire :ex5_sh4_27_27
  wire :ex5_sh4_28_28
  wire :ex5_sh4_29_29
  wire :ex5_sh4_30_30
  wire :ex5_sh4_31_31
  wire :ex5_sh4_32_32
  wire :ex5_sh4_33_33
  wire :ex5_sh4_34_34
  wire :ex5_sh4_35_35
  wire :ex5_sh4_36_36
  wire :ex5_sh4_37_37
  wire :ex5_sh4_38_38
  wire :ex5_sh4_39_39
  wire :ex5_sh4_40_40
  wire :ex5_sh4_41_41
  wire :ex5_sh4_42_42
  wire :ex5_sh4_43_43
  wire :ex5_sh4_44_44
  wire :ex5_sh4_45_45
  wire :ex5_sh4_46_46
  wire :ex5_sh4_47_47
  wire :ex5_sh4_48_48
  wire :ex5_sh4_49_49
  wire :ex5_sh4_50_50
  wire :ex5_sh4_51_51
  wire :ex5_sh4_52_52
  wire :ex5_sh4_53_53
  wire :ex5_sh4_54_54
  wire :ex5_sh5_x_b_0_0
  wire :ex5_sh5_x_b_1_1
  wire :ex5_sh5_x_b_2_2
  wire :ex5_sh5_x_b_3_3
  wire :ex5_sh5_x_b_4_4
  wire :ex5_sh5_x_b_5_5
  wire :ex5_sh5_x_b_6_6
  wire :ex5_sh5_x_b_7_7
  wire :ex5_sh5_x_b_8_8
  wire :ex5_sh5_x_b_9_9
  wire :ex5_sh5_x_b_10_10
  wire :ex5_sh5_x_b_11_11
  wire :ex5_sh5_x_b_12_12
  wire :ex5_sh5_x_b_13_13
  wire :ex5_sh5_x_b_14_14
  wire :ex5_sh5_x_b_15_15
  wire :ex5_sh5_x_b_16_16
  wire :ex5_sh5_x_b_17_17
  wire :ex5_sh5_x_b_18_18
  wire :ex5_sh5_x_b_19_19
  wire :ex5_sh5_x_b_20_20
  wire :ex5_sh5_x_b_21_21
  wire :ex5_sh5_x_b_22_22
  wire :ex5_sh5_x_b_23_23
  wire :ex5_sh5_x_b_24_24
  wire :ex5_sh5_x_b_25_25
  wire :ex5_sh5_x_b_26_26
  wire :ex5_sh5_x_b_27_27
  wire :ex5_sh5_x_b_28_28
  wire :ex5_sh5_x_b_29_29
  wire :ex5_sh5_x_b_30_30
  wire :ex5_sh5_x_b_31_31
  wire :ex5_sh5_x_b_32_32
  wire :ex5_sh5_x_b_33_33
  wire :ex5_sh5_x_b_34_34
  wire :ex5_sh5_x_b_35_35
  wire :ex5_sh5_x_b_36_36
  wire :ex5_sh5_x_b_37_37
  wire :ex5_sh5_x_b_38_38
  wire :ex5_sh5_x_b_39_39
  wire :ex5_sh5_x_b_40_40
  wire :ex5_sh5_x_b_41_41
  wire :ex5_sh5_x_b_42_42
  wire :ex5_sh5_x_b_43_43
  wire :ex5_sh5_x_b_44_44
  wire :ex5_sh5_x_b_45_45
  wire :ex5_sh5_x_b_46_46
  wire :ex5_sh5_x_b_47_47
  wire :ex5_sh5_x_b_48_48
  wire :ex5_sh5_x_b_49_49
  wire :ex5_sh5_x_b_50_50
  wire :ex5_sh5_x_b_51_51
  wire :ex5_sh5_x_b_52_52
  wire :ex5_sh5_x_b_53_53
  wire :ex5_sh5_y_b_0_0
  wire :ex5_sh5_y_b_1_1
  wire :ex5_sh5_y_b_2_2
  wire :ex5_sh5_y_b_3_3
  wire :ex5_sh5_y_b_4_4
  wire :ex5_sh5_y_b_5_5
  wire :ex5_sh5_y_b_6_6
  wire :ex5_sh5_y_b_7_7
  wire :ex5_sh5_y_b_8_8
  wire :ex5_sh5_y_b_9_9
  wire :ex5_sh5_y_b_10_10
  wire :ex5_sh5_y_b_11_11
  wire :ex5_sh5_y_b_12_12
  wire :ex5_sh5_y_b_13_13
  wire :ex5_sh5_y_b_14_14
  wire :ex5_sh5_y_b_15_15
  wire :ex5_sh5_y_b_16_16
  wire :ex5_sh5_y_b_17_17
  wire :ex5_sh5_y_b_18_18
  wire :ex5_sh5_y_b_19_19
  wire :ex5_sh5_y_b_20_20
  wire :ex5_sh5_y_b_21_21
  wire :ex5_sh5_y_b_22_22
  wire :ex5_sh5_y_b_23_23
  wire :ex5_sh5_y_b_24_24
  wire :ex5_sh5_y_b_25_25
  wire :ex5_sh5_y_b_26_26
  wire :ex5_sh5_y_b_27_27
  wire :ex5_sh5_y_b_28_28
  wire :ex5_sh5_y_b_29_29
  wire :ex5_sh5_y_b_30_30
  wire :ex5_sh5_y_b_31_31
  wire :ex5_sh5_y_b_32_32
  wire :ex5_sh5_y_b_33_33
  wire :ex5_sh5_y_b_34_34
  wire :ex5_sh5_y_b_35_35
  wire :ex5_sh5_y_b_36_36
  wire :ex5_sh5_y_b_37_37
  wire :ex5_sh5_y_b_38_38
  wire :ex5_sh5_y_b_39_39
  wire :ex5_sh5_y_b_40_40
  wire :ex5_sh5_y_b_41_41
  wire :ex5_sh5_y_b_42_42
  wire :ex5_sh5_y_b_43_43
  wire :ex5_sh5_y_b_44_44
  wire :ex5_sh5_y_b_45_45
  wire :ex5_sh5_y_b_46_46
  wire :ex5_sh5_y_b_47_47
  wire :ex5_sh5_y_b_48_48
  wire :ex5_sh5_y_b_49_49
  wire :ex5_sh5_y_b_50_50
  wire :ex5_sh5_y_b_51_51
  wire :ex5_sh5_y_b_52_52
  wire :ex5_sh5_y_b_53_53

  behavior do
    ex5_shctl_64 <= f_lza_ex5_lza_dcd64_cp1
    ex5_shctl_64_cp2 <= f_lza_ex5_lza_dcd64_cp2
    ex5_shctl_64_cp3 <= f_lza_ex5_lza_dcd64_cp3
    ex5_sh2_o <= cat(
      ex5_sh2_46_46, ex5_sh2_45_45, ex5_sh2_44_44, ex5_sh2_43_43, ex5_sh2_42_42, ex5_sh2_41_41,
      ex5_sh2_40_40, ex5_sh2_39_39, ex5_sh2_38_38, ex5_sh2_37_37, ex5_sh2_36_36, ex5_sh2_35_35,
      ex5_sh2_34_34, ex5_sh2_33_33, ex5_sh2_32_32, ex5_sh2_31_31, ex5_sh2_30_30, ex5_sh2_29_29,
      ex5_sh2_28_28, ex5_sh2_27_27, ex5_sh2_26_26, ex5_sh2_25_25, ex5_sh2_24_24, ex5_sh2_23_23,
      ex5_sh2_22_22, ex5_sh2_21_21, ex5_sh2_20_20, ex5_sh2_19_19, ex5_sh2_18_18, ex5_sh2_17_17,
      ex5_sh2_16_16, ex5_sh2_15_15, ex5_sh2_14_14, ex5_sh2_13_13, ex5_sh2_12_12, ex5_sh2_11_11,
      ex5_sh2_10_10, ex5_sh2_9_9, ex5_sh2_8_8, ex5_sh2_7_7, ex5_sh2_6_6, ex5_sh2_5_5, ex5_sh2_4_4,
      ex5_sh2_3_3, ex5_sh2_2_2, ex5_sh2_1_1, ex5_sh2_0_0
    )
    ex5_sh4_25 <= ex5_sh4_29_29
    ex5_sh4_54 <= ex5_sh4_0_0
    ex5_sh4_x_00_b <= (~((ex5_sh3_57_57 & ex5_shctl_01_3_3) | (ex5_sh3_56_56 & ex5_shctl_01_2_2)))
    ex5_sh4_y_00_b <= (~((ex5_sh3_55_55 & ex5_shctl_01_1_1) | (ex5_sh3_54_54 & ex5_shctl_01_0_0)))
    ex5_shift_extra_cp1_b <= (~(ex5_sh4_x_00_b & ex5_sh4_y_00_b))
    ex5_shift_extra_cp2_b <= (~(ex5_sh4_x_00_b & ex5_sh4_y_00_b))
    ex5_shift_extra_00_cp3_b <= (~(ex5_sh4_x_b_54_54 & ex5_sh4_y_b_54_54))
    ex5_shift_extra_00_cp4_b <= (~(ex5_sh4_x_b_54_54 & ex5_sh4_y_b_54_54))
    ex5_shift_extra_cp1 <= (~ex5_shift_extra_cp1_b)
    ex5_shift_extra_cp2 <= (~ex5_shift_extra_cp2_b)
    ex5_shift_extra_10_cp3 <= (~ex5_shift_extra_00_cp3_b)
    ex5_shift_extra_20_cp3_b <= (~ex5_shift_extra_10_cp3)
    ex5_shift_extra_cp3 <= (~ex5_shift_extra_20_cp3_b)
    ex5_shift_extra_11_cp3 <= (~ex5_shift_extra_00_cp3_b)
    ex5_shift_extra_21_cp3_b <= (~ex5_shift_extra_11_cp3)
    ex5_shift_extra_31_cp3 <= (~ex5_shift_extra_21_cp3_b)
    ex5_shift_extra_cp3_b <= (~ex5_shift_extra_31_cp3)
    ex5_shift_extra_10_cp4 <= (~ex5_shift_extra_00_cp4_b)
    ex5_shift_extra_20_cp4_b <= (~ex5_shift_extra_10_cp4)
    ex5_shift_extra_cp4 <= (~ex5_shift_extra_20_cp4_b)
    ex5_shift_extra_11_cp4 <= (~ex5_shift_extra_00_cp4_b)
    ex5_shift_extra_21_cp4_b <= (~ex5_shift_extra_11_cp4)
    ex5_shift_extra_31_cp4 <= (~ex5_shift_extra_21_cp4_b)
    ex5_shift_extra_cp4_b <= (~ex5_shift_extra_31_cp4)
    ex5_shctl_16_0_0 <= (f_lza_ex5_lza_amt_cp1[5] & f_lza_ex5_lza_amt_cp1[4])
    ex5_shctl_16_1_1 <= (f_lza_ex5_lza_amt_cp1[5] & (~f_lza_ex5_lza_amt_cp1[4]))
    ex5_shctl_16_2_2 <= ((~f_lza_ex5_lza_amt_cp1[5]) & f_lza_ex5_lza_amt_cp1[4])
    ex5_shctl_16_3_3 <= ((~f_lza_ex5_lza_amt_cp1[5]) & (~f_lza_ex5_lza_amt_cp1[4]))
    ex5_shctl_16 <= cat(ex5_shctl_16_3_3, ex5_shctl_16_2_2, ex5_shctl_16_1_1, ex5_shctl_16_0_0)
    ex5_shctl_04_0_0 <= (f_lza_ex5_lza_amt_cp1[3] & f_lza_ex5_lza_amt_cp1[2])
    ex5_shctl_04_1_1 <= (f_lza_ex5_lza_amt_cp1[3] & (~f_lza_ex5_lza_amt_cp1[2]))
    ex5_shctl_04_2_2 <= ((~f_lza_ex5_lza_amt_cp1[3]) & f_lza_ex5_lza_amt_cp1[2])
    ex5_shctl_04_3_3 <= ((~f_lza_ex5_lza_amt_cp1[3]) & (~f_lza_ex5_lza_amt_cp1[2]))
    ex5_shctl_04 <= cat(ex5_shctl_04_3_3, ex5_shctl_04_2_2, ex5_shctl_04_1_1, ex5_shctl_04_0_0)
    ex5_shctl_01_0_0 <= (f_lza_ex5_lza_amt_cp1[1] & f_lza_ex5_lza_amt_cp1[0])
    ex5_shctl_01_1_1 <= (f_lza_ex5_lza_amt_cp1[1] & (~f_lza_ex5_lza_amt_cp1[0]))
    ex5_shctl_01_2_2 <= ((~f_lza_ex5_lza_amt_cp1[1]) & f_lza_ex5_lza_amt_cp1[0])
    ex5_shctl_01_3_3 <= ((~f_lza_ex5_lza_amt_cp1[1]) & (~f_lza_ex5_lza_amt_cp1[0]))
    ex5_shctl_01 <= cat(ex5_shctl_01_3_3, ex5_shctl_01_2_2, ex5_shctl_01_1_1, ex5_shctl_01_0_0)
    ex5_sh1_x_b_0_0 <= (~(f_add_ex5_res[43] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_1_1 <= (~(f_add_ex5_res[44] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_2_2 <= (~(f_add_ex5_res[45] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_3_3 <= (~(f_add_ex5_res[46] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_4_4 <= (~(f_add_ex5_res[47] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_5_5 <= (~(f_add_ex5_res[48] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_6_6 <= (~(f_add_ex5_res[49] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_7_7 <= (~(f_add_ex5_res[50] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_8_8 <= (~(f_add_ex5_res[51] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_9_9 <= (~(f_add_ex5_res[52] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_10_10 <= (~(f_add_ex5_res[53] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_11_11 <= (~(f_add_ex5_res[54] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_12_12 <= (~(f_add_ex5_res[55] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_13_13 <= (~(f_add_ex5_res[56] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_14_14 <= (~(f_add_ex5_res[57] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_15_15 <= (~(f_add_ex5_res[58] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_16_16 <= (~(f_add_ex5_res[59] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_17_17 <= (~(f_add_ex5_res[60] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_18_18 <= (~(f_add_ex5_res[61] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_19_19 <= (~(f_add_ex5_res[62] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_20_20 <= (~(f_add_ex5_res[63] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_21_21 <= (~(f_add_ex5_res[64] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_22_22 <= (~(f_add_ex5_res[65] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_23_23 <= (~(f_add_ex5_res[66] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_24_24 <= (~(f_add_ex5_res[67] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_25_25 <= (~(f_add_ex5_res[68] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_26_26 <= (~(f_add_ex5_res[69] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_27_27 <= (~(f_add_ex5_res[70] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_28_28 <= (~(f_add_ex5_res[71] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_29_29 <= (~(f_add_ex5_res[72] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_30_30 <= (~(f_add_ex5_res[73] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_31_31 <= (~(f_add_ex5_res[74] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_32_32 <= (~(f_add_ex5_res[75] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_33_33 <= (~(f_add_ex5_res[76] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_34_34 <= (~(f_add_ex5_res[77] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_35_35 <= (~(f_add_ex5_res[78] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_36_36 <= (~(f_add_ex5_res[79] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_37_37 <= (~(f_add_ex5_res[80] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_38_38 <= (~(f_add_ex5_res[81] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_39_39 <= (~(f_add_ex5_res[82] & ex5_shctl_64_cp3))
    ex5_sh1_x_b_40_40 <= (~(f_add_ex5_res[83] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_41_41 <= (~(f_add_ex5_res[84] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_42_42 <= (~(f_add_ex5_res[85] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_43_43 <= (~(f_add_ex5_res[86] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_44_44 <= (~(f_add_ex5_res[87] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_45_45 <= (~(f_add_ex5_res[88] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_46_46 <= (~(f_add_ex5_res[89] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_47_47 <= (~(f_add_ex5_res[90] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_48_48 <= (~(f_add_ex5_res[91] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_49_49 <= (~(f_add_ex5_res[92] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_50_50 <= (~(f_add_ex5_res[93] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_51_51 <= (~(f_add_ex5_res[94] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_52_52 <= (~(f_add_ex5_res[95] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_53_53 <= (~(f_add_ex5_res[96] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_54_54 <= (~(f_add_ex5_res[97] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_55_55 <= (~(f_add_ex5_res[98] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_56_56 <= (~(f_add_ex5_res[99] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_57_57 <= (~(f_add_ex5_res[100] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_58_58 <= (~(f_add_ex5_res[101] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_59_59 <= (~(f_add_ex5_res[102] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_60_60 <= (~(f_add_ex5_res[103] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_61_61 <= (~(f_add_ex5_res[104] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_62_62 <= (~(f_add_ex5_res[105] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_63_63 <= (~(f_add_ex5_res[106] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_64_64 <= (~(f_add_ex5_res[107] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_65_65 <= (~(f_add_ex5_res[108] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_66_66 <= (~(f_add_ex5_res[109] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_67_67 <= (~(f_add_ex5_res[110] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_68_68 <= (~(f_add_ex5_res[111] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_69_69 <= (~(f_add_ex5_res[112] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_70_70 <= (~(f_add_ex5_res[113] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_71_71 <= (~(f_add_ex5_res[114] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_72_72 <= (~(f_add_ex5_res[115] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_73_73 <= (~(f_add_ex5_res[116] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_74_74 <= (~(f_add_ex5_res[117] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_75_75 <= (~(f_add_ex5_res[118] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_76_76 <= (~(f_add_ex5_res[119] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_77_77 <= (~(f_add_ex5_res[120] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_78_78 <= (~(f_add_ex5_res[121] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_79_79 <= (~(f_add_ex5_res[122] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_80_80 <= (~(f_add_ex5_res[123] & ex5_shctl_64_cp2[1]))
    ex5_sh1_x_b_81_81 <= (~(f_add_ex5_res[124] & ex5_shctl_64[2]))
    ex5_sh1_x_b_82_82 <= (~(f_add_ex5_res[125] & ex5_shctl_64[2]))
    ex5_sh1_x_b_83_83 <= (~(f_add_ex5_res[126] & ex5_shctl_64[2]))
    ex5_sh1_x_b_84_84 <= (~(f_add_ex5_res[127] & ex5_shctl_64[2]))
    ex5_sh1_x_b_85_85 <= (~(f_add_ex5_res[128] & ex5_shctl_64[2]))
    ex5_sh1_x_b_86_86 <= (~(f_add_ex5_res[129] & ex5_shctl_64[2]))
    ex5_sh1_x_b_87_87 <= (~(f_add_ex5_res[130] & ex5_shctl_64[2]))
    ex5_sh1_x_b_88_88 <= (~(f_add_ex5_res[131] & ex5_shctl_64[2]))
    ex5_sh1_x_b_89_89 <= (~(f_add_ex5_res[132] & ex5_shctl_64[2]))
    ex5_sh1_x_b_90_90 <= (~(f_add_ex5_res[133] & ex5_shctl_64[2]))
    ex5_sh1_x_b_91_91 <= (~(f_add_ex5_res[134] & ex5_shctl_64[2]))
    ex5_sh1_x_b_92_92 <= (~(f_add_ex5_res[135] & ex5_shctl_64[2]))
    ex5_sh1_x_b_93_93 <= (~(f_add_ex5_res[136] & ex5_shctl_64[2]))
    ex5_sh1_x_b_94_94 <= (~(f_add_ex5_res[137] & ex5_shctl_64[2]))
    ex5_sh1_x_b_95_95 <= (~(f_add_ex5_res[138] & ex5_shctl_64[2]))
    ex5_sh1_x_b_96_96 <= (~(f_add_ex5_res[139] & ex5_shctl_64[2]))
    ex5_sh1_x_b_97_97 <= (~(f_add_ex5_res[140] & ex5_shctl_64[2]))
    ex5_sh1_x_b_98_98 <= (~(f_add_ex5_res[141] & ex5_shctl_64[2]))
    ex5_sh1_x_b_99_99 <= (~(f_add_ex5_res[142] & ex5_shctl_64[2]))
    ex5_sh1_x_b_100_100 <= (~(f_add_ex5_res[143] & ex5_shctl_64[2]))
    ex5_sh1_x_b_101_101 <= (~(f_add_ex5_res[144] & ex5_shctl_64[2]))
    ex5_sh1_x_b_102_102 <= (~(f_add_ex5_res[145] & ex5_shctl_64[2]))
    ex5_sh1_x_b_103_103 <= (~(f_add_ex5_res[146] & ex5_shctl_64[2]))
    ex5_sh1_x_b_104_104 <= (~(f_add_ex5_res[147] & ex5_shctl_64[2]))
    ex5_sh1_x_b_105_105 <= (~(f_add_ex5_res[148] & ex5_shctl_64[2]))
    ex5_sh1_x_b_106_106 <= (~(f_add_ex5_res[149] & ex5_shctl_64[2]))
    ex5_sh1_x_b_107_107 <= (~(f_add_ex5_res[150] & ex5_shctl_64[2]))
    ex5_sh1_x_b_108_108 <= (~(f_add_ex5_res[151] & ex5_shctl_64[2]))
    ex5_sh1_x_b_109_109 <= (~(f_add_ex5_res[152] & ex5_shctl_64[2]))
    ex5_sh1_x_b_110_110 <= (~(f_add_ex5_res[153] & ex5_shctl_64[2]))
    ex5_sh1_x_b_111_111 <= (~(f_add_ex5_res[154] & ex5_shctl_64[2]))
    ex5_sh1_x_b_112_112 <= (~(f_add_ex5_res[155] & ex5_shctl_64[2]))
    ex5_sh1_x_b_113_113 <= (~(f_add_ex5_res[156] & ex5_shctl_64[2]))
    ex5_sh1_x_b_114_114 <= (~(f_add_ex5_res[157] & ex5_shctl_64[2]))
    ex5_sh1_x_b_115_115 <= (~(f_add_ex5_res[158] & ex5_shctl_64[2]))
    ex5_sh1_x_b_116_116 <= (~(f_add_ex5_res[159] & ex5_shctl_64[2]))
    ex5_sh1_x_b_117_117 <= (~(f_add_ex5_res[160] & ex5_shctl_64[2]))
    ex5_sh1_x_b_118_118 <= (~(f_add_ex5_res[161] & ex5_shctl_64[2]))
    ex5_sh1_x_b_119_119 <= (~(f_add_ex5_res[162] & ex5_shctl_64[2]))
    ex5_sh1_x_b <= cat(
      lit(1, width: 1), ex5_sh1_x_b_119_119, ex5_sh1_x_b_118_118, ex5_sh1_x_b_117_117,
      ex5_sh1_x_b_116_116, ex5_sh1_x_b_115_115, ex5_sh1_x_b_114_114, ex5_sh1_x_b_113_113,
      ex5_sh1_x_b_112_112, ex5_sh1_x_b_111_111, ex5_sh1_x_b_110_110, ex5_sh1_x_b_109_109,
      ex5_sh1_x_b_108_108, ex5_sh1_x_b_107_107, ex5_sh1_x_b_106_106, ex5_sh1_x_b_105_105,
      ex5_sh1_x_b_104_104, ex5_sh1_x_b_103_103, ex5_sh1_x_b_102_102, ex5_sh1_x_b_101_101,
      ex5_sh1_x_b_100_100, ex5_sh1_x_b_99_99, ex5_sh1_x_b_98_98, ex5_sh1_x_b_97_97, ex5_sh1_x_b_96_96,
      ex5_sh1_x_b_95_95, ex5_sh1_x_b_94_94, ex5_sh1_x_b_93_93, ex5_sh1_x_b_92_92, ex5_sh1_x_b_91_91,
      ex5_sh1_x_b_90_90, ex5_sh1_x_b_89_89, ex5_sh1_x_b_88_88, ex5_sh1_x_b_87_87, ex5_sh1_x_b_86_86,
      ex5_sh1_x_b_85_85, ex5_sh1_x_b_84_84, ex5_sh1_x_b_83_83, ex5_sh1_x_b_82_82, ex5_sh1_x_b_81_81,
      ex5_sh1_x_b_80_80, ex5_sh1_x_b_79_79, ex5_sh1_x_b_78_78, ex5_sh1_x_b_77_77, ex5_sh1_x_b_76_76,
      ex5_sh1_x_b_75_75, ex5_sh1_x_b_74_74, ex5_sh1_x_b_73_73, ex5_sh1_x_b_72_72, ex5_sh1_x_b_71_71,
      ex5_sh1_x_b_70_70, ex5_sh1_x_b_69_69, ex5_sh1_x_b_68_68, ex5_sh1_x_b_67_67, ex5_sh1_x_b_66_66,
      ex5_sh1_x_b_65_65, ex5_sh1_x_b_64_64, ex5_sh1_x_b_63_63, ex5_sh1_x_b_62_62, ex5_sh1_x_b_61_61,
      ex5_sh1_x_b_60_60, ex5_sh1_x_b_59_59, ex5_sh1_x_b_58_58, ex5_sh1_x_b_57_57, ex5_sh1_x_b_56_56,
      ex5_sh1_x_b_55_55, ex5_sh1_x_b_54_54, ex5_sh1_x_b_53_53, ex5_sh1_x_b_52_52, ex5_sh1_x_b_51_51,
      ex5_sh1_x_b_50_50, ex5_sh1_x_b_49_49, ex5_sh1_x_b_48_48, ex5_sh1_x_b_47_47, ex5_sh1_x_b_46_46,
      ex5_sh1_x_b_45_45, ex5_sh1_x_b_44_44, ex5_sh1_x_b_43_43, ex5_sh1_x_b_42_42, ex5_sh1_x_b_41_41,
      ex5_sh1_x_b_40_40, ex5_sh1_x_b_39_39, ex5_sh1_x_b_38_38, ex5_sh1_x_b_37_37, ex5_sh1_x_b_36_36,
      ex5_sh1_x_b_35_35, ex5_sh1_x_b_34_34, ex5_sh1_x_b_33_33, ex5_sh1_x_b_32_32, ex5_sh1_x_b_31_31,
      ex5_sh1_x_b_30_30, ex5_sh1_x_b_29_29, ex5_sh1_x_b_28_28, ex5_sh1_x_b_27_27, ex5_sh1_x_b_26_26,
      ex5_sh1_x_b_25_25, ex5_sh1_x_b_24_24, ex5_sh1_x_b_23_23, ex5_sh1_x_b_22_22, ex5_sh1_x_b_21_21,
      ex5_sh1_x_b_20_20, ex5_sh1_x_b_19_19, ex5_sh1_x_b_18_18, ex5_sh1_x_b_17_17, ex5_sh1_x_b_16_16,
      ex5_sh1_x_b_15_15, ex5_sh1_x_b_14_14, ex5_sh1_x_b_13_13, ex5_sh1_x_b_12_12, ex5_sh1_x_b_11_11,
      ex5_sh1_x_b_10_10, ex5_sh1_x_b_9_9, ex5_sh1_x_b_8_8, ex5_sh1_x_b_7_7, ex5_sh1_x_b_6_6,
      ex5_sh1_x_b_5_5, ex5_sh1_x_b_4_4, ex5_sh1_x_b_3_3, ex5_sh1_x_b_2_2, ex5_sh1_x_b_1_1,
      ex5_sh1_x_b_0_0
    )
    ex5_sh1_y_b_0_0 <= (~(f_add_ex5_res[0] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_1_1 <= (~(f_add_ex5_res[1] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_2_2 <= (~(f_add_ex5_res[2] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_3_3 <= (~(f_add_ex5_res[3] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_4_4 <= (~(f_add_ex5_res[4] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_5_5 <= (~(f_add_ex5_res[5] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_6_6 <= (~(f_add_ex5_res[6] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_7_7 <= (~(f_add_ex5_res[7] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_8_8 <= (~(f_add_ex5_res[8] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_9_9 <= (~(f_add_ex5_res[9] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_10_10 <= (~(f_add_ex5_res[10] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_11_11 <= (~(f_add_ex5_res[11] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_12_12 <= (~(f_add_ex5_res[12] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_13_13 <= (~(f_add_ex5_res[13] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_14_14 <= (~(f_add_ex5_res[14] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_15_15 <= (~(f_add_ex5_res[15] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_16_16 <= (~(f_add_ex5_res[16] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_17_17 <= (~(f_add_ex5_res[17] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_18_18 <= (~(f_add_ex5_res[18] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_19_19 <= (~(f_add_ex5_res[19] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_20_20 <= (~(f_add_ex5_res[20] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_21_21 <= (~(f_add_ex5_res[21] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_22_22 <= (~(f_add_ex5_res[22] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_23_23 <= (~(f_add_ex5_res[23] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_24_24 <= (~(f_add_ex5_res[24] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_25_25 <= (~(f_add_ex5_res[25] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_26_26 <= (~(f_add_ex5_res[26] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_27_27 <= (~(f_add_ex5_res[27] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_28_28 <= (~(f_add_ex5_res[28] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_29_29 <= (~(f_add_ex5_res[29] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_30_30 <= (~(f_add_ex5_res[30] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_31_31 <= (~(f_add_ex5_res[31] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_32_32 <= (~(f_add_ex5_res[32] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_33_33 <= (~(f_add_ex5_res[33] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_34_34 <= (~(f_add_ex5_res[34] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_35_35 <= (~(f_add_ex5_res[35] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_36_36 <= (~(f_add_ex5_res[36] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_37_37 <= (~(f_add_ex5_res[37] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_38_38 <= (~(f_add_ex5_res[38] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_39_39 <= (~(f_add_ex5_res[39] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_40_40 <= (~(f_add_ex5_res[40] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_41_41 <= (~(f_add_ex5_res[41] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_42_42 <= (~(f_add_ex5_res[42] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_43_43 <= (~(f_add_ex5_res[43] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_44_44 <= (~(f_add_ex5_res[44] & ex5_shctl_64_cp2[0]))
    ex5_sh1_y_b_45_45 <= (~(f_add_ex5_res[45] & ex5_shctl_64[1]))
    ex5_sh1_y_b_46_46 <= (~(f_add_ex5_res[46] & ex5_shctl_64[1]))
    ex5_sh1_y_b_47_47 <= (~(f_add_ex5_res[47] & ex5_shctl_64[1]))
    ex5_sh1_y_b_48_48 <= (~(f_add_ex5_res[48] & ex5_shctl_64[1]))
    ex5_sh1_y_b_49_49 <= (~(f_add_ex5_res[49] & ex5_shctl_64[1]))
    ex5_sh1_y_b_50_50 <= (~(f_add_ex5_res[50] & ex5_shctl_64[1]))
    ex5_sh1_y_b_51_51 <= (~(f_add_ex5_res[51] & ex5_shctl_64[1]))
    ex5_sh1_y_b_52_52 <= (~(f_add_ex5_res[52] & ex5_shctl_64[1]))
    ex5_sh1_y_b_53_53 <= (~(f_add_ex5_res[53] & ex5_shctl_64[1]))
    ex5_sh1_y_b_54_54 <= (~(f_add_ex5_res[54] & ex5_shctl_64[1]))
    ex5_sh1_y_b_55_55 <= (~(f_add_ex5_res[55] & ex5_shctl_64[1]))
    ex5_sh1_y_b_56_56 <= (~(f_add_ex5_res[56] & ex5_shctl_64[1]))
    ex5_sh1_y_b_57_57 <= (~(f_add_ex5_res[57] & ex5_shctl_64[1]))
    ex5_sh1_y_b_58_58 <= (~(f_add_ex5_res[58] & ex5_shctl_64[1]))
    ex5_sh1_y_b_59_59 <= (~(f_add_ex5_res[59] & ex5_shctl_64[1]))
    ex5_sh1_y_b_60_60 <= (~(f_add_ex5_res[60] & ex5_shctl_64[1]))
    ex5_sh1_y_b_61_61 <= (~(f_add_ex5_res[61] & ex5_shctl_64[1]))
    ex5_sh1_y_b_62_62 <= (~(f_add_ex5_res[62] & ex5_shctl_64[1]))
    ex5_sh1_y_b_63_63 <= (~(f_add_ex5_res[63] & ex5_shctl_64[1]))
    ex5_sh1_y_b_64_64 <= (~(f_add_ex5_res[64] & ex5_shctl_64[1]))
    ex5_sh1_y_b_65_65 <= (~(f_add_ex5_res[65] & ex5_shctl_64[1]))
    ex5_sh1_y_b_66_66 <= (~(f_add_ex5_res[66] & ex5_shctl_64[1]))
    ex5_sh1_y_b_67_67 <= (~(f_add_ex5_res[67] & ex5_shctl_64[1]))
    ex5_sh1_y_b_68_68 <= (~(f_add_ex5_res[68] & ex5_shctl_64[1]))
    ex5_sh1_y_b_69_69 <= (~(f_add_ex5_res[69] & ex5_shctl_64[1]))
    ex5_sh1_y_b_70_70 <= (~(f_add_ex5_res[70] & ex5_shctl_64[1]))
    ex5_sh1_y_b_71_71 <= (~(f_add_ex5_res[71] & ex5_shctl_64[1]))
    ex5_sh1_y_b_72_72 <= (~(f_add_ex5_res[72] & ex5_shctl_64[1]))
    ex5_sh1_y_b_73_73 <= (~(f_add_ex5_res[73] & ex5_shctl_64[1]))
    ex5_sh1_y_b_74_74 <= (~(f_add_ex5_res[74] & ex5_shctl_64[1]))
    ex5_sh1_y_b_75_75 <= (~(f_add_ex5_res[75] & ex5_shctl_64[1]))
    ex5_sh1_y_b_76_76 <= (~(f_add_ex5_res[76] & ex5_shctl_64[1]))
    ex5_sh1_y_b_77_77 <= (~(f_add_ex5_res[77] & ex5_shctl_64[1]))
    ex5_sh1_y_b_78_78 <= (~(f_add_ex5_res[78] & ex5_shctl_64[1]))
    ex5_sh1_y_b_79_79 <= (~(f_add_ex5_res[79] & ex5_shctl_64[1]))
    ex5_sh1_y_b_80_80 <= (~(f_add_ex5_res[80] & ex5_shctl_64[1]))
    ex5_sh1_y_b_81_81 <= (~(f_add_ex5_res[81] & ex5_shctl_64[1]))
    ex5_sh1_y_b_82_82 <= (~(f_add_ex5_res[82] & ex5_shctl_64[1]))
    ex5_sh1_y_b_83_83 <= (~(f_add_ex5_res[83] & ex5_shctl_64[1]))
    ex5_sh1_y_b_84_84 <= (~(f_add_ex5_res[84] & ex5_shctl_64[1]))
    ex5_sh1_y_b_85_85 <= (~(f_add_ex5_res[85] & ex5_shctl_64[1]))
    ex5_sh1_y_b_86_86 <= (~(f_add_ex5_res[86] & ex5_shctl_64[1]))
    ex5_sh1_y_b_87_87 <= (~(f_add_ex5_res[87] & ex5_shctl_64[1]))
    ex5_sh1_y_b_88_88 <= (~(f_add_ex5_res[88] & ex5_shctl_64[1]))
    ex5_sh1_y_b_89_89 <= (~(f_add_ex5_res[89] & ex5_shctl_64[1]))
    ex5_sh1_y_b_90_90 <= (~(f_add_ex5_res[90] & ex5_shctl_64[1]))
    ex5_sh1_y_b_91_91 <= (~(f_add_ex5_res[91] & ex5_shctl_64[1]))
    ex5_sh1_y_b_92_92 <= (~(f_add_ex5_res[92] & ex5_shctl_64[1]))
    ex5_sh1_y_b_93_93 <= (~(f_add_ex5_res[93] & ex5_shctl_64[1]))
    ex5_sh1_y_b_94_94 <= (~(f_add_ex5_res[94] & ex5_shctl_64[1]))
    ex5_sh1_y_b_95_95 <= (~(f_add_ex5_res[95] & ex5_shctl_64[1]))
    ex5_sh1_y_b_96_96 <= (~(f_add_ex5_res[96] & ex5_shctl_64[1]))
    ex5_sh1_y_b_97_97 <= (~(f_add_ex5_res[97] & ex5_shctl_64[1]))
    ex5_sh1_y_b_98_98 <= (~(f_add_ex5_res[98] & ex5_shctl_64[1]))
    ex5_sh1_y_b_99_99 <= (~(f_add_ex5_res[99] & ex5_shctl_64[1]))
    ex5_sh1_y_b <= cat(
      ex5_sh1_y_b_99_99, ex5_sh1_y_b_98_98, ex5_sh1_y_b_97_97, ex5_sh1_y_b_96_96, ex5_sh1_y_b_95_95,
      ex5_sh1_y_b_94_94, ex5_sh1_y_b_93_93, ex5_sh1_y_b_92_92, ex5_sh1_y_b_91_91, ex5_sh1_y_b_90_90,
      ex5_sh1_y_b_89_89, ex5_sh1_y_b_88_88, ex5_sh1_y_b_87_87, ex5_sh1_y_b_86_86, ex5_sh1_y_b_85_85,
      ex5_sh1_y_b_84_84, ex5_sh1_y_b_83_83, ex5_sh1_y_b_82_82, ex5_sh1_y_b_81_81, ex5_sh1_y_b_80_80,
      ex5_sh1_y_b_79_79, ex5_sh1_y_b_78_78, ex5_sh1_y_b_77_77, ex5_sh1_y_b_76_76, ex5_sh1_y_b_75_75,
      ex5_sh1_y_b_74_74, ex5_sh1_y_b_73_73, ex5_sh1_y_b_72_72, ex5_sh1_y_b_71_71, ex5_sh1_y_b_70_70,
      ex5_sh1_y_b_69_69, ex5_sh1_y_b_68_68, ex5_sh1_y_b_67_67, ex5_sh1_y_b_66_66, ex5_sh1_y_b_65_65,
      ex5_sh1_y_b_64_64, ex5_sh1_y_b_63_63, ex5_sh1_y_b_62_62, ex5_sh1_y_b_61_61, ex5_sh1_y_b_60_60,
      ex5_sh1_y_b_59_59, ex5_sh1_y_b_58_58, ex5_sh1_y_b_57_57, ex5_sh1_y_b_56_56, ex5_sh1_y_b_55_55,
      ex5_sh1_y_b_54_54, ex5_sh1_y_b_53_53, ex5_sh1_y_b_52_52, ex5_sh1_y_b_51_51, ex5_sh1_y_b_50_50,
      ex5_sh1_y_b_49_49, ex5_sh1_y_b_48_48, ex5_sh1_y_b_47_47, ex5_sh1_y_b_46_46, ex5_sh1_y_b_45_45,
      ex5_sh1_y_b_44_44, ex5_sh1_y_b_43_43, ex5_sh1_y_b_42_42, ex5_sh1_y_b_41_41, ex5_sh1_y_b_40_40,
      ex5_sh1_y_b_39_39, ex5_sh1_y_b_38_38, ex5_sh1_y_b_37_37, ex5_sh1_y_b_36_36, ex5_sh1_y_b_35_35,
      ex5_sh1_y_b_34_34, ex5_sh1_y_b_33_33, ex5_sh1_y_b_32_32, ex5_sh1_y_b_31_31, ex5_sh1_y_b_30_30,
      ex5_sh1_y_b_29_29, ex5_sh1_y_b_28_28, ex5_sh1_y_b_27_27, ex5_sh1_y_b_26_26, ex5_sh1_y_b_25_25,
      ex5_sh1_y_b_24_24, ex5_sh1_y_b_23_23, ex5_sh1_y_b_22_22, ex5_sh1_y_b_21_21, ex5_sh1_y_b_20_20,
      ex5_sh1_y_b_19_19, ex5_sh1_y_b_18_18, ex5_sh1_y_b_17_17, ex5_sh1_y_b_16_16, ex5_sh1_y_b_15_15,
      ex5_sh1_y_b_14_14, ex5_sh1_y_b_13_13, ex5_sh1_y_b_12_12, ex5_sh1_y_b_11_11, ex5_sh1_y_b_10_10,
      ex5_sh1_y_b_9_9, ex5_sh1_y_b_8_8, ex5_sh1_y_b_7_7, ex5_sh1_y_b_6_6, ex5_sh1_y_b_5_5,
      ex5_sh1_y_b_4_4, ex5_sh1_y_b_3_3, ex5_sh1_y_b_2_2, ex5_sh1_y_b_1_1, ex5_sh1_y_b_0_0
    )
    ex5_sh1_u_b_0_0 <= (~(f_add_ex5_res[0] & ex5_shctl_64[0]))
    ex5_sh1_u_b_1_1 <= (~(f_add_ex5_res[1] & ex5_shctl_64[0]))
    ex5_sh1_u_b_2_2 <= (~(f_add_ex5_res[2] & ex5_shctl_64[0]))
    ex5_sh1_u_b_3_3 <= (~(f_add_ex5_res[3] & ex5_shctl_64[0]))
    ex5_sh1_u_b_4_4 <= (~(f_add_ex5_res[4] & ex5_shctl_64[0]))
    ex5_sh1_u_b_5_5 <= (~(f_add_ex5_res[5] & ex5_shctl_64[0]))
    ex5_sh1_u_b_6_6 <= (~(f_add_ex5_res[6] & ex5_shctl_64[0]))
    ex5_sh1_u_b_7_7 <= (~(f_add_ex5_res[7] & ex5_shctl_64[0]))
    ex5_sh1_u_b_8_8 <= (~(f_add_ex5_res[8] & ex5_shctl_64[0]))
    ex5_sh1_u_b_9_9 <= (~(f_add_ex5_res[9] & ex5_shctl_64[0]))
    ex5_sh1_u_b_10_10 <= (~(f_add_ex5_res[10] & ex5_shctl_64[0]))
    ex5_sh1_u_b_11_11 <= (~(f_add_ex5_res[11] & ex5_shctl_64[0]))
    ex5_sh1_u_b_12_12 <= (~(f_add_ex5_res[12] & ex5_shctl_64[0]))
    ex5_sh1_u_b_13_13 <= (~(f_add_ex5_res[13] & ex5_shctl_64[0]))
    ex5_sh1_u_b_14_14 <= (~(f_add_ex5_res[14] & ex5_shctl_64[0]))
    ex5_sh1_u_b_15_15 <= (~(f_add_ex5_res[15] & ex5_shctl_64[0]))
    ex5_sh1_u_b_16_16 <= (~(f_add_ex5_res[16] & ex5_shctl_64[0]))
    ex5_sh1_u_b_17_17 <= (~(f_add_ex5_res[17] & ex5_shctl_64[0]))
    ex5_sh1_u_b_18_18 <= (~(f_add_ex5_res[18] & ex5_shctl_64[0]))
    ex5_sh1_u_b_19_19 <= (~(f_add_ex5_res[19] & ex5_shctl_64[0]))
    ex5_sh1_u_b_20_20 <= (~(f_add_ex5_res[20] & ex5_shctl_64[0]))
    ex5_sh1_u_b_21_21 <= (~(f_add_ex5_res[21] & ex5_shctl_64[0]))
    ex5_sh1_u_b_22_22 <= (~(f_add_ex5_res[22] & ex5_shctl_64[0]))
    ex5_sh1_u_b_23_23 <= (~(f_add_ex5_res[23] & ex5_shctl_64[0]))
    ex5_sh1_u_b_24_24 <= (~(f_add_ex5_res[24] & ex5_shctl_64[0]))
    ex5_sh1_u_b_25_25 <= (~(f_add_ex5_res[25] & ex5_shctl_64[0]))
    ex5_sh1_u_b_26_26 <= (~(f_add_ex5_res[26] & ex5_shctl_64[0]))
    ex5_sh1_u_b_27_27 <= (~(f_add_ex5_res[27] & ex5_shctl_64[0]))
    ex5_sh1_u_b_28_28 <= (~(f_add_ex5_res[28] & ex5_shctl_64[0]))
    ex5_sh1_u_b_29_29 <= (~(f_add_ex5_res[29] & ex5_shctl_64[0]))
    ex5_sh1_u_b_30_30 <= (~(f_add_ex5_res[30] & ex5_shctl_64[0]))
    ex5_sh1_u_b_31_31 <= (~(f_add_ex5_res[31] & ex5_shctl_64[0]))
    ex5_sh1_u_b_32_32 <= (~(f_add_ex5_res[32] & ex5_shctl_64[0]))
    ex5_sh1_u_b_33_33 <= (~(f_add_ex5_res[33] & ex5_shctl_64[0]))
    ex5_sh1_u_b_34_34 <= (~(f_add_ex5_res[34] & ex5_shctl_64[0]))
    ex5_sh1_u_b_35_35 <= (~(f_add_ex5_res[35] & ex5_shctl_64[0]))
    ex5_sh1_u_b <= cat(
      ex5_sh1_u_b_35_35, ex5_sh1_u_b_34_34, ex5_sh1_u_b_33_33, ex5_sh1_u_b_32_32, ex5_sh1_u_b_31_31,
      ex5_sh1_u_b_30_30, ex5_sh1_u_b_29_29, ex5_sh1_u_b_28_28, ex5_sh1_u_b_27_27, ex5_sh1_u_b_26_26,
      ex5_sh1_u_b_25_25, ex5_sh1_u_b_24_24, ex5_sh1_u_b_23_23, ex5_sh1_u_b_22_22, ex5_sh1_u_b_21_21,
      ex5_sh1_u_b_20_20, ex5_sh1_u_b_19_19, ex5_sh1_u_b_18_18, ex5_sh1_u_b_17_17, ex5_sh1_u_b_16_16,
      ex5_sh1_u_b_15_15, ex5_sh1_u_b_14_14, ex5_sh1_u_b_13_13, ex5_sh1_u_b_12_12, ex5_sh1_u_b_11_11,
      ex5_sh1_u_b_10_10, ex5_sh1_u_b_9_9, ex5_sh1_u_b_8_8, ex5_sh1_u_b_7_7, ex5_sh1_u_b_6_6,
      ex5_sh1_u_b_5_5, ex5_sh1_u_b_4_4, ex5_sh1_u_b_3_3, ex5_sh1_u_b_2_2, ex5_sh1_u_b_1_1,
      ex5_sh1_u_b_0_0
    )
    ex5_sh1_z_b_0_0 <= (~(f_add_ex5_res[109] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_1_1 <= (~(f_add_ex5_res[110] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_2_2 <= (~(f_add_ex5_res[111] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_3_3 <= (~(f_add_ex5_res[112] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_4_4 <= (~(f_add_ex5_res[113] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_5_5 <= (~(f_add_ex5_res[114] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_6_6 <= (~(f_add_ex5_res[115] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_7_7 <= (~(f_add_ex5_res[116] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_8_8 <= (~(f_add_ex5_res[117] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_9_9 <= (~(f_add_ex5_res[118] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_10_10 <= (~(f_add_ex5_res[119] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_11_11 <= (~(f_add_ex5_res[120] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_12_12 <= (~(f_add_ex5_res[121] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_13_13 <= (~(f_add_ex5_res[122] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_14_14 <= (~(f_add_ex5_res[123] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_15_15 <= (~(f_add_ex5_res[124] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_16_16 <= (~(f_add_ex5_res[125] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_17_17 <= (~(f_add_ex5_res[126] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_18_18 <= (~(f_add_ex5_res[127] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_19_19 <= (~(f_add_ex5_res[128] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_20_20 <= (~(f_add_ex5_res[129] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_21_21 <= (~(f_add_ex5_res[130] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_22_22 <= (~(f_add_ex5_res[131] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_23_23 <= (~(f_add_ex5_res[132] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_24_24 <= (~(f_add_ex5_res[133] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_25_25 <= (~(f_add_ex5_res[134] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_26_26 <= (~(f_add_ex5_res[135] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_27_27 <= (~(f_add_ex5_res[136] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_28_28 <= (~(f_add_ex5_res[137] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_29_29 <= (~(f_add_ex5_res[138] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_30_30 <= (~(f_add_ex5_res[139] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_31_31 <= (~(f_add_ex5_res[140] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_32_32 <= (~(f_add_ex5_res[141] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_33_33 <= (~(f_add_ex5_res[142] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_34_34 <= (~(f_add_ex5_res[143] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_35_35 <= (~(f_add_ex5_res[144] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_36_36 <= (~(f_add_ex5_res[145] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_37_37 <= (~(f_add_ex5_res[146] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_38_38 <= (~(f_add_ex5_res[147] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_39_39 <= (~(f_add_ex5_res[148] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_40_40 <= (~(f_add_ex5_res[149] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_41_41 <= (~(f_add_ex5_res[150] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_42_42 <= (~(f_add_ex5_res[151] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_43_43 <= (~(f_add_ex5_res[152] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_44_44 <= (~(f_add_ex5_res[153] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_45_45 <= (~(f_add_ex5_res[154] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_46_46 <= (~(f_add_ex5_res[155] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_47_47 <= (~(f_add_ex5_res[156] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_48_48 <= (~(f_add_ex5_res[157] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_49_49 <= (~(f_add_ex5_res[158] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_50_50 <= (~(f_add_ex5_res[159] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_51_51 <= (~(f_add_ex5_res[160] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_52_52 <= (~(f_add_ex5_res[161] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b_53_53 <= (~(f_add_ex5_res[162] & f_lza_ex5_sh_rgt_en))
    ex5_sh1_z_b <= cat(
      ex5_sh1_z_b_53_53, ex5_sh1_z_b_52_52, ex5_sh1_z_b_51_51, ex5_sh1_z_b_50_50, ex5_sh1_z_b_49_49,
      ex5_sh1_z_b_48_48, ex5_sh1_z_b_47_47, ex5_sh1_z_b_46_46, ex5_sh1_z_b_45_45, ex5_sh1_z_b_44_44,
      ex5_sh1_z_b_43_43, ex5_sh1_z_b_42_42, ex5_sh1_z_b_41_41, ex5_sh1_z_b_40_40, ex5_sh1_z_b_39_39,
      ex5_sh1_z_b_38_38, ex5_sh1_z_b_37_37, ex5_sh1_z_b_36_36, ex5_sh1_z_b_35_35, ex5_sh1_z_b_34_34,
      ex5_sh1_z_b_33_33, ex5_sh1_z_b_32_32, ex5_sh1_z_b_31_31, ex5_sh1_z_b_30_30, ex5_sh1_z_b_29_29,
      ex5_sh1_z_b_28_28, ex5_sh1_z_b_27_27, ex5_sh1_z_b_26_26, ex5_sh1_z_b_25_25, ex5_sh1_z_b_24_24,
      ex5_sh1_z_b_23_23, ex5_sh1_z_b_22_22, ex5_sh1_z_b_21_21, ex5_sh1_z_b_20_20, ex5_sh1_z_b_19_19,
      ex5_sh1_z_b_18_18, ex5_sh1_z_b_17_17, ex5_sh1_z_b_16_16, ex5_sh1_z_b_15_15, ex5_sh1_z_b_14_14,
      ex5_sh1_z_b_13_13, ex5_sh1_z_b_12_12, ex5_sh1_z_b_11_11, ex5_sh1_z_b_10_10, ex5_sh1_z_b_9_9,
      ex5_sh1_z_b_8_8, ex5_sh1_z_b_7_7, ex5_sh1_z_b_6_6, ex5_sh1_z_b_5_5, ex5_sh1_z_b_4_4,
      ex5_sh1_z_b_3_3, ex5_sh1_z_b_2_2, ex5_sh1_z_b_1_1, ex5_sh1_z_b_0_0
    )
    ex5_sh1_0_0 <= (~ex5_sh1_x_b_0_0)
    ex5_sh1_1_1 <= (~ex5_sh1_x_b_1_1)
    ex5_sh1_2_2 <= (~(ex5_sh1_x_b_2_2 & ex5_sh1_z_b_0_0))
    ex5_sh1_3_3 <= (~(ex5_sh1_x_b_3_3 & ex5_sh1_z_b_1_1))
    ex5_sh1_4_4 <= (~(ex5_sh1_x_b_4_4 & ex5_sh1_z_b_2_2))
    ex5_sh1_5_5 <= (~(ex5_sh1_x_b_5_5 & ex5_sh1_z_b_3_3))
    ex5_sh1_6_6 <= (~(ex5_sh1_x_b_6_6 & ex5_sh1_z_b_4_4))
    ex5_sh1_7_7 <= (~(ex5_sh1_x_b_7_7 & ex5_sh1_z_b_5_5))
    ex5_sh1_8_8 <= (~(ex5_sh1_x_b_8_8 & ex5_sh1_z_b_6_6))
    ex5_sh1_9_9 <= (~(ex5_sh1_x_b_9_9 & ex5_sh1_z_b_7_7))
    ex5_sh1_10_10 <= (~(ex5_sh1_x_b_10_10 & ex5_sh1_z_b_8_8))
    ex5_sh1_11_11 <= (~(ex5_sh1_x_b_11_11 & ex5_sh1_z_b_9_9))
    ex5_sh1_12_12 <= (~(ex5_sh1_x_b_12_12 & ex5_sh1_z_b_10_10))
    ex5_sh1_13_13 <= (~(ex5_sh1_x_b_13_13 & ex5_sh1_z_b_11_11))
    ex5_sh1_14_14 <= (~(ex5_sh1_x_b_14_14 & ex5_sh1_z_b_12_12))
    ex5_sh1_15_15 <= (~(ex5_sh1_x_b_15_15 & ex5_sh1_z_b_13_13))
    ex5_sh1_16_16 <= (~(ex5_sh1_x_b_16_16 & ex5_sh1_z_b_14_14))
    ex5_sh1_17_17 <= (~(ex5_sh1_x_b_17_17 & ex5_sh1_z_b_15_15))
    ex5_sh1_18_18 <= (~(ex5_sh1_x_b_18_18 & ex5_sh1_z_b_16_16))
    ex5_sh1_19_19 <= (~(ex5_sh1_x_b_19_19 & ex5_sh1_z_b_17_17))
    ex5_sh1_20_20 <= (~(ex5_sh1_x_b_20_20 & ex5_sh1_z_b_18_18))
    ex5_sh1_21_21 <= (~((ex5_sh1_x_b_21_21 & ex5_sh1_y_b_0_0) & ex5_sh1_z_b_19_19))
    ex5_sh1_22_22 <= (~((ex5_sh1_x_b_22_22 & ex5_sh1_y_b_1_1) & ex5_sh1_z_b_20_20))
    ex5_sh1_23_23 <= (~((ex5_sh1_x_b_23_23 & ex5_sh1_y_b_2_2) & ex5_sh1_z_b_21_21))
    ex5_sh1_24_24 <= (~((ex5_sh1_x_b_24_24 & ex5_sh1_y_b_3_3) & ex5_sh1_z_b_22_22))
    ex5_sh1_25_25 <= (~((ex5_sh1_x_b_25_25 & ex5_sh1_y_b_4_4) & ex5_sh1_z_b_23_23))
    ex5_sh1_26_26 <= (~((ex5_sh1_x_b_26_26 & ex5_sh1_y_b_5_5) & ex5_sh1_z_b_24_24))
    ex5_sh1_27_27 <= (~((ex5_sh1_x_b_27_27 & ex5_sh1_y_b_6_6) & ex5_sh1_z_b_25_25))
    ex5_sh1_28_28 <= (~((ex5_sh1_x_b_28_28 & ex5_sh1_y_b_7_7) & ex5_sh1_z_b_26_26))
    ex5_sh1_29_29 <= (~((ex5_sh1_x_b_29_29 & ex5_sh1_y_b_8_8) & ex5_sh1_z_b_27_27))
    ex5_sh1_30_30 <= (~((ex5_sh1_x_b_30_30 & ex5_sh1_y_b_9_9) & ex5_sh1_z_b_28_28))
    ex5_sh1_31_31 <= (~((ex5_sh1_x_b_31_31 & ex5_sh1_y_b_10_10) & ex5_sh1_z_b_29_29))
    ex5_sh1_32_32 <= (~((ex5_sh1_x_b_32_32 & ex5_sh1_y_b_11_11) & ex5_sh1_z_b_30_30))
    ex5_sh1_33_33 <= (~((ex5_sh1_x_b_33_33 & ex5_sh1_y_b_12_12) & ex5_sh1_z_b_31_31))
    ex5_sh1_34_34 <= (~((ex5_sh1_x_b_34_34 & ex5_sh1_y_b_13_13) & ex5_sh1_z_b_32_32))
    ex5_sh1_35_35 <= (~((ex5_sh1_x_b_35_35 & ex5_sh1_y_b_14_14) & ex5_sh1_z_b_33_33))
    ex5_sh1_36_36 <= (~((ex5_sh1_x_b_36_36 & ex5_sh1_y_b_15_15) & ex5_sh1_z_b_34_34))
    ex5_sh1_37_37 <= (~((ex5_sh1_x_b_37_37 & ex5_sh1_y_b_16_16) & ex5_sh1_z_b_35_35))
    ex5_sh1_38_38 <= (~((ex5_sh1_x_b_38_38 & ex5_sh1_y_b_17_17) & ex5_sh1_z_b_36_36))
    ex5_sh1_39_39 <= (~((ex5_sh1_x_b_39_39 & ex5_sh1_y_b_18_18) & ex5_sh1_z_b_37_37))
    ex5_sh1_40_40 <= (~((ex5_sh1_x_b_40_40 & ex5_sh1_y_b_19_19) & ex5_sh1_z_b_38_38))
    ex5_sh1_41_41 <= (~((ex5_sh1_x_b_41_41 & ex5_sh1_y_b_20_20) & ex5_sh1_z_b_39_39))
    ex5_sh1_42_42 <= (~((ex5_sh1_x_b_42_42 & ex5_sh1_y_b_21_21) & ex5_sh1_z_b_40_40))
    ex5_sh1_43_43 <= (~((ex5_sh1_x_b_43_43 & ex5_sh1_y_b_22_22) & ex5_sh1_z_b_41_41))
    ex5_sh1_44_44 <= (~((ex5_sh1_x_b_44_44 & ex5_sh1_y_b_23_23) & ex5_sh1_z_b_42_42))
    ex5_sh1_45_45 <= (~((ex5_sh1_x_b_45_45 & ex5_sh1_y_b_24_24) & ex5_sh1_z_b_43_43))
    ex5_sh1_46_46 <= (~((ex5_sh1_x_b_46_46 & ex5_sh1_y_b_25_25) & ex5_sh1_z_b_44_44))
    ex5_sh1_47_47 <= (~((ex5_sh1_x_b_47_47 & ex5_sh1_y_b_26_26) & ex5_sh1_z_b_45_45))
    ex5_sh1_48_48 <= (~((ex5_sh1_x_b_48_48 & ex5_sh1_y_b_27_27) & ex5_sh1_z_b_46_46))
    ex5_sh1_49_49 <= (~((ex5_sh1_x_b_49_49 & ex5_sh1_y_b_28_28) & ex5_sh1_z_b_47_47))
    ex5_sh1_50_50 <= (~((ex5_sh1_x_b_50_50 & ex5_sh1_y_b_29_29) & ex5_sh1_z_b_48_48))
    ex5_sh1_51_51 <= (~((ex5_sh1_x_b_51_51 & ex5_sh1_y_b_30_30) & ex5_sh1_z_b_49_49))
    ex5_sh1_52_52 <= (~((ex5_sh1_x_b_52_52 & ex5_sh1_y_b_31_31) & ex5_sh1_z_b_50_50))
    ex5_sh1_53_53 <= (~((ex5_sh1_x_b_53_53 & ex5_sh1_y_b_32_32) & ex5_sh1_z_b_51_51))
    ex5_sh1_54_54 <= (~((ex5_sh1_x_b_54_54 & ex5_sh1_y_b_33_33) & ex5_sh1_z_b_52_52))
    ex5_sh1_55_55 <= (~((ex5_sh1_x_b_55_55 & ex5_sh1_y_b_34_34) & ex5_sh1_z_b_53_53))
    ex5_sh1_56_56 <= (~(ex5_sh1_x_b_56_56 & ex5_sh1_y_b_35_35))
    ex5_sh1_57_57 <= (~(ex5_sh1_x_b_57_57 & ex5_sh1_y_b_36_36))
    ex5_sh1_58_58 <= (~(ex5_sh1_x_b_58_58 & ex5_sh1_y_b_37_37))
    ex5_sh1_59_59 <= (~(ex5_sh1_x_b_59_59 & ex5_sh1_y_b_38_38))
    ex5_sh1_60_60 <= (~(ex5_sh1_x_b_60_60 & ex5_sh1_y_b_39_39))
    ex5_sh1_61_61 <= (~(ex5_sh1_x_b_61_61 & ex5_sh1_y_b_40_40))
    ex5_sh1_62_62 <= (~(ex5_sh1_x_b_62_62 & ex5_sh1_y_b_41_41))
    ex5_sh1_63_63 <= (~(ex5_sh1_x_b_63_63 & ex5_sh1_y_b_42_42))
    ex5_sh1_64_64 <= (~(ex5_sh1_x_b_64_64 & ex5_sh1_y_b_43_43))
    ex5_sh1_65_65 <= (~(ex5_sh1_x_b_65_65 & ex5_sh1_y_b_44_44))
    ex5_sh1_66_66 <= (~(ex5_sh1_x_b_66_66 & ex5_sh1_y_b_45_45))
    ex5_sh1_67_67 <= (~(ex5_sh1_x_b_67_67 & ex5_sh1_y_b_46_46))
    ex5_sh1_68_68 <= (~(ex5_sh1_x_b_68_68 & ex5_sh1_y_b_47_47))
    ex5_sh1_69_69 <= (~(ex5_sh1_x_b_69_69 & ex5_sh1_y_b_48_48))
    ex5_sh1_70_70 <= (~(ex5_sh1_x_b_70_70 & ex5_sh1_y_b_49_49))
    ex5_sh1_71_71 <= (~(ex5_sh1_x_b_71_71 & ex5_sh1_y_b_50_50))
    ex5_sh1_72_72 <= (~(ex5_sh1_x_b_72_72 & ex5_sh1_y_b_51_51))
    ex5_sh1_73_73 <= (~(ex5_sh1_x_b_73_73 & ex5_sh1_y_b_52_52))
    ex5_sh1_74_74 <= (~(ex5_sh1_x_b_74_74 & ex5_sh1_y_b_53_53))
    ex5_sh1_75_75 <= (~(ex5_sh1_x_b_75_75 & ex5_sh1_y_b_54_54))
    ex5_sh1_76_76 <= (~(ex5_sh1_x_b_76_76 & ex5_sh1_y_b_55_55))
    ex5_sh1_77_77 <= (~(ex5_sh1_x_b_77_77 & ex5_sh1_y_b_56_56))
    ex5_sh1_78_78 <= (~(ex5_sh1_x_b_78_78 & ex5_sh1_y_b_57_57))
    ex5_sh1_79_79 <= (~(ex5_sh1_x_b_79_79 & ex5_sh1_y_b_58_58))
    ex5_sh1_80_80 <= (~(ex5_sh1_x_b_80_80 & ex5_sh1_y_b_59_59))
    ex5_sh1_81_81 <= (~(ex5_sh1_x_b_81_81 & ex5_sh1_y_b_60_60))
    ex5_sh1_82_82 <= (~(ex5_sh1_x_b_82_82 & ex5_sh1_y_b_61_61))
    ex5_sh1_83_83 <= (~(ex5_sh1_x_b_83_83 & ex5_sh1_y_b_62_62))
    ex5_sh1_84_84 <= (~(ex5_sh1_x_b_84_84 & ex5_sh1_y_b_63_63))
    ex5_sh1_85_85 <= (~((ex5_sh1_x_b_85_85 & ex5_sh1_y_b_64_64) & ex5_sh1_u_b_0_0))
    ex5_sh1_86_86 <= (~((ex5_sh1_x_b_86_86 & ex5_sh1_y_b_65_65) & ex5_sh1_u_b_1_1))
    ex5_sh1_87_87 <= (~((ex5_sh1_x_b_87_87 & ex5_sh1_y_b_66_66) & ex5_sh1_u_b_2_2))
    ex5_sh1_88_88 <= (~((ex5_sh1_x_b_88_88 & ex5_sh1_y_b_67_67) & ex5_sh1_u_b_3_3))
    ex5_sh1_89_89 <= (~((ex5_sh1_x_b_89_89 & ex5_sh1_y_b_68_68) & ex5_sh1_u_b_4_4))
    ex5_sh1_90_90 <= (~((ex5_sh1_x_b_90_90 & ex5_sh1_y_b_69_69) & ex5_sh1_u_b_5_5))
    ex5_sh1_91_91 <= (~((ex5_sh1_x_b_91_91 & ex5_sh1_y_b_70_70) & ex5_sh1_u_b_6_6))
    ex5_sh1_92_92 <= (~((ex5_sh1_x_b_92_92 & ex5_sh1_y_b_71_71) & ex5_sh1_u_b_7_7))
    ex5_sh1_93_93 <= (~((ex5_sh1_x_b_93_93 & ex5_sh1_y_b_72_72) & ex5_sh1_u_b_8_8))
    ex5_sh1_94_94 <= (~((ex5_sh1_x_b_94_94 & ex5_sh1_y_b_73_73) & ex5_sh1_u_b_9_9))
    ex5_sh1_95_95 <= (~((ex5_sh1_x_b_95_95 & ex5_sh1_y_b_74_74) & ex5_sh1_u_b_10_10))
    ex5_sh1_96_96 <= (~((ex5_sh1_x_b_96_96 & ex5_sh1_y_b_75_75) & ex5_sh1_u_b_11_11))
    ex5_sh1_97_97 <= (~((ex5_sh1_x_b_97_97 & ex5_sh1_y_b_76_76) & ex5_sh1_u_b_12_12))
    ex5_sh1_98_98 <= (~((ex5_sh1_x_b_98_98 & ex5_sh1_y_b_77_77) & ex5_sh1_u_b_13_13))
    ex5_sh1_99_99 <= (~((ex5_sh1_x_b_99_99 & ex5_sh1_y_b_78_78) & ex5_sh1_u_b_14_14))
    ex5_sh1_100_100 <= (~((ex5_sh1_x_b_100_100 & ex5_sh1_y_b_79_79) & ex5_sh1_u_b_15_15))
    ex5_sh1_101_101 <= (~((ex5_sh1_x_b_101_101 & ex5_sh1_y_b_80_80) & ex5_sh1_u_b_16_16))
    ex5_sh1_102_102 <= (~((ex5_sh1_x_b_102_102 & ex5_sh1_y_b_81_81) & ex5_sh1_u_b_17_17))
    ex5_sh1_103_103 <= (~((ex5_sh1_x_b_103_103 & ex5_sh1_y_b_82_82) & ex5_sh1_u_b_18_18))
    ex5_sh1_104_104 <= (~((ex5_sh1_x_b_104_104 & ex5_sh1_y_b_83_83) & ex5_sh1_u_b_19_19))
    ex5_sh1_105_105 <= (~((ex5_sh1_x_b_105_105 & ex5_sh1_y_b_84_84) & ex5_sh1_u_b_20_20))
    ex5_sh1_106_106 <= (~((ex5_sh1_x_b_106_106 & ex5_sh1_y_b_85_85) & ex5_sh1_u_b_21_21))
    ex5_sh1_107_107 <= (~((ex5_sh1_x_b_107_107 & ex5_sh1_y_b_86_86) & ex5_sh1_u_b_22_22))
    ex5_sh1_108_108 <= (~((ex5_sh1_x_b_108_108 & ex5_sh1_y_b_87_87) & ex5_sh1_u_b_23_23))
    ex5_sh1_109_109 <= (~((ex5_sh1_x_b_109_109 & ex5_sh1_y_b_88_88) & ex5_sh1_u_b_24_24))
    ex5_sh1_110_110 <= (~((ex5_sh1_x_b_110_110 & ex5_sh1_y_b_89_89) & ex5_sh1_u_b_25_25))
    ex5_sh1_111_111 <= (~((ex5_sh1_x_b_111_111 & ex5_sh1_y_b_90_90) & ex5_sh1_u_b_26_26))
    ex5_sh1_112_112 <= (~((ex5_sh1_x_b_112_112 & ex5_sh1_y_b_91_91) & ex5_sh1_u_b_27_27))
    ex5_sh1_113_113 <= (~((ex5_sh1_x_b_113_113 & ex5_sh1_y_b_92_92) & ex5_sh1_u_b_28_28))
    ex5_sh1_114_114 <= (~((ex5_sh1_x_b_114_114 & ex5_sh1_y_b_93_93) & ex5_sh1_u_b_29_29))
    ex5_sh1_115_115 <= (~((ex5_sh1_x_b_115_115 & ex5_sh1_y_b_94_94) & ex5_sh1_u_b_30_30))
    ex5_sh1_116_116 <= (~((ex5_sh1_x_b_116_116 & ex5_sh1_y_b_95_95) & ex5_sh1_u_b_31_31))
    ex5_sh1_117_117 <= (~((ex5_sh1_x_b_117_117 & ex5_sh1_y_b_96_96) & ex5_sh1_u_b_32_32))
    ex5_sh1_118_118 <= (~((ex5_sh1_x_b_118_118 & ex5_sh1_y_b_97_97) & ex5_sh1_u_b_33_33))
    ex5_sh1_119_119 <= (~((ex5_sh1_x_b_119_119 & ex5_sh1_y_b_98_98) & ex5_sh1_u_b_34_34))
    ex5_sh1_120_120 <= (~((lit(1, width: 1) & ex5_sh1_y_b_99_99) & ex5_sh1_u_b_35_35))
    ex5_sh1 <= cat(
      ex5_sh1_120_120, ex5_sh1_119_119, ex5_sh1_118_118, ex5_sh1_117_117, ex5_sh1_116_116,
      ex5_sh1_115_115, ex5_sh1_114_114, ex5_sh1_113_113, ex5_sh1_112_112, ex5_sh1_111_111,
      ex5_sh1_110_110, ex5_sh1_109_109, ex5_sh1_108_108, ex5_sh1_107_107, ex5_sh1_106_106,
      ex5_sh1_105_105, ex5_sh1_104_104, ex5_sh1_103_103, ex5_sh1_102_102, ex5_sh1_101_101,
      ex5_sh1_100_100, ex5_sh1_99_99, ex5_sh1_98_98, ex5_sh1_97_97, ex5_sh1_96_96, ex5_sh1_95_95,
      ex5_sh1_94_94, ex5_sh1_93_93, ex5_sh1_92_92, ex5_sh1_91_91, ex5_sh1_90_90, ex5_sh1_89_89,
      ex5_sh1_88_88, ex5_sh1_87_87, ex5_sh1_86_86, ex5_sh1_85_85, ex5_sh1_84_84, ex5_sh1_83_83,
      ex5_sh1_82_82, ex5_sh1_81_81, ex5_sh1_80_80, ex5_sh1_79_79, ex5_sh1_78_78, ex5_sh1_77_77,
      ex5_sh1_76_76, ex5_sh1_75_75, ex5_sh1_74_74, ex5_sh1_73_73, ex5_sh1_72_72, ex5_sh1_71_71,
      ex5_sh1_70_70, ex5_sh1_69_69, ex5_sh1_68_68, ex5_sh1_67_67, ex5_sh1_66_66, ex5_sh1_65_65,
      ex5_sh1_64_64, ex5_sh1_63_63, ex5_sh1_62_62, ex5_sh1_61_61, ex5_sh1_60_60, ex5_sh1_59_59,
      ex5_sh1_58_58, ex5_sh1_57_57, ex5_sh1_56_56, ex5_sh1_55_55, ex5_sh1_54_54, ex5_sh1_53_53,
      ex5_sh1_52_52, ex5_sh1_51_51, ex5_sh1_50_50, ex5_sh1_49_49, ex5_sh1_48_48, ex5_sh1_47_47,
      ex5_sh1_46_46, ex5_sh1_45_45, ex5_sh1_44_44, ex5_sh1_43_43, ex5_sh1_42_42, ex5_sh1_41_41,
      ex5_sh1_40_40, ex5_sh1_39_39, ex5_sh1_38_38, ex5_sh1_37_37, ex5_sh1_36_36, ex5_sh1_35_35,
      ex5_sh1_34_34, ex5_sh1_33_33, ex5_sh1_32_32, ex5_sh1_31_31, ex5_sh1_30_30, ex5_sh1_29_29,
      ex5_sh1_28_28, ex5_sh1_27_27, ex5_sh1_26_26, ex5_sh1_25_25, ex5_sh1_24_24, ex5_sh1_23_23,
      ex5_sh1_22_22, ex5_sh1_21_21, ex5_sh1_20_20, ex5_sh1_19_19, ex5_sh1_18_18, ex5_sh1_17_17,
      ex5_sh1_16_16, ex5_sh1_15_15, ex5_sh1_14_14, ex5_sh1_13_13, ex5_sh1_12_12, ex5_sh1_11_11,
      ex5_sh1_10_10, ex5_sh1_9_9, ex5_sh1_8_8, ex5_sh1_7_7, ex5_sh1_6_6, ex5_sh1_5_5, ex5_sh1_4_4,
      ex5_sh1_3_3, ex5_sh1_2_2, ex5_sh1_1_1, ex5_sh1_0_0
    )
    ex5_sh2_x_b_0_0 <= (~((ex5_sh1_48_48 & ex5_shctl_16_3_3) | (ex5_sh1_32_32 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_1_1 <= (~((ex5_sh1_49_49 & ex5_shctl_16_3_3) | (ex5_sh1_33_33 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_2_2 <= (~((ex5_sh1_50_50 & ex5_shctl_16_3_3) | (ex5_sh1_34_34 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_3_3 <= (~((ex5_sh1_51_51 & ex5_shctl_16_3_3) | (ex5_sh1_35_35 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_4_4 <= (~((ex5_sh1_52_52 & ex5_shctl_16_3_3) | (ex5_sh1_36_36 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_5_5 <= (~((ex5_sh1_53_53 & ex5_shctl_16_3_3) | (ex5_sh1_37_37 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_6_6 <= (~((ex5_sh1_54_54 & ex5_shctl_16_3_3) | (ex5_sh1_38_38 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_7_7 <= (~((ex5_sh1_55_55 & ex5_shctl_16_3_3) | (ex5_sh1_39_39 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_8_8 <= (~((ex5_sh1_56_56 & ex5_shctl_16_3_3) | (ex5_sh1_40_40 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_9_9 <= (~((ex5_sh1_57_57 & ex5_shctl_16_3_3) | (ex5_sh1_41_41 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_10_10 <= (~((ex5_sh1_58_58 & ex5_shctl_16_3_3) | (ex5_sh1_42_42 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_11_11 <= (~((ex5_sh1_59_59 & ex5_shctl_16_3_3) | (ex5_sh1_43_43 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_12_12 <= (~((ex5_sh1_60_60 & ex5_shctl_16_3_3) | (ex5_sh1_44_44 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_13_13 <= (~((ex5_sh1_61_61 & ex5_shctl_16_3_3) | (ex5_sh1_45_45 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_14_14 <= (~((ex5_sh1_62_62 & ex5_shctl_16_3_3) | (ex5_sh1_46_46 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_15_15 <= (~((ex5_sh1_63_63 & ex5_shctl_16_3_3) | (ex5_sh1_47_47 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_16_16 <= (~((ex5_sh1_64_64 & ex5_shctl_16_3_3) | (ex5_sh1_48_48 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_17_17 <= (~((ex5_sh1_65_65 & ex5_shctl_16_3_3) | (ex5_sh1_49_49 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_18_18 <= (~((ex5_sh1_66_66 & ex5_shctl_16_3_3) | (ex5_sh1_50_50 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_19_19 <= (~((ex5_sh1_67_67 & ex5_shctl_16_3_3) | (ex5_sh1_51_51 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_20_20 <= (~((ex5_sh1_68_68 & ex5_shctl_16_3_3) | (ex5_sh1_52_52 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_21_21 <= (~((ex5_sh1_69_69 & ex5_shctl_16_3_3) | (ex5_sh1_53_53 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_22_22 <= (~((ex5_sh1_70_70 & ex5_shctl_16_3_3) | (ex5_sh1_54_54 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_23_23 <= (~((ex5_sh1_71_71 & ex5_shctl_16_3_3) | (ex5_sh1_55_55 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_24_24 <= (~((ex5_sh1_72_72 & ex5_shctl_16_3_3) | (ex5_sh1_56_56 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_25_25 <= (~((ex5_sh1_73_73 & ex5_shctl_16_3_3) | (ex5_sh1_57_57 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_26_26 <= (~((ex5_sh1_74_74 & ex5_shctl_16_3_3) | (ex5_sh1_58_58 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_27_27 <= (~((ex5_sh1_75_75 & ex5_shctl_16_3_3) | (ex5_sh1_59_59 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_28_28 <= (~((ex5_sh1_76_76 & ex5_shctl_16_3_3) | (ex5_sh1_60_60 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_29_29 <= (~((ex5_sh1_77_77 & ex5_shctl_16_3_3) | (ex5_sh1_61_61 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_30_30 <= (~((ex5_sh1_78_78 & ex5_shctl_16_3_3) | (ex5_sh1_62_62 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_31_31 <= (~((ex5_sh1_79_79 & ex5_shctl_16_3_3) | (ex5_sh1_63_63 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_32_32 <= (~((ex5_sh1_80_80 & ex5_shctl_16_3_3) | (ex5_sh1_64_64 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_33_33 <= (~((ex5_sh1_81_81 & ex5_shctl_16_3_3) | (ex5_sh1_65_65 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_34_34 <= (~((ex5_sh1_82_82 & ex5_shctl_16_3_3) | (ex5_sh1_66_66 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_35_35 <= (~((ex5_sh1_83_83 & ex5_shctl_16_3_3) | (ex5_sh1_67_67 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_36_36 <= (~((ex5_sh1_84_84 & ex5_shctl_16_3_3) | (ex5_sh1_68_68 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_37_37 <= (~((ex5_sh1_85_85 & ex5_shctl_16_3_3) | (ex5_sh1_69_69 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_38_38 <= (~((ex5_sh1_86_86 & ex5_shctl_16_3_3) | (ex5_sh1_70_70 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_39_39 <= (~((ex5_sh1_87_87 & ex5_shctl_16_3_3) | (ex5_sh1_71_71 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_40_40 <= (~((ex5_sh1_88_88 & ex5_shctl_16_3_3) | (ex5_sh1_72_72 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_41_41 <= (~((ex5_sh1_89_89 & ex5_shctl_16_3_3) | (ex5_sh1_73_73 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_42_42 <= (~((ex5_sh1_90_90 & ex5_shctl_16_3_3) | (ex5_sh1_74_74 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_43_43 <= (~((ex5_sh1_91_91 & ex5_shctl_16_3_3) | (ex5_sh1_75_75 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_44_44 <= (~((ex5_sh1_92_92 & ex5_shctl_16_3_3) | (ex5_sh1_76_76 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_45_45 <= (~((ex5_sh1_93_93 & ex5_shctl_16_3_3) | (ex5_sh1_77_77 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_46_46 <= (~((ex5_sh1_94_94 & ex5_shctl_16_3_3) | (ex5_sh1_78_78 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_47_47 <= (~((ex5_sh1_95_95 & ex5_shctl_16_3_3) | (ex5_sh1_79_79 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_48_48 <= (~((ex5_sh1_96_96 & ex5_shctl_16_3_3) | (ex5_sh1_80_80 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_49_49 <= (~((ex5_sh1_97_97 & ex5_shctl_16_3_3) | (ex5_sh1_81_81 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_50_50 <= (~((ex5_sh1_98_98 & ex5_shctl_16_3_3) | (ex5_sh1_82_82 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_51_51 <= (~((ex5_sh1_99_99 & ex5_shctl_16_3_3) | (ex5_sh1_83_83 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_52_52 <= (~((ex5_sh1_100_100 & ex5_shctl_16_3_3) | (ex5_sh1_84_84 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_53_53 <= (~((ex5_sh1_101_101 & ex5_shctl_16_3_3) | (ex5_sh1_85_85 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_54_54 <= (~((ex5_sh1_102_102 & ex5_shctl_16_3_3) | (ex5_sh1_86_86 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_55_55 <= (~((ex5_sh1_103_103 & ex5_shctl_16_3_3) | (ex5_sh1_87_87 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_56_56 <= (~((ex5_sh1_104_104 & ex5_shctl_16_3_3) | (ex5_sh1_88_88 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_57_57 <= (~((ex5_sh1_105_105 & ex5_shctl_16_3_3) | (ex5_sh1_89_89 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_58_58 <= (~((ex5_sh1_106_106 & ex5_shctl_16_3_3) | (ex5_sh1_90_90 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_59_59 <= (~((ex5_sh1_107_107 & ex5_shctl_16_3_3) | (ex5_sh1_91_91 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_60_60 <= (~((ex5_sh1_108_108 & ex5_shctl_16_3_3) | (ex5_sh1_92_92 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_61_61 <= (~((ex5_sh1_109_109 & ex5_shctl_16_3_3) | (ex5_sh1_93_93 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_62_62 <= (~((ex5_sh1_110_110 & ex5_shctl_16_3_3) | (ex5_sh1_94_94 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_63_63 <= (~((ex5_sh1_111_111 & ex5_shctl_16_3_3) | (ex5_sh1_95_95 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_64_64 <= (~((ex5_sh1_112_112 & ex5_shctl_16_3_3) | (ex5_sh1_96_96 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_65_65 <= (~((ex5_sh1_113_113 & ex5_shctl_16_3_3) | (ex5_sh1_97_97 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_66_66 <= (~((ex5_sh1_114_114 & ex5_shctl_16_3_3) | (ex5_sh1_98_98 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_67_67 <= (~((ex5_sh1_115_115 & ex5_shctl_16_3_3) | (ex5_sh1_99_99 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_68_68 <= (~((ex5_sh1_116_116 & ex5_shctl_16_3_3) | (ex5_sh1_100_100 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_69_69 <= (~((ex5_sh1_117_117 & ex5_shctl_16_3_3) | (ex5_sh1_101_101 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_70_70 <= (~((ex5_sh1_118_118 & ex5_shctl_16_3_3) | (ex5_sh1_102_102 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_71_71 <= (~((ex5_sh1_119_119 & ex5_shctl_16_3_3) | (ex5_sh1_103_103 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b_72_72 <= (~((ex5_sh1_120_120 & ex5_shctl_16_3_3) | (ex5_sh1_104_104 & ex5_shctl_16_2_2)))
    ex5_sh2_x_b <= cat(
      ex5_sh2_x_b_72_72, ex5_sh2_x_b_71_71, ex5_sh2_x_b_70_70, ex5_sh2_x_b_69_69, ex5_sh2_x_b_68_68,
      ex5_sh2_x_b_67_67, ex5_sh2_x_b_66_66, ex5_sh2_x_b_65_65, ex5_sh2_x_b_64_64, ex5_sh2_x_b_63_63,
      ex5_sh2_x_b_62_62, ex5_sh2_x_b_61_61, ex5_sh2_x_b_60_60, ex5_sh2_x_b_59_59, ex5_sh2_x_b_58_58,
      ex5_sh2_x_b_57_57, ex5_sh2_x_b_56_56, ex5_sh2_x_b_55_55, ex5_sh2_x_b_54_54, ex5_sh2_x_b_53_53,
      ex5_sh2_x_b_52_52, ex5_sh2_x_b_51_51, ex5_sh2_x_b_50_50, ex5_sh2_x_b_49_49, ex5_sh2_x_b_48_48,
      ex5_sh2_x_b_47_47, ex5_sh2_x_b_46_46, ex5_sh2_x_b_45_45, ex5_sh2_x_b_44_44, ex5_sh2_x_b_43_43,
      ex5_sh2_x_b_42_42, ex5_sh2_x_b_41_41, ex5_sh2_x_b_40_40, ex5_sh2_x_b_39_39, ex5_sh2_x_b_38_38,
      ex5_sh2_x_b_37_37, ex5_sh2_x_b_36_36, ex5_sh2_x_b_35_35, ex5_sh2_x_b_34_34, ex5_sh2_x_b_33_33,
      ex5_sh2_x_b_32_32, ex5_sh2_x_b_31_31, ex5_sh2_x_b_30_30, ex5_sh2_x_b_29_29, ex5_sh2_x_b_28_28,
      ex5_sh2_x_b_27_27, ex5_sh2_x_b_26_26, ex5_sh2_x_b_25_25, ex5_sh2_x_b_24_24, ex5_sh2_x_b_23_23,
      ex5_sh2_x_b_22_22, ex5_sh2_x_b_21_21, ex5_sh2_x_b_20_20, ex5_sh2_x_b_19_19, ex5_sh2_x_b_18_18,
      ex5_sh2_x_b_17_17, ex5_sh2_x_b_16_16, ex5_sh2_x_b_15_15, ex5_sh2_x_b_14_14, ex5_sh2_x_b_13_13,
      ex5_sh2_x_b_12_12, ex5_sh2_x_b_11_11, ex5_sh2_x_b_10_10, ex5_sh2_x_b_9_9, ex5_sh2_x_b_8_8,
      ex5_sh2_x_b_7_7, ex5_sh2_x_b_6_6, ex5_sh2_x_b_5_5, ex5_sh2_x_b_4_4, ex5_sh2_x_b_3_3,
      ex5_sh2_x_b_2_2, ex5_sh2_x_b_1_1, ex5_sh2_x_b_0_0
    )
    ex5_sh2_y_b_0_0 <= (~((ex5_sh1_16_16 & ex5_shctl_16_1_1) | (ex5_sh1_0_0 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_1_1 <= (~((ex5_sh1_17_17 & ex5_shctl_16_1_1) | (ex5_sh1_1_1 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_2_2 <= (~((ex5_sh1_18_18 & ex5_shctl_16_1_1) | (ex5_sh1_2_2 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_3_3 <= (~((ex5_sh1_19_19 & ex5_shctl_16_1_1) | (ex5_sh1_3_3 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_4_4 <= (~((ex5_sh1_20_20 & ex5_shctl_16_1_1) | (ex5_sh1_4_4 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_5_5 <= (~((ex5_sh1_21_21 & ex5_shctl_16_1_1) | (ex5_sh1_5_5 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_6_6 <= (~((ex5_sh1_22_22 & ex5_shctl_16_1_1) | (ex5_sh1_6_6 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_7_7 <= (~((ex5_sh1_23_23 & ex5_shctl_16_1_1) | (ex5_sh1_7_7 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_8_8 <= (~((ex5_sh1_24_24 & ex5_shctl_16_1_1) | (ex5_sh1_8_8 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_9_9 <= (~((ex5_sh1_25_25 & ex5_shctl_16_1_1) | (ex5_sh1_9_9 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_10_10 <= (~((ex5_sh1_26_26 & ex5_shctl_16_1_1) | (ex5_sh1_10_10 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_11_11 <= (~((ex5_sh1_27_27 & ex5_shctl_16_1_1) | (ex5_sh1_11_11 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_12_12 <= (~((ex5_sh1_28_28 & ex5_shctl_16_1_1) | (ex5_sh1_12_12 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_13_13 <= (~((ex5_sh1_29_29 & ex5_shctl_16_1_1) | (ex5_sh1_13_13 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_14_14 <= (~((ex5_sh1_30_30 & ex5_shctl_16_1_1) | (ex5_sh1_14_14 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_15_15 <= (~((ex5_sh1_31_31 & ex5_shctl_16_1_1) | (ex5_sh1_15_15 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_16_16 <= (~((ex5_sh1_32_32 & ex5_shctl_16_1_1) | (ex5_sh1_16_16 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_17_17 <= (~((ex5_sh1_33_33 & ex5_shctl_16_1_1) | (ex5_sh1_17_17 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_18_18 <= (~((ex5_sh1_34_34 & ex5_shctl_16_1_1) | (ex5_sh1_18_18 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_19_19 <= (~((ex5_sh1_35_35 & ex5_shctl_16_1_1) | (ex5_sh1_19_19 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_20_20 <= (~((ex5_sh1_36_36 & ex5_shctl_16_1_1) | (ex5_sh1_20_20 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_21_21 <= (~((ex5_sh1_37_37 & ex5_shctl_16_1_1) | (ex5_sh1_21_21 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_22_22 <= (~((ex5_sh1_38_38 & ex5_shctl_16_1_1) | (ex5_sh1_22_22 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_23_23 <= (~((ex5_sh1_39_39 & ex5_shctl_16_1_1) | (ex5_sh1_23_23 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_24_24 <= (~((ex5_sh1_40_40 & ex5_shctl_16_1_1) | (ex5_sh1_24_24 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_25_25 <= (~((ex5_sh1_41_41 & ex5_shctl_16_1_1) | (ex5_sh1_25_25 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_26_26 <= (~((ex5_sh1_42_42 & ex5_shctl_16_1_1) | (ex5_sh1_26_26 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_27_27 <= (~((ex5_sh1_43_43 & ex5_shctl_16_1_1) | (ex5_sh1_27_27 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_28_28 <= (~((ex5_sh1_44_44 & ex5_shctl_16_1_1) | (ex5_sh1_28_28 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_29_29 <= (~((ex5_sh1_45_45 & ex5_shctl_16_1_1) | (ex5_sh1_29_29 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_30_30 <= (~((ex5_sh1_46_46 & ex5_shctl_16_1_1) | (ex5_sh1_30_30 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_31_31 <= (~((ex5_sh1_47_47 & ex5_shctl_16_1_1) | (ex5_sh1_31_31 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_32_32 <= (~((ex5_sh1_48_48 & ex5_shctl_16_1_1) | (ex5_sh1_32_32 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_33_33 <= (~((ex5_sh1_49_49 & ex5_shctl_16_1_1) | (ex5_sh1_33_33 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_34_34 <= (~((ex5_sh1_50_50 & ex5_shctl_16_1_1) | (ex5_sh1_34_34 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_35_35 <= (~((ex5_sh1_51_51 & ex5_shctl_16_1_1) | (ex5_sh1_35_35 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_36_36 <= (~((ex5_sh1_52_52 & ex5_shctl_16_1_1) | (ex5_sh1_36_36 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_37_37 <= (~((ex5_sh1_53_53 & ex5_shctl_16_1_1) | (ex5_sh1_37_37 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_38_38 <= (~((ex5_sh1_54_54 & ex5_shctl_16_1_1) | (ex5_sh1_38_38 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_39_39 <= (~((ex5_sh1_55_55 & ex5_shctl_16_1_1) | (ex5_sh1_39_39 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_40_40 <= (~((ex5_sh1_56_56 & ex5_shctl_16_1_1) | (ex5_sh1_40_40 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_41_41 <= (~((ex5_sh1_57_57 & ex5_shctl_16_1_1) | (ex5_sh1_41_41 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_42_42 <= (~((ex5_sh1_58_58 & ex5_shctl_16_1_1) | (ex5_sh1_42_42 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_43_43 <= (~((ex5_sh1_59_59 & ex5_shctl_16_1_1) | (ex5_sh1_43_43 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_44_44 <= (~((ex5_sh1_60_60 & ex5_shctl_16_1_1) | (ex5_sh1_44_44 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_45_45 <= (~((ex5_sh1_61_61 & ex5_shctl_16_1_1) | (ex5_sh1_45_45 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_46_46 <= (~((ex5_sh1_62_62 & ex5_shctl_16_1_1) | (ex5_sh1_46_46 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_47_47 <= (~((ex5_sh1_63_63 & ex5_shctl_16_1_1) | (ex5_sh1_47_47 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_48_48 <= (~((ex5_sh1_64_64 & ex5_shctl_16_1_1) | (ex5_sh1_48_48 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_49_49 <= (~((ex5_sh1_65_65 & ex5_shctl_16_1_1) | (ex5_sh1_49_49 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_50_50 <= (~((ex5_sh1_66_66 & ex5_shctl_16_1_1) | (ex5_sh1_50_50 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_51_51 <= (~((ex5_sh1_67_67 & ex5_shctl_16_1_1) | (ex5_sh1_51_51 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_52_52 <= (~((ex5_sh1_68_68 & ex5_shctl_16_1_1) | (ex5_sh1_52_52 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_53_53 <= (~((ex5_sh1_69_69 & ex5_shctl_16_1_1) | (ex5_sh1_53_53 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_54_54 <= (~((ex5_sh1_70_70 & ex5_shctl_16_1_1) | (ex5_sh1_54_54 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_55_55 <= (~((ex5_sh1_71_71 & ex5_shctl_16_1_1) | (ex5_sh1_55_55 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_56_56 <= (~((ex5_sh1_72_72 & ex5_shctl_16_1_1) | (ex5_sh1_56_56 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_57_57 <= (~((ex5_sh1_73_73 & ex5_shctl_16_1_1) | (ex5_sh1_57_57 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_58_58 <= (~((ex5_sh1_74_74 & ex5_shctl_16_1_1) | (ex5_sh1_58_58 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_59_59 <= (~((ex5_sh1_75_75 & ex5_shctl_16_1_1) | (ex5_sh1_59_59 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_60_60 <= (~((ex5_sh1_76_76 & ex5_shctl_16_1_1) | (ex5_sh1_60_60 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_61_61 <= (~((ex5_sh1_77_77 & ex5_shctl_16_1_1) | (ex5_sh1_61_61 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_62_62 <= (~((ex5_sh1_78_78 & ex5_shctl_16_1_1) | (ex5_sh1_62_62 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_63_63 <= (~((ex5_sh1_79_79 & ex5_shctl_16_1_1) | (ex5_sh1_63_63 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_64_64 <= (~((ex5_sh1_80_80 & ex5_shctl_16_1_1) | (ex5_sh1_64_64 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_65_65 <= (~((ex5_sh1_81_81 & ex5_shctl_16_1_1) | (ex5_sh1_65_65 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_66_66 <= (~((ex5_sh1_82_82 & ex5_shctl_16_1_1) | (ex5_sh1_66_66 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_67_67 <= (~((ex5_sh1_83_83 & ex5_shctl_16_1_1) | (ex5_sh1_67_67 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_68_68 <= (~((ex5_sh1_84_84 & ex5_shctl_16_1_1) | (ex5_sh1_68_68 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_69_69 <= (~((ex5_sh1_85_85 & ex5_shctl_16_1_1) | (ex5_sh1_69_69 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_70_70 <= (~((ex5_sh1_86_86 & ex5_shctl_16_1_1) | (ex5_sh1_70_70 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_71_71 <= (~((ex5_sh1_87_87 & ex5_shctl_16_1_1) | (ex5_sh1_71_71 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b_72_72 <= (~((ex5_sh1_88_88 & ex5_shctl_16_1_1) | (ex5_sh1_72_72 & ex5_shctl_16_0_0)))
    ex5_sh2_y_b <= cat(
      ex5_sh2_y_b_72_72, ex5_sh2_y_b_71_71, ex5_sh2_y_b_70_70, ex5_sh2_y_b_69_69, ex5_sh2_y_b_68_68,
      ex5_sh2_y_b_67_67, ex5_sh2_y_b_66_66, ex5_sh2_y_b_65_65, ex5_sh2_y_b_64_64, ex5_sh2_y_b_63_63,
      ex5_sh2_y_b_62_62, ex5_sh2_y_b_61_61, ex5_sh2_y_b_60_60, ex5_sh2_y_b_59_59, ex5_sh2_y_b_58_58,
      ex5_sh2_y_b_57_57, ex5_sh2_y_b_56_56, ex5_sh2_y_b_55_55, ex5_sh2_y_b_54_54, ex5_sh2_y_b_53_53,
      ex5_sh2_y_b_52_52, ex5_sh2_y_b_51_51, ex5_sh2_y_b_50_50, ex5_sh2_y_b_49_49, ex5_sh2_y_b_48_48,
      ex5_sh2_y_b_47_47, ex5_sh2_y_b_46_46, ex5_sh2_y_b_45_45, ex5_sh2_y_b_44_44, ex5_sh2_y_b_43_43,
      ex5_sh2_y_b_42_42, ex5_sh2_y_b_41_41, ex5_sh2_y_b_40_40, ex5_sh2_y_b_39_39, ex5_sh2_y_b_38_38,
      ex5_sh2_y_b_37_37, ex5_sh2_y_b_36_36, ex5_sh2_y_b_35_35, ex5_sh2_y_b_34_34, ex5_sh2_y_b_33_33,
      ex5_sh2_y_b_32_32, ex5_sh2_y_b_31_31, ex5_sh2_y_b_30_30, ex5_sh2_y_b_29_29, ex5_sh2_y_b_28_28,
      ex5_sh2_y_b_27_27, ex5_sh2_y_b_26_26, ex5_sh2_y_b_25_25, ex5_sh2_y_b_24_24, ex5_sh2_y_b_23_23,
      ex5_sh2_y_b_22_22, ex5_sh2_y_b_21_21, ex5_sh2_y_b_20_20, ex5_sh2_y_b_19_19, ex5_sh2_y_b_18_18,
      ex5_sh2_y_b_17_17, ex5_sh2_y_b_16_16, ex5_sh2_y_b_15_15, ex5_sh2_y_b_14_14, ex5_sh2_y_b_13_13,
      ex5_sh2_y_b_12_12, ex5_sh2_y_b_11_11, ex5_sh2_y_b_10_10, ex5_sh2_y_b_9_9, ex5_sh2_y_b_8_8,
      ex5_sh2_y_b_7_7, ex5_sh2_y_b_6_6, ex5_sh2_y_b_5_5, ex5_sh2_y_b_4_4, ex5_sh2_y_b_3_3,
      ex5_sh2_y_b_2_2, ex5_sh2_y_b_1_1, ex5_sh2_y_b_0_0
    )
    ex5_sh2_0_0 <= (~(ex5_sh2_x_b_0_0 & ex5_sh2_y_b_0_0))
    ex5_sh2_1_1 <= (~(ex5_sh2_x_b_1_1 & ex5_sh2_y_b_1_1))
    ex5_sh2_2_2 <= (~(ex5_sh2_x_b_2_2 & ex5_sh2_y_b_2_2))
    ex5_sh2_3_3 <= (~(ex5_sh2_x_b_3_3 & ex5_sh2_y_b_3_3))
    ex5_sh2_4_4 <= (~(ex5_sh2_x_b_4_4 & ex5_sh2_y_b_4_4))
    ex5_sh2_5_5 <= (~(ex5_sh2_x_b_5_5 & ex5_sh2_y_b_5_5))
    ex5_sh2_6_6 <= (~(ex5_sh2_x_b_6_6 & ex5_sh2_y_b_6_6))
    ex5_sh2_7_7 <= (~(ex5_sh2_x_b_7_7 & ex5_sh2_y_b_7_7))
    ex5_sh2_8_8 <= (~(ex5_sh2_x_b_8_8 & ex5_sh2_y_b_8_8))
    ex5_sh2_9_9 <= (~(ex5_sh2_x_b_9_9 & ex5_sh2_y_b_9_9))
    ex5_sh2_10_10 <= (~(ex5_sh2_x_b_10_10 & ex5_sh2_y_b_10_10))
    ex5_sh2_11_11 <= (~(ex5_sh2_x_b_11_11 & ex5_sh2_y_b_11_11))
    ex5_sh2_12_12 <= (~(ex5_sh2_x_b_12_12 & ex5_sh2_y_b_12_12))
    ex5_sh2_13_13 <= (~(ex5_sh2_x_b_13_13 & ex5_sh2_y_b_13_13))
    ex5_sh2_14_14 <= (~(ex5_sh2_x_b_14_14 & ex5_sh2_y_b_14_14))
    ex5_sh2_15_15 <= (~(ex5_sh2_x_b_15_15 & ex5_sh2_y_b_15_15))
    ex5_sh2_16_16 <= (~(ex5_sh2_x_b_16_16 & ex5_sh2_y_b_16_16))
    ex5_sh2_17_17 <= (~(ex5_sh2_x_b_17_17 & ex5_sh2_y_b_17_17))
    ex5_sh2_18_18 <= (~(ex5_sh2_x_b_18_18 & ex5_sh2_y_b_18_18))
    ex5_sh2_19_19 <= (~(ex5_sh2_x_b_19_19 & ex5_sh2_y_b_19_19))
    ex5_sh2_20_20 <= (~(ex5_sh2_x_b_20_20 & ex5_sh2_y_b_20_20))
    ex5_sh2_21_21 <= (~(ex5_sh2_x_b_21_21 & ex5_sh2_y_b_21_21))
    ex5_sh2_22_22 <= (~(ex5_sh2_x_b_22_22 & ex5_sh2_y_b_22_22))
    ex5_sh2_23_23 <= (~(ex5_sh2_x_b_23_23 & ex5_sh2_y_b_23_23))
    ex5_sh2_24_24 <= (~(ex5_sh2_x_b_24_24 & ex5_sh2_y_b_24_24))
    ex5_sh2_25_25 <= (~(ex5_sh2_x_b_25_25 & ex5_sh2_y_b_25_25))
    ex5_sh2_26_26 <= (~(ex5_sh2_x_b_26_26 & ex5_sh2_y_b_26_26))
    ex5_sh2_27_27 <= (~(ex5_sh2_x_b_27_27 & ex5_sh2_y_b_27_27))
    ex5_sh2_28_28 <= (~(ex5_sh2_x_b_28_28 & ex5_sh2_y_b_28_28))
    ex5_sh2_29_29 <= (~(ex5_sh2_x_b_29_29 & ex5_sh2_y_b_29_29))
    ex5_sh2_30_30 <= (~(ex5_sh2_x_b_30_30 & ex5_sh2_y_b_30_30))
    ex5_sh2_31_31 <= (~(ex5_sh2_x_b_31_31 & ex5_sh2_y_b_31_31))
    ex5_sh2_32_32 <= (~(ex5_sh2_x_b_32_32 & ex5_sh2_y_b_32_32))
    ex5_sh2_33_33 <= (~(ex5_sh2_x_b_33_33 & ex5_sh2_y_b_33_33))
    ex5_sh2_34_34 <= (~(ex5_sh2_x_b_34_34 & ex5_sh2_y_b_34_34))
    ex5_sh2_35_35 <= (~(ex5_sh2_x_b_35_35 & ex5_sh2_y_b_35_35))
    ex5_sh2_36_36 <= (~(ex5_sh2_x_b_36_36 & ex5_sh2_y_b_36_36))
    ex5_sh2_37_37 <= (~(ex5_sh2_x_b_37_37 & ex5_sh2_y_b_37_37))
    ex5_sh2_38_38 <= (~(ex5_sh2_x_b_38_38 & ex5_sh2_y_b_38_38))
    ex5_sh2_39_39 <= (~(ex5_sh2_x_b_39_39 & ex5_sh2_y_b_39_39))
    ex5_sh2_40_40 <= (~(ex5_sh2_x_b_40_40 & ex5_sh2_y_b_40_40))
    ex5_sh2_41_41 <= (~(ex5_sh2_x_b_41_41 & ex5_sh2_y_b_41_41))
    ex5_sh2_42_42 <= (~(ex5_sh2_x_b_42_42 & ex5_sh2_y_b_42_42))
    ex5_sh2_43_43 <= (~(ex5_sh2_x_b_43_43 & ex5_sh2_y_b_43_43))
    ex5_sh2_44_44 <= (~(ex5_sh2_x_b_44_44 & ex5_sh2_y_b_44_44))
    ex5_sh2_45_45 <= (~(ex5_sh2_x_b_45_45 & ex5_sh2_y_b_45_45))
    ex5_sh2_46_46 <= (~(ex5_sh2_x_b_46_46 & ex5_sh2_y_b_46_46))
    ex5_sh2_47_47 <= (~(ex5_sh2_x_b_47_47 & ex5_sh2_y_b_47_47))
    ex5_sh2_48_48 <= (~(ex5_sh2_x_b_48_48 & ex5_sh2_y_b_48_48))
    ex5_sh2_49_49 <= (~(ex5_sh2_x_b_49_49 & ex5_sh2_y_b_49_49))
    ex5_sh2_50_50 <= (~(ex5_sh2_x_b_50_50 & ex5_sh2_y_b_50_50))
    ex5_sh2_51_51 <= (~(ex5_sh2_x_b_51_51 & ex5_sh2_y_b_51_51))
    ex5_sh2_52_52 <= (~(ex5_sh2_x_b_52_52 & ex5_sh2_y_b_52_52))
    ex5_sh2_53_53 <= (~(ex5_sh2_x_b_53_53 & ex5_sh2_y_b_53_53))
    ex5_sh2_54_54 <= (~(ex5_sh2_x_b_54_54 & ex5_sh2_y_b_54_54))
    ex5_sh2_55_55 <= (~(ex5_sh2_x_b_55_55 & ex5_sh2_y_b_55_55))
    ex5_sh2_56_56 <= (~(ex5_sh2_x_b_56_56 & ex5_sh2_y_b_56_56))
    ex5_sh2_57_57 <= (~(ex5_sh2_x_b_57_57 & ex5_sh2_y_b_57_57))
    ex5_sh2_58_58 <= (~(ex5_sh2_x_b_58_58 & ex5_sh2_y_b_58_58))
    ex5_sh2_59_59 <= (~(ex5_sh2_x_b_59_59 & ex5_sh2_y_b_59_59))
    ex5_sh2_60_60 <= (~(ex5_sh2_x_b_60_60 & ex5_sh2_y_b_60_60))
    ex5_sh2_61_61 <= (~(ex5_sh2_x_b_61_61 & ex5_sh2_y_b_61_61))
    ex5_sh2_62_62 <= (~(ex5_sh2_x_b_62_62 & ex5_sh2_y_b_62_62))
    ex5_sh2_63_63 <= (~(ex5_sh2_x_b_63_63 & ex5_sh2_y_b_63_63))
    ex5_sh2_64_64 <= (~(ex5_sh2_x_b_64_64 & ex5_sh2_y_b_64_64))
    ex5_sh2_65_65 <= (~(ex5_sh2_x_b_65_65 & ex5_sh2_y_b_65_65))
    ex5_sh2_66_66 <= (~(ex5_sh2_x_b_66_66 & ex5_sh2_y_b_66_66))
    ex5_sh2_67_67 <= (~(ex5_sh2_x_b_67_67 & ex5_sh2_y_b_67_67))
    ex5_sh2_68_68 <= (~(ex5_sh2_x_b_68_68 & ex5_sh2_y_b_68_68))
    ex5_sh2_69_69 <= (~(ex5_sh2_x_b_69_69 & ex5_sh2_y_b_69_69))
    ex5_sh2_70_70 <= (~(ex5_sh2_x_b_70_70 & ex5_sh2_y_b_70_70))
    ex5_sh2_71_71 <= (~(ex5_sh2_x_b_71_71 & ex5_sh2_y_b_71_71))
    ex5_sh2_72_72 <= (~(ex5_sh2_x_b_72_72 & ex5_sh2_y_b_72_72))
    ex5_sh2 <= cat(
      ex5_sh2_72_72, ex5_sh2_71_71, ex5_sh2_70_70, ex5_sh2_69_69, ex5_sh2_68_68, ex5_sh2_67_67,
      ex5_sh2_66_66, ex5_sh2_65_65, ex5_sh2_64_64, ex5_sh2_63_63, ex5_sh2_62_62, ex5_sh2_61_61,
      ex5_sh2_60_60, ex5_sh2_59_59, ex5_sh2_58_58, ex5_sh2_57_57, ex5_sh2_56_56, ex5_sh2_55_55,
      ex5_sh2_54_54, ex5_sh2_53_53, ex5_sh2_52_52, ex5_sh2_51_51, ex5_sh2_50_50, ex5_sh2_49_49,
      ex5_sh2_48_48, ex5_sh2_47_47, ex5_sh2_46_46, ex5_sh2_45_45, ex5_sh2_44_44, ex5_sh2_43_43,
      ex5_sh2_42_42, ex5_sh2_41_41, ex5_sh2_40_40, ex5_sh2_39_39, ex5_sh2_38_38, ex5_sh2_37_37,
      ex5_sh2_36_36, ex5_sh2_35_35, ex5_sh2_34_34, ex5_sh2_33_33, ex5_sh2_32_32, ex5_sh2_31_31,
      ex5_sh2_30_30, ex5_sh2_29_29, ex5_sh2_28_28, ex5_sh2_27_27, ex5_sh2_26_26, ex5_sh2_25_25,
      ex5_sh2_24_24, ex5_sh2_23_23, ex5_sh2_22_22, ex5_sh2_21_21, ex5_sh2_20_20, ex5_sh2_19_19,
      ex5_sh2_18_18, ex5_sh2_17_17, ex5_sh2_16_16, ex5_sh2_15_15, ex5_sh2_14_14, ex5_sh2_13_13,
      ex5_sh2_12_12, ex5_sh2_11_11, ex5_sh2_10_10, ex5_sh2_9_9, ex5_sh2_8_8, ex5_sh2_7_7, ex5_sh2_6_6,
      ex5_sh2_5_5, ex5_sh2_4_4, ex5_sh2_3_3, ex5_sh2_2_2, ex5_sh2_1_1, ex5_sh2_0_0
    )
    ex5_sh3_x_b_0_0 <= (~((ex5_sh2_15_15 & ex5_shctl_04_3_3) | (ex5_sh2_11_11 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_1_1 <= (~((ex5_sh2_16_16 & ex5_shctl_04_3_3) | (ex5_sh2_12_12 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_2_2 <= (~((ex5_sh2_17_17 & ex5_shctl_04_3_3) | (ex5_sh2_13_13 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_3_3 <= (~((ex5_sh2_18_18 & ex5_shctl_04_3_3) | (ex5_sh2_14_14 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_4_4 <= (~((ex5_sh2_19_19 & ex5_shctl_04_3_3) | (ex5_sh2_15_15 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_5_5 <= (~((ex5_sh2_20_20 & ex5_shctl_04_3_3) | (ex5_sh2_16_16 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_6_6 <= (~((ex5_sh2_21_21 & ex5_shctl_04_3_3) | (ex5_sh2_17_17 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_7_7 <= (~((ex5_sh2_22_22 & ex5_shctl_04_3_3) | (ex5_sh2_18_18 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_8_8 <= (~((ex5_sh2_23_23 & ex5_shctl_04_3_3) | (ex5_sh2_19_19 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_9_9 <= (~((ex5_sh2_24_24 & ex5_shctl_04_3_3) | (ex5_sh2_20_20 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_10_10 <= (~((ex5_sh2_25_25 & ex5_shctl_04_3_3) | (ex5_sh2_21_21 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_11_11 <= (~((ex5_sh2_26_26 & ex5_shctl_04_3_3) | (ex5_sh2_22_22 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_12_12 <= (~((ex5_sh2_27_27 & ex5_shctl_04_3_3) | (ex5_sh2_23_23 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_13_13 <= (~((ex5_sh2_28_28 & ex5_shctl_04_3_3) | (ex5_sh2_24_24 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_14_14 <= (~((ex5_sh2_29_29 & ex5_shctl_04_3_3) | (ex5_sh2_25_25 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_15_15 <= (~((ex5_sh2_30_30 & ex5_shctl_04_3_3) | (ex5_sh2_26_26 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_16_16 <= (~((ex5_sh2_31_31 & ex5_shctl_04_3_3) | (ex5_sh2_27_27 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_17_17 <= (~((ex5_sh2_32_32 & ex5_shctl_04_3_3) | (ex5_sh2_28_28 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_18_18 <= (~((ex5_sh2_33_33 & ex5_shctl_04_3_3) | (ex5_sh2_29_29 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_19_19 <= (~((ex5_sh2_34_34 & ex5_shctl_04_3_3) | (ex5_sh2_30_30 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_20_20 <= (~((ex5_sh2_35_35 & ex5_shctl_04_3_3) | (ex5_sh2_31_31 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_21_21 <= (~((ex5_sh2_36_36 & ex5_shctl_04_3_3) | (ex5_sh2_32_32 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_22_22 <= (~((ex5_sh2_37_37 & ex5_shctl_04_3_3) | (ex5_sh2_33_33 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_23_23 <= (~((ex5_sh2_38_38 & ex5_shctl_04_3_3) | (ex5_sh2_34_34 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_24_24 <= (~((ex5_sh2_39_39 & ex5_shctl_04_3_3) | (ex5_sh2_35_35 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_25_25 <= (~((ex5_sh2_40_40 & ex5_shctl_04_3_3) | (ex5_sh2_36_36 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_26_26 <= (~((ex5_sh2_41_41 & ex5_shctl_04_3_3) | (ex5_sh2_37_37 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_27_27 <= (~((ex5_sh2_42_42 & ex5_shctl_04_3_3) | (ex5_sh2_38_38 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_28_28 <= (~((ex5_sh2_43_43 & ex5_shctl_04_3_3) | (ex5_sh2_39_39 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_29_29 <= (~((ex5_sh2_44_44 & ex5_shctl_04_3_3) | (ex5_sh2_40_40 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_30_30 <= (~((ex5_sh2_45_45 & ex5_shctl_04_3_3) | (ex5_sh2_41_41 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_31_31 <= (~((ex5_sh2_46_46 & ex5_shctl_04_3_3) | (ex5_sh2_42_42 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_32_32 <= (~((ex5_sh2_47_47 & ex5_shctl_04_3_3) | (ex5_sh2_43_43 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_33_33 <= (~((ex5_sh2_48_48 & ex5_shctl_04_3_3) | (ex5_sh2_44_44 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_34_34 <= (~((ex5_sh2_49_49 & ex5_shctl_04_3_3) | (ex5_sh2_45_45 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_35_35 <= (~((ex5_sh2_50_50 & ex5_shctl_04_3_3) | (ex5_sh2_46_46 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_36_36 <= (~((ex5_sh2_51_51 & ex5_shctl_04_3_3) | (ex5_sh2_47_47 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_37_37 <= (~((ex5_sh2_52_52 & ex5_shctl_04_3_3) | (ex5_sh2_48_48 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_38_38 <= (~((ex5_sh2_53_53 & ex5_shctl_04_3_3) | (ex5_sh2_49_49 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_39_39 <= (~((ex5_sh2_54_54 & ex5_shctl_04_3_3) | (ex5_sh2_50_50 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_40_40 <= (~((ex5_sh2_55_55 & ex5_shctl_04_3_3) | (ex5_sh2_51_51 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_41_41 <= (~((ex5_sh2_56_56 & ex5_shctl_04_3_3) | (ex5_sh2_52_52 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_42_42 <= (~((ex5_sh2_57_57 & ex5_shctl_04_3_3) | (ex5_sh2_53_53 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_43_43 <= (~((ex5_sh2_58_58 & ex5_shctl_04_3_3) | (ex5_sh2_54_54 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_44_44 <= (~((ex5_sh2_59_59 & ex5_shctl_04_3_3) | (ex5_sh2_55_55 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_45_45 <= (~((ex5_sh2_60_60 & ex5_shctl_04_3_3) | (ex5_sh2_56_56 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_46_46 <= (~((ex5_sh2_61_61 & ex5_shctl_04_3_3) | (ex5_sh2_57_57 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_47_47 <= (~((ex5_sh2_62_62 & ex5_shctl_04_3_3) | (ex5_sh2_58_58 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_48_48 <= (~((ex5_sh2_63_63 & ex5_shctl_04_3_3) | (ex5_sh2_59_59 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_49_49 <= (~((ex5_sh2_64_64 & ex5_shctl_04_3_3) | (ex5_sh2_60_60 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_50_50 <= (~((ex5_sh2_65_65 & ex5_shctl_04_3_3) | (ex5_sh2_61_61 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_51_51 <= (~((ex5_sh2_66_66 & ex5_shctl_04_3_3) | (ex5_sh2_62_62 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_52_52 <= (~((ex5_sh2_67_67 & ex5_shctl_04_3_3) | (ex5_sh2_63_63 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_53_53 <= (~((ex5_sh2_68_68 & ex5_shctl_04_3_3) | (ex5_sh2_64_64 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_54_54 <= (~((ex5_sh2_69_69 & ex5_shctl_04_3_3) | (ex5_sh2_65_65 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_55_55 <= (~((ex5_sh2_70_70 & ex5_shctl_04_3_3) | (ex5_sh2_66_66 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_56_56 <= (~((ex5_sh2_71_71 & ex5_shctl_04_3_3) | (ex5_sh2_67_67 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b_57_57 <= (~((ex5_sh2_72_72 & ex5_shctl_04_3_3) | (ex5_sh2_68_68 & ex5_shctl_04_2_2)))
    ex5_sh3_x_b <= cat(
      ex5_sh3_x_b_57_57, ex5_sh3_x_b_56_56, ex5_sh3_x_b_55_55, ex5_sh3_x_b_54_54, ex5_sh3_x_b_53_53,
      ex5_sh3_x_b_52_52, ex5_sh3_x_b_51_51, ex5_sh3_x_b_50_50, ex5_sh3_x_b_49_49, ex5_sh3_x_b_48_48,
      ex5_sh3_x_b_47_47, ex5_sh3_x_b_46_46, ex5_sh3_x_b_45_45, ex5_sh3_x_b_44_44, ex5_sh3_x_b_43_43,
      ex5_sh3_x_b_42_42, ex5_sh3_x_b_41_41, ex5_sh3_x_b_40_40, ex5_sh3_x_b_39_39, ex5_sh3_x_b_38_38,
      ex5_sh3_x_b_37_37, ex5_sh3_x_b_36_36, ex5_sh3_x_b_35_35, ex5_sh3_x_b_34_34, ex5_sh3_x_b_33_33,
      ex5_sh3_x_b_32_32, ex5_sh3_x_b_31_31, ex5_sh3_x_b_30_30, ex5_sh3_x_b_29_29, ex5_sh3_x_b_28_28,
      ex5_sh3_x_b_27_27, ex5_sh3_x_b_26_26, ex5_sh3_x_b_25_25, ex5_sh3_x_b_24_24, ex5_sh3_x_b_23_23,
      ex5_sh3_x_b_22_22, ex5_sh3_x_b_21_21, ex5_sh3_x_b_20_20, ex5_sh3_x_b_19_19, ex5_sh3_x_b_18_18,
      ex5_sh3_x_b_17_17, ex5_sh3_x_b_16_16, ex5_sh3_x_b_15_15, ex5_sh3_x_b_14_14, ex5_sh3_x_b_13_13,
      ex5_sh3_x_b_12_12, ex5_sh3_x_b_11_11, ex5_sh3_x_b_10_10, ex5_sh3_x_b_9_9, ex5_sh3_x_b_8_8,
      ex5_sh3_x_b_7_7, ex5_sh3_x_b_6_6, ex5_sh3_x_b_5_5, ex5_sh3_x_b_4_4, ex5_sh3_x_b_3_3,
      ex5_sh3_x_b_2_2, ex5_sh3_x_b_1_1, ex5_sh3_x_b_0_0
    )
    ex5_sh3_y_b_0_0 <= (~((ex5_sh2_7_7 & ex5_shctl_04_1_1) | (ex5_sh2_3_3 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_1_1 <= (~((ex5_sh2_8_8 & ex5_shctl_04_1_1) | (ex5_sh2_4_4 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_2_2 <= (~((ex5_sh2_9_9 & ex5_shctl_04_1_1) | (ex5_sh2_5_5 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_3_3 <= (~((ex5_sh2_10_10 & ex5_shctl_04_1_1) | (ex5_sh2_6_6 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_4_4 <= (~((ex5_sh2_11_11 & ex5_shctl_04_1_1) | (ex5_sh2_7_7 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_5_5 <= (~((ex5_sh2_12_12 & ex5_shctl_04_1_1) | (ex5_sh2_8_8 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_6_6 <= (~((ex5_sh2_13_13 & ex5_shctl_04_1_1) | (ex5_sh2_9_9 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_7_7 <= (~((ex5_sh2_14_14 & ex5_shctl_04_1_1) | (ex5_sh2_10_10 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_8_8 <= (~((ex5_sh2_15_15 & ex5_shctl_04_1_1) | (ex5_sh2_11_11 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_9_9 <= (~((ex5_sh2_16_16 & ex5_shctl_04_1_1) | (ex5_sh2_12_12 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_10_10 <= (~((ex5_sh2_17_17 & ex5_shctl_04_1_1) | (ex5_sh2_13_13 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_11_11 <= (~((ex5_sh2_18_18 & ex5_shctl_04_1_1) | (ex5_sh2_14_14 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_12_12 <= (~((ex5_sh2_19_19 & ex5_shctl_04_1_1) | (ex5_sh2_15_15 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_13_13 <= (~((ex5_sh2_20_20 & ex5_shctl_04_1_1) | (ex5_sh2_16_16 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_14_14 <= (~((ex5_sh2_21_21 & ex5_shctl_04_1_1) | (ex5_sh2_17_17 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_15_15 <= (~((ex5_sh2_22_22 & ex5_shctl_04_1_1) | (ex5_sh2_18_18 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_16_16 <= (~((ex5_sh2_23_23 & ex5_shctl_04_1_1) | (ex5_sh2_19_19 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_17_17 <= (~((ex5_sh2_24_24 & ex5_shctl_04_1_1) | (ex5_sh2_20_20 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_18_18 <= (~((ex5_sh2_25_25 & ex5_shctl_04_1_1) | (ex5_sh2_21_21 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_19_19 <= (~((ex5_sh2_26_26 & ex5_shctl_04_1_1) | (ex5_sh2_22_22 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_20_20 <= (~((ex5_sh2_27_27 & ex5_shctl_04_1_1) | (ex5_sh2_23_23 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_21_21 <= (~((ex5_sh2_28_28 & ex5_shctl_04_1_1) | (ex5_sh2_24_24 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_22_22 <= (~((ex5_sh2_29_29 & ex5_shctl_04_1_1) | (ex5_sh2_25_25 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_23_23 <= (~((ex5_sh2_30_30 & ex5_shctl_04_1_1) | (ex5_sh2_26_26 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_24_24 <= (~((ex5_sh2_31_31 & ex5_shctl_04_1_1) | (ex5_sh2_27_27 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_25_25 <= (~((ex5_sh2_32_32 & ex5_shctl_04_1_1) | (ex5_sh2_28_28 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_26_26 <= (~((ex5_sh2_33_33 & ex5_shctl_04_1_1) | (ex5_sh2_29_29 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_27_27 <= (~((ex5_sh2_34_34 & ex5_shctl_04_1_1) | (ex5_sh2_30_30 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_28_28 <= (~((ex5_sh2_35_35 & ex5_shctl_04_1_1) | (ex5_sh2_31_31 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_29_29 <= (~((ex5_sh2_36_36 & ex5_shctl_04_1_1) | (ex5_sh2_32_32 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_30_30 <= (~((ex5_sh2_37_37 & ex5_shctl_04_1_1) | (ex5_sh2_33_33 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_31_31 <= (~((ex5_sh2_38_38 & ex5_shctl_04_1_1) | (ex5_sh2_34_34 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_32_32 <= (~((ex5_sh2_39_39 & ex5_shctl_04_1_1) | (ex5_sh2_35_35 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_33_33 <= (~((ex5_sh2_40_40 & ex5_shctl_04_1_1) | (ex5_sh2_36_36 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_34_34 <= (~((ex5_sh2_41_41 & ex5_shctl_04_1_1) | (ex5_sh2_37_37 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_35_35 <= (~((ex5_sh2_42_42 & ex5_shctl_04_1_1) | (ex5_sh2_38_38 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_36_36 <= (~((ex5_sh2_43_43 & ex5_shctl_04_1_1) | (ex5_sh2_39_39 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_37_37 <= (~((ex5_sh2_44_44 & ex5_shctl_04_1_1) | (ex5_sh2_40_40 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_38_38 <= (~((ex5_sh2_45_45 & ex5_shctl_04_1_1) | (ex5_sh2_41_41 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_39_39 <= (~((ex5_sh2_46_46 & ex5_shctl_04_1_1) | (ex5_sh2_42_42 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_40_40 <= (~((ex5_sh2_47_47 & ex5_shctl_04_1_1) | (ex5_sh2_43_43 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_41_41 <= (~((ex5_sh2_48_48 & ex5_shctl_04_1_1) | (ex5_sh2_44_44 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_42_42 <= (~((ex5_sh2_49_49 & ex5_shctl_04_1_1) | (ex5_sh2_45_45 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_43_43 <= (~((ex5_sh2_50_50 & ex5_shctl_04_1_1) | (ex5_sh2_46_46 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_44_44 <= (~((ex5_sh2_51_51 & ex5_shctl_04_1_1) | (ex5_sh2_47_47 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_45_45 <= (~((ex5_sh2_52_52 & ex5_shctl_04_1_1) | (ex5_sh2_48_48 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_46_46 <= (~((ex5_sh2_53_53 & ex5_shctl_04_1_1) | (ex5_sh2_49_49 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_47_47 <= (~((ex5_sh2_54_54 & ex5_shctl_04_1_1) | (ex5_sh2_50_50 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_48_48 <= (~((ex5_sh2_55_55 & ex5_shctl_04_1_1) | (ex5_sh2_51_51 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_49_49 <= (~((ex5_sh2_56_56 & ex5_shctl_04_1_1) | (ex5_sh2_52_52 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_50_50 <= (~((ex5_sh2_57_57 & ex5_shctl_04_1_1) | (ex5_sh2_53_53 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_51_51 <= (~((ex5_sh2_58_58 & ex5_shctl_04_1_1) | (ex5_sh2_54_54 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_52_52 <= (~((ex5_sh2_59_59 & ex5_shctl_04_1_1) | (ex5_sh2_55_55 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_53_53 <= (~((ex5_sh2_60_60 & ex5_shctl_04_1_1) | (ex5_sh2_56_56 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_54_54 <= (~((ex5_sh2_61_61 & ex5_shctl_04_1_1) | (ex5_sh2_57_57 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_55_55 <= (~((ex5_sh2_62_62 & ex5_shctl_04_1_1) | (ex5_sh2_58_58 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_56_56 <= (~((ex5_sh2_63_63 & ex5_shctl_04_1_1) | (ex5_sh2_59_59 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b_57_57 <= (~((ex5_sh2_64_64 & ex5_shctl_04_1_1) | (ex5_sh2_60_60 & ex5_shctl_04_0_0)))
    ex5_sh3_y_b <= cat(
      ex5_sh3_y_b_57_57, ex5_sh3_y_b_56_56, ex5_sh3_y_b_55_55, ex5_sh3_y_b_54_54, ex5_sh3_y_b_53_53,
      ex5_sh3_y_b_52_52, ex5_sh3_y_b_51_51, ex5_sh3_y_b_50_50, ex5_sh3_y_b_49_49, ex5_sh3_y_b_48_48,
      ex5_sh3_y_b_47_47, ex5_sh3_y_b_46_46, ex5_sh3_y_b_45_45, ex5_sh3_y_b_44_44, ex5_sh3_y_b_43_43,
      ex5_sh3_y_b_42_42, ex5_sh3_y_b_41_41, ex5_sh3_y_b_40_40, ex5_sh3_y_b_39_39, ex5_sh3_y_b_38_38,
      ex5_sh3_y_b_37_37, ex5_sh3_y_b_36_36, ex5_sh3_y_b_35_35, ex5_sh3_y_b_34_34, ex5_sh3_y_b_33_33,
      ex5_sh3_y_b_32_32, ex5_sh3_y_b_31_31, ex5_sh3_y_b_30_30, ex5_sh3_y_b_29_29, ex5_sh3_y_b_28_28,
      ex5_sh3_y_b_27_27, ex5_sh3_y_b_26_26, ex5_sh3_y_b_25_25, ex5_sh3_y_b_24_24, ex5_sh3_y_b_23_23,
      ex5_sh3_y_b_22_22, ex5_sh3_y_b_21_21, ex5_sh3_y_b_20_20, ex5_sh3_y_b_19_19, ex5_sh3_y_b_18_18,
      ex5_sh3_y_b_17_17, ex5_sh3_y_b_16_16, ex5_sh3_y_b_15_15, ex5_sh3_y_b_14_14, ex5_sh3_y_b_13_13,
      ex5_sh3_y_b_12_12, ex5_sh3_y_b_11_11, ex5_sh3_y_b_10_10, ex5_sh3_y_b_9_9, ex5_sh3_y_b_8_8,
      ex5_sh3_y_b_7_7, ex5_sh3_y_b_6_6, ex5_sh3_y_b_5_5, ex5_sh3_y_b_4_4, ex5_sh3_y_b_3_3,
      ex5_sh3_y_b_2_2, ex5_sh3_y_b_1_1, ex5_sh3_y_b_0_0
    )
    ex5_sh3_0_0 <= (~(ex5_sh3_x_b_0_0 & ex5_sh3_y_b_0_0))
    ex5_sh3_1_1 <= (~(ex5_sh3_x_b_1_1 & ex5_sh3_y_b_1_1))
    ex5_sh3_2_2 <= (~(ex5_sh3_x_b_2_2 & ex5_sh3_y_b_2_2))
    ex5_sh3_3_3 <= (~(ex5_sh3_x_b_3_3 & ex5_sh3_y_b_3_3))
    ex5_sh3_4_4 <= (~(ex5_sh3_x_b_4_4 & ex5_sh3_y_b_4_4))
    ex5_sh3_5_5 <= (~(ex5_sh3_x_b_5_5 & ex5_sh3_y_b_5_5))
    ex5_sh3_6_6 <= (~(ex5_sh3_x_b_6_6 & ex5_sh3_y_b_6_6))
    ex5_sh3_7_7 <= (~(ex5_sh3_x_b_7_7 & ex5_sh3_y_b_7_7))
    ex5_sh3_8_8 <= (~(ex5_sh3_x_b_8_8 & ex5_sh3_y_b_8_8))
    ex5_sh3_9_9 <= (~(ex5_sh3_x_b_9_9 & ex5_sh3_y_b_9_9))
    ex5_sh3_10_10 <= (~(ex5_sh3_x_b_10_10 & ex5_sh3_y_b_10_10))
    ex5_sh3_11_11 <= (~(ex5_sh3_x_b_11_11 & ex5_sh3_y_b_11_11))
    ex5_sh3_12_12 <= (~(ex5_sh3_x_b_12_12 & ex5_sh3_y_b_12_12))
    ex5_sh3_13_13 <= (~(ex5_sh3_x_b_13_13 & ex5_sh3_y_b_13_13))
    ex5_sh3_14_14 <= (~(ex5_sh3_x_b_14_14 & ex5_sh3_y_b_14_14))
    ex5_sh3_15_15 <= (~(ex5_sh3_x_b_15_15 & ex5_sh3_y_b_15_15))
    ex5_sh3_16_16 <= (~(ex5_sh3_x_b_16_16 & ex5_sh3_y_b_16_16))
    ex5_sh3_17_17 <= (~(ex5_sh3_x_b_17_17 & ex5_sh3_y_b_17_17))
    ex5_sh3_18_18 <= (~(ex5_sh3_x_b_18_18 & ex5_sh3_y_b_18_18))
    ex5_sh3_19_19 <= (~(ex5_sh3_x_b_19_19 & ex5_sh3_y_b_19_19))
    ex5_sh3_20_20 <= (~(ex5_sh3_x_b_20_20 & ex5_sh3_y_b_20_20))
    ex5_sh3_21_21 <= (~(ex5_sh3_x_b_21_21 & ex5_sh3_y_b_21_21))
    ex5_sh3_22_22 <= (~(ex5_sh3_x_b_22_22 & ex5_sh3_y_b_22_22))
    ex5_sh3_23_23 <= (~(ex5_sh3_x_b_23_23 & ex5_sh3_y_b_23_23))
    ex5_sh3_24_24 <= (~(ex5_sh3_x_b_24_24 & ex5_sh3_y_b_24_24))
    ex5_sh3_25_25 <= (~(ex5_sh3_x_b_25_25 & ex5_sh3_y_b_25_25))
    ex5_sh3_26_26 <= (~(ex5_sh3_x_b_26_26 & ex5_sh3_y_b_26_26))
    ex5_sh3_27_27 <= (~(ex5_sh3_x_b_27_27 & ex5_sh3_y_b_27_27))
    ex5_sh3_28_28 <= (~(ex5_sh3_x_b_28_28 & ex5_sh3_y_b_28_28))
    ex5_sh3_29_29 <= (~(ex5_sh3_x_b_29_29 & ex5_sh3_y_b_29_29))
    ex5_sh3_30_30 <= (~(ex5_sh3_x_b_30_30 & ex5_sh3_y_b_30_30))
    ex5_sh3_31_31 <= (~(ex5_sh3_x_b_31_31 & ex5_sh3_y_b_31_31))
    ex5_sh3_32_32 <= (~(ex5_sh3_x_b_32_32 & ex5_sh3_y_b_32_32))
    ex5_sh3_33_33 <= (~(ex5_sh3_x_b_33_33 & ex5_sh3_y_b_33_33))
    ex5_sh3_34_34 <= (~(ex5_sh3_x_b_34_34 & ex5_sh3_y_b_34_34))
    ex5_sh3_35_35 <= (~(ex5_sh3_x_b_35_35 & ex5_sh3_y_b_35_35))
    ex5_sh3_36_36 <= (~(ex5_sh3_x_b_36_36 & ex5_sh3_y_b_36_36))
    ex5_sh3_37_37 <= (~(ex5_sh3_x_b_37_37 & ex5_sh3_y_b_37_37))
    ex5_sh3_38_38 <= (~(ex5_sh3_x_b_38_38 & ex5_sh3_y_b_38_38))
    ex5_sh3_39_39 <= (~(ex5_sh3_x_b_39_39 & ex5_sh3_y_b_39_39))
    ex5_sh3_40_40 <= (~(ex5_sh3_x_b_40_40 & ex5_sh3_y_b_40_40))
    ex5_sh3_41_41 <= (~(ex5_sh3_x_b_41_41 & ex5_sh3_y_b_41_41))
    ex5_sh3_42_42 <= (~(ex5_sh3_x_b_42_42 & ex5_sh3_y_b_42_42))
    ex5_sh3_43_43 <= (~(ex5_sh3_x_b_43_43 & ex5_sh3_y_b_43_43))
    ex5_sh3_44_44 <= (~(ex5_sh3_x_b_44_44 & ex5_sh3_y_b_44_44))
    ex5_sh3_45_45 <= (~(ex5_sh3_x_b_45_45 & ex5_sh3_y_b_45_45))
    ex5_sh3_46_46 <= (~(ex5_sh3_x_b_46_46 & ex5_sh3_y_b_46_46))
    ex5_sh3_47_47 <= (~(ex5_sh3_x_b_47_47 & ex5_sh3_y_b_47_47))
    ex5_sh3_48_48 <= (~(ex5_sh3_x_b_48_48 & ex5_sh3_y_b_48_48))
    ex5_sh3_49_49 <= (~(ex5_sh3_x_b_49_49 & ex5_sh3_y_b_49_49))
    ex5_sh3_50_50 <= (~(ex5_sh3_x_b_50_50 & ex5_sh3_y_b_50_50))
    ex5_sh3_51_51 <= (~(ex5_sh3_x_b_51_51 & ex5_sh3_y_b_51_51))
    ex5_sh3_52_52 <= (~(ex5_sh3_x_b_52_52 & ex5_sh3_y_b_52_52))
    ex5_sh3_53_53 <= (~(ex5_sh3_x_b_53_53 & ex5_sh3_y_b_53_53))
    ex5_sh3_54_54 <= (~(ex5_sh3_x_b_54_54 & ex5_sh3_y_b_54_54))
    ex5_sh3_55_55 <= (~(ex5_sh3_x_b_55_55 & ex5_sh3_y_b_55_55))
    ex5_sh3_56_56 <= (~(ex5_sh3_x_b_56_56 & ex5_sh3_y_b_56_56))
    ex5_sh3_57_57 <= (~(ex5_sh3_x_b_57_57 & ex5_sh3_y_b_57_57))
    ex5_sh3 <= cat(
      ex5_sh3_57_57, ex5_sh3_56_56, ex5_sh3_55_55, ex5_sh3_54_54, ex5_sh3_53_53, ex5_sh3_52_52,
      ex5_sh3_51_51, ex5_sh3_50_50, ex5_sh3_49_49, ex5_sh3_48_48, ex5_sh3_47_47, ex5_sh3_46_46,
      ex5_sh3_45_45, ex5_sh3_44_44, ex5_sh3_43_43, ex5_sh3_42_42, ex5_sh3_41_41, ex5_sh3_40_40,
      ex5_sh3_39_39, ex5_sh3_38_38, ex5_sh3_37_37, ex5_sh3_36_36, ex5_sh3_35_35, ex5_sh3_34_34,
      ex5_sh3_33_33, ex5_sh3_32_32, ex5_sh3_31_31, ex5_sh3_30_30, ex5_sh3_29_29, ex5_sh3_28_28,
      ex5_sh3_27_27, ex5_sh3_26_26, ex5_sh3_25_25, ex5_sh3_24_24, ex5_sh3_23_23, ex5_sh3_22_22,
      ex5_sh3_21_21, ex5_sh3_20_20, ex5_sh3_19_19, ex5_sh3_18_18, ex5_sh3_17_17, ex5_sh3_16_16,
      ex5_sh3_15_15, ex5_sh3_14_14, ex5_sh3_13_13, ex5_sh3_12_12, ex5_sh3_11_11, ex5_sh3_10_10,
      ex5_sh3_9_9, ex5_sh3_8_8, ex5_sh3_7_7, ex5_sh3_6_6, ex5_sh3_5_5, ex5_sh3_4_4, ex5_sh3_3_3,
      ex5_sh3_2_2, ex5_sh3_1_1, ex5_sh3_0_0
    )
    ex5_sh4_x_b_0_0 <= (~((ex5_sh3_3_3 & ex5_shctl_01_3_3) | (ex5_sh3_2_2 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_1_1 <= (~((ex5_sh3_4_4 & ex5_shctl_01_3_3) | (ex5_sh3_3_3 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_2_2 <= (~((ex5_sh3_5_5 & ex5_shctl_01_3_3) | (ex5_sh3_4_4 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_3_3 <= (~((ex5_sh3_6_6 & ex5_shctl_01_3_3) | (ex5_sh3_5_5 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_4_4 <= (~((ex5_sh3_7_7 & ex5_shctl_01_3_3) | (ex5_sh3_6_6 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_5_5 <= (~((ex5_sh3_8_8 & ex5_shctl_01_3_3) | (ex5_sh3_7_7 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_6_6 <= (~((ex5_sh3_9_9 & ex5_shctl_01_3_3) | (ex5_sh3_8_8 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_7_7 <= (~((ex5_sh3_10_10 & ex5_shctl_01_3_3) | (ex5_sh3_9_9 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_8_8 <= (~((ex5_sh3_11_11 & ex5_shctl_01_3_3) | (ex5_sh3_10_10 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_9_9 <= (~((ex5_sh3_12_12 & ex5_shctl_01_3_3) | (ex5_sh3_11_11 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_10_10 <= (~((ex5_sh3_13_13 & ex5_shctl_01_3_3) | (ex5_sh3_12_12 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_11_11 <= (~((ex5_sh3_14_14 & ex5_shctl_01_3_3) | (ex5_sh3_13_13 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_12_12 <= (~((ex5_sh3_15_15 & ex5_shctl_01_3_3) | (ex5_sh3_14_14 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_13_13 <= (~((ex5_sh3_16_16 & ex5_shctl_01_3_3) | (ex5_sh3_15_15 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_14_14 <= (~((ex5_sh3_17_17 & ex5_shctl_01_3_3) | (ex5_sh3_16_16 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_15_15 <= (~((ex5_sh3_18_18 & ex5_shctl_01_3_3) | (ex5_sh3_17_17 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_16_16 <= (~((ex5_sh3_19_19 & ex5_shctl_01_3_3) | (ex5_sh3_18_18 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_17_17 <= (~((ex5_sh3_20_20 & ex5_shctl_01_3_3) | (ex5_sh3_19_19 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_18_18 <= (~((ex5_sh3_21_21 & ex5_shctl_01_3_3) | (ex5_sh3_20_20 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_19_19 <= (~((ex5_sh3_22_22 & ex5_shctl_01_3_3) | (ex5_sh3_21_21 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_20_20 <= (~((ex5_sh3_23_23 & ex5_shctl_01_3_3) | (ex5_sh3_22_22 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_21_21 <= (~((ex5_sh3_24_24 & ex5_shctl_01_3_3) | (ex5_sh3_23_23 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_22_22 <= (~((ex5_sh3_25_25 & ex5_shctl_01_3_3) | (ex5_sh3_24_24 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_23_23 <= (~((ex5_sh3_26_26 & ex5_shctl_01_3_3) | (ex5_sh3_25_25 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_24_24 <= (~((ex5_sh3_27_27 & ex5_shctl_01_3_3) | (ex5_sh3_26_26 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_25_25 <= (~((ex5_sh3_28_28 & ex5_shctl_01_3_3) | (ex5_sh3_27_27 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_26_26 <= (~((ex5_sh3_29_29 & ex5_shctl_01_3_3) | (ex5_sh3_28_28 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_27_27 <= (~((ex5_sh3_30_30 & ex5_shctl_01_3_3) | (ex5_sh3_29_29 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_28_28 <= (~((ex5_sh3_31_31 & ex5_shctl_01_3_3) | (ex5_sh3_30_30 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_29_29 <= (~((ex5_sh3_32_32 & ex5_shctl_01_3_3) | (ex5_sh3_31_31 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_30_30 <= (~((ex5_sh3_33_33 & ex5_shctl_01_3_3) | (ex5_sh3_32_32 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_31_31 <= (~((ex5_sh3_34_34 & ex5_shctl_01_3_3) | (ex5_sh3_33_33 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_32_32 <= (~((ex5_sh3_35_35 & ex5_shctl_01_3_3) | (ex5_sh3_34_34 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_33_33 <= (~((ex5_sh3_36_36 & ex5_shctl_01_3_3) | (ex5_sh3_35_35 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_34_34 <= (~((ex5_sh3_37_37 & ex5_shctl_01_3_3) | (ex5_sh3_36_36 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_35_35 <= (~((ex5_sh3_38_38 & ex5_shctl_01_3_3) | (ex5_sh3_37_37 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_36_36 <= (~((ex5_sh3_39_39 & ex5_shctl_01_3_3) | (ex5_sh3_38_38 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_37_37 <= (~((ex5_sh3_40_40 & ex5_shctl_01_3_3) | (ex5_sh3_39_39 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_38_38 <= (~((ex5_sh3_41_41 & ex5_shctl_01_3_3) | (ex5_sh3_40_40 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_39_39 <= (~((ex5_sh3_42_42 & ex5_shctl_01_3_3) | (ex5_sh3_41_41 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_40_40 <= (~((ex5_sh3_43_43 & ex5_shctl_01_3_3) | (ex5_sh3_42_42 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_41_41 <= (~((ex5_sh3_44_44 & ex5_shctl_01_3_3) | (ex5_sh3_43_43 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_42_42 <= (~((ex5_sh3_45_45 & ex5_shctl_01_3_3) | (ex5_sh3_44_44 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_43_43 <= (~((ex5_sh3_46_46 & ex5_shctl_01_3_3) | (ex5_sh3_45_45 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_44_44 <= (~((ex5_sh3_47_47 & ex5_shctl_01_3_3) | (ex5_sh3_46_46 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_45_45 <= (~((ex5_sh3_48_48 & ex5_shctl_01_3_3) | (ex5_sh3_47_47 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_46_46 <= (~((ex5_sh3_49_49 & ex5_shctl_01_3_3) | (ex5_sh3_48_48 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_47_47 <= (~((ex5_sh3_50_50 & ex5_shctl_01_3_3) | (ex5_sh3_49_49 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_48_48 <= (~((ex5_sh3_51_51 & ex5_shctl_01_3_3) | (ex5_sh3_50_50 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_49_49 <= (~((ex5_sh3_52_52 & ex5_shctl_01_3_3) | (ex5_sh3_51_51 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_50_50 <= (~((ex5_sh3_53_53 & ex5_shctl_01_3_3) | (ex5_sh3_52_52 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_51_51 <= (~((ex5_sh3_54_54 & ex5_shctl_01_3_3) | (ex5_sh3_53_53 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_52_52 <= (~((ex5_sh3_55_55 & ex5_shctl_01_3_3) | (ex5_sh3_54_54 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_53_53 <= (~((ex5_sh3_56_56 & ex5_shctl_01_3_3) | (ex5_sh3_55_55 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b_54_54 <= (~((ex5_sh3_57_57 & ex5_shctl_01_3_3) | (ex5_sh3_56_56 & ex5_shctl_01_2_2)))
    ex5_sh4_x_b <= cat(
      ex5_sh4_x_b_54_54, ex5_sh4_x_b_53_53, ex5_sh4_x_b_52_52, ex5_sh4_x_b_51_51, ex5_sh4_x_b_50_50,
      ex5_sh4_x_b_49_49, ex5_sh4_x_b_48_48, ex5_sh4_x_b_47_47, ex5_sh4_x_b_46_46, ex5_sh4_x_b_45_45,
      ex5_sh4_x_b_44_44, ex5_sh4_x_b_43_43, ex5_sh4_x_b_42_42, ex5_sh4_x_b_41_41, ex5_sh4_x_b_40_40,
      ex5_sh4_x_b_39_39, ex5_sh4_x_b_38_38, ex5_sh4_x_b_37_37, ex5_sh4_x_b_36_36, ex5_sh4_x_b_35_35,
      ex5_sh4_x_b_34_34, ex5_sh4_x_b_33_33, ex5_sh4_x_b_32_32, ex5_sh4_x_b_31_31, ex5_sh4_x_b_30_30,
      ex5_sh4_x_b_29_29, ex5_sh4_x_b_28_28, ex5_sh4_x_b_27_27, ex5_sh4_x_b_26_26, ex5_sh4_x_b_25_25,
      ex5_sh4_x_b_24_24, ex5_sh4_x_b_23_23, ex5_sh4_x_b_22_22, ex5_sh4_x_b_21_21, ex5_sh4_x_b_20_20,
      ex5_sh4_x_b_19_19, ex5_sh4_x_b_18_18, ex5_sh4_x_b_17_17, ex5_sh4_x_b_16_16, ex5_sh4_x_b_15_15,
      ex5_sh4_x_b_14_14, ex5_sh4_x_b_13_13, ex5_sh4_x_b_12_12, ex5_sh4_x_b_11_11, ex5_sh4_x_b_10_10,
      ex5_sh4_x_b_9_9, ex5_sh4_x_b_8_8, ex5_sh4_x_b_7_7, ex5_sh4_x_b_6_6, ex5_sh4_x_b_5_5,
      ex5_sh4_x_b_4_4, ex5_sh4_x_b_3_3, ex5_sh4_x_b_2_2, ex5_sh4_x_b_1_1, ex5_sh4_x_b_0_0
    )
    ex5_sh4_y_b_0_0 <= (~((ex5_sh3_1_1 & ex5_shctl_01_1_1) | (ex5_sh3_0_0 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_1_1 <= (~((ex5_sh3_2_2 & ex5_shctl_01_1_1) | (ex5_sh3_1_1 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_2_2 <= (~((ex5_sh3_3_3 & ex5_shctl_01_1_1) | (ex5_sh3_2_2 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_3_3 <= (~((ex5_sh3_4_4 & ex5_shctl_01_1_1) | (ex5_sh3_3_3 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_4_4 <= (~((ex5_sh3_5_5 & ex5_shctl_01_1_1) | (ex5_sh3_4_4 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_5_5 <= (~((ex5_sh3_6_6 & ex5_shctl_01_1_1) | (ex5_sh3_5_5 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_6_6 <= (~((ex5_sh3_7_7 & ex5_shctl_01_1_1) | (ex5_sh3_6_6 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_7_7 <= (~((ex5_sh3_8_8 & ex5_shctl_01_1_1) | (ex5_sh3_7_7 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_8_8 <= (~((ex5_sh3_9_9 & ex5_shctl_01_1_1) | (ex5_sh3_8_8 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_9_9 <= (~((ex5_sh3_10_10 & ex5_shctl_01_1_1) | (ex5_sh3_9_9 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_10_10 <= (~((ex5_sh3_11_11 & ex5_shctl_01_1_1) | (ex5_sh3_10_10 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_11_11 <= (~((ex5_sh3_12_12 & ex5_shctl_01_1_1) | (ex5_sh3_11_11 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_12_12 <= (~((ex5_sh3_13_13 & ex5_shctl_01_1_1) | (ex5_sh3_12_12 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_13_13 <= (~((ex5_sh3_14_14 & ex5_shctl_01_1_1) | (ex5_sh3_13_13 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_14_14 <= (~((ex5_sh3_15_15 & ex5_shctl_01_1_1) | (ex5_sh3_14_14 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_15_15 <= (~((ex5_sh3_16_16 & ex5_shctl_01_1_1) | (ex5_sh3_15_15 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_16_16 <= (~((ex5_sh3_17_17 & ex5_shctl_01_1_1) | (ex5_sh3_16_16 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_17_17 <= (~((ex5_sh3_18_18 & ex5_shctl_01_1_1) | (ex5_sh3_17_17 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_18_18 <= (~((ex5_sh3_19_19 & ex5_shctl_01_1_1) | (ex5_sh3_18_18 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_19_19 <= (~((ex5_sh3_20_20 & ex5_shctl_01_1_1) | (ex5_sh3_19_19 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_20_20 <= (~((ex5_sh3_21_21 & ex5_shctl_01_1_1) | (ex5_sh3_20_20 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_21_21 <= (~((ex5_sh3_22_22 & ex5_shctl_01_1_1) | (ex5_sh3_21_21 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_22_22 <= (~((ex5_sh3_23_23 & ex5_shctl_01_1_1) | (ex5_sh3_22_22 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_23_23 <= (~((ex5_sh3_24_24 & ex5_shctl_01_1_1) | (ex5_sh3_23_23 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_24_24 <= (~((ex5_sh3_25_25 & ex5_shctl_01_1_1) | (ex5_sh3_24_24 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_25_25 <= (~((ex5_sh3_26_26 & ex5_shctl_01_1_1) | (ex5_sh3_25_25 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_26_26 <= (~((ex5_sh3_27_27 & ex5_shctl_01_1_1) | (ex5_sh3_26_26 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_27_27 <= (~((ex5_sh3_28_28 & ex5_shctl_01_1_1) | (ex5_sh3_27_27 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_28_28 <= (~((ex5_sh3_29_29 & ex5_shctl_01_1_1) | (ex5_sh3_28_28 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_29_29 <= (~((ex5_sh3_30_30 & ex5_shctl_01_1_1) | (ex5_sh3_29_29 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_30_30 <= (~((ex5_sh3_31_31 & ex5_shctl_01_1_1) | (ex5_sh3_30_30 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_31_31 <= (~((ex5_sh3_32_32 & ex5_shctl_01_1_1) | (ex5_sh3_31_31 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_32_32 <= (~((ex5_sh3_33_33 & ex5_shctl_01_1_1) | (ex5_sh3_32_32 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_33_33 <= (~((ex5_sh3_34_34 & ex5_shctl_01_1_1) | (ex5_sh3_33_33 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_34_34 <= (~((ex5_sh3_35_35 & ex5_shctl_01_1_1) | (ex5_sh3_34_34 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_35_35 <= (~((ex5_sh3_36_36 & ex5_shctl_01_1_1) | (ex5_sh3_35_35 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_36_36 <= (~((ex5_sh3_37_37 & ex5_shctl_01_1_1) | (ex5_sh3_36_36 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_37_37 <= (~((ex5_sh3_38_38 & ex5_shctl_01_1_1) | (ex5_sh3_37_37 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_38_38 <= (~((ex5_sh3_39_39 & ex5_shctl_01_1_1) | (ex5_sh3_38_38 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_39_39 <= (~((ex5_sh3_40_40 & ex5_shctl_01_1_1) | (ex5_sh3_39_39 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_40_40 <= (~((ex5_sh3_41_41 & ex5_shctl_01_1_1) | (ex5_sh3_40_40 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_41_41 <= (~((ex5_sh3_42_42 & ex5_shctl_01_1_1) | (ex5_sh3_41_41 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_42_42 <= (~((ex5_sh3_43_43 & ex5_shctl_01_1_1) | (ex5_sh3_42_42 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_43_43 <= (~((ex5_sh3_44_44 & ex5_shctl_01_1_1) | (ex5_sh3_43_43 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_44_44 <= (~((ex5_sh3_45_45 & ex5_shctl_01_1_1) | (ex5_sh3_44_44 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_45_45 <= (~((ex5_sh3_46_46 & ex5_shctl_01_1_1) | (ex5_sh3_45_45 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_46_46 <= (~((ex5_sh3_47_47 & ex5_shctl_01_1_1) | (ex5_sh3_46_46 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_47_47 <= (~((ex5_sh3_48_48 & ex5_shctl_01_1_1) | (ex5_sh3_47_47 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_48_48 <= (~((ex5_sh3_49_49 & ex5_shctl_01_1_1) | (ex5_sh3_48_48 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_49_49 <= (~((ex5_sh3_50_50 & ex5_shctl_01_1_1) | (ex5_sh3_49_49 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_50_50 <= (~((ex5_sh3_51_51 & ex5_shctl_01_1_1) | (ex5_sh3_50_50 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_51_51 <= (~((ex5_sh3_52_52 & ex5_shctl_01_1_1) | (ex5_sh3_51_51 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_52_52 <= (~((ex5_sh3_53_53 & ex5_shctl_01_1_1) | (ex5_sh3_52_52 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_53_53 <= (~((ex5_sh3_54_54 & ex5_shctl_01_1_1) | (ex5_sh3_53_53 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b_54_54 <= (~((ex5_sh3_55_55 & ex5_shctl_01_1_1) | (ex5_sh3_54_54 & ex5_shctl_01_0_0)))
    ex5_sh4_y_b <= cat(
      ex5_sh4_y_b_54_54, ex5_sh4_y_b_53_53, ex5_sh4_y_b_52_52, ex5_sh4_y_b_51_51, ex5_sh4_y_b_50_50,
      ex5_sh4_y_b_49_49, ex5_sh4_y_b_48_48, ex5_sh4_y_b_47_47, ex5_sh4_y_b_46_46, ex5_sh4_y_b_45_45,
      ex5_sh4_y_b_44_44, ex5_sh4_y_b_43_43, ex5_sh4_y_b_42_42, ex5_sh4_y_b_41_41, ex5_sh4_y_b_40_40,
      ex5_sh4_y_b_39_39, ex5_sh4_y_b_38_38, ex5_sh4_y_b_37_37, ex5_sh4_y_b_36_36, ex5_sh4_y_b_35_35,
      ex5_sh4_y_b_34_34, ex5_sh4_y_b_33_33, ex5_sh4_y_b_32_32, ex5_sh4_y_b_31_31, ex5_sh4_y_b_30_30,
      ex5_sh4_y_b_29_29, ex5_sh4_y_b_28_28, ex5_sh4_y_b_27_27, ex5_sh4_y_b_26_26, ex5_sh4_y_b_25_25,
      ex5_sh4_y_b_24_24, ex5_sh4_y_b_23_23, ex5_sh4_y_b_22_22, ex5_sh4_y_b_21_21, ex5_sh4_y_b_20_20,
      ex5_sh4_y_b_19_19, ex5_sh4_y_b_18_18, ex5_sh4_y_b_17_17, ex5_sh4_y_b_16_16, ex5_sh4_y_b_15_15,
      ex5_sh4_y_b_14_14, ex5_sh4_y_b_13_13, ex5_sh4_y_b_12_12, ex5_sh4_y_b_11_11, ex5_sh4_y_b_10_10,
      ex5_sh4_y_b_9_9, ex5_sh4_y_b_8_8, ex5_sh4_y_b_7_7, ex5_sh4_y_b_6_6, ex5_sh4_y_b_5_5,
      ex5_sh4_y_b_4_4, ex5_sh4_y_b_3_3, ex5_sh4_y_b_2_2, ex5_sh4_y_b_1_1, ex5_sh4_y_b_0_0
    )
    ex5_sh4_0_0 <= (~(ex5_sh4_x_b_0_0 & ex5_sh4_y_b_0_0))
    ex5_sh4_1_1 <= (~(ex5_sh4_x_b_1_1 & ex5_sh4_y_b_1_1))
    ex5_sh4_2_2 <= (~(ex5_sh4_x_b_2_2 & ex5_sh4_y_b_2_2))
    ex5_sh4_3_3 <= (~(ex5_sh4_x_b_3_3 & ex5_sh4_y_b_3_3))
    ex5_sh4_4_4 <= (~(ex5_sh4_x_b_4_4 & ex5_sh4_y_b_4_4))
    ex5_sh4_5_5 <= (~(ex5_sh4_x_b_5_5 & ex5_sh4_y_b_5_5))
    ex5_sh4_6_6 <= (~(ex5_sh4_x_b_6_6 & ex5_sh4_y_b_6_6))
    ex5_sh4_7_7 <= (~(ex5_sh4_x_b_7_7 & ex5_sh4_y_b_7_7))
    ex5_sh4_8_8 <= (~(ex5_sh4_x_b_8_8 & ex5_sh4_y_b_8_8))
    ex5_sh4_9_9 <= (~(ex5_sh4_x_b_9_9 & ex5_sh4_y_b_9_9))
    ex5_sh4_10_10 <= (~(ex5_sh4_x_b_10_10 & ex5_sh4_y_b_10_10))
    ex5_sh4_11_11 <= (~(ex5_sh4_x_b_11_11 & ex5_sh4_y_b_11_11))
    ex5_sh4_12_12 <= (~(ex5_sh4_x_b_12_12 & ex5_sh4_y_b_12_12))
    ex5_sh4_13_13 <= (~(ex5_sh4_x_b_13_13 & ex5_sh4_y_b_13_13))
    ex5_sh4_14_14 <= (~(ex5_sh4_x_b_14_14 & ex5_sh4_y_b_14_14))
    ex5_sh4_15_15 <= (~(ex5_sh4_x_b_15_15 & ex5_sh4_y_b_15_15))
    ex5_sh4_16_16 <= (~(ex5_sh4_x_b_16_16 & ex5_sh4_y_b_16_16))
    ex5_sh4_17_17 <= (~(ex5_sh4_x_b_17_17 & ex5_sh4_y_b_17_17))
    ex5_sh4_18_18 <= (~(ex5_sh4_x_b_18_18 & ex5_sh4_y_b_18_18))
    ex5_sh4_19_19 <= (~(ex5_sh4_x_b_19_19 & ex5_sh4_y_b_19_19))
    ex5_sh4_20_20 <= (~(ex5_sh4_x_b_20_20 & ex5_sh4_y_b_20_20))
    ex5_sh4_21_21 <= (~(ex5_sh4_x_b_21_21 & ex5_sh4_y_b_21_21))
    ex5_sh4_22_22 <= (~(ex5_sh4_x_b_22_22 & ex5_sh4_y_b_22_22))
    ex5_sh4_23_23 <= (~(ex5_sh4_x_b_23_23 & ex5_sh4_y_b_23_23))
    ex5_sh4_24_24 <= (~(ex5_sh4_x_b_24_24 & ex5_sh4_y_b_24_24))
    ex5_sh4_25_25 <= (~(ex5_sh4_x_b_25_25 & ex5_sh4_y_b_25_25))
    ex5_sh4_26_26 <= (~(ex5_sh4_x_b_26_26 & ex5_sh4_y_b_26_26))
    ex5_sh4_27_27 <= (~(ex5_sh4_x_b_27_27 & ex5_sh4_y_b_27_27))
    ex5_sh4_28_28 <= (~(ex5_sh4_x_b_28_28 & ex5_sh4_y_b_28_28))
    ex5_sh4_29_29 <= (~(ex5_sh4_x_b_29_29 & ex5_sh4_y_b_29_29))
    ex5_sh4_30_30 <= (~(ex5_sh4_x_b_30_30 & ex5_sh4_y_b_30_30))
    ex5_sh4_31_31 <= (~(ex5_sh4_x_b_31_31 & ex5_sh4_y_b_31_31))
    ex5_sh4_32_32 <= (~(ex5_sh4_x_b_32_32 & ex5_sh4_y_b_32_32))
    ex5_sh4_33_33 <= (~(ex5_sh4_x_b_33_33 & ex5_sh4_y_b_33_33))
    ex5_sh4_34_34 <= (~(ex5_sh4_x_b_34_34 & ex5_sh4_y_b_34_34))
    ex5_sh4_35_35 <= (~(ex5_sh4_x_b_35_35 & ex5_sh4_y_b_35_35))
    ex5_sh4_36_36 <= (~(ex5_sh4_x_b_36_36 & ex5_sh4_y_b_36_36))
    ex5_sh4_37_37 <= (~(ex5_sh4_x_b_37_37 & ex5_sh4_y_b_37_37))
    ex5_sh4_38_38 <= (~(ex5_sh4_x_b_38_38 & ex5_sh4_y_b_38_38))
    ex5_sh4_39_39 <= (~(ex5_sh4_x_b_39_39 & ex5_sh4_y_b_39_39))
    ex5_sh4_40_40 <= (~(ex5_sh4_x_b_40_40 & ex5_sh4_y_b_40_40))
    ex5_sh4_41_41 <= (~(ex5_sh4_x_b_41_41 & ex5_sh4_y_b_41_41))
    ex5_sh4_42_42 <= (~(ex5_sh4_x_b_42_42 & ex5_sh4_y_b_42_42))
    ex5_sh4_43_43 <= (~(ex5_sh4_x_b_43_43 & ex5_sh4_y_b_43_43))
    ex5_sh4_44_44 <= (~(ex5_sh4_x_b_44_44 & ex5_sh4_y_b_44_44))
    ex5_sh4_45_45 <= (~(ex5_sh4_x_b_45_45 & ex5_sh4_y_b_45_45))
    ex5_sh4_46_46 <= (~(ex5_sh4_x_b_46_46 & ex5_sh4_y_b_46_46))
    ex5_sh4_47_47 <= (~(ex5_sh4_x_b_47_47 & ex5_sh4_y_b_47_47))
    ex5_sh4_48_48 <= (~(ex5_sh4_x_b_48_48 & ex5_sh4_y_b_48_48))
    ex5_sh4_49_49 <= (~(ex5_sh4_x_b_49_49 & ex5_sh4_y_b_49_49))
    ex5_sh4_50_50 <= (~(ex5_sh4_x_b_50_50 & ex5_sh4_y_b_50_50))
    ex5_sh4_51_51 <= (~(ex5_sh4_x_b_51_51 & ex5_sh4_y_b_51_51))
    ex5_sh4_52_52 <= (~(ex5_sh4_x_b_52_52 & ex5_sh4_y_b_52_52))
    ex5_sh4_53_53 <= (~(ex5_sh4_x_b_53_53 & ex5_sh4_y_b_53_53))
    ex5_sh4_54_54 <= (~(ex5_sh4_x_b_54_54 & ex5_sh4_y_b_54_54))
    ex5_sh4 <= cat(
      ex5_sh4_54_54, ex5_sh4_53_53, ex5_sh4_52_52, ex5_sh4_51_51, ex5_sh4_50_50, ex5_sh4_49_49,
      ex5_sh4_48_48, ex5_sh4_47_47, ex5_sh4_46_46, ex5_sh4_45_45, ex5_sh4_44_44, ex5_sh4_43_43,
      ex5_sh4_42_42, ex5_sh4_41_41, ex5_sh4_40_40, ex5_sh4_39_39, ex5_sh4_38_38, ex5_sh4_37_37,
      ex5_sh4_36_36, ex5_sh4_35_35, ex5_sh4_34_34, ex5_sh4_33_33, ex5_sh4_32_32, ex5_sh4_31_31,
      ex5_sh4_30_30, ex5_sh4_29_29, ex5_sh4_28_28, ex5_sh4_27_27, ex5_sh4_26_26, ex5_sh4_25_25,
      ex5_sh4_24_24, ex5_sh4_23_23, ex5_sh4_22_22, ex5_sh4_21_21, ex5_sh4_20_20, ex5_sh4_19_19,
      ex5_sh4_18_18, ex5_sh4_17_17, ex5_sh4_16_16, ex5_sh4_15_15, ex5_sh4_14_14, ex5_sh4_13_13,
      ex5_sh4_12_12, ex5_sh4_11_11, ex5_sh4_10_10, ex5_sh4_9_9, ex5_sh4_8_8, ex5_sh4_7_7, ex5_sh4_6_6,
      ex5_sh4_5_5, ex5_sh4_4_4, ex5_sh4_3_3, ex5_sh4_2_2, ex5_sh4_1_1, ex5_sh4_0_0
    )
    ex5_sh5_x_b_0_0 <= (~(ex5_sh4_1_1 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_1_1 <= (~(ex5_sh4_2_2 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_2_2 <= (~(ex5_sh4_3_3 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_3_3 <= (~(ex5_sh4_4_4 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_4_4 <= (~(ex5_sh4_5_5 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_5_5 <= (~(ex5_sh4_6_6 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_6_6 <= (~(ex5_sh4_7_7 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_7_7 <= (~(ex5_sh4_8_8 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_8_8 <= (~(ex5_sh4_9_9 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_9_9 <= (~(ex5_sh4_10_10 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_10_10 <= (~(ex5_sh4_11_11 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_11_11 <= (~(ex5_sh4_12_12 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_12_12 <= (~(ex5_sh4_13_13 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_13_13 <= (~(ex5_sh4_14_14 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_14_14 <= (~(ex5_sh4_15_15 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_15_15 <= (~(ex5_sh4_16_16 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_16_16 <= (~(ex5_sh4_17_17 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_17_17 <= (~(ex5_sh4_18_18 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_18_18 <= (~(ex5_sh4_19_19 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_19_19 <= (~(ex5_sh4_20_20 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_20_20 <= (~(ex5_sh4_21_21 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_21_21 <= (~(ex5_sh4_22_22 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_22_22 <= (~(ex5_sh4_23_23 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_23_23 <= (~(ex5_sh4_24_24 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_24_24 <= (~(ex5_sh4_25_25 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_25_25 <= (~(ex5_sh4_26_26 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_26_26 <= (~(ex5_sh4_27_27 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_27_27 <= (~(ex5_sh4_28_28 & ex5_shift_extra_cp4_b))
    ex5_sh5_x_b_28_28 <= (~(ex5_sh4_29_29 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_29_29 <= (~(ex5_sh4_30_30 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_30_30 <= (~(ex5_sh4_31_31 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_31_31 <= (~(ex5_sh4_32_32 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_32_32 <= (~(ex5_sh4_33_33 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_33_33 <= (~(ex5_sh4_34_34 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_34_34 <= (~(ex5_sh4_35_35 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_35_35 <= (~(ex5_sh4_36_36 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_36_36 <= (~(ex5_sh4_37_37 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_37_37 <= (~(ex5_sh4_38_38 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_38_38 <= (~(ex5_sh4_39_39 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_39_39 <= (~(ex5_sh4_40_40 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_40_40 <= (~(ex5_sh4_41_41 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_41_41 <= (~(ex5_sh4_42_42 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_42_42 <= (~(ex5_sh4_43_43 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_43_43 <= (~(ex5_sh4_44_44 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_44_44 <= (~(ex5_sh4_45_45 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_45_45 <= (~(ex5_sh4_46_46 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_46_46 <= (~(ex5_sh4_47_47 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_47_47 <= (~(ex5_sh4_48_48 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_48_48 <= (~(ex5_sh4_49_49 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_49_49 <= (~(ex5_sh4_50_50 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_50_50 <= (~(ex5_sh4_51_51 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_51_51 <= (~(ex5_sh4_52_52 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_52_52 <= (~(ex5_sh4_53_53 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b_53_53 <= (~(ex5_sh4_54_54 & ex5_shift_extra_cp3_b))
    ex5_sh5_x_b <= cat(
      ex5_sh5_x_b_53_53, ex5_sh5_x_b_52_52, ex5_sh5_x_b_51_51, ex5_sh5_x_b_50_50, ex5_sh5_x_b_49_49,
      ex5_sh5_x_b_48_48, ex5_sh5_x_b_47_47, ex5_sh5_x_b_46_46, ex5_sh5_x_b_45_45, ex5_sh5_x_b_44_44,
      ex5_sh5_x_b_43_43, ex5_sh5_x_b_42_42, ex5_sh5_x_b_41_41, ex5_sh5_x_b_40_40, ex5_sh5_x_b_39_39,
      ex5_sh5_x_b_38_38, ex5_sh5_x_b_37_37, ex5_sh5_x_b_36_36, ex5_sh5_x_b_35_35, ex5_sh5_x_b_34_34,
      ex5_sh5_x_b_33_33, ex5_sh5_x_b_32_32, ex5_sh5_x_b_31_31, ex5_sh5_x_b_30_30, ex5_sh5_x_b_29_29,
      ex5_sh5_x_b_28_28, ex5_sh5_x_b_27_27, ex5_sh5_x_b_26_26, ex5_sh5_x_b_25_25, ex5_sh5_x_b_24_24,
      ex5_sh5_x_b_23_23, ex5_sh5_x_b_22_22, ex5_sh5_x_b_21_21, ex5_sh5_x_b_20_20, ex5_sh5_x_b_19_19,
      ex5_sh5_x_b_18_18, ex5_sh5_x_b_17_17, ex5_sh5_x_b_16_16, ex5_sh5_x_b_15_15, ex5_sh5_x_b_14_14,
      ex5_sh5_x_b_13_13, ex5_sh5_x_b_12_12, ex5_sh5_x_b_11_11, ex5_sh5_x_b_10_10, ex5_sh5_x_b_9_9,
      ex5_sh5_x_b_8_8, ex5_sh5_x_b_7_7, ex5_sh5_x_b_6_6, ex5_sh5_x_b_5_5, ex5_sh5_x_b_4_4,
      ex5_sh5_x_b_3_3, ex5_sh5_x_b_2_2, ex5_sh5_x_b_1_1, ex5_sh5_x_b_0_0
    )
    ex5_sh5_y_b_0_0 <= (~(ex5_sh4_0_0 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_1_1 <= (~(ex5_sh4_1_1 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_2_2 <= (~(ex5_sh4_2_2 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_3_3 <= (~(ex5_sh4_3_3 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_4_4 <= (~(ex5_sh4_4_4 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_5_5 <= (~(ex5_sh4_5_5 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_6_6 <= (~(ex5_sh4_6_6 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_7_7 <= (~(ex5_sh4_7_7 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_8_8 <= (~(ex5_sh4_8_8 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_9_9 <= (~(ex5_sh4_9_9 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_10_10 <= (~(ex5_sh4_10_10 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_11_11 <= (~(ex5_sh4_11_11 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_12_12 <= (~(ex5_sh4_12_12 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_13_13 <= (~(ex5_sh4_13_13 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_14_14 <= (~(ex5_sh4_14_14 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_15_15 <= (~(ex5_sh4_15_15 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_16_16 <= (~(ex5_sh4_16_16 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_17_17 <= (~(ex5_sh4_17_17 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_18_18 <= (~(ex5_sh4_18_18 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_19_19 <= (~(ex5_sh4_19_19 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_20_20 <= (~(ex5_sh4_20_20 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_21_21 <= (~(ex5_sh4_21_21 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_22_22 <= (~(ex5_sh4_22_22 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_23_23 <= (~(ex5_sh4_23_23 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_24_24 <= (~(ex5_sh4_24_24 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_25_25 <= (~(ex5_sh4_25_25 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_26_26 <= (~(ex5_sh4_26_26 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_27_27 <= (~(ex5_sh4_27_27 & ex5_shift_extra_cp4))
    ex5_sh5_y_b_28_28 <= (~(ex5_sh4_28_28 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_29_29 <= (~(ex5_sh4_29_29 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_30_30 <= (~(ex5_sh4_30_30 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_31_31 <= (~(ex5_sh4_31_31 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_32_32 <= (~(ex5_sh4_32_32 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_33_33 <= (~(ex5_sh4_33_33 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_34_34 <= (~(ex5_sh4_34_34 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_35_35 <= (~(ex5_sh4_35_35 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_36_36 <= (~(ex5_sh4_36_36 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_37_37 <= (~(ex5_sh4_37_37 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_38_38 <= (~(ex5_sh4_38_38 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_39_39 <= (~(ex5_sh4_39_39 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_40_40 <= (~(ex5_sh4_40_40 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_41_41 <= (~(ex5_sh4_41_41 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_42_42 <= (~(ex5_sh4_42_42 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_43_43 <= (~(ex5_sh4_43_43 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_44_44 <= (~(ex5_sh4_44_44 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_45_45 <= (~(ex5_sh4_45_45 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_46_46 <= (~(ex5_sh4_46_46 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_47_47 <= (~(ex5_sh4_47_47 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_48_48 <= (~(ex5_sh4_48_48 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_49_49 <= (~(ex5_sh4_49_49 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_50_50 <= (~(ex5_sh4_50_50 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_51_51 <= (~(ex5_sh4_51_51 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_52_52 <= (~(ex5_sh4_52_52 & ex5_shift_extra_cp3))
    ex5_sh5_y_b_53_53 <= (~(ex5_sh4_53_53 & ex5_shift_extra_cp3))
    ex5_sh5_y_b <= cat(
      ex5_sh5_y_b_53_53, ex5_sh5_y_b_52_52, ex5_sh5_y_b_51_51, ex5_sh5_y_b_50_50, ex5_sh5_y_b_49_49,
      ex5_sh5_y_b_48_48, ex5_sh5_y_b_47_47, ex5_sh5_y_b_46_46, ex5_sh5_y_b_45_45, ex5_sh5_y_b_44_44,
      ex5_sh5_y_b_43_43, ex5_sh5_y_b_42_42, ex5_sh5_y_b_41_41, ex5_sh5_y_b_40_40, ex5_sh5_y_b_39_39,
      ex5_sh5_y_b_38_38, ex5_sh5_y_b_37_37, ex5_sh5_y_b_36_36, ex5_sh5_y_b_35_35, ex5_sh5_y_b_34_34,
      ex5_sh5_y_b_33_33, ex5_sh5_y_b_32_32, ex5_sh5_y_b_31_31, ex5_sh5_y_b_30_30, ex5_sh5_y_b_29_29,
      ex5_sh5_y_b_28_28, ex5_sh5_y_b_27_27, ex5_sh5_y_b_26_26, ex5_sh5_y_b_25_25, ex5_sh5_y_b_24_24,
      ex5_sh5_y_b_23_23, ex5_sh5_y_b_22_22, ex5_sh5_y_b_21_21, ex5_sh5_y_b_20_20, ex5_sh5_y_b_19_19,
      ex5_sh5_y_b_18_18, ex5_sh5_y_b_17_17, ex5_sh5_y_b_16_16, ex5_sh5_y_b_15_15, ex5_sh5_y_b_14_14,
      ex5_sh5_y_b_13_13, ex5_sh5_y_b_12_12, ex5_sh5_y_b_11_11, ex5_sh5_y_b_10_10, ex5_sh5_y_b_9_9,
      ex5_sh5_y_b_8_8, ex5_sh5_y_b_7_7, ex5_sh5_y_b_6_6, ex5_sh5_y_b_5_5, ex5_sh5_y_b_4_4,
      ex5_sh5_y_b_3_3, ex5_sh5_y_b_2_2, ex5_sh5_y_b_1_1, ex5_sh5_y_b_0_0
    )
  end
end
