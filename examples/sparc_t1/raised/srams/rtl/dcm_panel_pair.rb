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

# design/sys/iop/srams/rtl/bw_r_dcm.v:191 (fixed configuration)
class DcmPanelPair < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "dcm_panel_pair"
  end

  output :so
  output :bank_hit, width: 32
  output :rd_data0, width: 32
  output :rd_data1, width: 32
  input :cam_en, width: 2
  input :inv_mask0, width: 8
  input :inv_mask1, width: 8
  input :rclk
  input :rd_en, width: 2
  input :rst_l
  input :rst_tri_en
  input :rst_warm
  input :rw_addr0, width: 6
  input :rw_addr1, width: 6
  input :sehold
  input :wr_data0, width: 33
  input :wr_data1, width: 33
  input :wr_en, width: 2
  input :si
  input :se

  wire :lkup_hit0, width: 32
  wire :lkup_hit1, width: 32
  wire :rst_warm_d
  wire :panel0_lkup_hit, width: 32
  wire :panel0_rd_data, width: 32
  wire :panel0_rd_en
  wire :panel0_wr_en
  wire :panel0_cam_en
  wire :panel0_si
  wire :panel1_lkup_hit, width: 32
  wire :panel1_rd_data, width: 32
  wire :panel1_rd_en
  wire :panel1_wr_en
  wire :panel1_cam_en
  wire :panel1_si

  instance :panel0, DcmPanel
  port [:panel0, :lkup_hit] => :panel0_lkup_hit
  port [:panel0, :rd_data] => :panel0_rd_data
  port :panel0_rd_en => [:panel0, :rd_en]
  port :panel0_wr_en => [:panel0, :wr_en]
  port :panel0_cam_en => [:panel0, :cam_en]
  port :wr_data0 => [:panel0, :wr_data]
  port :rw_addr0 => [:panel0, :rw_addr]
  port :inv_mask0 => [:panel0, :inv_mask]
  port :rst_l => [:panel0, :rst_l]
  port :rclk => [:panel0, :rclk]
  port :rst_warm_d => [:panel0, :rst_warm]
  port :panel0_si => [:panel0, :si]
  port :se => [:panel0, :se]
  port :rst_tri_en => [:panel0, :rst_tri_en]
  port :sehold => [:panel0, :sehold]

  instance :panel1, DcmPanel
  port [:panel1, :lkup_hit] => :panel1_lkup_hit
  port [:panel1, :rd_data] => :panel1_rd_data
  port :panel1_rd_en => [:panel1, :rd_en]
  port :panel1_wr_en => [:panel1, :wr_en]
  port :panel1_cam_en => [:panel1, :cam_en]
  port :wr_data1 => [:panel1, :wr_data]
  port :rw_addr1 => [:panel1, :rw_addr]
  port :inv_mask1 => [:panel1, :inv_mask]
  port :rst_l => [:panel1, :rst_l]
  port :rclk => [:panel1, :rclk]
  port :rst_warm_d => [:panel1, :rst_warm]
  port :panel1_si => [:panel1, :si]
  port :se => [:panel1, :se]
  port :rst_tri_en => [:panel1, :rst_tri_en]
  port :sehold => [:panel1, :sehold]

  sequential clock: :rclk do
    rst_warm_d <= mux(sehold, rst_warm_d, rst_warm)
  end

  behavior do
    bank_hit <= (lkup_hit0 | lkup_hit1)
    lkup_hit0 <= panel0_lkup_hit
    rd_data0 <= panel0_rd_data
    panel0_rd_en <= rd_en[0]
    panel0_wr_en <= wr_en[0]
    panel0_cam_en <= cam_en[0]
    panel0_si <= lit(0, width: 1)
    lkup_hit1 <= panel1_lkup_hit
    rd_data1 <= panel1_rd_data
    panel1_rd_en <= rd_en[1]
    panel1_wr_en <= wr_en[1]
    panel1_cam_en <= cam_en[1]
    panel1_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end
