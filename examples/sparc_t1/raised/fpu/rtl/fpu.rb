# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu.v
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

# design/sys/iop/fpu/rtl/fpu.v:28 (fixed configuration)
class Fpu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu"
  end

  input :phase_10ps
  input :pcx_fpio_data_rdy_px2
  input :pcx_fpio_data_px2, width: 124
  input :arst_l
  input :grst_l
  input :gclk
  input :cluster_cken
  output :fp_cpx_req_cq, width: 8
  output :fp_cpx_data_ca, width: 145
  input :ctu_tst_pre_grst_l
  input :global_shift_enable
  input :ctu_tst_scan_disable
  input :ctu_tst_scanmode
  input :ctu_tst_macrotest
  input :ctu_tst_short_chain
  input :si
  output :so

  wire :inq_add
  wire :inq_mul
  wire :inq_div
  wire :inq_id, width: 5
  wire :inq_rnd_mode, width: 2
  wire :inq_fcc, width: 2
  wire :inq_op, width: 8
  wire :inq_in1_exp_neq_ffs
  wire :inq_in1_exp_eq_0
  wire :inq_in1_53_0_neq_0
  wire :inq_in1_50_0_neq_0
  wire :inq_in1_53_32_neq_0
  wire :inq_in1, width: 64
  wire :inq_in2_exp_neq_ffs
  wire :inq_in2_exp_eq_0
  wire :inq_in2_53_0_neq_0
  wire :inq_in2_50_0_neq_0
  wire :inq_in2_53_32_neq_0
  wire :inq_in2, width: 64
  wire :fadd_clken_l
  wire :fmul_clken_l
  wire :fdiv_clken_l
  wire :fp_id_in, width: 5
  wire :fp_rnd_mode_in, width: 2
  wire :fp_fcc_in, width: 2
  wire :fp_op_in, width: 8
  wire :fp_src1_in, width: 69
  wire :fp_src2_in, width: 69
  wire :inq_rdaddr, width: 4
  wire :inq_wraddr, width: 4
  wire :inq_read_en
  wire :inq_we
  wire :inq_dout, width: 155
  wire :inq_dout_unused, width: 5
  wire :a1stg_step
  wire :a6stg_fadd_in
  wire :add_id_out_in, width: 10
  wire :a6stg_fcmpop
  wire :add_exc_out, width: 5
  wire :a6stg_dbl_dst
  wire :a6stg_sng_dst
  wire :a6stg_long_dst
  wire :a6stg_int_dst
  wire :add_sign_out
  wire :add_exp_out, width: 11
  wire :add_frac_out, width: 64
  wire :add_cc_out, width: 2
  wire :add_fcc_out, width: 2
  wire :add_pipe_active
  wire :m1stg_step
  wire :m6stg_fmul_in
  wire :m6stg_id_in, width: 10
  wire :mul_exc_out, width: 5
  wire :m6stg_fmul_dbl_dst
  wire :m6stg_fmuls
  wire :mul_sign_out
  wire :mul_exp_out, width: 11
  wire :mul_frac_out, width: 52
  wire :mul_pipe_active
  wire :d1stg_step
  wire :d8stg_fdiv_in
  wire :div_id_out_in, width: 10
  wire :div_exc_out, width: 5
  wire :d8stg_fdivd
  wire :d8stg_fdivs
  wire :div_sign_out
  wire :div_exp_out, width: 11
  wire :div_frac_out, width: 52
  wire :div_pipe_active
  wire :fp_cpx_req_cq_unbuf, width: 8
  wire :add_dest_rdy
  wire :mul_dest_rdy
  wire :div_dest_rdy
  wire :fp_cpx_data_ca_unbuf, width: 145
  wire :rclk
  wire :sehold
  wire :fpu_grst_l
  wire :inq_in1_add_buf1, width: 64
  wire :inq_in1_mul_buf1, width: 64
  wire :inq_in1_div_buf1, width: 64
  wire :inq_in2_add_buf1, width: 64
  wire :inq_in2_mul_buf1, width: 64
  wire :inq_in2_div_buf1, width: 64
  wire :inq_id_add_buf1, width: 5
  wire :inq_id_mul_buf1, width: 5
  wire :inq_id_div_buf1, width: 5
  wire :inq_op_add_buf1, width: 8
  wire :inq_op_mul_buf1, width: 8
  wire :inq_op_div_buf1, width: 8
  wire :inq_rnd_mode_add_buf1, width: 2
  wire :inq_rnd_mode_mul_buf1, width: 2
  wire :inq_rnd_mode_div_buf1, width: 2
  wire :inq_in1_50_0_neq_0_add_buf1
  wire :inq_in1_50_0_neq_0_mul_buf1
  wire :inq_in1_50_0_neq_0_div_buf1
  wire :inq_in1_53_0_neq_0_add_buf1
  wire :inq_in1_53_0_neq_0_mul_buf1
  wire :inq_in1_53_0_neq_0_div_buf1
  wire :inq_in1_53_32_neq_0_add_buf1
  wire :inq_in1_53_32_neq_0_mul_buf1
  wire :inq_in1_53_32_neq_0_div_buf1
  wire :inq_in1_exp_eq_0_add_buf1
  wire :inq_in1_exp_eq_0_mul_buf1
  wire :inq_in1_exp_eq_0_div_buf1
  wire :inq_in1_exp_neq_ffs_add_buf1
  wire :inq_in1_exp_neq_ffs_mul_buf1
  wire :inq_in1_exp_neq_ffs_div_buf1
  wire :inq_in2_50_0_neq_0_add_buf1
  wire :inq_in2_50_0_neq_0_mul_buf1
  wire :inq_in2_50_0_neq_0_div_buf1
  wire :inq_in2_53_0_neq_0_add_buf1
  wire :inq_in2_53_0_neq_0_mul_buf1
  wire :inq_in2_53_0_neq_0_div_buf1
  wire :inq_in2_53_32_neq_0_add_buf1
  wire :inq_in2_53_32_neq_0_mul_buf1
  wire :inq_in2_53_32_neq_0_div_buf1
  wire :inq_in2_exp_eq_0_add_buf1
  wire :inq_in2_exp_eq_0_mul_buf1
  wire :inq_in2_exp_eq_0_div_buf1
  wire :inq_in2_exp_neq_ffs_add_buf1
  wire :inq_in2_exp_neq_ffs_mul_buf1
  wire :inq_in2_exp_neq_ffs_div_buf1
  wire :pcx_fpio_data_px2_buf1, width: 124
  wire :inq_sram_din_buf1, width: 156
  wire :pcx_fpio_data_rdy_px2_buf1
  wire :arst_l_in_buf3
  wire :fpu_grst_l_in_buf2
  wire :se_in_buf3
  wire :manual_scan_0
  wire :scan_manual_1
  wire :se
  wire :si_buf1
  wire :scan_inq_sram_w
  wire :rst_tri_en
  wire :arst_l_add_buf4
  wire :fpu_grst_l_add_buf3
  wire :se_add_exp_buf2
  wire :se_add_frac_buf2
  wire :scan_manual_2
  wire :fmul_clken_l_buf1
  wire :arst_l_mul_buf2
  wire :fpu_grst_l_mul_buf1
  wire :se_mul_buf4
  wire :se_mul64_buf2
  wire :scan_manual_3
  wire :fdiv_clken_l_div_frac_buf1
  wire :fdiv_clken_l_div_exp_buf1
  wire :arst_l_div_buf2
  wire :se_div_buf5
  wire :scan_manual_4
  wire :arst_l_out_buf3
  wire :se_out_buf2
  wire :scan_manual_5
  wire :ctu_tst_pre_grst_l_buf1
  wire :global_shift_enable_buf1
  wire :ctu_tst_scan_disable_buf1
  wire :ctu_tst_scanmode_buf1
  wire :ctu_tst_macrotest_buf1
  wire :ctu_tst_short_chain_buf1
  wire :scan_manual_6_buf1
  wire :so_unbuf
  wire :cluster_cken_buf1
  wire :arst_l_cluster_header_buf2
  wire :grst_l_buf1
  wire :se_cluster_header_buf2
  wire :scan_manual_6
  wire :fpu_in_inq_id, width: 5
  wire :fpu_in_inq_rnd_mode, width: 2
  wire :fpu_in_inq_fcc, width: 2
  wire :fpu_in_inq_op, width: 8
  wire :fpu_in_inq_in1, width: 64
  wire :fpu_in_inq_in2, width: 64
  wire :fpu_in_fp_id_in, width: 5
  wire :fpu_in_fp_rnd_mode_in, width: 2
  wire :fpu_in_fp_fcc_in, width: 2
  wire :fpu_in_fp_op_in, width: 8
  wire :fpu_in_fp_src1_in, width: 69
  wire :fpu_in_fp_src2_in, width: 69
  wire :fpu_in_inq_rdaddr, width: 4
  wire :fpu_in_inq_wraddr, width: 4
  wire :i_fpu_inq_sram_dout, width: 160
  wire :i_fpu_inq_sram_din, width: 160
  wire :i_fpu_inq_sram_word_wen, width: 4
  wire :i_fpu_inq_sram_byte_wen, width: 20
  wire :fpu_add_add_id_out_in, width: 10
  wire :fpu_add_add_exc_out, width: 5
  wire :fpu_add_add_exp_out, width: 11
  wire :fpu_add_add_frac_out, width: 64
  wire :fpu_add_add_cc_out, width: 2
  wire :fpu_add_add_fcc_out, width: 2
  wire :fpu_mul_m6stg_id_in, width: 10
  wire :fpu_mul_mul_exc_out, width: 5
  wire :fpu_mul_mul_exp_out, width: 11
  wire :fpu_mul_mul_frac_out, width: 52
  wire :fpu_div_div_id_out_in, width: 10
  wire :fpu_div_div_exc_out, width: 5
  wire :fpu_div_div_exp_outa, width: 11
  wire :fpu_div_div_frac_outa, width: 52
  wire :fpu_out_fp_cpx_req_cq, width: 8
  wire :fpu_out_fp_cpx_data_ca, width: 145
  wire :test_stub_long_chain_so_1
  wire :test_stub_short_chain_so_1
  wire :test_stub_long_chain_so_2
  wire :test_stub_short_chain_so_2
  wire :cluster_header_adbginit_l
  wire :cluster_header_gdbginit_l
  wire :fpu_rptr_groups_inq_sram_din_unbuf, width: 156
  wire :fpu_rptr_groups_inq_in1_add_buf1, width: 64
  wire :fpu_rptr_groups_inq_in1_mul_buf1, width: 64
  wire :fpu_rptr_groups_inq_in1_div_buf1, width: 64
  wire :fpu_rptr_groups_inq_in2_add_buf1, width: 64
  wire :fpu_rptr_groups_inq_in2_mul_buf1, width: 64
  wire :fpu_rptr_groups_inq_in2_div_buf1, width: 64
  wire :fpu_rptr_groups_inq_id_add_buf1, width: 5
  wire :fpu_rptr_groups_inq_id_mul_buf1, width: 5
  wire :fpu_rptr_groups_inq_id_div_buf1, width: 5
  wire :fpu_rptr_groups_inq_op_add_buf1, width: 8
  wire :fpu_rptr_groups_inq_op_div_buf1, width: 8
  wire :fpu_rptr_groups_inq_op_mul_buf1, width: 8
  wire :fpu_rptr_groups_inq_rnd_mode_add_buf1, width: 2
  wire :fpu_rptr_groups_inq_rnd_mode_div_buf1, width: 2
  wire :fpu_rptr_groups_inq_rnd_mode_mul_buf1, width: 2
  wire :fpu_rptr_groups_pcx_fpio_data_px2_buf1, width: 124
  wire :fpu_rptr_groups_fp_cpx_req_cq_buf1, width: 8
  wire :fpu_rptr_groups_fp_cpx_data_ca_buf1, width: 145
  wire :fpu_rptr_groups_inq_sram_din_buf1, width: 156

  instance :fpu_in, FpuIn
  port :pcx_fpio_data_rdy_px2_buf1 => [:fpu_in, :pcx_fpio_data_rdy_px2]
  port :pcx_fpio_data_px2_buf1 => [:fpu_in, :pcx_fpio_data_px2]
  port :a1stg_step => [:fpu_in, :a1stg_step]
  port :m1stg_step => [:fpu_in, :m1stg_step]
  port :d1stg_step => [:fpu_in, :d1stg_step]
  port :add_pipe_active => [:fpu_in, :add_pipe_active]
  port :mul_pipe_active => [:fpu_in, :mul_pipe_active]
  port :div_pipe_active => [:fpu_in, :div_pipe_active]
  port :inq_dout => [:fpu_in, :inq_dout]
  port :sehold => [:fpu_in, :sehold]
  port :arst_l_in_buf3 => [:fpu_in, :arst_l]
  port :fpu_grst_l_in_buf2 => [:fpu_in, :grst_l]
  port :rclk => [:fpu_in, :rclk]
  port [:fpu_in, :fadd_clken_l] => :fadd_clken_l
  port [:fpu_in, :fmul_clken_l] => :fmul_clken_l
  port [:fpu_in, :fdiv_clken_l] => :fdiv_clken_l
  port [:fpu_in, :inq_add] => :inq_add
  port [:fpu_in, :inq_mul] => :inq_mul
  port [:fpu_in, :inq_div] => :inq_div
  port [:fpu_in, :inq_id] => :fpu_in_inq_id
  port [:fpu_in, :inq_rnd_mode] => :fpu_in_inq_rnd_mode
  port [:fpu_in, :inq_fcc] => :fpu_in_inq_fcc
  port [:fpu_in, :inq_op] => :fpu_in_inq_op
  port [:fpu_in, :inq_in1_exp_neq_ffs] => :inq_in1_exp_neq_ffs
  port [:fpu_in, :inq_in1_exp_eq_0] => :inq_in1_exp_eq_0
  port [:fpu_in, :inq_in1_53_0_neq_0] => :inq_in1_53_0_neq_0
  port [:fpu_in, :inq_in1_50_0_neq_0] => :inq_in1_50_0_neq_0
  port [:fpu_in, :inq_in1_53_32_neq_0] => :inq_in1_53_32_neq_0
  port [:fpu_in, :inq_in1] => :fpu_in_inq_in1
  port [:fpu_in, :inq_in2_exp_neq_ffs] => :inq_in2_exp_neq_ffs
  port [:fpu_in, :inq_in2_exp_eq_0] => :inq_in2_exp_eq_0
  port [:fpu_in, :inq_in2_53_0_neq_0] => :inq_in2_53_0_neq_0
  port [:fpu_in, :inq_in2_50_0_neq_0] => :inq_in2_50_0_neq_0
  port [:fpu_in, :inq_in2_53_32_neq_0] => :inq_in2_53_32_neq_0
  port [:fpu_in, :inq_in2] => :fpu_in_inq_in2
  port [:fpu_in, :fp_id_in] => :fpu_in_fp_id_in
  port [:fpu_in, :fp_rnd_mode_in] => :fpu_in_fp_rnd_mode_in
  port [:fpu_in, :fp_fcc_in] => :fpu_in_fp_fcc_in
  port [:fpu_in, :fp_op_in] => :fpu_in_fp_op_in
  port [:fpu_in, :fp_src1_in] => :fpu_in_fp_src1_in
  port [:fpu_in, :fp_src2_in] => :fpu_in_fp_src2_in
  port [:fpu_in, :inq_rdaddr] => :fpu_in_inq_rdaddr
  port [:fpu_in, :inq_wraddr] => :fpu_in_inq_wraddr
  port [:fpu_in, :inq_read_en] => :inq_read_en
  port [:fpu_in, :inq_we] => :inq_we
  port :se_in_buf3 => [:fpu_in, :se]
  port :manual_scan_0 => [:fpu_in, :si]
  port [:fpu_in, :so] => :scan_manual_1

  instance :i_fpu_inq_sram, BwRRf16x160
  port [:i_fpu_inq_sram, :dout] => :i_fpu_inq_sram_dout
  port [:i_fpu_inq_sram, :so_w] => :manual_scan_0
  port [:i_fpu_inq_sram, :so_r] => :scan_inq_sram_w
  port :i_fpu_inq_sram_din => [:i_fpu_inq_sram, :din]
  port :inq_rdaddr => [:i_fpu_inq_sram, :rd_adr]
  port :inq_wraddr => [:i_fpu_inq_sram, :wr_adr]
  port :inq_read_en => [:i_fpu_inq_sram, :read_en]
  port :inq_we => [:i_fpu_inq_sram, :wr_en]
  port :rst_tri_en => [:i_fpu_inq_sram, :rst_tri_en]
  port :i_fpu_inq_sram_word_wen => [:i_fpu_inq_sram, :word_wen]
  port :i_fpu_inq_sram_byte_wen => [:i_fpu_inq_sram, :byte_wen]
  port :rclk => [:i_fpu_inq_sram, :rd_clk]
  port :rclk => [:i_fpu_inq_sram, :wr_clk]
  port :se => [:i_fpu_inq_sram, :se]
  port :si_buf1 => [:i_fpu_inq_sram, :si_r]
  port :scan_inq_sram_w => [:i_fpu_inq_sram, :si_w]
  port :arst_l_in_buf3 => [:i_fpu_inq_sram, :reset_l]
  port :sehold => [:i_fpu_inq_sram, :sehold]

  instance :fpu_add, FpuAdd
  port :inq_op_add_buf1 => [:fpu_add, :inq_op]
  port :inq_rnd_mode_add_buf1 => [:fpu_add, :inq_rnd_mode]
  port :inq_id_add_buf1 => [:fpu_add, :inq_id]
  port :inq_fcc => [:fpu_add, :inq_fcc]
  port :inq_in1_add_buf1 => [:fpu_add, :inq_in1]
  port :inq_in1_50_0_neq_0_add_buf1 => [:fpu_add, :inq_in1_50_0_neq_0]
  port :inq_in1_53_32_neq_0_add_buf1 => [:fpu_add, :inq_in1_53_32_neq_0]
  port :inq_in1_exp_eq_0_add_buf1 => [:fpu_add, :inq_in1_exp_eq_0]
  port :inq_in1_exp_neq_ffs_add_buf1 => [:fpu_add, :inq_in1_exp_neq_ffs]
  port :inq_in2_add_buf1 => [:fpu_add, :inq_in2]
  port :inq_in2_50_0_neq_0_add_buf1 => [:fpu_add, :inq_in2_50_0_neq_0]
  port :inq_in2_53_32_neq_0_add_buf1 => [:fpu_add, :inq_in2_53_32_neq_0]
  port :inq_in2_exp_eq_0_add_buf1 => [:fpu_add, :inq_in2_exp_eq_0]
  port :inq_in2_exp_neq_ffs_add_buf1 => [:fpu_add, :inq_in2_exp_neq_ffs]
  port :inq_add => [:fpu_add, :inq_add]
  port :add_dest_rdy => [:fpu_add, :add_dest_rdy]
  port :fadd_clken_l => [:fpu_add, :fadd_clken_l]
  port :arst_l_add_buf4 => [:fpu_add, :arst_l]
  port :fpu_grst_l_add_buf3 => [:fpu_add, :grst_l]
  port :rclk => [:fpu_add, :rclk]
  port [:fpu_add, :add_pipe_active] => :add_pipe_active
  port [:fpu_add, :a1stg_step] => :a1stg_step
  port [:fpu_add, :a6stg_fadd_in] => :a6stg_fadd_in
  port [:fpu_add, :add_id_out_in] => :fpu_add_add_id_out_in
  port [:fpu_add, :a6stg_fcmpop] => :a6stg_fcmpop
  port [:fpu_add, :add_exc_out] => :fpu_add_add_exc_out
  port [:fpu_add, :a6stg_dbl_dst] => :a6stg_dbl_dst
  port [:fpu_add, :a6stg_sng_dst] => :a6stg_sng_dst
  port [:fpu_add, :a6stg_long_dst] => :a6stg_long_dst
  port [:fpu_add, :a6stg_int_dst] => :a6stg_int_dst
  port [:fpu_add, :add_sign_out] => :add_sign_out
  port [:fpu_add, :add_exp_out] => :fpu_add_add_exp_out
  port [:fpu_add, :add_frac_out] => :fpu_add_add_frac_out
  port [:fpu_add, :add_cc_out] => :fpu_add_add_cc_out
  port [:fpu_add, :add_fcc_out] => :fpu_add_add_fcc_out
  port :se_add_exp_buf2 => [:fpu_add, :se_add_exp]
  port :se_add_frac_buf2 => [:fpu_add, :se_add_frac]
  port :scan_manual_1 => [:fpu_add, :si]
  port [:fpu_add, :so] => :scan_manual_2

  instance :fpu_mul, FpuMul
  port :inq_op_mul_buf1 => [:fpu_mul, :inq_op]
  port :inq_rnd_mode_mul_buf1 => [:fpu_mul, :inq_rnd_mode]
  port :inq_id_mul_buf1 => [:fpu_mul, :inq_id]
  port :inq_in1_mul_buf1 => [:fpu_mul, :inq_in1]
  port :inq_in1_53_0_neq_0 => [:fpu_mul, :inq_in1_53_0_neq_0]
  port :inq_in1_50_0_neq_0_mul_buf1 => [:fpu_mul, :inq_in1_50_0_neq_0]
  port :inq_in1_53_32_neq_0_mul_buf1 => [:fpu_mul, :inq_in1_53_32_neq_0]
  port :inq_in1_exp_eq_0_mul_buf1 => [:fpu_mul, :inq_in1_exp_eq_0]
  port :inq_in1_exp_neq_ffs_mul_buf1 => [:fpu_mul, :inq_in1_exp_neq_ffs]
  port :inq_in2_mul_buf1 => [:fpu_mul, :inq_in2]
  port :inq_in2_53_0_neq_0 => [:fpu_mul, :inq_in2_53_0_neq_0]
  port :inq_in2_50_0_neq_0_mul_buf1 => [:fpu_mul, :inq_in2_50_0_neq_0]
  port :inq_in2_53_32_neq_0_mul_buf1 => [:fpu_mul, :inq_in2_53_32_neq_0]
  port :inq_in2_exp_eq_0_mul_buf1 => [:fpu_mul, :inq_in2_exp_eq_0]
  port :inq_in2_exp_neq_ffs_mul_buf1 => [:fpu_mul, :inq_in2_exp_neq_ffs]
  port :inq_mul => [:fpu_mul, :inq_mul]
  port :mul_dest_rdy => [:fpu_mul, :mul_dest_rdy]
  port :mul_dest_rdy => [:fpu_mul, :mul_dest_rdya]
  port :fmul_clken_l => [:fpu_mul, :fmul_clken_l]
  port :fmul_clken_l_buf1 => [:fpu_mul, :fmul_clken_l_buf1]
  port :arst_l_mul_buf2 => [:fpu_mul, :arst_l]
  port :fpu_grst_l_mul_buf1 => [:fpu_mul, :grst_l]
  port :rclk => [:fpu_mul, :rclk]
  port [:fpu_mul, :mul_pipe_active] => :mul_pipe_active
  port [:fpu_mul, :m1stg_step] => :m1stg_step
  port [:fpu_mul, :m6stg_fmul_in] => :m6stg_fmul_in
  port [:fpu_mul, :m6stg_id_in] => :fpu_mul_m6stg_id_in
  port [:fpu_mul, :mul_exc_out] => :fpu_mul_mul_exc_out
  port [:fpu_mul, :m6stg_fmul_dbl_dst] => :m6stg_fmul_dbl_dst
  port [:fpu_mul, :m6stg_fmuls] => :m6stg_fmuls
  port [:fpu_mul, :mul_sign_out] => :mul_sign_out
  port [:fpu_mul, :mul_exp_out] => :fpu_mul_mul_exp_out
  port [:fpu_mul, :mul_frac_out] => :fpu_mul_mul_frac_out
  port :se_mul_buf4 => [:fpu_mul, :se_mul]
  port :se_mul64_buf2 => [:fpu_mul, :se_mul64]
  port :scan_manual_2 => [:fpu_mul, :si]
  port [:fpu_mul, :so] => :scan_manual_3

  instance :fpu_div, FpuDiv
  port :inq_op_div_buf1 => [:fpu_div, :inq_op]
  port :inq_rnd_mode_div_buf1 => [:fpu_div, :inq_rnd_mode]
  port :inq_id_div_buf1 => [:fpu_div, :inq_id]
  port :inq_in1_div_buf1 => [:fpu_div, :inq_in1]
  port :inq_in1_53_0_neq_0_div_buf1 => [:fpu_div, :inq_in1_53_0_neq_0]
  port :inq_in1_50_0_neq_0_div_buf1 => [:fpu_div, :inq_in1_50_0_neq_0]
  port :inq_in1_53_32_neq_0_div_buf1 => [:fpu_div, :inq_in1_53_32_neq_0]
  port :inq_in1_exp_eq_0_div_buf1 => [:fpu_div, :inq_in1_exp_eq_0]
  port :inq_in1_exp_neq_ffs_div_buf1 => [:fpu_div, :inq_in1_exp_neq_ffs]
  port :inq_in2_div_buf1 => [:fpu_div, :inq_in2]
  port :inq_in2_53_0_neq_0_div_buf1 => [:fpu_div, :inq_in2_53_0_neq_0]
  port :inq_in2_50_0_neq_0_div_buf1 => [:fpu_div, :inq_in2_50_0_neq_0]
  port :inq_in2_53_32_neq_0_div_buf1 => [:fpu_div, :inq_in2_53_32_neq_0]
  port :inq_in2_exp_eq_0_div_buf1 => [:fpu_div, :inq_in2_exp_eq_0]
  port :inq_in2_exp_neq_ffs_div_buf1 => [:fpu_div, :inq_in2_exp_neq_ffs]
  port :inq_div => [:fpu_div, :inq_div]
  port :div_dest_rdy => [:fpu_div, :div_dest_rdy]
  port :fdiv_clken_l_div_frac_buf1 => [:fpu_div, :fdiv_clken_l]
  port :fdiv_clken_l_div_exp_buf1 => [:fpu_div, :fdiv_clken_l_div_exp_buf1]
  port :arst_l_div_buf2 => [:fpu_div, :arst_l]
  port :fpu_grst_l => [:fpu_div, :grst_l]
  port :rclk => [:fpu_div, :rclk]
  port [:fpu_div, :div_pipe_active] => :div_pipe_active
  port [:fpu_div, :d1stg_step] => :d1stg_step
  port [:fpu_div, :d8stg_fdiv_in] => :d8stg_fdiv_in
  port [:fpu_div, :div_id_out_in] => :fpu_div_div_id_out_in
  port [:fpu_div, :div_exc_out] => :fpu_div_div_exc_out
  port [:fpu_div, :d8stg_fdivd] => :d8stg_fdivd
  port [:fpu_div, :d8stg_fdivs] => :d8stg_fdivs
  port [:fpu_div, :div_sign_out] => :div_sign_out
  port [:fpu_div, :div_exp_outa] => :fpu_div_div_exp_outa
  port [:fpu_div, :div_frac_outa] => :fpu_div_div_frac_outa
  port :se_div_buf5 => [:fpu_div, :se]
  port :scan_manual_3 => [:fpu_div, :si]
  port [:fpu_div, :so] => :scan_manual_4

  instance :fpu_out, FpuOut
  port :d8stg_fdiv_in => [:fpu_out, :d8stg_fdiv_in]
  port :m6stg_fmul_in => [:fpu_out, :m6stg_fmul_in]
  port :a6stg_fadd_in => [:fpu_out, :a6stg_fadd_in]
  port :div_id_out_in => [:fpu_out, :div_id_out_in]
  port :m6stg_id_in => [:fpu_out, :m6stg_id_in]
  port :add_id_out_in => [:fpu_out, :add_id_out_in]
  port :div_exc_out => [:fpu_out, :div_exc_out]
  port :d8stg_fdivd => [:fpu_out, :d8stg_fdivd]
  port :d8stg_fdivs => [:fpu_out, :d8stg_fdivs]
  port :div_sign_out => [:fpu_out, :div_sign_out]
  port :div_exp_out => [:fpu_out, :div_exp_out]
  port :div_frac_out => [:fpu_out, :div_frac_out]
  port :mul_exc_out => [:fpu_out, :mul_exc_out]
  port :m6stg_fmul_dbl_dst => [:fpu_out, :m6stg_fmul_dbl_dst]
  port :m6stg_fmuls => [:fpu_out, :m6stg_fmuls]
  port :mul_sign_out => [:fpu_out, :mul_sign_out]
  port :mul_exp_out => [:fpu_out, :mul_exp_out]
  port :mul_frac_out => [:fpu_out, :mul_frac_out]
  port :add_exc_out => [:fpu_out, :add_exc_out]
  port :a6stg_fcmpop => [:fpu_out, :a6stg_fcmpop]
  port :add_cc_out => [:fpu_out, :add_cc_out]
  port :add_fcc_out => [:fpu_out, :add_fcc_out]
  port :a6stg_dbl_dst => [:fpu_out, :a6stg_dbl_dst]
  port :a6stg_sng_dst => [:fpu_out, :a6stg_sng_dst]
  port :a6stg_long_dst => [:fpu_out, :a6stg_long_dst]
  port :a6stg_int_dst => [:fpu_out, :a6stg_int_dst]
  port :add_sign_out => [:fpu_out, :add_sign_out]
  port :add_exp_out => [:fpu_out, :add_exp_out]
  port :add_frac_out => [:fpu_out, :add_frac_out]
  port :arst_l_out_buf3 => [:fpu_out, :arst_l]
  port :fpu_grst_l_add_buf3 => [:fpu_out, :grst_l]
  port :rclk => [:fpu_out, :rclk]
  port [:fpu_out, :fp_cpx_req_cq] => :fpu_out_fp_cpx_req_cq
  port [:fpu_out, :add_dest_rdy] => :add_dest_rdy
  port [:fpu_out, :mul_dest_rdy] => :mul_dest_rdy
  port [:fpu_out, :div_dest_rdy] => :div_dest_rdy
  port [:fpu_out, :fp_cpx_data_ca] => :fpu_out_fp_cpx_data_ca
  port :se_out_buf2 => [:fpu_out, :se]
  port :scan_manual_4 => [:fpu_out, :si]
  port [:fpu_out, :so] => :scan_manual_5

  instance :test_stub, TestStubScan
  port [:test_stub, :mem_write_disable] => :rst_tri_en
  port [:test_stub, :sehold] => :sehold
  port [:test_stub, :se] => :se
  port [:test_stub, :so_0] => :so_unbuf
  port :ctu_tst_pre_grst_l_buf1 => [:test_stub, :ctu_tst_pre_grst_l]
  port :arst_l_add_buf4 => [:test_stub, :arst_l]
  port :global_shift_enable_buf1 => [:test_stub, :global_shift_enable]
  port :ctu_tst_scan_disable_buf1 => [:test_stub, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode_buf1 => [:test_stub, :ctu_tst_scanmode]
  port :ctu_tst_macrotest_buf1 => [:test_stub, :ctu_tst_macrotest]
  port :ctu_tst_short_chain_buf1 => [:test_stub, :ctu_tst_short_chain]
  port :scan_manual_6_buf1 => [:test_stub, :long_chain_so_0]
  port :manual_scan_0 => [:test_stub, :short_chain_so_0]
  port :test_stub_long_chain_so_1 => [:test_stub, :long_chain_so_1]
  port :test_stub_short_chain_so_1 => [:test_stub, :short_chain_so_1]
  port :test_stub_long_chain_so_2 => [:test_stub, :long_chain_so_2]
  port :test_stub_short_chain_so_2 => [:test_stub, :short_chain_so_2]

  instance :cluster_header, BwClkClFpuCmp
  port :phase_10ps => [:cluster_header, :phase_10ps]
  port [:cluster_header, :so] => :scan_manual_6
  port [:cluster_header, :cluster_grst_l] => :fpu_grst_l
  port [:cluster_header, :rclk] => :rclk
  port :scan_manual_5 => [:cluster_header, :si]
  port :se_cluster_header_buf2 => [:cluster_header, :se]
  port :cluster_header_adbginit_l => [:cluster_header, :adbginit_l]
  port :cluster_header_gdbginit_l => [:cluster_header, :gdbginit_l]
  port :arst_l_cluster_header_buf2 => [:cluster_header, :arst_l]
  port :grst_l_buf1 => [:cluster_header, :grst_l]
  port :cluster_cken_buf1 => [:cluster_header, :cluster_cken]
  port :gclk => [:cluster_header, :gclk]

  instance :fpu_rptr_groups, FpuRptrGroups
  port :inq_in1 => [:fpu_rptr_groups, :inq_in1]
  port :inq_in2 => [:fpu_rptr_groups, :inq_in2]
  port :inq_id => [:fpu_rptr_groups, :inq_id]
  port :inq_op => [:fpu_rptr_groups, :inq_op]
  port :inq_rnd_mode => [:fpu_rptr_groups, :inq_rnd_mode]
  port :inq_in1_50_0_neq_0 => [:fpu_rptr_groups, :inq_in1_50_0_neq_0]
  port :inq_in1_53_0_neq_0 => [:fpu_rptr_groups, :inq_in1_53_0_neq_0]
  port :inq_in1_53_32_neq_0 => [:fpu_rptr_groups, :inq_in1_53_32_neq_0]
  port :inq_in1_exp_eq_0 => [:fpu_rptr_groups, :inq_in1_exp_eq_0]
  port :inq_in1_exp_neq_ffs => [:fpu_rptr_groups, :inq_in1_exp_neq_ffs]
  port :inq_in2_50_0_neq_0 => [:fpu_rptr_groups, :inq_in2_50_0_neq_0]
  port :inq_in2_53_0_neq_0 => [:fpu_rptr_groups, :inq_in2_53_0_neq_0]
  port :inq_in2_53_32_neq_0 => [:fpu_rptr_groups, :inq_in2_53_32_neq_0]
  port :inq_in2_exp_eq_0 => [:fpu_rptr_groups, :inq_in2_exp_eq_0]
  port :inq_in2_exp_neq_ffs => [:fpu_rptr_groups, :inq_in2_exp_neq_ffs]
  port :ctu_tst_macrotest => [:fpu_rptr_groups, :ctu_tst_macrotest]
  port :ctu_tst_pre_grst_l => [:fpu_rptr_groups, :ctu_tst_pre_grst_l]
  port :ctu_tst_scan_disable => [:fpu_rptr_groups, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:fpu_rptr_groups, :ctu_tst_scanmode]
  port :ctu_tst_short_chain => [:fpu_rptr_groups, :ctu_tst_short_chain]
  port :global_shift_enable => [:fpu_rptr_groups, :global_shift_enable]
  port :grst_l => [:fpu_rptr_groups, :grst_l]
  port :cluster_cken => [:fpu_rptr_groups, :cluster_cken]
  port :se => [:fpu_rptr_groups, :se]
  port :arst_l => [:fpu_rptr_groups, :arst_l]
  port :fpu_grst_l => [:fpu_rptr_groups, :fpu_grst_l]
  port :fmul_clken_l => [:fpu_rptr_groups, :fmul_clken_l]
  port :fdiv_clken_l => [:fpu_rptr_groups, :fdiv_clken_l]
  port :scan_manual_6 => [:fpu_rptr_groups, :scan_manual_6]
  port :si => [:fpu_rptr_groups, :si]
  port :so_unbuf => [:fpu_rptr_groups, :so_unbuf]
  port :pcx_fpio_data_px2 => [:fpu_rptr_groups, :pcx_fpio_data_px2]
  port :pcx_fpio_data_rdy_px2 => [:fpu_rptr_groups, :pcx_fpio_data_rdy_px2]
  port :fp_cpx_req_cq_unbuf => [:fpu_rptr_groups, :fp_cpx_req_cq]
  port :fp_cpx_data_ca_unbuf => [:fpu_rptr_groups, :fp_cpx_data_ca]
  port :fpu_rptr_groups_inq_sram_din_unbuf => [:fpu_rptr_groups, :inq_sram_din_unbuf]
  port [:fpu_rptr_groups, :inq_in1_add_buf1] => :fpu_rptr_groups_inq_in1_add_buf1
  port [:fpu_rptr_groups, :inq_in1_mul_buf1] => :fpu_rptr_groups_inq_in1_mul_buf1
  port [:fpu_rptr_groups, :inq_in1_div_buf1] => :fpu_rptr_groups_inq_in1_div_buf1
  port [:fpu_rptr_groups, :inq_in2_add_buf1] => :fpu_rptr_groups_inq_in2_add_buf1
  port [:fpu_rptr_groups, :inq_in2_mul_buf1] => :fpu_rptr_groups_inq_in2_mul_buf1
  port [:fpu_rptr_groups, :inq_in2_div_buf1] => :fpu_rptr_groups_inq_in2_div_buf1
  port [:fpu_rptr_groups, :inq_id_add_buf1] => :fpu_rptr_groups_inq_id_add_buf1
  port [:fpu_rptr_groups, :inq_id_mul_buf1] => :fpu_rptr_groups_inq_id_mul_buf1
  port [:fpu_rptr_groups, :inq_id_div_buf1] => :fpu_rptr_groups_inq_id_div_buf1
  port [:fpu_rptr_groups, :inq_op_add_buf1] => :fpu_rptr_groups_inq_op_add_buf1
  port [:fpu_rptr_groups, :inq_op_div_buf1] => :fpu_rptr_groups_inq_op_div_buf1
  port [:fpu_rptr_groups, :inq_op_mul_buf1] => :fpu_rptr_groups_inq_op_mul_buf1
  port [:fpu_rptr_groups, :inq_rnd_mode_add_buf1] => :fpu_rptr_groups_inq_rnd_mode_add_buf1
  port [:fpu_rptr_groups, :inq_rnd_mode_div_buf1] => :fpu_rptr_groups_inq_rnd_mode_div_buf1
  port [:fpu_rptr_groups, :inq_rnd_mode_mul_buf1] => :fpu_rptr_groups_inq_rnd_mode_mul_buf1
  port [:fpu_rptr_groups, :inq_in1_50_0_neq_0_add_buf1] => :inq_in1_50_0_neq_0_add_buf1
  port [:fpu_rptr_groups, :inq_in1_50_0_neq_0_mul_buf1] => :inq_in1_50_0_neq_0_mul_buf1
  port [:fpu_rptr_groups, :inq_in1_50_0_neq_0_div_buf1] => :inq_in1_50_0_neq_0_div_buf1
  port [:fpu_rptr_groups, :inq_in1_53_0_neq_0_add_buf1] => :inq_in1_53_0_neq_0_add_buf1
  port [:fpu_rptr_groups, :inq_in1_53_0_neq_0_mul_buf1] => :inq_in1_53_0_neq_0_mul_buf1
  port [:fpu_rptr_groups, :inq_in1_53_0_neq_0_div_buf1] => :inq_in1_53_0_neq_0_div_buf1
  port [:fpu_rptr_groups, :inq_in1_53_32_neq_0_add_buf1] => :inq_in1_53_32_neq_0_add_buf1
  port [:fpu_rptr_groups, :inq_in1_53_32_neq_0_mul_buf1] => :inq_in1_53_32_neq_0_mul_buf1
  port [:fpu_rptr_groups, :inq_in1_53_32_neq_0_div_buf1] => :inq_in1_53_32_neq_0_div_buf1
  port [:fpu_rptr_groups, :inq_in1_exp_eq_0_add_buf1] => :inq_in1_exp_eq_0_add_buf1
  port [:fpu_rptr_groups, :inq_in1_exp_eq_0_mul_buf1] => :inq_in1_exp_eq_0_mul_buf1
  port [:fpu_rptr_groups, :inq_in1_exp_eq_0_div_buf1] => :inq_in1_exp_eq_0_div_buf1
  port [:fpu_rptr_groups, :inq_in1_exp_neq_ffs_add_buf1] => :inq_in1_exp_neq_ffs_add_buf1
  port [:fpu_rptr_groups, :inq_in1_exp_neq_ffs_mul_buf1] => :inq_in1_exp_neq_ffs_mul_buf1
  port [:fpu_rptr_groups, :inq_in1_exp_neq_ffs_div_buf1] => :inq_in1_exp_neq_ffs_div_buf1
  port [:fpu_rptr_groups, :inq_in2_50_0_neq_0_add_buf1] => :inq_in2_50_0_neq_0_add_buf1
  port [:fpu_rptr_groups, :inq_in2_50_0_neq_0_mul_buf1] => :inq_in2_50_0_neq_0_mul_buf1
  port [:fpu_rptr_groups, :inq_in2_50_0_neq_0_div_buf1] => :inq_in2_50_0_neq_0_div_buf1
  port [:fpu_rptr_groups, :inq_in2_53_0_neq_0_add_buf1] => :inq_in2_53_0_neq_0_add_buf1
  port [:fpu_rptr_groups, :inq_in2_53_0_neq_0_mul_buf1] => :inq_in2_53_0_neq_0_mul_buf1
  port [:fpu_rptr_groups, :inq_in2_53_0_neq_0_div_buf1] => :inq_in2_53_0_neq_0_div_buf1
  port [:fpu_rptr_groups, :inq_in2_53_32_neq_0_add_buf1] => :inq_in2_53_32_neq_0_add_buf1
  port [:fpu_rptr_groups, :inq_in2_53_32_neq_0_mul_buf1] => :inq_in2_53_32_neq_0_mul_buf1
  port [:fpu_rptr_groups, :inq_in2_53_32_neq_0_div_buf1] => :inq_in2_53_32_neq_0_div_buf1
  port [:fpu_rptr_groups, :inq_in2_exp_eq_0_add_buf1] => :inq_in2_exp_eq_0_add_buf1
  port [:fpu_rptr_groups, :inq_in2_exp_eq_0_mul_buf1] => :inq_in2_exp_eq_0_mul_buf1
  port [:fpu_rptr_groups, :inq_in2_exp_eq_0_div_buf1] => :inq_in2_exp_eq_0_div_buf1
  port [:fpu_rptr_groups, :inq_in2_exp_neq_ffs_add_buf1] => :inq_in2_exp_neq_ffs_add_buf1
  port [:fpu_rptr_groups, :inq_in2_exp_neq_ffs_mul_buf1] => :inq_in2_exp_neq_ffs_mul_buf1
  port [:fpu_rptr_groups, :inq_in2_exp_neq_ffs_div_buf1] => :inq_in2_exp_neq_ffs_div_buf1
  port [:fpu_rptr_groups, :ctu_tst_macrotest_buf1] => :ctu_tst_macrotest_buf1
  port [:fpu_rptr_groups, :ctu_tst_pre_grst_l_buf1] => :ctu_tst_pre_grst_l_buf1
  port [:fpu_rptr_groups, :ctu_tst_scan_disable_buf1] => :ctu_tst_scan_disable_buf1
  port [:fpu_rptr_groups, :ctu_tst_scanmode_buf1] => :ctu_tst_scanmode_buf1
  port [:fpu_rptr_groups, :ctu_tst_short_chain_buf1] => :ctu_tst_short_chain_buf1
  port [:fpu_rptr_groups, :global_shift_enable_buf1] => :global_shift_enable_buf1
  port [:fpu_rptr_groups, :grst_l_buf1] => :grst_l_buf1
  port [:fpu_rptr_groups, :cluster_cken_buf1] => :cluster_cken_buf1
  port [:fpu_rptr_groups, :se_add_exp_buf2] => :se_add_exp_buf2
  port [:fpu_rptr_groups, :se_add_frac_buf2] => :se_add_frac_buf2
  port [:fpu_rptr_groups, :se_out_buf2] => :se_out_buf2
  port [:fpu_rptr_groups, :se_mul64_buf2] => :se_mul64_buf2
  port [:fpu_rptr_groups, :se_cluster_header_buf2] => :se_cluster_header_buf2
  port [:fpu_rptr_groups, :se_in_buf3] => :se_in_buf3
  port [:fpu_rptr_groups, :se_mul_buf4] => :se_mul_buf4
  port [:fpu_rptr_groups, :se_div_buf5] => :se_div_buf5
  port [:fpu_rptr_groups, :arst_l_div_buf2] => :arst_l_div_buf2
  port [:fpu_rptr_groups, :arst_l_mul_buf2] => :arst_l_mul_buf2
  port [:fpu_rptr_groups, :arst_l_cluster_header_buf2] => :arst_l_cluster_header_buf2
  port [:fpu_rptr_groups, :arst_l_in_buf3] => :arst_l_in_buf3
  port [:fpu_rptr_groups, :arst_l_out_buf3] => :arst_l_out_buf3
  port [:fpu_rptr_groups, :arst_l_add_buf4] => :arst_l_add_buf4
  port [:fpu_rptr_groups, :fpu_grst_l_mul_buf1] => :fpu_grst_l_mul_buf1
  port [:fpu_rptr_groups, :fpu_grst_l_in_buf2] => :fpu_grst_l_in_buf2
  port [:fpu_rptr_groups, :fpu_grst_l_add_buf3] => :fpu_grst_l_add_buf3
  port [:fpu_rptr_groups, :fmul_clken_l_buf1] => :fmul_clken_l_buf1
  port [:fpu_rptr_groups, :fdiv_clken_l_div_exp_buf1] => :fdiv_clken_l_div_exp_buf1
  port [:fpu_rptr_groups, :fdiv_clken_l_div_frac_buf1] => :fdiv_clken_l_div_frac_buf1
  port [:fpu_rptr_groups, :scan_manual_6_buf1] => :scan_manual_6_buf1
  port [:fpu_rptr_groups, :si_buf1] => :si_buf1
  port [:fpu_rptr_groups, :so] => :so
  port [:fpu_rptr_groups, :pcx_fpio_data_px2_buf1] => :fpu_rptr_groups_pcx_fpio_data_px2_buf1
  port [:fpu_rptr_groups, :pcx_fpio_data_rdy_px2_buf1] => :pcx_fpio_data_rdy_px2_buf1
  port [:fpu_rptr_groups, :fp_cpx_req_cq_buf1] => :fpu_rptr_groups_fp_cpx_req_cq_buf1
  port [:fpu_rptr_groups, :fp_cpx_data_ca_buf1] => :fpu_rptr_groups_fp_cpx_data_ca_buf1
  port [:fpu_rptr_groups, :inq_sram_din_buf1] => :fpu_rptr_groups_inq_sram_din_buf1

  behavior do
    inq_id <= fpu_in_inq_id
    inq_rnd_mode <= fpu_in_inq_rnd_mode
    inq_fcc <= fpu_in_inq_fcc
    inq_op <= fpu_in_inq_op
    inq_in1 <= fpu_in_inq_in1
    inq_in2 <= fpu_in_inq_in2
    fp_id_in <= fpu_in_fp_id_in
    fp_rnd_mode_in <= fpu_in_fp_rnd_mode_in
    fp_fcc_in <= fpu_in_fp_fcc_in
    fp_op_in <= fpu_in_fp_op_in
    fp_src1_in <= fpu_in_fp_src1_in
    fp_src2_in <= fpu_in_fp_src2_in
    inq_rdaddr <= fpu_in_inq_rdaddr
    inq_wraddr <= fpu_in_inq_wraddr
    inq_dout_unused <= i_fpu_inq_sram_dout[4..0]
    inq_dout <= i_fpu_inq_sram_dout[159..5]
    i_fpu_inq_sram_din <= cat(inq_sram_din_buf1, lit(0, width: 4))
    i_fpu_inq_sram_word_wen <= lit(15, width: 4)
    i_fpu_inq_sram_byte_wen <= lit(0xfffff, width: 20)
    add_id_out_in <= fpu_add_add_id_out_in
    add_exc_out <= fpu_add_add_exc_out
    add_exp_out <= fpu_add_add_exp_out
    add_frac_out <= fpu_add_add_frac_out
    add_cc_out <= fpu_add_add_cc_out
    add_fcc_out <= fpu_add_add_fcc_out
    m6stg_id_in <= fpu_mul_m6stg_id_in
    mul_exc_out <= fpu_mul_mul_exc_out
    mul_exp_out <= fpu_mul_mul_exp_out
    mul_frac_out <= fpu_mul_mul_frac_out
    div_id_out_in <= fpu_div_div_id_out_in
    div_exc_out <= fpu_div_div_exc_out
    div_exp_out <= fpu_div_div_exp_outa
    div_frac_out <= fpu_div_div_frac_outa
    fp_cpx_req_cq_unbuf <= fpu_out_fp_cpx_req_cq
    fp_cpx_data_ca_unbuf <= fpu_out_fp_cpx_data_ca
    test_stub_long_chain_so_1 <= lit(0, width: 1)
    test_stub_short_chain_so_1 <= lit(0, width: 1)
    test_stub_long_chain_so_2 <= lit(0, width: 1)
    test_stub_short_chain_so_2 <= lit(0, width: 1)
    cluster_header_adbginit_l <= lit(1, width: 1)
    cluster_header_gdbginit_l <= lit(1, width: 1)
    fpu_rptr_groups_inq_sram_din_unbuf <= cat(fp_id_in, fp_rnd_mode_in, fp_fcc_in, fp_op_in, fp_src1_in, fp_src2_in, lit(0, width: 1))
    inq_in1_add_buf1 <= fpu_rptr_groups_inq_in1_add_buf1
    inq_in1_mul_buf1 <= fpu_rptr_groups_inq_in1_mul_buf1
    inq_in1_div_buf1 <= fpu_rptr_groups_inq_in1_div_buf1
    inq_in2_add_buf1 <= fpu_rptr_groups_inq_in2_add_buf1
    inq_in2_mul_buf1 <= fpu_rptr_groups_inq_in2_mul_buf1
    inq_in2_div_buf1 <= fpu_rptr_groups_inq_in2_div_buf1
    inq_id_add_buf1 <= fpu_rptr_groups_inq_id_add_buf1
    inq_id_mul_buf1 <= fpu_rptr_groups_inq_id_mul_buf1
    inq_id_div_buf1 <= fpu_rptr_groups_inq_id_div_buf1
    inq_op_add_buf1 <= fpu_rptr_groups_inq_op_add_buf1
    inq_op_div_buf1 <= fpu_rptr_groups_inq_op_div_buf1
    inq_op_mul_buf1 <= fpu_rptr_groups_inq_op_mul_buf1
    inq_rnd_mode_add_buf1 <= fpu_rptr_groups_inq_rnd_mode_add_buf1
    inq_rnd_mode_div_buf1 <= fpu_rptr_groups_inq_rnd_mode_div_buf1
    inq_rnd_mode_mul_buf1 <= fpu_rptr_groups_inq_rnd_mode_mul_buf1
    pcx_fpio_data_px2_buf1 <= fpu_rptr_groups_pcx_fpio_data_px2_buf1
    fp_cpx_req_cq <= fpu_rptr_groups_fp_cpx_req_cq_buf1
    fp_cpx_data_ca <= fpu_rptr_groups_fp_cpx_data_ca_buf1
    inq_sram_din_buf1 <= fpu_rptr_groups_inq_sram_din_buf1
  end
end
