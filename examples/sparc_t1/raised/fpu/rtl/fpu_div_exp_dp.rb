# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_div_exp_dp.v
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

# design/sys/iop/fpu/rtl/fpu_div_exp_dp.v:27 (fixed configuration)
class FpuDivExpDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_div_exp_dp"
  end

  input :inq_in1, width: 11
  input :inq_in2, width: 11
  input :d1stg_step
  input :d234stg_fdiv
  input :div_expadd1_in1_dbl
  input :div_expadd1_in1_sng
  input :div_expadd1_in2_exp_in2_dbl
  input :div_expadd1_in2_exp_in2_sng
  input :d3stg_fdiv
  input :d4stg_fdiv
  input :div_shl_cnt, width: 6
  input :div_exp1_expadd1
  input :div_exp1_0835
  input :div_exp1_0118
  input :div_exp1_zero
  input :div_exp1_load
  input :div_expadd2_in1_exp_out
  input :d5stg_fdiva
  input :d5stg_fdivd
  input :d5stg_fdivs
  input :d6stg_fdiv
  input :d7stg_fdiv
  input :div_expadd2_no_decr_inv
  input :div_expadd2_cin
  input :div_exp_out_expadd2
  input :div_exp_out_expadd22_inv
  input :div_exp_out_of
  input :d7stg_to_0_inv
  input :d7stg_fdivd
  input :div_exp_out_exp_out
  input :d7stg_rndup_inv
  input :div_frac_add_52_inv
  input :div_exp_out_load
  input :fdiv_clken_l
  input :rclk
  output :div_exp1, width: 13
  output :div_expadd2_12
  output :div_exp_out, width: 13
  output :div_exp_outa, width: 11
  input :se
  input :si
  output :so

  wire :div_exp_in1, width: 11
  wire :div_exp_in2, width: 11
  wire :div_expadd1_in1, width: 13
  wire :div_expadd1_in2, width: 13
  wire :div_expadd1, width: 13
  wire :div_exp1_in, width: 13
  wire :div_expadd2_in1, width: 13
  wire :div_expadd2_in2, width: 13
  wire :div_expadd2, width: 13
  wire :div_exp_out_in, width: 13
  wire :se_l
  wire :clk
  wire :i_div_exp_in1_q, width: 11
  wire :i_div_exp_in1_si, width: 11
  wire :i_div_exp_in2_q, width: 11
  wire :i_div_exp_in2_si, width: 11
  wire :i_div_exp1_q, width: 13
  wire :i_div_exp1_si, width: 13
  wire :i_div_exp_out_q, width: 13
  wire :i_div_exp_out_si, width: 13

  instance :ckbuf_div_exp_dp, ClkenBuf
  port [:ckbuf_div_exp_dp, :clk] => :clk
  port :rclk => [:ckbuf_div_exp_dp, :rclk]
  port :fdiv_clken_l => [:ckbuf_div_exp_dp, :enb_l]
  port :se_l => [:ckbuf_div_exp_dp, :tmb_l]

  instance :i_div_exp_in1, DffeS311, SIZE: 11
  port :inq_in1 => [:i_div_exp_in1, :din]
  port :d1stg_step => [:i_div_exp_in1, :en]
  port :clk => [:i_div_exp_in1, :clk]
  port [:i_div_exp_in1, :q] => :i_div_exp_in1_q
  port :se => [:i_div_exp_in1, :se]
  port :i_div_exp_in1_si => [:i_div_exp_in1, :si]

  instance :i_div_exp_in2, DffeS311, SIZE: 11
  port :inq_in2 => [:i_div_exp_in2, :din]
  port :d1stg_step => [:i_div_exp_in2, :en]
  port :clk => [:i_div_exp_in2, :clk]
  port [:i_div_exp_in2, :q] => :i_div_exp_in2_q
  port :se => [:i_div_exp_in2, :se]
  port :i_div_exp_in2_si => [:i_div_exp_in2, :si]

  instance :i_div_exp1, DffeS406, SIZE: 13
  port :div_exp1_in => [:i_div_exp1, :din]
  port :div_exp1_load => [:i_div_exp1, :en]
  port :clk => [:i_div_exp1, :clk]
  port [:i_div_exp1, :q] => :i_div_exp1_q
  port :se => [:i_div_exp1, :se]
  port :i_div_exp1_si => [:i_div_exp1, :si]

  instance :i_div_exp_out, DffeS406, SIZE: 13
  port :div_exp_out_in => [:i_div_exp_out, :din]
  port :div_exp_out_load => [:i_div_exp_out, :en]
  port :clk => [:i_div_exp_out, :clk]
  port [:i_div_exp_out, :q] => :i_div_exp_out_q
  port :se => [:i_div_exp_out, :se]
  port :i_div_exp_out_si => [:i_div_exp_out, :si]

  behavior do
    se_l <= (~se)
    _div_expadd1_in1_1 = ((d234stg_fdiv.replicate(13) & div_exp1) | (div_expadd1_in1_dbl.replicate(13) & cat(lit(0, width: 2), div_exp_in1)))
    div_expadd1_in1 <= (_div_expadd1_in1_1 | (div_expadd1_in1_sng.replicate(13) & cat(lit(0, width: 5), div_exp_in1[10..3])))
    _div_expadd1_in2_2 = ((div_expadd1_in1_dbl.replicate(13) & lit(0x436, width: 13)) | (div_expadd1_in1_sng.replicate(13) & lit(153, width: 13)))
    _div_expadd1_in2_3 = (_div_expadd1_in2_2 | (div_expadd1_in2_exp_in2_dbl.replicate(13) & (~cat(lit(0, width: 2), div_exp_in2))))
    _div_expadd1_in2_4 = (_div_expadd1_in2_3 | (div_expadd1_in2_exp_in2_sng.replicate(13) & (~cat(lit(0, width: 5), div_exp_in2[10..3]))))
    div_expadd1_in2 <= ((_div_expadd1_in2_4 | (d3stg_fdiv.replicate(13) & (~cat(lit(0, width: 7), div_shl_cnt)))) | (d4stg_fdiv.replicate(13) & cat(lit(0, width: 7), div_shl_cnt)))
    div_expadd1 <= (div_expadd1_in1 + div_expadd1_in2).resize(13)
    _div_exp1_in_5 = ((div_exp1_expadd1.replicate(13) & div_expadd1) | (div_exp1_0835.replicate(13) & lit(0x835, width: 13)))
    div_exp1_in <= ((_div_exp1_in_5 | (div_exp1_0118.replicate(13) & lit(0x118, width: 13))) | (div_exp1_zero.replicate(13) & lit(0, width: 13)))
    div_expadd2_in1 <= ((div_expadd2_in1_exp_out.replicate(13) & div_exp_out) | (d5stg_fdiva.replicate(13) & div_exp1))
    _div_expadd2_in2_6 = cat(
      lit(127, width: 7), d5stg_fdivs, lit(0, width: 1), d5stg_fdivd, d5stg_fdivs, lit(1, width: 1),
      d5stg_fdivs
    )
    _div_expadd2_in2_7 = ((d5stg_fdiva.replicate(13) & _div_expadd2_in2_6) | (d6stg_fdiv.replicate(13) & div_expadd2_no_decr_inv.replicate(13)))
    div_expadd2_in2 <= (_div_expadd2_in2_7 | (d7stg_fdiv.replicate(13) & lit(0, width: 13)))
    div_expadd2 <= ((div_expadd2_in1 + div_expadd2_in2).resize(13) + cat(lit(0, width: 12), div_expadd2_cin)).resize(13)
    div_expadd2_12 <= div_expadd2[12]
    _div_exp_out_in_8 = ((div_exp_out_expadd2 & (~(div_frac_add_52_inv & div_exp_out_expadd22_inv))).replicate(13) & div_expadd2)
    _div_exp_out_in_9 = (div_exp_out_of.replicate(13) & cat(lit(0, width: 2), d7stg_fdivd.replicate(3), lit(127, width: 7), d7stg_to_0_inv))
    div_exp_out_in <= ((_div_exp_out_in_8 | _div_exp_out_in_9) | ((div_exp_out_exp_out & (div_frac_add_52_inv | d7stg_rndup_inv)).replicate(13) & div_exp_out))
    div_exp_outa <= div_exp_out[10..0]
    div_exp_in1 <= i_div_exp_in1_q
    i_div_exp_in1_si <= lit(0, width: 11)
    div_exp_in2 <= i_div_exp_in2_q
    i_div_exp_in2_si <= lit(0, width: 11)
    div_exp1 <= i_div_exp1_q
    i_div_exp1_si <= lit(0, width: 13)
    div_exp_out <= i_div_exp_out_q
    i_div_exp_out_si <= lit(0, width: 13)
    so <= lit(0, width: 1)
  end
end
