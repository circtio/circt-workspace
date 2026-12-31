# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fpy_dp.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fpy_dp.v:35 (fixed configuration)
class FguFpyDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fpy_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_dectest
  input :tcu_muxtest
  output :scan_out
  input :mul_clken_rep0
  input :mul_clken_rep01
  input :spu_fgu_rs1_e, width: 64
  input :spu_fgu_rs2_e, width: 64
  input :fad_rs1_fmt_fx1_rep0, width: 64
  input :fad_rs2_fmt_fx1_rep0, width: 64
  input :fad_rs2_fmt_fx1_rep1, width: 64
  input :fac_xr_mode_fx1
  input :fac_rs1_sel_fx1, width: 5
  input :fac_rs2_sel_fx1, width: 4
  input :fac_8x16_rnd_fx3, width: 2
  input :fac_scff_sel_fx3, width: 4
  input :fac_accum_sel_fx3, width: 7
  input :fac_result_sel_fx4, width: 6
  input :fac_ma_result_en_fx4
  output :fgu_mul_result_fx5, width: 64
  output :fpy_sticky_dp_fx5
  output :fpy_sticky_sp_fx5
  output :fpy_fp_result_fx4_b63
  output :fpy_xicc_z_fx5, width: 2
  output :fgu_accum_b0_fx5

  wire :stop
  wire :test
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :i_spu_rs1_ff_scanin
  wire :i_spu_rs1_ff_scanout
  wire :spu_fgu_rs1_fx1, width: 64
  wire :i_spu_rs2_ff_scanin
  wire :i_spu_rs2_ff_scanout
  wire :spu_fgu_rs2_fx1, width: 64
  wire :rs2_fx1_ebf, width: 49
  wire :xr_mode_fx1_
  wire :xr_mode_fx1_bf, width: 2
  wire :tcu_muxtest_a_rep0
  wire :ma_result_ff, width: 64
  wire :rs1_fmt_a0, width: 13
  wire :rs1_fmt_a1, width: 19
  wire :rs1_fmt_a2, width: 19
  wire :rs1_fmt_a3, width: 19
  wire :be00, width: 5
  wire :be_pout, width: 32
  wire :be_hout, width: 32
  wire :be01, width: 5
  wire :be02, width: 5
  wire :be03, width: 5
  wire :be04, width: 5
  wire :be05, width: 5
  wire :be06, width: 5
  wire :be07, width: 5
  wire :be08, width: 5
  wire :be09, width: 5
  wire :be10, width: 5
  wire :be11, width: 5
  wire :be12, width: 5
  wire :be13, width: 5
  wire :be14, width: 5
  wire :be15, width: 5
  wire :be16, width: 5
  wire :be17, width: 5
  wire :be18, width: 5
  wire :be19, width: 5
  wire :be20, width: 5
  wire :be21, width: 5
  wire :be22, width: 5
  wire :be23, width: 5
  wire :be24, width: 5
  wire :be25, width: 5
  wire :be26, width: 5
  wire :be27, width: 5
  wire :be28, width: 5
  wire :be29, width: 5
  wire :be30, width: 5
  wire :be31, width: 5
  wire :i_be32_unused, width: 6
  wire :be32_b0
  wire :rs2_3x_fx1, width: 65
  wire :i_3x_ff_scanin
  wire :i_3x_ff_scanout
  wire :rs2_3x_ff, width: 65
  wire :rs2_3x, width: 65
  wire :i_a3_be_ff_scanin
  wire :i_a3_be_ff_scanout
  wire :a3_xr_mode_fx2_
  wire :be_pout_ff, width: 32
  wire :be_ff08, width: 5
  wire :be_ff07, width: 5
  wire :be_ff06, width: 5
  wire :be_ff05, width: 5
  wire :be_ff04, width: 5
  wire :be_ff03, width: 5
  wire :be_ff02, width: 5
  wire :be_ff01, width: 5
  wire :be_ff00, width: 5
  wire :be_hout_ff, width: 32
  wire :rs2_fx1_ebf3, width: 49
  wire :i_a3_rs2_ff_scanin
  wire :i_a3_rs2_ff_scanout
  wire :a3_rs2_ff, width: 64
  wire :a3_rs2, width: 64
  wire :a3_rs2_, width: 64
  wire :bm00, width: 68
  wire :bm01, width: 69
  wire :bm02, width: 69
  wire :bm03, width: 69
  wire :bm04, width: 69
  wire :bm05, width: 69
  wire :bm06, width: 69
  wire :bm07, width: 69
  wire :bm08, width: 69
  wire :a3_csa1_1_c, width: 69
  wire :a3_csa1_1_s, width: 71
  wire :a3_csa1_2_c, width: 69
  wire :a3_csa1_2_s, width: 73
  wire :a3_csa1_3_c, width: 69
  wire :a3_csa1_3_s, width: 73
  wire :a3_csa2_1_c, width: 73
  wire :a3_csa2_1_s, width: 83
  wire :a3_csa2_2_c, width: 69
  wire :a3_csa2_2_s, width: 81
  wire :a3_csa3_1_unused
  wire :a3_csa3_1_c, width: 81
  wire :a3_csa3_1_s, width: 83
  wire :i_a3_s_ff_a_scanin
  wire :i_a3_s_ff_a_scanout
  wire :a3_csa3_1_s_ff, width: 83
  wire :i_a3_s_ff_b_scanin
  wire :i_a3_s_ff_b_scanout
  wire :i_a3_c_ff_a_scanin
  wire :i_a3_c_ff_a_scanout
  wire :a3_csa3_1_c_ff, width: 81
  wire :i_a3_c_ff_b_scanin
  wire :i_a3_c_ff_b_scanout
  wire :a2_csa2_3_s, width: 85
  wire :a32_xr4_1, width: 99
  wire :i_a32_x_ff_a_scanin
  wire :i_a32_x_ff_a_scanout
  wire :a32_xr_ff, width: 99
  wire :i_a32_x_ff_b_scanin
  wire :i_a32_x_ff_b_scanout
  wire :i_a2_be_ff_a_scanin
  wire :i_a2_be_ff_a_scanout
  wire :a2_xr_mode_fx2_
  wire :be_ff17, width: 5
  wire :be_ff16, width: 5
  wire :i_a2_be_ff_b_scanin
  wire :i_a2_be_ff_b_scanout
  wire :be_ff15, width: 5
  wire :be_ff14, width: 5
  wire :be_ff13, width: 5
  wire :be_ff12, width: 5
  wire :be_ff11, width: 5
  wire :be_ff10, width: 5
  wire :be_ff09, width: 5
  wire :rs2_fx1_ebf2, width: 33
  wire :i_a2_rs2_ff_scanin
  wire :i_a2_rs2_ff_scanout
  wire :a2_rs2_ff, width: 64
  wire :a2_rs2, width: 64
  wire :a2_rs2_, width: 64
  wire :bm09, width: 69
  wire :bm10, width: 69
  wire :bm11, width: 69
  wire :bm12, width: 69
  wire :bm13, width: 69
  wire :bm14, width: 69
  wire :bm15, width: 69
  wire :bm16, width: 69
  wire :bm17, width: 69
  wire :a2_csa1_4_c, width: 69
  wire :a2_csa1_4_s, width: 73
  wire :a2_csa1_5_c, width: 69
  wire :a2_csa1_5_s, width: 73
  wire :a2_csa1_6_c, width: 69
  wire :a2_csa1_6_s, width: 73
  wire :a2_csa2_3_c, width: 73
  wire :a2_csa2_4_c, width: 69
  wire :a2_csa2_4_s, width: 81
  wire :a2_csa3_2_unused
  wire :a2_csa3_2_c, width: 81
  wire :a2_csa3_2_s, width: 85
  wire :i_a2_s_ff_a_scanin
  wire :i_a2_s_ff_a_scanout
  wire :a2_csa3_2_s_ff, width: 85
  wire :i_a2_s_ff_b_scanin
  wire :i_a2_s_ff_b_scanout
  wire :i_a2_c_ff_a_scanin
  wire :i_a2_c_ff_a_scanout
  wire :a2_csa3_2_c_ff, width: 81
  wire :i_a2_c_ff_b_scanin
  wire :i_a2_c_ff_b_scanout
  wire :i_a1_be_ff_scanin
  wire :i_a1_be_ff_scanout
  wire :a1_xr_mode_fx2_
  wire :be_ff26, width: 5
  wire :be_ff25, width: 5
  wire :be_ff24, width: 5
  wire :be_ff23, width: 5
  wire :be_ff22, width: 5
  wire :be_ff21, width: 5
  wire :be_ff20, width: 5
  wire :be_ff19, width: 5
  wire :be_ff18, width: 5
  wire :rs2_fx1_ebf1, width: 17
  wire :i_a1_rs2_ff_scanin
  wire :i_a1_rs2_ff_scanout
  wire :a1_rs2_ff, width: 64
  wire :a1_rs2, width: 64
  wire :a1_rs2_, width: 64
  wire :bm18, width: 69
  wire :bm19, width: 69
  wire :bm20, width: 69
  wire :bm21, width: 69
  wire :bm22, width: 69
  wire :bm23, width: 69
  wire :bm24, width: 69
  wire :bm25, width: 69
  wire :bm26, width: 69
  wire :a1_csa1_7_c, width: 69
  wire :a1_csa1_7_s, width: 73
  wire :a1_csa1_8_c, width: 69
  wire :a1_csa1_8_s, width: 73
  wire :a1_csa1_9_c, width: 69
  wire :a1_csa1_9_s, width: 73
  wire :a1_csa2_5_c, width: 73
  wire :a1_csa2_5_s, width: 85
  wire :a1_csa2_6_c, width: 69
  wire :a1_csa2_6_s, width: 81
  wire :a1_csa3_3_unused
  wire :a1_csa3_3_c, width: 81
  wire :a1_csa3_3_s, width: 85
  wire :i_a1_s_ff_a_scanin
  wire :i_a1_s_ff_a_scanout
  wire :a1_csa3_3_s_ff, width: 85
  wire :i_a1_s_ff_b_scanin
  wire :i_a1_s_ff_b_scanout
  wire :i_a1_c_ff_a_scanin
  wire :i_a1_c_ff_a_scanout
  wire :a1_csa3_3_c_ff, width: 81
  wire :i_a1_c_ff_b_scanin
  wire :i_a1_c_ff_b_scanout
  wire :a0_xr_in, width: 73
  wire :a10_xr4_2, width: 91
  wire :i_a10_x_ff_a_scanin
  wire :i_a10_x_ff_a_scanout
  wire :a10_xr_ff, width: 91
  wire :i_a10_x_ff_b_scanin
  wire :i_a10_x_ff_b_scanout
  wire :i_a0_be_ff_scanin
  wire :i_a0_be_ff_scanout
  wire :a0_xr_mode_fx2_
  wire :be_ff32_b0
  wire :be_ff31, width: 5
  wire :be_ff30, width: 5
  wire :be_ff29, width: 5
  wire :be_ff28, width: 5
  wire :be_ff27, width: 5
  wire :rs2_fx1_ebf0, width: 17
  wire :i_a0_rs2_ff_scanin
  wire :i_a0_rs2_ff_scanout
  wire :a0_rs2_ff, width: 64
  wire :a0_rs2, width: 64
  wire :a0_rs2_, width: 64
  wire :bm27, width: 69
  wire :bm28, width: 69
  wire :bm29, width: 69
  wire :bm30, width: 69
  wire :bm31, width: 68
  wire :bm32, width: 74
  wire :a0_csa2_7_c, width: 69
  wire :a0_csa2_7_s, width: 73
  wire :a0_csa2_8_c, width: 68
  wire :a0_csa2_8_s, width: 78
  wire :a0_csa3_4_unused
  wire :a0_csa3_4_c, width: 74
  wire :a0_csa3_4_s, width: 84
  wire :i_a0_s_ff_a_scanin
  wire :i_a0_s_ff_a_scanout
  wire :a0_csa3_4_s_ff, width: 84
  wire :i_a0_s_ff_b_scanin
  wire :i_a0_s_ff_b_scanout
  wire :i_a0_c_ff_a_scanin
  wire :i_a0_c_ff_a_scanout
  wire :a0_csa3_4_c_ff, width: 74
  wire :i_a0_c_ff_b_scanin
  wire :i_a0_c_ff_b_scanout
  wire :accum_sel_fx4, width: 5
  wire :accum_sel_fx4_b0
  wire :a4_8x16csa4_1_unused
  wire :a4_8x16csa4_1_c, width: 30
  wire :a4_8x16csa4_1_s, width: 32
  wire :a4_8x16csa4_2_unused
  wire :a4_8x16csa4_2_c, width: 30
  wire :a4_8x16csa4_2_s, width: 32
  wire :a4_8x16csa4_3_unused
  wire :a4_8x16csa4_3_c, width: 30
  wire :a4_8x16csa4_3_s, width: 32
  wire :a4_8x16csa4_4_unused
  wire :a4_8x16csa4_4_c, width: 30
  wire :a4_8x16csa4_4_s, width: 32
  wire :a4_xr5_1, width: 127
  wire :a4_csa4_1b_cout
  wire :a4_csa4_1a_unused
  wire :a4_csa4_1_c, width: 99
  wire :a4_csa4_1_s, width: 101
  wire :a4_csa4_2_unused
  wire :a4_csa4_2_c, width: 92
  wire :a4_csa4_2_s, width: 102
  wire :a4_csa5_1b_cout
  wire :a4_csa5_1a_unused
  wire :a4_csa5_1_c, width: 128
  wire :a4_csa5_1_s, width: 136
  wire :i_a4_s_lo_ff_scanin
  wire :i_a4_s_lo_ff_scanout
  wire :a4_csa5_1_s_ff, width: 136
  wire :i_a4_s_hi_ff_scanin
  wire :i_a4_s_hi_ff_scanout
  wire :i_a4_c_lo_ff_scanin
  wire :i_a4_c_lo_ff_scanout
  wire :a4_csa5_1_c_ff, width: 133
  wire :i_a4_c_hi_ff_scanin
  wire :i_a4_c_hi_ff_scanout
  wire :accum_ff, width: 136
  wire :xr_fx4, width: 127
  wire :i_accum_ff0_scanin
  wire :i_accum_ff0_scanout
  wire :fya_add_result, width: 136
  wire :i_accum_ff1_scanin
  wire :i_accum_ff1_scanout
  wire :i_accum_sel_b1_ff_scanin
  wire :i_accum_sel_b1_ff_scanout
  wire :accum_sel_fx4_b1, width: 4
  wire :fya_sticky_dp
  wire :fya_sticky_sp
  wire :fya_xicc_z, width: 2
  wire :i_fx5_ff_scanin
  wire :i_fx5_ff_scanout
  wire :i_ma_result_ff_scanin
  wire :i_ma_result_ff_scanout
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :i_spu_rs1_ff_dout, width: 64
  wire :i_spu_rs2_ff_dout, width: 64
  wire :i_rs2_fx1_ebuf_din, width: 4
  wire :i_rs2_fx1_ebuf_dout, width: 4
  wire :i_xr_mode_fx1_buf_din, width: 2
  wire :i_xr_mode_fx1_buf_dout, width: 2
  wire :i_rs1_fmt_mux_din0, width: 69
  wire :i_rs1_fmt_mux_din1, width: 69
  wire :i_rs1_fmt_mux_din2, width: 69
  wire :i_rs1_fmt_mux_din3, width: 69
  wire :i_rs1_fmt_mux_din4, width: 69
  wire :i_rs1_fmt_mux_din5, width: 69
  wire :i_rs1_fmt_mux_sel0
  wire :i_rs1_fmt_mux_sel1
  wire :i_rs1_fmt_mux_sel2
  wire :i_rs1_fmt_mux_sel3
  wire :i_rs1_fmt_mux_sel4
  wire :i_rs1_fmt_mux_dout, width: 69
  wire :i_be00_din, width: 3
  wire :i_be00_xr_mode
  wire :i_be00_dout, width: 5
  wire :i_be00_pout
  wire :i_be00_hout
  wire :i_be01_din, width: 3
  wire :i_be01_xr_mode
  wire :i_be01_dout, width: 5
  wire :i_be01_pout
  wire :i_be01_hout
  wire :i_be02_din, width: 3
  wire :i_be02_xr_mode
  wire :i_be02_dout, width: 5
  wire :i_be02_pout
  wire :i_be02_hout
  wire :i_be03_din, width: 3
  wire :i_be03_xr_mode
  wire :i_be03_dout, width: 5
  wire :i_be03_pout
  wire :i_be03_hout
  wire :i_be04_din, width: 3
  wire :i_be04_xr_mode
  wire :i_be04_dout, width: 5
  wire :i_be04_pout
  wire :i_be04_hout
  wire :i_be05_din, width: 3
  wire :i_be05_xr_mode
  wire :i_be05_dout, width: 5
  wire :i_be05_pout
  wire :i_be05_hout
  wire :i_be06_din, width: 3
  wire :i_be06_xr_mode
  wire :i_be06_dout, width: 5
  wire :i_be06_pout
  wire :i_be06_hout
  wire :i_be07_din, width: 3
  wire :i_be07_xr_mode
  wire :i_be07_dout, width: 5
  wire :i_be07_pout
  wire :i_be07_hout
  wire :i_be08_din, width: 3
  wire :i_be08_xr_mode
  wire :i_be08_dout, width: 5
  wire :i_be08_pout
  wire :i_be08_hout
  wire :i_be09_din, width: 3
  wire :i_be09_xr_mode
  wire :i_be09_dout, width: 5
  wire :i_be09_pout
  wire :i_be09_hout
  wire :i_be10_din, width: 3
  wire :i_be10_xr_mode
  wire :i_be10_dout, width: 5
  wire :i_be10_pout
  wire :i_be10_hout
  wire :i_be11_din, width: 3
  wire :i_be11_xr_mode
  wire :i_be11_dout, width: 5
  wire :i_be11_pout
  wire :i_be11_hout
  wire :i_be12_din, width: 3
  wire :i_be12_xr_mode
  wire :i_be12_dout, width: 5
  wire :i_be12_pout
  wire :i_be12_hout
  wire :i_be13_din, width: 3
  wire :i_be13_xr_mode
  wire :i_be13_dout, width: 5
  wire :i_be13_pout
  wire :i_be13_hout
  wire :i_be14_din, width: 3
  wire :i_be14_xr_mode
  wire :i_be14_dout, width: 5
  wire :i_be14_pout
  wire :i_be14_hout
  wire :i_be15_din, width: 3
  wire :i_be15_xr_mode
  wire :i_be15_dout, width: 5
  wire :i_be15_pout
  wire :i_be15_hout
  wire :i_be16_din, width: 3
  wire :i_be16_xr_mode
  wire :i_be16_dout, width: 5
  wire :i_be16_pout
  wire :i_be16_hout
  wire :i_be17_din, width: 3
  wire :i_be17_xr_mode
  wire :i_be17_dout, width: 5
  wire :i_be17_pout
  wire :i_be17_hout
  wire :i_be18_din, width: 3
  wire :i_be18_xr_mode
  wire :i_be18_dout, width: 5
  wire :i_be18_pout
  wire :i_be18_hout
  wire :i_be19_din, width: 3
  wire :i_be19_xr_mode
  wire :i_be19_dout, width: 5
  wire :i_be19_pout
  wire :i_be19_hout
  wire :i_be20_din, width: 3
  wire :i_be20_xr_mode
  wire :i_be20_dout, width: 5
  wire :i_be20_pout
  wire :i_be20_hout
  wire :i_be21_din, width: 3
  wire :i_be21_xr_mode
  wire :i_be21_dout, width: 5
  wire :i_be21_pout
  wire :i_be21_hout
  wire :i_be22_din, width: 3
  wire :i_be22_xr_mode
  wire :i_be22_dout, width: 5
  wire :i_be22_pout
  wire :i_be22_hout
  wire :i_be23_din, width: 3
  wire :i_be23_xr_mode
  wire :i_be23_dout, width: 5
  wire :i_be23_pout
  wire :i_be23_hout
  wire :i_be24_din, width: 3
  wire :i_be24_xr_mode
  wire :i_be24_dout, width: 5
  wire :i_be24_pout
  wire :i_be24_hout
  wire :i_be25_din, width: 3
  wire :i_be25_xr_mode
  wire :i_be25_dout, width: 5
  wire :i_be25_pout
  wire :i_be25_hout
  wire :i_be26_din, width: 3
  wire :i_be26_xr_mode
  wire :i_be26_dout, width: 5
  wire :i_be26_pout
  wire :i_be26_hout
  wire :i_be27_din, width: 3
  wire :i_be27_xr_mode
  wire :i_be27_dout, width: 5
  wire :i_be27_pout
  wire :i_be27_hout
  wire :i_be28_din, width: 3
  wire :i_be28_xr_mode
  wire :i_be28_dout, width: 5
  wire :i_be28_pout
  wire :i_be28_hout
  wire :i_be29_din, width: 3
  wire :i_be29_xr_mode
  wire :i_be29_dout, width: 5
  wire :i_be29_pout
  wire :i_be29_hout
  wire :i_be30_din, width: 3
  wire :i_be30_xr_mode
  wire :i_be30_dout, width: 5
  wire :i_be30_pout
  wire :i_be30_hout
  wire :i_be31_din, width: 3
  wire :i_be31_xr_mode
  wire :i_be31_dout, width: 5
  wire :i_be31_pout
  wire :i_be31_hout
  wire :i_be32_din, width: 3
  wire :i_be32_xr_mode
  wire :i_be32_dout, width: 5
  wire :i_be32_pout
  wire :i_be32_hout
  wire :i_3x_xor_din0, width: 63
  wire :i_3x_xor_din1, width: 63
  wire :i_3x_xor_dout, width: 63
  wire :i_3x_ff_dout, width: 65
  wire :i_3x_buf_dout, width: 65
  wire :i_a3_be_ff_din, width: 63
  wire :i_a3_be_ff_dout, width: 63
  wire :i_a3_rs2_fx1_ebuf_din, width: 3
  wire :i_a3_rs2_fx1_ebuf_dout, width: 3
  wire :i_a3_rs2_ff_din0, width: 64
  wire :i_a3_rs2_ff_din1, width: 64
  wire :i_a3_rs2_ff_din2, width: 64
  wire :i_a3_rs2_ff_sel0
  wire :i_a3_rs2_ff_sel1
  wire :i_a3_rs2_ff_sel2
  wire :i_a3_rs2_ff_sel3
  wire :i_a3_rs2_ff_dout, width: 64
  wire :i_a3_rs2_buf_dout, width: 64
  wire :i_a3_rs2_inv_dout, width: 64
  wire :i_a3_bm_00_din0, width: 65
  wire :i_a3_bm_00_sel0
  wire :i_a3_bm_00_din1, width: 65
  wire :i_a3_bm_00_sel1
  wire :i_a3_bm_00_din2, width: 65
  wire :i_a3_bm_00_sel2
  wire :i_a3_bm_00_din3, width: 65
  wire :i_a3_bm_00_sel3
  wire :i_a3_bm_00_sel4
  wire :i_a3_bm_00_dout, width: 65
  wire :i_a3_bm_01_din0, width: 65
  wire :i_a3_bm_01_sel0
  wire :i_a3_bm_01_din1, width: 65
  wire :i_a3_bm_01_sel1
  wire :i_a3_bm_01_din2, width: 65
  wire :i_a3_bm_01_sel2
  wire :i_a3_bm_01_din3, width: 65
  wire :i_a3_bm_01_sel3
  wire :i_a3_bm_01_sel4
  wire :i_a3_bm_01_dout, width: 65
  wire :i_a3_bm_02_din0, width: 65
  wire :i_a3_bm_02_sel0
  wire :i_a3_bm_02_din1, width: 65
  wire :i_a3_bm_02_sel1
  wire :i_a3_bm_02_din2, width: 65
  wire :i_a3_bm_02_sel2
  wire :i_a3_bm_02_din3, width: 65
  wire :i_a3_bm_02_sel3
  wire :i_a3_bm_02_sel4
  wire :i_a3_bm_02_dout, width: 65
  wire :i_a3_bm_03_din0, width: 65
  wire :i_a3_bm_03_sel0
  wire :i_a3_bm_03_din1, width: 65
  wire :i_a3_bm_03_sel1
  wire :i_a3_bm_03_din2, width: 65
  wire :i_a3_bm_03_sel2
  wire :i_a3_bm_03_din3, width: 65
  wire :i_a3_bm_03_sel3
  wire :i_a3_bm_03_sel4
  wire :i_a3_bm_03_dout, width: 65
  wire :i_a3_bm_04_din0, width: 65
  wire :i_a3_bm_04_sel0
  wire :i_a3_bm_04_din1, width: 65
  wire :i_a3_bm_04_sel1
  wire :i_a3_bm_04_din2, width: 65
  wire :i_a3_bm_04_sel2
  wire :i_a3_bm_04_din3, width: 65
  wire :i_a3_bm_04_sel3
  wire :i_a3_bm_04_sel4
  wire :i_a3_bm_04_dout, width: 65
  wire :i_a3_bm_05_din0, width: 65
  wire :i_a3_bm_05_sel0
  wire :i_a3_bm_05_din1, width: 65
  wire :i_a3_bm_05_sel1
  wire :i_a3_bm_05_din2, width: 65
  wire :i_a3_bm_05_sel2
  wire :i_a3_bm_05_din3, width: 65
  wire :i_a3_bm_05_sel3
  wire :i_a3_bm_05_sel4
  wire :i_a3_bm_05_dout, width: 65
  wire :i_a3_bm_06_din0, width: 65
  wire :i_a3_bm_06_sel0
  wire :i_a3_bm_06_din1, width: 65
  wire :i_a3_bm_06_sel1
  wire :i_a3_bm_06_din2, width: 65
  wire :i_a3_bm_06_sel2
  wire :i_a3_bm_06_din3, width: 65
  wire :i_a3_bm_06_sel3
  wire :i_a3_bm_06_sel4
  wire :i_a3_bm_06_dout, width: 65
  wire :i_a3_bm_07_din0, width: 65
  wire :i_a3_bm_07_sel0
  wire :i_a3_bm_07_din1, width: 65
  wire :i_a3_bm_07_sel1
  wire :i_a3_bm_07_din2, width: 65
  wire :i_a3_bm_07_sel2
  wire :i_a3_bm_07_din3, width: 65
  wire :i_a3_bm_07_sel3
  wire :i_a3_bm_07_sel4
  wire :i_a3_bm_07_dout, width: 65
  wire :i_a3_bm_08_din0, width: 65
  wire :i_a3_bm_08_sel0
  wire :i_a3_bm_08_din1, width: 65
  wire :i_a3_bm_08_sel1
  wire :i_a3_bm_08_din2, width: 65
  wire :i_a3_bm_08_sel2
  wire :i_a3_bm_08_din3, width: 65
  wire :i_a3_bm_08_sel3
  wire :i_a3_bm_08_sel4
  wire :i_a3_bm_08_dout, width: 65
  wire :a3_csa1_1_i0, width: 69
  wire :a3_csa1_1_i2, width: 69
  wire :a3_csa1_1_carry, width: 69
  wire :a3_csa1_1_sum, width: 69
  wire :a3_csa1_2_i0, width: 69
  wire :a3_csa1_2_i2, width: 69
  wire :a3_csa1_2_carry, width: 69
  wire :a3_csa1_2_sum, width: 69
  wire :a3_csa1_3_i0, width: 69
  wire :a3_csa1_3_i2, width: 69
  wire :a3_csa1_3_carry, width: 69
  wire :a3_csa1_3_sum, width: 69
  wire :a3_csa2_1_i0, width: 73
  wire :a3_csa2_1_i2, width: 73
  wire :a3_csa2_1_carry, width: 73
  wire :a3_csa2_1_sum, width: 73
  wire :a3_csa2_2_i0, width: 69
  wire :a3_csa2_2_i2, width: 69
  wire :a3_csa2_2_carry, width: 69
  wire :a3_csa2_2_sum, width: 69
  wire :a3_csa3_1_i0, width: 81
  wire :a3_csa3_1_i1, width: 81
  wire :a3_csa3_1_i2, width: 81
  wire :a3_csa3_1_cin
  wire :a3_csa3_1_carry, width: 81
  wire :a3_csa3_1_sum, width: 81
  wire :i_a3_s_ff_a_din, width: 39
  wire :i_a3_s_ff_a_dout, width: 39
  wire :i_a3_s_ff_b_din, width: 44
  wire :i_a3_s_ff_b_dout, width: 44
  wire :i_a3_c_ff_a_din, width: 37
  wire :i_a3_c_ff_a_dout, width: 37
  wire :i_a3_c_ff_b_din, width: 44
  wire :i_a3_c_ff_b_dout, width: 44
  wire :a32_xor4_1_din0, width: 63
  wire :a32_xor4_1_din1, width: 63
  wire :a32_xor4_1_dout, width: 63
  wire :i_a32_x_ff_a_din, width: 44
  wire :i_a32_x_ff_a_dout, width: 44
  wire :i_a32_x_ff_b_din, width: 44
  wire :i_a32_x_ff_b_dout, width: 44
  wire :i_a2_be_ff_a_din, width: 31
  wire :i_a2_be_ff_a_dout, width: 31
  wire :i_a2_be_ff_b_din, width: 44
  wire :i_a2_be_ff_b_dout, width: 44
  wire :i_a2_rs2_fx1_ebuf_din, width: 3
  wire :i_a2_rs2_fx1_ebuf_dout, width: 3
  wire :i_a2_rs2_ff_din0, width: 64
  wire :i_a2_rs2_ff_din1, width: 64
  wire :i_a2_rs2_ff_din2, width: 64
  wire :i_a2_rs2_ff_sel0
  wire :i_a2_rs2_ff_sel1
  wire :i_a2_rs2_ff_sel2
  wire :i_a2_rs2_ff_sel3
  wire :i_a2_rs2_ff_dout, width: 64
  wire :i_a2_rs2_buf_dout, width: 64
  wire :i_a2_rs2_inv_dout, width: 64
  wire :i_a2_bm_09_din0, width: 65
  wire :i_a2_bm_09_sel0
  wire :i_a2_bm_09_din1, width: 65
  wire :i_a2_bm_09_sel1
  wire :i_a2_bm_09_din2, width: 65
  wire :i_a2_bm_09_sel2
  wire :i_a2_bm_09_din3, width: 65
  wire :i_a2_bm_09_sel3
  wire :i_a2_bm_09_sel4
  wire :i_a2_bm_09_dout, width: 65
  wire :i_a2_bm_10_din0, width: 65
  wire :i_a2_bm_10_sel0
  wire :i_a2_bm_10_din1, width: 65
  wire :i_a2_bm_10_sel1
  wire :i_a2_bm_10_din2, width: 65
  wire :i_a2_bm_10_sel2
  wire :i_a2_bm_10_din3, width: 65
  wire :i_a2_bm_10_sel3
  wire :i_a2_bm_10_sel4
  wire :i_a2_bm_10_dout, width: 65
  wire :i_a2_bm_11_din0, width: 65
  wire :i_a2_bm_11_sel0
  wire :i_a2_bm_11_din1, width: 65
  wire :i_a2_bm_11_sel1
  wire :i_a2_bm_11_din2, width: 65
  wire :i_a2_bm_11_sel2
  wire :i_a2_bm_11_din3, width: 65
  wire :i_a2_bm_11_sel3
  wire :i_a2_bm_11_sel4
  wire :i_a2_bm_11_dout, width: 65
  wire :i_a2_bm_12_din0, width: 65
  wire :i_a2_bm_12_sel0
  wire :i_a2_bm_12_din1, width: 65
  wire :i_a2_bm_12_sel1
  wire :i_a2_bm_12_din2, width: 65
  wire :i_a2_bm_12_sel2
  wire :i_a2_bm_12_din3, width: 65
  wire :i_a2_bm_12_sel3
  wire :i_a2_bm_12_sel4
  wire :i_a2_bm_12_dout, width: 65
  wire :i_a2_bm_13_din0, width: 65
  wire :i_a2_bm_13_sel0
  wire :i_a2_bm_13_din1, width: 65
  wire :i_a2_bm_13_sel1
  wire :i_a2_bm_13_din2, width: 65
  wire :i_a2_bm_13_sel2
  wire :i_a2_bm_13_din3, width: 65
  wire :i_a2_bm_13_sel3
  wire :i_a2_bm_13_sel4
  wire :i_a2_bm_13_dout, width: 65
  wire :i_a2_bm_14_din0, width: 65
  wire :i_a2_bm_14_sel0
  wire :i_a2_bm_14_din1, width: 65
  wire :i_a2_bm_14_sel1
  wire :i_a2_bm_14_din2, width: 65
  wire :i_a2_bm_14_sel2
  wire :i_a2_bm_14_din3, width: 65
  wire :i_a2_bm_14_sel3
  wire :i_a2_bm_14_sel4
  wire :i_a2_bm_14_dout, width: 65
  wire :i_a2_bm_15_din0, width: 65
  wire :i_a2_bm_15_sel0
  wire :i_a2_bm_15_din1, width: 65
  wire :i_a2_bm_15_sel1
  wire :i_a2_bm_15_din2, width: 65
  wire :i_a2_bm_15_sel2
  wire :i_a2_bm_15_din3, width: 65
  wire :i_a2_bm_15_sel3
  wire :i_a2_bm_15_sel4
  wire :i_a2_bm_15_dout, width: 65
  wire :i_a2_bm_16_din0, width: 65
  wire :i_a2_bm_16_sel0
  wire :i_a2_bm_16_din1, width: 65
  wire :i_a2_bm_16_sel1
  wire :i_a2_bm_16_din2, width: 65
  wire :i_a2_bm_16_sel2
  wire :i_a2_bm_16_din3, width: 65
  wire :i_a2_bm_16_sel3
  wire :i_a2_bm_16_sel4
  wire :i_a2_bm_16_dout, width: 65
  wire :i_a2_bm_17_din0, width: 65
  wire :i_a2_bm_17_sel0
  wire :i_a2_bm_17_din1, width: 65
  wire :i_a2_bm_17_sel1
  wire :i_a2_bm_17_din2, width: 65
  wire :i_a2_bm_17_sel2
  wire :i_a2_bm_17_din3, width: 65
  wire :i_a2_bm_17_sel3
  wire :i_a2_bm_17_sel4
  wire :i_a2_bm_17_dout, width: 65
  wire :a2_csa1_4_i0, width: 69
  wire :a2_csa1_4_i2, width: 69
  wire :a2_csa1_4_carry, width: 69
  wire :a2_csa1_4_sum, width: 69
  wire :a2_csa1_5_i0, width: 69
  wire :a2_csa1_5_i2, width: 69
  wire :a2_csa1_5_carry, width: 69
  wire :a2_csa1_5_sum, width: 69
  wire :a2_csa1_6_i0, width: 69
  wire :a2_csa1_6_i2, width: 69
  wire :a2_csa1_6_carry, width: 69
  wire :a2_csa1_6_sum, width: 69
  wire :a2_csa2_3_i0, width: 73
  wire :a2_csa2_3_i2, width: 73
  wire :a2_csa2_3_carry, width: 73
  wire :a2_csa2_3_sum, width: 73
  wire :a2_csa2_4_i0, width: 69
  wire :a2_csa2_4_i2, width: 69
  wire :a2_csa2_4_carry, width: 69
  wire :a2_csa2_4_sum, width: 69
  wire :a2_csa3_2_i0, width: 81
  wire :a2_csa3_2_i1, width: 81
  wire :a2_csa3_2_i2, width: 81
  wire :a2_csa3_2_cin
  wire :a2_csa3_2_carry, width: 81
  wire :a2_csa3_2_sum, width: 81
  wire :i_a2_s_ff_a_din, width: 41
  wire :i_a2_s_ff_a_dout, width: 41
  wire :i_a2_s_ff_b_din, width: 44
  wire :i_a2_s_ff_b_dout, width: 44
  wire :i_a2_c_ff_a_din, width: 37
  wire :i_a2_c_ff_a_dout, width: 37
  wire :i_a2_c_ff_b_din, width: 44
  wire :i_a2_c_ff_b_dout, width: 44
  wire :i_a1_be_ff_din, width: 64
  wire :i_a1_be_ff_dout, width: 64
  wire :i_a1_rs2_fx1_ebuf_din, width: 2
  wire :i_a1_rs2_fx1_ebuf_dout, width: 2
  wire :i_a1_rs2_ff_din0, width: 64
  wire :i_a1_rs2_ff_din1, width: 64
  wire :i_a1_rs2_ff_sel0
  wire :i_a1_rs2_ff_sel1
  wire :i_a1_rs2_ff_sel2
  wire :i_a1_rs2_ff_dout, width: 64
  wire :i_a1_rs2_buf_dout, width: 64
  wire :i_a1_rs2_inv_dout, width: 64
  wire :i_a1_bm_18_din0, width: 65
  wire :i_a1_bm_18_sel0
  wire :i_a1_bm_18_din1, width: 65
  wire :i_a1_bm_18_sel1
  wire :i_a1_bm_18_din2, width: 65
  wire :i_a1_bm_18_sel2
  wire :i_a1_bm_18_din3, width: 65
  wire :i_a1_bm_18_sel3
  wire :i_a1_bm_18_sel4
  wire :i_a1_bm_18_dout, width: 65
  wire :i_a1_bm_19_din0, width: 65
  wire :i_a1_bm_19_sel0
  wire :i_a1_bm_19_din1, width: 65
  wire :i_a1_bm_19_sel1
  wire :i_a1_bm_19_din2, width: 65
  wire :i_a1_bm_19_sel2
  wire :i_a1_bm_19_din3, width: 65
  wire :i_a1_bm_19_sel3
  wire :i_a1_bm_19_sel4
  wire :i_a1_bm_19_dout, width: 65
  wire :i_a1_bm_20_din0, width: 65
  wire :i_a1_bm_20_sel0
  wire :i_a1_bm_20_din1, width: 65
  wire :i_a1_bm_20_sel1
  wire :i_a1_bm_20_din2, width: 65
  wire :i_a1_bm_20_sel2
  wire :i_a1_bm_20_din3, width: 65
  wire :i_a1_bm_20_sel3
  wire :i_a1_bm_20_sel4
  wire :i_a1_bm_20_dout, width: 65
  wire :i_a1_bm_21_din0, width: 65
  wire :i_a1_bm_21_sel0
  wire :i_a1_bm_21_din1, width: 65
  wire :i_a1_bm_21_sel1
  wire :i_a1_bm_21_din2, width: 65
  wire :i_a1_bm_21_sel2
  wire :i_a1_bm_21_din3, width: 65
  wire :i_a1_bm_21_sel3
  wire :i_a1_bm_21_sel4
  wire :i_a1_bm_21_dout, width: 65
  wire :i_a1_bm_22_din0, width: 65
  wire :i_a1_bm_22_sel0
  wire :i_a1_bm_22_din1, width: 65
  wire :i_a1_bm_22_sel1
  wire :i_a1_bm_22_din2, width: 65
  wire :i_a1_bm_22_sel2
  wire :i_a1_bm_22_din3, width: 65
  wire :i_a1_bm_22_sel3
  wire :i_a1_bm_22_sel4
  wire :i_a1_bm_22_dout, width: 65
  wire :i_a1_bm_23_din0, width: 65
  wire :i_a1_bm_23_sel0
  wire :i_a1_bm_23_din1, width: 65
  wire :i_a1_bm_23_sel1
  wire :i_a1_bm_23_din2, width: 65
  wire :i_a1_bm_23_sel2
  wire :i_a1_bm_23_din3, width: 65
  wire :i_a1_bm_23_sel3
  wire :i_a1_bm_23_sel4
  wire :i_a1_bm_23_dout, width: 65
  wire :i_a1_bm_24_din0, width: 65
  wire :i_a1_bm_24_sel0
  wire :i_a1_bm_24_din1, width: 65
  wire :i_a1_bm_24_sel1
  wire :i_a1_bm_24_din2, width: 65
  wire :i_a1_bm_24_sel2
  wire :i_a1_bm_24_din3, width: 65
  wire :i_a1_bm_24_sel3
  wire :i_a1_bm_24_sel4
  wire :i_a1_bm_24_dout, width: 65
  wire :i_a1_bm_25_din0, width: 65
  wire :i_a1_bm_25_sel0
  wire :i_a1_bm_25_din1, width: 65
  wire :i_a1_bm_25_sel1
  wire :i_a1_bm_25_din2, width: 65
  wire :i_a1_bm_25_sel2
  wire :i_a1_bm_25_din3, width: 65
  wire :i_a1_bm_25_sel3
  wire :i_a1_bm_25_sel4
  wire :i_a1_bm_25_dout, width: 65
  wire :i_a1_bm_26_din0, width: 65
  wire :i_a1_bm_26_sel0
  wire :i_a1_bm_26_din1, width: 65
  wire :i_a1_bm_26_sel1
  wire :i_a1_bm_26_din2, width: 65
  wire :i_a1_bm_26_sel2
  wire :i_a1_bm_26_din3, width: 65
  wire :i_a1_bm_26_sel3
  wire :i_a1_bm_26_sel4
  wire :i_a1_bm_26_dout, width: 65
  wire :a1_csa1_7_i0, width: 69
  wire :a1_csa1_7_i2, width: 69
  wire :a1_csa1_7_carry, width: 69
  wire :a1_csa1_7_sum, width: 69
  wire :a1_csa1_8_i0, width: 69
  wire :a1_csa1_8_i2, width: 69
  wire :a1_csa1_8_carry, width: 69
  wire :a1_csa1_8_sum, width: 69
  wire :a1_csa1_9_i0, width: 69
  wire :a1_csa1_9_i2, width: 69
  wire :a1_csa1_9_carry, width: 69
  wire :a1_csa1_9_sum, width: 69
  wire :a1_csa2_5_i0, width: 73
  wire :a1_csa2_5_i2, width: 73
  wire :a1_csa2_5_carry, width: 73
  wire :a1_csa2_5_sum, width: 73
  wire :a1_csa2_6_i0, width: 69
  wire :a1_csa2_6_i2, width: 69
  wire :a1_csa2_6_carry, width: 69
  wire :a1_csa2_6_sum, width: 69
  wire :a1_csa3_3_i0, width: 81
  wire :a1_csa3_3_i1, width: 81
  wire :a1_csa3_3_i2, width: 81
  wire :a1_csa3_3_cin
  wire :a1_csa3_3_carry, width: 81
  wire :a1_csa3_3_sum, width: 81
  wire :i_a1_s_ff_a_din, width: 41
  wire :i_a1_s_ff_a_dout, width: 41
  wire :i_a1_s_ff_b_din, width: 44
  wire :i_a1_s_ff_b_dout, width: 44
  wire :i_a1_c_ff_a_din, width: 37
  wire :i_a1_c_ff_a_dout, width: 37
  wire :i_a1_c_ff_b_din, width: 44
  wire :i_a1_c_ff_b_dout, width: 44
  wire :a10_xor4_2_din0, width: 63
  wire :a10_xor4_2_din1, width: 63
  wire :a10_xor4_2_dout, width: 63
  wire :i_a10_x_ff_a_din, width: 44
  wire :i_a10_x_ff_a_dout, width: 44
  wire :i_a10_x_ff_b_din, width: 44
  wire :i_a10_x_ff_b_dout, width: 44
  wire :i_a0_be_ff_din, width: 41
  wire :i_a0_be_ff_dout, width: 41
  wire :i_a0_rs2_fx1_ebuf_din, width: 2
  wire :i_a0_rs2_fx1_ebuf_dout, width: 2
  wire :i_a0_rs2_ff_din0, width: 64
  wire :i_a0_rs2_ff_din1, width: 64
  wire :i_a0_rs2_ff_sel0
  wire :i_a0_rs2_ff_sel1
  wire :i_a0_rs2_ff_sel2
  wire :i_a0_rs2_ff_dout, width: 64
  wire :i_a0_rs2_buf_dout, width: 64
  wire :i_a0_rs2_inv_dout, width: 64
  wire :i_a0_bm_27_din0, width: 65
  wire :i_a0_bm_27_sel0
  wire :i_a0_bm_27_din1, width: 65
  wire :i_a0_bm_27_sel1
  wire :i_a0_bm_27_din2, width: 65
  wire :i_a0_bm_27_sel2
  wire :i_a0_bm_27_din3, width: 65
  wire :i_a0_bm_27_sel3
  wire :i_a0_bm_27_sel4
  wire :i_a0_bm_27_dout, width: 65
  wire :i_a0_bm_28_din0, width: 65
  wire :i_a0_bm_28_sel0
  wire :i_a0_bm_28_din1, width: 65
  wire :i_a0_bm_28_sel1
  wire :i_a0_bm_28_din2, width: 65
  wire :i_a0_bm_28_sel2
  wire :i_a0_bm_28_din3, width: 65
  wire :i_a0_bm_28_sel3
  wire :i_a0_bm_28_sel4
  wire :i_a0_bm_28_dout, width: 65
  wire :i_a0_bm_29_din0, width: 65
  wire :i_a0_bm_29_sel0
  wire :i_a0_bm_29_din1, width: 65
  wire :i_a0_bm_29_sel1
  wire :i_a0_bm_29_din2, width: 65
  wire :i_a0_bm_29_sel2
  wire :i_a0_bm_29_din3, width: 65
  wire :i_a0_bm_29_sel3
  wire :i_a0_bm_29_sel4
  wire :i_a0_bm_29_dout, width: 65
  wire :i_a0_bm_30_din0, width: 65
  wire :i_a0_bm_30_sel0
  wire :i_a0_bm_30_din1, width: 65
  wire :i_a0_bm_30_sel1
  wire :i_a0_bm_30_din2, width: 65
  wire :i_a0_bm_30_sel2
  wire :i_a0_bm_30_din3, width: 65
  wire :i_a0_bm_30_sel3
  wire :i_a0_bm_30_sel4
  wire :i_a0_bm_30_dout, width: 65
  wire :i_a0_bm_31_din0, width: 65
  wire :i_a0_bm_31_sel0
  wire :i_a0_bm_31_din1, width: 65
  wire :i_a0_bm_31_sel1
  wire :i_a0_bm_31_din2, width: 65
  wire :i_a0_bm_31_sel2
  wire :i_a0_bm_31_din3, width: 65
  wire :i_a0_bm_31_sel3
  wire :i_a0_bm_31_sel4
  wire :i_a0_bm_31_dout, width: 65
  wire :i_a0_bm_32_din1, width: 64
  wire :i_a0_bm_32_dout, width: 64
  wire :a0_csa2_7_i0, width: 69
  wire :a0_csa2_7_i2, width: 69
  wire :a0_csa2_7_carry, width: 69
  wire :a0_csa2_7_sum, width: 69
  wire :a0_csa2_8_i0, width: 68
  wire :a0_csa2_8_i2, width: 68
  wire :a0_csa2_8_carry, width: 68
  wire :a0_csa2_8_sum, width: 68
  wire :a0_csa3_4_i0, width: 74
  wire :a0_csa3_4_i1, width: 74
  wire :a0_csa3_4_i2, width: 74
  wire :a0_csa3_4_i3, width: 74
  wire :a0_csa3_4_cin
  wire :a0_csa3_4_carry, width: 74
  wire :a0_csa3_4_sum, width: 74
  wire :a0_xor3_0_din0, width: 63
  wire :a0_xor3_0_din1, width: 63
  wire :a0_xor3_0_dout, width: 63
  wire :i_a0_s_ff_a_din, width: 40
  wire :i_a0_s_ff_a_dout, width: 40
  wire :i_a0_s_ff_b_din, width: 44
  wire :i_a0_s_ff_b_dout, width: 44
  wire :i_a0_c_ff_a_din, width: 36
  wire :i_a0_c_ff_a_dout, width: 36
  wire :i_a0_c_ff_b_din, width: 44
  wire :i_a0_c_ff_b_dout, width: 44
  wire :a4_8x16csa4_1_i0, width: 25
  wire :a4_8x16csa4_1_i1, width: 25
  wire :a4_8x16csa4_1_i2, width: 25
  wire :a4_8x16csa4_1_carry, width: 25
  wire :a4_8x16csa4_1_sum, width: 25
  wire :a4_8x16csa4_2_i0, width: 25
  wire :a4_8x16csa4_2_i1, width: 25
  wire :a4_8x16csa4_2_i2, width: 25
  wire :a4_8x16csa4_2_carry, width: 25
  wire :a4_8x16csa4_2_sum, width: 25
  wire :a4_8x16csa4_3_i0, width: 25
  wire :a4_8x16csa4_3_i1, width: 25
  wire :a4_8x16csa4_3_i2, width: 25
  wire :a4_8x16csa4_3_carry, width: 25
  wire :a4_8x16csa4_3_sum, width: 25
  wire :a4_8x16csa4_4_i0, width: 25
  wire :a4_8x16csa4_4_i1, width: 25
  wire :a4_8x16csa4_4_i2, width: 25
  wire :a4_8x16csa4_4_carry, width: 25
  wire :a4_8x16csa4_4_sum, width: 25
  wire :a4_xor5_1_din0, width: 63
  wire :a4_xor5_1_din1, width: 63
  wire :a4_xor5_1_dout, width: 63
  wire :a4_csa4_1a_i0, width: 3
  wire :a4_csa4_1a_i1, width: 3
  wire :a4_csa4_1a_i2, width: 3
  wire :a4_csa4_1a_i3, width: 3
  wire :a4_csa4_1a_carry, width: 3
  wire :a4_csa4_1a_sum, width: 3
  wire :a4_csa4_1b_i0, width: 96
  wire :a4_csa4_1b_i1, width: 96
  wire :a4_csa4_1b_i2, width: 96
  wire :a4_csa4_1b_i3, width: 96
  wire :a4_csa4_1b_cin
  wire :a4_csa4_1b_carry, width: 96
  wire :a4_csa4_1b_sum, width: 96
  wire :a4_csa4_2_i0, width: 92
  wire :a4_csa4_2_i1, width: 92
  wire :a4_csa4_2_i2, width: 92
  wire :a4_csa4_2_i3, width: 92
  wire :a4_csa4_2_cin
  wire :a4_csa4_2_carry, width: 92
  wire :a4_csa4_2_sum, width: 92
  wire :a4_csa5_1a_i0, width: 32
  wire :a4_csa5_1a_i1, width: 32
  wire :a4_csa5_1a_i2, width: 32
  wire :a4_csa5_1a_i3, width: 32
  wire :a4_csa5_1a_carry, width: 32
  wire :a4_csa5_1a_sum, width: 32
  wire :a4_csa5_1b_i0, width: 96
  wire :a4_csa5_1b_i1, width: 96
  wire :a4_csa5_1b_i2, width: 96
  wire :a4_csa5_1b_i3, width: 96
  wire :a4_csa5_1b_cin
  wire :a4_csa5_1b_carry, width: 96
  wire :a4_csa5_1b_sum, width: 96
  wire :i_a4_s_lo_ff_din0, width: 64
  wire :i_a4_s_lo_ff_din1, width: 64
  wire :i_a4_s_lo_ff_din2, width: 64
  wire :i_a4_s_lo_ff_din3, width: 64
  wire :i_a4_s_lo_ff_din4, width: 64
  wire :i_a4_s_lo_ff_sel0
  wire :i_a4_s_lo_ff_sel1
  wire :i_a4_s_lo_ff_sel2
  wire :i_a4_s_lo_ff_sel3
  wire :i_a4_s_lo_ff_dout, width: 64
  wire :i_a4_s_hi_ff_din0, width: 72
  wire :i_a4_s_hi_ff_din1, width: 72
  wire :i_a4_s_hi_ff_din2, width: 72
  wire :i_a4_s_hi_ff_din3, width: 72
  wire :i_a4_s_hi_ff_din4, width: 72
  wire :i_a4_s_hi_ff_sel0
  wire :i_a4_s_hi_ff_sel1
  wire :i_a4_s_hi_ff_sel2
  wire :i_a4_s_hi_ff_sel3
  wire :i_a4_s_hi_ff_dout, width: 72
  wire :i_a4_c_lo_ff_din0, width: 62
  wire :i_a4_c_lo_ff_sel0
  wire :i_a4_c_lo_ff_din1, width: 62
  wire :i_a4_c_lo_ff_sel1
  wire :i_a4_c_lo_ff_din2, width: 62
  wire :i_a4_c_lo_ff_sel2
  wire :i_a4_c_lo_ff_dout, width: 62
  wire :i_a4_c_hi_ff_din0, width: 69
  wire :i_a4_c_hi_ff_sel0
  wire :i_a4_c_hi_ff_din1, width: 69
  wire :i_a4_c_hi_ff_sel1
  wire :i_a4_c_hi_ff_din2, width: 69
  wire :i_a4_c_hi_ff_sel2
  wire :i_a4_c_hi_ff_dout, width: 69
  wire :i_fx4_xor0_din0, width: 63
  wire :i_fx4_xor0_din1, width: 63
  wire :i_fx4_xor0_dout, width: 63
  wire :i_fx4_xor1_din0, width: 64
  wire :i_fx4_xor1_din1, width: 64
  wire :i_fx4_xor1_dout, width: 64
  wire :i_accum_ff0_din0, width: 72
  wire :i_accum_ff0_din1, width: 72
  wire :i_accum_ff0_din2, width: 72
  wire :i_accum_ff0_din3, width: 72
  wire :i_accum_ff0_din4, width: 72
  wire :i_accum_ff0_din5, width: 72
  wire :i_accum_ff0_sel0
  wire :i_accum_ff0_sel1
  wire :i_accum_ff0_sel2
  wire :i_accum_ff0_sel3
  wire :i_accum_ff0_sel4
  wire :i_accum_ff0_dout, width: 72
  wire :i_accum_ff1_din0, width: 64
  wire :i_accum_ff1_din1, width: 64
  wire :i_accum_ff1_din2, width: 64
  wire :i_accum_ff1_din3, width: 64
  wire :i_accum_ff1_din4, width: 64
  wire :i_accum_ff1_din5, width: 64
  wire :i_accum_ff1_sel0
  wire :i_accum_ff1_sel1
  wire :i_accum_ff1_sel2
  wire :i_accum_ff1_sel3
  wire :i_accum_ff1_sel4
  wire :i_accum_ff1_dout, width: 64
  wire :i_accum_sel_b1_ff_din, width: 4
  wire :i_accum_sel_b1_ff_dout, width: 4
  wire :fya_sum, width: 136
  wire :fya_fya_xicc_z, width: 2
  wire :i_fpy_fp_result_fx4_b63_buf_din
  wire :i_fx5_ff_din0, width: 68
  wire :i_fx5_ff_din1, width: 68
  wire :i_fx5_ff_din2, width: 68
  wire :i_fx5_ff_din3, width: 68
  wire :i_fx5_ff_din4, width: 68
  wire :i_fx5_ff_din5, width: 68
  wire :i_fx5_ff_din6, width: 68
  wire :i_fx5_ff_sel0
  wire :i_fx5_ff_sel1
  wire :i_fx5_ff_sel2
  wire :i_fx5_ff_sel3
  wire :i_fx5_ff_sel4
  wire :i_fx5_ff_sel5
  wire :i_fx5_ff_dout, width: 68
  wire :i_ma_result_ff_din0, width: 64
  wire :i_ma_result_ff_din1, width: 64
  wire :i_ma_result_ff_sel0
  wire :i_ma_result_ff_dout, width: 64
  wire :rs1_fmt_a3_18_1, width: 18
  wire :rs2_3x_fx1_0_0
  wire :rs2_3x_fx1_64_64
  wire :bm00_67_65, width: 3
  wire :bm01_1_0, width: 2
  wire :bm01_68_67, width: 2
  wire :bm02_1_0, width: 2
  wire :bm02_68_67, width: 2
  wire :bm03_1_0, width: 2
  wire :bm03_68_67, width: 2
  wire :bm04_1_0, width: 2
  wire :bm04_68_67, width: 2
  wire :bm05_1_0, width: 2
  wire :bm05_68_67, width: 2
  wire :bm06_1_0, width: 2
  wire :bm06_68_67, width: 2
  wire :bm07_1_0, width: 2
  wire :bm07_68_67, width: 2
  wire :bm08_1_0, width: 2
  wire :bm08_68_67, width: 2
  wire :a3_csa1_1_s_70_69, width: 2
  wire :a3_csa1_2_s_1_0, width: 2
  wire :a3_csa1_2_s_72_71, width: 2
  wire :a3_csa1_3_s_1_0, width: 2
  wire :a3_csa1_3_s_72_71, width: 2
  wire :a3_csa2_1_s_3_0, width: 4
  wire :a3_csa2_1_s_82_77, width: 6
  wire :a3_csa2_2_s_5_0, width: 6
  wire :a3_csa2_2_s_80_75, width: 6
  wire :a3_csa3_1_s_0_0
  wire :a3_csa3_1_s_82_82
  wire :a32_xr4_1_17_0, width: 18
  wire :a32_xr4_1_98_81, width: 18
  wire :bm09_1_0, width: 2
  wire :bm09_68_67, width: 2
  wire :bm10_1_0, width: 2
  wire :bm10_68_67, width: 2
  wire :bm11_1_0, width: 2
  wire :bm11_68_67, width: 2
  wire :bm12_1_0, width: 2
  wire :bm12_68_67, width: 2
  wire :bm13_1_0, width: 2
  wire :bm13_68_67, width: 2
  wire :bm14_1_0, width: 2
  wire :bm14_68_67, width: 2
  wire :bm15_1_0, width: 2
  wire :bm15_68_67, width: 2
  wire :bm16_1_0, width: 2
  wire :bm16_68_67, width: 2
  wire :bm17_1_0, width: 2
  wire :bm17_68_67, width: 2
  wire :a2_csa1_4_s_1_0, width: 2
  wire :a2_csa1_4_s_72_71, width: 2
  wire :a2_csa1_5_s_1_0, width: 2
  wire :a2_csa1_5_s_72_71, width: 2
  wire :a2_csa1_6_s_1_0, width: 2
  wire :a2_csa1_6_s_72_71, width: 2
  wire :a2_csa2_3_s_5_0, width: 6
  wire :a2_csa2_3_s_84_79, width: 6
  wire :a2_csa2_4_s_5_0, width: 6
  wire :a2_csa2_4_s_80_75, width: 6
  wire :a2_csa3_2_s_2_0, width: 3
  wire :a2_csa3_2_s_84_84
  wire :bm18_1_0, width: 2
  wire :bm18_68_67, width: 2
  wire :bm19_1_0, width: 2
  wire :bm19_68_67, width: 2
  wire :bm20_1_0, width: 2
  wire :bm20_68_67, width: 2
  wire :bm21_1_0, width: 2
  wire :bm21_68_67, width: 2
  wire :bm22_1_0, width: 2
  wire :bm22_68_67, width: 2
  wire :bm23_1_0, width: 2
  wire :bm23_68_67, width: 2
  wire :bm24_1_0, width: 2
  wire :bm24_68_67, width: 2
  wire :bm25_1_0, width: 2
  wire :bm25_68_67, width: 2
  wire :bm26_1_0, width: 2
  wire :bm26_68_67, width: 2
  wire :a1_csa1_7_s_1_0, width: 2
  wire :a1_csa1_7_s_72_71, width: 2
  wire :a1_csa1_8_s_1_0, width: 2
  wire :a1_csa1_8_s_72_71, width: 2
  wire :a1_csa1_9_s_1_0, width: 2
  wire :a1_csa1_9_s_72_71, width: 2
  wire :a1_csa2_5_s_5_0, width: 6
  wire :a1_csa2_5_s_84_79, width: 6
  wire :a1_csa2_6_s_5_0, width: 6
  wire :a1_csa2_6_s_80_75, width: 6
  wire :a1_csa3_3_s_2_0, width: 3
  wire :a1_csa3_3_s_84_84
  wire :a10_xr4_2_17_0, width: 18
  wire :a10_xr4_2_90_81, width: 10
  wire :bm27_1_0, width: 2
  wire :bm27_68_67, width: 2
  wire :bm28_1_0, width: 2
  wire :bm28_68_67, width: 2
  wire :bm29_1_0, width: 2
  wire :bm29_68_67, width: 2
  wire :bm30_1_0, width: 2
  wire :bm30_68_67, width: 2
  wire :bm31_1_0, width: 2
  wire :bm31_67_67
  wire :bm32_1_0, width: 2
  wire :bm32_73_66, width: 8
  wire :a0_csa2_7_s_1_0, width: 2
  wire :a0_csa2_7_s_72_71, width: 2
  wire :a0_csa2_8_s_1_0, width: 2
  wire :a0_csa2_8_s_77_70, width: 8
  wire :a0_csa3_4_s_2_0, width: 3
  wire :a0_csa3_4_s_83_77, width: 7
  wire :a0_xr_in_5_0, width: 6
  wire :a0_xr_in_72_69, width: 4
  wire :a4_8x16csa4_1_s_6_0, width: 7
  wire :a4_8x16csa4_1_c_4_0, width: 5
  wire :a4_8x16csa4_1_c_29_6, width: 24
  wire :a4_8x16csa4_2_s_6_0, width: 7
  wire :a4_8x16csa4_2_c_4_0, width: 5
  wire :a4_8x16csa4_2_c_29_6, width: 24
  wire :a4_8x16csa4_3_s_6_0, width: 7
  wire :a4_8x16csa4_3_c_4_0, width: 5
  wire :a4_8x16csa4_3_c_29_6, width: 24
  wire :a4_8x16csa4_4_s_6_0, width: 7
  wire :a4_8x16csa4_4_c_4_0, width: 5
  wire :a4_8x16csa4_4_c_29_6, width: 24
  wire :a4_xr5_1_35_0, width: 36
  wire :a4_xr5_1_126_99, width: 28
  wire :a4_csa4_1_s_1_0, width: 2
  wire :a4_csa4_2_s_3_0, width: 4
  wire :a4_csa4_2_s_101_96, width: 6
  wire :a4_csa5_1_s_2_0, width: 3
  wire :a4_csa5_1_s_135_131, width: 5
  wire :rs2_fx1_ebf_0_0
  wire :rs2_fx1_ebf_16_16
  wire :rs2_fx1_ebf_32_32
  wire :rs2_fx1_ebf_48_48
  wire :i_be32_unused_3_0, width: 4
  wire :be_hout_ff_7_0, width: 8
  wire :be_hout_ff_16_8, width: 9
  wire :be_hout_ff_25_17, width: 9
  wire :be_hout_ff_31_26, width: 6
  wire :be_pout_ff_8_0, width: 9
  wire :be_pout_ff_17_9, width: 9
  wire :be_pout_ff_26_18, width: 9
  wire :be_pout_ff_31_27, width: 5
  wire :rs2_fx1_ebf3_0_0
  wire :rs2_fx1_ebf3_32_32
  wire :rs2_fx1_ebf3_48_48
  wire :a32_xr_ff_98_88, width: 11
  wire :rs2_fx1_ebf2_0_0
  wire :rs2_fx1_ebf2_16_16
  wire :rs2_fx1_ebf2_32_32
  wire :rs2_fx1_ebf1_0_0
  wire :rs2_fx1_ebf1_16_16
  wire :a10_xr_ff_90_88, width: 3
  wire :rs2_fx1_ebf0_0_0
  wire :rs2_fx1_ebf0_16_16
  wire :a0_csa3_4_c_ff_30_0, width: 31
  wire :a0_csa3_4_c_ff_37_31, width: 7

  instance :test_rep0, FguFpyDpBuffMacroDbuff32xRep1Stack88cWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :i_spu_rs1_ff, FguFpyDpMsffMacroMinbuff1Stack88cWidth64
  port :spu_fgu_rs1_e => [:i_spu_rs1_ff, :din]
  port :l2clk => [:i_spu_rs1_ff, :clk]
  port :mul_clken_rep0 => [:i_spu_rs1_ff, :en]
  port :se => [:i_spu_rs1_ff, :se]
  port :i_spu_rs1_ff_scanin => [:i_spu_rs1_ff, :scan_in]
  port :siclk => [:i_spu_rs1_ff, :siclk]
  port :soclk => [:i_spu_rs1_ff, :soclk]
  port :pce_ov => [:i_spu_rs1_ff, :pce_ov]
  port :stop => [:i_spu_rs1_ff, :stop]
  port [:i_spu_rs1_ff, :dout] => :i_spu_rs1_ff_dout
  port [:i_spu_rs1_ff, :scan_out] => :i_spu_rs1_ff_scanout

  instance :i_spu_rs2_ff, FguFpyDpMsffMacroStack88cWidth64
  port :spu_fgu_rs2_e => [:i_spu_rs2_ff, :din]
  port :l2clk => [:i_spu_rs2_ff, :clk]
  port :mul_clken_rep0 => [:i_spu_rs2_ff, :en]
  port :se => [:i_spu_rs2_ff, :se]
  port :i_spu_rs2_ff_scanin => [:i_spu_rs2_ff, :scan_in]
  port :siclk => [:i_spu_rs2_ff, :siclk]
  port :soclk => [:i_spu_rs2_ff, :soclk]
  port :pce_ov => [:i_spu_rs2_ff, :pce_ov]
  port :stop => [:i_spu_rs2_ff, :stop]
  port [:i_spu_rs2_ff, :dout] => :i_spu_rs2_ff_dout
  port [:i_spu_rs2_ff, :scan_out] => :i_spu_rs2_ff_scanout

  instance :i_rs2_fx1_ebuf, FguFpyDpBuffMacroStack88cWidth4
  port :i_rs2_fx1_ebuf_din => [:i_rs2_fx1_ebuf, :din]
  port [:i_rs2_fx1_ebuf, :dout] => :i_rs2_fx1_ebuf_dout

  instance :i_xr_mode_fx1_inv, FguFpyDpInvMacroStack88cWidth1
  port :fac_xr_mode_fx1 => [:i_xr_mode_fx1_inv, :din]
  port [:i_xr_mode_fx1_inv, :dout] => :xr_mode_fx1_

  instance :i_xr_mode_fx1_buf, FguFpyDpBuffMacroStack88cWidth2
  port :i_xr_mode_fx1_buf_din => [:i_xr_mode_fx1_buf, :din]
  port [:i_xr_mode_fx1_buf, :dout] => :i_xr_mode_fx1_buf_dout

  instance :muxtest_a_rep0, FguFpyDpBuffMacroDbuff48xStack88cWidth1
  port :tcu_muxtest => [:muxtest_a_rep0, :din]
  port [:muxtest_a_rep0, :dout] => :tcu_muxtest_a_rep0

  instance :i_rs1_fmt_mux, FguFpyDpMuxMacroMuxPgpePorts6Stack88cWidth69
  port :i_rs1_fmt_mux_din0 => [:i_rs1_fmt_mux, :din0]
  port :i_rs1_fmt_mux_din1 => [:i_rs1_fmt_mux, :din1]
  port :i_rs1_fmt_mux_din2 => [:i_rs1_fmt_mux, :din2]
  port :i_rs1_fmt_mux_din3 => [:i_rs1_fmt_mux, :din3]
  port :i_rs1_fmt_mux_din4 => [:i_rs1_fmt_mux, :din4]
  port :i_rs1_fmt_mux_din5 => [:i_rs1_fmt_mux, :din5]
  port :i_rs1_fmt_mux_sel0 => [:i_rs1_fmt_mux, :sel0]
  port :i_rs1_fmt_mux_sel1 => [:i_rs1_fmt_mux, :sel1]
  port :i_rs1_fmt_mux_sel2 => [:i_rs1_fmt_mux, :sel2]
  port :i_rs1_fmt_mux_sel3 => [:i_rs1_fmt_mux, :sel3]
  port :i_rs1_fmt_mux_sel4 => [:i_rs1_fmt_mux, :sel4]
  port :tcu_muxtest_a_rep0 => [:i_rs1_fmt_mux, :muxtst]
  port :test => [:i_rs1_fmt_mux, :test]
  port [:i_rs1_fmt_mux, :dout] => :i_rs1_fmt_mux_dout

  instance :i_be00, FguFpyDpBoothEncodeMacro
  port :i_be00_din => [:i_be00, :din]
  port :i_be00_xr_mode => [:i_be00, :xr_mode]
  port [:i_be00, :dout] => :i_be00_dout
  port [:i_be00, :pout] => :i_be00_pout
  port [:i_be00, :hout] => :i_be00_hout

  instance :i_be01, FguFpyDpBoothEncodeMacro
  port :i_be01_din => [:i_be01, :din]
  port :i_be01_xr_mode => [:i_be01, :xr_mode]
  port [:i_be01, :dout] => :i_be01_dout
  port [:i_be01, :pout] => :i_be01_pout
  port [:i_be01, :hout] => :i_be01_hout

  instance :i_be02, FguFpyDpBoothEncodeMacro
  port :i_be02_din => [:i_be02, :din]
  port :i_be02_xr_mode => [:i_be02, :xr_mode]
  port [:i_be02, :dout] => :i_be02_dout
  port [:i_be02, :pout] => :i_be02_pout
  port [:i_be02, :hout] => :i_be02_hout

  instance :i_be03, FguFpyDpBoothEncodeMacro
  port :i_be03_din => [:i_be03, :din]
  port :i_be03_xr_mode => [:i_be03, :xr_mode]
  port [:i_be03, :dout] => :i_be03_dout
  port [:i_be03, :pout] => :i_be03_pout
  port [:i_be03, :hout] => :i_be03_hout

  instance :i_be04, FguFpyDpBoothEncodeMacro
  port :i_be04_din => [:i_be04, :din]
  port :i_be04_xr_mode => [:i_be04, :xr_mode]
  port [:i_be04, :dout] => :i_be04_dout
  port [:i_be04, :pout] => :i_be04_pout
  port [:i_be04, :hout] => :i_be04_hout

  instance :i_be05, FguFpyDpBoothEncodeMacro
  port :i_be05_din => [:i_be05, :din]
  port :i_be05_xr_mode => [:i_be05, :xr_mode]
  port [:i_be05, :dout] => :i_be05_dout
  port [:i_be05, :pout] => :i_be05_pout
  port [:i_be05, :hout] => :i_be05_hout

  instance :i_be06, FguFpyDpBoothEncodeMacro
  port :i_be06_din => [:i_be06, :din]
  port :i_be06_xr_mode => [:i_be06, :xr_mode]
  port [:i_be06, :dout] => :i_be06_dout
  port [:i_be06, :pout] => :i_be06_pout
  port [:i_be06, :hout] => :i_be06_hout

  instance :i_be07, FguFpyDpBoothEncodeMacro
  port :i_be07_din => [:i_be07, :din]
  port :i_be07_xr_mode => [:i_be07, :xr_mode]
  port [:i_be07, :dout] => :i_be07_dout
  port [:i_be07, :pout] => :i_be07_pout
  port [:i_be07, :hout] => :i_be07_hout

  instance :i_be08, FguFpyDpBoothEncodeMacro
  port :i_be08_din => [:i_be08, :din]
  port :i_be08_xr_mode => [:i_be08, :xr_mode]
  port [:i_be08, :dout] => :i_be08_dout
  port [:i_be08, :pout] => :i_be08_pout
  port [:i_be08, :hout] => :i_be08_hout

  instance :i_be09, FguFpyDpBoothEncodeMacro
  port :i_be09_din => [:i_be09, :din]
  port :i_be09_xr_mode => [:i_be09, :xr_mode]
  port [:i_be09, :dout] => :i_be09_dout
  port [:i_be09, :pout] => :i_be09_pout
  port [:i_be09, :hout] => :i_be09_hout

  instance :i_be10, FguFpyDpBoothEncodeMacro
  port :i_be10_din => [:i_be10, :din]
  port :i_be10_xr_mode => [:i_be10, :xr_mode]
  port [:i_be10, :dout] => :i_be10_dout
  port [:i_be10, :pout] => :i_be10_pout
  port [:i_be10, :hout] => :i_be10_hout

  instance :i_be11, FguFpyDpBoothEncodeMacro
  port :i_be11_din => [:i_be11, :din]
  port :i_be11_xr_mode => [:i_be11, :xr_mode]
  port [:i_be11, :dout] => :i_be11_dout
  port [:i_be11, :pout] => :i_be11_pout
  port [:i_be11, :hout] => :i_be11_hout

  instance :i_be12, FguFpyDpBoothEncodeMacro
  port :i_be12_din => [:i_be12, :din]
  port :i_be12_xr_mode => [:i_be12, :xr_mode]
  port [:i_be12, :dout] => :i_be12_dout
  port [:i_be12, :pout] => :i_be12_pout
  port [:i_be12, :hout] => :i_be12_hout

  instance :i_be13, FguFpyDpBoothEncodeMacro
  port :i_be13_din => [:i_be13, :din]
  port :i_be13_xr_mode => [:i_be13, :xr_mode]
  port [:i_be13, :dout] => :i_be13_dout
  port [:i_be13, :pout] => :i_be13_pout
  port [:i_be13, :hout] => :i_be13_hout

  instance :i_be14, FguFpyDpBoothEncodeMacro
  port :i_be14_din => [:i_be14, :din]
  port :i_be14_xr_mode => [:i_be14, :xr_mode]
  port [:i_be14, :dout] => :i_be14_dout
  port [:i_be14, :pout] => :i_be14_pout
  port [:i_be14, :hout] => :i_be14_hout

  instance :i_be15, FguFpyDpBoothEncodeMacro
  port :i_be15_din => [:i_be15, :din]
  port :i_be15_xr_mode => [:i_be15, :xr_mode]
  port [:i_be15, :dout] => :i_be15_dout
  port [:i_be15, :pout] => :i_be15_pout
  port [:i_be15, :hout] => :i_be15_hout

  instance :i_be16, FguFpyDpBoothEncodeMacro
  port :i_be16_din => [:i_be16, :din]
  port :i_be16_xr_mode => [:i_be16, :xr_mode]
  port [:i_be16, :dout] => :i_be16_dout
  port [:i_be16, :pout] => :i_be16_pout
  port [:i_be16, :hout] => :i_be16_hout

  instance :i_be17, FguFpyDpBoothEncodeMacro
  port :i_be17_din => [:i_be17, :din]
  port :i_be17_xr_mode => [:i_be17, :xr_mode]
  port [:i_be17, :dout] => :i_be17_dout
  port [:i_be17, :pout] => :i_be17_pout
  port [:i_be17, :hout] => :i_be17_hout

  instance :i_be18, FguFpyDpBoothEncodeMacro
  port :i_be18_din => [:i_be18, :din]
  port :i_be18_xr_mode => [:i_be18, :xr_mode]
  port [:i_be18, :dout] => :i_be18_dout
  port [:i_be18, :pout] => :i_be18_pout
  port [:i_be18, :hout] => :i_be18_hout

  instance :i_be19, FguFpyDpBoothEncodeMacro
  port :i_be19_din => [:i_be19, :din]
  port :i_be19_xr_mode => [:i_be19, :xr_mode]
  port [:i_be19, :dout] => :i_be19_dout
  port [:i_be19, :pout] => :i_be19_pout
  port [:i_be19, :hout] => :i_be19_hout

  instance :i_be20, FguFpyDpBoothEncodeMacro
  port :i_be20_din => [:i_be20, :din]
  port :i_be20_xr_mode => [:i_be20, :xr_mode]
  port [:i_be20, :dout] => :i_be20_dout
  port [:i_be20, :pout] => :i_be20_pout
  port [:i_be20, :hout] => :i_be20_hout

  instance :i_be21, FguFpyDpBoothEncodeMacro
  port :i_be21_din => [:i_be21, :din]
  port :i_be21_xr_mode => [:i_be21, :xr_mode]
  port [:i_be21, :dout] => :i_be21_dout
  port [:i_be21, :pout] => :i_be21_pout
  port [:i_be21, :hout] => :i_be21_hout

  instance :i_be22, FguFpyDpBoothEncodeMacro
  port :i_be22_din => [:i_be22, :din]
  port :i_be22_xr_mode => [:i_be22, :xr_mode]
  port [:i_be22, :dout] => :i_be22_dout
  port [:i_be22, :pout] => :i_be22_pout
  port [:i_be22, :hout] => :i_be22_hout

  instance :i_be23, FguFpyDpBoothEncodeMacro
  port :i_be23_din => [:i_be23, :din]
  port :i_be23_xr_mode => [:i_be23, :xr_mode]
  port [:i_be23, :dout] => :i_be23_dout
  port [:i_be23, :pout] => :i_be23_pout
  port [:i_be23, :hout] => :i_be23_hout

  instance :i_be24, FguFpyDpBoothEncodeMacro
  port :i_be24_din => [:i_be24, :din]
  port :i_be24_xr_mode => [:i_be24, :xr_mode]
  port [:i_be24, :dout] => :i_be24_dout
  port [:i_be24, :pout] => :i_be24_pout
  port [:i_be24, :hout] => :i_be24_hout

  instance :i_be25, FguFpyDpBoothEncodeMacro
  port :i_be25_din => [:i_be25, :din]
  port :i_be25_xr_mode => [:i_be25, :xr_mode]
  port [:i_be25, :dout] => :i_be25_dout
  port [:i_be25, :pout] => :i_be25_pout
  port [:i_be25, :hout] => :i_be25_hout

  instance :i_be26, FguFpyDpBoothEncodeMacro
  port :i_be26_din => [:i_be26, :din]
  port :i_be26_xr_mode => [:i_be26, :xr_mode]
  port [:i_be26, :dout] => :i_be26_dout
  port [:i_be26, :pout] => :i_be26_pout
  port [:i_be26, :hout] => :i_be26_hout

  instance :i_be27, FguFpyDpBoothEncodeMacro
  port :i_be27_din => [:i_be27, :din]
  port :i_be27_xr_mode => [:i_be27, :xr_mode]
  port [:i_be27, :dout] => :i_be27_dout
  port [:i_be27, :pout] => :i_be27_pout
  port [:i_be27, :hout] => :i_be27_hout

  instance :i_be28, FguFpyDpBoothEncodeMacro
  port :i_be28_din => [:i_be28, :din]
  port :i_be28_xr_mode => [:i_be28, :xr_mode]
  port [:i_be28, :dout] => :i_be28_dout
  port [:i_be28, :pout] => :i_be28_pout
  port [:i_be28, :hout] => :i_be28_hout

  instance :i_be29, FguFpyDpBoothEncodeMacro
  port :i_be29_din => [:i_be29, :din]
  port :i_be29_xr_mode => [:i_be29, :xr_mode]
  port [:i_be29, :dout] => :i_be29_dout
  port [:i_be29, :pout] => :i_be29_pout
  port [:i_be29, :hout] => :i_be29_hout

  instance :i_be30, FguFpyDpBoothEncodeMacro
  port :i_be30_din => [:i_be30, :din]
  port :i_be30_xr_mode => [:i_be30, :xr_mode]
  port [:i_be30, :dout] => :i_be30_dout
  port [:i_be30, :pout] => :i_be30_pout
  port [:i_be30, :hout] => :i_be30_hout

  instance :i_be31, FguFpyDpBoothEncodeMacro
  port :i_be31_din => [:i_be31, :din]
  port :i_be31_xr_mode => [:i_be31, :xr_mode]
  port [:i_be31, :dout] => :i_be31_dout
  port [:i_be31, :pout] => :i_be31_pout
  port [:i_be31, :hout] => :i_be31_hout

  instance :i_be32, FguFpyDpBoothEncodeMacro
  port :i_be32_din => [:i_be32, :din]
  port :i_be32_xr_mode => [:i_be32, :xr_mode]
  port [:i_be32, :dout] => :i_be32_dout
  port [:i_be32, :pout] => :i_be32_pout
  port [:i_be32, :hout] => :i_be32_hout

  instance :i_3x_xor, FguFpyDpXorMacroPorts2Stack88cWidth63
  port :i_3x_xor_din0 => [:i_3x_xor, :din0]
  port :i_3x_xor_din1 => [:i_3x_xor, :din1]
  port [:i_3x_xor, :dout] => :i_3x_xor_dout

  instance :i_3x_ff, FguFpyDpMsffMacroStack88cWidth65
  port :rs2_3x_fx1 => [:i_3x_ff, :din]
  port :l2clk => [:i_3x_ff, :clk]
  port :mul_clken_rep0 => [:i_3x_ff, :en]
  port :se => [:i_3x_ff, :se]
  port :i_3x_ff_scanin => [:i_3x_ff, :scan_in]
  port :siclk => [:i_3x_ff, :siclk]
  port :soclk => [:i_3x_ff, :soclk]
  port :pce_ov => [:i_3x_ff, :pce_ov]
  port :stop => [:i_3x_ff, :stop]
  port [:i_3x_ff, :dout] => :i_3x_ff_dout
  port [:i_3x_ff, :scan_out] => :i_3x_ff_scanout

  instance :i_3x_buf, FguFpyDpBuffMacroStack88cWidth65
  port :rs2_3x_ff => [:i_3x_buf, :din]
  port [:i_3x_buf, :dout] => :i_3x_buf_dout

  instance :i_a3_be_ff, FguFpyDpMsffMacroStack88cWidth63
  port :i_a3_be_ff_din => [:i_a3_be_ff, :din]
  port :l2clk => [:i_a3_be_ff, :clk]
  port :mul_clken_rep0 => [:i_a3_be_ff, :en]
  port :se => [:i_a3_be_ff, :se]
  port :i_a3_be_ff_scanin => [:i_a3_be_ff, :scan_in]
  port :siclk => [:i_a3_be_ff, :siclk]
  port :soclk => [:i_a3_be_ff, :soclk]
  port :pce_ov => [:i_a3_be_ff, :pce_ov]
  port :stop => [:i_a3_be_ff, :stop]
  port [:i_a3_be_ff, :dout] => :i_a3_be_ff_dout
  port [:i_a3_be_ff, :scan_out] => :i_a3_be_ff_scanout

  instance :i_a3_rs2_fx1_ebuf, FguFpyDpBuffMacroStack88cWidth3
  port :i_a3_rs2_fx1_ebuf_din => [:i_a3_rs2_fx1_ebuf, :din]
  port [:i_a3_rs2_fx1_ebuf, :dout] => :i_a3_rs2_fx1_ebuf_dout

  instance :i_a3_rs2_ff, FguFpyDpMsffMacroMuxAopePorts5Stack88cWidth64
  port :i_a3_rs2_ff_din0 => [:i_a3_rs2_ff, :din0]
  port :i_a3_rs2_ff_din1 => [:i_a3_rs2_ff, :din1]
  port :i_a3_rs2_ff_din2 => [:i_a3_rs2_ff, :din2]
  port :spu_fgu_rs2_fx1 => [:i_a3_rs2_ff, :din3]
  port :fad_rs2_fmt_fx1_rep1 => [:i_a3_rs2_ff, :din4]
  port :i_a3_rs2_ff_sel0 => [:i_a3_rs2_ff, :sel0]
  port :i_a3_rs2_ff_sel1 => [:i_a3_rs2_ff, :sel1]
  port :i_a3_rs2_ff_sel2 => [:i_a3_rs2_ff, :sel2]
  port :i_a3_rs2_ff_sel3 => [:i_a3_rs2_ff, :sel3]
  port :l2clk => [:i_a3_rs2_ff, :clk]
  port :mul_clken_rep0 => [:i_a3_rs2_ff, :en]
  port :se => [:i_a3_rs2_ff, :se]
  port :i_a3_rs2_ff_scanin => [:i_a3_rs2_ff, :scan_in]
  port :siclk => [:i_a3_rs2_ff, :siclk]
  port :soclk => [:i_a3_rs2_ff, :soclk]
  port :pce_ov => [:i_a3_rs2_ff, :pce_ov]
  port :stop => [:i_a3_rs2_ff, :stop]
  port [:i_a3_rs2_ff, :dout] => :i_a3_rs2_ff_dout
  port [:i_a3_rs2_ff, :scan_out] => :i_a3_rs2_ff_scanout

  instance :i_a3_rs2_buf, FguFpyDpBuffMacroStack88cWidth64
  port :a3_rs2_ff => [:i_a3_rs2_buf, :din]
  port [:i_a3_rs2_buf, :dout] => :i_a3_rs2_buf_dout

  instance :i_a3_rs2_inv, FguFpyDpInvMacroStack88cWidth64
  port :a3_rs2_ff => [:i_a3_rs2_inv, :din]
  port [:i_a3_rs2_inv, :dout] => :i_a3_rs2_inv_dout

  instance :i_a3_bm_00, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a3_bm_00_din0 => [:i_a3_bm_00, :din0]
  port :i_a3_bm_00_sel0 => [:i_a3_bm_00, :sel0]
  port :i_a3_bm_00_din1 => [:i_a3_bm_00, :din1]
  port :i_a3_bm_00_sel1 => [:i_a3_bm_00, :sel1]
  port :i_a3_bm_00_din2 => [:i_a3_bm_00, :din2]
  port :i_a3_bm_00_sel2 => [:i_a3_bm_00, :sel2]
  port :i_a3_bm_00_din3 => [:i_a3_bm_00, :din3]
  port :i_a3_bm_00_sel3 => [:i_a3_bm_00, :sel3]
  port :rs2_3x => [:i_a3_bm_00, :din4]
  port :i_a3_bm_00_sel4 => [:i_a3_bm_00, :sel4]
  port [:i_a3_bm_00, :dout] => :i_a3_bm_00_dout

  instance :i_a3_bm_01, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a3_bm_01_din0 => [:i_a3_bm_01, :din0]
  port :i_a3_bm_01_sel0 => [:i_a3_bm_01, :sel0]
  port :i_a3_bm_01_din1 => [:i_a3_bm_01, :din1]
  port :i_a3_bm_01_sel1 => [:i_a3_bm_01, :sel1]
  port :i_a3_bm_01_din2 => [:i_a3_bm_01, :din2]
  port :i_a3_bm_01_sel2 => [:i_a3_bm_01, :sel2]
  port :i_a3_bm_01_din3 => [:i_a3_bm_01, :din3]
  port :i_a3_bm_01_sel3 => [:i_a3_bm_01, :sel3]
  port :rs2_3x => [:i_a3_bm_01, :din4]
  port :i_a3_bm_01_sel4 => [:i_a3_bm_01, :sel4]
  port [:i_a3_bm_01, :dout] => :i_a3_bm_01_dout

  instance :i_a3_bm_02, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a3_bm_02_din0 => [:i_a3_bm_02, :din0]
  port :i_a3_bm_02_sel0 => [:i_a3_bm_02, :sel0]
  port :i_a3_bm_02_din1 => [:i_a3_bm_02, :din1]
  port :i_a3_bm_02_sel1 => [:i_a3_bm_02, :sel1]
  port :i_a3_bm_02_din2 => [:i_a3_bm_02, :din2]
  port :i_a3_bm_02_sel2 => [:i_a3_bm_02, :sel2]
  port :i_a3_bm_02_din3 => [:i_a3_bm_02, :din3]
  port :i_a3_bm_02_sel3 => [:i_a3_bm_02, :sel3]
  port :rs2_3x => [:i_a3_bm_02, :din4]
  port :i_a3_bm_02_sel4 => [:i_a3_bm_02, :sel4]
  port [:i_a3_bm_02, :dout] => :i_a3_bm_02_dout

  instance :i_a3_bm_03, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a3_bm_03_din0 => [:i_a3_bm_03, :din0]
  port :i_a3_bm_03_sel0 => [:i_a3_bm_03, :sel0]
  port :i_a3_bm_03_din1 => [:i_a3_bm_03, :din1]
  port :i_a3_bm_03_sel1 => [:i_a3_bm_03, :sel1]
  port :i_a3_bm_03_din2 => [:i_a3_bm_03, :din2]
  port :i_a3_bm_03_sel2 => [:i_a3_bm_03, :sel2]
  port :i_a3_bm_03_din3 => [:i_a3_bm_03, :din3]
  port :i_a3_bm_03_sel3 => [:i_a3_bm_03, :sel3]
  port :rs2_3x => [:i_a3_bm_03, :din4]
  port :i_a3_bm_03_sel4 => [:i_a3_bm_03, :sel4]
  port [:i_a3_bm_03, :dout] => :i_a3_bm_03_dout

  instance :i_a3_bm_04, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a3_bm_04_din0 => [:i_a3_bm_04, :din0]
  port :i_a3_bm_04_sel0 => [:i_a3_bm_04, :sel0]
  port :i_a3_bm_04_din1 => [:i_a3_bm_04, :din1]
  port :i_a3_bm_04_sel1 => [:i_a3_bm_04, :sel1]
  port :i_a3_bm_04_din2 => [:i_a3_bm_04, :din2]
  port :i_a3_bm_04_sel2 => [:i_a3_bm_04, :sel2]
  port :i_a3_bm_04_din3 => [:i_a3_bm_04, :din3]
  port :i_a3_bm_04_sel3 => [:i_a3_bm_04, :sel3]
  port :rs2_3x => [:i_a3_bm_04, :din4]
  port :i_a3_bm_04_sel4 => [:i_a3_bm_04, :sel4]
  port [:i_a3_bm_04, :dout] => :i_a3_bm_04_dout

  instance :i_a3_bm_05, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a3_bm_05_din0 => [:i_a3_bm_05, :din0]
  port :i_a3_bm_05_sel0 => [:i_a3_bm_05, :sel0]
  port :i_a3_bm_05_din1 => [:i_a3_bm_05, :din1]
  port :i_a3_bm_05_sel1 => [:i_a3_bm_05, :sel1]
  port :i_a3_bm_05_din2 => [:i_a3_bm_05, :din2]
  port :i_a3_bm_05_sel2 => [:i_a3_bm_05, :sel2]
  port :i_a3_bm_05_din3 => [:i_a3_bm_05, :din3]
  port :i_a3_bm_05_sel3 => [:i_a3_bm_05, :sel3]
  port :rs2_3x => [:i_a3_bm_05, :din4]
  port :i_a3_bm_05_sel4 => [:i_a3_bm_05, :sel4]
  port [:i_a3_bm_05, :dout] => :i_a3_bm_05_dout

  instance :i_a3_bm_06, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a3_bm_06_din0 => [:i_a3_bm_06, :din0]
  port :i_a3_bm_06_sel0 => [:i_a3_bm_06, :sel0]
  port :i_a3_bm_06_din1 => [:i_a3_bm_06, :din1]
  port :i_a3_bm_06_sel1 => [:i_a3_bm_06, :sel1]
  port :i_a3_bm_06_din2 => [:i_a3_bm_06, :din2]
  port :i_a3_bm_06_sel2 => [:i_a3_bm_06, :sel2]
  port :i_a3_bm_06_din3 => [:i_a3_bm_06, :din3]
  port :i_a3_bm_06_sel3 => [:i_a3_bm_06, :sel3]
  port :rs2_3x => [:i_a3_bm_06, :din4]
  port :i_a3_bm_06_sel4 => [:i_a3_bm_06, :sel4]
  port [:i_a3_bm_06, :dout] => :i_a3_bm_06_dout

  instance :i_a3_bm_07, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a3_bm_07_din0 => [:i_a3_bm_07, :din0]
  port :i_a3_bm_07_sel0 => [:i_a3_bm_07, :sel0]
  port :i_a3_bm_07_din1 => [:i_a3_bm_07, :din1]
  port :i_a3_bm_07_sel1 => [:i_a3_bm_07, :sel1]
  port :i_a3_bm_07_din2 => [:i_a3_bm_07, :din2]
  port :i_a3_bm_07_sel2 => [:i_a3_bm_07, :sel2]
  port :i_a3_bm_07_din3 => [:i_a3_bm_07, :din3]
  port :i_a3_bm_07_sel3 => [:i_a3_bm_07, :sel3]
  port :rs2_3x => [:i_a3_bm_07, :din4]
  port :i_a3_bm_07_sel4 => [:i_a3_bm_07, :sel4]
  port [:i_a3_bm_07, :dout] => :i_a3_bm_07_dout

  instance :i_a3_bm_08, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a3_bm_08_din0 => [:i_a3_bm_08, :din0]
  port :i_a3_bm_08_sel0 => [:i_a3_bm_08, :sel0]
  port :i_a3_bm_08_din1 => [:i_a3_bm_08, :din1]
  port :i_a3_bm_08_sel1 => [:i_a3_bm_08, :sel1]
  port :i_a3_bm_08_din2 => [:i_a3_bm_08, :din2]
  port :i_a3_bm_08_sel2 => [:i_a3_bm_08, :sel2]
  port :i_a3_bm_08_din3 => [:i_a3_bm_08, :din3]
  port :i_a3_bm_08_sel3 => [:i_a3_bm_08, :sel3]
  port :rs2_3x => [:i_a3_bm_08, :din4]
  port :i_a3_bm_08_sel4 => [:i_a3_bm_08, :sel4]
  port [:i_a3_bm_08, :dout] => :i_a3_bm_08_dout

  instance :a3_csa1_1, FguFpyDpCsa32MacroStack88cWidth69
  port :a3_csa1_1_i0 => [:a3_csa1_1, :i0]
  port :bm01 => [:a3_csa1_1, :i1]
  port :a3_csa1_1_i2 => [:a3_csa1_1, :i2]
  port [:a3_csa1_1, :carry] => :a3_csa1_1_carry
  port [:a3_csa1_1, :sum] => :a3_csa1_1_sum

  instance :a3_csa1_2, FguFpyDpCsa32MacroStack88cWidth69
  port :a3_csa1_2_i0 => [:a3_csa1_2, :i0]
  port :bm04 => [:a3_csa1_2, :i1]
  port :a3_csa1_2_i2 => [:a3_csa1_2, :i2]
  port [:a3_csa1_2, :carry] => :a3_csa1_2_carry
  port [:a3_csa1_2, :sum] => :a3_csa1_2_sum

  instance :a3_csa1_3, FguFpyDpCsa32MacroStack88cWidth69
  port :a3_csa1_3_i0 => [:a3_csa1_3, :i0]
  port :bm07 => [:a3_csa1_3, :i1]
  port :a3_csa1_3_i2 => [:a3_csa1_3, :i2]
  port [:a3_csa1_3, :carry] => :a3_csa1_3_carry
  port [:a3_csa1_3, :sum] => :a3_csa1_3_sum

  instance :a3_csa2_1, FguFpyDpCsa32MacroStack88cWidth73
  port :a3_csa2_1_i0 => [:a3_csa2_1, :i0]
  port :a3_csa1_2_s => [:a3_csa2_1, :i1]
  port :a3_csa2_1_i2 => [:a3_csa2_1, :i2]
  port [:a3_csa2_1, :carry] => :a3_csa2_1_carry
  port [:a3_csa2_1, :sum] => :a3_csa2_1_sum

  instance :a3_csa2_2, FguFpyDpCsa32MacroStack88cWidth69
  port :a3_csa2_2_i0 => [:a3_csa2_2, :i0]
  port :a3_csa1_2_c => [:a3_csa2_2, :i1]
  port :a3_csa2_2_i2 => [:a3_csa2_2, :i2]
  port [:a3_csa2_2, :carry] => :a3_csa2_2_carry
  port [:a3_csa2_2, :sum] => :a3_csa2_2_sum

  instance :a3_csa3_1, FguFpyDpCsa42MacroStack88cWidth81
  port :a3_csa3_1_i0 => [:a3_csa3_1, :i0]
  port :a3_csa3_1_i1 => [:a3_csa3_1, :i1]
  port :a3_csa3_1_i2 => [:a3_csa3_1, :i2]
  port :a3_csa2_2_s => [:a3_csa3_1, :i3]
  port :a3_csa3_1_cin => [:a3_csa3_1, :cin]
  port [:a3_csa3_1, :cout] => :a3_csa3_1_unused
  port [:a3_csa3_1, :carry] => :a3_csa3_1_carry
  port [:a3_csa3_1, :sum] => :a3_csa3_1_sum

  instance :i_a3_s_ff_a, FguFpyDpMsffMacroStack88cWidth39
  port :i_a3_s_ff_a_din => [:i_a3_s_ff_a, :din]
  port :l2clk => [:i_a3_s_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a3_s_ff_a, :en]
  port :se => [:i_a3_s_ff_a, :se]
  port :i_a3_s_ff_a_scanin => [:i_a3_s_ff_a, :scan_in]
  port :siclk => [:i_a3_s_ff_a, :siclk]
  port :soclk => [:i_a3_s_ff_a, :soclk]
  port :pce_ov => [:i_a3_s_ff_a, :pce_ov]
  port :stop => [:i_a3_s_ff_a, :stop]
  port [:i_a3_s_ff_a, :dout] => :i_a3_s_ff_a_dout
  port [:i_a3_s_ff_a, :scan_out] => :i_a3_s_ff_a_scanout

  instance :i_a3_s_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a3_s_ff_b_din => [:i_a3_s_ff_b, :din]
  port :l2clk => [:i_a3_s_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a3_s_ff_b, :en]
  port :se => [:i_a3_s_ff_b, :se]
  port :i_a3_s_ff_b_scanin => [:i_a3_s_ff_b, :scan_in]
  port :siclk => [:i_a3_s_ff_b, :siclk]
  port :soclk => [:i_a3_s_ff_b, :soclk]
  port :pce_ov => [:i_a3_s_ff_b, :pce_ov]
  port :stop => [:i_a3_s_ff_b, :stop]
  port [:i_a3_s_ff_b, :dout] => :i_a3_s_ff_b_dout
  port [:i_a3_s_ff_b, :scan_out] => :i_a3_s_ff_b_scanout

  instance :i_a3_c_ff_a, FguFpyDpMsffMacroStack88cWidth37
  port :i_a3_c_ff_a_din => [:i_a3_c_ff_a, :din]
  port :l2clk => [:i_a3_c_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a3_c_ff_a, :en]
  port :se => [:i_a3_c_ff_a, :se]
  port :i_a3_c_ff_a_scanin => [:i_a3_c_ff_a, :scan_in]
  port :siclk => [:i_a3_c_ff_a, :siclk]
  port :soclk => [:i_a3_c_ff_a, :soclk]
  port :pce_ov => [:i_a3_c_ff_a, :pce_ov]
  port :stop => [:i_a3_c_ff_a, :stop]
  port [:i_a3_c_ff_a, :dout] => :i_a3_c_ff_a_dout
  port [:i_a3_c_ff_a, :scan_out] => :i_a3_c_ff_a_scanout

  instance :i_a3_c_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a3_c_ff_b_din => [:i_a3_c_ff_b, :din]
  port :l2clk => [:i_a3_c_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a3_c_ff_b, :en]
  port :se => [:i_a3_c_ff_b, :se]
  port :i_a3_c_ff_b_scanin => [:i_a3_c_ff_b, :scan_in]
  port :siclk => [:i_a3_c_ff_b, :siclk]
  port :soclk => [:i_a3_c_ff_b, :soclk]
  port :pce_ov => [:i_a3_c_ff_b, :pce_ov]
  port :stop => [:i_a3_c_ff_b, :stop]
  port [:i_a3_c_ff_b, :dout] => :i_a3_c_ff_b_dout
  port [:i_a3_c_ff_b, :scan_out] => :i_a3_c_ff_b_scanout

  instance :a32_xor4_1, FguFpyDpXorMacroPorts2Stack88cWidth63
  port :a32_xor4_1_din0 => [:a32_xor4_1, :din0]
  port :a32_xor4_1_din1 => [:a32_xor4_1, :din1]
  port [:a32_xor4_1, :dout] => :a32_xor4_1_dout

  instance :i_a32_x_ff_a, FguFpyDpMsffMacroStack88cWidth44
  port :i_a32_x_ff_a_din => [:i_a32_x_ff_a, :din]
  port :l2clk => [:i_a32_x_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a32_x_ff_a, :en]
  port :se => [:i_a32_x_ff_a, :se]
  port :i_a32_x_ff_a_scanin => [:i_a32_x_ff_a, :scan_in]
  port :siclk => [:i_a32_x_ff_a, :siclk]
  port :soclk => [:i_a32_x_ff_a, :soclk]
  port :pce_ov => [:i_a32_x_ff_a, :pce_ov]
  port :stop => [:i_a32_x_ff_a, :stop]
  port [:i_a32_x_ff_a, :dout] => :i_a32_x_ff_a_dout
  port [:i_a32_x_ff_a, :scan_out] => :i_a32_x_ff_a_scanout

  instance :i_a32_x_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a32_x_ff_b_din => [:i_a32_x_ff_b, :din]
  port :l2clk => [:i_a32_x_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a32_x_ff_b, :en]
  port :se => [:i_a32_x_ff_b, :se]
  port :i_a32_x_ff_b_scanin => [:i_a32_x_ff_b, :scan_in]
  port :siclk => [:i_a32_x_ff_b, :siclk]
  port :soclk => [:i_a32_x_ff_b, :soclk]
  port :pce_ov => [:i_a32_x_ff_b, :pce_ov]
  port :stop => [:i_a32_x_ff_b, :stop]
  port [:i_a32_x_ff_b, :dout] => :i_a32_x_ff_b_dout
  port [:i_a32_x_ff_b, :scan_out] => :i_a32_x_ff_b_scanout

  instance :i_a2_be_ff_a, FguFpyDpMsffMacroStack88cWidth31
  port :i_a2_be_ff_a_din => [:i_a2_be_ff_a, :din]
  port :l2clk => [:i_a2_be_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a2_be_ff_a, :en]
  port :se => [:i_a2_be_ff_a, :se]
  port :i_a2_be_ff_a_scanin => [:i_a2_be_ff_a, :scan_in]
  port :siclk => [:i_a2_be_ff_a, :siclk]
  port :soclk => [:i_a2_be_ff_a, :soclk]
  port :pce_ov => [:i_a2_be_ff_a, :pce_ov]
  port :stop => [:i_a2_be_ff_a, :stop]
  port [:i_a2_be_ff_a, :dout] => :i_a2_be_ff_a_dout
  port [:i_a2_be_ff_a, :scan_out] => :i_a2_be_ff_a_scanout

  instance :i_a2_be_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a2_be_ff_b_din => [:i_a2_be_ff_b, :din]
  port :l2clk => [:i_a2_be_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a2_be_ff_b, :en]
  port :se => [:i_a2_be_ff_b, :se]
  port :i_a2_be_ff_b_scanin => [:i_a2_be_ff_b, :scan_in]
  port :siclk => [:i_a2_be_ff_b, :siclk]
  port :soclk => [:i_a2_be_ff_b, :soclk]
  port :pce_ov => [:i_a2_be_ff_b, :pce_ov]
  port :stop => [:i_a2_be_ff_b, :stop]
  port [:i_a2_be_ff_b, :dout] => :i_a2_be_ff_b_dout
  port [:i_a2_be_ff_b, :scan_out] => :i_a2_be_ff_b_scanout

  instance :i_a2_rs2_fx1_ebuf, FguFpyDpBuffMacroStack88cWidth3
  port :i_a2_rs2_fx1_ebuf_din => [:i_a2_rs2_fx1_ebuf, :din]
  port [:i_a2_rs2_fx1_ebuf, :dout] => :i_a2_rs2_fx1_ebuf_dout

  instance :i_a2_rs2_ff, FguFpyDpMsffMacroMuxAopePorts5Stack88cWidth64
  port :i_a2_rs2_ff_din0 => [:i_a2_rs2_ff, :din0]
  port :i_a2_rs2_ff_din1 => [:i_a2_rs2_ff, :din1]
  port :i_a2_rs2_ff_din2 => [:i_a2_rs2_ff, :din2]
  port :spu_fgu_rs2_fx1 => [:i_a2_rs2_ff, :din3]
  port :fad_rs2_fmt_fx1_rep1 => [:i_a2_rs2_ff, :din4]
  port :i_a2_rs2_ff_sel0 => [:i_a2_rs2_ff, :sel0]
  port :i_a2_rs2_ff_sel1 => [:i_a2_rs2_ff, :sel1]
  port :i_a2_rs2_ff_sel2 => [:i_a2_rs2_ff, :sel2]
  port :i_a2_rs2_ff_sel3 => [:i_a2_rs2_ff, :sel3]
  port :l2clk => [:i_a2_rs2_ff, :clk]
  port :mul_clken_rep0 => [:i_a2_rs2_ff, :en]
  port :se => [:i_a2_rs2_ff, :se]
  port :i_a2_rs2_ff_scanin => [:i_a2_rs2_ff, :scan_in]
  port :siclk => [:i_a2_rs2_ff, :siclk]
  port :soclk => [:i_a2_rs2_ff, :soclk]
  port :pce_ov => [:i_a2_rs2_ff, :pce_ov]
  port :stop => [:i_a2_rs2_ff, :stop]
  port [:i_a2_rs2_ff, :dout] => :i_a2_rs2_ff_dout
  port [:i_a2_rs2_ff, :scan_out] => :i_a2_rs2_ff_scanout

  instance :i_a2_rs2_buf, FguFpyDpBuffMacroStack88cWidth64
  port :a2_rs2_ff => [:i_a2_rs2_buf, :din]
  port [:i_a2_rs2_buf, :dout] => :i_a2_rs2_buf_dout

  instance :i_a2_rs2_inv, FguFpyDpInvMacroStack88cWidth64
  port :a2_rs2_ff => [:i_a2_rs2_inv, :din]
  port [:i_a2_rs2_inv, :dout] => :i_a2_rs2_inv_dout

  instance :i_a2_bm_09, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a2_bm_09_din0 => [:i_a2_bm_09, :din0]
  port :i_a2_bm_09_sel0 => [:i_a2_bm_09, :sel0]
  port :i_a2_bm_09_din1 => [:i_a2_bm_09, :din1]
  port :i_a2_bm_09_sel1 => [:i_a2_bm_09, :sel1]
  port :i_a2_bm_09_din2 => [:i_a2_bm_09, :din2]
  port :i_a2_bm_09_sel2 => [:i_a2_bm_09, :sel2]
  port :i_a2_bm_09_din3 => [:i_a2_bm_09, :din3]
  port :i_a2_bm_09_sel3 => [:i_a2_bm_09, :sel3]
  port :rs2_3x => [:i_a2_bm_09, :din4]
  port :i_a2_bm_09_sel4 => [:i_a2_bm_09, :sel4]
  port [:i_a2_bm_09, :dout] => :i_a2_bm_09_dout

  instance :i_a2_bm_10, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a2_bm_10_din0 => [:i_a2_bm_10, :din0]
  port :i_a2_bm_10_sel0 => [:i_a2_bm_10, :sel0]
  port :i_a2_bm_10_din1 => [:i_a2_bm_10, :din1]
  port :i_a2_bm_10_sel1 => [:i_a2_bm_10, :sel1]
  port :i_a2_bm_10_din2 => [:i_a2_bm_10, :din2]
  port :i_a2_bm_10_sel2 => [:i_a2_bm_10, :sel2]
  port :i_a2_bm_10_din3 => [:i_a2_bm_10, :din3]
  port :i_a2_bm_10_sel3 => [:i_a2_bm_10, :sel3]
  port :rs2_3x => [:i_a2_bm_10, :din4]
  port :i_a2_bm_10_sel4 => [:i_a2_bm_10, :sel4]
  port [:i_a2_bm_10, :dout] => :i_a2_bm_10_dout

  instance :i_a2_bm_11, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a2_bm_11_din0 => [:i_a2_bm_11, :din0]
  port :i_a2_bm_11_sel0 => [:i_a2_bm_11, :sel0]
  port :i_a2_bm_11_din1 => [:i_a2_bm_11, :din1]
  port :i_a2_bm_11_sel1 => [:i_a2_bm_11, :sel1]
  port :i_a2_bm_11_din2 => [:i_a2_bm_11, :din2]
  port :i_a2_bm_11_sel2 => [:i_a2_bm_11, :sel2]
  port :i_a2_bm_11_din3 => [:i_a2_bm_11, :din3]
  port :i_a2_bm_11_sel3 => [:i_a2_bm_11, :sel3]
  port :rs2_3x => [:i_a2_bm_11, :din4]
  port :i_a2_bm_11_sel4 => [:i_a2_bm_11, :sel4]
  port [:i_a2_bm_11, :dout] => :i_a2_bm_11_dout

  instance :i_a2_bm_12, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a2_bm_12_din0 => [:i_a2_bm_12, :din0]
  port :i_a2_bm_12_sel0 => [:i_a2_bm_12, :sel0]
  port :i_a2_bm_12_din1 => [:i_a2_bm_12, :din1]
  port :i_a2_bm_12_sel1 => [:i_a2_bm_12, :sel1]
  port :i_a2_bm_12_din2 => [:i_a2_bm_12, :din2]
  port :i_a2_bm_12_sel2 => [:i_a2_bm_12, :sel2]
  port :i_a2_bm_12_din3 => [:i_a2_bm_12, :din3]
  port :i_a2_bm_12_sel3 => [:i_a2_bm_12, :sel3]
  port :rs2_3x => [:i_a2_bm_12, :din4]
  port :i_a2_bm_12_sel4 => [:i_a2_bm_12, :sel4]
  port [:i_a2_bm_12, :dout] => :i_a2_bm_12_dout

  instance :i_a2_bm_13, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a2_bm_13_din0 => [:i_a2_bm_13, :din0]
  port :i_a2_bm_13_sel0 => [:i_a2_bm_13, :sel0]
  port :i_a2_bm_13_din1 => [:i_a2_bm_13, :din1]
  port :i_a2_bm_13_sel1 => [:i_a2_bm_13, :sel1]
  port :i_a2_bm_13_din2 => [:i_a2_bm_13, :din2]
  port :i_a2_bm_13_sel2 => [:i_a2_bm_13, :sel2]
  port :i_a2_bm_13_din3 => [:i_a2_bm_13, :din3]
  port :i_a2_bm_13_sel3 => [:i_a2_bm_13, :sel3]
  port :rs2_3x => [:i_a2_bm_13, :din4]
  port :i_a2_bm_13_sel4 => [:i_a2_bm_13, :sel4]
  port [:i_a2_bm_13, :dout] => :i_a2_bm_13_dout

  instance :i_a2_bm_14, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a2_bm_14_din0 => [:i_a2_bm_14, :din0]
  port :i_a2_bm_14_sel0 => [:i_a2_bm_14, :sel0]
  port :i_a2_bm_14_din1 => [:i_a2_bm_14, :din1]
  port :i_a2_bm_14_sel1 => [:i_a2_bm_14, :sel1]
  port :i_a2_bm_14_din2 => [:i_a2_bm_14, :din2]
  port :i_a2_bm_14_sel2 => [:i_a2_bm_14, :sel2]
  port :i_a2_bm_14_din3 => [:i_a2_bm_14, :din3]
  port :i_a2_bm_14_sel3 => [:i_a2_bm_14, :sel3]
  port :rs2_3x => [:i_a2_bm_14, :din4]
  port :i_a2_bm_14_sel4 => [:i_a2_bm_14, :sel4]
  port [:i_a2_bm_14, :dout] => :i_a2_bm_14_dout

  instance :i_a2_bm_15, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a2_bm_15_din0 => [:i_a2_bm_15, :din0]
  port :i_a2_bm_15_sel0 => [:i_a2_bm_15, :sel0]
  port :i_a2_bm_15_din1 => [:i_a2_bm_15, :din1]
  port :i_a2_bm_15_sel1 => [:i_a2_bm_15, :sel1]
  port :i_a2_bm_15_din2 => [:i_a2_bm_15, :din2]
  port :i_a2_bm_15_sel2 => [:i_a2_bm_15, :sel2]
  port :i_a2_bm_15_din3 => [:i_a2_bm_15, :din3]
  port :i_a2_bm_15_sel3 => [:i_a2_bm_15, :sel3]
  port :rs2_3x => [:i_a2_bm_15, :din4]
  port :i_a2_bm_15_sel4 => [:i_a2_bm_15, :sel4]
  port [:i_a2_bm_15, :dout] => :i_a2_bm_15_dout

  instance :i_a2_bm_16, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a2_bm_16_din0 => [:i_a2_bm_16, :din0]
  port :i_a2_bm_16_sel0 => [:i_a2_bm_16, :sel0]
  port :i_a2_bm_16_din1 => [:i_a2_bm_16, :din1]
  port :i_a2_bm_16_sel1 => [:i_a2_bm_16, :sel1]
  port :i_a2_bm_16_din2 => [:i_a2_bm_16, :din2]
  port :i_a2_bm_16_sel2 => [:i_a2_bm_16, :sel2]
  port :i_a2_bm_16_din3 => [:i_a2_bm_16, :din3]
  port :i_a2_bm_16_sel3 => [:i_a2_bm_16, :sel3]
  port :rs2_3x => [:i_a2_bm_16, :din4]
  port :i_a2_bm_16_sel4 => [:i_a2_bm_16, :sel4]
  port [:i_a2_bm_16, :dout] => :i_a2_bm_16_dout

  instance :i_a2_bm_17, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a2_bm_17_din0 => [:i_a2_bm_17, :din0]
  port :i_a2_bm_17_sel0 => [:i_a2_bm_17, :sel0]
  port :i_a2_bm_17_din1 => [:i_a2_bm_17, :din1]
  port :i_a2_bm_17_sel1 => [:i_a2_bm_17, :sel1]
  port :i_a2_bm_17_din2 => [:i_a2_bm_17, :din2]
  port :i_a2_bm_17_sel2 => [:i_a2_bm_17, :sel2]
  port :i_a2_bm_17_din3 => [:i_a2_bm_17, :din3]
  port :i_a2_bm_17_sel3 => [:i_a2_bm_17, :sel3]
  port :rs2_3x => [:i_a2_bm_17, :din4]
  port :i_a2_bm_17_sel4 => [:i_a2_bm_17, :sel4]
  port [:i_a2_bm_17, :dout] => :i_a2_bm_17_dout

  instance :a2_csa1_4, FguFpyDpCsa32MacroStack88cWidth69
  port :a2_csa1_4_i0 => [:a2_csa1_4, :i0]
  port :bm10 => [:a2_csa1_4, :i1]
  port :a2_csa1_4_i2 => [:a2_csa1_4, :i2]
  port [:a2_csa1_4, :carry] => :a2_csa1_4_carry
  port [:a2_csa1_4, :sum] => :a2_csa1_4_sum

  instance :a2_csa1_5, FguFpyDpCsa32MacroStack88cWidth69
  port :a2_csa1_5_i0 => [:a2_csa1_5, :i0]
  port :bm13 => [:a2_csa1_5, :i1]
  port :a2_csa1_5_i2 => [:a2_csa1_5, :i2]
  port [:a2_csa1_5, :carry] => :a2_csa1_5_carry
  port [:a2_csa1_5, :sum] => :a2_csa1_5_sum

  instance :a2_csa1_6, FguFpyDpCsa32MacroStack88cWidth69
  port :a2_csa1_6_i0 => [:a2_csa1_6, :i0]
  port :bm16 => [:a2_csa1_6, :i1]
  port :a2_csa1_6_i2 => [:a2_csa1_6, :i2]
  port [:a2_csa1_6, :carry] => :a2_csa1_6_carry
  port [:a2_csa1_6, :sum] => :a2_csa1_6_sum

  instance :a2_csa2_3, FguFpyDpCsa32MacroStack88cWidth73
  port :a2_csa2_3_i0 => [:a2_csa2_3, :i0]
  port :a2_csa1_5_s => [:a2_csa2_3, :i1]
  port :a2_csa2_3_i2 => [:a2_csa2_3, :i2]
  port [:a2_csa2_3, :carry] => :a2_csa2_3_carry
  port [:a2_csa2_3, :sum] => :a2_csa2_3_sum

  instance :a2_csa2_4, FguFpyDpCsa32MacroStack88cWidth69
  port :a2_csa2_4_i0 => [:a2_csa2_4, :i0]
  port :a2_csa1_5_c => [:a2_csa2_4, :i1]
  port :a2_csa2_4_i2 => [:a2_csa2_4, :i2]
  port [:a2_csa2_4, :carry] => :a2_csa2_4_carry
  port [:a2_csa2_4, :sum] => :a2_csa2_4_sum

  instance :a2_csa3_2, FguFpyDpCsa42MacroStack88cWidth81
  port :a2_csa3_2_i0 => [:a2_csa3_2, :i0]
  port :a2_csa3_2_i1 => [:a2_csa3_2, :i1]
  port :a2_csa3_2_i2 => [:a2_csa3_2, :i2]
  port :a2_csa2_4_s => [:a2_csa3_2, :i3]
  port :a2_csa3_2_cin => [:a2_csa3_2, :cin]
  port [:a2_csa3_2, :cout] => :a2_csa3_2_unused
  port [:a2_csa3_2, :carry] => :a2_csa3_2_carry
  port [:a2_csa3_2, :sum] => :a2_csa3_2_sum

  instance :i_a2_s_ff_a, FguFpyDpMsffMacroStack88cWidth41
  port :i_a2_s_ff_a_din => [:i_a2_s_ff_a, :din]
  port :l2clk => [:i_a2_s_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a2_s_ff_a, :en]
  port :se => [:i_a2_s_ff_a, :se]
  port :i_a2_s_ff_a_scanin => [:i_a2_s_ff_a, :scan_in]
  port :siclk => [:i_a2_s_ff_a, :siclk]
  port :soclk => [:i_a2_s_ff_a, :soclk]
  port :pce_ov => [:i_a2_s_ff_a, :pce_ov]
  port :stop => [:i_a2_s_ff_a, :stop]
  port [:i_a2_s_ff_a, :dout] => :i_a2_s_ff_a_dout
  port [:i_a2_s_ff_a, :scan_out] => :i_a2_s_ff_a_scanout

  instance :i_a2_s_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a2_s_ff_b_din => [:i_a2_s_ff_b, :din]
  port :l2clk => [:i_a2_s_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a2_s_ff_b, :en]
  port :se => [:i_a2_s_ff_b, :se]
  port :i_a2_s_ff_b_scanin => [:i_a2_s_ff_b, :scan_in]
  port :siclk => [:i_a2_s_ff_b, :siclk]
  port :soclk => [:i_a2_s_ff_b, :soclk]
  port :pce_ov => [:i_a2_s_ff_b, :pce_ov]
  port :stop => [:i_a2_s_ff_b, :stop]
  port [:i_a2_s_ff_b, :dout] => :i_a2_s_ff_b_dout
  port [:i_a2_s_ff_b, :scan_out] => :i_a2_s_ff_b_scanout

  instance :i_a2_c_ff_a, FguFpyDpMsffMacroStack88cWidth37
  port :i_a2_c_ff_a_din => [:i_a2_c_ff_a, :din]
  port :l2clk => [:i_a2_c_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a2_c_ff_a, :en]
  port :se => [:i_a2_c_ff_a, :se]
  port :i_a2_c_ff_a_scanin => [:i_a2_c_ff_a, :scan_in]
  port :siclk => [:i_a2_c_ff_a, :siclk]
  port :soclk => [:i_a2_c_ff_a, :soclk]
  port :pce_ov => [:i_a2_c_ff_a, :pce_ov]
  port :stop => [:i_a2_c_ff_a, :stop]
  port [:i_a2_c_ff_a, :dout] => :i_a2_c_ff_a_dout
  port [:i_a2_c_ff_a, :scan_out] => :i_a2_c_ff_a_scanout

  instance :i_a2_c_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a2_c_ff_b_din => [:i_a2_c_ff_b, :din]
  port :l2clk => [:i_a2_c_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a2_c_ff_b, :en]
  port :se => [:i_a2_c_ff_b, :se]
  port :i_a2_c_ff_b_scanin => [:i_a2_c_ff_b, :scan_in]
  port :siclk => [:i_a2_c_ff_b, :siclk]
  port :soclk => [:i_a2_c_ff_b, :soclk]
  port :pce_ov => [:i_a2_c_ff_b, :pce_ov]
  port :stop => [:i_a2_c_ff_b, :stop]
  port [:i_a2_c_ff_b, :dout] => :i_a2_c_ff_b_dout
  port [:i_a2_c_ff_b, :scan_out] => :i_a2_c_ff_b_scanout

  instance :i_a1_be_ff, FguFpyDpMsffMacroStack88cWidth64
  port :i_a1_be_ff_din => [:i_a1_be_ff, :din]
  port :l2clk => [:i_a1_be_ff, :clk]
  port :mul_clken_rep0 => [:i_a1_be_ff, :en]
  port :se => [:i_a1_be_ff, :se]
  port :i_a1_be_ff_scanin => [:i_a1_be_ff, :scan_in]
  port :siclk => [:i_a1_be_ff, :siclk]
  port :soclk => [:i_a1_be_ff, :soclk]
  port :pce_ov => [:i_a1_be_ff, :pce_ov]
  port :stop => [:i_a1_be_ff, :stop]
  port [:i_a1_be_ff, :dout] => :i_a1_be_ff_dout
  port [:i_a1_be_ff, :scan_out] => :i_a1_be_ff_scanout

  instance :i_a1_rs2_fx1_ebuf, FguFpyDpBuffMacroStack88cWidth2
  port :i_a1_rs2_fx1_ebuf_din => [:i_a1_rs2_fx1_ebuf, :din]
  port [:i_a1_rs2_fx1_ebuf, :dout] => :i_a1_rs2_fx1_ebuf_dout

  instance :i_a1_rs2_ff, FguFpyDpMsffMacroMuxAopePorts4Stack88cWidth64
  port :i_a1_rs2_ff_din0 => [:i_a1_rs2_ff, :din0]
  port :i_a1_rs2_ff_din1 => [:i_a1_rs2_ff, :din1]
  port :spu_fgu_rs2_fx1 => [:i_a1_rs2_ff, :din2]
  port :fad_rs2_fmt_fx1_rep0 => [:i_a1_rs2_ff, :din3]
  port :i_a1_rs2_ff_sel0 => [:i_a1_rs2_ff, :sel0]
  port :i_a1_rs2_ff_sel1 => [:i_a1_rs2_ff, :sel1]
  port :i_a1_rs2_ff_sel2 => [:i_a1_rs2_ff, :sel2]
  port :l2clk => [:i_a1_rs2_ff, :clk]
  port :mul_clken_rep0 => [:i_a1_rs2_ff, :en]
  port :se => [:i_a1_rs2_ff, :se]
  port :i_a1_rs2_ff_scanin => [:i_a1_rs2_ff, :scan_in]
  port :siclk => [:i_a1_rs2_ff, :siclk]
  port :soclk => [:i_a1_rs2_ff, :soclk]
  port :pce_ov => [:i_a1_rs2_ff, :pce_ov]
  port :stop => [:i_a1_rs2_ff, :stop]
  port [:i_a1_rs2_ff, :dout] => :i_a1_rs2_ff_dout
  port [:i_a1_rs2_ff, :scan_out] => :i_a1_rs2_ff_scanout

  instance :i_a1_rs2_buf, FguFpyDpBuffMacroStack88cWidth64
  port :a1_rs2_ff => [:i_a1_rs2_buf, :din]
  port [:i_a1_rs2_buf, :dout] => :i_a1_rs2_buf_dout

  instance :i_a1_rs2_inv, FguFpyDpInvMacroStack88cWidth64
  port :a1_rs2_ff => [:i_a1_rs2_inv, :din]
  port [:i_a1_rs2_inv, :dout] => :i_a1_rs2_inv_dout

  instance :i_a1_bm_18, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a1_bm_18_din0 => [:i_a1_bm_18, :din0]
  port :i_a1_bm_18_sel0 => [:i_a1_bm_18, :sel0]
  port :i_a1_bm_18_din1 => [:i_a1_bm_18, :din1]
  port :i_a1_bm_18_sel1 => [:i_a1_bm_18, :sel1]
  port :i_a1_bm_18_din2 => [:i_a1_bm_18, :din2]
  port :i_a1_bm_18_sel2 => [:i_a1_bm_18, :sel2]
  port :i_a1_bm_18_din3 => [:i_a1_bm_18, :din3]
  port :i_a1_bm_18_sel3 => [:i_a1_bm_18, :sel3]
  port :rs2_3x => [:i_a1_bm_18, :din4]
  port :i_a1_bm_18_sel4 => [:i_a1_bm_18, :sel4]
  port [:i_a1_bm_18, :dout] => :i_a1_bm_18_dout

  instance :i_a1_bm_19, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a1_bm_19_din0 => [:i_a1_bm_19, :din0]
  port :i_a1_bm_19_sel0 => [:i_a1_bm_19, :sel0]
  port :i_a1_bm_19_din1 => [:i_a1_bm_19, :din1]
  port :i_a1_bm_19_sel1 => [:i_a1_bm_19, :sel1]
  port :i_a1_bm_19_din2 => [:i_a1_bm_19, :din2]
  port :i_a1_bm_19_sel2 => [:i_a1_bm_19, :sel2]
  port :i_a1_bm_19_din3 => [:i_a1_bm_19, :din3]
  port :i_a1_bm_19_sel3 => [:i_a1_bm_19, :sel3]
  port :rs2_3x => [:i_a1_bm_19, :din4]
  port :i_a1_bm_19_sel4 => [:i_a1_bm_19, :sel4]
  port [:i_a1_bm_19, :dout] => :i_a1_bm_19_dout

  instance :i_a1_bm_20, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a1_bm_20_din0 => [:i_a1_bm_20, :din0]
  port :i_a1_bm_20_sel0 => [:i_a1_bm_20, :sel0]
  port :i_a1_bm_20_din1 => [:i_a1_bm_20, :din1]
  port :i_a1_bm_20_sel1 => [:i_a1_bm_20, :sel1]
  port :i_a1_bm_20_din2 => [:i_a1_bm_20, :din2]
  port :i_a1_bm_20_sel2 => [:i_a1_bm_20, :sel2]
  port :i_a1_bm_20_din3 => [:i_a1_bm_20, :din3]
  port :i_a1_bm_20_sel3 => [:i_a1_bm_20, :sel3]
  port :rs2_3x => [:i_a1_bm_20, :din4]
  port :i_a1_bm_20_sel4 => [:i_a1_bm_20, :sel4]
  port [:i_a1_bm_20, :dout] => :i_a1_bm_20_dout

  instance :i_a1_bm_21, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a1_bm_21_din0 => [:i_a1_bm_21, :din0]
  port :i_a1_bm_21_sel0 => [:i_a1_bm_21, :sel0]
  port :i_a1_bm_21_din1 => [:i_a1_bm_21, :din1]
  port :i_a1_bm_21_sel1 => [:i_a1_bm_21, :sel1]
  port :i_a1_bm_21_din2 => [:i_a1_bm_21, :din2]
  port :i_a1_bm_21_sel2 => [:i_a1_bm_21, :sel2]
  port :i_a1_bm_21_din3 => [:i_a1_bm_21, :din3]
  port :i_a1_bm_21_sel3 => [:i_a1_bm_21, :sel3]
  port :rs2_3x => [:i_a1_bm_21, :din4]
  port :i_a1_bm_21_sel4 => [:i_a1_bm_21, :sel4]
  port [:i_a1_bm_21, :dout] => :i_a1_bm_21_dout

  instance :i_a1_bm_22, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a1_bm_22_din0 => [:i_a1_bm_22, :din0]
  port :i_a1_bm_22_sel0 => [:i_a1_bm_22, :sel0]
  port :i_a1_bm_22_din1 => [:i_a1_bm_22, :din1]
  port :i_a1_bm_22_sel1 => [:i_a1_bm_22, :sel1]
  port :i_a1_bm_22_din2 => [:i_a1_bm_22, :din2]
  port :i_a1_bm_22_sel2 => [:i_a1_bm_22, :sel2]
  port :i_a1_bm_22_din3 => [:i_a1_bm_22, :din3]
  port :i_a1_bm_22_sel3 => [:i_a1_bm_22, :sel3]
  port :rs2_3x => [:i_a1_bm_22, :din4]
  port :i_a1_bm_22_sel4 => [:i_a1_bm_22, :sel4]
  port [:i_a1_bm_22, :dout] => :i_a1_bm_22_dout

  instance :i_a1_bm_23, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a1_bm_23_din0 => [:i_a1_bm_23, :din0]
  port :i_a1_bm_23_sel0 => [:i_a1_bm_23, :sel0]
  port :i_a1_bm_23_din1 => [:i_a1_bm_23, :din1]
  port :i_a1_bm_23_sel1 => [:i_a1_bm_23, :sel1]
  port :i_a1_bm_23_din2 => [:i_a1_bm_23, :din2]
  port :i_a1_bm_23_sel2 => [:i_a1_bm_23, :sel2]
  port :i_a1_bm_23_din3 => [:i_a1_bm_23, :din3]
  port :i_a1_bm_23_sel3 => [:i_a1_bm_23, :sel3]
  port :rs2_3x => [:i_a1_bm_23, :din4]
  port :i_a1_bm_23_sel4 => [:i_a1_bm_23, :sel4]
  port [:i_a1_bm_23, :dout] => :i_a1_bm_23_dout

  instance :i_a1_bm_24, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a1_bm_24_din0 => [:i_a1_bm_24, :din0]
  port :i_a1_bm_24_sel0 => [:i_a1_bm_24, :sel0]
  port :i_a1_bm_24_din1 => [:i_a1_bm_24, :din1]
  port :i_a1_bm_24_sel1 => [:i_a1_bm_24, :sel1]
  port :i_a1_bm_24_din2 => [:i_a1_bm_24, :din2]
  port :i_a1_bm_24_sel2 => [:i_a1_bm_24, :sel2]
  port :i_a1_bm_24_din3 => [:i_a1_bm_24, :din3]
  port :i_a1_bm_24_sel3 => [:i_a1_bm_24, :sel3]
  port :rs2_3x => [:i_a1_bm_24, :din4]
  port :i_a1_bm_24_sel4 => [:i_a1_bm_24, :sel4]
  port [:i_a1_bm_24, :dout] => :i_a1_bm_24_dout

  instance :i_a1_bm_25, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a1_bm_25_din0 => [:i_a1_bm_25, :din0]
  port :i_a1_bm_25_sel0 => [:i_a1_bm_25, :sel0]
  port :i_a1_bm_25_din1 => [:i_a1_bm_25, :din1]
  port :i_a1_bm_25_sel1 => [:i_a1_bm_25, :sel1]
  port :i_a1_bm_25_din2 => [:i_a1_bm_25, :din2]
  port :i_a1_bm_25_sel2 => [:i_a1_bm_25, :sel2]
  port :i_a1_bm_25_din3 => [:i_a1_bm_25, :din3]
  port :i_a1_bm_25_sel3 => [:i_a1_bm_25, :sel3]
  port :rs2_3x => [:i_a1_bm_25, :din4]
  port :i_a1_bm_25_sel4 => [:i_a1_bm_25, :sel4]
  port [:i_a1_bm_25, :dout] => :i_a1_bm_25_dout

  instance :i_a1_bm_26, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a1_bm_26_din0 => [:i_a1_bm_26, :din0]
  port :i_a1_bm_26_sel0 => [:i_a1_bm_26, :sel0]
  port :i_a1_bm_26_din1 => [:i_a1_bm_26, :din1]
  port :i_a1_bm_26_sel1 => [:i_a1_bm_26, :sel1]
  port :i_a1_bm_26_din2 => [:i_a1_bm_26, :din2]
  port :i_a1_bm_26_sel2 => [:i_a1_bm_26, :sel2]
  port :i_a1_bm_26_din3 => [:i_a1_bm_26, :din3]
  port :i_a1_bm_26_sel3 => [:i_a1_bm_26, :sel3]
  port :rs2_3x => [:i_a1_bm_26, :din4]
  port :i_a1_bm_26_sel4 => [:i_a1_bm_26, :sel4]
  port [:i_a1_bm_26, :dout] => :i_a1_bm_26_dout

  instance :a1_csa1_7, FguFpyDpCsa32MacroStack88cWidth69
  port :a1_csa1_7_i0 => [:a1_csa1_7, :i0]
  port :bm19 => [:a1_csa1_7, :i1]
  port :a1_csa1_7_i2 => [:a1_csa1_7, :i2]
  port [:a1_csa1_7, :carry] => :a1_csa1_7_carry
  port [:a1_csa1_7, :sum] => :a1_csa1_7_sum

  instance :a1_csa1_8, FguFpyDpCsa32MacroStack88cWidth69
  port :a1_csa1_8_i0 => [:a1_csa1_8, :i0]
  port :bm22 => [:a1_csa1_8, :i1]
  port :a1_csa1_8_i2 => [:a1_csa1_8, :i2]
  port [:a1_csa1_8, :carry] => :a1_csa1_8_carry
  port [:a1_csa1_8, :sum] => :a1_csa1_8_sum

  instance :a1_csa1_9, FguFpyDpCsa32MacroStack88cWidth69
  port :a1_csa1_9_i0 => [:a1_csa1_9, :i0]
  port :bm25 => [:a1_csa1_9, :i1]
  port :a1_csa1_9_i2 => [:a1_csa1_9, :i2]
  port [:a1_csa1_9, :carry] => :a1_csa1_9_carry
  port [:a1_csa1_9, :sum] => :a1_csa1_9_sum

  instance :a1_csa2_5, FguFpyDpCsa32MacroStack88cWidth73
  port :a1_csa2_5_i0 => [:a1_csa2_5, :i0]
  port :a1_csa1_8_s => [:a1_csa2_5, :i1]
  port :a1_csa2_5_i2 => [:a1_csa2_5, :i2]
  port [:a1_csa2_5, :carry] => :a1_csa2_5_carry
  port [:a1_csa2_5, :sum] => :a1_csa2_5_sum

  instance :a1_csa2_6, FguFpyDpCsa32MacroStack88cWidth69
  port :a1_csa2_6_i0 => [:a1_csa2_6, :i0]
  port :a1_csa1_8_c => [:a1_csa2_6, :i1]
  port :a1_csa2_6_i2 => [:a1_csa2_6, :i2]
  port [:a1_csa2_6, :carry] => :a1_csa2_6_carry
  port [:a1_csa2_6, :sum] => :a1_csa2_6_sum

  instance :a1_csa3_3, FguFpyDpCsa42MacroStack88cWidth81
  port :a1_csa3_3_i0 => [:a1_csa3_3, :i0]
  port :a1_csa3_3_i1 => [:a1_csa3_3, :i1]
  port :a1_csa3_3_i2 => [:a1_csa3_3, :i2]
  port :a1_csa2_6_s => [:a1_csa3_3, :i3]
  port :a1_csa3_3_cin => [:a1_csa3_3, :cin]
  port [:a1_csa3_3, :cout] => :a1_csa3_3_unused
  port [:a1_csa3_3, :carry] => :a1_csa3_3_carry
  port [:a1_csa3_3, :sum] => :a1_csa3_3_sum

  instance :i_a1_s_ff_a, FguFpyDpMsffMacroStack88cWidth41
  port :i_a1_s_ff_a_din => [:i_a1_s_ff_a, :din]
  port :l2clk => [:i_a1_s_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a1_s_ff_a, :en]
  port :se => [:i_a1_s_ff_a, :se]
  port :i_a1_s_ff_a_scanin => [:i_a1_s_ff_a, :scan_in]
  port :siclk => [:i_a1_s_ff_a, :siclk]
  port :soclk => [:i_a1_s_ff_a, :soclk]
  port :pce_ov => [:i_a1_s_ff_a, :pce_ov]
  port :stop => [:i_a1_s_ff_a, :stop]
  port [:i_a1_s_ff_a, :dout] => :i_a1_s_ff_a_dout
  port [:i_a1_s_ff_a, :scan_out] => :i_a1_s_ff_a_scanout

  instance :i_a1_s_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a1_s_ff_b_din => [:i_a1_s_ff_b, :din]
  port :l2clk => [:i_a1_s_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a1_s_ff_b, :en]
  port :se => [:i_a1_s_ff_b, :se]
  port :i_a1_s_ff_b_scanin => [:i_a1_s_ff_b, :scan_in]
  port :siclk => [:i_a1_s_ff_b, :siclk]
  port :soclk => [:i_a1_s_ff_b, :soclk]
  port :pce_ov => [:i_a1_s_ff_b, :pce_ov]
  port :stop => [:i_a1_s_ff_b, :stop]
  port [:i_a1_s_ff_b, :dout] => :i_a1_s_ff_b_dout
  port [:i_a1_s_ff_b, :scan_out] => :i_a1_s_ff_b_scanout

  instance :i_a1_c_ff_a, FguFpyDpMsffMacroStack88cWidth37
  port :i_a1_c_ff_a_din => [:i_a1_c_ff_a, :din]
  port :l2clk => [:i_a1_c_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a1_c_ff_a, :en]
  port :se => [:i_a1_c_ff_a, :se]
  port :i_a1_c_ff_a_scanin => [:i_a1_c_ff_a, :scan_in]
  port :siclk => [:i_a1_c_ff_a, :siclk]
  port :soclk => [:i_a1_c_ff_a, :soclk]
  port :pce_ov => [:i_a1_c_ff_a, :pce_ov]
  port :stop => [:i_a1_c_ff_a, :stop]
  port [:i_a1_c_ff_a, :dout] => :i_a1_c_ff_a_dout
  port [:i_a1_c_ff_a, :scan_out] => :i_a1_c_ff_a_scanout

  instance :i_a1_c_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a1_c_ff_b_din => [:i_a1_c_ff_b, :din]
  port :l2clk => [:i_a1_c_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a1_c_ff_b, :en]
  port :se => [:i_a1_c_ff_b, :se]
  port :i_a1_c_ff_b_scanin => [:i_a1_c_ff_b, :scan_in]
  port :siclk => [:i_a1_c_ff_b, :siclk]
  port :soclk => [:i_a1_c_ff_b, :soclk]
  port :pce_ov => [:i_a1_c_ff_b, :pce_ov]
  port :stop => [:i_a1_c_ff_b, :stop]
  port [:i_a1_c_ff_b, :dout] => :i_a1_c_ff_b_dout
  port [:i_a1_c_ff_b, :scan_out] => :i_a1_c_ff_b_scanout

  instance :a10_xor4_2, FguFpyDpXorMacroPorts2Stack88cWidth63
  port :a10_xor4_2_din0 => [:a10_xor4_2, :din0]
  port :a10_xor4_2_din1 => [:a10_xor4_2, :din1]
  port [:a10_xor4_2, :dout] => :a10_xor4_2_dout

  instance :i_a10_x_ff_a, FguFpyDpMsffMacroStack88cWidth44
  port :i_a10_x_ff_a_din => [:i_a10_x_ff_a, :din]
  port :l2clk => [:i_a10_x_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a10_x_ff_a, :en]
  port :se => [:i_a10_x_ff_a, :se]
  port :i_a10_x_ff_a_scanin => [:i_a10_x_ff_a, :scan_in]
  port :siclk => [:i_a10_x_ff_a, :siclk]
  port :soclk => [:i_a10_x_ff_a, :soclk]
  port :pce_ov => [:i_a10_x_ff_a, :pce_ov]
  port :stop => [:i_a10_x_ff_a, :stop]
  port [:i_a10_x_ff_a, :dout] => :i_a10_x_ff_a_dout
  port [:i_a10_x_ff_a, :scan_out] => :i_a10_x_ff_a_scanout

  instance :i_a10_x_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a10_x_ff_b_din => [:i_a10_x_ff_b, :din]
  port :l2clk => [:i_a10_x_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a10_x_ff_b, :en]
  port :se => [:i_a10_x_ff_b, :se]
  port :i_a10_x_ff_b_scanin => [:i_a10_x_ff_b, :scan_in]
  port :siclk => [:i_a10_x_ff_b, :siclk]
  port :soclk => [:i_a10_x_ff_b, :soclk]
  port :pce_ov => [:i_a10_x_ff_b, :pce_ov]
  port :stop => [:i_a10_x_ff_b, :stop]
  port [:i_a10_x_ff_b, :dout] => :i_a10_x_ff_b_dout
  port [:i_a10_x_ff_b, :scan_out] => :i_a10_x_ff_b_scanout

  instance :i_a0_be_ff, FguFpyDpMsffMacroStack88cWidth41
  port :i_a0_be_ff_din => [:i_a0_be_ff, :din]
  port :l2clk => [:i_a0_be_ff, :clk]
  port :mul_clken_rep0 => [:i_a0_be_ff, :en]
  port :se => [:i_a0_be_ff, :se]
  port :i_a0_be_ff_scanin => [:i_a0_be_ff, :scan_in]
  port :siclk => [:i_a0_be_ff, :siclk]
  port :soclk => [:i_a0_be_ff, :soclk]
  port :pce_ov => [:i_a0_be_ff, :pce_ov]
  port :stop => [:i_a0_be_ff, :stop]
  port [:i_a0_be_ff, :dout] => :i_a0_be_ff_dout
  port [:i_a0_be_ff, :scan_out] => :i_a0_be_ff_scanout

  instance :i_a0_rs2_fx1_ebuf, FguFpyDpBuffMacroStack88cWidth2
  port :i_a0_rs2_fx1_ebuf_din => [:i_a0_rs2_fx1_ebuf, :din]
  port [:i_a0_rs2_fx1_ebuf, :dout] => :i_a0_rs2_fx1_ebuf_dout

  instance :i_a0_rs2_ff, FguFpyDpMsffMacroMuxAopePorts4Stack88cWidth64
  port :i_a0_rs2_ff_din0 => [:i_a0_rs2_ff, :din0]
  port :i_a0_rs2_ff_din1 => [:i_a0_rs2_ff, :din1]
  port :spu_fgu_rs2_fx1 => [:i_a0_rs2_ff, :din2]
  port :fad_rs2_fmt_fx1_rep0 => [:i_a0_rs2_ff, :din3]
  port :i_a0_rs2_ff_sel0 => [:i_a0_rs2_ff, :sel0]
  port :i_a0_rs2_ff_sel1 => [:i_a0_rs2_ff, :sel1]
  port :i_a0_rs2_ff_sel2 => [:i_a0_rs2_ff, :sel2]
  port :l2clk => [:i_a0_rs2_ff, :clk]
  port :mul_clken_rep0 => [:i_a0_rs2_ff, :en]
  port :se => [:i_a0_rs2_ff, :se]
  port :i_a0_rs2_ff_scanin => [:i_a0_rs2_ff, :scan_in]
  port :siclk => [:i_a0_rs2_ff, :siclk]
  port :soclk => [:i_a0_rs2_ff, :soclk]
  port :pce_ov => [:i_a0_rs2_ff, :pce_ov]
  port :stop => [:i_a0_rs2_ff, :stop]
  port [:i_a0_rs2_ff, :dout] => :i_a0_rs2_ff_dout
  port [:i_a0_rs2_ff, :scan_out] => :i_a0_rs2_ff_scanout

  instance :i_a0_rs2_buf, FguFpyDpBuffMacroStack88cWidth64
  port :a0_rs2_ff => [:i_a0_rs2_buf, :din]
  port [:i_a0_rs2_buf, :dout] => :i_a0_rs2_buf_dout

  instance :i_a0_rs2_inv, FguFpyDpInvMacroStack88cWidth64
  port :a0_rs2_ff => [:i_a0_rs2_inv, :din]
  port [:i_a0_rs2_inv, :dout] => :i_a0_rs2_inv_dout

  instance :i_a0_bm_27, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a0_bm_27_din0 => [:i_a0_bm_27, :din0]
  port :i_a0_bm_27_sel0 => [:i_a0_bm_27, :sel0]
  port :i_a0_bm_27_din1 => [:i_a0_bm_27, :din1]
  port :i_a0_bm_27_sel1 => [:i_a0_bm_27, :sel1]
  port :i_a0_bm_27_din2 => [:i_a0_bm_27, :din2]
  port :i_a0_bm_27_sel2 => [:i_a0_bm_27, :sel2]
  port :i_a0_bm_27_din3 => [:i_a0_bm_27, :din3]
  port :i_a0_bm_27_sel3 => [:i_a0_bm_27, :sel3]
  port :rs2_3x => [:i_a0_bm_27, :din4]
  port :i_a0_bm_27_sel4 => [:i_a0_bm_27, :sel4]
  port [:i_a0_bm_27, :dout] => :i_a0_bm_27_dout

  instance :i_a0_bm_28, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a0_bm_28_din0 => [:i_a0_bm_28, :din0]
  port :i_a0_bm_28_sel0 => [:i_a0_bm_28, :sel0]
  port :i_a0_bm_28_din1 => [:i_a0_bm_28, :din1]
  port :i_a0_bm_28_sel1 => [:i_a0_bm_28, :sel1]
  port :i_a0_bm_28_din2 => [:i_a0_bm_28, :din2]
  port :i_a0_bm_28_sel2 => [:i_a0_bm_28, :sel2]
  port :i_a0_bm_28_din3 => [:i_a0_bm_28, :din3]
  port :i_a0_bm_28_sel3 => [:i_a0_bm_28, :sel3]
  port :rs2_3x => [:i_a0_bm_28, :din4]
  port :i_a0_bm_28_sel4 => [:i_a0_bm_28, :sel4]
  port [:i_a0_bm_28, :dout] => :i_a0_bm_28_dout

  instance :i_a0_bm_29, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a0_bm_29_din0 => [:i_a0_bm_29, :din0]
  port :i_a0_bm_29_sel0 => [:i_a0_bm_29, :sel0]
  port :i_a0_bm_29_din1 => [:i_a0_bm_29, :din1]
  port :i_a0_bm_29_sel1 => [:i_a0_bm_29, :sel1]
  port :i_a0_bm_29_din2 => [:i_a0_bm_29, :din2]
  port :i_a0_bm_29_sel2 => [:i_a0_bm_29, :sel2]
  port :i_a0_bm_29_din3 => [:i_a0_bm_29, :din3]
  port :i_a0_bm_29_sel3 => [:i_a0_bm_29, :sel3]
  port :rs2_3x => [:i_a0_bm_29, :din4]
  port :i_a0_bm_29_sel4 => [:i_a0_bm_29, :sel4]
  port [:i_a0_bm_29, :dout] => :i_a0_bm_29_dout

  instance :i_a0_bm_30, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a0_bm_30_din0 => [:i_a0_bm_30, :din0]
  port :i_a0_bm_30_sel0 => [:i_a0_bm_30, :sel0]
  port :i_a0_bm_30_din1 => [:i_a0_bm_30, :din1]
  port :i_a0_bm_30_sel1 => [:i_a0_bm_30, :sel1]
  port :i_a0_bm_30_din2 => [:i_a0_bm_30, :din2]
  port :i_a0_bm_30_sel2 => [:i_a0_bm_30, :sel2]
  port :i_a0_bm_30_din3 => [:i_a0_bm_30, :din3]
  port :i_a0_bm_30_sel3 => [:i_a0_bm_30, :sel3]
  port :rs2_3x => [:i_a0_bm_30, :din4]
  port :i_a0_bm_30_sel4 => [:i_a0_bm_30, :sel4]
  port [:i_a0_bm_30, :dout] => :i_a0_bm_30_dout

  instance :i_a0_bm_31, FguFpyDpMuxMacroMuxAonpePorts5Stack88cWidth65
  port :i_a0_bm_31_din0 => [:i_a0_bm_31, :din0]
  port :i_a0_bm_31_sel0 => [:i_a0_bm_31, :sel0]
  port :i_a0_bm_31_din1 => [:i_a0_bm_31, :din1]
  port :i_a0_bm_31_sel1 => [:i_a0_bm_31, :sel1]
  port :i_a0_bm_31_din2 => [:i_a0_bm_31, :din2]
  port :i_a0_bm_31_sel2 => [:i_a0_bm_31, :sel2]
  port :i_a0_bm_31_din3 => [:i_a0_bm_31, :din3]
  port :i_a0_bm_31_sel3 => [:i_a0_bm_31, :sel3]
  port :rs2_3x => [:i_a0_bm_31, :din4]
  port :i_a0_bm_31_sel4 => [:i_a0_bm_31, :sel4]
  port [:i_a0_bm_31, :dout] => :i_a0_bm_31_dout

  instance :i_a0_bm_32, FguFpyDpMuxMacroMuxAopePorts2Stack88cWidth64
  port :a0_rs2 => [:i_a0_bm_32, :din0]
  port :i_a0_bm_32_din1 => [:i_a0_bm_32, :din1]
  port :be_ff32_b0 => [:i_a0_bm_32, :sel0]
  port [:i_a0_bm_32, :dout] => :i_a0_bm_32_dout

  instance :a0_csa2_7, FguFpyDpCsa32MacroStack88cWidth69
  port :a0_csa2_7_i0 => [:a0_csa2_7, :i0]
  port :bm28 => [:a0_csa2_7, :i1]
  port :a0_csa2_7_i2 => [:a0_csa2_7, :i2]
  port [:a0_csa2_7, :carry] => :a0_csa2_7_carry
  port [:a0_csa2_7, :sum] => :a0_csa2_7_sum

  instance :a0_csa2_8, FguFpyDpCsa32MacroStack88cWidth68
  port :a0_csa2_8_i0 => [:a0_csa2_8, :i0]
  port :bm31 => [:a0_csa2_8, :i1]
  port :a0_csa2_8_i2 => [:a0_csa2_8, :i2]
  port [:a0_csa2_8, :carry] => :a0_csa2_8_carry
  port [:a0_csa2_8, :sum] => :a0_csa2_8_sum

  instance :a0_csa3_4, FguFpyDpCsa42MacroStack88cWidth74
  port :a0_csa3_4_i0 => [:a0_csa3_4, :i0]
  port :a0_csa3_4_i1 => [:a0_csa3_4, :i1]
  port :a0_csa3_4_i2 => [:a0_csa3_4, :i2]
  port :a0_csa3_4_i3 => [:a0_csa3_4, :i3]
  port :a0_csa3_4_cin => [:a0_csa3_4, :cin]
  port [:a0_csa3_4, :cout] => :a0_csa3_4_unused
  port [:a0_csa3_4, :carry] => :a0_csa3_4_carry
  port [:a0_csa3_4, :sum] => :a0_csa3_4_sum

  instance :a0_xor3_0, FguFpyDpXorMacroPorts2Stack88cWidth63
  port :a0_xor3_0_din0 => [:a0_xor3_0, :din0]
  port :a0_xor3_0_din1 => [:a0_xor3_0, :din1]
  port [:a0_xor3_0, :dout] => :a0_xor3_0_dout

  instance :i_a0_s_ff_a, FguFpyDpMsffMacroStack88cWidth40
  port :i_a0_s_ff_a_din => [:i_a0_s_ff_a, :din]
  port :l2clk => [:i_a0_s_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a0_s_ff_a, :en]
  port :se => [:i_a0_s_ff_a, :se]
  port :i_a0_s_ff_a_scanin => [:i_a0_s_ff_a, :scan_in]
  port :siclk => [:i_a0_s_ff_a, :siclk]
  port :soclk => [:i_a0_s_ff_a, :soclk]
  port :pce_ov => [:i_a0_s_ff_a, :pce_ov]
  port :stop => [:i_a0_s_ff_a, :stop]
  port [:i_a0_s_ff_a, :dout] => :i_a0_s_ff_a_dout
  port [:i_a0_s_ff_a, :scan_out] => :i_a0_s_ff_a_scanout

  instance :i_a0_s_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a0_s_ff_b_din => [:i_a0_s_ff_b, :din]
  port :l2clk => [:i_a0_s_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a0_s_ff_b, :en]
  port :se => [:i_a0_s_ff_b, :se]
  port :i_a0_s_ff_b_scanin => [:i_a0_s_ff_b, :scan_in]
  port :siclk => [:i_a0_s_ff_b, :siclk]
  port :soclk => [:i_a0_s_ff_b, :soclk]
  port :pce_ov => [:i_a0_s_ff_b, :pce_ov]
  port :stop => [:i_a0_s_ff_b, :stop]
  port [:i_a0_s_ff_b, :dout] => :i_a0_s_ff_b_dout
  port [:i_a0_s_ff_b, :scan_out] => :i_a0_s_ff_b_scanout

  instance :i_a0_c_ff_a, FguFpyDpMsffMacroStack88cWidth36
  port :i_a0_c_ff_a_din => [:i_a0_c_ff_a, :din]
  port :l2clk => [:i_a0_c_ff_a, :clk]
  port :mul_clken_rep01 => [:i_a0_c_ff_a, :en]
  port :se => [:i_a0_c_ff_a, :se]
  port :i_a0_c_ff_a_scanin => [:i_a0_c_ff_a, :scan_in]
  port :siclk => [:i_a0_c_ff_a, :siclk]
  port :soclk => [:i_a0_c_ff_a, :soclk]
  port :pce_ov => [:i_a0_c_ff_a, :pce_ov]
  port :stop => [:i_a0_c_ff_a, :stop]
  port [:i_a0_c_ff_a, :dout] => :i_a0_c_ff_a_dout
  port [:i_a0_c_ff_a, :scan_out] => :i_a0_c_ff_a_scanout

  instance :i_a0_c_ff_b, FguFpyDpMsffMacroStack88cWidth44
  port :i_a0_c_ff_b_din => [:i_a0_c_ff_b, :din]
  port :l2clk => [:i_a0_c_ff_b, :clk]
  port :mul_clken_rep0 => [:i_a0_c_ff_b, :en]
  port :se => [:i_a0_c_ff_b, :se]
  port :i_a0_c_ff_b_scanin => [:i_a0_c_ff_b, :scan_in]
  port :siclk => [:i_a0_c_ff_b, :siclk]
  port :soclk => [:i_a0_c_ff_b, :soclk]
  port :pce_ov => [:i_a0_c_ff_b, :pce_ov]
  port :stop => [:i_a0_c_ff_b, :stop]
  port [:i_a0_c_ff_b, :dout] => :i_a0_c_ff_b_dout
  port [:i_a0_c_ff_b, :scan_out] => :i_a0_c_ff_b_scanout

  instance :a4_8x16csa4_1, FguFpyDpCsa32MacroStack88cWidth25
  port :a4_8x16csa4_1_i0 => [:a4_8x16csa4_1, :i0]
  port :a4_8x16csa4_1_i1 => [:a4_8x16csa4_1, :i1]
  port :a4_8x16csa4_1_i2 => [:a4_8x16csa4_1, :i2]
  port [:a4_8x16csa4_1, :carry] => :a4_8x16csa4_1_carry
  port [:a4_8x16csa4_1, :sum] => :a4_8x16csa4_1_sum

  instance :a4_8x16csa4_2, FguFpyDpCsa32MacroStack88cWidth25
  port :a4_8x16csa4_2_i0 => [:a4_8x16csa4_2, :i0]
  port :a4_8x16csa4_2_i1 => [:a4_8x16csa4_2, :i1]
  port :a4_8x16csa4_2_i2 => [:a4_8x16csa4_2, :i2]
  port [:a4_8x16csa4_2, :carry] => :a4_8x16csa4_2_carry
  port [:a4_8x16csa4_2, :sum] => :a4_8x16csa4_2_sum

  instance :a4_8x16csa4_3, FguFpyDpCsa32MacroStack88cWidth25
  port :a4_8x16csa4_3_i0 => [:a4_8x16csa4_3, :i0]
  port :a4_8x16csa4_3_i1 => [:a4_8x16csa4_3, :i1]
  port :a4_8x16csa4_3_i2 => [:a4_8x16csa4_3, :i2]
  port [:a4_8x16csa4_3, :carry] => :a4_8x16csa4_3_carry
  port [:a4_8x16csa4_3, :sum] => :a4_8x16csa4_3_sum

  instance :a4_8x16csa4_4, FguFpyDpCsa32MacroStack88cWidth25
  port :a4_8x16csa4_4_i0 => [:a4_8x16csa4_4, :i0]
  port :a4_8x16csa4_4_i1 => [:a4_8x16csa4_4, :i1]
  port :a4_8x16csa4_4_i2 => [:a4_8x16csa4_4, :i2]
  port [:a4_8x16csa4_4, :carry] => :a4_8x16csa4_4_carry
  port [:a4_8x16csa4_4, :sum] => :a4_8x16csa4_4_sum

  instance :a4_xor5_1, FguFpyDpXorMacroPorts2Stack88cWidth63
  port :a4_xor5_1_din0 => [:a4_xor5_1, :din0]
  port :a4_xor5_1_din1 => [:a4_xor5_1, :din1]
  port [:a4_xor5_1, :dout] => :a4_xor5_1_dout

  instance :a4_csa4_1a, FguFpyDpCsa42MacroStack88cWidth3
  port :a4_csa4_1a_i0 => [:a4_csa4_1a, :i0]
  port :a4_csa4_1a_i1 => [:a4_csa4_1a, :i1]
  port :a4_csa4_1a_i2 => [:a4_csa4_1a, :i2]
  port :a4_csa4_1a_i3 => [:a4_csa4_1a, :i3]
  port :a4_csa4_1b_cout => [:a4_csa4_1a, :cin]
  port [:a4_csa4_1a, :cout] => :a4_csa4_1a_unused
  port [:a4_csa4_1a, :carry] => :a4_csa4_1a_carry
  port [:a4_csa4_1a, :sum] => :a4_csa4_1a_sum

  instance :a4_csa4_1b, FguFpyDpCsa42MacroStack96cWidth96
  port :a4_csa4_1b_i0 => [:a4_csa4_1b, :i0]
  port :a4_csa4_1b_i1 => [:a4_csa4_1b, :i1]
  port :a4_csa4_1b_i2 => [:a4_csa4_1b, :i2]
  port :a4_csa4_1b_i3 => [:a4_csa4_1b, :i3]
  port :a4_csa4_1b_cin => [:a4_csa4_1b, :cin]
  port [:a4_csa4_1b, :cout] => :a4_csa4_1b_cout
  port [:a4_csa4_1b, :carry] => :a4_csa4_1b_carry
  port [:a4_csa4_1b, :sum] => :a4_csa4_1b_sum

  instance :a4_csa4_2, FguFpyDpCsa42MacroStack96cWidth92
  port :a4_csa4_2_i0 => [:a4_csa4_2, :i0]
  port :a4_csa4_2_i1 => [:a4_csa4_2, :i1]
  port :a4_csa4_2_i2 => [:a4_csa4_2, :i2]
  port :a4_csa4_2_i3 => [:a4_csa4_2, :i3]
  port :a4_csa4_2_cin => [:a4_csa4_2, :cin]
  port [:a4_csa4_2, :cout] => :a4_csa4_2_unused
  port [:a4_csa4_2, :carry] => :a4_csa4_2_carry
  port [:a4_csa4_2, :sum] => :a4_csa4_2_sum

  instance :a4_csa5_1a, FguFpyDpCsa42MacroStack88cWidth32
  port :a4_csa5_1a_i0 => [:a4_csa5_1a, :i0]
  port :a4_csa5_1a_i1 => [:a4_csa5_1a, :i1]
  port :a4_csa5_1a_i2 => [:a4_csa5_1a, :i2]
  port :a4_csa5_1a_i3 => [:a4_csa5_1a, :i3]
  port :a4_csa5_1b_cout => [:a4_csa5_1a, :cin]
  port [:a4_csa5_1a, :cout] => :a4_csa5_1a_unused
  port [:a4_csa5_1a, :carry] => :a4_csa5_1a_carry
  port [:a4_csa5_1a, :sum] => :a4_csa5_1a_sum

  instance :a4_csa5_1b, FguFpyDpCsa42MacroStack96cWidth96
  port :a4_csa5_1b_i0 => [:a4_csa5_1b, :i0]
  port :a4_csa5_1b_i1 => [:a4_csa5_1b, :i1]
  port :a4_csa5_1b_i2 => [:a4_csa5_1b, :i2]
  port :a4_csa5_1b_i3 => [:a4_csa5_1b, :i3]
  port :a4_csa5_1b_cin => [:a4_csa5_1b, :cin]
  port [:a4_csa5_1b, :cout] => :a4_csa5_1b_cout
  port [:a4_csa5_1b, :carry] => :a4_csa5_1b_carry
  port [:a4_csa5_1b, :sum] => :a4_csa5_1b_sum

  instance :i_a4_s_lo_ff, FguFpyDpMsffMacroMuxAopePorts5Stack88cWidth64
  port :i_a4_s_lo_ff_din0 => [:i_a4_s_lo_ff, :din0]
  port :i_a4_s_lo_ff_din1 => [:i_a4_s_lo_ff, :din1]
  port :i_a4_s_lo_ff_din2 => [:i_a4_s_lo_ff, :din2]
  port :i_a4_s_lo_ff_din3 => [:i_a4_s_lo_ff, :din3]
  port :i_a4_s_lo_ff_din4 => [:i_a4_s_lo_ff, :din4]
  port :i_a4_s_lo_ff_sel0 => [:i_a4_s_lo_ff, :sel0]
  port :i_a4_s_lo_ff_sel1 => [:i_a4_s_lo_ff, :sel1]
  port :i_a4_s_lo_ff_sel2 => [:i_a4_s_lo_ff, :sel2]
  port :i_a4_s_lo_ff_sel3 => [:i_a4_s_lo_ff, :sel3]
  port :l2clk => [:i_a4_s_lo_ff, :clk]
  port :mul_clken_rep0 => [:i_a4_s_lo_ff, :en]
  port :se => [:i_a4_s_lo_ff, :se]
  port :i_a4_s_lo_ff_scanin => [:i_a4_s_lo_ff, :scan_in]
  port :siclk => [:i_a4_s_lo_ff, :siclk]
  port :soclk => [:i_a4_s_lo_ff, :soclk]
  port :pce_ov => [:i_a4_s_lo_ff, :pce_ov]
  port :stop => [:i_a4_s_lo_ff, :stop]
  port [:i_a4_s_lo_ff, :dout] => :i_a4_s_lo_ff_dout
  port [:i_a4_s_lo_ff, :scan_out] => :i_a4_s_lo_ff_scanout

  instance :i_a4_s_hi_ff, FguFpyDpMsffMacroMuxAopePorts5Stack88cWidth72
  port :i_a4_s_hi_ff_din0 => [:i_a4_s_hi_ff, :din0]
  port :i_a4_s_hi_ff_din1 => [:i_a4_s_hi_ff, :din1]
  port :i_a4_s_hi_ff_din2 => [:i_a4_s_hi_ff, :din2]
  port :i_a4_s_hi_ff_din3 => [:i_a4_s_hi_ff, :din3]
  port :i_a4_s_hi_ff_din4 => [:i_a4_s_hi_ff, :din4]
  port :i_a4_s_hi_ff_sel0 => [:i_a4_s_hi_ff, :sel0]
  port :i_a4_s_hi_ff_sel1 => [:i_a4_s_hi_ff, :sel1]
  port :i_a4_s_hi_ff_sel2 => [:i_a4_s_hi_ff, :sel2]
  port :i_a4_s_hi_ff_sel3 => [:i_a4_s_hi_ff, :sel3]
  port :l2clk => [:i_a4_s_hi_ff, :clk]
  port :mul_clken_rep0 => [:i_a4_s_hi_ff, :en]
  port :se => [:i_a4_s_hi_ff, :se]
  port :i_a4_s_hi_ff_scanin => [:i_a4_s_hi_ff, :scan_in]
  port :siclk => [:i_a4_s_hi_ff, :siclk]
  port :soclk => [:i_a4_s_hi_ff, :soclk]
  port :pce_ov => [:i_a4_s_hi_ff, :pce_ov]
  port :stop => [:i_a4_s_hi_ff, :stop]
  port [:i_a4_s_hi_ff, :dout] => :i_a4_s_hi_ff_dout
  port [:i_a4_s_hi_ff, :scan_out] => :i_a4_s_hi_ff_scanout

  instance :i_a4_c_lo_ff, FguFpyDpMsffMacroMuxAonpePorts3Stack88cWidth62
  port :i_a4_c_lo_ff_din0 => [:i_a4_c_lo_ff, :din0]
  port :i_a4_c_lo_ff_sel0 => [:i_a4_c_lo_ff, :sel0]
  port :i_a4_c_lo_ff_din1 => [:i_a4_c_lo_ff, :din1]
  port :i_a4_c_lo_ff_sel1 => [:i_a4_c_lo_ff, :sel1]
  port :i_a4_c_lo_ff_din2 => [:i_a4_c_lo_ff, :din2]
  port :i_a4_c_lo_ff_sel2 => [:i_a4_c_lo_ff, :sel2]
  port :l2clk => [:i_a4_c_lo_ff, :clk]
  port :mul_clken_rep0 => [:i_a4_c_lo_ff, :en]
  port :se => [:i_a4_c_lo_ff, :se]
  port :i_a4_c_lo_ff_scanin => [:i_a4_c_lo_ff, :scan_in]
  port :siclk => [:i_a4_c_lo_ff, :siclk]
  port :soclk => [:i_a4_c_lo_ff, :soclk]
  port :pce_ov => [:i_a4_c_lo_ff, :pce_ov]
  port :stop => [:i_a4_c_lo_ff, :stop]
  port [:i_a4_c_lo_ff, :dout] => :i_a4_c_lo_ff_dout
  port [:i_a4_c_lo_ff, :scan_out] => :i_a4_c_lo_ff_scanout

  instance :i_a4_c_hi_ff, FguFpyDpMsffMacroMuxAonpePorts3Stack88cWidth69
  port :i_a4_c_hi_ff_din0 => [:i_a4_c_hi_ff, :din0]
  port :i_a4_c_hi_ff_sel0 => [:i_a4_c_hi_ff, :sel0]
  port :i_a4_c_hi_ff_din1 => [:i_a4_c_hi_ff, :din1]
  port :i_a4_c_hi_ff_sel1 => [:i_a4_c_hi_ff, :sel1]
  port :i_a4_c_hi_ff_din2 => [:i_a4_c_hi_ff, :din2]
  port :i_a4_c_hi_ff_sel2 => [:i_a4_c_hi_ff, :sel2]
  port :l2clk => [:i_a4_c_hi_ff, :clk]
  port :mul_clken_rep0 => [:i_a4_c_hi_ff, :en]
  port :se => [:i_a4_c_hi_ff, :se]
  port :i_a4_c_hi_ff_scanin => [:i_a4_c_hi_ff, :scan_in]
  port :siclk => [:i_a4_c_hi_ff, :siclk]
  port :soclk => [:i_a4_c_hi_ff, :soclk]
  port :pce_ov => [:i_a4_c_hi_ff, :pce_ov]
  port :stop => [:i_a4_c_hi_ff, :stop]
  port [:i_a4_c_hi_ff, :dout] => :i_a4_c_hi_ff_dout
  port [:i_a4_c_hi_ff, :scan_out] => :i_a4_c_hi_ff_scanout

  instance :i_fx4_xor0, FguFpyDpXorMacroPorts2Stack88cWidth63
  port :i_fx4_xor0_din0 => [:i_fx4_xor0, :din0]
  port :i_fx4_xor0_din1 => [:i_fx4_xor0, :din1]
  port [:i_fx4_xor0, :dout] => :i_fx4_xor0_dout

  instance :i_fx4_xor1, FguFpyDpXorMacroPorts2Stack88cWidth64
  port :i_fx4_xor1_din0 => [:i_fx4_xor1, :din0]
  port :i_fx4_xor1_din1 => [:i_fx4_xor1, :din1]
  port [:i_fx4_xor1, :dout] => :i_fx4_xor1_dout

  instance :i_accum_ff0, FguFpyDpMsffMacroMuxAopePorts6Stack88cWidth72
  port :i_accum_ff0_din0 => [:i_accum_ff0, :din0]
  port :i_accum_ff0_din1 => [:i_accum_ff0, :din1]
  port :i_accum_ff0_din2 => [:i_accum_ff0, :din2]
  port :i_accum_ff0_din3 => [:i_accum_ff0, :din3]
  port :i_accum_ff0_din4 => [:i_accum_ff0, :din4]
  port :i_accum_ff0_din5 => [:i_accum_ff0, :din5]
  port :i_accum_ff0_sel0 => [:i_accum_ff0, :sel0]
  port :i_accum_ff0_sel1 => [:i_accum_ff0, :sel1]
  port :i_accum_ff0_sel2 => [:i_accum_ff0, :sel2]
  port :i_accum_ff0_sel3 => [:i_accum_ff0, :sel3]
  port :i_accum_ff0_sel4 => [:i_accum_ff0, :sel4]
  port :l2clk => [:i_accum_ff0, :clk]
  port :accum_sel_fx4_b0 => [:i_accum_ff0, :en]
  port :se => [:i_accum_ff0, :se]
  port :i_accum_ff0_scanin => [:i_accum_ff0, :scan_in]
  port :siclk => [:i_accum_ff0, :siclk]
  port :soclk => [:i_accum_ff0, :soclk]
  port :pce_ov => [:i_accum_ff0, :pce_ov]
  port :stop => [:i_accum_ff0, :stop]
  port [:i_accum_ff0, :dout] => :i_accum_ff0_dout
  port [:i_accum_ff0, :scan_out] => :i_accum_ff0_scanout

  instance :i_accum_ff1, FguFpyDpMsffMacroMuxAopePorts6Stack88cWidth64
  port :i_accum_ff1_din0 => [:i_accum_ff1, :din0]
  port :i_accum_ff1_din1 => [:i_accum_ff1, :din1]
  port :i_accum_ff1_din2 => [:i_accum_ff1, :din2]
  port :i_accum_ff1_din3 => [:i_accum_ff1, :din3]
  port :i_accum_ff1_din4 => [:i_accum_ff1, :din4]
  port :i_accum_ff1_din5 => [:i_accum_ff1, :din5]
  port :i_accum_ff1_sel0 => [:i_accum_ff1, :sel0]
  port :i_accum_ff1_sel1 => [:i_accum_ff1, :sel1]
  port :i_accum_ff1_sel2 => [:i_accum_ff1, :sel2]
  port :i_accum_ff1_sel3 => [:i_accum_ff1, :sel3]
  port :i_accum_ff1_sel4 => [:i_accum_ff1, :sel4]
  port :l2clk => [:i_accum_ff1, :clk]
  port :accum_sel_fx4_b0 => [:i_accum_ff1, :en]
  port :se => [:i_accum_ff1, :se]
  port :i_accum_ff1_scanin => [:i_accum_ff1, :scan_in]
  port :siclk => [:i_accum_ff1, :siclk]
  port :soclk => [:i_accum_ff1, :soclk]
  port :pce_ov => [:i_accum_ff1, :pce_ov]
  port :stop => [:i_accum_ff1, :stop]
  port [:i_accum_ff1, :dout] => :i_accum_ff1_dout
  port [:i_accum_ff1, :scan_out] => :i_accum_ff1_scanout

  instance :i_accum_sel_b1_ff, FguFpyDpMsffMacroStack88cWidth4
  port :i_accum_sel_b1_ff_din => [:i_accum_sel_b1_ff, :din]
  port :l2clk => [:i_accum_sel_b1_ff, :clk]
  port :mul_clken_rep0 => [:i_accum_sel_b1_ff, :en]
  port :se => [:i_accum_sel_b1_ff, :se]
  port :i_accum_sel_b1_ff_scanin => [:i_accum_sel_b1_ff, :scan_in]
  port :siclk => [:i_accum_sel_b1_ff, :siclk]
  port :soclk => [:i_accum_sel_b1_ff, :soclk]
  port :pce_ov => [:i_accum_sel_b1_ff, :pce_ov]
  port :stop => [:i_accum_sel_b1_ff, :stop]
  port [:i_accum_sel_b1_ff, :dout] => :i_accum_sel_b1_ff_dout
  port [:i_accum_sel_b1_ff, :scan_out] => :i_accum_sel_b1_ff_scanout

  instance :fya, ClDp1Add1368x
  port :a4_csa5_1_s_ff => [:fya, :din0]
  port :a4_csa5_1_c_ff => [:fya, :din1]
  port :accum_ff => [:fya, :din2]
  port :accum_sel_fx4_b1 => [:fya, :sel_din2]
  port [:fya, :sum] => :fya_sum
  port [:fya, :fya_sticky_dp] => :fya_sticky_dp
  port [:fya, :fya_sticky_sp] => :fya_sticky_sp
  port [:fya, :fya_xicc_z] => :fya_fya_xicc_z

  instance :i_fpy_fp_result_fx4_b63_buf, FguFpyDpBuffMacroStack88cWidth1
  port :i_fpy_fp_result_fx4_b63_buf_din => [:i_fpy_fp_result_fx4_b63_buf, :din]
  port [:i_fpy_fp_result_fx4_b63_buf, :dout] => :fpy_fp_result_fx4_b63

  instance :i_fx5_ff, FguFpyDpMsffMacroMuxAopePorts7Stack88cWidth68
  port :i_fx5_ff_din0 => [:i_fx5_ff, :din0]
  port :i_fx5_ff_din1 => [:i_fx5_ff, :din1]
  port :i_fx5_ff_din2 => [:i_fx5_ff, :din2]
  port :i_fx5_ff_din3 => [:i_fx5_ff, :din3]
  port :i_fx5_ff_din4 => [:i_fx5_ff, :din4]
  port :i_fx5_ff_din5 => [:i_fx5_ff, :din5]
  port :i_fx5_ff_din6 => [:i_fx5_ff, :din6]
  port :i_fx5_ff_sel0 => [:i_fx5_ff, :sel0]
  port :i_fx5_ff_sel1 => [:i_fx5_ff, :sel1]
  port :i_fx5_ff_sel2 => [:i_fx5_ff, :sel2]
  port :i_fx5_ff_sel3 => [:i_fx5_ff, :sel3]
  port :i_fx5_ff_sel4 => [:i_fx5_ff, :sel4]
  port :i_fx5_ff_sel5 => [:i_fx5_ff, :sel5]
  port :l2clk => [:i_fx5_ff, :clk]
  port :mul_clken_rep0 => [:i_fx5_ff, :en]
  port :se => [:i_fx5_ff, :se]
  port :i_fx5_ff_scanin => [:i_fx5_ff, :scan_in]
  port :siclk => [:i_fx5_ff, :siclk]
  port :soclk => [:i_fx5_ff, :soclk]
  port :pce_ov => [:i_fx5_ff, :pce_ov]
  port :stop => [:i_fx5_ff, :stop]
  port [:i_fx5_ff, :dout] => :i_fx5_ff_dout
  port [:i_fx5_ff, :scan_out] => :i_fx5_ff_scanout

  instance :i_ma_result_ff, FguFpyDpMsffMacroMuxAopePorts2Stack88cWidth64
  port :i_ma_result_ff_din0 => [:i_ma_result_ff, :din0]
  port :i_ma_result_ff_din1 => [:i_ma_result_ff, :din1]
  port :i_ma_result_ff_sel0 => [:i_ma_result_ff, :sel0]
  port :l2clk => [:i_ma_result_ff, :clk]
  port :fac_ma_result_en_fx4 => [:i_ma_result_ff, :en]
  port :se => [:i_ma_result_ff, :se]
  port :i_ma_result_ff_scanin => [:i_ma_result_ff, :scan_in]
  port :siclk => [:i_ma_result_ff, :siclk]
  port :soclk => [:i_ma_result_ff, :soclk]
  port :pce_ov => [:i_ma_result_ff, :pce_ov]
  port :stop => [:i_ma_result_ff, :stop]
  port [:i_ma_result_ff, :dout] => :i_ma_result_ff_dout
  port [:i_ma_result_ff, :scan_out] => :i_ma_result_ff_scanout

  behavior do
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    fgu_accum_b0_fx5 <= i_accum_ff1_dout[0]
    i_spu_rs1_ff_scanin <= scan_in
    i_spu_rs2_ff_scanin <= i_spu_rs1_ff_scanout
    i_3x_ff_scanin <= i_spu_rs2_ff_scanout
    i_a3_be_ff_scanin <= i_3x_ff_scanout
    i_a3_rs2_ff_scanin <= i_a3_be_ff_scanout
    i_a3_s_ff_a_scanin <= i_a3_rs2_ff_scanout
    i_a3_s_ff_b_scanin <= i_a3_s_ff_a_scanout
    i_a3_c_ff_a_scanin <= i_a3_s_ff_b_scanout
    i_a3_c_ff_b_scanin <= i_a3_c_ff_a_scanout
    i_a32_x_ff_a_scanin <= i_a3_c_ff_b_scanout
    i_a32_x_ff_b_scanin <= i_a32_x_ff_a_scanout
    i_a2_be_ff_a_scanin <= i_a32_x_ff_b_scanout
    i_a2_be_ff_b_scanin <= i_a2_be_ff_a_scanout
    i_a2_rs2_ff_scanin <= i_a2_be_ff_b_scanout
    i_a2_s_ff_a_scanin <= i_a2_rs2_ff_scanout
    i_a2_s_ff_b_scanin <= i_a2_s_ff_a_scanout
    i_a2_c_ff_a_scanin <= i_a2_s_ff_b_scanout
    i_a2_c_ff_b_scanin <= i_a2_c_ff_a_scanout
    i_a1_be_ff_scanin <= i_a2_c_ff_b_scanout
    i_a1_rs2_ff_scanin <= i_a1_be_ff_scanout
    i_a1_s_ff_a_scanin <= i_a1_rs2_ff_scanout
    i_a1_s_ff_b_scanin <= i_a1_s_ff_a_scanout
    i_a1_c_ff_a_scanin <= i_a1_s_ff_b_scanout
    i_a1_c_ff_b_scanin <= i_a1_c_ff_a_scanout
    i_a10_x_ff_a_scanin <= i_a1_c_ff_b_scanout
    i_a10_x_ff_b_scanin <= i_a10_x_ff_a_scanout
    i_a0_be_ff_scanin <= i_a10_x_ff_b_scanout
    i_a0_rs2_ff_scanin <= i_a0_be_ff_scanout
    i_a0_s_ff_a_scanin <= i_a0_rs2_ff_scanout
    i_a0_s_ff_b_scanin <= i_a0_s_ff_a_scanout
    i_a0_c_ff_a_scanin <= i_a0_s_ff_b_scanout
    i_a0_c_ff_b_scanin <= i_a0_c_ff_a_scanout
    i_a4_s_lo_ff_scanin <= i_a0_c_ff_b_scanout
    i_a4_s_hi_ff_scanin <= i_a4_s_lo_ff_scanout
    i_a4_c_lo_ff_scanin <= i_a4_s_hi_ff_scanout
    i_a4_c_hi_ff_scanin <= i_a4_c_lo_ff_scanout
    i_accum_ff0_scanin <= i_a4_c_hi_ff_scanout
    i_accum_ff1_scanin <= i_accum_ff0_scanout
    i_accum_sel_b1_ff_scanin <= i_accum_ff1_scanout
    i_fx5_ff_scanin <= i_accum_sel_b1_ff_scanout
    i_ma_result_ff_scanin <= i_fx5_ff_scanout
    scan_out <= i_ma_result_ff_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    spu_fgu_rs1_fx1 <= i_spu_rs1_ff_dout
    spu_fgu_rs2_fx1 <= i_spu_rs2_ff_dout
    i_rs2_fx1_ebuf_din <= cat(
      fad_rs2_fmt_fx1_rep0[63], fad_rs2_fmt_fx1_rep0[47], fad_rs2_fmt_fx1_rep0[31],
      fad_rs2_fmt_fx1_rep0[15]
    )
    i_xr_mode_fx1_buf_din <= fac_xr_mode_fx1.replicate(2)
    xr_mode_fx1_bf <= i_xr_mode_fx1_buf_dout
    i_rs1_fmt_mux_din0 <= cat(
      fad_rs1_fmt_fx1_rep0[63].replicate(4), fad_rs1_fmt_fx1_rep0[63..56], lit(0, width: 1),
      fad_rs1_fmt_fx1_rep0[47].replicate(10), fad_rs1_fmt_fx1_rep0[47..40], lit(0, width: 1),
      fad_rs1_fmt_fx1_rep0[31].replicate(10), fad_rs1_fmt_fx1_rep0[31..24], lit(0, width: 1),
      fad_rs1_fmt_fx1_rep0[15].replicate(10), fad_rs1_fmt_fx1_rep0[15..8]
    )
    i_rs1_fmt_mux_din1 <= cat(
      lit(0, width: 1).replicate(4), fad_rs1_fmt_fx1_rep0[63..56], lit(0, width: 1),
      lit(0, width: 1).replicate(10), fad_rs1_fmt_fx1_rep0[55..48], lit(0, width: 1),
      lit(0, width: 1).replicate(10), fad_rs1_fmt_fx1_rep0[47..40], lit(0, width: 1),
      lit(0, width: 1).replicate(10), fad_rs1_fmt_fx1_rep0[39..32]
    )
    i_rs1_fmt_mux_din2 <= cat(
      lit(0, width: 1).replicate(4), fad_rs1_fmt_fx1_rep0[55..48], lit(0, width: 1),
      lit(0, width: 1).replicate(10), fad_rs1_fmt_fx1_rep0[39..32], lit(0, width: 1),
      lit(0, width: 1).replicate(10), fad_rs1_fmt_fx1_rep0[23..16], lit(0, width: 1),
      lit(0, width: 1).replicate(10), fad_rs1_fmt_fx1_rep0[7..0]
    )
    i_rs1_fmt_mux_din3 <= cat(
      lit(0, width: 2), ma_result_ff[63..53], ma_result_ff[53..35], ma_result_ff[35..17],
      ma_result_ff[17..0]
    )
    i_rs1_fmt_mux_din4 <= cat(
      lit(0, width: 2), spu_fgu_rs1_fx1[63..53], spu_fgu_rs1_fx1[53..35], spu_fgu_rs1_fx1[35..17],
      spu_fgu_rs1_fx1[17..0]
    )
    i_rs1_fmt_mux_din5 <= cat(
      lit(0, width: 2), fad_rs1_fmt_fx1_rep0[63..53], fad_rs1_fmt_fx1_rep0[53..35],
      fad_rs1_fmt_fx1_rep0[35..17], fad_rs1_fmt_fx1_rep0[17..0]
    )
    i_rs1_fmt_mux_sel0 <= fac_rs1_sel_fx1[0]
    i_rs1_fmt_mux_sel1 <= fac_rs1_sel_fx1[1]
    i_rs1_fmt_mux_sel2 <= fac_rs1_sel_fx1[2]
    i_rs1_fmt_mux_sel3 <= fac_rs1_sel_fx1[3]
    i_rs1_fmt_mux_sel4 <= fac_rs1_sel_fx1[4]
    rs1_fmt_a2 <= i_rs1_fmt_mux_dout[36..18]
    rs1_fmt_a1 <= i_rs1_fmt_mux_dout[55..37]
    rs1_fmt_a0 <= i_rs1_fmt_mux_dout[68..56]
    i_be00_din <= cat(i_rs1_fmt_mux_dout[1..0], lit(0, width: 1))
    i_be00_xr_mode <= xr_mode_fx1_bf[0]
    be00 <= i_be00_dout
    i_be01_din <= i_rs1_fmt_mux_dout[3..1]
    i_be01_xr_mode <= xr_mode_fx1_bf[0]
    be01 <= i_be01_dout
    i_be02_din <= i_rs1_fmt_mux_dout[5..3]
    i_be02_xr_mode <= xr_mode_fx1_bf[0]
    be02 <= i_be02_dout
    i_be03_din <= i_rs1_fmt_mux_dout[7..5]
    i_be03_xr_mode <= xr_mode_fx1_bf[0]
    be03 <= i_be03_dout
    i_be04_din <= i_rs1_fmt_mux_dout[9..7]
    i_be04_xr_mode <= xr_mode_fx1_bf[0]
    be04 <= i_be04_dout
    i_be05_din <= i_rs1_fmt_mux_dout[11..9]
    i_be05_xr_mode <= xr_mode_fx1_bf[0]
    be05 <= i_be05_dout
    i_be06_din <= i_rs1_fmt_mux_dout[13..11]
    i_be06_xr_mode <= xr_mode_fx1_bf[0]
    be06 <= i_be06_dout
    i_be07_din <= i_rs1_fmt_mux_dout[15..13]
    i_be07_xr_mode <= xr_mode_fx1_bf[0]
    be07 <= i_be07_dout
    i_be08_din <= i_rs1_fmt_mux_dout[17..15]
    i_be08_xr_mode <= xr_mode_fx1_bf[0]
    be08 <= i_be08_dout
    i_be09_din <= rs1_fmt_a2[2..0]
    i_be09_xr_mode <= xr_mode_fx1_bf[0]
    be09 <= i_be09_dout
    i_be10_din <= rs1_fmt_a2[4..2]
    i_be10_xr_mode <= xr_mode_fx1_bf[0]
    be10 <= i_be10_dout
    i_be11_din <= rs1_fmt_a2[6..4]
    i_be11_xr_mode <= xr_mode_fx1_bf[0]
    be11 <= i_be11_dout
    i_be12_din <= rs1_fmt_a2[8..6]
    i_be12_xr_mode <= xr_mode_fx1_bf[0]
    be12 <= i_be12_dout
    i_be13_din <= rs1_fmt_a2[10..8]
    i_be13_xr_mode <= xr_mode_fx1_bf[0]
    be13 <= i_be13_dout
    i_be14_din <= rs1_fmt_a2[12..10]
    i_be14_xr_mode <= xr_mode_fx1_bf[0]
    be14 <= i_be14_dout
    i_be15_din <= rs1_fmt_a2[14..12]
    i_be15_xr_mode <= xr_mode_fx1_bf[0]
    be15 <= i_be15_dout
    i_be16_din <= rs1_fmt_a2[16..14]
    i_be16_xr_mode <= xr_mode_fx1_bf[0]
    be16 <= i_be16_dout
    i_be17_din <= rs1_fmt_a2[18..16]
    i_be17_xr_mode <= xr_mode_fx1_bf[0]
    be17 <= i_be17_dout
    i_be18_din <= rs1_fmt_a1[2..0]
    i_be18_xr_mode <= xr_mode_fx1_bf[0]
    be18 <= i_be18_dout
    i_be19_din <= rs1_fmt_a1[4..2]
    i_be19_xr_mode <= xr_mode_fx1_bf[0]
    be19 <= i_be19_dout
    i_be20_din <= rs1_fmt_a1[6..4]
    i_be20_xr_mode <= xr_mode_fx1_bf[0]
    be20 <= i_be20_dout
    i_be21_din <= rs1_fmt_a1[8..6]
    i_be21_xr_mode <= xr_mode_fx1_bf[0]
    be21 <= i_be21_dout
    i_be22_din <= rs1_fmt_a1[10..8]
    i_be22_xr_mode <= xr_mode_fx1_bf[1]
    be22 <= i_be22_dout
    i_be23_din <= rs1_fmt_a1[12..10]
    i_be23_xr_mode <= xr_mode_fx1_bf[1]
    be23 <= i_be23_dout
    i_be24_din <= rs1_fmt_a1[14..12]
    i_be24_xr_mode <= xr_mode_fx1_bf[1]
    be24 <= i_be24_dout
    i_be25_din <= rs1_fmt_a1[16..14]
    i_be25_xr_mode <= xr_mode_fx1_bf[1]
    be25 <= i_be25_dout
    i_be26_din <= rs1_fmt_a1[18..16]
    i_be26_xr_mode <= xr_mode_fx1_bf[1]
    be26 <= i_be26_dout
    i_be27_din <= rs1_fmt_a0[2..0]
    i_be27_xr_mode <= xr_mode_fx1_bf[1]
    be27 <= i_be27_dout
    i_be28_din <= rs1_fmt_a0[4..2]
    i_be28_xr_mode <= xr_mode_fx1_bf[1]
    be28 <= i_be28_dout
    i_be29_din <= rs1_fmt_a0[6..4]
    i_be29_xr_mode <= xr_mode_fx1_bf[1]
    be29 <= i_be29_dout
    i_be30_din <= rs1_fmt_a0[8..6]
    i_be30_xr_mode <= xr_mode_fx1_bf[1]
    be30 <= i_be30_dout
    i_be31_din <= rs1_fmt_a0[10..8]
    i_be31_xr_mode <= xr_mode_fx1_bf[1]
    be31 <= i_be31_dout
    i_be32_din <= rs1_fmt_a0[12..10]
    i_be32_xr_mode <= xr_mode_fx1_bf[1]
    be32_b0 <= i_be32_dout[0]
    i_3x_xor_din0 <= spu_fgu_rs2_fx1[63..1]
    i_3x_xor_din1 <= spu_fgu_rs2_fx1[62..0]
    rs2_3x_ff <= i_3x_ff_dout
    rs2_3x <= i_3x_buf_dout
    _i_a3_be_ff_din_1 = cat(
      i_be08_pout, i_be07_pout, i_be06_pout, i_be05_pout, i_be04_pout, i_be03_pout, i_be02_pout,
      i_be01_pout, i_be00_pout
    )
    _i_a3_be_ff_din_2 = cat(
      i_be07_hout, i_be06_hout, i_be05_hout, i_be04_hout, i_be03_hout, i_be02_hout, i_be01_hout,
      i_be00_hout
    )
    i_a3_be_ff_din <= cat(
      xr_mode_fx1_, _i_a3_be_ff_din_1, be08, be07, be06, be05, be04, be03, be02, be01, be00,
      _i_a3_be_ff_din_2
    )
    be_ff00 <= i_a3_be_ff_dout[12..8]
    be_ff01 <= i_a3_be_ff_dout[17..13]
    be_ff02 <= i_a3_be_ff_dout[22..18]
    be_ff03 <= i_a3_be_ff_dout[27..23]
    be_ff04 <= i_a3_be_ff_dout[32..28]
    be_ff05 <= i_a3_be_ff_dout[37..33]
    be_ff06 <= i_a3_be_ff_dout[42..38]
    be_ff07 <= i_a3_be_ff_dout[47..43]
    be_ff08 <= i_a3_be_ff_dout[52..48]
    a3_xr_mode_fx2_ <= i_a3_be_ff_dout[62]
    i_a3_rs2_fx1_ebuf_din <= cat(rs2_fx1_ebf_48_48, rs2_fx1_ebf_32_32, rs2_fx1_ebf_0_0)
    i_a3_rs2_ff_din0 <= cat(
      lit(0, width: 1).replicate(32), rs2_fx1_ebf3_48_48.replicate(17), fad_rs2_fmt_fx1_rep1[62..48]
    )
    i_a3_rs2_ff_din1 <= cat(
      lit(0, width: 1).replicate(32), rs2_fx1_ebf3_32_32.replicate(17), fad_rs2_fmt_fx1_rep1[46..32]
    )
    i_a3_rs2_ff_din2 <= cat(
      lit(0, width: 1).replicate(32), rs2_fx1_ebf3_0_0.replicate(17), fad_rs2_fmt_fx1_rep1[14..0]
    )
    i_a3_rs2_ff_sel0 <= fac_rs2_sel_fx1[0]
    i_a3_rs2_ff_sel1 <= fac_rs2_sel_fx1[1]
    i_a3_rs2_ff_sel2 <= fac_rs2_sel_fx1[2]
    i_a3_rs2_ff_sel3 <= fac_rs2_sel_fx1[3]
    a3_rs2_ff <= i_a3_rs2_ff_dout
    a3_rs2 <= i_a3_rs2_buf_dout
    a3_rs2_ <= i_a3_rs2_inv_dout
    i_a3_bm_00_din0 <= cat(lit(0, width: 1), a3_rs2)
    i_a3_bm_00_sel0 <= be_ff00[0]
    i_a3_bm_00_din1 <= cat(a3_rs2, lit(0, width: 1))
    i_a3_bm_00_sel1 <= be_ff00[1]
    i_a3_bm_00_din2 <= cat(a3_rs2_, lit(1, width: 1))
    i_a3_bm_00_sel2 <= be_ff00[2]
    i_a3_bm_00_din3 <= cat(lit(1, width: 1), a3_rs2_)
    i_a3_bm_00_sel3 <= be_ff00[3]
    i_a3_bm_00_sel4 <= be_ff00[4]
    i_a3_bm_01_din0 <= cat(lit(0, width: 1), a3_rs2)
    i_a3_bm_01_sel0 <= be_ff01[0]
    i_a3_bm_01_din1 <= cat(a3_rs2, lit(0, width: 1))
    i_a3_bm_01_sel1 <= be_ff01[1]
    i_a3_bm_01_din2 <= cat(a3_rs2_, lit(1, width: 1))
    i_a3_bm_01_sel2 <= be_ff01[2]
    i_a3_bm_01_din3 <= cat(lit(1, width: 1), a3_rs2_)
    i_a3_bm_01_sel3 <= be_ff01[3]
    i_a3_bm_01_sel4 <= be_ff01[4]
    i_a3_bm_02_din0 <= cat(lit(0, width: 1), a3_rs2)
    i_a3_bm_02_sel0 <= be_ff02[0]
    i_a3_bm_02_din1 <= cat(a3_rs2, lit(0, width: 1))
    i_a3_bm_02_sel1 <= be_ff02[1]
    i_a3_bm_02_din2 <= cat(a3_rs2_, lit(1, width: 1))
    i_a3_bm_02_sel2 <= be_ff02[2]
    i_a3_bm_02_din3 <= cat(lit(1, width: 1), a3_rs2_)
    i_a3_bm_02_sel3 <= be_ff02[3]
    i_a3_bm_02_sel4 <= be_ff02[4]
    i_a3_bm_03_din0 <= cat(lit(0, width: 1), a3_rs2)
    i_a3_bm_03_sel0 <= be_ff03[0]
    i_a3_bm_03_din1 <= cat(a3_rs2, lit(0, width: 1))
    i_a3_bm_03_sel1 <= be_ff03[1]
    i_a3_bm_03_din2 <= cat(a3_rs2_, lit(1, width: 1))
    i_a3_bm_03_sel2 <= be_ff03[2]
    i_a3_bm_03_din3 <= cat(lit(1, width: 1), a3_rs2_)
    i_a3_bm_03_sel3 <= be_ff03[3]
    i_a3_bm_03_sel4 <= be_ff03[4]
    i_a3_bm_04_din0 <= cat(lit(0, width: 1), a3_rs2)
    i_a3_bm_04_sel0 <= be_ff04[0]
    i_a3_bm_04_din1 <= cat(a3_rs2, lit(0, width: 1))
    i_a3_bm_04_sel1 <= be_ff04[1]
    i_a3_bm_04_din2 <= cat(a3_rs2_, lit(1, width: 1))
    i_a3_bm_04_sel2 <= be_ff04[2]
    i_a3_bm_04_din3 <= cat(lit(1, width: 1), a3_rs2_)
    i_a3_bm_04_sel3 <= be_ff04[3]
    i_a3_bm_04_sel4 <= be_ff04[4]
    i_a3_bm_05_din0 <= cat(lit(0, width: 1), a3_rs2)
    i_a3_bm_05_sel0 <= be_ff05[0]
    i_a3_bm_05_din1 <= cat(a3_rs2, lit(0, width: 1))
    i_a3_bm_05_sel1 <= be_ff05[1]
    i_a3_bm_05_din2 <= cat(a3_rs2_, lit(1, width: 1))
    i_a3_bm_05_sel2 <= be_ff05[2]
    i_a3_bm_05_din3 <= cat(lit(1, width: 1), a3_rs2_)
    i_a3_bm_05_sel3 <= be_ff05[3]
    i_a3_bm_05_sel4 <= be_ff05[4]
    i_a3_bm_06_din0 <= cat(lit(0, width: 1), a3_rs2)
    i_a3_bm_06_sel0 <= be_ff06[0]
    i_a3_bm_06_din1 <= cat(a3_rs2, lit(0, width: 1))
    i_a3_bm_06_sel1 <= be_ff06[1]
    i_a3_bm_06_din2 <= cat(a3_rs2_, lit(1, width: 1))
    i_a3_bm_06_sel2 <= be_ff06[2]
    i_a3_bm_06_din3 <= cat(lit(1, width: 1), a3_rs2_)
    i_a3_bm_06_sel3 <= be_ff06[3]
    i_a3_bm_06_sel4 <= be_ff06[4]
    i_a3_bm_07_din0 <= cat(lit(0, width: 1), a3_rs2)
    i_a3_bm_07_sel0 <= be_ff07[0]
    i_a3_bm_07_din1 <= cat(a3_rs2, lit(0, width: 1))
    i_a3_bm_07_sel1 <= be_ff07[1]
    i_a3_bm_07_din2 <= cat(a3_rs2_, lit(1, width: 1))
    i_a3_bm_07_sel2 <= be_ff07[2]
    i_a3_bm_07_din3 <= cat(lit(1, width: 1), a3_rs2_)
    i_a3_bm_07_sel3 <= be_ff07[3]
    i_a3_bm_07_sel4 <= be_ff07[4]
    i_a3_bm_08_din0 <= cat(lit(0, width: 1), a3_rs2)
    i_a3_bm_08_sel0 <= be_ff08[0]
    i_a3_bm_08_din1 <= cat(a3_rs2, lit(0, width: 1))
    i_a3_bm_08_sel1 <= be_ff08[1]
    i_a3_bm_08_din2 <= cat(a3_rs2_, lit(1, width: 1))
    i_a3_bm_08_sel2 <= be_ff08[2]
    i_a3_bm_08_din3 <= cat(lit(1, width: 1), a3_rs2_)
    i_a3_bm_08_sel3 <= be_ff08[3]
    i_a3_bm_08_sel4 <= be_ff08[4]
    a3_csa1_1_i0 <= cat(lit(0, width: 1).replicate(1), bm00)
    a3_csa1_1_i2 <= cat(cat(i_a3_bm_02_dout, bm02_1_0), lit(0, width: 1).replicate(2))
    a3_csa1_1_c <= a3_csa1_1_carry
    a3_csa1_2_i0 <= cat(lit(0, width: 1).replicate(2), cat(bm03_68_67, i_a3_bm_03_dout))
    a3_csa1_2_i2 <= cat(cat(i_a3_bm_05_dout, bm05_1_0), lit(0, width: 1).replicate(2))
    a3_csa1_2_c <= a3_csa1_2_carry
    a3_csa1_3_i0 <= cat(lit(0, width: 1).replicate(2), cat(bm06_68_67, i_a3_bm_06_dout))
    a3_csa1_3_i2 <= cat(cat(i_a3_bm_08_dout, bm08_1_0), lit(0, width: 1).replicate(2))
    a3_csa1_3_c <= a3_csa1_3_carry
    a3_csa2_1_i0 <= cat(lit(0, width: 1).replicate(6), cat(a3_csa1_1_s_70_69, a3_csa1_1_sum[68..4]))
    a3_csa2_1_i2 <= cat(cat(a3_csa1_3_sum[64..0], a3_csa1_3_s_1_0), lit(0, width: 1).replicate(6))
    a3_csa2_1_c <= a3_csa2_1_carry
    a3_csa2_2_i0 <= cat(lit(0, width: 1).replicate(6), a3_csa1_1_c[68..6])
    a3_csa2_2_i2 <= cat(a3_csa1_3_c[62..0], lit(0, width: 1).replicate(6))
    a3_csa2_2_c <= a3_csa2_2_carry
    a3_csa3_1_i0 <= cat(cat(a3_csa1_3_s_72_71[0], a3_csa1_3_sum[68..65]), a3_csa2_1_sum, a3_csa1_1_sum[3..1])
    a3_csa3_1_i1 <= cat(lit(0, width: 1).replicate(4), a3_csa2_1_c, lit(0, width: 1).replicate(4))
    a3_csa3_1_i2 <= cat(lit(0, width: 1).replicate(5), a3_csa2_2_c, lit(0, width: 1).replicate(7))
    a3_csa3_1_cin <= lit(0, width: 1)
    a3_csa3_1_c <= a3_csa3_1_carry
    i_a3_s_ff_a_din <= cat(a3_csa3_1_s_82_82, a3_csa3_1_sum[80..43])
    i_a3_s_ff_b_din <= cat(a3_csa3_1_sum[42..0], a3_csa3_1_s_0_0)
    i_a3_c_ff_a_din <= a3_csa3_1_c[80..44]
    i_a3_c_ff_b_din <= a3_csa3_1_c[43..0]
    a32_xor4_1_din0 <= cat(a3_csa1_3_sum[68..65], a3_csa2_1_sum[72..14])
    a32_xor4_1_din1 <= cat(a2_csa2_3_sum[58..0], a2_csa1_4_sum[3..0])
    i_a32_x_ff_a_din <= cat(a2_csa2_3_sum[65..59], a32_xor4_1_dout[62..26])
    i_a32_x_ff_b_din <= cat(a32_xor4_1_dout[25..0], a32_xr4_1_17_0)
    _i_a2_be_ff_a_din_3 = cat(
      i_be17_pout, i_be16_pout, i_be15_pout, i_be14_pout, i_be13_pout, i_be12_pout, i_be11_pout,
      i_be10_pout, i_be09_pout
    )
    i_a2_be_ff_a_din <= cat(
      cat(a2_csa1_6_sum[68..65], a2_csa2_3_sum[72..66]), xr_mode_fx1_, _i_a2_be_ff_a_din_3, be17,
      be16
    )
    be_ff16 <= i_a2_be_ff_a_dout[4..0]
    be_ff17 <= i_a2_be_ff_a_dout[9..5]
    a2_xr_mode_fx2_ <= i_a2_be_ff_a_dout[19]
    _i_a2_be_ff_b_din_4 = cat(
      i_be16_hout, i_be15_hout, i_be14_hout, i_be13_hout, i_be12_hout, i_be11_hout, i_be10_hout,
      i_be09_hout, i_be08_hout
    )
    i_a2_be_ff_b_din <= cat(be15, be14, be13, be12, be11, be10, be09, _i_a2_be_ff_b_din_4)
    be_ff09 <= i_a2_be_ff_b_dout[13..9]
    be_ff10 <= i_a2_be_ff_b_dout[18..14]
    be_ff11 <= i_a2_be_ff_b_dout[23..19]
    be_ff12 <= i_a2_be_ff_b_dout[28..24]
    be_ff13 <= i_a2_be_ff_b_dout[33..29]
    be_ff14 <= i_a2_be_ff_b_dout[38..34]
    be_ff15 <= i_a2_be_ff_b_dout[43..39]
    i_a2_rs2_fx1_ebuf_din <= cat(rs2_fx1_ebf_48_48, rs2_fx1_ebf_32_32, rs2_fx1_ebf_16_16)
    i_a2_rs2_ff_din0 <= cat(
      lit(0, width: 1).replicate(32), rs2_fx1_ebf2_32_32.replicate(17), fad_rs2_fmt_fx1_rep1[62..48]
    )
    i_a2_rs2_ff_din1 <= cat(
      lit(0, width: 1).replicate(32), rs2_fx1_ebf2_16_16.replicate(17), fad_rs2_fmt_fx1_rep1[46..32]
    )
    i_a2_rs2_ff_din2 <= cat(
      lit(0, width: 1).replicate(32), rs2_fx1_ebf2_0_0.replicate(17), fad_rs2_fmt_fx1_rep1[30..16]
    )
    i_a2_rs2_ff_sel0 <= fac_rs2_sel_fx1[0]
    i_a2_rs2_ff_sel1 <= fac_rs2_sel_fx1[1]
    i_a2_rs2_ff_sel2 <= fac_rs2_sel_fx1[2]
    i_a2_rs2_ff_sel3 <= fac_rs2_sel_fx1[3]
    a2_rs2_ff <= i_a2_rs2_ff_dout
    a2_rs2 <= i_a2_rs2_buf_dout
    a2_rs2_ <= i_a2_rs2_inv_dout
    i_a2_bm_09_din0 <= cat(lit(0, width: 1), a2_rs2)
    i_a2_bm_09_sel0 <= be_ff09[0]
    i_a2_bm_09_din1 <= cat(a2_rs2, lit(0, width: 1))
    i_a2_bm_09_sel1 <= be_ff09[1]
    i_a2_bm_09_din2 <= cat(a2_rs2_, lit(1, width: 1))
    i_a2_bm_09_sel2 <= be_ff09[2]
    i_a2_bm_09_din3 <= cat(lit(1, width: 1), a2_rs2_)
    i_a2_bm_09_sel3 <= be_ff09[3]
    i_a2_bm_09_sel4 <= be_ff09[4]
    i_a2_bm_10_din0 <= cat(lit(0, width: 1), a2_rs2)
    i_a2_bm_10_sel0 <= be_ff10[0]
    i_a2_bm_10_din1 <= cat(a2_rs2, lit(0, width: 1))
    i_a2_bm_10_sel1 <= be_ff10[1]
    i_a2_bm_10_din2 <= cat(a2_rs2_, lit(1, width: 1))
    i_a2_bm_10_sel2 <= be_ff10[2]
    i_a2_bm_10_din3 <= cat(lit(1, width: 1), a2_rs2_)
    i_a2_bm_10_sel3 <= be_ff10[3]
    i_a2_bm_10_sel4 <= be_ff10[4]
    i_a2_bm_11_din0 <= cat(lit(0, width: 1), a2_rs2)
    i_a2_bm_11_sel0 <= be_ff11[0]
    i_a2_bm_11_din1 <= cat(a2_rs2, lit(0, width: 1))
    i_a2_bm_11_sel1 <= be_ff11[1]
    i_a2_bm_11_din2 <= cat(a2_rs2_, lit(1, width: 1))
    i_a2_bm_11_sel2 <= be_ff11[2]
    i_a2_bm_11_din3 <= cat(lit(1, width: 1), a2_rs2_)
    i_a2_bm_11_sel3 <= be_ff11[3]
    i_a2_bm_11_sel4 <= be_ff11[4]
    i_a2_bm_12_din0 <= cat(lit(0, width: 1), a2_rs2)
    i_a2_bm_12_sel0 <= be_ff12[0]
    i_a2_bm_12_din1 <= cat(a2_rs2, lit(0, width: 1))
    i_a2_bm_12_sel1 <= be_ff12[1]
    i_a2_bm_12_din2 <= cat(a2_rs2_, lit(1, width: 1))
    i_a2_bm_12_sel2 <= be_ff12[2]
    i_a2_bm_12_din3 <= cat(lit(1, width: 1), a2_rs2_)
    i_a2_bm_12_sel3 <= be_ff12[3]
    i_a2_bm_12_sel4 <= be_ff12[4]
    i_a2_bm_13_din0 <= cat(lit(0, width: 1), a2_rs2)
    i_a2_bm_13_sel0 <= be_ff13[0]
    i_a2_bm_13_din1 <= cat(a2_rs2, lit(0, width: 1))
    i_a2_bm_13_sel1 <= be_ff13[1]
    i_a2_bm_13_din2 <= cat(a2_rs2_, lit(1, width: 1))
    i_a2_bm_13_sel2 <= be_ff13[2]
    i_a2_bm_13_din3 <= cat(lit(1, width: 1), a2_rs2_)
    i_a2_bm_13_sel3 <= be_ff13[3]
    i_a2_bm_13_sel4 <= be_ff13[4]
    i_a2_bm_14_din0 <= cat(lit(0, width: 1), a2_rs2)
    i_a2_bm_14_sel0 <= be_ff14[0]
    i_a2_bm_14_din1 <= cat(a2_rs2, lit(0, width: 1))
    i_a2_bm_14_sel1 <= be_ff14[1]
    i_a2_bm_14_din2 <= cat(a2_rs2_, lit(1, width: 1))
    i_a2_bm_14_sel2 <= be_ff14[2]
    i_a2_bm_14_din3 <= cat(lit(1, width: 1), a2_rs2_)
    i_a2_bm_14_sel3 <= be_ff14[3]
    i_a2_bm_14_sel4 <= be_ff14[4]
    i_a2_bm_15_din0 <= cat(lit(0, width: 1), a2_rs2)
    i_a2_bm_15_sel0 <= be_ff15[0]
    i_a2_bm_15_din1 <= cat(a2_rs2, lit(0, width: 1))
    i_a2_bm_15_sel1 <= be_ff15[1]
    i_a2_bm_15_din2 <= cat(a2_rs2_, lit(1, width: 1))
    i_a2_bm_15_sel2 <= be_ff15[2]
    i_a2_bm_15_din3 <= cat(lit(1, width: 1), a2_rs2_)
    i_a2_bm_15_sel3 <= be_ff15[3]
    i_a2_bm_15_sel4 <= be_ff15[4]
    i_a2_bm_16_din0 <= cat(lit(0, width: 1), a2_rs2)
    i_a2_bm_16_sel0 <= be_ff16[0]
    i_a2_bm_16_din1 <= cat(a2_rs2, lit(0, width: 1))
    i_a2_bm_16_sel1 <= be_ff16[1]
    i_a2_bm_16_din2 <= cat(a2_rs2_, lit(1, width: 1))
    i_a2_bm_16_sel2 <= be_ff16[2]
    i_a2_bm_16_din3 <= cat(lit(1, width: 1), a2_rs2_)
    i_a2_bm_16_sel3 <= be_ff16[3]
    i_a2_bm_16_sel4 <= be_ff16[4]
    i_a2_bm_17_din0 <= cat(lit(0, width: 1), a2_rs2)
    i_a2_bm_17_sel0 <= be_ff17[0]
    i_a2_bm_17_din1 <= cat(a2_rs2, lit(0, width: 1))
    i_a2_bm_17_sel1 <= be_ff17[1]
    i_a2_bm_17_din2 <= cat(a2_rs2_, lit(1, width: 1))
    i_a2_bm_17_sel2 <= be_ff17[2]
    i_a2_bm_17_din3 <= cat(lit(1, width: 1), a2_rs2_)
    i_a2_bm_17_sel3 <= be_ff17[3]
    i_a2_bm_17_sel4 <= be_ff17[4]
    a2_csa1_4_i0 <= cat(lit(0, width: 1).replicate(2), cat(bm09_68_67, i_a2_bm_09_dout))
    a2_csa1_4_i2 <= cat(cat(i_a2_bm_11_dout, bm11_1_0), lit(0, width: 1).replicate(2))
    a2_csa1_4_c <= a2_csa1_4_carry
    a2_csa1_5_i0 <= cat(lit(0, width: 1).replicate(2), cat(bm12_68_67, i_a2_bm_12_dout))
    a2_csa1_5_i2 <= cat(cat(i_a2_bm_14_dout, bm14_1_0), lit(0, width: 1).replicate(2))
    a2_csa1_5_c <= a2_csa1_5_carry
    a2_csa1_6_i0 <= cat(lit(0, width: 1).replicate(2), cat(bm15_68_67, i_a2_bm_15_dout))
    a2_csa1_6_i2 <= cat(cat(i_a2_bm_17_dout, bm17_1_0), lit(0, width: 1).replicate(2))
    a2_csa1_6_c <= a2_csa1_6_carry
    a2_csa2_3_i0 <= cat(lit(0, width: 1).replicate(6), cat(a2_csa1_4_s_72_71, a2_csa1_4_sum[68..4]))
    a2_csa2_3_i2 <= cat(cat(a2_csa1_6_sum[64..0], a2_csa1_6_s_1_0), lit(0, width: 1).replicate(6))
    a2_csa2_3_c <= a2_csa2_3_carry
    a2_csa2_4_i0 <= cat(lit(0, width: 1).replicate(6), a2_csa1_4_c[68..6])
    a2_csa2_4_i2 <= cat(a2_csa1_6_c[62..0], lit(0, width: 1).replicate(6))
    a2_csa2_4_c <= a2_csa2_4_carry
    a2_csa3_2_i0 <= cat(cat(a2_csa1_6_s_72_71[0], a2_csa1_6_sum[68..65]), a2_csa2_3_sum, a2_csa1_4_sum[3..1])
    a2_csa3_2_i1 <= cat(lit(0, width: 1).replicate(4), a2_csa2_3_c, lit(0, width: 1).replicate(4))
    a2_csa3_2_i2 <= cat(lit(0, width: 1).replicate(5), a2_csa2_4_c, lit(0, width: 1).replicate(7))
    a2_csa3_2_cin <= lit(0, width: 1)
    a2_csa3_2_c <= a2_csa3_2_carry
    i_a2_s_ff_a_din <= cat(a2_csa3_2_s_84_84, a2_csa3_2_sum[80..41])
    i_a2_s_ff_b_din <= cat(a2_csa3_2_sum[40..0], a2_csa3_2_s_2_0)
    i_a2_c_ff_a_din <= a2_csa3_2_c[80..44]
    i_a2_c_ff_b_din <= a2_csa3_2_c[43..0]
    _i_a1_be_ff_din_5 = cat(
      i_be26_pout, i_be25_pout, i_be24_pout, i_be23_pout, i_be22_pout, i_be21_pout, i_be20_pout,
      i_be19_pout, i_be18_pout
    )
    _i_a1_be_ff_din_6 = cat(
      i_be25_hout, i_be24_hout, i_be23_hout, i_be22_hout, i_be21_hout, i_be20_hout, i_be19_hout,
      i_be18_hout, i_be17_hout
    )
    i_a1_be_ff_din <= cat(
      xr_mode_fx1_, _i_a1_be_ff_din_5, be26, be25, be24, be23, be22, be21, be20, be19, be18,
      _i_a1_be_ff_din_6
    )
    be_ff18 <= i_a1_be_ff_dout[13..9]
    be_ff19 <= i_a1_be_ff_dout[18..14]
    be_ff20 <= i_a1_be_ff_dout[23..19]
    be_ff21 <= i_a1_be_ff_dout[28..24]
    be_ff22 <= i_a1_be_ff_dout[33..29]
    be_ff23 <= i_a1_be_ff_dout[38..34]
    be_ff24 <= i_a1_be_ff_dout[43..39]
    be_ff25 <= i_a1_be_ff_dout[48..44]
    be_ff26 <= i_a1_be_ff_dout[53..49]
    a1_xr_mode_fx2_ <= i_a1_be_ff_dout[63]
    i_a1_rs2_fx1_ebuf_din <= cat(rs2_fx1_ebf_48_48, rs2_fx1_ebf_32_32)
    i_a1_rs2_ff_din0 <= cat(
      lit(0, width: 1).replicate(32), rs2_fx1_ebf1_16_16.replicate(17), fad_rs2_fmt_fx1_rep0[62..48]
    )
    i_a1_rs2_ff_din1 <= cat(
      lit(0, width: 1).replicate(32), rs2_fx1_ebf1_0_0.replicate(17), fad_rs2_fmt_fx1_rep0[46..32]
    )
    i_a1_rs2_ff_sel0 <= fac_rs2_sel_fx1[0]
    i_a1_rs2_ff_sel1 <= fac_rs2_sel_fx1[2]
    i_a1_rs2_ff_sel2 <= fac_rs2_sel_fx1[3]
    a1_rs2_ff <= i_a1_rs2_ff_dout
    a1_rs2 <= i_a1_rs2_buf_dout
    a1_rs2_ <= i_a1_rs2_inv_dout
    i_a1_bm_18_din0 <= cat(lit(0, width: 1), a1_rs2)
    i_a1_bm_18_sel0 <= be_ff18[0]
    i_a1_bm_18_din1 <= cat(a1_rs2, lit(0, width: 1))
    i_a1_bm_18_sel1 <= be_ff18[1]
    i_a1_bm_18_din2 <= cat(a1_rs2_, lit(1, width: 1))
    i_a1_bm_18_sel2 <= be_ff18[2]
    i_a1_bm_18_din3 <= cat(lit(1, width: 1), a1_rs2_)
    i_a1_bm_18_sel3 <= be_ff18[3]
    i_a1_bm_18_sel4 <= be_ff18[4]
    i_a1_bm_19_din0 <= cat(lit(0, width: 1), a1_rs2)
    i_a1_bm_19_sel0 <= be_ff19[0]
    i_a1_bm_19_din1 <= cat(a1_rs2, lit(0, width: 1))
    i_a1_bm_19_sel1 <= be_ff19[1]
    i_a1_bm_19_din2 <= cat(a1_rs2_, lit(1, width: 1))
    i_a1_bm_19_sel2 <= be_ff19[2]
    i_a1_bm_19_din3 <= cat(lit(1, width: 1), a1_rs2_)
    i_a1_bm_19_sel3 <= be_ff19[3]
    i_a1_bm_19_sel4 <= be_ff19[4]
    i_a1_bm_20_din0 <= cat(lit(0, width: 1), a1_rs2)
    i_a1_bm_20_sel0 <= be_ff20[0]
    i_a1_bm_20_din1 <= cat(a1_rs2, lit(0, width: 1))
    i_a1_bm_20_sel1 <= be_ff20[1]
    i_a1_bm_20_din2 <= cat(a1_rs2_, lit(1, width: 1))
    i_a1_bm_20_sel2 <= be_ff20[2]
    i_a1_bm_20_din3 <= cat(lit(1, width: 1), a1_rs2_)
    i_a1_bm_20_sel3 <= be_ff20[3]
    i_a1_bm_20_sel4 <= be_ff20[4]
    i_a1_bm_21_din0 <= cat(lit(0, width: 1), a1_rs2)
    i_a1_bm_21_sel0 <= be_ff21[0]
    i_a1_bm_21_din1 <= cat(a1_rs2, lit(0, width: 1))
    i_a1_bm_21_sel1 <= be_ff21[1]
    i_a1_bm_21_din2 <= cat(a1_rs2_, lit(1, width: 1))
    i_a1_bm_21_sel2 <= be_ff21[2]
    i_a1_bm_21_din3 <= cat(lit(1, width: 1), a1_rs2_)
    i_a1_bm_21_sel3 <= be_ff21[3]
    i_a1_bm_21_sel4 <= be_ff21[4]
    i_a1_bm_22_din0 <= cat(lit(0, width: 1), a1_rs2)
    i_a1_bm_22_sel0 <= be_ff22[0]
    i_a1_bm_22_din1 <= cat(a1_rs2, lit(0, width: 1))
    i_a1_bm_22_sel1 <= be_ff22[1]
    i_a1_bm_22_din2 <= cat(a1_rs2_, lit(1, width: 1))
    i_a1_bm_22_sel2 <= be_ff22[2]
    i_a1_bm_22_din3 <= cat(lit(1, width: 1), a1_rs2_)
    i_a1_bm_22_sel3 <= be_ff22[3]
    i_a1_bm_22_sel4 <= be_ff22[4]
    i_a1_bm_23_din0 <= cat(lit(0, width: 1), a1_rs2)
    i_a1_bm_23_sel0 <= be_ff23[0]
    i_a1_bm_23_din1 <= cat(a1_rs2, lit(0, width: 1))
    i_a1_bm_23_sel1 <= be_ff23[1]
    i_a1_bm_23_din2 <= cat(a1_rs2_, lit(1, width: 1))
    i_a1_bm_23_sel2 <= be_ff23[2]
    i_a1_bm_23_din3 <= cat(lit(1, width: 1), a1_rs2_)
    i_a1_bm_23_sel3 <= be_ff23[3]
    i_a1_bm_23_sel4 <= be_ff23[4]
    i_a1_bm_24_din0 <= cat(lit(0, width: 1), a1_rs2)
    i_a1_bm_24_sel0 <= be_ff24[0]
    i_a1_bm_24_din1 <= cat(a1_rs2, lit(0, width: 1))
    i_a1_bm_24_sel1 <= be_ff24[1]
    i_a1_bm_24_din2 <= cat(a1_rs2_, lit(1, width: 1))
    i_a1_bm_24_sel2 <= be_ff24[2]
    i_a1_bm_24_din3 <= cat(lit(1, width: 1), a1_rs2_)
    i_a1_bm_24_sel3 <= be_ff24[3]
    i_a1_bm_24_sel4 <= be_ff24[4]
    i_a1_bm_25_din0 <= cat(lit(0, width: 1), a1_rs2)
    i_a1_bm_25_sel0 <= be_ff25[0]
    i_a1_bm_25_din1 <= cat(a1_rs2, lit(0, width: 1))
    i_a1_bm_25_sel1 <= be_ff25[1]
    i_a1_bm_25_din2 <= cat(a1_rs2_, lit(1, width: 1))
    i_a1_bm_25_sel2 <= be_ff25[2]
    i_a1_bm_25_din3 <= cat(lit(1, width: 1), a1_rs2_)
    i_a1_bm_25_sel3 <= be_ff25[3]
    i_a1_bm_25_sel4 <= be_ff25[4]
    i_a1_bm_26_din0 <= cat(lit(0, width: 1), a1_rs2)
    i_a1_bm_26_sel0 <= be_ff26[0]
    i_a1_bm_26_din1 <= cat(a1_rs2, lit(0, width: 1))
    i_a1_bm_26_sel1 <= be_ff26[1]
    i_a1_bm_26_din2 <= cat(a1_rs2_, lit(1, width: 1))
    i_a1_bm_26_sel2 <= be_ff26[2]
    i_a1_bm_26_din3 <= cat(lit(1, width: 1), a1_rs2_)
    i_a1_bm_26_sel3 <= be_ff26[3]
    i_a1_bm_26_sel4 <= be_ff26[4]
    a1_csa1_7_i0 <= cat(lit(0, width: 1).replicate(2), cat(bm18_68_67, i_a1_bm_18_dout))
    a1_csa1_7_i2 <= cat(cat(i_a1_bm_20_dout, bm20_1_0), lit(0, width: 1).replicate(2))
    a1_csa1_7_c <= a1_csa1_7_carry
    a1_csa1_8_i0 <= cat(lit(0, width: 1).replicate(2), cat(bm21_68_67, i_a1_bm_21_dout))
    a1_csa1_8_i2 <= cat(cat(i_a1_bm_23_dout, bm23_1_0), lit(0, width: 1).replicate(2))
    a1_csa1_8_c <= a1_csa1_8_carry
    a1_csa1_9_i0 <= cat(lit(0, width: 1).replicate(2), cat(bm24_68_67, i_a1_bm_24_dout))
    a1_csa1_9_i2 <= cat(cat(i_a1_bm_26_dout, bm26_1_0), lit(0, width: 1).replicate(2))
    a1_csa1_9_c <= a1_csa1_9_carry
    a1_csa2_5_i0 <= cat(lit(0, width: 1).replicate(6), cat(a1_csa1_7_s_72_71, a1_csa1_7_sum[68..4]))
    a1_csa2_5_i2 <= cat(cat(a1_csa1_9_sum[64..0], a1_csa1_9_s_1_0), lit(0, width: 1).replicate(6))
    a1_csa2_5_c <= a1_csa2_5_carry
    a1_csa2_6_i0 <= cat(lit(0, width: 1).replicate(6), a1_csa1_7_c[68..6])
    a1_csa2_6_i2 <= cat(a1_csa1_9_c[62..0], lit(0, width: 1).replicate(6))
    a1_csa2_6_c <= a1_csa2_6_carry
    a1_csa3_3_i0 <= cat(cat(a1_csa1_9_s_72_71[0], a1_csa1_9_sum[68..65]), a1_csa2_5_sum, a1_csa1_7_sum[3..1])
    a1_csa3_3_i1 <= cat(lit(0, width: 1).replicate(4), a1_csa2_5_c, lit(0, width: 1).replicate(4))
    a1_csa3_3_i2 <= cat(lit(0, width: 1).replicate(5), a1_csa2_6_c, lit(0, width: 1).replicate(7))
    a1_csa3_3_cin <= lit(0, width: 1)
    a1_csa3_3_c <= a1_csa3_3_carry
    i_a1_s_ff_a_din <= cat(a1_csa3_3_s_84_84, a1_csa3_3_sum[80..41])
    i_a1_s_ff_b_din <= cat(a1_csa3_3_sum[40..0], a1_csa3_3_s_2_0)
    i_a1_c_ff_a_din <= a1_csa3_3_c[80..44]
    i_a1_c_ff_b_din <= a1_csa3_3_c[43..0]
    a10_xor4_2_din0 <= cat(a1_csa1_9_sum[68..65], a1_csa2_5_sum[72..14])
    a10_xor4_2_din1 <= cat(a0_xor3_0_dout[56..0], a0_xr_in_5_0)
    i_a10_x_ff_a_din <= cat(cat(a0_xr_in_72_69[0], a0_xor3_0_dout[62..57]), a10_xor4_2_dout[62..26])
    i_a10_x_ff_b_din <= cat(a10_xor4_2_dout[25..0], a10_xr4_2_17_0)
    i_a0_be_ff_din <= cat(
      a0_xr_in_72_69[3..1], xr_mode_fx1_,
      cat(i_be31_pout, i_be30_pout, i_be29_pout, i_be28_pout, i_be27_pout), be32_b0, be31, be30, be29,
      be28, be27, cat(i_be31_hout, i_be30_hout, i_be29_hout, i_be28_hout, i_be27_hout, i_be26_hout)
    )
    be_ff27 <= i_a0_be_ff_dout[10..6]
    be_ff28 <= i_a0_be_ff_dout[15..11]
    be_ff29 <= i_a0_be_ff_dout[20..16]
    be_ff30 <= i_a0_be_ff_dout[25..21]
    be_ff31 <= i_a0_be_ff_dout[30..26]
    be_ff32_b0 <= i_a0_be_ff_dout[31]
    a0_xr_mode_fx2_ <= i_a0_be_ff_dout[37]
    i_a0_rs2_fx1_ebuf_din <= cat(rs2_fx1_ebf_48_48, rs2_fx1_ebf_32_32)
    i_a0_rs2_ff_din0 <= cat(
      lit(0, width: 1).replicate(32), rs2_fx1_ebf0_0_0.replicate(17), fad_rs2_fmt_fx1_rep0[46..32]
    )
    i_a0_rs2_ff_din1 <= cat(
      lit(0, width: 1).replicate(32), rs2_fx1_ebf0_16_16.replicate(17), fad_rs2_fmt_fx1_rep0[62..48]
    )
    i_a0_rs2_ff_sel0 <= fac_rs2_sel_fx1[1]
    i_a0_rs2_ff_sel1 <= fac_rs2_sel_fx1[2]
    i_a0_rs2_ff_sel2 <= fac_rs2_sel_fx1[3]
    a0_rs2_ff <= i_a0_rs2_ff_dout
    a0_rs2 <= i_a0_rs2_buf_dout
    a0_rs2_ <= i_a0_rs2_inv_dout
    i_a0_bm_27_din0 <= cat(lit(0, width: 1), a0_rs2)
    i_a0_bm_27_sel0 <= be_ff27[0]
    i_a0_bm_27_din1 <= cat(a0_rs2, lit(0, width: 1))
    i_a0_bm_27_sel1 <= be_ff27[1]
    i_a0_bm_27_din2 <= cat(a0_rs2_, lit(1, width: 1))
    i_a0_bm_27_sel2 <= be_ff27[2]
    i_a0_bm_27_din3 <= cat(lit(1, width: 1), a0_rs2_)
    i_a0_bm_27_sel3 <= be_ff27[3]
    i_a0_bm_27_sel4 <= be_ff27[4]
    i_a0_bm_28_din0 <= cat(lit(0, width: 1), a0_rs2)
    i_a0_bm_28_sel0 <= be_ff28[0]
    i_a0_bm_28_din1 <= cat(a0_rs2, lit(0, width: 1))
    i_a0_bm_28_sel1 <= be_ff28[1]
    i_a0_bm_28_din2 <= cat(a0_rs2_, lit(1, width: 1))
    i_a0_bm_28_sel2 <= be_ff28[2]
    i_a0_bm_28_din3 <= cat(lit(1, width: 1), a0_rs2_)
    i_a0_bm_28_sel3 <= be_ff28[3]
    i_a0_bm_28_sel4 <= be_ff28[4]
    i_a0_bm_29_din0 <= cat(lit(0, width: 1), a0_rs2)
    i_a0_bm_29_sel0 <= be_ff29[0]
    i_a0_bm_29_din1 <= cat(a0_rs2, lit(0, width: 1))
    i_a0_bm_29_sel1 <= be_ff29[1]
    i_a0_bm_29_din2 <= cat(a0_rs2_, lit(1, width: 1))
    i_a0_bm_29_sel2 <= be_ff29[2]
    i_a0_bm_29_din3 <= cat(lit(1, width: 1), a0_rs2_)
    i_a0_bm_29_sel3 <= be_ff29[3]
    i_a0_bm_29_sel4 <= be_ff29[4]
    i_a0_bm_30_din0 <= cat(lit(0, width: 1), a0_rs2)
    i_a0_bm_30_sel0 <= be_ff30[0]
    i_a0_bm_30_din1 <= cat(a0_rs2, lit(0, width: 1))
    i_a0_bm_30_sel1 <= be_ff30[1]
    i_a0_bm_30_din2 <= cat(a0_rs2_, lit(1, width: 1))
    i_a0_bm_30_sel2 <= be_ff30[2]
    i_a0_bm_30_din3 <= cat(lit(1, width: 1), a0_rs2_)
    i_a0_bm_30_sel3 <= be_ff30[3]
    i_a0_bm_30_sel4 <= be_ff30[4]
    i_a0_bm_31_din0 <= cat(lit(0, width: 1), a0_rs2)
    i_a0_bm_31_sel0 <= be_ff31[0]
    i_a0_bm_31_din1 <= cat(a0_rs2, lit(0, width: 1))
    i_a0_bm_31_sel1 <= be_ff31[1]
    i_a0_bm_31_din2 <= cat(a0_rs2_, lit(1, width: 1))
    i_a0_bm_31_sel2 <= be_ff31[2]
    i_a0_bm_31_din3 <= cat(lit(1, width: 1), a0_rs2_)
    i_a0_bm_31_sel3 <= be_ff31[3]
    i_a0_bm_31_sel4 <= be_ff31[4]
    i_a0_bm_32_din1 <= lit(0, width: 64)
    a0_csa2_7_i0 <= cat(lit(0, width: 1).replicate(2), cat(bm27_68_67, i_a0_bm_27_dout))
    a0_csa2_7_i2 <= cat(cat(i_a0_bm_29_dout, bm29_1_0), lit(0, width: 1).replicate(2))
    a0_csa2_7_c <= a0_csa2_7_carry
    a0_csa2_8_i0 <= cat(lit(0, width: 1).replicate(1), cat(bm30_68_67, i_a0_bm_30_dout))
    a0_csa2_8_i2 <= cat(cat(i_a0_bm_32_dout, bm32_1_0), lit(0, width: 1).replicate(2))
    a0_csa2_8_c <= a0_csa2_8_carry
    a0_csa3_4_i0 <= cat(lit(0, width: 1).replicate(4), cat(a0_csa2_7_s_72_71, a0_csa2_7_sum[68..1]))
    a0_csa3_4_i1 <= cat(lit(0, width: 1).replicate(5), a0_csa2_7_c)
    a0_csa3_4_i2 <= cat(a0_csa2_8_c, lit(0, width: 1).replicate(6))
    a0_csa3_4_i3 <= cat(cat(bm32_73_66[0], a0_csa2_8_sum, a0_csa2_8_s_1_0), lit(0, width: 1).replicate(3))
    a0_csa3_4_cin <= lit(0, width: 1)
    a0_csa3_4_c <= a0_csa3_4_carry
    a0_xor3_0_din0 <= a0_csa2_7_sum[68..6]
    a0_xor3_0_din1 <= a0_csa2_8_sum[62..0]
    i_a0_s_ff_a_din <= cat(a0_csa3_4_s_83_77, a0_csa3_4_sum[73..41])
    i_a0_s_ff_b_din <= cat(a0_csa3_4_sum[40..0], a0_csa3_4_s_2_0)
    i_a0_c_ff_a_din <= a0_csa3_4_c[73..38]
    i_a0_c_ff_b_din <= cat(a0_csa3_4_c[37..31], fac_accum_sel_fx3[6..2], fac_accum_sel_fx3[0], a0_csa3_4_c[30..0])
    accum_sel_fx4_b0 <= i_a0_c_ff_b_dout[31]
    accum_sel_fx4 <= i_a0_c_ff_b_dout[36..32]
    a4_8x16csa4_1_i0 <= i_a3_s_ff_b_dout[31..7]
    a4_8x16csa4_1_i1 <= i_a3_c_ff_b_dout[29..5]
    a4_8x16csa4_1_i2 <= cat(
      lit(0, width: 1).replicate(16), fac_8x16_rnd_fx3[1], lit(0, width: 1).replicate(7),
      fac_8x16_rnd_fx3[0]
    )
    a4_8x16csa4_1_unused <= a4_8x16csa4_1_carry[24]
    a4_8x16csa4_2_i0 <= i_a2_s_ff_b_dout[33..9]
    a4_8x16csa4_2_i1 <= i_a2_c_ff_b_dout[29..5]
    a4_8x16csa4_2_i2 <= cat(
      lit(0, width: 1).replicate(16), fac_8x16_rnd_fx3[1], lit(0, width: 1).replicate(7),
      fac_8x16_rnd_fx3[0]
    )
    a4_8x16csa4_2_unused <= a4_8x16csa4_2_carry[24]
    a4_8x16csa4_3_i0 <= i_a1_s_ff_b_dout[33..9]
    a4_8x16csa4_3_i1 <= i_a1_c_ff_b_dout[29..5]
    a4_8x16csa4_3_i2 <= cat(
      lit(0, width: 1).replicate(16), fac_8x16_rnd_fx3[1], lit(0, width: 1).replicate(7),
      fac_8x16_rnd_fx3[0]
    )
    a4_8x16csa4_3_unused <= a4_8x16csa4_3_carry[24]
    a4_8x16csa4_4_i0 <= i_a0_s_ff_b_dout[33..9]
    a4_8x16csa4_4_i1 <= i_a0_c_ff_b_dout[29..5]
    a4_8x16csa4_4_i2 <= cat(
      lit(0, width: 1).replicate(16), fac_8x16_rnd_fx3[1], lit(0, width: 1).replicate(7),
      fac_8x16_rnd_fx3[0]
    )
    a4_8x16csa4_4_unused <= a4_8x16csa4_4_carry[24]
    a4_xor5_1_din0 <= cat(a32_xr_ff_98_88, i_a32_x_ff_a_dout, i_a32_x_ff_b_dout[43..36])
    a4_xor5_1_din1 <= cat(i_a10_x_ff_a_dout[18..0], i_a10_x_ff_b_dout)
    a4_csa4_1a_i0 <= lit(0, width: 3)
    a4_csa4_1a_i1 <= lit(0, width: 3)
    a4_csa4_1a_i2 <= i_a2_c_ff_a_dout[36..34]
    a4_csa4_1a_i3 <= i_a2_s_ff_a_dout[40..38]
    a4_csa4_1b_i0 <= cat(lit(0, width: 1).replicate(15), cat(i_a3_s_ff_a_dout, i_a3_s_ff_b_dout[43..2]))
    a4_csa4_1b_i1 <= cat(lit(0, width: 1).replicate(15), a3_csa3_1_c_ff)
    a4_csa4_1b_i2 <= cat(cat(i_a2_c_ff_a_dout[33..0], i_a2_c_ff_b_dout), lit(0, width: 1).replicate(18))
    a4_csa4_1b_i3 <= cat(cat(i_a2_s_ff_a_dout[37..0], i_a2_s_ff_b_dout), lit(0, width: 1).replicate(14))
    a4_csa4_1b_cin <= lit(0, width: 1)
    a4_csa4_2_i0 <= cat(lit(0, width: 1).replicate(11), cat(i_a1_s_ff_a_dout, i_a1_s_ff_b_dout[43..4]))
    a4_csa4_2_i1 <= cat(lit(0, width: 1).replicate(11), a1_csa3_3_c_ff)
    a4_csa4_2_i2 <= cat(a0_csa3_4_c_ff, lit(0, width: 1).replicate(18))
    a4_csa4_2_i3 <= cat(cat(i_a0_s_ff_a_dout[33..0], i_a0_s_ff_b_dout), lit(0, width: 1).replicate(14))
    a4_csa4_2_cin <= lit(0, width: 1)
    a4_csa4_2_c <= a4_csa4_2_carry
    a4_csa5_1a_i0 <= cat(lit(0, width: 1).replicate(30), a4_csa4_1a_sum[2..1])
    a4_csa5_1a_i1 <= cat(lit(0, width: 1).replicate(29), a4_csa4_1a_carry)
    a4_csa5_1a_i2 <= a4_csa4_2_c[91..60]
    a4_csa5_1a_i3 <= cat(i_a0_s_ff_a_dout[34], a4_csa4_2_sum[91..61])
    a4_csa5_1b_i0 <= cat(a4_csa4_1a_sum[0], a4_csa4_1b_sum[95..1])
    a4_csa5_1b_i1 <= a4_csa4_1b_carry
    a4_csa5_1b_i2 <= cat(a4_csa4_2_c[59..0], lit(0, width: 1).replicate(36))
    a4_csa5_1b_i3 <= cat(cat(a4_csa4_2_sum[60..0], a4_csa4_2_s_3_0), lit(0, width: 1).replicate(31))
    a4_csa5_1b_cin <= lit(0, width: 1)
    i_a4_s_lo_ff_din0 <= cat(a4_csa5_1b_sum[60..0], a4_csa5_1_s_2_0)
    i_a4_s_lo_ff_din1 <= cat(cat(a4_8x16csa4_2_sum[23..0], a4_8x16csa4_2_s_6_0), lit(0, width: 1), a4_8x16csa4_1_s)
    i_a4_s_lo_ff_din2 <= cat(cat(a4_csa5_1b_sum[59..0], a4_csa5_1_s_2_0), lit(0, width: 1))
    i_a4_s_lo_ff_din3 <= cat(a4_xor5_1_dout[27..0], a4_xr5_1_35_0)
    i_a4_s_lo_ff_din4 <= cat(cat(a4_xor5_1_dout[26..0], a4_xr5_1_35_0), lit(0, width: 1))
    i_a4_s_lo_ff_sel0 <= fac_scff_sel_fx3[0]
    i_a4_s_lo_ff_sel1 <= fac_scff_sel_fx3[1]
    i_a4_s_lo_ff_sel2 <= fac_scff_sel_fx3[2]
    i_a4_s_lo_ff_sel3 <= fac_scff_sel_fx3[3]
    i_a4_s_hi_ff_din0 <= cat(
      i_a0_s_ff_a_dout[39..38], cat(i_a0_s_ff_a_dout[37..35], a4_csa5_1a_sum, a4_csa5_1b_sum[95..61])
    )
    i_a4_s_hi_ff_din1 <= cat(
      lit(0, width: 2), lit(0, width: 3), a4_8x16csa4_4_s, lit(0, width: 1), a4_8x16csa4_3_s,
      lit(0, width: 1), a4_8x16csa4_2_sum[24]
    )
    i_a4_s_hi_ff_din2 <= cat(
      i_a0_s_ff_a_dout[38..37], cat(i_a0_s_ff_a_dout[36..35], a4_csa5_1a_sum, a4_csa5_1b_sum[95..60])
    )
    i_a4_s_hi_ff_din3 <= cat(
      lit(0, width: 2), lit(0, width: 3), lit(0, width: 4),
      cat(a4_xr5_1_126_99, a4_xor5_1_dout[62..28])
    )
    i_a4_s_hi_ff_din4 <= cat(
      lit(0, width: 2), lit(0, width: 3), lit(0, width: 3),
      cat(a4_xr5_1_126_99, a4_xor5_1_dout[62..27])
    )
    i_a4_s_hi_ff_sel0 <= fac_scff_sel_fx3[0]
    i_a4_s_hi_ff_sel1 <= fac_scff_sel_fx3[1]
    i_a4_s_hi_ff_sel2 <= fac_scff_sel_fx3[2]
    i_a4_s_hi_ff_sel3 <= fac_scff_sel_fx3[3]
    i_a4_c_lo_ff_din0 <= cat(a4_csa5_1b_carry[59..0], lit(0, width: 2))
    i_a4_c_lo_ff_sel0 <= fac_scff_sel_fx3[0]
    i_a4_c_lo_ff_din1 <= cat(
      cat(a4_8x16csa4_2_carry[22..0], lit(0, width: 1), a4_8x16csa4_2_c_4_0), lit(0, width: 2),
      lit(0, width: 1), a4_8x16csa4_1_c
    )
    i_a4_c_lo_ff_sel1 <= fac_scff_sel_fx3[1]
    i_a4_c_lo_ff_din2 <= cat(a4_csa5_1b_carry[58..0], lit(0, width: 3))
    i_a4_c_lo_ff_sel2 <= fac_scff_sel_fx3[2]
    i_a4_c_hi_ff_din0 <= cat(lit(0, width: 1), cat(a4_csa5_1a_carry, a4_csa5_1b_carry[95..60]))
    i_a4_c_hi_ff_sel0 <= fac_scff_sel_fx3[0]
    i_a4_c_hi_ff_din1 <= cat(
      lit(0, width: 1), lit(0, width: 1), a4_8x16csa4_4_c, lit(0, width: 2), lit(0, width: 1),
      a4_8x16csa4_3_c, lit(0, width: 3), a4_8x16csa4_2_carry[23]
    )
    i_a4_c_hi_ff_sel1 <= fac_scff_sel_fx3[1]
    i_a4_c_hi_ff_din2 <= cat(a4_csa5_1a_carry[31], cat(a4_csa5_1a_carry[30..0], a4_csa5_1b_carry[95..59]))
    i_a4_c_hi_ff_sel2 <= fac_scff_sel_fx3[2]
    i_fx4_xor0_din0 <= i_a4_s_hi_ff_dout[62..0]
    i_fx4_xor0_din1 <= i_accum_ff0_dout[62..0]
    i_fx4_xor1_din0 <= i_a4_s_lo_ff_dout
    i_fx4_xor1_din1 <= i_accum_ff1_dout
    i_accum_ff0_din0 <= cat(lit(0, width: 1).replicate(9), i_fx4_xor0_dout)
    i_accum_ff0_din1 <= lit(0, width: 72)
    i_accum_ff0_din2 <= cat(lit(0, width: 1).replicate(9), i_fx4_xor0_dout)
    i_accum_ff0_din3 <= lit(0, width: 72)
    i_accum_ff0_din4 <= fya_add_result[135..64]
    i_accum_ff0_din5 <= cat(lit(0, width: 1).replicate(64), fya_add_result[135..128])
    i_accum_ff0_sel0 <= accum_sel_fx4[0]
    i_accum_ff0_sel1 <= accum_sel_fx4[1]
    i_accum_ff0_sel2 <= accum_sel_fx4[2]
    i_accum_ff0_sel3 <= accum_sel_fx4[3]
    i_accum_ff0_sel4 <= accum_sel_fx4[4]
    i_accum_ff1_din0 <= i_fx4_xor1_dout
    i_accum_ff1_din1 <= cat(lit(0, width: 1), i_fx4_xor0_dout)
    i_accum_ff1_din2 <= i_fx4_xor1_dout
    i_accum_ff1_din3 <= cat(lit(0, width: 1), i_fx4_xor0_dout)
    i_accum_ff1_din4 <= fya_add_result[63..0]
    i_accum_ff1_din5 <= fya_add_result[127..64]
    i_accum_ff1_sel0 <= accum_sel_fx4[0]
    i_accum_ff1_sel1 <= accum_sel_fx4[1]
    i_accum_ff1_sel2 <= accum_sel_fx4[2]
    i_accum_ff1_sel3 <= accum_sel_fx4[3]
    i_accum_ff1_sel4 <= accum_sel_fx4[4]
    i_accum_sel_b1_ff_din <= fac_accum_sel_fx3[1].replicate(4)
    accum_sel_fx4_b1 <= i_accum_sel_b1_ff_dout
    fya_add_result <= fya_sum
    fya_xicc_z <= fya_fya_xicc_z
    i_fpy_fp_result_fx4_b63_buf_din <= fya_add_result[127]
    i_fx5_ff_din0 <= cat(
      lit(0, width: 2), lit(0, width: 1), lit(0, width: 1), fya_add_result[122..107],
      fya_add_result[89..74], fya_add_result[56..41], fya_add_result[23..8]
    )
    i_fx5_ff_din1 <= cat(
      lit(0, width: 2), lit(0, width: 1), lit(0, width: 1), fya_add_result[130..115],
      fya_add_result[97..82], fya_add_result[64..49], fya_add_result[31..16]
    )
    i_fx5_ff_din2 <= cat(
      lit(0, width: 2), lit(0, width: 1), lit(0, width: 1), fya_add_result[122..99], lit(0, width: 8),
      fya_add_result[89..66], lit(0, width: 8)
    )
    i_fx5_ff_din3 <= cat(
      lit(0, width: 2), lit(0, width: 1), lit(0, width: 1), fya_add_result[130..99],
      fya_add_result[97..66]
    )
    i_fx5_ff_din4 <= cat(lit(0, width: 2), lit(0, width: 1), lit(0, width: 1), i_fx4_xor1_dout)
    i_fx5_ff_din5 <= cat(
      lit(0, width: 2), fya_sticky_sp, fya_sticky_dp, fya_add_result[127..73],
      lit(0, width: 1).replicate(9)
    )
    i_fx5_ff_din6 <= cat(fya_xicc_z, lit(0, width: 1), lit(0, width: 1), fya_add_result[63..0])
    i_fx5_ff_sel0 <= fac_result_sel_fx4[0]
    i_fx5_ff_sel1 <= fac_result_sel_fx4[1]
    i_fx5_ff_sel2 <= fac_result_sel_fx4[2]
    i_fx5_ff_sel3 <= fac_result_sel_fx4[3]
    i_fx5_ff_sel4 <= fac_result_sel_fx4[4]
    i_fx5_ff_sel5 <= fac_result_sel_fx4[5]
    fgu_mul_result_fx5 <= i_fx5_ff_dout[63..0]
    fpy_sticky_dp_fx5 <= i_fx5_ff_dout[64]
    fpy_sticky_sp_fx5 <= i_fx5_ff_dout[65]
    fpy_xicc_z_fx5 <= i_fx5_ff_dout[67..66]
    i_ma_result_ff_din0 <= i_fx4_xor1_dout
    i_ma_result_ff_din1 <= fya_add_result[63..0]
    i_ma_result_ff_sel0 <= fac_result_sel_fx4[4]
    ma_result_ff <= i_ma_result_ff_dout
    rs1_fmt_a3_18_1 <= i_rs1_fmt_mux_dout[17..0]
    rs1_fmt_a3 <= cat(rs1_fmt_a3_18_1, lit(0, width: 1))
    rs2_3x_fx1_0_0 <= spu_fgu_rs2_fx1[0]
    rs2_3x_fx1_64_64 <= spu_fgu_rs2_fx1[63]
    rs2_3x_fx1 <= cat(rs2_3x_fx1_64_64, i_3x_xor_dout, rs2_3x_fx1_0_0)
    bm00_67_65 <= cat(i_a3_be_ff_dout[53], i_a3_be_ff_dout[0], i_a3_be_ff_dout[0])
    bm00 <= cat(bm00_67_65, i_a3_bm_00_dout)
    bm01_1_0 <= cat(lit(0, width: 1), i_a3_be_ff_dout[0])
    bm01_68_67 <= cat(a3_xr_mode_fx2_, i_a3_be_ff_dout[54])
    bm01 <= cat(bm01_68_67, i_a3_bm_01_dout, bm01_1_0)
    bm02_1_0 <= cat(lit(0, width: 1), i_a3_be_ff_dout[1])
    bm02_68_67 <= cat(a3_xr_mode_fx2_, i_a3_be_ff_dout[55])
    bm02 <= cat(bm02_68_67, i_a3_bm_02_dout, bm02_1_0)
    bm03_1_0 <= cat(lit(0, width: 1), i_a3_be_ff_dout[2])
    bm03_68_67 <= cat(a3_xr_mode_fx2_, i_a3_be_ff_dout[56])
    bm03 <= cat(bm03_68_67, i_a3_bm_03_dout, bm03_1_0)
    bm04_1_0 <= cat(lit(0, width: 1), i_a3_be_ff_dout[3])
    bm04_68_67 <= cat(a3_xr_mode_fx2_, i_a3_be_ff_dout[57])
    bm04 <= cat(bm04_68_67, i_a3_bm_04_dout, bm04_1_0)
    bm05_1_0 <= cat(lit(0, width: 1), i_a3_be_ff_dout[4])
    bm05_68_67 <= cat(a3_xr_mode_fx2_, i_a3_be_ff_dout[58])
    bm05 <= cat(bm05_68_67, i_a3_bm_05_dout, bm05_1_0)
    bm06_1_0 <= cat(lit(0, width: 1), i_a3_be_ff_dout[5])
    bm06_68_67 <= cat(a3_xr_mode_fx2_, i_a3_be_ff_dout[59])
    bm06 <= cat(bm06_68_67, i_a3_bm_06_dout, bm06_1_0)
    bm07_1_0 <= cat(lit(0, width: 1), i_a3_be_ff_dout[6])
    bm07_68_67 <= cat(a3_xr_mode_fx2_, i_a3_be_ff_dout[60])
    bm07 <= cat(bm07_68_67, i_a3_bm_07_dout, bm07_1_0)
    bm08_1_0 <= cat(lit(0, width: 1), i_a3_be_ff_dout[7])
    bm08_68_67 <= cat(a3_xr_mode_fx2_, i_a3_be_ff_dout[61])
    bm08 <= cat(bm08_68_67, i_a3_bm_08_dout, bm08_1_0)
    a3_csa1_1_s_70_69 <= bm02_68_67
    a3_csa1_1_s <= cat(a3_csa1_1_s_70_69, a3_csa1_1_sum)
    a3_csa1_2_s_1_0 <= bm03_1_0
    a3_csa1_2_s_72_71 <= bm05_68_67
    a3_csa1_2_s <= cat(a3_csa1_2_s_72_71, a3_csa1_2_sum, a3_csa1_2_s_1_0)
    a3_csa1_3_s_1_0 <= bm06_1_0
    a3_csa1_3_s_72_71 <= bm08_68_67
    a3_csa1_3_s <= cat(a3_csa1_3_s_72_71, a3_csa1_3_sum, a3_csa1_3_s_1_0)
    a3_csa2_1_s_3_0 <= a3_csa1_1_sum[3..0]
    a3_csa2_1_s_82_77 <= cat(a3_csa1_3_s_72_71, a3_csa1_3_sum[68..65])
    a3_csa2_1_s <= cat(a3_csa2_1_s_82_77, a3_csa2_1_sum, a3_csa2_1_s_3_0)
    a3_csa2_2_s_5_0 <= a3_csa1_1_c[5..0]
    a3_csa2_2_s_80_75 <= a3_csa1_3_c[68..63]
    a3_csa2_2_s <= cat(a3_csa2_2_s_80_75, a3_csa2_2_sum, a3_csa2_2_s_5_0)
    a3_csa3_1_s_0_0 <= a3_csa1_1_sum[0]
    a3_csa3_1_s_82_82 <= a3_csa1_3_s_72_71[1]
    a3_csa3_1_s <= cat(a3_csa3_1_s_82_82, a3_csa3_1_sum, a3_csa3_1_s_0_0)
    a32_xr4_1_17_0 <= cat(a3_csa2_1_sum[13..0], a3_csa2_1_s_3_0)
    a32_xr4_1_98_81 <= cat(a2_csa1_6_sum[68..65], a2_csa2_3_sum[72..59])
    a32_xr4_1 <= cat(a32_xr4_1_98_81, a32_xor4_1_dout, a32_xr4_1_17_0)
    bm09_1_0 <= cat(lit(0, width: 1), i_a2_be_ff_b_dout[0])
    bm09_68_67 <= cat(a2_xr_mode_fx2_, i_a2_be_ff_a_dout[10])
    bm09 <= cat(bm09_68_67, i_a2_bm_09_dout, bm09_1_0)
    bm10_1_0 <= cat(lit(0, width: 1), i_a2_be_ff_b_dout[1])
    bm10_68_67 <= cat(a2_xr_mode_fx2_, i_a2_be_ff_a_dout[11])
    bm10 <= cat(bm10_68_67, i_a2_bm_10_dout, bm10_1_0)
    bm11_1_0 <= cat(lit(0, width: 1), i_a2_be_ff_b_dout[2])
    bm11_68_67 <= cat(a2_xr_mode_fx2_, i_a2_be_ff_a_dout[12])
    bm11 <= cat(bm11_68_67, i_a2_bm_11_dout, bm11_1_0)
    bm12_1_0 <= cat(lit(0, width: 1), i_a2_be_ff_b_dout[3])
    bm12_68_67 <= cat(a2_xr_mode_fx2_, i_a2_be_ff_a_dout[13])
    bm12 <= cat(bm12_68_67, i_a2_bm_12_dout, bm12_1_0)
    bm13_1_0 <= cat(lit(0, width: 1), i_a2_be_ff_b_dout[4])
    bm13_68_67 <= cat(a2_xr_mode_fx2_, i_a2_be_ff_a_dout[14])
    bm13 <= cat(bm13_68_67, i_a2_bm_13_dout, bm13_1_0)
    bm14_1_0 <= cat(lit(0, width: 1), i_a2_be_ff_b_dout[5])
    bm14_68_67 <= cat(a2_xr_mode_fx2_, i_a2_be_ff_a_dout[15])
    bm14 <= cat(bm14_68_67, i_a2_bm_14_dout, bm14_1_0)
    bm15_1_0 <= cat(lit(0, width: 1), i_a2_be_ff_b_dout[6])
    bm15_68_67 <= cat(a2_xr_mode_fx2_, i_a2_be_ff_a_dout[16])
    bm15 <= cat(bm15_68_67, i_a2_bm_15_dout, bm15_1_0)
    bm16_1_0 <= cat(lit(0, width: 1), i_a2_be_ff_b_dout[7])
    bm16_68_67 <= cat(a2_xr_mode_fx2_, i_a2_be_ff_a_dout[17])
    bm16 <= cat(bm16_68_67, i_a2_bm_16_dout, bm16_1_0)
    bm17_1_0 <= cat(lit(0, width: 1), i_a2_be_ff_b_dout[8])
    bm17_68_67 <= cat(a2_xr_mode_fx2_, i_a2_be_ff_a_dout[18])
    bm17 <= cat(bm17_68_67, i_a2_bm_17_dout, bm17_1_0)
    a2_csa1_4_s_1_0 <= bm09_1_0
    a2_csa1_4_s_72_71 <= bm11_68_67
    a2_csa1_4_s <= cat(a2_csa1_4_s_72_71, a2_csa1_4_sum, a2_csa1_4_s_1_0)
    a2_csa1_5_s_1_0 <= bm12_1_0
    a2_csa1_5_s_72_71 <= bm14_68_67
    a2_csa1_5_s <= cat(a2_csa1_5_s_72_71, a2_csa1_5_sum, a2_csa1_5_s_1_0)
    a2_csa1_6_s_1_0 <= bm15_1_0
    a2_csa1_6_s_72_71 <= bm17_68_67
    a2_csa1_6_s <= cat(a2_csa1_6_s_72_71, a2_csa1_6_sum, a2_csa1_6_s_1_0)
    a2_csa2_3_s_5_0 <= cat(a2_csa1_4_sum[3..0], a2_csa1_4_s_1_0)
    a2_csa2_3_s_84_79 <= cat(a2_csa1_6_s_72_71, a2_csa1_6_sum[68..65])
    a2_csa2_3_s <= cat(a2_csa2_3_s_84_79, a2_csa2_3_sum, a2_csa2_3_s_5_0)
    a2_csa2_4_s_5_0 <= a2_csa1_4_c[5..0]
    a2_csa2_4_s_80_75 <= a2_csa1_6_c[68..63]
    a2_csa2_4_s <= cat(a2_csa2_4_s_80_75, a2_csa2_4_sum, a2_csa2_4_s_5_0)
    a2_csa3_2_s_2_0 <= cat(a2_csa1_4_sum[0], a2_csa1_4_s_1_0)
    a2_csa3_2_s_84_84 <= a2_csa1_6_s_72_71[1]
    a2_csa3_2_s <= cat(a2_csa3_2_s_84_84, a2_csa3_2_sum, a2_csa3_2_s_2_0)
    bm18_1_0 <= cat(lit(0, width: 1), i_a1_be_ff_dout[0])
    bm18_68_67 <= cat(a1_xr_mode_fx2_, i_a1_be_ff_dout[54])
    bm18 <= cat(bm18_68_67, i_a1_bm_18_dout, bm18_1_0)
    bm19_1_0 <= cat(lit(0, width: 1), i_a1_be_ff_dout[1])
    bm19_68_67 <= cat(a1_xr_mode_fx2_, i_a1_be_ff_dout[55])
    bm19 <= cat(bm19_68_67, i_a1_bm_19_dout, bm19_1_0)
    bm20_1_0 <= cat(lit(0, width: 1), i_a1_be_ff_dout[2])
    bm20_68_67 <= cat(a1_xr_mode_fx2_, i_a1_be_ff_dout[56])
    bm20 <= cat(bm20_68_67, i_a1_bm_20_dout, bm20_1_0)
    bm21_1_0 <= cat(lit(0, width: 1), i_a1_be_ff_dout[3])
    bm21_68_67 <= cat(a1_xr_mode_fx2_, i_a1_be_ff_dout[57])
    bm21 <= cat(bm21_68_67, i_a1_bm_21_dout, bm21_1_0)
    bm22_1_0 <= cat(lit(0, width: 1), i_a1_be_ff_dout[4])
    bm22_68_67 <= cat(a1_xr_mode_fx2_, i_a1_be_ff_dout[58])
    bm22 <= cat(bm22_68_67, i_a1_bm_22_dout, bm22_1_0)
    bm23_1_0 <= cat(lit(0, width: 1), i_a1_be_ff_dout[5])
    bm23_68_67 <= cat(a1_xr_mode_fx2_, i_a1_be_ff_dout[59])
    bm23 <= cat(bm23_68_67, i_a1_bm_23_dout, bm23_1_0)
    bm24_1_0 <= cat(lit(0, width: 1), i_a1_be_ff_dout[6])
    bm24_68_67 <= cat(a1_xr_mode_fx2_, i_a1_be_ff_dout[60])
    bm24 <= cat(bm24_68_67, i_a1_bm_24_dout, bm24_1_0)
    bm25_1_0 <= cat(lit(0, width: 1), i_a1_be_ff_dout[7])
    bm25_68_67 <= cat(a1_xr_mode_fx2_, i_a1_be_ff_dout[61])
    bm25 <= cat(bm25_68_67, i_a1_bm_25_dout, bm25_1_0)
    bm26_1_0 <= cat(lit(0, width: 1), i_a1_be_ff_dout[8])
    bm26_68_67 <= cat(a1_xr_mode_fx2_, i_a1_be_ff_dout[62])
    bm26 <= cat(bm26_68_67, i_a1_bm_26_dout, bm26_1_0)
    a1_csa1_7_s_1_0 <= bm18_1_0
    a1_csa1_7_s_72_71 <= bm20_68_67
    a1_csa1_7_s <= cat(a1_csa1_7_s_72_71, a1_csa1_7_sum, a1_csa1_7_s_1_0)
    a1_csa1_8_s_1_0 <= bm21_1_0
    a1_csa1_8_s_72_71 <= bm23_68_67
    a1_csa1_8_s <= cat(a1_csa1_8_s_72_71, a1_csa1_8_sum, a1_csa1_8_s_1_0)
    a1_csa1_9_s_1_0 <= bm24_1_0
    a1_csa1_9_s_72_71 <= bm26_68_67
    a1_csa1_9_s <= cat(a1_csa1_9_s_72_71, a1_csa1_9_sum, a1_csa1_9_s_1_0)
    a1_csa2_5_s_5_0 <= cat(a1_csa1_7_sum[3..0], a1_csa1_7_s_1_0)
    a1_csa2_5_s_84_79 <= cat(a1_csa1_9_s_72_71, a1_csa1_9_sum[68..65])
    a1_csa2_5_s <= cat(a1_csa2_5_s_84_79, a1_csa2_5_sum, a1_csa2_5_s_5_0)
    a1_csa2_6_s_5_0 <= a1_csa1_7_c[5..0]
    a1_csa2_6_s_80_75 <= a1_csa1_9_c[68..63]
    a1_csa2_6_s <= cat(a1_csa2_6_s_80_75, a1_csa2_6_sum, a1_csa2_6_s_5_0)
    a1_csa3_3_s_2_0 <= cat(a1_csa1_7_sum[0], a1_csa1_7_s_1_0)
    a1_csa3_3_s_84_84 <= a1_csa1_9_s_72_71[1]
    a1_csa3_3_s <= cat(a1_csa3_3_s_84_84, a1_csa3_3_sum, a1_csa3_3_s_2_0)
    a10_xr4_2_17_0 <= cat(a1_csa2_5_sum[13..0], a1_csa1_7_sum[3..0])
    a10_xr4_2_90_81 <= cat(a0_xr_in_72_69, a0_xor3_0_dout[62..57])
    a10_xr4_2 <= cat(a10_xr4_2_90_81, a10_xor4_2_dout, a10_xr4_2_17_0)
    bm27_1_0 <= cat(lit(0, width: 1), i_a0_be_ff_dout[0])
    bm27_68_67 <= cat(a0_xr_mode_fx2_, i_a0_be_ff_dout[32])
    bm27 <= cat(bm27_68_67, i_a0_bm_27_dout, bm27_1_0)
    bm28_1_0 <= cat(lit(0, width: 1), i_a0_be_ff_dout[1])
    bm28_68_67 <= cat(a0_xr_mode_fx2_, i_a0_be_ff_dout[33])
    bm28 <= cat(bm28_68_67, i_a0_bm_28_dout, bm28_1_0)
    bm29_1_0 <= cat(lit(0, width: 1), i_a0_be_ff_dout[2])
    bm29_68_67 <= cat(a0_xr_mode_fx2_, i_a0_be_ff_dout[34])
    bm29 <= cat(bm29_68_67, i_a0_bm_29_dout, bm29_1_0)
    bm30_1_0 <= cat(lit(0, width: 1), i_a0_be_ff_dout[3])
    bm30_68_67 <= cat(a0_xr_mode_fx2_, i_a0_be_ff_dout[35])
    bm30 <= cat(bm30_68_67, i_a0_bm_30_dout, bm30_1_0)
    bm31_1_0 <= cat(lit(0, width: 1), i_a0_be_ff_dout[4])
    bm31_67_67 <= i_a0_be_ff_dout[36]
    bm31 <= cat(bm31_67_67, i_a0_bm_31_dout, bm31_1_0)
    bm32_1_0 <= cat(lit(0, width: 1), i_a0_be_ff_dout[5])
    bm32_73_66 <= a0_xr_mode_fx2_.replicate(8)
    bm32 <= cat(bm32_73_66, i_a0_bm_32_dout, bm32_1_0)
    a0_csa2_7_s_1_0 <= bm27_1_0
    a0_csa2_7_s_72_71 <= bm29_68_67
    a0_csa2_7_s <= cat(a0_csa2_7_s_72_71, a0_csa2_7_sum, a0_csa2_7_s_1_0)
    a0_csa2_8_s_1_0 <= bm30_1_0
    a0_csa2_8_s_77_70 <= bm32_73_66
    a0_csa2_8_s <= cat(a0_csa2_8_s_77_70, a0_csa2_8_sum, a0_csa2_8_s_1_0)
    a0_csa3_4_s_2_0 <= cat(a0_csa2_7_sum[0], a0_csa2_7_s_1_0)
    a0_csa3_4_s_83_77 <= bm32_73_66[7..1]
    a0_csa3_4_s <= cat(a0_csa3_4_s_83_77, a0_csa3_4_sum, a0_csa3_4_s_2_0)
    a0_xr_in_5_0 <= a0_csa2_7_sum[5..0]
    a0_xr_in_72_69 <= a0_csa2_8_sum[66..63]
    a0_xr_in <= cat(a0_xr_in_72_69, a0_xor3_0_dout, a0_xr_in_5_0)
    a4_8x16csa4_1_s_6_0 <= i_a3_s_ff_b_dout[6..0]
    a4_8x16csa4_1_s <= cat(a4_8x16csa4_1_sum, a4_8x16csa4_1_s_6_0)
    a4_8x16csa4_1_c_4_0 <= i_a3_c_ff_b_dout[4..0]
    a4_8x16csa4_1_c_29_6 <= a4_8x16csa4_1_carry[23..0]
    a4_8x16csa4_1_c <= cat(a4_8x16csa4_1_c_29_6, lit(0, width: 1), a4_8x16csa4_1_c_4_0)
    a4_8x16csa4_2_s_6_0 <= i_a2_s_ff_b_dout[8..2]
    a4_8x16csa4_2_s <= cat(a4_8x16csa4_2_sum, a4_8x16csa4_2_s_6_0)
    a4_8x16csa4_2_c_4_0 <= i_a2_c_ff_b_dout[4..0]
    a4_8x16csa4_2_c_29_6 <= a4_8x16csa4_2_carry[23..0]
    a4_8x16csa4_2_c <= cat(a4_8x16csa4_2_c_29_6, lit(0, width: 1), a4_8x16csa4_2_c_4_0)
    a4_8x16csa4_3_s_6_0 <= i_a1_s_ff_b_dout[8..2]
    a4_8x16csa4_3_s <= cat(a4_8x16csa4_3_sum, a4_8x16csa4_3_s_6_0)
    a4_8x16csa4_3_c_4_0 <= i_a1_c_ff_b_dout[4..0]
    a4_8x16csa4_3_c_29_6 <= a4_8x16csa4_3_carry[23..0]
    a4_8x16csa4_3_c <= cat(a4_8x16csa4_3_c_29_6, lit(0, width: 1), a4_8x16csa4_3_c_4_0)
    a4_8x16csa4_4_s_6_0 <= i_a0_s_ff_b_dout[8..2]
    a4_8x16csa4_4_s <= cat(a4_8x16csa4_4_sum, a4_8x16csa4_4_s_6_0)
    a4_8x16csa4_4_c_4_0 <= i_a0_c_ff_b_dout[4..0]
    a4_8x16csa4_4_c_29_6 <= a4_8x16csa4_4_carry[23..0]
    a4_8x16csa4_4_c <= cat(a4_8x16csa4_4_c_29_6, lit(0, width: 1), a4_8x16csa4_4_c_4_0)
    a4_xr5_1_35_0 <= i_a32_x_ff_b_dout[35..0]
    a4_xr5_1_126_99 <= cat(a10_xr_ff_90_88, i_a10_x_ff_a_dout[43..19])
    a4_xr5_1 <= cat(a4_xr5_1_126_99, a4_xor5_1_dout, a4_xr5_1_35_0)
    a4_csa4_1_s_1_0 <= i_a3_s_ff_b_dout[1..0]
    a4_csa4_1_s <= cat(a4_csa4_1a_sum, a4_csa4_1b_sum, a4_csa4_1_s_1_0)
    a4_csa4_2_s_3_0 <= i_a1_s_ff_b_dout[3..0]
    a4_csa4_2_s_101_96 <= i_a0_s_ff_a_dout[39..34]
    a4_csa4_2_s <= cat(a4_csa4_2_s_101_96, a4_csa4_2_sum, a4_csa4_2_s_3_0)
    a4_csa5_1_s_2_0 <= cat(a4_csa4_1b_sum[0], a4_csa4_1_s_1_0)
    a4_csa5_1_s_135_131 <= i_a0_s_ff_a_dout[39..35]
    a4_csa5_1_s <= cat(a4_csa5_1_s_135_131, a4_csa5_1a_sum, a4_csa5_1b_sum, a4_csa5_1_s_2_0)
    a4_csa5_1_c_ff <= cat(i_a4_c_hi_ff_dout, i_a4_c_lo_ff_dout, lit(0, width: 2))
    rs2_fx1_ebf_0_0 <= i_rs2_fx1_ebuf_dout[0]
    rs2_fx1_ebf_16_16 <= i_rs2_fx1_ebuf_dout[1]
    rs2_fx1_ebf_32_32 <= i_rs2_fx1_ebuf_dout[2]
    rs2_fx1_ebf_48_48 <= i_rs2_fx1_ebuf_dout[3]
    rs2_fx1_ebf <= cat(
      rs2_fx1_ebf_48_48, lit(0, width: 15), rs2_fx1_ebf_32_32, lit(0, width: 15), rs2_fx1_ebf_16_16,
      lit(0, width: 15), rs2_fx1_ebf_0_0
    )
    be_pout <= cat(
      i_be31_pout, i_be30_pout, i_be29_pout, i_be28_pout, i_be27_pout, i_be26_pout, i_be25_pout,
      i_be24_pout, i_be23_pout, i_be22_pout, i_be21_pout, i_be20_pout, i_be19_pout, i_be18_pout,
      i_be17_pout, i_be16_pout, i_be15_pout, i_be14_pout, i_be13_pout, i_be12_pout, i_be11_pout,
      i_be10_pout, i_be09_pout, i_be08_pout, i_be07_pout, i_be06_pout, i_be05_pout, i_be04_pout,
      i_be03_pout, i_be02_pout, i_be01_pout, i_be00_pout
    )
    be_hout <= cat(
      i_be31_hout, i_be30_hout, i_be29_hout, i_be28_hout, i_be27_hout, i_be26_hout, i_be25_hout,
      i_be24_hout, i_be23_hout, i_be22_hout, i_be21_hout, i_be20_hout, i_be19_hout, i_be18_hout,
      i_be17_hout, i_be16_hout, i_be15_hout, i_be14_hout, i_be13_hout, i_be12_hout, i_be11_hout,
      i_be10_hout, i_be09_hout, i_be08_hout, i_be07_hout, i_be06_hout, i_be05_hout, i_be04_hout,
      i_be03_hout, i_be02_hout, i_be01_hout, i_be00_hout
    )
    i_be32_unused_3_0 <= i_be32_dout[4..1]
    i_be32_unused <= cat(i_be32_hout, i_be32_pout, i_be32_unused_3_0)
    be_hout_ff_7_0 <= i_a3_be_ff_dout[7..0]
    be_hout_ff_16_8 <= i_a2_be_ff_b_dout[8..0]
    be_hout_ff_25_17 <= i_a1_be_ff_dout[8..0]
    be_hout_ff_31_26 <= i_a0_be_ff_dout[5..0]
    be_hout_ff <= cat(be_hout_ff_31_26, be_hout_ff_25_17, be_hout_ff_16_8, be_hout_ff_7_0)
    be_pout_ff_8_0 <= i_a3_be_ff_dout[61..53]
    be_pout_ff_17_9 <= i_a2_be_ff_a_dout[18..10]
    be_pout_ff_26_18 <= i_a1_be_ff_dout[62..54]
    be_pout_ff_31_27 <= i_a0_be_ff_dout[36..32]
    be_pout_ff <= cat(be_pout_ff_31_27, be_pout_ff_26_18, be_pout_ff_17_9, be_pout_ff_8_0)
    rs2_fx1_ebf3_0_0 <= i_a3_rs2_fx1_ebuf_dout[0]
    rs2_fx1_ebf3_32_32 <= i_a3_rs2_fx1_ebuf_dout[1]
    rs2_fx1_ebf3_48_48 <= i_a3_rs2_fx1_ebuf_dout[2]
    rs2_fx1_ebf3 <= cat(
      rs2_fx1_ebf3_48_48, lit(0, width: 15), rs2_fx1_ebf3_32_32, lit(0, width: 31), rs2_fx1_ebf3_0_0
    )
    a3_csa3_1_s_ff <= cat(i_a3_s_ff_a_dout, i_a3_s_ff_b_dout)
    a3_csa3_1_c_ff <= cat(i_a3_c_ff_a_dout, i_a3_c_ff_b_dout)
    a32_xr_ff_98_88 <= i_a2_be_ff_a_dout[30..20]
    a32_xr_ff <= cat(a32_xr_ff_98_88, i_a32_x_ff_a_dout, i_a32_x_ff_b_dout)
    rs2_fx1_ebf2_0_0 <= i_a2_rs2_fx1_ebuf_dout[0]
    rs2_fx1_ebf2_16_16 <= i_a2_rs2_fx1_ebuf_dout[1]
    rs2_fx1_ebf2_32_32 <= i_a2_rs2_fx1_ebuf_dout[2]
    rs2_fx1_ebf2 <= cat(
      rs2_fx1_ebf2_32_32, lit(0, width: 15), rs2_fx1_ebf2_16_16, lit(0, width: 15), rs2_fx1_ebf2_0_0
    )
    a2_csa3_2_s_ff <= cat(i_a2_s_ff_a_dout, i_a2_s_ff_b_dout)
    a2_csa3_2_c_ff <= cat(i_a2_c_ff_a_dout, i_a2_c_ff_b_dout)
    rs2_fx1_ebf1_0_0 <= i_a1_rs2_fx1_ebuf_dout[0]
    rs2_fx1_ebf1_16_16 <= i_a1_rs2_fx1_ebuf_dout[1]
    rs2_fx1_ebf1 <= cat(rs2_fx1_ebf1_16_16, lit(0, width: 15), rs2_fx1_ebf1_0_0)
    a1_csa3_3_s_ff <= cat(i_a1_s_ff_a_dout, i_a1_s_ff_b_dout)
    a1_csa3_3_c_ff <= cat(i_a1_c_ff_a_dout, i_a1_c_ff_b_dout)
    a10_xr_ff_90_88 <= i_a0_be_ff_dout[40..38]
    a10_xr_ff <= cat(a10_xr_ff_90_88, i_a10_x_ff_a_dout, i_a10_x_ff_b_dout)
    rs2_fx1_ebf0_0_0 <= i_a0_rs2_fx1_ebuf_dout[0]
    rs2_fx1_ebf0_16_16 <= i_a0_rs2_fx1_ebuf_dout[1]
    rs2_fx1_ebf0 <= cat(rs2_fx1_ebf0_16_16, lit(0, width: 15), rs2_fx1_ebf0_0_0)
    a0_csa3_4_s_ff <= cat(i_a0_s_ff_a_dout, i_a0_s_ff_b_dout)
    a0_csa3_4_c_ff_30_0 <= i_a0_c_ff_b_dout[30..0]
    a0_csa3_4_c_ff_37_31 <= i_a0_c_ff_b_dout[43..37]
    a0_csa3_4_c_ff <= cat(i_a0_c_ff_a_dout, a0_csa3_4_c_ff_37_31, a0_csa3_4_c_ff_30_0)
    a4_csa4_1_c <= cat(a4_csa4_1a_carry, a4_csa4_1b_carry)
    a4_csa5_1_c <= cat(a4_csa5_1a_carry, a4_csa5_1b_carry)
    a4_csa5_1_s_ff <= cat(i_a4_s_hi_ff_dout, i_a4_s_lo_ff_dout)
    xr_fx4 <= cat(i_fx4_xor0_dout, i_fx4_xor1_dout)
    accum_ff <= cat(i_accum_ff0_dout, i_accum_ff1_dout)
  end
end
