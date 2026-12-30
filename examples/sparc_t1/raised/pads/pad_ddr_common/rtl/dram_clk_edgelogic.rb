# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_clk_edgelogic.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/dram_clk_edgelogic.v:21 (fixed configuration)
class DramClkEdgelogic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_clk_edgelogic"
  end

  output :clk_pad_clk_so
  output :to_pad
  input :clk
  input :clk_pad_clk_si
  input :clk_pad_clk_se
  input :clk_value
  input :dram_io_clk_enable
  input :testmode_l

  wire :tclk
  wire :dram_io_clk_enable_d1
  wire :clk_out
  wire :enable_mux_val

  instance :flop_io_pad_flip_clk, DffS0, SIZE: 1
  port :dram_io_clk_enable => [:flop_io_pad_flip_clk, :din]
  port :tclk => [:flop_io_pad_flip_clk, :clk]
  port [:flop_io_pad_flip_clk, :q] => :dram_io_clk_enable_d1
  port :clk_pad_clk_se => [:flop_io_pad_flip_clk, :se]
  port :clk_pad_clk_si => [:flop_io_pad_flip_clk, :si]
  port [:flop_io_pad_flip_clk, :so] => :clk_pad_clk_so

  behavior do
    tclk <= mux(testmode_l, (~clk), clk)
    clk_out <= (clk_value & dram_io_clk_enable_d1)
    enable_mux_val <= mux(dram_io_clk_enable_d1, (~clk_out), clk_out)
    to_pad <= mux(clk, clk_out, enable_mux_val)
  end
end
