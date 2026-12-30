# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_dp_array.v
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

# design/sys/iop/ccx/rtl/cpx_dp_array.v:40 (fixed configuration)
class CpxDpArray < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_dp_array"
  end

  output :cpx_spc7_data_cx_l, width: 145
  output :cpx_spc6_data_cx_l, width: 145
  output :cpx_spc5_data_cx_l, width: 145
  output :cpx_spc4_data_cx_l, width: 145
  output :cpx_spc3_data_cx_l, width: 145
  output :cpx_spc2_data_cx_l, width: 145
  output :cpx_spc1_data_cx_l, width: 145
  output :cpx_spc0_data_cx_l, width: 145
  output :cpx_dp_half_array_odd_so_0
  output :cpx_dp_half_array_even_so_1
  input :si_1
  input :si_0
  input :se_buf1_top
  input :se_buf1_bottom
  input :scache3_cpx_data_ca, width: 145
  input :scache2_cpx_data_ca, width: 145
  input :scache1_cpx_data_ca, width: 145
  input :scache0_cpx_data_ca, width: 145
  input :rclk
  input :io_cpx_data_ca, width: 145
  input :fp_cpx_data_ca, width: 145
  input :arbcp7_cpxdp_shift_cx, width: 6
  input :arbcp7_cpxdp_qsel1_ca, width: 6
  input :arbcp7_cpxdp_qsel0_ca, width: 6
  input :arbcp7_cpxdp_q0_hold_ca, width: 6
  input :arbcp7_cpxdp_grant_ca, width: 6
  input :arbcp6_cpxdp_shift_cx, width: 6
  input :arbcp6_cpxdp_qsel1_ca, width: 6
  input :arbcp6_cpxdp_qsel0_ca, width: 6
  input :arbcp6_cpxdp_q0_hold_ca, width: 6
  input :arbcp6_cpxdp_grant_ca, width: 6
  input :arbcp5_cpxdp_shift_cx, width: 6
  input :arbcp5_cpxdp_qsel1_ca, width: 6
  input :arbcp5_cpxdp_qsel0_ca, width: 6
  input :arbcp5_cpxdp_q0_hold_ca, width: 6
  input :arbcp5_cpxdp_grant_ca, width: 6
  input :arbcp4_cpxdp_shift_cx, width: 6
  input :arbcp4_cpxdp_qsel1_ca, width: 6
  input :arbcp4_cpxdp_qsel0_ca, width: 6
  input :arbcp4_cpxdp_q0_hold_ca, width: 6
  input :arbcp4_cpxdp_grant_ca, width: 6
  input :arbcp3_cpxdp_shift_cx, width: 6
  input :arbcp3_cpxdp_qsel1_ca, width: 6
  input :arbcp3_cpxdp_qsel0_ca, width: 6
  input :arbcp3_cpxdp_q0_hold_ca, width: 6
  input :arbcp3_cpxdp_grant_ca, width: 6
  input :arbcp2_cpxdp_shift_cx, width: 6
  input :arbcp2_cpxdp_qsel1_ca, width: 6
  input :arbcp2_cpxdp_qsel0_ca, width: 6
  input :arbcp2_cpxdp_q0_hold_ca, width: 6
  input :arbcp2_cpxdp_grant_ca, width: 6
  input :arbcp1_cpxdp_shift_cx, width: 6
  input :arbcp1_cpxdp_qsel1_ca, width: 6
  input :arbcp1_cpxdp_qsel0_ca, width: 6
  input :arbcp1_cpxdp_q0_hold_ca, width: 6
  input :arbcp1_cpxdp_grant_ca, width: 6
  input :arbcp0_cpxdp_shift_cx, width: 6
  input :arbcp0_cpxdp_qsel1_ca, width: 6
  input :arbcp0_cpxdp_qsel0_ca, width: 6
  input :arbcp0_cpxdp_q0_hold_ca, width: 6
  input :arbcp0_cpxdp_grant_ca, width: 6

  wire :cpx_dp_even_cpx_spc6_data_cx_l, width: 145
  wire :cpx_dp_even_cpx_spc4_data_cx_l, width: 145
  wire :cpx_dp_even_cpx_spc2_data_cx_l, width: 145
  wire :cpx_dp_even_cpx_spc0_data_cx_l, width: 145
  wire :cpx_dp_odd_cpx_spc6_data_cx_l, width: 145
  wire :cpx_dp_odd_cpx_spc4_data_cx_l, width: 145
  wire :cpx_dp_odd_cpx_spc2_data_cx_l, width: 145
  wire :cpx_dp_odd_cpx_spc0_data_cx_l, width: 145

  instance :cpx_dp_even, CpxDpHalfarray
  port [:cpx_dp_even, :cpx_spc6_data_cx_l] => :cpx_dp_even_cpx_spc6_data_cx_l
  port [:cpx_dp_even, :cpx_spc4_data_cx_l] => :cpx_dp_even_cpx_spc4_data_cx_l
  port [:cpx_dp_even, :cpx_spc2_data_cx_l] => :cpx_dp_even_cpx_spc2_data_cx_l
  port [:cpx_dp_even, :cpx_spc0_data_cx_l] => :cpx_dp_even_cpx_spc0_data_cx_l
  port [:cpx_dp_even, :scan_out] => :cpx_dp_half_array_even_so_1
  port :se_buf1_top => [:cpx_dp_even, :shiftenable]
  port :scache3_cpx_data_ca => [:cpx_dp_even, :scache3_cpx_data_ca]
  port :scache2_cpx_data_ca => [:cpx_dp_even, :scache2_cpx_data_ca]
  port :scache1_cpx_data_ca => [:cpx_dp_even, :scache1_cpx_data_ca]
  port :scache0_cpx_data_ca => [:cpx_dp_even, :scache0_cpx_data_ca]
  port :rclk => [:cpx_dp_even, :rclk]
  port :io_cpx_data_ca => [:cpx_dp_even, :io_cpx_data_ca]
  port :fp_cpx_data_ca => [:cpx_dp_even, :fp_cpx_data_ca]
  port :arbcp6_cpxdp_shift_cx => [:cpx_dp_even, :arbcp6_cpxdp_shift_cx]
  port :arbcp6_cpxdp_qsel1_ca => [:cpx_dp_even, :arbcp6_cpxdp_qsel1_ca]
  port :arbcp6_cpxdp_qsel0_ca => [:cpx_dp_even, :arbcp6_cpxdp_qsel0_ca]
  port :arbcp6_cpxdp_q0_hold_ca => [:cpx_dp_even, :arbcp6_cpxdp_q0_hold_ca]
  port :arbcp6_cpxdp_grant_ca => [:cpx_dp_even, :arbcp6_cpxdp_grant_ca]
  port :arbcp4_cpxdp_shift_cx => [:cpx_dp_even, :arbcp4_cpxdp_shift_cx]
  port :arbcp4_cpxdp_qsel1_ca => [:cpx_dp_even, :arbcp4_cpxdp_qsel1_ca]
  port :arbcp4_cpxdp_qsel0_ca => [:cpx_dp_even, :arbcp4_cpxdp_qsel0_ca]
  port :arbcp4_cpxdp_q0_hold_ca => [:cpx_dp_even, :arbcp4_cpxdp_q0_hold_ca]
  port :arbcp4_cpxdp_grant_ca => [:cpx_dp_even, :arbcp4_cpxdp_grant_ca]
  port :arbcp2_cpxdp_shift_cx => [:cpx_dp_even, :arbcp2_cpxdp_shift_cx]
  port :arbcp2_cpxdp_qsel1_ca => [:cpx_dp_even, :arbcp2_cpxdp_qsel1_ca]
  port :arbcp2_cpxdp_qsel0_ca => [:cpx_dp_even, :arbcp2_cpxdp_qsel0_ca]
  port :arbcp2_cpxdp_q0_hold_ca => [:cpx_dp_even, :arbcp2_cpxdp_q0_hold_ca]
  port :arbcp2_cpxdp_grant_ca => [:cpx_dp_even, :arbcp2_cpxdp_grant_ca]
  port :arbcp0_cpxdp_shift_cx => [:cpx_dp_even, :arbcp0_cpxdp_shift_cx]
  port :arbcp0_cpxdp_qsel1_ca => [:cpx_dp_even, :arbcp0_cpxdp_qsel1_ca]
  port :arbcp0_cpxdp_qsel0_ca => [:cpx_dp_even, :arbcp0_cpxdp_qsel0_ca]
  port :arbcp0_cpxdp_q0_hold_ca => [:cpx_dp_even, :arbcp0_cpxdp_q0_hold_ca]
  port :arbcp0_cpxdp_grant_ca => [:cpx_dp_even, :arbcp0_cpxdp_grant_ca]
  port :si_1 => [:cpx_dp_even, :scan_in]

  instance :cpx_dp_odd, CpxDpHalfarray
  port [:cpx_dp_odd, :cpx_spc6_data_cx_l] => :cpx_dp_odd_cpx_spc6_data_cx_l
  port [:cpx_dp_odd, :cpx_spc4_data_cx_l] => :cpx_dp_odd_cpx_spc4_data_cx_l
  port [:cpx_dp_odd, :cpx_spc2_data_cx_l] => :cpx_dp_odd_cpx_spc2_data_cx_l
  port [:cpx_dp_odd, :cpx_spc0_data_cx_l] => :cpx_dp_odd_cpx_spc0_data_cx_l
  port [:cpx_dp_odd, :scan_out] => :cpx_dp_half_array_odd_so_0
  port :se_buf1_bottom => [:cpx_dp_odd, :shiftenable]
  port :scache3_cpx_data_ca => [:cpx_dp_odd, :scache3_cpx_data_ca]
  port :scache2_cpx_data_ca => [:cpx_dp_odd, :scache2_cpx_data_ca]
  port :scache1_cpx_data_ca => [:cpx_dp_odd, :scache1_cpx_data_ca]
  port :scache0_cpx_data_ca => [:cpx_dp_odd, :scache0_cpx_data_ca]
  port :rclk => [:cpx_dp_odd, :rclk]
  port :io_cpx_data_ca => [:cpx_dp_odd, :io_cpx_data_ca]
  port :fp_cpx_data_ca => [:cpx_dp_odd, :fp_cpx_data_ca]
  port :arbcp7_cpxdp_shift_cx => [:cpx_dp_odd, :arbcp6_cpxdp_shift_cx]
  port :arbcp7_cpxdp_qsel1_ca => [:cpx_dp_odd, :arbcp6_cpxdp_qsel1_ca]
  port :arbcp7_cpxdp_qsel0_ca => [:cpx_dp_odd, :arbcp6_cpxdp_qsel0_ca]
  port :arbcp7_cpxdp_q0_hold_ca => [:cpx_dp_odd, :arbcp6_cpxdp_q0_hold_ca]
  port :arbcp7_cpxdp_grant_ca => [:cpx_dp_odd, :arbcp6_cpxdp_grant_ca]
  port :arbcp5_cpxdp_shift_cx => [:cpx_dp_odd, :arbcp4_cpxdp_shift_cx]
  port :arbcp5_cpxdp_qsel1_ca => [:cpx_dp_odd, :arbcp4_cpxdp_qsel1_ca]
  port :arbcp5_cpxdp_qsel0_ca => [:cpx_dp_odd, :arbcp4_cpxdp_qsel0_ca]
  port :arbcp5_cpxdp_q0_hold_ca => [:cpx_dp_odd, :arbcp4_cpxdp_q0_hold_ca]
  port :arbcp5_cpxdp_grant_ca => [:cpx_dp_odd, :arbcp4_cpxdp_grant_ca]
  port :arbcp3_cpxdp_shift_cx => [:cpx_dp_odd, :arbcp2_cpxdp_shift_cx]
  port :arbcp3_cpxdp_qsel1_ca => [:cpx_dp_odd, :arbcp2_cpxdp_qsel1_ca]
  port :arbcp3_cpxdp_qsel0_ca => [:cpx_dp_odd, :arbcp2_cpxdp_qsel0_ca]
  port :arbcp3_cpxdp_q0_hold_ca => [:cpx_dp_odd, :arbcp2_cpxdp_q0_hold_ca]
  port :arbcp3_cpxdp_grant_ca => [:cpx_dp_odd, :arbcp2_cpxdp_grant_ca]
  port :arbcp1_cpxdp_shift_cx => [:cpx_dp_odd, :arbcp0_cpxdp_shift_cx]
  port :arbcp1_cpxdp_qsel1_ca => [:cpx_dp_odd, :arbcp0_cpxdp_qsel1_ca]
  port :arbcp1_cpxdp_qsel0_ca => [:cpx_dp_odd, :arbcp0_cpxdp_qsel0_ca]
  port :arbcp1_cpxdp_q0_hold_ca => [:cpx_dp_odd, :arbcp0_cpxdp_q0_hold_ca]
  port :arbcp1_cpxdp_grant_ca => [:cpx_dp_odd, :arbcp0_cpxdp_grant_ca]
  port :si_0 => [:cpx_dp_odd, :scan_in]

  behavior do
    cpx_spc6_data_cx_l <= cpx_dp_even_cpx_spc6_data_cx_l
    cpx_spc4_data_cx_l <= cpx_dp_even_cpx_spc4_data_cx_l
    cpx_spc2_data_cx_l <= cpx_dp_even_cpx_spc2_data_cx_l
    cpx_spc0_data_cx_l <= cpx_dp_even_cpx_spc0_data_cx_l
    cpx_spc7_data_cx_l <= cpx_dp_odd_cpx_spc6_data_cx_l
    cpx_spc5_data_cx_l <= cpx_dp_odd_cpx_spc4_data_cx_l
    cpx_spc3_data_cx_l <= cpx_dp_odd_cpx_spc2_data_cx_l
    cpx_spc1_data_cx_l <= cpx_dp_odd_cpx_spc0_data_cx_l
  end
end
