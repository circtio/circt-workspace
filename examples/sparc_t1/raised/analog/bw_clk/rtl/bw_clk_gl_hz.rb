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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gl_hz.v:60 (fixed configuration)
class BwClkGlHz < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gl_hz"
  end

  input :ddr_center
  input :jbus_center
  input :cmp_center
  output :cmp_c11, width: 4
  output :jbus_c11, width: 4
  output :ddr_c11, width: 4

  wire :xddr_col_clk, width: 4
  wire :xjbus_col_clk, width: 4
  wire :xcmp_col_clk, width: 4

  instance :xddr, BwClkGlHz1
  port [:xddr, :col_clk] => :xddr_col_clk
  port :ddr_center => [:xddr, :center_clk]

  instance :xjbus, BwClkGlHz1
  port [:xjbus, :col_clk] => :xjbus_col_clk
  port :jbus_center => [:xjbus, :center_clk]

  instance :xcmp, BwClkGlHz1
  port [:xcmp, :col_clk] => :xcmp_col_clk
  port :cmp_center => [:xcmp, :center_clk]

  behavior do
    ddr_c11 <= xddr_col_clk
    jbus_c11 <= xjbus_col_clk
    cmp_c11 <= xcmp_col_clk
  end
end
