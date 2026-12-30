# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_sync_header.v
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

# design/sys/iop/ctu/common/rtl/ctu_sync_header.v:29 (fixed configuration)
class CtuSyncHeader < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_sync_header"
  end

  output :ctu_dram_tx_sync_early
  output :jbus_rx_sync
  output :jbus_tx_sync
  output :so
  input :cmp_clk
  input :cmp_gclk
  input :ctu_dram_tx_sync
  input :ctu_jbus_rx_sync
  input :ctu_jbus_tx_sync
  input :se
  input :si
  input :start_clk_early_jl

  wire :ctu_dram_tx_sync_dly1
  wire :ctu_dram_tx_sync_dly2
  wire :ctu_jbus_rx_sync_dly1
  wire :ctu_jbus_rx_sync_dly2
  wire :ctu_jbus_rx_sync_dly3
  wire :ctu_jbus_tx_sync_dly1
  wire :ctu_jbus_tx_sync_dly2
  wire :ctu_jbus_tx_sync_dly3
  wire :ctu_dram_tx_sync_early_nxt
  wire :jbus_tx_sync_nxt
  wire :jbus_rx_sync_nxt
  wire :jbus_tx_sync_local
  wire :jbus_rx_sync_local
  wire :dram_tx_sync_local
  wire :pulse_cnt_dn_nxt
  wire :pulse_cnt_nxt, width: 3
  wire :pulse_cnt, width: 3
  wire :pulse_filter
  wire :u_ctu_cluster_header_sync_dram_rx_sync_global

  instance :u_ctu_dram_tx_sync_dly1, DffNs, SIZE: 1
  port :ctu_dram_tx_sync => [:u_ctu_dram_tx_sync_dly1, :din]
  port :cmp_gclk => [:u_ctu_dram_tx_sync_dly1, :clk]
  port [:u_ctu_dram_tx_sync_dly1, :q] => :ctu_dram_tx_sync_dly1

  instance :u_ctu_jbus_tx_sync_dly1, DffNs, SIZE: 1
  port :ctu_jbus_tx_sync => [:u_ctu_jbus_tx_sync_dly1, :din]
  port :cmp_gclk => [:u_ctu_jbus_tx_sync_dly1, :clk]
  port [:u_ctu_jbus_tx_sync_dly1, :q] => :ctu_jbus_tx_sync_dly1

  instance :u_ctu_jbus_rx_sync_dly1, DffNs, SIZE: 1
  port :ctu_jbus_rx_sync => [:u_ctu_jbus_rx_sync_dly1, :din]
  port :cmp_gclk => [:u_ctu_jbus_rx_sync_dly1, :clk]
  port [:u_ctu_jbus_rx_sync_dly1, :q] => :ctu_jbus_rx_sync_dly1

  instance :u_ctu_dram_tx_sync_dly2, DffNs, SIZE: 1
  port :ctu_dram_tx_sync_dly1 => [:u_ctu_dram_tx_sync_dly2, :din]
  port :cmp_gclk => [:u_ctu_dram_tx_sync_dly2, :clk]
  port [:u_ctu_dram_tx_sync_dly2, :q] => :ctu_dram_tx_sync_dly2

  instance :u_ctu_jbus_tx_sync_dly2, DffNs, SIZE: 1
  port :ctu_jbus_tx_sync_dly1 => [:u_ctu_jbus_tx_sync_dly2, :din]
  port :cmp_gclk => [:u_ctu_jbus_tx_sync_dly2, :clk]
  port [:u_ctu_jbus_tx_sync_dly2, :q] => :ctu_jbus_tx_sync_dly2

  instance :u_ctu_jbus_rx_sync_dly2, DffNs, SIZE: 1
  port :ctu_jbus_rx_sync_dly1 => [:u_ctu_jbus_rx_sync_dly2, :din]
  port :cmp_gclk => [:u_ctu_jbus_rx_sync_dly2, :clk]
  port [:u_ctu_jbus_rx_sync_dly2, :q] => :ctu_jbus_rx_sync_dly2

  instance :u_ctu_jbus_tx_sync_dly3, DffNs, SIZE: 1
  port :ctu_jbus_tx_sync_dly2 => [:u_ctu_jbus_tx_sync_dly3, :din]
  port :cmp_gclk => [:u_ctu_jbus_tx_sync_dly3, :clk]
  port [:u_ctu_jbus_tx_sync_dly3, :q] => :ctu_jbus_tx_sync_dly3

  instance :u_ctu_jbus_rx_sync_dly3, DffNs, SIZE: 1
  port :ctu_jbus_rx_sync_dly2 => [:u_ctu_jbus_rx_sync_dly3, :din]
  port :cmp_gclk => [:u_ctu_jbus_rx_sync_dly3, :clk]
  port [:u_ctu_jbus_rx_sync_dly3, :q] => :ctu_jbus_rx_sync_dly3

  instance :u_ctu_cluster_header_sync, ClusterHeaderSync
  port [:u_ctu_cluster_header_sync, :dram_tx_sync_local] => :dram_tx_sync_local
  port [:u_ctu_cluster_header_sync, :jbus_rx_sync_local] => :jbus_rx_sync_local
  port [:u_ctu_cluster_header_sync, :jbus_tx_sync_local] => :jbus_tx_sync_local
  port [:u_ctu_cluster_header_sync, :so] => :so
  port :u_ctu_cluster_header_sync_dram_rx_sync_global => [:u_ctu_cluster_header_sync, :dram_rx_sync_global]
  port :ctu_dram_tx_sync_dly2 => [:u_ctu_cluster_header_sync, :dram_tx_sync_global]
  port :ctu_jbus_rx_sync_dly3 => [:u_ctu_cluster_header_sync, :jbus_rx_sync_global]
  port :ctu_jbus_tx_sync_dly3 => [:u_ctu_cluster_header_sync, :jbus_tx_sync_global]
  port :cmp_gclk => [:u_ctu_cluster_header_sync, :cmp_gclk]
  port :cmp_clk => [:u_ctu_cluster_header_sync, :cmp_rclk]
  port :si => [:u_ctu_cluster_header_sync, :si]
  port :se => [:u_ctu_cluster_header_sync, :se]

  instance :u_pulse_cnt, DffrlAsyncNs8, SIZE: 3
  port :pulse_cnt_nxt => [:u_pulse_cnt, :din]
  port :cmp_clk => [:u_pulse_cnt, :clk]
  port :start_clk_early_jl => [:u_pulse_cnt, :rst_l]
  port [:u_pulse_cnt, :q] => :pulse_cnt

  instance :u_filter_pulse, DffrlAsyncNs, SIZE: 1
  port :pulse_cnt_dn_nxt => [:u_filter_pulse, :din]
  port :cmp_clk => [:u_filter_pulse, :clk]
  port :start_clk_early_jl => [:u_filter_pulse, :rst_l]
  port [:u_filter_pulse, :q] => :pulse_filter

  instance :u_jbus_rx_sync, DffNs, SIZE: 1
  port :jbus_rx_sync_nxt => [:u_jbus_rx_sync, :din]
  port :cmp_clk => [:u_jbus_rx_sync, :clk]
  port [:u_jbus_rx_sync, :q] => :jbus_rx_sync

  instance :u_jbus_tx_sync, DffNs, SIZE: 1
  port :jbus_tx_sync_nxt => [:u_jbus_tx_sync, :din]
  port :cmp_clk => [:u_jbus_tx_sync, :clk]
  port [:u_jbus_tx_sync, :q] => :jbus_tx_sync

  instance :u_dram_tx_sync_early, DffNs, SIZE: 1
  port :ctu_dram_tx_sync_early_nxt => [:u_dram_tx_sync_early, :din]
  port :cmp_clk => [:u_dram_tx_sync_early, :clk]
  port [:u_dram_tx_sync_early, :q] => :ctu_dram_tx_sync_early

  behavior do
    pulse_cnt_dn_nxt <= (pulse_cnt == lit(7, width: 3))
    pulse_cnt_nxt <= mux((~pulse_cnt_dn_nxt), (pulse_cnt + lit(1, width: 3)).resize(3), pulse_cnt)
    jbus_rx_sync_nxt <= (jbus_rx_sync_local & pulse_filter)
    jbus_tx_sync_nxt <= (jbus_tx_sync_local & pulse_filter)
    ctu_dram_tx_sync_early_nxt <= (dram_tx_sync_local & pulse_filter)
    u_ctu_cluster_header_sync_dram_rx_sync_global <= lit(0, width: 1)
  end
end
