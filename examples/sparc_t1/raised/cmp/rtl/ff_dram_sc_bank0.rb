# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ff_dram_sc_bank0.v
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

# design/sys/iop/cmp/rtl/ff_dram_sc_bank0.v:29 (fixed configuration)
class FfDramScBank0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ff_dram_sc_bank0"
  end

  output :dram_scbuf_data_r2_d1, width: 128
  output :dram_scbuf_ecc_r2_d1, width: 28
  output :scbuf_dram_wr_data_r5_d1, width: 64
  output :scbuf_dram_data_vld_r5_d1
  output :scbuf_dram_data_mecc_r5_d1
  output :sctag_dram_rd_req_d1
  output :sctag_dram_rd_dummy_req_d1
  output :sctag_dram_rd_req_id_d1, width: 3
  output :sctag_dram_addr_d1, width: 35
  output :sctag_dram_wr_req_d1
  output :dram_sctag_rd_ack_d1
  output :dram_sctag_wr_ack_d1
  output :dram_sctag_chunk_id_r0_d1, width: 2
  output :dram_sctag_data_vld_r0_d1
  output :dram_sctag_rd_req_id_r0_d1, width: 3
  output :dram_sctag_secc_err_r2_d1
  output :dram_sctag_mecc_err_r2_d1
  output :dram_sctag_scb_mecc_err_d1
  output :dram_sctag_scb_secc_err_d1
  output :so
  input :dram_scbuf_data_r2, width: 128
  input :dram_scbuf_ecc_r2, width: 28
  input :scbuf_dram_wr_data_r5, width: 64
  input :scbuf_dram_data_vld_r5
  input :scbuf_dram_data_mecc_r5
  input :sctag_dram_rd_req
  input :sctag_dram_rd_dummy_req
  input :sctag_dram_rd_req_id, width: 3
  input :sctag_dram_addr, width: 35
  input :sctag_dram_wr_req
  input :dram_sctag_rd_ack
  input :dram_sctag_wr_ack
  input :dram_sctag_chunk_id_r0, width: 2
  input :dram_sctag_data_vld_r0
  input :dram_sctag_rd_req_id_r0, width: 3
  input :dram_sctag_secc_err_r2
  input :dram_sctag_mecc_err_r2
  input :dram_sctag_scb_mecc_err
  input :dram_sctag_scb_secc_err
  input :rclk
  input :si
  input :se

  wire :ff_flop_bank0_row_0_din, width: 39
  wire :ff_flop_bank0_row_0_q, width: 39
  wire :ff_flop_bank0_row_0_se
  wire :ff_flop_bank0_row_0_si, width: 39
  wire :ff_flop_bank0_row_1_din, width: 39
  wire :ff_flop_bank0_row_1_q, width: 39
  wire :ff_flop_bank0_row_1_se
  wire :ff_flop_bank0_row_1_si, width: 39
  wire :ff_flop_bank0_row_2_din, width: 39
  wire :ff_flop_bank0_row_2_q, width: 39
  wire :ff_flop_bank0_row_2_se
  wire :ff_flop_bank0_row_2_si, width: 39
  wire :ff_flop_bank0_row_3_din, width: 39
  wire :ff_flop_bank0_row_3_q, width: 39
  wire :ff_flop_bank0_row_3_se
  wire :ff_flop_bank0_row_3_si, width: 39
  wire :ff_bank0_row_4_din, width: 32
  wire :ff_bank0_row_4_q, width: 32
  wire :ff_bank0_row_4_se
  wire :ff_bank0_row_4_si, width: 32
  wire :ff_bank0_row_5_din, width: 34
  wire :ff_bank0_row_5_q, width: 34
  wire :ff_bank0_row_5_se
  wire :ff_bank0_row_5_si, width: 34
  wire :ff_flop_bank0_col1_row012_din, width: 41
  wire :ff_flop_bank0_col1_row012_q, width: 41
  wire :ff_flop_bank0_col1_row012_se
  wire :ff_flop_bank0_col1_row012_si, width: 41
  wire :ff_flop_bank0_col1_row3_din, width: 12
  wire :ff_flop_bank0_col1_row3_q, width: 12
  wire :ff_flop_bank0_col1_row3_se
  wire :ff_flop_bank0_col1_row3_si, width: 12
  wire :dram_scbuf_ecc_r2_d1_0_0
  wire :dram_scbuf_ecc_r2_d1_1_1
  wire :dram_scbuf_ecc_r2_d1_2_2
  wire :dram_scbuf_ecc_r2_d1_3_3
  wire :dram_scbuf_ecc_r2_d1_4_4
  wire :dram_scbuf_ecc_r2_d1_5_5
  wire :dram_scbuf_ecc_r2_d1_6_6
  wire :dram_scbuf_ecc_r2_d1_7_7
  wire :dram_scbuf_ecc_r2_d1_8_8
  wire :dram_scbuf_ecc_r2_d1_9_9
  wire :dram_scbuf_ecc_r2_d1_10_10
  wire :dram_scbuf_ecc_r2_d1_11_11
  wire :dram_scbuf_ecc_r2_d1_12_12
  wire :dram_scbuf_ecc_r2_d1_13_13
  wire :dram_scbuf_ecc_r2_d1_14_14
  wire :dram_scbuf_ecc_r2_d1_15_15
  wire :dram_scbuf_ecc_r2_d1_16_16
  wire :dram_scbuf_ecc_r2_d1_17_17
  wire :dram_scbuf_ecc_r2_d1_18_18
  wire :dram_scbuf_ecc_r2_d1_19_19
  wire :dram_scbuf_ecc_r2_d1_20_20
  wire :dram_scbuf_ecc_r2_d1_21_21
  wire :dram_scbuf_ecc_r2_d1_22_22
  wire :dram_scbuf_ecc_r2_d1_23_23
  wire :dram_scbuf_ecc_r2_d1_24_24
  wire :dram_scbuf_ecc_r2_d1_25_25
  wire :dram_scbuf_ecc_r2_d1_26_26
  wire :dram_scbuf_ecc_r2_d1_27_27
  wire :dram_scbuf_data_r2_d1_0_0
  wire :dram_scbuf_data_r2_d1_1_1
  wire :dram_scbuf_data_r2_d1_2_2
  wire :dram_scbuf_data_r2_d1_3_3
  wire :dram_scbuf_data_r2_d1_4_4
  wire :dram_scbuf_data_r2_d1_5_5
  wire :dram_scbuf_data_r2_d1_6_6
  wire :dram_scbuf_data_r2_d1_7_7
  wire :dram_scbuf_data_r2_d1_8_8
  wire :dram_scbuf_data_r2_d1_9_9
  wire :dram_scbuf_data_r2_d1_10_10
  wire :dram_scbuf_data_r2_d1_11_11
  wire :dram_scbuf_data_r2_d1_12_12
  wire :dram_scbuf_data_r2_d1_13_13
  wire :dram_scbuf_data_r2_d1_14_14
  wire :dram_scbuf_data_r2_d1_15_15
  wire :dram_scbuf_data_r2_d1_16_16
  wire :dram_scbuf_data_r2_d1_17_17
  wire :dram_scbuf_data_r2_d1_18_18
  wire :dram_scbuf_data_r2_d1_19_19
  wire :dram_scbuf_data_r2_d1_20_20
  wire :dram_scbuf_data_r2_d1_21_21
  wire :dram_scbuf_data_r2_d1_22_22
  wire :dram_scbuf_data_r2_d1_23_23
  wire :dram_scbuf_data_r2_d1_24_24
  wire :dram_scbuf_data_r2_d1_25_25
  wire :dram_scbuf_data_r2_d1_26_26
  wire :dram_scbuf_data_r2_d1_27_27
  wire :dram_scbuf_data_r2_d1_28_28
  wire :dram_scbuf_data_r2_d1_29_29
  wire :dram_scbuf_data_r2_d1_30_30
  wire :dram_scbuf_data_r2_d1_31_31
  wire :dram_scbuf_data_r2_d1_32_32
  wire :dram_scbuf_data_r2_d1_33_33
  wire :dram_scbuf_data_r2_d1_34_34
  wire :dram_scbuf_data_r2_d1_35_35
  wire :dram_scbuf_data_r2_d1_36_36
  wire :dram_scbuf_data_r2_d1_37_37
  wire :dram_scbuf_data_r2_d1_38_38
  wire :dram_scbuf_data_r2_d1_39_39
  wire :dram_scbuf_data_r2_d1_40_40
  wire :dram_scbuf_data_r2_d1_41_41
  wire :dram_scbuf_data_r2_d1_42_42
  wire :dram_scbuf_data_r2_d1_43_43
  wire :dram_scbuf_data_r2_d1_44_44
  wire :dram_scbuf_data_r2_d1_45_45
  wire :dram_scbuf_data_r2_d1_46_46
  wire :dram_scbuf_data_r2_d1_47_47
  wire :dram_scbuf_data_r2_d1_48_48
  wire :dram_scbuf_data_r2_d1_49_49
  wire :dram_scbuf_data_r2_d1_50_50
  wire :dram_scbuf_data_r2_d1_51_51
  wire :dram_scbuf_data_r2_d1_52_52
  wire :dram_scbuf_data_r2_d1_53_53
  wire :dram_scbuf_data_r2_d1_54_54
  wire :dram_scbuf_data_r2_d1_55_55
  wire :dram_scbuf_data_r2_d1_56_56
  wire :dram_scbuf_data_r2_d1_57_57
  wire :dram_scbuf_data_r2_d1_58_58
  wire :dram_scbuf_data_r2_d1_59_59
  wire :dram_scbuf_data_r2_d1_60_60
  wire :dram_scbuf_data_r2_d1_61_61
  wire :dram_scbuf_data_r2_d1_62_62
  wire :dram_scbuf_data_r2_d1_63_63
  wire :dram_scbuf_data_r2_d1_64_64
  wire :dram_scbuf_data_r2_d1_65_65
  wire :dram_scbuf_data_r2_d1_66_66
  wire :dram_scbuf_data_r2_d1_67_67
  wire :dram_scbuf_data_r2_d1_68_68
  wire :dram_scbuf_data_r2_d1_69_69
  wire :dram_scbuf_data_r2_d1_70_70
  wire :dram_scbuf_data_r2_d1_71_71
  wire :dram_scbuf_data_r2_d1_72_72
  wire :dram_scbuf_data_r2_d1_73_73
  wire :dram_scbuf_data_r2_d1_74_74
  wire :dram_scbuf_data_r2_d1_75_75
  wire :dram_scbuf_data_r2_d1_76_76
  wire :dram_scbuf_data_r2_d1_77_77
  wire :dram_scbuf_data_r2_d1_78_78
  wire :dram_scbuf_data_r2_d1_79_79
  wire :dram_scbuf_data_r2_d1_80_80
  wire :dram_scbuf_data_r2_d1_81_81
  wire :dram_scbuf_data_r2_d1_82_82
  wire :dram_scbuf_data_r2_d1_83_83
  wire :dram_scbuf_data_r2_d1_84_84
  wire :dram_scbuf_data_r2_d1_85_85
  wire :dram_scbuf_data_r2_d1_86_86
  wire :dram_scbuf_data_r2_d1_87_87
  wire :dram_scbuf_data_r2_d1_88_88
  wire :dram_scbuf_data_r2_d1_89_89
  wire :dram_scbuf_data_r2_d1_90_90
  wire :dram_scbuf_data_r2_d1_91_91
  wire :dram_scbuf_data_r2_d1_92_92
  wire :dram_scbuf_data_r2_d1_93_93
  wire :dram_scbuf_data_r2_d1_94_94
  wire :dram_scbuf_data_r2_d1_95_95
  wire :dram_scbuf_data_r2_d1_96_96
  wire :dram_scbuf_data_r2_d1_97_97
  wire :dram_scbuf_data_r2_d1_98_98
  wire :dram_scbuf_data_r2_d1_99_99
  wire :dram_scbuf_data_r2_d1_100_100
  wire :dram_scbuf_data_r2_d1_101_101
  wire :dram_scbuf_data_r2_d1_102_102
  wire :dram_scbuf_data_r2_d1_103_103
  wire :dram_scbuf_data_r2_d1_104_104
  wire :dram_scbuf_data_r2_d1_105_105
  wire :dram_scbuf_data_r2_d1_106_106
  wire :dram_scbuf_data_r2_d1_107_107
  wire :dram_scbuf_data_r2_d1_108_108
  wire :dram_scbuf_data_r2_d1_109_109
  wire :dram_scbuf_data_r2_d1_110_110
  wire :dram_scbuf_data_r2_d1_111_111
  wire :dram_scbuf_data_r2_d1_112_112
  wire :dram_scbuf_data_r2_d1_113_113
  wire :dram_scbuf_data_r2_d1_114_114
  wire :dram_scbuf_data_r2_d1_115_115
  wire :dram_scbuf_data_r2_d1_116_116
  wire :dram_scbuf_data_r2_d1_117_117
  wire :dram_scbuf_data_r2_d1_118_118
  wire :dram_scbuf_data_r2_d1_119_119
  wire :dram_scbuf_data_r2_d1_120_120
  wire :dram_scbuf_data_r2_d1_121_121
  wire :dram_scbuf_data_r2_d1_122_122
  wire :dram_scbuf_data_r2_d1_123_123
  wire :dram_scbuf_data_r2_d1_124_124
  wire :dram_scbuf_data_r2_d1_125_125
  wire :dram_scbuf_data_r2_d1_126_126
  wire :dram_scbuf_data_r2_d1_127_127
  wire :scbuf_dram_wr_data_r5_d1_0_0
  wire :scbuf_dram_wr_data_r5_d1_1_1
  wire :scbuf_dram_wr_data_r5_d1_2_2
  wire :scbuf_dram_wr_data_r5_d1_3_3
  wire :scbuf_dram_wr_data_r5_d1_4_4
  wire :scbuf_dram_wr_data_r5_d1_5_5
  wire :scbuf_dram_wr_data_r5_d1_6_6
  wire :scbuf_dram_wr_data_r5_d1_7_7
  wire :scbuf_dram_wr_data_r5_d1_8_8
  wire :scbuf_dram_wr_data_r5_d1_9_9
  wire :scbuf_dram_wr_data_r5_d1_10_10
  wire :scbuf_dram_wr_data_r5_d1_11_11
  wire :scbuf_dram_wr_data_r5_d1_12_12
  wire :scbuf_dram_wr_data_r5_d1_13_13
  wire :scbuf_dram_wr_data_r5_d1_14_14
  wire :scbuf_dram_wr_data_r5_d1_15_15
  wire :scbuf_dram_wr_data_r5_d1_16_16
  wire :scbuf_dram_wr_data_r5_d1_17_17
  wire :scbuf_dram_wr_data_r5_d1_18_18
  wire :scbuf_dram_wr_data_r5_d1_19_19
  wire :scbuf_dram_wr_data_r5_d1_20_20
  wire :scbuf_dram_wr_data_r5_d1_21_21
  wire :scbuf_dram_wr_data_r5_d1_22_22
  wire :scbuf_dram_wr_data_r5_d1_23_23
  wire :scbuf_dram_wr_data_r5_d1_24_24
  wire :scbuf_dram_wr_data_r5_d1_25_25
  wire :scbuf_dram_wr_data_r5_d1_26_26
  wire :scbuf_dram_wr_data_r5_d1_27_27
  wire :scbuf_dram_wr_data_r5_d1_28_28
  wire :scbuf_dram_wr_data_r5_d1_29_29
  wire :scbuf_dram_wr_data_r5_d1_30_30
  wire :scbuf_dram_wr_data_r5_d1_31_31
  wire :scbuf_dram_wr_data_r5_d1_32_32
  wire :scbuf_dram_wr_data_r5_d1_33_33
  wire :scbuf_dram_wr_data_r5_d1_34_34
  wire :scbuf_dram_wr_data_r5_d1_35_35
  wire :scbuf_dram_wr_data_r5_d1_36_36
  wire :scbuf_dram_wr_data_r5_d1_37_37
  wire :scbuf_dram_wr_data_r5_d1_38_38
  wire :scbuf_dram_wr_data_r5_d1_39_39
  wire :scbuf_dram_wr_data_r5_d1_40_40
  wire :scbuf_dram_wr_data_r5_d1_41_41
  wire :scbuf_dram_wr_data_r5_d1_42_42
  wire :scbuf_dram_wr_data_r5_d1_43_43
  wire :scbuf_dram_wr_data_r5_d1_44_44
  wire :scbuf_dram_wr_data_r5_d1_45_45
  wire :scbuf_dram_wr_data_r5_d1_46_46
  wire :scbuf_dram_wr_data_r5_d1_47_47
  wire :scbuf_dram_wr_data_r5_d1_48_48
  wire :scbuf_dram_wr_data_r5_d1_49_49
  wire :scbuf_dram_wr_data_r5_d1_50_50
  wire :scbuf_dram_wr_data_r5_d1_51_51
  wire :scbuf_dram_wr_data_r5_d1_52_52
  wire :scbuf_dram_wr_data_r5_d1_53_53
  wire :scbuf_dram_wr_data_r5_d1_54_54
  wire :scbuf_dram_wr_data_r5_d1_55_55
  wire :scbuf_dram_wr_data_r5_d1_56_56
  wire :scbuf_dram_wr_data_r5_d1_57_57
  wire :scbuf_dram_wr_data_r5_d1_58_58
  wire :scbuf_dram_wr_data_r5_d1_59_59
  wire :scbuf_dram_wr_data_r5_d1_60_60
  wire :scbuf_dram_wr_data_r5_d1_61_61
  wire :scbuf_dram_wr_data_r5_d1_62_62
  wire :scbuf_dram_wr_data_r5_d1_63_63

  instance :ff_flop_bank0_row_0, DffS2, SIZE: 39
  port :ff_flop_bank0_row_0_din => [:ff_flop_bank0_row_0, :din]
  port :rclk => [:ff_flop_bank0_row_0, :clk]
  port [:ff_flop_bank0_row_0, :q] => :ff_flop_bank0_row_0_q
  port :ff_flop_bank0_row_0_se => [:ff_flop_bank0_row_0, :se]
  port :ff_flop_bank0_row_0_si => [:ff_flop_bank0_row_0, :si]

  instance :ff_flop_bank0_row_1, DffS2, SIZE: 39
  port :ff_flop_bank0_row_1_din => [:ff_flop_bank0_row_1, :din]
  port :rclk => [:ff_flop_bank0_row_1, :clk]
  port [:ff_flop_bank0_row_1, :q] => :ff_flop_bank0_row_1_q
  port :ff_flop_bank0_row_1_se => [:ff_flop_bank0_row_1, :se]
  port :ff_flop_bank0_row_1_si => [:ff_flop_bank0_row_1, :si]

  instance :ff_flop_bank0_row_2, DffS2, SIZE: 39
  port :ff_flop_bank0_row_2_din => [:ff_flop_bank0_row_2, :din]
  port :rclk => [:ff_flop_bank0_row_2, :clk]
  port [:ff_flop_bank0_row_2, :q] => :ff_flop_bank0_row_2_q
  port :ff_flop_bank0_row_2_se => [:ff_flop_bank0_row_2, :se]
  port :ff_flop_bank0_row_2_si => [:ff_flop_bank0_row_2, :si]

  instance :ff_flop_bank0_row_3, DffS2, SIZE: 39
  port :ff_flop_bank0_row_3_din => [:ff_flop_bank0_row_3, :din]
  port :rclk => [:ff_flop_bank0_row_3, :clk]
  port [:ff_flop_bank0_row_3, :q] => :ff_flop_bank0_row_3_q
  port :ff_flop_bank0_row_3_se => [:ff_flop_bank0_row_3, :se]
  port :ff_flop_bank0_row_3_si => [:ff_flop_bank0_row_3, :si]

  instance :ff_bank0_row_4, DffS3, SIZE: 32
  port :ff_bank0_row_4_din => [:ff_bank0_row_4, :din]
  port :rclk => [:ff_bank0_row_4, :clk]
  port [:ff_bank0_row_4, :q] => :ff_bank0_row_4_q
  port :ff_bank0_row_4_se => [:ff_bank0_row_4, :se]
  port :ff_bank0_row_4_si => [:ff_bank0_row_4, :si]

  instance :ff_bank0_row_5, DffS4, SIZE: 34
  port :ff_bank0_row_5_din => [:ff_bank0_row_5, :din]
  port :rclk => [:ff_bank0_row_5, :clk]
  port [:ff_bank0_row_5, :q] => :ff_bank0_row_5_q
  port :ff_bank0_row_5_se => [:ff_bank0_row_5, :se]
  port :ff_bank0_row_5_si => [:ff_bank0_row_5, :si]

  instance :ff_flop_bank0_col1_row012, DffS5, SIZE: 41
  port :ff_flop_bank0_col1_row012_din => [:ff_flop_bank0_col1_row012, :din]
  port :rclk => [:ff_flop_bank0_col1_row012, :clk]
  port [:ff_flop_bank0_col1_row012, :q] => :ff_flop_bank0_col1_row012_q
  port :ff_flop_bank0_col1_row012_se => [:ff_flop_bank0_col1_row012, :se]
  port :ff_flop_bank0_col1_row012_si => [:ff_flop_bank0_col1_row012, :si]

  instance :ff_flop_bank0_col1_row3, DffS6, SIZE: 12
  port :ff_flop_bank0_col1_row3_din => [:ff_flop_bank0_col1_row3, :din]
  port :rclk => [:ff_flop_bank0_col1_row3, :clk]
  port [:ff_flop_bank0_col1_row3, :q] => :ff_flop_bank0_col1_row3_q
  port :ff_flop_bank0_col1_row3_se => [:ff_flop_bank0_col1_row3, :se]
  port :ff_flop_bank0_col1_row3_si => [:ff_flop_bank0_col1_row3, :si]

  behavior do
    ff_flop_bank0_row_0_din <= cat(
      dram_scbuf_data_r2[127], dram_scbuf_data_r2[123], dram_scbuf_data_r2[119],
      dram_scbuf_data_r2[115], dram_scbuf_data_r2[111], dram_scbuf_data_r2[107],
      dram_scbuf_data_r2[103], dram_scbuf_data_r2[99], dram_scbuf_data_r2[95], dram_scbuf_data_r2[91],
      dram_scbuf_data_r2[87], dram_scbuf_data_r2[83], dram_scbuf_data_r2[79], dram_scbuf_data_r2[75],
      dram_scbuf_data_r2[71], dram_scbuf_data_r2[67], dram_scbuf_data_r2[63], dram_scbuf_data_r2[59],
      dram_scbuf_data_r2[55], dram_scbuf_data_r2[51], dram_scbuf_data_r2[47], dram_scbuf_data_r2[43],
      dram_scbuf_data_r2[39], dram_scbuf_data_r2[35], dram_scbuf_data_r2[31], dram_scbuf_data_r2[27],
      dram_scbuf_data_r2[23], dram_scbuf_data_r2[19], dram_scbuf_data_r2[15], dram_scbuf_data_r2[11],
      dram_scbuf_data_r2[7], dram_scbuf_data_r2[3], dram_scbuf_ecc_r2[27], dram_scbuf_ecc_r2[23],
      dram_scbuf_ecc_r2[19], dram_scbuf_ecc_r2[15], dram_scbuf_ecc_r2[11], dram_scbuf_ecc_r2[7],
      dram_scbuf_ecc_r2[3]
    )
    ff_flop_bank0_row_0_se <= lit(0, width: 1)
    ff_flop_bank0_row_0_si <= lit(0, width: 39)
    ff_flop_bank0_row_1_din <= cat(
      dram_scbuf_data_r2[126], dram_scbuf_data_r2[122], dram_scbuf_data_r2[118],
      dram_scbuf_data_r2[114], dram_scbuf_data_r2[110], dram_scbuf_data_r2[106],
      dram_scbuf_data_r2[102], dram_scbuf_data_r2[98], dram_scbuf_data_r2[94], dram_scbuf_data_r2[90],
      dram_scbuf_data_r2[86], dram_scbuf_data_r2[82], dram_scbuf_data_r2[78], dram_scbuf_data_r2[74],
      dram_scbuf_data_r2[70], dram_scbuf_data_r2[66], dram_scbuf_data_r2[62], dram_scbuf_data_r2[58],
      dram_scbuf_data_r2[54], dram_scbuf_data_r2[50], dram_scbuf_data_r2[46], dram_scbuf_data_r2[42],
      dram_scbuf_data_r2[38], dram_scbuf_data_r2[34], dram_scbuf_data_r2[30], dram_scbuf_data_r2[26],
      dram_scbuf_data_r2[22], dram_scbuf_data_r2[18], dram_scbuf_data_r2[14], dram_scbuf_data_r2[10],
      dram_scbuf_data_r2[6], dram_scbuf_data_r2[2], dram_scbuf_ecc_r2[26], dram_scbuf_ecc_r2[22],
      dram_scbuf_ecc_r2[18], dram_scbuf_ecc_r2[14], dram_scbuf_ecc_r2[10], dram_scbuf_ecc_r2[6],
      dram_scbuf_ecc_r2[2]
    )
    ff_flop_bank0_row_1_se <= lit(0, width: 1)
    ff_flop_bank0_row_1_si <= lit(0, width: 39)
    ff_flop_bank0_row_2_din <= cat(
      dram_scbuf_data_r2[125], dram_scbuf_data_r2[121], dram_scbuf_data_r2[117],
      dram_scbuf_data_r2[113], dram_scbuf_data_r2[109], dram_scbuf_data_r2[105],
      dram_scbuf_data_r2[101], dram_scbuf_data_r2[97], dram_scbuf_data_r2[93], dram_scbuf_data_r2[89],
      dram_scbuf_data_r2[85], dram_scbuf_data_r2[81], dram_scbuf_data_r2[77], dram_scbuf_data_r2[73],
      dram_scbuf_data_r2[69], dram_scbuf_data_r2[65], dram_scbuf_data_r2[61], dram_scbuf_data_r2[57],
      dram_scbuf_data_r2[53], dram_scbuf_data_r2[49], dram_scbuf_data_r2[45], dram_scbuf_data_r2[41],
      dram_scbuf_data_r2[37], dram_scbuf_data_r2[33], dram_scbuf_data_r2[29], dram_scbuf_data_r2[25],
      dram_scbuf_data_r2[21], dram_scbuf_data_r2[17], dram_scbuf_data_r2[13], dram_scbuf_data_r2[9],
      dram_scbuf_data_r2[5], dram_scbuf_data_r2[1], dram_scbuf_ecc_r2[25], dram_scbuf_ecc_r2[21],
      dram_scbuf_ecc_r2[17], dram_scbuf_ecc_r2[13], dram_scbuf_ecc_r2[9], dram_scbuf_ecc_r2[5],
      dram_scbuf_ecc_r2[1]
    )
    ff_flop_bank0_row_2_se <= lit(0, width: 1)
    ff_flop_bank0_row_2_si <= lit(0, width: 39)
    ff_flop_bank0_row_3_din <= cat(
      dram_scbuf_data_r2[124], dram_scbuf_data_r2[120], dram_scbuf_data_r2[116],
      dram_scbuf_data_r2[112], dram_scbuf_data_r2[108], dram_scbuf_data_r2[104],
      dram_scbuf_data_r2[100], dram_scbuf_data_r2[96], dram_scbuf_data_r2[92], dram_scbuf_data_r2[88],
      dram_scbuf_data_r2[84], dram_scbuf_data_r2[80], dram_scbuf_data_r2[76], dram_scbuf_data_r2[72],
      dram_scbuf_data_r2[68], dram_scbuf_data_r2[64], dram_scbuf_data_r2[60], dram_scbuf_data_r2[56],
      dram_scbuf_data_r2[52], dram_scbuf_data_r2[48], dram_scbuf_data_r2[44], dram_scbuf_data_r2[40],
      dram_scbuf_data_r2[36], dram_scbuf_data_r2[32], dram_scbuf_data_r2[28], dram_scbuf_data_r2[24],
      dram_scbuf_data_r2[20], dram_scbuf_data_r2[16], dram_scbuf_data_r2[12], dram_scbuf_data_r2[8],
      dram_scbuf_data_r2[4], dram_scbuf_data_r2[0], dram_scbuf_ecc_r2[24], dram_scbuf_ecc_r2[20],
      dram_scbuf_ecc_r2[16], dram_scbuf_ecc_r2[12], dram_scbuf_ecc_r2[8], dram_scbuf_ecc_r2[4],
      dram_scbuf_ecc_r2[0]
    )
    ff_flop_bank0_row_3_se <= lit(0, width: 1)
    ff_flop_bank0_row_3_si <= lit(0, width: 39)
    ff_bank0_row_4_din <= cat(
      scbuf_dram_wr_data_r5[63], scbuf_dram_wr_data_r5[61], scbuf_dram_wr_data_r5[59],
      scbuf_dram_wr_data_r5[57], scbuf_dram_wr_data_r5[55], scbuf_dram_wr_data_r5[53],
      scbuf_dram_wr_data_r5[51], scbuf_dram_wr_data_r5[49], scbuf_dram_wr_data_r5[47],
      scbuf_dram_wr_data_r5[45], scbuf_dram_wr_data_r5[43], scbuf_dram_wr_data_r5[41],
      scbuf_dram_wr_data_r5[39], scbuf_dram_wr_data_r5[37], scbuf_dram_wr_data_r5[35],
      scbuf_dram_wr_data_r5[33], scbuf_dram_wr_data_r5[31], scbuf_dram_wr_data_r5[29],
      scbuf_dram_wr_data_r5[27], scbuf_dram_wr_data_r5[25], scbuf_dram_wr_data_r5[23],
      scbuf_dram_wr_data_r5[21], scbuf_dram_wr_data_r5[19], scbuf_dram_wr_data_r5[17],
      scbuf_dram_wr_data_r5[15], scbuf_dram_wr_data_r5[13], scbuf_dram_wr_data_r5[11],
      scbuf_dram_wr_data_r5[9], scbuf_dram_wr_data_r5[7], scbuf_dram_wr_data_r5[5],
      scbuf_dram_wr_data_r5[3], scbuf_dram_wr_data_r5[1]
    )
    ff_bank0_row_4_se <= lit(0, width: 1)
    ff_bank0_row_4_si <= lit(0, width: 32)
    ff_bank0_row_5_din <= cat(
      scbuf_dram_wr_data_r5[62], scbuf_dram_wr_data_r5[60], scbuf_dram_wr_data_r5[58],
      scbuf_dram_wr_data_r5[56], scbuf_dram_wr_data_r5[54], scbuf_dram_wr_data_r5[52],
      scbuf_dram_wr_data_r5[50], scbuf_dram_wr_data_r5[48], scbuf_dram_wr_data_r5[46],
      scbuf_dram_wr_data_r5[44], scbuf_dram_wr_data_r5[42], scbuf_dram_wr_data_r5[40],
      scbuf_dram_wr_data_r5[38], scbuf_dram_wr_data_r5[36], scbuf_dram_wr_data_r5[34],
      scbuf_dram_wr_data_r5[32], scbuf_dram_wr_data_r5[30], scbuf_dram_wr_data_r5[28],
      scbuf_dram_wr_data_r5[26], scbuf_dram_wr_data_r5[24], scbuf_dram_wr_data_r5[22],
      scbuf_dram_wr_data_r5[20], scbuf_dram_wr_data_r5[18], scbuf_dram_wr_data_r5[16],
      scbuf_dram_wr_data_r5[14], scbuf_dram_wr_data_r5[12], scbuf_dram_wr_data_r5[10],
      scbuf_dram_wr_data_r5[8], scbuf_dram_wr_data_r5[6], scbuf_dram_wr_data_r5[4],
      scbuf_dram_wr_data_r5[2], scbuf_dram_wr_data_r5[0], scbuf_dram_data_mecc_r5,
      scbuf_dram_data_vld_r5
    )
    scbuf_dram_data_vld_r5_d1 <= ff_bank0_row_5_q[0]
    scbuf_dram_data_mecc_r5_d1 <= ff_bank0_row_5_q[1]
    ff_bank0_row_5_se <= lit(0, width: 1)
    ff_bank0_row_5_si <= lit(0, width: 34)
    ff_flop_bank0_col1_row012_din <= cat(
      sctag_dram_addr, sctag_dram_rd_req_id, sctag_dram_wr_req, sctag_dram_rd_dummy_req,
      sctag_dram_rd_req
    )
    sctag_dram_rd_req_d1 <= ff_flop_bank0_col1_row012_q[0]
    sctag_dram_rd_dummy_req_d1 <= ff_flop_bank0_col1_row012_q[1]
    sctag_dram_wr_req_d1 <= ff_flop_bank0_col1_row012_q[2]
    sctag_dram_rd_req_id_d1 <= ff_flop_bank0_col1_row012_q[5..3]
    sctag_dram_addr_d1 <= ff_flop_bank0_col1_row012_q[40..6]
    ff_flop_bank0_col1_row012_se <= lit(0, width: 1)
    ff_flop_bank0_col1_row012_si <= lit(0, width: 41)
    ff_flop_bank0_col1_row3_din <= cat(
      dram_sctag_rd_ack, dram_sctag_wr_ack, dram_sctag_chunk_id_r0, dram_sctag_data_vld_r0,
      dram_sctag_rd_req_id_r0, dram_sctag_secc_err_r2, dram_sctag_mecc_err_r2,
      dram_sctag_scb_mecc_err, dram_sctag_scb_secc_err
    )
    dram_sctag_scb_secc_err_d1 <= ff_flop_bank0_col1_row3_q[0]
    dram_sctag_scb_mecc_err_d1 <= ff_flop_bank0_col1_row3_q[1]
    dram_sctag_mecc_err_r2_d1 <= ff_flop_bank0_col1_row3_q[2]
    dram_sctag_secc_err_r2_d1 <= ff_flop_bank0_col1_row3_q[3]
    dram_sctag_rd_req_id_r0_d1 <= ff_flop_bank0_col1_row3_q[6..4]
    dram_sctag_data_vld_r0_d1 <= ff_flop_bank0_col1_row3_q[7]
    dram_sctag_chunk_id_r0_d1 <= ff_flop_bank0_col1_row3_q[9..8]
    dram_sctag_wr_ack_d1 <= ff_flop_bank0_col1_row3_q[10]
    dram_sctag_rd_ack_d1 <= ff_flop_bank0_col1_row3_q[11]
    ff_flop_bank0_col1_row3_se <= lit(0, width: 1)
    ff_flop_bank0_col1_row3_si <= lit(0, width: 12)
    dram_scbuf_ecc_r2_d1_0_0 <= ff_flop_bank0_row_3_q[0]
    dram_scbuf_ecc_r2_d1_1_1 <= ff_flop_bank0_row_2_q[0]
    dram_scbuf_ecc_r2_d1_2_2 <= ff_flop_bank0_row_1_q[0]
    dram_scbuf_ecc_r2_d1_3_3 <= ff_flop_bank0_row_0_q[0]
    dram_scbuf_ecc_r2_d1_4_4 <= ff_flop_bank0_row_3_q[1]
    dram_scbuf_ecc_r2_d1_5_5 <= ff_flop_bank0_row_2_q[1]
    dram_scbuf_ecc_r2_d1_6_6 <= ff_flop_bank0_row_1_q[1]
    dram_scbuf_ecc_r2_d1_7_7 <= ff_flop_bank0_row_0_q[1]
    dram_scbuf_ecc_r2_d1_8_8 <= ff_flop_bank0_row_3_q[2]
    dram_scbuf_ecc_r2_d1_9_9 <= ff_flop_bank0_row_2_q[2]
    dram_scbuf_ecc_r2_d1_10_10 <= ff_flop_bank0_row_1_q[2]
    dram_scbuf_ecc_r2_d1_11_11 <= ff_flop_bank0_row_0_q[2]
    dram_scbuf_ecc_r2_d1_12_12 <= ff_flop_bank0_row_3_q[3]
    dram_scbuf_ecc_r2_d1_13_13 <= ff_flop_bank0_row_2_q[3]
    dram_scbuf_ecc_r2_d1_14_14 <= ff_flop_bank0_row_1_q[3]
    dram_scbuf_ecc_r2_d1_15_15 <= ff_flop_bank0_row_0_q[3]
    dram_scbuf_ecc_r2_d1_16_16 <= ff_flop_bank0_row_3_q[4]
    dram_scbuf_ecc_r2_d1_17_17 <= ff_flop_bank0_row_2_q[4]
    dram_scbuf_ecc_r2_d1_18_18 <= ff_flop_bank0_row_1_q[4]
    dram_scbuf_ecc_r2_d1_19_19 <= ff_flop_bank0_row_0_q[4]
    dram_scbuf_ecc_r2_d1_20_20 <= ff_flop_bank0_row_3_q[5]
    dram_scbuf_ecc_r2_d1_21_21 <= ff_flop_bank0_row_2_q[5]
    dram_scbuf_ecc_r2_d1_22_22 <= ff_flop_bank0_row_1_q[5]
    dram_scbuf_ecc_r2_d1_23_23 <= ff_flop_bank0_row_0_q[5]
    dram_scbuf_ecc_r2_d1_24_24 <= ff_flop_bank0_row_3_q[6]
    dram_scbuf_ecc_r2_d1_25_25 <= ff_flop_bank0_row_2_q[6]
    dram_scbuf_ecc_r2_d1_26_26 <= ff_flop_bank0_row_1_q[6]
    dram_scbuf_ecc_r2_d1_27_27 <= ff_flop_bank0_row_0_q[6]
    dram_scbuf_ecc_r2_d1 <= cat(
      dram_scbuf_ecc_r2_d1_27_27, dram_scbuf_ecc_r2_d1_26_26, dram_scbuf_ecc_r2_d1_25_25,
      dram_scbuf_ecc_r2_d1_24_24, dram_scbuf_ecc_r2_d1_23_23, dram_scbuf_ecc_r2_d1_22_22,
      dram_scbuf_ecc_r2_d1_21_21, dram_scbuf_ecc_r2_d1_20_20, dram_scbuf_ecc_r2_d1_19_19,
      dram_scbuf_ecc_r2_d1_18_18, dram_scbuf_ecc_r2_d1_17_17, dram_scbuf_ecc_r2_d1_16_16,
      dram_scbuf_ecc_r2_d1_15_15, dram_scbuf_ecc_r2_d1_14_14, dram_scbuf_ecc_r2_d1_13_13,
      dram_scbuf_ecc_r2_d1_12_12, dram_scbuf_ecc_r2_d1_11_11, dram_scbuf_ecc_r2_d1_10_10,
      dram_scbuf_ecc_r2_d1_9_9, dram_scbuf_ecc_r2_d1_8_8, dram_scbuf_ecc_r2_d1_7_7,
      dram_scbuf_ecc_r2_d1_6_6, dram_scbuf_ecc_r2_d1_5_5, dram_scbuf_ecc_r2_d1_4_4,
      dram_scbuf_ecc_r2_d1_3_3, dram_scbuf_ecc_r2_d1_2_2, dram_scbuf_ecc_r2_d1_1_1,
      dram_scbuf_ecc_r2_d1_0_0
    )
    dram_scbuf_data_r2_d1_0_0 <= ff_flop_bank0_row_3_q[7]
    dram_scbuf_data_r2_d1_1_1 <= ff_flop_bank0_row_2_q[7]
    dram_scbuf_data_r2_d1_2_2 <= ff_flop_bank0_row_1_q[7]
    dram_scbuf_data_r2_d1_3_3 <= ff_flop_bank0_row_0_q[7]
    dram_scbuf_data_r2_d1_4_4 <= ff_flop_bank0_row_3_q[8]
    dram_scbuf_data_r2_d1_5_5 <= ff_flop_bank0_row_2_q[8]
    dram_scbuf_data_r2_d1_6_6 <= ff_flop_bank0_row_1_q[8]
    dram_scbuf_data_r2_d1_7_7 <= ff_flop_bank0_row_0_q[8]
    dram_scbuf_data_r2_d1_8_8 <= ff_flop_bank0_row_3_q[9]
    dram_scbuf_data_r2_d1_9_9 <= ff_flop_bank0_row_2_q[9]
    dram_scbuf_data_r2_d1_10_10 <= ff_flop_bank0_row_1_q[9]
    dram_scbuf_data_r2_d1_11_11 <= ff_flop_bank0_row_0_q[9]
    dram_scbuf_data_r2_d1_12_12 <= ff_flop_bank0_row_3_q[10]
    dram_scbuf_data_r2_d1_13_13 <= ff_flop_bank0_row_2_q[10]
    dram_scbuf_data_r2_d1_14_14 <= ff_flop_bank0_row_1_q[10]
    dram_scbuf_data_r2_d1_15_15 <= ff_flop_bank0_row_0_q[10]
    dram_scbuf_data_r2_d1_16_16 <= ff_flop_bank0_row_3_q[11]
    dram_scbuf_data_r2_d1_17_17 <= ff_flop_bank0_row_2_q[11]
    dram_scbuf_data_r2_d1_18_18 <= ff_flop_bank0_row_1_q[11]
    dram_scbuf_data_r2_d1_19_19 <= ff_flop_bank0_row_0_q[11]
    dram_scbuf_data_r2_d1_20_20 <= ff_flop_bank0_row_3_q[12]
    dram_scbuf_data_r2_d1_21_21 <= ff_flop_bank0_row_2_q[12]
    dram_scbuf_data_r2_d1_22_22 <= ff_flop_bank0_row_1_q[12]
    dram_scbuf_data_r2_d1_23_23 <= ff_flop_bank0_row_0_q[12]
    dram_scbuf_data_r2_d1_24_24 <= ff_flop_bank0_row_3_q[13]
    dram_scbuf_data_r2_d1_25_25 <= ff_flop_bank0_row_2_q[13]
    dram_scbuf_data_r2_d1_26_26 <= ff_flop_bank0_row_1_q[13]
    dram_scbuf_data_r2_d1_27_27 <= ff_flop_bank0_row_0_q[13]
    dram_scbuf_data_r2_d1_28_28 <= ff_flop_bank0_row_3_q[14]
    dram_scbuf_data_r2_d1_29_29 <= ff_flop_bank0_row_2_q[14]
    dram_scbuf_data_r2_d1_30_30 <= ff_flop_bank0_row_1_q[14]
    dram_scbuf_data_r2_d1_31_31 <= ff_flop_bank0_row_0_q[14]
    dram_scbuf_data_r2_d1_32_32 <= ff_flop_bank0_row_3_q[15]
    dram_scbuf_data_r2_d1_33_33 <= ff_flop_bank0_row_2_q[15]
    dram_scbuf_data_r2_d1_34_34 <= ff_flop_bank0_row_1_q[15]
    dram_scbuf_data_r2_d1_35_35 <= ff_flop_bank0_row_0_q[15]
    dram_scbuf_data_r2_d1_36_36 <= ff_flop_bank0_row_3_q[16]
    dram_scbuf_data_r2_d1_37_37 <= ff_flop_bank0_row_2_q[16]
    dram_scbuf_data_r2_d1_38_38 <= ff_flop_bank0_row_1_q[16]
    dram_scbuf_data_r2_d1_39_39 <= ff_flop_bank0_row_0_q[16]
    dram_scbuf_data_r2_d1_40_40 <= ff_flop_bank0_row_3_q[17]
    dram_scbuf_data_r2_d1_41_41 <= ff_flop_bank0_row_2_q[17]
    dram_scbuf_data_r2_d1_42_42 <= ff_flop_bank0_row_1_q[17]
    dram_scbuf_data_r2_d1_43_43 <= ff_flop_bank0_row_0_q[17]
    dram_scbuf_data_r2_d1_44_44 <= ff_flop_bank0_row_3_q[18]
    dram_scbuf_data_r2_d1_45_45 <= ff_flop_bank0_row_2_q[18]
    dram_scbuf_data_r2_d1_46_46 <= ff_flop_bank0_row_1_q[18]
    dram_scbuf_data_r2_d1_47_47 <= ff_flop_bank0_row_0_q[18]
    dram_scbuf_data_r2_d1_48_48 <= ff_flop_bank0_row_3_q[19]
    dram_scbuf_data_r2_d1_49_49 <= ff_flop_bank0_row_2_q[19]
    dram_scbuf_data_r2_d1_50_50 <= ff_flop_bank0_row_1_q[19]
    dram_scbuf_data_r2_d1_51_51 <= ff_flop_bank0_row_0_q[19]
    dram_scbuf_data_r2_d1_52_52 <= ff_flop_bank0_row_3_q[20]
    dram_scbuf_data_r2_d1_53_53 <= ff_flop_bank0_row_2_q[20]
    dram_scbuf_data_r2_d1_54_54 <= ff_flop_bank0_row_1_q[20]
    dram_scbuf_data_r2_d1_55_55 <= ff_flop_bank0_row_0_q[20]
    dram_scbuf_data_r2_d1_56_56 <= ff_flop_bank0_row_3_q[21]
    dram_scbuf_data_r2_d1_57_57 <= ff_flop_bank0_row_2_q[21]
    dram_scbuf_data_r2_d1_58_58 <= ff_flop_bank0_row_1_q[21]
    dram_scbuf_data_r2_d1_59_59 <= ff_flop_bank0_row_0_q[21]
    dram_scbuf_data_r2_d1_60_60 <= ff_flop_bank0_row_3_q[22]
    dram_scbuf_data_r2_d1_61_61 <= ff_flop_bank0_row_2_q[22]
    dram_scbuf_data_r2_d1_62_62 <= ff_flop_bank0_row_1_q[22]
    dram_scbuf_data_r2_d1_63_63 <= ff_flop_bank0_row_0_q[22]
    dram_scbuf_data_r2_d1_64_64 <= ff_flop_bank0_row_3_q[23]
    dram_scbuf_data_r2_d1_65_65 <= ff_flop_bank0_row_2_q[23]
    dram_scbuf_data_r2_d1_66_66 <= ff_flop_bank0_row_1_q[23]
    dram_scbuf_data_r2_d1_67_67 <= ff_flop_bank0_row_0_q[23]
    dram_scbuf_data_r2_d1_68_68 <= ff_flop_bank0_row_3_q[24]
    dram_scbuf_data_r2_d1_69_69 <= ff_flop_bank0_row_2_q[24]
    dram_scbuf_data_r2_d1_70_70 <= ff_flop_bank0_row_1_q[24]
    dram_scbuf_data_r2_d1_71_71 <= ff_flop_bank0_row_0_q[24]
    dram_scbuf_data_r2_d1_72_72 <= ff_flop_bank0_row_3_q[25]
    dram_scbuf_data_r2_d1_73_73 <= ff_flop_bank0_row_2_q[25]
    dram_scbuf_data_r2_d1_74_74 <= ff_flop_bank0_row_1_q[25]
    dram_scbuf_data_r2_d1_75_75 <= ff_flop_bank0_row_0_q[25]
    dram_scbuf_data_r2_d1_76_76 <= ff_flop_bank0_row_3_q[26]
    dram_scbuf_data_r2_d1_77_77 <= ff_flop_bank0_row_2_q[26]
    dram_scbuf_data_r2_d1_78_78 <= ff_flop_bank0_row_1_q[26]
    dram_scbuf_data_r2_d1_79_79 <= ff_flop_bank0_row_0_q[26]
    dram_scbuf_data_r2_d1_80_80 <= ff_flop_bank0_row_3_q[27]
    dram_scbuf_data_r2_d1_81_81 <= ff_flop_bank0_row_2_q[27]
    dram_scbuf_data_r2_d1_82_82 <= ff_flop_bank0_row_1_q[27]
    dram_scbuf_data_r2_d1_83_83 <= ff_flop_bank0_row_0_q[27]
    dram_scbuf_data_r2_d1_84_84 <= ff_flop_bank0_row_3_q[28]
    dram_scbuf_data_r2_d1_85_85 <= ff_flop_bank0_row_2_q[28]
    dram_scbuf_data_r2_d1_86_86 <= ff_flop_bank0_row_1_q[28]
    dram_scbuf_data_r2_d1_87_87 <= ff_flop_bank0_row_0_q[28]
    dram_scbuf_data_r2_d1_88_88 <= ff_flop_bank0_row_3_q[29]
    dram_scbuf_data_r2_d1_89_89 <= ff_flop_bank0_row_2_q[29]
    dram_scbuf_data_r2_d1_90_90 <= ff_flop_bank0_row_1_q[29]
    dram_scbuf_data_r2_d1_91_91 <= ff_flop_bank0_row_0_q[29]
    dram_scbuf_data_r2_d1_92_92 <= ff_flop_bank0_row_3_q[30]
    dram_scbuf_data_r2_d1_93_93 <= ff_flop_bank0_row_2_q[30]
    dram_scbuf_data_r2_d1_94_94 <= ff_flop_bank0_row_1_q[30]
    dram_scbuf_data_r2_d1_95_95 <= ff_flop_bank0_row_0_q[30]
    dram_scbuf_data_r2_d1_96_96 <= ff_flop_bank0_row_3_q[31]
    dram_scbuf_data_r2_d1_97_97 <= ff_flop_bank0_row_2_q[31]
    dram_scbuf_data_r2_d1_98_98 <= ff_flop_bank0_row_1_q[31]
    dram_scbuf_data_r2_d1_99_99 <= ff_flop_bank0_row_0_q[31]
    dram_scbuf_data_r2_d1_100_100 <= ff_flop_bank0_row_3_q[32]
    dram_scbuf_data_r2_d1_101_101 <= ff_flop_bank0_row_2_q[32]
    dram_scbuf_data_r2_d1_102_102 <= ff_flop_bank0_row_1_q[32]
    dram_scbuf_data_r2_d1_103_103 <= ff_flop_bank0_row_0_q[32]
    dram_scbuf_data_r2_d1_104_104 <= ff_flop_bank0_row_3_q[33]
    dram_scbuf_data_r2_d1_105_105 <= ff_flop_bank0_row_2_q[33]
    dram_scbuf_data_r2_d1_106_106 <= ff_flop_bank0_row_1_q[33]
    dram_scbuf_data_r2_d1_107_107 <= ff_flop_bank0_row_0_q[33]
    dram_scbuf_data_r2_d1_108_108 <= ff_flop_bank0_row_3_q[34]
    dram_scbuf_data_r2_d1_109_109 <= ff_flop_bank0_row_2_q[34]
    dram_scbuf_data_r2_d1_110_110 <= ff_flop_bank0_row_1_q[34]
    dram_scbuf_data_r2_d1_111_111 <= ff_flop_bank0_row_0_q[34]
    dram_scbuf_data_r2_d1_112_112 <= ff_flop_bank0_row_3_q[35]
    dram_scbuf_data_r2_d1_113_113 <= ff_flop_bank0_row_2_q[35]
    dram_scbuf_data_r2_d1_114_114 <= ff_flop_bank0_row_1_q[35]
    dram_scbuf_data_r2_d1_115_115 <= ff_flop_bank0_row_0_q[35]
    dram_scbuf_data_r2_d1_116_116 <= ff_flop_bank0_row_3_q[36]
    dram_scbuf_data_r2_d1_117_117 <= ff_flop_bank0_row_2_q[36]
    dram_scbuf_data_r2_d1_118_118 <= ff_flop_bank0_row_1_q[36]
    dram_scbuf_data_r2_d1_119_119 <= ff_flop_bank0_row_0_q[36]
    dram_scbuf_data_r2_d1_120_120 <= ff_flop_bank0_row_3_q[37]
    dram_scbuf_data_r2_d1_121_121 <= ff_flop_bank0_row_2_q[37]
    dram_scbuf_data_r2_d1_122_122 <= ff_flop_bank0_row_1_q[37]
    dram_scbuf_data_r2_d1_123_123 <= ff_flop_bank0_row_0_q[37]
    dram_scbuf_data_r2_d1_124_124 <= ff_flop_bank0_row_3_q[38]
    dram_scbuf_data_r2_d1_125_125 <= ff_flop_bank0_row_2_q[38]
    dram_scbuf_data_r2_d1_126_126 <= ff_flop_bank0_row_1_q[38]
    dram_scbuf_data_r2_d1_127_127 <= ff_flop_bank0_row_0_q[38]
    dram_scbuf_data_r2_d1 <= cat(
      dram_scbuf_data_r2_d1_127_127, dram_scbuf_data_r2_d1_126_126, dram_scbuf_data_r2_d1_125_125,
      dram_scbuf_data_r2_d1_124_124, dram_scbuf_data_r2_d1_123_123, dram_scbuf_data_r2_d1_122_122,
      dram_scbuf_data_r2_d1_121_121, dram_scbuf_data_r2_d1_120_120, dram_scbuf_data_r2_d1_119_119,
      dram_scbuf_data_r2_d1_118_118, dram_scbuf_data_r2_d1_117_117, dram_scbuf_data_r2_d1_116_116,
      dram_scbuf_data_r2_d1_115_115, dram_scbuf_data_r2_d1_114_114, dram_scbuf_data_r2_d1_113_113,
      dram_scbuf_data_r2_d1_112_112, dram_scbuf_data_r2_d1_111_111, dram_scbuf_data_r2_d1_110_110,
      dram_scbuf_data_r2_d1_109_109, dram_scbuf_data_r2_d1_108_108, dram_scbuf_data_r2_d1_107_107,
      dram_scbuf_data_r2_d1_106_106, dram_scbuf_data_r2_d1_105_105, dram_scbuf_data_r2_d1_104_104,
      dram_scbuf_data_r2_d1_103_103, dram_scbuf_data_r2_d1_102_102, dram_scbuf_data_r2_d1_101_101,
      dram_scbuf_data_r2_d1_100_100, dram_scbuf_data_r2_d1_99_99, dram_scbuf_data_r2_d1_98_98,
      dram_scbuf_data_r2_d1_97_97, dram_scbuf_data_r2_d1_96_96, dram_scbuf_data_r2_d1_95_95,
      dram_scbuf_data_r2_d1_94_94, dram_scbuf_data_r2_d1_93_93, dram_scbuf_data_r2_d1_92_92,
      dram_scbuf_data_r2_d1_91_91, dram_scbuf_data_r2_d1_90_90, dram_scbuf_data_r2_d1_89_89,
      dram_scbuf_data_r2_d1_88_88, dram_scbuf_data_r2_d1_87_87, dram_scbuf_data_r2_d1_86_86,
      dram_scbuf_data_r2_d1_85_85, dram_scbuf_data_r2_d1_84_84, dram_scbuf_data_r2_d1_83_83,
      dram_scbuf_data_r2_d1_82_82, dram_scbuf_data_r2_d1_81_81, dram_scbuf_data_r2_d1_80_80,
      dram_scbuf_data_r2_d1_79_79, dram_scbuf_data_r2_d1_78_78, dram_scbuf_data_r2_d1_77_77,
      dram_scbuf_data_r2_d1_76_76, dram_scbuf_data_r2_d1_75_75, dram_scbuf_data_r2_d1_74_74,
      dram_scbuf_data_r2_d1_73_73, dram_scbuf_data_r2_d1_72_72, dram_scbuf_data_r2_d1_71_71,
      dram_scbuf_data_r2_d1_70_70, dram_scbuf_data_r2_d1_69_69, dram_scbuf_data_r2_d1_68_68,
      dram_scbuf_data_r2_d1_67_67, dram_scbuf_data_r2_d1_66_66, dram_scbuf_data_r2_d1_65_65,
      dram_scbuf_data_r2_d1_64_64, dram_scbuf_data_r2_d1_63_63, dram_scbuf_data_r2_d1_62_62,
      dram_scbuf_data_r2_d1_61_61, dram_scbuf_data_r2_d1_60_60, dram_scbuf_data_r2_d1_59_59,
      dram_scbuf_data_r2_d1_58_58, dram_scbuf_data_r2_d1_57_57, dram_scbuf_data_r2_d1_56_56,
      dram_scbuf_data_r2_d1_55_55, dram_scbuf_data_r2_d1_54_54, dram_scbuf_data_r2_d1_53_53,
      dram_scbuf_data_r2_d1_52_52, dram_scbuf_data_r2_d1_51_51, dram_scbuf_data_r2_d1_50_50,
      dram_scbuf_data_r2_d1_49_49, dram_scbuf_data_r2_d1_48_48, dram_scbuf_data_r2_d1_47_47,
      dram_scbuf_data_r2_d1_46_46, dram_scbuf_data_r2_d1_45_45, dram_scbuf_data_r2_d1_44_44,
      dram_scbuf_data_r2_d1_43_43, dram_scbuf_data_r2_d1_42_42, dram_scbuf_data_r2_d1_41_41,
      dram_scbuf_data_r2_d1_40_40, dram_scbuf_data_r2_d1_39_39, dram_scbuf_data_r2_d1_38_38,
      dram_scbuf_data_r2_d1_37_37, dram_scbuf_data_r2_d1_36_36, dram_scbuf_data_r2_d1_35_35,
      dram_scbuf_data_r2_d1_34_34, dram_scbuf_data_r2_d1_33_33, dram_scbuf_data_r2_d1_32_32,
      dram_scbuf_data_r2_d1_31_31, dram_scbuf_data_r2_d1_30_30, dram_scbuf_data_r2_d1_29_29,
      dram_scbuf_data_r2_d1_28_28, dram_scbuf_data_r2_d1_27_27, dram_scbuf_data_r2_d1_26_26,
      dram_scbuf_data_r2_d1_25_25, dram_scbuf_data_r2_d1_24_24, dram_scbuf_data_r2_d1_23_23,
      dram_scbuf_data_r2_d1_22_22, dram_scbuf_data_r2_d1_21_21, dram_scbuf_data_r2_d1_20_20,
      dram_scbuf_data_r2_d1_19_19, dram_scbuf_data_r2_d1_18_18, dram_scbuf_data_r2_d1_17_17,
      dram_scbuf_data_r2_d1_16_16, dram_scbuf_data_r2_d1_15_15, dram_scbuf_data_r2_d1_14_14,
      dram_scbuf_data_r2_d1_13_13, dram_scbuf_data_r2_d1_12_12, dram_scbuf_data_r2_d1_11_11,
      dram_scbuf_data_r2_d1_10_10, dram_scbuf_data_r2_d1_9_9, dram_scbuf_data_r2_d1_8_8,
      dram_scbuf_data_r2_d1_7_7, dram_scbuf_data_r2_d1_6_6, dram_scbuf_data_r2_d1_5_5,
      dram_scbuf_data_r2_d1_4_4, dram_scbuf_data_r2_d1_3_3, dram_scbuf_data_r2_d1_2_2,
      dram_scbuf_data_r2_d1_1_1, dram_scbuf_data_r2_d1_0_0
    )
    scbuf_dram_wr_data_r5_d1_0_0 <= ff_bank0_row_5_q[2]
    scbuf_dram_wr_data_r5_d1_1_1 <= ff_bank0_row_4_q[0]
    scbuf_dram_wr_data_r5_d1_2_2 <= ff_bank0_row_5_q[3]
    scbuf_dram_wr_data_r5_d1_3_3 <= ff_bank0_row_4_q[1]
    scbuf_dram_wr_data_r5_d1_4_4 <= ff_bank0_row_5_q[4]
    scbuf_dram_wr_data_r5_d1_5_5 <= ff_bank0_row_4_q[2]
    scbuf_dram_wr_data_r5_d1_6_6 <= ff_bank0_row_5_q[5]
    scbuf_dram_wr_data_r5_d1_7_7 <= ff_bank0_row_4_q[3]
    scbuf_dram_wr_data_r5_d1_8_8 <= ff_bank0_row_5_q[6]
    scbuf_dram_wr_data_r5_d1_9_9 <= ff_bank0_row_4_q[4]
    scbuf_dram_wr_data_r5_d1_10_10 <= ff_bank0_row_5_q[7]
    scbuf_dram_wr_data_r5_d1_11_11 <= ff_bank0_row_4_q[5]
    scbuf_dram_wr_data_r5_d1_12_12 <= ff_bank0_row_5_q[8]
    scbuf_dram_wr_data_r5_d1_13_13 <= ff_bank0_row_4_q[6]
    scbuf_dram_wr_data_r5_d1_14_14 <= ff_bank0_row_5_q[9]
    scbuf_dram_wr_data_r5_d1_15_15 <= ff_bank0_row_4_q[7]
    scbuf_dram_wr_data_r5_d1_16_16 <= ff_bank0_row_5_q[10]
    scbuf_dram_wr_data_r5_d1_17_17 <= ff_bank0_row_4_q[8]
    scbuf_dram_wr_data_r5_d1_18_18 <= ff_bank0_row_5_q[11]
    scbuf_dram_wr_data_r5_d1_19_19 <= ff_bank0_row_4_q[9]
    scbuf_dram_wr_data_r5_d1_20_20 <= ff_bank0_row_5_q[12]
    scbuf_dram_wr_data_r5_d1_21_21 <= ff_bank0_row_4_q[10]
    scbuf_dram_wr_data_r5_d1_22_22 <= ff_bank0_row_5_q[13]
    scbuf_dram_wr_data_r5_d1_23_23 <= ff_bank0_row_4_q[11]
    scbuf_dram_wr_data_r5_d1_24_24 <= ff_bank0_row_5_q[14]
    scbuf_dram_wr_data_r5_d1_25_25 <= ff_bank0_row_4_q[12]
    scbuf_dram_wr_data_r5_d1_26_26 <= ff_bank0_row_5_q[15]
    scbuf_dram_wr_data_r5_d1_27_27 <= ff_bank0_row_4_q[13]
    scbuf_dram_wr_data_r5_d1_28_28 <= ff_bank0_row_5_q[16]
    scbuf_dram_wr_data_r5_d1_29_29 <= ff_bank0_row_4_q[14]
    scbuf_dram_wr_data_r5_d1_30_30 <= ff_bank0_row_5_q[17]
    scbuf_dram_wr_data_r5_d1_31_31 <= ff_bank0_row_4_q[15]
    scbuf_dram_wr_data_r5_d1_32_32 <= ff_bank0_row_5_q[18]
    scbuf_dram_wr_data_r5_d1_33_33 <= ff_bank0_row_4_q[16]
    scbuf_dram_wr_data_r5_d1_34_34 <= ff_bank0_row_5_q[19]
    scbuf_dram_wr_data_r5_d1_35_35 <= ff_bank0_row_4_q[17]
    scbuf_dram_wr_data_r5_d1_36_36 <= ff_bank0_row_5_q[20]
    scbuf_dram_wr_data_r5_d1_37_37 <= ff_bank0_row_4_q[18]
    scbuf_dram_wr_data_r5_d1_38_38 <= ff_bank0_row_5_q[21]
    scbuf_dram_wr_data_r5_d1_39_39 <= ff_bank0_row_4_q[19]
    scbuf_dram_wr_data_r5_d1_40_40 <= ff_bank0_row_5_q[22]
    scbuf_dram_wr_data_r5_d1_41_41 <= ff_bank0_row_4_q[20]
    scbuf_dram_wr_data_r5_d1_42_42 <= ff_bank0_row_5_q[23]
    scbuf_dram_wr_data_r5_d1_43_43 <= ff_bank0_row_4_q[21]
    scbuf_dram_wr_data_r5_d1_44_44 <= ff_bank0_row_5_q[24]
    scbuf_dram_wr_data_r5_d1_45_45 <= ff_bank0_row_4_q[22]
    scbuf_dram_wr_data_r5_d1_46_46 <= ff_bank0_row_5_q[25]
    scbuf_dram_wr_data_r5_d1_47_47 <= ff_bank0_row_4_q[23]
    scbuf_dram_wr_data_r5_d1_48_48 <= ff_bank0_row_5_q[26]
    scbuf_dram_wr_data_r5_d1_49_49 <= ff_bank0_row_4_q[24]
    scbuf_dram_wr_data_r5_d1_50_50 <= ff_bank0_row_5_q[27]
    scbuf_dram_wr_data_r5_d1_51_51 <= ff_bank0_row_4_q[25]
    scbuf_dram_wr_data_r5_d1_52_52 <= ff_bank0_row_5_q[28]
    scbuf_dram_wr_data_r5_d1_53_53 <= ff_bank0_row_4_q[26]
    scbuf_dram_wr_data_r5_d1_54_54 <= ff_bank0_row_5_q[29]
    scbuf_dram_wr_data_r5_d1_55_55 <= ff_bank0_row_4_q[27]
    scbuf_dram_wr_data_r5_d1_56_56 <= ff_bank0_row_5_q[30]
    scbuf_dram_wr_data_r5_d1_57_57 <= ff_bank0_row_4_q[28]
    scbuf_dram_wr_data_r5_d1_58_58 <= ff_bank0_row_5_q[31]
    scbuf_dram_wr_data_r5_d1_59_59 <= ff_bank0_row_4_q[29]
    scbuf_dram_wr_data_r5_d1_60_60 <= ff_bank0_row_5_q[32]
    scbuf_dram_wr_data_r5_d1_61_61 <= ff_bank0_row_4_q[30]
    scbuf_dram_wr_data_r5_d1_62_62 <= ff_bank0_row_5_q[33]
    scbuf_dram_wr_data_r5_d1_63_63 <= ff_bank0_row_4_q[31]
    scbuf_dram_wr_data_r5_d1 <= cat(
      scbuf_dram_wr_data_r5_d1_63_63, scbuf_dram_wr_data_r5_d1_62_62, scbuf_dram_wr_data_r5_d1_61_61,
      scbuf_dram_wr_data_r5_d1_60_60, scbuf_dram_wr_data_r5_d1_59_59, scbuf_dram_wr_data_r5_d1_58_58,
      scbuf_dram_wr_data_r5_d1_57_57, scbuf_dram_wr_data_r5_d1_56_56, scbuf_dram_wr_data_r5_d1_55_55,
      scbuf_dram_wr_data_r5_d1_54_54, scbuf_dram_wr_data_r5_d1_53_53, scbuf_dram_wr_data_r5_d1_52_52,
      scbuf_dram_wr_data_r5_d1_51_51, scbuf_dram_wr_data_r5_d1_50_50, scbuf_dram_wr_data_r5_d1_49_49,
      scbuf_dram_wr_data_r5_d1_48_48, scbuf_dram_wr_data_r5_d1_47_47, scbuf_dram_wr_data_r5_d1_46_46,
      scbuf_dram_wr_data_r5_d1_45_45, scbuf_dram_wr_data_r5_d1_44_44, scbuf_dram_wr_data_r5_d1_43_43,
      scbuf_dram_wr_data_r5_d1_42_42, scbuf_dram_wr_data_r5_d1_41_41, scbuf_dram_wr_data_r5_d1_40_40,
      scbuf_dram_wr_data_r5_d1_39_39, scbuf_dram_wr_data_r5_d1_38_38, scbuf_dram_wr_data_r5_d1_37_37,
      scbuf_dram_wr_data_r5_d1_36_36, scbuf_dram_wr_data_r5_d1_35_35, scbuf_dram_wr_data_r5_d1_34_34,
      scbuf_dram_wr_data_r5_d1_33_33, scbuf_dram_wr_data_r5_d1_32_32, scbuf_dram_wr_data_r5_d1_31_31,
      scbuf_dram_wr_data_r5_d1_30_30, scbuf_dram_wr_data_r5_d1_29_29, scbuf_dram_wr_data_r5_d1_28_28,
      scbuf_dram_wr_data_r5_d1_27_27, scbuf_dram_wr_data_r5_d1_26_26, scbuf_dram_wr_data_r5_d1_25_25,
      scbuf_dram_wr_data_r5_d1_24_24, scbuf_dram_wr_data_r5_d1_23_23, scbuf_dram_wr_data_r5_d1_22_22,
      scbuf_dram_wr_data_r5_d1_21_21, scbuf_dram_wr_data_r5_d1_20_20, scbuf_dram_wr_data_r5_d1_19_19,
      scbuf_dram_wr_data_r5_d1_18_18, scbuf_dram_wr_data_r5_d1_17_17, scbuf_dram_wr_data_r5_d1_16_16,
      scbuf_dram_wr_data_r5_d1_15_15, scbuf_dram_wr_data_r5_d1_14_14, scbuf_dram_wr_data_r5_d1_13_13,
      scbuf_dram_wr_data_r5_d1_12_12, scbuf_dram_wr_data_r5_d1_11_11, scbuf_dram_wr_data_r5_d1_10_10,
      scbuf_dram_wr_data_r5_d1_9_9, scbuf_dram_wr_data_r5_d1_8_8, scbuf_dram_wr_data_r5_d1_7_7,
      scbuf_dram_wr_data_r5_d1_6_6, scbuf_dram_wr_data_r5_d1_5_5, scbuf_dram_wr_data_r5_d1_4_4,
      scbuf_dram_wr_data_r5_d1_3_3, scbuf_dram_wr_data_r5_d1_2_2, scbuf_dram_wr_data_r5_d1_1_1,
      scbuf_dram_wr_data_r5_d1_0_0
    )
    so <= lit(0, width: 1)
  end
end
