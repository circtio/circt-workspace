# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn_syncp.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn_syncp.v:29 (fixed configuration)
class CtuClspClkgnSyncp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn_syncp"
  end

  output :tx_sync
  output :rx_sync
  input :cmp_clk
  input :start_clk_early_jl
  input :coin_cnt_en
  input :coin_cnt_ld
  input :clsp_sync_tx0, width: 5
  input :clsp_sync_tx1, width: 5
  input :clsp_sync_tx2, width: 5
  input :clsp_sync_rx0, width: 2
  input :clsp_sync_rx1, width: 2
  input :clsp_sync_rx2, width: 2
  input :clsp_sync_init, width: 5
  input :clsp_sync_period, width: 5

  wire :coin_tx_cnt_nxt, width: 5
  wire :coin_tx_cnt, width: 5
  wire :coin_tx_cnt_minus_1, width: 5
  wire :coin_tx0_cmp
  wire :coin_tx1_cmp
  wire :coin_tx2_cmp
  wire :tx_sync_nxt
  wire :coin_rx_cnt_nxt, width: 2
  wire :coin_rx_cnt, width: 2
  wire :coin_rx_cnt_plus_1, width: 2
  wire :coin_rx0_cmp
  wire :coin_rx1_cmp
  wire :coin_rx2_cmp
  wire :coin_rx_cnt0_en_nxt
  wire :coin_rx_cnt0_en
  wire :coin_rx_cnt1_en_nxt
  wire :coin_rx_cnt1_en
  wire :coin_rx_cnt2_en_nxt
  wire :coin_rx_cnt2_en
  wire :coin_rx_cnt_en
  wire :rx_sync_nxt

  instance :u_tx_sync, DffrlAsyncNs, SIZE: 1
  port :tx_sync_nxt => [:u_tx_sync, :din]
  port :cmp_clk => [:u_tx_sync, :clk]
  port :start_clk_early_jl => [:u_tx_sync, :rst_l]
  port [:u_tx_sync, :q] => :tx_sync

  instance :u_dffrle_coin_tx_cnt, DffrlAsyncNs33, SIZE: 5
  port :coin_tx_cnt_nxt => [:u_dffrle_coin_tx_cnt, :din]
  port :cmp_clk => [:u_dffrle_coin_tx_cnt, :clk]
  port :start_clk_early_jl => [:u_dffrle_coin_tx_cnt, :rst_l]
  port [:u_dffrle_coin_tx_cnt, :q] => :coin_tx_cnt

  instance :u_rx_sync, DffrlAsyncNs, SIZE: 1
  port :rx_sync_nxt => [:u_rx_sync, :din]
  port :cmp_clk => [:u_rx_sync, :clk]
  port :start_clk_early_jl => [:u_rx_sync, :rst_l]
  port [:u_rx_sync, :q] => :rx_sync

  instance :u_dff_coin_rx_cnt0_en, DffrlAsyncNs, SIZE: 1
  port :coin_rx_cnt0_en_nxt => [:u_dff_coin_rx_cnt0_en, :din]
  port :cmp_clk => [:u_dff_coin_rx_cnt0_en, :clk]
  port :start_clk_early_jl => [:u_dff_coin_rx_cnt0_en, :rst_l]
  port [:u_dff_coin_rx_cnt0_en, :q] => :coin_rx_cnt0_en

  instance :u_dff_coin_rx_cnt1_en, DffrlAsyncNs, SIZE: 1
  port :coin_rx_cnt1_en_nxt => [:u_dff_coin_rx_cnt1_en, :din]
  port :cmp_clk => [:u_dff_coin_rx_cnt1_en, :clk]
  port :start_clk_early_jl => [:u_dff_coin_rx_cnt1_en, :rst_l]
  port [:u_dff_coin_rx_cnt1_en, :q] => :coin_rx_cnt1_en

  instance :u_dff_coin_rx_cnt2_en, DffrlAsyncNs, SIZE: 1
  port :coin_rx_cnt2_en_nxt => [:u_dff_coin_rx_cnt2_en, :din]
  port :cmp_clk => [:u_dff_coin_rx_cnt2_en, :clk]
  port :start_clk_early_jl => [:u_dff_coin_rx_cnt2_en, :rst_l]
  port [:u_dff_coin_rx_cnt2_en, :q] => :coin_rx_cnt2_en

  instance :u_dffe_coin_rx_cnt, DffrlAsyncNs40, SIZE: 2
  port :coin_rx_cnt_nxt => [:u_dffe_coin_rx_cnt, :din]
  port :cmp_clk => [:u_dffe_coin_rx_cnt, :clk]
  port :start_clk_early_jl => [:u_dffe_coin_rx_cnt, :rst_l]
  port [:u_dffe_coin_rx_cnt, :q] => :coin_rx_cnt

  behavior do
    coin_tx0_cmp <= ((clsp_sync_tx0 == coin_tx_cnt) & coin_cnt_en)
    coin_tx1_cmp <= ((clsp_sync_tx1 == coin_tx_cnt) & coin_cnt_en)
    coin_tx2_cmp <= ((clsp_sync_tx2 == coin_tx_cnt) & coin_cnt_en)
    tx_sync_nxt <= ((coin_tx0_cmp | coin_tx1_cmp) | coin_tx2_cmp)
    coin_tx_cnt_minus_1 <= (coin_tx_cnt - lit(1, width: 5))
    coin_tx_cnt_nxt <= mux(coin_cnt_ld, clsp_sync_init, mux(reduce_or(coin_tx_cnt), coin_tx_cnt_minus_1, clsp_sync_period))
    coin_rx0_cmp <= ((clsp_sync_rx0 == coin_rx_cnt) & coin_rx_cnt0_en)
    coin_rx1_cmp <= ((clsp_sync_rx1 == coin_rx_cnt) & coin_rx_cnt1_en)
    coin_rx2_cmp <= ((clsp_sync_rx2 == coin_rx_cnt) & coin_rx_cnt2_en)
    rx_sync_nxt <= ((coin_rx0_cmp | coin_rx1_cmp) | coin_rx2_cmp)
    coin_rx_cnt_plus_1 <= (coin_rx_cnt + lit(1, width: 2)).resize(2)
    coin_rx_cnt_nxt <= mux((rx_sync | coin_cnt_ld), lit(0, width: 2), mux(coin_rx_cnt_en, coin_rx_cnt_plus_1, coin_rx_cnt))
    coin_rx_cnt0_en_nxt <= mux(coin_tx0_cmp, lit(1, width: 1), mux((coin_rx0_cmp | coin_cnt_ld), lit(0, width: 1), coin_rx_cnt0_en))
    coin_rx_cnt1_en_nxt <= mux(coin_tx1_cmp, lit(1, width: 1), mux((coin_rx1_cmp | coin_cnt_ld), lit(0, width: 1), coin_rx_cnt1_en))
    coin_rx_cnt2_en_nxt <= mux(coin_tx2_cmp, lit(1, width: 1), mux((coin_rx2_cmp | coin_cnt_ld), lit(0, width: 1), coin_rx_cnt2_en))
    coin_rx_cnt_en <= (((coin_rx_cnt0_en | coin_rx_cnt1_en) | coin_rx_cnt2_en) | coin_cnt_ld)
  end
end
