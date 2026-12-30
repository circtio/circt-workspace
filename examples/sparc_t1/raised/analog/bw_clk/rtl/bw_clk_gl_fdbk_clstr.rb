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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gl_fdbk.v:93 (fixed configuration)
class BwClkGlFdbkClstr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gl_fdbk_clstr"
  end

  input :phase_10ps
  output :rclk
  input :gclk

  wire :vdd
  wire :vss
  wire :c3
  wire :net28
  wire :net47
  wire :net49
  wire :net51
  wire :net53
  wire :net54
  wire :net56
  wire :c4
  wire :c5
  wire :net62
  wire :cclk
  wire :net66
  wire :xc3_0__clkout

  instance :xc2_3_, BwClkCclkInv128x
  port [:xc2_3_, :clkout] => :net51
  port :c3 => [:xc2_3_, :clkin]

  instance :xc3_1_, BwClkCclkInv96x
  port [:xc3_1_, :clkout] => :net66
  port :c4 => [:xc3_1_, :clkin]

  instance :xc4_0_, BwClkCclkInv64x
  port [:xc4_0_, :clkout] => :c4
  port :c5 => [:xc4_0_, :clkin]

  instance :xc4_1_, BwClkCclkInv64x
  port [:xc4_1_, :clkout] => :net62
  port :c5 => [:xc4_1_, :clkin]

  instance :xc5_0_, BwClkCclkInv48x
  port [:xc5_0_, :clkout] => :c5
  port :cclk => [:xc5_0_, :clkin]

  instance :xc5_1_, BwClkCclkInv48x
  port [:xc5_1_, :clkout] => :net28
  port :cclk => [:xc5_1_, :clkin]

  instance :xclhdr, BwClkCclkHdr64x
  port :phase_10ps => [:xclhdr, :phase_10ps]
  port [:xclhdr, :rst_l] => :net53
  port [:xclhdr, :dbginit_l] => :net54
  port [:xclhdr, :clk] => :cclk
  port [:xclhdr, :so] => :net56
  port :gclk => [:xclhdr, :gclk]
  port :vdd => [:xclhdr, :cluster_cken]
  port :vdd => [:xclhdr, :arst_l]
  port :vdd => [:xclhdr, :grst_l]
  port :vdd => [:xclhdr, :adbginit_l]
  port :vdd => [:xclhdr, :gdbginit_l]
  port :vss => [:xclhdr, :si]
  port :vss => [:xclhdr, :se]
  port :vss => [:xclhdr, :rclk]

  instance :xc2_0_, BwClkCclkInv128x
  port [:xc2_0_, :clkout] => :rclk
  port :c3 => [:xc2_0_, :clkin]

  instance :xc2_1_, BwClkCclkInv128x
  port [:xc2_1_, :clkout] => :net47
  port :c3 => [:xc2_1_, :clkin]

  instance :xc2_2_, BwClkCclkInv128x
  port [:xc2_2_, :clkout] => :net49
  port :c3 => [:xc2_2_, :clkin]

  instance :xc3_0_, BwClkCclkInv96x
  port [:xc3_0_, :clkout] => :xc3_0__clkout
  port :c4 => [:xc3_0_, :clkin]

  behavior do
    vdd <= lit(1, width: 1)
    vss <= lit(0, width: 1)
    c3 <= xc3_0__clkout
  end
end
