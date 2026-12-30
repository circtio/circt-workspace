# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_mul_exp_dp.v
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

# design/sys/iop/fpu/rtl/fpu_mul_exp_dp.v:28 (fixed configuration)
class FpuMulExpDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_mul_exp_dp"
  end

  input :inq_in1, width: 11
  input :inq_in2, width: 11
  input :m6stg_step
  input :m1stg_dblop
  input :m1stg_sngop
  input :m2stg_exp_expadd
  input :m2stg_exp_0bff
  input :m2stg_exp_017f
  input :m2stg_exp_04ff
  input :m2stg_exp_zero
  input :m1stg_fsmuld
  input :m2stg_fmuld
  input :m2stg_fmuls
  input :m2stg_fsmuld
  input :m3stg_ld0_inv, width: 7
  input :m5stg_fracadd_cout
  input :mul_exp_out_exp_plus1
  input :mul_exp_out_exp
  input :m5stg_in_of
  input :m5stg_fmuld
  input :m5stg_to_0_inv
  input :m4stg_shl_54
  input :m4stg_shl_55
  input :m4stg_inc_exp_54
  input :m4stg_inc_exp_55
  input :m4stg_inc_exp_105
  input :fmul_clken_l
  input :rclk
  output :m3stg_exp, width: 13
  output :m3stg_expadd_eq_0
  output :m3stg_expadd_lte_0_inv
  output :m4stg_exp, width: 13
  output :m5stg_exp, width: 13
  output :mul_exp_out, width: 11
  input :se
  input :si
  output :so

  wire :m1stg_exp_in1, width: 11
  wire :m1stg_exp_in2, width: 11
  wire :m1stg_expadd_in1, width: 13
  wire :m1stg_expadd_in2, width: 13
  wire :m1stg_expadd, width: 13
  wire :m2stg_exp_in, width: 13
  wire :m2stg_exp, width: 13
  wire :m2stg_expadd_in2, width: 13
  wire :m2stg_expadd, width: 13
  wire :m3astg_exp, width: 13
  wire :m3bstg_exp, width: 13
  wire :m3stg_expa, width: 13
  wire :m3stg_expadd, width: 13
  wire :m4stg_exp_in, width: 13
  wire :m4stg_exp_plus1, width: 13
  wire :m5stg_exp_pre1_in, width: 13
  wire :m5stg_exp_pre1, width: 13
  wire :m5stg_exp_pre2_in, width: 13
  wire :m5stg_exp_pre2, width: 13
  wire :m5stg_exp_pre3_in, width: 13
  wire :m5stg_exp_pre3, width: 13
  wire :m5stg_expa, width: 13
  wire :m5stg_exp_plus1, width: 13
  wire :mul_exp_out_in, width: 11
  wire :se_l
  wire :clk
  wire :m5stg_shl_55
  wire :m5stg_shl_54
  wire :m5stg_inc_exp_54
  wire :m5stg_inc_exp_55
  wire :m5stg_inc_exp_105
  wire :i_m1stg_exp_in1_q, width: 11
  wire :i_m1stg_exp_in1_si, width: 11
  wire :i_m1stg_exp_in2_q, width: 11
  wire :i_m1stg_exp_in2_si, width: 11
  wire :i_m2stg_exp_q, width: 13
  wire :i_m2stg_exp_si, width: 13
  wire :i_m3astg_exp_q, width: 13
  wire :i_m3astg_exp_si, width: 13
  wire :i_m3bstg_exp_q, width: 13
  wire :i_m3bstg_exp_si, width: 13
  wire :i_m3stg_exp_q, width: 13
  wire :i_m3stg_exp_si, width: 13
  wire :i_m3stg_expa_q, width: 13
  wire :i_m3stg_expa_si, width: 13
  wire :i_m4stg_exp_q, width: 13
  wire :i_m4stg_exp_si, width: 13
  wire :i_m5stg_exp_pre1_q, width: 13
  wire :i_m5stg_exp_pre1_si, width: 13
  wire :i_m5stg_exp_pre2_q, width: 13
  wire :i_m5stg_exp_pre2_si, width: 13
  wire :i_m5stg_exp_pre3_q, width: 13
  wire :i_m5stg_exp_pre3_si, width: 13
  wire :i_m5stg_inc_exp_din, width: 5
  wire :i_m5stg_inc_exp_q, width: 5
  wire :i_m5stg_inc_exp_si, width: 5
  wire :i_mul_exp_out_q, width: 11
  wire :i_mul_exp_out_si, width: 11

  instance :ckbuf_mul_exp_dp, ClkenBuf
  port [:ckbuf_mul_exp_dp, :clk] => :clk
  port :rclk => [:ckbuf_mul_exp_dp, :rclk]
  port :fmul_clken_l => [:ckbuf_mul_exp_dp, :enb_l]
  port :se_l => [:ckbuf_mul_exp_dp, :tmb_l]

  instance :i_m1stg_exp_in1, DffeS311, SIZE: 11
  port :inq_in1 => [:i_m1stg_exp_in1, :din]
  port :m6stg_step => [:i_m1stg_exp_in1, :en]
  port :clk => [:i_m1stg_exp_in1, :clk]
  port [:i_m1stg_exp_in1, :q] => :i_m1stg_exp_in1_q
  port :se => [:i_m1stg_exp_in1, :se]
  port :i_m1stg_exp_in1_si => [:i_m1stg_exp_in1, :si]

  instance :i_m1stg_exp_in2, DffeS311, SIZE: 11
  port :inq_in2 => [:i_m1stg_exp_in2, :din]
  port :m6stg_step => [:i_m1stg_exp_in2, :en]
  port :clk => [:i_m1stg_exp_in2, :clk]
  port [:i_m1stg_exp_in2, :q] => :i_m1stg_exp_in2_q
  port :se => [:i_m1stg_exp_in2, :se]
  port :i_m1stg_exp_in2_si => [:i_m1stg_exp_in2, :si]

  instance :i_m2stg_exp, DffeS406, SIZE: 13
  port :m2stg_exp_in => [:i_m2stg_exp, :din]
  port :m6stg_step => [:i_m2stg_exp, :en]
  port :clk => [:i_m2stg_exp, :clk]
  port [:i_m2stg_exp, :q] => :i_m2stg_exp_q
  port :se => [:i_m2stg_exp, :se]
  port :i_m2stg_exp_si => [:i_m2stg_exp, :si]

  instance :i_m3astg_exp, DffeS406, SIZE: 13
  port :m2stg_expadd => [:i_m3astg_exp, :din]
  port :m6stg_step => [:i_m3astg_exp, :en]
  port :clk => [:i_m3astg_exp, :clk]
  port [:i_m3astg_exp, :q] => :i_m3astg_exp_q
  port :se => [:i_m3astg_exp, :se]
  port :i_m3astg_exp_si => [:i_m3astg_exp, :si]

  instance :i_m3bstg_exp, DffeS406, SIZE: 13
  port :m3astg_exp => [:i_m3bstg_exp, :din]
  port :m6stg_step => [:i_m3bstg_exp, :en]
  port :clk => [:i_m3bstg_exp, :clk]
  port [:i_m3bstg_exp, :q] => :i_m3bstg_exp_q
  port :se => [:i_m3bstg_exp, :se]
  port :i_m3bstg_exp_si => [:i_m3bstg_exp, :si]

  instance :i_m3stg_exp, DffeS406, SIZE: 13
  port :m3bstg_exp => [:i_m3stg_exp, :din]
  port :m6stg_step => [:i_m3stg_exp, :en]
  port :clk => [:i_m3stg_exp, :clk]
  port [:i_m3stg_exp, :q] => :i_m3stg_exp_q
  port :se => [:i_m3stg_exp, :se]
  port :i_m3stg_exp_si => [:i_m3stg_exp, :si]

  instance :i_m3stg_expa, DffeS406, SIZE: 13
  port :m3bstg_exp => [:i_m3stg_expa, :din]
  port :m6stg_step => [:i_m3stg_expa, :en]
  port :clk => [:i_m3stg_expa, :clk]
  port [:i_m3stg_expa, :q] => :i_m3stg_expa_q
  port :se => [:i_m3stg_expa, :se]
  port :i_m3stg_expa_si => [:i_m3stg_expa, :si]

  instance :i_m4stg_exp, DffeS406, SIZE: 13
  port :m4stg_exp_in => [:i_m4stg_exp, :din]
  port :m6stg_step => [:i_m4stg_exp, :en]
  port :clk => [:i_m4stg_exp, :clk]
  port [:i_m4stg_exp, :q] => :i_m4stg_exp_q
  port :se => [:i_m4stg_exp, :se]
  port :i_m4stg_exp_si => [:i_m4stg_exp, :si]

  instance :i_m5stg_exp_pre1, DffS7, SIZE: 13
  port :m5stg_exp_pre1_in => [:i_m5stg_exp_pre1, :din]
  port :clk => [:i_m5stg_exp_pre1, :clk]
  port [:i_m5stg_exp_pre1, :q] => :i_m5stg_exp_pre1_q
  port :se => [:i_m5stg_exp_pre1, :se]
  port :i_m5stg_exp_pre1_si => [:i_m5stg_exp_pre1, :si]

  instance :i_m5stg_exp_pre2, DffS7, SIZE: 13
  port :m5stg_exp_pre2_in => [:i_m5stg_exp_pre2, :din]
  port :clk => [:i_m5stg_exp_pre2, :clk]
  port [:i_m5stg_exp_pre2, :q] => :i_m5stg_exp_pre2_q
  port :se => [:i_m5stg_exp_pre2, :se]
  port :i_m5stg_exp_pre2_si => [:i_m5stg_exp_pre2, :si]

  instance :i_m5stg_exp_pre3, DffS7, SIZE: 13
  port :m5stg_exp_pre3_in => [:i_m5stg_exp_pre3, :din]
  port :clk => [:i_m5stg_exp_pre3, :clk]
  port [:i_m5stg_exp_pre3, :q] => :i_m5stg_exp_pre3_q
  port :se => [:i_m5stg_exp_pre3, :se]
  port :i_m5stg_exp_pre3_si => [:i_m5stg_exp_pre3, :si]

  instance :i_m5stg_inc_exp, DffS101, SIZE: 5
  port :i_m5stg_inc_exp_din => [:i_m5stg_inc_exp, :din]
  port :clk => [:i_m5stg_inc_exp, :clk]
  port [:i_m5stg_inc_exp, :q] => :i_m5stg_inc_exp_q
  port :se => [:i_m5stg_inc_exp, :se]
  port :i_m5stg_inc_exp_si => [:i_m5stg_inc_exp, :si]

  instance :i_mul_exp_out, DffeS311, SIZE: 11
  port :mul_exp_out_in => [:i_mul_exp_out, :din]
  port :m6stg_step => [:i_mul_exp_out, :en]
  port :clk => [:i_mul_exp_out, :clk]
  port [:i_mul_exp_out, :q] => :i_mul_exp_out_q
  port :se => [:i_mul_exp_out, :se]
  port :i_mul_exp_out_si => [:i_mul_exp_out, :si]

  behavior do
    se_l <= (~se)
    m1stg_expadd_in1 <= ((m1stg_dblop.replicate(13) & cat(lit(0, width: 2), m1stg_exp_in1)) | (m1stg_sngop.replicate(13) & cat(lit(0, width: 5), m1stg_exp_in1[10..3])))
    m1stg_expadd_in2 <= ((m1stg_dblop.replicate(13) & cat(lit(0, width: 2), m1stg_exp_in2)) | (m1stg_sngop.replicate(13) & cat(lit(0, width: 5), m1stg_exp_in2[10..3])))
    m1stg_expadd <= ((m1stg_expadd_in1 + m1stg_expadd_in2).resize(13) + lit(1, width: 13)).resize(13)
    _m2stg_exp_in_1 = ((m2stg_exp_expadd.replicate(13) & m1stg_expadd) | (m2stg_exp_0bff.replicate(13) & lit(0xbff, width: 13)))
    _m2stg_exp_in_2 = ((_m2stg_exp_in_1 | (m2stg_exp_017f.replicate(13) & lit(0x17f, width: 13))) | (m2stg_exp_04ff.replicate(13) & lit(0x4ff, width: 13)))
    m2stg_exp_in <= (_m2stg_exp_in_2 | (m2stg_exp_zero.replicate(13) & cat(m1stg_fsmuld.replicate(3), lit(0, width: 10))))
    _m2stg_expadd_in2_3 = ((m2stg_fmuld.replicate(13) & lit(0x1c00, width: 13)) | (m2stg_fmuls.replicate(13) & lit(0x1f80, width: 13)))
    m2stg_expadd_in2 <= (_m2stg_expadd_in2_3 | (m2stg_fsmuld.replicate(13) & lit(0x300, width: 13)))
    m2stg_expadd <= (m2stg_exp + m2stg_expadd_in2).resize(13)
    m3stg_expadd <= ((m3stg_expa + cat(lit(63, width: 6), m3stg_ld0_inv)).resize(13) + lit(1, width: 13)).resize(13)
    m3stg_expadd_eq_0 <= reduce_and((m3stg_exp ^ cat(lit(63, width: 6), m3stg_ld0_inv)))
    m3stg_expadd_lte_0_inv <= (~(m3stg_expadd[12] | m3stg_expadd_eq_0))
    m4stg_exp_in <= (m3stg_expadd & (~m3stg_expadd[12]).replicate(13))
    m4stg_exp_plus1 <= (m4stg_exp + lit(1, width: 13)).resize(13)
    m5stg_exp_pre1_in <= (m6stg_step.replicate(13) & m4stg_exp_plus1)
    m5stg_exp_pre2_in <= (m6stg_step.replicate(13) & m4stg_exp)
    m5stg_exp_pre3_in <= (~((~m6stg_step).replicate(13) & m5stg_expa))
    _m5stg_exp_4 = (((m5stg_shl_54 & m5stg_inc_exp_54) | (m5stg_shl_55 & m5stg_inc_exp_55)) | m5stg_inc_exp_105).replicate(13)
    m5stg_exp <= (((_m5stg_exp_4 & m5stg_exp_pre1) | ((~_m5stg_exp_4) & m5stg_exp_pre2)) | (~m5stg_exp_pre3))
    m5stg_expa <= m5stg_exp
    m5stg_exp_plus1 <= (m5stg_expa + lit(1, width: 13)).resize(13)
    _mul_exp_out_in_5 = (((mul_exp_out_exp_plus1 & m5stg_fracadd_cout).replicate(11) & m5stg_exp_plus1[10..0]) | (mul_exp_out_exp.replicate(11) & m5stg_expa[10..0]))
    _mul_exp_out_in_6 = (_mul_exp_out_in_5 | (((~m5stg_fracadd_cout) & (~m5stg_in_of)).replicate(11) & m5stg_expa[10..0]))
    mul_exp_out_in <= (_mul_exp_out_in_6 | (m5stg_in_of.replicate(11) & cat(m5stg_fmuld.replicate(3), lit(127, width: 7), m5stg_to_0_inv)))
    m1stg_exp_in1 <= i_m1stg_exp_in1_q
    i_m1stg_exp_in1_si <= lit(0, width: 11)
    m1stg_exp_in2 <= i_m1stg_exp_in2_q
    i_m1stg_exp_in2_si <= lit(0, width: 11)
    m2stg_exp <= i_m2stg_exp_q
    i_m2stg_exp_si <= lit(0, width: 13)
    m3astg_exp <= i_m3astg_exp_q
    i_m3astg_exp_si <= lit(0, width: 13)
    m3bstg_exp <= i_m3bstg_exp_q
    i_m3bstg_exp_si <= lit(0, width: 13)
    m3stg_exp <= i_m3stg_exp_q
    i_m3stg_exp_si <= lit(0, width: 13)
    m3stg_expa <= i_m3stg_expa_q
    i_m3stg_expa_si <= lit(0, width: 13)
    m4stg_exp <= i_m4stg_exp_q
    i_m4stg_exp_si <= lit(0, width: 13)
    m5stg_exp_pre1 <= i_m5stg_exp_pre1_q
    i_m5stg_exp_pre1_si <= lit(0, width: 13)
    m5stg_exp_pre2 <= i_m5stg_exp_pre2_q
    i_m5stg_exp_pre2_si <= lit(0, width: 13)
    m5stg_exp_pre3 <= i_m5stg_exp_pre3_q
    i_m5stg_exp_pre3_si <= lit(0, width: 13)
    i_m5stg_inc_exp_din <= cat(m4stg_shl_55, m4stg_shl_54, m4stg_inc_exp_54, m4stg_inc_exp_55, m4stg_inc_exp_105)
    m5stg_inc_exp_105 <= i_m5stg_inc_exp_q[0]
    m5stg_inc_exp_55 <= i_m5stg_inc_exp_q[1]
    m5stg_inc_exp_54 <= i_m5stg_inc_exp_q[2]
    m5stg_shl_54 <= i_m5stg_inc_exp_q[3]
    m5stg_shl_55 <= i_m5stg_inc_exp_q[4]
    i_m5stg_inc_exp_si <= lit(0, width: 5)
    mul_exp_out <= i_mul_exp_out_q
    i_mul_exp_out_si <= lit(0, width: 11)
    so <= lit(0, width: 1)
  end
end
