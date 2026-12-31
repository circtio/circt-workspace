# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2022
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
# //*****************************************************************************
# //  Description:  Tri Array Wrapper
# //
# //*****************************************************************************
#
# // sim version, clk1x

# dev/verilog/trilib/tri_128x16_1r1w_1.v:40 (fixed configuration)
class Tri128x161r1w1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "tri_128x16_1r1w_1"
  end

  input :vdd
  input :vcs
  input :gnd
  input :clk
  input :rst
  input :rd_act
  input :wr_act
  input :lcb_d_mode_dc
  input :lcb_clkoff_dc_b
  input :lcb_mpw1_dc_b, width: 5
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc, width: 5
  input :ccflush_dc
  input :scan_dis_dc_b
  input :scan_diag_dc
  input :func_scan_in
  output :func_scan_out
  input :lcb_sg_0
  input :lcb_sl_thold_0_b
  input :lcb_time_sl_thold_0
  input :lcb_abst_sl_thold_0
  input :lcb_ary_nsl_thold_0
  input :lcb_repr_sl_thold_0
  input :time_scan_in
  output :time_scan_out
  input :abst_scan_in
  output :abst_scan_out
  input :repr_scan_in
  output :repr_scan_out
  input :abist_di, width: 4
  input :abist_bw_odd
  input :abist_bw_even
  input :abist_wr_adr, width: 7
  input :wr_abst_act
  input :abist_rd0_adr, width: 7
  input :rd0_abst_act
  input :tc_lbist_ary_wrt_thru_dc
  input :abist_ena_1
  input :abist_g8t_rd0_comp_ena
  input :abist_raw_dc_b
  input :obs0_abist_cmp, width: 4
  input :lcb_bolt_sl_thold_0
  input :pc_bo_enable_2
  input :pc_bo_reset
  input :pc_bo_unload
  input :pc_bo_repair
  input :pc_bo_shdata
  input :pc_bo_select
  output :bo_pc_failout
  output :bo_pc_diagloop
  input :tri_lcb_mpw1_dc_b
  input :tri_lcb_mpw2_dc_b
  input :tri_lcb_delay_lclkr_dc
  input :tri_lcb_clkoff_dc_b
  input :tri_lcb_act_dis_dc
  input :bw, width: 16
  input :wr_adr, width: 7
  input :rd_adr, width: 7
  input :di, width: 16
  output :dout, width: 16

  wire :b0addra, width: 9
  wire :b0addrb, width: 9
  wire :wea
  wire :web
  wire :wren_a
  wire :w_data_in_0, width: 16
  wire :r_data_out_0_bram, width: 16
  wire :r_data_out_1_q, width: 16
  wire :unused
  wire :i, width: 32
  wire :loc_0_dat, width: 16
  wire :loc_1_dat, width: 16
  wire :loc_2_dat, width: 16
  wire :loc_3_dat, width: 16
  wire :loc_4_dat, width: 16
  wire :loc_5_dat, width: 16
  wire :loc_6_dat, width: 16
  wire :loc_7_dat, width: 16
  wire :loc_8_dat, width: 16
  wire :loc_9_dat, width: 16
  wire :loc_10_dat, width: 16
  wire :loc_11_dat, width: 16
  wire :loc_12_dat, width: 16
  wire :loc_13_dat, width: 16
  wire :loc_14_dat, width: 16
  wire :loc_15_dat, width: 16
  wire :loc_16_dat, width: 16
  wire :loc_17_dat, width: 16
  wire :loc_18_dat, width: 16
  wire :loc_19_dat, width: 16
  wire :loc_20_dat, width: 16
  wire :loc_21_dat, width: 16
  wire :loc_22_dat, width: 16
  wire :loc_23_dat, width: 16
  wire :loc_24_dat, width: 16
  wire :loc_25_dat, width: 16
  wire :loc_26_dat, width: 16
  wire :loc_27_dat, width: 16
  wire :loc_28_dat, width: 16
  wire :loc_29_dat, width: 16
  wire :loc_30_dat, width: 16
  wire :loc_31_dat, width: 16
  wire :loc_32_dat, width: 16
  wire :loc_33_dat, width: 16
  wire :loc_34_dat, width: 16
  wire :loc_35_dat, width: 16
  wire :loc_36_dat, width: 16
  wire :loc_37_dat, width: 16
  wire :loc_38_dat, width: 16
  wire :loc_39_dat, width: 16
  wire :loc_40_dat, width: 16
  wire :loc_41_dat, width: 16
  wire :loc_42_dat, width: 16
  wire :loc_43_dat, width: 16
  wire :loc_44_dat, width: 16
  wire :loc_45_dat, width: 16
  wire :loc_46_dat, width: 16
  wire :loc_47_dat, width: 16
  wire :loc_48_dat, width: 16
  wire :loc_49_dat, width: 16
  wire :loc_50_dat, width: 16
  wire :loc_51_dat, width: 16
  wire :loc_52_dat, width: 16
  wire :loc_53_dat, width: 16
  wire :loc_54_dat, width: 16
  wire :loc_55_dat, width: 16
  wire :loc_56_dat, width: 16
  wire :loc_57_dat, width: 16
  wire :loc_58_dat, width: 16
  wire :loc_59_dat, width: 16
  wire :loc_60_dat, width: 16
  wire :loc_61_dat, width: 16
  wire :loc_62_dat, width: 16
  wire :loc_63_dat, width: 16
  wire :loc_64_dat, width: 16
  wire :loc_65_dat, width: 16
  wire :loc_66_dat, width: 16
  wire :loc_67_dat, width: 16
  wire :loc_68_dat, width: 16
  wire :loc_69_dat, width: 16
  wire :loc_70_dat, width: 16
  wire :loc_71_dat, width: 16
  wire :loc_72_dat, width: 16
  wire :loc_73_dat, width: 16
  wire :loc_74_dat, width: 16
  wire :loc_75_dat, width: 16
  wire :loc_76_dat, width: 16
  wire :loc_77_dat, width: 16
  wire :loc_78_dat, width: 16
  wire :loc_79_dat, width: 16
  wire :loc_80_dat, width: 16
  wire :loc_81_dat, width: 16
  wire :loc_82_dat, width: 16
  wire :loc_83_dat, width: 16
  wire :loc_84_dat, width: 16
  wire :loc_85_dat, width: 16
  wire :loc_86_dat, width: 16
  wire :loc_87_dat, width: 16
  wire :loc_88_dat, width: 16
  wire :loc_89_dat, width: 16
  wire :loc_90_dat, width: 16
  wire :loc_91_dat, width: 16
  wire :loc_92_dat, width: 16
  wire :loc_93_dat, width: 16
  wire :loc_94_dat, width: 16
  wire :loc_95_dat, width: 16
  wire :loc_96_dat, width: 16
  wire :loc_97_dat, width: 16
  wire :loc_98_dat, width: 16
  wire :loc_99_dat, width: 16
  wire :loc_100_dat, width: 16
  wire :loc_101_dat, width: 16
  wire :loc_102_dat, width: 16
  wire :loc_103_dat, width: 16
  wire :loc_104_dat, width: 16
  wire :loc_105_dat, width: 16
  wire :loc_106_dat, width: 16
  wire :loc_107_dat, width: 16
  wire :loc_108_dat, width: 16
  wire :loc_109_dat, width: 16
  wire :loc_110_dat, width: 16
  wire :loc_111_dat, width: 16
  wire :loc_112_dat, width: 16
  wire :loc_113_dat, width: 16
  wire :loc_114_dat, width: 16
  wire :loc_115_dat, width: 16
  wire :loc_116_dat, width: 16
  wire :loc_117_dat, width: 16
  wire :loc_118_dat, width: 16
  wire :loc_119_dat, width: 16
  wire :loc_120_dat, width: 16
  wire :loc_121_dat, width: 16
  wire :loc_122_dat, width: 16
  wire :loc_123_dat, width: 16
  wire :loc_124_dat, width: 16
  wire :loc_125_dat, width: 16
  wire :loc_126_dat, width: 16
  wire :loc_127_dat, width: 16
  wire :w_data_in_0_0_0
  wire :w_data_in_0_1_1
  wire :w_data_in_0_2_2
  wire :w_data_in_0_3_3
  wire :w_data_in_0_4_4
  wire :w_data_in_0_5_5
  wire :w_data_in_0_6_6
  wire :w_data_in_0_7_7
  wire :w_data_in_0_8_8
  wire :w_data_in_0_9_9
  wire :w_data_in_0_10_10
  wire :w_data_in_0_11_11
  wire :w_data_in_0_12_12
  wire :w_data_in_0_13_13
  wire :w_data_in_0_14_14
  wire :w_data_in_0_15_15

  memory :mem, depth: 128, width: 16, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :mem, clock: :clk, enable: :wea,
             addr: :b0addra, data: :w_data_in_0

  sequential clock: :clk do
    r_data_out_1_q <= mem_read_expr(:mem, b0addrb, width: 16)
  end

  behavior do
    loc_0_dat <= mem_read_expr(:mem, lit(0, width: 32), width: 16)
    loc_1_dat <= mem_read_expr(:mem, lit(1, width: 32), width: 16)
    loc_2_dat <= mem_read_expr(:mem, lit(2, width: 32), width: 16)
    loc_3_dat <= mem_read_expr(:mem, lit(3, width: 32), width: 16)
    loc_4_dat <= mem_read_expr(:mem, lit(4, width: 32), width: 16)
    loc_5_dat <= mem_read_expr(:mem, lit(5, width: 32), width: 16)
    loc_6_dat <= mem_read_expr(:mem, lit(6, width: 32), width: 16)
    loc_7_dat <= mem_read_expr(:mem, lit(7, width: 32), width: 16)
    loc_8_dat <= mem_read_expr(:mem, lit(8, width: 32), width: 16)
    loc_9_dat <= mem_read_expr(:mem, lit(9, width: 32), width: 16)
    loc_10_dat <= mem_read_expr(:mem, lit(10, width: 32), width: 16)
    loc_11_dat <= mem_read_expr(:mem, lit(11, width: 32), width: 16)
    loc_12_dat <= mem_read_expr(:mem, lit(12, width: 32), width: 16)
    loc_13_dat <= mem_read_expr(:mem, lit(13, width: 32), width: 16)
    loc_14_dat <= mem_read_expr(:mem, lit(14, width: 32), width: 16)
    loc_15_dat <= mem_read_expr(:mem, lit(15, width: 32), width: 16)
    loc_16_dat <= mem_read_expr(:mem, lit(16, width: 32), width: 16)
    loc_17_dat <= mem_read_expr(:mem, lit(17, width: 32), width: 16)
    loc_18_dat <= mem_read_expr(:mem, lit(18, width: 32), width: 16)
    loc_19_dat <= mem_read_expr(:mem, lit(19, width: 32), width: 16)
    loc_20_dat <= mem_read_expr(:mem, lit(20, width: 32), width: 16)
    loc_21_dat <= mem_read_expr(:mem, lit(21, width: 32), width: 16)
    loc_22_dat <= mem_read_expr(:mem, lit(22, width: 32), width: 16)
    loc_23_dat <= mem_read_expr(:mem, lit(23, width: 32), width: 16)
    loc_24_dat <= mem_read_expr(:mem, lit(24, width: 32), width: 16)
    loc_25_dat <= mem_read_expr(:mem, lit(25, width: 32), width: 16)
    loc_26_dat <= mem_read_expr(:mem, lit(26, width: 32), width: 16)
    loc_27_dat <= mem_read_expr(:mem, lit(27, width: 32), width: 16)
    loc_28_dat <= mem_read_expr(:mem, lit(28, width: 32), width: 16)
    loc_29_dat <= mem_read_expr(:mem, lit(29, width: 32), width: 16)
    loc_30_dat <= mem_read_expr(:mem, lit(30, width: 32), width: 16)
    loc_31_dat <= mem_read_expr(:mem, lit(31, width: 32), width: 16)
    loc_32_dat <= mem_read_expr(:mem, lit(32, width: 32), width: 16)
    loc_33_dat <= mem_read_expr(:mem, lit(33, width: 32), width: 16)
    loc_34_dat <= mem_read_expr(:mem, lit(34, width: 32), width: 16)
    loc_35_dat <= mem_read_expr(:mem, lit(35, width: 32), width: 16)
    loc_36_dat <= mem_read_expr(:mem, lit(36, width: 32), width: 16)
    loc_37_dat <= mem_read_expr(:mem, lit(37, width: 32), width: 16)
    loc_38_dat <= mem_read_expr(:mem, lit(38, width: 32), width: 16)
    loc_39_dat <= mem_read_expr(:mem, lit(39, width: 32), width: 16)
    loc_40_dat <= mem_read_expr(:mem, lit(40, width: 32), width: 16)
    loc_41_dat <= mem_read_expr(:mem, lit(41, width: 32), width: 16)
    loc_42_dat <= mem_read_expr(:mem, lit(42, width: 32), width: 16)
    loc_43_dat <= mem_read_expr(:mem, lit(43, width: 32), width: 16)
    loc_44_dat <= mem_read_expr(:mem, lit(44, width: 32), width: 16)
    loc_45_dat <= mem_read_expr(:mem, lit(45, width: 32), width: 16)
    loc_46_dat <= mem_read_expr(:mem, lit(46, width: 32), width: 16)
    loc_47_dat <= mem_read_expr(:mem, lit(47, width: 32), width: 16)
    loc_48_dat <= mem_read_expr(:mem, lit(48, width: 32), width: 16)
    loc_49_dat <= mem_read_expr(:mem, lit(49, width: 32), width: 16)
    loc_50_dat <= mem_read_expr(:mem, lit(50, width: 32), width: 16)
    loc_51_dat <= mem_read_expr(:mem, lit(51, width: 32), width: 16)
    loc_52_dat <= mem_read_expr(:mem, lit(52, width: 32), width: 16)
    loc_53_dat <= mem_read_expr(:mem, lit(53, width: 32), width: 16)
    loc_54_dat <= mem_read_expr(:mem, lit(54, width: 32), width: 16)
    loc_55_dat <= mem_read_expr(:mem, lit(55, width: 32), width: 16)
    loc_56_dat <= mem_read_expr(:mem, lit(56, width: 32), width: 16)
    loc_57_dat <= mem_read_expr(:mem, lit(57, width: 32), width: 16)
    loc_58_dat <= mem_read_expr(:mem, lit(58, width: 32), width: 16)
    loc_59_dat <= mem_read_expr(:mem, lit(59, width: 32), width: 16)
    loc_60_dat <= mem_read_expr(:mem, lit(60, width: 32), width: 16)
    loc_61_dat <= mem_read_expr(:mem, lit(61, width: 32), width: 16)
    loc_62_dat <= mem_read_expr(:mem, lit(62, width: 32), width: 16)
    loc_63_dat <= mem_read_expr(:mem, lit(63, width: 32), width: 16)
    loc_64_dat <= mem_read_expr(:mem, lit(64, width: 32), width: 16)
    loc_65_dat <= mem_read_expr(:mem, lit(65, width: 32), width: 16)
    loc_66_dat <= mem_read_expr(:mem, lit(66, width: 32), width: 16)
    loc_67_dat <= mem_read_expr(:mem, lit(67, width: 32), width: 16)
    loc_68_dat <= mem_read_expr(:mem, lit(68, width: 32), width: 16)
    loc_69_dat <= mem_read_expr(:mem, lit(69, width: 32), width: 16)
    loc_70_dat <= mem_read_expr(:mem, lit(70, width: 32), width: 16)
    loc_71_dat <= mem_read_expr(:mem, lit(71, width: 32), width: 16)
    loc_72_dat <= mem_read_expr(:mem, lit(72, width: 32), width: 16)
    loc_73_dat <= mem_read_expr(:mem, lit(73, width: 32), width: 16)
    loc_74_dat <= mem_read_expr(:mem, lit(74, width: 32), width: 16)
    loc_75_dat <= mem_read_expr(:mem, lit(75, width: 32), width: 16)
    loc_76_dat <= mem_read_expr(:mem, lit(76, width: 32), width: 16)
    loc_77_dat <= mem_read_expr(:mem, lit(77, width: 32), width: 16)
    loc_78_dat <= mem_read_expr(:mem, lit(78, width: 32), width: 16)
    loc_79_dat <= mem_read_expr(:mem, lit(79, width: 32), width: 16)
    loc_80_dat <= mem_read_expr(:mem, lit(80, width: 32), width: 16)
    loc_81_dat <= mem_read_expr(:mem, lit(81, width: 32), width: 16)
    loc_82_dat <= mem_read_expr(:mem, lit(82, width: 32), width: 16)
    loc_83_dat <= mem_read_expr(:mem, lit(83, width: 32), width: 16)
    loc_84_dat <= mem_read_expr(:mem, lit(84, width: 32), width: 16)
    loc_85_dat <= mem_read_expr(:mem, lit(85, width: 32), width: 16)
    loc_86_dat <= mem_read_expr(:mem, lit(86, width: 32), width: 16)
    loc_87_dat <= mem_read_expr(:mem, lit(87, width: 32), width: 16)
    loc_88_dat <= mem_read_expr(:mem, lit(88, width: 32), width: 16)
    loc_89_dat <= mem_read_expr(:mem, lit(89, width: 32), width: 16)
    loc_90_dat <= mem_read_expr(:mem, lit(90, width: 32), width: 16)
    loc_91_dat <= mem_read_expr(:mem, lit(91, width: 32), width: 16)
    loc_92_dat <= mem_read_expr(:mem, lit(92, width: 32), width: 16)
    loc_93_dat <= mem_read_expr(:mem, lit(93, width: 32), width: 16)
    loc_94_dat <= mem_read_expr(:mem, lit(94, width: 32), width: 16)
    loc_95_dat <= mem_read_expr(:mem, lit(95, width: 32), width: 16)
    loc_96_dat <= mem_read_expr(:mem, lit(96, width: 32), width: 16)
    loc_97_dat <= mem_read_expr(:mem, lit(97, width: 32), width: 16)
    loc_98_dat <= mem_read_expr(:mem, lit(98, width: 32), width: 16)
    loc_99_dat <= mem_read_expr(:mem, lit(99, width: 32), width: 16)
    loc_100_dat <= mem_read_expr(:mem, lit(100, width: 32), width: 16)
    loc_101_dat <= mem_read_expr(:mem, lit(101, width: 32), width: 16)
    loc_102_dat <= mem_read_expr(:mem, lit(102, width: 32), width: 16)
    loc_103_dat <= mem_read_expr(:mem, lit(103, width: 32), width: 16)
    loc_104_dat <= mem_read_expr(:mem, lit(104, width: 32), width: 16)
    loc_105_dat <= mem_read_expr(:mem, lit(105, width: 32), width: 16)
    loc_106_dat <= mem_read_expr(:mem, lit(106, width: 32), width: 16)
    loc_107_dat <= mem_read_expr(:mem, lit(107, width: 32), width: 16)
    loc_108_dat <= mem_read_expr(:mem, lit(108, width: 32), width: 16)
    loc_109_dat <= mem_read_expr(:mem, lit(109, width: 32), width: 16)
    loc_110_dat <= mem_read_expr(:mem, lit(110, width: 32), width: 16)
    loc_111_dat <= mem_read_expr(:mem, lit(111, width: 32), width: 16)
    loc_112_dat <= mem_read_expr(:mem, lit(112, width: 32), width: 16)
    loc_113_dat <= mem_read_expr(:mem, lit(113, width: 32), width: 16)
    loc_114_dat <= mem_read_expr(:mem, lit(114, width: 32), width: 16)
    loc_115_dat <= mem_read_expr(:mem, lit(115, width: 32), width: 16)
    loc_116_dat <= mem_read_expr(:mem, lit(116, width: 32), width: 16)
    loc_117_dat <= mem_read_expr(:mem, lit(117, width: 32), width: 16)
    loc_118_dat <= mem_read_expr(:mem, lit(118, width: 32), width: 16)
    loc_119_dat <= mem_read_expr(:mem, lit(119, width: 32), width: 16)
    loc_120_dat <= mem_read_expr(:mem, lit(120, width: 32), width: 16)
    loc_121_dat <= mem_read_expr(:mem, lit(121, width: 32), width: 16)
    loc_122_dat <= mem_read_expr(:mem, lit(122, width: 32), width: 16)
    loc_123_dat <= mem_read_expr(:mem, lit(123, width: 32), width: 16)
    loc_124_dat <= mem_read_expr(:mem, lit(124, width: 32), width: 16)
    loc_125_dat <= mem_read_expr(:mem, lit(125, width: 32), width: 16)
    loc_126_dat <= mem_read_expr(:mem, lit(126, width: 32), width: 16)
    loc_127_dat <= mem_read_expr(:mem, lit(127, width: 32), width: 16)
    wren_a <= ((bw.resize(32) != lit(0, width: 32)) & wr_act)
    wea <= wren_a
    web <= lit(0, width: 1)
    r_data_out_0_bram <= mem_read_expr(:mem, b0addra, width: 16)
    dout <= r_data_out_1_q
    func_scan_out <= func_scan_in
    time_scan_out <= time_scan_in
    abst_scan_out <= abst_scan_in
    repr_scan_out <= repr_scan_in
    bo_pc_failout <= lit(0, width: 1)
    bo_pc_diagloop <= lit(0, width: 1)
    _unused_1 = cat(
      vdd, vcs, gnd, lcb_d_mode_dc, lcb_clkoff_dc_b, lcb_mpw1_dc_b, lcb_mpw2_dc_b, lcb_delay_lclkr_dc,
      ccflush_dc, scan_dis_dc_b, scan_diag_dc, lcb_sg_0, lcb_sl_thold_0_b, lcb_time_sl_thold_0,
      lcb_abst_sl_thold_0, lcb_ary_nsl_thold_0, lcb_repr_sl_thold_0, abist_di, abist_bw_odd,
      abist_bw_even, abist_wr_adr, wr_abst_act, abist_rd0_adr, rd0_abst_act, tc_lbist_ary_wrt_thru_dc,
      abist_ena_1, abist_g8t_rd0_comp_ena, abist_raw_dc_b, obs0_abist_cmp, lcb_bolt_sl_thold_0,
      pc_bo_enable_2, pc_bo_reset, pc_bo_unload, pc_bo_repair, pc_bo_shdata, pc_bo_select,
      tri_lcb_mpw1_dc_b, tri_lcb_mpw2_dc_b, tri_lcb_delay_lclkr_dc, tri_lcb_clkoff_dc_b,
      tri_lcb_act_dis_dc, rd_act
    )
    unused <= reduce_or(_unused_1)
    b0addra <= cat(lit(0, width: 2), wr_adr)
    b0addrb <= cat(lit(0, width: 2), rd_adr)
    w_data_in_0_0_0 <= mux(bw[0], di[0], r_data_out_0_bram[0])
    w_data_in_0_1_1 <= mux(bw[1], di[1], r_data_out_0_bram[1])
    w_data_in_0_2_2 <= mux(bw[2], di[2], r_data_out_0_bram[2])
    w_data_in_0_3_3 <= mux(bw[3], di[3], r_data_out_0_bram[3])
    w_data_in_0_4_4 <= mux(bw[4], di[4], r_data_out_0_bram[4])
    w_data_in_0_5_5 <= mux(bw[5], di[5], r_data_out_0_bram[5])
    w_data_in_0_6_6 <= mux(bw[6], di[6], r_data_out_0_bram[6])
    w_data_in_0_7_7 <= mux(bw[7], di[7], r_data_out_0_bram[7])
    w_data_in_0_8_8 <= mux(bw[8], di[8], r_data_out_0_bram[8])
    w_data_in_0_9_9 <= mux(bw[9], di[9], r_data_out_0_bram[9])
    w_data_in_0_10_10 <= mux(bw[10], di[10], r_data_out_0_bram[10])
    w_data_in_0_11_11 <= mux(bw[11], di[11], r_data_out_0_bram[11])
    w_data_in_0_12_12 <= mux(bw[12], di[12], r_data_out_0_bram[12])
    w_data_in_0_13_13 <= mux(bw[13], di[13], r_data_out_0_bram[13])
    w_data_in_0_14_14 <= mux(bw[14], di[14], r_data_out_0_bram[14])
    w_data_in_0_15_15 <= mux(bw[15], di[15], r_data_out_0_bram[15])
    w_data_in_0 <= cat(
      w_data_in_0_15_15, w_data_in_0_14_14, w_data_in_0_13_13, w_data_in_0_12_12, w_data_in_0_11_11,
      w_data_in_0_10_10, w_data_in_0_9_9, w_data_in_0_8_8, w_data_in_0_7_7, w_data_in_0_6_6,
      w_data_in_0_5_5, w_data_in_0_4_4, w_data_in_0_3_3, w_data_in_0_2_2, w_data_in_0_1_1,
      w_data_in_0_0_0
    )
  end
end
