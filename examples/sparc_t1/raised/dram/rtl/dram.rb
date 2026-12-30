# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram.v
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

# design/sys/iop/dram/rtl/dram.v:25 (fixed configuration)
class Dram < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram"
  end

  input :phase_10ps
  input :fast_boot
  output :physical_dram_queue_empty
  output :dram_io_addr0, width: 15
  output :dram_io_addr1, width: 15
  output :dram_io_bank0, width: 3
  output :dram_io_bank1, width: 3
  output :dram_io_cas0_l
  output :dram_io_cas1_l
  output :dram_io_channel_disabled0
  output :dram_io_channel_disabled1
  output :dram_io_cke0
  output :dram_io_cke1
  output :dram_io_clk_enable0
  output :dram_io_clk_enable1
  output :dram_io_cs0_l, width: 4
  output :dram_io_cs1_l, width: 4
  output :dram_io_data0_out, width: 288
  output :dram_io_data1_out, width: 288
  output :dram_io_drive_data0
  output :dram_io_drive_data1
  output :dram_io_drive_enable0
  output :dram_io_drive_enable1
  output :dram_io_pad_clk_inv0
  output :dram_io_pad_clk_inv1
  output :dram_io_pad_enable0
  output :dram_io_pad_enable1
  output :dram_io_ptr_clk_inv0, width: 5
  output :dram_io_ptr_clk_inv1, width: 5
  output :dram_io_ras0_l
  output :dram_io_ras1_l
  output :dram_io_write_en0_l
  output :dram_io_write_en1_l
  output :dram_sctag0_data_vld_r0
  output :dram_sctag0_rd_ack
  output :dram_sctag0_scb_mecc_err
  output :dram_sctag0_scb_secc_err
  output :dram_sctag0_wr_ack
  output :dram_sctag1_data_vld_r0
  output :dram_sctag1_rd_ack
  output :dram_sctag1_scb_mecc_err
  output :dram_sctag1_scb_secc_err
  output :dram_sctag1_wr_ack
  output :ucb_iob_data, width: 4
  output :ucb_iob_stall
  output :ucb_iob_vld
  output :dram_sctag0_chunk_id_r0, width: 2
  output :dram_sctag0_mecc_err_r2
  output :dram_sctag0_rd_req_id_r0, width: 3
  output :dram_sctag0_secc_err_r2
  output :dram_sctag1_chunk_id_r0, width: 2
  output :dram_sctag1_mecc_err_r2
  output :dram_sctag1_rd_req_id_r0, width: 3
  output :dram_sctag1_secc_err_r2
  output :dram_scbuf0_data_r2, width: 128
  output :dram_scbuf0_ecc_r2, width: 28
  output :dram_scbuf1_data_r2, width: 128
  output :dram_scbuf1_ecc_r2, width: 28
  output :dram_local_pt0_opened_bank
  output :dram_local_pt1_opened_bank
  output :dram_pt_max_banks_open_valid
  output :dram_pt_max_time_valid
  output :dram_pt_ucb_data, width: 17
  output :dram_clk_tr
  output :dram_so
  input :dram_other_pt_max_banks_open_valid
  input :dram_other_pt_max_time_valid
  input :dram_other_pt_ucb_data, width: 17
  input :dram_other_pt0_opened_bank
  input :dram_other_pt1_opened_bank
  input :io_dram0_data_in, width: 256
  input :io_dram0_data_valid
  input :io_dram0_ecc_in, width: 32
  input :io_dram1_data_in, width: 256
  input :io_dram1_data_valid
  input :io_dram1_ecc_in, width: 32
  input :iob_ucb_data, width: 4
  input :iob_ucb_stall
  input :iob_ucb_vld
  input :scbuf0_dram_data_mecc_r5
  input :scbuf0_dram_data_vld_r5
  input :scbuf0_dram_wr_data_r5, width: 64
  input :scbuf1_dram_data_mecc_r5
  input :scbuf1_dram_data_vld_r5
  input :scbuf1_dram_wr_data_r5, width: 64
  input :sctag0_dram_addr, width: 35
  input :sctag0_dram_rd_dummy_req
  input :sctag0_dram_rd_req
  input :sctag0_dram_rd_req_id, width: 3
  input :sctag0_dram_wr_req
  input :sctag1_dram_addr, width: 35
  input :sctag1_dram_rd_dummy_req
  input :sctag1_dram_rd_req
  input :sctag1_dram_rd_req_id, width: 3
  input :sctag1_dram_wr_req
  input :clspine_dram_rx_sync
  input :clspine_dram_tx_sync
  input :clspine_jbus_rx_sync
  input :clspine_jbus_tx_sync
  input :dram_gdbginit_l
  input :clk_dram_jbus_cken
  input :clk_dram_dram_cken
  input :clk_dram_cmp_cken
  input :clspine_dram_selfrsh
  input :global_shift_enable
  input :dram_si
  input :jbus_gclk
  input :dram_gclk
  input :cmp_gclk
  input :dram_adbginit_l
  input :dram_arst_l
  input :jbus_grst_l
  input :dram_grst_l
  input :cmp_grst_l
  input :ctu_tst_scanmode
  input :ctu_tst_pre_grst_l
  input :ctu_tst_scan_disable
  input :ctu_tst_macrotest
  input :ctu_tst_short_chain

  wire :ch0_dp_data_mecc0, width: 4
  wire :ch0_dp_data_mecc1, width: 4
  wire :ch0_dp_data_mecc2, width: 4
  wire :ch0_dp_data_mecc3, width: 4
  wire :ch0_dp_data_mecc4, width: 4
  wire :ch0_dp_data_mecc5, width: 4
  wire :ch0_dp_data_mecc6, width: 4
  wire :ch0_dp_data_mecc7, width: 4
  wire :ch0_dp_data_valid_d1
  wire :ch0_dram_data_val_other_ch
  wire :ch0_err_loc, width: 36
  wire :ch0_err_syn, width: 16
  wire :ch0_que_b0_addr_picked, width: 36
  wire :ch0_que_b0_cmd_picked
  wire :ch0_que_b0_data_addr, width: 6
  wire :ch0_que_b0_id_picked, width: 3
  wire :ch0_que_b0_index_picked, width: 3
  wire :ch0_que_cas_int_picked, width: 8
  wire :ch0_que_channel_picked
  wire :ch0_que_int_wr_que_inv_info, width: 7
  wire :ch0_que_l2req_valids, width: 8
  wire :ch0_que_mem_data, width: 256
  wire :ch0_que_mux_write_en
  wire :ch0_que_pos, width: 5
  wire :ch0_que_ras_int_picked, width: 8
  wire :ch0_que_wr_cas_ch01_picked
  wire :ch1_dp_data_mecc0, width: 4
  wire :ch1_dp_data_mecc1, width: 4
  wire :ch1_dp_data_mecc2, width: 4
  wire :ch1_dp_data_mecc3, width: 4
  wire :ch1_dp_data_mecc4, width: 4
  wire :ch1_dp_data_mecc5, width: 4
  wire :ch1_dp_data_mecc6, width: 4
  wire :ch1_dp_data_mecc7, width: 4
  wire :ch1_dp_data_valid_d1
  wire :ch1_dram_data_val_other_ch
  wire :ch1_err_loc, width: 36
  wire :ch1_err_syn, width: 16
  wire :ch1_que_b0_addr_picked, width: 36
  wire :ch1_que_b0_cmd_picked
  wire :ch1_que_b0_data_addr, width: 6
  wire :ch1_que_b0_id_picked, width: 3
  wire :ch1_que_b0_index_picked, width: 3
  wire :ch1_que_cas_int_picked, width: 8
  wire :ch1_que_channel_picked
  wire :ch1_que_int_wr_que_inv_info, width: 7
  wire :ch1_que_l2req_valids, width: 8
  wire :ch1_que_mem_data, width: 256
  wire :ch1_que_mux_write_en
  wire :ch1_que_pos, width: 5
  wire :ch1_que_ras_int_picked, width: 8
  wire :ch1_que_wr_cas_ch01_picked
  wire :cmp_after_clk_rst_l
  wire :cmp_rclk
  wire :cpu_cluster_so
  wire :dbginit_l
  wire :dram_cluster_so
  wire :dram_dram_rx_sync
  wire :dram_dram_tx_sync
  wire :dram_jbus_rx_sync
  wire :dram_jbus_tx_sync
  wire :dram_rclk
  wire :dram_rst_l
  wire :dram_sctag0_pa_err_r2
  wire :dram_sctag1_pa_err_r2
  wire :dram_ucb_ack_vld0
  wire :dram_ucb_ack_vld1
  wire :dram_ucb_data0, width: 64
  wire :dram_ucb_data1, width: 64
  wire :dram_ucb_nack_vld0
  wire :dram_ucb_nack_vld1
  wire :jbus_cluster_so
  wire :jbus_rclk
  wire :jbus_rst_l
  wire :l2if0_channel_disabled
  wire :l2if1_channel_disabled
  wire :l2if_err_intr0
  wire :l2if_err_intr1
  wire :l2if_ucb_trig0
  wire :l2if_ucb_trig1
  wire :listen_out0, width: 65
  wire :listen_out1, width: 65
  wire :mem_bypass
  wire :pt_ch0_blk_new_openbank
  wire :pt_ch1_blk_new_openbank
  wire :pt_max_banks_open, width: 17
  wire :pt_max_time, width: 16
  wire :que0_channel_disabled
  wire :que1_channel_disabled
  wire :que_max_banks_open0, width: 17
  wire :que_max_banks_open1, width: 17
  wire :que_max_banks_open_valid0
  wire :que_max_banks_open_valid1
  wire :que_max_time_valid0
  wire :que_max_time_valid1
  wire :se
  wire :sehold
  wire :so_0
  wire :testmode_l
  wire :ucb_dram_addr, width: 32
  wire :ucb_dram_data, width: 64
  wire :ucb_dram_rd_req_vld0
  wire :ucb_dram_rd_req_vld1
  wire :ucb_dram_wr_req_vld0
  wire :ucb_dram_wr_req_vld1
  wire :ucb_l2if_selfrsh
  wire :cpu_cluster_si
  wire :dram_cluster_si
  wire :jbus_cluster_si
  wire :long_chain_so_0
  wire :short_chain_so_0
  wire :cmp_rst_l
  wire :channels_empty, width: 2
  wire :cpu_cluster_header_gdbginit_l
  wire :cpu_cluster_header_adbginit_l
  wire :jbus_cluster_header_gdbginit_l
  wire :jbus_cluster_header_adbginit_l
  wire :test_stub_scan_long_chain_so_1
  wire :test_stub_scan_short_chain_so_1
  wire :test_stub_scan_long_chain_so_2
  wire :test_stub_scan_short_chain_so_2
  wire :jbus_cluster_header_sync_si
  wire :dramctl0_physical_dram_queue_empty
  wire :dramctl0_dram_sctag_chunk_id, width: 2
  wire :dramctl0_dram_sctag_rd_req_id, width: 3
  wire :dramctl0_dram_sctag_data, width: 128
  wire :dramctl0_dram_sctag_ecc, width: 28
  wire :dramctl0_dram_io_data_out, width: 288
  wire :dramctl0_dram_io_addr, width: 15
  wire :dramctl0_dram_io_bank, width: 3
  wire :dramctl0_dram_io_cs_l, width: 4
  wire :dramctl0_dram_ucb_data, width: 64
  wire :dramctl0_que_max_banks_open, width: 17
  wire :dramctl0_que_int_pos, width: 5
  wire :dramctl0_que_int_wr_que_inv_info, width: 7
  wire :dramctl0_que_ras_int_picked, width: 8
  wire :dramctl0_que_b0_data_addr, width: 6
  wire :dramctl0_que_l2req_valids, width: 8
  wire :dramctl0_que_b0_addr_picked, width: 36
  wire :dramctl0_que_b0_id_picked, width: 3
  wire :dramctl0_que_b0_index_picked, width: 3
  wire :dramctl0_que_mem_data, width: 256
  wire :dramctl0_dp_data_mecc0, width: 4
  wire :dramctl0_dp_data_mecc1, width: 4
  wire :dramctl0_dp_data_mecc2, width: 4
  wire :dramctl0_dp_data_mecc3, width: 4
  wire :dramctl0_dp_data_mecc4, width: 4
  wire :dramctl0_dp_data_mecc5, width: 4
  wire :dramctl0_dp_data_mecc6, width: 4
  wire :dramctl0_dp_data_mecc7, width: 4
  wire :dramctl0_err_syn, width: 16
  wire :dramctl0_err_loc, width: 36
  wire :dramctl0_listen_out, width: 65
  wire :dramctl0_que_cas_int_picked, width: 8
  wire :dramctl1_physical_dram_queue_empty
  wire :dramctl1_dram_sctag_chunk_id, width: 2
  wire :dramctl1_dram_sctag_rd_req_id, width: 3
  wire :dramctl1_dram_sctag_data, width: 128
  wire :dramctl1_dram_sctag_ecc, width: 28
  wire :dramctl1_dram_io_data_out, width: 288
  wire :dramctl1_dram_io_addr, width: 15
  wire :dramctl1_dram_io_bank, width: 3
  wire :dramctl1_dram_io_cs_l, width: 4
  wire :dramctl1_dram_ucb_data, width: 64
  wire :dramctl1_que_max_banks_open, width: 17
  wire :dramctl1_que_int_pos, width: 5
  wire :dramctl1_que_int_wr_que_inv_info, width: 7
  wire :dramctl1_que_ras_int_picked, width: 8
  wire :dramctl1_que_b0_data_addr, width: 6
  wire :dramctl1_que_l2req_valids, width: 8
  wire :dramctl1_que_b0_addr_picked, width: 36
  wire :dramctl1_que_b0_id_picked, width: 3
  wire :dramctl1_que_b0_index_picked, width: 3
  wire :dramctl1_que_mem_data, width: 256
  wire :dramctl1_dp_data_mecc0, width: 4
  wire :dramctl1_dp_data_mecc1, width: 4
  wire :dramctl1_dp_data_mecc2, width: 4
  wire :dramctl1_dp_data_mecc3, width: 4
  wire :dramctl1_dp_data_mecc4, width: 4
  wire :dramctl1_dp_data_mecc5, width: 4
  wire :dramctl1_dp_data_mecc6, width: 4
  wire :dramctl1_dp_data_mecc7, width: 4
  wire :dramctl1_err_syn, width: 16
  wire :dramctl1_err_loc, width: 36
  wire :dramctl1_listen_out, width: 65
  wire :dramctl1_que_cas_int_picked, width: 8
  wire :dram_pt_pt_max_banks_open, width: 17
  wire :dram_pt_pt_max_time, width: 16
  wire :dram_pt_dram_pt_ucb_data, width: 17
  wire :dram_ucb_ucb_dram_addr, width: 32
  wire :dram_ucb_ucb_dram_data, width: 64
  wire :dram_ucb_ucb_iob_data, width: 4

  instance :dram_cluster_header, BwClkClDramDdr
  port :phase_10ps => [:dram_cluster_header, :phase_10ps]
  port [:dram_cluster_header, :so] => :dram_cluster_so
  port [:dram_cluster_header, :rclk] => :dram_rclk
  port [:dram_cluster_header, :dbginit_l] => :dbginit_l
  port [:dram_cluster_header, :cluster_grst_l] => :dram_rst_l
  port :dram_cluster_si => [:dram_cluster_header, :si]
  port :se => [:dram_cluster_header, :se]
  port :dram_grst_l => [:dram_cluster_header, :grst_l]
  port :dram_gdbginit_l => [:dram_cluster_header, :gdbginit_l]
  port :dram_gclk => [:dram_cluster_header, :gclk]
  port :clk_dram_dram_cken => [:dram_cluster_header, :cluster_cken]
  port :dram_arst_l => [:dram_cluster_header, :arst_l]
  port :dram_adbginit_l => [:dram_cluster_header, :adbginit_l]

  instance :cpu_cluster_header, BwClkClDramCmp
  port :phase_10ps => [:cpu_cluster_header, :phase_10ps]
  port [:cpu_cluster_header, :so] => :cpu_cluster_so
  port [:cpu_cluster_header, :rclk] => :cmp_rclk
  port [:cpu_cluster_header, :cluster_grst_l] => :cmp_after_clk_rst_l
  port :cpu_cluster_si => [:cpu_cluster_header, :si]
  port :se => [:cpu_cluster_header, :se]
  port :cmp_grst_l => [:cpu_cluster_header, :grst_l]
  port :cpu_cluster_header_gdbginit_l => [:cpu_cluster_header, :gdbginit_l]
  port :cmp_gclk => [:cpu_cluster_header, :gclk]
  port :clk_dram_cmp_cken => [:cpu_cluster_header, :cluster_cken]
  port :dram_arst_l => [:cpu_cluster_header, :arst_l]
  port :cpu_cluster_header_adbginit_l => [:cpu_cluster_header, :adbginit_l]

  instance :async_rst_flop, DffrlAsyncNs, SIZE: 1
  port :cmp_after_clk_rst_l => [:async_rst_flop, :din]
  port :cmp_rclk => [:async_rst_flop, :clk]
  port :dram_arst_l => [:async_rst_flop, :rst_l]
  port [:async_rst_flop, :q] => :cmp_rst_l

  instance :jbus_cluster_header, BwClkClDramJbus
  port :phase_10ps => [:jbus_cluster_header, :phase_10ps]
  port [:jbus_cluster_header, :so] => :jbus_cluster_so
  port [:jbus_cluster_header, :rclk] => :jbus_rclk
  port [:jbus_cluster_header, :cluster_grst_l] => :jbus_rst_l
  port :jbus_cluster_si => [:jbus_cluster_header, :si]
  port :se => [:jbus_cluster_header, :se]
  port :jbus_grst_l => [:jbus_cluster_header, :grst_l]
  port :jbus_cluster_header_gdbginit_l => [:jbus_cluster_header, :gdbginit_l]
  port :jbus_gclk => [:jbus_cluster_header, :gclk]
  port :clk_dram_jbus_cken => [:jbus_cluster_header, :cluster_cken]
  port :dram_arst_l => [:jbus_cluster_header, :arst_l]
  port :jbus_cluster_header_adbginit_l => [:jbus_cluster_header, :adbginit_l]

  instance :test_stub_scan, TestStubScan
  port [:test_stub_scan, :sehold] => :sehold
  port [:test_stub_scan, :se] => :se
  port [:test_stub_scan, :testmode_l] => :testmode_l
  port [:test_stub_scan, :mem_bypass] => :mem_bypass
  port [:test_stub_scan, :so_0] => :so_0
  port :ctu_tst_pre_grst_l => [:test_stub_scan, :ctu_tst_pre_grst_l]
  port :dram_arst_l => [:test_stub_scan, :arst_l]
  port :global_shift_enable => [:test_stub_scan, :global_shift_enable]
  port :ctu_tst_scan_disable => [:test_stub_scan, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:test_stub_scan, :ctu_tst_scanmode]
  port :ctu_tst_macrotest => [:test_stub_scan, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:test_stub_scan, :ctu_tst_short_chain]
  port :long_chain_so_0 => [:test_stub_scan, :long_chain_so_0]
  port :short_chain_so_0 => [:test_stub_scan, :short_chain_so_0]
  port :test_stub_scan_long_chain_so_1 => [:test_stub_scan, :long_chain_so_1]
  port :test_stub_scan_short_chain_so_1 => [:test_stub_scan, :short_chain_so_1]
  port :test_stub_scan_long_chain_so_2 => [:test_stub_scan, :long_chain_so_2]
  port :test_stub_scan_short_chain_so_2 => [:test_stub_scan, :short_chain_so_2]

  instance :jbus_cluster_header_sync, ClusterHeaderSync
  port [:jbus_cluster_header_sync, :dram_rx_sync_local] => :dram_dram_rx_sync
  port [:jbus_cluster_header_sync, :dram_tx_sync_local] => :dram_dram_tx_sync
  port [:jbus_cluster_header_sync, :jbus_rx_sync_local] => :dram_jbus_rx_sync
  port [:jbus_cluster_header_sync, :jbus_tx_sync_local] => :dram_jbus_tx_sync
  port :clspine_dram_rx_sync => [:jbus_cluster_header_sync, :dram_rx_sync_global]
  port :clspine_dram_tx_sync => [:jbus_cluster_header_sync, :dram_tx_sync_global]
  port :clspine_jbus_rx_sync => [:jbus_cluster_header_sync, :jbus_rx_sync_global]
  port :clspine_jbus_tx_sync => [:jbus_cluster_header_sync, :jbus_tx_sync_global]
  port :cmp_gclk => [:jbus_cluster_header_sync, :cmp_gclk]
  port :cmp_rclk => [:jbus_cluster_header_sync, :cmp_rclk]
  port :jbus_cluster_header_sync_si => [:jbus_cluster_header_sync, :si]
  port :se => [:jbus_cluster_header_sync, :se]

  instance :dramctl0, Dramctl
  port :fast_boot => [:dramctl0, :fast_boot]
  port [:dramctl0, :physical_dram_queue_empty] => :dramctl0_physical_dram_queue_empty
  port [:dramctl0, :l2if_ucb_trig] => :l2if_ucb_trig0
  port [:dramctl0, :dram_sctag_chunk_id] => :dramctl0_dram_sctag_chunk_id
  port [:dramctl0, :dram_sctag_data_vld] => :dram_sctag0_data_vld_r0
  port [:dramctl0, :dram_sctag_rd_req_id] => :dramctl0_dram_sctag_rd_req_id
  port [:dramctl0, :dram_sctag_data] => :dramctl0_dram_sctag_data
  port [:dramctl0, :dram_sctag_mecc_err] => :dram_sctag0_mecc_err_r2
  port [:dramctl0, :dram_sctag_pa_err] => :dram_sctag0_pa_err_r2
  port [:dramctl0, :dram_sctag_secc_err] => :dram_sctag0_secc_err_r2
  port [:dramctl0, :dram_sctag_ecc] => :dramctl0_dram_sctag_ecc
  port [:dramctl0, :dram_sctag_rd_ack] => :dram_sctag0_rd_ack
  port [:dramctl0, :dram_sctag_wr_ack] => :dram_sctag0_wr_ack
  port [:dramctl0, :dram_io_data_out] => :dramctl0_dram_io_data_out
  port [:dramctl0, :dram_io_addr] => :dramctl0_dram_io_addr
  port [:dramctl0, :dram_io_bank] => :dramctl0_dram_io_bank
  port [:dramctl0, :dram_io_cas_l] => :dram_io_cas0_l
  port [:dramctl0, :dram_io_cke] => :dram_io_cke0
  port [:dramctl0, :dram_io_cs_l] => :dramctl0_dram_io_cs_l
  port [:dramctl0, :dram_io_drive_data] => :dram_io_drive_data0
  port [:dramctl0, :dram_io_drive_enable] => :dram_io_drive_enable0
  port [:dramctl0, :dram_io_ras_l] => :dram_io_ras0_l
  port [:dramctl0, :dram_io_write_en_l] => :dram_io_write_en0_l
  port [:dramctl0, :dram_io_pad_enable] => :dram_io_pad_enable0
  port [:dramctl0, :dram_io_clk_enable] => :dram_io_clk_enable0
  port [:dramctl0, :dram_io_ptr_clk_inv] => :dram_io_ptr_clk_inv0
  port [:dramctl0, :dram_io_pad_clk_inv] => :dram_io_pad_clk_inv0
  port [:dramctl0, :dram_io_channel_disabled] => :dram_io_channel_disabled0
  port [:dramctl0, :dram_ucb_ack_vld] => :dram_ucb_ack_vld0
  port [:dramctl0, :dram_ucb_nack_vld] => :dram_ucb_nack_vld0
  port [:dramctl0, :dram_ucb_data] => :dramctl0_dram_ucb_data
  port [:dramctl0, :l2if_err_intr] => :l2if_err_intr0
  port [:dramctl0, :dram_local_pt_opened_bank] => :dram_local_pt0_opened_bank
  port [:dramctl0, :que_max_banks_open_valid] => :que_max_banks_open_valid0
  port [:dramctl0, :que_max_banks_open] => :dramctl0_que_max_banks_open
  port [:dramctl0, :que_max_time_valid] => :que_max_time_valid0
  port [:dramctl0, :dram_sctag_scb_mecc_err] => :dram_sctag0_scb_mecc_err
  port [:dramctl0, :dram_sctag_scb_secc_err] => :dram_sctag0_scb_secc_err
  port [:dramctl0, :que_int_pos] => :dramctl0_que_int_pos
  port [:dramctl0, :que_int_wr_que_inv_info] => :dramctl0_que_int_wr_que_inv_info
  port [:dramctl0, :que_ras_int_picked] => :dramctl0_que_ras_int_picked
  port [:dramctl0, :que_b0_data_addr] => :dramctl0_que_b0_data_addr
  port [:dramctl0, :que_l2req_valids] => :dramctl0_que_l2req_valids
  port [:dramctl0, :que_b0_addr_picked] => :dramctl0_que_b0_addr_picked
  port [:dramctl0, :que_b0_id_picked] => :dramctl0_que_b0_id_picked
  port [:dramctl0, :que_b0_index_picked] => :dramctl0_que_b0_index_picked
  port [:dramctl0, :que_b0_cmd_picked] => :ch0_que_b0_cmd_picked
  port [:dramctl0, :que_channel_picked] => :ch0_que_channel_picked
  port [:dramctl0, :dp_data_valid_d1] => :ch0_dp_data_valid_d1
  port [:dramctl0, :dram_data_val_other_ch] => :ch0_dram_data_val_other_ch
  port [:dramctl0, :que_mem_data] => :dramctl0_que_mem_data
  port [:dramctl0, :dp_data_mecc0] => :dramctl0_dp_data_mecc0
  port [:dramctl0, :dp_data_mecc1] => :dramctl0_dp_data_mecc1
  port [:dramctl0, :dp_data_mecc2] => :dramctl0_dp_data_mecc2
  port [:dramctl0, :dp_data_mecc3] => :dramctl0_dp_data_mecc3
  port [:dramctl0, :dp_data_mecc4] => :dramctl0_dp_data_mecc4
  port [:dramctl0, :dp_data_mecc5] => :dramctl0_dp_data_mecc5
  port [:dramctl0, :dp_data_mecc6] => :dramctl0_dp_data_mecc6
  port [:dramctl0, :dp_data_mecc7] => :dramctl0_dp_data_mecc7
  port [:dramctl0, :err_syn] => :dramctl0_err_syn
  port [:dramctl0, :err_loc] => :dramctl0_err_loc
  port [:dramctl0, :que_channel_disabled] => :que0_channel_disabled
  port [:dramctl0, :l2if_channel_disabled] => :l2if0_channel_disabled
  port [:dramctl0, :listen_out] => :dramctl0_listen_out
  port [:dramctl0, :que_cas_int_picked] => :dramctl0_que_cas_int_picked
  port [:dramctl0, :que_wr_cas_ch01_picked] => :ch0_que_wr_cas_ch01_picked
  port [:dramctl0, :que_mux_write_en] => :ch0_que_mux_write_en
  port :ucb_l2if_selfrsh => [:dramctl0, :ucb_l2if_selfrsh]
  port :dbginit_l => [:dramctl0, :dram_dbginit_l]
  port :sctag0_dram_rd_req => [:dramctl0, :sctag_dram_rd_req]
  port :sctag0_dram_rd_dummy_req => [:dramctl0, :sctag_dram_rd_dummy_req]
  port :scbuf0_dram_data_vld_r5 => [:dramctl0, :sctag_dram_data_vld]
  port :sctag0_dram_rd_req_id => [:dramctl0, :sctag_dram_rd_req_id]
  port :sctag0_dram_addr => [:dramctl0, :sctag_dram_addr]
  port :sctag0_dram_wr_req => [:dramctl0, :sctag_dram_wr_req]
  port :scbuf0_dram_wr_data_r5 => [:dramctl0, :sctag_dram_wr_data]
  port :scbuf0_dram_data_mecc_r5 => [:dramctl0, :sctag_dram_data_mecc]
  port :cmp_rclk => [:dramctl0, :cmp_clk]
  port :dram_rclk => [:dramctl0, :dram_clk]
  port :cmp_rst_l => [:dramctl0, :cmp_rst_l]
  port :dram_rst_l => [:dramctl0, :dram_rst_l]
  port :dram_arst_l => [:dramctl0, :dram_arst_l]
  port :io_dram0_data_valid => [:dramctl0, :io_dram_data_valid]
  port :io_dram0_data_in => [:dramctl0, :io_dram_data_in]
  port :io_dram0_ecc_in => [:dramctl0, :io_dram_ecc_in]
  port :ucb_dram_rd_req_vld0 => [:dramctl0, :ucb_dram_rd_req_vld]
  port :ucb_dram_wr_req_vld0 => [:dramctl0, :ucb_dram_wr_req_vld]
  port :ucb_dram_addr => [:dramctl0, :ucb_dram_addr]
  port :ucb_dram_data => [:dramctl0, :ucb_dram_data]
  port :pt_ch0_blk_new_openbank => [:dramctl0, :pt_ch_blk_new_openbank]
  port :pt_max_banks_open => [:dramctl0, :pt_max_banks_open]
  port :pt_max_time => [:dramctl0, :pt_max_time]
  port :dram_dram_rx_sync => [:dramctl0, :dram_dram_rx_sync]
  port :dram_dram_tx_sync => [:dramctl0, :dram_dram_tx_sync]
  port :dram_jbus_rx_sync => [:dramctl0, :dram_jbus_rx_sync]
  port :dram_jbus_tx_sync => [:dramctl0, :dram_jbus_tx_sync]
  port :ch1_que_ras_int_picked => [:dramctl0, :ch0_que_ras_int_picked]
  port :ch1_que_b0_data_addr => [:dramctl0, :ch0_que_b0_data_addr]
  port :ch1_que_channel_picked => [:dramctl0, :ch0_que_channel_picked]
  port :ch1_que_l2req_valids => [:dramctl0, :ch1_que_l2req_valids]
  port :ch1_que_b0_addr_picked => [:dramctl0, :ch1_que_b0_addr_picked]
  port :ch1_que_b0_id_picked => [:dramctl0, :ch1_que_b0_id_picked]
  port :ch1_que_b0_index_picked => [:dramctl0, :ch1_que_b0_index_picked]
  port :ch1_que_b0_cmd_picked => [:dramctl0, :ch1_que_b0_cmd_picked]
  port :ch1_que_int_wr_que_inv_info => [:dramctl0, :ch1_que_int_wr_que_inv_info]
  port :ch1_que_pos => [:dramctl0, :other_que_pos]
  port :ch1_dram_data_val_other_ch => [:dramctl0, :ch0_dram_data_val_other_ch]
  port :dram_sctag1_chunk_id_r0 => [:dramctl0, :ch0_dram_sctag_chunk_id]
  port :dram_sctag1_rd_req_id_r0 => [:dramctl0, :ch0_dram_sctag_rd_req_id]
  port :dram_scbuf1_data_r2 => [:dramctl0, :ch0_dram_sctag_data]
  port :dram_scbuf1_ecc_r2 => [:dramctl0, :ch0_dram_sctag_ecc]
  port :dram_sctag1_mecc_err_r2 => [:dramctl0, :ch0_dram_sctag_mecc_err]
  port :dram_sctag1_pa_err_r2 => [:dramctl0, :ch0_dram_sctag_pa_err]
  port :dram_sctag1_secc_err_r2 => [:dramctl0, :ch0_dram_sctag_secc_err]
  port :ch1_dp_data_valid_d1 => [:dramctl0, :ch0_dp_data_valid_d1]
  port :ch1_err_syn => [:dramctl0, :ch0_err_syn]
  port :ch1_err_loc => [:dramctl0, :ch0_err_loc]
  port :ch1_que_mem_data => [:dramctl0, :ch1_que_mem_data]
  port :ch1_dp_data_mecc0 => [:dramctl0, :ch1_dp_data_mecc0]
  port :ch1_dp_data_mecc1 => [:dramctl0, :ch1_dp_data_mecc1]
  port :ch1_dp_data_mecc2 => [:dramctl0, :ch1_dp_data_mecc2]
  port :ch1_dp_data_mecc3 => [:dramctl0, :ch1_dp_data_mecc3]
  port :ch1_dp_data_mecc4 => [:dramctl0, :ch1_dp_data_mecc4]
  port :ch1_dp_data_mecc5 => [:dramctl0, :ch1_dp_data_mecc5]
  port :ch1_dp_data_mecc6 => [:dramctl0, :ch1_dp_data_mecc6]
  port :ch1_dp_data_mecc7 => [:dramctl0, :ch1_dp_data_mecc7]
  port :l2if1_channel_disabled => [:dramctl0, :other_channel_disabled]
  port :que1_channel_disabled => [:dramctl0, :other_que_channel_disabled]
  port :sehold => [:dramctl0, :sehold]
  port :mem_bypass => [:dramctl0, :mem_bypass]
  port :ch1_que_cas_int_picked => [:dramctl0, :ch0_que_cas_int_picked]
  port :ch1_que_wr_cas_ch01_picked => [:dramctl0, :ch0_que_wr_cas_ch01_picked]
  port :ch1_que_mux_write_en => [:dramctl0, :ch0_que_mux_write_en]

  instance :dramctl1, Dramctl
  port :fast_boot => [:dramctl1, :fast_boot]
  port [:dramctl1, :physical_dram_queue_empty] => :dramctl1_physical_dram_queue_empty
  port [:dramctl1, :l2if_ucb_trig] => :l2if_ucb_trig1
  port [:dramctl1, :dram_sctag_chunk_id] => :dramctl1_dram_sctag_chunk_id
  port [:dramctl1, :dram_sctag_data_vld] => :dram_sctag1_data_vld_r0
  port [:dramctl1, :dram_sctag_rd_req_id] => :dramctl1_dram_sctag_rd_req_id
  port [:dramctl1, :dram_sctag_data] => :dramctl1_dram_sctag_data
  port [:dramctl1, :dram_sctag_mecc_err] => :dram_sctag1_mecc_err_r2
  port [:dramctl1, :dram_sctag_pa_err] => :dram_sctag1_pa_err_r2
  port [:dramctl1, :dram_sctag_secc_err] => :dram_sctag1_secc_err_r2
  port [:dramctl1, :dram_sctag_ecc] => :dramctl1_dram_sctag_ecc
  port [:dramctl1, :dram_sctag_rd_ack] => :dram_sctag1_rd_ack
  port [:dramctl1, :dram_sctag_wr_ack] => :dram_sctag1_wr_ack
  port [:dramctl1, :dram_io_data_out] => :dramctl1_dram_io_data_out
  port [:dramctl1, :dram_io_addr] => :dramctl1_dram_io_addr
  port [:dramctl1, :dram_io_bank] => :dramctl1_dram_io_bank
  port [:dramctl1, :dram_io_cas_l] => :dram_io_cas1_l
  port [:dramctl1, :dram_io_cke] => :dram_io_cke1
  port [:dramctl1, :dram_io_cs_l] => :dramctl1_dram_io_cs_l
  port [:dramctl1, :dram_io_drive_data] => :dram_io_drive_data1
  port [:dramctl1, :dram_io_drive_enable] => :dram_io_drive_enable1
  port [:dramctl1, :dram_io_ras_l] => :dram_io_ras1_l
  port [:dramctl1, :dram_io_write_en_l] => :dram_io_write_en1_l
  port [:dramctl1, :dram_io_pad_enable] => :dram_io_pad_enable1
  port [:dramctl1, :dram_io_clk_enable] => :dram_io_clk_enable1
  port [:dramctl1, :dram_io_ptr_clk_inv] => :dram_io_ptr_clk_inv1
  port [:dramctl1, :dram_io_pad_clk_inv] => :dram_io_pad_clk_inv1
  port [:dramctl1, :dram_io_channel_disabled] => :dram_io_channel_disabled1
  port [:dramctl1, :dram_ucb_ack_vld] => :dram_ucb_ack_vld1
  port [:dramctl1, :dram_ucb_nack_vld] => :dram_ucb_nack_vld1
  port [:dramctl1, :dram_ucb_data] => :dramctl1_dram_ucb_data
  port [:dramctl1, :l2if_err_intr] => :l2if_err_intr1
  port [:dramctl1, :dram_local_pt_opened_bank] => :dram_local_pt1_opened_bank
  port [:dramctl1, :que_max_banks_open_valid] => :que_max_banks_open_valid1
  port [:dramctl1, :que_max_banks_open] => :dramctl1_que_max_banks_open
  port [:dramctl1, :que_max_time_valid] => :que_max_time_valid1
  port [:dramctl1, :dram_sctag_scb_mecc_err] => :dram_sctag1_scb_mecc_err
  port [:dramctl1, :dram_sctag_scb_secc_err] => :dram_sctag1_scb_secc_err
  port [:dramctl1, :que_int_pos] => :dramctl1_que_int_pos
  port [:dramctl1, :que_int_wr_que_inv_info] => :dramctl1_que_int_wr_que_inv_info
  port [:dramctl1, :que_ras_int_picked] => :dramctl1_que_ras_int_picked
  port [:dramctl1, :que_b0_data_addr] => :dramctl1_que_b0_data_addr
  port [:dramctl1, :que_l2req_valids] => :dramctl1_que_l2req_valids
  port [:dramctl1, :que_b0_addr_picked] => :dramctl1_que_b0_addr_picked
  port [:dramctl1, :que_b0_id_picked] => :dramctl1_que_b0_id_picked
  port [:dramctl1, :que_b0_index_picked] => :dramctl1_que_b0_index_picked
  port [:dramctl1, :que_b0_cmd_picked] => :ch1_que_b0_cmd_picked
  port [:dramctl1, :que_channel_picked] => :ch1_que_channel_picked
  port [:dramctl1, :dp_data_valid_d1] => :ch1_dp_data_valid_d1
  port [:dramctl1, :dram_data_val_other_ch] => :ch1_dram_data_val_other_ch
  port [:dramctl1, :que_mem_data] => :dramctl1_que_mem_data
  port [:dramctl1, :dp_data_mecc0] => :dramctl1_dp_data_mecc0
  port [:dramctl1, :dp_data_mecc1] => :dramctl1_dp_data_mecc1
  port [:dramctl1, :dp_data_mecc2] => :dramctl1_dp_data_mecc2
  port [:dramctl1, :dp_data_mecc3] => :dramctl1_dp_data_mecc3
  port [:dramctl1, :dp_data_mecc4] => :dramctl1_dp_data_mecc4
  port [:dramctl1, :dp_data_mecc5] => :dramctl1_dp_data_mecc5
  port [:dramctl1, :dp_data_mecc6] => :dramctl1_dp_data_mecc6
  port [:dramctl1, :dp_data_mecc7] => :dramctl1_dp_data_mecc7
  port [:dramctl1, :err_syn] => :dramctl1_err_syn
  port [:dramctl1, :err_loc] => :dramctl1_err_loc
  port [:dramctl1, :que_channel_disabled] => :que1_channel_disabled
  port [:dramctl1, :l2if_channel_disabled] => :l2if1_channel_disabled
  port [:dramctl1, :listen_out] => :dramctl1_listen_out
  port [:dramctl1, :que_cas_int_picked] => :dramctl1_que_cas_int_picked
  port [:dramctl1, :que_wr_cas_ch01_picked] => :ch1_que_wr_cas_ch01_picked
  port [:dramctl1, :que_mux_write_en] => :ch1_que_mux_write_en
  port :ucb_l2if_selfrsh => [:dramctl1, :ucb_l2if_selfrsh]
  port :dbginit_l => [:dramctl1, :dram_dbginit_l]
  port :sctag1_dram_rd_req => [:dramctl1, :sctag_dram_rd_req]
  port :sctag1_dram_rd_dummy_req => [:dramctl1, :sctag_dram_rd_dummy_req]
  port :scbuf1_dram_data_vld_r5 => [:dramctl1, :sctag_dram_data_vld]
  port :sctag1_dram_rd_req_id => [:dramctl1, :sctag_dram_rd_req_id]
  port :sctag1_dram_addr => [:dramctl1, :sctag_dram_addr]
  port :sctag1_dram_wr_req => [:dramctl1, :sctag_dram_wr_req]
  port :scbuf1_dram_wr_data_r5 => [:dramctl1, :sctag_dram_wr_data]
  port :scbuf1_dram_data_mecc_r5 => [:dramctl1, :sctag_dram_data_mecc]
  port :cmp_rclk => [:dramctl1, :cmp_clk]
  port :dram_rclk => [:dramctl1, :dram_clk]
  port :cmp_rst_l => [:dramctl1, :cmp_rst_l]
  port :dram_rst_l => [:dramctl1, :dram_rst_l]
  port :dram_arst_l => [:dramctl1, :dram_arst_l]
  port :io_dram1_data_valid => [:dramctl1, :io_dram_data_valid]
  port :io_dram1_data_in => [:dramctl1, :io_dram_data_in]
  port :io_dram1_ecc_in => [:dramctl1, :io_dram_ecc_in]
  port :ucb_dram_rd_req_vld1 => [:dramctl1, :ucb_dram_rd_req_vld]
  port :ucb_dram_wr_req_vld1 => [:dramctl1, :ucb_dram_wr_req_vld]
  port :ucb_dram_addr => [:dramctl1, :ucb_dram_addr]
  port :ucb_dram_data => [:dramctl1, :ucb_dram_data]
  port :pt_ch1_blk_new_openbank => [:dramctl1, :pt_ch_blk_new_openbank]
  port :pt_max_banks_open => [:dramctl1, :pt_max_banks_open]
  port :pt_max_time => [:dramctl1, :pt_max_time]
  port :dram_dram_rx_sync => [:dramctl1, :dram_dram_rx_sync]
  port :dram_dram_tx_sync => [:dramctl1, :dram_dram_tx_sync]
  port :dram_jbus_rx_sync => [:dramctl1, :dram_jbus_rx_sync]
  port :dram_jbus_tx_sync => [:dramctl1, :dram_jbus_tx_sync]
  port :ch0_que_ras_int_picked => [:dramctl1, :ch0_que_ras_int_picked]
  port :ch0_que_b0_data_addr => [:dramctl1, :ch0_que_b0_data_addr]
  port :ch0_que_channel_picked => [:dramctl1, :ch0_que_channel_picked]
  port :ch0_que_l2req_valids => [:dramctl1, :ch1_que_l2req_valids]
  port :ch0_que_b0_addr_picked => [:dramctl1, :ch1_que_b0_addr_picked]
  port :ch0_que_b0_id_picked => [:dramctl1, :ch1_que_b0_id_picked]
  port :ch0_que_b0_index_picked => [:dramctl1, :ch1_que_b0_index_picked]
  port :ch0_que_b0_cmd_picked => [:dramctl1, :ch1_que_b0_cmd_picked]
  port :ch0_que_int_wr_que_inv_info => [:dramctl1, :ch1_que_int_wr_que_inv_info]
  port :ch0_que_pos => [:dramctl1, :other_que_pos]
  port :ch0_dram_data_val_other_ch => [:dramctl1, :ch0_dram_data_val_other_ch]
  port :dram_sctag0_chunk_id_r0 => [:dramctl1, :ch0_dram_sctag_chunk_id]
  port :dram_sctag0_rd_req_id_r0 => [:dramctl1, :ch0_dram_sctag_rd_req_id]
  port :dram_scbuf0_data_r2 => [:dramctl1, :ch0_dram_sctag_data]
  port :dram_scbuf0_ecc_r2 => [:dramctl1, :ch0_dram_sctag_ecc]
  port :dram_sctag0_mecc_err_r2 => [:dramctl1, :ch0_dram_sctag_mecc_err]
  port :dram_sctag0_pa_err_r2 => [:dramctl1, :ch0_dram_sctag_pa_err]
  port :dram_sctag0_secc_err_r2 => [:dramctl1, :ch0_dram_sctag_secc_err]
  port :ch0_dp_data_valid_d1 => [:dramctl1, :ch0_dp_data_valid_d1]
  port :ch0_err_syn => [:dramctl1, :ch0_err_syn]
  port :ch0_err_loc => [:dramctl1, :ch0_err_loc]
  port :ch0_que_mem_data => [:dramctl1, :ch1_que_mem_data]
  port :ch0_dp_data_mecc0 => [:dramctl1, :ch1_dp_data_mecc0]
  port :ch0_dp_data_mecc1 => [:dramctl1, :ch1_dp_data_mecc1]
  port :ch0_dp_data_mecc2 => [:dramctl1, :ch1_dp_data_mecc2]
  port :ch0_dp_data_mecc3 => [:dramctl1, :ch1_dp_data_mecc3]
  port :ch0_dp_data_mecc4 => [:dramctl1, :ch1_dp_data_mecc4]
  port :ch0_dp_data_mecc5 => [:dramctl1, :ch1_dp_data_mecc5]
  port :ch0_dp_data_mecc6 => [:dramctl1, :ch1_dp_data_mecc6]
  port :ch0_dp_data_mecc7 => [:dramctl1, :ch1_dp_data_mecc7]
  port :l2if0_channel_disabled => [:dramctl1, :other_channel_disabled]
  port :que0_channel_disabled => [:dramctl1, :other_que_channel_disabled]
  port :sehold => [:dramctl1, :sehold]
  port :mem_bypass => [:dramctl1, :mem_bypass]
  port :ch0_que_cas_int_picked => [:dramctl1, :ch0_que_cas_int_picked]
  port :ch0_que_wr_cas_ch01_picked => [:dramctl1, :ch0_que_wr_cas_ch01_picked]
  port :ch0_que_mux_write_en => [:dramctl1, :ch0_que_mux_write_en]

  instance :dram_pt, DramPt
  port [:dram_pt, :pt_ch0_blk_new_openbank] => :pt_ch0_blk_new_openbank
  port [:dram_pt, :pt_ch1_blk_new_openbank] => :pt_ch1_blk_new_openbank
  port [:dram_pt, :pt_max_banks_open] => :dram_pt_pt_max_banks_open
  port [:dram_pt, :pt_max_time] => :dram_pt_pt_max_time
  port [:dram_pt, :dram_pt_max_banks_open_valid] => :dram_pt_max_banks_open_valid
  port [:dram_pt, :dram_pt_max_time_valid] => :dram_pt_max_time_valid
  port [:dram_pt, :dram_pt_ucb_data] => :dram_pt_dram_pt_ucb_data
  port :dram_rclk => [:dram_pt, :clk]
  port :dram_rst_l => [:dram_pt, :rst_l]
  port :dram_local_pt0_opened_bank => [:dram_pt, :dram_local_pt0_opened_bank]
  port :dram_local_pt1_opened_bank => [:dram_pt, :dram_local_pt1_opened_bank]
  port :dram_other_pt0_opened_bank => [:dram_pt, :dram_other_pt0_opened_bank]
  port :dram_other_pt1_opened_bank => [:dram_pt, :dram_other_pt1_opened_bank]
  port :que_max_banks_open_valid0 => [:dram_pt, :que_max_banks_open_valid0]
  port :que_max_banks_open_valid1 => [:dram_pt, :que_max_banks_open_valid1]
  port :que_max_banks_open0 => [:dram_pt, :que_max_banks_open0]
  port :que_max_banks_open1 => [:dram_pt, :que_max_banks_open1]
  port :que_max_time_valid0 => [:dram_pt, :que_max_time_valid0]
  port :que_max_time_valid1 => [:dram_pt, :que_max_time_valid1]
  port :dram_arst_l => [:dram_pt, :arst_l]
  port :dram_other_pt_max_banks_open_valid => [:dram_pt, :dram_other_pt_max_banks_open_valid]
  port :dram_other_pt_max_time_valid => [:dram_pt, :dram_other_pt_max_time_valid]
  port :dram_other_pt_ucb_data => [:dram_pt, :dram_other_pt_ucb_data]

  instance :dram_ucb, DramUcb
  port [:dram_ucb, :ucb_dram_rd_req_vld0] => :ucb_dram_rd_req_vld0
  port [:dram_ucb, :ucb_dram_rd_req_vld1] => :ucb_dram_rd_req_vld1
  port [:dram_ucb, :ucb_dram_wr_req_vld0] => :ucb_dram_wr_req_vld0
  port [:dram_ucb, :ucb_dram_wr_req_vld1] => :ucb_dram_wr_req_vld1
  port [:dram_ucb, :ucb_dram_addr] => :dram_ucb_ucb_dram_addr
  port [:dram_ucb, :ucb_dram_data] => :dram_ucb_ucb_dram_data
  port [:dram_ucb, :ucb_iob_data] => :dram_ucb_ucb_iob_data
  port [:dram_ucb, :ucb_iob_stall] => :ucb_iob_stall
  port [:dram_ucb, :ucb_iob_vld] => :ucb_iob_vld
  port [:dram_ucb, :ddr_clk_tr] => :dram_clk_tr
  port [:dram_ucb, :ucb_l2if_selfrsh] => :ucb_l2if_selfrsh
  port :jbus_rclk => [:dram_ucb, :clk]
  port :jbus_rst_l => [:dram_ucb, :rst_l]
  port :clspine_dram_selfrsh => [:dram_ucb, :clspine_dram_selfrsh]
  port :iob_ucb_data => [:dram_ucb, :iob_ucb_data]
  port :iob_ucb_stall => [:dram_ucb, :iob_ucb_stall]
  port :iob_ucb_vld => [:dram_ucb, :iob_ucb_vld]
  port :dram_ucb_ack_vld0 => [:dram_ucb, :dram_ucb_ack_vld0]
  port :dram_ucb_ack_vld1 => [:dram_ucb, :dram_ucb_ack_vld1]
  port :dram_ucb_nack_vld0 => [:dram_ucb, :dram_ucb_nack_vld0]
  port :dram_ucb_nack_vld1 => [:dram_ucb, :dram_ucb_nack_vld1]
  port :dram_ucb_data0 => [:dram_ucb, :dram_ucb_data0]
  port :dram_ucb_data1 => [:dram_ucb, :dram_ucb_data1]
  port :l2if_err_intr0 => [:dram_ucb, :l2if_err_intr0]
  port :l2if_err_intr1 => [:dram_ucb, :l2if_err_intr1]
  port :l2if_ucb_trig0 => [:dram_ucb, :l2if_ucb_trig0]
  port :l2if_ucb_trig1 => [:dram_ucb, :l2if_ucb_trig1]

  behavior do
    physical_dram_queue_empty <= reduce_and(channels_empty)
    cpu_cluster_header_gdbginit_l <= lit(1, width: 1)
    cpu_cluster_header_adbginit_l <= lit(1, width: 1)
    jbus_cluster_header_gdbginit_l <= lit(1, width: 1)
    jbus_cluster_header_adbginit_l <= lit(1, width: 1)
    test_stub_scan_long_chain_so_1 <= lit(0, width: 1)
    test_stub_scan_short_chain_so_1 <= lit(0, width: 1)
    test_stub_scan_long_chain_so_2 <= lit(0, width: 1)
    test_stub_scan_short_chain_so_2 <= lit(0, width: 1)
    jbus_cluster_header_sync_si <= lit(0, width: 1)
    dram_sctag0_chunk_id_r0 <= dramctl0_dram_sctag_chunk_id
    dram_sctag0_rd_req_id_r0 <= dramctl0_dram_sctag_rd_req_id
    dram_scbuf0_data_r2 <= dramctl0_dram_sctag_data
    dram_scbuf0_ecc_r2 <= dramctl0_dram_sctag_ecc
    dram_io_data0_out <= dramctl0_dram_io_data_out
    dram_io_addr0 <= dramctl0_dram_io_addr
    dram_io_bank0 <= dramctl0_dram_io_bank
    dram_io_cs0_l <= dramctl0_dram_io_cs_l
    dram_ucb_data0 <= dramctl0_dram_ucb_data
    que_max_banks_open0 <= dramctl0_que_max_banks_open
    ch0_que_pos <= dramctl0_que_int_pos
    ch0_que_int_wr_que_inv_info <= dramctl0_que_int_wr_que_inv_info
    ch0_que_ras_int_picked <= dramctl0_que_ras_int_picked
    ch0_que_b0_data_addr <= dramctl0_que_b0_data_addr
    ch0_que_l2req_valids <= dramctl0_que_l2req_valids
    ch0_que_b0_addr_picked <= dramctl0_que_b0_addr_picked
    ch0_que_b0_id_picked <= dramctl0_que_b0_id_picked
    ch0_que_b0_index_picked <= dramctl0_que_b0_index_picked
    ch0_que_mem_data <= dramctl0_que_mem_data
    ch0_dp_data_mecc0 <= dramctl0_dp_data_mecc0
    ch0_dp_data_mecc1 <= dramctl0_dp_data_mecc1
    ch0_dp_data_mecc2 <= dramctl0_dp_data_mecc2
    ch0_dp_data_mecc3 <= dramctl0_dp_data_mecc3
    ch0_dp_data_mecc4 <= dramctl0_dp_data_mecc4
    ch0_dp_data_mecc5 <= dramctl0_dp_data_mecc5
    ch0_dp_data_mecc6 <= dramctl0_dp_data_mecc6
    ch0_dp_data_mecc7 <= dramctl0_dp_data_mecc7
    ch0_err_syn <= dramctl0_err_syn
    ch0_err_loc <= dramctl0_err_loc
    listen_out0 <= dramctl0_listen_out
    ch0_que_cas_int_picked <= dramctl0_que_cas_int_picked
    dram_sctag1_chunk_id_r0 <= dramctl1_dram_sctag_chunk_id
    dram_sctag1_rd_req_id_r0 <= dramctl1_dram_sctag_rd_req_id
    dram_scbuf1_data_r2 <= dramctl1_dram_sctag_data
    dram_scbuf1_ecc_r2 <= dramctl1_dram_sctag_ecc
    dram_io_data1_out <= dramctl1_dram_io_data_out
    dram_io_addr1 <= dramctl1_dram_io_addr
    dram_io_bank1 <= dramctl1_dram_io_bank
    dram_io_cs1_l <= dramctl1_dram_io_cs_l
    dram_ucb_data1 <= dramctl1_dram_ucb_data
    que_max_banks_open1 <= dramctl1_que_max_banks_open
    ch1_que_pos <= dramctl1_que_int_pos
    ch1_que_int_wr_que_inv_info <= dramctl1_que_int_wr_que_inv_info
    ch1_que_ras_int_picked <= dramctl1_que_ras_int_picked
    ch1_que_b0_data_addr <= dramctl1_que_b0_data_addr
    ch1_que_l2req_valids <= dramctl1_que_l2req_valids
    ch1_que_b0_addr_picked <= dramctl1_que_b0_addr_picked
    ch1_que_b0_id_picked <= dramctl1_que_b0_id_picked
    ch1_que_b0_index_picked <= dramctl1_que_b0_index_picked
    ch1_que_mem_data <= dramctl1_que_mem_data
    ch1_dp_data_mecc0 <= dramctl1_dp_data_mecc0
    ch1_dp_data_mecc1 <= dramctl1_dp_data_mecc1
    ch1_dp_data_mecc2 <= dramctl1_dp_data_mecc2
    ch1_dp_data_mecc3 <= dramctl1_dp_data_mecc3
    ch1_dp_data_mecc4 <= dramctl1_dp_data_mecc4
    ch1_dp_data_mecc5 <= dramctl1_dp_data_mecc5
    ch1_dp_data_mecc6 <= dramctl1_dp_data_mecc6
    ch1_dp_data_mecc7 <= dramctl1_dp_data_mecc7
    ch1_err_syn <= dramctl1_err_syn
    ch1_err_loc <= dramctl1_err_loc
    listen_out1 <= dramctl1_listen_out
    ch1_que_cas_int_picked <= dramctl1_que_cas_int_picked
    pt_max_banks_open <= dram_pt_pt_max_banks_open
    pt_max_time <= dram_pt_pt_max_time
    dram_pt_ucb_data <= dram_pt_dram_pt_ucb_data
    ucb_dram_addr <= dram_ucb_ucb_dram_addr
    ucb_dram_data <= dram_ucb_ucb_dram_data
    ucb_iob_data <= dram_ucb_ucb_iob_data
    channels_empty <= cat(dramctl1_physical_dram_queue_empty, dramctl0_physical_dram_queue_empty)
    cpu_cluster_si <= lit(0, width: 1)
    dram_cluster_si <= lit(0, width: 1)
    dram_so <= lit(0, width: 1)
    jbus_cluster_si <= lit(0, width: 1)
    long_chain_so_0 <= lit(0, width: 1)
    short_chain_so_0 <= lit(0, width: 1)
  end
end
