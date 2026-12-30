# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_gclk_sctag_3inv.v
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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gclk_sctag_3inv.v:22 (fixed configuration)
class BwClkGclkSctag3inv < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gclk_sctag_3inv"
  end

  output :jbus_out
  output :ddr_out
  output :cmp_out
  input :jbus_in
  input :ddr_in
  input :cmp_in

  instance :xcmp_sctag, BwClkGclkInv192x
  port [:xcmp_sctag, :clkout] => :cmp_out
  port :cmp_in => [:xcmp_sctag, :clkin]

  instance :xddr_sctag, BwClkGclkInv192x
  port [:xddr_sctag, :clkout] => :ddr_out
  port :ddr_in => [:xddr_sctag, :clkin]

  instance :xjbus_sctag, BwClkGclkInv192x
  port [:xjbus_sctag, :clkout] => :jbus_out
  port :jbus_in => [:xjbus_sctag, :clkin]
end
