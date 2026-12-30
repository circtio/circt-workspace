# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_dbg_iob.v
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

# design/sys/iop/iobdg/iobdg_dbg/rtl/iobdg_dbg_iob.v:41 (fixed configuration)
class IobdgDbgIob < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_dbg_iob"
  end

  output :iob_dbg_bus, width: 44
  output :iob_jbi_pio_data_d1, width: 64
  output :jbi_iob_pio_data_d1, width: 16
  input :rst_l
  input :clk
  input :c2i_packet, width: 128
  input :ucb_buf_acpt
  input :creg_dbg_iob_vis_ctrl, width: 64
  input :iob_clk_vld
  input :iob_clk_data, width: 4
  input :clk_iob_stall
  input :iob_dram02_vld
  input :iob_dram02_data, width: 4
  input :dram02_iob_stall
  input :iob_dram13_vld
  input :iob_dram13_data, width: 4
  input :dram13_iob_stall
  input :iob_jbi_pio_vld
  input :iob_jbi_pio_data, width: 64
  input :jbi_iob_pio_stall
  input :iob_jbi_spi_vld
  input :iob_jbi_spi_data, width: 4
  input :jbi_iob_spi_stall
  input :iob_tap_vld
  input :iob_tap_data, width: 8
  input :tap_iob_stall
  input :clk_iob_vld
  input :clk_iob_data, width: 4
  input :iob_clk_stall
  input :dram02_iob_vld
  input :dram02_iob_data, width: 4
  input :iob_dram02_stall
  input :dram13_iob_vld
  input :dram13_iob_data, width: 4
  input :iob_dram13_stall
  input :jbi_iob_pio_vld
  input :jbi_iob_pio_data, width: 16
  input :iob_jbi_pio_stall
  input :jbi_iob_spi_vld
  input :jbi_iob_spi_data, width: 4
  input :iob_jbi_spi_stall
  input :tap_iob_vld
  input :tap_iob_data, width: 8
  input :iob_tap_stall

  wire :c2i_packet_d1, width: 128
  wire :ucb_buf_acpt_d1
  wire :c2i_packet_addr_d1, width: 40
  wire :c2i_packet_cputhr_d1, width: 5
  wire :c2i_packet_src_d1
  wire :c2i_packet_tt_d1, width: 2
  wire :iob_clk_vld_d1
  wire :iob_clk_data_d1, width: 4
  wire :clk_iob_stall_d1
  wire :iob_dram02_vld_d1
  wire :iob_dram02_data_d1, width: 4
  wire :dram02_iob_stall_d1
  wire :iob_dram13_vld_d1
  wire :iob_dram13_data_d1, width: 4
  wire :dram13_iob_stall_d1
  wire :iob_jbi_pio_vld_d1
  wire :jbi_iob_pio_stall_d1
  wire :iob_jbi_spi_vld_d1
  wire :iob_jbi_spi_data_d1, width: 4
  wire :jbi_iob_spi_stall_d1
  wire :iob_tap_vld_d1
  wire :iob_tap_data_d1, width: 8
  wire :tap_iob_stall_d1
  wire :clk_iob_vld_d1
  wire :clk_iob_data_d1, width: 4
  wire :iob_clk_stall_d1
  wire :dram02_iob_vld_d1
  wire :dram02_iob_data_d1, width: 4
  wire :iob_dram02_stall_d1
  wire :dram13_iob_vld_d1
  wire :dram13_iob_data_d1, width: 4
  wire :iob_dram13_stall_d1
  wire :jbi_iob_pio_vld_d1
  wire :iob_jbi_pio_stall_d1
  wire :jbi_iob_spi_vld_d1
  wire :jbi_iob_spi_data_d1, width: 4
  wire :iob_jbi_spi_stall_d1
  wire :tap_iob_vld_d1
  wire :tap_iob_data_d1, width: 8
  wire :iob_tap_stall_d1

  instance :c2i_packet_d1_ff, DffNs64, SIZE: 128
  port :c2i_packet => [:c2i_packet_d1_ff, :din]
  port :clk => [:c2i_packet_d1_ff, :clk]
  port [:c2i_packet_d1_ff, :q] => :c2i_packet_d1

  instance :ucb_buf_acpt_d1_ff, DffNs, SIZE: 1
  port :ucb_buf_acpt => [:ucb_buf_acpt_d1_ff, :din]
  port :clk => [:ucb_buf_acpt_d1_ff, :clk]
  port [:ucb_buf_acpt_d1_ff, :q] => :ucb_buf_acpt_d1

  instance :iob_clk_vld_d1_ff, DffNs, SIZE: 1
  port :iob_clk_vld => [:iob_clk_vld_d1_ff, :din]
  port :clk => [:iob_clk_vld_d1_ff, :clk]
  port [:iob_clk_vld_d1_ff, :q] => :iob_clk_vld_d1

  instance :iob_clk_data_d1_ff, DffNs25, SIZE: 4
  port :iob_clk_data => [:iob_clk_data_d1_ff, :din]
  port :clk => [:iob_clk_data_d1_ff, :clk]
  port [:iob_clk_data_d1_ff, :q] => :iob_clk_data_d1

  instance :clk_iob_stall_d1_ff, DffNs, SIZE: 1
  port :clk_iob_stall => [:clk_iob_stall_d1_ff, :din]
  port :clk => [:clk_iob_stall_d1_ff, :clk]
  port [:clk_iob_stall_d1_ff, :q] => :clk_iob_stall_d1

  instance :iob_dram02_vld_d1_ff, DffNs, SIZE: 1
  port :iob_dram02_vld => [:iob_dram02_vld_d1_ff, :din]
  port :clk => [:iob_dram02_vld_d1_ff, :clk]
  port [:iob_dram02_vld_d1_ff, :q] => :iob_dram02_vld_d1

  instance :iob_dram02_data_d1_ff, DffNs25, SIZE: 4
  port :iob_dram02_data => [:iob_dram02_data_d1_ff, :din]
  port :clk => [:iob_dram02_data_d1_ff, :clk]
  port [:iob_dram02_data_d1_ff, :q] => :iob_dram02_data_d1

  instance :dram02_iob_stall_d1_ff, DffNs, SIZE: 1
  port :dram02_iob_stall => [:dram02_iob_stall_d1_ff, :din]
  port :clk => [:dram02_iob_stall_d1_ff, :clk]
  port [:dram02_iob_stall_d1_ff, :q] => :dram02_iob_stall_d1

  instance :iob_dram13_vld_d1_ff, DffNs, SIZE: 1
  port :iob_dram13_vld => [:iob_dram13_vld_d1_ff, :din]
  port :clk => [:iob_dram13_vld_d1_ff, :clk]
  port [:iob_dram13_vld_d1_ff, :q] => :iob_dram13_vld_d1

  instance :iob_dram13_data_d1_ff, DffNs25, SIZE: 4
  port :iob_dram13_data => [:iob_dram13_data_d1_ff, :din]
  port :clk => [:iob_dram13_data_d1_ff, :clk]
  port [:iob_dram13_data_d1_ff, :q] => :iob_dram13_data_d1

  instance :dram13_iob_stall_d1_ff, DffNs, SIZE: 1
  port :dram13_iob_stall => [:dram13_iob_stall_d1_ff, :din]
  port :clk => [:dram13_iob_stall_d1_ff, :clk]
  port [:dram13_iob_stall_d1_ff, :q] => :dram13_iob_stall_d1

  instance :iob_jbi_pio_vld_d1_ff, DffNs, SIZE: 1
  port :iob_jbi_pio_vld => [:iob_jbi_pio_vld_d1_ff, :din]
  port :clk => [:iob_jbi_pio_vld_d1_ff, :clk]
  port [:iob_jbi_pio_vld_d1_ff, :q] => :iob_jbi_pio_vld_d1

  instance :iob_jbi_pio_data_d1_ff, DffNs13, SIZE: 64
  port :iob_jbi_pio_data => [:iob_jbi_pio_data_d1_ff, :din]
  port :clk => [:iob_jbi_pio_data_d1_ff, :clk]
  port [:iob_jbi_pio_data_d1_ff, :q] => :iob_jbi_pio_data_d1

  instance :jbi_iob_pio_stall_d1_ff, DffNs, SIZE: 1
  port :jbi_iob_pio_stall => [:jbi_iob_pio_stall_d1_ff, :din]
  port :clk => [:jbi_iob_pio_stall_d1_ff, :clk]
  port [:jbi_iob_pio_stall_d1_ff, :q] => :jbi_iob_pio_stall_d1

  instance :iob_jbi_spi_vld_d1_ff, DffNs, SIZE: 1
  port :iob_jbi_spi_vld => [:iob_jbi_spi_vld_d1_ff, :din]
  port :clk => [:iob_jbi_spi_vld_d1_ff, :clk]
  port [:iob_jbi_spi_vld_d1_ff, :q] => :iob_jbi_spi_vld_d1

  instance :iob_jbi_spi_data_d1_ff, DffNs25, SIZE: 4
  port :iob_jbi_spi_data => [:iob_jbi_spi_data_d1_ff, :din]
  port :clk => [:iob_jbi_spi_data_d1_ff, :clk]
  port [:iob_jbi_spi_data_d1_ff, :q] => :iob_jbi_spi_data_d1

  instance :jbi_iob_spi_stall_d1_ff, DffNs, SIZE: 1
  port :jbi_iob_spi_stall => [:jbi_iob_spi_stall_d1_ff, :din]
  port :clk => [:jbi_iob_spi_stall_d1_ff, :clk]
  port [:jbi_iob_spi_stall_d1_ff, :q] => :jbi_iob_spi_stall_d1

  instance :iob_tap_vld_d1_ff, DffNs, SIZE: 1
  port :iob_tap_vld => [:iob_tap_vld_d1_ff, :din]
  port :clk => [:iob_tap_vld_d1_ff, :clk]
  port [:iob_tap_vld_d1_ff, :q] => :iob_tap_vld_d1

  instance :iob_tap_data_d1_ff, DffNs220, SIZE: 8
  port :iob_tap_data => [:iob_tap_data_d1_ff, :din]
  port :clk => [:iob_tap_data_d1_ff, :clk]
  port [:iob_tap_data_d1_ff, :q] => :iob_tap_data_d1

  instance :tap_iob_stall_d1_ff, DffNs, SIZE: 1
  port :tap_iob_stall => [:tap_iob_stall_d1_ff, :din]
  port :clk => [:tap_iob_stall_d1_ff, :clk]
  port [:tap_iob_stall_d1_ff, :q] => :tap_iob_stall_d1

  instance :clk_iob_vld_d1_ff, DffNs, SIZE: 1
  port :clk_iob_vld => [:clk_iob_vld_d1_ff, :din]
  port :clk => [:clk_iob_vld_d1_ff, :clk]
  port [:clk_iob_vld_d1_ff, :q] => :clk_iob_vld_d1

  instance :clk_iob_data_d1_ff, DffNs25, SIZE: 4
  port :clk_iob_data => [:clk_iob_data_d1_ff, :din]
  port :clk => [:clk_iob_data_d1_ff, :clk]
  port [:clk_iob_data_d1_ff, :q] => :clk_iob_data_d1

  instance :iob_clk_stall_d1_ff, DffNs, SIZE: 1
  port :iob_clk_stall => [:iob_clk_stall_d1_ff, :din]
  port :clk => [:iob_clk_stall_d1_ff, :clk]
  port [:iob_clk_stall_d1_ff, :q] => :iob_clk_stall_d1

  instance :dram02_iob_vld_d1_ff, DffNs, SIZE: 1
  port :dram02_iob_vld => [:dram02_iob_vld_d1_ff, :din]
  port :clk => [:dram02_iob_vld_d1_ff, :clk]
  port [:dram02_iob_vld_d1_ff, :q] => :dram02_iob_vld_d1

  instance :dram02_iob_data_d1_ff, DffNs25, SIZE: 4
  port :dram02_iob_data => [:dram02_iob_data_d1_ff, :din]
  port :clk => [:dram02_iob_data_d1_ff, :clk]
  port [:dram02_iob_data_d1_ff, :q] => :dram02_iob_data_d1

  instance :iob_dram02_stall_d1_ff, DffNs, SIZE: 1
  port :iob_dram02_stall => [:iob_dram02_stall_d1_ff, :din]
  port :clk => [:iob_dram02_stall_d1_ff, :clk]
  port [:iob_dram02_stall_d1_ff, :q] => :iob_dram02_stall_d1

  instance :dram13_iob_vld_d1_ff, DffNs, SIZE: 1
  port :dram13_iob_vld => [:dram13_iob_vld_d1_ff, :din]
  port :clk => [:dram13_iob_vld_d1_ff, :clk]
  port [:dram13_iob_vld_d1_ff, :q] => :dram13_iob_vld_d1

  instance :dram13_iob_data_d1_ff, DffNs25, SIZE: 4
  port :dram13_iob_data => [:dram13_iob_data_d1_ff, :din]
  port :clk => [:dram13_iob_data_d1_ff, :clk]
  port [:dram13_iob_data_d1_ff, :q] => :dram13_iob_data_d1

  instance :iob_dram13_stall_d1_ff, DffNs, SIZE: 1
  port :iob_dram13_stall => [:iob_dram13_stall_d1_ff, :din]
  port :clk => [:iob_dram13_stall_d1_ff, :clk]
  port [:iob_dram13_stall_d1_ff, :q] => :iob_dram13_stall_d1

  instance :jbi_iob_pio_vld_d1_ff, DffNs, SIZE: 1
  port :jbi_iob_pio_vld => [:jbi_iob_pio_vld_d1_ff, :din]
  port :clk => [:jbi_iob_pio_vld_d1_ff, :clk]
  port [:jbi_iob_pio_vld_d1_ff, :q] => :jbi_iob_pio_vld_d1

  instance :jbi_iob_pio_data_d1_ff, DffNs232, SIZE: 16
  port :jbi_iob_pio_data => [:jbi_iob_pio_data_d1_ff, :din]
  port :clk => [:jbi_iob_pio_data_d1_ff, :clk]
  port [:jbi_iob_pio_data_d1_ff, :q] => :jbi_iob_pio_data_d1

  instance :iob_jbi_pio_stall_d1_ff, DffNs, SIZE: 1
  port :iob_jbi_pio_stall => [:iob_jbi_pio_stall_d1_ff, :din]
  port :clk => [:iob_jbi_pio_stall_d1_ff, :clk]
  port [:iob_jbi_pio_stall_d1_ff, :q] => :iob_jbi_pio_stall_d1

  instance :jbi_iob_spi_vld_d1_ff, DffNs, SIZE: 1
  port :jbi_iob_spi_vld => [:jbi_iob_spi_vld_d1_ff, :din]
  port :clk => [:jbi_iob_spi_vld_d1_ff, :clk]
  port [:jbi_iob_spi_vld_d1_ff, :q] => :jbi_iob_spi_vld_d1

  instance :jbi_iob_spi_data_d1_ff, DffNs25, SIZE: 4
  port :jbi_iob_spi_data => [:jbi_iob_spi_data_d1_ff, :din]
  port :clk => [:jbi_iob_spi_data_d1_ff, :clk]
  port [:jbi_iob_spi_data_d1_ff, :q] => :jbi_iob_spi_data_d1

  instance :iob_jbi_spi_stall_d1_ff, DffNs, SIZE: 1
  port :iob_jbi_spi_stall => [:iob_jbi_spi_stall_d1_ff, :din]
  port :clk => [:iob_jbi_spi_stall_d1_ff, :clk]
  port [:iob_jbi_spi_stall_d1_ff, :q] => :iob_jbi_spi_stall_d1

  instance :tap_iob_vld_d1_ff, DffNs, SIZE: 1
  port :tap_iob_vld => [:tap_iob_vld_d1_ff, :din]
  port :clk => [:tap_iob_vld_d1_ff, :clk]
  port [:tap_iob_vld_d1_ff, :q] => :tap_iob_vld_d1

  instance :tap_iob_data_d1_ff, DffNs220, SIZE: 8
  port :tap_iob_data => [:tap_iob_data_d1_ff, :din]
  port :clk => [:tap_iob_data_d1_ff, :clk]
  port [:tap_iob_data_d1_ff, :q] => :tap_iob_data_d1

  instance :iob_tap_stall_d1_ff, DffNs, SIZE: 1
  port :iob_tap_stall => [:iob_tap_stall_d1_ff, :din]
  port :clk => [:iob_tap_stall_d1_ff, :clk]
  port [:iob_tap_stall_d1_ff, :q] => :iob_tap_stall_d1

  behavior do
    c2i_packet_addr_d1 <= c2i_packet_d1[54..15]
    c2i_packet_cputhr_d1 <= c2i_packet_d1[8..4]
    c2i_packet_src_d1 <= (c2i_packet_d1[11..10] == lit(1, width: 2))
    c2i_packet_tt_d1 <= case_expr(c2i_packet_d1[3..0], {
      4 => lit(0, width: 2),
      5 => lit(1, width: 2),
      6 => lit(2, width: 2)
    }, default: lit(3, width: 2), width: 2)
    _iob_dbg_bus_1 = cat(
      jbi_iob_spi_vld_d1, iob_jbi_spi_stall_d1, iob_jbi_spi_vld_d1, jbi_iob_spi_stall_d1,
      dram13_iob_vld_d1, iob_dram13_stall_d1, iob_dram13_vld_d1, dram13_iob_stall_d1,
      dram02_iob_vld_d1, iob_dram02_stall_d1, iob_dram02_vld_d1, dram02_iob_stall_d1,
      dram13_iob_data_d1, iob_dram13_data_d1, dram02_iob_data_d1, iob_dram02_data_d1,
      lit(0, width: 8), jbi_iob_spi_data_d1, iob_jbi_spi_data_d1
    )
    _iob_dbg_bus_2 = cat(
      tap_iob_vld_d1, iob_tap_stall_d1, iob_tap_vld_d1, tap_iob_stall_d1, lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), clk_iob_vld_d1, iob_clk_stall_d1,
      iob_clk_vld_d1, clk_iob_stall_d1, lit(0, width: 4), lit(0, width: 4), clk_iob_data_d1,
      iob_clk_data_d1, tap_iob_data_d1, iob_tap_data_d1
    )
    _iob_dbg_bus_3 = cat(
      jbi_iob_pio_vld_d1, iob_jbi_pio_stall_d1, iob_jbi_pio_vld_d1, jbi_iob_pio_stall_d1,
      lit(0, width: 24), jbi_iob_pio_data_d1
    )
    _iob_dbg_bus_4 = cat(
      jbi_iob_pio_vld_d1, iob_jbi_pio_stall_d1, iob_jbi_pio_vld_d1, jbi_iob_pio_stall_d1,
      jbi_iob_pio_data_d1[15..8], iob_jbi_pio_data_d1[63..32]
    )
    _iob_dbg_bus_5 = cat(
      jbi_iob_pio_vld_d1, iob_jbi_pio_stall_d1, iob_jbi_pio_vld_d1, jbi_iob_pio_stall_d1,
      jbi_iob_pio_data_d1[7..0], iob_jbi_pio_data_d1[31..0]
    )
    _iob_dbg_bus_6 = cat(
      ucb_buf_acpt_d1, c2i_packet_tt_d1, c2i_packet_src_d1, c2i_packet_cputhr_d1,
      c2i_packet_addr_d1[37..3]
    )
    iob_dbg_bus <= case_expr(creg_dbg_iob_vis_ctrl[3..0], {
      7 => _iob_dbg_bus_1,
      6 => _iob_dbg_bus_2,
      3 => _iob_dbg_bus_3,
      2 => _iob_dbg_bus_4,
      1 => _iob_dbg_bus_5,
      0 => _iob_dbg_bus_6
    }, default: lit(0, width: 44), width: 44)
  end
end
