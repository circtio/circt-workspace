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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gl_vrt_all.v:220 (fixed configuration)
class BwClkGlVrtAll < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gl_vrt_all"
  end

  input :jbus_c12
  input :cmp_c12
  output :cmp_sctag_out, width: 2
  input :cmp_sctag_in, width: 2
  input :ddr_sctag_in, width: 2
  output :ddr_sctag_out, width: 2
  input :jbus_sctag_in, width: 2
  output :jbus_sctag_out, width: 2
  output :gclk_jbus, width: 8
  output :gclk_cmp, width: 8
  output :gclk_ddr, width: 8
  input :ddr_c12

  wire :xcmp_sctag_out, width: 2
  wire :xcmp_c7, width: 8
  wire :x0_c7, width: 8
  wire :x0_sctag_out, width: 2
  wire :x1_c7, width: 8
  wire :x1_sctag_out, width: 2

  instance :xcmp, BwClkGlVrt1
  port :cmp_c12 => [:xcmp, :c12]
  port :cmp_sctag_in => [:xcmp, :sctag_in]
  port [:xcmp, :sctag_out] => :xcmp_sctag_out
  port [:xcmp, :c7] => :xcmp_c7

  instance :x0, BwClkGlVrt2
  port [:x0, :c7] => :x0_c7
  port [:x0, :sctag_out] => :x0_sctag_out
  port :ddr_sctag_in => [:x0, :sctag_in]
  port :ddr_c12 => [:x0, :c12]

  instance :x1, BwClkGlVrt3
  port [:x1, :c7] => :x1_c7
  port [:x1, :sctag_out] => :x1_sctag_out
  port :jbus_sctag_in => [:x1, :sctag_in]
  port :jbus_c12 => [:x1, :c12]

  behavior do
    cmp_sctag_out <= xcmp_sctag_out
    gclk_cmp <= xcmp_c7
    gclk_ddr <= x0_c7
    ddr_sctag_out <= x0_sctag_out
    gclk_jbus <= x1_c7
    jbus_sctag_out <= x1_sctag_out
  end
end
