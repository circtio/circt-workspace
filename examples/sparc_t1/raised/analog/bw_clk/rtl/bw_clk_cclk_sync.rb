# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_cclk_sync.v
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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_cclk_sync.v:21 (fixed configuration)
class BwClkCclkSync < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_cclk_sync"
  end

  output :dram_rx_sync_local
  output :dram_tx_sync_local
  output :jbus_rx_sync_local
  output :jbus_tx_sync_local
  output :so
  input :dram_rx_sync_global
  input :dram_tx_sync_global
  input :jbus_rx_sync_global
  input :jbus_tx_sync_global
  input :cmp_gclk
  input :cmp_rclk
  input :si
  input :se

  wire :dram_rx_so
  wire :dram_tx_so
  wire :jbus_rx_so

  instance :dram_rx_synchronizer, SyncPulseSynchronizer
  port [:dram_rx_synchronizer, :sync_out] => :dram_rx_sync_local
  port [:dram_rx_synchronizer, :so] => :dram_rx_so
  port :dram_rx_sync_global => [:dram_rx_synchronizer, :async_in]
  port :cmp_gclk => [:dram_rx_synchronizer, :gclk]
  port :cmp_rclk => [:dram_rx_synchronizer, :rclk]
  port :si => [:dram_rx_synchronizer, :si]
  port :se => [:dram_rx_synchronizer, :se]

  instance :dram_tx_synchronizer, SyncPulseSynchronizer
  port [:dram_tx_synchronizer, :sync_out] => :dram_tx_sync_local
  port [:dram_tx_synchronizer, :so] => :dram_tx_so
  port :dram_tx_sync_global => [:dram_tx_synchronizer, :async_in]
  port :cmp_gclk => [:dram_tx_synchronizer, :gclk]
  port :cmp_rclk => [:dram_tx_synchronizer, :rclk]
  port :dram_rx_so => [:dram_tx_synchronizer, :si]
  port :se => [:dram_tx_synchronizer, :se]

  instance :jbus_rx_synchronizer, SyncPulseSynchronizer
  port [:jbus_rx_synchronizer, :sync_out] => :jbus_rx_sync_local
  port [:jbus_rx_synchronizer, :so] => :jbus_rx_so
  port :jbus_rx_sync_global => [:jbus_rx_synchronizer, :async_in]
  port :cmp_gclk => [:jbus_rx_synchronizer, :gclk]
  port :cmp_rclk => [:jbus_rx_synchronizer, :rclk]
  port :dram_tx_so => [:jbus_rx_synchronizer, :si]
  port :se => [:jbus_rx_synchronizer, :se]

  instance :jbus_tx_synchronizer, SyncPulseSynchronizer
  port [:jbus_tx_synchronizer, :sync_out] => :jbus_tx_sync_local
  port [:jbus_tx_synchronizer, :so] => :so
  port :jbus_tx_sync_global => [:jbus_tx_synchronizer, :async_in]
  port :cmp_gclk => [:jbus_tx_synchronizer, :gclk]
  port :cmp_rclk => [:jbus_tx_synchronizer, :rclk]
  port :jbus_rx_so => [:jbus_tx_synchronizer, :si]
  port :se => [:jbus_tx_synchronizer, :se]
end
