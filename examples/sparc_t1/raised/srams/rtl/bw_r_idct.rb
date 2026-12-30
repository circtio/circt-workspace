# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_idct.v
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

# design/sys/iop/srams/rtl/bw_r_idct.v:175 (fixed configuration)
class BwRIdct < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_idct"
  end

  output :rdtag_w0_y, width: 33
  output :rdtag_w1_y, width: 33
  output :rdtag_w2_y, width: 33
  output :rdtag_w3_y, width: 33
  output :so
  input :rclk
  input :se
  input :si
  input :reset_l
  input :sehold
  input :rst_tri_en
  input :index0_x, width: 7
  input :index1_x, width: 7
  input :index_sel_x
  input :dec_wrway_x, width: 4
  input :rdreq_x
  input :wrreq_x
  input :wrtag_w0_y, width: 33
  input :wrtag_w1_y, width: 33
  input :wrtag_w2_y, width: 33
  input :wrtag_w3_y, width: 33
  input :adj, width: 4

  wire :rdtag_bl_y, width: 132
  wire :rdtag_sa_y, width: 132
  wire :clk
  wire :index_y, width: 7
  wire :rdreq_y
  wire :wrreq_y
  wire :dec_wrway_y, width: 4
  wire :index_x, width: 7
  wire :clk_n
  wire :ictag_ary_write_en
  wire :ictag_ary_write_addr, width: 9
  wire :ictag_ary_write_en_2
  wire :ictag_ary_write_addr_2, width: 9
  wire :ictag_ary_write_en_3
  wire :ictag_ary_write_addr_3, width: 9
  wire :ictag_ary_write_en_4
  wire :ictag_ary_write_addr_4, width: 9

  memory :ictag_ary, depth: 512, width: 33
  sync_write :ictag_ary, clock: :clk_n, enable: :ictag_ary_write_en,
             addr: :ictag_ary_write_addr, data: :wrtag_w0_y
  sync_write :ictag_ary, clock: :clk_n, enable: :ictag_ary_write_en_2,
             addr: :ictag_ary_write_addr_2, data: :wrtag_w1_y
  sync_write :ictag_ary, clock: :clk_n, enable: :ictag_ary_write_en_3,
             addr: :ictag_ary_write_addr_3, data: :wrtag_w2_y
  sync_write :ictag_ary, clock: :clk_n, enable: :ictag_ary_write_en_4,
             addr: :ictag_ary_write_addr_4, data: :wrtag_w3_y

  sequential clock: :clk do
    rdreq_y <= mux((~sehold), rdreq_x, rdreq_y)
    wrreq_y <= mux((~sehold), wrreq_x, wrreq_y)
    index_y <= mux((~sehold), index_x, index_y)
    dec_wrway_y <= mux((~sehold), dec_wrway_x, dec_wrway_y)
  end

  behavior do
    clk <= rclk
    index_x <= mux(index_sel_x, index1_x, index0_x)
    _rdtag_bl_y_1 = cat(lit(0, width: 99), mem_read_expr(:ictag_ary, cat(index_y, lit(0, width: 2)), width: 33))[131..66]
    _rdtag_bl_y_2 = cat(lit(0, width: 99), mem_read_expr(:ictag_ary, cat(index_y, lit(0, width: 2)), width: 33))[32..0]
    _rdtag_bl_y_3 = cat(
      _rdtag_bl_y_1, mem_read_expr(:ictag_ary, cat(index_y, lit(1, width: 2)), width: 33),
      _rdtag_bl_y_2
    )
    _rdtag_bl_y_4 = cat(
      _rdtag_bl_y_3[131..99], mem_read_expr(:ictag_ary, cat(index_y, lit(2, width: 2)), width: 33),
      _rdtag_bl_y_3[65..0]
    )
    _rdtag_bl_y_5 = mux(wrreq_y, lit(0, width: 132), cat(mem_read_expr(:ictag_ary, cat(index_y, lit(3, width: 2)), width: 33), _rdtag_bl_y_4[98..0]))
    rdtag_bl_y <= mux((rdreq_y & reset_l), _rdtag_bl_y_5, lit(0, width: 132))
    rdtag_sa_y <= mux(((rdreq_y & (~clk)) & reset_l), rdtag_bl_y, rdtag_sa_y)
    rdtag_w0_y <= rdtag_sa_y[32..0]
    rdtag_w1_y <= rdtag_sa_y[65..33]
    rdtag_w2_y <= rdtag_sa_y[98..66]
    rdtag_w3_y <= rdtag_sa_y[131..99]
    clk_n <= (~clk)
    ictag_ary_write_en <= (((wrreq_y & reset_l) & (~rst_tri_en)) & dec_wrway_y[0])
    ictag_ary_write_addr <= cat(index_y, lit(0, width: 2))
    ictag_ary_write_en_2 <= (((wrreq_y & reset_l) & (~rst_tri_en)) & dec_wrway_y[1])
    ictag_ary_write_addr_2 <= cat(index_y, lit(1, width: 2))
    ictag_ary_write_en_3 <= (((wrreq_y & reset_l) & (~rst_tri_en)) & dec_wrway_y[2])
    ictag_ary_write_addr_3 <= cat(index_y, lit(2, width: 2))
    ictag_ary_write_en_4 <= (((wrreq_y & reset_l) & (~rst_tri_en)) & dec_wrway_y[3])
    ictag_ary_write_addr_4 <= cat(index_y, lit(3, width: 2))
    so <= lit(0, width: 1)
  end
end
