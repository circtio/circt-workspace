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
# // *!****************************************************************
# // *! FILENAME    : tri_128x34_4w_1r1w.v
# // *! DESCRIPTION : 128 entry x 34 bit x 4 way array,
# // *!               1 read & 1 write port
# // *!
# // *!****************************************************************

# dev/verilog/trilib/tri_128x34_4w_1r1w.v:40 (fixed configuration)
class Tri128x344w1r1w < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_128x34_4w_1r1w"
  end

  input :gnd
  input :vdd
  input :vcs
  input :clk
  input :rst
  input :rd_act
  input :wr_act
  input :sg_0
  input :abst_sl_thold_0
  input :ary_nsl_thold_0
  input :time_sl_thold_0
  input :repr_sl_thold_0
  input :func_sl_thold_0_b
  input :func_force
  input :clkoff_dc_b
  input :ccflush_dc
  input :scan_dis_dc_b
  input :scan_diag_dc
  input :d_mode_dc
  input :mpw1_dc_b, width: 5
  input :mpw2_dc_b
  input :delay_lclkr_dc, width: 5
  input :wr_abst_act
  input :rd0_abst_act
  input :abist_di, width: 4
  input :abist_bw_odd
  input :abist_bw_even
  input :abist_wr_adr, width: 7
  input :abist_rd0_adr, width: 7
  input :tc_lbist_ary_wrt_thru_dc
  input :abist_ena_1
  input :abist_g8t_rd0_comp_ena
  input :abist_raw_dc_b
  input :obs0_abist_cmp, width: 4
  input :abst_scan_in, width: 2
  input :time_scan_in
  input :repr_scan_in
  input :func_scan_in
  output :abst_scan_out, width: 2
  output :time_scan_out
  output :repr_scan_out
  output :func_scan_out
  input :lcb_bolt_sl_thold_0
  input :pc_bo_enable_2
  input :pc_bo_reset
  input :pc_bo_unload
  input :pc_bo_repair
  input :pc_bo_shdata
  input :pc_bo_select, width: 2
  output :bo_pc_failout, width: 2
  output :bo_pc_diagloop, width: 2
  input :tri_lcb_mpw1_dc_b
  input :tri_lcb_mpw2_dc_b
  input :tri_lcb_delay_lclkr_dc
  input :tri_lcb_clkoff_dc_b
  input :tri_lcb_act_dis_dc
  input :wr_way, width: 4
  input :wr_addr, width: 7
  input :data_in, width: 136
  input :rd_addr, width: 7
  output :data_out, width: 136

  wire :ramb_data_in, width: 144
  wire :ramb_data_out, width: 144
  wire :ramb_rd_addr, width: 9
  wire :ramb_wr_addr, width: 9
  wire :rd_act_l2
  wire :data_out_d, width: 136
  wire :data_out_l2, width: 136
  wire :tidn
  wire :unused
  wire :dob, width: 32
  wire :dopb, width: 4
  wire :func_sov, width: 137
  wire :genblk1_aw_0_ax_0_arr_DOA, width: 32
  wire :genblk1_aw_0_ax_0_arr_DOPA, width: 4
  wire :genblk1_aw_0_ax_0_arr_DIA, width: 32
  wire :genblk1_aw_0_ax_0_arr_DIB, width: 32
  wire :genblk1_aw_0_ax_0_arr_DIPA, width: 4
  wire :genblk1_aw_0_ax_0_arr_DIPB, width: 4
  wire :genblk1_aw_0_ax_0_arr_WEB
  wire :genblk1_aw_1_ax_0_arr_DOA, width: 32
  wire :genblk1_aw_1_ax_0_arr_DOPA, width: 4
  wire :genblk1_aw_1_ax_0_arr_DIA, width: 32
  wire :genblk1_aw_1_ax_0_arr_DIB, width: 32
  wire :genblk1_aw_1_ax_0_arr_DIPA, width: 4
  wire :genblk1_aw_1_ax_0_arr_DIPB, width: 4
  wire :genblk1_aw_1_ax_0_arr_WEB
  wire :genblk1_aw_2_ax_0_arr_DOA, width: 32
  wire :genblk1_aw_2_ax_0_arr_DOPA, width: 4
  wire :genblk1_aw_2_ax_0_arr_DIA, width: 32
  wire :genblk1_aw_2_ax_0_arr_DIB, width: 32
  wire :genblk1_aw_2_ax_0_arr_DIPA, width: 4
  wire :genblk1_aw_2_ax_0_arr_DIPB, width: 4
  wire :genblk1_aw_2_ax_0_arr_WEB
  wire :genblk1_aw_3_ax_0_arr_DOA, width: 32
  wire :genblk1_aw_3_ax_0_arr_DOPA, width: 4
  wire :genblk1_aw_3_ax_0_arr_DIA, width: 32
  wire :genblk1_aw_3_ax_0_arr_DIB, width: 32
  wire :genblk1_aw_3_ax_0_arr_DIPA, width: 4
  wire :genblk1_aw_3_ax_0_arr_DIPB, width: 4
  wire :genblk1_aw_3_ax_0_arr_WEB
  wire :rd_act_latch_act
  wire :rd_act_latch_delay_lclkr
  wire :rd_act_latch_mpw1_b
  wire :rd_act_latch_scin
  wire :rd_act_latch_scout
  wire :data_out_latch_delay_lclkr
  wire :data_out_latch_mpw1_b
  wire :data_out_latch_scin, width: 136
  wire :data_out_latch_scout, width: 136
  wire :ramb_data_in_2_2
  wire :ramb_data_in_3_3
  wire :ramb_data_in_4_4
  wire :ramb_data_in_5_5
  wire :ramb_data_in_6_6
  wire :ramb_data_in_7_7
  wire :ramb_data_in_8_8
  wire :ramb_data_in_9_9
  wire :ramb_data_in_10_10
  wire :ramb_data_in_11_11
  wire :ramb_data_in_12_12
  wire :ramb_data_in_13_13
  wire :ramb_data_in_14_14
  wire :ramb_data_in_15_15
  wire :ramb_data_in_16_16
  wire :ramb_data_in_17_17
  wire :ramb_data_in_18_18
  wire :ramb_data_in_19_19
  wire :ramb_data_in_20_20
  wire :ramb_data_in_21_21
  wire :ramb_data_in_22_22
  wire :ramb_data_in_23_23
  wire :ramb_data_in_24_24
  wire :ramb_data_in_25_25
  wire :ramb_data_in_26_26
  wire :ramb_data_in_27_27
  wire :ramb_data_in_28_28
  wire :ramb_data_in_29_29
  wire :ramb_data_in_30_30
  wire :ramb_data_in_31_31
  wire :ramb_data_in_32_32
  wire :ramb_data_in_33_33
  wire :ramb_data_in_34_34
  wire :ramb_data_in_35_35
  wire :ramb_data_in_38_38
  wire :ramb_data_in_39_39
  wire :ramb_data_in_40_40
  wire :ramb_data_in_41_41
  wire :ramb_data_in_42_42
  wire :ramb_data_in_43_43
  wire :ramb_data_in_44_44
  wire :ramb_data_in_45_45
  wire :ramb_data_in_46_46
  wire :ramb_data_in_47_47
  wire :ramb_data_in_48_48
  wire :ramb_data_in_49_49
  wire :ramb_data_in_50_50
  wire :ramb_data_in_51_51
  wire :ramb_data_in_52_52
  wire :ramb_data_in_53_53
  wire :ramb_data_in_54_54
  wire :ramb_data_in_55_55
  wire :ramb_data_in_56_56
  wire :ramb_data_in_57_57
  wire :ramb_data_in_58_58
  wire :ramb_data_in_59_59
  wire :ramb_data_in_60_60
  wire :ramb_data_in_61_61
  wire :ramb_data_in_62_62
  wire :ramb_data_in_63_63
  wire :ramb_data_in_64_64
  wire :ramb_data_in_65_65
  wire :ramb_data_in_66_66
  wire :ramb_data_in_67_67
  wire :ramb_data_in_68_68
  wire :ramb_data_in_69_69
  wire :ramb_data_in_70_70
  wire :ramb_data_in_71_71
  wire :ramb_data_in_74_74
  wire :ramb_data_in_75_75
  wire :ramb_data_in_76_76
  wire :ramb_data_in_77_77
  wire :ramb_data_in_78_78
  wire :ramb_data_in_79_79
  wire :ramb_data_in_80_80
  wire :ramb_data_in_81_81
  wire :ramb_data_in_82_82
  wire :ramb_data_in_83_83
  wire :ramb_data_in_84_84
  wire :ramb_data_in_85_85
  wire :ramb_data_in_86_86
  wire :ramb_data_in_87_87
  wire :ramb_data_in_88_88
  wire :ramb_data_in_89_89
  wire :ramb_data_in_90_90
  wire :ramb_data_in_91_91
  wire :ramb_data_in_92_92
  wire :ramb_data_in_93_93
  wire :ramb_data_in_94_94
  wire :ramb_data_in_95_95
  wire :ramb_data_in_96_96
  wire :ramb_data_in_97_97
  wire :ramb_data_in_98_98
  wire :ramb_data_in_99_99
  wire :ramb_data_in_100_100
  wire :ramb_data_in_101_101
  wire :ramb_data_in_102_102
  wire :ramb_data_in_103_103
  wire :ramb_data_in_104_104
  wire :ramb_data_in_105_105
  wire :ramb_data_in_106_106
  wire :ramb_data_in_107_107
  wire :ramb_data_in_110_110
  wire :ramb_data_in_111_111
  wire :ramb_data_in_112_112
  wire :ramb_data_in_113_113
  wire :ramb_data_in_114_114
  wire :ramb_data_in_115_115
  wire :ramb_data_in_116_116
  wire :ramb_data_in_117_117
  wire :ramb_data_in_118_118
  wire :ramb_data_in_119_119
  wire :ramb_data_in_120_120
  wire :ramb_data_in_121_121
  wire :ramb_data_in_122_122
  wire :ramb_data_in_123_123
  wire :ramb_data_in_124_124
  wire :ramb_data_in_125_125
  wire :ramb_data_in_126_126
  wire :ramb_data_in_127_127
  wire :ramb_data_in_128_128
  wire :ramb_data_in_129_129
  wire :ramb_data_in_130_130
  wire :ramb_data_in_131_131
  wire :ramb_data_in_132_132
  wire :ramb_data_in_133_133
  wire :ramb_data_in_134_134
  wire :ramb_data_in_135_135
  wire :ramb_data_in_136_136
  wire :ramb_data_in_137_137
  wire :ramb_data_in_138_138
  wire :ramb_data_in_139_139
  wire :ramb_data_in_140_140
  wire :ramb_data_in_141_141
  wire :ramb_data_in_142_142
  wire :ramb_data_in_143_143
  wire :data_out_d_33_0, width: 34
  wire :data_out_d_67_34, width: 34
  wire :data_out_d_101_68, width: 34
  wire :data_out_d_135_102, width: 34

  instance :genblk1_aw_0_ax_0_arr, Ramb16S36S36
  port [:genblk1_aw_0_ax_0_arr, :DOA] => :genblk1_aw_0_ax_0_arr_DOA
  port [:genblk1_aw_0_ax_0_arr, :DOPA] => :genblk1_aw_0_ax_0_arr_DOPA
  port :ramb_rd_addr => [:genblk1_aw_0_ax_0_arr, :ADDRA]
  port :ramb_wr_addr => [:genblk1_aw_0_ax_0_arr, :ADDRB]
  port :clk => [:genblk1_aw_0_ax_0_arr, :CLKA]
  port :clk => [:genblk1_aw_0_ax_0_arr, :CLKB]
  port :genblk1_aw_0_ax_0_arr_DIA => [:genblk1_aw_0_ax_0_arr, :DIA]
  port :genblk1_aw_0_ax_0_arr_DIB => [:genblk1_aw_0_ax_0_arr, :DIB]
  port :genblk1_aw_0_ax_0_arr_DIPA => [:genblk1_aw_0_ax_0_arr, :DIPA]
  port :genblk1_aw_0_ax_0_arr_DIPB => [:genblk1_aw_0_ax_0_arr, :DIPB]
  port :rd_act => [:genblk1_aw_0_ax_0_arr, :ENA]
  port :wr_act => [:genblk1_aw_0_ax_0_arr, :ENB]
  port :rst => [:genblk1_aw_0_ax_0_arr, :SSRA]
  port :rst => [:genblk1_aw_0_ax_0_arr, :SSRB]
  port :tidn => [:genblk1_aw_0_ax_0_arr, :WEA]
  port :genblk1_aw_0_ax_0_arr_WEB => [:genblk1_aw_0_ax_0_arr, :WEB]

  instance :genblk1_aw_1_ax_0_arr, Ramb16S36S36
  port [:genblk1_aw_1_ax_0_arr, :DOA] => :genblk1_aw_1_ax_0_arr_DOA
  port [:genblk1_aw_1_ax_0_arr, :DOPA] => :genblk1_aw_1_ax_0_arr_DOPA
  port :ramb_rd_addr => [:genblk1_aw_1_ax_0_arr, :ADDRA]
  port :ramb_wr_addr => [:genblk1_aw_1_ax_0_arr, :ADDRB]
  port :clk => [:genblk1_aw_1_ax_0_arr, :CLKA]
  port :clk => [:genblk1_aw_1_ax_0_arr, :CLKB]
  port :genblk1_aw_1_ax_0_arr_DIA => [:genblk1_aw_1_ax_0_arr, :DIA]
  port :genblk1_aw_1_ax_0_arr_DIB => [:genblk1_aw_1_ax_0_arr, :DIB]
  port :genblk1_aw_1_ax_0_arr_DIPA => [:genblk1_aw_1_ax_0_arr, :DIPA]
  port :genblk1_aw_1_ax_0_arr_DIPB => [:genblk1_aw_1_ax_0_arr, :DIPB]
  port :rd_act => [:genblk1_aw_1_ax_0_arr, :ENA]
  port :wr_act => [:genblk1_aw_1_ax_0_arr, :ENB]
  port :rst => [:genblk1_aw_1_ax_0_arr, :SSRA]
  port :rst => [:genblk1_aw_1_ax_0_arr, :SSRB]
  port :tidn => [:genblk1_aw_1_ax_0_arr, :WEA]
  port :genblk1_aw_1_ax_0_arr_WEB => [:genblk1_aw_1_ax_0_arr, :WEB]

  instance :genblk1_aw_2_ax_0_arr, Ramb16S36S36
  port [:genblk1_aw_2_ax_0_arr, :DOA] => :genblk1_aw_2_ax_0_arr_DOA
  port [:genblk1_aw_2_ax_0_arr, :DOPA] => :genblk1_aw_2_ax_0_arr_DOPA
  port :ramb_rd_addr => [:genblk1_aw_2_ax_0_arr, :ADDRA]
  port :ramb_wr_addr => [:genblk1_aw_2_ax_0_arr, :ADDRB]
  port :clk => [:genblk1_aw_2_ax_0_arr, :CLKA]
  port :clk => [:genblk1_aw_2_ax_0_arr, :CLKB]
  port :genblk1_aw_2_ax_0_arr_DIA => [:genblk1_aw_2_ax_0_arr, :DIA]
  port :genblk1_aw_2_ax_0_arr_DIB => [:genblk1_aw_2_ax_0_arr, :DIB]
  port :genblk1_aw_2_ax_0_arr_DIPA => [:genblk1_aw_2_ax_0_arr, :DIPA]
  port :genblk1_aw_2_ax_0_arr_DIPB => [:genblk1_aw_2_ax_0_arr, :DIPB]
  port :rd_act => [:genblk1_aw_2_ax_0_arr, :ENA]
  port :wr_act => [:genblk1_aw_2_ax_0_arr, :ENB]
  port :rst => [:genblk1_aw_2_ax_0_arr, :SSRA]
  port :rst => [:genblk1_aw_2_ax_0_arr, :SSRB]
  port :tidn => [:genblk1_aw_2_ax_0_arr, :WEA]
  port :genblk1_aw_2_ax_0_arr_WEB => [:genblk1_aw_2_ax_0_arr, :WEB]

  instance :genblk1_aw_3_ax_0_arr, Ramb16S36S36
  port [:genblk1_aw_3_ax_0_arr, :DOA] => :genblk1_aw_3_ax_0_arr_DOA
  port [:genblk1_aw_3_ax_0_arr, :DOPA] => :genblk1_aw_3_ax_0_arr_DOPA
  port :ramb_rd_addr => [:genblk1_aw_3_ax_0_arr, :ADDRA]
  port :ramb_wr_addr => [:genblk1_aw_3_ax_0_arr, :ADDRB]
  port :clk => [:genblk1_aw_3_ax_0_arr, :CLKA]
  port :clk => [:genblk1_aw_3_ax_0_arr, :CLKB]
  port :genblk1_aw_3_ax_0_arr_DIA => [:genblk1_aw_3_ax_0_arr, :DIA]
  port :genblk1_aw_3_ax_0_arr_DIB => [:genblk1_aw_3_ax_0_arr, :DIB]
  port :genblk1_aw_3_ax_0_arr_DIPA => [:genblk1_aw_3_ax_0_arr, :DIPA]
  port :genblk1_aw_3_ax_0_arr_DIPB => [:genblk1_aw_3_ax_0_arr, :DIPB]
  port :rd_act => [:genblk1_aw_3_ax_0_arr, :ENA]
  port :wr_act => [:genblk1_aw_3_ax_0_arr, :ENB]
  port :rst => [:genblk1_aw_3_ax_0_arr, :SSRA]
  port :rst => [:genblk1_aw_3_ax_0_arr, :SSRB]
  port :tidn => [:genblk1_aw_3_ax_0_arr, :WEA]
  port :genblk1_aw_3_ax_0_arr_WEB => [:genblk1_aw_3_ax_0_arr, :WEB]

  instance :rd_act_latch, TriRlmlatchP76
  port :vdd => [:rd_act_latch, :vd]
  port :gnd => [:rd_act_latch, :gd]
  port :clk => [:rd_act_latch, :clk]
  port :rst => [:rd_act_latch, :rst]
  port :rd_act_latch_act => [:rd_act_latch, :act]
  port :func_force => [:rd_act_latch, :force_t]
  port :func_sl_thold_0_b => [:rd_act_latch, :thold_b]
  port :d_mode_dc => [:rd_act_latch, :d_mode]
  port :sg_0 => [:rd_act_latch, :sg]
  port :rd_act_latch_delay_lclkr => [:rd_act_latch, :delay_lclkr]
  port :rd_act_latch_mpw1_b => [:rd_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:rd_act_latch, :mpw2_b]
  port :rd_act_latch_scin => [:rd_act_latch, :scin]
  port :rd_act => [:rd_act_latch, :din]
  port [:rd_act_latch, :scout] => :rd_act_latch_scout
  port [:rd_act_latch, :dout] => :rd_act_l2

  instance :data_out_latch, TriRlmregP122
  port :vdd => [:data_out_latch, :vd]
  port :gnd => [:data_out_latch, :gd]
  port :clk => [:data_out_latch, :clk]
  port :rst => [:data_out_latch, :rst]
  port :rd_act_l2 => [:data_out_latch, :act]
  port :func_force => [:data_out_latch, :force_t]
  port :func_sl_thold_0_b => [:data_out_latch, :thold_b]
  port :d_mode_dc => [:data_out_latch, :d_mode]
  port :sg_0 => [:data_out_latch, :sg]
  port :data_out_latch_delay_lclkr => [:data_out_latch, :delay_lclkr]
  port :data_out_latch_mpw1_b => [:data_out_latch, :mpw1_b]
  port :mpw2_dc_b => [:data_out_latch, :mpw2_b]
  port :data_out_latch_scin => [:data_out_latch, :scin]
  port :data_out_d => [:data_out_latch, :din]
  port [:data_out_latch, :scout] => :data_out_latch_scout
  port [:data_out_latch, :dout] => :data_out_l2

  behavior do
    tidn <= lit(0, width: 1)
    data_out <= data_out_l2
    abst_scan_out <= cat(tidn, tidn)
    time_scan_out <= tidn
    repr_scan_out <= tidn
    func_scan_out <= tidn
    bo_pc_failout <= cat(tidn, tidn)
    bo_pc_diagloop <= cat(tidn, tidn)
    _unused_1 = cat(
      sg_0, abst_sl_thold_0, ary_nsl_thold_0, time_sl_thold_0, repr_sl_thold_0, clkoff_dc_b,
      ccflush_dc, scan_dis_dc_b, scan_diag_dc, d_mode_dc, mpw1_dc_b, mpw2_dc_b, delay_lclkr_dc,
      wr_abst_act, rd0_abst_act, abist_di, abist_bw_odd, abist_bw_even, abist_wr_adr, abist_rd0_adr,
      tc_lbist_ary_wrt_thru_dc, abist_ena_1, abist_g8t_rd0_comp_ena, abist_raw_dc_b, obs0_abist_cmp,
      abst_scan_in, time_scan_in, repr_scan_in, func_scan_in, lcb_bolt_sl_thold_0, pc_bo_enable_2,
      pc_bo_reset, pc_bo_unload, pc_bo_repair, pc_bo_shdata, pc_bo_select, tri_lcb_mpw1_dc_b,
      tri_lcb_mpw2_dc_b, tri_lcb_delay_lclkr_dc, tri_lcb_clkoff_dc_b, tri_lcb_act_dis_dc,
      lit(0, width: 1), lit(0, width: 1), func_sov, genblk1_aw_0_ax_0_arr_DOPA[1..0],
      genblk1_aw_1_ax_0_arr_DOPA[1..0], genblk1_aw_2_ax_0_arr_DOPA[1..0],
      genblk1_aw_3_ax_0_arr_DOPA[1..0]
    )
    unused <= reduce_or(_unused_1)
    genblk1_aw_0_ax_0_arr_DIA <= cat(
      ramb_data_in_143_143, ramb_data_in_142_142, ramb_data_in_141_141, ramb_data_in_140_140,
      ramb_data_in_139_139, ramb_data_in_138_138, ramb_data_in_137_137, ramb_data_in_136_136,
      ramb_data_in_135_135, ramb_data_in_134_134, ramb_data_in_133_133, ramb_data_in_132_132,
      ramb_data_in_131_131, ramb_data_in_130_130, ramb_data_in_129_129, ramb_data_in_128_128,
      ramb_data_in_127_127, ramb_data_in_126_126, ramb_data_in_125_125, ramb_data_in_124_124,
      ramb_data_in_123_123, ramb_data_in_122_122, ramb_data_in_121_121, ramb_data_in_120_120,
      ramb_data_in_119_119, ramb_data_in_118_118, ramb_data_in_117_117, ramb_data_in_116_116,
      ramb_data_in_115_115, ramb_data_in_114_114, ramb_data_in_113_113, ramb_data_in_112_112
    )
    genblk1_aw_0_ax_0_arr_DIB <= cat(
      ramb_data_in_143_143, ramb_data_in_142_142, ramb_data_in_141_141, ramb_data_in_140_140,
      ramb_data_in_139_139, ramb_data_in_138_138, ramb_data_in_137_137, ramb_data_in_136_136,
      ramb_data_in_135_135, ramb_data_in_134_134, ramb_data_in_133_133, ramb_data_in_132_132,
      ramb_data_in_131_131, ramb_data_in_130_130, ramb_data_in_129_129, ramb_data_in_128_128,
      ramb_data_in_127_127, ramb_data_in_126_126, ramb_data_in_125_125, ramb_data_in_124_124,
      ramb_data_in_123_123, ramb_data_in_122_122, ramb_data_in_121_121, ramb_data_in_120_120,
      ramb_data_in_119_119, ramb_data_in_118_118, ramb_data_in_117_117, ramb_data_in_116_116,
      ramb_data_in_115_115, ramb_data_in_114_114, ramb_data_in_113_113, ramb_data_in_112_112
    )
    genblk1_aw_0_ax_0_arr_DIPA <= cat(ramb_data_in_111_111, ramb_data_in_110_110, lit(0, width: 1), lit(0, width: 1))
    genblk1_aw_0_ax_0_arr_DIPB <= cat(ramb_data_in_111_111, ramb_data_in_110_110, lit(0, width: 1), lit(0, width: 1))
    genblk1_aw_0_ax_0_arr_WEB <= wr_way[3]
    genblk1_aw_1_ax_0_arr_DIA <= cat(
      ramb_data_in_107_107, ramb_data_in_106_106, ramb_data_in_105_105, ramb_data_in_104_104,
      ramb_data_in_103_103, ramb_data_in_102_102, ramb_data_in_101_101, ramb_data_in_100_100,
      ramb_data_in_99_99, ramb_data_in_98_98, ramb_data_in_97_97, ramb_data_in_96_96,
      ramb_data_in_95_95, ramb_data_in_94_94, ramb_data_in_93_93, ramb_data_in_92_92,
      ramb_data_in_91_91, ramb_data_in_90_90, ramb_data_in_89_89, ramb_data_in_88_88,
      ramb_data_in_87_87, ramb_data_in_86_86, ramb_data_in_85_85, ramb_data_in_84_84,
      ramb_data_in_83_83, ramb_data_in_82_82, ramb_data_in_81_81, ramb_data_in_80_80,
      ramb_data_in_79_79, ramb_data_in_78_78, ramb_data_in_77_77, ramb_data_in_76_76
    )
    genblk1_aw_1_ax_0_arr_DIB <= cat(
      ramb_data_in_107_107, ramb_data_in_106_106, ramb_data_in_105_105, ramb_data_in_104_104,
      ramb_data_in_103_103, ramb_data_in_102_102, ramb_data_in_101_101, ramb_data_in_100_100,
      ramb_data_in_99_99, ramb_data_in_98_98, ramb_data_in_97_97, ramb_data_in_96_96,
      ramb_data_in_95_95, ramb_data_in_94_94, ramb_data_in_93_93, ramb_data_in_92_92,
      ramb_data_in_91_91, ramb_data_in_90_90, ramb_data_in_89_89, ramb_data_in_88_88,
      ramb_data_in_87_87, ramb_data_in_86_86, ramb_data_in_85_85, ramb_data_in_84_84,
      ramb_data_in_83_83, ramb_data_in_82_82, ramb_data_in_81_81, ramb_data_in_80_80,
      ramb_data_in_79_79, ramb_data_in_78_78, ramb_data_in_77_77, ramb_data_in_76_76
    )
    genblk1_aw_1_ax_0_arr_DIPA <= cat(ramb_data_in_75_75, ramb_data_in_74_74, lit(0, width: 1), lit(0, width: 1))
    genblk1_aw_1_ax_0_arr_DIPB <= cat(ramb_data_in_75_75, ramb_data_in_74_74, lit(0, width: 1), lit(0, width: 1))
    genblk1_aw_1_ax_0_arr_WEB <= wr_way[2]
    genblk1_aw_2_ax_0_arr_DIA <= cat(
      ramb_data_in_71_71, ramb_data_in_70_70, ramb_data_in_69_69, ramb_data_in_68_68,
      ramb_data_in_67_67, ramb_data_in_66_66, ramb_data_in_65_65, ramb_data_in_64_64,
      ramb_data_in_63_63, ramb_data_in_62_62, ramb_data_in_61_61, ramb_data_in_60_60,
      ramb_data_in_59_59, ramb_data_in_58_58, ramb_data_in_57_57, ramb_data_in_56_56,
      ramb_data_in_55_55, ramb_data_in_54_54, ramb_data_in_53_53, ramb_data_in_52_52,
      ramb_data_in_51_51, ramb_data_in_50_50, ramb_data_in_49_49, ramb_data_in_48_48,
      ramb_data_in_47_47, ramb_data_in_46_46, ramb_data_in_45_45, ramb_data_in_44_44,
      ramb_data_in_43_43, ramb_data_in_42_42, ramb_data_in_41_41, ramb_data_in_40_40
    )
    genblk1_aw_2_ax_0_arr_DIB <= cat(
      ramb_data_in_71_71, ramb_data_in_70_70, ramb_data_in_69_69, ramb_data_in_68_68,
      ramb_data_in_67_67, ramb_data_in_66_66, ramb_data_in_65_65, ramb_data_in_64_64,
      ramb_data_in_63_63, ramb_data_in_62_62, ramb_data_in_61_61, ramb_data_in_60_60,
      ramb_data_in_59_59, ramb_data_in_58_58, ramb_data_in_57_57, ramb_data_in_56_56,
      ramb_data_in_55_55, ramb_data_in_54_54, ramb_data_in_53_53, ramb_data_in_52_52,
      ramb_data_in_51_51, ramb_data_in_50_50, ramb_data_in_49_49, ramb_data_in_48_48,
      ramb_data_in_47_47, ramb_data_in_46_46, ramb_data_in_45_45, ramb_data_in_44_44,
      ramb_data_in_43_43, ramb_data_in_42_42, ramb_data_in_41_41, ramb_data_in_40_40
    )
    genblk1_aw_2_ax_0_arr_DIPA <= cat(ramb_data_in_39_39, ramb_data_in_38_38, lit(0, width: 1), lit(0, width: 1))
    genblk1_aw_2_ax_0_arr_DIPB <= cat(ramb_data_in_39_39, ramb_data_in_38_38, lit(0, width: 1), lit(0, width: 1))
    genblk1_aw_2_ax_0_arr_WEB <= wr_way[1]
    genblk1_aw_3_ax_0_arr_DIA <= cat(
      ramb_data_in_35_35, ramb_data_in_34_34, ramb_data_in_33_33, ramb_data_in_32_32,
      ramb_data_in_31_31, ramb_data_in_30_30, ramb_data_in_29_29, ramb_data_in_28_28,
      ramb_data_in_27_27, ramb_data_in_26_26, ramb_data_in_25_25, ramb_data_in_24_24,
      ramb_data_in_23_23, ramb_data_in_22_22, ramb_data_in_21_21, ramb_data_in_20_20,
      ramb_data_in_19_19, ramb_data_in_18_18, ramb_data_in_17_17, ramb_data_in_16_16,
      ramb_data_in_15_15, ramb_data_in_14_14, ramb_data_in_13_13, ramb_data_in_12_12,
      ramb_data_in_11_11, ramb_data_in_10_10, ramb_data_in_9_9, ramb_data_in_8_8, ramb_data_in_7_7,
      ramb_data_in_6_6, ramb_data_in_5_5, ramb_data_in_4_4
    )
    genblk1_aw_3_ax_0_arr_DIB <= cat(
      ramb_data_in_35_35, ramb_data_in_34_34, ramb_data_in_33_33, ramb_data_in_32_32,
      ramb_data_in_31_31, ramb_data_in_30_30, ramb_data_in_29_29, ramb_data_in_28_28,
      ramb_data_in_27_27, ramb_data_in_26_26, ramb_data_in_25_25, ramb_data_in_24_24,
      ramb_data_in_23_23, ramb_data_in_22_22, ramb_data_in_21_21, ramb_data_in_20_20,
      ramb_data_in_19_19, ramb_data_in_18_18, ramb_data_in_17_17, ramb_data_in_16_16,
      ramb_data_in_15_15, ramb_data_in_14_14, ramb_data_in_13_13, ramb_data_in_12_12,
      ramb_data_in_11_11, ramb_data_in_10_10, ramb_data_in_9_9, ramb_data_in_8_8, ramb_data_in_7_7,
      ramb_data_in_6_6, ramb_data_in_5_5, ramb_data_in_4_4
    )
    genblk1_aw_3_ax_0_arr_DIPA <= cat(ramb_data_in_3_3, ramb_data_in_2_2, lit(0, width: 1), lit(0, width: 1))
    genblk1_aw_3_ax_0_arr_DIPB <= cat(ramb_data_in_3_3, ramb_data_in_2_2, lit(0, width: 1), lit(0, width: 1))
    genblk1_aw_3_ax_0_arr_WEB <= wr_way[0]
    rd_act_latch_act <= lit(1, width: 1)
    rd_act_latch_delay_lclkr <= delay_lclkr_dc[4]
    rd_act_latch_mpw1_b <= mpw1_dc_b[4]
    rd_act_latch_scin <= lit(0, width: 1)
    data_out_latch_delay_lclkr <= delay_lclkr_dc[4]
    data_out_latch_mpw1_b <= mpw1_dc_b[4]
    data_out_latch_scin <= lit(0, width: 136)
    ramb_rd_addr <= cat(lit(0, width: 2), rd_addr)
    ramb_wr_addr <= cat(lit(0, width: 2), wr_addr)
    ramb_data_in_2_2 <= data_in[0]
    ramb_data_in_3_3 <= data_in[1]
    ramb_data_in_4_4 <= data_in[2]
    ramb_data_in_5_5 <= data_in[3]
    ramb_data_in_6_6 <= data_in[4]
    ramb_data_in_7_7 <= data_in[5]
    ramb_data_in_8_8 <= data_in[6]
    ramb_data_in_9_9 <= data_in[7]
    ramb_data_in_10_10 <= data_in[8]
    ramb_data_in_11_11 <= data_in[9]
    ramb_data_in_12_12 <= data_in[10]
    ramb_data_in_13_13 <= data_in[11]
    ramb_data_in_14_14 <= data_in[12]
    ramb_data_in_15_15 <= data_in[13]
    ramb_data_in_16_16 <= data_in[14]
    ramb_data_in_17_17 <= data_in[15]
    ramb_data_in_18_18 <= data_in[16]
    ramb_data_in_19_19 <= data_in[17]
    ramb_data_in_20_20 <= data_in[18]
    ramb_data_in_21_21 <= data_in[19]
    ramb_data_in_22_22 <= data_in[20]
    ramb_data_in_23_23 <= data_in[21]
    ramb_data_in_24_24 <= data_in[22]
    ramb_data_in_25_25 <= data_in[23]
    ramb_data_in_26_26 <= data_in[24]
    ramb_data_in_27_27 <= data_in[25]
    ramb_data_in_28_28 <= data_in[26]
    ramb_data_in_29_29 <= data_in[27]
    ramb_data_in_30_30 <= data_in[28]
    ramb_data_in_31_31 <= data_in[29]
    ramb_data_in_32_32 <= data_in[30]
    ramb_data_in_33_33 <= data_in[31]
    ramb_data_in_34_34 <= data_in[32]
    ramb_data_in_35_35 <= data_in[33]
    ramb_data_in_38_38 <= data_in[34]
    ramb_data_in_39_39 <= data_in[35]
    ramb_data_in_40_40 <= data_in[36]
    ramb_data_in_41_41 <= data_in[37]
    ramb_data_in_42_42 <= data_in[38]
    ramb_data_in_43_43 <= data_in[39]
    ramb_data_in_44_44 <= data_in[40]
    ramb_data_in_45_45 <= data_in[41]
    ramb_data_in_46_46 <= data_in[42]
    ramb_data_in_47_47 <= data_in[43]
    ramb_data_in_48_48 <= data_in[44]
    ramb_data_in_49_49 <= data_in[45]
    ramb_data_in_50_50 <= data_in[46]
    ramb_data_in_51_51 <= data_in[47]
    ramb_data_in_52_52 <= data_in[48]
    ramb_data_in_53_53 <= data_in[49]
    ramb_data_in_54_54 <= data_in[50]
    ramb_data_in_55_55 <= data_in[51]
    ramb_data_in_56_56 <= data_in[52]
    ramb_data_in_57_57 <= data_in[53]
    ramb_data_in_58_58 <= data_in[54]
    ramb_data_in_59_59 <= data_in[55]
    ramb_data_in_60_60 <= data_in[56]
    ramb_data_in_61_61 <= data_in[57]
    ramb_data_in_62_62 <= data_in[58]
    ramb_data_in_63_63 <= data_in[59]
    ramb_data_in_64_64 <= data_in[60]
    ramb_data_in_65_65 <= data_in[61]
    ramb_data_in_66_66 <= data_in[62]
    ramb_data_in_67_67 <= data_in[63]
    ramb_data_in_68_68 <= data_in[64]
    ramb_data_in_69_69 <= data_in[65]
    ramb_data_in_70_70 <= data_in[66]
    ramb_data_in_71_71 <= data_in[67]
    ramb_data_in_74_74 <= data_in[68]
    ramb_data_in_75_75 <= data_in[69]
    ramb_data_in_76_76 <= data_in[70]
    ramb_data_in_77_77 <= data_in[71]
    ramb_data_in_78_78 <= data_in[72]
    ramb_data_in_79_79 <= data_in[73]
    ramb_data_in_80_80 <= data_in[74]
    ramb_data_in_81_81 <= data_in[75]
    ramb_data_in_82_82 <= data_in[76]
    ramb_data_in_83_83 <= data_in[77]
    ramb_data_in_84_84 <= data_in[78]
    ramb_data_in_85_85 <= data_in[79]
    ramb_data_in_86_86 <= data_in[80]
    ramb_data_in_87_87 <= data_in[81]
    ramb_data_in_88_88 <= data_in[82]
    ramb_data_in_89_89 <= data_in[83]
    ramb_data_in_90_90 <= data_in[84]
    ramb_data_in_91_91 <= data_in[85]
    ramb_data_in_92_92 <= data_in[86]
    ramb_data_in_93_93 <= data_in[87]
    ramb_data_in_94_94 <= data_in[88]
    ramb_data_in_95_95 <= data_in[89]
    ramb_data_in_96_96 <= data_in[90]
    ramb_data_in_97_97 <= data_in[91]
    ramb_data_in_98_98 <= data_in[92]
    ramb_data_in_99_99 <= data_in[93]
    ramb_data_in_100_100 <= data_in[94]
    ramb_data_in_101_101 <= data_in[95]
    ramb_data_in_102_102 <= data_in[96]
    ramb_data_in_103_103 <= data_in[97]
    ramb_data_in_104_104 <= data_in[98]
    ramb_data_in_105_105 <= data_in[99]
    ramb_data_in_106_106 <= data_in[100]
    ramb_data_in_107_107 <= data_in[101]
    ramb_data_in_110_110 <= data_in[102]
    ramb_data_in_111_111 <= data_in[103]
    ramb_data_in_112_112 <= data_in[104]
    ramb_data_in_113_113 <= data_in[105]
    ramb_data_in_114_114 <= data_in[106]
    ramb_data_in_115_115 <= data_in[107]
    ramb_data_in_116_116 <= data_in[108]
    ramb_data_in_117_117 <= data_in[109]
    ramb_data_in_118_118 <= data_in[110]
    ramb_data_in_119_119 <= data_in[111]
    ramb_data_in_120_120 <= data_in[112]
    ramb_data_in_121_121 <= data_in[113]
    ramb_data_in_122_122 <= data_in[114]
    ramb_data_in_123_123 <= data_in[115]
    ramb_data_in_124_124 <= data_in[116]
    ramb_data_in_125_125 <= data_in[117]
    ramb_data_in_126_126 <= data_in[118]
    ramb_data_in_127_127 <= data_in[119]
    ramb_data_in_128_128 <= data_in[120]
    ramb_data_in_129_129 <= data_in[121]
    ramb_data_in_130_130 <= data_in[122]
    ramb_data_in_131_131 <= data_in[123]
    ramb_data_in_132_132 <= data_in[124]
    ramb_data_in_133_133 <= data_in[125]
    ramb_data_in_134_134 <= data_in[126]
    ramb_data_in_135_135 <= data_in[127]
    ramb_data_in_136_136 <= data_in[128]
    ramb_data_in_137_137 <= data_in[129]
    ramb_data_in_138_138 <= data_in[130]
    ramb_data_in_139_139 <= data_in[131]
    ramb_data_in_140_140 <= data_in[132]
    ramb_data_in_141_141 <= data_in[133]
    ramb_data_in_142_142 <= data_in[134]
    ramb_data_in_143_143 <= data_in[135]
    ramb_data_in <= cat(
      ramb_data_in_143_143, ramb_data_in_142_142, ramb_data_in_141_141, ramb_data_in_140_140,
      ramb_data_in_139_139, ramb_data_in_138_138, ramb_data_in_137_137, ramb_data_in_136_136,
      ramb_data_in_135_135, ramb_data_in_134_134, ramb_data_in_133_133, ramb_data_in_132_132,
      ramb_data_in_131_131, ramb_data_in_130_130, ramb_data_in_129_129, ramb_data_in_128_128,
      ramb_data_in_127_127, ramb_data_in_126_126, ramb_data_in_125_125, ramb_data_in_124_124,
      ramb_data_in_123_123, ramb_data_in_122_122, ramb_data_in_121_121, ramb_data_in_120_120,
      ramb_data_in_119_119, ramb_data_in_118_118, ramb_data_in_117_117, ramb_data_in_116_116,
      ramb_data_in_115_115, ramb_data_in_114_114, ramb_data_in_113_113, ramb_data_in_112_112,
      ramb_data_in_111_111, ramb_data_in_110_110, lit(0, width: 1), lit(0, width: 1),
      ramb_data_in_107_107, ramb_data_in_106_106, ramb_data_in_105_105, ramb_data_in_104_104,
      ramb_data_in_103_103, ramb_data_in_102_102, ramb_data_in_101_101, ramb_data_in_100_100,
      ramb_data_in_99_99, ramb_data_in_98_98, ramb_data_in_97_97, ramb_data_in_96_96,
      ramb_data_in_95_95, ramb_data_in_94_94, ramb_data_in_93_93, ramb_data_in_92_92,
      ramb_data_in_91_91, ramb_data_in_90_90, ramb_data_in_89_89, ramb_data_in_88_88,
      ramb_data_in_87_87, ramb_data_in_86_86, ramb_data_in_85_85, ramb_data_in_84_84,
      ramb_data_in_83_83, ramb_data_in_82_82, ramb_data_in_81_81, ramb_data_in_80_80,
      ramb_data_in_79_79, ramb_data_in_78_78, ramb_data_in_77_77, ramb_data_in_76_76,
      ramb_data_in_75_75, ramb_data_in_74_74, lit(0, width: 1), lit(0, width: 1), ramb_data_in_71_71,
      ramb_data_in_70_70, ramb_data_in_69_69, ramb_data_in_68_68, ramb_data_in_67_67,
      ramb_data_in_66_66, ramb_data_in_65_65, ramb_data_in_64_64, ramb_data_in_63_63,
      ramb_data_in_62_62, ramb_data_in_61_61, ramb_data_in_60_60, ramb_data_in_59_59,
      ramb_data_in_58_58, ramb_data_in_57_57, ramb_data_in_56_56, ramb_data_in_55_55,
      ramb_data_in_54_54, ramb_data_in_53_53, ramb_data_in_52_52, ramb_data_in_51_51,
      ramb_data_in_50_50, ramb_data_in_49_49, ramb_data_in_48_48, ramb_data_in_47_47,
      ramb_data_in_46_46, ramb_data_in_45_45, ramb_data_in_44_44, ramb_data_in_43_43,
      ramb_data_in_42_42, ramb_data_in_41_41, ramb_data_in_40_40, ramb_data_in_39_39,
      ramb_data_in_38_38, lit(0, width: 1), lit(0, width: 1), ramb_data_in_35_35, ramb_data_in_34_34,
      ramb_data_in_33_33, ramb_data_in_32_32, ramb_data_in_31_31, ramb_data_in_30_30,
      ramb_data_in_29_29, ramb_data_in_28_28, ramb_data_in_27_27, ramb_data_in_26_26,
      ramb_data_in_25_25, ramb_data_in_24_24, ramb_data_in_23_23, ramb_data_in_22_22,
      ramb_data_in_21_21, ramb_data_in_20_20, ramb_data_in_19_19, ramb_data_in_18_18,
      ramb_data_in_17_17, ramb_data_in_16_16, ramb_data_in_15_15, ramb_data_in_14_14,
      ramb_data_in_13_13, ramb_data_in_12_12, ramb_data_in_11_11, ramb_data_in_10_10,
      ramb_data_in_9_9, ramb_data_in_8_8, ramb_data_in_7_7, ramb_data_in_6_6, ramb_data_in_5_5,
      ramb_data_in_4_4, ramb_data_in_3_3, ramb_data_in_2_2, lit(0, width: 1), lit(0, width: 1)
    )
    data_out_d_33_0 <= cat(genblk1_aw_3_ax_0_arr_DOA, genblk1_aw_3_ax_0_arr_DOPA[3..2])
    data_out_d_67_34 <= cat(genblk1_aw_2_ax_0_arr_DOA, genblk1_aw_2_ax_0_arr_DOPA[3..2])
    data_out_d_101_68 <= cat(genblk1_aw_1_ax_0_arr_DOA, genblk1_aw_1_ax_0_arr_DOPA[3..2])
    data_out_d_135_102 <= cat(genblk1_aw_0_ax_0_arr_DOA, genblk1_aw_0_ax_0_arr_DOPA[3..2])
    data_out_d <= cat(data_out_d_135_102, data_out_d_101_68, data_out_d_67_34, data_out_d_33_0)
    ramb_data_out <= cat(
      genblk1_aw_0_ax_0_arr_DOA, genblk1_aw_0_ax_0_arr_DOPA, genblk1_aw_1_ax_0_arr_DOA,
      genblk1_aw_1_ax_0_arr_DOPA, genblk1_aw_2_ax_0_arr_DOA, genblk1_aw_2_ax_0_arr_DOPA,
      genblk1_aw_3_ax_0_arr_DOA, genblk1_aw_3_ax_0_arr_DOPA
    )
    func_sov <= cat(rd_act_latch_scout, data_out_latch_scout)
  end
end
