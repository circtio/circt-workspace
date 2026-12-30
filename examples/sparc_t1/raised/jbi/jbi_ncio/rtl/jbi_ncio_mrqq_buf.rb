# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio_mrqq_buf.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio_mrqq_buf.v:36 (fixed configuration)
class JbiNcioMrqqBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio_mrqq_buf"
  end

  output :mrqq_rdata, width: 139
  input :clk
  input :arst_l
  input :hold
  input :rst_tri_en
  input :mrqq_wr_en
  input :mrqq_rd_en
  input :mrqq_waddr, width: 4
  input :mrqq_raddr, width: 4
  input :mrqq_wdata, width: 139

  wire :dangle, width: 21
  wire :u_mrqq_buf_dout, width: 160
  wire :u_mrqq_buf_din, width: 160
  wire :u_mrqq_buf_testmux_sel

  instance :u_mrqq_buf, Jbi1r1w16x160
  port [:u_mrqq_buf, :dout] => :u_mrqq_buf_dout
  port :clk => [:u_mrqq_buf, :wrclk]
  port :mrqq_wr_en => [:u_mrqq_buf, :wr_en]
  port :mrqq_waddr => [:u_mrqq_buf, :wr_adr]
  port :u_mrqq_buf_din => [:u_mrqq_buf, :din]
  port :clk => [:u_mrqq_buf, :rdclk]
  port :mrqq_rd_en => [:u_mrqq_buf, :read_en]
  port :mrqq_raddr => [:u_mrqq_buf, :rd_adr]
  port :arst_l => [:u_mrqq_buf, :rst_l]
  port :hold => [:u_mrqq_buf, :hold]
  port :u_mrqq_buf_testmux_sel => [:u_mrqq_buf, :testmux_sel]
  port :rst_tri_en => [:u_mrqq_buf, :rst_tri_en]

  behavior do
    mrqq_rdata <= u_mrqq_buf_dout[138..0]
    dangle <= u_mrqq_buf_dout[159..139]
    u_mrqq_buf_din <= cat(lit(0, width: 1).replicate(21), mrqq_wdata)
    u_mrqq_buf_testmux_sel <= lit(1, width: 1)
  end
end
