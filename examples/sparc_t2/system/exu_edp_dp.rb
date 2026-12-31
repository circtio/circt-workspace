# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: exu_edp_dp.v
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

# design/sys/iop/spc/exu/rtl/exu_edp_dp.v:35 (fixed configuration)
class ExuEdpDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "exu_edp_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_dectest
  input :tcu_muxtest
  input :in_rngl_cdbus, width: 65
  input :tlu_pc_d, width: 46
  input :dec_inst_d, width: 32
  input :dec_thread_group
  input :dec_exu_clken
  input :fgu_exu_w_vld_fx5
  input :fgu_exu_result_fx5, width: 64
  input :irf_rs1_data_d, width: 72
  input :irf_rs2_data_d, width: 72
  input :irf_rs3_data_d, width: 72
  input :lsu_asi_clken
  input :lsu_exu_ld_data_b, width: 64
  input :mbi_write_data_p1, width: 8
  input :exu_y_data_e, width: 32
  input :rml_rng_data_out, width: 6
  input :rml_rng_rd_ctl, width: 5
  input :rml_rng_ack_ctl, width: 2
  input :rml_rng_ack_cwp_tid, width: 2
  input :rml_rng_ack_ecc_tid, width: 2
  input :rml_rng_ack_det_vld
  input :rml_rng_wt_imask_ctl
  input :rml_irf_ecc_data, width: 8
  input :rml_rng_ack_sel_ctl
  input :rml_rng_y_data, width: 32
  input :ect_rng_ccr_data, width: 8
  input :ect_mbist_sel
  input :ecc_mbist_write_data_p4, width: 8
  input :ect_rs1_early_sel_d, width: 5
  input :ect_rs2_early_sel_d, width: 5
  input :ect_rs3_early_sel_d, width: 5
  input :ect_rs2_imm_sel_d, width: 8
  input :ect_rs1_late_sel_d, width: 4
  input :ect_rs2_late_sel_d, width: 4
  input :ect_rs3_late_sel_d, width: 4
  input :ect_logic_sel_d, width: 4
  input :ect_shift_sel_d, width: 7
  input :ect_br_taken_z0_e
  input :ect_br_taken_z1_e
  input :ect_alignaddress_little_e
  input :ect_as_clip_e_
  input :ect_as_cin_e
  input :ect_array_sel_e, width: 2
  input :ect_edge_lmask_e, width: 8
  input :ect_edge_lrmask_e, width: 8
  input :ect_pstate_am_e
  input :ect_rm_early_sel_e, width: 6
  input :ect_rm_late_sel_e, width: 3
  input :ect_store_mux_sel_e
  input :ect_ex_emb_clken
  input :ect_tg_clken
  output :exu_rngl_cdbus, width: 65
  output :exu_br_taken_e
  output :exu_br_taken_e1
  output :exu_address_e, width: 48
  output :exu_gsr_data_m, width: 32
  output :exu_store_data_e, width: 64
  output :exu_ibp_m
  output :exu_trap_number_b, width: 8
  output :exu_mbi_irf_fail_, width: 2
  output :edp_rng_in_ff, width: 65
  output :edp_br_flag_e, width: 2
  output :exu_rs1_data_e, width: 64
  output :edp_rcc_data_e, width: 64
  output :exu_rs2_data_e, width: 64
  output :edp_rs3_data_e, width: 64
  output :edp_rcc_ecc_e, width: 8
  output :edp_rs2_ecc_e, width: 8
  output :edp_rs3_ecc_e, width: 8
  output :edp_add_cout64_e
  output :edp_add_data_e_b63
  output :edp_add_zdetect_e_, width: 2
  output :edp_sub_cout64_e
  output :edp_sub_data_e_b63
  output :edp_sub_data_e_b31
  output :edp_sub_zdetect_e_, width: 2
  output :edp_logical_data_e_b63
  output :edp_logical_data_e_b31
  output :edp_lg_zdetect_e, width: 2
  output :edp_address_m, width: 17
  output :edp_rd_ff_m, width: 17
  output :edp_rd_ff_w, width: 64
  output :edp_rd_ff_w2, width: 64
  output :scan_out

  wire :stop
  wire :test
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :rd_ff_m, width: 64
  wire :rd_ff_b, width: 64
  wire :rd_ff_w_plus1, width: 64
  wire :rd_ff_w2_plus1, width: 64
  wire :early_rs1_data, width: 64
  wire :i_bp_ff_rcc_scanin
  wire :i_bp_ff_rcc_scanout
  wire :rd_data_e, width: 64
  wire :rcc_data_e, width: 72
  wire :rs1_psel, width: 5
  wire :i_bp_ff_rs1_scanin
  wire :i_bp_ff_rs1_scanout
  wire :rs1_data_e, width: 64
  wire :br_flag_e0_
  wire :br_taken_nand0
  wire :br_taken_nand1
  wire :inst_d_09_buf
  wire :inst_d_10_buf
  wire :inst_d_12_buf
  wire :inst_d_18_buf
  wire :inst_d_21_buf0
  wire :inst_d_21_buf1
  wire :inst_d_29_buf
  wire :imm_rs2_data, width: 64
  wire :early_byp_rs2_data, width: 64
  wire :i_bp_ff_rs2_scanin
  wire :i_bp_ff_rs2_scanout
  wire :rs2_data_e, width: 72
  wire :early_rs3_data, width: 64
  wire :rs3_psel, width: 5
  wire :i_bp_ff_rs3_scanin
  wire :i_bp_ff_rs3_scanout
  wire :rs3_data_e, width: 72
  wire :wrxx_xor, width: 64
  wire :store_data_e, width: 64
  wire :rs1_x_rs2_cmp_e, width: 2
  wire :rs1_x_rs2_cmp_e_, width: 2
  wire :pstate_am_e_
  wire :edge_lr_nand3_, width: 2
  wire :edge_l_nand3_
  wire :edge_l_nand2_
  wire :edge_lr_sel_e
  wire :edge_l_sel_e
  wire :cmp_mbi_irf_fail_, width: 2
  wire :rs3_data_e_b47_buf
  wire :logical_data_e, width: 64
  wire :array_res_e, width: 33
  wire :early_rd_data, width: 64
  wire :tcu_muxtest_rep0
  wire :sub_data_e, width: 64
  wire :add_data_e, width: 64
  wire :add_clip, width: 3
  wire :shifter_data_e, width: 64
  wire :i_rm_ff_m_scanin
  wire :i_rm_ff_m_scanout
  wire :addsub_inc, width: 3
  wire :addsub_data_m, width: 3
  wire :i_rm_ff_b_scanin
  wire :i_rm_ff_b_scanout
  wire :i_rm_ff_w_scanin
  wire :i_rm_ff_w_scanout
  wire :rd_ff_w, width: 64
  wire :i_rm_ff_w_plus1_scanin
  wire :i_rm_ff_w_plus1_scanout
  wire :i_rm_ff_w2_scanin
  wire :i_rm_ff_w2_scanout
  wire :ibe_trap_d
  wire :ibe_trap_e
  wire :ibp_m
  wire :rd_ff_w2, width: 64
  wire :i_rm_ff_w2_plus1_scanin
  wire :i_rm_ff_w2_plus1_scanout
  wire :logic_sel_e, width: 4
  wire :logic_hsel_e, width: 4
  wire :logic_lsel_e, width: 4
  wire :rs1_data_e_, width: 64
  wire :log_rs2_data_e_, width: 64
  wire :logical_11_, width: 64
  wire :logical_10_, width: 64
  wire :logical_01_, width: 64
  wire :logical_00_, width: 64
  wire :i_misc_ff_scanin
  wire :i_misc_ff_scanout
  wire :shift_sel_e, width: 7
  wire :sh_sel_rshift
  wire :sh_sel_lshift
  wire :sh_sel_rax
  wire :sh_sel_ra
  wire :sh_sel_rshiftx
  wire :sh_sel_llx
  wire :sh_rs1_buf, width: 64
  wire :sh_rs1_63_
  wire :sh_rs1_31_
  wire :sel_rshift00
  wire :sel_lshift00
  wire :sel_rshiftx00
  wire :sel_ra00
  wire :sel_rax00
  wire :sh_rs1_00_63
  wire :sh_rs1_00_31
  wire :mask_mux00, width: 71
  wire :sel_rshift08
  wire :sel_lshift08
  wire :sel_rshiftx08
  wire :sel_ra08
  wire :sel_rax08
  wire :sh_rs1_08_63
  wire :sh_rs1_08_31
  wire :mask_mux08, width: 71
  wire :sel_rshift16
  wire :sel_lshift16
  wire :sel_rshiftx16
  wire :sel_ra16
  wire :sel_rax16
  wire :sh_rs1_16_63
  wire :sh_rs1_16_31
  wire :mask_mux16, width: 71
  wire :sel_rshift24
  wire :sel_lshift24
  wire :sel_rshiftx24
  wire :sel_ra24
  wire :sel_rax24
  wire :sh_rs1_24_63
  wire :sh_rs1_24_31
  wire :mask_mux24, width: 71
  wire :sel_rshiftx32
  wire :sel_rax32
  wire :sel_llx32
  wire :sh_rs1_32_63
  wire :mask_mux32, width: 71
  wire :sel_rshiftx40
  wire :sel_rax40
  wire :sel_llx40
  wire :sh_rs1_40_63
  wire :mask_mux40, width: 71
  wire :sel_rshiftx48
  wire :sel_rax48
  wire :sel_llx48
  wire :sh_rs1_48_63
  wire :mask_mux48, width: 71
  wire :sel_rshiftx56
  wire :sel_rax56
  wire :sel_llx56
  wire :sh_rs1_56_63
  wire :mask_mux56, width: 71
  wire :rs2_5
  wire :sht_by8, width: 71
  wire :sht_by8_buf, width: 71
  wire :rs2_, width: 3
  wire :rs2_mux, width: 3
  wire :rs2_data_e_, width: 64
  wire :addsub_xor, width: 3
  wire :i_as_cla_inc_unused, width: 2
  wire :cla_ea, width: 64
  wire :i_asi0_ff_scanin
  wire :i_asi0_ff_scanout
  wire :rng_ack_data, width: 65
  wire :i_asi1_ff_scanin
  wire :i_asi1_ff_scanout
  wire :asi_inst_mask_reg, width: 39
  wire :rng_out_ff, width: 65
  wire :i_asi_imask_ff_scanin
  wire :i_asi_imask_ff_scanout
  wire :inst_mask_sel_, width: 7
  wire :inst_mask_sel, width: 7
  wire :imask_cmp_data, width: 32
  wire :ibe_cmp8_d_
  wire :ibe_cmp32_d
  wire :ibe_cmp8_d
  wire :zint_e, width: 9
  wire :yint_e, width: 11
  wire :xint_e, width: 11
  wire :array_upper_data0, width: 14
  wire :array_upper_data1, width: 14
  wire :array_upper_data2, width: 14
  wire :array_upper_data3, width: 14
  wire :array_upper_data4, width: 14
  wire :array_upper_data5, width: 14
  wire :array_upper_e, width: 14
  wire :array_middle_e, width: 12
  wire :array_lower_e, width: 5
  wire :array08_data, width: 33
  wire :array16_data, width: 33
  wire :array32_data, width: 33
  wire :scan_rep0_din, width: 4
  wire :scan_rep0_dout, width: 4
  wire :i_bp_mux_rs1_early_sel0
  wire :i_bp_mux_rs1_early_sel1
  wire :i_bp_mux_rs1_early_sel2
  wire :i_bp_mux_rs1_early_sel3
  wire :i_bp_mux_rs1_early_sel4
  wire :i_bp_mux_rs1_early_dout, width: 64
  wire :i_bp_ff_rcc_din0, width: 72
  wire :i_bp_ff_rcc_din1, width: 72
  wire :i_bp_ff_rcc_din2, width: 72
  wire :i_bp_ff_rcc_sel0
  wire :i_bp_ff_rcc_sel1
  wire :i_bp_ff_rcc_sel2
  wire :i_bp_ff_rcc_dout, width: 72
  wire :i_bp_ff_rs1_penc_sel0
  wire :i_bp_ff_rs1_penc_sel1
  wire :i_bp_ff_rs1_penc_sel2
  wire :i_bp_ff_rs1_penc_sel3
  wire :i_bp_ff_rs1_penc_psel0
  wire :i_bp_ff_rs1_penc_psel1
  wire :i_bp_ff_rs1_penc_psel2
  wire :i_bp_ff_rs1_penc_psel3
  wire :i_bp_ff_rs1_penc_psel4
  wire :i_bp_ff_rs1_sel0
  wire :i_bp_ff_rs1_sel1
  wire :i_bp_ff_rs1_sel2
  wire :i_bp_ff_rs1_din3, width: 64
  wire :i_bp_ff_rs1_sel3
  wire :i_bp_ff_rs1_din4, width: 64
  wire :i_bp_ff_rs1_sel4
  wire :i_bp_ff_rs1_dout, width: 64
  wire :i_bp_buf_rs1_dout, width: 64
  wire :i_bp_buf_rcc_din, width: 72
  wire :i_bp_buf_rcc_dout, width: 72
  wire :i_bp_cmp_rcc_din, width: 64
  wire :i_bp_cmp_rcc_dout
  wire :i_br_taken_inv_din
  wire :i_br_taken_nand1_din0
  wire :i_br_taken_nand23_din0, width: 2
  wire :i_br_taken_nand23_din1, width: 2
  wire :i_br_taken_nand23_dout, width: 2
  wire :i_bp_buf_flag_din
  wire :i_bp_buf_flag_dout
  wire :i_bp_imm_buf_din, width: 7
  wire :i_bp_imm_buf_dout, width: 7
  wire :i_bp_mux_rs2_imm_din0, width: 64
  wire :i_bp_mux_rs2_imm_sel0
  wire :i_bp_mux_rs2_imm_din1, width: 64
  wire :i_bp_mux_rs2_imm_sel1
  wire :i_bp_mux_rs2_imm_din2, width: 64
  wire :i_bp_mux_rs2_imm_sel2
  wire :i_bp_mux_rs2_imm_din3, width: 64
  wire :i_bp_mux_rs2_imm_sel3
  wire :i_bp_mux_rs2_imm_din4, width: 64
  wire :i_bp_mux_rs2_imm_sel4
  wire :i_bp_mux_rs2_imm_din5, width: 64
  wire :i_bp_mux_rs2_imm_sel5
  wire :i_bp_mux_rs2_imm_din6, width: 64
  wire :i_bp_mux_rs2_imm_sel6
  wire :i_bp_mux_rs2_imm_din7, width: 64
  wire :i_bp_mux_rs2_imm_sel7
  wire :i_bp_mux_rs2_imm_dout, width: 64
  wire :i_bp_mux_rs2_early_byp_sel0
  wire :i_bp_mux_rs2_early_byp_sel1
  wire :i_bp_mux_rs2_early_byp_sel2
  wire :i_bp_mux_rs2_early_byp_sel3
  wire :i_bp_mux_rs2_early_byp_sel4
  wire :i_bp_mux_rs2_early_byp_dout, width: 64
  wire :i_bp_ff_rs2_din0, width: 72
  wire :i_bp_ff_rs2_din1, width: 72
  wire :i_bp_ff_rs2_din2, width: 72
  wire :i_bp_ff_rs2_din3, width: 72
  wire :i_bp_ff_rs2_sel0
  wire :i_bp_ff_rs2_sel1
  wire :i_bp_ff_rs2_sel2
  wire :i_bp_ff_rs2_sel3
  wire :i_bp_ff_rs2_dout, width: 72
  wire :i_bp_buf_rs2_dout, width: 72
  wire :i_bp_mux_rs3_early_sel0
  wire :i_bp_mux_rs3_early_sel1
  wire :i_bp_mux_rs3_early_sel2
  wire :i_bp_mux_rs3_early_sel3
  wire :i_bp_mux_rs3_early_sel4
  wire :i_bp_mux_rs3_early_dout, width: 64
  wire :i_bp_ff_rs3_penc_sel0
  wire :i_bp_ff_rs3_penc_sel1
  wire :i_bp_ff_rs3_penc_sel2
  wire :i_bp_ff_rs3_penc_sel3
  wire :i_bp_ff_rs3_penc_psel0
  wire :i_bp_ff_rs3_penc_psel1
  wire :i_bp_ff_rs3_penc_psel2
  wire :i_bp_ff_rs3_penc_psel3
  wire :i_bp_ff_rs3_penc_psel4
  wire :i_bp_ff_rs3_din0, width: 72
  wire :i_bp_ff_rs3_sel0
  wire :i_bp_ff_rs3_din1, width: 72
  wire :i_bp_ff_rs3_sel1
  wire :i_bp_ff_rs3_din2, width: 72
  wire :i_bp_ff_rs3_sel2
  wire :i_bp_ff_rs3_sel3
  wire :i_bp_ff_rs3_din4, width: 72
  wire :i_bp_ff_rs3_sel4
  wire :i_bp_ff_rs3_dout, width: 72
  wire :i_bp_buf_rs3_dout, width: 72
  wire :i_bp_xor_wrxx_dout, width: 64
  wire :i_bp_mux_store_dout, width: 64
  wire :i_bp_buf_store_dout, width: 64
  wire :i_bp_cmp1_din0, width: 32
  wire :i_bp_cmp1_din1, width: 32
  wire :i_bp_cmp1_dout
  wire :i_bp_cmp0_din0, width: 32
  wire :i_bp_cmp0_din1, width: 32
  wire :i_bp_cmp0_dout
  wire :i_mask_inv_din, width: 3
  wire :i_mask_inv_dout, width: 3
  wire :i_mask_nand3_din0, width: 3
  wire :i_mask_nand3_din1, width: 3
  wire :i_mask_nand3_din2, width: 3
  wire :i_mask_nand3_dout, width: 3
  wire :i_mask_nand2_din0, width: 3
  wire :i_mask_nand2_din1, width: 3
  wire :i_mask_nand2_dout, width: 3
  wire :i_mbist_cmp0_din0, width: 64
  wire :i_mbist_cmp0_dout
  wire :i_mbist_cmp1_dout
  wire :i_mbist_buf_dout, width: 2
  wire :i_rm_mux_buf_din
  wire :i_rm_mux_early_sel0
  wire :i_rm_mux_early_din1, width: 64
  wire :i_rm_mux_early_sel1
  wire :i_rm_mux_early_din2, width: 64
  wire :i_rm_mux_early_sel2
  wire :i_rm_mux_early_din3, width: 64
  wire :i_rm_mux_early_sel3
  wire :i_rm_mux_early_din4, width: 64
  wire :i_rm_mux_early_sel4
  wire :i_rm_mux_early_din5, width: 64
  wire :i_rm_mux_early_din6, width: 64
  wire :i_rm_mux_early_dout, width: 64
  wire :i_rm_mux_late_din1, width: 64
  wire :i_rm_mux_late_sel0
  wire :i_rm_mux_late_sel1
  wire :i_rm_mux_late_sel2
  wire :i_rm_mux_late_dout, width: 64
  wire :i_rm_ff_m_din, width: 67
  wire :i_rm_ff_m_dout, width: 67
  wire :i_rm_ff_b_dout, width: 64
  wire :i_rm_ff_w_din0, width: 64
  wire :i_rm_ff_w_dout, width: 64
  wire :i_rm_buf_w_dout, width: 64
  wire :i_rm_ff_w_plus1_dout, width: 64
  wire :i_rm_ff_w2_din, width: 66
  wire :i_rm_ff_w2_dout, width: 66
  wire :i_rm_buf_w2_din, width: 65
  wire :i_rm_buf_w2_dout, width: 65
  wire :i_rm_ff_w2_plus1_dout, width: 64
  wire :i_lg_buf_sel_din, width: 8
  wire :i_lg_buf_sel_dout, width: 8
  wire :i_lg_inv_rs1_dout, width: 64
  wire :i_lg_inv_rs2_dout, width: 64
  wire :i_lg_nand1_11_din2, width: 64
  wire :i_lg_nand1_11_dout, width: 64
  wire :i_lg_nand1_10_din2, width: 64
  wire :i_lg_nand1_10_dout, width: 64
  wire :i_lg_nand1_01_din2, width: 64
  wire :i_lg_nand1_01_dout, width: 64
  wire :i_lg_nand1_00_din2, width: 64
  wire :i_lg_nand1_00_dout, width: 64
  wire :i_lg_nand2_dout, width: 64
  wire :i_lg_buf_data_din, width: 2
  wire :i_lg_buf_data_dout, width: 2
  wire :i_lg_cmp_upper_din, width: 32
  wire :i_lg_cmp_upper_dout
  wire :i_lg_cmp_lower_din, width: 32
  wire :i_lg_cmp_lower_dout
  wire :i_misc_ff_din, width: 28
  wire :i_misc_ff_dout, width: 28
  wire :i_sh_buf_rs1_dout, width: 64
  wire :i_sh_inv_rs1_din, width: 2
  wire :i_sh_inv_rs1_dout, width: 2
  wire :i_sh_buf00_din, width: 5
  wire :i_sh_buf00_dout, width: 5
  wire :i_sh_inv00_din, width: 2
  wire :i_sh_inv00_dout, width: 2
  wire :i_sh_mux00_88_din0, width: 7
  wire :i_sh_mux00_88_din1, width: 7
  wire :i_sh_mux00_88_din2, width: 7
  wire :i_sh_mux00_88_dout, width: 7
  wire :i_sh_mux00_74_din0, width: 32
  wire :i_sh_mux00_74_din1, width: 32
  wire :i_sh_mux00_74_din2, width: 32
  wire :i_sh_mux00_74_dout, width: 32
  wire :i_sh_mux00_30_din0, width: 32
  wire :i_sh_mux00_30_din1, width: 32
  wire :i_sh_mux00_30_dout, width: 32
  wire :i_sh_buf08_din, width: 5
  wire :i_sh_buf08_dout, width: 5
  wire :i_sh_inv08_din, width: 2
  wire :i_sh_inv08_dout, width: 2
  wire :i_sh_mux08_87_din0, width: 15
  wire :i_sh_mux08_87_din1, width: 15
  wire :i_sh_mux08_87_din2, width: 15
  wire :i_sh_mux08_87_dout, width: 15
  wire :i_sh_mux08_63_din0, width: 32
  wire :i_sh_mux08_63_din1, width: 32
  wire :i_sh_mux08_63_din2, width: 32
  wire :i_sh_mux08_63_dout, width: 32
  wire :i_sh_mux08_21_din0, width: 16
  wire :i_sh_mux08_21_din1, width: 16
  wire :i_sh_mux08_21_dout, width: 16
  wire :i_sh_mux08_00_din0, width: 8
  wire :i_sh_mux08_00_din1, width: 8
  wire :i_sh_mux08_00_sel1
  wire :i_sh_mux08_00_dout, width: 8
  wire :i_sh_buf16_din, width: 5
  wire :i_sh_buf16_dout, width: 5
  wire :i_sh_inv16_din, width: 2
  wire :i_sh_inv16_dout, width: 2
  wire :i_sh_mux16_86_din0, width: 23
  wire :i_sh_mux16_86_din1, width: 23
  wire :i_sh_mux16_86_din2, width: 23
  wire :i_sh_mux16_86_dout, width: 23
  wire :i_sh_mux16_52_din0, width: 32
  wire :i_sh_mux16_52_din1, width: 32
  wire :i_sh_mux16_52_din2, width: 32
  wire :i_sh_mux16_52_dout, width: 32
  wire :i_sh_mux16_00_din0, width: 16
  wire :i_sh_mux16_00_din1, width: 16
  wire :i_sh_mux16_00_sel1
  wire :i_sh_mux16_00_dout, width: 16
  wire :i_sh_buf24_din, width: 5
  wire :i_sh_buf24_dout, width: 5
  wire :i_sh_inv24_din, width: 2
  wire :i_sh_inv24_dout, width: 2
  wire :i_sh_mux24_85_din0, width: 31
  wire :i_sh_mux24_85_din1, width: 31
  wire :i_sh_mux24_85_din2, width: 31
  wire :i_sh_mux24_85_dout, width: 31
  wire :i_sh_mux24_43_din0, width: 16
  wire :i_sh_mux24_43_din1, width: 16
  wire :i_sh_mux24_43_din2, width: 16
  wire :i_sh_mux24_43_dout, width: 16
  wire :i_sh_mux24_21_din0, width: 16
  wire :i_sh_mux24_21_din1, width: 16
  wire :i_sh_mux24_21_dout, width: 16
  wire :i_sh_mux24_00_din0, width: 8
  wire :i_sh_mux24_00_din1, width: 8
  wire :i_sh_mux24_00_sel1
  wire :i_sh_mux24_00_dout, width: 8
  wire :i_sh_buf32_din, width: 3
  wire :i_sh_buf32_dout, width: 3
  wire :i_sh_mux32_84_din0, width: 39
  wire :i_sh_mux32_84_din1, width: 39
  wire :i_sh_mux32_84_dout, width: 39
  wire :i_sh_mux32_30_din0, width: 32
  wire :i_sh_mux32_30_din1, width: 32
  wire :i_sh_mux32_30_sel1
  wire :i_sh_mux32_30_dout, width: 32
  wire :i_sh_buf40_din, width: 3
  wire :i_sh_buf40_dout, width: 3
  wire :i_sh_mux40_85_din0, width: 31
  wire :i_sh_mux40_85_din1, width: 31
  wire :i_sh_mux40_85_dout, width: 31
  wire :i_sh_mux40_43_din0, width: 16
  wire :i_sh_mux40_43_din1, width: 16
  wire :i_sh_mux40_43_sel1
  wire :i_sh_mux40_43_dout, width: 16
  wire :i_sh_mux40_20_din0, width: 24
  wire :i_sh_mux40_20_din1, width: 24
  wire :i_sh_mux40_20_sel1
  wire :i_sh_mux40_20_dout, width: 24
  wire :i_sh_buf48_din, width: 3
  wire :i_sh_buf48_dout, width: 3
  wire :i_sh_mux48_86_din0, width: 23
  wire :i_sh_mux48_86_din1, width: 23
  wire :i_sh_mux48_86_dout, width: 23
  wire :i_sh_mux48_52_din0, width: 32
  wire :i_sh_mux48_52_din1, width: 32
  wire :i_sh_mux48_52_sel1
  wire :i_sh_mux48_52_dout, width: 32
  wire :i_sh_mux48_10_din0, width: 16
  wire :i_sh_mux48_10_din1, width: 16
  wire :i_sh_mux48_10_sel1
  wire :i_sh_mux48_10_dout, width: 16
  wire :i_sh_buf56_din, width: 3
  wire :i_sh_buf56_dout, width: 3
  wire :i_sh_mux56_87_din0, width: 15
  wire :i_sh_mux56_87_din1, width: 15
  wire :i_sh_mux56_87_dout, width: 15
  wire :i_sh_mux56_61_din0, width: 48
  wire :i_sh_mux56_61_din1, width: 48
  wire :i_sh_mux56_61_sel1
  wire :i_sh_mux56_61_dout, width: 48
  wire :i_sh_mux56_10_din0, width: 8
  wire :i_sh_mux56_10_din1, width: 8
  wire :i_sh_mux56_10_sel1
  wire :i_sh_mux56_10_dout, width: 8
  wire :i_sh_sh8_mux5_din0
  wire :i_sh_sh8_mux5_din1
  wire :i_sh_sh8_mux_sel, width: 3
  wire :i_sh_sh8_mux_dout, width: 71
  wire :i_sh_sh8_buf_dout, width: 71
  wire :i_sh_rs2_inv_din, width: 3
  wire :i_sh_rs2_inv_dout, width: 3
  wire :i_sh_rs2l_mux_din0, width: 3
  wire :i_sh_rs2l_mux_dout, width: 3
  wire :i_sh_sh1_mux_din0, width: 64
  wire :i_sh_sh1_mux_din1, width: 64
  wire :i_sh_sh1_mux_din2, width: 64
  wire :i_sh_sh1_mux_din3, width: 64
  wire :i_sh_sh1_mux_din4, width: 64
  wire :i_sh_sh1_mux_din5, width: 64
  wire :i_sh_sh1_mux_din6, width: 64
  wire :i_sh_sh1_mux_din7, width: 64
  wire :i_sh_sh1_mux_dout, width: 64
  wire :i_as_inv_rs2_din, width: 64
  wire :i_as_inv_rs2_dout, width: 64
  wire :i_as_cla_dout, width: 64
  wire :i_as_cla_clip_din0, width: 3
  wire :i_as_cla_clip_din1, width: 3
  wire :i_as_cla_clip_dout, width: 3
  wire :i_as_cla_xor_din0, width: 3
  wire :i_as_cla_xor_din1, width: 3
  wire :i_as_cla_xor_dout, width: 3
  wire :i_as_cla_inc_din, width: 4
  wire :i_as_cla_inc_dout, width: 4
  wire :i_as_cla_inc_cout
  wire :i_as_cla_ea_din1, width: 64
  wire :i_as_cla_ea_dout, width: 64
  wire :i_as_buf_ea_dout, width: 64
  wire :zdt_add_zdt_z64_
  wire :zdt_add_zdt_z32_
  wire :zdt_sub_zdt_z64_
  wire :zdt_sub_zdt_z32_
  wire :i_asi0_ff_dout, width: 65
  wire :i_asi_ack_mux_din0, width: 65
  wire :i_asi_ack_mux_din1, width: 65
  wire :i_asi_ack_mux_din2, width: 65
  wire :i_asi_ack_mux_sel0
  wire :i_asi_ack_mux_sel1
  wire :i_asi_ack_mux_dout, width: 65
  wire :i_asi1_ff_din0, width: 65
  wire :i_asi1_ff_din1, width: 65
  wire :i_asi1_ff_din2, width: 65
  wire :i_asi1_ff_din3, width: 65
  wire :i_asi1_ff_din4, width: 65
  wire :i_asi1_ff_sel0
  wire :i_asi1_ff_sel1
  wire :i_asi1_ff_sel2
  wire :i_asi1_ff_sel3
  wire :i_asi1_ff_sel4
  wire :i_asi1_ff_dout, width: 65
  wire :i_asi1_buf_dout, width: 65
  wire :i_asi_imask_ff_din, width: 39
  wire :i_asi_imask_ff_dout, width: 39
  wire :i_asi_imask_inv_din, width: 7
  wire :i_asi_imask_inv_dout, width: 7
  wire :i_asi_imask_buff_din, width: 7
  wire :i_asi_imask_buff_dout, width: 7
  wire :i_asi_imask_mux31_30_din0, width: 2
  wire :i_asi_imask_mux31_30_sel0
  wire :i_asi_imask_mux31_30_din1, width: 2
  wire :i_asi_imask_mux31_30_sel1
  wire :i_asi_imask_mux31_30_dout, width: 2
  wire :i_asi_imask_mux29_25_din0, width: 5
  wire :i_asi_imask_mux29_25_sel0
  wire :i_asi_imask_mux29_25_din1, width: 5
  wire :i_asi_imask_mux29_25_sel1
  wire :i_asi_imask_mux29_25_dout, width: 5
  wire :i_asi_imask_mux24_19_din0, width: 6
  wire :i_asi_imask_mux24_19_sel0
  wire :i_asi_imask_mux24_19_din1, width: 6
  wire :i_asi_imask_mux24_19_sel1
  wire :i_asi_imask_mux24_19_dout, width: 6
  wire :i_asi_imask_mux18_14_din0, width: 5
  wire :i_asi_imask_mux18_14_sel0
  wire :i_asi_imask_mux18_14_din1, width: 5
  wire :i_asi_imask_mux18_14_sel1
  wire :i_asi_imask_mux18_14_dout, width: 5
  wire :i_asi_imask_mux13_din0
  wire :i_asi_imask_mux13_sel0
  wire :i_asi_imask_mux13_din1
  wire :i_asi_imask_mux13_sel1
  wire :i_asi_imask_mux13_dout
  wire :i_asi_imask_mux12_5_din0, width: 8
  wire :i_asi_imask_mux12_5_sel0
  wire :i_asi_imask_mux12_5_din1, width: 8
  wire :i_asi_imask_mux12_5_sel1
  wire :i_asi_imask_mux12_5_dout, width: 8
  wire :i_asi_imask_mux4_0_din0, width: 5
  wire :i_asi_imask_mux4_0_sel0
  wire :i_asi_imask_mux4_0_din1, width: 5
  wire :i_asi_imask_mux4_0_sel1
  wire :i_asi_imask_mux4_0_dout, width: 5
  wire :i_asi_ibe_cmp8_din, width: 8
  wire :i_asi_ibe_cmp32_din1, width: 32
  wire :i_array_mux1_sel, width: 3
  wire :i_array_mux1_dout, width: 14
  wire :i_array_mux2_sel0
  wire :i_array_mux2_sel1
  wire :i_array_mux2_dout, width: 33
  wire :edge_lr_nand3__0_0
  wire :edge_lr_nand3__1_1
  wire :i_as_cla_inc_unused_1_1

  instance :scan_rep0, ExuEdpDpBuffMacroDbuff32xStackNoneWidth4
  port :scan_rep0_din => [:scan_rep0, :din]
  port [:scan_rep0, :dout] => :scan_rep0_dout

  instance :i_bp_mux_rs1_early, ExuEdpDpMuxMacroMuxAopePorts6Stack72cWidth64
  port :rd_ff_m => [:i_bp_mux_rs1_early, :din0]
  port :rd_ff_b => [:i_bp_mux_rs1_early, :din1]
  port :edp_rd_ff_w => [:i_bp_mux_rs1_early, :din2]
  port :edp_rd_ff_w2 => [:i_bp_mux_rs1_early, :din3]
  port :rd_ff_w_plus1 => [:i_bp_mux_rs1_early, :din4]
  port :rd_ff_w2_plus1 => [:i_bp_mux_rs1_early, :din5]
  port :i_bp_mux_rs1_early_sel0 => [:i_bp_mux_rs1_early, :sel0]
  port :i_bp_mux_rs1_early_sel1 => [:i_bp_mux_rs1_early, :sel1]
  port :i_bp_mux_rs1_early_sel2 => [:i_bp_mux_rs1_early, :sel2]
  port :i_bp_mux_rs1_early_sel3 => [:i_bp_mux_rs1_early, :sel3]
  port :i_bp_mux_rs1_early_sel4 => [:i_bp_mux_rs1_early, :sel4]
  port [:i_bp_mux_rs1_early, :dout] => :i_bp_mux_rs1_early_dout

  instance :i_bp_ff_rcc, ExuEdpDpMsffMacroMuxAopePorts4Stack72cWidth72
  port :i_bp_ff_rcc_din0 => [:i_bp_ff_rcc, :din0]
  port :i_bp_ff_rcc_din1 => [:i_bp_ff_rcc, :din1]
  port :i_bp_ff_rcc_din2 => [:i_bp_ff_rcc, :din2]
  port :irf_rs1_data_d => [:i_bp_ff_rcc, :din3]
  port :i_bp_ff_rcc_sel0 => [:i_bp_ff_rcc, :sel0]
  port :i_bp_ff_rcc_sel1 => [:i_bp_ff_rcc, :sel1]
  port :i_bp_ff_rcc_sel2 => [:i_bp_ff_rcc, :sel2]
  port :l2clk => [:i_bp_ff_rcc, :clk]
  port :dec_exu_clken => [:i_bp_ff_rcc, :en]
  port :se => [:i_bp_ff_rcc, :se]
  port :i_bp_ff_rcc_scanin => [:i_bp_ff_rcc, :scan_in]
  port :siclk => [:i_bp_ff_rcc, :siclk]
  port :soclk => [:i_bp_ff_rcc, :soclk]
  port :pce_ov => [:i_bp_ff_rcc, :pce_ov]
  port :stop => [:i_bp_ff_rcc, :stop]
  port [:i_bp_ff_rcc, :dout] => :i_bp_ff_rcc_dout
  port [:i_bp_ff_rcc, :scan_out] => :i_bp_ff_rcc_scanout

  instance :i_bp_ff_rs1_penc, ClDp1Penc564x
  port :i_bp_ff_rs1_penc_sel0 => [:i_bp_ff_rs1_penc, :sel0]
  port :i_bp_ff_rs1_penc_sel1 => [:i_bp_ff_rs1_penc, :sel1]
  port :i_bp_ff_rs1_penc_sel2 => [:i_bp_ff_rs1_penc, :sel2]
  port :i_bp_ff_rs1_penc_sel3 => [:i_bp_ff_rs1_penc, :sel3]
  port :test => [:i_bp_ff_rs1_penc, :test]
  port [:i_bp_ff_rs1_penc, :psel0] => :i_bp_ff_rs1_penc_psel0
  port [:i_bp_ff_rs1_penc, :psel1] => :i_bp_ff_rs1_penc_psel1
  port [:i_bp_ff_rs1_penc, :psel2] => :i_bp_ff_rs1_penc_psel2
  port [:i_bp_ff_rs1_penc, :psel3] => :i_bp_ff_rs1_penc_psel3
  port [:i_bp_ff_rs1_penc, :psel4] => :i_bp_ff_rs1_penc_psel4

  instance :i_bp_ff_rs1, ExuEdpDpMsffMacroBuffselNoneMuxAonpePorts5Stack72cWidth64
  port :rd_data_e => [:i_bp_ff_rs1, :din0]
  port :i_bp_ff_rs1_sel0 => [:i_bp_ff_rs1, :sel0]
  port :lsu_exu_ld_data_b => [:i_bp_ff_rs1, :din1]
  port :i_bp_ff_rs1_sel1 => [:i_bp_ff_rs1, :sel1]
  port :early_rs1_data => [:i_bp_ff_rs1, :din2]
  port :i_bp_ff_rs1_sel2 => [:i_bp_ff_rs1, :sel2]
  port :i_bp_ff_rs1_din3 => [:i_bp_ff_rs1, :din3]
  port :i_bp_ff_rs1_sel3 => [:i_bp_ff_rs1, :sel3]
  port :i_bp_ff_rs1_din4 => [:i_bp_ff_rs1, :din4]
  port :i_bp_ff_rs1_sel4 => [:i_bp_ff_rs1, :sel4]
  port :l2clk => [:i_bp_ff_rs1, :clk]
  port :dec_exu_clken => [:i_bp_ff_rs1, :en]
  port :se => [:i_bp_ff_rs1, :se]
  port :i_bp_ff_rs1_scanin => [:i_bp_ff_rs1, :scan_in]
  port :siclk => [:i_bp_ff_rs1, :siclk]
  port :soclk => [:i_bp_ff_rs1, :soclk]
  port :pce_ov => [:i_bp_ff_rs1, :pce_ov]
  port :stop => [:i_bp_ff_rs1, :stop]
  port [:i_bp_ff_rs1, :dout] => :i_bp_ff_rs1_dout
  port [:i_bp_ff_rs1, :scan_out] => :i_bp_ff_rs1_scanout

  instance :i_bp_buf_rs1, ExuEdpDpBuffMacroDbuff24xStack72cWidth64
  port :rs1_data_e => [:i_bp_buf_rs1, :din]
  port [:i_bp_buf_rs1, :dout] => :i_bp_buf_rs1_dout

  instance :i_bp_buf_rcc, ExuEdpDpBuffMacroDbuff24xStack72cWidth72
  port :i_bp_buf_rcc_din => [:i_bp_buf_rcc, :din]
  port [:i_bp_buf_rcc, :dout] => :i_bp_buf_rcc_dout

  instance :i_bp_cmp_rcc, ExuEdpDpZeroMacroWidth64
  port :i_bp_cmp_rcc_din => [:i_bp_cmp_rcc, :din]
  port [:i_bp_cmp_rcc, :dout] => :i_bp_cmp_rcc_dout

  instance :i_br_taken_inv, ExuEdpDpInvMacroDinv12xStack72cWidth1
  port :i_br_taken_inv_din => [:i_br_taken_inv, :din]
  port [:i_br_taken_inv, :dout] => :br_flag_e0_

  instance :i_br_taken_nand0, ExuEdpDpNandMacroDnand16xLeft1Ports2Stack72cWidth1
  port :br_flag_e0_ => [:i_br_taken_nand0, :din0]
  port :ect_br_taken_z0_e => [:i_br_taken_nand0, :din1]
  port [:i_br_taken_nand0, :dout] => :br_taken_nand0

  instance :i_br_taken_nand1, ExuEdpDpNandMacroPorts2Stack72cWidth1
  port :i_br_taken_nand1_din0 => [:i_br_taken_nand1, :din0]
  port :ect_br_taken_z1_e => [:i_br_taken_nand1, :din1]
  port [:i_br_taken_nand1, :dout] => :br_taken_nand1

  instance :i_br_taken_nand23, ExuEdpDpNandMacroDnand32xLeft1Ports2Stack72cWidth2
  port :i_br_taken_nand23_din0 => [:i_br_taken_nand23, :din0]
  port :i_br_taken_nand23_din1 => [:i_br_taken_nand23, :din1]
  port [:i_br_taken_nand23, :dout] => :i_br_taken_nand23_dout

  instance :i_bp_buf_flag, ExuEdpDpBuffMacroStack72cWidth1
  port :i_bp_buf_flag_din => [:i_bp_buf_flag, :din]
  port [:i_bp_buf_flag, :dout] => :i_bp_buf_flag_dout

  instance :i_bp_imm_buf, ExuEdpDpBuffMacroStack72cWidth7
  port :i_bp_imm_buf_din => [:i_bp_imm_buf, :din]
  port [:i_bp_imm_buf, :dout] => :i_bp_imm_buf_dout

  instance :i_bp_mux_rs2_imm, ExuEdpDpMuxMacroMuxAonpePorts8Stack72cWidth64
  port :i_bp_mux_rs2_imm_din0 => [:i_bp_mux_rs2_imm, :din0]
  port :i_bp_mux_rs2_imm_sel0 => [:i_bp_mux_rs2_imm, :sel0]
  port :i_bp_mux_rs2_imm_din1 => [:i_bp_mux_rs2_imm, :din1]
  port :i_bp_mux_rs2_imm_sel1 => [:i_bp_mux_rs2_imm, :sel1]
  port :i_bp_mux_rs2_imm_din2 => [:i_bp_mux_rs2_imm, :din2]
  port :i_bp_mux_rs2_imm_sel2 => [:i_bp_mux_rs2_imm, :sel2]
  port :i_bp_mux_rs2_imm_din3 => [:i_bp_mux_rs2_imm, :din3]
  port :i_bp_mux_rs2_imm_sel3 => [:i_bp_mux_rs2_imm, :sel3]
  port :i_bp_mux_rs2_imm_din4 => [:i_bp_mux_rs2_imm, :din4]
  port :i_bp_mux_rs2_imm_sel4 => [:i_bp_mux_rs2_imm, :sel4]
  port :i_bp_mux_rs2_imm_din5 => [:i_bp_mux_rs2_imm, :din5]
  port :i_bp_mux_rs2_imm_sel5 => [:i_bp_mux_rs2_imm, :sel5]
  port :i_bp_mux_rs2_imm_din6 => [:i_bp_mux_rs2_imm, :din6]
  port :i_bp_mux_rs2_imm_sel6 => [:i_bp_mux_rs2_imm, :sel6]
  port :i_bp_mux_rs2_imm_din7 => [:i_bp_mux_rs2_imm, :din7]
  port :i_bp_mux_rs2_imm_sel7 => [:i_bp_mux_rs2_imm, :sel7]
  port [:i_bp_mux_rs2_imm, :dout] => :i_bp_mux_rs2_imm_dout

  instance :i_bp_mux_rs2_early_byp, ExuEdpDpMuxMacroMuxAopePorts6Stack72cWidth64
  port :rd_ff_m => [:i_bp_mux_rs2_early_byp, :din0]
  port :rd_ff_b => [:i_bp_mux_rs2_early_byp, :din1]
  port :edp_rd_ff_w => [:i_bp_mux_rs2_early_byp, :din2]
  port :edp_rd_ff_w2 => [:i_bp_mux_rs2_early_byp, :din3]
  port :rd_ff_w_plus1 => [:i_bp_mux_rs2_early_byp, :din4]
  port :rd_ff_w2_plus1 => [:i_bp_mux_rs2_early_byp, :din5]
  port :i_bp_mux_rs2_early_byp_sel0 => [:i_bp_mux_rs2_early_byp, :sel0]
  port :i_bp_mux_rs2_early_byp_sel1 => [:i_bp_mux_rs2_early_byp, :sel1]
  port :i_bp_mux_rs2_early_byp_sel2 => [:i_bp_mux_rs2_early_byp, :sel2]
  port :i_bp_mux_rs2_early_byp_sel3 => [:i_bp_mux_rs2_early_byp, :sel3]
  port :i_bp_mux_rs2_early_byp_sel4 => [:i_bp_mux_rs2_early_byp, :sel4]
  port [:i_bp_mux_rs2_early_byp, :dout] => :i_bp_mux_rs2_early_byp_dout

  instance :i_bp_ff_rs2, ExuEdpDpMsffMacroMuxAopePorts5Stack72cWidth72
  port :i_bp_ff_rs2_din0 => [:i_bp_ff_rs2, :din0]
  port :i_bp_ff_rs2_din1 => [:i_bp_ff_rs2, :din1]
  port :i_bp_ff_rs2_din2 => [:i_bp_ff_rs2, :din2]
  port :i_bp_ff_rs2_din3 => [:i_bp_ff_rs2, :din3]
  port :irf_rs2_data_d => [:i_bp_ff_rs2, :din4]
  port :i_bp_ff_rs2_sel0 => [:i_bp_ff_rs2, :sel0]
  port :i_bp_ff_rs2_sel1 => [:i_bp_ff_rs2, :sel1]
  port :i_bp_ff_rs2_sel2 => [:i_bp_ff_rs2, :sel2]
  port :i_bp_ff_rs2_sel3 => [:i_bp_ff_rs2, :sel3]
  port :l2clk => [:i_bp_ff_rs2, :clk]
  port :dec_exu_clken => [:i_bp_ff_rs2, :en]
  port :se => [:i_bp_ff_rs2, :se]
  port :i_bp_ff_rs2_scanin => [:i_bp_ff_rs2, :scan_in]
  port :siclk => [:i_bp_ff_rs2, :siclk]
  port :soclk => [:i_bp_ff_rs2, :soclk]
  port :pce_ov => [:i_bp_ff_rs2, :pce_ov]
  port :stop => [:i_bp_ff_rs2, :stop]
  port [:i_bp_ff_rs2, :dout] => :i_bp_ff_rs2_dout
  port [:i_bp_ff_rs2, :scan_out] => :i_bp_ff_rs2_scanout

  instance :i_bp_buf_rs2, ExuEdpDpBuffMacroDbuff24xStack72cWidth72
  port :rs2_data_e => [:i_bp_buf_rs2, :din]
  port [:i_bp_buf_rs2, :dout] => :i_bp_buf_rs2_dout

  instance :i_bp_mux_rs3_early, ExuEdpDpMuxMacroMuxAopePorts6Stack72cWidth64
  port :rd_ff_m => [:i_bp_mux_rs3_early, :din0]
  port :rd_ff_b => [:i_bp_mux_rs3_early, :din1]
  port :edp_rd_ff_w => [:i_bp_mux_rs3_early, :din2]
  port :edp_rd_ff_w2 => [:i_bp_mux_rs3_early, :din3]
  port :rd_ff_w_plus1 => [:i_bp_mux_rs3_early, :din4]
  port :rd_ff_w2_plus1 => [:i_bp_mux_rs3_early, :din5]
  port :i_bp_mux_rs3_early_sel0 => [:i_bp_mux_rs3_early, :sel0]
  port :i_bp_mux_rs3_early_sel1 => [:i_bp_mux_rs3_early, :sel1]
  port :i_bp_mux_rs3_early_sel2 => [:i_bp_mux_rs3_early, :sel2]
  port :i_bp_mux_rs3_early_sel3 => [:i_bp_mux_rs3_early, :sel3]
  port :i_bp_mux_rs3_early_sel4 => [:i_bp_mux_rs3_early, :sel4]
  port [:i_bp_mux_rs3_early, :dout] => :i_bp_mux_rs3_early_dout

  instance :i_bp_ff_rs3_penc, ClDp1Penc564x
  port :i_bp_ff_rs3_penc_sel0 => [:i_bp_ff_rs3_penc, :sel0]
  port :i_bp_ff_rs3_penc_sel1 => [:i_bp_ff_rs3_penc, :sel1]
  port :i_bp_ff_rs3_penc_sel2 => [:i_bp_ff_rs3_penc, :sel2]
  port :i_bp_ff_rs3_penc_sel3 => [:i_bp_ff_rs3_penc, :sel3]
  port :test => [:i_bp_ff_rs3_penc, :test]
  port [:i_bp_ff_rs3_penc, :psel0] => :i_bp_ff_rs3_penc_psel0
  port [:i_bp_ff_rs3_penc, :psel1] => :i_bp_ff_rs3_penc_psel1
  port [:i_bp_ff_rs3_penc, :psel2] => :i_bp_ff_rs3_penc_psel2
  port [:i_bp_ff_rs3_penc, :psel3] => :i_bp_ff_rs3_penc_psel3
  port [:i_bp_ff_rs3_penc, :psel4] => :i_bp_ff_rs3_penc_psel4

  instance :i_bp_ff_rs3, ExuEdpDpMsffMacroBuffselNoneMuxAonpePorts5Stack72cWidth72
  port :i_bp_ff_rs3_din0 => [:i_bp_ff_rs3, :din0]
  port :i_bp_ff_rs3_sel0 => [:i_bp_ff_rs3, :sel0]
  port :i_bp_ff_rs3_din1 => [:i_bp_ff_rs3, :din1]
  port :i_bp_ff_rs3_sel1 => [:i_bp_ff_rs3, :sel1]
  port :i_bp_ff_rs3_din2 => [:i_bp_ff_rs3, :din2]
  port :i_bp_ff_rs3_sel2 => [:i_bp_ff_rs3, :sel2]
  port :irf_rs3_data_d => [:i_bp_ff_rs3, :din3]
  port :i_bp_ff_rs3_sel3 => [:i_bp_ff_rs3, :sel3]
  port :i_bp_ff_rs3_din4 => [:i_bp_ff_rs3, :din4]
  port :i_bp_ff_rs3_sel4 => [:i_bp_ff_rs3, :sel4]
  port :l2clk => [:i_bp_ff_rs3, :clk]
  port :dec_exu_clken => [:i_bp_ff_rs3, :en]
  port :se => [:i_bp_ff_rs3, :se]
  port :i_bp_ff_rs3_scanin => [:i_bp_ff_rs3, :scan_in]
  port :siclk => [:i_bp_ff_rs3, :siclk]
  port :soclk => [:i_bp_ff_rs3, :soclk]
  port :pce_ov => [:i_bp_ff_rs3, :pce_ov]
  port :stop => [:i_bp_ff_rs3, :stop]
  port [:i_bp_ff_rs3, :dout] => :i_bp_ff_rs3_dout
  port [:i_bp_ff_rs3, :scan_out] => :i_bp_ff_rs3_scanout

  instance :i_bp_buf_rs3, ExuEdpDpBuffMacroDbuff24xStack72cWidth72
  port :rs3_data_e => [:i_bp_buf_rs3, :din]
  port [:i_bp_buf_rs3, :dout] => :i_bp_buf_rs3_dout

  instance :i_bp_xor_wrxx, ExuEdpDpXorMacroPorts2Stack72cWidth64
  port :exu_rs1_data_e => [:i_bp_xor_wrxx, :din0]
  port :exu_rs2_data_e => [:i_bp_xor_wrxx, :din1]
  port [:i_bp_xor_wrxx, :dout] => :i_bp_xor_wrxx_dout

  instance :i_bp_mux_store, ExuEdpDpMuxMacroMuxAopePorts2Stack72cWidth64
  port :wrxx_xor => [:i_bp_mux_store, :din0]
  port :edp_rs3_data_e => [:i_bp_mux_store, :din1]
  port :ect_store_mux_sel_e => [:i_bp_mux_store, :sel0]
  port [:i_bp_mux_store, :dout] => :i_bp_mux_store_dout

  instance :i_bp_buf_store, ExuEdpDpBuffMacroStack72cWidth64
  port :store_data_e => [:i_bp_buf_store, :din]
  port [:i_bp_buf_store, :dout] => :i_bp_buf_store_dout

  instance :i_bp_cmp1, ExuEdpDpCmpMacroWidth32
  port :i_bp_cmp1_din0 => [:i_bp_cmp1, :din0]
  port :i_bp_cmp1_din1 => [:i_bp_cmp1, :din1]
  port [:i_bp_cmp1, :dout] => :i_bp_cmp1_dout

  instance :i_bp_cmp0, ExuEdpDpCmpMacroWidth32
  port :i_bp_cmp0_din0 => [:i_bp_cmp0, :din0]
  port :i_bp_cmp0_din1 => [:i_bp_cmp0, :din1]
  port [:i_bp_cmp0, :dout] => :i_bp_cmp0_dout

  instance :i_mask_inv, ExuEdpDpInvMacroStack72cWidth3
  port :i_mask_inv_din => [:i_mask_inv, :din]
  port [:i_mask_inv, :dout] => :i_mask_inv_dout

  instance :i_mask_nand3, ExuEdpDpNandMacroPorts3Stack72cWidth3
  port :i_mask_nand3_din0 => [:i_mask_nand3, :din0]
  port :i_mask_nand3_din1 => [:i_mask_nand3, :din1]
  port :i_mask_nand3_din2 => [:i_mask_nand3, :din2]
  port [:i_mask_nand3, :dout] => :i_mask_nand3_dout

  instance :i_mask_nand2, ExuEdpDpNandMacroPorts2Stack72cWidth3
  port :i_mask_nand2_din0 => [:i_mask_nand2, :din0]
  port :i_mask_nand2_din1 => [:i_mask_nand2, :din1]
  port [:i_mask_nand2, :dout] => :i_mask_nand2_dout

  instance :i_mbist_cmp0, ExuEdpDpCmpMacroWidth64
  port :i_mbist_cmp0_din0 => [:i_mbist_cmp0, :din0]
  port :edp_rs3_data_e => [:i_mbist_cmp0, :din1]
  port [:i_mbist_cmp0, :dout] => :i_mbist_cmp0_dout

  instance :i_mbist_cmp1, ExuEdpDpCmpMacroWidth8
  port :ecc_mbist_write_data_p4 => [:i_mbist_cmp1, :din0]
  port :edp_rs3_ecc_e => [:i_mbist_cmp1, :din1]
  port [:i_mbist_cmp1, :dout] => :i_mbist_cmp1_dout

  instance :i_mbist_buf, ExuEdpDpBuffMacroDbuff32xStack72cWidth2
  port :cmp_mbi_irf_fail_ => [:i_mbist_buf, :din]
  port [:i_mbist_buf, :dout] => :i_mbist_buf_dout

  instance :i_rm_mux_buf, ExuEdpDpBuffMacroDbuff32xStack72cWidth1
  port :i_rm_mux_buf_din => [:i_rm_mux_buf, :din]
  port [:i_rm_mux_buf, :dout] => :rs3_data_e_b47_buf

  instance :i_rm_mux_early, ExuEdpDpMuxMacroMuxAonpePorts7Stack72cWidth64
  port :logical_data_e => [:i_rm_mux_early, :din0]
  port :i_rm_mux_early_sel0 => [:i_rm_mux_early, :sel0]
  port :i_rm_mux_early_din1 => [:i_rm_mux_early, :din1]
  port :i_rm_mux_early_sel1 => [:i_rm_mux_early, :sel1]
  port :i_rm_mux_early_din2 => [:i_rm_mux_early, :din2]
  port :i_rm_mux_early_sel2 => [:i_rm_mux_early, :sel2]
  port :i_rm_mux_early_din3 => [:i_rm_mux_early, :din3]
  port :i_rm_mux_early_sel3 => [:i_rm_mux_early, :sel3]
  port :i_rm_mux_early_din4 => [:i_rm_mux_early, :din4]
  port :i_rm_mux_early_sel4 => [:i_rm_mux_early, :sel4]
  port :i_rm_mux_early_din5 => [:i_rm_mux_early, :din5]
  port :edge_lr_sel_e => [:i_rm_mux_early, :sel5]
  port :i_rm_mux_early_din6 => [:i_rm_mux_early, :din6]
  port :edge_l_sel_e => [:i_rm_mux_early, :sel6]
  port [:i_rm_mux_early, :dout] => :i_rm_mux_early_dout

  instance :i_rm_mux_late, ExuEdpDpMuxMacroMuxPgpePorts4Stack72cWidth64
  port :sub_data_e => [:i_rm_mux_late, :din0]
  port :i_rm_mux_late_din1 => [:i_rm_mux_late, :din1]
  port :shifter_data_e => [:i_rm_mux_late, :din2]
  port :early_rd_data => [:i_rm_mux_late, :din3]
  port :i_rm_mux_late_sel0 => [:i_rm_mux_late, :sel0]
  port :i_rm_mux_late_sel1 => [:i_rm_mux_late, :sel1]
  port :i_rm_mux_late_sel2 => [:i_rm_mux_late, :sel2]
  port :tcu_muxtest_rep0 => [:i_rm_mux_late, :muxtst]
  port :test => [:i_rm_mux_late, :test]
  port [:i_rm_mux_late, :dout] => :i_rm_mux_late_dout

  instance :i_rm_ff_m, ExuEdpDpMsffMacroStack72cWidth67
  port :i_rm_ff_m_din => [:i_rm_ff_m, :din]
  port :l2clk => [:i_rm_ff_m, :clk]
  port :ect_ex_emb_clken => [:i_rm_ff_m, :en]
  port :se => [:i_rm_ff_m, :se]
  port :i_rm_ff_m_scanin => [:i_rm_ff_m, :scan_in]
  port :siclk => [:i_rm_ff_m, :siclk]
  port :soclk => [:i_rm_ff_m, :soclk]
  port :pce_ov => [:i_rm_ff_m, :pce_ov]
  port :stop => [:i_rm_ff_m, :stop]
  port [:i_rm_ff_m, :dout] => :i_rm_ff_m_dout
  port [:i_rm_ff_m, :scan_out] => :i_rm_ff_m_scanout

  instance :i_rm_ff_b, ExuEdpDpMsffMacroMinbuff1Stack72cWidth64
  port :rd_ff_m => [:i_rm_ff_b, :din]
  port :l2clk => [:i_rm_ff_b, :clk]
  port :ect_ex_emb_clken => [:i_rm_ff_b, :en]
  port :se => [:i_rm_ff_b, :se]
  port :i_rm_ff_b_scanin => [:i_rm_ff_b, :scan_in]
  port :siclk => [:i_rm_ff_b, :siclk]
  port :soclk => [:i_rm_ff_b, :soclk]
  port :pce_ov => [:i_rm_ff_b, :pce_ov]
  port :stop => [:i_rm_ff_b, :stop]
  port [:i_rm_ff_b, :dout] => :i_rm_ff_b_dout
  port [:i_rm_ff_b, :scan_out] => :i_rm_ff_b_scanout

  instance :i_rm_ff_w, ExuEdpDpMsffMacroMuxAopePorts3Stack72cWidth64
  port :i_rm_ff_w_din0 => [:i_rm_ff_w, :din0]
  port :fgu_exu_result_fx5 => [:i_rm_ff_w, :din1]
  port :rd_ff_b => [:i_rm_ff_w, :din2]
  port :ect_mbist_sel => [:i_rm_ff_w, :sel0]
  port :fgu_exu_w_vld_fx5 => [:i_rm_ff_w, :sel1]
  port :l2clk => [:i_rm_ff_w, :clk]
  port :ect_tg_clken => [:i_rm_ff_w, :en]
  port :se => [:i_rm_ff_w, :se]
  port :i_rm_ff_w_scanin => [:i_rm_ff_w, :scan_in]
  port :siclk => [:i_rm_ff_w, :siclk]
  port :soclk => [:i_rm_ff_w, :soclk]
  port :pce_ov => [:i_rm_ff_w, :pce_ov]
  port :stop => [:i_rm_ff_w, :stop]
  port [:i_rm_ff_w, :dout] => :i_rm_ff_w_dout
  port [:i_rm_ff_w, :scan_out] => :i_rm_ff_w_scanout

  instance :i_rm_buf_w, ExuEdpDpBuffMacroDbuff24xStack72cWidth64
  port :rd_ff_w => [:i_rm_buf_w, :din]
  port [:i_rm_buf_w, :dout] => :i_rm_buf_w_dout

  instance :i_rm_ff_w_plus1, ExuEdpDpMsffMacroMinbuff1Stack72cWidth64
  port :edp_rd_ff_w => [:i_rm_ff_w_plus1, :din]
  port :l2clk => [:i_rm_ff_w_plus1, :clk]
  port :ect_tg_clken => [:i_rm_ff_w_plus1, :en]
  port :se => [:i_rm_ff_w_plus1, :se]
  port :i_rm_ff_w_plus1_scanin => [:i_rm_ff_w_plus1, :scan_in]
  port :siclk => [:i_rm_ff_w_plus1, :siclk]
  port :soclk => [:i_rm_ff_w_plus1, :soclk]
  port :pce_ov => [:i_rm_ff_w_plus1, :pce_ov]
  port :stop => [:i_rm_ff_w_plus1, :stop]
  port [:i_rm_ff_w_plus1, :dout] => :i_rm_ff_w_plus1_dout
  port [:i_rm_ff_w_plus1, :scan_out] => :i_rm_ff_w_plus1_scanout

  instance :i_rm_ff_w2, ExuEdpDpMsffMacroStack72cWidth66
  port :i_rm_ff_w2_din => [:i_rm_ff_w2, :din]
  port :l2clk => [:i_rm_ff_w2, :clk]
  port :ect_tg_clken => [:i_rm_ff_w2, :en]
  port :se => [:i_rm_ff_w2, :se]
  port :i_rm_ff_w2_scanin => [:i_rm_ff_w2, :scan_in]
  port :siclk => [:i_rm_ff_w2, :siclk]
  port :soclk => [:i_rm_ff_w2, :soclk]
  port :pce_ov => [:i_rm_ff_w2, :pce_ov]
  port :stop => [:i_rm_ff_w2, :stop]
  port [:i_rm_ff_w2, :dout] => :i_rm_ff_w2_dout
  port [:i_rm_ff_w2, :scan_out] => :i_rm_ff_w2_scanout

  instance :i_rm_buf_w2, ExuEdpDpBuffMacroDbuff24xStack72cWidth65
  port :i_rm_buf_w2_din => [:i_rm_buf_w2, :din]
  port [:i_rm_buf_w2, :dout] => :i_rm_buf_w2_dout

  instance :i_rm_ff_w2_plus1, ExuEdpDpMsffMacroMinbuff1Stack72cWidth64
  port :edp_rd_ff_w2 => [:i_rm_ff_w2_plus1, :din]
  port :l2clk => [:i_rm_ff_w2_plus1, :clk]
  port :ect_tg_clken => [:i_rm_ff_w2_plus1, :en]
  port :se => [:i_rm_ff_w2_plus1, :se]
  port :i_rm_ff_w2_plus1_scanin => [:i_rm_ff_w2_plus1, :scan_in]
  port :siclk => [:i_rm_ff_w2_plus1, :siclk]
  port :soclk => [:i_rm_ff_w2_plus1, :soclk]
  port :pce_ov => [:i_rm_ff_w2_plus1, :pce_ov]
  port :stop => [:i_rm_ff_w2_plus1, :stop]
  port [:i_rm_ff_w2_plus1, :dout] => :i_rm_ff_w2_plus1_dout
  port [:i_rm_ff_w2_plus1, :scan_out] => :i_rm_ff_w2_plus1_scanout

  instance :i_lg_buf_sel, ExuEdpDpBuffMacroStack72cWidth8
  port :i_lg_buf_sel_din => [:i_lg_buf_sel, :din]
  port [:i_lg_buf_sel, :dout] => :i_lg_buf_sel_dout

  instance :i_lg_inv_rs1, ExuEdpDpInvMacroStack72cWidth64
  port :exu_rs1_data_e => [:i_lg_inv_rs1, :din]
  port [:i_lg_inv_rs1, :dout] => :i_lg_inv_rs1_dout

  instance :i_lg_inv_rs2, ExuEdpDpInvMacroStack72cWidth64
  port :exu_rs2_data_e => [:i_lg_inv_rs2, :din]
  port [:i_lg_inv_rs2, :dout] => :i_lg_inv_rs2_dout

  instance :i_lg_nand1_11, ExuEdpDpNandMacroPorts3Stack72cWidth64
  port :exu_rs1_data_e => [:i_lg_nand1_11, :din0]
  port :exu_rs2_data_e => [:i_lg_nand1_11, :din1]
  port :i_lg_nand1_11_din2 => [:i_lg_nand1_11, :din2]
  port [:i_lg_nand1_11, :dout] => :i_lg_nand1_11_dout

  instance :i_lg_nand1_10, ExuEdpDpNandMacroPorts3Stack72cWidth64
  port :exu_rs1_data_e => [:i_lg_nand1_10, :din0]
  port :log_rs2_data_e_ => [:i_lg_nand1_10, :din1]
  port :i_lg_nand1_10_din2 => [:i_lg_nand1_10, :din2]
  port [:i_lg_nand1_10, :dout] => :i_lg_nand1_10_dout

  instance :i_lg_nand1_01, ExuEdpDpNandMacroPorts3Stack72cWidth64
  port :rs1_data_e_ => [:i_lg_nand1_01, :din0]
  port :exu_rs2_data_e => [:i_lg_nand1_01, :din1]
  port :i_lg_nand1_01_din2 => [:i_lg_nand1_01, :din2]
  port [:i_lg_nand1_01, :dout] => :i_lg_nand1_01_dout

  instance :i_lg_nand1_00, ExuEdpDpNandMacroPorts3Stack72cWidth64
  port :rs1_data_e_ => [:i_lg_nand1_00, :din0]
  port :log_rs2_data_e_ => [:i_lg_nand1_00, :din1]
  port :i_lg_nand1_00_din2 => [:i_lg_nand1_00, :din2]
  port [:i_lg_nand1_00, :dout] => :i_lg_nand1_00_dout

  instance :i_lg_nand2, ExuEdpDpNandMacroPorts4Stack72cWidth64
  port :logical_00_ => [:i_lg_nand2, :din0]
  port :logical_01_ => [:i_lg_nand2, :din1]
  port :logical_10_ => [:i_lg_nand2, :din2]
  port :logical_11_ => [:i_lg_nand2, :din3]
  port [:i_lg_nand2, :dout] => :i_lg_nand2_dout

  instance :i_lg_buf_data, ExuEdpDpBuffMacroStack72cWidth2
  port :i_lg_buf_data_din => [:i_lg_buf_data, :din]
  port [:i_lg_buf_data, :dout] => :i_lg_buf_data_dout

  instance :i_lg_cmp_upper, ExuEdpDpZeroMacroWidth32
  port :i_lg_cmp_upper_din => [:i_lg_cmp_upper, :din]
  port [:i_lg_cmp_upper, :dout] => :i_lg_cmp_upper_dout

  instance :i_lg_cmp_lower, ExuEdpDpZeroMacroWidth32
  port :i_lg_cmp_lower_din => [:i_lg_cmp_lower, :din]
  port [:i_lg_cmp_lower, :dout] => :i_lg_cmp_lower_dout

  instance :i_misc_ff, ExuEdpDpMsffMacroLeft32Stack72cWidth28
  port :i_misc_ff_din => [:i_misc_ff, :din]
  port :l2clk => [:i_misc_ff, :clk]
  port :ect_tg_clken => [:i_misc_ff, :en]
  port :se => [:i_misc_ff, :se]
  port :i_misc_ff_scanin => [:i_misc_ff, :scan_in]
  port :siclk => [:i_misc_ff, :siclk]
  port :soclk => [:i_misc_ff, :soclk]
  port :pce_ov => [:i_misc_ff, :pce_ov]
  port :stop => [:i_misc_ff, :stop]
  port [:i_misc_ff, :dout] => :i_misc_ff_dout
  port [:i_misc_ff, :scan_out] => :i_misc_ff_scanout

  instance :i_sh_buf_rs1, ExuEdpDpBuffMacroStack72cWidth64
  port :rs1_data_e => [:i_sh_buf_rs1, :din]
  port [:i_sh_buf_rs1, :dout] => :i_sh_buf_rs1_dout

  instance :i_sh_inv_rs1, ExuEdpDpInvMacroStack72cWidth2
  port :i_sh_inv_rs1_din => [:i_sh_inv_rs1, :din]
  port [:i_sh_inv_rs1, :dout] => :i_sh_inv_rs1_dout

  instance :i_sh_buf00, ExuEdpDpBuffMacroWidth5
  port :i_sh_buf00_din => [:i_sh_buf00, :din]
  port [:i_sh_buf00, :dout] => :i_sh_buf00_dout

  instance :i_sh_inv00, ExuEdpDpInvMacroStack72cWidth2
  port :i_sh_inv00_din => [:i_sh_inv00, :din]
  port [:i_sh_inv00, :dout] => :i_sh_inv00_dout

  instance :i_sh_mux00_88, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts3Width7
  port :i_sh_mux00_88_din0 => [:i_sh_mux00_88, :din0]
  port :sel_lshift00 => [:i_sh_mux00_88, :sel0]
  port :i_sh_mux00_88_din1 => [:i_sh_mux00_88, :din1]
  port :sel_ra00 => [:i_sh_mux00_88, :sel1]
  port :i_sh_mux00_88_din2 => [:i_sh_mux00_88, :din2]
  port :sel_rax00 => [:i_sh_mux00_88, :sel2]
  port [:i_sh_mux00_88, :dout] => :i_sh_mux00_88_dout

  instance :i_sh_mux00_74, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts3Width32
  port :i_sh_mux00_74_din0 => [:i_sh_mux00_74, :din0]
  port :sel_lshift00 => [:i_sh_mux00_74, :sel0]
  port :i_sh_mux00_74_din1 => [:i_sh_mux00_74, :din1]
  port :sel_rshiftx00 => [:i_sh_mux00_74, :sel1]
  port :i_sh_mux00_74_din2 => [:i_sh_mux00_74, :din2]
  port :sel_ra00 => [:i_sh_mux00_74, :sel2]
  port [:i_sh_mux00_74, :dout] => :i_sh_mux00_74_dout

  instance :i_sh_mux00_30, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width32
  port :i_sh_mux00_30_din0 => [:i_sh_mux00_30, :din0]
  port :sel_rshift00 => [:i_sh_mux00_30, :sel0]
  port :i_sh_mux00_30_din1 => [:i_sh_mux00_30, :din1]
  port :sel_lshift00 => [:i_sh_mux00_30, :sel1]
  port [:i_sh_mux00_30, :dout] => :i_sh_mux00_30_dout

  instance :i_sh_buf08, ExuEdpDpBuffMacroWidth5
  port :i_sh_buf08_din => [:i_sh_buf08, :din]
  port [:i_sh_buf08, :dout] => :i_sh_buf08_dout

  instance :i_sh_inv08, ExuEdpDpInvMacroStack72cWidth2
  port :i_sh_inv08_din => [:i_sh_inv08, :din]
  port [:i_sh_inv08, :dout] => :i_sh_inv08_dout

  instance :i_sh_mux08_87, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts3Width15
  port :i_sh_mux08_87_din0 => [:i_sh_mux08_87, :din0]
  port :sel_lshift08 => [:i_sh_mux08_87, :sel0]
  port :i_sh_mux08_87_din1 => [:i_sh_mux08_87, :din1]
  port :sel_ra08 => [:i_sh_mux08_87, :sel1]
  port :i_sh_mux08_87_din2 => [:i_sh_mux08_87, :din2]
  port :sel_rax08 => [:i_sh_mux08_87, :sel2]
  port [:i_sh_mux08_87, :dout] => :i_sh_mux08_87_dout

  instance :i_sh_mux08_63, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts3Width32
  port :i_sh_mux08_63_din0 => [:i_sh_mux08_63, :din0]
  port :sel_lshift08 => [:i_sh_mux08_63, :sel0]
  port :i_sh_mux08_63_din1 => [:i_sh_mux08_63, :din1]
  port :sel_rshiftx08 => [:i_sh_mux08_63, :sel1]
  port :i_sh_mux08_63_din2 => [:i_sh_mux08_63, :din2]
  port :sel_ra08 => [:i_sh_mux08_63, :sel2]
  port [:i_sh_mux08_63, :dout] => :i_sh_mux08_63_dout

  instance :i_sh_mux08_21, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width16
  port :i_sh_mux08_21_din0 => [:i_sh_mux08_21, :din0]
  port :sel_rshift08 => [:i_sh_mux08_21, :sel0]
  port :i_sh_mux08_21_din1 => [:i_sh_mux08_21, :din1]
  port :sel_lshift08 => [:i_sh_mux08_21, :sel1]
  port [:i_sh_mux08_21, :dout] => :i_sh_mux08_21_dout

  instance :i_sh_mux08_00, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width8
  port :i_sh_mux08_00_din0 => [:i_sh_mux08_00, :din0]
  port :sel_rshift08 => [:i_sh_mux08_00, :sel0]
  port :i_sh_mux08_00_din1 => [:i_sh_mux08_00, :din1]
  port :i_sh_mux08_00_sel1 => [:i_sh_mux08_00, :sel1]
  port [:i_sh_mux08_00, :dout] => :i_sh_mux08_00_dout

  instance :i_sh_buf16, ExuEdpDpBuffMacroWidth5
  port :i_sh_buf16_din => [:i_sh_buf16, :din]
  port [:i_sh_buf16, :dout] => :i_sh_buf16_dout

  instance :i_sh_inv16, ExuEdpDpInvMacroStack72cWidth2
  port :i_sh_inv16_din => [:i_sh_inv16, :din]
  port [:i_sh_inv16, :dout] => :i_sh_inv16_dout

  instance :i_sh_mux16_86, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts3Width23
  port :i_sh_mux16_86_din0 => [:i_sh_mux16_86, :din0]
  port :sel_lshift16 => [:i_sh_mux16_86, :sel0]
  port :i_sh_mux16_86_din1 => [:i_sh_mux16_86, :din1]
  port :sel_ra16 => [:i_sh_mux16_86, :sel1]
  port :i_sh_mux16_86_din2 => [:i_sh_mux16_86, :din2]
  port :sel_rax16 => [:i_sh_mux16_86, :sel2]
  port [:i_sh_mux16_86, :dout] => :i_sh_mux16_86_dout

  instance :i_sh_mux16_52, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts3Width32
  port :i_sh_mux16_52_din0 => [:i_sh_mux16_52, :din0]
  port :sel_lshift16 => [:i_sh_mux16_52, :sel0]
  port :i_sh_mux16_52_din1 => [:i_sh_mux16_52, :din1]
  port :sel_rshiftx16 => [:i_sh_mux16_52, :sel1]
  port :i_sh_mux16_52_din2 => [:i_sh_mux16_52, :din2]
  port :sel_ra16 => [:i_sh_mux16_52, :sel2]
  port [:i_sh_mux16_52, :dout] => :i_sh_mux16_52_dout

  instance :i_sh_mux16_00, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width16
  port :i_sh_mux16_00_din0 => [:i_sh_mux16_00, :din0]
  port :sel_rshift16 => [:i_sh_mux16_00, :sel0]
  port :i_sh_mux16_00_din1 => [:i_sh_mux16_00, :din1]
  port :i_sh_mux16_00_sel1 => [:i_sh_mux16_00, :sel1]
  port [:i_sh_mux16_00, :dout] => :i_sh_mux16_00_dout

  instance :i_sh_buf24, ExuEdpDpBuffMacroWidth5
  port :i_sh_buf24_din => [:i_sh_buf24, :din]
  port [:i_sh_buf24, :dout] => :i_sh_buf24_dout

  instance :i_sh_inv24, ExuEdpDpInvMacroStack72cWidth2
  port :i_sh_inv24_din => [:i_sh_inv24, :din]
  port [:i_sh_inv24, :dout] => :i_sh_inv24_dout

  instance :i_sh_mux24_85, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts3Width31
  port :i_sh_mux24_85_din0 => [:i_sh_mux24_85, :din0]
  port :sel_lshift24 => [:i_sh_mux24_85, :sel0]
  port :i_sh_mux24_85_din1 => [:i_sh_mux24_85, :din1]
  port :sel_ra24 => [:i_sh_mux24_85, :sel1]
  port :i_sh_mux24_85_din2 => [:i_sh_mux24_85, :din2]
  port :sel_rax24 => [:i_sh_mux24_85, :sel2]
  port [:i_sh_mux24_85, :dout] => :i_sh_mux24_85_dout

  instance :i_sh_mux24_43, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts3Width16
  port :i_sh_mux24_43_din0 => [:i_sh_mux24_43, :din0]
  port :sel_lshift24 => [:i_sh_mux24_43, :sel0]
  port :i_sh_mux24_43_din1 => [:i_sh_mux24_43, :din1]
  port :sel_rshiftx24 => [:i_sh_mux24_43, :sel1]
  port :i_sh_mux24_43_din2 => [:i_sh_mux24_43, :din2]
  port :sel_ra24 => [:i_sh_mux24_43, :sel2]
  port [:i_sh_mux24_43, :dout] => :i_sh_mux24_43_dout

  instance :i_sh_mux24_21, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width16
  port :i_sh_mux24_21_din0 => [:i_sh_mux24_21, :din0]
  port :sel_rshiftx24 => [:i_sh_mux24_21, :sel0]
  port :i_sh_mux24_21_din1 => [:i_sh_mux24_21, :din1]
  port :sel_ra24 => [:i_sh_mux24_21, :sel1]
  port [:i_sh_mux24_21, :dout] => :i_sh_mux24_21_dout

  instance :i_sh_mux24_00, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width8
  port :i_sh_mux24_00_din0 => [:i_sh_mux24_00, :din0]
  port :sel_rshift24 => [:i_sh_mux24_00, :sel0]
  port :i_sh_mux24_00_din1 => [:i_sh_mux24_00, :din1]
  port :i_sh_mux24_00_sel1 => [:i_sh_mux24_00, :sel1]
  port [:i_sh_mux24_00, :dout] => :i_sh_mux24_00_dout

  instance :i_sh_buf32, ExuEdpDpBuffMacroWidth3
  port :i_sh_buf32_din => [:i_sh_buf32, :din]
  port [:i_sh_buf32, :dout] => :i_sh_buf32_dout

  instance :i_sh_inv32, ExuEdpDpInvMacroStack72cWidth1
  port :sh_rs1_63_ => [:i_sh_inv32, :din]
  port [:i_sh_inv32, :dout] => :sh_rs1_32_63

  instance :i_sh_mux32_84, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width39
  port :i_sh_mux32_84_din0 => [:i_sh_mux32_84, :din0]
  port :sel_rax32 => [:i_sh_mux32_84, :sel0]
  port :i_sh_mux32_84_din1 => [:i_sh_mux32_84, :din1]
  port :sel_llx32 => [:i_sh_mux32_84, :sel1]
  port [:i_sh_mux32_84, :dout] => :i_sh_mux32_84_dout

  instance :i_sh_mux32_30, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width32
  port :i_sh_mux32_30_din0 => [:i_sh_mux32_30, :din0]
  port :sel_rshiftx32 => [:i_sh_mux32_30, :sel0]
  port :i_sh_mux32_30_din1 => [:i_sh_mux32_30, :din1]
  port :i_sh_mux32_30_sel1 => [:i_sh_mux32_30, :sel1]
  port [:i_sh_mux32_30, :dout] => :i_sh_mux32_30_dout

  instance :i_sh_buf40, ExuEdpDpBuffMacroWidth3
  port :i_sh_buf40_din => [:i_sh_buf40, :din]
  port [:i_sh_buf40, :dout] => :i_sh_buf40_dout

  instance :i_sh_inv40, ExuEdpDpInvMacroStack72cWidth1
  port :sh_rs1_63_ => [:i_sh_inv40, :din]
  port [:i_sh_inv40, :dout] => :sh_rs1_40_63

  instance :i_sh_mux40_85, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width31
  port :i_sh_mux40_85_din0 => [:i_sh_mux40_85, :din0]
  port :sel_rax40 => [:i_sh_mux40_85, :sel0]
  port :i_sh_mux40_85_din1 => [:i_sh_mux40_85, :din1]
  port :sel_llx40 => [:i_sh_mux40_85, :sel1]
  port [:i_sh_mux40_85, :dout] => :i_sh_mux40_85_dout

  instance :i_sh_mux40_43, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width16
  port :i_sh_mux40_43_din0 => [:i_sh_mux40_43, :din0]
  port :sel_rax40 => [:i_sh_mux40_43, :sel0]
  port :i_sh_mux40_43_din1 => [:i_sh_mux40_43, :din1]
  port :i_sh_mux40_43_sel1 => [:i_sh_mux40_43, :sel1]
  port [:i_sh_mux40_43, :dout] => :i_sh_mux40_43_dout

  instance :i_sh_mux40_20, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width24
  port :i_sh_mux40_20_din0 => [:i_sh_mux40_20, :din0]
  port :sel_rshiftx40 => [:i_sh_mux40_20, :sel0]
  port :i_sh_mux40_20_din1 => [:i_sh_mux40_20, :din1]
  port :i_sh_mux40_20_sel1 => [:i_sh_mux40_20, :sel1]
  port [:i_sh_mux40_20, :dout] => :i_sh_mux40_20_dout

  instance :i_sh_buf48, ExuEdpDpBuffMacroWidth3
  port :i_sh_buf48_din => [:i_sh_buf48, :din]
  port [:i_sh_buf48, :dout] => :i_sh_buf48_dout

  instance :i_sh_inv48, ExuEdpDpInvMacroStack72cWidth1
  port :sh_rs1_63_ => [:i_sh_inv48, :din]
  port [:i_sh_inv48, :dout] => :sh_rs1_48_63

  instance :i_sh_mux48_86, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width23
  port :i_sh_mux48_86_din0 => [:i_sh_mux48_86, :din0]
  port :sel_rax48 => [:i_sh_mux48_86, :sel0]
  port :i_sh_mux48_86_din1 => [:i_sh_mux48_86, :din1]
  port :sel_llx48 => [:i_sh_mux48_86, :sel1]
  port [:i_sh_mux48_86, :dout] => :i_sh_mux48_86_dout

  instance :i_sh_mux48_52, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width32
  port :i_sh_mux48_52_din0 => [:i_sh_mux48_52, :din0]
  port :sel_rax48 => [:i_sh_mux48_52, :sel0]
  port :i_sh_mux48_52_din1 => [:i_sh_mux48_52, :din1]
  port :i_sh_mux48_52_sel1 => [:i_sh_mux48_52, :sel1]
  port [:i_sh_mux48_52, :dout] => :i_sh_mux48_52_dout

  instance :i_sh_mux48_10, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width16
  port :i_sh_mux48_10_din0 => [:i_sh_mux48_10, :din0]
  port :sel_rshiftx48 => [:i_sh_mux48_10, :sel0]
  port :i_sh_mux48_10_din1 => [:i_sh_mux48_10, :din1]
  port :i_sh_mux48_10_sel1 => [:i_sh_mux48_10, :sel1]
  port [:i_sh_mux48_10, :dout] => :i_sh_mux48_10_dout

  instance :i_sh_buf56, ExuEdpDpBuffMacroWidth3
  port :i_sh_buf56_din => [:i_sh_buf56, :din]
  port [:i_sh_buf56, :dout] => :i_sh_buf56_dout

  instance :i_sh_inv56, ExuEdpDpInvMacroStack72cWidth1
  port :sh_rs1_63_ => [:i_sh_inv56, :din]
  port [:i_sh_inv56, :dout] => :sh_rs1_56_63

  instance :i_sh_mux56_87, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width15
  port :i_sh_mux56_87_din0 => [:i_sh_mux56_87, :din0]
  port :sel_rax56 => [:i_sh_mux56_87, :sel0]
  port :i_sh_mux56_87_din1 => [:i_sh_mux56_87, :din1]
  port :sel_llx56 => [:i_sh_mux56_87, :sel1]
  port [:i_sh_mux56_87, :dout] => :i_sh_mux56_87_dout

  instance :i_sh_mux56_61, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width48
  port :i_sh_mux56_61_din0 => [:i_sh_mux56_61, :din0]
  port :sel_rax56 => [:i_sh_mux56_61, :sel0]
  port :i_sh_mux56_61_din1 => [:i_sh_mux56_61, :din1]
  port :i_sh_mux56_61_sel1 => [:i_sh_mux56_61, :sel1]
  port [:i_sh_mux56_61, :dout] => :i_sh_mux56_61_dout

  instance :i_sh_mux56_10, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width8
  port :i_sh_mux56_10_din0 => [:i_sh_mux56_10, :din0]
  port :sel_rshiftx56 => [:i_sh_mux56_10, :sel0]
  port :i_sh_mux56_10_din1 => [:i_sh_mux56_10, :din1]
  port :i_sh_mux56_10_sel1 => [:i_sh_mux56_10, :sel1]
  port [:i_sh_mux56_10, :dout] => :i_sh_mux56_10_dout

  instance :i_sh_sh8_mux5, ExuEdpDpAndMacroDinv16xDnand6xPorts2Width1
  port :i_sh_sh8_mux5_din0 => [:i_sh_sh8_mux5, :din0]
  port :i_sh_sh8_mux5_din1 => [:i_sh_sh8_mux5, :din1]
  port [:i_sh_sh8_mux5, :dout] => :rs2_5

  instance :tst_mux_rep0, ExuEdpDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:tst_mux_rep0, :din]
  port [:tst_mux_rep0, :dout] => :tcu_muxtest_rep0

  instance :i_sh_sh8_mux, ExuEdpDpMuxMacroMuxAodecPorts8Stack72cWidth71
  port :mask_mux00 => [:i_sh_sh8_mux, :din0]
  port :mask_mux08 => [:i_sh_sh8_mux, :din1]
  port :mask_mux16 => [:i_sh_sh8_mux, :din2]
  port :mask_mux24 => [:i_sh_sh8_mux, :din3]
  port :mask_mux32 => [:i_sh_sh8_mux, :din4]
  port :mask_mux40 => [:i_sh_sh8_mux, :din5]
  port :mask_mux48 => [:i_sh_sh8_mux, :din6]
  port :mask_mux56 => [:i_sh_sh8_mux, :din7]
  port :i_sh_sh8_mux_sel => [:i_sh_sh8_mux, :sel]
  port [:i_sh_sh8_mux, :dout] => :i_sh_sh8_mux_dout

  instance :i_sh_sh8_buf, ExuEdpDpBuffMacroStack72cWidth71
  port :sht_by8 => [:i_sh_sh8_buf, :din]
  port [:i_sh_sh8_buf, :dout] => :i_sh_sh8_buf_dout

  instance :i_sh_rs2_inv, ExuEdpDpInvMacroDinv6xWidth3
  port :i_sh_rs2_inv_din => [:i_sh_rs2_inv, :din]
  port [:i_sh_rs2_inv, :dout] => :i_sh_rs2_inv_dout

  instance :i_sh_rs2l_mux, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Width3
  port :i_sh_rs2l_mux_din0 => [:i_sh_rs2l_mux, :din0]
  port :sh_sel_rshift => [:i_sh_rs2l_mux, :sel0]
  port :rs2_ => [:i_sh_rs2l_mux, :din1]
  port :sh_sel_lshift => [:i_sh_rs2l_mux, :sel1]
  port [:i_sh_rs2l_mux, :dout] => :i_sh_rs2l_mux_dout

  instance :i_sh_sh1_mux, ExuEdpDpMuxMacroMuxAodecPorts8Stack72cWidth64
  port :i_sh_sh1_mux_din0 => [:i_sh_sh1_mux, :din0]
  port :i_sh_sh1_mux_din1 => [:i_sh_sh1_mux, :din1]
  port :i_sh_sh1_mux_din2 => [:i_sh_sh1_mux, :din2]
  port :i_sh_sh1_mux_din3 => [:i_sh_sh1_mux, :din3]
  port :i_sh_sh1_mux_din4 => [:i_sh_sh1_mux, :din4]
  port :i_sh_sh1_mux_din5 => [:i_sh_sh1_mux, :din5]
  port :i_sh_sh1_mux_din6 => [:i_sh_sh1_mux, :din6]
  port :i_sh_sh1_mux_din7 => [:i_sh_sh1_mux, :din7]
  port :rs2_mux => [:i_sh_sh1_mux, :sel]
  port [:i_sh_sh1_mux, :dout] => :i_sh_sh1_mux_dout

  instance :i_as_inv_rs2, ExuEdpDpInvMacroStack72cWidth64
  port :i_as_inv_rs2_din => [:i_as_inv_rs2, :din]
  port [:i_as_inv_rs2, :dout] => :i_as_inv_rs2_dout

  instance :i_as_cla, ExuEdpDpClaMacroWidth64
  port :ect_as_cin_e => [:i_as_cla, :cin]
  port :rs1_data_e => [:i_as_cla, :din0]
  port :rs2_data_e_ => [:i_as_cla, :din1]
  port [:i_as_cla, :dout] => :i_as_cla_dout
  port [:i_as_cla, :cout] => :edp_sub_cout64_e

  instance :i_as_cla_clip, ExuEdpDpAndMacroPorts2Stack72cWidth3
  port :i_as_cla_clip_din0 => [:i_as_cla_clip, :din0]
  port :i_as_cla_clip_din1 => [:i_as_cla_clip, :din1]
  port [:i_as_cla_clip, :dout] => :i_as_cla_clip_dout

  instance :i_as_cla_xor, ExuEdpDpXorMacroPorts2Stack72cWidth3
  port :i_as_cla_xor_din0 => [:i_as_cla_xor, :din0]
  port :i_as_cla_xor_din1 => [:i_as_cla_xor, :din1]
  port [:i_as_cla_xor, :dout] => :i_as_cla_xor_dout

  instance :i_as_cla_inc, ExuEdpDpIncrementMacroWidth4
  port :i_as_cla_inc_din => [:i_as_cla_inc, :din]
  port :ect_alignaddress_little_e => [:i_as_cla_inc, :cin]
  port [:i_as_cla_inc, :dout] => :i_as_cla_inc_dout
  port [:i_as_cla_inc, :cout] => :i_as_cla_inc_cout

  instance :i_as_cla_ea, ExuEdpDpClaMacroWidth64
  port :ect_as_cin_e => [:i_as_cla_ea, :cin]
  port :rs1_data_e => [:i_as_cla_ea, :din0]
  port :i_as_cla_ea_din1 => [:i_as_cla_ea, :din1]
  port [:i_as_cla_ea, :dout] => :i_as_cla_ea_dout
  port [:i_as_cla_ea, :cout] => :edp_add_cout64_e

  instance :i_as_buf_ea, ExuEdpDpBuffMacroStack64cWidth64
  port :cla_ea => [:i_as_buf_ea, :din]
  port [:i_as_buf_ea, :dout] => :i_as_buf_ea_dout

  instance :zdt_add, ClDp1Zdt648x
  port :exu_rs1_data_e => [:zdt_add, :din0]
  port :exu_rs2_data_e => [:zdt_add, :din1]
  port :ect_as_cin_e => [:zdt_add, :cin]
  port [:zdt_add, :zdt_z64_] => :zdt_add_zdt_z64_
  port [:zdt_add, :zdt_z32_] => :zdt_add_zdt_z32_

  instance :zdt_sub, ClDp1Zdt648x
  port :exu_rs1_data_e => [:zdt_sub, :din0]
  port :rs2_data_e_ => [:zdt_sub, :din1]
  port :ect_as_cin_e => [:zdt_sub, :cin]
  port [:zdt_sub, :zdt_z64_] => :zdt_sub_zdt_z64_
  port [:zdt_sub, :zdt_z32_] => :zdt_sub_zdt_z32_

  instance :i_asi0_ff, ExuEdpDpMsffMacroStack72cWidth65
  port :in_rngl_cdbus => [:i_asi0_ff, :din]
  port :l2clk => [:i_asi0_ff, :clk]
  port :lsu_asi_clken => [:i_asi0_ff, :en]
  port :se => [:i_asi0_ff, :se]
  port :i_asi0_ff_scanin => [:i_asi0_ff, :scan_in]
  port :siclk => [:i_asi0_ff, :siclk]
  port :soclk => [:i_asi0_ff, :soclk]
  port :pce_ov => [:i_asi0_ff, :pce_ov]
  port :stop => [:i_asi0_ff, :stop]
  port [:i_asi0_ff, :dout] => :i_asi0_ff_dout
  port [:i_asi0_ff, :scan_out] => :i_asi0_ff_scanout

  instance :i_asi_ack_mux, ExuEdpDpMuxMacroMuxAopePorts3Stack72cWidth65
  port :i_asi_ack_mux_din0 => [:i_asi_ack_mux, :din0]
  port :i_asi_ack_mux_din1 => [:i_asi_ack_mux, :din1]
  port :i_asi_ack_mux_din2 => [:i_asi_ack_mux, :din2]
  port :i_asi_ack_mux_sel0 => [:i_asi_ack_mux, :sel0]
  port :i_asi_ack_mux_sel1 => [:i_asi_ack_mux, :sel1]
  port [:i_asi_ack_mux, :dout] => :i_asi_ack_mux_dout

  instance :i_asi1_ff, ExuEdpDpMsffMacroMuxAopePorts7Stack72cWidth65
  port :i_asi1_ff_din0 => [:i_asi1_ff, :din0]
  port :i_asi1_ff_din1 => [:i_asi1_ff, :din1]
  port :i_asi1_ff_din2 => [:i_asi1_ff, :din2]
  port :i_asi1_ff_din3 => [:i_asi1_ff, :din3]
  port :i_asi1_ff_din4 => [:i_asi1_ff, :din4]
  port :rng_ack_data => [:i_asi1_ff, :din5]
  port :edp_rng_in_ff => [:i_asi1_ff, :din6]
  port :i_asi1_ff_sel0 => [:i_asi1_ff, :sel0]
  port :i_asi1_ff_sel1 => [:i_asi1_ff, :sel1]
  port :i_asi1_ff_sel2 => [:i_asi1_ff, :sel2]
  port :i_asi1_ff_sel3 => [:i_asi1_ff, :sel3]
  port :i_asi1_ff_sel4 => [:i_asi1_ff, :sel4]
  port :rml_rng_ack_sel_ctl => [:i_asi1_ff, :sel5]
  port :l2clk => [:i_asi1_ff, :clk]
  port :lsu_asi_clken => [:i_asi1_ff, :en]
  port :se => [:i_asi1_ff, :se]
  port :i_asi1_ff_scanin => [:i_asi1_ff, :scan_in]
  port :siclk => [:i_asi1_ff, :siclk]
  port :soclk => [:i_asi1_ff, :soclk]
  port :pce_ov => [:i_asi1_ff, :pce_ov]
  port :stop => [:i_asi1_ff, :stop]
  port [:i_asi1_ff, :dout] => :i_asi1_ff_dout
  port [:i_asi1_ff, :scan_out] => :i_asi1_ff_scanout

  instance :i_asi1_buf, ExuEdpDpBuffMacroDbuff24xStack72cWidth65
  port :rng_out_ff => [:i_asi1_buf, :din]
  port [:i_asi1_buf, :dout] => :i_asi1_buf_dout

  instance :i_asi_imask_ff, ExuEdpDpMsffMacroStack72cWidth39
  port :i_asi_imask_ff_din => [:i_asi_imask_ff, :din]
  port :l2clk => [:i_asi_imask_ff, :clk]
  port :rml_rng_wt_imask_ctl => [:i_asi_imask_ff, :en]
  port :se => [:i_asi_imask_ff, :se]
  port :i_asi_imask_ff_scanin => [:i_asi_imask_ff, :scan_in]
  port :siclk => [:i_asi_imask_ff, :siclk]
  port :soclk => [:i_asi_imask_ff, :soclk]
  port :pce_ov => [:i_asi_imask_ff, :pce_ov]
  port :stop => [:i_asi_imask_ff, :stop]
  port [:i_asi_imask_ff, :dout] => :i_asi_imask_ff_dout
  port [:i_asi_imask_ff, :scan_out] => :i_asi_imask_ff_scanout

  instance :i_asi_imask_inv, ExuEdpDpInvMacroStack72cWidth7
  port :i_asi_imask_inv_din => [:i_asi_imask_inv, :din]
  port [:i_asi_imask_inv, :dout] => :i_asi_imask_inv_dout

  instance :i_asi_imask_buff, ExuEdpDpBuffMacroStack72cWidth7
  port :i_asi_imask_buff_din => [:i_asi_imask_buff, :din]
  port [:i_asi_imask_buff, :dout] => :i_asi_imask_buff_dout

  instance :i_asi_imask_mux31_30, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Stack72cWidth2
  port :i_asi_imask_mux31_30_din0 => [:i_asi_imask_mux31_30, :din0]
  port :i_asi_imask_mux31_30_sel0 => [:i_asi_imask_mux31_30, :sel0]
  port :i_asi_imask_mux31_30_din1 => [:i_asi_imask_mux31_30, :din1]
  port :i_asi_imask_mux31_30_sel1 => [:i_asi_imask_mux31_30, :sel1]
  port [:i_asi_imask_mux31_30, :dout] => :i_asi_imask_mux31_30_dout

  instance :i_asi_imask_mux29_25, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Stack72cWidth5
  port :i_asi_imask_mux29_25_din0 => [:i_asi_imask_mux29_25, :din0]
  port :i_asi_imask_mux29_25_sel0 => [:i_asi_imask_mux29_25, :sel0]
  port :i_asi_imask_mux29_25_din1 => [:i_asi_imask_mux29_25, :din1]
  port :i_asi_imask_mux29_25_sel1 => [:i_asi_imask_mux29_25, :sel1]
  port [:i_asi_imask_mux29_25, :dout] => :i_asi_imask_mux29_25_dout

  instance :i_asi_imask_mux24_19, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Stack72cWidth6
  port :i_asi_imask_mux24_19_din0 => [:i_asi_imask_mux24_19, :din0]
  port :i_asi_imask_mux24_19_sel0 => [:i_asi_imask_mux24_19, :sel0]
  port :i_asi_imask_mux24_19_din1 => [:i_asi_imask_mux24_19, :din1]
  port :i_asi_imask_mux24_19_sel1 => [:i_asi_imask_mux24_19, :sel1]
  port [:i_asi_imask_mux24_19, :dout] => :i_asi_imask_mux24_19_dout

  instance :i_asi_imask_mux18_14, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Stack72cWidth5
  port :i_asi_imask_mux18_14_din0 => [:i_asi_imask_mux18_14, :din0]
  port :i_asi_imask_mux18_14_sel0 => [:i_asi_imask_mux18_14, :sel0]
  port :i_asi_imask_mux18_14_din1 => [:i_asi_imask_mux18_14, :din1]
  port :i_asi_imask_mux18_14_sel1 => [:i_asi_imask_mux18_14, :sel1]
  port [:i_asi_imask_mux18_14, :dout] => :i_asi_imask_mux18_14_dout

  instance :i_asi_imask_mux13, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Stack72cWidth1
  port :i_asi_imask_mux13_din0 => [:i_asi_imask_mux13, :din0]
  port :i_asi_imask_mux13_sel0 => [:i_asi_imask_mux13, :sel0]
  port :i_asi_imask_mux13_din1 => [:i_asi_imask_mux13, :din1]
  port :i_asi_imask_mux13_sel1 => [:i_asi_imask_mux13, :sel1]
  port [:i_asi_imask_mux13, :dout] => :i_asi_imask_mux13_dout

  instance :i_asi_imask_mux12_5, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Stack72cWidth8
  port :i_asi_imask_mux12_5_din0 => [:i_asi_imask_mux12_5, :din0]
  port :i_asi_imask_mux12_5_sel0 => [:i_asi_imask_mux12_5, :sel0]
  port :i_asi_imask_mux12_5_din1 => [:i_asi_imask_mux12_5, :din1]
  port :i_asi_imask_mux12_5_sel1 => [:i_asi_imask_mux12_5, :sel1]
  port [:i_asi_imask_mux12_5, :dout] => :i_asi_imask_mux12_5_dout

  instance :i_asi_imask_mux4_0, ExuEdpDpMuxMacroBuffselNoneMuxAonpePorts2Stack72cWidth5
  port :i_asi_imask_mux4_0_din0 => [:i_asi_imask_mux4_0, :din0]
  port :i_asi_imask_mux4_0_sel0 => [:i_asi_imask_mux4_0, :sel0]
  port :i_asi_imask_mux4_0_din1 => [:i_asi_imask_mux4_0, :din1]
  port :i_asi_imask_mux4_0_sel1 => [:i_asi_imask_mux4_0, :sel1]
  port [:i_asi_imask_mux4_0, :dout] => :i_asi_imask_mux4_0_dout

  instance :i_asi_ibe_cmp8, ExuEdpDpZeroMacroWidth8
  port :i_asi_ibe_cmp8_din => [:i_asi_ibe_cmp8, :din]
  port [:i_asi_ibe_cmp8, :dout] => :ibe_cmp8_d_

  instance :i_asi_ibe_cmp32, ExuEdpDpCmpMacroWidth32
  port :imask_cmp_data => [:i_asi_ibe_cmp32, :din0]
  port :i_asi_ibe_cmp32_din1 => [:i_asi_ibe_cmp32, :din1]
  port [:i_asi_ibe_cmp32, :dout] => :ibe_cmp32_d

  instance :i_asi_ibe_inv, ExuEdpDpInvMacroStack72cWidth1
  port :ibe_cmp8_d_ => [:i_asi_ibe_inv, :din]
  port [:i_asi_ibe_inv, :dout] => :ibe_cmp8_d

  instance :i_asi_ibe_and, ExuEdpDpAndMacroPorts2Stack72cWidth1
  port :ibe_cmp32_d => [:i_asi_ibe_and, :din0]
  port :ibe_cmp8_d => [:i_asi_ibe_and, :din1]
  port [:i_asi_ibe_and, :dout] => :ibe_trap_d

  instance :i_array_mux1, ExuEdpDpMuxMacroMuxPgdecPorts8Stack72cWidth14
  port :array_upper_data0 => [:i_array_mux1, :din0]
  port :array_upper_data1 => [:i_array_mux1, :din1]
  port :array_upper_data2 => [:i_array_mux1, :din2]
  port :array_upper_data3 => [:i_array_mux1, :din3]
  port :array_upper_data4 => [:i_array_mux1, :din4]
  port :array_upper_data5 => [:i_array_mux1, :din5]
  port :array_upper_data5 => [:i_array_mux1, :din6]
  port :array_upper_data5 => [:i_array_mux1, :din7]
  port :i_array_mux1_sel => [:i_array_mux1, :sel]
  port :tcu_muxtest_rep0 => [:i_array_mux1, :muxtst]
  port :test => [:i_array_mux1, :test]
  port [:i_array_mux1, :dout] => :i_array_mux1_dout

  instance :i_array_mux2, ExuEdpDpMuxMacroMuxAopePorts3Stack72cWidth33
  port :array08_data => [:i_array_mux2, :din0]
  port :array16_data => [:i_array_mux2, :din1]
  port :array32_data => [:i_array_mux2, :din2]
  port :i_array_mux2_sel0 => [:i_array_mux2, :sel0]
  port :i_array_mux2_sel1 => [:i_array_mux2, :sel1]
  port [:i_array_mux2, :dout] => :i_array_mux2_dout

  behavior do
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    exu_gsr_data_m <= cat(rd_ff_m[31..3], addsub_data_m)
    edp_rd_ff_m <= rd_ff_m[63..47]
    exu_trap_number_b <= rd_ff_b[7..0]
    sh_sel_rshift <= shift_sel_e[5]
    sh_sel_lshift <= shift_sel_e[4]
    sh_sel_rax <= shift_sel_e[3]
    sh_sel_ra <= shift_sel_e[2]
    sh_sel_rshiftx <= shift_sel_e[1]
    sh_sel_llx <= shift_sel_e[0]
    exu_address_e <= add_data_e[47..0]
    zint_e <= exu_rs1_data_e[63..55]
    yint_e <= exu_rs1_data_e[43..33]
    xint_e <= exu_rs1_data_e[21..11]
    array_upper_data0 <= cat(lit(0, width: 10), zint_e[8..5])
    array_upper_data1 <= cat(lit(0, width: 8), zint_e[8..5], yint_e[6], xint_e[6])
    array_upper_data2 <= cat(lit(0, width: 6), zint_e[8..5], yint_e[7..6], xint_e[7..6])
    array_upper_data3 <= cat(lit(0, width: 4), zint_e[8..5], yint_e[8..6], xint_e[8..6])
    array_upper_data4 <= cat(lit(0, width: 2), zint_e[8..5], yint_e[9..6], xint_e[9..6])
    array_upper_data5 <= cat(zint_e[8..5], yint_e[10..6], xint_e[10..6])
    array_middle_e <= cat(zint_e[4..1], yint_e[5..2], xint_e[5..2])
    array_lower_e <= cat(zint_e[0], yint_e[1..0], xint_e[1..0])
    array08_data <= cat(lit(0, width: 2), array_upper_e, array_middle_e, array_lower_e)
    array16_data <= cat(lit(0, width: 1), array_upper_e, array_middle_e, array_lower_e, lit(0, width: 1))
    array32_data <= cat(array_upper_e, array_middle_e, array_lower_e, lit(0, width: 2))
    edp_add_data_e_b63 <= add_data_e[63]
    edp_sub_data_e_b63 <= sub_data_e[63]
    edp_sub_data_e_b31 <= sub_data_e[31]
    i_bp_ff_rcc_scanin <= scan_in
    i_bp_ff_rs1_scanin <= i_bp_ff_rcc_scanout
    i_bp_ff_rs2_scanin <= i_bp_ff_rs1_scanout
    i_bp_ff_rs3_scanin <= i_bp_ff_rs2_scanout
    i_rm_ff_m_scanin <= i_bp_ff_rs3_scanout
    i_rm_ff_b_scanin <= i_rm_ff_m_scanout
    i_rm_ff_w_scanin <= i_rm_ff_b_scanout
    i_rm_ff_w_plus1_scanin <= i_rm_ff_w_scanout
    i_rm_ff_w2_scanin <= i_rm_ff_w_plus1_scanout
    i_rm_ff_w2_plus1_scanin <= i_rm_ff_w2_scanout
    i_misc_ff_scanin <= i_rm_ff_w2_plus1_scanout
    i_asi0_ff_scanin <= i_misc_ff_scanout
    i_asi1_ff_scanin <= i_asi0_ff_scanout
    i_asi_imask_ff_scanin <= i_asi1_ff_scanout
    scan_out <= i_asi_imask_ff_scanout
    scan_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= scan_rep0_dout[0]
    siclk <= scan_rep0_dout[1]
    pce_ov <= scan_rep0_dout[2]
    se <= scan_rep0_dout[3]
    i_bp_mux_rs1_early_sel0 <= ect_rs1_early_sel_d[0]
    i_bp_mux_rs1_early_sel1 <= ect_rs1_early_sel_d[1]
    i_bp_mux_rs1_early_sel2 <= ect_rs1_early_sel_d[2]
    i_bp_mux_rs1_early_sel3 <= ect_rs1_early_sel_d[3]
    i_bp_mux_rs1_early_sel4 <= ect_rs1_early_sel_d[4]
    early_rs1_data <= i_bp_mux_rs1_early_dout
    i_bp_ff_rcc_din0 <= cat(lit(0, width: 1).replicate(8), rd_data_e)
    i_bp_ff_rcc_din1 <= cat(lit(0, width: 1).replicate(8), lsu_exu_ld_data_b)
    i_bp_ff_rcc_din2 <= cat(lit(0, width: 1).replicate(8), early_rs1_data)
    i_bp_ff_rcc_sel0 <= ect_rs1_late_sel_d[1]
    i_bp_ff_rcc_sel1 <= ect_rs1_late_sel_d[2]
    i_bp_ff_rcc_sel2 <= ect_rs1_late_sel_d[3]
    rcc_data_e <= i_bp_ff_rcc_dout
    i_bp_ff_rs1_penc_sel0 <= ect_rs1_late_sel_d[0]
    i_bp_ff_rs1_penc_sel1 <= ect_rs1_late_sel_d[1]
    i_bp_ff_rs1_penc_sel2 <= ect_rs1_late_sel_d[2]
    i_bp_ff_rs1_penc_sel3 <= ect_rs1_late_sel_d[3]
    i_bp_ff_rs1_sel0 <= i_bp_ff_rs1_penc_psel1
    i_bp_ff_rs1_sel1 <= i_bp_ff_rs1_penc_psel2
    i_bp_ff_rs1_sel2 <= i_bp_ff_rs1_penc_psel3
    i_bp_ff_rs1_din3 <= irf_rs1_data_d[63..0]
    i_bp_ff_rs1_sel3 <= i_bp_ff_rs1_penc_psel4
    i_bp_ff_rs1_din4 <= cat(lit(0, width: 1).replicate(16), tlu_pc_d, lit(0, width: 2))
    i_bp_ff_rs1_sel4 <= i_bp_ff_rs1_penc_psel0
    rs1_data_e <= i_bp_ff_rs1_dout
    exu_rs1_data_e <= i_bp_buf_rs1_dout
    i_bp_buf_rcc_din <= cat(rcc_data_e[71..64], rcc_data_e[63..0])
    edp_rcc_data_e <= i_bp_buf_rcc_dout[63..0]
    edp_rcc_ecc_e <= i_bp_buf_rcc_dout[71..64]
    i_bp_cmp_rcc_din <= rcc_data_e[63..0]
    i_br_taken_inv_din <= i_bp_cmp_rcc_dout
    i_br_taken_nand1_din0 <= i_bp_cmp_rcc_dout
    i_br_taken_nand23_din0 <= cat(br_taken_nand0, br_taken_nand0)
    i_br_taken_nand23_din1 <= cat(br_taken_nand1, br_taken_nand1)
    exu_br_taken_e1 <= i_br_taken_nand23_dout[0]
    exu_br_taken_e <= i_br_taken_nand23_dout[1]
    i_bp_buf_flag_din <= rcc_data_e[63]
    i_bp_imm_buf_din <= cat(
      dec_inst_d[9], dec_inst_d[10], dec_inst_d[12], dec_inst_d[18], dec_inst_d[21], dec_inst_d[21],
      dec_inst_d[29]
    )
    inst_d_29_buf <= i_bp_imm_buf_dout[0]
    inst_d_21_buf1 <= i_bp_imm_buf_dout[1]
    inst_d_21_buf0 <= i_bp_imm_buf_dout[2]
    inst_d_18_buf <= i_bp_imm_buf_dout[3]
    inst_d_12_buf <= i_bp_imm_buf_dout[4]
    inst_d_10_buf <= i_bp_imm_buf_dout[5]
    inst_d_09_buf <= i_bp_imm_buf_dout[6]
    i_bp_mux_rs2_imm_din0 <= cat(inst_d_21_buf0.replicate(46), dec_inst_d[21..20], dec_inst_d[13..0], lit(0, width: 2))
    i_bp_mux_rs2_imm_sel0 <= ect_rs2_imm_sel_d[0]
    i_bp_mux_rs2_imm_din1 <= cat(inst_d_21_buf1.replicate(40), dec_inst_d[21..0], lit(0, width: 2))
    i_bp_mux_rs2_imm_sel1 <= ect_rs2_imm_sel_d[1]
    i_bp_mux_rs2_imm_din2 <= cat(inst_d_18_buf.replicate(43), dec_inst_d[18..0], lit(0, width: 2))
    i_bp_mux_rs2_imm_sel2 <= ect_rs2_imm_sel_d[2]
    i_bp_mux_rs2_imm_din3 <= cat(inst_d_29_buf.replicate(32), dec_inst_d[29..0], lit(0, width: 2))
    i_bp_mux_rs2_imm_sel3 <= ect_rs2_imm_sel_d[3]
    i_bp_mux_rs2_imm_din4 <= cat(lit(0, width: 1).replicate(32), dec_inst_d[21..0], lit(0, width: 1).replicate(10))
    i_bp_mux_rs2_imm_sel4 <= ect_rs2_imm_sel_d[4]
    i_bp_mux_rs2_imm_din5 <= cat(inst_d_10_buf.replicate(53), dec_inst_d[10..0])
    i_bp_mux_rs2_imm_sel5 <= ect_rs2_imm_sel_d[5]
    i_bp_mux_rs2_imm_din6 <= cat(inst_d_09_buf.replicate(54), dec_inst_d[9..0])
    i_bp_mux_rs2_imm_sel6 <= ect_rs2_imm_sel_d[6]
    i_bp_mux_rs2_imm_din7 <= cat(inst_d_12_buf.replicate(51), dec_inst_d[12..0])
    i_bp_mux_rs2_imm_sel7 <= ect_rs2_imm_sel_d[7]
    imm_rs2_data <= i_bp_mux_rs2_imm_dout
    i_bp_mux_rs2_early_byp_sel0 <= ect_rs2_early_sel_d[0]
    i_bp_mux_rs2_early_byp_sel1 <= ect_rs2_early_sel_d[1]
    i_bp_mux_rs2_early_byp_sel2 <= ect_rs2_early_sel_d[2]
    i_bp_mux_rs2_early_byp_sel3 <= ect_rs2_early_sel_d[3]
    i_bp_mux_rs2_early_byp_sel4 <= ect_rs2_early_sel_d[4]
    early_byp_rs2_data <= i_bp_mux_rs2_early_byp_dout
    i_bp_ff_rs2_din0 <= cat(lit(0, width: 1).replicate(8), imm_rs2_data)
    i_bp_ff_rs2_din1 <= cat(lit(0, width: 1).replicate(8), rd_data_e)
    i_bp_ff_rs2_din2 <= cat(lit(0, width: 1).replicate(8), lsu_exu_ld_data_b)
    i_bp_ff_rs2_din3 <= cat(lit(0, width: 1).replicate(8), early_byp_rs2_data)
    i_bp_ff_rs2_sel0 <= ect_rs2_late_sel_d[0]
    i_bp_ff_rs2_sel1 <= ect_rs2_late_sel_d[1]
    i_bp_ff_rs2_sel2 <= ect_rs2_late_sel_d[2]
    i_bp_ff_rs2_sel3 <= ect_rs2_late_sel_d[3]
    rs2_data_e <= i_bp_ff_rs2_dout
    exu_rs2_data_e <= i_bp_buf_rs2_dout[63..0]
    edp_rs2_ecc_e <= i_bp_buf_rs2_dout[71..64]
    i_bp_mux_rs3_early_sel0 <= ect_rs3_early_sel_d[0]
    i_bp_mux_rs3_early_sel1 <= ect_rs3_early_sel_d[1]
    i_bp_mux_rs3_early_sel2 <= ect_rs3_early_sel_d[2]
    i_bp_mux_rs3_early_sel3 <= ect_rs3_early_sel_d[3]
    i_bp_mux_rs3_early_sel4 <= ect_rs3_early_sel_d[4]
    early_rs3_data <= i_bp_mux_rs3_early_dout
    i_bp_ff_rs3_penc_sel0 <= ect_rs3_late_sel_d[0]
    i_bp_ff_rs3_penc_sel1 <= ect_rs3_late_sel_d[1]
    i_bp_ff_rs3_penc_sel2 <= ect_rs3_late_sel_d[2]
    i_bp_ff_rs3_penc_sel3 <= ect_rs3_late_sel_d[3]
    i_bp_ff_rs3_din0 <= cat(lit(0, width: 1).replicate(8), rd_data_e)
    i_bp_ff_rs3_sel0 <= i_bp_ff_rs3_penc_psel1
    i_bp_ff_rs3_din1 <= cat(lit(0, width: 1).replicate(8), lsu_exu_ld_data_b)
    i_bp_ff_rs3_sel1 <= i_bp_ff_rs3_penc_psel2
    i_bp_ff_rs3_din2 <= cat(lit(0, width: 1).replicate(8), early_rs3_data)
    i_bp_ff_rs3_sel2 <= i_bp_ff_rs3_penc_psel3
    i_bp_ff_rs3_sel3 <= i_bp_ff_rs3_penc_psel4
    i_bp_ff_rs3_din4 <= cat(lit(0, width: 1).replicate(8), lit(0, width: 1).replicate(16), tlu_pc_d, lit(0, width: 2))
    i_bp_ff_rs3_sel4 <= i_bp_ff_rs3_penc_psel0
    rs3_data_e <= i_bp_ff_rs3_dout
    edp_rs3_data_e <= i_bp_buf_rs3_dout[63..0]
    edp_rs3_ecc_e <= i_bp_buf_rs3_dout[71..64]
    wrxx_xor <= i_bp_xor_wrxx_dout
    store_data_e <= i_bp_mux_store_dout
    exu_store_data_e <= i_bp_buf_store_dout
    i_bp_cmp1_din0 <= rs1_data_e[63..32]
    i_bp_cmp1_din1 <= rs2_data_e[63..32]
    i_bp_cmp0_din0 <= cat(rs1_data_e[31..3], lit(0, width: 3))
    i_bp_cmp0_din1 <= cat(rs2_data_e[31..3], lit(0, width: 3))
    i_mask_inv_din <= cat(rs1_x_rs2_cmp_e, ect_pstate_am_e)
    pstate_am_e_ <= i_mask_inv_dout[0]
    rs1_x_rs2_cmp_e_ <= i_mask_inv_dout[2..1]
    i_mask_nand3_din0 <= cat(i_bp_cmp1_dout, ect_pstate_am_e, pstate_am_e_)
    i_mask_nand3_din1 <= cat(i_bp_cmp0_dout, i_bp_cmp0_dout, rs1_x_rs2_cmp_e_[1])
    i_mask_nand3_din2 <= cat(ect_rm_early_sel_e[5], ect_rm_early_sel_e[5], ect_rm_early_sel_e[5])
    edge_l_nand3_ <= i_mask_nand3_dout[0]
    i_mask_nand2_din0 <= cat(edge_lr_nand3__1_1, rs1_x_rs2_cmp_e_[0], edge_l_nand3_)
    i_mask_nand2_din1 <= cat(edge_lr_nand3__0_0, ect_rm_early_sel_e[5], edge_l_nand2_)
    edge_l_sel_e <= i_mask_nand2_dout[0]
    edge_l_nand2_ <= i_mask_nand2_dout[1]
    edge_lr_sel_e <= i_mask_nand2_dout[2]
    i_mbist_cmp0_din0 <= ecc_mbist_write_data_p4.replicate(8)
    exu_mbi_irf_fail_ <= i_mbist_buf_dout
    i_rm_mux_buf_din <= edp_rs3_data_e[47]
    i_rm_mux_early_sel0 <= ect_rm_early_sel_e[0]
    i_rm_mux_early_din1 <= cat(lit(0, width: 1).replicate(31), array_res_e)
    i_rm_mux_early_sel1 <= ect_rm_early_sel_e[1]
    i_rm_mux_early_din2 <= cat(exu_rs1_data_e[0], exu_y_data_e[31..1], lit(0, width: 1).replicate(32))
    i_rm_mux_early_sel2 <= ect_rm_early_sel_e[2]
    i_rm_mux_early_din3 <= cat(rs3_data_e_b47_buf.replicate(17), edp_rs3_data_e[46..0])
    i_rm_mux_early_sel3 <= ect_rm_early_sel_e[3]
    i_rm_mux_early_din4 <= cat(lit(0, width: 1).replicate(32), edp_rs3_data_e[31..0])
    i_rm_mux_early_sel4 <= ect_rm_early_sel_e[4]
    i_rm_mux_early_din5 <= cat(lit(0, width: 1).replicate(56), ect_edge_lrmask_e)
    i_rm_mux_early_din6 <= cat(lit(0, width: 1).replicate(56), ect_edge_lmask_e)
    early_rd_data <= i_rm_mux_early_dout
    i_rm_mux_late_din1 <= cat(add_data_e[63..3], add_clip)
    i_rm_mux_late_sel0 <= ect_rm_late_sel_e[0]
    i_rm_mux_late_sel1 <= ect_rm_late_sel_e[1]
    i_rm_mux_late_sel2 <= ect_rm_late_sel_e[2]
    rd_data_e <= i_rm_mux_late_dout
    i_rm_ff_m_din <= cat(addsub_inc, rd_data_e)
    rd_ff_m <= i_rm_ff_m_dout[63..0]
    addsub_data_m <= i_rm_ff_m_dout[66..64]
    rd_ff_b <= i_rm_ff_b_dout
    i_rm_ff_w_din0 <= mbi_write_data_p1.replicate(8)
    rd_ff_w <= i_rm_ff_w_dout
    edp_rd_ff_w <= i_rm_buf_w_dout
    rd_ff_w_plus1 <= i_rm_ff_w_plus1_dout
    i_rm_ff_w2_din <= cat(ibe_trap_d, ibe_trap_e, lsu_exu_ld_data_b)
    rd_ff_w2 <= i_rm_ff_w2_dout[63..0]
    ibp_m <= i_rm_ff_w2_dout[64]
    ibe_trap_e <= i_rm_ff_w2_dout[65]
    i_rm_buf_w2_din <= cat(ibp_m, rd_ff_w2)
    edp_rd_ff_w2 <= i_rm_buf_w2_dout[63..0]
    exu_ibp_m <= i_rm_buf_w2_dout[64]
    rd_ff_w2_plus1 <= i_rm_ff_w2_plus1_dout
    i_lg_buf_sel_din <= logic_sel_e.replicate(2)
    logic_lsel_e <= i_lg_buf_sel_dout[3..0]
    logic_hsel_e <= i_lg_buf_sel_dout[7..4]
    rs1_data_e_ <= i_lg_inv_rs1_dout
    log_rs2_data_e_ <= i_lg_inv_rs2_dout
    i_lg_nand1_11_din2 <= cat(logic_hsel_e[3].replicate(32), logic_lsel_e[3].replicate(32))
    logical_11_ <= i_lg_nand1_11_dout
    i_lg_nand1_10_din2 <= cat(logic_hsel_e[2].replicate(32), logic_lsel_e[2].replicate(32))
    logical_10_ <= i_lg_nand1_10_dout
    i_lg_nand1_01_din2 <= cat(logic_hsel_e[1].replicate(32), logic_lsel_e[1].replicate(32))
    logical_01_ <= i_lg_nand1_01_dout
    i_lg_nand1_00_din2 <= cat(logic_hsel_e[0].replicate(32), logic_lsel_e[0].replicate(32))
    logical_00_ <= i_lg_nand1_00_dout
    logical_data_e <= i_lg_nand2_dout
    i_lg_buf_data_din <= cat(logical_data_e[63], logical_data_e[31])
    edp_logical_data_e_b31 <= i_lg_buf_data_dout[0]
    edp_logical_data_e_b63 <= i_lg_buf_data_dout[1]
    i_lg_cmp_upper_din <= logical_data_e[63..32]
    i_lg_cmp_lower_din <= logical_data_e[31..0]
    i_misc_ff_din <= cat(add_data_e[63..47], ect_shift_sel_d, ect_logic_sel_d)
    logic_sel_e <= i_misc_ff_dout[3..0]
    shift_sel_e <= i_misc_ff_dout[10..4]
    edp_address_m <= i_misc_ff_dout[27..11]
    sh_rs1_buf <= i_sh_buf_rs1_dout
    i_sh_inv_rs1_din <= cat(rs1_data_e[63], rs1_data_e[31])
    sh_rs1_31_ <= i_sh_inv_rs1_dout[0]
    sh_rs1_63_ <= i_sh_inv_rs1_dout[1]
    i_sh_buf00_din <= cat(sh_sel_rshift, sh_sel_lshift, sh_sel_rshiftx, sh_sel_ra, sh_sel_rax)
    sel_rax00 <= i_sh_buf00_dout[0]
    sel_ra00 <= i_sh_buf00_dout[1]
    sel_rshiftx00 <= i_sh_buf00_dout[2]
    sel_lshift00 <= i_sh_buf00_dout[3]
    sel_rshift00 <= i_sh_buf00_dout[4]
    i_sh_inv00_din <= cat(sh_rs1_63_, sh_rs1_31_)
    sh_rs1_00_31 <= i_sh_inv00_dout[0]
    sh_rs1_00_63 <= i_sh_inv00_dout[1]
    i_sh_mux00_88_din0 <= sh_rs1_buf[63..57]
    i_sh_mux00_88_din1 <= sh_rs1_00_31.replicate(7)
    i_sh_mux00_88_din2 <= sh_rs1_00_63.replicate(7)
    i_sh_mux00_74_din0 <= sh_rs1_buf[56..25]
    i_sh_mux00_74_din1 <= sh_rs1_buf[63..32]
    i_sh_mux00_74_din2 <= sh_rs1_00_31.replicate(32)
    i_sh_mux00_30_din0 <= sh_rs1_buf[31..0]
    i_sh_mux00_30_din1 <= cat(sh_rs1_buf[24..0], lit(0, width: 1).replicate(7))
    i_sh_buf08_din <= cat(sh_sel_rshift, sh_sel_lshift, sh_sel_rshiftx, sh_sel_ra, sh_sel_rax)
    sel_rax08 <= i_sh_buf08_dout[0]
    sel_ra08 <= i_sh_buf08_dout[1]
    sel_rshiftx08 <= i_sh_buf08_dout[2]
    sel_lshift08 <= i_sh_buf08_dout[3]
    sel_rshift08 <= i_sh_buf08_dout[4]
    i_sh_inv08_din <= cat(sh_rs1_63_, sh_rs1_31_)
    sh_rs1_08_31 <= i_sh_inv08_dout[0]
    sh_rs1_08_63 <= i_sh_inv08_dout[1]
    i_sh_mux08_87_din0 <= sh_rs1_buf[55..41]
    i_sh_mux08_87_din1 <= sh_rs1_08_31.replicate(15)
    i_sh_mux08_87_din2 <= sh_rs1_08_63.replicate(15)
    i_sh_mux08_63_din0 <= sh_rs1_buf[40..9]
    i_sh_mux08_63_din1 <= sh_rs1_buf[63..32]
    i_sh_mux08_63_din2 <= sh_rs1_08_31.replicate(32)
    i_sh_mux08_21_din0 <= sh_rs1_buf[31..16]
    i_sh_mux08_21_din1 <= cat(sh_rs1_buf[8..0], lit(0, width: 1).replicate(7))
    i_sh_mux08_00_din0 <= sh_rs1_buf[15..8]
    i_sh_mux08_00_din1 <= lit(0, width: 8)
    i_sh_mux08_00_sel1 <= lit(0, width: 1)
    i_sh_buf16_din <= cat(sh_sel_rshift, sh_sel_lshift, sh_sel_rshiftx, sh_sel_ra, sh_sel_rax)
    sel_rax16 <= i_sh_buf16_dout[0]
    sel_ra16 <= i_sh_buf16_dout[1]
    sel_rshiftx16 <= i_sh_buf16_dout[2]
    sel_lshift16 <= i_sh_buf16_dout[3]
    sel_rshift16 <= i_sh_buf16_dout[4]
    i_sh_inv16_din <= cat(sh_rs1_63_, sh_rs1_31_)
    sh_rs1_16_31 <= i_sh_inv16_dout[0]
    sh_rs1_16_63 <= i_sh_inv16_dout[1]
    i_sh_mux16_86_din0 <= sh_rs1_buf[47..25]
    i_sh_mux16_86_din1 <= sh_rs1_16_31.replicate(23)
    i_sh_mux16_86_din2 <= sh_rs1_16_63.replicate(23)
    i_sh_mux16_52_din0 <= cat(sh_rs1_buf[24..0], lit(0, width: 1).replicate(7))
    i_sh_mux16_52_din1 <= sh_rs1_buf[63..32]
    i_sh_mux16_52_din2 <= sh_rs1_16_31.replicate(32)
    i_sh_mux16_00_din0 <= sh_rs1_buf[31..16]
    i_sh_mux16_00_din1 <= lit(0, width: 16)
    i_sh_mux16_00_sel1 <= lit(0, width: 1)
    i_sh_buf24_din <= cat(sh_sel_rshift, sh_sel_lshift, sh_sel_rshiftx, sh_sel_ra, sh_sel_rax)
    sel_rax24 <= i_sh_buf24_dout[0]
    sel_ra24 <= i_sh_buf24_dout[1]
    sel_rshiftx24 <= i_sh_buf24_dout[2]
    sel_lshift24 <= i_sh_buf24_dout[3]
    sel_rshift24 <= i_sh_buf24_dout[4]
    i_sh_inv24_din <= cat(sh_rs1_63_, sh_rs1_31_)
    sh_rs1_24_31 <= i_sh_inv24_dout[0]
    sh_rs1_24_63 <= i_sh_inv24_dout[1]
    i_sh_mux24_85_din0 <= sh_rs1_buf[39..9]
    i_sh_mux24_85_din1 <= sh_rs1_24_31.replicate(31)
    i_sh_mux24_85_din2 <= sh_rs1_24_63.replicate(31)
    i_sh_mux24_43_din0 <= cat(sh_rs1_buf[8..0], lit(0, width: 1).replicate(7))
    i_sh_mux24_43_din1 <= sh_rs1_buf[63..48]
    i_sh_mux24_43_din2 <= sh_rs1_24_31.replicate(16)
    i_sh_mux24_21_din0 <= sh_rs1_buf[47..32]
    i_sh_mux24_21_din1 <= sh_rs1_24_31.replicate(16)
    i_sh_mux24_00_din0 <= sh_rs1_buf[31..24]
    i_sh_mux24_00_din1 <= lit(0, width: 8)
    i_sh_mux24_00_sel1 <= lit(0, width: 1)
    i_sh_buf32_din <= cat(sh_sel_rshiftx, sh_sel_rax, sh_sel_llx)
    sel_llx32 <= i_sh_buf32_dout[0]
    sel_rax32 <= i_sh_buf32_dout[1]
    sel_rshiftx32 <= i_sh_buf32_dout[2]
    i_sh_mux32_84_din0 <= sh_rs1_32_63.replicate(39)
    i_sh_mux32_84_din1 <= cat(sh_rs1_buf[31..0], lit(0, width: 1).replicate(7))
    i_sh_mux32_30_din0 <= sh_rs1_buf[63..32]
    i_sh_mux32_30_din1 <= lit(0, width: 32)
    i_sh_mux32_30_sel1 <= lit(0, width: 1)
    i_sh_buf40_din <= cat(sh_sel_rshiftx, sh_sel_rax, sh_sel_llx)
    sel_llx40 <= i_sh_buf40_dout[0]
    sel_rax40 <= i_sh_buf40_dout[1]
    sel_rshiftx40 <= i_sh_buf40_dout[2]
    i_sh_mux40_85_din0 <= sh_rs1_40_63.replicate(31)
    i_sh_mux40_85_din1 <= cat(sh_rs1_buf[23..0], lit(0, width: 1).replicate(7))
    i_sh_mux40_43_din0 <= sh_rs1_40_63.replicate(16)
    i_sh_mux40_43_din1 <= lit(0, width: 16)
    i_sh_mux40_43_sel1 <= lit(0, width: 1)
    i_sh_mux40_20_din0 <= sh_rs1_buf[63..40]
    i_sh_mux40_20_din1 <= lit(0, width: 24)
    i_sh_mux40_20_sel1 <= lit(0, width: 1)
    i_sh_buf48_din <= cat(sh_sel_rshiftx, sh_sel_rax, sh_sel_llx)
    sel_llx48 <= i_sh_buf48_dout[0]
    sel_rax48 <= i_sh_buf48_dout[1]
    sel_rshiftx48 <= i_sh_buf48_dout[2]
    i_sh_mux48_86_din0 <= sh_rs1_48_63.replicate(23)
    i_sh_mux48_86_din1 <= cat(sh_rs1_buf[15..0], lit(0, width: 1).replicate(7))
    i_sh_mux48_52_din0 <= sh_rs1_48_63.replicate(32)
    i_sh_mux48_52_din1 <= lit(0, width: 32)
    i_sh_mux48_52_sel1 <= lit(0, width: 1)
    i_sh_mux48_10_din0 <= sh_rs1_buf[63..48]
    i_sh_mux48_10_din1 <= lit(0, width: 16)
    i_sh_mux48_10_sel1 <= lit(0, width: 1)
    i_sh_buf56_din <= cat(sh_sel_rshiftx, sh_sel_rax, sh_sel_llx)
    sel_llx56 <= i_sh_buf56_dout[0]
    sel_rax56 <= i_sh_buf56_dout[1]
    sel_rshiftx56 <= i_sh_buf56_dout[2]
    i_sh_mux56_87_din0 <= sh_rs1_56_63.replicate(15)
    i_sh_mux56_87_din1 <= cat(sh_rs1_buf[7..0], lit(0, width: 1).replicate(7))
    i_sh_mux56_61_din0 <= sh_rs1_56_63.replicate(48)
    i_sh_mux56_61_din1 <= lit(0, width: 48)
    i_sh_mux56_61_sel1 <= lit(0, width: 1)
    i_sh_mux56_10_din0 <= sh_rs1_buf[63..56]
    i_sh_mux56_10_din1 <= lit(0, width: 8)
    i_sh_mux56_10_sel1 <= lit(0, width: 1)
    i_sh_sh8_mux5_din0 <= exu_rs2_data_e[5]
    i_sh_sh8_mux5_din1 <= shift_sel_e[6]
    i_sh_sh8_mux_sel <= cat(rs2_5, exu_rs2_data_e[4..3])
    sht_by8 <= i_sh_sh8_mux_dout
    sht_by8_buf <= i_sh_sh8_buf_dout
    i_sh_rs2_inv_din <= exu_rs2_data_e[2..0]
    rs2_ <= i_sh_rs2_inv_dout
    i_sh_rs2l_mux_din0 <= exu_rs2_data_e[2..0]
    rs2_mux <= i_sh_rs2l_mux_dout
    i_sh_sh1_mux_din0 <= sht_by8_buf[63..0]
    i_sh_sh1_mux_din1 <= sht_by8_buf[64..1]
    i_sh_sh1_mux_din2 <= sht_by8_buf[65..2]
    i_sh_sh1_mux_din3 <= sht_by8_buf[66..3]
    i_sh_sh1_mux_din4 <= sht_by8_buf[67..4]
    i_sh_sh1_mux_din5 <= sht_by8_buf[68..5]
    i_sh_sh1_mux_din6 <= sht_by8_buf[69..6]
    i_sh_sh1_mux_din7 <= sht_by8_buf[70..7]
    shifter_data_e <= i_sh_sh1_mux_dout
    i_as_inv_rs2_din <= rs2_data_e[63..0]
    rs2_data_e_ <= i_as_inv_rs2_dout
    sub_data_e <= i_as_cla_dout
    i_as_cla_clip_din0 <= add_data_e[2..0]
    i_as_cla_clip_din1 <= ect_as_clip_e_.replicate(3)
    add_clip <= i_as_cla_clip_dout
    i_as_cla_xor_din0 <= exu_address_e[2..0]
    i_as_cla_xor_din1 <= ect_alignaddress_little_e.replicate(3)
    addsub_xor <= i_as_cla_xor_dout
    i_as_cla_inc_din <= cat(lit(0, width: 1), addsub_xor)
    addsub_inc <= i_as_cla_inc_dout[2..0]
    i_as_cla_ea_din1 <= rs2_data_e[63..0]
    cla_ea <= i_as_cla_ea_dout
    add_data_e <= i_as_buf_ea_dout
    edp_rng_in_ff <= i_asi0_ff_dout
    i_asi_ack_mux_din0 <= cat(
      edp_rng_in_ff[64], rml_rng_ack_det_vld, lit(1, width: 1), edp_rng_in_ff[61..56],
      lit(0, width: 8), edp_rng_in_ff[47..0]
    )
    i_asi_ack_mux_din1 <= cat(
      lit(60, width: 6), dec_thread_group, rml_rng_ack_cwp_tid, lit(0, width: 8),
      edp_rng_in_ff[47..0]
    )
    i_asi_ack_mux_din2 <= cat(lit(57, width: 6), dec_thread_group, rml_rng_ack_ecc_tid, lit(0, width: 56))
    i_asi_ack_mux_sel0 <= rml_rng_ack_ctl[0]
    i_asi_ack_mux_sel1 <= rml_rng_ack_ctl[1]
    rng_ack_data <= i_asi_ack_mux_dout
    i_asi1_ff_din0 <= cat(lit(0, width: 1).replicate(59), rml_rng_data_out)
    i_asi1_ff_din1 <= cat(lit(0, width: 1).replicate(57), ect_rng_ccr_data)
    i_asi1_ff_din2 <= cat(lit(0, width: 1).replicate(33), rml_rng_y_data)
    i_asi1_ff_din3 <= cat(lit(0, width: 1).replicate(26), asi_inst_mask_reg)
    i_asi1_ff_din4 <= cat(lit(0, width: 1).replicate(57), rml_irf_ecc_data)
    i_asi1_ff_sel0 <= rml_rng_rd_ctl[0]
    i_asi1_ff_sel1 <= rml_rng_rd_ctl[1]
    i_asi1_ff_sel2 <= rml_rng_rd_ctl[2]
    i_asi1_ff_sel3 <= rml_rng_rd_ctl[3]
    i_asi1_ff_sel4 <= rml_rng_rd_ctl[4]
    rng_out_ff <= i_asi1_ff_dout
    exu_rngl_cdbus <= i_asi1_buf_dout
    i_asi_imask_ff_din <= edp_rng_in_ff[38..0]
    asi_inst_mask_reg <= i_asi_imask_ff_dout
    i_asi_imask_inv_din <= asi_inst_mask_reg[38..32]
    inst_mask_sel_ <= i_asi_imask_inv_dout
    i_asi_imask_buff_din <= asi_inst_mask_reg[38..32]
    inst_mask_sel <= i_asi_imask_buff_dout
    i_asi_imask_mux31_30_din0 <= dec_inst_d[31..30]
    i_asi_imask_mux31_30_sel0 <= inst_mask_sel[6]
    i_asi_imask_mux31_30_din1 <= asi_inst_mask_reg[31..30]
    i_asi_imask_mux31_30_sel1 <= inst_mask_sel_[6]
    i_asi_imask_mux29_25_din0 <= dec_inst_d[29..25]
    i_asi_imask_mux29_25_sel0 <= inst_mask_sel[5]
    i_asi_imask_mux29_25_din1 <= asi_inst_mask_reg[29..25]
    i_asi_imask_mux29_25_sel1 <= inst_mask_sel_[5]
    i_asi_imask_mux24_19_din0 <= dec_inst_d[24..19]
    i_asi_imask_mux24_19_sel0 <= inst_mask_sel[4]
    i_asi_imask_mux24_19_din1 <= asi_inst_mask_reg[24..19]
    i_asi_imask_mux24_19_sel1 <= inst_mask_sel_[4]
    i_asi_imask_mux18_14_din0 <= dec_inst_d[18..14]
    i_asi_imask_mux18_14_sel0 <= inst_mask_sel[3]
    i_asi_imask_mux18_14_din1 <= asi_inst_mask_reg[18..14]
    i_asi_imask_mux18_14_sel1 <= inst_mask_sel_[3]
    i_asi_imask_mux13_din0 <= dec_inst_d[13]
    i_asi_imask_mux13_sel0 <= inst_mask_sel[2]
    i_asi_imask_mux13_din1 <= asi_inst_mask_reg[13]
    i_asi_imask_mux13_sel1 <= inst_mask_sel_[2]
    i_asi_imask_mux12_5_din0 <= dec_inst_d[12..5]
    i_asi_imask_mux12_5_sel0 <= inst_mask_sel[1]
    i_asi_imask_mux12_5_din1 <= asi_inst_mask_reg[12..5]
    i_asi_imask_mux12_5_sel1 <= inst_mask_sel_[1]
    i_asi_imask_mux4_0_din0 <= dec_inst_d[4..0]
    i_asi_imask_mux4_0_sel0 <= inst_mask_sel[0]
    i_asi_imask_mux4_0_din1 <= asi_inst_mask_reg[4..0]
    i_asi_imask_mux4_0_sel1 <= inst_mask_sel_[0]
    i_asi_ibe_cmp8_din <= cat(lit(0, width: 1), inst_mask_sel)
    i_asi_ibe_cmp32_din1 <= asi_inst_mask_reg[31..0]
    i_array_mux1_sel <= exu_rs2_data_e[2..0]
    array_upper_e <= i_array_mux1_dout
    i_array_mux2_sel0 <= ect_array_sel_e[0]
    i_array_mux2_sel1 <= ect_array_sel_e[1]
    array_res_e <= i_array_mux2_dout
    rs1_psel <= cat(
      i_bp_ff_rs1_penc_psel4, i_bp_ff_rs1_penc_psel3, i_bp_ff_rs1_penc_psel2, i_bp_ff_rs1_penc_psel1,
      i_bp_ff_rs1_penc_psel0
    )
    edp_br_flag_e <= cat(i_bp_buf_flag_dout, i_bp_cmp_rcc_dout)
    rs3_psel <= cat(
      i_bp_ff_rs3_penc_psel4, i_bp_ff_rs3_penc_psel3, i_bp_ff_rs3_penc_psel2, i_bp_ff_rs3_penc_psel1,
      i_bp_ff_rs3_penc_psel0
    )
    rs1_x_rs2_cmp_e <= cat(i_bp_cmp1_dout, i_bp_cmp0_dout)
    edge_lr_nand3__0_0 <= i_mask_nand3_dout[1]
    edge_lr_nand3__1_1 <= i_mask_nand3_dout[2]
    edge_lr_nand3_ <= cat(edge_lr_nand3__1_1, edge_lr_nand3__0_0)
    cmp_mbi_irf_fail_ <= cat(i_mbist_cmp1_dout, i_mbist_cmp0_dout)
    edp_lg_zdetect_e <= cat(i_lg_cmp_upper_dout, i_lg_cmp_lower_dout)
    mask_mux00 <= cat(i_sh_mux00_88_dout, i_sh_mux00_74_dout, i_sh_mux00_30_dout)
    mask_mux08 <= cat(i_sh_mux08_87_dout, i_sh_mux08_63_dout, i_sh_mux08_21_dout, i_sh_mux08_00_dout)
    mask_mux16 <= cat(i_sh_mux16_86_dout, i_sh_mux16_52_dout, i_sh_mux16_00_dout)
    mask_mux24 <= cat(i_sh_mux24_85_dout, i_sh_mux24_43_dout, i_sh_mux24_21_dout, i_sh_mux24_00_dout)
    mask_mux32 <= cat(i_sh_mux32_84_dout, i_sh_mux32_30_dout)
    mask_mux40 <= cat(i_sh_mux40_85_dout, i_sh_mux40_43_dout, i_sh_mux40_20_dout)
    mask_mux48 <= cat(i_sh_mux48_86_dout, i_sh_mux48_52_dout, i_sh_mux48_10_dout)
    mask_mux56 <= cat(i_sh_mux56_87_dout, i_sh_mux56_61_dout, i_sh_mux56_10_dout)
    i_as_cla_inc_unused_1_1 <= i_as_cla_inc_dout[3]
    i_as_cla_inc_unused <= cat(i_as_cla_inc_unused_1_1, i_as_cla_inc_cout)
    edp_add_zdetect_e_ <= cat(zdt_add_zdt_z64_, zdt_add_zdt_z32_)
    edp_sub_zdetect_e_ <= cat(zdt_sub_zdt_z64_, zdt_sub_zdt_z32_)
    imask_cmp_data <= cat(
      i_asi_imask_mux31_30_dout, i_asi_imask_mux29_25_dout, i_asi_imask_mux24_19_dout,
      i_asi_imask_mux18_14_dout, i_asi_imask_mux13_dout, i_asi_imask_mux12_5_dout,
      i_asi_imask_mux4_0_dout
    )
  end
end
