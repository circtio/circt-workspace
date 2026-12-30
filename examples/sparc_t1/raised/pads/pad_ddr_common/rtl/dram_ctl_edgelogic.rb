# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_ctl_edgelogic.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/dram_ctl_edgelogic.v:21 (fixed configuration)
class DramCtlEdgelogic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_ctl_edgelogic"
  end

  output :ctl_pad_clk_so
  output :to_pad
  input :clk
  input :rst_l
  input :ctl_pad_clk_se
  input :ctl_pad_clk_si
  input :data
  input :testmode_l

  wire :tclk

  instance :flop_data, DffrlS, SIZE: 1
  port :data => [:flop_data, :din]
  port :tclk => [:flop_data, :clk]
  port :rst_l => [:flop_data, :rst_l]
  port [:flop_data, :q] => :to_pad
  port :ctl_pad_clk_se => [:flop_data, :se]
  port :ctl_pad_clk_si => [:flop_data, :si]
  port [:flop_data, :so] => :ctl_pad_clk_so

  behavior do
    tclk <= mux(testmode_l, (~clk), clk)
  end
end
