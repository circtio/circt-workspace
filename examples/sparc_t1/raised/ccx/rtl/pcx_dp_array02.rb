# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_dp_array02.v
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

# design/sys/iop/ccx/rtl/pcx_dp_array02.v:40 (fixed configuration)
class PcxDpArray02 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_dp_array02"
  end

  output :pcx_scache2_data_px_l, width: 124
  output :pcx_scache0_data_px_l, width: 124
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
  input :arbpc2_pcxdp_shift_px, width: 8
  input :arbpc2_pcxdp_qsel1_pa, width: 8
  input :arbpc2_pcxdp_qsel0_pa, width: 8
  input :arbpc2_pcxdp_q0_hold_pa, width: 8
  input :arbpc2_pcxdp_grant_pa, width: 8
  input :arbpc0_pcxdp_shift_px, width: 8
  input :arbpc0_pcxdp_qsel1_pa, width: 8
  input :arbpc0_pcxdp_qsel0_pa, width: 8
  input :arbpc0_pcxdp_q0_hold_pa, width: 8
  input :arbpc0_pcxdp_grant_pa, width: 8
  input :scan_in

  wire :pcx_dp0_pcx_scache0_data_px_l, width: 124
  wire :pcx_dp0_scan_in, width: 8
  wire :pcx_dp2_pcx_scache2_data_px_l, width: 124
  wire :pcx_dp2_scan_in, width: 8

  instance :pcx_dp0, PcxDp0
  port [:pcx_dp0, :pcx_scache0_data_px_l] => :pcx_dp0_pcx_scache0_data_px_l
  port :shiftenable => [:pcx_dp0, :shiftenable]
  port :pcx_dp0_scan_in => [:pcx_dp0, :scan_in]
  port :rclk => [:pcx_dp0, :rclk]
  port :arbpc0_pcxdp_shift_px => [:pcx_dp0, :arbpc0_pcxdp_shift_px]
  port :arbpc0_pcxdp_qsel1_pa => [:pcx_dp0, :arbpc0_pcxdp_qsel1_pa]
  port :arbpc0_pcxdp_qsel0_pa => [:pcx_dp0, :arbpc0_pcxdp_qsel0_pa]
  port :arbpc0_pcxdp_q0_hold_pa => [:pcx_dp0, :arbpc0_pcxdp_q0_hold_pa]
  port :arbpc0_pcxdp_grant_pa => [:pcx_dp0, :arbpc0_pcxdp_grant_pa]
  port :spc0_pcx_data_pa => [:pcx_dp0, :spc0_pcx_data_pa]
  port :spc1_pcx_data_pa => [:pcx_dp0, :spc1_pcx_data_pa]
  port :spc2_pcx_data_pa => [:pcx_dp0, :spc2_pcx_data_pa]
  port :spc3_pcx_data_pa => [:pcx_dp0, :spc3_pcx_data_pa]
  port :spc4_pcx_data_pa => [:pcx_dp0, :spc4_pcx_data_pa]
  port :spc5_pcx_data_pa => [:pcx_dp0, :spc5_pcx_data_pa]
  port :spc6_pcx_data_pa => [:pcx_dp0, :spc6_pcx_data_pa]
  port :spc7_pcx_data_pa => [:pcx_dp0, :spc7_pcx_data_pa]

  instance :pcx_dp2, PcxDp2
  port [:pcx_dp2, :pcx_scache2_data_px_l] => :pcx_dp2_pcx_scache2_data_px_l
  port :shiftenable => [:pcx_dp2, :shiftenable]
  port :pcx_dp2_scan_in => [:pcx_dp2, :scan_in]
  port :rclk => [:pcx_dp2, :rclk]
  port :arbpc2_pcxdp_shift_px => [:pcx_dp2, :arbpc2_pcxdp_shift_px]
  port :arbpc2_pcxdp_qsel1_pa => [:pcx_dp2, :arbpc2_pcxdp_qsel1_pa]
  port :arbpc2_pcxdp_qsel0_pa => [:pcx_dp2, :arbpc2_pcxdp_qsel0_pa]
  port :arbpc2_pcxdp_q0_hold_pa => [:pcx_dp2, :arbpc2_pcxdp_q0_hold_pa]
  port :arbpc2_pcxdp_grant_pa => [:pcx_dp2, :arbpc2_pcxdp_grant_pa]
  port :spc0_pcx_data_pa => [:pcx_dp2, :spc0_pcx_data_pa]
  port :spc1_pcx_data_pa => [:pcx_dp2, :spc1_pcx_data_pa]
  port :spc2_pcx_data_pa => [:pcx_dp2, :spc2_pcx_data_pa]
  port :spc3_pcx_data_pa => [:pcx_dp2, :spc3_pcx_data_pa]
  port :spc4_pcx_data_pa => [:pcx_dp2, :spc4_pcx_data_pa]
  port :spc5_pcx_data_pa => [:pcx_dp2, :spc5_pcx_data_pa]
  port :spc6_pcx_data_pa => [:pcx_dp2, :spc6_pcx_data_pa]
  port :spc7_pcx_data_pa => [:pcx_dp2, :spc7_pcx_data_pa]

  behavior do
    pcx_scache0_data_px_l <= pcx_dp0_pcx_scache0_data_px_l
    pcx_dp0_scan_in <= lit(0, width: 8)
    pcx_scache2_data_px_l <= pcx_dp2_pcx_scache2_data_px_l
    pcx_dp2_scan_in <= lit(0, width: 8)
    scan_out <= lit(0, width: 1)
  end
end
