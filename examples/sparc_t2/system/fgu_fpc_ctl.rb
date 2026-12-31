# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fpc_ctl.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fpc_ctl.v:35 (fixed configuration)
class FguFpcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fpc_ctl"
  end

  output :fpc_fpd_ieee_trap_fb
  output :fpc_fpx_unfin_fb
  output :fpc_fpd_unfin_fb
  output :fgu_fpx_ieee_trap_fw
  output :fgu_fpd_ieee_trap_fw
  output :fgu_fpx_unfin_fw
  output :fgu_fpd_unfin_fw
  output :fgu_fpd_idiv0_trap_fw
  output :fgu_predict_fx2
  input :lsu_fgu_exception_w
  input :lsu_block_store_m
  input :exu_fgu_flush_m
  input :exu_fgu_gsr_m, width: 3
  output :fgu_exu_icc_fx5, width: 4
  output :fgu_exu_xcc_fx5, width: 2
  input :fad_rs1_fx1, width: 49
  input :fad_rs2_fx1, width: 49
  input :fad_fsr_rd_fx1, width: 2
  input :fad_fsr_tem_fx1, width: 5
  input :fad_fsr_ns_fx1
  input :fad_rs1_fmt_fx1_b62
  input :fad_rs2_fmt_fx1_b62
  input :fad_gsr_imirnd_fx1, width: 3
  output :fpc_w1_vld_fb, width: 2
  output :fpc_w1_ul_vld_fb
  output :fpc_fsr_w1_vld_fx5, width: 2
  output :fpc_fsr_w1_result_fw, width: 12
  output :fpc_fsr_w2_result_fw, width: 12
  output :fpc_fpd_exp_res, width: 11
  output :fpc_fpd_sign_res
  output :fpc_fpd_const_sel, width: 2
  output :fpc_fcc_fw, width: 2
  input :fpf_b_gteq_a_fx2, width: 4
  input :fpf_b_eq_a_fx2, width: 4
  input :fgu_cmp_fcc_fx3, width: 2
  input :fgu_cmp_fcc_vld_fx3, width: 4
  input :fpf_hi_aof_fx1
  input :fpf_lo_aof_fx1
  input :fpf_azf_fx1
  input :fpf_bzf_fx1
  input :fpf_aoe_fx1
  input :fpf_boe_fx1
  input :fpf_aze_fx1
  input :fpf_bze_fx1
  input :fpf_ma_sum_fx4, width: 55
  input :fpf_ma_cout_fx4
  input :fpf_cmp_swap_blta_fx2
  input :fpf_align_sticky_fx4_l
  input :fpf_byte_unsure_x_sp_fx3, width: 2
  input :fpf_byte_unsure_x_dp_fx3, width: 2
  input :fpf_rcout_fb
  input :fpf_implied_bit_fx5
  output :fpc_result_sel_fx5, width: 6
  output :fpc_ovf_if_rcout_fx5, width: 2
  output :fpc_vis_cmp_result_fx5, width: 4
  output :fpc_int_res_sel_fx4, width: 5
  output :fpc_ma_fmt_sel_fx4, width: 5
  output :fpc_int_sel_fx5, width: 4
  output :fpc_fconst_sel_fx5, width: 5
  output :fpc_fp_cin00_fx2
  output :fpc_cin00_fx2
  output :fpc_cin16_48_fx2
  output :fpc_cin32_fx2
  output :fpc_prop16_48_fx2
  output :fpc_prop32_fx2
  output :fpc_mle_sel_fx2
  output :fpc_mse_sel_fx2, width: 3
  output :fpc_sign_fx5
  output :fpc_sign_fb
  output :fpc_rd_mode_fx3, width: 2
  output :fpc_emin_fx3
  output :fpc_sp_dest_fx4
  output :fpc_fadd_eac_enable_fx2
  output :fpc_i2f_sel_fx1, width: 2
  output :fpc_rinc_sel_fx5
  output :fpc_qthenan_fx4
  output :fpc_den2nor_sp_fb
  output :fpc_den2nor_dp_fb
  input :fpe_aux_rs2_fmt_fx1_b0
  input :fpe_aux_eint_fx1, width: 12
  input :fpe_align_sel_fx2, width: 11
  input :fpe_rs1_fmt_fx1, width: 11
  input :fpe_rs2_fmt_fx1, width: 11
  input :fpe_einty_adj_cout_fx5
  input :fpe_einty_eq_eadj_fx5
  output :fpc_exp_sel_mul_fx5
  output :fpc_eintx_sel_fx2, width: 4
  output :fpc_eadjx_sel_fx2, width: 3
  output :fpc_q_rinc_sel_fx5
  input :fac_tlu_flush_fx3
  input :fac_tid_e, width: 3
  input :fac_dec_valid_fx1
  input :fac_fpx_itype_fx1, width: 3
  input :fac_fpx_dtype_fx1, width: 3
  input :fac_fpx_stype_fx1, width: 2
  input :fac_fpx_sign_instr_fx1
  input :fac_fpx_rnd_trunc_fx1
  input :fac_fcmpe_fx1
  input :fac_fpx_mulscc_fx1
  input :fac_fpx_saverestore_fx1
  input :fac_fgx_pdist_fx1
  input :fac_fgx_popc_fx2
  input :fac_fgx_mvcond_fx2
  input :fac_fgx_mvucond_fx2
  input :fac_fgx_abs_fx2
  input :fac_fgx_neg_fx2
  input :fac_fpx_nv_vld_fx1
  input :fac_fpx_of_vld_fx1
  input :fac_fpx_uf_vld_fx1
  input :fac_fpx_dz_vld_fx1
  input :fac_fpx_nx_vld_fx1
  input :fac_fpx_unfin_vld_fx1
  input :fac_fgx_instr_fx4
  input :fac_w1_vld_fx1, width: 2
  input :fac_w1_odd32b_fx1
  input :fac_opf_fx2, width: 3
  input :fac_fgx_siam_fx2
  input :fac_div_valid_fx1
  input :fac_divq_valid_fx1
  input :fac_fsr_store_fx2
  input :fac_gsr_asr_tid_fx2, width: 3
  input :fac_rng_wr_gsr_3f
  input :fac_gsr_w_vld_fx2, width: 2
  input :fac_dec_valid_noflush_fx5
  input :fac_exu_src_e
  input :main_clken
  input :coreon_clken
  output :fpc_fcc_vld_fx5, width: 4
  output :fpc_stfsr_en_fx3to5
  input :fic_norm_eadj_fx5, width: 6
  input :fic_mulscc_iccz_fx4
  input :fic_mulscc_xccz_fx4
  input :fic_convert_sticky_fx4
  input :fic_fxtod_sticky_fx4
  input :fic_ftoi_nx_fx4
  input :fic_ftox_nx_fx4
  input :fic_bzf31msb_fx2
  input :fic_bzf32lsb_fx2
  input :fic_bof22msb_fx2
  output :fpc_lzd_override_fx4
  output :fpc_sp_source_fx3
  input :fdc_finish_fltd_early
  input :fdc_finish_flts_early
  input :fdc_finish_int_early
  input :fdc_flt_inexact
  input :fdc_xicc_z_early, width: 2
  input :fdc_icc_v_early
  input :fdc_dec_exp_early
  output :fpc_pre_div_flush_fx2
  output :fpc_div_default_res_fx2
  input :fdd_result, width: 33
  input :fdd_pte_cla_early_b63
  input :fgu_mul_result_fx5, width: 55
  input :fpy_sticky_dp_fx5
  input :fpy_sticky_sp_fx5
  input :fpy_xicc_z_fx5, width: 2
  input :dec_frf_r1_odd32b_d
  input :dec_frf_r2_odd32b_d
  input :dec_flush_f1
  input :dec_flush_f2
  input :dec_fgu_fmov_vld_m
  input :dec_valid_e, width: 2
  input :dec_frf_store_d
  input :fec_cecc_fx2
  input :fec_uecc_fx2
  output :fpc_frf_store_vld_fx1
  output :fpc_gsr0_mask_sel_fx3, width: 2
  output :fpc_gsr1_mask_sel_fx3, width: 2
  output :fpc_gsr2_mask_sel_fx3, width: 2
  output :fpc_gsr3_mask_sel_fx3, width: 2
  output :fpc_gsr4_mask_sel_fx3, width: 2
  output :fpc_gsr5_mask_sel_fx3, width: 2
  output :fpc_gsr6_mask_sel_fx3, width: 2
  output :fpc_gsr7_mask_sel_fx3, width: 2
  output :fpc_gsr_scale_fx4, width: 5
  output :fpc_gsr_align_fx4, width: 3
  output :fpc_gsr_asr_11bits_fx4, width: 11
  input :l2clk
  input :scan_in
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :mbi_run
  input :in_rngl_cdbus, width: 28
  output :scan_out
  output :wmr_scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk_pm2
  wire :l1clk_pm1
  wire :spares_scanin
  wire :spares_scanout
  wire :e_00_scanin
  wire :e_00_scanout
  wire :r1_odd32b_e
  wire :r2_odd32b_e
  wire :frf_store_e
  wire :fx1_00_scanin
  wire :fx1_00_scanout
  wire :i_fst_valid_fx1, width: 2
  wire :fx1_01_scanin
  wire :fx1_01_scanout
  wire :r1_odd32b_fx1
  wire :r2_odd32b_fx1
  wire :tid_fx1, width: 3
  wire :frf_store_fx1
  wire :exu_src_fx1
  wire :mbist_run_1f
  wire :fst_valid_fx1
  wire :int_rs2_zero_fx1
  wire :idiv0_trap_fx1
  wire :eintx_sel_fx1, width: 4
  wire :fp_dual_source_fx1
  wire :fp_source_fx1
  wire :eadjx_sel_fx1, width: 3
  wire :rd_mode_fx1, width: 2
  wire :gsr_im_fx3
  wire :gsr_irnd_fx3, width: 2
  wire :ns_mode_fx1
  wire :rs1_sign_fx1
  wire :rs2_sign_fx1
  wire :fadd_logical_sub_fx1
  wire :logical_sub_fx1
  wire :fadd_logical_add_fx1
  wire :aux_enable_ovf_fx1
  wire :fmul_enable_ovf_predict_fx1
  wire :aux_eint_ovf_fx1
  wire :aux_eint_emax_fx1
  wire :aux_eint_emaxp1_fx1
  wire :fadd_ovf_predict_fx1
  wire :fdtos_ovf_predict_fx1
  wire :fdtos_ovf_detect_fx1
  wire :fmul_ovf_predict_fx1
  wire :fmul_ovf_detect_fx1
  wire :fdiv_ovf_predict_fx1
  wire :fdiv_ovf_detect_fx1
  wire :aux_enable_unf_fx1
  wire :fdiv_enable_unf_predict_fx1
  wire :aux_eint_unf_fx1
  wire :aux_eint_emin_fx1
  wire :aux_eint_eminm1_fx1
  wire :aux_eint_eminm2_fx1
  wire :fdtos_guf_detect_fx1
  wire :fmul_guf_detect_fx1
  wire :fdiv_guf_detect_fx1
  wire :fdtos_unf_predict_fx1
  wire :fdtos_unf_detect_fx1
  wire :fmul_unf_predict_fx1
  wire :fmul_unf_detect_fx1
  wire :fdiv_unf_predict_fx1
  wire :fdiv_unf_detect_fx1
  wire :snan_or_inf_fx1
  wire :nan_or_inf_fx1
  wire :large_maxint_predict_fx1
  wire :fadd_unf_predict_fx1
  wire :fadd_fcvt_denorm_detect_fx1
  wire :fmul_denorm_detect_fx1
  wire :q_fmul_unf_predict_fx1
  wire :i_predict_fx1
  wire :fx2_00_scanin
  wire :fx2_00_scanout
  wire :itype_fx2, width: 3
  wire :dtype_fx2, width: 3
  wire :stype_fx2, width: 2
  wire :sign_instr_fx2
  wire :i_idiv0_trap_fx2
  wire :dec_flush_fx2
  wire :dec_valid_fx2
  wire :fmov_vld_fx2
  wire :div_valid_fx2
  wire :divq_valid_fx2
  wire :aux_rs2_fmt_fx2
  wire :fpx_nv_vld_fx2
  wire :fpx_of_vld_fx2
  wire :fpx_uf_vld_fx2
  wire :fpx_dz_vld_fx2
  wire :fpx_nx_vld_fx2
  wire :fpx_unfin_vld_fx2
  wire :fcmpe_fx2
  wire :fp_source_fx2
  wire :fp_dual_source_fx2
  wire :rs1_sign_fx2
  wire :rs2_sign_fx2
  wire :fadd_logical_sub_fx2
  wire :logical_sub_fx2
  wire :fadd_logical_add_fx2
  wire :hi_aof_fx2
  wire :lo_aof_fx2
  wire :aux_eint_eminm1_fx2
  wire :aux_eint_eminm2_fx2
  wire :aux_enable_unf_fx2
  wire :rd_mode_fx2, width: 2
  wire :ns_mode_fx2
  wire :fst_valid_fx2
  wire :gsr_imirnd_fx2, width: 3
  wire :fgx_pdist_fx2
  wire :exu_src_fx2
  wire :fx2_01_scanin
  wire :fx2_01_scanout
  wire :mulscc_fx2
  wire :mulscc_y_src_fx2_b0
  wire :rs2_exp_fx2, width: 11
  wire :saverestore_fx2
  wire :fx2_02_scanin
  wire :fx2_02_scanout
  wire :i_w1_vld_fx2, width: 2
  wire :w1_odd32b_fx2
  wire :aux_eint_fx2, width: 11
  wire :tid_fx2, width: 3
  wire :fx2_03_scanin
  wire :fx2_03_scanout
  wire :rs1_fx2_b63
  wire :rs1_fx2_b47
  wire :rs1_fx2_b31
  wire :rs1_fx2_b15
  wire :fx2_04_scanin
  wire :fx2_04_scanout
  wire :rs2_fx2_b63
  wire :rs2_fx2_b47
  wire :rs2_fx2_b31
  wire :rs2_fx2_b15
  wire :fx2_05_scanin
  wire :fx2_05_scanout
  wire :azf_fx2
  wire :bzf_fx2
  wire :aoe_fx2
  wire :boe_fx2
  wire :aze_fx2
  wire :bze_fx2
  wire :fx2_06_scanin
  wire :fx2_06_scanout
  wire :fsr_tem_fx2, width: 5
  wire :rs1_fmt_fx2
  wire :rs2_fmt_fx2
  wire :fx2_07_scanin
  wire :fx2_07_scanout
  wire :fadd_ovf_predict_fx2
  wire :fdtos_ovf_predict_fx2
  wire :fdtos_ovf_detect_fx2
  wire :fmul_ovf_predict_fx2
  wire :fmul_ovf_detect_fx2
  wire :fdiv_ovf_predict_fx2
  wire :fdiv_ovf_detect_fx2
  wire :fdtos_unf_predict_fx2
  wire :fdtos_unf_detect_fx2
  wire :fmul_unf_predict_fx2
  wire :fmul_unf_detect_fx2
  wire :fdiv_unf_predict_fx2
  wire :fdiv_unf_detect_fx2
  wire :fdtos_guf_detect_fx2
  wire :fmul_guf_detect_fx2
  wire :fdiv_guf_detect_fx2
  wire :i_predict_fx2
  wire :fmul_denorm_detect_fx2
  wire :q_fmul_unf_predict_fx2
  wire :fadd_fcvt_denorm_detect_fx2
  wire :fx2_08_scanin
  wire :fx2_08_scanout
  wire :in_rngl_cdbus_1f, width: 28
  wire :exu_flush_fx2
  wire :gsr_align_fx2, width: 3
  wire :w1_vld_fx2, width: 2
  wire :fsr_w1_vld_fx2, width: 2
  wire :gsr_w_vld_fx2, width: 2
  wire :fgx_siam_fx2
  wire :sign_nan_fx2
  wire :nan_rs2prop_fx2
  wire :nan_rs1prop_fx2
  wire :sign_inter_sel_fx2, width: 5
  wire :a_nan_fx2
  wire :b_nan_fx2
  wire :sign_inter_fx2
  wire :sp_odd_exp_fx2
  wire :sp_even_exp_fx2
  wire :dp_odd_exp_fx2
  wire :dp_even_exp_fx2
  wire :fpd_eint_fx2, width: 11
  wire :fcmpgt16_fx2, width: 4
  wire :gt32_fx2, width: 2
  wire :fcmpgt32_fx2, width: 2
  wire :fcmple16_fx2, width: 4
  wire :le32_fx2, width: 2
  wire :fcmple32_fx2, width: 2
  wire :fcmpeq16_fx2, width: 4
  wire :fcmpeq32_fx2, width: 2
  wire :fcmpne16_fx2, width: 4
  wire :fcmpne32_fx2, width: 2
  wire :fcmpgt16_sel_fx2
  wire :fcmpgt32_sel_fx2
  wire :fcmple16_sel_fx2
  wire :fcmple32_sel_fx2
  wire :fcmpne16_sel_fx2
  wire :fcmpne32_sel_fx2
  wire :fcmpeq16_sel_fx2
  wire :fcmpeq32_sel_fx2
  wire :vis_cmp_result_fx2, width: 4
  wire :a_zero_fx2
  wire :a_denorm_fx2
  wire :a_inf_fx2
  wire :a_snan_fx2
  wire :b_zero_fx2
  wire :b_denorm_fx2
  wire :b_inf_fx2
  wire :b_snan_fx2
  wire :b_qnan_fx2
  wire :unfin_src_fx2
  wire :inf_src_result_fx2
  wire :zero_src_result_fx2
  wire :inf_maxint_result_fx2
  wire :nan_maxint_result_fx2
  wire :nan_default_result_fx2
  wire :fpx_dzc_fx2
  wire :i_fxp_nvc_fx2
  wire :fcmp_nvc_fx2
  wire :local_predict_fx2
  wire :qthenan_fx2
  wire :rm_near_dp_fx2
  wire :rm_directed_dp_fx2
  wire :rm_near_sp_fx2
  wire :rm_directed_sp_fx2
  wire :fdiv_aof_bzf_fx2
  wire :fmul_den2nor_m2_predict_fx2
  wire :fdiv_den2nor_m1_predict_fx2
  wire :fdiv_den2nor_sp_fx2
  wire :fdiv_den2nor_dp_fx2
  wire :mse_zeros_fx2
  wire :mse_ones_fx2
  wire :mle_zeros_fx2
  wire :mass_align_fx2
  wire :mass_align_sticky_fx2
  wire :int_res_sel_fx2, width: 5
  wire :i_pre_div_flush_fx2
  wire :idiv0_trap_fx2
  wire :aboe_fx2
  wire :abze_fx2
  wire :gsr0_mask_sel_fx2, width: 2
  wire :gsr1_mask_sel_fx2, width: 2
  wire :gsr2_mask_sel_fx2, width: 2
  wire :gsr3_mask_sel_fx2, width: 2
  wire :gsr4_mask_sel_fx2, width: 2
  wire :gsr5_mask_sel_fx2, width: 2
  wire :gsr6_mask_sel_fx2, width: 2
  wire :gsr7_mask_sel_fx2, width: 2
  wire :sp_source_fx2
  wire :ecc_trap_fx2
  wire :fx3_00_scanin
  wire :fx3_00_scanout
  wire :i_w1_vld_fx3, width: 2
  wire :itype_fx3, width: 3
  wire :dtype_fx3, width: 3
  wire :stype_fx3, width: 2
  wire :tid_fx3, width: 3
  wire :fx3_01_scanin
  wire :fx3_01_scanout
  wire :vis_cmp_result_fx3, width: 4
  wire :int_res_sel_fx3, width: 5
  wire :fpd_eint_fx3, width: 11
  wire :fx3_02_scanin
  wire :fx3_02_scanout
  wire :rs1_fx3_b31
  wire :rs2_fx3_b31
  wire :rs2_exp_fx3, width: 11
  wire :fx3_03_scanin
  wire :fx3_03_scanout
  wire :bzf_fx3
  wire :bze_fx3
  wire :a_nan_fx3
  wire :b_nan_fx3
  wire :fx3_04_scanin
  wire :fx3_04_scanout
  wire :fsr_tem_fx3, width: 5
  wire :fx3_05_scanin
  wire :fx3_05_scanout
  wire :inf_src_result_fx3
  wire :zero_src_result_fx3
  wire :inf_maxint_result_fx3
  wire :nan_maxint_result_fx3
  wire :nan_default_result_fx3
  wire :qthenan_fx3
  wire :bzf31msb_fx3
  wire :fmul_den2nor_m2_predict_fx3
  wire :fdiv_den2nor_sp_fx3
  wire :fdiv_den2nor_dp_fx3
  wire :fx3_06_scanin
  wire :fx3_06_scanout
  wire :i_idiv0_trap_fx3
  wire :dec_flush_fx3
  wire :sign_inter_fx3
  wire :div_valid_fx3
  wire :divq_valid_fx3
  wire :logical_sub_fx3
  wire :i_fsr_w1_vld_fx3, width: 2
  wire :w1_odd32b_fx3
  wire :mass_align_sticky_fx3
  wire :fadd_logical_sub_fx3
  wire :fsr_store_fx3
  wire :i_fgx_siam_fx3
  wire :i_gsr_w_vld_fx3
  wire :gsr_asr_tid_fx3, width: 3
  wire :rm_near_sp_fx3
  wire :rm_near_dp_fx3
  wire :rm_directed_sp_fx3
  wire :rm_directed_dp_fx3
  wire :aboe_fx3
  wire :abze_fx3
  wire :div_default_res_fx3
  wire :fgx_pdist_fx3
  wire :fx3_07_scanin
  wire :fx3_07_scanout
  wire :fadd_ovf_predict_fx3
  wire :fdtos_ovf_predict_fx3
  wire :fdtos_ovf_detect_fx3
  wire :fmul_ovf_predict_fx3
  wire :fmul_ovf_detect_fx3
  wire :fdiv_ovf_predict_fx3
  wire :fdiv_ovf_detect_fx3
  wire :fdtos_unf_predict_fx3
  wire :fdtos_unf_detect_fx3
  wire :fmul_unf_predict_fx3
  wire :fmul_unf_detect_fx3
  wire :fdiv_unf_predict_fx3
  wire :fdiv_unf_detect_fx3
  wire :bof22msb_fx3
  wire :fdtos_guf_detect_fx3
  wire :fmul_guf_detect_fx3
  wire :fdiv_guf_detect_fx3
  wire :unfin_src_fx3
  wire :fx3_08_scanin
  wire :fx3_08_scanout
  wire :gsr0_mask_sel_fx3, width: 2
  wire :gsr1_mask_sel_fx3, width: 2
  wire :gsr2_mask_sel_fx3, width: 2
  wire :gsr3_mask_sel_fx3, width: 2
  wire :gsr4_mask_sel_fx3, width: 2
  wire :gsr5_mask_sel_fx3, width: 2
  wire :gsr6_mask_sel_fx3, width: 2
  wire :gsr7_mask_sel_fx3, width: 2
  wire :fx3_09_scanin
  wire :fx3_09_scanout
  wire :in_rngl_cdbus_2f_b27_25, width: 3
  wire :in_rngl_cdbus_2f, width: 8
  wire :gsr_align_fx3, width: 3
  wire :gsr_imirnd_fx3, width: 3
  wire :fx3_10_scanin
  wire :fx3_10_scanout
  wire :fpx_unfin_vld_fx3
  wire :ns_mode_fx3
  wire :fpx_of_vld_fx3
  wire :fpx_uf_vld_fx3
  wire :fpx_nx_vld_fx3
  wire :ecc_trap_fx3
  wire :fpx_dzc_fx3
  wire :i_fxp_nvc_fx3
  wire :rng_wr_gsr_4f
  wire :gsr_w_vld_fx3
  wire :fgx_siam_fx3
  wire :idiv0_trap_fx3
  wire :w1_vld_fx3, width: 2
  wire :fsr_w1_vld_fx3, width: 2
  wire :lzd_override_fx3
  wire :div_dec_issue_fx3
  wire :div_divq_issue_fx3
  wire :div_divq_load_fx3
  wire :div_hold_fx3
  wire :fdiv_ovf_predict_inf_fx3
  wire :fdiv_ovf_predict_max_fx3
  wire :div_eint_in_fx3, width: 19
  wire :divq_eint_fx4, width: 19
  wire :div_eint_fx4, width: 19
  wire :divq_eint_in_fx3, width: 19
  wire :dpint_zero_fx3
  wire :spint_zero_fx3
  wire :fpint_zero_fx3
  wire :dp_large_maxint_result_fx3
  wire :sp_large_maxint_result_fx3
  wire :maxint_result_fx3
  wire :fpx_nvc_fx3
  wire :gsr0_11bits_fx3, width: 11
  wire :in_rngl_cdbus_3f_b27_25, width: 3
  wire :in_rngl_cdbus_3f, width: 8
  wire :gsr0_11bits_fx4, width: 11
  wire :gsr1_11bits_fx3, width: 11
  wire :gsr1_11bits_fx4, width: 11
  wire :gsr2_11bits_fx3, width: 11
  wire :gsr2_11bits_fx4, width: 11
  wire :gsr3_11bits_fx3, width: 11
  wire :gsr3_11bits_fx4, width: 11
  wire :gsr4_11bits_fx3, width: 11
  wire :gsr4_11bits_fx4, width: 11
  wire :gsr5_11bits_fx3, width: 11
  wire :gsr5_11bits_fx4, width: 11
  wire :gsr6_11bits_fx3, width: 11
  wire :gsr6_11bits_fx4, width: 11
  wire :gsr7_11bits_fx3, width: 11
  wire :gsr7_11bits_fx4, width: 11
  wire :gsr_11bits_fx3, width: 8
  wire :gsr_asr_11bits_fx3, width: 11
  wire :gsr_imirnd_held_fx3, width: 3
  wire :siam_1ahead_sel_fx3
  wire :siam_2ahead_sel_fx3
  wire :siam_none_sel_fx3
  wire :fx4_00_scanin
  wire :fx4_00_scanout
  wire :rs1_fx4_b31
  wire :rs2_fx4_b31
  wire :rd_mode_fx4, width: 2
  wire :fx4_01_scanin
  wire :fx4_01_scanout
  wire :i_w1_vld_fx4, width: 2
  wire :fcc_fx4, width: 2
  wire :fcc_vld_fx4, width: 4
  wire :idiv0_trap_fx4
  wire :sign_inter_fx4
  wire :logical_sub_fx4
  wire :fpint_zero_fx4
  wire :i_fsr_w1_vld_fx4, width: 2
  wire :a_nan_fx4
  wire :b_nan_fx4
  wire :byte_unsure_x_dp_fx4, width: 2
  wire :byte_unsure_x_sp_fx4, width: 2
  wire :w1_odd32b_fx4
  wire :mass_align_sticky_fx4
  wire :fadd_logical_sub_fx4
  wire :fsr_store_fx4
  wire :fmul_den2nor_m2_predict_fx4
  wire :fdiv_den2nor_sp_fx4
  wire :fdiv_den2nor_dp_fx4
  wire :rm_near_sp_fx4
  wire :rm_near_dp_fx4
  wire :rm_directed_sp_fx4
  wire :rm_directed_dp_fx4
  wire :aboe_fx4
  wire :abze_fx4
  wire :div_default_res_fx4
  wire :dec_flush_fx4
  wire :tlu_flush_fgu_fx4
  wire :fx4_02_scanin
  wire :fx4_02_scanout
  wire :vis_cmp_result_fx4, width: 4
  wire :itype_fx4, width: 3
  wire :dtype_fx4, width: 3
  wire :fx4_03_scanin
  wire :fx4_03_scanout
  wire :fx4_04_scanin
  wire :fx4_04_scanout
  wire :fsr_tem_fx4, width: 5
  wire :fx4_05_scanin
  wire :fx4_05_scanout
  wire :inf_src_result_fx4
  wire :zero_src_result_fx4
  wire :nan_default_result_fx4
  wire :maxint_result_fx4
  wire :fx4_06_scanin
  wire :fx4_06_scanout
  wire :fadd_ovf_predict_fx4
  wire :fdtos_ovf_predict_fx4
  wire :fdtos_ovf_detect_fx4
  wire :fmul_ovf_predict_fx4
  wire :fmul_ovf_detect_fx4
  wire :fdiv_ovf_detect_fx4
  wire :fdtos_unf_predict_fx4
  wire :fdtos_unf_detect_fx4
  wire :fmul_unf_predict_fx4
  wire :fmul_unf_detect_fx4
  wire :fdiv_unf_detect_fx4
  wire :bof22msb_fx4
  wire :fdtos_guf_detect_fx4
  wire :fmul_guf_detect_fx4
  wire :fdiv_guf_detect_fx4
  wire :unfin_src_fx4
  wire :fx4_07_wmr_scanin
  wire :fx4_07_wmr_scanout
  wire :fx4_08_scanin
  wire :fx4_08_scanout
  wire :fpx_unfin_vld_fx4
  wire :ns_mode_fx4
  wire :fpx_of_vld_fx4
  wire :fpx_uf_vld_fx4
  wire :fpx_nx_vld_fx4
  wire :ecc_trap_fx4
  wire :fpx_dzc_fx4
  wire :fpx_nvc_fx4
  wire :fx4_09_scanin
  wire :fx4_09_scanout
  wire :fx4_10_scanin
  wire :fx4_10_scanout
  wire :stfsr_exception_fx4
  wire :fx4_11_scanin
  wire :fx4_11_scanout
  wire :maxpos_result_fx4
  wire :maxneg_result_fx4
  wire :int_sel_fx4, width: 4
  wire :mulscc_iccn_fx4
  wire :mulscc_iccc_fx4
  wire :mulscc_iccv_fx4
  wire :exp_sel_mul_fx4
  wire :fpd_const_sel, width: 2
  wire :fpd_exp_res, width: 11
  wire :sign_retain_zero_fx4
  wire :sign_zero_fx4
  wire :add_ma_cout_fx4
  wire :convert_fmt_1xx_fx4
  wire :convert_fmt_01x_fx4
  wire :fxtod_fmt_1xx_fx4
  wire :fxtod_fmt_01x_fx4
  wire :add_fmt_1xx_fx4
  wire :add_fmt_01x_fx4
  wire :add_fmt_001_fx4
  wire :aln_fmt_1xx_fx4
  wire :aln_fmt_01x_fx4
  wire :add_lsb_bit_dp_fx4
  wire :add_g_bit_dp_fx4
  wire :add_lsb_bit_sp_fx4
  wire :add_g_bit_sp_fx4
  wire :align_x_bit_dp_fx4
  wire :align_x_bit_sp_fx4
  wire :convert_x_bit_sp_fx4
  wire :fxtod_x_bit_dp_fx4
  wire :add_x_bit_dp_fx4
  wire :add_x_bit_sp_fx4
  wire :fpint_nxc_i_fx4
  wire :fpint_nxc_x_fx4
  wire :fpint_nxc_fx4
  wire :fdtos_den2nor_fx4
  wire :fdiv_fdtos_den2nor_sp_fx4
  wire :w1_vld_fx4, width: 2
  wire :fsr_w1_vld_fx4, width: 2
  wire :fx5_00_scanin
  wire :fx5_00_scanout
  wire :w1_vld_fx5, width: 2
  wire :fcc_fx5, width: 2
  wire :fx5_01_scanin
  wire :fx5_01_scanout
  wire :itype_fx5, width: 3
  wire :dtype_fx5, width: 3
  wire :rd_mode_fx5, width: 2
  wire :fx5_02_scanin
  wire :fx5_02_scanout
  wire :int_res_sel_fx5_b2
  wire :ma_fmt_sel_fx5_b0
  wire :idiv0_trap_fx5
  wire :mulscc_iccn_fx5
  wire :mulscc_iccz_fx5
  wire :mulscc_iccv_fx5
  wire :mulscc_iccc_fx5
  wire :mulscc_xccz_fx5
  wire :idiv_xccz_fx5
  wire :idiv_iccz_fx5
  wire :idiv_iccv_fx5
  wire :sign_inter_fx5
  wire :sign_zero_fx5
  wire :ma_sum_fx5_b10
  wire :fgx_instr_fx5
  wire :w1_odd32b_fx5
  wire :ma_cout_fx5
  wire :fadd_logical_sub_fx5
  wire :fsr_store_fx5
  wire :fmul_den2nor_m2_predict_fx5
  wire :fdiv_fdtos_den2nor_sp_fx5
  wire :fdiv_den2nor_dp_fx5
  wire :aboe_fx5
  wire :fpint_nxc_fx5
  wire :fx5_04_scanin
  wire :fx5_04_scanout
  wire :fsr_tem_fx5, width: 5
  wire :fx5_05_scanin
  wire :fx5_05_scanout
  wire :rm_near_dp_fx5
  wire :rm_near_sp_fx5
  wire :rm_directed_dp_fx5
  wire :rm_directed_sp_fx5
  wire :fx5_06_scanin
  wire :fx5_06_scanout
  wire :add_g_bit_sp_fx5
  wire :add_g_bit_dp_fx5
  wire :add_lsb_bit_sp_fx5
  wire :add_lsb_bit_dp_fx5
  wire :add_x_bit_sp_fx5
  wire :add_x_bit_dp_fx5
  wire :fx5_07_scanin
  wire :fx5_07_scanout
  wire :inf_src_result_fx5
  wire :zero_src_result_fx5
  wire :nan_default_result_fx5
  wire :maxint_result_fx5
  wire :fx5_08_scanin
  wire :fx5_08_scanout
  wire :fadd_ovf_predict_fx5
  wire :fdtos_ovf_predict_fx5
  wire :fdtos_ovf_detect_fx5
  wire :fmul_ovf_predict_fx5
  wire :fmul_ovf_detect_fx5
  wire :fdiv_ovf_detect_fx5
  wire :fdtos_unf_predict_fx5
  wire :fdtos_unf_detect_fx5
  wire :fmul_unf_predict_fx5
  wire :fmul_unf_detect_fx5
  wire :fdiv_unf_detect_fx5
  wire :fdtos_guf_detect_fx5
  wire :fmul_guf_detect_fx5
  wire :fdiv_guf_detect_fx5
  wire :unfin_src_fx5
  wire :fx5_09_scanin
  wire :fx5_09_scanout
  wire :fpx_unfin_vld_fx5
  wire :ns_mode_fx5
  wire :fpx_of_vld_fx5
  wire :fpx_uf_vld_fx5
  wire :fpx_nx_vld_fx5
  wire :ecc_trap_fx5
  wire :fpx_dzc_fx5
  wire :fpx_nvc_fx5
  wire :dp_zero_mant_fx5
  wire :sp_zero_mant_fx5
  wire :zero_mant_fx5
  wire :ovf_detect_inf_fx5
  wire :ovf_predict_inf_fx5
  wire :ovf_detect_max_fx5
  wire :ovf_predict_max_fx5
  wire :unf_detect_fx5
  wire :unf_predict_fx5
  wire :unfin_early_fx5
  wire :fpd_unfin_fx5
  wire :fdiv_den2nor_m0_fx5
  wire :i_fpx_ofc_fx5
  wire :i_fpx_ufc_fx5
  wire :eadj_unf_if_norcout_fx5
  wire :mul_fmt_1xx_fx5
  wire :mul_fmt_01x_fx5
  wire :mul_fmt_m2_fx5
  wire :mul_lsb_bit_dp_fx5
  wire :mul_g_bit_dp_fx5
  wire :mul_x_bit_dp_fx5
  wire :mul_lsb_bit_sp_fx5
  wire :mul_g_bit_sp_fx5
  wire :mul_x_bit_sp_fx5
  wire :mul_rinc_dp_fx5
  wire :mul_rinc_sp_fx5
  wire :mul_rinc_sel_fx5
  wire :add_rinc_dp_fx5
  wire :add_rinc_sp_fx5
  wire :add_rinc_sel_fx5
  wire :ovf_if_rcout_fx5
  wire :fmul_unf_if_nocorl_fx5
  wire :fmul_unf_if_nocorl_sp_fx5
  wire :fmul_unf_if_nocorl_dp_fx5
  wire :i_fpx_nxc_fx5
  wire :div_finish_int_fb
  wire :fb_00_scanin
  wire :fb_00_scanout
  wire :fcc_fb, width: 2
  wire :idiv0_trap_fb
  wire :ovf_if_rcout_fb
  wire :fmul_unf_if_nocorl_sp_fb
  wire :fmul_unf_if_nocorl_dp_fb
  wire :fmul_unf_if_nocorl_fb
  wire :eadj_unf_if_norcout_fb
  wire :implied_bit_fb
  wire :fsr_store_fb
  wire :dec_valid_noflush_fb
  wire :sp_zero_mant_fb
  wire :dp_zero_mant_fb
  wire :div_finish_fltd_fb
  wire :div_finish_flts_fb
  wire :fb_01_scanin
  wire :fb_01_scanout
  wire :i_w1_vld_fb, width: 2
  wire :fb_03_scanin
  wire :fb_03_scanout
  wire :fpx_unfin_vld_fb
  wire :ns_mode_fb
  wire :unfin_early_fb
  wire :fpx_of_vld_fb
  wire :fpx_uf_vld_fb
  wire :ecc_trap_fb
  wire :fpx_dzc_fb
  wire :fpx_nvc_fb
  wire :i_fpx_ofc_fb
  wire :i_fpx_ufc_fb
  wire :i_fpx_nxc_fb
  wire :fdiv_fdtos_den2nor_sp_fb
  wire :fdiv_den2nor_dp_fb
  wire :fdiv_den2nor_m0_fb
  wire :div_dec_exp_fb
  wire :fb_04_scanin
  wire :fb_04_scanout
  wire :fsr_tem_fb, width: 5
  wire :fb_05_scanin
  wire :fb_05_scanout
  wire :i_fpc_fpd_exp_res_b0
  wire :fpd_fsr_ofm_fb
  wire :fpd_fsr_ufm_fb
  wire :fpd_fsr_nxm_fb
  wire :fpx_ofc_fb
  wire :fpx_ufc_fb
  wire :fpx_nxc_fb
  wire :fpd_ofc_fb
  wire :fpd_ufc_fb
  wire :fpd_nxc_fb
  wire :fpx_ieee_trap_fb
  wire :fpx_ftt_fb, width: 2
  wire :fpd_ftt_fb, width: 2
  wire :fpx_aexc_fb, width: 5
  wire :fpd_aexc_fb, width: 5
  wire :fsr_w1_result_fb, width: 12
  wire :fsr_w2_result_fb, width: 12
  wire :fw_00_scanin
  wire :fw_00_scanout
  wire :vss
  wire :vdd
  wire :e_00_din, width: 3
  wire :e_00_dout, width: 3
  wire :fx1_00_dout, width: 2
  wire :fx1_01_din, width: 8
  wire :fx1_01_dout, width: 8
  wire :fx2_00_din, width: 51
  wire :fx2_00_dout, width: 51
  wire :fx2_01_din, width: 14
  wire :fx2_01_dout, width: 14
  wire :fx2_02_din, width: 17
  wire :fx2_02_dout, width: 17
  wire :fx2_03_din, width: 4
  wire :fx2_03_dout, width: 4
  wire :fx2_04_din, width: 4
  wire :fx2_04_dout, width: 4
  wire :fx2_05_din, width: 6
  wire :fx2_05_dout, width: 6
  wire :fx2_06_din, width: 7
  wire :fx2_06_dout, width: 7
  wire :fx2_07_din, width: 20
  wire :fx2_07_dout, width: 20
  wire :fx2_08_din, width: 15
  wire :fx2_08_dout, width: 15
  wire :fx3_00_din, width: 13
  wire :fx3_00_dout, width: 13
  wire :fx3_01_din, width: 20
  wire :fx3_01_dout, width: 20
  wire :fx3_02_din, width: 13
  wire :fx3_02_dout, width: 13
  wire :fx3_03_din, width: 4
  wire :fx3_03_dout, width: 4
  wire :fx3_04_dout, width: 5
  wire :fx3_05_din, width: 10
  wire :fx3_05_dout, width: 10
  wire :fx3_06_din, width: 28
  wire :fx3_06_dout, width: 28
  wire :fx3_07_din, width: 18
  wire :fx3_07_dout, width: 18
  wire :fx3_08_din, width: 16
  wire :fx3_08_dout, width: 16
  wire :fx3_09_din, width: 17
  wire :fx3_09_dout, width: 17
  wire :fx3_10_din, width: 8
  wire :fx3_10_dout, width: 8
  wire :fx4_00_din, width: 4
  wire :fx4_00_dout, width: 4
  wire :fx4_01_din, width: 37
  wire :fx4_01_dout, width: 37
  wire :fx4_02_din, width: 15
  wire :fx4_02_dout, width: 15
  wire :fx4_03_din, width: 38
  wire :fx4_03_dout, width: 38
  wire :fx4_04_dout, width: 5
  wire :fx4_05_din, width: 5
  wire :fx4_05_dout, width: 5
  wire :fx4_06_din, width: 16
  wire :fx4_06_dout, width: 16
  wire :fx4_07_din, width: 88
  wire :fx4_07_dout, width: 88
  wire :fx4_08_din, width: 8
  wire :fx4_08_dout, width: 8
  wire :fx4_09_din, width: 11
  wire :fx4_09_dout, width: 11
  wire :fx4_10_dout
  wire :fx4_11_din, width: 19
  wire :fx4_11_dout, width: 19
  wire :fx5_00_din, width: 8
  wire :fx5_00_dout, width: 8
  wire :fx5_01_din, width: 8
  wire :fx5_01_dout, width: 8
  wire :fx5_02_din, width: 36
  wire :fx5_02_dout, width: 36
  wire :fx5_04_dout, width: 5
  wire :fx5_05_din, width: 4
  wire :fx5_05_dout, width: 4
  wire :fx5_06_din, width: 6
  wire :fx5_06_dout, width: 6
  wire :fx5_07_din, width: 4
  wire :fx5_07_dout, width: 4
  wire :fx5_08_din, width: 15
  wire :fx5_08_dout, width: 15
  wire :fx5_09_din, width: 8
  wire :fx5_09_dout, width: 8
  wire :fb_00_din, width: 16
  wire :fb_00_dout, width: 16
  wire :fb_01_din, width: 3
  wire :fb_01_dout, width: 3
  wire :fb_03_din, width: 16
  wire :fb_03_dout, width: 16
  wire :fb_04_dout, width: 5
  wire :fb_05_din, width: 13
  wire :fb_05_dout, width: 13
  wire :fw_00_din, width: 31
  wire :fw_00_dout, width: 31
  wire :eintx_sel_fx1_0_0
  wire :eintx_sel_fx1_1_1
  wire :eintx_sel_fx1_2_2
  wire :eintx_sel_fx1_3_3
  wire :eadjx_sel_fx1_0_0
  wire :eadjx_sel_fx1_1_1
  wire :eadjx_sel_fx1_2_2
  wire :fpc_i2f_sel_fx1_0_0
  wire :fpc_i2f_sel_fx1_1_1
  wire :fsr_w1_vld_fx2_0_0
  wire :fsr_w1_vld_fx2_1_1
  wire :sign_inter_sel_fx2_0_0
  wire :sign_inter_sel_fx2_1_1
  wire :sign_inter_sel_fx2_2_2
  wire :sign_inter_sel_fx2_3_3
  wire :sign_inter_sel_fx2_4_4
  wire :fcmpgt16_fx2_0_0
  wire :fcmpgt16_fx2_1_1
  wire :fcmpgt16_fx2_2_2
  wire :fcmpgt16_fx2_3_3
  wire :gt32_fx2_0_0
  wire :gt32_fx2_1_1
  wire :fcmpgt32_fx2_0_0
  wire :fcmpgt32_fx2_1_1
  wire :fcmple16_fx2_0_0
  wire :fcmple16_fx2_1_1
  wire :fcmple16_fx2_2_2
  wire :fcmple16_fx2_3_3
  wire :le32_fx2_0_0
  wire :le32_fx2_1_1
  wire :fcmple32_fx2_0_0
  wire :fcmple32_fx2_1_1
  wire :fcmpeq16_fx2_0_0
  wire :fcmpeq16_fx2_1_1
  wire :fcmpeq16_fx2_2_2
  wire :fcmpeq16_fx2_3_3
  wire :fcmpeq32_fx2_0_0
  wire :fcmpeq32_fx2_1_1
  wire :fcmpne16_fx2_0_0
  wire :fcmpne16_fx2_1_1
  wire :fcmpne16_fx2_2_2
  wire :fcmpne16_fx2_3_3
  wire :fcmpne32_fx2_0_0
  wire :fcmpne32_fx2_1_1
  wire :fpc_mse_sel_fx2_0_0
  wire :fpc_mse_sel_fx2_1_1
  wire :fpc_mse_sel_fx2_2_2
  wire :int_res_sel_fx2_0_0
  wire :int_res_sel_fx2_1_1
  wire :int_res_sel_fx2_2_2
  wire :int_res_sel_fx2_3_3
  wire :int_res_sel_fx2_4_4
  wire :gsr0_mask_sel_fx2_0_0
  wire :gsr0_mask_sel_fx2_1_1
  wire :gsr1_mask_sel_fx2_0_0
  wire :gsr1_mask_sel_fx2_1_1
  wire :gsr2_mask_sel_fx2_0_0
  wire :gsr2_mask_sel_fx2_1_1
  wire :gsr3_mask_sel_fx2_0_0
  wire :gsr3_mask_sel_fx2_1_1
  wire :gsr4_mask_sel_fx2_0_0
  wire :gsr4_mask_sel_fx2_1_1
  wire :gsr5_mask_sel_fx2_0_0
  wire :gsr5_mask_sel_fx2_1_1
  wire :gsr6_mask_sel_fx2_0_0
  wire :gsr6_mask_sel_fx2_1_1
  wire :gsr7_mask_sel_fx2_0_0
  wire :gsr7_mask_sel_fx2_1_1
  wire :fsr_w1_vld_fx3_0_0
  wire :fsr_w1_vld_fx3_1_1
  wire :fpc_ma_fmt_sel_fx4_0_0
  wire :fpc_ma_fmt_sel_fx4_1_1
  wire :fpc_ma_fmt_sel_fx4_2_2
  wire :int_sel_fx4_0_0
  wire :int_sel_fx4_2_2
  wire :int_sel_fx4_3_3
  wire :fpd_const_sel_0_0
  wire :fpd_const_sel_1_1
  wire :fsr_w1_vld_fx4_0_0
  wire :fsr_w1_vld_fx4_1_1
  wire :fpc_fconst_sel_fx5_0_0
  wire :fpc_fconst_sel_fx5_1_1
  wire :fpc_fconst_sel_fx5_2_2
  wire :fpc_fconst_sel_fx5_3_3
  wire :fpc_fconst_sel_fx5_4_4
  wire :fpc_result_sel_fx5_0_0
  wire :fpc_result_sel_fx5_2_2
  wire :fpc_result_sel_fx5_3_3
  wire :fpc_result_sel_fx5_4_4
  wire :fpc_result_sel_fx5_5_5
  wire :fpc_ovf_if_rcout_fx5_0_0
  wire :fpc_fpd_exp_res_0_0
  wire :fpc_fpd_exp_res_10_1, width: 10
  wire :in_rngl_cdbus_1f_7_0, width: 8
  wire :in_rngl_cdbus_1f_27_25, width: 3

  instance :clkgen_coreon, FguFpcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_coreon, :l2clk]
  port :coreon_clken => [:clkgen_coreon, :l1en]
  port :pce_ov => [:clkgen_coreon, :pce_ov]
  port :stop => [:clkgen_coreon, :stop]
  port :se => [:clkgen_coreon, :se]
  port [:clkgen_coreon, :l1clk] => :l1clk_pm2

  instance :clkgen_main, FguFpcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_main, :l2clk]
  port :main_clken => [:clkgen_main, :l1en]
  port :pce_ov => [:clkgen_main, :pce_ov]
  port :stop => [:clkgen_main, :stop]
  port :se => [:clkgen_main, :se]
  port [:clkgen_main, :l1clk] => :l1clk_pm1

  instance :spares, FguFpcCtlSpareCtlMacroNum9
  port :l1clk_pm2 => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  instance :e_00, FguFpcCtlMsffCtlMacroWidth3
  port :e_00_din => [:e_00, :din]
  port :l1clk_pm2 => [:e_00, :l1clk]
  port :e_00_scanin => [:e_00, :scan_in]
  port :siclk => [:e_00, :siclk]
  port :soclk => [:e_00, :soclk]
  port [:e_00, :dout] => :e_00_dout
  port [:e_00, :scan_out] => :e_00_scanout

  instance :fx1_00, FguFpcCtlMsffCtlMacroWidth2
  port :dec_valid_e => [:fx1_00, :din]
  port :l1clk_pm1 => [:fx1_00, :l1clk]
  port :fx1_00_scanin => [:fx1_00, :scan_in]
  port :siclk => [:fx1_00, :siclk]
  port :soclk => [:fx1_00, :soclk]
  port [:fx1_00, :dout] => :fx1_00_dout
  port [:fx1_00, :scan_out] => :fx1_00_scanout

  instance :fx1_01, FguFpcCtlMsffCtlMacroWidth8
  port :fx1_01_din => [:fx1_01, :din]
  port :l1clk_pm1 => [:fx1_01, :l1clk]
  port :fx1_01_scanin => [:fx1_01, :scan_in]
  port :siclk => [:fx1_01, :siclk]
  port :soclk => [:fx1_01, :soclk]
  port [:fx1_01, :dout] => :fx1_01_dout
  port [:fx1_01, :scan_out] => :fx1_01_scanout

  instance :fx2_00, FguFpcCtlMsffCtlMacroWidth51
  port :fx2_00_din => [:fx2_00, :din]
  port :l1clk_pm1 => [:fx2_00, :l1clk]
  port :fx2_00_scanin => [:fx2_00, :scan_in]
  port :siclk => [:fx2_00, :siclk]
  port :soclk => [:fx2_00, :soclk]
  port [:fx2_00, :dout] => :fx2_00_dout
  port [:fx2_00, :scan_out] => :fx2_00_scanout

  instance :fx2_01, FguFpcCtlMsffCtlMacroWidth14
  port :fx2_01_din => [:fx2_01, :din]
  port :l1clk_pm1 => [:fx2_01, :l1clk]
  port :fx2_01_scanin => [:fx2_01, :scan_in]
  port :siclk => [:fx2_01, :siclk]
  port :soclk => [:fx2_01, :soclk]
  port [:fx2_01, :dout] => :fx2_01_dout
  port [:fx2_01, :scan_out] => :fx2_01_scanout

  instance :fx2_02, FguFpcCtlMsffCtlMacroWidth17
  port :fx2_02_din => [:fx2_02, :din]
  port :l1clk_pm1 => [:fx2_02, :l1clk]
  port :fx2_02_scanin => [:fx2_02, :scan_in]
  port :siclk => [:fx2_02, :siclk]
  port :soclk => [:fx2_02, :soclk]
  port [:fx2_02, :dout] => :fx2_02_dout
  port [:fx2_02, :scan_out] => :fx2_02_scanout

  instance :fx2_03, FguFpcCtlMsffCtlMacroWidth4
  port :fx2_03_din => [:fx2_03, :din]
  port :l1clk_pm1 => [:fx2_03, :l1clk]
  port :fx2_03_scanin => [:fx2_03, :scan_in]
  port :siclk => [:fx2_03, :siclk]
  port :soclk => [:fx2_03, :soclk]
  port [:fx2_03, :dout] => :fx2_03_dout
  port [:fx2_03, :scan_out] => :fx2_03_scanout

  instance :fx2_04, FguFpcCtlMsffCtlMacroWidth4
  port :fx2_04_din => [:fx2_04, :din]
  port :l1clk_pm1 => [:fx2_04, :l1clk]
  port :fx2_04_scanin => [:fx2_04, :scan_in]
  port :siclk => [:fx2_04, :siclk]
  port :soclk => [:fx2_04, :soclk]
  port [:fx2_04, :dout] => :fx2_04_dout
  port [:fx2_04, :scan_out] => :fx2_04_scanout

  instance :fx2_05, FguFpcCtlMsffCtlMacroWidth6
  port :fx2_05_din => [:fx2_05, :din]
  port :l1clk_pm1 => [:fx2_05, :l1clk]
  port :fx2_05_scanin => [:fx2_05, :scan_in]
  port :siclk => [:fx2_05, :siclk]
  port :soclk => [:fx2_05, :soclk]
  port [:fx2_05, :dout] => :fx2_05_dout
  port [:fx2_05, :scan_out] => :fx2_05_scanout

  instance :fx2_06, FguFpcCtlMsffCtlMacroWidth7
  port :fx2_06_din => [:fx2_06, :din]
  port :l1clk_pm1 => [:fx2_06, :l1clk]
  port :fx2_06_scanin => [:fx2_06, :scan_in]
  port :siclk => [:fx2_06, :siclk]
  port :soclk => [:fx2_06, :soclk]
  port [:fx2_06, :dout] => :fx2_06_dout
  port [:fx2_06, :scan_out] => :fx2_06_scanout

  instance :fx2_07, FguFpcCtlMsffCtlMacroWidth20
  port :fx2_07_din => [:fx2_07, :din]
  port :l1clk_pm1 => [:fx2_07, :l1clk]
  port :fx2_07_scanin => [:fx2_07, :scan_in]
  port :siclk => [:fx2_07, :siclk]
  port :soclk => [:fx2_07, :soclk]
  port [:fx2_07, :dout] => :fx2_07_dout
  port [:fx2_07, :scan_out] => :fx2_07_scanout

  instance :fx2_08, FguFpcCtlMsffCtlMacroWidth15
  port :fx2_08_din => [:fx2_08, :din]
  port :l1clk_pm2 => [:fx2_08, :l1clk]
  port :fx2_08_scanin => [:fx2_08, :scan_in]
  port :siclk => [:fx2_08, :siclk]
  port :soclk => [:fx2_08, :soclk]
  port [:fx2_08, :dout] => :fx2_08_dout
  port [:fx2_08, :scan_out] => :fx2_08_scanout

  instance :fx3_00, FguFpcCtlMsffCtlMacroWidth13
  port :fx3_00_din => [:fx3_00, :din]
  port :l1clk_pm1 => [:fx3_00, :l1clk]
  port :fx3_00_scanin => [:fx3_00, :scan_in]
  port :siclk => [:fx3_00, :siclk]
  port :soclk => [:fx3_00, :soclk]
  port [:fx3_00, :dout] => :fx3_00_dout
  port [:fx3_00, :scan_out] => :fx3_00_scanout

  instance :fx3_01, FguFpcCtlMsffCtlMacroWidth20
  port :fx3_01_din => [:fx3_01, :din]
  port :l1clk_pm1 => [:fx3_01, :l1clk]
  port :fx3_01_scanin => [:fx3_01, :scan_in]
  port :siclk => [:fx3_01, :siclk]
  port :soclk => [:fx3_01, :soclk]
  port [:fx3_01, :dout] => :fx3_01_dout
  port [:fx3_01, :scan_out] => :fx3_01_scanout

  instance :fx3_02, FguFpcCtlMsffCtlMacroWidth13
  port :fx3_02_din => [:fx3_02, :din]
  port :l1clk_pm1 => [:fx3_02, :l1clk]
  port :fx3_02_scanin => [:fx3_02, :scan_in]
  port :siclk => [:fx3_02, :siclk]
  port :soclk => [:fx3_02, :soclk]
  port [:fx3_02, :dout] => :fx3_02_dout
  port [:fx3_02, :scan_out] => :fx3_02_scanout

  instance :fx3_03, FguFpcCtlMsffCtlMacroWidth4
  port :fx3_03_din => [:fx3_03, :din]
  port :l1clk_pm1 => [:fx3_03, :l1clk]
  port :fx3_03_scanin => [:fx3_03, :scan_in]
  port :siclk => [:fx3_03, :siclk]
  port :soclk => [:fx3_03, :soclk]
  port [:fx3_03, :dout] => :fx3_03_dout
  port [:fx3_03, :scan_out] => :fx3_03_scanout

  instance :fx3_04, FguFpcCtlMsffCtlMacroWidth5
  port :fsr_tem_fx2 => [:fx3_04, :din]
  port :l1clk_pm1 => [:fx3_04, :l1clk]
  port :fx3_04_scanin => [:fx3_04, :scan_in]
  port :siclk => [:fx3_04, :siclk]
  port :soclk => [:fx3_04, :soclk]
  port [:fx3_04, :dout] => :fx3_04_dout
  port [:fx3_04, :scan_out] => :fx3_04_scanout

  instance :fx3_05, FguFpcCtlMsffCtlMacroWidth10
  port :fx3_05_din => [:fx3_05, :din]
  port :l1clk_pm1 => [:fx3_05, :l1clk]
  port :fx3_05_scanin => [:fx3_05, :scan_in]
  port :siclk => [:fx3_05, :siclk]
  port :soclk => [:fx3_05, :soclk]
  port [:fx3_05, :dout] => :fx3_05_dout
  port [:fx3_05, :scan_out] => :fx3_05_scanout

  instance :fx3_06, FguFpcCtlMsffCtlMacroWidth28
  port :fx3_06_din => [:fx3_06, :din]
  port :l1clk_pm1 => [:fx3_06, :l1clk]
  port :fx3_06_scanin => [:fx3_06, :scan_in]
  port :siclk => [:fx3_06, :siclk]
  port :soclk => [:fx3_06, :soclk]
  port [:fx3_06, :dout] => :fx3_06_dout
  port [:fx3_06, :scan_out] => :fx3_06_scanout

  instance :fx3_07, FguFpcCtlMsffCtlMacroWidth18
  port :fx3_07_din => [:fx3_07, :din]
  port :l1clk_pm1 => [:fx3_07, :l1clk]
  port :fx3_07_scanin => [:fx3_07, :scan_in]
  port :siclk => [:fx3_07, :siclk]
  port :soclk => [:fx3_07, :soclk]
  port [:fx3_07, :dout] => :fx3_07_dout
  port [:fx3_07, :scan_out] => :fx3_07_scanout

  instance :fx3_08, FguFpcCtlMsffCtlMacroWidth16
  port :fx3_08_din => [:fx3_08, :din]
  port :l1clk_pm1 => [:fx3_08, :l1clk]
  port :fx3_08_scanin => [:fx3_08, :scan_in]
  port :siclk => [:fx3_08, :siclk]
  port :soclk => [:fx3_08, :soclk]
  port [:fx3_08, :dout] => :fx3_08_dout
  port [:fx3_08, :scan_out] => :fx3_08_scanout

  instance :fx3_09, FguFpcCtlMsffCtlMacroWidth17
  port :fx3_09_din => [:fx3_09, :din]
  port :l1clk_pm1 => [:fx3_09, :l1clk]
  port :fx3_09_scanin => [:fx3_09, :scan_in]
  port :siclk => [:fx3_09, :siclk]
  port :soclk => [:fx3_09, :soclk]
  port [:fx3_09, :dout] => :fx3_09_dout
  port [:fx3_09, :scan_out] => :fx3_09_scanout

  instance :fx3_10, FguFpcCtlMsffCtlMacroWidth8
  port :fx3_10_din => [:fx3_10, :din]
  port :l1clk_pm1 => [:fx3_10, :l1clk]
  port :fx3_10_scanin => [:fx3_10, :scan_in]
  port :siclk => [:fx3_10, :siclk]
  port :soclk => [:fx3_10, :soclk]
  port [:fx3_10, :dout] => :fx3_10_dout
  port [:fx3_10, :scan_out] => :fx3_10_scanout

  instance :fx4_00, FguFpcCtlMsffCtlMacroWidth4
  port :fx4_00_din => [:fx4_00, :din]
  port :l1clk_pm1 => [:fx4_00, :l1clk]
  port :fx4_00_scanin => [:fx4_00, :scan_in]
  port :siclk => [:fx4_00, :siclk]
  port :soclk => [:fx4_00, :soclk]
  port [:fx4_00, :dout] => :fx4_00_dout
  port [:fx4_00, :scan_out] => :fx4_00_scanout

  instance :fx4_01, FguFpcCtlMsffCtlMacroWidth37
  port :fx4_01_din => [:fx4_01, :din]
  port :l1clk_pm1 => [:fx4_01, :l1clk]
  port :fx4_01_scanin => [:fx4_01, :scan_in]
  port :siclk => [:fx4_01, :siclk]
  port :soclk => [:fx4_01, :soclk]
  port [:fx4_01, :dout] => :fx4_01_dout
  port [:fx4_01, :scan_out] => :fx4_01_scanout

  instance :fx4_02, FguFpcCtlMsffCtlMacroWidth15
  port :fx4_02_din => [:fx4_02, :din]
  port :l1clk_pm1 => [:fx4_02, :l1clk]
  port :fx4_02_scanin => [:fx4_02, :scan_in]
  port :siclk => [:fx4_02, :siclk]
  port :soclk => [:fx4_02, :soclk]
  port [:fx4_02, :dout] => :fx4_02_dout
  port [:fx4_02, :scan_out] => :fx4_02_scanout

  instance :fx4_03, FguFpcCtlMsffCtlMacroWidth38
  port :fx4_03_din => [:fx4_03, :din]
  port :l1clk_pm1 => [:fx4_03, :l1clk]
  port :fx4_03_scanin => [:fx4_03, :scan_in]
  port :siclk => [:fx4_03, :siclk]
  port :soclk => [:fx4_03, :soclk]
  port [:fx4_03, :dout] => :fx4_03_dout
  port [:fx4_03, :scan_out] => :fx4_03_scanout

  instance :fx4_04, FguFpcCtlMsffCtlMacroWidth5
  port :fsr_tem_fx3 => [:fx4_04, :din]
  port :l1clk_pm1 => [:fx4_04, :l1clk]
  port :fx4_04_scanin => [:fx4_04, :scan_in]
  port :siclk => [:fx4_04, :siclk]
  port :soclk => [:fx4_04, :soclk]
  port [:fx4_04, :dout] => :fx4_04_dout
  port [:fx4_04, :scan_out] => :fx4_04_scanout

  instance :fx4_05, FguFpcCtlMsffCtlMacroWidth5
  port :fx4_05_din => [:fx4_05, :din]
  port :l1clk_pm1 => [:fx4_05, :l1clk]
  port :fx4_05_scanin => [:fx4_05, :scan_in]
  port :siclk => [:fx4_05, :siclk]
  port :soclk => [:fx4_05, :soclk]
  port [:fx4_05, :dout] => :fx4_05_dout
  port [:fx4_05, :scan_out] => :fx4_05_scanout

  instance :fx4_06, FguFpcCtlMsffCtlMacroWidth16
  port :fx4_06_din => [:fx4_06, :din]
  port :l1clk_pm1 => [:fx4_06, :l1clk]
  port :fx4_06_scanin => [:fx4_06, :scan_in]
  port :siclk => [:fx4_06, :siclk]
  port :soclk => [:fx4_06, :soclk]
  port [:fx4_06, :dout] => :fx4_06_dout
  port [:fx4_06, :scan_out] => :fx4_06_scanout

  instance :fx4_07, FguFpcCtlMsffCtlMacroWidth88
  port :fx4_07_din => [:fx4_07, :din]
  port :l1clk_pm1 => [:fx4_07, :l1clk]
  port :fx4_07_wmr_scanin => [:fx4_07, :scan_in]
  port :spc_aclk_wmr => [:fx4_07, :siclk]
  port :soclk => [:fx4_07, :soclk]
  port [:fx4_07, :dout] => :fx4_07_dout
  port [:fx4_07, :scan_out] => :fx4_07_wmr_scanout

  instance :fx4_08, FguFpcCtlMsffCtlMacroWidth8
  port :fx4_08_din => [:fx4_08, :din]
  port :l1clk_pm1 => [:fx4_08, :l1clk]
  port :fx4_08_scanin => [:fx4_08, :scan_in]
  port :siclk => [:fx4_08, :siclk]
  port :soclk => [:fx4_08, :soclk]
  port [:fx4_08, :dout] => :fx4_08_dout
  port [:fx4_08, :scan_out] => :fx4_08_scanout

  instance :fx4_09, FguFpcCtlMsffCtlMacroWidth11
  port :fx4_09_din => [:fx4_09, :din]
  port :l1clk_pm1 => [:fx4_09, :l1clk]
  port :fx4_09_scanin => [:fx4_09, :scan_in]
  port :siclk => [:fx4_09, :siclk]
  port :soclk => [:fx4_09, :soclk]
  port [:fx4_09, :dout] => :fx4_09_dout
  port [:fx4_09, :scan_out] => :fx4_09_scanout

  instance :fx4_10, FguFpcCtlMsffCtlMacroWidth1
  port :lsu_fgu_exception_w => [:fx4_10, :din]
  port :l1clk_pm2 => [:fx4_10, :l1clk]
  port :fx4_10_scanin => [:fx4_10, :scan_in]
  port :siclk => [:fx4_10, :siclk]
  port :soclk => [:fx4_10, :soclk]
  port [:fx4_10, :dout] => :fx4_10_dout
  port [:fx4_10, :scan_out] => :fx4_10_scanout

  instance :fx4_11, FguFpcCtlMsffCtlMacroWidth19
  port :fx4_11_din => [:fx4_11, :din]
  port :l1clk_pm1 => [:fx4_11, :l1clk]
  port :fx4_11_scanin => [:fx4_11, :scan_in]
  port :siclk => [:fx4_11, :siclk]
  port :soclk => [:fx4_11, :soclk]
  port [:fx4_11, :dout] => :fx4_11_dout
  port [:fx4_11, :scan_out] => :fx4_11_scanout

  instance :fx5_00, FguFpcCtlMsffCtlMacroWidth8
  port :fx5_00_din => [:fx5_00, :din]
  port :l1clk_pm1 => [:fx5_00, :l1clk]
  port :fx5_00_scanin => [:fx5_00, :scan_in]
  port :siclk => [:fx5_00, :siclk]
  port :soclk => [:fx5_00, :soclk]
  port [:fx5_00, :dout] => :fx5_00_dout
  port [:fx5_00, :scan_out] => :fx5_00_scanout

  instance :fx5_01, FguFpcCtlMsffCtlMacroWidth8
  port :fx5_01_din => [:fx5_01, :din]
  port :l1clk_pm1 => [:fx5_01, :l1clk]
  port :fx5_01_scanin => [:fx5_01, :scan_in]
  port :siclk => [:fx5_01, :siclk]
  port :soclk => [:fx5_01, :soclk]
  port [:fx5_01, :dout] => :fx5_01_dout
  port [:fx5_01, :scan_out] => :fx5_01_scanout

  instance :fx5_02, FguFpcCtlMsffCtlMacroWidth36
  port :fx5_02_din => [:fx5_02, :din]
  port :l1clk_pm1 => [:fx5_02, :l1clk]
  port :fx5_02_scanin => [:fx5_02, :scan_in]
  port :siclk => [:fx5_02, :siclk]
  port :soclk => [:fx5_02, :soclk]
  port [:fx5_02, :dout] => :fx5_02_dout
  port [:fx5_02, :scan_out] => :fx5_02_scanout

  instance :fx5_04, FguFpcCtlMsffCtlMacroWidth5
  port :fsr_tem_fx4 => [:fx5_04, :din]
  port :l1clk_pm1 => [:fx5_04, :l1clk]
  port :fx5_04_scanin => [:fx5_04, :scan_in]
  port :siclk => [:fx5_04, :siclk]
  port :soclk => [:fx5_04, :soclk]
  port [:fx5_04, :dout] => :fx5_04_dout
  port [:fx5_04, :scan_out] => :fx5_04_scanout

  instance :fx5_05, FguFpcCtlMsffCtlMacroWidth4
  port :fx5_05_din => [:fx5_05, :din]
  port :l1clk_pm1 => [:fx5_05, :l1clk]
  port :fx5_05_scanin => [:fx5_05, :scan_in]
  port :siclk => [:fx5_05, :siclk]
  port :soclk => [:fx5_05, :soclk]
  port [:fx5_05, :dout] => :fx5_05_dout
  port [:fx5_05, :scan_out] => :fx5_05_scanout

  instance :fx5_06, FguFpcCtlMsffCtlMacroWidth6
  port :fx5_06_din => [:fx5_06, :din]
  port :l1clk_pm1 => [:fx5_06, :l1clk]
  port :fx5_06_scanin => [:fx5_06, :scan_in]
  port :siclk => [:fx5_06, :siclk]
  port :soclk => [:fx5_06, :soclk]
  port [:fx5_06, :dout] => :fx5_06_dout
  port [:fx5_06, :scan_out] => :fx5_06_scanout

  instance :fx5_07, FguFpcCtlMsffCtlMacroWidth4
  port :fx5_07_din => [:fx5_07, :din]
  port :l1clk_pm1 => [:fx5_07, :l1clk]
  port :fx5_07_scanin => [:fx5_07, :scan_in]
  port :siclk => [:fx5_07, :siclk]
  port :soclk => [:fx5_07, :soclk]
  port [:fx5_07, :dout] => :fx5_07_dout
  port [:fx5_07, :scan_out] => :fx5_07_scanout

  instance :fx5_08, FguFpcCtlMsffCtlMacroWidth15
  port :fx5_08_din => [:fx5_08, :din]
  port :l1clk_pm1 => [:fx5_08, :l1clk]
  port :fx5_08_scanin => [:fx5_08, :scan_in]
  port :siclk => [:fx5_08, :siclk]
  port :soclk => [:fx5_08, :soclk]
  port [:fx5_08, :dout] => :fx5_08_dout
  port [:fx5_08, :scan_out] => :fx5_08_scanout

  instance :fx5_09, FguFpcCtlMsffCtlMacroWidth8
  port :fx5_09_din => [:fx5_09, :din]
  port :l1clk_pm1 => [:fx5_09, :l1clk]
  port :fx5_09_scanin => [:fx5_09, :scan_in]
  port :siclk => [:fx5_09, :siclk]
  port :soclk => [:fx5_09, :soclk]
  port [:fx5_09, :dout] => :fx5_09_dout
  port [:fx5_09, :scan_out] => :fx5_09_scanout

  instance :fb_00, FguFpcCtlMsffCtlMacroWidth16
  port :fb_00_din => [:fb_00, :din]
  port :l1clk_pm1 => [:fb_00, :l1clk]
  port :fb_00_scanin => [:fb_00, :scan_in]
  port :siclk => [:fb_00, :siclk]
  port :soclk => [:fb_00, :soclk]
  port [:fb_00, :dout] => :fb_00_dout
  port [:fb_00, :scan_out] => :fb_00_scanout

  instance :fb_01, FguFpcCtlMsffCtlMacroWidth3
  port :fb_01_din => [:fb_01, :din]
  port :l1clk_pm1 => [:fb_01, :l1clk]
  port :fb_01_scanin => [:fb_01, :scan_in]
  port :siclk => [:fb_01, :siclk]
  port :soclk => [:fb_01, :soclk]
  port [:fb_01, :dout] => :fb_01_dout
  port [:fb_01, :scan_out] => :fb_01_scanout

  instance :fb_03, FguFpcCtlMsffCtlMacroWidth16
  port :fb_03_din => [:fb_03, :din]
  port :l1clk_pm1 => [:fb_03, :l1clk]
  port :fb_03_scanin => [:fb_03, :scan_in]
  port :siclk => [:fb_03, :siclk]
  port :soclk => [:fb_03, :soclk]
  port [:fb_03, :dout] => :fb_03_dout
  port [:fb_03, :scan_out] => :fb_03_scanout

  instance :fb_04, FguFpcCtlMsffCtlMacroWidth5
  port :fsr_tem_fx5 => [:fb_04, :din]
  port :l1clk_pm1 => [:fb_04, :l1clk]
  port :fb_04_scanin => [:fb_04, :scan_in]
  port :siclk => [:fb_04, :siclk]
  port :soclk => [:fb_04, :soclk]
  port [:fb_04, :dout] => :fb_04_dout
  port [:fb_04, :scan_out] => :fb_04_scanout

  instance :fb_05, FguFpcCtlMsffCtlMacroWidth13
  port :fb_05_din => [:fb_05, :din]
  port :l1clk_pm1 => [:fb_05, :l1clk]
  port :fb_05_scanin => [:fb_05, :scan_in]
  port :siclk => [:fb_05, :siclk]
  port :soclk => [:fb_05, :soclk]
  port [:fb_05, :dout] => :fb_05_dout
  port [:fb_05, :scan_out] => :fb_05_scanout

  instance :fw_00, FguFpcCtlMsffCtlMacroWidth31
  port :fw_00_din => [:fw_00, :din]
  port :l1clk_pm1 => [:fw_00, :l1clk]
  port :fw_00_scanin => [:fw_00, :scan_in]
  port :siclk => [:fw_00, :siclk]
  port :soclk => [:fw_00, :soclk]
  port [:fw_00, :dout] => :fw_00_dout
  port [:fw_00, :scan_out] => :fw_00_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    fst_valid_fx1 <= ((i_fst_valid_fx1[0] & tid_fx1.ule(lit(3, width: 3))) | (i_fst_valid_fx1[1] & tid_fx1.uge(lit(4, width: 3))))
    fpc_frf_store_vld_fx1 <= ((fst_valid_fx1 | lsu_block_store_m) & frf_store_fx1)
    int_rs2_zero_fx1 <= (fpf_bzf_fx1 & (~fad_rs2_fx1[48]))
    idiv0_trap_fx1 <= (((fac_dec_valid_fx1 & int_rs2_zero_fx1) & (fac_fpx_itype_fx1[2..1] == lit(3, width: 2))) & ((fac_fpx_dtype_fx1 == lit(3, width: 3)) | (fac_fpx_dtype_fx1 == lit(4, width: 3))))
    _fp_source_fx1_1 = (((fac_fpx_itype_fx1 == lit(0, width: 3)) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2))) | ((fac_fpx_itype_fx1 == lit(4, width: 3)) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2))))
    _fp_source_fx1_2 = (_fp_source_fx1_1 | ((fac_fpx_itype_fx1 == lit(6, width: 3)) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2))))
    _fp_source_fx1_3 = (_fp_source_fx1_2 | ((fac_fpx_itype_fx1 == lit(7, width: 3)) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2))))
    _fp_source_fx1_4 = (_fp_source_fx1_3 | ((fac_fpx_itype_fx1 == lit(5, width: 3)) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2))))
    fp_source_fx1 <= ((_fp_source_fx1_4 | (fac_fpx_itype_fx1 == lit(1, width: 3))) | (fac_fpx_itype_fx1 == lit(2, width: 3)))
    fp_dual_source_fx1 <= (_fp_source_fx1_2 | ((fac_fpx_itype_fx1 == lit(5, width: 3)) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2))))
    _rd_mode_fx1_5 = ((fac_fpx_rnd_trunc_fx1.replicate(2) & lit(1, width: 2)) | (((~fac_fpx_rnd_trunc_fx1) & gsr_im_fx3).replicate(2) & gsr_irnd_fx3))
    rd_mode_fx1 <= (_rd_mode_fx1_5 | (((~fac_fpx_rnd_trunc_fx1) & (~gsr_im_fx3)).replicate(2) & fad_fsr_rd_fx1))
    ns_mode_fx1 <= ((~gsr_im_fx3) & fad_fsr_ns_fx1)
    rs1_sign_fx1 <= (((~r1_odd32b_fx1) & fad_rs1_fx1[48]) | (r1_odd32b_fx1 & fad_rs1_fx1[16]))
    rs2_sign_fx1 <= (((~r2_odd32b_fx1) & fad_rs2_fx1[48]) | (r2_odd32b_fx1 & fad_rs2_fx1[16]))
    fadd_logical_sub_fx1 <= (((fac_fpx_itype_fx1 == lit(0, width: 3)) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2))) & ((rs1_sign_fx1 ^ rs2_sign_fx1) ^ fac_fpx_sign_instr_fx1))
    _logical_sub_fx1_6 = (((fac_fpx_itype_fx1 == lit(0, width: 3)) & (fac_fpx_dtype_fx1[2..1] == lit(1, width: 2))) & fac_fpx_sign_instr_fx1)
    logical_sub_fx1 <= ((fadd_logical_sub_fx1 | ((fac_fpx_itype_fx1[2..1] == lit(1, width: 2)) & rs2_sign_fx1)) | _logical_sub_fx1_6)
    fadd_logical_add_fx1 <= (((fac_fpx_itype_fx1 == lit(0, width: 3)) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2))) & (~((rs1_sign_fx1 ^ rs2_sign_fx1) ^ fac_fpx_sign_instr_fx1)))
    aux_enable_ovf_fx1 <= ((fad_rs1_fx1[47] & (~r1_odd32b_fx1)) | (fad_rs1_fx1[15] & r1_odd32b_fx1))
    _fmul_enable_ovf_predict_fx1_7 = (((fad_rs1_fx1[47..37] == lit(0x3ff, width: 11)) & fac_fpx_dtype_fx1[0]) | (((fad_rs1_fx1[47..40] == lit(127, width: 8)) & (~fac_fpx_dtype_fx1[0])) & (~r1_odd32b_fx1)))
    fmul_enable_ovf_predict_fx1 <= (_fmul_enable_ovf_predict_fx1_7 | (((fad_rs1_fx1[15..8] == lit(127, width: 8)) & (~fac_fpx_dtype_fx1[0])) & r1_odd32b_fx1))
    _aux_eint_ovf_fx1_8 = ((fpe_aux_eint_fx1[8] & (~fac_fpx_dtype_fx1[0])) | (fpe_aux_eint_fx1[11] & fac_fpx_dtype_fx1[0]))
    _aux_eint_ovf_fx1_9 = (((~fpe_aux_eint_fx1[7]) & (~fac_fpx_dtype_fx1[0])) | ((~fpe_aux_eint_fx1[10]) & fac_fpx_dtype_fx1[0]))
    aux_eint_ovf_fx1 <= ((aux_enable_ovf_fx1 & _aux_eint_ovf_fx1_8) & _aux_eint_ovf_fx1_9)
    aux_eint_emax_fx1 <= (((fpe_aux_eint_fx1[7..0] == lit(254, width: 8)) & (~fac_fpx_dtype_fx1[0])) | ((fpe_aux_eint_fx1[10..0] == lit(0x7fe, width: 11)) & fac_fpx_dtype_fx1[0]))
    aux_eint_emaxp1_fx1 <= (((fpe_aux_eint_fx1[7..0] == lit(255, width: 8)) & (~fac_fpx_dtype_fx1[0])) | ((fpe_aux_eint_fx1[10..0] == lit(0x7ff, width: 11)) & fac_fpx_dtype_fx1[0]))
    _fadd_ovf_predict_fx1_10 = ((((fadd_logical_add_fx1 & (~fpf_aoe_fx1)) & (~fpf_boe_fx1)) & (~fpf_aze_fx1)) & (~fpf_bze_fx1))
    _fadd_ovf_predict_fx1_11 = (((~fac_fpx_dtype_fx1[0]) | reduce_and(fpe_rs1_fmt_fx1[10..8])) & (fpe_rs1_fmt_fx1[7..0] == lit(254, width: 8)))
    _fadd_ovf_predict_fx1_12 = (((~fac_fpx_dtype_fx1[0]) | reduce_and(fpe_rs2_fmt_fx1[10..8])) & (fpe_rs2_fmt_fx1[7..0] == lit(254, width: 8)))
    fadd_ovf_predict_fx1 <= (_fadd_ovf_predict_fx1_10 & (_fadd_ovf_predict_fx1_11 | _fadd_ovf_predict_fx1_12))
    fdtos_ovf_predict_fx1 <= ((fpe_rs2_fmt_fx1 == lit(0x47e, width: 11)) & (fac_fpx_itype_fx1 == lit(1, width: 3)))
    fdtos_ovf_detect_fx1 <= (((fpe_rs2_fmt_fx1 > lit(0x47e, width: 11)) & (~fpf_boe_fx1)) & (fac_fpx_itype_fx1 == lit(1, width: 3)))
    _fmul_ovf_predict_fx1_13 = (((aux_eint_emax_fx1 & (aux_enable_ovf_fx1 | fmul_enable_ovf_predict_fx1)) & (~fpf_aoe_fx1)) & (~fpf_boe_fx1))
    fmul_ovf_predict_fx1 <= (((_fmul_ovf_predict_fx1_13 & (~fpf_aze_fx1)) & (~fpf_bze_fx1)) & (fac_fpx_itype_fx1 == lit(5, width: 3)))
    _fmul_ovf_detect_fx1_14 = ((((aux_eint_emaxp1_fx1 | aux_eint_ovf_fx1) & aux_enable_ovf_fx1) & (~fpf_aoe_fx1)) & (~fpf_boe_fx1))
    fmul_ovf_detect_fx1 <= (((_fmul_ovf_detect_fx1_14 & (~fpf_aze_fx1)) & (~fpf_bze_fx1)) & (fac_fpx_itype_fx1 == lit(5, width: 3)))
    _fdiv_ovf_predict_fx1_15 = ((((aux_eint_emaxp1_fx1 & aux_enable_ovf_fx1) & (~fpf_aoe_fx1)) & (~fpf_boe_fx1)) & (~fpf_aze_fx1))
    fdiv_ovf_predict_fx1 <= ((_fdiv_ovf_predict_fx1_15 & (~fpf_bze_fx1)) & (fac_fpx_itype_fx1 == lit(6, width: 3)))
    _fdiv_ovf_detect_fx1_16 = (((((aux_eint_ovf_fx1 & (~fpf_aoe_fx1)) & (~fpf_boe_fx1)) & (~fpf_aze_fx1)) & (~fpf_bze_fx1)) & (fac_fpx_itype_fx1 == lit(6, width: 3)))
    _fdiv_ovf_detect_fx1_17 = (((fpf_bze_fx1 & (~fpf_bzf_fx1)) & (~ns_mode_fx1)) & fpe_rs1_fmt_fx1.uge(lit(0x401, width: 11)))
    _fdiv_ovf_detect_fx1_18 = (((_fdiv_ovf_detect_fx1_17 & (~fpf_aoe_fx1)) & (fac_fpx_dtype_fx1[0] == lit(1, width: 1))) & (fac_fpx_itype_fx1 == lit(6, width: 3)))
    _fdiv_ovf_detect_fx1_19 = (((fpf_bze_fx1 & (~fpf_bzf_fx1)) & (~ns_mode_fx1)) & fpe_rs1_fmt_fx1[7..0].uge(lit(129, width: 8)))
    _fdiv_ovf_detect_fx1_20 = (((_fdiv_ovf_detect_fx1_19 & (~fpf_aoe_fx1)) & (fac_fpx_dtype_fx1[0] == lit(0, width: 1))) & (fac_fpx_itype_fx1 == lit(6, width: 3)))
    fdiv_ovf_detect_fx1 <= ((_fdiv_ovf_detect_fx1_16 | _fdiv_ovf_detect_fx1_18) | _fdiv_ovf_detect_fx1_20)
    aux_enable_unf_fx1 <= (((~fad_rs1_fx1[47]) & (~r1_odd32b_fx1)) | ((~fad_rs1_fx1[15]) & r1_odd32b_fx1))
    _fdiv_enable_unf_predict_fx1_21 = (((fad_rs1_fx1[47..37] == lit(0x400, width: 11)) & fac_fpx_dtype_fx1[0]) | (((fad_rs1_fx1[47..40] == lit(128, width: 8)) & (~fac_fpx_dtype_fx1[0])) & (~r1_odd32b_fx1)))
    fdiv_enable_unf_predict_fx1 <= (_fdiv_enable_unf_predict_fx1_21 | (((fad_rs1_fx1[15..8] == lit(128, width: 8)) & (~fac_fpx_dtype_fx1[0])) & r1_odd32b_fx1))
    _aux_eint_unf_fx1_22 = (((~fpe_aux_eint_fx1[8]) & (~fac_fpx_dtype_fx1[0])) | ((~fpe_aux_eint_fx1[11]) & fac_fpx_dtype_fx1[0]))
    _aux_eint_unf_fx1_23 = ((fpe_aux_eint_fx1[7] & (~fac_fpx_dtype_fx1[0])) | (fpe_aux_eint_fx1[10] & fac_fpx_dtype_fx1[0]))
    aux_eint_unf_fx1 <= ((aux_enable_unf_fx1 & _aux_eint_unf_fx1_22) & _aux_eint_unf_fx1_23)
    aux_eint_emin_fx1 <= (((fpe_aux_eint_fx1[7..0] == lit(1, width: 8)) & (~fac_fpx_dtype_fx1[0])) | ((fpe_aux_eint_fx1[10..0] == lit(1, width: 11)) & fac_fpx_dtype_fx1[0]))
    aux_eint_eminm1_fx1 <= (((fpe_aux_eint_fx1[7..0] == lit(0, width: 8)) & (~fac_fpx_dtype_fx1[0])) | ((fpe_aux_eint_fx1[10..0] == lit(0, width: 11)) & fac_fpx_dtype_fx1[0]))
    _aux_eint_eminm2_fx1_24 = (((fpe_aux_eint_fx1[7..0] == lit(255, width: 8)) & (~fac_fpx_dtype_fx1[0])) | ((fpe_aux_eint_fx1[10..0] == lit(0x7ff, width: 11)) & fac_fpx_dtype_fx1[0]))
    aux_eint_eminm2_fx1 <= (aux_eint_unf_fx1 & _aux_eint_eminm2_fx1_24)
    _fdtos_guf_detect_fx1_25 = ((fpe_rs2_fmt_fx1 < lit(0x368, width: 11)) & (~((fpe_rs2_fmt_fx1 == lit(0, width: 11)) & fpf_bzf_fx1)))
    _fdtos_guf_detect_fx1_26 = ((_fdtos_guf_detect_fx1_25 & (~((rd_mode_fx1 == lit(2, width: 2)) & (~fad_rs2_fx1[48])))) & (~((rd_mode_fx1 == lit(3, width: 2)) & fad_rs2_fx1[48])))
    fdtos_guf_detect_fx1 <= (((_fdtos_guf_detect_fx1_26 & (~ns_mode_fx1)) & (fac_fpx_itype_fx1 == lit(1, width: 3))) & (fac_fpx_dtype_fx1[0] == lit(0, width: 1)))
    _fmul_guf_detect_fx1_27 = ((aux_eint_unf_fx1 & (fac_fpx_itype_fx1 == lit(5, width: 3))) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2)))
    _fmul_guf_detect_fx1_28 = (((_fmul_guf_detect_fx1_27 & (~fpf_aoe_fx1)) & (~fpf_boe_fx1)) & (~(fpf_aze_fx1 & fpf_azf_fx1)))
    _fmul_guf_detect_fx1_29 = ((_fmul_guf_detect_fx1_28 & (~(fpf_bze_fx1 & fpf_bzf_fx1))) & (~((rd_mode_fx1 == lit(2, width: 2)) & (~(rs1_sign_fx1 ^ rs2_sign_fx1)))))
    _fmul_guf_detect_fx1_30 = (_fmul_guf_detect_fx1_29 & (~((rd_mode_fx1 == lit(3, width: 2)) & (rs1_sign_fx1 ^ rs2_sign_fx1))))
    _fmul_guf_detect_fx1_31 = ((fpe_aux_eint_fx1[7..0].ule(lit(231, width: 8)) & (~fac_fpx_dtype_fx1[0])) | (fpe_aux_eint_fx1[10..0].ule(lit(0x7ca, width: 11)) & fac_fpx_dtype_fx1[0]))
    fmul_guf_detect_fx1 <= ((_fmul_guf_detect_fx1_30 & (~ns_mode_fx1)) & _fmul_guf_detect_fx1_31)
    _fdiv_guf_detect_fx1_32 = ((aux_eint_unf_fx1 & (fac_fpx_itype_fx1 == lit(6, width: 3))) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2)))
    _fdiv_guf_detect_fx1_33 = (((_fdiv_guf_detect_fx1_32 & (~fpf_aoe_fx1)) & (~fpf_boe_fx1)) & (~(fpf_aze_fx1 & fpf_azf_fx1)))
    _fdiv_guf_detect_fx1_34 = ((_fdiv_guf_detect_fx1_33 & (~(fpf_bze_fx1 & fpf_bzf_fx1))) & (~((rd_mode_fx1 == lit(2, width: 2)) & (~(rs1_sign_fx1 ^ rs2_sign_fx1)))))
    _fdiv_guf_detect_fx1_35 = (_fdiv_guf_detect_fx1_34 & (~((rd_mode_fx1 == lit(3, width: 2)) & (rs1_sign_fx1 ^ rs2_sign_fx1))))
    _fdiv_guf_detect_fx1_36 = ((fpe_aux_eint_fx1[7..0].ule(lit(232, width: 8)) & (~fac_fpx_dtype_fx1[0])) | (fpe_aux_eint_fx1[10..0].ule(lit(0x7cb, width: 11)) & fac_fpx_dtype_fx1[0]))
    fdiv_guf_detect_fx1 <= ((_fdiv_guf_detect_fx1_35 & (~ns_mode_fx1)) & _fdiv_guf_detect_fx1_36)
    fdtos_unf_predict_fx1 <= ((fpe_rs2_fmt_fx1 == lit(0x380, width: 11)) & (fac_fpx_itype_fx1 == lit(1, width: 3)))
    _fdtos_unf_detect_fx1_37 = (((fpe_rs2_fmt_fx1 < lit(0x380, width: 11)) & (~(fpe_rs2_fmt_fx1 == lit(0, width: 11)))) & (fac_fpx_itype_fx1 == lit(1, width: 3)))
    fdtos_unf_detect_fx1 <= (_fdtos_unf_detect_fx1_37 & (fac_fpx_dtype_fx1[0] == lit(0, width: 1)))
    _fmul_unf_predict_fx1_38 = ((((aux_eint_eminm1_fx1 & aux_enable_unf_fx1) & (~fpf_aoe_fx1)) & (~fpf_boe_fx1)) & (~fpf_aze_fx1))
    fmul_unf_predict_fx1 <= (((_fmul_unf_predict_fx1_38 & (~fpf_bze_fx1)) & (fac_fpx_itype_fx1 == lit(5, width: 3))) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2)))
    _fmul_unf_detect_fx1_39 = (((((aux_eint_unf_fx1 & (~fpf_aoe_fx1)) & (~fpf_boe_fx1)) & (~fpf_aze_fx1)) & (~fpf_bze_fx1)) & (fac_fpx_itype_fx1 == lit(5, width: 3)))
    fmul_unf_detect_fx1 <= (_fmul_unf_detect_fx1_39 & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2)))
    _fdiv_unf_predict_fx1_40 = (((aux_eint_emin_fx1 & (aux_enable_unf_fx1 | fdiv_enable_unf_predict_fx1)) & (~fpf_aoe_fx1)) & (~fpf_boe_fx1))
    fdiv_unf_predict_fx1 <= (((_fdiv_unf_predict_fx1_40 & (~fpf_aze_fx1)) & (~fpf_bze_fx1)) & (fac_fpx_itype_fx1 == lit(6, width: 3)))
    _fdiv_unf_detect_fx1_41 = ((((aux_eint_eminm1_fx1 | aux_eint_unf_fx1) & aux_enable_unf_fx1) & (~fpf_aoe_fx1)) & (~fpf_boe_fx1))
    fdiv_unf_detect_fx1 <= (((_fdiv_unf_detect_fx1_41 & (~fpf_aze_fx1)) & (~fpf_bze_fx1)) & (fac_fpx_itype_fx1 == lit(6, width: 3)))
    snan_or_inf_fx1 <= (((fpf_aoe_fx1 & fp_dual_source_fx1) & (~fad_rs1_fmt_fx1_b62)) | (fpf_boe_fx1 & (~fad_rs2_fmt_fx1_b62)))
    _nan_or_inf_fx1_42 = ((fac_fcmpe_fx1 & (fac_fpx_itype_fx1 == lit(4, width: 3))) & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2)))
    nan_or_inf_fx1 <= ((_nan_or_inf_fx1_42 & (fpf_aoe_fx1 | fpf_boe_fx1)) | ((fac_fpx_itype_fx1 == lit(2, width: 3)) & fpf_boe_fx1))
    _large_maxint_predict_fx1_43 = ((fpe_rs2_fmt_fx1.uge(lit(0x43e, width: 11)) & (fac_fpx_itype_fx1 == lit(2, width: 3))) & (fac_fpx_stype_fx1 == lit(1, width: 2)))
    _large_maxint_predict_fx1_44 = ((fpe_rs2_fmt_fx1[7..0].uge(lit(190, width: 8)) & (fac_fpx_itype_fx1 == lit(2, width: 3))) & (fac_fpx_stype_fx1 == lit(0, width: 2)))
    _large_maxint_predict_fx1_45 = ((_large_maxint_predict_fx1_43 & (fac_fpx_dtype_fx1 == lit(4, width: 3))) | (_large_maxint_predict_fx1_44 & (fac_fpx_dtype_fx1 == lit(4, width: 3))))
    _large_maxint_predict_fx1_46 = ((fpe_rs2_fmt_fx1.uge(lit(0x41e, width: 11)) & (fac_fpx_itype_fx1 == lit(2, width: 3))) & (fac_fpx_stype_fx1 == lit(1, width: 2)))
    _large_maxint_predict_fx1_47 = (_large_maxint_predict_fx1_45 | (_large_maxint_predict_fx1_46 & (fac_fpx_dtype_fx1 == lit(3, width: 3))))
    _large_maxint_predict_fx1_48 = ((fpe_rs2_fmt_fx1[7..0].uge(lit(158, width: 8)) & (fac_fpx_itype_fx1 == lit(2, width: 3))) & (fac_fpx_stype_fx1 == lit(0, width: 2)))
    large_maxint_predict_fx1 <= (_large_maxint_predict_fx1_47 | (_large_maxint_predict_fx1_48 & (fac_fpx_dtype_fx1 == lit(3, width: 3))))
    _fadd_unf_predict_fx1_49 = ((fpe_rs1_fmt_fx1[10..1] == fpe_rs2_fmt_fx1[10..1]) | ((fpe_rs1_fmt_fx1 + lit(1, width: 11)).resize(11) == fpe_rs2_fmt_fx1))
    _fadd_unf_predict_fx1_50 = (_fadd_unf_predict_fx1_49 | ((fpe_rs2_fmt_fx1 + lit(1, width: 11)).resize(11) == fpe_rs1_fmt_fx1))
    _fadd_unf_predict_fx1_51 = (((~fac_fpx_dtype_fx1[0]) & (~fpe_rs1_fmt_fx1[7..0].uge(lit(25, width: 8)))) & (~fpe_rs2_fmt_fx1[7..0].uge(lit(25, width: 8))))
    _fadd_unf_predict_fx1_52 = ((fac_fpx_dtype_fx1[0] & (~fpe_rs1_fmt_fx1.uge(lit(54, width: 11)))) & (~fpe_rs2_fmt_fx1.uge(lit(54, width: 11))))
    fadd_unf_predict_fx1 <= ((((fadd_logical_sub_fx1 & (~fpf_aze_fx1)) & (~fpf_bze_fx1)) & _fadd_unf_predict_fx1_50) & (_fadd_unf_predict_fx1_51 | _fadd_unf_predict_fx1_52))
    _fadd_fcvt_denorm_detect_fx1_53 = (((fpf_aze_fx1 & (~fpf_azf_fx1)) | (fpf_bze_fx1 & (~fpf_bzf_fx1))) & (fac_fpx_itype_fx1 == lit(0, width: 3)))
    _fadd_fcvt_denorm_detect_fx1_54 = ((_fadd_fcvt_denorm_detect_fx1_53 & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2))) & fac_fpx_unfin_vld_fx1)
    _fadd_fcvt_denorm_detect_fx1_55 = (_fadd_fcvt_denorm_detect_fx1_54 | ((fpf_bze_fx1 & (~fpf_bzf_fx1)) & (fac_fpx_itype_fx1 == lit(2, width: 3))))
    _fadd_fcvt_denorm_detect_fx1_56 = (((fpf_bze_fx1 & (~fpf_bzf_fx1)) & (~((~fad_fsr_tem_fx1[2]) & fdtos_guf_detect_fx1))) & (fac_fpx_itype_fx1 == lit(1, width: 3)))
    fadd_fcvt_denorm_detect_fx1 <= ((~ns_mode_fx1) & (_fadd_fcvt_denorm_detect_fx1_55 | _fadd_fcvt_denorm_detect_fx1_56))
    _fmul_denorm_detect_fx1_57 = (((fpf_aze_fx1 & (~fpf_azf_fx1)) | (fpf_bze_fx1 & (~fpf_bzf_fx1))) & (~((~fad_fsr_tem_fx1[2]) & fmul_guf_detect_fx1)))
    _fmul_denorm_detect_fx1_58 = ((_fmul_denorm_detect_fx1_57 & (~((fpf_aze_fx1 & fpf_azf_fx1) | (fpf_bze_fx1 & fpf_bzf_fx1)))) & (fac_fpx_itype_fx1 == lit(5, width: 3)))
    fmul_denorm_detect_fx1 <= ((~ns_mode_fx1) & (_fmul_denorm_detect_fx1_58 & (fac_fpx_dtype_fx1[2..1] == lit(0, width: 2))))
    q_fmul_unf_predict_fx1 <= (((fad_fsr_tem_fx1[2] | (~ns_mode_fx1)) & (fmul_unf_predict_fx1 | fmul_unf_detect_fx1)) & (~((~fad_fsr_tem_fx1[2]) & fmul_guf_detect_fx1)))
    _i_predict_fx1_59 = (((fac_fpx_nv_vld_fx1 & (~(fac_fpx_itype_fx1[2..1] == lit(3, width: 2)))) & fad_fsr_tem_fx1[4]) & snan_or_inf_fx1)
    _i_predict_fx1_60 = ((_i_predict_fx1_59 | (fad_fsr_tem_fx1[4] & nan_or_inf_fx1)) | (fad_fsr_tem_fx1[4] & large_maxint_predict_fx1))
    _i_predict_fx1_61 = ((_i_predict_fx1_60 | ((fac_fpx_of_vld_fx1 & fad_fsr_tem_fx1[3]) & fadd_ovf_predict_fx1)) | ((fac_fpx_of_vld_fx1 & fad_fsr_tem_fx1[3]) & fmul_ovf_predict_fx1))
    _i_predict_fx1_62 = ((_i_predict_fx1_61 | ((fac_fpx_of_vld_fx1 & fad_fsr_tem_fx1[3]) & fmul_ovf_detect_fx1)) | ((fac_fpx_of_vld_fx1 & fad_fsr_tem_fx1[3]) & fdtos_ovf_predict_fx1))
    _i_predict_fx1_63 = ((_i_predict_fx1_62 | ((fac_fpx_of_vld_fx1 & fad_fsr_tem_fx1[3]) & fdtos_ovf_detect_fx1)) | ((fac_fpx_uf_vld_fx1 & (fad_fsr_tem_fx1[2] | (~ns_mode_fx1))) & fadd_unf_predict_fx1))
    _i_predict_fx1_64 = (((fad_fsr_tem_fx1[2] | (~ns_mode_fx1)) & fdtos_unf_detect_fx1) & (~((~fad_fsr_tem_fx1[2]) & fdtos_guf_detect_fx1)))
    _i_predict_fx1_65 = ((_i_predict_fx1_63 | ((fad_fsr_tem_fx1[2] | (~ns_mode_fx1)) & fdtos_unf_predict_fx1)) | _i_predict_fx1_64)
    _i_predict_fx1_66 = ((fac_fpx_nx_vld_fx1 & (~(fac_fpx_itype_fx1[2..1] == lit(3, width: 2)))) & (~((fac_fpx_itype_fx1 == lit(1, width: 3)) & (fac_fpx_dtype_fx1[0] == lit(1, width: 1)))))
    _i_predict_fx1_67 = (((fac_fpx_itype_fx1 == lit(5, width: 3)) & (fac_fpx_stype_fx1 == lit(0, width: 2))) & (fac_fpx_dtype_fx1 == lit(1, width: 3)))
    _i_predict_fx1_68 = ((fpf_bze_fx1 & (fac_fpx_itype_fx1 == lit(1, width: 3))) & (fac_fpx_dtype_fx1[0] == lit(1, width: 1)))
    _i_predict_fx1_69 = (((fpf_aze_fx1 | fpf_bze_fx1) & (fac_fpx_itype_fx1 == lit(5, width: 3))) & (fac_fpx_stype_fx1 == lit(0, width: 2)))
    _i_predict_fx1_70 = (fac_fpx_nx_vld_fx1 & (_i_predict_fx1_68 | (_i_predict_fx1_69 & (fac_fpx_dtype_fx1 == lit(1, width: 3)))))
    i_predict_fx1 <= ((_i_predict_fx1_65 | ((_i_predict_fx1_66 & (~_i_predict_fx1_67)) & fad_fsr_tem_fx1[0])) | ((_i_predict_fx1_70 & fad_fsr_tem_fx1[0]) & ns_mode_fx1))
    _w1_vld_fx2_71 = ((i_w1_vld_fx2 & (~(fac_fgx_mvcond_fx2 & (~fmov_vld_fx2))).replicate(2)) & (~dec_flush_fx2).replicate(2))
    w1_vld_fx2 <= ((_w1_vld_fx2_71 & (~exu_flush_fx2).replicate(2)) & (~(fec_uecc_fx2 | fec_cecc_fx2)).replicate(2))
    gsr_w_vld_fx2 <= ((fac_gsr_w_vld_fx2 & (~dec_flush_fx2).replicate(2)) & (~exu_flush_fx2).replicate(2))
    fgx_siam_fx2 <= ((fac_fgx_siam_fx2 & (~dec_flush_fx2)) & (~exu_flush_fx2))
    sign_nan_fx2 <= ((nan_rs2prop_fx2 & rs2_sign_fx2) | (nan_rs1prop_fx2 & rs1_sign_fx2))
    _sign_inter_fx2_72 = ((sign_inter_sel_fx2_0_0 & (rs2_sign_fx2 ^ sign_instr_fx2)) | (sign_inter_sel_fx2_1_1 & rs1_sign_fx2))
    _sign_inter_fx2_73 = ((_sign_inter_fx2_72 | (sign_inter_sel_fx2_2_2 & (rs1_sign_fx2 ^ rs2_sign_fx2))) | (sign_inter_sel_fx2_3_3 & (rs2_sign_fx2 & bze_fx2)))
    sign_inter_fx2 <= (_sign_inter_fx2_73 | (sign_inter_sel_fx2_4_4 & sign_nan_fx2))
    sp_odd_exp_fx2 <= ((itype_fx2[0] & (~dtype_fx2[0])) & (~aux_rs2_fmt_fx2))
    sp_even_exp_fx2 <= ((itype_fx2[0] & (~dtype_fx2[0])) & aux_rs2_fmt_fx2)
    dp_odd_exp_fx2 <= ((itype_fx2[0] & dtype_fx2[0]) & (~aux_rs2_fmt_fx2))
    dp_even_exp_fx2 <= ((itype_fx2[0] & dtype_fx2[0]) & aux_rs2_fmt_fx2)
    _fpd_eint_fx2_74 = (dp_even_exp_fx2.replicate(11) & (cat(aux_eint_fx2[10], aux_eint_fx2[10..1]) + lit(0x3ff, width: 11)).resize(11))
    _fpd_eint_fx2_75 = (dp_odd_exp_fx2.replicate(11) & (cat(aux_eint_fx2[10], aux_eint_fx2[10..1]) + lit(0x400, width: 11)).resize(11))
    _fpd_eint_fx2_76 = (sp_even_exp_fx2.replicate(11) & (cat(lit(0, width: 3), aux_eint_fx2[7], aux_eint_fx2[7..1]) + lit(127, width: 11)).resize(11))
    _fpd_eint_fx2_77 = (sp_odd_exp_fx2.replicate(11) & (cat(lit(0, width: 3), aux_eint_fx2[7], aux_eint_fx2[7..1]) + lit(128, width: 11)).resize(11))
    fpd_eint_fx2 <= ((((_fpd_eint_fx2_74 | _fpd_eint_fx2_75) | _fpd_eint_fx2_76) | _fpd_eint_fx2_77) | ((~itype_fx2[0]).replicate(11) & aux_eint_fx2))
    fcmpgt16_sel_fx2 <= (fac_opf_fx2 == lit(4, width: 3))
    fcmpgt32_sel_fx2 <= (fac_opf_fx2 == lit(6, width: 3))
    fcmple16_sel_fx2 <= (fac_opf_fx2 == lit(0, width: 3))
    fcmple32_sel_fx2 <= (fac_opf_fx2 == lit(2, width: 3))
    fcmpne16_sel_fx2 <= (fac_opf_fx2 == lit(1, width: 3))
    fcmpne32_sel_fx2 <= (fac_opf_fx2 == lit(3, width: 3))
    fcmpeq16_sel_fx2 <= (fac_opf_fx2 == lit(5, width: 3))
    fcmpeq32_sel_fx2 <= (fac_opf_fx2 == lit(7, width: 3))
    _vis_cmp_result_fx2_78 = ((fcmpgt16_sel_fx2.replicate(4) & fcmpgt16_fx2) | (fcmpgt32_sel_fx2.replicate(4) & cat(lit(0, width: 2), fcmpgt32_fx2)))
    _vis_cmp_result_fx2_79 = ((_vis_cmp_result_fx2_78 | (fcmple16_sel_fx2.replicate(4) & fcmple16_fx2)) | (fcmple32_sel_fx2.replicate(4) & cat(lit(0, width: 2), fcmple32_fx2)))
    _vis_cmp_result_fx2_80 = ((_vis_cmp_result_fx2_79 | (fcmpne16_sel_fx2.replicate(4) & fcmpne16_fx2)) | (fcmpne32_sel_fx2.replicate(4) & cat(lit(0, width: 2), fcmpne32_fx2)))
    vis_cmp_result_fx2 <= ((_vis_cmp_result_fx2_80 | (fcmpeq16_sel_fx2.replicate(4) & fcmpeq16_fx2)) | (fcmpeq32_sel_fx2.replicate(4) & cat(lit(0, width: 2), fcmpeq32_fx2)))
    a_zero_fx2 <= (((aze_fx2 & azf_fx2) & fp_dual_source_fx2) | ((aze_fx2 & fp_dual_source_fx2) & ns_mode_fx2))
    a_denorm_fx2 <= (((aze_fx2 & (~azf_fx2)) & fp_dual_source_fx2) & (~ns_mode_fx2))
    a_inf_fx2 <= ((aoe_fx2 & azf_fx2) & fp_dual_source_fx2)
    a_nan_fx2 <= ((aoe_fx2 & (~azf_fx2)) & fp_dual_source_fx2)
    a_snan_fx2 <= (((aoe_fx2 & (~azf_fx2)) & fp_dual_source_fx2) & (~rs1_fmt_fx2))
    b_zero_fx2 <= (((bze_fx2 & bzf_fx2) & fp_source_fx2) | ((bze_fx2 & fp_source_fx2) & ns_mode_fx2))
    b_denorm_fx2 <= (((bze_fx2 & (~bzf_fx2)) & fp_source_fx2) & (~ns_mode_fx2))
    b_inf_fx2 <= ((boe_fx2 & bzf_fx2) & fp_source_fx2)
    b_nan_fx2 <= ((boe_fx2 & (~bzf_fx2)) & fp_source_fx2)
    b_snan_fx2 <= (((boe_fx2 & (~bzf_fx2)) & fp_source_fx2) & (~rs2_fmt_fx2))
    b_qnan_fx2 <= ((boe_fx2 & fp_source_fx2) & rs2_fmt_fx2)
    _unfin_src_fx2_81 = (((itype_fx2 == lit(0, width: 3)) & (dtype_fx2[2..1] == lit(0, width: 2))) & ((a_denorm_fx2 | b_denorm_fx2) & (~(((a_inf_fx2 | b_inf_fx2) | a_nan_fx2) | b_nan_fx2))))
    _unfin_src_fx2_82 = (((itype_fx2 == lit(0, width: 3)) & (dtype_fx2[2..1] == lit(0, width: 2))) & (~(((a_inf_fx2 | b_inf_fx2) | a_nan_fx2) | b_nan_fx2)))
    _unfin_src_fx2_83 = (_unfin_src_fx2_82 & (((aze_fx2 & (~azf_fx2)) & ns_mode_fx2) | ((bze_fx2 & (~bzf_fx2)) & ns_mode_fx2)))
    _unfin_src_fx2_84 = ((((itype_fx2 == lit(2, width: 3)) | (itype_fx2 == lit(1, width: 3))) & (~fdtos_guf_detect_fx2)) & b_denorm_fx2)
    _unfin_src_fx2_85 = (((itype_fx2 == lit(2, width: 3)) | (itype_fx2 == lit(1, width: 3))) & ((bze_fx2 & (~bzf_fx2)) & ns_mode_fx2))
    _unfin_src_fx2_86 = (((itype_fx2 == lit(5, width: 3)) & (dtype_fx2[2..1] == lit(0, width: 2))) & (~fmul_guf_detect_fx2))
    _unfin_src_fx2_87 = ((a_denorm_fx2 | b_denorm_fx2) & (~(((((a_inf_fx2 | b_inf_fx2) | a_nan_fx2) | b_nan_fx2) | a_zero_fx2) | b_zero_fx2)))
    _unfin_src_fx2_88 = ((((_unfin_src_fx2_81 | _unfin_src_fx2_83) | _unfin_src_fx2_84) | _unfin_src_fx2_85) | (_unfin_src_fx2_86 & _unfin_src_fx2_87))
    _unfin_src_fx2_89 = (((((a_inf_fx2 | b_inf_fx2) | a_nan_fx2) | b_nan_fx2) | (aze_fx2 & azf_fx2)) | (bze_fx2 & bzf_fx2))
    _unfin_src_fx2_90 = (((itype_fx2 == lit(5, width: 3)) & (dtype_fx2[2..1] == lit(0, width: 2))) & (~_unfin_src_fx2_89))
    _unfin_src_fx2_91 = (_unfin_src_fx2_90 & (((aze_fx2 & (~azf_fx2)) & ns_mode_fx2) | ((bze_fx2 & (~bzf_fx2)) & ns_mode_fx2)))
    _unfin_src_fx2_92 = (((itype_fx2 == lit(6, width: 3)) & (dtype_fx2[2..1] == lit(0, width: 2))) & (~fdiv_guf_detect_fx2))
    _unfin_src_fx2_93 = ((_unfin_src_fx2_88 | _unfin_src_fx2_91) | ((_unfin_src_fx2_92 & (~(fdiv_ovf_detect_fx2 | fdiv_ovf_predict_fx2))) & _unfin_src_fx2_87))
    _unfin_src_fx2_94 = (((itype_fx2 == lit(6, width: 3)) & (dtype_fx2[2..1] == lit(0, width: 2))) & (~((b_zero_fx2 | b_nan_fx2) | b_inf_fx2)))
    _unfin_src_fx2_95 = ((itype_fx2 == lit(7, width: 3)) & ((b_denorm_fx2 & (~rs2_sign_fx2)) | ((bze_fx2 & (~bzf_fx2)) & ns_mode_fx2)))
    unfin_src_fx2 <= ((_unfin_src_fx2_93 | (_unfin_src_fx2_94 & ((aze_fx2 & (~azf_fx2)) & ns_mode_fx2))) | _unfin_src_fx2_95)
    _inf_src_result_fx2_96 = ((((itype_fx2 == lit(0, width: 3)) | (itype_fx2 == lit(1, width: 3))) & (a_inf_fx2 | b_inf_fx2)) & (~((a_inf_fx2 & b_inf_fx2) & logical_sub_fx2)))
    _inf_src_result_fx2_97 = ((((itype_fx2 == lit(5, width: 3)) & (a_inf_fx2 | b_inf_fx2)) & (~(a_zero_fx2 | b_zero_fx2))) & (~(a_nan_fx2 | b_nan_fx2)))
    _inf_src_result_fx2_98 = (((_inf_src_result_fx2_96 & (~(a_nan_fx2 | b_nan_fx2))) | _inf_src_result_fx2_97) | ((((itype_fx2 == lit(6, width: 3)) & a_inf_fx2) & (~b_inf_fx2)) & (~b_nan_fx2)))
    _inf_src_result_fx2_99 = (_inf_src_result_fx2_98 | ((((itype_fx2 == lit(6, width: 3)) & b_zero_fx2) & (~a_zero_fx2)) & (~a_nan_fx2)))
    inf_src_result_fx2 <= (_inf_src_result_fx2_99 | (((itype_fx2 == lit(7, width: 3)) & b_inf_fx2) & (~rs2_sign_fx2)))
    _zero_src_result_fx2_100 = (((itype_fx2 == lit(3, width: 3)) & (stype_fx2 == lit(3, width: 2))) & ((bze_fx2 & bzf_fx2) & (~rs2_fx2_b63)))
    _zero_src_result_fx2_101 = (_zero_src_result_fx2_100 | (((itype_fx2 == lit(3, width: 3)) & (stype_fx2 == lit(2, width: 2))) & fic_bzf32lsb_fx2))
    _zero_src_result_fx2_102 = (_zero_src_result_fx2_101 | ((((itype_fx2 == lit(6, width: 3)) & b_inf_fx2) & (~a_inf_fx2)) & (~a_nan_fx2)))
    _zero_src_result_fx2_103 = (_zero_src_result_fx2_102 | ((((itype_fx2 == lit(6, width: 3)) & a_zero_fx2) & (~b_zero_fx2)) & (~b_nan_fx2)))
    _zero_src_result_fx2_104 = (((itype_fx2 == lit(6, width: 3)) & (a_denorm_fx2 | b_denorm_fx2)) & (~(a_nan_fx2 | b_nan_fx2)))
    _zero_src_result_fx2_105 = (((_zero_src_result_fx2_104 & (~a_inf_fx2)) & (~b_zero_fx2)) & (~(fdiv_ovf_detect_fx2 | fdiv_ovf_predict_fx2)))
    _zero_src_result_fx2_106 = ((((itype_fx2 == lit(5, width: 3)) & (a_zero_fx2 | b_zero_fx2)) & (~(a_nan_fx2 | b_nan_fx2))) & (~(a_inf_fx2 | b_inf_fx2)))
    _zero_src_result_fx2_107 = (((itype_fx2 == lit(5, width: 3)) & (a_denorm_fx2 | b_denorm_fx2)) & (~(a_nan_fx2 | b_nan_fx2)))
    _zero_src_result_fx2_108 = (((_zero_src_result_fx2_103 | _zero_src_result_fx2_105) | _zero_src_result_fx2_106) | (_zero_src_result_fx2_107 & (~(a_inf_fx2 | b_inf_fx2))))
    zero_src_result_fx2 <= ((_zero_src_result_fx2_108 | ((itype_fx2 == lit(7, width: 3)) & b_zero_fx2)) | ((itype_fx2 == lit(7, width: 3)) & (b_denorm_fx2 & (~rs2_sign_fx2))))
    inf_maxint_result_fx2 <= ((itype_fx2 == lit(3, width: 3)) & b_inf_fx2)
    nan_maxint_result_fx2 <= ((itype_fx2 == lit(3, width: 3)) & b_nan_fx2)
    _nan_default_result_fx2_109 = (((itype_fx2 == lit(0, width: 3)) & ((a_inf_fx2 & b_inf_fx2) & logical_sub_fx2)) | (((itype_fx2 == lit(5, width: 3)) & (a_inf_fx2 | b_inf_fx2)) & (a_zero_fx2 | b_zero_fx2)))
    _nan_default_result_fx2_110 = (_nan_default_result_fx2_109 | ((itype_fx2 == lit(6, width: 3)) & ((a_inf_fx2 & b_inf_fx2) | (a_zero_fx2 & b_zero_fx2))))
    nan_default_result_fx2 <= (_nan_default_result_fx2_110 | ((itype_fx2 == lit(7, width: 3)) & (((~b_nan_fx2) & (~b_zero_fx2)) & rs2_sign_fx2)))
    nan_rs1prop_fx2 <= ((a_nan_fx2 & (~b_nan_fx2)) | (a_snan_fx2 & (~b_snan_fx2)))
    nan_rs2prop_fx2 <= (b_snan_fx2 | (b_qnan_fx2 & (~a_snan_fx2)))
    fpx_dzc_fx2 <= ((((fpx_dz_vld_fx2 & b_zero_fx2) & (~a_zero_fx2)) & (~a_nan_fx2)) & (~a_inf_fx2))
    i_fxp_nvc_fx2 <= (fcmp_nvc_fx2 | (fpx_nv_vld_fx2 & ((a_snan_fx2 | b_snan_fx2) | nan_default_result_fx2)))
    _local_predict_fx2_111 = (((i_predict_fx2 | fmul_denorm_detect_fx2) | q_fmul_unf_predict_fx2) | fadd_fcvt_denorm_detect_fx2)
    local_predict_fx2 <= ((dec_valid_fx2 & _local_predict_fx2_111) & (~dec_flush_fx2))
    fgu_predict_fx2 <= local_predict_fx2
    qthenan_fx2 <= (a_nan_fx2 | b_nan_fx2)
    _rm_near_dp_fx2_112 = ((((dtype_fx2 == lit(1, width: 3)) & (~(a_nan_fx2 | b_nan_fx2))) & (~(a_zero_fx2 | b_zero_fx2))) & (~(a_denorm_fx2 | b_denorm_fx2)))
    rm_near_dp_fx2 <= (_rm_near_dp_fx2_112 & (rd_mode_fx2 == lit(0, width: 2)))
    _rm_directed_dp_fx2_113 = (((rd_mode_fx2 == lit(2, width: 2)) & (~sign_inter_fx2)) | ((rd_mode_fx2 == lit(3, width: 2)) & sign_inter_fx2))
    rm_directed_dp_fx2 <= (_rm_near_dp_fx2_112 & _rm_directed_dp_fx2_113)
    _rm_near_sp_fx2_114 = ((((dtype_fx2 == lit(0, width: 3)) & (~(a_nan_fx2 | b_nan_fx2))) & (~(a_zero_fx2 | b_zero_fx2))) & (~(a_denorm_fx2 | b_denorm_fx2)))
    rm_near_sp_fx2 <= (_rm_near_sp_fx2_114 & (rd_mode_fx2 == lit(0, width: 2)))
    rm_directed_sp_fx2 <= (_rm_near_sp_fx2_114 & _rm_directed_dp_fx2_113)
    fdiv_aof_bzf_fx2 <= (((dtype_fx2 == lit(0, width: 3)) & (hi_aof_fx2 & bzf_fx2)) | ((dtype_fx2 == lit(1, width: 3)) & ((hi_aof_fx2 & lo_aof_fx2) & bzf_fx2)))
    _fmul_den2nor_m2_predict_fx2_115 = (((((aux_eint_eminm2_fx2 & (~aoe_fx2)) & (~boe_fx2)) & (~aze_fx2)) & (~bze_fx2)) & (itype_fx2 == lit(5, width: 3)))
    fmul_den2nor_m2_predict_fx2 <= (_fmul_den2nor_m2_predict_fx2_115 & (dtype_fx2[2..1] == lit(0, width: 2)))
    _fdiv_den2nor_m1_predict_fx2_116 = (((((aux_eint_eminm1_fx2 & fdiv_aof_bzf_fx2) & aux_enable_unf_fx2) & (~aoe_fx2)) & (~boe_fx2)) & (~aze_fx2))
    fdiv_den2nor_m1_predict_fx2 <= ((_fdiv_den2nor_m1_predict_fx2_116 & (~bze_fx2)) & (itype_fx2 == lit(6, width: 3)))
    fdiv_den2nor_sp_fx2 <= ((fdiv_den2nor_m1_predict_fx2 & rm_near_sp_fx2) | (fdiv_den2nor_m1_predict_fx2 & rm_directed_sp_fx2))
    fdiv_den2nor_dp_fx2 <= ((fdiv_den2nor_m1_predict_fx2 & rm_near_dp_fx2) | (fdiv_den2nor_m1_predict_fx2 & rm_directed_dp_fx2))
    _mse_zeros_fx2_117 = ((((bze_fx2 & fp_source_fx2) & (~logical_sub_fx2)) & fpf_cmp_swap_blta_fx2) | (((aze_fx2 & fp_dual_source_fx2) & (~logical_sub_fx2)) & (~fpf_cmp_swap_blta_fx2)))
    mse_zeros_fx2 <= ((_mse_zeros_fx2_117 | ((nan_rs2prop_fx2 & (~logical_sub_fx2)) & (~fpf_cmp_swap_blta_fx2))) | ((nan_rs1prop_fx2 & (~logical_sub_fx2)) & fpf_cmp_swap_blta_fx2))
    _mse_ones_fx2_118 = ((((bze_fx2 & fp_source_fx2) & logical_sub_fx2) & fpf_cmp_swap_blta_fx2) | (((aze_fx2 & fp_dual_source_fx2) & logical_sub_fx2) & (~fpf_cmp_swap_blta_fx2)))
    mse_ones_fx2 <= ((_mse_ones_fx2_118 | ((nan_rs2prop_fx2 & logical_sub_fx2) & (~fpf_cmp_swap_blta_fx2))) | ((nan_rs1prop_fx2 & logical_sub_fx2) & fpf_cmp_swap_blta_fx2))
    _mle_zeros_fx2_119 = (((bze_fx2 & fp_source_fx2) & (~fpf_cmp_swap_blta_fx2)) | ((aze_fx2 & fp_dual_source_fx2) & fpf_cmp_swap_blta_fx2))
    mle_zeros_fx2 <= ((_mle_zeros_fx2_119 | (nan_rs2prop_fx2 & fpf_cmp_swap_blta_fx2)) | (nan_rs1prop_fx2 & (~fpf_cmp_swap_blta_fx2)))
    _mass_align_fx2_120 = (((~(itype_fx2 == lit(3, width: 3))) & (dtype_fx2 == lit(0, width: 3))) & (fpe_align_sel_fx2 > lit(25, width: 11)))
    _mass_align_fx2_121 = (((~(itype_fx2 == lit(3, width: 3))) & (dtype_fx2 == lit(1, width: 3))) & (fpe_align_sel_fx2 > lit(54, width: 11)))
    mass_align_fx2 <= (_mass_align_fx2_120 | _mass_align_fx2_121)
    mass_align_sticky_fx2 <= ((mass_align_fx2 & (~(itype_fx2 == lit(1, width: 3)))) & (~(((aze_fx2 | bze_fx2) | aoe_fx2) | boe_fx2)))
    fpc_fadd_eac_enable_fx2 <= (fadd_logical_add_fx2 | (fadd_logical_sub_fx2 & (~(mass_align_fx2 & mass_align_sticky_fx2))))
    fpc_mle_sel_fx2 <= mle_zeros_fx2
    _fpc_fp_cin00_fx2_122 = ((fadd_logical_sub_fx2 & (a_nan_fx2 | b_nan_fx2)) | (fadd_logical_sub_fx2 & (aze_fx2 | bze_fx2)))
    _fpc_fp_cin00_fx2_123 = (logical_sub_fx2 & (~((itype_fx2 == lit(0, width: 3)) & (dtype_fx2[2..1] == lit(0, width: 2)))))
    fpc_fp_cin00_fx2 <= (_fpc_fp_cin00_fx2_122 | _fpc_fp_cin00_fx2_123)
    fpc_cin00_fx2 <= (logical_sub_fx2 & (~((itype_fx2 == lit(2, width: 3)) & (dtype_fx2 == lit(3, width: 3)))))
    fpc_cin16_48_fx2 <= (logical_sub_fx2 & (dtype_fx2 == lit(2, width: 3)))
    fpc_cin32_fx2 <= (logical_sub_fx2 & (dtype_fx2[2..1] == lit(1, width: 2)))
    fpc_prop16_48_fx2 <= (~(dtype_fx2 == lit(2, width: 3)))
    fpc_prop32_fx2 <= (~(dtype_fx2[2..1] == lit(1, width: 2)))
    _fcmp_nvc_fx2_124 = (((a_snan_fx2 | b_snan_fx2) & (itype_fx2 == lit(4, width: 3))) & (dtype_fx2[2..1] == lit(0, width: 2)))
    _fcmp_nvc_fx2_125 = (((a_nan_fx2 | b_nan_fx2) & (itype_fx2 == lit(4, width: 3))) & (dtype_fx2[2..1] == lit(0, width: 2)))
    fcmp_nvc_fx2 <= ((_fcmp_nvc_fx2_124 & (~fcmpe_fx2)) | (_fcmp_nvc_fx2_125 & fcmpe_fx2))
    i_pre_div_flush_fx2 <= ((dec_flush_fx2 | (fec_uecc_fx2 | fec_cecc_fx2)) | exu_flush_fx2)
    idiv0_trap_fx2 <= ((i_idiv0_trap_fx2 & (~dec_flush_fx2)) & (~exu_flush_fx2))
    _fpc_pre_div_flush_fx2_126 = (idiv0_trap_fx2 | (((itype_fx2[2..1] == lit(3, width: 2)) & dec_valid_fx2) & i_pre_div_flush_fx2))
    _fpc_pre_div_flush_fx2_127 = (((((itype_fx2[2..1] == lit(3, width: 2)) & dec_valid_fx2) & fpx_unfin_vld_fx2) & unfin_src_fx2) & (~ns_mode_fx2))
    _fpc_pre_div_flush_fx2_128 = ((((itype_fx2[2..1] == lit(3, width: 2)) & dec_valid_fx2) & fpx_unfin_vld_fx2) & fdiv_unf_detect_fx2)
    _fpc_pre_div_flush_fx2_129 = (((_fpc_pre_div_flush_fx2_128 & (~fdiv_guf_detect_fx2)) & (~fdiv_den2nor_sp_fx2)) & (~fdiv_den2nor_dp_fx2))
    fpc_pre_div_flush_fx2 <= ((_fpc_pre_div_flush_fx2_126 | _fpc_pre_div_flush_fx2_127) | (_fpc_pre_div_flush_fx2_129 & (~ns_mode_fx2)))
    _fpc_div_default_res_fx2_130 = ((((inf_src_result_fx2 | nan_default_result_fx2) | zero_src_result_fx2) | nan_rs1prop_fx2) | nan_rs2prop_fx2)
    _fpc_div_default_res_fx2_131 = (((_fpc_div_default_res_fx2_130 | fdiv_ovf_detect_fx2) | fdiv_unf_detect_fx2) | fdiv_guf_detect_fx2)
    fpc_div_default_res_fx2 <= ((((itype_fx2[2..1] == lit(3, width: 2)) & dec_valid_fx2) & (~i_pre_div_flush_fx2)) & ((fp_source_fx2 & _fpc_div_default_res_fx2_131) | idiv0_trap_fx2))
    aboe_fx2 <= ((aoe_fx2 & fp_dual_source_fx2) | boe_fx2)
    abze_fx2 <= ((aze_fx2 & fp_dual_source_fx2) | bze_fx2)
    sp_source_fx2 <= (stype_fx2 == lit(0, width: 2))
    ecc_trap_fx2 <= (fec_uecc_fx2 | fec_cecc_fx2)
    fpc_emin_fx3 <= fdiv_unf_predict_fx3
    _fpc_gsr0_mask_sel_fx3_132 = ((fac_tlu_flush_fx3 | dec_flush_fx3) & ((~rng_wr_gsr_4f) | (gsr_asr_tid_fx3 != lit(0, width: 3))))
    fpc_gsr0_mask_sel_fx3 <= (gsr0_mask_sel_fx3 & (~_fpc_gsr0_mask_sel_fx3_132).replicate(2))
    _fpc_gsr1_mask_sel_fx3_133 = ((fac_tlu_flush_fx3 | dec_flush_fx3) & ((~rng_wr_gsr_4f) | (gsr_asr_tid_fx3 != lit(1, width: 3))))
    fpc_gsr1_mask_sel_fx3 <= (gsr1_mask_sel_fx3 & (~_fpc_gsr1_mask_sel_fx3_133).replicate(2))
    _fpc_gsr2_mask_sel_fx3_134 = ((fac_tlu_flush_fx3 | dec_flush_fx3) & ((~rng_wr_gsr_4f) | (gsr_asr_tid_fx3 != lit(2, width: 3))))
    fpc_gsr2_mask_sel_fx3 <= (gsr2_mask_sel_fx3 & (~_fpc_gsr2_mask_sel_fx3_134).replicate(2))
    _fpc_gsr3_mask_sel_fx3_135 = ((fac_tlu_flush_fx3 | dec_flush_fx3) & ((~rng_wr_gsr_4f) | (gsr_asr_tid_fx3 != lit(3, width: 3))))
    fpc_gsr3_mask_sel_fx3 <= (gsr3_mask_sel_fx3 & (~_fpc_gsr3_mask_sel_fx3_135).replicate(2))
    _fpc_gsr4_mask_sel_fx3_136 = ((fac_tlu_flush_fx3 | dec_flush_fx3) & ((~rng_wr_gsr_4f) | (gsr_asr_tid_fx3 != lit(4, width: 3))))
    fpc_gsr4_mask_sel_fx3 <= (gsr4_mask_sel_fx3 & (~_fpc_gsr4_mask_sel_fx3_136).replicate(2))
    _fpc_gsr5_mask_sel_fx3_137 = ((fac_tlu_flush_fx3 | dec_flush_fx3) & ((~rng_wr_gsr_4f) | (gsr_asr_tid_fx3 != lit(5, width: 3))))
    fpc_gsr5_mask_sel_fx3 <= (gsr5_mask_sel_fx3 & (~_fpc_gsr5_mask_sel_fx3_137).replicate(2))
    _fpc_gsr6_mask_sel_fx3_138 = ((fac_tlu_flush_fx3 | dec_flush_fx3) & ((~rng_wr_gsr_4f) | (gsr_asr_tid_fx3 != lit(6, width: 3))))
    fpc_gsr6_mask_sel_fx3 <= (gsr6_mask_sel_fx3 & (~_fpc_gsr6_mask_sel_fx3_138).replicate(2))
    _fpc_gsr7_mask_sel_fx3_139 = ((fac_tlu_flush_fx3 | dec_flush_fx3) & ((~rng_wr_gsr_4f) | (gsr_asr_tid_fx3 != lit(7, width: 3))))
    fpc_gsr7_mask_sel_fx3 <= (gsr7_mask_sel_fx3 & (~_fpc_gsr7_mask_sel_fx3_139).replicate(2))
    gsr_w_vld_fx3 <= ((i_gsr_w_vld_fx3 & (~fac_tlu_flush_fx3)) & (~dec_flush_fx3))
    fgx_siam_fx3 <= ((i_fgx_siam_fx3 & (~fac_tlu_flush_fx3)) & (~dec_flush_fx3))
    idiv0_trap_fx3 <= ((i_idiv0_trap_fx3 & (~dec_flush_fx3)) & (~fac_tlu_flush_fx3))
    w1_vld_fx3 <= (((i_w1_vld_fx3 & (~dec_flush_fx3).replicate(2)) & (~fac_tlu_flush_fx3).replicate(2)) & (~((fec_uecc_fx2 | fec_cecc_fx2) & fgx_pdist_fx3)).replicate(2))
    lzd_override_fx3 <= (((~logical_sub_fx3) & (~(itype_fx3 == lit(1, width: 3)))) | (itype_fx3 == lit(3, width: 3)))
    div_dec_issue_fx3 <= (div_valid_fx3 & (~divq_valid_fx3))
    div_divq_issue_fx3 <= (div_valid_fx3 & divq_valid_fx3)
    div_divq_load_fx3 <= ((~div_valid_fx3) & divq_valid_fx3)
    div_hold_fx3 <= ((~div_dec_issue_fx3) & (~div_divq_issue_fx3))
    _fdiv_ovf_predict_inf_fx3_140 = ((fpc_rd_mode_fx3 == lit(0, width: 2)) | ((fpc_rd_mode_fx3 == lit(2, width: 2)) & (~sign_inter_fx3)))
    fdiv_ovf_predict_inf_fx3 <= (fdiv_ovf_predict_fx3 & (_fdiv_ovf_predict_inf_fx3_140 | ((fpc_rd_mode_fx3 == lit(3, width: 2)) & sign_inter_fx3)))
    _fdiv_ovf_predict_max_fx3_141 = ((fpc_rd_mode_fx3 == lit(1, width: 2)) | ((fpc_rd_mode_fx3 == lit(2, width: 2)) & sign_inter_fx3))
    fdiv_ovf_predict_max_fx3 <= (fdiv_ovf_predict_fx3 & (_fdiv_ovf_predict_max_fx3_141 | ((fpc_rd_mode_fx3 == lit(3, width: 2)) & (~sign_inter_fx3))))
    _div_eint_in_fx3_142 = cat(
      fsr_tem_fx3[3], fsr_tem_fx3[2], fsr_tem_fx3[0], ns_mode_fx3, fdiv_ovf_predict_inf_fx3,
      fdiv_ovf_predict_max_fx3, fdiv_unf_predict_fx3, sign_inter_fx3, fpd_eint_fx3
    )
    _div_eint_in_fx3_143 = ((div_dec_issue_fx3.replicate(19) & _div_eint_in_fx3_142) | (div_divq_issue_fx3.replicate(19) & divq_eint_fx4))
    div_eint_in_fx3 <= (_div_eint_in_fx3_143 | (div_hold_fx3.replicate(19) & div_eint_fx4))
    divq_eint_in_fx3 <= ((div_divq_load_fx3.replicate(19) & _div_eint_in_fx3_142) | ((~div_divq_load_fx3).replicate(19) & divq_eint_fx4))
    _dpint_zero_fx3_144 = ((((~rs2_exp_fx3[10]) & (~(rs2_exp_fx3 == lit(0x3ff, width: 11)))) & (~(bze_fx3 & bzf_fx3))) & (itype_fx3 == lit(2, width: 3)))
    dpint_zero_fx3 <= (_dpint_zero_fx3_144 & (stype_fx3[0] == lit(1, width: 1)))
    _spint_zero_fx3_145 = ((((~rs2_exp_fx3[7]) & (~(rs2_exp_fx3[7..0] == lit(127, width: 8)))) & (~(bze_fx3 & bzf_fx3))) & (itype_fx3 == lit(2, width: 3)))
    spint_zero_fx3 <= (_spint_zero_fx3_145 & (stype_fx3[0] == lit(0, width: 1)))
    fpint_zero_fx3 <= (dpint_zero_fx3 | spint_zero_fx3)
    _dp_large_maxint_result_fx3_146 = ((rs2_exp_fx3 > lit(0x43e, width: 11)) | ((rs2_exp_fx3 == lit(0x43e, width: 11)) & (~sign_inter_fx3)))
    _dp_large_maxint_result_fx3_147 = (_dp_large_maxint_result_fx3_146 | (((rs2_exp_fx3 == lit(0x43e, width: 11)) & sign_inter_fx3) & (~bzf_fx3)))
    _dp_large_maxint_result_fx3_148 = (((itype_fx3 == lit(2, width: 3)) & (stype_fx3 == lit(1, width: 2))) & (dtype_fx3 == lit(4, width: 3)))
    _dp_large_maxint_result_fx3_149 = ((rs2_exp_fx3[7..0] > lit(190, width: 8)) | ((rs2_exp_fx3[7..0] == lit(190, width: 8)) & (~sign_inter_fx3)))
    _dp_large_maxint_result_fx3_150 = (_dp_large_maxint_result_fx3_149 | (((rs2_exp_fx3[7..0] == lit(190, width: 8)) & sign_inter_fx3) & (~bzf_fx3)))
    _dp_large_maxint_result_fx3_151 = (((itype_fx3 == lit(2, width: 3)) & (stype_fx3 == lit(0, width: 2))) & (dtype_fx3 == lit(4, width: 3)))
    _dp_large_maxint_result_fx3_152 = ((_dp_large_maxint_result_fx3_147 & _dp_large_maxint_result_fx3_148) | (_dp_large_maxint_result_fx3_150 & _dp_large_maxint_result_fx3_151))
    _dp_large_maxint_result_fx3_153 = ((rs2_exp_fx3 > lit(0x41e, width: 11)) | ((rs2_exp_fx3 == lit(0x41e, width: 11)) & (~sign_inter_fx3)))
    _dp_large_maxint_result_fx3_154 = (_dp_large_maxint_result_fx3_153 | (((rs2_exp_fx3 == lit(0x41e, width: 11)) & sign_inter_fx3) & (~bzf31msb_fx3)))
    _dp_large_maxint_result_fx3_155 = (((itype_fx3 == lit(2, width: 3)) & (stype_fx3 == lit(1, width: 2))) & (dtype_fx3 == lit(3, width: 3)))
    dp_large_maxint_result_fx3 <= (_dp_large_maxint_result_fx3_152 | (_dp_large_maxint_result_fx3_154 & _dp_large_maxint_result_fx3_155))
    _sp_large_maxint_result_fx3_156 = ((rs2_exp_fx3[7..0] > lit(158, width: 8)) | ((rs2_exp_fx3[7..0] == lit(158, width: 8)) & (~sign_inter_fx3)))
    _sp_large_maxint_result_fx3_157 = (_sp_large_maxint_result_fx3_156 | (((rs2_exp_fx3[7..0] == lit(158, width: 8)) & sign_inter_fx3) & (~bzf_fx3)))
    _sp_large_maxint_result_fx3_158 = (((itype_fx3 == lit(2, width: 3)) & (stype_fx3 == lit(0, width: 2))) & (dtype_fx3 == lit(3, width: 3)))
    sp_large_maxint_result_fx3 <= (_sp_large_maxint_result_fx3_157 & _sp_large_maxint_result_fx3_158)
    maxint_result_fx3 <= (((nan_maxint_result_fx3 | inf_maxint_result_fx3) | dp_large_maxint_result_fx3) | sp_large_maxint_result_fx3)
    fpx_nvc_fx3 <= (i_fxp_nvc_fx3 | maxint_result_fx3)
    _gsr0_11bits_fx3_159 = ((rng_wr_gsr_4f & (gsr_asr_tid_fx3 == lit(0, width: 3))).replicate(11) & cat(in_rngl_cdbus_3f_b27_25, in_rngl_cdbus_3f[7..3], in_rngl_cdbus_3f[2..0]))
    _gsr0_11bits_fx3_160 = ((fgx_siam_fx3 & (tid_fx3 == lit(0, width: 3))).replicate(11) & cat(gsr_imirnd_fx3, gsr0_11bits_fx4[7..3], gsr0_11bits_fx4[2..0]))
    _gsr0_11bits_fx3_161 = ((gsr_w_vld_fx3 & (tid_fx3 == lit(0, width: 3))).replicate(11) & cat(gsr0_11bits_fx4[10..8], gsr0_11bits_fx4[7..3], gsr_align_fx3))
    _gsr0_11bits_fx3_162 = (((~fgx_siam_fx3) & (~gsr_w_vld_fx3)) | ((fgx_siam_fx3 | gsr_w_vld_fx3) & (tid_fx3 != lit(0, width: 3))))
    _gsr0_11bits_fx3_163 = (((~rng_wr_gsr_4f) | (rng_wr_gsr_4f & (gsr_asr_tid_fx3 != lit(0, width: 3)))) & _gsr0_11bits_fx3_162)
    _gsr0_11bits_fx3_164 = (_gsr0_11bits_fx3_163.replicate(11) & cat(gsr0_11bits_fx4[10..8], gsr0_11bits_fx4[7..3], gsr0_11bits_fx4[2..0]))
    gsr0_11bits_fx3 <= (((_gsr0_11bits_fx3_159 | _gsr0_11bits_fx3_160) | _gsr0_11bits_fx3_161) | _gsr0_11bits_fx3_164)
    _gsr1_11bits_fx3_165 = ((rng_wr_gsr_4f & (gsr_asr_tid_fx3 == lit(1, width: 3))).replicate(11) & cat(in_rngl_cdbus_3f_b27_25, in_rngl_cdbus_3f[7..3], in_rngl_cdbus_3f[2..0]))
    _gsr1_11bits_fx3_166 = ((fgx_siam_fx3 & (tid_fx3 == lit(1, width: 3))).replicate(11) & cat(gsr_imirnd_fx3, gsr1_11bits_fx4[7..3], gsr1_11bits_fx4[2..0]))
    _gsr1_11bits_fx3_167 = ((gsr_w_vld_fx3 & (tid_fx3 == lit(1, width: 3))).replicate(11) & cat(gsr1_11bits_fx4[10..8], gsr1_11bits_fx4[7..3], gsr_align_fx3))
    _gsr1_11bits_fx3_168 = (((~fgx_siam_fx3) & (~gsr_w_vld_fx3)) | ((fgx_siam_fx3 | gsr_w_vld_fx3) & (tid_fx3 != lit(1, width: 3))))
    _gsr1_11bits_fx3_169 = (((~rng_wr_gsr_4f) | (rng_wr_gsr_4f & (gsr_asr_tid_fx3 != lit(1, width: 3)))) & _gsr1_11bits_fx3_168)
    _gsr1_11bits_fx3_170 = (_gsr1_11bits_fx3_169.replicate(11) & cat(gsr1_11bits_fx4[10..8], gsr1_11bits_fx4[7..3], gsr1_11bits_fx4[2..0]))
    gsr1_11bits_fx3 <= (((_gsr1_11bits_fx3_165 | _gsr1_11bits_fx3_166) | _gsr1_11bits_fx3_167) | _gsr1_11bits_fx3_170)
    _gsr2_11bits_fx3_171 = ((rng_wr_gsr_4f & (gsr_asr_tid_fx3 == lit(2, width: 3))).replicate(11) & cat(in_rngl_cdbus_3f_b27_25, in_rngl_cdbus_3f[7..3], in_rngl_cdbus_3f[2..0]))
    _gsr2_11bits_fx3_172 = ((fgx_siam_fx3 & (tid_fx3 == lit(2, width: 3))).replicate(11) & cat(gsr_imirnd_fx3, gsr2_11bits_fx4[7..3], gsr2_11bits_fx4[2..0]))
    _gsr2_11bits_fx3_173 = ((gsr_w_vld_fx3 & (tid_fx3 == lit(2, width: 3))).replicate(11) & cat(gsr2_11bits_fx4[10..8], gsr2_11bits_fx4[7..3], gsr_align_fx3))
    _gsr2_11bits_fx3_174 = (((~fgx_siam_fx3) & (~gsr_w_vld_fx3)) | ((fgx_siam_fx3 | gsr_w_vld_fx3) & (tid_fx3 != lit(2, width: 3))))
    _gsr2_11bits_fx3_175 = (((~rng_wr_gsr_4f) | (rng_wr_gsr_4f & (gsr_asr_tid_fx3 != lit(2, width: 3)))) & _gsr2_11bits_fx3_174)
    _gsr2_11bits_fx3_176 = (_gsr2_11bits_fx3_175.replicate(11) & cat(gsr2_11bits_fx4[10..8], gsr2_11bits_fx4[7..3], gsr2_11bits_fx4[2..0]))
    gsr2_11bits_fx3 <= (((_gsr2_11bits_fx3_171 | _gsr2_11bits_fx3_172) | _gsr2_11bits_fx3_173) | _gsr2_11bits_fx3_176)
    _gsr3_11bits_fx3_177 = ((rng_wr_gsr_4f & (gsr_asr_tid_fx3 == lit(3, width: 3))).replicate(11) & cat(in_rngl_cdbus_3f_b27_25, in_rngl_cdbus_3f[7..3], in_rngl_cdbus_3f[2..0]))
    _gsr3_11bits_fx3_178 = ((fgx_siam_fx3 & (tid_fx3 == lit(3, width: 3))).replicate(11) & cat(gsr_imirnd_fx3, gsr3_11bits_fx4[7..3], gsr3_11bits_fx4[2..0]))
    _gsr3_11bits_fx3_179 = ((gsr_w_vld_fx3 & (tid_fx3 == lit(3, width: 3))).replicate(11) & cat(gsr3_11bits_fx4[10..8], gsr3_11bits_fx4[7..3], gsr_align_fx3))
    _gsr3_11bits_fx3_180 = (((~fgx_siam_fx3) & (~gsr_w_vld_fx3)) | ((fgx_siam_fx3 | gsr_w_vld_fx3) & (tid_fx3 != lit(3, width: 3))))
    _gsr3_11bits_fx3_181 = (((~rng_wr_gsr_4f) | (rng_wr_gsr_4f & (gsr_asr_tid_fx3 != lit(3, width: 3)))) & _gsr3_11bits_fx3_180)
    _gsr3_11bits_fx3_182 = (_gsr3_11bits_fx3_181.replicate(11) & cat(gsr3_11bits_fx4[10..8], gsr3_11bits_fx4[7..3], gsr3_11bits_fx4[2..0]))
    gsr3_11bits_fx3 <= (((_gsr3_11bits_fx3_177 | _gsr3_11bits_fx3_178) | _gsr3_11bits_fx3_179) | _gsr3_11bits_fx3_182)
    _gsr4_11bits_fx3_183 = ((rng_wr_gsr_4f & (gsr_asr_tid_fx3 == lit(4, width: 3))).replicate(11) & cat(in_rngl_cdbus_3f_b27_25, in_rngl_cdbus_3f[7..3], in_rngl_cdbus_3f[2..0]))
    _gsr4_11bits_fx3_184 = ((fgx_siam_fx3 & (tid_fx3 == lit(4, width: 3))).replicate(11) & cat(gsr_imirnd_fx3, gsr4_11bits_fx4[7..3], gsr4_11bits_fx4[2..0]))
    _gsr4_11bits_fx3_185 = ((gsr_w_vld_fx3 & (tid_fx3 == lit(4, width: 3))).replicate(11) & cat(gsr4_11bits_fx4[10..8], gsr4_11bits_fx4[7..3], gsr_align_fx3))
    _gsr4_11bits_fx3_186 = (((~fgx_siam_fx3) & (~gsr_w_vld_fx3)) | ((fgx_siam_fx3 | gsr_w_vld_fx3) & (tid_fx3 != lit(4, width: 3))))
    _gsr4_11bits_fx3_187 = (((~rng_wr_gsr_4f) | (rng_wr_gsr_4f & (gsr_asr_tid_fx3 != lit(4, width: 3)))) & _gsr4_11bits_fx3_186)
    _gsr4_11bits_fx3_188 = (_gsr4_11bits_fx3_187.replicate(11) & cat(gsr4_11bits_fx4[10..8], gsr4_11bits_fx4[7..3], gsr4_11bits_fx4[2..0]))
    gsr4_11bits_fx3 <= (((_gsr4_11bits_fx3_183 | _gsr4_11bits_fx3_184) | _gsr4_11bits_fx3_185) | _gsr4_11bits_fx3_188)
    _gsr5_11bits_fx3_189 = ((rng_wr_gsr_4f & (gsr_asr_tid_fx3 == lit(5, width: 3))).replicate(11) & cat(in_rngl_cdbus_3f_b27_25, in_rngl_cdbus_3f[7..3], in_rngl_cdbus_3f[2..0]))
    _gsr5_11bits_fx3_190 = ((fgx_siam_fx3 & (tid_fx3 == lit(5, width: 3))).replicate(11) & cat(gsr_imirnd_fx3, gsr5_11bits_fx4[7..3], gsr5_11bits_fx4[2..0]))
    _gsr5_11bits_fx3_191 = ((gsr_w_vld_fx3 & (tid_fx3 == lit(5, width: 3))).replicate(11) & cat(gsr5_11bits_fx4[10..8], gsr5_11bits_fx4[7..3], gsr_align_fx3))
    _gsr5_11bits_fx3_192 = (((~fgx_siam_fx3) & (~gsr_w_vld_fx3)) | ((fgx_siam_fx3 | gsr_w_vld_fx3) & (tid_fx3 != lit(5, width: 3))))
    _gsr5_11bits_fx3_193 = (((~rng_wr_gsr_4f) | (rng_wr_gsr_4f & (gsr_asr_tid_fx3 != lit(5, width: 3)))) & _gsr5_11bits_fx3_192)
    _gsr5_11bits_fx3_194 = (_gsr5_11bits_fx3_193.replicate(11) & cat(gsr5_11bits_fx4[10..8], gsr5_11bits_fx4[7..3], gsr5_11bits_fx4[2..0]))
    gsr5_11bits_fx3 <= (((_gsr5_11bits_fx3_189 | _gsr5_11bits_fx3_190) | _gsr5_11bits_fx3_191) | _gsr5_11bits_fx3_194)
    _gsr6_11bits_fx3_195 = ((rng_wr_gsr_4f & (gsr_asr_tid_fx3 == lit(6, width: 3))).replicate(11) & cat(in_rngl_cdbus_3f_b27_25, in_rngl_cdbus_3f[7..3], in_rngl_cdbus_3f[2..0]))
    _gsr6_11bits_fx3_196 = ((fgx_siam_fx3 & (tid_fx3 == lit(6, width: 3))).replicate(11) & cat(gsr_imirnd_fx3, gsr6_11bits_fx4[7..3], gsr6_11bits_fx4[2..0]))
    _gsr6_11bits_fx3_197 = ((gsr_w_vld_fx3 & (tid_fx3 == lit(6, width: 3))).replicate(11) & cat(gsr6_11bits_fx4[10..8], gsr6_11bits_fx4[7..3], gsr_align_fx3))
    _gsr6_11bits_fx3_198 = (((~fgx_siam_fx3) & (~gsr_w_vld_fx3)) | ((fgx_siam_fx3 | gsr_w_vld_fx3) & (tid_fx3 != lit(6, width: 3))))
    _gsr6_11bits_fx3_199 = (((~rng_wr_gsr_4f) | (rng_wr_gsr_4f & (gsr_asr_tid_fx3 != lit(6, width: 3)))) & _gsr6_11bits_fx3_198)
    _gsr6_11bits_fx3_200 = (_gsr6_11bits_fx3_199.replicate(11) & cat(gsr6_11bits_fx4[10..8], gsr6_11bits_fx4[7..3], gsr6_11bits_fx4[2..0]))
    gsr6_11bits_fx3 <= (((_gsr6_11bits_fx3_195 | _gsr6_11bits_fx3_196) | _gsr6_11bits_fx3_197) | _gsr6_11bits_fx3_200)
    _gsr7_11bits_fx3_201 = ((rng_wr_gsr_4f & (gsr_asr_tid_fx3 == lit(7, width: 3))).replicate(11) & cat(in_rngl_cdbus_3f_b27_25, in_rngl_cdbus_3f[7..3], in_rngl_cdbus_3f[2..0]))
    _gsr7_11bits_fx3_202 = ((fgx_siam_fx3 & (tid_fx3 == lit(7, width: 3))).replicate(11) & cat(gsr_imirnd_fx3, gsr7_11bits_fx4[7..3], gsr7_11bits_fx4[2..0]))
    _gsr7_11bits_fx3_203 = ((gsr_w_vld_fx3 & (tid_fx3 == lit(7, width: 3))).replicate(11) & cat(gsr7_11bits_fx4[10..8], gsr7_11bits_fx4[7..3], gsr_align_fx3))
    _gsr7_11bits_fx3_204 = (((~fgx_siam_fx3) & (~gsr_w_vld_fx3)) | ((fgx_siam_fx3 | gsr_w_vld_fx3) & (tid_fx3 != lit(7, width: 3))))
    _gsr7_11bits_fx3_205 = (((~rng_wr_gsr_4f) | (rng_wr_gsr_4f & (gsr_asr_tid_fx3 != lit(7, width: 3)))) & _gsr7_11bits_fx3_204)
    _gsr7_11bits_fx3_206 = (_gsr7_11bits_fx3_205.replicate(11) & cat(gsr7_11bits_fx4[10..8], gsr7_11bits_fx4[7..3], gsr7_11bits_fx4[2..0]))
    gsr7_11bits_fx3 <= (((_gsr7_11bits_fx3_201 | _gsr7_11bits_fx3_202) | _gsr7_11bits_fx3_203) | _gsr7_11bits_fx3_206)
    _gsr_11bits_fx3_207 = (((tid_fx2 == lit(0, width: 3)).replicate(8) & gsr0_11bits_fx3[7..0]) | ((tid_fx2 == lit(1, width: 3)).replicate(8) & gsr1_11bits_fx3[7..0]))
    _gsr_11bits_fx3_208 = ((_gsr_11bits_fx3_207 | ((tid_fx2 == lit(2, width: 3)).replicate(8) & gsr2_11bits_fx3[7..0])) | ((tid_fx2 == lit(3, width: 3)).replicate(8) & gsr3_11bits_fx3[7..0]))
    _gsr_11bits_fx3_209 = ((_gsr_11bits_fx3_208 | ((tid_fx2 == lit(4, width: 3)).replicate(8) & gsr4_11bits_fx3[7..0])) | ((tid_fx2 == lit(5, width: 3)).replicate(8) & gsr5_11bits_fx3[7..0]))
    gsr_11bits_fx3 <= ((_gsr_11bits_fx3_209 | ((tid_fx2 == lit(6, width: 3)).replicate(8) & gsr6_11bits_fx3[7..0])) | ((tid_fx2 == lit(7, width: 3)).replicate(8) & gsr7_11bits_fx3[7..0]))
    _gsr_asr_11bits_fx3_210 = (((fac_gsr_asr_tid_fx2 == lit(0, width: 3)).replicate(11) & gsr0_11bits_fx3) | ((fac_gsr_asr_tid_fx2 == lit(1, width: 3)).replicate(11) & gsr1_11bits_fx3))
    _gsr_asr_11bits_fx3_211 = (_gsr_asr_11bits_fx3_210 | ((fac_gsr_asr_tid_fx2 == lit(2, width: 3)).replicate(11) & gsr2_11bits_fx3))
    _gsr_asr_11bits_fx3_212 = (_gsr_asr_11bits_fx3_211 | ((fac_gsr_asr_tid_fx2 == lit(3, width: 3)).replicate(11) & gsr3_11bits_fx3))
    _gsr_asr_11bits_fx3_213 = (_gsr_asr_11bits_fx3_212 | ((fac_gsr_asr_tid_fx2 == lit(4, width: 3)).replicate(11) & gsr4_11bits_fx3))
    _gsr_asr_11bits_fx3_214 = (_gsr_asr_11bits_fx3_213 | ((fac_gsr_asr_tid_fx2 == lit(5, width: 3)).replicate(11) & gsr5_11bits_fx3))
    _gsr_asr_11bits_fx3_215 = (_gsr_asr_11bits_fx3_214 | ((fac_gsr_asr_tid_fx2 == lit(6, width: 3)).replicate(11) & gsr6_11bits_fx3))
    gsr_asr_11bits_fx3 <= (_gsr_asr_11bits_fx3_215 | ((fac_gsr_asr_tid_fx2 == lit(7, width: 3)).replicate(11) & gsr7_11bits_fx3))
    _gsr_imirnd_held_fx3_216 = (((tid_fx1 == lit(0, width: 3)).replicate(3) & gsr0_11bits_fx4[10..8]) | ((tid_fx1 == lit(1, width: 3)).replicate(3) & gsr1_11bits_fx4[10..8]))
    _gsr_imirnd_held_fx3_217 = (_gsr_imirnd_held_fx3_216 | ((tid_fx1 == lit(2, width: 3)).replicate(3) & gsr2_11bits_fx4[10..8]))
    _gsr_imirnd_held_fx3_218 = (_gsr_imirnd_held_fx3_217 | ((tid_fx1 == lit(3, width: 3)).replicate(3) & gsr3_11bits_fx4[10..8]))
    _gsr_imirnd_held_fx3_219 = (_gsr_imirnd_held_fx3_218 | ((tid_fx1 == lit(4, width: 3)).replicate(3) & gsr4_11bits_fx4[10..8]))
    _gsr_imirnd_held_fx3_220 = (_gsr_imirnd_held_fx3_219 | ((tid_fx1 == lit(5, width: 3)).replicate(3) & gsr5_11bits_fx4[10..8]))
    _gsr_imirnd_held_fx3_221 = (_gsr_imirnd_held_fx3_220 | ((tid_fx1 == lit(6, width: 3)).replicate(3) & gsr6_11bits_fx4[10..8]))
    gsr_imirnd_held_fx3 <= (_gsr_imirnd_held_fx3_221 | ((tid_fx1 == lit(7, width: 3)).replicate(3) & gsr7_11bits_fx4[10..8]))
    siam_1ahead_sel_fx3 <= (fac_fgx_siam_fx2 & (tid_fx1 == tid_fx2))
    siam_2ahead_sel_fx3 <= (((~siam_1ahead_sel_fx3) & fgx_siam_fx3) & (tid_fx1 == tid_fx3))
    siam_none_sel_fx3 <= ((~siam_1ahead_sel_fx3) & (~siam_2ahead_sel_fx3))
    _gsr_irnd_fx3_222 = ((siam_1ahead_sel_fx3.replicate(3) & gsr_imirnd_fx2) | (siam_2ahead_sel_fx3.replicate(3) & gsr_imirnd_fx3))
    gsr_irnd_fx3 <= (_gsr_irnd_fx3_222 | (siam_none_sel_fx3.replicate(3) & gsr_imirnd_held_fx3))[1..0]
    gsr_im_fx3 <= (_gsr_irnd_fx3_222 | (siam_none_sel_fx3.replicate(3) & gsr_imirnd_held_fx3))[2]
    maxpos_result_fx4 <= (maxint_result_fx4 & (~sign_inter_fx4))
    maxneg_result_fx4 <= (maxint_result_fx4 & sign_inter_fx4)
    mulscc_iccn_fx4 <= fpf_ma_sum_fx4[22]
    mulscc_iccc_fx4 <= fpf_ma_sum_fx4[23]
    mulscc_iccv_fx4 <= (((rs1_fx4_b31 & rs2_fx4_b31) & (~fpf_ma_sum_fx4[22])) | (((~rs1_fx4_b31) & (~rs2_fx4_b31)) & fpf_ma_sum_fx4[22]))
    exp_sel_mul_fx4 <= ((itype_fx4 == lit(5, width: 3)) & (~(a_nan_fx4 | b_nan_fx4)))
    fpc_sp_dest_fx4 <= (dtype_fx4 == lit(0, width: 3))
    fpc_fpd_sign_res <= div_eint_fx4[11]
    _fpd_exp_res_223 = ((fdc_dec_exp_early & fpd_const_sel_0_0).replicate(11) & (div_eint_fx4[10..0] + lit(0x7ff, width: 11)).resize(11))
    _fpd_exp_res_224 = ((((~fdc_dec_exp_early) & fpd_const_sel_0_0).replicate(11) & div_eint_fx4[10..0]) | _fpd_exp_res_223)
    _fpd_exp_res_225 = (_fpd_exp_res_224 | (((~reduce_or(fpd_const_sel)) & div_eint_fx4[12]).replicate(11) & lit(0, width: 11)))
    _fpd_exp_res_226 = (_fpd_exp_res_225 | (((~reduce_or(fpd_const_sel)) & div_eint_fx4[14]).replicate(11) & lit(0x7ff, width: 11)))
    fpd_exp_res <= (_fpd_exp_res_226 | (fpd_const_sel_1_1.replicate(11) & lit(0x7fe, width: 11)))
    sign_retain_zero_fx4 <= (~logical_sub_fx4)
    sign_zero_fx4 <= (((~sign_retain_zero_fx4) & (rd_mode_fx4 == lit(3, width: 2))) | (sign_retain_zero_fx4 & sign_inter_fx4))
    add_ma_cout_fx4 <= ((~(logical_sub_fx4 & (itype_fx4 == lit(0, width: 3)))) & fpf_ma_cout_fx4)
    _convert_fmt_1xx_fx4_227 = (((itype_fx4 == lit(3, width: 3)) | (itype_fx4 == lit(1, width: 3))) & (dtype_fx4 == lit(0, width: 3)))
    convert_fmt_1xx_fx4 <= (fpf_ma_cout_fx4 & _convert_fmt_1xx_fx4_227)
    convert_fmt_01x_fx4 <= ((~fpf_ma_cout_fx4) & _convert_fmt_1xx_fx4_227)
    fxtod_fmt_1xx_fx4 <= (fpf_ma_cout_fx4 & ((itype_fx4 == lit(3, width: 3)) & (dtype_fx4 == lit(1, width: 3))))
    fxtod_fmt_01x_fx4 <= ((~fpf_ma_cout_fx4) & ((itype_fx4 == lit(3, width: 3)) & (dtype_fx4 == lit(1, width: 3))))
    add_fmt_1xx_fx4 <= ((convert_fmt_1xx_fx4 | fxtod_fmt_1xx_fx4) | ((add_ma_cout_fx4 == lit(1, width: 1)) & (itype_fx4 == lit(0, width: 3))))
    _add_fmt_01x_fx4_228 = ((cat(add_ma_cout_fx4, fpf_ma_sum_fx4[54]) == lit(1, width: 2)) & (itype_fx4 == lit(0, width: 3)))
    add_fmt_01x_fx4 <= ((convert_fmt_01x_fx4 | fxtod_fmt_01x_fx4) | _add_fmt_01x_fx4_228)
    add_fmt_001_fx4 <= ((cat(add_ma_cout_fx4, fpf_ma_sum_fx4[54..53]) == lit(1, width: 3)) & (itype_fx4 == lit(0, width: 3)))
    aln_fmt_1xx_fx4 <= ((add_ma_cout_fx4 == lit(1, width: 1)) & (itype_fx4 == lit(0, width: 3)))
    aln_fmt_01x_fx4 <= _add_fmt_01x_fx4_228
    add_lsb_bit_dp_fx4 <= (((add_fmt_1xx_fx4 & fpf_ma_sum_fx4[3]) | (add_fmt_01x_fx4 & fpf_ma_sum_fx4[2])) | (add_fmt_001_fx4 & fpf_ma_sum_fx4[1]))
    add_g_bit_dp_fx4 <= (((add_fmt_1xx_fx4 & fpf_ma_sum_fx4[2]) | (add_fmt_01x_fx4 & fpf_ma_sum_fx4[1])) | (add_fmt_001_fx4 & fpf_ma_sum_fx4[0]))
    add_lsb_bit_sp_fx4 <= (((add_fmt_1xx_fx4 & fpf_ma_sum_fx4[32]) | (add_fmt_01x_fx4 & fpf_ma_sum_fx4[31])) | (add_fmt_001_fx4 & fpf_ma_sum_fx4[30]))
    add_g_bit_sp_fx4 <= (((add_fmt_1xx_fx4 & fpf_ma_sum_fx4[31]) | (add_fmt_01x_fx4 & fpf_ma_sum_fx4[30])) | (add_fmt_001_fx4 & fpf_ma_sum_fx4[29]))
    _align_x_bit_dp_fx4_229 = ((((byte_unsure_x_dp_fx4[1] | byte_unsure_x_dp_fx4[0]) | fpf_ma_sum_fx4[1]) | fpf_ma_sum_fx4[0]) | (~fpf_align_sticky_fx4_l))
    _align_x_bit_dp_fx4_230 = (((mass_align_sticky_fx4 | byte_unsure_x_dp_fx4[0]) | fpf_ma_sum_fx4[0]) | ((~fpf_align_sticky_fx4_l) & (~abze_fx4)))
    align_x_bit_dp_fx4 <= (((aln_fmt_1xx_fx4 & _align_x_bit_dp_fx4_229) | (aln_fmt_01x_fx4 & _align_x_bit_dp_fx4_230)) | (add_fmt_001_fx4 & (~fpf_align_sticky_fx4_l)))
    _align_x_bit_sp_fx4_231 = (((byte_unsure_x_sp_fx4[1] | byte_unsure_x_sp_fx4[0]) | fpf_ma_sum_fx4[30]) | fpf_ma_sum_fx4[29])
    _align_x_bit_sp_fx4_232 = (((mass_align_sticky_fx4 | byte_unsure_x_sp_fx4[0]) | fpf_ma_sum_fx4[29]) | ((~fpf_align_sticky_fx4_l) & (~abze_fx4)))
    _align_x_bit_sp_fx4_233 = ((aln_fmt_1xx_fx4 & (_align_x_bit_sp_fx4_231 | (~fpf_align_sticky_fx4_l))) | (aln_fmt_01x_fx4 & _align_x_bit_sp_fx4_232))
    align_x_bit_sp_fx4 <= (_align_x_bit_sp_fx4_233 | (add_fmt_001_fx4 & (~fpf_align_sticky_fx4_l)))
    convert_x_bit_sp_fx4 <= ((convert_fmt_1xx_fx4 & (fpf_ma_sum_fx4[30] | fic_convert_sticky_fx4)) | (convert_fmt_01x_fx4 & fic_convert_sticky_fx4))
    fxtod_x_bit_dp_fx4 <= ((fxtod_fmt_1xx_fx4 & (fpf_ma_sum_fx4[1] | fic_fxtod_sticky_fx4)) | (fxtod_fmt_01x_fx4 & fic_fxtod_sticky_fx4))
    add_x_bit_dp_fx4 <= (align_x_bit_dp_fx4 | fxtod_x_bit_dp_fx4)
    add_x_bit_sp_fx4 <= (align_x_bit_sp_fx4 | convert_x_bit_sp_fx4)
    fpint_nxc_i_fx4 <= ((((~maxint_result_fx4) & (dtype_fx4 == lit(3, width: 3))) & (itype_fx4 == lit(2, width: 3))) & fic_ftoi_nx_fx4)
    fpint_nxc_x_fx4 <= ((((~maxint_result_fx4) & (dtype_fx4 == lit(4, width: 3))) & (itype_fx4 == lit(2, width: 3))) & fic_ftox_nx_fx4)
    fpint_nxc_fx4 <= ((fpint_nxc_i_fx4 | fpint_nxc_x_fx4) | fpint_zero_fx4)
    _fdtos_den2nor_fx4_234 = (rm_directed_sp_fx4 & (bof22msb_fx4 & (reduce_or(fpf_ma_sum_fx4[31..30]) | fic_convert_sticky_fx4)))
    fdtos_den2nor_fx4 <= (fdtos_unf_predict_fx4 & ((rm_near_sp_fx4 & (bof22msb_fx4 & fpf_ma_sum_fx4[31])) | _fdtos_den2nor_fx4_234))
    fdiv_fdtos_den2nor_sp_fx4 <= (fdiv_den2nor_sp_fx4 | fdtos_den2nor_fx4)
    _w1_vld_fx4_235 = ((((itype_fx4[2..1] == lit(3, width: 2)) & div_default_res_fx4) & (~dec_flush_fx4)) & (~tlu_flush_fgu_fx4))
    w1_vld_fx4 <= (i_w1_vld_fx4 & ((~(itype_fx4[2..1] == lit(3, width: 2))) | _w1_vld_fx4_235).replicate(2))
    fpc_stfsr_en_fx3to5 <= ((fsr_store_fx3 | i_fsr_w1_vld_fx4[1]) | fpc_fsr_w1_vld_fx5[1])
    _dp_zero_mant_fx5_236 = (((dtype_fx5 == lit(1, width: 3)) & (fic_norm_eadj_fx5[5..4] == lit(3, width: 2))) & fic_norm_eadj_fx5[2])
    _dp_zero_mant_fx5_237 = (((_dp_zero_mant_fx5_236 & fic_norm_eadj_fx5[0]) & (~ma_sum_fx5_b10)) & (~nan_default_result_fx5))
    dp_zero_mant_fx5 <= (_dp_zero_mant_fx5_237 & (~inf_src_result_fx5))
    _sp_zero_mant_fx5_238 = (((dtype_fx5 == lit(0, width: 3)) & (fic_norm_eadj_fx5 > lit(24, width: 6))) & (~nan_default_result_fx5))
    sp_zero_mant_fx5 <= (_sp_zero_mant_fx5_238 & (~inf_src_result_fx5))
    zero_mant_fx5 <= ((zero_src_result_fx5 | dp_zero_mant_fx5) | sp_zero_mant_fx5)
    fpc_sign_fx5 <= (((~zero_mant_fx5) & sign_inter_fx5) | (zero_mant_fx5 & sign_zero_fx5))
    _ovf_detect_inf_fx5_239 = (((fadd_ovf_predict_fx5 & ma_cout_fx5) | (fmul_ovf_predict_fx5 & fgu_mul_result_fx5[54])) | fdtos_ovf_detect_fx5)
    _ovf_detect_inf_fx5_240 = (((rd_mode_fx5 == lit(0, width: 2)) | ((rd_mode_fx5 == lit(2, width: 2)) & (~sign_inter_fx5))) | ((rd_mode_fx5 == lit(3, width: 2)) & sign_inter_fx5))
    ovf_detect_inf_fx5 <= (((_ovf_detect_inf_fx5_239 | fmul_ovf_detect_fx5) | fdiv_ovf_detect_fx5) & _ovf_detect_inf_fx5_240)
    ovf_predict_inf_fx5 <= (((fadd_ovf_predict_fx5 | fdtos_ovf_predict_fx5) | fmul_ovf_predict_fx5) & _ovf_detect_inf_fx5_240)
    _ovf_detect_max_fx5_241 = (((rd_mode_fx5 == lit(1, width: 2)) | ((rd_mode_fx5 == lit(2, width: 2)) & sign_inter_fx5)) | ((rd_mode_fx5 == lit(3, width: 2)) & (~sign_inter_fx5)))
    ovf_detect_max_fx5 <= (((_ovf_detect_inf_fx5_239 | fmul_ovf_detect_fx5) | fdiv_ovf_detect_fx5) & _ovf_detect_max_fx5_241)
    ovf_predict_max_fx5 <= (((fadd_ovf_predict_fx5 | fdtos_ovf_predict_fx5) | fmul_ovf_predict_fx5) & _ovf_detect_max_fx5_241)
    _unf_detect_fx5_242 = ((((fdtos_unf_detect_fx5 | fmul_unf_detect_fx5) | fdiv_unf_detect_fx5) | fdtos_guf_detect_fx5) | fmul_guf_detect_fx5)
    unf_detect_fx5 <= (_unf_detect_fx5_242 | fdiv_guf_detect_fx5)
    unf_predict_fx5 <= ((fdtos_unf_predict_fx5 | (fmul_unf_predict_fx5 & (~fgu_mul_result_fx5[54]))) | fmul_den2nor_m2_predict_fx5)
    _unfin_early_fx5_243 = ((unfin_src_fx5 | ((fmul_unf_predict_fx5 & (~fgu_mul_result_fx5[54])) & (~fpc_rinc_sel_fx5))) | ((fmul_unf_detect_fx5 & (~fmul_guf_detect_fx5)) & (~fmul_den2nor_m2_predict_fx5)))
    _unfin_early_fx5_244 = (((fdtos_unf_predict_fx5 | fdtos_unf_detect_fx5) & (~fdtos_guf_detect_fx5)) & (~fdiv_fdtos_den2nor_sp_fx5))
    _unfin_early_fx5_245 = ((_unfin_early_fx5_243 | (fmul_den2nor_m2_predict_fx5 & (~fpc_rinc_sel_fx5))) | _unfin_early_fx5_244)
    _unfin_early_fx5_246 = (((fdiv_unf_detect_fx5 & (~fdiv_guf_detect_fx5)) & (~fdiv_fdtos_den2nor_sp_fx5)) & (~fdiv_den2nor_dp_fx5))
    _unfin_early_fx5_247 = (((~fpe_einty_adj_cout_fx5) & fadd_logical_sub_fx5) | ((fpe_einty_eq_eadj_fx5 & (~fpc_rinc_sel_fx5)) & fadd_logical_sub_fx5))
    unfin_early_fx5 <= ((_unfin_early_fx5_245 | _unfin_early_fx5_246) | ((~(dp_zero_mant_fx5 | sp_zero_mant_fx5)) & _unfin_early_fx5_247))
    _fpd_unfin_fx5_248 = (((div_eint_fx4[12] & fdc_dec_exp_early) & (~fdd_pte_cla_early_b63)) & (fdc_finish_fltd_early | fdc_finish_flts_early))
    fpd_unfin_fx5 <= (_fpd_unfin_fx5_248 & (~div_eint_fx4[15]))
    fdiv_den2nor_m0_fx5 <= (((div_eint_fx4[12] & fdc_dec_exp_early) & fdd_pte_cla_early_b63) & (fdc_finish_fltd_early | fdc_finish_flts_early))
    i_fpx_ofc_fx5 <= (ovf_detect_inf_fx5 | ovf_detect_max_fx5)
    _i_fpx_ufc_fx5_249 = ((~(dp_zero_mant_fx5 | sp_zero_mant_fx5)) & (eadj_unf_if_norcout_fx5 | ((~fpe_einty_adj_cout_fx5) & fadd_logical_sub_fx5)))
    i_fpx_ufc_fx5 <= ((unf_detect_fx5 | unf_predict_fx5) | _i_fpx_ufc_fx5_249)
    mul_fmt_1xx_fx5 <= ((fgu_mul_result_fx5[54] | fmul_unf_predict_fx5) & (itype_fx5 == lit(5, width: 3)))
    mul_fmt_01x_fx5 <= (((~fgu_mul_result_fx5[54]) & (~fmul_unf_predict_fx5)) & (itype_fx5 == lit(5, width: 3)))
    mul_fmt_m2_fx5 <= fmul_den2nor_m2_predict_fx5
    mul_lsb_bit_dp_fx5 <= (((mul_fmt_m2_fx5 & fgu_mul_result_fx5[3]) | (mul_fmt_1xx_fx5 & fgu_mul_result_fx5[2])) | (mul_fmt_01x_fx5 & fgu_mul_result_fx5[1]))
    mul_g_bit_dp_fx5 <= (((mul_fmt_m2_fx5 & fgu_mul_result_fx5[2]) | (mul_fmt_1xx_fx5 & fgu_mul_result_fx5[1])) | (mul_fmt_01x_fx5 & fgu_mul_result_fx5[0]))
    _mul_x_bit_dp_fx5_250 = ((mul_fmt_m2_fx5 & ((fgu_mul_result_fx5[1] | fgu_mul_result_fx5[0]) | fpy_sticky_dp_fx5)) | (mul_fmt_1xx_fx5 & (fgu_mul_result_fx5[0] | fpy_sticky_dp_fx5)))
    mul_x_bit_dp_fx5 <= (_mul_x_bit_dp_fx5_250 | (mul_fmt_01x_fx5 & fpy_sticky_dp_fx5))
    mul_lsb_bit_sp_fx5 <= (((mul_fmt_m2_fx5 & fgu_mul_result_fx5[32]) | (mul_fmt_1xx_fx5 & fgu_mul_result_fx5[31])) | (mul_fmt_01x_fx5 & fgu_mul_result_fx5[30]))
    mul_g_bit_sp_fx5 <= (((mul_fmt_m2_fx5 & fgu_mul_result_fx5[31]) | (mul_fmt_1xx_fx5 & fgu_mul_result_fx5[30])) | (mul_fmt_01x_fx5 & fgu_mul_result_fx5[29]))
    _mul_x_bit_sp_fx5_251 = ((mul_fmt_m2_fx5 & ((fgu_mul_result_fx5[30] | fgu_mul_result_fx5[29]) | fpy_sticky_sp_fx5)) | (mul_fmt_1xx_fx5 & (fgu_mul_result_fx5[29] | fpy_sticky_sp_fx5)))
    mul_x_bit_sp_fx5 <= (_mul_x_bit_sp_fx5_251 | (mul_fmt_01x_fx5 & fpy_sticky_sp_fx5))
    _mul_rinc_dp_fx5_252 = (((rm_near_dp_fx5 & mul_g_bit_dp_fx5) & mul_lsb_bit_dp_fx5) | ((rm_near_dp_fx5 & mul_g_bit_dp_fx5) & mul_x_bit_dp_fx5))
    mul_rinc_dp_fx5 <= ((_mul_rinc_dp_fx5_252 | (rm_directed_dp_fx5 & mul_g_bit_dp_fx5)) | (rm_directed_dp_fx5 & mul_x_bit_dp_fx5))
    _mul_rinc_sp_fx5_253 = (((rm_near_sp_fx5 & mul_g_bit_sp_fx5) & mul_lsb_bit_sp_fx5) | ((rm_near_sp_fx5 & mul_g_bit_sp_fx5) & mul_x_bit_sp_fx5))
    mul_rinc_sp_fx5 <= ((_mul_rinc_sp_fx5_253 | (rm_directed_sp_fx5 & mul_g_bit_sp_fx5)) | (rm_directed_sp_fx5 & mul_x_bit_sp_fx5))
    mul_rinc_sel_fx5 <= (mul_rinc_dp_fx5 | mul_rinc_sp_fx5)
    _add_rinc_dp_fx5_254 = (((rm_near_dp_fx5 & add_g_bit_dp_fx5) & add_lsb_bit_dp_fx5) | ((rm_near_dp_fx5 & add_g_bit_dp_fx5) & add_x_bit_dp_fx5))
    add_rinc_dp_fx5 <= ((_add_rinc_dp_fx5_254 | (rm_directed_dp_fx5 & add_g_bit_dp_fx5)) | (rm_directed_dp_fx5 & add_x_bit_dp_fx5))
    _add_rinc_sp_fx5_255 = (((rm_near_sp_fx5 & add_g_bit_sp_fx5) & add_lsb_bit_sp_fx5) | ((rm_near_sp_fx5 & add_g_bit_sp_fx5) & add_x_bit_sp_fx5))
    add_rinc_sp_fx5 <= ((_add_rinc_sp_fx5_255 | (rm_directed_sp_fx5 & add_g_bit_sp_fx5)) | (rm_directed_sp_fx5 & add_x_bit_sp_fx5))
    add_rinc_sel_fx5 <= (add_rinc_dp_fx5 | add_rinc_sp_fx5)
    fpc_rinc_sel_fx5 <= (add_rinc_sel_fx5 | mul_rinc_sel_fx5)
    fpc_q_rinc_sel_fx5 <= (mul_rinc_sel_fx5 | (add_rinc_sel_fx5 & (~ma_fmt_sel_fx5_b0)))
    ovf_if_rcout_fx5 <= (fpc_rinc_sel_fx5 & ((fadd_ovf_predict_fx5 | fdtos_ovf_predict_fx5) | fmul_ovf_predict_fx5))
    fmul_unf_if_nocorl_fx5 <= ((fmul_unf_predict_fx5 & (~fgu_mul_result_fx5[54])) | fmul_den2nor_m2_predict_fx5)
    fmul_unf_if_nocorl_sp_fx5 <= ((fmul_unf_if_nocorl_fx5 & (~dtype_fx5[0])) & fpc_rinc_sel_fx5)
    fmul_unf_if_nocorl_dp_fx5 <= ((fmul_unf_if_nocorl_fx5 & dtype_fx5[0]) & fpc_rinc_sel_fx5)
    eadj_unf_if_norcout_fx5 <= (fpe_einty_eq_eadj_fx5 & fadd_logical_sub_fx5)
    _i_fpx_nxc_fx5_256 = ((dtype_fx5 == lit(0, width: 3)) & (((add_g_bit_sp_fx5 | add_x_bit_sp_fx5) | mul_g_bit_sp_fx5) | mul_x_bit_sp_fx5))
    _i_fpx_nxc_fx5_257 = ((dtype_fx5 == lit(1, width: 3)) & (((add_g_bit_dp_fx5 | add_x_bit_dp_fx5) | mul_g_bit_dp_fx5) | mul_x_bit_dp_fx5))
    _i_fpx_nxc_fx5_258 = ((((_i_fpx_nxc_fx5_256 | _i_fpx_nxc_fx5_257) | fdtos_guf_detect_fx5) | fmul_guf_detect_fx5) | fdiv_guf_detect_fx5)
    i_fpx_nxc_fx5 <= ((fpx_nx_vld_fx5 & (~(aboe_fx5 & (~(itype_fx5 == lit(3, width: 3)))))) & ((_i_fpx_nxc_fx5_258 | unfin_src_fx5) | fpint_nxc_fx5))
    _fgu_exu_icc_fx5_259 = (div_finish_int_fb.replicate(4) & cat(fdd_result[0], idiv_iccz_fx5, idiv_iccv_fx5, lit(0, width: 1)))
    _fgu_exu_icc_fx5_260 = (((~div_finish_int_fb) & int_res_sel_fx5_b2).replicate(4) & cat(mulscc_iccn_fx5, mulscc_iccz_fx5, mulscc_iccv_fx5, mulscc_iccc_fx5))
    _fgu_exu_icc_fx5_261 = (((~div_finish_int_fb) & (~int_res_sel_fx5_b2)).replicate(4) & cat(fgu_mul_result_fx5[22], fpy_xicc_z_fx5[0], lit(0, width: 1), lit(0, width: 1)))
    fgu_exu_icc_fx5 <= ((_fgu_exu_icc_fx5_259 | _fgu_exu_icc_fx5_260) | _fgu_exu_icc_fx5_261)
    _fgu_exu_xcc_fx5_262 = (((~div_finish_int_fb) & int_res_sel_fx5_b2).replicate(2) & cat(lit(0, width: 1), mulscc_xccz_fx5))
    _fgu_exu_xcc_fx5_263 = (((~div_finish_int_fb) & (~int_res_sel_fx5_b2)).replicate(2) & cat(fgu_mul_result_fx5[54], fpy_xicc_z_fx5[1]))
    fgu_exu_xcc_fx5 <= (((div_finish_int_fb.replicate(2) & cat(fdd_result[32], idiv_xccz_fx5)) | _fgu_exu_xcc_fx5_262) | _fgu_exu_xcc_fx5_263)
    fpc_den2nor_sp_fb <= (fdiv_fdtos_den2nor_sp_fb | ((fpf_rcout_fb | implied_bit_fb) & fmul_unf_if_nocorl_sp_fb))
    fpc_den2nor_dp_fb <= (fdiv_den2nor_dp_fb | ((fpf_rcout_fb | implied_bit_fb) & fmul_unf_if_nocorl_dp_fb))
    _fpc_fpx_unfin_fb_264 = ((unfin_early_fb | (((~fpf_rcout_fb) & (~implied_bit_fb)) & fmul_unf_if_nocorl_fb)) | (((~fpf_rcout_fb) & eadj_unf_if_norcout_fb) & (~(dp_zero_mant_fb | sp_zero_mant_fb))))
    fpc_fpx_unfin_fb <= (((((~ecc_trap_fb) & dec_valid_noflush_fb) & fpx_unfin_vld_fb) & (~ns_mode_fb)) & _fpc_fpx_unfin_fb_264)
    fpd_fsr_ofm_fb <= div_eint_fx4[18]
    fpd_fsr_ufm_fb <= div_eint_fx4[17]
    fpd_fsr_nxm_fb <= div_eint_fx4[16]
    fpx_ofc_fb <= (((~((~fsr_tem_fb[3]) & fsr_tem_fb[0])) & fpx_of_vld_fb) & (i_fpx_ofc_fb | (fpf_rcout_fb & ovf_if_rcout_fb)))
    fpx_ufc_fb <= ((((~((~fsr_tem_fb[2]) & fsr_tem_fb[0])) & fpx_uf_vld_fb) & (~fpc_fpx_unfin_fb)) & i_fpx_ufc_fb)
    _fpx_nxc_fb_265 = (((~fpc_fpx_unfin_fb) & i_fpx_nxc_fb) | (fpx_of_vld_fb & (i_fpx_ofc_fb | (fpf_rcout_fb & ovf_if_rcout_fb))))
    fpx_nxc_fb <= ((~((fpx_ofc_fb & fsr_tem_fb[3]) | (fpx_ufc_fb & fsr_tem_fb[2]))) & (_fpx_nxc_fb_265 | ((fpx_uf_vld_fb & (~fpc_fpx_unfin_fb)) & i_fpx_ufc_fb)))
    _fpd_ofc_fb_266 = ((reduce_or(div_eint_fx4[14..13]) & (~div_dec_exp_fb)) & (div_finish_fltd_fb | div_finish_flts_fb))
    fpd_ofc_fb <= ((~((~fpd_fsr_ofm_fb) & fpd_fsr_nxm_fb)) & _fpd_ofc_fb_266)
    fpd_ufc_fb <= (((~((~fpd_fsr_ufm_fb) & fpd_fsr_nxm_fb)) & (~fpc_fpd_unfin_fb)) & ((div_eint_fx4[12] & div_dec_exp_fb) & (div_finish_fltd_fb | div_finish_flts_fb)))
    _fpd_nxc_fb_267 = (((fdc_flt_inexact & (div_finish_fltd_fb | div_finish_flts_fb)) | _fpd_ofc_fb_266) | ((div_eint_fx4[12] & div_dec_exp_fb) & (div_finish_fltd_fb | div_finish_flts_fb)))
    fpd_nxc_fb <= (((~((fpd_ofc_fb & fpd_fsr_ofm_fb) | (fpd_ufc_fb & fpd_fsr_ufm_fb))) & (~fpc_fpd_unfin_fb)) & _fpd_nxc_fb_267)
    _fpx_ieee_trap_fb_268 = ((((fsr_tem_fb[4] & fpx_nvc_fb) | (fsr_tem_fb[3] & fpx_ofc_fb)) | (fsr_tem_fb[2] & fpx_ufc_fb)) | (fsr_tem_fb[1] & fpx_dzc_fb))
    fpx_ieee_trap_fb <= (((~ecc_trap_fb) & dec_valid_noflush_fb) & (_fpx_ieee_trap_fb_268 | (fsr_tem_fb[0] & fpx_nxc_fb)))
    fpc_fpd_ieee_trap_fb <= (((fpd_fsr_ofm_fb & fpd_ofc_fb) | (fpd_fsr_ufm_fb & fpd_ufc_fb)) | (fpd_fsr_nxm_fb & fpd_nxc_fb))
    fpx_ftt_fb <= ((fpx_ieee_trap_fb.replicate(2) & lit(1, width: 2)) | (fpc_fpx_unfin_fb.replicate(2) & lit(2, width: 2)))
    fpd_ftt_fb <= ((fpc_fpd_ieee_trap_fb.replicate(2) & lit(1, width: 2)) | (fpc_fpd_unfin_fb.replicate(2) & lit(2, width: 2)))
    fpx_aexc_fb <= cat(
      ((~fsr_tem_fb[4]) & fpx_nvc_fb), ((~fsr_tem_fb[3]) & fpx_ofc_fb),
      ((~fsr_tem_fb[2]) & fpx_ufc_fb), ((~fsr_tem_fb[1]) & fpx_dzc_fb),
      ((~fsr_tem_fb[0]) & fpx_nxc_fb)
    )
    fpd_aexc_fb <= cat(
      lit(0, width: 1), ((~fpd_fsr_ofm_fb) & fpd_ofc_fb), ((~fpd_fsr_ufm_fb) & fpd_ufc_fb),
      lit(0, width: 1), ((~fpd_fsr_nxm_fb) & fpd_nxc_fb)
    )
    fsr_w1_result_fb <= cat(
      (fpx_ftt_fb & (~fsr_store_fb).replicate(2)), fpx_aexc_fb, fpx_nvc_fb, fpx_ofc_fb, fpx_ufc_fb,
      fpx_dzc_fb, fpx_nxc_fb
    )
    fsr_w2_result_fb <= cat(
      fpd_ftt_fb, fpd_aexc_fb, lit(0, width: 1), fpd_ofc_fb, fpd_ufc_fb, lit(0, width: 1), fpd_nxc_fb
    )
    fpc_w1_vld_fb <= ((((~mbist_run_1f) & (~fpx_ieee_trap_fb)) & (~fpc_fpx_unfin_fb)).replicate(2) & i_w1_vld_fb)
    fpc_w1_ul_vld_fb <= reduce_or(fpc_w1_vld_fb)
    spares_scanin <= scan_in
    e_00_scanin <= spares_scanout
    fx1_00_scanin <= e_00_scanout
    fx1_01_scanin <= fx1_00_scanout
    fx2_00_scanin <= fx1_01_scanout
    fx2_01_scanin <= fx2_00_scanout
    fx2_02_scanin <= fx2_01_scanout
    fx2_03_scanin <= fx2_02_scanout
    fx2_04_scanin <= fx2_03_scanout
    fx2_05_scanin <= fx2_04_scanout
    fx2_06_scanin <= fx2_05_scanout
    fx2_07_scanin <= fx2_06_scanout
    fx2_08_scanin <= fx2_07_scanout
    fx3_00_scanin <= fx2_08_scanout
    fx3_01_scanin <= fx3_00_scanout
    fx3_02_scanin <= fx3_01_scanout
    fx3_03_scanin <= fx3_02_scanout
    fx3_04_scanin <= fx3_03_scanout
    fx3_05_scanin <= fx3_04_scanout
    fx3_06_scanin <= fx3_05_scanout
    fx3_07_scanin <= fx3_06_scanout
    fx3_08_scanin <= fx3_07_scanout
    fx3_09_scanin <= fx3_08_scanout
    fx3_10_scanin <= fx3_09_scanout
    fx4_00_scanin <= fx3_10_scanout
    fx4_01_scanin <= fx4_00_scanout
    fx4_02_scanin <= fx4_01_scanout
    fx4_03_scanin <= fx4_02_scanout
    fx4_04_scanin <= fx4_03_scanout
    fx4_05_scanin <= fx4_04_scanout
    fx4_06_scanin <= fx4_05_scanout
    fx4_08_scanin <= fx4_06_scanout
    fx4_09_scanin <= fx4_08_scanout
    fx4_10_scanin <= fx4_09_scanout
    fx4_11_scanin <= fx4_10_scanout
    fx5_00_scanin <= fx4_11_scanout
    fx5_01_scanin <= fx5_00_scanout
    fx5_02_scanin <= fx5_01_scanout
    fx5_04_scanin <= fx5_02_scanout
    fx5_05_scanin <= fx5_04_scanout
    fx5_06_scanin <= fx5_05_scanout
    fx5_07_scanin <= fx5_06_scanout
    fx5_08_scanin <= fx5_07_scanout
    fx5_09_scanin <= fx5_08_scanout
    fb_00_scanin <= fx5_09_scanout
    fb_01_scanin <= fb_00_scanout
    fb_03_scanin <= fb_01_scanout
    fb_04_scanin <= fb_03_scanout
    fb_05_scanin <= fb_04_scanout
    fw_00_scanin <= fb_05_scanout
    scan_out <= fw_00_scanout
    fx4_07_wmr_scanin <= wmr_scan_in
    wmr_scan_out <= fx4_07_wmr_scanout
    e_00_din <= cat(dec_frf_r1_odd32b_d, dec_frf_r2_odd32b_d, dec_frf_store_d)
    frf_store_e <= e_00_dout[0]
    r2_odd32b_e <= e_00_dout[1]
    r1_odd32b_e <= e_00_dout[2]
    i_fst_valid_fx1 <= fx1_00_dout
    fx1_01_din <= cat(r1_odd32b_e, r2_odd32b_e, fac_tid_e, frf_store_e, fac_exu_src_e, mbi_run)
    mbist_run_1f <= fx1_01_dout[0]
    exu_src_fx1 <= fx1_01_dout[1]
    frf_store_fx1 <= fx1_01_dout[2]
    tid_fx1 <= fx1_01_dout[5..3]
    r2_odd32b_fx1 <= fx1_01_dout[6]
    r1_odd32b_fx1 <= fx1_01_dout[7]
    fx2_00_din <= cat(
      fac_fpx_itype_fx1, fac_fpx_dtype_fx1, fac_fpx_stype_fx1, fac_fpx_sign_instr_fx1, idiv0_trap_fx1,
      dec_flush_f1, fac_dec_valid_fx1, dec_fgu_fmov_vld_m, fac_div_valid_fx1, fac_divq_valid_fx1,
      fpe_aux_rs2_fmt_fx1_b0, eintx_sel_fx1, eadjx_sel_fx1, fac_fpx_nv_vld_fx1, fac_fpx_of_vld_fx1,
      fac_fpx_uf_vld_fx1, fac_fpx_dz_vld_fx1, fac_fpx_nx_vld_fx1, fac_fpx_unfin_vld_fx1,
      fac_fcmpe_fx1, fp_source_fx1, fp_dual_source_fx1, rs1_sign_fx1, rs2_sign_fx1,
      fadd_logical_sub_fx1, logical_sub_fx1, fadd_logical_add_fx1, fpf_hi_aof_fx1, fpf_lo_aof_fx1,
      aux_eint_eminm1_fx1, aux_eint_eminm2_fx1, aux_enable_unf_fx1, rd_mode_fx1, ns_mode_fx1,
      fst_valid_fx1, fad_gsr_imirnd_fx1, fac_fgx_pdist_fx1, exu_src_fx1
    )
    exu_src_fx2 <= fx2_00_dout[0]
    fgx_pdist_fx2 <= fx2_00_dout[1]
    gsr_imirnd_fx2 <= fx2_00_dout[4..2]
    fst_valid_fx2 <= fx2_00_dout[5]
    ns_mode_fx2 <= fx2_00_dout[6]
    rd_mode_fx2 <= fx2_00_dout[8..7]
    aux_enable_unf_fx2 <= fx2_00_dout[9]
    aux_eint_eminm2_fx2 <= fx2_00_dout[10]
    aux_eint_eminm1_fx2 <= fx2_00_dout[11]
    lo_aof_fx2 <= fx2_00_dout[12]
    hi_aof_fx2 <= fx2_00_dout[13]
    fadd_logical_add_fx2 <= fx2_00_dout[14]
    logical_sub_fx2 <= fx2_00_dout[15]
    fadd_logical_sub_fx2 <= fx2_00_dout[16]
    rs2_sign_fx2 <= fx2_00_dout[17]
    rs1_sign_fx2 <= fx2_00_dout[18]
    fp_dual_source_fx2 <= fx2_00_dout[19]
    fp_source_fx2 <= fx2_00_dout[20]
    fcmpe_fx2 <= fx2_00_dout[21]
    fpx_unfin_vld_fx2 <= fx2_00_dout[22]
    fpx_nx_vld_fx2 <= fx2_00_dout[23]
    fpx_dz_vld_fx2 <= fx2_00_dout[24]
    fpx_uf_vld_fx2 <= fx2_00_dout[25]
    fpx_of_vld_fx2 <= fx2_00_dout[26]
    fpx_nv_vld_fx2 <= fx2_00_dout[27]
    fpc_eadjx_sel_fx2 <= fx2_00_dout[30..28]
    fpc_eintx_sel_fx2 <= fx2_00_dout[34..31]
    aux_rs2_fmt_fx2 <= fx2_00_dout[35]
    divq_valid_fx2 <= fx2_00_dout[36]
    div_valid_fx2 <= fx2_00_dout[37]
    fmov_vld_fx2 <= fx2_00_dout[38]
    dec_valid_fx2 <= fx2_00_dout[39]
    dec_flush_fx2 <= fx2_00_dout[40]
    i_idiv0_trap_fx2 <= fx2_00_dout[41]
    sign_instr_fx2 <= fx2_00_dout[42]
    stype_fx2 <= fx2_00_dout[44..43]
    dtype_fx2 <= fx2_00_dout[47..45]
    itype_fx2 <= fx2_00_dout[50..48]
    fx2_01_din <= cat(fac_fpx_mulscc_fx1, fad_rs1_fx1[18], fpe_rs2_fmt_fx1, fac_fpx_saverestore_fx1)
    saverestore_fx2 <= fx2_01_dout[0]
    rs2_exp_fx2 <= fx2_01_dout[11..1]
    mulscc_y_src_fx2_b0 <= fx2_01_dout[12]
    mulscc_fx2 <= fx2_01_dout[13]
    fx2_02_din <= cat(fac_w1_vld_fx1, fac_w1_odd32b_fx1, fpe_aux_eint_fx1[10..0], tid_fx1)
    tid_fx2 <= fx2_02_dout[2..0]
    aux_eint_fx2 <= fx2_02_dout[13..3]
    w1_odd32b_fx2 <= fx2_02_dout[14]
    i_w1_vld_fx2 <= fx2_02_dout[16..15]
    fx2_03_din <= cat(fad_rs1_fx1[48], fad_rs1_fx1[32], fad_rs1_fx1[16], fad_rs1_fx1[0])
    rs1_fx2_b15 <= fx2_03_dout[0]
    rs1_fx2_b31 <= fx2_03_dout[1]
    rs1_fx2_b47 <= fx2_03_dout[2]
    rs1_fx2_b63 <= fx2_03_dout[3]
    fx2_04_din <= cat(fad_rs2_fx1[48], fad_rs2_fx1[32], fad_rs2_fx1[16], fad_rs2_fx1[0])
    rs2_fx2_b15 <= fx2_04_dout[0]
    rs2_fx2_b31 <= fx2_04_dout[1]
    rs2_fx2_b47 <= fx2_04_dout[2]
    rs2_fx2_b63 <= fx2_04_dout[3]
    fx2_05_din <= cat(fpf_azf_fx1, fpf_bzf_fx1, fpf_aoe_fx1, fpf_boe_fx1, fpf_aze_fx1, fpf_bze_fx1)
    bze_fx2 <= fx2_05_dout[0]
    aze_fx2 <= fx2_05_dout[1]
    boe_fx2 <= fx2_05_dout[2]
    aoe_fx2 <= fx2_05_dout[3]
    bzf_fx2 <= fx2_05_dout[4]
    azf_fx2 <= fx2_05_dout[5]
    fx2_06_din <= cat(fad_fsr_tem_fx1, fad_rs1_fmt_fx1_b62, fad_rs2_fmt_fx1_b62)
    rs2_fmt_fx2 <= fx2_06_dout[0]
    rs1_fmt_fx2 <= fx2_06_dout[1]
    fsr_tem_fx2 <= fx2_06_dout[6..2]
    fx2_07_din <= cat(
      fadd_ovf_predict_fx1, fdtos_ovf_predict_fx1, fdtos_ovf_detect_fx1, fmul_ovf_predict_fx1,
      fmul_ovf_detect_fx1, fdiv_ovf_predict_fx1, fdiv_ovf_detect_fx1, fdtos_unf_predict_fx1,
      fdtos_unf_detect_fx1, fmul_unf_predict_fx1, fmul_unf_detect_fx1, fdiv_unf_predict_fx1,
      fdiv_unf_detect_fx1, fdtos_guf_detect_fx1, fmul_guf_detect_fx1, fdiv_guf_detect_fx1,
      i_predict_fx1, fmul_denorm_detect_fx1, q_fmul_unf_predict_fx1, fadd_fcvt_denorm_detect_fx1
    )
    fadd_fcvt_denorm_detect_fx2 <= fx2_07_dout[0]
    q_fmul_unf_predict_fx2 <= fx2_07_dout[1]
    fmul_denorm_detect_fx2 <= fx2_07_dout[2]
    i_predict_fx2 <= fx2_07_dout[3]
    fdiv_guf_detect_fx2 <= fx2_07_dout[4]
    fmul_guf_detect_fx2 <= fx2_07_dout[5]
    fdtos_guf_detect_fx2 <= fx2_07_dout[6]
    fdiv_unf_detect_fx2 <= fx2_07_dout[7]
    fdiv_unf_predict_fx2 <= fx2_07_dout[8]
    fmul_unf_detect_fx2 <= fx2_07_dout[9]
    fmul_unf_predict_fx2 <= fx2_07_dout[10]
    fdtos_unf_detect_fx2 <= fx2_07_dout[11]
    fdtos_unf_predict_fx2 <= fx2_07_dout[12]
    fdiv_ovf_detect_fx2 <= fx2_07_dout[13]
    fdiv_ovf_predict_fx2 <= fx2_07_dout[14]
    fmul_ovf_detect_fx2 <= fx2_07_dout[15]
    fmul_ovf_predict_fx2 <= fx2_07_dout[16]
    fdtos_ovf_detect_fx2 <= fx2_07_dout[17]
    fdtos_ovf_predict_fx2 <= fx2_07_dout[18]
    fadd_ovf_predict_fx2 <= fx2_07_dout[19]
    fx2_08_din <= cat(in_rngl_cdbus[27..25], in_rngl_cdbus[7..0], exu_fgu_flush_m, exu_fgu_gsr_m)
    gsr_align_fx2 <= fx2_08_dout[2..0]
    exu_flush_fx2 <= fx2_08_dout[3]
    fx3_00_din <= cat(w1_vld_fx2, itype_fx2, dtype_fx2, stype_fx2, tid_fx2)
    tid_fx3 <= fx3_00_dout[2..0]
    stype_fx3 <= fx3_00_dout[4..3]
    dtype_fx3 <= fx3_00_dout[7..5]
    itype_fx3 <= fx3_00_dout[10..8]
    i_w1_vld_fx3 <= fx3_00_dout[12..11]
    fx3_01_din <= cat(vis_cmp_result_fx2, int_res_sel_fx2, fpd_eint_fx2)
    fpd_eint_fx3 <= fx3_01_dout[10..0]
    int_res_sel_fx3 <= fx3_01_dout[15..11]
    vis_cmp_result_fx3 <= fx3_01_dout[19..16]
    fx3_02_din <= cat(rs1_fx2_b31, rs2_fx2_b31, rs2_exp_fx2)
    rs2_exp_fx3 <= fx3_02_dout[10..0]
    rs2_fx3_b31 <= fx3_02_dout[11]
    rs1_fx3_b31 <= fx3_02_dout[12]
    fx3_03_din <= cat(bzf_fx2, bze_fx2, a_nan_fx2, b_nan_fx2)
    b_nan_fx3 <= fx3_03_dout[0]
    a_nan_fx3 <= fx3_03_dout[1]
    bze_fx3 <= fx3_03_dout[2]
    bzf_fx3 <= fx3_03_dout[3]
    fsr_tem_fx3 <= fx3_04_dout
    fx3_05_din <= cat(
      inf_src_result_fx2, zero_src_result_fx2, inf_maxint_result_fx2, nan_maxint_result_fx2,
      nan_default_result_fx2, qthenan_fx2, fic_bzf31msb_fx2, fmul_den2nor_m2_predict_fx2,
      fdiv_den2nor_sp_fx2, fdiv_den2nor_dp_fx2
    )
    fdiv_den2nor_dp_fx3 <= fx3_05_dout[0]
    fdiv_den2nor_sp_fx3 <= fx3_05_dout[1]
    fmul_den2nor_m2_predict_fx3 <= fx3_05_dout[2]
    bzf31msb_fx3 <= fx3_05_dout[3]
    qthenan_fx3 <= fx3_05_dout[4]
    nan_default_result_fx3 <= fx3_05_dout[5]
    nan_maxint_result_fx3 <= fx3_05_dout[6]
    inf_maxint_result_fx3 <= fx3_05_dout[7]
    zero_src_result_fx3 <= fx3_05_dout[8]
    inf_src_result_fx3 <= fx3_05_dout[9]
    fx3_06_din <= cat(
      idiv0_trap_fx2, dec_flush_f2, sign_inter_fx2, div_valid_fx2, divq_valid_fx2, logical_sub_fx2,
      fsr_w1_vld_fx2, w1_odd32b_fx2, mass_align_sticky_fx2, fadd_logical_sub_fx2, fac_fsr_store_fx2,
      fgx_siam_fx2, gsr_w_vld_fx2[1], fac_gsr_asr_tid_fx2, rd_mode_fx2, rm_near_sp_fx2,
      rm_near_dp_fx2, rm_directed_sp_fx2, rm_directed_dp_fx2, aboe_fx2, abze_fx2, sp_source_fx2,
      fpc_div_default_res_fx2, fgx_pdist_fx2
    )
    fgx_pdist_fx3 <= fx3_06_dout[0]
    div_default_res_fx3 <= fx3_06_dout[1]
    fpc_sp_source_fx3 <= fx3_06_dout[2]
    abze_fx3 <= fx3_06_dout[3]
    aboe_fx3 <= fx3_06_dout[4]
    rm_directed_dp_fx3 <= fx3_06_dout[5]
    rm_directed_sp_fx3 <= fx3_06_dout[6]
    rm_near_dp_fx3 <= fx3_06_dout[7]
    rm_near_sp_fx3 <= fx3_06_dout[8]
    fpc_rd_mode_fx3 <= fx3_06_dout[10..9]
    gsr_asr_tid_fx3 <= fx3_06_dout[13..11]
    i_gsr_w_vld_fx3 <= fx3_06_dout[14]
    i_fgx_siam_fx3 <= fx3_06_dout[15]
    fsr_store_fx3 <= fx3_06_dout[16]
    fadd_logical_sub_fx3 <= fx3_06_dout[17]
    mass_align_sticky_fx3 <= fx3_06_dout[18]
    w1_odd32b_fx3 <= fx3_06_dout[19]
    i_fsr_w1_vld_fx3 <= fx3_06_dout[21..20]
    logical_sub_fx3 <= fx3_06_dout[22]
    divq_valid_fx3 <= fx3_06_dout[23]
    div_valid_fx3 <= fx3_06_dout[24]
    sign_inter_fx3 <= fx3_06_dout[25]
    dec_flush_fx3 <= fx3_06_dout[26]
    i_idiv0_trap_fx3 <= fx3_06_dout[27]
    fx3_07_din <= cat(
      fadd_ovf_predict_fx2, fdtos_ovf_predict_fx2, fdtos_ovf_detect_fx2, fmul_ovf_predict_fx2,
      fmul_ovf_detect_fx2, fdiv_ovf_predict_fx2, fdiv_ovf_detect_fx2, fdtos_unf_predict_fx2,
      fdtos_unf_detect_fx2, fmul_unf_predict_fx2, fmul_unf_detect_fx2, fdiv_unf_predict_fx2,
      fdiv_unf_detect_fx2, fic_bof22msb_fx2, fdtos_guf_detect_fx2, fmul_guf_detect_fx2,
      fdiv_guf_detect_fx2, unfin_src_fx2
    )
    unfin_src_fx3 <= fx3_07_dout[0]
    fdiv_guf_detect_fx3 <= fx3_07_dout[1]
    fmul_guf_detect_fx3 <= fx3_07_dout[2]
    fdtos_guf_detect_fx3 <= fx3_07_dout[3]
    bof22msb_fx3 <= fx3_07_dout[4]
    fdiv_unf_detect_fx3 <= fx3_07_dout[5]
    fdiv_unf_predict_fx3 <= fx3_07_dout[6]
    fmul_unf_detect_fx3 <= fx3_07_dout[7]
    fmul_unf_predict_fx3 <= fx3_07_dout[8]
    fdtos_unf_detect_fx3 <= fx3_07_dout[9]
    fdtos_unf_predict_fx3 <= fx3_07_dout[10]
    fdiv_ovf_detect_fx3 <= fx3_07_dout[11]
    fdiv_ovf_predict_fx3 <= fx3_07_dout[12]
    fmul_ovf_detect_fx3 <= fx3_07_dout[13]
    fmul_ovf_predict_fx3 <= fx3_07_dout[14]
    fdtos_ovf_detect_fx3 <= fx3_07_dout[15]
    fdtos_ovf_predict_fx3 <= fx3_07_dout[16]
    fadd_ovf_predict_fx3 <= fx3_07_dout[17]
    fx3_08_din <= cat(
      gsr0_mask_sel_fx2, gsr1_mask_sel_fx2, gsr2_mask_sel_fx2, gsr3_mask_sel_fx2, gsr4_mask_sel_fx2,
      gsr5_mask_sel_fx2, gsr6_mask_sel_fx2, gsr7_mask_sel_fx2
    )
    gsr7_mask_sel_fx3 <= fx3_08_dout[1..0]
    gsr6_mask_sel_fx3 <= fx3_08_dout[3..2]
    gsr5_mask_sel_fx3 <= fx3_08_dout[5..4]
    gsr4_mask_sel_fx3 <= fx3_08_dout[7..6]
    gsr3_mask_sel_fx3 <= fx3_08_dout[9..8]
    gsr2_mask_sel_fx3 <= fx3_08_dout[11..10]
    gsr1_mask_sel_fx3 <= fx3_08_dout[13..12]
    gsr0_mask_sel_fx3 <= fx3_08_dout[15..14]
    fx3_09_din <= cat(in_rngl_cdbus_1f_27_25, in_rngl_cdbus_1f_7_0, gsr_align_fx2, gsr_imirnd_fx2)
    gsr_imirnd_fx3 <= fx3_09_dout[2..0]
    gsr_align_fx3 <= fx3_09_dout[5..3]
    in_rngl_cdbus_2f <= fx3_09_dout[13..6]
    in_rngl_cdbus_2f_b27_25 <= fx3_09_dout[16..14]
    fx3_10_din <= cat(
      fpx_unfin_vld_fx2, ns_mode_fx2, fpx_of_vld_fx2, fpx_uf_vld_fx2, fpx_nx_vld_fx2, ecc_trap_fx2,
      fpx_dzc_fx2, i_fxp_nvc_fx2
    )
    i_fxp_nvc_fx3 <= fx3_10_dout[0]
    fpx_dzc_fx3 <= fx3_10_dout[1]
    ecc_trap_fx3 <= fx3_10_dout[2]
    fpx_nx_vld_fx3 <= fx3_10_dout[3]
    fpx_uf_vld_fx3 <= fx3_10_dout[4]
    fpx_of_vld_fx3 <= fx3_10_dout[5]
    ns_mode_fx3 <= fx3_10_dout[6]
    fpx_unfin_vld_fx3 <= fx3_10_dout[7]
    fx4_00_din <= cat(rs1_fx3_b31, rs2_fx3_b31, fpc_rd_mode_fx3)
    rd_mode_fx4 <= fx4_00_dout[1..0]
    rs2_fx4_b31 <= fx4_00_dout[2]
    rs1_fx4_b31 <= fx4_00_dout[3]
    fx4_01_din <= cat(
      w1_vld_fx3, fgu_cmp_fcc_fx3, fgu_cmp_fcc_vld_fx3, idiv0_trap_fx3, sign_inter_fx3,
      lzd_override_fx3, logical_sub_fx3, fpint_zero_fx3, fsr_w1_vld_fx3, a_nan_fx3, b_nan_fx3,
      fpf_byte_unsure_x_dp_fx3, fpf_byte_unsure_x_sp_fx3, w1_odd32b_fx3, mass_align_sticky_fx3,
      fadd_logical_sub_fx3, fsr_store_fx3, fmul_den2nor_m2_predict_fx3, fdiv_den2nor_sp_fx3,
      fdiv_den2nor_dp_fx3, rm_near_sp_fx3, rm_near_dp_fx3, rm_directed_sp_fx3, rm_directed_dp_fx3,
      aboe_fx3, abze_fx3, div_default_res_fx3, dec_flush_fx3, fac_tlu_flush_fx3
    )
    tlu_flush_fgu_fx4 <= fx4_01_dout[0]
    dec_flush_fx4 <= fx4_01_dout[1]
    div_default_res_fx4 <= fx4_01_dout[2]
    abze_fx4 <= fx4_01_dout[3]
    aboe_fx4 <= fx4_01_dout[4]
    rm_directed_dp_fx4 <= fx4_01_dout[5]
    rm_directed_sp_fx4 <= fx4_01_dout[6]
    rm_near_dp_fx4 <= fx4_01_dout[7]
    rm_near_sp_fx4 <= fx4_01_dout[8]
    fdiv_den2nor_dp_fx4 <= fx4_01_dout[9]
    fdiv_den2nor_sp_fx4 <= fx4_01_dout[10]
    fmul_den2nor_m2_predict_fx4 <= fx4_01_dout[11]
    fsr_store_fx4 <= fx4_01_dout[12]
    fadd_logical_sub_fx4 <= fx4_01_dout[13]
    mass_align_sticky_fx4 <= fx4_01_dout[14]
    w1_odd32b_fx4 <= fx4_01_dout[15]
    byte_unsure_x_sp_fx4 <= fx4_01_dout[17..16]
    byte_unsure_x_dp_fx4 <= fx4_01_dout[19..18]
    b_nan_fx4 <= fx4_01_dout[20]
    a_nan_fx4 <= fx4_01_dout[21]
    i_fsr_w1_vld_fx4 <= fx4_01_dout[23..22]
    fpint_zero_fx4 <= fx4_01_dout[24]
    logical_sub_fx4 <= fx4_01_dout[25]
    fpc_lzd_override_fx4 <= fx4_01_dout[26]
    sign_inter_fx4 <= fx4_01_dout[27]
    idiv0_trap_fx4 <= fx4_01_dout[28]
    fcc_vld_fx4 <= fx4_01_dout[32..29]
    fcc_fx4 <= fx4_01_dout[34..33]
    i_w1_vld_fx4 <= fx4_01_dout[36..35]
    fx4_02_din <= cat(vis_cmp_result_fx3, int_res_sel_fx3, itype_fx3, dtype_fx3)
    dtype_fx4 <= fx4_02_dout[2..0]
    itype_fx4 <= fx4_02_dout[5..3]
    fpc_int_res_sel_fx4 <= fx4_02_dout[10..6]
    vis_cmp_result_fx4 <= fx4_02_dout[14..11]
    fx4_03_din <= cat(div_eint_in_fx3, divq_eint_in_fx3)
    divq_eint_fx4 <= fx4_03_dout[18..0]
    div_eint_fx4 <= fx4_03_dout[37..19]
    fsr_tem_fx4 <= fx4_04_dout
    fx4_05_din <= cat(
      inf_src_result_fx3, zero_src_result_fx3, nan_default_result_fx3, qthenan_fx3, maxint_result_fx3
    )
    maxint_result_fx4 <= fx4_05_dout[0]
    fpc_qthenan_fx4 <= fx4_05_dout[1]
    nan_default_result_fx4 <= fx4_05_dout[2]
    zero_src_result_fx4 <= fx4_05_dout[3]
    inf_src_result_fx4 <= fx4_05_dout[4]
    fx4_06_din <= cat(
      fadd_ovf_predict_fx3, fdtos_ovf_predict_fx3, fdtos_ovf_detect_fx3, fmul_ovf_predict_fx3,
      fmul_ovf_detect_fx3, fdiv_ovf_detect_fx3, fdtos_unf_predict_fx3, fdtos_unf_detect_fx3,
      fmul_unf_predict_fx3, fmul_unf_detect_fx3, fdiv_unf_detect_fx3, bof22msb_fx3,
      fdtos_guf_detect_fx3, fmul_guf_detect_fx3, fdiv_guf_detect_fx3, unfin_src_fx3
    )
    unfin_src_fx4 <= fx4_06_dout[0]
    fdiv_guf_detect_fx4 <= fx4_06_dout[1]
    fmul_guf_detect_fx4 <= fx4_06_dout[2]
    fdtos_guf_detect_fx4 <= fx4_06_dout[3]
    bof22msb_fx4 <= fx4_06_dout[4]
    fdiv_unf_detect_fx4 <= fx4_06_dout[5]
    fmul_unf_detect_fx4 <= fx4_06_dout[6]
    fmul_unf_predict_fx4 <= fx4_06_dout[7]
    fdtos_unf_detect_fx4 <= fx4_06_dout[8]
    fdtos_unf_predict_fx4 <= fx4_06_dout[9]
    fdiv_ovf_detect_fx4 <= fx4_06_dout[10]
    fmul_ovf_detect_fx4 <= fx4_06_dout[11]
    fmul_ovf_predict_fx4 <= fx4_06_dout[12]
    fdtos_ovf_detect_fx4 <= fx4_06_dout[13]
    fdtos_ovf_predict_fx4 <= fx4_06_dout[14]
    fadd_ovf_predict_fx4 <= fx4_06_dout[15]
    fx4_07_din <= cat(
      gsr0_11bits_fx3, gsr1_11bits_fx3, gsr2_11bits_fx3, gsr3_11bits_fx3, gsr4_11bits_fx3,
      gsr5_11bits_fx3, gsr6_11bits_fx3, gsr7_11bits_fx3
    )
    gsr7_11bits_fx4 <= fx4_07_dout[10..0]
    gsr6_11bits_fx4 <= fx4_07_dout[21..11]
    gsr5_11bits_fx4 <= fx4_07_dout[32..22]
    gsr4_11bits_fx4 <= fx4_07_dout[43..33]
    gsr3_11bits_fx4 <= fx4_07_dout[54..44]
    gsr2_11bits_fx4 <= fx4_07_dout[65..55]
    gsr1_11bits_fx4 <= fx4_07_dout[76..66]
    gsr0_11bits_fx4 <= fx4_07_dout[87..77]
    fx4_08_din <= cat(
      fpx_unfin_vld_fx3, ns_mode_fx3, fpx_of_vld_fx3, fpx_uf_vld_fx3, fpx_nx_vld_fx3, ecc_trap_fx3,
      fpx_dzc_fx3, fpx_nvc_fx3
    )
    fpx_nvc_fx4 <= fx4_08_dout[0]
    fpx_dzc_fx4 <= fx4_08_dout[1]
    ecc_trap_fx4 <= fx4_08_dout[2]
    fpx_nx_vld_fx4 <= fx4_08_dout[3]
    fpx_uf_vld_fx4 <= fx4_08_dout[4]
    fpx_of_vld_fx4 <= fx4_08_dout[5]
    ns_mode_fx4 <= fx4_08_dout[6]
    fpx_unfin_vld_fx4 <= fx4_08_dout[7]
    fx4_09_din <= cat(in_rngl_cdbus_2f_b27_25, in_rngl_cdbus_2f)
    in_rngl_cdbus_3f <= fx4_09_dout[7..0]
    in_rngl_cdbus_3f_b27_25 <= fx4_09_dout[10..8]
    stfsr_exception_fx4 <= fx4_10_dout
    fx4_11_din <= cat(gsr_11bits_fx3, gsr_asr_11bits_fx3)
    fpc_gsr_asr_11bits_fx4 <= fx4_11_dout[10..0]
    fpc_gsr_align_fx4 <= fx4_11_dout[13..11]
    fpc_gsr_scale_fx4 <= fx4_11_dout[18..14]
    fx5_00_din <= cat(w1_vld_fx4, fcc_fx4, fcc_vld_fx4)
    fpc_fcc_vld_fx5 <= fx5_00_dout[3..0]
    fcc_fx5 <= fx5_00_dout[5..4]
    w1_vld_fx5 <= fx5_00_dout[7..6]
    fx5_01_din <= cat(itype_fx4, dtype_fx4, rd_mode_fx4)
    rd_mode_fx5 <= fx5_01_dout[1..0]
    dtype_fx5 <= fx5_01_dout[4..2]
    itype_fx5 <= fx5_01_dout[7..5]
    fx5_02_din <= cat(
      int_sel_fx4, vis_cmp_result_fx4, fpc_int_res_sel_fx4[1], fpc_ma_fmt_sel_fx4_0_0, idiv0_trap_fx4,
      mulscc_iccn_fx4, fic_mulscc_iccz_fx4, mulscc_iccv_fx4, mulscc_iccc_fx4, fic_mulscc_xccz_fx4,
      fdc_xicc_z_early, fdc_icc_v_early, exp_sel_mul_fx4, sign_inter_fx4, sign_zero_fx4,
      fpf_ma_sum_fx4[1], fsr_w1_vld_fx4, fac_fgx_instr_fx4, w1_odd32b_fx4, fpf_ma_cout_fx4,
      fadd_logical_sub_fx4, fsr_store_fx4, fmul_den2nor_m2_predict_fx4, fdiv_fdtos_den2nor_sp_fx4,
      fdiv_den2nor_dp_fx4, aboe_fx4, fpint_nxc_fx4, fac_rng_wr_gsr_3f
    )
    rng_wr_gsr_4f <= fx5_02_dout[0]
    fpint_nxc_fx5 <= fx5_02_dout[1]
    aboe_fx5 <= fx5_02_dout[2]
    fdiv_den2nor_dp_fx5 <= fx5_02_dout[3]
    fdiv_fdtos_den2nor_sp_fx5 <= fx5_02_dout[4]
    fmul_den2nor_m2_predict_fx5 <= fx5_02_dout[5]
    fsr_store_fx5 <= fx5_02_dout[6]
    fadd_logical_sub_fx5 <= fx5_02_dout[7]
    ma_cout_fx5 <= fx5_02_dout[8]
    w1_odd32b_fx5 <= fx5_02_dout[9]
    fgx_instr_fx5 <= fx5_02_dout[10]
    fpc_fsr_w1_vld_fx5 <= fx5_02_dout[12..11]
    ma_sum_fx5_b10 <= fx5_02_dout[13]
    sign_zero_fx5 <= fx5_02_dout[14]
    sign_inter_fx5 <= fx5_02_dout[15]
    fpc_exp_sel_mul_fx5 <= fx5_02_dout[16]
    idiv_iccv_fx5 <= fx5_02_dout[17]
    idiv_iccz_fx5 <= fx5_02_dout[18]
    idiv_xccz_fx5 <= fx5_02_dout[19]
    mulscc_xccz_fx5 <= fx5_02_dout[20]
    mulscc_iccc_fx5 <= fx5_02_dout[21]
    mulscc_iccv_fx5 <= fx5_02_dout[22]
    mulscc_iccz_fx5 <= fx5_02_dout[23]
    mulscc_iccn_fx5 <= fx5_02_dout[24]
    idiv0_trap_fx5 <= fx5_02_dout[25]
    ma_fmt_sel_fx5_b0 <= fx5_02_dout[26]
    int_res_sel_fx5_b2 <= fx5_02_dout[27]
    fpc_vis_cmp_result_fx5 <= fx5_02_dout[31..28]
    fpc_int_sel_fx5 <= fx5_02_dout[35..32]
    fsr_tem_fx5 <= fx5_04_dout
    fx5_05_din <= cat(rm_near_dp_fx4, rm_near_sp_fx4, rm_directed_dp_fx4, rm_directed_sp_fx4)
    rm_directed_sp_fx5 <= fx5_05_dout[0]
    rm_directed_dp_fx5 <= fx5_05_dout[1]
    rm_near_sp_fx5 <= fx5_05_dout[2]
    rm_near_dp_fx5 <= fx5_05_dout[3]
    fx5_06_din <= cat(
      add_g_bit_sp_fx4, add_g_bit_dp_fx4, add_lsb_bit_sp_fx4, add_lsb_bit_dp_fx4, add_x_bit_sp_fx4,
      add_x_bit_dp_fx4
    )
    add_x_bit_dp_fx5 <= fx5_06_dout[0]
    add_x_bit_sp_fx5 <= fx5_06_dout[1]
    add_lsb_bit_dp_fx5 <= fx5_06_dout[2]
    add_lsb_bit_sp_fx5 <= fx5_06_dout[3]
    add_g_bit_dp_fx5 <= fx5_06_dout[4]
    add_g_bit_sp_fx5 <= fx5_06_dout[5]
    fx5_07_din <= cat(inf_src_result_fx4, zero_src_result_fx4, nan_default_result_fx4, maxint_result_fx4)
    maxint_result_fx5 <= fx5_07_dout[0]
    nan_default_result_fx5 <= fx5_07_dout[1]
    zero_src_result_fx5 <= fx5_07_dout[2]
    inf_src_result_fx5 <= fx5_07_dout[3]
    fx5_08_din <= cat(
      fadd_ovf_predict_fx4, fdtos_ovf_predict_fx4, fdtos_ovf_detect_fx4, fmul_ovf_predict_fx4,
      fmul_ovf_detect_fx4, fdiv_ovf_detect_fx4, fdtos_unf_predict_fx4, fdtos_unf_detect_fx4,
      fmul_unf_predict_fx4, fmul_unf_detect_fx4, fdiv_unf_detect_fx4, fdtos_guf_detect_fx4,
      fmul_guf_detect_fx4, fdiv_guf_detect_fx4, unfin_src_fx4
    )
    unfin_src_fx5 <= fx5_08_dout[0]
    fdiv_guf_detect_fx5 <= fx5_08_dout[1]
    fmul_guf_detect_fx5 <= fx5_08_dout[2]
    fdtos_guf_detect_fx5 <= fx5_08_dout[3]
    fdiv_unf_detect_fx5 <= fx5_08_dout[4]
    fmul_unf_detect_fx5 <= fx5_08_dout[5]
    fmul_unf_predict_fx5 <= fx5_08_dout[6]
    fdtos_unf_detect_fx5 <= fx5_08_dout[7]
    fdtos_unf_predict_fx5 <= fx5_08_dout[8]
    fdiv_ovf_detect_fx5 <= fx5_08_dout[9]
    fmul_ovf_detect_fx5 <= fx5_08_dout[10]
    fmul_ovf_predict_fx5 <= fx5_08_dout[11]
    fdtos_ovf_detect_fx5 <= fx5_08_dout[12]
    fdtos_ovf_predict_fx5 <= fx5_08_dout[13]
    fadd_ovf_predict_fx5 <= fx5_08_dout[14]
    fx5_09_din <= cat(
      fpx_unfin_vld_fx4, ns_mode_fx4, fpx_of_vld_fx4, fpx_uf_vld_fx4, fpx_nx_vld_fx4, ecc_trap_fx4,
      fpx_dzc_fx4, fpx_nvc_fx4
    )
    fpx_nvc_fx5 <= fx5_09_dout[0]
    fpx_dzc_fx5 <= fx5_09_dout[1]
    ecc_trap_fx5 <= fx5_09_dout[2]
    fpx_nx_vld_fx5 <= fx5_09_dout[3]
    fpx_uf_vld_fx5 <= fx5_09_dout[4]
    fpx_of_vld_fx5 <= fx5_09_dout[5]
    ns_mode_fx5 <= fx5_09_dout[6]
    fpx_unfin_vld_fx5 <= fx5_09_dout[7]
    fb_00_din <= cat(
      fcc_fx5, idiv0_trap_fx5, ovf_if_rcout_fx5, fmul_unf_if_nocorl_sp_fx5, fmul_unf_if_nocorl_dp_fx5,
      fmul_unf_if_nocorl_fx5, eadj_unf_if_norcout_fx5, fpf_implied_bit_fx5, fsr_store_fx5,
      fac_dec_valid_noflush_fx5, sp_zero_mant_fx5, dp_zero_mant_fx5, fdc_finish_fltd_early,
      fdc_finish_flts_early, fdc_finish_int_early
    )
    div_finish_int_fb <= fb_00_dout[0]
    div_finish_flts_fb <= fb_00_dout[1]
    div_finish_fltd_fb <= fb_00_dout[2]
    dp_zero_mant_fb <= fb_00_dout[3]
    sp_zero_mant_fb <= fb_00_dout[4]
    dec_valid_noflush_fb <= fb_00_dout[5]
    fsr_store_fb <= fb_00_dout[6]
    implied_bit_fb <= fb_00_dout[7]
    eadj_unf_if_norcout_fb <= fb_00_dout[8]
    fmul_unf_if_nocorl_fb <= fb_00_dout[9]
    fmul_unf_if_nocorl_dp_fb <= fb_00_dout[10]
    fmul_unf_if_nocorl_sp_fb <= fb_00_dout[11]
    ovf_if_rcout_fb <= fb_00_dout[12]
    idiv0_trap_fb <= fb_00_dout[13]
    fcc_fb <= fb_00_dout[15..14]
    fb_01_din <= cat(w1_vld_fx5, fpc_sign_fx5)
    fpc_sign_fb <= fb_01_dout[0]
    i_w1_vld_fb <= fb_01_dout[2..1]
    fb_03_din <= cat(
      fpx_unfin_vld_fx5, ns_mode_fx5, unfin_early_fx5, fpd_unfin_fx5, fpx_of_vld_fx5, fpx_uf_vld_fx5,
      ecc_trap_fx5, fpx_dzc_fx5, fpx_nvc_fx5, i_fpx_ofc_fx5, i_fpx_ufc_fx5, i_fpx_nxc_fx5,
      fdiv_fdtos_den2nor_sp_fx5, fdiv_den2nor_dp_fx5, fdiv_den2nor_m0_fx5, fdc_dec_exp_early
    )
    div_dec_exp_fb <= fb_03_dout[0]
    fdiv_den2nor_m0_fb <= fb_03_dout[1]
    fdiv_den2nor_dp_fb <= fb_03_dout[2]
    fdiv_fdtos_den2nor_sp_fb <= fb_03_dout[3]
    i_fpx_nxc_fb <= fb_03_dout[4]
    i_fpx_ufc_fb <= fb_03_dout[5]
    i_fpx_ofc_fb <= fb_03_dout[6]
    fpx_nvc_fb <= fb_03_dout[7]
    fpx_dzc_fb <= fb_03_dout[8]
    ecc_trap_fb <= fb_03_dout[9]
    fpx_uf_vld_fb <= fb_03_dout[10]
    fpx_of_vld_fb <= fb_03_dout[11]
    fpc_fpd_unfin_fb <= fb_03_dout[12]
    unfin_early_fb <= fb_03_dout[13]
    ns_mode_fb <= fb_03_dout[14]
    fpx_unfin_vld_fb <= fb_03_dout[15]
    fsr_tem_fb <= fb_04_dout
    fb_05_din <= cat(fpd_exp_res[10..1], fpd_exp_res[0], fpd_const_sel)
    fpc_fpd_const_sel <= fb_05_dout[1..0]
    i_fpc_fpd_exp_res_b0 <= fb_05_dout[2]
    fw_00_din <= cat(
      fpx_ieee_trap_fb, fpc_fpd_ieee_trap_fb, fpc_fpx_unfin_fb, fpc_fpd_unfin_fb, idiv0_trap_fb,
      fcc_fb, fsr_w1_result_fb, fsr_w2_result_fb
    )
    fpc_fsr_w2_result_fw <= fw_00_dout[11..0]
    fpc_fsr_w1_result_fw <= fw_00_dout[23..12]
    fpc_fcc_fw <= fw_00_dout[25..24]
    fgu_fpd_idiv0_trap_fw <= fw_00_dout[26]
    fgu_fpd_unfin_fw <= fw_00_dout[27]
    fgu_fpx_unfin_fw <= fw_00_dout[28]
    fgu_fpd_ieee_trap_fw <= fw_00_dout[29]
    fgu_fpx_ieee_trap_fw <= fw_00_dout[30]
    eintx_sel_fx1_0_0 <= ((fp_dual_source_fx1 & fpf_aoe_fx1) | (fp_source_fx1 & fpf_boe_fx1))
    eintx_sel_fx1_1_1 <= ((fac_fpx_itype_fx1 == lit(3, width: 3)) & (fac_fpx_dtype_fx1[0] == lit(0, width: 1)))
    eintx_sel_fx1_2_2 <= ((fac_fpx_itype_fx1 == lit(3, width: 3)) & (fac_fpx_dtype_fx1[0] == lit(1, width: 1)))
    eintx_sel_fx1_3_3 <= (fac_fpx_itype_fx1 == lit(5, width: 3))
    eintx_sel_fx1 <= cat(eintx_sel_fx1_3_3, eintx_sel_fx1_2_2, eintx_sel_fx1_1_1, eintx_sel_fx1_0_0)
    eadjx_sel_fx1_0_0 <= (fac_fpx_itype_fx1 == lit(3, width: 3))
    eadjx_sel_fx1_1_1 <= (((fac_fpx_itype_fx1 == lit(1, width: 3)) & (fac_fpx_dtype_fx1[0] == lit(1, width: 1))) & (~fpf_boe_fx1))
    eadjx_sel_fx1_2_2 <= (((fac_fpx_itype_fx1 == lit(1, width: 3)) & (fac_fpx_dtype_fx1[0] == lit(0, width: 1))) & (~fpf_boe_fx1))
    eadjx_sel_fx1 <= cat(eadjx_sel_fx1_2_2, eadjx_sel_fx1_1_1, eadjx_sel_fx1_0_0)
    fpc_i2f_sel_fx1_0_0 <= ((~(((~r2_odd32b_fx1) & fad_rs2_fx1[48]) | (r2_odd32b_fx1 & fad_rs2_fx1[16]))) & (fac_fpx_itype_fx1 == lit(3, width: 3)))
    fpc_i2f_sel_fx1_1_1 <= ((((~r2_odd32b_fx1) & fad_rs2_fx1[48]) | (r2_odd32b_fx1 & fad_rs2_fx1[16])) & (fac_fpx_itype_fx1 == lit(3, width: 3)))
    fpc_i2f_sel_fx1 <= cat(fpc_i2f_sel_fx1_1_1, fpc_i2f_sel_fx1_0_0)
    _fsr_w1_vld_fx2_0_0_269 = (((((fpx_nv_vld_fx2 | fpx_of_vld_fx2) | fpx_uf_vld_fx2) | fpx_dz_vld_fx2) | fpx_nx_vld_fx2) | fpx_unfin_vld_fx2)
    _fsr_w1_vld_fx2_0_0_270 = (((_fsr_w1_vld_fx2_0_0_269 | fac_fgx_mvcond_fx2) | fac_fgx_mvucond_fx2) | (itype_fx2 == lit(3, width: 3)))
    _fsr_w1_vld_fx2_0_0_271 = ((dec_valid_fx2 & (~(itype_fx2 == lit(4, width: 3)))) & ((_fsr_w1_vld_fx2_0_0_270 | fac_fgx_abs_fx2) | fac_fgx_neg_fx2))
    fsr_w1_vld_fx2_0_0 <= (((_fsr_w1_vld_fx2_0_0_271 & (~dec_flush_fx2)) & (~exu_flush_fx2)) & (~(fec_uecc_fx2 | fec_cecc_fx2)))
    fsr_w1_vld_fx2_1_1 <= ((((fst_valid_fx2 & fac_fsr_store_fx2) & (~dec_flush_fx2)) & (~exu_flush_fx2)) & (~(fec_uecc_fx2 | fec_cecc_fx2)))
    fsr_w1_vld_fx2 <= cat(fsr_w1_vld_fx2_1_1, fsr_w1_vld_fx2_0_0)
    _sign_inter_sel_fx2_0_0_272 = (((~(itype_fx2 == lit(5, width: 3))) & (~(itype_fx2 == lit(6, width: 3)))) & (~(itype_fx2 == lit(7, width: 3))))
    _sign_inter_sel_fx2_0_0_273 = (((~fpf_cmp_swap_blta_fx2) | (itype_fx2 == lit(1, width: 3))) | (itype_fx2 == lit(2, width: 3)))
    sign_inter_sel_fx2_0_0 <= ((_sign_inter_sel_fx2_0_0_272 & (~(a_nan_fx2 | b_nan_fx2))) & (_sign_inter_sel_fx2_0_0_273 | (itype_fx2 == lit(3, width: 3))))
    _sign_inter_sel_fx2_1_1_274 = ((fpf_cmp_swap_blta_fx2 & (~(itype_fx2 == lit(1, width: 3)))) & (~(itype_fx2 == lit(2, width: 3))))
    sign_inter_sel_fx2_1_1 <= ((_sign_inter_sel_fx2_0_0_272 & (~(a_nan_fx2 | b_nan_fx2))) & (_sign_inter_sel_fx2_1_1_274 & (~(itype_fx2 == lit(3, width: 3)))))
    sign_inter_sel_fx2_2_2 <= (((itype_fx2 == lit(5, width: 3)) | (itype_fx2 == lit(6, width: 3))) & (~(a_nan_fx2 | b_nan_fx2)))
    sign_inter_sel_fx2_3_3 <= ((itype_fx2 == lit(7, width: 3)) & (~(a_nan_fx2 | b_nan_fx2)))
    sign_inter_sel_fx2_4_4 <= (a_nan_fx2 | b_nan_fx2)
    sign_inter_sel_fx2 <= cat(
      sign_inter_sel_fx2_4_4, sign_inter_sel_fx2_3_3, sign_inter_sel_fx2_2_2, sign_inter_sel_fx2_1_1,
      sign_inter_sel_fx2_0_0
    )
    fcmpgt16_fx2_0_0 <= ((((~rs1_fx2_b15) & rs2_fx2_b15) | ((rs1_fx2_b15 & rs2_fx2_b15) & (~fpf_b_gteq_a_fx2[0]))) | (((~rs1_fx2_b15) & (~rs2_fx2_b15)) & (~fpf_b_gteq_a_fx2[0])))
    fcmpgt16_fx2_1_1 <= ((((~rs1_fx2_b31) & rs2_fx2_b31) | ((rs1_fx2_b31 & rs2_fx2_b31) & (~fpf_b_gteq_a_fx2[1]))) | (((~rs1_fx2_b31) & (~rs2_fx2_b31)) & (~fpf_b_gteq_a_fx2[1])))
    fcmpgt16_fx2_2_2 <= ((((~rs1_fx2_b47) & rs2_fx2_b47) | ((rs1_fx2_b47 & rs2_fx2_b47) & (~fpf_b_gteq_a_fx2[2]))) | (((~rs1_fx2_b47) & (~rs2_fx2_b47)) & (~fpf_b_gteq_a_fx2[2])))
    fcmpgt16_fx2_3_3 <= ((((~rs1_fx2_b63) & rs2_fx2_b63) | ((rs1_fx2_b63 & rs2_fx2_b63) & (~fpf_b_gteq_a_fx2[3]))) | (((~rs1_fx2_b63) & (~rs2_fx2_b63)) & (~fpf_b_gteq_a_fx2[3])))
    fcmpgt16_fx2 <= cat(fcmpgt16_fx2_3_3, fcmpgt16_fx2_2_2, fcmpgt16_fx2_1_1, fcmpgt16_fx2_0_0)
    gt32_fx2_0_0 <= ((~fpf_b_gteq_a_fx2[1]) | (fpf_b_eq_a_fx2[1] & (~fpf_b_gteq_a_fx2[0])))
    gt32_fx2_1_1 <= ((~fpf_b_gteq_a_fx2[3]) | (fpf_b_eq_a_fx2[3] & (~fpf_b_gteq_a_fx2[2])))
    gt32_fx2 <= cat(gt32_fx2_1_1, gt32_fx2_0_0)
    fcmpgt32_fx2_0_0 <= ((((~rs1_fx2_b31) & rs2_fx2_b31) | ((rs1_fx2_b31 & rs2_fx2_b31) & gt32_fx2_0_0)) | (((~rs1_fx2_b31) & (~rs2_fx2_b31)) & gt32_fx2_0_0))
    fcmpgt32_fx2_1_1 <= ((((~rs1_fx2_b63) & rs2_fx2_b63) | ((rs1_fx2_b63 & rs2_fx2_b63) & gt32_fx2_1_1)) | (((~rs1_fx2_b63) & (~rs2_fx2_b63)) & gt32_fx2_1_1))
    fcmpgt32_fx2 <= cat(fcmpgt32_fx2_1_1, fcmpgt32_fx2_0_0)
    fcmple16_fx2_0_0 <= (((rs1_fx2_b15 & (~rs2_fx2_b15)) | ((rs1_fx2_b15 & rs2_fx2_b15) & fpf_b_gteq_a_fx2[0])) | (((~rs1_fx2_b15) & (~rs2_fx2_b15)) & fpf_b_gteq_a_fx2[0]))
    fcmple16_fx2_1_1 <= (((rs1_fx2_b31 & (~rs2_fx2_b31)) | ((rs1_fx2_b31 & rs2_fx2_b31) & fpf_b_gteq_a_fx2[1])) | (((~rs1_fx2_b31) & (~rs2_fx2_b31)) & fpf_b_gteq_a_fx2[1]))
    fcmple16_fx2_2_2 <= (((rs1_fx2_b47 & (~rs2_fx2_b47)) | ((rs1_fx2_b47 & rs2_fx2_b47) & fpf_b_gteq_a_fx2[2])) | (((~rs1_fx2_b47) & (~rs2_fx2_b47)) & fpf_b_gteq_a_fx2[2]))
    fcmple16_fx2_3_3 <= (((rs1_fx2_b63 & (~rs2_fx2_b63)) | ((rs1_fx2_b63 & rs2_fx2_b63) & fpf_b_gteq_a_fx2[3])) | (((~rs1_fx2_b63) & (~rs2_fx2_b63)) & fpf_b_gteq_a_fx2[3]))
    fcmple16_fx2 <= cat(fcmple16_fx2_3_3, fcmple16_fx2_2_2, fcmple16_fx2_1_1, fcmple16_fx2_0_0)
    le32_fx2_0_0 <= (fpf_b_gteq_a_fx2[1] & ((~fpf_b_eq_a_fx2[1]) | (fpf_b_eq_a_fx2[1] & fpf_b_gteq_a_fx2[0])))
    le32_fx2_1_1 <= (fpf_b_gteq_a_fx2[3] & ((~fpf_b_eq_a_fx2[3]) | (fpf_b_eq_a_fx2[3] & fpf_b_gteq_a_fx2[2])))
    le32_fx2 <= cat(le32_fx2_1_1, le32_fx2_0_0)
    fcmple32_fx2_0_0 <= (((rs1_fx2_b31 & (~rs2_fx2_b31)) | ((rs1_fx2_b31 & rs2_fx2_b31) & le32_fx2_0_0)) | (((~rs1_fx2_b31) & (~rs2_fx2_b31)) & le32_fx2_0_0))
    fcmple32_fx2_1_1 <= (((rs1_fx2_b63 & (~rs2_fx2_b63)) | ((rs1_fx2_b63 & rs2_fx2_b63) & le32_fx2_1_1)) | (((~rs1_fx2_b63) & (~rs2_fx2_b63)) & le32_fx2_1_1))
    fcmple32_fx2 <= cat(fcmple32_fx2_1_1, fcmple32_fx2_0_0)
    fcmpeq16_fx2_0_0 <= fpf_b_eq_a_fx2[0]
    fcmpeq16_fx2_1_1 <= fpf_b_eq_a_fx2[1]
    fcmpeq16_fx2_2_2 <= fpf_b_eq_a_fx2[2]
    fcmpeq16_fx2_3_3 <= (fpf_b_eq_a_fx2[3] & (rs1_fx2_b63 == rs2_fx2_b63))
    fcmpeq16_fx2 <= cat(fcmpeq16_fx2_3_3, fcmpeq16_fx2_2_2, fcmpeq16_fx2_1_1, fcmpeq16_fx2_0_0)
    fcmpeq32_fx2_0_0 <= (fpf_b_eq_a_fx2[1] & fpf_b_eq_a_fx2[0])
    fcmpeq32_fx2_1_1 <= ((fpf_b_eq_a_fx2[3] & fpf_b_eq_a_fx2[2]) & (rs1_fx2_b63 == rs2_fx2_b63))
    fcmpeq32_fx2 <= cat(fcmpeq32_fx2_1_1, fcmpeq32_fx2_0_0)
    fcmpne16_fx2_0_0 <= (~fcmpeq16_fx2_0_0)
    fcmpne16_fx2_1_1 <= (~fcmpeq16_fx2_1_1)
    fcmpne16_fx2_2_2 <= (~fcmpeq16_fx2_2_2)
    fcmpne16_fx2_3_3 <= (~fcmpeq16_fx2_3_3)
    fcmpne16_fx2 <= cat(fcmpne16_fx2_3_3, fcmpne16_fx2_2_2, fcmpne16_fx2_1_1, fcmpne16_fx2_0_0)
    fcmpne32_fx2_0_0 <= (~fcmpeq32_fx2_0_0)
    fcmpne32_fx2_1_1 <= (~fcmpeq32_fx2_1_1)
    fcmpne32_fx2 <= cat(fcmpne32_fx2_1_1, fcmpne32_fx2_0_0)
    fpc_mse_sel_fx2_0_0 <= ((mse_zeros_fx2 | (mulscc_fx2 & (~mulscc_y_src_fx2_b0))) | ((~logical_sub_fx2) & mass_align_fx2))
    fpc_mse_sel_fx2_1_1 <= (mse_ones_fx2 | (logical_sub_fx2 & mass_align_fx2))
    fpc_mse_sel_fx2_2_2 <= ((logical_sub_fx2 & (~(itype_fx2 == lit(3, width: 3)))) & (~(a_nan_fx2 | b_nan_fx2)))
    fpc_mse_sel_fx2 <= cat(fpc_mse_sel_fx2_2_2, fpc_mse_sel_fx2_1_1, fpc_mse_sel_fx2_0_0)
    int_res_sel_fx2_0_0 <= (saverestore_fx2 & dec_valid_fx2)
    int_res_sel_fx2_1_1 <= (mulscc_fx2 & dec_valid_fx2)
    int_res_sel_fx2_2_2 <= (fac_fgx_popc_fx2 & dec_valid_fx2)
    int_res_sel_fx2_3_3 <= (((itype_fx2 == lit(4, width: 3)) & (dtype_fx2[2..1] == lit(1, width: 2))) & dec_valid_fx2)
    int_res_sel_fx2_4_4 <= (((itype_fx2 == lit(5, width: 3)) & dec_valid_fx2) & exu_src_fx2)
    int_res_sel_fx2 <= cat(
      int_res_sel_fx2_4_4, int_res_sel_fx2_3_3, int_res_sel_fx2_2_2, int_res_sel_fx2_1_1,
      int_res_sel_fx2_0_0
    )
    gsr0_mask_sel_fx2_0_0 <= ((tid_fx2 == lit(0, width: 3)) & gsr_w_vld_fx2[0])
    gsr0_mask_sel_fx2_1_1 <= (((fac_gsr_asr_tid_fx2 == lit(0, width: 3)) & fac_rng_wr_gsr_3f) | ((tid_fx2 == lit(0, width: 3)) & gsr_w_vld_fx2[0]))
    gsr0_mask_sel_fx2 <= cat(gsr0_mask_sel_fx2_1_1, gsr0_mask_sel_fx2_0_0)
    gsr1_mask_sel_fx2_0_0 <= ((tid_fx2 == lit(1, width: 3)) & gsr_w_vld_fx2[0])
    gsr1_mask_sel_fx2_1_1 <= (((fac_gsr_asr_tid_fx2 == lit(1, width: 3)) & fac_rng_wr_gsr_3f) | ((tid_fx2 == lit(1, width: 3)) & gsr_w_vld_fx2[0]))
    gsr1_mask_sel_fx2 <= cat(gsr1_mask_sel_fx2_1_1, gsr1_mask_sel_fx2_0_0)
    gsr2_mask_sel_fx2_0_0 <= ((tid_fx2 == lit(2, width: 3)) & gsr_w_vld_fx2[0])
    gsr2_mask_sel_fx2_1_1 <= (((fac_gsr_asr_tid_fx2 == lit(2, width: 3)) & fac_rng_wr_gsr_3f) | ((tid_fx2 == lit(2, width: 3)) & gsr_w_vld_fx2[0]))
    gsr2_mask_sel_fx2 <= cat(gsr2_mask_sel_fx2_1_1, gsr2_mask_sel_fx2_0_0)
    gsr3_mask_sel_fx2_0_0 <= ((tid_fx2 == lit(3, width: 3)) & gsr_w_vld_fx2[0])
    gsr3_mask_sel_fx2_1_1 <= (((fac_gsr_asr_tid_fx2 == lit(3, width: 3)) & fac_rng_wr_gsr_3f) | ((tid_fx2 == lit(3, width: 3)) & gsr_w_vld_fx2[0]))
    gsr3_mask_sel_fx2 <= cat(gsr3_mask_sel_fx2_1_1, gsr3_mask_sel_fx2_0_0)
    gsr4_mask_sel_fx2_0_0 <= ((tid_fx2 == lit(4, width: 3)) & gsr_w_vld_fx2[0])
    gsr4_mask_sel_fx2_1_1 <= (((fac_gsr_asr_tid_fx2 == lit(4, width: 3)) & fac_rng_wr_gsr_3f) | ((tid_fx2 == lit(4, width: 3)) & gsr_w_vld_fx2[0]))
    gsr4_mask_sel_fx2 <= cat(gsr4_mask_sel_fx2_1_1, gsr4_mask_sel_fx2_0_0)
    gsr5_mask_sel_fx2_0_0 <= ((tid_fx2 == lit(5, width: 3)) & gsr_w_vld_fx2[0])
    gsr5_mask_sel_fx2_1_1 <= (((fac_gsr_asr_tid_fx2 == lit(5, width: 3)) & fac_rng_wr_gsr_3f) | ((tid_fx2 == lit(5, width: 3)) & gsr_w_vld_fx2[0]))
    gsr5_mask_sel_fx2 <= cat(gsr5_mask_sel_fx2_1_1, gsr5_mask_sel_fx2_0_0)
    gsr6_mask_sel_fx2_0_0 <= ((tid_fx2 == lit(6, width: 3)) & gsr_w_vld_fx2[0])
    gsr6_mask_sel_fx2_1_1 <= (((fac_gsr_asr_tid_fx2 == lit(6, width: 3)) & fac_rng_wr_gsr_3f) | ((tid_fx2 == lit(6, width: 3)) & gsr_w_vld_fx2[0]))
    gsr6_mask_sel_fx2 <= cat(gsr6_mask_sel_fx2_1_1, gsr6_mask_sel_fx2_0_0)
    gsr7_mask_sel_fx2_0_0 <= ((tid_fx2 == lit(7, width: 3)) & gsr_w_vld_fx2[0])
    gsr7_mask_sel_fx2_1_1 <= (((fac_gsr_asr_tid_fx2 == lit(7, width: 3)) & fac_rng_wr_gsr_3f) | ((tid_fx2 == lit(7, width: 3)) & gsr_w_vld_fx2[0]))
    gsr7_mask_sel_fx2 <= cat(gsr7_mask_sel_fx2_1_1, gsr7_mask_sel_fx2_0_0)
    fsr_w1_vld_fx3_0_0 <= ((i_fsr_w1_vld_fx3[0] & (~dec_flush_fx3)) & (~fac_tlu_flush_fx3))
    fsr_w1_vld_fx3_1_1 <= ((i_fsr_w1_vld_fx3[1] & (~dec_flush_fx3)) & (~fac_tlu_flush_fx3))
    fsr_w1_vld_fx3 <= cat(fsr_w1_vld_fx3_1_1, fsr_w1_vld_fx3_0_0)
    fpc_ma_fmt_sel_fx4_0_0 <= (((logical_sub_fx4 & (itype_fx4 == lit(0, width: 3))) & (dtype_fx4[2..1] == lit(0, width: 2))) & (fpf_ma_sum_fx4[54..53] == lit(1, width: 2)))
    _fpc_ma_fmt_sel_fx4_1_1_275 = (((~logical_sub_fx4) & (itype_fx4 == lit(0, width: 3))) & (dtype_fx4[2..1] == lit(0, width: 2)))
    fpc_ma_fmt_sel_fx4_1_1 <= ((_fpc_ma_fmt_sel_fx4_1_1_275 & fpf_ma_cout_fx4) | ((itype_fx4 == lit(3, width: 3)) & fpf_ma_cout_fx4))
    fpc_ma_fmt_sel_fx4_2_2 <= (fpc_qthenan_fx4 | (~(itype_fx4 == lit(5, width: 3))))
    fpc_ma_fmt_sel_fx4 <= cat(
      fmul_unf_predict_fx4, fmul_den2nor_m2_predict_fx4, fpc_ma_fmt_sel_fx4_2_2,
      fpc_ma_fmt_sel_fx4_1_1, fpc_ma_fmt_sel_fx4_0_0
    )
    int_sel_fx4_0_0 <= ((itype_fx4 == lit(2, width: 3)) & fpint_zero_fx4)
    int_sel_fx4_2_2 <= (nan_default_result_fx4 | maxpos_result_fx4)
    int_sel_fx4_3_3 <= (((itype_fx4 == lit(0, width: 3)) & (dtype_fx4[2..1] == lit(1, width: 2))) | (itype_fx4 == lit(2, width: 3)))
    int_sel_fx4 <= cat(int_sel_fx4_3_3, int_sel_fx4_2_2, maxneg_result_fx4, int_sel_fx4_0_0)
    fpd_const_sel_0_0 <= ((~(div_eint_fx4[12] & fdc_dec_exp_early)) & (~(reduce_or(div_eint_fx4[14..13]) & (~fdc_dec_exp_early))))
    fpd_const_sel_1_1 <= (div_eint_fx4[13] & (~fdc_dec_exp_early))
    fpd_const_sel <= cat(fpd_const_sel_1_1, fpd_const_sel_0_0)
    fsr_w1_vld_fx4_0_0 <= (i_fsr_w1_vld_fx4[0] & ((~(itype_fx4[2..1] == lit(3, width: 2))) | _w1_vld_fx4_235))
    fsr_w1_vld_fx4_1_1 <= (i_fsr_w1_vld_fx4[1] & (~(fsr_store_fx4 & stfsr_exception_fx4)))
    fsr_w1_vld_fx4 <= cat(fsr_w1_vld_fx4_1_1, fsr_w1_vld_fx4_0_0)
    fpc_fconst_sel_fx5_0_0 <= (((inf_src_result_fx5 | ovf_detect_inf_fx5) | ovf_predict_inf_fx5) & (dtype_fx5 == lit(0, width: 3)))
    fpc_fconst_sel_fx5_1_1 <= (((inf_src_result_fx5 | ovf_detect_inf_fx5) | ovf_predict_inf_fx5) & (dtype_fx5 == lit(1, width: 3)))
    fpc_fconst_sel_fx5_2_2 <= ((ovf_detect_max_fx5 | ovf_predict_max_fx5) & (dtype_fx5 == lit(0, width: 3)))
    fpc_fconst_sel_fx5_3_3 <= ((ovf_detect_max_fx5 | ovf_predict_max_fx5) & (dtype_fx5 == lit(1, width: 3)))
    fpc_fconst_sel_fx5_4_4 <= (((zero_mant_fx5 | unf_detect_fx5) | unf_predict_fx5) | (fadd_logical_sub_fx5 & (~fpc_int_sel_fx5[2])))
    fpc_fconst_sel_fx5 <= cat(
      fpc_fconst_sel_fx5_4_4, fpc_fconst_sel_fx5_3_3, fpc_fconst_sel_fx5_2_2, fpc_fconst_sel_fx5_1_1,
      fpc_fconst_sel_fx5_0_0
    )
    fpc_result_sel_fx5_0_0 <= (fgx_instr_fx5 & w1_odd32b_fx5)
    _fpc_result_sel_fx5_2_2_276 = (((dtype_fx5[2..1] == lit(1, width: 2)) & w1_odd32b_fx5) | (inf_src_result_fx5 & w1_odd32b_fx5))
    _fpc_result_sel_fx5_2_2_277 = ((_fpc_result_sel_fx5_2_2_276 | (nan_default_result_fx5 & w1_odd32b_fx5)) | (zero_mant_fx5 & w1_odd32b_fx5))
    _fpc_result_sel_fx5_2_2_278 = ((_fpc_result_sel_fx5_2_2_277 | (maxint_result_fx5 & w1_odd32b_fx5)) | (ovf_detect_inf_fx5 & w1_odd32b_fx5))
    _fpc_result_sel_fx5_2_2_279 = ((_fpc_result_sel_fx5_2_2_278 | (ovf_detect_max_fx5 & w1_odd32b_fx5)) | (unf_detect_fx5 & w1_odd32b_fx5))
    _fpc_result_sel_fx5_2_2_280 = ((_fpc_result_sel_fx5_2_2_279 | (unf_predict_fx5 & w1_odd32b_fx5)) | (eadj_unf_if_norcout_fx5 & w1_odd32b_fx5))
    _fpc_result_sel_fx5_2_2_281 = (_fpc_result_sel_fx5_2_2_280 | (((~fpe_einty_adj_cout_fx5) & fadd_logical_sub_fx5) & w1_odd32b_fx5))
    fpc_result_sel_fx5_2_2 <= (_fpc_result_sel_fx5_2_2_281 | (((fpe_einty_eq_eadj_fx5 & (~fpc_rinc_sel_fx5)) & fadd_logical_sub_fx5) & w1_odd32b_fx5))
    fpc_result_sel_fx5_3_3 <= ((dtype_fx5 == lit(0, width: 3)) & w1_odd32b_fx5)
    _fpc_result_sel_fx5_4_4_282 = (((dtype_fx5[2..1] == lit(1, width: 2)) | (dtype_fx5[2..1] == lit(2, width: 2))) | inf_src_result_fx5)
    _fpc_result_sel_fx5_4_4_283 = ((((_fpc_result_sel_fx5_4_4_282 | nan_default_result_fx5) | zero_mant_fx5) | maxint_result_fx5) | ovf_detect_inf_fx5)
    _fpc_result_sel_fx5_4_4_284 = ((((_fpc_result_sel_fx5_4_4_283 | ovf_detect_max_fx5) | unf_detect_fx5) | unf_predict_fx5) | eadj_unf_if_norcout_fx5)
    fpc_result_sel_fx5_4_4 <= ((_fpc_result_sel_fx5_4_4_284 | ((~fpe_einty_adj_cout_fx5) & fadd_logical_sub_fx5)) | ((fpe_einty_eq_eadj_fx5 & (~fpc_rinc_sel_fx5)) & fadd_logical_sub_fx5))
    fpc_result_sel_fx5_5_5 <= (dtype_fx5 == lit(1, width: 3))
    fpc_result_sel_fx5 <= cat(
      fpc_result_sel_fx5_5_5, fpc_result_sel_fx5_4_4, fpc_result_sel_fx5_3_3, fpc_result_sel_fx5_2_2,
      fgx_instr_fx5, fpc_result_sel_fx5_0_0
    )
    fpc_ovf_if_rcout_fx5_0_0 <= (ovf_if_rcout_fx5 & w1_odd32b_fx5)
    fpc_ovf_if_rcout_fx5 <= cat(ovf_if_rcout_fx5, fpc_ovf_if_rcout_fx5_0_0)
    fpc_fpd_exp_res_0_0 <= (i_fpc_fpd_exp_res_b0 | fdiv_den2nor_m0_fb)
    fpc_fpd_exp_res_10_1 <= fb_05_dout[12..3]
    fpc_fpd_exp_res <= cat(fpc_fpd_exp_res_10_1, fpc_fpd_exp_res_0_0)
    in_rngl_cdbus_1f_7_0 <= fx2_08_dout[11..4]
    in_rngl_cdbus_1f_27_25 <= fx2_08_dout[14..12]
    in_rngl_cdbus_1f <= cat(in_rngl_cdbus_1f_27_25, lit(0, width: 17), in_rngl_cdbus_1f_7_0)
  end
end
