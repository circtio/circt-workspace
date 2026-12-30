# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_in.v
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

# design/sys/iop/fpu/rtl/fpu_in.v:27 (fixed configuration)
class FpuIn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_in"
  end

  input :pcx_fpio_data_rdy_px2
  input :pcx_fpio_data_px2, width: 124
  input :a1stg_step
  input :m1stg_step
  input :d1stg_step
  input :add_pipe_active
  input :mul_pipe_active
  input :div_pipe_active
  input :inq_dout, width: 155
  input :sehold
  input :arst_l
  input :grst_l
  input :rclk
  output :fadd_clken_l
  output :fmul_clken_l
  output :fdiv_clken_l
  output :inq_add
  output :inq_mul
  output :inq_div
  output :inq_id, width: 5
  output :inq_rnd_mode, width: 2
  output :inq_fcc, width: 2
  output :inq_op, width: 8
  output :inq_in1_exp_neq_ffs
  output :inq_in1_exp_eq_0
  output :inq_in1_53_0_neq_0
  output :inq_in1_50_0_neq_0
  output :inq_in1_53_32_neq_0
  output :inq_in1, width: 64
  output :inq_in2_exp_neq_ffs
  output :inq_in2_exp_eq_0
  output :inq_in2_53_0_neq_0
  output :inq_in2_50_0_neq_0
  output :inq_in2_53_32_neq_0
  output :inq_in2, width: 64
  output :fp_id_in, width: 5
  output :fp_rnd_mode_in, width: 2
  output :fp_fcc_in, width: 2
  output :fp_op_in, width: 8
  output :fp_src1_in, width: 69
  output :fp_src2_in, width: 69
  output :inq_rdaddr, width: 4
  output :inq_wraddr, width: 4
  output :inq_read_en
  output :inq_we
  input :se
  input :si
  output :so

  wire :inq_bp
  wire :inq_bp_inv
  wire :inq_fwrd
  wire :inq_fwrd_inv
  wire :fp_op_in_7in
  wire :fp_data_rdy
  wire :scan_out_fpu_in_ctl
  wire :fpu_in_ctl_pcx_fpio_data_px2, width: 6
  wire :fpu_in_ctl_fp_op_in, width: 2
  wire :fpu_in_ctl_inq_wraddr, width: 4
  wire :fpu_in_ctl_inq_rdaddr, width: 4
  wire :fpu_in_dp_fpio_data_px2_116_112, width: 5
  wire :fpu_in_dp_fpio_data_px2_79_72, width: 8
  wire :fpu_in_dp_fpio_data_px2_67_0, width: 68
  wire :fpu_in_dp_inq_id, width: 5
  wire :fpu_in_dp_inq_rnd_mode, width: 2
  wire :fpu_in_dp_inq_fcc, width: 2
  wire :fpu_in_dp_inq_op, width: 8
  wire :fpu_in_dp_inq_in1, width: 64
  wire :fpu_in_dp_inq_in2, width: 64
  wire :fpu_in_dp_fp_id_in, width: 5
  wire :fpu_in_dp_fp_rnd_mode_in, width: 2
  wire :fpu_in_dp_fp_fcc_in, width: 2
  wire :fpu_in_dp_fp_op_in, width: 8
  wire :fpu_in_dp_fp_src1_in, width: 69
  wire :fpu_in_dp_fp_src2_in, width: 69

  instance :fpu_in_ctl, FpuInCtl
  port :pcx_fpio_data_rdy_px2 => [:fpu_in_ctl, :pcx_fpio_data_rdy_px2]
  port :fpu_in_ctl_pcx_fpio_data_px2 => [:fpu_in_ctl, :pcx_fpio_data_px2]
  port :fpu_in_ctl_fp_op_in => [:fpu_in_ctl, :fp_op_in]
  port :fp_op_in_7in => [:fpu_in_ctl, :fp_op_in_7in]
  port :a1stg_step => [:fpu_in_ctl, :a1stg_step]
  port :m1stg_step => [:fpu_in_ctl, :m1stg_step]
  port :d1stg_step => [:fpu_in_ctl, :d1stg_step]
  port :add_pipe_active => [:fpu_in_ctl, :add_pipe_active]
  port :mul_pipe_active => [:fpu_in_ctl, :mul_pipe_active]
  port :div_pipe_active => [:fpu_in_ctl, :div_pipe_active]
  port :sehold => [:fpu_in_ctl, :sehold]
  port :arst_l => [:fpu_in_ctl, :arst_l]
  port :grst_l => [:fpu_in_ctl, :grst_l]
  port :rclk => [:fpu_in_ctl, :rclk]
  port [:fpu_in_ctl, :fp_data_rdy] => :fp_data_rdy
  port [:fpu_in_ctl, :fadd_clken_l] => :fadd_clken_l
  port [:fpu_in_ctl, :fmul_clken_l] => :fmul_clken_l
  port [:fpu_in_ctl, :fdiv_clken_l] => :fdiv_clken_l
  port [:fpu_in_ctl, :inq_we] => :inq_we
  port [:fpu_in_ctl, :inq_wraddr] => :fpu_in_ctl_inq_wraddr
  port [:fpu_in_ctl, :inq_read_en] => :inq_read_en
  port [:fpu_in_ctl, :inq_rdaddr] => :fpu_in_ctl_inq_rdaddr
  port [:fpu_in_ctl, :inq_bp] => :inq_bp
  port [:fpu_in_ctl, :inq_bp_inv] => :inq_bp_inv
  port [:fpu_in_ctl, :inq_fwrd] => :inq_fwrd
  port [:fpu_in_ctl, :inq_fwrd_inv] => :inq_fwrd_inv
  port [:fpu_in_ctl, :inq_add] => :inq_add
  port [:fpu_in_ctl, :inq_mul] => :inq_mul
  port [:fpu_in_ctl, :inq_div] => :inq_div
  port :se => [:fpu_in_ctl, :se]
  port :si => [:fpu_in_ctl, :si]
  port [:fpu_in_ctl, :so] => :scan_out_fpu_in_ctl

  instance :fpu_in_dp, FpuInDp
  port :fp_data_rdy => [:fpu_in_dp, :fp_data_rdy]
  port :fpu_in_dp_fpio_data_px2_116_112 => [:fpu_in_dp, :fpio_data_px2_116_112]
  port :fpu_in_dp_fpio_data_px2_79_72 => [:fpu_in_dp, :fpio_data_px2_79_72]
  port :fpu_in_dp_fpio_data_px2_67_0 => [:fpu_in_dp, :fpio_data_px2_67_0]
  port :inq_fwrd => [:fpu_in_dp, :inq_fwrd]
  port :inq_fwrd_inv => [:fpu_in_dp, :inq_fwrd_inv]
  port :inq_bp => [:fpu_in_dp, :inq_bp]
  port :inq_bp_inv => [:fpu_in_dp, :inq_bp_inv]
  port :inq_dout => [:fpu_in_dp, :inq_dout]
  port :rclk => [:fpu_in_dp, :rclk]
  port [:fpu_in_dp, :fp_op_in_7in] => :fp_op_in_7in
  port [:fpu_in_dp, :inq_id] => :fpu_in_dp_inq_id
  port [:fpu_in_dp, :inq_rnd_mode] => :fpu_in_dp_inq_rnd_mode
  port [:fpu_in_dp, :inq_fcc] => :fpu_in_dp_inq_fcc
  port [:fpu_in_dp, :inq_op] => :fpu_in_dp_inq_op
  port [:fpu_in_dp, :inq_in1_exp_neq_ffs] => :inq_in1_exp_neq_ffs
  port [:fpu_in_dp, :inq_in1_exp_eq_0] => :inq_in1_exp_eq_0
  port [:fpu_in_dp, :inq_in1_53_0_neq_0] => :inq_in1_53_0_neq_0
  port [:fpu_in_dp, :inq_in1_50_0_neq_0] => :inq_in1_50_0_neq_0
  port [:fpu_in_dp, :inq_in1_53_32_neq_0] => :inq_in1_53_32_neq_0
  port [:fpu_in_dp, :inq_in1] => :fpu_in_dp_inq_in1
  port [:fpu_in_dp, :inq_in2_exp_neq_ffs] => :inq_in2_exp_neq_ffs
  port [:fpu_in_dp, :inq_in2_exp_eq_0] => :inq_in2_exp_eq_0
  port [:fpu_in_dp, :inq_in2_53_0_neq_0] => :inq_in2_53_0_neq_0
  port [:fpu_in_dp, :inq_in2_50_0_neq_0] => :inq_in2_50_0_neq_0
  port [:fpu_in_dp, :inq_in2_53_32_neq_0] => :inq_in2_53_32_neq_0
  port [:fpu_in_dp, :inq_in2] => :fpu_in_dp_inq_in2
  port [:fpu_in_dp, :fp_id_in] => :fpu_in_dp_fp_id_in
  port [:fpu_in_dp, :fp_rnd_mode_in] => :fpu_in_dp_fp_rnd_mode_in
  port [:fpu_in_dp, :fp_fcc_in] => :fpu_in_dp_fp_fcc_in
  port [:fpu_in_dp, :fp_op_in] => :fpu_in_dp_fp_op_in
  port [:fpu_in_dp, :fp_src1_in] => :fpu_in_dp_fp_src1_in
  port [:fpu_in_dp, :fp_src2_in] => :fpu_in_dp_fp_src2_in
  port :se => [:fpu_in_dp, :se]
  port :scan_out_fpu_in_ctl => [:fpu_in_dp, :si]
  port [:fpu_in_dp, :so] => :so

  behavior do
    fpu_in_ctl_pcx_fpio_data_px2 <= pcx_fpio_data_px2[123..118]
    fpu_in_ctl_fp_op_in <= fp_op_in[3..2]
    inq_wraddr <= fpu_in_ctl_inq_wraddr
    inq_rdaddr <= fpu_in_ctl_inq_rdaddr
    fpu_in_dp_fpio_data_px2_116_112 <= pcx_fpio_data_px2[116..112]
    fpu_in_dp_fpio_data_px2_79_72 <= pcx_fpio_data_px2[79..72]
    fpu_in_dp_fpio_data_px2_67_0 <= pcx_fpio_data_px2[67..0]
    inq_id <= fpu_in_dp_inq_id
    inq_rnd_mode <= fpu_in_dp_inq_rnd_mode
    inq_fcc <= fpu_in_dp_inq_fcc
    inq_op <= fpu_in_dp_inq_op
    inq_in1 <= fpu_in_dp_inq_in1
    inq_in2 <= fpu_in_dp_inq_in2
    fp_id_in <= fpu_in_dp_fp_id_in
    fp_rnd_mode_in <= fpu_in_dp_fp_rnd_mode_in
    fp_fcc_in <= fpu_in_dp_fp_fcc_in
    fp_op_in <= fpu_in_dp_fp_op_in
    fp_src1_in <= fpu_in_dp_fp_src1_in
    fp_src2_in <= fpu_in_dp_fp_src2_in
  end
end
