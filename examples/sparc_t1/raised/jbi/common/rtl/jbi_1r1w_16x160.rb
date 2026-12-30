# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_1r1w_16x160.v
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

# design/sys/iop/jbi/common/rtl/jbi_1r1w_16x160.v:36 (fixed configuration)
class Jbi1r1w16x160 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_1r1w_16x160"
  end

  output :dout, width: 160
  input :wrclk
  input :wr_en
  input :wr_adr, width: 4
  input :din, width: 160
  input :rdclk
  input :read_en
  input :rd_adr, width: 4
  input :rst_l
  input :hold
  input :testmux_sel
  input :rst_tri_en

  wire :dout_array, width: 160
  wire :dout_scan, width: 160
  wire :si_r
  wire :si_w
  wire :next_dout_scan, width: 160
  wire :array_word_wen, width: 4
  wire :array_byte_wen, width: 20
  wire :array_se

  instance :array, BwRRf16x160
  port [:array, :dout] => :dout_array
  port :din => [:array, :din]
  port :rd_adr => [:array, :rd_adr]
  port :wr_adr => [:array, :wr_adr]
  port :read_en => [:array, :read_en]
  port :wr_en => [:array, :wr_en]
  port :rst_tri_en => [:array, :rst_tri_en]
  port :array_word_wen => [:array, :word_wen]
  port :array_byte_wen => [:array, :byte_wen]
  port :rdclk => [:array, :rd_clk]
  port :wrclk => [:array, :wr_clk]
  port :array_se => [:array, :se]
  port :si_r => [:array, :si_r]
  port :si_w => [:array, :si_w]
  port :rst_l => [:array, :reset_l]
  port :hold => [:array, :sehold]

  instance :dout_scan_reg, DffNs42, SIZE: 160
  port :next_dout_scan => [:dout_scan_reg, :din]
  port :rdclk => [:dout_scan_reg, :clk]
  port [:dout_scan_reg, :q] => :dout_scan

  behavior do
    dout <= mux(testmux_sel, dout_scan, dout_array)
    next_dout_scan <= dout_array
    array_word_wen <= lit(15, width: 4)
    array_byte_wen <= lit(0xfffff, width: 20)
    array_se <= lit(0, width: 1)
    si_r <= lit(0, width: 1)
    si_w <= lit(0, width: 1)
  end
end
