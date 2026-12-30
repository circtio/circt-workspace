# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dramctl.v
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

# design/sys/iop/dram/rtl/dramctl.v:23 (fixed configuration)
class Dramctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dramctl"
  end

  input :fast_boot
  output :physical_dram_queue_empty
  output :l2if_ucb_trig
  output :dram_sctag_chunk_id, width: 2
  output :dram_sctag_data_vld
  output :dram_sctag_rd_req_id, width: 3
  output :dram_sctag_data, width: 128
  output :dram_sctag_mecc_err
  output :dram_sctag_pa_err
  output :dram_sctag_secc_err
  output :dram_sctag_ecc, width: 28
  output :dram_sctag_rd_ack
  output :dram_sctag_wr_ack
  output :dram_io_data_out, width: 288
  output :dram_io_addr, width: 15
  output :dram_io_bank, width: 3
  output :dram_io_cas_l
  output :dram_io_cke
  output :dram_io_cs_l, width: 4
  output :dram_io_drive_data
  output :dram_io_drive_enable
  output :dram_io_ras_l
  output :dram_io_write_en_l
  output :dram_io_pad_enable
  output :dram_io_clk_enable
  output :dram_io_ptr_clk_inv, width: 5
  output :dram_io_pad_clk_inv
  output :dram_io_channel_disabled
  output :dram_ucb_ack_vld
  output :dram_ucb_nack_vld
  output :dram_ucb_data, width: 64
  output :l2if_err_intr
  output :dram_local_pt_opened_bank
  output :que_max_banks_open_valid
  output :que_max_banks_open, width: 17
  output :que_max_time_valid
  output :dram_sctag_scb_mecc_err
  output :dram_sctag_scb_secc_err
  output :que_int_pos, width: 5
  output :que_int_wr_que_inv_info, width: 7
  output :que_ras_int_picked, width: 8
  output :que_b0_data_addr, width: 6
  output :que_l2req_valids, width: 8
  output :que_b0_addr_picked, width: 36
  output :que_b0_id_picked, width: 3
  output :que_b0_index_picked, width: 3
  output :que_b0_cmd_picked
  output :que_channel_picked
  output :dp_data_valid_d1
  output :dram_data_val_other_ch
  output :que_mem_data, width: 256
  output :dp_data_mecc0, width: 4
  output :dp_data_mecc1, width: 4
  output :dp_data_mecc2, width: 4
  output :dp_data_mecc3, width: 4
  output :dp_data_mecc4, width: 4
  output :dp_data_mecc5, width: 4
  output :dp_data_mecc6, width: 4
  output :dp_data_mecc7, width: 4
  output :err_syn, width: 16
  output :err_loc, width: 36
  output :que_channel_disabled
  output :l2if_channel_disabled
  output :listen_out, width: 65
  output :que_cas_int_picked, width: 8
  output :que_wr_cas_ch01_picked
  output :que_mux_write_en
  input :ucb_l2if_selfrsh
  input :dram_dbginit_l
  input :sctag_dram_rd_req
  input :sctag_dram_rd_dummy_req
  input :sctag_dram_data_vld
  input :sctag_dram_rd_req_id, width: 3
  input :sctag_dram_addr, width: 35
  input :sctag_dram_wr_req
  input :sctag_dram_wr_data, width: 64
  input :sctag_dram_data_mecc
  input :cmp_clk
  input :dram_clk
  input :cmp_rst_l
  input :dram_rst_l
  input :dram_arst_l
  input :io_dram_data_valid
  input :io_dram_data_in, width: 256
  input :io_dram_ecc_in, width: 32
  input :ucb_dram_rd_req_vld
  input :ucb_dram_wr_req_vld
  input :ucb_dram_addr, width: 32
  input :ucb_dram_data, width: 64
  input :pt_ch_blk_new_openbank
  input :pt_max_banks_open, width: 17
  input :pt_max_time, width: 16
  input :dram_dram_rx_sync
  input :dram_dram_tx_sync
  input :dram_jbus_rx_sync
  input :dram_jbus_tx_sync
  input :ch0_que_ras_int_picked, width: 8
  input :ch0_que_b0_data_addr, width: 6
  input :ch0_que_channel_picked
  input :ch1_que_l2req_valids, width: 8
  input :ch1_que_b0_addr_picked, width: 36
  input :ch1_que_b0_id_picked, width: 3
  input :ch1_que_b0_index_picked, width: 3
  input :ch1_que_b0_cmd_picked
  input :ch1_que_int_wr_que_inv_info, width: 7
  input :other_que_pos, width: 5
  input :ch0_dram_data_val_other_ch
  input :ch0_dram_sctag_chunk_id, width: 2
  input :ch0_dram_sctag_rd_req_id, width: 3
  input :ch0_dram_sctag_data, width: 128
  input :ch0_dram_sctag_ecc, width: 28
  input :ch0_dram_sctag_mecc_err
  input :ch0_dram_sctag_pa_err
  input :ch0_dram_sctag_secc_err
  input :ch0_dp_data_valid_d1
  input :ch0_err_syn, width: 16
  input :ch0_err_loc, width: 36
  input :ch1_que_mem_data, width: 256
  input :ch1_dp_data_mecc0, width: 4
  input :ch1_dp_data_mecc1, width: 4
  input :ch1_dp_data_mecc2, width: 4
  input :ch1_dp_data_mecc3, width: 4
  input :ch1_dp_data_mecc4, width: 4
  input :ch1_dp_data_mecc5, width: 4
  input :ch1_dp_data_mecc6, width: 4
  input :ch1_dp_data_mecc7, width: 4
  input :other_channel_disabled
  input :other_que_channel_disabled
  input :sehold
  input :mem_bypass
  input :ch0_que_cas_int_picked, width: 8
  input :ch0_que_wr_cas_ch01_picked
  input :ch0_que_mux_write_en

  wire :config_reg, width: 9
  wire :dp_data_in, width: 256
  wire :dp_data_valid
  wire :dp_ecc_in, width: 32
  wire :dram_cpu_wr_addr, width: 4
  wire :dram_cpu_wr_data, width: 64
  wire :dram_cpu_wr_en, width: 4
  wire :dram_fail_over_mode
  wire :l2if_data_mecc0, width: 4
  wire :l2if_data_mecc1, width: 4
  wire :l2if_data_mecc2, width: 4
  wire :l2if_data_mecc3, width: 4
  wire :l2if_data_mecc4, width: 4
  wire :l2if_data_mecc5, width: 4
  wire :l2if_data_mecc6, width: 4
  wire :l2if_data_mecc7, width: 4
  wire :l2if_data_wr_addr, width: 3
  wire :l2if_dbg_trig_en
  wire :l2if_err_addr_reg, width: 36
  wire :l2if_err_cnt, width: 18
  wire :l2if_err_loc, width: 36
  wire :l2if_err_sts_reg, width: 23
  wire :l2if_que_addr, width: 32
  wire :l2if_que_data, width: 64
  wire :l2if_que_rd_req_vld
  wire :l2if_que_wr_req_vld
  wire :l2if_rd_addr, width: 36
  wire :l2if_rd_id, width: 3
  wire :l2if_rd_req
  wire :l2if_scrb_data, width: 256
  wire :l2if_scrb_data_en
  wire :l2if_scrb_ecc, width: 34
  wire :l2if_wr_addr, width: 36
  wire :l2if_wr_req
  wire :que_addr_bank_low_sel
  wire :que_dram_clk_toggle
  wire :que_eight_bank_mode
  wire :que_l2if_ack_vld
  wire :que_l2if_data, width: 64
  wire :que_l2if_nack_vld
  wire :que_l2if_send_info, width: 10
  wire :que_margin_reg, width: 5
  wire :que_mem_addr, width: 5
  wire :que_rank1_present
  wire :que_scrb_addr, width: 33
  wire :que_wr_entry_free, width: 4
  wire :que_wr_req
  wire :readqbank0vld0
  wire :readqbank0vld1
  wire :readqbank0vld2
  wire :readqbank0vld3
  wire :readqbank0vld4
  wire :readqbank0vld5
  wire :readqbank0vld6
  wire :readqbank0vld7
  wire :writeqbank0vld0
  wire :writeqbank0vld1
  wire :writeqbank0vld2
  wire :writeqbank0vld3
  wire :writeqbank0vld4
  wire :writeqbank0vld5
  wire :writeqbank0vld6
  wire :writeqbank0vld7
  wire :l2if_que_selfrsh
  wire :dram_l2if_dram_ucb_data, width: 64
  wire :dram_l2if_l2if_que_addr, width: 32
  wire :dram_l2if_l2if_que_data, width: 64
  wire :dram_l2if_dram_sctag_chunk_id, width: 2
  wire :dram_l2if_dram_sctag_rd_req_id, width: 3
  wire :dram_l2if_dram_sctag_data, width: 128
  wire :dram_l2if_dram_sctag_ecc, width: 28
  wire :dram_l2if_l2if_data_mecc0, width: 4
  wire :dram_l2if_l2if_data_mecc1, width: 4
  wire :dram_l2if_l2if_data_mecc2, width: 4
  wire :dram_l2if_l2if_data_mecc3, width: 4
  wire :dram_l2if_l2if_data_mecc4, width: 4
  wire :dram_l2if_l2if_data_mecc5, width: 4
  wire :dram_l2if_l2if_data_mecc6, width: 4
  wire :dram_l2if_l2if_data_mecc7, width: 4
  wire :dram_l2if_l2if_data_wr_addr, width: 3
  wire :dram_l2if_dram_cpu_wr_addr, width: 4
  wire :dram_l2if_dram_cpu_wr_en, width: 4
  wire :dram_l2if_dram_cpu_wr_data, width: 64
  wire :dram_l2if_l2if_rd_addr, width: 36
  wire :dram_l2if_l2if_wr_addr, width: 36
  wire :dram_l2if_l2if_rd_id, width: 3
  wire :dram_l2if_l2if_scrb_data, width: 256
  wire :dram_l2if_l2if_scrb_ecc, width: 34
  wire :dram_l2if_l2if_err_loc, width: 36
  wire :dram_l2if_l2if_err_cnt, width: 18
  wire :dram_l2if_l2if_err_addr_reg, width: 36
  wire :dram_l2if_l2if_err_sts_reg, width: 23
  wire :dram_l2if_err_loc, width: 36
  wire :dram_l2if_err_syn, width: 16
  wire :dram_dctl_que_margin_reg, width: 5
  wire :dram_dctl_dp_data_in, width: 256
  wire :dram_dctl_dp_ecc_in, width: 32
  wire :dram_dctl_que_scrb_addr, width: 33
  wire :dram_dctl_que_wr_entry_free, width: 4
  wire :dram_dctl_config_reg, width: 9
  wire :dram_dctl_que_mem_addr, width: 5
  wire :dram_dctl_dram_io_data_out, width: 288
  wire :dram_dctl_dram_io_addr, width: 15
  wire :dram_dctl_dram_io_bank, width: 3
  wire :dram_dctl_dram_io_cs_l, width: 4
  wire :dram_dctl_dram_io_ptr_clk_inv, width: 5
  wire :dram_dctl_que_l2if_data, width: 64
  wire :dram_dctl_que_l2if_send_info, width: 10
  wire :dram_dctl_que_max_banks_open, width: 17
  wire :dram_dctl_que_int_wr_que_inv_info, width: 7
  wire :dram_dctl_que_ras_int_picked, width: 8
  wire :dram_dctl_que_b0_data_addr, width: 6
  wire :dram_dctl_que_l2req_valids, width: 8
  wire :dram_dctl_que_b0_addr_picked, width: 36
  wire :dram_dctl_que_b0_id_picked, width: 3
  wire :dram_dctl_que_b0_index_picked, width: 3
  wire :dram_dctl_que_int_pos, width: 5
  wire :dram_dctl_dp_data_mecc0, width: 4
  wire :dram_dctl_dp_data_mecc1, width: 4
  wire :dram_dctl_dp_data_mecc2, width: 4
  wire :dram_dctl_dp_data_mecc3, width: 4
  wire :dram_dctl_dp_data_mecc4, width: 4
  wire :dram_dctl_dp_data_mecc5, width: 4
  wire :dram_dctl_dp_data_mecc6, width: 4
  wire :dram_dctl_dp_data_mecc7, width: 4
  wire :dram_dctl_que_cas_int_picked, width: 8
  wire :dram_mem_que_mem_data, width: 256
  wire :dram_mem_listen_out, width: 65

  instance :dram_l2if, DramL2if
  port [:dram_l2if, :dram_ucb_ack_vld] => :dram_ucb_ack_vld
  port [:dram_l2if, :dram_ucb_nack_vld] => :dram_ucb_nack_vld
  port [:dram_l2if, :dram_ucb_data] => :dram_l2if_dram_ucb_data
  port [:dram_l2if, :l2if_que_rd_req_vld] => :l2if_que_rd_req_vld
  port [:dram_l2if, :l2if_que_wr_req_vld] => :l2if_que_wr_req_vld
  port [:dram_l2if, :l2if_que_addr] => :dram_l2if_l2if_que_addr
  port [:dram_l2if, :l2if_que_data] => :dram_l2if_l2if_que_data
  port [:dram_l2if, :dram_sctag_chunk_id] => :dram_l2if_dram_sctag_chunk_id
  port [:dram_l2if, :dram_sctag_data_vld] => :dram_sctag_data_vld
  port [:dram_l2if, :dram_sctag_rd_req_id] => :dram_l2if_dram_sctag_rd_req_id
  port [:dram_l2if, :dram_sctag_data] => :dram_l2if_dram_sctag_data
  port [:dram_l2if, :dram_sctag_mecc_err] => :dram_sctag_mecc_err
  port [:dram_l2if, :dram_sctag_pa_err] => :dram_sctag_pa_err
  port [:dram_l2if, :dram_sctag_secc_err] => :dram_sctag_secc_err
  port [:dram_l2if, :dram_sctag_ecc] => :dram_l2if_dram_sctag_ecc
  port [:dram_l2if, :dram_sctag_rd_ack] => :dram_sctag_rd_ack
  port [:dram_l2if, :dram_sctag_wr_ack] => :dram_sctag_wr_ack
  port [:dram_l2if, :l2if_data_mecc0] => :dram_l2if_l2if_data_mecc0
  port [:dram_l2if, :l2if_data_mecc1] => :dram_l2if_l2if_data_mecc1
  port [:dram_l2if, :l2if_data_mecc2] => :dram_l2if_l2if_data_mecc2
  port [:dram_l2if, :l2if_data_mecc3] => :dram_l2if_l2if_data_mecc3
  port [:dram_l2if, :l2if_data_mecc4] => :dram_l2if_l2if_data_mecc4
  port [:dram_l2if, :l2if_data_mecc5] => :dram_l2if_l2if_data_mecc5
  port [:dram_l2if, :l2if_data_mecc6] => :dram_l2if_l2if_data_mecc6
  port [:dram_l2if, :l2if_data_mecc7] => :dram_l2if_l2if_data_mecc7
  port [:dram_l2if, :l2if_data_wr_addr] => :dram_l2if_l2if_data_wr_addr
  port [:dram_l2if, :dram_cpu_wr_addr] => :dram_l2if_dram_cpu_wr_addr
  port [:dram_l2if, :dram_cpu_wr_en] => :dram_l2if_dram_cpu_wr_en
  port [:dram_l2if, :dram_cpu_wr_data] => :dram_l2if_dram_cpu_wr_data
  port [:dram_l2if, :l2if_wr_req] => :l2if_wr_req
  port [:dram_l2if, :l2if_rd_req] => :l2if_rd_req
  port [:dram_l2if, :l2if_rd_addr] => :dram_l2if_l2if_rd_addr
  port [:dram_l2if, :l2if_wr_addr] => :dram_l2if_l2if_wr_addr
  port [:dram_l2if, :l2if_rd_id] => :dram_l2if_l2if_rd_id
  port [:dram_l2if, :l2if_scrb_data_en] => :l2if_scrb_data_en
  port [:dram_l2if, :l2if_scrb_data] => :dram_l2if_l2if_scrb_data
  port [:dram_l2if, :l2if_scrb_ecc] => :dram_l2if_l2if_scrb_ecc
  port [:dram_l2if, :l2if_err_loc] => :dram_l2if_l2if_err_loc
  port [:dram_l2if, :l2if_err_cnt] => :dram_l2if_l2if_err_cnt
  port [:dram_l2if, :l2if_dbg_trig_en] => :l2if_dbg_trig_en
  port [:dram_l2if, :l2if_err_intr] => :l2if_err_intr
  port [:dram_l2if, :dram_sctag_scb_mecc_err] => :dram_sctag_scb_mecc_err
  port [:dram_l2if, :dram_sctag_scb_secc_err] => :dram_sctag_scb_secc_err
  port [:dram_l2if, :l2if_err_addr_reg] => :dram_l2if_l2if_err_addr_reg
  port [:dram_l2if, :l2if_err_sts_reg] => :dram_l2if_l2if_err_sts_reg
  port [:dram_l2if, :dram_data_val_other_ch] => :dram_data_val_other_ch
  port [:dram_l2if, :dp_data_valid_d1] => :dp_data_valid_d1
  port [:dram_l2if, :l2if_channel_disabled] => :l2if_channel_disabled
  port [:dram_l2if, :err_loc] => :dram_l2if_err_loc
  port [:dram_l2if, :err_syn] => :dram_l2if_err_syn
  port [:dram_l2if, :l2if_ucb_trig] => :l2if_ucb_trig
  port [:dram_l2if, :l2if_que_selfrsh] => :l2if_que_selfrsh
  port :cmp_clk => [:dram_l2if, :clk]
  port :cmp_rst_l => [:dram_l2if, :rst_l]
  port :dram_arst_l => [:dram_l2if, :arst_l]
  port :ucb_l2if_selfrsh => [:dram_l2if, :ucb_l2if_selfrsh]
  port :que_wr_req => [:dram_l2if, :que_wr_req]
  port :sctag_dram_rd_req => [:dram_l2if, :sctag_dram_rd_req]
  port :sctag_dram_rd_dummy_req => [:dram_l2if, :sctag_dram_rd_dummy_req]
  port :sctag_dram_rd_req_id => [:dram_l2if, :sctag_dram_rd_req_id]
  port :sctag_dram_addr => [:dram_l2if, :sctag_dram_addr]
  port :sctag_dram_wr_req => [:dram_l2if, :sctag_dram_wr_req]
  port :sctag_dram_data_vld => [:dram_l2if, :sctag_dram_data_vld]
  port :sctag_dram_wr_data => [:dram_l2if, :sctag_dram_wr_data]
  port :sctag_dram_data_mecc => [:dram_l2if, :sctag_dram_data_mecc]
  port :readqbank0vld0 => [:dram_l2if, :readqbank0vld0]
  port :readqbank0vld1 => [:dram_l2if, :readqbank0vld1]
  port :readqbank0vld2 => [:dram_l2if, :readqbank0vld2]
  port :readqbank0vld3 => [:dram_l2if, :readqbank0vld3]
  port :writeqbank0vld0 => [:dram_l2if, :writeqbank0vld0]
  port :writeqbank0vld1 => [:dram_l2if, :writeqbank0vld1]
  port :writeqbank0vld2 => [:dram_l2if, :writeqbank0vld2]
  port :writeqbank0vld3 => [:dram_l2if, :writeqbank0vld3]
  port :readqbank0vld4 => [:dram_l2if, :readqbank0vld4]
  port :readqbank0vld5 => [:dram_l2if, :readqbank0vld5]
  port :readqbank0vld6 => [:dram_l2if, :readqbank0vld6]
  port :readqbank0vld7 => [:dram_l2if, :readqbank0vld7]
  port :writeqbank0vld4 => [:dram_l2if, :writeqbank0vld4]
  port :writeqbank0vld5 => [:dram_l2if, :writeqbank0vld5]
  port :writeqbank0vld6 => [:dram_l2if, :writeqbank0vld6]
  port :writeqbank0vld7 => [:dram_l2if, :writeqbank0vld7]
  port :que_scrb_addr => [:dram_l2if, :que_scrb_addr]
  port :dram_fail_over_mode => [:dram_l2if, :dram_fail_over_mode]
  port :que_wr_entry_free => [:dram_l2if, :que_wr_entry_free]
  port :config_reg => [:dram_l2if, :config_reg]
  port :que_rank1_present => [:dram_l2if, :que_rank1_present]
  port :ucb_dram_rd_req_vld => [:dram_l2if, :ucb_dram_rd_req_vld]
  port :ucb_dram_wr_req_vld => [:dram_l2if, :ucb_dram_wr_req_vld]
  port :ucb_dram_addr => [:dram_l2if, :ucb_dram_addr]
  port :ucb_dram_data => [:dram_l2if, :ucb_dram_data]
  port :que_eight_bank_mode => [:dram_l2if, :que_eight_bank_mode]
  port :que_l2if_ack_vld => [:dram_l2if, :que_l2if_ack_vld]
  port :que_l2if_nack_vld => [:dram_l2if, :que_l2if_nack_vld]
  port :que_l2if_data => [:dram_l2if, :que_l2if_data]
  port :que_dram_clk_toggle => [:dram_l2if, :que_dram_clk_toggle]
  port :dp_data_valid => [:dram_l2if, :dp_data_valid]
  port :que_l2if_send_info => [:dram_l2if, :que_l2if_send_info]
  port :dp_data_in => [:dram_l2if, :dp_data_in]
  port :dp_ecc_in => [:dram_l2if, :dp_ecc_in]
  port :dram_dram_rx_sync => [:dram_l2if, :dram_dram_rx_sync]
  port :dram_dram_tx_sync => [:dram_l2if, :dram_dram_tx_sync]
  port :dram_jbus_rx_sync => [:dram_l2if, :dram_jbus_rx_sync]
  port :dram_jbus_tx_sync => [:dram_l2if, :dram_jbus_tx_sync]
  port :que_addr_bank_low_sel => [:dram_l2if, :que_addr_bank_low_sel]
  port :que_channel_disabled => [:dram_l2if, :que_channel_disabled]
  port :other_channel_disabled => [:dram_l2if, :other_channel_disabled]
  port :ch0_err_loc => [:dram_l2if, :ch0_err_loc]
  port :ch0_err_syn => [:dram_l2if, :ch0_err_syn]
  port :ch0_dp_data_valid_d1 => [:dram_l2if, :ch0_dp_data_valid_d1]
  port :ch0_dram_data_val_other_ch => [:dram_l2if, :ch0_dram_data_val_other_ch]
  port :ch0_dram_sctag_chunk_id => [:dram_l2if, :ch0_dram_sctag_chunk_id]
  port :ch0_dram_sctag_rd_req_id => [:dram_l2if, :ch0_dram_sctag_rd_req_id]
  port :ch0_dram_sctag_data => [:dram_l2if, :ch0_dram_sctag_data]
  port :ch0_dram_sctag_ecc => [:dram_l2if, :ch0_dram_sctag_ecc]
  port :ch0_dram_sctag_mecc_err => [:dram_l2if, :ch0_dram_sctag_mecc_err]
  port :ch0_dram_sctag_pa_err => [:dram_l2if, :ch0_dram_sctag_pa_err]
  port :ch0_dram_sctag_secc_err => [:dram_l2if, :ch0_dram_sctag_secc_err]

  instance :dram_dctl, DramDctl
  port :fast_boot => [:dram_dctl, :fast_boot]
  port [:dram_dctl, :physical_dram_queue_empty] => :physical_dram_queue_empty
  port [:dram_dctl, :que_margin_reg] => :dram_dctl_que_margin_reg
  port [:dram_dctl, :readqbank0vld0] => :readqbank0vld0
  port [:dram_dctl, :readqbank0vld1] => :readqbank0vld1
  port [:dram_dctl, :readqbank0vld2] => :readqbank0vld2
  port [:dram_dctl, :readqbank0vld3] => :readqbank0vld3
  port [:dram_dctl, :writeqbank0vld0] => :writeqbank0vld0
  port [:dram_dctl, :writeqbank0vld1] => :writeqbank0vld1
  port [:dram_dctl, :writeqbank0vld2] => :writeqbank0vld2
  port [:dram_dctl, :writeqbank0vld3] => :writeqbank0vld3
  port [:dram_dctl, :readqbank0vld4] => :readqbank0vld4
  port [:dram_dctl, :readqbank0vld5] => :readqbank0vld5
  port [:dram_dctl, :readqbank0vld6] => :readqbank0vld6
  port [:dram_dctl, :readqbank0vld7] => :readqbank0vld7
  port [:dram_dctl, :writeqbank0vld4] => :writeqbank0vld4
  port [:dram_dctl, :writeqbank0vld5] => :writeqbank0vld5
  port [:dram_dctl, :writeqbank0vld6] => :writeqbank0vld6
  port [:dram_dctl, :writeqbank0vld7] => :writeqbank0vld7
  port [:dram_dctl, :que_wr_req] => :que_wr_req
  port [:dram_dctl, :dp_data_in] => :dram_dctl_dp_data_in
  port [:dram_dctl, :dp_ecc_in] => :dram_dctl_dp_ecc_in
  port [:dram_dctl, :que_scrb_addr] => :dram_dctl_que_scrb_addr
  port [:dram_dctl, :dram_fail_over_mode] => :dram_fail_over_mode
  port [:dram_dctl, :que_wr_entry_free] => :dram_dctl_que_wr_entry_free
  port [:dram_dctl, :config_reg] => :dram_dctl_config_reg
  port [:dram_dctl, :que_rank1_present] => :que_rank1_present
  port [:dram_dctl, :que_addr_bank_low_sel] => :que_addr_bank_low_sel
  port [:dram_dctl, :que_eight_bank_mode] => :que_eight_bank_mode
  port [:dram_dctl, :que_mem_addr] => :dram_dctl_que_mem_addr
  port [:dram_dctl, :dram_io_data_out] => :dram_dctl_dram_io_data_out
  port [:dram_dctl, :dram_io_addr] => :dram_dctl_dram_io_addr
  port [:dram_dctl, :dram_io_bank] => :dram_dctl_dram_io_bank
  port [:dram_dctl, :dram_io_cas_l] => :dram_io_cas_l
  port [:dram_dctl, :dram_io_cke] => :dram_io_cke
  port [:dram_dctl, :dram_io_cs_l] => :dram_dctl_dram_io_cs_l
  port [:dram_dctl, :dram_io_drive_data] => :dram_io_drive_data
  port [:dram_dctl, :dram_io_drive_enable] => :dram_io_drive_enable
  port [:dram_dctl, :dram_io_ras_l] => :dram_io_ras_l
  port [:dram_dctl, :dram_io_write_en_l] => :dram_io_write_en_l
  port [:dram_dctl, :dram_io_pad_enable] => :dram_io_pad_enable
  port [:dram_dctl, :dram_io_clk_enable] => :dram_io_clk_enable
  port [:dram_dctl, :dram_io_pad_clk_inv] => :dram_io_pad_clk_inv
  port [:dram_dctl, :dram_io_ptr_clk_inv] => :dram_dctl_dram_io_ptr_clk_inv
  port [:dram_dctl, :dram_io_channel_disabled] => :dram_io_channel_disabled
  port [:dram_dctl, :que_l2if_ack_vld] => :que_l2if_ack_vld
  port [:dram_dctl, :que_l2if_nack_vld] => :que_l2if_nack_vld
  port [:dram_dctl, :que_l2if_data] => :dram_dctl_que_l2if_data
  port [:dram_dctl, :que_dram_clk_toggle] => :que_dram_clk_toggle
  port [:dram_dctl, :dp_data_valid] => :dp_data_valid
  port [:dram_dctl, :que_l2if_send_info] => :dram_dctl_que_l2if_send_info
  port [:dram_dctl, :dram_local_pt_opened_bank] => :dram_local_pt_opened_bank
  port [:dram_dctl, :que_max_banks_open_valid] => :que_max_banks_open_valid
  port [:dram_dctl, :que_max_banks_open] => :dram_dctl_que_max_banks_open
  port [:dram_dctl, :que_max_time_valid] => :que_max_time_valid
  port [:dram_dctl, :que_int_wr_que_inv_info] => :dram_dctl_que_int_wr_que_inv_info
  port [:dram_dctl, :que_ras_int_picked] => :dram_dctl_que_ras_int_picked
  port [:dram_dctl, :que_b0_data_addr] => :dram_dctl_que_b0_data_addr
  port [:dram_dctl, :que_l2req_valids] => :dram_dctl_que_l2req_valids
  port [:dram_dctl, :que_b0_addr_picked] => :dram_dctl_que_b0_addr_picked
  port [:dram_dctl, :que_b0_id_picked] => :dram_dctl_que_b0_id_picked
  port [:dram_dctl, :que_b0_index_picked] => :dram_dctl_que_b0_index_picked
  port [:dram_dctl, :que_b0_cmd_picked] => :que_b0_cmd_picked
  port [:dram_dctl, :que_channel_picked] => :que_channel_picked
  port [:dram_dctl, :que_int_pos] => :dram_dctl_que_int_pos
  port [:dram_dctl, :que_channel_disabled] => :que_channel_disabled
  port [:dram_dctl, :dp_data_mecc0] => :dram_dctl_dp_data_mecc0
  port [:dram_dctl, :dp_data_mecc1] => :dram_dctl_dp_data_mecc1
  port [:dram_dctl, :dp_data_mecc2] => :dram_dctl_dp_data_mecc2
  port [:dram_dctl, :dp_data_mecc3] => :dram_dctl_dp_data_mecc3
  port [:dram_dctl, :dp_data_mecc4] => :dram_dctl_dp_data_mecc4
  port [:dram_dctl, :dp_data_mecc5] => :dram_dctl_dp_data_mecc5
  port [:dram_dctl, :dp_data_mecc6] => :dram_dctl_dp_data_mecc6
  port [:dram_dctl, :dp_data_mecc7] => :dram_dctl_dp_data_mecc7
  port [:dram_dctl, :que_cas_int_picked] => :dram_dctl_que_cas_int_picked
  port [:dram_dctl, :que_wr_cas_ch01_picked] => :que_wr_cas_ch01_picked
  port [:dram_dctl, :que_mux_write_en] => :que_mux_write_en
  port :dram_clk => [:dram_dctl, :clk]
  port :dram_rst_l => [:dram_dctl, :rst_l]
  port :dram_arst_l => [:dram_dctl, :arst_l]
  port :sehold => [:dram_dctl, :sehold]
  port :l2if_que_selfrsh => [:dram_dctl, :l2if_que_selfrsh]
  port :dram_dbginit_l => [:dram_dctl, :dram_dbginit_l]
  port :l2if_data_mecc0 => [:dram_dctl, :l2if_data_mecc0]
  port :l2if_data_mecc1 => [:dram_dctl, :l2if_data_mecc1]
  port :l2if_data_mecc2 => [:dram_dctl, :l2if_data_mecc2]
  port :l2if_data_mecc3 => [:dram_dctl, :l2if_data_mecc3]
  port :l2if_data_mecc4 => [:dram_dctl, :l2if_data_mecc4]
  port :l2if_data_mecc5 => [:dram_dctl, :l2if_data_mecc5]
  port :l2if_data_mecc6 => [:dram_dctl, :l2if_data_mecc6]
  port :l2if_data_mecc7 => [:dram_dctl, :l2if_data_mecc7]
  port :l2if_rd_id => [:dram_dctl, :l2if_rd_id]
  port :l2if_rd_addr => [:dram_dctl, :l2if_rd_addr]
  port :l2if_wr_addr => [:dram_dctl, :l2if_wr_addr]
  port :l2if_wr_req => [:dram_dctl, :l2if_wr_req]
  port :l2if_rd_req => [:dram_dctl, :l2if_rd_req]
  port :l2if_dbg_trig_en => [:dram_dctl, :l2if_dbg_trig_en]
  port :l2if_data_wr_addr => [:dram_dctl, :l2if_data_wr_addr]
  port :l2if_err_addr_reg => [:dram_dctl, :l2if_err_addr_reg]
  port :l2if_err_sts_reg => [:dram_dctl, :l2if_err_sts_reg]
  port :l2if_err_loc => [:dram_dctl, :l2if_err_loc]
  port :l2if_err_cnt => [:dram_dctl, :l2if_err_cnt]
  port :que_mem_data => [:dram_dctl, :que_mem_data]
  port :io_dram_data_valid => [:dram_dctl, :io_dram_data_valid]
  port :io_dram_data_in => [:dram_dctl, :io_dram_data_in]
  port :io_dram_ecc_in => [:dram_dctl, :io_dram_ecc_in]
  port :l2if_que_rd_req_vld => [:dram_dctl, :l2if_que_rd_req_vld]
  port :l2if_que_wr_req_vld => [:dram_dctl, :l2if_que_wr_req_vld]
  port :l2if_que_addr => [:dram_dctl, :l2if_que_addr]
  port :l2if_que_data => [:dram_dctl, :l2if_que_data]
  port :l2if_scrb_data_en => [:dram_dctl, :l2if_scrb_data_en]
  port :l2if_scrb_data => [:dram_dctl, :l2if_scrb_data]
  port :l2if_scrb_ecc => [:dram_dctl, :l2if_scrb_ecc]
  port :pt_ch_blk_new_openbank => [:dram_dctl, :pt_ch_blk_new_openbank]
  port :pt_max_banks_open => [:dram_dctl, :pt_max_banks_open]
  port :pt_max_time => [:dram_dctl, :pt_max_time]
  port :ch0_que_ras_int_picked => [:dram_dctl, :ch0_que_ras_int_picked]
  port :ch0_que_b0_data_addr => [:dram_dctl, :ch0_que_b0_data_addr]
  port :ch0_que_channel_picked => [:dram_dctl, :ch0_que_channel_picked]
  port :ch1_que_l2req_valids => [:dram_dctl, :ch1_que_l2req_valids]
  port :ch1_que_b0_addr_picked => [:dram_dctl, :ch1_que_b0_addr_picked]
  port :ch1_que_b0_id_picked => [:dram_dctl, :ch1_que_b0_id_picked]
  port :ch1_que_b0_index_picked => [:dram_dctl, :ch1_que_b0_index_picked]
  port :ch1_que_b0_cmd_picked => [:dram_dctl, :ch1_que_b0_cmd_picked]
  port :other_que_channel_disabled => [:dram_dctl, :other_que_channel_disabled]
  port :ch1_que_int_wr_que_inv_info => [:dram_dctl, :ch1_que_int_wr_que_inv_info]
  port :other_que_pos => [:dram_dctl, :other_que_pos]
  port :ch1_que_mem_data => [:dram_dctl, :ch1_que_mem_data]
  port :ch1_dp_data_mecc0 => [:dram_dctl, :ch1_dp_data_mecc0]
  port :ch1_dp_data_mecc1 => [:dram_dctl, :ch1_dp_data_mecc1]
  port :ch1_dp_data_mecc2 => [:dram_dctl, :ch1_dp_data_mecc2]
  port :ch1_dp_data_mecc3 => [:dram_dctl, :ch1_dp_data_mecc3]
  port :ch1_dp_data_mecc4 => [:dram_dctl, :ch1_dp_data_mecc4]
  port :ch1_dp_data_mecc5 => [:dram_dctl, :ch1_dp_data_mecc5]
  port :ch1_dp_data_mecc6 => [:dram_dctl, :ch1_dp_data_mecc6]
  port :ch1_dp_data_mecc7 => [:dram_dctl, :ch1_dp_data_mecc7]
  port :ch0_que_cas_int_picked => [:dram_dctl, :ch0_que_cas_int_picked]
  port :ch0_que_wr_cas_ch01_picked => [:dram_dctl, :ch0_que_wr_cas_ch01_picked]
  port :ch0_que_mux_write_en => [:dram_dctl, :ch0_que_mux_write_en]

  instance :dram_mem, DramMem
  port [:dram_mem, :que_mem_data] => :dram_mem_que_mem_data
  port [:dram_mem, :listen_out] => :dram_mem_listen_out
  port :que_mem_addr => [:dram_mem, :que_mem_addr]
  port :dram_cpu_wr_addr => [:dram_mem, :dram_cpu_wr_addr]
  port :dram_cpu_wr_data => [:dram_mem, :dram_cpu_wr_data]
  port :dram_clk => [:dram_mem, :dram_clk]
  port :cmp_clk => [:dram_mem, :clk]
  port :dram_cpu_wr_en => [:dram_mem, :dram_cpu_wr_en]
  port :que_margin_reg => [:dram_mem, :margin]
  port :sehold => [:dram_mem, :sehold]
  port :mem_bypass => [:dram_mem, :mem_bypass]

  behavior do
    dram_ucb_data <= dram_l2if_dram_ucb_data
    l2if_que_addr <= dram_l2if_l2if_que_addr
    l2if_que_data <= dram_l2if_l2if_que_data
    dram_sctag_chunk_id <= dram_l2if_dram_sctag_chunk_id
    dram_sctag_rd_req_id <= dram_l2if_dram_sctag_rd_req_id
    dram_sctag_data <= dram_l2if_dram_sctag_data
    dram_sctag_ecc <= dram_l2if_dram_sctag_ecc
    l2if_data_mecc0 <= dram_l2if_l2if_data_mecc0
    l2if_data_mecc1 <= dram_l2if_l2if_data_mecc1
    l2if_data_mecc2 <= dram_l2if_l2if_data_mecc2
    l2if_data_mecc3 <= dram_l2if_l2if_data_mecc3
    l2if_data_mecc4 <= dram_l2if_l2if_data_mecc4
    l2if_data_mecc5 <= dram_l2if_l2if_data_mecc5
    l2if_data_mecc6 <= dram_l2if_l2if_data_mecc6
    l2if_data_mecc7 <= dram_l2if_l2if_data_mecc7
    l2if_data_wr_addr <= dram_l2if_l2if_data_wr_addr
    dram_cpu_wr_addr <= dram_l2if_dram_cpu_wr_addr
    dram_cpu_wr_en <= dram_l2if_dram_cpu_wr_en
    dram_cpu_wr_data <= dram_l2if_dram_cpu_wr_data
    l2if_rd_addr <= dram_l2if_l2if_rd_addr
    l2if_wr_addr <= dram_l2if_l2if_wr_addr
    l2if_rd_id <= dram_l2if_l2if_rd_id
    l2if_scrb_data <= dram_l2if_l2if_scrb_data
    l2if_scrb_ecc <= dram_l2if_l2if_scrb_ecc
    l2if_err_loc <= dram_l2if_l2if_err_loc
    l2if_err_cnt <= dram_l2if_l2if_err_cnt
    l2if_err_addr_reg <= dram_l2if_l2if_err_addr_reg
    l2if_err_sts_reg <= dram_l2if_l2if_err_sts_reg
    err_loc <= dram_l2if_err_loc
    err_syn <= dram_l2if_err_syn
    que_margin_reg <= dram_dctl_que_margin_reg
    dp_data_in <= dram_dctl_dp_data_in
    dp_ecc_in <= dram_dctl_dp_ecc_in
    que_scrb_addr <= dram_dctl_que_scrb_addr
    que_wr_entry_free <= dram_dctl_que_wr_entry_free
    config_reg <= dram_dctl_config_reg
    que_mem_addr <= dram_dctl_que_mem_addr
    dram_io_data_out <= dram_dctl_dram_io_data_out
    dram_io_addr <= dram_dctl_dram_io_addr
    dram_io_bank <= dram_dctl_dram_io_bank
    dram_io_cs_l <= dram_dctl_dram_io_cs_l
    dram_io_ptr_clk_inv <= dram_dctl_dram_io_ptr_clk_inv
    que_l2if_data <= dram_dctl_que_l2if_data
    que_l2if_send_info <= dram_dctl_que_l2if_send_info
    que_max_banks_open <= dram_dctl_que_max_banks_open
    que_int_wr_que_inv_info <= dram_dctl_que_int_wr_que_inv_info
    que_ras_int_picked <= dram_dctl_que_ras_int_picked
    que_b0_data_addr <= dram_dctl_que_b0_data_addr
    que_l2req_valids <= dram_dctl_que_l2req_valids
    que_b0_addr_picked <= dram_dctl_que_b0_addr_picked
    que_b0_id_picked <= dram_dctl_que_b0_id_picked
    que_b0_index_picked <= dram_dctl_que_b0_index_picked
    que_int_pos <= dram_dctl_que_int_pos
    dp_data_mecc0 <= dram_dctl_dp_data_mecc0
    dp_data_mecc1 <= dram_dctl_dp_data_mecc1
    dp_data_mecc2 <= dram_dctl_dp_data_mecc2
    dp_data_mecc3 <= dram_dctl_dp_data_mecc3
    dp_data_mecc4 <= dram_dctl_dp_data_mecc4
    dp_data_mecc5 <= dram_dctl_dp_data_mecc5
    dp_data_mecc6 <= dram_dctl_dp_data_mecc6
    dp_data_mecc7 <= dram_dctl_dp_data_mecc7
    que_cas_int_picked <= dram_dctl_que_cas_int_picked
    que_mem_data <= dram_mem_que_mem_data
    listen_out <= dram_mem_listen_out
  end
end
