# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_cl_jbusl_jbus.v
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

# design/sys/iop/pads/pad_jbusl/rtl/bw_clk_cl_jbusl_jbus.v:22 (fixed configuration)
class BwClkClJbuslJbus < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_cl_jbusl_jbus"
  end

  input :phase_10ps
  output :physical_clock_disagree
  output :cluster_grst_l
  output :so
  output :dbginit_l
  input :si
  input :se
  input :adbginit_l
  input :gdbginit_l
  input :arst_l
  input :grst_l
  input :cluster_cken
  input :gclk
  output :rclk

  wire :grid_drivers, width: 9
  wire :noclk, width: 4
  wire :clk3, width: 3
  wire :clk4, width: 2
  wire :clk5
  wire :cclk
  wire :xc3a_clkout
  wire :xc3a_clkin
  wire :xc3b_clkout
  wire :xc3b_clkin
  wire :xgriddrv_3__clkout
  wire :xgriddrv_3__clkin
  wire :xgriddrv_11__clkout
  wire :xgriddrv_11__clkin
  wire :xc4a_clkout
  wire :xc4b_clkout
  wire :xgriddrv_2__clkout
  wire :xgriddrv_2__clkin
  wire :xgriddrv_9__clkout
  wire :xgriddrv_9__clkin
  wire :xgriddrv_1__clkout
  wire :xgriddrv_1__clkin
  wire :I26_0__TERM
  wire :xgriddrv_8__clkout
  wire :xgriddrv_8__clkin
  wire :xgriddrv_0__clkout
  wire :xgriddrv_0__clkin
  wire :xgriddrv_10__clkout
  wire :xgriddrv_10__clkin
  wire :I26_1__TERM
  wire :xgriddrv_7__clkout
  wire :xgriddrv_7__clkin
  wire :I25_TERM
  wire :I26_2__TERM
  wire :xgriddrv_6__clkout
  wire :xgriddrv_6__clkin
  wire :xgriddrv_5__clkout
  wire :xgriddrv_5__clkin
  wire :xgriddrv_4__clkout
  wire :xgriddrv_4__clkin
  wire :x0_clkout
  wire :x0_clkin
  wire :x1_clkout
  wire :x1_clkin

  instance :xc3a, BwClkCclkInv64x
  port [:xc3a, :clkout] => :xc3a_clkout
  port :xc3a_clkin => [:xc3a, :clkin]

  instance :xc3b, BwClkCclkInv64x
  port [:xc3b, :clkout] => :xc3b_clkout
  port :xc3b_clkin => [:xc3b, :clkin]

  instance :xgriddrv_3_, BwClkCclkInv128x
  port [:xgriddrv_3_, :clkout] => :xgriddrv_3__clkout
  port :xgriddrv_3__clkin => [:xgriddrv_3_, :clkin]

  instance :xgriddrv_11_, BwClkCclkInv128x
  port [:xgriddrv_11_, :clkout] => :xgriddrv_11__clkout
  port :xgriddrv_11__clkin => [:xgriddrv_11_, :clkin]

  instance :xc4a, BwClkCclkInv64x
  port [:xc4a, :clkout] => :xc4a_clkout
  port :clk5 => [:xc4a, :clkin]

  instance :xc4b, BwClkCclkInv64x
  port [:xc4b, :clkout] => :xc4b_clkout
  port :clk5 => [:xc4b, :clkin]

  instance :xgriddrv_2_, BwClkCclkInv128x
  port [:xgriddrv_2_, :clkout] => :xgriddrv_2__clkout
  port :xgriddrv_2__clkin => [:xgriddrv_2_, :clkin]

  instance :xCCHdr, BwClkCclkHdr48x
  port :phase_10ps => [:xCCHdr, :phase_10ps]
  port [:xCCHdr, :rst_l] => :cluster_grst_l
  port [:xCCHdr, :dbginit_l] => :dbginit_l
  port [:xCCHdr, :clk] => :cclk
  port [:xCCHdr, :so] => :so
  port :gclk => [:xCCHdr, :gclk]
  port :cluster_cken => [:xCCHdr, :cluster_cken]
  port :arst_l => [:xCCHdr, :arst_l]
  port :grst_l => [:xCCHdr, :grst_l]
  port :adbginit_l => [:xCCHdr, :adbginit_l]
  port :gdbginit_l => [:xCCHdr, :gdbginit_l]
  port :si => [:xCCHdr, :si]
  port :se => [:xCCHdr, :se]
  port :rclk => [:xCCHdr, :rclk]

  instance :xgriddrv_9_, BwClkCclkInv128x
  port [:xgriddrv_9_, :clkout] => :xgriddrv_9__clkout
  port :xgriddrv_9__clkin => [:xgriddrv_9_, :clkin]

  instance :xgriddrv_1_, BwClkCclkInv128x
  port [:xgriddrv_1_, :clkout] => :xgriddrv_1__clkout
  port :xgriddrv_1__clkin => [:xgriddrv_1_, :clkin]

  instance :I26_0_, Terminator
  port :I26_0__TERM => [:I26_0_, :TERM]

  instance :xgriddrv_8_, BwClkCclkInv128x
  port [:xgriddrv_8_, :clkout] => :xgriddrv_8__clkout
  port :xgriddrv_8__clkin => [:xgriddrv_8_, :clkin]

  instance :xgriddrv_0_, BwClkCclkInv128x
  port [:xgriddrv_0_, :clkout] => :xgriddrv_0__clkout
  port :xgriddrv_0__clkin => [:xgriddrv_0_, :clkin]

  instance :xgriddrv_10_, BwClkCclkInv128x
  port [:xgriddrv_10_, :clkout] => :xgriddrv_10__clkout
  port :xgriddrv_10__clkin => [:xgriddrv_10_, :clkin]

  instance :xc5, BwClkCclkInv48x
  port [:xc5, :clkout] => :clk5
  port :cclk => [:xc5, :clkin]

  instance :I26_1_, Terminator
  port :I26_1__TERM => [:I26_1_, :TERM]

  instance :xgriddrv_7_, BwClkCclkInv128x
  port [:xgriddrv_7_, :clkout] => :xgriddrv_7__clkout
  port :xgriddrv_7__clkin => [:xgriddrv_7_, :clkin]

  instance :I25, Terminator
  port :I25_TERM => [:I25, :TERM]

  instance :I26_2_, Terminator
  port :I26_2__TERM => [:I26_2_, :TERM]

  instance :xgriddrv_6_, BwClkCclkInv128x
  port [:xgriddrv_6_, :clkout] => :xgriddrv_6__clkout
  port :xgriddrv_6__clkin => [:xgriddrv_6_, :clkin]

  instance :xgriddrv_5_, BwClkCclkInv128x
  port [:xgriddrv_5_, :clkout] => :xgriddrv_5__clkout
  port :xgriddrv_5__clkin => [:xgriddrv_5_, :clkin]

  instance :xgriddrv_4_, BwClkCclkInv128x
  port [:xgriddrv_4_, :clkout] => :xgriddrv_4__clkout
  port :xgriddrv_4__clkin => [:xgriddrv_4_, :clkin]

  instance :x0, BwClkCclkInv64x
  port [:x0, :clkout] => :x0_clkout
  port :x0_clkin => [:x0, :clkin]

  instance :x1, BwClkCclkInv64x
  port [:x1, :clkout] => :x1_clkout
  port :x1_clkin => [:x1, :clkin]

  behavior do
    rclk <= xgriddrv_3__clkout
    physical_clock_disagree <= reduce_or((grid_drivers ^ rclk.replicate(9)))
    xc3a_clkin <= xc4a_clkout
    xc3b_clkin <= xc4a_clkout
    xgriddrv_3__clkin <= xc3a_clkout
    xgriddrv_11__clkin <= x0_clkout
    xgriddrv_2__clkin <= xc3a_clkout
    xgriddrv_9__clkin <= x0_clkout
    xgriddrv_1__clkin <= xc3a_clkout
    self.I26_0__TERM <= xgriddrv_9__clkout
    xgriddrv_8__clkin <= x0_clkout
    xgriddrv_0__clkin <= xc3a_clkout
    xgriddrv_10__clkin <= x0_clkout
    self.I26_1__TERM <= xgriddrv_10__clkout
    xgriddrv_7__clkin <= xc3b_clkout
    self.I25_TERM <= x1_clkout
    self.I26_2__TERM <= xgriddrv_11__clkout
    xgriddrv_6__clkin <= xc3b_clkout
    xgriddrv_5__clkin <= xc3b_clkout
    xgriddrv_4__clkin <= xc3b_clkout
    x0_clkin <= xc4b_clkout
    x1_clkin <= xc4b_clkout
    clk3 <= cat(x0_clkout, xc3b_clkout, xc3a_clkout)
    grid_drivers <= cat(
      xgriddrv_4__clkout, xgriddrv_5__clkout, xgriddrv_6__clkout, xgriddrv_7__clkout,
      xgriddrv_0__clkout, xgriddrv_8__clkout, xgriddrv_1__clkout, xgriddrv_2__clkout,
      xgriddrv_3__clkout
    )
    noclk <= cat(x1_clkout, xgriddrv_11__clkout, xgriddrv_10__clkout, xgriddrv_9__clkout)
    clk4 <= cat(xc4b_clkout, xc4a_clkout)
  end
end
