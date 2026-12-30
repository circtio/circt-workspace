# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_add_exp_dp.v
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

# design/sys/iop/fpu/rtl/fpu_add_exp_dp.v:28 (fixed configuration)
class FpuAddExpDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_add_exp_dp"
  end

  input :inq_in1, width: 11
  input :inq_in2, width: 11
  input :inq_op, width: 2
  input :inq_op_7
  input :a1stg_step
  input :a1stg_faddsubd
  input :a1stg_faddsubs
  input :a1stg_fsdtoix
  input :a6stg_step
  input :a1stg_fstod
  input :a1stg_fdtos
  input :a1stg_fstoi
  input :a1stg_fstox
  input :a1stg_fdtoi
  input :a1stg_fdtox
  input :a2stg_fsdtoix_fdtos
  input :a2stg_faddsubop
  input :a2stg_fitos
  input :a2stg_fitod
  input :a2stg_fxtos
  input :a2stg_fxtod
  input :a3stg_exp_7ff
  input :a3stg_exp_ff
  input :a3stg_exp_add
  input :a3stg_inc_exp_inv
  input :a3stg_same_exp_inv
  input :a3stg_dec_exp_inv
  input :a3stg_faddsubop
  input :a3stg_fdtos_inv
  input :a4stg_fixtos_fxtod_inv
  input :a4stg_shl_cnt, width: 6
  input :a4stg_denorm_inv
  input :a4stg_rndadd_cout
  input :add_exp_out_expinc
  input :add_exp_out_exp
  input :add_exp_out_exp1
  input :a4stg_in_of
  input :add_exp_out_expadd
  input :a4stg_dblop
  input :a4stg_to_0_inv
  input :fadd_clken_l
  input :rclk
  output :a1stg_expadd3_11
  output :a1stg_expadd1_11_0, width: 12
  output :a1stg_expadd4_inv, width: 11
  output :a1stg_expadd2_5_0, width: 6
  output :a2stg_exp, width: 12
  output :a2stg_expadd, width: 13
  output :a3stg_exp_10_0, width: 11
  output :a4stg_exp_11_0, width: 12
  output :add_exp_out, width: 11
  input :se
  input :si
  output :so

  wire :a1stg_in1, width: 11
  wire :a1stg_in1a, width: 11
  wire :a1stg_in2, width: 11
  wire :a1stg_in2a, width: 11
  wire :a1stg_dp_sngop, width: 13
  wire :a1stg_dp_sngopa, width: 13
  wire :a1stg_dp_dblop, width: 13
  wire :a1stg_dp_dblopa, width: 13
  wire :a1stg_op_7, width: 3
  wire :a1stg_op_7_0
  wire :a1stg_expadd3_in1, width: 11
  wire :a1stg_expadd3_in2_in, width: 11
  wire :a1stg_expadd3_in2, width: 11
  wire :a1stg_expadd3, width: 13
  wire :a1stg_expadd1_in1, width: 13
  wire :a1stg_expadd1_in2, width: 13
  wire :a1stg_expadd1, width: 13
  wire :a1stg_expadd4_in1, width: 13
  wire :a1stg_expadd4_in2, width: 13
  wire :a1stg_expadd4, width: 13
  wire :a1stg_expadd2_in1, width: 13
  wire :a1stg_expadd2, width: 13
  wire :a2stg_exp_in, width: 13
  wire :a2stg_expa, width: 13
  wire :a2stg_expadd_in2_in, width: 13
  wire :a2stg_expadd_in2, width: 13
  wire :a3stg_exp_in, width: 13
  wire :a3stg_exp, width: 13
  wire :a3stg_exp_plus1, width: 13
  wire :a3stg_exp_minus1, width: 13
  wire :a4stg_exp_pre1_in, width: 13
  wire :a4stg_exp_pre1, width: 13
  wire :a4stg_exp_pre3_in, width: 13
  wire :a4stg_exp_pre3, width: 13
  wire :a4stg_exp_pre2_in, width: 13
  wire :a4stg_exp_pre2, width: 13
  wire :a4stg_exp_pre4_in, width: 13
  wire :a4stg_exp_pre4, width: 13
  wire :a4stg_exp, width: 13
  wire :a4stg_exp2, width: 13
  wire :a4stg_expinc, width: 13
  wire :a4stg_expadd_in2, width: 13
  wire :a4stg_expadd, width: 13
  wire :a4stg_expshl, width: 13
  wire :add_exp_out_in1, width: 11
  wire :add_exp_out1, width: 11
  wire :add_exp_out_in2, width: 11
  wire :add_exp_out2, width: 11
  wire :add_exp_out_in3, width: 11
  wire :add_exp_out3, width: 11
  wire :add_exp_out4, width: 11
  wire :se_l
  wire :clk
  wire :i_a1stg_in1_q, width: 11
  wire :i_a1stg_in1_si, width: 11
  wire :i_a1stg_in1a_q, width: 11
  wire :i_a1stg_in1a_si, width: 11
  wire :i_a1stg_in2_q, width: 11
  wire :i_a1stg_in2_si, width: 11
  wire :i_a1stg_in2a_q, width: 11
  wire :i_a1stg_in2a_si, width: 11
  wire :i_a1stg_dp_sngop_din, width: 13
  wire :i_a1stg_dp_sngop_q, width: 13
  wire :i_a1stg_dp_sngop_si, width: 13
  wire :i_a1stg_dp_sngopa_din, width: 13
  wire :i_a1stg_dp_sngopa_q, width: 13
  wire :i_a1stg_dp_sngopa_si, width: 13
  wire :i_a1stg_dp_dblop_din, width: 13
  wire :i_a1stg_dp_dblop_q, width: 13
  wire :i_a1stg_dp_dblop_si, width: 13
  wire :i_a1stg_dp_dblopa_din, width: 13
  wire :i_a1stg_dp_dblopa_q, width: 13
  wire :i_a1stg_dp_dblopa_si, width: 13
  wire :i_a1stg_op_7_din, width: 4
  wire :i_a1stg_op_7_q, width: 4
  wire :i_a1stg_op_7_si, width: 4
  wire :i_a1stg_expadd3_in1_q, width: 11
  wire :i_a1stg_expadd3_in1_si, width: 11
  wire :i_a1stg_expadd3_in2_q, width: 11
  wire :i_a1stg_expadd3_in2_si, width: 11
  wire :i_a2stg_exp_din, width: 12
  wire :i_a2stg_exp_q, width: 12
  wire :i_a2stg_exp_si, width: 12
  wire :i_a2stg_expa_q, width: 13
  wire :i_a2stg_expa_si, width: 13
  wire :i_a2stg_expadd2_in2_q, width: 13
  wire :i_a2stg_expadd2_in2_si, width: 13
  wire :i_a3stg_exp_q, width: 13
  wire :i_a3stg_exp_si, width: 13
  wire :i_a4stg_exp_pre1_q, width: 13
  wire :i_a4stg_exp_pre1_si, width: 13
  wire :i_a4stg_exp_pre3_q, width: 13
  wire :i_a4stg_exp_pre3_si, width: 13
  wire :i_a4stg_exp_pre2_q, width: 13
  wire :i_a4stg_exp_pre2_si, width: 13
  wire :i_a4stg_exp_pre4_q, width: 13
  wire :i_a4stg_exp_pre4_si, width: 13
  wire :i_a4stg_exp2_q, width: 13
  wire :i_a4stg_exp2_si, width: 13
  wire :i_add_exp_out1_q, width: 11
  wire :i_add_exp_out1_si, width: 11
  wire :i_add_exp_out2_q, width: 11
  wire :i_add_exp_out2_si, width: 11
  wire :i_add_exp_out3_q, width: 11
  wire :i_add_exp_out3_si, width: 11
  wire :i_add_exp_out4_din, width: 11
  wire :i_add_exp_out4_q, width: 11
  wire :i_add_exp_out4_si, width: 11

  instance :ckbuf_add_exp_dp, ClkenBuf
  port [:ckbuf_add_exp_dp, :clk] => :clk
  port :rclk => [:ckbuf_add_exp_dp, :rclk]
  port :fadd_clken_l => [:ckbuf_add_exp_dp, :enb_l]
  port :se_l => [:ckbuf_add_exp_dp, :tmb_l]

  instance :i_a1stg_in1, DffeS311, SIZE: 11
  port :inq_in1 => [:i_a1stg_in1, :din]
  port :a1stg_step => [:i_a1stg_in1, :en]
  port :clk => [:i_a1stg_in1, :clk]
  port [:i_a1stg_in1, :q] => :i_a1stg_in1_q
  port :se => [:i_a1stg_in1, :se]
  port :i_a1stg_in1_si => [:i_a1stg_in1, :si]

  instance :i_a1stg_in1a, DffeS311, SIZE: 11
  port :inq_in1 => [:i_a1stg_in1a, :din]
  port :a1stg_step => [:i_a1stg_in1a, :en]
  port :clk => [:i_a1stg_in1a, :clk]
  port [:i_a1stg_in1a, :q] => :i_a1stg_in1a_q
  port :se => [:i_a1stg_in1a, :se]
  port :i_a1stg_in1a_si => [:i_a1stg_in1a, :si]

  instance :i_a1stg_in2, DffeS311, SIZE: 11
  port :inq_in2 => [:i_a1stg_in2, :din]
  port :a1stg_step => [:i_a1stg_in2, :en]
  port :clk => [:i_a1stg_in2, :clk]
  port [:i_a1stg_in2, :q] => :i_a1stg_in2_q
  port :se => [:i_a1stg_in2, :se]
  port :i_a1stg_in2_si => [:i_a1stg_in2, :si]

  instance :i_a1stg_in2a, DffeS311, SIZE: 11
  port :inq_in2 => [:i_a1stg_in2a, :din]
  port :a1stg_step => [:i_a1stg_in2a, :en]
  port :clk => [:i_a1stg_in2a, :clk]
  port [:i_a1stg_in2a, :q] => :i_a1stg_in2a_q
  port :se => [:i_a1stg_in2a, :se]
  port :i_a1stg_in2a_si => [:i_a1stg_in2a, :si]

  instance :i_a1stg_dp_sngop, DffeS406, SIZE: 13
  port :i_a1stg_dp_sngop_din => [:i_a1stg_dp_sngop, :din]
  port :a1stg_step => [:i_a1stg_dp_sngop, :en]
  port :clk => [:i_a1stg_dp_sngop, :clk]
  port [:i_a1stg_dp_sngop, :q] => :i_a1stg_dp_sngop_q
  port :se => [:i_a1stg_dp_sngop, :se]
  port :i_a1stg_dp_sngop_si => [:i_a1stg_dp_sngop, :si]

  instance :i_a1stg_dp_sngopa, DffeS406, SIZE: 13
  port :i_a1stg_dp_sngopa_din => [:i_a1stg_dp_sngopa, :din]
  port :a1stg_step => [:i_a1stg_dp_sngopa, :en]
  port :clk => [:i_a1stg_dp_sngopa, :clk]
  port [:i_a1stg_dp_sngopa, :q] => :i_a1stg_dp_sngopa_q
  port :se => [:i_a1stg_dp_sngopa, :se]
  port :i_a1stg_dp_sngopa_si => [:i_a1stg_dp_sngopa, :si]

  instance :i_a1stg_dp_dblop, DffeS406, SIZE: 13
  port :i_a1stg_dp_dblop_din => [:i_a1stg_dp_dblop, :din]
  port :a1stg_step => [:i_a1stg_dp_dblop, :en]
  port :clk => [:i_a1stg_dp_dblop, :clk]
  port [:i_a1stg_dp_dblop, :q] => :i_a1stg_dp_dblop_q
  port :se => [:i_a1stg_dp_dblop, :se]
  port :i_a1stg_dp_dblop_si => [:i_a1stg_dp_dblop, :si]

  instance :i_a1stg_dp_dblopa, DffeS406, SIZE: 13
  port :i_a1stg_dp_dblopa_din => [:i_a1stg_dp_dblopa, :din]
  port :a1stg_step => [:i_a1stg_dp_dblopa, :en]
  port :clk => [:i_a1stg_dp_dblopa, :clk]
  port [:i_a1stg_dp_dblopa, :q] => :i_a1stg_dp_dblopa_q
  port :se => [:i_a1stg_dp_dblopa, :se]
  port :i_a1stg_dp_dblopa_si => [:i_a1stg_dp_dblopa, :si]

  instance :i_a1stg_op_7, DffeS, SIZE: 4
  port :i_a1stg_op_7_din => [:i_a1stg_op_7, :din]
  port :a1stg_step => [:i_a1stg_op_7, :en]
  port :clk => [:i_a1stg_op_7, :clk]
  port [:i_a1stg_op_7, :q] => :i_a1stg_op_7_q
  port :se => [:i_a1stg_op_7, :se]
  port :i_a1stg_op_7_si => [:i_a1stg_op_7, :si]

  instance :i_a1stg_expadd3_in1, DffeS311, SIZE: 11
  port :inq_in1 => [:i_a1stg_expadd3_in1, :din]
  port :a1stg_step => [:i_a1stg_expadd3_in1, :en]
  port :clk => [:i_a1stg_expadd3_in1, :clk]
  port [:i_a1stg_expadd3_in1, :q] => :i_a1stg_expadd3_in1_q
  port :se => [:i_a1stg_expadd3_in1, :se]
  port :i_a1stg_expadd3_in1_si => [:i_a1stg_expadd3_in1, :si]

  instance :i_a1stg_expadd3_in2, DffeS311, SIZE: 11
  port :a1stg_expadd3_in2_in => [:i_a1stg_expadd3_in2, :din]
  port :a1stg_step => [:i_a1stg_expadd3_in2, :en]
  port :clk => [:i_a1stg_expadd3_in2, :clk]
  port [:i_a1stg_expadd3_in2, :q] => :i_a1stg_expadd3_in2_q
  port :se => [:i_a1stg_expadd3_in2, :se]
  port :i_a1stg_expadd3_in2_si => [:i_a1stg_expadd3_in2, :si]

  instance :i_a2stg_exp, DffeS141, SIZE: 12
  port :i_a2stg_exp_din => [:i_a2stg_exp, :din]
  port :a6stg_step => [:i_a2stg_exp, :en]
  port :clk => [:i_a2stg_exp, :clk]
  port [:i_a2stg_exp, :q] => :i_a2stg_exp_q
  port :se => [:i_a2stg_exp, :se]
  port :i_a2stg_exp_si => [:i_a2stg_exp, :si]

  instance :i_a2stg_expa, DffeS406, SIZE: 13
  port :a2stg_exp_in => [:i_a2stg_expa, :din]
  port :a6stg_step => [:i_a2stg_expa, :en]
  port :clk => [:i_a2stg_expa, :clk]
  port [:i_a2stg_expa, :q] => :i_a2stg_expa_q
  port :se => [:i_a2stg_expa, :se]
  port :i_a2stg_expa_si => [:i_a2stg_expa, :si]

  instance :i_a2stg_expadd2_in2, DffeS406, SIZE: 13
  port :a2stg_expadd_in2_in => [:i_a2stg_expadd2_in2, :din]
  port :a6stg_step => [:i_a2stg_expadd2_in2, :en]
  port :clk => [:i_a2stg_expadd2_in2, :clk]
  port [:i_a2stg_expadd2_in2, :q] => :i_a2stg_expadd2_in2_q
  port :se => [:i_a2stg_expadd2_in2, :se]
  port :i_a2stg_expadd2_in2_si => [:i_a2stg_expadd2_in2, :si]

  instance :i_a3stg_exp, DffeS406, SIZE: 13
  port :a3stg_exp_in => [:i_a3stg_exp, :din]
  port :a6stg_step => [:i_a3stg_exp, :en]
  port :clk => [:i_a3stg_exp, :clk]
  port [:i_a3stg_exp, :q] => :i_a3stg_exp_q
  port :se => [:i_a3stg_exp, :se]
  port :i_a3stg_exp_si => [:i_a3stg_exp, :si]

  instance :i_a4stg_exp_pre1, DffS7, SIZE: 13
  port :a4stg_exp_pre1_in => [:i_a4stg_exp_pre1, :din]
  port :clk => [:i_a4stg_exp_pre1, :clk]
  port [:i_a4stg_exp_pre1, :q] => :i_a4stg_exp_pre1_q
  port :se => [:i_a4stg_exp_pre1, :se]
  port :i_a4stg_exp_pre1_si => [:i_a4stg_exp_pre1, :si]

  instance :i_a4stg_exp_pre3, DffS7, SIZE: 13
  port :a4stg_exp_pre3_in => [:i_a4stg_exp_pre3, :din]
  port :clk => [:i_a4stg_exp_pre3, :clk]
  port [:i_a4stg_exp_pre3, :q] => :i_a4stg_exp_pre3_q
  port :se => [:i_a4stg_exp_pre3, :se]
  port :i_a4stg_exp_pre3_si => [:i_a4stg_exp_pre3, :si]

  instance :i_a4stg_exp_pre2, DffS7, SIZE: 13
  port :a4stg_exp_pre2_in => [:i_a4stg_exp_pre2, :din]
  port :clk => [:i_a4stg_exp_pre2, :clk]
  port [:i_a4stg_exp_pre2, :q] => :i_a4stg_exp_pre2_q
  port :se => [:i_a4stg_exp_pre2, :se]
  port :i_a4stg_exp_pre2_si => [:i_a4stg_exp_pre2, :si]

  instance :i_a4stg_exp_pre4, DffS7, SIZE: 13
  port :a4stg_exp_pre4_in => [:i_a4stg_exp_pre4, :din]
  port :clk => [:i_a4stg_exp_pre4, :clk]
  port [:i_a4stg_exp_pre4, :q] => :i_a4stg_exp_pre4_q
  port :se => [:i_a4stg_exp_pre4, :se]
  port :i_a4stg_exp_pre4_si => [:i_a4stg_exp_pre4, :si]

  instance :i_a4stg_exp2, DffeS406, SIZE: 13
  port :a3stg_exp => [:i_a4stg_exp2, :din]
  port :a6stg_step => [:i_a4stg_exp2, :en]
  port :clk => [:i_a4stg_exp2, :clk]
  port [:i_a4stg_exp2, :q] => :i_a4stg_exp2_q
  port :se => [:i_a4stg_exp2, :se]
  port :i_a4stg_exp2_si => [:i_a4stg_exp2, :si]

  instance :i_add_exp_out1, DffeS311, SIZE: 11
  port :add_exp_out_in1 => [:i_add_exp_out1, :din]
  port :a6stg_step => [:i_add_exp_out1, :en]
  port :clk => [:i_add_exp_out1, :clk]
  port [:i_add_exp_out1, :q] => :i_add_exp_out1_q
  port :se => [:i_add_exp_out1, :se]
  port :i_add_exp_out1_si => [:i_add_exp_out1, :si]

  instance :i_add_exp_out2, DffeS311, SIZE: 11
  port :add_exp_out_in2 => [:i_add_exp_out2, :din]
  port :a6stg_step => [:i_add_exp_out2, :en]
  port :clk => [:i_add_exp_out2, :clk]
  port [:i_add_exp_out2, :q] => :i_add_exp_out2_q
  port :se => [:i_add_exp_out2, :se]
  port :i_add_exp_out2_si => [:i_add_exp_out2, :si]

  instance :i_add_exp_out3, DffeS311, SIZE: 11
  port :add_exp_out_in3 => [:i_add_exp_out3, :din]
  port :a6stg_step => [:i_add_exp_out3, :en]
  port :clk => [:i_add_exp_out3, :clk]
  port [:i_add_exp_out3, :q] => :i_add_exp_out3_q
  port :se => [:i_add_exp_out3, :se]
  port :i_add_exp_out3_si => [:i_add_exp_out3, :si]

  instance :i_add_exp_out4, DffeS311, SIZE: 11
  port :i_add_exp_out4_din => [:i_add_exp_out4, :din]
  port :a6stg_step => [:i_add_exp_out4, :en]
  port :clk => [:i_add_exp_out4, :clk]
  port [:i_add_exp_out4, :q] => :i_add_exp_out4_q
  port :se => [:i_add_exp_out4, :se]
  port :i_add_exp_out4_si => [:i_add_exp_out4, :si]

  behavior do
    se_l <= (~se)
    a1stg_expadd3_in2_in <= (~(inq_in2 & cat(lit(255, width: 8), inq_op[1].replicate(3))))
    _a1stg_expadd3_1 = (cat(lit(0, width: 2), a1stg_expadd3_in1) + cat(lit(3, width: 2), a1stg_expadd3_in2)).resize(13)
    a1stg_expadd3 <= (_a1stg_expadd3_1 + lit(1, width: 13)).resize(13)
    a1stg_expadd3_11 <= a1stg_expadd3[11]
    _a1stg_expadd1_in1_2 = ((a1stg_dp_dblopa & cat(lit(0, width: 2), a1stg_in1)) | (a1stg_dp_sngopa & cat(lit(0, width: 5), a1stg_in1[10..3])))
    a1stg_expadd1_in1 <= (_a1stg_expadd1_in1_2 | cat(lit(0, width: 3), a1stg_op_7, lit(0, width: 6), a1stg_op_7_0))
    _a1stg_expadd1_in2_3 = ((a1stg_dp_dblop & cat(lit(0, width: 2), a1stg_in2)) | (a1stg_dp_sngop & cat(lit(0, width: 5), a1stg_in2[10..3])))
    a1stg_expadd1_in2 <= (~_a1stg_expadd1_in2_3)
    a1stg_expadd1 <= ((a1stg_expadd1_in1 + a1stg_expadd1_in2).resize(13) + lit(1, width: 13)).resize(13)
    a1stg_expadd1_11_0 <= a1stg_expadd1[11..0]
    a1stg_expadd4_in1 <= ((a1stg_dp_dblopa & cat(lit(0, width: 2), a1stg_in2a)) | (a1stg_dp_sngopa & cat(lit(0, width: 5), a1stg_in2a[10..3])))
    _a1stg_expadd4_in2_4 = ((a1stg_dp_dblop & cat(lit(0, width: 2), a1stg_in1a)) | (a1stg_dp_sngop & cat(lit(0, width: 5), a1stg_in1a[10..3])))
    a1stg_expadd4_in2 <= (~_a1stg_expadd4_in2_4)
    a1stg_expadd4 <= ((a1stg_expadd4_in1 + a1stg_expadd4_in2).resize(13) + lit(1, width: 13)).resize(13)
    a1stg_expadd4_inv <= (~a1stg_expadd4[10..0])
    a1stg_expadd2_in1 <= ((a1stg_dp_dblopa & cat(lit(0, width: 2), a1stg_in2a)) | (a1stg_dp_sngopa & cat(lit(0, width: 5), a1stg_in2a[10..3])))
    a1stg_expadd2 <= (a1stg_expadd2_in1 + lit(1, width: 13)).resize(13)
    a1stg_expadd2_5_0 <= a1stg_expadd2[5..0]
    _a2stg_exp_in_5 = ((a1stg_faddsubs & (~a1stg_expadd1[12])).replicate(13) & cat(lit(0, width: 5), a1stg_in1a[10..3]))
    _a2stg_exp_in_6 = (((a1stg_faddsubd & (~a1stg_expadd1[12])).replicate(13) & cat(lit(0, width: 2), a1stg_in1a)) | _a2stg_exp_in_5)
    _a2stg_exp_in_7 = (_a2stg_exp_in_6 | ((a1stg_faddsubd & a1stg_expadd1[12]).replicate(13) & cat(lit(0, width: 2), a1stg_in2)))
    _a2stg_exp_in_8 = ((_a2stg_exp_in_7 | (a1stg_fdtos.replicate(13) & cat(lit(0, width: 2), a1stg_in2))) | ((a1stg_faddsubs & a1stg_expadd1[12]).replicate(13) & cat(lit(0, width: 5), a1stg_in2[10..3])))
    a2stg_exp_in <= ((_a2stg_exp_in_8 | (a1stg_fstod.replicate(13) & cat(lit(0, width: 5), a1stg_in2[10..3]))) | (a1stg_fsdtoix.replicate(13) & a1stg_expadd2))
    _a2stg_expadd_in2_in_9 = ((a1stg_fstod.replicate(13) & lit(0x380, width: 13)) | (a1stg_fdtos.replicate(13) & lit(0x1c7f, width: 13)))
    _a2stg_expadd_in2_in_10 = ((_a2stg_expadd_in2_in_9 | (a1stg_fstoi.replicate(13) & lit(0x1f60, width: 13))) | (a1stg_fstox.replicate(13) & lit(0x1f40, width: 13)))
    a2stg_expadd_in2_in <= ((_a2stg_expadd_in2_in_10 | (a1stg_fdtoi.replicate(13) & lit(0x1be0, width: 13))) | (a1stg_fdtox.replicate(13) & lit(0x1bc0, width: 13)))
    a2stg_expadd <= ((a2stg_expa + a2stg_expadd_in2).resize(13) + cat(lit(0, width: 12), a2stg_fsdtoix_fdtos)).resize(13)
    _a3stg_exp_in_11 = ((a2stg_faddsubop.replicate(13) & a2stg_expa) | (a2stg_fitos.replicate(13) & lit(158, width: 13)))
    _a3stg_exp_in_12 = ((_a3stg_exp_in_11 | (a2stg_fitod.replicate(13) & lit(0x41e, width: 13))) | (a2stg_fxtos.replicate(13) & lit(190, width: 13)))
    _a3stg_exp_in_13 = ((_a3stg_exp_in_12 | (a2stg_fxtod.replicate(13) & lit(0x43e, width: 13))) | (a3stg_exp_7ff.replicate(13) & lit(0x7ff, width: 13)))
    a3stg_exp_in <= ((_a3stg_exp_in_13 | (a3stg_exp_ff.replicate(13) & lit(255, width: 13))) | (a3stg_exp_add.replicate(13) & (a2stg_expadd & (~a2stg_expadd[11]).replicate(13))))
    a3stg_exp_10_0 <= a3stg_exp[10..0]
    a3stg_exp_plus1 <= (a3stg_exp + lit(1, width: 13)).resize(13)
    a3stg_exp_minus1 <= (a3stg_exp - lit(1, width: 13))
    a4stg_exp_pre1_in <= (((a3stg_faddsubop & a6stg_step) & (~a3stg_inc_exp_inv)).replicate(13) & a3stg_exp_plus1)
    a4stg_exp_pre3_in <= (((a3stg_faddsubop & a6stg_step) & (~a3stg_dec_exp_inv)).replicate(13) & a3stg_exp_minus1)
    _a4stg_exp_pre2_in_14 = ((((~a3stg_fdtos_inv) & a6stg_step).replicate(13) & a3stg_exp) | (((~a4stg_fixtos_fxtod_inv) & a6stg_step).replicate(13) & a4stg_expshl))
    a4stg_exp_pre2_in <= (_a4stg_exp_pre2_in_14 | ((~a6stg_step).replicate(13) & a4stg_exp))
    a4stg_exp_pre4_in <= (((a3stg_faddsubop & a6stg_step) & (~a3stg_same_exp_inv)).replicate(13) & a3stg_exp)
    a4stg_exp <= (((a4stg_exp_pre1 | a4stg_exp_pre2) | a4stg_exp_pre3) | a4stg_exp_pre4)
    a4stg_exp_11_0 <= a4stg_exp[11..0]
    a4stg_expinc <= (a4stg_exp + lit(1, width: 13)).resize(13)
    a4stg_expadd_in2 <= (~cat(lit(0, width: 7), a4stg_shl_cnt))
    a4stg_expadd <= ((a4stg_exp2 + a4stg_expadd_in2).resize(13) + lit(1, width: 13)).resize(13)
    a4stg_expshl <= (a4stg_expadd & a4stg_denorm_inv.replicate(13))
    _add_exp_out_in1_15 = ((add_exp_out_exp1.replicate(11) & a4stg_exp[10..0]) | (a4stg_in_of.replicate(11) & cat(a4stg_dblop.replicate(3), lit(127, width: 7), a4stg_to_0_inv)))
    add_exp_out_in1 <= (~(_add_exp_out_in1_15 | (add_exp_out_expadd.replicate(11) & a4stg_expshl[10..0])))
    add_exp_out_in2 <= (~((add_exp_out_expinc & a4stg_rndadd_cout).replicate(11) & a4stg_expinc[10..0]))
    add_exp_out_in3 <= (~(add_exp_out_exp.replicate(11) & a4stg_exp[10..0]))
    add_exp_out <= (~((add_exp_out1 & add_exp_out2) & (add_exp_out3 | add_exp_out4)))
    a1stg_in1 <= i_a1stg_in1_q
    i_a1stg_in1_si <= lit(0, width: 11)
    a1stg_in1a <= i_a1stg_in1a_q
    i_a1stg_in1a_si <= lit(0, width: 11)
    a1stg_in2 <= i_a1stg_in2_q
    i_a1stg_in2_si <= lit(0, width: 11)
    a1stg_in2a <= i_a1stg_in2a_q
    i_a1stg_in2a_si <= lit(0, width: 11)
    i_a1stg_dp_sngop_din <= inq_op[0].replicate(13)
    a1stg_dp_sngop <= i_a1stg_dp_sngop_q
    i_a1stg_dp_sngop_si <= lit(0, width: 13)
    i_a1stg_dp_sngopa_din <= inq_op[0].replicate(13)
    a1stg_dp_sngopa <= i_a1stg_dp_sngopa_q
    i_a1stg_dp_sngopa_si <= lit(0, width: 13)
    i_a1stg_dp_dblop_din <= inq_op[1].replicate(13)
    a1stg_dp_dblop <= i_a1stg_dp_dblop_q
    i_a1stg_dp_dblop_si <= lit(0, width: 13)
    i_a1stg_dp_dblopa_din <= inq_op[1].replicate(13)
    a1stg_dp_dblopa <= i_a1stg_dp_dblopa_q
    i_a1stg_dp_dblopa_si <= lit(0, width: 13)
    i_a1stg_op_7_din <= inq_op_7.replicate(4)
    a1stg_op_7_0 <= i_a1stg_op_7_q[0]
    a1stg_op_7 <= i_a1stg_op_7_q[3..1]
    i_a1stg_op_7_si <= lit(0, width: 4)
    a1stg_expadd3_in1 <= i_a1stg_expadd3_in1_q
    i_a1stg_expadd3_in1_si <= lit(0, width: 11)
    a1stg_expadd3_in2 <= i_a1stg_expadd3_in2_q
    i_a1stg_expadd3_in2_si <= lit(0, width: 11)
    i_a2stg_exp_din <= a2stg_exp_in[11..0]
    a2stg_exp <= i_a2stg_exp_q
    i_a2stg_exp_si <= lit(0, width: 12)
    a2stg_expa <= i_a2stg_expa_q
    i_a2stg_expa_si <= lit(0, width: 13)
    a2stg_expadd_in2 <= i_a2stg_expadd2_in2_q
    i_a2stg_expadd2_in2_si <= lit(0, width: 13)
    a3stg_exp <= i_a3stg_exp_q
    i_a3stg_exp_si <= lit(0, width: 13)
    a4stg_exp_pre1 <= i_a4stg_exp_pre1_q
    i_a4stg_exp_pre1_si <= lit(0, width: 13)
    a4stg_exp_pre3 <= i_a4stg_exp_pre3_q
    i_a4stg_exp_pre3_si <= lit(0, width: 13)
    a4stg_exp_pre2 <= i_a4stg_exp_pre2_q
    i_a4stg_exp_pre2_si <= lit(0, width: 13)
    a4stg_exp_pre4 <= i_a4stg_exp_pre4_q
    i_a4stg_exp_pre4_si <= lit(0, width: 13)
    a4stg_exp2 <= i_a4stg_exp2_q
    i_a4stg_exp2_si <= lit(0, width: 13)
    add_exp_out1 <= i_add_exp_out1_q
    i_add_exp_out1_si <= lit(0, width: 11)
    add_exp_out2 <= i_add_exp_out2_q
    i_add_exp_out2_si <= lit(0, width: 11)
    add_exp_out3 <= i_add_exp_out3_q
    i_add_exp_out3_si <= lit(0, width: 11)
    i_add_exp_out4_din <= a4stg_rndadd_cout.replicate(11)
    add_exp_out4 <= i_add_exp_out4_q
    i_add_exp_out4_si <= lit(0, width: 11)
    so <= lit(0, width: 1)
  end
end
