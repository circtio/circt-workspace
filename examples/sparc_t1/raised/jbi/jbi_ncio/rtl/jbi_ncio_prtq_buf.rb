# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio_prtq_buf.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio_prtq_buf.v:36 (fixed configuration)
class JbiNcioPrtqBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio_prtq_buf"
  end

  output :prtq_rdata, width: 139
  input :clk
  input :hold
  input :testmux_sel
  input :scan_en
  input :csr_16x81array_margin, width: 5
  input :csr_16x65array_margin, width: 5
  input :prtq_csn_wr
  input :prtq_csn_rd
  input :prtq_waddr, width: 4
  input :prtq_raddr, width: 4
  input :prtq_wdata, width: 139

  wire :dangle, width: 7
  wire :u_prtq_buf0_di, width: 81
  wire :u_prtq_buf0_si
  wire :u_prtq_buf0_listen_out, width: 81
  wire :u_prtq_buf1_di, width: 65
  wire :u_prtq_buf1_si
  wire :u_prtq_buf1_listen_out, width: 65
  wire :prtq_rdata_138_81, width: 58

  instance :u_prtq_buf0, BwRf16x81
  port :clk => [:u_prtq_buf0, :rd_clk]
  port :clk => [:u_prtq_buf0, :wr_clk]
  port :prtq_csn_rd => [:u_prtq_buf0, :csn_rd]
  port :prtq_csn_wr => [:u_prtq_buf0, :csn_wr]
  port :hold => [:u_prtq_buf0, :hold]
  port :testmux_sel => [:u_prtq_buf0, :testmux_sel]
  port :scan_en => [:u_prtq_buf0, :scan_en]
  port :csr_16x81array_margin => [:u_prtq_buf0, :margin]
  port :prtq_raddr => [:u_prtq_buf0, :rd_a]
  port :prtq_waddr => [:u_prtq_buf0, :wr_a]
  port :u_prtq_buf0_di => [:u_prtq_buf0, :di]
  port :u_prtq_buf0_si => [:u_prtq_buf0, :si]
  port [:u_prtq_buf0, :listen_out] => :u_prtq_buf0_listen_out

  instance :u_prtq_buf1, BwRf16x651
  port :clk => [:u_prtq_buf1, :rd_clk]
  port :clk => [:u_prtq_buf1, :wr_clk]
  port :prtq_csn_rd => [:u_prtq_buf1, :csn_rd]
  port :prtq_csn_wr => [:u_prtq_buf1, :csn_wr]
  port :hold => [:u_prtq_buf1, :hold]
  port :testmux_sel => [:u_prtq_buf1, :testmux_sel]
  port :scan_en => [:u_prtq_buf1, :scan_en]
  port :csr_16x65array_margin => [:u_prtq_buf1, :margin]
  port :prtq_raddr => [:u_prtq_buf1, :rd_a]
  port :prtq_waddr => [:u_prtq_buf1, :wr_a]
  port :u_prtq_buf1_di => [:u_prtq_buf1, :di]
  port :u_prtq_buf1_si => [:u_prtq_buf1, :si]
  port [:u_prtq_buf1, :listen_out] => :u_prtq_buf1_listen_out

  behavior do
    u_prtq_buf0_di <= prtq_wdata[80..0]
    u_prtq_buf0_si <= lit(0, width: 1)
    u_prtq_buf1_di <= cat(lit(0, width: 1).replicate(7), prtq_wdata[138..81])
    u_prtq_buf1_si <= lit(0, width: 1)
    dangle <= u_prtq_buf1_listen_out[64..58]
    prtq_rdata_138_81 <= u_prtq_buf1_listen_out[57..0]
    prtq_rdata <= cat(prtq_rdata_138_81, u_prtq_buf0_listen_out)
  end
end
