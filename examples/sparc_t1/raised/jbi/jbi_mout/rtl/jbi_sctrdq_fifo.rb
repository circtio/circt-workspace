# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_sctrdq_fifo.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_sctrdq_fifo.v:49 (fixed configuration)
class JbiSctrdqFifo < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_sctrdq_fifo"
  end

  output :full
  output :dout, width: 138
  output :empty
  input :enqueue
  input :din, width: 138
  input :cclk
  input :tx_en
  input :crst_l
  input :dequeue
  input :clk
  input :rst_l
  input :hold
  input :testmux_sel
  input :rst_tri_en
  input :arst_l

  wire :rd_enb
  wire :wr_addr_presync, width: 5
  wire :wr_addr_sync, width: 5
  wire :rd_addr_presync, width: 5
  wire :rd_addr_sync, width: 5
  wire :ram_wr_addr_m1, width: 5
  wire :next_ram_wr_addr_m1, width: 5
  wire :ram_rd_addr, width: 5
  wire :next_ram_rd_addr, width: 5
  wire :ram_rd_addr_m1, width: 5
  wire :unused, width: 22
  wire :rd_enb_m1
  wire :next_rd_enb
  wire :next_wr_addr_presync, width: 5
  wire :wr_addr_presync_en
  wire :next_wr_addr_sync, width: 5
  wire :next_rd_addr_presync, width: 5
  wire :next_rd_addr_sync, width: 5
  wire :array_scan_dout, width: 160
  wire :array_scan_wr_adr, width: 4
  wire :array_scan_din, width: 160
  wire :array_scan_rd_adr, width: 4

  instance :ram_wr_addr_m1_reg, DffrlNs188, SIZE: 5
  port :next_ram_wr_addr_m1 => [:ram_wr_addr_m1_reg, :din]
  port :cclk => [:ram_wr_addr_m1_reg, :clk]
  port :crst_l => [:ram_wr_addr_m1_reg, :rst_l]
  port [:ram_wr_addr_m1_reg, :q] => :ram_wr_addr_m1

  instance :ram_rd_addr_reg, DffrlNs188, SIZE: 5
  port :next_ram_rd_addr => [:ram_rd_addr_reg, :din]
  port :clk => [:ram_rd_addr_reg, :clk]
  port :rst_l => [:ram_rd_addr_reg, :rst_l]
  port [:ram_rd_addr_reg, :q] => :ram_rd_addr

  instance :array_scan, Jbi1r1w16x160
  port [:array_scan, :dout] => :array_scan_dout
  port :cclk => [:array_scan, :wrclk]
  port :enqueue => [:array_scan, :wr_en]
  port :array_scan_wr_adr => [:array_scan, :wr_adr]
  port :array_scan_din => [:array_scan, :din]
  port :clk => [:array_scan, :rdclk]
  port :rd_enb_m1 => [:array_scan, :read_en]
  port :array_scan_rd_adr => [:array_scan, :rd_adr]
  port :arst_l => [:array_scan, :rst_l]
  port :hold => [:array_scan, :hold]
  port :testmux_sel => [:array_scan, :testmux_sel]
  port :rst_tri_en => [:array_scan, :rst_tri_en]

  instance :rd_enb_reg, DffNs, SIZE: 1
  port :next_rd_enb => [:rd_enb_reg, :din]
  port :clk => [:rd_enb_reg, :clk]
  port [:rd_enb_reg, :q] => :rd_enb

  instance :wr_addr_presync_reg, DffeNs46, SIZE: 5
  port :next_wr_addr_presync => [:wr_addr_presync_reg, :din]
  port :wr_addr_presync_en => [:wr_addr_presync_reg, :en]
  port :cclk => [:wr_addr_presync_reg, :clk]
  port [:wr_addr_presync_reg, :q] => :wr_addr_presync

  instance :wr_addr_sync_reg, DffNs45, SIZE: 5
  port :next_wr_addr_sync => [:wr_addr_sync_reg, :din]
  port :clk => [:wr_addr_sync_reg, :clk]
  port [:wr_addr_sync_reg, :q] => :wr_addr_sync

  instance :rd_addr_presync_reg, DffNs45, SIZE: 5
  port :next_rd_addr_presync => [:rd_addr_presync_reg, :din]
  port :clk => [:rd_addr_presync_reg, :clk]
  port [:rd_addr_presync_reg, :q] => :rd_addr_presync

  instance :rd_addr_sync_reg, DffNs45, SIZE: 5
  port :next_rd_addr_sync => [:rd_addr_sync_reg, :din]
  port :cclk => [:rd_addr_sync_reg, :clk]
  port [:rd_addr_sync_reg, :q] => :rd_addr_sync

  behavior do
    next_ram_wr_addr_m1 <= mux(enqueue, (ram_wr_addr_m1 + lit(1, width: 5)).resize(5), ram_wr_addr_m1)
    next_ram_rd_addr <= mux(dequeue, (ram_rd_addr + lit(1, width: 5)).resize(5), ram_rd_addr)
    ram_rd_addr_m1 <= next_ram_rd_addr
    full <= ((rd_addr_sync[3..0] == ram_wr_addr_m1[3..0]) & (rd_addr_sync[4] != ram_wr_addr_m1[4]))
    empty <= ((ram_rd_addr == wr_addr_sync) | (~rd_enb))
    rd_enb_m1 <= (ram_rd_addr_m1 != wr_addr_sync)
    next_rd_enb <= rd_enb_m1
    next_wr_addr_presync <= ram_wr_addr_m1
    wr_addr_presync_en <= tx_en
    next_wr_addr_sync <= wr_addr_presync
    next_rd_addr_presync <= ram_rd_addr
    next_rd_addr_sync <= rd_addr_presync
    dout <= array_scan_dout[137..0]
    unused <= array_scan_dout[159..138]
    array_scan_wr_adr <= ram_wr_addr_m1[3..0]
    array_scan_din <= cat(lit(0, width: 22), din)
    array_scan_rd_adr <= ram_rd_addr_m1[3..0]
  end
end
