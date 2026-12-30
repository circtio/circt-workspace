# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_dctl.v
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

# design/sys/iop/dram/rtl/dram_dctl.v:23 (fixed configuration)
class DramDctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_dctl"
  end

  input :fast_boot
  output :physical_dram_queue_empty
  output :que_margin_reg, width: 5
  output :readqbank0vld0
  output :readqbank0vld1
  output :readqbank0vld2
  output :readqbank0vld3
  output :writeqbank0vld0
  output :writeqbank0vld1
  output :writeqbank0vld2
  output :writeqbank0vld3
  output :readqbank0vld4
  output :readqbank0vld5
  output :readqbank0vld6
  output :readqbank0vld7
  output :writeqbank0vld4
  output :writeqbank0vld5
  output :writeqbank0vld6
  output :writeqbank0vld7
  output :que_wr_req
  output :dp_data_in, width: 256
  output :dp_ecc_in, width: 32
  output :que_scrb_addr, width: 33
  output :dram_fail_over_mode
  output :que_wr_entry_free, width: 4
  output :config_reg, width: 9
  output :que_rank1_present
  output :que_addr_bank_low_sel
  output :que_eight_bank_mode
  output :que_mem_addr, width: 5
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
  output :dram_io_pad_clk_inv
  output :dram_io_ptr_clk_inv, width: 5
  output :dram_io_channel_disabled
  output :que_l2if_ack_vld
  output :que_l2if_nack_vld
  output :que_l2if_data, width: 64
  output :que_dram_clk_toggle
  output :dp_data_valid
  output :que_l2if_send_info, width: 10
  output :dram_local_pt_opened_bank
  output :que_max_banks_open_valid
  output :que_max_banks_open, width: 17
  output :que_max_time_valid
  output :que_int_wr_que_inv_info, width: 7
  output :que_ras_int_picked, width: 8
  output :que_b0_data_addr, width: 6
  output :que_l2req_valids, width: 8
  output :que_b0_addr_picked, width: 36
  output :que_b0_id_picked, width: 3
  output :que_b0_index_picked, width: 3
  output :que_b0_cmd_picked
  output :que_channel_picked
  output :que_int_pos, width: 5
  output :que_channel_disabled
  output :dp_data_mecc0, width: 4
  output :dp_data_mecc1, width: 4
  output :dp_data_mecc2, width: 4
  output :dp_data_mecc3, width: 4
  output :dp_data_mecc4, width: 4
  output :dp_data_mecc5, width: 4
  output :dp_data_mecc6, width: 4
  output :dp_data_mecc7, width: 4
  output :que_cas_int_picked, width: 8
  output :que_wr_cas_ch01_picked
  output :que_mux_write_en
  input :clk
  input :rst_l
  input :arst_l
  input :sehold
  input :l2if_que_selfrsh
  input :dram_dbginit_l
  input :l2if_data_mecc0, width: 4
  input :l2if_data_mecc1, width: 4
  input :l2if_data_mecc2, width: 4
  input :l2if_data_mecc3, width: 4
  input :l2if_data_mecc4, width: 4
  input :l2if_data_mecc5, width: 4
  input :l2if_data_mecc6, width: 4
  input :l2if_data_mecc7, width: 4
  input :l2if_rd_id, width: 3
  input :l2if_rd_addr, width: 36
  input :l2if_wr_addr, width: 36
  input :l2if_wr_req
  input :l2if_rd_req
  input :l2if_dbg_trig_en
  input :l2if_data_wr_addr, width: 3
  input :l2if_err_addr_reg, width: 36
  input :l2if_err_sts_reg, width: 23
  input :l2if_err_loc, width: 36
  input :l2if_err_cnt, width: 18
  input :que_mem_data, width: 256
  input :io_dram_data_valid
  input :io_dram_data_in, width: 256
  input :io_dram_ecc_in, width: 32
  input :l2if_que_rd_req_vld
  input :l2if_que_wr_req_vld
  input :l2if_que_addr, width: 32
  input :l2if_que_data, width: 64
  input :l2if_scrb_data_en
  input :l2if_scrb_data, width: 256
  input :l2if_scrb_ecc, width: 34
  input :pt_ch_blk_new_openbank
  input :pt_max_banks_open, width: 17
  input :pt_max_time, width: 16
  input :ch0_que_ras_int_picked, width: 8
  input :ch0_que_b0_data_addr, width: 6
  input :ch0_que_channel_picked
  input :ch1_que_l2req_valids, width: 8
  input :ch1_que_b0_addr_picked, width: 36
  input :ch1_que_b0_id_picked, width: 3
  input :ch1_que_b0_index_picked, width: 3
  input :ch1_que_b0_cmd_picked
  input :other_que_channel_disabled
  input :ch1_que_int_wr_que_inv_info, width: 7
  input :other_que_pos, width: 5
  input :ch1_que_mem_data, width: 256
  input :ch1_dp_data_mecc0, width: 4
  input :ch1_dp_data_mecc1, width: 4
  input :ch1_dp_data_mecc2, width: 4
  input :ch1_dp_data_mecc3, width: 4
  input :ch1_dp_data_mecc4, width: 4
  input :ch1_dp_data_mecc5, width: 4
  input :ch1_dp_data_mecc6, width: 4
  input :ch1_dp_data_mecc7, width: 4
  input :ch0_que_cas_int_picked, width: 8
  input :ch0_que_wr_cas_ch01_picked
  input :ch0_que_mux_write_en

  wire :dram_fail_over_mask, width: 35
  wire :err_inj_reg
  wire :err_mask_reg, width: 16
  wire :que_bypass_scrb_data
  wire :que_st_cmd_addr_parity
  wire :que_wr_channel_mux
  wire :sshot_err_reg
  wire :dram_que_que_margin_reg, width: 5
  wire :dram_que_que_scrb_addr, width: 33
  wire :dram_que_que_wr_entry_free, width: 4
  wire :dram_que_config_reg, width: 9
  wire :dram_que_dram_io_addr, width: 15
  wire :dram_que_dram_io_bank, width: 3
  wire :dram_que_dram_io_cs_l, width: 4
  wire :dram_que_dram_io_ptr_clk_inv, width: 5
  wire :dram_que_dram_fail_over_mask, width: 35
  wire :dram_que_que_mem_addr, width: 5
  wire :dram_que_que_l2if_data, width: 64
  wire :dram_que_que_max_banks_open, width: 17
  wire :dram_que_err_mask_reg, width: 16
  wire :dram_que_que_cas_int_picked, width: 8
  wire :dram_que_que_l2if_send_info, width: 10
  wire :dram_que_que_ras_int_picked, width: 8
  wire :dram_que_que_b0_data_addr, width: 6
  wire :dram_que_que_l2req_valids, width: 8
  wire :dram_que_que_b0_addr_picked, width: 36
  wire :dram_que_que_b0_id_picked, width: 3
  wire :dram_que_que_b0_index_picked, width: 3
  wire :dram_que_que_int_wr_que_inv_info, width: 7
  wire :dram_que_que_int_pos, width: 5
  wire :dram_dp_dp_data_mecc0, width: 4
  wire :dram_dp_dp_data_mecc1, width: 4
  wire :dram_dp_dp_data_mecc2, width: 4
  wire :dram_dp_dp_data_mecc3, width: 4
  wire :dram_dp_dp_data_mecc4, width: 4
  wire :dram_dp_dp_data_mecc5, width: 4
  wire :dram_dp_dp_data_mecc6, width: 4
  wire :dram_dp_dp_data_mecc7, width: 4
  wire :dram_dp_dram_io_data_out, width: 288
  wire :dram_dp_dp_data_in, width: 256
  wire :dram_dp_dp_ecc_in, width: 32

  instance :dram_que, DramQue
  port :fast_boot => [:dram_que, :fast_boot]
  port [:dram_que, :physical_dram_queue_empty] => :physical_dram_queue_empty
  port [:dram_que, :que_margin_reg] => :dram_que_que_margin_reg
  port [:dram_que, :readqbank0vld0] => :readqbank0vld0
  port [:dram_que, :readqbank0vld1] => :readqbank0vld1
  port [:dram_que, :readqbank0vld2] => :readqbank0vld2
  port [:dram_que, :readqbank0vld3] => :readqbank0vld3
  port [:dram_que, :writeqbank0vld0] => :writeqbank0vld0
  port [:dram_que, :writeqbank0vld1] => :writeqbank0vld1
  port [:dram_que, :writeqbank0vld2] => :writeqbank0vld2
  port [:dram_que, :writeqbank0vld3] => :writeqbank0vld3
  port [:dram_que, :readqbank0vld4] => :readqbank0vld4
  port [:dram_que, :readqbank0vld5] => :readqbank0vld5
  port [:dram_que, :readqbank0vld6] => :readqbank0vld6
  port [:dram_que, :readqbank0vld7] => :readqbank0vld7
  port [:dram_que, :writeqbank0vld4] => :writeqbank0vld4
  port [:dram_que, :writeqbank0vld5] => :writeqbank0vld5
  port [:dram_que, :writeqbank0vld6] => :writeqbank0vld6
  port [:dram_que, :writeqbank0vld7] => :writeqbank0vld7
  port [:dram_que, :que_scrb_addr] => :dram_que_que_scrb_addr
  port [:dram_que, :dram_fail_over_mode] => :dram_fail_over_mode
  port [:dram_que, :que_wr_entry_free] => :dram_que_que_wr_entry_free
  port [:dram_que, :config_reg] => :dram_que_config_reg
  port [:dram_que, :que_rank1_present] => :que_rank1_present
  port [:dram_que, :que_addr_bank_low_sel] => :que_addr_bank_low_sel
  port [:dram_que, :dram_io_pad_enable] => :dram_io_pad_enable
  port [:dram_que, :dram_io_addr] => :dram_que_dram_io_addr
  port [:dram_que, :dram_io_bank] => :dram_que_dram_io_bank
  port [:dram_que, :dram_io_cs_l] => :dram_que_dram_io_cs_l
  port [:dram_que, :dram_io_ras_l] => :dram_io_ras_l
  port [:dram_que, :dram_io_cas_l] => :dram_io_cas_l
  port [:dram_que, :dram_io_cke] => :dram_io_cke
  port [:dram_que, :dram_io_write_en_l] => :dram_io_write_en_l
  port [:dram_que, :dram_io_drive_enable] => :dram_io_drive_enable
  port [:dram_que, :dram_io_drive_data] => :dram_io_drive_data
  port [:dram_que, :dram_io_clk_enable] => :dram_io_clk_enable
  port [:dram_que, :dram_io_pad_clk_inv] => :dram_io_pad_clk_inv
  port [:dram_que, :dram_io_ptr_clk_inv] => :dram_que_dram_io_ptr_clk_inv
  port [:dram_que, :dram_io_channel_disabled] => :dram_io_channel_disabled
  port [:dram_que, :dram_fail_over_mask] => :dram_que_dram_fail_over_mask
  port [:dram_que, :que_mem_addr] => :dram_que_que_mem_addr
  port [:dram_que, :que_bypass_scrb_data] => :que_bypass_scrb_data
  port [:dram_que, :que_l2if_ack_vld] => :que_l2if_ack_vld
  port [:dram_que, :que_l2if_nack_vld] => :que_l2if_nack_vld
  port [:dram_que, :que_l2if_data] => :dram_que_que_l2if_data
  port [:dram_que, :que_dram_clk_toggle] => :que_dram_clk_toggle
  port [:dram_que, :dram_local_pt_opened_bank] => :dram_local_pt_opened_bank
  port [:dram_que, :que_max_banks_open_valid] => :que_max_banks_open_valid
  port [:dram_que, :que_max_banks_open] => :dram_que_que_max_banks_open
  port [:dram_que, :que_max_time_valid] => :que_max_time_valid
  port [:dram_que, :err_inj_reg] => :err_inj_reg
  port [:dram_que, :err_mask_reg] => :dram_que_err_mask_reg
  port [:dram_que, :que_st_cmd_addr_parity] => :que_st_cmd_addr_parity
  port [:dram_que, :que_cas_int_picked] => :dram_que_que_cas_int_picked
  port [:dram_que, :que_wr_cas_ch01_picked] => :que_wr_cas_ch01_picked
  port [:dram_que, :que_mux_write_en] => :que_mux_write_en
  port [:dram_que, :que_l2if_send_info] => :dram_que_que_l2if_send_info
  port [:dram_que, :que_ras_int_picked] => :dram_que_que_ras_int_picked
  port [:dram_que, :que_b0_data_addr] => :dram_que_que_b0_data_addr
  port [:dram_que, :que_l2req_valids] => :dram_que_que_l2req_valids
  port [:dram_que, :que_b0_addr_picked] => :dram_que_que_b0_addr_picked
  port [:dram_que, :que_b0_id_picked] => :dram_que_que_b0_id_picked
  port [:dram_que, :que_b0_index_picked] => :dram_que_que_b0_index_picked
  port [:dram_que, :que_b0_cmd_picked] => :que_b0_cmd_picked
  port [:dram_que, :que_channel_picked] => :que_channel_picked
  port [:dram_que, :que_int_wr_que_inv_info] => :dram_que_que_int_wr_que_inv_info
  port [:dram_que, :que_int_pos] => :dram_que_que_int_pos
  port [:dram_que, :que_channel_disabled] => :que_channel_disabled
  port [:dram_que, :que_wr_channel_mux] => :que_wr_channel_mux
  port [:dram_que, :que_eight_bank_mode] => :que_eight_bank_mode
  port :clk => [:dram_que, :clk]
  port :rst_l => [:dram_que, :rst_l]
  port :l2if_que_selfrsh => [:dram_que, :l2if_que_selfrsh]
  port :dram_dbginit_l => [:dram_que, :dram_dbginit_l]
  port :l2if_rd_id => [:dram_que, :l2if_rd_id]
  port :l2if_rd_addr => [:dram_que, :l2if_rd_addr]
  port :l2if_wr_addr => [:dram_que, :l2if_wr_addr]
  port :l2if_wr_req => [:dram_que, :l2if_wr_req]
  port :l2if_rd_req => [:dram_que, :l2if_rd_req]
  port :l2if_que_rd_req_vld => [:dram_que, :l2if_que_rd_req_vld]
  port :l2if_que_wr_req_vld => [:dram_que, :l2if_que_wr_req_vld]
  port :l2if_que_addr => [:dram_que, :l2if_que_addr]
  port :l2if_que_data => [:dram_que, :l2if_que_data]
  port :pt_ch_blk_new_openbank => [:dram_que, :pt_ch_blk_new_openbank]
  port :pt_max_banks_open => [:dram_que, :pt_max_banks_open]
  port :pt_max_time => [:dram_que, :pt_max_time]
  port :l2if_data_wr_addr => [:dram_que, :l2if_data_wr_addr]
  port :l2if_err_addr_reg => [:dram_que, :l2if_err_addr_reg]
  port :l2if_err_sts_reg => [:dram_que, :l2if_err_sts_reg]
  port :l2if_err_loc => [:dram_que, :l2if_err_loc]
  port :l2if_err_cnt => [:dram_que, :l2if_err_cnt]
  port :l2if_dbg_trig_en => [:dram_que, :l2if_dbg_trig_en]
  port :sehold => [:dram_que, :sehold]
  port :ch0_que_cas_int_picked => [:dram_que, :ch0_que_cas_int_picked]
  port :ch0_que_wr_cas_ch01_picked => [:dram_que, :ch0_que_wr_cas_ch01_picked]
  port :ch0_que_mux_write_en => [:dram_que, :ch0_que_mux_write_en]
  port :ch0_que_ras_int_picked => [:dram_que, :ch0_que_ras_int_picked]
  port :arst_l => [:dram_que, :arst_l]
  port :ch0_que_b0_data_addr => [:dram_que, :ch0_que_b0_data_addr]
  port :ch0_que_channel_picked => [:dram_que, :ch0_que_channel_picked]
  port :ch1_que_l2req_valids => [:dram_que, :ch1_que_l2req_valids]
  port :ch1_que_b0_addr_picked => [:dram_que, :ch1_que_b0_addr_picked]
  port :ch1_que_b0_id_picked => [:dram_que, :ch1_que_b0_id_picked]
  port :ch1_que_b0_index_picked => [:dram_que, :ch1_que_b0_index_picked]
  port :ch1_que_b0_cmd_picked => [:dram_que, :ch1_que_b0_cmd_picked]
  port :other_que_channel_disabled => [:dram_que, :other_que_channel_disabled]
  port :other_que_pos => [:dram_que, :other_que_pos]
  port :ch1_que_int_wr_que_inv_info => [:dram_que, :ch1_que_int_wr_que_inv_info]
  port [:dram_que, :que_wr_req] => :que_wr_req
  port [:dram_que, :sshot_err_reg] => :sshot_err_reg

  instance :dram_dp, DramDp
  port [:dram_dp, :dp_data_mecc0] => :dram_dp_dp_data_mecc0
  port [:dram_dp, :dp_data_mecc1] => :dram_dp_dp_data_mecc1
  port [:dram_dp, :dp_data_mecc2] => :dram_dp_dp_data_mecc2
  port [:dram_dp, :dp_data_mecc3] => :dram_dp_dp_data_mecc3
  port [:dram_dp, :dp_data_mecc4] => :dram_dp_dp_data_mecc4
  port [:dram_dp, :dp_data_mecc5] => :dram_dp_dp_data_mecc5
  port [:dram_dp, :dp_data_mecc6] => :dram_dp_dp_data_mecc6
  port [:dram_dp, :dp_data_mecc7] => :dram_dp_dp_data_mecc7
  port [:dram_dp, :dram_io_data_out] => :dram_dp_dram_io_data_out
  port [:dram_dp, :dp_data_in] => :dram_dp_dp_data_in
  port [:dram_dp, :dp_ecc_in] => :dram_dp_dp_ecc_in
  port [:dram_dp, :dp_data_valid] => :dp_data_valid
  port :clk => [:dram_dp, :clk]
  port :rst_l => [:dram_dp, :rst_l]
  port :l2if_data_mecc0 => [:dram_dp, :l2if_data_mecc0]
  port :l2if_data_mecc1 => [:dram_dp, :l2if_data_mecc1]
  port :l2if_data_mecc2 => [:dram_dp, :l2if_data_mecc2]
  port :l2if_data_mecc3 => [:dram_dp, :l2if_data_mecc3]
  port :l2if_data_mecc4 => [:dram_dp, :l2if_data_mecc4]
  port :l2if_data_mecc5 => [:dram_dp, :l2if_data_mecc5]
  port :l2if_data_mecc6 => [:dram_dp, :l2if_data_mecc6]
  port :l2if_data_mecc7 => [:dram_dp, :l2if_data_mecc7]
  port :io_dram_data_in => [:dram_dp, :io_dram_data_in]
  port :io_dram_ecc_in => [:dram_dp, :io_dram_ecc_in]
  port :io_dram_data_valid => [:dram_dp, :io_dram_data_valid]
  port :que_bypass_scrb_data => [:dram_dp, :que_bypass_scrb_data]
  port :que_mem_addr => [:dram_dp, :que_mem_addr]
  port :que_mem_data => [:dram_dp, :que_mem_data]
  port :dram_fail_over_mask => [:dram_dp, :dram_fail_over_mask]
  port :l2if_scrb_data_en => [:dram_dp, :l2if_scrb_data_en]
  port :l2if_scrb_data => [:dram_dp, :l2if_scrb_data]
  port :l2if_scrb_ecc => [:dram_dp, :l2if_scrb_ecc]
  port :err_inj_reg => [:dram_dp, :err_inj_reg]
  port :err_mask_reg => [:dram_dp, :err_mask_reg]
  port :que_wr_channel_mux => [:dram_dp, :que_wr_channel_mux]
  port :ch1_que_mem_data => [:dram_dp, :ch1_que_mem_data]
  port :ch1_dp_data_mecc0 => [:dram_dp, :ch1_dp_data_mecc0]
  port :ch1_dp_data_mecc1 => [:dram_dp, :ch1_dp_data_mecc1]
  port :ch1_dp_data_mecc2 => [:dram_dp, :ch1_dp_data_mecc2]
  port :ch1_dp_data_mecc3 => [:dram_dp, :ch1_dp_data_mecc3]
  port :ch1_dp_data_mecc4 => [:dram_dp, :ch1_dp_data_mecc4]
  port :ch1_dp_data_mecc5 => [:dram_dp, :ch1_dp_data_mecc5]
  port :ch1_dp_data_mecc6 => [:dram_dp, :ch1_dp_data_mecc6]
  port :ch1_dp_data_mecc7 => [:dram_dp, :ch1_dp_data_mecc7]
  port :que_st_cmd_addr_parity => [:dram_dp, :que_st_cmd_addr_parity]
  port :que_channel_disabled => [:dram_dp, :que_channel_disabled]
  port :sshot_err_reg => [:dram_dp, :sshot_err_reg]

  behavior do
    que_margin_reg <= dram_que_que_margin_reg
    que_scrb_addr <= dram_que_que_scrb_addr
    que_wr_entry_free <= dram_que_que_wr_entry_free
    config_reg <= dram_que_config_reg
    dram_io_addr <= dram_que_dram_io_addr
    dram_io_bank <= dram_que_dram_io_bank
    dram_io_cs_l <= dram_que_dram_io_cs_l
    dram_io_ptr_clk_inv <= dram_que_dram_io_ptr_clk_inv
    dram_fail_over_mask <= dram_que_dram_fail_over_mask
    que_mem_addr <= dram_que_que_mem_addr
    que_l2if_data <= dram_que_que_l2if_data
    que_max_banks_open <= dram_que_que_max_banks_open
    err_mask_reg <= dram_que_err_mask_reg
    que_cas_int_picked <= dram_que_que_cas_int_picked
    que_l2if_send_info <= dram_que_que_l2if_send_info
    que_ras_int_picked <= dram_que_que_ras_int_picked
    que_b0_data_addr <= dram_que_que_b0_data_addr
    que_l2req_valids <= dram_que_que_l2req_valids
    que_b0_addr_picked <= dram_que_que_b0_addr_picked
    que_b0_id_picked <= dram_que_que_b0_id_picked
    que_b0_index_picked <= dram_que_que_b0_index_picked
    que_int_wr_que_inv_info <= dram_que_que_int_wr_que_inv_info
    que_int_pos <= dram_que_que_int_pos
    dp_data_mecc0 <= dram_dp_dp_data_mecc0
    dp_data_mecc1 <= dram_dp_dp_data_mecc1
    dp_data_mecc2 <= dram_dp_dp_data_mecc2
    dp_data_mecc3 <= dram_dp_dp_data_mecc3
    dp_data_mecc4 <= dram_dp_dp_data_mecc4
    dp_data_mecc5 <= dram_dp_dp_data_mecc5
    dp_data_mecc6 <= dram_dp_dp_data_mecc6
    dp_data_mecc7 <= dram_dp_dp_data_mecc7
    dram_io_data_out <= dram_dp_dram_io_data_out
    dp_data_in <= dram_dp_dp_data_in
    dp_ecc_in <= dram_dp_dp_ecc_in
  end
end
