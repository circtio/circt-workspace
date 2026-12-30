# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cluster_header_sync.v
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

# design/sys/iop/common/rtl/cluster_header_sync.v:24 (fixed configuration)
class ClusterHeaderSync < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cluster_header_sync"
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

  instance :sync_wrapper, BwClkCclkSync
  port [:sync_wrapper, :dram_rx_sync_local] => :dram_rx_sync_local
  port [:sync_wrapper, :dram_tx_sync_local] => :dram_tx_sync_local
  port [:sync_wrapper, :jbus_rx_sync_local] => :jbus_rx_sync_local
  port [:sync_wrapper, :jbus_tx_sync_local] => :jbus_tx_sync_local
  port [:sync_wrapper, :so] => :so
  port :dram_rx_sync_global => [:sync_wrapper, :dram_rx_sync_global]
  port :dram_tx_sync_global => [:sync_wrapper, :dram_tx_sync_global]
  port :jbus_rx_sync_global => [:sync_wrapper, :jbus_rx_sync_global]
  port :jbus_tx_sync_global => [:sync_wrapper, :jbus_tx_sync_global]
  port :cmp_gclk => [:sync_wrapper, :cmp_gclk]
  port :cmp_rclk => [:sync_wrapper, :cmp_rclk]
  port :si => [:sync_wrapper, :si]
  port :se => [:sync_wrapper, :se]
end
