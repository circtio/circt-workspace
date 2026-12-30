# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_add_frac_dp.v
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

# design/sys/iop/fpu/rtl/fpu_add_frac_dp.v:27 (fixed configuration)
class FpuAddFracDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_add_frac_dp"
  end

  input :inq_in1, width: 63
  input :inq_in2, width: 64
  input :a1stg_step
  input :a1stg_sngop
  input :a1stg_expadd3_11
  input :a1stg_norm_dbl_in1
  input :a1stg_denorm_dbl_in1
  input :a1stg_norm_sng_in1
  input :a1stg_denorm_sng_in1
  input :a1stg_norm_dbl_in2
  input :a1stg_denorm_dbl_in2
  input :a1stg_norm_sng_in2
  input :a1stg_denorm_sng_in2
  input :a1stg_intlngop
  input :a2stg_frac1_in_frac1
  input :a2stg_frac1_in_frac2
  input :a1stg_2nan_in_inv
  input :a1stg_faddsubop_inv
  input :a2stg_frac1_in_qnan
  input :a2stg_frac1_in_nv
  input :a2stg_frac1_in_nv_dbl
  input :a6stg_step
  input :a2stg_frac2_in_frac1
  input :a2stg_frac2_in_qnan
  input :a2stg_shr_cnt_in, width: 6
  input :a2stg_shr_cnt_5_inv_in
  input :a2stg_shr_frac2_shr_int
  input :a2stg_shr_frac2_shr_dbl
  input :a2stg_shr_frac2_shr_sng
  input :a2stg_shr_frac2_max
  input :a2stg_expadd_11
  input :a2stg_sub_step
  input :a2stg_fracadd_frac2_inv_in
  input :a2stg_fracadd_frac2_inv_shr1_in
  input :a2stg_fracadd_frac2
  input :a2stg_fracadd_cin_in
  input :a2stg_exp, width: 6
  input :a2stg_expdec_neq_0
  input :a3stg_faddsubopa, width: 2
  input :a3stg_sub_in
  input :a3stg_exp10_0_eq0
  input :a3stg_exp10_1_eq0
  input :a3stg_exp_0
  input :a4stg_rnd_frac_add_inv
  input :a3stg_fdtos_inv
  input :a4stg_fixtos_fxtod_inv
  input :a4stg_rnd_sng
  input :a4stg_rnd_dbl
  input :a4stg_shl_cnt_in, width: 10
  input :add_frac_out_rndadd
  input :add_frac_out_rnd_frac
  input :a4stg_in_of
  input :add_frac_out_shl
  input :a4stg_to_0
  input :fadd_clken_l
  input :rclk
  output :a1stg_in2_neq_in1_frac
  output :a1stg_in2_gt_in1_frac
  output :a1stg_in2_eq_in1_exp
  output :a2stg_frac2_63
  output :a2stg_frac2hi_neq_0
  output :a2stg_frac2lo_neq_0
  output :a3stg_fsdtoix_nx
  output :a3stg_fsdtoi_nx
  output :a3stg_denorm
  output :a3stg_denorm_inv
  output :a3stg_lead0, width: 6
  output :a4stg_round
  output :a4stg_shl_cnt, width: 6
  output :a4stg_denorm_inv
  output :a3stg_inc_exp_inv
  output :a3stg_same_exp_inv
  output :a3stg_dec_exp_inv
  output :a4stg_rnd_frac_40
  output :a4stg_rnd_frac_39
  output :a4stg_rnd_frac_11
  output :a4stg_rnd_frac_10
  output :a4stg_rndadd_cout
  output :a4stg_frac_9_0_nx
  output :a4stg_frac_dbl_nx
  output :a4stg_frac_38_0_nx
  output :a4stg_frac_sng_nx
  output :a4stg_frac_neq_0
  output :a4stg_shl_data_neq_0
  output :add_of_out_cout
  output :add_frac_out, width: 64
  input :se
  input :si
  output :so

  wire :a1stg_in1, width: 63
  wire :a1stg_in1a, width: 55
  wire :a1stg_in1_31_0_neq_0
  wire :a1stg_in1_50_32_neq_0
  wire :a1stg_in1_50_0_neq_0
  wire :a1stg_in1_53_32_neq_0
  wire :a1stg_in1_51
  wire :a1stg_in1_54
  wire :a1stg_in2, width: 64
  wire :a1stg_in2a, width: 55
  wire :a1stg_in2_31_0_neq_0
  wire :a1stg_in2_50_32_neq_0
  wire :a1stg_in2_50_0_neq_0
  wire :a1stg_in2_53_32_neq_0
  wire :a1stg_in2_51
  wire :a1stg_in2_54
  wire :a1stg_in2_gt_in1
  wire :a1stg_norm_frac1, width: 64
  wire :a1stg_norm_frac2, width: 64
  wire :a2stg_frac1_in, width: 64
  wire :a2stg_frac1, width: 64
  wire :a2stg_frac2_in, width: 64
  wire :a2stg_frac2, width: 64
  wire :a2stg_frac2a, width: 64
  wire :a2stg_shr, width: 64
  wire :a2stg_fsdtoix_nx
  wire :a2stg_fsdtoi_nx
  wire :a2stg_shr_60_0_neq_0
  wire :a2stg_shr_frac2_inv, width: 64
  wire :a3stg_frac2_in, width: 64
  wire :a3stg_frac2, width: 64
  wire :a3stg_frac1, width: 64
  wire :a2stg_fracadd_in2, width: 64
  wire :a2stg_fracadd, width: 64
  wire :a3stg_ld0_frac, width: 64
  wire :a2stg_expdec_tmp, width: 54
  wire :a2stg_expdec, width: 54
  wire :a3stg_expdec, width: 54
  wire :a3stg_ld0_dnrm_10
  wire :a3stg_denorma
  wire :a3stg_denorm_inva
  wire :a3stg_fracadd, width: 64
  wire :a4stg_round_in
  wire :a2stg_shr_cnt, width: 6
  wire :a2stg_shr_cnta, width: 3
  wire :a2stg_shr_cnta_5, width: 3
  wire :a2stg_shr_cnt_5_inv, width: 4
  wire :a2stg_shr_cnt_5, width: 4
  wire :a2stg_shr_cnt_4, width: 5
  wire :a2stg_shr_cnt_3, width: 5
  wire :a2stg_shr_cnt_2, width: 2
  wire :a2stg_shr_cnt_1, width: 2
  wire :a2stg_shr_cnt_0, width: 2
  wire :a3stg_sub
  wire :a3stg_suba
  wire :a4stg_shl_cnt_dec54_0, width: 3
  wire :a4stg_shl_cnt_dec54_1, width: 3
  wire :a4stg_shl_cnt_dec54_2, width: 3
  wire :a4stg_shl_cnt_dec54_3, width: 3
  wire :a2stg_fracadd_frac2_inv
  wire :a2stg_fracadd_frac2_inv_shr1
  wire :a2stg_fracadd_cin
  wire :astg_xtra_regs, width: 64
  wire :a3stg_inc_exp_inva
  wire :a3stg_fsame_exp_inv
  wire :a3stg_fdec_exp_inv
  wire :a4stg_rnd_frac_pre1_in, width: 64
  wire :a4stg_rnd_frac_pre1, width: 64
  wire :a4stg_rnd_frac_pre2_in, width: 64
  wire :a4stg_rnd_frac_pre2, width: 64
  wire :a4stg_rnd_frac_pre3_in, width: 64
  wire :a4stg_rnd_frac_pre3, width: 64
  wire :a4stg_rnd_frac, width: 64
  wire :a4stg_rnd_fraca, width: 64
  wire :a4stg_shl_data_in, width: 64
  wire :a4stg_shl_data, width: 64
  wire :a4stg_rndadd_tmp, width: 53
  wire :a4stg_rndadd, width: 52
  wire :a4stg_shl_tmp, width: 127
  wire :a4stg_shl, width: 64
  wire :a5stg_frac_out_rndadd
  wire :a5stg_frac_out_rnd_frac
  wire :a5stg_in_of
  wire :a5stg_frac_out_shl
  wire :a5stg_to_0
  wire :a5stg_rndadd, width: 52
  wire :a5stg_rnd_frac, width: 64
  wire :a5stg_shl, width: 64
  wire :a2stg_shr_tmp2, width: 64
  wire :a2stg_shr_tmp4, width: 64
  wire :a2stg_shr_tmp6, width: 64
  wire :a2stg_shr_tmp8, width: 64
  wire :a2stg_shr_tmp10, width: 64
  wire :a2stg_shr_tmp13, width: 64
  wire :a2stg_shr_tmp18, width: 64
  wire :a2stg_nx_neq0_84_tmp_1, width: 44
  wire :a2stg_nx_neq0_84_tmp_2, width: 28
  wire :a2stg_nx_neq0_84_tmp_3, width: 20
  wire :a2stg_nx_neq0_84_tmp_4, width: 16
  wire :a2stg_nx_neq0_84_tmp_5, width: 12
  wire :a2stg_nx_neq0_84_tmp_6, width: 2
  wire :a2stg_nx_neq0_84_tmp_6_51
  wire :a4stg_shl_tmp4, width: 64
  wire :se_l
  wire :clk
  wire :i_a1stg_in1_q, width: 63
  wire :i_a1stg_in1_si, width: 63
  wire :i_a1stg_in1a_din, width: 55
  wire :i_a1stg_in1a_q, width: 55
  wire :i_a1stg_in1a_si, width: 55
  wire :i_a1stg_in2_q, width: 64
  wire :i_a1stg_in2_si, width: 64
  wire :i_a1stg_in2a_din, width: 55
  wire :i_a1stg_in2a_q, width: 55
  wire :i_a1stg_in2a_si, width: 55
  wire :i_a2stg_frac1_q, width: 64
  wire :i_a2stg_frac1_si, width: 64
  wire :i_a2stg_frac2_q, width: 64
  wire :i_a2stg_frac2_si, width: 64
  wire :i_a2stg_frac2a_q, width: 64
  wire :i_a2stg_frac2a_si, width: 64
  wire :i_a3stg_frac2_q, width: 64
  wire :i_a3stg_frac2_si, width: 64
  wire :i_a3stg_frac1_din, width: 64
  wire :i_a3stg_frac1_q, width: 64
  wire :i_a3stg_frac1_si, width: 64
  wire :i_a3stg_ld0_frac_q, width: 64
  wire :i_a3stg_ld0_frac_si, width: 64
  wire :i_a3stg_expdec_q, width: 54
  wire :i_a3stg_expdec_si, width: 54
  wire :i_a3stg_denorm_din1, width: 54
  wire :i_a3stg_lead0_lead0, width: 6
  wire :i_astg_xtra_regs_din, width: 64
  wire :i_astg_xtra_regs_q, width: 64
  wire :i_astg_xtra_regs_si, width: 64
  wire :i_a4stg_rnd_frac_pre1_q, width: 64
  wire :i_a4stg_rnd_frac_pre1_si, width: 64
  wire :i_a4stg_rnd_frac_pre3_q, width: 64
  wire :i_a4stg_rnd_frac_pre3_si, width: 64
  wire :i_a4stg_rnd_frac_pre2_q, width: 64
  wire :i_a4stg_rnd_frac_pre2_si, width: 64
  wire :i_a4stg_shl_data_q, width: 64
  wire :i_a4stg_shl_data_si, width: 64
  wire :i_a5stg_rndadd_din, width: 58
  wire :i_a5stg_rndadd_q, width: 58
  wire :i_a5stg_rndadd_si, width: 58
  wire :i_a5stg_rnd_frac_q, width: 64
  wire :i_a5stg_rnd_frac_si, width: 64
  wire :i_a5stg_shl_q, width: 64
  wire :i_a5stg_shl_si, width: 64
  wire :a2stg_nx_neq0_84_tmp_6_0_0
  wire :a2stg_nx_neq0_84_tmp_6_1_1
  wire :astg_xtra_regs_3_3

  instance :ckbuf_add_frac_dp, ClkenBuf
  port [:ckbuf_add_frac_dp, :clk] => :clk
  port :rclk => [:ckbuf_add_frac_dp, :rclk]
  port :fadd_clken_l => [:ckbuf_add_frac_dp, :enb_l]
  port :se_l => [:ckbuf_add_frac_dp, :tmb_l]

  instance :i_a1stg_in1, DffeS407, SIZE: 63
  port :inq_in1 => [:i_a1stg_in1, :din]
  port :a1stg_step => [:i_a1stg_in1, :en]
  port :clk => [:i_a1stg_in1, :clk]
  port [:i_a1stg_in1, :q] => :i_a1stg_in1_q
  port :se => [:i_a1stg_in1, :se]
  port :i_a1stg_in1_si => [:i_a1stg_in1, :si]

  instance :i_a1stg_in1a, DffeS408, SIZE: 55
  port :i_a1stg_in1a_din => [:i_a1stg_in1a, :din]
  port :a1stg_step => [:i_a1stg_in1a, :en]
  port :clk => [:i_a1stg_in1a, :clk]
  port [:i_a1stg_in1a, :q] => :i_a1stg_in1a_q
  port :se => [:i_a1stg_in1a, :se]
  port :i_a1stg_in1a_si => [:i_a1stg_in1a, :si]

  instance :i_a1stg_in2, DffeS409, SIZE: 64
  port :inq_in2 => [:i_a1stg_in2, :din]
  port :a1stg_step => [:i_a1stg_in2, :en]
  port :clk => [:i_a1stg_in2, :clk]
  port [:i_a1stg_in2, :q] => :i_a1stg_in2_q
  port :se => [:i_a1stg_in2, :se]
  port :i_a1stg_in2_si => [:i_a1stg_in2, :si]

  instance :i_a1stg_in2a, DffeS408, SIZE: 55
  port :i_a1stg_in2a_din => [:i_a1stg_in2a, :din]
  port :a1stg_step => [:i_a1stg_in2a, :en]
  port :clk => [:i_a1stg_in2a, :clk]
  port [:i_a1stg_in2a, :q] => :i_a1stg_in2a_q
  port :se => [:i_a1stg_in2a, :se]
  port :i_a1stg_in2a_si => [:i_a1stg_in2a, :si]

  instance :i_a1stg_in2_gt_in1_frac, FpuIn2GtIn1Frac
  port :a1stg_in1a => [:i_a1stg_in2_gt_in1_frac, :din1]
  port :a1stg_in2a => [:i_a1stg_in2_gt_in1_frac, :din2]
  port :a1stg_sngop => [:i_a1stg_in2_gt_in1_frac, :sngop]
  port :a1stg_expadd3_11 => [:i_a1stg_in2_gt_in1_frac, :expadd11]
  port :a1stg_in2_eq_in1_exp => [:i_a1stg_in2_gt_in1_frac, :expeq]
  port [:i_a1stg_in2_gt_in1_frac, :din2_neq_din1] => :a1stg_in2_neq_in1_frac
  port [:i_a1stg_in2_gt_in1_frac, :din2_gt_din1] => :a1stg_in2_gt_in1_frac
  port [:i_a1stg_in2_gt_in1_frac, :din2_gt1_din1] => :a1stg_in2_gt_in1

  instance :i_a2stg_frac1, DffeS409, SIZE: 64
  port :a2stg_frac1_in => [:i_a2stg_frac1, :din]
  port :a6stg_step => [:i_a2stg_frac1, :en]
  port :clk => [:i_a2stg_frac1, :clk]
  port [:i_a2stg_frac1, :q] => :i_a2stg_frac1_q
  port :se => [:i_a2stg_frac1, :se]
  port :i_a2stg_frac1_si => [:i_a2stg_frac1, :si]

  instance :i_a2stg_frac2, DffeS409, SIZE: 64
  port :a2stg_frac2_in => [:i_a2stg_frac2, :din]
  port :a6stg_step => [:i_a2stg_frac2, :en]
  port :clk => [:i_a2stg_frac2, :clk]
  port [:i_a2stg_frac2, :q] => :i_a2stg_frac2_q
  port :se => [:i_a2stg_frac2, :se]
  port :i_a2stg_frac2_si => [:i_a2stg_frac2, :si]

  instance :i_a2stg_frac2a, DffeS409, SIZE: 64
  port :a2stg_frac2_in => [:i_a2stg_frac2a, :din]
  port :a6stg_step => [:i_a2stg_frac2a, :en]
  port :clk => [:i_a2stg_frac2a, :clk]
  port [:i_a2stg_frac2a, :q] => :i_a2stg_frac2a_q
  port :se => [:i_a2stg_frac2a, :se]
  port :i_a2stg_frac2a_si => [:i_a2stg_frac2a, :si]

  instance :i_a3stg_frac2, DffS79, SIZE: 64
  port :a3stg_frac2_in => [:i_a3stg_frac2, :din]
  port :clk => [:i_a3stg_frac2, :clk]
  port [:i_a3stg_frac2, :q] => :i_a3stg_frac2_q
  port :se => [:i_a3stg_frac2, :se]
  port :i_a3stg_frac2_si => [:i_a3stg_frac2, :si]

  instance :i_a3stg_frac1, DffeS409, SIZE: 64
  port :i_a3stg_frac1_din => [:i_a3stg_frac1, :din]
  port :a6stg_step => [:i_a3stg_frac1, :en]
  port :clk => [:i_a3stg_frac1, :clk]
  port [:i_a3stg_frac1, :q] => :i_a3stg_frac1_q
  port :se => [:i_a3stg_frac1, :se]
  port :i_a3stg_frac1_si => [:i_a3stg_frac1, :si]

  instance :i_a3stg_ld0_frac, DffeS409, SIZE: 64
  port :a2stg_fracadd => [:i_a3stg_ld0_frac, :din]
  port :a6stg_step => [:i_a3stg_ld0_frac, :en]
  port :clk => [:i_a3stg_ld0_frac, :clk]
  port [:i_a3stg_ld0_frac, :q] => :i_a3stg_ld0_frac_q
  port :se => [:i_a3stg_ld0_frac, :se]
  port :i_a3stg_ld0_frac_si => [:i_a3stg_ld0_frac, :si]

  instance :i_a3stg_expdec, DffeS410, SIZE: 54
  port :a2stg_expdec => [:i_a3stg_expdec, :din]
  port :a6stg_step => [:i_a3stg_expdec, :en]
  port :clk => [:i_a3stg_expdec, :clk]
  port [:i_a3stg_expdec, :q] => :i_a3stg_expdec_q
  port :se => [:i_a3stg_expdec, :se]
  port :i_a3stg_expdec_si => [:i_a3stg_expdec, :si]

  instance :i_a3stg_denorm, FpuDenormFrac
  port :i_a3stg_denorm_din1 => [:i_a3stg_denorm, :din1]
  port :a3stg_expdec => [:i_a3stg_denorm, :din2]
  port [:i_a3stg_denorm, :din2_din1_denorm] => :a3stg_denorm
  port [:i_a3stg_denorm, :din2_din1_denorm_inv] => :a3stg_denorm_inv
  port [:i_a3stg_denorm, :din2_din1_denorma] => :a3stg_denorma
  port [:i_a3stg_denorm, :din2_din1_denorm_inva] => :a3stg_denorm_inva

  instance :i_a3stg_lead0, FpuCntLead064b
  port :a3stg_ld0_frac => [:i_a3stg_lead0, :din]
  port [:i_a3stg_lead0, :lead0] => :i_a3stg_lead0_lead0

  instance :i_astg_xtra_regs, DffeS409, SIZE: 64
  port :i_astg_xtra_regs_din => [:i_astg_xtra_regs, :din]
  port :a6stg_step => [:i_astg_xtra_regs, :en]
  port :clk => [:i_astg_xtra_regs, :clk]
  port [:i_astg_xtra_regs, :q] => :i_astg_xtra_regs_q
  port :se => [:i_astg_xtra_regs, :se]
  port :i_astg_xtra_regs_si => [:i_astg_xtra_regs, :si]

  instance :i_a4stg_rnd_frac_pre1, DffS79, SIZE: 64
  port :a4stg_rnd_frac_pre1_in => [:i_a4stg_rnd_frac_pre1, :din]
  port :clk => [:i_a4stg_rnd_frac_pre1, :clk]
  port [:i_a4stg_rnd_frac_pre1, :q] => :i_a4stg_rnd_frac_pre1_q
  port :se => [:i_a4stg_rnd_frac_pre1, :se]
  port :i_a4stg_rnd_frac_pre1_si => [:i_a4stg_rnd_frac_pre1, :si]

  instance :i_a4stg_rnd_frac_pre3, DffS79, SIZE: 64
  port :a4stg_rnd_frac_pre3_in => [:i_a4stg_rnd_frac_pre3, :din]
  port :clk => [:i_a4stg_rnd_frac_pre3, :clk]
  port [:i_a4stg_rnd_frac_pre3, :q] => :i_a4stg_rnd_frac_pre3_q
  port :se => [:i_a4stg_rnd_frac_pre3, :se]
  port :i_a4stg_rnd_frac_pre3_si => [:i_a4stg_rnd_frac_pre3, :si]

  instance :i_a4stg_rnd_frac_pre2, DffS79, SIZE: 64
  port :a4stg_rnd_frac_pre2_in => [:i_a4stg_rnd_frac_pre2, :din]
  port :clk => [:i_a4stg_rnd_frac_pre2, :clk]
  port [:i_a4stg_rnd_frac_pre2, :q] => :i_a4stg_rnd_frac_pre2_q
  port :se => [:i_a4stg_rnd_frac_pre2, :se]
  port :i_a4stg_rnd_frac_pre2_si => [:i_a4stg_rnd_frac_pre2, :si]

  instance :i_a4stg_shl_data, DffeS409, SIZE: 64
  port :a4stg_shl_data_in => [:i_a4stg_shl_data, :din]
  port :a6stg_step => [:i_a4stg_shl_data, :en]
  port :clk => [:i_a4stg_shl_data, :clk]
  port [:i_a4stg_shl_data, :q] => :i_a4stg_shl_data_q
  port :se => [:i_a4stg_shl_data, :se]
  port :i_a4stg_shl_data_si => [:i_a4stg_shl_data, :si]

  instance :i_a5stg_rndadd, DffeS411, SIZE: 58
  port :i_a5stg_rndadd_din => [:i_a5stg_rndadd, :din]
  port :a6stg_step => [:i_a5stg_rndadd, :en]
  port :clk => [:i_a5stg_rndadd, :clk]
  port [:i_a5stg_rndadd, :q] => :i_a5stg_rndadd_q
  port :se => [:i_a5stg_rndadd, :se]
  port :i_a5stg_rndadd_si => [:i_a5stg_rndadd, :si]

  instance :i_a5stg_rnd_frac, DffeS409, SIZE: 64
  port :a4stg_rnd_frac => [:i_a5stg_rnd_frac, :din]
  port :a6stg_step => [:i_a5stg_rnd_frac, :en]
  port :clk => [:i_a5stg_rnd_frac, :clk]
  port [:i_a5stg_rnd_frac, :q] => :i_a5stg_rnd_frac_q
  port :se => [:i_a5stg_rnd_frac, :se]
  port :i_a5stg_rnd_frac_si => [:i_a5stg_rnd_frac, :si]

  instance :i_a5stg_shl, DffeS409, SIZE: 64
  port :a4stg_shl => [:i_a5stg_shl, :din]
  port :a6stg_step => [:i_a5stg_shl, :en]
  port :clk => [:i_a5stg_shl, :clk]
  port [:i_a5stg_shl, :q] => :i_a5stg_shl_q
  port :se => [:i_a5stg_shl, :se]
  port :i_a5stg_shl_si => [:i_a5stg_shl, :si]

  behavior do
    se_l <= (~se)
    _a1stg_in2_eq_in1_exp_1 = cat(
      (~(a1stg_in1[62..55] ^ a1stg_in2[62..55])),
      ((~(a1stg_in1[54..52] ^ a1stg_in2[54..52])) | a1stg_sngop.replicate(3))
    )
    a1stg_in2_eq_in1_exp <= reduce_and(_a1stg_in2_eq_in1_exp_1)
    _a1stg_norm_frac1_2 = ((a1stg_norm_dbl_in1.replicate(64) & cat(lit(1, width: 1), a1stg_in1[51..0], lit(0, width: 11))) | (a1stg_denorm_dbl_in1.replicate(64) & cat(a1stg_in1[51..0], lit(0, width: 12))))
    _a1stg_norm_frac1_3 = (a1stg_norm_sng_in1.replicate(64) & cat(lit(1, width: 1), a1stg_in1[54..32], lit(0, width: 40)))
    a1stg_norm_frac1 <= ((_a1stg_norm_frac1_2 | _a1stg_norm_frac1_3) | (a1stg_denorm_sng_in1.replicate(64) & cat(a1stg_in1[54..32], lit(0, width: 41))))
    _a1stg_norm_frac2_4 = ((a1stg_norm_dbl_in2.replicate(64) & cat(lit(1, width: 1), a1stg_in2[51..0], lit(0, width: 11))) | (a1stg_denorm_dbl_in2.replicate(64) & cat(a1stg_in2[51..0], lit(0, width: 12))))
    _a1stg_norm_frac2_5 = (a1stg_norm_sng_in2.replicate(64) & cat(lit(1, width: 1), a1stg_in2[54..32], lit(0, width: 40)))
    _a1stg_norm_frac2_6 = ((_a1stg_norm_frac2_4 | _a1stg_norm_frac2_5) | (a1stg_denorm_sng_in2.replicate(64) & cat(a1stg_in2[54..32], lit(0, width: 41))))
    a1stg_norm_frac2 <= (_a1stg_norm_frac2_6 | (a1stg_intlngop.replicate(64) & a1stg_in2))
    _a2stg_frac1_in_7 = (a1stg_faddsubop_inv | (~((a1stg_in2_gt_in1 & a1stg_2nan_in_inv) | a2stg_frac1_in_frac1))).replicate(64)
    _a2stg_frac1_in_8 = cat(
      a1stg_norm_frac1[63], (a1stg_norm_frac1[62] | a2stg_frac1_in_qnan),
      (a1stg_norm_frac1[61..40] | a2stg_frac1_in_nv.replicate(22)),
      (a1stg_norm_frac1[39..11] | a2stg_frac1_in_nv_dbl.replicate(29)), a1stg_norm_frac1[10..0]
    )
    _a2stg_frac1_in_9 = cat(
      a1stg_norm_frac2[63], (a1stg_norm_frac2[62] | a2stg_frac1_in_qnan),
      (a1stg_norm_frac2[61..40] | a2stg_frac1_in_nv.replicate(22)),
      (a1stg_norm_frac2[39..11] | a2stg_frac1_in_nv_dbl.replicate(29)), a1stg_norm_frac2[10..0]
    )
    _a2stg_frac1_in_10 = ((a2stg_frac1_in_frac2 & (a1stg_in2_gt_in1 | a2stg_frac1_in_frac1)).replicate(64) & _a2stg_frac1_in_9)
    a2stg_frac1_in <= ((_a2stg_frac1_in_7 & _a2stg_frac1_in_8) | _a2stg_frac1_in_10)
    _a2stg_frac2_in_11 = cat(
      a1stg_norm_frac2[63], (a1stg_norm_frac2[62] | a2stg_frac2_in_qnan), a1stg_norm_frac2[61..0]
    )
    _a2stg_frac2_in_12 = ((a1stg_faddsubop_inv.replicate(64) & _a2stg_frac2_in_11) | ((a2stg_frac2_in_frac1 & (~a1stg_in2_gt_in1)).replicate(64) & _a2stg_frac2_in_11))
    a2stg_frac2_in <= (_a2stg_frac2_in_12 | ((a2stg_frac2_in_frac1 & a1stg_in2_gt_in1).replicate(64) & a1stg_norm_frac1))
    a2stg_frac2_63 <= a2stg_frac2[63]
    a2stg_frac2hi_neq_0 <= reduce_or(a2stg_frac2[62..32])
    a2stg_frac2lo_neq_0 <= reduce_or(a2stg_frac2[31..11])
    _a2stg_shr_tmp2_13 = cat(
      a2stg_shr_cnt_5[0].replicate(24), a2stg_shr_cnt_5[1].replicate(16),
      a2stg_shr_cnt_5[2].replicate(13), a2stg_shr_cnt_5[3].replicate(11)
    )
    _a2stg_shr_tmp2_14 = cat(
      a2stg_shr_cnt_5_inv[0].replicate(24), a2stg_shr_cnt_5_inv[1].replicate(16),
      a2stg_shr_cnt_5_inv[2].replicate(13), a2stg_shr_cnt_5_inv[3].replicate(11)
    )
    a2stg_shr_tmp2 <= ((_a2stg_shr_tmp2_13 & cat(lit(0, width: 32), a2stg_frac2a[63..32])) | (_a2stg_shr_tmp2_14 & a2stg_frac2a))
    _a2stg_shr_tmp4_15 = cat(
      a2stg_shr_cnt_4[0].replicate(24), a2stg_shr_cnt_4[1].replicate(16),
      a2stg_shr_cnt_4[2].replicate(13), a2stg_shr_cnt_4[3].replicate(11)
    )
    _a2stg_shr_tmp4_16 = (cat((~a2stg_shr_cnt_4[4]).replicate(43), (~a2stg_shr_cnt_4[4]).replicate(21)) & a2stg_shr_tmp2)
    a2stg_shr_tmp4 <= ((_a2stg_shr_tmp4_15 & cat(lit(0, width: 16), a2stg_shr_tmp2[63..16])) | _a2stg_shr_tmp4_16)
    _a2stg_shr_tmp6_17 = cat(
      a2stg_shr_cnt_3[0].replicate(24), a2stg_shr_cnt_3[1].replicate(16),
      a2stg_shr_cnt_3[2].replicate(13), a2stg_shr_cnt_3[3].replicate(11)
    )
    _a2stg_shr_tmp6_18 = ((_a2stg_shr_tmp6_17 & cat(lit(0, width: 8), a2stg_shr_tmp4[63..8])) | ((~a2stg_shr_cnt_3[4]).replicate(64) & a2stg_shr_tmp4))
    a2stg_shr_tmp6 <= (~_a2stg_shr_tmp6_18)
    _a2stg_shr_tmp8_19 = ((cat(a2stg_shr_cnt_2[0].replicate(43), a2stg_shr_cnt_2[0].replicate(21)) | a2stg_shr_tmp6) & ((~a2stg_shr_cnt_2[1]).replicate(64) | cat(lit(15, width: 4), a2stg_shr_tmp6[63..4])))
    a2stg_shr_tmp8 <= (~_a2stg_shr_tmp8_19)
    _a2stg_shr_tmp10_20 = (cat(a2stg_shr_cnt_1[0].replicate(43), a2stg_shr_cnt_1[0].replicate(21)) & cat(lit(0, width: 2), a2stg_shr_tmp8[63..2]))
    a2stg_shr_tmp10 <= (~(_a2stg_shr_tmp10_20 | ((~a2stg_shr_cnt_1[1]).replicate(64) & a2stg_shr_tmp8)))
    _a2stg_shr_21 = ((cat(a2stg_shr_cnt_0[0].replicate(43), a2stg_shr_cnt_0[0].replicate(21)) | a2stg_shr_tmp10) & ((~a2stg_shr_cnt_0[1]).replicate(64) | cat(lit(1, width: 1), a2stg_shr_tmp10[63..1])))
    a2stg_shr <= (~_a2stg_shr_21)
    a2stg_shr_tmp18 <= (~a2stg_shr_tmp2)
    a2stg_shr_tmp13 <= a2stg_shr_tmp4
    _a2stg_fsdtoi_nx_22 = ((reduce_or(a2stg_shr_tmp13[31..0]) | (~reduce_and(a2stg_shr_tmp6[31..24]))) | reduce_or(a2stg_shr_tmp8[31..28]))
    a2stg_fsdtoi_nx <= ((_a2stg_fsdtoi_nx_22 | (~reduce_and(a2stg_shr_tmp10[31..30]))) | a2stg_shr[31])
    _a2stg_nx_neq0_84_tmp_1_23 = ((a2stg_frac2a[43..0] & a2stg_shr_cnt[5].replicate(44)) | (cat(a2stg_frac2a[11..0], lit(0, width: 32)) & (~a2stg_shr_cnt[5]).replicate(44)))
    a2stg_nx_neq0_84_tmp_1 <= (~_a2stg_nx_neq0_84_tmp_1_23)
    _a2stg_nx_neq0_84_tmp_2_24 = (cat(a2stg_shr_tmp18[27..12], a2stg_nx_neq0_84_tmp_1[43..32]) | (~a2stg_shr_cnt[4]).replicate(28))
    _a2stg_nx_neq0_84_tmp_2_25 = (_a2stg_nx_neq0_84_tmp_2_24 & (a2stg_nx_neq0_84_tmp_1[43..16] | a2stg_shr_cnt[4].replicate(28)))
    a2stg_nx_neq0_84_tmp_2 <= (~_a2stg_nx_neq0_84_tmp_2_25)
    _a2stg_nx_neq0_84_tmp_3_26 = ((cat(a2stg_shr_tmp13[19..12], a2stg_nx_neq0_84_tmp_2[27..16]) & a2stg_shr_cnt[3].replicate(20)) | (a2stg_nx_neq0_84_tmp_2[27..8] & (~a2stg_shr_cnt[3]).replicate(20)))
    a2stg_nx_neq0_84_tmp_3 <= (~_a2stg_nx_neq0_84_tmp_3_26)
    _a2stg_nx_neq0_84_tmp_4_27 = (cat(a2stg_shr_tmp6[15..12], a2stg_nx_neq0_84_tmp_3[19..8]) | (~a2stg_shr_cnt[2]).replicate(16))
    a2stg_nx_neq0_84_tmp_4 <= (~(_a2stg_nx_neq0_84_tmp_4_27 & (a2stg_nx_neq0_84_tmp_3[19..4] | a2stg_shr_cnt[2].replicate(16))))
    _a2stg_nx_neq0_84_tmp_5_28 = ((a2stg_nx_neq0_84_tmp_4[15..4] & a2stg_shr_cnt[1].replicate(12)) | (a2stg_nx_neq0_84_tmp_4[13..2] & (~a2stg_shr_cnt[1]).replicate(12)))
    a2stg_nx_neq0_84_tmp_5 <= (~_a2stg_nx_neq0_84_tmp_5_28)
    _a2stg_nx_neq0_84_tmp_6_51_29 = ((a2stg_nx_neq0_84_tmp_5[2] | (~a2stg_shr_cnt[0])) & (a2stg_nx_neq0_84_tmp_5[1] | a2stg_shr_cnt[0]))
    a2stg_nx_neq0_84_tmp_6_51 <= (~_a2stg_nx_neq0_84_tmp_6_51_29)
    _a2stg_fsdtoix_nx_30 = (((~reduce_and(a2stg_nx_neq0_84_tmp_1[31..0])) | reduce_or(a2stg_nx_neq0_84_tmp_2[15..0])) | (~reduce_and(a2stg_nx_neq0_84_tmp_3[7..0])))
    _a2stg_fsdtoix_nx_31 = ((_a2stg_fsdtoix_nx_30 | reduce_or(a2stg_nx_neq0_84_tmp_4[3..0])) | (~reduce_and(a2stg_nx_neq0_84_tmp_5[1..0])))
    a2stg_fsdtoix_nx <= (_a2stg_fsdtoix_nx_31 | a2stg_nx_neq0_84_tmp_6_51)
    _a2stg_shr_60_0_neq_0_32 = (((~reduce_and(a2stg_nx_neq0_84_tmp_1[40..0])) | reduce_or(a2stg_nx_neq0_84_tmp_2[24..9])) | (~reduce_and(a2stg_nx_neq0_84_tmp_3[16..9])))
    _a2stg_shr_60_0_neq_0_33 = ((_a2stg_shr_60_0_neq_0_32 | reduce_or(a2stg_nx_neq0_84_tmp_4[12..9])) | (~reduce_and(a2stg_nx_neq0_84_tmp_5[10..9])))
    a2stg_shr_60_0_neq_0 <= (_a2stg_shr_60_0_neq_0_33 | reduce_or(a2stg_nx_neq0_84_tmp_6))
    _a2stg_shr_frac2_inv_34 = (a2stg_shr_frac2_shr_int.replicate(64) & cat(lit(0, width: 1), a2stg_shr[63..9], a2stg_shr_60_0_neq_0, lit(0, width: 7)))
    _a2stg_shr_frac2_inv_35 = (_a2stg_shr_frac2_inv_34 | ((a2stg_shr_frac2_shr_dbl & a2stg_expadd_11).replicate(64) & a2stg_shr))
    _a2stg_shr_frac2_inv_36 = ((a2stg_shr_frac2_shr_sng & a2stg_expadd_11).replicate(64) & cat(a2stg_shr[63..32], lit(0, width: 32)))
    _a2stg_shr_frac2_inv_37 = ((_a2stg_shr_frac2_inv_35 | _a2stg_shr_frac2_inv_36) | ((a2stg_shr_frac2_max & (~a2stg_expadd_11)).replicate(64) & lit(0x7fffffffffffffff, width: 64)))
    a2stg_shr_frac2_inv <= (~(_a2stg_shr_frac2_inv_37 | ((~a6stg_step).replicate(64) & a3stg_frac2)))
    a3stg_frac2_in <= (~(a2stg_shr_frac2_inv ^ a2stg_sub_step.replicate(64)))
    _a2stg_fracadd_in2_38 = ((a2stg_fracadd_frac2_inv.replicate(64) & (~a2stg_frac2)) | (a2stg_fracadd_frac2_inv_shr1.replicate(64) & (~cat(lit(0, width: 1), a2stg_frac2[63..1]))))
    a2stg_fracadd_in2 <= (_a2stg_fracadd_in2_38 | (a2stg_fracadd_frac2.replicate(64) & a2stg_frac2))
    a2stg_fracadd <= ((a2stg_frac1 + a2stg_fracadd_in2).resize(64) + cat(lit(0, width: 63), a2stg_fracadd_cin)).resize(64)
    a2stg_expdec_tmp <= (lit(0x20000000000000, width: 54) >> a2stg_exp)
    a2stg_expdec <= (a2stg_expdec_tmp & a2stg_expdec_neq_0.replicate(54))
    a3stg_ld0_dnrm_10 <= ((a3stg_faddsubopa[0] & a3stg_ld0_frac[10]) | ((~a3stg_faddsubopa[0]) & reduce_or(a3stg_ld0_frac[10..0])))
    a3stg_fracadd <= ((a3stg_frac1 + a3stg_frac2).resize(64) + cat(lit(0, width: 63), a3stg_suba)).resize(64)
    a4stg_round_in <= ((a3stg_fracadd[61] | a3stg_fracadd[62]) | a3stg_fracadd[63])
    a3stg_inc_exp_inv <= (~a3stg_fracadd[63])
    a3stg_same_exp_inv <= (~(((~a3stg_fracadd[63]) & a3stg_fracadd[62]) | ((~a3stg_fracadd[63]) & a3stg_exp10_0_eq0)))
    a3stg_dec_exp_inv <= (~((((~a3stg_fracadd[63]) & (~a3stg_fracadd[62])) & a3stg_fracadd[61]) & (~a3stg_exp10_0_eq0)))
    a3stg_inc_exp_inva <= (~a3stg_fracadd[63])
    _a3stg_fsame_exp_inv_39 = (((((~a3stg_fracadd[63]) & (~a3stg_fracadd[62])) & a3stg_fracadd[61]) & a3stg_exp10_1_eq0) & a3stg_exp_0)
    a3stg_fsame_exp_inv <= (~(_a3stg_fsame_exp_inv_39 | (((~a3stg_fracadd[63]) & a3stg_fracadd[62]) & (~a3stg_exp10_0_eq0))))
    a3stg_fdec_exp_inv <= (~((((~a3stg_fracadd[63]) & (~a3stg_fracadd[62])) & a3stg_fracadd[61]) & (~a3stg_exp10_1_eq0)))
    a4stg_rnd_frac_pre1_in <= (((a3stg_faddsubopa[1] & a6stg_step) & (~a3stg_fdec_exp_inv)).replicate(64) & cat(a3stg_fracadd[61..0], lit(0, width: 2)))
    a4stg_rnd_frac_pre3_in <= (((a3stg_faddsubopa[1] & a6stg_step) & (~a3stg_fsame_exp_inv)).replicate(64) & cat(a3stg_fracadd[62..0], lit(0, width: 1)))
    _a4stg_rnd_frac_pre2_in_40 = ((((a3stg_faddsubopa[1] & a6stg_step) & (~a3stg_inc_exp_inva)).replicate(64) & a3stg_fracadd) | (((~a4stg_rnd_frac_add_inv) & a6stg_step).replicate(64) & a3stg_fracadd))
    _a4stg_rnd_frac_pre2_in_41 = (_a4stg_rnd_frac_pre2_in_40 | (((~a3stg_fdtos_inv) & a6stg_step).replicate(64) & cat(a3stg_fracadd[62..0], lit(0, width: 1))))
    _a4stg_rnd_frac_pre2_in_42 = (_a4stg_rnd_frac_pre2_in_41 | (((~a4stg_fixtos_fxtod_inv) & a6stg_step).replicate(64) & a4stg_shl))
    a4stg_rnd_frac_pre2_in <= (_a4stg_rnd_frac_pre2_in_42 | ((~a6stg_step).replicate(64) & a4stg_rnd_frac))
    a4stg_shl_data_in <= ((a3stg_denorm_inva.replicate(64) & a3stg_ld0_frac) | (a3stg_denorma.replicate(64) & cat(lit(0, width: 1), a3stg_ld0_frac[63..1])))
    a4stg_rnd_frac <= ((a4stg_rnd_frac_pre1 | a4stg_rnd_frac_pre2) | a4stg_rnd_frac_pre3)
    a4stg_rnd_frac_40 <= a4stg_rnd_frac[40]
    a4stg_rnd_frac_39 <= a4stg_rnd_frac[39]
    a4stg_rnd_frac_11 <= a4stg_rnd_frac[11]
    a4stg_rnd_frac_10 <= a4stg_rnd_frac[10]
    a4stg_frac_9_0_nx <= reduce_or(a4stg_rnd_frac[9..0])
    a4stg_frac_dbl_nx <= (a4stg_frac_9_0_nx | a4stg_rnd_frac[10])
    a4stg_frac_38_0_nx <= (a4stg_frac_dbl_nx | reduce_or(a4stg_rnd_frac[38..11]))
    a4stg_frac_sng_nx <= (a4stg_frac_38_0_nx | a4stg_rnd_frac[39])
    a4stg_frac_neq_0 <= (a4stg_frac_sng_nx | reduce_or(a4stg_rnd_frac[63..40]))
    a4stg_rndadd_tmp <= (cat(lit(0, width: 1), a4stg_rnd_frac[62..11]) + cat(lit(0, width: 23), a4stg_rnd_sng, lit(0, width: 28), a4stg_rnd_dbl)).resize(53)
    a4stg_rndadd_cout <= a4stg_rndadd_tmp[52]
    a4stg_rndadd <= a4stg_rndadd_tmp[51..0]
    a4stg_shl_data_neq_0 <= reduce_or(a4stg_shl_data)
    _a4stg_shl_tmp4_43 = cat(
      a4stg_shl_cnt_dec54_0[0].replicate(32), a4stg_shl_cnt_dec54_0[1].replicate(21),
      a4stg_shl_cnt_dec54_0[2].replicate(11)
    )
    _a4stg_shl_tmp4_44 = cat(
      a4stg_shl_cnt_dec54_1[0].replicate(32), a4stg_shl_cnt_dec54_1[1].replicate(21),
      a4stg_shl_cnt_dec54_1[2].replicate(11)
    )
    _a4stg_shl_tmp4_45 = ((_a4stg_shl_tmp4_43 & a4stg_shl_data) | (_a4stg_shl_tmp4_44 & cat(a4stg_shl_data[47..0], lit(0, width: 16))))
    _a4stg_shl_tmp4_46 = cat(
      a4stg_shl_cnt_dec54_2[0].replicate(32), a4stg_shl_cnt_dec54_2[1].replicate(21),
      a4stg_shl_cnt_dec54_2[2].replicate(11)
    )
    _a4stg_shl_tmp4_47 = cat(
      a4stg_shl_cnt_dec54_3[0].replicate(32), a4stg_shl_cnt_dec54_3[1].replicate(21),
      a4stg_shl_cnt_dec54_3[2].replicate(11)
    )
    a4stg_shl_tmp4 <= ((_a4stg_shl_tmp4_45 | (_a4stg_shl_tmp4_46 & cat(a4stg_shl_data[31..0], lit(0, width: 32)))) | (_a4stg_shl_tmp4_47 & cat(a4stg_shl_data[15..0], lit(0, width: 32), lit(0, width: 16))))
    a4stg_shl <= (a4stg_shl_tmp4 << a4stg_shl_cnt[3..0])
    _add_frac_out_48 = ((a5stg_frac_out_rndadd.replicate(64) & cat(lit(0, width: 1), a5stg_rndadd, lit(0, width: 11))) | (a5stg_frac_out_rnd_frac.replicate(64) & a5stg_rnd_frac))
    add_frac_out <= ((_add_frac_out_48 | (a5stg_in_of.replicate(64) & a5stg_to_0.replicate(64))) | (a5stg_frac_out_shl.replicate(64) & a5stg_shl))
    a1stg_in1 <= i_a1stg_in1_q
    i_a1stg_in1_si <= lit(0, width: 63)
    i_a1stg_in1a_din <= inq_in1[54..0]
    a1stg_in1a <= i_a1stg_in1a_q
    i_a1stg_in1a_si <= lit(0, width: 55)
    a1stg_in2 <= i_a1stg_in2_q
    i_a1stg_in2_si <= lit(0, width: 64)
    i_a1stg_in2a_din <= inq_in2[54..0]
    a1stg_in2a <= i_a1stg_in2a_q
    i_a1stg_in2a_si <= lit(0, width: 55)
    a2stg_frac1 <= i_a2stg_frac1_q
    i_a2stg_frac1_si <= lit(0, width: 64)
    a2stg_frac2 <= i_a2stg_frac2_q
    i_a2stg_frac2_si <= lit(0, width: 64)
    a2stg_frac2a <= i_a2stg_frac2a_q
    i_a2stg_frac2a_si <= lit(0, width: 64)
    a3stg_frac2 <= i_a3stg_frac2_q
    i_a3stg_frac2_si <= lit(0, width: 64)
    i_a3stg_frac1_din <= cat(lit(0, width: 1), a2stg_frac1[63..1])
    a3stg_frac1 <= i_a3stg_frac1_q
    i_a3stg_frac1_si <= lit(0, width: 64)
    a3stg_ld0_frac <= i_a3stg_ld0_frac_q
    i_a3stg_ld0_frac_si <= lit(0, width: 64)
    a3stg_expdec <= i_a3stg_expdec_q
    i_a3stg_expdec_si <= lit(0, width: 54)
    i_a3stg_denorm_din1 <= cat(a3stg_ld0_frac[63..11], a3stg_ld0_dnrm_10)
    a3stg_lead0 <= i_a3stg_lead0_lead0
    i_astg_xtra_regs_din <= cat(
      a2stg_shr_cnt_5_inv_in.replicate(4), a2stg_shr_cnt_in[5].replicate(4), a2stg_shr_cnt_in[5..3],
      a2stg_shr_cnt_in[4].replicate(5), a2stg_shr_cnt_in[3].replicate(5), a2stg_shr_cnt_in,
      a4stg_round_in, a2stg_shr_cnt_in[2].replicate(2), a2stg_shr_cnt_in[1].replicate(2),
      a2stg_shr_cnt_in[0].replicate(2), a4stg_shl_cnt_in[6].replicate(3),
      a4stg_shl_cnt_in[7].replicate(3), a4stg_shl_cnt_in[8].replicate(3),
      a4stg_shl_cnt_in[9].replicate(3), a4stg_shl_cnt_in[5..0], a2stg_shr_cnt_in[5].replicate(3),
      a2stg_fracadd_frac2_inv_in, a2stg_fracadd_frac2_inv_shr1_in, a3stg_denorm_inva,
      a2stg_fsdtoix_nx, a2stg_fsdtoi_nx, lit(0, width: 1), a2stg_fracadd_cin_in,
      a3stg_sub_in.replicate(2)
    )
    a3stg_suba <= i_astg_xtra_regs_q[0]
    a3stg_sub <= i_astg_xtra_regs_q[1]
    a2stg_fracadd_cin <= i_astg_xtra_regs_q[2]
    a3stg_fsdtoi_nx <= i_astg_xtra_regs_q[4]
    a3stg_fsdtoix_nx <= i_astg_xtra_regs_q[5]
    a4stg_denorm_inv <= i_astg_xtra_regs_q[6]
    a2stg_fracadd_frac2_inv_shr1 <= i_astg_xtra_regs_q[7]
    a2stg_fracadd_frac2_inv <= i_astg_xtra_regs_q[8]
    a2stg_shr_cnta_5 <= i_astg_xtra_regs_q[11..9]
    a4stg_shl_cnt <= i_astg_xtra_regs_q[17..12]
    a4stg_shl_cnt_dec54_3 <= i_astg_xtra_regs_q[20..18]
    a4stg_shl_cnt_dec54_2 <= i_astg_xtra_regs_q[23..21]
    a4stg_shl_cnt_dec54_1 <= i_astg_xtra_regs_q[26..24]
    a4stg_shl_cnt_dec54_0 <= i_astg_xtra_regs_q[29..27]
    a2stg_shr_cnt_0 <= i_astg_xtra_regs_q[31..30]
    a2stg_shr_cnt_1 <= i_astg_xtra_regs_q[33..32]
    a2stg_shr_cnt_2 <= i_astg_xtra_regs_q[35..34]
    a4stg_round <= i_astg_xtra_regs_q[36]
    a2stg_shr_cnt <= i_astg_xtra_regs_q[42..37]
    a2stg_shr_cnt_3 <= i_astg_xtra_regs_q[47..43]
    a2stg_shr_cnt_4 <= i_astg_xtra_regs_q[52..48]
    a2stg_shr_cnta <= i_astg_xtra_regs_q[55..53]
    a2stg_shr_cnt_5 <= i_astg_xtra_regs_q[59..56]
    a2stg_shr_cnt_5_inv <= i_astg_xtra_regs_q[63..60]
    i_astg_xtra_regs_si <= lit(0, width: 64)
    a4stg_rnd_frac_pre1 <= i_a4stg_rnd_frac_pre1_q
    i_a4stg_rnd_frac_pre1_si <= lit(0, width: 64)
    a4stg_rnd_frac_pre3 <= i_a4stg_rnd_frac_pre3_q
    i_a4stg_rnd_frac_pre3_si <= lit(0, width: 64)
    a4stg_rnd_frac_pre2 <= i_a4stg_rnd_frac_pre2_q
    i_a4stg_rnd_frac_pre2_si <= lit(0, width: 64)
    a4stg_shl_data <= i_a4stg_shl_data_q
    i_a4stg_shl_data_si <= lit(0, width: 64)
    i_a5stg_rndadd_din <= cat(
      a4stg_rndadd_cout, add_frac_out_rndadd, add_frac_out_rnd_frac, a4stg_in_of, add_frac_out_shl,
      a4stg_to_0, a4stg_rndadd
    )
    a5stg_rndadd <= i_a5stg_rndadd_q[51..0]
    a5stg_to_0 <= i_a5stg_rndadd_q[52]
    a5stg_frac_out_shl <= i_a5stg_rndadd_q[53]
    a5stg_in_of <= i_a5stg_rndadd_q[54]
    a5stg_frac_out_rnd_frac <= i_a5stg_rndadd_q[55]
    a5stg_frac_out_rndadd <= i_a5stg_rndadd_q[56]
    add_of_out_cout <= i_a5stg_rndadd_q[57]
    i_a5stg_rndadd_si <= lit(0, width: 58)
    a5stg_rnd_frac <= i_a5stg_rnd_frac_q
    i_a5stg_rnd_frac_si <= lit(0, width: 64)
    a5stg_shl <= i_a5stg_shl_q
    i_a5stg_shl_si <= lit(0, width: 64)
    a2stg_nx_neq0_84_tmp_6_0_0 <= (~(a2stg_shr_cnt[0] | a2stg_nx_neq0_84_tmp_5[10]))
    a2stg_nx_neq0_84_tmp_6_1_1 <= (~((~a2stg_shr_cnt[0]) | a2stg_nx_neq0_84_tmp_5[11]))
    a2stg_nx_neq0_84_tmp_6 <= cat(a2stg_nx_neq0_84_tmp_6_1_1, a2stg_nx_neq0_84_tmp_6_0_0)
    astg_xtra_regs_3_3 <= i_astg_xtra_regs_q[3]
    astg_xtra_regs <= cat(lit(0, width: 60), astg_xtra_regs_3_3, lit(0, width: 3))
    so <= lit(0, width: 1)
  end
end
