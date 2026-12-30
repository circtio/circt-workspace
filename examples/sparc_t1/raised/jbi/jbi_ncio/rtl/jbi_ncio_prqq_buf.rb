# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio_prqq_buf.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio_prqq_buf.v:37 (fixed configuration)
class JbiNcioPrqqBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio_prqq_buf"
  end

  output :prqq_rdata, width: 77
  input :clk
  input :hold
  input :testmux_sel
  input :scan_en
  input :csr_16x81array_margin, width: 5
  input :prqq_csn_wr
  input :prqq_csn_rd
  input :prqq_waddr, width: 4
  input :prqq_raddr, width: 4
  input :prqq_wdata, width: 77

  wire :dangle, width: 4
  wire :u_prqq_buf_di, width: 81
  wire :u_prqq_buf_si
  wire :u_prqq_buf_sun_do, width: 81

  instance :u_prqq_buf, BwRf16x81
  port :clk => [:u_prqq_buf, :rd_clk]
  port :clk => [:u_prqq_buf, :wr_clk]
  port :prqq_csn_rd => [:u_prqq_buf, :csn_rd]
  port :prqq_csn_wr => [:u_prqq_buf, :csn_wr]
  port :hold => [:u_prqq_buf, :hold]
  port :testmux_sel => [:u_prqq_buf, :testmux_sel]
  port :scan_en => [:u_prqq_buf, :scan_en]
  port :csr_16x81array_margin => [:u_prqq_buf, :margin]
  port :prqq_raddr => [:u_prqq_buf, :rd_a]
  port :prqq_waddr => [:u_prqq_buf, :wr_a]
  port :u_prqq_buf_di => [:u_prqq_buf, :di]
  port :u_prqq_buf_si => [:u_prqq_buf, :si]
  port [:u_prqq_buf, :sun_do] => :u_prqq_buf_sun_do

  behavior do
    u_prqq_buf_di <= cat(lit(0, width: 1).replicate(4), prqq_wdata)
    u_prqq_buf_si <= lit(0, width: 1)
    prqq_rdata <= u_prqq_buf_sun_do[76..0]
    dangle <= u_prqq_buf_sun_do[80..77]
  end
end
