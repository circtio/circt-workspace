# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_dbg_porta.v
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

# design/sys/iop/iobdg/iobdg_dbg/rtl/iobdg_dbg_porta.v:41 (fixed configuration)
class IobdgDbgPorta < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_dbg_porta"
  end

  output :iob_io_dbg_data, width: 40
  output :iob_io_dbg_en
  output :iob_io_dbg_ck_p, width: 3
  output :iob_io_dbg_ck_n, width: 3
  output :l2_vis_armin
  output :iob_clk_tr
  input :rst_l
  input :clk
  input :src0_data, width: 40
  input :src1_data, width: 40
  input :src2_data, width: 40
  input :src3_data, width: 40
  input :src4_data, width: 40
  input :src0_vld
  input :src1_vld
  input :src2_vld
  input :src3_vld
  input :src4_vld
  input :creg_dbg_enet_ctrl, width: 64
  input :creg_dbg_enet_idleval, width: 64
  input :io_trigin

  wire :dbg_en
  wire :dbg_armin_en
  wire :dbg_trigin_en
  wire :dbg_sel, width: 4
  wire :dbg_idleval, width: 40
  wire :mux_data, width: 40
  wire :mux_vld
  wire :dbg_data, width: 40
  wire :iob_io_dbg_ck_p_next
  wire :io_trigin_d1
  wire :io_trigin_d2
  wire :io_trigin_d3
  wire :io_trigin_detected
  wire :iob_clk_tr_a1
  wire :iob_io_dbg_ck_p_ff_q
  wire :iob_io_dbg_ck_p_1_1
  wire :iob_io_dbg_ck_p_2_2

  instance :iob_io_dbg_data_ff, DffNs204, SIZE: 40
  port :dbg_data => [:iob_io_dbg_data_ff, :din]
  port :clk => [:iob_io_dbg_data_ff, :clk]
  port [:iob_io_dbg_data_ff, :q] => :iob_io_dbg_data

  instance :iob_io_dbg_en_ff, DffNs, SIZE: 1
  port :dbg_en => [:iob_io_dbg_en_ff, :din]
  port :clk => [:iob_io_dbg_en_ff, :clk]
  port [:iob_io_dbg_en_ff, :q] => :iob_io_dbg_en

  instance :iob_io_dbg_ck_p_ff, DffNs, SIZE: 1
  port :iob_io_dbg_ck_p_next => [:iob_io_dbg_ck_p_ff, :din]
  port :clk => [:iob_io_dbg_ck_p_ff, :clk]
  port [:iob_io_dbg_ck_p_ff, :q] => :iob_io_dbg_ck_p_ff_q

  instance :io_trigin_d1_ff, DffrlNs20, SIZE: 1
  port :io_trigin => [:io_trigin_d1_ff, :din]
  port :clk => [:io_trigin_d1_ff, :clk]
  port :rst_l => [:io_trigin_d1_ff, :rst_l]
  port [:io_trigin_d1_ff, :q] => :io_trigin_d1

  instance :io_trigin_d2_ff, DffrlNs20, SIZE: 1
  port :io_trigin_d1 => [:io_trigin_d2_ff, :din]
  port :clk => [:io_trigin_d2_ff, :clk]
  port :rst_l => [:io_trigin_d2_ff, :rst_l]
  port [:io_trigin_d2_ff, :q] => :io_trigin_d2

  instance :io_trigin_d3_ff, DffrlNs20, SIZE: 1
  port :io_trigin_d2 => [:io_trigin_d3_ff, :din]
  port :clk => [:io_trigin_d3_ff, :clk]
  port :rst_l => [:io_trigin_d3_ff, :rst_l]
  port [:io_trigin_d3_ff, :q] => :io_trigin_d3

  instance :iob_clk_tr_ff, DffrlNs20, SIZE: 1
  port :iob_clk_tr_a1 => [:iob_clk_tr_ff, :din]
  port :clk => [:iob_clk_tr_ff, :clk]
  port :rst_l => [:iob_clk_tr_ff, :rst_l]
  port [:iob_clk_tr_ff, :q] => :iob_clk_tr

  behavior do
    dbg_en <= creg_dbg_enet_ctrl[8]
    dbg_armin_en <= creg_dbg_enet_ctrl[6]
    dbg_trigin_en <= creg_dbg_enet_ctrl[5]
    dbg_sel <= creg_dbg_enet_ctrl[3..0]
    dbg_idleval <= creg_dbg_enet_idleval[39..0]
    mux_data <= case_expr(dbg_sel, {
      0 => cat(src0_vld, src0_data)[39..0],
      1 => cat(src1_vld, src1_data)[39..0],
      2 => cat(src2_vld, src2_data)[39..0],
      3 => cat(src3_vld, src3_data)[39..0],
      4 => cat(src4_vld, src4_data)[39..0]
    }, default: lit(0, width: 40), width: 40)
    mux_vld <= case_expr(dbg_sel, {
      0 => cat(src0_vld, src0_data)[40],
      1 => cat(src1_vld, src1_data)[40],
      2 => cat(src2_vld, src2_data)[40],
      3 => cat(src3_vld, src3_data)[40],
      4 => cat(src4_vld, src4_data)[40]
    }, default: lit(0, width: 1), width: 1)
    dbg_data <= mux(mux_vld, mux_data, dbg_idleval)
    iob_io_dbg_ck_p_next <= ((~iob_io_dbg_ck_p_ff_q) & dbg_en)
    iob_io_dbg_ck_n <= (~iob_io_dbg_ck_p)
    io_trigin_detected <= (io_trigin_d2 & (~io_trigin_d3))
    l2_vis_armin <= (dbg_armin_en & io_trigin_detected)
    iob_clk_tr_a1 <= (dbg_trigin_en & io_trigin_detected)
    iob_io_dbg_ck_p_1_1 <= iob_io_dbg_ck_p_ff_q
    iob_io_dbg_ck_p_2_2 <= iob_io_dbg_ck_p_ff_q
    iob_io_dbg_ck_p <= cat(iob_io_dbg_ck_p_2_2, iob_io_dbg_ck_p_1_1, iob_io_dbg_ck_p_ff_q)
  end
end
