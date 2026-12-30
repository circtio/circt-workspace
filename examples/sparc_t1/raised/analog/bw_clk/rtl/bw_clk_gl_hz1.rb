# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_gl_hz.v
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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gl_hz.v:22 (fixed configuration)
class BwClkGlHz1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gl_hz1"
  end

  output :col_clk, width: 4
  input :center_clk

  wire :c13, width: 2
  wire :c14, width: 2
  wire :c15
  wire :x3_clkout
  wire :x3_clkin
  wire :x4_clkout
  wire :x4_clkin
  wire :x5_clkout
  wire :x5_clkin
  wire :x6_clkout
  wire :x7_clkout
  wire :x7_clkin
  wire :x8_clkout
  wire :x0_clkout
  wire :x0_clkin
  wire :x1_clkout
  wire :x1_clkin

  instance :x2, BwClkGclkInv224x
  port [:x2, :clkout] => :c15
  port :center_clk => [:x2, :clkin]

  instance :x3, BwClkGclkInv224x
  port [:x3, :clkout] => :x3_clkout
  port :x3_clkin => [:x3, :clkin]

  instance :x4, BwClkGclkInv192x
  port [:x4, :clkout] => :x4_clkout
  port :x4_clkin => [:x4, :clkin]

  instance :x5, BwClkGclkInv224x
  port [:x5, :clkout] => :x5_clkout
  port :x5_clkin => [:x5, :clkin]

  instance :x6, BwClkGclkInv288x
  port [:x6, :clkout] => :x6_clkout
  port :c15 => [:x6, :clkin]

  instance :x7, BwClkGclkInv224x
  port [:x7, :clkout] => :x7_clkout
  port :x7_clkin => [:x7, :clkin]

  instance :x8, BwClkGclkInv288x
  port [:x8, :clkout] => :x8_clkout
  port :c15 => [:x8, :clkin]

  instance :x0, BwClkGclkInv224x
  port [:x0, :clkout] => :x0_clkout
  port :x0_clkin => [:x0, :clkin]

  instance :x1, BwClkGclkInv192x
  port [:x1, :clkout] => :x1_clkout
  port :x1_clkin => [:x1, :clkin]

  behavior do
    x3_clkin <= x4_clkout
    x4_clkin <= x8_clkout
    x5_clkin <= x1_clkout
    x7_clkin <= x1_clkout
    x0_clkin <= x4_clkout
    x1_clkin <= x6_clkout
    col_clk <= cat(x0_clkout, x3_clkout, x5_clkout, x7_clkout)
    c13 <= cat(x4_clkout, x1_clkout)
    c14 <= cat(x8_clkout, x6_clkout)
  end
end
