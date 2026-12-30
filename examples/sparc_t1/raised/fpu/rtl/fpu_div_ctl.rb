# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_div_ctl.v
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

# design/sys/iop/fpu/rtl/fpu_div_ctl.v:32 (fixed configuration)
class FpuDivCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_div_ctl"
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
  input :div_exp1, width: 13
  input :div_dest_rdy
  input :inq_rnd_mode, width: 2
  input :inq_id, width: 5
  input :inq_in1_63
  input :inq_in2_63
  input :inq_div
  input :div_exp_out, width: 13
  input :div_frac_add_52_inva
  input :div_frac_add_in1_neq_0
  input :div_frac_out_54
  input :d6stg_frac_0
  input :d6stg_frac_1
  input :d6stg_frac_2
  input :d6stg_frac_29
  input :d6stg_frac_30
  input :d6stg_frac_31
  input :div_frac_out_53
  input :div_expadd2_12
  input :arst_l
  input :grst_l
  input :rclk
  output :div_pipe_active
  output :d1stg_snan_sng_in1
  output :d1stg_snan_dbl_in1
  output :d1stg_snan_sng_in2
  output :d1stg_snan_dbl_in2
  output :d1stg_step
  output :d1stg_dblop
  output :d234stg_fdiv
  output :d3stg_fdiv
  output :d4stg_fdiv
  output :d5stg_fdiva
  output :d5stg_fdivb
  output :d5stg_fdivs
  output :d5stg_fdivd
  output :d6stg_fdiv
  output :d6stg_fdivs
  output :d6stg_fdivd
  output :d7stg_fdiv
  output :d7stg_fdivd
  output :d8stg_fdiv_in
  output :d8stg_fdivs
  output :d8stg_fdivd
  output :div_id_out_in, width: 10
  output :div_sign_out
  output :div_exc_out, width: 5
  output :div_norm_frac_in1_dbl_norm
  output :div_norm_frac_in1_dbl_dnrm
  output :div_norm_frac_in1_sng_norm
  output :div_norm_frac_in1_sng_dnrm
  output :div_norm_frac_in2_dbl_norm
  output :div_norm_frac_in2_dbl_dnrm
  output :div_norm_frac_in2_sng_norm
  output :div_norm_frac_in2_sng_dnrm
  output :div_norm_inf
  output :div_norm_qnan
  output :div_norm_zero
  output :div_frac_add_in2_load
  output :d6stg_frac_out_shl1
  output :d6stg_frac_out_nosh
  output :div_frac_add_in1_add
  output :div_frac_add_in1_load
  output :d7stg_rndup_inv
  output :d7stg_to_0
  output :d7stg_to_0_inv
  output :div_frac_out_add_in1
  output :div_frac_out_add
  output :div_frac_out_shl1_dbl
  output :div_frac_out_shl1_sng
  output :div_frac_out_of
  output :div_frac_out_load
  output :div_expadd1_in1_dbl
  output :div_expadd1_in1_sng
  output :div_expadd1_in2_exp_in2_dbl
  output :div_expadd1_in2_exp_in2_sng
  output :div_exp1_expadd1
  output :div_exp1_0835
  output :div_exp1_0118
  output :div_exp1_zero
  output :div_exp1_load
  output :div_expadd2_in1_exp_out
  output :div_expadd2_no_decr_inv
  output :div_expadd2_cin
  output :div_exp_out_expadd22_inv
  output :div_exp_out_expadd2
  output :div_exp_out_of
  output :div_exp_out_exp_out
  output :div_exp_out_load
  input :se
  input :si
  output :so

  wire :reset
  wire :div_frac_in1_51
  wire :div_frac_in1_54
  wire :div_frac_in1_53_0_neq_0
  wire :div_frac_in1_50_0_neq_0
  wire :div_frac_in1_53_32_neq_0
  wire :div_exp_in1_exp_eq_0
  wire :div_exp_in1_exp_neq_ffs
  wire :div_frac_in2_51
  wire :div_frac_in2_54
  wire :div_frac_in2_53_0_neq_0
  wire :div_frac_in2_50_0_neq_0
  wire :div_frac_in2_53_32_neq_0
  wire :div_exp_in2_exp_eq_0
  wire :div_exp_in2_exp_neq_ffs
  wire :d1stg_denorm_sng_in1
  wire :d1stg_denorm_dbl_in1
  wire :d1stg_denorm_sng_in2
  wire :d1stg_denorm_dbl_in2
  wire :d2stg_denorm_sng_in2
  wire :d2stg_denorm_dbl_in2
  wire :d1stg_norm_sng_in1
  wire :d1stg_norm_dbl_in1
  wire :d1stg_norm_sng_in2
  wire :d1stg_norm_dbl_in2
  wire :d2stg_norm_sng_in2
  wire :d2stg_norm_dbl_in2
  wire :d1stg_qnan_sng_in1
  wire :d1stg_qnan_dbl_in1
  wire :d1stg_qnan_sng_in2
  wire :d1stg_qnan_dbl_in2
  wire :d1stg_snan_in1
  wire :d1stg_snan_in2
  wire :d1stg_qnan_in1
  wire :d1stg_qnan_in2
  wire :d1stg_nan_sng_in1
  wire :d1stg_nan_dbl_in1
  wire :d1stg_nan_sng_in2
  wire :d1stg_nan_dbl_in2
  wire :d1stg_nan_in1
  wire :d1stg_nan_in2
  wire :d1stg_nan_in
  wire :d2stg_snan_in1
  wire :d2stg_snan_in2
  wire :d2stg_qnan_in1
  wire :d2stg_qnan_in2
  wire :d2stg_nan_in2
  wire :d2stg_nan_in
  wire :d1stg_inf_sng_in1
  wire :d1stg_inf_dbl_in1
  wire :d1stg_inf_sng_in2
  wire :d1stg_inf_dbl_in2
  wire :d1stg_inf_in1
  wire :d1stg_inf_in2
  wire :d1stg_inf_in
  wire :d1stg_2inf_in
  wire :d2stg_inf_in1
  wire :d2stg_inf_in2
  wire :d2stg_2inf_in
  wire :d1stg_infnan_sng_in1
  wire :d1stg_infnan_dbl_in1
  wire :d1stg_infnan_sng_in2
  wire :d1stg_infnan_dbl_in2
  wire :d1stg_infnan_in1
  wire :d1stg_infnan_in2
  wire :d1stg_infnan_in
  wire :d2stg_infnan_in1
  wire :d2stg_infnan_in2
  wire :d2stg_infnan_in
  wire :d1stg_zero_in1
  wire :d1stg_zero_in2
  wire :d1stg_zero_in
  wire :d1stg_2zero_in
  wire :d2stg_zero_in1
  wire :d2stg_zero_in2
  wire :d2stg_zero_in
  wire :d2stg_2zero_in
  wire :d1stg_hold
  wire :d1stg_holda
  wire :d1stg_stepa
  wire :d1stg_op_in, width: 8
  wire :d1stg_op, width: 8
  wire :d1stg_div_in
  wire :d1stg_div
  wire :d1stg_sngopa, width: 5
  wire :d1stg_dblopa, width: 5
  wire :d1stg_fdiv
  wire :d1stg_fdivs
  wire :d1stg_fdivd
  wire :d1stg_opdec, width: 3
  wire :d234stg_fdiv_in
  wire :d2stg_opdec, width: 3
  wire :d2stg_fdiv
  wire :d2stg_fdivs
  wire :d2stg_fdivd
  wire :d3stg_opdec, width: 3
  wire :d4stg_opdec, width: 3
  wire :d4stg_fdivs
  wire :d4stg_fdivd
  wire :d5stg_step
  wire :d5stg_opdec, width: 3
  wire :d5stg_fdivb_in
  wire :d5stg_fdiv
  wire :d6stg_step
  wire :d6stg_opdec_in, width: 3
  wire :d6stg_opdec, width: 3
  wire :d7stg_opdec, width: 3
  wire :d7stg_fdivs
  wire :d8stg_opdec, width: 3
  wire :d8stg_fdiv
  wire :d8stg_hold
  wire :d8stg_step
  wire :d1stg_rnd_mode, width: 2
  wire :d1stg_id, width: 5
  wire :d1stg_sign1
  wire :d1stg_sign2
  wire :d1stg_sign
  wire :div_bkend_step
  wire :div_rnd_mode, width: 2
  wire :div_id_out, width: 10
  wire :div_cnt_plus1, width: 6
  wire :div_cnt_in, width: 6
  wire :div_cnt_step
  wire :div_cnt, width: 6
  wire :div_cnt_lt_step
  wire :divs_cnt_lt_23_in
  wire :divs_cnt_lt_23
  wire :divs_cnt_lt_23a
  wire :divd_cnt_lt_52_in
  wire :divd_cnt_lt_52
  wire :divd_cnt_lt_52a
  wire :div_exc_step
  wire :div_of_mask_in
  wire :div_of_mask
  wire :div_nv_out_in
  wire :div_nv_out
  wire :div_dz_out_in
  wire :div_dz_out
  wire :d7stg_in_of
  wire :div_of_out_tmp1_in
  wire :div_of_out_tmp1
  wire :div_of_out_tmp2
  wire :div_out_52_inv
  wire :div_of_out
  wire :div_uf_out_in
  wire :div_uf_out
  wire :div_nx_out_in
  wire :div_nx_out
  wire :d1stg_spc_rslt
  wire :d7stg_lsb_in
  wire :d7stg_grd_in
  wire :d7stg_stk_in
  wire :d7stg_lsb
  wire :d7stg_grd
  wire :d7stg_stk
  wire :d7stg_rndup
  wire :div_expadd1_in1_dbl_in
  wire :div_expadd1_in1_sng_in
  wire :d2stg_max_exp
  wire :d2stg_zero_exp
  wire :div_expadd2_in1_exp_out_in
  wire :div_expadd2_no_decr_inv_in
  wire :div_expadd2_no_decr_load
  wire :div_exp_out_zero
  wire :div_pipe_active_in
  wire :div_ctl_rst_l
  wire :dffrl_div_ctl_si
  wire :i_div_frac_in1_51_si
  wire :i_div_frac_in1_54_si
  wire :i_div_frac_in1_53_0_neq_0_si
  wire :i_div_frac_in1_50_0_neq_0_si
  wire :i_div_frac_in1_53_32_neq_0_si
  wire :i_div_exp_in1_exp_eq_0_si
  wire :i_div_exp_in1_exp_neq_ffs_si
  wire :i_div_frac_in2_51_si
  wire :i_div_frac_in2_54_si
  wire :i_div_frac_in2_53_0_neq_0_si
  wire :i_div_frac_in2_50_0_neq_0_si
  wire :i_div_frac_in2_53_32_neq_0_si
  wire :i_div_exp_in2_exp_eq_0_si
  wire :i_div_exp_in2_exp_neq_ffs_si
  wire :i_d2stg_denorm_sng_in2_si
  wire :i_d2stg_denorm_dbl_in2_si
  wire :i_d2stg_norm_sng_in2_si
  wire :i_d2stg_norm_dbl_in2_si
  wire :i_d2stg_snan_in1_si
  wire :i_d2stg_snan_in2_si
  wire :i_d2stg_qnan_in1_si
  wire :i_d2stg_qnan_in2_si
  wire :i_d2stg_nan_in2_si
  wire :i_d2stg_nan_in_si
  wire :i_d2stg_inf_in1_si
  wire :i_d2stg_inf_in2_si
  wire :i_d2stg_2inf_in_si
  wire :i_d2stg_infnan_in1_si
  wire :i_d2stg_infnan_in2_si
  wire :i_d2stg_infnan_in_si
  wire :i_d2stg_zero_in1_si
  wire :i_d2stg_zero_in2_si
  wire :i_d2stg_zero_in_si
  wire :i_d2stg_2zero_in_si
  wire :i_d1stg_op_q, width: 8
  wire :i_d1stg_op_si, width: 8
  wire :i_d1stg_div_si
  wire :i_d1stg_sngopa_din, width: 5
  wire :i_d1stg_sngopa_q, width: 5
  wire :i_d1stg_sngopa_si, width: 5
  wire :i_d1stg_dblop_din
  wire :i_d1stg_dblop_si
  wire :i_d1stg_dblopa_din, width: 5
  wire :i_d1stg_dblopa_q, width: 5
  wire :i_d1stg_dblopa_si, width: 5
  wire :i_d2stg_opdec_q, width: 3
  wire :i_d2stg_opdec_si, width: 3
  wire :i_d234stg_fdiv_si
  wire :i_d3stg_opdec_q, width: 3
  wire :i_d3stg_opdec_si, width: 3
  wire :i_d4stg_opdec_q, width: 3
  wire :i_d4stg_opdec_si, width: 3
  wire :i_d5stg_opdec_q, width: 3
  wire :i_d5stg_opdec_si, width: 3
  wire :i_d5stg_fdiva_si
  wire :i_d5stg_fdivb_si
  wire :i_d6stg_opdec_q, width: 3
  wire :i_d6stg_opdec_si, width: 3
  wire :i_d7stg_opdec_q, width: 3
  wire :i_d7stg_opdec_si, width: 3
  wire :i_d8stg_opdec_q, width: 3
  wire :i_d8stg_opdec_si, width: 3
  wire :i_div_pipe_active_en
  wire :i_div_pipe_active_si
  wire :i_d1stg_rnd_mode_q, width: 2
  wire :i_d1stg_rnd_mode_si, width: 2
  wire :i_d1stg_id_q, width: 5
  wire :i_d1stg_id_si, width: 5
  wire :i_d1stg_sign1_si
  wire :i_d1stg_sign2_si
  wire :i_div_rnd_mode_q, width: 2
  wire :i_div_rnd_mode_si, width: 2
  wire :i_div_id_out_q, width: 10
  wire :i_div_id_out_si, width: 10
  wire :i_div_sign_out_si
  wire :i_div_cnt_q, width: 6
  wire :i_div_cnt_si, width: 6
  wire :i_divs_cnt_lt_23_si
  wire :i_divs_cnt_lt_23a_si
  wire :i_divd_cnt_lt_52_si
  wire :i_divd_cnt_lt_52a_si
  wire :i_div_of_mask_si
  wire :i_div_nv_out_si
  wire :i_div_dz_out_si
  wire :i_div_of_out_tmp1_si
  wire :i_div_of_out_tmp2_si
  wire :i_div_out_52_inv_si
  wire :i_div_uf_out_si
  wire :i_div_nx_out_si
  wire :i_d7stg_lsb_si
  wire :i_d7stg_grd_si
  wire :i_d7stg_stk_si
  wire :i_div_expadd1_in1_dbl_si
  wire :i_div_expadd1_in1_sng_si
  wire :i_div_expadd2_in1_exp_out_si
  wire :i_div_expadd2_no_decr_inv_si

  instance :dffrl_div_ctl, DffrlAsync, SIZE: 1
  port :grst_l => [:dffrl_div_ctl, :din]
  port :rclk => [:dffrl_div_ctl, :clk]
  port :arst_l => [:dffrl_div_ctl, :rst_l]
  port [:dffrl_div_ctl, :q] => :div_ctl_rst_l
  port :se => [:dffrl_div_ctl, :se]
  port :dffrl_div_ctl_si => [:dffrl_div_ctl, :si]

  instance :i_div_frac_in1_51, DffeS113, SIZE: 1
  port :inq_in1_51 => [:i_div_frac_in1_51, :din]
  port :d1stg_step => [:i_div_frac_in1_51, :en]
  port :rclk => [:i_div_frac_in1_51, :clk]
  port [:i_div_frac_in1_51, :q] => :div_frac_in1_51
  port :se => [:i_div_frac_in1_51, :se]
  port :i_div_frac_in1_51_si => [:i_div_frac_in1_51, :si]

  instance :i_div_frac_in1_54, DffeS113, SIZE: 1
  port :inq_in1_54 => [:i_div_frac_in1_54, :din]
  port :d1stg_step => [:i_div_frac_in1_54, :en]
  port :rclk => [:i_div_frac_in1_54, :clk]
  port [:i_div_frac_in1_54, :q] => :div_frac_in1_54
  port :se => [:i_div_frac_in1_54, :se]
  port :i_div_frac_in1_54_si => [:i_div_frac_in1_54, :si]

  instance :i_div_frac_in1_53_0_neq_0, DffeS113, SIZE: 1
  port :inq_in1_53_0_neq_0 => [:i_div_frac_in1_53_0_neq_0, :din]
  port :d1stg_step => [:i_div_frac_in1_53_0_neq_0, :en]
  port :rclk => [:i_div_frac_in1_53_0_neq_0, :clk]
  port [:i_div_frac_in1_53_0_neq_0, :q] => :div_frac_in1_53_0_neq_0
  port :se => [:i_div_frac_in1_53_0_neq_0, :se]
  port :i_div_frac_in1_53_0_neq_0_si => [:i_div_frac_in1_53_0_neq_0, :si]

  instance :i_div_frac_in1_50_0_neq_0, DffeS113, SIZE: 1
  port :inq_in1_50_0_neq_0 => [:i_div_frac_in1_50_0_neq_0, :din]
  port :d1stg_step => [:i_div_frac_in1_50_0_neq_0, :en]
  port :rclk => [:i_div_frac_in1_50_0_neq_0, :clk]
  port [:i_div_frac_in1_50_0_neq_0, :q] => :div_frac_in1_50_0_neq_0
  port :se => [:i_div_frac_in1_50_0_neq_0, :se]
  port :i_div_frac_in1_50_0_neq_0_si => [:i_div_frac_in1_50_0_neq_0, :si]

  instance :i_div_frac_in1_53_32_neq_0, DffeS113, SIZE: 1
  port :inq_in1_53_32_neq_0 => [:i_div_frac_in1_53_32_neq_0, :din]
  port :d1stg_step => [:i_div_frac_in1_53_32_neq_0, :en]
  port :rclk => [:i_div_frac_in1_53_32_neq_0, :clk]
  port [:i_div_frac_in1_53_32_neq_0, :q] => :div_frac_in1_53_32_neq_0
  port :se => [:i_div_frac_in1_53_32_neq_0, :se]
  port :i_div_frac_in1_53_32_neq_0_si => [:i_div_frac_in1_53_32_neq_0, :si]

  instance :i_div_exp_in1_exp_eq_0, DffeS113, SIZE: 1
  port :inq_in1_exp_eq_0 => [:i_div_exp_in1_exp_eq_0, :din]
  port :d1stg_step => [:i_div_exp_in1_exp_eq_0, :en]
  port :rclk => [:i_div_exp_in1_exp_eq_0, :clk]
  port [:i_div_exp_in1_exp_eq_0, :q] => :div_exp_in1_exp_eq_0
  port :se => [:i_div_exp_in1_exp_eq_0, :se]
  port :i_div_exp_in1_exp_eq_0_si => [:i_div_exp_in1_exp_eq_0, :si]

  instance :i_div_exp_in1_exp_neq_ffs, DffeS113, SIZE: 1
  port :inq_in1_exp_neq_ffs => [:i_div_exp_in1_exp_neq_ffs, :din]
  port :d1stg_step => [:i_div_exp_in1_exp_neq_ffs, :en]
  port :rclk => [:i_div_exp_in1_exp_neq_ffs, :clk]
  port [:i_div_exp_in1_exp_neq_ffs, :q] => :div_exp_in1_exp_neq_ffs
  port :se => [:i_div_exp_in1_exp_neq_ffs, :se]
  port :i_div_exp_in1_exp_neq_ffs_si => [:i_div_exp_in1_exp_neq_ffs, :si]

  instance :i_div_frac_in2_51, DffeS113, SIZE: 1
  port :inq_in2_51 => [:i_div_frac_in2_51, :din]
  port :d1stg_step => [:i_div_frac_in2_51, :en]
  port :rclk => [:i_div_frac_in2_51, :clk]
  port [:i_div_frac_in2_51, :q] => :div_frac_in2_51
  port :se => [:i_div_frac_in2_51, :se]
  port :i_div_frac_in2_51_si => [:i_div_frac_in2_51, :si]

  instance :i_div_frac_in2_54, DffeS113, SIZE: 1
  port :inq_in2_54 => [:i_div_frac_in2_54, :din]
  port :d1stg_step => [:i_div_frac_in2_54, :en]
  port :rclk => [:i_div_frac_in2_54, :clk]
  port [:i_div_frac_in2_54, :q] => :div_frac_in2_54
  port :se => [:i_div_frac_in2_54, :se]
  port :i_div_frac_in2_54_si => [:i_div_frac_in2_54, :si]

  instance :i_div_frac_in2_53_0_neq_0, DffeS113, SIZE: 1
  port :inq_in2_53_0_neq_0 => [:i_div_frac_in2_53_0_neq_0, :din]
  port :d1stg_step => [:i_div_frac_in2_53_0_neq_0, :en]
  port :rclk => [:i_div_frac_in2_53_0_neq_0, :clk]
  port [:i_div_frac_in2_53_0_neq_0, :q] => :div_frac_in2_53_0_neq_0
  port :se => [:i_div_frac_in2_53_0_neq_0, :se]
  port :i_div_frac_in2_53_0_neq_0_si => [:i_div_frac_in2_53_0_neq_0, :si]

  instance :i_div_frac_in2_50_0_neq_0, DffeS113, SIZE: 1
  port :inq_in2_50_0_neq_0 => [:i_div_frac_in2_50_0_neq_0, :din]
  port :d1stg_step => [:i_div_frac_in2_50_0_neq_0, :en]
  port :rclk => [:i_div_frac_in2_50_0_neq_0, :clk]
  port [:i_div_frac_in2_50_0_neq_0, :q] => :div_frac_in2_50_0_neq_0
  port :se => [:i_div_frac_in2_50_0_neq_0, :se]
  port :i_div_frac_in2_50_0_neq_0_si => [:i_div_frac_in2_50_0_neq_0, :si]

  instance :i_div_frac_in2_53_32_neq_0, DffeS113, SIZE: 1
  port :inq_in2_53_32_neq_0 => [:i_div_frac_in2_53_32_neq_0, :din]
  port :d1stg_step => [:i_div_frac_in2_53_32_neq_0, :en]
  port :rclk => [:i_div_frac_in2_53_32_neq_0, :clk]
  port [:i_div_frac_in2_53_32_neq_0, :q] => :div_frac_in2_53_32_neq_0
  port :se => [:i_div_frac_in2_53_32_neq_0, :se]
  port :i_div_frac_in2_53_32_neq_0_si => [:i_div_frac_in2_53_32_neq_0, :si]

  instance :i_div_exp_in2_exp_eq_0, DffeS113, SIZE: 1
  port :inq_in2_exp_eq_0 => [:i_div_exp_in2_exp_eq_0, :din]
  port :d1stg_step => [:i_div_exp_in2_exp_eq_0, :en]
  port :rclk => [:i_div_exp_in2_exp_eq_0, :clk]
  port [:i_div_exp_in2_exp_eq_0, :q] => :div_exp_in2_exp_eq_0
  port :se => [:i_div_exp_in2_exp_eq_0, :se]
  port :i_div_exp_in2_exp_eq_0_si => [:i_div_exp_in2_exp_eq_0, :si]

  instance :i_div_exp_in2_exp_neq_ffs, DffeS113, SIZE: 1
  port :inq_in2_exp_neq_ffs => [:i_div_exp_in2_exp_neq_ffs, :din]
  port :d1stg_step => [:i_div_exp_in2_exp_neq_ffs, :en]
  port :rclk => [:i_div_exp_in2_exp_neq_ffs, :clk]
  port [:i_div_exp_in2_exp_neq_ffs, :q] => :div_exp_in2_exp_neq_ffs
  port :se => [:i_div_exp_in2_exp_neq_ffs, :se]
  port :i_div_exp_in2_exp_neq_ffs_si => [:i_div_exp_in2_exp_neq_ffs, :si]

  instance :i_d2stg_denorm_sng_in2, DffS0, SIZE: 1
  port :d1stg_denorm_sng_in2 => [:i_d2stg_denorm_sng_in2, :din]
  port :rclk => [:i_d2stg_denorm_sng_in2, :clk]
  port [:i_d2stg_denorm_sng_in2, :q] => :d2stg_denorm_sng_in2
  port :se => [:i_d2stg_denorm_sng_in2, :se]
  port :i_d2stg_denorm_sng_in2_si => [:i_d2stg_denorm_sng_in2, :si]

  instance :i_d2stg_denorm_dbl_in2, DffS0, SIZE: 1
  port :d1stg_denorm_dbl_in2 => [:i_d2stg_denorm_dbl_in2, :din]
  port :rclk => [:i_d2stg_denorm_dbl_in2, :clk]
  port [:i_d2stg_denorm_dbl_in2, :q] => :d2stg_denorm_dbl_in2
  port :se => [:i_d2stg_denorm_dbl_in2, :se]
  port :i_d2stg_denorm_dbl_in2_si => [:i_d2stg_denorm_dbl_in2, :si]

  instance :i_d2stg_norm_sng_in2, DffS0, SIZE: 1
  port :d1stg_norm_sng_in2 => [:i_d2stg_norm_sng_in2, :din]
  port :rclk => [:i_d2stg_norm_sng_in2, :clk]
  port [:i_d2stg_norm_sng_in2, :q] => :d2stg_norm_sng_in2
  port :se => [:i_d2stg_norm_sng_in2, :se]
  port :i_d2stg_norm_sng_in2_si => [:i_d2stg_norm_sng_in2, :si]

  instance :i_d2stg_norm_dbl_in2, DffS0, SIZE: 1
  port :d1stg_norm_dbl_in2 => [:i_d2stg_norm_dbl_in2, :din]
  port :rclk => [:i_d2stg_norm_dbl_in2, :clk]
  port [:i_d2stg_norm_dbl_in2, :q] => :d2stg_norm_dbl_in2
  port :se => [:i_d2stg_norm_dbl_in2, :se]
  port :i_d2stg_norm_dbl_in2_si => [:i_d2stg_norm_dbl_in2, :si]

  instance :i_d2stg_snan_in1, DffS0, SIZE: 1
  port :d1stg_snan_in1 => [:i_d2stg_snan_in1, :din]
  port :rclk => [:i_d2stg_snan_in1, :clk]
  port [:i_d2stg_snan_in1, :q] => :d2stg_snan_in1
  port :se => [:i_d2stg_snan_in1, :se]
  port :i_d2stg_snan_in1_si => [:i_d2stg_snan_in1, :si]

  instance :i_d2stg_snan_in2, DffS0, SIZE: 1
  port :d1stg_snan_in2 => [:i_d2stg_snan_in2, :din]
  port :rclk => [:i_d2stg_snan_in2, :clk]
  port [:i_d2stg_snan_in2, :q] => :d2stg_snan_in2
  port :se => [:i_d2stg_snan_in2, :se]
  port :i_d2stg_snan_in2_si => [:i_d2stg_snan_in2, :si]

  instance :i_d2stg_qnan_in1, DffS0, SIZE: 1
  port :d1stg_qnan_in1 => [:i_d2stg_qnan_in1, :din]
  port :rclk => [:i_d2stg_qnan_in1, :clk]
  port [:i_d2stg_qnan_in1, :q] => :d2stg_qnan_in1
  port :se => [:i_d2stg_qnan_in1, :se]
  port :i_d2stg_qnan_in1_si => [:i_d2stg_qnan_in1, :si]

  instance :i_d2stg_qnan_in2, DffS0, SIZE: 1
  port :d1stg_qnan_in2 => [:i_d2stg_qnan_in2, :din]
  port :rclk => [:i_d2stg_qnan_in2, :clk]
  port [:i_d2stg_qnan_in2, :q] => :d2stg_qnan_in2
  port :se => [:i_d2stg_qnan_in2, :se]
  port :i_d2stg_qnan_in2_si => [:i_d2stg_qnan_in2, :si]

  instance :i_d2stg_nan_in2, DffS0, SIZE: 1
  port :d1stg_nan_in2 => [:i_d2stg_nan_in2, :din]
  port :rclk => [:i_d2stg_nan_in2, :clk]
  port [:i_d2stg_nan_in2, :q] => :d2stg_nan_in2
  port :se => [:i_d2stg_nan_in2, :se]
  port :i_d2stg_nan_in2_si => [:i_d2stg_nan_in2, :si]

  instance :i_d2stg_nan_in, DffS0, SIZE: 1
  port :d1stg_nan_in => [:i_d2stg_nan_in, :din]
  port :rclk => [:i_d2stg_nan_in, :clk]
  port [:i_d2stg_nan_in, :q] => :d2stg_nan_in
  port :se => [:i_d2stg_nan_in, :se]
  port :i_d2stg_nan_in_si => [:i_d2stg_nan_in, :si]

  instance :i_d2stg_inf_in1, DffS0, SIZE: 1
  port :d1stg_inf_in1 => [:i_d2stg_inf_in1, :din]
  port :rclk => [:i_d2stg_inf_in1, :clk]
  port [:i_d2stg_inf_in1, :q] => :d2stg_inf_in1
  port :se => [:i_d2stg_inf_in1, :se]
  port :i_d2stg_inf_in1_si => [:i_d2stg_inf_in1, :si]

  instance :i_d2stg_inf_in2, DffS0, SIZE: 1
  port :d1stg_inf_in2 => [:i_d2stg_inf_in2, :din]
  port :rclk => [:i_d2stg_inf_in2, :clk]
  port [:i_d2stg_inf_in2, :q] => :d2stg_inf_in2
  port :se => [:i_d2stg_inf_in2, :se]
  port :i_d2stg_inf_in2_si => [:i_d2stg_inf_in2, :si]

  instance :i_d2stg_2inf_in, DffS0, SIZE: 1
  port :d1stg_2inf_in => [:i_d2stg_2inf_in, :din]
  port :rclk => [:i_d2stg_2inf_in, :clk]
  port [:i_d2stg_2inf_in, :q] => :d2stg_2inf_in
  port :se => [:i_d2stg_2inf_in, :se]
  port :i_d2stg_2inf_in_si => [:i_d2stg_2inf_in, :si]

  instance :i_d2stg_infnan_in1, DffS0, SIZE: 1
  port :d1stg_infnan_in1 => [:i_d2stg_infnan_in1, :din]
  port :rclk => [:i_d2stg_infnan_in1, :clk]
  port [:i_d2stg_infnan_in1, :q] => :d2stg_infnan_in1
  port :se => [:i_d2stg_infnan_in1, :se]
  port :i_d2stg_infnan_in1_si => [:i_d2stg_infnan_in1, :si]

  instance :i_d2stg_infnan_in2, DffS0, SIZE: 1
  port :d1stg_infnan_in2 => [:i_d2stg_infnan_in2, :din]
  port :rclk => [:i_d2stg_infnan_in2, :clk]
  port [:i_d2stg_infnan_in2, :q] => :d2stg_infnan_in2
  port :se => [:i_d2stg_infnan_in2, :se]
  port :i_d2stg_infnan_in2_si => [:i_d2stg_infnan_in2, :si]

  instance :i_d2stg_infnan_in, DffS0, SIZE: 1
  port :d1stg_infnan_in => [:i_d2stg_infnan_in, :din]
  port :rclk => [:i_d2stg_infnan_in, :clk]
  port [:i_d2stg_infnan_in, :q] => :d2stg_infnan_in
  port :se => [:i_d2stg_infnan_in, :se]
  port :i_d2stg_infnan_in_si => [:i_d2stg_infnan_in, :si]

  instance :i_d2stg_zero_in1, DffS0, SIZE: 1
  port :d1stg_zero_in1 => [:i_d2stg_zero_in1, :din]
  port :rclk => [:i_d2stg_zero_in1, :clk]
  port [:i_d2stg_zero_in1, :q] => :d2stg_zero_in1
  port :se => [:i_d2stg_zero_in1, :se]
  port :i_d2stg_zero_in1_si => [:i_d2stg_zero_in1, :si]

  instance :i_d2stg_zero_in2, DffS0, SIZE: 1
  port :d1stg_zero_in2 => [:i_d2stg_zero_in2, :din]
  port :rclk => [:i_d2stg_zero_in2, :clk]
  port [:i_d2stg_zero_in2, :q] => :d2stg_zero_in2
  port :se => [:i_d2stg_zero_in2, :se]
  port :i_d2stg_zero_in2_si => [:i_d2stg_zero_in2, :si]

  instance :i_d2stg_zero_in, DffS0, SIZE: 1
  port :d1stg_zero_in => [:i_d2stg_zero_in, :din]
  port :rclk => [:i_d2stg_zero_in, :clk]
  port [:i_d2stg_zero_in, :q] => :d2stg_zero_in
  port :se => [:i_d2stg_zero_in, :se]
  port :i_d2stg_zero_in_si => [:i_d2stg_zero_in, :si]

  instance :i_d2stg_2zero_in, DffS0, SIZE: 1
  port :d1stg_2zero_in => [:i_d2stg_2zero_in, :din]
  port :rclk => [:i_d2stg_2zero_in, :clk]
  port [:i_d2stg_2zero_in, :q] => :d2stg_2zero_in
  port :se => [:i_d2stg_2zero_in, :se]
  port :i_d2stg_2zero_in_si => [:i_d2stg_2zero_in, :si]

  instance :i_d1stg_op, DffrS249, SIZE: 8
  port :d1stg_op_in => [:i_d1stg_op, :din]
  port :rclk => [:i_d1stg_op, :clk]
  port :reset => [:i_d1stg_op, :rst]
  port [:i_d1stg_op, :q] => :i_d1stg_op_q
  port :se => [:i_d1stg_op, :se]
  port :i_d1stg_op_si => [:i_d1stg_op, :si]

  instance :i_d1stg_div, DffrS246, SIZE: 1
  port :d1stg_div_in => [:i_d1stg_div, :din]
  port :rclk => [:i_d1stg_div, :clk]
  port :reset => [:i_d1stg_div, :rst]
  port [:i_d1stg_div, :q] => :d1stg_div
  port :se => [:i_d1stg_div, :se]
  port :i_d1stg_div_si => [:i_d1stg_div, :si]

  instance :i_d1stg_sngopa, DffeS155, SIZE: 5
  port :i_d1stg_sngopa_din => [:i_d1stg_sngopa, :din]
  port :d1stg_stepa => [:i_d1stg_sngopa, :en]
  port :rclk => [:i_d1stg_sngopa, :clk]
  port [:i_d1stg_sngopa, :q] => :i_d1stg_sngopa_q
  port :se => [:i_d1stg_sngopa, :se]
  port :i_d1stg_sngopa_si => [:i_d1stg_sngopa, :si]

  instance :i_d1stg_dblop, DffeS113, SIZE: 1
  port :i_d1stg_dblop_din => [:i_d1stg_dblop, :din]
  port :d1stg_stepa => [:i_d1stg_dblop, :en]
  port :rclk => [:i_d1stg_dblop, :clk]
  port [:i_d1stg_dblop, :q] => :d1stg_dblop
  port :se => [:i_d1stg_dblop, :se]
  port :i_d1stg_dblop_si => [:i_d1stg_dblop, :si]

  instance :i_d1stg_dblopa, DffeS155, SIZE: 5
  port :i_d1stg_dblopa_din => [:i_d1stg_dblopa, :din]
  port :d1stg_stepa => [:i_d1stg_dblopa, :en]
  port :rclk => [:i_d1stg_dblopa, :clk]
  port [:i_d1stg_dblopa, :q] => :i_d1stg_dblopa_q
  port :se => [:i_d1stg_dblopa, :se]
  port :i_d1stg_dblopa_si => [:i_d1stg_dblopa, :si]

  instance :i_d2stg_opdec, DffrS268, SIZE: 3
  port :d1stg_opdec => [:i_d2stg_opdec, :din]
  port :rclk => [:i_d2stg_opdec, :clk]
  port :reset => [:i_d2stg_opdec, :rst]
  port [:i_d2stg_opdec, :q] => :i_d2stg_opdec_q
  port :se => [:i_d2stg_opdec, :se]
  port :i_d2stg_opdec_si => [:i_d2stg_opdec, :si]

  instance :i_d234stg_fdiv, DffrS246, SIZE: 1
  port :d234stg_fdiv_in => [:i_d234stg_fdiv, :din]
  port :rclk => [:i_d234stg_fdiv, :clk]
  port :reset => [:i_d234stg_fdiv, :rst]
  port [:i_d234stg_fdiv, :q] => :d234stg_fdiv
  port :se => [:i_d234stg_fdiv, :se]
  port :i_d234stg_fdiv_si => [:i_d234stg_fdiv, :si]

  instance :i_d3stg_opdec, DffrS268, SIZE: 3
  port :d2stg_opdec => [:i_d3stg_opdec, :din]
  port :rclk => [:i_d3stg_opdec, :clk]
  port :reset => [:i_d3stg_opdec, :rst]
  port [:i_d3stg_opdec, :q] => :i_d3stg_opdec_q
  port :se => [:i_d3stg_opdec, :se]
  port :i_d3stg_opdec_si => [:i_d3stg_opdec, :si]

  instance :i_d4stg_opdec, DffrS268, SIZE: 3
  port :d3stg_opdec => [:i_d4stg_opdec, :din]
  port :rclk => [:i_d4stg_opdec, :clk]
  port :reset => [:i_d4stg_opdec, :rst]
  port [:i_d4stg_opdec, :q] => :i_d4stg_opdec_q
  port :se => [:i_d4stg_opdec, :se]
  port :i_d4stg_opdec_si => [:i_d4stg_opdec, :si]

  instance :i_d5stg_opdec, DffreS153, SIZE: 3
  port :d4stg_opdec => [:i_d5stg_opdec, :din]
  port :reset => [:i_d5stg_opdec, :rst]
  port :d5stg_step => [:i_d5stg_opdec, :en]
  port :rclk => [:i_d5stg_opdec, :clk]
  port [:i_d5stg_opdec, :q] => :i_d5stg_opdec_q
  port :se => [:i_d5stg_opdec, :se]
  port :i_d5stg_opdec_si => [:i_d5stg_opdec, :si]

  instance :i_d5stg_fdiva, DffreS107, SIZE: 1
  port :d4stg_fdiv => [:i_d5stg_fdiva, :din]
  port :reset => [:i_d5stg_fdiva, :rst]
  port :d5stg_step => [:i_d5stg_fdiva, :en]
  port :rclk => [:i_d5stg_fdiva, :clk]
  port [:i_d5stg_fdiva, :q] => :d5stg_fdiva
  port :se => [:i_d5stg_fdiva, :se]
  port :i_d5stg_fdiva_si => [:i_d5stg_fdiva, :si]

  instance :i_d5stg_fdivb, DffS0, SIZE: 1
  port :d5stg_fdivb_in => [:i_d5stg_fdivb, :din]
  port :rclk => [:i_d5stg_fdivb, :clk]
  port [:i_d5stg_fdivb, :q] => :d5stg_fdivb
  port :se => [:i_d5stg_fdivb, :se]
  port :i_d5stg_fdivb_si => [:i_d5stg_fdivb, :si]

  instance :i_d6stg_opdec, DffrS268, SIZE: 3
  port :d6stg_opdec_in => [:i_d6stg_opdec, :din]
  port :rclk => [:i_d6stg_opdec, :clk]
  port :reset => [:i_d6stg_opdec, :rst]
  port [:i_d6stg_opdec, :q] => :i_d6stg_opdec_q
  port :se => [:i_d6stg_opdec, :se]
  port :i_d6stg_opdec_si => [:i_d6stg_opdec, :si]

  instance :i_d7stg_opdec, DffrS268, SIZE: 3
  port :d6stg_opdec => [:i_d7stg_opdec, :din]
  port :rclk => [:i_d7stg_opdec, :clk]
  port :reset => [:i_d7stg_opdec, :rst]
  port [:i_d7stg_opdec, :q] => :i_d7stg_opdec_q
  port :se => [:i_d7stg_opdec, :se]
  port :i_d7stg_opdec_si => [:i_d7stg_opdec, :si]

  instance :i_d8stg_opdec, DffreS153, SIZE: 3
  port :d7stg_opdec => [:i_d8stg_opdec, :din]
  port :reset => [:i_d8stg_opdec, :rst]
  port :d8stg_step => [:i_d8stg_opdec, :en]
  port :rclk => [:i_d8stg_opdec, :clk]
  port [:i_d8stg_opdec, :q] => :i_d8stg_opdec_q
  port :se => [:i_d8stg_opdec, :se]
  port :i_d8stg_opdec_si => [:i_d8stg_opdec, :si]

  instance :i_div_pipe_active, DffreS107, SIZE: 1
  port :div_pipe_active_in => [:i_div_pipe_active, :din]
  port :reset => [:i_div_pipe_active, :rst]
  port :i_div_pipe_active_en => [:i_div_pipe_active, :en]
  port :rclk => [:i_div_pipe_active, :clk]
  port [:i_div_pipe_active, :q] => :div_pipe_active
  port :se => [:i_div_pipe_active, :se]
  port :i_div_pipe_active_si => [:i_div_pipe_active, :si]

  instance :i_d1stg_rnd_mode, DffeS166, SIZE: 2
  port :inq_rnd_mode => [:i_d1stg_rnd_mode, :din]
  port :d1stg_stepa => [:i_d1stg_rnd_mode, :en]
  port :rclk => [:i_d1stg_rnd_mode, :clk]
  port [:i_d1stg_rnd_mode, :q] => :i_d1stg_rnd_mode_q
  port :se => [:i_d1stg_rnd_mode, :se]
  port :i_d1stg_rnd_mode_si => [:i_d1stg_rnd_mode, :si]

  instance :i_d1stg_id, DffeS155, SIZE: 5
  port :inq_id => [:i_d1stg_id, :din]
  port :d1stg_stepa => [:i_d1stg_id, :en]
  port :rclk => [:i_d1stg_id, :clk]
  port [:i_d1stg_id, :q] => :i_d1stg_id_q
  port :se => [:i_d1stg_id, :se]
  port :i_d1stg_id_si => [:i_d1stg_id, :si]

  instance :i_d1stg_sign1, DffeS113, SIZE: 1
  port :inq_in1_63 => [:i_d1stg_sign1, :din]
  port :d1stg_stepa => [:i_d1stg_sign1, :en]
  port :rclk => [:i_d1stg_sign1, :clk]
  port [:i_d1stg_sign1, :q] => :d1stg_sign1
  port :se => [:i_d1stg_sign1, :se]
  port :i_d1stg_sign1_si => [:i_d1stg_sign1, :si]

  instance :i_d1stg_sign2, DffeS113, SIZE: 1
  port :inq_in2_63 => [:i_d1stg_sign2, :din]
  port :d1stg_stepa => [:i_d1stg_sign2, :en]
  port :rclk => [:i_d1stg_sign2, :clk]
  port [:i_d1stg_sign2, :q] => :d1stg_sign2
  port :se => [:i_d1stg_sign2, :se]
  port :i_d1stg_sign2_si => [:i_d1stg_sign2, :si]

  instance :i_div_rnd_mode, DffeS166, SIZE: 2
  port :d1stg_rnd_mode => [:i_div_rnd_mode, :din]
  port :div_bkend_step => [:i_div_rnd_mode, :en]
  port :rclk => [:i_div_rnd_mode, :clk]
  port [:i_div_rnd_mode, :q] => :i_div_rnd_mode_q
  port :se => [:i_div_rnd_mode, :se]
  port :i_div_rnd_mode_si => [:i_div_rnd_mode, :si]

  instance :i_div_id_out, DffS80, SIZE: 10
  port :div_id_out_in => [:i_div_id_out, :din]
  port :rclk => [:i_div_id_out, :clk]
  port [:i_div_id_out, :q] => :i_div_id_out_q
  port :se => [:i_div_id_out, :se]
  port :i_div_id_out_si => [:i_div_id_out, :si]

  instance :i_div_sign_out, DffeS113, SIZE: 1
  port :d1stg_sign => [:i_div_sign_out, :din]
  port :div_bkend_step => [:i_div_sign_out, :en]
  port :rclk => [:i_div_sign_out, :clk]
  port [:i_div_sign_out, :q] => :div_sign_out
  port :se => [:i_div_sign_out, :se]
  port :i_div_sign_out_si => [:i_div_sign_out, :si]

  instance :i_div_cnt, DffreS295, SIZE: 6
  port :div_cnt_in => [:i_div_cnt, :din]
  port :reset => [:i_div_cnt, :rst]
  port :div_cnt_step => [:i_div_cnt, :en]
  port :rclk => [:i_div_cnt, :clk]
  port [:i_div_cnt, :q] => :i_div_cnt_q
  port :se => [:i_div_cnt, :se]
  port :i_div_cnt_si => [:i_div_cnt, :si]

  instance :i_divs_cnt_lt_23, DffreS107, SIZE: 1
  port :divs_cnt_lt_23_in => [:i_divs_cnt_lt_23, :din]
  port :reset => [:i_divs_cnt_lt_23, :rst]
  port :div_cnt_lt_step => [:i_divs_cnt_lt_23, :en]
  port :rclk => [:i_divs_cnt_lt_23, :clk]
  port [:i_divs_cnt_lt_23, :q] => :divs_cnt_lt_23
  port :se => [:i_divs_cnt_lt_23, :se]
  port :i_divs_cnt_lt_23_si => [:i_divs_cnt_lt_23, :si]

  instance :i_divs_cnt_lt_23a, DffreS107, SIZE: 1
  port :divs_cnt_lt_23_in => [:i_divs_cnt_lt_23a, :din]
  port :reset => [:i_divs_cnt_lt_23a, :rst]
  port :div_cnt_lt_step => [:i_divs_cnt_lt_23a, :en]
  port :rclk => [:i_divs_cnt_lt_23a, :clk]
  port [:i_divs_cnt_lt_23a, :q] => :divs_cnt_lt_23a
  port :se => [:i_divs_cnt_lt_23a, :se]
  port :i_divs_cnt_lt_23a_si => [:i_divs_cnt_lt_23a, :si]

  instance :i_divd_cnt_lt_52, DffreS107, SIZE: 1
  port :divd_cnt_lt_52_in => [:i_divd_cnt_lt_52, :din]
  port :reset => [:i_divd_cnt_lt_52, :rst]
  port :div_cnt_lt_step => [:i_divd_cnt_lt_52, :en]
  port :rclk => [:i_divd_cnt_lt_52, :clk]
  port [:i_divd_cnt_lt_52, :q] => :divd_cnt_lt_52
  port :se => [:i_divd_cnt_lt_52, :se]
  port :i_divd_cnt_lt_52_si => [:i_divd_cnt_lt_52, :si]

  instance :i_divd_cnt_lt_52a, DffreS107, SIZE: 1
  port :divd_cnt_lt_52_in => [:i_divd_cnt_lt_52a, :din]
  port :reset => [:i_divd_cnt_lt_52a, :rst]
  port :div_cnt_lt_step => [:i_divd_cnt_lt_52a, :en]
  port :rclk => [:i_divd_cnt_lt_52a, :clk]
  port [:i_divd_cnt_lt_52a, :q] => :divd_cnt_lt_52a
  port :se => [:i_divd_cnt_lt_52a, :se]
  port :i_divd_cnt_lt_52a_si => [:i_divd_cnt_lt_52a, :si]

  instance :i_div_of_mask, DffeS113, SIZE: 1
  port :div_of_mask_in => [:i_div_of_mask, :din]
  port :div_exc_step => [:i_div_of_mask, :en]
  port :rclk => [:i_div_of_mask, :clk]
  port [:i_div_of_mask, :q] => :div_of_mask
  port :se => [:i_div_of_mask, :se]
  port :i_div_of_mask_si => [:i_div_of_mask, :si]

  instance :i_div_nv_out, DffeS113, SIZE: 1
  port :div_nv_out_in => [:i_div_nv_out, :din]
  port :div_exc_step => [:i_div_nv_out, :en]
  port :rclk => [:i_div_nv_out, :clk]
  port [:i_div_nv_out, :q] => :div_nv_out
  port :se => [:i_div_nv_out, :se]
  port :i_div_nv_out_si => [:i_div_nv_out, :si]

  instance :i_div_dz_out, DffeS113, SIZE: 1
  port :div_dz_out_in => [:i_div_dz_out, :din]
  port :div_exc_step => [:i_div_dz_out, :en]
  port :rclk => [:i_div_dz_out, :clk]
  port [:i_div_dz_out, :q] => :div_dz_out
  port :se => [:i_div_dz_out, :se]
  port :i_div_dz_out_si => [:i_div_dz_out, :si]

  instance :i_div_of_out_tmp1, DffeS113, SIZE: 1
  port :div_of_out_tmp1_in => [:i_div_of_out_tmp1, :din]
  port :d7stg_fdiv => [:i_div_of_out_tmp1, :en]
  port :rclk => [:i_div_of_out_tmp1, :clk]
  port [:i_div_of_out_tmp1, :q] => :div_of_out_tmp1
  port :se => [:i_div_of_out_tmp1, :se]
  port :i_div_of_out_tmp1_si => [:i_div_of_out_tmp1, :si]

  instance :i_div_of_out_tmp2, DffeS113, SIZE: 1
  port :d7stg_in_of => [:i_div_of_out_tmp2, :din]
  port :d7stg_fdiv => [:i_div_of_out_tmp2, :en]
  port :rclk => [:i_div_of_out_tmp2, :clk]
  port [:i_div_of_out_tmp2, :q] => :div_of_out_tmp2
  port :se => [:i_div_of_out_tmp2, :se]
  port :i_div_of_out_tmp2_si => [:i_div_of_out_tmp2, :si]

  instance :i_div_out_52_inv, DffeS113, SIZE: 1
  port :div_frac_add_52_inva => [:i_div_out_52_inv, :din]
  port :d7stg_fdiv => [:i_div_out_52_inv, :en]
  port :rclk => [:i_div_out_52_inv, :clk]
  port [:i_div_out_52_inv, :q] => :div_out_52_inv
  port :se => [:i_div_out_52_inv, :se]
  port :i_div_out_52_inv_si => [:i_div_out_52_inv, :si]

  instance :i_div_uf_out, DffeS113, SIZE: 1
  port :div_uf_out_in => [:i_div_uf_out, :din]
  port :d7stg_fdiv => [:i_div_uf_out, :en]
  port :rclk => [:i_div_uf_out, :clk]
  port [:i_div_uf_out, :q] => :div_uf_out
  port :se => [:i_div_uf_out, :se]
  port :i_div_uf_out_si => [:i_div_uf_out, :si]

  instance :i_div_nx_out, DffeS113, SIZE: 1
  port :div_nx_out_in => [:i_div_nx_out, :din]
  port :d7stg_fdiv => [:i_div_nx_out, :en]
  port :rclk => [:i_div_nx_out, :clk]
  port [:i_div_nx_out, :q] => :div_nx_out
  port :se => [:i_div_nx_out, :se]
  port :i_div_nx_out_si => [:i_div_nx_out, :si]

  instance :i_d7stg_lsb, DffeS113, SIZE: 1
  port :d7stg_lsb_in => [:i_d7stg_lsb, :din]
  port :d6stg_fdiv => [:i_d7stg_lsb, :en]
  port :rclk => [:i_d7stg_lsb, :clk]
  port [:i_d7stg_lsb, :q] => :d7stg_lsb
  port :se => [:i_d7stg_lsb, :se]
  port :i_d7stg_lsb_si => [:i_d7stg_lsb, :si]

  instance :i_d7stg_grd, DffeS113, SIZE: 1
  port :d7stg_grd_in => [:i_d7stg_grd, :din]
  port :d6stg_fdiv => [:i_d7stg_grd, :en]
  port :rclk => [:i_d7stg_grd, :clk]
  port [:i_d7stg_grd, :q] => :d7stg_grd
  port :se => [:i_d7stg_grd, :se]
  port :i_d7stg_grd_si => [:i_d7stg_grd, :si]

  instance :i_d7stg_stk, DffeS113, SIZE: 1
  port :d7stg_stk_in => [:i_d7stg_stk, :din]
  port :d6stg_fdiv => [:i_d7stg_stk, :en]
  port :rclk => [:i_d7stg_stk, :clk]
  port [:i_d7stg_stk, :q] => :d7stg_stk
  port :se => [:i_d7stg_stk, :se]
  port :i_d7stg_stk_si => [:i_d7stg_stk, :si]

  instance :i_div_expadd1_in1_dbl, DffS0, SIZE: 1
  port :div_expadd1_in1_dbl_in => [:i_div_expadd1_in1_dbl, :din]
  port :rclk => [:i_div_expadd1_in1_dbl, :clk]
  port [:i_div_expadd1_in1_dbl, :q] => :div_expadd1_in1_dbl
  port :se => [:i_div_expadd1_in1_dbl, :se]
  port :i_div_expadd1_in1_dbl_si => [:i_div_expadd1_in1_dbl, :si]

  instance :i_div_expadd1_in1_sng, DffS0, SIZE: 1
  port :div_expadd1_in1_sng_in => [:i_div_expadd1_in1_sng, :din]
  port :rclk => [:i_div_expadd1_in1_sng, :clk]
  port [:i_div_expadd1_in1_sng, :q] => :div_expadd1_in1_sng
  port :se => [:i_div_expadd1_in1_sng, :se]
  port :i_div_expadd1_in1_sng_si => [:i_div_expadd1_in1_sng, :si]

  instance :i_div_expadd2_in1_exp_out, DffrS246, SIZE: 1
  port :div_expadd2_in1_exp_out_in => [:i_div_expadd2_in1_exp_out, :din]
  port :rclk => [:i_div_expadd2_in1_exp_out, :clk]
  port :reset => [:i_div_expadd2_in1_exp_out, :rst]
  port [:i_div_expadd2_in1_exp_out, :q] => :div_expadd2_in1_exp_out
  port :se => [:i_div_expadd2_in1_exp_out, :se]
  port :i_div_expadd2_in1_exp_out_si => [:i_div_expadd2_in1_exp_out, :si]

  instance :i_div_expadd2_no_decr_inv, DffeS113, SIZE: 1
  port :div_expadd2_no_decr_inv_in => [:i_div_expadd2_no_decr_inv, :din]
  port :div_expadd2_no_decr_load => [:i_div_expadd2_no_decr_inv, :en]
  port :rclk => [:i_div_expadd2_no_decr_inv, :clk]
  port [:i_div_expadd2_no_decr_inv, :q] => :div_expadd2_no_decr_inv
  port :se => [:i_div_expadd2_no_decr_inv, :se]
  port :i_div_expadd2_no_decr_inv_si => [:i_div_expadd2_no_decr_inv, :si]

  behavior do
    reset <= (~div_ctl_rst_l)
    d1stg_denorm_sng_in1 <= (div_exp_in1_exp_eq_0 & d1stg_sngopa[0])
    d1stg_denorm_dbl_in1 <= (div_exp_in1_exp_eq_0 & d1stg_dblopa[0])
    d1stg_denorm_sng_in2 <= (div_exp_in2_exp_eq_0 & d1stg_sngopa[0])
    d1stg_denorm_dbl_in2 <= (div_exp_in2_exp_eq_0 & d1stg_dblopa[0])
    d1stg_norm_sng_in1 <= ((~div_exp_in1_exp_eq_0) & d1stg_sngopa[0])
    d1stg_norm_dbl_in1 <= ((~div_exp_in1_exp_eq_0) & d1stg_dblopa[0])
    d1stg_norm_sng_in2 <= ((~div_exp_in2_exp_eq_0) & d1stg_sngopa[0])
    d1stg_norm_dbl_in2 <= ((~div_exp_in2_exp_eq_0) & d1stg_dblopa[0])
    d1stg_snan_sng_in1 <= ((((~div_exp_in1_exp_neq_ffs) & (~div_frac_in1_54)) & div_frac_in1_53_32_neq_0) & d1stg_sngopa[1])
    d1stg_snan_dbl_in1 <= ((((~div_exp_in1_exp_neq_ffs) & (~div_frac_in1_51)) & div_frac_in1_50_0_neq_0) & d1stg_dblopa[1])
    d1stg_snan_sng_in2 <= ((((~div_exp_in2_exp_neq_ffs) & (~div_frac_in2_54)) & div_frac_in2_53_32_neq_0) & d1stg_sngopa[1])
    d1stg_snan_dbl_in2 <= ((((~div_exp_in2_exp_neq_ffs) & (~div_frac_in2_51)) & div_frac_in2_50_0_neq_0) & d1stg_dblopa[1])
    d1stg_qnan_sng_in1 <= (((~div_exp_in1_exp_neq_ffs) & div_frac_in1_54) & d1stg_sngopa[1])
    d1stg_qnan_dbl_in1 <= (((~div_exp_in1_exp_neq_ffs) & div_frac_in1_51) & d1stg_dblopa[1])
    d1stg_qnan_sng_in2 <= (((~div_exp_in2_exp_neq_ffs) & div_frac_in2_54) & d1stg_sngopa[1])
    d1stg_qnan_dbl_in2 <= (((~div_exp_in2_exp_neq_ffs) & div_frac_in2_51) & d1stg_dblopa[1])
    d1stg_snan_in1 <= (d1stg_snan_sng_in1 | d1stg_snan_dbl_in1)
    d1stg_snan_in2 <= (d1stg_snan_sng_in2 | d1stg_snan_dbl_in2)
    d1stg_qnan_in1 <= (d1stg_qnan_sng_in1 | d1stg_qnan_dbl_in1)
    d1stg_qnan_in2 <= (d1stg_qnan_sng_in2 | d1stg_qnan_dbl_in2)
    d1stg_nan_sng_in1 <= (((~div_exp_in1_exp_neq_ffs) & (div_frac_in1_54 | div_frac_in1_53_32_neq_0)) & d1stg_sngopa[2])
    d1stg_nan_dbl_in1 <= (((~div_exp_in1_exp_neq_ffs) & (div_frac_in1_51 | div_frac_in1_50_0_neq_0)) & d1stg_dblopa[2])
    d1stg_nan_sng_in2 <= (((~div_exp_in2_exp_neq_ffs) & (div_frac_in2_54 | div_frac_in2_53_32_neq_0)) & d1stg_sngopa[2])
    d1stg_nan_dbl_in2 <= (((~div_exp_in2_exp_neq_ffs) & (div_frac_in2_51 | div_frac_in2_50_0_neq_0)) & d1stg_dblopa[2])
    d1stg_nan_in1 <= (d1stg_nan_sng_in1 | d1stg_nan_dbl_in1)
    d1stg_nan_in2 <= (d1stg_nan_sng_in2 | d1stg_nan_dbl_in2)
    d1stg_nan_in <= (d1stg_nan_in1 | d1stg_nan_in2)
    d1stg_inf_sng_in1 <= ((((~div_exp_in1_exp_neq_ffs) & (~div_frac_in1_54)) & (~div_frac_in1_53_32_neq_0)) & d1stg_sngopa[2])
    d1stg_inf_dbl_in1 <= ((((~div_exp_in1_exp_neq_ffs) & (~div_frac_in1_51)) & (~div_frac_in1_50_0_neq_0)) & d1stg_dblopa[2])
    d1stg_inf_sng_in2 <= ((((~div_exp_in2_exp_neq_ffs) & (~div_frac_in2_54)) & (~div_frac_in2_53_32_neq_0)) & d1stg_sngopa[2])
    d1stg_inf_dbl_in2 <= ((((~div_exp_in2_exp_neq_ffs) & (~div_frac_in2_51)) & (~div_frac_in2_50_0_neq_0)) & d1stg_dblopa[2])
    d1stg_inf_in1 <= (d1stg_inf_sng_in1 | d1stg_inf_dbl_in1)
    d1stg_inf_in2 <= (d1stg_inf_sng_in2 | d1stg_inf_dbl_in2)
    d1stg_inf_in <= (d1stg_inf_in1 | d1stg_inf_in2)
    d1stg_2inf_in <= (d1stg_inf_in1 & d1stg_inf_in2)
    d1stg_infnan_sng_in1 <= ((~div_exp_in1_exp_neq_ffs) & d1stg_sngopa[3])
    d1stg_infnan_dbl_in1 <= ((~div_exp_in1_exp_neq_ffs) & d1stg_dblopa[3])
    d1stg_infnan_sng_in2 <= ((~div_exp_in2_exp_neq_ffs) & d1stg_sngopa[3])
    d1stg_infnan_dbl_in2 <= ((~div_exp_in2_exp_neq_ffs) & d1stg_dblopa[3])
    d1stg_infnan_in1 <= (d1stg_infnan_sng_in1 | d1stg_infnan_dbl_in1)
    d1stg_infnan_in2 <= (d1stg_infnan_sng_in2 | d1stg_infnan_dbl_in2)
    d1stg_infnan_in <= (d1stg_infnan_in1 | d1stg_infnan_in2)
    d1stg_zero_in1 <= ((div_exp_in1_exp_eq_0 & (~div_frac_in1_53_0_neq_0)) & (~div_frac_in1_54))
    d1stg_zero_in2 <= ((div_exp_in2_exp_eq_0 & (~div_frac_in2_53_0_neq_0)) & (~div_frac_in2_54))
    d1stg_zero_in <= (d1stg_zero_in1 | d1stg_zero_in2)
    d1stg_2zero_in <= (d1stg_zero_in1 & d1stg_zero_in2)
    d1stg_hold <= (((d1stg_div | d234stg_fdiv) | divs_cnt_lt_23) | divd_cnt_lt_52)
    d1stg_holda <= (((d1stg_div | d234stg_fdiv) | divs_cnt_lt_23a) | divd_cnt_lt_52a)
    d1stg_step <= (~d1stg_hold)
    d1stg_stepa <= (~d1stg_holda)
    d1stg_op_in <= (d1stg_stepa.replicate(8) & (inq_op & inq_div.replicate(8)))
    d1stg_div_in <= (inq_div & d1stg_stepa)
    d1stg_fdiv <= ((d1stg_op == lit(77, width: 8)) | (d1stg_op == lit(78, width: 8)))
    d1stg_fdivs <= (d1stg_op == lit(77, width: 8))
    d1stg_fdivd <= (d1stg_op == lit(78, width: 8))
    d1stg_opdec <= cat(d1stg_fdiv, d1stg_fdivs, d1stg_fdivd)
    d234stg_fdiv_in <= ((d1stg_fdiv | d2stg_fdiv) | d3stg_fdiv)
    d2stg_fdiv <= d2stg_opdec[2]
    d2stg_fdivs <= d2stg_opdec[1]
    d2stg_fdivd <= d2stg_opdec[0]
    d3stg_fdiv <= d3stg_opdec[2]
    d4stg_fdiv <= d4stg_opdec[2]
    d4stg_fdivs <= d4stg_opdec[1]
    d4stg_fdivd <= d4stg_opdec[0]
    d5stg_step <= ((~d5stg_fdiv) | d6stg_step)
    d5stg_fdivb_in <= (((d5stg_step & d4stg_fdiv) | ((~d5stg_step) & d5stg_fdiv)) & (~reset))
    d5stg_fdiv <= d5stg_opdec[2]
    d5stg_fdivs <= d5stg_opdec[1]
    d5stg_fdivd <= d5stg_opdec[0]
    _d6stg_step_1 = ((d5stg_fdivd & (div_cnt == lit(54, width: 6))) | (d5stg_fdivs & (div_cnt == lit(25, width: 6))))
    _d6stg_step_2 = (((cat(lit(0, width: 7), div_cnt) == div_exp1) & (div_exp1 != lit(0, width: 13))) | (((cat(lit(0, width: 7), div_cnt) == div_exp1) & (div_exp1 == lit(0, width: 13))) & d8stg_step))
    d6stg_step <= (_d6stg_step_1 | (d5stg_fdiv & (_d6stg_step_2 | (div_exp1[12] & d8stg_step))))
    d6stg_opdec_in <= (d6stg_step.replicate(3) & d5stg_opdec)
    d6stg_fdiv <= d6stg_opdec[2]
    d6stg_fdivs <= d6stg_opdec[1]
    d6stg_fdivd <= d6stg_opdec[0]
    d7stg_fdiv <= d7stg_opdec[2]
    d7stg_fdivs <= d7stg_opdec[1]
    d7stg_fdivd <= d7stg_opdec[0]
    d8stg_fdiv_in <= (((d8stg_step & (~reset)) & d7stg_fdiv) | (((~d8stg_step) & (~reset)) & d8stg_fdiv))
    d8stg_fdiv <= d8stg_opdec[2]
    d8stg_fdivs <= d8stg_opdec[1]
    d8stg_fdivd <= d8stg_opdec[0]
    d8stg_hold <= (d8stg_fdiv & (~div_dest_rdy))
    d8stg_step <= (~d8stg_hold)
    _div_pipe_active_in_3 = (((((d1stg_fdiv | d2stg_fdiv) | d3stg_fdiv) | (d4stg_fdiv | d5stg_fdiv)) | d6stg_fdiv) | d7stg_fdiv)
    div_pipe_active_in <= (_div_pipe_active_in_3 | d8stg_fdiv)
    _d1stg_sign_4 = ((d1stg_sign2 & (~(d2stg_snan_in1 & (~d2stg_snan_in2)))) & (~(d2stg_qnan_in1 & (~d2stg_nan_in2))))
    d1stg_sign <= ((((d1stg_sign1 & (~d2stg_snan_in2)) & (~(d2stg_qnan_in2 & (~d2stg_snan_in1)))) ^ _d1stg_sign_4) & (~(d2stg_2inf_in | d2stg_2zero_in)))
    div_bkend_step <= ((d5stg_fdiv & (div_cnt == lit(0, width: 6))) & d8stg_step)
    _div_id_out_in_5 = cat(
      (d1stg_id[4..2] == lit(7, width: 3)), (d1stg_id[4..2] == lit(6, width: 3)),
      (d1stg_id[4..2] == lit(5, width: 3)), (d1stg_id[4..2] == lit(4, width: 3)),
      (d1stg_id[4..2] == lit(3, width: 3)), (d1stg_id[4..2] == lit(2, width: 3)),
      (d1stg_id[4..2] == lit(1, width: 3)), (d1stg_id[4..2] == lit(0, width: 3)), d1stg_id[1..0]
    )
    div_id_out_in <= ((div_bkend_step.replicate(10) & _div_id_out_in_5) | ((~div_bkend_step).replicate(10) & div_id_out))
    div_cnt_plus1 <= (div_cnt + lit(1, width: 6)).resize(6)
    div_cnt_in <= (((d5stg_fdiv & d8stg_step).replicate(6) & div_cnt_plus1) | (d4stg_fdiv.replicate(6) & lit(0, width: 6)))
    div_cnt_step <= ((d5stg_fdiv & d8stg_step) | d4stg_fdiv)
    div_cnt_lt_step <= (((~d5stg_fdiv) | d6stg_step) | d8stg_step)
    divs_cnt_lt_23_in <= (d4stg_fdivs | ((d5stg_fdivs & (~d6stg_step)) & (div_cnt_plus1 < lit(23, width: 6))))
    divd_cnt_lt_52_in <= (d4stg_fdivd | ((d5stg_fdivd & (~d6stg_step)) & (div_cnt_plus1 < lit(52, width: 6))))
    div_exc_step <= ((d5stg_fdiv & (div_cnt == lit(0, width: 6))) & d8stg_step)
    div_of_mask_in <= (~(d1stg_infnan_in | d1stg_zero_in))
    div_nv_out_in <= (((d1stg_snan_in1 | d1stg_snan_in2) | d1stg_2inf_in) | d1stg_2zero_in)
    div_dz_out_in <= ((d1stg_zero_in2 & (~d1stg_zero_in1)) & (~d1stg_infnan_in1))
    _d7stg_in_of_6 = ((((~div_exp_out[12]) & d7stg_fdivd) & (div_exp_out[11] | reduce_and(div_exp_out[10..0]))) & div_of_mask)
    _d7stg_in_of_7 = (((~div_exp_out[12]) & d7stg_fdivs) & (reduce_or(div_exp_out[11..8]) | reduce_and(div_exp_out[7..0])))
    d7stg_in_of <= (_d7stg_in_of_6 | (_d7stg_in_of_7 & div_of_mask))
    _div_of_out_tmp1_in_8 = (((((~div_exp_out[12]) & d7stg_fdivd) & reduce_and(div_exp_out[10..1])) & d7stg_rndup) & div_of_mask)
    _div_of_out_tmp1_in_9 = (((((~div_exp_out[12]) & d7stg_fdivs) & reduce_and(div_exp_out[7..1])) & d7stg_rndup) & div_of_mask)
    div_of_out_tmp1_in <= (_div_of_out_tmp1_in_8 | _div_of_out_tmp1_in_9)
    div_of_out <= (div_of_out_tmp2 | (div_of_out_tmp1 & (~div_out_52_inv)))
    _div_uf_out_in_10 = (((~reduce_or(div_exp_out[11..0])) & ((div_frac_add_in1_neq_0 | d7stg_grd) | d7stg_stk)) & div_of_mask)
    div_uf_out_in <= (_div_uf_out_in_10 | (div_exp_out[12] & div_of_mask))
    div_nx_out_in <= (d7stg_grd | d7stg_stk)
    div_exc_out <= cat(div_nv_out, div_of_out, div_uf_out, div_dz_out, (div_nx_out | div_of_out))
    d1stg_spc_rslt <= ((d1stg_inf_in | d1stg_zero_in) & (~d1stg_nan_in))
    _div_norm_frac_in1_dbl_norm_11 = (((d1stg_fdiv & d1stg_norm_dbl_in1) & (~d1stg_snan_dbl_in2)) & ((~d1stg_qnan_dbl_in2) | d1stg_snan_dbl_in1))
    div_norm_frac_in1_dbl_norm <= (_div_norm_frac_in1_dbl_norm_11 & (~d1stg_spc_rslt))
    div_norm_frac_in1_dbl_dnrm <= ((((d1stg_fdiv & d1stg_denorm_dbl_in1) & (~d1stg_snan_dbl_in2)) & (~d1stg_qnan_dbl_in2)) & (~d1stg_spc_rslt))
    _div_norm_frac_in1_sng_norm_12 = (((d1stg_fdiv & d1stg_norm_sng_in1) & (~d1stg_snan_sng_in2)) & ((~d1stg_qnan_sng_in2) | d1stg_snan_sng_in1))
    div_norm_frac_in1_sng_norm <= (_div_norm_frac_in1_sng_norm_12 & (~d1stg_spc_rslt))
    div_norm_frac_in1_sng_dnrm <= ((((d1stg_fdiv & d1stg_denorm_sng_in1) & (~d1stg_snan_sng_in2)) & (~d1stg_qnan_sng_in2)) & (~d1stg_spc_rslt))
    _div_norm_frac_in2_dbl_norm_13 = ((((d2stg_fdiv & d2stg_norm_dbl_in2) & (~d2stg_infnan_in)) & (~d2stg_zero_in)) | (d1stg_fdiv & d1stg_snan_dbl_in2))
    div_norm_frac_in2_dbl_norm <= (_div_norm_frac_in2_dbl_norm_13 | ((d1stg_fdiv & d1stg_qnan_dbl_in2) & (~d1stg_snan_dbl_in1)))
    div_norm_frac_in2_dbl_dnrm <= (((d2stg_fdiv & d2stg_denorm_dbl_in2) & (~d2stg_infnan_in)) & (~d2stg_zero_in))
    _div_norm_frac_in2_sng_norm_14 = ((((d2stg_fdiv & d2stg_norm_sng_in2) & (~d2stg_infnan_in)) & (~d2stg_zero_in)) | (d1stg_fdiv & d1stg_snan_sng_in2))
    div_norm_frac_in2_sng_norm <= (_div_norm_frac_in2_sng_norm_14 | ((d1stg_fdiv & d1stg_qnan_sng_in2) & (~d1stg_snan_sng_in1)))
    div_norm_frac_in2_sng_dnrm <= (((d2stg_fdiv & d2stg_denorm_sng_in2) & (~d2stg_infnan_in)) & (~d2stg_zero_in))
    _div_norm_inf_15 = ((d1stg_inf_in1 & (~d1stg_infnan_in2)) | ((d1stg_zero_in2 & (~d1stg_infnan_in1)) & (~d1stg_zero_in1)))
    div_norm_inf <= ((d2stg_fdiv & (d2stg_infnan_in | d2stg_zero_in)) | (d1stg_fdiv & _div_norm_inf_15))
    div_norm_qnan <= (d1stg_fdiv & (d1stg_2inf_in | d1stg_2zero_in))
    _div_norm_zero_16 = ((d1stg_inf_in2 & (~d1stg_infnan_in1)) | ((d1stg_zero_in1 & (~d1stg_infnan_in2)) & (~d1stg_zero_in2)))
    div_norm_zero <= (d1stg_fdiv & _div_norm_zero_16)
    div_frac_add_in2_load <= (d4stg_fdiv | d6stg_fdiv)
    d6stg_frac_out_shl1 <= (((~div_frac_out_54) & (~div_exp_out[12])) & (div_exp_out[11..1] != lit(0, width: 11)))
    d6stg_frac_out_nosh <= (~d6stg_frac_out_shl1)
    div_frac_add_in1_add <= ((d5stg_fdiv & (~div_exp1[12])) & d8stg_step)
    div_frac_add_in1_load <= ((d4stg_fdiv | ((d5stg_fdiv & (~div_exp1[12])) & d8stg_step)) | d6stg_fdiv)
    d7stg_lsb_in <= ((d6stg_fdivd & d6stg_frac_2) | ((~d6stg_fdivd) & d6stg_frac_31))
    d7stg_grd_in <= ((d6stg_fdivd & d6stg_frac_1) | ((~d6stg_fdivd) & d6stg_frac_30))
    d7stg_stk_in <= (((d6stg_fdivd & d6stg_frac_0) | ((~d6stg_fdivd) & d6stg_frac_29)) | div_frac_add_in1_neq_0)
    _d7stg_rndup_17 = ((((div_rnd_mode == lit(2, width: 2)) & (~div_sign_out)) & (d7stg_grd | d7stg_stk)) | (((div_rnd_mode == lit(3, width: 2)) & div_sign_out) & (d7stg_grd | d7stg_stk)))
    _d7stg_rndup_18 = ((div_rnd_mode == lit(0, width: 2)) & ((d7stg_grd & d7stg_stk) | ((d7stg_grd & (~d7stg_stk)) & d7stg_lsb)))
    d7stg_rndup <= (_d7stg_rndup_17 | _d7stg_rndup_18)
    d7stg_rndup_inv <= (~d7stg_rndup)
    d7stg_to_0 <= (((div_rnd_mode == lit(1, width: 2)) | ((div_rnd_mode == lit(2, width: 2)) & div_sign_out)) | ((div_rnd_mode == lit(3, width: 2)) & (~div_sign_out)))
    d7stg_to_0_inv <= (~d7stg_to_0)
    div_frac_out_add_in1 <= ((d7stg_fdiv & (~d7stg_rndup)) & (~d7stg_in_of))
    div_frac_out_add <= ((d7stg_fdiv & d7stg_rndup) & (~d7stg_in_of))
    div_frac_out_shl1_dbl <= ((d5stg_fdivd & (~div_exp1[12])) & d8stg_step)
    div_frac_out_shl1_sng <= ((d5stg_fdivs & (~div_exp1[12])) & d8stg_step)
    div_frac_out_of <= (d7stg_fdiv & d7stg_in_of)
    div_frac_out_load <= (((d4stg_fdiv | d7stg_fdiv) | div_frac_out_shl1_dbl) | div_frac_out_shl1_sng)
    div_expadd1_in1_dbl_in <= (((d1stg_stepa & inq_op[1]) | ((~d1stg_stepa) & d1stg_dblopa[4])) & (~(((d1stg_fdiv | d2stg_fdiv) | d3stg_fdiv) & (~reset))))
    div_expadd1_in1_sng_in <= (((d1stg_stepa & inq_op[0]) | ((~d1stg_stepa) & d1stg_sngopa[4])) & (~(((d1stg_fdiv | d2stg_fdiv) | d3stg_fdiv) & (~reset))))
    div_expadd1_in2_exp_in2_dbl <= d2stg_fdivd
    div_expadd1_in2_exp_in2_sng <= d2stg_fdivs
    div_exp1_expadd1 <= (((d1stg_fdiv | ((d2stg_fdiv & (~d2stg_infnan_in)) & (~d2stg_zero_in))) | d3stg_fdiv) | d4stg_fdiv)
    div_exp1_0835 <= (d2stg_fdivd & d2stg_max_exp)
    div_exp1_0118 <= (d2stg_fdivs & d2stg_max_exp)
    div_exp1_zero <= (d2stg_fdiv & d2stg_zero_exp)
    d2stg_max_exp <= ((d2stg_nan_in | d2stg_inf_in1) | d2stg_zero_in2)
    d2stg_zero_exp <= ((d2stg_inf_in2 & (~d2stg_infnan_in1)) | ((d2stg_zero_in1 & (~d2stg_infnan_in2)) & (~d2stg_zero_in2)))
    div_exp1_load <= (((d1stg_fdiv | d2stg_fdiv) | d3stg_fdiv) | d4stg_fdiv)
    div_expadd2_in1_exp_out_in <= (d6stg_opdec_in[2] | d6stg_fdiv)
    _div_expadd2_no_decr_inv_in_19 = (((~d5stg_fdivs).replicate(12) & lit(53, width: 12)) | (d5stg_fdivs.replicate(12) & lit(24, width: 12)))
    div_expadd2_no_decr_inv_in <= (~((div_frac_out_53 | (div_exp1[11..0] == _div_expadd2_no_decr_inv_in_19)) | div_expadd2_12))
    div_expadd2_no_decr_load <= (d5stg_fdiv & d8stg_step)
    div_expadd2_cin <= (d5stg_fdiv | d7stg_fdiv)
    div_exp_out_zero <= (d7stg_fdiv & div_exp_out[12])
    div_exp_out_expadd22_inv <= (~(d6stg_fdiv | ((d5stg_fdiv & (div_cnt == lit(0, width: 6))) & d8stg_step)))
    _div_exp_out_expadd2_20 = (((d7stg_fdiv & d7stg_rndup) & (~d7stg_in_of)) | ((d5stg_fdiv & (div_cnt == lit(0, width: 6))) & d8stg_step))
    div_exp_out_expadd2 <= ((_div_exp_out_expadd2_20 | d6stg_fdiv) & (~div_exp_out_zero))
    div_exp_out_of <= (d7stg_fdiv & d7stg_in_of)
    div_exp_out_exp_out <= ((d7stg_fdiv & (~d7stg_in_of)) & (~div_exp_out_zero))
    div_exp_out_load <= ((((d5stg_fdiv & (div_cnt == lit(0, width: 6))) & d8stg_step) | d6stg_fdiv) | d7stg_fdiv)
    dffrl_div_ctl_si <= lit(0, width: 1)
    i_div_frac_in1_51_si <= lit(0, width: 1)
    i_div_frac_in1_54_si <= lit(0, width: 1)
    i_div_frac_in1_53_0_neq_0_si <= lit(0, width: 1)
    i_div_frac_in1_50_0_neq_0_si <= lit(0, width: 1)
    i_div_frac_in1_53_32_neq_0_si <= lit(0, width: 1)
    i_div_exp_in1_exp_eq_0_si <= lit(0, width: 1)
    i_div_exp_in1_exp_neq_ffs_si <= lit(0, width: 1)
    i_div_frac_in2_51_si <= lit(0, width: 1)
    i_div_frac_in2_54_si <= lit(0, width: 1)
    i_div_frac_in2_53_0_neq_0_si <= lit(0, width: 1)
    i_div_frac_in2_50_0_neq_0_si <= lit(0, width: 1)
    i_div_frac_in2_53_32_neq_0_si <= lit(0, width: 1)
    i_div_exp_in2_exp_eq_0_si <= lit(0, width: 1)
    i_div_exp_in2_exp_neq_ffs_si <= lit(0, width: 1)
    i_d2stg_denorm_sng_in2_si <= lit(0, width: 1)
    i_d2stg_denorm_dbl_in2_si <= lit(0, width: 1)
    i_d2stg_norm_sng_in2_si <= lit(0, width: 1)
    i_d2stg_norm_dbl_in2_si <= lit(0, width: 1)
    i_d2stg_snan_in1_si <= lit(0, width: 1)
    i_d2stg_snan_in2_si <= lit(0, width: 1)
    i_d2stg_qnan_in1_si <= lit(0, width: 1)
    i_d2stg_qnan_in2_si <= lit(0, width: 1)
    i_d2stg_nan_in2_si <= lit(0, width: 1)
    i_d2stg_nan_in_si <= lit(0, width: 1)
    i_d2stg_inf_in1_si <= lit(0, width: 1)
    i_d2stg_inf_in2_si <= lit(0, width: 1)
    i_d2stg_2inf_in_si <= lit(0, width: 1)
    i_d2stg_infnan_in1_si <= lit(0, width: 1)
    i_d2stg_infnan_in2_si <= lit(0, width: 1)
    i_d2stg_infnan_in_si <= lit(0, width: 1)
    i_d2stg_zero_in1_si <= lit(0, width: 1)
    i_d2stg_zero_in2_si <= lit(0, width: 1)
    i_d2stg_zero_in_si <= lit(0, width: 1)
    i_d2stg_2zero_in_si <= lit(0, width: 1)
    d1stg_op <= i_d1stg_op_q
    i_d1stg_op_si <= lit(0, width: 8)
    i_d1stg_div_si <= lit(0, width: 1)
    i_d1stg_sngopa_din <= inq_op[0].replicate(5)
    d1stg_sngopa <= i_d1stg_sngopa_q
    i_d1stg_sngopa_si <= lit(0, width: 5)
    i_d1stg_dblop_din <= inq_op[1]
    i_d1stg_dblop_si <= lit(0, width: 1)
    i_d1stg_dblopa_din <= inq_op[1].replicate(5)
    d1stg_dblopa <= i_d1stg_dblopa_q
    i_d1stg_dblopa_si <= lit(0, width: 5)
    d2stg_opdec <= i_d2stg_opdec_q
    i_d2stg_opdec_si <= lit(0, width: 3)
    i_d234stg_fdiv_si <= lit(0, width: 1)
    d3stg_opdec <= i_d3stg_opdec_q
    i_d3stg_opdec_si <= lit(0, width: 3)
    d4stg_opdec <= i_d4stg_opdec_q
    i_d4stg_opdec_si <= lit(0, width: 3)
    d5stg_opdec <= i_d5stg_opdec_q
    i_d5stg_opdec_si <= lit(0, width: 3)
    i_d5stg_fdiva_si <= lit(0, width: 1)
    i_d5stg_fdivb_si <= lit(0, width: 1)
    d6stg_opdec <= i_d6stg_opdec_q
    i_d6stg_opdec_si <= lit(0, width: 3)
    d7stg_opdec <= i_d7stg_opdec_q
    i_d7stg_opdec_si <= lit(0, width: 3)
    d8stg_opdec <= i_d8stg_opdec_q
    i_d8stg_opdec_si <= lit(0, width: 3)
    i_div_pipe_active_en <= lit(1, width: 1)
    i_div_pipe_active_si <= lit(0, width: 1)
    d1stg_rnd_mode <= i_d1stg_rnd_mode_q
    i_d1stg_rnd_mode_si <= lit(0, width: 2)
    d1stg_id <= i_d1stg_id_q
    i_d1stg_id_si <= lit(0, width: 5)
    i_d1stg_sign1_si <= lit(0, width: 1)
    i_d1stg_sign2_si <= lit(0, width: 1)
    div_rnd_mode <= i_div_rnd_mode_q
    i_div_rnd_mode_si <= lit(0, width: 2)
    div_id_out <= i_div_id_out_q
    i_div_id_out_si <= lit(0, width: 10)
    i_div_sign_out_si <= lit(0, width: 1)
    div_cnt <= i_div_cnt_q
    i_div_cnt_si <= lit(0, width: 6)
    i_divs_cnt_lt_23_si <= lit(0, width: 1)
    i_divs_cnt_lt_23a_si <= lit(0, width: 1)
    i_divd_cnt_lt_52_si <= lit(0, width: 1)
    i_divd_cnt_lt_52a_si <= lit(0, width: 1)
    i_div_of_mask_si <= lit(0, width: 1)
    i_div_nv_out_si <= lit(0, width: 1)
    i_div_dz_out_si <= lit(0, width: 1)
    i_div_of_out_tmp1_si <= lit(0, width: 1)
    i_div_of_out_tmp2_si <= lit(0, width: 1)
    i_div_out_52_inv_si <= lit(0, width: 1)
    i_div_uf_out_si <= lit(0, width: 1)
    i_div_nx_out_si <= lit(0, width: 1)
    i_d7stg_lsb_si <= lit(0, width: 1)
    i_d7stg_grd_si <= lit(0, width: 1)
    i_d7stg_stk_si <= lit(0, width: 1)
    i_div_expadd1_in1_dbl_si <= lit(0, width: 1)
    i_div_expadd1_in1_sng_si <= lit(0, width: 1)
    i_div_expadd2_in1_exp_out_si <= lit(0, width: 1)
    i_div_expadd2_no_decr_inv_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end
