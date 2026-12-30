# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_in_dp.v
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

# design/sys/iop/fpu/rtl/fpu_in_dp.v:27 (fixed configuration)
class FpuInDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_in_dp"
  end

  input :fp_data_rdy
  input :fpio_data_px2_116_112, width: 5
  input :fpio_data_px2_79_72, width: 8
  input :fpio_data_px2_67_0, width: 68
  input :inq_fwrd
  input :inq_fwrd_inv
  input :inq_bp
  input :inq_bp_inv
  input :inq_dout, width: 155
  input :rclk
  output :fp_op_in_7in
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
  input :se
  input :si
  output :so

  wire :fp_op_in_7
  wire :fp_op_in_7_inv
  wire :fp_srca_in, width: 64
  wire :fp_srca_53_0_neq_0
  wire :fp_srca_50_0_neq_0
  wire :fp_srca_53_32_neq_0
  wire :fp_srca_exp_eq_0
  wire :fp_srca_exp_neq_ffs
  wire :fp_srcb_in, width: 69
  wire :inq_din_d1, width: 155
  wire :inq_data, width: 155
  wire :clk
  wire :se_l
  wire :ckbuf_in_dp_enb_l
  wire :i_fp_id_in_q, width: 5
  wire :i_fp_id_in_si, width: 5
  wire :i_fp_op_in_q, width: 8
  wire :i_fp_op_in_si, width: 8
  wire :i_fp_fcc_in_din, width: 2
  wire :i_fp_fcc_in_q, width: 2
  wire :i_fp_fcc_in_si, width: 2
  wire :i_fp_rnd_mode_in_din, width: 2
  wire :i_fp_rnd_mode_in_q, width: 2
  wire :i_fp_rnd_mode_in_si, width: 2
  wire :i_fp_srca_in_din, width: 64
  wire :i_fp_srca_in_q, width: 64
  wire :i_fp_srca_in_si, width: 64
  wire :i_fp_srcb_in_din, width: 69
  wire :i_fp_srcb_in_q, width: 69
  wire :i_fp_srcb_in_si, width: 69
  wire :i_inq_din_d1_din, width: 155
  wire :i_inq_din_d1_q, width: 155
  wire :i_inq_din_d1_si, width: 155

  instance :ckbuf_in_dp, ClkenBuf
  port [:ckbuf_in_dp, :clk] => :clk
  port :rclk => [:ckbuf_in_dp, :rclk]
  port :ckbuf_in_dp_enb_l => [:ckbuf_in_dp, :enb_l]
  port :se_l => [:ckbuf_in_dp, :tmb_l]

  instance :i_fp_id_in, DffS101, SIZE: 5
  port :fpio_data_px2_116_112 => [:i_fp_id_in, :din]
  port :clk => [:i_fp_id_in, :clk]
  port [:i_fp_id_in, :q] => :i_fp_id_in_q
  port :se => [:i_fp_id_in, :se]
  port :i_fp_id_in_si => [:i_fp_id_in, :si]

  instance :i_fp_op_in, DffS99, SIZE: 8
  port :fpio_data_px2_79_72 => [:i_fp_op_in, :din]
  port :clk => [:i_fp_op_in, :clk]
  port [:i_fp_op_in, :q] => :i_fp_op_in_q
  port :se => [:i_fp_op_in, :se]
  port :i_fp_op_in_si => [:i_fp_op_in, :si]

  instance :i_fp_fcc_in, DffS76, SIZE: 2
  port :i_fp_fcc_in_din => [:i_fp_fcc_in, :din]
  port :clk => [:i_fp_fcc_in, :clk]
  port [:i_fp_fcc_in, :q] => :i_fp_fcc_in_q
  port :se => [:i_fp_fcc_in, :se]
  port :i_fp_fcc_in_si => [:i_fp_fcc_in, :si]

  instance :i_fp_rnd_mode_in, DffS76, SIZE: 2
  port :i_fp_rnd_mode_in_din => [:i_fp_rnd_mode_in, :din]
  port :clk => [:i_fp_rnd_mode_in, :clk]
  port [:i_fp_rnd_mode_in, :q] => :i_fp_rnd_mode_in_q
  port :se => [:i_fp_rnd_mode_in, :se]
  port :i_fp_rnd_mode_in_si => [:i_fp_rnd_mode_in, :si]

  instance :i_fp_srca_in, DffS79, SIZE: 64
  port :i_fp_srca_in_din => [:i_fp_srca_in, :din]
  port :clk => [:i_fp_srca_in, :clk]
  port [:i_fp_srca_in, :q] => :i_fp_srca_in_q
  port :se => [:i_fp_srca_in, :se]
  port :i_fp_srca_in_si => [:i_fp_srca_in, :si]

  instance :i_fp_srcb_in, DffeS400, SIZE: 69
  port :i_fp_srcb_in_din => [:i_fp_srcb_in, :din]
  port :fp_data_rdy => [:i_fp_srcb_in, :en]
  port :clk => [:i_fp_srcb_in, :clk]
  port [:i_fp_srcb_in, :q] => :i_fp_srcb_in_q
  port :se => [:i_fp_srcb_in, :se]
  port :i_fp_srcb_in_si => [:i_fp_srcb_in, :si]

  instance :i_inq_din_d1, DffS401, SIZE: 155
  port :i_inq_din_d1_din => [:i_inq_din_d1, :din]
  port :clk => [:i_inq_din_d1, :clk]
  port [:i_inq_din_d1, :q] => :i_inq_din_d1_q
  port :se => [:i_inq_din_d1, :se]
  port :i_inq_din_d1_si => [:i_inq_din_d1, :si]

  behavior do
    se_l <= (~se)
    fp_op_in_7in <= fp_op_in[7]
    fp_op_in_7 <= fp_op_in[7]
    fp_op_in_7_inv <= (~fp_op_in[7])
    fp_srca_53_0_neq_0 <= reduce_or(fp_srca_in[53..0])
    fp_srca_50_0_neq_0 <= reduce_or(fp_srca_in[50..0])
    fp_srca_53_32_neq_0 <= reduce_or(fp_srca_in[53..32])
    fp_srca_exp_eq_0 <= (~(reduce_or(fp_srca_in[62..55]) | (fp_op_in[1] & reduce_or(fp_srca_in[54..52]))))
    fp_srca_exp_neq_ffs <= (~(reduce_and(fp_srca_in[62..55]) & (fp_op_in[0] | reduce_and(fp_srca_in[54..52]))))
    _fp_src1_in_1 = cat(
      fp_srca_exp_neq_ffs, fp_srca_exp_eq_0, fp_srca_53_0_neq_0, fp_srca_50_0_neq_0,
      fp_srca_53_32_neq_0, fp_srca_in
    )
    fp_src1_in <= ((fp_op_in_7_inv.replicate(69) & _fp_src1_in_1) | (fp_op_in_7.replicate(69) & lit(0x180000000000000000, width: 69)))
    fp_src2_in <= ((fp_op_in_7_inv.replicate(69) & fp_srcb_in) | (fp_op_in_7.replicate(69) & _fp_src1_in_1))
    _inq_data_2 = (inq_fwrd.replicate(155) & cat(fp_id_in, fp_rnd_mode_in, fp_fcc_in, fp_op_in, fp_src1_in, fp_src2_in))
    _inq_data_3 = (inq_fwrd_inv.replicate(155) & ((inq_bp.replicate(155) & inq_din_d1) | (inq_bp_inv.replicate(155) & inq_dout)))
    inq_data <= (_inq_data_2 | _inq_data_3)
    inq_id <= inq_data[154..150]
    inq_rnd_mode <= inq_data[149..148]
    inq_fcc <= inq_data[147..146]
    inq_op <= inq_data[145..138]
    inq_in1_exp_neq_ffs <= inq_data[137]
    inq_in1_exp_eq_0 <= inq_data[136]
    inq_in1_53_0_neq_0 <= inq_data[135]
    inq_in1_50_0_neq_0 <= inq_data[134]
    inq_in1_53_32_neq_0 <= inq_data[133]
    inq_in1 <= inq_data[132..69]
    inq_in2_exp_neq_ffs <= inq_data[68]
    inq_in2_exp_eq_0 <= inq_data[67]
    inq_in2_53_0_neq_0 <= inq_data[66]
    inq_in2_50_0_neq_0 <= inq_data[65]
    inq_in2_53_32_neq_0 <= inq_data[64]
    inq_in2 <= inq_data[63..0]
    ckbuf_in_dp_enb_l <= lit(0, width: 1)
    fp_id_in <= i_fp_id_in_q
    i_fp_id_in_si <= lit(0, width: 5)
    fp_op_in <= i_fp_op_in_q
    i_fp_op_in_si <= lit(0, width: 8)
    i_fp_fcc_in_din <= fpio_data_px2_67_0[67..66]
    fp_fcc_in <= i_fp_fcc_in_q
    i_fp_fcc_in_si <= lit(0, width: 2)
    i_fp_rnd_mode_in_din <= fpio_data_px2_67_0[65..64]
    fp_rnd_mode_in <= i_fp_rnd_mode_in_q
    i_fp_rnd_mode_in_si <= lit(0, width: 2)
    i_fp_srca_in_din <= fpio_data_px2_67_0[63..0]
    fp_srca_in <= i_fp_srca_in_q
    i_fp_srca_in_si <= lit(0, width: 64)
    i_fp_srcb_in_din <= _fp_src1_in_1
    fp_srcb_in <= i_fp_srcb_in_q
    i_fp_srcb_in_si <= lit(0, width: 69)
    i_inq_din_d1_din <= cat(fp_id_in, fp_rnd_mode_in, fp_fcc_in, fp_op_in, fp_src1_in, fp_src2_in)
    inq_din_d1 <= i_inq_din_d1_q
    i_inq_din_d1_si <= lit(0, width: 155)
    so <= lit(0, width: 1)
  end
end
