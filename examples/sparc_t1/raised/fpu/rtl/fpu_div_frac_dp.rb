# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_div_frac_dp.v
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

# design/sys/iop/fpu/rtl/fpu_div_frac_dp.v:29 (fixed configuration)
class FpuDivFracDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_div_frac_dp"
  end

  input :inq_in1, width: 55
  input :inq_in2, width: 55
  input :d1stg_step
  input :div_norm_frac_in1_dbl_norm
  input :div_norm_frac_in1_dbl_dnrm
  input :div_norm_frac_in1_sng_norm
  input :div_norm_frac_in1_sng_dnrm
  input :div_norm_frac_in2_dbl_norm
  input :div_norm_frac_in2_dbl_dnrm
  input :div_norm_frac_in2_sng_norm
  input :div_norm_frac_in2_sng_dnrm
  input :div_norm_inf
  input :div_norm_qnan
  input :d1stg_dblop
  input :div_norm_zero
  input :d1stg_snan_dbl_in1
  input :d1stg_snan_sng_in1
  input :d1stg_snan_dbl_in2
  input :d1stg_snan_sng_in2
  input :d3stg_fdiv
  input :d6stg_fdiv
  input :d6stg_fdivd
  input :d6stg_fdivs
  input :div_frac_add_in2_load
  input :d6stg_frac_out_shl1
  input :d6stg_frac_out_nosh
  input :d4stg_fdiv
  input :div_frac_add_in1_add
  input :div_frac_add_in1_load
  input :d5stg_fdivb
  input :div_frac_out_add_in1
  input :div_frac_out_add
  input :div_frac_out_shl1_dbl
  input :div_frac_out_shl1_sng
  input :div_frac_out_of
  input :d7stg_to_0
  input :div_frac_out_load
  input :fdiv_clken_l
  input :rclk
  output :div_shl_cnt, width: 6
  output :d6stg_frac_0
  output :d6stg_frac_1
  output :d6stg_frac_2
  output :d6stg_frac_29
  output :d6stg_frac_30
  output :d6stg_frac_31
  output :div_frac_add_in1_neq_0
  output :div_frac_add_52_inv
  output :div_frac_add_52_inva
  output :div_frac_out_54_53, width: 2
  output :div_frac_outa, width: 52
  input :se
  input :si
  output :so

  wire :div_frac_in1, width: 55
  wire :div_frac_in2, width: 55
  wire :div_norm_inv_in, width: 53
  wire :div_norm_inv, width: 53
  wire :div_norm, width: 53
  wire :div_lead0, width: 6
  wire :div_shl_cnta, width: 6
  wire :div_shl_data, width: 53
  wire :div_shl_tmp, width: 53
  wire :div_shl, width: 53
  wire :div_shl_save, width: 55
  wire :div_frac_add_in2_in, width: 55
  wire :div_frac_add_in2, width: 55
  wire :d6stg_frac, width: 54
  wire :div_frac_add_in1_in, width: 55
  wire :div_frac_add_in1, width: 55
  wire :div_frac_add_in1a, width: 55
  wire :div_frac_add, width: 55
  wire :div_frac_out_in, width: 55
  wire :div_frac_out, width: 55
  wire :se_l
  wire :clk
  wire :i_div_frac_in1_q, width: 55
  wire :i_div_frac_in1_si, width: 55
  wire :i_div_frac_in2_q, width: 55
  wire :i_div_frac_in2_si, width: 55
  wire :i_div_norm_inv_q, width: 53
  wire :i_div_norm_inv_si, width: 53
  wire :i_div_lead0_lead0, width: 6
  wire :i_dstg_xtra_regs_din, width: 12
  wire :i_dstg_xtra_regs_q, width: 12
  wire :i_dstg_xtra_regs_si, width: 12
  wire :i_div_shl_data_q, width: 53
  wire :i_div_shl_data_si, width: 53
  wire :i_div_shl_save_din, width: 55
  wire :i_div_shl_save_q, width: 55
  wire :i_div_shl_save_si, width: 55
  wire :i_div_frac_add_in2_q, width: 55
  wire :i_div_frac_add_in2_si, width: 55
  wire :i_div_frac_add_in1_q, width: 55
  wire :i_div_frac_add_in1_si, width: 55
  wire :i_div_frac_add_in1a_q, width: 55
  wire :i_div_frac_add_in1a_si, width: 55
  wire :i_div_frac_out_q, width: 55
  wire :i_div_frac_out_si, width: 55

  instance :ckbuf_div_frac_dp, ClkenBuf
  port [:ckbuf_div_frac_dp, :clk] => :clk
  port :rclk => [:ckbuf_div_frac_dp, :rclk]
  port :fdiv_clken_l => [:ckbuf_div_frac_dp, :enb_l]
  port :se_l => [:ckbuf_div_frac_dp, :tmb_l]

  instance :i_div_frac_in1, DffeS408, SIZE: 55
  port :inq_in1 => [:i_div_frac_in1, :din]
  port :d1stg_step => [:i_div_frac_in1, :en]
  port :clk => [:i_div_frac_in1, :clk]
  port [:i_div_frac_in1, :q] => :i_div_frac_in1_q
  port :se => [:i_div_frac_in1, :se]
  port :i_div_frac_in1_si => [:i_div_frac_in1, :si]

  instance :i_div_frac_in2, DffeS408, SIZE: 55
  port :inq_in2 => [:i_div_frac_in2, :din]
  port :d1stg_step => [:i_div_frac_in2, :en]
  port :clk => [:i_div_frac_in2, :clk]
  port [:i_div_frac_in2, :q] => :i_div_frac_in2_q
  port :se => [:i_div_frac_in2, :se]
  port :i_div_frac_in2_si => [:i_div_frac_in2, :si]

  instance :i_div_norm_inv, DffS423, SIZE: 53
  port :div_norm_inv_in => [:i_div_norm_inv, :din]
  port :clk => [:i_div_norm_inv, :clk]
  port [:i_div_norm_inv, :q] => :i_div_norm_inv_q
  port :se => [:i_div_norm_inv, :se]
  port :i_div_norm_inv_si => [:i_div_norm_inv, :si]

  instance :i_div_lead0, FpuCntLead053b
  port :div_norm => [:i_div_lead0, :din]
  port [:i_div_lead0, :lead0] => :i_div_lead0_lead0

  instance :i_dstg_xtra_regs, DffS6, SIZE: 12
  port :i_dstg_xtra_regs_din => [:i_dstg_xtra_regs, :din]
  port :clk => [:i_dstg_xtra_regs, :clk]
  port [:i_dstg_xtra_regs, :q] => :i_dstg_xtra_regs_q
  port :se => [:i_dstg_xtra_regs, :se]
  port :i_dstg_xtra_regs_si => [:i_dstg_xtra_regs, :si]

  instance :i_div_shl_data, DffS423, SIZE: 53
  port :div_norm => [:i_div_shl_data, :din]
  port :clk => [:i_div_shl_data, :clk]
  port [:i_div_shl_data, :q] => :i_div_shl_data_q
  port :se => [:i_div_shl_data, :se]
  port :i_div_shl_data_si => [:i_div_shl_data, :si]

  instance :i_div_shl_save, DffeS408, SIZE: 55
  port :i_div_shl_save_din => [:i_div_shl_save, :din]
  port :d3stg_fdiv => [:i_div_shl_save, :en]
  port :clk => [:i_div_shl_save, :clk]
  port [:i_div_shl_save, :q] => :i_div_shl_save_q
  port :se => [:i_div_shl_save, :se]
  port :i_div_shl_save_si => [:i_div_shl_save, :si]

  instance :i_div_frac_add_in2, DffeS408, SIZE: 55
  port :div_frac_add_in2_in => [:i_div_frac_add_in2, :din]
  port :div_frac_add_in2_load => [:i_div_frac_add_in2, :en]
  port :clk => [:i_div_frac_add_in2, :clk]
  port [:i_div_frac_add_in2, :q] => :i_div_frac_add_in2_q
  port :se => [:i_div_frac_add_in2, :se]
  port :i_div_frac_add_in2_si => [:i_div_frac_add_in2, :si]

  instance :i_div_frac_add_in1, DffeS408, SIZE: 55
  port :div_frac_add_in1_in => [:i_div_frac_add_in1, :din]
  port :div_frac_add_in1_load => [:i_div_frac_add_in1, :en]
  port :clk => [:i_div_frac_add_in1, :clk]
  port [:i_div_frac_add_in1, :q] => :i_div_frac_add_in1_q
  port :se => [:i_div_frac_add_in1, :se]
  port :i_div_frac_add_in1_si => [:i_div_frac_add_in1, :si]

  instance :i_div_frac_add_in1a, DffeS408, SIZE: 55
  port :div_frac_add_in1_in => [:i_div_frac_add_in1a, :din]
  port :div_frac_add_in1_load => [:i_div_frac_add_in1a, :en]
  port :clk => [:i_div_frac_add_in1a, :clk]
  port [:i_div_frac_add_in1a, :q] => :i_div_frac_add_in1a_q
  port :se => [:i_div_frac_add_in1a, :se]
  port :i_div_frac_add_in1a_si => [:i_div_frac_add_in1a, :si]

  instance :i_div_frac_out, DffeS408, SIZE: 55
  port :div_frac_out_in => [:i_div_frac_out, :din]
  port :div_frac_out_load => [:i_div_frac_out, :en]
  port :clk => [:i_div_frac_out, :clk]
  port [:i_div_frac_out, :q] => :i_div_frac_out_q
  port :se => [:i_div_frac_out, :se]
  port :i_div_frac_out_si => [:i_div_frac_out, :si]

  behavior do
    se_l <= (~se)
    _div_norm_inv_in_1 = (div_norm_frac_in1_dbl_norm.replicate(53) & cat(lit(1, width: 1), (div_frac_in1[51] | d1stg_snan_dbl_in1), div_frac_in1[50..0]))
    _div_norm_inv_in_2 = (_div_norm_inv_in_1 | (div_norm_frac_in1_dbl_dnrm.replicate(53) & cat(div_frac_in1[51..0], lit(0, width: 1))))
    _div_norm_inv_in_3 = cat(
      lit(1, width: 1), (div_frac_in1[54] | d1stg_snan_sng_in1), div_frac_in1[53..32],
      lit(0, width: 29)
    )
    _div_norm_inv_in_4 = ((_div_norm_inv_in_2 | (div_norm_frac_in1_sng_norm.replicate(53) & _div_norm_inv_in_3)) | (div_norm_frac_in1_sng_dnrm.replicate(53) & cat(div_frac_in1[54..32], lit(0, width: 30))))
    _div_norm_inv_in_5 = (div_norm_frac_in2_dbl_norm.replicate(53) & cat(lit(1, width: 1), (div_frac_in2[51] | d1stg_snan_dbl_in2), div_frac_in2[50..0]))
    _div_norm_inv_in_6 = ((_div_norm_inv_in_4 | _div_norm_inv_in_5) | (div_norm_frac_in2_dbl_dnrm.replicate(53) & cat(div_frac_in2[51..0], lit(0, width: 1))))
    _div_norm_inv_in_7 = cat(
      lit(1, width: 1), (div_frac_in2[54] | d1stg_snan_sng_in2), div_frac_in2[53..32],
      lit(0, width: 29)
    )
    _div_norm_inv_in_8 = ((_div_norm_inv_in_6 | (div_norm_frac_in2_sng_norm.replicate(53) & _div_norm_inv_in_7)) | (div_norm_frac_in2_sng_dnrm.replicate(53) & cat(div_frac_in2[54..32], lit(0, width: 30))))
    _div_norm_inv_in_9 = ((_div_norm_inv_in_8 | (div_norm_inf.replicate(53) & lit(0x10000000000000, width: 53))) | (div_norm_qnan.replicate(53) & cat(lit(0xffffff, width: 24), d1stg_dblop.replicate(29))))
    div_norm_inv_in <= (~(_div_norm_inv_in_9 | (div_norm_zero.replicate(53) & lit(0, width: 53))))
    div_norm <= (~div_norm_inv)
    div_shl_tmp <= (div_shl_data << div_shl_cnta)
    div_shl <= div_shl_tmp
    _div_frac_add_in2_in_10 = (d6stg_fdiv.replicate(55) & cat(lit(0, width: 25), d6stg_fdivs, lit(0, width: 28), d6stg_fdivd))
    div_frac_add_in2_in <= ((d4stg_fdiv.replicate(55) & (~cat(lit(0, width: 2), div_shl))) | _div_frac_add_in2_in_10)
    d6stg_frac <= ((d6stg_frac_out_shl1.replicate(54) & cat(div_frac_out[52..0], lit(0, width: 1))) | (d6stg_frac_out_nosh.replicate(54) & div_frac_out[53..0]))
    d6stg_frac_0 <= d6stg_frac[0]
    d6stg_frac_1 <= d6stg_frac[1]
    d6stg_frac_2 <= d6stg_frac[2]
    d6stg_frac_29 <= d6stg_frac[29]
    d6stg_frac_30 <= d6stg_frac[30]
    d6stg_frac_31 <= d6stg_frac[31]
    _div_frac_add_in1_in_11 = ((div_frac_add_in1_add & (~div_frac_add[54])).replicate(55) & cat(div_frac_add[53..0], lit(0, width: 1)))
    _div_frac_add_in1_in_12 = ((div_frac_add_in1_add & div_frac_add[54]).replicate(55) & cat(div_frac_add_in1[53..0], lit(0, width: 1)))
    _div_frac_add_in1_in_13 = (((d4stg_fdiv.replicate(55) & div_shl_save) | _div_frac_add_in1_in_11) | _div_frac_add_in1_in_12)
    _div_frac_add_in1_in_14 = (d6stg_fdiv.replicate(55) & cat(lit(0, width: 3), d6stg_frac[53..31], (d6stg_frac[30..2] & d6stg_fdivd.replicate(29))))
    div_frac_add_in1_in <= (_div_frac_add_in1_in_13 | _div_frac_add_in1_in_14)
    div_frac_add_in1_neq_0 <= reduce_or(div_frac_add_in1)
    div_frac_add <= ((div_frac_add_in1a + div_frac_add_in2).resize(55) + cat(lit(0, width: 54), d5stg_fdivb)).resize(55)
    div_frac_add_52_inv <= (~div_frac_add[52])
    div_frac_add_52_inva <= (~div_frac_add[52])
    _div_frac_out_in_15 = ((d4stg_fdiv.replicate(55) & lit(0, width: 55)) | (div_frac_out_add_in1.replicate(55) & div_frac_add_in1))
    _div_frac_out_in_16 = ((_div_frac_out_in_15 | (div_frac_out_add.replicate(55) & div_frac_add)) | (div_frac_out_shl1_dbl.replicate(55) & cat(div_frac_out[53..0], (~div_frac_add[54]))))
    _div_frac_out_in_17 = (div_frac_out_shl1_sng.replicate(55) & cat(div_frac_out[53..29], (~div_frac_add[54]), lit(0, width: 29)))
    div_frac_out_in <= ((_div_frac_out_in_16 | _div_frac_out_in_17) | (div_frac_out_of.replicate(55) & d7stg_to_0.replicate(55)))
    div_frac_out_54_53 <= div_frac_out[54..53]
    div_frac_outa <= div_frac_out[51..0]
    div_frac_in1 <= i_div_frac_in1_q
    i_div_frac_in1_si <= lit(0, width: 55)
    div_frac_in2 <= i_div_frac_in2_q
    i_div_frac_in2_si <= lit(0, width: 55)
    div_norm_inv <= i_div_norm_inv_q
    i_div_norm_inv_si <= lit(0, width: 53)
    div_lead0 <= i_div_lead0_lead0
    i_dstg_xtra_regs_din <= cat(div_lead0, div_lead0)
    div_shl_cnt <= i_dstg_xtra_regs_q[5..0]
    div_shl_cnta <= i_dstg_xtra_regs_q[11..6]
    i_dstg_xtra_regs_si <= lit(0, width: 12)
    div_shl_data <= i_div_shl_data_q
    i_div_shl_data_si <= lit(0, width: 53)
    i_div_shl_save_din <= cat(lit(0, width: 2), div_shl)
    div_shl_save <= i_div_shl_save_q
    i_div_shl_save_si <= lit(0, width: 55)
    div_frac_add_in2 <= i_div_frac_add_in2_q
    i_div_frac_add_in2_si <= lit(0, width: 55)
    div_frac_add_in1 <= i_div_frac_add_in1_q
    i_div_frac_add_in1_si <= lit(0, width: 55)
    div_frac_add_in1a <= i_div_frac_add_in1a_q
    i_div_frac_add_in1a_si <= lit(0, width: 55)
    div_frac_out <= i_div_frac_out_q
    i_div_frac_out_si <= lit(0, width: 55)
    so <= lit(0, width: 1)
  end
end
