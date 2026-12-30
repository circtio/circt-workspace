# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_dp_array134.v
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

# design/sys/iop/ccx/rtl/pcx_dp_array134.v:40 (fixed configuration)
class PcxDpArray134 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_dp_array134"
  end

  output :pcx_scache3_data_px_l, width: 124
  output :pcx_scache1_data_px_l, width: 124
  output :pcx_fpio_data_px_l, width: 124
  output :scan_out
  input :spc7_pcx_data_pa, width: 124
  input :spc6_pcx_data_pa, width: 124
  input :spc5_pcx_data_pa, width: 124
  input :spc4_pcx_data_pa, width: 124
  input :spc3_pcx_data_pa, width: 124
  input :spc2_pcx_data_pa, width: 124
  input :spc1_pcx_data_pa, width: 124
  input :spc0_pcx_data_pa, width: 124
  input :shiftenable
  input :rclk
  input :arbpc4_pcxdp_shift_px, width: 8
  input :arbpc4_pcxdp_qsel1_pa, width: 8
  input :arbpc4_pcxdp_qsel0_pa, width: 8
  input :arbpc4_pcxdp_q0_hold_pa, width: 8
  input :arbpc4_pcxdp_grant_pa, width: 8
  input :arbpc3_pcxdp_shift_px, width: 8
  input :arbpc3_pcxdp_qsel1_pa, width: 8
  input :arbpc3_pcxdp_qsel0_pa, width: 8
  input :arbpc3_pcxdp_q0_hold_pa, width: 8
  input :arbpc3_pcxdp_grant_pa, width: 8
  input :arbpc1_pcxdp_shift_px, width: 8
  input :arbpc1_pcxdp_qsel1_pa, width: 8
  input :arbpc1_pcxdp_qsel0_pa, width: 8
  input :arbpc1_pcxdp_q0_hold_pa, width: 8
  input :arbpc1_pcxdp_grant_pa, width: 8
  input :scan_in

  wire :pcx_dp1_pcx_scache1_data_px_l, width: 124
  wire :pcx_dp1_scan_in, width: 8
  wire :pcx_dp3_pcx_scache3_data_px_l, width: 124
  wire :pcx_dp3_scan_in, width: 8
  wire :pcx_dp4_pcx_io_data_px_l, width: 124
  wire :pcx_dp4_scan_in, width: 8

  instance :pcx_dp1, PcxDp1
  port [:pcx_dp1, :pcx_scache1_data_px_l] => :pcx_dp1_pcx_scache1_data_px_l
  port :shiftenable => [:pcx_dp1, :shiftenable]
  port :pcx_dp1_scan_in => [:pcx_dp1, :scan_in]
  port :rclk => [:pcx_dp1, :rclk]
  port :arbpc1_pcxdp_shift_px => [:pcx_dp1, :arbpc1_pcxdp_shift_px]
  port :arbpc1_pcxdp_qsel1_pa => [:pcx_dp1, :arbpc1_pcxdp_qsel1_pa]
  port :arbpc1_pcxdp_qsel0_pa => [:pcx_dp1, :arbpc1_pcxdp_qsel0_pa]
  port :arbpc1_pcxdp_q0_hold_pa => [:pcx_dp1, :arbpc1_pcxdp_q0_hold_pa]
  port :arbpc1_pcxdp_grant_pa => [:pcx_dp1, :arbpc1_pcxdp_grant_pa]
  port :spc0_pcx_data_pa => [:pcx_dp1, :spc0_pcx_data_pa]
  port :spc1_pcx_data_pa => [:pcx_dp1, :spc1_pcx_data_pa]
  port :spc2_pcx_data_pa => [:pcx_dp1, :spc2_pcx_data_pa]
  port :spc3_pcx_data_pa => [:pcx_dp1, :spc3_pcx_data_pa]
  port :spc4_pcx_data_pa => [:pcx_dp1, :spc4_pcx_data_pa]
  port :spc5_pcx_data_pa => [:pcx_dp1, :spc5_pcx_data_pa]
  port :spc6_pcx_data_pa => [:pcx_dp1, :spc6_pcx_data_pa]
  port :spc7_pcx_data_pa => [:pcx_dp1, :spc7_pcx_data_pa]

  instance :pcx_dp3, PcxDp3
  port [:pcx_dp3, :pcx_scache3_data_px_l] => :pcx_dp3_pcx_scache3_data_px_l
  port :shiftenable => [:pcx_dp3, :shiftenable]
  port :pcx_dp3_scan_in => [:pcx_dp3, :scan_in]
  port :rclk => [:pcx_dp3, :rclk]
  port :arbpc3_pcxdp_shift_px => [:pcx_dp3, :arbpc3_pcxdp_shift_px]
  port :arbpc3_pcxdp_qsel1_pa => [:pcx_dp3, :arbpc3_pcxdp_qsel1_pa]
  port :arbpc3_pcxdp_qsel0_pa => [:pcx_dp3, :arbpc3_pcxdp_qsel0_pa]
  port :arbpc3_pcxdp_q0_hold_pa => [:pcx_dp3, :arbpc3_pcxdp_q0_hold_pa]
  port :arbpc3_pcxdp_grant_pa => [:pcx_dp3, :arbpc3_pcxdp_grant_pa]
  port :spc0_pcx_data_pa => [:pcx_dp3, :spc0_pcx_data_pa]
  port :spc1_pcx_data_pa => [:pcx_dp3, :spc1_pcx_data_pa]
  port :spc2_pcx_data_pa => [:pcx_dp3, :spc2_pcx_data_pa]
  port :spc3_pcx_data_pa => [:pcx_dp3, :spc3_pcx_data_pa]
  port :spc4_pcx_data_pa => [:pcx_dp3, :spc4_pcx_data_pa]
  port :spc5_pcx_data_pa => [:pcx_dp3, :spc5_pcx_data_pa]
  port :spc6_pcx_data_pa => [:pcx_dp3, :spc6_pcx_data_pa]
  port :spc7_pcx_data_pa => [:pcx_dp3, :spc7_pcx_data_pa]

  instance :pcx_dp4, PcxDp4
  port [:pcx_dp4, :pcx_io_data_px_l] => :pcx_dp4_pcx_io_data_px_l
  port :shiftenable => [:pcx_dp4, :shiftenable]
  port :pcx_dp4_scan_in => [:pcx_dp4, :scan_in]
  port :rclk => [:pcx_dp4, :rclk]
  port :arbpc4_pcxdp_shift_px => [:pcx_dp4, :arbpc4_pcxdp_shift_px]
  port :arbpc4_pcxdp_qsel1_pa => [:pcx_dp4, :arbpc4_pcxdp_qsel1_pa]
  port :arbpc4_pcxdp_qsel0_pa => [:pcx_dp4, :arbpc4_pcxdp_qsel0_pa]
  port :arbpc4_pcxdp_q0_hold_pa => [:pcx_dp4, :arbpc4_pcxdp_q0_hold_pa]
  port :arbpc4_pcxdp_grant_pa => [:pcx_dp4, :arbpc4_pcxdp_grant_pa]
  port :spc0_pcx_data_pa => [:pcx_dp4, :spc0_pcx_data_pa]
  port :spc1_pcx_data_pa => [:pcx_dp4, :spc1_pcx_data_pa]
  port :spc2_pcx_data_pa => [:pcx_dp4, :spc2_pcx_data_pa]
  port :spc3_pcx_data_pa => [:pcx_dp4, :spc3_pcx_data_pa]
  port :spc4_pcx_data_pa => [:pcx_dp4, :spc4_pcx_data_pa]
  port :spc5_pcx_data_pa => [:pcx_dp4, :spc5_pcx_data_pa]
  port :spc6_pcx_data_pa => [:pcx_dp4, :spc6_pcx_data_pa]
  port :spc7_pcx_data_pa => [:pcx_dp4, :spc7_pcx_data_pa]

  behavior do
    pcx_scache1_data_px_l <= pcx_dp1_pcx_scache1_data_px_l
    pcx_dp1_scan_in <= lit(0, width: 8)
    pcx_scache3_data_px_l <= pcx_dp3_pcx_scache3_data_px_l
    pcx_dp3_scan_in <= lit(0, width: 8)
    pcx_fpio_data_px_l <= pcx_dp4_pcx_io_data_px_l
    pcx_dp4_scan_in <= lit(0, width: 8)
    scan_out <= lit(0, width: 1)
  end
end
