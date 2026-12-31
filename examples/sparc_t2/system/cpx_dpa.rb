# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cpx_dpa.v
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

# design/sys/iop/ccx/rtl/cpx_dpa.v:1770 (fixed configuration)
class CpxDpa < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_dpa"
  end

  output :cpx_spc0_data_x_, width: 150
  output :cpx_spc1_data_x_, width: 150
  output :cpx_spc2_data_x_, width: 150
  output :cpx_spc3_data_x_, width: 150
  output :cpx_spc4_data_x_, width: 150
  output :cpx_spc5_data_x_, width: 150
  output :cpx_spc6_data_x_, width: 150
  output :cpx_spc7_data_x_, width: 150
  input :arb0_grant_l_a, width: 9
  input :arb0_q0_holdbar_l_a, width: 9
  input :arb0_qsel0_l_a, width: 9
  input :arb0_qsel1_l_a, width: 9
  input :arb0_shift_l_a, width: 9
  input :arb1_grant_l_a, width: 9
  input :arb1_q0_holdbar_l_a, width: 9
  input :arb1_qsel0_l_a, width: 9
  input :arb1_qsel1_l_a, width: 9
  input :arb1_shift_l_a, width: 9
  input :arb2_grant_l_a, width: 9
  input :arb2_q0_holdbar_l_a, width: 9
  input :arb2_qsel0_l_a, width: 9
  input :arb2_qsel1_l_a, width: 9
  input :arb2_shift_l_a, width: 9
  input :arb3_grant_l_a, width: 9
  input :arb3_q0_holdbar_l_a, width: 9
  input :arb3_qsel0_l_a, width: 9
  input :arb3_qsel1_l_a, width: 9
  input :arb3_shift_l_a, width: 9
  input :arb4_grant_l_a, width: 9
  input :arb4_q0_holdbar_l_a, width: 9
  input :arb4_qsel0_l_a, width: 9
  input :arb4_qsel1_l_a, width: 9
  input :arb4_shift_l_a, width: 9
  input :arb5_grant_l_a, width: 9
  input :arb5_q0_holdbar_l_a, width: 9
  input :arb5_qsel0_l_a, width: 9
  input :arb5_qsel1_l_a, width: 9
  input :arb5_shift_l_a, width: 9
  input :arb6_grant_l_a, width: 9
  input :arb6_q0_holdbar_l_a, width: 9
  input :arb6_qsel0_l_a, width: 9
  input :arb6_qsel1_l_a, width: 9
  input :arb6_shift_l_a, width: 9
  input :arb7_grant_l_a, width: 9
  input :arb7_q0_holdbar_l_a, width: 9
  input :arb7_qsel0_l_a, width: 9
  input :arb7_qsel1_l_a, width: 9
  input :arb7_shift_l_a, width: 9
  input :arb0_grant_r_a, width: 9
  input :arb0_q0_holdbar_r_a, width: 9
  input :arb0_qsel0_r_a, width: 9
  input :arb0_qsel1_r_a, width: 9
  input :arb0_shift_r_a, width: 9
  input :arb1_grant_r_a, width: 9
  input :arb1_q0_holdbar_r_a, width: 9
  input :arb1_qsel0_r_a, width: 9
  input :arb1_qsel1_r_a, width: 9
  input :arb1_shift_r_a, width: 9
  input :arb2_grant_r_a, width: 9
  input :arb2_q0_holdbar_r_a, width: 9
  input :arb2_qsel0_r_a, width: 9
  input :arb2_qsel1_r_a, width: 9
  input :arb2_shift_r_a, width: 9
  input :arb3_grant_r_a, width: 9
  input :arb3_q0_holdbar_r_a, width: 9
  input :arb3_qsel0_r_a, width: 9
  input :arb3_qsel1_r_a, width: 9
  input :arb3_shift_r_a, width: 9
  input :arb4_grant_r_a, width: 9
  input :arb4_q0_holdbar_r_a, width: 9
  input :arb4_qsel0_r_a, width: 9
  input :arb4_qsel1_r_a, width: 9
  input :arb4_shift_r_a, width: 9
  input :arb5_grant_r_a, width: 9
  input :arb5_q0_holdbar_r_a, width: 9
  input :arb5_qsel0_r_a, width: 9
  input :arb5_qsel1_r_a, width: 9
  input :arb5_shift_r_a, width: 9
  input :arb6_grant_r_a, width: 9
  input :arb6_q0_holdbar_r_a, width: 9
  input :arb6_qsel0_r_a, width: 9
  input :arb6_qsel1_r_a, width: 9
  input :arb6_shift_r_a, width: 9
  input :arb7_grant_r_a, width: 9
  input :arb7_q0_holdbar_r_a, width: 9
  input :arb7_qsel0_r_a, width: 9
  input :arb7_qsel1_r_a, width: 9
  input :arb7_shift_r_a, width: 9
  input :io_cpx_data_a, width: 150
  input :scache0_cpx_data_a, width: 150
  input :scache1_cpx_data_a, width: 150
  input :scache2_cpx_data_a, width: 150
  input :scache3_cpx_data_a, width: 150
  input :scache4_cpx_data_a, width: 150
  input :scache5_cpx_data_a, width: 150
  input :scache6_cpx_data_a, width: 150
  input :scache7_cpx_data_a, width: 150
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

  wire :cpx_dps0_scanin
  wire :cpx_dps0_scanout
  wire :cpx_dps1_scanin
  wire :cpx_dps1_scanout
  wire :cpx_dps2_scanin
  wire :cpx_dps2_scanout
  wire :cpx_dps3_scanin
  wire :cpx_dps3_scanout
  wire :cpx_dps4_scanin
  wire :cpx_dps4_scanout
  wire :cpx_dps5_scanin
  wire :cpx_dps5_scanout
  wire :cpx_dps6_scanin
  wire :cpx_dps6_scanout
  wire :cpx_dps7_scanin
  wire :cpx_dps7_scanout
  wire :cpx_dps0_cpx_spc_data_x_, width: 150
  wire :cpx_dps1_cpx_spc_data_x_, width: 150
  wire :cpx_dps2_cpx_spc_data_x_, width: 150
  wire :cpx_dps3_cpx_spc_data_x_, width: 150
  wire :cpx_dps4_cpx_spc_data_x_, width: 150
  wire :cpx_dps5_cpx_spc_data_x_, width: 150
  wire :cpx_dps6_cpx_spc_data_x_, width: 150
  wire :cpx_dps7_cpx_spc_data_x_, width: 150

  instance :cpx_dps0, CpxDpsb
  port [:cpx_dps0, :cpx_spc_data_x_] => :cpx_dps0_cpx_spc_data_x_
  port :arb0_grant_l_a => [:cpx_dps0, :arb_grant_l_a]
  port :arb0_q0_holdbar_l_a => [:cpx_dps0, :arb_q0_holdbar_l_a]
  port :arb0_qsel0_l_a => [:cpx_dps0, :arb_qsel0_l_a]
  port :arb0_qsel1_l_a => [:cpx_dps0, :arb_qsel1_l_a]
  port :arb0_shift_l_a => [:cpx_dps0, :arb_shift_l_a]
  port :arb0_grant_r_a => [:cpx_dps0, :arb_grant_r_a]
  port :arb0_q0_holdbar_r_a => [:cpx_dps0, :arb_q0_holdbar_r_a]
  port :arb0_qsel0_r_a => [:cpx_dps0, :arb_qsel0_r_a]
  port :arb0_qsel1_r_a => [:cpx_dps0, :arb_qsel1_r_a]
  port :arb0_shift_r_a => [:cpx_dps0, :arb_shift_r_a]
  port :io_cpx_data_a => [:cpx_dps0, :io_cpx_data_a]
  port :scache0_cpx_data_a => [:cpx_dps0, :scache0_cpx_data_a]
  port :scache1_cpx_data_a => [:cpx_dps0, :scache1_cpx_data_a]
  port :scache2_cpx_data_a => [:cpx_dps0, :scache2_cpx_data_a]
  port :scache3_cpx_data_a => [:cpx_dps0, :scache3_cpx_data_a]
  port :scache4_cpx_data_a => [:cpx_dps0, :scache4_cpx_data_a]
  port :scache5_cpx_data_a => [:cpx_dps0, :scache5_cpx_data_a]
  port :scache6_cpx_data_a => [:cpx_dps0, :scache6_cpx_data_a]
  port :scache7_cpx_data_a => [:cpx_dps0, :scache7_cpx_data_a]
  port :tcu_scan_en_t => [:cpx_dps0, :tcu_scan_en]
  port :l2clk => [:cpx_dps0, :l2clk]
  port :cpx_dps0_scanin => [:cpx_dps0, :scan_in]
  port :tcu_pce_ov_t => [:cpx_dps0, :tcu_pce_ov]
  port :ccx_aclk_t => [:cpx_dps0, :ccx_aclk]
  port :ccx_bclk_t => [:cpx_dps0, :ccx_bclk]
  port [:cpx_dps0, :scan_out] => :cpx_dps0_scanout

  instance :cpx_dps1, CpxDpsd
  port [:cpx_dps1, :cpx_spc_data_x_] => :cpx_dps1_cpx_spc_data_x_
  port :arb1_grant_l_a => [:cpx_dps1, :arb_grant_l_a]
  port :arb1_q0_holdbar_l_a => [:cpx_dps1, :arb_q0_holdbar_l_a]
  port :arb1_qsel0_l_a => [:cpx_dps1, :arb_qsel0_l_a]
  port :arb1_qsel1_l_a => [:cpx_dps1, :arb_qsel1_l_a]
  port :arb1_shift_l_a => [:cpx_dps1, :arb_shift_l_a]
  port :arb1_grant_r_a => [:cpx_dps1, :arb_grant_r_a]
  port :arb1_q0_holdbar_r_a => [:cpx_dps1, :arb_q0_holdbar_r_a]
  port :arb1_qsel0_r_a => [:cpx_dps1, :arb_qsel0_r_a]
  port :arb1_qsel1_r_a => [:cpx_dps1, :arb_qsel1_r_a]
  port :arb1_shift_r_a => [:cpx_dps1, :arb_shift_r_a]
  port :io_cpx_data_a => [:cpx_dps1, :io_cpx_data_a]
  port :scache0_cpx_data_a => [:cpx_dps1, :scache0_cpx_data_a]
  port :scache1_cpx_data_a => [:cpx_dps1, :scache1_cpx_data_a]
  port :scache2_cpx_data_a => [:cpx_dps1, :scache2_cpx_data_a]
  port :scache3_cpx_data_a => [:cpx_dps1, :scache3_cpx_data_a]
  port :scache4_cpx_data_a => [:cpx_dps1, :scache4_cpx_data_a]
  port :scache5_cpx_data_a => [:cpx_dps1, :scache5_cpx_data_a]
  port :scache6_cpx_data_a => [:cpx_dps1, :scache6_cpx_data_a]
  port :scache7_cpx_data_a => [:cpx_dps1, :scache7_cpx_data_a]
  port :tcu_scan_en_t => [:cpx_dps1, :tcu_scan_en]
  port :l2clk => [:cpx_dps1, :l2clk]
  port :cpx_dps1_scanin => [:cpx_dps1, :scan_in]
  port :tcu_pce_ov_t => [:cpx_dps1, :tcu_pce_ov]
  port :ccx_aclk_t => [:cpx_dps1, :ccx_aclk]
  port :ccx_bclk_t => [:cpx_dps1, :ccx_bclk]
  port [:cpx_dps1, :scan_out] => :cpx_dps1_scanout

  instance :cpx_dps2, CpxDpsa
  port [:cpx_dps2, :cpx_spc_data_x_] => :cpx_dps2_cpx_spc_data_x_
  port :arb2_grant_l_a => [:cpx_dps2, :arb_grant_l_a]
  port :arb2_q0_holdbar_l_a => [:cpx_dps2, :arb_q0_holdbar_l_a]
  port :arb2_qsel0_l_a => [:cpx_dps2, :arb_qsel0_l_a]
  port :arb2_qsel1_l_a => [:cpx_dps2, :arb_qsel1_l_a]
  port :arb2_shift_l_a => [:cpx_dps2, :arb_shift_l_a]
  port :arb2_grant_r_a => [:cpx_dps2, :arb_grant_r_a]
  port :arb2_q0_holdbar_r_a => [:cpx_dps2, :arb_q0_holdbar_r_a]
  port :arb2_qsel0_r_a => [:cpx_dps2, :arb_qsel0_r_a]
  port :arb2_qsel1_r_a => [:cpx_dps2, :arb_qsel1_r_a]
  port :arb2_shift_r_a => [:cpx_dps2, :arb_shift_r_a]
  port :io_cpx_data_a => [:cpx_dps2, :io_cpx_data_a]
  port :scache0_cpx_data_a => [:cpx_dps2, :scache0_cpx_data_a]
  port :scache1_cpx_data_a => [:cpx_dps2, :scache1_cpx_data_a]
  port :scache2_cpx_data_a => [:cpx_dps2, :scache2_cpx_data_a]
  port :scache3_cpx_data_a => [:cpx_dps2, :scache3_cpx_data_a]
  port :scache4_cpx_data_a => [:cpx_dps2, :scache4_cpx_data_a]
  port :scache5_cpx_data_a => [:cpx_dps2, :scache5_cpx_data_a]
  port :scache6_cpx_data_a => [:cpx_dps2, :scache6_cpx_data_a]
  port :scache7_cpx_data_a => [:cpx_dps2, :scache7_cpx_data_a]
  port :tcu_scan_en_b => [:cpx_dps2, :tcu_scan_en]
  port :l2clk => [:cpx_dps2, :l2clk]
  port :cpx_dps2_scanin => [:cpx_dps2, :scan_in]
  port :tcu_pce_ov_b => [:cpx_dps2, :tcu_pce_ov]
  port :ccx_aclk_b => [:cpx_dps2, :ccx_aclk]
  port :ccx_bclk_b => [:cpx_dps2, :ccx_bclk]
  port [:cpx_dps2, :scan_out] => :cpx_dps2_scanout

  instance :cpx_dps3, CpxDpsc
  port [:cpx_dps3, :cpx_spc_data_x_] => :cpx_dps3_cpx_spc_data_x_
  port :arb3_grant_l_a => [:cpx_dps3, :arb_grant_l_a]
  port :arb3_q0_holdbar_l_a => [:cpx_dps3, :arb_q0_holdbar_l_a]
  port :arb3_qsel0_l_a => [:cpx_dps3, :arb_qsel0_l_a]
  port :arb3_qsel1_l_a => [:cpx_dps3, :arb_qsel1_l_a]
  port :arb3_shift_l_a => [:cpx_dps3, :arb_shift_l_a]
  port :arb3_grant_r_a => [:cpx_dps3, :arb_grant_r_a]
  port :arb3_q0_holdbar_r_a => [:cpx_dps3, :arb_q0_holdbar_r_a]
  port :arb3_qsel0_r_a => [:cpx_dps3, :arb_qsel0_r_a]
  port :arb3_qsel1_r_a => [:cpx_dps3, :arb_qsel1_r_a]
  port :arb3_shift_r_a => [:cpx_dps3, :arb_shift_r_a]
  port :io_cpx_data_a => [:cpx_dps3, :io_cpx_data_a]
  port :scache0_cpx_data_a => [:cpx_dps3, :scache0_cpx_data_a]
  port :scache1_cpx_data_a => [:cpx_dps3, :scache1_cpx_data_a]
  port :scache2_cpx_data_a => [:cpx_dps3, :scache2_cpx_data_a]
  port :scache3_cpx_data_a => [:cpx_dps3, :scache3_cpx_data_a]
  port :scache4_cpx_data_a => [:cpx_dps3, :scache4_cpx_data_a]
  port :scache5_cpx_data_a => [:cpx_dps3, :scache5_cpx_data_a]
  port :scache6_cpx_data_a => [:cpx_dps3, :scache6_cpx_data_a]
  port :scache7_cpx_data_a => [:cpx_dps3, :scache7_cpx_data_a]
  port :tcu_scan_en_b => [:cpx_dps3, :tcu_scan_en]
  port :l2clk => [:cpx_dps3, :l2clk]
  port :cpx_dps3_scanin => [:cpx_dps3, :scan_in]
  port :tcu_pce_ov_b => [:cpx_dps3, :tcu_pce_ov]
  port :ccx_aclk_b => [:cpx_dps3, :ccx_aclk]
  port :ccx_bclk_b => [:cpx_dps3, :ccx_bclk]
  port [:cpx_dps3, :scan_out] => :cpx_dps3_scanout

  instance :cpx_dps4, CpxDpsg
  port [:cpx_dps4, :cpx_spc_data_x_] => :cpx_dps4_cpx_spc_data_x_
  port :arb4_grant_l_a => [:cpx_dps4, :arb_grant_l_a]
  port :arb4_q0_holdbar_l_a => [:cpx_dps4, :arb_q0_holdbar_l_a]
  port :arb4_qsel0_l_a => [:cpx_dps4, :arb_qsel0_l_a]
  port :arb4_qsel1_l_a => [:cpx_dps4, :arb_qsel1_l_a]
  port :arb4_shift_l_a => [:cpx_dps4, :arb_shift_l_a]
  port :arb4_grant_r_a => [:cpx_dps4, :arb_grant_r_a]
  port :arb4_q0_holdbar_r_a => [:cpx_dps4, :arb_q0_holdbar_r_a]
  port :arb4_qsel0_r_a => [:cpx_dps4, :arb_qsel0_r_a]
  port :arb4_qsel1_r_a => [:cpx_dps4, :arb_qsel1_r_a]
  port :arb4_shift_r_a => [:cpx_dps4, :arb_shift_r_a]
  port :io_cpx_data_a => [:cpx_dps4, :io_cpx_data_a]
  port :scache0_cpx_data_a => [:cpx_dps4, :scache0_cpx_data_a]
  port :scache1_cpx_data_a => [:cpx_dps4, :scache1_cpx_data_a]
  port :scache2_cpx_data_a => [:cpx_dps4, :scache2_cpx_data_a]
  port :scache3_cpx_data_a => [:cpx_dps4, :scache3_cpx_data_a]
  port :scache4_cpx_data_a => [:cpx_dps4, :scache4_cpx_data_a]
  port :scache5_cpx_data_a => [:cpx_dps4, :scache5_cpx_data_a]
  port :scache6_cpx_data_a => [:cpx_dps4, :scache6_cpx_data_a]
  port :scache7_cpx_data_a => [:cpx_dps4, :scache7_cpx_data_a]
  port :tcu_scan_en_t => [:cpx_dps4, :tcu_scan_en]
  port :l2clk => [:cpx_dps4, :l2clk]
  port :cpx_dps4_scanin => [:cpx_dps4, :scan_in]
  port :tcu_pce_ov_t => [:cpx_dps4, :tcu_pce_ov]
  port :ccx_aclk_t => [:cpx_dps4, :ccx_aclk]
  port :ccx_bclk_t => [:cpx_dps4, :ccx_bclk]
  port [:cpx_dps4, :scan_out] => :cpx_dps4_scanout

  instance :cpx_dps5, CpxDpsf
  port [:cpx_dps5, :cpx_spc_data_x_] => :cpx_dps5_cpx_spc_data_x_
  port :arb5_grant_l_a => [:cpx_dps5, :arb_grant_l_a]
  port :arb5_q0_holdbar_l_a => [:cpx_dps5, :arb_q0_holdbar_l_a]
  port :arb5_qsel0_l_a => [:cpx_dps5, :arb_qsel0_l_a]
  port :arb5_qsel1_l_a => [:cpx_dps5, :arb_qsel1_l_a]
  port :arb5_shift_l_a => [:cpx_dps5, :arb_shift_l_a]
  port :arb5_grant_r_a => [:cpx_dps5, :arb_grant_r_a]
  port :arb5_q0_holdbar_r_a => [:cpx_dps5, :arb_q0_holdbar_r_a]
  port :arb5_qsel0_r_a => [:cpx_dps5, :arb_qsel0_r_a]
  port :arb5_qsel1_r_a => [:cpx_dps5, :arb_qsel1_r_a]
  port :arb5_shift_r_a => [:cpx_dps5, :arb_shift_r_a]
  port :io_cpx_data_a => [:cpx_dps5, :io_cpx_data_a]
  port :scache0_cpx_data_a => [:cpx_dps5, :scache0_cpx_data_a]
  port :scache1_cpx_data_a => [:cpx_dps5, :scache1_cpx_data_a]
  port :scache2_cpx_data_a => [:cpx_dps5, :scache2_cpx_data_a]
  port :scache3_cpx_data_a => [:cpx_dps5, :scache3_cpx_data_a]
  port :scache4_cpx_data_a => [:cpx_dps5, :scache4_cpx_data_a]
  port :scache5_cpx_data_a => [:cpx_dps5, :scache5_cpx_data_a]
  port :scache6_cpx_data_a => [:cpx_dps5, :scache6_cpx_data_a]
  port :scache7_cpx_data_a => [:cpx_dps5, :scache7_cpx_data_a]
  port :tcu_scan_en_t => [:cpx_dps5, :tcu_scan_en]
  port :l2clk => [:cpx_dps5, :l2clk]
  port :cpx_dps5_scanin => [:cpx_dps5, :scan_in]
  port :tcu_pce_ov_t => [:cpx_dps5, :tcu_pce_ov]
  port :ccx_aclk_t => [:cpx_dps5, :ccx_aclk]
  port :ccx_bclk_t => [:cpx_dps5, :ccx_bclk]
  port [:cpx_dps5, :scan_out] => :cpx_dps5_scanout

  instance :cpx_dps6, CpxDpsg
  port [:cpx_dps6, :cpx_spc_data_x_] => :cpx_dps6_cpx_spc_data_x_
  port :arb6_grant_l_a => [:cpx_dps6, :arb_grant_l_a]
  port :arb6_q0_holdbar_l_a => [:cpx_dps6, :arb_q0_holdbar_l_a]
  port :arb6_qsel0_l_a => [:cpx_dps6, :arb_qsel0_l_a]
  port :arb6_qsel1_l_a => [:cpx_dps6, :arb_qsel1_l_a]
  port :arb6_shift_l_a => [:cpx_dps6, :arb_shift_l_a]
  port :arb6_grant_r_a => [:cpx_dps6, :arb_grant_r_a]
  port :arb6_q0_holdbar_r_a => [:cpx_dps6, :arb_q0_holdbar_r_a]
  port :arb6_qsel0_r_a => [:cpx_dps6, :arb_qsel0_r_a]
  port :arb6_qsel1_r_a => [:cpx_dps6, :arb_qsel1_r_a]
  port :arb6_shift_r_a => [:cpx_dps6, :arb_shift_r_a]
  port :io_cpx_data_a => [:cpx_dps6, :io_cpx_data_a]
  port :scache0_cpx_data_a => [:cpx_dps6, :scache0_cpx_data_a]
  port :scache1_cpx_data_a => [:cpx_dps6, :scache1_cpx_data_a]
  port :scache2_cpx_data_a => [:cpx_dps6, :scache2_cpx_data_a]
  port :scache3_cpx_data_a => [:cpx_dps6, :scache3_cpx_data_a]
  port :scache4_cpx_data_a => [:cpx_dps6, :scache4_cpx_data_a]
  port :scache5_cpx_data_a => [:cpx_dps6, :scache5_cpx_data_a]
  port :scache6_cpx_data_a => [:cpx_dps6, :scache6_cpx_data_a]
  port :scache7_cpx_data_a => [:cpx_dps6, :scache7_cpx_data_a]
  port :tcu_scan_en_b => [:cpx_dps6, :tcu_scan_en]
  port :l2clk => [:cpx_dps6, :l2clk]
  port :cpx_dps6_scanin => [:cpx_dps6, :scan_in]
  port :tcu_pce_ov_b => [:cpx_dps6, :tcu_pce_ov]
  port :ccx_aclk_b => [:cpx_dps6, :ccx_aclk]
  port :ccx_bclk_b => [:cpx_dps6, :ccx_bclk]
  port [:cpx_dps6, :scan_out] => :cpx_dps6_scanout

  instance :cpx_dps7, CpxDpse
  port [:cpx_dps7, :cpx_spc_data_x_] => :cpx_dps7_cpx_spc_data_x_
  port :arb7_grant_l_a => [:cpx_dps7, :arb_grant_l_a]
  port :arb7_q0_holdbar_l_a => [:cpx_dps7, :arb_q0_holdbar_l_a]
  port :arb7_qsel0_l_a => [:cpx_dps7, :arb_qsel0_l_a]
  port :arb7_qsel1_l_a => [:cpx_dps7, :arb_qsel1_l_a]
  port :arb7_shift_l_a => [:cpx_dps7, :arb_shift_l_a]
  port :arb7_grant_r_a => [:cpx_dps7, :arb_grant_r_a]
  port :arb7_q0_holdbar_r_a => [:cpx_dps7, :arb_q0_holdbar_r_a]
  port :arb7_qsel0_r_a => [:cpx_dps7, :arb_qsel0_r_a]
  port :arb7_qsel1_r_a => [:cpx_dps7, :arb_qsel1_r_a]
  port :arb7_shift_r_a => [:cpx_dps7, :arb_shift_r_a]
  port :io_cpx_data_a => [:cpx_dps7, :io_cpx_data_a]
  port :scache0_cpx_data_a => [:cpx_dps7, :scache0_cpx_data_a]
  port :scache1_cpx_data_a => [:cpx_dps7, :scache1_cpx_data_a]
  port :scache2_cpx_data_a => [:cpx_dps7, :scache2_cpx_data_a]
  port :scache3_cpx_data_a => [:cpx_dps7, :scache3_cpx_data_a]
  port :scache4_cpx_data_a => [:cpx_dps7, :scache4_cpx_data_a]
  port :scache5_cpx_data_a => [:cpx_dps7, :scache5_cpx_data_a]
  port :scache6_cpx_data_a => [:cpx_dps7, :scache6_cpx_data_a]
  port :scache7_cpx_data_a => [:cpx_dps7, :scache7_cpx_data_a]
  port :tcu_scan_en_b => [:cpx_dps7, :tcu_scan_en]
  port :l2clk => [:cpx_dps7, :l2clk]
  port :cpx_dps7_scanin => [:cpx_dps7, :scan_in]
  port :tcu_pce_ov_b => [:cpx_dps7, :tcu_pce_ov]
  port :ccx_aclk_b => [:cpx_dps7, :ccx_aclk]
  port :ccx_bclk_b => [:cpx_dps7, :ccx_bclk]
  port [:cpx_dps7, :scan_out] => :cpx_dps7_scanout

  behavior do
    cpx_dps4_scanin <= scan_in
    cpx_dps0_scanin <= cpx_dps4_scanout
    cpx_dps5_scanin <= cpx_dps0_scanout
    cpx_dps1_scanin <= cpx_dps5_scanout
    cpx_dps3_scanin <= cpx_dps1_scanout
    cpx_dps7_scanin <= cpx_dps3_scanout
    cpx_dps6_scanin <= cpx_dps7_scanout
    cpx_dps2_scanin <= cpx_dps6_scanout
    scan_out <= cpx_dps2_scanout
    cpx_spc0_data_x_ <= cpx_dps0_cpx_spc_data_x_
    cpx_spc1_data_x_ <= cpx_dps1_cpx_spc_data_x_
    cpx_spc2_data_x_ <= cpx_dps2_cpx_spc_data_x_
    cpx_spc3_data_x_ <= cpx_dps3_cpx_spc_data_x_
    cpx_spc4_data_x_ <= cpx_dps4_cpx_spc_data_x_
    cpx_spc5_data_x_ <= cpx_dps5_cpx_spc_data_x_
    cpx_spc6_data_x_ <= cpx_dps6_cpx_spc_data_x_
    cpx_spc7_data_x_ <= cpx_dps7_cpx_spc_data_x_
  end
end
