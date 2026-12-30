# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_dp3.v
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

# design/sys/iop/ccx/rtl/pcx_dp3.v:39 (fixed configuration)
class PcxDp3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_dp3"
  end

  output :scan_out, width: 8
  output :pcx_scache3_data_px_l, width: 124
  input :shiftenable
  input :scan_in, width: 8
  input :rclk
  input :arbpc3_pcxdp_shift_px, width: 8
  input :arbpc3_pcxdp_qsel1_pa, width: 8
  input :arbpc3_pcxdp_qsel0_pa, width: 8
  input :arbpc3_pcxdp_q0_hold_pa, width: 8
  input :arbpc3_pcxdp_grant_pa, width: 8
  input :spc0_pcx_data_pa, width: 124
  input :spc1_pcx_data_pa, width: 124
  input :spc2_pcx_data_pa, width: 124
  input :spc3_pcx_data_pa, width: 124
  input :spc4_pcx_data_pa, width: 124
  input :spc5_pcx_data_pa, width: 124
  input :spc6_pcx_data_pa, width: 124
  input :spc7_pcx_data_pa, width: 124

  wire :pcx_col0_data_px_l, width: 130
  wire :pcx_col1_data_px_l, width: 130
  wire :pcx_col2_data_px_l, width: 130
  wire :pcx_col3_data_px_l, width: 130
  wire :pcx_col5_data_px_l, width: 130
  wire :pcx_col6_data_px_l, width: 130
  wire :pcx_col7_data_px_l, width: 130
  wire :shiftenable_buf, width: 7
  wire :unused, width: 6
  wire :mac0_data_out_px_l, width: 130
  wire :mac0_scan_out
  wire :mac0_arb_pcxdp_qsel1_pa
  wire :mac0_arb_pcxdp_qsel0_pa
  wire :mac0_arb_pcxdp_grant_pa
  wire :mac0_arb_pcxdp_shift_px
  wire :mac0_arb_pcxdp_q0_hold_pa
  wire :mac0_src_pcx_data_pa, width: 130
  wire :mac0_scan_in
  wire :mac0_shiftenable
  wire :mac1_data_out_px_l, width: 130
  wire :mac1_scan_out
  wire :mac1_shiftenable_buf
  wire :mac1_arb_pcxdp_qsel1_pa
  wire :mac1_arb_pcxdp_qsel0_pa
  wire :mac1_arb_pcxdp_grant_pa
  wire :mac1_arb_pcxdp_shift_px
  wire :mac1_arb_pcxdp_q0_hold_pa
  wire :mac1_src_pcx_data_pa, width: 130
  wire :mac1_scan_in
  wire :mac1_shiftenable
  wire :mac2_data_out_px_l, width: 130
  wire :mac2_scan_out
  wire :mac2_shiftenable_buf
  wire :mac2_arb_pcxdp_qsel1_pa
  wire :mac2_arb_pcxdp_qsel0_pa
  wire :mac2_arb_pcxdp_grant_pa
  wire :mac2_arb_pcxdp_shift_px
  wire :mac2_arb_pcxdp_q0_hold_pa
  wire :mac2_src_pcx_data_pa, width: 130
  wire :mac2_scan_in
  wire :mac2_shiftenable
  wire :mac3_data_out_px_l, width: 130
  wire :mac3_scan_out
  wire :mac3_shiftenable_buf
  wire :mac3_arb_pcxdp_qsel1_pa
  wire :mac3_arb_pcxdp_qsel0_pa
  wire :mac3_arb_pcxdp_grant_pa
  wire :mac3_arb_pcxdp_shift_px
  wire :mac3_arb_pcxdp_q0_hold_pa
  wire :mac3_src_pcx_data_pa, width: 130
  wire :mac3_scan_in
  wire :mac3_shiftenable
  wire :mac4_data_out_px_l, width: 130
  wire :mac4_scan_out
  wire :mac4_shiftenable_buf
  wire :mac4_arb_pcxdp_qsel1_pa
  wire :mac4_arb_pcxdp_qsel0_pa
  wire :mac4_arb_pcxdp_grant_pa
  wire :mac4_arb_pcxdp_shift_px
  wire :mac4_arb_pcxdp_q0_hold_pa
  wire :mac4_src_pcx_data_pa, width: 130
  wire :mac4_scan_in
  wire :mac4_shiftenable
  wire :mac5_data_out_px_l, width: 130
  wire :mac5_scan_out
  wire :mac5_shiftenable_buf
  wire :mac5_arb_pcxdp_qsel1_pa
  wire :mac5_arb_pcxdp_qsel0_pa
  wire :mac5_arb_pcxdp_grant_pa
  wire :mac5_arb_pcxdp_shift_px
  wire :mac5_arb_pcxdp_q0_hold_pa
  wire :mac5_src_pcx_data_pa, width: 130
  wire :mac5_scan_in
  wire :mac5_shiftenable
  wire :mac6_data_out_px_l, width: 130
  wire :mac6_scan_out
  wire :mac6_shiftenable_buf
  wire :mac6_arb_pcxdp_qsel1_pa
  wire :mac6_arb_pcxdp_qsel0_pa
  wire :mac6_arb_pcxdp_grant_pa
  wire :mac6_arb_pcxdp_shift_px
  wire :mac6_arb_pcxdp_q0_hold_pa
  wire :mac6_src_pcx_data_pa, width: 130
  wire :mac6_scan_in
  wire :mac6_shiftenable
  wire :mac7_data_out_px_l, width: 130
  wire :mac7_scan_out
  wire :mac7_shiftenable_buf
  wire :mac7_arb_pcxdp_qsel1_pa
  wire :mac7_arb_pcxdp_qsel0_pa
  wire :mac7_arb_pcxdp_grant_pa
  wire :mac7_arb_pcxdp_shift_px
  wire :mac7_arb_pcxdp_q0_hold_pa
  wire :mac7_src_pcx_data_pa, width: 130
  wire :mac7_scan_in

  instance :mac0, PcxDpMacaR
  port [:mac0, :data_out_px_l] => :mac0_data_out_px_l
  port [:mac0, :scan_out] => :mac0_scan_out
  port :mac0_arb_pcxdp_qsel1_pa => [:mac0, :arb_pcxdp_qsel1_pa]
  port :mac0_arb_pcxdp_qsel0_pa => [:mac0, :arb_pcxdp_qsel0_pa]
  port :mac0_arb_pcxdp_grant_pa => [:mac0, :arb_pcxdp_grant_pa]
  port :mac0_arb_pcxdp_shift_px => [:mac0, :arb_pcxdp_shift_px]
  port :mac0_arb_pcxdp_q0_hold_pa => [:mac0, :arb_pcxdp_q0_hold_pa]
  port :mac0_src_pcx_data_pa => [:mac0, :src_pcx_data_pa]
  port :rclk => [:mac0, :rclk]
  port :mac0_scan_in => [:mac0, :scan_in]
  port :mac0_shiftenable => [:mac0, :shiftenable]

  instance :mac1, PcxDpMacbR
  port [:mac1, :data_out_px_l] => :mac1_data_out_px_l
  port [:mac1, :scan_out] => :mac1_scan_out
  port [:mac1, :shiftenable_buf] => :mac1_shiftenable_buf
  port :mac1_arb_pcxdp_qsel1_pa => [:mac1, :arb_pcxdp_qsel1_pa]
  port :mac1_arb_pcxdp_qsel0_pa => [:mac1, :arb_pcxdp_qsel0_pa]
  port :mac1_arb_pcxdp_grant_pa => [:mac1, :arb_pcxdp_grant_pa]
  port :mac1_arb_pcxdp_shift_px => [:mac1, :arb_pcxdp_shift_px]
  port :mac1_arb_pcxdp_q0_hold_pa => [:mac1, :arb_pcxdp_q0_hold_pa]
  port :mac1_src_pcx_data_pa => [:mac1, :src_pcx_data_pa]
  port :pcx_col0_data_px_l => [:mac1, :data_prev_px_l]
  port :rclk => [:mac1, :rclk]
  port :mac1_scan_in => [:mac1, :scan_in]
  port :mac1_shiftenable => [:mac1, :shiftenable]

  instance :mac2, PcxDpMacbR
  port [:mac2, :data_out_px_l] => :mac2_data_out_px_l
  port [:mac2, :scan_out] => :mac2_scan_out
  port [:mac2, :shiftenable_buf] => :mac2_shiftenable_buf
  port :mac2_arb_pcxdp_qsel1_pa => [:mac2, :arb_pcxdp_qsel1_pa]
  port :mac2_arb_pcxdp_qsel0_pa => [:mac2, :arb_pcxdp_qsel0_pa]
  port :mac2_arb_pcxdp_grant_pa => [:mac2, :arb_pcxdp_grant_pa]
  port :mac2_arb_pcxdp_shift_px => [:mac2, :arb_pcxdp_shift_px]
  port :mac2_arb_pcxdp_q0_hold_pa => [:mac2, :arb_pcxdp_q0_hold_pa]
  port :mac2_src_pcx_data_pa => [:mac2, :src_pcx_data_pa]
  port :pcx_col1_data_px_l => [:mac2, :data_prev_px_l]
  port :rclk => [:mac2, :rclk]
  port :mac2_scan_in => [:mac2, :scan_in]
  port :mac2_shiftenable => [:mac2, :shiftenable]

  instance :mac3, PcxDpMacbR
  port [:mac3, :data_out_px_l] => :mac3_data_out_px_l
  port [:mac3, :scan_out] => :mac3_scan_out
  port [:mac3, :shiftenable_buf] => :mac3_shiftenable_buf
  port :mac3_arb_pcxdp_qsel1_pa => [:mac3, :arb_pcxdp_qsel1_pa]
  port :mac3_arb_pcxdp_qsel0_pa => [:mac3, :arb_pcxdp_qsel0_pa]
  port :mac3_arb_pcxdp_grant_pa => [:mac3, :arb_pcxdp_grant_pa]
  port :mac3_arb_pcxdp_shift_px => [:mac3, :arb_pcxdp_shift_px]
  port :mac3_arb_pcxdp_q0_hold_pa => [:mac3, :arb_pcxdp_q0_hold_pa]
  port :mac3_src_pcx_data_pa => [:mac3, :src_pcx_data_pa]
  port :pcx_col2_data_px_l => [:mac3, :data_prev_px_l]
  port :rclk => [:mac3, :rclk]
  port :mac3_scan_in => [:mac3, :scan_in]
  port :mac3_shiftenable => [:mac3, :shiftenable]

  instance :mac4, PcxDpMaccL
  port [:mac4, :data_out_px_l] => :mac4_data_out_px_l
  port [:mac4, :scan_out] => :mac4_scan_out
  port [:mac4, :shiftenable_buf] => :mac4_shiftenable_buf
  port :mac4_arb_pcxdp_qsel1_pa => [:mac4, :arb_pcxdp_qsel1_pa]
  port :mac4_arb_pcxdp_qsel0_pa => [:mac4, :arb_pcxdp_qsel0_pa]
  port :mac4_arb_pcxdp_grant_pa => [:mac4, :arb_pcxdp_grant_pa]
  port :mac4_arb_pcxdp_shift_px => [:mac4, :arb_pcxdp_shift_px]
  port :mac4_arb_pcxdp_q0_hold_pa => [:mac4, :arb_pcxdp_q0_hold_pa]
  port :mac4_src_pcx_data_pa => [:mac4, :src_pcx_data_pa]
  port :pcx_col3_data_px_l => [:mac4, :data_crit_px_l]
  port :pcx_col5_data_px_l => [:mac4, :data_ncrit_px_l]
  port :rclk => [:mac4, :rclk]
  port :mac4_scan_in => [:mac4, :scan_in]
  port :mac4_shiftenable => [:mac4, :shiftenable]

  instance :mac5, PcxDpMacbL
  port [:mac5, :data_out_px_l] => :mac5_data_out_px_l
  port [:mac5, :scan_out] => :mac5_scan_out
  port [:mac5, :shiftenable_buf] => :mac5_shiftenable_buf
  port :mac5_arb_pcxdp_qsel1_pa => [:mac5, :arb_pcxdp_qsel1_pa]
  port :mac5_arb_pcxdp_qsel0_pa => [:mac5, :arb_pcxdp_qsel0_pa]
  port :mac5_arb_pcxdp_grant_pa => [:mac5, :arb_pcxdp_grant_pa]
  port :mac5_arb_pcxdp_shift_px => [:mac5, :arb_pcxdp_shift_px]
  port :mac5_arb_pcxdp_q0_hold_pa => [:mac5, :arb_pcxdp_q0_hold_pa]
  port :mac5_src_pcx_data_pa => [:mac5, :src_pcx_data_pa]
  port :pcx_col6_data_px_l => [:mac5, :data_prev_px_l]
  port :rclk => [:mac5, :rclk]
  port :mac5_scan_in => [:mac5, :scan_in]
  port :mac5_shiftenable => [:mac5, :shiftenable]

  instance :mac6, PcxDpMacbL
  port [:mac6, :data_out_px_l] => :mac6_data_out_px_l
  port [:mac6, :scan_out] => :mac6_scan_out
  port [:mac6, :shiftenable_buf] => :mac6_shiftenable_buf
  port :mac6_arb_pcxdp_qsel1_pa => [:mac6, :arb_pcxdp_qsel1_pa]
  port :mac6_arb_pcxdp_qsel0_pa => [:mac6, :arb_pcxdp_qsel0_pa]
  port :mac6_arb_pcxdp_grant_pa => [:mac6, :arb_pcxdp_grant_pa]
  port :mac6_arb_pcxdp_shift_px => [:mac6, :arb_pcxdp_shift_px]
  port :mac6_arb_pcxdp_q0_hold_pa => [:mac6, :arb_pcxdp_q0_hold_pa]
  port :mac6_src_pcx_data_pa => [:mac6, :src_pcx_data_pa]
  port :pcx_col7_data_px_l => [:mac6, :data_prev_px_l]
  port :rclk => [:mac6, :rclk]
  port :mac6_scan_in => [:mac6, :scan_in]
  port :mac6_shiftenable => [:mac6, :shiftenable]

  instance :mac7, PcxDpMacaL
  port [:mac7, :data_out_px_l] => :mac7_data_out_px_l
  port [:mac7, :scan_out] => :mac7_scan_out
  port [:mac7, :shiftenable_buf] => :mac7_shiftenable_buf
  port :mac7_arb_pcxdp_qsel1_pa => [:mac7, :arb_pcxdp_qsel1_pa]
  port :mac7_arb_pcxdp_qsel0_pa => [:mac7, :arb_pcxdp_qsel0_pa]
  port :mac7_arb_pcxdp_grant_pa => [:mac7, :arb_pcxdp_grant_pa]
  port :mac7_arb_pcxdp_shift_px => [:mac7, :arb_pcxdp_shift_px]
  port :mac7_arb_pcxdp_q0_hold_pa => [:mac7, :arb_pcxdp_q0_hold_pa]
  port :mac7_src_pcx_data_pa => [:mac7, :src_pcx_data_pa]
  port :rclk => [:mac7, :rclk]
  port :mac7_scan_in => [:mac7, :scan_in]
  port :shiftenable => [:mac7, :shiftenable]

  behavior do
    pcx_col0_data_px_l <= mac0_data_out_px_l
    mac0_arb_pcxdp_qsel1_pa <= arbpc3_pcxdp_qsel1_pa[0]
    mac0_arb_pcxdp_qsel0_pa <= arbpc3_pcxdp_qsel0_pa[0]
    mac0_arb_pcxdp_grant_pa <= arbpc3_pcxdp_grant_pa[0]
    mac0_arb_pcxdp_shift_px <= arbpc3_pcxdp_shift_px[0]
    mac0_arb_pcxdp_q0_hold_pa <= arbpc3_pcxdp_q0_hold_pa[0]
    mac0_src_pcx_data_pa <= cat(lit(0, width: 6), spc0_pcx_data_pa)
    mac0_scan_in <= scan_in[0]
    mac0_shiftenable <= mac1_shiftenable_buf
    pcx_col1_data_px_l <= mac1_data_out_px_l
    mac1_arb_pcxdp_qsel1_pa <= arbpc3_pcxdp_qsel1_pa[1]
    mac1_arb_pcxdp_qsel0_pa <= arbpc3_pcxdp_qsel0_pa[1]
    mac1_arb_pcxdp_grant_pa <= arbpc3_pcxdp_grant_pa[1]
    mac1_arb_pcxdp_shift_px <= arbpc3_pcxdp_shift_px[1]
    mac1_arb_pcxdp_q0_hold_pa <= arbpc3_pcxdp_q0_hold_pa[1]
    mac1_src_pcx_data_pa <= cat(lit(0, width: 6), spc1_pcx_data_pa)
    mac1_scan_in <= scan_in[1]
    mac1_shiftenable <= mac2_shiftenable_buf
    pcx_col2_data_px_l <= mac2_data_out_px_l
    mac2_arb_pcxdp_qsel1_pa <= arbpc3_pcxdp_qsel1_pa[2]
    mac2_arb_pcxdp_qsel0_pa <= arbpc3_pcxdp_qsel0_pa[2]
    mac2_arb_pcxdp_grant_pa <= arbpc3_pcxdp_grant_pa[2]
    mac2_arb_pcxdp_shift_px <= arbpc3_pcxdp_shift_px[2]
    mac2_arb_pcxdp_q0_hold_pa <= arbpc3_pcxdp_q0_hold_pa[2]
    mac2_src_pcx_data_pa <= cat(lit(0, width: 6), spc2_pcx_data_pa)
    mac2_scan_in <= scan_in[2]
    mac2_shiftenable <= mac3_shiftenable_buf
    pcx_col3_data_px_l <= mac3_data_out_px_l
    mac3_arb_pcxdp_qsel1_pa <= arbpc3_pcxdp_qsel1_pa[3]
    mac3_arb_pcxdp_qsel0_pa <= arbpc3_pcxdp_qsel0_pa[3]
    mac3_arb_pcxdp_grant_pa <= arbpc3_pcxdp_grant_pa[3]
    mac3_arb_pcxdp_shift_px <= arbpc3_pcxdp_shift_px[3]
    mac3_arb_pcxdp_q0_hold_pa <= arbpc3_pcxdp_q0_hold_pa[3]
    mac3_src_pcx_data_pa <= cat(lit(0, width: 6), spc3_pcx_data_pa)
    mac3_scan_in <= scan_in[3]
    mac3_shiftenable <= mac4_shiftenable_buf
    pcx_scache3_data_px_l <= mac4_data_out_px_l[123..0]
    unused <= mac4_data_out_px_l[129..124]
    mac4_arb_pcxdp_qsel1_pa <= arbpc3_pcxdp_qsel1_pa[4]
    mac4_arb_pcxdp_qsel0_pa <= arbpc3_pcxdp_qsel0_pa[4]
    mac4_arb_pcxdp_grant_pa <= arbpc3_pcxdp_grant_pa[4]
    mac4_arb_pcxdp_shift_px <= arbpc3_pcxdp_shift_px[4]
    mac4_arb_pcxdp_q0_hold_pa <= arbpc3_pcxdp_q0_hold_pa[4]
    mac4_src_pcx_data_pa <= cat(lit(0, width: 6), spc4_pcx_data_pa)
    mac4_scan_in <= scan_in[4]
    mac4_shiftenable <= mac5_shiftenable_buf
    pcx_col5_data_px_l <= mac5_data_out_px_l
    mac5_arb_pcxdp_qsel1_pa <= arbpc3_pcxdp_qsel1_pa[5]
    mac5_arb_pcxdp_qsel0_pa <= arbpc3_pcxdp_qsel0_pa[5]
    mac5_arb_pcxdp_grant_pa <= arbpc3_pcxdp_grant_pa[5]
    mac5_arb_pcxdp_shift_px <= arbpc3_pcxdp_shift_px[5]
    mac5_arb_pcxdp_q0_hold_pa <= arbpc3_pcxdp_q0_hold_pa[5]
    mac5_src_pcx_data_pa <= cat(lit(0, width: 6), spc5_pcx_data_pa)
    mac5_scan_in <= scan_in[5]
    mac5_shiftenable <= mac6_shiftenable_buf
    pcx_col6_data_px_l <= mac6_data_out_px_l
    mac6_arb_pcxdp_qsel1_pa <= arbpc3_pcxdp_qsel1_pa[6]
    mac6_arb_pcxdp_qsel0_pa <= arbpc3_pcxdp_qsel0_pa[6]
    mac6_arb_pcxdp_grant_pa <= arbpc3_pcxdp_grant_pa[6]
    mac6_arb_pcxdp_shift_px <= arbpc3_pcxdp_shift_px[6]
    mac6_arb_pcxdp_q0_hold_pa <= arbpc3_pcxdp_q0_hold_pa[6]
    mac6_src_pcx_data_pa <= cat(lit(0, width: 6), spc6_pcx_data_pa)
    mac6_scan_in <= scan_in[6]
    mac6_shiftenable <= mac7_shiftenable_buf
    pcx_col7_data_px_l <= mac7_data_out_px_l
    mac7_arb_pcxdp_qsel1_pa <= arbpc3_pcxdp_qsel1_pa[7]
    mac7_arb_pcxdp_qsel0_pa <= arbpc3_pcxdp_qsel0_pa[7]
    mac7_arb_pcxdp_grant_pa <= arbpc3_pcxdp_grant_pa[7]
    mac7_arb_pcxdp_shift_px <= arbpc3_pcxdp_shift_px[7]
    mac7_arb_pcxdp_q0_hold_pa <= arbpc3_pcxdp_q0_hold_pa[7]
    mac7_src_pcx_data_pa <= cat(lit(0, width: 6), spc7_pcx_data_pa)
    mac7_scan_in <= scan_in[7]
    scan_out <= cat(
      mac7_scan_out, mac6_scan_out, mac5_scan_out, mac4_scan_out, mac3_scan_out, mac2_scan_out,
      mac1_scan_out, mac0_scan_out
    )
    shiftenable_buf <= cat(
      mac7_shiftenable_buf, mac6_shiftenable_buf, mac5_shiftenable_buf, mac4_shiftenable_buf,
      mac3_shiftenable_buf, mac2_shiftenable_buf, mac1_shiftenable_buf
    )
  end
end
