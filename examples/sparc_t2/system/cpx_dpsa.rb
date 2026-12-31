# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cpx_dpsa.v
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

# design/sys/iop/ccx/rtl/cpx_dpsa.v:1228 (fixed configuration)
class CpxDpsa < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_dpsa"
  end

  output :cpx_spc_data_x_, width: 150
  input :arb_grant_l_a, width: 9
  input :arb_q0_holdbar_l_a, width: 9
  input :arb_qsel0_l_a, width: 9
  input :arb_qsel1_l_a, width: 9
  input :arb_shift_l_a, width: 9
  input :arb_grant_r_a, width: 9
  input :arb_q0_holdbar_r_a, width: 9
  input :arb_qsel0_r_a, width: 9
  input :arb_qsel1_r_a, width: 9
  input :arb_shift_r_a, width: 9
  input :io_cpx_data_a, width: 150
  input :scache0_cpx_data_a, width: 150
  input :scache1_cpx_data_a, width: 150
  input :scache2_cpx_data_a, width: 150
  input :scache3_cpx_data_a, width: 150
  input :scache4_cpx_data_a, width: 150
  input :scache5_cpx_data_a, width: 150
  input :scache6_cpx_data_a, width: 150
  input :scache7_cpx_data_a, width: 150
  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :ccx_aclk
  input :ccx_bclk
  output :scan_out

  wire :all_ones, width: 150
  wire :mac0_rep_in, width: 5
  wire :arb_grant_l_a_rep, width: 4
  wire :arb_qsel0_l_a_rep, width: 4
  wire :arb_qsel1_l_a_rep, width: 4
  wire :arb_shift_l_a_rep, width: 4
  wire :arb_q0_holdbar_l_a_rep, width: 4
  wire :mac0_rep_out, width: 5
  wire :mac1_rep_in, width: 5
  wire :mac1_rep_out, width: 5
  wire :mac2_rep_in, width: 5
  wire :mac2_rep_out, width: 5
  wire :mac3_rep_in, width: 5
  wire :mac3_rep_out, width: 5
  wire :mac4_rep_in, width: 5
  wire :arb_grant_r_a_rep, width: 3
  wire :arb_q0_holdbar_r_a_rep, width: 3
  wire :arb_qsel0_r_a_rep, width: 3
  wire :arb_qsel1_r_a_rep, width: 3
  wire :arb_shift_r_a_rep, width: 3
  wire :mac4_rep_out, width: 5
  wire :mac5_rep_in, width: 5
  wire :mac5_rep_out, width: 5
  wire :mac6_rep_in, width: 5
  wire :mac6_rep_out, width: 5
  wire :scan_rep_in
  wire :col8_data_x_, width: 150
  wire :tcu_scan_en_out_8_unused
  wire :tcu_pce_ov_out_8_unused
  wire :ccx_aclk_out_8_unused
  wire :ccx_bclk_out_8_unused
  wire :cpx_mac8_scanin
  wire :cpx_mac8_scanout
  wire :tcu_scan_en_out, width: 7
  wire :tcu_pce_ov_out, width: 7
  wire :ccx_aclk_out, width: 7
  wire :ccx_bclk_out, width: 7
  wire :col1_data_x_, width: 150
  wire :cpx_mac0_scanin
  wire :cpx_mac0_scanout
  wire :col2_data_x_, width: 150
  wire :cpx_mac1_scanin
  wire :cpx_mac1_scanout
  wire :col3_data_x_, width: 150
  wire :cpx_mac2_scanin
  wire :cpx_mac2_scanout
  wire :col4_data_x_, width: 150
  wire :cpx_mac3_scanin
  wire :cpx_mac3_scanout
  wire :col5_data_x_, width: 150
  wire :cpx_mac4_scanin
  wire :cpx_mac4_scanout
  wire :col6_data_x_, width: 150
  wire :cpx_mac5_scanin
  wire :cpx_mac5_scanout
  wire :col7_data_x_, width: 150
  wire :cpx_mac6_scanin
  wire :cpx_mac6_scanout
  wire :tcu_scan_en_out_7_unused
  wire :tcu_pce_ov_out_7_unused
  wire :ccx_aclk_out_7_unused
  wire :ccx_bclk_out_7_unused
  wire :cpx_mac7_scanin
  wire :cpx_mac7_scanout
  wire :arb_grant_l_a_unused, width: 4
  wire :arb_q0_holdbar_l_a_unused, width: 4
  wire :arb_qsel0_l_a_unused, width: 4
  wire :arb_qsel1_l_a_unused, width: 4
  wire :arb_shift_l_a_unused, width: 4
  wire :arb_grant_r_a_unused, width: 9
  wire :arb_q0_holdbar_r_a_unused, width: 9
  wire :arb_qsel0_r_a_unused, width: 9
  wire :arb_qsel1_r_a_unused, width: 9
  wire :arb_shift_r_a_unused, width: 9
  wire :scan_rep_out
  wire :cpx_rep_mac0_rep_out, width: 5
  wire :cpx_rep_mac1_rep_out, width: 5
  wire :cpx_rep_mac2_rep_out, width: 5
  wire :cpx_rep_mac3_rep_out, width: 5
  wire :cpx_rep_mac4_rep_out, width: 5
  wire :cpx_rep_mac5_rep_out, width: 5
  wire :cpx_rep_mac6_rep_out, width: 5
  wire :cpx_mac8_data_out_x_, width: 150
  wire :cpx_mac8_arb_grant_a
  wire :cpx_mac8_arb_qsel0_a
  wire :cpx_mac8_arb_qsel1_a
  wire :cpx_mac8_arb_q0_holdbar_a
  wire :cpx_mac8_arb_shift_a
  wire :cpx_mac8_tcu_pce_ov
  wire :cpx_mac8_ccx_aclk
  wire :cpx_mac8_ccx_bclk
  wire :cpx_mac8_tcu_scan_en
  wire :cpx_mac0_data_out_x_, width: 150
  wire :cpx_mac0_arb_grant_a
  wire :cpx_mac0_arb_qsel0_a
  wire :cpx_mac0_arb_qsel1_a
  wire :cpx_mac0_arb_q0_holdbar_a
  wire :cpx_mac0_arb_shift_a
  wire :cpx_mac0_tcu_pce_ov
  wire :cpx_mac0_ccx_aclk
  wire :cpx_mac0_ccx_bclk
  wire :cpx_mac0_tcu_scan_en
  wire :cpx_mac0_ccx_aclk_out
  wire :cpx_mac0_ccx_bclk_out
  wire :cpx_mac0_tcu_pce_ov_out
  wire :cpx_mac0_tcu_scan_en_out
  wire :cpx_mac1_data_out_x_, width: 150
  wire :cpx_mac1_arb_grant_a
  wire :cpx_mac1_arb_qsel0_a
  wire :cpx_mac1_arb_qsel1_a
  wire :cpx_mac1_arb_q0_holdbar_a
  wire :cpx_mac1_arb_shift_a
  wire :cpx_mac1_tcu_pce_ov
  wire :cpx_mac1_ccx_aclk
  wire :cpx_mac1_ccx_bclk
  wire :cpx_mac1_tcu_scan_en
  wire :cpx_mac1_ccx_aclk_out
  wire :cpx_mac1_ccx_bclk_out
  wire :cpx_mac1_tcu_pce_ov_out
  wire :cpx_mac1_tcu_scan_en_out
  wire :cpx_mac2_data_out_x_, width: 150
  wire :cpx_mac2_arb_grant_a
  wire :cpx_mac2_arb_qsel0_a
  wire :cpx_mac2_arb_qsel1_a
  wire :cpx_mac2_arb_q0_holdbar_a
  wire :cpx_mac2_arb_shift_a
  wire :cpx_mac2_tcu_pce_ov
  wire :cpx_mac2_ccx_aclk
  wire :cpx_mac2_ccx_bclk
  wire :cpx_mac2_tcu_scan_en
  wire :cpx_mac2_ccx_aclk_out
  wire :cpx_mac2_ccx_bclk_out
  wire :cpx_mac2_tcu_pce_ov_out
  wire :cpx_mac2_tcu_scan_en_out
  wire :cpx_mac3_data_out_x_, width: 150
  wire :cpx_mac3_arb_grant_a
  wire :cpx_mac3_arb_qsel0_a
  wire :cpx_mac3_arb_qsel1_a
  wire :cpx_mac3_arb_q0_holdbar_a
  wire :cpx_mac3_arb_shift_a
  wire :cpx_mac3_ccx_aclk_out
  wire :cpx_mac3_ccx_bclk_out
  wire :cpx_mac3_tcu_pce_ov_out
  wire :cpx_mac3_tcu_scan_en_out
  wire :cpx_mac4_data_out_x_, width: 150
  wire :cpx_mac4_arb_grant_a
  wire :cpx_mac4_arb_qsel0_a
  wire :cpx_mac4_arb_qsel1_a
  wire :cpx_mac4_arb_q0_holdbar_a
  wire :cpx_mac4_arb_shift_a
  wire :cpx_mac4_tcu_pce_ov
  wire :cpx_mac4_ccx_aclk
  wire :cpx_mac4_ccx_bclk
  wire :cpx_mac4_tcu_scan_en
  wire :cpx_mac4_ccx_aclk_out
  wire :cpx_mac4_ccx_bclk_out
  wire :cpx_mac4_tcu_pce_ov_out
  wire :cpx_mac4_tcu_scan_en_out
  wire :cpx_mac5_data_out_x_, width: 150
  wire :cpx_mac5_arb_grant_a
  wire :cpx_mac5_arb_qsel0_a
  wire :cpx_mac5_arb_qsel1_a
  wire :cpx_mac5_arb_q0_holdbar_a
  wire :cpx_mac5_arb_shift_a
  wire :cpx_mac5_tcu_pce_ov
  wire :cpx_mac5_ccx_aclk
  wire :cpx_mac5_ccx_bclk
  wire :cpx_mac5_tcu_scan_en
  wire :cpx_mac5_ccx_aclk_out
  wire :cpx_mac5_ccx_bclk_out
  wire :cpx_mac5_tcu_pce_ov_out
  wire :cpx_mac5_tcu_scan_en_out
  wire :cpx_mac6_data_out_x_, width: 150
  wire :cpx_mac6_arb_grant_a
  wire :cpx_mac6_arb_qsel0_a
  wire :cpx_mac6_arb_qsel1_a
  wire :cpx_mac6_arb_q0_holdbar_a
  wire :cpx_mac6_arb_shift_a
  wire :cpx_mac6_tcu_pce_ov
  wire :cpx_mac6_ccx_aclk
  wire :cpx_mac6_ccx_bclk
  wire :cpx_mac6_tcu_scan_en
  wire :cpx_mac6_ccx_aclk_out
  wire :cpx_mac6_ccx_bclk_out
  wire :cpx_mac6_tcu_pce_ov_out
  wire :cpx_mac6_tcu_scan_en_out
  wire :cpx_mac7_data_out_x_, width: 150
  wire :cpx_mac7_arb_grant_a
  wire :cpx_mac7_arb_qsel0_a
  wire :cpx_mac7_arb_qsel1_a
  wire :cpx_mac7_arb_q0_holdbar_a
  wire :cpx_mac7_arb_shift_a
  wire :cpx_mac7_tcu_pce_ov
  wire :cpx_mac7_ccx_aclk
  wire :cpx_mac7_ccx_bclk
  wire :cpx_mac7_tcu_scan_en
  wire :arb_q0_holdbar_l_a_rep_0_0
  wire :arb_q0_holdbar_l_a_rep_1_1
  wire :arb_q0_holdbar_l_a_rep_2_2
  wire :arb_q0_holdbar_l_a_rep_3_3
  wire :arb_shift_l_a_rep_0_0
  wire :arb_shift_l_a_rep_1_1
  wire :arb_shift_l_a_rep_2_2
  wire :arb_shift_l_a_rep_3_3
  wire :arb_qsel1_l_a_rep_0_0
  wire :arb_qsel1_l_a_rep_1_1
  wire :arb_qsel1_l_a_rep_2_2
  wire :arb_qsel1_l_a_rep_3_3
  wire :arb_qsel0_l_a_rep_0_0
  wire :arb_qsel0_l_a_rep_1_1
  wire :arb_qsel0_l_a_rep_2_2
  wire :arb_qsel0_l_a_rep_3_3
  wire :arb_grant_l_a_rep_0_0
  wire :arb_grant_l_a_rep_1_1
  wire :arb_grant_l_a_rep_2_2
  wire :arb_grant_l_a_rep_3_3
  wire :arb_shift_r_a_rep_0_0
  wire :arb_shift_r_a_rep_1_1
  wire :arb_shift_r_a_rep_2_2
  wire :arb_qsel1_r_a_rep_0_0
  wire :arb_qsel1_r_a_rep_1_1
  wire :arb_qsel1_r_a_rep_2_2
  wire :arb_qsel0_r_a_rep_0_0
  wire :arb_qsel0_r_a_rep_1_1
  wire :arb_qsel0_r_a_rep_2_2
  wire :arb_q0_holdbar_r_a_rep_0_0
  wire :arb_q0_holdbar_r_a_rep_1_1
  wire :arb_q0_holdbar_r_a_rep_2_2
  wire :arb_grant_r_a_rep_0_0
  wire :arb_grant_r_a_rep_1_1
  wire :arb_grant_r_a_rep_2_2
  wire :arb_grant_r_a_unused_3_0, width: 4
  wire :arb_grant_r_a_unused_8_8
  wire :arb_q0_holdbar_r_a_unused_3_0, width: 4
  wire :arb_q0_holdbar_r_a_unused_8_8
  wire :arb_qsel0_r_a_unused_3_0, width: 4
  wire :arb_qsel0_r_a_unused_8_8
  wire :arb_qsel1_r_a_unused_3_0, width: 4
  wire :arb_qsel1_r_a_unused_8_8
  wire :arb_shift_r_a_unused_3_0, width: 4
  wire :arb_shift_r_a_unused_8_8

  instance :cpx_rep, CpxRepDp
  port [:cpx_rep, :mac0_rep_out] => :cpx_rep_mac0_rep_out
  port [:cpx_rep, :mac1_rep_out] => :cpx_rep_mac1_rep_out
  port [:cpx_rep, :mac2_rep_out] => :cpx_rep_mac2_rep_out
  port [:cpx_rep, :mac3_rep_out] => :cpx_rep_mac3_rep_out
  port [:cpx_rep, :mac4_rep_out] => :cpx_rep_mac4_rep_out
  port [:cpx_rep, :mac5_rep_out] => :cpx_rep_mac5_rep_out
  port [:cpx_rep, :mac6_rep_out] => :cpx_rep_mac6_rep_out
  port [:cpx_rep, :scan_rep_out] => :scan_rep_out
  port :mac0_rep_in => [:cpx_rep, :mac0_rep_in]
  port :mac1_rep_in => [:cpx_rep, :mac1_rep_in]
  port :mac2_rep_in => [:cpx_rep, :mac2_rep_in]
  port :mac3_rep_in => [:cpx_rep, :mac3_rep_in]
  port :mac4_rep_in => [:cpx_rep, :mac4_rep_in]
  port :mac5_rep_in => [:cpx_rep, :mac5_rep_in]
  port :mac6_rep_in => [:cpx_rep, :mac6_rep_in]
  port :scan_rep_in => [:cpx_rep, :scan_rep_in]

  instance :cpx_mac8, CpxMblDp
  port [:cpx_mac8, :data_out_x_] => :cpx_mac8_data_out_x_
  port :cpx_mac8_arb_grant_a => [:cpx_mac8, :arb_grant_a]
  port :cpx_mac8_arb_qsel0_a => [:cpx_mac8, :arb_qsel0_a]
  port :cpx_mac8_arb_qsel1_a => [:cpx_mac8, :arb_qsel1_a]
  port :cpx_mac8_arb_q0_holdbar_a => [:cpx_mac8, :arb_q0_holdbar_a]
  port :cpx_mac8_arb_shift_a => [:cpx_mac8, :arb_shift_a]
  port :io_cpx_data_a => [:cpx_mac8, :src_cpx_data_a]
  port :all_ones => [:cpx_mac8, :data_prev_x_]
  port :l2clk => [:cpx_mac8, :l2clk]
  port :cpx_mac8_scanin => [:cpx_mac8, :scan_in]
  port :cpx_mac8_tcu_pce_ov => [:cpx_mac8, :tcu_pce_ov]
  port :cpx_mac8_ccx_aclk => [:cpx_mac8, :ccx_aclk]
  port :cpx_mac8_ccx_bclk => [:cpx_mac8, :ccx_bclk]
  port :cpx_mac8_tcu_scan_en => [:cpx_mac8, :tcu_scan_en]
  port [:cpx_mac8, :scan_out] => :cpx_mac8_scanout
  port [:cpx_mac8, :ccx_aclk_out] => :ccx_aclk_out_8_unused
  port [:cpx_mac8, :ccx_bclk_out] => :ccx_bclk_out_8_unused
  port [:cpx_mac8, :tcu_pce_ov_out] => :tcu_pce_ov_out_8_unused
  port [:cpx_mac8, :tcu_scan_en_out] => :tcu_scan_en_out_8_unused

  instance :cpx_mac0, CpxMclDp
  port [:cpx_mac0, :data_out_x_] => :cpx_mac0_data_out_x_
  port :cpx_mac0_arb_grant_a => [:cpx_mac0, :arb_grant_a]
  port :cpx_mac0_arb_qsel0_a => [:cpx_mac0, :arb_qsel0_a]
  port :cpx_mac0_arb_qsel1_a => [:cpx_mac0, :arb_qsel1_a]
  port :cpx_mac0_arb_q0_holdbar_a => [:cpx_mac0, :arb_q0_holdbar_a]
  port :cpx_mac0_arb_shift_a => [:cpx_mac0, :arb_shift_a]
  port :scache2_cpx_data_a => [:cpx_mac0, :src_cpx_data_a]
  port :col1_data_x_ => [:cpx_mac0, :data_crit_x_]
  port :col8_data_x_ => [:cpx_mac0, :data_ncrit_x_]
  port :l2clk => [:cpx_mac0, :l2clk]
  port :cpx_mac0_scanin => [:cpx_mac0, :scan_in]
  port :cpx_mac0_tcu_pce_ov => [:cpx_mac0, :tcu_pce_ov]
  port :cpx_mac0_ccx_aclk => [:cpx_mac0, :ccx_aclk]
  port :cpx_mac0_ccx_bclk => [:cpx_mac0, :ccx_bclk]
  port :cpx_mac0_tcu_scan_en => [:cpx_mac0, :tcu_scan_en]
  port [:cpx_mac0, :scan_out] => :cpx_mac0_scanout
  port [:cpx_mac0, :ccx_aclk_out] => :cpx_mac0_ccx_aclk_out
  port [:cpx_mac0, :ccx_bclk_out] => :cpx_mac0_ccx_bclk_out
  port [:cpx_mac0, :tcu_pce_ov_out] => :cpx_mac0_tcu_pce_ov_out
  port [:cpx_mac0, :tcu_scan_en_out] => :cpx_mac0_tcu_scan_en_out

  instance :cpx_mac1, CpxMbrDp
  port [:cpx_mac1, :data_out_x_] => :cpx_mac1_data_out_x_
  port :cpx_mac1_arb_grant_a => [:cpx_mac1, :arb_grant_a]
  port :cpx_mac1_arb_qsel0_a => [:cpx_mac1, :arb_qsel0_a]
  port :cpx_mac1_arb_qsel1_a => [:cpx_mac1, :arb_qsel1_a]
  port :cpx_mac1_arb_q0_holdbar_a => [:cpx_mac1, :arb_q0_holdbar_a]
  port :cpx_mac1_arb_shift_a => [:cpx_mac1, :arb_shift_a]
  port :scache0_cpx_data_a => [:cpx_mac1, :src_cpx_data_a]
  port :col2_data_x_ => [:cpx_mac1, :data_prev_x_]
  port :l2clk => [:cpx_mac1, :l2clk]
  port :cpx_mac1_scanin => [:cpx_mac1, :scan_in]
  port :cpx_mac1_tcu_pce_ov => [:cpx_mac1, :tcu_pce_ov]
  port :cpx_mac1_ccx_aclk => [:cpx_mac1, :ccx_aclk]
  port :cpx_mac1_ccx_bclk => [:cpx_mac1, :ccx_bclk]
  port :cpx_mac1_tcu_scan_en => [:cpx_mac1, :tcu_scan_en]
  port [:cpx_mac1, :scan_out] => :cpx_mac1_scanout
  port [:cpx_mac1, :ccx_aclk_out] => :cpx_mac1_ccx_aclk_out
  port [:cpx_mac1, :ccx_bclk_out] => :cpx_mac1_ccx_bclk_out
  port [:cpx_mac1, :tcu_pce_ov_out] => :cpx_mac1_tcu_pce_ov_out
  port [:cpx_mac1, :tcu_scan_en_out] => :cpx_mac1_tcu_scan_en_out

  instance :cpx_mac2, CpxMbrDp
  port [:cpx_mac2, :data_out_x_] => :cpx_mac2_data_out_x_
  port :cpx_mac2_arb_grant_a => [:cpx_mac2, :arb_grant_a]
  port :cpx_mac2_arb_qsel0_a => [:cpx_mac2, :arb_qsel0_a]
  port :cpx_mac2_arb_qsel1_a => [:cpx_mac2, :arb_qsel1_a]
  port :cpx_mac2_arb_q0_holdbar_a => [:cpx_mac2, :arb_q0_holdbar_a]
  port :cpx_mac2_arb_shift_a => [:cpx_mac2, :arb_shift_a]
  port :scache3_cpx_data_a => [:cpx_mac2, :src_cpx_data_a]
  port :col3_data_x_ => [:cpx_mac2, :data_prev_x_]
  port :l2clk => [:cpx_mac2, :l2clk]
  port :cpx_mac2_scanin => [:cpx_mac2, :scan_in]
  port :cpx_mac2_tcu_pce_ov => [:cpx_mac2, :tcu_pce_ov]
  port :cpx_mac2_ccx_aclk => [:cpx_mac2, :ccx_aclk]
  port :cpx_mac2_ccx_bclk => [:cpx_mac2, :ccx_bclk]
  port :cpx_mac2_tcu_scan_en => [:cpx_mac2, :tcu_scan_en]
  port [:cpx_mac2, :scan_out] => :cpx_mac2_scanout
  port [:cpx_mac2, :ccx_aclk_out] => :cpx_mac2_ccx_aclk_out
  port [:cpx_mac2, :ccx_bclk_out] => :cpx_mac2_ccx_bclk_out
  port [:cpx_mac2, :tcu_pce_ov_out] => :cpx_mac2_tcu_pce_ov_out
  port [:cpx_mac2, :tcu_scan_en_out] => :cpx_mac2_tcu_scan_en_out

  instance :cpx_mac3, CpxMbrDp
  port [:cpx_mac3, :data_out_x_] => :cpx_mac3_data_out_x_
  port :cpx_mac3_arb_grant_a => [:cpx_mac3, :arb_grant_a]
  port :cpx_mac3_arb_qsel0_a => [:cpx_mac3, :arb_qsel0_a]
  port :cpx_mac3_arb_qsel1_a => [:cpx_mac3, :arb_qsel1_a]
  port :cpx_mac3_arb_q0_holdbar_a => [:cpx_mac3, :arb_q0_holdbar_a]
  port :cpx_mac3_arb_shift_a => [:cpx_mac3, :arb_shift_a]
  port :scache1_cpx_data_a => [:cpx_mac3, :src_cpx_data_a]
  port :col4_data_x_ => [:cpx_mac3, :data_prev_x_]
  port :l2clk => [:cpx_mac3, :l2clk]
  port :cpx_mac3_scanin => [:cpx_mac3, :scan_in]
  port :tcu_pce_ov => [:cpx_mac3, :tcu_pce_ov]
  port :ccx_aclk => [:cpx_mac3, :ccx_aclk]
  port :ccx_bclk => [:cpx_mac3, :ccx_bclk]
  port :tcu_scan_en => [:cpx_mac3, :tcu_scan_en]
  port [:cpx_mac3, :scan_out] => :cpx_mac3_scanout
  port [:cpx_mac3, :ccx_aclk_out] => :cpx_mac3_ccx_aclk_out
  port [:cpx_mac3, :ccx_bclk_out] => :cpx_mac3_ccx_bclk_out
  port [:cpx_mac3, :tcu_pce_ov_out] => :cpx_mac3_tcu_pce_ov_out
  port [:cpx_mac3, :tcu_scan_en_out] => :cpx_mac3_tcu_scan_en_out

  instance :cpx_mac4, CpxMbrDp
  port [:cpx_mac4, :data_out_x_] => :cpx_mac4_data_out_x_
  port :cpx_mac4_arb_grant_a => [:cpx_mac4, :arb_grant_a]
  port :cpx_mac4_arb_qsel0_a => [:cpx_mac4, :arb_qsel0_a]
  port :cpx_mac4_arb_qsel1_a => [:cpx_mac4, :arb_qsel1_a]
  port :cpx_mac4_arb_q0_holdbar_a => [:cpx_mac4, :arb_q0_holdbar_a]
  port :cpx_mac4_arb_shift_a => [:cpx_mac4, :arb_shift_a]
  port :scache7_cpx_data_a => [:cpx_mac4, :src_cpx_data_a]
  port :col5_data_x_ => [:cpx_mac4, :data_prev_x_]
  port :l2clk => [:cpx_mac4, :l2clk]
  port :cpx_mac4_scanin => [:cpx_mac4, :scan_in]
  port :cpx_mac4_tcu_pce_ov => [:cpx_mac4, :tcu_pce_ov]
  port :cpx_mac4_ccx_aclk => [:cpx_mac4, :ccx_aclk]
  port :cpx_mac4_ccx_bclk => [:cpx_mac4, :ccx_bclk]
  port :cpx_mac4_tcu_scan_en => [:cpx_mac4, :tcu_scan_en]
  port [:cpx_mac4, :scan_out] => :cpx_mac4_scanout
  port [:cpx_mac4, :ccx_aclk_out] => :cpx_mac4_ccx_aclk_out
  port [:cpx_mac4, :ccx_bclk_out] => :cpx_mac4_ccx_bclk_out
  port [:cpx_mac4, :tcu_pce_ov_out] => :cpx_mac4_tcu_pce_ov_out
  port [:cpx_mac4, :tcu_scan_en_out] => :cpx_mac4_tcu_scan_en_out

  instance :cpx_mac5, CpxMbrDp
  port [:cpx_mac5, :data_out_x_] => :cpx_mac5_data_out_x_
  port :cpx_mac5_arb_grant_a => [:cpx_mac5, :arb_grant_a]
  port :cpx_mac5_arb_qsel0_a => [:cpx_mac5, :arb_qsel0_a]
  port :cpx_mac5_arb_qsel1_a => [:cpx_mac5, :arb_qsel1_a]
  port :cpx_mac5_arb_q0_holdbar_a => [:cpx_mac5, :arb_q0_holdbar_a]
  port :cpx_mac5_arb_shift_a => [:cpx_mac5, :arb_shift_a]
  port :scache5_cpx_data_a => [:cpx_mac5, :src_cpx_data_a]
  port :col6_data_x_ => [:cpx_mac5, :data_prev_x_]
  port :l2clk => [:cpx_mac5, :l2clk]
  port :cpx_mac5_scanin => [:cpx_mac5, :scan_in]
  port :cpx_mac5_tcu_pce_ov => [:cpx_mac5, :tcu_pce_ov]
  port :cpx_mac5_ccx_aclk => [:cpx_mac5, :ccx_aclk]
  port :cpx_mac5_ccx_bclk => [:cpx_mac5, :ccx_bclk]
  port :cpx_mac5_tcu_scan_en => [:cpx_mac5, :tcu_scan_en]
  port [:cpx_mac5, :scan_out] => :cpx_mac5_scanout
  port [:cpx_mac5, :ccx_aclk_out] => :cpx_mac5_ccx_aclk_out
  port [:cpx_mac5, :ccx_bclk_out] => :cpx_mac5_ccx_bclk_out
  port [:cpx_mac5, :tcu_pce_ov_out] => :cpx_mac5_tcu_pce_ov_out
  port [:cpx_mac5, :tcu_scan_en_out] => :cpx_mac5_tcu_scan_en_out

  instance :cpx_mac6, CpxMbrDp
  port [:cpx_mac6, :data_out_x_] => :cpx_mac6_data_out_x_
  port :cpx_mac6_arb_grant_a => [:cpx_mac6, :arb_grant_a]
  port :cpx_mac6_arb_qsel0_a => [:cpx_mac6, :arb_qsel0_a]
  port :cpx_mac6_arb_qsel1_a => [:cpx_mac6, :arb_qsel1_a]
  port :cpx_mac6_arb_q0_holdbar_a => [:cpx_mac6, :arb_q0_holdbar_a]
  port :cpx_mac6_arb_shift_a => [:cpx_mac6, :arb_shift_a]
  port :scache6_cpx_data_a => [:cpx_mac6, :src_cpx_data_a]
  port :col7_data_x_ => [:cpx_mac6, :data_prev_x_]
  port :l2clk => [:cpx_mac6, :l2clk]
  port :cpx_mac6_scanin => [:cpx_mac6, :scan_in]
  port :cpx_mac6_tcu_pce_ov => [:cpx_mac6, :tcu_pce_ov]
  port :cpx_mac6_ccx_aclk => [:cpx_mac6, :ccx_aclk]
  port :cpx_mac6_ccx_bclk => [:cpx_mac6, :ccx_bclk]
  port :cpx_mac6_tcu_scan_en => [:cpx_mac6, :tcu_scan_en]
  port [:cpx_mac6, :scan_out] => :cpx_mac6_scanout
  port [:cpx_mac6, :ccx_aclk_out] => :cpx_mac6_ccx_aclk_out
  port [:cpx_mac6, :ccx_bclk_out] => :cpx_mac6_ccx_bclk_out
  port [:cpx_mac6, :tcu_pce_ov_out] => :cpx_mac6_tcu_pce_ov_out
  port [:cpx_mac6, :tcu_scan_en_out] => :cpx_mac6_tcu_scan_en_out

  instance :cpx_mac7, CpxMarDp
  port [:cpx_mac7, :data_out_x_] => :cpx_mac7_data_out_x_
  port :cpx_mac7_arb_grant_a => [:cpx_mac7, :arb_grant_a]
  port :cpx_mac7_arb_qsel0_a => [:cpx_mac7, :arb_qsel0_a]
  port :cpx_mac7_arb_qsel1_a => [:cpx_mac7, :arb_qsel1_a]
  port :cpx_mac7_arb_q0_holdbar_a => [:cpx_mac7, :arb_q0_holdbar_a]
  port :cpx_mac7_arb_shift_a => [:cpx_mac7, :arb_shift_a]
  port :scache4_cpx_data_a => [:cpx_mac7, :src_cpx_data_a]
  port :l2clk => [:cpx_mac7, :l2clk]
  port :cpx_mac7_scanin => [:cpx_mac7, :scan_in]
  port :cpx_mac7_tcu_pce_ov => [:cpx_mac7, :tcu_pce_ov]
  port :cpx_mac7_ccx_aclk => [:cpx_mac7, :ccx_aclk]
  port :cpx_mac7_ccx_bclk => [:cpx_mac7, :ccx_bclk]
  port :cpx_mac7_tcu_scan_en => [:cpx_mac7, :tcu_scan_en]
  port [:cpx_mac7, :scan_out] => :cpx_mac7_scanout
  port [:cpx_mac7, :ccx_aclk_out] => :ccx_aclk_out_7_unused
  port [:cpx_mac7, :ccx_bclk_out] => :ccx_bclk_out_7_unused
  port [:cpx_mac7, :tcu_pce_ov_out] => :tcu_pce_ov_out_7_unused
  port [:cpx_mac7, :tcu_scan_en_out] => :tcu_scan_en_out_7_unused

  behavior do
    all_ones <= lit(0x3fffffffffffffffffffffffffffffffffffff, width: 150)
    mac0_rep_in <= cat(
      arb_grant_l_a[2], arb_qsel0_l_a[2], arb_qsel1_l_a[2], arb_shift_l_a[2], arb_q0_holdbar_l_a[2]
    )
    mac1_rep_in <= cat(
      arb_grant_l_a[0], arb_q0_holdbar_l_a[0], arb_qsel0_l_a[0], arb_qsel1_l_a[0], arb_shift_l_a[0]
    )
    mac2_rep_in <= cat(
      arb_grant_l_a[3], arb_q0_holdbar_l_a[3], arb_qsel0_l_a[3], arb_qsel1_l_a[3], arb_shift_l_a[3]
    )
    mac3_rep_in <= cat(
      arb_grant_l_a[1], arb_q0_holdbar_l_a[1], arb_qsel0_l_a[1], arb_qsel1_l_a[1], arb_shift_l_a[1]
    )
    mac4_rep_in <= cat(
      arb_grant_r_a[7], arb_q0_holdbar_r_a[7], arb_qsel0_r_a[7], arb_qsel1_r_a[7], arb_shift_r_a[7]
    )
    mac5_rep_in <= cat(
      arb_grant_r_a[5], arb_q0_holdbar_r_a[5], arb_qsel0_r_a[5], arb_qsel1_r_a[5], arb_shift_r_a[5]
    )
    mac6_rep_in <= cat(
      arb_grant_r_a[6], arb_q0_holdbar_r_a[6], arb_qsel0_r_a[6], arb_qsel1_r_a[6], arb_shift_r_a[6]
    )
    scan_rep_in <= scan_in
    arb_grant_l_a_unused <= arb_grant_l_a[7..4]
    arb_q0_holdbar_l_a_unused <= arb_q0_holdbar_l_a[7..4]
    arb_qsel0_l_a_unused <= arb_qsel0_l_a[7..4]
    arb_qsel1_l_a_unused <= arb_qsel1_l_a[7..4]
    arb_shift_l_a_unused <= arb_shift_l_a[7..4]
    cpx_mac8_scanin <= scan_rep_out
    cpx_mac0_scanin <= cpx_mac8_scanout
    cpx_mac1_scanin <= cpx_mac0_scanout
    cpx_mac2_scanin <= cpx_mac1_scanout
    cpx_mac3_scanin <= cpx_mac2_scanout
    cpx_mac4_scanin <= cpx_mac3_scanout
    cpx_mac5_scanin <= cpx_mac4_scanout
    cpx_mac6_scanin <= cpx_mac5_scanout
    cpx_mac7_scanin <= cpx_mac6_scanout
    scan_out <= cpx_mac7_scanout
    mac0_rep_out <= cpx_rep_mac0_rep_out
    mac1_rep_out <= cpx_rep_mac1_rep_out
    mac2_rep_out <= cpx_rep_mac2_rep_out
    mac3_rep_out <= cpx_rep_mac3_rep_out
    mac4_rep_out <= cpx_rep_mac4_rep_out
    mac5_rep_out <= cpx_rep_mac5_rep_out
    mac6_rep_out <= cpx_rep_mac6_rep_out
    col8_data_x_ <= cpx_mac8_data_out_x_
    cpx_mac8_arb_grant_a <= arb_grant_l_a[8]
    cpx_mac8_arb_qsel0_a <= arb_qsel0_l_a[8]
    cpx_mac8_arb_qsel1_a <= arb_qsel1_l_a[8]
    cpx_mac8_arb_q0_holdbar_a <= arb_q0_holdbar_l_a[8]
    cpx_mac8_arb_shift_a <= arb_shift_l_a[8]
    cpx_mac8_tcu_pce_ov <= cpx_mac0_tcu_pce_ov_out
    cpx_mac8_ccx_aclk <= cpx_mac0_ccx_aclk_out
    cpx_mac8_ccx_bclk <= cpx_mac0_ccx_bclk_out
    cpx_mac8_tcu_scan_en <= cpx_mac0_tcu_scan_en_out
    cpx_spc_data_x_ <= cpx_mac0_data_out_x_
    cpx_mac0_arb_grant_a <= arb_grant_l_a_rep_2_2
    cpx_mac0_arb_qsel0_a <= arb_qsel0_l_a_rep_2_2
    cpx_mac0_arb_qsel1_a <= arb_qsel1_l_a_rep_2_2
    cpx_mac0_arb_q0_holdbar_a <= arb_q0_holdbar_l_a_rep_2_2
    cpx_mac0_arb_shift_a <= arb_shift_l_a_rep_2_2
    cpx_mac0_tcu_pce_ov <= cpx_mac1_tcu_pce_ov_out
    cpx_mac0_ccx_aclk <= cpx_mac1_ccx_aclk_out
    cpx_mac0_ccx_bclk <= cpx_mac1_ccx_bclk_out
    cpx_mac0_tcu_scan_en <= cpx_mac1_tcu_scan_en_out
    col1_data_x_ <= cpx_mac1_data_out_x_
    cpx_mac1_arb_grant_a <= arb_grant_l_a_rep_0_0
    cpx_mac1_arb_qsel0_a <= arb_qsel0_l_a_rep_0_0
    cpx_mac1_arb_qsel1_a <= arb_qsel1_l_a_rep_0_0
    cpx_mac1_arb_q0_holdbar_a <= arb_q0_holdbar_l_a_rep_0_0
    cpx_mac1_arb_shift_a <= arb_shift_l_a_rep_0_0
    cpx_mac1_tcu_pce_ov <= cpx_mac2_tcu_pce_ov_out
    cpx_mac1_ccx_aclk <= cpx_mac2_ccx_aclk_out
    cpx_mac1_ccx_bclk <= cpx_mac2_ccx_bclk_out
    cpx_mac1_tcu_scan_en <= cpx_mac2_tcu_scan_en_out
    col2_data_x_ <= cpx_mac2_data_out_x_
    cpx_mac2_arb_grant_a <= arb_grant_l_a_rep_3_3
    cpx_mac2_arb_qsel0_a <= arb_qsel0_l_a_rep_3_3
    cpx_mac2_arb_qsel1_a <= arb_qsel1_l_a_rep_3_3
    cpx_mac2_arb_q0_holdbar_a <= arb_q0_holdbar_l_a_rep_3_3
    cpx_mac2_arb_shift_a <= arb_shift_l_a_rep_3_3
    cpx_mac2_tcu_pce_ov <= cpx_mac3_tcu_pce_ov_out
    cpx_mac2_ccx_aclk <= cpx_mac3_ccx_aclk_out
    cpx_mac2_ccx_bclk <= cpx_mac3_ccx_bclk_out
    cpx_mac2_tcu_scan_en <= cpx_mac3_tcu_scan_en_out
    col3_data_x_ <= cpx_mac3_data_out_x_
    cpx_mac3_arb_grant_a <= arb_grant_l_a_rep_1_1
    cpx_mac3_arb_qsel0_a <= arb_qsel0_l_a_rep_1_1
    cpx_mac3_arb_qsel1_a <= arb_qsel1_l_a_rep_1_1
    cpx_mac3_arb_q0_holdbar_a <= arb_q0_holdbar_l_a_rep_1_1
    cpx_mac3_arb_shift_a <= arb_shift_l_a_rep_1_1
    col4_data_x_ <= cpx_mac4_data_out_x_
    cpx_mac4_arb_grant_a <= arb_grant_r_a_rep_2_2
    cpx_mac4_arb_qsel0_a <= arb_qsel0_r_a_rep_2_2
    cpx_mac4_arb_qsel1_a <= arb_qsel1_r_a_rep_2_2
    cpx_mac4_arb_q0_holdbar_a <= arb_q0_holdbar_r_a_rep_2_2
    cpx_mac4_arb_shift_a <= arb_shift_r_a_rep_2_2
    cpx_mac4_tcu_pce_ov <= cpx_mac3_tcu_pce_ov_out
    cpx_mac4_ccx_aclk <= cpx_mac3_ccx_aclk_out
    cpx_mac4_ccx_bclk <= cpx_mac3_ccx_bclk_out
    cpx_mac4_tcu_scan_en <= cpx_mac3_tcu_scan_en_out
    col5_data_x_ <= cpx_mac5_data_out_x_
    cpx_mac5_arb_grant_a <= arb_grant_r_a_rep_0_0
    cpx_mac5_arb_qsel0_a <= arb_qsel0_r_a_rep_0_0
    cpx_mac5_arb_qsel1_a <= arb_qsel1_r_a_rep_0_0
    cpx_mac5_arb_q0_holdbar_a <= arb_q0_holdbar_r_a_rep_0_0
    cpx_mac5_arb_shift_a <= arb_shift_r_a_rep_0_0
    cpx_mac5_tcu_pce_ov <= cpx_mac4_tcu_pce_ov_out
    cpx_mac5_ccx_aclk <= cpx_mac4_ccx_aclk_out
    cpx_mac5_ccx_bclk <= cpx_mac4_ccx_bclk_out
    cpx_mac5_tcu_scan_en <= cpx_mac4_tcu_scan_en_out
    col6_data_x_ <= cpx_mac6_data_out_x_
    cpx_mac6_arb_grant_a <= arb_grant_r_a_rep_1_1
    cpx_mac6_arb_qsel0_a <= arb_qsel0_r_a_rep_1_1
    cpx_mac6_arb_qsel1_a <= arb_qsel1_r_a_rep_1_1
    cpx_mac6_arb_q0_holdbar_a <= arb_q0_holdbar_r_a_rep_1_1
    cpx_mac6_arb_shift_a <= arb_shift_r_a_rep_1_1
    cpx_mac6_tcu_pce_ov <= cpx_mac5_tcu_pce_ov_out
    cpx_mac6_ccx_aclk <= cpx_mac5_ccx_aclk_out
    cpx_mac6_ccx_bclk <= cpx_mac5_ccx_bclk_out
    cpx_mac6_tcu_scan_en <= cpx_mac5_tcu_scan_en_out
    col7_data_x_ <= cpx_mac7_data_out_x_
    cpx_mac7_arb_grant_a <= arb_grant_r_a[4]
    cpx_mac7_arb_qsel0_a <= arb_qsel0_r_a[4]
    cpx_mac7_arb_qsel1_a <= arb_qsel1_r_a[4]
    cpx_mac7_arb_q0_holdbar_a <= arb_q0_holdbar_r_a[4]
    cpx_mac7_arb_shift_a <= arb_shift_r_a[4]
    cpx_mac7_tcu_pce_ov <= cpx_mac6_tcu_pce_ov_out
    cpx_mac7_ccx_aclk <= cpx_mac6_ccx_aclk_out
    cpx_mac7_ccx_bclk <= cpx_mac6_ccx_bclk_out
    cpx_mac7_tcu_scan_en <= cpx_mac6_tcu_scan_en_out
    arb_q0_holdbar_l_a_rep_0_0 <= mac1_rep_out[3]
    arb_q0_holdbar_l_a_rep_1_1 <= mac3_rep_out[3]
    arb_q0_holdbar_l_a_rep_2_2 <= mac0_rep_out[0]
    arb_q0_holdbar_l_a_rep_3_3 <= mac2_rep_out[3]
    arb_q0_holdbar_l_a_rep <= cat(
      arb_q0_holdbar_l_a_rep_3_3, arb_q0_holdbar_l_a_rep_2_2, arb_q0_holdbar_l_a_rep_1_1,
      arb_q0_holdbar_l_a_rep_0_0
    )
    arb_shift_l_a_rep_0_0 <= mac1_rep_out[0]
    arb_shift_l_a_rep_1_1 <= mac3_rep_out[0]
    arb_shift_l_a_rep_2_2 <= mac0_rep_out[1]
    arb_shift_l_a_rep_3_3 <= mac2_rep_out[0]
    arb_shift_l_a_rep <= cat(arb_shift_l_a_rep_3_3, arb_shift_l_a_rep_2_2, arb_shift_l_a_rep_1_1, arb_shift_l_a_rep_0_0)
    arb_qsel1_l_a_rep_0_0 <= mac1_rep_out[1]
    arb_qsel1_l_a_rep_1_1 <= mac3_rep_out[1]
    arb_qsel1_l_a_rep_2_2 <= mac0_rep_out[2]
    arb_qsel1_l_a_rep_3_3 <= mac2_rep_out[1]
    arb_qsel1_l_a_rep <= cat(arb_qsel1_l_a_rep_3_3, arb_qsel1_l_a_rep_2_2, arb_qsel1_l_a_rep_1_1, arb_qsel1_l_a_rep_0_0)
    arb_qsel0_l_a_rep_0_0 <= mac1_rep_out[2]
    arb_qsel0_l_a_rep_1_1 <= mac3_rep_out[2]
    arb_qsel0_l_a_rep_2_2 <= mac0_rep_out[3]
    arb_qsel0_l_a_rep_3_3 <= mac2_rep_out[2]
    arb_qsel0_l_a_rep <= cat(arb_qsel0_l_a_rep_3_3, arb_qsel0_l_a_rep_2_2, arb_qsel0_l_a_rep_1_1, arb_qsel0_l_a_rep_0_0)
    arb_grant_l_a_rep_0_0 <= mac1_rep_out[4]
    arb_grant_l_a_rep_1_1 <= mac3_rep_out[4]
    arb_grant_l_a_rep_2_2 <= mac0_rep_out[4]
    arb_grant_l_a_rep_3_3 <= mac2_rep_out[4]
    arb_grant_l_a_rep <= cat(arb_grant_l_a_rep_3_3, arb_grant_l_a_rep_2_2, arb_grant_l_a_rep_1_1, arb_grant_l_a_rep_0_0)
    arb_shift_r_a_rep_0_0 <= mac5_rep_out[0]
    arb_shift_r_a_rep_1_1 <= mac6_rep_out[0]
    arb_shift_r_a_rep_2_2 <= mac4_rep_out[0]
    arb_shift_r_a_rep <= cat(arb_shift_r_a_rep_2_2, arb_shift_r_a_rep_1_1, arb_shift_r_a_rep_0_0)
    arb_qsel1_r_a_rep_0_0 <= mac5_rep_out[1]
    arb_qsel1_r_a_rep_1_1 <= mac6_rep_out[1]
    arb_qsel1_r_a_rep_2_2 <= mac4_rep_out[1]
    arb_qsel1_r_a_rep <= cat(arb_qsel1_r_a_rep_2_2, arb_qsel1_r_a_rep_1_1, arb_qsel1_r_a_rep_0_0)
    arb_qsel0_r_a_rep_0_0 <= mac5_rep_out[2]
    arb_qsel0_r_a_rep_1_1 <= mac6_rep_out[2]
    arb_qsel0_r_a_rep_2_2 <= mac4_rep_out[2]
    arb_qsel0_r_a_rep <= cat(arb_qsel0_r_a_rep_2_2, arb_qsel0_r_a_rep_1_1, arb_qsel0_r_a_rep_0_0)
    arb_q0_holdbar_r_a_rep_0_0 <= mac5_rep_out[3]
    arb_q0_holdbar_r_a_rep_1_1 <= mac6_rep_out[3]
    arb_q0_holdbar_r_a_rep_2_2 <= mac4_rep_out[3]
    arb_q0_holdbar_r_a_rep <= cat(arb_q0_holdbar_r_a_rep_2_2, arb_q0_holdbar_r_a_rep_1_1, arb_q0_holdbar_r_a_rep_0_0)
    arb_grant_r_a_rep_0_0 <= mac5_rep_out[4]
    arb_grant_r_a_rep_1_1 <= mac6_rep_out[4]
    arb_grant_r_a_rep_2_2 <= mac4_rep_out[4]
    arb_grant_r_a_rep <= cat(arb_grant_r_a_rep_2_2, arb_grant_r_a_rep_1_1, arb_grant_r_a_rep_0_0)
    arb_grant_r_a_unused_3_0 <= arb_grant_r_a[3..0]
    arb_grant_r_a_unused_8_8 <= arb_grant_r_a[8]
    arb_grant_r_a_unused <= cat(arb_grant_r_a_unused_8_8, lit(0, width: 4), arb_grant_r_a_unused_3_0)
    arb_q0_holdbar_r_a_unused_3_0 <= arb_q0_holdbar_r_a[3..0]
    arb_q0_holdbar_r_a_unused_8_8 <= arb_q0_holdbar_r_a[8]
    arb_q0_holdbar_r_a_unused <= cat(arb_q0_holdbar_r_a_unused_8_8, lit(0, width: 4), arb_q0_holdbar_r_a_unused_3_0)
    arb_qsel0_r_a_unused_3_0 <= arb_qsel0_r_a[3..0]
    arb_qsel0_r_a_unused_8_8 <= arb_qsel0_r_a[8]
    arb_qsel0_r_a_unused <= cat(arb_qsel0_r_a_unused_8_8, lit(0, width: 4), arb_qsel0_r_a_unused_3_0)
    arb_qsel1_r_a_unused_3_0 <= arb_qsel1_r_a[3..0]
    arb_qsel1_r_a_unused_8_8 <= arb_qsel1_r_a[8]
    arb_qsel1_r_a_unused <= cat(arb_qsel1_r_a_unused_8_8, lit(0, width: 4), arb_qsel1_r_a_unused_3_0)
    arb_shift_r_a_unused_3_0 <= arb_shift_r_a[3..0]
    arb_shift_r_a_unused_8_8 <= arb_shift_r_a[8]
    arb_shift_r_a_unused <= cat(arb_shift_r_a_unused_8_8, lit(0, width: 4), arb_shift_r_a_unused_3_0)
    ccx_aclk_out <= cat(
      cpx_mac6_ccx_aclk_out, cpx_mac5_ccx_aclk_out, cpx_mac4_ccx_aclk_out, cpx_mac3_ccx_aclk_out,
      cpx_mac2_ccx_aclk_out, cpx_mac1_ccx_aclk_out, cpx_mac0_ccx_aclk_out
    )
    ccx_bclk_out <= cat(
      cpx_mac6_ccx_bclk_out, cpx_mac5_ccx_bclk_out, cpx_mac4_ccx_bclk_out, cpx_mac3_ccx_bclk_out,
      cpx_mac2_ccx_bclk_out, cpx_mac1_ccx_bclk_out, cpx_mac0_ccx_bclk_out
    )
    tcu_pce_ov_out <= cat(
      cpx_mac6_tcu_pce_ov_out, cpx_mac5_tcu_pce_ov_out, cpx_mac4_tcu_pce_ov_out,
      cpx_mac3_tcu_pce_ov_out, cpx_mac2_tcu_pce_ov_out, cpx_mac1_tcu_pce_ov_out,
      cpx_mac0_tcu_pce_ov_out
    )
    tcu_scan_en_out <= cat(
      cpx_mac6_tcu_scan_en_out, cpx_mac5_tcu_scan_en_out, cpx_mac4_tcu_scan_en_out,
      cpx_mac3_tcu_scan_en_out, cpx_mac2_tcu_scan_en_out, cpx_mac1_tcu_scan_en_out,
      cpx_mac0_tcu_scan_en_out
    )
  end
end
