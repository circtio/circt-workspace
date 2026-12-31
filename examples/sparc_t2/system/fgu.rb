# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu.v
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

# design/sys/iop/spc/fgu/rtl/fgu.v:35 (fixed configuration)
class Fgu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu"
  end

  input :dec_frf_r1_addr_d, width: 5
  input :dec_frf_r2_addr_d, width: 5
  input :dec_frf_r1_vld_d
  input :dec_frf_r2_vld_d
  input :dec_frf_r1_32b_d
  input :dec_frf_r2_32b_d
  input :dec_frf_r1_odd32b_d
  input :dec_frf_r2_odd32b_d
  input :dec_frf_w_vld_d
  input :dec_frf_w_addr_d, width: 5
  input :dec_frf_w_32b_d
  input :dec_frf_w_odd32b_d
  input :dec_spu_grant_d
  input :dec_exu_src_vld_d
  input :dec_irf_w_addr_d, width: 5
  input :dec_frf_store_d
  input :dec_fsr_store_d
  input :dec_valid_e, width: 2
  input :dec_fgu_op3_d, width: 6
  input :dec_fgu_opf_d, width: 8
  input :dec_fgu_fmov_vld_m
  input :dec_fgu_decode_d
  input :dec_fgu_valid_e
  input :dec_fgu_tid_d, width: 3
  input :dec_flush_f1
  input :dec_flush_f2
  output :fgu_cmp_fcc_fx3, width: 2
  output :fgu_cmp_fcc_vld_fx3, width: 4
  output :fgu_cmp_fcc_tid_fx2, width: 3
  output :fgu_fld_fcc_fx3, width: 8
  output :fgu_fld_fcc_vld_fx3, width: 2
  output :fgu_fprs_fef, width: 8
  output :fgu_fdiv_stall
  output :fgu_idiv_stall, width: 2
  output :fgu_divide_completion, width: 8
  input :tlu_flush_fgu_b
  input :tlu_ceter_pscce, width: 8
  input :tlu_cerer_frf
  input :spc_core_running_status, width: 8
  output :fgu_predict_fx2
  output :fgu_pdist_beat2_fx1
  output :fgu_cecc_fx2
  output :fgu_uecc_fx2
  output :fgu_ecc_addr_fx2, width: 6
  output :fgu_ecc_check_fx2, width: 14
  output :fgu_fpx_ieee_trap_fw
  output :fgu_fpd_ieee_trap_fw
  output :fgu_fpx_unfin_fw
  output :fgu_fpd_unfin_fw
  output :fgu_fpd_idiv0_trap_fw
  output :fgu_fpx_trap_tid_fw, width: 3
  output :fgu_fpd_trap_tid_fw, width: 3
  input :lsu_fgu_fld_data_b, width: 64
  input :lsu_fgu_fld_addr_b, width: 5
  input :lsu_fgu_fld_vld_w
  input :lsu_fgu_fld_b
  input :lsu_fgu_fld_tid_b, width: 3
  input :lsu_fgu_fld_32b_b
  input :lsu_fgu_fld_odd32b_b
  input :lsu_fgu_fsr_load_b
  input :lsu_fgu_exception_w
  input :lsu_block_store_m
  input :lsu_asi_error_inject, width: 32
  input :lsu_fgu_pmen
  input :lsu_asi_clken
  output :fgu_lsu_fst_data_fx1, width: 64
  output :fgu_fst_ecc_error_fx2
  input :exu_fgu_rs1_e, width: 64
  input :exu_fgu_rs2_e, width: 64
  input :exu_fgu_gsr_m, width: 32
  input :exu_fgu_gsr_vld_m, width: 2
  input :exu_fgu_flush_m
  output :fgu_exu_icc_fx5, width: 4
  output :fgu_exu_xcc_fx5, width: 2
  output :fgu_exu_cc_vld_fx5
  output :fgu_exu_w_vld_fx5, width: 2
  output :fgu_result_tid_fx5, width: 2
  output :fgu_irf_w_addr_fx5, width: 5
  output :fgu_exu_result_fx5, width: 64
  input :spu_fgu_fpy_ctl_d, width: 7
  input :spu_fgu_rs1_e, width: 64
  input :spu_fgu_rs2_e, width: 64
  output :fgu_accum_b0_fx5
  output :fgu_mul_result_fx5, width: 64
  input :l2clk
  input :scan_in
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :lb_scan_en_wmr
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_muxtest
  input :tcu_dectest
  input :tcu_scan_en
  input :tcu_array_wr_inhibit
  input :tcu_se_scancollar_in
  input :tcu_se_scancollar_out
  input :mbi_frf_read_en
  input :mbi_frf_write_en
  input :mbi_addr, width: 8
  input :mbi_wdata, width: 8
  input :mbi_run
  input :in_rngl_cdbus, width: 65
  output :fgu_mbi_frf_fail
  output :fgu_rngl_cdbus, width: 65
  output :scan_out
  output :wmr_scan_out

  wire :fpf_scanin
  wire :fpf_scanout
  wire :fad_fsr_tem_fx1, width: 5
  wire :fpy_scanin
  wire :fpy_scanout
  wire :fpe_scanin
  wire :fpe_scanout
  wire :fpc_wmr_scanin
  wire :fpc_wmr_scanout
  wire :fpc_scanin
  wire :fpc_scanout
  wire :fad_rs1_fmt_fx1, width: 64
  wire :fad_rs2_fmt_fx1, width: 64
  wire :fdc_finish_int_early_rep0
  wire :fdc_finish_fltd_early_rep0
  wire :fdc_finish_flts_early_rep0
  wire :fpf_bze0_fx1
  wire :fpf_boe0_fx1
  wire :fpf_bzf0_fx1
  wire :fpf_aze0_fx1
  wire :fpf_aoe0_fx1
  wire :fpf_azf0_fx1
  wire :main_clken0
  wire :fic_scanin
  wire :fic_scanout
  wire :fgd_wmr_scanin
  wire :fgd_wmr_scanout
  wire :fgd_scanin
  wire :fgd_scanout
  wire :fdd_scanin
  wire :fdd_scanout
  wire :fdc_scanin
  wire :fdc_scanout
  wire :fpf_hi_bof_fx1_rep0
  wire :fpf_lo_bof_fx1_rep0
  wire :fpe_rs2_fmt_fx1_b0_rep0
  wire :div_clken_rep0
  wire :fac_div_valid_fx1_rep0
  wire :fac_divq_valid_fx1_rep0
  wire :fac_div_control_fx1_rep0, width: 5
  wire :fad_wmr_scanin
  wire :fad_wmr_scanout
  wire :fad_scanin
  wire :fad_scanout
  wire :fac_wmr_scanin
  wire :fac_wmr_scanout
  wire :fac_scanin
  wire :fac_scanout
  wire :fec_scanin
  wire :fec_scanout
  wire :frf_scanin
  wire :frf_scanout
  wire :fac_w1_addr_fb, width: 5
  wire :fac_w1_tid_fb, width: 3
  wire :fpc_w1_vld_fb, width: 2
  wire :fad_w2_addr_fw, width: 5
  wire :fad_w2_tid_fw, width: 3
  wire :fad_w2_vld_fw, width: 2
  wire :fpf_w1_result_fb, width: 64
  wire :fpf_w1_synd_fb, width: 14
  wire :fad_w2_result_fw, width: 64
  wire :fec_w2_synd_fw, width: 14
  wire :fac_tid_d, width: 3
  wire :fac_frf_r1_vld_d
  wire :fac_frf_r1_addr_d, width: 5
  wire :frf_r1_data_e, width: 64
  wire :frf_r1_ecc_e, width: 14
  wire :frf_r2_data_e, width: 64
  wire :frf_r2_ecc_e, width: 14
  wire :fad_rs1_fmt_fx1_rep0, width: 64
  wire :fad_rs1_fmt_fx1_rep01, width: 64
  wire :fad_rs2_fmt_fx1_rep0, width: 64
  wire :fad_rs2_fmt_fx1_rep01, width: 64
  wire :fad_rs2_fmt_fx1_rep1, width: 64
  wire :fdd_result, width: 64
  wire :fdd_result_rep0, width: 52
  wire :fpf_hi_bof_fx1
  wire :fpf_lo_bof_fx1
  wire :fpe_rs2_fmt_fx1, width: 11
  wire :mul_clken
  wire :div_clken
  wire :mul_clken_rep0
  wire :mul_clken_rep01
  wire :fac_div_valid_fx1
  wire :fac_divq_valid_fx1
  wire :fac_div_control_fx1, width: 5
  wire :fdc_finish_int_early
  wire :fdc_finish_fltd_early
  wire :fdc_finish_flts_early
  wire :fad_rs1_fx1, width: 64
  wire :fad_rs2_fx1, width: 64
  wire :fad_r1_odd32b_fx1
  wire :fgd_result_fx5, width: 64
  wire :fpc_int_res_sel_fx4, width: 5
  wire :fpc_vis_cmp_result_fx5, width: 4
  wire :fpc_result_sel_fx5, width: 6
  wire :fpc_ovf_if_rcout_fx5, width: 2
  wire :fpc_ma_fmt_sel_fx4, width: 5
  wire :fpc_int_sel_fx5, width: 4
  wire :fpc_fconst_sel_fx5, width: 5
  wire :fpc_fp_cin00_fx2
  wire :fpc_cin00_fx2
  wire :fpc_cin16_48_fx2
  wire :fpc_cin32_fx2
  wire :fpc_prop16_48_fx2
  wire :fpc_prop32_fx2
  wire :fpc_mle_sel_fx2
  wire :fpc_mse_sel_fx2, width: 3
  wire :fpc_sign_fx5
  wire :fpc_sign_fb
  wire :fpc_sp_dest_fx4
  wire :fpc_fadd_eac_enable_fx2
  wire :fpc_i2f_sel_fx1, width: 2
  wire :fpc_rinc_sel_fx5
  wire :fpc_qthenan_fx4
  wire :fpc_den2nor_sp_fb
  wire :fpc_den2nor_dp_fb
  wire :fpf_b_gteq_a_fx2, width: 4
  wire :fpf_b_eq_a_fx2, width: 4
  wire :fpf_hi_aof_fx1
  wire :fpf_lo_aof_fx1
  wire :fpf_ma_sum_fx4, width: 64
  wire :fpf_ma_cout_fx4
  wire :fpf_cmp_swap_blta_fx2
  wire :fpf_align_sticky_fx4_l
  wire :fpf_byte_unsure_x_sp_fx3, width: 2
  wire :fpf_byte_unsure_x_dp_fx3, width: 2
  wire :fic_norm_eadj_fx5, width: 6
  wire :fic_i2f_align_sel_fx2, width: 6
  wire :fpf_rs2_cmp_din_fx1, width: 64
  wire :fpf_man_se_byte_fx3_b38_32, width: 7
  wire :fpf_man_se_byte_fx3_b6_0, width: 7
  wire :fac_tlu_flush_fx3
  wire :fac_fpx_sp_dest_fx1
  wire :fac_fpx_sp_src_fx1
  wire :fac_pre_fcc_vld_fx2, width: 4
  wire :fac_fcmpe_fx1
  wire :fac_rs2_rotate_sel_e, width: 5
  wire :fac_i2f_sel_e, width: 2
  wire :fac_force_swap_blta_fx1
  wire :fac_force_noswap_blta_fx1
  wire :main_clken
  wire :fpy_fp_result_fx4_b63
  wire :fpf_sa_xor_sb_fx1
  wire :fpe_exp_res_fb, width: 11
  wire :fpe_align_sel_fx2, width: 11
  wire :fpf_rcout_fx5
  wire :fpf_rcout_fb
  wire :fpf_implied_bit_fx5
  wire :fec_w1_ecc_inject_fb, width: 7
  wire :fac_xr_mode_fx1
  wire :fac_rs1_sel_fx1, width: 5
  wire :fac_rs2_sel_fx1, width: 4
  wire :fac_8x16_rnd_fx3, width: 2
  wire :fac_scff_sel_fx3, width: 4
  wire :fac_accum_sel_fx3, width: 7
  wire :fac_result_sel_fx4, width: 6
  wire :fac_ma_result_en_fx4
  wire :fpy_sticky_dp_fx5
  wire :fpy_sticky_sp_fx5
  wire :fpy_xicc_z_fx5, width: 2
  wire :fac_aexp_fmt_sel_e, width: 10
  wire :fac_bexp_fmt_sel_e, width: 8
  wire :fac_aux_cin_fx1
  wire :fpc_exp_sel_mul_fx5
  wire :fpc_eintx_sel_fx2, width: 4
  wire :fpc_eadjx_sel_fx2, width: 3
  wire :fpc_q_rinc_sel_fx5
  wire :fpe_aux_rs2_fmt_fx1_b0
  wire :fpe_aux_eint_fx1, width: 12
  wire :fpe_rs1_fmt_fx1, width: 11
  wire :fpe_einty_adj_cout_fx5
  wire :fpe_einty_eq_eadj_fx5
  wire :fic_i2f_eadj_fx2, width: 6
  wire :fpc_fpd_ieee_trap_fb
  wire :fpc_fpx_unfin_fb
  wire :fpc_fpd_unfin_fb
  wire :fad_fsr_rd_fx1, width: 2
  wire :fad_fsr_ns_fx1
  wire :fad_gsr_imirnd_fx1, width: 3
  wire :fpc_w1_ul_vld_fb
  wire :fpc_fsr_w1_vld_fx5, width: 2
  wire :fpc_fsr_w1_result_fw, width: 12
  wire :fpc_fsr_w2_result_fw, width: 12
  wire :fpc_fpd_exp_res, width: 11
  wire :fpc_fpd_sign_res
  wire :fpc_fpd_const_sel, width: 2
  wire :fpc_fcc_fw, width: 2
  wire :fpc_rd_mode_fx3, width: 2
  wire :fpc_emin_fx3
  wire :fac_tid_e, width: 3
  wire :fac_dec_valid_fx1
  wire :fac_fpx_itype_fx1, width: 3
  wire :fac_fpx_dtype_fx1, width: 3
  wire :fac_fpx_stype_fx1, width: 2
  wire :fac_fpx_sign_instr_fx1
  wire :fac_fpx_rnd_trunc_fx1
  wire :fac_fpx_mulscc_fx1
  wire :fac_fpx_saverestore_fx1
  wire :fac_fgx_pdist_fx1
  wire :fac_fgx_popc_fx2
  wire :fac_fgx_mvcond_fx2
  wire :fac_fgx_mvucond_fx2
  wire :fac_fgx_abs_fx2
  wire :fac_fgx_neg_fx2
  wire :fac_fpx_nv_vld_fx1
  wire :fac_fpx_of_vld_fx1
  wire :fac_fpx_uf_vld_fx1
  wire :fac_fpx_dz_vld_fx1
  wire :fac_fpx_nx_vld_fx1
  wire :fac_fpx_unfin_vld_fx1
  wire :fac_fgx_instr_fx4
  wire :fac_w1_vld_fx1, width: 2
  wire :fac_w1_odd32b_fx1
  wire :fac_opf_fx2, width: 4
  wire :fac_fgx_siam_fx2
  wire :fac_fsr_store_fx2
  wire :fac_gsr_asr_tid_fx2, width: 3
  wire :fac_rng_wr_gsr_3f
  wire :fac_gsr_w_vld_fx2, width: 2
  wire :fac_dec_valid_noflush_fx5
  wire :fac_exu_src_e
  wire :coreon_clken
  wire :fpc_fcc_vld_fx5, width: 4
  wire :fpc_stfsr_en_fx3to5
  wire :fic_mulscc_iccz_fx4
  wire :fic_mulscc_xccz_fx4
  wire :fic_convert_sticky_fx4
  wire :fic_fxtod_sticky_fx4
  wire :fic_ftoi_nx_fx4
  wire :fic_ftox_nx_fx4
  wire :fic_bzf31msb_fx2
  wire :fic_bzf32lsb_fx2
  wire :fic_bof22msb_fx2
  wire :fpc_lzd_override_fx4
  wire :fpc_sp_source_fx3
  wire :fdc_flt_inexact
  wire :fdc_xicc_z_early, width: 2
  wire :fdc_icc_v_early
  wire :fdc_dec_exp_early
  wire :fpc_pre_div_flush_fx2
  wire :fpc_div_default_res_fx2
  wire :fdd_pte_cla_early_b63
  wire :fec_cecc_fx2
  wire :fec_uecc_fx2
  wire :fpc_frf_store_vld_fx1
  wire :fpc_gsr0_mask_sel_fx3, width: 2
  wire :fpc_gsr1_mask_sel_fx3, width: 2
  wire :fpc_gsr2_mask_sel_fx3, width: 2
  wire :fpc_gsr3_mask_sel_fx3, width: 2
  wire :fpc_gsr4_mask_sel_fx3, width: 2
  wire :fpc_gsr5_mask_sel_fx3, width: 2
  wire :fpc_gsr6_mask_sel_fx3, width: 2
  wire :fpc_gsr7_mask_sel_fx3, width: 2
  wire :fpc_gsr_scale_fx4, width: 5
  wire :fpc_gsr_align_fx4, width: 3
  wire :fpc_gsr_asr_11bits_fx4, width: 11
  wire :fgd_rngl_cdbus_3f, width: 63
  wire :vis_clken
  wire :fac_fgx_logical_fx2
  wire :fac_fgx_expand_fx2
  wire :fac_fgx_merge_fx2
  wire :fac_fgx_align_fx2
  wire :fac_fgx_shuffle_fx2
  wire :fac_fgx_pack16_fx2
  wire :fac_fgx_pack32_fx2
  wire :fac_fgx_packfix_fx2
  wire :fac_fgx_pack_sel_fx2
  wire :fac_tid_fx2, width: 3
  wire :fac_rng_fprs, width: 3
  wire :fac_rng_rd_fprs_4f
  wire :fac_rng_rd_gsr_4f
  wire :fec_r1_ecc_fx1, width: 14
  wire :fac_rng_rd_ecc_4f
  wire :fac_rng_rd_or_wr_3f
  wire :asi_clken
  wire :fgd_gsr_asr_mask_fx4_b31
  wire :fdc_asign_lth
  wire :fdc_bsign_lth
  wire :fdc_bsign_lth_
  wire :fdc_pe_cycle3
  wire :fdc_pe_cmux_sel
  wire :fdc_pe_smux_sel, width: 3
  wire :fdc_pe_xsht_ctl, width: 6
  wire :fdc_ie_fsqrt_valid_even
  wire :fdc_ie_fsqrt_valid_even_
  wire :fdc_ie_fsqrt_valid_odd
  wire :fdc_ie_fsqrt_valid_odd_
  wire :fdc_ie_rmux_sel, width: 5
  wire :fdc_ie_dmux_sel, width: 3
  wire :fdc_flt_increment
  wire :fdc_pte_clasel, width: 2
  wire :fdc_pte_csa_cin
  wire :fdc_pte_cycle2
  wire :fdc_emin_lth
  wire :fdc_pte_qsel, width: 3
  wire :fdc_pte_stall_
  wire :fdc_flt_round, width: 2
  wire :fdc_idiv_ctl, width: 5
  wire :fdc_fdx_cin_in
  wire :fdc_qsel00, width: 3
  wire :fdc_qsel1, width: 3
  wire :fdc_q_in, width: 2
  wire :fdc_qm1_in, width: 2
  wire :fdd_pe_clth, width: 64
  wire :fdd_cla_zero32_
  wire :fdd_cla_zero64_
  wire :fdd_fdx_din0
  wire :fdd_fdx_din1
  wire :fdd_fdx_cin64
  wire :fdd_fdq00_10_sum, width: 5
  wire :fdd_fdq00_10_carry, width: 5
  wire :fdd_fdq1p_sum, width: 4
  wire :fdd_fdq1p_carry, width: 4
  wire :fdd_fdq1n_sum, width: 4
  wire :fdd_fdq1n_carry, width: 4
  wire :fac_div_flush_fx3
  wire :fac_frf_r1_addr_e, width: 5
  wire :fac_aman_fmt_sel_e, width: 5
  wire :fac_bman_fmt_sel_e, width: 5
  wire :fac_fst_fmt_sel_fx1, width: 4
  wire :fac_fpd_addr_fb, width: 5
  wire :fac_w1_32b_fb
  wire :fac_fpd_32b_fb
  wire :fac_w1_odd32b_fb
  wire :fac_fpd_odd32b_fb
  wire :fac_fpd_tid_fb, width: 3
  wire :fac_fsr0_sel_fw, width: 6
  wire :fac_fsr1_sel_fw, width: 6
  wire :fac_fsr2_sel_fw, width: 6
  wire :fac_fsr3_sel_fw, width: 6
  wire :fac_fsr4_sel_fw, width: 6
  wire :fac_fsr5_sel_fw, width: 6
  wire :fac_fsr6_sel_fw, width: 6
  wire :fac_fsr7_sel_fw, width: 6
  wire :fad_w2_addr_fw1_b4
  wire :fad_w2_tid_fw1, width: 3
  wire :fad_w2_vld_fw1, width: 2
  wire :fad_w1_tid_fw, width: 3
  wire :fad_w1_vld_fw, width: 2
  wire :fad_nombi_w2_result_fw, width: 64
  wire :fad_r1_byp_hit_fx1
  wire :fad_r2_byp_hit_fx1
  wire :fad_i_parity_2e_fx1
  wire :fad_i_parity_2o_fx1
  wire :fad_i_parity_1e_fx1
  wire :fad_i_parity_1o_fx1
  wire :fac_mbist_addr_1f, width: 8
  wire :fec_mbist_wdata_1f, width: 8
  wire :fec_mbist_wdata_3f, width: 8
  wire :fad_mbist_cmp64_fx1
  wire :fac_r1_vld_fx1, width: 2
  wire :fac_r2_vld_fx1, width: 2
  wire :fac_ecc_trap_en_fx1
  wire :rep_fad_rs1_fmt_fx1_rep0, width: 64
  wire :rep_fad_rs1_fmt_fx1_rep01, width: 64
  wire :rep_fad_rs2_fmt_fx1_rep0, width: 64
  wire :rep_fad_rs2_fmt_fx1_rep01, width: 64
  wire :rep_fad_rs2_fmt_fx1_rep1, width: 64
  wire :rep_fdd_result, width: 52
  wire :rep_fdd_result_rep0, width: 52
  wire :rep_fpe_rs2_fmt_fx1
  wire :rep_fac_div_control_fx1_rep0, width: 5
  wire :fpf_fad_fsr_tem_fx1_b4
  wire :fpf_fpf_w1_result_fb, width: 64
  wire :fpf_fgu_exu_result_fx5, width: 64
  wire :fpf_fpf_b_gteq_a_fx2, width: 4
  wire :fpf_fpf_b_eq_a_fx2, width: 4
  wire :fpf_fpf_ma_sum_fx4, width: 64
  wire :fpf_fpf_byte_unsure_x_sp_fx3, width: 2
  wire :fpf_fpf_byte_unsure_x_dp_fx3, width: 2
  wire :fpf_fpf_rs2_cmp_din_fx1, width: 64
  wire :fpf_fpf_man_se_byte_fx3_b38_32, width: 7
  wire :fpf_fpf_man_se_byte_fx3_b6_0, width: 7
  wire :fpf_fgu_cmp_fcc_fx3, width: 2
  wire :fpf_fgu_cmp_fcc_vld_fx3, width: 4
  wire :fpf_fpe_align_sel_fx2, width: 6
  wire :fpf_fpf_w1_synd_fb, width: 14
  wire :fpy_fgu_mul_result_fx5, width: 64
  wire :fpy_fpy_xicc_z_fx5, width: 2
  wire :fpe_fad_rs1_fx1, width: 40
  wire :fpe_fad_rs2_fx1, width: 40
  wire :fpe_fpc_ma_fmt_sel_fx4, width: 2
  wire :fpe_fpe_aux_eint_fx1, width: 12
  wire :fpe_fpe_rs1_fmt_fx1, width: 11
  wire :fpe_fpe_rs2_fmt_fx1, width: 11
  wire :fpe_fgu_mul_result_fx5_b63
  wire :fpe_fpe_exp_res_fb, width: 11
  wire :fpe_fpe_align_sel_fx2, width: 11
  wire :fpc_exu_fgu_gsr_m, width: 3
  wire :fpc_fgu_exu_icc_fx5, width: 4
  wire :fpc_fgu_exu_xcc_fx5, width: 2
  wire :fpc_fad_rs1_fx1, width: 49
  wire :fpc_fad_rs2_fx1, width: 49
  wire :fpc_fad_rs1_fmt_fx1_b62
  wire :fpc_fad_rs2_fmt_fx1_b62
  wire :fpc_fpc_w1_vld_fb, width: 2
  wire :fpc_fpc_fsr_w1_vld_fx5, width: 2
  wire :fpc_fpc_fsr_w1_result_fw, width: 12
  wire :fpc_fpc_fsr_w2_result_fw, width: 12
  wire :fpc_fpc_fpd_exp_res, width: 11
  wire :fpc_fpc_fpd_const_sel, width: 2
  wire :fpc_fpc_fcc_fw, width: 2
  wire :fpc_fpf_ma_sum_fx4, width: 55
  wire :fpc_fpc_result_sel_fx5, width: 6
  wire :fpc_fpc_ovf_if_rcout_fx5, width: 2
  wire :fpc_fpc_vis_cmp_result_fx5, width: 4
  wire :fpc_fpc_int_res_sel_fx4, width: 5
  wire :fpc_fpc_ma_fmt_sel_fx4, width: 5
  wire :fpc_fpc_int_sel_fx5, width: 4
  wire :fpc_fpc_fconst_sel_fx5, width: 5
  wire :fpc_fpc_mse_sel_fx2, width: 3
  wire :fpc_fpc_rd_mode_fx3, width: 2
  wire :fpc_fpc_i2f_sel_fx1, width: 2
  wire :fpc_fpc_eintx_sel_fx2, width: 4
  wire :fpc_fpc_eadjx_sel_fx2, width: 3
  wire :fpc_fac_opf_fx2, width: 3
  wire :fpc_fpc_fcc_vld_fx5, width: 4
  wire :fpc_fdd_result, width: 33
  wire :fpc_fgu_mul_result_fx5, width: 55
  wire :fpc_fpc_gsr0_mask_sel_fx3, width: 2
  wire :fpc_fpc_gsr1_mask_sel_fx3, width: 2
  wire :fpc_fpc_gsr2_mask_sel_fx3, width: 2
  wire :fpc_fpc_gsr3_mask_sel_fx3, width: 2
  wire :fpc_fpc_gsr4_mask_sel_fx3, width: 2
  wire :fpc_fpc_gsr5_mask_sel_fx3, width: 2
  wire :fpc_fpc_gsr6_mask_sel_fx3, width: 2
  wire :fpc_fpc_gsr7_mask_sel_fx3, width: 2
  wire :fpc_fpc_gsr_scale_fx4, width: 5
  wire :fpc_fpc_gsr_align_fx4, width: 3
  wire :fpc_fpc_gsr_asr_11bits_fx4, width: 11
  wire :fpc_in_rngl_cdbus, width: 28
  wire :fic_fic_norm_eadj_fx5, width: 6
  wire :fic_fic_i2f_align_sel_fx2, width: 6
  wire :fic_fpe_align_sel_fx2, width: 6
  wire :fic_fic_i2f_eadj_fx2, width: 6
  wire :fgd_fgd_rngl_cdbus_3f, width: 63
  wire :fgd_fgd_result_fx5, width: 64
  wire :fgd_in_rngl_cdbus, width: 64
  wire :fdd_fdd_result, width: 64
  wire :fdd_fdd_pe_clth, width: 64
  wire :fdd_fdd_fdq00_10_sum, width: 5
  wire :fdd_fdd_fdq00_10_carry, width: 5
  wire :fdd_fdd_fdq1p_sum, width: 4
  wire :fdd_fdd_fdq1p_carry, width: 4
  wire :fdd_fdd_fdq1n_sum, width: 4
  wire :fdd_fdd_fdq1n_carry, width: 4
  wire :fdc_fdd_result, width: 55
  wire :fdc_fgu_idiv_stall, width: 2
  wire :fdc_fdc_xicc_z_early, width: 2
  wire :fdc_fdc_pe_smux_sel, width: 3
  wire :fdc_fdc_pe_xsht_ctl, width: 6
  wire :fdc_fdc_ie_rmux_sel, width: 5
  wire :fdc_fdc_ie_dmux_sel, width: 3
  wire :fdc_fdc_pte_clasel, width: 2
  wire :fdc_fdc_pte_qsel, width: 3
  wire :fdc_fdc_flt_round, width: 2
  wire :fdc_fdc_idiv_ctl, width: 5
  wire :fdc_fdc_qsel00, width: 3
  wire :fdc_fdc_qsel1, width: 3
  wire :fdc_fdc_q_in, width: 2
  wire :fdc_fdc_qm1_in, width: 2
  wire :fad_fgu_fld_fcc_fx3, width: 8
  wire :fad_fgu_lsu_fst_data_fx1, width: 64
  wire :fad_fad_w2_tid_fw1, width: 3
  wire :fad_fad_w2_vld_fw1, width: 2
  wire :fad_fad_gsr_imirnd_fx1, width: 3
  wire :fad_fad_w1_tid_fw, width: 3
  wire :fad_fad_w1_vld_fw, width: 2
  wire :fad_fad_w2_result_fw, width: 64
  wire :fad_fad_w2_addr_fw, width: 5
  wire :fad_fad_w2_tid_fw, width: 3
  wire :fad_fad_w2_vld_fw, width: 2
  wire :fad_fad_nombi_w2_result_fw, width: 64
  wire :fad_fad_rs1_fmt_fx1, width: 64
  wire :fad_fad_rs2_fmt_fx1, width: 64
  wire :fad_fad_rs1_fx1, width: 64
  wire :fad_fad_rs2_fx1, width: 64
  wire :fad_fad_fsr_rd_fx1, width: 2
  wire :fad_fad_fsr_tem_fx1, width: 5
  wire :fad_fgu_rngl_cdbus, width: 63
  wire :fac_fgu_cmp_fcc_tid_fx2, width: 3
  wire :fac_fgu_fld_fcc_vld_fx3, width: 2
  wire :fac_fgu_fprs_fef, width: 8
  wire :fac_fgu_divide_completion, width: 8
  wire :fac_fgu_fpx_trap_tid_fw, width: 3
  wire :fac_fgu_fpd_trap_tid_fw, width: 3
  wire :fac_fac_fpx_itype_fx1, width: 3
  wire :fac_fac_fpx_dtype_fx1, width: 3
  wire :fac_fac_fpx_stype_fx1, width: 2
  wire :fac_fac_w1_vld_fx1, width: 2
  wire :fac_fac_gsr_w_vld_fx2, width: 2
  wire :fac_fac_opf_fx2, width: 4
  wire :fac_fac_gsr_asr_tid_fx2, width: 3
  wire :fac_fac_tid_fx2, width: 3
  wire :fac_fac_rng_fprs, width: 3
  wire :fac_fac_frf_r1_addr_e, width: 5
  wire :fac_fac_tid_e, width: 3
  wire :fac_fac_aman_fmt_sel_e, width: 5
  wire :fac_fac_bman_fmt_sel_e, width: 5
  wire :fac_fac_fst_fmt_sel_fx1, width: 4
  wire :fac_fac_w1_addr_fb, width: 5
  wire :fac_fac_fpd_addr_fb, width: 5
  wire :fac_fac_w1_tid_fb, width: 3
  wire :fac_fac_fpd_tid_fb, width: 3
  wire :fac_fac_fsr0_sel_fw, width: 6
  wire :fac_fac_fsr1_sel_fw, width: 6
  wire :fac_fac_fsr2_sel_fw, width: 6
  wire :fac_fac_fsr3_sel_fw, width: 6
  wire :fac_fac_fsr4_sel_fw, width: 6
  wire :fac_fac_fsr5_sel_fw, width: 6
  wire :fac_fac_fsr6_sel_fw, width: 6
  wire :fac_fac_fsr7_sel_fw, width: 6
  wire :fac_fac_pre_fcc_vld_fx2, width: 4
  wire :fac_fac_rs2_rotate_sel_e, width: 5
  wire :fac_fac_i2f_sel_e, width: 2
  wire :fac_fac_rs1_sel_fx1, width: 5
  wire :fac_fac_rs2_sel_fx1, width: 4
  wire :fac_fac_8x16_rnd_fx3, width: 2
  wire :fac_fac_scff_sel_fx3, width: 4
  wire :fac_fac_accum_sel_fx3, width: 7
  wire :fac_fac_result_sel_fx4, width: 6
  wire :fac_fac_div_control_fx1, width: 5
  wire :fac_fac_aexp_fmt_sel_e, width: 10
  wire :fac_fac_bexp_fmt_sel_e, width: 8
  wire :fac_fgu_result_tid_fx5, width: 2
  wire :fac_fgu_irf_w_addr_fx5, width: 5
  wire :fac_fgu_exu_w_vld_fx5, width: 2
  wire :fac_fac_r1_vld_fx1, width: 2
  wire :fac_fac_r2_vld_fx1, width: 2
  wire :fac_fac_tid_d, width: 3
  wire :fac_fac_frf_r1_addr_d, width: 5
  wire :fac_fac_mbist_addr_1f, width: 8
  wire :fac_fgu_rngl_cdbus_b64
  wire :fac_fgu_rngl_cdbus_b63
  wire :fec_fec_w1_ecc_inject_fb, width: 7
  wire :fec_fec_w2_synd_fw, width: 14
  wire :fec_fec_r1_ecc_fx1, width: 14
  wire :fec_fec_mbist_wdata_1f, width: 8
  wire :fec_fec_mbist_wdata_3f, width: 8
  wire :fec_fgu_ecc_addr_fx2, width: 6
  wire :fec_fgu_ecc_check_fx2, width: 14
  wire :frf_frf_r1_data, width: 64
  wire :frf_frf_r1_ecc, width: 14
  wire :frf_frf_r2_data, width: 64
  wire :frf_frf_r2_ecc, width: 14
  wire :frf_pce

  instance :rep, FguRepDp
  port :fad_rs1_fmt_fx1 => [:rep, :fad_rs1_fmt_fx1]
  port :fad_rs2_fmt_fx1 => [:rep, :fad_rs2_fmt_fx1]
  port [:rep, :fad_rs1_fmt_fx1_rep0] => :rep_fad_rs1_fmt_fx1_rep0
  port [:rep, :fad_rs1_fmt_fx1_rep01] => :rep_fad_rs1_fmt_fx1_rep01
  port [:rep, :fad_rs2_fmt_fx1_rep0] => :rep_fad_rs2_fmt_fx1_rep0
  port [:rep, :fad_rs2_fmt_fx1_rep01] => :rep_fad_rs2_fmt_fx1_rep01
  port [:rep, :fad_rs2_fmt_fx1_rep1] => :rep_fad_rs2_fmt_fx1_rep1
  port :rep_fdd_result => [:rep, :fdd_result]
  port [:rep, :fdd_result_rep0] => :rep_fdd_result_rep0
  port :fpf_hi_bof_fx1 => [:rep, :fpf_hi_bof_fx1]
  port :fpf_lo_bof_fx1 => [:rep, :fpf_lo_bof_fx1]
  port [:rep, :fpf_hi_bof_fx1_rep0] => :fpf_hi_bof_fx1_rep0
  port [:rep, :fpf_lo_bof_fx1_rep0] => :fpf_lo_bof_fx1_rep0
  port :rep_fpe_rs2_fmt_fx1 => [:rep, :fpe_rs2_fmt_fx1]
  port [:rep, :fpe_rs2_fmt_fx1_b0_rep0] => :fpe_rs2_fmt_fx1_b0_rep0
  port :mul_clken => [:rep, :mul_clken]
  port :div_clken => [:rep, :div_clken]
  port [:rep, :mul_clken_rep0] => :mul_clken_rep0
  port [:rep, :mul_clken_rep01] => :mul_clken_rep01
  port [:rep, :div_clken_rep0] => :div_clken_rep0
  port :fac_div_valid_fx1 => [:rep, :fac_div_valid_fx1]
  port :fac_divq_valid_fx1 => [:rep, :fac_divq_valid_fx1]
  port :fac_div_control_fx1 => [:rep, :fac_div_control_fx1]
  port [:rep, :fac_div_valid_fx1_rep0] => :fac_div_valid_fx1_rep0
  port [:rep, :fac_divq_valid_fx1_rep0] => :fac_divq_valid_fx1_rep0
  port [:rep, :fac_div_control_fx1_rep0] => :rep_fac_div_control_fx1_rep0
  port :fdc_finish_int_early => [:rep, :fdc_finish_int_early]
  port :fdc_finish_fltd_early => [:rep, :fdc_finish_fltd_early]
  port :fdc_finish_flts_early => [:rep, :fdc_finish_flts_early]
  port [:rep, :fdc_finish_int_early_rep0] => :fdc_finish_int_early_rep0
  port [:rep, :fdc_finish_fltd_early_rep0] => :fdc_finish_fltd_early_rep0
  port [:rep, :fdc_finish_flts_early_rep0] => :fdc_finish_flts_early_rep0

  instance :fpf, FguFpfDp
  port :fad_rs1_fmt_fx1 => [:fpf, :fad_rs1_fmt_fx1]
  port :fad_rs2_fmt_fx1 => [:fpf, :fad_rs2_fmt_fx1]
  port :fad_rs1_fx1 => [:fpf, :fad_rs1_fx1]
  port :fad_rs2_fx1 => [:fpf, :fad_rs2_fx1]
  port :fad_r1_odd32b_fx1 => [:fpf, :fad_r1_odd32b_fx1]
  port :fpf_fad_fsr_tem_fx1_b4 => [:fpf, :fad_fsr_tem_fx1_b4]
  port [:fpf, :fpf_w1_result_fb] => :fpf_fpf_w1_result_fb
  port [:fpf, :fgu_exu_result_fx5] => :fpf_fgu_exu_result_fx5
  port :fgd_result_fx5 => [:fpf, :fgd_result_fx5]
  port :fpc_int_res_sel_fx4 => [:fpf, :fpc_int_res_sel_fx4]
  port :fpc_vis_cmp_result_fx5 => [:fpf, :fpc_vis_cmp_result_fx5]
  port :fpc_result_sel_fx5 => [:fpf, :fpc_result_sel_fx5]
  port :fpc_ovf_if_rcout_fx5 => [:fpf, :fpc_ovf_if_rcout_fx5]
  port :fpc_ma_fmt_sel_fx4 => [:fpf, :fpc_ma_fmt_sel_fx4]
  port :fpc_int_sel_fx5 => [:fpf, :fpc_int_sel_fx5]
  port :fpc_fconst_sel_fx5 => [:fpf, :fpc_fconst_sel_fx5]
  port :fpc_fp_cin00_fx2 => [:fpf, :fpc_fp_cin00_fx2]
  port :fpc_cin00_fx2 => [:fpf, :fpc_cin00_fx2]
  port :fpc_cin16_48_fx2 => [:fpf, :fpc_cin16_48_fx2]
  port :fpc_cin32_fx2 => [:fpf, :fpc_cin32_fx2]
  port :fpc_prop16_48_fx2 => [:fpf, :fpc_prop16_48_fx2]
  port :fpc_prop32_fx2 => [:fpf, :fpc_prop32_fx2]
  port :fpc_mle_sel_fx2 => [:fpf, :fpc_mle_sel_fx2]
  port :fpc_mse_sel_fx2 => [:fpf, :fpc_mse_sel_fx2]
  port :fpc_sign_fx5 => [:fpf, :fpc_sign_fx5]
  port :fpc_sign_fb => [:fpf, :fpc_sign_fb]
  port :fpc_sp_dest_fx4 => [:fpf, :fpc_sp_dest_fx4]
  port :fpc_fadd_eac_enable_fx2 => [:fpf, :fpc_fadd_eac_enable_fx2]
  port :fpc_i2f_sel_fx1 => [:fpf, :fpc_i2f_sel_fx1]
  port :fpc_rinc_sel_fx5 => [:fpf, :fpc_rinc_sel_fx5]
  port :fpc_qthenan_fx4 => [:fpf, :fpc_qthenan_fx4]
  port :fpc_den2nor_sp_fb => [:fpf, :fpc_den2nor_sp_fb]
  port :fpc_den2nor_dp_fb => [:fpf, :fpc_den2nor_dp_fb]
  port [:fpf, :fpf_b_gteq_a_fx2] => :fpf_fpf_b_gteq_a_fx2
  port [:fpf, :fpf_b_eq_a_fx2] => :fpf_fpf_b_eq_a_fx2
  port [:fpf, :fpf_hi_aof_fx1] => :fpf_hi_aof_fx1
  port [:fpf, :fpf_hi_bof_fx1] => :fpf_hi_bof_fx1
  port [:fpf, :fpf_lo_aof_fx1] => :fpf_lo_aof_fx1
  port [:fpf, :fpf_lo_bof_fx1] => :fpf_lo_bof_fx1
  port [:fpf, :fpf_azf0_fx1] => :fpf_azf0_fx1
  port [:fpf, :fpf_bzf0_fx1] => :fpf_bzf0_fx1
  port [:fpf, :fpf_aoe0_fx1] => :fpf_aoe0_fx1
  port [:fpf, :fpf_boe0_fx1] => :fpf_boe0_fx1
  port [:fpf, :fpf_aze0_fx1] => :fpf_aze0_fx1
  port [:fpf, :fpf_bze0_fx1] => :fpf_bze0_fx1
  port [:fpf, :fpf_ma_sum_fx4] => :fpf_fpf_ma_sum_fx4
  port [:fpf, :fpf_ma_cout_fx4] => :fpf_ma_cout_fx4
  port [:fpf, :fpf_cmp_swap_blta_fx2] => :fpf_cmp_swap_blta_fx2
  port [:fpf, :fpf_align_sticky_fx4_l] => :fpf_align_sticky_fx4_l
  port [:fpf, :fpf_byte_unsure_x_sp_fx3] => :fpf_fpf_byte_unsure_x_sp_fx3
  port [:fpf, :fpf_byte_unsure_x_dp_fx3] => :fpf_fpf_byte_unsure_x_dp_fx3
  port :fic_norm_eadj_fx5 => [:fpf, :fic_norm_eadj_fx5]
  port :fic_i2f_align_sel_fx2 => [:fpf, :fic_i2f_align_sel_fx2]
  port [:fpf, :fpf_rs2_cmp_din_fx1] => :fpf_fpf_rs2_cmp_din_fx1
  port [:fpf, :fpf_man_se_byte_fx3_b38_32] => :fpf_fpf_man_se_byte_fx3_b38_32
  port [:fpf, :fpf_man_se_byte_fx3_b6_0] => :fpf_fpf_man_se_byte_fx3_b6_0
  port [:fpf, :fgu_cmp_fcc_fx3] => :fpf_fgu_cmp_fcc_fx3
  port [:fpf, :fgu_cmp_fcc_vld_fx3] => :fpf_fgu_cmp_fcc_vld_fx3
  port :fac_tlu_flush_fx3 => [:fpf, :fac_tlu_flush_fx3]
  port :fac_fpx_sp_dest_fx1 => [:fpf, :fac_fpx_sp_dest_fx1]
  port :fac_fpx_sp_src_fx1 => [:fpf, :fac_fpx_sp_src_fx1]
  port :fac_pre_fcc_vld_fx2 => [:fpf, :fac_pre_fcc_vld_fx2]
  port :fac_fcmpe_fx1 => [:fpf, :fac_fcmpe_fx1]
  port :fac_rs2_rotate_sel_e => [:fpf, :fac_rs2_rotate_sel_e]
  port :fac_i2f_sel_e => [:fpf, :fac_i2f_sel_e]
  port :fac_force_swap_blta_fx1 => [:fpf, :fac_force_swap_blta_fx1]
  port :fac_force_noswap_blta_fx1 => [:fpf, :fac_force_noswap_blta_fx1]
  port :main_clken => [:fpf, :main_clken]
  port :fgu_mul_result_fx5 => [:fpf, :fgu_mul_result_fx5]
  port :fpy_fp_result_fx4_b63 => [:fpf, :fpy_fp_result_fx4_b63]
  port :fdc_finish_int_early => [:fpf, :fdc_finish_int_early]
  port :fdd_result => [:fpf, :fdd_result]
  port [:fpf, :fpf_sa_xor_sb_fx1] => :fpf_sa_xor_sb_fx1
  port :fpe_exp_res_fb => [:fpf, :fpe_exp_res_fb]
  port :fpf_fpe_align_sel_fx2 => [:fpf, :fpe_align_sel_fx2]
  port [:fpf, :fpf_rcout_fx5] => :fpf_rcout_fx5
  port [:fpf, :fpf_rcout_fb] => :fpf_rcout_fb
  port [:fpf, :fpf_implied_bit_fx5] => :fpf_implied_bit_fx5
  port :fec_w1_ecc_inject_fb => [:fpf, :fec_w1_ecc_inject_fb]
  port [:fpf, :fpf_w1_synd_fb] => :fpf_fpf_w1_synd_fb
  port :l2clk => [:fpf, :l2clk]
  port :fpf_scanin => [:fpf, :scan_in]
  port :tcu_pce_ov => [:fpf, :tcu_pce_ov]
  port :spc_aclk => [:fpf, :spc_aclk]
  port :spc_bclk => [:fpf, :spc_bclk]
  port :tcu_dectest => [:fpf, :tcu_dectest]
  port :tcu_muxtest => [:fpf, :tcu_muxtest]
  port :tcu_scan_en => [:fpf, :tcu_scan_en]
  port [:fpf, :scan_out] => :fpf_scanout

  instance :fpy, FguFpyDp
  port :l2clk => [:fpy, :l2clk]
  port :fpy_scanin => [:fpy, :scan_in]
  port :tcu_pce_ov => [:fpy, :tcu_pce_ov]
  port :spc_aclk => [:fpy, :spc_aclk]
  port :spc_bclk => [:fpy, :spc_bclk]
  port :tcu_scan_en => [:fpy, :tcu_scan_en]
  port :tcu_dectest => [:fpy, :tcu_dectest]
  port :tcu_muxtest => [:fpy, :tcu_muxtest]
  port [:fpy, :scan_out] => :fpy_scanout
  port :mul_clken_rep0 => [:fpy, :mul_clken_rep0]
  port :mul_clken_rep01 => [:fpy, :mul_clken_rep01]
  port :spu_fgu_rs1_e => [:fpy, :spu_fgu_rs1_e]
  port :spu_fgu_rs2_e => [:fpy, :spu_fgu_rs2_e]
  port :fad_rs1_fmt_fx1_rep0 => [:fpy, :fad_rs1_fmt_fx1_rep0]
  port :fad_rs2_fmt_fx1_rep0 => [:fpy, :fad_rs2_fmt_fx1_rep0]
  port :fad_rs2_fmt_fx1_rep1 => [:fpy, :fad_rs2_fmt_fx1_rep1]
  port :fac_xr_mode_fx1 => [:fpy, :fac_xr_mode_fx1]
  port :fac_rs1_sel_fx1 => [:fpy, :fac_rs1_sel_fx1]
  port :fac_rs2_sel_fx1 => [:fpy, :fac_rs2_sel_fx1]
  port :fac_8x16_rnd_fx3 => [:fpy, :fac_8x16_rnd_fx3]
  port :fac_scff_sel_fx3 => [:fpy, :fac_scff_sel_fx3]
  port :fac_accum_sel_fx3 => [:fpy, :fac_accum_sel_fx3]
  port :fac_result_sel_fx4 => [:fpy, :fac_result_sel_fx4]
  port :fac_ma_result_en_fx4 => [:fpy, :fac_ma_result_en_fx4]
  port [:fpy, :fgu_mul_result_fx5] => :fpy_fgu_mul_result_fx5
  port [:fpy, :fpy_sticky_dp_fx5] => :fpy_sticky_dp_fx5
  port [:fpy, :fpy_sticky_sp_fx5] => :fpy_sticky_sp_fx5
  port [:fpy, :fpy_fp_result_fx4_b63] => :fpy_fp_result_fx4_b63
  port [:fpy, :fpy_xicc_z_fx5] => :fpy_fpy_xicc_z_fx5
  port [:fpy, :fgu_accum_b0_fx5] => :fgu_accum_b0_fx5

  instance :fpe, FguFpeDp
  port :fpe_fad_rs1_fx1 => [:fpe, :fad_rs1_fx1]
  port :fpe_fad_rs2_fx1 => [:fpe, :fad_rs2_fx1]
  port :fac_aexp_fmt_sel_e => [:fpe, :fac_aexp_fmt_sel_e]
  port :fac_bexp_fmt_sel_e => [:fpe, :fac_bexp_fmt_sel_e]
  port :fac_aux_cin_fx1 => [:fpe, :fac_aux_cin_fx1]
  port :main_clken => [:fpe, :main_clken]
  port :fpc_exp_sel_mul_fx5 => [:fpe, :fpc_exp_sel_mul_fx5]
  port :fpc_eintx_sel_fx2 => [:fpe, :fpc_eintx_sel_fx2]
  port :fpc_eadjx_sel_fx2 => [:fpe, :fpc_eadjx_sel_fx2]
  port :fpe_fpc_ma_fmt_sel_fx4 => [:fpe, :fpc_ma_fmt_sel_fx4]
  port :fpc_rinc_sel_fx5 => [:fpe, :fpc_rinc_sel_fx5]
  port :fpc_q_rinc_sel_fx5 => [:fpe, :fpc_q_rinc_sel_fx5]
  port [:fpe, :fpe_aux_rs2_fmt_fx1_b0] => :fpe_aux_rs2_fmt_fx1_b0
  port [:fpe, :fpe_aux_eint_fx1] => :fpe_fpe_aux_eint_fx1
  port [:fpe, :fpe_rs1_fmt_fx1] => :fpe_fpe_rs1_fmt_fx1
  port [:fpe, :fpe_rs2_fmt_fx1] => :fpe_fpe_rs2_fmt_fx1
  port [:fpe, :fpe_einty_adj_cout_fx5] => :fpe_einty_adj_cout_fx5
  port [:fpe, :fpe_einty_eq_eadj_fx5] => :fpe_einty_eq_eadj_fx5
  port :fpe_fgu_mul_result_fx5_b63 => [:fpe, :fgu_mul_result_fx5_b63]
  port :fpf_rcout_fx5 => [:fpe, :fpf_rcout_fx5]
  port [:fpe, :fpe_exp_res_fb] => :fpe_fpe_exp_res_fb
  port [:fpe, :fpe_align_sel_fx2] => :fpe_fpe_align_sel_fx2
  port :fic_i2f_eadj_fx2 => [:fpe, :fic_i2f_eadj_fx2]
  port :fic_norm_eadj_fx5 => [:fpe, :fic_norm_eadj_fx5]
  port :l2clk => [:fpe, :l2clk]
  port :fpe_scanin => [:fpe, :scan_in]
  port :tcu_pce_ov => [:fpe, :tcu_pce_ov]
  port :spc_aclk => [:fpe, :spc_aclk]
  port :spc_bclk => [:fpe, :spc_bclk]
  port :tcu_dectest => [:fpe, :tcu_dectest]
  port :tcu_muxtest => [:fpe, :tcu_muxtest]
  port :tcu_scan_en => [:fpe, :tcu_scan_en]
  port [:fpe, :scan_out] => :fpe_scanout

  instance :fpc, FguFpcCtl
  port [:fpc, :fpc_fpd_ieee_trap_fb] => :fpc_fpd_ieee_trap_fb
  port [:fpc, :fpc_fpx_unfin_fb] => :fpc_fpx_unfin_fb
  port [:fpc, :fpc_fpd_unfin_fb] => :fpc_fpd_unfin_fb
  port [:fpc, :fgu_fpx_ieee_trap_fw] => :fgu_fpx_ieee_trap_fw
  port [:fpc, :fgu_fpd_ieee_trap_fw] => :fgu_fpd_ieee_trap_fw
  port [:fpc, :fgu_fpx_unfin_fw] => :fgu_fpx_unfin_fw
  port [:fpc, :fgu_fpd_unfin_fw] => :fgu_fpd_unfin_fw
  port [:fpc, :fgu_fpd_idiv0_trap_fw] => :fgu_fpd_idiv0_trap_fw
  port [:fpc, :fgu_predict_fx2] => :fgu_predict_fx2
  port :lsu_fgu_exception_w => [:fpc, :lsu_fgu_exception_w]
  port :lsu_block_store_m => [:fpc, :lsu_block_store_m]
  port :exu_fgu_flush_m => [:fpc, :exu_fgu_flush_m]
  port :fpc_exu_fgu_gsr_m => [:fpc, :exu_fgu_gsr_m]
  port [:fpc, :fgu_exu_icc_fx5] => :fpc_fgu_exu_icc_fx5
  port [:fpc, :fgu_exu_xcc_fx5] => :fpc_fgu_exu_xcc_fx5
  port :fpc_fad_rs1_fx1 => [:fpc, :fad_rs1_fx1]
  port :fpc_fad_rs2_fx1 => [:fpc, :fad_rs2_fx1]
  port :fad_fsr_rd_fx1 => [:fpc, :fad_fsr_rd_fx1]
  port :fad_fsr_tem_fx1 => [:fpc, :fad_fsr_tem_fx1]
  port :fad_fsr_ns_fx1 => [:fpc, :fad_fsr_ns_fx1]
  port :fpc_fad_rs1_fmt_fx1_b62 => [:fpc, :fad_rs1_fmt_fx1_b62]
  port :fpc_fad_rs2_fmt_fx1_b62 => [:fpc, :fad_rs2_fmt_fx1_b62]
  port :fad_gsr_imirnd_fx1 => [:fpc, :fad_gsr_imirnd_fx1]
  port [:fpc, :fpc_w1_vld_fb] => :fpc_fpc_w1_vld_fb
  port [:fpc, :fpc_w1_ul_vld_fb] => :fpc_w1_ul_vld_fb
  port [:fpc, :fpc_fsr_w1_vld_fx5] => :fpc_fpc_fsr_w1_vld_fx5
  port [:fpc, :fpc_fsr_w1_result_fw] => :fpc_fpc_fsr_w1_result_fw
  port [:fpc, :fpc_fsr_w2_result_fw] => :fpc_fpc_fsr_w2_result_fw
  port [:fpc, :fpc_fpd_exp_res] => :fpc_fpc_fpd_exp_res
  port [:fpc, :fpc_fpd_sign_res] => :fpc_fpd_sign_res
  port [:fpc, :fpc_fpd_const_sel] => :fpc_fpc_fpd_const_sel
  port [:fpc, :fpc_fcc_fw] => :fpc_fpc_fcc_fw
  port :fpf_b_gteq_a_fx2 => [:fpc, :fpf_b_gteq_a_fx2]
  port :fpf_b_eq_a_fx2 => [:fpc, :fpf_b_eq_a_fx2]
  port :fgu_cmp_fcc_fx3 => [:fpc, :fgu_cmp_fcc_fx3]
  port :fgu_cmp_fcc_vld_fx3 => [:fpc, :fgu_cmp_fcc_vld_fx3]
  port :fpf_hi_aof_fx1 => [:fpc, :fpf_hi_aof_fx1]
  port :fpf_lo_aof_fx1 => [:fpc, :fpf_lo_aof_fx1]
  port :fpf_azf0_fx1 => [:fpc, :fpf_azf_fx1]
  port :fpf_bzf0_fx1 => [:fpc, :fpf_bzf_fx1]
  port :fpf_aoe0_fx1 => [:fpc, :fpf_aoe_fx1]
  port :fpf_boe0_fx1 => [:fpc, :fpf_boe_fx1]
  port :fpf_aze0_fx1 => [:fpc, :fpf_aze_fx1]
  port :fpf_bze0_fx1 => [:fpc, :fpf_bze_fx1]
  port :fpc_fpf_ma_sum_fx4 => [:fpc, :fpf_ma_sum_fx4]
  port :fpf_ma_cout_fx4 => [:fpc, :fpf_ma_cout_fx4]
  port :fpf_cmp_swap_blta_fx2 => [:fpc, :fpf_cmp_swap_blta_fx2]
  port :fpf_align_sticky_fx4_l => [:fpc, :fpf_align_sticky_fx4_l]
  port :fpf_byte_unsure_x_sp_fx3 => [:fpc, :fpf_byte_unsure_x_sp_fx3]
  port :fpf_byte_unsure_x_dp_fx3 => [:fpc, :fpf_byte_unsure_x_dp_fx3]
  port :fpf_rcout_fb => [:fpc, :fpf_rcout_fb]
  port :fpf_implied_bit_fx5 => [:fpc, :fpf_implied_bit_fx5]
  port [:fpc, :fpc_result_sel_fx5] => :fpc_fpc_result_sel_fx5
  port [:fpc, :fpc_ovf_if_rcout_fx5] => :fpc_fpc_ovf_if_rcout_fx5
  port [:fpc, :fpc_vis_cmp_result_fx5] => :fpc_fpc_vis_cmp_result_fx5
  port [:fpc, :fpc_int_res_sel_fx4] => :fpc_fpc_int_res_sel_fx4
  port [:fpc, :fpc_ma_fmt_sel_fx4] => :fpc_fpc_ma_fmt_sel_fx4
  port [:fpc, :fpc_int_sel_fx5] => :fpc_fpc_int_sel_fx5
  port [:fpc, :fpc_fconst_sel_fx5] => :fpc_fpc_fconst_sel_fx5
  port [:fpc, :fpc_fp_cin00_fx2] => :fpc_fp_cin00_fx2
  port [:fpc, :fpc_cin00_fx2] => :fpc_cin00_fx2
  port [:fpc, :fpc_cin16_48_fx2] => :fpc_cin16_48_fx2
  port [:fpc, :fpc_cin32_fx2] => :fpc_cin32_fx2
  port [:fpc, :fpc_prop16_48_fx2] => :fpc_prop16_48_fx2
  port [:fpc, :fpc_prop32_fx2] => :fpc_prop32_fx2
  port [:fpc, :fpc_mle_sel_fx2] => :fpc_mle_sel_fx2
  port [:fpc, :fpc_mse_sel_fx2] => :fpc_fpc_mse_sel_fx2
  port [:fpc, :fpc_sign_fx5] => :fpc_sign_fx5
  port [:fpc, :fpc_sign_fb] => :fpc_sign_fb
  port [:fpc, :fpc_rd_mode_fx3] => :fpc_fpc_rd_mode_fx3
  port [:fpc, :fpc_emin_fx3] => :fpc_emin_fx3
  port [:fpc, :fpc_sp_dest_fx4] => :fpc_sp_dest_fx4
  port [:fpc, :fpc_fadd_eac_enable_fx2] => :fpc_fadd_eac_enable_fx2
  port [:fpc, :fpc_i2f_sel_fx1] => :fpc_fpc_i2f_sel_fx1
  port [:fpc, :fpc_rinc_sel_fx5] => :fpc_rinc_sel_fx5
  port [:fpc, :fpc_qthenan_fx4] => :fpc_qthenan_fx4
  port [:fpc, :fpc_den2nor_sp_fb] => :fpc_den2nor_sp_fb
  port [:fpc, :fpc_den2nor_dp_fb] => :fpc_den2nor_dp_fb
  port :fpe_aux_rs2_fmt_fx1_b0 => [:fpc, :fpe_aux_rs2_fmt_fx1_b0]
  port :fpe_aux_eint_fx1 => [:fpc, :fpe_aux_eint_fx1]
  port :fpe_align_sel_fx2 => [:fpc, :fpe_align_sel_fx2]
  port :fpe_rs1_fmt_fx1 => [:fpc, :fpe_rs1_fmt_fx1]
  port :fpe_rs2_fmt_fx1 => [:fpc, :fpe_rs2_fmt_fx1]
  port :fpe_einty_adj_cout_fx5 => [:fpc, :fpe_einty_adj_cout_fx5]
  port :fpe_einty_eq_eadj_fx5 => [:fpc, :fpe_einty_eq_eadj_fx5]
  port [:fpc, :fpc_exp_sel_mul_fx5] => :fpc_exp_sel_mul_fx5
  port [:fpc, :fpc_eintx_sel_fx2] => :fpc_fpc_eintx_sel_fx2
  port [:fpc, :fpc_eadjx_sel_fx2] => :fpc_fpc_eadjx_sel_fx2
  port [:fpc, :fpc_q_rinc_sel_fx5] => :fpc_q_rinc_sel_fx5
  port :fac_tlu_flush_fx3 => [:fpc, :fac_tlu_flush_fx3]
  port :fac_tid_e => [:fpc, :fac_tid_e]
  port :fac_dec_valid_fx1 => [:fpc, :fac_dec_valid_fx1]
  port :fac_fpx_itype_fx1 => [:fpc, :fac_fpx_itype_fx1]
  port :fac_fpx_dtype_fx1 => [:fpc, :fac_fpx_dtype_fx1]
  port :fac_fpx_stype_fx1 => [:fpc, :fac_fpx_stype_fx1]
  port :fac_fpx_sign_instr_fx1 => [:fpc, :fac_fpx_sign_instr_fx1]
  port :fac_fpx_rnd_trunc_fx1 => [:fpc, :fac_fpx_rnd_trunc_fx1]
  port :fac_fcmpe_fx1 => [:fpc, :fac_fcmpe_fx1]
  port :fac_fpx_mulscc_fx1 => [:fpc, :fac_fpx_mulscc_fx1]
  port :fac_fpx_saverestore_fx1 => [:fpc, :fac_fpx_saverestore_fx1]
  port :fac_fgx_pdist_fx1 => [:fpc, :fac_fgx_pdist_fx1]
  port :fac_fgx_popc_fx2 => [:fpc, :fac_fgx_popc_fx2]
  port :fac_fgx_mvcond_fx2 => [:fpc, :fac_fgx_mvcond_fx2]
  port :fac_fgx_mvucond_fx2 => [:fpc, :fac_fgx_mvucond_fx2]
  port :fac_fgx_abs_fx2 => [:fpc, :fac_fgx_abs_fx2]
  port :fac_fgx_neg_fx2 => [:fpc, :fac_fgx_neg_fx2]
  port :fac_fpx_nv_vld_fx1 => [:fpc, :fac_fpx_nv_vld_fx1]
  port :fac_fpx_of_vld_fx1 => [:fpc, :fac_fpx_of_vld_fx1]
  port :fac_fpx_uf_vld_fx1 => [:fpc, :fac_fpx_uf_vld_fx1]
  port :fac_fpx_dz_vld_fx1 => [:fpc, :fac_fpx_dz_vld_fx1]
  port :fac_fpx_nx_vld_fx1 => [:fpc, :fac_fpx_nx_vld_fx1]
  port :fac_fpx_unfin_vld_fx1 => [:fpc, :fac_fpx_unfin_vld_fx1]
  port :fac_fgx_instr_fx4 => [:fpc, :fac_fgx_instr_fx4]
  port :fac_w1_vld_fx1 => [:fpc, :fac_w1_vld_fx1]
  port :fac_w1_odd32b_fx1 => [:fpc, :fac_w1_odd32b_fx1]
  port :fpc_fac_opf_fx2 => [:fpc, :fac_opf_fx2]
  port :fac_fgx_siam_fx2 => [:fpc, :fac_fgx_siam_fx2]
  port :fac_div_valid_fx1 => [:fpc, :fac_div_valid_fx1]
  port :fac_divq_valid_fx1 => [:fpc, :fac_divq_valid_fx1]
  port :fac_fsr_store_fx2 => [:fpc, :fac_fsr_store_fx2]
  port :fac_gsr_asr_tid_fx2 => [:fpc, :fac_gsr_asr_tid_fx2]
  port :fac_rng_wr_gsr_3f => [:fpc, :fac_rng_wr_gsr_3f]
  port :fac_gsr_w_vld_fx2 => [:fpc, :fac_gsr_w_vld_fx2]
  port :fac_dec_valid_noflush_fx5 => [:fpc, :fac_dec_valid_noflush_fx5]
  port :fac_exu_src_e => [:fpc, :fac_exu_src_e]
  port :main_clken0 => [:fpc, :main_clken]
  port :coreon_clken => [:fpc, :coreon_clken]
  port [:fpc, :fpc_fcc_vld_fx5] => :fpc_fpc_fcc_vld_fx5
  port [:fpc, :fpc_stfsr_en_fx3to5] => :fpc_stfsr_en_fx3to5
  port :fic_norm_eadj_fx5 => [:fpc, :fic_norm_eadj_fx5]
  port :fic_mulscc_iccz_fx4 => [:fpc, :fic_mulscc_iccz_fx4]
  port :fic_mulscc_xccz_fx4 => [:fpc, :fic_mulscc_xccz_fx4]
  port :fic_convert_sticky_fx4 => [:fpc, :fic_convert_sticky_fx4]
  port :fic_fxtod_sticky_fx4 => [:fpc, :fic_fxtod_sticky_fx4]
  port :fic_ftoi_nx_fx4 => [:fpc, :fic_ftoi_nx_fx4]
  port :fic_ftox_nx_fx4 => [:fpc, :fic_ftox_nx_fx4]
  port :fic_bzf31msb_fx2 => [:fpc, :fic_bzf31msb_fx2]
  port :fic_bzf32lsb_fx2 => [:fpc, :fic_bzf32lsb_fx2]
  port :fic_bof22msb_fx2 => [:fpc, :fic_bof22msb_fx2]
  port [:fpc, :fpc_lzd_override_fx4] => :fpc_lzd_override_fx4
  port [:fpc, :fpc_sp_source_fx3] => :fpc_sp_source_fx3
  port :fdc_finish_fltd_early_rep0 => [:fpc, :fdc_finish_fltd_early]
  port :fdc_finish_flts_early_rep0 => [:fpc, :fdc_finish_flts_early]
  port :fdc_finish_int_early_rep0 => [:fpc, :fdc_finish_int_early]
  port :fdc_flt_inexact => [:fpc, :fdc_flt_inexact]
  port :fdc_xicc_z_early => [:fpc, :fdc_xicc_z_early]
  port :fdc_icc_v_early => [:fpc, :fdc_icc_v_early]
  port :fdc_dec_exp_early => [:fpc, :fdc_dec_exp_early]
  port [:fpc, :fpc_pre_div_flush_fx2] => :fpc_pre_div_flush_fx2
  port [:fpc, :fpc_div_default_res_fx2] => :fpc_div_default_res_fx2
  port :fpc_fdd_result => [:fpc, :fdd_result]
  port :fdd_pte_cla_early_b63 => [:fpc, :fdd_pte_cla_early_b63]
  port :fpc_fgu_mul_result_fx5 => [:fpc, :fgu_mul_result_fx5]
  port :fpy_sticky_dp_fx5 => [:fpc, :fpy_sticky_dp_fx5]
  port :fpy_sticky_sp_fx5 => [:fpc, :fpy_sticky_sp_fx5]
  port :fpy_xicc_z_fx5 => [:fpc, :fpy_xicc_z_fx5]
  port :dec_frf_r1_odd32b_d => [:fpc, :dec_frf_r1_odd32b_d]
  port :dec_frf_r2_odd32b_d => [:fpc, :dec_frf_r2_odd32b_d]
  port :dec_flush_f1 => [:fpc, :dec_flush_f1]
  port :dec_flush_f2 => [:fpc, :dec_flush_f2]
  port :dec_fgu_fmov_vld_m => [:fpc, :dec_fgu_fmov_vld_m]
  port :dec_valid_e => [:fpc, :dec_valid_e]
  port :dec_frf_store_d => [:fpc, :dec_frf_store_d]
  port :fec_cecc_fx2 => [:fpc, :fec_cecc_fx2]
  port :fec_uecc_fx2 => [:fpc, :fec_uecc_fx2]
  port [:fpc, :fpc_frf_store_vld_fx1] => :fpc_frf_store_vld_fx1
  port [:fpc, :fpc_gsr0_mask_sel_fx3] => :fpc_fpc_gsr0_mask_sel_fx3
  port [:fpc, :fpc_gsr1_mask_sel_fx3] => :fpc_fpc_gsr1_mask_sel_fx3
  port [:fpc, :fpc_gsr2_mask_sel_fx3] => :fpc_fpc_gsr2_mask_sel_fx3
  port [:fpc, :fpc_gsr3_mask_sel_fx3] => :fpc_fpc_gsr3_mask_sel_fx3
  port [:fpc, :fpc_gsr4_mask_sel_fx3] => :fpc_fpc_gsr4_mask_sel_fx3
  port [:fpc, :fpc_gsr5_mask_sel_fx3] => :fpc_fpc_gsr5_mask_sel_fx3
  port [:fpc, :fpc_gsr6_mask_sel_fx3] => :fpc_fpc_gsr6_mask_sel_fx3
  port [:fpc, :fpc_gsr7_mask_sel_fx3] => :fpc_fpc_gsr7_mask_sel_fx3
  port [:fpc, :fpc_gsr_scale_fx4] => :fpc_fpc_gsr_scale_fx4
  port [:fpc, :fpc_gsr_align_fx4] => :fpc_fpc_gsr_align_fx4
  port [:fpc, :fpc_gsr_asr_11bits_fx4] => :fpc_fpc_gsr_asr_11bits_fx4
  port :l2clk => [:fpc, :l2clk]
  port :fpc_scanin => [:fpc, :scan_in]
  port :spc_aclk_wmr => [:fpc, :spc_aclk_wmr]
  port :fpc_wmr_scanin => [:fpc, :wmr_scan_in]
  port :tcu_pce_ov => [:fpc, :tcu_pce_ov]
  port :spc_aclk => [:fpc, :spc_aclk]
  port :spc_bclk => [:fpc, :spc_bclk]
  port :tcu_scan_en => [:fpc, :tcu_scan_en]
  port :mbi_run => [:fpc, :mbi_run]
  port :fpc_in_rngl_cdbus => [:fpc, :in_rngl_cdbus]
  port [:fpc, :scan_out] => :fpc_scanout
  port [:fpc, :wmr_scan_out] => :fpc_wmr_scanout

  instance :fic, FguFicCtl
  port :fpf_rs2_cmp_din_fx1 => [:fic, :fpf_rs2_cmp_din_fx1]
  port :fpf_ma_sum_fx4 => [:fic, :fpf_ma_sum_fx4]
  port :fpf_man_se_byte_fx3_b38_32 => [:fic, :fpf_man_se_byte_fx3_b38_32]
  port :fpf_man_se_byte_fx3_b6_0 => [:fic, :fpf_man_se_byte_fx3_b6_0]
  port [:fic, :fic_norm_eadj_fx5] => :fic_fic_norm_eadj_fx5
  port [:fic, :fic_i2f_align_sel_fx2] => :fic_fic_i2f_align_sel_fx2
  port :fic_fpe_align_sel_fx2 => [:fic, :fpe_align_sel_fx2]
  port [:fic, :fic_i2f_eadj_fx2] => :fic_fic_i2f_eadj_fx2
  port :fpc_lzd_override_fx4 => [:fic, :fpc_lzd_override_fx4]
  port :fpc_sp_source_fx3 => [:fic, :fpc_sp_source_fx3]
  port [:fic, :fic_mulscc_iccz_fx4] => :fic_mulscc_iccz_fx4
  port [:fic, :fic_mulscc_xccz_fx4] => :fic_mulscc_xccz_fx4
  port [:fic, :fic_convert_sticky_fx4] => :fic_convert_sticky_fx4
  port [:fic, :fic_fxtod_sticky_fx4] => :fic_fxtod_sticky_fx4
  port [:fic, :fic_ftoi_nx_fx4] => :fic_ftoi_nx_fx4
  port [:fic, :fic_ftox_nx_fx4] => :fic_ftox_nx_fx4
  port [:fic, :fic_bzf31msb_fx2] => :fic_bzf31msb_fx2
  port [:fic, :fic_bzf32lsb_fx2] => :fic_bzf32lsb_fx2
  port [:fic, :fic_bof22msb_fx2] => :fic_bof22msb_fx2
  port :main_clken => [:fic, :main_clken]
  port :l2clk => [:fic, :l2clk]
  port :fic_scanin => [:fic, :scan_in]
  port :tcu_pce_ov => [:fic, :tcu_pce_ov]
  port :spc_aclk => [:fic, :spc_aclk]
  port :spc_bclk => [:fic, :spc_bclk]
  port :tcu_scan_en => [:fic, :tcu_scan_en]
  port [:fic, :scan_out] => :fic_scanout

  instance :fgd, FguFgdDp
  port :fad_rs1_fmt_fx1 => [:fgd, :fad_rs1_fmt_fx1]
  port :fad_rs2_fmt_fx1 => [:fgd, :fad_rs2_fmt_fx1]
  port [:fgd, :fgd_rngl_cdbus_3f] => :fgd_fgd_rngl_cdbus_3f
  port [:fgd, :fgd_result_fx5] => :fgd_fgd_result_fx5
  port :vis_clken => [:fgd, :vis_clken]
  port :coreon_clken => [:fgd, :coreon_clken]
  port :fac_fgx_abs_fx2 => [:fgd, :fac_fgx_abs_fx2]
  port :fac_fgx_neg_fx2 => [:fgd, :fac_fgx_neg_fx2]
  port :fac_fgx_logical_fx2 => [:fgd, :fac_fgx_logical_fx2]
  port :fac_fgx_expand_fx2 => [:fgd, :fac_fgx_expand_fx2]
  port :fac_fgx_merge_fx2 => [:fgd, :fac_fgx_merge_fx2]
  port :fac_fgx_align_fx2 => [:fgd, :fac_fgx_align_fx2]
  port :fac_fgx_shuffle_fx2 => [:fgd, :fac_fgx_shuffle_fx2]
  port :fac_fgx_pack16_fx2 => [:fgd, :fac_fgx_pack16_fx2]
  port :fac_fgx_pack32_fx2 => [:fgd, :fac_fgx_pack32_fx2]
  port :fac_fgx_packfix_fx2 => [:fgd, :fac_fgx_packfix_fx2]
  port :fac_fgx_pdist_fx1 => [:fgd, :fac_fgx_pdist_fx1]
  port :fac_fgx_popc_fx2 => [:fgd, :fac_fgx_popc_fx2]
  port :fac_fgx_pack_sel_fx2 => [:fgd, :fac_fgx_pack_sel_fx2]
  port :fac_opf_fx2 => [:fgd, :fac_opf_fx2]
  port :fac_gsr_asr_tid_fx2 => [:fgd, :fac_gsr_asr_tid_fx2]
  port :fac_tid_fx2 => [:fgd, :fac_tid_fx2]
  port :fac_rng_fprs => [:fgd, :fac_rng_fprs]
  port :fac_rng_rd_fprs_4f => [:fgd, :fac_rng_rd_fprs_4f]
  port :fac_rng_rd_gsr_4f => [:fgd, :fac_rng_rd_gsr_4f]
  port :fec_r1_ecc_fx1 => [:fgd, :fec_r1_ecc_fx1]
  port :fac_rng_rd_ecc_4f => [:fgd, :fac_rng_rd_ecc_4f]
  port :fac_rng_rd_or_wr_3f => [:fgd, :fac_rng_rd_or_wr_3f]
  port :asi_clken => [:fgd, :asi_clken]
  port [:fgd, :fgd_gsr_asr_mask_fx4_b31] => :fgd_gsr_asr_mask_fx4_b31
  port :fpc_gsr0_mask_sel_fx3 => [:fgd, :fpc_gsr0_mask_sel_fx3]
  port :fpc_gsr1_mask_sel_fx3 => [:fgd, :fpc_gsr1_mask_sel_fx3]
  port :fpc_gsr2_mask_sel_fx3 => [:fgd, :fpc_gsr2_mask_sel_fx3]
  port :fpc_gsr3_mask_sel_fx3 => [:fgd, :fpc_gsr3_mask_sel_fx3]
  port :fpc_gsr4_mask_sel_fx3 => [:fgd, :fpc_gsr4_mask_sel_fx3]
  port :fpc_gsr5_mask_sel_fx3 => [:fgd, :fpc_gsr5_mask_sel_fx3]
  port :fpc_gsr6_mask_sel_fx3 => [:fgd, :fpc_gsr6_mask_sel_fx3]
  port :fpc_gsr7_mask_sel_fx3 => [:fgd, :fpc_gsr7_mask_sel_fx3]
  port :fpc_gsr_scale_fx4 => [:fgd, :fpc_gsr_scale_fx4]
  port :fpc_gsr_align_fx4 => [:fgd, :fpc_gsr_align_fx4]
  port :fpc_gsr_asr_11bits_fx4 => [:fgd, :fpc_gsr_asr_11bits_fx4]
  port :exu_fgu_gsr_m => [:fgd, :exu_fgu_gsr_m]
  port :l2clk => [:fgd, :l2clk]
  port :fgd_scanin => [:fgd, :scan_in]
  port :spc_aclk_wmr => [:fgd, :spc_aclk_wmr]
  port :fgd_wmr_scanin => [:fgd, :wmr_scan_in]
  port :lb_scan_en_wmr => [:fgd, :lb_scan_en_wmr]
  port :tcu_pce_ov => [:fgd, :tcu_pce_ov]
  port :spc_aclk => [:fgd, :spc_aclk]
  port :spc_bclk => [:fgd, :spc_bclk]
  port :tcu_dectest => [:fgd, :tcu_dectest]
  port :tcu_muxtest => [:fgd, :tcu_muxtest]
  port :tcu_scan_en => [:fgd, :tcu_scan_en]
  port [:fgd, :scan_out] => :fgd_scanout
  port [:fgd, :wmr_scan_out] => :fgd_wmr_scanout
  port :fgd_in_rngl_cdbus => [:fgd, :in_rngl_cdbus]

  instance :fdd, FguFddDp
  port :l2clk => [:fdd, :l2clk]
  port :fdd_scanin => [:fdd, :scan_in]
  port :tcu_pce_ov => [:fdd, :tcu_pce_ov]
  port :spc_aclk => [:fdd, :spc_aclk]
  port :spc_bclk => [:fdd, :spc_bclk]
  port :tcu_scan_en => [:fdd, :tcu_scan_en]
  port [:fdd, :scan_out] => :fdd_scanout
  port :div_clken_rep0 => [:fdd, :div_clken_rep0]
  port :fad_rs1_fmt_fx1_rep01 => [:fdd, :fad_rs1_fmt_fx1_rep01]
  port :fad_rs2_fmt_fx1_rep01 => [:fdd, :fad_rs2_fmt_fx1_rep01]
  port :fac_div_valid_fx1_rep0 => [:fdd, :fac_div_valid_fx1_rep0]
  port :fac_divq_valid_fx1_rep0 => [:fdd, :fac_divq_valid_fx1_rep0]
  port :fdc_asign_lth => [:fdd, :fdc_asign_lth]
  port :fdc_bsign_lth => [:fdd, :fdc_bsign_lth]
  port :fdc_bsign_lth_ => [:fdd, :fdc_bsign_lth_]
  port :fdc_pe_cycle3 => [:fdd, :fdc_pe_cycle3]
  port :fdc_pe_cmux_sel => [:fdd, :fdc_pe_cmux_sel]
  port :fdc_pe_smux_sel => [:fdd, :fdc_pe_smux_sel]
  port :fdc_pe_xsht_ctl => [:fdd, :fdc_pe_xsht_ctl]
  port :fdc_ie_fsqrt_valid_even => [:fdd, :fdc_ie_fsqrt_valid_even]
  port :fdc_ie_fsqrt_valid_even_ => [:fdd, :fdc_ie_fsqrt_valid_even_]
  port :fdc_ie_fsqrt_valid_odd => [:fdd, :fdc_ie_fsqrt_valid_odd]
  port :fdc_ie_fsqrt_valid_odd_ => [:fdd, :fdc_ie_fsqrt_valid_odd_]
  port :fdc_ie_rmux_sel => [:fdd, :fdc_ie_rmux_sel]
  port :fdc_ie_dmux_sel => [:fdd, :fdc_ie_dmux_sel]
  port :fdc_flt_increment => [:fdd, :fdc_flt_increment]
  port :fdc_pte_clasel => [:fdd, :fdc_pte_clasel]
  port :fdc_pte_csa_cin => [:fdd, :fdc_pte_csa_cin]
  port :fdc_pte_cycle2 => [:fdd, :fdc_pte_cycle2]
  port :fdc_emin_lth => [:fdd, :fdc_emin_lth]
  port :fdc_pte_qsel => [:fdd, :fdc_pte_qsel]
  port :fdc_pte_stall_ => [:fdd, :fdc_pte_stall_]
  port :fdc_flt_round => [:fdd, :fdc_flt_round]
  port :fdc_idiv_ctl => [:fdd, :fdc_idiv_ctl]
  port :fdc_fdx_cin_in => [:fdd, :fdc_fdx_cin_in]
  port :fdc_qsel00 => [:fdd, :fdc_qsel00]
  port :fdc_qsel1 => [:fdd, :fdc_qsel1]
  port :fdc_q_in => [:fdd, :fdc_q_in]
  port :fdc_qm1_in => [:fdd, :fdc_qm1_in]
  port [:fdd, :fdd_result] => :fdd_fdd_result
  port [:fdd, :fdd_pte_cla_early_b63] => :fdd_pte_cla_early_b63
  port [:fdd, :fdd_pe_clth] => :fdd_fdd_pe_clth
  port [:fdd, :fdd_cla_zero32_] => :fdd_cla_zero32_
  port [:fdd, :fdd_cla_zero64_] => :fdd_cla_zero64_
  port [:fdd, :fdd_fdx_din0] => :fdd_fdx_din0
  port [:fdd, :fdd_fdx_din1] => :fdd_fdx_din1
  port [:fdd, :fdd_fdx_cin64] => :fdd_fdx_cin64
  port [:fdd, :fdd_fdq00_10_sum] => :fdd_fdd_fdq00_10_sum
  port [:fdd, :fdd_fdq00_10_carry] => :fdd_fdd_fdq00_10_carry
  port [:fdd, :fdd_fdq1p_sum] => :fdd_fdd_fdq1p_sum
  port [:fdd, :fdd_fdq1p_carry] => :fdd_fdd_fdq1p_carry
  port [:fdd, :fdd_fdq1n_sum] => :fdd_fdd_fdq1n_sum
  port [:fdd, :fdd_fdq1n_carry] => :fdd_fdd_fdq1n_carry

  instance :fdc, FguFdcCtl
  port :l2clk => [:fdc, :l2clk]
  port :fdc_scanin => [:fdc, :scan_in]
  port :tcu_pce_ov => [:fdc, :tcu_pce_ov]
  port :spc_aclk => [:fdc, :spc_aclk]
  port :spc_bclk => [:fdc, :spc_bclk]
  port :tcu_scan_en => [:fdc, :tcu_scan_en]
  port [:fdc, :scan_out] => :fdc_scanout
  port :fac_div_flush_fx3 => [:fdc, :fac_div_flush_fx3]
  port :fpe_rs2_fmt_fx1_b0_rep0 => [:fdc, :fpe_rs2_fmt_fx1_b0]
  port :fpf_hi_bof_fx1_rep0 => [:fdc, :fpf_hi_bof_fx1]
  port :fpf_lo_bof_fx1_rep0 => [:fdc, :fpf_lo_bof_fx1]
  port :fpf_sa_xor_sb_fx1 => [:fdc, :fpf_sa_xor_sb_fx1]
  port :fac_div_valid_fx1_rep0 => [:fdc, :fac_div_valid_fx1]
  port :fac_divq_valid_fx1_rep0 => [:fdc, :fac_divq_valid_fx1]
  port :fac_div_control_fx1_rep0 => [:fdc, :fac_div_control_fx1]
  port :fpc_rd_mode_fx3 => [:fdc, :fpc_rd_mode_fx3]
  port :fpc_emin_fx3 => [:fdc, :fpc_emin_fx3]
  port :div_clken_rep0 => [:fdc, :div_clken]
  port :fdd_pe_clth => [:fdc, :fdd_pe_clth]
  port :fdd_cla_zero32_ => [:fdc, :fdd_cla_zero32_]
  port :fdd_cla_zero64_ => [:fdc, :fdd_cla_zero64_]
  port :fdc_fdd_result => [:fdc, :fdd_result]
  port :fdd_fdx_din0 => [:fdc, :fdd_fdx_din0]
  port :fdd_fdx_din1 => [:fdc, :fdd_fdx_din1]
  port :fdd_fdx_cin64 => [:fdc, :fdd_fdx_cin64]
  port :fdd_fdq00_10_sum => [:fdc, :fdd_fdq00_10_sum]
  port :fdd_fdq00_10_carry => [:fdc, :fdd_fdq00_10_carry]
  port :fdd_fdq1p_sum => [:fdc, :fdd_fdq1p_sum]
  port :fdd_fdq1p_carry => [:fdc, :fdd_fdq1p_carry]
  port :fdd_fdq1n_sum => [:fdc, :fdd_fdq1n_sum]
  port :fdd_fdq1n_carry => [:fdc, :fdd_fdq1n_carry]
  port [:fdc, :fgu_fdiv_stall] => :fgu_fdiv_stall
  port [:fdc, :fgu_idiv_stall] => :fdc_fgu_idiv_stall
  port [:fdc, :fdc_dec_exp_early] => :fdc_dec_exp_early
  port [:fdc, :fdc_icc_v_early] => :fdc_icc_v_early
  port [:fdc, :fdc_xicc_z_early] => :fdc_fdc_xicc_z_early
  port [:fdc, :fdc_finish_int_early] => :fdc_finish_int_early
  port [:fdc, :fdc_finish_fltd_early] => :fdc_finish_fltd_early
  port [:fdc, :fdc_finish_flts_early] => :fdc_finish_flts_early
  port [:fdc, :fdc_flt_inexact] => :fdc_flt_inexact
  port [:fdc, :fdc_asign_lth] => :fdc_asign_lth
  port [:fdc, :fdc_bsign_lth] => :fdc_bsign_lth
  port [:fdc, :fdc_bsign_lth_] => :fdc_bsign_lth_
  port [:fdc, :fdc_pe_cycle3] => :fdc_pe_cycle3
  port [:fdc, :fdc_pe_cmux_sel] => :fdc_pe_cmux_sel
  port [:fdc, :fdc_pe_smux_sel] => :fdc_fdc_pe_smux_sel
  port [:fdc, :fdc_pe_xsht_ctl] => :fdc_fdc_pe_xsht_ctl
  port [:fdc, :fdc_ie_fsqrt_valid_even] => :fdc_ie_fsqrt_valid_even
  port [:fdc, :fdc_ie_fsqrt_valid_even_] => :fdc_ie_fsqrt_valid_even_
  port [:fdc, :fdc_ie_fsqrt_valid_odd] => :fdc_ie_fsqrt_valid_odd
  port [:fdc, :fdc_ie_fsqrt_valid_odd_] => :fdc_ie_fsqrt_valid_odd_
  port [:fdc, :fdc_ie_rmux_sel] => :fdc_fdc_ie_rmux_sel
  port [:fdc, :fdc_ie_dmux_sel] => :fdc_fdc_ie_dmux_sel
  port [:fdc, :fdc_flt_increment] => :fdc_flt_increment
  port [:fdc, :fdc_pte_clasel] => :fdc_fdc_pte_clasel
  port [:fdc, :fdc_pte_csa_cin] => :fdc_pte_csa_cin
  port [:fdc, :fdc_pte_cycle2] => :fdc_pte_cycle2
  port [:fdc, :fdc_emin_lth] => :fdc_emin_lth
  port [:fdc, :fdc_pte_qsel] => :fdc_fdc_pte_qsel
  port [:fdc, :fdc_pte_stall_] => :fdc_pte_stall_
  port [:fdc, :fdc_flt_round] => :fdc_fdc_flt_round
  port [:fdc, :fdc_idiv_ctl] => :fdc_fdc_idiv_ctl
  port [:fdc, :fdc_fdx_cin_in] => :fdc_fdx_cin_in
  port [:fdc, :fdc_qsel00] => :fdc_fdc_qsel00
  port [:fdc, :fdc_qsel1] => :fdc_fdc_qsel1
  port [:fdc, :fdc_q_in] => :fdc_fdc_q_in
  port [:fdc, :fdc_qm1_in] => :fdc_fdc_qm1_in

  instance :fad, FguFadDp
  port :dec_frf_r2_addr_d => [:fad, :dec_frf_r2_addr_d]
  port :dec_frf_r1_32b_d => [:fad, :dec_frf_r1_32b_d]
  port :dec_frf_r2_32b_d => [:fad, :dec_frf_r2_32b_d]
  port :dec_frf_r1_odd32b_d => [:fad, :dec_frf_r1_odd32b_d]
  port :dec_frf_r2_odd32b_d => [:fad, :dec_frf_r2_odd32b_d]
  port [:fad, :fgu_fld_fcc_fx3] => :fad_fgu_fld_fcc_fx3
  port :lsu_fgu_fld_data_b => [:fad, :lsu_fgu_fld_data_b]
  port :lsu_fgu_fld_addr_b => [:fad, :lsu_fgu_fld_addr_b]
  port :lsu_fgu_fld_vld_w => [:fad, :lsu_fgu_fld_vld_w]
  port :lsu_fgu_fld_b => [:fad, :lsu_fgu_fld_b]
  port :lsu_fgu_fld_tid_b => [:fad, :lsu_fgu_fld_tid_b]
  port :lsu_fgu_fld_32b_b => [:fad, :lsu_fgu_fld_32b_b]
  port :lsu_fgu_fld_odd32b_b => [:fad, :lsu_fgu_fld_odd32b_b]
  port :lsu_fgu_fsr_load_b => [:fad, :lsu_fgu_fsr_load_b]
  port [:fad, :fgu_lsu_fst_data_fx1] => :fad_fgu_lsu_fst_data_fx1
  port :exu_fgu_rs1_e => [:fad, :exu_fgu_rs1_e]
  port :exu_fgu_rs2_e => [:fad, :exu_fgu_rs2_e]
  port :fac_frf_r1_addr_e => [:fad, :fac_frf_r1_addr_e]
  port :fac_tid_e => [:fad, :fac_tid_e]
  port :fac_aman_fmt_sel_e => [:fad, :fac_aman_fmt_sel_e]
  port :fac_bman_fmt_sel_e => [:fad, :fac_bman_fmt_sel_e]
  port :fac_fst_fmt_sel_fx1 => [:fad, :fac_fst_fmt_sel_fx1]
  port :fac_exu_src_e => [:fad, :fac_exu_src_e]
  port :fac_w1_addr_fb => [:fad, :fac_w1_addr_fb]
  port :fac_fpd_addr_fb => [:fad, :fac_fpd_addr_fb]
  port :fac_w1_32b_fb => [:fad, :fac_w1_32b_fb]
  port :fac_fpd_32b_fb => [:fad, :fac_fpd_32b_fb]
  port :fac_w1_odd32b_fb => [:fad, :fac_w1_odd32b_fb]
  port :fac_fpd_odd32b_fb => [:fad, :fac_fpd_odd32b_fb]
  port :fac_w1_tid_fb => [:fad, :fac_w1_tid_fb]
  port :fac_fpd_tid_fb => [:fad, :fac_fpd_tid_fb]
  port :fac_fsr0_sel_fw => [:fad, :fac_fsr0_sel_fw]
  port :fac_fsr1_sel_fw => [:fad, :fac_fsr1_sel_fw]
  port :fac_fsr2_sel_fw => [:fad, :fac_fsr2_sel_fw]
  port :fac_fsr3_sel_fw => [:fad, :fac_fsr3_sel_fw]
  port :fac_fsr4_sel_fw => [:fad, :fac_fsr4_sel_fw]
  port :fac_fsr5_sel_fw => [:fad, :fac_fsr5_sel_fw]
  port :fac_fsr6_sel_fw => [:fad, :fac_fsr6_sel_fw]
  port :fac_fsr7_sel_fw => [:fad, :fac_fsr7_sel_fw]
  port :main_clken => [:fad, :main_clken]
  port :asi_clken => [:fad, :asi_clken]
  port :coreon_clken => [:fad, :coreon_clken]
  port [:fad, :fad_w2_addr_fw1_b4] => :fad_w2_addr_fw1_b4
  port [:fad, :fad_w2_tid_fw1] => :fad_fad_w2_tid_fw1
  port [:fad, :fad_w2_vld_fw1] => :fad_fad_w2_vld_fw1
  port :fpc_w1_vld_fb => [:fad, :fpc_w1_vld_fb]
  port :fpc_w1_ul_vld_fb => [:fad, :fpc_w1_ul_vld_fb]
  port :fpc_fsr_w1_result_fw => [:fad, :fpc_fsr_w1_result_fw]
  port :fpc_fsr_w2_result_fw => [:fad, :fpc_fsr_w2_result_fw]
  port :fpc_fpd_exp_res => [:fad, :fpc_fpd_exp_res]
  port :fpc_fpd_sign_res => [:fad, :fpc_fpd_sign_res]
  port :fpc_fpd_const_sel => [:fad, :fpc_fpd_const_sel]
  port :fpc_fcc_fw => [:fad, :fpc_fcc_fw]
  port :fpc_fpd_ieee_trap_fb => [:fad, :fpc_fpd_ieee_trap_fb]
  port :fpc_fpd_unfin_fb => [:fad, :fpc_fpd_unfin_fb]
  port [:fad, :fad_gsr_imirnd_fx1] => :fad_fad_gsr_imirnd_fx1
  port :frf_r1_data_e => [:fad, :frf_r1_data_e]
  port :frf_r2_data_e => [:fad, :frf_r2_data_e]
  port [:fad, :fad_w1_tid_fw] => :fad_fad_w1_tid_fw
  port [:fad, :fad_w1_vld_fw] => :fad_fad_w1_vld_fw
  port [:fad, :fad_w2_result_fw] => :fad_fad_w2_result_fw
  port [:fad, :fad_w2_addr_fw] => :fad_fad_w2_addr_fw
  port [:fad, :fad_w2_tid_fw] => :fad_fad_w2_tid_fw
  port [:fad, :fad_w2_vld_fw] => :fad_fad_w2_vld_fw
  port [:fad, :fad_nombi_w2_result_fw] => :fad_fad_nombi_w2_result_fw
  port [:fad, :fad_r1_byp_hit_fx1] => :fad_r1_byp_hit_fx1
  port [:fad, :fad_r2_byp_hit_fx1] => :fad_r2_byp_hit_fx1
  port [:fad, :fad_i_parity_2e_fx1] => :fad_i_parity_2e_fx1
  port [:fad, :fad_i_parity_2o_fx1] => :fad_i_parity_2o_fx1
  port [:fad, :fad_i_parity_1e_fx1] => :fad_i_parity_1e_fx1
  port [:fad, :fad_i_parity_1o_fx1] => :fad_i_parity_1o_fx1
  port :fpf_w1_result_fb => [:fad, :fpf_w1_result_fb]
  port [:fad, :fad_rs1_fmt_fx1] => :fad_fad_rs1_fmt_fx1
  port [:fad, :fad_rs2_fmt_fx1] => :fad_fad_rs2_fmt_fx1
  port [:fad, :fad_rs1_fx1] => :fad_fad_rs1_fx1
  port [:fad, :fad_rs2_fx1] => :fad_fad_rs2_fx1
  port [:fad, :fad_r1_odd32b_fx1] => :fad_r1_odd32b_fx1
  port [:fad, :fad_fsr_rd_fx1] => :fad_fad_fsr_rd_fx1
  port [:fad, :fad_fsr_tem_fx1] => :fad_fad_fsr_tem_fx1
  port [:fad, :fad_fsr_ns_fx1] => :fad_fsr_ns_fx1
  port :fdd_result_rep0 => [:fad, :fdd_result_rep0]
  port :fdc_finish_fltd_early_rep0 => [:fad, :fdc_finish_fltd_early_rep0]
  port :fdc_finish_flts_early_rep0 => [:fad, :fdc_finish_flts_early_rep0]
  port :fgd_rngl_cdbus_3f => [:fad, :fgd_rngl_cdbus_3f]
  port :l2clk => [:fad, :l2clk]
  port :fad_scanin => [:fad, :scan_in]
  port :spc_aclk_wmr => [:fad, :spc_aclk_wmr]
  port :fad_wmr_scanin => [:fad, :wmr_scan_in]
  port :lb_scan_en_wmr => [:fad, :lb_scan_en_wmr]
  port :tcu_pce_ov => [:fad, :tcu_pce_ov]
  port :spc_aclk => [:fad, :spc_aclk]
  port :spc_bclk => [:fad, :spc_bclk]
  port :tcu_scan_en => [:fad, :tcu_scan_en]
  port :tcu_se_scancollar_out => [:fad, :tcu_se_scancollar_out]
  port :mbi_run => [:fad, :mbi_run]
  port :mbi_frf_write_en => [:fad, :mbi_frf_write_en]
  port :fac_mbist_addr_1f => [:fad, :fac_mbist_addr_1f]
  port :fec_mbist_wdata_1f => [:fad, :fec_mbist_wdata_1f]
  port :fec_mbist_wdata_3f => [:fad, :fec_mbist_wdata_3f]
  port [:fad, :fad_mbist_cmp64_fx1] => :fad_mbist_cmp64_fx1
  port [:fad, :scan_out] => :fad_scanout
  port [:fad, :wmr_scan_out] => :fad_wmr_scanout
  port [:fad, :fgu_rngl_cdbus] => :fad_fgu_rngl_cdbus

  instance :fac, FguFacCtl
  port :dec_frf_r1_addr_d => [:fac, :dec_frf_r1_addr_d]
  port :dec_frf_r1_vld_d => [:fac, :dec_frf_r1_vld_d]
  port :dec_frf_r2_vld_d => [:fac, :dec_frf_r2_vld_d]
  port :dec_frf_r1_32b_d => [:fac, :dec_frf_r1_32b_d]
  port :dec_frf_r2_32b_d => [:fac, :dec_frf_r2_32b_d]
  port :dec_frf_r1_odd32b_d => [:fac, :dec_frf_r1_odd32b_d]
  port :dec_frf_r2_odd32b_d => [:fac, :dec_frf_r2_odd32b_d]
  port :dec_frf_w_vld_d => [:fac, :dec_frf_w_vld_d]
  port :dec_frf_w_addr_d => [:fac, :dec_frf_w_addr_d]
  port :dec_frf_w_32b_d => [:fac, :dec_frf_w_32b_d]
  port :dec_frf_w_odd32b_d => [:fac, :dec_frf_w_odd32b_d]
  port :dec_fgu_valid_e => [:fac, :dec_fgu_valid_e]
  port :dec_exu_src_vld_d => [:fac, :dec_exu_src_vld_d]
  port :dec_irf_w_addr_d => [:fac, :dec_irf_w_addr_d]
  port :dec_spu_grant_d => [:fac, :dec_spu_grant_d]
  port :dec_frf_store_d => [:fac, :dec_frf_store_d]
  port :dec_fsr_store_d => [:fac, :dec_fsr_store_d]
  port :dec_flush_f1 => [:fac, :dec_flush_f1]
  port :dec_flush_f2 => [:fac, :dec_flush_f2]
  port :dec_fgu_op3_d => [:fac, :dec_fgu_op3_d]
  port :dec_fgu_opf_d => [:fac, :dec_fgu_opf_d]
  port :dec_fgu_decode_d => [:fac, :dec_fgu_decode_d]
  port :dec_fgu_tid_d => [:fac, :dec_fgu_tid_d]
  port [:fac, :fgu_cmp_fcc_tid_fx2] => :fac_fgu_cmp_fcc_tid_fx2
  port [:fac, :fgu_fld_fcc_vld_fx3] => :fac_fgu_fld_fcc_vld_fx3
  port [:fac, :fgu_fprs_fef] => :fac_fgu_fprs_fef
  port [:fac, :fgu_divide_completion] => :fac_fgu_divide_completion
  port :tlu_flush_fgu_b => [:fac, :tlu_flush_fgu_b]
  port :tlu_ceter_pscce => [:fac, :tlu_ceter_pscce]
  port :tlu_cerer_frf => [:fac, :tlu_cerer_frf]
  port :spc_core_running_status => [:fac, :spc_core_running_status]
  port [:fac, :fgu_fpx_trap_tid_fw] => :fac_fgu_fpx_trap_tid_fw
  port [:fac, :fgu_fpd_trap_tid_fw] => :fac_fgu_fpd_trap_tid_fw
  port :fpc_pre_div_flush_fx2 => [:fac, :fpc_pre_div_flush_fx2]
  port :fpc_div_default_res_fx2 => [:fac, :fpc_div_default_res_fx2]
  port :fpc_fsr_w1_vld_fx5 => [:fac, :fpc_fsr_w1_vld_fx5]
  port :fpc_fcc_vld_fx5 => [:fac, :fpc_fcc_vld_fx5]
  port :fpc_fpx_unfin_fb => [:fac, :fpc_fpx_unfin_fb]
  port :fpc_fpd_unfin_fb => [:fac, :fpc_fpd_unfin_fb]
  port :fpc_stfsr_en_fx3to5 => [:fac, :fpc_stfsr_en_fx3to5]
  port [:fac, :fac_tlu_flush_fx3] => :fac_tlu_flush_fx3
  port [:fac, :fac_dec_valid_fx1] => :fac_dec_valid_fx1
  port [:fac, :fac_fpx_itype_fx1] => :fac_fac_fpx_itype_fx1
  port [:fac, :fac_fpx_dtype_fx1] => :fac_fac_fpx_dtype_fx1
  port [:fac, :fac_fpx_stype_fx1] => :fac_fac_fpx_stype_fx1
  port [:fac, :fac_fpx_sign_instr_fx1] => :fac_fpx_sign_instr_fx1
  port [:fac, :fac_fpx_rnd_trunc_fx1] => :fac_fpx_rnd_trunc_fx1
  port [:fac, :fac_fpx_mulscc_fx1] => :fac_fpx_mulscc_fx1
  port [:fac, :fac_fpx_saverestore_fx1] => :fac_fpx_saverestore_fx1
  port [:fac, :fac_fpx_nv_vld_fx1] => :fac_fpx_nv_vld_fx1
  port [:fac, :fac_fpx_of_vld_fx1] => :fac_fpx_of_vld_fx1
  port [:fac, :fac_fpx_uf_vld_fx1] => :fac_fpx_uf_vld_fx1
  port [:fac, :fac_fpx_dz_vld_fx1] => :fac_fpx_dz_vld_fx1
  port [:fac, :fac_fpx_nx_vld_fx1] => :fac_fpx_nx_vld_fx1
  port [:fac, :fac_fpx_unfin_vld_fx1] => :fac_fpx_unfin_vld_fx1
  port [:fac, :fac_fpx_sp_dest_fx1] => :fac_fpx_sp_dest_fx1
  port [:fac, :fac_fpx_sp_src_fx1] => :fac_fpx_sp_src_fx1
  port [:fac, :fac_fgx_instr_fx4] => :fac_fgx_instr_fx4
  port [:fac, :fac_w1_vld_fx1] => :fac_fac_w1_vld_fx1
  port [:fac, :fac_w1_odd32b_fx1] => :fac_w1_odd32b_fx1
  port [:fac, :fac_gsr_w_vld_fx2] => :fac_fac_gsr_w_vld_fx2
  port [:fac, :fac_dec_valid_noflush_fx5] => :fac_dec_valid_noflush_fx5
  port :fgd_gsr_asr_mask_fx4_b31 => [:fac, :fgd_gsr_asr_mask_fx4_b31]
  port [:fac, :fac_fgx_mvcond_fx2] => :fac_fgx_mvcond_fx2
  port [:fac, :fac_fgx_mvucond_fx2] => :fac_fgx_mvucond_fx2
  port [:fac, :fac_fgx_abs_fx2] => :fac_fgx_abs_fx2
  port [:fac, :fac_fgx_neg_fx2] => :fac_fgx_neg_fx2
  port [:fac, :fac_fgx_logical_fx2] => :fac_fgx_logical_fx2
  port [:fac, :fac_fgx_expand_fx2] => :fac_fgx_expand_fx2
  port [:fac, :fac_fgx_merge_fx2] => :fac_fgx_merge_fx2
  port [:fac, :fac_fgx_align_fx2] => :fac_fgx_align_fx2
  port [:fac, :fac_fgx_shuffle_fx2] => :fac_fgx_shuffle_fx2
  port [:fac, :fac_fgx_pack16_fx2] => :fac_fgx_pack16_fx2
  port [:fac, :fac_fgx_pack32_fx2] => :fac_fgx_pack32_fx2
  port [:fac, :fac_fgx_packfix_fx2] => :fac_fgx_packfix_fx2
  port [:fac, :fac_fgx_pdist_fx1] => :fac_fgx_pdist_fx1
  port [:fac, :fac_fgx_popc_fx2] => :fac_fgx_popc_fx2
  port [:fac, :fac_fgx_siam_fx2] => :fac_fgx_siam_fx2
  port [:fac, :fac_fgx_pack_sel_fx2] => :fac_fgx_pack_sel_fx2
  port [:fac, :fac_opf_fx2] => :fac_fac_opf_fx2
  port [:fac, :fac_gsr_asr_tid_fx2] => :fac_fac_gsr_asr_tid_fx2
  port [:fac, :fac_tid_fx2] => :fac_fac_tid_fx2
  port [:fac, :fac_rng_fprs] => :fac_fac_rng_fprs
  port [:fac, :fac_rng_rd_fprs_4f] => :fac_rng_rd_fprs_4f
  port [:fac, :fac_rng_wr_gsr_3f] => :fac_rng_wr_gsr_3f
  port [:fac, :fac_rng_rd_gsr_4f] => :fac_rng_rd_gsr_4f
  port [:fac, :fac_rng_rd_ecc_4f] => :fac_rng_rd_ecc_4f
  port [:fac, :fac_rng_rd_or_wr_3f] => :fac_rng_rd_or_wr_3f
  port :fad_w1_tid_fw => [:fac, :fad_w1_tid_fw]
  port :fad_w1_vld_fw => [:fac, :fad_w1_vld_fw]
  port :fad_w2_addr_fw1_b4 => [:fac, :fad_w2_addr_fw1_b4]
  port :fad_w2_tid_fw1 => [:fac, :fad_w2_tid_fw1]
  port :fad_w2_vld_fw1 => [:fac, :fad_w2_vld_fw1]
  port [:fac, :fac_frf_r1_addr_e] => :fac_fac_frf_r1_addr_e
  port [:fac, :fac_tid_e] => :fac_fac_tid_e
  port [:fac, :fac_aman_fmt_sel_e] => :fac_fac_aman_fmt_sel_e
  port [:fac, :fac_bman_fmt_sel_e] => :fac_fac_bman_fmt_sel_e
  port [:fac, :fac_fst_fmt_sel_fx1] => :fac_fac_fst_fmt_sel_fx1
  port [:fac, :fac_w1_addr_fb] => :fac_fac_w1_addr_fb
  port [:fac, :fac_fpd_addr_fb] => :fac_fac_fpd_addr_fb
  port [:fac, :fac_w1_32b_fb] => :fac_w1_32b_fb
  port [:fac, :fac_fpd_32b_fb] => :fac_fpd_32b_fb
  port [:fac, :fac_w1_odd32b_fb] => :fac_w1_odd32b_fb
  port [:fac, :fac_fpd_odd32b_fb] => :fac_fpd_odd32b_fb
  port [:fac, :fac_w1_tid_fb] => :fac_fac_w1_tid_fb
  port [:fac, :fac_fpd_tid_fb] => :fac_fac_fpd_tid_fb
  port [:fac, :fac_fsr_store_fx2] => :fac_fsr_store_fx2
  port [:fac, :fac_exu_src_e] => :fac_exu_src_e
  port [:fac, :fac_fsr0_sel_fw] => :fac_fac_fsr0_sel_fw
  port [:fac, :fac_fsr1_sel_fw] => :fac_fac_fsr1_sel_fw
  port [:fac, :fac_fsr2_sel_fw] => :fac_fac_fsr2_sel_fw
  port [:fac, :fac_fsr3_sel_fw] => :fac_fac_fsr3_sel_fw
  port [:fac, :fac_fsr4_sel_fw] => :fac_fac_fsr4_sel_fw
  port [:fac, :fac_fsr5_sel_fw] => :fac_fac_fsr5_sel_fw
  port [:fac, :fac_fsr6_sel_fw] => :fac_fac_fsr6_sel_fw
  port [:fac, :fac_fsr7_sel_fw] => :fac_fac_fsr7_sel_fw
  port [:fac, :fac_pre_fcc_vld_fx2] => :fac_fac_pre_fcc_vld_fx2
  port [:fac, :fac_fcmpe_fx1] => :fac_fcmpe_fx1
  port [:fac, :fac_rs2_rotate_sel_e] => :fac_fac_rs2_rotate_sel_e
  port [:fac, :fac_i2f_sel_e] => :fac_fac_i2f_sel_e
  port [:fac, :fac_force_swap_blta_fx1] => :fac_force_swap_blta_fx1
  port [:fac, :fac_force_noswap_blta_fx1] => :fac_force_noswap_blta_fx1
  port [:fac, :fac_xr_mode_fx1] => :fac_xr_mode_fx1
  port [:fac, :fac_rs1_sel_fx1] => :fac_fac_rs1_sel_fx1
  port [:fac, :fac_rs2_sel_fx1] => :fac_fac_rs2_sel_fx1
  port [:fac, :fac_8x16_rnd_fx3] => :fac_fac_8x16_rnd_fx3
  port [:fac, :fac_scff_sel_fx3] => :fac_fac_scff_sel_fx3
  port [:fac, :fac_accum_sel_fx3] => :fac_fac_accum_sel_fx3
  port [:fac, :fac_result_sel_fx4] => :fac_fac_result_sel_fx4
  port [:fac, :fac_ma_result_en_fx4] => :fac_ma_result_en_fx4
  port :fdc_finish_int_early_rep0 => [:fac, :fdc_finish_int_early]
  port :fdc_finish_fltd_early_rep0 => [:fac, :fdc_finish_fltd_early]
  port :fdc_finish_flts_early_rep0 => [:fac, :fdc_finish_flts_early]
  port [:fac, :fac_div_flush_fx3] => :fac_div_flush_fx3
  port [:fac, :fac_div_valid_fx1] => :fac_div_valid_fx1
  port [:fac, :fac_divq_valid_fx1] => :fac_divq_valid_fx1
  port [:fac, :fac_div_control_fx1] => :fac_fac_div_control_fx1
  port [:fac, :fac_aexp_fmt_sel_e] => :fac_fac_aexp_fmt_sel_e
  port [:fac, :fac_bexp_fmt_sel_e] => :fac_fac_bexp_fmt_sel_e
  port [:fac, :fac_aux_cin_fx1] => :fac_aux_cin_fx1
  port :lsu_fgu_fld_vld_w => [:fac, :lsu_fgu_fld_vld_w]
  port :lsu_fgu_fld_b => [:fac, :lsu_fgu_fld_b]
  port :lsu_fgu_fld_tid_b => [:fac, :lsu_fgu_fld_tid_b]
  port :lsu_fgu_fld_32b_b => [:fac, :lsu_fgu_fld_32b_b]
  port :lsu_fgu_fsr_load_b => [:fac, :lsu_fgu_fsr_load_b]
  port :lsu_fgu_pmen => [:fac, :lsu_fgu_pmen]
  port :lsu_asi_clken => [:fac, :lsu_asi_clken]
  port :exu_fgu_gsr_vld_m => [:fac, :exu_fgu_gsr_vld_m]
  port :exu_fgu_flush_m => [:fac, :exu_fgu_flush_m]
  port [:fac, :fgu_result_tid_fx5] => :fac_fgu_result_tid_fx5
  port [:fac, :fgu_irf_w_addr_fx5] => :fac_fgu_irf_w_addr_fx5
  port [:fac, :fgu_exu_cc_vld_fx5] => :fgu_exu_cc_vld_fx5
  port [:fac, :fgu_exu_w_vld_fx5] => :fac_fgu_exu_w_vld_fx5
  port :fec_cecc_fx2 => [:fac, :fec_cecc_fx2]
  port :fec_uecc_fx2 => [:fac, :fec_uecc_fx2]
  port [:fac, :fac_r1_vld_fx1] => :fac_fac_r1_vld_fx1
  port [:fac, :fac_r2_vld_fx1] => :fac_fac_r2_vld_fx1
  port [:fac, :fac_ecc_trap_en_fx1] => :fac_ecc_trap_en_fx1
  port [:fac, :fac_tid_d] => :fac_fac_tid_d
  port [:fac, :fac_frf_r1_addr_d] => :fac_fac_frf_r1_addr_d
  port [:fac, :fac_frf_r1_vld_d] => :fac_frf_r1_vld_d
  port :spu_fgu_fpy_ctl_d => [:fac, :spu_fgu_fpy_ctl_d]
  port [:fac, :main_clken] => :main_clken
  port [:fac, :main_clken0] => :main_clken0
  port [:fac, :mul_clken] => :mul_clken
  port [:fac, :div_clken] => :div_clken
  port [:fac, :vis_clken] => :vis_clken
  port [:fac, :asi_clken] => :asi_clken
  port [:fac, :coreon_clken] => :coreon_clken
  port :l2clk => [:fac, :l2clk]
  port :fac_scanin => [:fac, :scan_in]
  port :spc_aclk_wmr => [:fac, :spc_aclk_wmr]
  port :fac_wmr_scanin => [:fac, :wmr_scan_in]
  port :tcu_pce_ov => [:fac, :tcu_pce_ov]
  port :spc_aclk => [:fac, :spc_aclk]
  port :spc_bclk => [:fac, :spc_bclk]
  port :tcu_scan_en => [:fac, :tcu_scan_en]
  port :mbi_frf_read_en => [:fac, :mbi_frf_read_en]
  port :mbi_addr => [:fac, :mbi_addr]
  port :mbi_run => [:fac, :mbi_run]
  port :in_rngl_cdbus => [:fac, :in_rngl_cdbus]
  port [:fac, :fac_mbist_addr_1f] => :fac_fac_mbist_addr_1f
  port [:fac, :fgu_rngl_cdbus_b64] => :fac_fgu_rngl_cdbus_b64
  port [:fac, :fgu_rngl_cdbus_b63] => :fac_fgu_rngl_cdbus_b63
  port [:fac, :scan_out] => :fac_scanout
  port [:fac, :wmr_scan_out] => :fac_wmr_scanout

  instance :fec, FguFecCtl
  port :l2clk => [:fec, :l2clk]
  port :fec_scanin => [:fec, :scan_in]
  port :tcu_pce_ov => [:fec, :tcu_pce_ov]
  port :spc_aclk => [:fec, :spc_aclk]
  port :spc_bclk => [:fec, :spc_bclk]
  port :tcu_scan_en => [:fec, :tcu_scan_en]
  port :tcu_se_scancollar_out => [:fec, :tcu_se_scancollar_out]
  port :mbi_frf_read_en => [:fec, :mbi_frf_read_en]
  port :mbi_wdata => [:fec, :mbi_wdata]
  port :mbi_run => [:fec, :mbi_run]
  port :fad_mbist_cmp64_fx1 => [:fec, :fad_mbist_cmp64_fx1]
  port :lsu_asi_error_inject => [:fec, :lsu_asi_error_inject]
  port [:fec, :scan_out] => :fec_scanout
  port :fad_nombi_w2_result_fw => [:fec, :fad_nombi_w2_result_fw]
  port [:fec, :fec_w1_ecc_inject_fb] => :fec_fec_w1_ecc_inject_fb
  port [:fec, :fec_w2_synd_fw] => :fec_fec_w2_synd_fw
  port [:fec, :fec_r1_ecc_fx1] => :fec_fec_r1_ecc_fx1
  port [:fec, :fec_mbist_wdata_1f] => :fec_fec_mbist_wdata_1f
  port [:fec, :fec_mbist_wdata_3f] => :fec_fec_mbist_wdata_3f
  port :main_clken => [:fec, :main_clken]
  port :coreon_clken => [:fec, :coreon_clken]
  port :fac_frf_r1_addr_e => [:fec, :fac_frf_r1_addr_e]
  port :fac_dec_valid_fx1 => [:fec, :fac_dec_valid_fx1]
  port :fac_fgx_pdist_fx1 => [:fec, :fac_fgx_pdist_fx1]
  port :fac_ecc_trap_en_fx1 => [:fec, :fac_ecc_trap_en_fx1]
  port :fac_r1_vld_fx1 => [:fec, :fac_r1_vld_fx1]
  port :fac_r2_vld_fx1 => [:fec, :fac_r2_vld_fx1]
  port :fad_r1_byp_hit_fx1 => [:fec, :fad_r1_byp_hit_fx1]
  port :fad_r2_byp_hit_fx1 => [:fec, :fad_r2_byp_hit_fx1]
  port :fpc_frf_store_vld_fx1 => [:fec, :fpc_frf_store_vld_fx1]
  port :dec_frf_r2_addr_d => [:fec, :dec_frf_r2_addr_d]
  port :dec_frf_r1_32b_d => [:fec, :dec_frf_r1_32b_d]
  port :dec_frf_r2_32b_d => [:fec, :dec_frf_r2_32b_d]
  port :dec_frf_r1_odd32b_d => [:fec, :dec_frf_r1_odd32b_d]
  port :dec_frf_r2_odd32b_d => [:fec, :dec_frf_r2_odd32b_d]
  port :dec_flush_f1 => [:fec, :dec_flush_f1]
  port :dec_flush_f2 => [:fec, :dec_flush_f2]
  port :tlu_flush_fgu_b => [:fec, :tlu_flush_fgu_b]
  port :fad_rs1_fx1 => [:fec, :fad_rs1_fx1]
  port :fad_rs2_fx1 => [:fec, :fad_rs2_fx1]
  port :fad_i_parity_2e_fx1 => [:fec, :fad_i_parity_2e_fx1]
  port :fad_i_parity_2o_fx1 => [:fec, :fad_i_parity_2o_fx1]
  port :fad_i_parity_1e_fx1 => [:fec, :fad_i_parity_1e_fx1]
  port :fad_i_parity_1o_fx1 => [:fec, :fad_i_parity_1o_fx1]
  port :frf_r1_ecc_e => [:fec, :frf_r1_ecc_e]
  port :frf_r2_ecc_e => [:fec, :frf_r2_ecc_e]
  port [:fec, :fgu_pdist_beat2_fx1] => :fgu_pdist_beat2_fx1
  port [:fec, :fgu_ecc_addr_fx2] => :fec_fgu_ecc_addr_fx2
  port [:fec, :fgu_ecc_check_fx2] => :fec_fgu_ecc_check_fx2
  port [:fec, :fgu_cecc_fx2] => :fgu_cecc_fx2
  port [:fec, :fec_cecc_fx2] => :fec_cecc_fx2
  port [:fec, :fgu_uecc_fx2] => :fgu_uecc_fx2
  port [:fec, :fec_uecc_fx2] => :fec_uecc_fx2
  port [:fec, :fgu_fst_ecc_error_fx2] => :fgu_fst_ecc_error_fx2
  port [:fec, :fgu_mbi_frf_fail] => :fgu_mbi_frf_fail

  instance :frf, N2FrfMp256x78Cust
  port [:frf, :frf_r1_data] => :frf_frf_r1_data
  port [:frf, :frf_r1_ecc] => :frf_frf_r1_ecc
  port [:frf, :frf_r2_data] => :frf_frf_r2_data
  port [:frf, :frf_r2_ecc] => :frf_frf_r2_ecc
  port :l2clk => [:frf, :l2clk]
  port :frf_scanin => [:frf, :scan_in]
  port :frf_pce => [:frf, :pce]
  port :tcu_pce_ov => [:frf, :tcu_pce_ov]
  port :spc_aclk => [:frf, :tcu_aclk]
  port :spc_bclk => [:frf, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:frf, :tcu_array_wr_inhibit]
  port :tcu_scan_en => [:frf, :tcu_scan_en]
  port :tcu_se_scancollar_in => [:frf, :tcu_se_scancollar_in]
  port :main_clken => [:frf, :main_clken]
  port [:frf, :scan_out] => :frf_scanout
  port :fac_tid_d => [:frf, :r_tid]
  port :fac_frf_r1_vld_d => [:frf, :r1_valid]
  port :fac_frf_r1_addr_d => [:frf, :r1_addr]
  port :dec_frf_r2_vld_d => [:frf, :r2_valid]
  port :dec_frf_r2_addr_d => [:frf, :r2_addr]
  port :fac_w1_tid_fb => [:frf, :w1_tid]
  port :fpc_w1_vld_fb => [:frf, :w1_valid]
  port :fac_w1_addr_fb => [:frf, :w1_addr]
  port :fad_w2_tid_fw => [:frf, :w2_tid]
  port :fad_w2_vld_fw => [:frf, :w2_valid]
  port :fad_w2_addr_fw => [:frf, :w2_addr]
  port :fpf_w1_result_fb => [:frf, :w1_data]
  port :fpf_w1_synd_fb => [:frf, :w1_ecc]
  port :fad_w2_result_fw => [:frf, :w2_data]
  port :fec_w2_synd_fw => [:frf, :w2_ecc]

  behavior do
    fpf_scanin <= scan_in
    fpy_scanin <= fpf_scanout
    fpe_scanin <= fpy_scanout
    fpc_scanin <= fpe_scanout
    fic_scanin <= fpc_scanout
    fgd_scanin <= fic_scanout
    fdd_scanin <= fgd_scanout
    fdc_scanin <= fdd_scanout
    fad_scanin <= fdc_scanout
    fac_scanin <= fad_scanout
    fec_scanin <= fac_scanout
    frf_scanin <= fec_scanout
    scan_out <= frf_scanout
    fpc_wmr_scanin <= wmr_scan_in
    fgd_wmr_scanin <= fpc_wmr_scanout
    fad_wmr_scanin <= fgd_wmr_scanout
    fac_wmr_scanin <= fad_wmr_scanout
    wmr_scan_out <= fac_wmr_scanout
    fad_rs1_fmt_fx1_rep0 <= rep_fad_rs1_fmt_fx1_rep0
    fad_rs1_fmt_fx1_rep01 <= rep_fad_rs1_fmt_fx1_rep01
    fad_rs2_fmt_fx1_rep0 <= rep_fad_rs2_fmt_fx1_rep0
    fad_rs2_fmt_fx1_rep01 <= rep_fad_rs2_fmt_fx1_rep01
    fad_rs2_fmt_fx1_rep1 <= rep_fad_rs2_fmt_fx1_rep1
    rep_fdd_result <= fdd_result[62..11]
    fdd_result_rep0 <= rep_fdd_result_rep0
    rep_fpe_rs2_fmt_fx1 <= fpe_rs2_fmt_fx1[0]
    fac_div_control_fx1_rep0 <= rep_fac_div_control_fx1_rep0
    fpf_fad_fsr_tem_fx1_b4 <= fad_fsr_tem_fx1[4]
    fpf_w1_result_fb <= fpf_fpf_w1_result_fb
    fgu_exu_result_fx5 <= fpf_fgu_exu_result_fx5
    fpf_b_gteq_a_fx2 <= fpf_fpf_b_gteq_a_fx2
    fpf_b_eq_a_fx2 <= fpf_fpf_b_eq_a_fx2
    fpf_ma_sum_fx4 <= fpf_fpf_ma_sum_fx4
    fpf_byte_unsure_x_sp_fx3 <= fpf_fpf_byte_unsure_x_sp_fx3
    fpf_byte_unsure_x_dp_fx3 <= fpf_fpf_byte_unsure_x_dp_fx3
    fpf_rs2_cmp_din_fx1 <= fpf_fpf_rs2_cmp_din_fx1
    fpf_man_se_byte_fx3_b38_32 <= fpf_fpf_man_se_byte_fx3_b38_32
    fpf_man_se_byte_fx3_b6_0 <= fpf_fpf_man_se_byte_fx3_b6_0
    fgu_cmp_fcc_fx3 <= fpf_fgu_cmp_fcc_fx3
    fgu_cmp_fcc_vld_fx3 <= fpf_fgu_cmp_fcc_vld_fx3
    fpf_fpe_align_sel_fx2 <= fpe_align_sel_fx2[5..0]
    fpf_w1_synd_fb <= fpf_fpf_w1_synd_fb
    fgu_mul_result_fx5 <= fpy_fgu_mul_result_fx5
    fpy_xicc_z_fx5 <= fpy_fpy_xicc_z_fx5
    fpe_fad_rs1_fx1 <= fad_rs1_fx1[62..23]
    fpe_fad_rs2_fx1 <= fad_rs2_fx1[62..23]
    fpe_fpc_ma_fmt_sel_fx4 <= fpc_ma_fmt_sel_fx4[1..0]
    fpe_aux_eint_fx1 <= fpe_fpe_aux_eint_fx1
    fpe_rs1_fmt_fx1 <= fpe_fpe_rs1_fmt_fx1
    fpe_rs2_fmt_fx1 <= fpe_fpe_rs2_fmt_fx1
    fpe_fgu_mul_result_fx5_b63 <= fgu_mul_result_fx5[63]
    fpe_exp_res_fb <= fpe_fpe_exp_res_fb
    fpe_align_sel_fx2 <= fpe_fpe_align_sel_fx2
    fpc_exu_fgu_gsr_m <= exu_fgu_gsr_m[2..0]
    fgu_exu_icc_fx5 <= fpc_fgu_exu_icc_fx5
    fgu_exu_xcc_fx5 <= fpc_fgu_exu_xcc_fx5
    fpc_fad_rs1_fx1 <= fad_rs1_fx1[63..15]
    fpc_fad_rs2_fx1 <= fad_rs2_fx1[63..15]
    fpc_fad_rs1_fmt_fx1_b62 <= fad_rs1_fmt_fx1[62]
    fpc_fad_rs2_fmt_fx1_b62 <= fad_rs2_fmt_fx1[62]
    fpc_w1_vld_fb <= fpc_fpc_w1_vld_fb
    fpc_fsr_w1_vld_fx5 <= fpc_fpc_fsr_w1_vld_fx5
    fpc_fsr_w1_result_fw <= fpc_fpc_fsr_w1_result_fw
    fpc_fsr_w2_result_fw <= fpc_fpc_fsr_w2_result_fw
    fpc_fpd_exp_res <= fpc_fpc_fpd_exp_res
    fpc_fpd_const_sel <= fpc_fpc_fpd_const_sel
    fpc_fcc_fw <= fpc_fpc_fcc_fw
    fpc_fpf_ma_sum_fx4 <= fpf_ma_sum_fx4[63..9]
    fpc_result_sel_fx5 <= fpc_fpc_result_sel_fx5
    fpc_ovf_if_rcout_fx5 <= fpc_fpc_ovf_if_rcout_fx5
    fpc_vis_cmp_result_fx5 <= fpc_fpc_vis_cmp_result_fx5
    fpc_int_res_sel_fx4 <= fpc_fpc_int_res_sel_fx4
    fpc_ma_fmt_sel_fx4 <= fpc_fpc_ma_fmt_sel_fx4
    fpc_int_sel_fx5 <= fpc_fpc_int_sel_fx5
    fpc_fconst_sel_fx5 <= fpc_fpc_fconst_sel_fx5
    fpc_mse_sel_fx2 <= fpc_fpc_mse_sel_fx2
    fpc_rd_mode_fx3 <= fpc_fpc_rd_mode_fx3
    fpc_i2f_sel_fx1 <= fpc_fpc_i2f_sel_fx1
    fpc_eintx_sel_fx2 <= fpc_fpc_eintx_sel_fx2
    fpc_eadjx_sel_fx2 <= fpc_fpc_eadjx_sel_fx2
    fpc_fac_opf_fx2 <= fac_opf_fx2[2..0]
    fpc_fcc_vld_fx5 <= fpc_fpc_fcc_vld_fx5
    fpc_fdd_result <= fdd_result[63..31]
    fpc_fgu_mul_result_fx5 <= fgu_mul_result_fx5[63..9]
    fpc_gsr0_mask_sel_fx3 <= fpc_fpc_gsr0_mask_sel_fx3
    fpc_gsr1_mask_sel_fx3 <= fpc_fpc_gsr1_mask_sel_fx3
    fpc_gsr2_mask_sel_fx3 <= fpc_fpc_gsr2_mask_sel_fx3
    fpc_gsr3_mask_sel_fx3 <= fpc_fpc_gsr3_mask_sel_fx3
    fpc_gsr4_mask_sel_fx3 <= fpc_fpc_gsr4_mask_sel_fx3
    fpc_gsr5_mask_sel_fx3 <= fpc_fpc_gsr5_mask_sel_fx3
    fpc_gsr6_mask_sel_fx3 <= fpc_fpc_gsr6_mask_sel_fx3
    fpc_gsr7_mask_sel_fx3 <= fpc_fpc_gsr7_mask_sel_fx3
    fpc_gsr_scale_fx4 <= fpc_fpc_gsr_scale_fx4
    fpc_gsr_align_fx4 <= fpc_fpc_gsr_align_fx4
    fpc_gsr_asr_11bits_fx4 <= fpc_fpc_gsr_asr_11bits_fx4
    fpc_in_rngl_cdbus <= in_rngl_cdbus[27..0]
    fic_norm_eadj_fx5 <= fic_fic_norm_eadj_fx5
    fic_i2f_align_sel_fx2 <= fic_fic_i2f_align_sel_fx2
    fic_fpe_align_sel_fx2 <= fpe_align_sel_fx2[5..0]
    fic_i2f_eadj_fx2 <= fic_fic_i2f_eadj_fx2
    fgd_rngl_cdbus_3f <= fgd_fgd_rngl_cdbus_3f
    fgd_result_fx5 <= fgd_fgd_result_fx5
    fgd_in_rngl_cdbus <= in_rngl_cdbus[63..0]
    fdd_result <= fdd_fdd_result
    fdd_pe_clth <= fdd_fdd_pe_clth
    fdd_fdq00_10_sum <= fdd_fdd_fdq00_10_sum
    fdd_fdq00_10_carry <= fdd_fdd_fdq00_10_carry
    fdd_fdq1p_sum <= fdd_fdd_fdq1p_sum
    fdd_fdq1p_carry <= fdd_fdd_fdq1p_carry
    fdd_fdq1n_sum <= fdd_fdd_fdq1n_sum
    fdd_fdq1n_carry <= fdd_fdd_fdq1n_carry
    fdc_fdd_result <= fdd_result[63..9]
    fgu_idiv_stall <= fdc_fgu_idiv_stall
    fdc_xicc_z_early <= fdc_fdc_xicc_z_early
    fdc_pe_smux_sel <= fdc_fdc_pe_smux_sel
    fdc_pe_xsht_ctl <= fdc_fdc_pe_xsht_ctl
    fdc_ie_rmux_sel <= fdc_fdc_ie_rmux_sel
    fdc_ie_dmux_sel <= fdc_fdc_ie_dmux_sel
    fdc_pte_clasel <= fdc_fdc_pte_clasel
    fdc_pte_qsel <= fdc_fdc_pte_qsel
    fdc_flt_round <= fdc_fdc_flt_round
    fdc_idiv_ctl <= fdc_fdc_idiv_ctl
    fdc_qsel00 <= fdc_fdc_qsel00
    fdc_qsel1 <= fdc_fdc_qsel1
    fdc_q_in <= fdc_fdc_q_in
    fdc_qm1_in <= fdc_fdc_qm1_in
    fgu_fld_fcc_fx3 <= fad_fgu_fld_fcc_fx3
    fgu_lsu_fst_data_fx1 <= fad_fgu_lsu_fst_data_fx1
    fad_w2_tid_fw1 <= fad_fad_w2_tid_fw1
    fad_w2_vld_fw1 <= fad_fad_w2_vld_fw1
    fad_gsr_imirnd_fx1 <= fad_fad_gsr_imirnd_fx1
    fad_w1_tid_fw <= fad_fad_w1_tid_fw
    fad_w1_vld_fw <= fad_fad_w1_vld_fw
    fad_w2_result_fw <= fad_fad_w2_result_fw
    fad_w2_addr_fw <= fad_fad_w2_addr_fw
    fad_w2_tid_fw <= fad_fad_w2_tid_fw
    fad_w2_vld_fw <= fad_fad_w2_vld_fw
    fad_nombi_w2_result_fw <= fad_fad_nombi_w2_result_fw
    fad_rs1_fmt_fx1 <= fad_fad_rs1_fmt_fx1
    fad_rs2_fmt_fx1 <= fad_fad_rs2_fmt_fx1
    fad_rs1_fx1 <= fad_fad_rs1_fx1
    fad_rs2_fx1 <= fad_fad_rs2_fx1
    fad_fsr_rd_fx1 <= fad_fad_fsr_rd_fx1
    fad_fsr_tem_fx1 <= fad_fad_fsr_tem_fx1
    fgu_cmp_fcc_tid_fx2 <= fac_fgu_cmp_fcc_tid_fx2
    fgu_fld_fcc_vld_fx3 <= fac_fgu_fld_fcc_vld_fx3
    fgu_fprs_fef <= fac_fgu_fprs_fef
    fgu_divide_completion <= fac_fgu_divide_completion
    fgu_fpx_trap_tid_fw <= fac_fgu_fpx_trap_tid_fw
    fgu_fpd_trap_tid_fw <= fac_fgu_fpd_trap_tid_fw
    fac_fpx_itype_fx1 <= fac_fac_fpx_itype_fx1
    fac_fpx_dtype_fx1 <= fac_fac_fpx_dtype_fx1
    fac_fpx_stype_fx1 <= fac_fac_fpx_stype_fx1
    fac_w1_vld_fx1 <= fac_fac_w1_vld_fx1
    fac_gsr_w_vld_fx2 <= fac_fac_gsr_w_vld_fx2
    fac_opf_fx2 <= fac_fac_opf_fx2
    fac_gsr_asr_tid_fx2 <= fac_fac_gsr_asr_tid_fx2
    fac_tid_fx2 <= fac_fac_tid_fx2
    fac_rng_fprs <= fac_fac_rng_fprs
    fac_frf_r1_addr_e <= fac_fac_frf_r1_addr_e
    fac_tid_e <= fac_fac_tid_e
    fac_aman_fmt_sel_e <= fac_fac_aman_fmt_sel_e
    fac_bman_fmt_sel_e <= fac_fac_bman_fmt_sel_e
    fac_fst_fmt_sel_fx1 <= fac_fac_fst_fmt_sel_fx1
    fac_w1_addr_fb <= fac_fac_w1_addr_fb
    fac_fpd_addr_fb <= fac_fac_fpd_addr_fb
    fac_w1_tid_fb <= fac_fac_w1_tid_fb
    fac_fpd_tid_fb <= fac_fac_fpd_tid_fb
    fac_fsr0_sel_fw <= fac_fac_fsr0_sel_fw
    fac_fsr1_sel_fw <= fac_fac_fsr1_sel_fw
    fac_fsr2_sel_fw <= fac_fac_fsr2_sel_fw
    fac_fsr3_sel_fw <= fac_fac_fsr3_sel_fw
    fac_fsr4_sel_fw <= fac_fac_fsr4_sel_fw
    fac_fsr5_sel_fw <= fac_fac_fsr5_sel_fw
    fac_fsr6_sel_fw <= fac_fac_fsr6_sel_fw
    fac_fsr7_sel_fw <= fac_fac_fsr7_sel_fw
    fac_pre_fcc_vld_fx2 <= fac_fac_pre_fcc_vld_fx2
    fac_rs2_rotate_sel_e <= fac_fac_rs2_rotate_sel_e
    fac_i2f_sel_e <= fac_fac_i2f_sel_e
    fac_rs1_sel_fx1 <= fac_fac_rs1_sel_fx1
    fac_rs2_sel_fx1 <= fac_fac_rs2_sel_fx1
    fac_8x16_rnd_fx3 <= fac_fac_8x16_rnd_fx3
    fac_scff_sel_fx3 <= fac_fac_scff_sel_fx3
    fac_accum_sel_fx3 <= fac_fac_accum_sel_fx3
    fac_result_sel_fx4 <= fac_fac_result_sel_fx4
    fac_div_control_fx1 <= fac_fac_div_control_fx1
    fac_aexp_fmt_sel_e <= fac_fac_aexp_fmt_sel_e
    fac_bexp_fmt_sel_e <= fac_fac_bexp_fmt_sel_e
    fgu_result_tid_fx5 <= fac_fgu_result_tid_fx5
    fgu_irf_w_addr_fx5 <= fac_fgu_irf_w_addr_fx5
    fgu_exu_w_vld_fx5 <= fac_fgu_exu_w_vld_fx5
    fac_r1_vld_fx1 <= fac_fac_r1_vld_fx1
    fac_r2_vld_fx1 <= fac_fac_r2_vld_fx1
    fac_tid_d <= fac_fac_tid_d
    fac_frf_r1_addr_d <= fac_fac_frf_r1_addr_d
    fac_mbist_addr_1f <= fac_fac_mbist_addr_1f
    fec_w1_ecc_inject_fb <= fec_fec_w1_ecc_inject_fb
    fec_w2_synd_fw <= fec_fec_w2_synd_fw
    fec_r1_ecc_fx1 <= fec_fec_r1_ecc_fx1
    fec_mbist_wdata_1f <= fec_fec_mbist_wdata_1f
    fec_mbist_wdata_3f <= fec_fec_mbist_wdata_3f
    fgu_ecc_addr_fx2 <= fec_fgu_ecc_addr_fx2
    fgu_ecc_check_fx2 <= fec_fgu_ecc_check_fx2
    frf_r1_data_e <= frf_frf_r1_data
    frf_r1_ecc_e <= frf_frf_r1_ecc
    frf_r2_data_e <= frf_frf_r2_data
    frf_r2_ecc_e <= frf_frf_r2_ecc
    frf_pce <= lit(1, width: 1)
    fgu_rngl_cdbus <= cat(fac_fgu_rngl_cdbus_b64, fac_fgu_rngl_cdbus_b63, fad_fgu_rngl_cdbus)
  end
end
