# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_add.v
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

# design/sys/iop/fpu/rtl/fpu_add.v:27 (fixed configuration)
class FpuAdd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_add"
  end

  input :inq_op, width: 8
  input :inq_rnd_mode, width: 2
  input :inq_id, width: 5
  input :inq_fcc, width: 2
  input :inq_in1, width: 64
  input :inq_in1_50_0_neq_0
  input :inq_in1_53_32_neq_0
  input :inq_in1_exp_eq_0
  input :inq_in1_exp_neq_ffs
  input :inq_in2, width: 64
  input :inq_in2_50_0_neq_0
  input :inq_in2_53_32_neq_0
  input :inq_in2_exp_eq_0
  input :inq_in2_exp_neq_ffs
  input :inq_add
  input :add_dest_rdy
  input :fadd_clken_l
  input :arst_l
  input :grst_l
  input :rclk
  output :add_pipe_active
  output :a1stg_step
  output :a6stg_fadd_in
  output :add_id_out_in, width: 10
  output :a6stg_fcmpop
  output :add_exc_out, width: 5
  output :a6stg_dbl_dst
  output :a6stg_sng_dst
  output :a6stg_long_dst
  output :a6stg_int_dst
  output :add_sign_out
  output :add_exp_out, width: 11
  output :add_frac_out, width: 64
  output :add_cc_out, width: 2
  output :add_fcc_out, width: 2
  input :se_add_exp
  input :se_add_frac
  input :si
  output :so

  wire :a1stg_denorm_sng_in1
  wire :a1stg_denorm_dbl_in1
  wire :a1stg_denorm_sng_in2
  wire :a1stg_denorm_dbl_in2
  wire :a1stg_norm_sng_in1
  wire :a1stg_norm_dbl_in1
  wire :a1stg_norm_sng_in2
  wire :a1stg_norm_dbl_in2
  wire :a1stg_stepa
  wire :a1stg_sngop
  wire :a1stg_intlngop
  wire :a1stg_fsdtoix
  wire :a1stg_fstod
  wire :a1stg_fstoi
  wire :a1stg_fstox
  wire :a1stg_fdtoi
  wire :a1stg_fdtox
  wire :a1stg_faddsubs
  wire :a1stg_faddsubd
  wire :a1stg_fdtos
  wire :a2stg_faddsubop
  wire :a2stg_fsdtoix_fdtos
  wire :a2stg_fitos
  wire :a2stg_fitod
  wire :a2stg_fxtos
  wire :a2stg_fxtod
  wire :a3stg_faddsubop
  wire :a3stg_faddsubopa, width: 2
  wire :a4stg_dblop
  wire :a6stg_step
  wire :a3stg_sub_in
  wire :a4stg_in_of
  wire :a2stg_frac1_in_frac1
  wire :a2stg_frac1_in_frac2
  wire :a1stg_2nan_in_inv
  wire :a1stg_faddsubop_inv
  wire :a2stg_frac1_in_qnan
  wire :a2stg_frac1_in_nv
  wire :a2stg_frac1_in_nv_dbl
  wire :a2stg_frac2_in_frac1
  wire :a2stg_frac2_in_qnan
  wire :a2stg_shr_cnt_in, width: 6
  wire :a2stg_shr_cnt_5_inv_in
  wire :a2stg_shr_frac2_shr_int
  wire :a2stg_shr_frac2_shr_dbl
  wire :a2stg_shr_frac2_shr_sng
  wire :a2stg_shr_frac2_max
  wire :a2stg_sub_step
  wire :a2stg_fracadd_frac2_inv_in
  wire :a2stg_fracadd_frac2_inv_shr1_in
  wire :a2stg_fracadd_frac2
  wire :a2stg_fracadd_cin_in
  wire :a3stg_exp_7ff
  wire :a3stg_exp_ff
  wire :a3stg_exp_add
  wire :a2stg_expdec_neq_0
  wire :a3stg_exp10_0_eq0
  wire :a3stg_exp10_1_eq0
  wire :a3stg_fdtos_inv
  wire :a4stg_fixtos_fxtod_inv
  wire :a4stg_rnd_frac_add_inv
  wire :a4stg_shl_cnt_in, width: 10
  wire :a4stg_rnd_sng
  wire :a4stg_rnd_dbl
  wire :add_frac_out_rndadd
  wire :add_frac_out_rnd_frac
  wire :add_frac_out_shl
  wire :a4stg_to_0
  wire :add_exp_out_expinc
  wire :add_exp_out_exp
  wire :add_exp_out_exp1
  wire :add_exp_out_expadd
  wire :a4stg_to_0_inv
  wire :a1stg_expadd3_11
  wire :a1stg_expadd1_11_0, width: 12
  wire :a1stg_expadd4_inv, width: 11
  wire :a1stg_expadd2_5_0, width: 6
  wire :a2stg_exp, width: 12
  wire :a2stg_expadd, width: 13
  wire :a3stg_exp_10_0, width: 11
  wire :a4stg_exp_11_0, width: 12
  wire :a1stg_in2_neq_in1_frac
  wire :a1stg_in2_gt_in1_frac
  wire :a1stg_in2_eq_in1_exp
  wire :a2stg_frac2_63
  wire :a2stg_frac2hi_neq_0
  wire :a2stg_frac2lo_neq_0
  wire :a3stg_fsdtoix_nx
  wire :a3stg_fsdtoi_nx
  wire :a3stg_denorm
  wire :a3stg_denorm_inv
  wire :a3stg_lead0, width: 6
  wire :a4stg_round
  wire :a4stg_shl_cnt, width: 6
  wire :a4stg_denorm_inv
  wire :a3stg_inc_exp_inv
  wire :a3stg_same_exp_inv
  wire :a3stg_dec_exp_inv
  wire :a4stg_rnd_frac_40
  wire :a4stg_rnd_frac_39
  wire :a4stg_rnd_frac_11
  wire :a4stg_rnd_frac_10
  wire :a4stg_rndadd_cout
  wire :a4stg_frac_9_0_nx
  wire :a4stg_frac_dbl_nx
  wire :a4stg_frac_38_0_nx
  wire :a4stg_frac_sng_nx
  wire :a4stg_frac_neq_0
  wire :a4stg_shl_data_neq_0
  wire :add_of_out_cout
  wire :scan_out_fpu_add_ctl
  wire :scan_out_fpu_add_exp_dp
  wire :fpu_add_ctl_inq_in1_51
  wire :fpu_add_ctl_inq_in1_54
  wire :fpu_add_ctl_inq_in1_63
  wire :fpu_add_ctl_inq_in2_51
  wire :fpu_add_ctl_inq_in2_54
  wire :fpu_add_ctl_inq_in2_63
  wire :fpu_add_ctl_a2stg_expadd, width: 12
  wire :fpu_add_ctl_a3stg_faddsubopa, width: 2
  wire :fpu_add_ctl_add_id_out_in, width: 10
  wire :fpu_add_ctl_add_fcc_out, width: 2
  wire :fpu_add_ctl_add_cc_out, width: 2
  wire :fpu_add_ctl_add_exc_out, width: 5
  wire :fpu_add_ctl_a2stg_shr_cnt_in, width: 6
  wire :fpu_add_ctl_a4stg_shl_cnt_in, width: 10
  wire :fpu_add_exp_dp_inq_in1, width: 11
  wire :fpu_add_exp_dp_inq_in2, width: 11
  wire :fpu_add_exp_dp_inq_op, width: 2
  wire :fpu_add_exp_dp_inq_op_7
  wire :fpu_add_exp_dp_a1stg_expadd1_11_0, width: 12
  wire :fpu_add_exp_dp_a1stg_expadd4_inv, width: 11
  wire :fpu_add_exp_dp_a1stg_expadd2_5_0, width: 6
  wire :fpu_add_exp_dp_a2stg_exp, width: 12
  wire :fpu_add_exp_dp_a2stg_expadd, width: 13
  wire :fpu_add_exp_dp_a3stg_exp_10_0, width: 11
  wire :fpu_add_exp_dp_a4stg_exp_11_0, width: 12
  wire :fpu_add_exp_dp_add_exp_out, width: 11
  wire :fpu_add_frac_dp_inq_in1, width: 63
  wire :fpu_add_frac_dp_a2stg_expadd_11
  wire :fpu_add_frac_dp_a2stg_exp, width: 6
  wire :fpu_add_frac_dp_a3stg_exp_0
  wire :fpu_add_frac_dp_a3stg_lead0, width: 6
  wire :fpu_add_frac_dp_a4stg_shl_cnt, width: 6
  wire :fpu_add_frac_dp_add_frac_out, width: 64

  instance :fpu_add_ctl, FpuAddCtl
  port :fpu_add_ctl_inq_in1_51 => [:fpu_add_ctl, :inq_in1_51]
  port :fpu_add_ctl_inq_in1_54 => [:fpu_add_ctl, :inq_in1_54]
  port :fpu_add_ctl_inq_in1_63 => [:fpu_add_ctl, :inq_in1_63]
  port :inq_in1_50_0_neq_0 => [:fpu_add_ctl, :inq_in1_50_0_neq_0]
  port :inq_in1_53_32_neq_0 => [:fpu_add_ctl, :inq_in1_53_32_neq_0]
  port :inq_in1_exp_eq_0 => [:fpu_add_ctl, :inq_in1_exp_eq_0]
  port :inq_in1_exp_neq_ffs => [:fpu_add_ctl, :inq_in1_exp_neq_ffs]
  port :fpu_add_ctl_inq_in2_51 => [:fpu_add_ctl, :inq_in2_51]
  port :fpu_add_ctl_inq_in2_54 => [:fpu_add_ctl, :inq_in2_54]
  port :fpu_add_ctl_inq_in2_63 => [:fpu_add_ctl, :inq_in2_63]
  port :inq_in2_50_0_neq_0 => [:fpu_add_ctl, :inq_in2_50_0_neq_0]
  port :inq_in2_53_32_neq_0 => [:fpu_add_ctl, :inq_in2_53_32_neq_0]
  port :inq_in2_exp_eq_0 => [:fpu_add_ctl, :inq_in2_exp_eq_0]
  port :inq_in2_exp_neq_ffs => [:fpu_add_ctl, :inq_in2_exp_neq_ffs]
  port :inq_op => [:fpu_add_ctl, :inq_op]
  port :inq_rnd_mode => [:fpu_add_ctl, :inq_rnd_mode]
  port :inq_id => [:fpu_add_ctl, :inq_id]
  port :inq_fcc => [:fpu_add_ctl, :inq_fcc]
  port :inq_add => [:fpu_add_ctl, :inq_add]
  port :add_dest_rdy => [:fpu_add_ctl, :add_dest_rdy]
  port :a1stg_in2_neq_in1_frac => [:fpu_add_ctl, :a1stg_in2_neq_in1_frac]
  port :a1stg_in2_gt_in1_frac => [:fpu_add_ctl, :a1stg_in2_gt_in1_frac]
  port :a1stg_in2_eq_in1_exp => [:fpu_add_ctl, :a1stg_in2_eq_in1_exp]
  port :a1stg_expadd1_11_0 => [:fpu_add_ctl, :a1stg_expadd1]
  port :fpu_add_ctl_a2stg_expadd => [:fpu_add_ctl, :a2stg_expadd]
  port :a2stg_frac2hi_neq_0 => [:fpu_add_ctl, :a2stg_frac2hi_neq_0]
  port :a2stg_frac2lo_neq_0 => [:fpu_add_ctl, :a2stg_frac2lo_neq_0]
  port :a2stg_exp => [:fpu_add_ctl, :a2stg_exp]
  port :a3stg_fsdtoix_nx => [:fpu_add_ctl, :a3stg_fsdtoix_nx]
  port :a3stg_fsdtoi_nx => [:fpu_add_ctl, :a3stg_fsdtoi_nx]
  port :a2stg_frac2_63 => [:fpu_add_ctl, :a2stg_frac2_63]
  port :a4stg_exp_11_0 => [:fpu_add_ctl, :a4stg_exp]
  port :add_of_out_cout => [:fpu_add_ctl, :add_of_out_cout]
  port :a4stg_frac_neq_0 => [:fpu_add_ctl, :a4stg_frac_neq_0]
  port :a4stg_shl_data_neq_0 => [:fpu_add_ctl, :a4stg_shl_data_neq_0]
  port :a4stg_frac_dbl_nx => [:fpu_add_ctl, :a4stg_frac_dbl_nx]
  port :a4stg_frac_sng_nx => [:fpu_add_ctl, :a4stg_frac_sng_nx]
  port :a1stg_expadd2_5_0 => [:fpu_add_ctl, :a1stg_expadd2]
  port :a1stg_expadd4_inv => [:fpu_add_ctl, :a1stg_expadd4_inv]
  port :a3stg_denorm => [:fpu_add_ctl, :a3stg_denorm]
  port :a3stg_denorm_inv => [:fpu_add_ctl, :a3stg_denorm_inv]
  port :a4stg_denorm_inv => [:fpu_add_ctl, :a4stg_denorm_inv]
  port :a3stg_exp_10_0 => [:fpu_add_ctl, :a3stg_exp]
  port :a4stg_round => [:fpu_add_ctl, :a4stg_round]
  port :a3stg_lead0 => [:fpu_add_ctl, :a3stg_lead0]
  port :a4stg_rnd_frac_40 => [:fpu_add_ctl, :a4stg_rnd_frac_40]
  port :a4stg_rnd_frac_39 => [:fpu_add_ctl, :a4stg_rnd_frac_39]
  port :a4stg_rnd_frac_11 => [:fpu_add_ctl, :a4stg_rnd_frac_11]
  port :a4stg_rnd_frac_10 => [:fpu_add_ctl, :a4stg_rnd_frac_10]
  port :a4stg_frac_38_0_nx => [:fpu_add_ctl, :a4stg_frac_38_0_nx]
  port :a4stg_frac_9_0_nx => [:fpu_add_ctl, :a4stg_frac_9_0_nx]
  port :arst_l => [:fpu_add_ctl, :arst_l]
  port :grst_l => [:fpu_add_ctl, :grst_l]
  port :rclk => [:fpu_add_ctl, :rclk]
  port [:fpu_add_ctl, :add_pipe_active] => :add_pipe_active
  port [:fpu_add_ctl, :a1stg_denorm_sng_in1] => :a1stg_denorm_sng_in1
  port [:fpu_add_ctl, :a1stg_denorm_dbl_in1] => :a1stg_denorm_dbl_in1
  port [:fpu_add_ctl, :a1stg_denorm_sng_in2] => :a1stg_denorm_sng_in2
  port [:fpu_add_ctl, :a1stg_denorm_dbl_in2] => :a1stg_denorm_dbl_in2
  port [:fpu_add_ctl, :a1stg_norm_sng_in1] => :a1stg_norm_sng_in1
  port [:fpu_add_ctl, :a1stg_norm_dbl_in1] => :a1stg_norm_dbl_in1
  port [:fpu_add_ctl, :a1stg_norm_sng_in2] => :a1stg_norm_sng_in2
  port [:fpu_add_ctl, :a1stg_norm_dbl_in2] => :a1stg_norm_dbl_in2
  port [:fpu_add_ctl, :a1stg_step] => :a1stg_step
  port [:fpu_add_ctl, :a1stg_stepa] => :a1stg_stepa
  port [:fpu_add_ctl, :a1stg_sngop] => :a1stg_sngop
  port [:fpu_add_ctl, :a1stg_intlngop] => :a1stg_intlngop
  port [:fpu_add_ctl, :a1stg_fsdtoix] => :a1stg_fsdtoix
  port [:fpu_add_ctl, :a1stg_fstod] => :a1stg_fstod
  port [:fpu_add_ctl, :a1stg_fstoi] => :a1stg_fstoi
  port [:fpu_add_ctl, :a1stg_fstox] => :a1stg_fstox
  port [:fpu_add_ctl, :a1stg_fdtoi] => :a1stg_fdtoi
  port [:fpu_add_ctl, :a1stg_fdtox] => :a1stg_fdtox
  port [:fpu_add_ctl, :a1stg_faddsubs] => :a1stg_faddsubs
  port [:fpu_add_ctl, :a1stg_faddsubd] => :a1stg_faddsubd
  port [:fpu_add_ctl, :a1stg_fdtos] => :a1stg_fdtos
  port [:fpu_add_ctl, :a2stg_faddsubop] => :a2stg_faddsubop
  port [:fpu_add_ctl, :a2stg_fsdtoix_fdtos] => :a2stg_fsdtoix_fdtos
  port [:fpu_add_ctl, :a2stg_fitos] => :a2stg_fitos
  port [:fpu_add_ctl, :a2stg_fitod] => :a2stg_fitod
  port [:fpu_add_ctl, :a2stg_fxtos] => :a2stg_fxtos
  port [:fpu_add_ctl, :a2stg_fxtod] => :a2stg_fxtod
  port [:fpu_add_ctl, :a3stg_faddsubop] => :a3stg_faddsubop
  port [:fpu_add_ctl, :a3stg_faddsubopa] => :fpu_add_ctl_a3stg_faddsubopa
  port [:fpu_add_ctl, :a4stg_dblop] => :a4stg_dblop
  port [:fpu_add_ctl, :a6stg_fadd_in] => :a6stg_fadd_in
  port [:fpu_add_ctl, :add_id_out_in] => :fpu_add_ctl_add_id_out_in
  port [:fpu_add_ctl, :add_fcc_out] => :fpu_add_ctl_add_fcc_out
  port [:fpu_add_ctl, :a6stg_dbl_dst] => :a6stg_dbl_dst
  port [:fpu_add_ctl, :a6stg_sng_dst] => :a6stg_sng_dst
  port [:fpu_add_ctl, :a6stg_long_dst] => :a6stg_long_dst
  port [:fpu_add_ctl, :a6stg_int_dst] => :a6stg_int_dst
  port [:fpu_add_ctl, :a6stg_fcmpop] => :a6stg_fcmpop
  port [:fpu_add_ctl, :a6stg_step] => :a6stg_step
  port [:fpu_add_ctl, :a3stg_sub_in] => :a3stg_sub_in
  port [:fpu_add_ctl, :add_sign_out] => :add_sign_out
  port [:fpu_add_ctl, :add_cc_out] => :fpu_add_ctl_add_cc_out
  port [:fpu_add_ctl, :a4stg_in_of] => :a4stg_in_of
  port [:fpu_add_ctl, :add_exc_out] => :fpu_add_ctl_add_exc_out
  port [:fpu_add_ctl, :a2stg_frac1_in_frac1] => :a2stg_frac1_in_frac1
  port [:fpu_add_ctl, :a2stg_frac1_in_frac2] => :a2stg_frac1_in_frac2
  port [:fpu_add_ctl, :a1stg_2nan_in_inv] => :a1stg_2nan_in_inv
  port [:fpu_add_ctl, :a1stg_faddsubop_inv] => :a1stg_faddsubop_inv
  port [:fpu_add_ctl, :a2stg_frac1_in_qnan] => :a2stg_frac1_in_qnan
  port [:fpu_add_ctl, :a2stg_frac1_in_nv] => :a2stg_frac1_in_nv
  port [:fpu_add_ctl, :a2stg_frac1_in_nv_dbl] => :a2stg_frac1_in_nv_dbl
  port [:fpu_add_ctl, :a2stg_frac2_in_frac1] => :a2stg_frac2_in_frac1
  port [:fpu_add_ctl, :a2stg_frac2_in_qnan] => :a2stg_frac2_in_qnan
  port [:fpu_add_ctl, :a2stg_shr_cnt_in] => :fpu_add_ctl_a2stg_shr_cnt_in
  port [:fpu_add_ctl, :a2stg_shr_cnt_5_inv_in] => :a2stg_shr_cnt_5_inv_in
  port [:fpu_add_ctl, :a2stg_shr_frac2_shr_int] => :a2stg_shr_frac2_shr_int
  port [:fpu_add_ctl, :a2stg_shr_frac2_shr_dbl] => :a2stg_shr_frac2_shr_dbl
  port [:fpu_add_ctl, :a2stg_shr_frac2_shr_sng] => :a2stg_shr_frac2_shr_sng
  port [:fpu_add_ctl, :a2stg_shr_frac2_max] => :a2stg_shr_frac2_max
  port [:fpu_add_ctl, :a2stg_sub_step] => :a2stg_sub_step
  port [:fpu_add_ctl, :a2stg_fracadd_frac2_inv_in] => :a2stg_fracadd_frac2_inv_in
  port [:fpu_add_ctl, :a2stg_fracadd_frac2_inv_shr1_in] => :a2stg_fracadd_frac2_inv_shr1_in
  port [:fpu_add_ctl, :a2stg_fracadd_frac2] => :a2stg_fracadd_frac2
  port [:fpu_add_ctl, :a2stg_fracadd_cin_in] => :a2stg_fracadd_cin_in
  port [:fpu_add_ctl, :a3stg_exp_7ff] => :a3stg_exp_7ff
  port [:fpu_add_ctl, :a3stg_exp_ff] => :a3stg_exp_ff
  port [:fpu_add_ctl, :a3stg_exp_add] => :a3stg_exp_add
  port [:fpu_add_ctl, :a2stg_expdec_neq_0] => :a2stg_expdec_neq_0
  port [:fpu_add_ctl, :a3stg_exp10_0_eq0] => :a3stg_exp10_0_eq0
  port [:fpu_add_ctl, :a3stg_exp10_1_eq0] => :a3stg_exp10_1_eq0
  port [:fpu_add_ctl, :a3stg_fdtos_inv] => :a3stg_fdtos_inv
  port [:fpu_add_ctl, :a4stg_fixtos_fxtod_inv] => :a4stg_fixtos_fxtod_inv
  port [:fpu_add_ctl, :a4stg_rnd_frac_add_inv] => :a4stg_rnd_frac_add_inv
  port [:fpu_add_ctl, :a4stg_shl_cnt_in] => :fpu_add_ctl_a4stg_shl_cnt_in
  port [:fpu_add_ctl, :a4stg_rnd_sng] => :a4stg_rnd_sng
  port [:fpu_add_ctl, :a4stg_rnd_dbl] => :a4stg_rnd_dbl
  port [:fpu_add_ctl, :add_frac_out_rndadd] => :add_frac_out_rndadd
  port [:fpu_add_ctl, :add_frac_out_rnd_frac] => :add_frac_out_rnd_frac
  port [:fpu_add_ctl, :add_frac_out_shl] => :add_frac_out_shl
  port [:fpu_add_ctl, :a4stg_to_0] => :a4stg_to_0
  port [:fpu_add_ctl, :add_exp_out_expinc] => :add_exp_out_expinc
  port [:fpu_add_ctl, :add_exp_out_exp] => :add_exp_out_exp
  port [:fpu_add_ctl, :add_exp_out_exp1] => :add_exp_out_exp1
  port [:fpu_add_ctl, :add_exp_out_expadd] => :add_exp_out_expadd
  port [:fpu_add_ctl, :a4stg_to_0_inv] => :a4stg_to_0_inv
  port :se_add_exp => [:fpu_add_ctl, :se]
  port :si => [:fpu_add_ctl, :si]
  port [:fpu_add_ctl, :so] => :scan_out_fpu_add_ctl

  instance :fpu_add_exp_dp, FpuAddExpDp
  port :fpu_add_exp_dp_inq_in1 => [:fpu_add_exp_dp, :inq_in1]
  port :fpu_add_exp_dp_inq_in2 => [:fpu_add_exp_dp, :inq_in2]
  port :fpu_add_exp_dp_inq_op => [:fpu_add_exp_dp, :inq_op]
  port :fpu_add_exp_dp_inq_op_7 => [:fpu_add_exp_dp, :inq_op_7]
  port :a1stg_stepa => [:fpu_add_exp_dp, :a1stg_step]
  port :a1stg_faddsubd => [:fpu_add_exp_dp, :a1stg_faddsubd]
  port :a1stg_faddsubs => [:fpu_add_exp_dp, :a1stg_faddsubs]
  port :a1stg_fsdtoix => [:fpu_add_exp_dp, :a1stg_fsdtoix]
  port :a6stg_step => [:fpu_add_exp_dp, :a6stg_step]
  port :a1stg_fstod => [:fpu_add_exp_dp, :a1stg_fstod]
  port :a1stg_fdtos => [:fpu_add_exp_dp, :a1stg_fdtos]
  port :a1stg_fstoi => [:fpu_add_exp_dp, :a1stg_fstoi]
  port :a1stg_fstox => [:fpu_add_exp_dp, :a1stg_fstox]
  port :a1stg_fdtoi => [:fpu_add_exp_dp, :a1stg_fdtoi]
  port :a1stg_fdtox => [:fpu_add_exp_dp, :a1stg_fdtox]
  port :a2stg_fsdtoix_fdtos => [:fpu_add_exp_dp, :a2stg_fsdtoix_fdtos]
  port :a2stg_faddsubop => [:fpu_add_exp_dp, :a2stg_faddsubop]
  port :a2stg_fitos => [:fpu_add_exp_dp, :a2stg_fitos]
  port :a2stg_fitod => [:fpu_add_exp_dp, :a2stg_fitod]
  port :a2stg_fxtos => [:fpu_add_exp_dp, :a2stg_fxtos]
  port :a2stg_fxtod => [:fpu_add_exp_dp, :a2stg_fxtod]
  port :a3stg_exp_7ff => [:fpu_add_exp_dp, :a3stg_exp_7ff]
  port :a3stg_exp_ff => [:fpu_add_exp_dp, :a3stg_exp_ff]
  port :a3stg_exp_add => [:fpu_add_exp_dp, :a3stg_exp_add]
  port :a3stg_inc_exp_inv => [:fpu_add_exp_dp, :a3stg_inc_exp_inv]
  port :a3stg_same_exp_inv => [:fpu_add_exp_dp, :a3stg_same_exp_inv]
  port :a3stg_dec_exp_inv => [:fpu_add_exp_dp, :a3stg_dec_exp_inv]
  port :a3stg_faddsubop => [:fpu_add_exp_dp, :a3stg_faddsubop]
  port :a3stg_fdtos_inv => [:fpu_add_exp_dp, :a3stg_fdtos_inv]
  port :a4stg_fixtos_fxtod_inv => [:fpu_add_exp_dp, :a4stg_fixtos_fxtod_inv]
  port :a4stg_shl_cnt => [:fpu_add_exp_dp, :a4stg_shl_cnt]
  port :a4stg_denorm_inv => [:fpu_add_exp_dp, :a4stg_denorm_inv]
  port :a4stg_rndadd_cout => [:fpu_add_exp_dp, :a4stg_rndadd_cout]
  port :add_exp_out_expinc => [:fpu_add_exp_dp, :add_exp_out_expinc]
  port :add_exp_out_exp => [:fpu_add_exp_dp, :add_exp_out_exp]
  port :add_exp_out_exp1 => [:fpu_add_exp_dp, :add_exp_out_exp1]
  port :a4stg_in_of => [:fpu_add_exp_dp, :a4stg_in_of]
  port :add_exp_out_expadd => [:fpu_add_exp_dp, :add_exp_out_expadd]
  port :a4stg_dblop => [:fpu_add_exp_dp, :a4stg_dblop]
  port :a4stg_to_0_inv => [:fpu_add_exp_dp, :a4stg_to_0_inv]
  port :fadd_clken_l => [:fpu_add_exp_dp, :fadd_clken_l]
  port :rclk => [:fpu_add_exp_dp, :rclk]
  port [:fpu_add_exp_dp, :a1stg_expadd3_11] => :a1stg_expadd3_11
  port [:fpu_add_exp_dp, :a1stg_expadd1_11_0] => :fpu_add_exp_dp_a1stg_expadd1_11_0
  port [:fpu_add_exp_dp, :a1stg_expadd4_inv] => :fpu_add_exp_dp_a1stg_expadd4_inv
  port [:fpu_add_exp_dp, :a1stg_expadd2_5_0] => :fpu_add_exp_dp_a1stg_expadd2_5_0
  port [:fpu_add_exp_dp, :a2stg_exp] => :fpu_add_exp_dp_a2stg_exp
  port [:fpu_add_exp_dp, :a2stg_expadd] => :fpu_add_exp_dp_a2stg_expadd
  port [:fpu_add_exp_dp, :a3stg_exp_10_0] => :fpu_add_exp_dp_a3stg_exp_10_0
  port [:fpu_add_exp_dp, :a4stg_exp_11_0] => :fpu_add_exp_dp_a4stg_exp_11_0
  port [:fpu_add_exp_dp, :add_exp_out] => :fpu_add_exp_dp_add_exp_out
  port :se_add_exp => [:fpu_add_exp_dp, :se]
  port :scan_out_fpu_add_ctl => [:fpu_add_exp_dp, :si]
  port [:fpu_add_exp_dp, :so] => :scan_out_fpu_add_exp_dp

  instance :fpu_add_frac_dp, FpuAddFracDp
  port :fpu_add_frac_dp_inq_in1 => [:fpu_add_frac_dp, :inq_in1]
  port :inq_in2 => [:fpu_add_frac_dp, :inq_in2]
  port :a1stg_stepa => [:fpu_add_frac_dp, :a1stg_step]
  port :a1stg_sngop => [:fpu_add_frac_dp, :a1stg_sngop]
  port :a1stg_expadd3_11 => [:fpu_add_frac_dp, :a1stg_expadd3_11]
  port :a1stg_norm_dbl_in1 => [:fpu_add_frac_dp, :a1stg_norm_dbl_in1]
  port :a1stg_denorm_dbl_in1 => [:fpu_add_frac_dp, :a1stg_denorm_dbl_in1]
  port :a1stg_norm_sng_in1 => [:fpu_add_frac_dp, :a1stg_norm_sng_in1]
  port :a1stg_denorm_sng_in1 => [:fpu_add_frac_dp, :a1stg_denorm_sng_in1]
  port :a1stg_norm_dbl_in2 => [:fpu_add_frac_dp, :a1stg_norm_dbl_in2]
  port :a1stg_denorm_dbl_in2 => [:fpu_add_frac_dp, :a1stg_denorm_dbl_in2]
  port :a1stg_norm_sng_in2 => [:fpu_add_frac_dp, :a1stg_norm_sng_in2]
  port :a1stg_denorm_sng_in2 => [:fpu_add_frac_dp, :a1stg_denorm_sng_in2]
  port :a1stg_intlngop => [:fpu_add_frac_dp, :a1stg_intlngop]
  port :a2stg_frac1_in_frac1 => [:fpu_add_frac_dp, :a2stg_frac1_in_frac1]
  port :a2stg_frac1_in_frac2 => [:fpu_add_frac_dp, :a2stg_frac1_in_frac2]
  port :a1stg_2nan_in_inv => [:fpu_add_frac_dp, :a1stg_2nan_in_inv]
  port :a1stg_faddsubop_inv => [:fpu_add_frac_dp, :a1stg_faddsubop_inv]
  port :a2stg_frac1_in_qnan => [:fpu_add_frac_dp, :a2stg_frac1_in_qnan]
  port :a2stg_frac1_in_nv => [:fpu_add_frac_dp, :a2stg_frac1_in_nv]
  port :a2stg_frac1_in_nv_dbl => [:fpu_add_frac_dp, :a2stg_frac1_in_nv_dbl]
  port :a6stg_step => [:fpu_add_frac_dp, :a6stg_step]
  port :a2stg_frac2_in_frac1 => [:fpu_add_frac_dp, :a2stg_frac2_in_frac1]
  port :a2stg_frac2_in_qnan => [:fpu_add_frac_dp, :a2stg_frac2_in_qnan]
  port :a2stg_shr_cnt_in => [:fpu_add_frac_dp, :a2stg_shr_cnt_in]
  port :a2stg_shr_cnt_5_inv_in => [:fpu_add_frac_dp, :a2stg_shr_cnt_5_inv_in]
  port :a2stg_shr_frac2_shr_int => [:fpu_add_frac_dp, :a2stg_shr_frac2_shr_int]
  port :a2stg_shr_frac2_shr_dbl => [:fpu_add_frac_dp, :a2stg_shr_frac2_shr_dbl]
  port :a2stg_shr_frac2_shr_sng => [:fpu_add_frac_dp, :a2stg_shr_frac2_shr_sng]
  port :a2stg_shr_frac2_max => [:fpu_add_frac_dp, :a2stg_shr_frac2_max]
  port :fpu_add_frac_dp_a2stg_expadd_11 => [:fpu_add_frac_dp, :a2stg_expadd_11]
  port :a2stg_sub_step => [:fpu_add_frac_dp, :a2stg_sub_step]
  port :a2stg_fracadd_frac2_inv_in => [:fpu_add_frac_dp, :a2stg_fracadd_frac2_inv_in]
  port :a2stg_fracadd_frac2_inv_shr1_in => [:fpu_add_frac_dp, :a2stg_fracadd_frac2_inv_shr1_in]
  port :a2stg_fracadd_frac2 => [:fpu_add_frac_dp, :a2stg_fracadd_frac2]
  port :a2stg_fracadd_cin_in => [:fpu_add_frac_dp, :a2stg_fracadd_cin_in]
  port :fpu_add_frac_dp_a2stg_exp => [:fpu_add_frac_dp, :a2stg_exp]
  port :a2stg_expdec_neq_0 => [:fpu_add_frac_dp, :a2stg_expdec_neq_0]
  port :a3stg_faddsubopa => [:fpu_add_frac_dp, :a3stg_faddsubopa]
  port :a3stg_sub_in => [:fpu_add_frac_dp, :a3stg_sub_in]
  port :a3stg_exp10_0_eq0 => [:fpu_add_frac_dp, :a3stg_exp10_0_eq0]
  port :a3stg_exp10_1_eq0 => [:fpu_add_frac_dp, :a3stg_exp10_1_eq0]
  port :fpu_add_frac_dp_a3stg_exp_0 => [:fpu_add_frac_dp, :a3stg_exp_0]
  port :a4stg_rnd_frac_add_inv => [:fpu_add_frac_dp, :a4stg_rnd_frac_add_inv]
  port :a3stg_fdtos_inv => [:fpu_add_frac_dp, :a3stg_fdtos_inv]
  port :a4stg_fixtos_fxtod_inv => [:fpu_add_frac_dp, :a4stg_fixtos_fxtod_inv]
  port :a4stg_rnd_sng => [:fpu_add_frac_dp, :a4stg_rnd_sng]
  port :a4stg_rnd_dbl => [:fpu_add_frac_dp, :a4stg_rnd_dbl]
  port :a4stg_shl_cnt_in => [:fpu_add_frac_dp, :a4stg_shl_cnt_in]
  port :add_frac_out_rndadd => [:fpu_add_frac_dp, :add_frac_out_rndadd]
  port :add_frac_out_rnd_frac => [:fpu_add_frac_dp, :add_frac_out_rnd_frac]
  port :a4stg_in_of => [:fpu_add_frac_dp, :a4stg_in_of]
  port :add_frac_out_shl => [:fpu_add_frac_dp, :add_frac_out_shl]
  port :a4stg_to_0 => [:fpu_add_frac_dp, :a4stg_to_0]
  port :fadd_clken_l => [:fpu_add_frac_dp, :fadd_clken_l]
  port :rclk => [:fpu_add_frac_dp, :rclk]
  port [:fpu_add_frac_dp, :a1stg_in2_neq_in1_frac] => :a1stg_in2_neq_in1_frac
  port [:fpu_add_frac_dp, :a1stg_in2_gt_in1_frac] => :a1stg_in2_gt_in1_frac
  port [:fpu_add_frac_dp, :a1stg_in2_eq_in1_exp] => :a1stg_in2_eq_in1_exp
  port [:fpu_add_frac_dp, :a2stg_frac2_63] => :a2stg_frac2_63
  port [:fpu_add_frac_dp, :a2stg_frac2hi_neq_0] => :a2stg_frac2hi_neq_0
  port [:fpu_add_frac_dp, :a2stg_frac2lo_neq_0] => :a2stg_frac2lo_neq_0
  port [:fpu_add_frac_dp, :a3stg_fsdtoix_nx] => :a3stg_fsdtoix_nx
  port [:fpu_add_frac_dp, :a3stg_fsdtoi_nx] => :a3stg_fsdtoi_nx
  port [:fpu_add_frac_dp, :a3stg_denorm] => :a3stg_denorm
  port [:fpu_add_frac_dp, :a3stg_denorm_inv] => :a3stg_denorm_inv
  port [:fpu_add_frac_dp, :a3stg_lead0] => :fpu_add_frac_dp_a3stg_lead0
  port [:fpu_add_frac_dp, :a4stg_round] => :a4stg_round
  port [:fpu_add_frac_dp, :a4stg_shl_cnt] => :fpu_add_frac_dp_a4stg_shl_cnt
  port [:fpu_add_frac_dp, :a4stg_denorm_inv] => :a4stg_denorm_inv
  port [:fpu_add_frac_dp, :a3stg_inc_exp_inv] => :a3stg_inc_exp_inv
  port [:fpu_add_frac_dp, :a3stg_same_exp_inv] => :a3stg_same_exp_inv
  port [:fpu_add_frac_dp, :a3stg_dec_exp_inv] => :a3stg_dec_exp_inv
  port [:fpu_add_frac_dp, :a4stg_rnd_frac_40] => :a4stg_rnd_frac_40
  port [:fpu_add_frac_dp, :a4stg_rnd_frac_39] => :a4stg_rnd_frac_39
  port [:fpu_add_frac_dp, :a4stg_rnd_frac_11] => :a4stg_rnd_frac_11
  port [:fpu_add_frac_dp, :a4stg_rnd_frac_10] => :a4stg_rnd_frac_10
  port [:fpu_add_frac_dp, :a4stg_rndadd_cout] => :a4stg_rndadd_cout
  port [:fpu_add_frac_dp, :a4stg_frac_9_0_nx] => :a4stg_frac_9_0_nx
  port [:fpu_add_frac_dp, :a4stg_frac_dbl_nx] => :a4stg_frac_dbl_nx
  port [:fpu_add_frac_dp, :a4stg_frac_38_0_nx] => :a4stg_frac_38_0_nx
  port [:fpu_add_frac_dp, :a4stg_frac_sng_nx] => :a4stg_frac_sng_nx
  port [:fpu_add_frac_dp, :a4stg_frac_neq_0] => :a4stg_frac_neq_0
  port [:fpu_add_frac_dp, :a4stg_shl_data_neq_0] => :a4stg_shl_data_neq_0
  port [:fpu_add_frac_dp, :add_of_out_cout] => :add_of_out_cout
  port [:fpu_add_frac_dp, :add_frac_out] => :fpu_add_frac_dp_add_frac_out
  port :se_add_frac => [:fpu_add_frac_dp, :se]
  port :scan_out_fpu_add_exp_dp => [:fpu_add_frac_dp, :si]
  port [:fpu_add_frac_dp, :so] => :so

  behavior do
    fpu_add_ctl_inq_in1_51 <= inq_in1[51]
    fpu_add_ctl_inq_in1_54 <= inq_in1[54]
    fpu_add_ctl_inq_in1_63 <= inq_in1[63]
    fpu_add_ctl_inq_in2_51 <= inq_in2[51]
    fpu_add_ctl_inq_in2_54 <= inq_in2[54]
    fpu_add_ctl_inq_in2_63 <= inq_in2[63]
    fpu_add_ctl_a2stg_expadd <= a2stg_expadd[11..0]
    a3stg_faddsubopa <= fpu_add_ctl_a3stg_faddsubopa
    add_id_out_in <= fpu_add_ctl_add_id_out_in
    add_fcc_out <= fpu_add_ctl_add_fcc_out
    add_cc_out <= fpu_add_ctl_add_cc_out
    add_exc_out <= fpu_add_ctl_add_exc_out
    a2stg_shr_cnt_in <= fpu_add_ctl_a2stg_shr_cnt_in
    a4stg_shl_cnt_in <= fpu_add_ctl_a4stg_shl_cnt_in
    fpu_add_exp_dp_inq_in1 <= inq_in1[62..52]
    fpu_add_exp_dp_inq_in2 <= inq_in2[62..52]
    fpu_add_exp_dp_inq_op <= inq_op[1..0]
    fpu_add_exp_dp_inq_op_7 <= inq_op[7]
    a1stg_expadd1_11_0 <= fpu_add_exp_dp_a1stg_expadd1_11_0
    a1stg_expadd4_inv <= fpu_add_exp_dp_a1stg_expadd4_inv
    a1stg_expadd2_5_0 <= fpu_add_exp_dp_a1stg_expadd2_5_0
    a2stg_exp <= fpu_add_exp_dp_a2stg_exp
    a2stg_expadd <= fpu_add_exp_dp_a2stg_expadd
    a3stg_exp_10_0 <= fpu_add_exp_dp_a3stg_exp_10_0
    a4stg_exp_11_0 <= fpu_add_exp_dp_a4stg_exp_11_0
    add_exp_out <= fpu_add_exp_dp_add_exp_out
    fpu_add_frac_dp_inq_in1 <= inq_in1[62..0]
    fpu_add_frac_dp_a2stg_expadd_11 <= a2stg_expadd[12]
    fpu_add_frac_dp_a2stg_exp <= a2stg_exp[5..0]
    fpu_add_frac_dp_a3stg_exp_0 <= a3stg_exp_10_0[0]
    a3stg_lead0 <= fpu_add_frac_dp_a3stg_lead0
    a4stg_shl_cnt <= fpu_add_frac_dp_a4stg_shl_cnt
    add_frac_out <= fpu_add_frac_dp_add_frac_out
  end
end
