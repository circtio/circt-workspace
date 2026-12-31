# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: pcx_dpa.v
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

# design/sys/iop/ccx/rtl/pcx_dpa.v:2445 (fixed configuration)
class PcxDpa < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_dpa"
  end

  output :pcx_io_data_x_, width: 130
  output :pcx_scache0_data_x_, width: 130
  output :pcx_scache1_data_x_, width: 130
  output :pcx_scache2_data_x_, width: 130
  output :pcx_scache3_data_x_, width: 130
  output :pcx_scache4_data_x_, width: 130
  output :pcx_scache5_data_x_, width: 130
  output :pcx_scache6_data_x_, width: 130
  output :pcx_scache7_data_x_, width: 130
  input :arb0_grant_l_a, width: 8
  input :arb0_q0_holdbar_l_a, width: 8
  input :arb0_qsel0_l_a, width: 8
  input :arb0_qsel1_l_a, width: 8
  input :arb0_shift_l_a, width: 8
  input :arb1_grant_l_a, width: 8
  input :arb1_q0_holdbar_l_a, width: 8
  input :arb1_qsel0_l_a, width: 8
  input :arb1_qsel1_l_a, width: 8
  input :arb1_shift_l_a, width: 8
  input :arb2_grant_l_a, width: 8
  input :arb2_q0_holdbar_l_a, width: 8
  input :arb2_qsel0_l_a, width: 8
  input :arb2_qsel1_l_a, width: 8
  input :arb2_shift_l_a, width: 8
  input :arb3_grant_l_a, width: 8
  input :arb3_q0_holdbar_l_a, width: 8
  input :arb3_qsel0_l_a, width: 8
  input :arb3_qsel1_l_a, width: 8
  input :arb3_shift_l_a, width: 8
  input :arb4_grant_l_a, width: 8
  input :arb4_q0_holdbar_l_a, width: 8
  input :arb4_qsel0_l_a, width: 8
  input :arb4_qsel1_l_a, width: 8
  input :arb4_shift_l_a, width: 8
  input :arb5_grant_l_a, width: 8
  input :arb5_q0_holdbar_l_a, width: 8
  input :arb5_qsel0_l_a, width: 8
  input :arb5_qsel1_l_a, width: 8
  input :arb5_shift_l_a, width: 8
  input :arb6_grant_l_a, width: 8
  input :arb6_q0_holdbar_l_a, width: 8
  input :arb6_qsel0_l_a, width: 8
  input :arb6_qsel1_l_a, width: 8
  input :arb6_shift_l_a, width: 8
  input :arb7_grant_l_a, width: 8
  input :arb7_q0_holdbar_l_a, width: 8
  input :arb7_qsel0_l_a, width: 8
  input :arb7_qsel1_l_a, width: 8
  input :arb7_shift_l_a, width: 8
  input :arb8_grant_l_a, width: 8
  input :arb8_q0_holdbar_l_a, width: 8
  input :arb8_qsel0_l_a, width: 8
  input :arb8_qsel1_l_a, width: 8
  input :arb8_shift_l_a, width: 8
  input :arb0_grant_r_a, width: 8
  input :arb0_q0_holdbar_r_a, width: 8
  input :arb0_qsel0_r_a, width: 8
  input :arb0_qsel1_r_a, width: 8
  input :arb0_shift_r_a, width: 8
  input :arb1_grant_r_a, width: 8
  input :arb1_q0_holdbar_r_a, width: 8
  input :arb1_qsel0_r_a, width: 8
  input :arb1_qsel1_r_a, width: 8
  input :arb1_shift_r_a, width: 8
  input :arb2_grant_r_a, width: 8
  input :arb2_q0_holdbar_r_a, width: 8
  input :arb2_qsel0_r_a, width: 8
  input :arb2_qsel1_r_a, width: 8
  input :arb2_shift_r_a, width: 8
  input :arb3_grant_r_a, width: 8
  input :arb3_q0_holdbar_r_a, width: 8
  input :arb3_qsel0_r_a, width: 8
  input :arb3_qsel1_r_a, width: 8
  input :arb3_shift_r_a, width: 8
  input :arb4_grant_r_a, width: 8
  input :arb4_q0_holdbar_r_a, width: 8
  input :arb4_qsel0_r_a, width: 8
  input :arb4_qsel1_r_a, width: 8
  input :arb4_shift_r_a, width: 8
  input :arb5_grant_r_a, width: 8
  input :arb5_q0_holdbar_r_a, width: 8
  input :arb5_qsel0_r_a, width: 8
  input :arb5_qsel1_r_a, width: 8
  input :arb5_shift_r_a, width: 8
  input :arb6_grant_r_a, width: 8
  input :arb6_q0_holdbar_r_a, width: 8
  input :arb6_qsel0_r_a, width: 8
  input :arb6_qsel1_r_a, width: 8
  input :arb6_shift_r_a, width: 8
  input :arb7_grant_r_a, width: 8
  input :arb7_q0_holdbar_r_a, width: 8
  input :arb7_qsel0_r_a, width: 8
  input :arb7_qsel1_r_a, width: 8
  input :arb7_shift_r_a, width: 8
  input :arb8_grant_r_a, width: 8
  input :arb8_q0_holdbar_r_a, width: 8
  input :arb8_qsel0_r_a, width: 8
  input :arb8_qsel1_r_a, width: 8
  input :arb8_shift_r_a, width: 8
  input :spc0_pcx_data_a, width: 130
  input :spc1_pcx_data_a, width: 130
  input :spc2_pcx_data_a, width: 130
  input :spc3_pcx_data_a, width: 130
  input :spc4_pcx_data_a, width: 130
  input :spc5_pcx_data_a, width: 130
  input :spc6_pcx_data_a, width: 130
  input :spc7_pcx_data_a, width: 130
  input :l2clk
  input :scan_in
  input :tcu_pce_ov_t
  input :tcu_scan_en_t
  input :ccx_aclk_t
  input :ccx_bclk_t
  input :tcu_pce_ov_b
  input :tcu_scan_en_b
  input :ccx_aclk_b
  input :ccx_bclk_b
  output :scan_out

  wire :pcx_dps0_scanin
  wire :pcx_dps0_scanout
  wire :pcx_dps1_scanin
  wire :pcx_dps1_scanout
  wire :pcx_dps2_scanin
  wire :pcx_dps2_scanout
  wire :pcx_dps3_scanin
  wire :pcx_dps3_scanout
  wire :pcx_dps4_scanin
  wire :pcx_dps4_scanout
  wire :pcx_dps5_scanin
  wire :pcx_dps5_scanout
  wire :pcx_dps6_scanin
  wire :pcx_dps6_scanout
  wire :pcx_dps7_scanin
  wire :pcx_dps7_scanout
  wire :pcx_dps8_scanin
  wire :pcx_dps8_scanout
  wire :pcx_dps0_pcx_scache_data_x_, width: 130
  wire :pcx_dps1_pcx_scache_data_x_, width: 130
  wire :pcx_dps2_pcx_scache_data_x_, width: 130
  wire :pcx_dps3_pcx_scache_data_x_, width: 130
  wire :pcx_dps4_pcx_scache_data_x_, width: 130
  wire :pcx_dps5_pcx_scache_data_x_, width: 130
  wire :pcx_dps6_pcx_scache_data_x_, width: 130
  wire :pcx_dps7_pcx_scache_data_x_, width: 130
  wire :pcx_dps8_pcx_scache_data_x_, width: 130

  instance :pcx_dps0, PcxDpsa
  port [:pcx_dps0, :pcx_scache_data_x_] => :pcx_dps0_pcx_scache_data_x_
  port :arb0_grant_l_a => [:pcx_dps0, :arb_grant_l_a]
  port :arb0_q0_holdbar_l_a => [:pcx_dps0, :arb_q0_holdbar_l_a]
  port :arb0_qsel0_l_a => [:pcx_dps0, :arb_qsel0_l_a]
  port :arb0_qsel1_l_a => [:pcx_dps0, :arb_qsel1_l_a]
  port :arb0_shift_l_a => [:pcx_dps0, :arb_shift_l_a]
  port :arb0_grant_r_a => [:pcx_dps0, :arb_grant_r_a]
  port :arb0_q0_holdbar_r_a => [:pcx_dps0, :arb_q0_holdbar_r_a]
  port :arb0_qsel0_r_a => [:pcx_dps0, :arb_qsel0_r_a]
  port :arb0_qsel1_r_a => [:pcx_dps0, :arb_qsel1_r_a]
  port :arb0_shift_r_a => [:pcx_dps0, :arb_shift_r_a]
  port :spc0_pcx_data_a => [:pcx_dps0, :spc0_pcx_data_a]
  port :spc1_pcx_data_a => [:pcx_dps0, :spc1_pcx_data_a]
  port :spc2_pcx_data_a => [:pcx_dps0, :spc2_pcx_data_a]
  port :spc3_pcx_data_a => [:pcx_dps0, :spc3_pcx_data_a]
  port :spc4_pcx_data_a => [:pcx_dps0, :spc4_pcx_data_a]
  port :spc5_pcx_data_a => [:pcx_dps0, :spc5_pcx_data_a]
  port :spc6_pcx_data_a => [:pcx_dps0, :spc6_pcx_data_a]
  port :spc7_pcx_data_a => [:pcx_dps0, :spc7_pcx_data_a]
  port :tcu_scan_en_t => [:pcx_dps0, :tcu_scan_en]
  port :l2clk => [:pcx_dps0, :l2clk]
  port :tcu_pce_ov_t => [:pcx_dps0, :tcu_pce_ov]
  port :ccx_aclk_t => [:pcx_dps0, :ccx_aclk]
  port :ccx_bclk_t => [:pcx_dps0, :ccx_bclk]
  port :pcx_dps0_scanin => [:pcx_dps0, :scan_in]
  port [:pcx_dps0, :scan_out] => :pcx_dps0_scanout

  instance :pcx_dps1, PcxDpsc
  port [:pcx_dps1, :pcx_scache_data_x_] => :pcx_dps1_pcx_scache_data_x_
  port :arb1_grant_l_a => [:pcx_dps1, :arb_grant_l_a]
  port :arb1_q0_holdbar_l_a => [:pcx_dps1, :arb_q0_holdbar_l_a]
  port :arb1_qsel0_l_a => [:pcx_dps1, :arb_qsel0_l_a]
  port :arb1_qsel1_l_a => [:pcx_dps1, :arb_qsel1_l_a]
  port :arb1_shift_l_a => [:pcx_dps1, :arb_shift_l_a]
  port :arb1_grant_r_a => [:pcx_dps1, :arb_grant_r_a]
  port :arb1_q0_holdbar_r_a => [:pcx_dps1, :arb_q0_holdbar_r_a]
  port :arb1_qsel0_r_a => [:pcx_dps1, :arb_qsel0_r_a]
  port :arb1_qsel1_r_a => [:pcx_dps1, :arb_qsel1_r_a]
  port :arb1_shift_r_a => [:pcx_dps1, :arb_shift_r_a]
  port :spc0_pcx_data_a => [:pcx_dps1, :spc0_pcx_data_a]
  port :spc1_pcx_data_a => [:pcx_dps1, :spc1_pcx_data_a]
  port :spc2_pcx_data_a => [:pcx_dps1, :spc2_pcx_data_a]
  port :spc3_pcx_data_a => [:pcx_dps1, :spc3_pcx_data_a]
  port :spc4_pcx_data_a => [:pcx_dps1, :spc4_pcx_data_a]
  port :spc5_pcx_data_a => [:pcx_dps1, :spc5_pcx_data_a]
  port :spc6_pcx_data_a => [:pcx_dps1, :spc6_pcx_data_a]
  port :spc7_pcx_data_a => [:pcx_dps1, :spc7_pcx_data_a]
  port :tcu_scan_en_t => [:pcx_dps1, :tcu_scan_en]
  port :l2clk => [:pcx_dps1, :l2clk]
  port :tcu_pce_ov_t => [:pcx_dps1, :tcu_pce_ov]
  port :ccx_aclk_t => [:pcx_dps1, :ccx_aclk]
  port :ccx_bclk_t => [:pcx_dps1, :ccx_bclk]
  port :pcx_dps1_scanin => [:pcx_dps1, :scan_in]
  port [:pcx_dps1, :scan_out] => :pcx_dps1_scanout

  instance :pcx_dps2, PcxDpsb
  port [:pcx_dps2, :pcx_scache_data_x_] => :pcx_dps2_pcx_scache_data_x_
  port :arb2_grant_l_a => [:pcx_dps2, :arb_grant_l_a]
  port :arb2_q0_holdbar_l_a => [:pcx_dps2, :arb_q0_holdbar_l_a]
  port :arb2_qsel0_l_a => [:pcx_dps2, :arb_qsel0_l_a]
  port :arb2_qsel1_l_a => [:pcx_dps2, :arb_qsel1_l_a]
  port :arb2_shift_l_a => [:pcx_dps2, :arb_shift_l_a]
  port :arb2_grant_r_a => [:pcx_dps2, :arb_grant_r_a]
  port :arb2_q0_holdbar_r_a => [:pcx_dps2, :arb_q0_holdbar_r_a]
  port :arb2_qsel0_r_a => [:pcx_dps2, :arb_qsel0_r_a]
  port :arb2_qsel1_r_a => [:pcx_dps2, :arb_qsel1_r_a]
  port :arb2_shift_r_a => [:pcx_dps2, :arb_shift_r_a]
  port :spc0_pcx_data_a => [:pcx_dps2, :spc0_pcx_data_a]
  port :spc1_pcx_data_a => [:pcx_dps2, :spc1_pcx_data_a]
  port :spc2_pcx_data_a => [:pcx_dps2, :spc2_pcx_data_a]
  port :spc3_pcx_data_a => [:pcx_dps2, :spc3_pcx_data_a]
  port :spc4_pcx_data_a => [:pcx_dps2, :spc4_pcx_data_a]
  port :spc5_pcx_data_a => [:pcx_dps2, :spc5_pcx_data_a]
  port :spc6_pcx_data_a => [:pcx_dps2, :spc6_pcx_data_a]
  port :spc7_pcx_data_a => [:pcx_dps2, :spc7_pcx_data_a]
  port :tcu_scan_en_b => [:pcx_dps2, :tcu_scan_en]
  port :l2clk => [:pcx_dps2, :l2clk]
  port :tcu_pce_ov_b => [:pcx_dps2, :tcu_pce_ov]
  port :ccx_aclk_b => [:pcx_dps2, :ccx_aclk]
  port :ccx_bclk_b => [:pcx_dps2, :ccx_bclk]
  port :pcx_dps2_scanin => [:pcx_dps2, :scan_in]
  port [:pcx_dps2, :scan_out] => :pcx_dps2_scanout

  instance :pcx_dps3, PcxDpsd
  port [:pcx_dps3, :pcx_scache_data_x_] => :pcx_dps3_pcx_scache_data_x_
  port :arb3_grant_l_a => [:pcx_dps3, :arb_grant_l_a]
  port :arb3_q0_holdbar_l_a => [:pcx_dps3, :arb_q0_holdbar_l_a]
  port :arb3_qsel0_l_a => [:pcx_dps3, :arb_qsel0_l_a]
  port :arb3_qsel1_l_a => [:pcx_dps3, :arb_qsel1_l_a]
  port :arb3_shift_l_a => [:pcx_dps3, :arb_shift_l_a]
  port :arb3_grant_r_a => [:pcx_dps3, :arb_grant_r_a]
  port :arb3_q0_holdbar_r_a => [:pcx_dps3, :arb_q0_holdbar_r_a]
  port :arb3_qsel0_r_a => [:pcx_dps3, :arb_qsel0_r_a]
  port :arb3_qsel1_r_a => [:pcx_dps3, :arb_qsel1_r_a]
  port :arb3_shift_r_a => [:pcx_dps3, :arb_shift_r_a]
  port :spc0_pcx_data_a => [:pcx_dps3, :spc0_pcx_data_a]
  port :spc1_pcx_data_a => [:pcx_dps3, :spc1_pcx_data_a]
  port :spc2_pcx_data_a => [:pcx_dps3, :spc2_pcx_data_a]
  port :spc3_pcx_data_a => [:pcx_dps3, :spc3_pcx_data_a]
  port :spc4_pcx_data_a => [:pcx_dps3, :spc4_pcx_data_a]
  port :spc5_pcx_data_a => [:pcx_dps3, :spc5_pcx_data_a]
  port :spc6_pcx_data_a => [:pcx_dps3, :spc6_pcx_data_a]
  port :spc7_pcx_data_a => [:pcx_dps3, :spc7_pcx_data_a]
  port :tcu_scan_en_b => [:pcx_dps3, :tcu_scan_en]
  port :l2clk => [:pcx_dps3, :l2clk]
  port :tcu_pce_ov_b => [:pcx_dps3, :tcu_pce_ov]
  port :ccx_aclk_b => [:pcx_dps3, :ccx_aclk]
  port :ccx_bclk_b => [:pcx_dps3, :ccx_bclk]
  port :pcx_dps3_scanin => [:pcx_dps3, :scan_in]
  port [:pcx_dps3, :scan_out] => :pcx_dps3_scanout

  instance :pcx_dps4, PcxDpsg
  port [:pcx_dps4, :pcx_scache_data_x_] => :pcx_dps4_pcx_scache_data_x_
  port :arb4_grant_l_a => [:pcx_dps4, :arb_grant_l_a]
  port :arb4_q0_holdbar_l_a => [:pcx_dps4, :arb_q0_holdbar_l_a]
  port :arb4_qsel0_l_a => [:pcx_dps4, :arb_qsel0_l_a]
  port :arb4_qsel1_l_a => [:pcx_dps4, :arb_qsel1_l_a]
  port :arb4_shift_l_a => [:pcx_dps4, :arb_shift_l_a]
  port :arb4_grant_r_a => [:pcx_dps4, :arb_grant_r_a]
  port :arb4_q0_holdbar_r_a => [:pcx_dps4, :arb_q0_holdbar_r_a]
  port :arb4_qsel0_r_a => [:pcx_dps4, :arb_qsel0_r_a]
  port :arb4_qsel1_r_a => [:pcx_dps4, :arb_qsel1_r_a]
  port :arb4_shift_r_a => [:pcx_dps4, :arb_shift_r_a]
  port :spc0_pcx_data_a => [:pcx_dps4, :spc0_pcx_data_a]
  port :spc1_pcx_data_a => [:pcx_dps4, :spc1_pcx_data_a]
  port :spc2_pcx_data_a => [:pcx_dps4, :spc2_pcx_data_a]
  port :spc3_pcx_data_a => [:pcx_dps4, :spc3_pcx_data_a]
  port :spc4_pcx_data_a => [:pcx_dps4, :spc4_pcx_data_a]
  port :spc5_pcx_data_a => [:pcx_dps4, :spc5_pcx_data_a]
  port :spc6_pcx_data_a => [:pcx_dps4, :spc6_pcx_data_a]
  port :spc7_pcx_data_a => [:pcx_dps4, :spc7_pcx_data_a]
  port :tcu_scan_en_t => [:pcx_dps4, :tcu_scan_en]
  port :l2clk => [:pcx_dps4, :l2clk]
  port :tcu_pce_ov_t => [:pcx_dps4, :tcu_pce_ov]
  port :ccx_aclk_t => [:pcx_dps4, :ccx_aclk]
  port :ccx_bclk_t => [:pcx_dps4, :ccx_bclk]
  port :pcx_dps4_scanin => [:pcx_dps4, :scan_in]
  port [:pcx_dps4, :scan_out] => :pcx_dps4_scanout

  instance :pcx_dps5, PcxDpse
  port [:pcx_dps5, :pcx_scache_data_x_] => :pcx_dps5_pcx_scache_data_x_
  port :arb5_grant_l_a => [:pcx_dps5, :arb_grant_l_a]
  port :arb5_q0_holdbar_l_a => [:pcx_dps5, :arb_q0_holdbar_l_a]
  port :arb5_qsel0_l_a => [:pcx_dps5, :arb_qsel0_l_a]
  port :arb5_qsel1_l_a => [:pcx_dps5, :arb_qsel1_l_a]
  port :arb5_shift_l_a => [:pcx_dps5, :arb_shift_l_a]
  port :arb5_grant_r_a => [:pcx_dps5, :arb_grant_r_a]
  port :arb5_q0_holdbar_r_a => [:pcx_dps5, :arb_q0_holdbar_r_a]
  port :arb5_qsel0_r_a => [:pcx_dps5, :arb_qsel0_r_a]
  port :arb5_qsel1_r_a => [:pcx_dps5, :arb_qsel1_r_a]
  port :arb5_shift_r_a => [:pcx_dps5, :arb_shift_r_a]
  port :spc0_pcx_data_a => [:pcx_dps5, :spc0_pcx_data_a]
  port :spc1_pcx_data_a => [:pcx_dps5, :spc1_pcx_data_a]
  port :spc2_pcx_data_a => [:pcx_dps5, :spc2_pcx_data_a]
  port :spc3_pcx_data_a => [:pcx_dps5, :spc3_pcx_data_a]
  port :spc4_pcx_data_a => [:pcx_dps5, :spc4_pcx_data_a]
  port :spc5_pcx_data_a => [:pcx_dps5, :spc5_pcx_data_a]
  port :spc6_pcx_data_a => [:pcx_dps5, :spc6_pcx_data_a]
  port :spc7_pcx_data_a => [:pcx_dps5, :spc7_pcx_data_a]
  port :tcu_scan_en_t => [:pcx_dps5, :tcu_scan_en]
  port :l2clk => [:pcx_dps5, :l2clk]
  port :tcu_pce_ov_t => [:pcx_dps5, :tcu_pce_ov]
  port :ccx_aclk_t => [:pcx_dps5, :ccx_aclk]
  port :ccx_bclk_t => [:pcx_dps5, :ccx_bclk]
  port :pcx_dps5_scanin => [:pcx_dps5, :scan_in]
  port [:pcx_dps5, :scan_out] => :pcx_dps5_scanout

  instance :pcx_dps6, PcxDpsh
  port [:pcx_dps6, :pcx_scache_data_x_] => :pcx_dps6_pcx_scache_data_x_
  port :arb6_grant_l_a => [:pcx_dps6, :arb_grant_l_a]
  port :arb6_q0_holdbar_l_a => [:pcx_dps6, :arb_q0_holdbar_l_a]
  port :arb6_qsel0_l_a => [:pcx_dps6, :arb_qsel0_l_a]
  port :arb6_qsel1_l_a => [:pcx_dps6, :arb_qsel1_l_a]
  port :arb6_shift_l_a => [:pcx_dps6, :arb_shift_l_a]
  port :arb6_grant_r_a => [:pcx_dps6, :arb_grant_r_a]
  port :arb6_q0_holdbar_r_a => [:pcx_dps6, :arb_q0_holdbar_r_a]
  port :arb6_qsel0_r_a => [:pcx_dps6, :arb_qsel0_r_a]
  port :arb6_qsel1_r_a => [:pcx_dps6, :arb_qsel1_r_a]
  port :arb6_shift_r_a => [:pcx_dps6, :arb_shift_r_a]
  port :spc0_pcx_data_a => [:pcx_dps6, :spc0_pcx_data_a]
  port :spc1_pcx_data_a => [:pcx_dps6, :spc1_pcx_data_a]
  port :spc2_pcx_data_a => [:pcx_dps6, :spc2_pcx_data_a]
  port :spc3_pcx_data_a => [:pcx_dps6, :spc3_pcx_data_a]
  port :spc4_pcx_data_a => [:pcx_dps6, :spc4_pcx_data_a]
  port :spc5_pcx_data_a => [:pcx_dps6, :spc5_pcx_data_a]
  port :spc6_pcx_data_a => [:pcx_dps6, :spc6_pcx_data_a]
  port :spc7_pcx_data_a => [:pcx_dps6, :spc7_pcx_data_a]
  port :tcu_scan_en_b => [:pcx_dps6, :tcu_scan_en]
  port :l2clk => [:pcx_dps6, :l2clk]
  port :tcu_pce_ov_b => [:pcx_dps6, :tcu_pce_ov]
  port :ccx_aclk_b => [:pcx_dps6, :ccx_aclk]
  port :ccx_bclk_b => [:pcx_dps6, :ccx_bclk]
  port :pcx_dps6_scanin => [:pcx_dps6, :scan_in]
  port [:pcx_dps6, :scan_out] => :pcx_dps6_scanout

  instance :pcx_dps7, PcxDpsf
  port [:pcx_dps7, :pcx_scache_data_x_] => :pcx_dps7_pcx_scache_data_x_
  port :arb7_grant_l_a => [:pcx_dps7, :arb_grant_l_a]
  port :arb7_q0_holdbar_l_a => [:pcx_dps7, :arb_q0_holdbar_l_a]
  port :arb7_qsel0_l_a => [:pcx_dps7, :arb_qsel0_l_a]
  port :arb7_qsel1_l_a => [:pcx_dps7, :arb_qsel1_l_a]
  port :arb7_shift_l_a => [:pcx_dps7, :arb_shift_l_a]
  port :arb7_grant_r_a => [:pcx_dps7, :arb_grant_r_a]
  port :arb7_q0_holdbar_r_a => [:pcx_dps7, :arb_q0_holdbar_r_a]
  port :arb7_qsel0_r_a => [:pcx_dps7, :arb_qsel0_r_a]
  port :arb7_qsel1_r_a => [:pcx_dps7, :arb_qsel1_r_a]
  port :arb7_shift_r_a => [:pcx_dps7, :arb_shift_r_a]
  port :spc0_pcx_data_a => [:pcx_dps7, :spc0_pcx_data_a]
  port :spc1_pcx_data_a => [:pcx_dps7, :spc1_pcx_data_a]
  port :spc2_pcx_data_a => [:pcx_dps7, :spc2_pcx_data_a]
  port :spc3_pcx_data_a => [:pcx_dps7, :spc3_pcx_data_a]
  port :spc4_pcx_data_a => [:pcx_dps7, :spc4_pcx_data_a]
  port :spc5_pcx_data_a => [:pcx_dps7, :spc5_pcx_data_a]
  port :spc6_pcx_data_a => [:pcx_dps7, :spc6_pcx_data_a]
  port :spc7_pcx_data_a => [:pcx_dps7, :spc7_pcx_data_a]
  port :tcu_scan_en_b => [:pcx_dps7, :tcu_scan_en]
  port :l2clk => [:pcx_dps7, :l2clk]
  port :tcu_pce_ov_b => [:pcx_dps7, :tcu_pce_ov]
  port :ccx_aclk_b => [:pcx_dps7, :ccx_aclk]
  port :ccx_bclk_b => [:pcx_dps7, :ccx_bclk]
  port :pcx_dps7_scanin => [:pcx_dps7, :scan_in]
  port [:pcx_dps7, :scan_out] => :pcx_dps7_scanout

  instance :pcx_dps8, PcxDpsa
  port [:pcx_dps8, :pcx_scache_data_x_] => :pcx_dps8_pcx_scache_data_x_
  port :arb8_grant_l_a => [:pcx_dps8, :arb_grant_l_a]
  port :arb8_q0_holdbar_l_a => [:pcx_dps8, :arb_q0_holdbar_l_a]
  port :arb8_qsel0_l_a => [:pcx_dps8, :arb_qsel0_l_a]
  port :arb8_qsel1_l_a => [:pcx_dps8, :arb_qsel1_l_a]
  port :arb8_shift_l_a => [:pcx_dps8, :arb_shift_l_a]
  port :arb8_grant_r_a => [:pcx_dps8, :arb_grant_r_a]
  port :arb8_q0_holdbar_r_a => [:pcx_dps8, :arb_q0_holdbar_r_a]
  port :arb8_qsel0_r_a => [:pcx_dps8, :arb_qsel0_r_a]
  port :arb8_qsel1_r_a => [:pcx_dps8, :arb_qsel1_r_a]
  port :arb8_shift_r_a => [:pcx_dps8, :arb_shift_r_a]
  port :spc0_pcx_data_a => [:pcx_dps8, :spc0_pcx_data_a]
  port :spc1_pcx_data_a => [:pcx_dps8, :spc1_pcx_data_a]
  port :spc2_pcx_data_a => [:pcx_dps8, :spc2_pcx_data_a]
  port :spc3_pcx_data_a => [:pcx_dps8, :spc3_pcx_data_a]
  port :spc4_pcx_data_a => [:pcx_dps8, :spc4_pcx_data_a]
  port :spc5_pcx_data_a => [:pcx_dps8, :spc5_pcx_data_a]
  port :spc6_pcx_data_a => [:pcx_dps8, :spc6_pcx_data_a]
  port :spc7_pcx_data_a => [:pcx_dps8, :spc7_pcx_data_a]
  port :tcu_scan_en_t => [:pcx_dps8, :tcu_scan_en]
  port :l2clk => [:pcx_dps8, :l2clk]
  port :tcu_pce_ov_t => [:pcx_dps8, :tcu_pce_ov]
  port :ccx_aclk_t => [:pcx_dps8, :ccx_aclk]
  port :ccx_bclk_t => [:pcx_dps8, :ccx_bclk]
  port :pcx_dps8_scanin => [:pcx_dps8, :scan_in]
  port [:pcx_dps8, :scan_out] => :pcx_dps8_scanout

  behavior do
    pcx_dps0_scanin <= scan_in
    pcx_dps4_scanin <= pcx_dps0_scanout
    pcx_dps8_scanin <= pcx_dps4_scanout
    pcx_dps1_scanin <= pcx_dps8_scanout
    pcx_dps5_scanin <= pcx_dps1_scanout
    pcx_dps3_scanin <= pcx_dps5_scanout
    pcx_dps7_scanin <= pcx_dps3_scanout
    pcx_dps2_scanin <= pcx_dps7_scanout
    pcx_dps6_scanin <= pcx_dps2_scanout
    scan_out <= pcx_dps6_scanout
    pcx_scache0_data_x_ <= pcx_dps0_pcx_scache_data_x_
    pcx_scache1_data_x_ <= pcx_dps1_pcx_scache_data_x_
    pcx_scache2_data_x_ <= pcx_dps2_pcx_scache_data_x_
    pcx_scache3_data_x_ <= pcx_dps3_pcx_scache_data_x_
    pcx_scache4_data_x_ <= pcx_dps4_pcx_scache_data_x_
    pcx_scache5_data_x_ <= pcx_dps5_pcx_scache_data_x_
    pcx_scache6_data_x_ <= pcx_dps6_pcx_scache_data_x_
    pcx_scache7_data_x_ <= pcx_dps7_pcx_scache_data_x_
    pcx_io_data_x_ <= pcx_dps8_pcx_scache_data_x_
  end
end
