# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_dp_halfarray.v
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

# design/sys/iop/ccx/rtl/cpx_dp_halfarray.v:40 (fixed configuration)
class CpxDpHalfarray < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_dp_halfarray"
  end

  output :cpx_spc6_data_cx_l, width: 145
  output :cpx_spc4_data_cx_l, width: 145
  output :cpx_spc2_data_cx_l, width: 145
  output :cpx_spc0_data_cx_l, width: 145
  output :scan_out
  input :shiftenable
  input :scache3_cpx_data_ca, width: 145
  input :scache2_cpx_data_ca, width: 145
  input :scache1_cpx_data_ca, width: 145
  input :scache0_cpx_data_ca, width: 145
  input :rclk
  input :io_cpx_data_ca, width: 145
  input :fp_cpx_data_ca, width: 145
  input :arbcp6_cpxdp_shift_cx, width: 6
  input :arbcp6_cpxdp_qsel1_ca, width: 6
  input :arbcp6_cpxdp_qsel0_ca, width: 6
  input :arbcp6_cpxdp_q0_hold_ca, width: 6
  input :arbcp6_cpxdp_grant_ca, width: 6
  input :arbcp4_cpxdp_shift_cx, width: 6
  input :arbcp4_cpxdp_qsel1_ca, width: 6
  input :arbcp4_cpxdp_qsel0_ca, width: 6
  input :arbcp4_cpxdp_q0_hold_ca, width: 6
  input :arbcp4_cpxdp_grant_ca, width: 6
  input :arbcp2_cpxdp_shift_cx, width: 6
  input :arbcp2_cpxdp_qsel1_ca, width: 6
  input :arbcp2_cpxdp_qsel0_ca, width: 6
  input :arbcp2_cpxdp_q0_hold_ca, width: 6
  input :arbcp2_cpxdp_grant_ca, width: 6
  input :arbcp0_cpxdp_shift_cx, width: 6
  input :arbcp0_cpxdp_qsel1_ca, width: 6
  input :arbcp0_cpxdp_qsel0_ca, width: 6
  input :arbcp0_cpxdp_q0_hold_ca, width: 6
  input :arbcp0_cpxdp_grant_ca, width: 6
  input :scan_in

  wire :cpx_dp0_cpx_spc0_data_cx_l, width: 145
  wire :cpx_dp0_scan_in, width: 8
  wire :cpx_dp2_cpx_spc2_data_cx_l, width: 145
  wire :cpx_dp2_scan_in, width: 8
  wire :cpx_dp4_cpx_spc4_data_cx_l, width: 145
  wire :cpx_dp4_scan_in, width: 8
  wire :cpx_dp6_cpx_spc6_data_cx_l, width: 145
  wire :cpx_dp6_scan_in, width: 8

  instance :cpx_dp0, CpxDp0
  port [:cpx_dp0, :cpx_spc0_data_cx_l] => :cpx_dp0_cpx_spc0_data_cx_l
  port :shiftenable => [:cpx_dp0, :shiftenable]
  port :cpx_dp0_scan_in => [:cpx_dp0, :scan_in]
  port :rclk => [:cpx_dp0, :rclk]
  port :arbcp0_cpxdp_shift_cx => [:cpx_dp0, :arbcp0_cpxdp_shift_cx]
  port :arbcp0_cpxdp_qsel1_ca => [:cpx_dp0, :arbcp0_cpxdp_qsel1_ca]
  port :arbcp0_cpxdp_qsel0_ca => [:cpx_dp0, :arbcp0_cpxdp_qsel0_ca]
  port :arbcp0_cpxdp_q0_hold_ca => [:cpx_dp0, :arbcp0_cpxdp_q0_hold_ca]
  port :arbcp0_cpxdp_grant_ca => [:cpx_dp0, :arbcp0_cpxdp_grant_ca]
  port :scache0_cpx_data_ca => [:cpx_dp0, :scache0_cpx_data_ca]
  port :scache1_cpx_data_ca => [:cpx_dp0, :scache1_cpx_data_ca]
  port :scache2_cpx_data_ca => [:cpx_dp0, :scache2_cpx_data_ca]
  port :scache3_cpx_data_ca => [:cpx_dp0, :scache3_cpx_data_ca]
  port :io_cpx_data_ca => [:cpx_dp0, :io_cpx_data_ca]
  port :fp_cpx_data_ca => [:cpx_dp0, :fp_cpx_data_ca]

  instance :cpx_dp2, CpxDp2
  port [:cpx_dp2, :cpx_spc2_data_cx_l] => :cpx_dp2_cpx_spc2_data_cx_l
  port :shiftenable => [:cpx_dp2, :shiftenable]
  port :cpx_dp2_scan_in => [:cpx_dp2, :scan_in]
  port :rclk => [:cpx_dp2, :rclk]
  port :arbcp2_cpxdp_shift_cx => [:cpx_dp2, :arbcp2_cpxdp_shift_cx]
  port :arbcp2_cpxdp_qsel1_ca => [:cpx_dp2, :arbcp2_cpxdp_qsel1_ca]
  port :arbcp2_cpxdp_qsel0_ca => [:cpx_dp2, :arbcp2_cpxdp_qsel0_ca]
  port :arbcp2_cpxdp_q0_hold_ca => [:cpx_dp2, :arbcp2_cpxdp_q0_hold_ca]
  port :arbcp2_cpxdp_grant_ca => [:cpx_dp2, :arbcp2_cpxdp_grant_ca]
  port :scache0_cpx_data_ca => [:cpx_dp2, :scache0_cpx_data_ca]
  port :scache1_cpx_data_ca => [:cpx_dp2, :scache1_cpx_data_ca]
  port :scache2_cpx_data_ca => [:cpx_dp2, :scache2_cpx_data_ca]
  port :scache3_cpx_data_ca => [:cpx_dp2, :scache3_cpx_data_ca]
  port :io_cpx_data_ca => [:cpx_dp2, :io_cpx_data_ca]
  port :fp_cpx_data_ca => [:cpx_dp2, :fp_cpx_data_ca]

  instance :cpx_dp4, CpxDp4
  port [:cpx_dp4, :cpx_spc4_data_cx_l] => :cpx_dp4_cpx_spc4_data_cx_l
  port :shiftenable => [:cpx_dp4, :shiftenable]
  port :cpx_dp4_scan_in => [:cpx_dp4, :scan_in]
  port :rclk => [:cpx_dp4, :rclk]
  port :arbcp4_cpxdp_shift_cx => [:cpx_dp4, :arbcp4_cpxdp_shift_cx]
  port :arbcp4_cpxdp_qsel1_ca => [:cpx_dp4, :arbcp4_cpxdp_qsel1_ca]
  port :arbcp4_cpxdp_qsel0_ca => [:cpx_dp4, :arbcp4_cpxdp_qsel0_ca]
  port :arbcp4_cpxdp_q0_hold_ca => [:cpx_dp4, :arbcp4_cpxdp_q0_hold_ca]
  port :arbcp4_cpxdp_grant_ca => [:cpx_dp4, :arbcp4_cpxdp_grant_ca]
  port :scache0_cpx_data_ca => [:cpx_dp4, :scache0_cpx_data_ca]
  port :scache1_cpx_data_ca => [:cpx_dp4, :scache1_cpx_data_ca]
  port :scache2_cpx_data_ca => [:cpx_dp4, :scache2_cpx_data_ca]
  port :scache3_cpx_data_ca => [:cpx_dp4, :scache3_cpx_data_ca]
  port :io_cpx_data_ca => [:cpx_dp4, :io_cpx_data_ca]
  port :fp_cpx_data_ca => [:cpx_dp4, :fp_cpx_data_ca]

  instance :cpx_dp6, CpxDp6
  port [:cpx_dp6, :cpx_spc6_data_cx_l] => :cpx_dp6_cpx_spc6_data_cx_l
  port :shiftenable => [:cpx_dp6, :shiftenable]
  port :cpx_dp6_scan_in => [:cpx_dp6, :scan_in]
  port :rclk => [:cpx_dp6, :rclk]
  port :arbcp6_cpxdp_shift_cx => [:cpx_dp6, :arbcp6_cpxdp_shift_cx]
  port :arbcp6_cpxdp_qsel1_ca => [:cpx_dp6, :arbcp6_cpxdp_qsel1_ca]
  port :arbcp6_cpxdp_qsel0_ca => [:cpx_dp6, :arbcp6_cpxdp_qsel0_ca]
  port :arbcp6_cpxdp_q0_hold_ca => [:cpx_dp6, :arbcp6_cpxdp_q0_hold_ca]
  port :arbcp6_cpxdp_grant_ca => [:cpx_dp6, :arbcp6_cpxdp_grant_ca]
  port :scache0_cpx_data_ca => [:cpx_dp6, :scache0_cpx_data_ca]
  port :scache1_cpx_data_ca => [:cpx_dp6, :scache1_cpx_data_ca]
  port :scache2_cpx_data_ca => [:cpx_dp6, :scache2_cpx_data_ca]
  port :scache3_cpx_data_ca => [:cpx_dp6, :scache3_cpx_data_ca]
  port :io_cpx_data_ca => [:cpx_dp6, :io_cpx_data_ca]
  port :fp_cpx_data_ca => [:cpx_dp6, :fp_cpx_data_ca]

  behavior do
    cpx_spc0_data_cx_l <= cpx_dp0_cpx_spc0_data_cx_l
    cpx_dp0_scan_in <= lit(0, width: 8)
    cpx_spc2_data_cx_l <= cpx_dp2_cpx_spc2_data_cx_l
    cpx_dp2_scan_in <= lit(0, width: 8)
    cpx_spc4_data_cx_l <= cpx_dp4_cpx_spc4_data_cx_l
    cpx_dp4_scan_in <= lit(0, width: 8)
    cpx_spc6_data_cx_l <= cpx_dp6_cpx_spc6_data_cx_l
    cpx_dp6_scan_in <= lit(0, width: 8)
    scan_out <= lit(0, width: 1)
  end
end
