# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_tagdp.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_tagdp.v:21 (fixed configuration)
class LsuTagdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_tagdp"
  end

  output :so
  output :lsu_misc_rdata_w2, width: 64
  output :lsu_rd_dtag_parity_g, width: 4
  input :rclk
  input :si
  input :se
  input :lsu_va_wtchpt_addr, width: 45
  input :lsu_va_wtchpt_sel_g
  input :dva_vld_m, width: 4
  input :dtag_rdata_w0_m, width: 30
  input :dtag_rdata_w1_m, width: 30
  input :dtag_rdata_w2_m, width: 30
  input :dtag_rdata_w3_m, width: 30
  input :lsu_dtag_rsel_m, width: 4
  input :lsu_local_ldxa_data_g, width: 48
  input :lsu_local_ldxa_sel_g
  input :lsu_tlb_rd_data, width: 64
  input :lsu_local_ldxa_tlbrd_sel_g
  input :lsu_local_diagnstc_tagrd_sel_g

  wire :dtag_rdata_w0_parity_g
  wire :dtag_rdata_w1_parity_g
  wire :dtag_rdata_w2_parity_g
  wire :dtag_rdata_w3_parity_g
  wire :dtag_rdata_sel_m, width: 30
  wire :dtag_rdata_sel_g, width: 30
  wire :dtag_rdata_w0_8b_parity_m, width: 4
  wire :dtag_rdata_w1_8b_parity_m, width: 4
  wire :dtag_rdata_w2_8b_parity_m, width: 4
  wire :dtag_rdata_w3_8b_parity_m, width: 4
  wire :dtag_rdata_w0_8b_parity_g, width: 4
  wire :dtag_rdata_w1_8b_parity_g, width: 4
  wire :dtag_rdata_w2_8b_parity_g, width: 4
  wire :dtag_rdata_w3_8b_parity_g, width: 4
  wire :lsu_misc_rdata_g, width: 64
  wire :dtag_vld_sel_m
  wire :dtag_vld_sel_g
  wire :clk
  wire :dtag_rdata_sel_dout, width: 31
  wire :dtag_rdata_sel_in0, width: 31
  wire :dtag_rdata_sel_in1, width: 31
  wire :dtag_rdata_sel_in2, width: 31
  wire :dtag_rdata_sel_in3, width: 31
  wire :dtag_rdata_sel_sel0
  wire :dtag_rdata_sel_sel1
  wire :dtag_rdata_sel_sel2
  wire :dtag_rdata_sel_sel3
  wire :dtag_rdata_sel_g_ff_din, width: 31
  wire :dtag_rdata_sel_g_ff_q, width: 31
  wire :dtag_rdata_sel_g_ff_si, width: 31
  wire :lsu_misc_rdata_sel_dout, width: 64
  wire :lsu_misc_rdata_sel_in0, width: 64
  wire :lsu_misc_rdata_sel_in2, width: 64
  wire :lsu_misc_rdata_sel_in3, width: 64
  wire :lsu_misc_rdata_w2_ff_q, width: 64
  wire :lsu_misc_rdata_w2_ff_si, width: 64
  wire :dtag_rdata_parity_g_ff_din, width: 4
  wire :dtag_rdata_parity_g_ff_q, width: 4
  wire :dtag_rdata_parity_g_ff_si, width: 4
  wire :dtag_rdata_w0_8b_parity_g_ff_q, width: 4
  wire :dtag_rdata_w0_8b_parity_g_ff_si, width: 4
  wire :dtag_rdata_w1_8b_parity_g_ff_q, width: 4
  wire :dtag_rdata_w1_8b_parity_g_ff_si, width: 4
  wire :dtag_rdata_w2_8b_parity_g_ff_q, width: 4
  wire :dtag_rdata_w2_8b_parity_g_ff_si, width: 4
  wire :dtag_rdata_w3_8b_parity_g_ff_q, width: 4
  wire :dtag_rdata_w3_8b_parity_g_ff_si, width: 4
  wire :dtag_rdata_w0_8b_parity_m_0_0
  wire :dtag_rdata_w0_8b_parity_m_1_1
  wire :dtag_rdata_w0_8b_parity_m_2_2
  wire :dtag_rdata_w0_8b_parity_m_3_3
  wire :dtag_rdata_w1_8b_parity_m_0_0
  wire :dtag_rdata_w1_8b_parity_m_1_1
  wire :dtag_rdata_w1_8b_parity_m_2_2
  wire :dtag_rdata_w1_8b_parity_m_3_3
  wire :dtag_rdata_w2_8b_parity_m_0_0
  wire :dtag_rdata_w2_8b_parity_m_1_1
  wire :dtag_rdata_w2_8b_parity_m_2_2
  wire :dtag_rdata_w2_8b_parity_m_3_3
  wire :dtag_rdata_w3_8b_parity_m_0_0
  wire :dtag_rdata_w3_8b_parity_m_1_1
  wire :dtag_rdata_w3_8b_parity_m_2_2
  wire :dtag_rdata_w3_8b_parity_m_3_3
  wire :lsu_rd_dtag_parity_g_0_0
  wire :lsu_rd_dtag_parity_g_1_1
  wire :lsu_rd_dtag_parity_g_2_2
  wire :lsu_rd_dtag_parity_g_3_3

  instance :dtag_rdata_sel, Mux4ds296, SIZE: 31
  port [:dtag_rdata_sel, :dout] => :dtag_rdata_sel_dout
  port :dtag_rdata_sel_in0 => [:dtag_rdata_sel, :in0]
  port :dtag_rdata_sel_in1 => [:dtag_rdata_sel, :in1]
  port :dtag_rdata_sel_in2 => [:dtag_rdata_sel, :in2]
  port :dtag_rdata_sel_in3 => [:dtag_rdata_sel, :in3]
  port :dtag_rdata_sel_sel0 => [:dtag_rdata_sel, :sel0]
  port :dtag_rdata_sel_sel1 => [:dtag_rdata_sel, :sel1]
  port :dtag_rdata_sel_sel2 => [:dtag_rdata_sel, :sel2]
  port :dtag_rdata_sel_sel3 => [:dtag_rdata_sel, :sel3]

  instance :dtag_rdata_sel_g_ff, DffS297, SIZE: 31
  port :dtag_rdata_sel_g_ff_din => [:dtag_rdata_sel_g_ff, :din]
  port :clk => [:dtag_rdata_sel_g_ff, :clk]
  port [:dtag_rdata_sel_g_ff, :q] => :dtag_rdata_sel_g_ff_q
  port :se => [:dtag_rdata_sel_g_ff, :se]
  port :dtag_rdata_sel_g_ff_si => [:dtag_rdata_sel_g_ff, :si]

  instance :lsu_misc_rdata_sel, Mux4ds160, SIZE: 64
  port [:lsu_misc_rdata_sel, :dout] => :lsu_misc_rdata_sel_dout
  port :lsu_misc_rdata_sel_in0 => [:lsu_misc_rdata_sel, :in0]
  port :lsu_tlb_rd_data => [:lsu_misc_rdata_sel, :in1]
  port :lsu_misc_rdata_sel_in2 => [:lsu_misc_rdata_sel, :in2]
  port :lsu_misc_rdata_sel_in3 => [:lsu_misc_rdata_sel, :in3]
  port :lsu_local_ldxa_sel_g => [:lsu_misc_rdata_sel, :sel0]
  port :lsu_local_ldxa_tlbrd_sel_g => [:lsu_misc_rdata_sel, :sel1]
  port :lsu_va_wtchpt_sel_g => [:lsu_misc_rdata_sel, :sel2]
  port :lsu_local_diagnstc_tagrd_sel_g => [:lsu_misc_rdata_sel, :sel3]

  instance :lsu_misc_rdata_w2_ff, DffS79, SIZE: 64
  port :lsu_misc_rdata_g => [:lsu_misc_rdata_w2_ff, :din]
  port :clk => [:lsu_misc_rdata_w2_ff, :clk]
  port [:lsu_misc_rdata_w2_ff, :q] => :lsu_misc_rdata_w2_ff_q
  port :se => [:lsu_misc_rdata_w2_ff, :se]
  port :lsu_misc_rdata_w2_ff_si => [:lsu_misc_rdata_w2_ff, :si]

  instance :dtag_rdata_parity_g_ff, DffS73, SIZE: 4
  port :dtag_rdata_parity_g_ff_din => [:dtag_rdata_parity_g_ff, :din]
  port :clk => [:dtag_rdata_parity_g_ff, :clk]
  port [:dtag_rdata_parity_g_ff, :q] => :dtag_rdata_parity_g_ff_q
  port :se => [:dtag_rdata_parity_g_ff, :se]
  port :dtag_rdata_parity_g_ff_si => [:dtag_rdata_parity_g_ff, :si]

  instance :dtag_rdata_w0_8b_parity_g_ff, DffS73, SIZE: 4
  port :dtag_rdata_w0_8b_parity_m => [:dtag_rdata_w0_8b_parity_g_ff, :din]
  port :clk => [:dtag_rdata_w0_8b_parity_g_ff, :clk]
  port [:dtag_rdata_w0_8b_parity_g_ff, :q] => :dtag_rdata_w0_8b_parity_g_ff_q
  port :se => [:dtag_rdata_w0_8b_parity_g_ff, :se]
  port :dtag_rdata_w0_8b_parity_g_ff_si => [:dtag_rdata_w0_8b_parity_g_ff, :si]

  instance :dtag_rdata_w1_8b_parity_g_ff, DffS73, SIZE: 4
  port :dtag_rdata_w1_8b_parity_m => [:dtag_rdata_w1_8b_parity_g_ff, :din]
  port :clk => [:dtag_rdata_w1_8b_parity_g_ff, :clk]
  port [:dtag_rdata_w1_8b_parity_g_ff, :q] => :dtag_rdata_w1_8b_parity_g_ff_q
  port :se => [:dtag_rdata_w1_8b_parity_g_ff, :se]
  port :dtag_rdata_w1_8b_parity_g_ff_si => [:dtag_rdata_w1_8b_parity_g_ff, :si]

  instance :dtag_rdata_w2_8b_parity_g_ff, DffS73, SIZE: 4
  port :dtag_rdata_w2_8b_parity_m => [:dtag_rdata_w2_8b_parity_g_ff, :din]
  port :clk => [:dtag_rdata_w2_8b_parity_g_ff, :clk]
  port [:dtag_rdata_w2_8b_parity_g_ff, :q] => :dtag_rdata_w2_8b_parity_g_ff_q
  port :se => [:dtag_rdata_w2_8b_parity_g_ff, :se]
  port :dtag_rdata_w2_8b_parity_g_ff_si => [:dtag_rdata_w2_8b_parity_g_ff, :si]

  instance :dtag_rdata_w3_8b_parity_g_ff, DffS73, SIZE: 4
  port :dtag_rdata_w3_8b_parity_m => [:dtag_rdata_w3_8b_parity_g_ff, :din]
  port :clk => [:dtag_rdata_w3_8b_parity_g_ff, :clk]
  port [:dtag_rdata_w3_8b_parity_g_ff, :q] => :dtag_rdata_w3_8b_parity_g_ff_q
  port :se => [:dtag_rdata_w3_8b_parity_g_ff, :se]
  port :dtag_rdata_w3_8b_parity_g_ff_si => [:dtag_rdata_w3_8b_parity_g_ff, :si]

  behavior do
    clk <= rclk
    dtag_vld_sel_m <= dtag_rdata_sel_dout[0]
    dtag_rdata_sel_m <= dtag_rdata_sel_dout[30..1]
    dtag_rdata_sel_in0 <= cat(dtag_rdata_w0_m, dva_vld_m[0])
    dtag_rdata_sel_in1 <= cat(dtag_rdata_w1_m, dva_vld_m[1])
    dtag_rdata_sel_in2 <= cat(dtag_rdata_w2_m, dva_vld_m[2])
    dtag_rdata_sel_in3 <= cat(dtag_rdata_w3_m, dva_vld_m[3])
    dtag_rdata_sel_sel0 <= lsu_dtag_rsel_m[0]
    dtag_rdata_sel_sel1 <= lsu_dtag_rsel_m[1]
    dtag_rdata_sel_sel2 <= lsu_dtag_rsel_m[2]
    dtag_rdata_sel_sel3 <= lsu_dtag_rsel_m[3]
    dtag_rdata_sel_g_ff_din <= cat(dtag_rdata_sel_m, dtag_vld_sel_m)
    dtag_vld_sel_g <= dtag_rdata_sel_g_ff_q[0]
    dtag_rdata_sel_g <= dtag_rdata_sel_g_ff_q[30..1]
    dtag_rdata_sel_g_ff_si <= lit(0, width: 31)
    lsu_misc_rdata_g <= lsu_misc_rdata_sel_dout
    lsu_misc_rdata_sel_in0 <= cat(lit(0, width: 16), lsu_local_ldxa_data_g)
    lsu_misc_rdata_sel_in2 <= cat(lit(0, width: 16), lsu_va_wtchpt_addr, lit(0, width: 3))
    lsu_misc_rdata_sel_in3 <= cat(lit(0, width: 33), dtag_rdata_sel_g, dtag_vld_sel_g)
    lsu_misc_rdata_w2 <= lsu_misc_rdata_w2_ff_q
    lsu_misc_rdata_w2_ff_si <= lit(0, width: 64)
    dtag_rdata_parity_g_ff_din <= cat(dtag_rdata_w0_m[29], dtag_rdata_w1_m[29], dtag_rdata_w2_m[29], dtag_rdata_w3_m[29])
    dtag_rdata_w3_parity_g <= dtag_rdata_parity_g_ff_q[0]
    dtag_rdata_w2_parity_g <= dtag_rdata_parity_g_ff_q[1]
    dtag_rdata_w1_parity_g <= dtag_rdata_parity_g_ff_q[2]
    dtag_rdata_w0_parity_g <= dtag_rdata_parity_g_ff_q[3]
    dtag_rdata_parity_g_ff_si <= lit(0, width: 4)
    dtag_rdata_w0_8b_parity_g <= dtag_rdata_w0_8b_parity_g_ff_q
    dtag_rdata_w0_8b_parity_g_ff_si <= lit(0, width: 4)
    dtag_rdata_w1_8b_parity_g <= dtag_rdata_w1_8b_parity_g_ff_q
    dtag_rdata_w1_8b_parity_g_ff_si <= lit(0, width: 4)
    dtag_rdata_w2_8b_parity_g <= dtag_rdata_w2_8b_parity_g_ff_q
    dtag_rdata_w2_8b_parity_g_ff_si <= lit(0, width: 4)
    dtag_rdata_w3_8b_parity_g <= dtag_rdata_w3_8b_parity_g_ff_q
    dtag_rdata_w3_8b_parity_g_ff_si <= lit(0, width: 4)
    dtag_rdata_w0_8b_parity_m_0_0 <= reduce_xor(dtag_rdata_w0_m[7..0])
    dtag_rdata_w0_8b_parity_m_1_1 <= reduce_xor(dtag_rdata_w0_m[15..8])
    dtag_rdata_w0_8b_parity_m_2_2 <= reduce_xor(dtag_rdata_w0_m[23..16])
    dtag_rdata_w0_8b_parity_m_3_3 <= reduce_xor(dtag_rdata_w0_m[28..24])
    dtag_rdata_w0_8b_parity_m <= cat(
      dtag_rdata_w0_8b_parity_m_3_3, dtag_rdata_w0_8b_parity_m_2_2, dtag_rdata_w0_8b_parity_m_1_1,
      dtag_rdata_w0_8b_parity_m_0_0
    )
    dtag_rdata_w1_8b_parity_m_0_0 <= reduce_xor(dtag_rdata_w1_m[7..0])
    dtag_rdata_w1_8b_parity_m_1_1 <= reduce_xor(dtag_rdata_w1_m[15..8])
    dtag_rdata_w1_8b_parity_m_2_2 <= reduce_xor(dtag_rdata_w1_m[23..16])
    dtag_rdata_w1_8b_parity_m_3_3 <= reduce_xor(dtag_rdata_w1_m[28..24])
    dtag_rdata_w1_8b_parity_m <= cat(
      dtag_rdata_w1_8b_parity_m_3_3, dtag_rdata_w1_8b_parity_m_2_2, dtag_rdata_w1_8b_parity_m_1_1,
      dtag_rdata_w1_8b_parity_m_0_0
    )
    dtag_rdata_w2_8b_parity_m_0_0 <= reduce_xor(dtag_rdata_w2_m[7..0])
    dtag_rdata_w2_8b_parity_m_1_1 <= reduce_xor(dtag_rdata_w2_m[15..8])
    dtag_rdata_w2_8b_parity_m_2_2 <= reduce_xor(dtag_rdata_w2_m[23..16])
    dtag_rdata_w2_8b_parity_m_3_3 <= reduce_xor(dtag_rdata_w2_m[28..24])
    dtag_rdata_w2_8b_parity_m <= cat(
      dtag_rdata_w2_8b_parity_m_3_3, dtag_rdata_w2_8b_parity_m_2_2, dtag_rdata_w2_8b_parity_m_1_1,
      dtag_rdata_w2_8b_parity_m_0_0
    )
    dtag_rdata_w3_8b_parity_m_0_0 <= reduce_xor(dtag_rdata_w3_m[7..0])
    dtag_rdata_w3_8b_parity_m_1_1 <= reduce_xor(dtag_rdata_w3_m[15..8])
    dtag_rdata_w3_8b_parity_m_2_2 <= reduce_xor(dtag_rdata_w3_m[23..16])
    dtag_rdata_w3_8b_parity_m_3_3 <= reduce_xor(dtag_rdata_w3_m[28..24])
    dtag_rdata_w3_8b_parity_m <= cat(
      dtag_rdata_w3_8b_parity_m_3_3, dtag_rdata_w3_8b_parity_m_2_2, dtag_rdata_w3_8b_parity_m_1_1,
      dtag_rdata_w3_8b_parity_m_0_0
    )
    lsu_rd_dtag_parity_g_0_0 <= reduce_xor(cat(dtag_rdata_w0_8b_parity_g, dtag_rdata_w0_parity_g))
    lsu_rd_dtag_parity_g_1_1 <= reduce_xor(cat(dtag_rdata_w1_8b_parity_g, dtag_rdata_w1_parity_g))
    lsu_rd_dtag_parity_g_2_2 <= reduce_xor(cat(dtag_rdata_w2_8b_parity_g, dtag_rdata_w2_parity_g))
    lsu_rd_dtag_parity_g_3_3 <= reduce_xor(cat(dtag_rdata_w3_8b_parity_g, dtag_rdata_w3_parity_g))
    lsu_rd_dtag_parity_g <= cat(
      lsu_rd_dtag_parity_g_3_3, lsu_rd_dtag_parity_g_2_2, lsu_rd_dtag_parity_g_1_1,
      lsu_rd_dtag_parity_g_0_0
    )
    so <= lit(0, width: 1)
  end
end
