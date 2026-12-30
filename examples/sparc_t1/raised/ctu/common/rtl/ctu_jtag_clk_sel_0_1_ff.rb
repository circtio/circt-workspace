# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_lib.v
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

# design/sys/iop/ctu/common/rtl/ctu_lib.v:423 (fixed configuration)
class CtuJtagClkSel01Ff < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_jtag_clk_sel_0_1_ff"
  end

  output :sel_clk
  input :test_mode_pin
  input :trst
  input :pll_bypass_pin
  input :sel_ff

  wire :tmp

  instance :u_aoi21_0, BwU1Aoi214x
  port [:u_aoi21_0, :z] => :tmp
  port :test_mode_pin => [:u_aoi21_0, :b1]
  port :pll_bypass_pin => [:u_aoi21_0, :b2]
  port :sel_ff => [:u_aoi21_0, :a]

  instance :u_aoi21_1, BwU1Aoi214x
  port [:u_aoi21_1, :z] => :sel_clk
  port :test_mode_pin => [:u_aoi21_1, :b1]
  port :trst => [:u_aoi21_1, :b2]
  port :tmp => [:u_aoi21_1, :a]
end
