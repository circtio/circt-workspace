# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_dcm.v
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

# design/sys/iop/srams/rtl/bw_r_dcm.v:29 (fixed configuration)
class BwRDcm < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_r_dcm"
  end

  output :row_hit, width: 32
  output :rd_data0, width: 32
  output :rd_data1, width: 32
  output :rd_data2, width: 32
  output :rd_data3, width: 32
  output :so_0
  output :so_1
  input :cam_en, width: 4
  input :inv_mask0, width: 8
  input :inv_mask1, width: 8
  input :inv_mask2, width: 8
  input :inv_mask3, width: 8
  input :si_0
  input :se_0
  input :si_1
  input :se_1
  input :sehold_0
  input :sehold_1
  input :rclk
  input :rd_en, width: 4
  input :rw_addr0, width: 6
  input :rw_addr1, width: 6
  input :rw_addr2, width: 6
  input :rw_addr3, width: 6
  input :rst_l_0
  input :rst_l_1
  input :rst_warm_0
  input :rst_warm_1
  input :wr_en, width: 4
  input :rst_tri_en_0
  input :rst_tri_en_1
  input :wr_data0, width: 33
  input :wr_data1, width: 33
  input :wr_data2, width: 33
  input :wr_data3, width: 33

  wire :bank1_hit, width: 32
  wire :bank0_hit, width: 32
  wire :panel_pair0_bank_hit, width: 32
  wire :panel_pair0_rd_data0, width: 32
  wire :panel_pair0_rd_data1, width: 32
  wire :panel_pair0_cam_en, width: 2
  wire :panel_pair0_rd_en, width: 2
  wire :panel_pair0_wr_en, width: 2
  wire :panel_pair0_si
  wire :panel_pair1_bank_hit, width: 32
  wire :panel_pair1_rd_data0, width: 32
  wire :panel_pair1_rd_data1, width: 32
  wire :panel_pair1_cam_en, width: 2
  wire :panel_pair1_rd_en, width: 2
  wire :panel_pair1_wr_en, width: 2
  wire :panel_pair1_si

  instance :panel_pair0, DcmPanelPair
  port [:panel_pair0, :bank_hit] => :panel_pair0_bank_hit
  port [:panel_pair0, :rd_data0] => :panel_pair0_rd_data0
  port [:panel_pair0, :rd_data1] => :panel_pair0_rd_data1
  port :panel_pair0_cam_en => [:panel_pair0, :cam_en]
  port :inv_mask0 => [:panel_pair0, :inv_mask0]
  port :inv_mask1 => [:panel_pair0, :inv_mask1]
  port :rclk => [:panel_pair0, :rclk]
  port :panel_pair0_rd_en => [:panel_pair0, :rd_en]
  port :rst_l_0 => [:panel_pair0, :rst_l]
  port :rst_tri_en_0 => [:panel_pair0, :rst_tri_en]
  port :rst_warm_0 => [:panel_pair0, :rst_warm]
  port :rw_addr0 => [:panel_pair0, :rw_addr0]
  port :rw_addr1 => [:panel_pair0, :rw_addr1]
  port :sehold_0 => [:panel_pair0, :sehold]
  port :wr_data0 => [:panel_pair0, :wr_data0]
  port :wr_data1 => [:panel_pair0, :wr_data1]
  port :panel_pair0_wr_en => [:panel_pair0, :wr_en]
  port :panel_pair0_si => [:panel_pair0, :si]
  port :se_0 => [:panel_pair0, :se]

  instance :panel_pair1, DcmPanelPair
  port [:panel_pair1, :bank_hit] => :panel_pair1_bank_hit
  port [:panel_pair1, :rd_data0] => :panel_pair1_rd_data0
  port [:panel_pair1, :rd_data1] => :panel_pair1_rd_data1
  port :panel_pair1_cam_en => [:panel_pair1, :cam_en]
  port :inv_mask2 => [:panel_pair1, :inv_mask0]
  port :inv_mask3 => [:panel_pair1, :inv_mask1]
  port :rclk => [:panel_pair1, :rclk]
  port :panel_pair1_rd_en => [:panel_pair1, :rd_en]
  port :rst_l_1 => [:panel_pair1, :rst_l]
  port :rst_tri_en_1 => [:panel_pair1, :rst_tri_en]
  port :rst_warm_1 => [:panel_pair1, :rst_warm]
  port :rw_addr2 => [:panel_pair1, :rw_addr0]
  port :rw_addr3 => [:panel_pair1, :rw_addr1]
  port :sehold_1 => [:panel_pair1, :sehold]
  port :wr_data2 => [:panel_pair1, :wr_data0]
  port :wr_data3 => [:panel_pair1, :wr_data1]
  port :panel_pair1_wr_en => [:panel_pair1, :wr_en]
  port :panel_pair1_si => [:panel_pair1, :si]
  port :se_1 => [:panel_pair1, :se]

  behavior do
    row_hit <= (bank1_hit | bank0_hit)
    bank0_hit <= panel_pair0_bank_hit
    rd_data0 <= panel_pair0_rd_data0
    rd_data1 <= panel_pair0_rd_data1
    panel_pair0_cam_en <= cam_en[1..0]
    panel_pair0_rd_en <= rd_en[1..0]
    panel_pair0_wr_en <= wr_en[1..0]
    panel_pair0_si <= lit(0, width: 1)
    bank1_hit <= panel_pair1_bank_hit
    rd_data2 <= panel_pair1_rd_data0
    rd_data3 <= panel_pair1_rd_data1
    panel_pair1_cam_en <= cam_en[3..2]
    panel_pair1_rd_en <= rd_en[3..2]
    panel_pair1_wr_en <= wr_en[3..2]
    panel_pair1_si <= lit(0, width: 1)
    so_0 <= lit(0, width: 1)
    so_1 <= lit(0, width: 1)
  end
end
