# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_add_ctl.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/fpu/rtl/fpu_add_ctl.v:32 (fixed configuration)
class FpuAddCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_add_ctl"
  end

  input :inq_in1_51
  input :inq_in1_54
  input :inq_in1_63
  input :inq_in1_50_0_neq_0
  input :inq_in1_53_32_neq_0
  input :inq_in1_exp_eq_0
  input :inq_in1_exp_neq_ffs
  input :inq_in2_51
  input :inq_in2_54
  input :inq_in2_63
  input :inq_in2_50_0_neq_0
  input :inq_in2_53_32_neq_0
  input :inq_in2_exp_eq_0
  input :inq_in2_exp_neq_ffs
  input :inq_op, width: 8
  input :inq_rnd_mode, width: 2
  input :inq_id, width: 5
  input :inq_fcc, width: 2
  input :inq_add
  input :add_dest_rdy
  input :a1stg_in2_neq_in1_frac
  input :a1stg_in2_gt_in1_frac
  input :a1stg_in2_eq_in1_exp
  input :a1stg_expadd1, width: 12
  input :a2stg_expadd, width: 12
  input :a2stg_frac2hi_neq_0
  input :a2stg_frac2lo_neq_0
  input :a2stg_exp, width: 12
  input :a3stg_fsdtoix_nx
  input :a3stg_fsdtoi_nx
  input :a2stg_frac2_63
  input :a4stg_exp, width: 12
  input :add_of_out_cout
  input :a4stg_frac_neq_0
  input :a4stg_shl_data_neq_0
  input :a4stg_frac_dbl_nx
  input :a4stg_frac_sng_nx
  input :a1stg_expadd2, width: 6
  input :a1stg_expadd4_inv, width: 11
  input :a3stg_denorm
  input :a3stg_denorm_inv
  input :a4stg_denorm_inv
  input :a3stg_exp, width: 11
  input :a4stg_round
  input :a3stg_lead0, width: 6
  input :a4stg_rnd_frac_40
  input :a4stg_rnd_frac_39
  input :a4stg_rnd_frac_11
  input :a4stg_rnd_frac_10
  input :a4stg_frac_38_0_nx
  input :a4stg_frac_9_0_nx
  input :arst_l
  input :grst_l
  input :rclk
  output :add_pipe_active
  output :a1stg_denorm_sng_in1
  output :a1stg_denorm_dbl_in1
  output :a1stg_denorm_sng_in2
  output :a1stg_denorm_dbl_in2
  output :a1stg_norm_sng_in1
  output :a1stg_norm_dbl_in1
  output :a1stg_norm_sng_in2
  output :a1stg_norm_dbl_in2
  output :a1stg_step
  output :a1stg_stepa
  output :a1stg_sngop
  output :a1stg_intlngop
  output :a1stg_fsdtoix
  output :a1stg_fstod
  output :a1stg_fstoi
  output :a1stg_fstox
  output :a1stg_fdtoi
  output :a1stg_fdtox
  output :a1stg_faddsubs
  output :a1stg_faddsubd
  output :a1stg_fdtos
  output :a2stg_faddsubop
  output :a2stg_fsdtoix_fdtos
  output :a2stg_fitos
  output :a2stg_fitod
  output :a2stg_fxtos
  output :a2stg_fxtod
  output :a3stg_faddsubop
  output :a3stg_faddsubopa, width: 2
  output :a4stg_dblop
  output :a6stg_fadd_in
  output :add_id_out_in, width: 10
  output :add_fcc_out, width: 2
  output :a6stg_dbl_dst
  output :a6stg_sng_dst
  output :a6stg_long_dst
  output :a6stg_int_dst
  output :a6stg_fcmpop
  output :a6stg_step
  output :a3stg_sub_in
  output :add_sign_out
  output :add_cc_out, width: 2
  output :a4stg_in_of
  output :add_exc_out, width: 5
  output :a2stg_frac1_in_frac1
  output :a2stg_frac1_in_frac2
  output :a1stg_2nan_in_inv
  output :a1stg_faddsubop_inv
  output :a2stg_frac1_in_qnan
  output :a2stg_frac1_in_nv
  output :a2stg_frac1_in_nv_dbl
  output :a2stg_frac2_in_frac1
  output :a2stg_frac2_in_qnan
  output :a2stg_shr_cnt_in, width: 6
  output :a2stg_shr_cnt_5_inv_in
  output :a2stg_shr_frac2_shr_int
  output :a2stg_shr_frac2_shr_dbl
  output :a2stg_shr_frac2_shr_sng
  output :a2stg_shr_frac2_max
  output :a2stg_sub_step
  output :a2stg_fracadd_frac2_inv_in
  output :a2stg_fracadd_frac2_inv_shr1_in
  output :a2stg_fracadd_frac2
  output :a2stg_fracadd_cin_in
  output :a3stg_exp_7ff
  output :a3stg_exp_ff
  output :a3stg_exp_add
  output :a2stg_expdec_neq_0
  output :a3stg_exp10_0_eq0
  output :a3stg_exp10_1_eq0
  output :a3stg_fdtos_inv
  output :a4stg_fixtos_fxtod_inv
  output :a4stg_rnd_frac_add_inv
  output :a4stg_shl_cnt_in, width: 10
  output :a4stg_rnd_sng
  output :a4stg_rnd_dbl
  output :add_frac_out_rndadd
  output :add_frac_out_rnd_frac
  output :add_frac_out_shl
  output :a4stg_to_0
  output :add_exp_out_expinc
  output :add_exp_out_exp
  output :add_exp_out_exp1
  output :add_exp_out_expadd
  output :a4stg_to_0_inv
  input :se
  input :si
  output :so

  wire :reset
  wire :a1stg_in1_51
  wire :a1stg_in1_54
  wire :a1stg_in1_63
  wire :a1stg_in1_50_0_neq_0
  wire :a1stg_in1_53_32_neq_0
  wire :a1stg_in1_exp_eq_0
  wire :a1stg_in1_exp_neq_ffs
  wire :a1stg_in2_51
  wire :a1stg_in2_54
  wire :a1stg_in2_63
  wire :a1stg_in2_50_0_neq_0
  wire :a1stg_in2_53_32_neq_0
  wire :a1stg_in2_exp_eq_0
  wire :a1stg_in2_exp_neq_ffs
  wire :a1stg_snan_sng_in1
  wire :a1stg_snan_dbl_in1
  wire :a1stg_snan_sng_in2
  wire :a1stg_snan_dbl_in2
  wire :a1stg_qnan_sng_in1
  wire :a1stg_qnan_dbl_in1
  wire :a1stg_qnan_sng_in2
  wire :a1stg_qnan_dbl_in2
  wire :a1stg_snan_in1
  wire :a1stg_snan_in2
  wire :a1stg_qnan_in1
  wire :a1stg_qnan_in2
  wire :a1stg_nan_sng_in1
  wire :a1stg_nan_dbl_in1
  wire :a1stg_nan_sng_in2
  wire :a1stg_nan_dbl_in2
  wire :a1stg_nan_in1
  wire :a1stg_nan_in2
  wire :a1stg_nan_in
  wire :a1stg_2nan_in
  wire :a1stg_inf_sng_in1
  wire :a1stg_inf_dbl_in1
  wire :a1stg_inf_sng_in2
  wire :a1stg_inf_dbl_in2
  wire :a1stg_inf_in1
  wire :a1stg_inf_in2
  wire :a1stg_2inf_in
  wire :a1stg_infnan_sng_in1
  wire :a1stg_infnan_dbl_in1
  wire :a1stg_infnan_sng_in2
  wire :a1stg_infnan_dbl_in2
  wire :a1stg_infnan_in1
  wire :a1stg_infnan_in2
  wire :a1stg_infnan_in
  wire :a1stg_2zero_in
  wire :a1stg_op_in, width: 8
  wire :a1stg_op, width: 8
  wire :a1stg_sngopa, width: 4
  wire :a1stg_dblop
  wire :a1stg_dblopa, width: 4
  wire :a1stg_rnd_mode, width: 2
  wire :a1stg_id, width: 5
  wire :a1stg_fcc, width: 2
  wire :a1stg_fadd
  wire :a1stg_dbl_dst
  wire :a1stg_sng_dst
  wire :a1stg_long_dst
  wire :a1stg_int_dst
  wire :a1stg_faddsubop
  wire :a1stg_fsubop
  wire :a1stg_fsdtox
  wire :a1stg_fcmpesd
  wire :a1stg_fcmpsd
  wire :a1stg_faddsub_dtosop
  wire :a1stg_fdtoix
  wire :a1stg_fstoix
  wire :a1stg_fixtosd
  wire :a1stg_fsdtoix_fdtos
  wire :a1stg_fitos
  wire :a1stg_fitod
  wire :a1stg_fxtos
  wire :a1stg_fcmpop
  wire :a1stg_f4cycop
  wire :a1stg_fixtos_fxtod
  wire :a1stg_faddsubs_fdtos
  wire :a1stg_fistod
  wire :a1stg_fixtos
  wire :a1stg_fxtod
  wire :a1stg_opdec_36
  wire :a1stg_opdec, width: 7
  wire :a1stg_opdec_24_21, width: 4
  wire :a1stg_opdec_19_11, width: 9
  wire :a1stg_opdec_9_0, width: 10
  wire :fixtosd_hold
  wire :a2stg_opdec_in, width: 31
  wire :a2stg_opdec_36
  wire :a2stg_opdec, width: 7
  wire :a2stg_opdec_24_21, width: 4
  wire :a2stg_opdec_19_11, width: 9
  wire :a2stg_opdec_9_0, width: 10
  wire :a2stg_rnd_mode, width: 2
  wire :a2stg_id, width: 5
  wire :a2stg_fcc, width: 2
  wire :a2stg_fadd
  wire :a2stg_long_dst
  wire :a2stg_fsubop
  wire :a2stg_faddsub_dtosop
  wire :a2stg_fdtoix
  wire :a2stg_fstoix
  wire :a2stg_fsdtoix
  wire :a2stg_fstod
  wire :a2stg_fstoi
  wire :a2stg_fstox
  wire :a2stg_fdtoi
  wire :a2stg_fdtox
  wire :a2stg_fcmpop
  wire :a2stg_fixtos_fxtod
  wire :a2stg_fdtos
  wire :a3stg_opdec_36
  wire :a3stg_opdec, width: 6
  wire :a3stg_opdec_24
  wire :a3stg_opdec_21
  wire :a3stg_opdec_9_0, width: 10
  wire :a3stg_rnd_mode, width: 2
  wire :a3stg_id, width: 5
  wire :a3stg_fcc, width: 2
  wire :a3stg_fadd
  wire :a3stg_int_dst
  wire :a3stg_fsdtoix
  wire :a3stg_f4cycop
  wire :a3stg_fixtos_fxtod
  wire :a3stg_fdtos
  wire :a4stg_opdec_36
  wire :a4stg_opdec, width: 6
  wire :a4stg_opdec_24
  wire :a4stg_opdec_21
  wire :a4stg_opdec_9
  wire :a4stg_opdec_7_0, width: 8
  wire :a4stg_rnd_mode_in, width: 2
  wire :a4stg_rnd_mode, width: 2
  wire :a4stg_rnd_mode2, width: 2
  wire :a4stg_id_in, width: 10
  wire :a4stg_id, width: 10
  wire :a4stg_fcc, width: 2
  wire :a4stg_fadd
  wire :a4stg_faddsubop
  wire :a4stg_faddsub_dtosop
  wire :a4stg_fsdtoix
  wire :a4stg_fcmpop
  wire :a4stg_fixtos_fxtod
  wire :a4stg_faddsubs_fdtos
  wire :a4stg_faddsubs
  wire :a4stg_faddsubd
  wire :a4stg_fdtos
  wire :a4stg_fistod
  wire :a5stg_opdec, width: 5
  wire :a5stg_opdec_9
  wire :a5stg_opdec_7
  wire :a5stg_opdec_1
  wire :a5stg_opdec_0
  wire :a5stg_id, width: 10
  wire :a5stg_fadd
  wire :a5stg_fixtos_fxtod
  wire :a5stg_fixtos
  wire :a5stg_fxtod
  wire :a6stg_opdec_in, width: 5
  wire :a6stg_opdec_in_9
  wire :a6stg_opdec, width: 5
  wire :a6stg_opdec_9
  wire :add_id_out, width: 10
  wire :add_fcc_out_in, width: 2
  wire :a6stg_fadd
  wire :a6stg_hold
  wire :a1stg_sub
  wire :a2stg_sign1
  wire :a2stg_sign2
  wire :a2stg_sub
  wire :a2stg_in2_neq_in1_frac
  wire :a2stg_in2_gt_in1_frac
  wire :a2stg_in2_eq_in1_exp
  wire :a2stg_in2_gt_in1_exp
  wire :a2stg_nan_in
  wire :a2stg_nan_in2
  wire :a2stg_snan_in2
  wire :a2stg_qnan_in2
  wire :a2stg_snan_in1
  wire :a2stg_qnan_in1
  wire :a2stg_2zero_in
  wire :a2stg_2inf_in
  wire :a2stg_in2_eq_in1
  wire :a2stg_in2_gt_in1
  wire :a2stg_faddsub_sign
  wire :a3stg_sign_in
  wire :a3stg_sign
  wire :a2stg_cc_1
  wire :a2stg_cc_0
  wire :a2stg_cc, width: 2
  wire :a3stg_cc, width: 2
  wire :a4stg_sign_in
  wire :a4stg_sign
  wire :a4stg_sign2
  wire :a4stg_cc, width: 2
  wire :add_cc_out_in, width: 2
  wire :a1stg_nv
  wire :a2stg_nv
  wire :a1stg_of_mask
  wire :a2stg_of_mask
  wire :a3stg_nv_in
  wire :a3stg_nv
  wire :a3stg_of_mask
  wire :a2stg_nx_tmp1
  wire :a2stg_nx_tmp2
  wire :a2stg_nx_tmp3
  wire :a3stg_a2_expadd_11
  wire :a3stg_nx_tmp1
  wire :a3stg_nx_tmp2
  wire :a3stg_nx_tmp3
  wire :a3stg_nx
  wire :a4stg_nv_in
  wire :a4stg_nv
  wire :a4stg_nv2
  wire :a4stg_of_mask_in
  wire :a4stg_of_mask
  wire :a4stg_of_mask2
  wire :a4stg_nx_in
  wire :a4stg_nx
  wire :a4stg_nx2
  wire :add_nv_out
  wire :add_of_out_tmp1_in
  wire :add_of_out_tmp1
  wire :add_of_out_tmp2
  wire :add_of_out
  wire :a4stg_uf
  wire :add_uf_out
  wire :add_nx_out_in
  wire :add_nx_out
  wire :a1stg_exp_diff_add1
  wire :a1stg_exp_diff_add2
  wire :a1stg_exp_diff_5
  wire :a1stg_exp_diff, width: 11
  wire :a1stg_clamp63, width: 6
  wire :a1stg_faddsub_clamp63_0
  wire :a2stg_fracadd_frac2_in
  wire :a4stg_rndup_sng
  wire :a4stg_rndup_dbl
  wire :a4stg_rndup
  wire :a5stg_rndup
  wire :add_pipe_active_in
  wire :add_ctl_rst_l
  wire :dffrl_add_ctl_si
  wire :i_a1stg_in1_51_si
  wire :i_a1stg_in1_54_si
  wire :i_a1stg_in1_63_si
  wire :i_a1stg_in1_50_0_neq_0_si
  wire :i_a1stg_in1_53_32_neq_0_si
  wire :i_a1stg_in1_exp_eq_0_si
  wire :i_a1stg_in1_exp_neq_ffs_si
  wire :i_a1stg_in2_51_si
  wire :i_a1stg_in2_54_si
  wire :i_a1stg_in2_63_si
  wire :i_a1stg_in2_50_0_neq_0_si
  wire :i_a1stg_in2_53_32_neq_0_si
  wire :i_a1stg_in2_exp_eq_0_si
  wire :i_a1stg_in2_exp_neq_ffs_si
  wire :i_a1stg_op_q, width: 8
  wire :i_a1stg_op_si, width: 8
  wire :i_a1stg_sngop_din
  wire :i_a1stg_sngop_si
  wire :i_a1stg_sngopa_din, width: 4
  wire :i_a1stg_sngopa_q, width: 4
  wire :i_a1stg_sngopa_si, width: 4
  wire :i_a1stg_dblop_din
  wire :i_a1stg_dblop_si
  wire :i_a1stg_dblopa_din, width: 4
  wire :i_a1stg_dblopa_q, width: 4
  wire :i_a1stg_dblopa_si, width: 4
  wire :i_a1stg_rnd_mode_q, width: 2
  wire :i_a1stg_rnd_mode_si, width: 2
  wire :i_a1stg_id_q, width: 5
  wire :i_a1stg_id_si, width: 5
  wire :i_a1stg_fcc_q, width: 2
  wire :i_a1stg_fcc_si, width: 2
  wire :i_a2stg_opdec_q, width: 31
  wire :i_a2stg_opdec_si, width: 31
  wire :i_a2stg_rnd_mode_q, width: 2
  wire :i_a2stg_rnd_mode_si, width: 2
  wire :i_a2stg_id_q, width: 5
  wire :i_a2stg_id_si, width: 5
  wire :i_a2stg_fcc_q, width: 2
  wire :i_a2stg_fcc_si, width: 2
  wire :i_a3stg_opdec_din, width: 19
  wire :i_a3stg_opdec_q, width: 19
  wire :i_a3stg_opdec_si, width: 19
  wire :i_a3stg_faddsubopa_din, width: 2
  wire :i_a3stg_faddsubopa_q, width: 2
  wire :i_a3stg_faddsubopa_si, width: 2
  wire :i_a3stg_rnd_mode_q, width: 2
  wire :i_a3stg_rnd_mode_si, width: 2
  wire :i_a3stg_id_q, width: 5
  wire :i_a3stg_id_si, width: 5
  wire :i_a3stg_fcc_q, width: 2
  wire :i_a3stg_fcc_si, width: 2
  wire :i_a4stg_opdec_din, width: 18
  wire :i_a4stg_opdec_q, width: 18
  wire :i_a4stg_opdec_si, width: 18
  wire :i_a4stg_rnd_mode_q, width: 2
  wire :i_a4stg_rnd_mode_si, width: 2
  wire :i_a4stg_rnd_mode2_q, width: 2
  wire :i_a4stg_rnd_mode2_si, width: 2
  wire :i_a4stg_id_q, width: 10
  wire :i_a4stg_id_si, width: 10
  wire :i_a4stg_fcc_q, width: 2
  wire :i_a4stg_fcc_si, width: 2
  wire :i_a5stg_opdec_din, width: 9
  wire :i_a5stg_opdec_q, width: 9
  wire :i_a5stg_opdec_si, width: 9
  wire :i_a5stg_id_q, width: 10
  wire :i_a5stg_id_si, width: 10
  wire :i_a6stg_opdec_din, width: 6
  wire :i_a6stg_opdec_q, width: 6
  wire :i_a6stg_opdec_si, width: 6
  wire :i_add_id_out_q, width: 10
  wire :i_add_id_out_si, width: 10
  wire :i_add_fcc_out_q, width: 2
  wire :i_add_fcc_out_si, width: 2
  wire :i_add_pipe_active_en
  wire :i_add_pipe_active_si
  wire :i_a2stg_sign1_si
  wire :i_a2stg_sign2_si
  wire :i_a2stg_sub_si
  wire :i_a2stg_in2_neq_in1_frac_si
  wire :i_a2stg_in2_gt_in1_frac_si
  wire :i_a2stg_in2_eq_in1_exp_si
  wire :i_a2stg_in2_gt_in1_exp_din
  wire :i_a2stg_in2_gt_in1_exp_si
  wire :i_a2stg_nan_in_si
  wire :i_a2stg_nan_in2_si
  wire :i_a2stg_snan_in2_si
  wire :i_a2stg_qnan_in2_si
  wire :i_a2stg_snan_in1_si
  wire :i_a2stg_qnan_in1_si
  wire :i_a2stg_2zero_in_si
  wire :i_a2stg_2inf_in_si
  wire :i_a3stg_sign_si
  wire :i_a3stg_cc_q, width: 2
  wire :i_a3stg_cc_si, width: 2
  wire :i_a4stg_sign_si
  wire :i_a4stg_sign2_si
  wire :i_a4stg_cc_q, width: 2
  wire :i_a4stg_cc_si, width: 2
  wire :i_add_sign_out_si
  wire :i_add_cc_out_q, width: 2
  wire :i_add_cc_out_si, width: 2
  wire :i_a2stg_nv_si
  wire :i_a2stg_of_mask_si
  wire :i_a3stg_nv_si
  wire :i_a3stg_of_mask_si
  wire :i_a3stg_a2_expadd_11_din
  wire :i_a3stg_a2_expadd_11_si
  wire :i_a3stg_nx_tmp1_si
  wire :i_a3stg_nx_tmp2_si
  wire :i_a3stg_nx_tmp3_si
  wire :i_a4stg_nv_si
  wire :i_a4stg_nv2_si
  wire :i_a4stg_of_mask_si
  wire :i_a4stg_of_mask2_si
  wire :i_a4stg_nx_si
  wire :i_a4stg_nx2_si
  wire :i_add_nv_out_si
  wire :i_add_of_out_tmp1_si
  wire :i_add_of_out_tmp2_si
  wire :i_add_uf_out_si
  wire :i_add_nx_out_si
  wire :i_a2stg_fracadd_frac2_si

  instance :dffrl_add_ctl, DffrlAsync, SIZE: 1
  port :grst_l => [:dffrl_add_ctl, :din]
  port :rclk => [:dffrl_add_ctl, :clk]
  port :arst_l => [:dffrl_add_ctl, :rst_l]
  port [:dffrl_add_ctl, :q] => :add_ctl_rst_l
  port :se => [:dffrl_add_ctl, :se]
  port :dffrl_add_ctl_si => [:dffrl_add_ctl, :si]

  instance :i_a1stg_in1_51, DffeS113, SIZE: 1
  port :inq_in1_51 => [:i_a1stg_in1_51, :din]
  port :a1stg_step => [:i_a1stg_in1_51, :en]
  port :rclk => [:i_a1stg_in1_51, :clk]
  port [:i_a1stg_in1_51, :q] => :a1stg_in1_51
  port :se => [:i_a1stg_in1_51, :se]
  port :i_a1stg_in1_51_si => [:i_a1stg_in1_51, :si]

  instance :i_a1stg_in1_54, DffeS113, SIZE: 1
  port :inq_in1_54 => [:i_a1stg_in1_54, :din]
  port :a1stg_step => [:i_a1stg_in1_54, :en]
  port :rclk => [:i_a1stg_in1_54, :clk]
  port [:i_a1stg_in1_54, :q] => :a1stg_in1_54
  port :se => [:i_a1stg_in1_54, :se]
  port :i_a1stg_in1_54_si => [:i_a1stg_in1_54, :si]

  instance :i_a1stg_in1_63, DffeS113, SIZE: 1
  port :inq_in1_63 => [:i_a1stg_in1_63, :din]
  port :a1stg_step => [:i_a1stg_in1_63, :en]
  port :rclk => [:i_a1stg_in1_63, :clk]
  port [:i_a1stg_in1_63, :q] => :a1stg_in1_63
  port :se => [:i_a1stg_in1_63, :se]
  port :i_a1stg_in1_63_si => [:i_a1stg_in1_63, :si]

  instance :i_a1stg_in1_50_0_neq_0, DffeS113, SIZE: 1
  port :inq_in1_50_0_neq_0 => [:i_a1stg_in1_50_0_neq_0, :din]
  port :a1stg_step => [:i_a1stg_in1_50_0_neq_0, :en]
  port :rclk => [:i_a1stg_in1_50_0_neq_0, :clk]
  port [:i_a1stg_in1_50_0_neq_0, :q] => :a1stg_in1_50_0_neq_0
  port :se => [:i_a1stg_in1_50_0_neq_0, :se]
  port :i_a1stg_in1_50_0_neq_0_si => [:i_a1stg_in1_50_0_neq_0, :si]

  instance :i_a1stg_in1_53_32_neq_0, DffeS113, SIZE: 1
  port :inq_in1_53_32_neq_0 => [:i_a1stg_in1_53_32_neq_0, :din]
  port :a1stg_step => [:i_a1stg_in1_53_32_neq_0, :en]
  port :rclk => [:i_a1stg_in1_53_32_neq_0, :clk]
  port [:i_a1stg_in1_53_32_neq_0, :q] => :a1stg_in1_53_32_neq_0
  port :se => [:i_a1stg_in1_53_32_neq_0, :se]
  port :i_a1stg_in1_53_32_neq_0_si => [:i_a1stg_in1_53_32_neq_0, :si]

  instance :i_a1stg_in1_exp_eq_0, DffeS113, SIZE: 1
  port :inq_in1_exp_eq_0 => [:i_a1stg_in1_exp_eq_0, :din]
  port :a1stg_step => [:i_a1stg_in1_exp_eq_0, :en]
  port :rclk => [:i_a1stg_in1_exp_eq_0, :clk]
  port [:i_a1stg_in1_exp_eq_0, :q] => :a1stg_in1_exp_eq_0
  port :se => [:i_a1stg_in1_exp_eq_0, :se]
  port :i_a1stg_in1_exp_eq_0_si => [:i_a1stg_in1_exp_eq_0, :si]

  instance :i_a1stg_in1_exp_neq_ffs, DffeS113, SIZE: 1
  port :inq_in1_exp_neq_ffs => [:i_a1stg_in1_exp_neq_ffs, :din]
  port :a1stg_step => [:i_a1stg_in1_exp_neq_ffs, :en]
  port :rclk => [:i_a1stg_in1_exp_neq_ffs, :clk]
  port [:i_a1stg_in1_exp_neq_ffs, :q] => :a1stg_in1_exp_neq_ffs
  port :se => [:i_a1stg_in1_exp_neq_ffs, :se]
  port :i_a1stg_in1_exp_neq_ffs_si => [:i_a1stg_in1_exp_neq_ffs, :si]

  instance :i_a1stg_in2_51, DffeS113, SIZE: 1
  port :inq_in2_51 => [:i_a1stg_in2_51, :din]
  port :a1stg_step => [:i_a1stg_in2_51, :en]
  port :rclk => [:i_a1stg_in2_51, :clk]
  port [:i_a1stg_in2_51, :q] => :a1stg_in2_51
  port :se => [:i_a1stg_in2_51, :se]
  port :i_a1stg_in2_51_si => [:i_a1stg_in2_51, :si]

  instance :i_a1stg_in2_54, DffeS113, SIZE: 1
  port :inq_in2_54 => [:i_a1stg_in2_54, :din]
  port :a1stg_step => [:i_a1stg_in2_54, :en]
  port :rclk => [:i_a1stg_in2_54, :clk]
  port [:i_a1stg_in2_54, :q] => :a1stg_in2_54
  port :se => [:i_a1stg_in2_54, :se]
  port :i_a1stg_in2_54_si => [:i_a1stg_in2_54, :si]

  instance :i_a1stg_in2_63, DffeS113, SIZE: 1
  port :inq_in2_63 => [:i_a1stg_in2_63, :din]
  port :a1stg_step => [:i_a1stg_in2_63, :en]
  port :rclk => [:i_a1stg_in2_63, :clk]
  port [:i_a1stg_in2_63, :q] => :a1stg_in2_63
  port :se => [:i_a1stg_in2_63, :se]
  port :i_a1stg_in2_63_si => [:i_a1stg_in2_63, :si]

  instance :i_a1stg_in2_50_0_neq_0, DffeS113, SIZE: 1
  port :inq_in2_50_0_neq_0 => [:i_a1stg_in2_50_0_neq_0, :din]
  port :a1stg_step => [:i_a1stg_in2_50_0_neq_0, :en]
  port :rclk => [:i_a1stg_in2_50_0_neq_0, :clk]
  port [:i_a1stg_in2_50_0_neq_0, :q] => :a1stg_in2_50_0_neq_0
  port :se => [:i_a1stg_in2_50_0_neq_0, :se]
  port :i_a1stg_in2_50_0_neq_0_si => [:i_a1stg_in2_50_0_neq_0, :si]

  instance :i_a1stg_in2_53_32_neq_0, DffeS113, SIZE: 1
  port :inq_in2_53_32_neq_0 => [:i_a1stg_in2_53_32_neq_0, :din]
  port :a1stg_step => [:i_a1stg_in2_53_32_neq_0, :en]
  port :rclk => [:i_a1stg_in2_53_32_neq_0, :clk]
  port [:i_a1stg_in2_53_32_neq_0, :q] => :a1stg_in2_53_32_neq_0
  port :se => [:i_a1stg_in2_53_32_neq_0, :se]
  port :i_a1stg_in2_53_32_neq_0_si => [:i_a1stg_in2_53_32_neq_0, :si]

  instance :i_a1stg_in2_exp_eq_0, DffeS113, SIZE: 1
  port :inq_in2_exp_eq_0 => [:i_a1stg_in2_exp_eq_0, :din]
  port :a1stg_step => [:i_a1stg_in2_exp_eq_0, :en]
  port :rclk => [:i_a1stg_in2_exp_eq_0, :clk]
  port [:i_a1stg_in2_exp_eq_0, :q] => :a1stg_in2_exp_eq_0
  port :se => [:i_a1stg_in2_exp_eq_0, :se]
  port :i_a1stg_in2_exp_eq_0_si => [:i_a1stg_in2_exp_eq_0, :si]

  instance :i_a1stg_in2_exp_neq_ffs, DffeS113, SIZE: 1
  port :inq_in2_exp_neq_ffs => [:i_a1stg_in2_exp_neq_ffs, :din]
  port :a1stg_step => [:i_a1stg_in2_exp_neq_ffs, :en]
  port :rclk => [:i_a1stg_in2_exp_neq_ffs, :clk]
  port [:i_a1stg_in2_exp_neq_ffs, :q] => :a1stg_in2_exp_neq_ffs
  port :se => [:i_a1stg_in2_exp_neq_ffs, :se]
  port :i_a1stg_in2_exp_neq_ffs_si => [:i_a1stg_in2_exp_neq_ffs, :si]

  instance :i_a1stg_op, DffreS318, SIZE: 8
  port :a1stg_op_in => [:i_a1stg_op, :din]
  port :reset => [:i_a1stg_op, :rst]
  port :a1stg_step => [:i_a1stg_op, :en]
  port :rclk => [:i_a1stg_op, :clk]
  port [:i_a1stg_op, :q] => :i_a1stg_op_q
  port :se => [:i_a1stg_op, :se]
  port :i_a1stg_op_si => [:i_a1stg_op, :si]

  instance :i_a1stg_sngop, DffeS113, SIZE: 1
  port :i_a1stg_sngop_din => [:i_a1stg_sngop, :din]
  port :a1stg_step => [:i_a1stg_sngop, :en]
  port :rclk => [:i_a1stg_sngop, :clk]
  port [:i_a1stg_sngop, :q] => :a1stg_sngop
  port :se => [:i_a1stg_sngop, :se]
  port :i_a1stg_sngop_si => [:i_a1stg_sngop, :si]

  instance :i_a1stg_sngopa, DffeS, SIZE: 4
  port :i_a1stg_sngopa_din => [:i_a1stg_sngopa, :din]
  port :a1stg_step => [:i_a1stg_sngopa, :en]
  port :rclk => [:i_a1stg_sngopa, :clk]
  port [:i_a1stg_sngopa, :q] => :i_a1stg_sngopa_q
  port :se => [:i_a1stg_sngopa, :se]
  port :i_a1stg_sngopa_si => [:i_a1stg_sngopa, :si]

  instance :i_a1stg_dblop, DffeS113, SIZE: 1
  port :i_a1stg_dblop_din => [:i_a1stg_dblop, :din]
  port :a1stg_step => [:i_a1stg_dblop, :en]
  port :rclk => [:i_a1stg_dblop, :clk]
  port [:i_a1stg_dblop, :q] => :a1stg_dblop
  port :se => [:i_a1stg_dblop, :se]
  port :i_a1stg_dblop_si => [:i_a1stg_dblop, :si]

  instance :i_a1stg_dblopa, DffeS, SIZE: 4
  port :i_a1stg_dblopa_din => [:i_a1stg_dblopa, :din]
  port :a1stg_step => [:i_a1stg_dblopa, :en]
  port :rclk => [:i_a1stg_dblopa, :clk]
  port [:i_a1stg_dblopa, :q] => :i_a1stg_dblopa_q
  port :se => [:i_a1stg_dblopa, :se]
  port :i_a1stg_dblopa_si => [:i_a1stg_dblopa, :si]

  instance :i_a1stg_rnd_mode, DffeS166, SIZE: 2
  port :inq_rnd_mode => [:i_a1stg_rnd_mode, :din]
  port :a1stg_step => [:i_a1stg_rnd_mode, :en]
  port :rclk => [:i_a1stg_rnd_mode, :clk]
  port [:i_a1stg_rnd_mode, :q] => :i_a1stg_rnd_mode_q
  port :se => [:i_a1stg_rnd_mode, :se]
  port :i_a1stg_rnd_mode_si => [:i_a1stg_rnd_mode, :si]

  instance :i_a1stg_id, DffeS155, SIZE: 5
  port :inq_id => [:i_a1stg_id, :din]
  port :a1stg_step => [:i_a1stg_id, :en]
  port :rclk => [:i_a1stg_id, :clk]
  port [:i_a1stg_id, :q] => :i_a1stg_id_q
  port :se => [:i_a1stg_id, :se]
  port :i_a1stg_id_si => [:i_a1stg_id, :si]

  instance :i_a1stg_fcc, DffeS166, SIZE: 2
  port :inq_fcc => [:i_a1stg_fcc, :din]
  port :a1stg_step => [:i_a1stg_fcc, :en]
  port :rclk => [:i_a1stg_fcc, :clk]
  port [:i_a1stg_fcc, :q] => :i_a1stg_fcc_q
  port :se => [:i_a1stg_fcc, :se]
  port :i_a1stg_fcc_si => [:i_a1stg_fcc, :si]

  instance :i_a2stg_opdec, DffreS402, SIZE: 31
  port :a2stg_opdec_in => [:i_a2stg_opdec, :din]
  port :reset => [:i_a2stg_opdec, :rst]
  port :a6stg_step => [:i_a2stg_opdec, :en]
  port :rclk => [:i_a2stg_opdec, :clk]
  port [:i_a2stg_opdec, :q] => :i_a2stg_opdec_q
  port :se => [:i_a2stg_opdec, :se]
  port :i_a2stg_opdec_si => [:i_a2stg_opdec, :si]

  instance :i_a2stg_rnd_mode, DffeS166, SIZE: 2
  port :a1stg_rnd_mode => [:i_a2stg_rnd_mode, :din]
  port :a6stg_step => [:i_a2stg_rnd_mode, :en]
  port :rclk => [:i_a2stg_rnd_mode, :clk]
  port [:i_a2stg_rnd_mode, :q] => :i_a2stg_rnd_mode_q
  port :se => [:i_a2stg_rnd_mode, :se]
  port :i_a2stg_rnd_mode_si => [:i_a2stg_rnd_mode, :si]

  instance :i_a2stg_id, DffeS155, SIZE: 5
  port :a1stg_id => [:i_a2stg_id, :din]
  port :a6stg_step => [:i_a2stg_id, :en]
  port :rclk => [:i_a2stg_id, :clk]
  port [:i_a2stg_id, :q] => :i_a2stg_id_q
  port :se => [:i_a2stg_id, :se]
  port :i_a2stg_id_si => [:i_a2stg_id, :si]

  instance :i_a2stg_fcc, DffeS166, SIZE: 2
  port :a1stg_fcc => [:i_a2stg_fcc, :din]
  port :a6stg_step => [:i_a2stg_fcc, :en]
  port :rclk => [:i_a2stg_fcc, :clk]
  port [:i_a2stg_fcc, :q] => :i_a2stg_fcc_q
  port :se => [:i_a2stg_fcc, :se]
  port :i_a2stg_fcc_si => [:i_a2stg_fcc, :si]

  instance :i_a3stg_opdec, DffreS403, SIZE: 19
  port :i_a3stg_opdec_din => [:i_a3stg_opdec, :din]
  port :reset => [:i_a3stg_opdec, :rst]
  port :a6stg_step => [:i_a3stg_opdec, :en]
  port :rclk => [:i_a3stg_opdec, :clk]
  port [:i_a3stg_opdec, :q] => :i_a3stg_opdec_q
  port :se => [:i_a3stg_opdec, :se]
  port :i_a3stg_opdec_si => [:i_a3stg_opdec, :si]

  instance :i_a3stg_faddsubopa, DffreS117, SIZE: 2
  port :i_a3stg_faddsubopa_din => [:i_a3stg_faddsubopa, :din]
  port :reset => [:i_a3stg_faddsubopa, :rst]
  port :a6stg_step => [:i_a3stg_faddsubopa, :en]
  port :rclk => [:i_a3stg_faddsubopa, :clk]
  port [:i_a3stg_faddsubopa, :q] => :i_a3stg_faddsubopa_q
  port :se => [:i_a3stg_faddsubopa, :se]
  port :i_a3stg_faddsubopa_si => [:i_a3stg_faddsubopa, :si]

  instance :i_a3stg_rnd_mode, DffeS166, SIZE: 2
  port :a2stg_rnd_mode => [:i_a3stg_rnd_mode, :din]
  port :a6stg_step => [:i_a3stg_rnd_mode, :en]
  port :rclk => [:i_a3stg_rnd_mode, :clk]
  port [:i_a3stg_rnd_mode, :q] => :i_a3stg_rnd_mode_q
  port :se => [:i_a3stg_rnd_mode, :se]
  port :i_a3stg_rnd_mode_si => [:i_a3stg_rnd_mode, :si]

  instance :i_a3stg_id, DffeS155, SIZE: 5
  port :a2stg_id => [:i_a3stg_id, :din]
  port :a6stg_step => [:i_a3stg_id, :en]
  port :rclk => [:i_a3stg_id, :clk]
  port [:i_a3stg_id, :q] => :i_a3stg_id_q
  port :se => [:i_a3stg_id, :se]
  port :i_a3stg_id_si => [:i_a3stg_id, :si]

  instance :i_a3stg_fcc, DffeS166, SIZE: 2
  port :a2stg_fcc => [:i_a3stg_fcc, :din]
  port :a6stg_step => [:i_a3stg_fcc, :en]
  port :rclk => [:i_a3stg_fcc, :clk]
  port [:i_a3stg_fcc, :q] => :i_a3stg_fcc_q
  port :se => [:i_a3stg_fcc, :se]
  port :i_a3stg_fcc_si => [:i_a3stg_fcc, :si]

  instance :i_a4stg_opdec, DffreS404, SIZE: 18
  port :i_a4stg_opdec_din => [:i_a4stg_opdec, :din]
  port :reset => [:i_a4stg_opdec, :rst]
  port :a6stg_step => [:i_a4stg_opdec, :en]
  port :rclk => [:i_a4stg_opdec, :clk]
  port [:i_a4stg_opdec, :q] => :i_a4stg_opdec_q
  port :se => [:i_a4stg_opdec, :se]
  port :i_a4stg_opdec_si => [:i_a4stg_opdec, :si]

  instance :i_a4stg_rnd_mode, DffeS166, SIZE: 2
  port :a4stg_rnd_mode_in => [:i_a4stg_rnd_mode, :din]
  port :a6stg_step => [:i_a4stg_rnd_mode, :en]
  port :rclk => [:i_a4stg_rnd_mode, :clk]
  port [:i_a4stg_rnd_mode, :q] => :i_a4stg_rnd_mode_q
  port :se => [:i_a4stg_rnd_mode, :se]
  port :i_a4stg_rnd_mode_si => [:i_a4stg_rnd_mode, :si]

  instance :i_a4stg_rnd_mode2, DffeS166, SIZE: 2
  port :a3stg_rnd_mode => [:i_a4stg_rnd_mode2, :din]
  port :a6stg_step => [:i_a4stg_rnd_mode2, :en]
  port :rclk => [:i_a4stg_rnd_mode2, :clk]
  port [:i_a4stg_rnd_mode2, :q] => :i_a4stg_rnd_mode2_q
  port :se => [:i_a4stg_rnd_mode2, :se]
  port :i_a4stg_rnd_mode2_si => [:i_a4stg_rnd_mode2, :si]

  instance :i_a4stg_id, DffeS373, SIZE: 10
  port :a4stg_id_in => [:i_a4stg_id, :din]
  port :a6stg_step => [:i_a4stg_id, :en]
  port :rclk => [:i_a4stg_id, :clk]
  port [:i_a4stg_id, :q] => :i_a4stg_id_q
  port :se => [:i_a4stg_id, :se]
  port :i_a4stg_id_si => [:i_a4stg_id, :si]

  instance :i_a4stg_fcc, DffeS166, SIZE: 2
  port :a3stg_fcc => [:i_a4stg_fcc, :din]
  port :a6stg_step => [:i_a4stg_fcc, :en]
  port :rclk => [:i_a4stg_fcc, :clk]
  port [:i_a4stg_fcc, :q] => :i_a4stg_fcc_q
  port :se => [:i_a4stg_fcc, :se]
  port :i_a4stg_fcc_si => [:i_a4stg_fcc, :si]

  instance :i_a5stg_opdec, DffreS405, SIZE: 9
  port :i_a5stg_opdec_din => [:i_a5stg_opdec, :din]
  port :reset => [:i_a5stg_opdec, :rst]
  port :a6stg_step => [:i_a5stg_opdec, :en]
  port :rclk => [:i_a5stg_opdec, :clk]
  port [:i_a5stg_opdec, :q] => :i_a5stg_opdec_q
  port :se => [:i_a5stg_opdec, :se]
  port :i_a5stg_opdec_si => [:i_a5stg_opdec, :si]

  instance :i_a5stg_id, DffeS373, SIZE: 10
  port :a4stg_id => [:i_a5stg_id, :din]
  port :a6stg_step => [:i_a5stg_id, :en]
  port :rclk => [:i_a5stg_id, :clk]
  port [:i_a5stg_id, :q] => :i_a5stg_id_q
  port :se => [:i_a5stg_id, :se]
  port :i_a5stg_id_si => [:i_a5stg_id, :si]

  instance :i_a6stg_opdec, DffreS295, SIZE: 6
  port :i_a6stg_opdec_din => [:i_a6stg_opdec, :din]
  port :reset => [:i_a6stg_opdec, :rst]
  port :a6stg_step => [:i_a6stg_opdec, :en]
  port :rclk => [:i_a6stg_opdec, :clk]
  port [:i_a6stg_opdec, :q] => :i_a6stg_opdec_q
  port :se => [:i_a6stg_opdec, :se]
  port :i_a6stg_opdec_si => [:i_a6stg_opdec, :si]

  instance :i_add_id_out, DffS80, SIZE: 10
  port :add_id_out_in => [:i_add_id_out, :din]
  port :rclk => [:i_add_id_out, :clk]
  port [:i_add_id_out, :q] => :i_add_id_out_q
  port :se => [:i_add_id_out, :se]
  port :i_add_id_out_si => [:i_add_id_out, :si]

  instance :i_add_fcc_out, DffeS166, SIZE: 2
  port :add_fcc_out_in => [:i_add_fcc_out, :din]
  port :a6stg_step => [:i_add_fcc_out, :en]
  port :rclk => [:i_add_fcc_out, :clk]
  port [:i_add_fcc_out, :q] => :i_add_fcc_out_q
  port :se => [:i_add_fcc_out, :se]
  port :i_add_fcc_out_si => [:i_add_fcc_out, :si]

  instance :i_add_pipe_active, DffreS107, SIZE: 1
  port :add_pipe_active_in => [:i_add_pipe_active, :din]
  port :reset => [:i_add_pipe_active, :rst]
  port :i_add_pipe_active_en => [:i_add_pipe_active, :en]
  port :rclk => [:i_add_pipe_active, :clk]
  port [:i_add_pipe_active, :q] => :add_pipe_active
  port :se => [:i_add_pipe_active, :se]
  port :i_add_pipe_active_si => [:i_add_pipe_active, :si]

  instance :i_a2stg_sign1, DffeS113, SIZE: 1
  port :a1stg_in1_63 => [:i_a2stg_sign1, :din]
  port :a6stg_step => [:i_a2stg_sign1, :en]
  port :rclk => [:i_a2stg_sign1, :clk]
  port [:i_a2stg_sign1, :q] => :a2stg_sign1
  port :se => [:i_a2stg_sign1, :se]
  port :i_a2stg_sign1_si => [:i_a2stg_sign1, :si]

  instance :i_a2stg_sign2, DffeS113, SIZE: 1
  port :a1stg_in2_63 => [:i_a2stg_sign2, :din]
  port :a6stg_step => [:i_a2stg_sign2, :en]
  port :rclk => [:i_a2stg_sign2, :clk]
  port [:i_a2stg_sign2, :q] => :a2stg_sign2
  port :se => [:i_a2stg_sign2, :se]
  port :i_a2stg_sign2_si => [:i_a2stg_sign2, :si]

  instance :i_a2stg_sub, DffeS113, SIZE: 1
  port :a1stg_sub => [:i_a2stg_sub, :din]
  port :a6stg_step => [:i_a2stg_sub, :en]
  port :rclk => [:i_a2stg_sub, :clk]
  port [:i_a2stg_sub, :q] => :a2stg_sub
  port :se => [:i_a2stg_sub, :se]
  port :i_a2stg_sub_si => [:i_a2stg_sub, :si]

  instance :i_a2stg_in2_neq_in1_frac, DffeS113, SIZE: 1
  port :a1stg_in2_neq_in1_frac => [:i_a2stg_in2_neq_in1_frac, :din]
  port :a6stg_step => [:i_a2stg_in2_neq_in1_frac, :en]
  port :rclk => [:i_a2stg_in2_neq_in1_frac, :clk]
  port [:i_a2stg_in2_neq_in1_frac, :q] => :a2stg_in2_neq_in1_frac
  port :se => [:i_a2stg_in2_neq_in1_frac, :se]
  port :i_a2stg_in2_neq_in1_frac_si => [:i_a2stg_in2_neq_in1_frac, :si]

  instance :i_a2stg_in2_gt_in1_frac, DffeS113, SIZE: 1
  port :a1stg_in2_gt_in1_frac => [:i_a2stg_in2_gt_in1_frac, :din]
  port :a6stg_step => [:i_a2stg_in2_gt_in1_frac, :en]
  port :rclk => [:i_a2stg_in2_gt_in1_frac, :clk]
  port [:i_a2stg_in2_gt_in1_frac, :q] => :a2stg_in2_gt_in1_frac
  port :se => [:i_a2stg_in2_gt_in1_frac, :se]
  port :i_a2stg_in2_gt_in1_frac_si => [:i_a2stg_in2_gt_in1_frac, :si]

  instance :i_a2stg_in2_eq_in1_exp, DffeS113, SIZE: 1
  port :a1stg_in2_eq_in1_exp => [:i_a2stg_in2_eq_in1_exp, :din]
  port :a6stg_step => [:i_a2stg_in2_eq_in1_exp, :en]
  port :rclk => [:i_a2stg_in2_eq_in1_exp, :clk]
  port [:i_a2stg_in2_eq_in1_exp, :q] => :a2stg_in2_eq_in1_exp
  port :se => [:i_a2stg_in2_eq_in1_exp, :se]
  port :i_a2stg_in2_eq_in1_exp_si => [:i_a2stg_in2_eq_in1_exp, :si]

  instance :i_a2stg_in2_gt_in1_exp, DffeS113, SIZE: 1
  port :i_a2stg_in2_gt_in1_exp_din => [:i_a2stg_in2_gt_in1_exp, :din]
  port :a6stg_step => [:i_a2stg_in2_gt_in1_exp, :en]
  port :rclk => [:i_a2stg_in2_gt_in1_exp, :clk]
  port [:i_a2stg_in2_gt_in1_exp, :q] => :a2stg_in2_gt_in1_exp
  port :se => [:i_a2stg_in2_gt_in1_exp, :se]
  port :i_a2stg_in2_gt_in1_exp_si => [:i_a2stg_in2_gt_in1_exp, :si]

  instance :i_a2stg_nan_in, DffeS113, SIZE: 1
  port :a1stg_nan_in => [:i_a2stg_nan_in, :din]
  port :a6stg_step => [:i_a2stg_nan_in, :en]
  port :rclk => [:i_a2stg_nan_in, :clk]
  port [:i_a2stg_nan_in, :q] => :a2stg_nan_in
  port :se => [:i_a2stg_nan_in, :se]
  port :i_a2stg_nan_in_si => [:i_a2stg_nan_in, :si]

  instance :i_a2stg_nan_in2, DffeS113, SIZE: 1
  port :a1stg_nan_in2 => [:i_a2stg_nan_in2, :din]
  port :a6stg_step => [:i_a2stg_nan_in2, :en]
  port :rclk => [:i_a2stg_nan_in2, :clk]
  port [:i_a2stg_nan_in2, :q] => :a2stg_nan_in2
  port :se => [:i_a2stg_nan_in2, :se]
  port :i_a2stg_nan_in2_si => [:i_a2stg_nan_in2, :si]

  instance :i_a2stg_snan_in2, DffeS113, SIZE: 1
  port :a1stg_snan_in2 => [:i_a2stg_snan_in2, :din]
  port :a6stg_step => [:i_a2stg_snan_in2, :en]
  port :rclk => [:i_a2stg_snan_in2, :clk]
  port [:i_a2stg_snan_in2, :q] => :a2stg_snan_in2
  port :se => [:i_a2stg_snan_in2, :se]
  port :i_a2stg_snan_in2_si => [:i_a2stg_snan_in2, :si]

  instance :i_a2stg_qnan_in2, DffeS113, SIZE: 1
  port :a1stg_qnan_in2 => [:i_a2stg_qnan_in2, :din]
  port :a6stg_step => [:i_a2stg_qnan_in2, :en]
  port :rclk => [:i_a2stg_qnan_in2, :clk]
  port [:i_a2stg_qnan_in2, :q] => :a2stg_qnan_in2
  port :se => [:i_a2stg_qnan_in2, :se]
  port :i_a2stg_qnan_in2_si => [:i_a2stg_qnan_in2, :si]

  instance :i_a2stg_snan_in1, DffeS113, SIZE: 1
  port :a1stg_snan_in1 => [:i_a2stg_snan_in1, :din]
  port :a6stg_step => [:i_a2stg_snan_in1, :en]
  port :rclk => [:i_a2stg_snan_in1, :clk]
  port [:i_a2stg_snan_in1, :q] => :a2stg_snan_in1
  port :se => [:i_a2stg_snan_in1, :se]
  port :i_a2stg_snan_in1_si => [:i_a2stg_snan_in1, :si]

  instance :i_a2stg_qnan_in1, DffeS113, SIZE: 1
  port :a1stg_qnan_in1 => [:i_a2stg_qnan_in1, :din]
  port :a6stg_step => [:i_a2stg_qnan_in1, :en]
  port :rclk => [:i_a2stg_qnan_in1, :clk]
  port [:i_a2stg_qnan_in1, :q] => :a2stg_qnan_in1
  port :se => [:i_a2stg_qnan_in1, :se]
  port :i_a2stg_qnan_in1_si => [:i_a2stg_qnan_in1, :si]

  instance :i_a2stg_2zero_in, DffeS113, SIZE: 1
  port :a1stg_2zero_in => [:i_a2stg_2zero_in, :din]
  port :a6stg_step => [:i_a2stg_2zero_in, :en]
  port :rclk => [:i_a2stg_2zero_in, :clk]
  port [:i_a2stg_2zero_in, :q] => :a2stg_2zero_in
  port :se => [:i_a2stg_2zero_in, :se]
  port :i_a2stg_2zero_in_si => [:i_a2stg_2zero_in, :si]

  instance :i_a2stg_2inf_in, DffeS113, SIZE: 1
  port :a1stg_2inf_in => [:i_a2stg_2inf_in, :din]
  port :a6stg_step => [:i_a2stg_2inf_in, :en]
  port :rclk => [:i_a2stg_2inf_in, :clk]
  port [:i_a2stg_2inf_in, :q] => :a2stg_2inf_in
  port :se => [:i_a2stg_2inf_in, :se]
  port :i_a2stg_2inf_in_si => [:i_a2stg_2inf_in, :si]

  instance :i_a3stg_sign, DffeS113, SIZE: 1
  port :a3stg_sign_in => [:i_a3stg_sign, :din]
  port :a6stg_step => [:i_a3stg_sign, :en]
  port :rclk => [:i_a3stg_sign, :clk]
  port [:i_a3stg_sign, :q] => :a3stg_sign
  port :se => [:i_a3stg_sign, :se]
  port :i_a3stg_sign_si => [:i_a3stg_sign, :si]

  instance :i_a3stg_cc, DffeS166, SIZE: 2
  port :a2stg_cc => [:i_a3stg_cc, :din]
  port :a6stg_step => [:i_a3stg_cc, :en]
  port :rclk => [:i_a3stg_cc, :clk]
  port [:i_a3stg_cc, :q] => :i_a3stg_cc_q
  port :se => [:i_a3stg_cc, :se]
  port :i_a3stg_cc_si => [:i_a3stg_cc, :si]

  instance :i_a4stg_sign, DffeS113, SIZE: 1
  port :a4stg_sign_in => [:i_a4stg_sign, :din]
  port :a6stg_step => [:i_a4stg_sign, :en]
  port :rclk => [:i_a4stg_sign, :clk]
  port [:i_a4stg_sign, :q] => :a4stg_sign
  port :se => [:i_a4stg_sign, :se]
  port :i_a4stg_sign_si => [:i_a4stg_sign, :si]

  instance :i_a4stg_sign2, DffeS113, SIZE: 1
  port :a3stg_sign => [:i_a4stg_sign2, :din]
  port :a6stg_step => [:i_a4stg_sign2, :en]
  port :rclk => [:i_a4stg_sign2, :clk]
  port [:i_a4stg_sign2, :q] => :a4stg_sign2
  port :se => [:i_a4stg_sign2, :se]
  port :i_a4stg_sign2_si => [:i_a4stg_sign2, :si]

  instance :i_a4stg_cc, DffeS166, SIZE: 2
  port :a3stg_cc => [:i_a4stg_cc, :din]
  port :a6stg_step => [:i_a4stg_cc, :en]
  port :rclk => [:i_a4stg_cc, :clk]
  port [:i_a4stg_cc, :q] => :i_a4stg_cc_q
  port :se => [:i_a4stg_cc, :se]
  port :i_a4stg_cc_si => [:i_a4stg_cc, :si]

  instance :i_add_sign_out, DffeS113, SIZE: 1
  port :a4stg_sign => [:i_add_sign_out, :din]
  port :a6stg_step => [:i_add_sign_out, :en]
  port :rclk => [:i_add_sign_out, :clk]
  port [:i_add_sign_out, :q] => :add_sign_out
  port :se => [:i_add_sign_out, :se]
  port :i_add_sign_out_si => [:i_add_sign_out, :si]

  instance :i_add_cc_out, DffeS166, SIZE: 2
  port :add_cc_out_in => [:i_add_cc_out, :din]
  port :a6stg_step => [:i_add_cc_out, :en]
  port :rclk => [:i_add_cc_out, :clk]
  port [:i_add_cc_out, :q] => :i_add_cc_out_q
  port :se => [:i_add_cc_out, :se]
  port :i_add_cc_out_si => [:i_add_cc_out, :si]

  instance :i_a2stg_nv, DffeS113, SIZE: 1
  port :a1stg_nv => [:i_a2stg_nv, :din]
  port :a6stg_step => [:i_a2stg_nv, :en]
  port :rclk => [:i_a2stg_nv, :clk]
  port [:i_a2stg_nv, :q] => :a2stg_nv
  port :se => [:i_a2stg_nv, :se]
  port :i_a2stg_nv_si => [:i_a2stg_nv, :si]

  instance :i_a2stg_of_mask, DffeS113, SIZE: 1
  port :a1stg_of_mask => [:i_a2stg_of_mask, :din]
  port :a6stg_step => [:i_a2stg_of_mask, :en]
  port :rclk => [:i_a2stg_of_mask, :clk]
  port [:i_a2stg_of_mask, :q] => :a2stg_of_mask
  port :se => [:i_a2stg_of_mask, :se]
  port :i_a2stg_of_mask_si => [:i_a2stg_of_mask, :si]

  instance :i_a3stg_nv, DffeS113, SIZE: 1
  port :a3stg_nv_in => [:i_a3stg_nv, :din]
  port :a6stg_step => [:i_a3stg_nv, :en]
  port :rclk => [:i_a3stg_nv, :clk]
  port [:i_a3stg_nv, :q] => :a3stg_nv
  port :se => [:i_a3stg_nv, :se]
  port :i_a3stg_nv_si => [:i_a3stg_nv, :si]

  instance :i_a3stg_of_mask, DffeS113, SIZE: 1
  port :a2stg_of_mask => [:i_a3stg_of_mask, :din]
  port :a6stg_step => [:i_a3stg_of_mask, :en]
  port :rclk => [:i_a3stg_of_mask, :clk]
  port [:i_a3stg_of_mask, :q] => :a3stg_of_mask
  port :se => [:i_a3stg_of_mask, :se]
  port :i_a3stg_of_mask_si => [:i_a3stg_of_mask, :si]

  instance :i_a3stg_a2_expadd_11, DffeS113, SIZE: 1
  port :i_a3stg_a2_expadd_11_din => [:i_a3stg_a2_expadd_11, :din]
  port :a6stg_step => [:i_a3stg_a2_expadd_11, :en]
  port :rclk => [:i_a3stg_a2_expadd_11, :clk]
  port [:i_a3stg_a2_expadd_11, :q] => :a3stg_a2_expadd_11
  port :se => [:i_a3stg_a2_expadd_11, :se]
  port :i_a3stg_a2_expadd_11_si => [:i_a3stg_a2_expadd_11, :si]

  instance :i_a3stg_nx_tmp1, DffeS113, SIZE: 1
  port :a2stg_nx_tmp1 => [:i_a3stg_nx_tmp1, :din]
  port :a6stg_step => [:i_a3stg_nx_tmp1, :en]
  port :rclk => [:i_a3stg_nx_tmp1, :clk]
  port [:i_a3stg_nx_tmp1, :q] => :a3stg_nx_tmp1
  port :se => [:i_a3stg_nx_tmp1, :se]
  port :i_a3stg_nx_tmp1_si => [:i_a3stg_nx_tmp1, :si]

  instance :i_a3stg_nx_tmp2, DffeS113, SIZE: 1
  port :a2stg_nx_tmp2 => [:i_a3stg_nx_tmp2, :din]
  port :a6stg_step => [:i_a3stg_nx_tmp2, :en]
  port :rclk => [:i_a3stg_nx_tmp2, :clk]
  port [:i_a3stg_nx_tmp2, :q] => :a3stg_nx_tmp2
  port :se => [:i_a3stg_nx_tmp2, :se]
  port :i_a3stg_nx_tmp2_si => [:i_a3stg_nx_tmp2, :si]

  instance :i_a3stg_nx_tmp3, DffeS113, SIZE: 1
  port :a2stg_nx_tmp3 => [:i_a3stg_nx_tmp3, :din]
  port :a6stg_step => [:i_a3stg_nx_tmp3, :en]
  port :rclk => [:i_a3stg_nx_tmp3, :clk]
  port [:i_a3stg_nx_tmp3, :q] => :a3stg_nx_tmp3
  port :se => [:i_a3stg_nx_tmp3, :se]
  port :i_a3stg_nx_tmp3_si => [:i_a3stg_nx_tmp3, :si]

  instance :i_a4stg_nv, DffeS113, SIZE: 1
  port :a4stg_nv_in => [:i_a4stg_nv, :din]
  port :a6stg_step => [:i_a4stg_nv, :en]
  port :rclk => [:i_a4stg_nv, :clk]
  port [:i_a4stg_nv, :q] => :a4stg_nv
  port :se => [:i_a4stg_nv, :se]
  port :i_a4stg_nv_si => [:i_a4stg_nv, :si]

  instance :i_a4stg_nv2, DffeS113, SIZE: 1
  port :a3stg_nv => [:i_a4stg_nv2, :din]
  port :a6stg_step => [:i_a4stg_nv2, :en]
  port :rclk => [:i_a4stg_nv2, :clk]
  port [:i_a4stg_nv2, :q] => :a4stg_nv2
  port :se => [:i_a4stg_nv2, :se]
  port :i_a4stg_nv2_si => [:i_a4stg_nv2, :si]

  instance :i_a4stg_of_mask, DffeS113, SIZE: 1
  port :a4stg_of_mask_in => [:i_a4stg_of_mask, :din]
  port :a6stg_step => [:i_a4stg_of_mask, :en]
  port :rclk => [:i_a4stg_of_mask, :clk]
  port [:i_a4stg_of_mask, :q] => :a4stg_of_mask
  port :se => [:i_a4stg_of_mask, :se]
  port :i_a4stg_of_mask_si => [:i_a4stg_of_mask, :si]

  instance :i_a4stg_of_mask2, DffeS113, SIZE: 1
  port :a3stg_of_mask => [:i_a4stg_of_mask2, :din]
  port :a6stg_step => [:i_a4stg_of_mask2, :en]
  port :rclk => [:i_a4stg_of_mask2, :clk]
  port [:i_a4stg_of_mask2, :q] => :a4stg_of_mask2
  port :se => [:i_a4stg_of_mask2, :se]
  port :i_a4stg_of_mask2_si => [:i_a4stg_of_mask2, :si]

  instance :i_a4stg_nx, DffeS113, SIZE: 1
  port :a4stg_nx_in => [:i_a4stg_nx, :din]
  port :a6stg_step => [:i_a4stg_nx, :en]
  port :rclk => [:i_a4stg_nx, :clk]
  port [:i_a4stg_nx, :q] => :a4stg_nx
  port :se => [:i_a4stg_nx, :se]
  port :i_a4stg_nx_si => [:i_a4stg_nx, :si]

  instance :i_a4stg_nx2, DffeS113, SIZE: 1
  port :a3stg_nx => [:i_a4stg_nx2, :din]
  port :a6stg_step => [:i_a4stg_nx2, :en]
  port :rclk => [:i_a4stg_nx2, :clk]
  port [:i_a4stg_nx2, :q] => :a4stg_nx2
  port :se => [:i_a4stg_nx2, :se]
  port :i_a4stg_nx2_si => [:i_a4stg_nx2, :si]

  instance :i_add_nv_out, DffeS113, SIZE: 1
  port :a4stg_nv => [:i_add_nv_out, :din]
  port :a6stg_step => [:i_add_nv_out, :en]
  port :rclk => [:i_add_nv_out, :clk]
  port [:i_add_nv_out, :q] => :add_nv_out
  port :se => [:i_add_nv_out, :se]
  port :i_add_nv_out_si => [:i_add_nv_out, :si]

  instance :i_add_of_out_tmp1, DffeS113, SIZE: 1
  port :add_of_out_tmp1_in => [:i_add_of_out_tmp1, :din]
  port :a6stg_step => [:i_add_of_out_tmp1, :en]
  port :rclk => [:i_add_of_out_tmp1, :clk]
  port [:i_add_of_out_tmp1, :q] => :add_of_out_tmp1
  port :se => [:i_add_of_out_tmp1, :se]
  port :i_add_of_out_tmp1_si => [:i_add_of_out_tmp1, :si]

  instance :i_add_of_out_tmp2, DffeS113, SIZE: 1
  port :a4stg_in_of => [:i_add_of_out_tmp2, :din]
  port :a6stg_step => [:i_add_of_out_tmp2, :en]
  port :rclk => [:i_add_of_out_tmp2, :clk]
  port [:i_add_of_out_tmp2, :q] => :add_of_out_tmp2
  port :se => [:i_add_of_out_tmp2, :se]
  port :i_add_of_out_tmp2_si => [:i_add_of_out_tmp2, :si]

  instance :i_add_uf_out, DffeS113, SIZE: 1
  port :a4stg_uf => [:i_add_uf_out, :din]
  port :a6stg_step => [:i_add_uf_out, :en]
  port :rclk => [:i_add_uf_out, :clk]
  port [:i_add_uf_out, :q] => :add_uf_out
  port :se => [:i_add_uf_out, :se]
  port :i_add_uf_out_si => [:i_add_uf_out, :si]

  instance :i_add_nx_out, DffeS113, SIZE: 1
  port :add_nx_out_in => [:i_add_nx_out, :din]
  port :a6stg_step => [:i_add_nx_out, :en]
  port :rclk => [:i_add_nx_out, :clk]
  port [:i_add_nx_out, :q] => :add_nx_out
  port :se => [:i_add_nx_out, :se]
  port :i_add_nx_out_si => [:i_add_nx_out, :si]

  instance :i_a2stg_fracadd_frac2, DffeS113, SIZE: 1
  port :a2stg_fracadd_frac2_in => [:i_a2stg_fracadd_frac2, :din]
  port :a6stg_step => [:i_a2stg_fracadd_frac2, :en]
  port :rclk => [:i_a2stg_fracadd_frac2, :clk]
  port [:i_a2stg_fracadd_frac2, :q] => :a2stg_fracadd_frac2
  port :se => [:i_a2stg_fracadd_frac2, :se]
  port :i_a2stg_fracadd_frac2_si => [:i_a2stg_fracadd_frac2, :si]

  behavior do
    reset <= (~add_ctl_rst_l)
    a1stg_denorm_sng_in1 <= (a1stg_in1_exp_eq_0 & a1stg_sngopa[0])
    a1stg_denorm_dbl_in1 <= (a1stg_in1_exp_eq_0 & a1stg_dblopa[0])
    a1stg_denorm_sng_in2 <= (a1stg_in2_exp_eq_0 & a1stg_sngopa[0])
    a1stg_denorm_dbl_in2 <= (a1stg_in2_exp_eq_0 & a1stg_dblopa[0])
    a1stg_norm_sng_in1 <= ((~a1stg_in1_exp_eq_0) & a1stg_sngopa[0])
    a1stg_norm_dbl_in1 <= ((~a1stg_in1_exp_eq_0) & a1stg_dblopa[0])
    a1stg_norm_sng_in2 <= ((~a1stg_in2_exp_eq_0) & a1stg_sngopa[0])
    a1stg_norm_dbl_in2 <= ((~a1stg_in2_exp_eq_0) & a1stg_dblopa[0])
    a1stg_snan_sng_in1 <= ((((~a1stg_in1_exp_neq_ffs) & (~a1stg_in1_54)) & a1stg_in1_53_32_neq_0) & a1stg_sngopa[1])
    a1stg_snan_dbl_in1 <= ((((~a1stg_in1_exp_neq_ffs) & (~a1stg_in1_51)) & a1stg_in1_50_0_neq_0) & a1stg_dblopa[1])
    a1stg_snan_sng_in2 <= ((((~a1stg_in2_exp_neq_ffs) & (~a1stg_in2_54)) & a1stg_in2_53_32_neq_0) & a1stg_sngopa[1])
    a1stg_snan_dbl_in2 <= ((((~a1stg_in2_exp_neq_ffs) & (~a1stg_in2_51)) & a1stg_in2_50_0_neq_0) & a1stg_dblopa[1])
    a1stg_qnan_sng_in1 <= (((~a1stg_in1_exp_neq_ffs) & a1stg_in1_54) & a1stg_sngopa[1])
    a1stg_qnan_dbl_in1 <= (((~a1stg_in1_exp_neq_ffs) & a1stg_in1_51) & a1stg_dblopa[1])
    a1stg_qnan_sng_in2 <= (((~a1stg_in2_exp_neq_ffs) & a1stg_in2_54) & a1stg_sngopa[1])
    a1stg_qnan_dbl_in2 <= (((~a1stg_in2_exp_neq_ffs) & a1stg_in2_51) & a1stg_dblopa[1])
    a1stg_snan_in1 <= (a1stg_snan_sng_in1 | a1stg_snan_dbl_in1)
    a1stg_snan_in2 <= (a1stg_snan_sng_in2 | a1stg_snan_dbl_in2)
    a1stg_qnan_in1 <= (a1stg_qnan_sng_in1 | a1stg_qnan_dbl_in1)
    a1stg_qnan_in2 <= (a1stg_qnan_sng_in2 | a1stg_qnan_dbl_in2)
    a1stg_nan_sng_in1 <= (((~a1stg_in1_exp_neq_ffs) & (a1stg_in1_54 | a1stg_in1_53_32_neq_0)) & a1stg_sngopa[2])
    a1stg_nan_dbl_in1 <= (((~a1stg_in1_exp_neq_ffs) & (a1stg_in1_51 | a1stg_in1_50_0_neq_0)) & a1stg_dblopa[2])
    a1stg_nan_sng_in2 <= (((~a1stg_in2_exp_neq_ffs) & (a1stg_in2_54 | a1stg_in2_53_32_neq_0)) & a1stg_sngopa[2])
    a1stg_nan_dbl_in2 <= (((~a1stg_in2_exp_neq_ffs) & (a1stg_in2_51 | a1stg_in2_50_0_neq_0)) & a1stg_dblopa[2])
    a1stg_nan_in1 <= (a1stg_nan_sng_in1 | a1stg_nan_dbl_in1)
    a1stg_nan_in2 <= (a1stg_nan_sng_in2 | a1stg_nan_dbl_in2)
    a1stg_nan_in <= (a1stg_nan_in1 | a1stg_nan_in2)
    a1stg_2nan_in <= (a1stg_nan_in1 & a1stg_nan_in2)
    a1stg_inf_sng_in1 <= ((((~a1stg_in1_exp_neq_ffs) & (~a1stg_in1_54)) & (~a1stg_in1_53_32_neq_0)) & a1stg_sngopa[2])
    a1stg_inf_dbl_in1 <= ((((~a1stg_in1_exp_neq_ffs) & (~a1stg_in1_51)) & (~a1stg_in1_50_0_neq_0)) & a1stg_dblopa[2])
    a1stg_inf_sng_in2 <= ((((~a1stg_in2_exp_neq_ffs) & (~a1stg_in2_54)) & (~a1stg_in2_53_32_neq_0)) & a1stg_sngopa[2])
    a1stg_inf_dbl_in2 <= ((((~a1stg_in2_exp_neq_ffs) & (~a1stg_in2_51)) & (~a1stg_in2_50_0_neq_0)) & a1stg_dblopa[2])
    a1stg_inf_in1 <= (a1stg_inf_sng_in1 | a1stg_inf_dbl_in1)
    a1stg_inf_in2 <= (a1stg_inf_sng_in2 | a1stg_inf_dbl_in2)
    a1stg_2inf_in <= (a1stg_inf_in1 & a1stg_inf_in2)
    a1stg_infnan_sng_in1 <= ((~a1stg_in1_exp_neq_ffs) & a1stg_sngopa[3])
    a1stg_infnan_dbl_in1 <= ((~a1stg_in1_exp_neq_ffs) & a1stg_dblopa[3])
    a1stg_infnan_sng_in2 <= ((~a1stg_in2_exp_neq_ffs) & a1stg_sngopa[3])
    a1stg_infnan_dbl_in2 <= ((~a1stg_in2_exp_neq_ffs) & a1stg_dblopa[3])
    a1stg_infnan_in1 <= (a1stg_infnan_sng_in1 | a1stg_infnan_dbl_in1)
    a1stg_infnan_in2 <= (a1stg_infnan_sng_in2 | a1stg_infnan_dbl_in2)
    a1stg_infnan_in <= (a1stg_infnan_in1 | a1stg_infnan_in2)
    _a1stg_2zero_in_1 = ((a1stg_in1_exp_eq_0 & ((~a1stg_in1_54) | a1stg_dblopa[3])) & ((~a1stg_in1_53_32_neq_0) | a1stg_dblopa[3]))
    _a1stg_2zero_in_2 = ((((_a1stg_2zero_in_1 & (~a1stg_in1_51)) & (~a1stg_in1_50_0_neq_0)) & a1stg_in2_exp_eq_0) & ((~a1stg_in2_54) | a1stg_dblopa[3]))
    a1stg_2zero_in <= (((_a1stg_2zero_in_2 & ((~a1stg_in2_53_32_neq_0) | a1stg_dblopa[3])) & (~a1stg_in2_51)) & (~a1stg_in2_50_0_neq_0))
    a1stg_step <= ((~fixtosd_hold) & (~a6stg_hold))
    a1stg_stepa <= a1stg_step
    a1stg_op_in <= (inq_add.replicate(8) & inq_op)
    _a1stg_fadd_3 = (((a1stg_op == lit(65, width: 8)) | (a1stg_op == lit(66, width: 8))) | (a1stg_op == lit(69, width: 8)))
    _a1stg_fadd_4 = (((_a1stg_fadd_3 | (a1stg_op == lit(70, width: 8))) | (a1stg_op == lit(85, width: 8))) | (a1stg_op == lit(86, width: 8)))
    _a1stg_fadd_5 = (((_a1stg_fadd_4 | (a1stg_op == lit(81, width: 8))) | (a1stg_op == lit(82, width: 8))) | (a1stg_op == lit(196, width: 8)))
    _a1stg_fadd_6 = (((_a1stg_fadd_5 | (a1stg_op == lit(200, width: 8))) | (a1stg_op == lit(132, width: 8))) | (a1stg_op == lit(136, width: 8)))
    _a1stg_fadd_7 = (((_a1stg_fadd_6 | (a1stg_op == lit(209, width: 8))) | (a1stg_op == lit(129, width: 8))) | (a1stg_op == lit(210, width: 8)))
    a1stg_fadd <= (((_a1stg_fadd_7 | (a1stg_op == lit(130, width: 8))) | (a1stg_op == lit(201, width: 8))) | (a1stg_op == lit(198, width: 8)))
    _a1stg_dbl_dst_8 = (((a1stg_op == lit(66, width: 8)) | (a1stg_op == lit(70, width: 8))) | (a1stg_op == lit(200, width: 8)))
    a1stg_dbl_dst <= ((_a1stg_dbl_dst_8 | (a1stg_op == lit(136, width: 8))) | (a1stg_op == lit(201, width: 8)))
    _a1stg_sng_dst_9 = (((a1stg_op == lit(65, width: 8)) | (a1stg_op == lit(69, width: 8))) | (a1stg_op == lit(196, width: 8)))
    a1stg_sng_dst <= ((_a1stg_sng_dst_9 | (a1stg_op == lit(132, width: 8))) | (a1stg_op == lit(198, width: 8)))
    a1stg_long_dst <= ((a1stg_op == lit(129, width: 8)) | (a1stg_op == lit(130, width: 8)))
    a1stg_int_dst <= ((a1stg_op == lit(209, width: 8)) | (a1stg_op == lit(210, width: 8)))
    a1stg_intlngop <= (~(a1stg_sngopa[3] | a1stg_dblop))
    a1stg_faddsubop <= (_a1stg_fadd_3 | (a1stg_op == lit(70, width: 8)))
    a1stg_fsubop <= ((a1stg_op == lit(69, width: 8)) | (a1stg_op == lit(70, width: 8)))
    a1stg_fsdtox <= ((a1stg_op == lit(129, width: 8)) | (a1stg_op == lit(130, width: 8)))
    a1stg_fcmpesd <= ((a1stg_op == lit(85, width: 8)) | (a1stg_op == lit(86, width: 8)))
    a1stg_fcmpsd <= ((a1stg_op == lit(81, width: 8)) | (a1stg_op == lit(82, width: 8)))
    a1stg_faddsub_dtosop <= ((_a1stg_fadd_3 | (a1stg_op == lit(70, width: 8))) | (a1stg_op == lit(198, width: 8)))
    a1stg_fdtoix <= ((a1stg_op == lit(210, width: 8)) | (a1stg_op == lit(130, width: 8)))
    a1stg_fstoix <= ((a1stg_op == lit(209, width: 8)) | (a1stg_op == lit(129, width: 8)))
    _a1stg_fsdtoix_10 = (((a1stg_op == lit(209, width: 8)) | (a1stg_op == lit(129, width: 8))) | (a1stg_op == lit(210, width: 8)))
    a1stg_fsdtoix <= (_a1stg_fsdtoix_10 | (a1stg_op == lit(130, width: 8)))
    _a1stg_fixtosd_11 = (((a1stg_op == lit(196, width: 8)) | (a1stg_op == lit(200, width: 8))) | (a1stg_op == lit(132, width: 8)))
    a1stg_fixtosd <= (_a1stg_fixtosd_11 | (a1stg_op == lit(136, width: 8)))
    a1stg_fstod <= (a1stg_op == lit(201, width: 8))
    a1stg_fstoi <= (a1stg_op == lit(209, width: 8))
    a1stg_fstox <= (a1stg_op == lit(129, width: 8))
    a1stg_fdtoi <= (a1stg_op == lit(210, width: 8))
    a1stg_fdtox <= (a1stg_op == lit(130, width: 8))
    a1stg_fsdtoix_fdtos <= ((_a1stg_fsdtoix_10 | (a1stg_op == lit(130, width: 8))) | (a1stg_op == lit(198, width: 8)))
    a1stg_fitos <= (a1stg_op == lit(196, width: 8))
    a1stg_fitod <= (a1stg_op == lit(200, width: 8))
    a1stg_fxtos <= (a1stg_op == lit(132, width: 8))
    _a1stg_fcmpop_12 = (((a1stg_op == lit(81, width: 8)) | (a1stg_op == lit(82, width: 8))) | (a1stg_op == lit(85, width: 8)))
    a1stg_fcmpop <= (_a1stg_fcmpop_12 | (a1stg_op == lit(86, width: 8)))
    _a1stg_f4cycop_13 = (((_a1stg_fadd_3 | (a1stg_op == lit(70, width: 8))) | (a1stg_op == lit(198, width: 8))) | (a1stg_op == lit(201, width: 8)))
    a1stg_f4cycop <= (_a1stg_f4cycop_13 | (a1stg_op == lit(200, width: 8)))
    a1stg_fixtos_fxtod <= (((a1stg_op == lit(196, width: 8)) | (a1stg_op == lit(132, width: 8))) | (a1stg_op == lit(136, width: 8)))
    a1stg_faddsubs_fdtos <= (((a1stg_op == lit(65, width: 8)) | (a1stg_op == lit(69, width: 8))) | (a1stg_op == lit(198, width: 8)))
    a1stg_faddsubs <= ((a1stg_op == lit(65, width: 8)) | (a1stg_op == lit(69, width: 8)))
    a1stg_faddsubd <= ((a1stg_op == lit(66, width: 8)) | (a1stg_op == lit(70, width: 8)))
    a1stg_fdtos <= (a1stg_op == lit(198, width: 8))
    a1stg_fistod <= ((a1stg_op == lit(200, width: 8)) | (a1stg_op == lit(201, width: 8)))
    a1stg_fixtos <= ((a1stg_op == lit(196, width: 8)) | (a1stg_op == lit(132, width: 8)))
    a1stg_fxtod <= (a1stg_op == lit(136, width: 8))
    a1stg_opdec_36 <= a1stg_dblop
    a1stg_opdec <= cat(
      a1stg_fadd, a1stg_dbl_dst, a1stg_sng_dst, a1stg_long_dst, a1stg_int_dst, a1stg_faddsubop,
      a1stg_fsubop
    )
    a1stg_opdec_24_21 <= cat(a1stg_faddsub_dtosop, a1stg_fdtoix, a1stg_fstoix, a1stg_fsdtoix)
    a1stg_opdec_19_11 <= cat(
      a1stg_fstod, a1stg_fstoi, a1stg_fstox, a1stg_fdtoi, a1stg_fdtox, a1stg_fsdtoix_fdtos,
      a1stg_fitos, a1stg_fitod, a1stg_fxtos
    )
    a1stg_opdec_9_0 <= cat(
      a1stg_fcmpop, a1stg_f4cycop, a1stg_fixtos_fxtod, a1stg_faddsubs_fdtos, a1stg_faddsubs,
      a1stg_faddsubd, a1stg_fdtos, a1stg_fistod, a1stg_fixtos, a1stg_fxtod
    )
    fixtosd_hold <= (a2stg_fixtos_fxtod & (~(((a1stg_op[7] & (~a1stg_op[1])) & (~a1stg_op[0])) & (a1stg_op[2] | (~a1stg_op[6])))))
    a2stg_opdec_in <= ((~fixtosd_hold).replicate(31) & cat(a1stg_opdec_36, a1stg_opdec, a1stg_opdec_24_21, a1stg_opdec_19_11, a1stg_opdec_9_0))
    a2stg_fadd <= a2stg_opdec[6]
    a2stg_long_dst <= a2stg_opdec[3]
    a2stg_faddsubop <= a2stg_opdec[1]
    a2stg_fsubop <= a2stg_opdec[0]
    a2stg_faddsub_dtosop <= a2stg_opdec_24_21[3]
    a2stg_fdtoix <= a2stg_opdec_24_21[2]
    a2stg_fstoix <= a2stg_opdec_24_21[1]
    a2stg_fsdtoix <= a2stg_opdec_24_21[0]
    a2stg_fstod <= a2stg_opdec_19_11[8]
    a2stg_fstoi <= a2stg_opdec_19_11[7]
    a2stg_fstox <= a2stg_opdec_19_11[6]
    a2stg_fdtoi <= a2stg_opdec_19_11[5]
    a2stg_fdtox <= a2stg_opdec_19_11[4]
    a2stg_fsdtoix_fdtos <= a2stg_opdec_19_11[3]
    a2stg_fitos <= a2stg_opdec_19_11[2]
    a2stg_fitod <= a2stg_opdec_19_11[1]
    a2stg_fxtos <= a2stg_opdec_19_11[0]
    a2stg_fcmpop <= a2stg_opdec_9_0[9]
    a2stg_fixtos_fxtod <= a2stg_opdec_9_0[7]
    a2stg_fdtos <= a2stg_opdec_9_0[3]
    a2stg_fxtod <= a2stg_opdec_9_0[0]
    a3stg_fadd <= a3stg_opdec[5]
    a3stg_int_dst <= a3stg_opdec[1]
    a3stg_faddsubop <= a3stg_opdec[0]
    a3stg_fsdtoix <= a3stg_opdec_21
    a3stg_f4cycop <= a3stg_opdec_9_0[8]
    a3stg_fixtos_fxtod <= a3stg_opdec_9_0[7]
    a3stg_fdtos <= a3stg_opdec_9_0[3]
    a4stg_rnd_mode_in <= ((a3stg_f4cycop.replicate(2) & a3stg_rnd_mode) | ((~a3stg_f4cycop).replicate(2) & a4stg_rnd_mode2))
    a4stg_id_in <= cat(
      (a3stg_id[4..2] == lit(7, width: 3)), (a3stg_id[4..2] == lit(6, width: 3)),
      (a3stg_id[4..2] == lit(5, width: 3)), (a3stg_id[4..2] == lit(4, width: 3)),
      (a3stg_id[4..2] == lit(3, width: 3)), (a3stg_id[4..2] == lit(2, width: 3)),
      (a3stg_id[4..2] == lit(1, width: 3)), (a3stg_id[4..2] == lit(0, width: 3)), a3stg_id[1..0]
    )
    a4stg_dblop <= a4stg_opdec_36
    a4stg_fadd <= a4stg_opdec[5]
    a4stg_faddsubop <= a4stg_opdec[0]
    a4stg_faddsub_dtosop <= a4stg_opdec_24
    a4stg_fsdtoix <= a4stg_opdec_21
    a4stg_fcmpop <= a4stg_opdec_9
    a4stg_fixtos_fxtod <= a4stg_opdec_7_0[7]
    a4stg_faddsubs_fdtos <= a4stg_opdec_7_0[6]
    a4stg_faddsubs <= a4stg_opdec_7_0[5]
    a4stg_faddsubd <= a4stg_opdec_7_0[4]
    a4stg_fdtos <= a4stg_opdec_7_0[3]
    a4stg_fistod <= a4stg_opdec_7_0[2]
    a5stg_fadd <= a5stg_opdec[4]
    a5stg_fixtos_fxtod <= a5stg_opdec_7
    a5stg_fixtos <= a5stg_opdec_1
    a5stg_fxtod <= a5stg_opdec_0
    a6stg_opdec_in <= ((a5stg_fixtos_fxtod.replicate(5) & a5stg_opdec) | (((~a4stg_fixtos_fxtod) & (~a5stg_fixtos_fxtod)).replicate(5) & a4stg_opdec[5..1]))
    a6stg_opdec_in_9 <= ((a5stg_fixtos_fxtod & a5stg_opdec_9) | (((~a4stg_fixtos_fxtod) & (~a5stg_fixtos_fxtod)) & a4stg_opdec_9))
    _a6stg_fadd_in_14 = ((((a5stg_fixtos_fxtod & a6stg_step) & (~reset)) & a5stg_fadd) | (((((~a4stg_fixtos_fxtod) & (~a5stg_fixtos_fxtod)) & a6stg_step) & (~reset)) & a4stg_fadd))
    a6stg_fadd_in <= (_a6stg_fadd_in_14 | (((~a6stg_step) & (~reset)) & a6stg_fadd))
    _add_id_out_in_15 = ((((~a5stg_fixtos_fxtod) & a6stg_step).replicate(10) & a4stg_id) | ((a5stg_fixtos_fxtod & a6stg_step).replicate(10) & a5stg_id))
    add_id_out_in <= (_add_id_out_in_15 | ((~a6stg_step).replicate(10) & add_id_out))
    add_fcc_out_in <= (a4stg_fcmpop.replicate(2) & a4stg_fcc)
    a6stg_fadd <= a6stg_opdec[4]
    a6stg_dbl_dst <= a6stg_opdec[3]
    a6stg_sng_dst <= a6stg_opdec[2]
    a6stg_long_dst <= a6stg_opdec[1]
    a6stg_int_dst <= a6stg_opdec[0]
    a6stg_fcmpop <= a6stg_opdec_9
    a6stg_hold <= (a6stg_fadd & (~add_dest_rdy))
    a6stg_step <= (~a6stg_hold)
    add_pipe_active_in <= (((((a1stg_fadd | a2stg_fadd) | a3stg_fadd) | a4stg_fadd) | a5stg_fadd) | a6stg_fadd)
    a1stg_sub <= (((a1stg_fsubop ^ (a1stg_in1_63 ^ a1stg_in2_63)) & (~a1stg_fdtos)) & (~(a1stg_faddsubop & a1stg_nan_in)))
    a2stg_in2_eq_in1 <= (a2stg_in2_eq_in1_exp & (~a2stg_in2_neq_in1_frac))
    a2stg_in2_gt_in1 <= (a2stg_in2_gt_in1_exp | ((a2stg_in2_eq_in1_exp & a2stg_in2_neq_in1_frac) & a2stg_in2_gt_in1_frac))
    a3stg_sub_in <= ((a2stg_sub & (~a2stg_nan_in)) & (~(a2stg_fsdtoix & (~a2stg_expadd[11]))))
    _a2stg_faddsub_sign_16 = (((a2stg_sign1 & (~a2stg_nan_in)) & (a2stg_sign2 ^ a2stg_fsubop)) & (~(a2stg_2inf_in & a2stg_sub)))
    _a2stg_faddsub_sign_17 = ((((a2stg_sign1 & (~a2stg_nan_in)) & (~a2stg_in2_eq_in1)) & (~a2stg_in2_gt_in1)) & (~(a2stg_2inf_in & a2stg_sub)))
    _a2stg_faddsub_sign_18 = (((((~a2stg_in2_eq_in1) & a2stg_in2_gt_in1) & (~a2stg_nan_in)) & (a2stg_sign2 ^ a2stg_fsubop)) & (~(a2stg_2inf_in & a2stg_sub)))
    _a2stg_faddsub_sign_19 = (((_a2stg_faddsub_sign_16 | _a2stg_faddsub_sign_17) | _a2stg_faddsub_sign_18) | (a2stg_sign2 & (a2stg_snan_in2 | (a2stg_qnan_in2 & (~a2stg_snan_in1)))))
    _a2stg_faddsub_sign_20 = (_a2stg_faddsub_sign_19 | (a2stg_sign1 & ((a2stg_snan_in1 & (~a2stg_snan_in2)) | (a2stg_qnan_in1 & (~a2stg_nan_in2)))))
    _a2stg_faddsub_sign_21 = (((a2stg_rnd_mode == lit(3, width: 2)) & a2stg_in2_eq_in1) & (a2stg_sign1 ^ (a2stg_sign2 ^ a2stg_fsubop)))
    a2stg_faddsub_sign <= (_a2stg_faddsub_sign_20 | ((_a2stg_faddsub_sign_21 & (~a2stg_nan_in)) & (~a2stg_2inf_in)))
    a3stg_sign_in <= ((a2stg_faddsubop & a2stg_faddsub_sign) | ((~a2stg_faddsubop) & a2stg_sign2))
    _a2stg_cc_1_22 = (((a2stg_sign2 & (~a2stg_2zero_in)) & a2stg_sub) | (((~a2stg_in2_eq_in1) & (~a2stg_sub)) & (a2stg_in2_gt_in1 ^ (~a2stg_sign2))))
    a2stg_cc_1 <= ((_a2stg_cc_1_22 | a2stg_nan_in) & a2stg_fcmpop)
    _a2stg_cc_0_23 = ((((~a2stg_sign2) & (~a2stg_2zero_in)) & a2stg_sub) | (((~a2stg_in2_eq_in1) & (~a2stg_sub)) & (a2stg_in2_gt_in1 ^ a2stg_sign2)))
    a2stg_cc_0 <= ((_a2stg_cc_0_23 | a2stg_nan_in) & a2stg_fcmpop)
    a2stg_cc <= cat(a2stg_cc_1, a2stg_cc_0)
    a4stg_sign_in <= ((a3stg_f4cycop & a3stg_sign) | ((~a3stg_f4cycop) & a4stg_sign2))
    add_cc_out_in <= (a4stg_fcmpop.replicate(2) & a4stg_cc)
    _a1stg_nv_24 = ((a1stg_faddsubop & (((a1stg_2inf_in & a1stg_sub) | a1stg_snan_in1) | a1stg_snan_in2)) | (a1stg_fstod & a1stg_snan_in2))
    a1stg_nv <= (((_a1stg_nv_24 | (a1stg_fdtos & a1stg_snan_in2)) | (a1stg_fcmpesd & a1stg_nan_in)) | (a1stg_fcmpsd & (a1stg_snan_in1 | a1stg_snan_in2)))
    a1stg_of_mask <= (~(a1stg_faddsub_dtosop & a1stg_infnan_in))
    _a3stg_nv_in_25 = ((((~a2stg_sign2) | reduce_or(a2stg_expadd[10..0])) | a2stg_frac2hi_neq_0) | (a2stg_long_dst & a2stg_frac2lo_neq_0))
    a3stg_nv_in <= ((((~a2stg_expadd[11]) & a2stg_fsdtoix) & _a3stg_nv_in_25) | a2stg_nv)
    a2stg_nx_tmp1 <= ((a2stg_fdtoix & reduce_or(a2stg_exp[11..10])) | (a2stg_fstoix & reduce_or(a2stg_exp[11..7])))
    _a2stg_nx_tmp2_26 = ((a2stg_fdtoix & (~reduce_or(a2stg_exp[11..10]))) | (a2stg_fstoix & (~reduce_or(a2stg_exp[11..7]))))
    a2stg_nx_tmp2 <= (_a2stg_nx_tmp2_26 & (((reduce_or(a2stg_exp[10..1]) | a2stg_frac2hi_neq_0) | a2stg_frac2lo_neq_0) | a2stg_frac2_63))
    _a2stg_nx_tmp3_27 = ((((a2stg_exp == lit(0x41f, width: 12)) & a2stg_sign2) & (~a2stg_frac2hi_neq_0)) & a2stg_frac2lo_neq_0)
    a2stg_nx_tmp3 <= (_a2stg_nx_tmp3_27 & a2stg_fdtoi)
    _a3stg_nx_28 = (a3stg_a2_expadd_11 & ((a3stg_nx_tmp1 & ((a3stg_fsdtoi_nx & a3stg_int_dst) | a3stg_fsdtoix_nx)) | a3stg_nx_tmp2))
    a3stg_nx <= (_a3stg_nx_28 | a3stg_nx_tmp3)
    a4stg_nv_in <= (((a3stg_fadd & (~a3stg_fixtos_fxtod)) & a3stg_nv) | ((~(a3stg_fadd & (~a3stg_fixtos_fxtod))) & a4stg_nv2))
    a4stg_of_mask_in <= (((a3stg_fadd & (~a3stg_fixtos_fxtod)) & a3stg_of_mask) | ((~(a3stg_fadd & (~a3stg_fixtos_fxtod))) & a4stg_of_mask2))
    a4stg_nx_in <= (((a3stg_fadd & (~a3stg_fixtos_fxtod)) & a3stg_nx) | ((~(a3stg_fadd & (~a3stg_fixtos_fxtod))) & a4stg_nx2))
    _a4stg_in_of_29 = (((reduce_or(a4stg_exp[11..8]) | reduce_and(a4stg_exp[7..0])) & a4stg_faddsubs_fdtos) & a4stg_of_mask)
    a4stg_in_of <= ((((a4stg_exp[11] | reduce_and(a4stg_exp[10..0])) & a4stg_faddsubd) & a4stg_of_mask) | _a4stg_in_of_29)
    _add_of_out_tmp1_in_30 = ((((reduce_and(a4stg_exp[10..1]) & a4stg_rndup) & a4stg_round) & a4stg_faddsubd) & a4stg_of_mask)
    _add_of_out_tmp1_in_31 = (((reduce_and(a4stg_exp[7..1]) & a4stg_rndup) & (a4stg_round | a4stg_fdtos)) & a4stg_faddsubs_fdtos)
    add_of_out_tmp1_in <= (_add_of_out_tmp1_in_30 | (_add_of_out_tmp1_in_31 & a4stg_of_mask))
    add_of_out <= (add_of_out_tmp2 | (add_of_out_tmp1 & add_of_out_cout))
    _a4stg_uf_32 = ((((~reduce_or(a4stg_exp[10..0])) & a4stg_frac_neq_0) & (a4stg_round | a4stg_fdtos)) & a4stg_faddsub_dtosop)
    _a4stg_uf_33 = (((a4stg_faddsubop & (~(a4stg_round | a4stg_fdtos))) & (~a4stg_denorm_inv)) & a4stg_shl_data_neq_0)
    a4stg_uf <= (_a4stg_uf_32 | _a4stg_uf_33)
    _add_nx_out_in_34 = (((a4stg_of_mask & a4stg_frac_dbl_nx) & (a4stg_faddsubd | a5stg_fxtod)) & ((~a4stg_faddsubd) | a4stg_round))
    _add_nx_out_in_35 = (((a4stg_of_mask & a4stg_frac_sng_nx) & (a4stg_faddsubs_fdtos | a5stg_fixtos)) & ((~a4stg_faddsubs) | a4stg_round))
    add_nx_out_in <= ((_add_nx_out_in_34 | _add_nx_out_in_35) | a4stg_nx)
    add_exc_out <= cat(add_nv_out, add_of_out, add_uf_out, lit(0, width: 1), (add_nx_out | add_of_out))
    a2stg_frac1_in_frac1 <= (a1stg_snan_in2 | (a1stg_qnan_in2 & (~a1stg_snan_in1)))
    a2stg_frac1_in_frac2 <= (a1stg_faddsubop & (((~a1stg_2nan_in) | a1stg_snan_in2) | (a1stg_qnan_in2 & (~a1stg_snan_in1))))
    a1stg_2nan_in_inv <= (~a1stg_2nan_in)
    a1stg_faddsubop_inv <= (~a1stg_faddsubop)
    a2stg_frac1_in_qnan <= ((a1stg_nan_in | (a1stg_2inf_in & a1stg_sub)) & a1stg_faddsubop)
    a2stg_frac1_in_nv <= ((a1stg_2inf_in & a1stg_sub) & a1stg_faddsubop)
    a2stg_frac1_in_nv_dbl <= ((a1stg_2inf_in & a1stg_sub) & a1stg_faddsubd)
    a2stg_frac2_in_frac1 <= (a1stg_faddsubop & (~a1stg_infnan_in))
    a2stg_frac2_in_qnan <= (a1stg_snan_in2 & (~a1stg_faddsubop))
    a1stg_exp_diff_add1 <= (a1stg_faddsub_dtosop & (~a1stg_expadd1[11]))
    a1stg_exp_diff_add2 <= (a1stg_faddsubop & a1stg_expadd1[11])
    a1stg_exp_diff_5 <= ((~a1stg_expadd2[5]) & a1stg_fsdtox)
    _a1stg_exp_diff_36 = ((a1stg_exp_diff_add1.replicate(11) & a1stg_expadd1[10..0]) | (a1stg_exp_diff_add2.replicate(11) & (~a1stg_expadd4_inv)))
    a1stg_exp_diff <= (_a1stg_exp_diff_36 | (a1stg_fsdtoix.replicate(11) & cat(lit(0, width: 5), a1stg_exp_diff_5, (~a1stg_expadd2[4..0]))))
    a1stg_clamp63 <= (a1stg_exp_diff[5..0] | reduce_or(a1stg_exp_diff[10..6]).replicate(6))
    a2stg_shr_cnt_in <= a1stg_clamp63
    a2stg_shr_cnt_5_inv_in <= (~a1stg_clamp63[5])
    a2stg_shr_frac2_shr_int <= (a2stg_faddsub_dtosop & a6stg_step)
    a2stg_shr_frac2_shr_dbl <= (((a2stg_fdtox & reduce_or(a2stg_exp[11..10])) | (a2stg_fstox & reduce_or(a2stg_exp[11..7]))) & a6stg_step)
    a2stg_shr_frac2_shr_sng <= (((a2stg_fdtoi & reduce_or(a2stg_exp[11..10])) | (a2stg_fstoi & reduce_or(a2stg_exp[11..7]))) & a6stg_step)
    a2stg_shr_frac2_max <= (a2stg_fsdtoix & a6stg_step)
    a2stg_sub_step <= (a2stg_sub & a6stg_step)
    _a1stg_faddsub_clamp63_0_37 = ((a1stg_expadd1[11].replicate(6) & (~cat(a1stg_expadd4_inv[10..6], a1stg_expadd4_inv[0]))) | ((~a1stg_expadd1[11]).replicate(6) & cat(a1stg_expadd1[10..6], a1stg_expadd1[0])))
    a1stg_faddsub_clamp63_0 <= reduce_or(_a1stg_faddsub_clamp63_0_37)
    a2stg_fracadd_frac2_inv_in <= ((a1stg_fixtosd & a1stg_in2_63) | ((a1stg_faddsubop & a1stg_sub) & (~a1stg_faddsub_clamp63_0)))
    a2stg_fracadd_frac2_inv_shr1_in <= ((a1stg_faddsubop & a1stg_sub) & a1stg_faddsub_clamp63_0)
    a2stg_fracadd_frac2_in <= (((a1stg_fixtosd & (~a1stg_in2_63)) | a1stg_fstod) | (a1stg_faddsubop & (~a1stg_sub)))
    a2stg_fracadd_cin_in <= ((a1stg_fixtosd & a1stg_in2_63) | (a1stg_faddsubop & a1stg_sub))
    a3stg_exp_7ff <= (a2stg_fstod & reduce_and(a2stg_exp[7..0]))
    a3stg_exp_ff <= (a2stg_fdtos & reduce_and(a2stg_exp[10..0]))
    a3stg_exp_add <= ((a2stg_fstod & (~reduce_and(a2stg_exp[7..0]))) | (a2stg_fdtos & (~reduce_and(a2stg_exp[10..0]))))
    a2stg_expdec_neq_0 <= (a2stg_faddsubop & (a2stg_exp[10..0] < lit(54, width: 11)))
    a3stg_exp10_0_eq0 <= (a3stg_exp == lit(0, width: 11))
    a3stg_exp10_1_eq0 <= (a3stg_exp[10..1] == lit(0, width: 10))
    a3stg_fdtos_inv <= (~a3stg_fdtos)
    a4stg_fixtos_fxtod_inv <= (~a4stg_fixtos_fxtod)
    a4stg_rnd_frac_add_inv <= (~(a3stg_fsdtoix | (a3stg_faddsubop & a3stg_exp10_0_eq0)))
    _a4stg_shl_cnt_in_38 = cat(
      (a3stg_exp[5..4] == lit(3, width: 2)), (a3stg_exp[5..4] == lit(2, width: 2)),
      (a3stg_exp[5..4] == lit(1, width: 2)), (a3stg_exp[5..4] == lit(0, width: 2)), a3stg_exp[5..0]
    )
    _a4stg_shl_cnt_in_39 = cat(
      (a3stg_lead0[5..4] == lit(3, width: 2)), (a3stg_lead0[5..4] == lit(2, width: 2)),
      (a3stg_lead0[5..4] == lit(1, width: 2)), (a3stg_lead0[5..4] == lit(0, width: 2)), a3stg_lead0
    )
    a4stg_shl_cnt_in <= ((a3stg_denorm.replicate(10) & _a4stg_shl_cnt_in_38) | (a3stg_denorm_inv.replicate(10) & _a4stg_shl_cnt_in_39))
    a4stg_rnd_sng <= (a5stg_fixtos | a4stg_faddsubs_fdtos)
    a4stg_rnd_dbl <= (a5stg_fxtod | a4stg_faddsubd)
    _a4stg_rndup_sng_40 = ((((a4stg_rnd_mode == lit(2, width: 2)) & (~a4stg_sign)) & a4stg_frac_sng_nx) | (((a4stg_rnd_mode == lit(3, width: 2)) & a4stg_sign) & a4stg_frac_sng_nx))
    _a4stg_rndup_sng_41 = (((a4stg_rnd_mode == lit(0, width: 2)) & a4stg_rnd_frac_39) & (a4stg_frac_38_0_nx | a4stg_rnd_frac_40))
    a4stg_rndup_sng <= (_a4stg_rndup_sng_40 | _a4stg_rndup_sng_41)
    _a4stg_rndup_dbl_42 = ((((a4stg_rnd_mode == lit(2, width: 2)) & (~a4stg_sign)) & a4stg_frac_dbl_nx) | (((a4stg_rnd_mode == lit(3, width: 2)) & a4stg_sign) & a4stg_frac_dbl_nx))
    _a4stg_rndup_dbl_43 = (((a4stg_rnd_mode == lit(0, width: 2)) & a4stg_rnd_frac_10) & (a4stg_frac_9_0_nx | a4stg_rnd_frac_11))
    a4stg_rndup_dbl <= (_a4stg_rndup_dbl_42 | _a4stg_rndup_dbl_43)
    a4stg_rndup <= (((a4stg_faddsubd & a4stg_rndup_dbl) | (a4stg_faddsubs & a4stg_rndup_sng)) | ((a4stg_fdtos & a4stg_rndup_sng) & a4stg_of_mask))
    a5stg_rndup <= ((a5stg_fxtod & a4stg_rndup_dbl) | (a5stg_fixtos & a4stg_rndup_sng))
    _add_frac_out_rndadd_44 = ((((a4stg_faddsubop & a4stg_round) & a4stg_rndup) & (~a4stg_in_of)) | ((a4stg_fdtos & a4stg_rndup) & (~a4stg_in_of)))
    add_frac_out_rndadd <= (_add_frac_out_rndadd_44 | (a5stg_fixtos_fxtod & a5stg_rndup))
    _add_frac_out_rnd_frac_45 = ((((a4stg_faddsubop & a4stg_round) & (~a4stg_rndup)) & (~a4stg_in_of)) | ((a4stg_fdtos & (~a4stg_rndup)) & (~a4stg_in_of)))
    add_frac_out_rnd_frac <= ((_add_frac_out_rnd_frac_45 | (a5stg_fixtos_fxtod & (~a5stg_rndup))) | a4stg_fsdtoix)
    add_frac_out_shl <= (((a4stg_faddsubop & (~a4stg_round)) & (~a4stg_in_of)) | a4stg_fistod)
    _a4stg_to_0_46 = (((a4stg_rnd_mode == lit(0, width: 2)) | ((a4stg_rnd_mode == lit(2, width: 2)) & (~a4stg_sign))) | ((a4stg_rnd_mode == lit(3, width: 2)) & a4stg_sign))
    a4stg_to_0 <= (~_a4stg_to_0_46)
    add_exp_out_expinc <= (_add_frac_out_rndadd_44 | (a5stg_fixtos_fxtod & a5stg_rndup))
    add_exp_out_exp <= ((((a4stg_faddsubop & a4stg_round) & (~a4stg_in_of)) | (a4stg_fdtos & (~a4stg_in_of))) | a5stg_fixtos_fxtod)
    add_exp_out_exp1 <= (_add_frac_out_rnd_frac_45 | (a5stg_fixtos_fxtod & (~a5stg_rndup)))
    add_exp_out_expadd <= (((a4stg_faddsubop & (~a4stg_round)) & (~a4stg_in_of)) | a4stg_fistod)
    a4stg_to_0_inv <= (~a4stg_to_0)
    dffrl_add_ctl_si <= lit(0, width: 1)
    i_a1stg_in1_51_si <= lit(0, width: 1)
    i_a1stg_in1_54_si <= lit(0, width: 1)
    i_a1stg_in1_63_si <= lit(0, width: 1)
    i_a1stg_in1_50_0_neq_0_si <= lit(0, width: 1)
    i_a1stg_in1_53_32_neq_0_si <= lit(0, width: 1)
    i_a1stg_in1_exp_eq_0_si <= lit(0, width: 1)
    i_a1stg_in1_exp_neq_ffs_si <= lit(0, width: 1)
    i_a1stg_in2_51_si <= lit(0, width: 1)
    i_a1stg_in2_54_si <= lit(0, width: 1)
    i_a1stg_in2_63_si <= lit(0, width: 1)
    i_a1stg_in2_50_0_neq_0_si <= lit(0, width: 1)
    i_a1stg_in2_53_32_neq_0_si <= lit(0, width: 1)
    i_a1stg_in2_exp_eq_0_si <= lit(0, width: 1)
    i_a1stg_in2_exp_neq_ffs_si <= lit(0, width: 1)
    a1stg_op <= i_a1stg_op_q
    i_a1stg_op_si <= lit(0, width: 8)
    i_a1stg_sngop_din <= inq_op[0]
    i_a1stg_sngop_si <= lit(0, width: 1)
    i_a1stg_sngopa_din <= inq_op[0].replicate(4)
    a1stg_sngopa <= i_a1stg_sngopa_q
    i_a1stg_sngopa_si <= lit(0, width: 4)
    i_a1stg_dblop_din <= inq_op[1]
    i_a1stg_dblop_si <= lit(0, width: 1)
    i_a1stg_dblopa_din <= inq_op[1].replicate(4)
    a1stg_dblopa <= i_a1stg_dblopa_q
    i_a1stg_dblopa_si <= lit(0, width: 4)
    a1stg_rnd_mode <= i_a1stg_rnd_mode_q
    i_a1stg_rnd_mode_si <= lit(0, width: 2)
    a1stg_id <= i_a1stg_id_q
    i_a1stg_id_si <= lit(0, width: 5)
    a1stg_fcc <= i_a1stg_fcc_q
    i_a1stg_fcc_si <= lit(0, width: 2)
    a2stg_opdec_9_0 <= i_a2stg_opdec_q[9..0]
    a2stg_opdec_19_11 <= i_a2stg_opdec_q[18..10]
    a2stg_opdec_24_21 <= i_a2stg_opdec_q[22..19]
    a2stg_opdec <= i_a2stg_opdec_q[29..23]
    a2stg_opdec_36 <= i_a2stg_opdec_q[30]
    i_a2stg_opdec_si <= lit(0, width: 31)
    a2stg_rnd_mode <= i_a2stg_rnd_mode_q
    i_a2stg_rnd_mode_si <= lit(0, width: 2)
    a2stg_id <= i_a2stg_id_q
    i_a2stg_id_si <= lit(0, width: 5)
    a2stg_fcc <= i_a2stg_fcc_q
    i_a2stg_fcc_si <= lit(0, width: 2)
    i_a3stg_opdec_din <= cat(
      a2stg_opdec_36, a2stg_opdec[6..1], a2stg_opdec_24_21[3], a2stg_opdec_24_21[0], a2stg_opdec_9_0
    )
    a3stg_opdec_9_0 <= i_a3stg_opdec_q[9..0]
    a3stg_opdec_21 <= i_a3stg_opdec_q[10]
    a3stg_opdec_24 <= i_a3stg_opdec_q[11]
    a3stg_opdec <= i_a3stg_opdec_q[17..12]
    a3stg_opdec_36 <= i_a3stg_opdec_q[18]
    i_a3stg_opdec_si <= lit(0, width: 19)
    i_a3stg_faddsubopa_din <= a2stg_faddsubop.replicate(2)
    a3stg_faddsubopa <= i_a3stg_faddsubopa_q
    i_a3stg_faddsubopa_si <= lit(0, width: 2)
    a3stg_rnd_mode <= i_a3stg_rnd_mode_q
    i_a3stg_rnd_mode_si <= lit(0, width: 2)
    a3stg_id <= i_a3stg_id_q
    i_a3stg_id_si <= lit(0, width: 5)
    a3stg_fcc <= i_a3stg_fcc_q
    i_a3stg_fcc_si <= lit(0, width: 2)
    i_a4stg_opdec_din <= cat(
      a3stg_opdec_36, a3stg_opdec, a3stg_opdec_24, a3stg_opdec_21, a3stg_opdec_9_0[9],
      a3stg_opdec_9_0[7..0]
    )
    a4stg_opdec_7_0 <= i_a4stg_opdec_q[7..0]
    a4stg_opdec_9 <= i_a4stg_opdec_q[8]
    a4stg_opdec_21 <= i_a4stg_opdec_q[9]
    a4stg_opdec_24 <= i_a4stg_opdec_q[10]
    a4stg_opdec <= i_a4stg_opdec_q[16..11]
    a4stg_opdec_36 <= i_a4stg_opdec_q[17]
    i_a4stg_opdec_si <= lit(0, width: 18)
    a4stg_rnd_mode <= i_a4stg_rnd_mode_q
    i_a4stg_rnd_mode_si <= lit(0, width: 2)
    a4stg_rnd_mode2 <= i_a4stg_rnd_mode2_q
    i_a4stg_rnd_mode2_si <= lit(0, width: 2)
    a4stg_id <= i_a4stg_id_q
    i_a4stg_id_si <= lit(0, width: 10)
    a4stg_fcc <= i_a4stg_fcc_q
    i_a4stg_fcc_si <= lit(0, width: 2)
    i_a5stg_opdec_din <= cat(
      a4stg_opdec[5..1], a4stg_opdec_9, a4stg_opdec_7_0[7], a4stg_opdec_7_0[1], a4stg_opdec_7_0[0]
    )
    a5stg_opdec_0 <= i_a5stg_opdec_q[0]
    a5stg_opdec_1 <= i_a5stg_opdec_q[1]
    a5stg_opdec_7 <= i_a5stg_opdec_q[2]
    a5stg_opdec_9 <= i_a5stg_opdec_q[3]
    a5stg_opdec <= i_a5stg_opdec_q[8..4]
    i_a5stg_opdec_si <= lit(0, width: 9)
    a5stg_id <= i_a5stg_id_q
    i_a5stg_id_si <= lit(0, width: 10)
    i_a6stg_opdec_din <= cat(a6stg_opdec_in, a6stg_opdec_in_9)
    a6stg_opdec_9 <= i_a6stg_opdec_q[0]
    a6stg_opdec <= i_a6stg_opdec_q[5..1]
    i_a6stg_opdec_si <= lit(0, width: 6)
    add_id_out <= i_add_id_out_q
    i_add_id_out_si <= lit(0, width: 10)
    add_fcc_out <= i_add_fcc_out_q
    i_add_fcc_out_si <= lit(0, width: 2)
    i_add_pipe_active_en <= lit(1, width: 1)
    i_add_pipe_active_si <= lit(0, width: 1)
    i_a2stg_sign1_si <= lit(0, width: 1)
    i_a2stg_sign2_si <= lit(0, width: 1)
    i_a2stg_sub_si <= lit(0, width: 1)
    i_a2stg_in2_neq_in1_frac_si <= lit(0, width: 1)
    i_a2stg_in2_gt_in1_frac_si <= lit(0, width: 1)
    i_a2stg_in2_eq_in1_exp_si <= lit(0, width: 1)
    i_a2stg_in2_gt_in1_exp_din <= a1stg_expadd1[11]
    i_a2stg_in2_gt_in1_exp_si <= lit(0, width: 1)
    i_a2stg_nan_in_si <= lit(0, width: 1)
    i_a2stg_nan_in2_si <= lit(0, width: 1)
    i_a2stg_snan_in2_si <= lit(0, width: 1)
    i_a2stg_qnan_in2_si <= lit(0, width: 1)
    i_a2stg_snan_in1_si <= lit(0, width: 1)
    i_a2stg_qnan_in1_si <= lit(0, width: 1)
    i_a2stg_2zero_in_si <= lit(0, width: 1)
    i_a2stg_2inf_in_si <= lit(0, width: 1)
    i_a3stg_sign_si <= lit(0, width: 1)
    a3stg_cc <= i_a3stg_cc_q
    i_a3stg_cc_si <= lit(0, width: 2)
    i_a4stg_sign_si <= lit(0, width: 1)
    i_a4stg_sign2_si <= lit(0, width: 1)
    a4stg_cc <= i_a4stg_cc_q
    i_a4stg_cc_si <= lit(0, width: 2)
    i_add_sign_out_si <= lit(0, width: 1)
    add_cc_out <= i_add_cc_out_q
    i_add_cc_out_si <= lit(0, width: 2)
    i_a2stg_nv_si <= lit(0, width: 1)
    i_a2stg_of_mask_si <= lit(0, width: 1)
    i_a3stg_nv_si <= lit(0, width: 1)
    i_a3stg_of_mask_si <= lit(0, width: 1)
    i_a3stg_a2_expadd_11_din <= a2stg_expadd[11]
    i_a3stg_a2_expadd_11_si <= lit(0, width: 1)
    i_a3stg_nx_tmp1_si <= lit(0, width: 1)
    i_a3stg_nx_tmp2_si <= lit(0, width: 1)
    i_a3stg_nx_tmp3_si <= lit(0, width: 1)
    i_a4stg_nv_si <= lit(0, width: 1)
    i_a4stg_nv2_si <= lit(0, width: 1)
    i_a4stg_of_mask_si <= lit(0, width: 1)
    i_a4stg_of_mask2_si <= lit(0, width: 1)
    i_a4stg_nx_si <= lit(0, width: 1)
    i_a4stg_nx2_si <= lit(0, width: 1)
    i_add_nv_out_si <= lit(0, width: 1)
    i_add_of_out_tmp1_si <= lit(0, width: 1)
    i_add_of_out_tmp2_si <= lit(0, width: 1)
    i_add_uf_out_si <= lit(0, width: 1)
    i_add_nx_out_si <= lit(0, width: 1)
    i_a2stg_fracadd_frac2_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end
