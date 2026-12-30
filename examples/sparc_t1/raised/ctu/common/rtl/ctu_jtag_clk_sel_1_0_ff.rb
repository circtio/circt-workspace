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

# design/sys/iop/ctu/common/rtl/ctu_lib.v:402 (fixed configuration)
class CtuJtagClkSel10Ff < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_jtag_clk_sel_1_0_ff"
  end

  output :sel_clk
  input :test_mode_pin
  input :trst
  input :pll_bypass_pin
  input :sel_ff

  wire :tmp0
  wire :tmp1

  instance :u_nand2, BwU1Nand24x
  port [:u_nand2, :z] => :tmp0
  port :test_mode_pin => [:u_nand2, :a]
  port :pll_bypass_pin => [:u_nand2, :b]

  instance :u_aoi22, BwU1Aoi224x
  port [:u_aoi22, :z] => :tmp1
  port :tmp0 => [:u_aoi22, :b1]
  port :sel_ff => [:u_aoi22, :b2]
  port :test_mode_pin => [:u_aoi22, :a1]
  port :trst => [:u_aoi22, :a2]

  instance :u_inv, BwU1Inv8x
  port [:u_inv, :z] => :sel_clk
  port :tmp1 => [:u_inv, :a]
end
