# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_idct.v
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

# T1-common/srams/bw_r_idct.v:141 (fixed configuration)
class BwRIdctArray < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_idct_array"
  end

  input :we
  input :clk
  output :rd_data, width: 33
  input :wr_data, width: 33
  input :addr, width: 7
  input :dec_wrway_y, width: 4
  input :way, width: 2

  wire :i, width: 32
  wire :clk_n

  memory :array, depth: 512, width: 33
  sync_write :array, clock: :clk_n, enable: :we,
             addr: :addr, data: :wr_data

  sequential clock: :clk_n do
    rd_data <= mux(we, rd_data, mem_read_expr(:array, addr, width: 33))
  end

  behavior do
    clk_n <= (~clk)
  end
end
