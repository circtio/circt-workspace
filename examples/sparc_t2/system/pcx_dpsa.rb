# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: pcx_dpsa.v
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

# design/sys/iop/ccx/rtl/pcx_dpsa.v:1404 (fixed configuration)
class PcxDpsa < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_dpsa"
  end

  output :pcx_scache_data_x_, width: 130
  input :arb_grant_l_a, width: 8
  input :arb_q0_holdbar_l_a, width: 8
  input :arb_qsel0_l_a, width: 8
  input :arb_qsel1_l_a, width: 8
  input :arb_shift_l_a, width: 8
  input :arb_grant_r_a, width: 8
  input :arb_q0_holdbar_r_a, width: 8
  input :arb_qsel0_r_a, width: 8
  input :arb_qsel1_r_a, width: 8
  input :arb_shift_r_a, width: 8
  input :spc0_pcx_data_a, width: 130
  input :spc1_pcx_data_a, width: 130
  input :spc2_pcx_data_a, width: 130
  input :spc3_pcx_data_a, width: 130
  input :spc4_pcx_data_a, width: 130
  input :spc5_pcx_data_a, width: 130
  input :spc6_pcx_data_a, width: 130
  input :spc7_pcx_data_a, width: 130
  input :tcu_scan_en
  input :l2clk
  input :tcu_pce_ov
  input :ccx_aclk
  input :ccx_bclk
  input :scan_in
  output :scan_out

  wire :all_ones, width: 130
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
  wire :arb_grant_r_a_rep, width: 4
  wire :arb_q0_holdbar_r_a_rep, width: 4
  wire :arb_qsel0_r_a_rep, width: 4
  wire :arb_qsel1_r_a_rep, width: 4
  wire :arb_shift_r_a_rep, width: 4
  wire :mac4_rep_out, width: 5
  wire :mac5_rep_in, width: 5
  wire :mac5_rep_out, width: 5
  wire :mac6_rep_in, width: 5
  wire :mac6_rep_out, width: 5
  wire :scan_rep_in
  wire :tcu_scan_en_out_0_unused
  wire :tcu_pce_ov_out_0_unused
  wire :ccx_aclk_out_0_unused
  wire :ccx_bclk_out_0_unused
  wire :col1_data_x_, width: 130
  wire :pcx_mac0_scanin
  wire :pcx_mac0_scanout
  wire :tcu_scan_en_out, width: 6
  wire :tcu_pce_ov_out, width: 6
  wire :ccx_aclk_out, width: 6
  wire :ccx_bclk_out, width: 6
  wire :col2_data_x_, width: 130
  wire :pcx_mac1_scanin
  wire :pcx_mac1_scanout
  wire :col3_data_x_, width: 130
  wire :pcx_mac2_scanin
  wire :pcx_mac2_scanout
  wire :col4_data_x_, width: 130
  wire :pcx_mac3_scanin
  wire :pcx_mac3_scanout
  wire :col5_data_x_, width: 130
  wire :pcx_mac4_scanin
  wire :pcx_mac4_scanout
  wire :col6_data_x_, width: 130
  wire :pcx_mac5_scanin
  wire :pcx_mac5_scanout
  wire :col7_data_x_, width: 130
  wire :pcx_mac6_scanin
  wire :pcx_mac6_scanout
  wire :tcu_scan_en_out_7_unused
  wire :tcu_pce_ov_out_7_unused
  wire :ccx_aclk_out_7_unused
  wire :ccx_bclk_out_7_unused
  wire :pcx_mac7_scanin
  wire :pcx_mac7_scanout
  wire :arb_grant_l_a_unused, width: 4
  wire :arb_q0_holdbar_l_a_unused, width: 4
  wire :arb_qsel0_l_a_unused, width: 4
  wire :arb_qsel1_l_a_unused, width: 4
  wire :arb_shift_l_a_unused, width: 4
  wire :arb_grant_r_a_unused, width: 4
  wire :arb_q0_holdbar_r_a_unused, width: 4
  wire :arb_qsel0_r_a_unused, width: 4
  wire :arb_qsel1_r_a_unused, width: 4
  wire :arb_shift_r_a_unused, width: 4
  wire :scan_rep_out
  wire :pcx_rep_mac0_rep_out, width: 5
  wire :pcx_rep_mac1_rep_out, width: 5
  wire :pcx_rep_mac2_rep_out, width: 5
  wire :pcx_rep_mac3_rep_out, width: 5
  wire :pcx_rep_mac4_rep_out, width: 5
  wire :pcx_rep_mac5_rep_out, width: 5
  wire :pcx_rep_mac6_rep_out, width: 5
  wire :pcx_mac0_data_out_x_, width: 130
  wire :pcx_mac0_arb_grant_a
  wire :pcx_mac0_arb_qsel0_a
  wire :pcx_mac0_arb_qsel1_a
  wire :pcx_mac0_arb_q0_holdbar_a
  wire :pcx_mac0_arb_shift_a
  wire :pcx_mac0_tcu_pce_ov
  wire :pcx_mac0_ccx_aclk
  wire :pcx_mac0_ccx_bclk
  wire :pcx_mac0_tcu_scan_en
  wire :pcx_mac1_data_out_x_, width: 130
  wire :pcx_mac1_arb_grant_a
  wire :pcx_mac1_arb_qsel0_a
  wire :pcx_mac1_arb_qsel1_a
  wire :pcx_mac1_arb_q0_holdbar_a
  wire :pcx_mac1_arb_shift_a
  wire :pcx_mac1_tcu_pce_ov
  wire :pcx_mac1_ccx_aclk
  wire :pcx_mac1_ccx_bclk
  wire :pcx_mac1_tcu_scan_en
  wire :pcx_mac1_ccx_aclk_out
  wire :pcx_mac1_ccx_bclk_out
  wire :pcx_mac1_tcu_pce_ov_out
  wire :pcx_mac1_tcu_scan_en_out
  wire :pcx_mac2_data_out_x_, width: 130
  wire :pcx_mac2_arb_grant_a
  wire :pcx_mac2_arb_qsel0_a
  wire :pcx_mac2_arb_qsel1_a
  wire :pcx_mac2_arb_q0_holdbar_a
  wire :pcx_mac2_arb_shift_a
  wire :pcx_mac2_tcu_pce_ov
  wire :pcx_mac2_ccx_aclk
  wire :pcx_mac2_ccx_bclk
  wire :pcx_mac2_tcu_scan_en
  wire :pcx_mac2_ccx_aclk_out
  wire :pcx_mac2_ccx_bclk_out
  wire :pcx_mac2_tcu_pce_ov_out
  wire :pcx_mac2_tcu_scan_en_out
  wire :pcx_mac3_data_out_x_, width: 130
  wire :pcx_mac3_arb_grant_a
  wire :pcx_mac3_arb_qsel0_a
  wire :pcx_mac3_arb_qsel1_a
  wire :pcx_mac3_arb_q0_holdbar_a
  wire :pcx_mac3_arb_shift_a
  wire :pcx_mac3_ccx_aclk_out
  wire :pcx_mac3_ccx_bclk_out
  wire :pcx_mac3_tcu_pce_ov_out
  wire :pcx_mac3_tcu_scan_en_out
  wire :pcx_mac4_data_out_x_, width: 130
  wire :pcx_mac4_arb_grant_a
  wire :pcx_mac4_arb_qsel0_a
  wire :pcx_mac4_arb_qsel1_a
  wire :pcx_mac4_arb_q0_holdbar_a
  wire :pcx_mac4_arb_shift_a
  wire :pcx_mac4_tcu_pce_ov
  wire :pcx_mac4_ccx_aclk
  wire :pcx_mac4_ccx_bclk
  wire :pcx_mac4_tcu_scan_en
  wire :pcx_mac4_ccx_aclk_out
  wire :pcx_mac4_ccx_bclk_out
  wire :pcx_mac4_tcu_pce_ov_out
  wire :pcx_mac4_tcu_scan_en_out
  wire :pcx_mac5_data_out_x_, width: 130
  wire :pcx_mac5_arb_grant_a
  wire :pcx_mac5_arb_qsel0_a
  wire :pcx_mac5_arb_qsel1_a
  wire :pcx_mac5_arb_q0_holdbar_a
  wire :pcx_mac5_arb_shift_a
  wire :pcx_mac5_tcu_pce_ov
  wire :pcx_mac5_ccx_aclk
  wire :pcx_mac5_ccx_bclk
  wire :pcx_mac5_tcu_scan_en
  wire :pcx_mac5_ccx_aclk_out
  wire :pcx_mac5_ccx_bclk_out
  wire :pcx_mac5_tcu_pce_ov_out
  wire :pcx_mac5_tcu_scan_en_out
  wire :pcx_mac6_data_out_x_, width: 130
  wire :pcx_mac6_arb_grant_a
  wire :pcx_mac6_arb_qsel0_a
  wire :pcx_mac6_arb_qsel1_a
  wire :pcx_mac6_arb_q0_holdbar_a
  wire :pcx_mac6_arb_shift_a
  wire :pcx_mac6_tcu_pce_ov
  wire :pcx_mac6_ccx_aclk
  wire :pcx_mac6_ccx_bclk
  wire :pcx_mac6_tcu_scan_en
  wire :pcx_mac6_ccx_aclk_out
  wire :pcx_mac6_ccx_bclk_out
  wire :pcx_mac6_tcu_pce_ov_out
  wire :pcx_mac6_tcu_scan_en_out
  wire :pcx_mac7_data_out_x_, width: 130
  wire :pcx_mac7_arb_grant_a
  wire :pcx_mac7_arb_qsel0_a
  wire :pcx_mac7_arb_qsel1_a
  wire :pcx_mac7_arb_q0_holdbar_a
  wire :pcx_mac7_arb_shift_a
  wire :pcx_mac7_tcu_pce_ov
  wire :pcx_mac7_ccx_aclk
  wire :pcx_mac7_ccx_bclk
  wire :pcx_mac7_tcu_scan_en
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
  wire :arb_shift_r_a_rep_3_3
  wire :arb_qsel1_r_a_rep_0_0
  wire :arb_qsel1_r_a_rep_1_1
  wire :arb_qsel1_r_a_rep_3_3
  wire :arb_qsel0_r_a_rep_0_0
  wire :arb_qsel0_r_a_rep_1_1
  wire :arb_qsel0_r_a_rep_3_3
  wire :arb_q0_holdbar_r_a_rep_0_0
  wire :arb_q0_holdbar_r_a_rep_1_1
  wire :arb_q0_holdbar_r_a_rep_3_3
  wire :arb_grant_r_a_rep_0_0
  wire :arb_grant_r_a_rep_1_1
  wire :arb_grant_r_a_rep_3_3

  instance :pcx_rep, PcxRepDp
  port [:pcx_rep, :mac0_rep_out] => :pcx_rep_mac0_rep_out
  port [:pcx_rep, :mac1_rep_out] => :pcx_rep_mac1_rep_out
  port [:pcx_rep, :mac2_rep_out] => :pcx_rep_mac2_rep_out
  port [:pcx_rep, :mac3_rep_out] => :pcx_rep_mac3_rep_out
  port [:pcx_rep, :mac4_rep_out] => :pcx_rep_mac4_rep_out
  port [:pcx_rep, :mac5_rep_out] => :pcx_rep_mac5_rep_out
  port [:pcx_rep, :mac6_rep_out] => :pcx_rep_mac6_rep_out
  port [:pcx_rep, :scan_rep_out] => :scan_rep_out
  port :mac0_rep_in => [:pcx_rep, :mac0_rep_in]
  port :mac1_rep_in => [:pcx_rep, :mac1_rep_in]
  port :mac2_rep_in => [:pcx_rep, :mac2_rep_in]
  port :mac3_rep_in => [:pcx_rep, :mac3_rep_in]
  port :mac4_rep_in => [:pcx_rep, :mac4_rep_in]
  port :mac5_rep_in => [:pcx_rep, :mac5_rep_in]
  port :mac6_rep_in => [:pcx_rep, :mac6_rep_in]
  port :scan_rep_in => [:pcx_rep, :scan_rep_in]

  instance :pcx_mac0, PcxMclDp
  port [:pcx_mac0, :data_out_x_] => :pcx_mac0_data_out_x_
  port :pcx_mac0_arb_grant_a => [:pcx_mac0, :arb_grant_a]
  port :pcx_mac0_arb_qsel0_a => [:pcx_mac0, :arb_qsel0_a]
  port :pcx_mac0_arb_qsel1_a => [:pcx_mac0, :arb_qsel1_a]
  port :pcx_mac0_arb_q0_holdbar_a => [:pcx_mac0, :arb_q0_holdbar_a]
  port :pcx_mac0_arb_shift_a => [:pcx_mac0, :arb_shift_a]
  port :spc0_pcx_data_a => [:pcx_mac0, :src_pcx_data_a]
  port :col1_data_x_ => [:pcx_mac0, :data_crit_x_]
  port :all_ones => [:pcx_mac0, :data_ncrit_x_]
  port :l2clk => [:pcx_mac0, :l2clk]
  port :pcx_mac0_scanin => [:pcx_mac0, :scan_in]
  port :pcx_mac0_tcu_pce_ov => [:pcx_mac0, :tcu_pce_ov]
  port :pcx_mac0_ccx_aclk => [:pcx_mac0, :ccx_aclk]
  port :pcx_mac0_ccx_bclk => [:pcx_mac0, :ccx_bclk]
  port :pcx_mac0_tcu_scan_en => [:pcx_mac0, :tcu_scan_en]
  port [:pcx_mac0, :scan_out] => :pcx_mac0_scanout
  port [:pcx_mac0, :ccx_aclk_out] => :ccx_aclk_out_0_unused
  port [:pcx_mac0, :ccx_bclk_out] => :ccx_bclk_out_0_unused
  port [:pcx_mac0, :tcu_pce_ov_out] => :tcu_pce_ov_out_0_unused
  port [:pcx_mac0, :tcu_scan_en_out] => :tcu_scan_en_out_0_unused

  instance :pcx_mac1, PcxMbrDp
  port [:pcx_mac1, :data_out_x_] => :pcx_mac1_data_out_x_
  port :pcx_mac1_arb_grant_a => [:pcx_mac1, :arb_grant_a]
  port :pcx_mac1_arb_qsel0_a => [:pcx_mac1, :arb_qsel0_a]
  port :pcx_mac1_arb_qsel1_a => [:pcx_mac1, :arb_qsel1_a]
  port :pcx_mac1_arb_q0_holdbar_a => [:pcx_mac1, :arb_q0_holdbar_a]
  port :pcx_mac1_arb_shift_a => [:pcx_mac1, :arb_shift_a]
  port :spc2_pcx_data_a => [:pcx_mac1, :src_pcx_data_a]
  port :col2_data_x_ => [:pcx_mac1, :data_prev_x_]
  port :l2clk => [:pcx_mac1, :l2clk]
  port :pcx_mac1_scanin => [:pcx_mac1, :scan_in]
  port :pcx_mac1_tcu_pce_ov => [:pcx_mac1, :tcu_pce_ov]
  port :pcx_mac1_ccx_aclk => [:pcx_mac1, :ccx_aclk]
  port :pcx_mac1_ccx_bclk => [:pcx_mac1, :ccx_bclk]
  port :pcx_mac1_tcu_scan_en => [:pcx_mac1, :tcu_scan_en]
  port [:pcx_mac1, :scan_out] => :pcx_mac1_scanout
  port [:pcx_mac1, :ccx_aclk_out] => :pcx_mac1_ccx_aclk_out
  port [:pcx_mac1, :ccx_bclk_out] => :pcx_mac1_ccx_bclk_out
  port [:pcx_mac1, :tcu_pce_ov_out] => :pcx_mac1_tcu_pce_ov_out
  port [:pcx_mac1, :tcu_scan_en_out] => :pcx_mac1_tcu_scan_en_out

  instance :pcx_mac2, PcxMbrDp
  port [:pcx_mac2, :data_out_x_] => :pcx_mac2_data_out_x_
  port :pcx_mac2_arb_grant_a => [:pcx_mac2, :arb_grant_a]
  port :pcx_mac2_arb_qsel0_a => [:pcx_mac2, :arb_qsel0_a]
  port :pcx_mac2_arb_qsel1_a => [:pcx_mac2, :arb_qsel1_a]
  port :pcx_mac2_arb_q0_holdbar_a => [:pcx_mac2, :arb_q0_holdbar_a]
  port :pcx_mac2_arb_shift_a => [:pcx_mac2, :arb_shift_a]
  port :spc1_pcx_data_a => [:pcx_mac2, :src_pcx_data_a]
  port :col3_data_x_ => [:pcx_mac2, :data_prev_x_]
  port :l2clk => [:pcx_mac2, :l2clk]
  port :pcx_mac2_scanin => [:pcx_mac2, :scan_in]
  port :pcx_mac2_tcu_pce_ov => [:pcx_mac2, :tcu_pce_ov]
  port :pcx_mac2_ccx_aclk => [:pcx_mac2, :ccx_aclk]
  port :pcx_mac2_ccx_bclk => [:pcx_mac2, :ccx_bclk]
  port :pcx_mac2_tcu_scan_en => [:pcx_mac2, :tcu_scan_en]
  port [:pcx_mac2, :scan_out] => :pcx_mac2_scanout
  port [:pcx_mac2, :ccx_aclk_out] => :pcx_mac2_ccx_aclk_out
  port [:pcx_mac2, :ccx_bclk_out] => :pcx_mac2_ccx_bclk_out
  port [:pcx_mac2, :tcu_pce_ov_out] => :pcx_mac2_tcu_pce_ov_out
  port [:pcx_mac2, :tcu_scan_en_out] => :pcx_mac2_tcu_scan_en_out

  instance :pcx_mac3, PcxMbrDp
  port [:pcx_mac3, :data_out_x_] => :pcx_mac3_data_out_x_
  port :pcx_mac3_arb_grant_a => [:pcx_mac3, :arb_grant_a]
  port :pcx_mac3_arb_qsel0_a => [:pcx_mac3, :arb_qsel0_a]
  port :pcx_mac3_arb_qsel1_a => [:pcx_mac3, :arb_qsel1_a]
  port :pcx_mac3_arb_q0_holdbar_a => [:pcx_mac3, :arb_q0_holdbar_a]
  port :pcx_mac3_arb_shift_a => [:pcx_mac3, :arb_shift_a]
  port :spc3_pcx_data_a => [:pcx_mac3, :src_pcx_data_a]
  port :col4_data_x_ => [:pcx_mac3, :data_prev_x_]
  port :l2clk => [:pcx_mac3, :l2clk]
  port :pcx_mac3_scanin => [:pcx_mac3, :scan_in]
  port :tcu_pce_ov => [:pcx_mac3, :tcu_pce_ov]
  port :ccx_aclk => [:pcx_mac3, :ccx_aclk]
  port :ccx_bclk => [:pcx_mac3, :ccx_bclk]
  port :tcu_scan_en => [:pcx_mac3, :tcu_scan_en]
  port [:pcx_mac3, :scan_out] => :pcx_mac3_scanout
  port [:pcx_mac3, :ccx_aclk_out] => :pcx_mac3_ccx_aclk_out
  port [:pcx_mac3, :ccx_bclk_out] => :pcx_mac3_ccx_bclk_out
  port [:pcx_mac3, :tcu_pce_ov_out] => :pcx_mac3_tcu_pce_ov_out
  port [:pcx_mac3, :tcu_scan_en_out] => :pcx_mac3_tcu_scan_en_out

  instance :pcx_mac4, PcxMbrDp
  port [:pcx_mac4, :data_out_x_] => :pcx_mac4_data_out_x_
  port :pcx_mac4_arb_grant_a => [:pcx_mac4, :arb_grant_a]
  port :pcx_mac4_arb_qsel0_a => [:pcx_mac4, :arb_qsel0_a]
  port :pcx_mac4_arb_qsel1_a => [:pcx_mac4, :arb_qsel1_a]
  port :pcx_mac4_arb_q0_holdbar_a => [:pcx_mac4, :arb_q0_holdbar_a]
  port :pcx_mac4_arb_shift_a => [:pcx_mac4, :arb_shift_a]
  port :spc5_pcx_data_a => [:pcx_mac4, :src_pcx_data_a]
  port :col5_data_x_ => [:pcx_mac4, :data_prev_x_]
  port :l2clk => [:pcx_mac4, :l2clk]
  port :pcx_mac4_scanin => [:pcx_mac4, :scan_in]
  port :pcx_mac4_tcu_pce_ov => [:pcx_mac4, :tcu_pce_ov]
  port :pcx_mac4_ccx_aclk => [:pcx_mac4, :ccx_aclk]
  port :pcx_mac4_ccx_bclk => [:pcx_mac4, :ccx_bclk]
  port :pcx_mac4_tcu_scan_en => [:pcx_mac4, :tcu_scan_en]
  port [:pcx_mac4, :scan_out] => :pcx_mac4_scanout
  port [:pcx_mac4, :ccx_aclk_out] => :pcx_mac4_ccx_aclk_out
  port [:pcx_mac4, :ccx_bclk_out] => :pcx_mac4_ccx_bclk_out
  port [:pcx_mac4, :tcu_pce_ov_out] => :pcx_mac4_tcu_pce_ov_out
  port [:pcx_mac4, :tcu_scan_en_out] => :pcx_mac4_tcu_scan_en_out

  instance :pcx_mac5, PcxMbrDp
  port [:pcx_mac5, :data_out_x_] => :pcx_mac5_data_out_x_
  port :pcx_mac5_arb_grant_a => [:pcx_mac5, :arb_grant_a]
  port :pcx_mac5_arb_qsel0_a => [:pcx_mac5, :arb_qsel0_a]
  port :pcx_mac5_arb_qsel1_a => [:pcx_mac5, :arb_qsel1_a]
  port :pcx_mac5_arb_q0_holdbar_a => [:pcx_mac5, :arb_q0_holdbar_a]
  port :pcx_mac5_arb_shift_a => [:pcx_mac5, :arb_shift_a]
  port :spc7_pcx_data_a => [:pcx_mac5, :src_pcx_data_a]
  port :col6_data_x_ => [:pcx_mac5, :data_prev_x_]
  port :l2clk => [:pcx_mac5, :l2clk]
  port :pcx_mac5_scanin => [:pcx_mac5, :scan_in]
  port :pcx_mac5_tcu_pce_ov => [:pcx_mac5, :tcu_pce_ov]
  port :pcx_mac5_ccx_aclk => [:pcx_mac5, :ccx_aclk]
  port :pcx_mac5_ccx_bclk => [:pcx_mac5, :ccx_bclk]
  port :pcx_mac5_tcu_scan_en => [:pcx_mac5, :tcu_scan_en]
  port [:pcx_mac5, :scan_out] => :pcx_mac5_scanout
  port [:pcx_mac5, :ccx_aclk_out] => :pcx_mac5_ccx_aclk_out
  port [:pcx_mac5, :ccx_bclk_out] => :pcx_mac5_ccx_bclk_out
  port [:pcx_mac5, :tcu_pce_ov_out] => :pcx_mac5_tcu_pce_ov_out
  port [:pcx_mac5, :tcu_scan_en_out] => :pcx_mac5_tcu_scan_en_out

  instance :pcx_mac6, PcxMbrDp
  port [:pcx_mac6, :data_out_x_] => :pcx_mac6_data_out_x_
  port :pcx_mac6_arb_grant_a => [:pcx_mac6, :arb_grant_a]
  port :pcx_mac6_arb_qsel0_a => [:pcx_mac6, :arb_qsel0_a]
  port :pcx_mac6_arb_qsel1_a => [:pcx_mac6, :arb_qsel1_a]
  port :pcx_mac6_arb_q0_holdbar_a => [:pcx_mac6, :arb_q0_holdbar_a]
  port :pcx_mac6_arb_shift_a => [:pcx_mac6, :arb_shift_a]
  port :spc4_pcx_data_a => [:pcx_mac6, :src_pcx_data_a]
  port :col7_data_x_ => [:pcx_mac6, :data_prev_x_]
  port :l2clk => [:pcx_mac6, :l2clk]
  port :pcx_mac6_scanin => [:pcx_mac6, :scan_in]
  port :pcx_mac6_tcu_pce_ov => [:pcx_mac6, :tcu_pce_ov]
  port :pcx_mac6_ccx_aclk => [:pcx_mac6, :ccx_aclk]
  port :pcx_mac6_ccx_bclk => [:pcx_mac6, :ccx_bclk]
  port :pcx_mac6_tcu_scan_en => [:pcx_mac6, :tcu_scan_en]
  port [:pcx_mac6, :scan_out] => :pcx_mac6_scanout
  port [:pcx_mac6, :ccx_aclk_out] => :pcx_mac6_ccx_aclk_out
  port [:pcx_mac6, :ccx_bclk_out] => :pcx_mac6_ccx_bclk_out
  port [:pcx_mac6, :tcu_pce_ov_out] => :pcx_mac6_tcu_pce_ov_out
  port [:pcx_mac6, :tcu_scan_en_out] => :pcx_mac6_tcu_scan_en_out

  instance :pcx_mac7, PcxMarDp
  port [:pcx_mac7, :data_out_x_] => :pcx_mac7_data_out_x_
  port :pcx_mac7_arb_grant_a => [:pcx_mac7, :arb_grant_a]
  port :pcx_mac7_arb_qsel0_a => [:pcx_mac7, :arb_qsel0_a]
  port :pcx_mac7_arb_qsel1_a => [:pcx_mac7, :arb_qsel1_a]
  port :pcx_mac7_arb_q0_holdbar_a => [:pcx_mac7, :arb_q0_holdbar_a]
  port :pcx_mac7_arb_shift_a => [:pcx_mac7, :arb_shift_a]
  port :spc6_pcx_data_a => [:pcx_mac7, :src_pcx_data_a]
  port :l2clk => [:pcx_mac7, :l2clk]
  port :pcx_mac7_scanin => [:pcx_mac7, :scan_in]
  port :pcx_mac7_tcu_pce_ov => [:pcx_mac7, :tcu_pce_ov]
  port :pcx_mac7_ccx_aclk => [:pcx_mac7, :ccx_aclk]
  port :pcx_mac7_ccx_bclk => [:pcx_mac7, :ccx_bclk]
  port :pcx_mac7_tcu_scan_en => [:pcx_mac7, :tcu_scan_en]
  port [:pcx_mac7, :scan_out] => :pcx_mac7_scanout
  port [:pcx_mac7, :ccx_aclk_out] => :ccx_aclk_out_7_unused
  port [:pcx_mac7, :ccx_bclk_out] => :ccx_bclk_out_7_unused
  port [:pcx_mac7, :tcu_pce_ov_out] => :tcu_pce_ov_out_7_unused
  port [:pcx_mac7, :tcu_scan_en_out] => :tcu_scan_en_out_7_unused

  behavior do
    all_ones <= lit(0x3ffffffffffffffffffffffffffffffff, width: 130)
    mac0_rep_in <= cat(
      arb_grant_l_a[0], arb_qsel0_l_a[0], arb_qsel1_l_a[0], arb_shift_l_a[0], arb_q0_holdbar_l_a[0]
    )
    mac1_rep_in <= cat(
      arb_grant_l_a[2], arb_q0_holdbar_l_a[2], arb_qsel0_l_a[2], arb_qsel1_l_a[2], arb_shift_l_a[2]
    )
    mac2_rep_in <= cat(
      arb_grant_l_a[1], arb_q0_holdbar_l_a[1], arb_qsel0_l_a[1], arb_qsel1_l_a[1], arb_shift_l_a[1]
    )
    mac3_rep_in <= cat(
      arb_grant_l_a[3], arb_q0_holdbar_l_a[3], arb_qsel0_l_a[3], arb_qsel1_l_a[3], arb_shift_l_a[3]
    )
    mac4_rep_in <= cat(
      arb_grant_r_a[5], arb_q0_holdbar_r_a[5], arb_qsel0_r_a[5], arb_qsel1_r_a[5], arb_shift_r_a[5]
    )
    mac5_rep_in <= cat(
      arb_grant_r_a[7], arb_q0_holdbar_r_a[7], arb_qsel0_r_a[7], arb_qsel1_r_a[7], arb_shift_r_a[7]
    )
    mac6_rep_in <= cat(
      arb_grant_r_a[4], arb_q0_holdbar_r_a[4], arb_qsel0_r_a[4], arb_qsel1_r_a[4], arb_shift_r_a[4]
    )
    scan_rep_in <= scan_in
    arb_grant_l_a_unused <= arb_grant_l_a[7..4]
    arb_q0_holdbar_l_a_unused <= arb_q0_holdbar_l_a[7..4]
    arb_qsel0_l_a_unused <= arb_qsel0_l_a[7..4]
    arb_qsel1_l_a_unused <= arb_qsel1_l_a[7..4]
    arb_shift_l_a_unused <= arb_shift_l_a[7..4]
    arb_grant_r_a_unused <= arb_grant_r_a[3..0]
    arb_q0_holdbar_r_a_unused <= arb_q0_holdbar_r_a[3..0]
    arb_qsel0_r_a_unused <= arb_qsel0_r_a[3..0]
    arb_qsel1_r_a_unused <= arb_qsel1_r_a[3..0]
    arb_shift_r_a_unused <= arb_shift_r_a[3..0]
    pcx_mac0_scanin <= scan_rep_out
    pcx_mac1_scanin <= pcx_mac0_scanout
    pcx_mac2_scanin <= pcx_mac1_scanout
    pcx_mac3_scanin <= pcx_mac2_scanout
    pcx_mac4_scanin <= pcx_mac3_scanout
    pcx_mac5_scanin <= pcx_mac4_scanout
    pcx_mac6_scanin <= pcx_mac5_scanout
    pcx_mac7_scanin <= pcx_mac6_scanout
    scan_out <= pcx_mac7_scanout
    mac0_rep_out <= pcx_rep_mac0_rep_out
    mac1_rep_out <= pcx_rep_mac1_rep_out
    mac2_rep_out <= pcx_rep_mac2_rep_out
    mac3_rep_out <= pcx_rep_mac3_rep_out
    mac4_rep_out <= pcx_rep_mac4_rep_out
    mac5_rep_out <= pcx_rep_mac5_rep_out
    mac6_rep_out <= pcx_rep_mac6_rep_out
    pcx_scache_data_x_ <= pcx_mac0_data_out_x_
    pcx_mac0_arb_grant_a <= arb_grant_l_a_rep_0_0
    pcx_mac0_arb_qsel0_a <= arb_qsel0_l_a_rep_0_0
    pcx_mac0_arb_qsel1_a <= arb_qsel1_l_a_rep_0_0
    pcx_mac0_arb_q0_holdbar_a <= arb_q0_holdbar_l_a_rep_0_0
    pcx_mac0_arb_shift_a <= arb_shift_l_a_rep_0_0
    pcx_mac0_tcu_pce_ov <= pcx_mac1_tcu_pce_ov_out
    pcx_mac0_ccx_aclk <= pcx_mac1_ccx_aclk_out
    pcx_mac0_ccx_bclk <= pcx_mac1_ccx_bclk_out
    pcx_mac0_tcu_scan_en <= pcx_mac1_tcu_scan_en_out
    col1_data_x_ <= pcx_mac1_data_out_x_
    pcx_mac1_arb_grant_a <= arb_grant_l_a_rep_2_2
    pcx_mac1_arb_qsel0_a <= arb_qsel0_l_a_rep_2_2
    pcx_mac1_arb_qsel1_a <= arb_qsel1_l_a_rep_2_2
    pcx_mac1_arb_q0_holdbar_a <= arb_q0_holdbar_l_a_rep_2_2
    pcx_mac1_arb_shift_a <= arb_shift_l_a_rep_2_2
    pcx_mac1_tcu_pce_ov <= pcx_mac2_tcu_pce_ov_out
    pcx_mac1_ccx_aclk <= pcx_mac2_ccx_aclk_out
    pcx_mac1_ccx_bclk <= pcx_mac2_ccx_bclk_out
    pcx_mac1_tcu_scan_en <= pcx_mac2_tcu_scan_en_out
    col2_data_x_ <= pcx_mac2_data_out_x_
    pcx_mac2_arb_grant_a <= arb_grant_l_a_rep_1_1
    pcx_mac2_arb_qsel0_a <= arb_qsel0_l_a_rep_1_1
    pcx_mac2_arb_qsel1_a <= arb_qsel1_l_a_rep_1_1
    pcx_mac2_arb_q0_holdbar_a <= arb_q0_holdbar_l_a_rep_1_1
    pcx_mac2_arb_shift_a <= arb_shift_l_a_rep_1_1
    pcx_mac2_tcu_pce_ov <= pcx_mac3_tcu_pce_ov_out
    pcx_mac2_ccx_aclk <= pcx_mac3_ccx_aclk_out
    pcx_mac2_ccx_bclk <= pcx_mac3_ccx_bclk_out
    pcx_mac2_tcu_scan_en <= pcx_mac3_tcu_scan_en_out
    col3_data_x_ <= pcx_mac3_data_out_x_
    pcx_mac3_arb_grant_a <= arb_grant_l_a_rep_3_3
    pcx_mac3_arb_qsel0_a <= arb_qsel0_l_a_rep_3_3
    pcx_mac3_arb_qsel1_a <= arb_qsel1_l_a_rep_3_3
    pcx_mac3_arb_q0_holdbar_a <= arb_q0_holdbar_l_a_rep_3_3
    pcx_mac3_arb_shift_a <= arb_shift_l_a_rep_3_3
    col4_data_x_ <= pcx_mac4_data_out_x_
    pcx_mac4_arb_grant_a <= arb_grant_r_a_rep_1_1
    pcx_mac4_arb_qsel0_a <= arb_qsel0_r_a_rep_1_1
    pcx_mac4_arb_qsel1_a <= arb_qsel1_r_a_rep_1_1
    pcx_mac4_arb_q0_holdbar_a <= arb_q0_holdbar_r_a_rep_1_1
    pcx_mac4_arb_shift_a <= arb_shift_r_a_rep_1_1
    pcx_mac4_tcu_pce_ov <= pcx_mac3_tcu_pce_ov_out
    pcx_mac4_ccx_aclk <= pcx_mac3_ccx_aclk_out
    pcx_mac4_ccx_bclk <= pcx_mac3_ccx_bclk_out
    pcx_mac4_tcu_scan_en <= pcx_mac3_tcu_scan_en_out
    col5_data_x_ <= pcx_mac5_data_out_x_
    pcx_mac5_arb_grant_a <= arb_grant_r_a_rep_3_3
    pcx_mac5_arb_qsel0_a <= arb_qsel0_r_a_rep_3_3
    pcx_mac5_arb_qsel1_a <= arb_qsel1_r_a_rep_3_3
    pcx_mac5_arb_q0_holdbar_a <= arb_q0_holdbar_r_a_rep_3_3
    pcx_mac5_arb_shift_a <= arb_shift_r_a_rep_3_3
    pcx_mac5_tcu_pce_ov <= pcx_mac4_tcu_pce_ov_out
    pcx_mac5_ccx_aclk <= pcx_mac4_ccx_aclk_out
    pcx_mac5_ccx_bclk <= pcx_mac4_ccx_bclk_out
    pcx_mac5_tcu_scan_en <= pcx_mac4_tcu_scan_en_out
    col6_data_x_ <= pcx_mac6_data_out_x_
    pcx_mac6_arb_grant_a <= arb_grant_r_a_rep_0_0
    pcx_mac6_arb_qsel0_a <= arb_qsel0_r_a_rep_0_0
    pcx_mac6_arb_qsel1_a <= arb_qsel1_r_a_rep_0_0
    pcx_mac6_arb_q0_holdbar_a <= arb_q0_holdbar_r_a_rep_0_0
    pcx_mac6_arb_shift_a <= arb_shift_r_a_rep_0_0
    pcx_mac6_tcu_pce_ov <= pcx_mac5_tcu_pce_ov_out
    pcx_mac6_ccx_aclk <= pcx_mac5_ccx_aclk_out
    pcx_mac6_ccx_bclk <= pcx_mac5_ccx_bclk_out
    pcx_mac6_tcu_scan_en <= pcx_mac5_tcu_scan_en_out
    col7_data_x_ <= pcx_mac7_data_out_x_
    pcx_mac7_arb_grant_a <= arb_grant_r_a[6]
    pcx_mac7_arb_qsel0_a <= arb_qsel0_r_a[6]
    pcx_mac7_arb_qsel1_a <= arb_qsel1_r_a[6]
    pcx_mac7_arb_q0_holdbar_a <= arb_q0_holdbar_r_a[6]
    pcx_mac7_arb_shift_a <= arb_shift_r_a[6]
    pcx_mac7_tcu_pce_ov <= pcx_mac6_tcu_pce_ov_out
    pcx_mac7_ccx_aclk <= pcx_mac6_ccx_aclk_out
    pcx_mac7_ccx_bclk <= pcx_mac6_ccx_bclk_out
    pcx_mac7_tcu_scan_en <= pcx_mac6_tcu_scan_en_out
    arb_q0_holdbar_l_a_rep_0_0 <= mac0_rep_out[0]
    arb_q0_holdbar_l_a_rep_1_1 <= mac2_rep_out[3]
    arb_q0_holdbar_l_a_rep_2_2 <= mac1_rep_out[3]
    arb_q0_holdbar_l_a_rep_3_3 <= mac3_rep_out[3]
    arb_q0_holdbar_l_a_rep <= cat(
      arb_q0_holdbar_l_a_rep_3_3, arb_q0_holdbar_l_a_rep_2_2, arb_q0_holdbar_l_a_rep_1_1,
      arb_q0_holdbar_l_a_rep_0_0
    )
    arb_shift_l_a_rep_0_0 <= mac0_rep_out[1]
    arb_shift_l_a_rep_1_1 <= mac2_rep_out[0]
    arb_shift_l_a_rep_2_2 <= mac1_rep_out[0]
    arb_shift_l_a_rep_3_3 <= mac3_rep_out[0]
    arb_shift_l_a_rep <= cat(arb_shift_l_a_rep_3_3, arb_shift_l_a_rep_2_2, arb_shift_l_a_rep_1_1, arb_shift_l_a_rep_0_0)
    arb_qsel1_l_a_rep_0_0 <= mac0_rep_out[2]
    arb_qsel1_l_a_rep_1_1 <= mac2_rep_out[1]
    arb_qsel1_l_a_rep_2_2 <= mac1_rep_out[1]
    arb_qsel1_l_a_rep_3_3 <= mac3_rep_out[1]
    arb_qsel1_l_a_rep <= cat(arb_qsel1_l_a_rep_3_3, arb_qsel1_l_a_rep_2_2, arb_qsel1_l_a_rep_1_1, arb_qsel1_l_a_rep_0_0)
    arb_qsel0_l_a_rep_0_0 <= mac0_rep_out[3]
    arb_qsel0_l_a_rep_1_1 <= mac2_rep_out[2]
    arb_qsel0_l_a_rep_2_2 <= mac1_rep_out[2]
    arb_qsel0_l_a_rep_3_3 <= mac3_rep_out[2]
    arb_qsel0_l_a_rep <= cat(arb_qsel0_l_a_rep_3_3, arb_qsel0_l_a_rep_2_2, arb_qsel0_l_a_rep_1_1, arb_qsel0_l_a_rep_0_0)
    arb_grant_l_a_rep_0_0 <= mac0_rep_out[4]
    arb_grant_l_a_rep_1_1 <= mac2_rep_out[4]
    arb_grant_l_a_rep_2_2 <= mac1_rep_out[4]
    arb_grant_l_a_rep_3_3 <= mac3_rep_out[4]
    arb_grant_l_a_rep <= cat(arb_grant_l_a_rep_3_3, arb_grant_l_a_rep_2_2, arb_grant_l_a_rep_1_1, arb_grant_l_a_rep_0_0)
    arb_shift_r_a_rep_0_0 <= mac6_rep_out[0]
    arb_shift_r_a_rep_1_1 <= mac4_rep_out[0]
    arb_shift_r_a_rep_3_3 <= mac5_rep_out[0]
    arb_shift_r_a_rep <= cat(arb_shift_r_a_rep_3_3, lit(0, width: 1), arb_shift_r_a_rep_1_1, arb_shift_r_a_rep_0_0)
    arb_qsel1_r_a_rep_0_0 <= mac6_rep_out[1]
    arb_qsel1_r_a_rep_1_1 <= mac4_rep_out[1]
    arb_qsel1_r_a_rep_3_3 <= mac5_rep_out[1]
    arb_qsel1_r_a_rep <= cat(arb_qsel1_r_a_rep_3_3, lit(0, width: 1), arb_qsel1_r_a_rep_1_1, arb_qsel1_r_a_rep_0_0)
    arb_qsel0_r_a_rep_0_0 <= mac6_rep_out[2]
    arb_qsel0_r_a_rep_1_1 <= mac4_rep_out[2]
    arb_qsel0_r_a_rep_3_3 <= mac5_rep_out[2]
    arb_qsel0_r_a_rep <= cat(arb_qsel0_r_a_rep_3_3, lit(0, width: 1), arb_qsel0_r_a_rep_1_1, arb_qsel0_r_a_rep_0_0)
    arb_q0_holdbar_r_a_rep_0_0 <= mac6_rep_out[3]
    arb_q0_holdbar_r_a_rep_1_1 <= mac4_rep_out[3]
    arb_q0_holdbar_r_a_rep_3_3 <= mac5_rep_out[3]
    arb_q0_holdbar_r_a_rep <= cat(
      arb_q0_holdbar_r_a_rep_3_3, lit(0, width: 1), arb_q0_holdbar_r_a_rep_1_1,
      arb_q0_holdbar_r_a_rep_0_0
    )
    arb_grant_r_a_rep_0_0 <= mac6_rep_out[4]
    arb_grant_r_a_rep_1_1 <= mac4_rep_out[4]
    arb_grant_r_a_rep_3_3 <= mac5_rep_out[4]
    arb_grant_r_a_rep <= cat(arb_grant_r_a_rep_3_3, lit(0, width: 1), arb_grant_r_a_rep_1_1, arb_grant_r_a_rep_0_0)
    ccx_aclk_out <= cat(
      pcx_mac6_ccx_aclk_out, pcx_mac5_ccx_aclk_out, pcx_mac4_ccx_aclk_out, pcx_mac3_ccx_aclk_out,
      pcx_mac2_ccx_aclk_out, pcx_mac1_ccx_aclk_out
    )
    ccx_bclk_out <= cat(
      pcx_mac6_ccx_bclk_out, pcx_mac5_ccx_bclk_out, pcx_mac4_ccx_bclk_out, pcx_mac3_ccx_bclk_out,
      pcx_mac2_ccx_bclk_out, pcx_mac1_ccx_bclk_out
    )
    tcu_pce_ov_out <= cat(
      pcx_mac6_tcu_pce_ov_out, pcx_mac5_tcu_pce_ov_out, pcx_mac4_tcu_pce_ov_out,
      pcx_mac3_tcu_pce_ov_out, pcx_mac2_tcu_pce_ov_out, pcx_mac1_tcu_pce_ov_out
    )
    tcu_scan_en_out <= cat(
      pcx_mac6_tcu_scan_en_out, pcx_mac5_tcu_scan_en_out, pcx_mac4_tcu_scan_en_out,
      pcx_mac3_tcu_scan_en_out, pcx_mac2_tcu_scan_en_out, pcx_mac1_tcu_scan_en_out
    )
  end
end
