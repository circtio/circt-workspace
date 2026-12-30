# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_rq_rdq_buf.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_rq_rdq_buf.v:35 (fixed configuration)
class JbiMinRqRdqBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_rq_rdq_buf"
  end

  output :rdq_rdata, width: 156
  input :clk
  input :cpu_clk
  input :arst_l
  input :hold
  input :rst_tri_en
  input :rdq_wr_en
  input :rdq_rd_en
  input :rdq_waddr, width: 4
  input :rdq_raddr, width: 4
  input :wdq_rdq_wdata, width: 156

  wire :dangle, width: 4
  wire :u_rdq_buf_dout, width: 160
  wire :u_rdq_buf_din, width: 160
  wire :u_rdq_buf_testmux_sel

  instance :u_rdq_buf, Jbi1r1w16x160
  port [:u_rdq_buf, :dout] => :u_rdq_buf_dout
  port :clk => [:u_rdq_buf, :wrclk]
  port :rdq_wr_en => [:u_rdq_buf, :wr_en]
  port :rdq_waddr => [:u_rdq_buf, :wr_adr]
  port :u_rdq_buf_din => [:u_rdq_buf, :din]
  port :cpu_clk => [:u_rdq_buf, :rdclk]
  port :rdq_rd_en => [:u_rdq_buf, :read_en]
  port :rdq_raddr => [:u_rdq_buf, :rd_adr]
  port :arst_l => [:u_rdq_buf, :rst_l]
  port :hold => [:u_rdq_buf, :hold]
  port :u_rdq_buf_testmux_sel => [:u_rdq_buf, :testmux_sel]
  port :rst_tri_en => [:u_rdq_buf, :rst_tri_en]

  behavior do
    rdq_rdata <= u_rdq_buf_dout[155..0]
    dangle <= u_rdq_buf_dout[159..156]
    u_rdq_buf_din <= cat(lit(0, width: 4), wdq_rdq_wdata)
    u_rdq_buf_testmux_sel <= lit(1, width: 1)
  end
end
