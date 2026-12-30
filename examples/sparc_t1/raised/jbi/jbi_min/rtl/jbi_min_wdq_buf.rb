# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_wdq_buf.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_wdq_buf.v:35 (fixed configuration)
class JbiMinWdqBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_wdq_buf"
  end

  output :wdq_rdata, width: 156
  input :clk
  input :arst_l
  input :testmux_sel
  input :hold
  input :rst_tri_en
  input :wdq_wr_en
  input :wdq_rd_en
  input :wdq_waddr, width: 4
  input :wdq_raddr, width: 4
  input :wdq_wdata, width: 128
  input :wdq_wdata_ecc0, width: 7
  input :wdq_wdata_ecc1, width: 7
  input :wdq_wdata_ecc2, width: 7
  input :wdq_wdata_ecc3, width: 7

  wire :dangle, width: 4
  wire :u_wdq_buf_dout, width: 160
  wire :u_wdq_buf_din, width: 160

  instance :u_wdq_buf, Jbi1r1w16x160
  port [:u_wdq_buf, :dout] => :u_wdq_buf_dout
  port :clk => [:u_wdq_buf, :wrclk]
  port :wdq_wr_en => [:u_wdq_buf, :wr_en]
  port :wdq_waddr => [:u_wdq_buf, :wr_adr]
  port :u_wdq_buf_din => [:u_wdq_buf, :din]
  port :clk => [:u_wdq_buf, :rdclk]
  port :wdq_rd_en => [:u_wdq_buf, :read_en]
  port :wdq_raddr => [:u_wdq_buf, :rd_adr]
  port :arst_l => [:u_wdq_buf, :rst_l]
  port :hold => [:u_wdq_buf, :hold]
  port :testmux_sel => [:u_wdq_buf, :testmux_sel]
  port :rst_tri_en => [:u_wdq_buf, :rst_tri_en]

  behavior do
    wdq_rdata <= u_wdq_buf_dout[155..0]
    dangle <= u_wdq_buf_dout[159..156]
    u_wdq_buf_din <= cat(
      lit(0, width: 4), wdq_wdata_ecc3, wdq_wdata_ecc2, wdq_wdata_ecc1, wdq_wdata_ecc0, wdq_wdata
    )
  end
end
