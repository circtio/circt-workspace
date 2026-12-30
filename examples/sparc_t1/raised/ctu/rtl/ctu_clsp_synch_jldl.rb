# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_synch_jldl.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_synch_jldl.v:28 (fixed configuration)
class CtuClspSynchJldl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_synch_jldl"
  end

  output :ctu_dram13_dram_cken_dl
  output :ctu_dram02_dram_cken_dl
  output :ctu_dll3_byp_val, width: 5
  output :ctu_dll3_byp_l
  output :ctu_dll2_byp_val, width: 5
  output :ctu_dll2_byp_l
  output :ctu_dll1_byp_val, width: 5
  output :ctu_dll1_byp_l
  output :ctu_dll0_byp_val, width: 5
  output :ctu_dll0_byp_l
  output :ctu_ddr3_dram_cken_dl
  output :ctu_ddr3_dll_delayctr, width: 3
  output :ctu_ddr2_dram_cken_dl
  output :ctu_ddr2_dll_delayctr, width: 3
  output :ctu_ddr1_dram_cken_dl
  output :ctu_ddr1_dll_delayctr, width: 3
  output :ctu_ddr0_dram_cken_dl
  output :ctu_ddr0_dll_delayctr, width: 3
  output :ctu_ddr0_iodll_rst_l
  output :ctu_ddr1_iodll_rst_l
  output :ctu_ddr2_iodll_rst_l
  output :ctu_ddr3_iodll_rst_l
  output :start_clk_dl
  input :ctu_dram13_cken_cl
  input :ctu_dram02_cken_cl
  input :ctu_dll3_byp_val_jl, width: 5
  input :ctu_dll3_byp_l_jl
  input :ctu_dll2_byp_val_jl, width: 5
  input :ctu_dll2_byp_l_jl
  input :ctu_dll1_byp_val_jl, width: 5
  input :ctu_dll1_byp_l_jl
  input :ctu_dll0_byp_val_jl, width: 5
  input :ctu_dll0_byp_l_jl
  input :ctu_ddr3_iodll_rst_jl_l
  input :ctu_ddr3_dll_delayctr_jl, width: 3
  input :ctu_ddr3_cken_cl
  input :ctu_ddr2_iodll_rst_jl_l
  input :ctu_ddr2_dll_delayctr_jl, width: 3
  input :ctu_ddr2_cken_cl
  input :ctu_ddr1_iodll_rst_jl_l
  input :ctu_ddr1_dll_delayctr_jl, width: 3
  input :ctu_ddr1_cken_cl
  input :ctu_ddr0_iodll_rst_jl_l
  input :ctu_ddr0_dll_delayctr_jl, width: 3
  input :ctu_ddr0_cken_cl
  input :coin_edge
  input :cmp_clk
  input :jbus_rx_sync
  input :start_clk_cl
  input :io_pwron_rst_l
  input :ctu_dram_tx_sync_early

  wire :jbus_rx_sync_gated
  wire :u_ctu_ddr0_dll_delayctr_syncdata, width: 3
  wire :u_ctu_ddr1_dll_delayctr_syncdata, width: 3
  wire :u_ctu_ddr2_dll_delayctr_syncdata, width: 3
  wire :u_ctu_ddr3_dll_delayctr_syncdata, width: 3
  wire :u_ctu_dll0_byp_val_syncdata, width: 5
  wire :u_ctu_dll1_byp_val_syncdata, width: 5
  wire :u_ctu_dll2_byp_val_syncdata, width: 5
  wire :u_ctu_dll3_byp_val_syncdata, width: 5

  instance :u_start_clk_dl, DffrleNs28, SIZE: 1
  port :start_clk_cl => [:u_start_clk_dl, :din]
  port :start_clk_cl => [:u_start_clk_dl, :rst_l]
  port :ctu_dram_tx_sync_early => [:u_start_clk_dl, :en]
  port :cmp_clk => [:u_start_clk_dl, :clk]
  port [:u_start_clk_dl, :q] => :start_clk_dl

  instance :u_ctu_dram02_dram_cken, CtuSynchClDl, SIZE: 1
  port [:u_ctu_dram02_dram_cken, :syncdata] => :ctu_dram02_dram_cken_dl
  port :cmp_clk => [:u_ctu_dram02_dram_cken, :cmp_clk]
  port :ctu_dram_tx_sync_early => [:u_ctu_dram02_dram_cken, :ctu_dram_tx_sync_early]
  port :ctu_dram02_cken_cl => [:u_ctu_dram02_dram_cken, :presyncdata]

  instance :u_ctu_dram13_dram_cken, CtuSynchClDl, SIZE: 1
  port [:u_ctu_dram13_dram_cken, :syncdata] => :ctu_dram13_dram_cken_dl
  port :cmp_clk => [:u_ctu_dram13_dram_cken, :cmp_clk]
  port :ctu_dram_tx_sync_early => [:u_ctu_dram13_dram_cken, :ctu_dram_tx_sync_early]
  port :ctu_dram13_cken_cl => [:u_ctu_dram13_dram_cken, :presyncdata]

  instance :u_ctu_ddr0_dll_delayctr, CtuSynchJlDl, SIZE: 3
  port [:u_ctu_ddr0_dll_delayctr, :syncdata] => :u_ctu_ddr0_dll_delayctr_syncdata
  port :cmp_clk => [:u_ctu_ddr0_dll_delayctr, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_ddr0_dll_delayctr, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_ddr0_dll_delayctr, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_ddr0_dll_delayctr, :arst_l]
  port :ctu_ddr0_dll_delayctr_jl => [:u_ctu_ddr0_dll_delayctr, :presyncdata]

  instance :u_ctu_ddr1_dll_delayctr, CtuSynchJlDl, SIZE: 3
  port [:u_ctu_ddr1_dll_delayctr, :syncdata] => :u_ctu_ddr1_dll_delayctr_syncdata
  port :cmp_clk => [:u_ctu_ddr1_dll_delayctr, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_ddr1_dll_delayctr, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_ddr1_dll_delayctr, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_ddr1_dll_delayctr, :arst_l]
  port :ctu_ddr1_dll_delayctr_jl => [:u_ctu_ddr1_dll_delayctr, :presyncdata]

  instance :u_ctu_ddr2_dll_delayctr, CtuSynchJlDl, SIZE: 3
  port [:u_ctu_ddr2_dll_delayctr, :syncdata] => :u_ctu_ddr2_dll_delayctr_syncdata
  port :cmp_clk => [:u_ctu_ddr2_dll_delayctr, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_ddr2_dll_delayctr, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_ddr2_dll_delayctr, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_ddr2_dll_delayctr, :arst_l]
  port :ctu_ddr2_dll_delayctr_jl => [:u_ctu_ddr2_dll_delayctr, :presyncdata]

  instance :u_ctu_ddr3_dll_delayctr, CtuSynchJlDl, SIZE: 3
  port [:u_ctu_ddr3_dll_delayctr, :syncdata] => :u_ctu_ddr3_dll_delayctr_syncdata
  port :cmp_clk => [:u_ctu_ddr3_dll_delayctr, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_ddr3_dll_delayctr, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_ddr3_dll_delayctr, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_ddr3_dll_delayctr, :arst_l]
  port :ctu_ddr3_dll_delayctr_jl => [:u_ctu_ddr3_dll_delayctr, :presyncdata]

  instance :u_ctu_dll0_byp_l, CtuSynchJlDl170, SIZE: 1
  port [:u_ctu_dll0_byp_l, :syncdata] => :ctu_dll0_byp_l
  port :cmp_clk => [:u_ctu_dll0_byp_l, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_dll0_byp_l, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_dll0_byp_l, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_dll0_byp_l, :arst_l]
  port :ctu_dll0_byp_l_jl => [:u_ctu_dll0_byp_l, :presyncdata]

  instance :u_ctu_dll1_byp_l, CtuSynchJlDl170, SIZE: 1
  port [:u_ctu_dll1_byp_l, :syncdata] => :ctu_dll1_byp_l
  port :cmp_clk => [:u_ctu_dll1_byp_l, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_dll1_byp_l, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_dll1_byp_l, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_dll1_byp_l, :arst_l]
  port :ctu_dll1_byp_l_jl => [:u_ctu_dll1_byp_l, :presyncdata]

  instance :u_ctu_dll2_byp_l, CtuSynchJlDl170, SIZE: 1
  port [:u_ctu_dll2_byp_l, :syncdata] => :ctu_dll2_byp_l
  port :cmp_clk => [:u_ctu_dll2_byp_l, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_dll2_byp_l, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_dll2_byp_l, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_dll2_byp_l, :arst_l]
  port :ctu_dll2_byp_l_jl => [:u_ctu_dll2_byp_l, :presyncdata]

  instance :u_ctu_dll3_byp_l, CtuSynchJlDl170, SIZE: 1
  port [:u_ctu_dll3_byp_l, :syncdata] => :ctu_dll3_byp_l
  port :cmp_clk => [:u_ctu_dll3_byp_l, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_dll3_byp_l, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_dll3_byp_l, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_dll3_byp_l, :arst_l]
  port :ctu_dll3_byp_l_jl => [:u_ctu_dll3_byp_l, :presyncdata]

  instance :u_ctu_dll0_byp_val, CtuSynchJlDl171, SIZE: 5
  port [:u_ctu_dll0_byp_val, :syncdata] => :u_ctu_dll0_byp_val_syncdata
  port :cmp_clk => [:u_ctu_dll0_byp_val, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_dll0_byp_val, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_dll0_byp_val, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_dll0_byp_val, :arst_l]
  port :ctu_dll0_byp_val_jl => [:u_ctu_dll0_byp_val, :presyncdata]

  instance :u_ctu_dll1_byp_val, CtuSynchJlDl171, SIZE: 5
  port [:u_ctu_dll1_byp_val, :syncdata] => :u_ctu_dll1_byp_val_syncdata
  port :cmp_clk => [:u_ctu_dll1_byp_val, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_dll1_byp_val, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_dll1_byp_val, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_dll1_byp_val, :arst_l]
  port :ctu_dll1_byp_val_jl => [:u_ctu_dll1_byp_val, :presyncdata]

  instance :u_ctu_dll2_byp_val, CtuSynchJlDl171, SIZE: 5
  port [:u_ctu_dll2_byp_val, :syncdata] => :u_ctu_dll2_byp_val_syncdata
  port :cmp_clk => [:u_ctu_dll2_byp_val, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_dll2_byp_val, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_dll2_byp_val, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_dll2_byp_val, :arst_l]
  port :ctu_dll2_byp_val_jl => [:u_ctu_dll2_byp_val, :presyncdata]

  instance :u_ctu_dll3_byp_val, CtuSynchJlDl171, SIZE: 5
  port [:u_ctu_dll3_byp_val, :syncdata] => :u_ctu_dll3_byp_val_syncdata
  port :cmp_clk => [:u_ctu_dll3_byp_val, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_dll3_byp_val, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_dll3_byp_val, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_dll3_byp_val, :arst_l]
  port :ctu_dll3_byp_val_jl => [:u_ctu_dll3_byp_val, :presyncdata]

  instance :u_ctu_ddr0_dram_cken, CtuSynchClDl, SIZE: 1
  port [:u_ctu_ddr0_dram_cken, :syncdata] => :ctu_ddr0_dram_cken_dl
  port :cmp_clk => [:u_ctu_ddr0_dram_cken, :cmp_clk]
  port :ctu_dram_tx_sync_early => [:u_ctu_ddr0_dram_cken, :ctu_dram_tx_sync_early]
  port :ctu_ddr0_cken_cl => [:u_ctu_ddr0_dram_cken, :presyncdata]

  instance :u_ctu_ddr1_dram_cken, CtuSynchClDl, SIZE: 1
  port [:u_ctu_ddr1_dram_cken, :syncdata] => :ctu_ddr1_dram_cken_dl
  port :cmp_clk => [:u_ctu_ddr1_dram_cken, :cmp_clk]
  port :ctu_dram_tx_sync_early => [:u_ctu_ddr1_dram_cken, :ctu_dram_tx_sync_early]
  port :ctu_ddr1_cken_cl => [:u_ctu_ddr1_dram_cken, :presyncdata]

  instance :u_ctu_ddr2_dram_cken, CtuSynchClDl, SIZE: 1
  port [:u_ctu_ddr2_dram_cken, :syncdata] => :ctu_ddr2_dram_cken_dl
  port :cmp_clk => [:u_ctu_ddr2_dram_cken, :cmp_clk]
  port :ctu_dram_tx_sync_early => [:u_ctu_ddr2_dram_cken, :ctu_dram_tx_sync_early]
  port :ctu_ddr2_cken_cl => [:u_ctu_ddr2_dram_cken, :presyncdata]

  instance :u_ctu_ddr3_dram_cken, CtuSynchClDl, SIZE: 1
  port [:u_ctu_ddr3_dram_cken, :syncdata] => :ctu_ddr3_dram_cken_dl
  port :cmp_clk => [:u_ctu_ddr3_dram_cken, :cmp_clk]
  port :ctu_dram_tx_sync_early => [:u_ctu_ddr3_dram_cken, :ctu_dram_tx_sync_early]
  port :ctu_ddr3_cken_cl => [:u_ctu_ddr3_dram_cken, :presyncdata]

  instance :u_ctu_ddr0_iodll_rst_dl_l, CtuSynchJlDl170, SIZE: 1
  port [:u_ctu_ddr0_iodll_rst_dl_l, :syncdata] => :ctu_ddr0_iodll_rst_l
  port :cmp_clk => [:u_ctu_ddr0_iodll_rst_dl_l, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_ddr0_iodll_rst_dl_l, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_ddr0_iodll_rst_dl_l, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_ddr0_iodll_rst_dl_l, :arst_l]
  port :ctu_ddr0_iodll_rst_jl_l => [:u_ctu_ddr0_iodll_rst_dl_l, :presyncdata]

  instance :u_ctu_ddr1_iodll_rst_dl_l, CtuSynchJlDl170, SIZE: 1
  port [:u_ctu_ddr1_iodll_rst_dl_l, :syncdata] => :ctu_ddr1_iodll_rst_l
  port :cmp_clk => [:u_ctu_ddr1_iodll_rst_dl_l, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_ddr1_iodll_rst_dl_l, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_ddr1_iodll_rst_dl_l, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_ddr1_iodll_rst_dl_l, :arst_l]
  port :ctu_ddr1_iodll_rst_jl_l => [:u_ctu_ddr1_iodll_rst_dl_l, :presyncdata]

  instance :u_ctu_ddr2_iodll_rst_dl_l, CtuSynchJlDl170, SIZE: 1
  port [:u_ctu_ddr2_iodll_rst_dl_l, :syncdata] => :ctu_ddr2_iodll_rst_l
  port :cmp_clk => [:u_ctu_ddr2_iodll_rst_dl_l, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_ddr2_iodll_rst_dl_l, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_ddr2_iodll_rst_dl_l, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_ddr2_iodll_rst_dl_l, :arst_l]
  port :ctu_ddr2_iodll_rst_jl_l => [:u_ctu_ddr2_iodll_rst_dl_l, :presyncdata]

  instance :u_ctu_ddr3_iodll_rst_dl_l, CtuSynchJlDl170, SIZE: 1
  port [:u_ctu_ddr3_iodll_rst_dl_l, :syncdata] => :ctu_ddr3_iodll_rst_l
  port :cmp_clk => [:u_ctu_ddr3_iodll_rst_dl_l, :cmp_clk]
  port :jbus_rx_sync_gated => [:u_ctu_ddr3_iodll_rst_dl_l, :jbus_rx_sync]
  port :coin_edge => [:u_ctu_ddr3_iodll_rst_dl_l, :coin_edge]
  port :io_pwron_rst_l => [:u_ctu_ddr3_iodll_rst_dl_l, :arst_l]
  port :ctu_ddr3_iodll_rst_jl_l => [:u_ctu_ddr3_iodll_rst_dl_l, :presyncdata]

  behavior do
    jbus_rx_sync_gated <= (jbus_rx_sync & start_clk_cl)
    ctu_ddr0_dll_delayctr <= u_ctu_ddr0_dll_delayctr_syncdata
    ctu_ddr1_dll_delayctr <= u_ctu_ddr1_dll_delayctr_syncdata
    ctu_ddr2_dll_delayctr <= u_ctu_ddr2_dll_delayctr_syncdata
    ctu_ddr3_dll_delayctr <= u_ctu_ddr3_dll_delayctr_syncdata
    ctu_dll0_byp_val <= u_ctu_dll0_byp_val_syncdata
    ctu_dll1_byp_val <= u_ctu_dll1_byp_val_syncdata
    ctu_dll2_byp_val <= u_ctu_dll2_byp_val_syncdata
    ctu_dll3_byp_val <= u_ctu_dll3_byp_val_syncdata
  end
end
