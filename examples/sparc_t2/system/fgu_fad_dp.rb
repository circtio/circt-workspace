# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fad_dp.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fad_dp.v:35 (fixed configuration)
class FguFadDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fad_dp"
  end

  input :dec_frf_r2_addr_d, width: 5
  input :dec_frf_r1_32b_d
  input :dec_frf_r2_32b_d
  input :dec_frf_r1_odd32b_d
  input :dec_frf_r2_odd32b_d
  output :fgu_fld_fcc_fx3, width: 8
  input :lsu_fgu_fld_data_b, width: 64
  input :lsu_fgu_fld_addr_b, width: 5
  input :lsu_fgu_fld_vld_w
  input :lsu_fgu_fld_b
  input :lsu_fgu_fld_tid_b, width: 3
  input :lsu_fgu_fld_32b_b
  input :lsu_fgu_fld_odd32b_b
  input :lsu_fgu_fsr_load_b
  output :fgu_lsu_fst_data_fx1, width: 64
  input :exu_fgu_rs1_e, width: 64
  input :exu_fgu_rs2_e, width: 64
  input :fac_frf_r1_addr_e, width: 5
  input :fac_tid_e, width: 3
  input :fac_aman_fmt_sel_e, width: 5
  input :fac_bman_fmt_sel_e, width: 5
  input :fac_fst_fmt_sel_fx1, width: 4
  input :fac_exu_src_e
  input :fac_w1_addr_fb, width: 5
  input :fac_fpd_addr_fb, width: 5
  input :fac_w1_32b_fb
  input :fac_fpd_32b_fb
  input :fac_w1_odd32b_fb
  input :fac_fpd_odd32b_fb
  input :fac_w1_tid_fb, width: 3
  input :fac_fpd_tid_fb, width: 3
  input :fac_fsr0_sel_fw, width: 6
  input :fac_fsr1_sel_fw, width: 6
  input :fac_fsr2_sel_fw, width: 6
  input :fac_fsr3_sel_fw, width: 6
  input :fac_fsr4_sel_fw, width: 6
  input :fac_fsr5_sel_fw, width: 6
  input :fac_fsr6_sel_fw, width: 6
  input :fac_fsr7_sel_fw, width: 6
  input :main_clken
  input :asi_clken
  input :coreon_clken
  output :fad_w2_addr_fw1_b4
  output :fad_w2_tid_fw1, width: 3
  output :fad_w2_vld_fw1, width: 2
  input :fpc_w1_vld_fb, width: 2
  input :fpc_w1_ul_vld_fb
  input :fpc_fsr_w1_result_fw, width: 12
  input :fpc_fsr_w2_result_fw, width: 12
  input :fpc_fpd_exp_res, width: 11
  input :fpc_fpd_sign_res
  input :fpc_fpd_const_sel, width: 2
  input :fpc_fcc_fw, width: 2
  input :fpc_fpd_ieee_trap_fb
  input :fpc_fpd_unfin_fb
  output :fad_gsr_imirnd_fx1, width: 3
  input :frf_r1_data_e, width: 64
  input :frf_r2_data_e, width: 64
  output :fad_w1_tid_fw, width: 3
  output :fad_w1_vld_fw, width: 2
  output :fad_w2_result_fw, width: 64
  output :fad_w2_addr_fw, width: 5
  output :fad_w2_tid_fw, width: 3
  output :fad_w2_vld_fw, width: 2
  output :fad_nombi_w2_result_fw, width: 64
  output :fad_r1_byp_hit_fx1
  output :fad_r2_byp_hit_fx1
  output :fad_i_parity_2e_fx1
  output :fad_i_parity_2o_fx1
  output :fad_i_parity_1e_fx1
  output :fad_i_parity_1o_fx1
  input :fpf_w1_result_fb, width: 64
  output :fad_rs1_fmt_fx1, width: 64
  output :fad_rs2_fmt_fx1, width: 64
  output :fad_rs1_fx1, width: 64
  output :fad_rs2_fx1, width: 64
  output :fad_r1_odd32b_fx1
  output :fad_fsr_rd_fx1, width: 2
  output :fad_fsr_tem_fx1, width: 5
  output :fad_fsr_ns_fx1
  input :fdd_result_rep0, width: 52
  input :fdc_finish_fltd_early_rep0
  input :fdc_finish_flts_early_rep0
  input :fgd_rngl_cdbus_3f, width: 63
  input :l2clk
  input :scan_in
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :lb_scan_en_wmr
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_se_scancollar_out
  input :mbi_run
  input :mbi_frf_write_en
  input :fac_mbist_addr_1f, width: 8
  input :fec_mbist_wdata_1f, width: 8
  input :fec_mbist_wdata_3f, width: 8
  output :fad_mbist_cmp64_fx1
  output :scan_out
  output :wmr_scan_out
  output :fgu_rngl_cdbus, width: 63

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :e_01_scanin
  wire :e_01_scanout
  wire :fpd_vld_fb, width: 2
  wire :r1_odd32b_e
  wire :r2_addr_e, width: 5
  wire :r1_byp_hit_e
  wire :r2_byp_hit_e
  wire :w2_32b_fw
  wire :w2_odd32b_fw
  wire :w2_addr_fw1, width: 4
  wire :fpd_vld_fw, width: 2
  wire :w1_addr_fw, width: 5
  wire :w1_32b_fw
  wire :w1_odd32b_fw
  wire :w1_ul_vld_fw
  wire :w2_32b_fw1
  wire :w2_odd32b_fw1
  wire :div_finish_flts_fb
  wire :div_finish_fltd_fb
  wire :mbist_run_1f
  wire :mbist_frf_write_en_1f
  wire :aman_fmt_sel_fx1, width: 5
  wire :bman_fmt_sel_fx1, width: 5
  wire :e_01_extra_scanin
  wire :e_01_extra_scanout
  wire :w2_addr_fb, width: 5
  wire :w2_tid_fb, width: 3
  wire :w2_32b_fb
  wire :w2_odd32b_fb
  wire :pre_fld_vld_fb, width: 2
  wire :fld_fw
  wire :r1_32b_e
  wire :r2_32b_e
  wire :r2_odd32b_e
  wire :w2_addr_fw, width: 5
  wire :w2_tid_fw, width: 3
  wire :pre_fld_vld_fw, width: 2
  wire :fld_fw1
  wire :q2_r1_32b_e
  wire :q2_r1_odd32b_e
  wire :q3_r2_32b_e
  wire :q3_r2_odd32b_e
  wire :q6_r1_32b_e
  wire :q6_r1_odd32b_e
  wire :q7_r2_32b_e
  wire :q7_r2_odd32b_e
  wire :q8_r2_32b_e
  wire :q8_r2_odd32b_e
  wire :q9_r1_32b_e
  wire :q9_r1_odd32b_e
  wire :r1_w1_hit_fb
  wire :r1_fld_hit_fb
  wire :r1_w1_hit_fw
  wire :r1_w2_hit_fw
  wire :r1_w2_hit_fw1
  wire :r2_w1_hit_fb
  wire :r2_fld_hit_fb
  wire :r2_w1_hit_fw
  wire :r2_w2_hit_fw
  wire :r2_w2_hit_fw1
  wire :i1_r1_byp_hit_e
  wire :i2_r1_byp_hit_e
  wire :i1_r2_byp_hit_e
  wire :i2_r2_byp_hit_e
  wire :fx1_rs1byp_scanin
  wire :fx1_rs1byp_scanout
  wire :w2_result_fw1, width: 64
  wire :w1_result_fw, width: 64
  wire :fx1_rs2byp_scanin
  wire :fx1_rs2byp_scanout
  wire :fsr0_fx1, width: 28
  wire :fsr0_fttexc_merged_fw, width: 12
  wire :fx1_fsr0_wmr_scanin
  wire :fx1_fsr0_wmr_scanout
  wire :ldfsr_data_fw, width: 28
  wire :fsr1_fx1, width: 28
  wire :fsr1_fttexc_merged_fw, width: 12
  wire :fx1_fsr1_wmr_scanin
  wire :fx1_fsr1_wmr_scanout
  wire :fsr2_fx1, width: 28
  wire :fsr2_fttexc_merged_fw, width: 12
  wire :fx1_fsr2_wmr_scanin
  wire :fx1_fsr2_wmr_scanout
  wire :fsr3_fx1, width: 28
  wire :fsr3_fttexc_merged_fw, width: 12
  wire :fx1_fsr3_wmr_scanin
  wire :fx1_fsr3_wmr_scanout
  wire :fsr4_fx1, width: 28
  wire :fsr4_fttexc_merged_fw, width: 12
  wire :fx1_fsr4_wmr_scanin
  wire :fx1_fsr4_wmr_scanout
  wire :fsr5_fx1, width: 28
  wire :fsr5_fttexc_merged_fw, width: 12
  wire :fx1_fsr5_wmr_scanin
  wire :fx1_fsr5_wmr_scanout
  wire :fsr6_fx1, width: 28
  wire :fsr6_fttexc_merged_fw, width: 12
  wire :fx1_fsr6_wmr_scanin
  wire :fx1_fsr6_wmr_scanout
  wire :fsr7_fx1, width: 28
  wire :fsr7_fttexc_merged_fw, width: 12
  wire :fx1_fsr7_wmr_scanin
  wire :fx1_fsr7_wmr_scanout
  wire :flop_rng1_4f_scanin
  wire :flop_rng1_4f_scanout
  wire :rngl_cdbus_4f, width: 63
  wire :flop_rng0_4f_scanin
  wire :flop_rng0_4f_scanout
  wire :fx1_fsr_scanin
  wire :fx1_fsr_scanout
  wire :fsr_ftt_fx1, width: 2
  wire :fsr_aexc_fx1, width: 5
  wire :fsr_cexc_fx1, width: 5
  wire :fsr_fcc3_fx1, width: 2
  wire :fsr_fcc2_fx1, width: 2
  wire :fsr_fcc1_fx1, width: 2
  wire :fsr_fcc0_fx1, width: 2
  wire :rs1_fmt_fx1, width: 64
  wire :rs2_fmt_fx1, width: 64
  wire :fst_data_fx1, width: 64
  wire :pre_fpd_vld_fb, width: 2
  wire :fpd_trap_fb
  wire :lsu_fgu_fld_32b_b_
  wire :lsu_fgu_fld_odd32b_b_
  wire :lsu_fgu_fsr_load_b_
  wire :fpd_trap_fb_
  wire :fac_fpd_odd32b_fb_
  wire :fld_w2_even_en_fb
  wire :fld_w2_odd_en_fb
  wire :mbist_run_1f_
  wire :div_finish_flts_even_fb
  wire :div_finish_flts_odd_fb
  wire :fpd_vld_odd32b_fb
  wire :q_fdd_result_rep0, width: 52
  wire :w2_result_fb, width: 64
  wire :fw_w2data_scanin
  wire :fw_w2data_scanout
  wire :fw_w1_scanin
  wire :fw_w1_scanout
  wire :fw_ldfsr_scanin
  wire :fw_ldfsr_scanout
  wire :i_w2_tid_fw, width: 3
  wire :i_w2_addr_fw, width: 5
  wire :fw1_w2data_scanin
  wire :fw1_w2data_scanout
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :e_01_din, width: 47
  wire :e_01_dout, width: 47
  wire :e_01_extra_din, width: 23
  wire :e_01_extra_dout, width: 23
  wire :and_q2_din0, width: 2
  wire :and_q2_din1, width: 2
  wire :and_q2_dout, width: 2
  wire :and_q3_din0, width: 2
  wire :and_q3_din1, width: 2
  wire :and_q3_dout, width: 2
  wire :and_q6_din0, width: 2
  wire :and_q6_din1, width: 2
  wire :and_q6_dout, width: 2
  wire :and_q7_din0, width: 2
  wire :and_q7_din1, width: 2
  wire :and_q7_dout, width: 2
  wire :and_q8_din0, width: 2
  wire :and_q8_din1, width: 2
  wire :and_q8_dout, width: 2
  wire :and_q9_din0, width: 2
  wire :and_q9_din1, width: 2
  wire :and_q9_dout, width: 2
  wire :cmp_r1a_din0, width: 12
  wire :cmp_r1a_din1, width: 12
  wire :cmp_r1b_din0, width: 12
  wire :cmp_r1b_din1, width: 12
  wire :cmp_r1c_din0, width: 12
  wire :cmp_r1c_din1, width: 12
  wire :cmp_r1d_din0, width: 12
  wire :cmp_r1d_din1, width: 12
  wire :cmp_r1e_din0, width: 12
  wire :cmp_r1e_din1, width: 12
  wire :cmp_r2a_din0, width: 12
  wire :cmp_r2a_din1, width: 12
  wire :cmp_r2b_din0, width: 12
  wire :cmp_r2b_din1, width: 12
  wire :cmp_r2c_din0, width: 12
  wire :cmp_r2c_din1, width: 12
  wire :cmp_r2d_din0, width: 12
  wire :cmp_r2d_din1, width: 12
  wire :cmp_r2e_din0, width: 12
  wire :cmp_r2e_din1, width: 12
  wire :rs_vld0_din0, width: 4
  wire :rs_vld0_din1, width: 4
  wire :rs_vld0_din2, width: 4
  wire :rs_vld0_dout, width: 4
  wire :rs_vld1_din0, width: 2
  wire :rs_vld1_din1, width: 2
  wire :rs_vld1_dout, width: 2
  wire :fx1_rs1byp_dout, width: 64
  wire :cmp_mbist_din0, width: 64
  wire :fx1_rs2byp_dout, width: 64
  wire :ecc_parity_2e_din, width: 32
  wire :ecc_parity_2o_din, width: 32
  wire :ecc_parity_1e_din, width: 32
  wire :ecc_parity_1o_din, width: 32
  wire :fsr0_in_sel0
  wire :fsr0_in_sel1
  wire :fsr0_in_din2, width: 12
  wire :fsr0_in_sel2
  wire :fsr0_in_dout, width: 12
  wire :fx1_fsr0_din0, width: 28
  wire :fx1_fsr0_din1, width: 28
  wire :fx1_fsr0_din2, width: 28
  wire :fx1_fsr0_din3, width: 28
  wire :fx1_fsr0_din4, width: 28
  wire :fx1_fsr0_din5, width: 28
  wire :fx1_fsr0_din6, width: 28
  wire :fx1_fsr0_din7, width: 28
  wire :fx1_fsr0_sel, width: 3
  wire :fx1_fsr0_en
  wire :fx1_fsr0_dout, width: 28
  wire :fsr1_in_sel0
  wire :fsr1_in_sel1
  wire :fsr1_in_din2, width: 12
  wire :fsr1_in_sel2
  wire :fsr1_in_dout, width: 12
  wire :fx1_fsr1_din0, width: 28
  wire :fx1_fsr1_din1, width: 28
  wire :fx1_fsr1_din2, width: 28
  wire :fx1_fsr1_din3, width: 28
  wire :fx1_fsr1_din4, width: 28
  wire :fx1_fsr1_din5, width: 28
  wire :fx1_fsr1_din6, width: 28
  wire :fx1_fsr1_din7, width: 28
  wire :fx1_fsr1_sel, width: 3
  wire :fx1_fsr1_en
  wire :fx1_fsr1_dout, width: 28
  wire :fsr2_in_sel0
  wire :fsr2_in_sel1
  wire :fsr2_in_din2, width: 12
  wire :fsr2_in_sel2
  wire :fsr2_in_dout, width: 12
  wire :fx1_fsr2_din0, width: 28
  wire :fx1_fsr2_din1, width: 28
  wire :fx1_fsr2_din2, width: 28
  wire :fx1_fsr2_din3, width: 28
  wire :fx1_fsr2_din4, width: 28
  wire :fx1_fsr2_din5, width: 28
  wire :fx1_fsr2_din6, width: 28
  wire :fx1_fsr2_din7, width: 28
  wire :fx1_fsr2_sel, width: 3
  wire :fx1_fsr2_en
  wire :fx1_fsr2_dout, width: 28
  wire :fsr3_in_sel0
  wire :fsr3_in_sel1
  wire :fsr3_in_din2, width: 12
  wire :fsr3_in_sel2
  wire :fsr3_in_dout, width: 12
  wire :fx1_fsr3_din0, width: 28
  wire :fx1_fsr3_din1, width: 28
  wire :fx1_fsr3_din2, width: 28
  wire :fx1_fsr3_din3, width: 28
  wire :fx1_fsr3_din4, width: 28
  wire :fx1_fsr3_din5, width: 28
  wire :fx1_fsr3_din6, width: 28
  wire :fx1_fsr3_din7, width: 28
  wire :fx1_fsr3_sel, width: 3
  wire :fx1_fsr3_en
  wire :fx1_fsr3_dout, width: 28
  wire :fsr4_in_sel0
  wire :fsr4_in_sel1
  wire :fsr4_in_din2, width: 12
  wire :fsr4_in_sel2
  wire :fsr4_in_dout, width: 12
  wire :fx1_fsr4_din0, width: 28
  wire :fx1_fsr4_din1, width: 28
  wire :fx1_fsr4_din2, width: 28
  wire :fx1_fsr4_din3, width: 28
  wire :fx1_fsr4_din4, width: 28
  wire :fx1_fsr4_din5, width: 28
  wire :fx1_fsr4_din6, width: 28
  wire :fx1_fsr4_din7, width: 28
  wire :fx1_fsr4_sel, width: 3
  wire :fx1_fsr4_en
  wire :fx1_fsr4_dout, width: 28
  wire :fsr5_in_sel0
  wire :fsr5_in_sel1
  wire :fsr5_in_din2, width: 12
  wire :fsr5_in_sel2
  wire :fsr5_in_dout, width: 12
  wire :fx1_fsr5_din0, width: 28
  wire :fx1_fsr5_din1, width: 28
  wire :fx1_fsr5_din2, width: 28
  wire :fx1_fsr5_din3, width: 28
  wire :fx1_fsr5_din4, width: 28
  wire :fx1_fsr5_din5, width: 28
  wire :fx1_fsr5_din6, width: 28
  wire :fx1_fsr5_din7, width: 28
  wire :fx1_fsr5_sel, width: 3
  wire :fx1_fsr5_en
  wire :fx1_fsr5_dout, width: 28
  wire :fsr6_in_sel0
  wire :fsr6_in_sel1
  wire :fsr6_in_din2, width: 12
  wire :fsr6_in_sel2
  wire :fsr6_in_dout, width: 12
  wire :fx1_fsr6_din0, width: 28
  wire :fx1_fsr6_din1, width: 28
  wire :fx1_fsr6_din2, width: 28
  wire :fx1_fsr6_din3, width: 28
  wire :fx1_fsr6_din4, width: 28
  wire :fx1_fsr6_din5, width: 28
  wire :fx1_fsr6_din6, width: 28
  wire :fx1_fsr6_din7, width: 28
  wire :fx1_fsr6_sel, width: 3
  wire :fx1_fsr6_en
  wire :fx1_fsr6_dout, width: 28
  wire :fsr7_in_sel0
  wire :fsr7_in_sel1
  wire :fsr7_in_din2, width: 12
  wire :fsr7_in_sel2
  wire :fsr7_in_dout, width: 12
  wire :fx1_fsr7_din0, width: 28
  wire :fx1_fsr7_din1, width: 28
  wire :fx1_fsr7_din2, width: 28
  wire :fx1_fsr7_din3, width: 28
  wire :fx1_fsr7_din4, width: 28
  wire :fx1_fsr7_din5, width: 28
  wire :fx1_fsr7_din6, width: 28
  wire :fx1_fsr7_din7, width: 28
  wire :fx1_fsr7_sel, width: 3
  wire :fx1_fsr7_en
  wire :fx1_fsr7_dout, width: 28
  wire :flop_rng1_4f_din, width: 31
  wire :flop_rng1_4f_dout, width: 31
  wire :flop_rng0_4f_din, width: 32
  wire :flop_rng0_4f_dout, width: 32
  wire :buf_rng1_din, width: 31
  wire :buf_rng1_dout, width: 31
  wire :buf_rng0_din, width: 32
  wire :buf_rng0_dout, width: 32
  wire :fx1_fsr_dout, width: 28
  wire :rs1fmt_din0, width: 64
  wire :rs1fmt_sel0
  wire :rs1fmt_din1, width: 64
  wire :rs1fmt_sel1
  wire :rs1fmt_din2, width: 64
  wire :rs1fmt_sel2
  wire :rs1fmt_din3, width: 64
  wire :rs1fmt_sel3
  wire :rs1fmt_sel4
  wire :rs1fmt_dout, width: 64
  wire :buf_rs1fmt_dout, width: 64
  wire :rs2fmt_din0, width: 64
  wire :rs2fmt_sel0
  wire :rs2fmt_din1, width: 64
  wire :rs2fmt_sel1
  wire :rs2fmt_din2, width: 64
  wire :rs2fmt_sel2
  wire :rs2fmt_din3, width: 64
  wire :rs2fmt_sel3
  wire :rs2fmt_sel4
  wire :rs2fmt_dout, width: 64
  wire :buf_rs2fmt_dout, width: 64
  wire :storefmt_din0, width: 64
  wire :storefmt_sel0
  wire :storefmt_sel1
  wire :storefmt_din2, width: 64
  wire :storefmt_sel2
  wire :storefmt_din3, width: 64
  wire :storefmt_sel3
  wire :storefmt_dout, width: 64
  wire :buf_storefmt_dout, width: 64
  wire :w2addr_din0, width: 12
  wire :w2addr_din1, width: 12
  wire :w2addr_din2, width: 12
  wire :w2addr_dout, width: 12
  wire :inv_vld_din, width: 5
  wire :inv_vld_dout, width: 5
  wire :even_en_ld_sel1
  wire :odd_en_ld_din0, width: 2
  wire :odd_en_ld_din1, width: 2
  wire :odd_en_ld_dout, width: 2
  wire :and_vld_din0, width: 2
  wire :and_vld_din1, width: 2
  wire :and_vld_din2, width: 2
  wire :and_vld_dout, width: 2
  wire :fpd_vld_din0, width: 2
  wire :fpd_vld_din1, width: 2
  wire :fpd_vld_dout, width: 2
  wire :fpd_odd_din0, width: 3
  wire :fpd_odd_din1, width: 3
  wire :fpd_odd_dout, width: 3
  wire :div_const_sel0
  wire :div_const_din1, width: 52
  wire :div_const_sel1
  wire :div_const_dout, width: 52
  wire :mux_w2data_din0, width: 64
  wire :mux_w2data_din1, width: 64
  wire :mux_w2data_din2, width: 64
  wire :mux_w2data_dout, width: 64
  wire :fw_w2data_dout, width: 64
  wire :fw_w1_dout, width: 64
  wire :fw_ldfsr_din, width: 26
  wire :fw_ldfsr_dout, width: 26
  wire :w2_vld_din0, width: 2
  wire :w2_vld_din1, width: 2
  wire :w2_vld_din2, width: 2
  wire :w2_vld_dout, width: 2
  wire :mux_w2mbist1_din0, width: 64
  wire :mux_w2mbist1_dout, width: 64
  wire :mux_w2mbist2_din0, width: 8
  wire :mux_w2mbist2_din1, width: 8
  wire :mux_w2mbist2_dout, width: 8
  wire :buf_w2mbist2_din, width: 8
  wire :buf_w2mbist2_dout, width: 8
  wire :fw1_w2data_dout, width: 64
  wire :pre_fld_vld_fb_0_0
  wire :pre_fld_vld_fb_1_1
  wire :pre_fpd_vld_fb_0_0
  wire :pre_fpd_vld_fb_1_1
  wire :ldfsr_data_fw_17_0, width: 18
  wire :ldfsr_data_fw_27_20, width: 8
  wire :fad_w2_vld_fw_0_0
  wire :fad_w2_vld_fw_1_1

  instance :test_rep0, FguFadDpBuffMacroDbuff32xRep1Width4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :e_01, FguFadDpMsffMacroWidth47
  port :e_01_din => [:e_01, :din]
  port :l2clk => [:e_01, :clk]
  port :main_clken => [:e_01, :en]
  port :se => [:e_01, :se]
  port :e_01_scanin => [:e_01, :scan_in]
  port :siclk => [:e_01, :siclk]
  port :soclk => [:e_01, :soclk]
  port :pce_ov => [:e_01, :pce_ov]
  port :stop => [:e_01, :stop]
  port [:e_01, :dout] => :e_01_dout
  port [:e_01, :scan_out] => :e_01_scanout

  instance :e_01_extra, FguFadDpMsffMacroWidth23
  port :e_01_extra_din => [:e_01_extra, :din]
  port :l2clk => [:e_01_extra, :clk]
  port :coreon_clken => [:e_01_extra, :en]
  port :se => [:e_01_extra, :se]
  port :e_01_extra_scanin => [:e_01_extra, :scan_in]
  port :siclk => [:e_01_extra, :siclk]
  port :soclk => [:e_01_extra, :soclk]
  port :pce_ov => [:e_01_extra, :pce_ov]
  port :stop => [:e_01_extra, :stop]
  port [:e_01_extra, :dout] => :e_01_extra_dout
  port [:e_01_extra, :scan_out] => :e_01_extra_scanout

  instance :and_q2, FguFadDpAndMacroPorts2Width2
  port :and_q2_din0 => [:and_q2, :din0]
  port :and_q2_din1 => [:and_q2, :din1]
  port [:and_q2, :dout] => :and_q2_dout

  instance :and_q3, FguFadDpAndMacroPorts2Width2
  port :and_q3_din0 => [:and_q3, :din0]
  port :and_q3_din1 => [:and_q3, :din1]
  port [:and_q3, :dout] => :and_q3_dout

  instance :and_q6, FguFadDpAndMacroPorts2Width2
  port :and_q6_din0 => [:and_q6, :din0]
  port :and_q6_din1 => [:and_q6, :din1]
  port [:and_q6, :dout] => :and_q6_dout

  instance :and_q7, FguFadDpAndMacroPorts2Width2
  port :and_q7_din0 => [:and_q7, :din0]
  port :and_q7_din1 => [:and_q7, :din1]
  port [:and_q7, :dout] => :and_q7_dout

  instance :and_q8, FguFadDpAndMacroPorts2Width2
  port :and_q8_din0 => [:and_q8, :din0]
  port :and_q8_din1 => [:and_q8, :din1]
  port [:and_q8, :dout] => :and_q8_dout

  instance :and_q9, FguFadDpAndMacroPorts2Width2
  port :and_q9_din0 => [:and_q9, :din0]
  port :and_q9_din1 => [:and_q9, :din1]
  port [:and_q9, :dout] => :and_q9_dout

  instance :cmp_r1a, FguFadDpCmpMacroWidth12
  port :cmp_r1a_din0 => [:cmp_r1a, :din0]
  port :cmp_r1a_din1 => [:cmp_r1a, :din1]
  port [:cmp_r1a, :dout] => :r1_w1_hit_fb

  instance :cmp_r1b, FguFadDpCmpMacroWidth12
  port :cmp_r1b_din0 => [:cmp_r1b, :din0]
  port :cmp_r1b_din1 => [:cmp_r1b, :din1]
  port [:cmp_r1b, :dout] => :r1_fld_hit_fb

  instance :cmp_r1c, FguFadDpCmpMacroWidth12
  port :cmp_r1c_din0 => [:cmp_r1c, :din0]
  port :cmp_r1c_din1 => [:cmp_r1c, :din1]
  port [:cmp_r1c, :dout] => :r1_w1_hit_fw

  instance :cmp_r1d, FguFadDpCmpMacroWidth12
  port :cmp_r1d_din0 => [:cmp_r1d, :din0]
  port :cmp_r1d_din1 => [:cmp_r1d, :din1]
  port [:cmp_r1d, :dout] => :r1_w2_hit_fw

  instance :cmp_r1e, FguFadDpCmpMacroWidth12
  port :cmp_r1e_din0 => [:cmp_r1e, :din0]
  port :cmp_r1e_din1 => [:cmp_r1e, :din1]
  port [:cmp_r1e, :dout] => :r1_w2_hit_fw1

  instance :cmp_r2a, FguFadDpCmpMacroWidth12
  port :cmp_r2a_din0 => [:cmp_r2a, :din0]
  port :cmp_r2a_din1 => [:cmp_r2a, :din1]
  port [:cmp_r2a, :dout] => :r2_w1_hit_fb

  instance :cmp_r2b, FguFadDpCmpMacroWidth12
  port :cmp_r2b_din0 => [:cmp_r2b, :din0]
  port :cmp_r2b_din1 => [:cmp_r2b, :din1]
  port [:cmp_r2b, :dout] => :r2_fld_hit_fb

  instance :cmp_r2c, FguFadDpCmpMacroWidth12
  port :cmp_r2c_din0 => [:cmp_r2c, :din0]
  port :cmp_r2c_din1 => [:cmp_r2c, :din1]
  port [:cmp_r2c, :dout] => :r2_w1_hit_fw

  instance :cmp_r2d, FguFadDpCmpMacroWidth12
  port :cmp_r2d_din0 => [:cmp_r2d, :din0]
  port :cmp_r2d_din1 => [:cmp_r2d, :din1]
  port [:cmp_r2d, :dout] => :r2_w2_hit_fw

  instance :cmp_r2e, FguFadDpCmpMacroWidth12
  port :cmp_r2e_din0 => [:cmp_r2e, :din0]
  port :cmp_r2e_din1 => [:cmp_r2e, :din1]
  port [:cmp_r2e, :dout] => :r2_w2_hit_fw1

  instance :rs_vld0, FguFadDpNorMacroPorts3Width4
  port :rs_vld0_din0 => [:rs_vld0, :din0]
  port :rs_vld0_din1 => [:rs_vld0, :din1]
  port :rs_vld0_din2 => [:rs_vld0, :din2]
  port [:rs_vld0, :dout] => :rs_vld0_dout

  instance :rs_vld1, FguFadDpNandMacroPorts2Width2
  port :rs_vld1_din0 => [:rs_vld1, :din0]
  port :rs_vld1_din1 => [:rs_vld1, :din1]
  port [:rs_vld1, :dout] => :rs_vld1_dout

  instance :fx1_rs1byp, FguFadDpMsffMacroDmux4xMuxAopePorts7Width64
  port :exu_fgu_rs1_e => [:fx1_rs1byp, :din0]
  port :lsu_fgu_fld_data_b => [:fx1_rs1byp, :din1]
  port :fpf_w1_result_fb => [:fx1_rs1byp, :din2]
  port :fad_nombi_w2_result_fw => [:fx1_rs1byp, :din3]
  port :w2_result_fw1 => [:fx1_rs1byp, :din4]
  port :w1_result_fw => [:fx1_rs1byp, :din5]
  port :frf_r1_data_e => [:fx1_rs1byp, :din6]
  port :fac_exu_src_e => [:fx1_rs1byp, :sel0]
  port :r1_fld_hit_fb => [:fx1_rs1byp, :sel1]
  port :r1_w1_hit_fb => [:fx1_rs1byp, :sel2]
  port :r1_w2_hit_fw => [:fx1_rs1byp, :sel3]
  port :r1_w2_hit_fw1 => [:fx1_rs1byp, :sel4]
  port :r1_w1_hit_fw => [:fx1_rs1byp, :sel5]
  port :l2clk => [:fx1_rs1byp, :clk]
  port :main_clken => [:fx1_rs1byp, :en]
  port :tcu_se_scancollar_out => [:fx1_rs1byp, :se]
  port :fx1_rs1byp_scanin => [:fx1_rs1byp, :scan_in]
  port :siclk => [:fx1_rs1byp, :siclk]
  port :soclk => [:fx1_rs1byp, :soclk]
  port :pce_ov => [:fx1_rs1byp, :pce_ov]
  port :stop => [:fx1_rs1byp, :stop]
  port [:fx1_rs1byp, :dout] => :fx1_rs1byp_dout
  port [:fx1_rs1byp, :scan_out] => :fx1_rs1byp_scanout

  instance :cmp_mbist, FguFadDpCmpMacroWidth64
  port :cmp_mbist_din0 => [:cmp_mbist, :din0]
  port :fad_rs1_fx1 => [:cmp_mbist, :din1]
  port [:cmp_mbist, :dout] => :fad_mbist_cmp64_fx1

  instance :fx1_rs2byp, FguFadDpMsffMacroDmux4xMuxAopePorts7Width64
  port :exu_fgu_rs2_e => [:fx1_rs2byp, :din0]
  port :lsu_fgu_fld_data_b => [:fx1_rs2byp, :din1]
  port :fpf_w1_result_fb => [:fx1_rs2byp, :din2]
  port :fad_nombi_w2_result_fw => [:fx1_rs2byp, :din3]
  port :w2_result_fw1 => [:fx1_rs2byp, :din4]
  port :w1_result_fw => [:fx1_rs2byp, :din5]
  port :frf_r2_data_e => [:fx1_rs2byp, :din6]
  port :fac_exu_src_e => [:fx1_rs2byp, :sel0]
  port :r2_fld_hit_fb => [:fx1_rs2byp, :sel1]
  port :r2_w1_hit_fb => [:fx1_rs2byp, :sel2]
  port :r2_w2_hit_fw => [:fx1_rs2byp, :sel3]
  port :r2_w2_hit_fw1 => [:fx1_rs2byp, :sel4]
  port :r2_w1_hit_fw => [:fx1_rs2byp, :sel5]
  port :l2clk => [:fx1_rs2byp, :clk]
  port :main_clken => [:fx1_rs2byp, :en]
  port :tcu_se_scancollar_out => [:fx1_rs2byp, :se]
  port :fx1_rs2byp_scanin => [:fx1_rs2byp, :scan_in]
  port :siclk => [:fx1_rs2byp, :siclk]
  port :soclk => [:fx1_rs2byp, :soclk]
  port :pce_ov => [:fx1_rs2byp, :pce_ov]
  port :stop => [:fx1_rs2byp, :stop]
  port [:fx1_rs2byp, :dout] => :fx1_rs2byp_dout
  port [:fx1_rs2byp, :scan_out] => :fx1_rs2byp_scanout

  instance :ecc_parity_2e, FguFadDpPrtyMacroWidth32
  port :ecc_parity_2e_din => [:ecc_parity_2e, :din]
  port [:ecc_parity_2e, :dout] => :fad_i_parity_2e_fx1

  instance :ecc_parity_2o, FguFadDpPrtyMacroWidth32
  port :ecc_parity_2o_din => [:ecc_parity_2o, :din]
  port [:ecc_parity_2o, :dout] => :fad_i_parity_2o_fx1

  instance :ecc_parity_1e, FguFadDpPrtyMacroWidth32
  port :ecc_parity_1e_din => [:ecc_parity_1e, :din]
  port [:ecc_parity_1e, :dout] => :fad_i_parity_1e_fx1

  instance :ecc_parity_1o, FguFadDpPrtyMacroWidth32
  port :ecc_parity_1o_din => [:ecc_parity_1o, :din]
  port [:ecc_parity_1o, :dout] => :fad_i_parity_1o_fx1

  instance :fsr0_in, FguFadDpMuxMacroMuxAonpePorts3Stack32lWidth12
  port :fpc_fsr_w1_result_fw => [:fsr0_in, :din0]
  port :fsr0_in_sel0 => [:fsr0_in, :sel0]
  port :fpc_fsr_w2_result_fw => [:fsr0_in, :din1]
  port :fsr0_in_sel1 => [:fsr0_in, :sel1]
  port :fsr0_in_din2 => [:fsr0_in, :din2]
  port :fsr0_in_sel2 => [:fsr0_in, :sel2]
  port [:fsr0_in, :dout] => :fsr0_in_dout

  instance :fx1_fsr0, FguFadDpMsffMacroMuxAodecPorts8Stack32lWidth28
  port :fx1_fsr0_din0 => [:fx1_fsr0, :din0]
  port :fx1_fsr0_din1 => [:fx1_fsr0, :din1]
  port :fx1_fsr0_din2 => [:fx1_fsr0, :din2]
  port :fx1_fsr0_din3 => [:fx1_fsr0, :din3]
  port :fx1_fsr0_din4 => [:fx1_fsr0, :din4]
  port :fx1_fsr0_din5 => [:fx1_fsr0, :din5]
  port :fx1_fsr0_din6 => [:fx1_fsr0, :din6]
  port :fx1_fsr0_din7 => [:fx1_fsr0, :din7]
  port :fx1_fsr0_sel => [:fx1_fsr0, :sel]
  port :l2clk => [:fx1_fsr0, :clk]
  port :fx1_fsr0_en => [:fx1_fsr0, :en]
  port :lb_scan_en_wmr => [:fx1_fsr0, :se]
  port :fx1_fsr0_wmr_scanin => [:fx1_fsr0, :scan_in]
  port :spc_aclk_wmr => [:fx1_fsr0, :siclk]
  port :soclk => [:fx1_fsr0, :soclk]
  port :pce_ov => [:fx1_fsr0, :pce_ov]
  port :stop => [:fx1_fsr0, :stop]
  port [:fx1_fsr0, :dout] => :fx1_fsr0_dout
  port [:fx1_fsr0, :scan_out] => :fx1_fsr0_wmr_scanout

  instance :fsr1_in, FguFadDpMuxMacroMuxAonpePorts3Stack32lWidth12
  port :fpc_fsr_w1_result_fw => [:fsr1_in, :din0]
  port :fsr1_in_sel0 => [:fsr1_in, :sel0]
  port :fpc_fsr_w2_result_fw => [:fsr1_in, :din1]
  port :fsr1_in_sel1 => [:fsr1_in, :sel1]
  port :fsr1_in_din2 => [:fsr1_in, :din2]
  port :fsr1_in_sel2 => [:fsr1_in, :sel2]
  port [:fsr1_in, :dout] => :fsr1_in_dout

  instance :fx1_fsr1, FguFadDpMsffMacroMuxAodecPorts8Stack32lWidth28
  port :fx1_fsr1_din0 => [:fx1_fsr1, :din0]
  port :fx1_fsr1_din1 => [:fx1_fsr1, :din1]
  port :fx1_fsr1_din2 => [:fx1_fsr1, :din2]
  port :fx1_fsr1_din3 => [:fx1_fsr1, :din3]
  port :fx1_fsr1_din4 => [:fx1_fsr1, :din4]
  port :fx1_fsr1_din5 => [:fx1_fsr1, :din5]
  port :fx1_fsr1_din6 => [:fx1_fsr1, :din6]
  port :fx1_fsr1_din7 => [:fx1_fsr1, :din7]
  port :fx1_fsr1_sel => [:fx1_fsr1, :sel]
  port :l2clk => [:fx1_fsr1, :clk]
  port :fx1_fsr1_en => [:fx1_fsr1, :en]
  port :lb_scan_en_wmr => [:fx1_fsr1, :se]
  port :fx1_fsr1_wmr_scanin => [:fx1_fsr1, :scan_in]
  port :spc_aclk_wmr => [:fx1_fsr1, :siclk]
  port :soclk => [:fx1_fsr1, :soclk]
  port :pce_ov => [:fx1_fsr1, :pce_ov]
  port :stop => [:fx1_fsr1, :stop]
  port [:fx1_fsr1, :dout] => :fx1_fsr1_dout
  port [:fx1_fsr1, :scan_out] => :fx1_fsr1_wmr_scanout

  instance :fsr2_in, FguFadDpMuxMacroMuxAonpePorts3Stack32lWidth12
  port :fpc_fsr_w1_result_fw => [:fsr2_in, :din0]
  port :fsr2_in_sel0 => [:fsr2_in, :sel0]
  port :fpc_fsr_w2_result_fw => [:fsr2_in, :din1]
  port :fsr2_in_sel1 => [:fsr2_in, :sel1]
  port :fsr2_in_din2 => [:fsr2_in, :din2]
  port :fsr2_in_sel2 => [:fsr2_in, :sel2]
  port [:fsr2_in, :dout] => :fsr2_in_dout

  instance :fx1_fsr2, FguFadDpMsffMacroMuxAodecPorts8Stack32lWidth28
  port :fx1_fsr2_din0 => [:fx1_fsr2, :din0]
  port :fx1_fsr2_din1 => [:fx1_fsr2, :din1]
  port :fx1_fsr2_din2 => [:fx1_fsr2, :din2]
  port :fx1_fsr2_din3 => [:fx1_fsr2, :din3]
  port :fx1_fsr2_din4 => [:fx1_fsr2, :din4]
  port :fx1_fsr2_din5 => [:fx1_fsr2, :din5]
  port :fx1_fsr2_din6 => [:fx1_fsr2, :din6]
  port :fx1_fsr2_din7 => [:fx1_fsr2, :din7]
  port :fx1_fsr2_sel => [:fx1_fsr2, :sel]
  port :l2clk => [:fx1_fsr2, :clk]
  port :fx1_fsr2_en => [:fx1_fsr2, :en]
  port :lb_scan_en_wmr => [:fx1_fsr2, :se]
  port :fx1_fsr2_wmr_scanin => [:fx1_fsr2, :scan_in]
  port :spc_aclk_wmr => [:fx1_fsr2, :siclk]
  port :soclk => [:fx1_fsr2, :soclk]
  port :pce_ov => [:fx1_fsr2, :pce_ov]
  port :stop => [:fx1_fsr2, :stop]
  port [:fx1_fsr2, :dout] => :fx1_fsr2_dout
  port [:fx1_fsr2, :scan_out] => :fx1_fsr2_wmr_scanout

  instance :fsr3_in, FguFadDpMuxMacroMuxAonpePorts3Stack32lWidth12
  port :fpc_fsr_w1_result_fw => [:fsr3_in, :din0]
  port :fsr3_in_sel0 => [:fsr3_in, :sel0]
  port :fpc_fsr_w2_result_fw => [:fsr3_in, :din1]
  port :fsr3_in_sel1 => [:fsr3_in, :sel1]
  port :fsr3_in_din2 => [:fsr3_in, :din2]
  port :fsr3_in_sel2 => [:fsr3_in, :sel2]
  port [:fsr3_in, :dout] => :fsr3_in_dout

  instance :fx1_fsr3, FguFadDpMsffMacroMuxAodecPorts8Stack32lWidth28
  port :fx1_fsr3_din0 => [:fx1_fsr3, :din0]
  port :fx1_fsr3_din1 => [:fx1_fsr3, :din1]
  port :fx1_fsr3_din2 => [:fx1_fsr3, :din2]
  port :fx1_fsr3_din3 => [:fx1_fsr3, :din3]
  port :fx1_fsr3_din4 => [:fx1_fsr3, :din4]
  port :fx1_fsr3_din5 => [:fx1_fsr3, :din5]
  port :fx1_fsr3_din6 => [:fx1_fsr3, :din6]
  port :fx1_fsr3_din7 => [:fx1_fsr3, :din7]
  port :fx1_fsr3_sel => [:fx1_fsr3, :sel]
  port :l2clk => [:fx1_fsr3, :clk]
  port :fx1_fsr3_en => [:fx1_fsr3, :en]
  port :lb_scan_en_wmr => [:fx1_fsr3, :se]
  port :fx1_fsr3_wmr_scanin => [:fx1_fsr3, :scan_in]
  port :spc_aclk_wmr => [:fx1_fsr3, :siclk]
  port :soclk => [:fx1_fsr3, :soclk]
  port :pce_ov => [:fx1_fsr3, :pce_ov]
  port :stop => [:fx1_fsr3, :stop]
  port [:fx1_fsr3, :dout] => :fx1_fsr3_dout
  port [:fx1_fsr3, :scan_out] => :fx1_fsr3_wmr_scanout

  instance :fsr4_in, FguFadDpMuxMacroMuxAonpePorts3Stack32lWidth12
  port :fpc_fsr_w1_result_fw => [:fsr4_in, :din0]
  port :fsr4_in_sel0 => [:fsr4_in, :sel0]
  port :fpc_fsr_w2_result_fw => [:fsr4_in, :din1]
  port :fsr4_in_sel1 => [:fsr4_in, :sel1]
  port :fsr4_in_din2 => [:fsr4_in, :din2]
  port :fsr4_in_sel2 => [:fsr4_in, :sel2]
  port [:fsr4_in, :dout] => :fsr4_in_dout

  instance :fx1_fsr4, FguFadDpMsffMacroMuxAodecPorts8Stack32lWidth28
  port :fx1_fsr4_din0 => [:fx1_fsr4, :din0]
  port :fx1_fsr4_din1 => [:fx1_fsr4, :din1]
  port :fx1_fsr4_din2 => [:fx1_fsr4, :din2]
  port :fx1_fsr4_din3 => [:fx1_fsr4, :din3]
  port :fx1_fsr4_din4 => [:fx1_fsr4, :din4]
  port :fx1_fsr4_din5 => [:fx1_fsr4, :din5]
  port :fx1_fsr4_din6 => [:fx1_fsr4, :din6]
  port :fx1_fsr4_din7 => [:fx1_fsr4, :din7]
  port :fx1_fsr4_sel => [:fx1_fsr4, :sel]
  port :l2clk => [:fx1_fsr4, :clk]
  port :fx1_fsr4_en => [:fx1_fsr4, :en]
  port :lb_scan_en_wmr => [:fx1_fsr4, :se]
  port :fx1_fsr4_wmr_scanin => [:fx1_fsr4, :scan_in]
  port :spc_aclk_wmr => [:fx1_fsr4, :siclk]
  port :soclk => [:fx1_fsr4, :soclk]
  port :pce_ov => [:fx1_fsr4, :pce_ov]
  port :stop => [:fx1_fsr4, :stop]
  port [:fx1_fsr4, :dout] => :fx1_fsr4_dout
  port [:fx1_fsr4, :scan_out] => :fx1_fsr4_wmr_scanout

  instance :fsr5_in, FguFadDpMuxMacroMuxAonpePorts3Stack32lWidth12
  port :fpc_fsr_w1_result_fw => [:fsr5_in, :din0]
  port :fsr5_in_sel0 => [:fsr5_in, :sel0]
  port :fpc_fsr_w2_result_fw => [:fsr5_in, :din1]
  port :fsr5_in_sel1 => [:fsr5_in, :sel1]
  port :fsr5_in_din2 => [:fsr5_in, :din2]
  port :fsr5_in_sel2 => [:fsr5_in, :sel2]
  port [:fsr5_in, :dout] => :fsr5_in_dout

  instance :fx1_fsr5, FguFadDpMsffMacroMuxAodecPorts8Stack32lWidth28
  port :fx1_fsr5_din0 => [:fx1_fsr5, :din0]
  port :fx1_fsr5_din1 => [:fx1_fsr5, :din1]
  port :fx1_fsr5_din2 => [:fx1_fsr5, :din2]
  port :fx1_fsr5_din3 => [:fx1_fsr5, :din3]
  port :fx1_fsr5_din4 => [:fx1_fsr5, :din4]
  port :fx1_fsr5_din5 => [:fx1_fsr5, :din5]
  port :fx1_fsr5_din6 => [:fx1_fsr5, :din6]
  port :fx1_fsr5_din7 => [:fx1_fsr5, :din7]
  port :fx1_fsr5_sel => [:fx1_fsr5, :sel]
  port :l2clk => [:fx1_fsr5, :clk]
  port :fx1_fsr5_en => [:fx1_fsr5, :en]
  port :lb_scan_en_wmr => [:fx1_fsr5, :se]
  port :fx1_fsr5_wmr_scanin => [:fx1_fsr5, :scan_in]
  port :spc_aclk_wmr => [:fx1_fsr5, :siclk]
  port :soclk => [:fx1_fsr5, :soclk]
  port :pce_ov => [:fx1_fsr5, :pce_ov]
  port :stop => [:fx1_fsr5, :stop]
  port [:fx1_fsr5, :dout] => :fx1_fsr5_dout
  port [:fx1_fsr5, :scan_out] => :fx1_fsr5_wmr_scanout

  instance :fsr6_in, FguFadDpMuxMacroMuxAonpePorts3Stack32lWidth12
  port :fpc_fsr_w1_result_fw => [:fsr6_in, :din0]
  port :fsr6_in_sel0 => [:fsr6_in, :sel0]
  port :fpc_fsr_w2_result_fw => [:fsr6_in, :din1]
  port :fsr6_in_sel1 => [:fsr6_in, :sel1]
  port :fsr6_in_din2 => [:fsr6_in, :din2]
  port :fsr6_in_sel2 => [:fsr6_in, :sel2]
  port [:fsr6_in, :dout] => :fsr6_in_dout

  instance :fx1_fsr6, FguFadDpMsffMacroMuxAodecPorts8Stack32lWidth28
  port :fx1_fsr6_din0 => [:fx1_fsr6, :din0]
  port :fx1_fsr6_din1 => [:fx1_fsr6, :din1]
  port :fx1_fsr6_din2 => [:fx1_fsr6, :din2]
  port :fx1_fsr6_din3 => [:fx1_fsr6, :din3]
  port :fx1_fsr6_din4 => [:fx1_fsr6, :din4]
  port :fx1_fsr6_din5 => [:fx1_fsr6, :din5]
  port :fx1_fsr6_din6 => [:fx1_fsr6, :din6]
  port :fx1_fsr6_din7 => [:fx1_fsr6, :din7]
  port :fx1_fsr6_sel => [:fx1_fsr6, :sel]
  port :l2clk => [:fx1_fsr6, :clk]
  port :fx1_fsr6_en => [:fx1_fsr6, :en]
  port :lb_scan_en_wmr => [:fx1_fsr6, :se]
  port :fx1_fsr6_wmr_scanin => [:fx1_fsr6, :scan_in]
  port :spc_aclk_wmr => [:fx1_fsr6, :siclk]
  port :soclk => [:fx1_fsr6, :soclk]
  port :pce_ov => [:fx1_fsr6, :pce_ov]
  port :stop => [:fx1_fsr6, :stop]
  port [:fx1_fsr6, :dout] => :fx1_fsr6_dout
  port [:fx1_fsr6, :scan_out] => :fx1_fsr6_wmr_scanout

  instance :fsr7_in, FguFadDpMuxMacroMuxAonpePorts3Stack32lWidth12
  port :fpc_fsr_w1_result_fw => [:fsr7_in, :din0]
  port :fsr7_in_sel0 => [:fsr7_in, :sel0]
  port :fpc_fsr_w2_result_fw => [:fsr7_in, :din1]
  port :fsr7_in_sel1 => [:fsr7_in, :sel1]
  port :fsr7_in_din2 => [:fsr7_in, :din2]
  port :fsr7_in_sel2 => [:fsr7_in, :sel2]
  port [:fsr7_in, :dout] => :fsr7_in_dout

  instance :fx1_fsr7, FguFadDpMsffMacroMuxAodecPorts8Stack32lWidth28
  port :fx1_fsr7_din0 => [:fx1_fsr7, :din0]
  port :fx1_fsr7_din1 => [:fx1_fsr7, :din1]
  port :fx1_fsr7_din2 => [:fx1_fsr7, :din2]
  port :fx1_fsr7_din3 => [:fx1_fsr7, :din3]
  port :fx1_fsr7_din4 => [:fx1_fsr7, :din4]
  port :fx1_fsr7_din5 => [:fx1_fsr7, :din5]
  port :fx1_fsr7_din6 => [:fx1_fsr7, :din6]
  port :fx1_fsr7_din7 => [:fx1_fsr7, :din7]
  port :fx1_fsr7_sel => [:fx1_fsr7, :sel]
  port :l2clk => [:fx1_fsr7, :clk]
  port :fx1_fsr7_en => [:fx1_fsr7, :en]
  port :lb_scan_en_wmr => [:fx1_fsr7, :se]
  port :fx1_fsr7_wmr_scanin => [:fx1_fsr7, :scan_in]
  port :spc_aclk_wmr => [:fx1_fsr7, :siclk]
  port :soclk => [:fx1_fsr7, :soclk]
  port :pce_ov => [:fx1_fsr7, :pce_ov]
  port :stop => [:fx1_fsr7, :stop]
  port [:fx1_fsr7, :dout] => :fx1_fsr7_dout
  port [:fx1_fsr7, :scan_out] => :fx1_fsr7_wmr_scanout

  instance :flop_rng1_4f, FguFadDpMsffMacroStack32lWidth31
  port :flop_rng1_4f_din => [:flop_rng1_4f, :din]
  port :l2clk => [:flop_rng1_4f, :clk]
  port :asi_clken => [:flop_rng1_4f, :en]
  port :se => [:flop_rng1_4f, :se]
  port :flop_rng1_4f_scanin => [:flop_rng1_4f, :scan_in]
  port :siclk => [:flop_rng1_4f, :siclk]
  port :soclk => [:flop_rng1_4f, :soclk]
  port :pce_ov => [:flop_rng1_4f, :pce_ov]
  port :stop => [:flop_rng1_4f, :stop]
  port [:flop_rng1_4f, :dout] => :flop_rng1_4f_dout
  port [:flop_rng1_4f, :scan_out] => :flop_rng1_4f_scanout

  instance :flop_rng0_4f, FguFadDpMsffMacroStack32lWidth32
  port :flop_rng0_4f_din => [:flop_rng0_4f, :din]
  port :l2clk => [:flop_rng0_4f, :clk]
  port :asi_clken => [:flop_rng0_4f, :en]
  port :se => [:flop_rng0_4f, :se]
  port :flop_rng0_4f_scanin => [:flop_rng0_4f, :scan_in]
  port :siclk => [:flop_rng0_4f, :siclk]
  port :soclk => [:flop_rng0_4f, :soclk]
  port :pce_ov => [:flop_rng0_4f, :pce_ov]
  port :stop => [:flop_rng0_4f, :stop]
  port [:flop_rng0_4f, :dout] => :flop_rng0_4f_dout
  port [:flop_rng0_4f, :scan_out] => :flop_rng0_4f_scanout

  instance :buf_rng1, FguFadDpBuffMacroRep1Stack32lWidth31
  port :buf_rng1_din => [:buf_rng1, :din]
  port [:buf_rng1, :dout] => :buf_rng1_dout

  instance :buf_rng0, FguFadDpBuffMacroRep1Stack32lWidth32
  port :buf_rng0_din => [:buf_rng0, :din]
  port [:buf_rng0, :dout] => :buf_rng0_dout

  instance :fx1_fsr, FguFadDpMsffMacroMuxAodecPorts8Stack32lWidth28
  port :fsr0_fx1 => [:fx1_fsr, :din0]
  port :fsr1_fx1 => [:fx1_fsr, :din1]
  port :fsr2_fx1 => [:fx1_fsr, :din2]
  port :fsr3_fx1 => [:fx1_fsr, :din3]
  port :fsr4_fx1 => [:fx1_fsr, :din4]
  port :fsr5_fx1 => [:fx1_fsr, :din5]
  port :fsr6_fx1 => [:fx1_fsr, :din6]
  port :fsr7_fx1 => [:fx1_fsr, :din7]
  port :fac_tid_e => [:fx1_fsr, :sel]
  port :l2clk => [:fx1_fsr, :clk]
  port :main_clken => [:fx1_fsr, :en]
  port :se => [:fx1_fsr, :se]
  port :fx1_fsr_scanin => [:fx1_fsr, :scan_in]
  port :siclk => [:fx1_fsr, :siclk]
  port :soclk => [:fx1_fsr, :soclk]
  port :pce_ov => [:fx1_fsr, :pce_ov]
  port :stop => [:fx1_fsr, :stop]
  port [:fx1_fsr, :dout] => :fx1_fsr_dout
  port [:fx1_fsr, :scan_out] => :fx1_fsr_scanout

  instance :rs1fmt, FguFadDpMuxMacroMuxAonpePorts5Width64
  port :rs1fmt_din0 => [:rs1fmt, :din0]
  port :rs1fmt_sel0 => [:rs1fmt, :sel0]
  port :rs1fmt_din1 => [:rs1fmt, :din1]
  port :rs1fmt_sel1 => [:rs1fmt, :sel1]
  port :rs1fmt_din2 => [:rs1fmt, :din2]
  port :rs1fmt_sel2 => [:rs1fmt, :sel2]
  port :rs1fmt_din3 => [:rs1fmt, :din3]
  port :rs1fmt_sel3 => [:rs1fmt, :sel3]
  port :fad_rs1_fx1 => [:rs1fmt, :din4]
  port :rs1fmt_sel4 => [:rs1fmt, :sel4]
  port [:rs1fmt, :dout] => :rs1fmt_dout

  instance :buf_rs1fmt, FguFadDpBuffMacroWidth64
  port :rs1_fmt_fx1 => [:buf_rs1fmt, :din]
  port [:buf_rs1fmt, :dout] => :buf_rs1fmt_dout

  instance :rs2fmt, FguFadDpMuxMacroMuxAonpePorts5Width64
  port :rs2fmt_din0 => [:rs2fmt, :din0]
  port :rs2fmt_sel0 => [:rs2fmt, :sel0]
  port :rs2fmt_din1 => [:rs2fmt, :din1]
  port :rs2fmt_sel1 => [:rs2fmt, :sel1]
  port :rs2fmt_din2 => [:rs2fmt, :din2]
  port :rs2fmt_sel2 => [:rs2fmt, :sel2]
  port :rs2fmt_din3 => [:rs2fmt, :din3]
  port :rs2fmt_sel3 => [:rs2fmt, :sel3]
  port :fad_rs2_fx1 => [:rs2fmt, :din4]
  port :rs2fmt_sel4 => [:rs2fmt, :sel4]
  port [:rs2fmt, :dout] => :rs2fmt_dout

  instance :buf_rs2fmt, FguFadDpBuffMacroWidth64
  port :rs2_fmt_fx1 => [:buf_rs2fmt, :din]
  port [:buf_rs2fmt, :dout] => :buf_rs2fmt_dout

  instance :storefmt, FguFadDpMuxMacroMuxAonpePorts4Width64
  port :storefmt_din0 => [:storefmt, :din0]
  port :storefmt_sel0 => [:storefmt, :sel0]
  port :fad_rs2_fx1 => [:storefmt, :din1]
  port :storefmt_sel1 => [:storefmt, :sel1]
  port :storefmt_din2 => [:storefmt, :din2]
  port :storefmt_sel2 => [:storefmt, :sel2]
  port :storefmt_din3 => [:storefmt, :din3]
  port :storefmt_sel3 => [:storefmt, :sel3]
  port [:storefmt, :dout] => :storefmt_dout

  instance :buf_storefmt, FguFadDpBuffMacroRep1Width64
  port :fst_data_fx1 => [:buf_storefmt, :din]
  port [:buf_storefmt, :dout] => :buf_storefmt_dout

  instance :w2addr, FguFadDpMuxMacroMuxAopePorts3Width12
  port :w2addr_din0 => [:w2addr, :din0]
  port :w2addr_din1 => [:w2addr, :din1]
  port :w2addr_din2 => [:w2addr, :din2]
  port :div_finish_fltd_fb => [:w2addr, :sel0]
  port :div_finish_flts_fb => [:w2addr, :sel1]
  port [:w2addr, :dout] => :w2addr_dout

  instance :inv_vld, FguFadDpInvMacroWidth5
  port :inv_vld_din => [:inv_vld, :din]
  port [:inv_vld, :dout] => :inv_vld_dout

  instance :even_en_ld, FguFadDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :lsu_fgu_fld_32b_b => [:even_en_ld, :din0]
  port :lsu_fgu_fld_odd32b_b_ => [:even_en_ld, :sel0]
  port :lsu_fgu_fld_32b_b_ => [:even_en_ld, :din1]
  port :even_en_ld_sel1 => [:even_en_ld, :sel1]
  port [:even_en_ld, :dout] => :fld_w2_even_en_fb

  instance :odd_en_ld, FguFadDpOrMacroPorts2Width2
  port :odd_en_ld_din0 => [:odd_en_ld, :din0]
  port :odd_en_ld_din1 => [:odd_en_ld, :din1]
  port [:odd_en_ld, :dout] => :odd_en_ld_dout

  instance :and_vld, FguFadDpAndMacroPorts3Width2
  port :and_vld_din0 => [:and_vld, :din0]
  port :and_vld_din1 => [:and_vld, :din1]
  port :and_vld_din2 => [:and_vld, :din2]
  port [:and_vld, :dout] => :and_vld_dout

  instance :fpd_vld, FguFadDpMuxMacroBuffselNoneMuxAonpePorts2Width2
  port :fpd_vld_din0 => [:fpd_vld, :din0]
  port :fpd_trap_fb_ => [:fpd_vld, :sel0]
  port :fpd_vld_din1 => [:fpd_vld, :din1]
  port :fpd_trap_fb_ => [:fpd_vld, :sel1]
  port [:fpd_vld, :dout] => :fpd_vld_dout

  instance :fpd_odd, FguFadDpAndMacroPorts2Width3
  port :fpd_odd_din0 => [:fpd_odd, :din0]
  port :fpd_odd_din1 => [:fpd_odd, :din1]
  port [:fpd_odd, :dout] => :fpd_odd_dout

  instance :div_const, FguFadDpMuxMacroMuxAonpePorts2Width52
  port :fdd_result_rep0 => [:div_const, :din0]
  port :div_const_sel0 => [:div_const, :sel0]
  port :div_const_din1 => [:div_const, :din1]
  port :div_const_sel1 => [:div_const, :sel1]
  port [:div_const, :dout] => :div_const_dout

  instance :mux_w2data, FguFadDpMuxMacroMuxAopePorts4Width64
  port :mux_w2data_din0 => [:mux_w2data, :din0]
  port :mux_w2data_din1 => [:mux_w2data, :din1]
  port :mux_w2data_din2 => [:mux_w2data, :din2]
  port :lsu_fgu_fld_data_b => [:mux_w2data, :din3]
  port :div_finish_fltd_fb => [:mux_w2data, :sel0]
  port :fpd_vld_odd32b_fb => [:mux_w2data, :sel1]
  port :div_finish_flts_fb => [:mux_w2data, :sel2]
  port [:mux_w2data, :dout] => :mux_w2data_dout

  instance :fw_w2data, FguFadDpMsffMacroWidth64
  port :w2_result_fb => [:fw_w2data, :din]
  port :l2clk => [:fw_w2data, :clk]
  port :coreon_clken => [:fw_w2data, :en]
  port :se => [:fw_w2data, :se]
  port :fw_w2data_scanin => [:fw_w2data, :scan_in]
  port :siclk => [:fw_w2data, :siclk]
  port :soclk => [:fw_w2data, :soclk]
  port :pce_ov => [:fw_w2data, :pce_ov]
  port :stop => [:fw_w2data, :stop]
  port [:fw_w2data, :dout] => :fw_w2data_dout
  port [:fw_w2data, :scan_out] => :fw_w2data_scanout

  instance :fw_w1, FguFadDpMsffMacroWidth64
  port :fpf_w1_result_fb => [:fw_w1, :din]
  port :l2clk => [:fw_w1, :clk]
  port :main_clken => [:fw_w1, :en]
  port :se => [:fw_w1, :se]
  port :fw_w1_scanin => [:fw_w1, :scan_in]
  port :siclk => [:fw_w1, :siclk]
  port :soclk => [:fw_w1, :soclk]
  port :pce_ov => [:fw_w1, :pce_ov]
  port :stop => [:fw_w1, :stop]
  port [:fw_w1, :dout] => :fw_w1_dout
  port [:fw_w1, :scan_out] => :fw_w1_scanout

  instance :fw_ldfsr, FguFadDpMsffMacroStack32lWidth26
  port :fw_ldfsr_din => [:fw_ldfsr, :din]
  port :l2clk => [:fw_ldfsr, :clk]
  port :lsu_fgu_fld_b => [:fw_ldfsr, :en]
  port :se => [:fw_ldfsr, :se]
  port :fw_ldfsr_scanin => [:fw_ldfsr, :scan_in]
  port :siclk => [:fw_ldfsr, :siclk]
  port :soclk => [:fw_ldfsr, :soclk]
  port :pce_ov => [:fw_ldfsr, :pce_ov]
  port :stop => [:fw_ldfsr, :stop]
  port [:fw_ldfsr, :dout] => :fw_ldfsr_dout
  port [:fw_ldfsr, :scan_out] => :fw_ldfsr_scanout

  instance :inv_mbist_run, FguFadDpInvMacroWidth1
  port :mbist_run_1f => [:inv_mbist_run, :din]
  port [:inv_mbist_run, :dout] => :mbist_run_1f_

  instance :w2_vld, FguFadDpMuxMacroBuffselNoneMuxAonpePorts3Width2
  port :w2_vld_din0 => [:w2_vld, :din0]
  port :lsu_fgu_fld_vld_w => [:w2_vld, :sel0]
  port :w2_vld_din1 => [:w2_vld, :din1]
  port :mbist_run_1f_ => [:w2_vld, :sel1]
  port :w2_vld_din2 => [:w2_vld, :din2]
  port :mbist_run_1f => [:w2_vld, :sel2]
  port [:w2_vld, :dout] => :w2_vld_dout

  instance :mux_w2mbist1, FguFadDpMuxMacroMuxPgpePorts2Width64
  port :mux_w2mbist1_din0 => [:mux_w2mbist1, :din0]
  port :fad_nombi_w2_result_fw => [:mux_w2mbist1, :din1]
  port :mbist_run_1f => [:mux_w2mbist1, :sel0]
  port [:mux_w2mbist1, :dout] => :mux_w2mbist1_dout

  instance :mux_w2mbist2, FguFadDpMuxMacroBuffselNoneMuxAonpePorts2Width8
  port :mux_w2mbist2_din0 => [:mux_w2mbist2, :din0]
  port :mbist_run_1f => [:mux_w2mbist2, :sel0]
  port :mux_w2mbist2_din1 => [:mux_w2mbist2, :din1]
  port :mbist_run_1f_ => [:mux_w2mbist2, :sel1]
  port [:mux_w2mbist2, :dout] => :mux_w2mbist2_dout

  instance :buf_w2mbist2, FguFadDpBuffMacroWidth8
  port :buf_w2mbist2_din => [:buf_w2mbist2, :din]
  port [:buf_w2mbist2, :dout] => :buf_w2mbist2_dout

  instance :fw1_w2data, FguFadDpMsffMacroMinbuff1Width64
  port :fad_nombi_w2_result_fw => [:fw1_w2data, :din]
  port :l2clk => [:fw1_w2data, :clk]
  port :main_clken => [:fw1_w2data, :en]
  port :se => [:fw1_w2data, :se]
  port :fw1_w2data_scanin => [:fw1_w2data, :scan_in]
  port :siclk => [:fw1_w2data, :siclk]
  port :soclk => [:fw1_w2data, :soclk]
  port :pce_ov => [:fw1_w2data, :pce_ov]
  port :stop => [:fw1_w2data, :stop]
  port [:fw1_w2data, :dout] => :fw1_w2data_dout
  port [:fw1_w2data, :scan_out] => :fw1_w2data_scanout

  behavior do
    stop <= lit(0, width: 1)
    fgu_fld_fcc_fx3 <= fw_ldfsr_dout[7..0]
    e_01_scanin <= scan_in
    e_01_extra_scanin <= e_01_scanout
    fx1_rs1byp_scanin <= e_01_extra_scanout
    fx1_rs2byp_scanin <= fx1_rs1byp_scanout
    flop_rng1_4f_scanin <= fx1_rs2byp_scanout
    flop_rng0_4f_scanin <= flop_rng1_4f_scanout
    fx1_fsr_scanin <= flop_rng0_4f_scanout
    fw_w2data_scanin <= fx1_fsr_scanout
    fw_w1_scanin <= fw_w2data_scanout
    fw_ldfsr_scanin <= fw_w1_scanout
    fw1_w2data_scanin <= fw_ldfsr_scanout
    scan_out <= fw1_w2data_scanout
    fx1_fsr0_wmr_scanin <= wmr_scan_in
    fx1_fsr1_wmr_scanin <= fx1_fsr0_wmr_scanout
    fx1_fsr2_wmr_scanin <= fx1_fsr1_wmr_scanout
    fx1_fsr3_wmr_scanin <= fx1_fsr2_wmr_scanout
    fx1_fsr4_wmr_scanin <= fx1_fsr3_wmr_scanout
    fx1_fsr5_wmr_scanin <= fx1_fsr4_wmr_scanout
    fx1_fsr6_wmr_scanin <= fx1_fsr5_wmr_scanout
    fx1_fsr7_wmr_scanin <= fx1_fsr6_wmr_scanout
    wmr_scan_out <= fx1_fsr7_wmr_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    e_01_din <= cat(
      fad_w2_vld_fw, fad_w2_addr_fw[3..0], fpd_vld_fb, fac_w1_addr_fb, fac_w1_32b_fb,
      fac_w1_odd32b_fb, fac_w1_tid_fb, fpc_w1_vld_fb, fpc_w1_ul_vld_fb, r1_odd32b_e, r2_addr_e[1..0],
      r2_addr_e[4], r1_byp_hit_e, r2_byp_hit_e, fad_w2_addr_fw[4], fad_w2_tid_fw, w2_32b_fw,
      w2_odd32b_fw, fdc_finish_flts_early_rep0, fdc_finish_fltd_early_rep0, mbi_run, mbi_frf_write_en,
      fac_aman_fmt_sel_e, fac_bman_fmt_sel_e
    )
    bman_fmt_sel_fx1 <= e_01_dout[4..0]
    aman_fmt_sel_fx1 <= e_01_dout[9..5]
    mbist_frf_write_en_1f <= e_01_dout[10]
    mbist_run_1f <= e_01_dout[11]
    div_finish_fltd_fb <= e_01_dout[12]
    div_finish_flts_fb <= e_01_dout[13]
    w2_odd32b_fw1 <= e_01_dout[14]
    w2_32b_fw1 <= e_01_dout[15]
    fad_w2_tid_fw1 <= e_01_dout[18..16]
    fad_w2_addr_fw1_b4 <= e_01_dout[19]
    fad_r2_byp_hit_fx1 <= e_01_dout[20]
    fad_r1_byp_hit_fx1 <= e_01_dout[21]
    fad_gsr_imirnd_fx1 <= e_01_dout[24..22]
    fad_r1_odd32b_fx1 <= e_01_dout[25]
    w1_ul_vld_fw <= e_01_dout[26]
    fad_w1_vld_fw <= e_01_dout[28..27]
    fad_w1_tid_fw <= e_01_dout[31..29]
    w1_odd32b_fw <= e_01_dout[32]
    w1_32b_fw <= e_01_dout[33]
    w1_addr_fw <= e_01_dout[38..34]
    fpd_vld_fw <= e_01_dout[40..39]
    w2_addr_fw1 <= e_01_dout[44..41]
    fad_w2_vld_fw1 <= e_01_dout[46..45]
    e_01_extra_din <= cat(
      dec_frf_r2_addr_d, dec_frf_r1_32b_d, dec_frf_r2_32b_d, dec_frf_r1_odd32b_d, dec_frf_r2_odd32b_d,
      w2_addr_fb, w2_tid_fb, w2_32b_fb, w2_odd32b_fb, pre_fld_vld_fb, lsu_fgu_fld_b, fld_fw
    )
    fld_fw1 <= e_01_extra_dout[0]
    fld_fw <= e_01_extra_dout[1]
    pre_fld_vld_fw <= e_01_extra_dout[3..2]
    w2_odd32b_fw <= e_01_extra_dout[4]
    w2_32b_fw <= e_01_extra_dout[5]
    w2_tid_fw <= e_01_extra_dout[8..6]
    w2_addr_fw <= e_01_extra_dout[13..9]
    r2_odd32b_e <= e_01_extra_dout[14]
    r1_odd32b_e <= e_01_extra_dout[15]
    r2_32b_e <= e_01_extra_dout[16]
    r1_32b_e <= e_01_extra_dout[17]
    r2_addr_e <= e_01_extra_dout[22..18]
    and_q2_din0 <= cat(lsu_fgu_fld_32b_b, lsu_fgu_fld_32b_b)
    and_q2_din1 <= cat(r1_32b_e, r1_odd32b_e)
    q2_r1_odd32b_e <= and_q2_dout[0]
    q2_r1_32b_e <= and_q2_dout[1]
    and_q3_din0 <= cat(lsu_fgu_fld_32b_b, lsu_fgu_fld_32b_b)
    and_q3_din1 <= cat(r2_32b_e, r2_odd32b_e)
    q3_r2_odd32b_e <= and_q3_dout[0]
    q3_r2_32b_e <= and_q3_dout[1]
    and_q6_din0 <= cat(w2_32b_fw, w2_32b_fw)
    and_q6_din1 <= cat(r1_32b_e, r1_odd32b_e)
    q6_r1_odd32b_e <= and_q6_dout[0]
    q6_r1_32b_e <= and_q6_dout[1]
    and_q7_din0 <= cat(w2_32b_fw, w2_32b_fw)
    and_q7_din1 <= cat(r2_32b_e, r2_odd32b_e)
    q7_r2_odd32b_e <= and_q7_dout[0]
    q7_r2_32b_e <= and_q7_dout[1]
    and_q8_din0 <= cat(w2_32b_fw1, w2_32b_fw1)
    and_q8_din1 <= cat(r2_32b_e, r2_odd32b_e)
    q8_r2_odd32b_e <= and_q8_dout[0]
    q8_r2_32b_e <= and_q8_dout[1]
    and_q9_din0 <= cat(w2_32b_fw1, w2_32b_fw1)
    and_q9_din1 <= cat(r1_32b_e, r1_odd32b_e)
    q9_r1_odd32b_e <= and_q9_dout[0]
    q9_r1_32b_e <= and_q9_dout[1]
    cmp_r1a_din0 <= cat(fac_frf_r1_addr_e, fac_tid_e, r1_32b_e, r1_odd32b_e, lit(1, width: 1), mbist_run_1f)
    cmp_r1a_din1 <= cat(
      fac_w1_addr_fb, fac_w1_tid_fb, fac_w1_32b_fb, fac_w1_odd32b_fb, fpc_w1_ul_vld_fb,
      lit(0, width: 1)
    )
    cmp_r1b_din0 <= cat(fac_frf_r1_addr_e, fac_tid_e, q2_r1_32b_e, q2_r1_odd32b_e, lit(1, width: 1), mbist_run_1f)
    cmp_r1b_din1 <= cat(
      lsu_fgu_fld_addr_b, lsu_fgu_fld_tid_b, lsu_fgu_fld_32b_b, lsu_fgu_fld_odd32b_b, lsu_fgu_fld_b,
      lit(0, width: 1)
    )
    cmp_r1c_din0 <= cat(fac_frf_r1_addr_e, fac_tid_e, r1_32b_e, r1_odd32b_e, lit(1, width: 1), mbist_run_1f)
    cmp_r1c_din1 <= cat(w1_addr_fw, fad_w1_tid_fw, w1_32b_fw, w1_odd32b_fw, w1_ul_vld_fw, lit(0, width: 1))
    cmp_r1d_din0 <= cat(fac_frf_r1_addr_e, fac_tid_e, q6_r1_32b_e, q6_r1_odd32b_e, lit(1, width: 1), mbist_run_1f)
    cmp_r1d_din1 <= cat(fad_w2_addr_fw, fad_w2_tid_fw, w2_32b_fw, w2_odd32b_fw, fld_fw, lit(0, width: 1))
    cmp_r1e_din0 <= cat(fac_frf_r1_addr_e, fac_tid_e, q9_r1_32b_e, q9_r1_odd32b_e, lit(1, width: 1), mbist_run_1f)
    cmp_r1e_din1 <= cat(
      fad_w2_addr_fw1_b4, w2_addr_fw1, fad_w2_tid_fw1, w2_32b_fw1, w2_odd32b_fw1, fld_fw1,
      lit(0, width: 1)
    )
    cmp_r2a_din0 <= cat(r2_addr_e, fac_tid_e, r2_32b_e, r2_odd32b_e, lit(1, width: 1), lit(0, width: 1))
    cmp_r2a_din1 <= cat(
      fac_w1_addr_fb, fac_w1_tid_fb, fac_w1_32b_fb, fac_w1_odd32b_fb, fpc_w1_ul_vld_fb,
      lit(0, width: 1)
    )
    cmp_r2b_din0 <= cat(r2_addr_e, fac_tid_e, q3_r2_32b_e, q3_r2_odd32b_e, lit(1, width: 1), lit(0, width: 1))
    cmp_r2b_din1 <= cat(
      lsu_fgu_fld_addr_b, lsu_fgu_fld_tid_b, lsu_fgu_fld_32b_b, lsu_fgu_fld_odd32b_b, lsu_fgu_fld_b,
      lit(0, width: 1)
    )
    cmp_r2c_din0 <= cat(r2_addr_e, fac_tid_e, r2_32b_e, r2_odd32b_e, lit(1, width: 1), lit(0, width: 1))
    cmp_r2c_din1 <= cat(w1_addr_fw, fad_w1_tid_fw, w1_32b_fw, w1_odd32b_fw, w1_ul_vld_fw, lit(0, width: 1))
    cmp_r2d_din0 <= cat(r2_addr_e, fac_tid_e, q7_r2_32b_e, q7_r2_odd32b_e, lit(1, width: 1), lit(0, width: 1))
    cmp_r2d_din1 <= cat(fad_w2_addr_fw, fad_w2_tid_fw, w2_32b_fw, w2_odd32b_fw, fld_fw, lit(0, width: 1))
    cmp_r2e_din0 <= cat(r2_addr_e, fac_tid_e, q8_r2_32b_e, q8_r2_odd32b_e, lit(1, width: 1), lit(0, width: 1))
    cmp_r2e_din1 <= cat(
      fad_w2_addr_fw1_b4, w2_addr_fw1, fad_w2_tid_fw1, w2_32b_fw1, w2_odd32b_fw1, fld_fw1,
      lit(0, width: 1)
    )
    rs_vld0_din0 <= cat(r1_fld_hit_fb, r1_w2_hit_fw1, r2_fld_hit_fb, r2_w2_hit_fw1)
    rs_vld0_din1 <= cat(r1_w1_hit_fb, r1_w1_hit_fw, r2_w1_hit_fb, r2_w1_hit_fw)
    rs_vld0_din2 <= cat(r1_w2_hit_fw, lit(0, width: 1), r2_w2_hit_fw, lit(0, width: 1))
    i2_r2_byp_hit_e <= rs_vld0_dout[0]
    i1_r2_byp_hit_e <= rs_vld0_dout[1]
    i2_r1_byp_hit_e <= rs_vld0_dout[2]
    i1_r1_byp_hit_e <= rs_vld0_dout[3]
    rs_vld1_din0 <= cat(i1_r1_byp_hit_e, i1_r2_byp_hit_e)
    rs_vld1_din1 <= cat(i2_r1_byp_hit_e, i2_r2_byp_hit_e)
    r2_byp_hit_e <= rs_vld1_dout[0]
    r1_byp_hit_e <= rs_vld1_dout[1]
    fad_rs1_fx1 <= fx1_rs1byp_dout
    cmp_mbist_din0 <= fec_mbist_wdata_3f.replicate(8)
    fad_rs2_fx1 <= fx1_rs2byp_dout
    ecc_parity_2e_din <= fad_rs2_fx1[63..32]
    ecc_parity_2o_din <= fad_rs2_fx1[31..0]
    ecc_parity_1e_din <= fad_rs1_fx1[63..32]
    ecc_parity_1o_din <= fad_rs1_fx1[31..0]
    fsr0_in_sel0 <= fac_fsr0_sel_fw[4]
    fsr0_in_sel1 <= fac_fsr0_sel_fw[5]
    fsr0_in_din2 <= cat(lit(0, width: 2), fsr0_fx1[17..13], lit(0, width: 5))
    fsr0_in_sel2 <= lit(1, width: 1)
    fsr0_fttexc_merged_fw <= fsr0_in_dout
    fx1_fsr0_din0 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr0_fx1[19..18],
      fw_ldfsr_dout[17..8], fsr0_fx1[7..6], fsr0_fx1[5..4], fsr0_fx1[3..2], fw_ldfsr_dout[1..0]
    )
    fx1_fsr0_din1 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr0_fx1[19..18],
      fw_ldfsr_dout[17..8], fw_ldfsr_dout[7..6], fw_ldfsr_dout[5..4], fw_ldfsr_dout[3..2],
      fw_ldfsr_dout[1..0]
    )
    fx1_fsr0_din2 <= cat(
      fsr0_fx1[27..26], fsr0_fx1[25..21], fsr0_fx1[20], fsr0_fttexc_merged_fw[11..10],
      fsr0_fx1[17..8], fsr0_fx1[7..6], fsr0_fx1[5..4], fsr0_fx1[3..2], fsr0_fx1[1..0]
    )
    fx1_fsr0_din3 <= cat(
      fsr0_fx1[27..26], fsr0_fx1[25..21], fsr0_fx1[20], fsr0_fttexc_merged_fw[11..10],
      fsr0_fttexc_merged_fw[9..0], fsr0_fx1[7..6], fsr0_fx1[5..4], fsr0_fx1[3..2], fpc_fcc_fw
    )
    fx1_fsr0_din4 <= cat(
      fsr0_fx1[27..26], fsr0_fx1[25..21], fsr0_fx1[20], fsr0_fttexc_merged_fw[11..10],
      fsr0_fttexc_merged_fw[9..0], fsr0_fx1[7..6], fsr0_fx1[5..4], fpc_fcc_fw, fsr0_fx1[1..0]
    )
    fx1_fsr0_din5 <= cat(
      fsr0_fx1[27..26], fsr0_fx1[25..21], fsr0_fx1[20], fsr0_fttexc_merged_fw[11..10],
      fsr0_fttexc_merged_fw[9..0], fsr0_fx1[7..6], fpc_fcc_fw, fsr0_fx1[3..2], fsr0_fx1[1..0]
    )
    fx1_fsr0_din6 <= cat(
      fsr0_fx1[27..26], fsr0_fx1[25..21], fsr0_fx1[20], fsr0_fttexc_merged_fw[11..10],
      fsr0_fttexc_merged_fw[9..0], fpc_fcc_fw, fsr0_fx1[5..4], fsr0_fx1[3..2], fsr0_fx1[1..0]
    )
    fx1_fsr0_din7 <= cat(
      fsr0_fx1[27..26], fsr0_fx1[25..21], fsr0_fx1[20], fsr0_fttexc_merged_fw[11..10],
      fsr0_fttexc_merged_fw[9..0], fsr0_fx1[7..6], fsr0_fx1[5..4], fsr0_fx1[3..2], fsr0_fx1[1..0]
    )
    fx1_fsr0_sel <= fac_fsr0_sel_fw[2..0]
    fx1_fsr0_en <= fac_fsr0_sel_fw[3]
    fsr0_fx1 <= fx1_fsr0_dout
    fsr1_in_sel0 <= fac_fsr1_sel_fw[4]
    fsr1_in_sel1 <= fac_fsr1_sel_fw[5]
    fsr1_in_din2 <= cat(lit(0, width: 2), fsr1_fx1[17..13], lit(0, width: 5))
    fsr1_in_sel2 <= lit(1, width: 1)
    fsr1_fttexc_merged_fw <= fsr1_in_dout
    fx1_fsr1_din0 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr1_fx1[19..18],
      fw_ldfsr_dout[17..8], fsr1_fx1[7..6], fsr1_fx1[5..4], fsr1_fx1[3..2], fw_ldfsr_dout[1..0]
    )
    fx1_fsr1_din1 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr1_fx1[19..18],
      fw_ldfsr_dout[17..8], fw_ldfsr_dout[7..6], fw_ldfsr_dout[5..4], fw_ldfsr_dout[3..2],
      fw_ldfsr_dout[1..0]
    )
    fx1_fsr1_din2 <= cat(
      fsr1_fx1[27..26], fsr1_fx1[25..21], fsr1_fx1[20], fsr1_fttexc_merged_fw[11..10],
      fsr1_fx1[17..8], fsr1_fx1[7..6], fsr1_fx1[5..4], fsr1_fx1[3..2], fsr1_fx1[1..0]
    )
    fx1_fsr1_din3 <= cat(
      fsr1_fx1[27..26], fsr1_fx1[25..21], fsr1_fx1[20], fsr1_fttexc_merged_fw[11..10],
      fsr1_fttexc_merged_fw[9..0], fsr1_fx1[7..6], fsr1_fx1[5..4], fsr1_fx1[3..2], fpc_fcc_fw
    )
    fx1_fsr1_din4 <= cat(
      fsr1_fx1[27..26], fsr1_fx1[25..21], fsr1_fx1[20], fsr1_fttexc_merged_fw[11..10],
      fsr1_fttexc_merged_fw[9..0], fsr1_fx1[7..6], fsr1_fx1[5..4], fpc_fcc_fw, fsr1_fx1[1..0]
    )
    fx1_fsr1_din5 <= cat(
      fsr1_fx1[27..26], fsr1_fx1[25..21], fsr1_fx1[20], fsr1_fttexc_merged_fw[11..10],
      fsr1_fttexc_merged_fw[9..0], fsr1_fx1[7..6], fpc_fcc_fw, fsr1_fx1[3..2], fsr1_fx1[1..0]
    )
    fx1_fsr1_din6 <= cat(
      fsr1_fx1[27..26], fsr1_fx1[25..21], fsr1_fx1[20], fsr1_fttexc_merged_fw[11..10],
      fsr1_fttexc_merged_fw[9..0], fpc_fcc_fw, fsr1_fx1[5..4], fsr1_fx1[3..2], fsr1_fx1[1..0]
    )
    fx1_fsr1_din7 <= cat(
      fsr1_fx1[27..26], fsr1_fx1[25..21], fsr1_fx1[20], fsr1_fttexc_merged_fw[11..10],
      fsr1_fttexc_merged_fw[9..0], fsr1_fx1[7..6], fsr1_fx1[5..4], fsr1_fx1[3..2], fsr1_fx1[1..0]
    )
    fx1_fsr1_sel <= fac_fsr1_sel_fw[2..0]
    fx1_fsr1_en <= fac_fsr1_sel_fw[3]
    fsr1_fx1 <= fx1_fsr1_dout
    fsr2_in_sel0 <= fac_fsr2_sel_fw[4]
    fsr2_in_sel1 <= fac_fsr2_sel_fw[5]
    fsr2_in_din2 <= cat(lit(0, width: 2), fsr2_fx1[17..13], lit(0, width: 5))
    fsr2_in_sel2 <= lit(1, width: 1)
    fsr2_fttexc_merged_fw <= fsr2_in_dout
    fx1_fsr2_din0 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr2_fx1[19..18],
      fw_ldfsr_dout[17..8], fsr2_fx1[7..6], fsr2_fx1[5..4], fsr2_fx1[3..2], fw_ldfsr_dout[1..0]
    )
    fx1_fsr2_din1 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr2_fx1[19..18],
      fw_ldfsr_dout[17..8], fw_ldfsr_dout[7..6], fw_ldfsr_dout[5..4], fw_ldfsr_dout[3..2],
      fw_ldfsr_dout[1..0]
    )
    fx1_fsr2_din2 <= cat(
      fsr2_fx1[27..26], fsr2_fx1[25..21], fsr2_fx1[20], fsr2_fttexc_merged_fw[11..10],
      fsr2_fx1[17..8], fsr2_fx1[7..6], fsr2_fx1[5..4], fsr2_fx1[3..2], fsr2_fx1[1..0]
    )
    fx1_fsr2_din3 <= cat(
      fsr2_fx1[27..26], fsr2_fx1[25..21], fsr2_fx1[20], fsr2_fttexc_merged_fw[11..10],
      fsr2_fttexc_merged_fw[9..0], fsr2_fx1[7..6], fsr2_fx1[5..4], fsr2_fx1[3..2], fpc_fcc_fw
    )
    fx1_fsr2_din4 <= cat(
      fsr2_fx1[27..26], fsr2_fx1[25..21], fsr2_fx1[20], fsr2_fttexc_merged_fw[11..10],
      fsr2_fttexc_merged_fw[9..0], fsr2_fx1[7..6], fsr2_fx1[5..4], fpc_fcc_fw, fsr2_fx1[1..0]
    )
    fx1_fsr2_din5 <= cat(
      fsr2_fx1[27..26], fsr2_fx1[25..21], fsr2_fx1[20], fsr2_fttexc_merged_fw[11..10],
      fsr2_fttexc_merged_fw[9..0], fsr2_fx1[7..6], fpc_fcc_fw, fsr2_fx1[3..2], fsr2_fx1[1..0]
    )
    fx1_fsr2_din6 <= cat(
      fsr2_fx1[27..26], fsr2_fx1[25..21], fsr2_fx1[20], fsr2_fttexc_merged_fw[11..10],
      fsr2_fttexc_merged_fw[9..0], fpc_fcc_fw, fsr2_fx1[5..4], fsr2_fx1[3..2], fsr2_fx1[1..0]
    )
    fx1_fsr2_din7 <= cat(
      fsr2_fx1[27..26], fsr2_fx1[25..21], fsr2_fx1[20], fsr2_fttexc_merged_fw[11..10],
      fsr2_fttexc_merged_fw[9..0], fsr2_fx1[7..6], fsr2_fx1[5..4], fsr2_fx1[3..2], fsr2_fx1[1..0]
    )
    fx1_fsr2_sel <= fac_fsr2_sel_fw[2..0]
    fx1_fsr2_en <= fac_fsr2_sel_fw[3]
    fsr2_fx1 <= fx1_fsr2_dout
    fsr3_in_sel0 <= fac_fsr3_sel_fw[4]
    fsr3_in_sel1 <= fac_fsr3_sel_fw[5]
    fsr3_in_din2 <= cat(lit(0, width: 2), fsr3_fx1[17..13], lit(0, width: 5))
    fsr3_in_sel2 <= lit(1, width: 1)
    fsr3_fttexc_merged_fw <= fsr3_in_dout
    fx1_fsr3_din0 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr3_fx1[19..18],
      fw_ldfsr_dout[17..8], fsr3_fx1[7..6], fsr3_fx1[5..4], fsr3_fx1[3..2], fw_ldfsr_dout[1..0]
    )
    fx1_fsr3_din1 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr3_fx1[19..18],
      fw_ldfsr_dout[17..8], fw_ldfsr_dout[7..6], fw_ldfsr_dout[5..4], fw_ldfsr_dout[3..2],
      fw_ldfsr_dout[1..0]
    )
    fx1_fsr3_din2 <= cat(
      fsr3_fx1[27..26], fsr3_fx1[25..21], fsr3_fx1[20], fsr3_fttexc_merged_fw[11..10],
      fsr3_fx1[17..8], fsr3_fx1[7..6], fsr3_fx1[5..4], fsr3_fx1[3..2], fsr3_fx1[1..0]
    )
    fx1_fsr3_din3 <= cat(
      fsr3_fx1[27..26], fsr3_fx1[25..21], fsr3_fx1[20], fsr3_fttexc_merged_fw[11..10],
      fsr3_fttexc_merged_fw[9..0], fsr3_fx1[7..6], fsr3_fx1[5..4], fsr3_fx1[3..2], fpc_fcc_fw
    )
    fx1_fsr3_din4 <= cat(
      fsr3_fx1[27..26], fsr3_fx1[25..21], fsr3_fx1[20], fsr3_fttexc_merged_fw[11..10],
      fsr3_fttexc_merged_fw[9..0], fsr3_fx1[7..6], fsr3_fx1[5..4], fpc_fcc_fw, fsr3_fx1[1..0]
    )
    fx1_fsr3_din5 <= cat(
      fsr3_fx1[27..26], fsr3_fx1[25..21], fsr3_fx1[20], fsr3_fttexc_merged_fw[11..10],
      fsr3_fttexc_merged_fw[9..0], fsr3_fx1[7..6], fpc_fcc_fw, fsr3_fx1[3..2], fsr3_fx1[1..0]
    )
    fx1_fsr3_din6 <= cat(
      fsr3_fx1[27..26], fsr3_fx1[25..21], fsr3_fx1[20], fsr3_fttexc_merged_fw[11..10],
      fsr3_fttexc_merged_fw[9..0], fpc_fcc_fw, fsr3_fx1[5..4], fsr3_fx1[3..2], fsr3_fx1[1..0]
    )
    fx1_fsr3_din7 <= cat(
      fsr3_fx1[27..26], fsr3_fx1[25..21], fsr3_fx1[20], fsr3_fttexc_merged_fw[11..10],
      fsr3_fttexc_merged_fw[9..0], fsr3_fx1[7..6], fsr3_fx1[5..4], fsr3_fx1[3..2], fsr3_fx1[1..0]
    )
    fx1_fsr3_sel <= fac_fsr3_sel_fw[2..0]
    fx1_fsr3_en <= fac_fsr3_sel_fw[3]
    fsr3_fx1 <= fx1_fsr3_dout
    fsr4_in_sel0 <= fac_fsr4_sel_fw[4]
    fsr4_in_sel1 <= fac_fsr4_sel_fw[5]
    fsr4_in_din2 <= cat(lit(0, width: 2), fsr4_fx1[17..13], lit(0, width: 5))
    fsr4_in_sel2 <= lit(1, width: 1)
    fsr4_fttexc_merged_fw <= fsr4_in_dout
    fx1_fsr4_din0 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr4_fx1[19..18],
      fw_ldfsr_dout[17..8], fsr4_fx1[7..6], fsr4_fx1[5..4], fsr4_fx1[3..2], fw_ldfsr_dout[1..0]
    )
    fx1_fsr4_din1 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr4_fx1[19..18],
      fw_ldfsr_dout[17..8], fw_ldfsr_dout[7..6], fw_ldfsr_dout[5..4], fw_ldfsr_dout[3..2],
      fw_ldfsr_dout[1..0]
    )
    fx1_fsr4_din2 <= cat(
      fsr4_fx1[27..26], fsr4_fx1[25..21], fsr4_fx1[20], fsr4_fttexc_merged_fw[11..10],
      fsr4_fx1[17..8], fsr4_fx1[7..6], fsr4_fx1[5..4], fsr4_fx1[3..2], fsr4_fx1[1..0]
    )
    fx1_fsr4_din3 <= cat(
      fsr4_fx1[27..26], fsr4_fx1[25..21], fsr4_fx1[20], fsr4_fttexc_merged_fw[11..10],
      fsr4_fttexc_merged_fw[9..0], fsr4_fx1[7..6], fsr4_fx1[5..4], fsr4_fx1[3..2], fpc_fcc_fw
    )
    fx1_fsr4_din4 <= cat(
      fsr4_fx1[27..26], fsr4_fx1[25..21], fsr4_fx1[20], fsr4_fttexc_merged_fw[11..10],
      fsr4_fttexc_merged_fw[9..0], fsr4_fx1[7..6], fsr4_fx1[5..4], fpc_fcc_fw, fsr4_fx1[1..0]
    )
    fx1_fsr4_din5 <= cat(
      fsr4_fx1[27..26], fsr4_fx1[25..21], fsr4_fx1[20], fsr4_fttexc_merged_fw[11..10],
      fsr4_fttexc_merged_fw[9..0], fsr4_fx1[7..6], fpc_fcc_fw, fsr4_fx1[3..2], fsr4_fx1[1..0]
    )
    fx1_fsr4_din6 <= cat(
      fsr4_fx1[27..26], fsr4_fx1[25..21], fsr4_fx1[20], fsr4_fttexc_merged_fw[11..10],
      fsr4_fttexc_merged_fw[9..0], fpc_fcc_fw, fsr4_fx1[5..4], fsr4_fx1[3..2], fsr4_fx1[1..0]
    )
    fx1_fsr4_din7 <= cat(
      fsr4_fx1[27..26], fsr4_fx1[25..21], fsr4_fx1[20], fsr4_fttexc_merged_fw[11..10],
      fsr4_fttexc_merged_fw[9..0], fsr4_fx1[7..6], fsr4_fx1[5..4], fsr4_fx1[3..2], fsr4_fx1[1..0]
    )
    fx1_fsr4_sel <= fac_fsr4_sel_fw[2..0]
    fx1_fsr4_en <= fac_fsr4_sel_fw[3]
    fsr4_fx1 <= fx1_fsr4_dout
    fsr5_in_sel0 <= fac_fsr5_sel_fw[4]
    fsr5_in_sel1 <= fac_fsr5_sel_fw[5]
    fsr5_in_din2 <= cat(lit(0, width: 2), fsr5_fx1[17..13], lit(0, width: 5))
    fsr5_in_sel2 <= lit(1, width: 1)
    fsr5_fttexc_merged_fw <= fsr5_in_dout
    fx1_fsr5_din0 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr5_fx1[19..18],
      fw_ldfsr_dout[17..8], fsr5_fx1[7..6], fsr5_fx1[5..4], fsr5_fx1[3..2], fw_ldfsr_dout[1..0]
    )
    fx1_fsr5_din1 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr5_fx1[19..18],
      fw_ldfsr_dout[17..8], fw_ldfsr_dout[7..6], fw_ldfsr_dout[5..4], fw_ldfsr_dout[3..2],
      fw_ldfsr_dout[1..0]
    )
    fx1_fsr5_din2 <= cat(
      fsr5_fx1[27..26], fsr5_fx1[25..21], fsr5_fx1[20], fsr5_fttexc_merged_fw[11..10],
      fsr5_fx1[17..8], fsr5_fx1[7..6], fsr5_fx1[5..4], fsr5_fx1[3..2], fsr5_fx1[1..0]
    )
    fx1_fsr5_din3 <= cat(
      fsr5_fx1[27..26], fsr5_fx1[25..21], fsr5_fx1[20], fsr5_fttexc_merged_fw[11..10],
      fsr5_fttexc_merged_fw[9..0], fsr5_fx1[7..6], fsr5_fx1[5..4], fsr5_fx1[3..2], fpc_fcc_fw
    )
    fx1_fsr5_din4 <= cat(
      fsr5_fx1[27..26], fsr5_fx1[25..21], fsr5_fx1[20], fsr5_fttexc_merged_fw[11..10],
      fsr5_fttexc_merged_fw[9..0], fsr5_fx1[7..6], fsr5_fx1[5..4], fpc_fcc_fw, fsr5_fx1[1..0]
    )
    fx1_fsr5_din5 <= cat(
      fsr5_fx1[27..26], fsr5_fx1[25..21], fsr5_fx1[20], fsr5_fttexc_merged_fw[11..10],
      fsr5_fttexc_merged_fw[9..0], fsr5_fx1[7..6], fpc_fcc_fw, fsr5_fx1[3..2], fsr5_fx1[1..0]
    )
    fx1_fsr5_din6 <= cat(
      fsr5_fx1[27..26], fsr5_fx1[25..21], fsr5_fx1[20], fsr5_fttexc_merged_fw[11..10],
      fsr5_fttexc_merged_fw[9..0], fpc_fcc_fw, fsr5_fx1[5..4], fsr5_fx1[3..2], fsr5_fx1[1..0]
    )
    fx1_fsr5_din7 <= cat(
      fsr5_fx1[27..26], fsr5_fx1[25..21], fsr5_fx1[20], fsr5_fttexc_merged_fw[11..10],
      fsr5_fttexc_merged_fw[9..0], fsr5_fx1[7..6], fsr5_fx1[5..4], fsr5_fx1[3..2], fsr5_fx1[1..0]
    )
    fx1_fsr5_sel <= fac_fsr5_sel_fw[2..0]
    fx1_fsr5_en <= fac_fsr5_sel_fw[3]
    fsr5_fx1 <= fx1_fsr5_dout
    fsr6_in_sel0 <= fac_fsr6_sel_fw[4]
    fsr6_in_sel1 <= fac_fsr6_sel_fw[5]
    fsr6_in_din2 <= cat(lit(0, width: 2), fsr6_fx1[17..13], lit(0, width: 5))
    fsr6_in_sel2 <= lit(1, width: 1)
    fsr6_fttexc_merged_fw <= fsr6_in_dout
    fx1_fsr6_din0 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr6_fx1[19..18],
      fw_ldfsr_dout[17..8], fsr6_fx1[7..6], fsr6_fx1[5..4], fsr6_fx1[3..2], fw_ldfsr_dout[1..0]
    )
    fx1_fsr6_din1 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr6_fx1[19..18],
      fw_ldfsr_dout[17..8], fw_ldfsr_dout[7..6], fw_ldfsr_dout[5..4], fw_ldfsr_dout[3..2],
      fw_ldfsr_dout[1..0]
    )
    fx1_fsr6_din2 <= cat(
      fsr6_fx1[27..26], fsr6_fx1[25..21], fsr6_fx1[20], fsr6_fttexc_merged_fw[11..10],
      fsr6_fx1[17..8], fsr6_fx1[7..6], fsr6_fx1[5..4], fsr6_fx1[3..2], fsr6_fx1[1..0]
    )
    fx1_fsr6_din3 <= cat(
      fsr6_fx1[27..26], fsr6_fx1[25..21], fsr6_fx1[20], fsr6_fttexc_merged_fw[11..10],
      fsr6_fttexc_merged_fw[9..0], fsr6_fx1[7..6], fsr6_fx1[5..4], fsr6_fx1[3..2], fpc_fcc_fw
    )
    fx1_fsr6_din4 <= cat(
      fsr6_fx1[27..26], fsr6_fx1[25..21], fsr6_fx1[20], fsr6_fttexc_merged_fw[11..10],
      fsr6_fttexc_merged_fw[9..0], fsr6_fx1[7..6], fsr6_fx1[5..4], fpc_fcc_fw, fsr6_fx1[1..0]
    )
    fx1_fsr6_din5 <= cat(
      fsr6_fx1[27..26], fsr6_fx1[25..21], fsr6_fx1[20], fsr6_fttexc_merged_fw[11..10],
      fsr6_fttexc_merged_fw[9..0], fsr6_fx1[7..6], fpc_fcc_fw, fsr6_fx1[3..2], fsr6_fx1[1..0]
    )
    fx1_fsr6_din6 <= cat(
      fsr6_fx1[27..26], fsr6_fx1[25..21], fsr6_fx1[20], fsr6_fttexc_merged_fw[11..10],
      fsr6_fttexc_merged_fw[9..0], fpc_fcc_fw, fsr6_fx1[5..4], fsr6_fx1[3..2], fsr6_fx1[1..0]
    )
    fx1_fsr6_din7 <= cat(
      fsr6_fx1[27..26], fsr6_fx1[25..21], fsr6_fx1[20], fsr6_fttexc_merged_fw[11..10],
      fsr6_fttexc_merged_fw[9..0], fsr6_fx1[7..6], fsr6_fx1[5..4], fsr6_fx1[3..2], fsr6_fx1[1..0]
    )
    fx1_fsr6_sel <= fac_fsr6_sel_fw[2..0]
    fx1_fsr6_en <= fac_fsr6_sel_fw[3]
    fsr6_fx1 <= fx1_fsr6_dout
    fsr7_in_sel0 <= fac_fsr7_sel_fw[4]
    fsr7_in_sel1 <= fac_fsr7_sel_fw[5]
    fsr7_in_din2 <= cat(lit(0, width: 2), fsr7_fx1[17..13], lit(0, width: 5))
    fsr7_in_sel2 <= lit(1, width: 1)
    fsr7_fttexc_merged_fw <= fsr7_in_dout
    fx1_fsr7_din0 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr7_fx1[19..18],
      fw_ldfsr_dout[17..8], fsr7_fx1[7..6], fsr7_fx1[5..4], fsr7_fx1[3..2], fw_ldfsr_dout[1..0]
    )
    fx1_fsr7_din1 <= cat(
      fw_ldfsr_dout[25..24], fw_ldfsr_dout[23..19], fw_ldfsr_dout[18], fsr7_fx1[19..18],
      fw_ldfsr_dout[17..8], fw_ldfsr_dout[7..6], fw_ldfsr_dout[5..4], fw_ldfsr_dout[3..2],
      fw_ldfsr_dout[1..0]
    )
    fx1_fsr7_din2 <= cat(
      fsr7_fx1[27..26], fsr7_fx1[25..21], fsr7_fx1[20], fsr7_fttexc_merged_fw[11..10],
      fsr7_fx1[17..8], fsr7_fx1[7..6], fsr7_fx1[5..4], fsr7_fx1[3..2], fsr7_fx1[1..0]
    )
    fx1_fsr7_din3 <= cat(
      fsr7_fx1[27..26], fsr7_fx1[25..21], fsr7_fx1[20], fsr7_fttexc_merged_fw[11..10],
      fsr7_fttexc_merged_fw[9..0], fsr7_fx1[7..6], fsr7_fx1[5..4], fsr7_fx1[3..2], fpc_fcc_fw
    )
    fx1_fsr7_din4 <= cat(
      fsr7_fx1[27..26], fsr7_fx1[25..21], fsr7_fx1[20], fsr7_fttexc_merged_fw[11..10],
      fsr7_fttexc_merged_fw[9..0], fsr7_fx1[7..6], fsr7_fx1[5..4], fpc_fcc_fw, fsr7_fx1[1..0]
    )
    fx1_fsr7_din5 <= cat(
      fsr7_fx1[27..26], fsr7_fx1[25..21], fsr7_fx1[20], fsr7_fttexc_merged_fw[11..10],
      fsr7_fttexc_merged_fw[9..0], fsr7_fx1[7..6], fpc_fcc_fw, fsr7_fx1[3..2], fsr7_fx1[1..0]
    )
    fx1_fsr7_din6 <= cat(
      fsr7_fx1[27..26], fsr7_fx1[25..21], fsr7_fx1[20], fsr7_fttexc_merged_fw[11..10],
      fsr7_fttexc_merged_fw[9..0], fpc_fcc_fw, fsr7_fx1[5..4], fsr7_fx1[3..2], fsr7_fx1[1..0]
    )
    fx1_fsr7_din7 <= cat(
      fsr7_fx1[27..26], fsr7_fx1[25..21], fsr7_fx1[20], fsr7_fttexc_merged_fw[11..10],
      fsr7_fttexc_merged_fw[9..0], fsr7_fx1[7..6], fsr7_fx1[5..4], fsr7_fx1[3..2], fsr7_fx1[1..0]
    )
    fx1_fsr7_sel <= fac_fsr7_sel_fw[2..0]
    fx1_fsr7_en <= fac_fsr7_sel_fw[3]
    fsr7_fx1 <= fx1_fsr7_dout
    flop_rng1_4f_din <= fgd_rngl_cdbus_3f[62..32]
    flop_rng0_4f_din <= fgd_rngl_cdbus_3f[31..0]
    buf_rng1_din <= flop_rng1_4f_dout
    buf_rng0_din <= flop_rng0_4f_dout
    fsr_fcc0_fx1 <= fx1_fsr_dout[1..0]
    fsr_fcc1_fx1 <= fx1_fsr_dout[3..2]
    fsr_fcc2_fx1 <= fx1_fsr_dout[5..4]
    fsr_fcc3_fx1 <= fx1_fsr_dout[7..6]
    fsr_cexc_fx1 <= fx1_fsr_dout[12..8]
    fsr_aexc_fx1 <= fx1_fsr_dout[17..13]
    fsr_ftt_fx1 <= fx1_fsr_dout[19..18]
    fad_fsr_ns_fx1 <= fx1_fsr_dout[20]
    fad_fsr_tem_fx1 <= fx1_fsr_dout[25..21]
    fad_fsr_rd_fx1 <= fx1_fsr_dout[27..26]
    rs1fmt_din0 <= cat(lit(1, width: 1), fad_rs1_fx1[51..0], lit(0, width: 11))
    rs1fmt_sel0 <= aman_fmt_sel_fx1[0]
    rs1fmt_din1 <= cat(lit(1, width: 1), fad_rs1_fx1[22..0], lit(0, width: 40))
    rs1fmt_sel1 <= aman_fmt_sel_fx1[1]
    rs1fmt_din2 <= cat(lit(1, width: 1), fad_rs1_fx1[54..32], lit(0, width: 40))
    rs1fmt_sel2 <= aman_fmt_sel_fx1[2]
    rs1fmt_din3 <= cat(fad_rs1_fx1[31..0], lit(0, width: 32))
    rs1fmt_sel3 <= aman_fmt_sel_fx1[3]
    rs1fmt_sel4 <= aman_fmt_sel_fx1[4]
    rs1_fmt_fx1 <= rs1fmt_dout
    fad_rs1_fmt_fx1 <= buf_rs1fmt_dout
    rs2fmt_din0 <= cat(lit(1, width: 1), fad_rs2_fx1[51..0], lit(0, width: 11))
    rs2fmt_sel0 <= bman_fmt_sel_fx1[0]
    rs2fmt_din1 <= cat(lit(1, width: 1), fad_rs2_fx1[22..0], lit(0, width: 40))
    rs2fmt_sel1 <= bman_fmt_sel_fx1[1]
    rs2fmt_din2 <= cat(lit(1, width: 1), fad_rs2_fx1[54..32], lit(0, width: 40))
    rs2fmt_sel2 <= bman_fmt_sel_fx1[2]
    rs2fmt_din3 <= cat(fad_rs2_fx1[31..0], lit(0, width: 32))
    rs2fmt_sel3 <= bman_fmt_sel_fx1[3]
    rs2fmt_sel4 <= bman_fmt_sel_fx1[4]
    rs2_fmt_fx1 <= rs2fmt_dout
    fad_rs2_fmt_fx1 <= buf_rs2fmt_dout
    storefmt_din0 <= cat(fad_rs2_fx1[31..0], lit(0, width: 32))
    storefmt_sel0 <= fac_fst_fmt_sel_fx1[0]
    storefmt_sel1 <= fac_fst_fmt_sel_fx1[1]
    storefmt_din2 <= cat(
      lit(0, width: 26), fsr_fcc3_fx1, fsr_fcc2_fx1, fsr_fcc1_fx1, fad_fsr_rd_fx1, lit(0, width: 2),
      fad_fsr_tem_fx1, fad_fsr_ns_fx1, lit(0, width: 2), lit(0, width: 3), lit(0, width: 1),
      fsr_ftt_fx1, lit(0, width: 2), fsr_fcc0_fx1, fsr_aexc_fx1, fsr_cexc_fx1
    )
    storefmt_sel2 <= fac_fst_fmt_sel_fx1[2]
    storefmt_din3 <= cat(
      fad_fsr_rd_fx1, lit(0, width: 2), fad_fsr_tem_fx1, fad_fsr_ns_fx1, lit(0, width: 2),
      lit(0, width: 3), lit(0, width: 1), fsr_ftt_fx1, lit(0, width: 2), fsr_fcc0_fx1, fsr_aexc_fx1,
      fsr_cexc_fx1, lit(0, width: 32)
    )
    storefmt_sel3 <= fac_fst_fmt_sel_fx1[3]
    fst_data_fx1 <= storefmt_dout
    fgu_lsu_fst_data_fx1 <= buf_storefmt_dout
    w2addr_din0 <= cat(fac_fpd_addr_fb, fac_fpd_tid_fb, fac_fpd_32b_fb, fac_fpd_odd32b_fb, pre_fpd_vld_fb)
    w2addr_din1 <= cat(fac_fpd_addr_fb, fac_fpd_tid_fb, fac_fpd_32b_fb, fac_fpd_odd32b_fb, pre_fpd_vld_fb)
    w2addr_din2 <= cat(
      lsu_fgu_fld_addr_b, lsu_fgu_fld_tid_b, lsu_fgu_fld_32b_b, lsu_fgu_fld_odd32b_b,
      lit(0, width: 2)
    )
    fpd_vld_fb <= w2addr_dout[1..0]
    w2_odd32b_fb <= w2addr_dout[2]
    w2_32b_fb <= w2addr_dout[3]
    w2_tid_fb <= w2addr_dout[6..4]
    w2_addr_fb <= w2addr_dout[11..7]
    inv_vld_din <= cat(
      lsu_fgu_fld_32b_b, lsu_fgu_fld_odd32b_b, lsu_fgu_fsr_load_b, fpd_trap_fb, fac_fpd_odd32b_fb
    )
    fac_fpd_odd32b_fb_ <= inv_vld_dout[0]
    fpd_trap_fb_ <= inv_vld_dout[1]
    lsu_fgu_fsr_load_b_ <= inv_vld_dout[2]
    lsu_fgu_fld_odd32b_b_ <= inv_vld_dout[3]
    lsu_fgu_fld_32b_b_ <= inv_vld_dout[4]
    even_en_ld_sel1 <= lit(1, width: 1)
    odd_en_ld_din0 <= cat(lsu_fgu_fld_32b_b_, fpc_fpd_ieee_trap_fb)
    odd_en_ld_din1 <= cat(lsu_fgu_fld_odd32b_b, fpc_fpd_unfin_fb)
    fpd_trap_fb <= odd_en_ld_dout[0]
    fld_w2_odd_en_fb <= odd_en_ld_dout[1]
    and_vld_din0 <= cat(fld_w2_even_en_fb, fld_w2_odd_en_fb)
    and_vld_din1 <= cat(lsu_fgu_fsr_load_b_, lsu_fgu_fsr_load_b_)
    and_vld_din2 <= cat(mbist_run_1f_, mbist_run_1f_)
    fpd_vld_din0 <= cat(div_finish_fltd_fb, div_finish_fltd_fb)
    fpd_vld_din1 <= cat(div_finish_flts_even_fb, div_finish_flts_odd_fb)
    fpd_odd_din0 <= cat(div_finish_flts_fb, div_finish_flts_fb, div_finish_flts_fb)
    fpd_odd_din1 <= cat(fac_fpd_odd32b_fb, fac_fpd_odd32b_fb, fac_fpd_odd32b_fb_)
    div_finish_flts_even_fb <= fpd_odd_dout[0]
    div_finish_flts_odd_fb <= fpd_odd_dout[1]
    fpd_vld_odd32b_fb <= fpd_odd_dout[2]
    div_const_sel0 <= fpc_fpd_const_sel[0]
    div_const_din1 <= lit(0xfffffffffffff, width: 52)
    div_const_sel1 <= fpc_fpd_const_sel[1]
    q_fdd_result_rep0 <= div_const_dout
    mux_w2data_din0 <= cat(fpc_fpd_sign_res, fpc_fpd_exp_res, q_fdd_result_rep0)
    mux_w2data_din1 <= cat(lit(0, width: 32), fpc_fpd_sign_res, fpc_fpd_exp_res[7..0], q_fdd_result_rep0[51..29])
    mux_w2data_din2 <= cat(fpc_fpd_sign_res, fpc_fpd_exp_res[7..0], q_fdd_result_rep0[51..29], lit(0, width: 32))
    w2_result_fb <= mux_w2data_dout
    fad_nombi_w2_result_fw <= fw_w2data_dout
    w1_result_fw <= fw_w1_dout
    fw_ldfsr_din <= cat(
      lsu_fgu_fld_data_b[31..30], lsu_fgu_fld_data_b[27..22], lsu_fgu_fld_data_b[9..0],
      lsu_fgu_fld_data_b[37..32], lsu_fgu_fld_data_b[11..10]
    )
    w2_vld_din0 <= cat(pre_fld_vld_fw[1], pre_fld_vld_fw[0])
    w2_vld_din1 <= cat(fpd_vld_fw[1], fpd_vld_fw[0])
    w2_vld_din2 <= cat(mbist_frf_write_en_1f, mbist_frf_write_en_1f)
    mux_w2mbist1_din0 <= fec_mbist_wdata_1f.replicate(8)
    fad_w2_result_fw <= mux_w2mbist1_dout
    mux_w2mbist2_din0 <= cat(fac_mbist_addr_1f[7..5], fac_mbist_addr_1f[4..0])
    mux_w2mbist2_din1 <= cat(w2_tid_fw, w2_addr_fw)
    i_w2_addr_fw <= mux_w2mbist2_dout[4..0]
    i_w2_tid_fw <= mux_w2mbist2_dout[7..5]
    buf_w2mbist2_din <= cat(i_w2_tid_fw, i_w2_addr_fw)
    fad_w2_addr_fw <= buf_w2mbist2_dout[4..0]
    fad_w2_tid_fw <= buf_w2mbist2_dout[7..5]
    w2_result_fw1 <= fw1_w2data_dout
    rngl_cdbus_4f <= cat(flop_rng1_4f_dout, flop_rng0_4f_dout)
    fgu_rngl_cdbus <= cat(buf_rng1_dout, buf_rng0_dout)
    pre_fld_vld_fb_0_0 <= and_vld_dout[0]
    pre_fld_vld_fb_1_1 <= and_vld_dout[1]
    pre_fld_vld_fb <= cat(pre_fld_vld_fb_1_1, pre_fld_vld_fb_0_0)
    pre_fpd_vld_fb_0_0 <= fpd_vld_dout[0]
    pre_fpd_vld_fb_1_1 <= fpd_vld_dout[1]
    pre_fpd_vld_fb <= cat(pre_fpd_vld_fb_1_1, pre_fpd_vld_fb_0_0)
    ldfsr_data_fw_17_0 <= fw_ldfsr_dout[17..0]
    ldfsr_data_fw_27_20 <= fw_ldfsr_dout[25..18]
    ldfsr_data_fw <= cat(ldfsr_data_fw_27_20, lit(0, width: 2), ldfsr_data_fw_17_0)
    fad_w2_vld_fw_0_0 <= w2_vld_dout[0]
    fad_w2_vld_fw_1_1 <= w2_vld_dout[1]
    fad_w2_vld_fw <= cat(fad_w2_vld_fw_1_1, fad_w2_vld_fw_0_0)
  end
end
