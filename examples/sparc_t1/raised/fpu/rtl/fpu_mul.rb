# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_mul.v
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

# design/sys/iop/fpu/rtl/fpu_mul.v:28 (fixed configuration)
class FpuMul < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_mul"
  end

  input :inq_op, width: 8
  input :inq_rnd_mode, width: 2
  input :inq_id, width: 5
  input :inq_in1, width: 64
  input :inq_in1_53_0_neq_0
  input :inq_in1_50_0_neq_0
  input :inq_in1_53_32_neq_0
  input :inq_in1_exp_eq_0
  input :inq_in1_exp_neq_ffs
  input :inq_in2, width: 64
  input :inq_in2_53_0_neq_0
  input :inq_in2_50_0_neq_0
  input :inq_in2_53_32_neq_0
  input :inq_in2_exp_eq_0
  input :inq_in2_exp_neq_ffs
  input :inq_mul
  input :mul_dest_rdy
  input :mul_dest_rdya
  input :fmul_clken_l
  input :fmul_clken_l_buf1
  input :arst_l
  input :grst_l
  input :rclk
  output :mul_pipe_active
  output :m1stg_step
  output :m6stg_fmul_in
  output :m6stg_id_in, width: 10
  output :mul_exc_out, width: 5
  output :m6stg_fmul_dbl_dst
  output :m6stg_fmuls
  output :mul_sign_out
  output :mul_exp_out, width: 11
  output :mul_frac_out, width: 52
  input :se_mul
  input :se_mul64
  input :si
  output :so

  wire :m1stg_snan_sng_in1
  wire :m1stg_snan_dbl_in1
  wire :m1stg_snan_sng_in2
  wire :m1stg_snan_dbl_in2
  wire :m1stg_sngop
  wire :m1stg_dblop
  wire :m1stg_dblop_inv
  wire :m1stg_fmul
  wire :m1stg_fsmuld
  wire :m2stg_fmuls
  wire :m2stg_fmuld
  wire :m2stg_fsmuld
  wire :m5stg_fmuls
  wire :m5stg_fmuld
  wire :m5stg_fmulda
  wire :m6stg_step
  wire :m5stg_in_of
  wire :m2stg_frac1_dbl_norm
  wire :m2stg_frac1_dbl_dnrm
  wire :m2stg_frac1_sng_norm
  wire :m2stg_frac1_sng_dnrm
  wire :m2stg_frac1_inf
  wire :m2stg_frac2_dbl_norm
  wire :m2stg_frac2_dbl_dnrm
  wire :m2stg_frac2_sng_norm
  wire :m2stg_frac2_sng_dnrm
  wire :m2stg_frac2_inf
  wire :m1stg_inf_zero_in
  wire :m1stg_inf_zero_in_dbl
  wire :m2stg_exp_expadd
  wire :m2stg_exp_0bff
  wire :m2stg_exp_017f
  wire :m2stg_exp_04ff
  wire :m2stg_exp_zero
  wire :m3bstg_ld0_inv, width: 7
  wire :m4stg_sh_cnt_in, width: 6
  wire :m4stg_inc_exp_54
  wire :m4stg_inc_exp_55
  wire :m4stg_inc_exp_105
  wire :m4stg_left_shift_step
  wire :m4stg_right_shift_step
  wire :m5stg_to_0
  wire :m5stg_to_0_inv
  wire :mul_frac_out_fracadd
  wire :mul_frac_out_frac
  wire :mul_exp_out_exp_plus1
  wire :mul_exp_out_exp
  wire :mul_rst_l
  wire :m3stg_exp, width: 13
  wire :m3stg_expadd_eq_0
  wire :m3stg_expadd_lte_0_inv
  wire :m4stg_exp, width: 13
  wire :m5stg_exp, width: 13
  wire :m2stg_frac1_array_in, width: 53
  wire :m2stg_frac2_array_in, width: 53
  wire :m1stg_ld0_1, width: 6
  wire :m1stg_ld0_2, width: 6
  wire :m4stg_frac_105
  wire :m3stg_ld0_inv, width: 7
  wire :m4stg_shl_54
  wire :m4stg_shl_55
  wire :m5stg_frac_32_0, width: 33
  wire :m5stg_frac_dbl_nx
  wire :m5stg_frac_sng_nx
  wire :m5stg_frac_neq_0
  wire :m5stg_fracadd_cout
  wire :m4stg_frac, width: 106
  wire :m4stg_frac_unused, width: 30
  wire :scan_out_fpu_mul_ctl
  wire :scan_out_fpu_mul_exp_dp
  wire :scan_out_fpu_mul_frac_dp
  wire :fpu_mul_ctl_inq_in1_51
  wire :fpu_mul_ctl_inq_in1_54
  wire :fpu_mul_ctl_inq_in2_51
  wire :fpu_mul_ctl_inq_in2_54
  wire :fpu_mul_ctl_inq_in1_63
  wire :fpu_mul_ctl_inq_in2_63
  wire :fpu_mul_ctl_m3stg_ld0_inv, width: 6
  wire :fpu_mul_ctl_m6stg_id_in, width: 10
  wire :fpu_mul_ctl_mul_exc_out, width: 5
  wire :fpu_mul_ctl_m3bstg_ld0_inv, width: 7
  wire :fpu_mul_ctl_m4stg_sh_cnt_in, width: 6
  wire :fpu_mul_exp_dp_inq_in1, width: 11
  wire :fpu_mul_exp_dp_inq_in2, width: 11
  wire :fpu_mul_exp_dp_m3stg_exp, width: 13
  wire :fpu_mul_exp_dp_m4stg_exp, width: 13
  wire :fpu_mul_exp_dp_m5stg_exp, width: 13
  wire :fpu_mul_exp_dp_mul_exp_out, width: 11
  wire :fpu_mul_frac_dp_inq_in1, width: 55
  wire :fpu_mul_frac_dp_inq_in2, width: 55
  wire :fpu_mul_frac_dp_m3stg_ld0_inv, width: 7
  wire :fpu_mul_frac_dp_m5stg_frac_32_0, width: 33
  wire :fpu_mul_frac_dp_mul_frac_out, width: 52
  wire :i_m4stg_frac_rs1_l, width: 64
  wire :i_m4stg_frac_rs2, width: 64
  wire :i_m4stg_frac_areg, width: 97
  wire :i_m4stg_frac_accreg, width: 7
  wire :i_m4stg_frac_x2
  wire :i_m4stg_frac_out, width: 136

  instance :fpu_mul_ctl, FpuMulCtl
  port :fpu_mul_ctl_inq_in1_51 => [:fpu_mul_ctl, :inq_in1_51]
  port :fpu_mul_ctl_inq_in1_54 => [:fpu_mul_ctl, :inq_in1_54]
  port :inq_in1_53_0_neq_0 => [:fpu_mul_ctl, :inq_in1_53_0_neq_0]
  port :inq_in1_50_0_neq_0 => [:fpu_mul_ctl, :inq_in1_50_0_neq_0]
  port :inq_in1_53_32_neq_0 => [:fpu_mul_ctl, :inq_in1_53_32_neq_0]
  port :inq_in1_exp_eq_0 => [:fpu_mul_ctl, :inq_in1_exp_eq_0]
  port :inq_in1_exp_neq_ffs => [:fpu_mul_ctl, :inq_in1_exp_neq_ffs]
  port :fpu_mul_ctl_inq_in2_51 => [:fpu_mul_ctl, :inq_in2_51]
  port :fpu_mul_ctl_inq_in2_54 => [:fpu_mul_ctl, :inq_in2_54]
  port :inq_in2_53_0_neq_0 => [:fpu_mul_ctl, :inq_in2_53_0_neq_0]
  port :inq_in2_50_0_neq_0 => [:fpu_mul_ctl, :inq_in2_50_0_neq_0]
  port :inq_in2_53_32_neq_0 => [:fpu_mul_ctl, :inq_in2_53_32_neq_0]
  port :inq_in2_exp_eq_0 => [:fpu_mul_ctl, :inq_in2_exp_eq_0]
  port :inq_in2_exp_neq_ffs => [:fpu_mul_ctl, :inq_in2_exp_neq_ffs]
  port :inq_op => [:fpu_mul_ctl, :inq_op]
  port :inq_mul => [:fpu_mul_ctl, :inq_mul]
  port :inq_rnd_mode => [:fpu_mul_ctl, :inq_rnd_mode]
  port :inq_id => [:fpu_mul_ctl, :inq_id]
  port :fpu_mul_ctl_inq_in1_63 => [:fpu_mul_ctl, :inq_in1_63]
  port :fpu_mul_ctl_inq_in2_63 => [:fpu_mul_ctl, :inq_in2_63]
  port :mul_dest_rdy => [:fpu_mul_ctl, :mul_dest_rdy]
  port :mul_dest_rdya => [:fpu_mul_ctl, :mul_dest_rdya]
  port :m5stg_exp => [:fpu_mul_ctl, :m5stg_exp]
  port :m5stg_fracadd_cout => [:fpu_mul_ctl, :m5stg_fracadd_cout]
  port :m5stg_frac_neq_0 => [:fpu_mul_ctl, :m5stg_frac_neq_0]
  port :m5stg_frac_dbl_nx => [:fpu_mul_ctl, :m5stg_frac_dbl_nx]
  port :m5stg_frac_sng_nx => [:fpu_mul_ctl, :m5stg_frac_sng_nx]
  port :m1stg_ld0_1 => [:fpu_mul_ctl, :m1stg_ld0_1]
  port :m1stg_ld0_2 => [:fpu_mul_ctl, :m1stg_ld0_2]
  port :m3stg_exp => [:fpu_mul_ctl, :m3stg_exp]
  port :m3stg_expadd_eq_0 => [:fpu_mul_ctl, :m3stg_expadd_eq_0]
  port :m3stg_expadd_lte_0_inv => [:fpu_mul_ctl, :m3stg_expadd_lte_0_inv]
  port :fpu_mul_ctl_m3stg_ld0_inv => [:fpu_mul_ctl, :m3stg_ld0_inv]
  port :m4stg_exp => [:fpu_mul_ctl, :m4stg_exp]
  port :m4stg_frac_105 => [:fpu_mul_ctl, :m4stg_frac_105]
  port :m5stg_frac_32_0 => [:fpu_mul_ctl, :m5stg_frac]
  port :arst_l => [:fpu_mul_ctl, :arst_l]
  port :grst_l => [:fpu_mul_ctl, :grst_l]
  port :rclk => [:fpu_mul_ctl, :rclk]
  port [:fpu_mul_ctl, :mul_pipe_active] => :mul_pipe_active
  port [:fpu_mul_ctl, :m1stg_snan_sng_in1] => :m1stg_snan_sng_in1
  port [:fpu_mul_ctl, :m1stg_snan_dbl_in1] => :m1stg_snan_dbl_in1
  port [:fpu_mul_ctl, :m1stg_snan_sng_in2] => :m1stg_snan_sng_in2
  port [:fpu_mul_ctl, :m1stg_snan_dbl_in2] => :m1stg_snan_dbl_in2
  port [:fpu_mul_ctl, :m1stg_step] => :m1stg_step
  port [:fpu_mul_ctl, :m1stg_sngop] => :m1stg_sngop
  port [:fpu_mul_ctl, :m1stg_dblop] => :m1stg_dblop
  port [:fpu_mul_ctl, :m1stg_dblop_inv] => :m1stg_dblop_inv
  port [:fpu_mul_ctl, :m1stg_fmul] => :m1stg_fmul
  port [:fpu_mul_ctl, :m1stg_fsmuld] => :m1stg_fsmuld
  port [:fpu_mul_ctl, :m2stg_fmuls] => :m2stg_fmuls
  port [:fpu_mul_ctl, :m2stg_fmuld] => :m2stg_fmuld
  port [:fpu_mul_ctl, :m2stg_fsmuld] => :m2stg_fsmuld
  port [:fpu_mul_ctl, :m5stg_fmuls] => :m5stg_fmuls
  port [:fpu_mul_ctl, :m5stg_fmuld] => :m5stg_fmuld
  port [:fpu_mul_ctl, :m5stg_fmulda] => :m5stg_fmulda
  port [:fpu_mul_ctl, :m6stg_fmul_in] => :m6stg_fmul_in
  port [:fpu_mul_ctl, :m6stg_id_in] => :fpu_mul_ctl_m6stg_id_in
  port [:fpu_mul_ctl, :m6stg_fmul_dbl_dst] => :m6stg_fmul_dbl_dst
  port [:fpu_mul_ctl, :m6stg_fmuls] => :m6stg_fmuls
  port [:fpu_mul_ctl, :m6stg_step] => :m6stg_step
  port [:fpu_mul_ctl, :mul_sign_out] => :mul_sign_out
  port [:fpu_mul_ctl, :m5stg_in_of] => :m5stg_in_of
  port [:fpu_mul_ctl, :mul_exc_out] => :fpu_mul_ctl_mul_exc_out
  port [:fpu_mul_ctl, :m2stg_frac1_dbl_norm] => :m2stg_frac1_dbl_norm
  port [:fpu_mul_ctl, :m2stg_frac1_dbl_dnrm] => :m2stg_frac1_dbl_dnrm
  port [:fpu_mul_ctl, :m2stg_frac1_sng_norm] => :m2stg_frac1_sng_norm
  port [:fpu_mul_ctl, :m2stg_frac1_sng_dnrm] => :m2stg_frac1_sng_dnrm
  port [:fpu_mul_ctl, :m2stg_frac1_inf] => :m2stg_frac1_inf
  port [:fpu_mul_ctl, :m2stg_frac2_dbl_norm] => :m2stg_frac2_dbl_norm
  port [:fpu_mul_ctl, :m2stg_frac2_dbl_dnrm] => :m2stg_frac2_dbl_dnrm
  port [:fpu_mul_ctl, :m2stg_frac2_sng_norm] => :m2stg_frac2_sng_norm
  port [:fpu_mul_ctl, :m2stg_frac2_sng_dnrm] => :m2stg_frac2_sng_dnrm
  port [:fpu_mul_ctl, :m2stg_frac2_inf] => :m2stg_frac2_inf
  port [:fpu_mul_ctl, :m1stg_inf_zero_in] => :m1stg_inf_zero_in
  port [:fpu_mul_ctl, :m1stg_inf_zero_in_dbl] => :m1stg_inf_zero_in_dbl
  port [:fpu_mul_ctl, :m2stg_exp_expadd] => :m2stg_exp_expadd
  port [:fpu_mul_ctl, :m2stg_exp_0bff] => :m2stg_exp_0bff
  port [:fpu_mul_ctl, :m2stg_exp_017f] => :m2stg_exp_017f
  port [:fpu_mul_ctl, :m2stg_exp_04ff] => :m2stg_exp_04ff
  port [:fpu_mul_ctl, :m2stg_exp_zero] => :m2stg_exp_zero
  port [:fpu_mul_ctl, :m3bstg_ld0_inv] => :fpu_mul_ctl_m3bstg_ld0_inv
  port [:fpu_mul_ctl, :m4stg_sh_cnt_in] => :fpu_mul_ctl_m4stg_sh_cnt_in
  port [:fpu_mul_ctl, :m4stg_inc_exp_54] => :m4stg_inc_exp_54
  port [:fpu_mul_ctl, :m4stg_inc_exp_55] => :m4stg_inc_exp_55
  port [:fpu_mul_ctl, :m4stg_inc_exp_105] => :m4stg_inc_exp_105
  port [:fpu_mul_ctl, :m4stg_left_shift_step] => :m4stg_left_shift_step
  port [:fpu_mul_ctl, :m4stg_right_shift_step] => :m4stg_right_shift_step
  port [:fpu_mul_ctl, :m5stg_to_0] => :m5stg_to_0
  port [:fpu_mul_ctl, :m5stg_to_0_inv] => :m5stg_to_0_inv
  port [:fpu_mul_ctl, :mul_frac_out_fracadd] => :mul_frac_out_fracadd
  port [:fpu_mul_ctl, :mul_frac_out_frac] => :mul_frac_out_frac
  port [:fpu_mul_ctl, :mul_exp_out_exp_plus1] => :mul_exp_out_exp_plus1
  port [:fpu_mul_ctl, :mul_exp_out_exp] => :mul_exp_out_exp
  port [:fpu_mul_ctl, :mula_rst_l] => :mul_rst_l
  port :se_mul => [:fpu_mul_ctl, :se]
  port :si => [:fpu_mul_ctl, :si]
  port [:fpu_mul_ctl, :so] => :scan_out_fpu_mul_ctl

  instance :fpu_mul_exp_dp, FpuMulExpDp
  port :fpu_mul_exp_dp_inq_in1 => [:fpu_mul_exp_dp, :inq_in1]
  port :fpu_mul_exp_dp_inq_in2 => [:fpu_mul_exp_dp, :inq_in2]
  port :m6stg_step => [:fpu_mul_exp_dp, :m6stg_step]
  port :m1stg_dblop => [:fpu_mul_exp_dp, :m1stg_dblop]
  port :m1stg_sngop => [:fpu_mul_exp_dp, :m1stg_sngop]
  port :m2stg_exp_expadd => [:fpu_mul_exp_dp, :m2stg_exp_expadd]
  port :m2stg_exp_0bff => [:fpu_mul_exp_dp, :m2stg_exp_0bff]
  port :m2stg_exp_017f => [:fpu_mul_exp_dp, :m2stg_exp_017f]
  port :m2stg_exp_04ff => [:fpu_mul_exp_dp, :m2stg_exp_04ff]
  port :m2stg_exp_zero => [:fpu_mul_exp_dp, :m2stg_exp_zero]
  port :m1stg_fsmuld => [:fpu_mul_exp_dp, :m1stg_fsmuld]
  port :m2stg_fmuld => [:fpu_mul_exp_dp, :m2stg_fmuld]
  port :m2stg_fmuls => [:fpu_mul_exp_dp, :m2stg_fmuls]
  port :m2stg_fsmuld => [:fpu_mul_exp_dp, :m2stg_fsmuld]
  port :m3stg_ld0_inv => [:fpu_mul_exp_dp, :m3stg_ld0_inv]
  port :m5stg_fracadd_cout => [:fpu_mul_exp_dp, :m5stg_fracadd_cout]
  port :mul_exp_out_exp_plus1 => [:fpu_mul_exp_dp, :mul_exp_out_exp_plus1]
  port :mul_exp_out_exp => [:fpu_mul_exp_dp, :mul_exp_out_exp]
  port :m5stg_in_of => [:fpu_mul_exp_dp, :m5stg_in_of]
  port :m5stg_fmuld => [:fpu_mul_exp_dp, :m5stg_fmuld]
  port :m5stg_to_0_inv => [:fpu_mul_exp_dp, :m5stg_to_0_inv]
  port :m4stg_shl_54 => [:fpu_mul_exp_dp, :m4stg_shl_54]
  port :m4stg_shl_55 => [:fpu_mul_exp_dp, :m4stg_shl_55]
  port :m4stg_inc_exp_54 => [:fpu_mul_exp_dp, :m4stg_inc_exp_54]
  port :m4stg_inc_exp_55 => [:fpu_mul_exp_dp, :m4stg_inc_exp_55]
  port :m4stg_inc_exp_105 => [:fpu_mul_exp_dp, :m4stg_inc_exp_105]
  port :fmul_clken_l_buf1 => [:fpu_mul_exp_dp, :fmul_clken_l]
  port :rclk => [:fpu_mul_exp_dp, :rclk]
  port [:fpu_mul_exp_dp, :m3stg_exp] => :fpu_mul_exp_dp_m3stg_exp
  port [:fpu_mul_exp_dp, :m3stg_expadd_eq_0] => :m3stg_expadd_eq_0
  port [:fpu_mul_exp_dp, :m3stg_expadd_lte_0_inv] => :m3stg_expadd_lte_0_inv
  port [:fpu_mul_exp_dp, :m4stg_exp] => :fpu_mul_exp_dp_m4stg_exp
  port [:fpu_mul_exp_dp, :m5stg_exp] => :fpu_mul_exp_dp_m5stg_exp
  port [:fpu_mul_exp_dp, :mul_exp_out] => :fpu_mul_exp_dp_mul_exp_out
  port :se_mul => [:fpu_mul_exp_dp, :se]
  port :scan_out_fpu_mul_ctl => [:fpu_mul_exp_dp, :si]
  port [:fpu_mul_exp_dp, :so] => :scan_out_fpu_mul_exp_dp

  instance :fpu_mul_frac_dp, FpuMulFracDp
  port :fpu_mul_frac_dp_inq_in1 => [:fpu_mul_frac_dp, :inq_in1]
  port :fpu_mul_frac_dp_inq_in2 => [:fpu_mul_frac_dp, :inq_in2]
  port :m6stg_step => [:fpu_mul_frac_dp, :m6stg_step]
  port :m2stg_frac1_dbl_norm => [:fpu_mul_frac_dp, :m2stg_frac1_dbl_norm]
  port :m2stg_frac1_dbl_dnrm => [:fpu_mul_frac_dp, :m2stg_frac1_dbl_dnrm]
  port :m2stg_frac1_sng_norm => [:fpu_mul_frac_dp, :m2stg_frac1_sng_norm]
  port :m2stg_frac1_sng_dnrm => [:fpu_mul_frac_dp, :m2stg_frac1_sng_dnrm]
  port :m2stg_frac1_inf => [:fpu_mul_frac_dp, :m2stg_frac1_inf]
  port :m1stg_snan_dbl_in1 => [:fpu_mul_frac_dp, :m1stg_snan_dbl_in1]
  port :m1stg_snan_sng_in1 => [:fpu_mul_frac_dp, :m1stg_snan_sng_in1]
  port :m2stg_frac2_dbl_norm => [:fpu_mul_frac_dp, :m2stg_frac2_dbl_norm]
  port :m2stg_frac2_dbl_dnrm => [:fpu_mul_frac_dp, :m2stg_frac2_dbl_dnrm]
  port :m2stg_frac2_sng_norm => [:fpu_mul_frac_dp, :m2stg_frac2_sng_norm]
  port :m2stg_frac2_sng_dnrm => [:fpu_mul_frac_dp, :m2stg_frac2_sng_dnrm]
  port :m2stg_frac2_inf => [:fpu_mul_frac_dp, :m2stg_frac2_inf]
  port :m1stg_snan_dbl_in2 => [:fpu_mul_frac_dp, :m1stg_snan_dbl_in2]
  port :m1stg_snan_sng_in2 => [:fpu_mul_frac_dp, :m1stg_snan_sng_in2]
  port :m1stg_inf_zero_in => [:fpu_mul_frac_dp, :m1stg_inf_zero_in]
  port :m1stg_inf_zero_in_dbl => [:fpu_mul_frac_dp, :m1stg_inf_zero_in_dbl]
  port :m1stg_dblop => [:fpu_mul_frac_dp, :m1stg_dblop]
  port :m1stg_dblop_inv => [:fpu_mul_frac_dp, :m1stg_dblop_inv]
  port :m4stg_frac => [:fpu_mul_frac_dp, :m4stg_frac]
  port :m4stg_sh_cnt_in => [:fpu_mul_frac_dp, :m4stg_sh_cnt_in]
  port :m3bstg_ld0_inv => [:fpu_mul_frac_dp, :m3bstg_ld0_inv]
  port :m4stg_left_shift_step => [:fpu_mul_frac_dp, :m4stg_left_shift_step]
  port :m4stg_right_shift_step => [:fpu_mul_frac_dp, :m4stg_right_shift_step]
  port :m5stg_fmuls => [:fpu_mul_frac_dp, :m5stg_fmuls]
  port :m5stg_fmulda => [:fpu_mul_frac_dp, :m5stg_fmulda]
  port :mul_frac_out_fracadd => [:fpu_mul_frac_dp, :mul_frac_out_fracadd]
  port :mul_frac_out_frac => [:fpu_mul_frac_dp, :mul_frac_out_frac]
  port :m5stg_in_of => [:fpu_mul_frac_dp, :m5stg_in_of]
  port :m5stg_to_0 => [:fpu_mul_frac_dp, :m5stg_to_0]
  port :fmul_clken_l => [:fpu_mul_frac_dp, :fmul_clken_l]
  port :rclk => [:fpu_mul_frac_dp, :rclk]
  port [:fpu_mul_frac_dp, :m2stg_frac1_array_in] => :m2stg_frac1_array_in
  port [:fpu_mul_frac_dp, :m2stg_frac2_array_in] => :m2stg_frac2_array_in
  port [:fpu_mul_frac_dp, :m1stg_ld0_1] => :m1stg_ld0_1
  port [:fpu_mul_frac_dp, :m1stg_ld0_2] => :m1stg_ld0_2
  port [:fpu_mul_frac_dp, :m4stg_frac_105] => :m4stg_frac_105
  port [:fpu_mul_frac_dp, :m3stg_ld0_inv] => :fpu_mul_frac_dp_m3stg_ld0_inv
  port [:fpu_mul_frac_dp, :m4stg_shl_54] => :m4stg_shl_54
  port [:fpu_mul_frac_dp, :m4stg_shl_55] => :m4stg_shl_55
  port [:fpu_mul_frac_dp, :m5stg_frac_32_0] => :fpu_mul_frac_dp_m5stg_frac_32_0
  port [:fpu_mul_frac_dp, :m5stg_frac_dbl_nx] => :m5stg_frac_dbl_nx
  port [:fpu_mul_frac_dp, :m5stg_frac_sng_nx] => :m5stg_frac_sng_nx
  port [:fpu_mul_frac_dp, :m5stg_frac_neq_0] => :m5stg_frac_neq_0
  port [:fpu_mul_frac_dp, :m5stg_fracadd_cout] => :m5stg_fracadd_cout
  port [:fpu_mul_frac_dp, :mul_frac_out] => :fpu_mul_frac_dp_mul_frac_out
  port :se_mul => [:fpu_mul_frac_dp, :se]
  port :scan_out_fpu_mul_exp_dp => [:fpu_mul_frac_dp, :si]
  port [:fpu_mul_frac_dp, :so] => :scan_out_fpu_mul_frac_dp

  instance :i_m4stg_frac, Mul64
  port :i_m4stg_frac_rs1_l => [:i_m4stg_frac, :rs1_l]
  port :i_m4stg_frac_rs2 => [:i_m4stg_frac, :rs2]
  port :m1stg_fmul => [:i_m4stg_frac, :valid]
  port :i_m4stg_frac_areg => [:i_m4stg_frac, :areg]
  port :i_m4stg_frac_accreg => [:i_m4stg_frac, :accreg]
  port :i_m4stg_frac_x2 => [:i_m4stg_frac, :x2]
  port [:i_m4stg_frac, :out] => :i_m4stg_frac_out
  port :rclk => [:i_m4stg_frac, :rclk]
  port :scan_out_fpu_mul_frac_dp => [:i_m4stg_frac, :si]
  port [:i_m4stg_frac, :so] => :so
  port :se_mul64 => [:i_m4stg_frac, :se]
  port :mul_rst_l => [:i_m4stg_frac, :mul_rst_l]
  port :m6stg_step => [:i_m4stg_frac, :mul_step]

  behavior do
    fpu_mul_ctl_inq_in1_51 <= inq_in1[51]
    fpu_mul_ctl_inq_in1_54 <= inq_in1[54]
    fpu_mul_ctl_inq_in2_51 <= inq_in2[51]
    fpu_mul_ctl_inq_in2_54 <= inq_in2[54]
    fpu_mul_ctl_inq_in1_63 <= inq_in1[63]
    fpu_mul_ctl_inq_in2_63 <= inq_in2[63]
    fpu_mul_ctl_m3stg_ld0_inv <= m3stg_ld0_inv[5..0]
    m6stg_id_in <= fpu_mul_ctl_m6stg_id_in
    mul_exc_out <= fpu_mul_ctl_mul_exc_out
    m3bstg_ld0_inv <= fpu_mul_ctl_m3bstg_ld0_inv
    m4stg_sh_cnt_in <= fpu_mul_ctl_m4stg_sh_cnt_in
    fpu_mul_exp_dp_inq_in1 <= inq_in1[62..52]
    fpu_mul_exp_dp_inq_in2 <= inq_in2[62..52]
    m3stg_exp <= fpu_mul_exp_dp_m3stg_exp
    m4stg_exp <= fpu_mul_exp_dp_m4stg_exp
    m5stg_exp <= fpu_mul_exp_dp_m5stg_exp
    mul_exp_out <= fpu_mul_exp_dp_mul_exp_out
    fpu_mul_frac_dp_inq_in1 <= inq_in1[54..0]
    fpu_mul_frac_dp_inq_in2 <= inq_in2[54..0]
    m3stg_ld0_inv <= fpu_mul_frac_dp_m3stg_ld0_inv
    m5stg_frac_32_0 <= fpu_mul_frac_dp_m5stg_frac_32_0
    mul_frac_out <= fpu_mul_frac_dp_mul_frac_out
    i_m4stg_frac_rs1_l <= cat(
      lit(1, width: 1), lit(1, width: 1), lit(1, width: 1), lit(1, width: 1), lit(1, width: 1),
      lit(1, width: 1), lit(1, width: 1), lit(1, width: 1), lit(1, width: 1), lit(1, width: 1),
      lit(1, width: 1), m2stg_frac1_array_in
    )
    i_m4stg_frac_rs2 <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), m2stg_frac2_array_in
    )
    i_m4stg_frac_areg <= lit(0, width: 97)
    i_m4stg_frac_accreg <= lit(0, width: 7)
    i_m4stg_frac_x2 <= lit(0, width: 1)
    m4stg_frac <= i_m4stg_frac_out[105..0]
    m4stg_frac_unused <= i_m4stg_frac_out[135..106]
  end
end
