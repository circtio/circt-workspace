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
# //  Description:  Tri-Lam Array Wrapper
# //
# //*****************************************************************************
#
# // sim version, clk1x

# dev/verilog/trilib/tri_64x72_1r1w.v:40 (fixed configuration)
class Tri64x721r1w < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "tri_64x72_1r1w"
  end

  input :vdd
  input :vcs
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :abst_sl_thold_0
  input :ary_nsl_thold_0
  input :time_sl_thold_0
  input :repr_sl_thold_0
  input :rd0_act
  input :rd0_adr, width: 6
  output :do0, width: 72
  input :wr_act
  input :wr_adr, width: 6
  input :di, width: 72
  input :abst_scan_in
  output :abst_scan_out
  input :time_scan_in
  output :time_scan_out
  input :repr_scan_in
  output :repr_scan_out
  input :scan_dis_dc_b
  input :scan_diag_dc
  input :ccflush_dc
  input :clkoff_dc_b
  input :d_mode_dc
  input :mpw1_dc_b, width: 5
  input :mpw2_dc_b
  input :delay_lclkr_dc, width: 5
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
  input :abist_di, width: 4
  input :abist_bw_odd
  input :abist_bw_even
  input :abist_wr_adr, width: 6
  input :wr_abst_act
  input :abist_rd0_adr, width: 6
  input :rd0_abst_act
  input :tc_lbist_ary_wrt_thru_dc
  input :abist_ena_1
  input :abist_g8t_rd0_comp_ena
  input :abist_raw_dc_b
  input :obs0_abist_cmp, width: 4

  wire :sreset
  wire :tidn, width: 72
  wire :unused
  wire :r0_e_q
  wire :r0_e_d
  wire :r0_a_q, width: 6
  wire :r0_a_d, width: 6
  wire :r0_d_q, width: 72
  wire :r0_d_d, width: 72
  wire :w0_e_q
  wire :w0_e_d
  wire :w0_a_q, width: 6
  wire :w0_a_d, width: 6
  wire :w0_d_q, width: 72
  wire :w0_d_d, width: 72
  wire :i, width: 32
  wire :loc_0_dat, width: 64
  wire :loc_0_par, width: 8
  wire :loc_1_dat, width: 64
  wire :loc_1_par, width: 8
  wire :loc_2_dat, width: 64
  wire :loc_2_par, width: 8
  wire :loc_3_dat, width: 64
  wire :loc_3_par, width: 8
  wire :loc_4_dat, width: 64
  wire :loc_4_par, width: 8
  wire :loc_5_dat, width: 64
  wire :loc_5_par, width: 8
  wire :loc_6_dat, width: 64
  wire :loc_6_par, width: 8
  wire :loc_7_dat, width: 64
  wire :loc_7_par, width: 8
  wire :loc_8_dat, width: 64
  wire :loc_8_par, width: 8
  wire :loc_9_dat, width: 64
  wire :loc_9_par, width: 8
  wire :loc_10_dat, width: 64
  wire :loc_10_par, width: 8
  wire :loc_11_dat, width: 64
  wire :loc_11_par, width: 8
  wire :loc_12_dat, width: 64
  wire :loc_12_par, width: 8
  wire :loc_13_dat, width: 64
  wire :loc_13_par, width: 8
  wire :loc_14_dat, width: 64
  wire :loc_14_par, width: 8
  wire :loc_15_dat, width: 64
  wire :loc_15_par, width: 8
  wire :loc_16_dat, width: 64
  wire :loc_16_par, width: 8
  wire :loc_17_dat, width: 64
  wire :loc_17_par, width: 8
  wire :loc_18_dat, width: 64
  wire :loc_18_par, width: 8
  wire :loc_19_dat, width: 64
  wire :loc_19_par, width: 8
  wire :loc_20_dat, width: 64
  wire :loc_20_par, width: 8
  wire :loc_21_dat, width: 64
  wire :loc_21_par, width: 8
  wire :loc_22_dat, width: 64
  wire :loc_22_par, width: 8
  wire :loc_23_dat, width: 64
  wire :loc_23_par, width: 8
  wire :loc_24_dat, width: 64
  wire :loc_24_par, width: 8
  wire :loc_25_dat, width: 64
  wire :loc_25_par, width: 8
  wire :loc_26_dat, width: 64
  wire :loc_26_par, width: 8
  wire :loc_27_dat, width: 64
  wire :loc_27_par, width: 8
  wire :loc_28_dat, width: 64
  wire :loc_28_par, width: 8
  wire :loc_29_dat, width: 64
  wire :loc_29_par, width: 8
  wire :loc_30_dat, width: 64
  wire :loc_30_par, width: 8
  wire :loc_31_dat, width: 64
  wire :loc_31_par, width: 8
  wire :loc_32_dat, width: 64
  wire :loc_32_par, width: 8
  wire :loc_33_dat, width: 64
  wire :loc_33_par, width: 8
  wire :loc_34_dat, width: 64
  wire :loc_34_par, width: 8
  wire :loc_35_dat, width: 64
  wire :loc_35_par, width: 8
  wire :loc_36_dat, width: 64
  wire :loc_36_par, width: 8
  wire :loc_37_dat, width: 64
  wire :loc_37_par, width: 8
  wire :loc_38_dat, width: 64
  wire :loc_38_par, width: 8
  wire :loc_39_dat, width: 64
  wire :loc_39_par, width: 8
  wire :loc_40_dat, width: 64
  wire :loc_40_par, width: 8
  wire :loc_41_dat, width: 64
  wire :loc_41_par, width: 8
  wire :loc_42_dat, width: 64
  wire :loc_42_par, width: 8
  wire :loc_43_dat, width: 64
  wire :loc_43_par, width: 8
  wire :loc_44_dat, width: 64
  wire :loc_44_par, width: 8
  wire :loc_45_dat, width: 64
  wire :loc_45_par, width: 8
  wire :loc_46_dat, width: 64
  wire :loc_46_par, width: 8
  wire :loc_47_dat, width: 64
  wire :loc_47_par, width: 8
  wire :loc_48_dat, width: 64
  wire :loc_48_par, width: 8
  wire :loc_49_dat, width: 64
  wire :loc_49_par, width: 8
  wire :loc_50_dat, width: 64
  wire :loc_50_par, width: 8
  wire :loc_51_dat, width: 64
  wire :loc_51_par, width: 8
  wire :loc_52_dat, width: 64
  wire :loc_52_par, width: 8
  wire :loc_53_dat, width: 64
  wire :loc_53_par, width: 8
  wire :loc_54_dat, width: 64
  wire :loc_54_par, width: 8
  wire :loc_55_dat, width: 64
  wire :loc_55_par, width: 8
  wire :loc_56_dat, width: 64
  wire :loc_56_par, width: 8
  wire :loc_57_dat, width: 64
  wire :loc_57_par, width: 8
  wire :loc_58_dat, width: 64
  wire :loc_58_par, width: 8
  wire :loc_59_dat, width: 64
  wire :loc_59_par, width: 8
  wire :loc_60_dat, width: 64
  wire :loc_60_par, width: 8
  wire :loc_61_dat, width: 64
  wire :loc_61_par, width: 8
  wire :loc_62_dat, width: 64
  wire :loc_62_par, width: 8
  wire :mem_write_data, width: 64

  memory :mem, depth: 72, width: 64, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :mem, clock: :clk, enable: :w0_e_q,
             addr: :w0_a_q, data: :mem_write_data

  sequential clock: :clk do
    r0_e_q <= rd0_act
    r0_a_q <= rd0_adr
    r0_d_q <= mux(r0_e_q, mem_read_expr(:mem, r0_a_q, width: 64).resize(72), lit(0, width: 72))
    w0_e_q <= wr_act
    w0_a_q <= wr_adr
    w0_d_q <= di
  end

  behavior do
    loc_0_dat <= mem_read_expr(:mem, lit(0, width: 32), width: 64)
    loc_0_par <= mem_read_expr(:mem, lit(0, width: 32), width: 64)[63..56]
    loc_1_dat <= mem_read_expr(:mem, lit(1, width: 32), width: 64)
    loc_1_par <= mem_read_expr(:mem, lit(1, width: 32), width: 64)[63..56]
    loc_2_dat <= mem_read_expr(:mem, lit(2, width: 32), width: 64)
    loc_2_par <= mem_read_expr(:mem, lit(2, width: 32), width: 64)[63..56]
    loc_3_dat <= mem_read_expr(:mem, lit(3, width: 32), width: 64)
    loc_3_par <= mem_read_expr(:mem, lit(3, width: 32), width: 64)[63..56]
    loc_4_dat <= mem_read_expr(:mem, lit(4, width: 32), width: 64)
    loc_4_par <= mem_read_expr(:mem, lit(4, width: 32), width: 64)[63..56]
    loc_5_dat <= mem_read_expr(:mem, lit(5, width: 32), width: 64)
    loc_5_par <= mem_read_expr(:mem, lit(5, width: 32), width: 64)[63..56]
    loc_6_dat <= mem_read_expr(:mem, lit(6, width: 32), width: 64)
    loc_6_par <= mem_read_expr(:mem, lit(6, width: 32), width: 64)[63..56]
    loc_7_dat <= mem_read_expr(:mem, lit(7, width: 32), width: 64)
    loc_7_par <= mem_read_expr(:mem, lit(7, width: 32), width: 64)[63..56]
    loc_8_dat <= mem_read_expr(:mem, lit(8, width: 32), width: 64)
    loc_8_par <= mem_read_expr(:mem, lit(8, width: 32), width: 64)[63..56]
    loc_9_dat <= mem_read_expr(:mem, lit(9, width: 32), width: 64)
    loc_9_par <= mem_read_expr(:mem, lit(9, width: 32), width: 64)[63..56]
    loc_10_dat <= mem_read_expr(:mem, lit(10, width: 32), width: 64)
    loc_10_par <= mem_read_expr(:mem, lit(10, width: 32), width: 64)[63..56]
    loc_11_dat <= mem_read_expr(:mem, lit(11, width: 32), width: 64)
    loc_11_par <= mem_read_expr(:mem, lit(11, width: 32), width: 64)[63..56]
    loc_12_dat <= mem_read_expr(:mem, lit(12, width: 32), width: 64)
    loc_12_par <= mem_read_expr(:mem, lit(12, width: 32), width: 64)[63..56]
    loc_13_dat <= mem_read_expr(:mem, lit(13, width: 32), width: 64)
    loc_13_par <= mem_read_expr(:mem, lit(13, width: 32), width: 64)[63..56]
    loc_14_dat <= mem_read_expr(:mem, lit(14, width: 32), width: 64)
    loc_14_par <= mem_read_expr(:mem, lit(14, width: 32), width: 64)[63..56]
    loc_15_dat <= mem_read_expr(:mem, lit(15, width: 32), width: 64)
    loc_15_par <= mem_read_expr(:mem, lit(15, width: 32), width: 64)[63..56]
    loc_16_dat <= mem_read_expr(:mem, lit(16, width: 32), width: 64)
    loc_16_par <= mem_read_expr(:mem, lit(16, width: 32), width: 64)[63..56]
    loc_17_dat <= mem_read_expr(:mem, lit(17, width: 32), width: 64)
    loc_17_par <= mem_read_expr(:mem, lit(17, width: 32), width: 64)[63..56]
    loc_18_dat <= mem_read_expr(:mem, lit(18, width: 32), width: 64)
    loc_18_par <= mem_read_expr(:mem, lit(18, width: 32), width: 64)[63..56]
    loc_19_dat <= mem_read_expr(:mem, lit(19, width: 32), width: 64)
    loc_19_par <= mem_read_expr(:mem, lit(19, width: 32), width: 64)[63..56]
    loc_20_dat <= mem_read_expr(:mem, lit(20, width: 32), width: 64)
    loc_20_par <= mem_read_expr(:mem, lit(20, width: 32), width: 64)[63..56]
    loc_21_dat <= mem_read_expr(:mem, lit(21, width: 32), width: 64)
    loc_21_par <= mem_read_expr(:mem, lit(21, width: 32), width: 64)[63..56]
    loc_22_dat <= mem_read_expr(:mem, lit(22, width: 32), width: 64)
    loc_22_par <= mem_read_expr(:mem, lit(22, width: 32), width: 64)[63..56]
    loc_23_dat <= mem_read_expr(:mem, lit(23, width: 32), width: 64)
    loc_23_par <= mem_read_expr(:mem, lit(23, width: 32), width: 64)[63..56]
    loc_24_dat <= mem_read_expr(:mem, lit(24, width: 32), width: 64)
    loc_24_par <= mem_read_expr(:mem, lit(24, width: 32), width: 64)[63..56]
    loc_25_dat <= mem_read_expr(:mem, lit(25, width: 32), width: 64)
    loc_25_par <= mem_read_expr(:mem, lit(25, width: 32), width: 64)[63..56]
    loc_26_dat <= mem_read_expr(:mem, lit(26, width: 32), width: 64)
    loc_26_par <= mem_read_expr(:mem, lit(26, width: 32), width: 64)[63..56]
    loc_27_dat <= mem_read_expr(:mem, lit(27, width: 32), width: 64)
    loc_27_par <= mem_read_expr(:mem, lit(27, width: 32), width: 64)[63..56]
    loc_28_dat <= mem_read_expr(:mem, lit(28, width: 32), width: 64)
    loc_28_par <= mem_read_expr(:mem, lit(28, width: 32), width: 64)[63..56]
    loc_29_dat <= mem_read_expr(:mem, lit(29, width: 32), width: 64)
    loc_29_par <= mem_read_expr(:mem, lit(29, width: 32), width: 64)[63..56]
    loc_30_dat <= mem_read_expr(:mem, lit(30, width: 32), width: 64)
    loc_30_par <= mem_read_expr(:mem, lit(30, width: 32), width: 64)[63..56]
    loc_31_dat <= mem_read_expr(:mem, lit(31, width: 32), width: 64)
    loc_31_par <= mem_read_expr(:mem, lit(31, width: 32), width: 64)[63..56]
    loc_32_dat <= mem_read_expr(:mem, lit(32, width: 32), width: 64)
    loc_32_par <= mem_read_expr(:mem, lit(32, width: 32), width: 64)[63..56]
    loc_33_dat <= mem_read_expr(:mem, lit(33, width: 32), width: 64)
    loc_33_par <= mem_read_expr(:mem, lit(33, width: 32), width: 64)[63..56]
    loc_34_dat <= mem_read_expr(:mem, lit(34, width: 32), width: 64)
    loc_34_par <= mem_read_expr(:mem, lit(34, width: 32), width: 64)[63..56]
    loc_35_dat <= mem_read_expr(:mem, lit(35, width: 32), width: 64)
    loc_35_par <= mem_read_expr(:mem, lit(35, width: 32), width: 64)[63..56]
    loc_36_dat <= mem_read_expr(:mem, lit(36, width: 32), width: 64)
    loc_36_par <= mem_read_expr(:mem, lit(36, width: 32), width: 64)[63..56]
    loc_37_dat <= mem_read_expr(:mem, lit(37, width: 32), width: 64)
    loc_37_par <= mem_read_expr(:mem, lit(37, width: 32), width: 64)[63..56]
    loc_38_dat <= mem_read_expr(:mem, lit(38, width: 32), width: 64)
    loc_38_par <= mem_read_expr(:mem, lit(38, width: 32), width: 64)[63..56]
    loc_39_dat <= mem_read_expr(:mem, lit(39, width: 32), width: 64)
    loc_39_par <= mem_read_expr(:mem, lit(39, width: 32), width: 64)[63..56]
    loc_40_dat <= mem_read_expr(:mem, lit(40, width: 32), width: 64)
    loc_40_par <= mem_read_expr(:mem, lit(40, width: 32), width: 64)[63..56]
    loc_41_dat <= mem_read_expr(:mem, lit(41, width: 32), width: 64)
    loc_41_par <= mem_read_expr(:mem, lit(41, width: 32), width: 64)[63..56]
    loc_42_dat <= mem_read_expr(:mem, lit(42, width: 32), width: 64)
    loc_42_par <= mem_read_expr(:mem, lit(42, width: 32), width: 64)[63..56]
    loc_43_dat <= mem_read_expr(:mem, lit(43, width: 32), width: 64)
    loc_43_par <= mem_read_expr(:mem, lit(43, width: 32), width: 64)[63..56]
    loc_44_dat <= mem_read_expr(:mem, lit(44, width: 32), width: 64)
    loc_44_par <= mem_read_expr(:mem, lit(44, width: 32), width: 64)[63..56]
    loc_45_dat <= mem_read_expr(:mem, lit(45, width: 32), width: 64)
    loc_45_par <= mem_read_expr(:mem, lit(45, width: 32), width: 64)[63..56]
    loc_46_dat <= mem_read_expr(:mem, lit(46, width: 32), width: 64)
    loc_46_par <= mem_read_expr(:mem, lit(46, width: 32), width: 64)[63..56]
    loc_47_dat <= mem_read_expr(:mem, lit(47, width: 32), width: 64)
    loc_47_par <= mem_read_expr(:mem, lit(47, width: 32), width: 64)[63..56]
    loc_48_dat <= mem_read_expr(:mem, lit(48, width: 32), width: 64)
    loc_48_par <= mem_read_expr(:mem, lit(48, width: 32), width: 64)[63..56]
    loc_49_dat <= mem_read_expr(:mem, lit(49, width: 32), width: 64)
    loc_49_par <= mem_read_expr(:mem, lit(49, width: 32), width: 64)[63..56]
    loc_50_dat <= mem_read_expr(:mem, lit(50, width: 32), width: 64)
    loc_50_par <= mem_read_expr(:mem, lit(50, width: 32), width: 64)[63..56]
    loc_51_dat <= mem_read_expr(:mem, lit(51, width: 32), width: 64)
    loc_51_par <= mem_read_expr(:mem, lit(51, width: 32), width: 64)[63..56]
    loc_52_dat <= mem_read_expr(:mem, lit(52, width: 32), width: 64)
    loc_52_par <= mem_read_expr(:mem, lit(52, width: 32), width: 64)[63..56]
    loc_53_dat <= mem_read_expr(:mem, lit(53, width: 32), width: 64)
    loc_53_par <= mem_read_expr(:mem, lit(53, width: 32), width: 64)[63..56]
    loc_54_dat <= mem_read_expr(:mem, lit(54, width: 32), width: 64)
    loc_54_par <= mem_read_expr(:mem, lit(54, width: 32), width: 64)[63..56]
    loc_55_dat <= mem_read_expr(:mem, lit(55, width: 32), width: 64)
    loc_55_par <= mem_read_expr(:mem, lit(55, width: 32), width: 64)[63..56]
    loc_56_dat <= mem_read_expr(:mem, lit(56, width: 32), width: 64)
    loc_56_par <= mem_read_expr(:mem, lit(56, width: 32), width: 64)[63..56]
    loc_57_dat <= mem_read_expr(:mem, lit(57, width: 32), width: 64)
    loc_57_par <= mem_read_expr(:mem, lit(57, width: 32), width: 64)[63..56]
    loc_58_dat <= mem_read_expr(:mem, lit(58, width: 32), width: 64)
    loc_58_par <= mem_read_expr(:mem, lit(58, width: 32), width: 64)[63..56]
    loc_59_dat <= mem_read_expr(:mem, lit(59, width: 32), width: 64)
    loc_59_par <= mem_read_expr(:mem, lit(59, width: 32), width: 64)[63..56]
    loc_60_dat <= mem_read_expr(:mem, lit(60, width: 32), width: 64)
    loc_60_par <= mem_read_expr(:mem, lit(60, width: 32), width: 64)[63..56]
    loc_61_dat <= mem_read_expr(:mem, lit(61, width: 32), width: 64)
    loc_61_par <= mem_read_expr(:mem, lit(61, width: 32), width: 64)[63..56]
    loc_62_dat <= mem_read_expr(:mem, lit(62, width: 32), width: 64)
    loc_62_par <= mem_read_expr(:mem, lit(62, width: 32), width: 64)[63..56]
    mem_write_data <= w0_d_q.resize(64)
    do0 <= r0_d_q
    abst_scan_out <= abst_scan_in
    time_scan_out <= time_scan_in
    repr_scan_out <= repr_scan_in
    bo_pc_failout <= lit(0, width: 1)
    bo_pc_diagloop <= lit(0, width: 1)
    _unused_1 = cat(
      sg_0, abst_sl_thold_0, ary_nsl_thold_0, time_sl_thold_0, repr_sl_thold_0, scan_dis_dc_b,
      scan_diag_dc, ccflush_dc, clkoff_dc_b, d_mode_dc, mpw1_dc_b, mpw2_dc_b, delay_lclkr_dc,
      abist_di, abist_bw_odd, abist_bw_even, abist_wr_adr, abist_rd0_adr, wr_abst_act, rd0_abst_act,
      tc_lbist_ary_wrt_thru_dc, abist_ena_1, abist_g8t_rd0_comp_ena, abist_raw_dc_b, obs0_abist_cmp,
      rd0_act, tidn, lcb_bolt_sl_thold_0, pc_bo_enable_2, pc_bo_reset, pc_bo_unload, pc_bo_repair,
      pc_bo_shdata, pc_bo_select, tri_lcb_mpw1_dc_b, tri_lcb_mpw2_dc_b, tri_lcb_delay_lclkr_dc,
      tri_lcb_clkoff_dc_b, tri_lcb_act_dis_dc
    )
    unused <= reduce_or(_unused_1)
    tidn <= lit(0, width: 72)
  end
end
