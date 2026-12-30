# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_gl_fdbk.v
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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gl_fdbk.v:54 (fixed configuration)
class BwClkGlFdbkVrt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gl_fdbk_vrt"
  end

  input :c12
  output :gclk

  wire :c10
  wire :c11a
  wire :net55
  wire :net077
  wire :c8
  wire :c9
  wire :net67

  instance :xc7_1_, BwClkGclkInvR90224x
  port [:xc7_1_, :clkout] => :net077
  port :c8 => [:xc7_1_, :clkin]

  instance :xc8_0_, BwClkGclkInvR90192x
  port [:xc8_0_, :clkout] => :c8
  port :c9 => [:xc8_0_, :clkin]

  instance :xc11_0_, BwClkGclkInvR90256x
  port [:xc11_0_, :clkout] => :c11a
  port :c12 => [:xc11_0_, :clkin]

  instance :xc8_1_, BwClkGclkInvR90192x
  port [:xc8_1_, :clkout] => :net55
  port :c9 => [:xc8_1_, :clkin]

  instance :xc10b_0_, BwClkGclkInvR90192x
  port [:xc10b_0_, :clkout] => :c10
  port :c11a => [:xc10b_0_, :clkin]

  instance :xc9_0_, BwClkGclkInvR90224x
  port [:xc9_0_, :clkout] => :c9
  port :c10 => [:xc9_0_, :clkin]

  instance :xc11_1_, BwClkGclkInvR90256x
  port [:xc11_1_, :clkout] => :net67
  port :c12 => [:xc11_1_, :clkin]

  instance :xc7_0_, BwClkGclkInvR90224x
  port [:xc7_0_, :clkout] => :gclk
  port :c8 => [:xc7_0_, :clkin]
end
