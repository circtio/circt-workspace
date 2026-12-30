# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_dbg.v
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

# design/sys/iop/jbi/jbi_dbg/rtl/jbi_dbg.v:35 (fixed configuration)
class JbiDbg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_dbg"
  end

  output :dbg_req_transparent
  output :dbg_req_arbitrate
  output :dbg_req_priority
  output :dbg_data, width: 128
  input :clk
  input :rst_l
  input :dbg_rst_l
  input :hold
  input :testmux_sel
  input :scan_en
  input :csr_16x65array_margin, width: 5
  input :csr_jbi_debug_arb_max_wait, width: 10
  input :csr_jbi_debug_arb_hi_water, width: 5
  input :csr_jbi_debug_arb_lo_water, width: 5
  input :csr_jbi_debug_arb_data_arb
  input :csr_jbi_debug_arb_tstamp_wrap, width: 7
  input :csr_jbi_debug_arb_alternate
  input :csr_jbi_debug_arb_alternate_set_l
  input :iob_jbi_dbg_hi_data, width: 48
  input :iob_jbi_dbg_hi_vld
  input :iob_jbi_dbg_lo_data, width: 48
  input :iob_jbi_dbg_lo_vld
  input :mout_dbg_pop

  wire :dbgq_hi_csn_rd
  wire :dbgq_hi_csn_wr
  wire :dbgq_hi_raddr, width: 5
  wire :dbgq_hi_rdata, width: 59
  wire :dbgq_hi_waddr, width: 5
  wire :dbgq_hi_wdata, width: 59
  wire :dbgq_lo_csn_rd
  wire :dbgq_lo_csn_wr
  wire :dbgq_lo_raddr, width: 5
  wire :dbgq_lo_rdata, width: 59
  wire :dbgq_lo_waddr, width: 5
  wire :dbgq_lo_wdata, width: 59
  wire :u_dbg_ctl_dbg_data, width: 128
  wire :u_dbg_ctl_dbgq_hi_raddr, width: 5
  wire :u_dbg_ctl_dbgq_hi_waddr, width: 5
  wire :u_dbg_ctl_dbgq_hi_wdata, width: 59
  wire :u_dbg_ctl_dbgq_lo_raddr, width: 5
  wire :u_dbg_ctl_dbgq_lo_waddr, width: 5
  wire :u_dbg_ctl_dbgq_lo_wdata, width: 59
  wire :u_dbg_buf_dbgq_hi_rdata, width: 59
  wire :u_dbg_buf_dbgq_lo_rdata, width: 59

  instance :u_dbg_ctl, JbiDbgCtl
  port [:u_dbg_ctl, :dbg_req_transparent] => :dbg_req_transparent
  port [:u_dbg_ctl, :dbg_req_arbitrate] => :dbg_req_arbitrate
  port [:u_dbg_ctl, :dbg_req_priority] => :dbg_req_priority
  port [:u_dbg_ctl, :dbg_data] => :u_dbg_ctl_dbg_data
  port [:u_dbg_ctl, :dbgq_hi_raddr] => :u_dbg_ctl_dbgq_hi_raddr
  port [:u_dbg_ctl, :dbgq_hi_waddr] => :u_dbg_ctl_dbgq_hi_waddr
  port [:u_dbg_ctl, :dbgq_hi_csn_wr] => :dbgq_hi_csn_wr
  port [:u_dbg_ctl, :dbgq_hi_csn_rd] => :dbgq_hi_csn_rd
  port [:u_dbg_ctl, :dbgq_hi_wdata] => :u_dbg_ctl_dbgq_hi_wdata
  port [:u_dbg_ctl, :dbgq_lo_raddr] => :u_dbg_ctl_dbgq_lo_raddr
  port [:u_dbg_ctl, :dbgq_lo_waddr] => :u_dbg_ctl_dbgq_lo_waddr
  port [:u_dbg_ctl, :dbgq_lo_csn_wr] => :dbgq_lo_csn_wr
  port [:u_dbg_ctl, :dbgq_lo_csn_rd] => :dbgq_lo_csn_rd
  port [:u_dbg_ctl, :dbgq_lo_wdata] => :u_dbg_ctl_dbgq_lo_wdata
  port :clk => [:u_dbg_ctl, :clk]
  port :rst_l => [:u_dbg_ctl, :rst_l]
  port :dbg_rst_l => [:u_dbg_ctl, :dbg_rst_l]
  port :iob_jbi_dbg_hi_vld => [:u_dbg_ctl, :iob_jbi_dbg_hi_vld]
  port :iob_jbi_dbg_hi_data => [:u_dbg_ctl, :iob_jbi_dbg_hi_data]
  port :iob_jbi_dbg_lo_vld => [:u_dbg_ctl, :iob_jbi_dbg_lo_vld]
  port :iob_jbi_dbg_lo_data => [:u_dbg_ctl, :iob_jbi_dbg_lo_data]
  port :csr_jbi_debug_arb_max_wait => [:u_dbg_ctl, :csr_jbi_debug_arb_max_wait]
  port :csr_jbi_debug_arb_hi_water => [:u_dbg_ctl, :csr_jbi_debug_arb_hi_water]
  port :csr_jbi_debug_arb_lo_water => [:u_dbg_ctl, :csr_jbi_debug_arb_lo_water]
  port :csr_jbi_debug_arb_data_arb => [:u_dbg_ctl, :csr_jbi_debug_arb_data_arb]
  port :csr_jbi_debug_arb_tstamp_wrap => [:u_dbg_ctl, :csr_jbi_debug_arb_tstamp_wrap]
  port :csr_jbi_debug_arb_alternate => [:u_dbg_ctl, :csr_jbi_debug_arb_alternate]
  port :csr_jbi_debug_arb_alternate_set_l => [:u_dbg_ctl, :csr_jbi_debug_arb_alternate_set_l]
  port :mout_dbg_pop => [:u_dbg_ctl, :mout_dbg_pop]
  port :dbgq_hi_rdata => [:u_dbg_ctl, :dbgq_hi_rdata]
  port :dbgq_lo_rdata => [:u_dbg_ctl, :dbgq_lo_rdata]

  instance :u_dbg_buf, JbiDbgBuf
  port [:u_dbg_buf, :dbgq_hi_rdata] => :u_dbg_buf_dbgq_hi_rdata
  port [:u_dbg_buf, :dbgq_lo_rdata] => :u_dbg_buf_dbgq_lo_rdata
  port :clk => [:u_dbg_buf, :clk]
  port :hold => [:u_dbg_buf, :hold]
  port :testmux_sel => [:u_dbg_buf, :testmux_sel]
  port :scan_en => [:u_dbg_buf, :scan_en]
  port :csr_16x65array_margin => [:u_dbg_buf, :csr_16x65array_margin]
  port :dbgq_hi_raddr => [:u_dbg_buf, :dbgq_hi_raddr]
  port :dbgq_lo_raddr => [:u_dbg_buf, :dbgq_lo_raddr]
  port :dbgq_hi_waddr => [:u_dbg_buf, :dbgq_hi_waddr]
  port :dbgq_lo_waddr => [:u_dbg_buf, :dbgq_lo_waddr]
  port :dbgq_hi_csn_wr => [:u_dbg_buf, :dbgq_hi_csn_wr]
  port :dbgq_lo_csn_wr => [:u_dbg_buf, :dbgq_lo_csn_wr]
  port :dbgq_hi_csn_rd => [:u_dbg_buf, :dbgq_hi_csn_rd]
  port :dbgq_lo_csn_rd => [:u_dbg_buf, :dbgq_lo_csn_rd]
  port :dbgq_hi_wdata => [:u_dbg_buf, :dbgq_hi_wdata]
  port :dbgq_lo_wdata => [:u_dbg_buf, :dbgq_lo_wdata]

  behavior do
    dbg_data <= u_dbg_ctl_dbg_data
    dbgq_hi_raddr <= u_dbg_ctl_dbgq_hi_raddr
    dbgq_hi_waddr <= u_dbg_ctl_dbgq_hi_waddr
    dbgq_hi_wdata <= u_dbg_ctl_dbgq_hi_wdata
    dbgq_lo_raddr <= u_dbg_ctl_dbgq_lo_raddr
    dbgq_lo_waddr <= u_dbg_ctl_dbgq_lo_waddr
    dbgq_lo_wdata <= u_dbg_ctl_dbgq_lo_wdata
    dbgq_hi_rdata <= u_dbg_buf_dbgq_hi_rdata
    dbgq_lo_rdata <= u_dbg_buf_dbgq_lo_rdata
  end
end
