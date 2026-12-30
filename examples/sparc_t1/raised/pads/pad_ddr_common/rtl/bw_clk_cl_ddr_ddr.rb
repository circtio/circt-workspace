# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_cl_ddr_ddr.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_clk_cl_ddr_ddr.v:22 (fixed configuration)
class BwClkClDdrDdr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_cl_ddr_ddr"
  end

  input :phase_10ps
  output :physical_clock_disagree
  output :so
  output :rclk
  output :dbginit_l
  output :cluster_grst_l
  input :si
  input :se
  input :grst_l
  input :gdbginit_l
  input :gclk, width: 2
  input :cluster_cken
  input :arst_l
  input :arst2_l
  input :adbginit_l
  input :ddr_rclk

  wire :secondary_rclk
  wire :cluster_header0_gclk
  wire :cluster_header1_gclk
  wire :cluster_header1_grst_l
  wire :cluster_header1_adbginit_l
  wire :cluster_header1_gdbginit_l
  wire :cluster_header1_si
  wire :cluster_header1_se

  instance :cluster_header0, ClusterHeaderDup
  port [:cluster_header0, :dbginit_l] => :dbginit_l
  port [:cluster_header0, :cluster_grst_l] => :cluster_grst_l
  port [:cluster_header0, :rclk] => :rclk
  port [:cluster_header0, :so] => :so
  port :cluster_header0_gclk => [:cluster_header0, :gclk]
  port :cluster_cken => [:cluster_header0, :cluster_cken]
  port :arst_l => [:cluster_header0, :arst_l]
  port :grst_l => [:cluster_header0, :grst_l]
  port :adbginit_l => [:cluster_header0, :adbginit_l]
  port :gdbginit_l => [:cluster_header0, :gdbginit_l]
  port :si => [:cluster_header0, :si]
  port :se => [:cluster_header0, :se]
  port :phase_10ps => [:cluster_header0, :phase_10ps]

  instance :cluster_header1, ClusterHeaderDup
  port [:cluster_header1, :rclk] => :secondary_rclk
  port :cluster_header1_gclk => [:cluster_header1, :gclk]
  port :cluster_cken => [:cluster_header1, :cluster_cken]
  port :arst2_l => [:cluster_header1, :arst_l]
  port :cluster_header1_grst_l => [:cluster_header1, :grst_l]
  port :cluster_header1_adbginit_l => [:cluster_header1, :adbginit_l]
  port :cluster_header1_gdbginit_l => [:cluster_header1, :gdbginit_l]
  port :cluster_header1_si => [:cluster_header1, :si]
  port :cluster_header1_se => [:cluster_header1, :se]
  port :phase_10ps => [:cluster_header1, :phase_10ps]

  behavior do
    physical_clock_disagree <= (rclk ^ secondary_rclk)
    cluster_header0_gclk <= gclk[0]
    cluster_header1_gclk <= gclk[1]
    cluster_header1_grst_l <= lit(1, width: 1)
    cluster_header1_adbginit_l <= lit(1, width: 1)
    cluster_header1_gdbginit_l <= lit(1, width: 1)
    cluster_header1_si <= lit(1, width: 1)
    cluster_header1_se <= lit(0, width: 1)
  end
end
