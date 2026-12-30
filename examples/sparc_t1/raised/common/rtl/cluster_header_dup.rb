# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cluster_header_dup.v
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

# design/sys/iop/common/rtl/cluster_header_dup.v:26 (fixed configuration)
class ClusterHeaderDup < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "cluster_header_dup"
  end

  output :dbginit_l
  output :cluster_grst_l
  output :rclk
  output :so
  input :gclk
  input :cluster_cken
  input :arst_l
  input :grst_l
  input :adbginit_l
  input :gdbginit_l
  input :si
  input :se
  input :phase_10ps

  wire :pre_sync_enable
  wire :sync_enable
  wire :rst_sync_so
  wire :rclk_reg
  wire :sync_cluster_master_s_l
  wire :sync_cluster_master_se
  wire :sync_cluster_master_sd

  instance :sync_cluster_master, BwU1Soffasr2x
  port [:sync_cluster_master, :q] => :pre_sync_enable
  port :gclk => [:sync_cluster_master, :ck]
  port :cluster_cken => [:sync_cluster_master, :d]
  port :arst_l => [:sync_cluster_master, :r_l]
  port :sync_cluster_master_s_l => [:sync_cluster_master, :s_l]
  port :sync_cluster_master_se => [:sync_cluster_master, :se]
  port :sync_cluster_master_sd => [:sync_cluster_master, :sd]

  instance :sync_cluster_slave, BwClkCclkScanlasr2x
  port [:sync_cluster_slave, :so] => :sync_enable
  port :pre_sync_enable => [:sync_cluster_slave, :sd]
  port :gclk => [:sync_cluster_slave, :ck]
  port :arst_l => [:sync_cluster_slave, :r_l]

  instance :rst_repeater, SynchronizerAsr
  port [:rst_repeater, :sync_out] => :cluster_grst_l
  port [:rst_repeater, :so] => :rst_sync_so
  port :grst_l => [:rst_repeater, :async_in]
  port :gclk => [:rst_repeater, :gclk]
  port :rclk => [:rst_repeater, :rclk]
  port :arst_l => [:rst_repeater, :arst_l]
  port :si => [:rst_repeater, :si]
  port :se => [:rst_repeater, :se]

  instance :dbginit_repeater, SynchronizerAsrDup
  port [:dbginit_repeater, :sync_out] => :dbginit_l
  port [:dbginit_repeater, :so] => :so
  port :gdbginit_l => [:dbginit_repeater, :async_in]
  port :gclk => [:dbginit_repeater, :gclk]
  port :rclk => [:dbginit_repeater, :rclk]
  port :adbginit_l => [:dbginit_repeater, :arst_l]
  port :rst_sync_so => [:dbginit_repeater, :si]
  port :se => [:dbginit_repeater, :se]

  sequential clock: :phase_10ps do
    rclk_reg <= (gclk & sync_enable)
  end

  behavior do
    rclk <= rclk_reg
    sync_cluster_master_s_l <= lit(1, width: 1)
    sync_cluster_master_se <= lit(0, width: 1)
    sync_cluster_master_sd <= lit(0, width: 1)
  end
end
