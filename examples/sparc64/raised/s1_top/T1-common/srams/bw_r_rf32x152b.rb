# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_rf32x152b.v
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

# T1-common/srams/bw_r_rf32x152b.v:43 (fixed configuration)
class BwRRf32x152b < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_rf32x152b"
  end

  output :dout, width: 152
  output :so
  input :rd_en
  input :rd_adr, width: 5
  input :wr_en
  input :wr_adr, width: 5
  input :din, width: 152
  input :si
  input :se
  input :sehold
  input :rclk
  input :rst_tri_en
  input :reset_l

  wire :clk
  wire :wr_vld

  memory :dfq_mem, depth: 32, width: 152
  sync_write :dfq_mem, clock: :clk, enable: :wr_vld,
             addr: :wr_adr, data: :din

  sequential clock: :clk do
    dout <= mux(rd_en, mux((wr_vld & (wr_adr == rd_adr)), din, mem_read_expr(:dfq_mem, rd_adr, width: 152)), dout)
  end

  behavior do
    clk <= rclk
    wr_vld <= ((wr_en & (~rst_tri_en)) & reset_l)
    so <= lit(0, width: 1)
  end
end
