# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_rq_rhq_buf.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_rq_rhq_buf.v:36 (fixed configuration)
class JbiMinRqRhqBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_rq_rhq_buf"
  end

  output :rhq_rdata, width: 64
  input :clk
  input :cpu_clk
  input :hold
  input :csr_16x65array_margin, width: 5
  input :testmux_sel
  input :rhq_csn_wr
  input :rhq_csn_rd
  input :rhq_waddr, width: 4
  input :rhq_raddr, width: 4
  input :wdq_rhq_wdata, width: 64

  wire :dangle
  wire :u_rhq_buf_scan_en
  wire :u_rhq_buf_di, width: 65
  wire :u_rhq_buf_si
  wire :u_rhq_buf_listen_out, width: 65

  instance :u_rhq_buf, BwRf16x65
  port :cpu_clk => [:u_rhq_buf, :rd_clk]
  port :clk => [:u_rhq_buf, :wr_clk]
  port :rhq_csn_rd => [:u_rhq_buf, :csn_rd]
  port :rhq_csn_wr => [:u_rhq_buf, :csn_wr]
  port :hold => [:u_rhq_buf, :hold]
  port :testmux_sel => [:u_rhq_buf, :testmux_sel]
  port :u_rhq_buf_scan_en => [:u_rhq_buf, :scan_en]
  port :csr_16x65array_margin => [:u_rhq_buf, :margin]
  port :rhq_raddr => [:u_rhq_buf, :rd_a]
  port :rhq_waddr => [:u_rhq_buf, :wr_a]
  port :u_rhq_buf_di => [:u_rhq_buf, :di]
  port :u_rhq_buf_si => [:u_rhq_buf, :si]
  port [:u_rhq_buf, :listen_out] => :u_rhq_buf_listen_out

  behavior do
    u_rhq_buf_scan_en <= lit(0, width: 1)
    u_rhq_buf_di <= cat(lit(0, width: 1), wdq_rhq_wdata)
    u_rhq_buf_si <= lit(0, width: 1)
    rhq_rdata <= u_rhq_buf_listen_out[63..0]
    dangle <= u_rhq_buf_listen_out[64]
  end
end
