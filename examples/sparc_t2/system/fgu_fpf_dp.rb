# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fpf_dp.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fpf_dp.v:35 (fixed configuration)
class FguFpfDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fpf_dp"
  end

  input :fad_rs1_fmt_fx1, width: 64
  input :fad_rs2_fmt_fx1, width: 64
  input :fad_rs1_fx1, width: 64
  input :fad_rs2_fx1, width: 64
  input :fad_r1_odd32b_fx1
  input :fad_fsr_tem_fx1_b4
  output :fpf_w1_result_fb, width: 64
  output :fgu_exu_result_fx5, width: 64
  input :fgd_result_fx5, width: 64
  input :fpc_int_res_sel_fx4, width: 5
  input :fpc_vis_cmp_result_fx5, width: 4
  input :fpc_result_sel_fx5, width: 6
  input :fpc_ovf_if_rcout_fx5, width: 2
  input :fpc_ma_fmt_sel_fx4, width: 5
  input :fpc_int_sel_fx5, width: 4
  input :fpc_fconst_sel_fx5, width: 5
  input :fpc_fp_cin00_fx2
  input :fpc_cin00_fx2
  input :fpc_cin16_48_fx2
  input :fpc_cin32_fx2
  input :fpc_prop16_48_fx2
  input :fpc_prop32_fx2
  input :fpc_mle_sel_fx2
  input :fpc_mse_sel_fx2, width: 3
  input :fpc_sign_fx5
  input :fpc_sign_fb
  input :fpc_sp_dest_fx4
  input :fpc_fadd_eac_enable_fx2
  input :fpc_i2f_sel_fx1, width: 2
  input :fpc_rinc_sel_fx5
  input :fpc_qthenan_fx4
  input :fpc_den2nor_sp_fb
  input :fpc_den2nor_dp_fb
  output :fpf_b_gteq_a_fx2, width: 4
  output :fpf_b_eq_a_fx2, width: 4
  output :fpf_hi_aof_fx1
  output :fpf_hi_bof_fx1
  output :fpf_lo_aof_fx1
  output :fpf_lo_bof_fx1
  output :fpf_azf0_fx1
  output :fpf_bzf0_fx1
  output :fpf_aoe0_fx1
  output :fpf_boe0_fx1
  output :fpf_aze0_fx1
  output :fpf_bze0_fx1
  output :fpf_ma_sum_fx4, width: 64
  output :fpf_ma_cout_fx4
  output :fpf_cmp_swap_blta_fx2
  output :fpf_align_sticky_fx4_l
  output :fpf_byte_unsure_x_sp_fx3, width: 2
  output :fpf_byte_unsure_x_dp_fx3, width: 2
  input :fic_norm_eadj_fx5, width: 6
  input :fic_i2f_align_sel_fx2, width: 6
  output :fpf_rs2_cmp_din_fx1, width: 64
  output :fpf_man_se_byte_fx3_b38_32, width: 7
  output :fpf_man_se_byte_fx3_b6_0, width: 7
  output :fgu_cmp_fcc_fx3, width: 2
  output :fgu_cmp_fcc_vld_fx3, width: 4
  input :fac_tlu_flush_fx3
  input :fac_fpx_sp_dest_fx1
  input :fac_fpx_sp_src_fx1
  input :fac_pre_fcc_vld_fx2, width: 4
  input :fac_fcmpe_fx1
  input :fac_rs2_rotate_sel_e, width: 5
  input :fac_i2f_sel_e, width: 2
  input :fac_force_swap_blta_fx1
  input :fac_force_noswap_blta_fx1
  input :main_clken
  input :fgu_mul_result_fx5, width: 64
  input :fpy_fp_result_fx4_b63
  input :fdc_finish_int_early
  input :fdd_result, width: 64
  output :fpf_sa_xor_sb_fx1
  input :fpe_exp_res_fb, width: 11
  input :fpe_align_sel_fx2, width: 6
  output :fpf_rcout_fx5
  output :fpf_rcout_fb
  output :fpf_implied_bit_fx5
  input :fec_w1_ecc_inject_fb, width: 7
  output :fpf_w1_synd_fb, width: 14
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_dectest
  input :tcu_muxtest
  input :tcu_scan_en
  output :scan_out

  wire :stop
  wire :test
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :rs1_cmp_din_fx1, width: 32
  wire :fad_rs20_fx1_b63
  wire :fad_rs20_fx1_b31
  wire :rs2_rotate_sel_fx1, width: 5
  wire :rs2_cmp_din_fx1, width: 64
  wire :rs1_cmp_din_fx1_, width: 64
  wire :fac_force_swap_blta_fx1_
  wire :cmp_bma3_unused, width: 16
  wire :cmp_bma_cout3_fx1
  wire :cmp_bma2_unused, width: 16
  wire :cmp_bma_cout2_fx1
  wire :cmp_bma1_unused, width: 16
  wire :cmp_bma_cout1_fx1
  wire :cmp_bma0_unused, width: 16
  wire :cmp_bma_cout0_fx1
  wire :cmp_eq3_fx1
  wire :cmp_eq2_fx1
  wire :cmp_eq1_fx1
  wire :cmp_eq0_fx1
  wire :cmp_i0_fx1, width: 3
  wire :cmp_eq30_fx1
  wire :cmp_i1_fx1, width: 3
  wire :cmp_swap_blta_fx1
  wire :q_sign_beqa_fx1
  wire :cmp_i3_fx1, width: 2
  wire :cmp_i4_fx1
  wire :cmp_beqa_fx1
  wire :azf_fx1
  wire :bzf_fx1
  wire :bze_fx1
  wire :boe_fx1
  wire :aze_fx1
  wire :aoe_fx1
  wire :fpf_azf0_fx1_
  wire :fpf_bzf0_fx1_
  wire :fac_fpx_sp_src_fx1_
  wire :fad_rs1_fmt_fx1_b62_
  wire :fad_rs2_fmt_fx1_b62_
  wire :rs2_exp_qual1_fx1, width: 3
  wire :rs1_exp_qual1_fx1, width: 3
  wire :rs2_exp_qual0_fx1, width: 3
  wire :rs1_exp_qual0_fx1, width: 3
  wire :i_rs1_snan_src_fx1
  wire :i_rs2_snan_src_fx1
  wire :nan_src_fx1
  wire :snan_src_fx1
  wire :zero_eq_zero_fx1_
  wire :cmp_swap_blta_fx1_
  wire :fcmpe_fx1_
  wire :fpf_rs2_cmp_din_fx1_
  wire :cmp_i7_1_fx1
  wire :cmp_i8_fx1
  wire :cmp_i7_0_fx1
  wire :cmp_blta_fx1
  wire :cmp_bgta_fx1
  wire :fx2_swp_le_scanin
  wire :fx2_swp_le_scanout
  wire :man_le_fx2, width: 64
  wire :fx2_swp_se_scanin
  wire :fx2_swp_se_scanout
  wire :man_se_fx2, width: 64
  wire :fx2_fcc_scanin
  wire :fx2_fcc_scanout
  wire :i2f_sel_fx1, width: 2
  wire :nan_src_fx2
  wire :cmp_blta_fx2
  wire :cmp_bgta_fx2
  wire :zero_eq_zero_fx2_
  wire :fcmpe_fx2_
  wire :snan_src_fx2
  wire :fsr_tem_nvm_fx2
  wire :fcmpe_fx2
  wire :i2f_sel_fx2, width: 4
  wire :sp_dest_fx2
  wire :fcc_fx2, width: 2
  wire :fcmp_nv_trap_fx2_
  wire :fcmpe_nv_trap_fx2_
  wire :v9cmp_nv_trap_fx2
  wire :man_se_byte_fx2, width: 64
  wire :man_se_byte_fx2_, width: 7
  wire :man_se_fx2_, width: 56
  wire :q_man_se_byte_fx2, width: 7
  wire :q_man_se_fx2, width: 56
  wire :asel_i0_fx2, width: 6
  wire :asel_i1_fx2, width: 6
  wire :merged_align_sel_fx2, width: 6
  wire :tcu_muxtest_b_rep0
  wire :man_se_bit_fx2, width: 64
  wire :q2_man_se_fx2, width: 24
  wire :q2_man_se_byte_fx2, width: 7
  wire :man_se_byte_sticky_fx2, width: 53
  wire :byte_unsure_x_sp_fx2, width: 2
  wire :byte_unsure_x_dp_fx2, width: 2
  wire :tcu_muxtest_c_rep0
  wire :man_se_bit_sticky_fx2, width: 14
  wire :add_byte_sticky_fx2_l
  wire :fx3_mle_scanin
  wire :fx3_mle_scanout
  wire :man_le_fx3, width: 64
  wire :fx3_mse_scanin
  wire :fx3_mse_scanout
  wire :man_se_bit_fx3, width: 64
  wire :fx3_fcc_scanin
  wire :fx3_fcc_scanout
  wire :ma_cout_fx3
  wire :prop32_fx3
  wire :align_sticky_fx3_l
  wire :fadd_eac_enable_fx3
  wire :fp_cin00_fx3
  wire :cin00_fx3
  wire :cin16_48_fx3
  wire :cin32_fx3
  wire :prop16_48_fx3
  wire :prop32_fx4
  wire :mle_sel_fx3
  wire :mse_sel_fx3, width: 3
  wire :pre_fcc_vld_fx3, width: 4
  wire :v9cmp_nv_trap_fx3
  wire :add_byte_sticky_fx3_l
  wire :man_se_bit_sticky_fx3, width: 14
  wire :v9cmp_nv_trap_fx3_
  wire :fac_tlu_flush_fx3_
  wire :man_se_bit_fx3_, width: 64
  wire :final_man_le_fx3, width: 64
  wire :tcu_muxtest_d_rep0
  wire :final_man_se_fx3, width: 64
  wire :final_fp_cin00_fx3
  wire :ma16_cout07_fx3
  wire :final_cin16_48_i0_fx3
  wire :ma16_cout47_fx3
  wire :final_cin16_48_i2_fx3
  wire :final_cin16_48_i1_fx3
  wire :final_cin16_48_i3_fx3
  wire :final_cin16_fx3
  wire :final_cin48_fx3
  wire :ma16_sum_fx3, width: 64
  wire :ma16_cout31_unused
  wire :ma16_cout63_unused
  wire :ma64_sum_fx3, width: 64
  wire :fx4_ma64_sum_scanin
  wire :fx4_ma64_sum_scanout
  wire :fx4_ma16_sum_scanin
  wire :fx4_ma16_sum_scanout
  wire :ma16_sum_fx4, width: 64
  wire :final_ma_sum_fx4, width: 64
  wire :ma_sum_quiet_fx4
  wire :fx5_sum_scanin
  wire :fx5_sum_scanout
  wire :ma_sum_fx5, width: 64
  wire :fx5_ma_fmt_sel_scanin
  wire :fx5_ma_fmt_sel_scanout
  wire :int_res_sel_fx5, width: 6
  wire :ma_fmt_sel_fx5, width: 5
  wire :fp_result_fx5_b63
  wire :sp_dest_fx5
  wire :tcu_muxtest_e_rep0
  wire :unnorm_inter_res_fx5, width: 64
  wire :tcu_muxtest_f_rep0
  wire :pad_inc_fx5, width: 29
  wire :tcu_muxtest_g_rep0
  wire :norm_byte_fx5, width: 59
  wire :tcu_muxtest_h_rep0
  wire :norm_bit_fx5, width: 52
  wire :minc_unused, width: 11
  wire :inc_inter_res_fx5, width: 52
  wire :nrd_res_fx5, width: 52
  wire :int_data_fx5, width: 64
  wire :fb_int_fconst_scanin
  wire :fb_int_fconst_scanout
  wire :int_fconst_res_fb, width: 64
  wire :int_result_fx5, width: 64
  wire :int_result0_fx5, width: 64
  wire :q_result_sel_fx5, width: 3
  wire :fb_nrd_scanin
  wire :fb_nrd_scanout
  wire :result_sel_fb, width: 6
  wire :nrd_res_fb, width: 52
  wire :fb_fgd_scanin
  wire :fb_fgd_scanout
  wire :fgd_result_fb, width: 64
  wire :emin_sp_fb
  wire :emin_dp_fb
  wire :tcu_muxtest_i_rep0
  wire :w1_result_fb, width: 64
  wire :w1_synd_fb, width: 14
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :rs1_rotate_din0, width: 32
  wire :rs1_rotate_din1, width: 32
  wire :rs1_rotate_dout, width: 32
  wire :buf_sign_din, width: 2
  wire :buf_sign_dout, width: 2
  wire :rs2_rotate_din0, width: 64
  wire :rs2_rotate_sel0
  wire :rs2_rotate_din1, width: 64
  wire :rs2_rotate_sel1
  wire :rs2_rotate_din2, width: 64
  wire :rs2_rotate_sel2
  wire :rs2_rotate_sel3
  wire :rs2_rotate_dout, width: 64
  wire :buf_rs2_rotate_dout, width: 64
  wire :inv_rs1_din, width: 64
  wire :inv_rs1_dout, width: 64
  wire :cmp_bma3_cin
  wire :cmp_bma3_din0, width: 16
  wire :cmp_bma3_din1, width: 16
  wire :cmp_bma3_dout, width: 16
  wire :cmp_bma2_cin
  wire :cmp_bma2_din0, width: 16
  wire :cmp_bma2_din1, width: 16
  wire :cmp_bma2_dout, width: 16
  wire :cmp_bma1_cin
  wire :cmp_bma1_din0, width: 16
  wire :cmp_bma1_din1, width: 16
  wire :cmp_bma1_dout, width: 16
  wire :cmp_bma0_cin
  wire :cmp_bma0_din0, width: 16
  wire :cmp_bma0_din1, width: 16
  wire :cmp_bma0_dout, width: 16
  wire :cmp_eq3_din0, width: 16
  wire :cmp_eq3_din1, width: 16
  wire :cmp_eq2_din0, width: 16
  wire :cmp_eq2_din1, width: 16
  wire :cmp_eq1_din0, width: 16
  wire :cmp_eq1_din1, width: 16
  wire :cmp_eq0_din0, width: 16
  wire :cmp_eq0_din1, width: 16
  wire :cmp_i0_din0, width: 3
  wire :cmp_i0_din1, width: 3
  wire :cmp_i0_dout, width: 3
  wire :cmp_i1_din0, width: 4
  wire :cmp_i1_din1, width: 4
  wire :cmp_i1_din2, width: 4
  wire :cmp_i1_din3, width: 4
  wire :cmp_i1_dout, width: 4
  wire :cmp_i2_din0
  wire :cmp_i2_din1
  wire :cmp_i3_din0, width: 2
  wire :cmp_i3_din1, width: 2
  wire :cmp_i3_dout, width: 2
  wire :cmp_i4_din0, width: 2
  wire :cmp_i4_din1, width: 2
  wire :cmp_i4_din2, width: 2
  wire :cmp_i4_din3, width: 2
  wire :cmp_i4_dout, width: 2
  wire :hi_aof_din0, width: 32
  wire :hi_aof_din1, width: 32
  wire :hi_bof_din0, width: 32
  wire :hi_bof_din1, width: 32
  wire :lo_aof_din0, width: 32
  wire :lo_aof_din1, width: 32
  wire :lo_bof_din0, width: 32
  wire :lo_bof_din1, width: 32
  wire :azf_din, width: 64
  wire :bzf_din, width: 64
  wire :buff_cmp_din, width: 7
  wire :buff_cmp_dout, width: 7
  wire :inv_zf_din, width: 6
  wire :inv_zf_dout, width: 6
  wire :cmp_i5a_din0, width: 6
  wire :cmp_i5a_din1, width: 6
  wire :cmp_i5a_dout, width: 6
  wire :aoe_din0, width: 12
  wire :aoe_din1, width: 12
  wire :boe_din0, width: 12
  wire :boe_din1, width: 12
  wire :cmp_i5b_din0, width: 8
  wire :cmp_i5b_din1, width: 8
  wire :cmp_i5b_dout, width: 8
  wire :aze_din, width: 12
  wire :bze_din, width: 12
  wire :cmp_i6_din, width: 3
  wire :cmp_i6_dout, width: 3
  wire :cmp_i7_din0, width: 3
  wire :cmp_i7_din1, width: 3
  wire :cmp_i7_dout, width: 3
  wire :cmp_i8_din0, width: 2
  wire :cmp_i8_din1, width: 2
  wire :cmp_i8_dout, width: 2
  wire :fx2_swp_le_dout, width: 64
  wire :fx2_swp_se_sel0
  wire :fx2_swp_se_dout, width: 64
  wire :fx2_fcc_din, width: 29
  wire :fx2_fcc_dout, width: 29
  wire :cmp_fcc_din0, width: 2
  wire :cmp_fcc_din1, width: 2
  wire :cmp_fcc_dout, width: 2
  wire :cmp_i10_din0, width: 3
  wire :cmp_i10_din1, width: 3
  wire :cmp_i10_din2, width: 3
  wire :cmp_i10_din3, width: 3
  wire :cmp_i10_dout, width: 3
  wire :inv_i2f_din, width: 63
  wire :inv_i2f_dout, width: 63
  wire :mux_i2f_din0, width: 63
  wire :mux_i2f_sel0
  wire :mux_i2f_din1, width: 63
  wire :mux_i2f_sel1
  wire :mux_i2f_dout, width: 63
  wire :asel_din0, width: 18
  wire :asel_din1, width: 18
  wire :asel_dout, width: 18
  wire :abyte_din1, width: 64
  wire :abyte_din2, width: 64
  wire :abyte_din3, width: 64
  wire :abyte_din4, width: 64
  wire :abyte_din5, width: 64
  wire :abyte_din6, width: 64
  wire :abyte_din7, width: 64
  wire :abyte_sel, width: 3
  wire :abyte_dout, width: 64
  wire :abit_din1, width: 64
  wire :abit_din2, width: 64
  wire :abit_din3, width: 64
  wire :abit_din4, width: 64
  wire :abit_din5, width: 64
  wire :abit_din6, width: 64
  wire :abit_din7, width: 64
  wire :abit_sel, width: 3
  wire :abit_dout, width: 64
  wire :and_abyte_sticky_din0, width: 31
  wire :and_abyte_sticky_din1, width: 31
  wire :and_abyte_sticky_dout, width: 31
  wire :abyte_sticky_din0, width: 57
  wire :abyte_sticky_din1, width: 57
  wire :abyte_sticky_din2, width: 57
  wire :abyte_sticky_din3, width: 57
  wire :abyte_sticky_din4, width: 57
  wire :abyte_sticky_din5, width: 57
  wire :abyte_sticky_din6, width: 57
  wire :abyte_sticky_din7, width: 57
  wire :abyte_sticky_sel, width: 3
  wire :abyte_sticky_dout, width: 57
  wire :abit_sticky_din0, width: 14
  wire :abit_sticky_din1, width: 14
  wire :abit_sticky_din2, width: 14
  wire :abit_sticky_din3, width: 14
  wire :abit_sticky_din4, width: 14
  wire :abit_sticky_din5, width: 14
  wire :abit_sticky_din6, width: 14
  wire :abit_sticky_din7, width: 14
  wire :abit_sticky_sel, width: 3
  wire :abit_sticky_dout, width: 14
  wire :cmp_byte_sticky_din, width: 64
  wire :fx3_mle_dout, width: 64
  wire :fx3_mse_dout, width: 64
  wire :fx3_fcc_din, width: 54
  wire :fx3_fcc_dout, width: 54
  wire :cmp_i12_din, width: 2
  wire :cmp_i12_dout, width: 2
  wire :cmp_i11_din1, width: 4
  wire :cmp_i11_din2, width: 4
  wire :cmp_i11_dout, width: 4
  wire :inv_mse_dout, width: 64
  wire :mux_mle_din0, width: 64
  wire :mux_mle_dout, width: 64
  wire :mux_mse_din0, width: 64
  wire :mux_mse_din1, width: 64
  wire :mux_mse_sel0
  wire :mux_mse_sel1
  wire :mux_mse_sel2
  wire :mux_mse_dout, width: 64
  wire :cmp_bit_sticky_din0, width: 16
  wire :cmp_bit_sticky_din1, width: 16
  wire :nand_final_cin16_48_din0, width: 6
  wire :nand_final_cin16_48_din1, width: 6
  wire :nand_final_cin16_48_dout, width: 6
  wire :ma16_0_din0, width: 16
  wire :ma16_0_din1, width: 16
  wire :ma16_0_dout, width: 16
  wire :ma16_1_din0, width: 16
  wire :ma16_1_din1, width: 16
  wire :ma16_1_dout, width: 16
  wire :ma16_2_din0, width: 16
  wire :ma16_2_din1, width: 16
  wire :ma16_2_dout, width: 16
  wire :ma16_3_din0, width: 16
  wire :ma16_3_din1, width: 16
  wire :ma16_3_dout, width: 16
  wire :ma64_dout, width: 64
  wire :fx4_ma64_sum_dout, width: 64
  wire :fx4_ma16_sum_dout, width: 64
  wire :mux_ma_sum_dout, width: 64
  wire :qthenan_din0
  wire :qthenan_dout
  wire :fx5_sum_din, width: 64
  wire :fx5_sum_dout, width: 64
  wire :fx5_ma_fmt_sel_din, width: 14
  wire :fx5_ma_fmt_sel_dout, width: 14
  wire :ma_fmt_din0, width: 64
  wire :ma_fmt_din1, width: 64
  wire :ma_fmt_din3, width: 64
  wire :ma_fmt_din4, width: 64
  wire :ma_fmt_din5, width: 64
  wire :ma_fmt_din6, width: 64
  wire :ma_fmt_sel0
  wire :ma_fmt_sel1
  wire :ma_fmt_sel2
  wire :ma_fmt_sel3
  wire :ma_fmt_sel4
  wire :ma_fmt_dout, width: 64
  wire :ma_fmt_pad_din0, width: 29
  wire :ma_fmt_pad_din1, width: 29
  wire :ma_fmt_pad_din2, width: 29
  wire :ma_fmt_pad_din3, width: 29
  wire :ma_fmt_pad_din4, width: 29
  wire :ma_fmt_pad_din5, width: 29
  wire :ma_fmt_pad_din6, width: 29
  wire :ma_fmt_pad_din7, width: 29
  wire :ma_fmt_pad_sel1
  wire :ma_fmt_pad_sel2
  wire :ma_fmt_pad_sel3
  wire :ma_fmt_pad_sel4
  wire :ma_fmt_pad_sel5
  wire :ma_fmt_pad_dout, width: 29
  wire :nbyte_din0, width: 59
  wire :nbyte_din1, width: 59
  wire :nbyte_din2, width: 59
  wire :nbyte_din3, width: 59
  wire :nbyte_din4, width: 59
  wire :nbyte_din5, width: 59
  wire :nbyte_din6, width: 59
  wire :nbyte_din7, width: 59
  wire :nbyte_sel, width: 3
  wire :nbyte_dout, width: 59
  wire :nbit_din0, width: 52
  wire :nbit_din1, width: 52
  wire :nbit_din2, width: 52
  wire :nbit_din3, width: 52
  wire :nbit_din4, width: 52
  wire :nbit_din5, width: 52
  wire :nbit_din6, width: 52
  wire :nbit_din7, width: 52
  wire :nbit_sel, width: 3
  wire :nbit_dout, width: 52
  wire :minc_din, width: 64
  wire :minc_cin
  wire :minc_dout, width: 64
  wire :minc_cout
  wire :mux_nrd_dout, width: 52
  wire :idata_din0, width: 64
  wire :idata_din1, width: 64
  wire :idata_din2, width: 64
  wire :idata_sel0
  wire :idata_sel1
  wire :idata_sel2
  wire :idata_sel3
  wire :idata_dout, width: 64
  wire :fb_int_fconst_din0, width: 64
  wire :fb_int_fconst_din1, width: 64
  wire :fb_int_fconst_din2, width: 64
  wire :fb_int_fconst_din3, width: 64
  wire :fb_int_fconst_din4, width: 64
  wire :fb_int_fconst_sel0
  wire :fb_int_fconst_sel1
  wire :fb_int_fconst_sel2
  wire :fb_int_fconst_sel3
  wire :fb_int_fconst_sel4
  wire :fb_int_fconst_dout, width: 64
  wire :exu_res_sel0
  wire :exu_res_sel1
  wire :exu_res_din2, width: 64
  wire :exu_res_sel2
  wire :exu_res_din3, width: 64
  wire :exu_res_sel3
  wire :exu_res_din4, width: 64
  wire :exu_res_sel4
  wire :exu_res_sel5
  wire :exu_res_dout, width: 64
  wire :buf_exu_res0_dout, width: 64
  wire :buf_exu_res1_dout, width: 64
  wire :sel_res_din0, width: 2
  wire :sel_res_din1, width: 2
  wire :sel_res_sel1
  wire :sel_res_dout, width: 2
  wire :fb_nrd_din, width: 58
  wire :fb_nrd_dout, width: 58
  wire :fb_fgd_dout, width: 64
  wire :or_min_din0, width: 2
  wire :or_min_din1, width: 2
  wire :or_min_dout, width: 2
  wire :fb_res_din0, width: 64
  wire :fb_res_din2, width: 64
  wire :fb_res_din3, width: 64
  wire :fb_res_din4, width: 64
  wire :fb_res_din5, width: 64
  wire :fb_res_din6, width: 64
  wire :fb_res_sel0
  wire :fb_res_sel1
  wire :fb_res_sel2
  wire :fb_res_sel3
  wire :fb_res_sel4
  wire :fb_res_sel5
  wire :fb_res_dout, width: 64
  wire :buf_w1_result_dout, width: 64
  wire :ecc_s1e7_din, width: 32
  wire :ecc_s1e7_dout
  wire :ecc_s1e8_din, width: 32
  wire :ecc_s1e8_dout
  wire :ecc_s1e9_din, width: 32
  wire :ecc_s1e9_dout
  wire :ecc_s1e10_din, width: 16
  wire :ecc_s1e10_dout
  wire :ecc_s1e11_din, width: 16
  wire :ecc_s1e11_dout
  wire :ecc_s1e12_din, width: 8
  wire :ecc_s1e12_dout
  wire :ecc_s1e13_din, width: 32
  wire :ecc_s1e13_dout
  wire :buf_ecce_din, width: 7
  wire :buf_ecce_dout, width: 7
  wire :ecc_s1o0_din, width: 32
  wire :ecc_s1o0_dout
  wire :ecc_s1o1_din, width: 32
  wire :ecc_s1o1_dout
  wire :ecc_s1o2_din, width: 32
  wire :ecc_s1o2_dout
  wire :ecc_s1o3_din, width: 16
  wire :ecc_s1o3_dout
  wire :ecc_s1o4_din, width: 16
  wire :ecc_s1o4_dout
  wire :ecc_s1o5_din, width: 8
  wire :ecc_s1o5_dout
  wire :ecc_s1o6_din, width: 32
  wire :ecc_s1o6_dout
  wire :buf_ecco_din, width: 7
  wire :buf_ecco_dout, width: 7
  wire :i2f_sel_fx2_1_0, width: 2
  wire :i2f_sel_fx2_3_2, width: 2
  wire :int_res_sel_fx5_0_0
  wire :int_res_sel_fx5_5_1, width: 5
  wire :minc_unused_9_0, width: 10
  wire :q_result_sel_fx5_0_0
  wire :q_result_sel_fx5_2_2

  instance :test_rep0, FguFpfDpBuffMacroDbuff32xRep1Width4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :rs1_rotate, FguFpfDpMuxMacroMuxPgpePorts2Width32
  port :rs1_rotate_din0 => [:rs1_rotate, :din0]
  port :rs1_rotate_din1 => [:rs1_rotate, :din1]
  port :fad_r1_odd32b_fx1 => [:rs1_rotate, :sel0]
  port [:rs1_rotate, :dout] => :rs1_rotate_dout

  instance :buf_sign, FguFpfDpBuffMacroWidth2
  port :buf_sign_din => [:buf_sign, :din]
  port [:buf_sign, :dout] => :buf_sign_dout

  instance :rs2_rotate, FguFpfDpMuxMacroDmux6xMuxAonpePorts4Width64
  port :rs2_rotate_din0 => [:rs2_rotate, :din0]
  port :rs2_rotate_sel0 => [:rs2_rotate, :sel0]
  port :rs2_rotate_din1 => [:rs2_rotate, :din1]
  port :rs2_rotate_sel1 => [:rs2_rotate, :sel1]
  port :rs2_rotate_din2 => [:rs2_rotate, :din2]
  port :rs2_rotate_sel2 => [:rs2_rotate, :sel2]
  port :fad_rs2_fx1 => [:rs2_rotate, :din3]
  port :rs2_rotate_sel3 => [:rs2_rotate, :sel3]
  port [:rs2_rotate, :dout] => :rs2_rotate_dout

  instance :buf_rs2_rotate, FguFpfDpBuffMacroWidth64
  port :rs2_cmp_din_fx1 => [:buf_rs2_rotate, :din]
  port [:buf_rs2_rotate, :dout] => :buf_rs2_rotate_dout

  instance :inv_rs1, FguFpfDpInvMacroWidth64
  port :inv_rs1_din => [:inv_rs1, :din]
  port [:inv_rs1, :dout] => :inv_rs1_dout

  instance :cmp_bma3, FguFpfDpClaMacroWidth16
  port :cmp_bma3_cin => [:cmp_bma3, :cin]
  port :cmp_bma3_din0 => [:cmp_bma3, :din0]
  port :cmp_bma3_din1 => [:cmp_bma3, :din1]
  port [:cmp_bma3, :dout] => :cmp_bma3_dout
  port [:cmp_bma3, :cout] => :cmp_bma_cout3_fx1

  instance :cmp_bma2, FguFpfDpClaMacroWidth16
  port :cmp_bma2_cin => [:cmp_bma2, :cin]
  port :cmp_bma2_din0 => [:cmp_bma2, :din0]
  port :cmp_bma2_din1 => [:cmp_bma2, :din1]
  port [:cmp_bma2, :dout] => :cmp_bma2_dout
  port [:cmp_bma2, :cout] => :cmp_bma_cout2_fx1

  instance :cmp_bma1, FguFpfDpClaMacroWidth16
  port :cmp_bma1_cin => [:cmp_bma1, :cin]
  port :cmp_bma1_din0 => [:cmp_bma1, :din0]
  port :cmp_bma1_din1 => [:cmp_bma1, :din1]
  port [:cmp_bma1, :dout] => :cmp_bma1_dout
  port [:cmp_bma1, :cout] => :cmp_bma_cout1_fx1

  instance :cmp_bma0, FguFpfDpClaMacroWidth16
  port :cmp_bma0_cin => [:cmp_bma0, :cin]
  port :cmp_bma0_din0 => [:cmp_bma0, :din0]
  port :cmp_bma0_din1 => [:cmp_bma0, :din1]
  port [:cmp_bma0, :dout] => :cmp_bma0_dout
  port [:cmp_bma0, :cout] => :cmp_bma_cout0_fx1

  instance :cmp_eq3, FguFpfDpCmpMacroWidth16
  port :cmp_eq3_din0 => [:cmp_eq3, :din0]
  port :cmp_eq3_din1 => [:cmp_eq3, :din1]
  port [:cmp_eq3, :dout] => :cmp_eq3_fx1

  instance :cmp_eq2, FguFpfDpCmpMacroWidth16
  port :cmp_eq2_din0 => [:cmp_eq2, :din0]
  port :cmp_eq2_din1 => [:cmp_eq2, :din1]
  port [:cmp_eq2, :dout] => :cmp_eq2_fx1

  instance :cmp_eq1, FguFpfDpCmpMacroWidth16
  port :cmp_eq1_din0 => [:cmp_eq1, :din0]
  port :cmp_eq1_din1 => [:cmp_eq1, :din1]
  port [:cmp_eq1, :dout] => :cmp_eq1_fx1

  instance :cmp_eq0, FguFpfDpCmpMacroWidth16
  port :cmp_eq0_din0 => [:cmp_eq0, :din0]
  port :cmp_eq0_din1 => [:cmp_eq0, :din1]
  port [:cmp_eq0, :dout] => :cmp_eq0_fx1

  instance :cmp_i0, FguFpfDpNorMacroPorts2Width3
  port :cmp_i0_din0 => [:cmp_i0, :din0]
  port :cmp_i0_din1 => [:cmp_i0, :din1]
  port [:cmp_i0, :dout] => :cmp_i0_dout

  instance :cmp_i1, FguFpfDpNandMacroPorts4Width4
  port :cmp_i1_din0 => [:cmp_i1, :din0]
  port :cmp_i1_din1 => [:cmp_i1, :din1]
  port :cmp_i1_din2 => [:cmp_i1, :din2]
  port :cmp_i1_din3 => [:cmp_i1, :din3]
  port [:cmp_i1, :dout] => :cmp_i1_dout

  instance :cmp_i2, FguFpfDpXnorMacroPorts2Width1
  port :cmp_i2_din0 => [:cmp_i2, :din0]
  port :cmp_i2_din1 => [:cmp_i2, :din1]
  port [:cmp_i2, :dout] => :q_sign_beqa_fx1

  instance :div_i1, FguFpfDpInvMacroWidth1
  port :q_sign_beqa_fx1 => [:div_i1, :din]
  port [:div_i1, :dout] => :fpf_sa_xor_sb_fx1

  instance :cmp_i3, FguFpfDpOrMacroPorts2Width2
  port :cmp_i3_din0 => [:cmp_i3, :din0]
  port :cmp_i3_din1 => [:cmp_i3, :din1]
  port [:cmp_i3, :dout] => :cmp_i3_dout

  instance :cmp_i4, FguFpfDpAndMacroPorts4Width2
  port :cmp_i4_din0 => [:cmp_i4, :din0]
  port :cmp_i4_din1 => [:cmp_i4, :din1]
  port :cmp_i4_din2 => [:cmp_i4, :din2]
  port :cmp_i4_din3 => [:cmp_i4, :din3]
  port [:cmp_i4, :dout] => :cmp_i4_dout

  instance :hi_aof, FguFpfDpCmpMacroWidth32
  port :hi_aof_din0 => [:hi_aof, :din0]
  port :hi_aof_din1 => [:hi_aof, :din1]
  port [:hi_aof, :dout] => :fpf_hi_aof_fx1

  instance :hi_bof, FguFpfDpCmpMacroWidth32
  port :hi_bof_din0 => [:hi_bof, :din0]
  port :hi_bof_din1 => [:hi_bof, :din1]
  port [:hi_bof, :dout] => :fpf_hi_bof_fx1

  instance :lo_aof, FguFpfDpCmpMacroWidth32
  port :lo_aof_din0 => [:lo_aof, :din0]
  port :lo_aof_din1 => [:lo_aof, :din1]
  port [:lo_aof, :dout] => :fpf_lo_aof_fx1

  instance :lo_bof, FguFpfDpCmpMacroWidth32
  port :lo_bof_din0 => [:lo_bof, :din0]
  port :lo_bof_din1 => [:lo_bof, :din1]
  port [:lo_bof, :dout] => :fpf_lo_bof_fx1

  instance :azf, FguFpfDpZeroMacroWidth64
  port :azf_din => [:azf, :din]
  port [:azf, :dout] => :azf_fx1

  instance :bzf, FguFpfDpZeroMacroWidth64
  port :bzf_din => [:bzf, :din]
  port [:bzf, :dout] => :bzf_fx1

  instance :buff_cmp, FguFpfDpBuffMacroWidth7
  port :buff_cmp_din => [:buff_cmp, :din]
  port [:buff_cmp, :dout] => :buff_cmp_dout

  instance :inv_zf, FguFpfDpInvMacroWidth6
  port :inv_zf_din => [:inv_zf, :din]
  port [:inv_zf, :dout] => :inv_zf_dout

  instance :cmp_i5a, FguFpfDpOrMacroPorts2Width6
  port :cmp_i5a_din0 => [:cmp_i5a, :din0]
  port :cmp_i5a_din1 => [:cmp_i5a, :din1]
  port [:cmp_i5a, :dout] => :cmp_i5a_dout

  instance :aoe, FguFpfDpCmpMacroWidth12
  port :aoe_din0 => [:aoe, :din0]
  port :aoe_din1 => [:aoe, :din1]
  port [:aoe, :dout] => :aoe_fx1

  instance :boe, FguFpfDpCmpMacroWidth12
  port :boe_din0 => [:boe, :din0]
  port :boe_din1 => [:boe, :din1]
  port [:boe, :dout] => :boe_fx1

  instance :cmp_i5b, FguFpfDpAndMacroPorts2Width8
  port :cmp_i5b_din0 => [:cmp_i5b, :din0]
  port :cmp_i5b_din1 => [:cmp_i5b, :din1]
  port [:cmp_i5b, :dout] => :cmp_i5b_dout

  instance :aze, FguFpfDpZeroMacroWidth12
  port :aze_din => [:aze, :din]
  port [:aze, :dout] => :aze_fx1

  instance :bze, FguFpfDpZeroMacroWidth12
  port :bze_din => [:bze, :din]
  port [:bze, :dout] => :bze_fx1

  instance :nan, FguFpfDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :fpf_aoe0_fx1 => [:nan, :din0]
  port :fpf_azf0_fx1_ => [:nan, :sel0]
  port :fpf_boe0_fx1 => [:nan, :din1]
  port :fpf_bzf0_fx1_ => [:nan, :sel1]
  port [:nan, :dout] => :nan_src_fx1

  instance :qnan, FguFpfDpMuxMacroBuffselNoneMuxAonpePorts2Width1
  port :fpf_azf0_fx1_ => [:qnan, :din0]
  port :i_rs1_snan_src_fx1 => [:qnan, :sel0]
  port :fpf_bzf0_fx1_ => [:qnan, :din1]
  port :i_rs2_snan_src_fx1 => [:qnan, :sel1]
  port [:qnan, :dout] => :snan_src_fx1

  instance :twozeros, FguFpfDpNandMacroPorts4Width1
  port :fpf_azf0_fx1 => [:twozeros, :din0]
  port :fpf_bzf0_fx1 => [:twozeros, :din1]
  port :fpf_aze0_fx1 => [:twozeros, :din2]
  port :fpf_bze0_fx1 => [:twozeros, :din3]
  port [:twozeros, :dout] => :zero_eq_zero_fx1_

  instance :cmp_i6, FguFpfDpInvMacroWidth3
  port :cmp_i6_din => [:cmp_i6, :din]
  port [:cmp_i6, :dout] => :cmp_i6_dout

  instance :cmp_i7, FguFpfDpNandMacroPorts2Width3
  port :cmp_i7_din0 => [:cmp_i7, :din0]
  port :cmp_i7_din1 => [:cmp_i7, :din1]
  port [:cmp_i7, :dout] => :cmp_i7_dout

  instance :cmp_i8, FguFpfDpNorMacroPorts2Width2
  port :cmp_i8_din0 => [:cmp_i8, :din0]
  port :cmp_i8_din1 => [:cmp_i8, :din1]
  port [:cmp_i8, :dout] => :cmp_i8_dout

  instance :fx2_swp_le, FguFpfDpMsffMacroMuxAopePorts2Width64
  port :fad_rs1_fmt_fx1 => [:fx2_swp_le, :din0]
  port :fad_rs2_fmt_fx1 => [:fx2_swp_le, :din1]
  port :cmp_swap_blta_fx1 => [:fx2_swp_le, :sel0]
  port :l2clk => [:fx2_swp_le, :clk]
  port :main_clken => [:fx2_swp_le, :en]
  port :se => [:fx2_swp_le, :se]
  port :fx2_swp_le_scanin => [:fx2_swp_le, :scan_in]
  port :siclk => [:fx2_swp_le, :siclk]
  port :soclk => [:fx2_swp_le, :soclk]
  port :pce_ov => [:fx2_swp_le, :pce_ov]
  port :stop => [:fx2_swp_le, :stop]
  port [:fx2_swp_le, :dout] => :fx2_swp_le_dout
  port [:fx2_swp_le, :scan_out] => :fx2_swp_le_scanout

  instance :fx2_swp_se, FguFpfDpMsffMacroMuxAopePorts3Width64
  port :fpf_rs2_cmp_din_fx1 => [:fx2_swp_se, :din0]
  port :fad_rs2_fmt_fx1 => [:fx2_swp_se, :din1]
  port :fad_rs1_fmt_fx1 => [:fx2_swp_se, :din2]
  port :fx2_swp_se_sel0 => [:fx2_swp_se, :sel0]
  port :cmp_swap_blta_fx1 => [:fx2_swp_se, :sel1]
  port :l2clk => [:fx2_swp_se, :clk]
  port :main_clken => [:fx2_swp_se, :en]
  port :se => [:fx2_swp_se, :se]
  port :fx2_swp_se_scanin => [:fx2_swp_se, :scan_in]
  port :siclk => [:fx2_swp_se, :siclk]
  port :soclk => [:fx2_swp_se, :soclk]
  port :pce_ov => [:fx2_swp_se, :pce_ov]
  port :stop => [:fx2_swp_se, :stop]
  port [:fx2_swp_se, :dout] => :fx2_swp_se_dout
  port [:fx2_swp_se, :scan_out] => :fx2_swp_se_scanout

  instance :fx2_fcc, FguFpfDpMsffMacroWidth29
  port :fx2_fcc_din => [:fx2_fcc, :din]
  port :l2clk => [:fx2_fcc, :clk]
  port :main_clken => [:fx2_fcc, :en]
  port :se => [:fx2_fcc, :se]
  port :fx2_fcc_scanin => [:fx2_fcc, :scan_in]
  port :siclk => [:fx2_fcc, :siclk]
  port :soclk => [:fx2_fcc, :soclk]
  port :pce_ov => [:fx2_fcc, :pce_ov]
  port :stop => [:fx2_fcc, :stop]
  port [:fx2_fcc, :dout] => :fx2_fcc_dout
  port [:fx2_fcc, :scan_out] => :fx2_fcc_scanout

  instance :cmp_fcc, FguFpfDpMuxMacroBuffselNoneMuxAonpePorts2Width2
  port :cmp_fcc_din0 => [:cmp_fcc, :din0]
  port :zero_eq_zero_fx2_ => [:cmp_fcc, :sel0]
  port :cmp_fcc_din1 => [:cmp_fcc, :din1]
  port :zero_eq_zero_fx2_ => [:cmp_fcc, :sel1]
  port [:cmp_fcc, :dout] => :cmp_fcc_dout

  instance :cmp_i10, FguFpfDpNandMacroPorts4Width3
  port :cmp_i10_din0 => [:cmp_i10, :din0]
  port :cmp_i10_din1 => [:cmp_i10, :din1]
  port :cmp_i10_din2 => [:cmp_i10, :din2]
  port :cmp_i10_din3 => [:cmp_i10, :din3]
  port [:cmp_i10, :dout] => :cmp_i10_dout

  instance :inv_i2f, FguFpfDpInvMacroWidth63
  port :inv_i2f_din => [:inv_i2f, :din]
  port [:inv_i2f, :dout] => :inv_i2f_dout

  instance :mux_i2f, FguFpfDpMuxMacroDmux6xMuxAonpePorts2Width63
  port :mux_i2f_din0 => [:mux_i2f, :din0]
  port :mux_i2f_sel0 => [:mux_i2f, :sel0]
  port :mux_i2f_din1 => [:mux_i2f, :din1]
  port :mux_i2f_sel1 => [:mux_i2f, :sel1]
  port [:mux_i2f, :dout] => :mux_i2f_dout

  instance :asel, FguFpfDpNandMacroPorts2Width18
  port :asel_din0 => [:asel, :din0]
  port :asel_din1 => [:asel, :din1]
  port [:asel, :dout] => :asel_dout

  instance :muxtest_b_rep0, FguFpfDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:muxtest_b_rep0, :din]
  port [:muxtest_b_rep0, :dout] => :tcu_muxtest_b_rep0

  instance :abyte, FguFpfDpMuxMacroMuxPgdecPorts8Width64
  port :man_se_fx2 => [:abyte, :din0]
  port :abyte_din1 => [:abyte, :din1]
  port :abyte_din2 => [:abyte, :din2]
  port :abyte_din3 => [:abyte, :din3]
  port :abyte_din4 => [:abyte, :din4]
  port :abyte_din5 => [:abyte, :din5]
  port :abyte_din6 => [:abyte, :din6]
  port :abyte_din7 => [:abyte, :din7]
  port :abyte_sel => [:abyte, :sel]
  port :tcu_muxtest_b_rep0 => [:abyte, :muxtst]
  port :test => [:abyte, :test]
  port [:abyte, :dout] => :abyte_dout

  instance :abit, FguFpfDpMuxMacroMuxAodecPorts8Width64
  port :man_se_byte_fx2 => [:abit, :din0]
  port :abit_din1 => [:abit, :din1]
  port :abit_din2 => [:abit, :din2]
  port :abit_din3 => [:abit, :din3]
  port :abit_din4 => [:abit, :din4]
  port :abit_din5 => [:abit, :din5]
  port :abit_din6 => [:abit, :din6]
  port :abit_din7 => [:abit, :din7]
  port :abit_sel => [:abit, :sel]
  port [:abit, :dout] => :abit_dout

  instance :and_abyte_sticky, FguFpfDpAndMacroPorts2Width31
  port :and_abyte_sticky_din0 => [:and_abyte_sticky, :din0]
  port :and_abyte_sticky_din1 => [:and_abyte_sticky, :din1]
  port [:and_abyte_sticky, :dout] => :and_abyte_sticky_dout

  instance :abyte_sticky, FguFpfDpMuxMacroMuxAodecPorts8Width57
  port :abyte_sticky_din0 => [:abyte_sticky, :din0]
  port :abyte_sticky_din1 => [:abyte_sticky, :din1]
  port :abyte_sticky_din2 => [:abyte_sticky, :din2]
  port :abyte_sticky_din3 => [:abyte_sticky, :din3]
  port :abyte_sticky_din4 => [:abyte_sticky, :din4]
  port :abyte_sticky_din5 => [:abyte_sticky, :din5]
  port :abyte_sticky_din6 => [:abyte_sticky, :din6]
  port :abyte_sticky_din7 => [:abyte_sticky, :din7]
  port :abyte_sticky_sel => [:abyte_sticky, :sel]
  port [:abyte_sticky, :dout] => :abyte_sticky_dout

  instance :muxtest_c_rep0, FguFpfDpBuffMacroDbuff32xWidth1
  port :tcu_muxtest => [:muxtest_c_rep0, :din]
  port [:muxtest_c_rep0, :dout] => :tcu_muxtest_c_rep0

  instance :abit_sticky, FguFpfDpMuxMacroMuxPgdecPorts8Width14
  port :abit_sticky_din0 => [:abit_sticky, :din0]
  port :abit_sticky_din1 => [:abit_sticky, :din1]
  port :abit_sticky_din2 => [:abit_sticky, :din2]
  port :abit_sticky_din3 => [:abit_sticky, :din3]
  port :abit_sticky_din4 => [:abit_sticky, :din4]
  port :abit_sticky_din5 => [:abit_sticky, :din5]
  port :abit_sticky_din6 => [:abit_sticky, :din6]
  port :abit_sticky_din7 => [:abit_sticky, :din7]
  port :abit_sticky_sel => [:abit_sticky, :sel]
  port :tcu_muxtest_c_rep0 => [:abit_sticky, :muxtst]
  port :test => [:abit_sticky, :test]
  port [:abit_sticky, :dout] => :abit_sticky_dout

  instance :cmp_byte_sticky, FguFpfDpZeroMacroWidth64
  port :cmp_byte_sticky_din => [:cmp_byte_sticky, :din]
  port [:cmp_byte_sticky, :dout] => :add_byte_sticky_fx2_l

  instance :fx3_mle, FguFpfDpMsffMacroWidth64
  port :man_le_fx2 => [:fx3_mle, :din]
  port :l2clk => [:fx3_mle, :clk]
  port :main_clken => [:fx3_mle, :en]
  port :se => [:fx3_mle, :se]
  port :fx3_mle_scanin => [:fx3_mle, :scan_in]
  port :siclk => [:fx3_mle, :siclk]
  port :soclk => [:fx3_mle, :soclk]
  port :pce_ov => [:fx3_mle, :pce_ov]
  port :stop => [:fx3_mle, :stop]
  port [:fx3_mle, :dout] => :fx3_mle_dout
  port [:fx3_mle, :scan_out] => :fx3_mle_scanout

  instance :fx3_mse, FguFpfDpMsffMacroWidth64
  port :man_se_bit_fx2 => [:fx3_mse, :din]
  port :l2clk => [:fx3_mse, :clk]
  port :main_clken => [:fx3_mse, :en]
  port :se => [:fx3_mse, :se]
  port :fx3_mse_scanin => [:fx3_mse, :scan_in]
  port :siclk => [:fx3_mse, :siclk]
  port :soclk => [:fx3_mse, :soclk]
  port :pce_ov => [:fx3_mse, :pce_ov]
  port :stop => [:fx3_mse, :stop]
  port [:fx3_mse, :dout] => :fx3_mse_dout
  port [:fx3_mse, :scan_out] => :fx3_mse_scanout

  instance :fx3_fcc, FguFpfDpMsffMacroWidth54
  port :fx3_fcc_din => [:fx3_fcc, :din]
  port :l2clk => [:fx3_fcc, :clk]
  port :main_clken => [:fx3_fcc, :en]
  port :se => [:fx3_fcc, :se]
  port :fx3_fcc_scanin => [:fx3_fcc, :scan_in]
  port :siclk => [:fx3_fcc, :siclk]
  port :soclk => [:fx3_fcc, :soclk]
  port :pce_ov => [:fx3_fcc, :pce_ov]
  port :stop => [:fx3_fcc, :stop]
  port [:fx3_fcc, :dout] => :fx3_fcc_dout
  port [:fx3_fcc, :scan_out] => :fx3_fcc_scanout

  instance :cmp_i12, FguFpfDpInvMacroWidth2
  port :cmp_i12_din => [:cmp_i12, :din]
  port [:cmp_i12, :dout] => :cmp_i12_dout

  instance :cmp_i11, FguFpfDpAndMacroPorts3Width4
  port :pre_fcc_vld_fx3 => [:cmp_i11, :din0]
  port :cmp_i11_din1 => [:cmp_i11, :din1]
  port :cmp_i11_din2 => [:cmp_i11, :din2]
  port [:cmp_i11, :dout] => :cmp_i11_dout

  instance :inv_mse, FguFpfDpInvMacroWidth64
  port :man_se_bit_fx3 => [:inv_mse, :din]
  port [:inv_mse, :dout] => :inv_mse_dout

  instance :mux_mle, FguFpfDpMuxMacroMuxPgpePorts2Width64
  port :mux_mle_din0 => [:mux_mle, :din0]
  port :man_le_fx3 => [:mux_mle, :din1]
  port :mle_sel_fx3 => [:mux_mle, :sel0]
  port [:mux_mle, :dout] => :mux_mle_dout

  instance :muxtest_d_rep0, FguFpfDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:muxtest_d_rep0, :din]
  port [:muxtest_d_rep0, :dout] => :tcu_muxtest_d_rep0

  instance :mux_mse, FguFpfDpMuxMacroMuxPgpePorts4Width64
  port :mux_mse_din0 => [:mux_mse, :din0]
  port :mux_mse_din1 => [:mux_mse, :din1]
  port :man_se_bit_fx3_ => [:mux_mse, :din2]
  port :man_se_bit_fx3 => [:mux_mse, :din3]
  port :mux_mse_sel0 => [:mux_mse, :sel0]
  port :mux_mse_sel1 => [:mux_mse, :sel1]
  port :mux_mse_sel2 => [:mux_mse, :sel2]
  port :tcu_muxtest_d_rep0 => [:mux_mse, :muxtst]
  port :test => [:mux_mse, :test]
  port [:mux_mse, :dout] => :mux_mse_dout

  instance :cmp_bit_sticky, FguFpfDpCmpMacroWidth16
  port :cmp_bit_sticky_din0 => [:cmp_bit_sticky, :din0]
  port :cmp_bit_sticky_din1 => [:cmp_bit_sticky, :din1]
  port [:cmp_bit_sticky, :dout] => :align_sticky_fx3_l

  instance :eac, FguFpfDpOrMacroPorts2Width1
  port :fp_cin00_fx3 => [:eac, :din0]
  port :align_sticky_fx3_l => [:eac, :din1]
  port [:eac, :dout] => :final_fp_cin00_fx3

  instance :nand_final_cin16_48, FguFpfDpNandMacroPorts2Width6
  port :nand_final_cin16_48_din0 => [:nand_final_cin16_48, :din0]
  port :nand_final_cin16_48_din1 => [:nand_final_cin16_48, :din1]
  port [:nand_final_cin16_48, :dout] => :nand_final_cin16_48_dout

  instance :ma16_0, FguFpfDpClaMacroWidth16
  port :cin00_fx3 => [:ma16_0, :cin]
  port :ma16_0_din0 => [:ma16_0, :din0]
  port :ma16_0_din1 => [:ma16_0, :din1]
  port [:ma16_0, :dout] => :ma16_0_dout
  port [:ma16_0, :cout] => :ma16_cout07_fx3

  instance :ma16_1, FguFpfDpClaMacroWidth16
  port :final_cin16_fx3 => [:ma16_1, :cin]
  port :ma16_1_din0 => [:ma16_1, :din0]
  port :ma16_1_din1 => [:ma16_1, :din1]
  port [:ma16_1, :dout] => :ma16_1_dout
  port [:ma16_1, :cout] => :ma16_cout31_unused

  instance :ma16_2, FguFpfDpClaMacroWidth16
  port :cin32_fx3 => [:ma16_2, :cin]
  port :ma16_2_din0 => [:ma16_2, :din0]
  port :ma16_2_din1 => [:ma16_2, :din1]
  port [:ma16_2, :dout] => :ma16_2_dout
  port [:ma16_2, :cout] => :ma16_cout47_fx3

  instance :ma16_3, FguFpfDpClaMacroWidth16
  port :final_cin48_fx3 => [:ma16_3, :cin]
  port :ma16_3_din0 => [:ma16_3, :din0]
  port :ma16_3_din1 => [:ma16_3, :din1]
  port [:ma16_3, :dout] => :ma16_3_dout
  port [:ma16_3, :cout] => :ma16_cout63_unused

  instance :ma64, FguFpfDpClaMacroWidth64
  port :final_fp_cin00_fx3 => [:ma64, :cin]
  port :final_man_se_fx3 => [:ma64, :din0]
  port :final_man_le_fx3 => [:ma64, :din1]
  port [:ma64, :dout] => :ma64_dout
  port [:ma64, :cout] => :ma_cout_fx3

  instance :fx4_ma64_sum, FguFpfDpMsffMacroWidth64
  port :ma64_sum_fx3 => [:fx4_ma64_sum, :din]
  port :l2clk => [:fx4_ma64_sum, :clk]
  port :main_clken => [:fx4_ma64_sum, :en]
  port :se => [:fx4_ma64_sum, :se]
  port :fx4_ma64_sum_scanin => [:fx4_ma64_sum, :scan_in]
  port :siclk => [:fx4_ma64_sum, :siclk]
  port :soclk => [:fx4_ma64_sum, :soclk]
  port :pce_ov => [:fx4_ma64_sum, :pce_ov]
  port :stop => [:fx4_ma64_sum, :stop]
  port [:fx4_ma64_sum, :dout] => :fx4_ma64_sum_dout
  port [:fx4_ma64_sum, :scan_out] => :fx4_ma64_sum_scanout

  instance :fx4_ma16_sum, FguFpfDpMsffMacroWidth64
  port :ma16_sum_fx3 => [:fx4_ma16_sum, :din]
  port :l2clk => [:fx4_ma16_sum, :clk]
  port :main_clken => [:fx4_ma16_sum, :en]
  port :se => [:fx4_ma16_sum, :se]
  port :fx4_ma16_sum_scanin => [:fx4_ma16_sum, :scan_in]
  port :siclk => [:fx4_ma16_sum, :siclk]
  port :soclk => [:fx4_ma16_sum, :soclk]
  port :pce_ov => [:fx4_ma16_sum, :pce_ov]
  port :stop => [:fx4_ma16_sum, :stop]
  port [:fx4_ma16_sum, :dout] => :fx4_ma16_sum_dout
  port [:fx4_ma16_sum, :scan_out] => :fx4_ma16_sum_scanout

  instance :mux_ma_sum, FguFpfDpMuxMacroMuxPgpePorts2Width64
  port :fpf_ma_sum_fx4 => [:mux_ma_sum, :din0]
  port :ma16_sum_fx4 => [:mux_ma_sum, :din1]
  port :prop32_fx4 => [:mux_ma_sum, :sel0]
  port [:mux_ma_sum, :dout] => :mux_ma_sum_dout

  instance :qthenan, FguFpfDpOrMacroPorts2Width1
  port :qthenan_din0 => [:qthenan, :din0]
  port :fpc_qthenan_fx4 => [:qthenan, :din1]
  port [:qthenan, :dout] => :qthenan_dout

  instance :fx5_sum, FguFpfDpMsffMacroWidth64
  port :fx5_sum_din => [:fx5_sum, :din]
  port :l2clk => [:fx5_sum, :clk]
  port :main_clken => [:fx5_sum, :en]
  port :se => [:fx5_sum, :se]
  port :fx5_sum_scanin => [:fx5_sum, :scan_in]
  port :siclk => [:fx5_sum, :siclk]
  port :soclk => [:fx5_sum, :soclk]
  port :pce_ov => [:fx5_sum, :pce_ov]
  port :stop => [:fx5_sum, :stop]
  port [:fx5_sum, :dout] => :fx5_sum_dout
  port [:fx5_sum, :scan_out] => :fx5_sum_scanout

  instance :fx5_ma_fmt_sel, FguFpfDpMsffMacroWidth14
  port :fx5_ma_fmt_sel_din => [:fx5_ma_fmt_sel, :din]
  port :l2clk => [:fx5_ma_fmt_sel, :clk]
  port :main_clken => [:fx5_ma_fmt_sel, :en]
  port :se => [:fx5_ma_fmt_sel, :se]
  port :fx5_ma_fmt_sel_scanin => [:fx5_ma_fmt_sel, :scan_in]
  port :siclk => [:fx5_ma_fmt_sel, :siclk]
  port :soclk => [:fx5_ma_fmt_sel, :soclk]
  port :pce_ov => [:fx5_ma_fmt_sel, :pce_ov]
  port :stop => [:fx5_ma_fmt_sel, :stop]
  port [:fx5_ma_fmt_sel, :dout] => :fx5_ma_fmt_sel_dout
  port [:fx5_ma_fmt_sel, :scan_out] => :fx5_ma_fmt_sel_scanout

  instance :muxtest_e_rep0, FguFpfDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:muxtest_e_rep0, :din]
  port [:muxtest_e_rep0, :dout] => :tcu_muxtest_e_rep0

  instance :ma_fmt, FguFpfDpMuxMacroMuxPgpePorts7Width64
  port :ma_fmt_din0 => [:ma_fmt, :din0]
  port :ma_fmt_din1 => [:ma_fmt, :din1]
  port :ma_sum_fx5 => [:ma_fmt, :din2]
  port :ma_fmt_din3 => [:ma_fmt, :din3]
  port :ma_fmt_din4 => [:ma_fmt, :din4]
  port :ma_fmt_din5 => [:ma_fmt, :din5]
  port :ma_fmt_din6 => [:ma_fmt, :din6]
  port :ma_fmt_sel0 => [:ma_fmt, :sel0]
  port :ma_fmt_sel1 => [:ma_fmt, :sel1]
  port :ma_fmt_sel2 => [:ma_fmt, :sel2]
  port :ma_fmt_sel3 => [:ma_fmt, :sel3]
  port :ma_fmt_sel4 => [:ma_fmt, :sel4]
  port :fp_result_fx5_b63 => [:ma_fmt, :sel5]
  port :tcu_muxtest_e_rep0 => [:ma_fmt, :muxtst]
  port :test => [:ma_fmt, :test]
  port [:ma_fmt, :dout] => :ma_fmt_dout

  instance :muxtest_f_rep0, FguFpfDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:muxtest_f_rep0, :din]
  port [:muxtest_f_rep0, :dout] => :tcu_muxtest_f_rep0

  instance :ma_fmt_pad, FguFpfDpMuxMacroMuxPgpePorts8Width29
  port :ma_fmt_pad_din0 => [:ma_fmt_pad, :din0]
  port :ma_fmt_pad_din1 => [:ma_fmt_pad, :din1]
  port :ma_fmt_pad_din2 => [:ma_fmt_pad, :din2]
  port :ma_fmt_pad_din3 => [:ma_fmt_pad, :din3]
  port :ma_fmt_pad_din4 => [:ma_fmt_pad, :din4]
  port :ma_fmt_pad_din5 => [:ma_fmt_pad, :din5]
  port :ma_fmt_pad_din6 => [:ma_fmt_pad, :din6]
  port :ma_fmt_pad_din7 => [:ma_fmt_pad, :din7]
  port :sp_dest_fx5 => [:ma_fmt_pad, :sel0]
  port :ma_fmt_pad_sel1 => [:ma_fmt_pad, :sel1]
  port :ma_fmt_pad_sel2 => [:ma_fmt_pad, :sel2]
  port :ma_fmt_pad_sel3 => [:ma_fmt_pad, :sel3]
  port :ma_fmt_pad_sel4 => [:ma_fmt_pad, :sel4]
  port :ma_fmt_pad_sel5 => [:ma_fmt_pad, :sel5]
  port :fp_result_fx5_b63 => [:ma_fmt_pad, :sel6]
  port :tcu_muxtest_f_rep0 => [:ma_fmt_pad, :muxtst]
  port :test => [:ma_fmt_pad, :test]
  port [:ma_fmt_pad, :dout] => :ma_fmt_pad_dout

  instance :muxtest_g_rep0, FguFpfDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:muxtest_g_rep0, :din]
  port [:muxtest_g_rep0, :dout] => :tcu_muxtest_g_rep0

  instance :nbyte, FguFpfDpMuxMacroMuxPgdecPorts8Width59
  port :nbyte_din0 => [:nbyte, :din0]
  port :nbyte_din1 => [:nbyte, :din1]
  port :nbyte_din2 => [:nbyte, :din2]
  port :nbyte_din3 => [:nbyte, :din3]
  port :nbyte_din4 => [:nbyte, :din4]
  port :nbyte_din5 => [:nbyte, :din5]
  port :nbyte_din6 => [:nbyte, :din6]
  port :nbyte_din7 => [:nbyte, :din7]
  port :nbyte_sel => [:nbyte, :sel]
  port :tcu_muxtest_g_rep0 => [:nbyte, :muxtst]
  port :test => [:nbyte, :test]
  port [:nbyte, :dout] => :nbyte_dout

  instance :muxtest_h_rep0, FguFpfDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:muxtest_h_rep0, :din]
  port [:muxtest_h_rep0, :dout] => :tcu_muxtest_h_rep0

  instance :nbit, FguFpfDpMuxMacroMuxPgdecPorts8Width52
  port :nbit_din0 => [:nbit, :din0]
  port :nbit_din1 => [:nbit, :din1]
  port :nbit_din2 => [:nbit, :din2]
  port :nbit_din3 => [:nbit, :din3]
  port :nbit_din4 => [:nbit, :din4]
  port :nbit_din5 => [:nbit, :din5]
  port :nbit_din6 => [:nbit, :din6]
  port :nbit_din7 => [:nbit, :din7]
  port :nbit_sel => [:nbit, :sel]
  port :tcu_muxtest_h_rep0 => [:nbit, :muxtst]
  port :test => [:nbit, :test]
  port [:nbit, :dout] => :nbit_dout

  instance :minc, FguFpfDpIncrementMacroWidth64
  port :minc_din => [:minc, :din]
  port :minc_cin => [:minc, :cin]
  port [:minc, :dout] => :minc_dout
  port [:minc, :cout] => :minc_cout

  instance :mux_nrd, FguFpfDpMuxMacroMuxAopePorts2Width52
  port :inc_inter_res_fx5 => [:mux_nrd, :din0]
  port :norm_bit_fx5 => [:mux_nrd, :din1]
  port :fpc_rinc_sel_fx5 => [:mux_nrd, :sel0]
  port [:mux_nrd, :dout] => :mux_nrd_dout

  instance :idata, FguFpfDpMuxMacroMuxAopePorts5Width64
  port :idata_din0 => [:idata, :din0]
  port :idata_din1 => [:idata, :din1]
  port :idata_din2 => [:idata, :din2]
  port :unnorm_inter_res_fx5 => [:idata, :din3]
  port :fgu_mul_result_fx5 => [:idata, :din4]
  port :idata_sel0 => [:idata, :sel0]
  port :idata_sel1 => [:idata, :sel1]
  port :idata_sel2 => [:idata, :sel2]
  port :idata_sel3 => [:idata, :sel3]
  port [:idata, :dout] => :idata_dout

  instance :fb_int_fconst, FguFpfDpMsffMacroMuxAopePorts6Width64
  port :fb_int_fconst_din0 => [:fb_int_fconst, :din0]
  port :fb_int_fconst_din1 => [:fb_int_fconst, :din1]
  port :fb_int_fconst_din2 => [:fb_int_fconst, :din2]
  port :fb_int_fconst_din3 => [:fb_int_fconst, :din3]
  port :fb_int_fconst_din4 => [:fb_int_fconst, :din4]
  port :int_data_fx5 => [:fb_int_fconst, :din5]
  port :fb_int_fconst_sel0 => [:fb_int_fconst, :sel0]
  port :fb_int_fconst_sel1 => [:fb_int_fconst, :sel1]
  port :fb_int_fconst_sel2 => [:fb_int_fconst, :sel2]
  port :fb_int_fconst_sel3 => [:fb_int_fconst, :sel3]
  port :fb_int_fconst_sel4 => [:fb_int_fconst, :sel4]
  port :l2clk => [:fb_int_fconst, :clk]
  port :main_clken => [:fb_int_fconst, :en]
  port :se => [:fb_int_fconst, :se]
  port :fb_int_fconst_scanin => [:fb_int_fconst, :scan_in]
  port :siclk => [:fb_int_fconst, :siclk]
  port :soclk => [:fb_int_fconst, :soclk]
  port :pce_ov => [:fb_int_fconst, :pce_ov]
  port :stop => [:fb_int_fconst, :stop]
  port [:fb_int_fconst, :dout] => :fb_int_fconst_dout
  port [:fb_int_fconst, :scan_out] => :fb_int_fconst_scanout

  instance :exu_res, FguFpfDpMuxMacroMuxAonpePorts6Width64
  port :fdd_result => [:exu_res, :din0]
  port :exu_res_sel0 => [:exu_res, :sel0]
  port :ma_sum_fx5 => [:exu_res, :din1]
  port :exu_res_sel1 => [:exu_res, :sel1]
  port :exu_res_din2 => [:exu_res, :din2]
  port :exu_res_sel2 => [:exu_res, :sel2]
  port :exu_res_din3 => [:exu_res, :din3]
  port :exu_res_sel3 => [:exu_res, :sel3]
  port :exu_res_din4 => [:exu_res, :din4]
  port :exu_res_sel4 => [:exu_res, :sel4]
  port :fgu_mul_result_fx5 => [:exu_res, :din5]
  port :exu_res_sel5 => [:exu_res, :sel5]
  port [:exu_res, :dout] => :exu_res_dout

  instance :buf_exu_res0, FguFpfDpBuffMacroWidth64
  port :int_result_fx5 => [:buf_exu_res0, :din]
  port [:buf_exu_res0, :dout] => :buf_exu_res0_dout

  instance :buf_exu_res1, FguFpfDpBuffMacroRep1Width64
  port :int_result0_fx5 => [:buf_exu_res1, :din]
  port [:buf_exu_res1, :dout] => :buf_exu_res1_dout

  instance :sel_res, FguFpfDpMuxMacroBuffselNoneMuxAonpePorts2Width2
  port :sel_res_din0 => [:sel_res, :din0]
  port :fpf_rcout_fx5 => [:sel_res, :sel0]
  port :sel_res_din1 => [:sel_res, :din1]
  port :sel_res_sel1 => [:sel_res, :sel1]
  port [:sel_res, :dout] => :sel_res_dout

  instance :fb_nrd, FguFpfDpMsffMacroWidth58
  port :fb_nrd_din => [:fb_nrd, :din]
  port :l2clk => [:fb_nrd, :clk]
  port :main_clken => [:fb_nrd, :en]
  port :se => [:fb_nrd, :se]
  port :fb_nrd_scanin => [:fb_nrd, :scan_in]
  port :siclk => [:fb_nrd, :siclk]
  port :soclk => [:fb_nrd, :soclk]
  port :pce_ov => [:fb_nrd, :pce_ov]
  port :stop => [:fb_nrd, :stop]
  port [:fb_nrd, :dout] => :fb_nrd_dout
  port [:fb_nrd, :scan_out] => :fb_nrd_scanout

  instance :fb_fgd, FguFpfDpMsffMacroWidth64
  port :fgd_result_fx5 => [:fb_fgd, :din]
  port :l2clk => [:fb_fgd, :clk]
  port :main_clken => [:fb_fgd, :en]
  port :se => [:fb_fgd, :se]
  port :fb_fgd_scanin => [:fb_fgd, :scan_in]
  port :siclk => [:fb_fgd, :siclk]
  port :soclk => [:fb_fgd, :soclk]
  port :pce_ov => [:fb_fgd, :pce_ov]
  port :stop => [:fb_fgd, :stop]
  port [:fb_fgd, :dout] => :fb_fgd_dout
  port [:fb_fgd, :scan_out] => :fb_fgd_scanout

  instance :or_min, FguFpfDpOrMacroPorts2Width2
  port :or_min_din0 => [:or_min, :din0]
  port :or_min_din1 => [:or_min, :din1]
  port [:or_min, :dout] => :or_min_dout

  instance :muxtest_i_rep0, FguFpfDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:muxtest_i_rep0, :din]
  port [:muxtest_i_rep0, :dout] => :tcu_muxtest_i_rep0

  instance :fb_res, FguFpfDpMuxMacroMuxPgpePorts7Width64
  port :fb_res_din0 => [:fb_res, :din0]
  port :fgd_result_fb => [:fb_res, :din1]
  port :fb_res_din2 => [:fb_res, :din2]
  port :fb_res_din3 => [:fb_res, :din3]
  port :fb_res_din4 => [:fb_res, :din4]
  port :fb_res_din5 => [:fb_res, :din5]
  port :fb_res_din6 => [:fb_res, :din6]
  port :fb_res_sel0 => [:fb_res, :sel0]
  port :fb_res_sel1 => [:fb_res, :sel1]
  port :fb_res_sel2 => [:fb_res, :sel2]
  port :fb_res_sel3 => [:fb_res, :sel3]
  port :fb_res_sel4 => [:fb_res, :sel4]
  port :fb_res_sel5 => [:fb_res, :sel5]
  port :tcu_muxtest_i_rep0 => [:fb_res, :muxtst]
  port :test => [:fb_res, :test]
  port [:fb_res, :dout] => :fb_res_dout

  instance :buf_w1_result, FguFpfDpBuffMacroWidth64
  port :w1_result_fb => [:buf_w1_result, :din]
  port [:buf_w1_result, :dout] => :buf_w1_result_dout

  instance :ecc_s1e7, FguFpfDpPrtyMacroWidth32
  port :ecc_s1e7_din => [:ecc_s1e7, :din]
  port [:ecc_s1e7, :dout] => :ecc_s1e7_dout

  instance :ecc_s1e8, FguFpfDpPrtyMacroWidth32
  port :ecc_s1e8_din => [:ecc_s1e8, :din]
  port [:ecc_s1e8, :dout] => :ecc_s1e8_dout

  instance :ecc_s1e9, FguFpfDpPrtyMacroWidth32
  port :ecc_s1e9_din => [:ecc_s1e9, :din]
  port [:ecc_s1e9, :dout] => :ecc_s1e9_dout

  instance :ecc_s1e10, FguFpfDpPrtyMacroWidth16
  port :ecc_s1e10_din => [:ecc_s1e10, :din]
  port [:ecc_s1e10, :dout] => :ecc_s1e10_dout

  instance :ecc_s1e11, FguFpfDpPrtyMacroWidth16
  port :ecc_s1e11_din => [:ecc_s1e11, :din]
  port [:ecc_s1e11, :dout] => :ecc_s1e11_dout

  instance :ecc_s1e12, FguFpfDpPrtyMacroWidth8
  port :ecc_s1e12_din => [:ecc_s1e12, :din]
  port [:ecc_s1e12, :dout] => :ecc_s1e12_dout

  instance :ecc_s1e13, FguFpfDpPrtyMacroWidth32
  port :ecc_s1e13_din => [:ecc_s1e13, :din]
  port [:ecc_s1e13, :dout] => :ecc_s1e13_dout

  instance :buf_ecce, FguFpfDpBuffMacroWidth7
  port :buf_ecce_din => [:buf_ecce, :din]
  port [:buf_ecce, :dout] => :buf_ecce_dout

  instance :ecc_s1o0, FguFpfDpPrtyMacroWidth32
  port :ecc_s1o0_din => [:ecc_s1o0, :din]
  port [:ecc_s1o0, :dout] => :ecc_s1o0_dout

  instance :ecc_s1o1, FguFpfDpPrtyMacroWidth32
  port :ecc_s1o1_din => [:ecc_s1o1, :din]
  port [:ecc_s1o1, :dout] => :ecc_s1o1_dout

  instance :ecc_s1o2, FguFpfDpPrtyMacroWidth32
  port :ecc_s1o2_din => [:ecc_s1o2, :din]
  port [:ecc_s1o2, :dout] => :ecc_s1o2_dout

  instance :ecc_s1o3, FguFpfDpPrtyMacroWidth16
  port :ecc_s1o3_din => [:ecc_s1o3, :din]
  port [:ecc_s1o3, :dout] => :ecc_s1o3_dout

  instance :ecc_s1o4, FguFpfDpPrtyMacroWidth16
  port :ecc_s1o4_din => [:ecc_s1o4, :din]
  port [:ecc_s1o4, :dout] => :ecc_s1o4_dout

  instance :ecc_s1o5, FguFpfDpPrtyMacroWidth8
  port :ecc_s1o5_din => [:ecc_s1o5, :din]
  port [:ecc_s1o5, :dout] => :ecc_s1o5_dout

  instance :ecc_s1o6, FguFpfDpPrtyMacroWidth32
  port :ecc_s1o6_din => [:ecc_s1o6, :din]
  port [:ecc_s1o6, :dout] => :ecc_s1o6_dout

  instance :buf_ecco, FguFpfDpBuffMacroWidth7
  port :buf_ecco_din => [:buf_ecco, :din]
  port [:buf_ecco, :dout] => :buf_ecco_dout

  behavior do
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    fx2_swp_le_scanin <= scan_in
    fx2_swp_se_scanin <= fx2_swp_le_scanout
    fx2_fcc_scanin <= fx2_swp_se_scanout
    fx3_mle_scanin <= fx2_fcc_scanout
    fx3_mse_scanin <= fx3_mle_scanout
    fx3_fcc_scanin <= fx3_mse_scanout
    fx4_ma64_sum_scanin <= fx3_fcc_scanout
    fx4_ma16_sum_scanin <= fx4_ma64_sum_scanout
    fx5_sum_scanin <= fx4_ma16_sum_scanout
    fx5_ma_fmt_sel_scanin <= fx5_sum_scanout
    fb_nrd_scanin <= fx5_ma_fmt_sel_scanout
    fb_int_fconst_scanin <= fb_nrd_scanout
    fb_fgd_scanin <= fb_int_fconst_scanout
    scan_out <= fb_fgd_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    rs1_rotate_din0 <= fad_rs1_fx1[31..0]
    rs1_rotate_din1 <= fad_rs1_fx1[63..32]
    rs1_cmp_din_fx1 <= rs1_rotate_dout
    buf_sign_din <= cat(fad_rs2_fx1[63], fad_rs2_fx1[31])
    fad_rs20_fx1_b31 <= buf_sign_dout[0]
    fad_rs20_fx1_b63 <= buf_sign_dout[1]
    rs2_rotate_din0 <= cat(fad_rs20_fx1_b31.replicate(32), fad_rs2_fx1[31..0])
    rs2_rotate_sel0 <= rs2_rotate_sel_fx1[0]
    rs2_rotate_din1 <= cat(fad_rs20_fx1_b63.replicate(32), fad_rs2_fx1[63..32])
    rs2_rotate_sel1 <= rs2_rotate_sel_fx1[1]
    rs2_rotate_din2 <= cat(fad_rs2_fx1[31..0], lit(0, width: 32))
    rs2_rotate_sel2 <= rs2_rotate_sel_fx1[3]
    rs2_rotate_sel3 <= rs2_rotate_sel_fx1[4]
    rs2_cmp_din_fx1 <= rs2_rotate_dout
    fpf_rs2_cmp_din_fx1 <= buf_rs2_rotate_dout
    inv_rs1_din <= cat(rs1_cmp_din_fx1, fad_rs1_fx1[31..0])
    rs1_cmp_din_fx1_ <= inv_rs1_dout
    cmp_bma3_cin <= lit(1, width: 1)
    cmp_bma3_din0 <= cat(fac_force_swap_blta_fx1_, rs1_cmp_din_fx1_[62..48])
    cmp_bma3_din1 <= cat(fac_force_noswap_blta_fx1, fpf_rs2_cmp_din_fx1[62..48])
    cmp_bma3_unused <= cmp_bma3_dout
    cmp_bma2_cin <= lit(1, width: 1)
    cmp_bma2_din0 <= rs1_cmp_din_fx1_[47..32]
    cmp_bma2_din1 <= fpf_rs2_cmp_din_fx1[47..32]
    cmp_bma2_unused <= cmp_bma2_dout
    cmp_bma1_cin <= lit(1, width: 1)
    cmp_bma1_din0 <= rs1_cmp_din_fx1_[31..16]
    cmp_bma1_din1 <= fad_rs2_fx1[31..16]
    cmp_bma1_unused <= cmp_bma1_dout
    cmp_bma0_cin <= lit(1, width: 1)
    cmp_bma0_din0 <= rs1_cmp_din_fx1_[15..0]
    cmp_bma0_din1 <= fad_rs2_fx1[15..0]
    cmp_bma0_unused <= cmp_bma0_dout
    cmp_eq3_din0 <= cat(fac_force_swap_blta_fx1, rs1_cmp_din_fx1[30..16])
    cmp_eq3_din1 <= cat(fac_force_noswap_blta_fx1, fpf_rs2_cmp_din_fx1[62..48])
    cmp_eq2_din0 <= rs1_cmp_din_fx1[15..0]
    cmp_eq2_din1 <= fpf_rs2_cmp_din_fx1[47..32]
    cmp_eq1_din0 <= fad_rs1_fx1[31..16]
    cmp_eq1_din1 <= fad_rs2_fx1[31..16]
    cmp_eq0_din0 <= fad_rs1_fx1[15..0]
    cmp_eq0_din1 <= fad_rs2_fx1[15..0]
    cmp_i0_din0 <= cat(lit(0, width: 1), fac_fpx_sp_dest_fx1, fac_fpx_sp_dest_fx1)
    cmp_i0_din1 <= cat(cmp_bma_cout2_fx1, cmp_bma_cout1_fx1, cmp_bma_cout0_fx1)
    cmp_i0_fx1 <= cmp_i0_dout
    cmp_i1_din0 <= cat(cmp_bma_cout3_fx1, cmp_eq30_fx1, cmp_eq30_fx1, cmp_eq30_fx1)
    cmp_i1_din1 <= cat(cmp_i1_fx1[0], cmp_i0_fx1[2], cmp_eq2_fx1, cmp_eq2_fx1)
    cmp_i1_din2 <= cat(cmp_i1_fx1[1], lit(1, width: 1), cmp_i0_fx1[1], cmp_eq1_fx1)
    cmp_i1_din3 <= cat(cmp_i1_fx1[2], lit(1, width: 1), lit(1, width: 1), cmp_i0_fx1[0])
    cmp_i1_fx1 <= cmp_i1_dout[2..0]
    cmp_swap_blta_fx1 <= cmp_i1_dout[3]
    cmp_i2_din0 <= rs1_cmp_din_fx1[31]
    cmp_i2_din1 <= fpf_rs2_cmp_din_fx1[63]
    cmp_i3_din0 <= cat(cmp_eq1_fx1, cmp_eq0_fx1)
    cmp_i3_din1 <= cat(fac_fpx_sp_dest_fx1, fac_fpx_sp_dest_fx1)
    cmp_i3_fx1 <= cmp_i3_dout
    cmp_i4_din0 <= cat(cmp_eq2_fx1, cmp_i3_fx1[0])
    cmp_i4_din1 <= cat(cmp_eq30_fx1, cmp_i3_fx1[1])
    cmp_i4_din2 <= cat(lit(1, width: 1), cmp_i4_fx1)
    cmp_i4_din3 <= cat(lit(1, width: 1), q_sign_beqa_fx1)
    cmp_beqa_fx1 <= cmp_i4_dout[0]
    cmp_i4_fx1 <= cmp_i4_dout[1]
    hi_aof_din0 <= cat(fad_rs1_fmt_fx1[62..40], lit(0, width: 9))
    hi_aof_din1 <= lit(0xfffffe00, width: 32)
    hi_bof_din0 <= cat(fad_rs2_fmt_fx1[62..40], lit(0, width: 9))
    hi_bof_din1 <= lit(0xfffffe00, width: 32)
    lo_aof_din0 <= cat(fad_rs1_fmt_fx1[39..11], lit(0, width: 3))
    lo_aof_din1 <= lit(0xfffffff8, width: 32)
    lo_bof_din0 <= cat(fad_rs2_fmt_fx1[39..11], lit(0, width: 3))
    lo_bof_din1 <= lit(0xfffffff8, width: 32)
    azf_din <= cat(lit(0, width: 1), fad_rs1_fmt_fx1[62..0])
    bzf_din <= cat(lit(0, width: 1), fad_rs2_fmt_fx1[62..0])
    buff_cmp_din <= cat(bze_fx1, boe_fx1, bzf_fx1, aze_fx1, aoe_fx1, azf_fx1, cmp_eq3_fx1)
    cmp_eq30_fx1 <= buff_cmp_dout[0]
    fpf_azf0_fx1 <= buff_cmp_dout[1]
    fpf_aoe0_fx1 <= buff_cmp_dout[2]
    fpf_aze0_fx1 <= buff_cmp_dout[3]
    fpf_bzf0_fx1 <= buff_cmp_dout[4]
    fpf_boe0_fx1 <= buff_cmp_dout[5]
    fpf_bze0_fx1 <= buff_cmp_dout[6]
    inv_zf_din <= cat(
      fpf_azf0_fx1, fpf_bzf0_fx1, fac_fpx_sp_src_fx1, fac_force_swap_blta_fx1, fad_rs1_fmt_fx1[62],
      fad_rs2_fmt_fx1[62]
    )
    fad_rs2_fmt_fx1_b62_ <= inv_zf_dout[0]
    fad_rs1_fmt_fx1_b62_ <= inv_zf_dout[1]
    fac_force_swap_blta_fx1_ <= inv_zf_dout[2]
    fac_fpx_sp_src_fx1_ <= inv_zf_dout[3]
    fpf_bzf0_fx1_ <= inv_zf_dout[4]
    fpf_azf0_fx1_ <= inv_zf_dout[5]
    cmp_i5a_din0 <= cat(fpf_rs2_cmp_din_fx1[54..52], rs1_cmp_din_fx1[22..20])
    cmp_i5a_din1 <= fac_fpx_sp_src_fx1.replicate(6)
    rs1_exp_qual1_fx1 <= cmp_i5a_dout[2..0]
    rs2_exp_qual1_fx1 <= cmp_i5a_dout[5..3]
    aoe_din0 <= cat(lit(1, width: 1), rs1_cmp_din_fx1[30..23], rs1_exp_qual1_fx1)
    aoe_din1 <= lit(0xfff, width: 12)
    boe_din0 <= cat(lit(1, width: 1), fpf_rs2_cmp_din_fx1[62..55], rs2_exp_qual1_fx1)
    boe_din1 <= lit(0xfff, width: 12)
    cmp_i5b_din0 <= cat(
      fpf_rs2_cmp_din_fx1[54..52], rs1_cmp_din_fx1[22..20], fad_rs1_fmt_fx1_b62_,
      fad_rs2_fmt_fx1_b62_
    )
    cmp_i5b_din1 <= cat(fac_fpx_sp_src_fx1_.replicate(6), fpf_aoe0_fx1, fpf_boe0_fx1)
    i_rs2_snan_src_fx1 <= cmp_i5b_dout[0]
    i_rs1_snan_src_fx1 <= cmp_i5b_dout[1]
    rs1_exp_qual0_fx1 <= cmp_i5b_dout[4..2]
    rs2_exp_qual0_fx1 <= cmp_i5b_dout[7..5]
    aze_din <= cat(lit(0, width: 1), rs1_cmp_din_fx1[30..23], rs1_exp_qual0_fx1)
    bze_din <= cat(lit(0, width: 1), fpf_rs2_cmp_din_fx1[62..55], rs2_exp_qual0_fx1)
    cmp_i6_din <= cat(cmp_swap_blta_fx1, fac_fcmpe_fx1, fpf_rs2_cmp_din_fx1[63])
    fpf_rs2_cmp_din_fx1_ <= cmp_i6_dout[0]
    fcmpe_fx1_ <= cmp_i6_dout[1]
    cmp_swap_blta_fx1_ <= cmp_i6_dout[2]
    cmp_i7_din0 <= cat(cmp_swap_blta_fx1_, cmp_swap_blta_fx1, cmp_i7_1_fx1)
    cmp_i7_din1 <= cat(cmp_i8_fx1, rs1_cmp_din_fx1_[63], cmp_i7_0_fx1)
    cmp_blta_fx1 <= cmp_i7_dout[0]
    cmp_i7_0_fx1 <= cmp_i7_dout[1]
    cmp_i7_1_fx1 <= cmp_i7_dout[2]
    cmp_i8_din0 <= cat(cmp_blta_fx1, fpf_rs2_cmp_din_fx1_)
    cmp_i8_din1 <= cat(cmp_beqa_fx1, cmp_beqa_fx1)
    cmp_i8_fx1 <= cmp_i8_dout[0]
    cmp_bgta_fx1 <= cmp_i8_dout[1]
    man_le_fx2 <= fx2_swp_le_dout
    fx2_swp_se_sel0 <= rs2_rotate_sel_fx1[2]
    man_se_fx2 <= fx2_swp_se_dout
    fx2_fcc_din <= cat(
      cmp_bma_cout3_fx1, cmp_bma_cout2_fx1, cmp_bma_cout1_fx1, cmp_bma_cout0_fx1, cmp_eq30_fx1,
      cmp_eq2_fx1, cmp_eq1_fx1, cmp_eq0_fx1, nan_src_fx1, cmp_blta_fx1, cmp_bgta_fx1,
      zero_eq_zero_fx1_, fcmpe_fx1_, snan_src_fx1, fad_fsr_tem_fx1_b4, fac_fcmpe_fx1, i2f_sel_fx1,
      fpc_i2f_sel_fx1, cmp_swap_blta_fx1, fac_fpx_sp_dest_fx1, fac_i2f_sel_e, fac_rs2_rotate_sel_e
    )
    rs2_rotate_sel_fx1 <= fx2_fcc_dout[4..0]
    i2f_sel_fx1 <= fx2_fcc_dout[6..5]
    sp_dest_fx2 <= fx2_fcc_dout[7]
    fpf_cmp_swap_blta_fx2 <= fx2_fcc_dout[8]
    fcmpe_fx2 <= fx2_fcc_dout[13]
    fsr_tem_nvm_fx2 <= fx2_fcc_dout[14]
    snan_src_fx2 <= fx2_fcc_dout[15]
    fcmpe_fx2_ <= fx2_fcc_dout[16]
    zero_eq_zero_fx2_ <= fx2_fcc_dout[17]
    cmp_bgta_fx2 <= fx2_fcc_dout[18]
    cmp_blta_fx2 <= fx2_fcc_dout[19]
    nan_src_fx2 <= fx2_fcc_dout[20]
    fpf_b_eq_a_fx2 <= fx2_fcc_dout[24..21]
    fpf_b_gteq_a_fx2 <= fx2_fcc_dout[28..25]
    cmp_fcc_din0 <= cat(nan_src_fx2, nan_src_fx2)
    cmp_fcc_din1 <= cat(cmp_blta_fx2, cmp_bgta_fx2)
    fcc_fx2 <= cmp_fcc_dout
    cmp_i10_din0 <= cat(fcmpe_fx2_, fcmpe_fx2, fcmp_nv_trap_fx2_)
    cmp_i10_din1 <= cat(nan_src_fx2, nan_src_fx2, fcmpe_nv_trap_fx2_)
    cmp_i10_din2 <= cat(snan_src_fx2, lit(1, width: 1), lit(1, width: 1))
    cmp_i10_din3 <= cat(fsr_tem_nvm_fx2, fsr_tem_nvm_fx2, lit(1, width: 1))
    v9cmp_nv_trap_fx2 <= cmp_i10_dout[0]
    fcmpe_nv_trap_fx2_ <= cmp_i10_dout[1]
    fcmp_nv_trap_fx2_ <= cmp_i10_dout[2]
    inv_i2f_din <= cat(man_se_byte_fx2[6..0], man_se_fx2[55..0])
    man_se_fx2_ <= inv_i2f_dout[55..0]
    man_se_byte_fx2_ <= inv_i2f_dout[62..56]
    mux_i2f_din0 <= cat(man_se_byte_fx2[6..0], man_se_fx2[55..0])
    mux_i2f_sel0 <= fx2_fcc_dout[9]
    mux_i2f_din1 <= cat(man_se_byte_fx2_, man_se_fx2_)
    mux_i2f_sel1 <= fx2_fcc_dout[10]
    q_man_se_fx2 <= mux_i2f_dout[55..0]
    q_man_se_byte_fx2 <= mux_i2f_dout[62..56]
    asel_din0 <= cat(fpe_align_sel_fx2, fic_i2f_align_sel_fx2, asel_i0_fx2)
    asel_din1 <= cat(fx2_fcc_dout[12].replicate(6), fx2_fcc_dout[11].replicate(6), asel_i1_fx2)
    merged_align_sel_fx2 <= asel_dout[5..0]
    asel_i1_fx2 <= asel_dout[11..6]
    asel_i0_fx2 <= asel_dout[17..12]
    abyte_din1 <= cat(q_man_se_fx2[7..0], man_se_fx2[63..8])
    abyte_din2 <= cat(q_man_se_fx2[15..0], man_se_fx2[63..16])
    abyte_din3 <= cat(q_man_se_fx2[23..0], man_se_fx2[63..24])
    abyte_din4 <= cat(q_man_se_fx2[31..0], man_se_fx2[63..32])
    abyte_din5 <= cat(q_man_se_fx2[39..0], man_se_fx2[63..40])
    abyte_din6 <= cat(q_man_se_fx2[47..0], man_se_fx2[63..48])
    abyte_din7 <= cat(q_man_se_fx2, man_se_fx2[63..56])
    abyte_sel <= merged_align_sel_fx2[5..3]
    man_se_byte_fx2 <= abyte_dout
    abit_din1 <= cat(q_man_se_byte_fx2[0], man_se_byte_fx2[63..1])
    abit_din2 <= cat(q_man_se_byte_fx2[1..0], man_se_byte_fx2[63..2])
    abit_din3 <= cat(q_man_se_byte_fx2[2..0], man_se_byte_fx2[63..3])
    abit_din4 <= cat(q_man_se_byte_fx2[3..0], man_se_byte_fx2[63..4])
    abit_din5 <= cat(q_man_se_byte_fx2[4..0], man_se_byte_fx2[63..5])
    abit_din6 <= cat(q_man_se_byte_fx2[5..0], man_se_byte_fx2[63..6])
    abit_din7 <= cat(q_man_se_byte_fx2, man_se_byte_fx2[63..7])
    abit_sel <= merged_align_sel_fx2[2..0]
    man_se_bit_fx2 <= abit_dout
    and_abyte_sticky_din0 <= cat(man_se_fx2[63..40], man_se_byte_fx2[44..38])
    and_abyte_sticky_din1 <= sp_dest_fx2.replicate(31)
    q2_man_se_byte_fx2 <= and_abyte_sticky_dout[6..0]
    q2_man_se_fx2 <= and_abyte_sticky_dout[30..7]
    abyte_sticky_din0 <= lit(0, width: 57)
    abyte_sticky_din1 <= cat(
      lit(0, width: 41), q2_man_se_fx2[5..0], man_se_fx2[16..11], q2_man_se_fx2[7..6],
      man_se_fx2[18..17]
    )
    abyte_sticky_din2 <= cat(
      lit(0, width: 25), q2_man_se_fx2[13..0], man_se_fx2[24..11], q2_man_se_fx2[15..14],
      man_se_fx2[26..25]
    )
    abyte_sticky_din3 <= cat(
      lit(0, width: 9), q2_man_se_fx2[21..0], man_se_fx2[32..11], q2_man_se_fx2[23..22],
      man_se_fx2[34..33]
    )
    abyte_sticky_din4 <= cat(q2_man_se_fx2[23..1], man_se_fx2[40..11], lit(0, width: 2), man_se_fx2[42..41])
    abyte_sticky_din5 <= cat(q2_man_se_fx2[23..9], man_se_fx2[48..11], lit(0, width: 2), man_se_fx2[50..49])
    abyte_sticky_din6 <= cat(q2_man_se_fx2[23..17], man_se_fx2[56..11], lit(0, width: 2), man_se_fx2[58..57])
    abyte_sticky_din7 <= cat(man_se_fx2[63..11], lit(0, width: 2), lit(0, width: 2))
    abyte_sticky_sel <= fpe_align_sel_fx2[5..3]
    byte_unsure_x_dp_fx2 <= abyte_sticky_dout[1..0]
    byte_unsure_x_sp_fx2 <= abyte_sticky_dout[3..2]
    man_se_byte_sticky_fx2 <= abyte_sticky_dout[56..4]
    abit_sticky_din0 <= lit(0, width: 14)
    abit_sticky_din1 <= cat(lit(0, width: 12), q2_man_se_byte_fx2[0], man_se_byte_fx2[9])
    abit_sticky_din2 <= cat(lit(0, width: 10), q2_man_se_byte_fx2[1..0], man_se_byte_fx2[10..9])
    abit_sticky_din3 <= cat(lit(0, width: 8), q2_man_se_byte_fx2[2..0], man_se_byte_fx2[11..9])
    abit_sticky_din4 <= cat(lit(0, width: 6), q2_man_se_byte_fx2[3..0], man_se_byte_fx2[12..9])
    abit_sticky_din5 <= cat(lit(0, width: 4), q2_man_se_byte_fx2[4..0], man_se_byte_fx2[13..9])
    abit_sticky_din6 <= cat(lit(0, width: 2), q2_man_se_byte_fx2[5..0], man_se_byte_fx2[14..9])
    abit_sticky_din7 <= cat(q2_man_se_byte_fx2, man_se_byte_fx2[15..9])
    abit_sticky_sel <= fpe_align_sel_fx2[2..0]
    man_se_bit_sticky_fx2 <= abit_sticky_dout
    cmp_byte_sticky_din <= cat(lit(0, width: 11), man_se_byte_sticky_fx2)
    man_le_fx3 <= fx3_mle_dout
    man_se_bit_fx3 <= fx3_mse_dout
    fx3_fcc_din <= cat(
      ma_cout_fx3, fpc_fadd_eac_enable_fx2, fpc_fp_cin00_fx2, fpc_cin00_fx2, fpc_cin16_48_fx2,
      fpc_cin32_fx2, fpc_prop16_48_fx2, fpc_prop32_fx2, prop32_fx3, man_se_byte_fx2[38..32],
      align_sticky_fx3_l, fcc_fx2, fpc_mle_sel_fx2, fpc_mse_sel_fx2, fac_pre_fcc_vld_fx2,
      v9cmp_nv_trap_fx2, add_byte_sticky_fx2_l, man_se_bit_sticky_fx2, byte_unsure_x_sp_fx2,
      byte_unsure_x_dp_fx2, man_se_byte_fx2[6..0]
    )
    fpf_man_se_byte_fx3_b6_0 <= fx3_fcc_dout[6..0]
    fpf_byte_unsure_x_dp_fx3 <= fx3_fcc_dout[8..7]
    fpf_byte_unsure_x_sp_fx3 <= fx3_fcc_dout[10..9]
    man_se_bit_sticky_fx3 <= fx3_fcc_dout[24..11]
    add_byte_sticky_fx3_l <= fx3_fcc_dout[25]
    v9cmp_nv_trap_fx3 <= fx3_fcc_dout[26]
    pre_fcc_vld_fx3 <= fx3_fcc_dout[30..27]
    mse_sel_fx3 <= fx3_fcc_dout[33..31]
    mle_sel_fx3 <= fx3_fcc_dout[34]
    fgu_cmp_fcc_fx3 <= fx3_fcc_dout[36..35]
    fpf_align_sticky_fx4_l <= fx3_fcc_dout[37]
    fpf_man_se_byte_fx3_b38_32 <= fx3_fcc_dout[44..38]
    prop32_fx4 <= fx3_fcc_dout[45]
    prop32_fx3 <= fx3_fcc_dout[46]
    prop16_48_fx3 <= fx3_fcc_dout[47]
    cin32_fx3 <= fx3_fcc_dout[48]
    cin16_48_fx3 <= fx3_fcc_dout[49]
    cin00_fx3 <= fx3_fcc_dout[50]
    fp_cin00_fx3 <= fx3_fcc_dout[51]
    fadd_eac_enable_fx3 <= fx3_fcc_dout[52]
    fpf_ma_cout_fx4 <= fx3_fcc_dout[53]
    cmp_i12_din <= cat(v9cmp_nv_trap_fx3, fac_tlu_flush_fx3)
    fac_tlu_flush_fx3_ <= cmp_i12_dout[0]
    v9cmp_nv_trap_fx3_ <= cmp_i12_dout[1]
    cmp_i11_din1 <= v9cmp_nv_trap_fx3_.replicate(4)
    cmp_i11_din2 <= fac_tlu_flush_fx3_.replicate(4)
    fgu_cmp_fcc_vld_fx3 <= cmp_i11_dout
    man_se_bit_fx3_ <= inv_mse_dout
    mux_mle_din0 <= lit(0, width: 64)
    final_man_le_fx3 <= mux_mle_dout
    mux_mse_din0 <= lit(0, width: 64)
    mux_mse_din1 <= lit(0xffffffffffffffff, width: 64)
    mux_mse_sel0 <= mse_sel_fx3[0]
    mux_mse_sel1 <= mse_sel_fx3[1]
    mux_mse_sel2 <= mse_sel_fx3[2]
    final_man_se_fx3 <= mux_mse_dout
    cmp_bit_sticky_din0 <= lit(0xc000, width: 16)
    cmp_bit_sticky_din1 <= cat(fadd_eac_enable_fx3, add_byte_sticky_fx3_l, man_se_bit_sticky_fx3)
    nand_final_cin16_48_din0 <= cat(
      ma16_cout07_fx3, cin16_48_fx3, final_cin16_48_i0_fx3, ma16_cout47_fx3, cin16_48_fx3,
      final_cin16_48_i2_fx3
    )
    nand_final_cin16_48_din1 <= cat(
      prop16_48_fx3, lit(1, width: 1), final_cin16_48_i1_fx3, prop16_48_fx3, lit(1, width: 1),
      final_cin16_48_i3_fx3
    )
    final_cin48_fx3 <= nand_final_cin16_48_dout[0]
    final_cin16_48_i3_fx3 <= nand_final_cin16_48_dout[1]
    final_cin16_48_i2_fx3 <= nand_final_cin16_48_dout[2]
    final_cin16_fx3 <= nand_final_cin16_48_dout[3]
    final_cin16_48_i1_fx3 <= nand_final_cin16_48_dout[4]
    final_cin16_48_i0_fx3 <= nand_final_cin16_48_dout[5]
    ma16_0_din0 <= final_man_se_fx3[15..0]
    ma16_0_din1 <= final_man_le_fx3[15..0]
    ma16_1_din0 <= final_man_se_fx3[31..16]
    ma16_1_din1 <= final_man_le_fx3[31..16]
    ma16_2_din0 <= final_man_se_fx3[47..32]
    ma16_2_din1 <= final_man_le_fx3[47..32]
    ma16_3_din0 <= final_man_se_fx3[63..48]
    ma16_3_din1 <= final_man_le_fx3[63..48]
    ma64_sum_fx3 <= ma64_dout
    fpf_ma_sum_fx4 <= fx4_ma64_sum_dout
    ma16_sum_fx4 <= fx4_ma16_sum_dout
    final_ma_sum_fx4 <= mux_ma_sum_dout
    qthenan_din0 <= final_ma_sum_fx4[62]
    ma_sum_quiet_fx4 <= qthenan_dout
    fx5_sum_din <= cat(final_ma_sum_fx4[63], ma_sum_quiet_fx4, final_ma_sum_fx4[61..0])
    ma_sum_fx5 <= fx5_sum_dout
    fx5_ma_fmt_sel_din <= cat(
      fpf_rcout_fx5, fpc_int_res_sel_fx4, fdc_finish_int_early, fpc_ma_fmt_sel_fx4,
      fpy_fp_result_fx4_b63, fpc_sp_dest_fx4
    )
    sp_dest_fx5 <= fx5_ma_fmt_sel_dout[0]
    fp_result_fx5_b63 <= fx5_ma_fmt_sel_dout[1]
    ma_fmt_sel_fx5 <= fx5_ma_fmt_sel_dout[6..2]
    fpf_rcout_fb <= fx5_ma_fmt_sel_dout[13]
    ma_fmt_din0 <= cat(ma_sum_fx5[62..0], lit(0, width: 1))
    ma_fmt_din1 <= cat(lit(1, width: 1), ma_sum_fx5[63..1])
    ma_fmt_din3 <= cat(lit(0, width: 1), fgu_mul_result_fx5[63..12], lit(0, width: 11))
    ma_fmt_din4 <= cat(fgu_mul_result_fx5[63..11], lit(0, width: 11))
    ma_fmt_din5 <= cat(fgu_mul_result_fx5[63..11], lit(0, width: 11))
    ma_fmt_din6 <= cat(fgu_mul_result_fx5[62..10], lit(0, width: 11))
    ma_fmt_sel0 <= ma_fmt_sel_fx5[0]
    ma_fmt_sel1 <= ma_fmt_sel_fx5[1]
    ma_fmt_sel2 <= ma_fmt_sel_fx5[2]
    ma_fmt_sel3 <= ma_fmt_sel_fx5[3]
    ma_fmt_sel4 <= ma_fmt_sel_fx5[4]
    unnorm_inter_res_fx5 <= ma_fmt_dout
    ma_fmt_pad_din0 <= lit(0x1fffffff, width: 29)
    ma_fmt_pad_din1 <= ma_sum_fx5[38..10]
    ma_fmt_pad_din2 <= ma_sum_fx5[40..12]
    ma_fmt_pad_din3 <= ma_sum_fx5[39..11]
    ma_fmt_pad_din4 <= fgu_mul_result_fx5[40..12]
    ma_fmt_pad_din5 <= fgu_mul_result_fx5[39..11]
    ma_fmt_pad_din6 <= fgu_mul_result_fx5[39..11]
    ma_fmt_pad_din7 <= fgu_mul_result_fx5[38..10]
    ma_fmt_pad_sel1 <= ma_fmt_sel_fx5[0]
    ma_fmt_pad_sel2 <= ma_fmt_sel_fx5[1]
    ma_fmt_pad_sel3 <= ma_fmt_sel_fx5[2]
    ma_fmt_pad_sel4 <= ma_fmt_sel_fx5[3]
    ma_fmt_pad_sel5 <= ma_fmt_sel_fx5[4]
    pad_inc_fx5 <= ma_fmt_pad_dout
    nbyte_din0 <= unnorm_inter_res_fx5[62..4]
    nbyte_din1 <= cat(unnorm_inter_res_fx5[54..0], lit(0, width: 4))
    nbyte_din2 <= cat(unnorm_inter_res_fx5[46..0], lit(0, width: 12))
    nbyte_din3 <= cat(unnorm_inter_res_fx5[38..0], lit(0, width: 20))
    nbyte_din4 <= cat(unnorm_inter_res_fx5[30..0], lit(0, width: 28))
    nbyte_din5 <= cat(unnorm_inter_res_fx5[22..0], lit(0, width: 36))
    nbyte_din6 <= cat(unnorm_inter_res_fx5[14..0], lit(0, width: 44))
    nbyte_din7 <= lit(0, width: 59)
    nbyte_sel <= fic_norm_eadj_fx5[5..3]
    norm_byte_fx5 <= nbyte_dout
    nbit_din0 <= norm_byte_fx5[58..7]
    nbit_din1 <= norm_byte_fx5[57..6]
    nbit_din2 <= norm_byte_fx5[56..5]
    nbit_din3 <= norm_byte_fx5[55..4]
    nbit_din4 <= norm_byte_fx5[54..3]
    nbit_din5 <= norm_byte_fx5[53..2]
    nbit_din6 <= norm_byte_fx5[52..1]
    nbit_din7 <= norm_byte_fx5[51..0]
    nbit_sel <= fic_norm_eadj_fx5[2..0]
    norm_bit_fx5 <= nbit_dout
    minc_din <= cat(lit(0, width: 11), unnorm_inter_res_fx5[63..40], pad_inc_fx5)
    minc_cin <= lit(1, width: 1)
    inc_inter_res_fx5 <= minc_dout[51..0]
    fpf_implied_bit_fx5 <= minc_dout[52]
    fpf_rcout_fx5 <= minc_dout[53]
    nrd_res_fx5 <= mux_nrd_dout
    idata_din0 <= lit(0, width: 64)
    idata_din1 <= lit(0x8000000000000000, width: 64)
    idata_din2 <= lit(0x7fffffffffffffff, width: 64)
    idata_sel0 <= fpc_int_sel_fx5[0]
    idata_sel1 <= fpc_int_sel_fx5[1]
    idata_sel2 <= fpc_int_sel_fx5[2]
    idata_sel3 <= fpc_int_sel_fx5[3]
    int_data_fx5 <= idata_dout
    fb_int_fconst_din0 <= cat(fpc_sign_fx5, lit(255, width: 8), lit(0, width: 55))
    fb_int_fconst_din1 <= cat(fpc_sign_fx5, lit(0x7ff, width: 11), lit(0, width: 52))
    fb_int_fconst_din2 <= cat(fpc_sign_fx5, lit(254, width: 8), lit(0x7fffffffffffff, width: 55))
    fb_int_fconst_din3 <= cat(fpc_sign_fx5, lit(0x7fe, width: 11), lit(0xfffffffffffff, width: 52))
    fb_int_fconst_din4 <= cat(fpc_sign_fx5, lit(0, width: 63))
    fb_int_fconst_sel0 <= fpc_fconst_sel_fx5[0]
    fb_int_fconst_sel1 <= fpc_fconst_sel_fx5[1]
    fb_int_fconst_sel2 <= fpc_fconst_sel_fx5[2]
    fb_int_fconst_sel3 <= fpc_fconst_sel_fx5[3]
    fb_int_fconst_sel4 <= fpc_fconst_sel_fx5[4]
    int_fconst_res_fb <= fb_int_fconst_dout
    exu_res_sel0 <= int_res_sel_fx5_0_0
    exu_res_sel1 <= fx5_ma_fmt_sel_dout[8]
    exu_res_din2 <= cat(lit(0, width: 31), ma_sum_fx5[32..0])
    exu_res_sel2 <= fx5_ma_fmt_sel_dout[9]
    exu_res_din3 <= cat(lit(0, width: 57), fgd_result_fx5[6..0])
    exu_res_sel3 <= fx5_ma_fmt_sel_dout[10]
    exu_res_din4 <= cat(lit(0, width: 60), fpc_vis_cmp_result_fx5)
    exu_res_sel4 <= fx5_ma_fmt_sel_dout[11]
    exu_res_sel5 <= fx5_ma_fmt_sel_dout[12]
    int_result_fx5 <= exu_res_dout
    int_result0_fx5 <= buf_exu_res0_dout
    fgu_exu_result_fx5 <= buf_exu_res1_dout
    sel_res_din0 <= cat(fpc_ovf_if_rcout_fx5[1], fpc_ovf_if_rcout_fx5[0])
    sel_res_din1 <= cat(fpc_result_sel_fx5[4], fpc_result_sel_fx5[2])
    sel_res_sel1 <= lit(1, width: 1)
    fb_nrd_din <= cat(
      fpc_result_sel_fx5[5], q_result_sel_fx5_2_2, fpc_result_sel_fx5[3], q_result_sel_fx5_0_0,
      fpc_result_sel_fx5[1..0], nrd_res_fx5
    )
    nrd_res_fb <= fb_nrd_dout[51..0]
    result_sel_fb <= fb_nrd_dout[57..52]
    fgd_result_fb <= fb_fgd_dout
    or_min_din0 <= cat(fpc_den2nor_sp_fb, fpc_den2nor_dp_fb)
    or_min_din1 <= cat(int_fconst_res_fb[55], int_fconst_res_fb[52])
    emin_dp_fb <= or_min_dout[0]
    emin_sp_fb <= or_min_dout[1]
    fb_res_din0 <= cat(lit(0, width: 32), fgd_result_fb[63..32])
    fb_res_din2 <= cat(lit(0, width: 32), int_fconst_res_fb[63..56], emin_sp_fb, int_fconst_res_fb[54..32])
    fb_res_din3 <= cat(lit(0, width: 32), fpc_sign_fb, fpe_exp_res_fb[7..0], nrd_res_fb[51..29])
    fb_res_din4 <= cat(
      int_fconst_res_fb[63..56], emin_sp_fb, int_fconst_res_fb[54..53], emin_dp_fb,
      int_fconst_res_fb[51..0]
    )
    fb_res_din5 <= cat(fpc_sign_fb, fpe_exp_res_fb, nrd_res_fb)
    fb_res_din6 <= cat(fpc_sign_fb, fpe_exp_res_fb[7..0], nrd_res_fb[51..29], lit(0, width: 32))
    fb_res_sel0 <= result_sel_fb[0]
    fb_res_sel1 <= result_sel_fb[1]
    fb_res_sel2 <= result_sel_fb[2]
    fb_res_sel3 <= result_sel_fb[3]
    fb_res_sel4 <= result_sel_fb[4]
    fb_res_sel5 <= result_sel_fb[5]
    w1_result_fb <= fb_res_dout
    fpf_w1_result_fb <= buf_w1_result_dout
    ecc_s1e7_din <= cat(
      lit(0, width: 1), w1_result_fb[62], lit(0, width: 1), w1_result_fb[60], lit(0, width: 1),
      w1_result_fb[58..57], lit(0, width: 1), w1_result_fb[55], lit(0, width: 1), w1_result_fb[53],
      lit(0, width: 1), w1_result_fb[51], lit(0, width: 1), w1_result_fb[49], lit(0, width: 1),
      w1_result_fb[47], lit(0, width: 1), w1_result_fb[45], lit(0, width: 1), w1_result_fb[43..42],
      lit(0, width: 1), w1_result_fb[40], lit(0, width: 1), w1_result_fb[38], lit(0, width: 1),
      w1_result_fb[36..35], fec_w1_ecc_inject_fb[0], w1_result_fb[33..32]
    )
    ecc_s1e8_din <= cat(
      w1_result_fb[63], lit(0, width: 2), w1_result_fb[60..59], lit(0, width: 1),
      w1_result_fb[57..56], lit(0, width: 2), w1_result_fb[53..52], lit(0, width: 2),
      w1_result_fb[49..48], lit(0, width: 2), w1_result_fb[45..44], lit(0, width: 1),
      w1_result_fb[42..41], lit(0, width: 2), w1_result_fb[38..37], lit(0, width: 1),
      w1_result_fb[35..34], fec_w1_ecc_inject_fb[1], w1_result_fb[32]
    )
    ecc_s1e9_din <= cat(
      w1_result_fb[63..61], lit(0, width: 3), w1_result_fb[57..54], lit(0, width: 4),
      w1_result_fb[49..46], lit(0, width: 3), w1_result_fb[42..39], lit(0, width: 3),
      w1_result_fb[35..33], fec_w1_ecc_inject_fb[2]
    )
    ecc_s1e10_din <= cat(fec_w1_ecc_inject_fb[3], w1_result_fb[57..50], w1_result_fb[42..36])
    ecc_s1e11_din <= cat(fec_w1_ecc_inject_fb[4], w1_result_fb[57..43])
    ecc_s1e12_din <= cat(w1_result_fb[63..58], lit(0, width: 1), fec_w1_ecc_inject_fb[5])
    ecc_s1e13_din <= cat(
      lit(0, width: 2), w1_result_fb[61], lit(0, width: 1), w1_result_fb[59..58], lit(0, width: 1),
      w1_result_fb[56..55], lit(0, width: 1), w1_result_fb[53], lit(0, width: 2),
      w1_result_fb[50..49], lit(0, width: 2), w1_result_fb[46], lit(0, width: 1),
      w1_result_fb[44..42], lit(0, width: 2), w1_result_fb[39], lit(0, width: 1),
      w1_result_fb[37..36], fec_w1_ecc_inject_fb[6], w1_result_fb[34..32]
    )
    buf_ecce_din <= cat(
      ecc_s1e13_dout, ecc_s1e12_dout, ecc_s1e11_dout, ecc_s1e10_dout, ecc_s1e9_dout, ecc_s1e8_dout,
      ecc_s1e7_dout
    )
    ecc_s1o0_din <= cat(
      fec_w1_ecc_inject_fb[0], w1_result_fb[30], lit(0, width: 1), w1_result_fb[28], lit(0, width: 1),
      w1_result_fb[26..25], lit(0, width: 1), w1_result_fb[23], lit(0, width: 1), w1_result_fb[21],
      lit(0, width: 1), w1_result_fb[19], lit(0, width: 1), w1_result_fb[17], lit(0, width: 1),
      w1_result_fb[15], lit(0, width: 1), w1_result_fb[13], lit(0, width: 1), w1_result_fb[11..10],
      lit(0, width: 1), w1_result_fb[8], lit(0, width: 1), w1_result_fb[6], lit(0, width: 1),
      w1_result_fb[4..3], lit(0, width: 1), w1_result_fb[1..0]
    )
    ecc_s1o1_din <= cat(
      w1_result_fb[31], fec_w1_ecc_inject_fb[1], lit(0, width: 1), w1_result_fb[28..27],
      lit(0, width: 1), w1_result_fb[25..24], lit(0, width: 2), w1_result_fb[21..20],
      lit(0, width: 2), w1_result_fb[17..16], lit(0, width: 2), w1_result_fb[13..12],
      lit(0, width: 1), w1_result_fb[10..9], lit(0, width: 2), w1_result_fb[6..5], lit(0, width: 1),
      w1_result_fb[3..2], lit(0, width: 1), w1_result_fb[0]
    )
    ecc_s1o2_din <= cat(
      w1_result_fb[31..29], fec_w1_ecc_inject_fb[2], lit(0, width: 2), w1_result_fb[25..22],
      lit(0, width: 4), w1_result_fb[17..14], lit(0, width: 3), w1_result_fb[10..7], lit(0, width: 3),
      w1_result_fb[3..1], lit(0, width: 1)
    )
    ecc_s1o3_din <= cat(fec_w1_ecc_inject_fb[3], w1_result_fb[25..18], w1_result_fb[10..4])
    ecc_s1o4_din <= cat(fec_w1_ecc_inject_fb[4], w1_result_fb[25..11])
    ecc_s1o5_din <= cat(fec_w1_ecc_inject_fb[5], lit(0, width: 1), w1_result_fb[31..26])
    ecc_s1o6_din <= cat(
      fec_w1_ecc_inject_fb[6], lit(0, width: 1), w1_result_fb[29], lit(0, width: 1),
      w1_result_fb[27..26], lit(0, width: 1), w1_result_fb[24..23], lit(0, width: 1),
      w1_result_fb[21], lit(0, width: 2), w1_result_fb[18..17], lit(0, width: 2), w1_result_fb[14],
      lit(0, width: 1), w1_result_fb[12..10], lit(0, width: 2), w1_result_fb[7], lit(0, width: 1),
      w1_result_fb[5..4], lit(0, width: 1), w1_result_fb[2..0]
    )
    buf_ecco_din <= cat(
      ecc_s1o6_dout, ecc_s1o5_dout, ecc_s1o4_dout, ecc_s1o3_dout, ecc_s1o2_dout, ecc_s1o1_dout,
      ecc_s1o0_dout
    )
    i2f_sel_fx2_1_0 <= fx2_fcc_dout[12..11]
    i2f_sel_fx2_3_2 <= fx2_fcc_dout[10..9]
    i2f_sel_fx2 <= cat(i2f_sel_fx2_3_2, i2f_sel_fx2_1_0)
    ma16_sum_fx3 <= cat(ma16_3_dout, ma16_2_dout, ma16_1_dout, ma16_0_dout)
    int_res_sel_fx5_0_0 <= fx5_ma_fmt_sel_dout[7]
    int_res_sel_fx5_5_1 <= fx5_ma_fmt_sel_dout[12..8]
    int_res_sel_fx5 <= cat(int_res_sel_fx5_5_1, int_res_sel_fx5_0_0)
    minc_unused_9_0 <= minc_dout[63..54]
    minc_unused <= cat(minc_cout, minc_unused_9_0)
    q_result_sel_fx5_0_0 <= sel_res_dout[0]
    q_result_sel_fx5_2_2 <= sel_res_dout[1]
    q_result_sel_fx5 <= cat(q_result_sel_fx5_2_2, lit(0, width: 1), q_result_sel_fx5_0_0)
    w1_synd_fb <= cat(
      ecc_s1e13_dout, ecc_s1e12_dout, ecc_s1e11_dout, ecc_s1e10_dout, ecc_s1e9_dout, ecc_s1e8_dout,
      ecc_s1e7_dout, ecc_s1o6_dout, ecc_s1o5_dout, ecc_s1o4_dout, ecc_s1o3_dout, ecc_s1o2_dout,
      ecc_s1o1_dout, ecc_s1o0_dout
    )
    fpf_w1_synd_fb <= cat(buf_ecce_dout, buf_ecco_dout)
  end
end
