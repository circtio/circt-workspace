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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gl_fdbk.v:23 (fixed configuration)
class BwClkGlFdbkHz < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gl_fdbk_hz"
  end

  output :c12
  input :c16

  wire :c13
  wire :c14
  wire :c15
  wire :net26
  wire :net043

  instance :x5, BwClkGclkInv224x
  port [:x5, :clkout] => :net043
  port :c13 => [:x5, :clkin]

  instance :x6, BwClkGclkInv288x
  port [:x6, :clkout] => :c14
  port :c15 => [:x6, :clkin]

  instance :x7, BwClkGclkInv224x
  port [:x7, :clkout] => :c12
  port :c13 => [:x7, :clkin]

  instance :x8, BwClkGclkInv288x
  port [:x8, :clkout] => :net26
  port :c15 => [:x8, :clkin]

  instance :xc14, BwClkGclkInv224x
  port [:xc14, :clkout] => :c15
  port :c16 => [:xc14, :clkin]

  instance :x1, BwClkGclkInv192x
  port [:x1, :clkout] => :c13
  port :c14 => [:x1, :clkin]
end
