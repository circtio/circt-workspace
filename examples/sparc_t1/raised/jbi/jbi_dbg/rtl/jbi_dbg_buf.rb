# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_dbg_buf.v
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

# design/sys/iop/jbi/jbi_dbg/rtl/jbi_dbg_buf.v:37 (fixed configuration)
class JbiDbgBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_dbg_buf"
  end

  output :dbgq_hi_rdata, width: 59
  output :dbgq_lo_rdata, width: 59
  input :clk
  input :hold
  input :testmux_sel
  input :scan_en
  input :csr_16x65array_margin, width: 5
  input :dbgq_hi_raddr, width: 5
  input :dbgq_lo_raddr, width: 5
  input :dbgq_hi_waddr, width: 5
  input :dbgq_lo_waddr, width: 5
  input :dbgq_hi_csn_wr
  input :dbgq_lo_csn_wr
  input :dbgq_hi_csn_rd
  input :dbgq_lo_csn_rd
  input :dbgq_hi_wdata, width: 59
  input :dbgq_lo_wdata, width: 59

  wire :dbgq_hi_csn_wr0
  wire :dbgq_hi_csn_wr1
  wire :dbgq_hi_rdata0, width: 59
  wire :dbgq_hi_rdata1, width: 59
  wire :dbgq_hi_rdata_sel
  wire :next_dbgq_hi_rdata_sel
  wire :dbgq_lo_csn_wr0
  wire :dbgq_lo_csn_wr1
  wire :dbgq_lo_rdata0, width: 59
  wire :dbgq_lo_rdata1, width: 59
  wire :dbgq_lo_rdata_sel
  wire :next_dbgq_lo_rdata_sel
  wire :dangle_hi0, width: 6
  wire :dangle_hi1, width: 6
  wire :dangle_lo0, width: 6
  wire :dangle_lo1, width: 6
  wire :u_dbg_hi_buf0_rd_a, width: 4
  wire :u_dbg_hi_buf0_wr_a, width: 4
  wire :u_dbg_hi_buf0_di, width: 65
  wire :u_dbg_hi_buf0_si
  wire :u_dbg_hi_buf0_sun_do, width: 65
  wire :u_dbg_hi_buf1_rd_a, width: 4
  wire :u_dbg_hi_buf1_wr_a, width: 4
  wire :u_dbg_hi_buf1_di, width: 65
  wire :u_dbg_hi_buf1_si
  wire :u_dbg_hi_buf1_sun_do, width: 65
  wire :u_dbg_lo_buf0_rd_a, width: 4
  wire :u_dbg_lo_buf0_wr_a, width: 4
  wire :u_dbg_lo_buf0_di, width: 65
  wire :u_dbg_lo_buf0_si
  wire :u_dbg_lo_buf0_sun_do, width: 65
  wire :u_dbg_lo_buf1_rd_a, width: 4
  wire :u_dbg_lo_buf1_wr_a, width: 4
  wire :u_dbg_lo_buf1_di, width: 65
  wire :u_dbg_lo_buf1_si
  wire :u_dbg_lo_buf1_sun_do, width: 65

  instance :u_dbg_hi_buf0, BwRf16x651
  port :clk => [:u_dbg_hi_buf0, :rd_clk]
  port :clk => [:u_dbg_hi_buf0, :wr_clk]
  port :dbgq_hi_csn_rd => [:u_dbg_hi_buf0, :csn_rd]
  port :dbgq_hi_csn_wr0 => [:u_dbg_hi_buf0, :csn_wr]
  port :hold => [:u_dbg_hi_buf0, :hold]
  port :testmux_sel => [:u_dbg_hi_buf0, :testmux_sel]
  port :scan_en => [:u_dbg_hi_buf0, :scan_en]
  port :csr_16x65array_margin => [:u_dbg_hi_buf0, :margin]
  port :u_dbg_hi_buf0_rd_a => [:u_dbg_hi_buf0, :rd_a]
  port :u_dbg_hi_buf0_wr_a => [:u_dbg_hi_buf0, :wr_a]
  port :u_dbg_hi_buf0_di => [:u_dbg_hi_buf0, :di]
  port :u_dbg_hi_buf0_si => [:u_dbg_hi_buf0, :si]
  port [:u_dbg_hi_buf0, :sun_do] => :u_dbg_hi_buf0_sun_do

  instance :u_dbg_hi_buf1, BwRf16x651
  port :clk => [:u_dbg_hi_buf1, :rd_clk]
  port :clk => [:u_dbg_hi_buf1, :wr_clk]
  port :dbgq_hi_csn_rd => [:u_dbg_hi_buf1, :csn_rd]
  port :dbgq_hi_csn_wr1 => [:u_dbg_hi_buf1, :csn_wr]
  port :hold => [:u_dbg_hi_buf1, :hold]
  port :testmux_sel => [:u_dbg_hi_buf1, :testmux_sel]
  port :scan_en => [:u_dbg_hi_buf1, :scan_en]
  port :csr_16x65array_margin => [:u_dbg_hi_buf1, :margin]
  port :u_dbg_hi_buf1_rd_a => [:u_dbg_hi_buf1, :rd_a]
  port :u_dbg_hi_buf1_wr_a => [:u_dbg_hi_buf1, :wr_a]
  port :u_dbg_hi_buf1_di => [:u_dbg_hi_buf1, :di]
  port :u_dbg_hi_buf1_si => [:u_dbg_hi_buf1, :si]
  port [:u_dbg_hi_buf1, :sun_do] => :u_dbg_hi_buf1_sun_do

  instance :u_dff_dbgq_hi_rdata_sel, DffNs, SIZE: 1
  port :next_dbgq_hi_rdata_sel => [:u_dff_dbgq_hi_rdata_sel, :din]
  port :clk => [:u_dff_dbgq_hi_rdata_sel, :clk]
  port [:u_dff_dbgq_hi_rdata_sel, :q] => :dbgq_hi_rdata_sel

  instance :u_dbg_lo_buf0, BwRf16x651
  port :clk => [:u_dbg_lo_buf0, :rd_clk]
  port :clk => [:u_dbg_lo_buf0, :wr_clk]
  port :dbgq_lo_csn_rd => [:u_dbg_lo_buf0, :csn_rd]
  port :dbgq_lo_csn_wr0 => [:u_dbg_lo_buf0, :csn_wr]
  port :hold => [:u_dbg_lo_buf0, :hold]
  port :testmux_sel => [:u_dbg_lo_buf0, :testmux_sel]
  port :scan_en => [:u_dbg_lo_buf0, :scan_en]
  port :csr_16x65array_margin => [:u_dbg_lo_buf0, :margin]
  port :u_dbg_lo_buf0_rd_a => [:u_dbg_lo_buf0, :rd_a]
  port :u_dbg_lo_buf0_wr_a => [:u_dbg_lo_buf0, :wr_a]
  port :u_dbg_lo_buf0_di => [:u_dbg_lo_buf0, :di]
  port :u_dbg_lo_buf0_si => [:u_dbg_lo_buf0, :si]
  port [:u_dbg_lo_buf0, :sun_do] => :u_dbg_lo_buf0_sun_do

  instance :u_dbg_lo_buf1, BwRf16x651
  port :clk => [:u_dbg_lo_buf1, :rd_clk]
  port :clk => [:u_dbg_lo_buf1, :wr_clk]
  port :dbgq_lo_csn_rd => [:u_dbg_lo_buf1, :csn_rd]
  port :dbgq_lo_csn_wr1 => [:u_dbg_lo_buf1, :csn_wr]
  port :hold => [:u_dbg_lo_buf1, :hold]
  port :testmux_sel => [:u_dbg_lo_buf1, :testmux_sel]
  port :scan_en => [:u_dbg_lo_buf1, :scan_en]
  port :csr_16x65array_margin => [:u_dbg_lo_buf1, :margin]
  port :u_dbg_lo_buf1_rd_a => [:u_dbg_lo_buf1, :rd_a]
  port :u_dbg_lo_buf1_wr_a => [:u_dbg_lo_buf1, :wr_a]
  port :u_dbg_lo_buf1_di => [:u_dbg_lo_buf1, :di]
  port :u_dbg_lo_buf1_si => [:u_dbg_lo_buf1, :si]
  port [:u_dbg_lo_buf1, :sun_do] => :u_dbg_lo_buf1_sun_do

  instance :u_dff_dbgq_lo_rdata_sel, DffNs, SIZE: 1
  port :next_dbgq_lo_rdata_sel => [:u_dff_dbgq_lo_rdata_sel, :din]
  port :clk => [:u_dff_dbgq_lo_rdata_sel, :clk]
  port [:u_dff_dbgq_lo_rdata_sel, :q] => :dbgq_lo_rdata_sel

  behavior do
    dbgq_hi_csn_wr0 <= (~((~dbgq_hi_csn_wr) & (~dbgq_hi_waddr[4])))
    dbgq_hi_csn_wr1 <= (~((~dbgq_hi_csn_wr) & dbgq_hi_waddr[4]))
    next_dbgq_hi_rdata_sel <= dbgq_hi_raddr[4]
    dbgq_hi_rdata <= mux(dbgq_hi_rdata_sel, dbgq_hi_rdata1, dbgq_hi_rdata0)
    dbgq_lo_csn_wr0 <= (~((~dbgq_lo_csn_wr) & (~dbgq_lo_waddr[4])))
    dbgq_lo_csn_wr1 <= (~((~dbgq_lo_csn_wr) & dbgq_lo_waddr[4]))
    next_dbgq_lo_rdata_sel <= dbgq_lo_raddr[4]
    dbgq_lo_rdata <= mux(dbgq_lo_rdata_sel, dbgq_lo_rdata1, dbgq_lo_rdata0)
    u_dbg_hi_buf0_rd_a <= dbgq_hi_raddr[3..0]
    u_dbg_hi_buf0_wr_a <= dbgq_hi_waddr[3..0]
    u_dbg_hi_buf0_di <= cat(lit(0, width: 1).replicate(6), dbgq_hi_wdata)
    u_dbg_hi_buf0_si <= lit(0, width: 1)
    dbgq_hi_rdata0 <= u_dbg_hi_buf0_sun_do[58..0]
    dangle_hi0 <= u_dbg_hi_buf0_sun_do[64..59]
    u_dbg_hi_buf1_rd_a <= dbgq_hi_raddr[3..0]
    u_dbg_hi_buf1_wr_a <= dbgq_hi_waddr[3..0]
    u_dbg_hi_buf1_di <= cat(lit(0, width: 1).replicate(6), dbgq_hi_wdata)
    u_dbg_hi_buf1_si <= lit(0, width: 1)
    dbgq_hi_rdata1 <= u_dbg_hi_buf1_sun_do[58..0]
    dangle_hi1 <= u_dbg_hi_buf1_sun_do[64..59]
    u_dbg_lo_buf0_rd_a <= dbgq_lo_raddr[3..0]
    u_dbg_lo_buf0_wr_a <= dbgq_lo_waddr[3..0]
    u_dbg_lo_buf0_di <= cat(lit(0, width: 1).replicate(6), dbgq_lo_wdata)
    u_dbg_lo_buf0_si <= lit(0, width: 1)
    dbgq_lo_rdata0 <= u_dbg_lo_buf0_sun_do[58..0]
    dangle_lo0 <= u_dbg_lo_buf0_sun_do[64..59]
    u_dbg_lo_buf1_rd_a <= dbgq_lo_raddr[3..0]
    u_dbg_lo_buf1_wr_a <= dbgq_lo_waddr[3..0]
    u_dbg_lo_buf1_di <= cat(lit(0, width: 1).replicate(6), dbgq_lo_wdata)
    u_dbg_lo_buf1_si <= lit(0, width: 1)
    dbgq_lo_rdata1 <= u_dbg_lo_buf1_sun_do[58..0]
    dangle_lo1 <= u_dbg_lo_buf1_sun_do[64..59]
  end
end
