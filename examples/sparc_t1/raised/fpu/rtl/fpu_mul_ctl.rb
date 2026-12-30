# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_mul_ctl.v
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

# design/sys/iop/fpu/rtl/fpu_mul_ctl.v:33 (fixed configuration)
class FpuMulCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_mul_ctl"
  end

  input :inq_in1_51
  input :inq_in1_54
  input :inq_in1_53_0_neq_0
  input :inq_in1_50_0_neq_0
  input :inq_in1_53_32_neq_0
  input :inq_in1_exp_eq_0
  input :inq_in1_exp_neq_ffs
  input :inq_in2_51
  input :inq_in2_54
  input :inq_in2_53_0_neq_0
  input :inq_in2_50_0_neq_0
  input :inq_in2_53_32_neq_0
  input :inq_in2_exp_eq_0
  input :inq_in2_exp_neq_ffs
  input :inq_op, width: 8
  input :inq_mul
  input :inq_rnd_mode, width: 2
  input :inq_id, width: 5
  input :inq_in1_63
  input :inq_in2_63
  input :mul_dest_rdy
  input :mul_dest_rdya
  input :m5stg_exp, width: 13
  input :m5stg_fracadd_cout
  input :m5stg_frac_neq_0
  input :m5stg_frac_dbl_nx
  input :m5stg_frac_sng_nx
  input :m1stg_ld0_1, width: 6
  input :m1stg_ld0_2, width: 6
  input :m3stg_exp, width: 13
  input :m3stg_expadd_eq_0
  input :m3stg_expadd_lte_0_inv
  input :m3stg_ld0_inv, width: 6
  input :m4stg_exp, width: 13
  input :m4stg_frac_105
  input :m5stg_frac, width: 33
  input :arst_l
  input :grst_l
  input :rclk
  output :mul_pipe_active
  output :m1stg_snan_sng_in1
  output :m1stg_snan_dbl_in1
  output :m1stg_snan_sng_in2
  output :m1stg_snan_dbl_in2
  output :m1stg_step
  output :m1stg_sngop
  output :m1stg_dblop
  output :m1stg_dblop_inv
  output :m1stg_fmul
  output :m1stg_fsmuld
  output :m2stg_fmuls
  output :m2stg_fmuld
  output :m2stg_fsmuld
  output :m5stg_fmuls
  output :m5stg_fmuld
  output :m5stg_fmulda
  output :m6stg_fmul_in
  output :m6stg_id_in, width: 10
  output :m6stg_fmul_dbl_dst
  output :m6stg_fmuls
  output :m6stg_step
  output :mul_sign_out
  output :m5stg_in_of
  output :mul_exc_out, width: 5
  output :m2stg_frac1_dbl_norm
  output :m2stg_frac1_dbl_dnrm
  output :m2stg_frac1_sng_norm
  output :m2stg_frac1_sng_dnrm
  output :m2stg_frac1_inf
  output :m2stg_frac2_dbl_norm
  output :m2stg_frac2_dbl_dnrm
  output :m2stg_frac2_sng_norm
  output :m2stg_frac2_sng_dnrm
  output :m2stg_frac2_inf
  output :m1stg_inf_zero_in
  output :m1stg_inf_zero_in_dbl
  output :m2stg_exp_expadd
  output :m2stg_exp_0bff
  output :m2stg_exp_017f
  output :m2stg_exp_04ff
  output :m2stg_exp_zero
  output :m3bstg_ld0_inv, width: 7
  output :m4stg_sh_cnt_in, width: 6
  output :m4stg_inc_exp_54
  output :m4stg_inc_exp_55
  output :m4stg_inc_exp_105
  output :m4stg_left_shift_step
  output :m4stg_right_shift_step
  output :m5stg_to_0
  output :m5stg_to_0_inv
  output :mul_frac_out_fracadd
  output :mul_frac_out_frac
  output :mul_exp_out_exp_plus1
  output :mul_exp_out_exp
  output :mula_rst_l
  input :se
  input :si
  output :so

  wire :reset
  wire :mul_frac_in1_51
  wire :mul_frac_in1_54
  wire :mul_frac_in1_53_0_neq_0
  wire :mul_frac_in1_50_0_neq_0
  wire :mul_frac_in1_53_32_neq_0
  wire :mul_exp_in1_exp_eq_0
  wire :mul_exp_in1_exp_neq_ffs
  wire :mul_frac_in2_51
  wire :mul_frac_in2_54
  wire :mul_frac_in2_53_0_neq_0
  wire :mul_frac_in2_50_0_neq_0
  wire :mul_frac_in2_53_32_neq_0
  wire :mul_exp_in2_exp_eq_0
  wire :mul_exp_in2_exp_neq_ffs
  wire :m1stg_denorm_sng_in1
  wire :m1stg_denorm_dbl_in1
  wire :m1stg_denorm_sng_in2
  wire :m1stg_denorm_dbl_in2
  wire :m1stg_denorm_in1
  wire :m1stg_denorm_in2
  wire :m1stg_norm_sng_in1
  wire :m1stg_norm_dbl_in1
  wire :m1stg_norm_sng_in2
  wire :m1stg_norm_dbl_in2
  wire :m1stg_qnan_sng_in1
  wire :m1stg_qnan_dbl_in1
  wire :m1stg_qnan_sng_in2
  wire :m1stg_qnan_dbl_in2
  wire :m1stg_snan_in1
  wire :m1stg_snan_in2
  wire :m1stg_qnan_in1
  wire :m1stg_qnan_in2
  wire :m2stg_snan_in1
  wire :m2stg_snan_in2
  wire :m2stg_qnan_in1
  wire :m2stg_qnan_in2
  wire :m1stg_nan_sng_in1
  wire :m1stg_nan_dbl_in1
  wire :m1stg_nan_sng_in2
  wire :m1stg_nan_dbl_in2
  wire :m1stg_nan_in1
  wire :m1stg_nan_in2
  wire :m2stg_nan_in2
  wire :m1stg_inf_sng_in1
  wire :m1stg_inf_dbl_in1
  wire :m1stg_inf_sng_in2
  wire :m1stg_inf_dbl_in2
  wire :m1stg_inf_in1
  wire :m1stg_inf_in2
  wire :m1stg_inf_in
  wire :m2stg_inf_in1
  wire :m2stg_inf_in2
  wire :m2stg_inf_in
  wire :m1stg_infnan_sng_in1
  wire :m1stg_infnan_dbl_in1
  wire :m1stg_infnan_sng_in2
  wire :m1stg_infnan_dbl_in2
  wire :m1stg_infnan_in1
  wire :m1stg_infnan_in2
  wire :m1stg_infnan_in
  wire :m1stg_zero_in1
  wire :m1stg_zero_in2
  wire :m1stg_zero_in
  wire :m2stg_zero_in1
  wire :m2stg_zero_in2
  wire :m2stg_zero_in
  wire :m1stg_op_in, width: 8
  wire :m1stg_op, width: 8
  wire :m1stg_mul_in
  wire :m1stg_mul
  wire :m1stg_sngopa, width: 4
  wire :m1stg_dblopa, width: 4
  wire :m1stg_dblop_inv_in
  wire :m1stg_rnd_mode, width: 2
  wire :m1stg_id, width: 5
  wire :m1stg_fmul_dbl_dst
  wire :m1stg_fmuls
  wire :m1stg_fmuld
  wire :m1stg_opdec, width: 5
  wire :m2stg_opdec, width: 5
  wire :m2stg_rnd_mode, width: 2
  wire :m2stg_id, width: 5
  wire :m2stg_fmul
  wire :m3astg_opdec, width: 4
  wire :m3astg_rnd_mode, width: 2
  wire :m3astg_id, width: 5
  wire :m3bstg_opdec, width: 4
  wire :m3bstg_rnd_mode, width: 2
  wire :m3bstg_id, width: 5
  wire :m3stg_opdec, width: 4
  wire :m3stg_rnd_mode, width: 2
  wire :m3stg_id, width: 5
  wire :m3stg_fmul
  wire :m4stg_opdec, width: 4
  wire :m4stg_rnd_mode, width: 2
  wire :m4stg_id, width: 5
  wire :m4stg_fmul
  wire :m4stg_fmuld
  wire :m5stg_opdec, width: 4
  wire :m5stg_rnd_mode, width: 2
  wire :m5stg_id, width: 5
  wire :m5stg_fmul
  wire :m6stg_opdec, width: 3
  wire :m6stg_id, width: 10
  wire :m6stg_fmul
  wire :m6stg_hold
  wire :m6stg_holda
  wire :m6stg_stepa
  wire :m1stg_sign1
  wire :m1stg_sign2
  wire :m2stg_sign1
  wire :m2stg_sign2
  wire :m1stg_of_mask
  wire :m2stg_of_mask
  wire :m2stg_sign
  wire :m3astg_sign
  wire :m2stg_nv
  wire :m3astg_nv
  wire :m3astg_of_mask
  wire :m3bstg_sign
  wire :m3bstg_nv
  wire :m3stg_sign
  wire :m3stg_nv
  wire :m3stg_of_mask
  wire :m4stg_sign
  wire :m4stg_nv
  wire :m4stg_of_mask
  wire :m5stg_sign
  wire :m5stg_nv
  wire :m5stg_of_mask
  wire :mul_nv_out
  wire :mul_of_out_tmp1_in
  wire :mul_of_out_tmp1
  wire :mul_of_out_tmp2
  wire :mul_of_out_cout
  wire :mul_of_out
  wire :mul_uf_out_in
  wire :mul_uf_out
  wire :mul_nx_out_in
  wire :mul_nx_out
  wire :m2stg_ld0_1_in, width: 6
  wire :m2stg_ld0_1, width: 6
  wire :m2stg_ld0_2_in, width: 6
  wire :m2stg_ld0_2, width: 6
  wire :m2stg_ld0, width: 7
  wire :m2stg_ld0_inv, width: 7
  wire :m3astg_ld0_inv, width: 7
  wire :m4stg_expadd_eq_0
  wire :m3stg_exp_lte_0
  wire :m4stg_right_shift_in
  wire :m4stg_right_shift
  wire :m3stg_exp_minus1, width: 6
  wire :m3stg_exp_inv_plus2, width: 6
  wire :m3stg_exp_lt_neg57
  wire :m5stg_rndup
  wire :mul_pipe_active_in
  wire :mul_ctl_rst_l
  wire :m3bstg_of_mask
  wire :dffrl_mul_ctl_si
  wire :i_mul_frac_in1_51_si
  wire :i_mul_frac_in1_54_si
  wire :i_mul_frac_in1_53_0_neq_0_si
  wire :i_mul_frac_in1_50_0_neq_0_si
  wire :i_mul_frac_in1_53_32_neq_0_si
  wire :i_mul_exp_in1_exp_eq_0_si
  wire :i_mul_exp_in1_exp_neq_ffs_si
  wire :i_mul_frac_in2_51_si
  wire :i_mul_frac_in2_54_si
  wire :i_mul_frac_in2_53_0_neq_0_si
  wire :i_mul_frac_in2_50_0_neq_0_si
  wire :i_mul_frac_in2_53_32_neq_0_si
  wire :i_mul_exp_in2_exp_eq_0_si
  wire :i_mul_exp_in2_exp_neq_ffs_si
  wire :i_m2stg_snan_in1_si
  wire :i_m2stg_snan_in2_si
  wire :i_m2stg_qnan_in1_si
  wire :i_m2stg_qnan_in2_si
  wire :i_m2stg_nan_in2_si
  wire :i_m2stg_inf_in1_si
  wire :i_m2stg_inf_in2_si
  wire :i_m2stg_inf_in_si
  wire :i_m2stg_zero_in1_si
  wire :i_m2stg_zero_in2_si
  wire :i_m2stg_zero_in_si
  wire :i_m1stg_op_q, width: 8
  wire :i_m1stg_op_si, width: 8
  wire :i_m1stg_mul_si
  wire :i_m1stg_sngop_din
  wire :i_m1stg_sngop_si
  wire :i_m1stg_sngopa_din, width: 4
  wire :i_m1stg_sngopa_q, width: 4
  wire :i_m1stg_sngopa_si, width: 4
  wire :i_m1stg_dblop_din
  wire :i_m1stg_dblop_si
  wire :i_m1stg_dblopa_din, width: 4
  wire :i_m1stg_dblopa_q, width: 4
  wire :i_m1stg_dblopa_si, width: 4
  wire :i_m1stg_dblop_inv_si
  wire :i_m1stg_rnd_mode_q, width: 2
  wire :i_m1stg_rnd_mode_si, width: 2
  wire :i_m1stg_id_q, width: 5
  wire :i_m1stg_id_si, width: 5
  wire :i_m2stg_opdec_q, width: 5
  wire :i_m2stg_opdec_si, width: 5
  wire :i_m2stg_rnd_mode_q, width: 2
  wire :i_m2stg_rnd_mode_si, width: 2
  wire :i_m2stg_id_q, width: 5
  wire :i_m2stg_id_si, width: 5
  wire :i_m3astg_opdec_din, width: 4
  wire :i_m3astg_opdec_q, width: 4
  wire :i_m3astg_opdec_si, width: 4
  wire :i_m3astg_rnd_mode_q, width: 2
  wire :i_m3astg_rnd_mode_si, width: 2
  wire :i_m3astg_id_q, width: 5
  wire :i_m3astg_id_si, width: 5
  wire :i_m3bstg_opdec_q, width: 4
  wire :i_m3bstg_opdec_si, width: 4
  wire :i_m3bstg_rnd_mode_q, width: 2
  wire :i_m3bstg_rnd_mode_si, width: 2
  wire :i_m3bstg_id_q, width: 5
  wire :i_m3bstg_id_si, width: 5
  wire :i_m3stg_opdec_q, width: 4
  wire :i_m3stg_opdec_si, width: 4
  wire :i_m3stg_rnd_mode_q, width: 2
  wire :i_m3stg_rnd_mode_si, width: 2
  wire :i_m3stg_id_q, width: 5
  wire :i_m3stg_id_si, width: 5
  wire :i_m4stg_opdec_q, width: 4
  wire :i_m4stg_opdec_si, width: 4
  wire :i_m4stg_rnd_mode_q, width: 2
  wire :i_m4stg_rnd_mode_si, width: 2
  wire :i_m4stg_id_q, width: 5
  wire :i_m4stg_id_si, width: 5
  wire :i_m5stg_opdec_q, width: 4
  wire :i_m5stg_opdec_si, width: 4
  wire :i_m5stg_rnd_mode_q, width: 2
  wire :i_m5stg_rnd_mode_si, width: 2
  wire :i_m5stg_id_q, width: 5
  wire :i_m5stg_id_si, width: 5
  wire :i_m5stg_fmulda_si
  wire :i_m6stg_opdec_din, width: 3
  wire :i_m6stg_opdec_q, width: 3
  wire :i_m6stg_opdec_si, width: 3
  wire :i_m6stg_id_q, width: 10
  wire :i_m6stg_id_si, width: 10
  wire :i_mul_pipe_active_en
  wire :i_mul_pipe_active_si
  wire :i_m1stg_sign1_si
  wire :i_m1stg_sign2_si
  wire :i_m2stg_sign1_si
  wire :i_m2stg_sign2_si
  wire :i_m2stg_of_mask_si
  wire :i_m3astg_sign_si
  wire :i_m3astg_nv_si
  wire :i_m3astg_of_mask_si
  wire :i_m3bstg_sign_si
  wire :i_m3bstg_nv_si
  wire :i_m3bstg_of_mask_si
  wire :i_m3stg_sign_si
  wire :i_m3stg_nv_si
  wire :i_m3stg_of_mask_si
  wire :i_m4stg_sign_si
  wire :i_m4stg_nv_si
  wire :i_m4stg_of_mask_si
  wire :i_m5stg_sign_si
  wire :i_m5stg_nv_si
  wire :i_m5stg_of_mask_si
  wire :i_mul_sign_out_si
  wire :i_mul_nv_out_si
  wire :i_mul_of_out_tmp1_si
  wire :i_mul_of_out_tmp2_si
  wire :i_mul_of_out_cout_si
  wire :i_mul_uf_out_si
  wire :i_mul_nx_out_si
  wire :i_m2stg_ld0_1_q, width: 6
  wire :i_m2stg_ld0_1_si, width: 6
  wire :i_m2stg_ld0_2_q, width: 6
  wire :i_m2stg_ld0_2_si, width: 6
  wire :i_m3astg_ld0_inv_q, width: 7
  wire :i_m3astg_ld0_inv_si, width: 7
  wire :i_m3bstg_ld0_inv_q, width: 7
  wire :i_m3bstg_ld0_inv_si, width: 7
  wire :i_m4stg_expadd_eq_0_si
  wire :i_m4stg_right_shift_si

  instance :dffrl_mul_ctl, DffrlAsync, SIZE: 1
  port :grst_l => [:dffrl_mul_ctl, :din]
  port :rclk => [:dffrl_mul_ctl, :clk]
  port :arst_l => [:dffrl_mul_ctl, :rst_l]
  port [:dffrl_mul_ctl, :q] => :mul_ctl_rst_l
  port :se => [:dffrl_mul_ctl, :se]
  port :dffrl_mul_ctl_si => [:dffrl_mul_ctl, :si]

  instance :i_mul_frac_in1_51, DffeS113, SIZE: 1
  port :inq_in1_51 => [:i_mul_frac_in1_51, :din]
  port :m6stg_step => [:i_mul_frac_in1_51, :en]
  port :rclk => [:i_mul_frac_in1_51, :clk]
  port [:i_mul_frac_in1_51, :q] => :mul_frac_in1_51
  port :se => [:i_mul_frac_in1_51, :se]
  port :i_mul_frac_in1_51_si => [:i_mul_frac_in1_51, :si]

  instance :i_mul_frac_in1_54, DffeS113, SIZE: 1
  port :inq_in1_54 => [:i_mul_frac_in1_54, :din]
  port :m6stg_step => [:i_mul_frac_in1_54, :en]
  port :rclk => [:i_mul_frac_in1_54, :clk]
  port [:i_mul_frac_in1_54, :q] => :mul_frac_in1_54
  port :se => [:i_mul_frac_in1_54, :se]
  port :i_mul_frac_in1_54_si => [:i_mul_frac_in1_54, :si]

  instance :i_mul_frac_in1_53_0_neq_0, DffeS113, SIZE: 1
  port :inq_in1_53_0_neq_0 => [:i_mul_frac_in1_53_0_neq_0, :din]
  port :m6stg_step => [:i_mul_frac_in1_53_0_neq_0, :en]
  port :rclk => [:i_mul_frac_in1_53_0_neq_0, :clk]
  port [:i_mul_frac_in1_53_0_neq_0, :q] => :mul_frac_in1_53_0_neq_0
  port :se => [:i_mul_frac_in1_53_0_neq_0, :se]
  port :i_mul_frac_in1_53_0_neq_0_si => [:i_mul_frac_in1_53_0_neq_0, :si]

  instance :i_mul_frac_in1_50_0_neq_0, DffeS113, SIZE: 1
  port :inq_in1_50_0_neq_0 => [:i_mul_frac_in1_50_0_neq_0, :din]
  port :m6stg_step => [:i_mul_frac_in1_50_0_neq_0, :en]
  port :rclk => [:i_mul_frac_in1_50_0_neq_0, :clk]
  port [:i_mul_frac_in1_50_0_neq_0, :q] => :mul_frac_in1_50_0_neq_0
  port :se => [:i_mul_frac_in1_50_0_neq_0, :se]
  port :i_mul_frac_in1_50_0_neq_0_si => [:i_mul_frac_in1_50_0_neq_0, :si]

  instance :i_mul_frac_in1_53_32_neq_0, DffeS113, SIZE: 1
  port :inq_in1_53_32_neq_0 => [:i_mul_frac_in1_53_32_neq_0, :din]
  port :m6stg_step => [:i_mul_frac_in1_53_32_neq_0, :en]
  port :rclk => [:i_mul_frac_in1_53_32_neq_0, :clk]
  port [:i_mul_frac_in1_53_32_neq_0, :q] => :mul_frac_in1_53_32_neq_0
  port :se => [:i_mul_frac_in1_53_32_neq_0, :se]
  port :i_mul_frac_in1_53_32_neq_0_si => [:i_mul_frac_in1_53_32_neq_0, :si]

  instance :i_mul_exp_in1_exp_eq_0, DffeS113, SIZE: 1
  port :inq_in1_exp_eq_0 => [:i_mul_exp_in1_exp_eq_0, :din]
  port :m6stg_step => [:i_mul_exp_in1_exp_eq_0, :en]
  port :rclk => [:i_mul_exp_in1_exp_eq_0, :clk]
  port [:i_mul_exp_in1_exp_eq_0, :q] => :mul_exp_in1_exp_eq_0
  port :se => [:i_mul_exp_in1_exp_eq_0, :se]
  port :i_mul_exp_in1_exp_eq_0_si => [:i_mul_exp_in1_exp_eq_0, :si]

  instance :i_mul_exp_in1_exp_neq_ffs, DffeS113, SIZE: 1
  port :inq_in1_exp_neq_ffs => [:i_mul_exp_in1_exp_neq_ffs, :din]
  port :m6stg_step => [:i_mul_exp_in1_exp_neq_ffs, :en]
  port :rclk => [:i_mul_exp_in1_exp_neq_ffs, :clk]
  port [:i_mul_exp_in1_exp_neq_ffs, :q] => :mul_exp_in1_exp_neq_ffs
  port :se => [:i_mul_exp_in1_exp_neq_ffs, :se]
  port :i_mul_exp_in1_exp_neq_ffs_si => [:i_mul_exp_in1_exp_neq_ffs, :si]

  instance :i_mul_frac_in2_51, DffeS113, SIZE: 1
  port :inq_in2_51 => [:i_mul_frac_in2_51, :din]
  port :m6stg_step => [:i_mul_frac_in2_51, :en]
  port :rclk => [:i_mul_frac_in2_51, :clk]
  port [:i_mul_frac_in2_51, :q] => :mul_frac_in2_51
  port :se => [:i_mul_frac_in2_51, :se]
  port :i_mul_frac_in2_51_si => [:i_mul_frac_in2_51, :si]

  instance :i_mul_frac_in2_54, DffeS113, SIZE: 1
  port :inq_in2_54 => [:i_mul_frac_in2_54, :din]
  port :m6stg_step => [:i_mul_frac_in2_54, :en]
  port :rclk => [:i_mul_frac_in2_54, :clk]
  port [:i_mul_frac_in2_54, :q] => :mul_frac_in2_54
  port :se => [:i_mul_frac_in2_54, :se]
  port :i_mul_frac_in2_54_si => [:i_mul_frac_in2_54, :si]

  instance :i_mul_frac_in2_53_0_neq_0, DffeS113, SIZE: 1
  port :inq_in2_53_0_neq_0 => [:i_mul_frac_in2_53_0_neq_0, :din]
  port :m6stg_step => [:i_mul_frac_in2_53_0_neq_0, :en]
  port :rclk => [:i_mul_frac_in2_53_0_neq_0, :clk]
  port [:i_mul_frac_in2_53_0_neq_0, :q] => :mul_frac_in2_53_0_neq_0
  port :se => [:i_mul_frac_in2_53_0_neq_0, :se]
  port :i_mul_frac_in2_53_0_neq_0_si => [:i_mul_frac_in2_53_0_neq_0, :si]

  instance :i_mul_frac_in2_50_0_neq_0, DffeS113, SIZE: 1
  port :inq_in2_50_0_neq_0 => [:i_mul_frac_in2_50_0_neq_0, :din]
  port :m6stg_step => [:i_mul_frac_in2_50_0_neq_0, :en]
  port :rclk => [:i_mul_frac_in2_50_0_neq_0, :clk]
  port [:i_mul_frac_in2_50_0_neq_0, :q] => :mul_frac_in2_50_0_neq_0
  port :se => [:i_mul_frac_in2_50_0_neq_0, :se]
  port :i_mul_frac_in2_50_0_neq_0_si => [:i_mul_frac_in2_50_0_neq_0, :si]

  instance :i_mul_frac_in2_53_32_neq_0, DffeS113, SIZE: 1
  port :inq_in2_53_32_neq_0 => [:i_mul_frac_in2_53_32_neq_0, :din]
  port :m6stg_step => [:i_mul_frac_in2_53_32_neq_0, :en]
  port :rclk => [:i_mul_frac_in2_53_32_neq_0, :clk]
  port [:i_mul_frac_in2_53_32_neq_0, :q] => :mul_frac_in2_53_32_neq_0
  port :se => [:i_mul_frac_in2_53_32_neq_0, :se]
  port :i_mul_frac_in2_53_32_neq_0_si => [:i_mul_frac_in2_53_32_neq_0, :si]

  instance :i_mul_exp_in2_exp_eq_0, DffeS113, SIZE: 1
  port :inq_in2_exp_eq_0 => [:i_mul_exp_in2_exp_eq_0, :din]
  port :m6stg_step => [:i_mul_exp_in2_exp_eq_0, :en]
  port :rclk => [:i_mul_exp_in2_exp_eq_0, :clk]
  port [:i_mul_exp_in2_exp_eq_0, :q] => :mul_exp_in2_exp_eq_0
  port :se => [:i_mul_exp_in2_exp_eq_0, :se]
  port :i_mul_exp_in2_exp_eq_0_si => [:i_mul_exp_in2_exp_eq_0, :si]

  instance :i_mul_exp_in2_exp_neq_ffs, DffeS113, SIZE: 1
  port :inq_in2_exp_neq_ffs => [:i_mul_exp_in2_exp_neq_ffs, :din]
  port :m6stg_step => [:i_mul_exp_in2_exp_neq_ffs, :en]
  port :rclk => [:i_mul_exp_in2_exp_neq_ffs, :clk]
  port [:i_mul_exp_in2_exp_neq_ffs, :q] => :mul_exp_in2_exp_neq_ffs
  port :se => [:i_mul_exp_in2_exp_neq_ffs, :se]
  port :i_mul_exp_in2_exp_neq_ffs_si => [:i_mul_exp_in2_exp_neq_ffs, :si]

  instance :i_m2stg_snan_in1, DffeS113, SIZE: 1
  port :m1stg_snan_in1 => [:i_m2stg_snan_in1, :din]
  port :m6stg_step => [:i_m2stg_snan_in1, :en]
  port :rclk => [:i_m2stg_snan_in1, :clk]
  port [:i_m2stg_snan_in1, :q] => :m2stg_snan_in1
  port :se => [:i_m2stg_snan_in1, :se]
  port :i_m2stg_snan_in1_si => [:i_m2stg_snan_in1, :si]

  instance :i_m2stg_snan_in2, DffeS113, SIZE: 1
  port :m1stg_snan_in2 => [:i_m2stg_snan_in2, :din]
  port :m6stg_step => [:i_m2stg_snan_in2, :en]
  port :rclk => [:i_m2stg_snan_in2, :clk]
  port [:i_m2stg_snan_in2, :q] => :m2stg_snan_in2
  port :se => [:i_m2stg_snan_in2, :se]
  port :i_m2stg_snan_in2_si => [:i_m2stg_snan_in2, :si]

  instance :i_m2stg_qnan_in1, DffeS113, SIZE: 1
  port :m1stg_qnan_in1 => [:i_m2stg_qnan_in1, :din]
  port :m6stg_step => [:i_m2stg_qnan_in1, :en]
  port :rclk => [:i_m2stg_qnan_in1, :clk]
  port [:i_m2stg_qnan_in1, :q] => :m2stg_qnan_in1
  port :se => [:i_m2stg_qnan_in1, :se]
  port :i_m2stg_qnan_in1_si => [:i_m2stg_qnan_in1, :si]

  instance :i_m2stg_qnan_in2, DffeS113, SIZE: 1
  port :m1stg_qnan_in2 => [:i_m2stg_qnan_in2, :din]
  port :m6stg_step => [:i_m2stg_qnan_in2, :en]
  port :rclk => [:i_m2stg_qnan_in2, :clk]
  port [:i_m2stg_qnan_in2, :q] => :m2stg_qnan_in2
  port :se => [:i_m2stg_qnan_in2, :se]
  port :i_m2stg_qnan_in2_si => [:i_m2stg_qnan_in2, :si]

  instance :i_m2stg_nan_in2, DffeS113, SIZE: 1
  port :m1stg_nan_in2 => [:i_m2stg_nan_in2, :din]
  port :m6stg_step => [:i_m2stg_nan_in2, :en]
  port :rclk => [:i_m2stg_nan_in2, :clk]
  port [:i_m2stg_nan_in2, :q] => :m2stg_nan_in2
  port :se => [:i_m2stg_nan_in2, :se]
  port :i_m2stg_nan_in2_si => [:i_m2stg_nan_in2, :si]

  instance :i_m2stg_inf_in1, DffeS113, SIZE: 1
  port :m1stg_inf_in1 => [:i_m2stg_inf_in1, :din]
  port :m6stg_step => [:i_m2stg_inf_in1, :en]
  port :rclk => [:i_m2stg_inf_in1, :clk]
  port [:i_m2stg_inf_in1, :q] => :m2stg_inf_in1
  port :se => [:i_m2stg_inf_in1, :se]
  port :i_m2stg_inf_in1_si => [:i_m2stg_inf_in1, :si]

  instance :i_m2stg_inf_in2, DffeS113, SIZE: 1
  port :m1stg_inf_in2 => [:i_m2stg_inf_in2, :din]
  port :m6stg_step => [:i_m2stg_inf_in2, :en]
  port :rclk => [:i_m2stg_inf_in2, :clk]
  port [:i_m2stg_inf_in2, :q] => :m2stg_inf_in2
  port :se => [:i_m2stg_inf_in2, :se]
  port :i_m2stg_inf_in2_si => [:i_m2stg_inf_in2, :si]

  instance :i_m2stg_inf_in, DffeS113, SIZE: 1
  port :m1stg_inf_in => [:i_m2stg_inf_in, :din]
  port :m6stg_step => [:i_m2stg_inf_in, :en]
  port :rclk => [:i_m2stg_inf_in, :clk]
  port [:i_m2stg_inf_in, :q] => :m2stg_inf_in
  port :se => [:i_m2stg_inf_in, :se]
  port :i_m2stg_inf_in_si => [:i_m2stg_inf_in, :si]

  instance :i_m2stg_zero_in1, DffeS113, SIZE: 1
  port :m1stg_zero_in1 => [:i_m2stg_zero_in1, :din]
  port :m6stg_step => [:i_m2stg_zero_in1, :en]
  port :rclk => [:i_m2stg_zero_in1, :clk]
  port [:i_m2stg_zero_in1, :q] => :m2stg_zero_in1
  port :se => [:i_m2stg_zero_in1, :se]
  port :i_m2stg_zero_in1_si => [:i_m2stg_zero_in1, :si]

  instance :i_m2stg_zero_in2, DffeS113, SIZE: 1
  port :m1stg_zero_in2 => [:i_m2stg_zero_in2, :din]
  port :m6stg_step => [:i_m2stg_zero_in2, :en]
  port :rclk => [:i_m2stg_zero_in2, :clk]
  port [:i_m2stg_zero_in2, :q] => :m2stg_zero_in2
  port :se => [:i_m2stg_zero_in2, :se]
  port :i_m2stg_zero_in2_si => [:i_m2stg_zero_in2, :si]

  instance :i_m2stg_zero_in, DffeS113, SIZE: 1
  port :m1stg_zero_in => [:i_m2stg_zero_in, :din]
  port :m6stg_step => [:i_m2stg_zero_in, :en]
  port :rclk => [:i_m2stg_zero_in, :clk]
  port [:i_m2stg_zero_in, :q] => :m2stg_zero_in
  port :se => [:i_m2stg_zero_in, :se]
  port :i_m2stg_zero_in_si => [:i_m2stg_zero_in, :si]

  instance :i_m1stg_op, DffS99, SIZE: 8
  port :m1stg_op_in => [:i_m1stg_op, :din]
  port :rclk => [:i_m1stg_op, :clk]
  port [:i_m1stg_op, :q] => :i_m1stg_op_q
  port :se => [:i_m1stg_op, :se]
  port :i_m1stg_op_si => [:i_m1stg_op, :si]

  instance :i_m1stg_mul, DffS0, SIZE: 1
  port :m1stg_mul_in => [:i_m1stg_mul, :din]
  port :rclk => [:i_m1stg_mul, :clk]
  port [:i_m1stg_mul, :q] => :m1stg_mul
  port :se => [:i_m1stg_mul, :se]
  port :i_m1stg_mul_si => [:i_m1stg_mul, :si]

  instance :i_m1stg_sngop, DffeS113, SIZE: 1
  port :i_m1stg_sngop_din => [:i_m1stg_sngop, :din]
  port :m6stg_step => [:i_m1stg_sngop, :en]
  port :rclk => [:i_m1stg_sngop, :clk]
  port [:i_m1stg_sngop, :q] => :m1stg_sngop
  port :se => [:i_m1stg_sngop, :se]
  port :i_m1stg_sngop_si => [:i_m1stg_sngop, :si]

  instance :i_m1stg_sngopa, DffeS, SIZE: 4
  port :i_m1stg_sngopa_din => [:i_m1stg_sngopa, :din]
  port :m6stg_step => [:i_m1stg_sngopa, :en]
  port :rclk => [:i_m1stg_sngopa, :clk]
  port [:i_m1stg_sngopa, :q] => :i_m1stg_sngopa_q
  port :se => [:i_m1stg_sngopa, :se]
  port :i_m1stg_sngopa_si => [:i_m1stg_sngopa, :si]

  instance :i_m1stg_dblop, DffeS113, SIZE: 1
  port :i_m1stg_dblop_din => [:i_m1stg_dblop, :din]
  port :m6stg_step => [:i_m1stg_dblop, :en]
  port :rclk => [:i_m1stg_dblop, :clk]
  port [:i_m1stg_dblop, :q] => :m1stg_dblop
  port :se => [:i_m1stg_dblop, :se]
  port :i_m1stg_dblop_si => [:i_m1stg_dblop, :si]

  instance :i_m1stg_dblopa, DffeS, SIZE: 4
  port :i_m1stg_dblopa_din => [:i_m1stg_dblopa, :din]
  port :m6stg_step => [:i_m1stg_dblopa, :en]
  port :rclk => [:i_m1stg_dblopa, :clk]
  port [:i_m1stg_dblopa, :q] => :i_m1stg_dblopa_q
  port :se => [:i_m1stg_dblopa, :se]
  port :i_m1stg_dblopa_si => [:i_m1stg_dblopa, :si]

  instance :i_m1stg_dblop_inv, DffeS113, SIZE: 1
  port :m1stg_dblop_inv_in => [:i_m1stg_dblop_inv, :din]
  port :m6stg_step => [:i_m1stg_dblop_inv, :en]
  port :rclk => [:i_m1stg_dblop_inv, :clk]
  port [:i_m1stg_dblop_inv, :q] => :m1stg_dblop_inv
  port :se => [:i_m1stg_dblop_inv, :se]
  port :i_m1stg_dblop_inv_si => [:i_m1stg_dblop_inv, :si]

  instance :i_m1stg_rnd_mode, DffeS166, SIZE: 2
  port :inq_rnd_mode => [:i_m1stg_rnd_mode, :din]
  port :m6stg_step => [:i_m1stg_rnd_mode, :en]
  port :rclk => [:i_m1stg_rnd_mode, :clk]
  port [:i_m1stg_rnd_mode, :q] => :i_m1stg_rnd_mode_q
  port :se => [:i_m1stg_rnd_mode, :se]
  port :i_m1stg_rnd_mode_si => [:i_m1stg_rnd_mode, :si]

  instance :i_m1stg_id, DffeS155, SIZE: 5
  port :inq_id => [:i_m1stg_id, :din]
  port :m6stg_step => [:i_m1stg_id, :en]
  port :rclk => [:i_m1stg_id, :clk]
  port [:i_m1stg_id, :q] => :i_m1stg_id_q
  port :se => [:i_m1stg_id, :se]
  port :i_m1stg_id_si => [:i_m1stg_id, :si]

  instance :i_m2stg_opdec, DffreS110, SIZE: 5
  port :m1stg_opdec => [:i_m2stg_opdec, :din]
  port :reset => [:i_m2stg_opdec, :rst]
  port :m6stg_step => [:i_m2stg_opdec, :en]
  port :rclk => [:i_m2stg_opdec, :clk]
  port [:i_m2stg_opdec, :q] => :i_m2stg_opdec_q
  port :se => [:i_m2stg_opdec, :se]
  port :i_m2stg_opdec_si => [:i_m2stg_opdec, :si]

  instance :i_m2stg_rnd_mode, DffeS166, SIZE: 2
  port :m1stg_rnd_mode => [:i_m2stg_rnd_mode, :din]
  port :m6stg_step => [:i_m2stg_rnd_mode, :en]
  port :rclk => [:i_m2stg_rnd_mode, :clk]
  port [:i_m2stg_rnd_mode, :q] => :i_m2stg_rnd_mode_q
  port :se => [:i_m2stg_rnd_mode, :se]
  port :i_m2stg_rnd_mode_si => [:i_m2stg_rnd_mode, :si]

  instance :i_m2stg_id, DffeS155, SIZE: 5
  port :m1stg_id => [:i_m2stg_id, :din]
  port :m6stg_step => [:i_m2stg_id, :en]
  port :rclk => [:i_m2stg_id, :clk]
  port [:i_m2stg_id, :q] => :i_m2stg_id_q
  port :se => [:i_m2stg_id, :se]
  port :i_m2stg_id_si => [:i_m2stg_id, :si]

  instance :i_m3astg_opdec, DffreS, SIZE: 4
  port :i_m3astg_opdec_din => [:i_m3astg_opdec, :din]
  port :reset => [:i_m3astg_opdec, :rst]
  port :m6stg_step => [:i_m3astg_opdec, :en]
  port :rclk => [:i_m3astg_opdec, :clk]
  port [:i_m3astg_opdec, :q] => :i_m3astg_opdec_q
  port :se => [:i_m3astg_opdec, :se]
  port :i_m3astg_opdec_si => [:i_m3astg_opdec, :si]

  instance :i_m3astg_rnd_mode, DffeS166, SIZE: 2
  port :m2stg_rnd_mode => [:i_m3astg_rnd_mode, :din]
  port :m6stg_step => [:i_m3astg_rnd_mode, :en]
  port :rclk => [:i_m3astg_rnd_mode, :clk]
  port [:i_m3astg_rnd_mode, :q] => :i_m3astg_rnd_mode_q
  port :se => [:i_m3astg_rnd_mode, :se]
  port :i_m3astg_rnd_mode_si => [:i_m3astg_rnd_mode, :si]

  instance :i_m3astg_id, DffeS155, SIZE: 5
  port :m2stg_id => [:i_m3astg_id, :din]
  port :m6stg_step => [:i_m3astg_id, :en]
  port :rclk => [:i_m3astg_id, :clk]
  port [:i_m3astg_id, :q] => :i_m3astg_id_q
  port :se => [:i_m3astg_id, :se]
  port :i_m3astg_id_si => [:i_m3astg_id, :si]

  instance :i_m3bstg_opdec, DffreS, SIZE: 4
  port :m3astg_opdec => [:i_m3bstg_opdec, :din]
  port :reset => [:i_m3bstg_opdec, :rst]
  port :m6stg_step => [:i_m3bstg_opdec, :en]
  port :rclk => [:i_m3bstg_opdec, :clk]
  port [:i_m3bstg_opdec, :q] => :i_m3bstg_opdec_q
  port :se => [:i_m3bstg_opdec, :se]
  port :i_m3bstg_opdec_si => [:i_m3bstg_opdec, :si]

  instance :i_m3bstg_rnd_mode, DffeS166, SIZE: 2
  port :m3astg_rnd_mode => [:i_m3bstg_rnd_mode, :din]
  port :m6stg_step => [:i_m3bstg_rnd_mode, :en]
  port :rclk => [:i_m3bstg_rnd_mode, :clk]
  port [:i_m3bstg_rnd_mode, :q] => :i_m3bstg_rnd_mode_q
  port :se => [:i_m3bstg_rnd_mode, :se]
  port :i_m3bstg_rnd_mode_si => [:i_m3bstg_rnd_mode, :si]

  instance :i_m3bstg_id, DffeS155, SIZE: 5
  port :m3astg_id => [:i_m3bstg_id, :din]
  port :m6stg_step => [:i_m3bstg_id, :en]
  port :rclk => [:i_m3bstg_id, :clk]
  port [:i_m3bstg_id, :q] => :i_m3bstg_id_q
  port :se => [:i_m3bstg_id, :se]
  port :i_m3bstg_id_si => [:i_m3bstg_id, :si]

  instance :i_m3stg_opdec, DffreS, SIZE: 4
  port :m3bstg_opdec => [:i_m3stg_opdec, :din]
  port :reset => [:i_m3stg_opdec, :rst]
  port :m6stg_step => [:i_m3stg_opdec, :en]
  port :rclk => [:i_m3stg_opdec, :clk]
  port [:i_m3stg_opdec, :q] => :i_m3stg_opdec_q
  port :se => [:i_m3stg_opdec, :se]
  port :i_m3stg_opdec_si => [:i_m3stg_opdec, :si]

  instance :i_m3stg_rnd_mode, DffeS166, SIZE: 2
  port :m3bstg_rnd_mode => [:i_m3stg_rnd_mode, :din]
  port :m6stg_step => [:i_m3stg_rnd_mode, :en]
  port :rclk => [:i_m3stg_rnd_mode, :clk]
  port [:i_m3stg_rnd_mode, :q] => :i_m3stg_rnd_mode_q
  port :se => [:i_m3stg_rnd_mode, :se]
  port :i_m3stg_rnd_mode_si => [:i_m3stg_rnd_mode, :si]

  instance :i_m3stg_id, DffeS155, SIZE: 5
  port :m3bstg_id => [:i_m3stg_id, :din]
  port :m6stg_step => [:i_m3stg_id, :en]
  port :rclk => [:i_m3stg_id, :clk]
  port [:i_m3stg_id, :q] => :i_m3stg_id_q
  port :se => [:i_m3stg_id, :se]
  port :i_m3stg_id_si => [:i_m3stg_id, :si]

  instance :i_m4stg_opdec, DffreS, SIZE: 4
  port :m3stg_opdec => [:i_m4stg_opdec, :din]
  port :reset => [:i_m4stg_opdec, :rst]
  port :m6stg_step => [:i_m4stg_opdec, :en]
  port :rclk => [:i_m4stg_opdec, :clk]
  port [:i_m4stg_opdec, :q] => :i_m4stg_opdec_q
  port :se => [:i_m4stg_opdec, :se]
  port :i_m4stg_opdec_si => [:i_m4stg_opdec, :si]

  instance :i_m4stg_rnd_mode, DffeS166, SIZE: 2
  port :m3stg_rnd_mode => [:i_m4stg_rnd_mode, :din]
  port :m6stg_step => [:i_m4stg_rnd_mode, :en]
  port :rclk => [:i_m4stg_rnd_mode, :clk]
  port [:i_m4stg_rnd_mode, :q] => :i_m4stg_rnd_mode_q
  port :se => [:i_m4stg_rnd_mode, :se]
  port :i_m4stg_rnd_mode_si => [:i_m4stg_rnd_mode, :si]

  instance :i_m4stg_id, DffeS155, SIZE: 5
  port :m3stg_id => [:i_m4stg_id, :din]
  port :m6stg_step => [:i_m4stg_id, :en]
  port :rclk => [:i_m4stg_id, :clk]
  port [:i_m4stg_id, :q] => :i_m4stg_id_q
  port :se => [:i_m4stg_id, :se]
  port :i_m4stg_id_si => [:i_m4stg_id, :si]

  instance :i_m5stg_opdec, DffreS, SIZE: 4
  port :m4stg_opdec => [:i_m5stg_opdec, :din]
  port :reset => [:i_m5stg_opdec, :rst]
  port :m6stg_step => [:i_m5stg_opdec, :en]
  port :rclk => [:i_m5stg_opdec, :clk]
  port [:i_m5stg_opdec, :q] => :i_m5stg_opdec_q
  port :se => [:i_m5stg_opdec, :se]
  port :i_m5stg_opdec_si => [:i_m5stg_opdec, :si]

  instance :i_m5stg_rnd_mode, DffeS166, SIZE: 2
  port :m4stg_rnd_mode => [:i_m5stg_rnd_mode, :din]
  port :m6stg_step => [:i_m5stg_rnd_mode, :en]
  port :rclk => [:i_m5stg_rnd_mode, :clk]
  port [:i_m5stg_rnd_mode, :q] => :i_m5stg_rnd_mode_q
  port :se => [:i_m5stg_rnd_mode, :se]
  port :i_m5stg_rnd_mode_si => [:i_m5stg_rnd_mode, :si]

  instance :i_m5stg_id, DffeS155, SIZE: 5
  port :m4stg_id => [:i_m5stg_id, :din]
  port :m6stg_step => [:i_m5stg_id, :en]
  port :rclk => [:i_m5stg_id, :clk]
  port [:i_m5stg_id, :q] => :i_m5stg_id_q
  port :se => [:i_m5stg_id, :se]
  port :i_m5stg_id_si => [:i_m5stg_id, :si]

  instance :i_m5stg_fmulda, DffreS107, SIZE: 1
  port :m4stg_fmuld => [:i_m5stg_fmulda, :din]
  port :reset => [:i_m5stg_fmulda, :rst]
  port :m6stg_step => [:i_m5stg_fmulda, :en]
  port :rclk => [:i_m5stg_fmulda, :clk]
  port [:i_m5stg_fmulda, :q] => :m5stg_fmulda
  port :se => [:i_m5stg_fmulda, :se]
  port :i_m5stg_fmulda_si => [:i_m5stg_fmulda, :si]

  instance :i_m6stg_opdec, DffreS153, SIZE: 3
  port :i_m6stg_opdec_din => [:i_m6stg_opdec, :din]
  port :reset => [:i_m6stg_opdec, :rst]
  port :m6stg_step => [:i_m6stg_opdec, :en]
  port :rclk => [:i_m6stg_opdec, :clk]
  port [:i_m6stg_opdec, :q] => :i_m6stg_opdec_q
  port :se => [:i_m6stg_opdec, :se]
  port :i_m6stg_opdec_si => [:i_m6stg_opdec, :si]

  instance :i_m6stg_id, DffeS373, SIZE: 10
  port :m6stg_id_in => [:i_m6stg_id, :din]
  port :m6stg_step => [:i_m6stg_id, :en]
  port :rclk => [:i_m6stg_id, :clk]
  port [:i_m6stg_id, :q] => :i_m6stg_id_q
  port :se => [:i_m6stg_id, :se]
  port :i_m6stg_id_si => [:i_m6stg_id, :si]

  instance :i_mul_pipe_active, DffreS107, SIZE: 1
  port :mul_pipe_active_in => [:i_mul_pipe_active, :din]
  port :reset => [:i_mul_pipe_active, :rst]
  port :i_mul_pipe_active_en => [:i_mul_pipe_active, :en]
  port :rclk => [:i_mul_pipe_active, :clk]
  port [:i_mul_pipe_active, :q] => :mul_pipe_active
  port :se => [:i_mul_pipe_active, :se]
  port :i_mul_pipe_active_si => [:i_mul_pipe_active, :si]

  instance :i_m1stg_sign1, DffeS113, SIZE: 1
  port :inq_in1_63 => [:i_m1stg_sign1, :din]
  port :m6stg_step => [:i_m1stg_sign1, :en]
  port :rclk => [:i_m1stg_sign1, :clk]
  port [:i_m1stg_sign1, :q] => :m1stg_sign1
  port :se => [:i_m1stg_sign1, :se]
  port :i_m1stg_sign1_si => [:i_m1stg_sign1, :si]

  instance :i_m1stg_sign2, DffeS113, SIZE: 1
  port :inq_in2_63 => [:i_m1stg_sign2, :din]
  port :m6stg_step => [:i_m1stg_sign2, :en]
  port :rclk => [:i_m1stg_sign2, :clk]
  port [:i_m1stg_sign2, :q] => :m1stg_sign2
  port :se => [:i_m1stg_sign2, :se]
  port :i_m1stg_sign2_si => [:i_m1stg_sign2, :si]

  instance :i_m2stg_sign1, DffeS113, SIZE: 1
  port :m1stg_sign1 => [:i_m2stg_sign1, :din]
  port :m6stg_step => [:i_m2stg_sign1, :en]
  port :rclk => [:i_m2stg_sign1, :clk]
  port [:i_m2stg_sign1, :q] => :m2stg_sign1
  port :se => [:i_m2stg_sign1, :se]
  port :i_m2stg_sign1_si => [:i_m2stg_sign1, :si]

  instance :i_m2stg_sign2, DffeS113, SIZE: 1
  port :m1stg_sign2 => [:i_m2stg_sign2, :din]
  port :m6stg_step => [:i_m2stg_sign2, :en]
  port :rclk => [:i_m2stg_sign2, :clk]
  port [:i_m2stg_sign2, :q] => :m2stg_sign2
  port :se => [:i_m2stg_sign2, :se]
  port :i_m2stg_sign2_si => [:i_m2stg_sign2, :si]

  instance :i_m2stg_of_mask, DffeS113, SIZE: 1
  port :m1stg_of_mask => [:i_m2stg_of_mask, :din]
  port :m6stg_step => [:i_m2stg_of_mask, :en]
  port :rclk => [:i_m2stg_of_mask, :clk]
  port [:i_m2stg_of_mask, :q] => :m2stg_of_mask
  port :se => [:i_m2stg_of_mask, :se]
  port :i_m2stg_of_mask_si => [:i_m2stg_of_mask, :si]

  instance :i_m3astg_sign, DffeS113, SIZE: 1
  port :m2stg_sign => [:i_m3astg_sign, :din]
  port :m6stg_step => [:i_m3astg_sign, :en]
  port :rclk => [:i_m3astg_sign, :clk]
  port [:i_m3astg_sign, :q] => :m3astg_sign
  port :se => [:i_m3astg_sign, :se]
  port :i_m3astg_sign_si => [:i_m3astg_sign, :si]

  instance :i_m3astg_nv, DffeS113, SIZE: 1
  port :m2stg_nv => [:i_m3astg_nv, :din]
  port :m6stg_step => [:i_m3astg_nv, :en]
  port :rclk => [:i_m3astg_nv, :clk]
  port [:i_m3astg_nv, :q] => :m3astg_nv
  port :se => [:i_m3astg_nv, :se]
  port :i_m3astg_nv_si => [:i_m3astg_nv, :si]

  instance :i_m3astg_of_mask, DffeS113, SIZE: 1
  port :m2stg_of_mask => [:i_m3astg_of_mask, :din]
  port :m6stg_step => [:i_m3astg_of_mask, :en]
  port :rclk => [:i_m3astg_of_mask, :clk]
  port [:i_m3astg_of_mask, :q] => :m3astg_of_mask
  port :se => [:i_m3astg_of_mask, :se]
  port :i_m3astg_of_mask_si => [:i_m3astg_of_mask, :si]

  instance :i_m3bstg_sign, DffeS113, SIZE: 1
  port :m3astg_sign => [:i_m3bstg_sign, :din]
  port :m6stg_step => [:i_m3bstg_sign, :en]
  port :rclk => [:i_m3bstg_sign, :clk]
  port [:i_m3bstg_sign, :q] => :m3bstg_sign
  port :se => [:i_m3bstg_sign, :se]
  port :i_m3bstg_sign_si => [:i_m3bstg_sign, :si]

  instance :i_m3bstg_nv, DffeS113, SIZE: 1
  port :m3astg_nv => [:i_m3bstg_nv, :din]
  port :m6stg_step => [:i_m3bstg_nv, :en]
  port :rclk => [:i_m3bstg_nv, :clk]
  port [:i_m3bstg_nv, :q] => :m3bstg_nv
  port :se => [:i_m3bstg_nv, :se]
  port :i_m3bstg_nv_si => [:i_m3bstg_nv, :si]

  instance :i_m3bstg_of_mask, DffeS113, SIZE: 1
  port :m3astg_of_mask => [:i_m3bstg_of_mask, :din]
  port :m6stg_step => [:i_m3bstg_of_mask, :en]
  port :rclk => [:i_m3bstg_of_mask, :clk]
  port [:i_m3bstg_of_mask, :q] => :m3bstg_of_mask
  port :se => [:i_m3bstg_of_mask, :se]
  port :i_m3bstg_of_mask_si => [:i_m3bstg_of_mask, :si]

  instance :i_m3stg_sign, DffeS113, SIZE: 1
  port :m3bstg_sign => [:i_m3stg_sign, :din]
  port :m6stg_step => [:i_m3stg_sign, :en]
  port :rclk => [:i_m3stg_sign, :clk]
  port [:i_m3stg_sign, :q] => :m3stg_sign
  port :se => [:i_m3stg_sign, :se]
  port :i_m3stg_sign_si => [:i_m3stg_sign, :si]

  instance :i_m3stg_nv, DffeS113, SIZE: 1
  port :m3bstg_nv => [:i_m3stg_nv, :din]
  port :m6stg_step => [:i_m3stg_nv, :en]
  port :rclk => [:i_m3stg_nv, :clk]
  port [:i_m3stg_nv, :q] => :m3stg_nv
  port :se => [:i_m3stg_nv, :se]
  port :i_m3stg_nv_si => [:i_m3stg_nv, :si]

  instance :i_m3stg_of_mask, DffeS113, SIZE: 1
  port :m3bstg_of_mask => [:i_m3stg_of_mask, :din]
  port :m6stg_step => [:i_m3stg_of_mask, :en]
  port :rclk => [:i_m3stg_of_mask, :clk]
  port [:i_m3stg_of_mask, :q] => :m3stg_of_mask
  port :se => [:i_m3stg_of_mask, :se]
  port :i_m3stg_of_mask_si => [:i_m3stg_of_mask, :si]

  instance :i_m4stg_sign, DffeS113, SIZE: 1
  port :m3stg_sign => [:i_m4stg_sign, :din]
  port :m6stg_step => [:i_m4stg_sign, :en]
  port :rclk => [:i_m4stg_sign, :clk]
  port [:i_m4stg_sign, :q] => :m4stg_sign
  port :se => [:i_m4stg_sign, :se]
  port :i_m4stg_sign_si => [:i_m4stg_sign, :si]

  instance :i_m4stg_nv, DffeS113, SIZE: 1
  port :m3stg_nv => [:i_m4stg_nv, :din]
  port :m6stg_step => [:i_m4stg_nv, :en]
  port :rclk => [:i_m4stg_nv, :clk]
  port [:i_m4stg_nv, :q] => :m4stg_nv
  port :se => [:i_m4stg_nv, :se]
  port :i_m4stg_nv_si => [:i_m4stg_nv, :si]

  instance :i_m4stg_of_mask, DffeS113, SIZE: 1
  port :m3stg_of_mask => [:i_m4stg_of_mask, :din]
  port :m6stg_step => [:i_m4stg_of_mask, :en]
  port :rclk => [:i_m4stg_of_mask, :clk]
  port [:i_m4stg_of_mask, :q] => :m4stg_of_mask
  port :se => [:i_m4stg_of_mask, :se]
  port :i_m4stg_of_mask_si => [:i_m4stg_of_mask, :si]

  instance :i_m5stg_sign, DffeS113, SIZE: 1
  port :m4stg_sign => [:i_m5stg_sign, :din]
  port :m6stg_step => [:i_m5stg_sign, :en]
  port :rclk => [:i_m5stg_sign, :clk]
  port [:i_m5stg_sign, :q] => :m5stg_sign
  port :se => [:i_m5stg_sign, :se]
  port :i_m5stg_sign_si => [:i_m5stg_sign, :si]

  instance :i_m5stg_nv, DffeS113, SIZE: 1
  port :m4stg_nv => [:i_m5stg_nv, :din]
  port :m6stg_step => [:i_m5stg_nv, :en]
  port :rclk => [:i_m5stg_nv, :clk]
  port [:i_m5stg_nv, :q] => :m5stg_nv
  port :se => [:i_m5stg_nv, :se]
  port :i_m5stg_nv_si => [:i_m5stg_nv, :si]

  instance :i_m5stg_of_mask, DffeS113, SIZE: 1
  port :m4stg_of_mask => [:i_m5stg_of_mask, :din]
  port :m6stg_step => [:i_m5stg_of_mask, :en]
  port :rclk => [:i_m5stg_of_mask, :clk]
  port [:i_m5stg_of_mask, :q] => :m5stg_of_mask
  port :se => [:i_m5stg_of_mask, :se]
  port :i_m5stg_of_mask_si => [:i_m5stg_of_mask, :si]

  instance :i_mul_sign_out, DffeS113, SIZE: 1
  port :m5stg_sign => [:i_mul_sign_out, :din]
  port :m6stg_step => [:i_mul_sign_out, :en]
  port :rclk => [:i_mul_sign_out, :clk]
  port [:i_mul_sign_out, :q] => :mul_sign_out
  port :se => [:i_mul_sign_out, :se]
  port :i_mul_sign_out_si => [:i_mul_sign_out, :si]

  instance :i_mul_nv_out, DffeS113, SIZE: 1
  port :m5stg_nv => [:i_mul_nv_out, :din]
  port :m6stg_step => [:i_mul_nv_out, :en]
  port :rclk => [:i_mul_nv_out, :clk]
  port [:i_mul_nv_out, :q] => :mul_nv_out
  port :se => [:i_mul_nv_out, :se]
  port :i_mul_nv_out_si => [:i_mul_nv_out, :si]

  instance :i_mul_of_out_tmp1, DffeS113, SIZE: 1
  port :mul_of_out_tmp1_in => [:i_mul_of_out_tmp1, :din]
  port :m6stg_step => [:i_mul_of_out_tmp1, :en]
  port :rclk => [:i_mul_of_out_tmp1, :clk]
  port [:i_mul_of_out_tmp1, :q] => :mul_of_out_tmp1
  port :se => [:i_mul_of_out_tmp1, :se]
  port :i_mul_of_out_tmp1_si => [:i_mul_of_out_tmp1, :si]

  instance :i_mul_of_out_tmp2, DffeS113, SIZE: 1
  port :m5stg_in_of => [:i_mul_of_out_tmp2, :din]
  port :m6stg_step => [:i_mul_of_out_tmp2, :en]
  port :rclk => [:i_mul_of_out_tmp2, :clk]
  port [:i_mul_of_out_tmp2, :q] => :mul_of_out_tmp2
  port :se => [:i_mul_of_out_tmp2, :se]
  port :i_mul_of_out_tmp2_si => [:i_mul_of_out_tmp2, :si]

  instance :i_mul_of_out_cout, DffeS113, SIZE: 1
  port :m5stg_fracadd_cout => [:i_mul_of_out_cout, :din]
  port :m6stg_step => [:i_mul_of_out_cout, :en]
  port :rclk => [:i_mul_of_out_cout, :clk]
  port [:i_mul_of_out_cout, :q] => :mul_of_out_cout
  port :se => [:i_mul_of_out_cout, :se]
  port :i_mul_of_out_cout_si => [:i_mul_of_out_cout, :si]

  instance :i_mul_uf_out, DffeS113, SIZE: 1
  port :mul_uf_out_in => [:i_mul_uf_out, :din]
  port :m6stg_step => [:i_mul_uf_out, :en]
  port :rclk => [:i_mul_uf_out, :clk]
  port [:i_mul_uf_out, :q] => :mul_uf_out
  port :se => [:i_mul_uf_out, :se]
  port :i_mul_uf_out_si => [:i_mul_uf_out, :si]

  instance :i_mul_nx_out, DffeS113, SIZE: 1
  port :mul_nx_out_in => [:i_mul_nx_out, :din]
  port :m6stg_step => [:i_mul_nx_out, :en]
  port :rclk => [:i_mul_nx_out, :clk]
  port [:i_mul_nx_out, :q] => :mul_nx_out
  port :se => [:i_mul_nx_out, :se]
  port :i_mul_nx_out_si => [:i_mul_nx_out, :si]

  instance :i_m2stg_ld0_1, DffeS293, SIZE: 6
  port :m2stg_ld0_1_in => [:i_m2stg_ld0_1, :din]
  port :m6stg_step => [:i_m2stg_ld0_1, :en]
  port :rclk => [:i_m2stg_ld0_1, :clk]
  port [:i_m2stg_ld0_1, :q] => :i_m2stg_ld0_1_q
  port :se => [:i_m2stg_ld0_1, :se]
  port :i_m2stg_ld0_1_si => [:i_m2stg_ld0_1, :si]

  instance :i_m2stg_ld0_2, DffeS293, SIZE: 6
  port :m2stg_ld0_2_in => [:i_m2stg_ld0_2, :din]
  port :m6stg_step => [:i_m2stg_ld0_2, :en]
  port :rclk => [:i_m2stg_ld0_2, :clk]
  port [:i_m2stg_ld0_2, :q] => :i_m2stg_ld0_2_q
  port :se => [:i_m2stg_ld0_2, :se]
  port :i_m2stg_ld0_2_si => [:i_m2stg_ld0_2, :si]

  instance :i_m3astg_ld0_inv, DffeS168, SIZE: 7
  port :m2stg_ld0_inv => [:i_m3astg_ld0_inv, :din]
  port :m6stg_step => [:i_m3astg_ld0_inv, :en]
  port :rclk => [:i_m3astg_ld0_inv, :clk]
  port [:i_m3astg_ld0_inv, :q] => :i_m3astg_ld0_inv_q
  port :se => [:i_m3astg_ld0_inv, :se]
  port :i_m3astg_ld0_inv_si => [:i_m3astg_ld0_inv, :si]

  instance :i_m3bstg_ld0_inv, DffeS168, SIZE: 7
  port :m3astg_ld0_inv => [:i_m3bstg_ld0_inv, :din]
  port :m6stg_step => [:i_m3bstg_ld0_inv, :en]
  port :rclk => [:i_m3bstg_ld0_inv, :clk]
  port [:i_m3bstg_ld0_inv, :q] => :i_m3bstg_ld0_inv_q
  port :se => [:i_m3bstg_ld0_inv, :se]
  port :i_m3bstg_ld0_inv_si => [:i_m3bstg_ld0_inv, :si]

  instance :i_m4stg_expadd_eq_0, DffeS113, SIZE: 1
  port :m3stg_expadd_eq_0 => [:i_m4stg_expadd_eq_0, :din]
  port :m6stg_step => [:i_m4stg_expadd_eq_0, :en]
  port :rclk => [:i_m4stg_expadd_eq_0, :clk]
  port [:i_m4stg_expadd_eq_0, :q] => :m4stg_expadd_eq_0
  port :se => [:i_m4stg_expadd_eq_0, :se]
  port :i_m4stg_expadd_eq_0_si => [:i_m4stg_expadd_eq_0, :si]

  instance :i_m4stg_right_shift, DffeS113, SIZE: 1
  port :m4stg_right_shift_in => [:i_m4stg_right_shift, :din]
  port :m6stg_step => [:i_m4stg_right_shift, :en]
  port :rclk => [:i_m4stg_right_shift, :clk]
  port [:i_m4stg_right_shift, :q] => :m4stg_right_shift
  port :se => [:i_m4stg_right_shift, :se]
  port :i_m4stg_right_shift_si => [:i_m4stg_right_shift, :si]

  behavior do
    reset <= (~mul_ctl_rst_l)
    mula_rst_l <= mul_ctl_rst_l
    m1stg_denorm_sng_in1 <= (mul_exp_in1_exp_eq_0 & m1stg_sngopa[0])
    m1stg_denorm_dbl_in1 <= (mul_exp_in1_exp_eq_0 & m1stg_dblopa[0])
    m1stg_denorm_sng_in2 <= (mul_exp_in2_exp_eq_0 & m1stg_sngopa[0])
    m1stg_denorm_dbl_in2 <= (mul_exp_in2_exp_eq_0 & m1stg_dblopa[0])
    m1stg_denorm_in1 <= (m1stg_denorm_sng_in1 | m1stg_denorm_dbl_in1)
    m1stg_denorm_in2 <= (m1stg_denorm_sng_in2 | m1stg_denorm_dbl_in2)
    m1stg_norm_sng_in1 <= ((~mul_exp_in1_exp_eq_0) & m1stg_sngopa[0])
    m1stg_norm_dbl_in1 <= ((~mul_exp_in1_exp_eq_0) & m1stg_dblopa[0])
    m1stg_norm_sng_in2 <= ((~mul_exp_in2_exp_eq_0) & m1stg_sngopa[0])
    m1stg_norm_dbl_in2 <= ((~mul_exp_in2_exp_eq_0) & m1stg_dblopa[0])
    m1stg_snan_sng_in1 <= ((((~mul_exp_in1_exp_neq_ffs) & (~mul_frac_in1_54)) & mul_frac_in1_53_32_neq_0) & m1stg_sngopa[1])
    m1stg_snan_dbl_in1 <= ((((~mul_exp_in1_exp_neq_ffs) & (~mul_frac_in1_51)) & mul_frac_in1_50_0_neq_0) & m1stg_dblopa[1])
    m1stg_snan_sng_in2 <= ((((~mul_exp_in2_exp_neq_ffs) & (~mul_frac_in2_54)) & mul_frac_in2_53_32_neq_0) & m1stg_sngopa[1])
    m1stg_snan_dbl_in2 <= ((((~mul_exp_in2_exp_neq_ffs) & (~mul_frac_in2_51)) & mul_frac_in2_50_0_neq_0) & m1stg_dblopa[1])
    m1stg_qnan_sng_in1 <= (((~mul_exp_in1_exp_neq_ffs) & mul_frac_in1_54) & m1stg_sngopa[1])
    m1stg_qnan_dbl_in1 <= (((~mul_exp_in1_exp_neq_ffs) & mul_frac_in1_51) & m1stg_dblopa[1])
    m1stg_qnan_sng_in2 <= (((~mul_exp_in2_exp_neq_ffs) & mul_frac_in2_54) & m1stg_sngopa[1])
    m1stg_qnan_dbl_in2 <= (((~mul_exp_in2_exp_neq_ffs) & mul_frac_in2_51) & m1stg_dblopa[1])
    m1stg_snan_in1 <= (m1stg_snan_sng_in1 | m1stg_snan_dbl_in1)
    m1stg_snan_in2 <= (m1stg_snan_sng_in2 | m1stg_snan_dbl_in2)
    m1stg_qnan_in1 <= (m1stg_qnan_sng_in1 | m1stg_qnan_dbl_in1)
    m1stg_qnan_in2 <= (m1stg_qnan_sng_in2 | m1stg_qnan_dbl_in2)
    m1stg_nan_sng_in1 <= (((~mul_exp_in1_exp_neq_ffs) & (mul_frac_in1_54 | mul_frac_in1_53_32_neq_0)) & m1stg_sngopa[2])
    m1stg_nan_dbl_in1 <= (((~mul_exp_in1_exp_neq_ffs) & (mul_frac_in1_51 | mul_frac_in1_50_0_neq_0)) & m1stg_dblopa[2])
    m1stg_nan_sng_in2 <= (((~mul_exp_in2_exp_neq_ffs) & (mul_frac_in2_54 | mul_frac_in2_53_32_neq_0)) & m1stg_sngopa[2])
    m1stg_nan_dbl_in2 <= (((~mul_exp_in2_exp_neq_ffs) & (mul_frac_in2_51 | mul_frac_in2_50_0_neq_0)) & m1stg_dblopa[2])
    m1stg_nan_in1 <= (m1stg_nan_sng_in1 | m1stg_nan_dbl_in1)
    m1stg_nan_in2 <= (m1stg_nan_sng_in2 | m1stg_nan_dbl_in2)
    m1stg_inf_sng_in1 <= ((((~mul_exp_in1_exp_neq_ffs) & (~mul_frac_in1_54)) & (~mul_frac_in1_53_32_neq_0)) & m1stg_sngopa[2])
    m1stg_inf_dbl_in1 <= ((((~mul_exp_in1_exp_neq_ffs) & (~mul_frac_in1_51)) & (~mul_frac_in1_50_0_neq_0)) & m1stg_dblopa[2])
    m1stg_inf_sng_in2 <= ((((~mul_exp_in2_exp_neq_ffs) & (~mul_frac_in2_54)) & (~mul_frac_in2_53_32_neq_0)) & m1stg_sngopa[2])
    m1stg_inf_dbl_in2 <= ((((~mul_exp_in2_exp_neq_ffs) & (~mul_frac_in2_51)) & (~mul_frac_in2_50_0_neq_0)) & m1stg_dblopa[2])
    m1stg_inf_in1 <= (m1stg_inf_sng_in1 | m1stg_inf_dbl_in1)
    m1stg_inf_in2 <= (m1stg_inf_sng_in2 | m1stg_inf_dbl_in2)
    m1stg_inf_in <= (m1stg_inf_in1 | m1stg_inf_in2)
    m1stg_infnan_sng_in1 <= ((~mul_exp_in1_exp_neq_ffs) & m1stg_sngopa[3])
    m1stg_infnan_dbl_in1 <= ((~mul_exp_in1_exp_neq_ffs) & m1stg_dblopa[3])
    m1stg_infnan_sng_in2 <= ((~mul_exp_in2_exp_neq_ffs) & m1stg_sngopa[3])
    m1stg_infnan_dbl_in2 <= ((~mul_exp_in2_exp_neq_ffs) & m1stg_dblopa[3])
    m1stg_infnan_in1 <= (m1stg_infnan_sng_in1 | m1stg_infnan_dbl_in1)
    m1stg_infnan_in2 <= (m1stg_infnan_sng_in2 | m1stg_infnan_dbl_in2)
    m1stg_infnan_in <= (m1stg_infnan_in1 | m1stg_infnan_in2)
    m1stg_zero_in1 <= ((mul_exp_in1_exp_eq_0 & (~mul_frac_in1_53_0_neq_0)) & (~mul_frac_in1_54))
    m1stg_zero_in2 <= ((mul_exp_in2_exp_eq_0 & (~mul_frac_in2_53_0_neq_0)) & (~mul_frac_in2_54))
    m1stg_zero_in <= (m1stg_zero_in1 | m1stg_zero_in2)
    m1stg_step <= (m6stg_stepa & (~m1stg_mul))
    m1stg_op_in <= (((m1stg_step & (~reset)).replicate(8) & (inq_op & inq_mul.replicate(8))) | (((~m6stg_step) & (~reset)).replicate(8) & m1stg_op))
    m1stg_mul_in <= (((m1stg_step & (~reset)) & inq_mul) | (((~m6stg_step) & (~reset)) & m1stg_mul))
    m1stg_dblop_inv_in <= (~inq_op[1])
    m1stg_fmul <= (((m1stg_op == lit(73, width: 8)) | (m1stg_op == lit(74, width: 8))) | (m1stg_op == lit(105, width: 8)))
    m1stg_fmul_dbl_dst <= ((m1stg_op == lit(74, width: 8)) | (m1stg_op == lit(105, width: 8)))
    m1stg_fmuls <= (m1stg_op == lit(73, width: 8))
    m1stg_fmuld <= (m1stg_op == lit(74, width: 8))
    m1stg_fsmuld <= (m1stg_op == lit(105, width: 8))
    m1stg_opdec <= cat(m1stg_fmul, m1stg_fmul_dbl_dst, m1stg_fmuls, m1stg_fmuld, m1stg_fsmuld)
    m2stg_fmul <= m2stg_opdec[4]
    m2stg_fmuls <= m2stg_opdec[2]
    m2stg_fmuld <= m2stg_opdec[1]
    m2stg_fsmuld <= m2stg_opdec[0]
    m3stg_fmul <= m3stg_opdec[3]
    m4stg_fmul <= m4stg_opdec[3]
    m4stg_fmuld <= m4stg_opdec[0]
    m5stg_fmul <= m5stg_opdec[3]
    m5stg_fmuls <= m5stg_opdec[1]
    m5stg_fmuld <= m5stg_opdec[0]
    m6stg_fmul_in <= (((m6stg_stepa & (~reset)) & m5stg_fmul) | (((~m6stg_stepa) & (~reset)) & m6stg_fmul))
    _m6stg_id_in_1 = cat(
      (m5stg_id[4..2] == lit(7, width: 3)), (m5stg_id[4..2] == lit(6, width: 3)),
      (m5stg_id[4..2] == lit(5, width: 3)), (m5stg_id[4..2] == lit(4, width: 3)),
      (m5stg_id[4..2] == lit(3, width: 3)), (m5stg_id[4..2] == lit(2, width: 3)),
      (m5stg_id[4..2] == lit(1, width: 3)), (m5stg_id[4..2] == lit(0, width: 3)), m5stg_id[1..0]
    )
    m6stg_id_in <= ((m6stg_stepa.replicate(10) & _m6stg_id_in_1) | ((~m6stg_stepa).replicate(10) & m6stg_id))
    m6stg_fmul <= m6stg_opdec[2]
    m6stg_fmul_dbl_dst <= m6stg_opdec[1]
    m6stg_fmuls <= m6stg_opdec[0]
    m6stg_hold <= (m6stg_fmul & (~mul_dest_rdy))
    m6stg_holda <= (m6stg_fmul & (~mul_dest_rdya))
    m6stg_step <= (~m6stg_hold)
    m6stg_stepa <= (~m6stg_holda)
    _mul_pipe_active_in_2 = ((((((m1stg_fmul | m2stg_fmul) | m3astg_opdec[3]) | m3bstg_opdec[3]) | m3stg_fmul) | m4stg_fmul) | m5stg_fmul)
    mul_pipe_active_in <= (_mul_pipe_active_in_2 | m6stg_fmul)
    m1stg_of_mask <= (~m1stg_infnan_in)
    _m2stg_sign_3 = ((m2stg_sign2 & (~(m2stg_snan_in1 & (~m2stg_snan_in2)))) & (~(m2stg_qnan_in1 & (~m2stg_nan_in2))))
    m2stg_sign <= ((((m2stg_sign1 & (~m2stg_snan_in2)) & (~(m2stg_qnan_in2 & (~m2stg_snan_in1)))) ^ _m2stg_sign_3) & (~(m2stg_inf_in & m2stg_zero_in)))
    m2stg_nv <= (((m2stg_snan_in1 | m2stg_snan_in2) | (m2stg_zero_in1 & m2stg_inf_in2)) | (m2stg_inf_in1 & m2stg_zero_in2))
    _m5stg_in_of_4 = ((((~m5stg_exp[12]) & m5stg_fmuld) & (m5stg_exp[11] | reduce_and(m5stg_exp[10..0]))) & m5stg_of_mask)
    _m5stg_in_of_5 = (((~m5stg_exp[12]) & m5stg_fmuls) & (reduce_or(m5stg_exp[11..8]) | reduce_and(m5stg_exp[7..0])))
    m5stg_in_of <= (_m5stg_in_of_4 | (_m5stg_in_of_5 & m5stg_of_mask))
    _mul_of_out_tmp1_in_6 = (((((~m5stg_exp[12]) & m5stg_fmuld) & reduce_and(m5stg_exp[10..1])) & m5stg_rndup) & m5stg_of_mask)
    _mul_of_out_tmp1_in_7 = (((((~m5stg_exp[12]) & m5stg_fmuls) & reduce_and(m5stg_exp[7..1])) & m5stg_rndup) & m5stg_of_mask)
    mul_of_out_tmp1_in <= (_mul_of_out_tmp1_in_6 | _mul_of_out_tmp1_in_7)
    mul_of_out <= (mul_of_out_tmp2 | (mul_of_out_tmp1 & mul_of_out_cout))
    mul_uf_out_in <= ((m5stg_exp[12] | (~reduce_or(m5stg_exp[11..0]))) & m5stg_frac_neq_0)
    mul_nx_out_in <= ((m5stg_fmuld & m5stg_frac_dbl_nx) | (m5stg_fmuls & m5stg_frac_sng_nx))
    mul_exc_out <= cat(mul_nv_out, mul_of_out, mul_uf_out, lit(0, width: 1), (mul_nx_out | mul_of_out))
    _m2stg_frac1_dbl_norm_8 = ((~(m1stg_infnan_dbl_in1 | m1stg_infnan_dbl_in2)) | (m1stg_snan_dbl_in1 & (~m1stg_snan_dbl_in2)))
    m2stg_frac1_dbl_norm <= (m1stg_norm_dbl_in1 & (_m2stg_frac1_dbl_norm_8 | (m1stg_qnan_dbl_in1 & (~m1stg_nan_dbl_in2))))
    m2stg_frac1_dbl_dnrm <= (m1stg_denorm_dbl_in1 & (~(m1stg_infnan_dbl_in1 | m1stg_infnan_dbl_in2)))
    _m2stg_frac1_sng_norm_9 = ((~(m1stg_infnan_sng_in1 | m1stg_infnan_sng_in2)) | (m1stg_snan_sng_in1 & (~m1stg_snan_sng_in2)))
    m2stg_frac1_sng_norm <= (m1stg_norm_sng_in1 & (_m2stg_frac1_sng_norm_9 | (m1stg_qnan_sng_in1 & (~m1stg_nan_sng_in2))))
    m2stg_frac1_sng_dnrm <= (m1stg_denorm_sng_in1 & (~(m1stg_infnan_sng_in1 | m1stg_infnan_sng_in2)))
    m2stg_frac1_inf <= ((((m1stg_inf_in & (~m1stg_nan_in1)) & (~m1stg_nan_in2)) | m1stg_snan_in2) | (m1stg_qnan_in2 & (~m1stg_snan_in1)))
    _m2stg_frac2_dbl_norm_10 = (((~(m1stg_infnan_dbl_in1 | m1stg_infnan_dbl_in2)) | m1stg_snan_dbl_in2) | (m1stg_qnan_dbl_in2 & (~m1stg_snan_dbl_in1)))
    m2stg_frac2_dbl_norm <= (m1stg_norm_dbl_in2 & _m2stg_frac2_dbl_norm_10)
    m2stg_frac2_dbl_dnrm <= (m1stg_denorm_dbl_in2 & (~(m1stg_infnan_dbl_in1 | m1stg_infnan_dbl_in2)))
    _m2stg_frac2_sng_norm_11 = (((~(m1stg_infnan_sng_in1 | m1stg_infnan_sng_in2)) | m1stg_snan_sng_in2) | (m1stg_qnan_sng_in2 & (~m1stg_snan_sng_in1)))
    m2stg_frac2_sng_norm <= (m1stg_norm_sng_in2 & _m2stg_frac2_sng_norm_11)
    m2stg_frac2_sng_dnrm <= (m1stg_denorm_sng_in2 & (~(m1stg_infnan_sng_in1 | m1stg_infnan_sng_in2)))
    m2stg_frac2_inf <= ((((m1stg_inf_in & (~m1stg_nan_in1)) & (~m1stg_nan_in2)) | (m1stg_snan_in1 & (~m1stg_snan_in2))) | (m1stg_qnan_in1 & (~m1stg_nan_in2)))
    m1stg_inf_zero_in <= ((m1stg_inf_in1 & m1stg_zero_in2) | (m1stg_zero_in1 & m1stg_inf_in2))
    m1stg_inf_zero_in_dbl <= (((m1stg_inf_in1 & m1stg_zero_in2) | (m1stg_zero_in1 & m1stg_inf_in2)) & m1stg_fmul_dbl_dst)
    m2stg_ld0_1_in <= ((m1stg_denorm_in1 & (~m1stg_infnan_in)).replicate(6) & m1stg_ld0_1)
    m2stg_ld0_2_in <= ((m1stg_denorm_in2 & (~m1stg_infnan_in)).replicate(6) & m1stg_ld0_2)
    m2stg_exp_expadd <= ((~m1stg_infnan_in) & (~m1stg_zero_in))
    m2stg_exp_0bff <= (m1stg_fmuld & m1stg_infnan_in)
    m2stg_exp_017f <= (m1stg_fmuls & m1stg_infnan_in)
    m2stg_exp_04ff <= (m1stg_fsmuld & m1stg_infnan_in)
    m2stg_exp_zero <= (m1stg_zero_in & (~m1stg_infnan_in))
    m2stg_ld0 <= (cat(lit(0, width: 1), m2stg_ld0_1) + cat(lit(0, width: 1), m2stg_ld0_2)).resize(7)
    m2stg_ld0_inv <= (~m2stg_ld0)
    m3stg_exp_lte_0 <= ((~reduce_or(m3stg_exp[11..0])) | m3stg_exp[12])
    m4stg_right_shift_in <= ((~m3stg_expadd_lte_0_inv) & m3stg_exp_lte_0)
    m3stg_exp_minus1 <= (m3stg_exp[5..0] + lit(63, width: 6)).resize(6)
    m3stg_exp_inv_plus2 <= ((~m3stg_exp[5..0]) + lit(2, width: 6)).resize(6)
    m3stg_exp_lt_neg57 <= (((~reduce_and(m3stg_exp[11..6])) | (~reduce_or(m3stg_exp[5..3]))) & m3stg_exp[12])
    _m4stg_sh_cnt_in_12 = ((((~m3stg_expadd_lte_0_inv) & m3stg_exp_lte_0) & m3stg_exp_lt_neg57).replicate(6) & lit(57, width: 6))
    _m4stg_sh_cnt_in_13 = ((((~m3stg_expadd_lte_0_inv) & (~m3stg_exp_lte_0)).replicate(6) & m3stg_exp_minus1) | _m4stg_sh_cnt_in_12)
    _m4stg_sh_cnt_in_14 = ((((~m3stg_expadd_lte_0_inv) & m3stg_exp_lte_0) & (~m3stg_exp_lt_neg57)).replicate(6) & m3stg_exp_inv_plus2)
    m4stg_sh_cnt_in <= ((_m4stg_sh_cnt_in_13 | _m4stg_sh_cnt_in_14) | (m3stg_expadd_lte_0_inv.replicate(6) & (~m3stg_ld0_inv)))
    m4stg_left_shift_step <= ((~m4stg_right_shift) & m6stg_step)
    m4stg_right_shift_step <= (m4stg_right_shift & m6stg_step)
    m4stg_inc_exp_54 <= ((~reduce_or(m4stg_exp)) & (~m4stg_right_shift))
    m4stg_inc_exp_55 <= (~m4stg_right_shift)
    m4stg_inc_exp_105 <= ((m4stg_expadd_eq_0 & m4stg_right_shift) & m4stg_frac_105)
    _m5stg_rndup_15 = (((m5stg_rnd_mode == lit(2, width: 2)) & (~m5stg_sign)) & (m5stg_frac[2..0] != lit(0, width: 3)))
    _m5stg_rndup_16 = (_m5stg_rndup_15 | (((m5stg_rnd_mode == lit(3, width: 2)) & m5stg_sign) & (m5stg_frac[2..0] != lit(0, width: 3))))
    _m5stg_rndup_17 = (((m5stg_rnd_mode == lit(0, width: 2)) & m5stg_frac[2]) & ((m5stg_frac[1..0] != lit(0, width: 2)) | m5stg_frac[3]))
    _m5stg_rndup_18 = (((m5stg_rnd_mode == lit(2, width: 2)) & (~m5stg_sign)) & (m5stg_frac[31..0] != lit(0, width: 32)))
    _m5stg_rndup_19 = (((m5stg_rnd_mode == lit(3, width: 2)) & m5stg_sign) & (m5stg_frac[31..0] != lit(0, width: 32)))
    _m5stg_rndup_20 = (((m5stg_rnd_mode == lit(0, width: 2)) & m5stg_frac[31]) & ((m5stg_frac[30..0] != lit(0, width: 31)) | m5stg_frac[32]))
    m5stg_rndup <= (((_m5stg_rndup_16 | _m5stg_rndup_17) & m5stg_fmuld) | (((_m5stg_rndup_18 | _m5stg_rndup_19) | _m5stg_rndup_20) & m5stg_fmuls))
    m5stg_to_0 <= (((m5stg_rnd_mode == lit(1, width: 2)) | ((m5stg_rnd_mode == lit(2, width: 2)) & m5stg_sign)) | ((m5stg_rnd_mode == lit(3, width: 2)) & (~m5stg_sign)))
    m5stg_to_0_inv <= (~m5stg_to_0)
    mul_frac_out_fracadd <= (m5stg_rndup & (~m5stg_in_of))
    mul_frac_out_frac <= ((~m5stg_rndup) & (~m5stg_in_of))
    mul_exp_out_exp_plus1 <= (m5stg_rndup & (~m5stg_in_of))
    mul_exp_out_exp <= ((~m5stg_rndup) & (~m5stg_in_of))
    dffrl_mul_ctl_si <= lit(0, width: 1)
    i_mul_frac_in1_51_si <= lit(0, width: 1)
    i_mul_frac_in1_54_si <= lit(0, width: 1)
    i_mul_frac_in1_53_0_neq_0_si <= lit(0, width: 1)
    i_mul_frac_in1_50_0_neq_0_si <= lit(0, width: 1)
    i_mul_frac_in1_53_32_neq_0_si <= lit(0, width: 1)
    i_mul_exp_in1_exp_eq_0_si <= lit(0, width: 1)
    i_mul_exp_in1_exp_neq_ffs_si <= lit(0, width: 1)
    i_mul_frac_in2_51_si <= lit(0, width: 1)
    i_mul_frac_in2_54_si <= lit(0, width: 1)
    i_mul_frac_in2_53_0_neq_0_si <= lit(0, width: 1)
    i_mul_frac_in2_50_0_neq_0_si <= lit(0, width: 1)
    i_mul_frac_in2_53_32_neq_0_si <= lit(0, width: 1)
    i_mul_exp_in2_exp_eq_0_si <= lit(0, width: 1)
    i_mul_exp_in2_exp_neq_ffs_si <= lit(0, width: 1)
    i_m2stg_snan_in1_si <= lit(0, width: 1)
    i_m2stg_snan_in2_si <= lit(0, width: 1)
    i_m2stg_qnan_in1_si <= lit(0, width: 1)
    i_m2stg_qnan_in2_si <= lit(0, width: 1)
    i_m2stg_nan_in2_si <= lit(0, width: 1)
    i_m2stg_inf_in1_si <= lit(0, width: 1)
    i_m2stg_inf_in2_si <= lit(0, width: 1)
    i_m2stg_inf_in_si <= lit(0, width: 1)
    i_m2stg_zero_in1_si <= lit(0, width: 1)
    i_m2stg_zero_in2_si <= lit(0, width: 1)
    i_m2stg_zero_in_si <= lit(0, width: 1)
    m1stg_op <= i_m1stg_op_q
    i_m1stg_op_si <= lit(0, width: 8)
    i_m1stg_mul_si <= lit(0, width: 1)
    i_m1stg_sngop_din <= inq_op[0]
    i_m1stg_sngop_si <= lit(0, width: 1)
    i_m1stg_sngopa_din <= inq_op[0].replicate(4)
    m1stg_sngopa <= i_m1stg_sngopa_q
    i_m1stg_sngopa_si <= lit(0, width: 4)
    i_m1stg_dblop_din <= inq_op[1]
    i_m1stg_dblop_si <= lit(0, width: 1)
    i_m1stg_dblopa_din <= inq_op[1].replicate(4)
    m1stg_dblopa <= i_m1stg_dblopa_q
    i_m1stg_dblopa_si <= lit(0, width: 4)
    i_m1stg_dblop_inv_si <= lit(0, width: 1)
    m1stg_rnd_mode <= i_m1stg_rnd_mode_q
    i_m1stg_rnd_mode_si <= lit(0, width: 2)
    m1stg_id <= i_m1stg_id_q
    i_m1stg_id_si <= lit(0, width: 5)
    m2stg_opdec <= i_m2stg_opdec_q
    i_m2stg_opdec_si <= lit(0, width: 5)
    m2stg_rnd_mode <= i_m2stg_rnd_mode_q
    i_m2stg_rnd_mode_si <= lit(0, width: 2)
    m2stg_id <= i_m2stg_id_q
    i_m2stg_id_si <= lit(0, width: 5)
    i_m3astg_opdec_din <= m2stg_opdec[4..1]
    m3astg_opdec <= i_m3astg_opdec_q
    i_m3astg_opdec_si <= lit(0, width: 4)
    m3astg_rnd_mode <= i_m3astg_rnd_mode_q
    i_m3astg_rnd_mode_si <= lit(0, width: 2)
    m3astg_id <= i_m3astg_id_q
    i_m3astg_id_si <= lit(0, width: 5)
    m3bstg_opdec <= i_m3bstg_opdec_q
    i_m3bstg_opdec_si <= lit(0, width: 4)
    m3bstg_rnd_mode <= i_m3bstg_rnd_mode_q
    i_m3bstg_rnd_mode_si <= lit(0, width: 2)
    m3bstg_id <= i_m3bstg_id_q
    i_m3bstg_id_si <= lit(0, width: 5)
    m3stg_opdec <= i_m3stg_opdec_q
    i_m3stg_opdec_si <= lit(0, width: 4)
    m3stg_rnd_mode <= i_m3stg_rnd_mode_q
    i_m3stg_rnd_mode_si <= lit(0, width: 2)
    m3stg_id <= i_m3stg_id_q
    i_m3stg_id_si <= lit(0, width: 5)
    m4stg_opdec <= i_m4stg_opdec_q
    i_m4stg_opdec_si <= lit(0, width: 4)
    m4stg_rnd_mode <= i_m4stg_rnd_mode_q
    i_m4stg_rnd_mode_si <= lit(0, width: 2)
    m4stg_id <= i_m4stg_id_q
    i_m4stg_id_si <= lit(0, width: 5)
    m5stg_opdec <= i_m5stg_opdec_q
    i_m5stg_opdec_si <= lit(0, width: 4)
    m5stg_rnd_mode <= i_m5stg_rnd_mode_q
    i_m5stg_rnd_mode_si <= lit(0, width: 2)
    m5stg_id <= i_m5stg_id_q
    i_m5stg_id_si <= lit(0, width: 5)
    i_m5stg_fmulda_si <= lit(0, width: 1)
    i_m6stg_opdec_din <= m5stg_opdec[3..1]
    m6stg_opdec <= i_m6stg_opdec_q
    i_m6stg_opdec_si <= lit(0, width: 3)
    m6stg_id <= i_m6stg_id_q
    i_m6stg_id_si <= lit(0, width: 10)
    i_mul_pipe_active_en <= lit(1, width: 1)
    i_mul_pipe_active_si <= lit(0, width: 1)
    i_m1stg_sign1_si <= lit(0, width: 1)
    i_m1stg_sign2_si <= lit(0, width: 1)
    i_m2stg_sign1_si <= lit(0, width: 1)
    i_m2stg_sign2_si <= lit(0, width: 1)
    i_m2stg_of_mask_si <= lit(0, width: 1)
    i_m3astg_sign_si <= lit(0, width: 1)
    i_m3astg_nv_si <= lit(0, width: 1)
    i_m3astg_of_mask_si <= lit(0, width: 1)
    i_m3bstg_sign_si <= lit(0, width: 1)
    i_m3bstg_nv_si <= lit(0, width: 1)
    i_m3bstg_of_mask_si <= lit(0, width: 1)
    i_m3stg_sign_si <= lit(0, width: 1)
    i_m3stg_nv_si <= lit(0, width: 1)
    i_m3stg_of_mask_si <= lit(0, width: 1)
    i_m4stg_sign_si <= lit(0, width: 1)
    i_m4stg_nv_si <= lit(0, width: 1)
    i_m4stg_of_mask_si <= lit(0, width: 1)
    i_m5stg_sign_si <= lit(0, width: 1)
    i_m5stg_nv_si <= lit(0, width: 1)
    i_m5stg_of_mask_si <= lit(0, width: 1)
    i_mul_sign_out_si <= lit(0, width: 1)
    i_mul_nv_out_si <= lit(0, width: 1)
    i_mul_of_out_tmp1_si <= lit(0, width: 1)
    i_mul_of_out_tmp2_si <= lit(0, width: 1)
    i_mul_of_out_cout_si <= lit(0, width: 1)
    i_mul_uf_out_si <= lit(0, width: 1)
    i_mul_nx_out_si <= lit(0, width: 1)
    m2stg_ld0_1 <= i_m2stg_ld0_1_q
    i_m2stg_ld0_1_si <= lit(0, width: 6)
    m2stg_ld0_2 <= i_m2stg_ld0_2_q
    i_m2stg_ld0_2_si <= lit(0, width: 6)
    m3astg_ld0_inv <= i_m3astg_ld0_inv_q
    i_m3astg_ld0_inv_si <= lit(0, width: 7)
    m3bstg_ld0_inv <= i_m3bstg_ld0_inv_q
    i_m3bstg_ld0_inv_si <= lit(0, width: 7)
    i_m4stg_expadd_eq_0_si <= lit(0, width: 1)
    i_m4stg_right_shift_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end
