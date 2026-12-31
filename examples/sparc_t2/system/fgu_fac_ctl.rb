# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fac_ctl.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fac_ctl.v:35 (fixed configuration)
class FguFacCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fac_ctl"
  end

  input :dec_frf_r1_addr_d, width: 5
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
  input :dec_fgu_valid_e
  input :dec_exu_src_vld_d
  input :dec_irf_w_addr_d, width: 5
  input :dec_spu_grant_d
  input :dec_frf_store_d
  input :dec_fsr_store_d
  input :dec_flush_f1
  input :dec_flush_f2
  input :dec_fgu_op3_d, width: 6
  input :dec_fgu_opf_d, width: 8
  input :dec_fgu_decode_d
  input :dec_fgu_tid_d, width: 3
  output :fgu_cmp_fcc_tid_fx2, width: 3
  output :fgu_fld_fcc_vld_fx3, width: 2
  output :fgu_fprs_fef, width: 8
  output :fgu_divide_completion, width: 8
  input :tlu_flush_fgu_b
  input :tlu_ceter_pscce, width: 8
  input :tlu_cerer_frf
  input :spc_core_running_status, width: 8
  output :fgu_fpx_trap_tid_fw, width: 3
  output :fgu_fpd_trap_tid_fw, width: 3
  input :fpc_pre_div_flush_fx2
  input :fpc_div_default_res_fx2
  input :fpc_fsr_w1_vld_fx5, width: 2
  input :fpc_fcc_vld_fx5, width: 4
  input :fpc_fpx_unfin_fb
  input :fpc_fpd_unfin_fb
  input :fpc_stfsr_en_fx3to5
  output :fac_tlu_flush_fx3
  output :fac_dec_valid_fx1
  output :fac_fpx_itype_fx1, width: 3
  output :fac_fpx_dtype_fx1, width: 3
  output :fac_fpx_stype_fx1, width: 2
  output :fac_fpx_sign_instr_fx1
  output :fac_fpx_rnd_trunc_fx1
  output :fac_fpx_mulscc_fx1
  output :fac_fpx_saverestore_fx1
  output :fac_fpx_nv_vld_fx1
  output :fac_fpx_of_vld_fx1
  output :fac_fpx_uf_vld_fx1
  output :fac_fpx_dz_vld_fx1
  output :fac_fpx_nx_vld_fx1
  output :fac_fpx_unfin_vld_fx1
  output :fac_fpx_sp_dest_fx1
  output :fac_fpx_sp_src_fx1
  output :fac_fgx_instr_fx4
  output :fac_w1_vld_fx1, width: 2
  output :fac_w1_odd32b_fx1
  output :fac_gsr_w_vld_fx2, width: 2
  output :fac_dec_valid_noflush_fx5
  input :fgd_gsr_asr_mask_fx4_b31
  output :fac_fgx_mvcond_fx2
  output :fac_fgx_mvucond_fx2
  output :fac_fgx_abs_fx2
  output :fac_fgx_neg_fx2
  output :fac_fgx_logical_fx2
  output :fac_fgx_expand_fx2
  output :fac_fgx_merge_fx2
  output :fac_fgx_align_fx2
  output :fac_fgx_shuffle_fx2
  output :fac_fgx_pack16_fx2
  output :fac_fgx_pack32_fx2
  output :fac_fgx_packfix_fx2
  output :fac_fgx_pdist_fx1
  output :fac_fgx_popc_fx2
  output :fac_fgx_siam_fx2
  output :fac_fgx_pack_sel_fx2
  output :fac_opf_fx2, width: 4
  output :fac_gsr_asr_tid_fx2, width: 3
  output :fac_tid_fx2, width: 3
  output :fac_rng_fprs, width: 3
  output :fac_rng_rd_fprs_4f
  output :fac_rng_wr_gsr_3f
  output :fac_rng_rd_gsr_4f
  output :fac_rng_rd_ecc_4f
  output :fac_rng_rd_or_wr_3f
  input :fad_w1_tid_fw, width: 3
  input :fad_w1_vld_fw, width: 2
  input :fad_w2_addr_fw1_b4
  input :fad_w2_tid_fw1, width: 3
  input :fad_w2_vld_fw1, width: 2
  output :fac_frf_r1_addr_e, width: 5
  output :fac_tid_e, width: 3
  output :fac_aman_fmt_sel_e, width: 5
  output :fac_bman_fmt_sel_e, width: 5
  output :fac_fst_fmt_sel_fx1, width: 4
  output :fac_w1_addr_fb, width: 5
  output :fac_fpd_addr_fb, width: 5
  output :fac_w1_32b_fb
  output :fac_fpd_32b_fb
  output :fac_w1_odd32b_fb
  output :fac_fpd_odd32b_fb
  output :fac_w1_tid_fb, width: 3
  output :fac_fpd_tid_fb, width: 3
  output :fac_fsr_store_fx2
  output :fac_exu_src_e
  output :fac_fsr0_sel_fw, width: 6
  output :fac_fsr1_sel_fw, width: 6
  output :fac_fsr2_sel_fw, width: 6
  output :fac_fsr3_sel_fw, width: 6
  output :fac_fsr4_sel_fw, width: 6
  output :fac_fsr5_sel_fw, width: 6
  output :fac_fsr6_sel_fw, width: 6
  output :fac_fsr7_sel_fw, width: 6
  output :fac_pre_fcc_vld_fx2, width: 4
  output :fac_fcmpe_fx1
  output :fac_rs2_rotate_sel_e, width: 5
  output :fac_i2f_sel_e, width: 2
  output :fac_force_swap_blta_fx1
  output :fac_force_noswap_blta_fx1
  output :fac_xr_mode_fx1
  output :fac_rs1_sel_fx1, width: 5
  output :fac_rs2_sel_fx1, width: 4
  output :fac_8x16_rnd_fx3, width: 2
  output :fac_scff_sel_fx3, width: 4
  output :fac_accum_sel_fx3, width: 7
  output :fac_result_sel_fx4, width: 6
  output :fac_ma_result_en_fx4
  input :fdc_finish_int_early
  input :fdc_finish_fltd_early
  input :fdc_finish_flts_early
  output :fac_div_flush_fx3
  output :fac_div_valid_fx1
  output :fac_divq_valid_fx1
  output :fac_div_control_fx1, width: 5
  output :fac_aexp_fmt_sel_e, width: 10
  output :fac_bexp_fmt_sel_e, width: 8
  output :fac_aux_cin_fx1
  input :lsu_fgu_fld_vld_w
  input :lsu_fgu_fld_b
  input :lsu_fgu_fld_tid_b, width: 3
  input :lsu_fgu_fld_32b_b
  input :lsu_fgu_fsr_load_b
  input :lsu_fgu_pmen
  input :lsu_asi_clken
  input :exu_fgu_gsr_vld_m, width: 2
  input :exu_fgu_flush_m
  output :fgu_result_tid_fx5, width: 2
  output :fgu_irf_w_addr_fx5, width: 5
  output :fgu_exu_cc_vld_fx5
  output :fgu_exu_w_vld_fx5, width: 2
  input :fec_cecc_fx2
  input :fec_uecc_fx2
  output :fac_r1_vld_fx1, width: 2
  output :fac_r2_vld_fx1, width: 2
  output :fac_ecc_trap_en_fx1
  output :fac_tid_d, width: 3
  output :fac_frf_r1_addr_d, width: 5
  output :fac_frf_r1_vld_d
  input :spu_fgu_fpy_ctl_d, width: 7
  output :main_clken
  output :main_clken0
  output :mul_clken
  output :div_clken
  output :vis_clken
  output :asi_clken
  output :coreon_clken
  input :l2clk
  input :scan_in
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :mbi_frf_read_en
  input :mbi_addr, width: 8
  input :mbi_run
  input :in_rngl_cdbus, width: 65
  output :fac_mbist_addr_1f, width: 8
  output :fgu_rngl_cdbus_b64
  output :fgu_rngl_cdbus_b63
  output :scan_out
  output :wmr_scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :l1clk_pm2
  wire :main_clken_local
  wire :l1clk_pm1
  wire :spares_scanin
  wire :spares_scanout
  wire :fgu_pmen_e
  wire :mbist_run_1f
  wire :core_running_status_1f, width: 8
  wire :fgu_decode_e
  wire :spu_grant_e
  wire :frf_store_fx1
  wire :frf_store_fx2
  wire :fsr_store_fx1
  wire :fpc_stfsr_en_fb
  wire :fpc_stfsr_en_fw
  wire :fgu_fld_fx3
  wire :fgu_fld_fx4
  wire :fgu_fld_fx5
  wire :fgu_fld_fb
  wire :fgu_decode_fx1
  wire :gsr_w_vld_fx2
  wire :gsr_w_vld_fx3
  wire :gsr_w_vld_fx4
  wire :rng_rd_or_wr_1f
  wire :rng_rd_or_wr_2f
  wire :rng_rd_or_wr_4f
  wire :rng_rd_or_wr_5f
  wire :dec_valid_fx2
  wire :dec_valid_fx3
  wire :dec_valid_noflush_fx4
  wire :dec_valid_noflush_fb
  wire :dec_valid_noflush_fw
  wire :dec_valid_noflush_fw1
  wire :dec_valid_noflush_fw2
  wire :spu_grant_fx1
  wire :spu_grant_fx2
  wire :spu_grant_fx3
  wire :spu_grant_fx4
  wire :spu_grant_fx5
  wire :div_engine_busy_fx1
  wire :div_engine_busy_fx2
  wire :divq_occupied_fx1
  wire :div_finish_fb
  wire :div_finish_fw
  wire :div_finish_fw1
  wire :div_finish_fw2
  wire :div_finish_fw3
  wire :fpx_itype_mul_e
  wire :itype_mul_fx1
  wire :itype_mul_fx2
  wire :itype_mul_fx3
  wire :dec_valid_imul_noflush_fx4
  wire :dec_valid_imul_noflush_fx5
  wire :dec_valid_imul_noflush_fb
  wire :dec_valid_imul_noflush_fw
  wire :dec_valid_imul_noflush_fw1
  wire :dec_valid_imul_noflush_fw2
  wire :fpx_itype_div_e
  wire :fgx_instr_e
  wire :fgx_instr_fx1
  wire :fgx_instr_fx2
  wire :fgx_instr_fx3
  wire :fgx_instr_fx5
  wire :fgx_instr_fb
  wire :fgx_instr_fw
  wire :fgx_instr_fw1
  wire :fgx_instr_fw2
  wire :global_asi_clken
  wire :rng_rd_ecc_2f
  wire :rng_wr_tid_2f, width: 3
  wire :rng_data_2f_b7_0, width: 8
  wire :mbist_frf_read_en_1f
  wire :e_00_scanin
  wire :e_00_scanout
  wire :e_01_scanin
  wire :e_01_scanout
  wire :op3_e, width: 6
  wire :opf_e, width: 8
  wire :r1_vld_e
  wire :r2_vld_e
  wire :r1_32b_e
  wire :r2_32b_e
  wire :r1_odd32b_e
  wire :r2_odd32b_e
  wire :frf_store_e
  wire :fsr_store_e
  wire :irf_w_addr_e, width: 5
  wire :spu_fpy_ctl_e, width: 7
  wire :e_02_scanin
  wire :e_02_scanout
  wire :w1_vld_e
  wire :w1_addr_e, width: 5
  wire :w1_32b_e
  wire :w1_odd32b_e
  wire :exu_w_vld_e
  wire :e_03_scanin
  wire :e_03_scanout
  wire :i, width: 20
  wire :aman_fmt_sel_e, width: 5
  wire :bman_fmt_sel_e, width: 4
  wire :aexp_fmt_sel_e, width: 10
  wire :bexp_fmt_sel_e, width: 8
  wire :fpx_itype_e, width: 3
  wire :fpx_dtype_e, width: 3
  wire :fpx_stype_e, width: 2
  wire :fpx_sign_instr_e
  wire :fpx_rnd_trunc_e
  wire :fpx_mulscc_e
  wire :fpx_saverestore_e
  wire :fpx_int_cc_vld_e
  wire :fpx_fmul8x16_e
  wire :fpx_fmul8x16au_e
  wire :fpx_fmul8x16al_e
  wire :fpx_fmul8sux16_e
  wire :fpx_fmul8ulx16_e
  wire :fpx_fmuld8sux16_e
  wire :fpx_fmuld8ulx16_e
  wire :fpx_nv_vld_e
  wire :fpx_of_vld_e
  wire :fpx_uf_vld_e
  wire :fpx_dz_vld_e
  wire :fpx_nx_vld_e
  wire :fpx_unfin_vld_e
  wire :fgx_mvcond_e
  wire :fgx_mvucond_e
  wire :fgx_abs_e
  wire :fgx_neg_e
  wire :fgx_logical_e
  wire :fgx_expand_e
  wire :fgx_merge_e
  wire :fgx_align_e
  wire :fgx_shuffle_e
  wire :fgx_pack16_e
  wire :fgx_pack32_e
  wire :fgx_packfix_e
  wire :fgx_pdist_e
  wire :fgx_popc_e
  wire :fgx_siam_e
  wire :q_fgx_pdist_e
  wire :fst_fmt_sel_e, width: 4
  wire :q_aman_fmt_sel_e, width: 4
  wire :q_bman_fmt_sel_e, width: 4
  wire :q_aexp_fmt_sel_e, width: 8
  wire :q_bexp_fmt_sel_e, width: 3
  wire :fpx_sp_dest_e
  wire :q_w1_vld_e, width: 2
  wire :cc_target_e, width: 2
  wire :pre_fcc_vld_e, width: 4
  wire :i_fsr_w2_vld_fb, width: 3
  wire :div_finish_fltd_fb
  wire :div_finish_flts_fb
  wire :fsr_w1_qvld_fb
  wire :fsr_w1_vld_fb, width: 2
  wire :pre_fcc_vld_fb
  wire :fcc_vld_fb, width: 4
  wire :fsr_w2_qvld_fb
  wire :fsr0_sel_fb, width: 6
  wire :fsr1_sel_fb, width: 6
  wire :fsr2_sel_fb, width: 6
  wire :fsr3_sel_fb, width: 6
  wire :fsr4_sel_fb, width: 6
  wire :fsr5_sel_fb, width: 6
  wire :fsr6_sel_fb, width: 6
  wire :fsr7_sel_fb, width: 6
  wire :q_r1_vld_e, width: 2
  wire :q_r2_vld_e, width: 2
  wire :force_swap_blta_e
  wire :force_noswap_blta_e
  wire :xr_mode_e
  wire :rs1_sel_e, width: 5
  wire :rs2_sel_e, width: 4
  wire :rnd_8x16_e, width: 2
  wire :result_sel_e, width: 6
  wire :div_valid_e
  wire :pre_div_flush_fx3
  wire :div_dec_issue_fx3
  wire :divq_valid_e
  wire :div_engine_busy_e
  wire :div_finish_early
  wire :div_dec_issue_e
  wire :div_divq_issue_e
  wire :div_divq_load_e
  wire :div_hold_e
  wire :divq_occupied_e
  wire :div_tid_in_e, width: 3
  wire :divq_tid_fx1, width: 3
  wire :div_tid_fx1, width: 3
  wire :div_irf_addr_in_e, width: 5
  wire :divq_irf_addr_fx1, width: 5
  wire :div_irf_addr_fx1, width: 5
  wire :div_cc_vld_in_e
  wire :divq_cc_vld_fx1
  wire :div_cc_vld_fx1
  wire :div_odd32b_in_e
  wire :divq_odd32b_fx1
  wire :div_odd32b_fx1
  wire :div_32b_in_e
  wire :divq_32b_fx1
  wire :div_32b_fx1
  wire :div_frf_addr_in_e, width: 5
  wire :divq_frf_addr_fx1, width: 5
  wire :div_frf_addr_fx1, width: 5
  wire :divq_tid_in_e, width: 3
  wire :divq_irf_addr_in_e, width: 5
  wire :divq_cc_vld_in_e
  wire :divq_odd32b_in_e
  wire :divq_32b_in_e
  wire :divq_frf_addr_in_e, width: 5
  wire :div_control_e, width: 5
  wire :fx1_00_scanin
  wire :fx1_00_scanout
  wire :opf_fx1, width: 4
  wire :fpx_int_cc_vld_fx1
  wire :fgx_mvcond_fx1
  wire :fgx_mvucond_fx1
  wire :fgx_abs_fx1
  wire :fgx_neg_fx1
  wire :fgx_logical_fx1
  wire :fgx_expand_fx1
  wire :fgx_merge_fx1
  wire :fgx_align_fx1
  wire :fgx_shuffle_fx1
  wire :fgx_pack16_fx1
  wire :fgx_pack32_fx1
  wire :fgx_packfix_fx1
  wire :fgx_popc_fx1
  wire :i_fgx_siam_fx1
  wire :rnd_8x16_fx1, width: 2
  wire :result_sel_fx1, width: 6
  wire :i_exu_w_vld_fx1
  wire :irf_w_addr_fx1, width: 5
  wire :div_dec_issue_fx1
  wire :div_divq_issue_fx1
  wire :spu_fpy_ctl_fx1, width: 6
  wire :fx1_01_scanin
  wire :fx1_01_scanout
  wire :w1_addr_fx1, width: 5
  wire :w1_32b_fx1
  wire :tid_fx1, width: 3
  wire :q_w1_vld_fx1, width: 2
  wire :cerer_frf_fx1
  wire :ceter_pscce_fx1, width: 8
  wire :fx1_02_scanin
  wire :fx1_02_scanout
  wire :pre_fcc_vld_fx1, width: 4
  wire :fgx_pack_sel_fx1
  wire :fgx_moves_fx1
  wire :fgx_siam_fx1
  wire :exu_w_vld_fx1
  wire :q_div_default_res_fx3
  wire :div_default_res_fx3
  wire :dec_flush_fx3
  wire :divide_completion_fx1, width: 8
  wire :tid_fx3, width: 3
  wire :fx2_00_scanin
  wire :fx2_00_scanout
  wire :w1_addr_fx2, width: 5
  wire :w1_32b_fx2
  wire :w1_odd32b_fx2
  wire :tid_fx2, width: 3
  wire :i_exu_w_vld_fx2
  wire :irf_w_addr_fx2, width: 5
  wire :fx2_01_scanin
  wire :fx2_01_scanout
  wire :rnd_8x16_fx2, width: 2
  wire :result_sel_fx2, width: 6
  wire :fpx_int_cc_vld_fx2
  wire :dec_flush_fx2
  wire :i_pre_fcc_vld_fx2, width: 4
  wire :div_dec_issue_fx2
  wire :div_divq_issue_fx2
  wire :itype_fx2, width: 3
  wire :spu_fpy_ctl_fx2, width: 6
  wire :rs2_sel_fx2_b2
  wire :fx2_02_scanin
  wire :fx2_02_scanout
  wire :exu_flush_fx2
  wire :rng_wr_tid_3f, width: 3
  wire :dec_valid_noflush_fx2
  wire :exu_w_vld_fx2
  wire :pre_fcc_vld_fx2
  wire :i_fld_fcc_vld_fx2, width: 2
  wire :scff_sel_fx2, width: 4
  wire :accum_sel_fx2, width: 7
  wire :fx3_00_scanin
  wire :fx3_00_scanout
  wire :w1_addr_fx3, width: 5
  wire :w1_32b_fx3
  wire :w1_odd32b_fx3
  wire :result_sel_fx3, width: 6
  wire :i_exu_w_vld_fx3
  wire :irf_w_addr_fx3, width: 5
  wire :fpx_int_cc_vld_fx3
  wire :i_pre_div_flush_fx3
  wire :itype_fx3, width: 3
  wire :spu_fpy_ctl_fx3
  wire :i_pre_fcc_vld_fx3
  wire :i_dec_valid_noflush_fx3
  wire :fx3_01_scanin
  wire :fx3_01_scanout
  wire :pre_fcc_vld_fx3
  wire :dec_valid_noflush_fx3
  wire :dec_valid_imul_noflush_fx3
  wire :exu_w_vld_fx3
  wire :fx4_00_scanin
  wire :fx4_00_scanout
  wire :w1_addr_fx4, width: 5
  wire :w1_32b_fx4
  wire :w1_odd32b_fx4
  wire :tid_fx4, width: 3
  wire :exu_w_vld_fx4
  wire :i_irf_w_addr_fx4, width: 5
  wire :i_int_cc_vld_fx4
  wire :spu_fpy_ctl_fx4
  wire :pre_fcc_vld_fx4
  wire :irf_result_tid_fx4, width: 3
  wire :irf_w_addr_fx4, width: 5
  wire :exu_cc_vld_fx4
  wire :fx5_00_scanin
  wire :fx5_00_scanout
  wire :w1_addr_fx5, width: 5
  wire :w1_32b_fx5
  wire :w1_odd32b_fx5
  wire :tid_fx5, width: 3
  wire :i_exu_w_vld_fx5
  wire :irf_result_tid_fx5_b2
  wire :exu_cc_vld_fx5
  wire :pre_fcc_vld_fx5
  wire :div_finish_int_fb
  wire :fb_00_scanin
  wire :fb_00_scanout
  wire :fw_00_scanin
  wire :fw_00_scanout
  wire :w1_addr_fw_b4
  wire :fw_01_scanin
  wire :fw_01_scanout
  wire :i_fsr0_sel_fw, width: 4
  wire :i_fsr1_sel_fw, width: 4
  wire :i_fsr2_sel_fw, width: 4
  wire :i_fsr3_sel_fw, width: 4
  wire :i_fsr4_sel_fw, width: 4
  wire :i_fsr5_sel_fw, width: 4
  wire :i_fsr6_sel_fw, width: 4
  wire :i_fsr7_sel_fw, width: 4
  wire :lsu_fgu_fld_tid_fw, width: 3
  wire :i_fsr_w2_vld_fw, width: 2
  wire :fsr_w2_vld_fw, width: 2
  wire :fprs_frf_ctl_scanin
  wire :fprs_frf_ctl_scanout
  wire :fprs_w1_addr
  wire :fprs_w1_tid, width: 3
  wire :fprs_w1_vld, width: 2
  wire :fprs_w2_addr
  wire :fprs_w2_tid, width: 3
  wire :fprs_w2_vld, width: 2
  wire :fprs_tid0_sel, width: 4
  wire :rng_wr_fprs_3f
  wire :din_fprs_tid0, width: 3
  wire :fprs_tid0, width: 3
  wire :fprstid0_wmr_scanin
  wire :fprstid0_wmr_scanout
  wire :fprs_tid0_
  wire :fprs_tid1_sel, width: 4
  wire :din_fprs_tid1, width: 3
  wire :fprs_tid1, width: 3
  wire :fprstid1_wmr_scanin
  wire :fprstid1_wmr_scanout
  wire :fprs_tid1_
  wire :fprs_tid2_sel, width: 4
  wire :din_fprs_tid2, width: 3
  wire :fprs_tid2, width: 3
  wire :fprstid2_wmr_scanin
  wire :fprstid2_wmr_scanout
  wire :fprs_tid2_
  wire :fprs_tid3_sel, width: 4
  wire :din_fprs_tid3, width: 3
  wire :fprs_tid3, width: 3
  wire :fprstid3_wmr_scanin
  wire :fprstid3_wmr_scanout
  wire :fprs_tid3_
  wire :fprs_tid4_sel, width: 4
  wire :din_fprs_tid4, width: 3
  wire :fprs_tid4, width: 3
  wire :fprstid4_wmr_scanin
  wire :fprstid4_wmr_scanout
  wire :fprs_tid4_
  wire :fprs_tid5_sel, width: 4
  wire :din_fprs_tid5, width: 3
  wire :fprs_tid5, width: 3
  wire :fprstid5_wmr_scanin
  wire :fprstid5_wmr_scanout
  wire :fprs_tid5_
  wire :fprs_tid6_sel, width: 4
  wire :din_fprs_tid6, width: 3
  wire :fprs_tid6, width: 3
  wire :fprstid6_wmr_scanin
  wire :fprstid6_wmr_scanout
  wire :fprs_tid6_
  wire :fprs_tid7_sel, width: 4
  wire :din_fprs_tid7, width: 3
  wire :fprs_tid7, width: 3
  wire :fprstid7_wmr_scanin
  wire :fprstid7_wmr_scanout
  wire :fprs_tid7_
  wire :din_rng_fprs, width: 3
  wire :fprs_rng_scanin
  wire :fprs_rng_scanout
  wire :rng_stg1_scanin
  wire :rng_stg1_scanout
  wire :rng_ctl_1f
  wire :rng_valid_1f
  wire :rng_data_1f, width: 15
  wire :rng_data_1f_b7_0, width: 8
  wire :rng_rd_1f
  wire :rng_wr_1f
  wire :rng_rd_gsr_1f
  wire :rng_wr_gsr_1f
  wire :rng_rd_fprs_1f
  wire :rng_wr_fprs_1f
  wire :rng_rd_ecc_1f
  wire :rng_stg2_scanin
  wire :rng_stg2_scanout
  wire :rng_wr_gsr_2f
  wire :rng_rd_gsr_2f
  wire :rng_rd_fprs_2f
  wire :rng_wr_fprs_2f
  wire :rng_6463_scanin
  wire :rng_6463_scanout
  wire :rng_ctl_2f
  wire :rng_valid_2f
  wire :rng_ctl_3f
  wire :rng_cdbus_3f_b63
  wire :rng_valid_3f
  wire :rng_stg3_scanin
  wire :rng_stg3_scanout
  wire :rng_rd_gsr_3f
  wire :rng_rd_fprs_3f
  wire :rng_rd_ecc_3f
  wire :rng_b64_default_sel
  wire :rng_stg4_scanin
  wire :rng_stg4_scanout
  wire :vss
  wire :vdd
  wire :clkgen_freerun_l1en
  wire :e_00_din, width: 10
  wire :e_00_dout, width: 10
  wire :e_01_din, width: 37
  wire :e_01_dout, width: 37
  wire :e_02_din, width: 17
  wire :e_02_dout, width: 17
  wire :e_03_din, width: 9
  wire :e_03_dout, width: 9
  wire :fx1_00_din, width: 128
  wire :fx1_00_dout, width: 128
  wire :fx1_01_din, width: 21
  wire :fx1_01_dout, width: 21
  wire :fx1_02_dout, width: 4
  wire :fx2_00_din, width: 16
  wire :fx2_00_dout, width: 16
  wire :fx2_01_din, width: 60
  wire :fx2_01_dout, width: 60
  wire :fx2_02_din, width: 3
  wire :fx2_02_dout, width: 3
  wire :fx3_00_din, width: 52
  wire :fx3_00_dout, width: 52
  wire :fx3_01_din, width: 3
  wire :fx3_01_dout, width: 3
  wire :fx4_00_din, width: 31
  wire :fx4_00_dout, width: 31
  wire :fx5_00_din, width: 26
  wire :fx5_00_dout, width: 26
  wire :fb_00_din, width: 25
  wire :fb_00_dout, width: 25
  wire :fw_00_din, width: 21
  wire :fw_00_dout, width: 21
  wire :fw_01_din, width: 53
  wire :fw_01_dout, width: 53
  wire :fprs_frf_ctl_din, width: 12
  wire :fprs_frf_ctl_dout, width: 12
  wire :fprstid0_dout, width: 3
  wire :fprstid1_dout, width: 3
  wire :fprstid2_dout, width: 3
  wire :fprstid3_dout, width: 3
  wire :fprstid4_dout, width: 3
  wire :fprstid5_dout, width: 3
  wire :fprstid6_dout, width: 3
  wire :fprstid7_dout, width: 3
  wire :fprs_rng_dout, width: 3
  wire :rng_stg1_din, width: 25
  wire :rng_stg1_dout, width: 25
  wire :rng_stg2_din, width: 17
  wire :rng_stg2_dout, width: 17
  wire :rng_6463_din, width: 6
  wire :rng_6463_dout, width: 6
  wire :rng_stg3_din, width: 9
  wire :rng_stg3_dout, width: 9
  wire :rng_stg4_din, width: 5
  wire :rng_stg4_dout, width: 5
  wire :aman_fmt_sel_e_0_0
  wire :aman_fmt_sel_e_1_1
  wire :aman_fmt_sel_e_2_2
  wire :aman_fmt_sel_e_3_3
  wire :aman_fmt_sel_e_4_4
  wire :bman_fmt_sel_e_0_0
  wire :bman_fmt_sel_e_1_1
  wire :bman_fmt_sel_e_2_2
  wire :bman_fmt_sel_e_3_3
  wire :aexp_fmt_sel_e_0_0
  wire :aexp_fmt_sel_e_1_1
  wire :aexp_fmt_sel_e_2_2
  wire :aexp_fmt_sel_e_3_3
  wire :aexp_fmt_sel_e_4_4
  wire :aexp_fmt_sel_e_5_5
  wire :aexp_fmt_sel_e_6_6
  wire :aexp_fmt_sel_e_7_7
  wire :aexp_fmt_sel_e_9_9
  wire :bexp_fmt_sel_e_0_0
  wire :bexp_fmt_sel_e_1_1
  wire :bexp_fmt_sel_e_2_2
  wire :bexp_fmt_sel_e_4_4
  wire :bexp_fmt_sel_e_5_5
  wire :bexp_fmt_sel_e_6_6
  wire :bexp_fmt_sel_e_7_7
  wire :fpx_itype_e_0_0
  wire :fpx_itype_e_1_1
  wire :fpx_itype_e_2_2
  wire :fpx_dtype_e_0_0
  wire :fpx_dtype_e_1_1
  wire :fpx_dtype_e_2_2
  wire :fpx_stype_e_0_0
  wire :fpx_stype_e_1_1
  wire :fst_fmt_sel_e_0_0
  wire :fst_fmt_sel_e_1_1
  wire :fst_fmt_sel_e_2_2
  wire :fst_fmt_sel_e_3_3
  wire :q_aman_fmt_sel_e_0_0
  wire :q_aman_fmt_sel_e_1_1
  wire :q_aman_fmt_sel_e_2_2
  wire :q_aman_fmt_sel_e_3_3
  wire :q_bman_fmt_sel_e_0_0
  wire :q_bman_fmt_sel_e_1_1
  wire :q_bman_fmt_sel_e_2_2
  wire :q_bman_fmt_sel_e_3_3
  wire :fac_bman_fmt_sel_e_4_4
  wire :q_aexp_fmt_sel_e_0_0
  wire :q_aexp_fmt_sel_e_7_7
  wire :q_bexp_fmt_sel_e_0_0
  wire :q_bexp_fmt_sel_e_2_2
  wire :q_w1_vld_e_0_0
  wire :q_w1_vld_e_1_1
  wire :pre_fcc_vld_e_0_0
  wire :pre_fcc_vld_e_1_1
  wire :pre_fcc_vld_e_2_2
  wire :pre_fcc_vld_e_3_3
  wire :i_fsr_w2_vld_fb_0_0
  wire :i_fsr_w2_vld_fb_1_1
  wire :i_fsr_w2_vld_fb_2_2
  wire :fsr0_sel_fb_2_0, width: 3
  wire :fsr0_sel_fb_3_3
  wire :fsr0_sel_fb_4_4
  wire :fsr0_sel_fb_5_5
  wire :fsr1_sel_fb_2_0, width: 3
  wire :fsr1_sel_fb_3_3
  wire :fsr1_sel_fb_4_4
  wire :fsr1_sel_fb_5_5
  wire :fsr2_sel_fb_2_0, width: 3
  wire :fsr2_sel_fb_3_3
  wire :fsr2_sel_fb_4_4
  wire :fsr2_sel_fb_5_5
  wire :fsr3_sel_fb_2_0, width: 3
  wire :fsr3_sel_fb_3_3
  wire :fsr3_sel_fb_4_4
  wire :fsr3_sel_fb_5_5
  wire :fsr4_sel_fb_2_0, width: 3
  wire :fsr4_sel_fb_3_3
  wire :fsr4_sel_fb_4_4
  wire :fsr4_sel_fb_5_5
  wire :fsr5_sel_fb_2_0, width: 3
  wire :fsr5_sel_fb_3_3
  wire :fsr5_sel_fb_4_4
  wire :fsr5_sel_fb_5_5
  wire :fsr6_sel_fb_2_0, width: 3
  wire :fsr6_sel_fb_3_3
  wire :fsr6_sel_fb_4_4
  wire :fsr6_sel_fb_5_5
  wire :fsr7_sel_fb_2_0, width: 3
  wire :fsr7_sel_fb_3_3
  wire :fsr7_sel_fb_4_4
  wire :fsr7_sel_fb_5_5
  wire :q_r1_vld_e_0_0
  wire :q_r1_vld_e_1_1
  wire :q_r2_vld_e_0_0
  wire :q_r2_vld_e_1_1
  wire :fac_rs2_rotate_sel_e_0_0
  wire :fac_rs2_rotate_sel_e_1_1
  wire :fac_rs2_rotate_sel_e_2_2
  wire :fac_rs2_rotate_sel_e_3_3
  wire :fac_rs2_rotate_sel_e_4_4
  wire :fac_i2f_sel_e_0_0
  wire :fac_i2f_sel_e_1_1
  wire :rs1_sel_e_0_0
  wire :rs1_sel_e_1_1
  wire :rs1_sel_e_2_2
  wire :rs1_sel_e_3_3
  wire :rs2_sel_e_0_0
  wire :rs2_sel_e_1_1
  wire :rs2_sel_e_2_2
  wire :rnd_8x16_e_0_0
  wire :rnd_8x16_e_1_1
  wire :result_sel_e_0_0
  wire :result_sel_e_1_1
  wire :result_sel_e_2_2
  wire :result_sel_e_3_3
  wire :result_sel_e_4_4
  wire :result_sel_e_5_5
  wire :div_control_e_0_0
  wire :div_control_e_1_1
  wire :div_control_e_2_2
  wire :div_control_e_3_3
  wire :div_control_e_4_4
  wire :divide_completion_fx1_0_0
  wire :divide_completion_fx1_1_1
  wire :divide_completion_fx1_2_2
  wire :divide_completion_fx1_3_3
  wire :divide_completion_fx1_4_4
  wire :divide_completion_fx1_5_5
  wire :divide_completion_fx1_6_6
  wire :divide_completion_fx1_7_7
  wire :fac_pre_fcc_vld_fx2_0_0
  wire :fac_pre_fcc_vld_fx2_1_1
  wire :fac_pre_fcc_vld_fx2_2_2
  wire :fac_pre_fcc_vld_fx2_3_3
  wire :i_fld_fcc_vld_fx2_1_1
  wire :scff_sel_fx2_0_0
  wire :scff_sel_fx2_1_1
  wire :scff_sel_fx2_2_2
  wire :scff_sel_fx2_3_3
  wire :accum_sel_fx2_0_0
  wire :accum_sel_fx2_1_1
  wire :accum_sel_fx2_2_2
  wire :accum_sel_fx2_3_3
  wire :accum_sel_fx2_4_4
  wire :accum_sel_fx2_5_5
  wire :accum_sel_fx2_6_6
  wire :fgu_exu_w_vld_fx5_0_0
  wire :fgu_exu_w_vld_fx5_1_1
  wire :fsr_w2_vld_fw_0_0
  wire :fsr_w2_vld_fw_1_1
  wire :fac_fsr0_sel_fw_0_0
  wire :fac_fsr0_sel_fw_2_1, width: 2
  wire :fac_fsr0_sel_fw_3_3
  wire :fac_fsr0_sel_fw_5_4, width: 2
  wire :fac_fsr1_sel_fw_0_0
  wire :fac_fsr1_sel_fw_2_1, width: 2
  wire :fac_fsr1_sel_fw_3_3
  wire :fac_fsr1_sel_fw_5_4, width: 2
  wire :fac_fsr2_sel_fw_0_0
  wire :fac_fsr2_sel_fw_2_1, width: 2
  wire :fac_fsr2_sel_fw_3_3
  wire :fac_fsr2_sel_fw_5_4, width: 2
  wire :fac_fsr3_sel_fw_0_0
  wire :fac_fsr3_sel_fw_2_1, width: 2
  wire :fac_fsr3_sel_fw_3_3
  wire :fac_fsr3_sel_fw_5_4, width: 2
  wire :fac_fsr4_sel_fw_0_0
  wire :fac_fsr4_sel_fw_2_1, width: 2
  wire :fac_fsr4_sel_fw_3_3
  wire :fac_fsr4_sel_fw_5_4, width: 2
  wire :fac_fsr5_sel_fw_0_0
  wire :fac_fsr5_sel_fw_2_1, width: 2
  wire :fac_fsr5_sel_fw_3_3
  wire :fac_fsr5_sel_fw_5_4, width: 2
  wire :fac_fsr6_sel_fw_0_0
  wire :fac_fsr6_sel_fw_2_1, width: 2
  wire :fac_fsr6_sel_fw_3_3
  wire :fac_fsr6_sel_fw_5_4, width: 2
  wire :fac_fsr7_sel_fw_0_0
  wire :fac_fsr7_sel_fw_2_1, width: 2
  wire :fac_fsr7_sel_fw_3_3
  wire :fac_fsr7_sel_fw_5_4, width: 2
  wire :fprs_tid0_sel_0_0
  wire :fprs_tid0_sel_1_1
  wire :fprs_tid0_sel_2_2
  wire :fprs_tid0_sel_3_3
  wire :din_fprs_tid0_0_0
  wire :din_fprs_tid0_1_1
  wire :din_fprs_tid0_2_2
  wire :fprs_tid0_1_0, width: 2
  wire :fprs_tid0_2_2
  wire :fprs_tid1_sel_0_0
  wire :fprs_tid1_sel_1_1
  wire :fprs_tid1_sel_2_2
  wire :fprs_tid1_sel_3_3
  wire :din_fprs_tid1_0_0
  wire :din_fprs_tid1_1_1
  wire :din_fprs_tid1_2_2
  wire :fprs_tid1_1_0, width: 2
  wire :fprs_tid1_2_2
  wire :fprs_tid2_sel_0_0
  wire :fprs_tid2_sel_1_1
  wire :fprs_tid2_sel_2_2
  wire :fprs_tid2_sel_3_3
  wire :din_fprs_tid2_0_0
  wire :din_fprs_tid2_1_1
  wire :din_fprs_tid2_2_2
  wire :fprs_tid2_1_0, width: 2
  wire :fprs_tid2_2_2
  wire :fprs_tid3_sel_0_0
  wire :fprs_tid3_sel_1_1
  wire :fprs_tid3_sel_2_2
  wire :fprs_tid3_sel_3_3
  wire :din_fprs_tid3_0_0
  wire :din_fprs_tid3_1_1
  wire :din_fprs_tid3_2_2
  wire :fprs_tid3_1_0, width: 2
  wire :fprs_tid3_2_2
  wire :fprs_tid4_sel_0_0
  wire :fprs_tid4_sel_1_1
  wire :fprs_tid4_sel_2_2
  wire :fprs_tid4_sel_3_3
  wire :din_fprs_tid4_0_0
  wire :din_fprs_tid4_1_1
  wire :din_fprs_tid4_2_2
  wire :fprs_tid4_1_0, width: 2
  wire :fprs_tid4_2_2
  wire :fprs_tid5_sel_0_0
  wire :fprs_tid5_sel_1_1
  wire :fprs_tid5_sel_2_2
  wire :fprs_tid5_sel_3_3
  wire :din_fprs_tid5_0_0
  wire :din_fprs_tid5_1_1
  wire :din_fprs_tid5_2_2
  wire :fprs_tid5_1_0, width: 2
  wire :fprs_tid5_2_2
  wire :fprs_tid6_sel_0_0
  wire :fprs_tid6_sel_1_1
  wire :fprs_tid6_sel_2_2
  wire :fprs_tid6_sel_3_3
  wire :din_fprs_tid6_0_0
  wire :din_fprs_tid6_1_1
  wire :din_fprs_tid6_2_2
  wire :fprs_tid6_1_0, width: 2
  wire :fprs_tid6_2_2
  wire :fprs_tid7_sel_0_0
  wire :fprs_tid7_sel_1_1
  wire :fprs_tid7_sel_2_2
  wire :fprs_tid7_sel_3_3
  wire :din_fprs_tid7_0_0
  wire :din_fprs_tid7_1_1
  wire :din_fprs_tid7_2_2
  wire :fprs_tid7_1_0, width: 2
  wire :fprs_tid7_2_2
  wire :i_fsr7_sel_fw_0_0
  wire :i_fsr7_sel_fw_3_3
  wire :i_fsr6_sel_fw_0_0
  wire :i_fsr6_sel_fw_3_3
  wire :i_fsr5_sel_fw_0_0
  wire :i_fsr5_sel_fw_3_3
  wire :i_fsr4_sel_fw_0_0
  wire :i_fsr4_sel_fw_3_3
  wire :i_fsr3_sel_fw_0_0
  wire :i_fsr3_sel_fw_3_3
  wire :i_fsr2_sel_fw_0_0
  wire :i_fsr2_sel_fw_3_3
  wire :i_fsr1_sel_fw_0_0
  wire :i_fsr1_sel_fw_3_3
  wire :i_fsr0_sel_fw_0_0
  wire :i_fsr0_sel_fw_3_3

  instance :clkgen_freerun, FguFacCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_freerun, :l2clk]
  port :clkgen_freerun_l1en => [:clkgen_freerun, :l1en]
  port :pce_ov => [:clkgen_freerun, :pce_ov]
  port :stop => [:clkgen_freerun, :stop]
  port :se => [:clkgen_freerun, :se]
  port [:clkgen_freerun, :l1clk] => :l1clk

  instance :clkgen_coreon, FguFacCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_coreon, :l2clk]
  port :coreon_clken => [:clkgen_coreon, :l1en]
  port :pce_ov => [:clkgen_coreon, :pce_ov]
  port :stop => [:clkgen_coreon, :stop]
  port :se => [:clkgen_coreon, :se]
  port [:clkgen_coreon, :l1clk] => :l1clk_pm2

  instance :clkgen_main, FguFacCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_main, :l2clk]
  port :main_clken_local => [:clkgen_main, :l1en]
  port :pce_ov => [:clkgen_main, :pce_ov]
  port :stop => [:clkgen_main, :stop]
  port :se => [:clkgen_main, :se]
  port [:clkgen_main, :l1clk] => :l1clk_pm1

  instance :spares, FguFacCtlSpareCtlMacroNum5
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  instance :e_00, FguFacCtlMsffCtlMacroWidth10
  port :e_00_din => [:e_00, :din]
  port :l1clk => [:e_00, :l1clk]
  port :e_00_scanin => [:e_00, :scan_in]
  port :siclk => [:e_00, :siclk]
  port :soclk => [:e_00, :soclk]
  port [:e_00, :dout] => :e_00_dout
  port [:e_00, :scan_out] => :e_00_scanout

  instance :e_01, FguFacCtlMsffCtlMacroWidth37
  port :e_01_din => [:e_01, :din]
  port :l1clk_pm2 => [:e_01, :l1clk]
  port :e_01_scanin => [:e_01, :scan_in]
  port :siclk => [:e_01, :siclk]
  port :soclk => [:e_01, :soclk]
  port [:e_01, :dout] => :e_01_dout
  port [:e_01, :scan_out] => :e_01_scanout

  instance :e_02, FguFacCtlMsffCtlMacroWidth17
  port :e_02_din => [:e_02, :din]
  port :l1clk_pm2 => [:e_02, :l1clk]
  port :e_02_scanin => [:e_02, :scan_in]
  port :siclk => [:e_02, :siclk]
  port :soclk => [:e_02, :soclk]
  port [:e_02, :dout] => :e_02_dout
  port [:e_02, :scan_out] => :e_02_scanout

  instance :e_03, FguFacCtlMsffCtlMacroWidth9
  port :e_03_din => [:e_03, :din]
  port :l1clk_pm1 => [:e_03, :l1clk]
  port :e_03_scanin => [:e_03, :scan_in]
  port :siclk => [:e_03, :siclk]
  port :soclk => [:e_03, :soclk]
  port [:e_03, :dout] => :e_03_dout
  port [:e_03, :scan_out] => :e_03_scanout

  instance :fx1_00, FguFacCtlMsffCtlMacroWidth128
  port :fx1_00_din => [:fx1_00, :din]
  port :l1clk_pm1 => [:fx1_00, :l1clk]
  port :fx1_00_scanin => [:fx1_00, :scan_in]
  port :siclk => [:fx1_00, :siclk]
  port :soclk => [:fx1_00, :soclk]
  port [:fx1_00, :dout] => :fx1_00_dout
  port [:fx1_00, :scan_out] => :fx1_00_scanout

  instance :fx1_01, FguFacCtlMsffCtlMacroWidth21
  port :fx1_01_din => [:fx1_01, :din]
  port :l1clk_pm1 => [:fx1_01, :l1clk]
  port :fx1_01_scanin => [:fx1_01, :scan_in]
  port :siclk => [:fx1_01, :siclk]
  port :soclk => [:fx1_01, :soclk]
  port [:fx1_01, :dout] => :fx1_01_dout
  port [:fx1_01, :scan_out] => :fx1_01_scanout

  instance :fx1_02, FguFacCtlMsffCtlMacroWidth4
  port :pre_fcc_vld_e => [:fx1_02, :din]
  port :l1clk_pm1 => [:fx1_02, :l1clk]
  port :fx1_02_scanin => [:fx1_02, :scan_in]
  port :siclk => [:fx1_02, :siclk]
  port :soclk => [:fx1_02, :soclk]
  port [:fx1_02, :dout] => :fx1_02_dout
  port [:fx1_02, :scan_out] => :fx1_02_scanout

  instance :fx2_00, FguFacCtlMsffCtlMacroWidth16
  port :fx2_00_din => [:fx2_00, :din]
  port :l1clk_pm1 => [:fx2_00, :l1clk]
  port :fx2_00_scanin => [:fx2_00, :scan_in]
  port :siclk => [:fx2_00, :siclk]
  port :soclk => [:fx2_00, :soclk]
  port [:fx2_00, :dout] => :fx2_00_dout
  port [:fx2_00, :scan_out] => :fx2_00_scanout

  instance :fx2_01, FguFacCtlMsffCtlMacroWidth60
  port :fx2_01_din => [:fx2_01, :din]
  port :l1clk_pm1 => [:fx2_01, :l1clk]
  port :fx2_01_scanin => [:fx2_01, :scan_in]
  port :siclk => [:fx2_01, :siclk]
  port :soclk => [:fx2_01, :soclk]
  port [:fx2_01, :dout] => :fx2_01_dout
  port [:fx2_01, :scan_out] => :fx2_01_scanout

  instance :fx2_02, FguFacCtlMsffCtlMacroWidth3
  port :fx2_02_din => [:fx2_02, :din]
  port :l1clk_pm2 => [:fx2_02, :l1clk]
  port :fx2_02_scanin => [:fx2_02, :scan_in]
  port :siclk => [:fx2_02, :siclk]
  port :soclk => [:fx2_02, :soclk]
  port [:fx2_02, :dout] => :fx2_02_dout
  port [:fx2_02, :scan_out] => :fx2_02_scanout

  instance :fx3_00, FguFacCtlMsffCtlMacroWidth52
  port :fx3_00_din => [:fx3_00, :din]
  port :l1clk_pm1 => [:fx3_00, :l1clk]
  port :fx3_00_scanin => [:fx3_00, :scan_in]
  port :siclk => [:fx3_00, :siclk]
  port :soclk => [:fx3_00, :soclk]
  port [:fx3_00, :dout] => :fx3_00_dout
  port [:fx3_00, :scan_out] => :fx3_00_scanout

  instance :fx3_01, FguFacCtlMsffCtlMacroWidth3
  port :fx3_01_din => [:fx3_01, :din]
  port :l1clk_pm2 => [:fx3_01, :l1clk]
  port :fx3_01_scanin => [:fx3_01, :scan_in]
  port :siclk => [:fx3_01, :siclk]
  port :soclk => [:fx3_01, :soclk]
  port [:fx3_01, :dout] => :fx3_01_dout
  port [:fx3_01, :scan_out] => :fx3_01_scanout

  instance :fx4_00, FguFacCtlMsffCtlMacroWidth31
  port :fx4_00_din => [:fx4_00, :din]
  port :l1clk_pm1 => [:fx4_00, :l1clk]
  port :fx4_00_scanin => [:fx4_00, :scan_in]
  port :siclk => [:fx4_00, :siclk]
  port :soclk => [:fx4_00, :soclk]
  port [:fx4_00, :dout] => :fx4_00_dout
  port [:fx4_00, :scan_out] => :fx4_00_scanout

  instance :fx5_00, FguFacCtlMsffCtlMacroWidth26
  port :fx5_00_din => [:fx5_00, :din]
  port :l1clk_pm1 => [:fx5_00, :l1clk]
  port :fx5_00_scanin => [:fx5_00, :scan_in]
  port :siclk => [:fx5_00, :siclk]
  port :soclk => [:fx5_00, :soclk]
  port [:fx5_00, :dout] => :fx5_00_dout
  port [:fx5_00, :scan_out] => :fx5_00_scanout

  instance :fb_00, FguFacCtlMsffCtlMacroWidth25
  port :fb_00_din => [:fb_00, :din]
  port :l1clk_pm1 => [:fb_00, :l1clk]
  port :fb_00_scanin => [:fb_00, :scan_in]
  port :siclk => [:fb_00, :siclk]
  port :soclk => [:fb_00, :soclk]
  port [:fb_00, :dout] => :fb_00_dout
  port [:fb_00, :scan_out] => :fb_00_scanout

  instance :fw_00, FguFacCtlMsffCtlMacroWidth21
  port :fw_00_din => [:fw_00, :din]
  port :l1clk_pm1 => [:fw_00, :l1clk]
  port :fw_00_scanin => [:fw_00, :scan_in]
  port :siclk => [:fw_00, :siclk]
  port :soclk => [:fw_00, :soclk]
  port [:fw_00, :dout] => :fw_00_dout
  port [:fw_00, :scan_out] => :fw_00_scanout

  instance :fw_01, FguFacCtlMsffCtlMacroWidth53
  port :fw_01_din => [:fw_01, :din]
  port :l1clk_pm2 => [:fw_01, :l1clk]
  port :fw_01_scanin => [:fw_01, :scan_in]
  port :siclk => [:fw_01, :siclk]
  port :soclk => [:fw_01, :soclk]
  port [:fw_01, :dout] => :fw_01_dout
  port [:fw_01, :scan_out] => :fw_01_scanout

  instance :fprs_frf_ctl, FguFacCtlMsffCtlMacroWidth12
  port :fprs_frf_ctl_din => [:fprs_frf_ctl, :din]
  port :l1clk_pm1 => [:fprs_frf_ctl, :l1clk]
  port :fprs_frf_ctl_scanin => [:fprs_frf_ctl, :scan_in]
  port :siclk => [:fprs_frf_ctl, :siclk]
  port :soclk => [:fprs_frf_ctl, :soclk]
  port [:fprs_frf_ctl, :dout] => :fprs_frf_ctl_dout
  port [:fprs_frf_ctl, :scan_out] => :fprs_frf_ctl_scanout

  instance :fprstid0, FguFacCtlMsffCtlMacroWidth3
  port :din_fprs_tid0 => [:fprstid0, :din]
  port :l1clk_pm1 => [:fprstid0, :l1clk]
  port :fprstid0_wmr_scanin => [:fprstid0, :scan_in]
  port :spc_aclk_wmr => [:fprstid0, :siclk]
  port :soclk => [:fprstid0, :soclk]
  port [:fprstid0, :dout] => :fprstid0_dout
  port [:fprstid0, :scan_out] => :fprstid0_wmr_scanout

  instance :fprstid1, FguFacCtlMsffCtlMacroWidth3
  port :din_fprs_tid1 => [:fprstid1, :din]
  port :l1clk_pm1 => [:fprstid1, :l1clk]
  port :fprstid1_wmr_scanin => [:fprstid1, :scan_in]
  port :spc_aclk_wmr => [:fprstid1, :siclk]
  port :soclk => [:fprstid1, :soclk]
  port [:fprstid1, :dout] => :fprstid1_dout
  port [:fprstid1, :scan_out] => :fprstid1_wmr_scanout

  instance :fprstid2, FguFacCtlMsffCtlMacroWidth3
  port :din_fprs_tid2 => [:fprstid2, :din]
  port :l1clk_pm1 => [:fprstid2, :l1clk]
  port :fprstid2_wmr_scanin => [:fprstid2, :scan_in]
  port :spc_aclk_wmr => [:fprstid2, :siclk]
  port :soclk => [:fprstid2, :soclk]
  port [:fprstid2, :dout] => :fprstid2_dout
  port [:fprstid2, :scan_out] => :fprstid2_wmr_scanout

  instance :fprstid3, FguFacCtlMsffCtlMacroWidth3
  port :din_fprs_tid3 => [:fprstid3, :din]
  port :l1clk_pm1 => [:fprstid3, :l1clk]
  port :fprstid3_wmr_scanin => [:fprstid3, :scan_in]
  port :spc_aclk_wmr => [:fprstid3, :siclk]
  port :soclk => [:fprstid3, :soclk]
  port [:fprstid3, :dout] => :fprstid3_dout
  port [:fprstid3, :scan_out] => :fprstid3_wmr_scanout

  instance :fprstid4, FguFacCtlMsffCtlMacroWidth3
  port :din_fprs_tid4 => [:fprstid4, :din]
  port :l1clk_pm1 => [:fprstid4, :l1clk]
  port :fprstid4_wmr_scanin => [:fprstid4, :scan_in]
  port :spc_aclk_wmr => [:fprstid4, :siclk]
  port :soclk => [:fprstid4, :soclk]
  port [:fprstid4, :dout] => :fprstid4_dout
  port [:fprstid4, :scan_out] => :fprstid4_wmr_scanout

  instance :fprstid5, FguFacCtlMsffCtlMacroWidth3
  port :din_fprs_tid5 => [:fprstid5, :din]
  port :l1clk_pm1 => [:fprstid5, :l1clk]
  port :fprstid5_wmr_scanin => [:fprstid5, :scan_in]
  port :spc_aclk_wmr => [:fprstid5, :siclk]
  port :soclk => [:fprstid5, :soclk]
  port [:fprstid5, :dout] => :fprstid5_dout
  port [:fprstid5, :scan_out] => :fprstid5_wmr_scanout

  instance :fprstid6, FguFacCtlMsffCtlMacroWidth3
  port :din_fprs_tid6 => [:fprstid6, :din]
  port :l1clk_pm1 => [:fprstid6, :l1clk]
  port :fprstid6_wmr_scanin => [:fprstid6, :scan_in]
  port :spc_aclk_wmr => [:fprstid6, :siclk]
  port :soclk => [:fprstid6, :soclk]
  port [:fprstid6, :dout] => :fprstid6_dout
  port [:fprstid6, :scan_out] => :fprstid6_wmr_scanout

  instance :fprstid7, FguFacCtlMsffCtlMacroWidth3
  port :din_fprs_tid7 => [:fprstid7, :din]
  port :l1clk_pm1 => [:fprstid7, :l1clk]
  port :fprstid7_wmr_scanin => [:fprstid7, :scan_in]
  port :spc_aclk_wmr => [:fprstid7, :siclk]
  port :soclk => [:fprstid7, :soclk]
  port [:fprstid7, :dout] => :fprstid7_dout
  port [:fprstid7, :scan_out] => :fprstid7_wmr_scanout

  instance :fprs_rng, FguFacCtlMsffCtlMacroWidth3
  port :din_rng_fprs => [:fprs_rng, :din]
  port :l1clk_pm1 => [:fprs_rng, :l1clk]
  port :fprs_rng_scanin => [:fprs_rng, :scan_in]
  port :siclk => [:fprs_rng, :siclk]
  port :soclk => [:fprs_rng, :soclk]
  port [:fprs_rng, :dout] => :fprs_rng_dout
  port [:fprs_rng, :scan_out] => :fprs_rng_scanout

  instance :rng_stg1, FguFacCtlMsffCtlMacroWidth25
  port :rng_stg1_din => [:rng_stg1, :din]
  port :l1clk_pm2 => [:rng_stg1, :l1clk]
  port :rng_stg1_scanin => [:rng_stg1, :scan_in]
  port :siclk => [:rng_stg1, :siclk]
  port :soclk => [:rng_stg1, :soclk]
  port [:rng_stg1, :dout] => :rng_stg1_dout
  port [:rng_stg1, :scan_out] => :rng_stg1_scanout

  instance :rng_stg2, FguFacCtlMsffCtlMacroWidth17
  port :rng_stg2_din => [:rng_stg2, :din]
  port :l1clk_pm1 => [:rng_stg2, :l1clk]
  port :rng_stg2_scanin => [:rng_stg2, :scan_in]
  port :siclk => [:rng_stg2, :siclk]
  port :soclk => [:rng_stg2, :soclk]
  port [:rng_stg2, :dout] => :rng_stg2_dout
  port [:rng_stg2, :scan_out] => :rng_stg2_scanout

  instance :rng_6463, FguFacCtlMsffCtlMacroWidth6
  port :rng_6463_din => [:rng_6463, :din]
  port :l1clk_pm2 => [:rng_6463, :l1clk]
  port :rng_6463_scanin => [:rng_6463, :scan_in]
  port :siclk => [:rng_6463, :siclk]
  port :soclk => [:rng_6463, :soclk]
  port [:rng_6463, :dout] => :rng_6463_dout
  port [:rng_6463, :scan_out] => :rng_6463_scanout

  instance :rng_stg3, FguFacCtlMsffCtlMacroWidth9
  port :rng_stg3_din => [:rng_stg3, :din]
  port :l1clk_pm1 => [:rng_stg3, :l1clk]
  port :rng_stg3_scanin => [:rng_stg3, :scan_in]
  port :siclk => [:rng_stg3, :siclk]
  port :soclk => [:rng_stg3, :soclk]
  port [:rng_stg3, :dout] => :rng_stg3_dout
  port [:rng_stg3, :scan_out] => :rng_stg3_scanout

  instance :rng_stg4, FguFacCtlMsffCtlMacroWidth5
  port :rng_stg4_din => [:rng_stg4, :din]
  port :l1clk_pm1 => [:rng_stg4, :l1clk]
  port :rng_stg4_scanin => [:rng_stg4, :scan_in]
  port :siclk => [:rng_stg4, :siclk]
  port :soclk => [:rng_stg4, :soclk]
  port [:rng_stg4, :dout] => :rng_stg4_dout
  port [:rng_stg4, :scan_out] => :rng_stg4_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    coreon_clken <= (((~fgu_pmen_e) | mbist_run_1f) | reduce_or(core_running_status_1f))
    _main_clken_1 = ((((((~fgu_pmen_e) | mbist_run_1f) | fgu_decode_e) | spu_grant_e) | frf_store_fx1) | frf_store_fx2)
    _main_clken_2 = ((((_main_clken_1 | fsr_store_fx1) | fac_fsr_store_fx2) | fpc_stfsr_en_fx3to5) | fpc_stfsr_en_fb)
    _main_clken_3 = (((((_main_clken_2 | fpc_stfsr_en_fw) | fgu_fld_fx3) | fgu_fld_fx4) | fgu_fld_fx5) | fgu_fld_fb)
    _main_clken_4 = (((((_main_clken_3 | fgu_decode_fx1) | gsr_w_vld_fx2) | gsr_w_vld_fx3) | gsr_w_vld_fx4) | rng_rd_or_wr_1f)
    _main_clken_5 = ((((_main_clken_4 | rng_rd_or_wr_2f) | fac_rng_rd_or_wr_3f) | rng_rd_or_wr_4f) | rng_rd_or_wr_5f)
    _main_clken_6 = ((((_main_clken_5 | fac_dec_valid_fx1) | dec_valid_fx2) | dec_valid_fx3) | dec_valid_noflush_fx4)
    _main_clken_7 = ((((_main_clken_6 | fac_dec_valid_noflush_fx5) | dec_valid_noflush_fb) | dec_valid_noflush_fw) | dec_valid_noflush_fw1)
    _main_clken_8 = (((((_main_clken_7 | dec_valid_noflush_fw2) | spu_grant_fx1) | spu_grant_fx2) | spu_grant_fx3) | spu_grant_fx4)
    _main_clken_9 = ((((_main_clken_8 | spu_grant_fx5) | div_engine_busy_fx1) | div_engine_busy_fx2) | divq_occupied_fx1)
    main_clken <= (((((_main_clken_9 | div_finish_fb) | div_finish_fw) | div_finish_fw1) | div_finish_fw2) | div_finish_fw3)
    main_clken0 <= main_clken
    main_clken_local <= main_clken
    _mul_clken_10 = ((((~fgu_pmen_e) | (fgu_decode_e & fpx_itype_mul_e)) | (fac_dec_valid_fx1 & itype_mul_fx1)) | (dec_valid_fx2 & itype_mul_fx2))
    _mul_clken_11 = (((_mul_clken_10 | (dec_valid_fx3 & itype_mul_fx3)) | dec_valid_imul_noflush_fx4) | dec_valid_imul_noflush_fx5)
    _mul_clken_12 = (((_mul_clken_11 | dec_valid_imul_noflush_fb) | dec_valid_imul_noflush_fw) | dec_valid_imul_noflush_fw1)
    _mul_clken_13 = ((((_mul_clken_12 | dec_valid_imul_noflush_fw2) | spu_grant_e) | spu_grant_fx1) | spu_grant_fx2)
    mul_clken <= (((_mul_clken_13 | spu_grant_fx3) | spu_grant_fx4) | spu_grant_fx5)
    _div_clken_14 = ((((~fgu_pmen_e) | (fgu_decode_e & fpx_itype_div_e)) | div_engine_busy_fx1) | div_engine_busy_fx2)
    _div_clken_15 = (((((_div_clken_14 | divq_occupied_fx1) | div_finish_fb) | div_finish_fw) | div_finish_fw1) | div_finish_fw2)
    div_clken <= (_div_clken_15 | div_finish_fw3)
    _vis_clken_16 = ((((((~fgu_pmen_e) | fgu_decode_fx1) | gsr_w_vld_fx2) | gsr_w_vld_fx3) | gsr_w_vld_fx4) | rng_rd_or_wr_1f)
    _vis_clken_17 = ((((_vis_clken_16 | rng_rd_or_wr_2f) | fac_rng_rd_or_wr_3f) | rng_rd_or_wr_4f) | rng_rd_or_wr_5f)
    _vis_clken_18 = (((_vis_clken_17 | (fgu_decode_e & fgx_instr_e)) | (fac_dec_valid_fx1 & fgx_instr_fx1)) | (dec_valid_fx2 & fgx_instr_fx2))
    _vis_clken_19 = ((_vis_clken_18 | (dec_valid_fx3 & fgx_instr_fx3)) | (dec_valid_noflush_fx4 & fac_fgx_instr_fx4))
    _vis_clken_20 = ((_vis_clken_19 | (fac_dec_valid_noflush_fx5 & fgx_instr_fx5)) | (dec_valid_noflush_fb & fgx_instr_fb))
    _vis_clken_21 = ((_vis_clken_20 | (dec_valid_noflush_fw & fgx_instr_fw)) | (dec_valid_noflush_fw1 & fgx_instr_fw1))
    vis_clken <= (_vis_clken_21 | (dec_valid_noflush_fw2 & fgx_instr_fw2))
    asi_clken <= global_asi_clken
    _fac_tid_d_22 = ((mbist_run_1f.replicate(3) & fac_mbist_addr_1f[7..5]) | (((~mbist_run_1f) & rng_rd_ecc_2f).replicate(3) & rng_wr_tid_2f))
    fac_tid_d <= (_fac_tid_d_22 | (((~mbist_run_1f) & (~rng_rd_ecc_2f)).replicate(3) & dec_fgu_tid_d))
    _fac_frf_r1_addr_d_23 = ((mbist_run_1f.replicate(5) & fac_mbist_addr_1f[4..0]) | (((~mbist_run_1f) & rng_rd_ecc_2f).replicate(5) & rng_data_2f_b7_0[7..3]))
    fac_frf_r1_addr_d <= (_fac_frf_r1_addr_d_23 | (((~mbist_run_1f) & (~rng_rd_ecc_2f)).replicate(5) & dec_frf_r1_addr_d))
    fac_frf_r1_vld_d <= (((mbist_run_1f & mbist_frf_read_en_1f) | ((~mbist_run_1f) & rng_rd_ecc_2f)) | (((~mbist_run_1f) & (~rng_rd_ecc_2f)) & dec_frf_r1_vld_d))
    fpx_sign_instr_e <= (((((op3_e[4] & (~op3_e[3])) & (~op3_e[0])) & (~opf_e[7])) & (~opf_e[5])) & opf_e[2])
    _fpx_rnd_trunc_e_24 = ((((opf_e[7] & (~opf_e[3])) & (~opf_e[2])) | (((~opf_e[7]) & (~opf_e[6])) & (~opf_e[5]))) | op3_e[3])
    fpx_rnd_trunc_e <= (((_fpx_rnd_trunc_e_24 | op3_e[0]) | op3_e[1]) | (~op3_e[4]))
    fpx_mulscc_e <= ((~op3_e[4]) & (~op3_e[3]))
    fpx_saverestore_e <= ((op3_e[4] & op3_e[3]) & (~op3_e[1]))
    fpx_int_cc_vld_e <= (((~op3_e[4]) & (~op3_e[3])) | ((~op3_e[5]) & op3_e[4]))
    fpx_fmul8x16_e <= (((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[3])) & (~opf_e[2])) & (~opf_e[1]))
    fpx_fmul8x16au_e <= (((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & (~opf_e[3])) & (~opf_e[2])) & opf_e[1]) & opf_e[0])
    fpx_fmul8x16al_e <= (((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[3])) & opf_e[2]) & (~opf_e[1]))
    fpx_fmul8sux16_e <= ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[3])) & (~opf_e[0]))
    fpx_fmul8ulx16_e <= ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[2]) & opf_e[1]) & opf_e[0])
    fpx_fmuld8sux16_e <= ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[1])) & (~opf_e[0]))
    fpx_fmuld8ulx16_e <= (((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[3]) & (~opf_e[2])) & (~opf_e[1])) & opf_e[0])
    _fpx_nv_vld_e_25 = ((((~op3_e[3]) & op3_e[0]) & opf_e[4]) | ((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[5]) & (~opf_e[2])))
    _fpx_nv_vld_e_26 = (_fpx_nv_vld_e_25 | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[6]) & opf_e[1]))
    _fpx_nv_vld_e_27 = (_fpx_nv_vld_e_26 | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[6]) & opf_e[0]))
    _fpx_nv_vld_e_28 = ((((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[7]) & (~opf_e[3])) & (~opf_e[2]))
    fpx_nv_vld_e <= (_fpx_nv_vld_e_27 | _fpx_nv_vld_e_28)
    _fpx_of_vld_e_29 = ((((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & (~opf_e[7])) & opf_e[6]) & (~opf_e[5]))
    _fpx_of_vld_e_30 = ((((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[6]) & (~opf_e[4])) & opf_e[1])
    fpx_of_vld_e <= (_fpx_of_vld_e_29 | _fpx_of_vld_e_30)
    fpx_uf_vld_e <= (_fpx_of_vld_e_29 | _fpx_of_vld_e_30)
    fpx_dz_vld_e <= ((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[3]) & opf_e[2])
    _fpx_nx_vld_e_31 = (((((op3_e[4] & (~op3_e[3])) & opf_e[7]) & opf_e[3]) & opf_e[0]) | ((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[5]) & (~opf_e[2])))
    _fpx_nx_vld_e_32 = (_fpx_nx_vld_e_31 | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[7]) & (~opf_e[6])))
    _fpx_nx_vld_e_33 = (_fpx_nx_vld_e_32 | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[6]) & (~opf_e[3])))
    fpx_nx_vld_e <= (_fpx_nx_vld_e_33 | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~opf_e[7])) & opf_e[6]) & opf_e[3]))
    _fpx_unfin_vld_e_34 = (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[5]) & (~opf_e[2])) | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[6]) & opf_e[1]))
    fpx_unfin_vld_e <= ((_fpx_unfin_vld_e_34 | _fpx_nv_vld_e_28) | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[6]) & opf_e[0]))
    fgx_mvcond_e <= (((~op3_e[3]) & op3_e[0]) & (~opf_e[4]))
    _fgx_mvucond_e_35 = ((((((op3_e[4] & (~op3_e[3])) & (~op3_e[0])) & (~opf_e[7])) & (~opf_e[6])) & (~opf_e[5])) & (~opf_e[3]))
    fgx_mvucond_e <= (_fgx_mvucond_e_35 & (~opf_e[2]))
    fgx_abs_e <= (((((op3_e[4] & (~op3_e[3])) & (~opf_e[7])) & (~opf_e[6])) & (~opf_e[5])) & opf_e[3])
    fgx_neg_e <= (((((op3_e[4] & (~op3_e[3])) & (~opf_e[7])) & (~opf_e[6])) & (~opf_e[5])) & opf_e[2])
    fgx_logical_e <= ((((~op3_e[3]) & op3_e[1]) & opf_e[6]) & opf_e[5])
    fgx_expand_e <= ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[5])) & opf_e[3]) & (~opf_e[1])) & opf_e[0])
    fgx_merge_e <= (((((~op3_e[3]) & op3_e[1]) & (~opf_e[5])) & opf_e[3]) & opf_e[1])
    fgx_align_e <= ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[5])) & opf_e[3]) & (~opf_e[2])) & (~opf_e[0]))
    fgx_shuffle_e <= ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[5])) & opf_e[3]) & opf_e[2]) & (~opf_e[0]))
    fgx_pack16_e <= ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[3]) & opf_e[1]) & opf_e[0])
    fgx_pack32_e <= (((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[2])) & opf_e[1]) & (~opf_e[0]))
    fgx_packfix_e <= ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[3]) & opf_e[2]) & opf_e[0])
    fgx_pdist_e <= (((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & opf_e[3]) & opf_e[2]) & (~opf_e[0]))
    fgx_popc_e <= ((op3_e[5] & op3_e[3]) & op3_e[1])
    fgx_siam_e <= (((~op3_e[3]) & op3_e[1]) & opf_e[7])
    _fpx_itype_mul_e_36 = ((((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~opf_e[7])) & opf_e[6]) & opf_e[3]) & (~opf_e[2]))
    _fpx_itype_mul_e_37 = (((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[2])) & (~opf_e[1])) | _fpx_itype_mul_e_36)
    fpx_itype_mul_e <= ((_fpx_itype_mul_e_37 | (((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[3]))) | (~op3_e[2]))
    _fpx_itype_div_e_38 = ((((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~opf_e[6])) & opf_e[5]) & (~opf_e[2])) | (((~op3_e[4]) & op3_e[2]) & op3_e[0]))
    fpx_itype_div_e <= ((_fpx_itype_div_e_38 | ((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[3]) & opf_e[2])) | ((~op3_e[5]) & op3_e[2]))
    _fgx_instr_e_39 = (((op3_e[5] & op3_e[3]) & op3_e[1]) | (((((~op3_e[3]) & op3_e[1]) & opf_e[4]) & opf_e[3]) & opf_e[2]))
    _fgx_instr_e_40 = ((_fgx_instr_e_39 | (((((~op3_e[3]) & op3_e[1]) & opf_e[4]) & opf_e[3]) & opf_e[1])) | ((((op3_e[4] & (~op3_e[3])) & (~opf_e[7])) & (~opf_e[6])) & (~opf_e[5])))
    _fgx_instr_e_41 = ((_fgx_instr_e_40 | ((((~op3_e[3]) & op3_e[1]) & opf_e[6]) & opf_e[5])) | ((((~op3_e[3]) & op3_e[1]) & (~opf_e[5])) & (~opf_e[4])))
    fgx_instr_e <= (_fgx_instr_e_41 | (((~op3_e[3]) & op3_e[0]) & (~opf_e[4])))
    fac_exu_src_e <= (exu_w_vld_e & (~mbist_run_1f))
    q_fgx_pdist_e <= (fgx_pdist_e & fgu_decode_e)
    fac_aman_fmt_sel_e <= cat(q_aman_fmt_sel_e, aman_fmt_sel_e_0_0)
    _fac_aexp_fmt_sel_e_42 = cat(
      aexp_fmt_sel_e_7_7, aexp_fmt_sel_e_6_6, aexp_fmt_sel_e_5_5, aexp_fmt_sel_e_4_4,
      aexp_fmt_sel_e_3_3, aexp_fmt_sel_e_2_2
    )
    fac_aexp_fmt_sel_e <= cat(
      aexp_fmt_sel_e_9_9, q_aexp_fmt_sel_e_7_7, _fac_aexp_fmt_sel_e_42, q_aexp_fmt_sel_e_0_0,
      aexp_fmt_sel_e_0_0
    )
    fac_bexp_fmt_sel_e <= cat(
      cat(bexp_fmt_sel_e_7_7, bexp_fmt_sel_e_6_6, bexp_fmt_sel_e_5_5, bexp_fmt_sel_e_4_4),
      q_bexp_fmt_sel_e_2_2, bexp_fmt_sel_e_2_2, q_bexp_fmt_sel_e_0_0, bexp_fmt_sel_e_0_0
    )
    fpx_sp_dest_e <= ((fpx_dtype_e == lit(0, width: 3)) | (fpx_dtype_e == lit(3, width: 3)))
    cc_target_e <= cat(w1_addr_e[0], w1_addr_e[4])
    fsr_w1_qvld_fb <= ((~fpc_fpx_unfin_fb) & (fsr_w1_vld_fb[0] | (pre_fcc_vld_fb & (~reduce_or(fcc_vld_fb)))))
    fsr_w2_qvld_fb <= ((~fpc_fpd_unfin_fb) & i_fsr_w2_vld_fb_2_2)
    _force_swap_blta_e_43 = ((((fpx_itype_e == lit(2, width: 3)) | (fpx_itype_e == lit(3, width: 3))) | fpx_mulscc_e) | fpx_saverestore_e)
    force_swap_blta_e <= (_force_swap_blta_e_43 | ((cat(fpx_dtype_e_2_2, fpx_dtype_e_1_1) == lit(1, width: 2)) & fpx_sign_instr_e))
    force_noswap_blta_e <= ((fpx_itype_e == lit(1, width: 3)) | (fpx_itype_e == lit(7, width: 3)))
    xr_mode_e <= (spu_grant_e & spu_fpy_ctl_e[0])
    _div_valid_e_44 = (((~div_engine_busy_fx1) & (cat(fpx_itype_e_2_2, fpx_itype_e_1_1) == lit(3, width: 2))) & dec_fgu_valid_e)
    div_valid_e <= (_div_valid_e_44 | (((~div_engine_busy_fx1) & divq_occupied_fx1) & (~(pre_div_flush_fx3 & (~div_dec_issue_fx3)))))
    _divq_valid_e_45 = ((div_engine_busy_fx1 & (cat(fpx_itype_e_2_2, fpx_itype_e_1_1) == lit(3, width: 2))) & dec_fgu_valid_e)
    divq_valid_e <= (_divq_valid_e_45 | (((~div_engine_busy_fx1) & divq_occupied_fx1) & (~(pre_div_flush_fx3 & (~div_dec_issue_fx3)))))
    div_engine_busy_e <= (div_valid_e | (((~div_finish_early) & (~fac_div_flush_fx3)) & div_engine_busy_fx1))
    div_dec_issue_e <= (div_valid_e & (~divq_valid_e))
    div_divq_issue_e <= (div_valid_e & divq_valid_e)
    div_divq_load_e <= ((~div_valid_e) & divq_valid_e)
    div_hold_e <= ((~div_dec_issue_e) & (~div_divq_issue_e))
    divq_occupied_e <= (_divq_valid_e_45 | (((~div_divq_issue_e) & (~(pre_div_flush_fx3 & (~div_dec_issue_fx3)))) & divq_occupied_fx1))
    div_tid_in_e <= (((div_dec_issue_e.replicate(3) & fac_tid_e) | (div_divq_issue_e.replicate(3) & divq_tid_fx1)) | (div_hold_e.replicate(3) & div_tid_fx1))
    _div_irf_addr_in_e_46 = ((div_dec_issue_e.replicate(5) & irf_w_addr_e) | (div_divq_issue_e.replicate(5) & divq_irf_addr_fx1))
    div_irf_addr_in_e <= (_div_irf_addr_in_e_46 | (div_hold_e.replicate(5) & div_irf_addr_fx1))
    div_cc_vld_in_e <= (((div_dec_issue_e & fpx_int_cc_vld_e) | (div_divq_issue_e & divq_cc_vld_fx1)) | (div_hold_e & div_cc_vld_fx1))
    div_odd32b_in_e <= (((div_dec_issue_e & w1_odd32b_e) | (div_divq_issue_e & divq_odd32b_fx1)) | (div_hold_e & div_odd32b_fx1))
    div_32b_in_e <= (((div_dec_issue_e & w1_32b_e) | (div_divq_issue_e & divq_32b_fx1)) | (div_hold_e & div_32b_fx1))
    _div_frf_addr_in_e_47 = ((div_dec_issue_e.replicate(5) & w1_addr_e) | (div_divq_issue_e.replicate(5) & divq_frf_addr_fx1))
    div_frf_addr_in_e <= (_div_frf_addr_in_e_47 | (div_hold_e.replicate(5) & div_frf_addr_fx1))
    divq_tid_in_e <= ((div_divq_load_e.replicate(3) & fac_tid_e) | ((~div_divq_load_e).replicate(3) & divq_tid_fx1))
    divq_irf_addr_in_e <= ((div_divq_load_e.replicate(5) & irf_w_addr_e) | ((~div_divq_load_e).replicate(5) & divq_irf_addr_fx1))
    divq_cc_vld_in_e <= ((div_divq_load_e & fpx_int_cc_vld_e) | ((~div_divq_load_e) & divq_cc_vld_fx1))
    divq_odd32b_in_e <= ((div_divq_load_e & w1_odd32b_e) | ((~div_divq_load_e) & divq_odd32b_fx1))
    divq_32b_in_e <= ((div_divq_load_e & w1_32b_e) | ((~div_divq_load_e) & divq_32b_fx1))
    divq_frf_addr_in_e <= ((div_divq_load_e.replicate(5) & w1_addr_e) | ((~div_divq_load_e).replicate(5) & divq_frf_addr_fx1))
    _fgx_instr_fx1_48 = (((((fgx_logical_fx1 | fgx_expand_fx1) | fgx_merge_fx1) | fgx_align_fx1) | fgx_shuffle_fx1) | fac_fgx_pdist_fx1)
    fgx_instr_fx1 <= (((_fgx_instr_fx1_48 | fgx_pack_sel_fx1) | fgx_moves_fx1) | fgx_popc_fx1)
    _fac_ecc_trap_en_fx1_49 = (((tid_fx1 == lit(0, width: 3)) & ceter_pscce_fx1[0]) | ((tid_fx1 == lit(1, width: 3)) & ceter_pscce_fx1[1]))
    _fac_ecc_trap_en_fx1_50 = ((_fac_ecc_trap_en_fx1_49 | ((tid_fx1 == lit(2, width: 3)) & ceter_pscce_fx1[2])) | ((tid_fx1 == lit(3, width: 3)) & ceter_pscce_fx1[3]))
    _fac_ecc_trap_en_fx1_51 = ((_fac_ecc_trap_en_fx1_50 | ((tid_fx1 == lit(4, width: 3)) & ceter_pscce_fx1[4])) | ((tid_fx1 == lit(5, width: 3)) & ceter_pscce_fx1[5]))
    _fac_ecc_trap_en_fx1_52 = ((_fac_ecc_trap_en_fx1_51 | ((tid_fx1 == lit(6, width: 3)) & ceter_pscce_fx1[6])) | ((tid_fx1 == lit(7, width: 3)) & ceter_pscce_fx1[7]))
    fac_ecc_trap_en_fx1 <= (cerer_frf_fx1 & _fac_ecc_trap_en_fx1_52)
    fgx_siam_fx1 <= (i_fgx_siam_fx1 & fac_dec_valid_fx1)
    fac_w1_vld_fx1 <= (q_w1_vld_fx1 & fac_dec_valid_fx1.replicate(2))
    _exu_w_vld_fx1_53 = (((fgx_popc_fx1 | fac_fpx_mulscc_fx1) | fac_fpx_saverestore_fx1) | ((fac_fpx_itype_fx1 == lit(5, width: 3)) & i_exu_w_vld_fx1))
    _exu_w_vld_fx1_54 = (_exu_w_vld_fx1_53 | ((fac_fpx_itype_fx1 == lit(4, width: 3)) & (fac_fpx_dtype_fx1[2..1] == lit(1, width: 2))))
    exu_w_vld_fx1 <= (fac_dec_valid_fx1 & _exu_w_vld_fx1_54)
    fac_fcmpe_fx1 <= opf_fx1[1]
    _fac_fpx_sp_src_fx1_55 = ((fac_fpx_dtype_fx1 == lit(0, width: 3)) & (~((fac_fpx_itype_fx1 == lit(1, width: 3)) & (fac_fpx_stype_fx1 == lit(1, width: 2)))))
    _fac_fpx_sp_src_fx1_56 = (_fac_fpx_sp_src_fx1_55 | ((fac_fpx_itype_fx1 == lit(1, width: 3)) & (fac_fpx_dtype_fx1 == lit(1, width: 3))))
    _fac_fpx_sp_src_fx1_57 = (((fac_fpx_itype_fx1 == lit(5, width: 3)) & (fac_fpx_stype_fx1 == lit(0, width: 2))) & (fac_fpx_dtype_fx1 == lit(1, width: 3)))
    fac_fpx_sp_src_fx1 <= ((_fac_fpx_sp_src_fx1_56 | _fac_fpx_sp_src_fx1_57) | ((fac_fpx_itype_fx1 == lit(2, width: 3)) & (fac_fpx_stype_fx1 == lit(0, width: 2))))
    fgx_moves_fx1 <= (((fgx_mvcond_fx1 | fgx_mvucond_fx1) | fgx_abs_fx1) | fgx_neg_fx1)
    fgx_pack_sel_fx1 <= ((fgx_pack16_fx1 | fgx_pack32_fx1) | fgx_packfix_fx1)
    fac_aux_cin_fx1 <= (~(fac_fpx_itype_fx1 == lit(6, width: 3)))
    q_div_default_res_fx3 <= ((div_default_res_fx3 & (~dec_flush_fx3)) & (~fac_tlu_flush_fx3))
    div_finish_early <= ((fdc_finish_flts_early | fdc_finish_fltd_early) | fdc_finish_int_early)
    fac_gsr_asr_tid_fx2 <= rng_wr_tid_3f
    fac_tid_fx2 <= tid_fx2
    gsr_w_vld_fx2 <= reduce_or(fac_gsr_w_vld_fx2)
    dec_valid_noflush_fx2 <= (dec_valid_fx2 & (~dec_flush_fx2))
    exu_w_vld_fx2 <= (((i_exu_w_vld_fx2 & (~dec_flush_fx2)) & (~exu_flush_fx2)) & (~(fec_uecc_fx2 | fec_cecc_fx2)))
    pre_fcc_vld_fx2 <= reduce_or(fac_pre_fcc_vld_fx2)
    pre_fcc_vld_fx3 <= (i_pre_fcc_vld_fx3 & (~fac_tlu_flush_fx3))
    dec_valid_noflush_fx3 <= ((i_dec_valid_noflush_fx3 & (~dec_flush_fx3)) & (~fac_tlu_flush_fx3))
    dec_valid_imul_noflush_fx3 <= (dec_valid_noflush_fx3 & (itype_fx3 == lit(5, width: 3)))
    fgu_cmp_fcc_tid_fx2 <= tid_fx2
    exu_w_vld_fx3 <= ((i_exu_w_vld_fx3 & (~dec_flush_fx3)) & (~fac_tlu_flush_fx3))
    pre_div_flush_fx3 <= (((itype_fx3[2..1] == lit(3, width: 2)) & dec_valid_fx3) & (((i_pre_div_flush_fx3 | div_default_res_fx3) | dec_flush_fx3) | fac_tlu_flush_fx3))
    fac_div_flush_fx3 <= (pre_div_flush_fx3 & ((div_dec_issue_fx3 | div_divq_issue_fx1) | div_divq_issue_fx2))
    fac_ma_result_en_fx4 <= (spu_grant_fx4 & spu_fpy_ctl_fx4)
    irf_result_tid_fx4 <= (((~exu_w_vld_fx4).replicate(3) & div_tid_fx1) | (exu_w_vld_fx4.replicate(3) & tid_fx4))
    irf_w_addr_fx4 <= (((~exu_w_vld_fx4).replicate(5) & div_irf_addr_fx1) | (exu_w_vld_fx4.replicate(5) & i_irf_w_addr_fx4))
    exu_cc_vld_fx4 <= (((~exu_w_vld_fx4) & div_cc_vld_fx1) | (exu_w_vld_fx4 & i_int_cc_vld_fx4))
    fgu_exu_cc_vld_fx5 <= (exu_cc_vld_fx5 & (i_exu_w_vld_fx5 | div_finish_int_fb))
    fac_fpd_addr_fb <= div_frf_addr_fx1
    fac_fpd_32b_fb <= div_32b_fx1
    fac_fpd_odd32b_fb <= div_odd32b_fx1
    fac_fpd_tid_fb <= div_tid_fx1
    div_finish_fb <= ((div_finish_int_fb | div_finish_flts_fb) | div_finish_fltd_fb)
    fgu_fprs_fef <= cat(
      fprs_tid7_2_2, fprs_tid6_2_2, fprs_tid5_2_2, fprs_tid4_2_2, fprs_tid3_2_2, fprs_tid2_2_2,
      fprs_tid1_2_2, fprs_tid0_2_2
    )
    _din_rng_fprs_58 = (((rng_wr_tid_3f == lit(0, width: 3)).replicate(3) & fprs_tid0) | ((rng_wr_tid_3f == lit(1, width: 3)).replicate(3) & fprs_tid1))
    _din_rng_fprs_59 = ((_din_rng_fprs_58 | ((rng_wr_tid_3f == lit(2, width: 3)).replicate(3) & fprs_tid2)) | ((rng_wr_tid_3f == lit(3, width: 3)).replicate(3) & fprs_tid3))
    _din_rng_fprs_60 = ((_din_rng_fprs_59 | ((rng_wr_tid_3f == lit(4, width: 3)).replicate(3) & fprs_tid4)) | ((rng_wr_tid_3f == lit(5, width: 3)).replicate(3) & fprs_tid5))
    din_rng_fprs <= ((_din_rng_fprs_60 | ((rng_wr_tid_3f == lit(6, width: 3)).replicate(3) & fprs_tid6)) | ((rng_wr_tid_3f == lit(7, width: 3)).replicate(3) & fprs_tid7))
    rng_rd_1f <= (((rng_ctl_1f & rng_valid_1f) & (~rng_data_1f[14])) & rng_data_1f[11])
    _rng_wr_1f_61 = (((rng_ctl_1f & rng_valid_1f) & (~rng_data_1f[14])) & (rng_data_1f[13..12] == lit(1, width: 2)))
    rng_wr_1f <= (_rng_wr_1f_61 & (~rng_data_1f[11]))
    rng_rd_gsr_1f <= ((rng_rd_1f & (rng_data_1f[13..12] == lit(1, width: 2))) & (rng_data_1f[7..0] == lit(19, width: 8)))
    rng_wr_gsr_1f <= (rng_wr_1f & (rng_data_1f[7..0] == lit(19, width: 8)))
    rng_rd_fprs_1f <= ((rng_rd_1f & (rng_data_1f[13..12] == lit(1, width: 2))) & (rng_data_1f[7..0] == lit(6, width: 8)))
    rng_wr_fprs_1f <= (rng_wr_1f & (rng_data_1f[7..0] == lit(6, width: 8)))
    rng_rd_ecc_1f <= ((rng_rd_1f & (rng_data_1f[13..12] == lit(0, width: 2))) & (rng_data_1f[7..0] == lit(73, width: 8)))
    rng_rd_or_wr_1f <= ((((rng_rd_gsr_1f | rng_wr_gsr_1f) | rng_rd_fprs_1f) | rng_wr_fprs_1f) | rng_rd_ecc_1f)
    rng_b64_default_sel <= ((((~fac_rng_rd_or_wr_3f) & (~fac_rng_rd_gsr_4f)) & (~fac_rng_rd_fprs_4f)) & (~fac_rng_rd_ecc_4f))
    rng_cdbus_3f_b63 <= (((fac_rng_rd_or_wr_3f & rng_valid_3f) | (fac_rng_rd_gsr_4f & fgd_gsr_asr_mask_fx4_b31)) | (rng_b64_default_sel & rng_valid_3f))
    spares_scanin <= scan_in
    e_00_scanin <= spares_scanout
    e_01_scanin <= e_00_scanout
    e_02_scanin <= e_01_scanout
    e_03_scanin <= e_02_scanout
    fx1_00_scanin <= e_03_scanout
    fx1_01_scanin <= fx1_00_scanout
    fx1_02_scanin <= fx1_01_scanout
    fx2_00_scanin <= fx1_02_scanout
    fx2_01_scanin <= fx2_00_scanout
    fx2_02_scanin <= fx2_01_scanout
    fx3_00_scanin <= fx2_02_scanout
    fx3_01_scanin <= fx3_00_scanout
    fx4_00_scanin <= fx3_01_scanout
    fx5_00_scanin <= fx4_00_scanout
    fb_00_scanin <= fx5_00_scanout
    fw_00_scanin <= fb_00_scanout
    fw_01_scanin <= fw_00_scanout
    fprs_frf_ctl_scanin <= fw_01_scanout
    fprs_rng_scanin <= fprs_frf_ctl_scanout
    rng_stg1_scanin <= fprs_rng_scanout
    rng_stg2_scanin <= rng_stg1_scanout
    rng_6463_scanin <= rng_stg2_scanout
    rng_stg3_scanin <= rng_6463_scanout
    rng_stg4_scanin <= rng_stg3_scanout
    scan_out <= rng_stg4_scanout
    fprstid0_wmr_scanin <= wmr_scan_in
    fprstid1_wmr_scanin <= fprstid0_wmr_scanout
    fprstid2_wmr_scanin <= fprstid1_wmr_scanout
    fprstid3_wmr_scanin <= fprstid2_wmr_scanout
    fprstid4_wmr_scanin <= fprstid3_wmr_scanout
    fprstid5_wmr_scanin <= fprstid4_wmr_scanout
    fprstid6_wmr_scanin <= fprstid5_wmr_scanout
    fprstid7_wmr_scanin <= fprstid6_wmr_scanout
    wmr_scan_out <= fprstid7_wmr_scanout
    clkgen_freerun_l1en <= lit(1, width: 1)
    e_00_din <= cat(mbi_run, spc_core_running_status, lsu_fgu_pmen)
    fgu_pmen_e <= e_00_dout[0]
    core_running_status_1f <= e_00_dout[8..1]
    mbist_run_1f <= e_00_dout[9]
    e_01_din <= cat(
      dec_fgu_op3_d, dec_fgu_opf_d, dec_frf_r1_vld_d, dec_frf_r2_vld_d, dec_frf_r1_32b_d,
      dec_frf_r2_32b_d, dec_frf_r1_odd32b_d, dec_frf_r2_odd32b_d, dec_frf_store_d, dec_fsr_store_d,
      dec_irf_w_addr_d, dec_spu_grant_d, spu_fgu_fpy_ctl_d, dec_fgu_decode_d, lsu_asi_clken
    )
    global_asi_clken <= e_01_dout[0]
    fgu_decode_e <= e_01_dout[1]
    spu_fpy_ctl_e <= e_01_dout[8..2]
    spu_grant_e <= e_01_dout[9]
    irf_w_addr_e <= e_01_dout[14..10]
    fsr_store_e <= e_01_dout[15]
    frf_store_e <= e_01_dout[16]
    r2_odd32b_e <= e_01_dout[17]
    r1_odd32b_e <= e_01_dout[18]
    r2_32b_e <= e_01_dout[19]
    r1_32b_e <= e_01_dout[20]
    r2_vld_e <= e_01_dout[21]
    r1_vld_e <= e_01_dout[22]
    opf_e <= e_01_dout[30..23]
    op3_e <= e_01_dout[36..31]
    e_02_din <= cat(
      dec_frf_w_vld_d, dec_frf_w_addr_d, dec_frf_w_32b_d, dec_frf_w_odd32b_d, dec_fgu_tid_d,
      dec_frf_r1_addr_d, dec_exu_src_vld_d
    )
    exu_w_vld_e <= e_02_dout[0]
    fac_frf_r1_addr_e <= e_02_dout[5..1]
    fac_tid_e <= e_02_dout[8..6]
    w1_odd32b_e <= e_02_dout[9]
    w1_32b_e <= e_02_dout[10]
    w1_addr_e <= e_02_dout[15..11]
    w1_vld_e <= e_02_dout[16]
    e_03_din <= cat(mbi_frf_read_en, mbi_addr)
    fac_mbist_addr_1f <= e_03_dout[7..0]
    mbist_frf_read_en_1f <= e_03_dout[8]
    fx1_00_din <= cat(
      opf_e[4..1], dec_fgu_valid_e, fpx_itype_e, fpx_dtype_e, fpx_stype_e, fpx_itype_mul_e,
      fpx_sign_instr_e, fpx_rnd_trunc_e, fpx_mulscc_e, fpx_saverestore_e, fpx_int_cc_vld_e,
      fpx_nv_vld_e, fpx_of_vld_e, fpx_uf_vld_e, fpx_dz_vld_e, fpx_nx_vld_e, fpx_unfin_vld_e,
      fgx_mvcond_e, fgx_mvucond_e, fgx_abs_e, fgx_neg_e, fgx_logical_e, fgx_expand_e, fgx_merge_e,
      fgx_align_e, fgx_shuffle_e, fgx_pack16_e, fgx_pack32_e, fgx_packfix_e, q_fgx_pdist_e,
      fgx_popc_e, fgx_siam_e, fpx_sp_dest_e, rs1_sel_e, rs2_sel_e, rnd_8x16_e, result_sel_e,
      exu_w_vld_e, irf_w_addr_e, q_r1_vld_e, q_r2_vld_e, spu_grant_e, div_valid_e, divq_valid_e,
      divq_occupied_e, div_control_e, div_tid_in_e, div_irf_addr_in_e, div_frf_addr_in_e,
      div_cc_vld_in_e, div_odd32b_in_e, div_32b_in_e, divq_tid_in_e, divq_irf_addr_in_e,
      divq_frf_addr_in_e, divq_cc_vld_in_e, divq_odd32b_in_e, divq_32b_in_e, div_engine_busy_e,
      div_dec_issue_e, div_divq_issue_e, force_swap_blta_e, force_noswap_blta_e, fsr_store_e,
      xr_mode_e, spu_fpy_ctl_e[5..0], frf_store_e, fst_fmt_sel_e, fgu_decode_e
    )
    fgu_decode_fx1 <= fx1_00_dout[0]
    fac_fst_fmt_sel_fx1 <= fx1_00_dout[4..1]
    frf_store_fx1 <= fx1_00_dout[5]
    spu_fpy_ctl_fx1 <= fx1_00_dout[11..6]
    fac_xr_mode_fx1 <= fx1_00_dout[12]
    fsr_store_fx1 <= fx1_00_dout[13]
    fac_force_noswap_blta_fx1 <= fx1_00_dout[14]
    fac_force_swap_blta_fx1 <= fx1_00_dout[15]
    div_divq_issue_fx1 <= fx1_00_dout[16]
    div_dec_issue_fx1 <= fx1_00_dout[17]
    div_engine_busy_fx1 <= fx1_00_dout[18]
    divq_32b_fx1 <= fx1_00_dout[19]
    divq_odd32b_fx1 <= fx1_00_dout[20]
    divq_cc_vld_fx1 <= fx1_00_dout[21]
    divq_frf_addr_fx1 <= fx1_00_dout[26..22]
    divq_irf_addr_fx1 <= fx1_00_dout[31..27]
    divq_tid_fx1 <= fx1_00_dout[34..32]
    div_32b_fx1 <= fx1_00_dout[35]
    div_odd32b_fx1 <= fx1_00_dout[36]
    div_cc_vld_fx1 <= fx1_00_dout[37]
    div_frf_addr_fx1 <= fx1_00_dout[42..38]
    div_irf_addr_fx1 <= fx1_00_dout[47..43]
    div_tid_fx1 <= fx1_00_dout[50..48]
    fac_div_control_fx1 <= fx1_00_dout[55..51]
    divq_occupied_fx1 <= fx1_00_dout[56]
    fac_divq_valid_fx1 <= fx1_00_dout[57]
    fac_div_valid_fx1 <= fx1_00_dout[58]
    spu_grant_fx1 <= fx1_00_dout[59]
    fac_r2_vld_fx1 <= fx1_00_dout[61..60]
    fac_r1_vld_fx1 <= fx1_00_dout[63..62]
    irf_w_addr_fx1 <= fx1_00_dout[68..64]
    i_exu_w_vld_fx1 <= fx1_00_dout[69]
    result_sel_fx1 <= fx1_00_dout[75..70]
    rnd_8x16_fx1 <= fx1_00_dout[77..76]
    fac_rs2_sel_fx1 <= fx1_00_dout[81..78]
    fac_rs1_sel_fx1 <= fx1_00_dout[86..82]
    fac_fpx_sp_dest_fx1 <= fx1_00_dout[87]
    i_fgx_siam_fx1 <= fx1_00_dout[88]
    fgx_popc_fx1 <= fx1_00_dout[89]
    fac_fgx_pdist_fx1 <= fx1_00_dout[90]
    fgx_packfix_fx1 <= fx1_00_dout[91]
    fgx_pack32_fx1 <= fx1_00_dout[92]
    fgx_pack16_fx1 <= fx1_00_dout[93]
    fgx_shuffle_fx1 <= fx1_00_dout[94]
    fgx_align_fx1 <= fx1_00_dout[95]
    fgx_merge_fx1 <= fx1_00_dout[96]
    fgx_expand_fx1 <= fx1_00_dout[97]
    fgx_logical_fx1 <= fx1_00_dout[98]
    fgx_neg_fx1 <= fx1_00_dout[99]
    fgx_abs_fx1 <= fx1_00_dout[100]
    fgx_mvucond_fx1 <= fx1_00_dout[101]
    fgx_mvcond_fx1 <= fx1_00_dout[102]
    fac_fpx_unfin_vld_fx1 <= fx1_00_dout[103]
    fac_fpx_nx_vld_fx1 <= fx1_00_dout[104]
    fac_fpx_dz_vld_fx1 <= fx1_00_dout[105]
    fac_fpx_uf_vld_fx1 <= fx1_00_dout[106]
    fac_fpx_of_vld_fx1 <= fx1_00_dout[107]
    fac_fpx_nv_vld_fx1 <= fx1_00_dout[108]
    fpx_int_cc_vld_fx1 <= fx1_00_dout[109]
    fac_fpx_saverestore_fx1 <= fx1_00_dout[110]
    fac_fpx_mulscc_fx1 <= fx1_00_dout[111]
    fac_fpx_rnd_trunc_fx1 <= fx1_00_dout[112]
    fac_fpx_sign_instr_fx1 <= fx1_00_dout[113]
    itype_mul_fx1 <= fx1_00_dout[114]
    fac_fpx_stype_fx1 <= fx1_00_dout[116..115]
    fac_fpx_dtype_fx1 <= fx1_00_dout[119..117]
    fac_fpx_itype_fx1 <= fx1_00_dout[122..120]
    fac_dec_valid_fx1 <= fx1_00_dout[123]
    opf_fx1 <= fx1_00_dout[127..124]
    fx1_01_din <= cat(w1_addr_e, w1_32b_e, w1_odd32b_e, fac_tid_e, q_w1_vld_e, tlu_cerer_frf, tlu_ceter_pscce)
    ceter_pscce_fx1 <= fx1_01_dout[7..0]
    cerer_frf_fx1 <= fx1_01_dout[8]
    q_w1_vld_fx1 <= fx1_01_dout[10..9]
    tid_fx1 <= fx1_01_dout[13..11]
    fac_w1_odd32b_fx1 <= fx1_01_dout[14]
    w1_32b_fx1 <= fx1_01_dout[15]
    w1_addr_fx1 <= fx1_01_dout[20..16]
    pre_fcc_vld_fx1 <= fx1_02_dout
    fx2_00_din <= cat(w1_addr_fx1, w1_32b_fx1, fac_w1_odd32b_fx1, tid_fx1, exu_w_vld_fx1, irf_w_addr_fx1)
    irf_w_addr_fx2 <= fx2_00_dout[4..0]
    i_exu_w_vld_fx2 <= fx2_00_dout[5]
    tid_fx2 <= fx2_00_dout[8..6]
    w1_odd32b_fx2 <= fx2_00_dout[9]
    w1_32b_fx2 <= fx2_00_dout[10]
    w1_addr_fx2 <= fx2_00_dout[15..11]
    fx2_01_din <= cat(
      opf_fx1, fgx_mvcond_fx1, fgx_mvucond_fx1, fgx_abs_fx1, fgx_neg_fx1, fgx_logical_fx1,
      fgx_expand_fx1, fgx_merge_fx1, fgx_align_fx1, fgx_shuffle_fx1, fgx_pack16_fx1, fgx_pack32_fx1,
      fgx_packfix_fx1, fgx_popc_fx1, fgx_siam_fx1, fgx_pack_sel_fx1, rnd_8x16_fx1, result_sel_fx1,
      divide_completion_fx1, fpx_int_cc_vld_fx1, dec_flush_f1, pre_fcc_vld_fx1, div_dec_issue_fx1,
      div_divq_issue_fx1, fac_dec_valid_fx1, fac_fpx_itype_fx1, itype_mul_fx1, fsr_store_fx1,
      spu_grant_fx1, spu_fpy_ctl_fx1, fac_rs2_sel_fx1[2], fgx_instr_fx1, div_engine_busy_fx1,
      frf_store_fx1
    )
    frf_store_fx2 <= fx2_01_dout[0]
    div_engine_busy_fx2 <= fx2_01_dout[1]
    fgx_instr_fx2 <= fx2_01_dout[2]
    rs2_sel_fx2_b2 <= fx2_01_dout[3]
    spu_fpy_ctl_fx2 <= fx2_01_dout[9..4]
    spu_grant_fx2 <= fx2_01_dout[10]
    fac_fsr_store_fx2 <= fx2_01_dout[11]
    itype_mul_fx2 <= fx2_01_dout[12]
    itype_fx2 <= fx2_01_dout[15..13]
    dec_valid_fx2 <= fx2_01_dout[16]
    div_divq_issue_fx2 <= fx2_01_dout[17]
    div_dec_issue_fx2 <= fx2_01_dout[18]
    i_pre_fcc_vld_fx2 <= fx2_01_dout[22..19]
    dec_flush_fx2 <= fx2_01_dout[23]
    fpx_int_cc_vld_fx2 <= fx2_01_dout[24]
    fgu_divide_completion <= fx2_01_dout[32..25]
    result_sel_fx2 <= fx2_01_dout[38..33]
    rnd_8x16_fx2 <= fx2_01_dout[40..39]
    fac_fgx_pack_sel_fx2 <= fx2_01_dout[41]
    fac_fgx_siam_fx2 <= fx2_01_dout[42]
    fac_fgx_popc_fx2 <= fx2_01_dout[43]
    fac_fgx_packfix_fx2 <= fx2_01_dout[44]
    fac_fgx_pack32_fx2 <= fx2_01_dout[45]
    fac_fgx_pack16_fx2 <= fx2_01_dout[46]
    fac_fgx_shuffle_fx2 <= fx2_01_dout[47]
    fac_fgx_align_fx2 <= fx2_01_dout[48]
    fac_fgx_merge_fx2 <= fx2_01_dout[49]
    fac_fgx_expand_fx2 <= fx2_01_dout[50]
    fac_fgx_logical_fx2 <= fx2_01_dout[51]
    fac_fgx_neg_fx2 <= fx2_01_dout[52]
    fac_fgx_abs_fx2 <= fx2_01_dout[53]
    fac_fgx_mvucond_fx2 <= fx2_01_dout[54]
    fac_fgx_mvcond_fx2 <= fx2_01_dout[55]
    fac_opf_fx2 <= fx2_01_dout[59..56]
    fx2_02_din <= cat(exu_fgu_flush_m, exu_fgu_gsr_vld_m)
    fac_gsr_w_vld_fx2 <= fx2_02_dout[1..0]
    exu_flush_fx2 <= fx2_02_dout[2]
    fx3_00_din <= cat(
      w1_addr_fx2, w1_32b_fx2, w1_odd32b_fx2, tid_fx2, rnd_8x16_fx2, scff_sel_fx2, result_sel_fx2,
      exu_w_vld_fx2, irf_w_addr_fx2, fpx_int_cc_vld_fx2, dec_flush_f2, tlu_flush_fgu_b,
      div_dec_issue_fx2, fpc_pre_div_flush_fx2, fpc_div_default_res_fx2, dec_valid_fx2, itype_fx2,
      itype_mul_fx2, gsr_w_vld_fx2, spu_grant_fx2, accum_sel_fx2, spu_fpy_ctl_fx2[5], pre_fcc_vld_fx2,
      fgx_instr_fx2, dec_valid_noflush_fx2
    )
    i_dec_valid_noflush_fx3 <= fx3_00_dout[0]
    fgx_instr_fx3 <= fx3_00_dout[1]
    i_pre_fcc_vld_fx3 <= fx3_00_dout[2]
    spu_fpy_ctl_fx3 <= fx3_00_dout[3]
    fac_accum_sel_fx3 <= fx3_00_dout[10..4]
    spu_grant_fx3 <= fx3_00_dout[11]
    gsr_w_vld_fx3 <= fx3_00_dout[12]
    itype_mul_fx3 <= fx3_00_dout[13]
    itype_fx3 <= fx3_00_dout[16..14]
    dec_valid_fx3 <= fx3_00_dout[17]
    div_default_res_fx3 <= fx3_00_dout[18]
    i_pre_div_flush_fx3 <= fx3_00_dout[19]
    div_dec_issue_fx3 <= fx3_00_dout[20]
    fac_tlu_flush_fx3 <= fx3_00_dout[21]
    dec_flush_fx3 <= fx3_00_dout[22]
    fpx_int_cc_vld_fx3 <= fx3_00_dout[23]
    irf_w_addr_fx3 <= fx3_00_dout[28..24]
    i_exu_w_vld_fx3 <= fx3_00_dout[29]
    result_sel_fx3 <= fx3_00_dout[35..30]
    fac_scff_sel_fx3 <= fx3_00_dout[39..36]
    fac_8x16_rnd_fx3 <= fx3_00_dout[41..40]
    tid_fx3 <= fx3_00_dout[44..42]
    w1_odd32b_fx3 <= fx3_00_dout[45]
    w1_32b_fx3 <= fx3_00_dout[46]
    w1_addr_fx3 <= fx3_00_dout[51..47]
    fx3_01_din <= cat(lsu_fgu_fld_b, i_fld_fcc_vld_fx2)
    fgu_fld_fcc_vld_fx3 <= fx3_01_dout[1..0]
    fgu_fld_fx3 <= fx3_01_dout[2]
    fx4_00_din <= cat(
      w1_addr_fx3, w1_32b_fx3, w1_odd32b_fx3, tid_fx3, result_sel_fx3, exu_w_vld_fx3, irf_w_addr_fx3,
      fpx_int_cc_vld_fx3, spu_grant_fx3, spu_fpy_ctl_fx3, pre_fcc_vld_fx3, dec_valid_noflush_fx3,
      fgu_fld_fx3, gsr_w_vld_fx3, dec_valid_imul_noflush_fx3, fgx_instr_fx3
    )
    fac_fgx_instr_fx4 <= fx4_00_dout[0]
    dec_valid_imul_noflush_fx4 <= fx4_00_dout[1]
    gsr_w_vld_fx4 <= fx4_00_dout[2]
    fgu_fld_fx4 <= fx4_00_dout[3]
    dec_valid_noflush_fx4 <= fx4_00_dout[4]
    pre_fcc_vld_fx4 <= fx4_00_dout[5]
    spu_fpy_ctl_fx4 <= fx4_00_dout[6]
    spu_grant_fx4 <= fx4_00_dout[7]
    i_int_cc_vld_fx4 <= fx4_00_dout[8]
    i_irf_w_addr_fx4 <= fx4_00_dout[13..9]
    exu_w_vld_fx4 <= fx4_00_dout[14]
    fac_result_sel_fx4 <= fx4_00_dout[20..15]
    tid_fx4 <= fx4_00_dout[23..21]
    w1_odd32b_fx4 <= fx4_00_dout[24]
    w1_32b_fx4 <= fx4_00_dout[25]
    w1_addr_fx4 <= fx4_00_dout[30..26]
    fx5_00_din <= cat(
      w1_addr_fx4, w1_32b_fx4, w1_odd32b_fx4, tid_fx4, exu_w_vld_fx4, irf_w_addr_fx4,
      irf_result_tid_fx4, exu_cc_vld_fx4, pre_fcc_vld_fx4, dec_valid_noflush_fx4, spu_grant_fx4,
      fgu_fld_fx4, dec_valid_imul_noflush_fx4, fac_fgx_instr_fx4
    )
    fgx_instr_fx5 <= fx5_00_dout[0]
    dec_valid_imul_noflush_fx5 <= fx5_00_dout[1]
    fgu_fld_fx5 <= fx5_00_dout[2]
    spu_grant_fx5 <= fx5_00_dout[3]
    fac_dec_valid_noflush_fx5 <= fx5_00_dout[4]
    pre_fcc_vld_fx5 <= fx5_00_dout[5]
    exu_cc_vld_fx5 <= fx5_00_dout[6]
    fgu_result_tid_fx5 <= fx5_00_dout[8..7]
    irf_result_tid_fx5_b2 <= fx5_00_dout[9]
    fgu_irf_w_addr_fx5 <= fx5_00_dout[14..10]
    i_exu_w_vld_fx5 <= fx5_00_dout[15]
    tid_fx5 <= fx5_00_dout[18..16]
    w1_odd32b_fx5 <= fx5_00_dout[19]
    w1_32b_fx5 <= fx5_00_dout[20]
    w1_addr_fx5 <= fx5_00_dout[25..21]
    fb_00_din <= cat(
      w1_addr_fx5, w1_32b_fx5, w1_odd32b_fx5, tid_fx5, fpc_fsr_w1_vld_fx5, pre_fcc_vld_fx5,
      fpc_fcc_vld_fx5, fdc_finish_int_early, fdc_finish_flts_early, fdc_finish_fltd_early,
      fac_dec_valid_noflush_fx5, fgu_fld_fx5, dec_valid_imul_noflush_fx5, fgx_instr_fx5,
      fpc_stfsr_en_fx3to5
    )
    fpc_stfsr_en_fb <= fb_00_dout[0]
    fgx_instr_fb <= fb_00_dout[1]
    dec_valid_imul_noflush_fb <= fb_00_dout[2]
    fgu_fld_fb <= fb_00_dout[3]
    dec_valid_noflush_fb <= fb_00_dout[4]
    div_finish_fltd_fb <= fb_00_dout[5]
    div_finish_flts_fb <= fb_00_dout[6]
    div_finish_int_fb <= fb_00_dout[7]
    fcc_vld_fb <= fb_00_dout[11..8]
    pre_fcc_vld_fb <= fb_00_dout[12]
    fsr_w1_vld_fb <= fb_00_dout[14..13]
    fac_w1_tid_fb <= fb_00_dout[17..15]
    fac_w1_odd32b_fb <= fb_00_dout[18]
    fac_w1_32b_fb <= fb_00_dout[19]
    fac_w1_addr_fb <= fb_00_dout[24..20]
    fw_00_din <= cat(
      fac_fpd_tid_fb, fac_w1_tid_fb, fac_w1_addr_fb[4], dec_valid_noflush_fb, dec_valid_noflush_fw,
      dec_valid_noflush_fw1, div_finish_fb, div_finish_fw, div_finish_fw1, div_finish_fw2,
      dec_valid_imul_noflush_fb, dec_valid_imul_noflush_fw, dec_valid_imul_noflush_fw1, fgx_instr_fb,
      fgx_instr_fw, fgx_instr_fw1, fpc_stfsr_en_fb
    )
    fpc_stfsr_en_fw <= fw_00_dout[0]
    fgx_instr_fw2 <= fw_00_dout[1]
    fgx_instr_fw1 <= fw_00_dout[2]
    fgx_instr_fw <= fw_00_dout[3]
    dec_valid_imul_noflush_fw2 <= fw_00_dout[4]
    dec_valid_imul_noflush_fw1 <= fw_00_dout[5]
    dec_valid_imul_noflush_fw <= fw_00_dout[6]
    div_finish_fw3 <= fw_00_dout[7]
    div_finish_fw2 <= fw_00_dout[8]
    div_finish_fw1 <= fw_00_dout[9]
    div_finish_fw <= fw_00_dout[10]
    dec_valid_noflush_fw2 <= fw_00_dout[11]
    dec_valid_noflush_fw1 <= fw_00_dout[12]
    dec_valid_noflush_fw <= fw_00_dout[13]
    w1_addr_fw_b4 <= fw_00_dout[14]
    fgu_fpx_trap_tid_fw <= fw_00_dout[17..15]
    fgu_fpd_trap_tid_fw <= fw_00_dout[20..18]
    fw_01_din <= cat(
      fsr0_sel_fb, fsr1_sel_fb, fsr2_sel_fb, fsr3_sel_fb, fsr4_sel_fb, fsr5_sel_fb, fsr6_sel_fb,
      fsr7_sel_fb, lsu_fgu_fld_tid_b, cat(i_fsr_w2_vld_fb_1_1, i_fsr_w2_vld_fb_0_0)
    )
    i_fsr_w2_vld_fw <= fw_01_dout[1..0]
    lsu_fgu_fld_tid_fw <= fw_01_dout[4..2]
    fprs_frf_ctl_din <= cat(
      w1_addr_fw_b4, fad_w1_tid_fw, fad_w1_vld_fw, fad_w2_addr_fw1_b4, fad_w2_tid_fw1, fad_w2_vld_fw1
    )
    fprs_w2_vld <= fprs_frf_ctl_dout[1..0]
    fprs_w2_tid <= fprs_frf_ctl_dout[4..2]
    fprs_w2_addr <= fprs_frf_ctl_dout[5]
    fprs_w1_vld <= fprs_frf_ctl_dout[7..6]
    fprs_w1_tid <= fprs_frf_ctl_dout[10..8]
    fprs_w1_addr <= fprs_frf_ctl_dout[11]
    fprs_tid0_ <= fprstid0_dout[2]
    fprs_tid1_ <= fprstid1_dout[2]
    fprs_tid2_ <= fprstid2_dout[2]
    fprs_tid3_ <= fprstid3_dout[2]
    fprs_tid4_ <= fprstid4_dout[2]
    fprs_tid5_ <= fprstid5_dout[2]
    fprs_tid6_ <= fprstid6_dout[2]
    fprs_tid7_ <= fprstid7_dout[2]
    fac_rng_fprs <= fprs_rng_dout
    rng_stg1_din <= cat(in_rngl_cdbus[64..48], in_rngl_cdbus[7..0])
    rng_data_1f_b7_0 <= rng_stg1_dout[7..0]
    rng_data_1f <= rng_stg1_dout[22..8]
    rng_valid_1f <= rng_stg1_dout[23]
    rng_ctl_1f <= rng_stg1_dout[24]
    rng_stg2_din <= cat(
      rng_data_1f[10..8], rng_wr_gsr_1f, rng_rd_or_wr_1f, rng_rd_gsr_1f, rng_rd_fprs_1f,
      rng_wr_fprs_1f, rng_rd_ecc_1f, rng_data_1f_b7_0
    )
    rng_data_2f_b7_0 <= rng_stg2_dout[7..0]
    rng_rd_ecc_2f <= rng_stg2_dout[8]
    rng_wr_fprs_2f <= rng_stg2_dout[9]
    rng_rd_fprs_2f <= rng_stg2_dout[10]
    rng_rd_gsr_2f <= rng_stg2_dout[11]
    rng_rd_or_wr_2f <= rng_stg2_dout[12]
    rng_wr_gsr_2f <= rng_stg2_dout[13]
    rng_wr_tid_2f <= rng_stg2_dout[16..14]
    rng_6463_din <= cat(rng_ctl_1f, rng_valid_1f, rng_ctl_2f, rng_valid_2f, rng_ctl_3f, rng_cdbus_3f_b63)
    fgu_rngl_cdbus_b63 <= rng_6463_dout[0]
    fgu_rngl_cdbus_b64 <= rng_6463_dout[1]
    rng_valid_3f <= rng_6463_dout[2]
    rng_ctl_3f <= rng_6463_dout[3]
    rng_valid_2f <= rng_6463_dout[4]
    rng_ctl_2f <= rng_6463_dout[5]
    rng_stg3_din <= cat(
      rng_wr_tid_2f, rng_wr_gsr_2f, rng_rd_or_wr_2f, rng_rd_gsr_2f, rng_rd_fprs_2f, rng_wr_fprs_2f,
      rng_rd_ecc_2f
    )
    rng_rd_ecc_3f <= rng_stg3_dout[0]
    rng_wr_fprs_3f <= rng_stg3_dout[1]
    rng_rd_fprs_3f <= rng_stg3_dout[2]
    rng_rd_gsr_3f <= rng_stg3_dout[3]
    fac_rng_rd_or_wr_3f <= rng_stg3_dout[4]
    fac_rng_wr_gsr_3f <= rng_stg3_dout[5]
    rng_wr_tid_3f <= rng_stg3_dout[8..6]
    rng_stg4_din <= cat(rng_rd_gsr_3f, rng_rd_fprs_3f, rng_rd_ecc_3f, fac_rng_rd_or_wr_3f, rng_rd_or_wr_4f)
    rng_rd_or_wr_5f <= rng_stg4_dout[0]
    rng_rd_or_wr_4f <= rng_stg4_dout[1]
    fac_rng_rd_ecc_4f <= rng_stg4_dout[2]
    fac_rng_rd_fprs_4f <= rng_stg4_dout[3]
    fac_rng_rd_gsr_4f <= rng_stg4_dout[4]
    i <= cat(op3_e, lit(0, width: 6), opf_e)
    _aman_fmt_sel_e_0_0_62 = ((((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & (~opf_e[7])) & opf_e[6]) & (~opf_e[0]))
    aman_fmt_sel_e_0_0 <= (((((~op3_e[3]) & op3_e[0]) & opf_e[4]) & (~opf_e[0])) | _aman_fmt_sel_e_0_0_62)
    _aman_fmt_sel_e_1_1_63 = ((((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & (~opf_e[7])) & opf_e[6]) & opf_e[0])
    aman_fmt_sel_e_1_1 <= (((((~op3_e[3]) & op3_e[0]) & opf_e[4]) & opf_e[0]) | _aman_fmt_sel_e_1_1_63)
    aman_fmt_sel_e_2_2 <= (((((~op3_e[3]) & op3_e[0]) & opf_e[4]) & opf_e[0]) | _aman_fmt_sel_e_1_1_63)
    _aman_fmt_sel_e_3_3_64 = (((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[2])) & (~opf_e[1])) | (((((op3_e[4] & (~op3_e[3])) & (~opf_e[7])) & (~opf_e[6])) & (~opf_e[5])) & opf_e[0]))
    _aman_fmt_sel_e_3_3_65 = ((_aman_fmt_sel_e_3_3_64 | ((((~op3_e[3]) & op3_e[0]) & (~opf_e[4])) & opf_e[0])) | (((((~op3_e[3]) & op3_e[1]) & opf_e[6]) & opf_e[5]) & opf_e[0]))
    _aman_fmt_sel_e_3_3_66 = (_aman_fmt_sel_e_3_3_65 | ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[3])) & opf_e[2]) & (~opf_e[1])) & opf_e[0]))
    aman_fmt_sel_e_3_3 <= ((_aman_fmt_sel_e_3_3_66 | (((((~op3_e[3]) & op3_e[1]) & opf_e[6]) & opf_e[1]) & opf_e[0])) | ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[7])) & (~opf_e[3])) & (~opf_e[2])) & opf_e[0]))
    _aman_fmt_sel_e_4_4_67 = ((((((~opf_e[7]) & (~opf_e[6])) & (~opf_e[5])) | op3_e[3]) | (op3_e[0] & (~opf_e[4]))) | op3_e[1])
    aman_fmt_sel_e_4_4 <= (_aman_fmt_sel_e_4_4_67 | (~op3_e[4]))
    aman_fmt_sel_e <= cat(
      aman_fmt_sel_e_4_4, aman_fmt_sel_e_3_3, aman_fmt_sel_e_2_2, aman_fmt_sel_e_1_1,
      aman_fmt_sel_e_0_0
    )
    _bman_fmt_sel_e_0_0_68 = (((((~op3_e[3]) & op3_e[0]) & opf_e[4]) & (~opf_e[0])) | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[5]) & (~opf_e[2])) & (~opf_e[0])))
    bman_fmt_sel_e_0_0 <= ((_bman_fmt_sel_e_0_0_68 | ((((op3_e[4] & (~op3_e[3])) & (~op3_e[0])) & opf_e[7]) & opf_e[1])) | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[6]) & opf_e[1]))
    _bman_fmt_sel_e_1_1_69 = (((((~op3_e[3]) & op3_e[0]) & opf_e[4]) & opf_e[0]) | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[7]) & opf_e[0]))
    _bman_fmt_sel_e_1_1_70 = (_bman_fmt_sel_e_1_1_69 | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[5]) & (~opf_e[2])) & opf_e[0]))
    bman_fmt_sel_e_1_1 <= (_bman_fmt_sel_e_1_1_70 | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[6]) & opf_e[0]))
    bman_fmt_sel_e_2_2 <= (_bman_fmt_sel_e_1_1_70 | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~op3_e[0])) & opf_e[6]) & opf_e[0]))
    _bman_fmt_sel_e_3_3_71 = (((((((~op3_e[3]) & op3_e[1]) & (~opf_e[3])) & (~opf_e[2])) & opf_e[1]) & opf_e[0]) | (((((op3_e[4] & (~op3_e[3])) & opf_e[7]) & opf_e[6]) & (~opf_e[1])) & (~opf_e[0])))
    _bman_fmt_sel_e_3_3_72 = (_bman_fmt_sel_e_3_3_71 | ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[3])) & opf_e[2]) & (~opf_e[1])) & opf_e[0]))
    _bman_fmt_sel_e_3_3_73 = (((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & opf_e[3]) & (~opf_e[2])) & (~opf_e[1]))
    _bman_fmt_sel_e_3_3_74 = ((_bman_fmt_sel_e_3_3_72 | _bman_fmt_sel_e_3_3_73) | (((((op3_e[4] & (~op3_e[3])) & (~opf_e[7])) & (~opf_e[6])) & (~opf_e[5])) & opf_e[0]))
    bman_fmt_sel_e_3_3 <= ((_bman_fmt_sel_e_3_3_74 | ((((~op3_e[3]) & op3_e[0]) & (~opf_e[4])) & opf_e[0])) | ((((~op3_e[3]) & op3_e[1]) & opf_e[6]) & opf_e[0]))
    bman_fmt_sel_e <= cat(bman_fmt_sel_e_3_3, bman_fmt_sel_e_2_2, bman_fmt_sel_e_1_1, bman_fmt_sel_e_0_0)
    _aexp_fmt_sel_e_0_0_75 = (((((opf_e[7] & opf_e[2]) & opf_e[1]) | ((opf_e[7] & opf_e[3]) & opf_e[0])) | op3_e[3]) | (op3_e[0] & (~opf_e[4])))
    aexp_fmt_sel_e_0_0 <= (((_aexp_fmt_sel_e_0_0_75 | op3_e[1]) | ((~opf_e[7]) & (~opf_e[6]))) | (~op3_e[4]))
    aexp_fmt_sel_e_1_1 <= ((~opf_e[7]) & opf_e[0])
    aexp_fmt_sel_e_2_2 <= ((~opf_e[7]) & opf_e[0])
    aexp_fmt_sel_e_3_3 <= (~opf_e[7])
    aexp_fmt_sel_e_4_4 <= ((~opf_e[6]) & opf_e[0])
    aexp_fmt_sel_e_5_5 <= ((~opf_e[6]) & opf_e[1])
    aexp_fmt_sel_e_6_6 <= (~opf_e[1])
    aexp_fmt_sel_e_7_7 <= (fpx_itype_e == lit(1, width: 3))
    aexp_fmt_sel_e_9_9 <= (aexp_fmt_sel_e_2_2 & (opf_e[6..5] == lit(3, width: 2)))
    aexp_fmt_sel_e <= cat(
      aexp_fmt_sel_e_9_9, lit(0, width: 1), aexp_fmt_sel_e_7_7, aexp_fmt_sel_e_6_6,
      aexp_fmt_sel_e_5_5, aexp_fmt_sel_e_4_4, aexp_fmt_sel_e_3_3, aexp_fmt_sel_e_2_2,
      aexp_fmt_sel_e_1_1, aexp_fmt_sel_e_0_0
    )
    _bexp_fmt_sel_e_0_0_76 = (((((~opf_e[1]) & (~opf_e[0])) | (((~opf_e[7]) & (~opf_e[6])) & (~opf_e[5]))) | op3_e[3]) | (op3_e[0] & (~opf_e[4])))
    bexp_fmt_sel_e_0_0 <= ((_bexp_fmt_sel_e_0_0_76 | op3_e[1]) | (~op3_e[4]))
    bexp_fmt_sel_e_1_1 <= opf_e[0]
    bexp_fmt_sel_e_2_2 <= opf_e[0]
    bexp_fmt_sel_e_4_4 <= (bexp_fmt_sel_e_2_2 & (fpx_itype_e == lit(6, width: 3)))
    bexp_fmt_sel_e_5_5 <= (fpx_itype_e == lit(6, width: 3))
    bexp_fmt_sel_e_6_6 <= ((bexp_fmt_sel_e_1_1 & r2_odd32b_e) & (opf_e[6..5] == lit(3, width: 2)))
    bexp_fmt_sel_e_7_7 <= (bexp_fmt_sel_e_2_2 & (opf_e[6..5] == lit(3, width: 2)))
    bexp_fmt_sel_e <= cat(
      bexp_fmt_sel_e_7_7, bexp_fmt_sel_e_6_6, bexp_fmt_sel_e_5_5, bexp_fmt_sel_e_4_4,
      lit(0, width: 1), bexp_fmt_sel_e_2_2, bexp_fmt_sel_e_1_1, bexp_fmt_sel_e_0_0
    )
    _fpx_itype_e_0_0_77 = (((((op3_e[4] & (~op3_e[3])) & (~op3_e[0])) & opf_e[7]) & opf_e[2]) | ((((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[2])) & (~opf_e[1])))
    _fpx_itype_e_0_0_78 = ((_fpx_itype_e_0_0_77 | ((((op3_e[4] & (~op3_e[3])) & opf_e[7]) & (~opf_e[1])) & (~opf_e[0]))) | (((((~op3_e[3]) & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[3])))
    _fpx_itype_e_0_0_79 = ((_fpx_itype_e_0_0_78 | ((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[5]) & (~opf_e[2]))) | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[6]) & opf_e[3]) & (~opf_e[2])))
    fpx_itype_e_0_0 <= (_fpx_itype_e_0_0_79 | (~op3_e[2]))
    _fpx_itype_e_1_1_80 = ((((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~opf_e[6])) & opf_e[5]) & (~opf_e[2])) | ((((op3_e[4] & (~op3_e[3])) & opf_e[7]) & (~opf_e[1])) & (~opf_e[0])))
    _fpx_itype_e_1_1_81 = (((_fpx_itype_e_1_1_80 | _fpx_nv_vld_e_28) | (((~op3_e[4]) & op3_e[2]) & op3_e[0])) | ((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[3]) & opf_e[2]))
    fpx_itype_e_1_1 <= (_fpx_itype_e_1_1_81 | ((~op3_e[5]) & op3_e[2]))
    _fpx_itype_e_2_2_82 = ((((~op3_e[3]) & op3_e[0]) & opf_e[4]) | (((((op3_e[4] & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[2])) & (~opf_e[1])))
    _fpx_itype_e_2_2_83 = ((_fpx_itype_e_2_2_82 | ((((op3_e[4] & op3_e[1]) & (~opf_e[6])) & opf_e[4]) & (~opf_e[3]))) | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & (~opf_e[7])) & opf_e[6]) & opf_e[3]))
    _fpx_itype_e_2_2_84 = ((_fpx_itype_e_2_2_83 | ((~op3_e[4]) & op3_e[0])) | (((((op3_e[4] & (~op3_e[3])) & (~op3_e[0])) & (~opf_e[6])) & opf_e[5]) & (~opf_e[4])))
    fpx_itype_e_2_2 <= (_fpx_itype_e_2_2_84 | (~op3_e[5]))
    fpx_itype_e <= cat(fpx_itype_e_2_2, fpx_itype_e_1_1, fpx_itype_e_0_0)
    _fpx_dtype_e_0_0_85 = (((((~op3_e[3]) & op3_e[1]) & (~opf_e[4])) & opf_e[2]) | ((((op3_e[4] & (~op3_e[3])) & opf_e[7]) & opf_e[6]) & (~opf_e[2])))
    _fpx_dtype_e_0_0_86 = ((_fpx_dtype_e_0_0_85 | ((((op3_e[4] & (~op3_e[3])) & (~opf_e[7])) & (~opf_e[5])) & opf_e[1])) | ((((op3_e[4] & (~op3_e[3])) & (~op3_e[1])) & opf_e[3]) & (~opf_e[0])))
    fpx_dtype_e_0_0 <= ((_fpx_dtype_e_0_0_86 | ((op3_e[3] & op3_e[2]) & op3_e[1])) | (((op3_e[4] & (~op3_e[3])) & opf_e[6]) & opf_e[5]))
    _fpx_dtype_e_1_1_87 = (((((op3_e[4] & (~op3_e[3])) & (~op3_e[0])) & (~opf_e[5])) & opf_e[4]) | ((op3_e[3] & op3_e[2]) & op3_e[1]))
    fpx_dtype_e_1_1 <= (_fpx_dtype_e_1_1_87 | ((op3_e[2] & op3_e[1]) & (~opf_e[4])))
    _fpx_dtype_e_2_2_88 = (((((~op3_e[1]) & (~opf_e[6])) & (~opf_e[3])) & (~opf_e[2])) | (((~op3_e[3]) & opf_e[5]) & opf_e[4]))
    fpx_dtype_e_2_2 <= (((_fpx_dtype_e_2_2_88 | ((~op3_e[4]) & (~op3_e[1]))) | (op3_e[3] & (~op3_e[1]))) | (~op3_e[2]))
    fpx_dtype_e <= cat(fpx_dtype_e_2_2, fpx_dtype_e_1_1, fpx_dtype_e_0_0)
    fpx_stype_e_0_0 <= (((~opf_e[6]) & (~opf_e[0])) | opf_e[1])
    fpx_stype_e_1_1 <= ((~opf_e[1]) & (~opf_e[0]))
    fpx_stype_e <= cat(fpx_stype_e_1_1, fpx_stype_e_0_0)
    fst_fmt_sel_e_0_0 <= ((frf_store_e & r2_odd32b_e) & fgu_decode_e)
    fst_fmt_sel_e_1_1 <= ((frf_store_e & (~r2_odd32b_e)) & fgu_decode_e)
    fst_fmt_sel_e_2_2 <= ((fsr_store_e & (~r2_32b_e)) & fgu_decode_e)
    fst_fmt_sel_e_3_3 <= ((fsr_store_e & r2_32b_e) & fgu_decode_e)
    fst_fmt_sel_e <= cat(fst_fmt_sel_e_3_3, fst_fmt_sel_e_2_2, fst_fmt_sel_e_1_1, fst_fmt_sel_e_0_0)
    q_aman_fmt_sel_e_0_0 <= (aman_fmt_sel_e_1_1 & r1_odd32b_e)
    q_aman_fmt_sel_e_1_1 <= (aman_fmt_sel_e_2_2 & (~r1_odd32b_e))
    q_aman_fmt_sel_e_2_2 <= (aman_fmt_sel_e_3_3 & r1_odd32b_e)
    q_aman_fmt_sel_e_3_3 <= (aman_fmt_sel_e_4_4 & (~r1_odd32b_e))
    q_aman_fmt_sel_e <= cat(q_aman_fmt_sel_e_3_3, q_aman_fmt_sel_e_2_2, q_aman_fmt_sel_e_1_1, q_aman_fmt_sel_e_0_0)
    q_bman_fmt_sel_e_0_0 <= (fgu_decode_e & bman_fmt_sel_e_0_0)
    q_bman_fmt_sel_e_1_1 <= ((fgu_decode_e & bman_fmt_sel_e_1_1) & r2_odd32b_e)
    q_bman_fmt_sel_e_2_2 <= ((fgu_decode_e & bman_fmt_sel_e_2_2) & (~r2_odd32b_e))
    q_bman_fmt_sel_e_3_3 <= ((fgu_decode_e & bman_fmt_sel_e_3_3) & r2_odd32b_e)
    q_bman_fmt_sel_e <= cat(q_bman_fmt_sel_e_3_3, q_bman_fmt_sel_e_2_2, q_bman_fmt_sel_e_1_1, q_bman_fmt_sel_e_0_0)
    fac_bman_fmt_sel_e_4_4 <= (~reduce_or(q_bman_fmt_sel_e))
    fac_bman_fmt_sel_e <= cat(fac_bman_fmt_sel_e_4_4, q_bman_fmt_sel_e)
    q_aexp_fmt_sel_e_0_0 <= (aexp_fmt_sel_e_1_1 & r1_odd32b_e)
    q_aexp_fmt_sel_e_7_7 <= ((aexp_fmt_sel_e_1_1 & r1_odd32b_e) & (opf_e[6..5] == lit(3, width: 2)))
    q_aexp_fmt_sel_e <= cat(q_aexp_fmt_sel_e_7_7, lit(0, width: 6), q_aexp_fmt_sel_e_0_0)
    q_bexp_fmt_sel_e_0_0 <= (bexp_fmt_sel_e_1_1 & r2_odd32b_e)
    q_bexp_fmt_sel_e_2_2 <= ((bexp_fmt_sel_e_1_1 & r2_odd32b_e) & (fpx_itype_e == lit(6, width: 3)))
    q_bexp_fmt_sel_e <= cat(q_bexp_fmt_sel_e_2_2, lit(0, width: 1), q_bexp_fmt_sel_e_0_0)
    q_w1_vld_e_0_0 <= (w1_vld_e & ((~w1_32b_e) | (w1_32b_e & w1_odd32b_e)))
    q_w1_vld_e_1_1 <= (w1_vld_e & ((~w1_32b_e) | (w1_32b_e & (~w1_odd32b_e))))
    q_w1_vld_e <= cat(q_w1_vld_e_1_1, q_w1_vld_e_0_0)
    pre_fcc_vld_e_0_0 <= (((dec_fgu_valid_e & (cc_target_e == lit(0, width: 2))) & (fpx_itype_e == lit(4, width: 3))) & (cat(fpx_dtype_e_2_2, fpx_dtype_e_1_1) == lit(0, width: 2)))
    pre_fcc_vld_e_1_1 <= (((dec_fgu_valid_e & (cc_target_e == lit(1, width: 2))) & (fpx_itype_e == lit(4, width: 3))) & (cat(fpx_dtype_e_2_2, fpx_dtype_e_1_1) == lit(0, width: 2)))
    pre_fcc_vld_e_2_2 <= (((dec_fgu_valid_e & (cc_target_e == lit(2, width: 2))) & (fpx_itype_e == lit(4, width: 3))) & (cat(fpx_dtype_e_2_2, fpx_dtype_e_1_1) == lit(0, width: 2)))
    pre_fcc_vld_e_3_3 <= (((dec_fgu_valid_e & (cc_target_e == lit(3, width: 2))) & (fpx_itype_e == lit(4, width: 3))) & (cat(fpx_dtype_e_2_2, fpx_dtype_e_1_1) == lit(0, width: 2)))
    pre_fcc_vld_e <= cat(pre_fcc_vld_e_3_3, pre_fcc_vld_e_2_2, pre_fcc_vld_e_1_1, pre_fcc_vld_e_0_0)
    i_fsr_w2_vld_fb_0_0 <= (lsu_fgu_fsr_load_b & lsu_fgu_fld_32b_b)
    i_fsr_w2_vld_fb_1_1 <= (lsu_fgu_fsr_load_b & (~lsu_fgu_fld_32b_b))
    i_fsr_w2_vld_fb_2_2 <= (div_finish_fltd_fb | div_finish_flts_fb)
    i_fsr_w2_vld_fb <= cat(i_fsr_w2_vld_fb_2_2, i_fsr_w2_vld_fb_1_1, i_fsr_w2_vld_fb_0_0)
    _fsr0_sel_fb_2_0_89 = (((fsr_w1_vld_fb[1] & (fac_w1_tid_fb == lit(0, width: 3))).replicate(3) & lit(2, width: 3)) | ((fpc_fpx_unfin_fb & (fac_w1_tid_fb == lit(0, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr0_sel_fb_2_0_90 = (_fsr0_sel_fb_2_0_89 | ((fpc_fpd_unfin_fb & (fac_fpd_tid_fb == lit(0, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr0_sel_fb_2_0_91 = (_fsr0_sel_fb_2_0_90 | ((fcc_vld_fb[0] & (fac_w1_tid_fb == lit(0, width: 3))).replicate(3) & lit(3, width: 3)))
    _fsr0_sel_fb_2_0_92 = (_fsr0_sel_fb_2_0_91 | ((fcc_vld_fb[1] & (fac_w1_tid_fb == lit(0, width: 3))).replicate(3) & lit(4, width: 3)))
    _fsr0_sel_fb_2_0_93 = (_fsr0_sel_fb_2_0_92 | ((fcc_vld_fb[2] & (fac_w1_tid_fb == lit(0, width: 3))).replicate(3) & lit(5, width: 3)))
    _fsr0_sel_fb_2_0_94 = (_fsr0_sel_fb_2_0_93 | ((fcc_vld_fb[3] & (fac_w1_tid_fb == lit(0, width: 3))).replicate(3) & lit(6, width: 3)))
    _fsr0_sel_fb_2_0_95 = (_fsr0_sel_fb_2_0_94 | ((fsr_w1_qvld_fb & (fac_w1_tid_fb == lit(0, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr0_sel_fb_2_0 <= (_fsr0_sel_fb_2_0_95 | ((fsr_w2_qvld_fb & (fac_fpd_tid_fb == lit(0, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr0_sel_fb_3_3 <= ((i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(0, width: 3))) | ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(0, width: 3))))
    fsr0_sel_fb_4_4 <= ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(0, width: 3)))
    fsr0_sel_fb_5_5 <= (i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(0, width: 3)))
    fsr0_sel_fb <= cat(fsr0_sel_fb_5_5, fsr0_sel_fb_4_4, fsr0_sel_fb_3_3, fsr0_sel_fb_2_0)
    _fsr1_sel_fb_2_0_96 = (((fsr_w1_vld_fb[1] & (fac_w1_tid_fb == lit(1, width: 3))).replicate(3) & lit(2, width: 3)) | ((fpc_fpx_unfin_fb & (fac_w1_tid_fb == lit(1, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr1_sel_fb_2_0_97 = (_fsr1_sel_fb_2_0_96 | ((fpc_fpd_unfin_fb & (fac_fpd_tid_fb == lit(1, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr1_sel_fb_2_0_98 = (_fsr1_sel_fb_2_0_97 | ((fcc_vld_fb[0] & (fac_w1_tid_fb == lit(1, width: 3))).replicate(3) & lit(3, width: 3)))
    _fsr1_sel_fb_2_0_99 = (_fsr1_sel_fb_2_0_98 | ((fcc_vld_fb[1] & (fac_w1_tid_fb == lit(1, width: 3))).replicate(3) & lit(4, width: 3)))
    _fsr1_sel_fb_2_0_100 = (_fsr1_sel_fb_2_0_99 | ((fcc_vld_fb[2] & (fac_w1_tid_fb == lit(1, width: 3))).replicate(3) & lit(5, width: 3)))
    _fsr1_sel_fb_2_0_101 = (_fsr1_sel_fb_2_0_100 | ((fcc_vld_fb[3] & (fac_w1_tid_fb == lit(1, width: 3))).replicate(3) & lit(6, width: 3)))
    _fsr1_sel_fb_2_0_102 = (_fsr1_sel_fb_2_0_101 | ((fsr_w1_qvld_fb & (fac_w1_tid_fb == lit(1, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr1_sel_fb_2_0 <= (_fsr1_sel_fb_2_0_102 | ((fsr_w2_qvld_fb & (fac_fpd_tid_fb == lit(1, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr1_sel_fb_3_3 <= ((i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(1, width: 3))) | ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(1, width: 3))))
    fsr1_sel_fb_4_4 <= ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(1, width: 3)))
    fsr1_sel_fb_5_5 <= (i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(1, width: 3)))
    fsr1_sel_fb <= cat(fsr1_sel_fb_5_5, fsr1_sel_fb_4_4, fsr1_sel_fb_3_3, fsr1_sel_fb_2_0)
    _fsr2_sel_fb_2_0_103 = (((fsr_w1_vld_fb[1] & (fac_w1_tid_fb == lit(2, width: 3))).replicate(3) & lit(2, width: 3)) | ((fpc_fpx_unfin_fb & (fac_w1_tid_fb == lit(2, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr2_sel_fb_2_0_104 = (_fsr2_sel_fb_2_0_103 | ((fpc_fpd_unfin_fb & (fac_fpd_tid_fb == lit(2, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr2_sel_fb_2_0_105 = (_fsr2_sel_fb_2_0_104 | ((fcc_vld_fb[0] & (fac_w1_tid_fb == lit(2, width: 3))).replicate(3) & lit(3, width: 3)))
    _fsr2_sel_fb_2_0_106 = (_fsr2_sel_fb_2_0_105 | ((fcc_vld_fb[1] & (fac_w1_tid_fb == lit(2, width: 3))).replicate(3) & lit(4, width: 3)))
    _fsr2_sel_fb_2_0_107 = (_fsr2_sel_fb_2_0_106 | ((fcc_vld_fb[2] & (fac_w1_tid_fb == lit(2, width: 3))).replicate(3) & lit(5, width: 3)))
    _fsr2_sel_fb_2_0_108 = (_fsr2_sel_fb_2_0_107 | ((fcc_vld_fb[3] & (fac_w1_tid_fb == lit(2, width: 3))).replicate(3) & lit(6, width: 3)))
    _fsr2_sel_fb_2_0_109 = (_fsr2_sel_fb_2_0_108 | ((fsr_w1_qvld_fb & (fac_w1_tid_fb == lit(2, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr2_sel_fb_2_0 <= (_fsr2_sel_fb_2_0_109 | ((fsr_w2_qvld_fb & (fac_fpd_tid_fb == lit(2, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr2_sel_fb_3_3 <= ((i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(2, width: 3))) | ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(2, width: 3))))
    fsr2_sel_fb_4_4 <= ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(2, width: 3)))
    fsr2_sel_fb_5_5 <= (i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(2, width: 3)))
    fsr2_sel_fb <= cat(fsr2_sel_fb_5_5, fsr2_sel_fb_4_4, fsr2_sel_fb_3_3, fsr2_sel_fb_2_0)
    _fsr3_sel_fb_2_0_110 = (((fsr_w1_vld_fb[1] & (fac_w1_tid_fb == lit(3, width: 3))).replicate(3) & lit(2, width: 3)) | ((fpc_fpx_unfin_fb & (fac_w1_tid_fb == lit(3, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr3_sel_fb_2_0_111 = (_fsr3_sel_fb_2_0_110 | ((fpc_fpd_unfin_fb & (fac_fpd_tid_fb == lit(3, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr3_sel_fb_2_0_112 = (_fsr3_sel_fb_2_0_111 | ((fcc_vld_fb[0] & (fac_w1_tid_fb == lit(3, width: 3))).replicate(3) & lit(3, width: 3)))
    _fsr3_sel_fb_2_0_113 = (_fsr3_sel_fb_2_0_112 | ((fcc_vld_fb[1] & (fac_w1_tid_fb == lit(3, width: 3))).replicate(3) & lit(4, width: 3)))
    _fsr3_sel_fb_2_0_114 = (_fsr3_sel_fb_2_0_113 | ((fcc_vld_fb[2] & (fac_w1_tid_fb == lit(3, width: 3))).replicate(3) & lit(5, width: 3)))
    _fsr3_sel_fb_2_0_115 = (_fsr3_sel_fb_2_0_114 | ((fcc_vld_fb[3] & (fac_w1_tid_fb == lit(3, width: 3))).replicate(3) & lit(6, width: 3)))
    _fsr3_sel_fb_2_0_116 = (_fsr3_sel_fb_2_0_115 | ((fsr_w1_qvld_fb & (fac_w1_tid_fb == lit(3, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr3_sel_fb_2_0 <= (_fsr3_sel_fb_2_0_116 | ((fsr_w2_qvld_fb & (fac_fpd_tid_fb == lit(3, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr3_sel_fb_3_3 <= ((i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(3, width: 3))) | ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(3, width: 3))))
    fsr3_sel_fb_4_4 <= ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(3, width: 3)))
    fsr3_sel_fb_5_5 <= (i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(3, width: 3)))
    fsr3_sel_fb <= cat(fsr3_sel_fb_5_5, fsr3_sel_fb_4_4, fsr3_sel_fb_3_3, fsr3_sel_fb_2_0)
    _fsr4_sel_fb_2_0_117 = (((fsr_w1_vld_fb[1] & (fac_w1_tid_fb == lit(4, width: 3))).replicate(3) & lit(2, width: 3)) | ((fpc_fpx_unfin_fb & (fac_w1_tid_fb == lit(4, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr4_sel_fb_2_0_118 = (_fsr4_sel_fb_2_0_117 | ((fpc_fpd_unfin_fb & (fac_fpd_tid_fb == lit(4, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr4_sel_fb_2_0_119 = (_fsr4_sel_fb_2_0_118 | ((fcc_vld_fb[0] & (fac_w1_tid_fb == lit(4, width: 3))).replicate(3) & lit(3, width: 3)))
    _fsr4_sel_fb_2_0_120 = (_fsr4_sel_fb_2_0_119 | ((fcc_vld_fb[1] & (fac_w1_tid_fb == lit(4, width: 3))).replicate(3) & lit(4, width: 3)))
    _fsr4_sel_fb_2_0_121 = (_fsr4_sel_fb_2_0_120 | ((fcc_vld_fb[2] & (fac_w1_tid_fb == lit(4, width: 3))).replicate(3) & lit(5, width: 3)))
    _fsr4_sel_fb_2_0_122 = (_fsr4_sel_fb_2_0_121 | ((fcc_vld_fb[3] & (fac_w1_tid_fb == lit(4, width: 3))).replicate(3) & lit(6, width: 3)))
    _fsr4_sel_fb_2_0_123 = (_fsr4_sel_fb_2_0_122 | ((fsr_w1_qvld_fb & (fac_w1_tid_fb == lit(4, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr4_sel_fb_2_0 <= (_fsr4_sel_fb_2_0_123 | ((fsr_w2_qvld_fb & (fac_fpd_tid_fb == lit(4, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr4_sel_fb_3_3 <= ((i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(4, width: 3))) | ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(4, width: 3))))
    fsr4_sel_fb_4_4 <= ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(4, width: 3)))
    fsr4_sel_fb_5_5 <= (i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(4, width: 3)))
    fsr4_sel_fb <= cat(fsr4_sel_fb_5_5, fsr4_sel_fb_4_4, fsr4_sel_fb_3_3, fsr4_sel_fb_2_0)
    _fsr5_sel_fb_2_0_124 = (((fsr_w1_vld_fb[1] & (fac_w1_tid_fb == lit(5, width: 3))).replicate(3) & lit(2, width: 3)) | ((fpc_fpx_unfin_fb & (fac_w1_tid_fb == lit(5, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr5_sel_fb_2_0_125 = (_fsr5_sel_fb_2_0_124 | ((fpc_fpd_unfin_fb & (fac_fpd_tid_fb == lit(5, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr5_sel_fb_2_0_126 = (_fsr5_sel_fb_2_0_125 | ((fcc_vld_fb[0] & (fac_w1_tid_fb == lit(5, width: 3))).replicate(3) & lit(3, width: 3)))
    _fsr5_sel_fb_2_0_127 = (_fsr5_sel_fb_2_0_126 | ((fcc_vld_fb[1] & (fac_w1_tid_fb == lit(5, width: 3))).replicate(3) & lit(4, width: 3)))
    _fsr5_sel_fb_2_0_128 = (_fsr5_sel_fb_2_0_127 | ((fcc_vld_fb[2] & (fac_w1_tid_fb == lit(5, width: 3))).replicate(3) & lit(5, width: 3)))
    _fsr5_sel_fb_2_0_129 = (_fsr5_sel_fb_2_0_128 | ((fcc_vld_fb[3] & (fac_w1_tid_fb == lit(5, width: 3))).replicate(3) & lit(6, width: 3)))
    _fsr5_sel_fb_2_0_130 = (_fsr5_sel_fb_2_0_129 | ((fsr_w1_qvld_fb & (fac_w1_tid_fb == lit(5, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr5_sel_fb_2_0 <= (_fsr5_sel_fb_2_0_130 | ((fsr_w2_qvld_fb & (fac_fpd_tid_fb == lit(5, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr5_sel_fb_3_3 <= ((i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(5, width: 3))) | ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(5, width: 3))))
    fsr5_sel_fb_4_4 <= ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(5, width: 3)))
    fsr5_sel_fb_5_5 <= (i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(5, width: 3)))
    fsr5_sel_fb <= cat(fsr5_sel_fb_5_5, fsr5_sel_fb_4_4, fsr5_sel_fb_3_3, fsr5_sel_fb_2_0)
    _fsr6_sel_fb_2_0_131 = (((fsr_w1_vld_fb[1] & (fac_w1_tid_fb == lit(6, width: 3))).replicate(3) & lit(2, width: 3)) | ((fpc_fpx_unfin_fb & (fac_w1_tid_fb == lit(6, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr6_sel_fb_2_0_132 = (_fsr6_sel_fb_2_0_131 | ((fpc_fpd_unfin_fb & (fac_fpd_tid_fb == lit(6, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr6_sel_fb_2_0_133 = (_fsr6_sel_fb_2_0_132 | ((fcc_vld_fb[0] & (fac_w1_tid_fb == lit(6, width: 3))).replicate(3) & lit(3, width: 3)))
    _fsr6_sel_fb_2_0_134 = (_fsr6_sel_fb_2_0_133 | ((fcc_vld_fb[1] & (fac_w1_tid_fb == lit(6, width: 3))).replicate(3) & lit(4, width: 3)))
    _fsr6_sel_fb_2_0_135 = (_fsr6_sel_fb_2_0_134 | ((fcc_vld_fb[2] & (fac_w1_tid_fb == lit(6, width: 3))).replicate(3) & lit(5, width: 3)))
    _fsr6_sel_fb_2_0_136 = (_fsr6_sel_fb_2_0_135 | ((fcc_vld_fb[3] & (fac_w1_tid_fb == lit(6, width: 3))).replicate(3) & lit(6, width: 3)))
    _fsr6_sel_fb_2_0_137 = (_fsr6_sel_fb_2_0_136 | ((fsr_w1_qvld_fb & (fac_w1_tid_fb == lit(6, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr6_sel_fb_2_0 <= (_fsr6_sel_fb_2_0_137 | ((fsr_w2_qvld_fb & (fac_fpd_tid_fb == lit(6, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr6_sel_fb_3_3 <= ((i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(6, width: 3))) | ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(6, width: 3))))
    fsr6_sel_fb_4_4 <= ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(6, width: 3)))
    fsr6_sel_fb_5_5 <= (i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(6, width: 3)))
    fsr6_sel_fb <= cat(fsr6_sel_fb_5_5, fsr6_sel_fb_4_4, fsr6_sel_fb_3_3, fsr6_sel_fb_2_0)
    _fsr7_sel_fb_2_0_138 = (((fsr_w1_vld_fb[1] & (fac_w1_tid_fb == lit(7, width: 3))).replicate(3) & lit(2, width: 3)) | ((fpc_fpx_unfin_fb & (fac_w1_tid_fb == lit(7, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr7_sel_fb_2_0_139 = (_fsr7_sel_fb_2_0_138 | ((fpc_fpd_unfin_fb & (fac_fpd_tid_fb == lit(7, width: 3))).replicate(3) & lit(2, width: 3)))
    _fsr7_sel_fb_2_0_140 = (_fsr7_sel_fb_2_0_139 | ((fcc_vld_fb[0] & (fac_w1_tid_fb == lit(7, width: 3))).replicate(3) & lit(3, width: 3)))
    _fsr7_sel_fb_2_0_141 = (_fsr7_sel_fb_2_0_140 | ((fcc_vld_fb[1] & (fac_w1_tid_fb == lit(7, width: 3))).replicate(3) & lit(4, width: 3)))
    _fsr7_sel_fb_2_0_142 = (_fsr7_sel_fb_2_0_141 | ((fcc_vld_fb[2] & (fac_w1_tid_fb == lit(7, width: 3))).replicate(3) & lit(5, width: 3)))
    _fsr7_sel_fb_2_0_143 = (_fsr7_sel_fb_2_0_142 | ((fcc_vld_fb[3] & (fac_w1_tid_fb == lit(7, width: 3))).replicate(3) & lit(6, width: 3)))
    _fsr7_sel_fb_2_0_144 = (_fsr7_sel_fb_2_0_143 | ((fsr_w1_qvld_fb & (fac_w1_tid_fb == lit(7, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr7_sel_fb_2_0 <= (_fsr7_sel_fb_2_0_144 | ((fsr_w2_qvld_fb & (fac_fpd_tid_fb == lit(7, width: 3))).replicate(3) & lit(7, width: 3)))
    fsr7_sel_fb_3_3 <= ((i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(7, width: 3))) | ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(7, width: 3))))
    fsr7_sel_fb_4_4 <= ((reduce_or(fsr_w1_vld_fb) | pre_fcc_vld_fb) & (fac_w1_tid_fb == lit(7, width: 3)))
    fsr7_sel_fb_5_5 <= (i_fsr_w2_vld_fb_2_2 & (fac_fpd_tid_fb == lit(7, width: 3)))
    fsr7_sel_fb <= cat(fsr7_sel_fb_5_5, fsr7_sel_fb_4_4, fsr7_sel_fb_3_3, fsr7_sel_fb_2_0)
    q_r1_vld_e_0_0 <= (r1_vld_e & ((~r1_32b_e) | (r1_32b_e & r1_odd32b_e)))
    q_r1_vld_e_1_1 <= (r1_vld_e & ((~r1_32b_e) | (r1_32b_e & (~r1_odd32b_e))))
    q_r1_vld_e <= cat(q_r1_vld_e_1_1, q_r1_vld_e_0_0)
    q_r2_vld_e_0_0 <= (r2_vld_e & ((~r2_32b_e) | (r2_32b_e & r2_odd32b_e)))
    q_r2_vld_e_1_1 <= (r2_vld_e & ((~r2_32b_e) | (r2_32b_e & (~r2_odd32b_e))))
    q_r2_vld_e <= cat(q_r2_vld_e_1_1, q_r2_vld_e_0_0)
    fac_rs2_rotate_sel_e_0_0 <= (((fpx_itype_e == lit(3, width: 3)) & (fpx_stype_e == lit(2, width: 2))) & r2_odd32b_e)
    fac_rs2_rotate_sel_e_1_1 <= (((fpx_itype_e == lit(3, width: 3)) & (fpx_stype_e == lit(2, width: 2))) & (~r2_odd32b_e))
    fac_rs2_rotate_sel_e_2_2 <= ((fpx_itype_e == lit(3, width: 3)) & (fpx_stype_e == lit(2, width: 2)))
    fac_rs2_rotate_sel_e_3_3 <= ((~fac_rs2_rotate_sel_e_2_2) & r2_odd32b_e)
    fac_rs2_rotate_sel_e_4_4 <= ((~fac_rs2_rotate_sel_e_2_2) & (~r2_odd32b_e))
    fac_rs2_rotate_sel_e <= cat(
      fac_rs2_rotate_sel_e_4_4, fac_rs2_rotate_sel_e_3_3, fac_rs2_rotate_sel_e_2_2,
      fac_rs2_rotate_sel_e_1_1, fac_rs2_rotate_sel_e_0_0
    )
    fac_i2f_sel_e_0_0 <= (fpx_itype_e == lit(3, width: 3))
    fac_i2f_sel_e_1_1 <= (~(fpx_itype_e == lit(3, width: 3)))
    fac_i2f_sel_e <= cat(fac_i2f_sel_e_1_1, fac_i2f_sel_e_0_0)
    rs1_sel_e_0_0 <= ((~spu_grant_e) & (fpx_fmul8sux16_e | fpx_fmuld8sux16_e))
    rs1_sel_e_1_1 <= ((~spu_grant_e) & ((fpx_fmul8x16_e | fpx_fmul8x16au_e) | fpx_fmul8x16al_e))
    rs1_sel_e_2_2 <= ((~spu_grant_e) & (fpx_fmul8ulx16_e | fpx_fmuld8ulx16_e))
    rs1_sel_e_3_3 <= (spu_grant_e & spu_fpy_ctl_e[6])
    rs1_sel_e <= cat(spu_grant_e, rs1_sel_e_3_3, rs1_sel_e_2_2, rs1_sel_e_1_1, rs1_sel_e_0_0)
    rs2_sel_e_0_0 <= ((~spu_grant_e) & fpx_fmul8x16au_e)
    rs2_sel_e_1_1 <= ((~spu_grant_e) & fpx_fmul8x16al_e)
    _rs2_sel_e_2_2_145 = ((((fpx_fmul8x16_e | fpx_fmul8x16au_e) | fpx_fmul8x16al_e) | fpx_fmul8sux16_e) | fpx_fmul8ulx16_e)
    rs2_sel_e_2_2 <= ((~spu_grant_e) & ((_rs2_sel_e_2_2_145 | fpx_fmuld8sux16_e) | fpx_fmuld8ulx16_e))
    rs2_sel_e <= cat(spu_grant_e, rs2_sel_e_2_2, rs2_sel_e_1_1, rs2_sel_e_0_0)
    rnd_8x16_e_0_0 <= ((~spu_grant_e) & (((fpx_fmul8x16_e | fpx_fmul8x16au_e) | fpx_fmul8x16al_e) | fpx_fmul8sux16_e))
    rnd_8x16_e_1_1 <= ((~spu_grant_e) & fpx_fmul8ulx16_e)
    rnd_8x16_e <= cat(rnd_8x16_e_1_1, rnd_8x16_e_0_0)
    result_sel_e_0_0 <= ((~spu_grant_e) & (((fpx_fmul8x16_e | fpx_fmul8x16au_e) | fpx_fmul8x16al_e) | fpx_fmul8sux16_e))
    result_sel_e_1_1 <= ((~spu_grant_e) & fpx_fmul8ulx16_e)
    result_sel_e_2_2 <= ((~spu_grant_e) & fpx_fmuld8sux16_e)
    result_sel_e_3_3 <= ((~spu_grant_e) & fpx_fmuld8ulx16_e)
    result_sel_e_4_4 <= ((spu_grant_e & spu_fpy_ctl_e[0]) & spu_fpy_ctl_e[1])
    result_sel_e_5_5 <= ((~spu_grant_e) & (cat(fpx_dtype_e_2_2, fpx_dtype_e_1_1) == lit(0, width: 2)))
    result_sel_e <= cat(
      result_sel_e_5_5, result_sel_e_4_4, result_sel_e_3_3, result_sel_e_2_2, result_sel_e_1_1,
      result_sel_e_0_0
    )
    div_control_e_0_0 <= (((fpx_dtype_e == lit(3, width: 3)) & op3_e[0]) | ((fpx_dtype_e == lit(4, width: 3)) & op3_e[5]))
    div_control_e_1_1 <= ((fpx_dtype_e == lit(1, width: 3)) | (fpx_dtype_e == lit(4, width: 3)))
    div_control_e_2_2 <= ((fpx_dtype_e == lit(4, width: 3)) | (fpx_dtype_e == lit(3, width: 3)))
    div_control_e_3_3 <= (fpx_itype_e == lit(7, width: 3))
    div_control_e_4_4 <= fac_tid_e[2]
    div_control_e <= cat(
      div_control_e_4_4, div_control_e_3_3, div_control_e_2_2, div_control_e_1_1, div_control_e_0_0
    )
    divide_completion_fx1_0_0 <= (((div_tid_fx1 == lit(0, width: 3)) & div_finish_early) | ((tid_fx3 == lit(0, width: 3)) & q_div_default_res_fx3))
    divide_completion_fx1_1_1 <= (((div_tid_fx1 == lit(1, width: 3)) & div_finish_early) | ((tid_fx3 == lit(1, width: 3)) & q_div_default_res_fx3))
    divide_completion_fx1_2_2 <= (((div_tid_fx1 == lit(2, width: 3)) & div_finish_early) | ((tid_fx3 == lit(2, width: 3)) & q_div_default_res_fx3))
    divide_completion_fx1_3_3 <= (((div_tid_fx1 == lit(3, width: 3)) & div_finish_early) | ((tid_fx3 == lit(3, width: 3)) & q_div_default_res_fx3))
    divide_completion_fx1_4_4 <= (((div_tid_fx1 == lit(4, width: 3)) & div_finish_early) | ((tid_fx3 == lit(4, width: 3)) & q_div_default_res_fx3))
    divide_completion_fx1_5_5 <= (((div_tid_fx1 == lit(5, width: 3)) & div_finish_early) | ((tid_fx3 == lit(5, width: 3)) & q_div_default_res_fx3))
    divide_completion_fx1_6_6 <= (((div_tid_fx1 == lit(6, width: 3)) & div_finish_early) | ((tid_fx3 == lit(6, width: 3)) & q_div_default_res_fx3))
    divide_completion_fx1_7_7 <= (((div_tid_fx1 == lit(7, width: 3)) & div_finish_early) | ((tid_fx3 == lit(7, width: 3)) & q_div_default_res_fx3))
    divide_completion_fx1 <= cat(
      divide_completion_fx1_7_7, divide_completion_fx1_6_6, divide_completion_fx1_5_5,
      divide_completion_fx1_4_4, divide_completion_fx1_3_3, divide_completion_fx1_2_2,
      divide_completion_fx1_1_1, divide_completion_fx1_0_0
    )
    fac_pre_fcc_vld_fx2_0_0 <= ((((i_pre_fcc_vld_fx2[0] & (~dec_flush_fx2)) & (~exu_flush_fx2)) & (~dec_flush_f2)) & (~(fec_uecc_fx2 | fec_cecc_fx2)))
    fac_pre_fcc_vld_fx2_1_1 <= ((((i_pre_fcc_vld_fx2[1] & (~dec_flush_fx2)) & (~exu_flush_fx2)) & (~dec_flush_f2)) & (~(fec_uecc_fx2 | fec_cecc_fx2)))
    fac_pre_fcc_vld_fx2_2_2 <= ((((i_pre_fcc_vld_fx2[2] & (~dec_flush_fx2)) & (~exu_flush_fx2)) & (~dec_flush_f2)) & (~(fec_uecc_fx2 | fec_cecc_fx2)))
    fac_pre_fcc_vld_fx2_3_3 <= ((((i_pre_fcc_vld_fx2[3] & (~dec_flush_fx2)) & (~exu_flush_fx2)) & (~dec_flush_f2)) & (~(fec_uecc_fx2 | fec_cecc_fx2)))
    fac_pre_fcc_vld_fx2 <= cat(
      fac_pre_fcc_vld_fx2_3_3, fac_pre_fcc_vld_fx2_2_2, fac_pre_fcc_vld_fx2_1_1,
      fac_pre_fcc_vld_fx2_0_0
    )
    i_fld_fcc_vld_fx2_1_1 <= (lsu_fgu_fsr_load_b & (~lsu_fgu_fld_32b_b))
    i_fld_fcc_vld_fx2 <= cat(i_fld_fcc_vld_fx2_1_1, lsu_fgu_fsr_load_b)
    scff_sel_fx2_0_0 <= (((~spu_grant_fx2) & (~rs2_sel_fx2_b2)) | ((spu_grant_fx2 & (~spu_fpy_ctl_fx2[0])) & (~spu_fpy_ctl_fx2[3])))
    scff_sel_fx2_1_1 <= ((~spu_grant_fx2) & rs2_sel_fx2_b2)
    scff_sel_fx2_2_2 <= ((spu_grant_fx2 & (~spu_fpy_ctl_fx2[0])) & spu_fpy_ctl_fx2[3])
    scff_sel_fx2_3_3 <= ((spu_grant_fx2 & spu_fpy_ctl_fx2[0]) & (~spu_fpy_ctl_fx2[3]))
    scff_sel_fx2 <= cat(scff_sel_fx2_3_3, scff_sel_fx2_2_2, scff_sel_fx2_1_1, scff_sel_fx2_0_0)
    accum_sel_fx2_0_0 <= (spu_grant_fx2 & spu_fpy_ctl_fx2[2])
    accum_sel_fx2_1_1 <= (spu_grant_fx2 & spu_fpy_ctl_fx2[1])
    accum_sel_fx2_2_2 <= (((spu_grant_fx2 & spu_fpy_ctl_fx2[0]) & spu_fpy_ctl_fx2[1]) & (~spu_fpy_ctl_fx2[4]))
    accum_sel_fx2_3_3 <= (((spu_grant_fx2 & spu_fpy_ctl_fx2[0]) & spu_fpy_ctl_fx2[1]) & spu_fpy_ctl_fx2[4])
    accum_sel_fx2_4_4 <= (((spu_grant_fx2 & spu_fpy_ctl_fx2[0]) & (~spu_fpy_ctl_fx2[1])) & (~spu_fpy_ctl_fx2[4]))
    accum_sel_fx2_5_5 <= (((spu_grant_fx2 & spu_fpy_ctl_fx2[0]) & (~spu_fpy_ctl_fx2[1])) & spu_fpy_ctl_fx2[4])
    accum_sel_fx2_6_6 <= ((spu_grant_fx2 & (~spu_fpy_ctl_fx2[0])) & (~spu_fpy_ctl_fx2[4]))
    accum_sel_fx2 <= cat(
      accum_sel_fx2_6_6, accum_sel_fx2_5_5, accum_sel_fx2_4_4, accum_sel_fx2_3_3, accum_sel_fx2_2_2,
      accum_sel_fx2_1_1, accum_sel_fx2_0_0
    )
    fgu_exu_w_vld_fx5_0_0 <= ((i_exu_w_vld_fx5 | div_finish_int_fb) & (~irf_result_tid_fx5_b2))
    fgu_exu_w_vld_fx5_1_1 <= ((i_exu_w_vld_fx5 | div_finish_int_fb) & irf_result_tid_fx5_b2)
    fgu_exu_w_vld_fx5 <= cat(fgu_exu_w_vld_fx5_1_1, fgu_exu_w_vld_fx5_0_0)
    fsr_w2_vld_fw_0_0 <= (i_fsr_w2_vld_fw[0] & lsu_fgu_fld_vld_w)
    fsr_w2_vld_fw_1_1 <= (i_fsr_w2_vld_fw[1] & lsu_fgu_fld_vld_w)
    fsr_w2_vld_fw <= cat(fsr_w2_vld_fw_1_1, fsr_w2_vld_fw_0_0)
    fac_fsr0_sel_fw_0_0 <= (i_fsr0_sel_fw_0_0 | (fsr_w2_vld_fw_1_1 & (lsu_fgu_fld_tid_fw == lit(0, width: 3))))
    fac_fsr0_sel_fw_2_1 <= fw_01_dout[49..48]
    fac_fsr0_sel_fw_3_3 <= (i_fsr0_sel_fw_3_3 | (reduce_or(fsr_w2_vld_fw) & (lsu_fgu_fld_tid_fw == lit(0, width: 3))))
    fac_fsr0_sel_fw_5_4 <= fw_01_dout[52..51]
    fac_fsr0_sel_fw <= cat(fac_fsr0_sel_fw_5_4, fac_fsr0_sel_fw_3_3, fac_fsr0_sel_fw_2_1, fac_fsr0_sel_fw_0_0)
    fac_fsr1_sel_fw_0_0 <= (i_fsr1_sel_fw_0_0 | (fsr_w2_vld_fw_1_1 & (lsu_fgu_fld_tid_fw == lit(1, width: 3))))
    fac_fsr1_sel_fw_2_1 <= fw_01_dout[43..42]
    fac_fsr1_sel_fw_3_3 <= (i_fsr1_sel_fw_3_3 | (reduce_or(fsr_w2_vld_fw) & (lsu_fgu_fld_tid_fw == lit(1, width: 3))))
    fac_fsr1_sel_fw_5_4 <= fw_01_dout[46..45]
    fac_fsr1_sel_fw <= cat(fac_fsr1_sel_fw_5_4, fac_fsr1_sel_fw_3_3, fac_fsr1_sel_fw_2_1, fac_fsr1_sel_fw_0_0)
    fac_fsr2_sel_fw_0_0 <= (i_fsr2_sel_fw_0_0 | (fsr_w2_vld_fw_1_1 & (lsu_fgu_fld_tid_fw == lit(2, width: 3))))
    fac_fsr2_sel_fw_2_1 <= fw_01_dout[37..36]
    fac_fsr2_sel_fw_3_3 <= (i_fsr2_sel_fw_3_3 | (reduce_or(fsr_w2_vld_fw) & (lsu_fgu_fld_tid_fw == lit(2, width: 3))))
    fac_fsr2_sel_fw_5_4 <= fw_01_dout[40..39]
    fac_fsr2_sel_fw <= cat(fac_fsr2_sel_fw_5_4, fac_fsr2_sel_fw_3_3, fac_fsr2_sel_fw_2_1, fac_fsr2_sel_fw_0_0)
    fac_fsr3_sel_fw_0_0 <= (i_fsr3_sel_fw_0_0 | (fsr_w2_vld_fw_1_1 & (lsu_fgu_fld_tid_fw == lit(3, width: 3))))
    fac_fsr3_sel_fw_2_1 <= fw_01_dout[31..30]
    fac_fsr3_sel_fw_3_3 <= (i_fsr3_sel_fw_3_3 | (reduce_or(fsr_w2_vld_fw) & (lsu_fgu_fld_tid_fw == lit(3, width: 3))))
    fac_fsr3_sel_fw_5_4 <= fw_01_dout[34..33]
    fac_fsr3_sel_fw <= cat(fac_fsr3_sel_fw_5_4, fac_fsr3_sel_fw_3_3, fac_fsr3_sel_fw_2_1, fac_fsr3_sel_fw_0_0)
    fac_fsr4_sel_fw_0_0 <= (i_fsr4_sel_fw_0_0 | (fsr_w2_vld_fw_1_1 & (lsu_fgu_fld_tid_fw == lit(4, width: 3))))
    fac_fsr4_sel_fw_2_1 <= fw_01_dout[25..24]
    fac_fsr4_sel_fw_3_3 <= (i_fsr4_sel_fw_3_3 | (reduce_or(fsr_w2_vld_fw) & (lsu_fgu_fld_tid_fw == lit(4, width: 3))))
    fac_fsr4_sel_fw_5_4 <= fw_01_dout[28..27]
    fac_fsr4_sel_fw <= cat(fac_fsr4_sel_fw_5_4, fac_fsr4_sel_fw_3_3, fac_fsr4_sel_fw_2_1, fac_fsr4_sel_fw_0_0)
    fac_fsr5_sel_fw_0_0 <= (i_fsr5_sel_fw_0_0 | (fsr_w2_vld_fw_1_1 & (lsu_fgu_fld_tid_fw == lit(5, width: 3))))
    fac_fsr5_sel_fw_2_1 <= fw_01_dout[19..18]
    fac_fsr5_sel_fw_3_3 <= (i_fsr5_sel_fw_3_3 | (reduce_or(fsr_w2_vld_fw) & (lsu_fgu_fld_tid_fw == lit(5, width: 3))))
    fac_fsr5_sel_fw_5_4 <= fw_01_dout[22..21]
    fac_fsr5_sel_fw <= cat(fac_fsr5_sel_fw_5_4, fac_fsr5_sel_fw_3_3, fac_fsr5_sel_fw_2_1, fac_fsr5_sel_fw_0_0)
    fac_fsr6_sel_fw_0_0 <= (i_fsr6_sel_fw_0_0 | (fsr_w2_vld_fw_1_1 & (lsu_fgu_fld_tid_fw == lit(6, width: 3))))
    fac_fsr6_sel_fw_2_1 <= fw_01_dout[13..12]
    fac_fsr6_sel_fw_3_3 <= (i_fsr6_sel_fw_3_3 | (reduce_or(fsr_w2_vld_fw) & (lsu_fgu_fld_tid_fw == lit(6, width: 3))))
    fac_fsr6_sel_fw_5_4 <= fw_01_dout[16..15]
    fac_fsr6_sel_fw <= cat(fac_fsr6_sel_fw_5_4, fac_fsr6_sel_fw_3_3, fac_fsr6_sel_fw_2_1, fac_fsr6_sel_fw_0_0)
    fac_fsr7_sel_fw_0_0 <= (i_fsr7_sel_fw_0_0 | (fsr_w2_vld_fw_1_1 & (lsu_fgu_fld_tid_fw == lit(7, width: 3))))
    fac_fsr7_sel_fw_2_1 <= fw_01_dout[7..6]
    fac_fsr7_sel_fw_3_3 <= (i_fsr7_sel_fw_3_3 | (reduce_or(fsr_w2_vld_fw) & (lsu_fgu_fld_tid_fw == lit(7, width: 3))))
    fac_fsr7_sel_fw_5_4 <= fw_01_dout[10..9]
    fac_fsr7_sel_fw <= cat(fac_fsr7_sel_fw_5_4, fac_fsr7_sel_fw_3_3, fac_fsr7_sel_fw_2_1, fac_fsr7_sel_fw_0_0)
    fprs_tid0_sel_0_0 <= (rng_wr_fprs_3f & (rng_wr_tid_3f == lit(0, width: 3)))
    fprs_tid0_sel_1_1 <= (reduce_or(fprs_w1_vld) & (fprs_w1_tid == lit(0, width: 3)))
    fprs_tid0_sel_2_2 <= (reduce_or(fprs_w2_vld) & (fprs_w2_tid == lit(0, width: 3)))
    fprs_tid0_sel_3_3 <= (~reduce_or(cat(fprs_tid0_sel_2_2, fprs_tid0_sel_1_1, fprs_tid0_sel_0_0)))
    fprs_tid0_sel <= cat(fprs_tid0_sel_3_3, fprs_tid0_sel_2_2, fprs_tid0_sel_1_1, fprs_tid0_sel_0_0)
    _din_fprs_tid0_0_0_146 = ((fprs_tid0_sel_0_0 & rng_data_2f_b7_0[0]) | (fprs_tid0_sel_1_1 & (fprstid0_dout[0] | (~fprs_w1_addr))))
    din_fprs_tid0_0_0 <= ((_din_fprs_tid0_0_0_146 | (fprs_tid0_sel_2_2 & (fprstid0_dout[0] | (~fprs_w2_addr)))) | (fprs_tid0_sel_3_3 & fprstid0_dout[0]))
    _din_fprs_tid0_1_1_147 = ((fprs_tid0_sel_0_0 & rng_data_2f_b7_0[1]) | (fprs_tid0_sel_1_1 & (fprstid0_dout[1] | fprs_w1_addr)))
    din_fprs_tid0_1_1 <= ((_din_fprs_tid0_1_1_147 | (fprs_tid0_sel_2_2 & (fprstid0_dout[1] | fprs_w2_addr))) | (fprs_tid0_sel_3_3 & fprstid0_dout[1]))
    din_fprs_tid0_2_2 <= (~((fprs_tid0_sel_0_0 & rng_data_2f_b7_0[2]) | ((~fprs_tid0_sel_0_0) & fprs_tid0_2_2)))
    din_fprs_tid0 <= cat(din_fprs_tid0_2_2, din_fprs_tid0_1_1, din_fprs_tid0_0_0)
    fprs_tid0_1_0 <= fprstid0_dout[1..0]
    fprs_tid0_2_2 <= (~fprs_tid0_)
    fprs_tid0 <= cat(fprs_tid0_2_2, fprs_tid0_1_0)
    fprs_tid1_sel_0_0 <= (rng_wr_fprs_3f & (rng_wr_tid_3f == lit(1, width: 3)))
    fprs_tid1_sel_1_1 <= (reduce_or(fprs_w1_vld) & (fprs_w1_tid == lit(1, width: 3)))
    fprs_tid1_sel_2_2 <= (reduce_or(fprs_w2_vld) & (fprs_w2_tid == lit(1, width: 3)))
    fprs_tid1_sel_3_3 <= (~reduce_or(cat(fprs_tid1_sel_2_2, fprs_tid1_sel_1_1, fprs_tid1_sel_0_0)))
    fprs_tid1_sel <= cat(fprs_tid1_sel_3_3, fprs_tid1_sel_2_2, fprs_tid1_sel_1_1, fprs_tid1_sel_0_0)
    _din_fprs_tid1_0_0_148 = ((fprs_tid1_sel_0_0 & rng_data_2f_b7_0[0]) | (fprs_tid1_sel_1_1 & (fprstid1_dout[0] | (~fprs_w1_addr))))
    din_fprs_tid1_0_0 <= ((_din_fprs_tid1_0_0_148 | (fprs_tid1_sel_2_2 & (fprstid1_dout[0] | (~fprs_w2_addr)))) | (fprs_tid1_sel_3_3 & fprstid1_dout[0]))
    _din_fprs_tid1_1_1_149 = ((fprs_tid1_sel_0_0 & rng_data_2f_b7_0[1]) | (fprs_tid1_sel_1_1 & (fprstid1_dout[1] | fprs_w1_addr)))
    din_fprs_tid1_1_1 <= ((_din_fprs_tid1_1_1_149 | (fprs_tid1_sel_2_2 & (fprstid1_dout[1] | fprs_w2_addr))) | (fprs_tid1_sel_3_3 & fprstid1_dout[1]))
    din_fprs_tid1_2_2 <= (~((fprs_tid1_sel_0_0 & rng_data_2f_b7_0[2]) | ((~fprs_tid1_sel_0_0) & fprs_tid1_2_2)))
    din_fprs_tid1 <= cat(din_fprs_tid1_2_2, din_fprs_tid1_1_1, din_fprs_tid1_0_0)
    fprs_tid1_1_0 <= fprstid1_dout[1..0]
    fprs_tid1_2_2 <= (~fprs_tid1_)
    fprs_tid1 <= cat(fprs_tid1_2_2, fprs_tid1_1_0)
    fprs_tid2_sel_0_0 <= (rng_wr_fprs_3f & (rng_wr_tid_3f == lit(2, width: 3)))
    fprs_tid2_sel_1_1 <= (reduce_or(fprs_w1_vld) & (fprs_w1_tid == lit(2, width: 3)))
    fprs_tid2_sel_2_2 <= (reduce_or(fprs_w2_vld) & (fprs_w2_tid == lit(2, width: 3)))
    fprs_tid2_sel_3_3 <= (~reduce_or(cat(fprs_tid2_sel_2_2, fprs_tid2_sel_1_1, fprs_tid2_sel_0_0)))
    fprs_tid2_sel <= cat(fprs_tid2_sel_3_3, fprs_tid2_sel_2_2, fprs_tid2_sel_1_1, fprs_tid2_sel_0_0)
    _din_fprs_tid2_0_0_150 = ((fprs_tid2_sel_0_0 & rng_data_2f_b7_0[0]) | (fprs_tid2_sel_1_1 & (fprstid2_dout[0] | (~fprs_w1_addr))))
    din_fprs_tid2_0_0 <= ((_din_fprs_tid2_0_0_150 | (fprs_tid2_sel_2_2 & (fprstid2_dout[0] | (~fprs_w2_addr)))) | (fprs_tid2_sel_3_3 & fprstid2_dout[0]))
    _din_fprs_tid2_1_1_151 = ((fprs_tid2_sel_0_0 & rng_data_2f_b7_0[1]) | (fprs_tid2_sel_1_1 & (fprstid2_dout[1] | fprs_w1_addr)))
    din_fprs_tid2_1_1 <= ((_din_fprs_tid2_1_1_151 | (fprs_tid2_sel_2_2 & (fprstid2_dout[1] | fprs_w2_addr))) | (fprs_tid2_sel_3_3 & fprstid2_dout[1]))
    din_fprs_tid2_2_2 <= (~((fprs_tid2_sel_0_0 & rng_data_2f_b7_0[2]) | ((~fprs_tid2_sel_0_0) & fprs_tid2_2_2)))
    din_fprs_tid2 <= cat(din_fprs_tid2_2_2, din_fprs_tid2_1_1, din_fprs_tid2_0_0)
    fprs_tid2_1_0 <= fprstid2_dout[1..0]
    fprs_tid2_2_2 <= (~fprs_tid2_)
    fprs_tid2 <= cat(fprs_tid2_2_2, fprs_tid2_1_0)
    fprs_tid3_sel_0_0 <= (rng_wr_fprs_3f & (rng_wr_tid_3f == lit(3, width: 3)))
    fprs_tid3_sel_1_1 <= (reduce_or(fprs_w1_vld) & (fprs_w1_tid == lit(3, width: 3)))
    fprs_tid3_sel_2_2 <= (reduce_or(fprs_w2_vld) & (fprs_w2_tid == lit(3, width: 3)))
    fprs_tid3_sel_3_3 <= (~reduce_or(cat(fprs_tid3_sel_2_2, fprs_tid3_sel_1_1, fprs_tid3_sel_0_0)))
    fprs_tid3_sel <= cat(fprs_tid3_sel_3_3, fprs_tid3_sel_2_2, fprs_tid3_sel_1_1, fprs_tid3_sel_0_0)
    _din_fprs_tid3_0_0_152 = ((fprs_tid3_sel_0_0 & rng_data_2f_b7_0[0]) | (fprs_tid3_sel_1_1 & (fprstid3_dout[0] | (~fprs_w1_addr))))
    din_fprs_tid3_0_0 <= ((_din_fprs_tid3_0_0_152 | (fprs_tid3_sel_2_2 & (fprstid3_dout[0] | (~fprs_w2_addr)))) | (fprs_tid3_sel_3_3 & fprstid3_dout[0]))
    _din_fprs_tid3_1_1_153 = ((fprs_tid3_sel_0_0 & rng_data_2f_b7_0[1]) | (fprs_tid3_sel_1_1 & (fprstid3_dout[1] | fprs_w1_addr)))
    din_fprs_tid3_1_1 <= ((_din_fprs_tid3_1_1_153 | (fprs_tid3_sel_2_2 & (fprstid3_dout[1] | fprs_w2_addr))) | (fprs_tid3_sel_3_3 & fprstid3_dout[1]))
    din_fprs_tid3_2_2 <= (~((fprs_tid3_sel_0_0 & rng_data_2f_b7_0[2]) | ((~fprs_tid3_sel_0_0) & fprs_tid3_2_2)))
    din_fprs_tid3 <= cat(din_fprs_tid3_2_2, din_fprs_tid3_1_1, din_fprs_tid3_0_0)
    fprs_tid3_1_0 <= fprstid3_dout[1..0]
    fprs_tid3_2_2 <= (~fprs_tid3_)
    fprs_tid3 <= cat(fprs_tid3_2_2, fprs_tid3_1_0)
    fprs_tid4_sel_0_0 <= (rng_wr_fprs_3f & (rng_wr_tid_3f == lit(4, width: 3)))
    fprs_tid4_sel_1_1 <= (reduce_or(fprs_w1_vld) & (fprs_w1_tid == lit(4, width: 3)))
    fprs_tid4_sel_2_2 <= (reduce_or(fprs_w2_vld) & (fprs_w2_tid == lit(4, width: 3)))
    fprs_tid4_sel_3_3 <= (~reduce_or(cat(fprs_tid4_sel_2_2, fprs_tid4_sel_1_1, fprs_tid4_sel_0_0)))
    fprs_tid4_sel <= cat(fprs_tid4_sel_3_3, fprs_tid4_sel_2_2, fprs_tid4_sel_1_1, fprs_tid4_sel_0_0)
    _din_fprs_tid4_0_0_154 = ((fprs_tid4_sel_0_0 & rng_data_2f_b7_0[0]) | (fprs_tid4_sel_1_1 & (fprstid4_dout[0] | (~fprs_w1_addr))))
    din_fprs_tid4_0_0 <= ((_din_fprs_tid4_0_0_154 | (fprs_tid4_sel_2_2 & (fprstid4_dout[0] | (~fprs_w2_addr)))) | (fprs_tid4_sel_3_3 & fprstid4_dout[0]))
    _din_fprs_tid4_1_1_155 = ((fprs_tid4_sel_0_0 & rng_data_2f_b7_0[1]) | (fprs_tid4_sel_1_1 & (fprstid4_dout[1] | fprs_w1_addr)))
    din_fprs_tid4_1_1 <= ((_din_fprs_tid4_1_1_155 | (fprs_tid4_sel_2_2 & (fprstid4_dout[1] | fprs_w2_addr))) | (fprs_tid4_sel_3_3 & fprstid4_dout[1]))
    din_fprs_tid4_2_2 <= (~((fprs_tid4_sel_0_0 & rng_data_2f_b7_0[2]) | ((~fprs_tid4_sel_0_0) & fprs_tid4_2_2)))
    din_fprs_tid4 <= cat(din_fprs_tid4_2_2, din_fprs_tid4_1_1, din_fprs_tid4_0_0)
    fprs_tid4_1_0 <= fprstid4_dout[1..0]
    fprs_tid4_2_2 <= (~fprs_tid4_)
    fprs_tid4 <= cat(fprs_tid4_2_2, fprs_tid4_1_0)
    fprs_tid5_sel_0_0 <= (rng_wr_fprs_3f & (rng_wr_tid_3f == lit(5, width: 3)))
    fprs_tid5_sel_1_1 <= (reduce_or(fprs_w1_vld) & (fprs_w1_tid == lit(5, width: 3)))
    fprs_tid5_sel_2_2 <= (reduce_or(fprs_w2_vld) & (fprs_w2_tid == lit(5, width: 3)))
    fprs_tid5_sel_3_3 <= (~reduce_or(cat(fprs_tid5_sel_2_2, fprs_tid5_sel_1_1, fprs_tid5_sel_0_0)))
    fprs_tid5_sel <= cat(fprs_tid5_sel_3_3, fprs_tid5_sel_2_2, fprs_tid5_sel_1_1, fprs_tid5_sel_0_0)
    _din_fprs_tid5_0_0_156 = ((fprs_tid5_sel_0_0 & rng_data_2f_b7_0[0]) | (fprs_tid5_sel_1_1 & (fprstid5_dout[0] | (~fprs_w1_addr))))
    din_fprs_tid5_0_0 <= ((_din_fprs_tid5_0_0_156 | (fprs_tid5_sel_2_2 & (fprstid5_dout[0] | (~fprs_w2_addr)))) | (fprs_tid5_sel_3_3 & fprstid5_dout[0]))
    _din_fprs_tid5_1_1_157 = ((fprs_tid5_sel_0_0 & rng_data_2f_b7_0[1]) | (fprs_tid5_sel_1_1 & (fprstid5_dout[1] | fprs_w1_addr)))
    din_fprs_tid5_1_1 <= ((_din_fprs_tid5_1_1_157 | (fprs_tid5_sel_2_2 & (fprstid5_dout[1] | fprs_w2_addr))) | (fprs_tid5_sel_3_3 & fprstid5_dout[1]))
    din_fprs_tid5_2_2 <= (~((fprs_tid5_sel_0_0 & rng_data_2f_b7_0[2]) | ((~fprs_tid5_sel_0_0) & fprs_tid5_2_2)))
    din_fprs_tid5 <= cat(din_fprs_tid5_2_2, din_fprs_tid5_1_1, din_fprs_tid5_0_0)
    fprs_tid5_1_0 <= fprstid5_dout[1..0]
    fprs_tid5_2_2 <= (~fprs_tid5_)
    fprs_tid5 <= cat(fprs_tid5_2_2, fprs_tid5_1_0)
    fprs_tid6_sel_0_0 <= (rng_wr_fprs_3f & (rng_wr_tid_3f == lit(6, width: 3)))
    fprs_tid6_sel_1_1 <= (reduce_or(fprs_w1_vld) & (fprs_w1_tid == lit(6, width: 3)))
    fprs_tid6_sel_2_2 <= (reduce_or(fprs_w2_vld) & (fprs_w2_tid == lit(6, width: 3)))
    fprs_tid6_sel_3_3 <= (~reduce_or(cat(fprs_tid6_sel_2_2, fprs_tid6_sel_1_1, fprs_tid6_sel_0_0)))
    fprs_tid6_sel <= cat(fprs_tid6_sel_3_3, fprs_tid6_sel_2_2, fprs_tid6_sel_1_1, fprs_tid6_sel_0_0)
    _din_fprs_tid6_0_0_158 = ((fprs_tid6_sel_0_0 & rng_data_2f_b7_0[0]) | (fprs_tid6_sel_1_1 & (fprstid6_dout[0] | (~fprs_w1_addr))))
    din_fprs_tid6_0_0 <= ((_din_fprs_tid6_0_0_158 | (fprs_tid6_sel_2_2 & (fprstid6_dout[0] | (~fprs_w2_addr)))) | (fprs_tid6_sel_3_3 & fprstid6_dout[0]))
    _din_fprs_tid6_1_1_159 = ((fprs_tid6_sel_0_0 & rng_data_2f_b7_0[1]) | (fprs_tid6_sel_1_1 & (fprstid6_dout[1] | fprs_w1_addr)))
    din_fprs_tid6_1_1 <= ((_din_fprs_tid6_1_1_159 | (fprs_tid6_sel_2_2 & (fprstid6_dout[1] | fprs_w2_addr))) | (fprs_tid6_sel_3_3 & fprstid6_dout[1]))
    din_fprs_tid6_2_2 <= (~((fprs_tid6_sel_0_0 & rng_data_2f_b7_0[2]) | ((~fprs_tid6_sel_0_0) & fprs_tid6_2_2)))
    din_fprs_tid6 <= cat(din_fprs_tid6_2_2, din_fprs_tid6_1_1, din_fprs_tid6_0_0)
    fprs_tid6_1_0 <= fprstid6_dout[1..0]
    fprs_tid6_2_2 <= (~fprs_tid6_)
    fprs_tid6 <= cat(fprs_tid6_2_2, fprs_tid6_1_0)
    fprs_tid7_sel_0_0 <= (rng_wr_fprs_3f & (rng_wr_tid_3f == lit(7, width: 3)))
    fprs_tid7_sel_1_1 <= (reduce_or(fprs_w1_vld) & (fprs_w1_tid == lit(7, width: 3)))
    fprs_tid7_sel_2_2 <= (reduce_or(fprs_w2_vld) & (fprs_w2_tid == lit(7, width: 3)))
    fprs_tid7_sel_3_3 <= (~reduce_or(cat(fprs_tid7_sel_2_2, fprs_tid7_sel_1_1, fprs_tid7_sel_0_0)))
    fprs_tid7_sel <= cat(fprs_tid7_sel_3_3, fprs_tid7_sel_2_2, fprs_tid7_sel_1_1, fprs_tid7_sel_0_0)
    _din_fprs_tid7_0_0_160 = ((fprs_tid7_sel_0_0 & rng_data_2f_b7_0[0]) | (fprs_tid7_sel_1_1 & (fprstid7_dout[0] | (~fprs_w1_addr))))
    din_fprs_tid7_0_0 <= ((_din_fprs_tid7_0_0_160 | (fprs_tid7_sel_2_2 & (fprstid7_dout[0] | (~fprs_w2_addr)))) | (fprs_tid7_sel_3_3 & fprstid7_dout[0]))
    _din_fprs_tid7_1_1_161 = ((fprs_tid7_sel_0_0 & rng_data_2f_b7_0[1]) | (fprs_tid7_sel_1_1 & (fprstid7_dout[1] | fprs_w1_addr)))
    din_fprs_tid7_1_1 <= ((_din_fprs_tid7_1_1_161 | (fprs_tid7_sel_2_2 & (fprstid7_dout[1] | fprs_w2_addr))) | (fprs_tid7_sel_3_3 & fprstid7_dout[1]))
    din_fprs_tid7_2_2 <= (~((fprs_tid7_sel_0_0 & rng_data_2f_b7_0[2]) | ((~fprs_tid7_sel_0_0) & fprs_tid7_2_2)))
    din_fprs_tid7 <= cat(din_fprs_tid7_2_2, din_fprs_tid7_1_1, din_fprs_tid7_0_0)
    fprs_tid7_1_0 <= fprstid7_dout[1..0]
    fprs_tid7_2_2 <= (~fprs_tid7_)
    fprs_tid7 <= cat(fprs_tid7_2_2, fprs_tid7_1_0)
    i_fsr7_sel_fw_0_0 <= fw_01_dout[5]
    i_fsr7_sel_fw_3_3 <= fw_01_dout[8]
    i_fsr7_sel_fw <= cat(i_fsr7_sel_fw_3_3, lit(0, width: 2), i_fsr7_sel_fw_0_0)
    i_fsr6_sel_fw_0_0 <= fw_01_dout[11]
    i_fsr6_sel_fw_3_3 <= fw_01_dout[14]
    i_fsr6_sel_fw <= cat(i_fsr6_sel_fw_3_3, lit(0, width: 2), i_fsr6_sel_fw_0_0)
    i_fsr5_sel_fw_0_0 <= fw_01_dout[17]
    i_fsr5_sel_fw_3_3 <= fw_01_dout[20]
    i_fsr5_sel_fw <= cat(i_fsr5_sel_fw_3_3, lit(0, width: 2), i_fsr5_sel_fw_0_0)
    i_fsr4_sel_fw_0_0 <= fw_01_dout[23]
    i_fsr4_sel_fw_3_3 <= fw_01_dout[26]
    i_fsr4_sel_fw <= cat(i_fsr4_sel_fw_3_3, lit(0, width: 2), i_fsr4_sel_fw_0_0)
    i_fsr3_sel_fw_0_0 <= fw_01_dout[29]
    i_fsr3_sel_fw_3_3 <= fw_01_dout[32]
    i_fsr3_sel_fw <= cat(i_fsr3_sel_fw_3_3, lit(0, width: 2), i_fsr3_sel_fw_0_0)
    i_fsr2_sel_fw_0_0 <= fw_01_dout[35]
    i_fsr2_sel_fw_3_3 <= fw_01_dout[38]
    i_fsr2_sel_fw <= cat(i_fsr2_sel_fw_3_3, lit(0, width: 2), i_fsr2_sel_fw_0_0)
    i_fsr1_sel_fw_0_0 <= fw_01_dout[41]
    i_fsr1_sel_fw_3_3 <= fw_01_dout[44]
    i_fsr1_sel_fw <= cat(i_fsr1_sel_fw_3_3, lit(0, width: 2), i_fsr1_sel_fw_0_0)
    i_fsr0_sel_fw_0_0 <= fw_01_dout[47]
    i_fsr0_sel_fw_3_3 <= fw_01_dout[50]
    i_fsr0_sel_fw <= cat(i_fsr0_sel_fw_3_3, lit(0, width: 2), i_fsr0_sel_fw_0_0)
  end
end
