# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_gl_vrt_all.v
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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gl_vrt_all.v:154 (fixed configuration)
class BwClkGlVrt3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gl_vrt3"
  end

  output :c7, width: 8
  output :sctag_out, width: 2
  input :sctag_in, width: 2
  input :c12

  wire :c11, width: 2
  wire :c8, width: 4
  wire :c10, width: 2
  wire :c9, width: 2
  wire :xc7_1__clkout
  wire :xc7_1__clkin
  wire :xc10a_0__clkout
  wire :xc7_2__clkout
  wire :xc7_2__clkin
  wire :xc8_0__clkout
  wire :xc8_0__clkin
  wire :xc10a_1__clkout
  wire :xc7_3__clkout
  wire :xc7_3__clkin
  wire :xc10b_0__clkout
  wire :xc10b_0__clkin
  wire :xc9_0__clkout
  wire :xc9_0__clkin
  wire :xc7_4__clkout
  wire :xc7_4__clkin
  wire :xc10b_1__clkout
  wire :xc10b_1__clkin
  wire :xc9_1__clkout
  wire :xc9_1__clkin
  wire :xc7_5__clkout
  wire :xc7_5__clkin
  wire :xc8_3__clkout
  wire :xc8_3__clkin
  wire :xc7_6__clkout
  wire :xc7_6__clkin
  wire :xc7_7__clkout
  wire :xc7_7__clkin
  wire :xc7_0__clkout
  wire :xc7_0__clkin
  wire :sctag_out_0_0
  wire :sctag_out_1_1
  wire :c8_1_1
  wire :c8_2_2

  instance :xc7_1_, BwClkGclkInvR90224x
  port [:xc7_1_, :clkout] => :xc7_1__clkout
  port :xc7_1__clkin => [:xc7_1_, :clkin]

  instance :xc10a_0_, BwClkGclkInvR90256x
  port [:xc10a_0_, :clkout] => :xc10a_0__clkout
  port :c12 => [:xc10a_0_, :clkin]

  instance :xc7_2_, BwClkGclkInvR90224x
  port [:xc7_2_, :clkout] => :xc7_2__clkout
  port :xc7_2__clkin => [:xc7_2_, :clkin]

  instance :xc8_0_, BwClkGclkInvR90192x
  port [:xc8_0_, :clkout] => :xc8_0__clkout
  port :xc8_0__clkin => [:xc8_0_, :clkin]

  instance :xc10a_1_, BwClkGclkInvR90256x
  port [:xc10a_1_, :clkout] => :xc10a_1__clkout
  port :c12 => [:xc10a_1_, :clkin]

  instance :xc7_3_, BwClkGclkInvR90224x
  port [:xc7_3_, :clkout] => :xc7_3__clkout
  port :xc7_3__clkin => [:xc7_3_, :clkin]

  instance :xc10b_0_, BwClkGclkInvR90192x
  port [:xc10b_0_, :clkout] => :xc10b_0__clkout
  port :xc10b_0__clkin => [:xc10b_0_, :clkin]

  instance :xc9_0_, BwClkGclkInvR90224x
  port [:xc9_0_, :clkout] => :xc9_0__clkout
  port :xc9_0__clkin => [:xc9_0_, :clkin]

  instance :xc7_4_, BwClkGclkInvR90224x
  port [:xc7_4_, :clkout] => :xc7_4__clkout
  port :xc7_4__clkin => [:xc7_4_, :clkin]

  instance :xc10b_1_, BwClkGclkInvR90192x
  port [:xc10b_1_, :clkout] => :xc10b_1__clkout
  port :xc10b_1__clkin => [:xc10b_1_, :clkin]

  instance :xc9_1_, BwClkGclkInvR90224x
  port [:xc9_1_, :clkout] => :xc9_1__clkout
  port :xc9_1__clkin => [:xc9_1_, :clkin]

  instance :xc7_5_, BwClkGclkInvR90224x
  port [:xc7_5_, :clkout] => :xc7_5__clkout
  port :xc7_5__clkin => [:xc7_5_, :clkin]

  instance :xc8_3_, BwClkGclkInvR90192x
  port [:xc8_3_, :clkout] => :xc8_3__clkout
  port :xc8_3__clkin => [:xc8_3_, :clkin]

  instance :xc7_6_, BwClkGclkInvR90224x
  port [:xc7_6_, :clkout] => :xc7_6__clkout
  port :xc7_6__clkin => [:xc7_6_, :clkin]

  instance :xc7_7_, BwClkGclkInvR90224x
  port [:xc7_7_, :clkout] => :xc7_7__clkout
  port :xc7_7__clkin => [:xc7_7_, :clkin]

  instance :xc7_0_, BwClkGclkInvR90224x
  port [:xc7_0_, :clkout] => :xc7_0__clkout
  port :xc7_0__clkin => [:xc7_0_, :clkin]

  behavior do
    xc7_1__clkin <= xc8_0__clkout
    xc7_2__clkin <= c8_1_1
    xc8_0__clkin <= xc9_0__clkout
    xc7_3__clkin <= c8_1_1
    xc10b_0__clkin <= xc10a_0__clkout
    xc9_0__clkin <= xc10b_0__clkout
    xc7_4__clkin <= c8_2_2
    xc10b_1__clkin <= xc10a_1__clkout
    xc9_1__clkin <= xc10b_1__clkout
    xc7_5__clkin <= c8_2_2
    xc8_3__clkin <= xc9_1__clkout
    xc7_6__clkin <= xc8_3__clkout
    xc7_7__clkin <= xc8_3__clkout
    xc7_0__clkin <= xc8_0__clkout
    sctag_out_0_0 <= xc9_0__clkout
    sctag_out_1_1 <= xc9_1__clkout
    sctag_out <= cat(sctag_out_1_1, sctag_out_0_0)
    c8_1_1 <= sctag_in[0]
    c8_2_2 <= sctag_in[1]
    c8 <= cat(xc8_3__clkout, c8_2_2, c8_1_1, xc8_0__clkout)
    c7 <= cat(
      xc7_7__clkout, xc7_6__clkout, xc7_5__clkout, xc7_4__clkout, xc7_3__clkout, xc7_2__clkout,
      xc7_1__clkout, xc7_0__clkout
    )
    c11 <= cat(xc10a_1__clkout, xc10a_0__clkout)
    c10 <= cat(xc10b_1__clkout, xc10b_0__clkout)
    c9 <= cat(xc9_1__clkout, xc9_0__clkout)
  end
end
