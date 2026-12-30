# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_gl.v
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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gl.v:23 (fixed configuration)
class BwClkGl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gl"
  end

  input :phase_10ps
  output :gclk_jbus_c0_r, width: 8
  input :clk_fdbk_in
  output :clk_fdbk_out
  output :gclk_cmp_c3_r, width: 8
  output :gclk_ddr_c3_r, width: 8
  output :gclk_jbus_c2_r, width: 8
  output :gclk_cmp_c2_r, width: 8
  output :gclk_ddr_c2_r, width: 8
  output :gclk_jbus_c1_r, width: 8
  output :gclk_cmp_c1_r, width: 8
  output :gclk_ddr_c1_r, width: 8
  output :gclk_cmp_c0_r, width: 8
  input :gclk_jbus
  input :gclk_ddr
  input :gclk_cmp
  output :gclk_jbus_c3_r, width: 8
  output :gclk_ddr_c0_r, width: 8

  wire :ddr_col1_c8, width: 2
  wire :cmp_col3_c9, width: 2
  wire :cmp_c11, width: 4
  wire :ddr_col2_c9, width: 2
  wire :ddr_col0_c8, width: 2
  wire :cmp_col0_c8, width: 2
  wire :ddr_col1_c9, width: 2
  wire :cmp_col1_c8, width: 2
  wire :jbus_col3_c8, width: 2
  wire :ddr_col0_c9, width: 2
  wire :cmp_col2_c8, width: 2
  wire :ddr_c11, width: 4
  wire :ddr_col3_c8, width: 2
  wire :cmp_col0_c9, width: 2
  wire :jbus_c11, width: 4
  wire :cmp_col1_c9, width: 2
  wire :jbus_col3_c9, width: 2
  wire :cmp_col2_c9, width: 2
  wire :jbus_col0_c8, width: 2
  wire :ddr_col3_c9, width: 2
  wire :jbus_col1_c8, width: 2
  wire :jbus_col2_c8, width: 2
  wire :jbus_col0_c9, width: 2
  wire :cmp_col3_c8, width: 2
  wire :jbus_col1_c9, width: 2
  wire :ddr_col2_c8, width: 2
  wire :jbus_col2_c9, width: 2
  wire :jbus_center
  wire :cmp_center
  wire :fdbk_center
  wire :ddr_center
  wire :xc2_sctag_0__jbus_out
  wire :xc2_sctag_0__ddr_out
  wire :xc2_sctag_0__cmp_out
  wire :xc2_sctag_0__jbus_in
  wire :xc2_sctag_0__ddr_in
  wire :xc2_sctag_0__cmp_in
  wire :xcol_0__jbus_c12
  wire :xcol_0__cmp_c12
  wire :xcol_0__cmp_sctag_out, width: 2
  wire :xcol_0__ddr_sctag_out, width: 2
  wire :xcol_0__jbus_sctag_out, width: 2
  wire :xcol_0__gclk_jbus, width: 8
  wire :xcol_0__gclk_cmp, width: 8
  wire :xcol_0__gclk_ddr, width: 8
  wire :xcol_0__ddr_c12
  wire :xc1_sctag_1__jbus_out
  wire :xc1_sctag_1__ddr_out
  wire :xc1_sctag_1__cmp_out
  wire :xc1_sctag_1__jbus_in
  wire :xc1_sctag_1__ddr_in
  wire :xc1_sctag_1__cmp_in
  wire :xc3_sctag_0__jbus_out
  wire :xc3_sctag_0__ddr_out
  wire :xc3_sctag_0__cmp_out
  wire :xc3_sctag_0__jbus_in
  wire :xc3_sctag_0__ddr_in
  wire :xc3_sctag_0__cmp_in
  wire :xc2_sctag_1__jbus_out
  wire :xc2_sctag_1__ddr_out
  wire :xc2_sctag_1__cmp_out
  wire :xc2_sctag_1__jbus_in
  wire :xc2_sctag_1__ddr_in
  wire :xc2_sctag_1__cmp_in
  wire :xcol_3__jbus_c12
  wire :xcol_3__cmp_c12
  wire :xcol_3__cmp_sctag_out, width: 2
  wire :xcol_3__ddr_sctag_out, width: 2
  wire :xcol_3__jbus_sctag_out, width: 2
  wire :xcol_3__gclk_jbus, width: 8
  wire :xcol_3__gclk_cmp, width: 8
  wire :xcol_3__gclk_ddr, width: 8
  wire :xcol_3__ddr_c12
  wire :xc0_sctag_0__jbus_out
  wire :xc0_sctag_0__ddr_out
  wire :xc0_sctag_0__cmp_out
  wire :xc0_sctag_0__jbus_in
  wire :xc0_sctag_0__ddr_in
  wire :xc0_sctag_0__cmp_in
  wire :xc3_sctag_1__jbus_out
  wire :xc3_sctag_1__ddr_out
  wire :xc3_sctag_1__cmp_out
  wire :xc3_sctag_1__jbus_in
  wire :xc3_sctag_1__ddr_in
  wire :xc3_sctag_1__cmp_in
  wire :xcol_1__jbus_c12
  wire :xcol_1__cmp_c12
  wire :xcol_1__cmp_sctag_out, width: 2
  wire :xcol_1__ddr_sctag_out, width: 2
  wire :xcol_1__jbus_sctag_out, width: 2
  wire :xcol_1__gclk_jbus, width: 8
  wire :xcol_1__gclk_cmp, width: 8
  wire :xcol_1__gclk_ddr, width: 8
  wire :xcol_1__ddr_c12
  wire :xc1_sctag_0__jbus_out
  wire :xc1_sctag_0__ddr_out
  wire :xc1_sctag_0__cmp_out
  wire :xc1_sctag_0__jbus_in
  wire :xc1_sctag_0__ddr_in
  wire :xc1_sctag_0__cmp_in
  wire :xrow_cmp_c11, width: 4
  wire :xrow_jbus_c11, width: 4
  wire :xrow_ddr_c11, width: 4
  wire :xcol_2__jbus_c12
  wire :xcol_2__cmp_c12
  wire :xcol_2__cmp_sctag_out, width: 2
  wire :xcol_2__ddr_sctag_out, width: 2
  wire :xcol_2__jbus_sctag_out, width: 2
  wire :xcol_2__gclk_jbus, width: 8
  wire :xcol_2__gclk_cmp, width: 8
  wire :xcol_2__gclk_ddr, width: 8
  wire :xcol_2__ddr_c12
  wire :xc0_sctag_1__jbus_out
  wire :xc0_sctag_1__ddr_out
  wire :xc0_sctag_1__cmp_out
  wire :xc0_sctag_1__jbus_in
  wire :xc0_sctag_1__ddr_in
  wire :xc0_sctag_1__cmp_in

  instance :x3, BwClkGclkInv224x
  port [:x3, :clkout] => :fdbk_center
  port :clk_fdbk_in => [:x3, :clkin]

  instance :xc2_sctag_0_, BwClkGclkSctag3inv
  port [:xc2_sctag_0_, :jbus_out] => :xc2_sctag_0__jbus_out
  port [:xc2_sctag_0_, :ddr_out] => :xc2_sctag_0__ddr_out
  port [:xc2_sctag_0_, :cmp_out] => :xc2_sctag_0__cmp_out
  port :xc2_sctag_0__jbus_in => [:xc2_sctag_0_, :jbus_in]
  port :xc2_sctag_0__ddr_in => [:xc2_sctag_0_, :ddr_in]
  port :xc2_sctag_0__cmp_in => [:xc2_sctag_0_, :cmp_in]

  instance :xcol_0_, BwClkGlVrtAll
  port :xcol_0__jbus_c12 => [:xcol_0_, :jbus_c12]
  port :xcol_0__cmp_c12 => [:xcol_0_, :cmp_c12]
  port [:xcol_0_, :cmp_sctag_out] => :xcol_0__cmp_sctag_out
  port :cmp_col0_c8 => [:xcol_0_, :cmp_sctag_in]
  port :ddr_col0_c8 => [:xcol_0_, :ddr_sctag_in]
  port [:xcol_0_, :ddr_sctag_out] => :xcol_0__ddr_sctag_out
  port :jbus_col0_c8 => [:xcol_0_, :jbus_sctag_in]
  port [:xcol_0_, :jbus_sctag_out] => :xcol_0__jbus_sctag_out
  port [:xcol_0_, :gclk_jbus] => :xcol_0__gclk_jbus
  port [:xcol_0_, :gclk_cmp] => :xcol_0__gclk_cmp
  port [:xcol_0_, :gclk_ddr] => :xcol_0__gclk_ddr
  port :xcol_0__ddr_c12 => [:xcol_0_, :ddr_c12]

  instance :xc1_sctag_1_, BwClkGclkSctag3inv
  port [:xc1_sctag_1_, :jbus_out] => :xc1_sctag_1__jbus_out
  port [:xc1_sctag_1_, :ddr_out] => :xc1_sctag_1__ddr_out
  port [:xc1_sctag_1_, :cmp_out] => :xc1_sctag_1__cmp_out
  port :xc1_sctag_1__jbus_in => [:xc1_sctag_1_, :jbus_in]
  port :xc1_sctag_1__ddr_in => [:xc1_sctag_1_, :ddr_in]
  port :xc1_sctag_1__cmp_in => [:xc1_sctag_1_, :cmp_in]

  instance :xc3_sctag_0_, BwClkGclkSctag3inv
  port [:xc3_sctag_0_, :jbus_out] => :xc3_sctag_0__jbus_out
  port [:xc3_sctag_0_, :ddr_out] => :xc3_sctag_0__ddr_out
  port [:xc3_sctag_0_, :cmp_out] => :xc3_sctag_0__cmp_out
  port :xc3_sctag_0__jbus_in => [:xc3_sctag_0_, :jbus_in]
  port :xc3_sctag_0__ddr_in => [:xc3_sctag_0_, :ddr_in]
  port :xc3_sctag_0__cmp_in => [:xc3_sctag_0_, :cmp_in]

  instance :xc2_sctag_1_, BwClkGclkSctag3inv
  port [:xc2_sctag_1_, :jbus_out] => :xc2_sctag_1__jbus_out
  port [:xc2_sctag_1_, :ddr_out] => :xc2_sctag_1__ddr_out
  port [:xc2_sctag_1_, :cmp_out] => :xc2_sctag_1__cmp_out
  port :xc2_sctag_1__jbus_in => [:xc2_sctag_1_, :jbus_in]
  port :xc2_sctag_1__ddr_in => [:xc2_sctag_1_, :ddr_in]
  port :xc2_sctag_1__cmp_in => [:xc2_sctag_1_, :cmp_in]

  instance :xcenter, BwClkGclkCenter3inv
  port [:xcenter, :jbus_out] => :jbus_center
  port [:xcenter, :ddr_out] => :ddr_center
  port [:xcenter, :cmp_out] => :cmp_center
  port :gclk_jbus => [:xcenter, :jbus_in]
  port :gclk_ddr => [:xcenter, :ddr_in]
  port :gclk_cmp => [:xcenter, :cmp_in]

  instance :xcol_3_, BwClkGlVrtAll
  port :xcol_3__jbus_c12 => [:xcol_3_, :jbus_c12]
  port :xcol_3__cmp_c12 => [:xcol_3_, :cmp_c12]
  port [:xcol_3_, :cmp_sctag_out] => :xcol_3__cmp_sctag_out
  port :cmp_col3_c8 => [:xcol_3_, :cmp_sctag_in]
  port :ddr_col3_c8 => [:xcol_3_, :ddr_sctag_in]
  port [:xcol_3_, :ddr_sctag_out] => :xcol_3__ddr_sctag_out
  port :jbus_col3_c8 => [:xcol_3_, :jbus_sctag_in]
  port [:xcol_3_, :jbus_sctag_out] => :xcol_3__jbus_sctag_out
  port [:xcol_3_, :gclk_jbus] => :xcol_3__gclk_jbus
  port [:xcol_3_, :gclk_cmp] => :xcol_3__gclk_cmp
  port [:xcol_3_, :gclk_ddr] => :xcol_3__gclk_ddr
  port :xcol_3__ddr_c12 => [:xcol_3_, :ddr_c12]

  instance :xc0_sctag_0_, BwClkGclkSctag3inv
  port [:xc0_sctag_0_, :jbus_out] => :xc0_sctag_0__jbus_out
  port [:xc0_sctag_0_, :ddr_out] => :xc0_sctag_0__ddr_out
  port [:xc0_sctag_0_, :cmp_out] => :xc0_sctag_0__cmp_out
  port :xc0_sctag_0__jbus_in => [:xc0_sctag_0_, :jbus_in]
  port :xc0_sctag_0__ddr_in => [:xc0_sctag_0_, :ddr_in]
  port :xc0_sctag_0__cmp_in => [:xc0_sctag_0_, :cmp_in]

  instance :xc3_sctag_1_, BwClkGclkSctag3inv
  port [:xc3_sctag_1_, :jbus_out] => :xc3_sctag_1__jbus_out
  port [:xc3_sctag_1_, :ddr_out] => :xc3_sctag_1__ddr_out
  port [:xc3_sctag_1_, :cmp_out] => :xc3_sctag_1__cmp_out
  port :xc3_sctag_1__jbus_in => [:xc3_sctag_1_, :jbus_in]
  port :xc3_sctag_1__ddr_in => [:xc3_sctag_1_, :ddr_in]
  port :xc3_sctag_1__cmp_in => [:xc3_sctag_1_, :cmp_in]

  instance :xfdbk, BwClkGlFdbk
  port :phase_10ps => [:xfdbk, :phase_10ps]
  port :fdbk_center => [:xfdbk, :clk_fdbk_in]
  port [:xfdbk, :clk_fdbk_out] => :clk_fdbk_out

  instance :xcol_1_, BwClkGlVrtAll
  port :xcol_1__jbus_c12 => [:xcol_1_, :jbus_c12]
  port :xcol_1__cmp_c12 => [:xcol_1_, :cmp_c12]
  port [:xcol_1_, :cmp_sctag_out] => :xcol_1__cmp_sctag_out
  port :cmp_col1_c8 => [:xcol_1_, :cmp_sctag_in]
  port :ddr_col1_c8 => [:xcol_1_, :ddr_sctag_in]
  port [:xcol_1_, :ddr_sctag_out] => :xcol_1__ddr_sctag_out
  port :jbus_col1_c8 => [:xcol_1_, :jbus_sctag_in]
  port [:xcol_1_, :jbus_sctag_out] => :xcol_1__jbus_sctag_out
  port [:xcol_1_, :gclk_jbus] => :xcol_1__gclk_jbus
  port [:xcol_1_, :gclk_cmp] => :xcol_1__gclk_cmp
  port [:xcol_1_, :gclk_ddr] => :xcol_1__gclk_ddr
  port :xcol_1__ddr_c12 => [:xcol_1_, :ddr_c12]

  instance :xc1_sctag_0_, BwClkGclkSctag3inv
  port [:xc1_sctag_0_, :jbus_out] => :xc1_sctag_0__jbus_out
  port [:xc1_sctag_0_, :ddr_out] => :xc1_sctag_0__ddr_out
  port [:xc1_sctag_0_, :cmp_out] => :xc1_sctag_0__cmp_out
  port :xc1_sctag_0__jbus_in => [:xc1_sctag_0_, :jbus_in]
  port :xc1_sctag_0__ddr_in => [:xc1_sctag_0_, :ddr_in]
  port :xc1_sctag_0__cmp_in => [:xc1_sctag_0_, :cmp_in]

  instance :xrow, BwClkGlHz
  port :ddr_center => [:xrow, :ddr_center]
  port :jbus_center => [:xrow, :jbus_center]
  port :cmp_center => [:xrow, :cmp_center]
  port [:xrow, :cmp_c11] => :xrow_cmp_c11
  port [:xrow, :jbus_c11] => :xrow_jbus_c11
  port [:xrow, :ddr_c11] => :xrow_ddr_c11

  instance :xcol_2_, BwClkGlVrtAll
  port :xcol_2__jbus_c12 => [:xcol_2_, :jbus_c12]
  port :xcol_2__cmp_c12 => [:xcol_2_, :cmp_c12]
  port [:xcol_2_, :cmp_sctag_out] => :xcol_2__cmp_sctag_out
  port :cmp_col2_c8 => [:xcol_2_, :cmp_sctag_in]
  port :ddr_col2_c8 => [:xcol_2_, :ddr_sctag_in]
  port [:xcol_2_, :ddr_sctag_out] => :xcol_2__ddr_sctag_out
  port :jbus_col2_c8 => [:xcol_2_, :jbus_sctag_in]
  port [:xcol_2_, :jbus_sctag_out] => :xcol_2__jbus_sctag_out
  port [:xcol_2_, :gclk_jbus] => :xcol_2__gclk_jbus
  port [:xcol_2_, :gclk_cmp] => :xcol_2__gclk_cmp
  port [:xcol_2_, :gclk_ddr] => :xcol_2__gclk_ddr
  port :xcol_2__ddr_c12 => [:xcol_2_, :ddr_c12]

  instance :xc0_sctag_1_, BwClkGclkSctag3inv
  port [:xc0_sctag_1_, :jbus_out] => :xc0_sctag_1__jbus_out
  port [:xc0_sctag_1_, :ddr_out] => :xc0_sctag_1__ddr_out
  port [:xc0_sctag_1_, :cmp_out] => :xc0_sctag_1__cmp_out
  port :xc0_sctag_1__jbus_in => [:xc0_sctag_1_, :jbus_in]
  port :xc0_sctag_1__ddr_in => [:xc0_sctag_1_, :ddr_in]
  port :xc0_sctag_1__cmp_in => [:xc0_sctag_1_, :cmp_in]

  behavior do
    xc2_sctag_0__jbus_in <= jbus_col2_c9[0]
    xc2_sctag_0__ddr_in <= ddr_col2_c9[0]
    xc2_sctag_0__cmp_in <= cmp_col2_c9[0]
    xcol_0__jbus_c12 <= jbus_c11[0]
    xcol_0__cmp_c12 <= cmp_c11[0]
    cmp_col0_c9 <= xcol_0__cmp_sctag_out
    ddr_col0_c9 <= xcol_0__ddr_sctag_out
    jbus_col0_c9 <= xcol_0__jbus_sctag_out
    gclk_jbus_c0_r <= xcol_0__gclk_jbus
    gclk_cmp_c0_r <= xcol_0__gclk_cmp
    gclk_ddr_c0_r <= xcol_0__gclk_ddr
    xcol_0__ddr_c12 <= ddr_c11[0]
    xc1_sctag_1__jbus_in <= jbus_col1_c9[1]
    xc1_sctag_1__ddr_in <= ddr_col1_c9[1]
    xc1_sctag_1__cmp_in <= cmp_col1_c9[1]
    xc3_sctag_0__jbus_in <= jbus_col3_c9[0]
    xc3_sctag_0__ddr_in <= ddr_col3_c9[0]
    xc3_sctag_0__cmp_in <= cmp_col3_c9[0]
    xc2_sctag_1__jbus_in <= jbus_col2_c9[1]
    xc2_sctag_1__ddr_in <= ddr_col2_c9[1]
    xc2_sctag_1__cmp_in <= cmp_col2_c9[1]
    xcol_3__jbus_c12 <= jbus_c11[3]
    xcol_3__cmp_c12 <= cmp_c11[3]
    cmp_col3_c9 <= xcol_3__cmp_sctag_out
    ddr_col3_c9 <= xcol_3__ddr_sctag_out
    jbus_col3_c9 <= xcol_3__jbus_sctag_out
    gclk_jbus_c3_r <= xcol_3__gclk_jbus
    gclk_cmp_c3_r <= xcol_3__gclk_cmp
    gclk_ddr_c3_r <= xcol_3__gclk_ddr
    xcol_3__ddr_c12 <= ddr_c11[3]
    xc0_sctag_0__jbus_in <= jbus_col0_c9[0]
    xc0_sctag_0__ddr_in <= ddr_col0_c9[0]
    xc0_sctag_0__cmp_in <= cmp_col0_c9[0]
    xc3_sctag_1__jbus_in <= jbus_col3_c9[1]
    xc3_sctag_1__ddr_in <= ddr_col3_c9[1]
    xc3_sctag_1__cmp_in <= cmp_col3_c9[1]
    xcol_1__jbus_c12 <= jbus_c11[1]
    xcol_1__cmp_c12 <= cmp_c11[1]
    cmp_col1_c9 <= xcol_1__cmp_sctag_out
    ddr_col1_c9 <= xcol_1__ddr_sctag_out
    jbus_col1_c9 <= xcol_1__jbus_sctag_out
    gclk_jbus_c1_r <= xcol_1__gclk_jbus
    gclk_cmp_c1_r <= xcol_1__gclk_cmp
    gclk_ddr_c1_r <= xcol_1__gclk_ddr
    xcol_1__ddr_c12 <= ddr_c11[1]
    xc1_sctag_0__jbus_in <= jbus_col1_c9[0]
    xc1_sctag_0__ddr_in <= ddr_col1_c9[0]
    xc1_sctag_0__cmp_in <= cmp_col1_c9[0]
    cmp_c11 <= xrow_cmp_c11
    jbus_c11 <= xrow_jbus_c11
    ddr_c11 <= xrow_ddr_c11
    xcol_2__jbus_c12 <= jbus_c11[2]
    xcol_2__cmp_c12 <= cmp_c11[2]
    cmp_col2_c9 <= xcol_2__cmp_sctag_out
    ddr_col2_c9 <= xcol_2__ddr_sctag_out
    jbus_col2_c9 <= xcol_2__jbus_sctag_out
    gclk_jbus_c2_r <= xcol_2__gclk_jbus
    gclk_cmp_c2_r <= xcol_2__gclk_cmp
    gclk_ddr_c2_r <= xcol_2__gclk_ddr
    xcol_2__ddr_c12 <= ddr_c11[2]
    xc0_sctag_1__jbus_in <= jbus_col0_c9[1]
    xc0_sctag_1__ddr_in <= ddr_col0_c9[1]
    xc0_sctag_1__cmp_in <= cmp_col0_c9[1]
    jbus_col2_c8 <= cat(xc2_sctag_1__jbus_out, xc2_sctag_0__jbus_out)
    ddr_col2_c8 <= cat(xc2_sctag_1__ddr_out, xc2_sctag_0__ddr_out)
    cmp_col2_c8 <= cat(xc2_sctag_1__cmp_out, xc2_sctag_0__cmp_out)
    jbus_col1_c8 <= cat(xc1_sctag_1__jbus_out, xc1_sctag_0__jbus_out)
    ddr_col1_c8 <= cat(xc1_sctag_1__ddr_out, xc1_sctag_0__ddr_out)
    cmp_col1_c8 <= cat(xc1_sctag_1__cmp_out, xc1_sctag_0__cmp_out)
    jbus_col3_c8 <= cat(xc3_sctag_1__jbus_out, xc3_sctag_0__jbus_out)
    ddr_col3_c8 <= cat(xc3_sctag_1__ddr_out, xc3_sctag_0__ddr_out)
    cmp_col3_c8 <= cat(xc3_sctag_1__cmp_out, xc3_sctag_0__cmp_out)
    jbus_col0_c8 <= cat(xc0_sctag_1__jbus_out, xc0_sctag_0__jbus_out)
    ddr_col0_c8 <= cat(xc0_sctag_1__ddr_out, xc0_sctag_0__ddr_out)
    cmp_col0_c8 <= cat(xc0_sctag_1__cmp_out, xc0_sctag_0__cmp_out)
  end
end
