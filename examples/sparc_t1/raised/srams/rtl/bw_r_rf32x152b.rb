# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_rf32x152b.v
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

# design/sys/iop/srams/rtl/bw_r_rf32x152b.v:87 (fixed configuration)
class BwRRf32x152b < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_rf32x152b"
  end

  output :dout, width: 152
  output :so
  input :rd_en
  input :rd_adr, width: 5
  input :wr_en
  input :wr_adr, width: 5
  input :din, width: 152
  input :si
  input :se
  input :sehold
  input :rclk
  input :rst_tri_en
  input :reset_l

  wire :clk
  wire :wr_vld
  wire :local_dout, width: 152
  wire :i, width: 32
  wire :j, width: 32
  wire :sehold_rd_adr, width: 5
  wire :sehold_rd_en
  wire :sehold_wr_en
  wire :sehold_wr_adr, width: 5
  wire :sehold_din, width: 152
  wire :rd_adr_d1, width: 5
  wire :rd_en_d1
  wire :wr_en_d1
  wire :wr_adr_d1, width: 5
  wire :din_d1, width: 152
  wire :mux_sehold_rd_ctrl_dout, width: 6
  wire :mux_sehold_rd_ctrl_in0, width: 6
  wire :mux_sehold_rd_ctrl_in1, width: 6
  wire :dff_rd_ctrl_d1_din, width: 6
  wire :dff_rd_ctrl_d1_q, width: 6
  wire :dff_rd_ctrl_d1_si, width: 6
  wire :mux_sehold_wr_ctrl_dout, width: 6
  wire :mux_sehold_wr_ctrl_in0, width: 6
  wire :mux_sehold_wr_ctrl_in1, width: 6
  wire :dff_wr_ctrl_d1_din, width: 6
  wire :dff_wr_ctrl_d1_q, width: 6
  wire :dff_wr_ctrl_d1_si, width: 6
  wire :mux_sehold_din_dout, width: 152
  wire :dff_din_d1_q, width: 152
  wire :dff_din_d1_si, width: 152

  memory :dfq_mem, depth: 32, width: 152
  sync_write :dfq_mem, clock: :clk, enable: :wr_vld,
             addr: :sehold_wr_adr, data: :sehold_din

  instance :mux_sehold_rd_ctrl, DpMux2es314, SIZE: 6
  port [:mux_sehold_rd_ctrl, :dout] => :mux_sehold_rd_ctrl_dout
  port :mux_sehold_rd_ctrl_in0 => [:mux_sehold_rd_ctrl, :in0]
  port :mux_sehold_rd_ctrl_in1 => [:mux_sehold_rd_ctrl, :in1]
  port :sehold => [:mux_sehold_rd_ctrl, :sel]

  instance :dff_rd_ctrl_d1, DffS98, SIZE: 6
  port :dff_rd_ctrl_d1_din => [:dff_rd_ctrl_d1, :din]
  port :clk => [:dff_rd_ctrl_d1, :clk]
  port [:dff_rd_ctrl_d1, :q] => :dff_rd_ctrl_d1_q
  port :se => [:dff_rd_ctrl_d1, :se]
  port :dff_rd_ctrl_d1_si => [:dff_rd_ctrl_d1, :si]

  instance :mux_sehold_wr_ctrl, DpMux2es314, SIZE: 6
  port [:mux_sehold_wr_ctrl, :dout] => :mux_sehold_wr_ctrl_dout
  port :mux_sehold_wr_ctrl_in0 => [:mux_sehold_wr_ctrl, :in0]
  port :mux_sehold_wr_ctrl_in1 => [:mux_sehold_wr_ctrl, :in1]
  port :sehold => [:mux_sehold_wr_ctrl, :sel]

  instance :dff_wr_ctrl_d1, DffS98, SIZE: 6
  port :dff_wr_ctrl_d1_din => [:dff_wr_ctrl_d1, :din]
  port :clk => [:dff_wr_ctrl_d1, :clk]
  port [:dff_wr_ctrl_d1, :q] => :dff_wr_ctrl_d1_q
  port :se => [:dff_wr_ctrl_d1, :se]
  port :dff_wr_ctrl_d1_si => [:dff_wr_ctrl_d1, :si]

  instance :mux_sehold_din, DpMux2es336, SIZE: 152
  port [:mux_sehold_din, :dout] => :mux_sehold_din_dout
  port :din => [:mux_sehold_din, :in0]
  port :din_d1 => [:mux_sehold_din, :in1]
  port :sehold => [:mux_sehold_din, :sel]

  instance :dff_din_d1, DffS337, SIZE: 152
  port :sehold_din => [:dff_din_d1, :din]
  port :clk => [:dff_din_d1, :clk]
  port [:dff_din_d1, :q] => :dff_din_d1_q
  port :se => [:dff_din_d1, :se]
  port :dff_din_d1_si => [:dff_din_d1, :si]

  sequential clock: :clk do
    _local_dout_1 = case_expr(sehold_rd_adr.resize(32), {
      31 => mem_read_expr(:dfq_mem, lit(31, width: 32), width: 152),
      30 => mem_read_expr(:dfq_mem, lit(30, width: 32), width: 152),
      29 => mem_read_expr(:dfq_mem, lit(29, width: 32), width: 152),
      28 => mem_read_expr(:dfq_mem, lit(28, width: 32), width: 152),
      27 => mem_read_expr(:dfq_mem, lit(27, width: 32), width: 152),
      26 => mem_read_expr(:dfq_mem, lit(26, width: 32), width: 152),
      25 => mem_read_expr(:dfq_mem, lit(25, width: 32), width: 152),
      24 => mem_read_expr(:dfq_mem, lit(24, width: 32), width: 152),
      23 => mem_read_expr(:dfq_mem, lit(23, width: 32), width: 152),
      22 => mem_read_expr(:dfq_mem, lit(22, width: 32), width: 152),
      21 => mem_read_expr(:dfq_mem, lit(21, width: 32), width: 152),
      20 => mem_read_expr(:dfq_mem, lit(20, width: 32), width: 152),
      19 => mem_read_expr(:dfq_mem, lit(19, width: 32), width: 152),
      18 => mem_read_expr(:dfq_mem, lit(18, width: 32), width: 152),
      17 => mem_read_expr(:dfq_mem, lit(17, width: 32), width: 152),
      16 => mem_read_expr(:dfq_mem, lit(16, width: 32), width: 152),
      15 => mem_read_expr(:dfq_mem, lit(15, width: 32), width: 152),
      14 => mem_read_expr(:dfq_mem, lit(14, width: 32), width: 152),
      13 => mem_read_expr(:dfq_mem, lit(13, width: 32), width: 152),
      12 => mem_read_expr(:dfq_mem, lit(12, width: 32), width: 152),
      11 => mem_read_expr(:dfq_mem, lit(11, width: 32), width: 152),
      10 => mem_read_expr(:dfq_mem, lit(10, width: 32), width: 152),
      9 => mem_read_expr(:dfq_mem, lit(9, width: 32), width: 152),
      8 => mem_read_expr(:dfq_mem, lit(8, width: 32), width: 152),
      7 => mem_read_expr(:dfq_mem, lit(7, width: 32), width: 152),
      6 => mem_read_expr(:dfq_mem, lit(6, width: 32), width: 152),
      5 => mem_read_expr(:dfq_mem, lit(5, width: 32), width: 152),
      4 => mem_read_expr(:dfq_mem, lit(4, width: 32), width: 152),
      3 => mem_read_expr(:dfq_mem, lit(3, width: 32), width: 152),
      2 => mem_read_expr(:dfq_mem, lit(2, width: 32), width: 152),
      1 => mem_read_expr(:dfq_mem, lit(1, width: 32), width: 152),
      0 => mem_read_expr(:dfq_mem, lit(0, width: 32), width: 152)
    }, default: local_dout, width: 152)
    local_dout <= mux(sehold_rd_en, mux((wr_vld & (sehold_wr_adr == sehold_rd_adr)), lit(0, width: 152), _local_dout_1), local_dout)
  end

  behavior do
    clk <= rclk
    wr_vld <= ((sehold_wr_en & (~rst_tri_en)) & reset_l)
    dout <= local_dout
    sehold_rd_en <= mux_sehold_rd_ctrl_dout[0]
    sehold_rd_adr <= mux_sehold_rd_ctrl_dout[5..1]
    mux_sehold_rd_ctrl_in0 <= cat(rd_adr, rd_en)
    mux_sehold_rd_ctrl_in1 <= cat(rd_adr_d1, rd_en_d1)
    dff_rd_ctrl_d1_din <= cat(sehold_rd_adr, sehold_rd_en)
    rd_en_d1 <= dff_rd_ctrl_d1_q[0]
    rd_adr_d1 <= dff_rd_ctrl_d1_q[5..1]
    dff_rd_ctrl_d1_si <= lit(0, width: 6)
    sehold_wr_en <= mux_sehold_wr_ctrl_dout[0]
    sehold_wr_adr <= mux_sehold_wr_ctrl_dout[5..1]
    mux_sehold_wr_ctrl_in0 <= cat(wr_adr, wr_en)
    mux_sehold_wr_ctrl_in1 <= cat(wr_adr_d1, wr_en_d1)
    dff_wr_ctrl_d1_din <= cat(sehold_wr_adr, sehold_wr_en)
    wr_en_d1 <= dff_wr_ctrl_d1_q[0]
    wr_adr_d1 <= dff_wr_ctrl_d1_q[5..1]
    dff_wr_ctrl_d1_si <= lit(0, width: 6)
    sehold_din <= mux_sehold_din_dout
    din_d1 <= dff_din_d1_q
    dff_din_d1_si <= lit(0, width: 152)
    so <= lit(0, width: 1)
  end
end
