# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_dp6.v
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

# design/sys/iop/ccx/rtl/cpx_dp6.v:41 (fixed configuration)
class CpxDp6 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_dp6"
  end

  output :scan_out, width: 8
  output :cpx_spc6_data_cx_l, width: 145
  input :shiftenable
  input :scan_in, width: 8
  input :rclk
  input :arbcp6_cpxdp_shift_cx, width: 6
  input :arbcp6_cpxdp_qsel1_ca, width: 6
  input :arbcp6_cpxdp_qsel0_ca, width: 6
  input :arbcp6_cpxdp_q0_hold_ca, width: 6
  input :arbcp6_cpxdp_grant_ca, width: 6
  input :scache0_cpx_data_ca, width: 145
  input :scache1_cpx_data_ca, width: 145
  input :scache2_cpx_data_ca, width: 145
  input :scache3_cpx_data_ca, width: 145
  input :io_cpx_data_ca, width: 145
  input :fp_cpx_data_ca, width: 145

  wire :cpx_col0_data_cx_l, width: 150
  wire :cpx_col1_data_cx_l, width: 150
  wire :cpx_col3_data_cx_l, width: 150
  wire :cpx_col4_data_cx_l, width: 150
  wire :cpx_col6_data_cx_l, width: 150
  wire :shiftenable_buf, width: 7
  wire :unused, width: 5
  wire :tied_hi, width: 150
  wire :mac0_data_out_cx_l, width: 150
  wire :mac0_scan_out
  wire :mac0_arb_cpxdp_qsel1_ca
  wire :mac0_arb_cpxdp_qsel0_ca
  wire :mac0_arb_cpxdp_grant_ca
  wire :mac0_arb_cpxdp_shift_cx
  wire :mac0_arb_cpxdp_q0_hold_ca
  wire :mac0_src_cpx_data_ca, width: 150
  wire :mac0_scan_in
  wire :mac0_shiftenable
  wire :mac1_data_out_cx_l, width: 150
  wire :mac1_scan_out
  wire :mac1_shiftenable_buf
  wire :mac1_arb_cpxdp_qsel1_ca
  wire :mac1_arb_cpxdp_qsel0_ca
  wire :mac1_arb_cpxdp_grant_ca
  wire :mac1_arb_cpxdp_shift_cx
  wire :mac1_arb_cpxdp_q0_hold_ca
  wire :mac1_src_cpx_data_ca, width: 150
  wire :mac1_scan_in
  wire :mac1_shiftenable
  wire :mac3_data_out_cx_l, width: 150
  wire :mac3_scan_out
  wire :mac3_shiftenable_buf
  wire :mac3_arb_cpxdp_qsel1_ca
  wire :mac3_arb_cpxdp_qsel0_ca
  wire :mac3_arb_cpxdp_grant_ca
  wire :mac3_arb_cpxdp_shift_cx
  wire :mac3_arb_cpxdp_q0_hold_ca
  wire :mac3_src_cpx_data_ca, width: 150
  wire :mac3_scan_in
  wire :mac3_shiftenable
  wire :mac4_data_out_cx_l, width: 150
  wire :mac4_scan_out
  wire :mac4_shiftenable_buf
  wire :mac4_arb_cpxdp_qsel1_ca
  wire :mac4_arb_cpxdp_qsel0_ca
  wire :mac4_arb_cpxdp_grant_ca
  wire :mac4_arb_cpxdp_shift_cx
  wire :mac4_arb_cpxdp_q0_hold_ca
  wire :mac4_src_cpx_data_ca, width: 150
  wire :mac4_scan_in
  wire :mac4_shiftenable
  wire :mac6_data_out_cx_l, width: 150
  wire :mac6_scan_out
  wire :mac6_shiftenable_buf
  wire :mac6_arb_cpxdp_qsel1_ca
  wire :mac6_arb_cpxdp_qsel0_ca
  wire :mac6_arb_cpxdp_grant_ca
  wire :mac6_arb_cpxdp_shift_cx
  wire :mac6_arb_cpxdp_q0_hold_ca
  wire :mac6_src_cpx_data_ca, width: 150
  wire :mac6_scan_in
  wire :mac6_shiftenable
  wire :mac7_data_out_cx_l, width: 150
  wire :mac7_scan_out
  wire :mac7_shiftenable_buf
  wire :mac7_arb_cpxdp_qsel1_ca
  wire :mac7_arb_cpxdp_qsel0_ca
  wire :mac7_arb_cpxdp_grant_ca
  wire :mac7_arb_cpxdp_shift_cx
  wire :mac7_arb_cpxdp_q0_hold_ca
  wire :mac7_src_cpx_data_ca, width: 150
  wire :mac7_scan_in

  instance :mac0, CpxDpMacaR
  port [:mac0, :data_out_cx_l] => :mac0_data_out_cx_l
  port [:mac0, :scan_out] => :mac0_scan_out
  port :mac0_arb_cpxdp_qsel1_ca => [:mac0, :arb_cpxdp_qsel1_ca]
  port :mac0_arb_cpxdp_qsel0_ca => [:mac0, :arb_cpxdp_qsel0_ca]
  port :mac0_arb_cpxdp_grant_ca => [:mac0, :arb_cpxdp_grant_ca]
  port :mac0_arb_cpxdp_shift_cx => [:mac0, :arb_cpxdp_shift_cx]
  port :mac0_arb_cpxdp_q0_hold_ca => [:mac0, :arb_cpxdp_q0_hold_ca]
  port :mac0_src_cpx_data_ca => [:mac0, :src_cpx_data_ca]
  port :rclk => [:mac0, :rclk]
  port :mac0_scan_in => [:mac0, :scan_in]
  port :mac0_shiftenable => [:mac0, :shiftenable]

  instance :mac1, CpxDpMacbR
  port [:mac1, :data_out_cx_l] => :mac1_data_out_cx_l
  port [:mac1, :scan_out] => :mac1_scan_out
  port [:mac1, :shiftenable_buf] => :mac1_shiftenable_buf
  port :mac1_arb_cpxdp_qsel1_ca => [:mac1, :arb_cpxdp_qsel1_ca]
  port :mac1_arb_cpxdp_qsel0_ca => [:mac1, :arb_cpxdp_qsel0_ca]
  port :mac1_arb_cpxdp_grant_ca => [:mac1, :arb_cpxdp_grant_ca]
  port :mac1_arb_cpxdp_shift_cx => [:mac1, :arb_cpxdp_shift_cx]
  port :mac1_arb_cpxdp_q0_hold_ca => [:mac1, :arb_cpxdp_q0_hold_ca]
  port :mac1_src_cpx_data_ca => [:mac1, :src_cpx_data_ca]
  port :cpx_col0_data_cx_l => [:mac1, :data_prev_cx_l]
  port :rclk => [:mac1, :rclk]
  port :mac1_scan_in => [:mac1, :scan_in]
  port :mac1_shiftenable => [:mac1, :shiftenable]

  instance :mac3, CpxDpMacbR
  port [:mac3, :data_out_cx_l] => :mac3_data_out_cx_l
  port [:mac3, :scan_out] => :mac3_scan_out
  port [:mac3, :shiftenable_buf] => :mac3_shiftenable_buf
  port :mac3_arb_cpxdp_qsel1_ca => [:mac3, :arb_cpxdp_qsel1_ca]
  port :mac3_arb_cpxdp_qsel0_ca => [:mac3, :arb_cpxdp_qsel0_ca]
  port :mac3_arb_cpxdp_grant_ca => [:mac3, :arb_cpxdp_grant_ca]
  port :mac3_arb_cpxdp_shift_cx => [:mac3, :arb_cpxdp_shift_cx]
  port :mac3_arb_cpxdp_q0_hold_ca => [:mac3, :arb_cpxdp_q0_hold_ca]
  port :mac3_src_cpx_data_ca => [:mac3, :src_cpx_data_ca]
  port :cpx_col1_data_cx_l => [:mac3, :data_prev_cx_l]
  port :rclk => [:mac3, :rclk]
  port :mac3_scan_in => [:mac3, :scan_in]
  port :mac3_shiftenable => [:mac3, :shiftenable]

  instance :mac4, CpxDpMacbR
  port [:mac4, :data_out_cx_l] => :mac4_data_out_cx_l
  port [:mac4, :scan_out] => :mac4_scan_out
  port [:mac4, :shiftenable_buf] => :mac4_shiftenable_buf
  port :mac4_arb_cpxdp_qsel1_ca => [:mac4, :arb_cpxdp_qsel1_ca]
  port :mac4_arb_cpxdp_qsel0_ca => [:mac4, :arb_cpxdp_qsel0_ca]
  port :mac4_arb_cpxdp_grant_ca => [:mac4, :arb_cpxdp_grant_ca]
  port :mac4_arb_cpxdp_shift_cx => [:mac4, :arb_cpxdp_shift_cx]
  port :mac4_arb_cpxdp_q0_hold_ca => [:mac4, :arb_cpxdp_q0_hold_ca]
  port :mac4_src_cpx_data_ca => [:mac4, :src_cpx_data_ca]
  port :cpx_col3_data_cx_l => [:mac4, :data_prev_cx_l]
  port :rclk => [:mac4, :rclk]
  port :mac4_scan_in => [:mac4, :scan_in]
  port :mac4_shiftenable => [:mac4, :shiftenable]

  instance :mac6, CpxDpMacbR
  port [:mac6, :data_out_cx_l] => :mac6_data_out_cx_l
  port [:mac6, :scan_out] => :mac6_scan_out
  port [:mac6, :shiftenable_buf] => :mac6_shiftenable_buf
  port :mac6_arb_cpxdp_qsel1_ca => [:mac6, :arb_cpxdp_qsel1_ca]
  port :mac6_arb_cpxdp_qsel0_ca => [:mac6, :arb_cpxdp_qsel0_ca]
  port :mac6_arb_cpxdp_grant_ca => [:mac6, :arb_cpxdp_grant_ca]
  port :mac6_arb_cpxdp_shift_cx => [:mac6, :arb_cpxdp_shift_cx]
  port :mac6_arb_cpxdp_q0_hold_ca => [:mac6, :arb_cpxdp_q0_hold_ca]
  port :mac6_src_cpx_data_ca => [:mac6, :src_cpx_data_ca]
  port :cpx_col4_data_cx_l => [:mac6, :data_prev_cx_l]
  port :rclk => [:mac6, :rclk]
  port :mac6_scan_in => [:mac6, :scan_in]
  port :mac6_shiftenable => [:mac6, :shiftenable]

  instance :mac7, CpxDpMaccL
  port [:mac7, :data_out_cx_l] => :mac7_data_out_cx_l
  port [:mac7, :scan_out] => :mac7_scan_out
  port [:mac7, :shiftenable_buf] => :mac7_shiftenable_buf
  port :mac7_arb_cpxdp_qsel1_ca => [:mac7, :arb_cpxdp_qsel1_ca]
  port :mac7_arb_cpxdp_qsel0_ca => [:mac7, :arb_cpxdp_qsel0_ca]
  port :mac7_arb_cpxdp_grant_ca => [:mac7, :arb_cpxdp_grant_ca]
  port :mac7_arb_cpxdp_shift_cx => [:mac7, :arb_cpxdp_shift_cx]
  port :mac7_arb_cpxdp_q0_hold_ca => [:mac7, :arb_cpxdp_q0_hold_ca]
  port :mac7_src_cpx_data_ca => [:mac7, :src_cpx_data_ca]
  port :cpx_col6_data_cx_l => [:mac7, :data_crit_cx_l]
  port :tied_hi => [:mac7, :data_ncrit_cx_l]
  port :rclk => [:mac7, :rclk]
  port :mac7_scan_in => [:mac7, :scan_in]
  port :shiftenable => [:mac7, :shiftenable]

  behavior do
    tied_hi <= lit(0x3fffffffffffffffffffffffffffffffffffff, width: 150)
    cpx_col0_data_cx_l <= mac0_data_out_cx_l
    mac0_arb_cpxdp_qsel1_ca <= arbcp6_cpxdp_qsel1_ca[0]
    mac0_arb_cpxdp_qsel0_ca <= arbcp6_cpxdp_qsel0_ca[0]
    mac0_arb_cpxdp_grant_ca <= arbcp6_cpxdp_grant_ca[0]
    mac0_arb_cpxdp_shift_cx <= arbcp6_cpxdp_shift_cx[0]
    mac0_arb_cpxdp_q0_hold_ca <= arbcp6_cpxdp_q0_hold_ca[0]
    mac0_src_cpx_data_ca <= cat(lit(0, width: 5), scache0_cpx_data_ca)
    mac0_scan_in <= scan_in[0]
    mac0_shiftenable <= mac1_shiftenable_buf
    cpx_col1_data_cx_l <= mac1_data_out_cx_l
    mac1_arb_cpxdp_qsel1_ca <= arbcp6_cpxdp_qsel1_ca[1]
    mac1_arb_cpxdp_qsel0_ca <= arbcp6_cpxdp_qsel0_ca[1]
    mac1_arb_cpxdp_grant_ca <= arbcp6_cpxdp_grant_ca[1]
    mac1_arb_cpxdp_shift_cx <= arbcp6_cpxdp_shift_cx[1]
    mac1_arb_cpxdp_q0_hold_ca <= arbcp6_cpxdp_q0_hold_ca[1]
    mac1_src_cpx_data_ca <= cat(lit(0, width: 5), scache1_cpx_data_ca)
    mac1_scan_in <= scan_in[1]
    mac1_shiftenable <= mac3_shiftenable_buf
    cpx_col3_data_cx_l <= mac3_data_out_cx_l
    mac3_arb_cpxdp_qsel1_ca <= arbcp6_cpxdp_qsel1_ca[4]
    mac3_arb_cpxdp_qsel0_ca <= arbcp6_cpxdp_qsel0_ca[4]
    mac3_arb_cpxdp_grant_ca <= arbcp6_cpxdp_grant_ca[4]
    mac3_arb_cpxdp_shift_cx <= arbcp6_cpxdp_shift_cx[4]
    mac3_arb_cpxdp_q0_hold_ca <= arbcp6_cpxdp_q0_hold_ca[4]
    mac3_src_cpx_data_ca <= cat(lit(0, width: 5), io_cpx_data_ca)
    mac3_scan_in <= scan_in[3]
    mac3_shiftenable <= mac4_shiftenable_buf
    cpx_col4_data_cx_l <= mac4_data_out_cx_l
    mac4_arb_cpxdp_qsel1_ca <= arbcp6_cpxdp_qsel1_ca[2]
    mac4_arb_cpxdp_qsel0_ca <= arbcp6_cpxdp_qsel0_ca[2]
    mac4_arb_cpxdp_grant_ca <= arbcp6_cpxdp_grant_ca[2]
    mac4_arb_cpxdp_shift_cx <= arbcp6_cpxdp_shift_cx[2]
    mac4_arb_cpxdp_q0_hold_ca <= arbcp6_cpxdp_q0_hold_ca[2]
    mac4_src_cpx_data_ca <= cat(lit(0, width: 5), scache2_cpx_data_ca)
    mac4_scan_in <= scan_in[4]
    mac4_shiftenable <= mac6_shiftenable_buf
    cpx_col6_data_cx_l <= mac6_data_out_cx_l
    mac6_arb_cpxdp_qsel1_ca <= arbcp6_cpxdp_qsel1_ca[3]
    mac6_arb_cpxdp_qsel0_ca <= arbcp6_cpxdp_qsel0_ca[3]
    mac6_arb_cpxdp_grant_ca <= arbcp6_cpxdp_grant_ca[3]
    mac6_arb_cpxdp_shift_cx <= arbcp6_cpxdp_shift_cx[3]
    mac6_arb_cpxdp_q0_hold_ca <= arbcp6_cpxdp_q0_hold_ca[3]
    mac6_src_cpx_data_ca <= cat(lit(0, width: 5), scache3_cpx_data_ca)
    mac6_scan_in <= scan_in[6]
    mac6_shiftenable <= mac7_shiftenable_buf
    cpx_spc6_data_cx_l <= mac7_data_out_cx_l[144..0]
    unused <= mac7_data_out_cx_l[149..145]
    mac7_arb_cpxdp_qsel1_ca <= arbcp6_cpxdp_qsel1_ca[5]
    mac7_arb_cpxdp_qsel0_ca <= arbcp6_cpxdp_qsel0_ca[5]
    mac7_arb_cpxdp_grant_ca <= arbcp6_cpxdp_grant_ca[5]
    mac7_arb_cpxdp_shift_cx <= arbcp6_cpxdp_shift_cx[5]
    mac7_arb_cpxdp_q0_hold_ca <= arbcp6_cpxdp_q0_hold_ca[5]
    mac7_src_cpx_data_ca <= cat(lit(0, width: 5), fp_cpx_data_ca)
    mac7_scan_in <= scan_in[7]
    scan_out <= cat(
      mac7_scan_out, mac6_scan_out, lit(0, width: 1), mac4_scan_out, mac3_scan_out, lit(0, width: 1),
      mac1_scan_out, mac0_scan_out
    )
    shiftenable_buf <= cat(
      mac7_shiftenable_buf, mac6_shiftenable_buf, lit(0, width: 1), mac4_shiftenable_buf,
      mac3_shiftenable_buf, lit(0, width: 1), mac1_shiftenable_buf
    )
  end
end
