# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_1r1w_rf16x160.v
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

# design/sys/iop/iobdg/common/rtl/iobdg_1r1w_rf16x160.v:40 (fixed configuration)
class Iobdg1r1wRf16x160 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_1r1w_rf16x160"
  end

  output :so_w
  output :so_r
  output :dout, width: 160
  input :wr_en
  input :wr_clk
  input :wr_adr, width: 4
  input :word_wen, width: 4
  input :si_w
  input :si_r
  input :sehold
  input :se
  input :rst_tri_en
  input :reset_l
  input :read_en
  input :rd_clk
  input :rd_adr, width: 4
  input :din, width: 160
  input :byte_wen, width: 20
  input :testmux_sel

  wire :dout_array, width: 160
  wire :dout_scan, width: 160
  wire :bw_r_rf16x160_dout, width: 160

  instance :bw_r_rf16x160, BwRRf16x160
  port [:bw_r_rf16x160, :dout] => :bw_r_rf16x160_dout
  port [:bw_r_rf16x160, :so_w] => :so_w
  port [:bw_r_rf16x160, :so_r] => :so_r
  port :din => [:bw_r_rf16x160, :din]
  port :rd_adr => [:bw_r_rf16x160, :rd_adr]
  port :wr_adr => [:bw_r_rf16x160, :wr_adr]
  port :read_en => [:bw_r_rf16x160, :read_en]
  port :wr_en => [:bw_r_rf16x160, :wr_en]
  port :rst_tri_en => [:bw_r_rf16x160, :rst_tri_en]
  port :word_wen => [:bw_r_rf16x160, :word_wen]
  port :byte_wen => [:bw_r_rf16x160, :byte_wen]
  port :rd_clk => [:bw_r_rf16x160, :rd_clk]
  port :wr_clk => [:bw_r_rf16x160, :wr_clk]
  port :se => [:bw_r_rf16x160, :se]
  port :si_r => [:bw_r_rf16x160, :si_r]
  port :si_w => [:bw_r_rf16x160, :si_w]
  port :reset_l => [:bw_r_rf16x160, :reset_l]
  port :sehold => [:bw_r_rf16x160, :sehold]

  instance :dout_scan_ff, DffNs42, SIZE: 160
  port :dout_array => [:dout_scan_ff, :din]
  port :rd_clk => [:dout_scan_ff, :clk]
  port [:dout_scan_ff, :q] => :dout_scan

  behavior do
    dout <= mux(testmux_sel, dout_scan, dout_array)
    dout_array <= bw_r_rf16x160_dout
  end
end
