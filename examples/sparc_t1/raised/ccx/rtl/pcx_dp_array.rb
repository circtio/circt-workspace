# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_dp_array.v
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

# design/sys/iop/ccx/rtl/pcx_dp_array.v:40 (fixed configuration)
class PcxDpArray < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_dp_array"
  end

  output :pcx_scache3_data_px_l, width: 124
  output :pcx_scache2_data_px_l, width: 124
  output :pcx_scache1_data_px_l, width: 124
  output :pcx_scache0_data_px_l, width: 124
  output :pcx_fpio_data_px_l, width: 124
  output :pcx_dp_array134_so_0
  output :pcx_dp_array02_so_1
  input :spc7_pcx_data_pa, width: 124
  input :spc6_pcx_data_pa, width: 124
  input :spc5_pcx_data_pa, width: 124
  input :spc4_pcx_data_pa, width: 124
  input :spc3_pcx_data_pa, width: 124
  input :spc2_pcx_data_pa, width: 124
  input :spc1_pcx_data_pa, width: 124
  input :spc0_pcx_data_pa, width: 124
  input :si_1
  input :si_0
  input :se_buf1_top
  input :se_buf1_bottom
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
  input :arbpc2_pcxdp_shift_px, width: 8
  input :arbpc2_pcxdp_qsel1_pa, width: 8
  input :arbpc2_pcxdp_qsel0_pa, width: 8
  input :arbpc2_pcxdp_q0_hold_pa, width: 8
  input :arbpc2_pcxdp_grant_pa, width: 8
  input :arbpc1_pcxdp_shift_px, width: 8
  input :arbpc1_pcxdp_qsel1_pa, width: 8
  input :arbpc1_pcxdp_qsel0_pa, width: 8
  input :arbpc1_pcxdp_q0_hold_pa, width: 8
  input :arbpc1_pcxdp_grant_pa, width: 8
  input :arbpc0_pcxdp_shift_px, width: 8
  input :arbpc0_pcxdp_qsel1_pa, width: 8
  input :arbpc0_pcxdp_qsel0_pa, width: 8
  input :arbpc0_pcxdp_q0_hold_pa, width: 8
  input :arbpc0_pcxdp_grant_pa, width: 8

  wire :pcx_dp_array02_pcx_scache2_data_px_l, width: 124
  wire :pcx_dp_array02_pcx_scache0_data_px_l, width: 124
  wire :pcx_dp_array134_pcx_scache3_data_px_l, width: 124
  wire :pcx_dp_array134_pcx_scache1_data_px_l, width: 124
  wire :pcx_dp_array134_pcx_fpio_data_px_l, width: 124

  instance :pcx_dp_array02, PcxDpArray02
  port [:pcx_dp_array02, :pcx_scache2_data_px_l] => :pcx_dp_array02_pcx_scache2_data_px_l
  port [:pcx_dp_array02, :pcx_scache0_data_px_l] => :pcx_dp_array02_pcx_scache0_data_px_l
  port [:pcx_dp_array02, :scan_out] => :pcx_dp_array02_so_1
  port :spc7_pcx_data_pa => [:pcx_dp_array02, :spc7_pcx_data_pa]
  port :spc6_pcx_data_pa => [:pcx_dp_array02, :spc6_pcx_data_pa]
  port :spc5_pcx_data_pa => [:pcx_dp_array02, :spc5_pcx_data_pa]
  port :spc4_pcx_data_pa => [:pcx_dp_array02, :spc4_pcx_data_pa]
  port :spc3_pcx_data_pa => [:pcx_dp_array02, :spc3_pcx_data_pa]
  port :spc2_pcx_data_pa => [:pcx_dp_array02, :spc2_pcx_data_pa]
  port :spc1_pcx_data_pa => [:pcx_dp_array02, :spc1_pcx_data_pa]
  port :spc0_pcx_data_pa => [:pcx_dp_array02, :spc0_pcx_data_pa]
  port :se_buf1_top => [:pcx_dp_array02, :shiftenable]
  port :rclk => [:pcx_dp_array02, :rclk]
  port :arbpc2_pcxdp_shift_px => [:pcx_dp_array02, :arbpc2_pcxdp_shift_px]
  port :arbpc2_pcxdp_qsel1_pa => [:pcx_dp_array02, :arbpc2_pcxdp_qsel1_pa]
  port :arbpc2_pcxdp_qsel0_pa => [:pcx_dp_array02, :arbpc2_pcxdp_qsel0_pa]
  port :arbpc2_pcxdp_q0_hold_pa => [:pcx_dp_array02, :arbpc2_pcxdp_q0_hold_pa]
  port :arbpc2_pcxdp_grant_pa => [:pcx_dp_array02, :arbpc2_pcxdp_grant_pa]
  port :arbpc0_pcxdp_shift_px => [:pcx_dp_array02, :arbpc0_pcxdp_shift_px]
  port :arbpc0_pcxdp_qsel1_pa => [:pcx_dp_array02, :arbpc0_pcxdp_qsel1_pa]
  port :arbpc0_pcxdp_qsel0_pa => [:pcx_dp_array02, :arbpc0_pcxdp_qsel0_pa]
  port :arbpc0_pcxdp_q0_hold_pa => [:pcx_dp_array02, :arbpc0_pcxdp_q0_hold_pa]
  port :arbpc0_pcxdp_grant_pa => [:pcx_dp_array02, :arbpc0_pcxdp_grant_pa]
  port :si_1 => [:pcx_dp_array02, :scan_in]

  instance :pcx_dp_array134, PcxDpArray134
  port [:pcx_dp_array134, :pcx_scache3_data_px_l] => :pcx_dp_array134_pcx_scache3_data_px_l
  port [:pcx_dp_array134, :pcx_scache1_data_px_l] => :pcx_dp_array134_pcx_scache1_data_px_l
  port [:pcx_dp_array134, :pcx_fpio_data_px_l] => :pcx_dp_array134_pcx_fpio_data_px_l
  port [:pcx_dp_array134, :scan_out] => :pcx_dp_array134_so_0
  port :spc7_pcx_data_pa => [:pcx_dp_array134, :spc7_pcx_data_pa]
  port :spc6_pcx_data_pa => [:pcx_dp_array134, :spc6_pcx_data_pa]
  port :spc5_pcx_data_pa => [:pcx_dp_array134, :spc5_pcx_data_pa]
  port :spc4_pcx_data_pa => [:pcx_dp_array134, :spc4_pcx_data_pa]
  port :spc3_pcx_data_pa => [:pcx_dp_array134, :spc3_pcx_data_pa]
  port :spc2_pcx_data_pa => [:pcx_dp_array134, :spc2_pcx_data_pa]
  port :spc1_pcx_data_pa => [:pcx_dp_array134, :spc1_pcx_data_pa]
  port :spc0_pcx_data_pa => [:pcx_dp_array134, :spc0_pcx_data_pa]
  port :se_buf1_bottom => [:pcx_dp_array134, :shiftenable]
  port :rclk => [:pcx_dp_array134, :rclk]
  port :arbpc4_pcxdp_shift_px => [:pcx_dp_array134, :arbpc4_pcxdp_shift_px]
  port :arbpc4_pcxdp_qsel1_pa => [:pcx_dp_array134, :arbpc4_pcxdp_qsel1_pa]
  port :arbpc4_pcxdp_qsel0_pa => [:pcx_dp_array134, :arbpc4_pcxdp_qsel0_pa]
  port :arbpc4_pcxdp_q0_hold_pa => [:pcx_dp_array134, :arbpc4_pcxdp_q0_hold_pa]
  port :arbpc4_pcxdp_grant_pa => [:pcx_dp_array134, :arbpc4_pcxdp_grant_pa]
  port :arbpc3_pcxdp_shift_px => [:pcx_dp_array134, :arbpc3_pcxdp_shift_px]
  port :arbpc3_pcxdp_qsel1_pa => [:pcx_dp_array134, :arbpc3_pcxdp_qsel1_pa]
  port :arbpc3_pcxdp_qsel0_pa => [:pcx_dp_array134, :arbpc3_pcxdp_qsel0_pa]
  port :arbpc3_pcxdp_q0_hold_pa => [:pcx_dp_array134, :arbpc3_pcxdp_q0_hold_pa]
  port :arbpc3_pcxdp_grant_pa => [:pcx_dp_array134, :arbpc3_pcxdp_grant_pa]
  port :arbpc1_pcxdp_shift_px => [:pcx_dp_array134, :arbpc1_pcxdp_shift_px]
  port :arbpc1_pcxdp_qsel1_pa => [:pcx_dp_array134, :arbpc1_pcxdp_qsel1_pa]
  port :arbpc1_pcxdp_qsel0_pa => [:pcx_dp_array134, :arbpc1_pcxdp_qsel0_pa]
  port :arbpc1_pcxdp_q0_hold_pa => [:pcx_dp_array134, :arbpc1_pcxdp_q0_hold_pa]
  port :arbpc1_pcxdp_grant_pa => [:pcx_dp_array134, :arbpc1_pcxdp_grant_pa]
  port :si_0 => [:pcx_dp_array134, :scan_in]

  behavior do
    pcx_scache2_data_px_l <= pcx_dp_array02_pcx_scache2_data_px_l
    pcx_scache0_data_px_l <= pcx_dp_array02_pcx_scache0_data_px_l
    pcx_scache3_data_px_l <= pcx_dp_array134_pcx_scache3_data_px_l
    pcx_scache1_data_px_l <= pcx_dp_array134_pcx_scache1_data_px_l
    pcx_fpio_data_px_l <= pcx_dp_array134_pcx_fpio_data_px_l
  end
end
