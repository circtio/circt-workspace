# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_mul_frac_dp.v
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

# design/sys/iop/fpu/rtl/fpu_mul_frac_dp.v:28 (fixed configuration)
class FpuMulFracDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_mul_frac_dp"
  end

  input :inq_in1, width: 55
  input :inq_in2, width: 55
  input :m6stg_step
  input :m2stg_frac1_dbl_norm
  input :m2stg_frac1_dbl_dnrm
  input :m2stg_frac1_sng_norm
  input :m2stg_frac1_sng_dnrm
  input :m2stg_frac1_inf
  input :m1stg_snan_dbl_in1
  input :m1stg_snan_sng_in1
  input :m2stg_frac2_dbl_norm
  input :m2stg_frac2_dbl_dnrm
  input :m2stg_frac2_sng_norm
  input :m2stg_frac2_sng_dnrm
  input :m2stg_frac2_inf
  input :m1stg_snan_dbl_in2
  input :m1stg_snan_sng_in2
  input :m1stg_inf_zero_in
  input :m1stg_inf_zero_in_dbl
  input :m1stg_dblop
  input :m1stg_dblop_inv
  input :m4stg_frac, width: 106
  input :m4stg_sh_cnt_in, width: 6
  input :m3bstg_ld0_inv, width: 7
  input :m4stg_left_shift_step
  input :m4stg_right_shift_step
  input :m5stg_fmuls
  input :m5stg_fmulda
  input :mul_frac_out_fracadd
  input :mul_frac_out_frac
  input :m5stg_in_of
  input :m5stg_to_0
  input :fmul_clken_l
  input :rclk
  output :m2stg_frac1_array_in, width: 53
  output :m2stg_frac2_array_in, width: 53
  output :m1stg_ld0_1, width: 6
  output :m1stg_ld0_2, width: 6
  output :m4stg_frac_105
  output :m3stg_ld0_inv, width: 7
  output :m4stg_shl_54
  output :m4stg_shl_55
  output :m5stg_frac_32_0, width: 33
  output :m5stg_frac_dbl_nx
  output :m5stg_frac_sng_nx
  output :m5stg_frac_neq_0
  output :m5stg_fracadd_cout
  output :mul_frac_out, width: 52
  input :se
  input :si
  output :so

  wire :mul_frac_in1, width: 55
  wire :mul_frac_in2, width: 55
  wire :m2stg_frac1_in, width: 53
  wire :m2stg_frac2_in, width: 53
  wire :m1stg_ld0_1_din, width: 53
  wire :m1stg_ld0_2_din, width: 53
  wire :m4stg_sh_cnt_5, width: 6
  wire :m4stg_sh_cnt_4, width: 6
  wire :m4stg_sh_cnt, width: 6
  wire :m4stg_shl_tmp, width: 106
  wire :m4stg_shl, width: 56
  wire :m4stg_shr_tmp, width: 169
  wire :m4stg_shr, width: 56
  wire :m5stg_frac_pre1_in, width: 55
  wire :m5stg_frac_pre1, width: 55
  wire :m5stg_frac_pre2_in, width: 55
  wire :m5stg_frac_pre2, width: 55
  wire :m5stg_frac_pre3_in, width: 55
  wire :m5stg_frac_pre3, width: 55
  wire :m5stg_frac_pre4_in, width: 55
  wire :m5stg_frac_pre4, width: 55
  wire :m5stg_frac_54_33, width: 22
  wire :m5stg_fraca, width: 52
  wire :m5stg_fracb, width: 55
  wire :m5stg_fracadd_tmp, width: 53
  wire :m5stg_fracadd, width: 52
  wire :mul_frac_out_in, width: 52
  wire :mstg_xtra_regs, width: 31
  wire :se_l
  wire :clk
  wire :i_mul_frac_in1_q, width: 55
  wire :i_mul_frac_in1_si, width: 55
  wire :i_mul_frac_in2_q, width: 55
  wire :i_mul_frac_in2_si, width: 55
  wire :i_m1stg_ld0_1_lead0, width: 6
  wire :i_m1stg_ld0_2_lead0, width: 6
  wire :i_mstg_xtra_regs_din, width: 56
  wire :i_mstg_xtra_regs_q, width: 56
  wire :i_mstg_xtra_regs_si, width: 56
  wire :i_m5stg_frac_pre1_q, width: 55
  wire :i_m5stg_frac_pre1_si, width: 55
  wire :i_m5stg_frac_pre2_q, width: 55
  wire :i_m5stg_frac_pre2_si, width: 55
  wire :i_m5stg_frac_pre3_q, width: 55
  wire :i_m5stg_frac_pre3_si, width: 55
  wire :i_m5stg_frac_pre4_q, width: 55
  wire :i_m5stg_frac_pre4_si, width: 55
  wire :i_mul_frac_out_q, width: 52
  wire :i_mul_frac_out_si, width: 52

  instance :ckbuf_mul_frac_dp, ClkenBuf
  port [:ckbuf_mul_frac_dp, :clk] => :clk
  port :rclk => [:ckbuf_mul_frac_dp, :rclk]
  port :fmul_clken_l => [:ckbuf_mul_frac_dp, :enb_l]
  port :se_l => [:ckbuf_mul_frac_dp, :tmb_l]

  instance :i_mul_frac_in1, DffeS408, SIZE: 55
  port :inq_in1 => [:i_mul_frac_in1, :din]
  port :m6stg_step => [:i_mul_frac_in1, :en]
  port :clk => [:i_mul_frac_in1, :clk]
  port [:i_mul_frac_in1, :q] => :i_mul_frac_in1_q
  port :se => [:i_mul_frac_in1, :se]
  port :i_mul_frac_in1_si => [:i_mul_frac_in1, :si]

  instance :i_mul_frac_in2, DffeS408, SIZE: 55
  port :inq_in2 => [:i_mul_frac_in2, :din]
  port :m6stg_step => [:i_mul_frac_in2, :en]
  port :clk => [:i_mul_frac_in2, :clk]
  port [:i_mul_frac_in2, :q] => :i_mul_frac_in2_q
  port :se => [:i_mul_frac_in2, :se]
  port :i_mul_frac_in2_si => [:i_mul_frac_in2, :si]

  instance :i_m1stg_ld0_1, FpuCntLead053b
  port :m1stg_ld0_1_din => [:i_m1stg_ld0_1, :din]
  port [:i_m1stg_ld0_1, :lead0] => :i_m1stg_ld0_1_lead0

  instance :i_m1stg_ld0_2, FpuCntLead053b
  port :m1stg_ld0_2_din => [:i_m1stg_ld0_2, :din]
  port [:i_m1stg_ld0_2, :lead0] => :i_m1stg_ld0_2_lead0

  instance :i_mstg_xtra_regs, DffeS412, SIZE: 56
  port :i_mstg_xtra_regs_din => [:i_mstg_xtra_regs, :din]
  port :m6stg_step => [:i_mstg_xtra_regs, :en]
  port :clk => [:i_mstg_xtra_regs, :clk]
  port [:i_mstg_xtra_regs, :q] => :i_mstg_xtra_regs_q
  port :se => [:i_mstg_xtra_regs, :se]
  port :i_mstg_xtra_regs_si => [:i_mstg_xtra_regs, :si]

  instance :i_m5stg_frac_pre1, DffS413, SIZE: 55
  port :m5stg_frac_pre1_in => [:i_m5stg_frac_pre1, :din]
  port :clk => [:i_m5stg_frac_pre1, :clk]
  port [:i_m5stg_frac_pre1, :q] => :i_m5stg_frac_pre1_q
  port :se => [:i_m5stg_frac_pre1, :se]
  port :i_m5stg_frac_pre1_si => [:i_m5stg_frac_pre1, :si]

  instance :i_m5stg_frac_pre2, DffS413, SIZE: 55
  port :m5stg_frac_pre2_in => [:i_m5stg_frac_pre2, :din]
  port :clk => [:i_m5stg_frac_pre2, :clk]
  port [:i_m5stg_frac_pre2, :q] => :i_m5stg_frac_pre2_q
  port :se => [:i_m5stg_frac_pre2, :se]
  port :i_m5stg_frac_pre2_si => [:i_m5stg_frac_pre2, :si]

  instance :i_m5stg_frac_pre3, DffS413, SIZE: 55
  port :m5stg_frac_pre3_in => [:i_m5stg_frac_pre3, :din]
  port :clk => [:i_m5stg_frac_pre3, :clk]
  port [:i_m5stg_frac_pre3, :q] => :i_m5stg_frac_pre3_q
  port :se => [:i_m5stg_frac_pre3, :se]
  port :i_m5stg_frac_pre3_si => [:i_m5stg_frac_pre3, :si]

  instance :i_m5stg_frac_pre4, DffS413, SIZE: 55
  port :m5stg_frac_pre4_in => [:i_m5stg_frac_pre4, :din]
  port :clk => [:i_m5stg_frac_pre4, :clk]
  port [:i_m5stg_frac_pre4, :q] => :i_m5stg_frac_pre4_q
  port :se => [:i_m5stg_frac_pre4, :se]
  port :i_m5stg_frac_pre4_si => [:i_m5stg_frac_pre4, :si]

  instance :i_mul_frac_out, DffeS414, SIZE: 52
  port :mul_frac_out_in => [:i_mul_frac_out, :din]
  port :m6stg_step => [:i_mul_frac_out, :en]
  port :clk => [:i_mul_frac_out, :clk]
  port [:i_mul_frac_out, :q] => :i_mul_frac_out_q
  port :se => [:i_mul_frac_out, :se]
  port :i_mul_frac_out_si => [:i_mul_frac_out, :si]

  behavior do
    se_l <= (~se)
    _m2stg_frac1_in_1 = (m2stg_frac1_dbl_norm.replicate(53) & cat(lit(1, width: 1), (mul_frac_in1[51] | m1stg_snan_dbl_in1), mul_frac_in1[50..0]))
    _m2stg_frac1_in_2 = (_m2stg_frac1_in_1 | (m2stg_frac1_dbl_dnrm.replicate(53) & cat(mul_frac_in1[51..0], lit(0, width: 1))))
    _m2stg_frac1_in_3 = cat(
      lit(1, width: 1), (mul_frac_in1[54] | m1stg_snan_sng_in1), mul_frac_in1[53..32],
      lit(0, width: 29)
    )
    _m2stg_frac1_in_4 = ((_m2stg_frac1_in_2 | (m2stg_frac1_sng_norm.replicate(53) & _m2stg_frac1_in_3)) | (m2stg_frac1_sng_dnrm.replicate(53) & cat(mul_frac_in1[54..32], lit(0, width: 30))))
    m2stg_frac1_in <= (_m2stg_frac1_in_4 | (m2stg_frac1_inf.replicate(53) & lit(0x10000000000000, width: 53)))
    m2stg_frac1_array_in <= (~m2stg_frac1_in)
    _m2stg_frac2_in_5 = (m2stg_frac2_dbl_norm.replicate(53) & cat(lit(1, width: 1), (mul_frac_in2[51] | m1stg_snan_dbl_in2), mul_frac_in2[50..0]))
    _m2stg_frac2_in_6 = (_m2stg_frac2_in_5 | (m2stg_frac2_dbl_dnrm.replicate(53) & cat(mul_frac_in2[51..0], lit(0, width: 1))))
    _m2stg_frac2_in_7 = cat(
      lit(1, width: 1), (mul_frac_in2[54] | m1stg_snan_sng_in2), mul_frac_in2[53..32],
      lit(0, width: 29)
    )
    _m2stg_frac2_in_8 = ((_m2stg_frac2_in_6 | (m2stg_frac2_sng_norm.replicate(53) & _m2stg_frac2_in_7)) | (m2stg_frac2_sng_dnrm.replicate(53) & cat(mul_frac_in2[54..32], lit(0, width: 30))))
    _m2stg_frac2_in_9 = (m2stg_frac2_inf.replicate(53) & cat(lit(1, width: 1), m1stg_inf_zero_in.replicate(23), m1stg_inf_zero_in_dbl.replicate(29)))
    m2stg_frac2_in <= (_m2stg_frac2_in_8 | _m2stg_frac2_in_9)
    m2stg_frac2_array_in <= m2stg_frac2_in
    m1stg_ld0_1_din <= ((m1stg_dblop_inv.replicate(53) & cat(mul_frac_in1[54..32], lit(0, width: 30))) | (m1stg_dblop.replicate(53) & cat(mul_frac_in1[51..0], lit(0, width: 1))))
    m1stg_ld0_2_din <= ((m1stg_dblop_inv.replicate(53) & cat(mul_frac_in2[54..32], lit(0, width: 30))) | (m1stg_dblop.replicate(53) & cat(mul_frac_in2[51..0], lit(0, width: 1))))
    m4stg_frac_105 <= m4stg_frac[105]
    m4stg_shl_tmp <= (m4stg_frac << cat(m4stg_sh_cnt_5[0], m4stg_sh_cnt[4..0]))
    m4stg_shl <= cat(m4stg_shl_tmp[105..51], reduce_or(m4stg_shl_tmp[50..0]))
    m4stg_shl_54 <= m4stg_shl[54]
    m4stg_shl_55 <= m4stg_shl[55]
    m4stg_shr_tmp <= (cat(m4stg_frac, lit(0, width: 63)) >> m4stg_sh_cnt)
    m4stg_shr <= cat(m4stg_shr_tmp[168..114], reduce_or(m4stg_shr_tmp[113..0]))
    _m5stg_frac_pre1_in_10 = (((m4stg_left_shift_step & m4stg_shl[55]).replicate(55) & m4stg_shl[54..0]) | ((~m6stg_step).replicate(55) & m5stg_fracb))
    m5stg_frac_pre1_in <= (~_m5stg_frac_pre1_in_10)
    _m5stg_frac_pre2_in_11 = ((m4stg_left_shift_step & (~m4stg_shl[55])).replicate(55) & cat(m4stg_shl[53..0], lit(0, width: 1)))
    m5stg_frac_pre2_in <= (~_m5stg_frac_pre2_in_11)
    m5stg_frac_pre3_in <= (~((m4stg_right_shift_step & m4stg_shr[55]).replicate(55) & m4stg_shr[54..0]))
    _m5stg_frac_pre4_in_12 = ((m4stg_right_shift_step & (~m4stg_shr[55])).replicate(55) & cat(m4stg_shr[53..0], lit(0, width: 1)))
    m5stg_frac_pre4_in <= (~_m5stg_frac_pre4_in_12)
    m5stg_frac_32_0 <= (~(((m5stg_frac_pre1 & m5stg_frac_pre2) & m5stg_frac_pre3) & m5stg_frac_pre4))[32..0]
    m5stg_frac_54_33 <= (~(((m5stg_frac_pre1 & m5stg_frac_pre2) & m5stg_frac_pre3) & m5stg_frac_pre4))[54..33]
    m5stg_fraca <= cat(m5stg_frac_54_33, m5stg_frac_32_0[32..3])
    m5stg_fracb <= cat(m5stg_frac_54_33, m5stg_frac_32_0)
    m5stg_frac_dbl_nx <= reduce_or(m5stg_fracb[2..0])
    m5stg_frac_sng_nx <= (m5stg_frac_dbl_nx | reduce_or(m5stg_fracb[31..3]))
    m5stg_frac_neq_0 <= (m5stg_frac_sng_nx | reduce_or(m5stg_fracb[54..32]))
    m5stg_fracadd_tmp <= (cat(lit(0, width: 1), m5stg_fraca) + cat(lit(0, width: 23), m5stg_fmuls, lit(0, width: 28), m5stg_fmulda)).resize(53)
    m5stg_fracadd_cout <= m5stg_fracadd_tmp[52]
    m5stg_fracadd <= m5stg_fracadd_tmp[51..0]
    _mul_frac_out_in_13 = ((mul_frac_out_fracadd.replicate(52) & m5stg_fracadd) | (mul_frac_out_frac.replicate(52) & m5stg_fracb[54..3]))
    mul_frac_out_in <= (_mul_frac_out_in_13 | (m5stg_in_of.replicate(52) & m5stg_to_0.replicate(52)))
    mul_frac_in1 <= i_mul_frac_in1_q
    i_mul_frac_in1_si <= lit(0, width: 55)
    mul_frac_in2 <= i_mul_frac_in2_q
    i_mul_frac_in2_si <= lit(0, width: 55)
    m1stg_ld0_1 <= i_m1stg_ld0_1_lead0
    m1stg_ld0_2 <= i_m1stg_ld0_2_lead0
    i_mstg_xtra_regs_din <= cat(
      m4stg_sh_cnt_in[5].replicate(6), m4stg_sh_cnt_in[4].replicate(6), m4stg_sh_cnt_in,
      m3bstg_ld0_inv, lit(0, width: 31)
    )
    mstg_xtra_regs <= i_mstg_xtra_regs_q[30..0]
    m3stg_ld0_inv <= i_mstg_xtra_regs_q[37..31]
    m4stg_sh_cnt <= i_mstg_xtra_regs_q[43..38]
    m4stg_sh_cnt_4 <= i_mstg_xtra_regs_q[49..44]
    m4stg_sh_cnt_5 <= i_mstg_xtra_regs_q[55..50]
    i_mstg_xtra_regs_si <= lit(0, width: 56)
    m5stg_frac_pre1 <= i_m5stg_frac_pre1_q
    i_m5stg_frac_pre1_si <= lit(0, width: 55)
    m5stg_frac_pre2 <= i_m5stg_frac_pre2_q
    i_m5stg_frac_pre2_si <= lit(0, width: 55)
    m5stg_frac_pre3 <= i_m5stg_frac_pre3_q
    i_m5stg_frac_pre3_si <= lit(0, width: 55)
    m5stg_frac_pre4 <= i_m5stg_frac_pre4_q
    i_m5stg_frac_pre4_si <= lit(0, width: 55)
    mul_frac_out <= i_mul_frac_out_q
    i_mul_frac_out_si <= lit(0, width: 52)
    so <= lit(0, width: 1)
  end
end
