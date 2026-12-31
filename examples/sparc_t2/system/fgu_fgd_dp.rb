# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fgd_dp.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fgd_dp.v:35 (fixed configuration)
class FguFgdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fgd_dp"
  end

  input :fad_rs1_fmt_fx1, width: 64
  input :fad_rs2_fmt_fx1, width: 64
  output :fgd_rngl_cdbus_3f, width: 63
  output :fgd_result_fx5, width: 64
  input :vis_clken
  input :coreon_clken
  input :fac_fgx_abs_fx2
  input :fac_fgx_neg_fx2
  input :fac_fgx_logical_fx2
  input :fac_fgx_expand_fx2
  input :fac_fgx_merge_fx2
  input :fac_fgx_align_fx2
  input :fac_fgx_shuffle_fx2
  input :fac_fgx_pack16_fx2
  input :fac_fgx_pack32_fx2
  input :fac_fgx_packfix_fx2
  input :fac_fgx_pdist_fx1
  input :fac_fgx_popc_fx2
  input :fac_fgx_pack_sel_fx2
  input :fac_opf_fx2, width: 4
  input :fac_gsr_asr_tid_fx2, width: 3
  input :fac_tid_fx2, width: 3
  input :fac_rng_fprs, width: 3
  input :fac_rng_rd_fprs_4f
  input :fac_rng_rd_gsr_4f
  input :fec_r1_ecc_fx1, width: 14
  input :fac_rng_rd_ecc_4f
  input :fac_rng_rd_or_wr_3f
  input :asi_clken
  output :fgd_gsr_asr_mask_fx4_b31
  input :fpc_gsr0_mask_sel_fx3, width: 2
  input :fpc_gsr1_mask_sel_fx3, width: 2
  input :fpc_gsr2_mask_sel_fx3, width: 2
  input :fpc_gsr3_mask_sel_fx3, width: 2
  input :fpc_gsr4_mask_sel_fx3, width: 2
  input :fpc_gsr5_mask_sel_fx3, width: 2
  input :fpc_gsr6_mask_sel_fx3, width: 2
  input :fpc_gsr7_mask_sel_fx3, width: 2
  input :fpc_gsr_scale_fx4, width: 5
  input :fpc_gsr_align_fx4, width: 3
  input :fpc_gsr_asr_11bits_fx4, width: 11
  input :exu_fgu_gsr_m, width: 32
  input :l2clk
  input :scan_in
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :lb_scan_en_wmr
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_dectest
  input :tcu_muxtest
  input :tcu_scan_en
  output :scan_out
  output :wmr_scan_out
  input :in_rngl_cdbus, width: 64

  wire :stop
  wire :test
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :fx2_rs1_scanin
  wire :fx2_rs1_scanout
  wire :rs1_fx2, width: 64
  wire :fx2_rs2_scanin
  wire :fx2_rs2_scanout
  wire :rs2_fx2, width: 64
  wire :fx2_gsr_scanin
  wire :fx2_gsr_scanout
  wire :gsr_fx2, width: 32
  wire :fgx_pdist_fx3
  wire :fgx_popc_fx3
  wire :pdist_rs3_fx2, width: 12
  wire :popc_byte7a_cout_fx2
  wire :popc_byte7a_carry_fx2
  wire :popc_byte7a_sum_fx2
  wire :popc_byte7b_cout_fx2
  wire :popc_byte7b_carry_fx2
  wire :popc_byte7b_sum_fx2
  wire :popc_byte7c_cout_fx2
  wire :popc_byte7c_carry_fx2
  wire :popc_byte7c_sum_fx2
  wire :popc_byte7_sum_fx2, width: 4
  wire :popc_b7_unused
  wire :popc_byte6a_cout_fx2
  wire :popc_byte6a_carry_fx2
  wire :popc_byte6a_sum_fx2
  wire :popc_byte6b_cout_fx2
  wire :popc_byte6b_carry_fx2
  wire :popc_byte6b_sum_fx2
  wire :popc_byte6c_cout_fx2
  wire :popc_byte6c_carry_fx2
  wire :popc_byte6c_sum_fx2
  wire :popc_byte6_sum_fx2, width: 4
  wire :popc_b6_unused
  wire :popc_byte5a_cout_fx2
  wire :popc_byte5a_carry_fx2
  wire :popc_byte5a_sum_fx2
  wire :popc_byte5b_cout_fx2
  wire :popc_byte5b_carry_fx2
  wire :popc_byte5b_sum_fx2
  wire :popc_byte5c_cout_fx2
  wire :popc_byte5c_carry_fx2
  wire :popc_byte5c_sum_fx2
  wire :popc_byte5_sum_fx2, width: 4
  wire :popc_b5_unused
  wire :popc_byte4a_cout_fx2
  wire :popc_byte4a_carry_fx2
  wire :popc_byte4a_sum_fx2
  wire :popc_byte4b_cout_fx2
  wire :popc_byte4b_carry_fx2
  wire :popc_byte4b_sum_fx2
  wire :popc_byte4c_cout_fx2
  wire :popc_byte4c_carry_fx2
  wire :popc_byte4c_sum_fx2
  wire :popc_byte4_sum_fx2, width: 4
  wire :popc_b4_unused
  wire :popc_byte3a_cout_fx2
  wire :popc_byte3a_carry_fx2
  wire :popc_byte3a_sum_fx2
  wire :popc_byte3b_cout_fx2
  wire :popc_byte3b_carry_fx2
  wire :popc_byte3b_sum_fx2
  wire :popc_byte3c_cout_fx2
  wire :popc_byte3c_carry_fx2
  wire :popc_byte3c_sum_fx2
  wire :popc_byte3_sum_fx2, width: 4
  wire :popc_b3_unused
  wire :popc_byte2a_cout_fx2
  wire :popc_byte2a_carry_fx2
  wire :popc_byte2a_sum_fx2
  wire :popc_byte2b_cout_fx2
  wire :popc_byte2b_carry_fx2
  wire :popc_byte2b_sum_fx2
  wire :popc_byte2c_cout_fx2
  wire :popc_byte2c_carry_fx2
  wire :popc_byte2c_sum_fx2
  wire :popc_byte2_sum_fx2, width: 4
  wire :popc_b2_unused
  wire :popc_byte1a_cout_fx2
  wire :popc_byte1a_carry_fx2
  wire :popc_byte1a_sum_fx2
  wire :popc_byte1b_cout_fx2
  wire :popc_byte1b_carry_fx2
  wire :popc_byte1b_sum_fx2
  wire :popc_byte1c_cout_fx2
  wire :popc_byte1c_carry_fx2
  wire :popc_byte1c_sum_fx2
  wire :popc_byte1_sum_fx2, width: 4
  wire :popc_b1_unused
  wire :popc_byte0a_cout_fx2
  wire :popc_byte0a_carry_fx2
  wire :popc_byte0a_sum_fx2
  wire :popc_byte0b_cout_fx2
  wire :popc_byte0b_carry_fx2
  wire :popc_byte0b_sum_fx2
  wire :popc_byte0c_cout_fx2
  wire :popc_byte0c_carry_fx2
  wire :popc_byte0c_sum_fx2
  wire :popc_byte0_sum_fx2, width: 4
  wire :popc_b0_unused
  wire :fx3_rs1_scanin
  wire :fx3_rs1_scanout
  wire :rs1_fx3, width: 64
  wire :rs10_fx3, width: 64
  wire :fx3_rs2_scanin
  wire :fx3_rs2_scanout
  wire :rs2_fx3, width: 64
  wire :rs20_fx3, width: 64
  wire :fx3_gsr_mask_scanin
  wire :fx3_gsr_mask_scanout
  wire :gsr_mask_fx3, width: 32
  wire :fx3_popc_scanin
  wire :fx3_popc_scanout
  wire :popc_byte0_sum_fx3, width: 4
  wire :popc_byte1_sum_fx3, width: 4
  wire :popc_byte2_sum_fx3, width: 4
  wire :popc_byte3_sum_fx3, width: 4
  wire :popc_byte4_sum_fx3, width: 4
  wire :popc_byte5_sum_fx3, width: 4
  wire :popc_byte6_sum_fx3, width: 4
  wire :popc_byte7_sum_fx3, width: 4
  wire :fx3_ctl_scanin
  wire :fx3_ctl_scanout
  wire :fgx_pdist_fx2
  wire :fgx_pack_sel_fx3
  wire :fgx_abs_fx3
  wire :fgx_neg_fx3
  wire :fgx_logical_fx3
  wire :fgx_expand_fx3
  wire :fgx_merge_fx3
  wire :fgx_align_fx3
  wire :fgx_shuffle_fx3
  wire :fgx_pack16_fx3
  wire :fgx_pack32_fx3
  wire :fgx_packfix_fx3
  wire :opf_fx3, width: 4
  wire :fgx_pdist_fx4
  wire :fgx_popc_fx4
  wire :fgx_pack_sel_fx4
  wire :pdist_rs3_fx3, width: 12
  wire :rs101_fx3, width: 64
  wire :rs201_fx3, width: 64
  wire :rs201_fx3_, width: 64
  wire :rs101_fx3_, width: 64
  wire :opf1_fx3, width: 4
  wire :opf0_fx3, width: 4
  wire :logical_int0_fx3, width: 64
  wire :logical_int1_fx3, width: 64
  wire :logical_int2_fx3, width: 64
  wire :logical_int3_fx3, width: 64
  wire :logical_result_fx3, width: 64
  wire :gsr_mask0_fx4, width: 32
  wire :rs1_shuf_fx3, width: 64
  wire :rs2_shuf_fx3, width: 64
  wire :shuf_result_fx3, width: 64
  wire :align_result_fx3, width: 64
  wire :rs2_sign63_neg_fx3
  wire :rs2_sign63_res_fx3
  wire :fx4_simp_scanin
  wire :fx4_simp_scanout
  wire :simp_result_fx4, width: 64
  wire :fgx_pack16_fx3_
  wire :sh16_sel_fx3
  wire :shift16_fx3, width: 64
  wire :gate16_fx3, width: 24
  wire :shift04_fx3, width: 64
  wire :gate04_fx3, width: 6
  wire :shift01_fx3, width: 57
  wire :pack_01_d2_unused, width: 7
  wire :pack_01_d0_unused, width: 7
  wire :pack_sign63_fx3
  wire :clip16_c3_fx3, width: 16
  wire :clip04_c3_fx3, width: 28
  wire :clip01_c3_fx3, width: 31
  wire :clip04_c2_fx3, width: 12
  wire :clip01_c2_fx3, width: 15
  wire :pack_sign31_fx3
  wire :clip16_c1_fx3, width: 16
  wire :clip04_c1_fx3, width: 28
  wire :clip01_c1_fx3, width: 31
  wire :clip04_c0_fx3, width: 12
  wire :clip01_c0_fx3, width: 15
  wire :pdist_amb_fx3, width: 64
  wire :pdist_amb_cout0_fx3
  wire :pdist_amb_cout1_fx3
  wire :pdist_amb_cout2_fx3
  wire :pdist_amb_cout3_fx3
  wire :pdist_amb_cout4_fx3
  wire :pdist_amb_cout5_fx3
  wire :pdist_amb_cout6_fx3
  wire :pdist_amb_cout7_fx3
  wire :pdist_bma_fx3, width: 64
  wire :pdist_bma0_unused
  wire :pdist_bma1_unused
  wire :pdist_bma2_unused
  wire :pdist_bma3_unused
  wire :pdist_bma4_unused
  wire :pdist_bma5_unused
  wire :pdist_bma6_unused
  wire :pdist_bma7_unused
  wire :pdist_mux_fx3, width: 64
  wire :pdist_42csa_cout0_fx3
  wire :pdist_42csa_carry0_fx3, width: 8
  wire :pdist_42csa_sum0_fx3, width: 8
  wire :pdist_42csa_cout1_fx3
  wire :pdist_42csa_carry1_fx3, width: 8
  wire :pdist_42csa_sum1_fx3, width: 8
  wire :fx4_rs1_scanin
  wire :fx4_rs1_scanout
  wire :rs1_fx4, width: 56
  wire :fx4_shift_scanin
  wire :fx4_shift_scanout
  wire :shift01_fx4, width: 57
  wire :fx4_clipa_scanin
  wire :fx4_clipa_scanout
  wire :clip01_c3_fx4, width: 31
  wire :clip01_c1_fx4, width: 31
  wire :fx4_clipb_scanin
  wire :fx4_clipb_scanout
  wire :rs2_fx4_b63
  wire :rs2_fx4_b47
  wire :clip01_c2_fx4, width: 15
  wire :clip01_c0_fx4, width: 15
  wire :rs2_fx4_b31
  wire :rs2_fx4_b15
  wire :fgx_packfix_fx4
  wire :fgx_pack32_fx4
  wire :fgx_pack16_fx4
  wire :fx4_pdist_scanin
  wire :fx4_pdist_scanout
  wire :pdist_42csa_data_fx4, width: 34
  wire :fx4_gsrtid_scanin
  wire :fx4_gsrtid_scanout
  wire :gsr_asr_tid_fx3, width: 3
  wire :tid_fx3, width: 3
  wire :fx4_gsr0mask_wmr_scanin
  wire :fx4_gsr0mask_wmr_scanout
  wire :in_rngl_cdbus_3f, width: 64
  wire :gsr0_mask_fx4, width: 32
  wire :fx4_gsr1mask_wmr_scanin
  wire :fx4_gsr1mask_wmr_scanout
  wire :gsr1_mask_fx4, width: 32
  wire :fx4_gsr2mask_wmr_scanin
  wire :fx4_gsr2mask_wmr_scanout
  wire :gsr2_mask_fx4, width: 32
  wire :fx4_gsr3mask_wmr_scanin
  wire :fx4_gsr3mask_wmr_scanout
  wire :gsr3_mask_fx4, width: 32
  wire :fx4_gsr4mask_wmr_scanin
  wire :fx4_gsr4mask_wmr_scanout
  wire :gsr4_mask_fx4, width: 32
  wire :fx4_gsr5mask_wmr_scanin
  wire :fx4_gsr5mask_wmr_scanout
  wire :gsr5_mask_fx4, width: 32
  wire :fx4_gsr6mask_wmr_scanin
  wire :fx4_gsr6mask_wmr_scanout
  wire :gsr6_mask_fx4, width: 32
  wire :fx4_gsr7mask_wmr_scanin
  wire :fx4_gsr7mask_wmr_scanout
  wire :gsr7_mask_fx4, width: 32
  wire :gsr_mask_fx4, width: 32
  wire :tcu_muxtest_a_rep0
  wire :gsr_asr_mask_fx4, width: 31
  wire :pack_b01_gt255_fx4_
  wire :pack_b01_lt32768_fx4_
  wire :pack_b23_gt255_fx4_
  wire :pack_b45_gt255_fx4_
  wire :pack_b45_lt32768_fx4_
  wire :pack_b67_gt255_fx4_
  wire :pack_b01_gt255_fx4
  wire :pack_b01_lt32768_fx4
  wire :pack_b23_gt255_fx4
  wire :pack_b45_gt255_fx4
  wire :pack_b45_lt32768_fx4
  wire :pack_b67_gt255_fx4
  wire :rs2_fx4_b63_
  wire :rs2_fx4_b31_
  wire :packfix_hi_lt32768_fx4
  wire :packfix_lo_lt32768_fx4
  wire :packfix_hi_gt32767_fx4
  wire :packfix_lo_gt32767_fx4
  wire :pack_b3_sign_fx4
  wire :pack_b3_gt255_fx4
  wire :pack_result_fx4, width: 32
  wire :pack_result_fx4_b7_0, width: 8
  wire :pdist_42csa_cout2_fx4
  wire :pdist_42csa_carry2_fx4, width: 9
  wire :pdist_42csa_sum2_fx4, width: 9
  wire :pdist_32csa_carry_fx4, width: 10
  wire :pdist_32csa_sum_fx4, width: 10
  wire :q_pdist_rs3_fx3_b11
  wire :pdist_sum_fx4, width: 64
  wire :pdist_cout_fx4
  wire :pdist_inc_unused, width: 13
  wire :fx5_res_scanin
  wire :fx5_res_scanout
  wire :in_rng1_1f_scanin
  wire :in_rng1_1f_scanout
  wire :in_rngl_cdbus_1f, width: 64
  wire :in_rng0_1f_scanin
  wire :in_rng0_1f_scanout
  wire :in_rng1_2f_scanin
  wire :in_rng1_2f_scanout
  wire :in_rngl_cdbus_2f, width: 64
  wire :in_rng0_2f_scanin
  wire :in_rng0_2f_scanout
  wire :in_rng1_3f_scanin
  wire :in_rng1_3f_scanout
  wire :in_rng0_3f_scanin
  wire :in_rng0_3f_scanout
  wire :tcu_muxtest_b_rep0
  wire :tcu_muxtest_c_rep0
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :fx2_rs1_dout, width: 64
  wire :fx2_rs2_dout, width: 64
  wire :fx2_gsr_dout, width: 32
  wire :pdist_rs3_din0, width: 12
  wire :pdist_rs3_din1, width: 12
  wire :pdist_rs3_dout, width: 12
  wire :popc_b7a_i0
  wire :popc_b7a_i1
  wire :popc_b7a_i2
  wire :popc_b7a_i3
  wire :popc_b7a_cin
  wire :popc_b7b_i0
  wire :popc_b7b_i1
  wire :popc_b7b_i2
  wire :popc_b7b_i3
  wire :popc_b7b_cin
  wire :popc_b7c_cin
  wire :popc_b7_cin
  wire :popc_b7_din0, width: 4
  wire :popc_b7_din1, width: 4
  wire :popc_b7_dout, width: 4
  wire :popc_b6a_i0
  wire :popc_b6a_i1
  wire :popc_b6a_i2
  wire :popc_b6a_i3
  wire :popc_b6a_cin
  wire :popc_b6b_i0
  wire :popc_b6b_i1
  wire :popc_b6b_i2
  wire :popc_b6b_i3
  wire :popc_b6b_cin
  wire :popc_b6c_cin
  wire :popc_b6_cin
  wire :popc_b6_din0, width: 4
  wire :popc_b6_din1, width: 4
  wire :popc_b6_dout, width: 4
  wire :popc_b5a_i0
  wire :popc_b5a_i1
  wire :popc_b5a_i2
  wire :popc_b5a_i3
  wire :popc_b5a_cin
  wire :popc_b5b_i0
  wire :popc_b5b_i1
  wire :popc_b5b_i2
  wire :popc_b5b_i3
  wire :popc_b5b_cin
  wire :popc_b5c_cin
  wire :popc_b5_cin
  wire :popc_b5_din0, width: 4
  wire :popc_b5_din1, width: 4
  wire :popc_b5_dout, width: 4
  wire :popc_b4a_i0
  wire :popc_b4a_i1
  wire :popc_b4a_i2
  wire :popc_b4a_i3
  wire :popc_b4a_cin
  wire :popc_b4b_i0
  wire :popc_b4b_i1
  wire :popc_b4b_i2
  wire :popc_b4b_i3
  wire :popc_b4b_cin
  wire :popc_b4c_cin
  wire :popc_b4_cin
  wire :popc_b4_din0, width: 4
  wire :popc_b4_din1, width: 4
  wire :popc_b4_dout, width: 4
  wire :popc_b3a_i0
  wire :popc_b3a_i1
  wire :popc_b3a_i2
  wire :popc_b3a_i3
  wire :popc_b3a_cin
  wire :popc_b3b_i0
  wire :popc_b3b_i1
  wire :popc_b3b_i2
  wire :popc_b3b_i3
  wire :popc_b3b_cin
  wire :popc_b3c_cin
  wire :popc_b3_cin
  wire :popc_b3_din0, width: 4
  wire :popc_b3_din1, width: 4
  wire :popc_b3_dout, width: 4
  wire :popc_b2a_i0
  wire :popc_b2a_i1
  wire :popc_b2a_i2
  wire :popc_b2a_i3
  wire :popc_b2a_cin
  wire :popc_b2b_i0
  wire :popc_b2b_i1
  wire :popc_b2b_i2
  wire :popc_b2b_i3
  wire :popc_b2b_cin
  wire :popc_b2c_cin
  wire :popc_b2_cin
  wire :popc_b2_din0, width: 4
  wire :popc_b2_din1, width: 4
  wire :popc_b2_dout, width: 4
  wire :popc_b1a_i0
  wire :popc_b1a_i1
  wire :popc_b1a_i2
  wire :popc_b1a_i3
  wire :popc_b1a_cin
  wire :popc_b1b_i0
  wire :popc_b1b_i1
  wire :popc_b1b_i2
  wire :popc_b1b_i3
  wire :popc_b1b_cin
  wire :popc_b1c_cin
  wire :popc_b1_cin
  wire :popc_b1_din0, width: 4
  wire :popc_b1_din1, width: 4
  wire :popc_b1_dout, width: 4
  wire :popc_b0a_i0
  wire :popc_b0a_i1
  wire :popc_b0a_i2
  wire :popc_b0a_i3
  wire :popc_b0a_cin
  wire :popc_b0b_i0
  wire :popc_b0b_i1
  wire :popc_b0b_i2
  wire :popc_b0b_i3
  wire :popc_b0b_cin
  wire :popc_b0c_cin
  wire :popc_b0_cin
  wire :popc_b0_din0, width: 4
  wire :popc_b0_din1, width: 4
  wire :popc_b0_dout, width: 4
  wire :fx3_rs1_dout, width: 64
  wire :buf_rs1_dout, width: 64
  wire :fx3_rs2_dout, width: 64
  wire :buf_rs2_dout, width: 64
  wire :fx3_gsr_mask_dout, width: 32
  wire :fx3_popc_din, width: 32
  wire :fx3_popc_dout, width: 32
  wire :fx3_ctl_din, width: 33
  wire :fx3_ctl_dout, width: 33
  wire :buf_rs101_dout, width: 64
  wire :buf_rs201_dout, width: 64
  wire :inv_rs2_dout, width: 64
  wire :inv_rs1_dout, width: 64
  wire :buf_opf_din, width: 8
  wire :buf_opf_dout, width: 8
  wire :log_00_din2, width: 64
  wire :log_00_dout, width: 64
  wire :log_01_din2, width: 64
  wire :log_01_dout, width: 64
  wire :log_02_din2, width: 64
  wire :log_02_dout, width: 64
  wire :log_03_din2, width: 64
  wire :log_03_dout, width: 64
  wire :log_04_dout, width: 64
  wire :shuf1_b0_din0, width: 8
  wire :shuf1_b0_din1, width: 8
  wire :shuf1_b0_din2, width: 8
  wire :shuf1_b0_din3, width: 8
  wire :shuf1_b0_din4, width: 8
  wire :shuf1_b0_din5, width: 8
  wire :shuf1_b0_din6, width: 8
  wire :shuf1_b0_din7, width: 8
  wire :shuf1_b0_sel, width: 3
  wire :shuf1_b0_dout, width: 8
  wire :shuf1_b1_din0, width: 8
  wire :shuf1_b1_din1, width: 8
  wire :shuf1_b1_din2, width: 8
  wire :shuf1_b1_din3, width: 8
  wire :shuf1_b1_din4, width: 8
  wire :shuf1_b1_din5, width: 8
  wire :shuf1_b1_din6, width: 8
  wire :shuf1_b1_din7, width: 8
  wire :shuf1_b1_sel, width: 3
  wire :shuf1_b1_dout, width: 8
  wire :shuf1_b2_din0, width: 8
  wire :shuf1_b2_din1, width: 8
  wire :shuf1_b2_din2, width: 8
  wire :shuf1_b2_din3, width: 8
  wire :shuf1_b2_din4, width: 8
  wire :shuf1_b2_din5, width: 8
  wire :shuf1_b2_din6, width: 8
  wire :shuf1_b2_din7, width: 8
  wire :shuf1_b2_sel, width: 3
  wire :shuf1_b2_dout, width: 8
  wire :shuf1_b3_din0, width: 8
  wire :shuf1_b3_din1, width: 8
  wire :shuf1_b3_din2, width: 8
  wire :shuf1_b3_din3, width: 8
  wire :shuf1_b3_din4, width: 8
  wire :shuf1_b3_din5, width: 8
  wire :shuf1_b3_din6, width: 8
  wire :shuf1_b3_din7, width: 8
  wire :shuf1_b3_sel, width: 3
  wire :shuf1_b3_dout, width: 8
  wire :shuf1_b4_din0, width: 8
  wire :shuf1_b4_din1, width: 8
  wire :shuf1_b4_din2, width: 8
  wire :shuf1_b4_din3, width: 8
  wire :shuf1_b4_din4, width: 8
  wire :shuf1_b4_din5, width: 8
  wire :shuf1_b4_din6, width: 8
  wire :shuf1_b4_din7, width: 8
  wire :shuf1_b4_sel, width: 3
  wire :shuf1_b4_dout, width: 8
  wire :shuf1_b5_din0, width: 8
  wire :shuf1_b5_din1, width: 8
  wire :shuf1_b5_din2, width: 8
  wire :shuf1_b5_din3, width: 8
  wire :shuf1_b5_din4, width: 8
  wire :shuf1_b5_din5, width: 8
  wire :shuf1_b5_din6, width: 8
  wire :shuf1_b5_din7, width: 8
  wire :shuf1_b5_sel, width: 3
  wire :shuf1_b5_dout, width: 8
  wire :shuf1_b6_din0, width: 8
  wire :shuf1_b6_din1, width: 8
  wire :shuf1_b6_din2, width: 8
  wire :shuf1_b6_din3, width: 8
  wire :shuf1_b6_din4, width: 8
  wire :shuf1_b6_din5, width: 8
  wire :shuf1_b6_din6, width: 8
  wire :shuf1_b6_din7, width: 8
  wire :shuf1_b6_sel, width: 3
  wire :shuf1_b6_dout, width: 8
  wire :shuf1_b7_din0, width: 8
  wire :shuf1_b7_din1, width: 8
  wire :shuf1_b7_din2, width: 8
  wire :shuf1_b7_din3, width: 8
  wire :shuf1_b7_din4, width: 8
  wire :shuf1_b7_din5, width: 8
  wire :shuf1_b7_din6, width: 8
  wire :shuf1_b7_din7, width: 8
  wire :shuf1_b7_sel, width: 3
  wire :shuf1_b7_dout, width: 8
  wire :shuf2_b0_din0, width: 8
  wire :shuf2_b0_din1, width: 8
  wire :shuf2_b0_din2, width: 8
  wire :shuf2_b0_din3, width: 8
  wire :shuf2_b0_din4, width: 8
  wire :shuf2_b0_din5, width: 8
  wire :shuf2_b0_din6, width: 8
  wire :shuf2_b0_din7, width: 8
  wire :shuf2_b0_sel, width: 3
  wire :shuf2_b0_dout, width: 8
  wire :shuf2_b1_din0, width: 8
  wire :shuf2_b1_din1, width: 8
  wire :shuf2_b1_din2, width: 8
  wire :shuf2_b1_din3, width: 8
  wire :shuf2_b1_din4, width: 8
  wire :shuf2_b1_din5, width: 8
  wire :shuf2_b1_din6, width: 8
  wire :shuf2_b1_din7, width: 8
  wire :shuf2_b1_sel, width: 3
  wire :shuf2_b1_dout, width: 8
  wire :shuf2_b2_din0, width: 8
  wire :shuf2_b2_din1, width: 8
  wire :shuf2_b2_din2, width: 8
  wire :shuf2_b2_din3, width: 8
  wire :shuf2_b2_din4, width: 8
  wire :shuf2_b2_din5, width: 8
  wire :shuf2_b2_din6, width: 8
  wire :shuf2_b2_din7, width: 8
  wire :shuf2_b2_sel, width: 3
  wire :shuf2_b2_dout, width: 8
  wire :shuf2_b3_din0, width: 8
  wire :shuf2_b3_din1, width: 8
  wire :shuf2_b3_din2, width: 8
  wire :shuf2_b3_din3, width: 8
  wire :shuf2_b3_din4, width: 8
  wire :shuf2_b3_din5, width: 8
  wire :shuf2_b3_din6, width: 8
  wire :shuf2_b3_din7, width: 8
  wire :shuf2_b3_sel, width: 3
  wire :shuf2_b3_dout, width: 8
  wire :shuf2_b4_din0, width: 8
  wire :shuf2_b4_din1, width: 8
  wire :shuf2_b4_din2, width: 8
  wire :shuf2_b4_din3, width: 8
  wire :shuf2_b4_din4, width: 8
  wire :shuf2_b4_din5, width: 8
  wire :shuf2_b4_din6, width: 8
  wire :shuf2_b4_din7, width: 8
  wire :shuf2_b4_sel, width: 3
  wire :shuf2_b4_dout, width: 8
  wire :shuf2_b5_din0, width: 8
  wire :shuf2_b5_din1, width: 8
  wire :shuf2_b5_din2, width: 8
  wire :shuf2_b5_din3, width: 8
  wire :shuf2_b5_din4, width: 8
  wire :shuf2_b5_din5, width: 8
  wire :shuf2_b5_din6, width: 8
  wire :shuf2_b5_din7, width: 8
  wire :shuf2_b5_sel, width: 3
  wire :shuf2_b5_dout, width: 8
  wire :shuf2_b6_din0, width: 8
  wire :shuf2_b6_din1, width: 8
  wire :shuf2_b6_din2, width: 8
  wire :shuf2_b6_din3, width: 8
  wire :shuf2_b6_din4, width: 8
  wire :shuf2_b6_din5, width: 8
  wire :shuf2_b6_din6, width: 8
  wire :shuf2_b6_din7, width: 8
  wire :shuf2_b6_sel, width: 3
  wire :shuf2_b6_dout, width: 8
  wire :shuf2_b7_din0, width: 8
  wire :shuf2_b7_din1, width: 8
  wire :shuf2_b7_din2, width: 8
  wire :shuf2_b7_din3, width: 8
  wire :shuf2_b7_din4, width: 8
  wire :shuf2_b7_din5, width: 8
  wire :shuf2_b7_din6, width: 8
  wire :shuf2_b7_din7, width: 8
  wire :shuf2_b7_sel, width: 3
  wire :shuf2_b7_dout, width: 8
  wire :bres_b0_din0, width: 8
  wire :bres_b0_din1, width: 8
  wire :bres_b0_sel0
  wire :bres_b0_dout, width: 8
  wire :bres_b1_din0, width: 8
  wire :bres_b1_din1, width: 8
  wire :bres_b1_sel0
  wire :bres_b1_dout, width: 8
  wire :bres_b2_din0, width: 8
  wire :bres_b2_din1, width: 8
  wire :bres_b2_sel0
  wire :bres_b2_dout, width: 8
  wire :bres_b3_din0, width: 8
  wire :bres_b3_din1, width: 8
  wire :bres_b3_sel0
  wire :bres_b3_dout, width: 8
  wire :bres_b4_din0, width: 8
  wire :bres_b4_din1, width: 8
  wire :bres_b4_sel0
  wire :bres_b4_dout, width: 8
  wire :bres_b5_din0, width: 8
  wire :bres_b5_din1, width: 8
  wire :bres_b5_sel0
  wire :bres_b5_dout, width: 8
  wire :bres_b6_din0, width: 8
  wire :bres_b6_din1, width: 8
  wire :bres_b6_sel0
  wire :bres_b6_dout, width: 8
  wire :bres_b7_din0, width: 8
  wire :bres_b7_din1, width: 8
  wire :bres_b7_sel0
  wire :bres_b7_dout, width: 8
  wire :align_din1, width: 64
  wire :align_din2, width: 64
  wire :align_din3, width: 64
  wire :align_din4, width: 64
  wire :align_din5, width: 64
  wire :align_din6, width: 64
  wire :align_din7, width: 64
  wire :align_dout, width: 64
  wire :sign63a_din1
  wire :fx4_simp_din1, width: 64
  wire :fx4_simp_din2, width: 64
  wire :fx4_simp_din5, width: 64
  wire :fx4_simp_dout, width: 64
  wire :gsr4_din0
  wire :pack_16_d3d2_din0, width: 32
  wire :pack_16_d3d2_din1, width: 32
  wire :pack_16_d3d2_dout, width: 32
  wire :gate16d3_din0, width: 12
  wire :gate16d3_din1, width: 12
  wire :gate16d3_dout, width: 12
  wire :pack_04_d3_din0, width: 16
  wire :pack_04_d3_din1, width: 16
  wire :pack_04_d3_din2, width: 16
  wire :pack_04_d3_din3, width: 16
  wire :pack_04_d3_sel, width: 2
  wire :pack_04_d3_dout, width: 16
  wire :gate04d3_din0, width: 3
  wire :gate04d3_din1, width: 3
  wire :gate04d3_dout, width: 3
  wire :pack_01_d3_din0, width: 16
  wire :pack_01_d3_din1, width: 16
  wire :pack_01_d3_din2, width: 16
  wire :pack_01_d3_din3, width: 16
  wire :pack_01_d3_sel, width: 2
  wire :pack_01_d3_dout, width: 16
  wire :pack_04_d2_din0, width: 16
  wire :pack_04_d2_din1, width: 16
  wire :pack_04_d2_din2, width: 16
  wire :pack_04_d2_din3, width: 16
  wire :pack_04_d2_sel, width: 2
  wire :pack_04_d2_dout, width: 16
  wire :pack_01_d2_din0, width: 16
  wire :pack_01_d2_din1, width: 16
  wire :pack_01_d2_din2, width: 16
  wire :pack_01_d2_din3, width: 16
  wire :pack_01_d2_sel, width: 2
  wire :pack_01_d2_dout, width: 16
  wire :pack_16_d1d0_din0, width: 32
  wire :pack_16_d1d0_din1, width: 32
  wire :pack_16_d1d0_dout, width: 32
  wire :gate16d1_din0, width: 12
  wire :gate16d1_din1, width: 12
  wire :gate16d1_dout, width: 12
  wire :pack_04_d1_din0, width: 16
  wire :pack_04_d1_din1, width: 16
  wire :pack_04_d1_din2, width: 16
  wire :pack_04_d1_din3, width: 16
  wire :pack_04_d1_sel, width: 2
  wire :pack_04_d1_dout, width: 16
  wire :gate04d1_din0, width: 3
  wire :gate04d1_din1, width: 3
  wire :gate04d1_dout, width: 3
  wire :pack_01_d1_din0, width: 16
  wire :pack_01_d1_din1, width: 16
  wire :pack_01_d1_din2, width: 16
  wire :pack_01_d1_din3, width: 16
  wire :pack_01_d1_sel, width: 2
  wire :pack_01_d1_dout, width: 16
  wire :pack_04_d0_din0, width: 16
  wire :pack_04_d0_din1, width: 16
  wire :pack_04_d0_din2, width: 16
  wire :pack_04_d0_din3, width: 16
  wire :pack_04_d0_sel, width: 2
  wire :pack_04_d0_dout, width: 16
  wire :pack_01_d0_din0, width: 16
  wire :pack_01_d0_din1, width: 16
  wire :pack_01_d0_din2, width: 16
  wire :pack_01_d0_din3, width: 16
  wire :pack_01_d0_sel, width: 2
  wire :pack_01_d0_dout, width: 16
  wire :packsign63_din0
  wire :pack_16_c3c2_din0, width: 16
  wire :pack_16_c3c2_din1, width: 16
  wire :pack_16_c3c2_dout, width: 16
  wire :pack_04_c3_din0, width: 28
  wire :pack_04_c3_din1, width: 28
  wire :pack_04_c3_din2, width: 28
  wire :pack_04_c3_din3, width: 28
  wire :pack_04_c3_sel, width: 2
  wire :pack_04_c3_dout, width: 28
  wire :pack_01_c3_din0, width: 31
  wire :pack_01_c3_din1, width: 31
  wire :pack_01_c3_din2, width: 31
  wire :pack_01_c3_din3, width: 31
  wire :pack_01_c3_sel, width: 2
  wire :pack_01_c3_dout, width: 31
  wire :pack_04_c2_din0, width: 12
  wire :pack_04_c2_din1, width: 12
  wire :pack_04_c2_din2, width: 12
  wire :pack_04_c2_din3, width: 12
  wire :pack_04_c2_sel, width: 2
  wire :pack_04_c2_dout, width: 12
  wire :pack_01_c2_din0, width: 15
  wire :pack_01_c2_din1, width: 15
  wire :pack_01_c2_din2, width: 15
  wire :pack_01_c2_din3, width: 15
  wire :pack_01_c2_sel, width: 2
  wire :pack_01_c2_dout, width: 15
  wire :packsign31_din0
  wire :pack_16_c1c0_din0, width: 16
  wire :pack_16_c1c0_din1, width: 16
  wire :pack_16_c1c0_dout, width: 16
  wire :pack_04_c1_din0, width: 28
  wire :pack_04_c1_din1, width: 28
  wire :pack_04_c1_din2, width: 28
  wire :pack_04_c1_din3, width: 28
  wire :pack_04_c1_sel, width: 2
  wire :pack_04_c1_dout, width: 28
  wire :pack_01_c1_din0, width: 31
  wire :pack_01_c1_din1, width: 31
  wire :pack_01_c1_din2, width: 31
  wire :pack_01_c1_din3, width: 31
  wire :pack_01_c1_sel, width: 2
  wire :pack_01_c1_dout, width: 31
  wire :pack_04_c0_din0, width: 12
  wire :pack_04_c0_din1, width: 12
  wire :pack_04_c0_din2, width: 12
  wire :pack_04_c0_din3, width: 12
  wire :pack_04_c0_sel, width: 2
  wire :pack_04_c0_dout, width: 12
  wire :pack_01_c0_din0, width: 15
  wire :pack_01_c0_din1, width: 15
  wire :pack_01_c0_din2, width: 15
  wire :pack_01_c0_din3, width: 15
  wire :pack_01_c0_sel, width: 2
  wire :pack_01_c0_dout, width: 15
  wire :pdist_amb0_cin
  wire :pdist_amb0_din0, width: 8
  wire :pdist_amb0_din1, width: 8
  wire :pdist_amb0_dout, width: 8
  wire :pdist_amb1_cin
  wire :pdist_amb1_din0, width: 8
  wire :pdist_amb1_din1, width: 8
  wire :pdist_amb1_dout, width: 8
  wire :pdist_amb2_cin
  wire :pdist_amb2_din0, width: 8
  wire :pdist_amb2_din1, width: 8
  wire :pdist_amb2_dout, width: 8
  wire :pdist_amb3_cin
  wire :pdist_amb3_din0, width: 8
  wire :pdist_amb3_din1, width: 8
  wire :pdist_amb3_dout, width: 8
  wire :pdist_amb4_cin
  wire :pdist_amb4_din0, width: 8
  wire :pdist_amb4_din1, width: 8
  wire :pdist_amb4_dout, width: 8
  wire :pdist_amb5_cin
  wire :pdist_amb5_din0, width: 8
  wire :pdist_amb5_din1, width: 8
  wire :pdist_amb5_dout, width: 8
  wire :pdist_amb6_cin
  wire :pdist_amb6_din0, width: 8
  wire :pdist_amb6_din1, width: 8
  wire :pdist_amb6_dout, width: 8
  wire :pdist_amb7_cin
  wire :pdist_amb7_din0, width: 8
  wire :pdist_amb7_din1, width: 8
  wire :pdist_amb7_dout, width: 8
  wire :pdist_bma0_cin
  wire :pdist_bma0_din0, width: 8
  wire :pdist_bma0_din1, width: 8
  wire :pdist_bma0_dout, width: 8
  wire :pdist_bma1_cin
  wire :pdist_bma1_din0, width: 8
  wire :pdist_bma1_din1, width: 8
  wire :pdist_bma1_dout, width: 8
  wire :pdist_bma2_cin
  wire :pdist_bma2_din0, width: 8
  wire :pdist_bma2_din1, width: 8
  wire :pdist_bma2_dout, width: 8
  wire :pdist_bma3_cin
  wire :pdist_bma3_din0, width: 8
  wire :pdist_bma3_din1, width: 8
  wire :pdist_bma3_dout, width: 8
  wire :pdist_bma4_cin
  wire :pdist_bma4_din0, width: 8
  wire :pdist_bma4_din1, width: 8
  wire :pdist_bma4_dout, width: 8
  wire :pdist_bma5_cin
  wire :pdist_bma5_din0, width: 8
  wire :pdist_bma5_din1, width: 8
  wire :pdist_bma5_dout, width: 8
  wire :pdist_bma6_cin
  wire :pdist_bma6_din0, width: 8
  wire :pdist_bma6_din1, width: 8
  wire :pdist_bma6_dout, width: 8
  wire :pdist_bma7_cin
  wire :pdist_bma7_din0, width: 8
  wire :pdist_bma7_din1, width: 8
  wire :pdist_bma7_dout, width: 8
  wire :pdist_mux0_din0, width: 8
  wire :pdist_mux0_din1, width: 8
  wire :pdist_mux0_din2, width: 8
  wire :pdist_mux0_dout, width: 8
  wire :pdist_mux1_din0, width: 8
  wire :pdist_mux1_din1, width: 8
  wire :pdist_mux1_din2, width: 8
  wire :pdist_mux1_dout, width: 8
  wire :pdist_mux2_din0, width: 8
  wire :pdist_mux2_din1, width: 8
  wire :pdist_mux2_din2, width: 8
  wire :pdist_mux2_dout, width: 8
  wire :pdist_mux3_din0, width: 8
  wire :pdist_mux3_din1, width: 8
  wire :pdist_mux3_din2, width: 8
  wire :pdist_mux3_dout, width: 8
  wire :pdist_mux4_din0, width: 8
  wire :pdist_mux4_din1, width: 8
  wire :pdist_mux4_din2, width: 8
  wire :pdist_mux4_dout, width: 8
  wire :pdist_mux5_din0, width: 8
  wire :pdist_mux5_din1, width: 8
  wire :pdist_mux5_din2, width: 8
  wire :pdist_mux5_dout, width: 8
  wire :pdist_mux6_din0, width: 8
  wire :pdist_mux6_din1, width: 8
  wire :pdist_mux6_din2, width: 8
  wire :pdist_mux6_dout, width: 8
  wire :pdist_mux7_din0, width: 8
  wire :pdist_mux7_din1, width: 8
  wire :pdist_mux7_din2, width: 8
  wire :pdist_mux7_dout, width: 8
  wire :pdist_42csa_0_i0, width: 8
  wire :pdist_42csa_0_i1, width: 8
  wire :pdist_42csa_0_i2, width: 8
  wire :pdist_42csa_0_i3, width: 8
  wire :pdist_42csa_0_cin
  wire :pdist_42csa_0_carry, width: 8
  wire :pdist_42csa_0_sum, width: 8
  wire :pdist_42csa_1_i0, width: 8
  wire :pdist_42csa_1_i1, width: 8
  wire :pdist_42csa_1_i2, width: 8
  wire :pdist_42csa_1_i3, width: 8
  wire :pdist_42csa_1_cin
  wire :pdist_42csa_1_carry, width: 8
  wire :pdist_42csa_1_sum, width: 8
  wire :fx4_rs1_din, width: 48
  wire :fx4_rs1_dout, width: 48
  wire :fx4_shift_din, width: 50
  wire :fx4_shift_dout, width: 50
  wire :fx4_clipa_din, width: 62
  wire :fx4_clipa_dout, width: 62
  wire :fx4_clipb_din, width: 37
  wire :fx4_clipb_dout, width: 37
  wire :fx4_pdist_din, width: 34
  wire :fx4_pdist_dout, width: 34
  wire :fx4_gsrtid_din, width: 6
  wire :fx4_gsrtid_dout, width: 6
  wire :fx4_gsr0mask_din1, width: 32
  wire :fx4_gsr0mask_sel0
  wire :fx4_gsr0mask_en
  wire :fx4_gsr0mask_dout, width: 32
  wire :fx4_gsr1mask_din1, width: 32
  wire :fx4_gsr1mask_sel0
  wire :fx4_gsr1mask_en
  wire :fx4_gsr1mask_dout, width: 32
  wire :fx4_gsr2mask_din1, width: 32
  wire :fx4_gsr2mask_sel0
  wire :fx4_gsr2mask_en
  wire :fx4_gsr2mask_dout, width: 32
  wire :fx4_gsr3mask_din1, width: 32
  wire :fx4_gsr3mask_sel0
  wire :fx4_gsr3mask_en
  wire :fx4_gsr3mask_dout, width: 32
  wire :fx4_gsr4mask_din1, width: 32
  wire :fx4_gsr4mask_sel0
  wire :fx4_gsr4mask_en
  wire :fx4_gsr4mask_dout, width: 32
  wire :fx4_gsr5mask_din1, width: 32
  wire :fx4_gsr5mask_sel0
  wire :fx4_gsr5mask_en
  wire :fx4_gsr5mask_dout, width: 32
  wire :fx4_gsr6mask_din1, width: 32
  wire :fx4_gsr6mask_sel0
  wire :fx4_gsr6mask_en
  wire :fx4_gsr6mask_dout, width: 32
  wire :fx4_gsr7mask_din1, width: 32
  wire :fx4_gsr7mask_sel0
  wire :fx4_gsr7mask_en
  wire :fx4_gsr7mask_dout, width: 32
  wire :mux_gsr_dout, width: 32
  wire :buf_gsr_dout, width: 32
  wire :mux_gsrasr_dout, width: 32
  wire :pack_cmp3_din, width: 32
  wire :packfix_cmp3_din0, width: 32
  wire :packfix_cmp3_din1, width: 32
  wire :pack_cmp2_din, width: 16
  wire :pack_cmp1_din, width: 32
  wire :packfix_cmp1_din0, width: 32
  wire :packfix_cmp1_din1, width: 32
  wire :pack_cmp0_din, width: 16
  wire :ipackcmp_din, width: 8
  wire :ipackcmp_dout, width: 8
  wire :packsela_din0, width: 2
  wire :packsela_din1, width: 2
  wire :packsela_din2, width: 2
  wire :packsela_dout, width: 2
  wire :packselb_din0, width: 2
  wire :packselb_din1, width: 2
  wire :packselb_din2, width: 2
  wire :packselb_dout, width: 2
  wire :packselc_din0, width: 2
  wire :packselc_din1, width: 2
  wire :packselc_dout, width: 2
  wire :pack_b0_din0, width: 8
  wire :pack_b0_din1, width: 8
  wire :pack_b0_din2, width: 8
  wire :pack_b0_din3, width: 8
  wire :pack_b0_din4, width: 8
  wire :pack_b0_din5, width: 8
  wire :pack_b0_din6, width: 8
  wire :pack_b0_dout, width: 8
  wire :pack_b1_din0, width: 8
  wire :pack_b1_din1, width: 8
  wire :pack_b1_din2, width: 8
  wire :pack_b1_din3, width: 8
  wire :pack_b1_din4, width: 8
  wire :pack_b1_din5, width: 8
  wire :pack_b1_din6, width: 8
  wire :pack_b1_dout, width: 8
  wire :pack_b2_din0, width: 8
  wire :pack_b2_din1, width: 8
  wire :pack_b2_din2, width: 8
  wire :pack_b2_din3, width: 8
  wire :pack_b2_din4, width: 8
  wire :pack_b2_din5, width: 8
  wire :pack_b2_din6, width: 8
  wire :pack_b2_dout, width: 8
  wire :pack_b3_din0, width: 8
  wire :pack_b3_din1, width: 8
  wire :pack_b3_din2, width: 8
  wire :pack_b3_din3, width: 8
  wire :pack_b3_din4, width: 8
  wire :pack_b3_din5, width: 8
  wire :pack_b3_din6, width: 8
  wire :pack_b3_dout, width: 8
  wire :pack_lo_din0, width: 8
  wire :pack_lo_din1, width: 8
  wire :pack_lo_din2, width: 8
  wire :pack_lo_dout, width: 8
  wire :pdist_42csa_2_i0, width: 9
  wire :pdist_42csa_2_i1, width: 9
  wire :pdist_42csa_2_i2, width: 9
  wire :pdist_42csa_2_i3, width: 9
  wire :pdist_42csa_2_cin
  wire :pdist_42csa_2_carry, width: 9
  wire :pdist_42csa_2_sum, width: 9
  wire :pdist_32csa_i0, width: 10
  wire :pdist_32csa_i1, width: 10
  wire :pdist_32csa_i2, width: 10
  wire :pdist_32csa_carry, width: 10
  wire :pdist_32csa_sum, width: 10
  wire :pdist_and_din0
  wire :pdist_cla_cin
  wire :pdist_cla_din0, width: 12
  wire :pdist_cla_din1, width: 12
  wire :pdist_cla_dout, width: 12
  wire :pdist_inc_din, width: 64
  wire :pdist_inc_cin
  wire :pdist_inc_dout, width: 64
  wire :pdist_inc_cout
  wire :fx5_res_din0, width: 64
  wire :fx5_res_din2, width: 64
  wire :fx5_res_din3, width: 64
  wire :fx5_res_dout, width: 64
  wire :in_rng1_1f_din, width: 32
  wire :in_rng1_1f_dout, width: 32
  wire :in_rng0_1f_din, width: 32
  wire :in_rng0_1f_dout, width: 32
  wire :in_rng1_2f_din, width: 32
  wire :in_rng1_2f_dout, width: 32
  wire :in_rng0_2f_din, width: 32
  wire :in_rng0_2f_dout, width: 32
  wire :in_rng1_3f_din, width: 32
  wire :in_rng1_3f_dout, width: 32
  wire :in_rng0_3f_din, width: 32
  wire :in_rng0_3f_dout, width: 32
  wire :mux_rng1_3f_din0, width: 31
  wire :mux_rng1_3f_din2, width: 31
  wire :mux_rng1_3f_din3, width: 31
  wire :mux_rng1_3f_din4, width: 31
  wire :mux_rng1_3f_dout, width: 31
  wire :mux_rng0_3f_din0, width: 32
  wire :mux_rng0_3f_din1, width: 32
  wire :mux_rng0_3f_din2, width: 32
  wire :mux_rng0_3f_din3, width: 32
  wire :mux_rng0_3f_dout, width: 32
  wire :shift01_fx3_8_0, width: 9
  wire :shift01_fx3_40_32, width: 9
  wire :rs1_fx4_23_0, width: 24
  wire :rs1_fx4_55_32, width: 24
  wire :shift01_fx4_24_0, width: 25
  wire :shift01_fx4_56_32, width: 25
  wire :pdist_sum_fx4_63_12, width: 52
  wire :pdist_inc_unused_11_0, width: 12

  instance :test_rep0, FguFgdDpBuffMacroDbuff32xRep1Width4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :fx2_rs1, FguFgdDpMsffMacroWidth64
  port :fad_rs1_fmt_fx1 => [:fx2_rs1, :din]
  port :l2clk => [:fx2_rs1, :clk]
  port :vis_clken => [:fx2_rs1, :en]
  port :se => [:fx2_rs1, :se]
  port :fx2_rs1_scanin => [:fx2_rs1, :scan_in]
  port :siclk => [:fx2_rs1, :siclk]
  port :soclk => [:fx2_rs1, :soclk]
  port :pce_ov => [:fx2_rs1, :pce_ov]
  port :stop => [:fx2_rs1, :stop]
  port [:fx2_rs1, :dout] => :fx2_rs1_dout
  port [:fx2_rs1, :scan_out] => :fx2_rs1_scanout

  instance :fx2_rs2, FguFgdDpMsffMacroWidth64
  port :fad_rs2_fmt_fx1 => [:fx2_rs2, :din]
  port :l2clk => [:fx2_rs2, :clk]
  port :vis_clken => [:fx2_rs2, :en]
  port :se => [:fx2_rs2, :se]
  port :fx2_rs2_scanin => [:fx2_rs2, :scan_in]
  port :siclk => [:fx2_rs2, :siclk]
  port :soclk => [:fx2_rs2, :soclk]
  port :pce_ov => [:fx2_rs2, :pce_ov]
  port :stop => [:fx2_rs2, :stop]
  port [:fx2_rs2, :dout] => :fx2_rs2_dout
  port [:fx2_rs2, :scan_out] => :fx2_rs2_scanout

  instance :fx2_gsr, FguFgdDpMsffMacroStack32lWidth32
  port :exu_fgu_gsr_m => [:fx2_gsr, :din]
  port :l2clk => [:fx2_gsr, :clk]
  port :vis_clken => [:fx2_gsr, :en]
  port :se => [:fx2_gsr, :se]
  port :fx2_gsr_scanin => [:fx2_gsr, :scan_in]
  port :siclk => [:fx2_gsr, :siclk]
  port :soclk => [:fx2_gsr, :soclk]
  port :pce_ov => [:fx2_gsr, :pce_ov]
  port :stop => [:fx2_gsr, :stop]
  port [:fx2_gsr, :dout] => :fx2_gsr_dout
  port [:fx2_gsr, :scan_out] => :fx2_gsr_scanout

  instance :pdist_rs3, FguFgdDpMuxMacroBuffselNoneMuxAonpePorts2Width12
  port :pdist_rs3_din0 => [:pdist_rs3, :din0]
  port :fgx_pdist_fx3 => [:pdist_rs3, :sel0]
  port :pdist_rs3_din1 => [:pdist_rs3, :din1]
  port :fgx_popc_fx3 => [:pdist_rs3, :sel1]
  port [:pdist_rs3, :dout] => :pdist_rs3_dout

  instance :popc_b7a, FguFgdDpCsa42MacroWidth1
  port :popc_b7a_i0 => [:popc_b7a, :i0]
  port :popc_b7a_i1 => [:popc_b7a, :i1]
  port :popc_b7a_i2 => [:popc_b7a, :i2]
  port :popc_b7a_i3 => [:popc_b7a, :i3]
  port :popc_b7a_cin => [:popc_b7a, :cin]
  port [:popc_b7a, :cout] => :popc_byte7a_cout_fx2
  port [:popc_b7a, :carry] => :popc_byte7a_carry_fx2
  port [:popc_b7a, :sum] => :popc_byte7a_sum_fx2

  instance :popc_b7b, FguFgdDpCsa42MacroWidth1
  port :popc_b7b_i0 => [:popc_b7b, :i0]
  port :popc_b7b_i1 => [:popc_b7b, :i1]
  port :popc_b7b_i2 => [:popc_b7b, :i2]
  port :popc_b7b_i3 => [:popc_b7b, :i3]
  port :popc_b7b_cin => [:popc_b7b, :cin]
  port [:popc_b7b, :cout] => :popc_byte7b_cout_fx2
  port [:popc_b7b, :carry] => :popc_byte7b_carry_fx2
  port [:popc_b7b, :sum] => :popc_byte7b_sum_fx2

  instance :popc_b7c, FguFgdDpCsa42MacroWidth1
  port :popc_byte7a_cout_fx2 => [:popc_b7c, :i0]
  port :popc_byte7a_carry_fx2 => [:popc_b7c, :i1]
  port :popc_byte7b_cout_fx2 => [:popc_b7c, :i2]
  port :popc_byte7b_carry_fx2 => [:popc_b7c, :i3]
  port :popc_b7c_cin => [:popc_b7c, :cin]
  port [:popc_b7c, :cout] => :popc_byte7c_cout_fx2
  port [:popc_b7c, :carry] => :popc_byte7c_carry_fx2
  port [:popc_b7c, :sum] => :popc_byte7c_sum_fx2

  instance :popc_b7, FguFgdDpClaMacroWidth4
  port :popc_b7_cin => [:popc_b7, :cin]
  port :popc_b7_din0 => [:popc_b7, :din0]
  port :popc_b7_din1 => [:popc_b7, :din1]
  port [:popc_b7, :dout] => :popc_b7_dout
  port [:popc_b7, :cout] => :popc_b7_unused

  instance :popc_b6a, FguFgdDpCsa42MacroWidth1
  port :popc_b6a_i0 => [:popc_b6a, :i0]
  port :popc_b6a_i1 => [:popc_b6a, :i1]
  port :popc_b6a_i2 => [:popc_b6a, :i2]
  port :popc_b6a_i3 => [:popc_b6a, :i3]
  port :popc_b6a_cin => [:popc_b6a, :cin]
  port [:popc_b6a, :cout] => :popc_byte6a_cout_fx2
  port [:popc_b6a, :carry] => :popc_byte6a_carry_fx2
  port [:popc_b6a, :sum] => :popc_byte6a_sum_fx2

  instance :popc_b6b, FguFgdDpCsa42MacroWidth1
  port :popc_b6b_i0 => [:popc_b6b, :i0]
  port :popc_b6b_i1 => [:popc_b6b, :i1]
  port :popc_b6b_i2 => [:popc_b6b, :i2]
  port :popc_b6b_i3 => [:popc_b6b, :i3]
  port :popc_b6b_cin => [:popc_b6b, :cin]
  port [:popc_b6b, :cout] => :popc_byte6b_cout_fx2
  port [:popc_b6b, :carry] => :popc_byte6b_carry_fx2
  port [:popc_b6b, :sum] => :popc_byte6b_sum_fx2

  instance :popc_b6c, FguFgdDpCsa42MacroWidth1
  port :popc_byte6a_cout_fx2 => [:popc_b6c, :i0]
  port :popc_byte6a_carry_fx2 => [:popc_b6c, :i1]
  port :popc_byte6b_cout_fx2 => [:popc_b6c, :i2]
  port :popc_byte6b_carry_fx2 => [:popc_b6c, :i3]
  port :popc_b6c_cin => [:popc_b6c, :cin]
  port [:popc_b6c, :cout] => :popc_byte6c_cout_fx2
  port [:popc_b6c, :carry] => :popc_byte6c_carry_fx2
  port [:popc_b6c, :sum] => :popc_byte6c_sum_fx2

  instance :popc_b6, FguFgdDpClaMacroWidth4
  port :popc_b6_cin => [:popc_b6, :cin]
  port :popc_b6_din0 => [:popc_b6, :din0]
  port :popc_b6_din1 => [:popc_b6, :din1]
  port [:popc_b6, :dout] => :popc_b6_dout
  port [:popc_b6, :cout] => :popc_b6_unused

  instance :popc_b5a, FguFgdDpCsa42MacroWidth1
  port :popc_b5a_i0 => [:popc_b5a, :i0]
  port :popc_b5a_i1 => [:popc_b5a, :i1]
  port :popc_b5a_i2 => [:popc_b5a, :i2]
  port :popc_b5a_i3 => [:popc_b5a, :i3]
  port :popc_b5a_cin => [:popc_b5a, :cin]
  port [:popc_b5a, :cout] => :popc_byte5a_cout_fx2
  port [:popc_b5a, :carry] => :popc_byte5a_carry_fx2
  port [:popc_b5a, :sum] => :popc_byte5a_sum_fx2

  instance :popc_b5b, FguFgdDpCsa42MacroWidth1
  port :popc_b5b_i0 => [:popc_b5b, :i0]
  port :popc_b5b_i1 => [:popc_b5b, :i1]
  port :popc_b5b_i2 => [:popc_b5b, :i2]
  port :popc_b5b_i3 => [:popc_b5b, :i3]
  port :popc_b5b_cin => [:popc_b5b, :cin]
  port [:popc_b5b, :cout] => :popc_byte5b_cout_fx2
  port [:popc_b5b, :carry] => :popc_byte5b_carry_fx2
  port [:popc_b5b, :sum] => :popc_byte5b_sum_fx2

  instance :popc_b5c, FguFgdDpCsa42MacroWidth1
  port :popc_byte5a_cout_fx2 => [:popc_b5c, :i0]
  port :popc_byte5a_carry_fx2 => [:popc_b5c, :i1]
  port :popc_byte5b_cout_fx2 => [:popc_b5c, :i2]
  port :popc_byte5b_carry_fx2 => [:popc_b5c, :i3]
  port :popc_b5c_cin => [:popc_b5c, :cin]
  port [:popc_b5c, :cout] => :popc_byte5c_cout_fx2
  port [:popc_b5c, :carry] => :popc_byte5c_carry_fx2
  port [:popc_b5c, :sum] => :popc_byte5c_sum_fx2

  instance :popc_b5, FguFgdDpClaMacroWidth4
  port :popc_b5_cin => [:popc_b5, :cin]
  port :popc_b5_din0 => [:popc_b5, :din0]
  port :popc_b5_din1 => [:popc_b5, :din1]
  port [:popc_b5, :dout] => :popc_b5_dout
  port [:popc_b5, :cout] => :popc_b5_unused

  instance :popc_b4a, FguFgdDpCsa42MacroWidth1
  port :popc_b4a_i0 => [:popc_b4a, :i0]
  port :popc_b4a_i1 => [:popc_b4a, :i1]
  port :popc_b4a_i2 => [:popc_b4a, :i2]
  port :popc_b4a_i3 => [:popc_b4a, :i3]
  port :popc_b4a_cin => [:popc_b4a, :cin]
  port [:popc_b4a, :cout] => :popc_byte4a_cout_fx2
  port [:popc_b4a, :carry] => :popc_byte4a_carry_fx2
  port [:popc_b4a, :sum] => :popc_byte4a_sum_fx2

  instance :popc_b4b, FguFgdDpCsa42MacroWidth1
  port :popc_b4b_i0 => [:popc_b4b, :i0]
  port :popc_b4b_i1 => [:popc_b4b, :i1]
  port :popc_b4b_i2 => [:popc_b4b, :i2]
  port :popc_b4b_i3 => [:popc_b4b, :i3]
  port :popc_b4b_cin => [:popc_b4b, :cin]
  port [:popc_b4b, :cout] => :popc_byte4b_cout_fx2
  port [:popc_b4b, :carry] => :popc_byte4b_carry_fx2
  port [:popc_b4b, :sum] => :popc_byte4b_sum_fx2

  instance :popc_b4c, FguFgdDpCsa42MacroWidth1
  port :popc_byte4a_cout_fx2 => [:popc_b4c, :i0]
  port :popc_byte4a_carry_fx2 => [:popc_b4c, :i1]
  port :popc_byte4b_cout_fx2 => [:popc_b4c, :i2]
  port :popc_byte4b_carry_fx2 => [:popc_b4c, :i3]
  port :popc_b4c_cin => [:popc_b4c, :cin]
  port [:popc_b4c, :cout] => :popc_byte4c_cout_fx2
  port [:popc_b4c, :carry] => :popc_byte4c_carry_fx2
  port [:popc_b4c, :sum] => :popc_byte4c_sum_fx2

  instance :popc_b4, FguFgdDpClaMacroWidth4
  port :popc_b4_cin => [:popc_b4, :cin]
  port :popc_b4_din0 => [:popc_b4, :din0]
  port :popc_b4_din1 => [:popc_b4, :din1]
  port [:popc_b4, :dout] => :popc_b4_dout
  port [:popc_b4, :cout] => :popc_b4_unused

  instance :popc_b3a, FguFgdDpCsa42MacroWidth1
  port :popc_b3a_i0 => [:popc_b3a, :i0]
  port :popc_b3a_i1 => [:popc_b3a, :i1]
  port :popc_b3a_i2 => [:popc_b3a, :i2]
  port :popc_b3a_i3 => [:popc_b3a, :i3]
  port :popc_b3a_cin => [:popc_b3a, :cin]
  port [:popc_b3a, :cout] => :popc_byte3a_cout_fx2
  port [:popc_b3a, :carry] => :popc_byte3a_carry_fx2
  port [:popc_b3a, :sum] => :popc_byte3a_sum_fx2

  instance :popc_b3b, FguFgdDpCsa42MacroWidth1
  port :popc_b3b_i0 => [:popc_b3b, :i0]
  port :popc_b3b_i1 => [:popc_b3b, :i1]
  port :popc_b3b_i2 => [:popc_b3b, :i2]
  port :popc_b3b_i3 => [:popc_b3b, :i3]
  port :popc_b3b_cin => [:popc_b3b, :cin]
  port [:popc_b3b, :cout] => :popc_byte3b_cout_fx2
  port [:popc_b3b, :carry] => :popc_byte3b_carry_fx2
  port [:popc_b3b, :sum] => :popc_byte3b_sum_fx2

  instance :popc_b3c, FguFgdDpCsa42MacroWidth1
  port :popc_byte3a_cout_fx2 => [:popc_b3c, :i0]
  port :popc_byte3a_carry_fx2 => [:popc_b3c, :i1]
  port :popc_byte3b_cout_fx2 => [:popc_b3c, :i2]
  port :popc_byte3b_carry_fx2 => [:popc_b3c, :i3]
  port :popc_b3c_cin => [:popc_b3c, :cin]
  port [:popc_b3c, :cout] => :popc_byte3c_cout_fx2
  port [:popc_b3c, :carry] => :popc_byte3c_carry_fx2
  port [:popc_b3c, :sum] => :popc_byte3c_sum_fx2

  instance :popc_b3, FguFgdDpClaMacroWidth4
  port :popc_b3_cin => [:popc_b3, :cin]
  port :popc_b3_din0 => [:popc_b3, :din0]
  port :popc_b3_din1 => [:popc_b3, :din1]
  port [:popc_b3, :dout] => :popc_b3_dout
  port [:popc_b3, :cout] => :popc_b3_unused

  instance :popc_b2a, FguFgdDpCsa42MacroWidth1
  port :popc_b2a_i0 => [:popc_b2a, :i0]
  port :popc_b2a_i1 => [:popc_b2a, :i1]
  port :popc_b2a_i2 => [:popc_b2a, :i2]
  port :popc_b2a_i3 => [:popc_b2a, :i3]
  port :popc_b2a_cin => [:popc_b2a, :cin]
  port [:popc_b2a, :cout] => :popc_byte2a_cout_fx2
  port [:popc_b2a, :carry] => :popc_byte2a_carry_fx2
  port [:popc_b2a, :sum] => :popc_byte2a_sum_fx2

  instance :popc_b2b, FguFgdDpCsa42MacroWidth1
  port :popc_b2b_i0 => [:popc_b2b, :i0]
  port :popc_b2b_i1 => [:popc_b2b, :i1]
  port :popc_b2b_i2 => [:popc_b2b, :i2]
  port :popc_b2b_i3 => [:popc_b2b, :i3]
  port :popc_b2b_cin => [:popc_b2b, :cin]
  port [:popc_b2b, :cout] => :popc_byte2b_cout_fx2
  port [:popc_b2b, :carry] => :popc_byte2b_carry_fx2
  port [:popc_b2b, :sum] => :popc_byte2b_sum_fx2

  instance :popc_b2c, FguFgdDpCsa42MacroWidth1
  port :popc_byte2a_cout_fx2 => [:popc_b2c, :i0]
  port :popc_byte2a_carry_fx2 => [:popc_b2c, :i1]
  port :popc_byte2b_cout_fx2 => [:popc_b2c, :i2]
  port :popc_byte2b_carry_fx2 => [:popc_b2c, :i3]
  port :popc_b2c_cin => [:popc_b2c, :cin]
  port [:popc_b2c, :cout] => :popc_byte2c_cout_fx2
  port [:popc_b2c, :carry] => :popc_byte2c_carry_fx2
  port [:popc_b2c, :sum] => :popc_byte2c_sum_fx2

  instance :popc_b2, FguFgdDpClaMacroWidth4
  port :popc_b2_cin => [:popc_b2, :cin]
  port :popc_b2_din0 => [:popc_b2, :din0]
  port :popc_b2_din1 => [:popc_b2, :din1]
  port [:popc_b2, :dout] => :popc_b2_dout
  port [:popc_b2, :cout] => :popc_b2_unused

  instance :popc_b1a, FguFgdDpCsa42MacroWidth1
  port :popc_b1a_i0 => [:popc_b1a, :i0]
  port :popc_b1a_i1 => [:popc_b1a, :i1]
  port :popc_b1a_i2 => [:popc_b1a, :i2]
  port :popc_b1a_i3 => [:popc_b1a, :i3]
  port :popc_b1a_cin => [:popc_b1a, :cin]
  port [:popc_b1a, :cout] => :popc_byte1a_cout_fx2
  port [:popc_b1a, :carry] => :popc_byte1a_carry_fx2
  port [:popc_b1a, :sum] => :popc_byte1a_sum_fx2

  instance :popc_b1b, FguFgdDpCsa42MacroWidth1
  port :popc_b1b_i0 => [:popc_b1b, :i0]
  port :popc_b1b_i1 => [:popc_b1b, :i1]
  port :popc_b1b_i2 => [:popc_b1b, :i2]
  port :popc_b1b_i3 => [:popc_b1b, :i3]
  port :popc_b1b_cin => [:popc_b1b, :cin]
  port [:popc_b1b, :cout] => :popc_byte1b_cout_fx2
  port [:popc_b1b, :carry] => :popc_byte1b_carry_fx2
  port [:popc_b1b, :sum] => :popc_byte1b_sum_fx2

  instance :popc_b1c, FguFgdDpCsa42MacroWidth1
  port :popc_byte1a_cout_fx2 => [:popc_b1c, :i0]
  port :popc_byte1a_carry_fx2 => [:popc_b1c, :i1]
  port :popc_byte1b_cout_fx2 => [:popc_b1c, :i2]
  port :popc_byte1b_carry_fx2 => [:popc_b1c, :i3]
  port :popc_b1c_cin => [:popc_b1c, :cin]
  port [:popc_b1c, :cout] => :popc_byte1c_cout_fx2
  port [:popc_b1c, :carry] => :popc_byte1c_carry_fx2
  port [:popc_b1c, :sum] => :popc_byte1c_sum_fx2

  instance :popc_b1, FguFgdDpClaMacroWidth4
  port :popc_b1_cin => [:popc_b1, :cin]
  port :popc_b1_din0 => [:popc_b1, :din0]
  port :popc_b1_din1 => [:popc_b1, :din1]
  port [:popc_b1, :dout] => :popc_b1_dout
  port [:popc_b1, :cout] => :popc_b1_unused

  instance :popc_b0a, FguFgdDpCsa42MacroWidth1
  port :popc_b0a_i0 => [:popc_b0a, :i0]
  port :popc_b0a_i1 => [:popc_b0a, :i1]
  port :popc_b0a_i2 => [:popc_b0a, :i2]
  port :popc_b0a_i3 => [:popc_b0a, :i3]
  port :popc_b0a_cin => [:popc_b0a, :cin]
  port [:popc_b0a, :cout] => :popc_byte0a_cout_fx2
  port [:popc_b0a, :carry] => :popc_byte0a_carry_fx2
  port [:popc_b0a, :sum] => :popc_byte0a_sum_fx2

  instance :popc_b0b, FguFgdDpCsa42MacroWidth1
  port :popc_b0b_i0 => [:popc_b0b, :i0]
  port :popc_b0b_i1 => [:popc_b0b, :i1]
  port :popc_b0b_i2 => [:popc_b0b, :i2]
  port :popc_b0b_i3 => [:popc_b0b, :i3]
  port :popc_b0b_cin => [:popc_b0b, :cin]
  port [:popc_b0b, :cout] => :popc_byte0b_cout_fx2
  port [:popc_b0b, :carry] => :popc_byte0b_carry_fx2
  port [:popc_b0b, :sum] => :popc_byte0b_sum_fx2

  instance :popc_b0c, FguFgdDpCsa42MacroWidth1
  port :popc_byte0a_cout_fx2 => [:popc_b0c, :i0]
  port :popc_byte0a_carry_fx2 => [:popc_b0c, :i1]
  port :popc_byte0b_cout_fx2 => [:popc_b0c, :i2]
  port :popc_byte0b_carry_fx2 => [:popc_b0c, :i3]
  port :popc_b0c_cin => [:popc_b0c, :cin]
  port [:popc_b0c, :cout] => :popc_byte0c_cout_fx2
  port [:popc_b0c, :carry] => :popc_byte0c_carry_fx2
  port [:popc_b0c, :sum] => :popc_byte0c_sum_fx2

  instance :popc_b0, FguFgdDpClaMacroWidth4
  port :popc_b0_cin => [:popc_b0, :cin]
  port :popc_b0_din0 => [:popc_b0, :din0]
  port :popc_b0_din1 => [:popc_b0, :din1]
  port [:popc_b0, :dout] => :popc_b0_dout
  port [:popc_b0, :cout] => :popc_b0_unused

  instance :fx3_rs1, FguFgdDpMsffMacroWidth64
  port :rs1_fx2 => [:fx3_rs1, :din]
  port :l2clk => [:fx3_rs1, :clk]
  port :vis_clken => [:fx3_rs1, :en]
  port :se => [:fx3_rs1, :se]
  port :fx3_rs1_scanin => [:fx3_rs1, :scan_in]
  port :siclk => [:fx3_rs1, :siclk]
  port :soclk => [:fx3_rs1, :soclk]
  port :pce_ov => [:fx3_rs1, :pce_ov]
  port :stop => [:fx3_rs1, :stop]
  port [:fx3_rs1, :dout] => :fx3_rs1_dout
  port [:fx3_rs1, :scan_out] => :fx3_rs1_scanout

  instance :buf_rs1, FguFgdDpBuffMacroWidth64
  port :rs1_fx3 => [:buf_rs1, :din]
  port [:buf_rs1, :dout] => :buf_rs1_dout

  instance :fx3_rs2, FguFgdDpMsffMacroMinbuff1Width64
  port :rs2_fx2 => [:fx3_rs2, :din]
  port :l2clk => [:fx3_rs2, :clk]
  port :vis_clken => [:fx3_rs2, :en]
  port :se => [:fx3_rs2, :se]
  port :fx3_rs2_scanin => [:fx3_rs2, :scan_in]
  port :siclk => [:fx3_rs2, :siclk]
  port :soclk => [:fx3_rs2, :soclk]
  port :pce_ov => [:fx3_rs2, :pce_ov]
  port :stop => [:fx3_rs2, :stop]
  port [:fx3_rs2, :dout] => :fx3_rs2_dout
  port [:fx3_rs2, :scan_out] => :fx3_rs2_scanout

  instance :buf_rs2, FguFgdDpBuffMacroWidth64
  port :rs2_fx3 => [:buf_rs2, :din]
  port [:buf_rs2, :dout] => :buf_rs2_dout

  instance :fx3_gsr_mask, FguFgdDpMsffMacroStack32lWidth32
  port :gsr_fx2 => [:fx3_gsr_mask, :din]
  port :l2clk => [:fx3_gsr_mask, :clk]
  port :vis_clken => [:fx3_gsr_mask, :en]
  port :se => [:fx3_gsr_mask, :se]
  port :fx3_gsr_mask_scanin => [:fx3_gsr_mask, :scan_in]
  port :siclk => [:fx3_gsr_mask, :siclk]
  port :soclk => [:fx3_gsr_mask, :soclk]
  port :pce_ov => [:fx3_gsr_mask, :pce_ov]
  port :stop => [:fx3_gsr_mask, :stop]
  port [:fx3_gsr_mask, :dout] => :fx3_gsr_mask_dout
  port [:fx3_gsr_mask, :scan_out] => :fx3_gsr_mask_scanout

  instance :fx3_popc, FguFgdDpMsffMacroWidth32
  port :fx3_popc_din => [:fx3_popc, :din]
  port :l2clk => [:fx3_popc, :clk]
  port :vis_clken => [:fx3_popc, :en]
  port :se => [:fx3_popc, :se]
  port :fx3_popc_scanin => [:fx3_popc, :scan_in]
  port :siclk => [:fx3_popc, :siclk]
  port :soclk => [:fx3_popc, :soclk]
  port :pce_ov => [:fx3_popc, :pce_ov]
  port :stop => [:fx3_popc, :stop]
  port [:fx3_popc, :dout] => :fx3_popc_dout
  port [:fx3_popc, :scan_out] => :fx3_popc_scanout

  instance :fx3_ctl, FguFgdDpMsffMacroWidth33
  port :fx3_ctl_din => [:fx3_ctl, :din]
  port :l2clk => [:fx3_ctl, :clk]
  port :vis_clken => [:fx3_ctl, :en]
  port :se => [:fx3_ctl, :se]
  port :fx3_ctl_scanin => [:fx3_ctl, :scan_in]
  port :siclk => [:fx3_ctl, :siclk]
  port :soclk => [:fx3_ctl, :soclk]
  port :pce_ov => [:fx3_ctl, :pce_ov]
  port :stop => [:fx3_ctl, :stop]
  port [:fx3_ctl, :dout] => :fx3_ctl_dout
  port [:fx3_ctl, :scan_out] => :fx3_ctl_scanout

  instance :buf_rs101, FguFgdDpBuffMacroWidth64
  port :rs1_fx3 => [:buf_rs101, :din]
  port [:buf_rs101, :dout] => :buf_rs101_dout

  instance :buf_rs201, FguFgdDpBuffMacroWidth64
  port :rs2_fx3 => [:buf_rs201, :din]
  port [:buf_rs201, :dout] => :buf_rs201_dout

  instance :inv_rs2, FguFgdDpInvMacroWidth64
  port :rs201_fx3 => [:inv_rs2, :din]
  port [:inv_rs2, :dout] => :inv_rs2_dout

  instance :inv_rs1, FguFgdDpInvMacroWidth64
  port :rs101_fx3 => [:inv_rs1, :din]
  port [:inv_rs1, :dout] => :inv_rs1_dout

  instance :buf_opf, FguFgdDpBuffMacroWidth8
  port :buf_opf_din => [:buf_opf, :din]
  port [:buf_opf, :dout] => :buf_opf_dout

  instance :log_00, FguFgdDpNandMacroPorts3Width64
  port :rs101_fx3_ => [:log_00, :din0]
  port :rs201_fx3_ => [:log_00, :din1]
  port :log_00_din2 => [:log_00, :din2]
  port [:log_00, :dout] => :log_00_dout

  instance :log_01, FguFgdDpNandMacroPorts3Width64
  port :rs101_fx3_ => [:log_01, :din0]
  port :rs201_fx3 => [:log_01, :din1]
  port :log_01_din2 => [:log_01, :din2]
  port [:log_01, :dout] => :log_01_dout

  instance :log_02, FguFgdDpNandMacroPorts3Width64
  port :rs101_fx3 => [:log_02, :din0]
  port :rs201_fx3_ => [:log_02, :din1]
  port :log_02_din2 => [:log_02, :din2]
  port [:log_02, :dout] => :log_02_dout

  instance :log_03, FguFgdDpNandMacroPorts3Width64
  port :rs101_fx3 => [:log_03, :din0]
  port :rs201_fx3 => [:log_03, :din1]
  port :log_03_din2 => [:log_03, :din2]
  port [:log_03, :dout] => :log_03_dout

  instance :log_04, FguFgdDpNandMacroPorts4Width64
  port :logical_int0_fx3 => [:log_04, :din0]
  port :logical_int1_fx3 => [:log_04, :din1]
  port :logical_int2_fx3 => [:log_04, :din2]
  port :logical_int3_fx3 => [:log_04, :din3]
  port [:log_04, :dout] => :log_04_dout

  instance :shuf1_b0, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf1_b0_din0 => [:shuf1_b0, :din0]
  port :shuf1_b0_din1 => [:shuf1_b0, :din1]
  port :shuf1_b0_din2 => [:shuf1_b0, :din2]
  port :shuf1_b0_din3 => [:shuf1_b0, :din3]
  port :shuf1_b0_din4 => [:shuf1_b0, :din4]
  port :shuf1_b0_din5 => [:shuf1_b0, :din5]
  port :shuf1_b0_din6 => [:shuf1_b0, :din6]
  port :shuf1_b0_din7 => [:shuf1_b0, :din7]
  port :shuf1_b0_sel => [:shuf1_b0, :sel]
  port [:shuf1_b0, :dout] => :shuf1_b0_dout

  instance :shuf1_b1, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf1_b1_din0 => [:shuf1_b1, :din0]
  port :shuf1_b1_din1 => [:shuf1_b1, :din1]
  port :shuf1_b1_din2 => [:shuf1_b1, :din2]
  port :shuf1_b1_din3 => [:shuf1_b1, :din3]
  port :shuf1_b1_din4 => [:shuf1_b1, :din4]
  port :shuf1_b1_din5 => [:shuf1_b1, :din5]
  port :shuf1_b1_din6 => [:shuf1_b1, :din6]
  port :shuf1_b1_din7 => [:shuf1_b1, :din7]
  port :shuf1_b1_sel => [:shuf1_b1, :sel]
  port [:shuf1_b1, :dout] => :shuf1_b1_dout

  instance :shuf1_b2, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf1_b2_din0 => [:shuf1_b2, :din0]
  port :shuf1_b2_din1 => [:shuf1_b2, :din1]
  port :shuf1_b2_din2 => [:shuf1_b2, :din2]
  port :shuf1_b2_din3 => [:shuf1_b2, :din3]
  port :shuf1_b2_din4 => [:shuf1_b2, :din4]
  port :shuf1_b2_din5 => [:shuf1_b2, :din5]
  port :shuf1_b2_din6 => [:shuf1_b2, :din6]
  port :shuf1_b2_din7 => [:shuf1_b2, :din7]
  port :shuf1_b2_sel => [:shuf1_b2, :sel]
  port [:shuf1_b2, :dout] => :shuf1_b2_dout

  instance :shuf1_b3, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf1_b3_din0 => [:shuf1_b3, :din0]
  port :shuf1_b3_din1 => [:shuf1_b3, :din1]
  port :shuf1_b3_din2 => [:shuf1_b3, :din2]
  port :shuf1_b3_din3 => [:shuf1_b3, :din3]
  port :shuf1_b3_din4 => [:shuf1_b3, :din4]
  port :shuf1_b3_din5 => [:shuf1_b3, :din5]
  port :shuf1_b3_din6 => [:shuf1_b3, :din6]
  port :shuf1_b3_din7 => [:shuf1_b3, :din7]
  port :shuf1_b3_sel => [:shuf1_b3, :sel]
  port [:shuf1_b3, :dout] => :shuf1_b3_dout

  instance :shuf1_b4, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf1_b4_din0 => [:shuf1_b4, :din0]
  port :shuf1_b4_din1 => [:shuf1_b4, :din1]
  port :shuf1_b4_din2 => [:shuf1_b4, :din2]
  port :shuf1_b4_din3 => [:shuf1_b4, :din3]
  port :shuf1_b4_din4 => [:shuf1_b4, :din4]
  port :shuf1_b4_din5 => [:shuf1_b4, :din5]
  port :shuf1_b4_din6 => [:shuf1_b4, :din6]
  port :shuf1_b4_din7 => [:shuf1_b4, :din7]
  port :shuf1_b4_sel => [:shuf1_b4, :sel]
  port [:shuf1_b4, :dout] => :shuf1_b4_dout

  instance :shuf1_b5, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf1_b5_din0 => [:shuf1_b5, :din0]
  port :shuf1_b5_din1 => [:shuf1_b5, :din1]
  port :shuf1_b5_din2 => [:shuf1_b5, :din2]
  port :shuf1_b5_din3 => [:shuf1_b5, :din3]
  port :shuf1_b5_din4 => [:shuf1_b5, :din4]
  port :shuf1_b5_din5 => [:shuf1_b5, :din5]
  port :shuf1_b5_din6 => [:shuf1_b5, :din6]
  port :shuf1_b5_din7 => [:shuf1_b5, :din7]
  port :shuf1_b5_sel => [:shuf1_b5, :sel]
  port [:shuf1_b5, :dout] => :shuf1_b5_dout

  instance :shuf1_b6, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf1_b6_din0 => [:shuf1_b6, :din0]
  port :shuf1_b6_din1 => [:shuf1_b6, :din1]
  port :shuf1_b6_din2 => [:shuf1_b6, :din2]
  port :shuf1_b6_din3 => [:shuf1_b6, :din3]
  port :shuf1_b6_din4 => [:shuf1_b6, :din4]
  port :shuf1_b6_din5 => [:shuf1_b6, :din5]
  port :shuf1_b6_din6 => [:shuf1_b6, :din6]
  port :shuf1_b6_din7 => [:shuf1_b6, :din7]
  port :shuf1_b6_sel => [:shuf1_b6, :sel]
  port [:shuf1_b6, :dout] => :shuf1_b6_dout

  instance :shuf1_b7, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf1_b7_din0 => [:shuf1_b7, :din0]
  port :shuf1_b7_din1 => [:shuf1_b7, :din1]
  port :shuf1_b7_din2 => [:shuf1_b7, :din2]
  port :shuf1_b7_din3 => [:shuf1_b7, :din3]
  port :shuf1_b7_din4 => [:shuf1_b7, :din4]
  port :shuf1_b7_din5 => [:shuf1_b7, :din5]
  port :shuf1_b7_din6 => [:shuf1_b7, :din6]
  port :shuf1_b7_din7 => [:shuf1_b7, :din7]
  port :shuf1_b7_sel => [:shuf1_b7, :sel]
  port [:shuf1_b7, :dout] => :shuf1_b7_dout

  instance :shuf2_b0, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf2_b0_din0 => [:shuf2_b0, :din0]
  port :shuf2_b0_din1 => [:shuf2_b0, :din1]
  port :shuf2_b0_din2 => [:shuf2_b0, :din2]
  port :shuf2_b0_din3 => [:shuf2_b0, :din3]
  port :shuf2_b0_din4 => [:shuf2_b0, :din4]
  port :shuf2_b0_din5 => [:shuf2_b0, :din5]
  port :shuf2_b0_din6 => [:shuf2_b0, :din6]
  port :shuf2_b0_din7 => [:shuf2_b0, :din7]
  port :shuf2_b0_sel => [:shuf2_b0, :sel]
  port [:shuf2_b0, :dout] => :shuf2_b0_dout

  instance :shuf2_b1, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf2_b1_din0 => [:shuf2_b1, :din0]
  port :shuf2_b1_din1 => [:shuf2_b1, :din1]
  port :shuf2_b1_din2 => [:shuf2_b1, :din2]
  port :shuf2_b1_din3 => [:shuf2_b1, :din3]
  port :shuf2_b1_din4 => [:shuf2_b1, :din4]
  port :shuf2_b1_din5 => [:shuf2_b1, :din5]
  port :shuf2_b1_din6 => [:shuf2_b1, :din6]
  port :shuf2_b1_din7 => [:shuf2_b1, :din7]
  port :shuf2_b1_sel => [:shuf2_b1, :sel]
  port [:shuf2_b1, :dout] => :shuf2_b1_dout

  instance :shuf2_b2, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf2_b2_din0 => [:shuf2_b2, :din0]
  port :shuf2_b2_din1 => [:shuf2_b2, :din1]
  port :shuf2_b2_din2 => [:shuf2_b2, :din2]
  port :shuf2_b2_din3 => [:shuf2_b2, :din3]
  port :shuf2_b2_din4 => [:shuf2_b2, :din4]
  port :shuf2_b2_din5 => [:shuf2_b2, :din5]
  port :shuf2_b2_din6 => [:shuf2_b2, :din6]
  port :shuf2_b2_din7 => [:shuf2_b2, :din7]
  port :shuf2_b2_sel => [:shuf2_b2, :sel]
  port [:shuf2_b2, :dout] => :shuf2_b2_dout

  instance :shuf2_b3, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf2_b3_din0 => [:shuf2_b3, :din0]
  port :shuf2_b3_din1 => [:shuf2_b3, :din1]
  port :shuf2_b3_din2 => [:shuf2_b3, :din2]
  port :shuf2_b3_din3 => [:shuf2_b3, :din3]
  port :shuf2_b3_din4 => [:shuf2_b3, :din4]
  port :shuf2_b3_din5 => [:shuf2_b3, :din5]
  port :shuf2_b3_din6 => [:shuf2_b3, :din6]
  port :shuf2_b3_din7 => [:shuf2_b3, :din7]
  port :shuf2_b3_sel => [:shuf2_b3, :sel]
  port [:shuf2_b3, :dout] => :shuf2_b3_dout

  instance :shuf2_b4, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf2_b4_din0 => [:shuf2_b4, :din0]
  port :shuf2_b4_din1 => [:shuf2_b4, :din1]
  port :shuf2_b4_din2 => [:shuf2_b4, :din2]
  port :shuf2_b4_din3 => [:shuf2_b4, :din3]
  port :shuf2_b4_din4 => [:shuf2_b4, :din4]
  port :shuf2_b4_din5 => [:shuf2_b4, :din5]
  port :shuf2_b4_din6 => [:shuf2_b4, :din6]
  port :shuf2_b4_din7 => [:shuf2_b4, :din7]
  port :shuf2_b4_sel => [:shuf2_b4, :sel]
  port [:shuf2_b4, :dout] => :shuf2_b4_dout

  instance :shuf2_b5, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf2_b5_din0 => [:shuf2_b5, :din0]
  port :shuf2_b5_din1 => [:shuf2_b5, :din1]
  port :shuf2_b5_din2 => [:shuf2_b5, :din2]
  port :shuf2_b5_din3 => [:shuf2_b5, :din3]
  port :shuf2_b5_din4 => [:shuf2_b5, :din4]
  port :shuf2_b5_din5 => [:shuf2_b5, :din5]
  port :shuf2_b5_din6 => [:shuf2_b5, :din6]
  port :shuf2_b5_din7 => [:shuf2_b5, :din7]
  port :shuf2_b5_sel => [:shuf2_b5, :sel]
  port [:shuf2_b5, :dout] => :shuf2_b5_dout

  instance :shuf2_b6, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf2_b6_din0 => [:shuf2_b6, :din0]
  port :shuf2_b6_din1 => [:shuf2_b6, :din1]
  port :shuf2_b6_din2 => [:shuf2_b6, :din2]
  port :shuf2_b6_din3 => [:shuf2_b6, :din3]
  port :shuf2_b6_din4 => [:shuf2_b6, :din4]
  port :shuf2_b6_din5 => [:shuf2_b6, :din5]
  port :shuf2_b6_din6 => [:shuf2_b6, :din6]
  port :shuf2_b6_din7 => [:shuf2_b6, :din7]
  port :shuf2_b6_sel => [:shuf2_b6, :sel]
  port [:shuf2_b6, :dout] => :shuf2_b6_dout

  instance :shuf2_b7, FguFgdDpMuxMacroMuxAodecPorts8Width8
  port :shuf2_b7_din0 => [:shuf2_b7, :din0]
  port :shuf2_b7_din1 => [:shuf2_b7, :din1]
  port :shuf2_b7_din2 => [:shuf2_b7, :din2]
  port :shuf2_b7_din3 => [:shuf2_b7, :din3]
  port :shuf2_b7_din4 => [:shuf2_b7, :din4]
  port :shuf2_b7_din5 => [:shuf2_b7, :din5]
  port :shuf2_b7_din6 => [:shuf2_b7, :din6]
  port :shuf2_b7_din7 => [:shuf2_b7, :din7]
  port :shuf2_b7_sel => [:shuf2_b7, :sel]
  port [:shuf2_b7, :dout] => :shuf2_b7_dout

  instance :bres_b0, FguFgdDpMuxMacroMuxPgpePorts2Width8
  port :bres_b0_din0 => [:bres_b0, :din0]
  port :bres_b0_din1 => [:bres_b0, :din1]
  port :bres_b0_sel0 => [:bres_b0, :sel0]
  port [:bres_b0, :dout] => :bres_b0_dout

  instance :bres_b1, FguFgdDpMuxMacroMuxPgpePorts2Width8
  port :bres_b1_din0 => [:bres_b1, :din0]
  port :bres_b1_din1 => [:bres_b1, :din1]
  port :bres_b1_sel0 => [:bres_b1, :sel0]
  port [:bres_b1, :dout] => :bres_b1_dout

  instance :bres_b2, FguFgdDpMuxMacroMuxPgpePorts2Width8
  port :bres_b2_din0 => [:bres_b2, :din0]
  port :bres_b2_din1 => [:bres_b2, :din1]
  port :bres_b2_sel0 => [:bres_b2, :sel0]
  port [:bres_b2, :dout] => :bres_b2_dout

  instance :bres_b3, FguFgdDpMuxMacroMuxPgpePorts2Width8
  port :bres_b3_din0 => [:bres_b3, :din0]
  port :bres_b3_din1 => [:bres_b3, :din1]
  port :bres_b3_sel0 => [:bres_b3, :sel0]
  port [:bres_b3, :dout] => :bres_b3_dout

  instance :bres_b4, FguFgdDpMuxMacroMuxPgpePorts2Width8
  port :bres_b4_din0 => [:bres_b4, :din0]
  port :bres_b4_din1 => [:bres_b4, :din1]
  port :bres_b4_sel0 => [:bres_b4, :sel0]
  port [:bres_b4, :dout] => :bres_b4_dout

  instance :bres_b5, FguFgdDpMuxMacroMuxPgpePorts2Width8
  port :bres_b5_din0 => [:bres_b5, :din0]
  port :bres_b5_din1 => [:bres_b5, :din1]
  port :bres_b5_sel0 => [:bres_b5, :sel0]
  port [:bres_b5, :dout] => :bres_b5_dout

  instance :bres_b6, FguFgdDpMuxMacroMuxPgpePorts2Width8
  port :bres_b6_din0 => [:bres_b6, :din0]
  port :bres_b6_din1 => [:bres_b6, :din1]
  port :bres_b6_sel0 => [:bres_b6, :sel0]
  port [:bres_b6, :dout] => :bres_b6_dout

  instance :bres_b7, FguFgdDpMuxMacroMuxPgpePorts2Width8
  port :bres_b7_din0 => [:bres_b7, :din0]
  port :bres_b7_din1 => [:bres_b7, :din1]
  port :bres_b7_sel0 => [:bres_b7, :sel0]
  port [:bres_b7, :dout] => :bres_b7_dout

  instance :align, FguFgdDpMuxMacroMuxAodecPorts8Width64
  port :rs10_fx3 => [:align, :din0]
  port :align_din1 => [:align, :din1]
  port :align_din2 => [:align, :din2]
  port :align_din3 => [:align, :din3]
  port :align_din4 => [:align, :din4]
  port :align_din5 => [:align, :din5]
  port :align_din6 => [:align, :din6]
  port :align_din7 => [:align, :din7]
  port :fpc_gsr_align_fx4 => [:align, :sel]
  port [:align, :dout] => :align_dout

  instance :sign63a, FguFgdDpXnorMacroPorts2Width1
  port :fgx_neg_fx3 => [:sign63a, :din0]
  port :sign63a_din1 => [:sign63a, :din1]
  port [:sign63a, :dout] => :rs2_sign63_neg_fx3

  instance :sign63b, FguFgdDpNorMacroPorts2Width1
  port :fgx_abs_fx3 => [:sign63b, :din0]
  port :rs2_sign63_neg_fx3 => [:sign63b, :din1]
  port [:sign63b, :dout] => :rs2_sign63_res_fx3

  instance :fx4_simp, FguFgdDpMsffMacroMuxAopePorts6Width64
  port :logical_result_fx3 => [:fx4_simp, :din0]
  port :fx4_simp_din1 => [:fx4_simp, :din1]
  port :fx4_simp_din2 => [:fx4_simp, :din2]
  port :align_result_fx3 => [:fx4_simp, :din3]
  port :shuf_result_fx3 => [:fx4_simp, :din4]
  port :fx4_simp_din5 => [:fx4_simp, :din5]
  port :fgx_logical_fx3 => [:fx4_simp, :sel0]
  port :fgx_expand_fx3 => [:fx4_simp, :sel1]
  port :fgx_merge_fx3 => [:fx4_simp, :sel2]
  port :fgx_align_fx3 => [:fx4_simp, :sel3]
  port :fgx_shuffle_fx3 => [:fx4_simp, :sel4]
  port :l2clk => [:fx4_simp, :clk]
  port :vis_clken => [:fx4_simp, :en]
  port :se => [:fx4_simp, :se]
  port :fx4_simp_scanin => [:fx4_simp, :scan_in]
  port :siclk => [:fx4_simp, :siclk]
  port :soclk => [:fx4_simp, :soclk]
  port :pce_ov => [:fx4_simp, :pce_ov]
  port :stop => [:fx4_simp, :stop]
  port [:fx4_simp, :dout] => :fx4_simp_dout
  port [:fx4_simp, :scan_out] => :fx4_simp_scanout

  instance :ipack16, FguFgdDpInvMacroWidth1
  port :fgx_pack16_fx3 => [:ipack16, :din]
  port [:ipack16, :dout] => :fgx_pack16_fx3_

  instance :gsr4, FguFgdDpNandMacroPorts2Width1
  port :gsr4_din0 => [:gsr4, :din0]
  port :fgx_pack16_fx3_ => [:gsr4, :din1]
  port [:gsr4, :dout] => :sh16_sel_fx3

  instance :pack_16_d3d2, FguFgdDpMuxMacroMuxAopePorts2Width32
  port :pack_16_d3d2_din0 => [:pack_16_d3d2, :din0]
  port :pack_16_d3d2_din1 => [:pack_16_d3d2, :din1]
  port :sh16_sel_fx3 => [:pack_16_d3d2, :sel0]
  port [:pack_16_d3d2, :dout] => :pack_16_d3d2_dout

  instance :gate16d3, FguFgdDpAndMacroPorts2Width12
  port :gate16d3_din0 => [:gate16d3, :din0]
  port :gate16d3_din1 => [:gate16d3, :din1]
  port [:gate16d3, :dout] => :gate16d3_dout

  instance :pack_04_d3, FguFgdDpMuxMacroMuxAodecPorts4Width16
  port :pack_04_d3_din0 => [:pack_04_d3, :din0]
  port :pack_04_d3_din1 => [:pack_04_d3, :din1]
  port :pack_04_d3_din2 => [:pack_04_d3, :din2]
  port :pack_04_d3_din3 => [:pack_04_d3, :din3]
  port :pack_04_d3_sel => [:pack_04_d3, :sel]
  port [:pack_04_d3, :dout] => :pack_04_d3_dout

  instance :gate04d3, FguFgdDpAndMacroPorts2Width3
  port :gate04d3_din0 => [:gate04d3, :din0]
  port :gate04d3_din1 => [:gate04d3, :din1]
  port [:gate04d3, :dout] => :gate04d3_dout

  instance :pack_01_d3, FguFgdDpMuxMacroMuxAodecPorts4Width16
  port :pack_01_d3_din0 => [:pack_01_d3, :din0]
  port :pack_01_d3_din1 => [:pack_01_d3, :din1]
  port :pack_01_d3_din2 => [:pack_01_d3, :din2]
  port :pack_01_d3_din3 => [:pack_01_d3, :din3]
  port :pack_01_d3_sel => [:pack_01_d3, :sel]
  port [:pack_01_d3, :dout] => :pack_01_d3_dout

  instance :pack_04_d2, FguFgdDpMuxMacroMuxAodecPorts4Width16
  port :pack_04_d2_din0 => [:pack_04_d2, :din0]
  port :pack_04_d2_din1 => [:pack_04_d2, :din1]
  port :pack_04_d2_din2 => [:pack_04_d2, :din2]
  port :pack_04_d2_din3 => [:pack_04_d2, :din3]
  port :pack_04_d2_sel => [:pack_04_d2, :sel]
  port [:pack_04_d2, :dout] => :pack_04_d2_dout

  instance :pack_01_d2, FguFgdDpMuxMacroMuxAodecPorts4Width16
  port :pack_01_d2_din0 => [:pack_01_d2, :din0]
  port :pack_01_d2_din1 => [:pack_01_d2, :din1]
  port :pack_01_d2_din2 => [:pack_01_d2, :din2]
  port :pack_01_d2_din3 => [:pack_01_d2, :din3]
  port :pack_01_d2_sel => [:pack_01_d2, :sel]
  port [:pack_01_d2, :dout] => :pack_01_d2_dout

  instance :pack_16_d1d0, FguFgdDpMuxMacroMuxAopePorts2Width32
  port :pack_16_d1d0_din0 => [:pack_16_d1d0, :din0]
  port :pack_16_d1d0_din1 => [:pack_16_d1d0, :din1]
  port :sh16_sel_fx3 => [:pack_16_d1d0, :sel0]
  port [:pack_16_d1d0, :dout] => :pack_16_d1d0_dout

  instance :gate16d1, FguFgdDpAndMacroPorts2Width12
  port :gate16d1_din0 => [:gate16d1, :din0]
  port :gate16d1_din1 => [:gate16d1, :din1]
  port [:gate16d1, :dout] => :gate16d1_dout

  instance :pack_04_d1, FguFgdDpMuxMacroMuxAodecPorts4Width16
  port :pack_04_d1_din0 => [:pack_04_d1, :din0]
  port :pack_04_d1_din1 => [:pack_04_d1, :din1]
  port :pack_04_d1_din2 => [:pack_04_d1, :din2]
  port :pack_04_d1_din3 => [:pack_04_d1, :din3]
  port :pack_04_d1_sel => [:pack_04_d1, :sel]
  port [:pack_04_d1, :dout] => :pack_04_d1_dout

  instance :gate04d1, FguFgdDpAndMacroPorts2Width3
  port :gate04d1_din0 => [:gate04d1, :din0]
  port :gate04d1_din1 => [:gate04d1, :din1]
  port [:gate04d1, :dout] => :gate04d1_dout

  instance :pack_01_d1, FguFgdDpMuxMacroMuxAodecPorts4Width16
  port :pack_01_d1_din0 => [:pack_01_d1, :din0]
  port :pack_01_d1_din1 => [:pack_01_d1, :din1]
  port :pack_01_d1_din2 => [:pack_01_d1, :din2]
  port :pack_01_d1_din3 => [:pack_01_d1, :din3]
  port :pack_01_d1_sel => [:pack_01_d1, :sel]
  port [:pack_01_d1, :dout] => :pack_01_d1_dout

  instance :pack_04_d0, FguFgdDpMuxMacroMuxAodecPorts4Width16
  port :pack_04_d0_din0 => [:pack_04_d0, :din0]
  port :pack_04_d0_din1 => [:pack_04_d0, :din1]
  port :pack_04_d0_din2 => [:pack_04_d0, :din2]
  port :pack_04_d0_din3 => [:pack_04_d0, :din3]
  port :pack_04_d0_sel => [:pack_04_d0, :sel]
  port [:pack_04_d0, :dout] => :pack_04_d0_dout

  instance :pack_01_d0, FguFgdDpMuxMacroMuxAodecPorts4Width16
  port :pack_01_d0_din0 => [:pack_01_d0, :din0]
  port :pack_01_d0_din1 => [:pack_01_d0, :din1]
  port :pack_01_d0_din2 => [:pack_01_d0, :din2]
  port :pack_01_d0_din3 => [:pack_01_d0, :din3]
  port :pack_01_d0_sel => [:pack_01_d0, :sel]
  port [:pack_01_d0, :dout] => :pack_01_d0_dout

  instance :packsign63, FguFgdDpAndMacroPorts2Width1
  port :packsign63_din0 => [:packsign63, :din0]
  port :fgx_packfix_fx3 => [:packsign63, :din1]
  port [:packsign63, :dout] => :pack_sign63_fx3

  instance :pack_16_c3c2, FguFgdDpMuxMacroMuxAopePorts2Width16
  port :pack_16_c3c2_din0 => [:pack_16_c3c2, :din0]
  port :pack_16_c3c2_din1 => [:pack_16_c3c2, :din1]
  port :sh16_sel_fx3 => [:pack_16_c3c2, :sel0]
  port [:pack_16_c3c2, :dout] => :pack_16_c3c2_dout

  instance :pack_04_c3, FguFgdDpMuxMacroMuxAodecPorts4Width28
  port :pack_04_c3_din0 => [:pack_04_c3, :din0]
  port :pack_04_c3_din1 => [:pack_04_c3, :din1]
  port :pack_04_c3_din2 => [:pack_04_c3, :din2]
  port :pack_04_c3_din3 => [:pack_04_c3, :din3]
  port :pack_04_c3_sel => [:pack_04_c3, :sel]
  port [:pack_04_c3, :dout] => :pack_04_c3_dout

  instance :pack_01_c3, FguFgdDpMuxMacroMuxAodecPorts4Width31
  port :pack_01_c3_din0 => [:pack_01_c3, :din0]
  port :pack_01_c3_din1 => [:pack_01_c3, :din1]
  port :pack_01_c3_din2 => [:pack_01_c3, :din2]
  port :pack_01_c3_din3 => [:pack_01_c3, :din3]
  port :pack_01_c3_sel => [:pack_01_c3, :sel]
  port [:pack_01_c3, :dout] => :pack_01_c3_dout

  instance :pack_04_c2, FguFgdDpMuxMacroMuxAodecPorts4Width12
  port :pack_04_c2_din0 => [:pack_04_c2, :din0]
  port :pack_04_c2_din1 => [:pack_04_c2, :din1]
  port :pack_04_c2_din2 => [:pack_04_c2, :din2]
  port :pack_04_c2_din3 => [:pack_04_c2, :din3]
  port :pack_04_c2_sel => [:pack_04_c2, :sel]
  port [:pack_04_c2, :dout] => :pack_04_c2_dout

  instance :pack_01_c2, FguFgdDpMuxMacroMuxAodecPorts4Width15
  port :pack_01_c2_din0 => [:pack_01_c2, :din0]
  port :pack_01_c2_din1 => [:pack_01_c2, :din1]
  port :pack_01_c2_din2 => [:pack_01_c2, :din2]
  port :pack_01_c2_din3 => [:pack_01_c2, :din3]
  port :pack_01_c2_sel => [:pack_01_c2, :sel]
  port [:pack_01_c2, :dout] => :pack_01_c2_dout

  instance :packsign31, FguFgdDpAndMacroPorts2Width1
  port :packsign31_din0 => [:packsign31, :din0]
  port :fgx_packfix_fx3 => [:packsign31, :din1]
  port [:packsign31, :dout] => :pack_sign31_fx3

  instance :pack_16_c1c0, FguFgdDpMuxMacroMuxAopePorts2Width16
  port :pack_16_c1c0_din0 => [:pack_16_c1c0, :din0]
  port :pack_16_c1c0_din1 => [:pack_16_c1c0, :din1]
  port :sh16_sel_fx3 => [:pack_16_c1c0, :sel0]
  port [:pack_16_c1c0, :dout] => :pack_16_c1c0_dout

  instance :pack_04_c1, FguFgdDpMuxMacroMuxAodecPorts4Width28
  port :pack_04_c1_din0 => [:pack_04_c1, :din0]
  port :pack_04_c1_din1 => [:pack_04_c1, :din1]
  port :pack_04_c1_din2 => [:pack_04_c1, :din2]
  port :pack_04_c1_din3 => [:pack_04_c1, :din3]
  port :pack_04_c1_sel => [:pack_04_c1, :sel]
  port [:pack_04_c1, :dout] => :pack_04_c1_dout

  instance :pack_01_c1, FguFgdDpMuxMacroMuxAodecPorts4Width31
  port :pack_01_c1_din0 => [:pack_01_c1, :din0]
  port :pack_01_c1_din1 => [:pack_01_c1, :din1]
  port :pack_01_c1_din2 => [:pack_01_c1, :din2]
  port :pack_01_c1_din3 => [:pack_01_c1, :din3]
  port :pack_01_c1_sel => [:pack_01_c1, :sel]
  port [:pack_01_c1, :dout] => :pack_01_c1_dout

  instance :pack_04_c0, FguFgdDpMuxMacroMuxAodecPorts4Width12
  port :pack_04_c0_din0 => [:pack_04_c0, :din0]
  port :pack_04_c0_din1 => [:pack_04_c0, :din1]
  port :pack_04_c0_din2 => [:pack_04_c0, :din2]
  port :pack_04_c0_din3 => [:pack_04_c0, :din3]
  port :pack_04_c0_sel => [:pack_04_c0, :sel]
  port [:pack_04_c0, :dout] => :pack_04_c0_dout

  instance :pack_01_c0, FguFgdDpMuxMacroMuxAodecPorts4Width15
  port :pack_01_c0_din0 => [:pack_01_c0, :din0]
  port :pack_01_c0_din1 => [:pack_01_c0, :din1]
  port :pack_01_c0_din2 => [:pack_01_c0, :din2]
  port :pack_01_c0_din3 => [:pack_01_c0, :din3]
  port :pack_01_c0_sel => [:pack_01_c0, :sel]
  port [:pack_01_c0, :dout] => :pack_01_c0_dout

  instance :pdist_amb0, FguFgdDpClaMacroWidth8
  port :pdist_amb0_cin => [:pdist_amb0, :cin]
  port :pdist_amb0_din0 => [:pdist_amb0, :din0]
  port :pdist_amb0_din1 => [:pdist_amb0, :din1]
  port [:pdist_amb0, :dout] => :pdist_amb0_dout
  port [:pdist_amb0, :cout] => :pdist_amb_cout0_fx3

  instance :pdist_amb1, FguFgdDpClaMacroWidth8
  port :pdist_amb1_cin => [:pdist_amb1, :cin]
  port :pdist_amb1_din0 => [:pdist_amb1, :din0]
  port :pdist_amb1_din1 => [:pdist_amb1, :din1]
  port [:pdist_amb1, :dout] => :pdist_amb1_dout
  port [:pdist_amb1, :cout] => :pdist_amb_cout1_fx3

  instance :pdist_amb2, FguFgdDpClaMacroWidth8
  port :pdist_amb2_cin => [:pdist_amb2, :cin]
  port :pdist_amb2_din0 => [:pdist_amb2, :din0]
  port :pdist_amb2_din1 => [:pdist_amb2, :din1]
  port [:pdist_amb2, :dout] => :pdist_amb2_dout
  port [:pdist_amb2, :cout] => :pdist_amb_cout2_fx3

  instance :pdist_amb3, FguFgdDpClaMacroWidth8
  port :pdist_amb3_cin => [:pdist_amb3, :cin]
  port :pdist_amb3_din0 => [:pdist_amb3, :din0]
  port :pdist_amb3_din1 => [:pdist_amb3, :din1]
  port [:pdist_amb3, :dout] => :pdist_amb3_dout
  port [:pdist_amb3, :cout] => :pdist_amb_cout3_fx3

  instance :pdist_amb4, FguFgdDpClaMacroWidth8
  port :pdist_amb4_cin => [:pdist_amb4, :cin]
  port :pdist_amb4_din0 => [:pdist_amb4, :din0]
  port :pdist_amb4_din1 => [:pdist_amb4, :din1]
  port [:pdist_amb4, :dout] => :pdist_amb4_dout
  port [:pdist_amb4, :cout] => :pdist_amb_cout4_fx3

  instance :pdist_amb5, FguFgdDpClaMacroWidth8
  port :pdist_amb5_cin => [:pdist_amb5, :cin]
  port :pdist_amb5_din0 => [:pdist_amb5, :din0]
  port :pdist_amb5_din1 => [:pdist_amb5, :din1]
  port [:pdist_amb5, :dout] => :pdist_amb5_dout
  port [:pdist_amb5, :cout] => :pdist_amb_cout5_fx3

  instance :pdist_amb6, FguFgdDpClaMacroWidth8
  port :pdist_amb6_cin => [:pdist_amb6, :cin]
  port :pdist_amb6_din0 => [:pdist_amb6, :din0]
  port :pdist_amb6_din1 => [:pdist_amb6, :din1]
  port [:pdist_amb6, :dout] => :pdist_amb6_dout
  port [:pdist_amb6, :cout] => :pdist_amb_cout6_fx3

  instance :pdist_amb7, FguFgdDpClaMacroWidth8
  port :pdist_amb7_cin => [:pdist_amb7, :cin]
  port :pdist_amb7_din0 => [:pdist_amb7, :din0]
  port :pdist_amb7_din1 => [:pdist_amb7, :din1]
  port [:pdist_amb7, :dout] => :pdist_amb7_dout
  port [:pdist_amb7, :cout] => :pdist_amb_cout7_fx3

  instance :pdist_bma0, FguFgdDpClaMacroWidth8
  port :pdist_bma0_cin => [:pdist_bma0, :cin]
  port :pdist_bma0_din0 => [:pdist_bma0, :din0]
  port :pdist_bma0_din1 => [:pdist_bma0, :din1]
  port [:pdist_bma0, :dout] => :pdist_bma0_dout
  port [:pdist_bma0, :cout] => :pdist_bma0_unused

  instance :pdist_bma1, FguFgdDpClaMacroWidth8
  port :pdist_bma1_cin => [:pdist_bma1, :cin]
  port :pdist_bma1_din0 => [:pdist_bma1, :din0]
  port :pdist_bma1_din1 => [:pdist_bma1, :din1]
  port [:pdist_bma1, :dout] => :pdist_bma1_dout
  port [:pdist_bma1, :cout] => :pdist_bma1_unused

  instance :pdist_bma2, FguFgdDpClaMacroWidth8
  port :pdist_bma2_cin => [:pdist_bma2, :cin]
  port :pdist_bma2_din0 => [:pdist_bma2, :din0]
  port :pdist_bma2_din1 => [:pdist_bma2, :din1]
  port [:pdist_bma2, :dout] => :pdist_bma2_dout
  port [:pdist_bma2, :cout] => :pdist_bma2_unused

  instance :pdist_bma3, FguFgdDpClaMacroWidth8
  port :pdist_bma3_cin => [:pdist_bma3, :cin]
  port :pdist_bma3_din0 => [:pdist_bma3, :din0]
  port :pdist_bma3_din1 => [:pdist_bma3, :din1]
  port [:pdist_bma3, :dout] => :pdist_bma3_dout
  port [:pdist_bma3, :cout] => :pdist_bma3_unused

  instance :pdist_bma4, FguFgdDpClaMacroWidth8
  port :pdist_bma4_cin => [:pdist_bma4, :cin]
  port :pdist_bma4_din0 => [:pdist_bma4, :din0]
  port :pdist_bma4_din1 => [:pdist_bma4, :din1]
  port [:pdist_bma4, :dout] => :pdist_bma4_dout
  port [:pdist_bma4, :cout] => :pdist_bma4_unused

  instance :pdist_bma5, FguFgdDpClaMacroWidth8
  port :pdist_bma5_cin => [:pdist_bma5, :cin]
  port :pdist_bma5_din0 => [:pdist_bma5, :din0]
  port :pdist_bma5_din1 => [:pdist_bma5, :din1]
  port [:pdist_bma5, :dout] => :pdist_bma5_dout
  port [:pdist_bma5, :cout] => :pdist_bma5_unused

  instance :pdist_bma6, FguFgdDpClaMacroWidth8
  port :pdist_bma6_cin => [:pdist_bma6, :cin]
  port :pdist_bma6_din0 => [:pdist_bma6, :din0]
  port :pdist_bma6_din1 => [:pdist_bma6, :din1]
  port [:pdist_bma6, :dout] => :pdist_bma6_dout
  port [:pdist_bma6, :cout] => :pdist_bma6_unused

  instance :pdist_bma7, FguFgdDpClaMacroWidth8
  port :pdist_bma7_cin => [:pdist_bma7, :cin]
  port :pdist_bma7_din0 => [:pdist_bma7, :din0]
  port :pdist_bma7_din1 => [:pdist_bma7, :din1]
  port [:pdist_bma7, :dout] => :pdist_bma7_dout
  port [:pdist_bma7, :cout] => :pdist_bma7_unused

  instance :pdist_mux0, FguFgdDpMuxMacroMuxAopePorts3Width8
  port :pdist_mux0_din0 => [:pdist_mux0, :din0]
  port :pdist_mux0_din1 => [:pdist_mux0, :din1]
  port :pdist_mux0_din2 => [:pdist_mux0, :din2]
  port :fgx_popc_fx3 => [:pdist_mux0, :sel0]
  port :pdist_amb_cout0_fx3 => [:pdist_mux0, :sel1]
  port [:pdist_mux0, :dout] => :pdist_mux0_dout

  instance :pdist_mux1, FguFgdDpMuxMacroMuxAopePorts3Width8
  port :pdist_mux1_din0 => [:pdist_mux1, :din0]
  port :pdist_mux1_din1 => [:pdist_mux1, :din1]
  port :pdist_mux1_din2 => [:pdist_mux1, :din2]
  port :fgx_popc_fx3 => [:pdist_mux1, :sel0]
  port :pdist_amb_cout1_fx3 => [:pdist_mux1, :sel1]
  port [:pdist_mux1, :dout] => :pdist_mux1_dout

  instance :pdist_mux2, FguFgdDpMuxMacroMuxAopePorts3Width8
  port :pdist_mux2_din0 => [:pdist_mux2, :din0]
  port :pdist_mux2_din1 => [:pdist_mux2, :din1]
  port :pdist_mux2_din2 => [:pdist_mux2, :din2]
  port :fgx_popc_fx3 => [:pdist_mux2, :sel0]
  port :pdist_amb_cout2_fx3 => [:pdist_mux2, :sel1]
  port [:pdist_mux2, :dout] => :pdist_mux2_dout

  instance :pdist_mux3, FguFgdDpMuxMacroMuxAopePorts3Width8
  port :pdist_mux3_din0 => [:pdist_mux3, :din0]
  port :pdist_mux3_din1 => [:pdist_mux3, :din1]
  port :pdist_mux3_din2 => [:pdist_mux3, :din2]
  port :fgx_popc_fx3 => [:pdist_mux3, :sel0]
  port :pdist_amb_cout3_fx3 => [:pdist_mux3, :sel1]
  port [:pdist_mux3, :dout] => :pdist_mux3_dout

  instance :pdist_mux4, FguFgdDpMuxMacroMuxAopePorts3Width8
  port :pdist_mux4_din0 => [:pdist_mux4, :din0]
  port :pdist_mux4_din1 => [:pdist_mux4, :din1]
  port :pdist_mux4_din2 => [:pdist_mux4, :din2]
  port :fgx_popc_fx3 => [:pdist_mux4, :sel0]
  port :pdist_amb_cout4_fx3 => [:pdist_mux4, :sel1]
  port [:pdist_mux4, :dout] => :pdist_mux4_dout

  instance :pdist_mux5, FguFgdDpMuxMacroMuxAopePorts3Width8
  port :pdist_mux5_din0 => [:pdist_mux5, :din0]
  port :pdist_mux5_din1 => [:pdist_mux5, :din1]
  port :pdist_mux5_din2 => [:pdist_mux5, :din2]
  port :fgx_popc_fx3 => [:pdist_mux5, :sel0]
  port :pdist_amb_cout5_fx3 => [:pdist_mux5, :sel1]
  port [:pdist_mux5, :dout] => :pdist_mux5_dout

  instance :pdist_mux6, FguFgdDpMuxMacroMuxAopePorts3Width8
  port :pdist_mux6_din0 => [:pdist_mux6, :din0]
  port :pdist_mux6_din1 => [:pdist_mux6, :din1]
  port :pdist_mux6_din2 => [:pdist_mux6, :din2]
  port :fgx_popc_fx3 => [:pdist_mux6, :sel0]
  port :pdist_amb_cout6_fx3 => [:pdist_mux6, :sel1]
  port [:pdist_mux6, :dout] => :pdist_mux6_dout

  instance :pdist_mux7, FguFgdDpMuxMacroMuxAopePorts3Width8
  port :pdist_mux7_din0 => [:pdist_mux7, :din0]
  port :pdist_mux7_din1 => [:pdist_mux7, :din1]
  port :pdist_mux7_din2 => [:pdist_mux7, :din2]
  port :fgx_popc_fx3 => [:pdist_mux7, :sel0]
  port :pdist_amb_cout7_fx3 => [:pdist_mux7, :sel1]
  port [:pdist_mux7, :dout] => :pdist_mux7_dout

  instance :pdist_42csa_0, FguFgdDpCsa42MacroWidth8
  port :pdist_42csa_0_i0 => [:pdist_42csa_0, :i0]
  port :pdist_42csa_0_i1 => [:pdist_42csa_0, :i1]
  port :pdist_42csa_0_i2 => [:pdist_42csa_0, :i2]
  port :pdist_42csa_0_i3 => [:pdist_42csa_0, :i3]
  port :pdist_42csa_0_cin => [:pdist_42csa_0, :cin]
  port [:pdist_42csa_0, :cout] => :pdist_42csa_cout0_fx3
  port [:pdist_42csa_0, :carry] => :pdist_42csa_0_carry
  port [:pdist_42csa_0, :sum] => :pdist_42csa_0_sum

  instance :pdist_42csa_1, FguFgdDpCsa42MacroWidth8
  port :pdist_42csa_1_i0 => [:pdist_42csa_1, :i0]
  port :pdist_42csa_1_i1 => [:pdist_42csa_1, :i1]
  port :pdist_42csa_1_i2 => [:pdist_42csa_1, :i2]
  port :pdist_42csa_1_i3 => [:pdist_42csa_1, :i3]
  port :pdist_42csa_1_cin => [:pdist_42csa_1, :cin]
  port [:pdist_42csa_1, :cout] => :pdist_42csa_cout1_fx3
  port [:pdist_42csa_1, :carry] => :pdist_42csa_1_carry
  port [:pdist_42csa_1, :sum] => :pdist_42csa_1_sum

  instance :fx4_rs1, FguFgdDpMsffMacroWidth48
  port :fx4_rs1_din => [:fx4_rs1, :din]
  port :l2clk => [:fx4_rs1, :clk]
  port :vis_clken => [:fx4_rs1, :en]
  port :se => [:fx4_rs1, :se]
  port :fx4_rs1_scanin => [:fx4_rs1, :scan_in]
  port :siclk => [:fx4_rs1, :siclk]
  port :soclk => [:fx4_rs1, :soclk]
  port :pce_ov => [:fx4_rs1, :pce_ov]
  port :stop => [:fx4_rs1, :stop]
  port [:fx4_rs1, :dout] => :fx4_rs1_dout
  port [:fx4_rs1, :scan_out] => :fx4_rs1_scanout

  instance :fx4_shift, FguFgdDpMsffMacroWidth50
  port :fx4_shift_din => [:fx4_shift, :din]
  port :l2clk => [:fx4_shift, :clk]
  port :vis_clken => [:fx4_shift, :en]
  port :se => [:fx4_shift, :se]
  port :fx4_shift_scanin => [:fx4_shift, :scan_in]
  port :siclk => [:fx4_shift, :siclk]
  port :soclk => [:fx4_shift, :soclk]
  port :pce_ov => [:fx4_shift, :pce_ov]
  port :stop => [:fx4_shift, :stop]
  port [:fx4_shift, :dout] => :fx4_shift_dout
  port [:fx4_shift, :scan_out] => :fx4_shift_scanout

  instance :fx4_clipa, FguFgdDpMsffMacroWidth62
  port :fx4_clipa_din => [:fx4_clipa, :din]
  port :l2clk => [:fx4_clipa, :clk]
  port :vis_clken => [:fx4_clipa, :en]
  port :se => [:fx4_clipa, :se]
  port :fx4_clipa_scanin => [:fx4_clipa, :scan_in]
  port :siclk => [:fx4_clipa, :siclk]
  port :soclk => [:fx4_clipa, :soclk]
  port :pce_ov => [:fx4_clipa, :pce_ov]
  port :stop => [:fx4_clipa, :stop]
  port [:fx4_clipa, :dout] => :fx4_clipa_dout
  port [:fx4_clipa, :scan_out] => :fx4_clipa_scanout

  instance :fx4_clipb, FguFgdDpMsffMacroWidth37
  port :fx4_clipb_din => [:fx4_clipb, :din]
  port :l2clk => [:fx4_clipb, :clk]
  port :vis_clken => [:fx4_clipb, :en]
  port :se => [:fx4_clipb, :se]
  port :fx4_clipb_scanin => [:fx4_clipb, :scan_in]
  port :siclk => [:fx4_clipb, :siclk]
  port :soclk => [:fx4_clipb, :soclk]
  port :pce_ov => [:fx4_clipb, :pce_ov]
  port :stop => [:fx4_clipb, :stop]
  port [:fx4_clipb, :dout] => :fx4_clipb_dout
  port [:fx4_clipb, :scan_out] => :fx4_clipb_scanout

  instance :fx4_pdist, FguFgdDpMsffMacroWidth34
  port :fx4_pdist_din => [:fx4_pdist, :din]
  port :l2clk => [:fx4_pdist, :clk]
  port :vis_clken => [:fx4_pdist, :en]
  port :se => [:fx4_pdist, :se]
  port :fx4_pdist_scanin => [:fx4_pdist, :scan_in]
  port :siclk => [:fx4_pdist, :siclk]
  port :soclk => [:fx4_pdist, :soclk]
  port :pce_ov => [:fx4_pdist, :pce_ov]
  port :stop => [:fx4_pdist, :stop]
  port [:fx4_pdist, :dout] => :fx4_pdist_dout
  port [:fx4_pdist, :scan_out] => :fx4_pdist_scanout

  instance :fx4_gsrtid, FguFgdDpMsffMacroStack32lWidth6
  port :fx4_gsrtid_din => [:fx4_gsrtid, :din]
  port :l2clk => [:fx4_gsrtid, :clk]
  port :vis_clken => [:fx4_gsrtid, :en]
  port :se => [:fx4_gsrtid, :se]
  port :fx4_gsrtid_scanin => [:fx4_gsrtid, :scan_in]
  port :siclk => [:fx4_gsrtid, :siclk]
  port :soclk => [:fx4_gsrtid, :soclk]
  port :pce_ov => [:fx4_gsrtid, :pce_ov]
  port :stop => [:fx4_gsrtid, :stop]
  port [:fx4_gsrtid, :dout] => :fx4_gsrtid_dout
  port [:fx4_gsrtid, :scan_out] => :fx4_gsrtid_scanout

  instance :fx4_gsr0mask, FguFgdDpMsffMacroMuxAopePorts2Stack32lWidth32
  port :gsr_mask_fx3 => [:fx4_gsr0mask, :din0]
  port :fx4_gsr0mask_din1 => [:fx4_gsr0mask, :din1]
  port :fx4_gsr0mask_sel0 => [:fx4_gsr0mask, :sel0]
  port :l2clk => [:fx4_gsr0mask, :clk]
  port :fx4_gsr0mask_en => [:fx4_gsr0mask, :en]
  port :lb_scan_en_wmr => [:fx4_gsr0mask, :se]
  port :fx4_gsr0mask_wmr_scanin => [:fx4_gsr0mask, :scan_in]
  port :spc_aclk_wmr => [:fx4_gsr0mask, :siclk]
  port :soclk => [:fx4_gsr0mask, :soclk]
  port :pce_ov => [:fx4_gsr0mask, :pce_ov]
  port :stop => [:fx4_gsr0mask, :stop]
  port [:fx4_gsr0mask, :dout] => :fx4_gsr0mask_dout
  port [:fx4_gsr0mask, :scan_out] => :fx4_gsr0mask_wmr_scanout

  instance :fx4_gsr1mask, FguFgdDpMsffMacroMuxAopePorts2Stack32lWidth32
  port :gsr_mask_fx3 => [:fx4_gsr1mask, :din0]
  port :fx4_gsr1mask_din1 => [:fx4_gsr1mask, :din1]
  port :fx4_gsr1mask_sel0 => [:fx4_gsr1mask, :sel0]
  port :l2clk => [:fx4_gsr1mask, :clk]
  port :fx4_gsr1mask_en => [:fx4_gsr1mask, :en]
  port :lb_scan_en_wmr => [:fx4_gsr1mask, :se]
  port :fx4_gsr1mask_wmr_scanin => [:fx4_gsr1mask, :scan_in]
  port :spc_aclk_wmr => [:fx4_gsr1mask, :siclk]
  port :soclk => [:fx4_gsr1mask, :soclk]
  port :pce_ov => [:fx4_gsr1mask, :pce_ov]
  port :stop => [:fx4_gsr1mask, :stop]
  port [:fx4_gsr1mask, :dout] => :fx4_gsr1mask_dout
  port [:fx4_gsr1mask, :scan_out] => :fx4_gsr1mask_wmr_scanout

  instance :fx4_gsr2mask, FguFgdDpMsffMacroMuxAopePorts2Stack32lWidth32
  port :gsr_mask_fx3 => [:fx4_gsr2mask, :din0]
  port :fx4_gsr2mask_din1 => [:fx4_gsr2mask, :din1]
  port :fx4_gsr2mask_sel0 => [:fx4_gsr2mask, :sel0]
  port :l2clk => [:fx4_gsr2mask, :clk]
  port :fx4_gsr2mask_en => [:fx4_gsr2mask, :en]
  port :lb_scan_en_wmr => [:fx4_gsr2mask, :se]
  port :fx4_gsr2mask_wmr_scanin => [:fx4_gsr2mask, :scan_in]
  port :spc_aclk_wmr => [:fx4_gsr2mask, :siclk]
  port :soclk => [:fx4_gsr2mask, :soclk]
  port :pce_ov => [:fx4_gsr2mask, :pce_ov]
  port :stop => [:fx4_gsr2mask, :stop]
  port [:fx4_gsr2mask, :dout] => :fx4_gsr2mask_dout
  port [:fx4_gsr2mask, :scan_out] => :fx4_gsr2mask_wmr_scanout

  instance :fx4_gsr3mask, FguFgdDpMsffMacroMuxAopePorts2Stack32lWidth32
  port :gsr_mask_fx3 => [:fx4_gsr3mask, :din0]
  port :fx4_gsr3mask_din1 => [:fx4_gsr3mask, :din1]
  port :fx4_gsr3mask_sel0 => [:fx4_gsr3mask, :sel0]
  port :l2clk => [:fx4_gsr3mask, :clk]
  port :fx4_gsr3mask_en => [:fx4_gsr3mask, :en]
  port :lb_scan_en_wmr => [:fx4_gsr3mask, :se]
  port :fx4_gsr3mask_wmr_scanin => [:fx4_gsr3mask, :scan_in]
  port :spc_aclk_wmr => [:fx4_gsr3mask, :siclk]
  port :soclk => [:fx4_gsr3mask, :soclk]
  port :pce_ov => [:fx4_gsr3mask, :pce_ov]
  port :stop => [:fx4_gsr3mask, :stop]
  port [:fx4_gsr3mask, :dout] => :fx4_gsr3mask_dout
  port [:fx4_gsr3mask, :scan_out] => :fx4_gsr3mask_wmr_scanout

  instance :fx4_gsr4mask, FguFgdDpMsffMacroMuxAopePorts2Stack32lWidth32
  port :gsr_mask_fx3 => [:fx4_gsr4mask, :din0]
  port :fx4_gsr4mask_din1 => [:fx4_gsr4mask, :din1]
  port :fx4_gsr4mask_sel0 => [:fx4_gsr4mask, :sel0]
  port :l2clk => [:fx4_gsr4mask, :clk]
  port :fx4_gsr4mask_en => [:fx4_gsr4mask, :en]
  port :lb_scan_en_wmr => [:fx4_gsr4mask, :se]
  port :fx4_gsr4mask_wmr_scanin => [:fx4_gsr4mask, :scan_in]
  port :spc_aclk_wmr => [:fx4_gsr4mask, :siclk]
  port :soclk => [:fx4_gsr4mask, :soclk]
  port :pce_ov => [:fx4_gsr4mask, :pce_ov]
  port :stop => [:fx4_gsr4mask, :stop]
  port [:fx4_gsr4mask, :dout] => :fx4_gsr4mask_dout
  port [:fx4_gsr4mask, :scan_out] => :fx4_gsr4mask_wmr_scanout

  instance :fx4_gsr5mask, FguFgdDpMsffMacroMuxAopePorts2Stack32lWidth32
  port :gsr_mask_fx3 => [:fx4_gsr5mask, :din0]
  port :fx4_gsr5mask_din1 => [:fx4_gsr5mask, :din1]
  port :fx4_gsr5mask_sel0 => [:fx4_gsr5mask, :sel0]
  port :l2clk => [:fx4_gsr5mask, :clk]
  port :fx4_gsr5mask_en => [:fx4_gsr5mask, :en]
  port :lb_scan_en_wmr => [:fx4_gsr5mask, :se]
  port :fx4_gsr5mask_wmr_scanin => [:fx4_gsr5mask, :scan_in]
  port :spc_aclk_wmr => [:fx4_gsr5mask, :siclk]
  port :soclk => [:fx4_gsr5mask, :soclk]
  port :pce_ov => [:fx4_gsr5mask, :pce_ov]
  port :stop => [:fx4_gsr5mask, :stop]
  port [:fx4_gsr5mask, :dout] => :fx4_gsr5mask_dout
  port [:fx4_gsr5mask, :scan_out] => :fx4_gsr5mask_wmr_scanout

  instance :fx4_gsr6mask, FguFgdDpMsffMacroMuxAopePorts2Stack32lWidth32
  port :gsr_mask_fx3 => [:fx4_gsr6mask, :din0]
  port :fx4_gsr6mask_din1 => [:fx4_gsr6mask, :din1]
  port :fx4_gsr6mask_sel0 => [:fx4_gsr6mask, :sel0]
  port :l2clk => [:fx4_gsr6mask, :clk]
  port :fx4_gsr6mask_en => [:fx4_gsr6mask, :en]
  port :lb_scan_en_wmr => [:fx4_gsr6mask, :se]
  port :fx4_gsr6mask_wmr_scanin => [:fx4_gsr6mask, :scan_in]
  port :spc_aclk_wmr => [:fx4_gsr6mask, :siclk]
  port :soclk => [:fx4_gsr6mask, :soclk]
  port :pce_ov => [:fx4_gsr6mask, :pce_ov]
  port :stop => [:fx4_gsr6mask, :stop]
  port [:fx4_gsr6mask, :dout] => :fx4_gsr6mask_dout
  port [:fx4_gsr6mask, :scan_out] => :fx4_gsr6mask_wmr_scanout

  instance :fx4_gsr7mask, FguFgdDpMsffMacroMuxAopePorts2Stack32lWidth32
  port :gsr_mask_fx3 => [:fx4_gsr7mask, :din0]
  port :fx4_gsr7mask_din1 => [:fx4_gsr7mask, :din1]
  port :fx4_gsr7mask_sel0 => [:fx4_gsr7mask, :sel0]
  port :l2clk => [:fx4_gsr7mask, :clk]
  port :fx4_gsr7mask_en => [:fx4_gsr7mask, :en]
  port :lb_scan_en_wmr => [:fx4_gsr7mask, :se]
  port :fx4_gsr7mask_wmr_scanin => [:fx4_gsr7mask, :scan_in]
  port :spc_aclk_wmr => [:fx4_gsr7mask, :siclk]
  port :soclk => [:fx4_gsr7mask, :soclk]
  port :pce_ov => [:fx4_gsr7mask, :pce_ov]
  port :stop => [:fx4_gsr7mask, :stop]
  port [:fx4_gsr7mask, :dout] => :fx4_gsr7mask_dout
  port [:fx4_gsr7mask, :scan_out] => :fx4_gsr7mask_wmr_scanout

  instance :mux_gsr, FguFgdDpMuxMacroMuxAodecPorts8Stack32lWidth32
  port :gsr0_mask_fx4 => [:mux_gsr, :din0]
  port :gsr1_mask_fx4 => [:mux_gsr, :din1]
  port :gsr2_mask_fx4 => [:mux_gsr, :din2]
  port :gsr3_mask_fx4 => [:mux_gsr, :din3]
  port :gsr4_mask_fx4 => [:mux_gsr, :din4]
  port :gsr5_mask_fx4 => [:mux_gsr, :din5]
  port :gsr6_mask_fx4 => [:mux_gsr, :din6]
  port :gsr7_mask_fx4 => [:mux_gsr, :din7]
  port :tid_fx3 => [:mux_gsr, :sel]
  port [:mux_gsr, :dout] => :mux_gsr_dout

  instance :buf_gsr, FguFgdDpBuffMacroStack32lWidth32
  port :gsr_mask_fx4 => [:buf_gsr, :din]
  port [:buf_gsr, :dout] => :buf_gsr_dout

  instance :muxtest_a_rep0, FguFgdDpBuffMacroDbuff48xStack32lWidth1
  port :tcu_muxtest => [:muxtest_a_rep0, :din]
  port [:muxtest_a_rep0, :dout] => :tcu_muxtest_a_rep0

  instance :mux_gsrasr, FguFgdDpMuxMacroMuxPgdecPorts8Stack32lWidth32
  port :gsr0_mask_fx4 => [:mux_gsrasr, :din0]
  port :gsr1_mask_fx4 => [:mux_gsrasr, :din1]
  port :gsr2_mask_fx4 => [:mux_gsrasr, :din2]
  port :gsr3_mask_fx4 => [:mux_gsrasr, :din3]
  port :gsr4_mask_fx4 => [:mux_gsrasr, :din4]
  port :gsr5_mask_fx4 => [:mux_gsrasr, :din5]
  port :gsr6_mask_fx4 => [:mux_gsrasr, :din6]
  port :gsr7_mask_fx4 => [:mux_gsrasr, :din7]
  port :gsr_asr_tid_fx3 => [:mux_gsrasr, :sel]
  port :tcu_muxtest_a_rep0 => [:mux_gsrasr, :muxtst]
  port :test => [:mux_gsrasr, :test]
  port [:mux_gsrasr, :dout] => :mux_gsrasr_dout

  instance :pack_cmp3, FguFgdDpZeroMacroWidth32
  port :pack_cmp3_din => [:pack_cmp3, :din]
  port [:pack_cmp3, :dout] => :pack_b01_gt255_fx4_

  instance :packfix_cmp3, FguFgdDpCmpMacroWidth32
  port :packfix_cmp3_din0 => [:packfix_cmp3, :din0]
  port :packfix_cmp3_din1 => [:packfix_cmp3, :din1]
  port [:packfix_cmp3, :dout] => :pack_b01_lt32768_fx4_

  instance :pack_cmp2, FguFgdDpZeroMacroWidth16
  port :pack_cmp2_din => [:pack_cmp2, :din]
  port [:pack_cmp2, :dout] => :pack_b23_gt255_fx4_

  instance :pack_cmp1, FguFgdDpZeroMacroWidth32
  port :pack_cmp1_din => [:pack_cmp1, :din]
  port [:pack_cmp1, :dout] => :pack_b45_gt255_fx4_

  instance :packfix_cmp1, FguFgdDpCmpMacroWidth32
  port :packfix_cmp1_din0 => [:packfix_cmp1, :din0]
  port :packfix_cmp1_din1 => [:packfix_cmp1, :din1]
  port [:packfix_cmp1, :dout] => :pack_b45_lt32768_fx4_

  instance :pack_cmp0, FguFgdDpZeroMacroWidth16
  port :pack_cmp0_din => [:pack_cmp0, :din]
  port [:pack_cmp0, :dout] => :pack_b67_gt255_fx4_

  instance :ipackcmp, FguFgdDpInvMacroWidth8
  port :ipackcmp_din => [:ipackcmp, :din]
  port [:ipackcmp, :dout] => :ipackcmp_dout

  instance :packsela, FguFgdDpAndMacroPorts3Width2
  port :packsela_din0 => [:packsela, :din0]
  port :packsela_din1 => [:packsela, :din1]
  port :packsela_din2 => [:packsela, :din2]
  port [:packsela, :dout] => :packsela_dout

  instance :packselb, FguFgdDpAndMacroPorts3Width2
  port :packselb_din0 => [:packselb, :din0]
  port :packselb_din1 => [:packselb, :din1]
  port :packselb_din2 => [:packselb, :din2]
  port [:packselb, :dout] => :packselb_dout

  instance :packselc, FguFgdDpMuxMacroBuffselNoneMuxAonpePorts2Width2
  port :packselc_din0 => [:packselc, :din0]
  port :fgx_pack16_fx4 => [:packselc, :sel0]
  port :packselc_din1 => [:packselc, :din1]
  port :fgx_pack32_fx4 => [:packselc, :sel1]
  port [:packselc, :dout] => :packselc_dout

  instance :pack_b0, FguFgdDpMuxMacroMuxAopePorts7Width8
  port :pack_b0_din0 => [:pack_b0, :din0]
  port :pack_b0_din1 => [:pack_b0, :din1]
  port :pack_b0_din2 => [:pack_b0, :din2]
  port :pack_b0_din3 => [:pack_b0, :din3]
  port :pack_b0_din4 => [:pack_b0, :din4]
  port :pack_b0_din5 => [:pack_b0, :din5]
  port :pack_b0_din6 => [:pack_b0, :din6]
  port :packfix_hi_lt32768_fx4 => [:pack_b0, :sel0]
  port :packfix_hi_gt32767_fx4 => [:pack_b0, :sel1]
  port :fgx_packfix_fx4 => [:pack_b0, :sel2]
  port :fgx_pack32_fx4 => [:pack_b0, :sel3]
  port :rs2_fx4_b63 => [:pack_b0, :sel4]
  port :pack_b01_gt255_fx4 => [:pack_b0, :sel5]
  port [:pack_b0, :dout] => :pack_b0_dout

  instance :pack_b1, FguFgdDpMuxMacroMuxAopePorts7Width8
  port :pack_b1_din0 => [:pack_b1, :din0]
  port :pack_b1_din1 => [:pack_b1, :din1]
  port :pack_b1_din2 => [:pack_b1, :din2]
  port :pack_b1_din3 => [:pack_b1, :din3]
  port :pack_b1_din4 => [:pack_b1, :din4]
  port :pack_b1_din5 => [:pack_b1, :din5]
  port :pack_b1_din6 => [:pack_b1, :din6]
  port :packfix_hi_lt32768_fx4 => [:pack_b1, :sel0]
  port :packfix_hi_gt32767_fx4 => [:pack_b1, :sel1]
  port :fgx_packfix_fx4 => [:pack_b1, :sel2]
  port :fgx_pack32_fx4 => [:pack_b1, :sel3]
  port :rs2_fx4_b47 => [:pack_b1, :sel4]
  port :pack_b23_gt255_fx4 => [:pack_b1, :sel5]
  port [:pack_b1, :dout] => :pack_b1_dout

  instance :pack_b2, FguFgdDpMuxMacroMuxAopePorts7Width8
  port :pack_b2_din0 => [:pack_b2, :din0]
  port :pack_b2_din1 => [:pack_b2, :din1]
  port :pack_b2_din2 => [:pack_b2, :din2]
  port :pack_b2_din3 => [:pack_b2, :din3]
  port :pack_b2_din4 => [:pack_b2, :din4]
  port :pack_b2_din5 => [:pack_b2, :din5]
  port :pack_b2_din6 => [:pack_b2, :din6]
  port :packfix_lo_lt32768_fx4 => [:pack_b2, :sel0]
  port :packfix_lo_gt32767_fx4 => [:pack_b2, :sel1]
  port :fgx_packfix_fx4 => [:pack_b2, :sel2]
  port :fgx_pack32_fx4 => [:pack_b2, :sel3]
  port :rs2_fx4_b31 => [:pack_b2, :sel4]
  port :pack_b45_gt255_fx4 => [:pack_b2, :sel5]
  port [:pack_b2, :dout] => :pack_b2_dout

  instance :pack_b3, FguFgdDpMuxMacroMuxAopePorts7Width8
  port :pack_b3_din0 => [:pack_b3, :din0]
  port :pack_b3_din1 => [:pack_b3, :din1]
  port :pack_b3_din2 => [:pack_b3, :din2]
  port :pack_b3_din3 => [:pack_b3, :din3]
  port :pack_b3_din4 => [:pack_b3, :din4]
  port :pack_b3_din5 => [:pack_b3, :din5]
  port :pack_b3_din6 => [:pack_b3, :din6]
  port :packfix_lo_lt32768_fx4 => [:pack_b3, :sel0]
  port :packfix_lo_gt32767_fx4 => [:pack_b3, :sel1]
  port :fgx_packfix_fx4 => [:pack_b3, :sel2]
  port :pack_b3_sign_fx4 => [:pack_b3, :sel3]
  port :pack_b3_gt255_fx4 => [:pack_b3, :sel4]
  port :fgx_pack32_fx4 => [:pack_b3, :sel5]
  port [:pack_b3, :dout] => :pack_b3_dout

  instance :pack_lo, FguFgdDpMuxMacroMuxAopePorts3Width8
  port :pack_lo_din0 => [:pack_lo, :din0]
  port :pack_lo_din1 => [:pack_lo, :din1]
  port :pack_lo_din2 => [:pack_lo, :din2]
  port :rs2_fx4_b31 => [:pack_lo, :sel0]
  port :pack_b45_gt255_fx4 => [:pack_lo, :sel1]
  port [:pack_lo, :dout] => :pack_lo_dout

  instance :pdist_42csa_2, FguFgdDpCsa42MacroWidth9
  port :pdist_42csa_2_i0 => [:pdist_42csa_2, :i0]
  port :pdist_42csa_2_i1 => [:pdist_42csa_2, :i1]
  port :pdist_42csa_2_i2 => [:pdist_42csa_2, :i2]
  port :pdist_42csa_2_i3 => [:pdist_42csa_2, :i3]
  port :pdist_42csa_2_cin => [:pdist_42csa_2, :cin]
  port [:pdist_42csa_2, :cout] => :pdist_42csa_cout2_fx4
  port [:pdist_42csa_2, :carry] => :pdist_42csa_2_carry
  port [:pdist_42csa_2, :sum] => :pdist_42csa_2_sum

  instance :pdist_32csa, FguFgdDpCsa32MacroWidth10
  port :pdist_32csa_i0 => [:pdist_32csa, :i0]
  port :pdist_32csa_i1 => [:pdist_32csa, :i1]
  port :pdist_32csa_i2 => [:pdist_32csa, :i2]
  port [:pdist_32csa, :carry] => :pdist_32csa_carry
  port [:pdist_32csa, :sum] => :pdist_32csa_sum

  instance :pdist_and, FguFgdDpAndMacroPorts2Width1
  port :pdist_and_din0 => [:pdist_and, :din0]
  port :fgx_pdist_fx4 => [:pdist_and, :din1]
  port [:pdist_and, :dout] => :q_pdist_rs3_fx3_b11

  instance :pdist_cla, FguFgdDpClaMacroWidth12
  port :pdist_cla_cin => [:pdist_cla, :cin]
  port :pdist_cla_din0 => [:pdist_cla, :din0]
  port :pdist_cla_din1 => [:pdist_cla, :din1]
  port [:pdist_cla, :dout] => :pdist_cla_dout
  port [:pdist_cla, :cout] => :pdist_cout_fx4

  instance :pdist_inc, FguFgdDpIncrementMacroWidth64
  port :pdist_inc_din => [:pdist_inc, :din]
  port :pdist_inc_cin => [:pdist_inc, :cin]
  port [:pdist_inc, :dout] => :pdist_inc_dout
  port [:pdist_inc, :cout] => :pdist_inc_cout

  instance :fx5_res, FguFgdDpMsffMacroMuxAopePorts5Width64
  port :fx5_res_din0 => [:fx5_res, :din0]
  port :pdist_sum_fx4 => [:fx5_res, :din1]
  port :fx5_res_din2 => [:fx5_res, :din2]
  port :fx5_res_din3 => [:fx5_res, :din3]
  port :simp_result_fx4 => [:fx5_res, :din4]
  port :fgx_pack_sel_fx4 => [:fx5_res, :sel0]
  port :pdist_cout_fx4 => [:fx5_res, :sel1]
  port :fgx_pdist_fx4 => [:fx5_res, :sel2]
  port :fgx_popc_fx4 => [:fx5_res, :sel3]
  port :l2clk => [:fx5_res, :clk]
  port :vis_clken => [:fx5_res, :en]
  port :se => [:fx5_res, :se]
  port :fx5_res_scanin => [:fx5_res, :scan_in]
  port :siclk => [:fx5_res, :siclk]
  port :soclk => [:fx5_res, :soclk]
  port :pce_ov => [:fx5_res, :pce_ov]
  port :stop => [:fx5_res, :stop]
  port [:fx5_res, :dout] => :fx5_res_dout
  port [:fx5_res, :scan_out] => :fx5_res_scanout

  instance :in_rng1_1f, FguFgdDpMsffMacroStack32lWidth32
  port :in_rng1_1f_din => [:in_rng1_1f, :din]
  port :l2clk => [:in_rng1_1f, :clk]
  port :coreon_clken => [:in_rng1_1f, :en]
  port :se => [:in_rng1_1f, :se]
  port :in_rng1_1f_scanin => [:in_rng1_1f, :scan_in]
  port :siclk => [:in_rng1_1f, :siclk]
  port :soclk => [:in_rng1_1f, :soclk]
  port :pce_ov => [:in_rng1_1f, :pce_ov]
  port :stop => [:in_rng1_1f, :stop]
  port [:in_rng1_1f, :dout] => :in_rng1_1f_dout
  port [:in_rng1_1f, :scan_out] => :in_rng1_1f_scanout

  instance :in_rng0_1f, FguFgdDpMsffMacroStack32lWidth32
  port :in_rng0_1f_din => [:in_rng0_1f, :din]
  port :l2clk => [:in_rng0_1f, :clk]
  port :coreon_clken => [:in_rng0_1f, :en]
  port :se => [:in_rng0_1f, :se]
  port :in_rng0_1f_scanin => [:in_rng0_1f, :scan_in]
  port :siclk => [:in_rng0_1f, :siclk]
  port :soclk => [:in_rng0_1f, :soclk]
  port :pce_ov => [:in_rng0_1f, :pce_ov]
  port :stop => [:in_rng0_1f, :stop]
  port [:in_rng0_1f, :dout] => :in_rng0_1f_dout
  port [:in_rng0_1f, :scan_out] => :in_rng0_1f_scanout

  instance :in_rng1_2f, FguFgdDpMsffMacroStack32lWidth32
  port :in_rng1_2f_din => [:in_rng1_2f, :din]
  port :l2clk => [:in_rng1_2f, :clk]
  port :asi_clken => [:in_rng1_2f, :en]
  port :se => [:in_rng1_2f, :se]
  port :in_rng1_2f_scanin => [:in_rng1_2f, :scan_in]
  port :siclk => [:in_rng1_2f, :siclk]
  port :soclk => [:in_rng1_2f, :soclk]
  port :pce_ov => [:in_rng1_2f, :pce_ov]
  port :stop => [:in_rng1_2f, :stop]
  port [:in_rng1_2f, :dout] => :in_rng1_2f_dout
  port [:in_rng1_2f, :scan_out] => :in_rng1_2f_scanout

  instance :in_rng0_2f, FguFgdDpMsffMacroStack32lWidth32
  port :in_rng0_2f_din => [:in_rng0_2f, :din]
  port :l2clk => [:in_rng0_2f, :clk]
  port :asi_clken => [:in_rng0_2f, :en]
  port :se => [:in_rng0_2f, :se]
  port :in_rng0_2f_scanin => [:in_rng0_2f, :scan_in]
  port :siclk => [:in_rng0_2f, :siclk]
  port :soclk => [:in_rng0_2f, :soclk]
  port :pce_ov => [:in_rng0_2f, :pce_ov]
  port :stop => [:in_rng0_2f, :stop]
  port [:in_rng0_2f, :dout] => :in_rng0_2f_dout
  port [:in_rng0_2f, :scan_out] => :in_rng0_2f_scanout

  instance :in_rng1_3f, FguFgdDpMsffMacroStack32lWidth32
  port :in_rng1_3f_din => [:in_rng1_3f, :din]
  port :l2clk => [:in_rng1_3f, :clk]
  port :asi_clken => [:in_rng1_3f, :en]
  port :se => [:in_rng1_3f, :se]
  port :in_rng1_3f_scanin => [:in_rng1_3f, :scan_in]
  port :siclk => [:in_rng1_3f, :siclk]
  port :soclk => [:in_rng1_3f, :soclk]
  port :pce_ov => [:in_rng1_3f, :pce_ov]
  port :stop => [:in_rng1_3f, :stop]
  port [:in_rng1_3f, :dout] => :in_rng1_3f_dout
  port [:in_rng1_3f, :scan_out] => :in_rng1_3f_scanout

  instance :in_rng0_3f, FguFgdDpMsffMacroStack32lWidth32
  port :in_rng0_3f_din => [:in_rng0_3f, :din]
  port :l2clk => [:in_rng0_3f, :clk]
  port :asi_clken => [:in_rng0_3f, :en]
  port :se => [:in_rng0_3f, :se]
  port :in_rng0_3f_scanin => [:in_rng0_3f, :scan_in]
  port :siclk => [:in_rng0_3f, :siclk]
  port :soclk => [:in_rng0_3f, :soclk]
  port :pce_ov => [:in_rng0_3f, :pce_ov]
  port :stop => [:in_rng0_3f, :stop]
  port [:in_rng0_3f, :dout] => :in_rng0_3f_dout
  port [:in_rng0_3f, :scan_out] => :in_rng0_3f_scanout

  instance :muxtest_b_rep0, FguFgdDpBuffMacroDbuff48xStack32lWidth1
  port :tcu_muxtest => [:muxtest_b_rep0, :din]
  port [:muxtest_b_rep0, :dout] => :tcu_muxtest_b_rep0

  instance :mux_rng1_3f, FguFgdDpMuxMacroMuxPgpePorts5Stack32lWidth31
  port :mux_rng1_3f_din0 => [:mux_rng1_3f, :din0]
  port :gsr_asr_mask_fx4 => [:mux_rng1_3f, :din1]
  port :mux_rng1_3f_din2 => [:mux_rng1_3f, :din2]
  port :mux_rng1_3f_din3 => [:mux_rng1_3f, :din3]
  port :mux_rng1_3f_din4 => [:mux_rng1_3f, :din4]
  port :fac_rng_rd_or_wr_3f => [:mux_rng1_3f, :sel0]
  port :fac_rng_rd_gsr_4f => [:mux_rng1_3f, :sel1]
  port :fac_rng_rd_fprs_4f => [:mux_rng1_3f, :sel2]
  port :fac_rng_rd_ecc_4f => [:mux_rng1_3f, :sel3]
  port :tcu_muxtest_b_rep0 => [:mux_rng1_3f, :muxtst]
  port :test => [:mux_rng1_3f, :test]
  port [:mux_rng1_3f, :dout] => :mux_rng1_3f_dout

  instance :muxtest_c_rep0, FguFgdDpBuffMacroDbuff48xStack32lWidth1
  port :tcu_muxtest => [:muxtest_c_rep0, :din]
  port [:muxtest_c_rep0, :dout] => :tcu_muxtest_c_rep0

  instance :mux_rng0_3f, FguFgdDpMuxMacroMuxPgpePorts4Stack32lWidth32
  port :mux_rng0_3f_din0 => [:mux_rng0_3f, :din0]
  port :mux_rng0_3f_din1 => [:mux_rng0_3f, :din1]
  port :mux_rng0_3f_din2 => [:mux_rng0_3f, :din2]
  port :mux_rng0_3f_din3 => [:mux_rng0_3f, :din3]
  port :fac_rng_rd_gsr_4f => [:mux_rng0_3f, :sel0]
  port :fac_rng_rd_fprs_4f => [:mux_rng0_3f, :sel1]
  port :fac_rng_rd_ecc_4f => [:mux_rng0_3f, :sel2]
  port :tcu_muxtest_c_rep0 => [:mux_rng0_3f, :muxtst]
  port :test => [:mux_rng0_3f, :test]
  port [:mux_rng0_3f, :dout] => :mux_rng0_3f_dout

  behavior do
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    fx2_rs1_scanin <= scan_in
    fx2_rs2_scanin <= fx2_rs1_scanout
    fx2_gsr_scanin <= fx2_rs2_scanout
    fx3_rs1_scanin <= fx2_gsr_scanout
    fx3_rs2_scanin <= fx3_rs1_scanout
    fx3_gsr_mask_scanin <= fx3_rs2_scanout
    fx3_popc_scanin <= fx3_gsr_mask_scanout
    fx3_ctl_scanin <= fx3_popc_scanout
    fx4_simp_scanin <= fx3_ctl_scanout
    fx4_rs1_scanin <= fx4_simp_scanout
    fx4_shift_scanin <= fx4_rs1_scanout
    fx4_clipa_scanin <= fx4_shift_scanout
    fx4_clipb_scanin <= fx4_clipa_scanout
    fx4_pdist_scanin <= fx4_clipb_scanout
    fx4_gsrtid_scanin <= fx4_pdist_scanout
    fx5_res_scanin <= fx4_gsrtid_scanout
    in_rng1_1f_scanin <= fx5_res_scanout
    in_rng0_1f_scanin <= in_rng1_1f_scanout
    in_rng1_2f_scanin <= in_rng0_1f_scanout
    in_rng0_2f_scanin <= in_rng1_2f_scanout
    in_rng1_3f_scanin <= in_rng0_2f_scanout
    in_rng0_3f_scanin <= in_rng1_3f_scanout
    scan_out <= in_rng0_3f_scanout
    fx4_gsr0mask_wmr_scanin <= wmr_scan_in
    fx4_gsr1mask_wmr_scanin <= fx4_gsr0mask_wmr_scanout
    fx4_gsr2mask_wmr_scanin <= fx4_gsr1mask_wmr_scanout
    fx4_gsr3mask_wmr_scanin <= fx4_gsr2mask_wmr_scanout
    fx4_gsr4mask_wmr_scanin <= fx4_gsr3mask_wmr_scanout
    fx4_gsr5mask_wmr_scanin <= fx4_gsr4mask_wmr_scanout
    fx4_gsr6mask_wmr_scanin <= fx4_gsr5mask_wmr_scanout
    fx4_gsr7mask_wmr_scanin <= fx4_gsr6mask_wmr_scanout
    wmr_scan_out <= fx4_gsr7mask_wmr_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    rs1_fx2 <= fx2_rs1_dout
    rs2_fx2 <= fx2_rs2_dout
    gsr_fx2 <= fx2_gsr_dout
    pdist_rs3_din0 <= rs2_fx2[11..0]
    pdist_rs3_din1 <= lit(0, width: 12)
    pdist_rs3_fx2 <= pdist_rs3_dout
    popc_b7a_i0 <= rs2_fx2[0]
    popc_b7a_i1 <= rs2_fx2[1]
    popc_b7a_i2 <= rs2_fx2[2]
    popc_b7a_i3 <= rs2_fx2[3]
    popc_b7a_cin <= lit(0, width: 1)
    popc_b7b_i0 <= rs2_fx2[4]
    popc_b7b_i1 <= rs2_fx2[5]
    popc_b7b_i2 <= rs2_fx2[6]
    popc_b7b_i3 <= rs2_fx2[7]
    popc_b7b_cin <= lit(0, width: 1)
    popc_b7c_cin <= lit(0, width: 1)
    popc_b7_cin <= lit(0, width: 1)
    popc_b7_din0 <= cat(lit(0, width: 1), popc_byte7c_carry_fx2, popc_byte7c_sum_fx2, popc_byte7a_sum_fx2)
    popc_b7_din1 <= cat(lit(0, width: 1), popc_byte7c_cout_fx2, lit(0, width: 1), popc_byte7b_sum_fx2)
    popc_byte7_sum_fx2 <= popc_b7_dout
    popc_b6a_i0 <= rs2_fx2[8]
    popc_b6a_i1 <= rs2_fx2[9]
    popc_b6a_i2 <= rs2_fx2[10]
    popc_b6a_i3 <= rs2_fx2[11]
    popc_b6a_cin <= lit(0, width: 1)
    popc_b6b_i0 <= rs2_fx2[12]
    popc_b6b_i1 <= rs2_fx2[13]
    popc_b6b_i2 <= rs2_fx2[14]
    popc_b6b_i3 <= rs2_fx2[15]
    popc_b6b_cin <= lit(0, width: 1)
    popc_b6c_cin <= lit(0, width: 1)
    popc_b6_cin <= lit(0, width: 1)
    popc_b6_din0 <= cat(lit(0, width: 1), popc_byte6c_carry_fx2, popc_byte6c_sum_fx2, popc_byte6a_sum_fx2)
    popc_b6_din1 <= cat(lit(0, width: 1), popc_byte6c_cout_fx2, lit(0, width: 1), popc_byte6b_sum_fx2)
    popc_byte6_sum_fx2 <= popc_b6_dout
    popc_b5a_i0 <= rs2_fx2[16]
    popc_b5a_i1 <= rs2_fx2[17]
    popc_b5a_i2 <= rs2_fx2[18]
    popc_b5a_i3 <= rs2_fx2[19]
    popc_b5a_cin <= lit(0, width: 1)
    popc_b5b_i0 <= rs2_fx2[20]
    popc_b5b_i1 <= rs2_fx2[21]
    popc_b5b_i2 <= rs2_fx2[22]
    popc_b5b_i3 <= rs2_fx2[23]
    popc_b5b_cin <= lit(0, width: 1)
    popc_b5c_cin <= lit(0, width: 1)
    popc_b5_cin <= lit(0, width: 1)
    popc_b5_din0 <= cat(lit(0, width: 1), popc_byte5c_carry_fx2, popc_byte5c_sum_fx2, popc_byte5a_sum_fx2)
    popc_b5_din1 <= cat(lit(0, width: 1), popc_byte5c_cout_fx2, lit(0, width: 1), popc_byte5b_sum_fx2)
    popc_byte5_sum_fx2 <= popc_b5_dout
    popc_b4a_i0 <= rs2_fx2[24]
    popc_b4a_i1 <= rs2_fx2[25]
    popc_b4a_i2 <= rs2_fx2[26]
    popc_b4a_i3 <= rs2_fx2[27]
    popc_b4a_cin <= lit(0, width: 1)
    popc_b4b_i0 <= rs2_fx2[28]
    popc_b4b_i1 <= rs2_fx2[29]
    popc_b4b_i2 <= rs2_fx2[30]
    popc_b4b_i3 <= rs2_fx2[31]
    popc_b4b_cin <= lit(0, width: 1)
    popc_b4c_cin <= lit(0, width: 1)
    popc_b4_cin <= lit(0, width: 1)
    popc_b4_din0 <= cat(lit(0, width: 1), popc_byte4c_carry_fx2, popc_byte4c_sum_fx2, popc_byte4a_sum_fx2)
    popc_b4_din1 <= cat(lit(0, width: 1), popc_byte4c_cout_fx2, lit(0, width: 1), popc_byte4b_sum_fx2)
    popc_byte4_sum_fx2 <= popc_b4_dout
    popc_b3a_i0 <= rs2_fx2[32]
    popc_b3a_i1 <= rs2_fx2[33]
    popc_b3a_i2 <= rs2_fx2[34]
    popc_b3a_i3 <= rs2_fx2[35]
    popc_b3a_cin <= lit(0, width: 1)
    popc_b3b_i0 <= rs2_fx2[36]
    popc_b3b_i1 <= rs2_fx2[37]
    popc_b3b_i2 <= rs2_fx2[38]
    popc_b3b_i3 <= rs2_fx2[39]
    popc_b3b_cin <= lit(0, width: 1)
    popc_b3c_cin <= lit(0, width: 1)
    popc_b3_cin <= lit(0, width: 1)
    popc_b3_din0 <= cat(lit(0, width: 1), popc_byte3c_carry_fx2, popc_byte3c_sum_fx2, popc_byte3a_sum_fx2)
    popc_b3_din1 <= cat(lit(0, width: 1), popc_byte3c_cout_fx2, lit(0, width: 1), popc_byte3b_sum_fx2)
    popc_byte3_sum_fx2 <= popc_b3_dout
    popc_b2a_i0 <= rs2_fx2[40]
    popc_b2a_i1 <= rs2_fx2[41]
    popc_b2a_i2 <= rs2_fx2[42]
    popc_b2a_i3 <= rs2_fx2[43]
    popc_b2a_cin <= lit(0, width: 1)
    popc_b2b_i0 <= rs2_fx2[44]
    popc_b2b_i1 <= rs2_fx2[45]
    popc_b2b_i2 <= rs2_fx2[46]
    popc_b2b_i3 <= rs2_fx2[47]
    popc_b2b_cin <= lit(0, width: 1)
    popc_b2c_cin <= lit(0, width: 1)
    popc_b2_cin <= lit(0, width: 1)
    popc_b2_din0 <= cat(lit(0, width: 1), popc_byte2c_carry_fx2, popc_byte2c_sum_fx2, popc_byte2a_sum_fx2)
    popc_b2_din1 <= cat(lit(0, width: 1), popc_byte2c_cout_fx2, lit(0, width: 1), popc_byte2b_sum_fx2)
    popc_byte2_sum_fx2 <= popc_b2_dout
    popc_b1a_i0 <= rs2_fx2[48]
    popc_b1a_i1 <= rs2_fx2[49]
    popc_b1a_i2 <= rs2_fx2[50]
    popc_b1a_i3 <= rs2_fx2[51]
    popc_b1a_cin <= lit(0, width: 1)
    popc_b1b_i0 <= rs2_fx2[52]
    popc_b1b_i1 <= rs2_fx2[53]
    popc_b1b_i2 <= rs2_fx2[54]
    popc_b1b_i3 <= rs2_fx2[55]
    popc_b1b_cin <= lit(0, width: 1)
    popc_b1c_cin <= lit(0, width: 1)
    popc_b1_cin <= lit(0, width: 1)
    popc_b1_din0 <= cat(lit(0, width: 1), popc_byte1c_carry_fx2, popc_byte1c_sum_fx2, popc_byte1a_sum_fx2)
    popc_b1_din1 <= cat(lit(0, width: 1), popc_byte1c_cout_fx2, lit(0, width: 1), popc_byte1b_sum_fx2)
    popc_byte1_sum_fx2 <= popc_b1_dout
    popc_b0a_i0 <= rs2_fx2[56]
    popc_b0a_i1 <= rs2_fx2[57]
    popc_b0a_i2 <= rs2_fx2[58]
    popc_b0a_i3 <= rs2_fx2[59]
    popc_b0a_cin <= lit(0, width: 1)
    popc_b0b_i0 <= rs2_fx2[60]
    popc_b0b_i1 <= rs2_fx2[61]
    popc_b0b_i2 <= rs2_fx2[62]
    popc_b0b_i3 <= rs2_fx2[63]
    popc_b0b_cin <= lit(0, width: 1)
    popc_b0c_cin <= lit(0, width: 1)
    popc_b0_cin <= lit(0, width: 1)
    popc_b0_din0 <= cat(lit(0, width: 1), popc_byte0c_carry_fx2, popc_byte0c_sum_fx2, popc_byte0a_sum_fx2)
    popc_b0_din1 <= cat(lit(0, width: 1), popc_byte0c_cout_fx2, lit(0, width: 1), popc_byte0b_sum_fx2)
    popc_byte0_sum_fx2 <= popc_b0_dout
    rs1_fx3 <= fx3_rs1_dout
    rs10_fx3 <= buf_rs1_dout
    rs2_fx3 <= fx3_rs2_dout
    rs20_fx3 <= buf_rs2_dout
    gsr_mask_fx3 <= fx3_gsr_mask_dout
    fx3_popc_din <= cat(
      popc_byte0_sum_fx2, popc_byte1_sum_fx2, popc_byte2_sum_fx2, popc_byte3_sum_fx2,
      popc_byte4_sum_fx2, popc_byte5_sum_fx2, popc_byte6_sum_fx2, popc_byte7_sum_fx2
    )
    popc_byte7_sum_fx3 <= fx3_popc_dout[3..0]
    popc_byte6_sum_fx3 <= fx3_popc_dout[7..4]
    popc_byte5_sum_fx3 <= fx3_popc_dout[11..8]
    popc_byte4_sum_fx3 <= fx3_popc_dout[15..12]
    popc_byte3_sum_fx3 <= fx3_popc_dout[19..16]
    popc_byte2_sum_fx3 <= fx3_popc_dout[23..20]
    popc_byte1_sum_fx3 <= fx3_popc_dout[27..24]
    popc_byte0_sum_fx3 <= fx3_popc_dout[31..28]
    fx3_ctl_din <= cat(
      fac_fgx_abs_fx2, fac_fgx_neg_fx2, fac_fgx_logical_fx2, fac_fgx_expand_fx2, fac_fgx_merge_fx2,
      fac_fgx_align_fx2, fac_fgx_shuffle_fx2, fac_fgx_pack16_fx2, fac_fgx_pack32_fx2,
      fac_fgx_packfix_fx2, fac_fgx_pdist_fx1, fgx_pdist_fx2, fac_fgx_popc_fx2, fac_fgx_pack_sel_fx2,
      fac_opf_fx2, fgx_pdist_fx3, fgx_popc_fx3, fgx_pack_sel_fx3, pdist_rs3_fx2
    )
    pdist_rs3_fx3 <= fx3_ctl_dout[11..0]
    fgx_pack_sel_fx4 <= fx3_ctl_dout[12]
    fgx_popc_fx4 <= fx3_ctl_dout[13]
    fgx_pdist_fx4 <= fx3_ctl_dout[14]
    opf_fx3 <= fx3_ctl_dout[18..15]
    fgx_pack_sel_fx3 <= fx3_ctl_dout[19]
    fgx_popc_fx3 <= fx3_ctl_dout[20]
    fgx_pdist_fx3 <= fx3_ctl_dout[21]
    fgx_pdist_fx2 <= fx3_ctl_dout[22]
    fgx_packfix_fx3 <= fx3_ctl_dout[23]
    fgx_pack32_fx3 <= fx3_ctl_dout[24]
    fgx_pack16_fx3 <= fx3_ctl_dout[25]
    fgx_shuffle_fx3 <= fx3_ctl_dout[26]
    fgx_align_fx3 <= fx3_ctl_dout[27]
    fgx_merge_fx3 <= fx3_ctl_dout[28]
    fgx_expand_fx3 <= fx3_ctl_dout[29]
    fgx_logical_fx3 <= fx3_ctl_dout[30]
    fgx_neg_fx3 <= fx3_ctl_dout[31]
    fgx_abs_fx3 <= fx3_ctl_dout[32]
    rs101_fx3 <= buf_rs101_dout
    rs201_fx3 <= buf_rs201_dout
    rs201_fx3_ <= inv_rs2_dout
    rs101_fx3_ <= inv_rs1_dout
    buf_opf_din <= cat(opf_fx3, opf_fx3)
    opf0_fx3 <= buf_opf_dout[3..0]
    opf1_fx3 <= buf_opf_dout[7..4]
    log_00_din2 <= cat(opf1_fx3[0].replicate(32), opf0_fx3[0].replicate(32))
    logical_int0_fx3 <= log_00_dout
    log_01_din2 <= cat(opf1_fx3[2].replicate(32), opf0_fx3[2].replicate(32))
    logical_int1_fx3 <= log_01_dout
    log_02_din2 <= cat(opf1_fx3[1].replicate(32), opf0_fx3[1].replicate(32))
    logical_int2_fx3 <= log_02_dout
    log_03_din2 <= cat(opf1_fx3[3].replicate(32), opf0_fx3[3].replicate(32))
    logical_int3_fx3 <= log_03_dout
    logical_result_fx3 <= log_04_dout
    shuf1_b0_din0 <= rs10_fx3[63..56]
    shuf1_b0_din1 <= rs10_fx3[55..48]
    shuf1_b0_din2 <= rs10_fx3[47..40]
    shuf1_b0_din3 <= rs10_fx3[39..32]
    shuf1_b0_din4 <= rs10_fx3[31..24]
    shuf1_b0_din5 <= rs10_fx3[23..16]
    shuf1_b0_din6 <= rs10_fx3[15..8]
    shuf1_b0_din7 <= rs10_fx3[7..0]
    shuf1_b0_sel <= gsr_mask0_fx4[30..28]
    shuf1_b1_din0 <= rs10_fx3[63..56]
    shuf1_b1_din1 <= rs10_fx3[55..48]
    shuf1_b1_din2 <= rs10_fx3[47..40]
    shuf1_b1_din3 <= rs10_fx3[39..32]
    shuf1_b1_din4 <= rs10_fx3[31..24]
    shuf1_b1_din5 <= rs10_fx3[23..16]
    shuf1_b1_din6 <= rs10_fx3[15..8]
    shuf1_b1_din7 <= rs10_fx3[7..0]
    shuf1_b1_sel <= gsr_mask0_fx4[26..24]
    shuf1_b2_din0 <= rs10_fx3[63..56]
    shuf1_b2_din1 <= rs10_fx3[55..48]
    shuf1_b2_din2 <= rs10_fx3[47..40]
    shuf1_b2_din3 <= rs10_fx3[39..32]
    shuf1_b2_din4 <= rs10_fx3[31..24]
    shuf1_b2_din5 <= rs10_fx3[23..16]
    shuf1_b2_din6 <= rs10_fx3[15..8]
    shuf1_b2_din7 <= rs10_fx3[7..0]
    shuf1_b2_sel <= gsr_mask0_fx4[22..20]
    shuf1_b3_din0 <= rs10_fx3[63..56]
    shuf1_b3_din1 <= rs10_fx3[55..48]
    shuf1_b3_din2 <= rs10_fx3[47..40]
    shuf1_b3_din3 <= rs10_fx3[39..32]
    shuf1_b3_din4 <= rs10_fx3[31..24]
    shuf1_b3_din5 <= rs10_fx3[23..16]
    shuf1_b3_din6 <= rs10_fx3[15..8]
    shuf1_b3_din7 <= rs10_fx3[7..0]
    shuf1_b3_sel <= gsr_mask0_fx4[18..16]
    shuf1_b4_din0 <= rs10_fx3[63..56]
    shuf1_b4_din1 <= rs10_fx3[55..48]
    shuf1_b4_din2 <= rs10_fx3[47..40]
    shuf1_b4_din3 <= rs10_fx3[39..32]
    shuf1_b4_din4 <= rs10_fx3[31..24]
    shuf1_b4_din5 <= rs10_fx3[23..16]
    shuf1_b4_din6 <= rs10_fx3[15..8]
    shuf1_b4_din7 <= rs10_fx3[7..0]
    shuf1_b4_sel <= gsr_mask0_fx4[14..12]
    shuf1_b5_din0 <= rs10_fx3[63..56]
    shuf1_b5_din1 <= rs10_fx3[55..48]
    shuf1_b5_din2 <= rs10_fx3[47..40]
    shuf1_b5_din3 <= rs10_fx3[39..32]
    shuf1_b5_din4 <= rs10_fx3[31..24]
    shuf1_b5_din5 <= rs10_fx3[23..16]
    shuf1_b5_din6 <= rs10_fx3[15..8]
    shuf1_b5_din7 <= rs10_fx3[7..0]
    shuf1_b5_sel <= gsr_mask0_fx4[10..8]
    shuf1_b6_din0 <= rs10_fx3[63..56]
    shuf1_b6_din1 <= rs10_fx3[55..48]
    shuf1_b6_din2 <= rs10_fx3[47..40]
    shuf1_b6_din3 <= rs10_fx3[39..32]
    shuf1_b6_din4 <= rs10_fx3[31..24]
    shuf1_b6_din5 <= rs10_fx3[23..16]
    shuf1_b6_din6 <= rs10_fx3[15..8]
    shuf1_b6_din7 <= rs10_fx3[7..0]
    shuf1_b6_sel <= gsr_mask0_fx4[6..4]
    shuf1_b7_din0 <= rs10_fx3[63..56]
    shuf1_b7_din1 <= rs10_fx3[55..48]
    shuf1_b7_din2 <= rs10_fx3[47..40]
    shuf1_b7_din3 <= rs10_fx3[39..32]
    shuf1_b7_din4 <= rs10_fx3[31..24]
    shuf1_b7_din5 <= rs10_fx3[23..16]
    shuf1_b7_din6 <= rs10_fx3[15..8]
    shuf1_b7_din7 <= rs10_fx3[7..0]
    shuf1_b7_sel <= gsr_mask0_fx4[2..0]
    shuf2_b0_din0 <= rs20_fx3[63..56]
    shuf2_b0_din1 <= rs20_fx3[55..48]
    shuf2_b0_din2 <= rs20_fx3[47..40]
    shuf2_b0_din3 <= rs20_fx3[39..32]
    shuf2_b0_din4 <= rs20_fx3[31..24]
    shuf2_b0_din5 <= rs20_fx3[23..16]
    shuf2_b0_din6 <= rs20_fx3[15..8]
    shuf2_b0_din7 <= rs20_fx3[7..0]
    shuf2_b0_sel <= gsr_mask0_fx4[30..28]
    shuf2_b1_din0 <= rs20_fx3[63..56]
    shuf2_b1_din1 <= rs20_fx3[55..48]
    shuf2_b1_din2 <= rs20_fx3[47..40]
    shuf2_b1_din3 <= rs20_fx3[39..32]
    shuf2_b1_din4 <= rs20_fx3[31..24]
    shuf2_b1_din5 <= rs20_fx3[23..16]
    shuf2_b1_din6 <= rs20_fx3[15..8]
    shuf2_b1_din7 <= rs20_fx3[7..0]
    shuf2_b1_sel <= gsr_mask0_fx4[26..24]
    shuf2_b2_din0 <= rs20_fx3[63..56]
    shuf2_b2_din1 <= rs20_fx3[55..48]
    shuf2_b2_din2 <= rs20_fx3[47..40]
    shuf2_b2_din3 <= rs20_fx3[39..32]
    shuf2_b2_din4 <= rs20_fx3[31..24]
    shuf2_b2_din5 <= rs20_fx3[23..16]
    shuf2_b2_din6 <= rs20_fx3[15..8]
    shuf2_b2_din7 <= rs20_fx3[7..0]
    shuf2_b2_sel <= gsr_mask0_fx4[22..20]
    shuf2_b3_din0 <= rs20_fx3[63..56]
    shuf2_b3_din1 <= rs20_fx3[55..48]
    shuf2_b3_din2 <= rs20_fx3[47..40]
    shuf2_b3_din3 <= rs20_fx3[39..32]
    shuf2_b3_din4 <= rs20_fx3[31..24]
    shuf2_b3_din5 <= rs20_fx3[23..16]
    shuf2_b3_din6 <= rs20_fx3[15..8]
    shuf2_b3_din7 <= rs20_fx3[7..0]
    shuf2_b3_sel <= gsr_mask0_fx4[18..16]
    shuf2_b4_din0 <= rs20_fx3[63..56]
    shuf2_b4_din1 <= rs20_fx3[55..48]
    shuf2_b4_din2 <= rs20_fx3[47..40]
    shuf2_b4_din3 <= rs20_fx3[39..32]
    shuf2_b4_din4 <= rs20_fx3[31..24]
    shuf2_b4_din5 <= rs20_fx3[23..16]
    shuf2_b4_din6 <= rs20_fx3[15..8]
    shuf2_b4_din7 <= rs20_fx3[7..0]
    shuf2_b4_sel <= gsr_mask0_fx4[14..12]
    shuf2_b5_din0 <= rs20_fx3[63..56]
    shuf2_b5_din1 <= rs20_fx3[55..48]
    shuf2_b5_din2 <= rs20_fx3[47..40]
    shuf2_b5_din3 <= rs20_fx3[39..32]
    shuf2_b5_din4 <= rs20_fx3[31..24]
    shuf2_b5_din5 <= rs20_fx3[23..16]
    shuf2_b5_din6 <= rs20_fx3[15..8]
    shuf2_b5_din7 <= rs20_fx3[7..0]
    shuf2_b5_sel <= gsr_mask0_fx4[10..8]
    shuf2_b6_din0 <= rs20_fx3[63..56]
    shuf2_b6_din1 <= rs20_fx3[55..48]
    shuf2_b6_din2 <= rs20_fx3[47..40]
    shuf2_b6_din3 <= rs20_fx3[39..32]
    shuf2_b6_din4 <= rs20_fx3[31..24]
    shuf2_b6_din5 <= rs20_fx3[23..16]
    shuf2_b6_din6 <= rs20_fx3[15..8]
    shuf2_b6_din7 <= rs20_fx3[7..0]
    shuf2_b6_sel <= gsr_mask0_fx4[6..4]
    shuf2_b7_din0 <= rs20_fx3[63..56]
    shuf2_b7_din1 <= rs20_fx3[55..48]
    shuf2_b7_din2 <= rs20_fx3[47..40]
    shuf2_b7_din3 <= rs20_fx3[39..32]
    shuf2_b7_din4 <= rs20_fx3[31..24]
    shuf2_b7_din5 <= rs20_fx3[23..16]
    shuf2_b7_din6 <= rs20_fx3[15..8]
    shuf2_b7_din7 <= rs20_fx3[7..0]
    shuf2_b7_sel <= gsr_mask0_fx4[2..0]
    bres_b0_din0 <= shuf2_b0_dout
    bres_b0_din1 <= shuf1_b0_dout
    bres_b0_sel0 <= gsr_mask0_fx4[31]
    bres_b1_din0 <= shuf2_b1_dout
    bres_b1_din1 <= shuf1_b1_dout
    bres_b1_sel0 <= gsr_mask0_fx4[27]
    bres_b2_din0 <= shuf2_b2_dout
    bres_b2_din1 <= shuf1_b2_dout
    bres_b2_sel0 <= gsr_mask0_fx4[23]
    bres_b3_din0 <= shuf2_b3_dout
    bres_b3_din1 <= shuf1_b3_dout
    bres_b3_sel0 <= gsr_mask0_fx4[19]
    bres_b4_din0 <= shuf2_b4_dout
    bres_b4_din1 <= shuf1_b4_dout
    bres_b4_sel0 <= gsr_mask0_fx4[15]
    bres_b5_din0 <= shuf2_b5_dout
    bres_b5_din1 <= shuf1_b5_dout
    bres_b5_sel0 <= gsr_mask0_fx4[11]
    bres_b6_din0 <= shuf2_b6_dout
    bres_b6_din1 <= shuf1_b6_dout
    bres_b6_sel0 <= gsr_mask0_fx4[7]
    bres_b7_din0 <= shuf2_b7_dout
    bres_b7_din1 <= shuf1_b7_dout
    bres_b7_sel0 <= gsr_mask0_fx4[3]
    align_din1 <= cat(rs10_fx3[55..0], rs20_fx3[63..56])
    align_din2 <= cat(rs10_fx3[47..0], rs20_fx3[63..48])
    align_din3 <= cat(rs10_fx3[39..0], rs20_fx3[63..40])
    align_din4 <= cat(rs10_fx3[31..0], rs20_fx3[63..32])
    align_din5 <= cat(rs10_fx3[23..0], rs20_fx3[63..24])
    align_din6 <= cat(rs10_fx3[15..0], rs20_fx3[63..16])
    align_din7 <= cat(rs10_fx3[7..0], rs20_fx3[63..8])
    align_result_fx3 <= align_dout
    sign63a_din1 <= rs20_fx3[63]
    fx4_simp_din1 <= cat(
      lit(0, width: 4), rs201_fx3[63..56], lit(0, width: 4), lit(0, width: 4), rs201_fx3[55..48],
      lit(0, width: 4), lit(0, width: 4), rs201_fx3[47..40], lit(0, width: 4), lit(0, width: 4),
      rs201_fx3[39..32], lit(0, width: 4)
    )
    fx4_simp_din2 <= cat(
      rs101_fx3[63..56], rs201_fx3[63..56], rs101_fx3[55..48], rs201_fx3[55..48], rs101_fx3[47..40],
      rs201_fx3[47..40], rs101_fx3[39..32], rs201_fx3[39..32]
    )
    fx4_simp_din5 <= cat(rs2_sign63_res_fx3, rs201_fx3[62..0])
    simp_result_fx4 <= fx4_simp_dout
    gsr4_din0 <= fpc_gsr_scale_fx4[4]
    pack_16_d3d2_din0 <= rs201_fx3[63..32]
    pack_16_d3d2_din1 <= cat(rs201_fx3[47..32], lit(0, width: 16))
    gate16d3_din0 <= pack_16_d3d2_dout[15..4]
    gate16d3_din1 <= fgx_pack16_fx3_.replicate(12)
    pack_04_d3_din0 <= pack_16_d3d2_dout[31..16]
    pack_04_d3_din1 <= cat(pack_16_d3d2_dout[27..16], gate16d3_dout[11..8])
    pack_04_d3_din2 <= cat(pack_16_d3d2_dout[23..16], gate16d3_dout[11..4])
    pack_04_d3_din3 <= cat(pack_16_d3d2_dout[19..16], gate16d3_dout)
    pack_04_d3_sel <= fpc_gsr_scale_fx4[3..2]
    gate04d3_din0 <= pack_04_d2_dout[15..13]
    gate04d3_din1 <= fgx_pack16_fx3_.replicate(3)
    pack_01_d3_din0 <= pack_04_d3_dout
    pack_01_d3_din1 <= cat(pack_04_d3_dout[14..0], gate04d3_dout[2])
    pack_01_d3_din2 <= cat(pack_04_d3_dout[13..0], gate04d3_dout[2..1])
    pack_01_d3_din3 <= cat(pack_04_d3_dout[12..0], gate04d3_dout)
    pack_01_d3_sel <= fpc_gsr_scale_fx4[1..0]
    pack_04_d2_din0 <= pack_16_d3d2_dout[15..0]
    pack_04_d2_din1 <= cat(pack_16_d3d2_dout[11..0], lit(0, width: 4))
    pack_04_d2_din2 <= cat(pack_16_d3d2_dout[7..0], lit(0, width: 8))
    pack_04_d2_din3 <= cat(pack_16_d3d2_dout[3..0], lit(0, width: 12))
    pack_04_d2_sel <= fpc_gsr_scale_fx4[3..2]
    pack_01_d2_din0 <= pack_04_d2_dout
    pack_01_d2_din1 <= cat(pack_04_d2_dout[14..0], lit(0, width: 1))
    pack_01_d2_din2 <= cat(pack_04_d2_dout[13..0], lit(0, width: 2))
    pack_01_d2_din3 <= cat(pack_04_d2_dout[12..0], lit(0, width: 3))
    pack_01_d2_sel <= fpc_gsr_scale_fx4[1..0]
    pack_01_d2_unused <= pack_01_d2_dout[6..0]
    pack_16_d1d0_din0 <= rs201_fx3[31..0]
    pack_16_d1d0_din1 <= cat(rs201_fx3[15..0], lit(0, width: 16))
    gate16d1_din0 <= pack_16_d1d0_dout[15..4]
    gate16d1_din1 <= fgx_pack16_fx3_.replicate(12)
    pack_04_d1_din0 <= pack_16_d1d0_dout[31..16]
    pack_04_d1_din1 <= cat(pack_16_d1d0_dout[27..16], gate16d1_dout[11..8])
    pack_04_d1_din2 <= cat(pack_16_d1d0_dout[23..16], gate16d1_dout[11..4])
    pack_04_d1_din3 <= cat(pack_16_d1d0_dout[19..16], gate16d1_dout)
    pack_04_d1_sel <= fpc_gsr_scale_fx4[3..2]
    gate04d1_din0 <= pack_04_d0_dout[15..13]
    gate04d1_din1 <= fgx_pack16_fx3_.replicate(3)
    pack_01_d1_din0 <= pack_04_d1_dout
    pack_01_d1_din1 <= cat(pack_04_d1_dout[14..0], gate04d1_dout[2])
    pack_01_d1_din2 <= cat(pack_04_d1_dout[13..0], gate04d1_dout[2..1])
    pack_01_d1_din3 <= cat(pack_04_d1_dout[12..0], gate04d1_dout)
    pack_01_d1_sel <= fpc_gsr_scale_fx4[1..0]
    pack_04_d0_din0 <= pack_16_d1d0_dout[15..0]
    pack_04_d0_din1 <= cat(pack_16_d1d0_dout[11..0], lit(0, width: 4))
    pack_04_d0_din2 <= cat(pack_16_d1d0_dout[7..0], lit(0, width: 8))
    pack_04_d0_din3 <= cat(pack_16_d1d0_dout[3..0], lit(0, width: 12))
    pack_04_d0_sel <= fpc_gsr_scale_fx4[3..2]
    pack_01_d0_din0 <= pack_04_d0_dout
    pack_01_d0_din1 <= cat(pack_04_d0_dout[14..0], lit(0, width: 1))
    pack_01_d0_din2 <= cat(pack_04_d0_dout[13..0], lit(0, width: 2))
    pack_01_d0_din3 <= cat(pack_04_d0_dout[12..0], lit(0, width: 3))
    pack_01_d0_sel <= fpc_gsr_scale_fx4[1..0]
    pack_01_d0_unused <= pack_01_d0_dout[6..0]
    packsign63_din0 <= rs201_fx3[63]
    pack_16_c3c2_din0 <= pack_sign63_fx3.replicate(16)
    pack_16_c3c2_din1 <= rs201_fx3[63..48]
    clip16_c3_fx3 <= pack_16_c3c2_dout
    pack_04_c3_din0 <= cat(pack_sign63_fx3.replicate(12), clip16_c3_fx3)
    pack_04_c3_din1 <= cat(pack_sign63_fx3.replicate(8), clip16_c3_fx3, pack_16_d3d2_dout[31..28])
    pack_04_c3_din2 <= cat(pack_sign63_fx3.replicate(4), clip16_c3_fx3, pack_16_d3d2_dout[31..24])
    pack_04_c3_din3 <= cat(clip16_c3_fx3, pack_16_d3d2_dout[31..20])
    pack_04_c3_sel <= fpc_gsr_scale_fx4[3..2]
    clip04_c3_fx3 <= pack_04_c3_dout
    pack_01_c3_din0 <= cat(pack_sign63_fx3.replicate(3), clip04_c3_fx3)
    pack_01_c3_din1 <= cat(pack_sign63_fx3.replicate(2), clip04_c3_fx3, pack_04_d3_dout[15])
    pack_01_c3_din2 <= cat(pack_sign63_fx3.replicate(1), clip04_c3_fx3, pack_04_d3_dout[15..14])
    pack_01_c3_din3 <= cat(clip04_c3_fx3, pack_04_d3_dout[15..13])
    pack_01_c3_sel <= fpc_gsr_scale_fx4[1..0]
    clip01_c3_fx3 <= pack_01_c3_dout
    pack_04_c2_din0 <= lit(0, width: 12)
    pack_04_c2_din1 <= cat(lit(0, width: 8), pack_16_d3d2_dout[15..12])
    pack_04_c2_din2 <= cat(lit(0, width: 4), pack_16_d3d2_dout[15..8])
    pack_04_c2_din3 <= pack_16_d3d2_dout[15..4]
    pack_04_c2_sel <= fpc_gsr_scale_fx4[3..2]
    clip04_c2_fx3 <= pack_04_c2_dout
    pack_01_c2_din0 <= cat(lit(0, width: 3), clip04_c2_fx3)
    pack_01_c2_din1 <= cat(lit(0, width: 2), clip04_c2_fx3, pack_04_d2_dout[15])
    pack_01_c2_din2 <= cat(lit(0, width: 1), clip04_c2_fx3, pack_04_d2_dout[15..14])
    pack_01_c2_din3 <= cat(clip04_c2_fx3, pack_04_d2_dout[15..13])
    pack_01_c2_sel <= fpc_gsr_scale_fx4[1..0]
    clip01_c2_fx3 <= pack_01_c2_dout
    packsign31_din0 <= rs201_fx3[31]
    pack_16_c1c0_din0 <= pack_sign31_fx3.replicate(16)
    pack_16_c1c0_din1 <= rs201_fx3[31..16]
    clip16_c1_fx3 <= pack_16_c1c0_dout
    pack_04_c1_din0 <= cat(pack_sign31_fx3.replicate(12), clip16_c1_fx3)
    pack_04_c1_din1 <= cat(pack_sign31_fx3.replicate(8), clip16_c1_fx3, pack_16_d1d0_dout[31..28])
    pack_04_c1_din2 <= cat(pack_sign31_fx3.replicate(4), clip16_c1_fx3, pack_16_d1d0_dout[31..24])
    pack_04_c1_din3 <= cat(clip16_c1_fx3, pack_16_d1d0_dout[31..20])
    pack_04_c1_sel <= fpc_gsr_scale_fx4[3..2]
    clip04_c1_fx3 <= pack_04_c1_dout
    pack_01_c1_din0 <= cat(pack_sign31_fx3.replicate(3), clip04_c1_fx3)
    pack_01_c1_din1 <= cat(pack_sign31_fx3.replicate(2), clip04_c1_fx3, pack_04_d1_dout[15])
    pack_01_c1_din2 <= cat(pack_sign31_fx3.replicate(1), clip04_c1_fx3, pack_04_d1_dout[15..14])
    pack_01_c1_din3 <= cat(clip04_c1_fx3, pack_04_d1_dout[15..13])
    pack_01_c1_sel <= fpc_gsr_scale_fx4[1..0]
    clip01_c1_fx3 <= pack_01_c1_dout
    pack_04_c0_din0 <= lit(0, width: 12)
    pack_04_c0_din1 <= cat(lit(0, width: 8), pack_16_d1d0_dout[15..12])
    pack_04_c0_din2 <= cat(lit(0, width: 4), pack_16_d1d0_dout[15..8])
    pack_04_c0_din3 <= pack_16_d1d0_dout[15..4]
    pack_04_c0_sel <= fpc_gsr_scale_fx4[3..2]
    clip04_c0_fx3 <= pack_04_c0_dout
    pack_01_c0_din0 <= cat(lit(0, width: 3), clip04_c0_fx3)
    pack_01_c0_din1 <= cat(lit(0, width: 2), clip04_c0_fx3, pack_04_d0_dout[15])
    pack_01_c0_din2 <= cat(lit(0, width: 1), clip04_c0_fx3, pack_04_d0_dout[15..14])
    pack_01_c0_din3 <= cat(clip04_c0_fx3, pack_04_d0_dout[15..13])
    pack_01_c0_sel <= fpc_gsr_scale_fx4[1..0]
    clip01_c0_fx3 <= pack_01_c0_dout
    pdist_amb0_cin <= lit(1, width: 1)
    pdist_amb0_din0 <= rs101_fx3[63..56]
    pdist_amb0_din1 <= rs201_fx3_[63..56]
    pdist_amb1_cin <= lit(1, width: 1)
    pdist_amb1_din0 <= rs101_fx3[55..48]
    pdist_amb1_din1 <= rs201_fx3_[55..48]
    pdist_amb2_cin <= lit(1, width: 1)
    pdist_amb2_din0 <= rs101_fx3[47..40]
    pdist_amb2_din1 <= rs201_fx3_[47..40]
    pdist_amb3_cin <= lit(1, width: 1)
    pdist_amb3_din0 <= rs101_fx3[39..32]
    pdist_amb3_din1 <= rs201_fx3_[39..32]
    pdist_amb4_cin <= lit(1, width: 1)
    pdist_amb4_din0 <= rs101_fx3[31..24]
    pdist_amb4_din1 <= rs201_fx3_[31..24]
    pdist_amb5_cin <= lit(1, width: 1)
    pdist_amb5_din0 <= rs101_fx3[23..16]
    pdist_amb5_din1 <= rs201_fx3_[23..16]
    pdist_amb6_cin <= lit(1, width: 1)
    pdist_amb6_din0 <= rs101_fx3[15..8]
    pdist_amb6_din1 <= rs201_fx3_[15..8]
    pdist_amb7_cin <= lit(1, width: 1)
    pdist_amb7_din0 <= rs101_fx3[7..0]
    pdist_amb7_din1 <= rs201_fx3_[7..0]
    pdist_bma0_cin <= lit(1, width: 1)
    pdist_bma0_din0 <= rs201_fx3[63..56]
    pdist_bma0_din1 <= rs101_fx3_[63..56]
    pdist_bma1_cin <= lit(1, width: 1)
    pdist_bma1_din0 <= rs201_fx3[55..48]
    pdist_bma1_din1 <= rs101_fx3_[55..48]
    pdist_bma2_cin <= lit(1, width: 1)
    pdist_bma2_din0 <= rs201_fx3[47..40]
    pdist_bma2_din1 <= rs101_fx3_[47..40]
    pdist_bma3_cin <= lit(1, width: 1)
    pdist_bma3_din0 <= rs201_fx3[39..32]
    pdist_bma3_din1 <= rs101_fx3_[39..32]
    pdist_bma4_cin <= lit(1, width: 1)
    pdist_bma4_din0 <= rs201_fx3[31..24]
    pdist_bma4_din1 <= rs101_fx3_[31..24]
    pdist_bma5_cin <= lit(1, width: 1)
    pdist_bma5_din0 <= rs201_fx3[23..16]
    pdist_bma5_din1 <= rs101_fx3_[23..16]
    pdist_bma6_cin <= lit(1, width: 1)
    pdist_bma6_din0 <= rs201_fx3[15..8]
    pdist_bma6_din1 <= rs101_fx3_[15..8]
    pdist_bma7_cin <= lit(1, width: 1)
    pdist_bma7_din0 <= rs201_fx3[7..0]
    pdist_bma7_din1 <= rs101_fx3_[7..0]
    pdist_mux0_din0 <= cat(lit(0, width: 4), popc_byte0_sum_fx3)
    pdist_mux0_din1 <= pdist_amb0_dout
    pdist_mux0_din2 <= pdist_bma0_dout
    pdist_mux1_din0 <= cat(lit(0, width: 4), popc_byte1_sum_fx3)
    pdist_mux1_din1 <= pdist_amb1_dout
    pdist_mux1_din2 <= pdist_bma1_dout
    pdist_mux2_din0 <= cat(lit(0, width: 4), popc_byte2_sum_fx3)
    pdist_mux2_din1 <= pdist_amb2_dout
    pdist_mux2_din2 <= pdist_bma2_dout
    pdist_mux3_din0 <= cat(lit(0, width: 4), popc_byte3_sum_fx3)
    pdist_mux3_din1 <= pdist_amb3_dout
    pdist_mux3_din2 <= pdist_bma3_dout
    pdist_mux4_din0 <= cat(lit(0, width: 4), popc_byte4_sum_fx3)
    pdist_mux4_din1 <= pdist_amb4_dout
    pdist_mux4_din2 <= pdist_bma4_dout
    pdist_mux5_din0 <= cat(lit(0, width: 4), popc_byte5_sum_fx3)
    pdist_mux5_din1 <= pdist_amb5_dout
    pdist_mux5_din2 <= pdist_bma5_dout
    pdist_mux6_din0 <= cat(lit(0, width: 4), popc_byte6_sum_fx3)
    pdist_mux6_din1 <= pdist_amb6_dout
    pdist_mux6_din2 <= pdist_bma6_dout
    pdist_mux7_din0 <= cat(lit(0, width: 4), popc_byte7_sum_fx3)
    pdist_mux7_din1 <= pdist_amb7_dout
    pdist_mux7_din2 <= pdist_bma7_dout
    pdist_42csa_0_i0 <= pdist_mux7_dout
    pdist_42csa_0_i1 <= pdist_mux6_dout
    pdist_42csa_0_i2 <= pdist_mux5_dout
    pdist_42csa_0_i3 <= pdist_mux4_dout
    pdist_42csa_0_cin <= lit(0, width: 1)
    pdist_42csa_carry0_fx3 <= pdist_42csa_0_carry
    pdist_42csa_sum0_fx3 <= pdist_42csa_0_sum
    pdist_42csa_1_i0 <= pdist_mux3_dout
    pdist_42csa_1_i1 <= pdist_mux2_dout
    pdist_42csa_1_i2 <= pdist_mux1_dout
    pdist_42csa_1_i3 <= pdist_mux0_dout
    pdist_42csa_1_cin <= lit(0, width: 1)
    pdist_42csa_carry1_fx3 <= pdist_42csa_1_carry
    pdist_42csa_sum1_fx3 <= pdist_42csa_1_sum
    fx4_rs1_din <= cat(rs101_fx3[55..32], rs101_fx3[23..0])
    fx4_shift_din <= cat(cat(pack_01_d3_dout, shift01_fx3_40_32), cat(pack_01_d1_dout, shift01_fx3_8_0))
    fx4_clipa_din <= cat(clip01_c3_fx3, clip01_c1_fx3)
    clip01_c1_fx4 <= fx4_clipa_dout[30..0]
    clip01_c3_fx4 <= fx4_clipa_dout[61..31]
    fx4_clipb_din <= cat(
      rs201_fx3[63], rs201_fx3[47], clip01_c2_fx3, clip01_c0_fx3, rs201_fx3[31], rs201_fx3[15],
      fgx_packfix_fx3, fgx_pack32_fx3, fgx_pack16_fx3
    )
    fgx_pack16_fx4 <= fx4_clipb_dout[0]
    fgx_pack32_fx4 <= fx4_clipb_dout[1]
    fgx_packfix_fx4 <= fx4_clipb_dout[2]
    rs2_fx4_b15 <= fx4_clipb_dout[3]
    rs2_fx4_b31 <= fx4_clipb_dout[4]
    clip01_c0_fx4 <= fx4_clipb_dout[19..5]
    clip01_c2_fx4 <= fx4_clipb_dout[34..20]
    rs2_fx4_b47 <= fx4_clipb_dout[35]
    rs2_fx4_b63 <= fx4_clipb_dout[36]
    fx4_pdist_din <= cat(
      pdist_42csa_cout0_fx3, pdist_42csa_cout1_fx3, pdist_42csa_carry0_fx3, pdist_42csa_sum0_fx3,
      pdist_42csa_carry1_fx3, pdist_42csa_sum1_fx3
    )
    pdist_42csa_data_fx4 <= fx4_pdist_dout
    fx4_gsrtid_din <= cat(fac_gsr_asr_tid_fx2, fac_tid_fx2)
    tid_fx3 <= fx4_gsrtid_dout[2..0]
    gsr_asr_tid_fx3 <= fx4_gsrtid_dout[5..3]
    fx4_gsr0mask_din1 <= in_rng1_3f_dout
    fx4_gsr0mask_sel0 <= fpc_gsr0_mask_sel_fx3[0]
    fx4_gsr0mask_en <= fpc_gsr0_mask_sel_fx3[1]
    gsr0_mask_fx4 <= fx4_gsr0mask_dout
    fx4_gsr1mask_din1 <= in_rng1_3f_dout
    fx4_gsr1mask_sel0 <= fpc_gsr1_mask_sel_fx3[0]
    fx4_gsr1mask_en <= fpc_gsr1_mask_sel_fx3[1]
    gsr1_mask_fx4 <= fx4_gsr1mask_dout
    fx4_gsr2mask_din1 <= in_rng1_3f_dout
    fx4_gsr2mask_sel0 <= fpc_gsr2_mask_sel_fx3[0]
    fx4_gsr2mask_en <= fpc_gsr2_mask_sel_fx3[1]
    gsr2_mask_fx4 <= fx4_gsr2mask_dout
    fx4_gsr3mask_din1 <= in_rng1_3f_dout
    fx4_gsr3mask_sel0 <= fpc_gsr3_mask_sel_fx3[0]
    fx4_gsr3mask_en <= fpc_gsr3_mask_sel_fx3[1]
    gsr3_mask_fx4 <= fx4_gsr3mask_dout
    fx4_gsr4mask_din1 <= in_rng1_3f_dout
    fx4_gsr4mask_sel0 <= fpc_gsr4_mask_sel_fx3[0]
    fx4_gsr4mask_en <= fpc_gsr4_mask_sel_fx3[1]
    gsr4_mask_fx4 <= fx4_gsr4mask_dout
    fx4_gsr5mask_din1 <= in_rng1_3f_dout
    fx4_gsr5mask_sel0 <= fpc_gsr5_mask_sel_fx3[0]
    fx4_gsr5mask_en <= fpc_gsr5_mask_sel_fx3[1]
    gsr5_mask_fx4 <= fx4_gsr5mask_dout
    fx4_gsr6mask_din1 <= in_rng1_3f_dout
    fx4_gsr6mask_sel0 <= fpc_gsr6_mask_sel_fx3[0]
    fx4_gsr6mask_en <= fpc_gsr6_mask_sel_fx3[1]
    gsr6_mask_fx4 <= fx4_gsr6mask_dout
    fx4_gsr7mask_din1 <= in_rng1_3f_dout
    fx4_gsr7mask_sel0 <= fpc_gsr7_mask_sel_fx3[0]
    fx4_gsr7mask_en <= fpc_gsr7_mask_sel_fx3[1]
    gsr7_mask_fx4 <= fx4_gsr7mask_dout
    gsr_mask_fx4 <= mux_gsr_dout
    gsr_mask0_fx4 <= buf_gsr_dout
    gsr_asr_mask_fx4 <= mux_gsrasr_dout[30..0]
    fgd_gsr_asr_mask_fx4_b31 <= mux_gsrasr_dout[31]
    pack_cmp3_din <= cat(clip01_c3_fx4, fx4_shift_dout[49])
    packfix_cmp3_din0 <= cat(clip01_c3_fx4, fx4_shift_dout[49])
    packfix_cmp3_din1 <= lit(0xffffffff, width: 32)
    pack_cmp2_din <= cat(clip01_c2_fx4, fx4_shift_dout[33])
    pack_cmp1_din <= cat(clip01_c1_fx4, fx4_shift_dout[24])
    packfix_cmp1_din0 <= cat(clip01_c1_fx4, fx4_shift_dout[24])
    packfix_cmp1_din1 <= lit(0xffffffff, width: 32)
    pack_cmp0_din <= cat(clip01_c0_fx4, fx4_shift_dout[8])
    ipackcmp_din <= cat(
      pack_b01_gt255_fx4_, pack_b01_lt32768_fx4_, pack_b23_gt255_fx4_, pack_b45_gt255_fx4_,
      pack_b45_lt32768_fx4_, pack_b67_gt255_fx4_, rs2_fx4_b63, rs2_fx4_b31
    )
    rs2_fx4_b31_ <= ipackcmp_dout[0]
    rs2_fx4_b63_ <= ipackcmp_dout[1]
    pack_b67_gt255_fx4 <= ipackcmp_dout[2]
    pack_b45_lt32768_fx4 <= ipackcmp_dout[3]
    pack_b45_gt255_fx4 <= ipackcmp_dout[4]
    pack_b23_gt255_fx4 <= ipackcmp_dout[5]
    pack_b01_lt32768_fx4 <= ipackcmp_dout[6]
    pack_b01_gt255_fx4 <= ipackcmp_dout[7]
    packsela_din0 <= cat(fgx_packfix_fx4, fgx_packfix_fx4)
    packsela_din1 <= cat(rs2_fx4_b63, rs2_fx4_b31)
    packsela_din2 <= cat(pack_b01_lt32768_fx4, pack_b45_lt32768_fx4)
    packfix_lo_lt32768_fx4 <= packsela_dout[0]
    packfix_hi_lt32768_fx4 <= packsela_dout[1]
    packselb_din0 <= cat(fgx_packfix_fx4, fgx_packfix_fx4)
    packselb_din1 <= cat(rs2_fx4_b63_, rs2_fx4_b31_)
    packselb_din2 <= cat(pack_b01_gt255_fx4, pack_b45_gt255_fx4)
    packfix_lo_gt32767_fx4 <= packselb_dout[0]
    packfix_hi_gt32767_fx4 <= packselb_dout[1]
    packselc_din0 <= cat(rs2_fx4_b15, pack_b67_gt255_fx4)
    packselc_din1 <= cat(rs2_fx4_b63, pack_b01_gt255_fx4)
    pack_b3_gt255_fx4 <= packselc_dout[0]
    pack_b3_sign_fx4 <= packselc_dout[1]
    pack_b0_din0 <= lit(128, width: 8)
    pack_b0_din1 <= lit(127, width: 8)
    pack_b0_din2 <= fx4_shift_dout[49..42]
    pack_b0_din3 <= fx4_rs1_dout[47..40]
    pack_b0_din4 <= lit(0, width: 8)
    pack_b0_din5 <= lit(255, width: 8)
    pack_b0_din6 <= fx4_shift_dout[48..41]
    pack_b1_din0 <= lit(0, width: 8)
    pack_b1_din1 <= lit(255, width: 8)
    pack_b1_din2 <= fx4_shift_dout[41..34]
    pack_b1_din3 <= fx4_rs1_dout[39..32]
    pack_b1_din4 <= lit(0, width: 8)
    pack_b1_din5 <= lit(255, width: 8)
    pack_b1_din6 <= fx4_shift_dout[32..25]
    pack_b2_din0 <= lit(128, width: 8)
    pack_b2_din1 <= lit(127, width: 8)
    pack_b2_din2 <= fx4_shift_dout[24..17]
    pack_b2_din3 <= fx4_rs1_dout[31..24]
    pack_b2_din4 <= lit(0, width: 8)
    pack_b2_din5 <= lit(255, width: 8)
    pack_b2_din6 <= fx4_shift_dout[23..16]
    pack_b3_din0 <= lit(0, width: 8)
    pack_b3_din1 <= lit(255, width: 8)
    pack_b3_din2 <= fx4_shift_dout[16..9]
    pack_b3_din3 <= lit(0, width: 8)
    pack_b3_din4 <= lit(255, width: 8)
    pack_b3_din5 <= fx4_shift_dout[48..41]
    pack_b3_din6 <= fx4_shift_dout[7..0]
    pack_lo_din0 <= lit(0, width: 8)
    pack_lo_din1 <= lit(255, width: 8)
    pack_lo_din2 <= fx4_shift_dout[23..16]
    pack_result_fx4_b7_0 <= pack_lo_dout
    pdist_42csa_2_i0 <= cat(pdist_42csa_data_fx4[31..24], lit(0, width: 1))
    pdist_42csa_2_i1 <= cat(pdist_42csa_data_fx4[33], pdist_42csa_data_fx4[23..16])
    pdist_42csa_2_i2 <= cat(pdist_42csa_data_fx4[15..8], lit(0, width: 1))
    pdist_42csa_2_i3 <= cat(pdist_42csa_data_fx4[32], pdist_42csa_data_fx4[7..0])
    pdist_42csa_2_cin <= lit(0, width: 1)
    pdist_42csa_carry2_fx4 <= pdist_42csa_2_carry
    pdist_42csa_sum2_fx4 <= pdist_42csa_2_sum
    pdist_32csa_i0 <= pdist_rs3_fx3[9..0]
    pdist_32csa_i1 <= cat(pdist_42csa_carry2_fx4, lit(0, width: 1))
    pdist_32csa_i2 <= cat(pdist_42csa_cout2_fx4, pdist_42csa_sum2_fx4)
    pdist_32csa_carry_fx4 <= pdist_32csa_carry
    pdist_32csa_sum_fx4 <= pdist_32csa_sum
    pdist_and_din0 <= pdist_rs3_fx3[11]
    pdist_cla_cin <= lit(0, width: 1)
    pdist_cla_din0 <= cat(lit(0, width: 1), pdist_32csa_carry_fx4, lit(0, width: 1))
    pdist_cla_din1 <= cat(q_pdist_rs3_fx3_b11, pdist_rs3_fx3[10], pdist_32csa_sum_fx4)
    pdist_inc_din <= cat(rs201_fx3[63..12], lit(0xfff, width: 12))
    pdist_inc_cin <= lit(1, width: 1)
    fx5_res_din0 <= cat(pack_result_fx4, rs1_fx4_23_0, pack_result_fx4_b7_0)
    fx5_res_din2 <= cat(rs201_fx3[63..12], pdist_cla_dout)
    fx5_res_din3 <= cat(lit(0, width: 57), pdist_cla_dout[6..0])
    fgd_result_fx5 <= fx5_res_dout
    in_rng1_1f_din <= in_rngl_cdbus[63..32]
    in_rng0_1f_din <= in_rngl_cdbus[31..0]
    in_rng1_2f_din <= in_rng1_1f_dout
    in_rng0_2f_din <= in_rng0_1f_dout
    in_rng1_3f_din <= in_rng1_2f_dout
    in_rng0_3f_din <= in_rng0_2f_dout
    mux_rng1_3f_din0 <= cat(lit(1, width: 1), in_rng1_3f_dout[29..24], lit(0, width: 8), in_rng1_3f_dout[15..0])
    mux_rng1_3f_din2 <= lit(0, width: 31)
    mux_rng1_3f_din3 <= lit(0, width: 31)
    mux_rng1_3f_din4 <= in_rng1_3f_dout[30..0]
    mux_rng0_3f_din0 <= cat(
      lit(0, width: 4), fpc_gsr_asr_11bits_fx4[10], fpc_gsr_asr_11bits_fx4[9..8], lit(0, width: 17),
      fpc_gsr_asr_11bits_fx4[7..3], fpc_gsr_asr_11bits_fx4[2..0]
    )
    mux_rng0_3f_din1 <= cat(lit(0, width: 29), fac_rng_fprs)
    mux_rng0_3f_din2 <= cat(lit(0, width: 18), fec_r1_ecc_fx1)
    mux_rng0_3f_din3 <= in_rng0_3f_dout
    rs1_shuf_fx3 <= cat(
      shuf1_b0_dout, shuf1_b1_dout, shuf1_b2_dout, shuf1_b3_dout, shuf1_b4_dout, shuf1_b5_dout,
      shuf1_b6_dout, shuf1_b7_dout
    )
    rs2_shuf_fx3 <= cat(
      shuf2_b0_dout, shuf2_b1_dout, shuf2_b2_dout, shuf2_b3_dout, shuf2_b4_dout, shuf2_b5_dout,
      shuf2_b6_dout, shuf2_b7_dout
    )
    shuf_result_fx3 <= cat(
      bres_b0_dout, bres_b1_dout, bres_b2_dout, bres_b3_dout, bres_b4_dout, bres_b5_dout,
      bres_b6_dout, bres_b7_dout
    )
    shift16_fx3 <= cat(pack_16_d3d2_dout, pack_16_d1d0_dout)
    gate16_fx3 <= cat(gate16d3_dout, gate16d1_dout)
    shift04_fx3 <= cat(pack_04_d3_dout, pack_04_d2_dout, pack_04_d1_dout, pack_04_d0_dout)
    gate04_fx3 <= cat(gate04d3_dout, gate04d1_dout)
    shift01_fx3_8_0 <= pack_01_d0_dout[15..7]
    shift01_fx3_40_32 <= pack_01_d2_dout[15..7]
    shift01_fx3 <= cat(pack_01_d3_dout, shift01_fx3_40_32, lit(0, width: 7), pack_01_d1_dout, shift01_fx3_8_0)
    pdist_amb_fx3 <= cat(
      pdist_amb0_dout, pdist_amb1_dout, pdist_amb2_dout, pdist_amb3_dout, pdist_amb4_dout,
      pdist_amb5_dout, pdist_amb6_dout, pdist_amb7_dout
    )
    pdist_bma_fx3 <= cat(
      pdist_bma0_dout, pdist_bma1_dout, pdist_bma2_dout, pdist_bma3_dout, pdist_bma4_dout,
      pdist_bma5_dout, pdist_bma6_dout, pdist_bma7_dout
    )
    pdist_mux_fx3 <= cat(
      pdist_mux0_dout, pdist_mux1_dout, pdist_mux2_dout, pdist_mux3_dout, pdist_mux4_dout,
      pdist_mux5_dout, pdist_mux6_dout, pdist_mux7_dout
    )
    rs1_fx4_23_0 <= fx4_rs1_dout[23..0]
    rs1_fx4_55_32 <= fx4_rs1_dout[47..24]
    rs1_fx4 <= cat(rs1_fx4_55_32, lit(0, width: 8), rs1_fx4_23_0)
    shift01_fx4_24_0 <= fx4_shift_dout[24..0]
    shift01_fx4_56_32 <= fx4_shift_dout[49..25]
    shift01_fx4 <= cat(shift01_fx4_56_32, lit(0, width: 7), shift01_fx4_24_0)
    pack_result_fx4 <= cat(pack_b0_dout, pack_b1_dout, pack_b2_dout, pack_b3_dout)
    pdist_sum_fx4_63_12 <= pdist_inc_dout[63..12]
    pdist_sum_fx4 <= cat(pdist_sum_fx4_63_12, pdist_cla_dout)
    pdist_inc_unused_11_0 <= pdist_inc_dout[11..0]
    pdist_inc_unused <= cat(pdist_inc_cout, pdist_inc_unused_11_0)
    in_rngl_cdbus_1f <= cat(in_rng1_1f_dout, in_rng0_1f_dout)
    in_rngl_cdbus_2f <= cat(in_rng1_2f_dout, in_rng0_2f_dout)
    in_rngl_cdbus_3f <= cat(in_rng1_3f_dout, in_rng0_3f_dout)
    fgd_rngl_cdbus_3f <= cat(mux_rng1_3f_dout, mux_rng0_3f_dout)
  end
end
