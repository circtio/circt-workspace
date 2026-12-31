# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cpx_mcr_dp.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/ccx/rtl/cpx_mcr_dp.v:949 (fixed configuration)
class CpxMcrDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_mcr_dp"
  end

  output :data_out_x_, width: 150
  input :arb_grant_a
  input :arb_qsel0_a
  input :arb_qsel1_a
  input :arb_q0_holdbar_a
  input :arb_shift_a
  input :src_cpx_data_a, width: 150
  input :data_crit_x_, width: 150
  input :data_ncrit_x_, width: 150
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :ccx_aclk
  input :ccx_bclk
  input :tcu_scan_en
  output :scan_out
  output :ccx_aclk_out
  output :ccx_bclk_out
  output :tcu_pce_ov_out
  output :tcu_scan_en_out

  wire :pce_ov
  wire :stop
  wire :siclk_in
  wire :soclk_in
  wire :se
  wire :src_data_a, width: 150
  wire :l1clka
  wire :l1clkb
  wire :i0_scanin
  wire :i0_scanout
  wire :i1_scanin
  wire :i1_scanout
  wire :i2_scanin
  wire :i2_scanout
  wire :i3_scanin
  wire :i3_scanout
  wire :i4_scanin
  wire :i4_scanout
  wire :i5_scanin
  wire :i5_scanout
  wire :i6_scanin
  wire :i6_scanout
  wire :i7_scanin
  wire :i7_scanout
  wire :i8_scanin
  wire :i8_scanout
  wire :i9_scanin
  wire :i9_scanout
  wire :i10_scanin
  wire :i10_scanout
  wire :i11_scanin
  wire :i11_scanout
  wire :i12_scanin
  wire :i12_scanout
  wire :i13_scanin
  wire :i13_scanout
  wire :i14_scanin
  wire :i14_scanout
  wire :buf_hfn_din, width: 4
  wire :buf_hfn_dout, width: 4
  wire :gkt_hdra_l1en
  wire :gkt_hdrb_l1en
  wire :i0_data_a, width: 10
  wire :i0_data_crit_x_l, width: 10
  wire :i0_data_ncrit_x_l, width: 10
  wire :i0_data_x_l, width: 10
  wire :i1_data_a, width: 10
  wire :i1_data_crit_x_l, width: 10
  wire :i1_data_ncrit_x_l, width: 10
  wire :i1_data_x_l, width: 10
  wire :i2_data_a, width: 10
  wire :i2_data_crit_x_l, width: 10
  wire :i2_data_ncrit_x_l, width: 10
  wire :i2_data_x_l, width: 10
  wire :i3_data_a, width: 10
  wire :i3_data_crit_x_l, width: 10
  wire :i3_data_ncrit_x_l, width: 10
  wire :i3_data_x_l, width: 10
  wire :i4_data_a, width: 10
  wire :i4_data_crit_x_l, width: 10
  wire :i4_data_ncrit_x_l, width: 10
  wire :i4_data_x_l, width: 10
  wire :i5_data_a, width: 10
  wire :i5_data_crit_x_l, width: 10
  wire :i5_data_ncrit_x_l, width: 10
  wire :i5_data_x_l, width: 10
  wire :i6_data_a, width: 10
  wire :i6_data_crit_x_l, width: 10
  wire :i6_data_ncrit_x_l, width: 10
  wire :i6_data_x_l, width: 10
  wire :i7_data_a, width: 10
  wire :i7_data_crit_x_l, width: 10
  wire :i7_data_ncrit_x_l, width: 10
  wire :i7_data_x_l, width: 10
  wire :i8_data_a, width: 10
  wire :i8_data_crit_x_l, width: 10
  wire :i8_data_ncrit_x_l, width: 10
  wire :i8_data_x_l, width: 10
  wire :i9_data_a, width: 10
  wire :i9_data_crit_x_l, width: 10
  wire :i9_data_ncrit_x_l, width: 10
  wire :i9_data_x_l, width: 10
  wire :i10_data_a, width: 10
  wire :i10_data_crit_x_l, width: 10
  wire :i10_data_ncrit_x_l, width: 10
  wire :i10_data_x_l, width: 10
  wire :i11_data_a, width: 10
  wire :i11_data_crit_x_l, width: 10
  wire :i11_data_ncrit_x_l, width: 10
  wire :i11_data_x_l, width: 10
  wire :i12_data_a, width: 10
  wire :i12_data_crit_x_l, width: 10
  wire :i12_data_ncrit_x_l, width: 10
  wire :i12_data_x_l, width: 10
  wire :i13_data_a, width: 10
  wire :i13_data_crit_x_l, width: 10
  wire :i13_data_ncrit_x_l, width: 10
  wire :i13_data_x_l, width: 10
  wire :i14_data_a, width: 10
  wire :i14_data_crit_x_l, width: 10
  wire :i14_data_ncrit_x_l, width: 10
  wire :i14_data_x_l, width: 10

  instance :buf_hfn, BuffMacroDbuff8xStackNoneVertical1Width4
  port :buf_hfn_din => [:buf_hfn, :din]
  port [:buf_hfn, :dout] => :buf_hfn_dout

  instance :gkt_hdra, CcxL1clkhdrCtlMacroDl1hdr24x
  port :l2clk => [:gkt_hdra, :l2clk]
  port :gkt_hdra_l1en => [:gkt_hdra, :l1en]
  port :pce_ov => [:gkt_hdra, :pce_ov]
  port :stop => [:gkt_hdra, :stop]
  port :se => [:gkt_hdra, :se]
  port [:gkt_hdra, :l1clk] => :l1clka

  instance :gkt_hdrb, CcxL1clkhdrCtlMacroDl1hdr24x
  port :l2clk => [:gkt_hdrb, :l2clk]
  port :gkt_hdrb_l1en => [:gkt_hdrb, :l1en]
  port :pce_ov => [:gkt_hdrb, :pce_ov]
  port :stop => [:gkt_hdrb, :stop]
  port :se => [:gkt_hdrb, :se]
  port [:gkt_hdrb, :l1clk] => :l1clkb

  instance :i0, CcxNewMacroTypeCR
  port :l2clk => [:i0, :l2clk]
  port :l1clka => [:i0, :l1clk]
  port :arb_q0_holdbar_a => [:i0, :pce0]
  port :arb_qsel1_a => [:i0, :pce1]
  port :pce_ov => [:i0, :pce_ov]
  port :se => [:i0, :se]
  port :stop => [:i0, :stop]
  port :siclk_in => [:i0, :siclk_in]
  port :soclk_in => [:i0, :soclk_in]
  port :i0_scanin => [:i0, :scan_in]
  port :arb_grant_a => [:i0, :grant_a]
  port :arb_qsel0_a => [:i0, :qsel0]
  port :arb_shift_a => [:i0, :shift]
  port :i0_data_a => [:i0, :data_a]
  port :i0_data_crit_x_l => [:i0, :data_crit_x_l]
  port :i0_data_ncrit_x_l => [:i0, :data_ncrit_x_l]
  port [:i0, :data_x_l] => :i0_data_x_l
  port [:i0, :scan_out] => :i0_scanout

  instance :i1, CcxNewMacroTypeCR
  port :l2clk => [:i1, :l2clk]
  port :l1clka => [:i1, :l1clk]
  port :arb_q0_holdbar_a => [:i1, :pce0]
  port :arb_qsel1_a => [:i1, :pce1]
  port :pce_ov => [:i1, :pce_ov]
  port :se => [:i1, :se]
  port :stop => [:i1, :stop]
  port :siclk_in => [:i1, :siclk_in]
  port :soclk_in => [:i1, :soclk_in]
  port :i1_scanin => [:i1, :scan_in]
  port :arb_grant_a => [:i1, :grant_a]
  port :arb_qsel0_a => [:i1, :qsel0]
  port :arb_shift_a => [:i1, :shift]
  port :i1_data_a => [:i1, :data_a]
  port :i1_data_crit_x_l => [:i1, :data_crit_x_l]
  port :i1_data_ncrit_x_l => [:i1, :data_ncrit_x_l]
  port [:i1, :data_x_l] => :i1_data_x_l
  port [:i1, :scan_out] => :i1_scanout

  instance :i2, CcxNewMacroTypeCR
  port :l2clk => [:i2, :l2clk]
  port :l1clka => [:i2, :l1clk]
  port :arb_q0_holdbar_a => [:i2, :pce0]
  port :arb_qsel1_a => [:i2, :pce1]
  port :pce_ov => [:i2, :pce_ov]
  port :se => [:i2, :se]
  port :stop => [:i2, :stop]
  port :siclk_in => [:i2, :siclk_in]
  port :soclk_in => [:i2, :soclk_in]
  port :i2_scanin => [:i2, :scan_in]
  port :arb_grant_a => [:i2, :grant_a]
  port :arb_qsel0_a => [:i2, :qsel0]
  port :arb_shift_a => [:i2, :shift]
  port :i2_data_a => [:i2, :data_a]
  port :i2_data_crit_x_l => [:i2, :data_crit_x_l]
  port :i2_data_ncrit_x_l => [:i2, :data_ncrit_x_l]
  port [:i2, :data_x_l] => :i2_data_x_l
  port [:i2, :scan_out] => :i2_scanout

  instance :i3, CcxNewMacroTypeCR
  port :l2clk => [:i3, :l2clk]
  port :l1clka => [:i3, :l1clk]
  port :arb_q0_holdbar_a => [:i3, :pce0]
  port :arb_qsel1_a => [:i3, :pce1]
  port :pce_ov => [:i3, :pce_ov]
  port :se => [:i3, :se]
  port :stop => [:i3, :stop]
  port :siclk_in => [:i3, :siclk_in]
  port :soclk_in => [:i3, :soclk_in]
  port :i3_scanin => [:i3, :scan_in]
  port :arb_grant_a => [:i3, :grant_a]
  port :arb_qsel0_a => [:i3, :qsel0]
  port :arb_shift_a => [:i3, :shift]
  port :i3_data_a => [:i3, :data_a]
  port :i3_data_crit_x_l => [:i3, :data_crit_x_l]
  port :i3_data_ncrit_x_l => [:i3, :data_ncrit_x_l]
  port [:i3, :data_x_l] => :i3_data_x_l
  port [:i3, :scan_out] => :i3_scanout

  instance :i4, CcxNewMacroTypeCR
  port :l2clk => [:i4, :l2clk]
  port :l1clka => [:i4, :l1clk]
  port :arb_q0_holdbar_a => [:i4, :pce0]
  port :arb_qsel1_a => [:i4, :pce1]
  port :pce_ov => [:i4, :pce_ov]
  port :se => [:i4, :se]
  port :stop => [:i4, :stop]
  port :siclk_in => [:i4, :siclk_in]
  port :soclk_in => [:i4, :soclk_in]
  port :i4_scanin => [:i4, :scan_in]
  port :arb_grant_a => [:i4, :grant_a]
  port :arb_qsel0_a => [:i4, :qsel0]
  port :arb_shift_a => [:i4, :shift]
  port :i4_data_a => [:i4, :data_a]
  port :i4_data_crit_x_l => [:i4, :data_crit_x_l]
  port :i4_data_ncrit_x_l => [:i4, :data_ncrit_x_l]
  port [:i4, :data_x_l] => :i4_data_x_l
  port [:i4, :scan_out] => :i4_scanout

  instance :i5, CcxNewMacroTypeCR
  port :l2clk => [:i5, :l2clk]
  port :l1clka => [:i5, :l1clk]
  port :arb_q0_holdbar_a => [:i5, :pce0]
  port :arb_qsel1_a => [:i5, :pce1]
  port :pce_ov => [:i5, :pce_ov]
  port :se => [:i5, :se]
  port :stop => [:i5, :stop]
  port :siclk_in => [:i5, :siclk_in]
  port :soclk_in => [:i5, :soclk_in]
  port :i5_scanin => [:i5, :scan_in]
  port :arb_grant_a => [:i5, :grant_a]
  port :arb_qsel0_a => [:i5, :qsel0]
  port :arb_shift_a => [:i5, :shift]
  port :i5_data_a => [:i5, :data_a]
  port :i5_data_crit_x_l => [:i5, :data_crit_x_l]
  port :i5_data_ncrit_x_l => [:i5, :data_ncrit_x_l]
  port [:i5, :data_x_l] => :i5_data_x_l
  port [:i5, :scan_out] => :i5_scanout

  instance :i6, CcxNewMacroTypeCR
  port :l2clk => [:i6, :l2clk]
  port :l1clka => [:i6, :l1clk]
  port :arb_q0_holdbar_a => [:i6, :pce0]
  port :arb_qsel1_a => [:i6, :pce1]
  port :pce_ov => [:i6, :pce_ov]
  port :se => [:i6, :se]
  port :stop => [:i6, :stop]
  port :siclk_in => [:i6, :siclk_in]
  port :soclk_in => [:i6, :soclk_in]
  port :i6_scanin => [:i6, :scan_in]
  port :arb_grant_a => [:i6, :grant_a]
  port :arb_qsel0_a => [:i6, :qsel0]
  port :arb_shift_a => [:i6, :shift]
  port :i6_data_a => [:i6, :data_a]
  port :i6_data_crit_x_l => [:i6, :data_crit_x_l]
  port :i6_data_ncrit_x_l => [:i6, :data_ncrit_x_l]
  port [:i6, :data_x_l] => :i6_data_x_l
  port [:i6, :scan_out] => :i6_scanout

  instance :i7, CcxNewMacroTypeCR
  port :l2clk => [:i7, :l2clk]
  port :l1clka => [:i7, :l1clk]
  port :arb_q0_holdbar_a => [:i7, :pce0]
  port :arb_qsel1_a => [:i7, :pce1]
  port :pce_ov => [:i7, :pce_ov]
  port :se => [:i7, :se]
  port :stop => [:i7, :stop]
  port :siclk_in => [:i7, :siclk_in]
  port :soclk_in => [:i7, :soclk_in]
  port :i7_scanin => [:i7, :scan_in]
  port :arb_grant_a => [:i7, :grant_a]
  port :arb_qsel0_a => [:i7, :qsel0]
  port :arb_shift_a => [:i7, :shift]
  port :i7_data_a => [:i7, :data_a]
  port :i7_data_crit_x_l => [:i7, :data_crit_x_l]
  port :i7_data_ncrit_x_l => [:i7, :data_ncrit_x_l]
  port [:i7, :data_x_l] => :i7_data_x_l
  port [:i7, :scan_out] => :i7_scanout

  instance :i8, CcxNewMacroTypeCR
  port :l2clk => [:i8, :l2clk]
  port :l1clkb => [:i8, :l1clk]
  port :arb_q0_holdbar_a => [:i8, :pce0]
  port :arb_qsel1_a => [:i8, :pce1]
  port :pce_ov => [:i8, :pce_ov]
  port :se => [:i8, :se]
  port :stop => [:i8, :stop]
  port :siclk_in => [:i8, :siclk_in]
  port :soclk_in => [:i8, :soclk_in]
  port :i8_scanin => [:i8, :scan_in]
  port :arb_grant_a => [:i8, :grant_a]
  port :arb_qsel0_a => [:i8, :qsel0]
  port :arb_shift_a => [:i8, :shift]
  port :i8_data_a => [:i8, :data_a]
  port :i8_data_crit_x_l => [:i8, :data_crit_x_l]
  port :i8_data_ncrit_x_l => [:i8, :data_ncrit_x_l]
  port [:i8, :data_x_l] => :i8_data_x_l
  port [:i8, :scan_out] => :i8_scanout

  instance :i9, CcxNewMacroTypeCR
  port :l2clk => [:i9, :l2clk]
  port :l1clkb => [:i9, :l1clk]
  port :arb_q0_holdbar_a => [:i9, :pce0]
  port :arb_qsel1_a => [:i9, :pce1]
  port :pce_ov => [:i9, :pce_ov]
  port :se => [:i9, :se]
  port :stop => [:i9, :stop]
  port :siclk_in => [:i9, :siclk_in]
  port :soclk_in => [:i9, :soclk_in]
  port :i9_scanin => [:i9, :scan_in]
  port :arb_grant_a => [:i9, :grant_a]
  port :arb_qsel0_a => [:i9, :qsel0]
  port :arb_shift_a => [:i9, :shift]
  port :i9_data_a => [:i9, :data_a]
  port :i9_data_crit_x_l => [:i9, :data_crit_x_l]
  port :i9_data_ncrit_x_l => [:i9, :data_ncrit_x_l]
  port [:i9, :data_x_l] => :i9_data_x_l
  port [:i9, :scan_out] => :i9_scanout

  instance :i10, CcxNewMacroTypeCR
  port :l2clk => [:i10, :l2clk]
  port :l1clkb => [:i10, :l1clk]
  port :arb_q0_holdbar_a => [:i10, :pce0]
  port :arb_qsel1_a => [:i10, :pce1]
  port :pce_ov => [:i10, :pce_ov]
  port :se => [:i10, :se]
  port :stop => [:i10, :stop]
  port :siclk_in => [:i10, :siclk_in]
  port :soclk_in => [:i10, :soclk_in]
  port :i10_scanin => [:i10, :scan_in]
  port :arb_grant_a => [:i10, :grant_a]
  port :arb_qsel0_a => [:i10, :qsel0]
  port :arb_shift_a => [:i10, :shift]
  port :i10_data_a => [:i10, :data_a]
  port :i10_data_crit_x_l => [:i10, :data_crit_x_l]
  port :i10_data_ncrit_x_l => [:i10, :data_ncrit_x_l]
  port [:i10, :data_x_l] => :i10_data_x_l
  port [:i10, :scan_out] => :i10_scanout

  instance :i11, CcxNewMacroTypeCR
  port :l2clk => [:i11, :l2clk]
  port :l1clkb => [:i11, :l1clk]
  port :arb_q0_holdbar_a => [:i11, :pce0]
  port :arb_qsel1_a => [:i11, :pce1]
  port :pce_ov => [:i11, :pce_ov]
  port :se => [:i11, :se]
  port :stop => [:i11, :stop]
  port :siclk_in => [:i11, :siclk_in]
  port :soclk_in => [:i11, :soclk_in]
  port :i11_scanin => [:i11, :scan_in]
  port :arb_grant_a => [:i11, :grant_a]
  port :arb_qsel0_a => [:i11, :qsel0]
  port :arb_shift_a => [:i11, :shift]
  port :i11_data_a => [:i11, :data_a]
  port :i11_data_crit_x_l => [:i11, :data_crit_x_l]
  port :i11_data_ncrit_x_l => [:i11, :data_ncrit_x_l]
  port [:i11, :data_x_l] => :i11_data_x_l
  port [:i11, :scan_out] => :i11_scanout

  instance :i12, CcxNewMacroTypeCR
  port :l2clk => [:i12, :l2clk]
  port :l1clkb => [:i12, :l1clk]
  port :arb_q0_holdbar_a => [:i12, :pce0]
  port :arb_qsel1_a => [:i12, :pce1]
  port :pce_ov => [:i12, :pce_ov]
  port :se => [:i12, :se]
  port :stop => [:i12, :stop]
  port :siclk_in => [:i12, :siclk_in]
  port :soclk_in => [:i12, :soclk_in]
  port :i12_scanin => [:i12, :scan_in]
  port :arb_grant_a => [:i12, :grant_a]
  port :arb_qsel0_a => [:i12, :qsel0]
  port :arb_shift_a => [:i12, :shift]
  port :i12_data_a => [:i12, :data_a]
  port :i12_data_crit_x_l => [:i12, :data_crit_x_l]
  port :i12_data_ncrit_x_l => [:i12, :data_ncrit_x_l]
  port [:i12, :data_x_l] => :i12_data_x_l
  port [:i12, :scan_out] => :i12_scanout

  instance :i13, CcxNewMacroTypeCR
  port :l2clk => [:i13, :l2clk]
  port :l1clkb => [:i13, :l1clk]
  port :arb_q0_holdbar_a => [:i13, :pce0]
  port :arb_qsel1_a => [:i13, :pce1]
  port :pce_ov => [:i13, :pce_ov]
  port :se => [:i13, :se]
  port :stop => [:i13, :stop]
  port :siclk_in => [:i13, :siclk_in]
  port :soclk_in => [:i13, :soclk_in]
  port :i13_scanin => [:i13, :scan_in]
  port :arb_grant_a => [:i13, :grant_a]
  port :arb_qsel0_a => [:i13, :qsel0]
  port :arb_shift_a => [:i13, :shift]
  port :i13_data_a => [:i13, :data_a]
  port :i13_data_crit_x_l => [:i13, :data_crit_x_l]
  port :i13_data_ncrit_x_l => [:i13, :data_ncrit_x_l]
  port [:i13, :data_x_l] => :i13_data_x_l
  port [:i13, :scan_out] => :i13_scanout

  instance :i14, CcxNewMacroTypeCR
  port :l2clk => [:i14, :l2clk]
  port :l1clkb => [:i14, :l1clk]
  port :arb_q0_holdbar_a => [:i14, :pce0]
  port :arb_qsel1_a => [:i14, :pce1]
  port :pce_ov => [:i14, :pce_ov]
  port :se => [:i14, :se]
  port :stop => [:i14, :stop]
  port :siclk_in => [:i14, :siclk_in]
  port :soclk_in => [:i14, :soclk_in]
  port :i14_scanin => [:i14, :scan_in]
  port :arb_grant_a => [:i14, :grant_a]
  port :arb_qsel0_a => [:i14, :qsel0]
  port :arb_shift_a => [:i14, :shift]
  port :i14_data_a => [:i14, :data_a]
  port :i14_data_crit_x_l => [:i14, :data_crit_x_l]
  port :i14_data_ncrit_x_l => [:i14, :data_ncrit_x_l]
  port [:i14, :data_x_l] => :i14_data_x_l
  port [:i14, :scan_out] => :i14_scanout

  behavior do
    pce_ov <= tcu_pce_ov_out
    stop <= lit(0, width: 1)
    siclk_in <= ccx_aclk_out
    soclk_in <= ccx_bclk_out
    se <= tcu_scan_en_out
    src_data_a <= src_cpx_data_a
    i14_scanin <= scan_in
    i13_scanin <= i14_scanout
    i12_scanin <= i13_scanout
    i11_scanin <= i12_scanout
    i10_scanin <= i11_scanout
    i9_scanin <= i10_scanout
    i8_scanin <= i9_scanout
    i7_scanin <= i8_scanout
    i6_scanin <= i7_scanout
    i5_scanin <= i6_scanout
    i4_scanin <= i5_scanout
    i3_scanin <= i4_scanout
    i2_scanin <= i3_scanout
    i1_scanin <= i2_scanout
    i0_scanin <= i1_scanout
    scan_out <= i0_scanout
    buf_hfn_din <= cat(ccx_aclk, ccx_bclk, tcu_pce_ov, tcu_scan_en)
    tcu_scan_en_out <= buf_hfn_dout[0]
    tcu_pce_ov_out <= buf_hfn_dout[1]
    ccx_bclk_out <= buf_hfn_dout[2]
    ccx_aclk_out <= buf_hfn_dout[3]
    gkt_hdra_l1en <= lit(1, width: 1)
    gkt_hdrb_l1en <= lit(1, width: 1)
    i0_data_a <= src_data_a[9..0]
    i0_data_crit_x_l <= data_crit_x_[9..0]
    i0_data_ncrit_x_l <= data_ncrit_x_[9..0]
    i1_data_a <= src_data_a[19..10]
    i1_data_crit_x_l <= data_crit_x_[19..10]
    i1_data_ncrit_x_l <= data_ncrit_x_[19..10]
    i2_data_a <= src_data_a[29..20]
    i2_data_crit_x_l <= data_crit_x_[29..20]
    i2_data_ncrit_x_l <= data_ncrit_x_[29..20]
    i3_data_a <= src_data_a[39..30]
    i3_data_crit_x_l <= data_crit_x_[39..30]
    i3_data_ncrit_x_l <= data_ncrit_x_[39..30]
    i4_data_a <= src_data_a[49..40]
    i4_data_crit_x_l <= data_crit_x_[49..40]
    i4_data_ncrit_x_l <= data_ncrit_x_[49..40]
    i5_data_a <= src_data_a[59..50]
    i5_data_crit_x_l <= data_crit_x_[59..50]
    i5_data_ncrit_x_l <= data_ncrit_x_[59..50]
    i6_data_a <= src_data_a[69..60]
    i6_data_crit_x_l <= data_crit_x_[69..60]
    i6_data_ncrit_x_l <= data_ncrit_x_[69..60]
    i7_data_a <= src_data_a[79..70]
    i7_data_crit_x_l <= data_crit_x_[79..70]
    i7_data_ncrit_x_l <= data_ncrit_x_[79..70]
    i8_data_a <= src_data_a[89..80]
    i8_data_crit_x_l <= data_crit_x_[89..80]
    i8_data_ncrit_x_l <= data_ncrit_x_[89..80]
    i9_data_a <= src_data_a[99..90]
    i9_data_crit_x_l <= data_crit_x_[99..90]
    i9_data_ncrit_x_l <= data_ncrit_x_[99..90]
    i10_data_a <= src_data_a[109..100]
    i10_data_crit_x_l <= data_crit_x_[109..100]
    i10_data_ncrit_x_l <= data_ncrit_x_[109..100]
    i11_data_a <= src_data_a[119..110]
    i11_data_crit_x_l <= data_crit_x_[119..110]
    i11_data_ncrit_x_l <= data_ncrit_x_[119..110]
    i12_data_a <= src_data_a[129..120]
    i12_data_crit_x_l <= data_crit_x_[129..120]
    i12_data_ncrit_x_l <= data_ncrit_x_[129..120]
    i13_data_a <= src_data_a[139..130]
    i13_data_crit_x_l <= data_crit_x_[139..130]
    i13_data_ncrit_x_l <= data_ncrit_x_[139..130]
    i14_data_a <= src_data_a[149..140]
    i14_data_crit_x_l <= data_crit_x_[149..140]
    i14_data_ncrit_x_l <= data_ncrit_x_[149..140]
    data_out_x_ <= cat(
      i14_data_x_l, i13_data_x_l, i12_data_x_l, i11_data_x_l, i10_data_x_l, i9_data_x_l, i8_data_x_l,
      i7_data_x_l, i6_data_x_l, i5_data_x_l, i4_data_x_l, i3_data_x_l, i2_data_x_l, i1_data_x_l,
      i0_data_x_l
    )
  end
end
