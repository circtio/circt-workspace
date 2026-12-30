# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_rptr_groups.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/fpu/rtl/fpu_rptr_groups.v:22 (fixed configuration)
class FpuRptrGroups < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_rptr_groups"
  end

  input :inq_in1, width: 64
  input :inq_in2, width: 64
  input :inq_id, width: 5
  input :inq_op, width: 8
  input :inq_rnd_mode, width: 2
  input :inq_in1_50_0_neq_0
  input :inq_in1_53_0_neq_0
  input :inq_in1_53_32_neq_0
  input :inq_in1_exp_eq_0
  input :inq_in1_exp_neq_ffs
  input :inq_in2_50_0_neq_0
  input :inq_in2_53_0_neq_0
  input :inq_in2_53_32_neq_0
  input :inq_in2_exp_eq_0
  input :inq_in2_exp_neq_ffs
  input :ctu_tst_macrotest
  input :ctu_tst_pre_grst_l
  input :ctu_tst_scan_disable
  input :ctu_tst_scanmode
  input :ctu_tst_short_chain
  input :global_shift_enable
  input :grst_l
  input :cluster_cken
  input :se
  input :arst_l
  input :fpu_grst_l
  input :fmul_clken_l
  input :fdiv_clken_l
  input :scan_manual_6
  input :si
  input :so_unbuf
  input :pcx_fpio_data_px2, width: 124
  input :pcx_fpio_data_rdy_px2
  input :fp_cpx_req_cq, width: 8
  input :fp_cpx_data_ca, width: 145
  input :inq_sram_din_unbuf, width: 156
  output :inq_in1_add_buf1, width: 64
  output :inq_in1_mul_buf1, width: 64
  output :inq_in1_div_buf1, width: 64
  output :inq_in2_add_buf1, width: 64
  output :inq_in2_mul_buf1, width: 64
  output :inq_in2_div_buf1, width: 64
  output :inq_id_add_buf1, width: 5
  output :inq_id_mul_buf1, width: 5
  output :inq_id_div_buf1, width: 5
  output :inq_op_add_buf1, width: 8
  output :inq_op_div_buf1, width: 8
  output :inq_op_mul_buf1, width: 8
  output :inq_rnd_mode_add_buf1, width: 2
  output :inq_rnd_mode_div_buf1, width: 2
  output :inq_rnd_mode_mul_buf1, width: 2
  output :inq_in1_50_0_neq_0_add_buf1
  output :inq_in1_50_0_neq_0_mul_buf1
  output :inq_in1_50_0_neq_0_div_buf1
  output :inq_in1_53_0_neq_0_add_buf1
  output :inq_in1_53_0_neq_0_mul_buf1
  output :inq_in1_53_0_neq_0_div_buf1
  output :inq_in1_53_32_neq_0_add_buf1
  output :inq_in1_53_32_neq_0_mul_buf1
  output :inq_in1_53_32_neq_0_div_buf1
  output :inq_in1_exp_eq_0_add_buf1
  output :inq_in1_exp_eq_0_mul_buf1
  output :inq_in1_exp_eq_0_div_buf1
  output :inq_in1_exp_neq_ffs_add_buf1
  output :inq_in1_exp_neq_ffs_mul_buf1
  output :inq_in1_exp_neq_ffs_div_buf1
  output :inq_in2_50_0_neq_0_add_buf1
  output :inq_in2_50_0_neq_0_mul_buf1
  output :inq_in2_50_0_neq_0_div_buf1
  output :inq_in2_53_0_neq_0_add_buf1
  output :inq_in2_53_0_neq_0_mul_buf1
  output :inq_in2_53_0_neq_0_div_buf1
  output :inq_in2_53_32_neq_0_add_buf1
  output :inq_in2_53_32_neq_0_mul_buf1
  output :inq_in2_53_32_neq_0_div_buf1
  output :inq_in2_exp_eq_0_add_buf1
  output :inq_in2_exp_eq_0_mul_buf1
  output :inq_in2_exp_eq_0_div_buf1
  output :inq_in2_exp_neq_ffs_add_buf1
  output :inq_in2_exp_neq_ffs_mul_buf1
  output :inq_in2_exp_neq_ffs_div_buf1
  output :ctu_tst_macrotest_buf1
  output :ctu_tst_pre_grst_l_buf1
  output :ctu_tst_scan_disable_buf1
  output :ctu_tst_scanmode_buf1
  output :ctu_tst_short_chain_buf1
  output :global_shift_enable_buf1
  output :grst_l_buf1
  output :cluster_cken_buf1
  output :se_add_exp_buf2
  output :se_add_frac_buf2
  output :se_out_buf2
  output :se_mul64_buf2
  output :se_cluster_header_buf2
  output :se_in_buf3
  output :se_mul_buf4
  output :se_div_buf5
  output :arst_l_div_buf2
  output :arst_l_mul_buf2
  output :arst_l_cluster_header_buf2
  output :arst_l_in_buf3
  output :arst_l_out_buf3
  output :arst_l_add_buf4
  output :fpu_grst_l_mul_buf1
  output :fpu_grst_l_in_buf2
  output :fpu_grst_l_add_buf3
  output :fmul_clken_l_buf1
  output :fdiv_clken_l_div_exp_buf1
  output :fdiv_clken_l_div_frac_buf1
  output :scan_manual_6_buf1
  output :si_buf1
  output :so
  output :pcx_fpio_data_px2_buf1, width: 124
  output :pcx_fpio_data_rdy_px2_buf1
  output :fp_cpx_req_cq_buf1, width: 8
  output :fp_cpx_data_ca_buf1, width: 145
  output :inq_sram_din_buf1, width: 156

  wire :inq_id_add_buf1_unused, width: 4
  wire :inq_id_mul_buf1_unused, width: 3
  wire :inq_id_div_buf1_unused, width: 5
  wire :ctu_tst_buf1_lo_unused, width: 2
  wire :cluster_cken_buf1_unused, width: 2
  wire :se_mul64_buf2_unused, width: 2
  wire :arst_l_buf1_unused, width: 3
  wire :fdiv_clken_l_buf1_unused, width: 2
  wire :so_cluster_header_buf1_unused, width: 3
  wire :si_buf1_unused, width: 3
  wire :pcx_fpio_data_px2_buf1_unused, width: 3
  wire :fp_cpx_buf1_9_unused, width: 6
  wire :se_add_buf1
  wire :se_mul64_buf1
  wire :so_buf1
  wire :se_buf1_unused
  wire :se_add_buf2_unused
  wire :arst_l_buf1
  wire :i_inq_in1_add_buf1_hi_in, width: 32
  wire :i_inq_in1_add_buf1_hi_out, width: 32
  wire :i_inq_in1_add_buf1_lo_in, width: 32
  wire :i_inq_in1_add_buf1_lo_out, width: 32
  wire :i_inq_in1_mul_buf1_hi_in, width: 32
  wire :i_inq_in1_mul_buf1_hi_out, width: 32
  wire :i_inq_in1_mul_buf1_lo_in, width: 32
  wire :i_inq_in1_mul_buf1_lo_out, width: 32
  wire :i_inq_in1_div_buf1_out, width: 64
  wire :i_inq_in2_add_buf1_hi_in, width: 32
  wire :i_inq_in2_add_buf1_hi_out, width: 32
  wire :i_inq_in2_add_buf1_lo_in, width: 32
  wire :i_inq_in2_add_buf1_lo_out, width: 32
  wire :i_inq_in2_mul_buf1_hi_in, width: 32
  wire :i_inq_in2_mul_buf1_hi_out, width: 32
  wire :i_inq_in2_mul_buf1_lo_in, width: 32
  wire :i_inq_in2_mul_buf1_lo_out, width: 32
  wire :i_inq_in2_div_buf1_out, width: 64
  wire :i_inq_id_add_buf1_in, width: 32
  wire :i_inq_id_add_buf1_out, width: 32
  wire :i_inq_id_mul_buf1_in, width: 32
  wire :i_inq_id_mul_buf1_out, width: 32
  wire :i_inq_id_div_buf1_in, width: 32
  wire :i_inq_id_div_buf1_out, width: 32
  wire :i_ctu_tst_buf1_hi_in, width: 4
  wire :i_ctu_tst_buf1_hi_out, width: 4
  wire :i_ctu_tst_buf1_lo_in, width: 4
  wire :i_ctu_tst_buf1_lo_out, width: 4
  wire :i_cluster_cken_buf1_in, width: 4
  wire :i_cluster_cken_buf1_out, width: 4
  wire :i_se_buf1_in, width: 4
  wire :i_se_buf1_out, width: 4
  wire :i_se_add_buf2_in, width: 4
  wire :i_se_add_buf2_out, width: 4
  wire :i_se_mul64_buf2_in, width: 4
  wire :i_se_mul64_buf2_out, width: 4
  wire :i_arst_l_buf1_in, width: 4
  wire :i_arst_l_buf1_out, width: 4
  wire :i_arst_l_buf2_in, width: 4
  wire :i_arst_l_buf2_out, width: 4
  wire :i_fdiv_clken_l_buf1_in, width: 4
  wire :i_fdiv_clken_l_buf1_out, width: 4
  wire :i_so_cluster_header_buf1_in, width: 4
  wire :i_so_cluster_header_buf1_out, width: 4
  wire :i_si_buf1_in, width: 4
  wire :i_si_buf1_out, width: 4
  wire :i_pcx_fpio_buf1_0_in, width: 16
  wire :i_pcx_fpio_buf1_0_out, width: 16
  wire :i_pcx_fpio_buf1_1_in, width: 16
  wire :i_pcx_fpio_buf1_1_out, width: 16
  wire :i_pcx_fpio_buf1_2_in, width: 16
  wire :i_pcx_fpio_buf1_2_out, width: 16
  wire :i_pcx_fpio_buf1_3_in, width: 16
  wire :i_pcx_fpio_buf1_3_out, width: 16
  wire :i_pcx_fpio_buf1_4_in, width: 16
  wire :i_pcx_fpio_buf1_4_out, width: 16
  wire :i_pcx_fpio_buf1_5_in, width: 16
  wire :i_pcx_fpio_buf1_5_out, width: 16
  wire :i_pcx_fpio_buf1_6_in, width: 16
  wire :i_pcx_fpio_buf1_6_out, width: 16
  wire :i_pcx_fpio_buf1_7_in, width: 16
  wire :i_pcx_fpio_buf1_7_out, width: 16
  wire :i_fp_cpx_buf1_0_in, width: 16
  wire :i_fp_cpx_buf1_0_out, width: 16
  wire :i_fp_cpx_buf1_1_in, width: 16
  wire :i_fp_cpx_buf1_1_out, width: 16
  wire :i_fp_cpx_buf1_2_in, width: 16
  wire :i_fp_cpx_buf1_2_out, width: 16
  wire :i_fp_cpx_buf1_3_in, width: 16
  wire :i_fp_cpx_buf1_3_out, width: 16
  wire :i_fp_cpx_buf1_4_in, width: 16
  wire :i_fp_cpx_buf1_4_out, width: 16
  wire :i_fp_cpx_buf1_5_in, width: 16
  wire :i_fp_cpx_buf1_5_out, width: 16
  wire :i_fp_cpx_buf1_6_in, width: 16
  wire :i_fp_cpx_buf1_6_out, width: 16
  wire :i_fp_cpx_buf1_7_in, width: 16
  wire :i_fp_cpx_buf1_7_out, width: 16
  wire :i_fp_cpx_buf1_8_in, width: 16
  wire :i_fp_cpx_buf1_8_out, width: 16
  wire :i_fp_cpx_buf1_9_in, width: 16
  wire :i_fp_cpx_buf1_9_out, width: 16
  wire :i_inq_sram_din_buf1_out, width: 156
  wire :pcx_fpio_data_px2_buf1_3_0, width: 4
  wire :pcx_fpio_data_px2_buf1_50_36, width: 15
  wire :pcx_fpio_data_px2_buf1_63_51, width: 13
  wire :pcx_fpio_data_px2_buf1_64_64
  wire :pcx_fpio_data_px2_buf1_65_65
  wire :pcx_fpio_data_px2_buf1_66_66
  wire :pcx_fpio_data_px2_buf1_67_67
  wire :pcx_fpio_data_px2_buf1_68_68
  wire :pcx_fpio_data_px2_buf1_69_69
  wire :pcx_fpio_data_px2_buf1_70_70
  wire :pcx_fpio_data_px2_buf1_71_71
  wire :pcx_fpio_data_px2_buf1_72_72
  wire :pcx_fpio_data_px2_buf1_73_73
  wire :pcx_fpio_data_px2_buf1_74_74
  wire :pcx_fpio_data_px2_buf1_75_75
  wire :pcx_fpio_data_px2_buf1_76_76
  wire :pcx_fpio_data_px2_buf1_77_77
  wire :pcx_fpio_data_px2_buf1_78_78
  wire :pcx_fpio_data_px2_buf1_79_79
  wire :pcx_fpio_data_px2_buf1_80_80
  wire :pcx_fpio_data_px2_buf1_81_81
  wire :pcx_fpio_data_px2_buf1_82_82
  wire :pcx_fpio_data_px2_buf1_83_83
  wire :pcx_fpio_data_px2_buf1_84_84
  wire :pcx_fpio_data_px2_buf1_85_85
  wire :pcx_fpio_data_px2_buf1_86_86
  wire :pcx_fpio_data_px2_buf1_87_87
  wire :pcx_fpio_data_px2_buf1_88_88
  wire :pcx_fpio_data_px2_buf1_89_89
  wire :pcx_fpio_data_px2_buf1_90_90
  wire :pcx_fpio_data_px2_buf1_91_91
  wire :pcx_fpio_data_px2_buf1_92_92
  wire :pcx_fpio_data_px2_buf1_93_93
  wire :pcx_fpio_data_px2_buf1_94_94
  wire :pcx_fpio_data_px2_buf1_95_95
  wire :pcx_fpio_data_px2_buf1_96_96
  wire :pcx_fpio_data_px2_buf1_97_97
  wire :pcx_fpio_data_px2_buf1_98_98
  wire :pcx_fpio_data_px2_buf1_99_99
  wire :pcx_fpio_data_px2_buf1_100_100
  wire :pcx_fpio_data_px2_buf1_101_101
  wire :pcx_fpio_data_px2_buf1_102_102
  wire :pcx_fpio_data_px2_buf1_103_103
  wire :pcx_fpio_data_px2_buf1_104_104
  wire :pcx_fpio_data_px2_buf1_105_105
  wire :pcx_fpio_data_px2_buf1_106_106
  wire :pcx_fpio_data_px2_buf1_107_107
  wire :pcx_fpio_data_px2_buf1_108_108
  wire :pcx_fpio_data_px2_buf1_109_109
  wire :pcx_fpio_data_px2_buf1_110_110
  wire :pcx_fpio_data_px2_buf1_111_111
  wire :pcx_fpio_data_px2_buf1_112_112
  wire :pcx_fpio_data_px2_buf1_113_113
  wire :pcx_fpio_data_px2_buf1_114_114
  wire :pcx_fpio_data_px2_buf1_115_115
  wire :pcx_fpio_data_px2_buf1_116_116
  wire :pcx_fpio_data_px2_buf1_117_117
  wire :pcx_fpio_data_px2_buf1_118_118
  wire :pcx_fpio_data_px2_buf1_119_119
  wire :pcx_fpio_data_px2_buf1_120_120
  wire :pcx_fpio_data_px2_buf1_121_121
  wire :pcx_fpio_data_px2_buf1_122_122
  wire :pcx_fpio_data_px2_buf1_123_123
  wire :fp_cpx_req_cq_buf1_0_0
  wire :fp_cpx_req_cq_buf1_1_1
  wire :fp_cpx_req_cq_buf1_2_2
  wire :fp_cpx_req_cq_buf1_3_3
  wire :fp_cpx_req_cq_buf1_4_4
  wire :fp_cpx_req_cq_buf1_5_5
  wire :fp_cpx_req_cq_buf1_6_6
  wire :fp_cpx_req_cq_buf1_7_7
  wire :fp_cpx_data_ca_buf1_0_0
  wire :fp_cpx_data_ca_buf1_1_1
  wire :fp_cpx_data_ca_buf1_2_2
  wire :fp_cpx_data_ca_buf1_3_3
  wire :fp_cpx_data_ca_buf1_4_4
  wire :fp_cpx_data_ca_buf1_5_5
  wire :fp_cpx_data_ca_buf1_6_6
  wire :fp_cpx_data_ca_buf1_7_7
  wire :fp_cpx_data_ca_buf1_8_8
  wire :fp_cpx_data_ca_buf1_9_9
  wire :fp_cpx_data_ca_buf1_10_10
  wire :fp_cpx_data_ca_buf1_11_11
  wire :fp_cpx_data_ca_buf1_12_12
  wire :fp_cpx_data_ca_buf1_13_13
  wire :fp_cpx_data_ca_buf1_14_14
  wire :fp_cpx_data_ca_buf1_15_15
  wire :fp_cpx_data_ca_buf1_16_16
  wire :fp_cpx_data_ca_buf1_17_17
  wire :fp_cpx_data_ca_buf1_18_18
  wire :fp_cpx_data_ca_buf1_19_19
  wire :fp_cpx_data_ca_buf1_20_20
  wire :fp_cpx_data_ca_buf1_21_21
  wire :fp_cpx_data_ca_buf1_22_22
  wire :fp_cpx_data_ca_buf1_23_23
  wire :fp_cpx_data_ca_buf1_24_24
  wire :fp_cpx_data_ca_buf1_25_25
  wire :fp_cpx_data_ca_buf1_26_26
  wire :fp_cpx_data_ca_buf1_27_27
  wire :fp_cpx_data_ca_buf1_28_28
  wire :fp_cpx_data_ca_buf1_29_29
  wire :fp_cpx_data_ca_buf1_30_30
  wire :fp_cpx_data_ca_buf1_31_31
  wire :fp_cpx_data_ca_buf1_32_32
  wire :fp_cpx_data_ca_buf1_33_33
  wire :fp_cpx_data_ca_buf1_34_34
  wire :fp_cpx_data_ca_buf1_35_35
  wire :fp_cpx_data_ca_buf1_36_36
  wire :fp_cpx_data_ca_buf1_37_37
  wire :fp_cpx_data_ca_buf1_38_38
  wire :fp_cpx_data_ca_buf1_39_39
  wire :fp_cpx_data_ca_buf1_40_40
  wire :fp_cpx_data_ca_buf1_41_41
  wire :fp_cpx_data_ca_buf1_42_42
  wire :fp_cpx_data_ca_buf1_43_43
  wire :fp_cpx_data_ca_buf1_44_44
  wire :fp_cpx_data_ca_buf1_45_45
  wire :fp_cpx_data_ca_buf1_46_46
  wire :fp_cpx_data_ca_buf1_47_47
  wire :fp_cpx_data_ca_buf1_48_48
  wire :fp_cpx_data_ca_buf1_49_49
  wire :fp_cpx_data_ca_buf1_50_50
  wire :fp_cpx_data_ca_buf1_51_51
  wire :fp_cpx_data_ca_buf1_52_52
  wire :fp_cpx_data_ca_buf1_53_53
  wire :fp_cpx_data_ca_buf1_54_54
  wire :fp_cpx_data_ca_buf1_55_55
  wire :fp_cpx_data_ca_buf1_56_56
  wire :fp_cpx_data_ca_buf1_57_57
  wire :fp_cpx_data_ca_buf1_58_58
  wire :fp_cpx_data_ca_buf1_59_59
  wire :fp_cpx_data_ca_buf1_60_60
  wire :fp_cpx_data_ca_buf1_61_61
  wire :fp_cpx_data_ca_buf1_62_62
  wire :fp_cpx_data_ca_buf1_63_63
  wire :fp_cpx_data_ca_buf1_64_64
  wire :fp_cpx_data_ca_buf1_65_65
  wire :fp_cpx_data_ca_buf1_66_66
  wire :fp_cpx_data_ca_buf1_67_67
  wire :fp_cpx_data_ca_buf1_68_68
  wire :fp_cpx_data_ca_buf1_69_69
  wire :fp_cpx_data_ca_buf1_70_70
  wire :fp_cpx_data_ca_buf1_71_71
  wire :fp_cpx_data_ca_buf1_72_72
  wire :fp_cpx_data_ca_buf1_73_73
  wire :fp_cpx_data_ca_buf1_74_74
  wire :fp_cpx_data_ca_buf1_75_75
  wire :fp_cpx_data_ca_buf1_76_76
  wire :fp_cpx_data_ca_buf1_77_77
  wire :fp_cpx_data_ca_buf1_78_78
  wire :fp_cpx_data_ca_buf1_79_79
  wire :fp_cpx_data_ca_buf1_80_80
  wire :fp_cpx_data_ca_buf1_81_81
  wire :fp_cpx_data_ca_buf1_82_82
  wire :fp_cpx_data_ca_buf1_83_83
  wire :fp_cpx_data_ca_buf1_84_84
  wire :fp_cpx_data_ca_buf1_85_85
  wire :fp_cpx_data_ca_buf1_86_86
  wire :fp_cpx_data_ca_buf1_87_87
  wire :fp_cpx_data_ca_buf1_88_88
  wire :fp_cpx_data_ca_buf1_89_89
  wire :fp_cpx_data_ca_buf1_90_90
  wire :fp_cpx_data_ca_buf1_91_91
  wire :fp_cpx_data_ca_buf1_92_92
  wire :fp_cpx_data_ca_buf1_93_93
  wire :fp_cpx_data_ca_buf1_94_94
  wire :fp_cpx_data_ca_buf1_95_95
  wire :fp_cpx_data_ca_buf1_96_96
  wire :fp_cpx_data_ca_buf1_97_97
  wire :fp_cpx_data_ca_buf1_98_98
  wire :fp_cpx_data_ca_buf1_99_99
  wire :fp_cpx_data_ca_buf1_100_100
  wire :fp_cpx_data_ca_buf1_101_101
  wire :fp_cpx_data_ca_buf1_102_102
  wire :fp_cpx_data_ca_buf1_103_103
  wire :fp_cpx_data_ca_buf1_104_104
  wire :fp_cpx_data_ca_buf1_105_105
  wire :fp_cpx_data_ca_buf1_106_106
  wire :fp_cpx_data_ca_buf1_107_107
  wire :fp_cpx_data_ca_buf1_108_108
  wire :fp_cpx_data_ca_buf1_109_109
  wire :fp_cpx_data_ca_buf1_110_110
  wire :fp_cpx_data_ca_buf1_111_111
  wire :fp_cpx_data_ca_buf1_112_112
  wire :fp_cpx_data_ca_buf1_113_113
  wire :fp_cpx_data_ca_buf1_114_114
  wire :fp_cpx_data_ca_buf1_115_115
  wire :fp_cpx_data_ca_buf1_116_116
  wire :fp_cpx_data_ca_buf1_117_117
  wire :fp_cpx_data_ca_buf1_118_118
  wire :fp_cpx_data_ca_buf1_119_119
  wire :fp_cpx_data_ca_buf1_120_120
  wire :fp_cpx_data_ca_buf1_121_121
  wire :fp_cpx_data_ca_buf1_122_122
  wire :fp_cpx_data_ca_buf1_123_123
  wire :fp_cpx_data_ca_buf1_124_124
  wire :fp_cpx_data_ca_buf1_125_125
  wire :fp_cpx_data_ca_buf1_126_126
  wire :fp_cpx_data_ca_buf1_127_127
  wire :fp_cpx_data_ca_buf1_128_128
  wire :fp_cpx_data_ca_buf1_129_129
  wire :fp_cpx_data_ca_buf1_130_130
  wire :fp_cpx_data_ca_buf1_131_131
  wire :fp_cpx_data_ca_buf1_132_132
  wire :fp_cpx_data_ca_buf1_133_133
  wire :fp_cpx_data_ca_buf1_134_134
  wire :fp_cpx_data_ca_buf1_135_135
  wire :fp_cpx_data_ca_buf1_136_136
  wire :fp_cpx_data_ca_buf1_137_137
  wire :fp_cpx_data_ca_buf1_138_138
  wire :fp_cpx_data_ca_buf1_139_139
  wire :fp_cpx_data_ca_buf1_140_140
  wire :fp_cpx_data_ca_buf1_141_141
  wire :fp_cpx_data_ca_buf1_142_142
  wire :fp_cpx_data_ca_buf1_143_143
  wire :fp_cpx_data_ca_buf1_144_144

  instance :i_inq_in1_add_buf1_hi, FpuBufrptGrp32
  port :i_inq_in1_add_buf1_hi_in => [:i_inq_in1_add_buf1_hi, :_in]
  port [:i_inq_in1_add_buf1_hi, :out] => :i_inq_in1_add_buf1_hi_out

  instance :i_inq_in1_add_buf1_lo, FpuBufrptGrp32
  port :i_inq_in1_add_buf1_lo_in => [:i_inq_in1_add_buf1_lo, :_in]
  port [:i_inq_in1_add_buf1_lo, :out] => :i_inq_in1_add_buf1_lo_out

  instance :i_inq_in1_mul_buf1_hi, FpuBufrptGrp32
  port :i_inq_in1_mul_buf1_hi_in => [:i_inq_in1_mul_buf1_hi, :_in]
  port [:i_inq_in1_mul_buf1_hi, :out] => :i_inq_in1_mul_buf1_hi_out

  instance :i_inq_in1_mul_buf1_lo, FpuBufrptGrp32
  port :i_inq_in1_mul_buf1_lo_in => [:i_inq_in1_mul_buf1_lo, :_in]
  port [:i_inq_in1_mul_buf1_lo, :out] => :i_inq_in1_mul_buf1_lo_out

  instance :i_inq_in1_div_buf1, FpuBufrptGrp64
  port :inq_in1 => [:i_inq_in1_div_buf1, :_in]
  port [:i_inq_in1_div_buf1, :out] => :i_inq_in1_div_buf1_out

  instance :i_inq_in2_add_buf1_hi, FpuBufrptGrp32
  port :i_inq_in2_add_buf1_hi_in => [:i_inq_in2_add_buf1_hi, :_in]
  port [:i_inq_in2_add_buf1_hi, :out] => :i_inq_in2_add_buf1_hi_out

  instance :i_inq_in2_add_buf1_lo, FpuBufrptGrp32
  port :i_inq_in2_add_buf1_lo_in => [:i_inq_in2_add_buf1_lo, :_in]
  port [:i_inq_in2_add_buf1_lo, :out] => :i_inq_in2_add_buf1_lo_out

  instance :i_inq_in2_mul_buf1_hi, FpuBufrptGrp32
  port :i_inq_in2_mul_buf1_hi_in => [:i_inq_in2_mul_buf1_hi, :_in]
  port [:i_inq_in2_mul_buf1_hi, :out] => :i_inq_in2_mul_buf1_hi_out

  instance :i_inq_in2_mul_buf1_lo, FpuBufrptGrp32
  port :i_inq_in2_mul_buf1_lo_in => [:i_inq_in2_mul_buf1_lo, :_in]
  port [:i_inq_in2_mul_buf1_lo, :out] => :i_inq_in2_mul_buf1_lo_out

  instance :i_inq_in2_div_buf1, FpuBufrptGrp64
  port :inq_in2 => [:i_inq_in2_div_buf1, :_in]
  port [:i_inq_in2_div_buf1, :out] => :i_inq_in2_div_buf1_out

  instance :i_inq_id_add_buf1, FpuBufrptGrp32
  port :i_inq_id_add_buf1_in => [:i_inq_id_add_buf1, :_in]
  port [:i_inq_id_add_buf1, :out] => :i_inq_id_add_buf1_out

  instance :i_inq_id_mul_buf1, FpuBufrptGrp32
  port :i_inq_id_mul_buf1_in => [:i_inq_id_mul_buf1, :_in]
  port [:i_inq_id_mul_buf1, :out] => :i_inq_id_mul_buf1_out

  instance :i_inq_id_div_buf1, FpuBufrptGrp32
  port :i_inq_id_div_buf1_in => [:i_inq_id_div_buf1, :_in]
  port [:i_inq_id_div_buf1, :out] => :i_inq_id_div_buf1_out

  instance :i_ctu_tst_buf1_hi, FpuBufrptGrp4
  port :i_ctu_tst_buf1_hi_in => [:i_ctu_tst_buf1_hi, :_in]
  port [:i_ctu_tst_buf1_hi, :out] => :i_ctu_tst_buf1_hi_out

  instance :i_ctu_tst_buf1_lo, FpuBufrptGrp4
  port :i_ctu_tst_buf1_lo_in => [:i_ctu_tst_buf1_lo, :_in]
  port [:i_ctu_tst_buf1_lo, :out] => :i_ctu_tst_buf1_lo_out

  instance :i_cluster_cken_buf1, FpuBufrptGrp4
  port :i_cluster_cken_buf1_in => [:i_cluster_cken_buf1, :_in]
  port [:i_cluster_cken_buf1, :out] => :i_cluster_cken_buf1_out

  instance :i_se_buf1, FpuBufrptGrp4
  port :i_se_buf1_in => [:i_se_buf1, :_in]
  port [:i_se_buf1, :out] => :i_se_buf1_out

  instance :i_se_add_buf2, FpuBufrptGrp4
  port :i_se_add_buf2_in => [:i_se_add_buf2, :_in]
  port [:i_se_add_buf2, :out] => :i_se_add_buf2_out

  instance :i_se_mul64_buf2, FpuBufrptGrp4
  port :i_se_mul64_buf2_in => [:i_se_mul64_buf2, :_in]
  port [:i_se_mul64_buf2, :out] => :i_se_mul64_buf2_out

  instance :i_arst_l_buf1, FpuBufrptGrp4
  port :i_arst_l_buf1_in => [:i_arst_l_buf1, :_in]
  port [:i_arst_l_buf1, :out] => :i_arst_l_buf1_out

  instance :i_arst_l_buf2, FpuBufrptGrp4
  port :i_arst_l_buf2_in => [:i_arst_l_buf2, :_in]
  port [:i_arst_l_buf2, :out] => :i_arst_l_buf2_out

  instance :i_fdiv_clken_l_buf1, FpuBufrptGrp4
  port :i_fdiv_clken_l_buf1_in => [:i_fdiv_clken_l_buf1, :_in]
  port [:i_fdiv_clken_l_buf1, :out] => :i_fdiv_clken_l_buf1_out

  instance :i_so_cluster_header_buf1, FpuBufrptGrp4
  port :i_so_cluster_header_buf1_in => [:i_so_cluster_header_buf1, :_in]
  port [:i_so_cluster_header_buf1, :out] => :i_so_cluster_header_buf1_out

  instance :i_si_buf1, FpuBufrptGrp4
  port :i_si_buf1_in => [:i_si_buf1, :_in]
  port [:i_si_buf1, :out] => :i_si_buf1_out

  instance :i_pcx_fpio_buf1_0, FpuRptrPcxFpioGrp16
  port :i_pcx_fpio_buf1_0_in => [:i_pcx_fpio_buf1_0, :_in]
  port [:i_pcx_fpio_buf1_0, :out] => :i_pcx_fpio_buf1_0_out

  instance :i_pcx_fpio_buf1_1, FpuRptrPcxFpioGrp16
  port :i_pcx_fpio_buf1_1_in => [:i_pcx_fpio_buf1_1, :_in]
  port [:i_pcx_fpio_buf1_1, :out] => :i_pcx_fpio_buf1_1_out

  instance :i_pcx_fpio_buf1_2, FpuRptrPcxFpioGrp16
  port :i_pcx_fpio_buf1_2_in => [:i_pcx_fpio_buf1_2, :_in]
  port [:i_pcx_fpio_buf1_2, :out] => :i_pcx_fpio_buf1_2_out

  instance :i_pcx_fpio_buf1_3, FpuRptrPcxFpioGrp16
  port :i_pcx_fpio_buf1_3_in => [:i_pcx_fpio_buf1_3, :_in]
  port [:i_pcx_fpio_buf1_3, :out] => :i_pcx_fpio_buf1_3_out

  instance :i_pcx_fpio_buf1_4, FpuRptrPcxFpioGrp16
  port :i_pcx_fpio_buf1_4_in => [:i_pcx_fpio_buf1_4, :_in]
  port [:i_pcx_fpio_buf1_4, :out] => :i_pcx_fpio_buf1_4_out

  instance :i_pcx_fpio_buf1_5, FpuRptrPcxFpioGrp16
  port :i_pcx_fpio_buf1_5_in => [:i_pcx_fpio_buf1_5, :_in]
  port [:i_pcx_fpio_buf1_5, :out] => :i_pcx_fpio_buf1_5_out

  instance :i_pcx_fpio_buf1_6, FpuRptrPcxFpioGrp16
  port :i_pcx_fpio_buf1_6_in => [:i_pcx_fpio_buf1_6, :_in]
  port [:i_pcx_fpio_buf1_6, :out] => :i_pcx_fpio_buf1_6_out

  instance :i_pcx_fpio_buf1_7, FpuRptrPcxFpioGrp16
  port :i_pcx_fpio_buf1_7_in => [:i_pcx_fpio_buf1_7, :_in]
  port [:i_pcx_fpio_buf1_7, :out] => :i_pcx_fpio_buf1_7_out

  instance :i_fp_cpx_buf1_0, FpuRptrFpCpxGrp16
  port :i_fp_cpx_buf1_0_in => [:i_fp_cpx_buf1_0, :_in]
  port [:i_fp_cpx_buf1_0, :out] => :i_fp_cpx_buf1_0_out

  instance :i_fp_cpx_buf1_1, FpuRptrFpCpxGrp16
  port :i_fp_cpx_buf1_1_in => [:i_fp_cpx_buf1_1, :_in]
  port [:i_fp_cpx_buf1_1, :out] => :i_fp_cpx_buf1_1_out

  instance :i_fp_cpx_buf1_2, FpuRptrFpCpxGrp16
  port :i_fp_cpx_buf1_2_in => [:i_fp_cpx_buf1_2, :_in]
  port [:i_fp_cpx_buf1_2, :out] => :i_fp_cpx_buf1_2_out

  instance :i_fp_cpx_buf1_3, FpuRptrFpCpxGrp16
  port :i_fp_cpx_buf1_3_in => [:i_fp_cpx_buf1_3, :_in]
  port [:i_fp_cpx_buf1_3, :out] => :i_fp_cpx_buf1_3_out

  instance :i_fp_cpx_buf1_4, FpuRptrFpCpxGrp16
  port :i_fp_cpx_buf1_4_in => [:i_fp_cpx_buf1_4, :_in]
  port [:i_fp_cpx_buf1_4, :out] => :i_fp_cpx_buf1_4_out

  instance :i_fp_cpx_buf1_5, FpuRptrFpCpxGrp16
  port :i_fp_cpx_buf1_5_in => [:i_fp_cpx_buf1_5, :_in]
  port [:i_fp_cpx_buf1_5, :out] => :i_fp_cpx_buf1_5_out

  instance :i_fp_cpx_buf1_6, FpuRptrFpCpxGrp16
  port :i_fp_cpx_buf1_6_in => [:i_fp_cpx_buf1_6, :_in]
  port [:i_fp_cpx_buf1_6, :out] => :i_fp_cpx_buf1_6_out

  instance :i_fp_cpx_buf1_7, FpuRptrFpCpxGrp16
  port :i_fp_cpx_buf1_7_in => [:i_fp_cpx_buf1_7, :_in]
  port [:i_fp_cpx_buf1_7, :out] => :i_fp_cpx_buf1_7_out

  instance :i_fp_cpx_buf1_8, FpuRptrFpCpxGrp16
  port :i_fp_cpx_buf1_8_in => [:i_fp_cpx_buf1_8, :_in]
  port [:i_fp_cpx_buf1_8, :out] => :i_fp_cpx_buf1_8_out

  instance :i_fp_cpx_buf1_9, FpuRptrFpCpxGrp16
  port :i_fp_cpx_buf1_9_in => [:i_fp_cpx_buf1_9, :_in]
  port [:i_fp_cpx_buf1_9, :out] => :i_fp_cpx_buf1_9_out

  instance :i_inq_sram_din_buf1, FpuRptrInq
  port :inq_sram_din_unbuf => [:i_inq_sram_din_buf1, :_in]
  port [:i_inq_sram_din_buf1, :out] => :i_inq_sram_din_buf1_out

  behavior do
    i_inq_in1_add_buf1_hi_in <= inq_in1[63..32]
    i_inq_in1_add_buf1_lo_in <= inq_in1[31..0]
    i_inq_in1_mul_buf1_hi_in <= inq_in1[63..32]
    i_inq_in1_mul_buf1_lo_in <= inq_in1[31..0]
    inq_in1_div_buf1 <= i_inq_in1_div_buf1_out
    i_inq_in2_add_buf1_hi_in <= inq_in2[63..32]
    i_inq_in2_add_buf1_lo_in <= inq_in2[31..0]
    i_inq_in2_mul_buf1_hi_in <= inq_in2[63..32]
    i_inq_in2_mul_buf1_lo_in <= inq_in2[31..0]
    inq_in2_div_buf1 <= i_inq_in2_div_buf1_out
    i_inq_id_add_buf1_in <= cat(
      lit(0, width: 4), se_out_buf2, arst_l_out_buf3, fpu_grst_l_in_buf2, inq_id, inq_op,
      inq_rnd_mode, inq_in1_50_0_neq_0, inq_in1_53_0_neq_0, inq_in1_53_32_neq_0, inq_in1_exp_eq_0,
      inq_in1_exp_neq_ffs, inq_in2_50_0_neq_0, inq_in2_53_0_neq_0, inq_in2_53_32_neq_0,
      inq_in2_exp_eq_0, inq_in2_exp_neq_ffs
    )
    inq_in2_exp_neq_ffs_add_buf1 <= i_inq_id_add_buf1_out[0]
    inq_in2_exp_eq_0_add_buf1 <= i_inq_id_add_buf1_out[1]
    inq_in2_53_32_neq_0_add_buf1 <= i_inq_id_add_buf1_out[2]
    inq_in2_53_0_neq_0_add_buf1 <= i_inq_id_add_buf1_out[3]
    inq_in2_50_0_neq_0_add_buf1 <= i_inq_id_add_buf1_out[4]
    inq_in1_exp_neq_ffs_add_buf1 <= i_inq_id_add_buf1_out[5]
    inq_in1_exp_eq_0_add_buf1 <= i_inq_id_add_buf1_out[6]
    inq_in1_53_32_neq_0_add_buf1 <= i_inq_id_add_buf1_out[7]
    inq_in1_53_0_neq_0_add_buf1 <= i_inq_id_add_buf1_out[8]
    inq_in1_50_0_neq_0_add_buf1 <= i_inq_id_add_buf1_out[9]
    inq_rnd_mode_add_buf1 <= i_inq_id_add_buf1_out[11..10]
    inq_op_add_buf1 <= i_inq_id_add_buf1_out[19..12]
    inq_id_add_buf1 <= i_inq_id_add_buf1_out[24..20]
    fpu_grst_l_add_buf3 <= i_inq_id_add_buf1_out[25]
    arst_l_add_buf4 <= i_inq_id_add_buf1_out[26]
    se_in_buf3 <= i_inq_id_add_buf1_out[27]
    inq_id_add_buf1_unused <= i_inq_id_add_buf1_out[31..28]
    i_inq_id_mul_buf1_in <= cat(
      lit(0, width: 3), se_in_buf3, arst_l_mul_buf2, fpu_grst_l_mul_buf1, fmul_clken_l, inq_id,
      inq_op, inq_rnd_mode, inq_in1_50_0_neq_0, inq_in1_53_0_neq_0, inq_in1_53_32_neq_0,
      inq_in1_exp_eq_0, inq_in1_exp_neq_ffs, inq_in2_50_0_neq_0, inq_in2_53_0_neq_0,
      inq_in2_53_32_neq_0, inq_in2_exp_eq_0, inq_in2_exp_neq_ffs
    )
    inq_in2_exp_neq_ffs_mul_buf1 <= i_inq_id_mul_buf1_out[0]
    inq_in2_exp_eq_0_mul_buf1 <= i_inq_id_mul_buf1_out[1]
    inq_in2_53_32_neq_0_mul_buf1 <= i_inq_id_mul_buf1_out[2]
    inq_in2_53_0_neq_0_mul_buf1 <= i_inq_id_mul_buf1_out[3]
    inq_in2_50_0_neq_0_mul_buf1 <= i_inq_id_mul_buf1_out[4]
    inq_in1_exp_neq_ffs_mul_buf1 <= i_inq_id_mul_buf1_out[5]
    inq_in1_exp_eq_0_mul_buf1 <= i_inq_id_mul_buf1_out[6]
    inq_in1_53_32_neq_0_mul_buf1 <= i_inq_id_mul_buf1_out[7]
    inq_in1_53_0_neq_0_mul_buf1 <= i_inq_id_mul_buf1_out[8]
    inq_in1_50_0_neq_0_mul_buf1 <= i_inq_id_mul_buf1_out[9]
    inq_rnd_mode_mul_buf1 <= i_inq_id_mul_buf1_out[11..10]
    inq_op_mul_buf1 <= i_inq_id_mul_buf1_out[19..12]
    inq_id_mul_buf1 <= i_inq_id_mul_buf1_out[24..20]
    fmul_clken_l_buf1 <= i_inq_id_mul_buf1_out[25]
    fpu_grst_l_in_buf2 <= i_inq_id_mul_buf1_out[26]
    arst_l_out_buf3 <= i_inq_id_mul_buf1_out[27]
    se_mul_buf4 <= i_inq_id_mul_buf1_out[28]
    inq_id_mul_buf1_unused <= i_inq_id_mul_buf1_out[31..29]
    i_inq_id_div_buf1_in <= cat(
      lit(0, width: 5), se_mul_buf4, arst_l_mul_buf2, inq_id, inq_op, inq_rnd_mode,
      inq_in1_50_0_neq_0, inq_in1_53_0_neq_0, inq_in1_53_32_neq_0, inq_in1_exp_eq_0,
      inq_in1_exp_neq_ffs, inq_in2_50_0_neq_0, inq_in2_53_0_neq_0, inq_in2_53_32_neq_0,
      inq_in2_exp_eq_0, inq_in2_exp_neq_ffs
    )
    inq_in2_exp_neq_ffs_div_buf1 <= i_inq_id_div_buf1_out[0]
    inq_in2_exp_eq_0_div_buf1 <= i_inq_id_div_buf1_out[1]
    inq_in2_53_32_neq_0_div_buf1 <= i_inq_id_div_buf1_out[2]
    inq_in2_53_0_neq_0_div_buf1 <= i_inq_id_div_buf1_out[3]
    inq_in2_50_0_neq_0_div_buf1 <= i_inq_id_div_buf1_out[4]
    inq_in1_exp_neq_ffs_div_buf1 <= i_inq_id_div_buf1_out[5]
    inq_in1_exp_eq_0_div_buf1 <= i_inq_id_div_buf1_out[6]
    inq_in1_53_32_neq_0_div_buf1 <= i_inq_id_div_buf1_out[7]
    inq_in1_53_0_neq_0_div_buf1 <= i_inq_id_div_buf1_out[8]
    inq_in1_50_0_neq_0_div_buf1 <= i_inq_id_div_buf1_out[9]
    inq_rnd_mode_div_buf1 <= i_inq_id_div_buf1_out[11..10]
    inq_op_div_buf1 <= i_inq_id_div_buf1_out[19..12]
    inq_id_div_buf1 <= i_inq_id_div_buf1_out[24..20]
    arst_l_in_buf3 <= i_inq_id_div_buf1_out[25]
    se_div_buf5 <= i_inq_id_div_buf1_out[26]
    inq_id_div_buf1_unused <= i_inq_id_div_buf1_out[31..27]
    i_ctu_tst_buf1_hi_in <= cat(ctu_tst_short_chain, ctu_tst_macrotest, ctu_tst_scan_disable, ctu_tst_pre_grst_l)
    ctu_tst_pre_grst_l_buf1 <= i_ctu_tst_buf1_hi_out[0]
    ctu_tst_scan_disable_buf1 <= i_ctu_tst_buf1_hi_out[1]
    ctu_tst_macrotest_buf1 <= i_ctu_tst_buf1_hi_out[2]
    ctu_tst_short_chain_buf1 <= i_ctu_tst_buf1_hi_out[3]
    i_ctu_tst_buf1_lo_in <= cat(ctu_tst_scanmode, global_shift_enable, lit(0, width: 2))
    ctu_tst_buf1_lo_unused <= i_ctu_tst_buf1_lo_out[1..0]
    global_shift_enable_buf1 <= i_ctu_tst_buf1_lo_out[2]
    ctu_tst_scanmode_buf1 <= i_ctu_tst_buf1_lo_out[3]
    i_cluster_cken_buf1_in <= cat(cluster_cken, grst_l, lit(0, width: 2))
    cluster_cken_buf1_unused <= i_cluster_cken_buf1_out[1..0]
    grst_l_buf1 <= i_cluster_cken_buf1_out[2]
    cluster_cken_buf1 <= i_cluster_cken_buf1_out[3]
    i_se_buf1_in <= cat(se, se, so_unbuf, lit(0, width: 1))
    se_buf1_unused <= i_se_buf1_out[0]
    so_buf1 <= i_se_buf1_out[1]
    se_mul64_buf1 <= i_se_buf1_out[2]
    se_add_buf1 <= i_se_buf1_out[3]
    i_se_add_buf2_in <= cat(se_add_buf1, se_add_buf1, se_add_buf1, lit(0, width: 1))
    se_add_buf2_unused <= i_se_add_buf2_out[0]
    se_out_buf2 <= i_se_add_buf2_out[1]
    se_add_frac_buf2 <= i_se_add_buf2_out[2]
    se_add_exp_buf2 <= i_se_add_buf2_out[3]
    i_se_mul64_buf2_in <= cat(se_mul64_buf1, se_mul64_buf1, lit(0, width: 2))
    se_mul64_buf2_unused <= i_se_mul64_buf2_out[1..0]
    se_cluster_header_buf2 <= i_se_mul64_buf2_out[2]
    se_mul64_buf2 <= i_se_mul64_buf2_out[3]
    i_arst_l_buf1_in <= cat(arst_l, lit(0, width: 3))
    arst_l_buf1_unused <= i_arst_l_buf1_out[2..0]
    arst_l_buf1 <= i_arst_l_buf1_out[3]
    i_arst_l_buf2_in <= cat(arst_l_buf1, arst_l_buf1, arst_l_buf1, fpu_grst_l)
    fpu_grst_l_mul_buf1 <= i_arst_l_buf2_out[0]
    arst_l_div_buf2 <= i_arst_l_buf2_out[1]
    arst_l_cluster_header_buf2 <= i_arst_l_buf2_out[2]
    arst_l_mul_buf2 <= i_arst_l_buf2_out[3]
    i_fdiv_clken_l_buf1_in <= cat(fdiv_clken_l, fdiv_clken_l, lit(0, width: 2))
    fdiv_clken_l_buf1_unused <= i_fdiv_clken_l_buf1_out[1..0]
    fdiv_clken_l_div_frac_buf1 <= i_fdiv_clken_l_buf1_out[2]
    fdiv_clken_l_div_exp_buf1 <= i_fdiv_clken_l_buf1_out[3]
    i_so_cluster_header_buf1_in <= cat(scan_manual_6, lit(0, width: 3))
    so_cluster_header_buf1_unused <= i_so_cluster_header_buf1_out[2..0]
    scan_manual_6_buf1 <= i_so_cluster_header_buf1_out[3]
    i_si_buf1_in <= cat(si, lit(0, width: 3))
    si_buf1_unused <= i_si_buf1_out[2..0]
    si_buf1 <= i_si_buf1_out[3]
    i_pcx_fpio_buf1_0_in <= cat(
      pcx_fpio_data_px2[108], pcx_fpio_data_px2[109], pcx_fpio_data_px2[110], pcx_fpio_data_px2[111],
      pcx_fpio_data_px2[112], pcx_fpio_data_px2[113], pcx_fpio_data_px2[114], pcx_fpio_data_px2[115],
      pcx_fpio_data_px2[116], pcx_fpio_data_px2[117], pcx_fpio_data_px2[118], pcx_fpio_data_px2[119],
      pcx_fpio_data_px2[120], pcx_fpio_data_px2[121], pcx_fpio_data_px2[122], pcx_fpio_data_px2[123]
    )
    i_pcx_fpio_buf1_1_in <= cat(
      pcx_fpio_data_px2[92], pcx_fpio_data_px2[93], pcx_fpio_data_px2[94], pcx_fpio_data_px2[95],
      pcx_fpio_data_px2[96], pcx_fpio_data_px2[97], pcx_fpio_data_px2[98], pcx_fpio_data_px2[99],
      pcx_fpio_data_px2[100], pcx_fpio_data_px2[101], pcx_fpio_data_px2[102], pcx_fpio_data_px2[103],
      pcx_fpio_data_px2[104], pcx_fpio_data_px2[105], pcx_fpio_data_px2[106], pcx_fpio_data_px2[107]
    )
    i_pcx_fpio_buf1_2_in <= cat(
      pcx_fpio_data_px2[76], pcx_fpio_data_px2[77], pcx_fpio_data_px2[78], pcx_fpio_data_px2[79],
      pcx_fpio_data_px2[80], pcx_fpio_data_px2[81], pcx_fpio_data_px2[82], pcx_fpio_data_px2[83],
      pcx_fpio_data_px2[84], pcx_fpio_data_px2[85], pcx_fpio_data_px2[86], pcx_fpio_data_px2[87],
      pcx_fpio_data_px2[88], pcx_fpio_data_px2[89], pcx_fpio_data_px2[90], pcx_fpio_data_px2[91]
    )
    i_pcx_fpio_buf1_3_in <= cat(
      pcx_fpio_data_px2[3..0], pcx_fpio_data_px2[64], pcx_fpio_data_px2[65], pcx_fpio_data_px2[66],
      pcx_fpio_data_px2[67], pcx_fpio_data_px2[68], pcx_fpio_data_px2[69], pcx_fpio_data_px2[70],
      pcx_fpio_data_px2[71], pcx_fpio_data_px2[72], pcx_fpio_data_px2[73], pcx_fpio_data_px2[74],
      pcx_fpio_data_px2[75]
    )
    i_pcx_fpio_buf1_4_in <= pcx_fpio_data_px2[19..4]
    i_pcx_fpio_buf1_5_in <= pcx_fpio_data_px2[35..20]
    i_pcx_fpio_buf1_6_in <= cat(pcx_fpio_data_rdy_px2, pcx_fpio_data_px2[50..36])
    pcx_fpio_data_rdy_px2_buf1 <= i_pcx_fpio_buf1_6_out[15]
    i_pcx_fpio_buf1_7_in <= cat(lit(0, width: 3), pcx_fpio_data_px2[63..51])
    pcx_fpio_data_px2_buf1_unused <= i_pcx_fpio_buf1_7_out[15..13]
    i_fp_cpx_buf1_0_in <= cat(
      fp_cpx_data_ca[142], fp_cpx_data_ca[140], fp_cpx_data_ca[138], fp_cpx_data_ca[136],
      fp_cpx_data_ca[134], fp_cpx_data_ca[132], fp_cpx_data_ca[130], fp_cpx_data_ca[128],
      fp_cpx_req_cq[6], fp_cpx_req_cq[7], fp_cpx_req_cq[3], fp_cpx_req_cq[2], fp_cpx_req_cq[5],
      fp_cpx_req_cq[1], fp_cpx_req_cq[0], fp_cpx_req_cq[4]
    )
    i_fp_cpx_buf1_1_in <= cat(
      fp_cpx_data_ca[34], fp_cpx_data_ca[36], fp_cpx_data_ca[38], fp_cpx_data_ca[40],
      fp_cpx_data_ca[42], fp_cpx_data_ca[44], fp_cpx_data_ca[46], fp_cpx_data_ca[48],
      fp_cpx_data_ca[50], fp_cpx_data_ca[52], fp_cpx_data_ca[54], fp_cpx_data_ca[56],
      fp_cpx_data_ca[58], fp_cpx_data_ca[60], fp_cpx_data_ca[62], fp_cpx_data_ca[144]
    )
    i_fp_cpx_buf1_2_in <= cat(
      fp_cpx_data_ca[2], fp_cpx_data_ca[4], fp_cpx_data_ca[6], fp_cpx_data_ca[8], fp_cpx_data_ca[10],
      fp_cpx_data_ca[12], fp_cpx_data_ca[14], fp_cpx_data_ca[16], fp_cpx_data_ca[18],
      fp_cpx_data_ca[20], fp_cpx_data_ca[22], fp_cpx_data_ca[24], fp_cpx_data_ca[26],
      fp_cpx_data_ca[28], fp_cpx_data_ca[30], fp_cpx_data_ca[32]
    )
    i_fp_cpx_buf1_3_in <= cat(
      fp_cpx_data_ca[31], fp_cpx_data_ca[27], fp_cpx_data_ca[23], fp_cpx_data_ca[25],
      fp_cpx_data_ca[21], fp_cpx_data_ca[17], fp_cpx_data_ca[19], fp_cpx_data_ca[15],
      fp_cpx_data_ca[11], fp_cpx_data_ca[13], fp_cpx_data_ca[9], fp_cpx_data_ca[5], fp_cpx_data_ca[7],
      fp_cpx_data_ca[3], fp_cpx_data_ca[0], fp_cpx_data_ca[1]
    )
    i_fp_cpx_buf1_4_in <= cat(
      fp_cpx_data_ca[59], fp_cpx_data_ca[61], fp_cpx_data_ca[57], fp_cpx_data_ca[53],
      fp_cpx_data_ca[55], fp_cpx_data_ca[51], fp_cpx_data_ca[47], fp_cpx_data_ca[49],
      fp_cpx_data_ca[45], fp_cpx_data_ca[41], fp_cpx_data_ca[43], fp_cpx_data_ca[39],
      fp_cpx_data_ca[35], fp_cpx_data_ca[37], fp_cpx_data_ca[33], fp_cpx_data_ca[29]
    )
    i_fp_cpx_buf1_5_in <= cat(
      fp_cpx_data_ca[113], fp_cpx_data_ca[117], fp_cpx_data_ca[121], fp_cpx_data_ca[119],
      fp_cpx_data_ca[123], fp_cpx_data_ca[127], fp_cpx_data_ca[125], fp_cpx_data_ca[129],
      fp_cpx_data_ca[133], fp_cpx_data_ca[131], fp_cpx_data_ca[135], fp_cpx_data_ca[139],
      fp_cpx_data_ca[137], fp_cpx_data_ca[141], fp_cpx_data_ca[143], fp_cpx_data_ca[63]
    )
    i_fp_cpx_buf1_6_in <= cat(
      fp_cpx_data_ca[85], fp_cpx_data_ca[83], fp_cpx_data_ca[87], fp_cpx_data_ca[91],
      fp_cpx_data_ca[89], fp_cpx_data_ca[93], fp_cpx_data_ca[97], fp_cpx_data_ca[95],
      fp_cpx_data_ca[99], fp_cpx_data_ca[103], fp_cpx_data_ca[101], fp_cpx_data_ca[105],
      fp_cpx_data_ca[109], fp_cpx_data_ca[107], fp_cpx_data_ca[111], fp_cpx_data_ca[115]
    )
    i_fp_cpx_buf1_7_in <= cat(
      fp_cpx_data_ca[114], fp_cpx_data_ca[116], fp_cpx_data_ca[118], fp_cpx_data_ca[120],
      fp_cpx_data_ca[122], fp_cpx_data_ca[124], fp_cpx_data_ca[126], fp_cpx_data_ca[65],
      fp_cpx_data_ca[67], fp_cpx_data_ca[69], fp_cpx_data_ca[73], fp_cpx_data_ca[71],
      fp_cpx_data_ca[75], fp_cpx_data_ca[79], fp_cpx_data_ca[77], fp_cpx_data_ca[81]
    )
    i_fp_cpx_buf1_8_in <= cat(
      fp_cpx_data_ca[82], fp_cpx_data_ca[84], fp_cpx_data_ca[86], fp_cpx_data_ca[88],
      fp_cpx_data_ca[90], fp_cpx_data_ca[92], fp_cpx_data_ca[94], fp_cpx_data_ca[96],
      fp_cpx_data_ca[98], fp_cpx_data_ca[100], fp_cpx_data_ca[102], fp_cpx_data_ca[104],
      fp_cpx_data_ca[106], fp_cpx_data_ca[108], fp_cpx_data_ca[110], fp_cpx_data_ca[112]
    )
    i_fp_cpx_buf1_9_in <= cat(
      lit(0, width: 6), so_buf1, fp_cpx_data_ca[64], fp_cpx_data_ca[66], fp_cpx_data_ca[68],
      fp_cpx_data_ca[70], fp_cpx_data_ca[72], fp_cpx_data_ca[74], fp_cpx_data_ca[76],
      fp_cpx_data_ca[78], fp_cpx_data_ca[80]
    )
    so <= i_fp_cpx_buf1_9_out[9]
    fp_cpx_buf1_9_unused <= i_fp_cpx_buf1_9_out[15..10]
    inq_sram_din_buf1 <= i_inq_sram_din_buf1_out
    inq_in1_add_buf1 <= cat(i_inq_in1_add_buf1_hi_out, i_inq_in1_add_buf1_lo_out)
    inq_in1_mul_buf1 <= cat(i_inq_in1_mul_buf1_hi_out, i_inq_in1_mul_buf1_lo_out)
    inq_in2_add_buf1 <= cat(i_inq_in2_add_buf1_hi_out, i_inq_in2_add_buf1_lo_out)
    inq_in2_mul_buf1 <= cat(i_inq_in2_mul_buf1_hi_out, i_inq_in2_mul_buf1_lo_out)
    pcx_fpio_data_px2_buf1_3_0 <= i_pcx_fpio_buf1_3_out[15..12]
    pcx_fpio_data_px2_buf1_50_36 <= i_pcx_fpio_buf1_6_out[14..0]
    pcx_fpio_data_px2_buf1_63_51 <= i_pcx_fpio_buf1_7_out[12..0]
    pcx_fpio_data_px2_buf1_64_64 <= i_pcx_fpio_buf1_3_out[11]
    pcx_fpio_data_px2_buf1_65_65 <= i_pcx_fpio_buf1_3_out[10]
    pcx_fpio_data_px2_buf1_66_66 <= i_pcx_fpio_buf1_3_out[9]
    pcx_fpio_data_px2_buf1_67_67 <= i_pcx_fpio_buf1_3_out[8]
    pcx_fpio_data_px2_buf1_68_68 <= i_pcx_fpio_buf1_3_out[7]
    pcx_fpio_data_px2_buf1_69_69 <= i_pcx_fpio_buf1_3_out[6]
    pcx_fpio_data_px2_buf1_70_70 <= i_pcx_fpio_buf1_3_out[5]
    pcx_fpio_data_px2_buf1_71_71 <= i_pcx_fpio_buf1_3_out[4]
    pcx_fpio_data_px2_buf1_72_72 <= i_pcx_fpio_buf1_3_out[3]
    pcx_fpio_data_px2_buf1_73_73 <= i_pcx_fpio_buf1_3_out[2]
    pcx_fpio_data_px2_buf1_74_74 <= i_pcx_fpio_buf1_3_out[1]
    pcx_fpio_data_px2_buf1_75_75 <= i_pcx_fpio_buf1_3_out[0]
    pcx_fpio_data_px2_buf1_76_76 <= i_pcx_fpio_buf1_2_out[15]
    pcx_fpio_data_px2_buf1_77_77 <= i_pcx_fpio_buf1_2_out[14]
    pcx_fpio_data_px2_buf1_78_78 <= i_pcx_fpio_buf1_2_out[13]
    pcx_fpio_data_px2_buf1_79_79 <= i_pcx_fpio_buf1_2_out[12]
    pcx_fpio_data_px2_buf1_80_80 <= i_pcx_fpio_buf1_2_out[11]
    pcx_fpio_data_px2_buf1_81_81 <= i_pcx_fpio_buf1_2_out[10]
    pcx_fpio_data_px2_buf1_82_82 <= i_pcx_fpio_buf1_2_out[9]
    pcx_fpio_data_px2_buf1_83_83 <= i_pcx_fpio_buf1_2_out[8]
    pcx_fpio_data_px2_buf1_84_84 <= i_pcx_fpio_buf1_2_out[7]
    pcx_fpio_data_px2_buf1_85_85 <= i_pcx_fpio_buf1_2_out[6]
    pcx_fpio_data_px2_buf1_86_86 <= i_pcx_fpio_buf1_2_out[5]
    pcx_fpio_data_px2_buf1_87_87 <= i_pcx_fpio_buf1_2_out[4]
    pcx_fpio_data_px2_buf1_88_88 <= i_pcx_fpio_buf1_2_out[3]
    pcx_fpio_data_px2_buf1_89_89 <= i_pcx_fpio_buf1_2_out[2]
    pcx_fpio_data_px2_buf1_90_90 <= i_pcx_fpio_buf1_2_out[1]
    pcx_fpio_data_px2_buf1_91_91 <= i_pcx_fpio_buf1_2_out[0]
    pcx_fpio_data_px2_buf1_92_92 <= i_pcx_fpio_buf1_1_out[15]
    pcx_fpio_data_px2_buf1_93_93 <= i_pcx_fpio_buf1_1_out[14]
    pcx_fpio_data_px2_buf1_94_94 <= i_pcx_fpio_buf1_1_out[13]
    pcx_fpio_data_px2_buf1_95_95 <= i_pcx_fpio_buf1_1_out[12]
    pcx_fpio_data_px2_buf1_96_96 <= i_pcx_fpio_buf1_1_out[11]
    pcx_fpio_data_px2_buf1_97_97 <= i_pcx_fpio_buf1_1_out[10]
    pcx_fpio_data_px2_buf1_98_98 <= i_pcx_fpio_buf1_1_out[9]
    pcx_fpio_data_px2_buf1_99_99 <= i_pcx_fpio_buf1_1_out[8]
    pcx_fpio_data_px2_buf1_100_100 <= i_pcx_fpio_buf1_1_out[7]
    pcx_fpio_data_px2_buf1_101_101 <= i_pcx_fpio_buf1_1_out[6]
    pcx_fpio_data_px2_buf1_102_102 <= i_pcx_fpio_buf1_1_out[5]
    pcx_fpio_data_px2_buf1_103_103 <= i_pcx_fpio_buf1_1_out[4]
    pcx_fpio_data_px2_buf1_104_104 <= i_pcx_fpio_buf1_1_out[3]
    pcx_fpio_data_px2_buf1_105_105 <= i_pcx_fpio_buf1_1_out[2]
    pcx_fpio_data_px2_buf1_106_106 <= i_pcx_fpio_buf1_1_out[1]
    pcx_fpio_data_px2_buf1_107_107 <= i_pcx_fpio_buf1_1_out[0]
    pcx_fpio_data_px2_buf1_108_108 <= i_pcx_fpio_buf1_0_out[15]
    pcx_fpio_data_px2_buf1_109_109 <= i_pcx_fpio_buf1_0_out[14]
    pcx_fpio_data_px2_buf1_110_110 <= i_pcx_fpio_buf1_0_out[13]
    pcx_fpio_data_px2_buf1_111_111 <= i_pcx_fpio_buf1_0_out[12]
    pcx_fpio_data_px2_buf1_112_112 <= i_pcx_fpio_buf1_0_out[11]
    pcx_fpio_data_px2_buf1_113_113 <= i_pcx_fpio_buf1_0_out[10]
    pcx_fpio_data_px2_buf1_114_114 <= i_pcx_fpio_buf1_0_out[9]
    pcx_fpio_data_px2_buf1_115_115 <= i_pcx_fpio_buf1_0_out[8]
    pcx_fpio_data_px2_buf1_116_116 <= i_pcx_fpio_buf1_0_out[7]
    pcx_fpio_data_px2_buf1_117_117 <= i_pcx_fpio_buf1_0_out[6]
    pcx_fpio_data_px2_buf1_118_118 <= i_pcx_fpio_buf1_0_out[5]
    pcx_fpio_data_px2_buf1_119_119 <= i_pcx_fpio_buf1_0_out[4]
    pcx_fpio_data_px2_buf1_120_120 <= i_pcx_fpio_buf1_0_out[3]
    pcx_fpio_data_px2_buf1_121_121 <= i_pcx_fpio_buf1_0_out[2]
    pcx_fpio_data_px2_buf1_122_122 <= i_pcx_fpio_buf1_0_out[1]
    pcx_fpio_data_px2_buf1_123_123 <= i_pcx_fpio_buf1_0_out[0]
    pcx_fpio_data_px2_buf1 <= cat(
      pcx_fpio_data_px2_buf1_123_123, pcx_fpio_data_px2_buf1_122_122, pcx_fpio_data_px2_buf1_121_121,
      pcx_fpio_data_px2_buf1_120_120, pcx_fpio_data_px2_buf1_119_119, pcx_fpio_data_px2_buf1_118_118,
      pcx_fpio_data_px2_buf1_117_117, pcx_fpio_data_px2_buf1_116_116, pcx_fpio_data_px2_buf1_115_115,
      pcx_fpio_data_px2_buf1_114_114, pcx_fpio_data_px2_buf1_113_113, pcx_fpio_data_px2_buf1_112_112,
      pcx_fpio_data_px2_buf1_111_111, pcx_fpio_data_px2_buf1_110_110, pcx_fpio_data_px2_buf1_109_109,
      pcx_fpio_data_px2_buf1_108_108, pcx_fpio_data_px2_buf1_107_107, pcx_fpio_data_px2_buf1_106_106,
      pcx_fpio_data_px2_buf1_105_105, pcx_fpio_data_px2_buf1_104_104, pcx_fpio_data_px2_buf1_103_103,
      pcx_fpio_data_px2_buf1_102_102, pcx_fpio_data_px2_buf1_101_101, pcx_fpio_data_px2_buf1_100_100,
      pcx_fpio_data_px2_buf1_99_99, pcx_fpio_data_px2_buf1_98_98, pcx_fpio_data_px2_buf1_97_97,
      pcx_fpio_data_px2_buf1_96_96, pcx_fpio_data_px2_buf1_95_95, pcx_fpio_data_px2_buf1_94_94,
      pcx_fpio_data_px2_buf1_93_93, pcx_fpio_data_px2_buf1_92_92, pcx_fpio_data_px2_buf1_91_91,
      pcx_fpio_data_px2_buf1_90_90, pcx_fpio_data_px2_buf1_89_89, pcx_fpio_data_px2_buf1_88_88,
      pcx_fpio_data_px2_buf1_87_87, pcx_fpio_data_px2_buf1_86_86, pcx_fpio_data_px2_buf1_85_85,
      pcx_fpio_data_px2_buf1_84_84, pcx_fpio_data_px2_buf1_83_83, pcx_fpio_data_px2_buf1_82_82,
      pcx_fpio_data_px2_buf1_81_81, pcx_fpio_data_px2_buf1_80_80, pcx_fpio_data_px2_buf1_79_79,
      pcx_fpio_data_px2_buf1_78_78, pcx_fpio_data_px2_buf1_77_77, pcx_fpio_data_px2_buf1_76_76,
      pcx_fpio_data_px2_buf1_75_75, pcx_fpio_data_px2_buf1_74_74, pcx_fpio_data_px2_buf1_73_73,
      pcx_fpio_data_px2_buf1_72_72, pcx_fpio_data_px2_buf1_71_71, pcx_fpio_data_px2_buf1_70_70,
      pcx_fpio_data_px2_buf1_69_69, pcx_fpio_data_px2_buf1_68_68, pcx_fpio_data_px2_buf1_67_67,
      pcx_fpio_data_px2_buf1_66_66, pcx_fpio_data_px2_buf1_65_65, pcx_fpio_data_px2_buf1_64_64,
      pcx_fpio_data_px2_buf1_63_51, pcx_fpio_data_px2_buf1_50_36, i_pcx_fpio_buf1_5_out,
      i_pcx_fpio_buf1_4_out, pcx_fpio_data_px2_buf1_3_0
    )
    fp_cpx_req_cq_buf1_0_0 <= i_fp_cpx_buf1_0_out[1]
    fp_cpx_req_cq_buf1_1_1 <= i_fp_cpx_buf1_0_out[2]
    fp_cpx_req_cq_buf1_2_2 <= i_fp_cpx_buf1_0_out[4]
    fp_cpx_req_cq_buf1_3_3 <= i_fp_cpx_buf1_0_out[5]
    fp_cpx_req_cq_buf1_4_4 <= i_fp_cpx_buf1_0_out[0]
    fp_cpx_req_cq_buf1_5_5 <= i_fp_cpx_buf1_0_out[3]
    fp_cpx_req_cq_buf1_6_6 <= i_fp_cpx_buf1_0_out[7]
    fp_cpx_req_cq_buf1_7_7 <= i_fp_cpx_buf1_0_out[6]
    fp_cpx_req_cq_buf1 <= cat(
      fp_cpx_req_cq_buf1_7_7, fp_cpx_req_cq_buf1_6_6, fp_cpx_req_cq_buf1_5_5, fp_cpx_req_cq_buf1_4_4,
      fp_cpx_req_cq_buf1_3_3, fp_cpx_req_cq_buf1_2_2, fp_cpx_req_cq_buf1_1_1, fp_cpx_req_cq_buf1_0_0
    )
    fp_cpx_data_ca_buf1_0_0 <= i_fp_cpx_buf1_3_out[1]
    fp_cpx_data_ca_buf1_1_1 <= i_fp_cpx_buf1_3_out[0]
    fp_cpx_data_ca_buf1_2_2 <= i_fp_cpx_buf1_2_out[15]
    fp_cpx_data_ca_buf1_3_3 <= i_fp_cpx_buf1_3_out[2]
    fp_cpx_data_ca_buf1_4_4 <= i_fp_cpx_buf1_2_out[14]
    fp_cpx_data_ca_buf1_5_5 <= i_fp_cpx_buf1_3_out[4]
    fp_cpx_data_ca_buf1_6_6 <= i_fp_cpx_buf1_2_out[13]
    fp_cpx_data_ca_buf1_7_7 <= i_fp_cpx_buf1_3_out[3]
    fp_cpx_data_ca_buf1_8_8 <= i_fp_cpx_buf1_2_out[12]
    fp_cpx_data_ca_buf1_9_9 <= i_fp_cpx_buf1_3_out[5]
    fp_cpx_data_ca_buf1_10_10 <= i_fp_cpx_buf1_2_out[11]
    fp_cpx_data_ca_buf1_11_11 <= i_fp_cpx_buf1_3_out[7]
    fp_cpx_data_ca_buf1_12_12 <= i_fp_cpx_buf1_2_out[10]
    fp_cpx_data_ca_buf1_13_13 <= i_fp_cpx_buf1_3_out[6]
    fp_cpx_data_ca_buf1_14_14 <= i_fp_cpx_buf1_2_out[9]
    fp_cpx_data_ca_buf1_15_15 <= i_fp_cpx_buf1_3_out[8]
    fp_cpx_data_ca_buf1_16_16 <= i_fp_cpx_buf1_2_out[8]
    fp_cpx_data_ca_buf1_17_17 <= i_fp_cpx_buf1_3_out[10]
    fp_cpx_data_ca_buf1_18_18 <= i_fp_cpx_buf1_2_out[7]
    fp_cpx_data_ca_buf1_19_19 <= i_fp_cpx_buf1_3_out[9]
    fp_cpx_data_ca_buf1_20_20 <= i_fp_cpx_buf1_2_out[6]
    fp_cpx_data_ca_buf1_21_21 <= i_fp_cpx_buf1_3_out[11]
    fp_cpx_data_ca_buf1_22_22 <= i_fp_cpx_buf1_2_out[5]
    fp_cpx_data_ca_buf1_23_23 <= i_fp_cpx_buf1_3_out[13]
    fp_cpx_data_ca_buf1_24_24 <= i_fp_cpx_buf1_2_out[4]
    fp_cpx_data_ca_buf1_25_25 <= i_fp_cpx_buf1_3_out[12]
    fp_cpx_data_ca_buf1_26_26 <= i_fp_cpx_buf1_2_out[3]
    fp_cpx_data_ca_buf1_27_27 <= i_fp_cpx_buf1_3_out[14]
    fp_cpx_data_ca_buf1_28_28 <= i_fp_cpx_buf1_2_out[2]
    fp_cpx_data_ca_buf1_29_29 <= i_fp_cpx_buf1_4_out[0]
    fp_cpx_data_ca_buf1_30_30 <= i_fp_cpx_buf1_2_out[1]
    fp_cpx_data_ca_buf1_31_31 <= i_fp_cpx_buf1_3_out[15]
    fp_cpx_data_ca_buf1_32_32 <= i_fp_cpx_buf1_2_out[0]
    fp_cpx_data_ca_buf1_33_33 <= i_fp_cpx_buf1_4_out[1]
    fp_cpx_data_ca_buf1_34_34 <= i_fp_cpx_buf1_1_out[15]
    fp_cpx_data_ca_buf1_35_35 <= i_fp_cpx_buf1_4_out[3]
    fp_cpx_data_ca_buf1_36_36 <= i_fp_cpx_buf1_1_out[14]
    fp_cpx_data_ca_buf1_37_37 <= i_fp_cpx_buf1_4_out[2]
    fp_cpx_data_ca_buf1_38_38 <= i_fp_cpx_buf1_1_out[13]
    fp_cpx_data_ca_buf1_39_39 <= i_fp_cpx_buf1_4_out[4]
    fp_cpx_data_ca_buf1_40_40 <= i_fp_cpx_buf1_1_out[12]
    fp_cpx_data_ca_buf1_41_41 <= i_fp_cpx_buf1_4_out[6]
    fp_cpx_data_ca_buf1_42_42 <= i_fp_cpx_buf1_1_out[11]
    fp_cpx_data_ca_buf1_43_43 <= i_fp_cpx_buf1_4_out[5]
    fp_cpx_data_ca_buf1_44_44 <= i_fp_cpx_buf1_1_out[10]
    fp_cpx_data_ca_buf1_45_45 <= i_fp_cpx_buf1_4_out[7]
    fp_cpx_data_ca_buf1_46_46 <= i_fp_cpx_buf1_1_out[9]
    fp_cpx_data_ca_buf1_47_47 <= i_fp_cpx_buf1_4_out[9]
    fp_cpx_data_ca_buf1_48_48 <= i_fp_cpx_buf1_1_out[8]
    fp_cpx_data_ca_buf1_49_49 <= i_fp_cpx_buf1_4_out[8]
    fp_cpx_data_ca_buf1_50_50 <= i_fp_cpx_buf1_1_out[7]
    fp_cpx_data_ca_buf1_51_51 <= i_fp_cpx_buf1_4_out[10]
    fp_cpx_data_ca_buf1_52_52 <= i_fp_cpx_buf1_1_out[6]
    fp_cpx_data_ca_buf1_53_53 <= i_fp_cpx_buf1_4_out[12]
    fp_cpx_data_ca_buf1_54_54 <= i_fp_cpx_buf1_1_out[5]
    fp_cpx_data_ca_buf1_55_55 <= i_fp_cpx_buf1_4_out[11]
    fp_cpx_data_ca_buf1_56_56 <= i_fp_cpx_buf1_1_out[4]
    fp_cpx_data_ca_buf1_57_57 <= i_fp_cpx_buf1_4_out[13]
    fp_cpx_data_ca_buf1_58_58 <= i_fp_cpx_buf1_1_out[3]
    fp_cpx_data_ca_buf1_59_59 <= i_fp_cpx_buf1_4_out[15]
    fp_cpx_data_ca_buf1_60_60 <= i_fp_cpx_buf1_1_out[2]
    fp_cpx_data_ca_buf1_61_61 <= i_fp_cpx_buf1_4_out[14]
    fp_cpx_data_ca_buf1_62_62 <= i_fp_cpx_buf1_1_out[1]
    fp_cpx_data_ca_buf1_63_63 <= i_fp_cpx_buf1_5_out[0]
    fp_cpx_data_ca_buf1_64_64 <= i_fp_cpx_buf1_9_out[8]
    fp_cpx_data_ca_buf1_65_65 <= i_fp_cpx_buf1_7_out[8]
    fp_cpx_data_ca_buf1_66_66 <= i_fp_cpx_buf1_9_out[7]
    fp_cpx_data_ca_buf1_67_67 <= i_fp_cpx_buf1_7_out[7]
    fp_cpx_data_ca_buf1_68_68 <= i_fp_cpx_buf1_9_out[6]
    fp_cpx_data_ca_buf1_69_69 <= i_fp_cpx_buf1_7_out[6]
    fp_cpx_data_ca_buf1_70_70 <= i_fp_cpx_buf1_9_out[5]
    fp_cpx_data_ca_buf1_71_71 <= i_fp_cpx_buf1_7_out[4]
    fp_cpx_data_ca_buf1_72_72 <= i_fp_cpx_buf1_9_out[4]
    fp_cpx_data_ca_buf1_73_73 <= i_fp_cpx_buf1_7_out[5]
    fp_cpx_data_ca_buf1_74_74 <= i_fp_cpx_buf1_9_out[3]
    fp_cpx_data_ca_buf1_75_75 <= i_fp_cpx_buf1_7_out[3]
    fp_cpx_data_ca_buf1_76_76 <= i_fp_cpx_buf1_9_out[2]
    fp_cpx_data_ca_buf1_77_77 <= i_fp_cpx_buf1_7_out[1]
    fp_cpx_data_ca_buf1_78_78 <= i_fp_cpx_buf1_9_out[1]
    fp_cpx_data_ca_buf1_79_79 <= i_fp_cpx_buf1_7_out[2]
    fp_cpx_data_ca_buf1_80_80 <= i_fp_cpx_buf1_9_out[0]
    fp_cpx_data_ca_buf1_81_81 <= i_fp_cpx_buf1_7_out[0]
    fp_cpx_data_ca_buf1_82_82 <= i_fp_cpx_buf1_8_out[15]
    fp_cpx_data_ca_buf1_83_83 <= i_fp_cpx_buf1_6_out[14]
    fp_cpx_data_ca_buf1_84_84 <= i_fp_cpx_buf1_8_out[14]
    fp_cpx_data_ca_buf1_85_85 <= i_fp_cpx_buf1_6_out[15]
    fp_cpx_data_ca_buf1_86_86 <= i_fp_cpx_buf1_8_out[13]
    fp_cpx_data_ca_buf1_87_87 <= i_fp_cpx_buf1_6_out[13]
    fp_cpx_data_ca_buf1_88_88 <= i_fp_cpx_buf1_8_out[12]
    fp_cpx_data_ca_buf1_89_89 <= i_fp_cpx_buf1_6_out[11]
    fp_cpx_data_ca_buf1_90_90 <= i_fp_cpx_buf1_8_out[11]
    fp_cpx_data_ca_buf1_91_91 <= i_fp_cpx_buf1_6_out[12]
    fp_cpx_data_ca_buf1_92_92 <= i_fp_cpx_buf1_8_out[10]
    fp_cpx_data_ca_buf1_93_93 <= i_fp_cpx_buf1_6_out[10]
    fp_cpx_data_ca_buf1_94_94 <= i_fp_cpx_buf1_8_out[9]
    fp_cpx_data_ca_buf1_95_95 <= i_fp_cpx_buf1_6_out[8]
    fp_cpx_data_ca_buf1_96_96 <= i_fp_cpx_buf1_8_out[8]
    fp_cpx_data_ca_buf1_97_97 <= i_fp_cpx_buf1_6_out[9]
    fp_cpx_data_ca_buf1_98_98 <= i_fp_cpx_buf1_8_out[7]
    fp_cpx_data_ca_buf1_99_99 <= i_fp_cpx_buf1_6_out[7]
    fp_cpx_data_ca_buf1_100_100 <= i_fp_cpx_buf1_8_out[6]
    fp_cpx_data_ca_buf1_101_101 <= i_fp_cpx_buf1_6_out[5]
    fp_cpx_data_ca_buf1_102_102 <= i_fp_cpx_buf1_8_out[5]
    fp_cpx_data_ca_buf1_103_103 <= i_fp_cpx_buf1_6_out[6]
    fp_cpx_data_ca_buf1_104_104 <= i_fp_cpx_buf1_8_out[4]
    fp_cpx_data_ca_buf1_105_105 <= i_fp_cpx_buf1_6_out[4]
    fp_cpx_data_ca_buf1_106_106 <= i_fp_cpx_buf1_8_out[3]
    fp_cpx_data_ca_buf1_107_107 <= i_fp_cpx_buf1_6_out[2]
    fp_cpx_data_ca_buf1_108_108 <= i_fp_cpx_buf1_8_out[2]
    fp_cpx_data_ca_buf1_109_109 <= i_fp_cpx_buf1_6_out[3]
    fp_cpx_data_ca_buf1_110_110 <= i_fp_cpx_buf1_8_out[1]
    fp_cpx_data_ca_buf1_111_111 <= i_fp_cpx_buf1_6_out[1]
    fp_cpx_data_ca_buf1_112_112 <= i_fp_cpx_buf1_8_out[0]
    fp_cpx_data_ca_buf1_113_113 <= i_fp_cpx_buf1_5_out[15]
    fp_cpx_data_ca_buf1_114_114 <= i_fp_cpx_buf1_7_out[15]
    fp_cpx_data_ca_buf1_115_115 <= i_fp_cpx_buf1_6_out[0]
    fp_cpx_data_ca_buf1_116_116 <= i_fp_cpx_buf1_7_out[14]
    fp_cpx_data_ca_buf1_117_117 <= i_fp_cpx_buf1_5_out[14]
    fp_cpx_data_ca_buf1_118_118 <= i_fp_cpx_buf1_7_out[13]
    fp_cpx_data_ca_buf1_119_119 <= i_fp_cpx_buf1_5_out[12]
    fp_cpx_data_ca_buf1_120_120 <= i_fp_cpx_buf1_7_out[12]
    fp_cpx_data_ca_buf1_121_121 <= i_fp_cpx_buf1_5_out[13]
    fp_cpx_data_ca_buf1_122_122 <= i_fp_cpx_buf1_7_out[11]
    fp_cpx_data_ca_buf1_123_123 <= i_fp_cpx_buf1_5_out[11]
    fp_cpx_data_ca_buf1_124_124 <= i_fp_cpx_buf1_7_out[10]
    fp_cpx_data_ca_buf1_125_125 <= i_fp_cpx_buf1_5_out[9]
    fp_cpx_data_ca_buf1_126_126 <= i_fp_cpx_buf1_7_out[9]
    fp_cpx_data_ca_buf1_127_127 <= i_fp_cpx_buf1_5_out[10]
    fp_cpx_data_ca_buf1_128_128 <= i_fp_cpx_buf1_0_out[8]
    fp_cpx_data_ca_buf1_129_129 <= i_fp_cpx_buf1_5_out[8]
    fp_cpx_data_ca_buf1_130_130 <= i_fp_cpx_buf1_0_out[9]
    fp_cpx_data_ca_buf1_131_131 <= i_fp_cpx_buf1_5_out[6]
    fp_cpx_data_ca_buf1_132_132 <= i_fp_cpx_buf1_0_out[10]
    fp_cpx_data_ca_buf1_133_133 <= i_fp_cpx_buf1_5_out[7]
    fp_cpx_data_ca_buf1_134_134 <= i_fp_cpx_buf1_0_out[11]
    fp_cpx_data_ca_buf1_135_135 <= i_fp_cpx_buf1_5_out[5]
    fp_cpx_data_ca_buf1_136_136 <= i_fp_cpx_buf1_0_out[12]
    fp_cpx_data_ca_buf1_137_137 <= i_fp_cpx_buf1_5_out[3]
    fp_cpx_data_ca_buf1_138_138 <= i_fp_cpx_buf1_0_out[13]
    fp_cpx_data_ca_buf1_139_139 <= i_fp_cpx_buf1_5_out[4]
    fp_cpx_data_ca_buf1_140_140 <= i_fp_cpx_buf1_0_out[14]
    fp_cpx_data_ca_buf1_141_141 <= i_fp_cpx_buf1_5_out[2]
    fp_cpx_data_ca_buf1_142_142 <= i_fp_cpx_buf1_0_out[15]
    fp_cpx_data_ca_buf1_143_143 <= i_fp_cpx_buf1_5_out[1]
    fp_cpx_data_ca_buf1_144_144 <= i_fp_cpx_buf1_1_out[0]
    fp_cpx_data_ca_buf1 <= cat(
      fp_cpx_data_ca_buf1_144_144, fp_cpx_data_ca_buf1_143_143, fp_cpx_data_ca_buf1_142_142,
      fp_cpx_data_ca_buf1_141_141, fp_cpx_data_ca_buf1_140_140, fp_cpx_data_ca_buf1_139_139,
      fp_cpx_data_ca_buf1_138_138, fp_cpx_data_ca_buf1_137_137, fp_cpx_data_ca_buf1_136_136,
      fp_cpx_data_ca_buf1_135_135, fp_cpx_data_ca_buf1_134_134, fp_cpx_data_ca_buf1_133_133,
      fp_cpx_data_ca_buf1_132_132, fp_cpx_data_ca_buf1_131_131, fp_cpx_data_ca_buf1_130_130,
      fp_cpx_data_ca_buf1_129_129, fp_cpx_data_ca_buf1_128_128, fp_cpx_data_ca_buf1_127_127,
      fp_cpx_data_ca_buf1_126_126, fp_cpx_data_ca_buf1_125_125, fp_cpx_data_ca_buf1_124_124,
      fp_cpx_data_ca_buf1_123_123, fp_cpx_data_ca_buf1_122_122, fp_cpx_data_ca_buf1_121_121,
      fp_cpx_data_ca_buf1_120_120, fp_cpx_data_ca_buf1_119_119, fp_cpx_data_ca_buf1_118_118,
      fp_cpx_data_ca_buf1_117_117, fp_cpx_data_ca_buf1_116_116, fp_cpx_data_ca_buf1_115_115,
      fp_cpx_data_ca_buf1_114_114, fp_cpx_data_ca_buf1_113_113, fp_cpx_data_ca_buf1_112_112,
      fp_cpx_data_ca_buf1_111_111, fp_cpx_data_ca_buf1_110_110, fp_cpx_data_ca_buf1_109_109,
      fp_cpx_data_ca_buf1_108_108, fp_cpx_data_ca_buf1_107_107, fp_cpx_data_ca_buf1_106_106,
      fp_cpx_data_ca_buf1_105_105, fp_cpx_data_ca_buf1_104_104, fp_cpx_data_ca_buf1_103_103,
      fp_cpx_data_ca_buf1_102_102, fp_cpx_data_ca_buf1_101_101, fp_cpx_data_ca_buf1_100_100,
      fp_cpx_data_ca_buf1_99_99, fp_cpx_data_ca_buf1_98_98, fp_cpx_data_ca_buf1_97_97,
      fp_cpx_data_ca_buf1_96_96, fp_cpx_data_ca_buf1_95_95, fp_cpx_data_ca_buf1_94_94,
      fp_cpx_data_ca_buf1_93_93, fp_cpx_data_ca_buf1_92_92, fp_cpx_data_ca_buf1_91_91,
      fp_cpx_data_ca_buf1_90_90, fp_cpx_data_ca_buf1_89_89, fp_cpx_data_ca_buf1_88_88,
      fp_cpx_data_ca_buf1_87_87, fp_cpx_data_ca_buf1_86_86, fp_cpx_data_ca_buf1_85_85,
      fp_cpx_data_ca_buf1_84_84, fp_cpx_data_ca_buf1_83_83, fp_cpx_data_ca_buf1_82_82,
      fp_cpx_data_ca_buf1_81_81, fp_cpx_data_ca_buf1_80_80, fp_cpx_data_ca_buf1_79_79,
      fp_cpx_data_ca_buf1_78_78, fp_cpx_data_ca_buf1_77_77, fp_cpx_data_ca_buf1_76_76,
      fp_cpx_data_ca_buf1_75_75, fp_cpx_data_ca_buf1_74_74, fp_cpx_data_ca_buf1_73_73,
      fp_cpx_data_ca_buf1_72_72, fp_cpx_data_ca_buf1_71_71, fp_cpx_data_ca_buf1_70_70,
      fp_cpx_data_ca_buf1_69_69, fp_cpx_data_ca_buf1_68_68, fp_cpx_data_ca_buf1_67_67,
      fp_cpx_data_ca_buf1_66_66, fp_cpx_data_ca_buf1_65_65, fp_cpx_data_ca_buf1_64_64,
      fp_cpx_data_ca_buf1_63_63, fp_cpx_data_ca_buf1_62_62, fp_cpx_data_ca_buf1_61_61,
      fp_cpx_data_ca_buf1_60_60, fp_cpx_data_ca_buf1_59_59, fp_cpx_data_ca_buf1_58_58,
      fp_cpx_data_ca_buf1_57_57, fp_cpx_data_ca_buf1_56_56, fp_cpx_data_ca_buf1_55_55,
      fp_cpx_data_ca_buf1_54_54, fp_cpx_data_ca_buf1_53_53, fp_cpx_data_ca_buf1_52_52,
      fp_cpx_data_ca_buf1_51_51, fp_cpx_data_ca_buf1_50_50, fp_cpx_data_ca_buf1_49_49,
      fp_cpx_data_ca_buf1_48_48, fp_cpx_data_ca_buf1_47_47, fp_cpx_data_ca_buf1_46_46,
      fp_cpx_data_ca_buf1_45_45, fp_cpx_data_ca_buf1_44_44, fp_cpx_data_ca_buf1_43_43,
      fp_cpx_data_ca_buf1_42_42, fp_cpx_data_ca_buf1_41_41, fp_cpx_data_ca_buf1_40_40,
      fp_cpx_data_ca_buf1_39_39, fp_cpx_data_ca_buf1_38_38, fp_cpx_data_ca_buf1_37_37,
      fp_cpx_data_ca_buf1_36_36, fp_cpx_data_ca_buf1_35_35, fp_cpx_data_ca_buf1_34_34,
      fp_cpx_data_ca_buf1_33_33, fp_cpx_data_ca_buf1_32_32, fp_cpx_data_ca_buf1_31_31,
      fp_cpx_data_ca_buf1_30_30, fp_cpx_data_ca_buf1_29_29, fp_cpx_data_ca_buf1_28_28,
      fp_cpx_data_ca_buf1_27_27, fp_cpx_data_ca_buf1_26_26, fp_cpx_data_ca_buf1_25_25,
      fp_cpx_data_ca_buf1_24_24, fp_cpx_data_ca_buf1_23_23, fp_cpx_data_ca_buf1_22_22,
      fp_cpx_data_ca_buf1_21_21, fp_cpx_data_ca_buf1_20_20, fp_cpx_data_ca_buf1_19_19,
      fp_cpx_data_ca_buf1_18_18, fp_cpx_data_ca_buf1_17_17, fp_cpx_data_ca_buf1_16_16,
      fp_cpx_data_ca_buf1_15_15, fp_cpx_data_ca_buf1_14_14, fp_cpx_data_ca_buf1_13_13,
      fp_cpx_data_ca_buf1_12_12, fp_cpx_data_ca_buf1_11_11, fp_cpx_data_ca_buf1_10_10,
      fp_cpx_data_ca_buf1_9_9, fp_cpx_data_ca_buf1_8_8, fp_cpx_data_ca_buf1_7_7,
      fp_cpx_data_ca_buf1_6_6, fp_cpx_data_ca_buf1_5_5, fp_cpx_data_ca_buf1_4_4,
      fp_cpx_data_ca_buf1_3_3, fp_cpx_data_ca_buf1_2_2, fp_cpx_data_ca_buf1_1_1,
      fp_cpx_data_ca_buf1_0_0
    )
  end
end
