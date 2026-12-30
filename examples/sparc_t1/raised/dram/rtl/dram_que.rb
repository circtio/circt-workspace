# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_que.v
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

# design/sys/iop/dram/rtl/dram_que.v:23 (fixed configuration)
class DramQue < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "dram_que"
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
  output :que_scrb_addr, width: 33
  output :dram_fail_over_mode
  output :que_wr_entry_free, width: 4
  output :config_reg, width: 9
  output :que_rank1_present
  output :que_addr_bank_low_sel
  output :dram_io_pad_enable
  output :dram_io_addr, width: 15
  output :dram_io_bank, width: 3
  output :dram_io_cs_l, width: 4
  output :dram_io_ras_l
  output :dram_io_cas_l
  output :dram_io_cke
  output :dram_io_write_en_l
  output :dram_io_drive_enable
  output :dram_io_drive_data
  output :dram_io_clk_enable
  output :dram_io_pad_clk_inv
  output :dram_io_ptr_clk_inv, width: 5
  output :dram_io_channel_disabled
  output :dram_fail_over_mask, width: 35
  output :que_mem_addr, width: 5
  output :que_bypass_scrb_data
  output :que_l2if_ack_vld
  output :que_l2if_nack_vld
  output :que_l2if_data, width: 64
  output :que_dram_clk_toggle
  output :dram_local_pt_opened_bank
  output :que_max_banks_open_valid
  output :que_max_banks_open, width: 17
  output :que_max_time_valid
  output :err_inj_reg
  output :err_mask_reg, width: 16
  output :que_st_cmd_addr_parity
  output :que_cas_int_picked, width: 8
  output :que_wr_cas_ch01_picked
  output :que_mux_write_en
  output :que_l2if_send_info, width: 10
  output :que_ras_int_picked, width: 8
  output :que_b0_data_addr, width: 6
  output :que_l2req_valids, width: 8
  output :que_b0_addr_picked, width: 36
  output :que_b0_id_picked, width: 3
  output :que_b0_index_picked, width: 3
  output :que_b0_cmd_picked
  output :que_channel_picked
  output :que_int_wr_que_inv_info, width: 7
  output :que_int_pos, width: 5
  output :que_channel_disabled
  output :que_wr_channel_mux
  output :que_eight_bank_mode
  input :clk
  input :rst_l
  input :l2if_que_selfrsh
  input :dram_dbginit_l
  input :l2if_rd_id, width: 3
  input :l2if_rd_addr, width: 36
  input :l2if_wr_addr, width: 36
  input :l2if_wr_req
  input :l2if_rd_req
  input :l2if_que_rd_req_vld
  input :l2if_que_wr_req_vld
  input :l2if_que_addr, width: 32
  input :l2if_que_data, width: 64
  input :pt_ch_blk_new_openbank
  input :pt_max_banks_open, width: 17
  input :pt_max_time, width: 16
  input :l2if_data_wr_addr, width: 3
  input :l2if_err_addr_reg, width: 36
  input :l2if_err_sts_reg, width: 23
  input :l2if_err_loc, width: 36
  input :l2if_err_cnt, width: 18
  input :l2if_dbg_trig_en
  input :sehold
  input :ch0_que_cas_int_picked, width: 8
  input :ch0_que_wr_cas_ch01_picked
  input :ch0_que_mux_write_en
  input :ch0_que_ras_int_picked, width: 8
  input :arst_l
  input :ch0_que_b0_data_addr, width: 6
  input :ch0_que_channel_picked
  input :ch1_que_l2req_valids, width: 8
  input :ch1_que_b0_addr_picked, width: 36
  input :ch1_que_b0_id_picked, width: 3
  input :ch1_que_b0_index_picked, width: 3
  input :ch1_que_b0_cmd_picked
  input :other_que_channel_disabled
  input :other_que_pos, width: 5
  input :ch1_que_int_wr_que_inv_info, width: 7
  output :que_wr_req
  output :sshot_err_reg

  wire :boot_init
  wire :start_ddr
  wire :normal_que_data_del_cnt, width: 3
  wire :normal_rtw_dly_reg, width: 4
  wire :normal_que_rank1_present
  wire :normal_chip_config_reg
  wire :normal_que_tot_ranks, width: 3
  wire :normal_dram_io_clk_enable
  wire :normal_que_cke_reg
  wire :normal_que_init
  wire :normal_que_bank_idle_cnt, width: 5
  wire :que_cl2_stg_info, width: 12
  wire :que_cl3_stg_info, width: 12
  wire :que_cl4_stg_info, width: 12
  wire :que_cl5_stg_info, width: 12
  wire :b0_cas_cnt, width: 8
  wire :b1_cas_cnt, width: 8
  wire :b2_cas_cnt, width: 8
  wire :b3_cas_cnt, width: 8
  wire :b4_cas_cnt, width: 8
  wire :b5_cas_cnt, width: 8
  wire :b6_cas_cnt, width: 8
  wire :b7_cas_cnt, width: 8
  wire :b0_cas_cnt_in, width: 8
  wire :b1_cas_cnt_in, width: 8
  wire :b2_cas_cnt_in, width: 8
  wire :b3_cas_cnt_in, width: 8
  wire :b4_cas_cnt_in, width: 8
  wire :b5_cas_cnt_in, width: 8
  wire :b6_cas_cnt_in, width: 8
  wire :b7_cas_cnt_in, width: 8
  wire :que_perf_cntl_reg, width: 8
  wire :que_perf_cnt0_reg, width: 32
  wire :que_perf_cnt1_reg, width: 32
  wire :que_rd_xaction_picked
  wire :que_wr_xaction_picked
  wire :que_rd_or_wr_xaction_picked_d1
  wire :que_bank_busy_stall
  wire :que_writeback_buf_hit
  wire :que_rd_que_latency, width: 4
  wire :que_wr_que_latency, width: 4
  wire :que_rd_que_latency_d1, width: 4
  wire :que_wr_que_latency_d1, width: 4
  wire :que_rd_or_wr_que_latency_d1, width: 5
  wire :two_channel_mode
  wire :que_prev_scrb_wr_pending
  wire :que_tot_data_del_cnt, width: 4
  wire :que_l2_send_id, width: 9
  wire :que_init_dram_done
  wire :que_split_scrb_addr, width: 36
  wire :que_refresh_rank, width: 2
  wire :que_refresh_rank_cnt, width: 3
  wire :que_scrb_stack_addr
  wire :que_l2if_send_info_in, width: 10
  wire :que_phy_bank_picked, width: 2
  wire :que_b0_rd_picked
  wire :que_scrb_addr_p1, width: 33
  wire :que_b0_wr_data_addr_picked, width: 3
  wire :que_scrb_rank_addr
  wire :que_mux_rank_adr
  wire :que_phy_bank_wait
  wire :que_rank_picked
  wire :dram_io_pad_enable_in
  wire :que_data_del_cnt_in, width: 3
  wire :que_data_del_cnt, width: 3
  wire :dram_io_sw_mux_cnt_en
  wire :dram_io_sw_mux_cnt_in, width: 2
  wire :dram_io_sw_mux_cnt, width: 2
  wire :que_init_en
  wire :que_init_in
  wire :que_init
  wire :que_ack_vld_in
  wire :que_nack_vld_in
  wire :que_b0_wr_index_pend
  wire :que_ref_cnt_166_200, width: 13
  wire :que_ref_cnt_166_200_in, width: 13
  wire :que_scrb_write_req
  wire :que_scrb_write_valid
  wire :que_scrb_read_valid
  wire :que_scrb_cnt_in, width: 12
  wire :que_scrb_cnt, width: 12
  wire :que_scrb_cnt_reset
  wire :que_scrb_time
  wire :que_scrb_read_en
  wire :que_scrb_cas_addr_in, width: 9
  wire :que_scrb_cas_addr, width: 9
  wire :que_scrb_ras_addr_in, width: 15
  wire :que_scrb_ras_addr, width: 15
  wire :que_scrb_bank_in, width: 3
  wire :que_scrb_bank, width: 3
  wire :que_scrb_picked
  wire :que_scrb_rd_picked
  wire :rp_cnt_is_zero
  wire :que_pos, width: 5
  wire :que_po_ras_l
  wire :que_po_cas_l
  wire :que_po_write_en_l
  wire :que_po_cs_l, width: 4
  wire :que_po_bank, width: 3
  wire :que_po_addr, width: 15
  wire :que_po_ras_l_p1
  wire :que_po_cas_l_p1
  wire :que_po_cs_l_p1, width: 4
  wire :que_po_write_en_l_p1
  wire :que_po_bank_p1, width: 3
  wire :que_po_addr_p1, width: 15
  wire :dram_io_cke_p1
  wire :que_mux_special_data
  wire :que_refresh_req_picked
  wire :que_dram_clk_toggle_in
  wire :que_cas_picked_d1, width: 8
  wire :que_cas_picked_io_d1, width: 8
  wire :que_cas_picked
  wire :que_b0_rdq_full
  wire :que_b0_wrq_full
  wire :que_write_en_int
  wire :que_drive_dqs_1f
  wire :sch_mode_reg_en
  wire :chip_config_reg_in, width: 21
  wire :rqb0entry0wren
  wire :rqb0entry1wren
  wire :rqb0entry2wren
  wire :rqb0entry3wren
  wire :rqb0entry4wren
  wire :rqb0entry5wren
  wire :rqb0entry6wren
  wire :rqb0entry7wren
  wire :wqb0entry0wren
  wire :wqb0entry1wren
  wire :wqb0entry2wren
  wire :wqb0entry3wren
  wire :wqb0entry4wren
  wire :wqb0entry5wren
  wire :wqb0entry6wren
  wire :wqb0entry7wren
  wire :readqbank0vld0reset
  wire :readqbank0vld1reset
  wire :readqbank0vld2reset
  wire :readqbank0vld3reset
  wire :readqbank0vld4reset
  wire :readqbank0vld5reset
  wire :readqbank0vld6reset
  wire :readqbank0vld7reset
  wire :writeqbank0vld0reset
  wire :writeqbank0vld1reset
  wire :writeqbank0vld2reset
  wire :writeqbank0vld3reset
  wire :writeqbank0vld4reset
  wire :writeqbank0vld5reset
  wire :writeqbank0vld6reset
  wire :writeqbank0vld7reset
  wire :que_b0_rd_index, width: 8
  wire :que_b0_wr_index, width: 8
  wire :que_b0_index_en
  wire :chip_config_reg, width: 21
  wire :que_b0_banksel_addr0_dec, width: 8
  wire :que_b0_banksel_addr1_dec, width: 8
  wire :que_b0_banksel_addr2_dec, width: 8
  wire :que_b0_banksel_addr4_dec, width: 8
  wire :que_b0_banksel_addr3_dec, width: 8
  wire :que_b0_banksel_addr5_dec, width: 8
  wire :que_b0_banksel_addr6_dec, width: 8
  wire :que_b0_banksel_addr7_dec, width: 8
  wire :que_b0_wr_banksel_addr0_dec, width: 8
  wire :que_b0_wr_banksel_addr1_dec, width: 8
  wire :que_b0_wr_banksel_addr2_dec, width: 8
  wire :que_b0_wr_banksel_addr4_dec, width: 8
  wire :que_b0_wr_banksel_addr3_dec, width: 8
  wire :que_b0_wr_banksel_addr5_dec, width: 8
  wire :que_b0_wr_banksel_addr6_dec, width: 8
  wire :que_b0_wr_banksel_addr7_dec, width: 8
  wire :que_b0_indx0_val, width: 8
  wire :que_b0_indx1_val, width: 8
  wire :que_b0_indx2_val, width: 8
  wire :que_b0_indx3_val, width: 8
  wire :que_b0_indx4_val, width: 8
  wire :que_b0_indx5_val, width: 8
  wire :que_b0_indx6_val, width: 8
  wire :que_b0_indx7_val, width: 8
  wire :que_b0_wr_indx0_val, width: 8
  wire :que_b0_wr_indx1_val, width: 8
  wire :que_b0_wr_indx2_val, width: 8
  wire :que_b0_wr_indx3_val, width: 8
  wire :que_b0_wr_indx4_val, width: 8
  wire :que_b0_wr_indx5_val, width: 8
  wire :que_b0_wr_indx6_val, width: 8
  wire :que_b0_wr_indx7_val, width: 8
  wire :que_b0_indx0_val_d1, width: 8
  wire :que_b0_indx1_val_d1, width: 8
  wire :que_b0_indx2_val_d1, width: 8
  wire :que_b0_indx3_val_d1, width: 8
  wire :que_b0_indx4_val_d1, width: 8
  wire :que_b0_indx5_val_d1, width: 8
  wire :que_b0_indx6_val_d1, width: 8
  wire :que_b0_indx7_val_d1, width: 8
  wire :que_b0_wr_indx0_val_d1, width: 8
  wire :que_b0_wr_indx1_val_d1, width: 8
  wire :que_b0_wr_indx2_val_d1, width: 8
  wire :que_b0_wr_indx3_val_d1, width: 8
  wire :que_b0_wr_indx4_val_d1, width: 8
  wire :que_b0_wr_indx5_val_d1, width: 8
  wire :que_b0_wr_indx6_val_d1, width: 8
  wire :que_b0_wr_indx7_val_d1, width: 8
  wire :que_b0_bank_val, width: 8
  wire :que_scrb_bank_valid, width: 8
  wire :que_bank_l2req_valids, width: 8
  wire :que_bank_valids, width: 8
  wire :rrd_cnt_next, width: 4
  wire :rrd_cnt, width: 4
  wire :rrd_cnt_is_zero
  wire :b0_rcd_cnt_next, width: 4
  wire :b0_rcd_cnt, width: 4
  wire :b0_rcd_cnt_is_zero
  wire :b0_rc_cnt_next, width: 5
  wire :b0_rc_cnt, width: 5
  wire :b0_rc_cnt_is_zero
  wire :b0_ras_pend_req
  wire :b0_ras_picked
  wire :b0_cas_pend_req
  wire :b0_cas_picked
  wire :b7_rcd_cnt_next, width: 4
  wire :b7_rcd_cnt, width: 4
  wire :b7_rcd_cnt_is_zero
  wire :b7_rc_cnt_next, width: 5
  wire :b7_rc_cnt, width: 5
  wire :b7_rc_cnt_is_zero
  wire :b7_ras_pend_req
  wire :b7_ras_picked
  wire :b7_cas_pend_req
  wire :b7_cas_picked
  wire :b1_ras_pend_req
  wire :b2_ras_pend_req
  wire :b3_ras_pend_req
  wire :b4_ras_pend_req
  wire :b5_ras_pend_req
  wire :b6_ras_pend_req
  wire :b1_ras_picked
  wire :b2_ras_picked
  wire :b3_ras_picked
  wire :b4_ras_picked
  wire :b5_ras_picked
  wire :b6_ras_picked
  wire :que_cas_valid, width: 8
  wire :b7_cas_info, width: 32
  wire :b6_cas_info, width: 32
  wire :b5_cas_info, width: 32
  wire :b4_cas_info, width: 32
  wire :b3_cas_info, width: 32
  wire :b2_cas_info, width: 32
  wire :b1_cas_info, width: 32
  wire :b0_cas_info, width: 32
  wire :b1_cas_pend_req
  wire :b2_cas_pend_req
  wire :b3_cas_pend_req
  wire :b4_cas_pend_req
  wire :b5_cas_pend_req
  wire :b6_cas_pend_req
  wire :b1_cas_picked
  wire :b2_cas_picked
  wire :b3_cas_picked
  wire :b4_cas_picked
  wire :b5_cas_picked
  wire :b6_cas_picked
  wire :que_ras_picked, width: 8
  wire :que_ras_picked_d1, width: 8
  wire :que_ras_picked_io_d1, width: 8
  wire :que_b0_index0_picked
  wire :que_b0_index1_picked
  wire :que_b0_index2_picked
  wire :que_b0_index3_picked
  wire :que_b0_index4_picked
  wire :que_b0_index5_picked
  wire :que_b0_index6_picked
  wire :que_b0_index7_picked
  wire :que_b0_wr_index0_picked
  wire :que_b0_wr_index1_picked
  wire :que_b0_wr_index2_picked
  wire :que_b0_wr_index3_picked
  wire :que_b0_wr_index4_picked
  wire :que_b0_wr_index5_picked
  wire :que_b0_wr_index6_picked
  wire :que_b0_wr_index7_picked
  wire :que_id_picked, width: 3
  wire :que_cmd_picked
  wire :que_ras_adr, width: 15
  wire :que_cas_adr, width: 14
  wire :que_bank_adr, width: 3
  wire :que_mux_cas_adr, width: 15
  wire :que_mux_bank_adr, width: 3
  wire :mode_reg_in, width: 7
  wire :mode_reg, width: 7
  wire :ext_mode_reg1_in, width: 15
  wire :ext_mode_reg1, width: 15
  wire :ext_mode_reg2_in, width: 15
  wire :ext_mode_reg2, width: 15
  wire :ext_mode_reg3_in, width: 15
  wire :ext_mode_reg3, width: 15
  wire :que_b0_index_ent0, width: 9
  wire :que_b0_index_ent1, width: 9
  wire :que_b0_index_ent2, width: 9
  wire :que_b0_index_ent3, width: 9
  wire :que_b0_index_ent4, width: 9
  wire :que_b0_index_ent5, width: 9
  wire :que_b0_index_ent6, width: 9
  wire :que_b0_index_ent7, width: 9
  wire :readqbank0addr0, width: 36
  wire :readqbank0addr1, width: 36
  wire :readqbank0addr2, width: 36
  wire :readqbank0addr3, width: 36
  wire :readqbank0addr4, width: 36
  wire :readqbank0addr5, width: 36
  wire :readqbank0addr6, width: 36
  wire :readqbank0addr7, width: 36
  wire :writeqbank0addr0, width: 36
  wire :writeqbank0addr1, width: 36
  wire :writeqbank0addr2, width: 36
  wire :writeqbank0addr3, width: 36
  wire :writeqbank0addr4, width: 36
  wire :writeqbank0addr5, width: 36
  wire :writeqbank0addr6, width: 36
  wire :writeqbank0addr7, width: 36
  wire :writeqaddr0, width: 3
  wire :writeqaddr1, width: 3
  wire :writeqaddr2, width: 3
  wire :writeqaddr3, width: 3
  wire :writeqaddr4, width: 3
  wire :writeqaddr5, width: 3
  wire :writeqaddr6, width: 3
  wire :writeqaddr7, width: 3
  wire :readqbank0id0, width: 3
  wire :readqbank0id1, width: 3
  wire :readqbank0id2, width: 3
  wire :readqbank0id3, width: 3
  wire :readqbank0id4, width: 3
  wire :readqbank0id5, width: 3
  wire :readqbank0id6, width: 3
  wire :readqbank0id7, width: 3
  wire :que_bank0_cas_valid
  wire :que_bank1_cas_valid
  wire :que_bank2_cas_valid
  wire :que_bank3_cas_valid
  wire :que_bank4_cas_valid
  wire :que_bank5_cas_valid
  wire :que_bank6_cas_valid
  wire :que_bank7_cas_valid
  wire :que_bank0_cas_en
  wire :que_bank1_cas_en
  wire :que_bank2_cas_en
  wire :que_bank3_cas_en
  wire :que_bank4_cas_en
  wire :que_bank5_cas_en
  wire :que_bank6_cas_en
  wire :que_bank7_cas_en
  wire :b1_rcd_cnt_next, width: 4
  wire :b1_rcd_cnt, width: 4
  wire :b1_rc_cnt_next, width: 5
  wire :b1_rc_cnt, width: 5
  wire :b1_rc_cnt_is_zero
  wire :b1_rcd_cnt_is_zero
  wire :b2_rcd_cnt_next, width: 4
  wire :b2_rcd_cnt, width: 4
  wire :b2_rc_cnt_next, width: 5
  wire :b2_rc_cnt, width: 5
  wire :b2_rc_cnt_is_zero
  wire :b2_rcd_cnt_is_zero
  wire :b3_rcd_cnt_next, width: 4
  wire :b3_rcd_cnt, width: 4
  wire :b3_rc_cnt_next, width: 5
  wire :b3_rc_cnt, width: 5
  wire :b3_rc_cnt_is_zero
  wire :b3_rcd_cnt_is_zero
  wire :b4_rcd_cnt_next, width: 4
  wire :b4_rcd_cnt, width: 4
  wire :b4_rc_cnt_next, width: 5
  wire :b4_rc_cnt, width: 5
  wire :b4_rc_cnt_is_zero
  wire :b4_rcd_cnt_is_zero
  wire :b5_rcd_cnt_next, width: 4
  wire :b5_rcd_cnt, width: 4
  wire :b5_rc_cnt_next, width: 5
  wire :b5_rc_cnt, width: 5
  wire :b5_rc_cnt_is_zero
  wire :b5_rcd_cnt_is_zero
  wire :b6_rcd_cnt_next, width: 4
  wire :b6_rcd_cnt, width: 4
  wire :b6_rc_cnt_next, width: 5
  wire :b6_rc_cnt, width: 5
  wire :b6_rc_cnt_is_zero
  wire :b6_rcd_cnt_is_zero
  wire :rrd_reg, width: 4
  wire :rcd_reg, width: 4
  wire :rc_reg, width: 5
  wire :rrd_reg_in, width: 4
  wire :rcd_reg_in, width: 4
  wire :rc_reg_in, width: 5
  wire :que_b0_data_rtn_cnt, width: 4
  wire :que_b1_data_rtn_cnt, width: 4
  wire :que_b2_data_rtn_cnt, width: 4
  wire :que_b3_data_rtn_cnt, width: 4
  wire :que_b4_data_rtn_cnt, width: 4
  wire :que_b5_data_rtn_cnt, width: 4
  wire :que_b6_data_rtn_cnt, width: 4
  wire :que_b7_data_rtn_cnt, width: 4
  wire :que_burst_wr_cnt
  wire :que_burst_wr_cnt_in
  wire :que_burst_write_cnt_en
  wire :que_wr_addr_b0, width: 3
  wire :wtr_reg_in, width: 4
  wire :wtr_reg, width: 4
  wire :wtr_dly_reg, width: 4
  wire :iwtr_reg_in, width: 2
  wire :iwtr_reg, width: 2
  wire :wtr_cnt_next, width: 4
  wire :wtr_cnt, width: 4
  wire :wtr_cnt_is_zero
  wire :rtr_cnt_next
  wire :rtr_cnt
  wire :rtr_cnt_is_zero
  wire :wtw_cnt_next
  wire :wtw_cnt
  wire :wtw_cnt_is_zero
  wire :rfc_cnt_next, width: 7
  wire :rfc_cnt, width: 7
  wire :rfc_cnt_is_zero
  wire :mrd_cnt_is_zero
  wire :rp_reg, width: 4
  wire :wr_reg, width: 4
  wire :rfc_reg, width: 7
  wire :b0_dal_cnt_next, width: 4
  wire :b0_dal_cnt, width: 4
  wire :b0_dal_cnt_is_zero
  wire :b1_dal_cnt_next, width: 4
  wire :b1_dal_cnt, width: 4
  wire :b1_dal_cnt_is_zero
  wire :b2_dal_cnt_next, width: 4
  wire :b2_dal_cnt, width: 4
  wire :b2_dal_cnt_is_zero
  wire :b3_dal_cnt_next, width: 4
  wire :b3_dal_cnt, width: 4
  wire :b3_dal_cnt_is_zero
  wire :b4_dal_cnt_next, width: 4
  wire :b4_dal_cnt, width: 4
  wire :b4_dal_cnt_is_zero
  wire :b5_dal_cnt_next, width: 4
  wire :b5_dal_cnt, width: 4
  wire :b5_dal_cnt_is_zero
  wire :b6_dal_cnt_next, width: 4
  wire :b6_dal_cnt, width: 4
  wire :b6_dal_cnt_is_zero
  wire :b7_dal_cnt_next, width: 4
  wire :b7_dal_cnt, width: 4
  wire :b7_dal_cnt_is_zero
  wire :dal_reg, width: 4
  wire :ral_reg, width: 4
  wire :que_index_picked, width: 3
  wire :writeqbank0vld0reset_arb
  wire :writeqbank0vld1reset_arb
  wire :writeqbank0vld2reset_arb
  wire :writeqbank0vld3reset_arb
  wire :writeqbank0vld4reset_arb
  wire :writeqbank0vld5reset_arb
  wire :writeqbank0vld6reset_arb
  wire :writeqbank0vld7reset_arb
  wire :que_ucb_data, width: 64
  wire :que_ucb_addr, width: 32
  wire :que_err_addr_reg, width: 36
  wire :que_err_sts_reg, width: 23
  wire :que_cpu_wr_addr, width: 3
  wire :que_rd_addr0, width: 36
  wire :que_wr_addr0, width: 36
  wire :que_rd_id0, width: 3
  wire :que_err_loc, width: 36
  wire :que_err_cnt, width: 18
  wire :que_b0_index_picked_d1, width: 3
  wire :que_channel_picked_internal
  wire :que_rd_req
  wire :que_ucb_rd_req_vld
  wire :que_ucb_wr_req_vld
  wire :que_dbg_trig_en
  wire :que_rd_addr_in, width: 3
  wire :que_channel_picked_internal_d1
  wire :que_b0_cmd_picked_d1
  wire :que_b0_rd_picked_in
  wire :que_cmd_picked_d1
  wire :que_scrb_picked_d1
  wire :que_b0_wr_index_pend_d1
  wire :que_b0_rd_picked_d1
  wire :que_int_index01_picked, width: 4
  wire :que_index01_picked, width: 4
  wire :que_cas_ch01_picked
  wire :que_wr_picked
  wire :writeqbank0vld0_arb
  wire :writeqbank0vld1_arb
  wire :writeqbank0vld2_arb
  wire :writeqbank0vld3_arb
  wire :writeqbank0vld4_arb
  wire :writeqbank0vld5_arb
  wire :writeqbank0vld6_arb
  wire :writeqbank0vld7_arb
  wire :que_b0_wr_index_en
  wire :que_b0_wr_index_ent0, width: 9
  wire :que_b0_wr_index_ent1, width: 9
  wire :que_b0_wr_index_ent2, width: 9
  wire :que_b0_wr_index_ent3, width: 9
  wire :que_b0_wr_index_ent4, width: 9
  wire :que_b0_wr_index_ent5, width: 9
  wire :que_b0_wr_index_ent6, width: 9
  wire :que_b0_wr_index_ent7, width: 9
  wire :que_ras_bank_picked_en
  wire :que_b0_wr_picked
  wire :que_b0_index1_en_d1
  wire :que_b0_index2_en_d1
  wire :que_b0_index3_en_d1
  wire :que_b0_index4_en_d1
  wire :que_b0_index5_en_d1
  wire :que_b0_index6_en_d1
  wire :que_b0_index7_en_d1
  wire :que_b0_wr_index1_en_d1
  wire :que_b0_wr_index2_en_d1
  wire :que_b0_wr_index3_en_d1
  wire :que_b0_wr_index4_en_d1
  wire :que_b0_wr_index5_en_d1
  wire :que_b0_wr_index6_en_d1
  wire :que_b0_wr_index7_en_d1
  wire :que_b0_index0_en
  wire :que_b0_index1_en
  wire :que_b0_index2_en
  wire :que_b0_index3_en
  wire :que_b0_index4_en
  wire :que_b0_index5_en
  wire :que_b0_index6_en
  wire :que_b0_index7_en
  wire :que_b0_wr_index0_en
  wire :que_b0_wr_index1_en
  wire :que_b0_wr_index2_en
  wire :que_b0_wr_index3_en
  wire :que_b0_wr_index4_en
  wire :que_b0_wr_index5_en
  wire :que_b0_wr_index6_en
  wire :que_b0_wr_index7_en
  wire :que_b0_index0_val_in
  wire :que_b0_index1_val_in
  wire :que_b0_index2_val_in
  wire :que_b0_index3_val_in
  wire :que_b0_index4_val_in
  wire :que_b0_index5_val_in
  wire :que_b0_index6_val_in
  wire :que_b0_index7_val_in
  wire :que_b0_wr_index0_val_in
  wire :que_b0_wr_index1_val_in
  wire :que_b0_wr_index2_val_in
  wire :que_b0_wr_index3_val_in
  wire :que_b0_wr_index4_val_in
  wire :que_b0_wr_index5_val_in
  wire :que_b0_wr_index6_val_in
  wire :que_b0_wr_index7_val_in
  wire :que_this_channel_picked_d1
  wire :que_rd_ras_picked_d1
  wire :que_b0_index_en_d1
  wire :que_rd_ras_picked_d2
  wire :que_b0_wr_picked_d1
  wire :que_wr_ras_picked_d1
  wire :que_b0_wr_index_en_d1
  wire :que_wr_ras_picked_d2
  wire :que_scrb_indx_val, width: 8
  wire :que_b0_banksel_addr_rd_in_dec, width: 8
  wire :que_b0_rd_in_val, width: 8
  wire :que_this_ch_valids, width: 8
  wire :que_dbginit_l
  wire :que_arb_reset_l
  wire :que_prev_picked0
  wire :que_prev_picked1
  wire :que_prev_picked2
  wire :que_prev_picked3
  wire :que_prev_picked4
  wire :que_prev_picked5
  wire :que_prev_picked6
  wire :que_prev_picked7
  wire :que_prev_picked0_in
  wire :que_prev_picked0_en
  wire :que_prev_picked1_in
  wire :que_prev_picked1_en
  wire :que_prev_picked2_in
  wire :que_prev_picked2_en
  wire :que_prev_picked3_in
  wire :que_prev_picked3_en
  wire :que_prev_picked4_in
  wire :que_prev_picked4_en
  wire :que_prev_picked5_in
  wire :que_prev_picked5_en
  wire :que_prev_picked6_in
  wire :que_prev_picked6_en
  wire :que_prev_picked7_in
  wire :que_prev_picked7_en
  wire :rtw_cnt_next, width: 4
  wire :rtw_dly_reg, width: 4
  wire :rtw_reg, width: 4
  wire :rtw_cnt, width: 4
  wire :rtw_cnt_is_zero
  wire :que_ras_bank_picked_d1, width: 8
  wire :que_cas_bank_picked_d1, width: 8
  wire :que_hw_selfrsh
  wire :b0_ras_int_picked
  wire :b1_ras_int_picked
  wire :b2_ras_int_picked
  wire :b3_ras_int_picked
  wire :b4_ras_int_picked
  wire :b5_ras_int_picked
  wire :b6_ras_int_picked
  wire :b7_ras_int_picked
  wire :b0_phy_bank_bits, width: 2
  wire :b1_phy_bank_bits, width: 2
  wire :b2_phy_bank_bits, width: 2
  wire :b3_phy_bank_bits, width: 2
  wire :b4_phy_bank_bits, width: 2
  wire :b5_phy_bank_bits, width: 2
  wire :b6_phy_bank_bits, width: 2
  wire :b7_phy_bank_bits, width: 2
  wire :que_phy_bank_picked_en
  wire :que_mux_rank_adr_d1
  wire :que_phy_bank_cmd_picked
  wire :que_phy_bank_wait_reset
  wire :que_mux_stack_adr_d1
  wire :que_cs_picked
  wire :que_b0_rd_index_picked, width: 3
  wire :que_b0_rd_addr_picked, width: 36
  wire :que_b0_rd_id_picked, width: 3
  wire :que_b0_wr_index_picked, width: 3
  wire :que_b0_wr_addr_picked, width: 36
  wire :que_b0_wr_id_picked, width: 3
  wire :que_rd_addr_picked_vld
  wire :que_rd_addr_picked, width: 32
  wire :que_wr_addr_picked_vld
  wire :que_wr_starve_cnt_in, width: 6
  wire :que_wr_starve_cnt, width: 6
  wire :que_pick_wr_first
  wire :que_wr_starve_cnt_rst_l
  wire :que_pick_wr_first_in
  wire :que_pick_wr_first_rst_l
  wire :que_ch01_addr_picked, width: 36
  wire :que_ch01_id_picked, width: 3
  wire :que_ch01_index_picked, width: 3
  wire :que_ch01_cmd_picked
  wire :que_scrb_write_valid_d1
  wire :que_scrb_addr_en
  wire :que_split_scrb_addr_hi, width: 36
  wire :que_split_scrb_addr_lo, width: 36
  wire :que_dram_addr_err
  wire :que_rank_adr
  wire :que_addr_err
  wire :que_addr_parity
  wire :que_stack_adr
  wire :que_scrb_addr_picked, width: 36
  wire :que_ras_adr_d1, width: 15
  wire :que_mux_cas_adr_d1, width: 15
  wire :que_bank_adr_d1, width: 3
  wire :que_mux_bank_adr_d1, width: 3
  wire :que_rank_adr_d1
  wire :que_stack_adr_d1
  wire :que_mux_stack_adr
  wire :que_mux_write_en_d1
  wire :que_write_addr_updt
  wire :que_b0_data_addr_1p, width: 4
  wire :que_wl_cas_ch01_picked0
  wire :que_wl_cas_ch01_picked0_d1
  wire :que_wl_index01_picked0, width: 4
  wire :que_wl_index01_picked0_d1, width: 4
  wire :que_wl_data_addr0_load_d1
  wire :que_wl_data_addr0_load
  wire :que_wl_addr_parity0
  wire :que_wl_data_addr0, width: 4
  wire :que_wl_data_addr0_d1, width: 4
  wire :que_wl_scrb_wr_req0
  wire :que_wr_index01_picked, width: 4
  wire :que_index01_picked_p1, width: 4
  wire :que_cas_ch01_picked_p1
  wire :que_wr_picked_p1
  wire :que_int_wr_picked
  wire :que_int_cas_ch01_picked
  wire :que_wl_scrb_wr_req0_d1
  wire :que_wl_addr_parity0_d1
  wire :que_b0_data_en_1p
  wire :que_b0_cas_ch01_picked_1p
  wire :que_mem_addr_en, width: 2
  wire :que_wr_entry_free_p1, width: 4
  wire :que_drive_dqs
  wire :dram_io_drive_data_1p
  wire :dram_io_drive_enable_1p
  wire :que_bypass_scrb_data_p1
  wire :que_int_bypass_scrb_data
  wire :que_wr_que_inv_info, width: 7
  wire :que_l2_b0_val
  wire :que_pull_cke_low
  wire :que_cke_reg
  wire :que_pos_next, width: 5
  wire :que_200us_wait_met_next
  wire :que_second_precharge_all_in
  wire :que_cyc_cnt_next, width: 8
  wire :que_cyc_cnt, width: 8
  wire :mrd_cnt_next, width: 2
  wire :mrd_reg, width: 2
  wire :mrd_cnt, width: 2
  wire :rp_cnt_next, width: 4
  wire :rp_cnt, width: 4
  wire :que_ref_go
  wire :que_self_ref_go_en
  wire :que_first_refresh_in
  wire :que_bank_idle_cnt_next, width: 5
  wire :que_refresh_rank_in, width: 2
  wire :que_refresh_rank_cnt_in, width: 3
  wire :que_bank_idle_cnt, width: 5
  wire :que_tot_ranks, width: 3
  wire :que_precharge_wait, width: 8
  wire :que_first_refresh
  wire :que_200us_wait_met
  wire :que_second_precharge_all
  wire :que_mux_special_data_in
  wire :que_stacked_dimm_en
  wire :que_dimms_present, width: 4
  wire :que_dimms_present_in, width: 4
  wire :que_hw_clk_inv_in
  wire :que_ptr_clk_inv_in, width: 5
  wire :que_rank1_present_en
  wire :que_rank1_present_in
  wire :que_tot_ranks_en
  wire :que_tot_ranks_in, width: 3
  wire :que_channel_dis_in
  wire :que_addr_bank_low_sel_in
  wire :que_eight_bank_mode_in
  wire :que_fail_over_mode_in
  wire :que_clk_enable_in
  wire :que_cke_in
  wire :que_fail_over_mask_in, width: 35
  wire :rtw_reg_in, width: 4
  wire :sch_dal_reg_en
  wire :dal_reg_in, width: 4
  wire :sch_rp_reg_en
  wire :rp_reg_in, width: 4
  wire :sch_wr_reg_en
  wire :wr_reg_in, width: 4
  wire :sch_rtp_reg_en
  wire :ral_reg_in, width: 4
  wire :rtp_reg_in, width: 3
  wire :rtp_reg, width: 3
  wire :ras_reg_in, width: 4
  wire :ras_reg, width: 4
  wire :sch_ras_reg_en
  wire :rfc_reg_in, width: 7
  wire :mrd_reg_in, width: 2
  wire :que_precharge_wait_in, width: 8
  wire :que_err_injected
  wire :err_inj_reg_en
  wire :err_inj_reg_in
  wire :sshot_err_reg_en
  wire :sshot_err_reg_in
  wire :err_mask_reg_en
  wire :err_mask_reg_in, width: 16
  wire :que_first_wr_cmd
  wire :que_first_wr_cmd_in
  wire :que_first_wr_cmd_en
  wire :que_ref_cnt_in, width: 13
  wire :que_ref_cnt, width: 13
  wire :que_scrb_write_en
  wire :que_scrb_write_reset
  wire :que_data_scrub_enabled
  wire :que_data_scrub_en_in
  wire :que_prev_scrb_wr_pending_in
  wire :que_prev_scrb_wr_pending_en
  wire :que_scrb_addr_reset_l
  wire :que_scrb_rank_addr_in
  wire :que_scrb_stack_addr_in
  wire :que_read_ucb_data, width: 64
  wire :que_init_status_reg
  wire :que_wr_mode_reg_done
  wire :que_wr_mode_reg_done_in
  wire :que_init_dram_done_in
  wire :que_init_status_reg_in
  wire :que_read_ucb_info, width: 66
  wire :que_b0_data_rtn_cnt_next, width: 4
  wire :que_b0_start_counting_next
  wire :que_b0_data_val
  wire :que_b0_start_counting
  wire :que_b1_data_rtn_cnt_next, width: 4
  wire :que_b1_start_counting_next
  wire :que_b1_data_val
  wire :que_b1_start_counting
  wire :que_b2_data_rtn_cnt_next, width: 4
  wire :que_b2_start_counting_next
  wire :que_b2_data_val
  wire :que_b2_start_counting
  wire :que_b3_data_rtn_cnt_next, width: 4
  wire :que_b3_start_counting_next
  wire :que_b3_data_val
  wire :que_b3_start_counting
  wire :que_b4_data_rtn_cnt_next, width: 4
  wire :que_b4_start_counting_next
  wire :que_b4_data_val
  wire :que_b4_start_counting
  wire :que_b5_data_rtn_cnt_next, width: 4
  wire :que_b5_start_counting_next
  wire :que_b5_data_val
  wire :que_b5_start_counting
  wire :que_b6_data_rtn_cnt_next, width: 4
  wire :que_b6_start_counting_next
  wire :que_b6_data_val
  wire :que_b6_start_counting
  wire :que_b7_data_rtn_cnt_next, width: 4
  wire :que_b7_start_counting_next
  wire :que_b7_data_val
  wire :que_b7_start_counting
  wire :que_margin_reg_in, width: 5
  wire :que_perf_cntl_reg_en
  wire :que_perf_cntl_reg_in, width: 8
  wire :que_rd_xaction_picked_d1
  wire :que_wr_xaction_picked_d1
  wire :que_bank_busy_stall_d1
  wire :que_writeback_buf_hit_d1
  wire :que_perf_cnt0_reg_en
  wire :que_perf_cnt0_reg_in, width: 32
  wire :que_perf_cnt1_reg_en
  wire :que_perf_cnt1_reg_in, width: 32
  wire :b0_cas_picked_int
  wire :b1_cas_picked_int
  wire :b2_cas_picked_int
  wire :b3_cas_picked_int
  wire :b4_cas_picked_int
  wire :b5_cas_picked_int
  wire :b6_cas_picked_int
  wire :b7_cas_picked_int
  wire :que_cas_picked_for_perf
  wire :que_cmd_write
  wire :que_cas_ch_picked
  wire :boot_clocks
  wire :boot_idle
  wire :ff_rd_wr_val_din, width: 2
  wire :ff_rd_wr_val_q, width: 2
  wire :ff_rd_wr_addr_din, width: 72
  wire :ff_rd_wr_addr_q, width: 72
  wire :ff_ucb_req_din, width: 98
  wire :ff_ucb_req_q, width: 98
  wire :ff_err1_regs_din, width: 60
  wire :ff_err1_regs_q, width: 60
  wire :ff_err2_regs_din, width: 54
  wire :ff_err2_regs_q, width: 54
  wire :ff_wr_index0_q, width: 3
  wire :ff_cmd_picked_din, width: 5
  wire :ff_cmd_picked_q, width: 5
  wire :ff_index_en_din, width: 4
  wire :ff_index_en_q, width: 4
  wire :readqbank0vld0flop_din
  wire :readqbank0vld0flop_rst_l
  wire :readqbank0vld1flop_din
  wire :readqbank0vld1flop_rst_l
  wire :readqbank0vld2flop_din
  wire :readqbank0vld2flop_rst_l
  wire :readqbank0vld3flop_din
  wire :readqbank0vld3flop_rst_l
  wire :readqbank0vld4flop_din
  wire :readqbank0vld4flop_rst_l
  wire :readqbank0vld5flop_din
  wire :readqbank0vld5flop_rst_l
  wire :readqbank0vld6flop_din
  wire :readqbank0vld6flop_rst_l
  wire :readqbank0vld7flop_din
  wire :readqbank0vld7flop_rst_l
  wire :readqbank0addr0flop_q, width: 36
  wire :readqbank0addr1flop_q, width: 36
  wire :readqbank0addr2flop_q, width: 36
  wire :readqbank0addr3flop_q, width: 36
  wire :readqbank0addr4flop_q, width: 36
  wire :readqbank0addr5flop_q, width: 36
  wire :readqbank0addr6flop_q, width: 36
  wire :readqbank0addr7flop_q, width: 36
  wire :readqbank0id0flop_q, width: 3
  wire :readqbank0id1flop_q, width: 3
  wire :readqbank0id2flop_q, width: 3
  wire :readqbank0id3flop_q, width: 3
  wire :readqbank0id4flop_q, width: 3
  wire :readqbank0id5flop_q, width: 3
  wire :readqbank0id6flop_q, width: 3
  wire :readqbank0id7flop_q, width: 3
  wire :writeqbank0vld0flop_arb_din
  wire :writeqbank0vld0flop_arb_rst_l
  wire :writeqbank0vld1flop_arb_din
  wire :writeqbank0vld1flop_arb_rst_l
  wire :writeqbank0vld2flop_arb_din
  wire :writeqbank0vld2flop_arb_rst_l
  wire :writeqbank0vld3flop_arb_din
  wire :writeqbank0vld3flop_arb_rst_l
  wire :writeqbank0vld4flop_arb_din
  wire :writeqbank0vld4flop_arb_rst_l
  wire :writeqbank0vld5flop_arb_din
  wire :writeqbank0vld5flop_arb_rst_l
  wire :writeqbank0vld6flop_arb_din
  wire :writeqbank0vld6flop_arb_rst_l
  wire :writeqbank0vld7flop_arb_din
  wire :writeqbank0vld7flop_arb_rst_l
  wire :writeqbank0vld0flop_din
  wire :writeqbank0vld0flop_rst_l
  wire :writeqbank0vld1flop_din
  wire :writeqbank0vld1flop_rst_l
  wire :writeqbank0vld2flop_din
  wire :writeqbank0vld2flop_rst_l
  wire :writeqbank0vld3flop_din
  wire :writeqbank0vld3flop_rst_l
  wire :writeqbank0vld4flop_din
  wire :writeqbank0vld4flop_rst_l
  wire :writeqbank0vld5flop_din
  wire :writeqbank0vld5flop_rst_l
  wire :writeqbank0vld6flop_din
  wire :writeqbank0vld6flop_rst_l
  wire :writeqbank0vld7flop_din
  wire :writeqbank0vld7flop_rst_l
  wire :writeqbank0entry0flop_q, width: 36
  wire :writeqbank0entry1flop_q, width: 36
  wire :writeqbank0entry2flop_q, width: 36
  wire :writeqbank0entry3flop_q, width: 36
  wire :writeqbank0entry4flop_q, width: 36
  wire :writeqbank0entry5flop_q, width: 36
  wire :writeqbank0entry6flop_q, width: 36
  wire :writeqbank0entry7flop_q, width: 36
  wire :writeqentry0flop_q, width: 3
  wire :writeqentry1flop_q, width: 3
  wire :writeqentry2flop_q, width: 3
  wire :writeqentry3flop_q, width: 3
  wire :writeqentry4flop_q, width: 3
  wire :writeqentry5flop_q, width: 3
  wire :writeqentry6flop_q, width: 3
  wire :writeqentry7flop_q, width: 3
  wire :ras_picked_d2_din, width: 2
  wire :ras_picked_d2_q, width: 2
  wire :b0_collapse_fifo_ent0_val_q
  wire :b0_collapse_fifo_ent1_val_q
  wire :b0_collapse_fifo_ent2_val_q
  wire :b0_collapse_fifo_ent3_val_q
  wire :b0_collapse_fifo_ent4_val_q
  wire :b0_collapse_fifo_ent5_val_q
  wire :b0_collapse_fifo_ent6_val_q
  wire :b0_collapse_fifo_ent7_val_q
  wire :b0_collapse_fifo_ent0_q, width: 8
  wire :b0_collapse_fifo_ent1_din, width: 8
  wire :b0_collapse_fifo_ent1_q, width: 8
  wire :b0_collapse_fifo_ent2_din, width: 8
  wire :b0_collapse_fifo_ent2_q, width: 8
  wire :b0_collapse_fifo_ent3_din, width: 8
  wire :b0_collapse_fifo_ent3_q, width: 8
  wire :b0_collapse_fifo_ent4_din, width: 8
  wire :b0_collapse_fifo_ent4_q, width: 8
  wire :b0_collapse_fifo_ent5_din, width: 8
  wire :b0_collapse_fifo_ent5_q, width: 8
  wire :b0_collapse_fifo_ent6_din, width: 8
  wire :b0_collapse_fifo_ent6_q, width: 8
  wire :b0_collapse_fifo_ent7_din, width: 8
  wire :b0_collapse_fifo_ent7_q, width: 8
  wire :ff_rd_index0_en_din, width: 2
  wire :ff_rd_index0_en_q, width: 2
  wire :ff_rd_index3_en_din, width: 3
  wire :ff_rd_index3_en_q, width: 3
  wire :ff_rd_index6_en_din, width: 2
  wire :ff_rd_index6_en_q, width: 2
  wire :wr_ras_picked_d2_din, width: 2
  wire :wr_ras_picked_d2_q, width: 2
  wire :b0_wr_collapse_fifo_ent0_val_q
  wire :b0_wr_collapse_fifo_ent1_val_q
  wire :b0_wr_collapse_fifo_ent2_val_q
  wire :b0_wr_collapse_fifo_ent3_val_q
  wire :b0_wr_collapse_fifo_ent4_val_q
  wire :b0_wr_collapse_fifo_ent5_val_q
  wire :b0_wr_collapse_fifo_ent6_val_q
  wire :b0_wr_collapse_fifo_ent7_val_q
  wire :b0_wr_collapse_fifo_ent0_q, width: 8
  wire :b0_wr_collapse_fifo_ent1_din, width: 8
  wire :b0_wr_collapse_fifo_ent1_q, width: 8
  wire :b0_wr_collapse_fifo_ent2_din, width: 8
  wire :b0_wr_collapse_fifo_ent2_q, width: 8
  wire :b0_wr_collapse_fifo_ent3_din, width: 8
  wire :b0_wr_collapse_fifo_ent3_q, width: 8
  wire :b0_wr_collapse_fifo_ent4_din, width: 8
  wire :b0_wr_collapse_fifo_ent4_q, width: 8
  wire :b0_wr_collapse_fifo_ent5_din, width: 8
  wire :b0_wr_collapse_fifo_ent5_q, width: 8
  wire :b0_wr_collapse_fifo_ent6_din, width: 8
  wire :b0_wr_collapse_fifo_ent6_q, width: 8
  wire :b0_wr_collapse_fifo_ent7_din, width: 8
  wire :b0_wr_collapse_fifo_ent7_q, width: 8
  wire :ff_wr_index0_en_din, width: 2
  wire :ff_wr_index0_en_q, width: 2
  wire :ff_wr_index3_en_din, width: 3
  wire :ff_wr_index3_en_q, width: 3
  wire :ff_wr_index6_en_din, width: 2
  wire :ff_wr_index6_en_q, width: 2
  wire :ff_rd_indx0_val_din, width: 24
  wire :ff_rd_indx0_val_q, width: 24
  wire :ff_rd_indx3_val_din, width: 24
  wire :ff_rd_indx3_val_q, width: 24
  wire :ff_rd_indx6_val_din, width: 16
  wire :ff_rd_indx6_val_q, width: 16
  wire :ff_wr_indx0_val_din, width: 24
  wire :ff_wr_indx0_val_q, width: 24
  wire :ff_wr_indx3_val_din, width: 24
  wire :ff_wr_indx3_val_q, width: 24
  wire :ff_wr_indx6_val_din, width: 16
  wire :ff_wr_indx6_val_q, width: 16
  wire :ff_rrd_cnt_q, width: 4
  wire :ff_rtw_cnt_q, width: 4
  wire :ff_wtr_cnt_q, width: 4
  wire :ff_rfc_cnt_q, width: 7
  wire :ff_b0_rcd_cnt_q, width: 4
  wire :ff_b0_rc_cnt_q, width: 5
  wire :ff_b0_dal_cnt_q, width: 4
  wire :ff_b1_rcd_cnt_q, width: 4
  wire :ff_b1_rc_cnt_q, width: 5
  wire :ff_b1_dal_cnt_q, width: 4
  wire :ff_b2_rcd_cnt_q, width: 4
  wire :ff_b2_rc_cnt_q, width: 5
  wire :ff_b2_dal_cnt_q, width: 4
  wire :ff_b3_rcd_cnt_q, width: 4
  wire :ff_b3_rc_cnt_q, width: 5
  wire :ff_b3_dal_cnt_q, width: 4
  wire :ff_b4_rcd_cnt_q, width: 4
  wire :ff_b4_rc_cnt_q, width: 5
  wire :ff_b4_dal_cnt_q, width: 4
  wire :ff_b5_rcd_cnt_q, width: 4
  wire :ff_b5_rc_cnt_q, width: 5
  wire :ff_b5_dal_cnt_q, width: 4
  wire :ff_b6_rcd_cnt_q, width: 4
  wire :ff_b6_rc_cnt_q, width: 5
  wire :ff_b6_dal_cnt_q, width: 4
  wire :ff_b7_rcd_cnt_q, width: 4
  wire :ff_b7_rc_cnt_q, width: 5
  wire :ff_b7_dal_cnt_q, width: 4
  wire :ff_prev_ras_bank_picked_q, width: 8
  wire :ff_prev_cas_bank_picked_din, width: 8
  wire :ff_prev_cas_bank_picked_q, width: 8
  wire :ff_cas0_cnt_rst_l
  wire :ff_cas0_cnt_q, width: 8
  wire :ff_cas1_cnt_rst_l
  wire :ff_cas1_cnt_q, width: 8
  wire :ff_cas2_cnt_rst_l
  wire :ff_cas2_cnt_q, width: 8
  wire :ff_cas3_cnt_rst_l
  wire :ff_cas3_cnt_q, width: 8
  wire :ff_cas4_cnt_rst_l
  wire :ff_cas4_cnt_q, width: 8
  wire :ff_cas5_cnt_rst_l
  wire :ff_cas5_cnt_q, width: 8
  wire :ff_cas6_cnt_rst_l
  wire :ff_cas6_cnt_q, width: 8
  wire :ff_cas7_cnt_rst_l
  wire :ff_cas7_cnt_q, width: 8
  wire :ff_phy_bank_bubble_din
  wire :ff_phy_bank_bubble_rst_l
  wire :ff_wr_starve_cnt_q, width: 6
  wire :ff_scrb_addr_q, width: 33
  wire :scrub_addr_gen_addr_err
  wire :scrub_addr_gen_rank_adr
  wire :scrub_addr_gen_stack_adr
  wire :scrub_addr_gen_bank_adr, width: 3
  wire :scrub_addr_gen_ras_adr, width: 15
  wire :scrub_addr_gen_cas_adr, width: 14
  wire :scrub_addr_gen_addr_parity
  wire :scrub_addr_gen_addr_in, width: 36
  wire :scrub_addr_gen_lo_addr_err
  wire :scrub_addr_gen_lo_rank_adr
  wire :scrub_addr_gen_lo_stack_adr
  wire :scrub_addr_gen_lo_bank_adr, width: 3
  wire :scrub_addr_gen_lo_ras_adr, width: 15
  wire :scrub_addr_gen_lo_cas_adr, width: 14
  wire :scrub_addr_gen_lo_addr_parity
  wire :scrub_addr_gen_lo_addr_in, width: 36
  wire :bank0_cas_din, width: 32
  wire :bank0_cas_q, width: 32
  wire :bank1_cas_din, width: 32
  wire :bank1_cas_q, width: 32
  wire :bank2_cas_din, width: 32
  wire :bank2_cas_q, width: 32
  wire :bank3_cas_din, width: 32
  wire :bank3_cas_q, width: 32
  wire :bank4_cas_din, width: 32
  wire :bank4_cas_q, width: 32
  wire :bank5_cas_din, width: 32
  wire :bank5_cas_q, width: 32
  wire :bank6_cas_din, width: 32
  wire :bank6_cas_q, width: 32
  wire :bank7_cas_din, width: 32
  wire :bank7_cas_q, width: 32
  wire :ff_cas_picked_din, width: 8
  wire :ff_cas_picked_q, width: 8
  wire :ff_cas_picked_io_din, width: 8
  wire :ff_cas_picked_io_en
  wire :ff_cas_picked_io_q, width: 8
  wire :ff_ras_picked_q, width: 8
  wire :ff_ras_picked_io_en
  wire :ff_ras_picked_io_q, width: 8
  wire :ff_ras_adr_en
  wire :ff_ras_adr_q, width: 15
  wire :ff_cas_adr_en
  wire :ff_cas_adr_q, width: 15
  wire :ff_bank_adr_en
  wire :ff_bank_adr_q, width: 3
  wire :ff_rank_adr_en
  wire :ff_stack_adr_en
  wire :ff_mux_rank_adr_en
  wire :ff_mux_stack_adr_en
  wire :ff_mux_bank_adr_en
  wire :ff_mux_bank_adr_q, width: 3
  wire :ff_mux_wr_en_en
  wire :ff_wr_que_reset_ch01_picked_din, width: 6
  wire :ff_wr_que_reset_ch01_picked_q, width: 6
  wire :ff_cl3_stg_q, width: 12
  wire :ff_cl4_stg_q, width: 12
  wire :ff_cl5_stg_q, width: 12
  wire :ff_sel_info_din, width: 12
  wire :ff_sel_info_q, width: 12
  wire :ff_mem_addr_din, width: 6
  wire :ff_mem_addr_q, width: 6
  wire :ff_entry_free_din, width: 4
  wire :ff_entry_free_q, width: 4
  wire :ff_entry_free_d1_q, width: 4
  wire :ff_wr_ch_mux_din
  wire :ff_l2_send_info_q, width: 10
  wire :ff_init_cmds_din, width: 26
  wire :ff_init_cmds_q, width: 26
  wire :ff_pos_q, width: 5
  wire :ff_cyc_cnt_q, width: 8
  wire :ff_mrd_cnt_q, width: 2
  wire :ff_rp_cnt_q, width: 4
  wire :ff_bank_idle_cnt_q, width: 5
  wire :ff_mode_reg_s_din, width: 3
  wire :ff_mode_reg_s_q, width: 3
  wire :ff_mode_reg_r_din, width: 4
  wire :ff_mode_reg_r_q, width: 4
  wire :ff_ext_mode_reg1_s_din
  wire :ff_ext_mode_reg1_s_q
  wire :ff_ext_mode_reg1_r_din, width: 14
  wire :ff_ext_mode_reg1_r_q, width: 14
  wire :ff_ext_mode_reg2_q, width: 15
  wire :ff_ext_mode_reg3_q, width: 15
  wire :ff_stacked_dimm_din
  wire :ff_cas_addr_bits_s_din, width: 3
  wire :ff_cas_addr_bits_s_q, width: 3
  wire :ff_cas_addr_bits_r_din
  wire :ff_cas_addr_bits_r_q
  wire :ff_ras_addr_bits_din, width: 4
  wire :ff_ras_addr_bits_q, width: 4
  wire :ff_freq_scrb_din, width: 12
  wire :ff_freq_scrb_q, width: 12
  wire :ff_dimms_present_s_din, width: 2
  wire :ff_dimms_present_s_q, width: 2
  wire :ff_dimms_present_r_din, width: 2
  wire :ff_dimms_present_r_q, width: 2
  wire :ff_init_din
  wire :ff_init_en
  wire :ff_data_del_cnt_s_din
  wire :ff_data_del_cnt_s_q
  wire :ff_data_del_cnt_r_din, width: 2
  wire :ff_data_del_cnt_r_q, width: 2
  wire :ff_ptr_clk_inv_s_din, width: 2
  wire :ff_ptr_clk_inv_s_q, width: 2
  wire :ff_ptr_clk_inv_r_din, width: 3
  wire :ff_ptr_clk_inv_r_q, width: 3
  wire :ff_tot_ranks_present_s_din
  wire :ff_tot_ranks_present_s_q
  wire :ff_tot_ranks_present_r_din, width: 2
  wire :ff_tot_ranks_present_r_q, width: 2
  wire :ff_rrd_reg_s_din
  wire :ff_rrd_reg_s_q
  wire :ff_rrd_reg_r_din, width: 3
  wire :ff_rrd_reg_r_q, width: 3
  wire :ff_rcd_reg_s_din, width: 2
  wire :ff_rcd_reg_s_q, width: 2
  wire :ff_rcd_reg_r_din, width: 2
  wire :ff_rcd_reg_r_q, width: 2
  wire :ff_iwtr_reg_s_din
  wire :ff_iwtr_reg_s_q
  wire :ff_iwtr_reg_r_din
  wire :ff_iwtr_reg_r_q
  wire :ff_wtr_reg_q, width: 4
  wire :ff_rtw_reg_q, width: 4
  wire :ff_dal_reg_q, width: 4
  wire :ff_ral_reg_q, width: 4
  wire :ff_rtp_reg_s_din
  wire :ff_rtp_reg_s_q
  wire :ff_rtp_reg_r_din, width: 2
  wire :ff_rtp_reg_r_q, width: 2
  wire :ff_ras_reg_s_din, width: 2
  wire :ff_ras_reg_s_q, width: 2
  wire :ff_ras_reg_r_din, width: 2
  wire :ff_ras_reg_r_q, width: 2
  wire :ff_rp_reg_s_din, width: 2
  wire :ff_rp_reg_s_q, width: 2
  wire :ff_rp_reg_r_din, width: 2
  wire :ff_rp_reg_r_q, width: 2
  wire :ff_rc_reg_s_din, width: 2
  wire :ff_rc_reg_s_q, width: 2
  wire :ff_rc_reg_r_din, width: 3
  wire :ff_rc_reg_r_q, width: 3
  wire :ff_wr_reg_s_din, width: 2
  wire :ff_wr_reg_s_q, width: 2
  wire :ff_wr_reg_r_din, width: 2
  wire :ff_wr_reg_r_q, width: 2
  wire :ff_rfc_reg_s_din, width: 4
  wire :ff_rfc_reg_s_q, width: 4
  wire :ff_rfc_reg_r_din, width: 3
  wire :ff_rfc_reg_r_q, width: 3
  wire :ff_mrd_reg_s_din
  wire :ff_mrd_reg_s_q
  wire :ff_mrd_reg_r_din
  wire :ff_mrd_reg_r_q
  wire :ff_txp_reg_s_din, width: 4
  wire :ff_txp_reg_s_q, width: 4
  wire :ff_txp_reg_r_din, width: 4
  wire :ff_txp_reg_r_q, width: 4
  wire :ff_err_mask_q, width: 16
  wire :ff_ref_cnt_s_din, width: 4
  wire :ff_ref_cnt_s_q, width: 4
  wire :ff_ref_cnt_r_din, width: 9
  wire :ff_ref_cnt_r_q, width: 9
  wire :ff_ref_cnt_166_200_q, width: 13
  wire :ff_scrb_cnt_q, width: 12
  wire :ff_scrb_read_rst_l
  wire :ff_scrb_write_din
  wire :ff_scrb_ras_addr_q, width: 15
  wire :ff_scrb_cas_addr_q, width: 9
  wire :ff_scrb_bank_q, width: 3
  wire :ff_wr_mode_reg_rst_l
  wire :ff_init_done_rst_l
  wire :ff_init_status_reg_rst_l
  wire :ff_ucb_data_vld_din, width: 2
  wire :ff_ucb_data_vld_q, width: 2
  wire :ff_ucb_data_q, width: 64
  wire :ff_b0_data_rtn_cnt_din, width: 5
  wire :ff_b0_data_rtn_cnt_q, width: 5
  wire :ff_b1_data_rtn_cnt_din, width: 5
  wire :ff_b1_data_rtn_cnt_q, width: 5
  wire :ff_b2_data_rtn_cnt_din, width: 5
  wire :ff_b2_data_rtn_cnt_q, width: 5
  wire :ff_b3_data_rtn_cnt_din, width: 5
  wire :ff_b3_data_rtn_cnt_q, width: 5
  wire :ff_b4_data_rtn_cnt_din, width: 5
  wire :ff_b4_data_rtn_cnt_q, width: 5
  wire :ff_b5_data_rtn_cnt_din, width: 5
  wire :ff_b5_data_rtn_cnt_q, width: 5
  wire :ff_b6_data_rtn_cnt_din, width: 5
  wire :ff_b6_data_rtn_cnt_q, width: 5
  wire :ff_b7_data_rtn_cnt_din, width: 5
  wire :ff_b7_data_rtn_cnt_q, width: 5
  wire :ff_margin_bits_s_din, width: 3
  wire :ff_margin_bits_s_q, width: 3
  wire :ff_margin_bits_r_din, width: 2
  wire :ff_margin_bits_r_q, width: 2
  wire :ff_crit_sig_din, width: 12
  wire :ff_crit_sig_q, width: 12
  wire :dram_io_cs_l_1_0, width: 2
  wire :dram_io_cs_l_3_2, width: 2
  wire :que_mem_addr_3_0, width: 4
  wire :que_mem_addr_4_4
  wire :chip_config_reg_in_0_0
  wire :chip_config_reg_in_4_1, width: 4
  wire :chip_config_reg_in_8_5, width: 4
  wire :chip_config_reg_in_20_9, width: 12
  wire :chip_config_reg_0_0
  wire :chip_config_reg_2_1, width: 2
  wire :chip_config_reg_4_4
  wire :que_b0_index_ent0_5_0, width: 6
  wire :que_b0_index_ent0_8_7, width: 2
  wire :que_b0_index_ent1_5_0, width: 6
  wire :que_b0_index_ent1_8_7, width: 2
  wire :que_b0_index_ent2_5_0, width: 6
  wire :que_b0_index_ent2_8_7, width: 2
  wire :que_b0_index_ent3_5_0, width: 6
  wire :que_b0_index_ent3_8_7, width: 2
  wire :que_b0_index_ent4_5_0, width: 6
  wire :que_b0_index_ent4_8_7, width: 2
  wire :que_b0_index_ent5_5_0, width: 6
  wire :que_b0_index_ent5_8_7, width: 2
  wire :que_b0_index_ent6_5_0, width: 6
  wire :que_b0_index_ent6_8_7, width: 2
  wire :que_b0_index_ent7_5_0, width: 6
  wire :que_b0_index_ent7_8_7, width: 2
  wire :que_b0_wr_index_ent0_5_0, width: 6
  wire :que_b0_wr_index_ent0_8_7, width: 2
  wire :que_b0_wr_index_ent1_5_0, width: 6
  wire :que_b0_wr_index_ent1_8_7, width: 2
  wire :que_b0_wr_index_ent2_5_0, width: 6
  wire :que_b0_wr_index_ent2_8_7, width: 2
  wire :que_b0_wr_index_ent3_5_0, width: 6
  wire :que_b0_wr_index_ent3_8_7, width: 2
  wire :que_b0_wr_index_ent4_5_0, width: 6
  wire :que_b0_wr_index_ent4_8_7, width: 2
  wire :que_b0_wr_index_ent5_5_0, width: 6
  wire :que_b0_wr_index_ent5_8_7, width: 2
  wire :que_b0_wr_index_ent6_5_0, width: 6
  wire :que_b0_wr_index_ent6_8_7, width: 2
  wire :que_b0_wr_index_ent7_5_0, width: 6
  wire :que_b0_wr_index_ent7_8_7, width: 2
  wire :mode_reg_0_0
  wire :mode_reg_1_1
  wire :mode_reg_2_2
  wire :mode_reg_3_3
  wire :mode_reg_4_4
  wire :mode_reg_5_5
  wire :mode_reg_6_6
  wire :ext_mode_reg1_9_0, width: 10
  wire :ext_mode_reg1_14_11, width: 4
  wire :dram_io_ptr_clk_inv_1_0, width: 2
  wire :dram_io_ptr_clk_inv_4_4
  wire :rrd_reg_0_0
  wire :rrd_reg_3_2, width: 2
  wire :rtp_reg_0_0
  wire :rtp_reg_2_2
  wire :ras_reg_0_0
  wire :ras_reg_3_3
  wire :rc_reg_1_0, width: 2
  wire :rc_reg_4_4
  wire :rfc_reg_2_0, width: 3
  wire :rfc_reg_4_3, width: 2
  wire :rfc_reg_5_5
  wire :rfc_reg_6_6
  wire :que_precharge_wait_0_0
  wire :que_precharge_wait_1_1
  wire :que_precharge_wait_2_2
  wire :que_precharge_wait_3_3
  wire :que_precharge_wait_4_4
  wire :que_precharge_wait_5_5
  wire :que_precharge_wait_6_6
  wire :que_precharge_wait_7_7
  wire :que_ref_cnt_1_0, width: 2
  wire :que_ref_cnt_2_2
  wire :que_ref_cnt_3_3
  wire :que_ref_cnt_4_4
  wire :que_ref_cnt_7_5, width: 3
  wire :que_ref_cnt_8_8
  wire :que_ref_cnt_9_9
  wire :que_ref_cnt_10_10
  wire :que_ref_cnt_12_11, width: 2
  wire :que_margin_reg_0_0
  wire :que_margin_reg_1_1
  wire :que_margin_reg_2_2
  wire :que_margin_reg_3_3
  wire :que_margin_reg_4_4

  instance :ff_rd_wr_val, DffNs24, SIZE: 2
  port :ff_rd_wr_val_din => [:ff_rd_wr_val, :din]
  port :clk => [:ff_rd_wr_val, :clk]
  port [:ff_rd_wr_val, :q] => :ff_rd_wr_val_q

  instance :ff_rd_id, DffNs200, SIZE: 3
  port :l2if_rd_id => [:ff_rd_id, :din]
  port :clk => [:ff_rd_id, :clk]
  port [:ff_rd_id, :q] => :que_rd_id0

  instance :ff_rd_wr_addr, DffNs436, SIZE: 72
  port :ff_rd_wr_addr_din => [:ff_rd_wr_addr, :din]
  port :clk => [:ff_rd_wr_addr, :clk]
  port [:ff_rd_wr_addr, :q] => :ff_rd_wr_addr_q

  instance :ff_ucb_req, DffNs456, SIZE: 98
  port :ff_ucb_req_din => [:ff_ucb_req, :din]
  port :clk => [:ff_ucb_req, :clk]
  port [:ff_ucb_req, :q] => :ff_ucb_req_q

  instance :ff_err1_regs, DffNs457, SIZE: 60
  port :ff_err1_regs_din => [:ff_err1_regs, :din]
  port :clk => [:ff_err1_regs, :clk]
  port [:ff_err1_regs, :q] => :ff_err1_regs_q

  instance :ff_err2_regs, DffNs458, SIZE: 54
  port :ff_err2_regs_din => [:ff_err2_regs, :din]
  port :clk => [:ff_err2_regs, :clk]
  port [:ff_err2_regs, :q] => :ff_err2_regs_q

  instance :ff_wr_index0, DffNs200, SIZE: 3
  port :l2if_data_wr_addr => [:ff_wr_index0, :din]
  port :clk => [:ff_wr_index0, :clk]
  port [:ff_wr_index0, :q] => :ff_wr_index0_q

  instance :ff_cmd_picked, DffNs45, SIZE: 5
  port :ff_cmd_picked_din => [:ff_cmd_picked, :din]
  port :clk => [:ff_cmd_picked, :clk]
  port [:ff_cmd_picked, :q] => :ff_cmd_picked_q

  instance :ff_index_en, DffNs25, SIZE: 4
  port :ff_index_en_din => [:ff_index_en, :din]
  port :clk => [:ff_index_en, :clk]
  port [:ff_index_en, :q] => :ff_index_en_q

  instance :readqbank0vld0flop, DffrleNs28, SIZE: 1
  port :readqbank0vld0flop_din => [:readqbank0vld0flop, :din]
  port :readqbank0vld0flop_rst_l => [:readqbank0vld0flop, :rst_l]
  port :rqb0entry0wren => [:readqbank0vld0flop, :en]
  port :clk => [:readqbank0vld0flop, :clk]
  port [:readqbank0vld0flop, :q] => :readqbank0vld0

  instance :readqbank0vld1flop, DffrleNs28, SIZE: 1
  port :readqbank0vld1flop_din => [:readqbank0vld1flop, :din]
  port :readqbank0vld1flop_rst_l => [:readqbank0vld1flop, :rst_l]
  port :rqb0entry1wren => [:readqbank0vld1flop, :en]
  port :clk => [:readqbank0vld1flop, :clk]
  port [:readqbank0vld1flop, :q] => :readqbank0vld1

  instance :readqbank0vld2flop, DffrleNs28, SIZE: 1
  port :readqbank0vld2flop_din => [:readqbank0vld2flop, :din]
  port :readqbank0vld2flop_rst_l => [:readqbank0vld2flop, :rst_l]
  port :rqb0entry2wren => [:readqbank0vld2flop, :en]
  port :clk => [:readqbank0vld2flop, :clk]
  port [:readqbank0vld2flop, :q] => :readqbank0vld2

  instance :readqbank0vld3flop, DffrleNs28, SIZE: 1
  port :readqbank0vld3flop_din => [:readqbank0vld3flop, :din]
  port :readqbank0vld3flop_rst_l => [:readqbank0vld3flop, :rst_l]
  port :rqb0entry3wren => [:readqbank0vld3flop, :en]
  port :clk => [:readqbank0vld3flop, :clk]
  port [:readqbank0vld3flop, :q] => :readqbank0vld3

  instance :readqbank0vld4flop, DffrleNs28, SIZE: 1
  port :readqbank0vld4flop_din => [:readqbank0vld4flop, :din]
  port :readqbank0vld4flop_rst_l => [:readqbank0vld4flop, :rst_l]
  port :rqb0entry4wren => [:readqbank0vld4flop, :en]
  port :clk => [:readqbank0vld4flop, :clk]
  port [:readqbank0vld4flop, :q] => :readqbank0vld4

  instance :readqbank0vld5flop, DffrleNs28, SIZE: 1
  port :readqbank0vld5flop_din => [:readqbank0vld5flop, :din]
  port :readqbank0vld5flop_rst_l => [:readqbank0vld5flop, :rst_l]
  port :rqb0entry5wren => [:readqbank0vld5flop, :en]
  port :clk => [:readqbank0vld5flop, :clk]
  port [:readqbank0vld5flop, :q] => :readqbank0vld5

  instance :readqbank0vld6flop, DffrleNs28, SIZE: 1
  port :readqbank0vld6flop_din => [:readqbank0vld6flop, :din]
  port :readqbank0vld6flop_rst_l => [:readqbank0vld6flop, :rst_l]
  port :rqb0entry6wren => [:readqbank0vld6flop, :en]
  port :clk => [:readqbank0vld6flop, :clk]
  port [:readqbank0vld6flop, :q] => :readqbank0vld6

  instance :readqbank0vld7flop, DffrleNs28, SIZE: 1
  port :readqbank0vld7flop_din => [:readqbank0vld7flop, :din]
  port :readqbank0vld7flop_rst_l => [:readqbank0vld7flop, :rst_l]
  port :rqb0entry7wren => [:readqbank0vld7flop, :en]
  port :clk => [:readqbank0vld7flop, :clk]
  port [:readqbank0vld7flop, :q] => :readqbank0vld7

  instance :readqbank0addr0flop, DffeNs426, SIZE: 36
  port :que_rd_addr0 => [:readqbank0addr0flop, :din]
  port :rqb0entry0wren => [:readqbank0addr0flop, :en]
  port :clk => [:readqbank0addr0flop, :clk]
  port [:readqbank0addr0flop, :q] => :readqbank0addr0flop_q

  instance :readqbank0addr1flop, DffeNs426, SIZE: 36
  port :que_rd_addr0 => [:readqbank0addr1flop, :din]
  port :rqb0entry1wren => [:readqbank0addr1flop, :en]
  port :clk => [:readqbank0addr1flop, :clk]
  port [:readqbank0addr1flop, :q] => :readqbank0addr1flop_q

  instance :readqbank0addr2flop, DffeNs426, SIZE: 36
  port :que_rd_addr0 => [:readqbank0addr2flop, :din]
  port :rqb0entry2wren => [:readqbank0addr2flop, :en]
  port :clk => [:readqbank0addr2flop, :clk]
  port [:readqbank0addr2flop, :q] => :readqbank0addr2flop_q

  instance :readqbank0addr3flop, DffeNs426, SIZE: 36
  port :que_rd_addr0 => [:readqbank0addr3flop, :din]
  port :rqb0entry3wren => [:readqbank0addr3flop, :en]
  port :clk => [:readqbank0addr3flop, :clk]
  port [:readqbank0addr3flop, :q] => :readqbank0addr3flop_q

  instance :readqbank0addr4flop, DffeNs426, SIZE: 36
  port :que_rd_addr0 => [:readqbank0addr4flop, :din]
  port :rqb0entry4wren => [:readqbank0addr4flop, :en]
  port :clk => [:readqbank0addr4flop, :clk]
  port [:readqbank0addr4flop, :q] => :readqbank0addr4flop_q

  instance :readqbank0addr5flop, DffeNs426, SIZE: 36
  port :que_rd_addr0 => [:readqbank0addr5flop, :din]
  port :rqb0entry5wren => [:readqbank0addr5flop, :en]
  port :clk => [:readqbank0addr5flop, :clk]
  port [:readqbank0addr5flop, :q] => :readqbank0addr5flop_q

  instance :readqbank0addr6flop, DffeNs426, SIZE: 36
  port :que_rd_addr0 => [:readqbank0addr6flop, :din]
  port :rqb0entry6wren => [:readqbank0addr6flop, :en]
  port :clk => [:readqbank0addr6flop, :clk]
  port [:readqbank0addr6flop, :q] => :readqbank0addr6flop_q

  instance :readqbank0addr7flop, DffeNs426, SIZE: 36
  port :que_rd_addr0 => [:readqbank0addr7flop, :din]
  port :rqb0entry7wren => [:readqbank0addr7flop, :en]
  port :clk => [:readqbank0addr7flop, :clk]
  port [:readqbank0addr7flop, :q] => :readqbank0addr7flop_q

  instance :readqbank0id0flop, DffeNs26, SIZE: 3
  port :que_rd_id0 => [:readqbank0id0flop, :din]
  port :rqb0entry0wren => [:readqbank0id0flop, :en]
  port :clk => [:readqbank0id0flop, :clk]
  port [:readqbank0id0flop, :q] => :readqbank0id0flop_q

  instance :readqbank0id1flop, DffeNs26, SIZE: 3
  port :que_rd_id0 => [:readqbank0id1flop, :din]
  port :rqb0entry1wren => [:readqbank0id1flop, :en]
  port :clk => [:readqbank0id1flop, :clk]
  port [:readqbank0id1flop, :q] => :readqbank0id1flop_q

  instance :readqbank0id2flop, DffeNs26, SIZE: 3
  port :que_rd_id0 => [:readqbank0id2flop, :din]
  port :rqb0entry2wren => [:readqbank0id2flop, :en]
  port :clk => [:readqbank0id2flop, :clk]
  port [:readqbank0id2flop, :q] => :readqbank0id2flop_q

  instance :readqbank0id3flop, DffeNs26, SIZE: 3
  port :que_rd_id0 => [:readqbank0id3flop, :din]
  port :rqb0entry3wren => [:readqbank0id3flop, :en]
  port :clk => [:readqbank0id3flop, :clk]
  port [:readqbank0id3flop, :q] => :readqbank0id3flop_q

  instance :readqbank0id4flop, DffeNs26, SIZE: 3
  port :que_rd_id0 => [:readqbank0id4flop, :din]
  port :rqb0entry4wren => [:readqbank0id4flop, :en]
  port :clk => [:readqbank0id4flop, :clk]
  port [:readqbank0id4flop, :q] => :readqbank0id4flop_q

  instance :readqbank0id5flop, DffeNs26, SIZE: 3
  port :que_rd_id0 => [:readqbank0id5flop, :din]
  port :rqb0entry5wren => [:readqbank0id5flop, :en]
  port :clk => [:readqbank0id5flop, :clk]
  port [:readqbank0id5flop, :q] => :readqbank0id5flop_q

  instance :readqbank0id6flop, DffeNs26, SIZE: 3
  port :que_rd_id0 => [:readqbank0id6flop, :din]
  port :rqb0entry6wren => [:readqbank0id6flop, :en]
  port :clk => [:readqbank0id6flop, :clk]
  port [:readqbank0id6flop, :q] => :readqbank0id6flop_q

  instance :readqbank0id7flop, DffeNs26, SIZE: 3
  port :que_rd_id0 => [:readqbank0id7flop, :din]
  port :rqb0entry7wren => [:readqbank0id7flop, :en]
  port :clk => [:readqbank0id7flop, :clk]
  port [:readqbank0id7flop, :q] => :readqbank0id7flop_q

  instance :writeqbank0vld0flop_arb, DffrleNs28, SIZE: 1
  port :writeqbank0vld0flop_arb_din => [:writeqbank0vld0flop_arb, :din]
  port :writeqbank0vld0flop_arb_rst_l => [:writeqbank0vld0flop_arb, :rst_l]
  port :wqb0entry0wren => [:writeqbank0vld0flop_arb, :en]
  port :clk => [:writeqbank0vld0flop_arb, :clk]
  port [:writeqbank0vld0flop_arb, :q] => :writeqbank0vld0_arb

  instance :writeqbank0vld1flop_arb, DffrleNs28, SIZE: 1
  port :writeqbank0vld1flop_arb_din => [:writeqbank0vld1flop_arb, :din]
  port :writeqbank0vld1flop_arb_rst_l => [:writeqbank0vld1flop_arb, :rst_l]
  port :wqb0entry1wren => [:writeqbank0vld1flop_arb, :en]
  port :clk => [:writeqbank0vld1flop_arb, :clk]
  port [:writeqbank0vld1flop_arb, :q] => :writeqbank0vld1_arb

  instance :writeqbank0vld2flop_arb, DffrleNs28, SIZE: 1
  port :writeqbank0vld2flop_arb_din => [:writeqbank0vld2flop_arb, :din]
  port :writeqbank0vld2flop_arb_rst_l => [:writeqbank0vld2flop_arb, :rst_l]
  port :wqb0entry2wren => [:writeqbank0vld2flop_arb, :en]
  port :clk => [:writeqbank0vld2flop_arb, :clk]
  port [:writeqbank0vld2flop_arb, :q] => :writeqbank0vld2_arb

  instance :writeqbank0vld3flop_arb, DffrleNs28, SIZE: 1
  port :writeqbank0vld3flop_arb_din => [:writeqbank0vld3flop_arb, :din]
  port :writeqbank0vld3flop_arb_rst_l => [:writeqbank0vld3flop_arb, :rst_l]
  port :wqb0entry3wren => [:writeqbank0vld3flop_arb, :en]
  port :clk => [:writeqbank0vld3flop_arb, :clk]
  port [:writeqbank0vld3flop_arb, :q] => :writeqbank0vld3_arb

  instance :writeqbank0vld4flop_arb, DffrleNs28, SIZE: 1
  port :writeqbank0vld4flop_arb_din => [:writeqbank0vld4flop_arb, :din]
  port :writeqbank0vld4flop_arb_rst_l => [:writeqbank0vld4flop_arb, :rst_l]
  port :wqb0entry4wren => [:writeqbank0vld4flop_arb, :en]
  port :clk => [:writeqbank0vld4flop_arb, :clk]
  port [:writeqbank0vld4flop_arb, :q] => :writeqbank0vld4_arb

  instance :writeqbank0vld5flop_arb, DffrleNs28, SIZE: 1
  port :writeqbank0vld5flop_arb_din => [:writeqbank0vld5flop_arb, :din]
  port :writeqbank0vld5flop_arb_rst_l => [:writeqbank0vld5flop_arb, :rst_l]
  port :wqb0entry5wren => [:writeqbank0vld5flop_arb, :en]
  port :clk => [:writeqbank0vld5flop_arb, :clk]
  port [:writeqbank0vld5flop_arb, :q] => :writeqbank0vld5_arb

  instance :writeqbank0vld6flop_arb, DffrleNs28, SIZE: 1
  port :writeqbank0vld6flop_arb_din => [:writeqbank0vld6flop_arb, :din]
  port :writeqbank0vld6flop_arb_rst_l => [:writeqbank0vld6flop_arb, :rst_l]
  port :wqb0entry6wren => [:writeqbank0vld6flop_arb, :en]
  port :clk => [:writeqbank0vld6flop_arb, :clk]
  port [:writeqbank0vld6flop_arb, :q] => :writeqbank0vld6_arb

  instance :writeqbank0vld7flop_arb, DffrleNs28, SIZE: 1
  port :writeqbank0vld7flop_arb_din => [:writeqbank0vld7flop_arb, :din]
  port :writeqbank0vld7flop_arb_rst_l => [:writeqbank0vld7flop_arb, :rst_l]
  port :wqb0entry7wren => [:writeqbank0vld7flop_arb, :en]
  port :clk => [:writeqbank0vld7flop_arb, :clk]
  port [:writeqbank0vld7flop_arb, :q] => :writeqbank0vld7_arb

  instance :writeqbank0vld0flop, DffrleNs28, SIZE: 1
  port :writeqbank0vld0flop_din => [:writeqbank0vld0flop, :din]
  port :writeqbank0vld0flop_rst_l => [:writeqbank0vld0flop, :rst_l]
  port :wqb0entry0wren => [:writeqbank0vld0flop, :en]
  port :clk => [:writeqbank0vld0flop, :clk]
  port [:writeqbank0vld0flop, :q] => :writeqbank0vld0

  instance :writeqbank0vld1flop, DffrleNs28, SIZE: 1
  port :writeqbank0vld1flop_din => [:writeqbank0vld1flop, :din]
  port :writeqbank0vld1flop_rst_l => [:writeqbank0vld1flop, :rst_l]
  port :wqb0entry1wren => [:writeqbank0vld1flop, :en]
  port :clk => [:writeqbank0vld1flop, :clk]
  port [:writeqbank0vld1flop, :q] => :writeqbank0vld1

  instance :writeqbank0vld2flop, DffrleNs28, SIZE: 1
  port :writeqbank0vld2flop_din => [:writeqbank0vld2flop, :din]
  port :writeqbank0vld2flop_rst_l => [:writeqbank0vld2flop, :rst_l]
  port :wqb0entry2wren => [:writeqbank0vld2flop, :en]
  port :clk => [:writeqbank0vld2flop, :clk]
  port [:writeqbank0vld2flop, :q] => :writeqbank0vld2

  instance :writeqbank0vld3flop, DffrleNs28, SIZE: 1
  port :writeqbank0vld3flop_din => [:writeqbank0vld3flop, :din]
  port :writeqbank0vld3flop_rst_l => [:writeqbank0vld3flop, :rst_l]
  port :wqb0entry3wren => [:writeqbank0vld3flop, :en]
  port :clk => [:writeqbank0vld3flop, :clk]
  port [:writeqbank0vld3flop, :q] => :writeqbank0vld3

  instance :writeqbank0vld4flop, DffrleNs28, SIZE: 1
  port :writeqbank0vld4flop_din => [:writeqbank0vld4flop, :din]
  port :writeqbank0vld4flop_rst_l => [:writeqbank0vld4flop, :rst_l]
  port :wqb0entry4wren => [:writeqbank0vld4flop, :en]
  port :clk => [:writeqbank0vld4flop, :clk]
  port [:writeqbank0vld4flop, :q] => :writeqbank0vld4

  instance :writeqbank0vld5flop, DffrleNs28, SIZE: 1
  port :writeqbank0vld5flop_din => [:writeqbank0vld5flop, :din]
  port :writeqbank0vld5flop_rst_l => [:writeqbank0vld5flop, :rst_l]
  port :wqb0entry5wren => [:writeqbank0vld5flop, :en]
  port :clk => [:writeqbank0vld5flop, :clk]
  port [:writeqbank0vld5flop, :q] => :writeqbank0vld5

  instance :writeqbank0vld6flop, DffrleNs28, SIZE: 1
  port :writeqbank0vld6flop_din => [:writeqbank0vld6flop, :din]
  port :writeqbank0vld6flop_rst_l => [:writeqbank0vld6flop, :rst_l]
  port :wqb0entry6wren => [:writeqbank0vld6flop, :en]
  port :clk => [:writeqbank0vld6flop, :clk]
  port [:writeqbank0vld6flop, :q] => :writeqbank0vld6

  instance :writeqbank0vld7flop, DffrleNs28, SIZE: 1
  port :writeqbank0vld7flop_din => [:writeqbank0vld7flop, :din]
  port :writeqbank0vld7flop_rst_l => [:writeqbank0vld7flop, :rst_l]
  port :wqb0entry7wren => [:writeqbank0vld7flop, :en]
  port :clk => [:writeqbank0vld7flop, :clk]
  port [:writeqbank0vld7flop, :q] => :writeqbank0vld7

  instance :writeqbank0entry0flop, DffeNs426, SIZE: 36
  port :que_wr_addr0 => [:writeqbank0entry0flop, :din]
  port :wqb0entry0wren => [:writeqbank0entry0flop, :en]
  port :clk => [:writeqbank0entry0flop, :clk]
  port [:writeqbank0entry0flop, :q] => :writeqbank0entry0flop_q

  instance :writeqbank0entry1flop, DffeNs426, SIZE: 36
  port :que_wr_addr0 => [:writeqbank0entry1flop, :din]
  port :wqb0entry1wren => [:writeqbank0entry1flop, :en]
  port :clk => [:writeqbank0entry1flop, :clk]
  port [:writeqbank0entry1flop, :q] => :writeqbank0entry1flop_q

  instance :writeqbank0entry2flop, DffeNs426, SIZE: 36
  port :que_wr_addr0 => [:writeqbank0entry2flop, :din]
  port :wqb0entry2wren => [:writeqbank0entry2flop, :en]
  port :clk => [:writeqbank0entry2flop, :clk]
  port [:writeqbank0entry2flop, :q] => :writeqbank0entry2flop_q

  instance :writeqbank0entry3flop, DffeNs426, SIZE: 36
  port :que_wr_addr0 => [:writeqbank0entry3flop, :din]
  port :wqb0entry3wren => [:writeqbank0entry3flop, :en]
  port :clk => [:writeqbank0entry3flop, :clk]
  port [:writeqbank0entry3flop, :q] => :writeqbank0entry3flop_q

  instance :writeqbank0entry4flop, DffeNs426, SIZE: 36
  port :que_wr_addr0 => [:writeqbank0entry4flop, :din]
  port :wqb0entry4wren => [:writeqbank0entry4flop, :en]
  port :clk => [:writeqbank0entry4flop, :clk]
  port [:writeqbank0entry4flop, :q] => :writeqbank0entry4flop_q

  instance :writeqbank0entry5flop, DffeNs426, SIZE: 36
  port :que_wr_addr0 => [:writeqbank0entry5flop, :din]
  port :wqb0entry5wren => [:writeqbank0entry5flop, :en]
  port :clk => [:writeqbank0entry5flop, :clk]
  port [:writeqbank0entry5flop, :q] => :writeqbank0entry5flop_q

  instance :writeqbank0entry6flop, DffeNs426, SIZE: 36
  port :que_wr_addr0 => [:writeqbank0entry6flop, :din]
  port :wqb0entry6wren => [:writeqbank0entry6flop, :en]
  port :clk => [:writeqbank0entry6flop, :clk]
  port [:writeqbank0entry6flop, :q] => :writeqbank0entry6flop_q

  instance :writeqbank0entry7flop, DffeNs426, SIZE: 36
  port :que_wr_addr0 => [:writeqbank0entry7flop, :din]
  port :wqb0entry7wren => [:writeqbank0entry7flop, :en]
  port :clk => [:writeqbank0entry7flop, :clk]
  port [:writeqbank0entry7flop, :q] => :writeqbank0entry7flop_q

  instance :writeqentry0flop, DffeNs26, SIZE: 3
  port :que_cpu_wr_addr => [:writeqentry0flop, :din]
  port :wqb0entry0wren => [:writeqentry0flop, :en]
  port :clk => [:writeqentry0flop, :clk]
  port [:writeqentry0flop, :q] => :writeqentry0flop_q

  instance :writeqentry1flop, DffeNs26, SIZE: 3
  port :que_cpu_wr_addr => [:writeqentry1flop, :din]
  port :wqb0entry1wren => [:writeqentry1flop, :en]
  port :clk => [:writeqentry1flop, :clk]
  port [:writeqentry1flop, :q] => :writeqentry1flop_q

  instance :writeqentry2flop, DffeNs26, SIZE: 3
  port :que_cpu_wr_addr => [:writeqentry2flop, :din]
  port :wqb0entry2wren => [:writeqentry2flop, :en]
  port :clk => [:writeqentry2flop, :clk]
  port [:writeqentry2flop, :q] => :writeqentry2flop_q

  instance :writeqentry3flop, DffeNs26, SIZE: 3
  port :que_cpu_wr_addr => [:writeqentry3flop, :din]
  port :wqb0entry3wren => [:writeqentry3flop, :en]
  port :clk => [:writeqentry3flop, :clk]
  port [:writeqentry3flop, :q] => :writeqentry3flop_q

  instance :writeqentry4flop, DffeNs26, SIZE: 3
  port :que_cpu_wr_addr => [:writeqentry4flop, :din]
  port :wqb0entry4wren => [:writeqentry4flop, :en]
  port :clk => [:writeqentry4flop, :clk]
  port [:writeqentry4flop, :q] => :writeqentry4flop_q

  instance :writeqentry5flop, DffeNs26, SIZE: 3
  port :que_cpu_wr_addr => [:writeqentry5flop, :din]
  port :wqb0entry5wren => [:writeqentry5flop, :en]
  port :clk => [:writeqentry5flop, :clk]
  port [:writeqentry5flop, :q] => :writeqentry5flop_q

  instance :writeqentry6flop, DffeNs26, SIZE: 3
  port :que_cpu_wr_addr => [:writeqentry6flop, :din]
  port :wqb0entry6wren => [:writeqentry6flop, :en]
  port :clk => [:writeqentry6flop, :clk]
  port [:writeqentry6flop, :q] => :writeqentry6flop_q

  instance :writeqentry7flop, DffeNs26, SIZE: 3
  port :que_cpu_wr_addr => [:writeqentry7flop, :din]
  port :wqb0entry7wren => [:writeqentry7flop, :en]
  port :clk => [:writeqentry7flop, :clk]
  port [:writeqentry7flop, :q] => :writeqentry7flop_q

  instance :ras_picked_d2, DffNs24, SIZE: 2
  port :ras_picked_d2_din => [:ras_picked_d2, :din]
  port :clk => [:ras_picked_d2, :clk]
  port [:ras_picked_d2, :q] => :ras_picked_d2_q

  instance :b0_collapse_fifo_ent0_val, DffrleNs28, SIZE: 1
  port :que_b0_index0_val_in => [:b0_collapse_fifo_ent0_val, :din]
  port :rst_l => [:b0_collapse_fifo_ent0_val, :rst_l]
  port :que_b0_index0_en => [:b0_collapse_fifo_ent0_val, :en]
  port :clk => [:b0_collapse_fifo_ent0_val, :clk]
  port [:b0_collapse_fifo_ent0_val, :q] => :b0_collapse_fifo_ent0_val_q

  instance :b0_collapse_fifo_ent1_val, DffrleNs28, SIZE: 1
  port :que_b0_index1_val_in => [:b0_collapse_fifo_ent1_val, :din]
  port :rst_l => [:b0_collapse_fifo_ent1_val, :rst_l]
  port :que_b0_index1_en => [:b0_collapse_fifo_ent1_val, :en]
  port :clk => [:b0_collapse_fifo_ent1_val, :clk]
  port [:b0_collapse_fifo_ent1_val, :q] => :b0_collapse_fifo_ent1_val_q

  instance :b0_collapse_fifo_ent2_val, DffrleNs28, SIZE: 1
  port :que_b0_index2_val_in => [:b0_collapse_fifo_ent2_val, :din]
  port :rst_l => [:b0_collapse_fifo_ent2_val, :rst_l]
  port :que_b0_index2_en => [:b0_collapse_fifo_ent2_val, :en]
  port :clk => [:b0_collapse_fifo_ent2_val, :clk]
  port [:b0_collapse_fifo_ent2_val, :q] => :b0_collapse_fifo_ent2_val_q

  instance :b0_collapse_fifo_ent3_val, DffrleNs28, SIZE: 1
  port :que_b0_index3_val_in => [:b0_collapse_fifo_ent3_val, :din]
  port :rst_l => [:b0_collapse_fifo_ent3_val, :rst_l]
  port :que_b0_index3_en => [:b0_collapse_fifo_ent3_val, :en]
  port :clk => [:b0_collapse_fifo_ent3_val, :clk]
  port [:b0_collapse_fifo_ent3_val, :q] => :b0_collapse_fifo_ent3_val_q

  instance :b0_collapse_fifo_ent4_val, DffrleNs28, SIZE: 1
  port :que_b0_index4_val_in => [:b0_collapse_fifo_ent4_val, :din]
  port :rst_l => [:b0_collapse_fifo_ent4_val, :rst_l]
  port :que_b0_index4_en => [:b0_collapse_fifo_ent4_val, :en]
  port :clk => [:b0_collapse_fifo_ent4_val, :clk]
  port [:b0_collapse_fifo_ent4_val, :q] => :b0_collapse_fifo_ent4_val_q

  instance :b0_collapse_fifo_ent5_val, DffrleNs28, SIZE: 1
  port :que_b0_index5_val_in => [:b0_collapse_fifo_ent5_val, :din]
  port :rst_l => [:b0_collapse_fifo_ent5_val, :rst_l]
  port :que_b0_index5_en => [:b0_collapse_fifo_ent5_val, :en]
  port :clk => [:b0_collapse_fifo_ent5_val, :clk]
  port [:b0_collapse_fifo_ent5_val, :q] => :b0_collapse_fifo_ent5_val_q

  instance :b0_collapse_fifo_ent6_val, DffrleNs28, SIZE: 1
  port :que_b0_index6_val_in => [:b0_collapse_fifo_ent6_val, :din]
  port :rst_l => [:b0_collapse_fifo_ent6_val, :rst_l]
  port :que_b0_index6_en => [:b0_collapse_fifo_ent6_val, :en]
  port :clk => [:b0_collapse_fifo_ent6_val, :clk]
  port [:b0_collapse_fifo_ent6_val, :q] => :b0_collapse_fifo_ent6_val_q

  instance :b0_collapse_fifo_ent7_val, DffrleNs28, SIZE: 1
  port :que_b0_index7_val_in => [:b0_collapse_fifo_ent7_val, :din]
  port :rst_l => [:b0_collapse_fifo_ent7_val, :rst_l]
  port :que_b0_index7_en => [:b0_collapse_fifo_ent7_val, :en]
  port :clk => [:b0_collapse_fifo_ent7_val, :clk]
  port [:b0_collapse_fifo_ent7_val, :q] => :b0_collapse_fifo_ent7_val_q

  instance :b0_collapse_fifo_ent0, DffrleNs215, SIZE: 8
  port :que_b0_rd_index => [:b0_collapse_fifo_ent0, :din]
  port :rst_l => [:b0_collapse_fifo_ent0, :rst_l]
  port :que_b0_index0_en => [:b0_collapse_fifo_ent0, :en]
  port :clk => [:b0_collapse_fifo_ent0, :clk]
  port [:b0_collapse_fifo_ent0, :q] => :b0_collapse_fifo_ent0_q

  instance :b0_collapse_fifo_ent1, DffrleNs215, SIZE: 8
  port :b0_collapse_fifo_ent1_din => [:b0_collapse_fifo_ent1, :din]
  port :rst_l => [:b0_collapse_fifo_ent1, :rst_l]
  port :que_b0_index1_en => [:b0_collapse_fifo_ent1, :en]
  port :clk => [:b0_collapse_fifo_ent1, :clk]
  port [:b0_collapse_fifo_ent1, :q] => :b0_collapse_fifo_ent1_q

  instance :b0_collapse_fifo_ent2, DffrleNs215, SIZE: 8
  port :b0_collapse_fifo_ent2_din => [:b0_collapse_fifo_ent2, :din]
  port :rst_l => [:b0_collapse_fifo_ent2, :rst_l]
  port :que_b0_index2_en => [:b0_collapse_fifo_ent2, :en]
  port :clk => [:b0_collapse_fifo_ent2, :clk]
  port [:b0_collapse_fifo_ent2, :q] => :b0_collapse_fifo_ent2_q

  instance :b0_collapse_fifo_ent3, DffrleNs215, SIZE: 8
  port :b0_collapse_fifo_ent3_din => [:b0_collapse_fifo_ent3, :din]
  port :rst_l => [:b0_collapse_fifo_ent3, :rst_l]
  port :que_b0_index3_en => [:b0_collapse_fifo_ent3, :en]
  port :clk => [:b0_collapse_fifo_ent3, :clk]
  port [:b0_collapse_fifo_ent3, :q] => :b0_collapse_fifo_ent3_q

  instance :b0_collapse_fifo_ent4, DffrleNs215, SIZE: 8
  port :b0_collapse_fifo_ent4_din => [:b0_collapse_fifo_ent4, :din]
  port :rst_l => [:b0_collapse_fifo_ent4, :rst_l]
  port :que_b0_index4_en => [:b0_collapse_fifo_ent4, :en]
  port :clk => [:b0_collapse_fifo_ent4, :clk]
  port [:b0_collapse_fifo_ent4, :q] => :b0_collapse_fifo_ent4_q

  instance :b0_collapse_fifo_ent5, DffrleNs215, SIZE: 8
  port :b0_collapse_fifo_ent5_din => [:b0_collapse_fifo_ent5, :din]
  port :rst_l => [:b0_collapse_fifo_ent5, :rst_l]
  port :que_b0_index5_en => [:b0_collapse_fifo_ent5, :en]
  port :clk => [:b0_collapse_fifo_ent5, :clk]
  port [:b0_collapse_fifo_ent5, :q] => :b0_collapse_fifo_ent5_q

  instance :b0_collapse_fifo_ent6, DffrleNs215, SIZE: 8
  port :b0_collapse_fifo_ent6_din => [:b0_collapse_fifo_ent6, :din]
  port :rst_l => [:b0_collapse_fifo_ent6, :rst_l]
  port :que_b0_index6_en => [:b0_collapse_fifo_ent6, :en]
  port :clk => [:b0_collapse_fifo_ent6, :clk]
  port [:b0_collapse_fifo_ent6, :q] => :b0_collapse_fifo_ent6_q

  instance :b0_collapse_fifo_ent7, DffrleNs215, SIZE: 8
  port :b0_collapse_fifo_ent7_din => [:b0_collapse_fifo_ent7, :din]
  port :rst_l => [:b0_collapse_fifo_ent7, :rst_l]
  port :que_b0_index7_en => [:b0_collapse_fifo_ent7, :en]
  port :clk => [:b0_collapse_fifo_ent7, :clk]
  port [:b0_collapse_fifo_ent7, :q] => :b0_collapse_fifo_ent7_q

  instance :ff_rd_index0_en, DffNs24, SIZE: 2
  port :ff_rd_index0_en_din => [:ff_rd_index0_en, :din]
  port :clk => [:ff_rd_index0_en, :clk]
  port [:ff_rd_index0_en, :q] => :ff_rd_index0_en_q

  instance :ff_rd_index3_en, DffNs200, SIZE: 3
  port :ff_rd_index3_en_din => [:ff_rd_index3_en, :din]
  port :clk => [:ff_rd_index3_en, :clk]
  port [:ff_rd_index3_en, :q] => :ff_rd_index3_en_q

  instance :ff_rd_index6_en, DffNs24, SIZE: 2
  port :ff_rd_index6_en_din => [:ff_rd_index6_en, :din]
  port :clk => [:ff_rd_index6_en, :clk]
  port [:ff_rd_index6_en, :q] => :ff_rd_index6_en_q

  instance :ff_wr_index_en, DffNs, SIZE: 1
  port :que_b0_wr_picked => [:ff_wr_index_en, :din]
  port :clk => [:ff_wr_index_en, :clk]
  port [:ff_wr_index_en, :q] => :que_b0_wr_picked_d1

  instance :wr_ras_picked_d2, DffNs24, SIZE: 2
  port :wr_ras_picked_d2_din => [:wr_ras_picked_d2, :din]
  port :clk => [:wr_ras_picked_d2, :clk]
  port [:wr_ras_picked_d2, :q] => :wr_ras_picked_d2_q

  instance :b0_wr_collapse_fifo_ent0_val, DffrleNs28, SIZE: 1
  port :que_b0_wr_index0_val_in => [:b0_wr_collapse_fifo_ent0_val, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent0_val, :rst_l]
  port :que_b0_wr_index0_en => [:b0_wr_collapse_fifo_ent0_val, :en]
  port :clk => [:b0_wr_collapse_fifo_ent0_val, :clk]
  port [:b0_wr_collapse_fifo_ent0_val, :q] => :b0_wr_collapse_fifo_ent0_val_q

  instance :b0_wr_collapse_fifo_ent1_val, DffrleNs28, SIZE: 1
  port :que_b0_wr_index1_val_in => [:b0_wr_collapse_fifo_ent1_val, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent1_val, :rst_l]
  port :que_b0_wr_index1_en => [:b0_wr_collapse_fifo_ent1_val, :en]
  port :clk => [:b0_wr_collapse_fifo_ent1_val, :clk]
  port [:b0_wr_collapse_fifo_ent1_val, :q] => :b0_wr_collapse_fifo_ent1_val_q

  instance :b0_wr_collapse_fifo_ent2_val, DffrleNs28, SIZE: 1
  port :que_b0_wr_index2_val_in => [:b0_wr_collapse_fifo_ent2_val, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent2_val, :rst_l]
  port :que_b0_wr_index2_en => [:b0_wr_collapse_fifo_ent2_val, :en]
  port :clk => [:b0_wr_collapse_fifo_ent2_val, :clk]
  port [:b0_wr_collapse_fifo_ent2_val, :q] => :b0_wr_collapse_fifo_ent2_val_q

  instance :b0_wr_collapse_fifo_ent3_val, DffrleNs28, SIZE: 1
  port :que_b0_wr_index3_val_in => [:b0_wr_collapse_fifo_ent3_val, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent3_val, :rst_l]
  port :que_b0_wr_index3_en => [:b0_wr_collapse_fifo_ent3_val, :en]
  port :clk => [:b0_wr_collapse_fifo_ent3_val, :clk]
  port [:b0_wr_collapse_fifo_ent3_val, :q] => :b0_wr_collapse_fifo_ent3_val_q

  instance :b0_wr_collapse_fifo_ent4_val, DffrleNs28, SIZE: 1
  port :que_b0_wr_index4_val_in => [:b0_wr_collapse_fifo_ent4_val, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent4_val, :rst_l]
  port :que_b0_wr_index4_en => [:b0_wr_collapse_fifo_ent4_val, :en]
  port :clk => [:b0_wr_collapse_fifo_ent4_val, :clk]
  port [:b0_wr_collapse_fifo_ent4_val, :q] => :b0_wr_collapse_fifo_ent4_val_q

  instance :b0_wr_collapse_fifo_ent5_val, DffrleNs28, SIZE: 1
  port :que_b0_wr_index5_val_in => [:b0_wr_collapse_fifo_ent5_val, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent5_val, :rst_l]
  port :que_b0_wr_index5_en => [:b0_wr_collapse_fifo_ent5_val, :en]
  port :clk => [:b0_wr_collapse_fifo_ent5_val, :clk]
  port [:b0_wr_collapse_fifo_ent5_val, :q] => :b0_wr_collapse_fifo_ent5_val_q

  instance :b0_wr_collapse_fifo_ent6_val, DffrleNs28, SIZE: 1
  port :que_b0_wr_index6_val_in => [:b0_wr_collapse_fifo_ent6_val, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent6_val, :rst_l]
  port :que_b0_wr_index6_en => [:b0_wr_collapse_fifo_ent6_val, :en]
  port :clk => [:b0_wr_collapse_fifo_ent6_val, :clk]
  port [:b0_wr_collapse_fifo_ent6_val, :q] => :b0_wr_collapse_fifo_ent6_val_q

  instance :b0_wr_collapse_fifo_ent7_val, DffrleNs28, SIZE: 1
  port :que_b0_wr_index7_val_in => [:b0_wr_collapse_fifo_ent7_val, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent7_val, :rst_l]
  port :que_b0_wr_index7_en => [:b0_wr_collapse_fifo_ent7_val, :en]
  port :clk => [:b0_wr_collapse_fifo_ent7_val, :clk]
  port [:b0_wr_collapse_fifo_ent7_val, :q] => :b0_wr_collapse_fifo_ent7_val_q

  instance :b0_wr_collapse_fifo_ent0, DffrleNs215, SIZE: 8
  port :que_b0_wr_index => [:b0_wr_collapse_fifo_ent0, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent0, :rst_l]
  port :que_b0_wr_index0_en => [:b0_wr_collapse_fifo_ent0, :en]
  port :clk => [:b0_wr_collapse_fifo_ent0, :clk]
  port [:b0_wr_collapse_fifo_ent0, :q] => :b0_wr_collapse_fifo_ent0_q

  instance :b0_wr_collapse_fifo_ent1, DffrleNs215, SIZE: 8
  port :b0_wr_collapse_fifo_ent1_din => [:b0_wr_collapse_fifo_ent1, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent1, :rst_l]
  port :que_b0_wr_index1_en => [:b0_wr_collapse_fifo_ent1, :en]
  port :clk => [:b0_wr_collapse_fifo_ent1, :clk]
  port [:b0_wr_collapse_fifo_ent1, :q] => :b0_wr_collapse_fifo_ent1_q

  instance :b0_wr_collapse_fifo_ent2, DffrleNs215, SIZE: 8
  port :b0_wr_collapse_fifo_ent2_din => [:b0_wr_collapse_fifo_ent2, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent2, :rst_l]
  port :que_b0_wr_index2_en => [:b0_wr_collapse_fifo_ent2, :en]
  port :clk => [:b0_wr_collapse_fifo_ent2, :clk]
  port [:b0_wr_collapse_fifo_ent2, :q] => :b0_wr_collapse_fifo_ent2_q

  instance :b0_wr_collapse_fifo_ent3, DffrleNs215, SIZE: 8
  port :b0_wr_collapse_fifo_ent3_din => [:b0_wr_collapse_fifo_ent3, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent3, :rst_l]
  port :que_b0_wr_index3_en => [:b0_wr_collapse_fifo_ent3, :en]
  port :clk => [:b0_wr_collapse_fifo_ent3, :clk]
  port [:b0_wr_collapse_fifo_ent3, :q] => :b0_wr_collapse_fifo_ent3_q

  instance :b0_wr_collapse_fifo_ent4, DffrleNs215, SIZE: 8
  port :b0_wr_collapse_fifo_ent4_din => [:b0_wr_collapse_fifo_ent4, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent4, :rst_l]
  port :que_b0_wr_index4_en => [:b0_wr_collapse_fifo_ent4, :en]
  port :clk => [:b0_wr_collapse_fifo_ent4, :clk]
  port [:b0_wr_collapse_fifo_ent4, :q] => :b0_wr_collapse_fifo_ent4_q

  instance :b0_wr_collapse_fifo_ent5, DffrleNs215, SIZE: 8
  port :b0_wr_collapse_fifo_ent5_din => [:b0_wr_collapse_fifo_ent5, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent5, :rst_l]
  port :que_b0_wr_index5_en => [:b0_wr_collapse_fifo_ent5, :en]
  port :clk => [:b0_wr_collapse_fifo_ent5, :clk]
  port [:b0_wr_collapse_fifo_ent5, :q] => :b0_wr_collapse_fifo_ent5_q

  instance :b0_wr_collapse_fifo_ent6, DffrleNs215, SIZE: 8
  port :b0_wr_collapse_fifo_ent6_din => [:b0_wr_collapse_fifo_ent6, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent6, :rst_l]
  port :que_b0_wr_index6_en => [:b0_wr_collapse_fifo_ent6, :en]
  port :clk => [:b0_wr_collapse_fifo_ent6, :clk]
  port [:b0_wr_collapse_fifo_ent6, :q] => :b0_wr_collapse_fifo_ent6_q

  instance :b0_wr_collapse_fifo_ent7, DffrleNs215, SIZE: 8
  port :b0_wr_collapse_fifo_ent7_din => [:b0_wr_collapse_fifo_ent7, :din]
  port :rst_l => [:b0_wr_collapse_fifo_ent7, :rst_l]
  port :que_b0_wr_index7_en => [:b0_wr_collapse_fifo_ent7, :en]
  port :clk => [:b0_wr_collapse_fifo_ent7, :clk]
  port [:b0_wr_collapse_fifo_ent7, :q] => :b0_wr_collapse_fifo_ent7_q

  instance :ff_wr_index0_en, DffNs24, SIZE: 2
  port :ff_wr_index0_en_din => [:ff_wr_index0_en, :din]
  port :clk => [:ff_wr_index0_en, :clk]
  port [:ff_wr_index0_en, :q] => :ff_wr_index0_en_q

  instance :ff_wr_index3_en, DffNs200, SIZE: 3
  port :ff_wr_index3_en_din => [:ff_wr_index3_en, :din]
  port :clk => [:ff_wr_index3_en, :clk]
  port [:ff_wr_index3_en, :q] => :ff_wr_index3_en_q

  instance :ff_wr_index6_en, DffNs24, SIZE: 2
  port :ff_wr_index6_en_din => [:ff_wr_index6_en, :din]
  port :clk => [:ff_wr_index6_en, :clk]
  port [:ff_wr_index6_en, :q] => :ff_wr_index6_en_q

  instance :ff_rd_indx0_val, DffNs202, SIZE: 24
  port :ff_rd_indx0_val_din => [:ff_rd_indx0_val, :din]
  port :clk => [:ff_rd_indx0_val, :clk]
  port [:ff_rd_indx0_val, :q] => :ff_rd_indx0_val_q

  instance :ff_rd_indx3_val, DffNs202, SIZE: 24
  port :ff_rd_indx3_val_din => [:ff_rd_indx3_val, :din]
  port :clk => [:ff_rd_indx3_val, :clk]
  port [:ff_rd_indx3_val, :q] => :ff_rd_indx3_val_q

  instance :ff_rd_indx6_val, DffNs232, SIZE: 16
  port :ff_rd_indx6_val_din => [:ff_rd_indx6_val, :din]
  port :clk => [:ff_rd_indx6_val, :clk]
  port [:ff_rd_indx6_val, :q] => :ff_rd_indx6_val_q

  instance :ff_wr_indx0_val, DffNs202, SIZE: 24
  port :ff_wr_indx0_val_din => [:ff_wr_indx0_val, :din]
  port :clk => [:ff_wr_indx0_val, :clk]
  port [:ff_wr_indx0_val, :q] => :ff_wr_indx0_val_q

  instance :ff_wr_indx3_val, DffNs202, SIZE: 24
  port :ff_wr_indx3_val_din => [:ff_wr_indx3_val, :din]
  port :clk => [:ff_wr_indx3_val, :clk]
  port [:ff_wr_indx3_val, :q] => :ff_wr_indx3_val_q

  instance :ff_wr_indx6_val, DffNs232, SIZE: 16
  port :ff_wr_indx6_val_din => [:ff_wr_indx6_val, :din]
  port :clk => [:ff_wr_indx6_val, :clk]
  port [:ff_wr_indx6_val, :q] => :ff_wr_indx6_val_q

  instance :ff_dbginit, DffNs, SIZE: 1
  port :dram_dbginit_l => [:ff_dbginit, :din]
  port :clk => [:ff_dbginit, :clk]
  port [:ff_dbginit, :q] => :que_dbginit_l

  instance :ff_prev_picked0, DffrleNs28, SIZE: 1
  port :que_prev_picked0_in => [:ff_prev_picked0, :din]
  port :que_arb_reset_l => [:ff_prev_picked0, :rst_l]
  port :que_prev_picked0_en => [:ff_prev_picked0, :en]
  port :clk => [:ff_prev_picked0, :clk]
  port [:ff_prev_picked0, :q] => :que_prev_picked0

  instance :ff_prev_picked1, DffrleNs28, SIZE: 1
  port :que_prev_picked1_in => [:ff_prev_picked1, :din]
  port :que_arb_reset_l => [:ff_prev_picked1, :rst_l]
  port :que_prev_picked1_en => [:ff_prev_picked1, :en]
  port :clk => [:ff_prev_picked1, :clk]
  port [:ff_prev_picked1, :q] => :que_prev_picked1

  instance :ff_prev_picked2, DffrleNs28, SIZE: 1
  port :que_prev_picked2_in => [:ff_prev_picked2, :din]
  port :que_arb_reset_l => [:ff_prev_picked2, :rst_l]
  port :que_prev_picked2_en => [:ff_prev_picked2, :en]
  port :clk => [:ff_prev_picked2, :clk]
  port [:ff_prev_picked2, :q] => :que_prev_picked2

  instance :ff_prev_picked3, DffrleNs28, SIZE: 1
  port :que_prev_picked3_in => [:ff_prev_picked3, :din]
  port :que_arb_reset_l => [:ff_prev_picked3, :rst_l]
  port :que_prev_picked3_en => [:ff_prev_picked3, :en]
  port :clk => [:ff_prev_picked3, :clk]
  port [:ff_prev_picked3, :q] => :que_prev_picked3

  instance :ff_prev_picked4, DffrleNs28, SIZE: 1
  port :que_prev_picked4_in => [:ff_prev_picked4, :din]
  port :que_arb_reset_l => [:ff_prev_picked4, :rst_l]
  port :que_prev_picked4_en => [:ff_prev_picked4, :en]
  port :clk => [:ff_prev_picked4, :clk]
  port [:ff_prev_picked4, :q] => :que_prev_picked4

  instance :ff_prev_picked5, DffrleNs28, SIZE: 1
  port :que_prev_picked5_in => [:ff_prev_picked5, :din]
  port :que_arb_reset_l => [:ff_prev_picked5, :rst_l]
  port :que_prev_picked5_en => [:ff_prev_picked5, :en]
  port :clk => [:ff_prev_picked5, :clk]
  port [:ff_prev_picked5, :q] => :que_prev_picked5

  instance :ff_prev_picked6, DffrleNs28, SIZE: 1
  port :que_prev_picked6_in => [:ff_prev_picked6, :din]
  port :que_arb_reset_l => [:ff_prev_picked6, :rst_l]
  port :que_prev_picked6_en => [:ff_prev_picked6, :en]
  port :clk => [:ff_prev_picked6, :clk]
  port [:ff_prev_picked6, :q] => :que_prev_picked6

  instance :ff_prev_picked7, DffrleNs28, SIZE: 1
  port :que_prev_picked7_in => [:ff_prev_picked7, :din]
  port :que_arb_reset_l => [:ff_prev_picked7, :rst_l]
  port :que_prev_picked7_en => [:ff_prev_picked7, :en]
  port :clk => [:ff_prev_picked7, :clk]
  port [:ff_prev_picked7, :q] => :que_prev_picked7

  instance :ff_rrd_cnt, DffrlNs, SIZE: 4
  port :rrd_cnt_next => [:ff_rrd_cnt, :din]
  port :clk => [:ff_rrd_cnt, :clk]
  port :rst_l => [:ff_rrd_cnt, :rst_l]
  port [:ff_rrd_cnt, :q] => :ff_rrd_cnt_q

  instance :ff_rtw_cnt, DffrlNs, SIZE: 4
  port :rtw_cnt_next => [:ff_rtw_cnt, :din]
  port :clk => [:ff_rtw_cnt, :clk]
  port :rst_l => [:ff_rtw_cnt, :rst_l]
  port [:ff_rtw_cnt, :q] => :ff_rtw_cnt_q

  instance :ff_wtr_cnt, DffrlNs, SIZE: 4
  port :wtr_cnt_next => [:ff_wtr_cnt, :din]
  port :clk => [:ff_wtr_cnt, :clk]
  port :rst_l => [:ff_wtr_cnt, :rst_l]
  port [:ff_wtr_cnt, :q] => :ff_wtr_cnt_q

  instance :ff_rtr_cnt, DffrlNs20, SIZE: 1
  port :rtr_cnt_next => [:ff_rtr_cnt, :din]
  port :clk => [:ff_rtr_cnt, :clk]
  port :rst_l => [:ff_rtr_cnt, :rst_l]
  port [:ff_rtr_cnt, :q] => :rtr_cnt

  instance :ff_wtw_cnt, DffrlNs20, SIZE: 1
  port :wtw_cnt_next => [:ff_wtw_cnt, :din]
  port :clk => [:ff_wtw_cnt, :clk]
  port :rst_l => [:ff_wtw_cnt, :rst_l]
  port [:ff_wtw_cnt, :q] => :wtw_cnt

  instance :ff_rfc_cnt, DffrlNs187, SIZE: 7
  port :rfc_cnt_next => [:ff_rfc_cnt, :din]
  port :clk => [:ff_rfc_cnt, :clk]
  port :rst_l => [:ff_rfc_cnt, :rst_l]
  port [:ff_rfc_cnt, :q] => :ff_rfc_cnt_q

  instance :ff_b0_rcd_cnt, DffrlNs, SIZE: 4
  port :b0_rcd_cnt_next => [:ff_b0_rcd_cnt, :din]
  port :clk => [:ff_b0_rcd_cnt, :clk]
  port :rst_l => [:ff_b0_rcd_cnt, :rst_l]
  port [:ff_b0_rcd_cnt, :q] => :ff_b0_rcd_cnt_q

  instance :ff_b0_rc_cnt, DffrlNs188, SIZE: 5
  port :b0_rc_cnt_next => [:ff_b0_rc_cnt, :din]
  port :clk => [:ff_b0_rc_cnt, :clk]
  port :rst_l => [:ff_b0_rc_cnt, :rst_l]
  port [:ff_b0_rc_cnt, :q] => :ff_b0_rc_cnt_q

  instance :ff_b0_dal_cnt, DffrlNs, SIZE: 4
  port :b0_dal_cnt_next => [:ff_b0_dal_cnt, :din]
  port :clk => [:ff_b0_dal_cnt, :clk]
  port :rst_l => [:ff_b0_dal_cnt, :rst_l]
  port [:ff_b0_dal_cnt, :q] => :ff_b0_dal_cnt_q

  instance :ff_b1_rcd_cnt, DffrlNs, SIZE: 4
  port :b1_rcd_cnt_next => [:ff_b1_rcd_cnt, :din]
  port :clk => [:ff_b1_rcd_cnt, :clk]
  port :rst_l => [:ff_b1_rcd_cnt, :rst_l]
  port [:ff_b1_rcd_cnt, :q] => :ff_b1_rcd_cnt_q

  instance :ff_b1_rc_cnt, DffrlNs188, SIZE: 5
  port :b1_rc_cnt_next => [:ff_b1_rc_cnt, :din]
  port :clk => [:ff_b1_rc_cnt, :clk]
  port :rst_l => [:ff_b1_rc_cnt, :rst_l]
  port [:ff_b1_rc_cnt, :q] => :ff_b1_rc_cnt_q

  instance :ff_b1_dal_cnt, DffrlNs, SIZE: 4
  port :b1_dal_cnt_next => [:ff_b1_dal_cnt, :din]
  port :clk => [:ff_b1_dal_cnt, :clk]
  port :rst_l => [:ff_b1_dal_cnt, :rst_l]
  port [:ff_b1_dal_cnt, :q] => :ff_b1_dal_cnt_q

  instance :ff_b2_rcd_cnt, DffrlNs, SIZE: 4
  port :b2_rcd_cnt_next => [:ff_b2_rcd_cnt, :din]
  port :clk => [:ff_b2_rcd_cnt, :clk]
  port :rst_l => [:ff_b2_rcd_cnt, :rst_l]
  port [:ff_b2_rcd_cnt, :q] => :ff_b2_rcd_cnt_q

  instance :ff_b2_rc_cnt, DffrlNs188, SIZE: 5
  port :b2_rc_cnt_next => [:ff_b2_rc_cnt, :din]
  port :clk => [:ff_b2_rc_cnt, :clk]
  port :rst_l => [:ff_b2_rc_cnt, :rst_l]
  port [:ff_b2_rc_cnt, :q] => :ff_b2_rc_cnt_q

  instance :ff_b2_dal_cnt, DffrlNs, SIZE: 4
  port :b2_dal_cnt_next => [:ff_b2_dal_cnt, :din]
  port :clk => [:ff_b2_dal_cnt, :clk]
  port :rst_l => [:ff_b2_dal_cnt, :rst_l]
  port [:ff_b2_dal_cnt, :q] => :ff_b2_dal_cnt_q

  instance :ff_b3_rcd_cnt, DffrlNs, SIZE: 4
  port :b3_rcd_cnt_next => [:ff_b3_rcd_cnt, :din]
  port :clk => [:ff_b3_rcd_cnt, :clk]
  port :rst_l => [:ff_b3_rcd_cnt, :rst_l]
  port [:ff_b3_rcd_cnt, :q] => :ff_b3_rcd_cnt_q

  instance :ff_b3_rc_cnt, DffrlNs188, SIZE: 5
  port :b3_rc_cnt_next => [:ff_b3_rc_cnt, :din]
  port :clk => [:ff_b3_rc_cnt, :clk]
  port :rst_l => [:ff_b3_rc_cnt, :rst_l]
  port [:ff_b3_rc_cnt, :q] => :ff_b3_rc_cnt_q

  instance :ff_b3_dal_cnt, DffrlNs, SIZE: 4
  port :b3_dal_cnt_next => [:ff_b3_dal_cnt, :din]
  port :clk => [:ff_b3_dal_cnt, :clk]
  port :rst_l => [:ff_b3_dal_cnt, :rst_l]
  port [:ff_b3_dal_cnt, :q] => :ff_b3_dal_cnt_q

  instance :ff_b4_rcd_cnt, DffrlNs, SIZE: 4
  port :b4_rcd_cnt_next => [:ff_b4_rcd_cnt, :din]
  port :clk => [:ff_b4_rcd_cnt, :clk]
  port :rst_l => [:ff_b4_rcd_cnt, :rst_l]
  port [:ff_b4_rcd_cnt, :q] => :ff_b4_rcd_cnt_q

  instance :ff_b4_rc_cnt, DffrlNs188, SIZE: 5
  port :b4_rc_cnt_next => [:ff_b4_rc_cnt, :din]
  port :clk => [:ff_b4_rc_cnt, :clk]
  port :rst_l => [:ff_b4_rc_cnt, :rst_l]
  port [:ff_b4_rc_cnt, :q] => :ff_b4_rc_cnt_q

  instance :ff_b4_dal_cnt, DffrlNs, SIZE: 4
  port :b4_dal_cnt_next => [:ff_b4_dal_cnt, :din]
  port :clk => [:ff_b4_dal_cnt, :clk]
  port :rst_l => [:ff_b4_dal_cnt, :rst_l]
  port [:ff_b4_dal_cnt, :q] => :ff_b4_dal_cnt_q

  instance :ff_b5_rcd_cnt, DffrlNs, SIZE: 4
  port :b5_rcd_cnt_next => [:ff_b5_rcd_cnt, :din]
  port :clk => [:ff_b5_rcd_cnt, :clk]
  port :rst_l => [:ff_b5_rcd_cnt, :rst_l]
  port [:ff_b5_rcd_cnt, :q] => :ff_b5_rcd_cnt_q

  instance :ff_b5_rc_cnt, DffrlNs188, SIZE: 5
  port :b5_rc_cnt_next => [:ff_b5_rc_cnt, :din]
  port :clk => [:ff_b5_rc_cnt, :clk]
  port :rst_l => [:ff_b5_rc_cnt, :rst_l]
  port [:ff_b5_rc_cnt, :q] => :ff_b5_rc_cnt_q

  instance :ff_b5_dal_cnt, DffrlNs, SIZE: 4
  port :b5_dal_cnt_next => [:ff_b5_dal_cnt, :din]
  port :clk => [:ff_b5_dal_cnt, :clk]
  port :rst_l => [:ff_b5_dal_cnt, :rst_l]
  port [:ff_b5_dal_cnt, :q] => :ff_b5_dal_cnt_q

  instance :ff_b6_rcd_cnt, DffrlNs, SIZE: 4
  port :b6_rcd_cnt_next => [:ff_b6_rcd_cnt, :din]
  port :clk => [:ff_b6_rcd_cnt, :clk]
  port :rst_l => [:ff_b6_rcd_cnt, :rst_l]
  port [:ff_b6_rcd_cnt, :q] => :ff_b6_rcd_cnt_q

  instance :ff_b6_rc_cnt, DffrlNs188, SIZE: 5
  port :b6_rc_cnt_next => [:ff_b6_rc_cnt, :din]
  port :clk => [:ff_b6_rc_cnt, :clk]
  port :rst_l => [:ff_b6_rc_cnt, :rst_l]
  port [:ff_b6_rc_cnt, :q] => :ff_b6_rc_cnt_q

  instance :ff_b6_dal_cnt, DffrlNs, SIZE: 4
  port :b6_dal_cnt_next => [:ff_b6_dal_cnt, :din]
  port :clk => [:ff_b6_dal_cnt, :clk]
  port :rst_l => [:ff_b6_dal_cnt, :rst_l]
  port [:ff_b6_dal_cnt, :q] => :ff_b6_dal_cnt_q

  instance :ff_b7_rcd_cnt, DffrlNs, SIZE: 4
  port :b7_rcd_cnt_next => [:ff_b7_rcd_cnt, :din]
  port :clk => [:ff_b7_rcd_cnt, :clk]
  port :rst_l => [:ff_b7_rcd_cnt, :rst_l]
  port [:ff_b7_rcd_cnt, :q] => :ff_b7_rcd_cnt_q

  instance :ff_b7_rc_cnt, DffrlNs188, SIZE: 5
  port :b7_rc_cnt_next => [:ff_b7_rc_cnt, :din]
  port :clk => [:ff_b7_rc_cnt, :clk]
  port :rst_l => [:ff_b7_rc_cnt, :rst_l]
  port [:ff_b7_rc_cnt, :q] => :ff_b7_rc_cnt_q

  instance :ff_b7_dal_cnt, DffrlNs, SIZE: 4
  port :b7_dal_cnt_next => [:ff_b7_dal_cnt, :din]
  port :clk => [:ff_b7_dal_cnt, :clk]
  port :rst_l => [:ff_b7_dal_cnt, :rst_l]
  port [:ff_b7_dal_cnt, :q] => :ff_b7_dal_cnt_q

  instance :ff_prev_ras_bank_picked, DffrleNs215, SIZE: 8
  port :que_ras_picked => [:ff_prev_ras_bank_picked, :din]
  port :que_arb_reset_l => [:ff_prev_ras_bank_picked, :rst_l]
  port :que_ras_bank_picked_en => [:ff_prev_ras_bank_picked, :en]
  port :clk => [:ff_prev_ras_bank_picked, :clk]
  port [:ff_prev_ras_bank_picked, :q] => :ff_prev_ras_bank_picked_q

  instance :ff_prev_cas_bank_picked, DffrleNs215, SIZE: 8
  port :ff_prev_cas_bank_picked_din => [:ff_prev_cas_bank_picked, :din]
  port :que_arb_reset_l => [:ff_prev_cas_bank_picked, :rst_l]
  port :que_cas_picked => [:ff_prev_cas_bank_picked, :en]
  port :clk => [:ff_prev_cas_bank_picked, :clk]
  port [:ff_prev_cas_bank_picked, :q] => :ff_prev_cas_bank_picked_q

  instance :ff_cas0_cnt, DffrlNs209, SIZE: 8
  port :b0_cas_cnt_in => [:ff_cas0_cnt, :din]
  port :clk => [:ff_cas0_cnt, :clk]
  port :ff_cas0_cnt_rst_l => [:ff_cas0_cnt, :rst_l]
  port [:ff_cas0_cnt, :q] => :ff_cas0_cnt_q

  instance :ff_cas1_cnt, DffrlNs209, SIZE: 8
  port :b1_cas_cnt_in => [:ff_cas1_cnt, :din]
  port :clk => [:ff_cas1_cnt, :clk]
  port :ff_cas1_cnt_rst_l => [:ff_cas1_cnt, :rst_l]
  port [:ff_cas1_cnt, :q] => :ff_cas1_cnt_q

  instance :ff_cas2_cnt, DffrlNs209, SIZE: 8
  port :b2_cas_cnt_in => [:ff_cas2_cnt, :din]
  port :clk => [:ff_cas2_cnt, :clk]
  port :ff_cas2_cnt_rst_l => [:ff_cas2_cnt, :rst_l]
  port [:ff_cas2_cnt, :q] => :ff_cas2_cnt_q

  instance :ff_cas3_cnt, DffrlNs209, SIZE: 8
  port :b3_cas_cnt_in => [:ff_cas3_cnt, :din]
  port :clk => [:ff_cas3_cnt, :clk]
  port :ff_cas3_cnt_rst_l => [:ff_cas3_cnt, :rst_l]
  port [:ff_cas3_cnt, :q] => :ff_cas3_cnt_q

  instance :ff_cas4_cnt, DffrlNs209, SIZE: 8
  port :b4_cas_cnt_in => [:ff_cas4_cnt, :din]
  port :clk => [:ff_cas4_cnt, :clk]
  port :ff_cas4_cnt_rst_l => [:ff_cas4_cnt, :rst_l]
  port [:ff_cas4_cnt, :q] => :ff_cas4_cnt_q

  instance :ff_cas5_cnt, DffrlNs209, SIZE: 8
  port :b5_cas_cnt_in => [:ff_cas5_cnt, :din]
  port :clk => [:ff_cas5_cnt, :clk]
  port :ff_cas5_cnt_rst_l => [:ff_cas5_cnt, :rst_l]
  port [:ff_cas5_cnt, :q] => :ff_cas5_cnt_q

  instance :ff_cas6_cnt, DffrlNs209, SIZE: 8
  port :b6_cas_cnt_in => [:ff_cas6_cnt, :din]
  port :clk => [:ff_cas6_cnt, :clk]
  port :ff_cas6_cnt_rst_l => [:ff_cas6_cnt, :rst_l]
  port [:ff_cas6_cnt, :q] => :ff_cas6_cnt_q

  instance :ff_cas7_cnt, DffrlNs209, SIZE: 8
  port :b7_cas_cnt_in => [:ff_cas7_cnt, :din]
  port :clk => [:ff_cas7_cnt, :clk]
  port :ff_cas7_cnt_rst_l => [:ff_cas7_cnt, :rst_l]
  port [:ff_cas7_cnt, :q] => :ff_cas7_cnt_q

  instance :ff_rank_picked, DffrleNs28, SIZE: 1
  port :que_mux_rank_adr_d1 => [:ff_rank_picked, :din]
  port :rst_l => [:ff_rank_picked, :rst_l]
  port :que_phy_bank_picked_en => [:ff_rank_picked, :en]
  port :clk => [:ff_rank_picked, :clk]
  port [:ff_rank_picked, :q] => :que_rank_picked

  instance :ff_rank_cmd_picked, DffrleNs28, SIZE: 1
  port :que_mux_write_en => [:ff_rank_cmd_picked, :din]
  port :rst_l => [:ff_rank_cmd_picked, :rst_l]
  port :que_phy_bank_picked_en => [:ff_rank_cmd_picked, :en]
  port :clk => [:ff_rank_cmd_picked, :clk]
  port [:ff_rank_cmd_picked, :q] => :que_phy_bank_cmd_picked

  instance :ff_phy_bank_bubble, DffrleNs28, SIZE: 1
  port :ff_phy_bank_bubble_din => [:ff_phy_bank_bubble, :din]
  port :ff_phy_bank_bubble_rst_l => [:ff_phy_bank_bubble, :rst_l]
  port :que_phy_bank_picked_en => [:ff_phy_bank_bubble, :en]
  port :clk => [:ff_phy_bank_bubble, :clk]
  port [:ff_phy_bank_bubble, :q] => :que_phy_bank_wait

  instance :ff_cs_picked, DffrleNs28, SIZE: 1
  port :que_mux_stack_adr_d1 => [:ff_cs_picked, :din]
  port :rst_l => [:ff_cs_picked, :rst_l]
  port :que_phy_bank_picked_en => [:ff_cs_picked, :en]
  port :clk => [:ff_cs_picked, :clk]
  port [:ff_cs_picked, :q] => :que_cs_picked

  instance :ff_wr_starve_cnt, DffrlNs234, SIZE: 6
  port :que_wr_starve_cnt_in => [:ff_wr_starve_cnt, :din]
  port :clk => [:ff_wr_starve_cnt, :clk]
  port :que_wr_starve_cnt_rst_l => [:ff_wr_starve_cnt, :rst_l]
  port [:ff_wr_starve_cnt, :q] => :ff_wr_starve_cnt_q

  instance :ff_pick_wr_first, DffrleNs28, SIZE: 1
  port :que_pick_wr_first_in => [:ff_pick_wr_first, :din]
  port :que_pick_wr_first_rst_l => [:ff_pick_wr_first, :rst_l]
  port :que_pick_wr_first_in => [:ff_pick_wr_first, :en]
  port :clk => [:ff_pick_wr_first, :clk]
  port [:ff_pick_wr_first, :q] => :que_pick_wr_first

  instance :ff_scrb_wr_vld_d1, DffNs, SIZE: 1
  port :que_scrb_write_valid => [:ff_scrb_wr_vld_d1, :din]
  port :clk => [:ff_scrb_wr_vld_d1, :clk]
  port [:ff_scrb_wr_vld_d1, :q] => :que_scrb_write_valid_d1

  instance :ff_scrb_addr, DffrleNs459, SIZE: 33
  port :que_scrb_addr_p1 => [:ff_scrb_addr, :din]
  port :rst_l => [:ff_scrb_addr, :rst_l]
  port :que_scrb_addr_en => [:ff_scrb_addr, :en]
  port :clk => [:ff_scrb_addr, :clk]
  port [:ff_scrb_addr, :q] => :ff_scrb_addr_q

  instance :scrub_addr_gen, DramAddrGen
  port [:scrub_addr_gen, :addr_err] => :scrub_addr_gen_addr_err
  port [:scrub_addr_gen, :rank_adr] => :scrub_addr_gen_rank_adr
  port [:scrub_addr_gen, :stack_adr] => :scrub_addr_gen_stack_adr
  port [:scrub_addr_gen, :bank_adr] => :scrub_addr_gen_bank_adr
  port [:scrub_addr_gen, :ras_adr] => :scrub_addr_gen_ras_adr
  port [:scrub_addr_gen, :cas_adr] => :scrub_addr_gen_cas_adr
  port [:scrub_addr_gen, :addr_parity] => :scrub_addr_gen_addr_parity
  port :scrub_addr_gen_addr_in => [:scrub_addr_gen, :addr_in]
  port :config_reg => [:scrub_addr_gen, :config_reg]
  port :two_channel_mode => [:scrub_addr_gen, :two_channel_mode]
  port :que_rank1_present => [:scrub_addr_gen, :rank1_present]
  port :que_eight_bank_mode => [:scrub_addr_gen, :eight_bank_mode]

  instance :scrub_addr_gen_lo, DramAddrGenLo
  port [:scrub_addr_gen_lo, :addr_err] => :scrub_addr_gen_lo_addr_err
  port [:scrub_addr_gen_lo, :rank_adr] => :scrub_addr_gen_lo_rank_adr
  port [:scrub_addr_gen_lo, :stack_adr] => :scrub_addr_gen_lo_stack_adr
  port [:scrub_addr_gen_lo, :bank_adr] => :scrub_addr_gen_lo_bank_adr
  port [:scrub_addr_gen_lo, :ras_adr] => :scrub_addr_gen_lo_ras_adr
  port [:scrub_addr_gen_lo, :cas_adr] => :scrub_addr_gen_lo_cas_adr
  port [:scrub_addr_gen_lo, :addr_parity] => :scrub_addr_gen_lo_addr_parity
  port :scrub_addr_gen_lo_addr_in => [:scrub_addr_gen_lo, :addr_in]
  port :config_reg => [:scrub_addr_gen_lo, :config_reg]
  port :que_rank1_present => [:scrub_addr_gen_lo, :rank1_present]
  port :two_channel_mode => [:scrub_addr_gen_lo, :two_channel_mode]
  port :que_eight_bank_mode => [:scrub_addr_gen_lo, :eight_bank_mode]

  instance :bank0_cas, DffrleNs, SIZE: 32
  port :bank0_cas_din => [:bank0_cas, :din]
  port :rst_l => [:bank0_cas, :rst_l]
  port :que_bank0_cas_en => [:bank0_cas, :en]
  port :clk => [:bank0_cas, :clk]
  port [:bank0_cas, :q] => :bank0_cas_q

  instance :bank1_cas, DffrleNs, SIZE: 32
  port :bank1_cas_din => [:bank1_cas, :din]
  port :rst_l => [:bank1_cas, :rst_l]
  port :que_bank1_cas_en => [:bank1_cas, :en]
  port :clk => [:bank1_cas, :clk]
  port [:bank1_cas, :q] => :bank1_cas_q

  instance :bank2_cas, DffrleNs, SIZE: 32
  port :bank2_cas_din => [:bank2_cas, :din]
  port :rst_l => [:bank2_cas, :rst_l]
  port :que_bank2_cas_en => [:bank2_cas, :en]
  port :clk => [:bank2_cas, :clk]
  port [:bank2_cas, :q] => :bank2_cas_q

  instance :bank3_cas, DffrleNs, SIZE: 32
  port :bank3_cas_din => [:bank3_cas, :din]
  port :rst_l => [:bank3_cas, :rst_l]
  port :que_bank3_cas_en => [:bank3_cas, :en]
  port :clk => [:bank3_cas, :clk]
  port [:bank3_cas, :q] => :bank3_cas_q

  instance :bank4_cas, DffrleNs, SIZE: 32
  port :bank4_cas_din => [:bank4_cas, :din]
  port :rst_l => [:bank4_cas, :rst_l]
  port :que_bank4_cas_en => [:bank4_cas, :en]
  port :clk => [:bank4_cas, :clk]
  port [:bank4_cas, :q] => :bank4_cas_q

  instance :bank5_cas, DffrleNs, SIZE: 32
  port :bank5_cas_din => [:bank5_cas, :din]
  port :rst_l => [:bank5_cas, :rst_l]
  port :que_bank5_cas_en => [:bank5_cas, :en]
  port :clk => [:bank5_cas, :clk]
  port [:bank5_cas, :q] => :bank5_cas_q

  instance :bank6_cas, DffrleNs, SIZE: 32
  port :bank6_cas_din => [:bank6_cas, :din]
  port :rst_l => [:bank6_cas, :rst_l]
  port :que_bank6_cas_en => [:bank6_cas, :en]
  port :clk => [:bank6_cas, :clk]
  port [:bank6_cas, :q] => :bank6_cas_q

  instance :bank7_cas, DffrleNs, SIZE: 32
  port :bank7_cas_din => [:bank7_cas, :din]
  port :rst_l => [:bank7_cas, :rst_l]
  port :que_bank7_cas_en => [:bank7_cas, :en]
  port :clk => [:bank7_cas, :clk]
  port [:bank7_cas, :q] => :bank7_cas_q

  instance :ff_cas_picked, DffNs220, SIZE: 8
  port :ff_cas_picked_din => [:ff_cas_picked, :din]
  port :clk => [:ff_cas_picked, :clk]
  port [:ff_cas_picked, :q] => :ff_cas_picked_q

  instance :ff_cas_picked_io, DffeNs55, SIZE: 8
  port :ff_cas_picked_io_din => [:ff_cas_picked_io, :din]
  port :ff_cas_picked_io_en => [:ff_cas_picked_io, :en]
  port :clk => [:ff_cas_picked_io, :clk]
  port [:ff_cas_picked_io, :q] => :ff_cas_picked_io_q

  instance :ff_ras_picked, DffNs220, SIZE: 8
  port :que_ras_picked => [:ff_ras_picked, :din]
  port :clk => [:ff_ras_picked, :clk]
  port [:ff_ras_picked, :q] => :ff_ras_picked_q

  instance :ff_ras_picked_io, DffeNs55, SIZE: 8
  port :que_ras_picked => [:ff_ras_picked_io, :din]
  port :ff_ras_picked_io_en => [:ff_ras_picked_io, :en]
  port :clk => [:ff_ras_picked_io, :clk]
  port [:ff_ras_picked_io, :q] => :ff_ras_picked_io_q

  instance :ff_ras_adr, DffeNs44, SIZE: 15
  port :que_ras_adr => [:ff_ras_adr, :din]
  port :ff_ras_adr_en => [:ff_ras_adr, :en]
  port :clk => [:ff_ras_adr, :clk]
  port [:ff_ras_adr, :q] => :ff_ras_adr_q

  instance :ff_cas_adr, DffeNs44, SIZE: 15
  port :que_mux_cas_adr => [:ff_cas_adr, :din]
  port :ff_cas_adr_en => [:ff_cas_adr, :en]
  port :clk => [:ff_cas_adr, :clk]
  port [:ff_cas_adr, :q] => :ff_cas_adr_q

  instance :ff_bank_adr, DffeNs26, SIZE: 3
  port :que_bank_adr => [:ff_bank_adr, :din]
  port :ff_bank_adr_en => [:ff_bank_adr, :en]
  port :clk => [:ff_bank_adr, :clk]
  port [:ff_bank_adr, :q] => :ff_bank_adr_q

  instance :ff_rank_adr, DffeNs22, SIZE: 1
  port :que_rank_adr => [:ff_rank_adr, :din]
  port :ff_rank_adr_en => [:ff_rank_adr, :en]
  port :clk => [:ff_rank_adr, :clk]
  port [:ff_rank_adr, :q] => :que_rank_adr_d1

  instance :ff_stack_adr, DffeNs22, SIZE: 1
  port :que_stack_adr => [:ff_stack_adr, :din]
  port :ff_stack_adr_en => [:ff_stack_adr, :en]
  port :clk => [:ff_stack_adr, :clk]
  port [:ff_stack_adr, :q] => :que_stack_adr_d1

  instance :ff_mux_rank_adr, DffeNs22, SIZE: 1
  port :que_mux_rank_adr => [:ff_mux_rank_adr, :din]
  port :ff_mux_rank_adr_en => [:ff_mux_rank_adr, :en]
  port :clk => [:ff_mux_rank_adr, :clk]
  port [:ff_mux_rank_adr, :q] => :que_mux_rank_adr_d1

  instance :ff_mux_stack_adr, DffeNs22, SIZE: 1
  port :que_mux_stack_adr => [:ff_mux_stack_adr, :din]
  port :ff_mux_stack_adr_en => [:ff_mux_stack_adr, :en]
  port :clk => [:ff_mux_stack_adr, :clk]
  port [:ff_mux_stack_adr, :q] => :que_mux_stack_adr_d1

  instance :ff_mux_bank_adr, DffeNs26, SIZE: 3
  port :que_mux_bank_adr => [:ff_mux_bank_adr, :din]
  port :ff_mux_bank_adr_en => [:ff_mux_bank_adr, :en]
  port :clk => [:ff_mux_bank_adr, :clk]
  port [:ff_mux_bank_adr, :q] => :ff_mux_bank_adr_q

  instance :ff_mux_wr_en, DffeNs22, SIZE: 1
  port :que_mux_write_en => [:ff_mux_wr_en, :din]
  port :ff_mux_wr_en_en => [:ff_mux_wr_en, :en]
  port :clk => [:ff_mux_wr_en, :clk]
  port [:ff_mux_wr_en, :q] => :que_mux_write_en_d1

  instance :ff_sw_pad_en, DffrleNs34, SIZE: 2
  port :dram_io_sw_mux_cnt_in => [:ff_sw_pad_en, :din]
  port :rst_l => [:ff_sw_pad_en, :rst_l]
  port :dram_io_sw_mux_cnt_en => [:ff_sw_pad_en, :en]
  port :clk => [:ff_sw_pad_en, :clk]
  port [:ff_sw_pad_en, :q] => :dram_io_sw_mux_cnt

  instance :ff_pad_en, DffrlNs20, SIZE: 1
  port :dram_io_pad_enable_in => [:ff_pad_en, :din]
  port :clk => [:ff_pad_en, :clk]
  port :rst_l => [:ff_pad_en, :rst_l]
  port [:ff_pad_en, :q] => :dram_io_pad_enable

  instance :ff_wr_que_reset_ch01_picked, DffNs41, SIZE: 6
  port :ff_wr_que_reset_ch01_picked_din => [:ff_wr_que_reset_ch01_picked, :din]
  port :clk => [:ff_wr_que_reset_ch01_picked, :clk]
  port [:ff_wr_que_reset_ch01_picked, :q] => :ff_wr_que_reset_ch01_picked_q

  instance :ff_cl3_stg, DffrlNs195, SIZE: 12
  port :que_cl2_stg_info => [:ff_cl3_stg, :din]
  port :clk => [:ff_cl3_stg, :clk]
  port :rst_l => [:ff_cl3_stg, :rst_l]
  port [:ff_cl3_stg, :q] => :ff_cl3_stg_q

  instance :ff_cl4_stg, DffrlNs195, SIZE: 12
  port :que_cl3_stg_info => [:ff_cl4_stg, :din]
  port :clk => [:ff_cl4_stg, :clk]
  port :rst_l => [:ff_cl4_stg, :rst_l]
  port [:ff_cl4_stg, :q] => :ff_cl4_stg_q

  instance :ff_cl5_stg, DffrlNs195, SIZE: 12
  port :que_cl4_stg_info => [:ff_cl5_stg, :din]
  port :clk => [:ff_cl5_stg, :clk]
  port :rst_l => [:ff_cl5_stg, :rst_l]
  port [:ff_cl5_stg, :q] => :ff_cl5_stg_q

  instance :ff_sel_info, DffNs208, SIZE: 12
  port :ff_sel_info_din => [:ff_sel_info, :din]
  port :clk => [:ff_sel_info, :clk]
  port [:ff_sel_info, :q] => :ff_sel_info_q

  instance :ff_mem_addr, DffrlNs234, SIZE: 6
  port :ff_mem_addr_din => [:ff_mem_addr, :din]
  port :clk => [:ff_mem_addr, :clk]
  port :rst_l => [:ff_mem_addr, :rst_l]
  port [:ff_mem_addr, :q] => :ff_mem_addr_q

  instance :ff_entry_free, DffrlNs, SIZE: 4
  port :ff_entry_free_din => [:ff_entry_free, :din]
  port :clk => [:ff_entry_free, :clk]
  port :rst_l => [:ff_entry_free, :rst_l]
  port [:ff_entry_free, :q] => :ff_entry_free_q

  instance :ff_entry_free_d1, DffNs25, SIZE: 4
  port :que_wr_entry_free_p1 => [:ff_entry_free_d1, :din]
  port :clk => [:ff_entry_free_d1, :clk]
  port [:ff_entry_free_d1, :q] => :ff_entry_free_d1_q

  instance :ff_write_en, DffrlNs20, SIZE: 1
  port :que_drive_dqs => [:ff_write_en, :din]
  port :clk => [:ff_write_en, :clk]
  port :rst_l => [:ff_write_en, :rst_l]
  port [:ff_write_en, :q] => :que_drive_dqs_1f

  instance :ff_burst_wr_cnt, DffrleNs28, SIZE: 1
  port :que_burst_wr_cnt_in => [:ff_burst_wr_cnt, :din]
  port :rst_l => [:ff_burst_wr_cnt, :rst_l]
  port :que_burst_write_cnt_en => [:ff_burst_wr_cnt, :en]
  port :clk => [:ff_burst_wr_cnt, :clk]
  port [:ff_burst_wr_cnt, :q] => :que_burst_wr_cnt

  instance :ff_drive_data, DffrlNs20, SIZE: 1
  port :dram_io_drive_data_1p => [:ff_drive_data, :din]
  port :clk => [:ff_drive_data, :clk]
  port :rst_l => [:ff_drive_data, :rst_l]
  port [:ff_drive_data, :q] => :dram_io_drive_data

  instance :ff_drive_enable, DffrlNs20, SIZE: 1
  port :dram_io_drive_enable_1p => [:ff_drive_enable, :din]
  port :clk => [:ff_drive_enable, :clk]
  port :rst_l => [:ff_drive_enable, :rst_l]
  port [:ff_drive_enable, :q] => :dram_io_drive_enable

  instance :ff_scrb_bypass_data, DffrlNs20, SIZE: 1
  port :que_bypass_scrb_data_p1 => [:ff_scrb_bypass_data, :din]
  port :clk => [:ff_scrb_bypass_data, :clk]
  port :rst_l => [:ff_scrb_bypass_data, :rst_l]
  port [:ff_scrb_bypass_data, :q] => :que_int_bypass_scrb_data

  instance :ff_wr_ch_mux, DffNs, SIZE: 1
  port :ff_wr_ch_mux_din => [:ff_wr_ch_mux, :din]
  port :clk => [:ff_wr_ch_mux, :clk]
  port [:ff_wr_ch_mux, :q] => :que_wr_channel_mux

  instance :ff_l2_send_info, DffrlNs185, SIZE: 10
  port :que_l2if_send_info_in => [:ff_l2_send_info, :din]
  port :clk => [:ff_l2_send_info, :clk]
  port :rst_l => [:ff_l2_send_info, :rst_l]
  port [:ff_l2_send_info, :q] => :ff_l2_send_info_q

  instance :ff_toggle_dram_clk, DffrlNs20, SIZE: 1
  port :que_dram_clk_toggle_in => [:ff_toggle_dram_clk, :din]
  port :clk => [:ff_toggle_dram_clk, :clk]
  port :rst_l => [:ff_toggle_dram_clk, :rst_l]
  port [:ff_toggle_dram_clk, :q] => :que_dram_clk_toggle

  instance :ff_init_cmds, DffNs460, SIZE: 26
  port :ff_init_cmds_din => [:ff_init_cmds, :din]
  port :clk => [:ff_init_cmds, :clk]
  port [:ff_init_cmds, :q] => :ff_init_cmds_q

  instance :ff_pos, DffrlNs188, SIZE: 5
  port :que_pos_next => [:ff_pos, :din]
  port :clk => [:ff_pos, :clk]
  port :rst_l => [:ff_pos, :rst_l]
  port [:ff_pos, :q] => :ff_pos_q

  instance :ff_cyc_cnt, DffNs220, SIZE: 8
  port :que_cyc_cnt_next => [:ff_cyc_cnt, :din]
  port :clk => [:ff_cyc_cnt, :clk]
  port [:ff_cyc_cnt, :q] => :ff_cyc_cnt_q

  instance :ff_hw_selfref, DffeNs22, SIZE: 1
  port :l2if_que_selfrsh => [:ff_hw_selfref, :din]
  port :que_self_ref_go_en => [:ff_hw_selfref, :en]
  port :clk => [:ff_hw_selfref, :clk]
  port [:ff_hw_selfref, :q] => :que_hw_selfrsh

  instance :ff_mrd_cnt, DffrlNs236, SIZE: 2
  port :mrd_cnt_next => [:ff_mrd_cnt, :din]
  port :clk => [:ff_mrd_cnt, :clk]
  port :rst_l => [:ff_mrd_cnt, :rst_l]
  port [:ff_mrd_cnt, :q] => :ff_mrd_cnt_q

  instance :ff_rp_cnt, DffrlNs, SIZE: 4
  port :rp_cnt_next => [:ff_rp_cnt, :din]
  port :clk => [:ff_rp_cnt, :clk]
  port :rst_l => [:ff_rp_cnt, :rst_l]
  port [:ff_rp_cnt, :q] => :ff_rp_cnt_q

  instance :ff_bank_idle_cnt, DffrlNs188, SIZE: 5
  port :que_bank_idle_cnt_next => [:ff_bank_idle_cnt, :din]
  port :clk => [:ff_bank_idle_cnt, :clk]
  port :rst_l => [:ff_bank_idle_cnt, :rst_l]
  port [:ff_bank_idle_cnt, :q] => :ff_bank_idle_cnt_q

  instance :ff_refresh_rank, DffNs24, SIZE: 2
  port :que_refresh_rank_in => [:ff_refresh_rank, :din]
  port :clk => [:ff_refresh_rank, :clk]
  port [:ff_refresh_rank, :q] => :que_refresh_rank

  instance :ff_refresh_rank_cnt, DffNs200, SIZE: 3
  port :que_refresh_rank_cnt_in => [:ff_refresh_rank_cnt, :din]
  port :clk => [:ff_refresh_rank_cnt, :clk]
  port [:ff_refresh_rank_cnt, :q] => :que_refresh_rank_cnt

  instance :ff_first_refresh, DffrlNs20, SIZE: 1
  port :que_first_refresh_in => [:ff_first_refresh, :din]
  port :clk => [:ff_first_refresh, :clk]
  port :rst_l => [:ff_first_refresh, :rst_l]
  port [:ff_first_refresh, :q] => :que_first_refresh

  instance :ff_200us_wait, DffrlNs20, SIZE: 1
  port :que_200us_wait_met_next => [:ff_200us_wait, :din]
  port :clk => [:ff_200us_wait, :clk]
  port :rst_l => [:ff_200us_wait, :rst_l]
  port [:ff_200us_wait, :q] => :que_200us_wait_met

  instance :ff_second_pre_chr_all, DffrlNs20, SIZE: 1
  port :que_second_precharge_all_in => [:ff_second_pre_chr_all, :din]
  port :clk => [:ff_second_pre_chr_all, :clk]
  port :rst_l => [:ff_second_pre_chr_all, :rst_l]
  port [:ff_second_pre_chr_all, :q] => :que_second_precharge_all

  instance :ff_mux_special_data, DffNs, SIZE: 1
  port :que_mux_special_data_in => [:ff_mux_special_data, :din]
  port :clk => [:ff_mux_special_data, :clk]
  port [:ff_mux_special_data, :q] => :que_mux_special_data

  instance :ff_mode_reg_s, DffslAsyncNs, SIZE: 3
  port :ff_mode_reg_s_din => [:ff_mode_reg_s, :din]
  port :clk => [:ff_mode_reg_s, :clk]
  port :arst_l => [:ff_mode_reg_s, :set_l]
  port [:ff_mode_reg_s, :q] => :ff_mode_reg_s_q

  instance :ff_mode_reg_r, DffrlAsyncNs182, SIZE: 4
  port :ff_mode_reg_r_din => [:ff_mode_reg_r, :din]
  port :clk => [:ff_mode_reg_r, :clk]
  port :arst_l => [:ff_mode_reg_r, :rst_l]
  port [:ff_mode_reg_r, :q] => :ff_mode_reg_r_q

  instance :ff_ext_mode_reg1_s, DffslAsyncNs169, SIZE: 1
  port :ff_ext_mode_reg1_s_din => [:ff_ext_mode_reg1_s, :din]
  port :clk => [:ff_ext_mode_reg1_s, :clk]
  port :arst_l => [:ff_ext_mode_reg1_s, :set_l]
  port [:ff_ext_mode_reg1_s, :q] => :ff_ext_mode_reg1_s_q

  instance :ff_ext_mode_reg1_r, DffrlAsyncNs439, SIZE: 14
  port :ff_ext_mode_reg1_r_din => [:ff_ext_mode_reg1_r, :din]
  port :clk => [:ff_ext_mode_reg1_r, :clk]
  port :arst_l => [:ff_ext_mode_reg1_r, :rst_l]
  port [:ff_ext_mode_reg1_r, :q] => :ff_ext_mode_reg1_r_q

  instance :ff_ext_mode_reg2, DffrlAsyncNs198, SIZE: 15
  port :ext_mode_reg2_in => [:ff_ext_mode_reg2, :din]
  port :clk => [:ff_ext_mode_reg2, :clk]
  port :arst_l => [:ff_ext_mode_reg2, :rst_l]
  port [:ff_ext_mode_reg2, :q] => :ff_ext_mode_reg2_q

  instance :ff_ext_mode_reg3, DffrlAsyncNs198, SIZE: 15
  port :ext_mode_reg3_in => [:ff_ext_mode_reg3, :din]
  port :clk => [:ff_ext_mode_reg3, :clk]
  port :arst_l => [:ff_ext_mode_reg3, :rst_l]
  port [:ff_ext_mode_reg3, :q] => :ff_ext_mode_reg3_q

  instance :ff_stacked_dimm, DffrlAsyncNs, SIZE: 1
  port :ff_stacked_dimm_din => [:ff_stacked_dimm, :din]
  port :clk => [:ff_stacked_dimm, :clk]
  port :arst_l => [:ff_stacked_dimm, :rst_l]
  port [:ff_stacked_dimm, :q] => :normal_chip_config_reg

  instance :ff_cas_addr_bits_s, DffslAsyncNs, SIZE: 3
  port :ff_cas_addr_bits_s_din => [:ff_cas_addr_bits_s, :din]
  port :clk => [:ff_cas_addr_bits_s, :clk]
  port :arst_l => [:ff_cas_addr_bits_s, :set_l]
  port [:ff_cas_addr_bits_s, :q] => :ff_cas_addr_bits_s_q

  instance :ff_cas_addr_bits_r, DffrlAsyncNs, SIZE: 1
  port :ff_cas_addr_bits_r_din => [:ff_cas_addr_bits_r, :din]
  port :clk => [:ff_cas_addr_bits_r, :clk]
  port :arst_l => [:ff_cas_addr_bits_r, :rst_l]
  port [:ff_cas_addr_bits_r, :q] => :ff_cas_addr_bits_r_q

  instance :ff_ras_addr_bits, DffslAsyncNs192, SIZE: 4
  port :ff_ras_addr_bits_din => [:ff_ras_addr_bits, :din]
  port :clk => [:ff_ras_addr_bits, :clk]
  port :arst_l => [:ff_ras_addr_bits, :set_l]
  port [:ff_ras_addr_bits, :q] => :ff_ras_addr_bits_q

  instance :ff_freq_scrb, DffslAsyncNs461, SIZE: 12
  port :ff_freq_scrb_din => [:ff_freq_scrb, :din]
  port :clk => [:ff_freq_scrb, :clk]
  port :arst_l => [:ff_freq_scrb, :set_l]
  port [:ff_freq_scrb, :q] => :ff_freq_scrb_q

  instance :ff_dimms_present_s, DffslAsyncNs184, SIZE: 2
  port :ff_dimms_present_s_din => [:ff_dimms_present_s, :din]
  port :clk => [:ff_dimms_present_s, :clk]
  port :arst_l => [:ff_dimms_present_s, :set_l]
  port [:ff_dimms_present_s, :q] => :ff_dimms_present_s_q

  instance :ff_dimms_present_r, DffrlAsyncNs40, SIZE: 2
  port :ff_dimms_present_r_din => [:ff_dimms_present_r, :din]
  port :clk => [:ff_dimms_present_r, :clk]
  port :arst_l => [:ff_dimms_present_r, :rst_l]
  port [:ff_dimms_present_r, :q] => :ff_dimms_present_r_q

  instance :ff_init, DffrleNs28, SIZE: 1
  port :ff_init_din => [:ff_init, :din]
  port :rst_l => [:ff_init, :rst_l]
  port :ff_init_en => [:ff_init, :en]
  port :clk => [:ff_init, :clk]
  port [:ff_init, :q] => :normal_que_init

  instance :ff_data_del_cnt_s, DffslAsyncNs169, SIZE: 1
  port :ff_data_del_cnt_s_din => [:ff_data_del_cnt_s, :din]
  port :clk => [:ff_data_del_cnt_s, :clk]
  port :arst_l => [:ff_data_del_cnt_s, :set_l]
  port [:ff_data_del_cnt_s, :q] => :ff_data_del_cnt_s_q

  instance :ff_data_del_cnt_r, DffrlAsyncNs40, SIZE: 2
  port :ff_data_del_cnt_r_din => [:ff_data_del_cnt_r, :din]
  port :clk => [:ff_data_del_cnt_r, :clk]
  port :arst_l => [:ff_data_del_cnt_r, :rst_l]
  port [:ff_data_del_cnt_r, :q] => :ff_data_del_cnt_r_q

  instance :ff_hw_clk_inv, DffrlAsyncNs, SIZE: 1
  port :que_hw_clk_inv_in => [:ff_hw_clk_inv, :din]
  port :clk => [:ff_hw_clk_inv, :clk]
  port :arst_l => [:ff_hw_clk_inv, :rst_l]
  port [:ff_hw_clk_inv, :q] => :dram_io_pad_clk_inv

  instance :ff_ptr_clk_inv_s, DffslAsyncNs184, SIZE: 2
  port :ff_ptr_clk_inv_s_din => [:ff_ptr_clk_inv_s, :din]
  port :clk => [:ff_ptr_clk_inv_s, :clk]
  port :arst_l => [:ff_ptr_clk_inv_s, :set_l]
  port [:ff_ptr_clk_inv_s, :q] => :ff_ptr_clk_inv_s_q

  instance :ff_ptr_clk_inv_r, DffrlAsyncNs8, SIZE: 3
  port :ff_ptr_clk_inv_r_din => [:ff_ptr_clk_inv_r, :din]
  port :clk => [:ff_ptr_clk_inv_r, :clk]
  port :arst_l => [:ff_ptr_clk_inv_r, :rst_l]
  port [:ff_ptr_clk_inv_r, :q] => :ff_ptr_clk_inv_r_q

  instance :ff_rank1_present, DffrlAsyncNs, SIZE: 1
  port :que_rank1_present_in => [:ff_rank1_present, :din]
  port :clk => [:ff_rank1_present, :clk]
  port :arst_l => [:ff_rank1_present, :rst_l]
  port [:ff_rank1_present, :q] => :normal_que_rank1_present

  instance :ff_tot_ranks_present_s, DffslAsyncNs169, SIZE: 1
  port :ff_tot_ranks_present_s_din => [:ff_tot_ranks_present_s, :din]
  port :clk => [:ff_tot_ranks_present_s, :clk]
  port :arst_l => [:ff_tot_ranks_present_s, :set_l]
  port [:ff_tot_ranks_present_s, :q] => :ff_tot_ranks_present_s_q

  instance :ff_tot_ranks_present_r, DffrlAsyncNs40, SIZE: 2
  port :ff_tot_ranks_present_r_din => [:ff_tot_ranks_present_r, :din]
  port :clk => [:ff_tot_ranks_present_r, :clk]
  port :arst_l => [:ff_tot_ranks_present_r, :rst_l]
  port [:ff_tot_ranks_present_r, :q] => :ff_tot_ranks_present_r_q

  instance :ff_ch_enabled, DffrlAsyncNs, SIZE: 1
  port :que_channel_dis_in => [:ff_ch_enabled, :din]
  port :clk => [:ff_ch_enabled, :clk]
  port :arst_l => [:ff_ch_enabled, :rst_l]
  port [:ff_ch_enabled, :q] => :que_channel_disabled

  instance :ff_bank_low_sel, DffrlAsyncNs, SIZE: 1
  port :que_addr_bank_low_sel_in => [:ff_bank_low_sel, :din]
  port :clk => [:ff_bank_low_sel, :clk]
  port :arst_l => [:ff_bank_low_sel, :rst_l]
  port [:ff_bank_low_sel, :q] => :que_addr_bank_low_sel

  instance :ff_eight_bank_present, DffslAsyncNs169, SIZE: 1
  port :que_eight_bank_mode_in => [:ff_eight_bank_present, :din]
  port :clk => [:ff_eight_bank_present, :clk]
  port :arst_l => [:ff_eight_bank_present, :set_l]
  port [:ff_eight_bank_present, :q] => :que_eight_bank_mode

  instance :ff_fail_over_mode, DffrlAsyncNs, SIZE: 1
  port :que_fail_over_mode_in => [:ff_fail_over_mode, :din]
  port :clk => [:ff_fail_over_mode, :clk]
  port :arst_l => [:ff_fail_over_mode, :rst_l]
  port [:ff_fail_over_mode, :q] => :dram_fail_over_mode

  instance :ff_pad_clk_enable, DffrlNs20, SIZE: 1
  port :que_clk_enable_in => [:ff_pad_clk_enable, :din]
  port :clk => [:ff_pad_clk_enable, :clk]
  port :rst_l => [:ff_pad_clk_enable, :rst_l]
  port [:ff_pad_clk_enable, :q] => :normal_dram_io_clk_enable

  instance :ff_cke_enable, DffrlNs20, SIZE: 1
  port :que_cke_in => [:ff_cke_enable, :din]
  port :clk => [:ff_cke_enable, :clk]
  port :rst_l => [:ff_cke_enable, :rst_l]
  port [:ff_cke_enable, :q] => :normal_que_cke_reg

  instance :ff_fail_over_mask, DffrlAsyncNs462, SIZE: 35
  port :que_fail_over_mask_in => [:ff_fail_over_mask, :din]
  port :clk => [:ff_fail_over_mask, :clk]
  port :arst_l => [:ff_fail_over_mask, :rst_l]
  port [:ff_fail_over_mask, :q] => :dram_fail_over_mask

  instance :ff_rrd_reg_s, DffslAsyncNs169, SIZE: 1
  port :ff_rrd_reg_s_din => [:ff_rrd_reg_s, :din]
  port :clk => [:ff_rrd_reg_s, :clk]
  port :arst_l => [:ff_rrd_reg_s, :set_l]
  port [:ff_rrd_reg_s, :q] => :ff_rrd_reg_s_q

  instance :ff_rrd_reg_r, DffrlAsyncNs8, SIZE: 3
  port :ff_rrd_reg_r_din => [:ff_rrd_reg_r, :din]
  port :clk => [:ff_rrd_reg_r, :clk]
  port :arst_l => [:ff_rrd_reg_r, :rst_l]
  port [:ff_rrd_reg_r, :q] => :ff_rrd_reg_r_q

  instance :ff_rcd_reg_s, DffslAsyncNs184, SIZE: 2
  port :ff_rcd_reg_s_din => [:ff_rcd_reg_s, :din]
  port :clk => [:ff_rcd_reg_s, :clk]
  port :arst_l => [:ff_rcd_reg_s, :set_l]
  port [:ff_rcd_reg_s, :q] => :ff_rcd_reg_s_q

  instance :ff_rcd_reg_r, DffrlAsyncNs40, SIZE: 2
  port :ff_rcd_reg_r_din => [:ff_rcd_reg_r, :din]
  port :clk => [:ff_rcd_reg_r, :clk]
  port :arst_l => [:ff_rcd_reg_r, :rst_l]
  port [:ff_rcd_reg_r, :q] => :ff_rcd_reg_r_q

  instance :ff_iwtr_reg_s, DffslAsyncNs169, SIZE: 1
  port :ff_iwtr_reg_s_din => [:ff_iwtr_reg_s, :din]
  port :clk => [:ff_iwtr_reg_s, :clk]
  port :arst_l => [:ff_iwtr_reg_s, :set_l]
  port [:ff_iwtr_reg_s, :q] => :ff_iwtr_reg_s_q

  instance :ff_iwtr_reg_r, DffrlAsyncNs, SIZE: 1
  port :ff_iwtr_reg_r_din => [:ff_iwtr_reg_r, :din]
  port :clk => [:ff_iwtr_reg_r, :clk]
  port :arst_l => [:ff_iwtr_reg_r, :rst_l]
  port [:ff_iwtr_reg_r, :q] => :ff_iwtr_reg_r_q

  instance :ff_wtr_reg, DffrlAsyncNs182, SIZE: 4
  port :wtr_reg_in => [:ff_wtr_reg, :din]
  port :clk => [:ff_wtr_reg, :clk]
  port :arst_l => [:ff_wtr_reg, :rst_l]
  port [:ff_wtr_reg, :q] => :ff_wtr_reg_q

  instance :ff_rtw_reg, DffrlAsyncNs182, SIZE: 4
  port :rtw_reg_in => [:ff_rtw_reg, :din]
  port :clk => [:ff_rtw_reg, :clk]
  port :arst_l => [:ff_rtw_reg, :rst_l]
  port [:ff_rtw_reg, :q] => :ff_rtw_reg_q

  instance :ff_dal_reg, DffNs25, SIZE: 4
  port :dal_reg_in => [:ff_dal_reg, :din]
  port :clk => [:ff_dal_reg, :clk]
  port [:ff_dal_reg, :q] => :ff_dal_reg_q

  instance :ff_ral_reg, DffNs25, SIZE: 4
  port :ral_reg_in => [:ff_ral_reg, :din]
  port :clk => [:ff_ral_reg, :clk]
  port [:ff_ral_reg, :q] => :ff_ral_reg_q

  instance :ff_rtp_reg_s, DffslAsyncNs169, SIZE: 1
  port :ff_rtp_reg_s_din => [:ff_rtp_reg_s, :din]
  port :clk => [:ff_rtp_reg_s, :clk]
  port :arst_l => [:ff_rtp_reg_s, :set_l]
  port [:ff_rtp_reg_s, :q] => :ff_rtp_reg_s_q

  instance :ff_rtp_reg_r, DffrlAsyncNs40, SIZE: 2
  port :ff_rtp_reg_r_din => [:ff_rtp_reg_r, :din]
  port :clk => [:ff_rtp_reg_r, :clk]
  port :arst_l => [:ff_rtp_reg_r, :rst_l]
  port [:ff_rtp_reg_r, :q] => :ff_rtp_reg_r_q

  instance :ff_ras_reg_s, DffslAsyncNs184, SIZE: 2
  port :ff_ras_reg_s_din => [:ff_ras_reg_s, :din]
  port :clk => [:ff_ras_reg_s, :clk]
  port :arst_l => [:ff_ras_reg_s, :set_l]
  port [:ff_ras_reg_s, :q] => :ff_ras_reg_s_q

  instance :ff_ras_reg_r, DffrlAsyncNs40, SIZE: 2
  port :ff_ras_reg_r_din => [:ff_ras_reg_r, :din]
  port :clk => [:ff_ras_reg_r, :clk]
  port :arst_l => [:ff_ras_reg_r, :rst_l]
  port [:ff_ras_reg_r, :q] => :ff_ras_reg_r_q

  instance :ff_rp_reg_s, DffslAsyncNs184, SIZE: 2
  port :ff_rp_reg_s_din => [:ff_rp_reg_s, :din]
  port :clk => [:ff_rp_reg_s, :clk]
  port :arst_l => [:ff_rp_reg_s, :set_l]
  port [:ff_rp_reg_s, :q] => :ff_rp_reg_s_q

  instance :ff_rp_reg_r, DffrlAsyncNs40, SIZE: 2
  port :ff_rp_reg_r_din => [:ff_rp_reg_r, :din]
  port :clk => [:ff_rp_reg_r, :clk]
  port :arst_l => [:ff_rp_reg_r, :rst_l]
  port [:ff_rp_reg_r, :q] => :ff_rp_reg_r_q

  instance :ff_rc_reg_s, DffslAsyncNs184, SIZE: 2
  port :ff_rc_reg_s_din => [:ff_rc_reg_s, :din]
  port :clk => [:ff_rc_reg_s, :clk]
  port :arst_l => [:ff_rc_reg_s, :set_l]
  port [:ff_rc_reg_s, :q] => :ff_rc_reg_s_q

  instance :ff_rc_reg_r, DffrlAsyncNs8, SIZE: 3
  port :ff_rc_reg_r_din => [:ff_rc_reg_r, :din]
  port :clk => [:ff_rc_reg_r, :clk]
  port :arst_l => [:ff_rc_reg_r, :rst_l]
  port [:ff_rc_reg_r, :q] => :ff_rc_reg_r_q

  instance :ff_wr_reg_s, DffslAsyncNs184, SIZE: 2
  port :ff_wr_reg_s_din => [:ff_wr_reg_s, :din]
  port :clk => [:ff_wr_reg_s, :clk]
  port :arst_l => [:ff_wr_reg_s, :set_l]
  port [:ff_wr_reg_s, :q] => :ff_wr_reg_s_q

  instance :ff_wr_reg_r, DffrlAsyncNs40, SIZE: 2
  port :ff_wr_reg_r_din => [:ff_wr_reg_r, :din]
  port :clk => [:ff_wr_reg_r, :clk]
  port :arst_l => [:ff_wr_reg_r, :rst_l]
  port [:ff_wr_reg_r, :q] => :ff_wr_reg_r_q

  instance :ff_rfc_reg_s, DffslAsyncNs192, SIZE: 4
  port :ff_rfc_reg_s_din => [:ff_rfc_reg_s, :din]
  port :clk => [:ff_rfc_reg_s, :clk]
  port :arst_l => [:ff_rfc_reg_s, :set_l]
  port [:ff_rfc_reg_s, :q] => :ff_rfc_reg_s_q

  instance :ff_rfc_reg_r, DffrlAsyncNs8, SIZE: 3
  port :ff_rfc_reg_r_din => [:ff_rfc_reg_r, :din]
  port :clk => [:ff_rfc_reg_r, :clk]
  port :arst_l => [:ff_rfc_reg_r, :rst_l]
  port [:ff_rfc_reg_r, :q] => :ff_rfc_reg_r_q

  instance :ff_mrd_reg_s, DffslAsyncNs169, SIZE: 1
  port :ff_mrd_reg_s_din => [:ff_mrd_reg_s, :din]
  port :clk => [:ff_mrd_reg_s, :clk]
  port :arst_l => [:ff_mrd_reg_s, :set_l]
  port [:ff_mrd_reg_s, :q] => :ff_mrd_reg_s_q

  instance :ff_mrd_reg_r, DffrlAsyncNs, SIZE: 1
  port :ff_mrd_reg_r_din => [:ff_mrd_reg_r, :din]
  port :clk => [:ff_mrd_reg_r, :clk]
  port :arst_l => [:ff_mrd_reg_r, :rst_l]
  port [:ff_mrd_reg_r, :q] => :ff_mrd_reg_r_q

  instance :ff_txp_reg_s, DffslAsyncNs192, SIZE: 4
  port :ff_txp_reg_s_din => [:ff_txp_reg_s, :din]
  port :clk => [:ff_txp_reg_s, :clk]
  port :arst_l => [:ff_txp_reg_s, :set_l]
  port [:ff_txp_reg_s, :q] => :ff_txp_reg_s_q

  instance :ff_txp_reg_r, DffrlAsyncNs182, SIZE: 4
  port :ff_txp_reg_r_din => [:ff_txp_reg_r, :din]
  port :clk => [:ff_txp_reg_r, :clk]
  port :arst_l => [:ff_txp_reg_r, :rst_l]
  port [:ff_txp_reg_r, :q] => :ff_txp_reg_r_q

  instance :ff_err_inj, DffrleNs28, SIZE: 1
  port :err_inj_reg_in => [:ff_err_inj, :din]
  port :rst_l => [:ff_err_inj, :rst_l]
  port :err_inj_reg_en => [:ff_err_inj, :en]
  port :clk => [:ff_err_inj, :clk]
  port [:ff_err_inj, :q] => :err_inj_reg

  instance :ff_sshot, DffrleNs28, SIZE: 1
  port :sshot_err_reg_in => [:ff_sshot, :din]
  port :rst_l => [:ff_sshot, :rst_l]
  port :sshot_err_reg_en => [:ff_sshot, :en]
  port :clk => [:ff_sshot, :clk]
  port [:ff_sshot, :q] => :sshot_err_reg

  instance :ff_err_mask, DffrleNs218, SIZE: 16
  port :err_mask_reg_in => [:ff_err_mask, :din]
  port :rst_l => [:ff_err_mask, :rst_l]
  port :err_mask_reg_en => [:ff_err_mask, :en]
  port :clk => [:ff_err_mask, :clk]
  port [:ff_err_mask, :q] => :ff_err_mask_q

  instance :ff_wr, DffrleNs28, SIZE: 1
  port :que_first_wr_cmd_in => [:ff_wr, :din]
  port :rst_l => [:ff_wr, :rst_l]
  port :que_first_wr_cmd_en => [:ff_wr, :en]
  port :clk => [:ff_wr, :clk]
  port [:ff_wr, :q] => :que_first_wr_cmd

  instance :ff_ref_cnt_s, DffslAsyncNs192, SIZE: 4
  port :ff_ref_cnt_s_din => [:ff_ref_cnt_s, :din]
  port :clk => [:ff_ref_cnt_s, :clk]
  port :arst_l => [:ff_ref_cnt_s, :set_l]
  port [:ff_ref_cnt_s, :q] => :ff_ref_cnt_s_q

  instance :ff_ref_cnt_r, DffrlAsyncNs463, SIZE: 9
  port :ff_ref_cnt_r_din => [:ff_ref_cnt_r, :din]
  port :clk => [:ff_ref_cnt_r, :clk]
  port :arst_l => [:ff_ref_cnt_r, :rst_l]
  port [:ff_ref_cnt_r, :q] => :ff_ref_cnt_r_q

  instance :ff_ref_cnt_166_200, DffrlAsyncNs197, SIZE: 13
  port :que_ref_cnt_166_200_in => [:ff_ref_cnt_166_200, :din]
  port :clk => [:ff_ref_cnt_166_200, :clk]
  port :arst_l => [:ff_ref_cnt_166_200, :rst_l]
  port [:ff_ref_cnt_166_200, :q] => :ff_ref_cnt_166_200_q

  instance :ff_data_scrub, DffrlAsyncNs, SIZE: 1
  port :que_data_scrub_en_in => [:ff_data_scrub, :din]
  port :clk => [:ff_data_scrub, :clk]
  port :arst_l => [:ff_data_scrub, :rst_l]
  port [:ff_data_scrub, :q] => :que_data_scrub_enabled

  instance :ff_scrb_cnt, DffrleNs206, SIZE: 12
  port :que_scrb_cnt_in => [:ff_scrb_cnt, :din]
  port :que_scrb_cnt_reset => [:ff_scrb_cnt, :rst_l]
  port :que_data_scrub_enabled => [:ff_scrb_cnt, :en]
  port :clk => [:ff_scrb_cnt, :clk]
  port [:ff_scrb_cnt, :q] => :ff_scrb_cnt_q

  instance :ff_scrb_read, DffrleNs28, SIZE: 1
  port :que_scrb_time => [:ff_scrb_read, :din]
  port :ff_scrb_read_rst_l => [:ff_scrb_read, :rst_l]
  port :que_scrb_read_en => [:ff_scrb_read, :en]
  port :clk => [:ff_scrb_read, :clk]
  port [:ff_scrb_read, :q] => :que_scrb_read_valid

  instance :ff_scrb_write, DffrleNs28, SIZE: 1
  port :ff_scrb_write_din => [:ff_scrb_write, :din]
  port :que_scrb_write_reset => [:ff_scrb_write, :rst_l]
  port :que_scrb_write_en => [:ff_scrb_write, :en]
  port :clk => [:ff_scrb_write, :clk]
  port [:ff_scrb_write, :q] => :que_scrb_write_valid

  instance :ff_prev_scrb_write, DffrleNs28, SIZE: 1
  port :que_prev_scrb_wr_pending_in => [:ff_prev_scrb_write, :din]
  port :rst_l => [:ff_prev_scrb_write, :rst_l]
  port :que_prev_scrb_wr_pending_en => [:ff_prev_scrb_write, :en]
  port :clk => [:ff_prev_scrb_write, :clk]
  port [:ff_prev_scrb_write, :q] => :que_prev_scrb_wr_pending

  instance :ff_scrb_rank_addr, DffrlNs20, SIZE: 1
  port :que_scrb_rank_addr_in => [:ff_scrb_rank_addr, :din]
  port :clk => [:ff_scrb_rank_addr, :clk]
  port :que_scrb_addr_reset_l => [:ff_scrb_rank_addr, :rst_l]
  port [:ff_scrb_rank_addr, :q] => :que_scrb_rank_addr

  instance :ff_scrb_stack_addr, DffrlNs20, SIZE: 1
  port :que_scrb_stack_addr_in => [:ff_scrb_stack_addr, :din]
  port :clk => [:ff_scrb_stack_addr, :clk]
  port :que_scrb_addr_reset_l => [:ff_scrb_stack_addr, :rst_l]
  port [:ff_scrb_stack_addr, :q] => :que_scrb_stack_addr

  instance :ff_scrb_ras_addr, DffrlNs464, SIZE: 15
  port :que_scrb_ras_addr_in => [:ff_scrb_ras_addr, :din]
  port :clk => [:ff_scrb_ras_addr, :clk]
  port :que_scrb_addr_reset_l => [:ff_scrb_ras_addr, :rst_l]
  port [:ff_scrb_ras_addr, :q] => :ff_scrb_ras_addr_q

  instance :ff_scrb_cas_addr, DffrlNs223, SIZE: 9
  port :que_scrb_cas_addr_in => [:ff_scrb_cas_addr, :din]
  port :clk => [:ff_scrb_cas_addr, :clk]
  port :que_scrb_addr_reset_l => [:ff_scrb_cas_addr, :rst_l]
  port [:ff_scrb_cas_addr, :q] => :ff_scrb_cas_addr_q

  instance :ff_scrb_bank, DffrlNs9, SIZE: 3
  port :que_scrb_bank_in => [:ff_scrb_bank, :din]
  port :clk => [:ff_scrb_bank, :clk]
  port :que_scrb_addr_reset_l => [:ff_scrb_bank, :rst_l]
  port [:ff_scrb_bank, :q] => :ff_scrb_bank_q

  instance :ff_wr_mode_reg, DffrlNs20, SIZE: 1
  port :que_wr_mode_reg_done_in => [:ff_wr_mode_reg, :din]
  port :clk => [:ff_wr_mode_reg, :clk]
  port :ff_wr_mode_reg_rst_l => [:ff_wr_mode_reg, :rst_l]
  port [:ff_wr_mode_reg, :q] => :que_wr_mode_reg_done

  instance :ff_init_done, DffrlNs20, SIZE: 1
  port :que_init_dram_done_in => [:ff_init_done, :din]
  port :clk => [:ff_init_done, :clk]
  port :ff_init_done_rst_l => [:ff_init_done, :rst_l]
  port [:ff_init_done, :q] => :que_init_dram_done

  instance :ff_init_status_reg, DffrlNs20, SIZE: 1
  port :que_init_status_reg_in => [:ff_init_status_reg, :din]
  port :clk => [:ff_init_status_reg, :clk]
  port :ff_init_status_reg_rst_l => [:ff_init_status_reg, :rst_l]
  port [:ff_init_status_reg, :q] => :que_init_status_reg

  instance :ff_ucb_data_vld, DffrlNs236, SIZE: 2
  port :ff_ucb_data_vld_din => [:ff_ucb_data_vld, :din]
  port :clk => [:ff_ucb_data_vld, :clk]
  port :rst_l => [:ff_ucb_data_vld, :rst_l]
  port [:ff_ucb_data_vld, :q] => :ff_ucb_data_vld_q

  instance :ff_ucb_data, DffNs13, SIZE: 64
  port :que_read_ucb_data => [:ff_ucb_data, :din]
  port :clk => [:ff_ucb_data, :clk]
  port [:ff_ucb_data, :q] => :ff_ucb_data_q

  instance :ff_b0_data_rtn_cnt, DffrlNs188, SIZE: 5
  port :ff_b0_data_rtn_cnt_din => [:ff_b0_data_rtn_cnt, :din]
  port :clk => [:ff_b0_data_rtn_cnt, :clk]
  port :rst_l => [:ff_b0_data_rtn_cnt, :rst_l]
  port [:ff_b0_data_rtn_cnt, :q] => :ff_b0_data_rtn_cnt_q

  instance :ff_b1_data_rtn_cnt, DffrlNs188, SIZE: 5
  port :ff_b1_data_rtn_cnt_din => [:ff_b1_data_rtn_cnt, :din]
  port :clk => [:ff_b1_data_rtn_cnt, :clk]
  port :rst_l => [:ff_b1_data_rtn_cnt, :rst_l]
  port [:ff_b1_data_rtn_cnt, :q] => :ff_b1_data_rtn_cnt_q

  instance :ff_b2_data_rtn_cnt, DffrlNs188, SIZE: 5
  port :ff_b2_data_rtn_cnt_din => [:ff_b2_data_rtn_cnt, :din]
  port :clk => [:ff_b2_data_rtn_cnt, :clk]
  port :rst_l => [:ff_b2_data_rtn_cnt, :rst_l]
  port [:ff_b2_data_rtn_cnt, :q] => :ff_b2_data_rtn_cnt_q

  instance :ff_b3_data_rtn_cnt, DffrlNs188, SIZE: 5
  port :ff_b3_data_rtn_cnt_din => [:ff_b3_data_rtn_cnt, :din]
  port :clk => [:ff_b3_data_rtn_cnt, :clk]
  port :rst_l => [:ff_b3_data_rtn_cnt, :rst_l]
  port [:ff_b3_data_rtn_cnt, :q] => :ff_b3_data_rtn_cnt_q

  instance :ff_b4_data_rtn_cnt, DffrlNs188, SIZE: 5
  port :ff_b4_data_rtn_cnt_din => [:ff_b4_data_rtn_cnt, :din]
  port :clk => [:ff_b4_data_rtn_cnt, :clk]
  port :rst_l => [:ff_b4_data_rtn_cnt, :rst_l]
  port [:ff_b4_data_rtn_cnt, :q] => :ff_b4_data_rtn_cnt_q

  instance :ff_b5_data_rtn_cnt, DffrlNs188, SIZE: 5
  port :ff_b5_data_rtn_cnt_din => [:ff_b5_data_rtn_cnt, :din]
  port :clk => [:ff_b5_data_rtn_cnt, :clk]
  port :rst_l => [:ff_b5_data_rtn_cnt, :rst_l]
  port [:ff_b5_data_rtn_cnt, :q] => :ff_b5_data_rtn_cnt_q

  instance :ff_b6_data_rtn_cnt, DffrlNs188, SIZE: 5
  port :ff_b6_data_rtn_cnt_din => [:ff_b6_data_rtn_cnt, :din]
  port :clk => [:ff_b6_data_rtn_cnt, :clk]
  port :rst_l => [:ff_b6_data_rtn_cnt, :rst_l]
  port [:ff_b6_data_rtn_cnt, :q] => :ff_b6_data_rtn_cnt_q

  instance :ff_b7_data_rtn_cnt, DffrlNs188, SIZE: 5
  port :ff_b7_data_rtn_cnt_din => [:ff_b7_data_rtn_cnt, :din]
  port :clk => [:ff_b7_data_rtn_cnt, :clk]
  port :rst_l => [:ff_b7_data_rtn_cnt, :rst_l]
  port [:ff_b7_data_rtn_cnt, :q] => :ff_b7_data_rtn_cnt_q

  instance :ff_margin_bits_s, DffslAsyncNs, SIZE: 3
  port :ff_margin_bits_s_din => [:ff_margin_bits_s, :din]
  port :clk => [:ff_margin_bits_s, :clk]
  port :arst_l => [:ff_margin_bits_s, :set_l]
  port [:ff_margin_bits_s, :q] => :ff_margin_bits_s_q

  instance :ff_margin_bits_r, DffrlAsyncNs40, SIZE: 2
  port :ff_margin_bits_r_din => [:ff_margin_bits_r, :din]
  port :clk => [:ff_margin_bits_r, :clk]
  port :arst_l => [:ff_margin_bits_r, :rst_l]
  port [:ff_margin_bits_r, :q] => :ff_margin_bits_r_q

  instance :ff_perf_cntl_reg, DffrleNs215, SIZE: 8
  port :que_perf_cntl_reg_in => [:ff_perf_cntl_reg, :din]
  port :rst_l => [:ff_perf_cntl_reg, :rst_l]
  port :que_perf_cntl_reg_en => [:ff_perf_cntl_reg, :en]
  port :clk => [:ff_perf_cntl_reg, :clk]
  port [:ff_perf_cntl_reg, :q] => :que_perf_cntl_reg

  instance :ff_crit_sig, DffNs208, SIZE: 12
  port :ff_crit_sig_din => [:ff_crit_sig, :din]
  port :clk => [:ff_crit_sig, :clk]
  port [:ff_crit_sig, :q] => :ff_crit_sig_q

  instance :ff_perf_cnt0_reg, DffrleNs, SIZE: 32
  port :que_perf_cnt0_reg_in => [:ff_perf_cnt0_reg, :din]
  port :rst_l => [:ff_perf_cnt0_reg, :rst_l]
  port :que_perf_cnt0_reg_en => [:ff_perf_cnt0_reg, :en]
  port :clk => [:ff_perf_cnt0_reg, :clk]
  port [:ff_perf_cnt0_reg, :q] => :que_perf_cnt0_reg

  instance :ff_perf_cnt1_reg, DffrleNs, SIZE: 32
  port :que_perf_cnt1_reg_in => [:ff_perf_cnt1_reg, :din]
  port :rst_l => [:ff_perf_cnt1_reg, :rst_l]
  port :que_perf_cnt1_reg_en => [:ff_perf_cnt1_reg, :en]
  port :clk => [:ff_perf_cnt1_reg, :clk]
  port [:ff_perf_cnt1_reg, :q] => :que_perf_cnt1_reg

  sequential clock: :clk,
             initial_values: { boot_clocks: 0, boot_init: 0, boot_idle: 0 } do
    boot_clocks <= lit(1, width: 1)
    boot_init <= mux(((que_pos == lit(0, width: 5)) & (~que_hw_selfrsh)), lit(1, width: 1), mux((que_pos == lit(1, width: 5)), lit(0, width: 1), boot_init))
    boot_idle <= (que_pos == lit(14, width: 5))
  end

  behavior do
    start_ddr <= (fast_boot & boot_init)
    que_wr_addr_b0 <= cat(
      (((wqb0entry4wren | wqb0entry5wren) | wqb0entry6wren) | wqb0entry7wren),
      (((wqb0entry7wren | wqb0entry6wren) | wqb0entry3wren) | wqb0entry2wren),
      (((wqb0entry7wren | wqb0entry5wren) | wqb0entry3wren) | wqb0entry1wren)
    )
    que_rd_addr_in <= cat(
      (((rqb0entry4wren | rqb0entry5wren) | rqb0entry6wren) | rqb0entry7wren),
      (((rqb0entry7wren | rqb0entry6wren) | rqb0entry3wren) | rqb0entry2wren),
      (((rqb0entry7wren | rqb0entry5wren) | rqb0entry3wren) | rqb0entry1wren)
    )
    rqb0entry0wren <= ((~readqbank0vld0) & que_rd_req)
    rqb0entry1wren <= (((~readqbank0vld1) & readqbank0vld0) & que_rd_req)
    rqb0entry2wren <= ((((~readqbank0vld2) & readqbank0vld1) & readqbank0vld0) & que_rd_req)
    rqb0entry3wren <= (((((~readqbank0vld3) & readqbank0vld2) & readqbank0vld1) & readqbank0vld0) & que_rd_req)
    rqb0entry4wren <= ((((((~readqbank0vld4) & readqbank0vld3) & readqbank0vld2) & readqbank0vld1) & readqbank0vld0) & que_rd_req)
    _rqb0entry5wren_1 = ((((((~readqbank0vld5) & readqbank0vld4) & readqbank0vld3) & readqbank0vld2) & readqbank0vld1) & readqbank0vld0)
    rqb0entry5wren <= (_rqb0entry5wren_1 & que_rd_req)
    _rqb0entry6wren_2 = ((((((~readqbank0vld6) & readqbank0vld5) & readqbank0vld4) & readqbank0vld3) & readqbank0vld2) & readqbank0vld1)
    rqb0entry6wren <= ((_rqb0entry6wren_2 & readqbank0vld0) & que_rd_req)
    _rqb0entry7wren_3 = ((((((~readqbank0vld7) & readqbank0vld6) & readqbank0vld5) & readqbank0vld4) & readqbank0vld3) & readqbank0vld2)
    rqb0entry7wren <= (((_rqb0entry7wren_3 & readqbank0vld1) & readqbank0vld0) & que_rd_req)
    wqb0entry0wren <= (((~writeqbank0vld0) & que_wr_req) & (~que_wr_addr0[32]))
    wqb0entry1wren <= ((((~writeqbank0vld1) & writeqbank0vld0) & que_wr_req) & (~que_wr_addr0[32]))
    wqb0entry2wren <= (((((~writeqbank0vld2) & writeqbank0vld1) & writeqbank0vld0) & que_wr_req) & (~que_wr_addr0[32]))
    wqb0entry3wren <= ((((((~writeqbank0vld3) & writeqbank0vld2) & writeqbank0vld1) & writeqbank0vld0) & que_wr_req) & (~que_wr_addr0[32]))
    _wqb0entry4wren_4 = (((((~writeqbank0vld4) & writeqbank0vld3) & writeqbank0vld2) & writeqbank0vld1) & writeqbank0vld0)
    wqb0entry4wren <= ((_wqb0entry4wren_4 & que_wr_req) & (~que_wr_addr0[32]))
    _wqb0entry5wren_5 = (((((~writeqbank0vld5) & writeqbank0vld4) & writeqbank0vld3) & writeqbank0vld2) & writeqbank0vld1)
    wqb0entry5wren <= (((_wqb0entry5wren_5 & writeqbank0vld0) & que_wr_req) & (~que_wr_addr0[32]))
    _wqb0entry6wren_6 = (((((~writeqbank0vld6) & writeqbank0vld5) & writeqbank0vld4) & writeqbank0vld3) & writeqbank0vld2)
    wqb0entry6wren <= ((((_wqb0entry6wren_6 & writeqbank0vld1) & writeqbank0vld0) & que_wr_req) & (~que_wr_addr0[32]))
    _wqb0entry7wren_7 = (((((~writeqbank0vld7) & writeqbank0vld6) & writeqbank0vld5) & writeqbank0vld4) & writeqbank0vld3)
    wqb0entry7wren <= (((((_wqb0entry7wren_7 & writeqbank0vld2) & writeqbank0vld1) & writeqbank0vld0) & que_wr_req) & (~que_wr_addr0[32]))
    que_b0_rd_picked_in <= ((que_b0_rd_picked & (~que_b0_cmd_picked)) & (que_channel_picked_internal == que_channel_disabled))
    _readqbank0vld0reset_8 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(0, width: 4)) & (~que_scrb_picked_d1))
    _readqbank0vld0reset_9 = ((_readqbank0vld0reset_8 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    readqbank0vld0reset <= ((~rst_l) | _readqbank0vld0reset_9)
    _readqbank0vld1reset_10 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(1, width: 4)) & (~que_scrb_picked_d1))
    _readqbank0vld1reset_11 = ((_readqbank0vld1reset_10 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    readqbank0vld1reset <= ((~rst_l) | _readqbank0vld1reset_11)
    _readqbank0vld2reset_12 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(2, width: 4)) & (~que_scrb_picked_d1))
    _readqbank0vld2reset_13 = ((_readqbank0vld2reset_12 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    readqbank0vld2reset <= ((~rst_l) | _readqbank0vld2reset_13)
    _readqbank0vld3reset_14 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(3, width: 4)) & (~que_scrb_picked_d1))
    _readqbank0vld3reset_15 = ((_readqbank0vld3reset_14 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    readqbank0vld3reset <= ((~rst_l) | _readqbank0vld3reset_15)
    _readqbank0vld4reset_16 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(4, width: 4)) & (~que_scrb_picked_d1))
    _readqbank0vld4reset_17 = ((_readqbank0vld4reset_16 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    readqbank0vld4reset <= ((~rst_l) | _readqbank0vld4reset_17)
    _readqbank0vld5reset_18 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(5, width: 4)) & (~que_scrb_picked_d1))
    _readqbank0vld5reset_19 = ((_readqbank0vld5reset_18 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    readqbank0vld5reset <= ((~rst_l) | _readqbank0vld5reset_19)
    _readqbank0vld6reset_20 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(6, width: 4)) & (~que_scrb_picked_d1))
    _readqbank0vld6reset_21 = ((_readqbank0vld6reset_20 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    readqbank0vld6reset <= ((~rst_l) | _readqbank0vld6reset_21)
    _readqbank0vld7reset_22 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(7, width: 4)) & (~que_scrb_picked_d1))
    _readqbank0vld7reset_23 = ((_readqbank0vld7reset_22 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    readqbank0vld7reset <= ((~rst_l) | _readqbank0vld7reset_23)
    _writeqbank0vld0reset_arb_24 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(8, width: 4)) & (~que_scrb_picked_d1))
    _writeqbank0vld0reset_arb_25 = ((_writeqbank0vld0reset_arb_24 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    writeqbank0vld0reset_arb <= ((~rst_l) | _writeqbank0vld0reset_arb_25)
    _writeqbank0vld1reset_arb_26 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(9, width: 4)) & (~que_scrb_picked_d1))
    _writeqbank0vld1reset_arb_27 = ((_writeqbank0vld1reset_arb_26 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    writeqbank0vld1reset_arb <= ((~rst_l) | _writeqbank0vld1reset_arb_27)
    _writeqbank0vld2reset_arb_28 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(10, width: 4)) & (~que_scrb_picked_d1))
    _writeqbank0vld2reset_arb_29 = ((_writeqbank0vld2reset_arb_28 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    writeqbank0vld2reset_arb <= ((~rst_l) | _writeqbank0vld2reset_arb_29)
    _writeqbank0vld3reset_arb_30 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(11, width: 4)) & (~que_scrb_picked_d1))
    _writeqbank0vld3reset_arb_31 = ((_writeqbank0vld3reset_arb_30 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    writeqbank0vld3reset_arb <= ((~rst_l) | _writeqbank0vld3reset_arb_31)
    _writeqbank0vld4reset_arb_32 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(12, width: 4)) & (~que_scrb_picked_d1))
    _writeqbank0vld4reset_arb_33 = ((_writeqbank0vld4reset_arb_32 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    writeqbank0vld4reset_arb <= ((~rst_l) | _writeqbank0vld4reset_arb_33)
    _writeqbank0vld5reset_arb_34 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(13, width: 4)) & (~que_scrb_picked_d1))
    _writeqbank0vld5reset_arb_35 = ((_writeqbank0vld5reset_arb_34 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    writeqbank0vld5reset_arb <= ((~rst_l) | _writeqbank0vld5reset_arb_35)
    _writeqbank0vld6reset_arb_36 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(14, width: 4)) & (~que_scrb_picked_d1))
    _writeqbank0vld6reset_arb_37 = ((_writeqbank0vld6reset_arb_36 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    writeqbank0vld6reset_arb <= ((~rst_l) | _writeqbank0vld6reset_arb_37)
    _writeqbank0vld7reset_arb_38 = ((cat(que_b0_cmd_picked_d1, que_b0_index_picked_d1) == lit(15, width: 4)) & (~que_scrb_picked_d1))
    _writeqbank0vld7reset_arb_39 = ((_writeqbank0vld7reset_arb_38 & reduce_or(que_ras_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    writeqbank0vld7reset_arb <= ((~rst_l) | _writeqbank0vld7reset_arb_39)
    _writeqbank0vld0reset_40 = ((((que_index01_picked == lit(8, width: 4)) & que_wr_picked) & (~que_bypass_scrb_data)) & (que_cas_ch01_picked == que_channel_disabled))
    writeqbank0vld0reset <= ((~rst_l) | _writeqbank0vld0reset_40)
    _writeqbank0vld1reset_41 = ((((que_index01_picked == lit(9, width: 4)) & que_wr_picked) & (~que_bypass_scrb_data)) & (que_cas_ch01_picked == que_channel_disabled))
    writeqbank0vld1reset <= ((~rst_l) | _writeqbank0vld1reset_41)
    _writeqbank0vld2reset_42 = ((((que_index01_picked == lit(10, width: 4)) & que_wr_picked) & (~que_bypass_scrb_data)) & (que_cas_ch01_picked == que_channel_disabled))
    writeqbank0vld2reset <= ((~rst_l) | _writeqbank0vld2reset_42)
    _writeqbank0vld3reset_43 = ((((que_index01_picked == lit(11, width: 4)) & que_wr_picked) & (~que_bypass_scrb_data)) & (que_cas_ch01_picked == que_channel_disabled))
    writeqbank0vld3reset <= ((~rst_l) | _writeqbank0vld3reset_43)
    _writeqbank0vld4reset_44 = ((((que_index01_picked == lit(12, width: 4)) & que_wr_picked) & (~que_bypass_scrb_data)) & (que_cas_ch01_picked == que_channel_disabled))
    writeqbank0vld4reset <= ((~rst_l) | _writeqbank0vld4reset_44)
    _writeqbank0vld5reset_45 = ((((que_index01_picked == lit(13, width: 4)) & que_wr_picked) & (~que_bypass_scrb_data)) & (que_cas_ch01_picked == que_channel_disabled))
    writeqbank0vld5reset <= ((~rst_l) | _writeqbank0vld5reset_45)
    _writeqbank0vld6reset_46 = ((((que_index01_picked == lit(14, width: 4)) & que_wr_picked) & (~que_bypass_scrb_data)) & (que_cas_ch01_picked == que_channel_disabled))
    writeqbank0vld6reset <= ((~rst_l) | _writeqbank0vld6reset_46)
    _writeqbank0vld7reset_47 = ((((que_index01_picked == lit(15, width: 4)) & que_wr_picked) & (~que_bypass_scrb_data)) & (que_cas_ch01_picked == que_channel_disabled))
    writeqbank0vld7reset <= ((~rst_l) | _writeqbank0vld7reset_47)
    que_this_channel_picked_d1 <= (que_channel_picked_internal_d1 == que_channel_disabled)
    _que_rd_ras_picked_d1_48 = (((~que_scrb_picked_d1) & ((~que_b0_wr_index_pend_d1) & que_b0_rd_picked_d1)) & que_this_channel_picked_d1)
    que_rd_ras_picked_d1 <= (_que_rd_ras_picked_d1_48 & reduce_or(que_ras_picked_d1))
    _que_b0_rdq_full_49 = (((((readqbank0vld7 & readqbank0vld6) & readqbank0vld5) & readqbank0vld4) & readqbank0vld3) & readqbank0vld2)
    que_b0_rdq_full <= ((_que_b0_rdq_full_49 & readqbank0vld1) & readqbank0vld0)
    que_b0_rd_index <= cat(que_rd_addr0[35], que_rd_addr0[33], que_rd_addr_in, que_rd_addr0[2..0])
    _que_b0_index_en_50 = ((que_ras_bank_picked_en & (que_channel_picked_internal == que_channel_disabled)) & (~((que_scrb_picked | que_b0_rd_picked) | que_b0_wr_picked)))
    que_b0_index_en <= ((que_rd_req & (~que_b0_rdq_full)) & (~_que_b0_index_en_50))
    _que_b0_index0_en_51 = ((((~que_rd_ras_picked_d2) | (que_b0_index_en_d1 & que_rd_ras_picked_d2)) & que_b0_index7_en_d1) & (que_b0_indx6_val_d1 == que_ras_picked_d1))
    _que_b0_index0_en_52 = ((_que_rd_ras_picked_d1_48 & reduce_or(que_ras_picked_d1)) & ((que_b0_indx7_val_d1 == que_ras_picked_d1) | _que_b0_index0_en_51))
    _que_b0_index0_en_53 = ((((~que_rd_ras_picked_d2) | (que_b0_index_en_d1 & que_rd_ras_picked_d2)) & que_b0_index6_en_d1) & (que_b0_indx5_val_d1 == que_ras_picked_d1))
    _que_b0_index0_en_54 = ((_que_rd_ras_picked_d1_48 & reduce_or(que_ras_picked_d1)) & ((que_b0_indx6_val_d1 == que_ras_picked_d1) | _que_b0_index0_en_53))
    _que_b0_index0_en_55 = ((((~que_rd_ras_picked_d2) | (que_b0_index_en_d1 & que_rd_ras_picked_d2)) & que_b0_index5_en_d1) & (que_b0_indx4_val_d1 == que_ras_picked_d1))
    _que_b0_index0_en_56 = ((_que_rd_ras_picked_d1_48 & reduce_or(que_ras_picked_d1)) & ((que_b0_indx5_val_d1 == que_ras_picked_d1) | _que_b0_index0_en_55))
    _que_b0_index0_en_57 = ((((~que_rd_ras_picked_d2) | (que_b0_index_en_d1 & que_rd_ras_picked_d2)) & que_b0_index4_en_d1) & (que_b0_indx3_val_d1 == que_ras_picked_d1))
    _que_b0_index0_en_58 = ((_que_rd_ras_picked_d1_48 & reduce_or(que_ras_picked_d1)) & ((que_b0_indx4_val_d1 == que_ras_picked_d1) | _que_b0_index0_en_57))
    _que_b0_index0_en_59 = ((((~que_rd_ras_picked_d2) | (que_b0_index_en_d1 & que_rd_ras_picked_d2)) & que_b0_index3_en_d1) & (que_b0_indx2_val_d1 == que_ras_picked_d1))
    _que_b0_index0_en_60 = ((_que_rd_ras_picked_d1_48 & reduce_or(que_ras_picked_d1)) & ((que_b0_indx3_val_d1 == que_ras_picked_d1) | _que_b0_index0_en_59))
    _que_b0_index0_en_61 = ((((~que_rd_ras_picked_d2) | (que_b0_index_en_d1 & que_rd_ras_picked_d2)) & que_b0_index2_en_d1) & (que_b0_indx1_val_d1 == que_ras_picked_d1))
    _que_b0_index0_en_62 = ((_que_rd_ras_picked_d1_48 & reduce_or(que_ras_picked_d1)) & ((que_b0_indx2_val_d1 == que_ras_picked_d1) | _que_b0_index0_en_61))
    _que_b0_index0_en_63 = ((((~que_rd_ras_picked_d2) | (que_b0_index_en_d1 & que_rd_ras_picked_d2)) & que_b0_index1_en_d1) & (que_b0_indx0_val_d1 == que_ras_picked_d1))
    _que_b0_index0_en_64 = ((_que_rd_ras_picked_d1_48 & reduce_or(que_ras_picked_d1)) & ((que_b0_indx1_val_d1 == que_ras_picked_d1) | _que_b0_index0_en_63))
    _que_b0_index0_en_65 = ((_que_rd_ras_picked_d1_48 & reduce_or(que_ras_picked_d1)) & (que_b0_indx0_val_d1 == que_ras_picked_d1))
    _que_b0_index0_en_66 = mux((~b0_collapse_fifo_ent5_val_q), lit(1, width: 1), mux((~b0_collapse_fifo_ent6_val_q), lit(1, width: 1), (~b0_collapse_fifo_ent7_val_q)))
    _que_b0_index0_en_67 = mux((~b0_collapse_fifo_ent3_val_q), lit(1, width: 1), mux((~b0_collapse_fifo_ent4_val_q), lit(1, width: 1), _que_b0_index0_en_66))
    _que_b0_index0_en_68 = mux((~b0_collapse_fifo_ent1_val_q), lit(1, width: 1), mux((~b0_collapse_fifo_ent2_val_q), lit(1, width: 1), _que_b0_index0_en_67))
    _que_b0_index0_en_69 = mux(que_b0_index_en, mux((~b0_collapse_fifo_ent0_val_q), lit(1, width: 1), _que_b0_index0_en_68), lit(0, width: 1))
    _que_b0_index0_en_70 = mux(_que_b0_index0_en_64, que_b0_index_en, mux(_que_b0_index0_en_65, lit(1, width: 1), _que_b0_index0_en_69))
    _que_b0_index0_en_71 = mux(_que_b0_index0_en_60, que_b0_index_en, mux(_que_b0_index0_en_62, que_b0_index_en, _que_b0_index0_en_70))
    _que_b0_index0_en_72 = mux(_que_b0_index0_en_56, que_b0_index_en, mux(_que_b0_index0_en_58, que_b0_index_en, _que_b0_index0_en_71))
    que_b0_index0_en <= mux(_que_b0_index0_en_52, que_b0_index_en, mux(_que_b0_index0_en_54, que_b0_index_en, _que_b0_index0_en_72))
    _que_b0_index1_en_73 = mux(_que_b0_index0_en_65, lit(0, width: 1), mux(que_b0_index_en, _que_b0_index0_en_68, lit(0, width: 1)))
    _que_b0_index1_en_74 = mux(_que_b0_index0_en_62, que_b0_index_en, mux(_que_b0_index0_en_64, lit(1, width: 1), _que_b0_index1_en_73))
    _que_b0_index1_en_75 = mux(_que_b0_index0_en_58, que_b0_index_en, mux(_que_b0_index0_en_60, que_b0_index_en, _que_b0_index1_en_74))
    _que_b0_index1_en_76 = mux(_que_b0_index0_en_54, que_b0_index_en, mux(_que_b0_index0_en_56, que_b0_index_en, _que_b0_index1_en_75))
    que_b0_index1_en <= mux(_que_b0_index0_en_52, que_b0_index_en, _que_b0_index1_en_76)
    _que_b0_index2_en_77 = mux(que_b0_index_en, mux((~b0_collapse_fifo_ent2_val_q), lit(1, width: 1), _que_b0_index0_en_67), lit(0, width: 1))
    _que_b0_index2_en_78 = mux(_que_b0_index0_en_64, lit(0, width: 1), mux(_que_b0_index0_en_65, lit(0, width: 1), _que_b0_index2_en_77))
    _que_b0_index2_en_79 = mux(_que_b0_index0_en_60, que_b0_index_en, mux(_que_b0_index0_en_62, lit(1, width: 1), _que_b0_index2_en_78))
    _que_b0_index2_en_80 = mux(_que_b0_index0_en_56, que_b0_index_en, mux(_que_b0_index0_en_58, que_b0_index_en, _que_b0_index2_en_79))
    que_b0_index2_en <= mux(_que_b0_index0_en_52, que_b0_index_en, mux(_que_b0_index0_en_54, que_b0_index_en, _que_b0_index2_en_80))
    _que_b0_index3_en_81 = mux(_que_b0_index0_en_65, lit(0, width: 1), mux(que_b0_index_en, _que_b0_index0_en_67, lit(0, width: 1)))
    _que_b0_index3_en_82 = mux(_que_b0_index0_en_62, lit(0, width: 1), mux(_que_b0_index0_en_64, lit(0, width: 1), _que_b0_index3_en_81))
    _que_b0_index3_en_83 = mux(_que_b0_index0_en_58, que_b0_index_en, mux(_que_b0_index0_en_60, lit(1, width: 1), _que_b0_index3_en_82))
    _que_b0_index3_en_84 = mux(_que_b0_index0_en_54, que_b0_index_en, mux(_que_b0_index0_en_56, que_b0_index_en, _que_b0_index3_en_83))
    que_b0_index3_en <= mux(_que_b0_index0_en_52, que_b0_index_en, _que_b0_index3_en_84)
    _que_b0_index4_en_85 = mux(que_b0_index_en, mux((~b0_collapse_fifo_ent4_val_q), lit(1, width: 1), _que_b0_index0_en_66), lit(0, width: 1))
    _que_b0_index4_en_86 = mux(_que_b0_index0_en_64, lit(0, width: 1), mux(_que_b0_index0_en_65, lit(0, width: 1), _que_b0_index4_en_85))
    _que_b0_index4_en_87 = mux(_que_b0_index0_en_60, lit(0, width: 1), mux(_que_b0_index0_en_62, lit(0, width: 1), _que_b0_index4_en_86))
    _que_b0_index4_en_88 = mux(_que_b0_index0_en_56, que_b0_index_en, mux(_que_b0_index0_en_58, lit(1, width: 1), _que_b0_index4_en_87))
    que_b0_index4_en <= mux(_que_b0_index0_en_52, que_b0_index_en, mux(_que_b0_index0_en_54, que_b0_index_en, _que_b0_index4_en_88))
    _que_b0_index5_en_89 = mux(_que_b0_index0_en_65, lit(0, width: 1), mux(que_b0_index_en, _que_b0_index0_en_66, lit(0, width: 1)))
    _que_b0_index5_en_90 = mux(_que_b0_index0_en_62, lit(0, width: 1), mux(_que_b0_index0_en_64, lit(0, width: 1), _que_b0_index5_en_89))
    _que_b0_index5_en_91 = mux(_que_b0_index0_en_58, lit(0, width: 1), mux(_que_b0_index0_en_60, lit(0, width: 1), _que_b0_index5_en_90))
    _que_b0_index5_en_92 = mux(_que_b0_index0_en_54, que_b0_index_en, mux(_que_b0_index0_en_56, lit(1, width: 1), _que_b0_index5_en_91))
    que_b0_index5_en <= mux(_que_b0_index0_en_52, que_b0_index_en, _que_b0_index5_en_92)
    _que_b0_index6_en_93 = mux(que_b0_index_en, mux((~b0_collapse_fifo_ent6_val_q), lit(1, width: 1), (~b0_collapse_fifo_ent7_val_q)), lit(0, width: 1))
    _que_b0_index6_en_94 = mux(_que_b0_index0_en_64, lit(0, width: 1), mux(_que_b0_index0_en_65, lit(0, width: 1), _que_b0_index6_en_93))
    _que_b0_index6_en_95 = mux(_que_b0_index0_en_60, lit(0, width: 1), mux(_que_b0_index0_en_62, lit(0, width: 1), _que_b0_index6_en_94))
    _que_b0_index6_en_96 = mux(_que_b0_index0_en_56, lit(0, width: 1), mux(_que_b0_index0_en_58, lit(0, width: 1), _que_b0_index6_en_95))
    que_b0_index6_en <= mux(_que_b0_index0_en_52, que_b0_index_en, mux(_que_b0_index0_en_54, lit(1, width: 1), _que_b0_index6_en_96))
    _que_b0_index7_en_97 = mux(_que_b0_index0_en_65, lit(0, width: 1), mux(que_b0_index_en, (~b0_collapse_fifo_ent7_val_q), lit(0, width: 1)))
    _que_b0_index7_en_98 = mux(_que_b0_index0_en_62, lit(0, width: 1), mux(_que_b0_index0_en_64, lit(0, width: 1), _que_b0_index7_en_97))
    _que_b0_index7_en_99 = mux(_que_b0_index0_en_58, lit(0, width: 1), mux(_que_b0_index0_en_60, lit(0, width: 1), _que_b0_index7_en_98))
    _que_b0_index7_en_100 = mux(_que_b0_index0_en_54, lit(0, width: 1), mux(_que_b0_index0_en_56, lit(0, width: 1), _que_b0_index7_en_99))
    que_b0_index7_en <= mux(_que_b0_index0_en_52, lit(1, width: 1), _que_b0_index7_en_100)
    _que_b0_index7_val_in_101 = mux(que_b0_index_en, mux((~b0_collapse_fifo_ent7_val_q), b0_collapse_fifo_ent6_val_q, b0_collapse_fifo_ent7_val_q), b0_collapse_fifo_ent7_val_q)
    _que_b0_index7_val_in_102 = mux(_que_b0_index0_en_64, b0_collapse_fifo_ent7_val_q, mux(_que_b0_index0_en_65, b0_collapse_fifo_ent7_val_q, _que_b0_index7_val_in_101))
    _que_b0_index7_val_in_103 = mux(_que_b0_index0_en_60, b0_collapse_fifo_ent7_val_q, mux(_que_b0_index0_en_62, b0_collapse_fifo_ent7_val_q, _que_b0_index7_val_in_102))
    _que_b0_index7_val_in_104 = mux(_que_b0_index0_en_56, b0_collapse_fifo_ent7_val_q, mux(_que_b0_index0_en_58, b0_collapse_fifo_ent7_val_q, _que_b0_index7_val_in_103))
    que_b0_index7_val_in <= mux(_que_b0_index0_en_52, mux(que_b0_index_en, b0_collapse_fifo_ent6_val_q, lit(0, width: 1)), mux(_que_b0_index0_en_54, b0_collapse_fifo_ent7_val_q, _que_b0_index7_val_in_104))
    _que_b0_index6_val_in_105 = mux((~b0_collapse_fifo_ent6_val_q), b0_collapse_fifo_ent5_val_q, mux((~b0_collapse_fifo_ent7_val_q), b0_collapse_fifo_ent5_val_q, b0_collapse_fifo_ent6_val_q))
    _que_b0_index6_val_in_106 = mux(_que_b0_index0_en_65, b0_collapse_fifo_ent6_val_q, mux(que_b0_index_en, _que_b0_index6_val_in_105, b0_collapse_fifo_ent6_val_q))
    _que_b0_index6_val_in_107 = mux(_que_b0_index0_en_62, b0_collapse_fifo_ent6_val_q, mux(_que_b0_index0_en_64, b0_collapse_fifo_ent6_val_q, _que_b0_index6_val_in_106))
    _que_b0_index6_val_in_108 = mux(_que_b0_index0_en_58, b0_collapse_fifo_ent6_val_q, mux(_que_b0_index0_en_60, b0_collapse_fifo_ent6_val_q, _que_b0_index6_val_in_107))
    _que_b0_index6_val_in_109 = mux(_que_b0_index0_en_54, mux(que_b0_index_en, b0_collapse_fifo_ent5_val_q, lit(0, width: 1)), mux(_que_b0_index0_en_56, b0_collapse_fifo_ent6_val_q, _que_b0_index6_val_in_108))
    que_b0_index6_val_in <= mux(_que_b0_index0_en_52, mux(que_b0_index_en, b0_collapse_fifo_ent5_val_q, b0_collapse_fifo_ent6_val_q), _que_b0_index6_val_in_109)
    _que_b0_index5_val_in_110 = mux((~b0_collapse_fifo_ent6_val_q), b0_collapse_fifo_ent4_val_q, mux((~b0_collapse_fifo_ent7_val_q), b0_collapse_fifo_ent4_val_q, b0_collapse_fifo_ent5_val_q))
    _que_b0_index5_val_in_111 = mux(que_b0_index_en, mux((~b0_collapse_fifo_ent5_val_q), b0_collapse_fifo_ent4_val_q, _que_b0_index5_val_in_110), b0_collapse_fifo_ent5_val_q)
    _que_b0_index5_val_in_112 = mux(_que_b0_index0_en_64, b0_collapse_fifo_ent5_val_q, mux(_que_b0_index0_en_65, b0_collapse_fifo_ent5_val_q, _que_b0_index5_val_in_111))
    _que_b0_index5_val_in_113 = mux(_que_b0_index0_en_60, b0_collapse_fifo_ent5_val_q, mux(_que_b0_index0_en_62, b0_collapse_fifo_ent5_val_q, _que_b0_index5_val_in_112))
    _que_b0_index5_val_in_114 = mux(_que_b0_index0_en_56, mux(que_b0_index_en, b0_collapse_fifo_ent4_val_q, lit(0, width: 1)), mux(_que_b0_index0_en_58, b0_collapse_fifo_ent5_val_q, _que_b0_index5_val_in_113))
    _que_b0_index5_val_in_115 = mux(_que_b0_index0_en_54, mux(que_b0_index_en, b0_collapse_fifo_ent4_val_q, b0_collapse_fifo_ent5_val_q), _que_b0_index5_val_in_114)
    que_b0_index5_val_in <= mux(_que_b0_index0_en_52, mux(que_b0_index_en, b0_collapse_fifo_ent4_val_q, b0_collapse_fifo_ent5_val_q), _que_b0_index5_val_in_115)
    _que_b0_index4_val_in_116 = mux((~b0_collapse_fifo_ent6_val_q), b0_collapse_fifo_ent3_val_q, mux((~b0_collapse_fifo_ent7_val_q), b0_collapse_fifo_ent3_val_q, b0_collapse_fifo_ent4_val_q))
    _que_b0_index4_val_in_117 = mux((~b0_collapse_fifo_ent4_val_q), b0_collapse_fifo_ent3_val_q, mux((~b0_collapse_fifo_ent5_val_q), b0_collapse_fifo_ent3_val_q, _que_b0_index4_val_in_116))
    _que_b0_index4_val_in_118 = mux(_que_b0_index0_en_65, b0_collapse_fifo_ent4_val_q, mux(que_b0_index_en, _que_b0_index4_val_in_117, b0_collapse_fifo_ent4_val_q))
    _que_b0_index4_val_in_119 = mux(_que_b0_index0_en_62, b0_collapse_fifo_ent4_val_q, mux(_que_b0_index0_en_64, b0_collapse_fifo_ent4_val_q, _que_b0_index4_val_in_118))
    _que_b0_index4_val_in_120 = mux(_que_b0_index0_en_58, mux(que_b0_index_en, b0_collapse_fifo_ent3_val_q, lit(0, width: 1)), mux(_que_b0_index0_en_60, b0_collapse_fifo_ent4_val_q, _que_b0_index4_val_in_119))
    _que_b0_index4_val_in_121 = mux(_que_b0_index0_en_56, mux(que_b0_index_en, b0_collapse_fifo_ent3_val_q, b0_collapse_fifo_ent4_val_q), _que_b0_index4_val_in_120)
    _que_b0_index4_val_in_122 = mux(_que_b0_index0_en_54, mux(que_b0_index_en, b0_collapse_fifo_ent3_val_q, b0_collapse_fifo_ent4_val_q), _que_b0_index4_val_in_121)
    que_b0_index4_val_in <= mux(_que_b0_index0_en_52, mux(que_b0_index_en, b0_collapse_fifo_ent3_val_q, b0_collapse_fifo_ent4_val_q), _que_b0_index4_val_in_122)
    _que_b0_index3_val_in_123 = mux((~b0_collapse_fifo_ent6_val_q), b0_collapse_fifo_ent2_val_q, mux((~b0_collapse_fifo_ent7_val_q), b0_collapse_fifo_ent2_val_q, b0_collapse_fifo_ent3_val_q))
    _que_b0_index3_val_in_124 = mux((~b0_collapse_fifo_ent4_val_q), b0_collapse_fifo_ent2_val_q, mux((~b0_collapse_fifo_ent5_val_q), b0_collapse_fifo_ent2_val_q, _que_b0_index3_val_in_123))
    _que_b0_index3_val_in_125 = mux(que_b0_index_en, mux((~b0_collapse_fifo_ent3_val_q), b0_collapse_fifo_ent2_val_q, _que_b0_index3_val_in_124), b0_collapse_fifo_ent3_val_q)
    _que_b0_index3_val_in_126 = mux(_que_b0_index0_en_64, b0_collapse_fifo_ent3_val_q, mux(_que_b0_index0_en_65, b0_collapse_fifo_ent3_val_q, _que_b0_index3_val_in_125))
    _que_b0_index3_val_in_127 = mux(_que_b0_index0_en_60, mux(que_b0_index_en, b0_collapse_fifo_ent2_val_q, lit(0, width: 1)), mux(_que_b0_index0_en_62, b0_collapse_fifo_ent3_val_q, _que_b0_index3_val_in_126))
    _que_b0_index3_val_in_128 = mux(_que_b0_index0_en_58, mux(que_b0_index_en, b0_collapse_fifo_ent2_val_q, b0_collapse_fifo_ent3_val_q), _que_b0_index3_val_in_127)
    _que_b0_index3_val_in_129 = mux(_que_b0_index0_en_56, mux(que_b0_index_en, b0_collapse_fifo_ent2_val_q, b0_collapse_fifo_ent3_val_q), _que_b0_index3_val_in_128)
    _que_b0_index3_val_in_130 = mux(_que_b0_index0_en_54, mux(que_b0_index_en, b0_collapse_fifo_ent2_val_q, b0_collapse_fifo_ent3_val_q), _que_b0_index3_val_in_129)
    que_b0_index3_val_in <= mux(_que_b0_index0_en_52, mux(que_b0_index_en, b0_collapse_fifo_ent2_val_q, b0_collapse_fifo_ent3_val_q), _que_b0_index3_val_in_130)
    _que_b0_index2_val_in_131 = mux((~b0_collapse_fifo_ent6_val_q), b0_collapse_fifo_ent1_val_q, mux((~b0_collapse_fifo_ent7_val_q), b0_collapse_fifo_ent1_val_q, b0_collapse_fifo_ent2_val_q))
    _que_b0_index2_val_in_132 = mux((~b0_collapse_fifo_ent4_val_q), b0_collapse_fifo_ent1_val_q, mux((~b0_collapse_fifo_ent5_val_q), b0_collapse_fifo_ent1_val_q, _que_b0_index2_val_in_131))
    _que_b0_index2_val_in_133 = mux((~b0_collapse_fifo_ent2_val_q), b0_collapse_fifo_ent1_val_q, mux((~b0_collapse_fifo_ent3_val_q), b0_collapse_fifo_ent1_val_q, _que_b0_index2_val_in_132))
    _que_b0_index2_val_in_134 = mux(_que_b0_index0_en_65, b0_collapse_fifo_ent2_val_q, mux(que_b0_index_en, _que_b0_index2_val_in_133, b0_collapse_fifo_ent2_val_q))
    _que_b0_index2_val_in_135 = mux(_que_b0_index0_en_62, mux(que_b0_index_en, b0_collapse_fifo_ent1_val_q, lit(0, width: 1)), mux(_que_b0_index0_en_64, b0_collapse_fifo_ent2_val_q, _que_b0_index2_val_in_134))
    _que_b0_index2_val_in_136 = mux(_que_b0_index0_en_60, mux(que_b0_index_en, b0_collapse_fifo_ent1_val_q, b0_collapse_fifo_ent2_val_q), _que_b0_index2_val_in_135)
    _que_b0_index2_val_in_137 = mux(_que_b0_index0_en_58, mux(que_b0_index_en, b0_collapse_fifo_ent1_val_q, b0_collapse_fifo_ent2_val_q), _que_b0_index2_val_in_136)
    _que_b0_index2_val_in_138 = mux(_que_b0_index0_en_56, mux(que_b0_index_en, b0_collapse_fifo_ent1_val_q, b0_collapse_fifo_ent2_val_q), _que_b0_index2_val_in_137)
    _que_b0_index2_val_in_139 = mux(_que_b0_index0_en_54, mux(que_b0_index_en, b0_collapse_fifo_ent1_val_q, b0_collapse_fifo_ent2_val_q), _que_b0_index2_val_in_138)
    que_b0_index2_val_in <= mux(_que_b0_index0_en_52, mux(que_b0_index_en, b0_collapse_fifo_ent1_val_q, b0_collapse_fifo_ent2_val_q), _que_b0_index2_val_in_139)
    _que_b0_index1_val_in_140 = mux((~b0_collapse_fifo_ent6_val_q), b0_collapse_fifo_ent0_val_q, mux((~b0_collapse_fifo_ent7_val_q), b0_collapse_fifo_ent0_val_q, b0_collapse_fifo_ent1_val_q))
    _que_b0_index1_val_in_141 = mux((~b0_collapse_fifo_ent4_val_q), b0_collapse_fifo_ent0_val_q, mux((~b0_collapse_fifo_ent5_val_q), b0_collapse_fifo_ent0_val_q, _que_b0_index1_val_in_140))
    _que_b0_index1_val_in_142 = mux((~b0_collapse_fifo_ent2_val_q), b0_collapse_fifo_ent0_val_q, mux((~b0_collapse_fifo_ent3_val_q), b0_collapse_fifo_ent0_val_q, _que_b0_index1_val_in_141))
    _que_b0_index1_val_in_143 = mux(que_b0_index_en, mux((~b0_collapse_fifo_ent1_val_q), b0_collapse_fifo_ent0_val_q, _que_b0_index1_val_in_142), b0_collapse_fifo_ent1_val_q)
    _que_b0_index1_val_in_144 = mux(_que_b0_index0_en_64, mux(que_b0_index_en, b0_collapse_fifo_ent0_val_q, lit(0, width: 1)), mux(_que_b0_index0_en_65, b0_collapse_fifo_ent1_val_q, _que_b0_index1_val_in_143))
    _que_b0_index1_val_in_145 = mux(_que_b0_index0_en_62, mux(que_b0_index_en, b0_collapse_fifo_ent0_val_q, b0_collapse_fifo_ent1_val_q), _que_b0_index1_val_in_144)
    _que_b0_index1_val_in_146 = mux(_que_b0_index0_en_60, mux(que_b0_index_en, b0_collapse_fifo_ent0_val_q, b0_collapse_fifo_ent1_val_q), _que_b0_index1_val_in_145)
    _que_b0_index1_val_in_147 = mux(_que_b0_index0_en_58, mux(que_b0_index_en, b0_collapse_fifo_ent0_val_q, b0_collapse_fifo_ent1_val_q), _que_b0_index1_val_in_146)
    _que_b0_index1_val_in_148 = mux(_que_b0_index0_en_56, mux(que_b0_index_en, b0_collapse_fifo_ent0_val_q, b0_collapse_fifo_ent1_val_q), _que_b0_index1_val_in_147)
    _que_b0_index1_val_in_149 = mux(_que_b0_index0_en_54, mux(que_b0_index_en, b0_collapse_fifo_ent0_val_q, b0_collapse_fifo_ent1_val_q), _que_b0_index1_val_in_148)
    que_b0_index1_val_in <= mux(_que_b0_index0_en_52, mux(que_b0_index_en, b0_collapse_fifo_ent0_val_q, b0_collapse_fifo_ent1_val_q), _que_b0_index1_val_in_149)
    _que_b0_index0_val_in_150 = mux((~b0_collapse_fifo_ent6_val_q), lit(1, width: 1), mux((~b0_collapse_fifo_ent7_val_q), lit(1, width: 1), b0_collapse_fifo_ent0_val_q))
    _que_b0_index0_val_in_151 = mux((~b0_collapse_fifo_ent4_val_q), lit(1, width: 1), mux((~b0_collapse_fifo_ent5_val_q), lit(1, width: 1), _que_b0_index0_val_in_150))
    _que_b0_index0_val_in_152 = mux((~b0_collapse_fifo_ent2_val_q), lit(1, width: 1), mux((~b0_collapse_fifo_ent3_val_q), lit(1, width: 1), _que_b0_index0_val_in_151))
    _que_b0_index0_val_in_153 = mux((~b0_collapse_fifo_ent0_val_q), lit(1, width: 1), mux((~b0_collapse_fifo_ent1_val_q), lit(1, width: 1), _que_b0_index0_val_in_152))
    _que_b0_index0_val_in_154 = mux(_que_b0_index0_en_65, que_b0_index_en, mux(que_b0_index_en, _que_b0_index0_val_in_153, b0_collapse_fifo_ent0_val_q))
    _que_b0_index0_val_in_155 = mux(_que_b0_index0_en_64, mux(que_b0_index_en, lit(1, width: 1), b0_collapse_fifo_ent0_val_q), _que_b0_index0_val_in_154)
    _que_b0_index0_val_in_156 = mux(_que_b0_index0_en_62, mux(que_b0_index_en, lit(1, width: 1), b0_collapse_fifo_ent0_val_q), _que_b0_index0_val_in_155)
    _que_b0_index0_val_in_157 = mux(_que_b0_index0_en_60, mux(que_b0_index_en, lit(1, width: 1), b0_collapse_fifo_ent0_val_q), _que_b0_index0_val_in_156)
    _que_b0_index0_val_in_158 = mux(_que_b0_index0_en_58, mux(que_b0_index_en, lit(1, width: 1), b0_collapse_fifo_ent0_val_q), _que_b0_index0_val_in_157)
    _que_b0_index0_val_in_159 = mux(_que_b0_index0_en_56, mux(que_b0_index_en, lit(1, width: 1), b0_collapse_fifo_ent0_val_q), _que_b0_index0_val_in_158)
    _que_b0_index0_val_in_160 = mux(_que_b0_index0_en_54, mux(que_b0_index_en, lit(1, width: 1), b0_collapse_fifo_ent0_val_q), _que_b0_index0_val_in_159)
    que_b0_index0_val_in <= mux(_que_b0_index0_en_52, mux(que_b0_index_en, lit(1, width: 1), b0_collapse_fifo_ent0_val_q), _que_b0_index0_val_in_160)
    _que_b0_wrq_full_161 = (((((writeqbank0vld7 & writeqbank0vld6) & writeqbank0vld5) & writeqbank0vld4) & writeqbank0vld3) & writeqbank0vld2)
    que_b0_wrq_full <= ((_que_b0_wrq_full_161 & writeqbank0vld1) & writeqbank0vld0)
    que_b0_wr_index <= cat(que_wr_addr0[35], que_wr_addr0[33], que_wr_addr_b0, que_wr_addr0[2..0])
    que_b0_wr_index_en <= ((que_wr_req & (~que_wr_addr0[32])) & (~que_b0_wrq_full))
    _que_wr_ras_picked_d1_162 = ((~que_scrb_picked_d1) & (que_b0_wr_index_pend_d1 | ((~que_b0_rd_picked_d1) & que_b0_wr_picked_d1)))
    que_wr_ras_picked_d1 <= ((_que_wr_ras_picked_d1_162 & que_this_channel_picked_d1) & reduce_or(que_ras_picked_d1))
    _que_b0_wr_index0_en_163 = (((~que_wr_ras_picked_d2) | (que_b0_wr_index_en_d1 & que_wr_ras_picked_d2)) & que_b0_wr_index7_en_d1)
    _que_b0_wr_index0_en_164 = ((que_b0_wr_indx7_val_d1 == que_ras_picked_d1) | (_que_b0_wr_index0_en_163 & (que_b0_wr_indx6_val_d1 == que_ras_picked_d1)))
    _que_b0_wr_index0_en_165 = (((_que_wr_ras_picked_d1_162 & que_this_channel_picked_d1) & reduce_or(que_ras_picked_d1)) & _que_b0_wr_index0_en_164)
    _que_b0_wr_index0_en_166 = (((~que_wr_ras_picked_d2) | (que_b0_wr_index_en_d1 & que_wr_ras_picked_d2)) & que_b0_wr_index6_en_d1)
    _que_b0_wr_index0_en_167 = ((que_b0_wr_indx6_val_d1 == que_ras_picked_d1) | (_que_b0_wr_index0_en_166 & (que_b0_wr_indx5_val_d1 == que_ras_picked_d1)))
    _que_b0_wr_index0_en_168 = (((_que_wr_ras_picked_d1_162 & que_this_channel_picked_d1) & reduce_or(que_ras_picked_d1)) & _que_b0_wr_index0_en_167)
    _que_b0_wr_index0_en_169 = (((~que_wr_ras_picked_d2) | (que_b0_wr_index_en_d1 & que_wr_ras_picked_d2)) & que_b0_wr_index5_en_d1)
    _que_b0_wr_index0_en_170 = ((que_b0_wr_indx5_val_d1 == que_ras_picked_d1) | (_que_b0_wr_index0_en_169 & (que_b0_wr_indx4_val_d1 == que_ras_picked_d1)))
    _que_b0_wr_index0_en_171 = (((_que_wr_ras_picked_d1_162 & que_this_channel_picked_d1) & reduce_or(que_ras_picked_d1)) & _que_b0_wr_index0_en_170)
    _que_b0_wr_index0_en_172 = (((~que_wr_ras_picked_d2) | (que_b0_wr_index_en_d1 & que_wr_ras_picked_d2)) & que_b0_wr_index4_en_d1)
    _que_b0_wr_index0_en_173 = ((que_b0_wr_indx4_val_d1 == que_ras_picked_d1) | (_que_b0_wr_index0_en_172 & (que_b0_wr_indx3_val_d1 == que_ras_picked_d1)))
    _que_b0_wr_index0_en_174 = (((_que_wr_ras_picked_d1_162 & que_this_channel_picked_d1) & reduce_or(que_ras_picked_d1)) & _que_b0_wr_index0_en_173)
    _que_b0_wr_index0_en_175 = (((~que_wr_ras_picked_d2) | (que_b0_wr_index_en_d1 & que_wr_ras_picked_d2)) & que_b0_wr_index3_en_d1)
    _que_b0_wr_index0_en_176 = ((que_b0_wr_indx3_val_d1 == que_ras_picked_d1) | (_que_b0_wr_index0_en_175 & (que_b0_wr_indx2_val_d1 == que_ras_picked_d1)))
    _que_b0_wr_index0_en_177 = (((_que_wr_ras_picked_d1_162 & que_this_channel_picked_d1) & reduce_or(que_ras_picked_d1)) & _que_b0_wr_index0_en_176)
    _que_b0_wr_index0_en_178 = (((~que_wr_ras_picked_d2) | (que_b0_wr_index_en_d1 & que_wr_ras_picked_d2)) & que_b0_wr_index2_en_d1)
    _que_b0_wr_index0_en_179 = ((que_b0_wr_indx2_val_d1 == que_ras_picked_d1) | (_que_b0_wr_index0_en_178 & (que_b0_wr_indx1_val_d1 == que_ras_picked_d1)))
    _que_b0_wr_index0_en_180 = (((_que_wr_ras_picked_d1_162 & que_this_channel_picked_d1) & reduce_or(que_ras_picked_d1)) & _que_b0_wr_index0_en_179)
    _que_b0_wr_index0_en_181 = (((~que_wr_ras_picked_d2) | (que_b0_wr_index_en_d1 & que_wr_ras_picked_d2)) & que_b0_wr_index1_en_d1)
    _que_b0_wr_index0_en_182 = ((que_b0_wr_indx1_val_d1 == que_ras_picked_d1) | (_que_b0_wr_index0_en_181 & (que_b0_wr_indx0_val_d1 == que_ras_picked_d1)))
    _que_b0_wr_index0_en_183 = (((_que_wr_ras_picked_d1_162 & que_this_channel_picked_d1) & reduce_or(que_ras_picked_d1)) & _que_b0_wr_index0_en_182)
    _que_b0_wr_index0_en_184 = (((_que_wr_ras_picked_d1_162 & que_this_channel_picked_d1) & reduce_or(que_ras_picked_d1)) & (que_b0_wr_indx0_val_d1 == que_ras_picked_d1))
    _que_b0_wr_index0_en_185 = mux((~b0_wr_collapse_fifo_ent5_val_q), lit(1, width: 1), mux((~b0_wr_collapse_fifo_ent6_val_q), lit(1, width: 1), (~b0_wr_collapse_fifo_ent7_val_q)))
    _que_b0_wr_index0_en_186 = mux((~b0_wr_collapse_fifo_ent3_val_q), lit(1, width: 1), mux((~b0_wr_collapse_fifo_ent4_val_q), lit(1, width: 1), _que_b0_wr_index0_en_185))
    _que_b0_wr_index0_en_187 = mux((~b0_wr_collapse_fifo_ent1_val_q), lit(1, width: 1), mux((~b0_wr_collapse_fifo_ent2_val_q), lit(1, width: 1), _que_b0_wr_index0_en_186))
    _que_b0_wr_index0_en_188 = mux(que_b0_wr_index_en, mux((~b0_wr_collapse_fifo_ent0_val_q), lit(1, width: 1), _que_b0_wr_index0_en_187), lit(0, width: 1))
    _que_b0_wr_index0_en_189 = mux(_que_b0_wr_index0_en_183, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_184, lit(1, width: 1), _que_b0_wr_index0_en_188))
    _que_b0_wr_index0_en_190 = mux(_que_b0_wr_index0_en_177, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_180, que_b0_wr_index_en, _que_b0_wr_index0_en_189))
    _que_b0_wr_index0_en_191 = mux(_que_b0_wr_index0_en_171, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_174, que_b0_wr_index_en, _que_b0_wr_index0_en_190))
    que_b0_wr_index0_en <= mux(_que_b0_wr_index0_en_165, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_168, que_b0_wr_index_en, _que_b0_wr_index0_en_191))
    _que_b0_wr_index1_en_192 = mux(_que_b0_wr_index0_en_184, lit(0, width: 1), mux(que_b0_wr_index_en, _que_b0_wr_index0_en_187, lit(0, width: 1)))
    _que_b0_wr_index1_en_193 = mux(_que_b0_wr_index0_en_180, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_183, lit(1, width: 1), _que_b0_wr_index1_en_192))
    _que_b0_wr_index1_en_194 = mux(_que_b0_wr_index0_en_174, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_177, que_b0_wr_index_en, _que_b0_wr_index1_en_193))
    _que_b0_wr_index1_en_195 = mux(_que_b0_wr_index0_en_168, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_171, que_b0_wr_index_en, _que_b0_wr_index1_en_194))
    que_b0_wr_index1_en <= mux(_que_b0_wr_index0_en_165, que_b0_wr_index_en, _que_b0_wr_index1_en_195)
    _que_b0_wr_index2_en_196 = mux(que_b0_wr_index_en, mux((~b0_wr_collapse_fifo_ent2_val_q), lit(1, width: 1), _que_b0_wr_index0_en_186), lit(0, width: 1))
    _que_b0_wr_index2_en_197 = mux(_que_b0_wr_index0_en_183, lit(0, width: 1), mux(_que_b0_wr_index0_en_184, lit(0, width: 1), _que_b0_wr_index2_en_196))
    _que_b0_wr_index2_en_198 = mux(_que_b0_wr_index0_en_177, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_180, lit(1, width: 1), _que_b0_wr_index2_en_197))
    _que_b0_wr_index2_en_199 = mux(_que_b0_wr_index0_en_171, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_174, que_b0_wr_index_en, _que_b0_wr_index2_en_198))
    que_b0_wr_index2_en <= mux(_que_b0_wr_index0_en_165, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_168, que_b0_wr_index_en, _que_b0_wr_index2_en_199))
    _que_b0_wr_index3_en_200 = mux(_que_b0_wr_index0_en_184, lit(0, width: 1), mux(que_b0_wr_index_en, _que_b0_wr_index0_en_186, lit(0, width: 1)))
    _que_b0_wr_index3_en_201 = mux(_que_b0_wr_index0_en_180, lit(0, width: 1), mux(_que_b0_wr_index0_en_183, lit(0, width: 1), _que_b0_wr_index3_en_200))
    _que_b0_wr_index3_en_202 = mux(_que_b0_wr_index0_en_174, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_177, lit(1, width: 1), _que_b0_wr_index3_en_201))
    _que_b0_wr_index3_en_203 = mux(_que_b0_wr_index0_en_168, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_171, que_b0_wr_index_en, _que_b0_wr_index3_en_202))
    que_b0_wr_index3_en <= mux(_que_b0_wr_index0_en_165, que_b0_wr_index_en, _que_b0_wr_index3_en_203)
    _que_b0_wr_index4_en_204 = mux(que_b0_wr_index_en, mux((~b0_wr_collapse_fifo_ent4_val_q), lit(1, width: 1), _que_b0_wr_index0_en_185), lit(0, width: 1))
    _que_b0_wr_index4_en_205 = mux(_que_b0_wr_index0_en_183, lit(0, width: 1), mux(_que_b0_wr_index0_en_184, lit(0, width: 1), _que_b0_wr_index4_en_204))
    _que_b0_wr_index4_en_206 = mux(_que_b0_wr_index0_en_177, lit(0, width: 1), mux(_que_b0_wr_index0_en_180, lit(0, width: 1), _que_b0_wr_index4_en_205))
    _que_b0_wr_index4_en_207 = mux(_que_b0_wr_index0_en_171, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_174, lit(1, width: 1), _que_b0_wr_index4_en_206))
    que_b0_wr_index4_en <= mux(_que_b0_wr_index0_en_165, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_168, que_b0_wr_index_en, _que_b0_wr_index4_en_207))
    _que_b0_wr_index5_en_208 = mux(_que_b0_wr_index0_en_184, lit(0, width: 1), mux(que_b0_wr_index_en, _que_b0_wr_index0_en_185, lit(0, width: 1)))
    _que_b0_wr_index5_en_209 = mux(_que_b0_wr_index0_en_180, lit(0, width: 1), mux(_que_b0_wr_index0_en_183, lit(0, width: 1), _que_b0_wr_index5_en_208))
    _que_b0_wr_index5_en_210 = mux(_que_b0_wr_index0_en_174, lit(0, width: 1), mux(_que_b0_wr_index0_en_177, lit(0, width: 1), _que_b0_wr_index5_en_209))
    _que_b0_wr_index5_en_211 = mux(_que_b0_wr_index0_en_168, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_171, lit(1, width: 1), _que_b0_wr_index5_en_210))
    que_b0_wr_index5_en <= mux(_que_b0_wr_index0_en_165, que_b0_wr_index_en, _que_b0_wr_index5_en_211)
    _que_b0_wr_index6_en_212 = mux(que_b0_wr_index_en, mux((~b0_wr_collapse_fifo_ent6_val_q), lit(1, width: 1), (~b0_wr_collapse_fifo_ent7_val_q)), lit(0, width: 1))
    _que_b0_wr_index6_en_213 = mux(_que_b0_wr_index0_en_183, lit(0, width: 1), mux(_que_b0_wr_index0_en_184, lit(0, width: 1), _que_b0_wr_index6_en_212))
    _que_b0_wr_index6_en_214 = mux(_que_b0_wr_index0_en_177, lit(0, width: 1), mux(_que_b0_wr_index0_en_180, lit(0, width: 1), _que_b0_wr_index6_en_213))
    _que_b0_wr_index6_en_215 = mux(_que_b0_wr_index0_en_171, lit(0, width: 1), mux(_que_b0_wr_index0_en_174, lit(0, width: 1), _que_b0_wr_index6_en_214))
    que_b0_wr_index6_en <= mux(_que_b0_wr_index0_en_165, que_b0_wr_index_en, mux(_que_b0_wr_index0_en_168, lit(1, width: 1), _que_b0_wr_index6_en_215))
    _que_b0_wr_index7_en_216 = mux(_que_b0_wr_index0_en_184, lit(0, width: 1), mux(que_b0_wr_index_en, (~b0_wr_collapse_fifo_ent7_val_q), lit(0, width: 1)))
    _que_b0_wr_index7_en_217 = mux(_que_b0_wr_index0_en_180, lit(0, width: 1), mux(_que_b0_wr_index0_en_183, lit(0, width: 1), _que_b0_wr_index7_en_216))
    _que_b0_wr_index7_en_218 = mux(_que_b0_wr_index0_en_174, lit(0, width: 1), mux(_que_b0_wr_index0_en_177, lit(0, width: 1), _que_b0_wr_index7_en_217))
    _que_b0_wr_index7_en_219 = mux(_que_b0_wr_index0_en_168, lit(0, width: 1), mux(_que_b0_wr_index0_en_171, lit(0, width: 1), _que_b0_wr_index7_en_218))
    que_b0_wr_index7_en <= mux(_que_b0_wr_index0_en_165, lit(1, width: 1), _que_b0_wr_index7_en_219)
    _que_b0_wr_index7_val_in_220 = mux((~b0_wr_collapse_fifo_ent7_val_q), b0_wr_collapse_fifo_ent6_val_q, b0_wr_collapse_fifo_ent7_val_q)
    _que_b0_wr_index7_val_in_221 = mux(_que_b0_wr_index0_en_184, b0_wr_collapse_fifo_ent7_val_q, mux(que_b0_wr_index_en, _que_b0_wr_index7_val_in_220, b0_wr_collapse_fifo_ent7_val_q))
    _que_b0_wr_index7_val_in_222 = mux(_que_b0_wr_index0_en_180, b0_wr_collapse_fifo_ent7_val_q, mux(_que_b0_wr_index0_en_183, b0_wr_collapse_fifo_ent7_val_q, _que_b0_wr_index7_val_in_221))
    _que_b0_wr_index7_val_in_223 = mux(_que_b0_wr_index0_en_174, b0_wr_collapse_fifo_ent7_val_q, mux(_que_b0_wr_index0_en_177, b0_wr_collapse_fifo_ent7_val_q, _que_b0_wr_index7_val_in_222))
    _que_b0_wr_index7_val_in_224 = mux(_que_b0_wr_index0_en_168, b0_wr_collapse_fifo_ent7_val_q, mux(_que_b0_wr_index0_en_171, b0_wr_collapse_fifo_ent7_val_q, _que_b0_wr_index7_val_in_223))
    que_b0_wr_index7_val_in <= mux(_que_b0_wr_index0_en_165, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent6_val_q, lit(0, width: 1)), _que_b0_wr_index7_val_in_224)
    _que_b0_wr_index6_val_in_225 = mux((~b0_wr_collapse_fifo_ent7_val_q), b0_wr_collapse_fifo_ent5_val_q, b0_wr_collapse_fifo_ent6_val_q)
    _que_b0_wr_index6_val_in_226 = mux((~b0_wr_collapse_fifo_ent6_val_q), b0_wr_collapse_fifo_ent5_val_q, _que_b0_wr_index6_val_in_225)
    _que_b0_wr_index6_val_in_227 = mux(_que_b0_wr_index0_en_184, b0_wr_collapse_fifo_ent6_val_q, mux(que_b0_wr_index_en, _que_b0_wr_index6_val_in_226, b0_wr_collapse_fifo_ent6_val_q))
    _que_b0_wr_index6_val_in_228 = mux(_que_b0_wr_index0_en_180, b0_wr_collapse_fifo_ent6_val_q, mux(_que_b0_wr_index0_en_183, b0_wr_collapse_fifo_ent6_val_q, _que_b0_wr_index6_val_in_227))
    _que_b0_wr_index6_val_in_229 = mux(_que_b0_wr_index0_en_174, b0_wr_collapse_fifo_ent6_val_q, mux(_que_b0_wr_index0_en_177, b0_wr_collapse_fifo_ent6_val_q, _que_b0_wr_index6_val_in_228))
    _que_b0_wr_index6_val_in_230 = mux(_que_b0_wr_index0_en_168, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent5_val_q, lit(0, width: 1)), mux(_que_b0_wr_index0_en_171, b0_wr_collapse_fifo_ent6_val_q, _que_b0_wr_index6_val_in_229))
    que_b0_wr_index6_val_in <= mux(_que_b0_wr_index0_en_165, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent5_val_q, b0_wr_collapse_fifo_ent6_val_q), _que_b0_wr_index6_val_in_230)
    _que_b0_wr_index5_val_in_231 = mux((~b0_wr_collapse_fifo_ent7_val_q), b0_wr_collapse_fifo_ent4_val_q, b0_wr_collapse_fifo_ent5_val_q)
    _que_b0_wr_index5_val_in_232 = mux((~b0_wr_collapse_fifo_ent6_val_q), b0_wr_collapse_fifo_ent4_val_q, _que_b0_wr_index5_val_in_231)
    _que_b0_wr_index5_val_in_233 = mux((~b0_wr_collapse_fifo_ent5_val_q), b0_wr_collapse_fifo_ent4_val_q, _que_b0_wr_index5_val_in_232)
    _que_b0_wr_index5_val_in_234 = mux(_que_b0_wr_index0_en_184, b0_wr_collapse_fifo_ent5_val_q, mux(que_b0_wr_index_en, _que_b0_wr_index5_val_in_233, b0_wr_collapse_fifo_ent5_val_q))
    _que_b0_wr_index5_val_in_235 = mux(_que_b0_wr_index0_en_180, b0_wr_collapse_fifo_ent5_val_q, mux(_que_b0_wr_index0_en_183, b0_wr_collapse_fifo_ent5_val_q, _que_b0_wr_index5_val_in_234))
    _que_b0_wr_index5_val_in_236 = mux(_que_b0_wr_index0_en_174, b0_wr_collapse_fifo_ent5_val_q, mux(_que_b0_wr_index0_en_177, b0_wr_collapse_fifo_ent5_val_q, _que_b0_wr_index5_val_in_235))
    _que_b0_wr_index5_val_in_237 = mux(_que_b0_wr_index0_en_171, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent4_val_q, lit(0, width: 1)), _que_b0_wr_index5_val_in_236)
    _que_b0_wr_index5_val_in_238 = mux(_que_b0_wr_index0_en_168, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent4_val_q, b0_wr_collapse_fifo_ent5_val_q), _que_b0_wr_index5_val_in_237)
    que_b0_wr_index5_val_in <= mux(_que_b0_wr_index0_en_165, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent4_val_q, b0_wr_collapse_fifo_ent5_val_q), _que_b0_wr_index5_val_in_238)
    _que_b0_wr_index4_val_in_239 = mux((~b0_wr_collapse_fifo_ent7_val_q), b0_wr_collapse_fifo_ent3_val_q, b0_wr_collapse_fifo_ent4_val_q)
    _que_b0_wr_index4_val_in_240 = mux((~b0_wr_collapse_fifo_ent6_val_q), b0_wr_collapse_fifo_ent3_val_q, _que_b0_wr_index4_val_in_239)
    _que_b0_wr_index4_val_in_241 = mux((~b0_wr_collapse_fifo_ent5_val_q), b0_wr_collapse_fifo_ent3_val_q, _que_b0_wr_index4_val_in_240)
    _que_b0_wr_index4_val_in_242 = mux((~b0_wr_collapse_fifo_ent4_val_q), b0_wr_collapse_fifo_ent3_val_q, _que_b0_wr_index4_val_in_241)
    _que_b0_wr_index4_val_in_243 = mux(_que_b0_wr_index0_en_184, b0_wr_collapse_fifo_ent4_val_q, mux(que_b0_wr_index_en, _que_b0_wr_index4_val_in_242, b0_wr_collapse_fifo_ent4_val_q))
    _que_b0_wr_index4_val_in_244 = mux(_que_b0_wr_index0_en_180, b0_wr_collapse_fifo_ent4_val_q, mux(_que_b0_wr_index0_en_183, b0_wr_collapse_fifo_ent4_val_q, _que_b0_wr_index4_val_in_243))
    _que_b0_wr_index4_val_in_245 = mux(_que_b0_wr_index0_en_174, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent3_val_q, lit(0, width: 1)), mux(_que_b0_wr_index0_en_177, b0_wr_collapse_fifo_ent4_val_q, _que_b0_wr_index4_val_in_244))
    _que_b0_wr_index4_val_in_246 = mux(_que_b0_wr_index0_en_171, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent3_val_q, b0_wr_collapse_fifo_ent4_val_q), _que_b0_wr_index4_val_in_245)
    _que_b0_wr_index4_val_in_247 = mux(_que_b0_wr_index0_en_168, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent3_val_q, b0_wr_collapse_fifo_ent4_val_q), _que_b0_wr_index4_val_in_246)
    que_b0_wr_index4_val_in <= mux(_que_b0_wr_index0_en_165, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent3_val_q, b0_wr_collapse_fifo_ent4_val_q), _que_b0_wr_index4_val_in_247)
    _que_b0_wr_index3_val_in_248 = mux((~b0_wr_collapse_fifo_ent7_val_q), b0_wr_collapse_fifo_ent2_val_q, b0_wr_collapse_fifo_ent3_val_q)
    _que_b0_wr_index3_val_in_249 = mux((~b0_wr_collapse_fifo_ent6_val_q), b0_wr_collapse_fifo_ent2_val_q, _que_b0_wr_index3_val_in_248)
    _que_b0_wr_index3_val_in_250 = mux((~b0_wr_collapse_fifo_ent5_val_q), b0_wr_collapse_fifo_ent2_val_q, _que_b0_wr_index3_val_in_249)
    _que_b0_wr_index3_val_in_251 = mux((~b0_wr_collapse_fifo_ent4_val_q), b0_wr_collapse_fifo_ent2_val_q, _que_b0_wr_index3_val_in_250)
    _que_b0_wr_index3_val_in_252 = mux((~b0_wr_collapse_fifo_ent3_val_q), b0_wr_collapse_fifo_ent2_val_q, _que_b0_wr_index3_val_in_251)
    _que_b0_wr_index3_val_in_253 = mux(_que_b0_wr_index0_en_184, b0_wr_collapse_fifo_ent3_val_q, mux(que_b0_wr_index_en, _que_b0_wr_index3_val_in_252, b0_wr_collapse_fifo_ent3_val_q))
    _que_b0_wr_index3_val_in_254 = mux(_que_b0_wr_index0_en_180, b0_wr_collapse_fifo_ent3_val_q, mux(_que_b0_wr_index0_en_183, b0_wr_collapse_fifo_ent3_val_q, _que_b0_wr_index3_val_in_253))
    _que_b0_wr_index3_val_in_255 = mux(_que_b0_wr_index0_en_177, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent2_val_q, lit(0, width: 1)), _que_b0_wr_index3_val_in_254)
    _que_b0_wr_index3_val_in_256 = mux(_que_b0_wr_index0_en_174, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent2_val_q, b0_wr_collapse_fifo_ent3_val_q), _que_b0_wr_index3_val_in_255)
    _que_b0_wr_index3_val_in_257 = mux(_que_b0_wr_index0_en_171, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent2_val_q, b0_wr_collapse_fifo_ent3_val_q), _que_b0_wr_index3_val_in_256)
    _que_b0_wr_index3_val_in_258 = mux(_que_b0_wr_index0_en_168, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent2_val_q, b0_wr_collapse_fifo_ent3_val_q), _que_b0_wr_index3_val_in_257)
    que_b0_wr_index3_val_in <= mux(_que_b0_wr_index0_en_165, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent2_val_q, b0_wr_collapse_fifo_ent3_val_q), _que_b0_wr_index3_val_in_258)
    _que_b0_wr_index2_val_in_259 = mux((~b0_wr_collapse_fifo_ent7_val_q), b0_wr_collapse_fifo_ent1_val_q, b0_wr_collapse_fifo_ent2_val_q)
    _que_b0_wr_index2_val_in_260 = mux((~b0_wr_collapse_fifo_ent6_val_q), b0_wr_collapse_fifo_ent1_val_q, _que_b0_wr_index2_val_in_259)
    _que_b0_wr_index2_val_in_261 = mux((~b0_wr_collapse_fifo_ent5_val_q), b0_wr_collapse_fifo_ent1_val_q, _que_b0_wr_index2_val_in_260)
    _que_b0_wr_index2_val_in_262 = mux((~b0_wr_collapse_fifo_ent4_val_q), b0_wr_collapse_fifo_ent1_val_q, _que_b0_wr_index2_val_in_261)
    _que_b0_wr_index2_val_in_263 = mux((~b0_wr_collapse_fifo_ent3_val_q), b0_wr_collapse_fifo_ent1_val_q, _que_b0_wr_index2_val_in_262)
    _que_b0_wr_index2_val_in_264 = mux((~b0_wr_collapse_fifo_ent2_val_q), b0_wr_collapse_fifo_ent1_val_q, _que_b0_wr_index2_val_in_263)
    _que_b0_wr_index2_val_in_265 = mux(_que_b0_wr_index0_en_184, b0_wr_collapse_fifo_ent2_val_q, mux(que_b0_wr_index_en, _que_b0_wr_index2_val_in_264, b0_wr_collapse_fifo_ent2_val_q))
    _que_b0_wr_index2_val_in_266 = mux(_que_b0_wr_index0_en_180, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent1_val_q, lit(0, width: 1)), mux(_que_b0_wr_index0_en_183, b0_wr_collapse_fifo_ent2_val_q, _que_b0_wr_index2_val_in_265))
    _que_b0_wr_index2_val_in_267 = mux(_que_b0_wr_index0_en_177, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent1_val_q, b0_wr_collapse_fifo_ent2_val_q), _que_b0_wr_index2_val_in_266)
    _que_b0_wr_index2_val_in_268 = mux(_que_b0_wr_index0_en_174, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent1_val_q, b0_wr_collapse_fifo_ent2_val_q), _que_b0_wr_index2_val_in_267)
    _que_b0_wr_index2_val_in_269 = mux(_que_b0_wr_index0_en_171, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent1_val_q, b0_wr_collapse_fifo_ent2_val_q), _que_b0_wr_index2_val_in_268)
    _que_b0_wr_index2_val_in_270 = mux(_que_b0_wr_index0_en_168, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent1_val_q, b0_wr_collapse_fifo_ent2_val_q), _que_b0_wr_index2_val_in_269)
    que_b0_wr_index2_val_in <= mux(_que_b0_wr_index0_en_165, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent1_val_q, b0_wr_collapse_fifo_ent2_val_q), _que_b0_wr_index2_val_in_270)
    _que_b0_wr_index1_val_in_271 = mux((~b0_wr_collapse_fifo_ent7_val_q), b0_wr_collapse_fifo_ent0_val_q, b0_wr_collapse_fifo_ent1_val_q)
    _que_b0_wr_index1_val_in_272 = mux((~b0_wr_collapse_fifo_ent6_val_q), b0_wr_collapse_fifo_ent0_val_q, _que_b0_wr_index1_val_in_271)
    _que_b0_wr_index1_val_in_273 = mux((~b0_wr_collapse_fifo_ent5_val_q), b0_wr_collapse_fifo_ent0_val_q, _que_b0_wr_index1_val_in_272)
    _que_b0_wr_index1_val_in_274 = mux((~b0_wr_collapse_fifo_ent4_val_q), b0_wr_collapse_fifo_ent0_val_q, _que_b0_wr_index1_val_in_273)
    _que_b0_wr_index1_val_in_275 = mux((~b0_wr_collapse_fifo_ent3_val_q), b0_wr_collapse_fifo_ent0_val_q, _que_b0_wr_index1_val_in_274)
    _que_b0_wr_index1_val_in_276 = mux((~b0_wr_collapse_fifo_ent2_val_q), b0_wr_collapse_fifo_ent0_val_q, _que_b0_wr_index1_val_in_275)
    _que_b0_wr_index1_val_in_277 = mux((~b0_wr_collapse_fifo_ent1_val_q), b0_wr_collapse_fifo_ent0_val_q, _que_b0_wr_index1_val_in_276)
    _que_b0_wr_index1_val_in_278 = mux(_que_b0_wr_index0_en_184, b0_wr_collapse_fifo_ent1_val_q, mux(que_b0_wr_index_en, _que_b0_wr_index1_val_in_277, b0_wr_collapse_fifo_ent1_val_q))
    _que_b0_wr_index1_val_in_279 = mux(_que_b0_wr_index0_en_183, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent0_val_q, lit(0, width: 1)), _que_b0_wr_index1_val_in_278)
    _que_b0_wr_index1_val_in_280 = mux(_que_b0_wr_index0_en_180, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent0_val_q, b0_wr_collapse_fifo_ent1_val_q), _que_b0_wr_index1_val_in_279)
    _que_b0_wr_index1_val_in_281 = mux(_que_b0_wr_index0_en_177, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent0_val_q, b0_wr_collapse_fifo_ent1_val_q), _que_b0_wr_index1_val_in_280)
    _que_b0_wr_index1_val_in_282 = mux(_que_b0_wr_index0_en_174, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent0_val_q, b0_wr_collapse_fifo_ent1_val_q), _que_b0_wr_index1_val_in_281)
    _que_b0_wr_index1_val_in_283 = mux(_que_b0_wr_index0_en_171, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent0_val_q, b0_wr_collapse_fifo_ent1_val_q), _que_b0_wr_index1_val_in_282)
    _que_b0_wr_index1_val_in_284 = mux(_que_b0_wr_index0_en_168, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent0_val_q, b0_wr_collapse_fifo_ent1_val_q), _que_b0_wr_index1_val_in_283)
    que_b0_wr_index1_val_in <= mux(_que_b0_wr_index0_en_165, mux(que_b0_wr_index_en, b0_wr_collapse_fifo_ent0_val_q, b0_wr_collapse_fifo_ent1_val_q), _que_b0_wr_index1_val_in_284)
    _que_b0_wr_index0_val_in_285 = mux((~b0_wr_collapse_fifo_ent6_val_q), lit(1, width: 1), mux((~b0_wr_collapse_fifo_ent7_val_q), lit(1, width: 1), b0_wr_collapse_fifo_ent0_val_q))
    _que_b0_wr_index0_val_in_286 = mux((~b0_wr_collapse_fifo_ent4_val_q), lit(1, width: 1), mux((~b0_wr_collapse_fifo_ent5_val_q), lit(1, width: 1), _que_b0_wr_index0_val_in_285))
    _que_b0_wr_index0_val_in_287 = mux((~b0_wr_collapse_fifo_ent2_val_q), lit(1, width: 1), mux((~b0_wr_collapse_fifo_ent3_val_q), lit(1, width: 1), _que_b0_wr_index0_val_in_286))
    _que_b0_wr_index0_val_in_288 = mux((~b0_wr_collapse_fifo_ent0_val_q), lit(1, width: 1), mux((~b0_wr_collapse_fifo_ent1_val_q), lit(1, width: 1), _que_b0_wr_index0_val_in_287))
    _que_b0_wr_index0_val_in_289 = mux(_que_b0_wr_index0_en_184, que_b0_wr_index_en, mux(que_b0_wr_index_en, _que_b0_wr_index0_val_in_288, b0_wr_collapse_fifo_ent0_val_q))
    _que_b0_wr_index0_val_in_290 = mux(_que_b0_wr_index0_en_183, mux(que_b0_wr_index_en, lit(1, width: 1), b0_wr_collapse_fifo_ent0_val_q), _que_b0_wr_index0_val_in_289)
    _que_b0_wr_index0_val_in_291 = mux(_que_b0_wr_index0_en_180, mux(que_b0_wr_index_en, lit(1, width: 1), b0_wr_collapse_fifo_ent0_val_q), _que_b0_wr_index0_val_in_290)
    _que_b0_wr_index0_val_in_292 = mux(_que_b0_wr_index0_en_177, mux(que_b0_wr_index_en, lit(1, width: 1), b0_wr_collapse_fifo_ent0_val_q), _que_b0_wr_index0_val_in_291)
    _que_b0_wr_index0_val_in_293 = mux(_que_b0_wr_index0_en_174, mux(que_b0_wr_index_en, lit(1, width: 1), b0_wr_collapse_fifo_ent0_val_q), _que_b0_wr_index0_val_in_292)
    _que_b0_wr_index0_val_in_294 = mux(_que_b0_wr_index0_en_171, mux(que_b0_wr_index_en, lit(1, width: 1), b0_wr_collapse_fifo_ent0_val_q), _que_b0_wr_index0_val_in_293)
    _que_b0_wr_index0_val_in_295 = mux(_que_b0_wr_index0_en_168, mux(que_b0_wr_index_en, lit(1, width: 1), b0_wr_collapse_fifo_ent0_val_q), _que_b0_wr_index0_val_in_294)
    que_b0_wr_index0_val_in <= mux(_que_b0_wr_index0_en_165, mux(que_b0_wr_index_en, lit(1, width: 1), b0_wr_collapse_fifo_ent0_val_q), _que_b0_wr_index0_val_in_295)
    que_b0_banksel_addr0_dec <= cat(
      (b0_collapse_fifo_ent0_q[2..0] == lit(7, width: 3)),
      (b0_collapse_fifo_ent0_q[2..0] == lit(6, width: 3)),
      (b0_collapse_fifo_ent0_q[2..0] == lit(5, width: 3)),
      (b0_collapse_fifo_ent0_q[2..0] == lit(4, width: 3)),
      (b0_collapse_fifo_ent0_q[2..0] == lit(3, width: 3)),
      (b0_collapse_fifo_ent0_q[2..0] == lit(2, width: 3)),
      (b0_collapse_fifo_ent0_q[2..0] == lit(1, width: 3)),
      (b0_collapse_fifo_ent0_q[2..0] == lit(0, width: 3))
    )
    que_b0_banksel_addr1_dec <= cat(
      (b0_collapse_fifo_ent1_q[2..0] == lit(7, width: 3)),
      (b0_collapse_fifo_ent1_q[2..0] == lit(6, width: 3)),
      (b0_collapse_fifo_ent1_q[2..0] == lit(5, width: 3)),
      (b0_collapse_fifo_ent1_q[2..0] == lit(4, width: 3)),
      (b0_collapse_fifo_ent1_q[2..0] == lit(3, width: 3)),
      (b0_collapse_fifo_ent1_q[2..0] == lit(2, width: 3)),
      (b0_collapse_fifo_ent1_q[2..0] == lit(1, width: 3)),
      (b0_collapse_fifo_ent1_q[2..0] == lit(0, width: 3))
    )
    que_b0_banksel_addr2_dec <= cat(
      (b0_collapse_fifo_ent2_q[2..0] == lit(7, width: 3)),
      (b0_collapse_fifo_ent2_q[2..0] == lit(6, width: 3)),
      (b0_collapse_fifo_ent2_q[2..0] == lit(5, width: 3)),
      (b0_collapse_fifo_ent2_q[2..0] == lit(4, width: 3)),
      (b0_collapse_fifo_ent2_q[2..0] == lit(3, width: 3)),
      (b0_collapse_fifo_ent2_q[2..0] == lit(2, width: 3)),
      (b0_collapse_fifo_ent2_q[2..0] == lit(1, width: 3)),
      (b0_collapse_fifo_ent2_q[2..0] == lit(0, width: 3))
    )
    que_b0_banksel_addr3_dec <= cat(
      (b0_collapse_fifo_ent3_q[2..0] == lit(7, width: 3)),
      (b0_collapse_fifo_ent3_q[2..0] == lit(6, width: 3)),
      (b0_collapse_fifo_ent3_q[2..0] == lit(5, width: 3)),
      (b0_collapse_fifo_ent3_q[2..0] == lit(4, width: 3)),
      (b0_collapse_fifo_ent3_q[2..0] == lit(3, width: 3)),
      (b0_collapse_fifo_ent3_q[2..0] == lit(2, width: 3)),
      (b0_collapse_fifo_ent3_q[2..0] == lit(1, width: 3)),
      (b0_collapse_fifo_ent3_q[2..0] == lit(0, width: 3))
    )
    que_b0_banksel_addr4_dec <= cat(
      (b0_collapse_fifo_ent4_q[2..0] == lit(7, width: 3)),
      (b0_collapse_fifo_ent4_q[2..0] == lit(6, width: 3)),
      (b0_collapse_fifo_ent4_q[2..0] == lit(5, width: 3)),
      (b0_collapse_fifo_ent4_q[2..0] == lit(4, width: 3)),
      (b0_collapse_fifo_ent4_q[2..0] == lit(3, width: 3)),
      (b0_collapse_fifo_ent4_q[2..0] == lit(2, width: 3)),
      (b0_collapse_fifo_ent4_q[2..0] == lit(1, width: 3)),
      (b0_collapse_fifo_ent4_q[2..0] == lit(0, width: 3))
    )
    que_b0_banksel_addr5_dec <= cat(
      (b0_collapse_fifo_ent5_q[2..0] == lit(7, width: 3)),
      (b0_collapse_fifo_ent5_q[2..0] == lit(6, width: 3)),
      (b0_collapse_fifo_ent5_q[2..0] == lit(5, width: 3)),
      (b0_collapse_fifo_ent5_q[2..0] == lit(4, width: 3)),
      (b0_collapse_fifo_ent5_q[2..0] == lit(3, width: 3)),
      (b0_collapse_fifo_ent5_q[2..0] == lit(2, width: 3)),
      (b0_collapse_fifo_ent5_q[2..0] == lit(1, width: 3)),
      (b0_collapse_fifo_ent5_q[2..0] == lit(0, width: 3))
    )
    que_b0_banksel_addr6_dec <= cat(
      (b0_collapse_fifo_ent6_q[2..0] == lit(7, width: 3)),
      (b0_collapse_fifo_ent6_q[2..0] == lit(6, width: 3)),
      (b0_collapse_fifo_ent6_q[2..0] == lit(5, width: 3)),
      (b0_collapse_fifo_ent6_q[2..0] == lit(4, width: 3)),
      (b0_collapse_fifo_ent6_q[2..0] == lit(3, width: 3)),
      (b0_collapse_fifo_ent6_q[2..0] == lit(2, width: 3)),
      (b0_collapse_fifo_ent6_q[2..0] == lit(1, width: 3)),
      (b0_collapse_fifo_ent6_q[2..0] == lit(0, width: 3))
    )
    que_b0_banksel_addr7_dec <= cat(
      (b0_collapse_fifo_ent7_q[2..0] == lit(7, width: 3)),
      (b0_collapse_fifo_ent7_q[2..0] == lit(6, width: 3)),
      (b0_collapse_fifo_ent7_q[2..0] == lit(5, width: 3)),
      (b0_collapse_fifo_ent7_q[2..0] == lit(4, width: 3)),
      (b0_collapse_fifo_ent7_q[2..0] == lit(3, width: 3)),
      (b0_collapse_fifo_ent7_q[2..0] == lit(2, width: 3)),
      (b0_collapse_fifo_ent7_q[2..0] == lit(1, width: 3)),
      (b0_collapse_fifo_ent7_q[2..0] == lit(0, width: 3))
    )
    que_b0_wr_banksel_addr0_dec <= cat(
      (b0_wr_collapse_fifo_ent0_q[2..0] == lit(7, width: 3)),
      (b0_wr_collapse_fifo_ent0_q[2..0] == lit(6, width: 3)),
      (b0_wr_collapse_fifo_ent0_q[2..0] == lit(5, width: 3)),
      (b0_wr_collapse_fifo_ent0_q[2..0] == lit(4, width: 3)),
      (b0_wr_collapse_fifo_ent0_q[2..0] == lit(3, width: 3)),
      (b0_wr_collapse_fifo_ent0_q[2..0] == lit(2, width: 3)),
      (b0_wr_collapse_fifo_ent0_q[2..0] == lit(1, width: 3)),
      (b0_wr_collapse_fifo_ent0_q[2..0] == lit(0, width: 3))
    )
    que_b0_wr_banksel_addr1_dec <= cat(
      (b0_wr_collapse_fifo_ent1_q[2..0] == lit(7, width: 3)),
      (b0_wr_collapse_fifo_ent1_q[2..0] == lit(6, width: 3)),
      (b0_wr_collapse_fifo_ent1_q[2..0] == lit(5, width: 3)),
      (b0_wr_collapse_fifo_ent1_q[2..0] == lit(4, width: 3)),
      (b0_wr_collapse_fifo_ent1_q[2..0] == lit(3, width: 3)),
      (b0_wr_collapse_fifo_ent1_q[2..0] == lit(2, width: 3)),
      (b0_wr_collapse_fifo_ent1_q[2..0] == lit(1, width: 3)),
      (b0_wr_collapse_fifo_ent1_q[2..0] == lit(0, width: 3))
    )
    que_b0_wr_banksel_addr2_dec <= cat(
      (b0_wr_collapse_fifo_ent2_q[2..0] == lit(7, width: 3)),
      (b0_wr_collapse_fifo_ent2_q[2..0] == lit(6, width: 3)),
      (b0_wr_collapse_fifo_ent2_q[2..0] == lit(5, width: 3)),
      (b0_wr_collapse_fifo_ent2_q[2..0] == lit(4, width: 3)),
      (b0_wr_collapse_fifo_ent2_q[2..0] == lit(3, width: 3)),
      (b0_wr_collapse_fifo_ent2_q[2..0] == lit(2, width: 3)),
      (b0_wr_collapse_fifo_ent2_q[2..0] == lit(1, width: 3)),
      (b0_wr_collapse_fifo_ent2_q[2..0] == lit(0, width: 3))
    )
    que_b0_wr_banksel_addr3_dec <= cat(
      (b0_wr_collapse_fifo_ent3_q[2..0] == lit(7, width: 3)),
      (b0_wr_collapse_fifo_ent3_q[2..0] == lit(6, width: 3)),
      (b0_wr_collapse_fifo_ent3_q[2..0] == lit(5, width: 3)),
      (b0_wr_collapse_fifo_ent3_q[2..0] == lit(4, width: 3)),
      (b0_wr_collapse_fifo_ent3_q[2..0] == lit(3, width: 3)),
      (b0_wr_collapse_fifo_ent3_q[2..0] == lit(2, width: 3)),
      (b0_wr_collapse_fifo_ent3_q[2..0] == lit(1, width: 3)),
      (b0_wr_collapse_fifo_ent3_q[2..0] == lit(0, width: 3))
    )
    que_b0_wr_banksel_addr4_dec <= cat(
      (b0_wr_collapse_fifo_ent4_q[2..0] == lit(7, width: 3)),
      (b0_wr_collapse_fifo_ent4_q[2..0] == lit(6, width: 3)),
      (b0_wr_collapse_fifo_ent4_q[2..0] == lit(5, width: 3)),
      (b0_wr_collapse_fifo_ent4_q[2..0] == lit(4, width: 3)),
      (b0_wr_collapse_fifo_ent4_q[2..0] == lit(3, width: 3)),
      (b0_wr_collapse_fifo_ent4_q[2..0] == lit(2, width: 3)),
      (b0_wr_collapse_fifo_ent4_q[2..0] == lit(1, width: 3)),
      (b0_wr_collapse_fifo_ent4_q[2..0] == lit(0, width: 3))
    )
    que_b0_wr_banksel_addr5_dec <= cat(
      (b0_wr_collapse_fifo_ent5_q[2..0] == lit(7, width: 3)),
      (b0_wr_collapse_fifo_ent5_q[2..0] == lit(6, width: 3)),
      (b0_wr_collapse_fifo_ent5_q[2..0] == lit(5, width: 3)),
      (b0_wr_collapse_fifo_ent5_q[2..0] == lit(4, width: 3)),
      (b0_wr_collapse_fifo_ent5_q[2..0] == lit(3, width: 3)),
      (b0_wr_collapse_fifo_ent5_q[2..0] == lit(2, width: 3)),
      (b0_wr_collapse_fifo_ent5_q[2..0] == lit(1, width: 3)),
      (b0_wr_collapse_fifo_ent5_q[2..0] == lit(0, width: 3))
    )
    que_b0_wr_banksel_addr6_dec <= cat(
      (b0_wr_collapse_fifo_ent6_q[2..0] == lit(7, width: 3)),
      (b0_wr_collapse_fifo_ent6_q[2..0] == lit(6, width: 3)),
      (b0_wr_collapse_fifo_ent6_q[2..0] == lit(5, width: 3)),
      (b0_wr_collapse_fifo_ent6_q[2..0] == lit(4, width: 3)),
      (b0_wr_collapse_fifo_ent6_q[2..0] == lit(3, width: 3)),
      (b0_wr_collapse_fifo_ent6_q[2..0] == lit(2, width: 3)),
      (b0_wr_collapse_fifo_ent6_q[2..0] == lit(1, width: 3)),
      (b0_wr_collapse_fifo_ent6_q[2..0] == lit(0, width: 3))
    )
    que_b0_wr_banksel_addr7_dec <= cat(
      (b0_wr_collapse_fifo_ent7_q[2..0] == lit(7, width: 3)),
      (b0_wr_collapse_fifo_ent7_q[2..0] == lit(6, width: 3)),
      (b0_wr_collapse_fifo_ent7_q[2..0] == lit(5, width: 3)),
      (b0_wr_collapse_fifo_ent7_q[2..0] == lit(4, width: 3)),
      (b0_wr_collapse_fifo_ent7_q[2..0] == lit(3, width: 3)),
      (b0_wr_collapse_fifo_ent7_q[2..0] == lit(2, width: 3)),
      (b0_wr_collapse_fifo_ent7_q[2..0] == lit(1, width: 3)),
      (b0_wr_collapse_fifo_ent7_q[2..0] == lit(0, width: 3))
    )
    _que_b0_indx7_val_296 = ((que_refresh_rank != que_b0_index_ent7_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_indx7_val <= ((b0_collapse_fifo_ent7_val_q.replicate(8) & que_b0_banksel_addr7_dec) & ((_que_b0_indx7_val_296 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_indx6_val_297 = ((que_refresh_rank != que_b0_index_ent6_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_indx6_val <= ((b0_collapse_fifo_ent6_val_q.replicate(8) & que_b0_banksel_addr6_dec) & ((_que_b0_indx6_val_297 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_indx5_val_298 = ((que_refresh_rank != que_b0_index_ent5_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_indx5_val <= ((b0_collapse_fifo_ent5_val_q.replicate(8) & que_b0_banksel_addr5_dec) & ((_que_b0_indx5_val_298 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_indx4_val_299 = ((que_refresh_rank != que_b0_index_ent4_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_indx4_val <= ((b0_collapse_fifo_ent4_val_q.replicate(8) & que_b0_banksel_addr4_dec) & ((_que_b0_indx4_val_299 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_indx3_val_300 = ((que_refresh_rank != que_b0_index_ent3_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_indx3_val <= ((b0_collapse_fifo_ent3_val_q.replicate(8) & que_b0_banksel_addr3_dec) & ((_que_b0_indx3_val_300 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_indx2_val_301 = ((que_refresh_rank != que_b0_index_ent2_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_indx2_val <= ((b0_collapse_fifo_ent2_val_q.replicate(8) & que_b0_banksel_addr2_dec) & ((_que_b0_indx2_val_301 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_indx1_val_302 = ((que_refresh_rank != que_b0_index_ent1_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_indx1_val <= ((b0_collapse_fifo_ent1_val_q.replicate(8) & que_b0_banksel_addr1_dec) & ((_que_b0_indx1_val_302 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_indx0_val_303 = ((que_refresh_rank != que_b0_index_ent0_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_indx0_val <= ((b0_collapse_fifo_ent0_val_q.replicate(8) & que_b0_banksel_addr0_dec) & ((_que_b0_indx0_val_303 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_wr_indx7_val_304 = ((que_refresh_rank != que_b0_wr_index_ent7_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_wr_indx7_val <= ((b0_wr_collapse_fifo_ent7_val_q.replicate(8) & que_b0_wr_banksel_addr7_dec) & ((_que_b0_wr_indx7_val_304 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_wr_indx6_val_305 = ((que_refresh_rank != que_b0_wr_index_ent6_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_wr_indx6_val <= ((b0_wr_collapse_fifo_ent6_val_q.replicate(8) & que_b0_wr_banksel_addr6_dec) & ((_que_b0_wr_indx6_val_305 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_wr_indx5_val_306 = ((que_refresh_rank != que_b0_wr_index_ent5_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_wr_indx5_val <= ((b0_wr_collapse_fifo_ent5_val_q.replicate(8) & que_b0_wr_banksel_addr5_dec) & ((_que_b0_wr_indx5_val_306 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_wr_indx4_val_307 = ((que_refresh_rank != que_b0_wr_index_ent4_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_wr_indx4_val <= ((b0_wr_collapse_fifo_ent4_val_q.replicate(8) & que_b0_wr_banksel_addr4_dec) & ((_que_b0_wr_indx4_val_307 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_wr_indx3_val_308 = ((que_refresh_rank != que_b0_wr_index_ent3_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_wr_indx3_val <= ((b0_wr_collapse_fifo_ent3_val_q.replicate(8) & que_b0_wr_banksel_addr3_dec) & ((_que_b0_wr_indx3_val_308 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_wr_indx2_val_309 = ((que_refresh_rank != que_b0_wr_index_ent2_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_wr_indx2_val <= ((b0_wr_collapse_fifo_ent2_val_q.replicate(8) & que_b0_wr_banksel_addr2_dec) & ((_que_b0_wr_indx2_val_309 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_wr_indx1_val_310 = ((que_refresh_rank != que_b0_wr_index_ent1_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_wr_indx1_val <= ((b0_wr_collapse_fifo_ent1_val_q.replicate(8) & que_b0_wr_banksel_addr1_dec) & ((_que_b0_wr_indx1_val_310 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_wr_indx0_val_311 = ((que_refresh_rank != que_b0_wr_index_ent0_8_7) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_wr_indx0_val <= ((b0_wr_collapse_fifo_ent0_val_q.replicate(8) & que_b0_wr_banksel_addr0_dec) & ((_que_b0_wr_indx0_val_311 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_scrb_indx_val_312 = ((que_refresh_rank != cat(que_split_scrb_addr[35], que_split_scrb_addr[33])) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_scrb_indx_val <= (que_scrb_bank_valid & ((_que_scrb_indx_val_312 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    que_b0_banksel_addr_rd_in_dec <= cat(
      (que_rd_addr0[2..0] == lit(7, width: 3)), (que_rd_addr0[2..0] == lit(6, width: 3)),
      (que_rd_addr0[2..0] == lit(5, width: 3)), (que_rd_addr0[2..0] == lit(4, width: 3)),
      (que_rd_addr0[2..0] == lit(3, width: 3)), (que_rd_addr0[2..0] == lit(2, width: 3)),
      (que_rd_addr0[2..0] == lit(1, width: 3)), (que_rd_addr0[2..0] == lit(0, width: 3))
    )
    _que_b0_rd_in_val_313 = ((que_refresh_rank != cat(que_rd_addr0[35], que_rd_addr0[33])) & ((que_pos == lit(11, width: 5)) | (que_pos == lit(13, width: 5))))
    que_b0_rd_in_val <= ((que_rd_req.replicate(8) & que_b0_banksel_addr_rd_in_dec) & ((_que_b0_rd_in_val_313 & (~que_init)) | (que_pos == lit(10, width: 5))).replicate(8))
    _que_b0_bank_val_314 = ((((que_b0_indx7_val | que_b0_indx6_val) | que_b0_indx5_val) | que_b0_indx4_val) | que_b0_indx3_val)
    _que_b0_bank_val_315 = ((((_que_b0_bank_val_314 | que_b0_indx2_val) | que_b0_indx1_val) | que_b0_indx0_val) | que_b0_wr_indx7_val)
    _que_b0_bank_val_316 = ((((_que_b0_bank_val_315 | que_b0_wr_indx6_val) | que_b0_wr_indx5_val) | que_b0_wr_indx4_val) | que_b0_wr_indx3_val)
    _que_b0_bank_val_317 = ((((_que_b0_bank_val_316 | que_b0_wr_indx2_val) | que_b0_wr_indx1_val) | que_b0_wr_indx0_val) | que_b0_rd_in_val)
    que_b0_bank_val <= (_que_b0_bank_val_317 & que_init_dram_done.replicate(8))
    que_bank_l2req_valids <= (que_b0_bank_val & (~que_channel_disabled).replicate(8))
    que_l2req_valids <= (que_b0_bank_val & que_channel_disabled.replicate(8))
    que_this_ch_valids <= (que_bank_l2req_valids | que_scrb_indx_val)
    _que_bank_valids_318 = (((reduce_and(b0_cas_cnt) | reduce_and(b1_cas_cnt)) | reduce_and(b2_cas_cnt)) | reduce_and(b3_cas_cnt))
    _que_bank_valids_319 = (((_que_bank_valids_318 | reduce_and(b4_cas_cnt)) | reduce_and(b5_cas_cnt)) | reduce_and(b6_cas_cnt))
    que_bank_valids <= (((que_this_ch_valids | ch1_que_l2req_valids) & (~pt_ch_blk_new_openbank).replicate(8)) & (~(_que_bank_valids_319 | reduce_and(b7_cas_cnt))).replicate(8))
    que_arb_reset_l <= (rst_l & que_dbginit_l)
    que_prev_picked0_in <= (~que_prev_picked0)
    que_prev_picked0_en <= ((que_this_ch_valids[0] & ch1_que_l2req_valids[0]) & que_ras_picked[0])
    que_prev_picked1_in <= (~que_prev_picked1)
    que_prev_picked1_en <= ((que_this_ch_valids[1] & ch1_que_l2req_valids[1]) & que_ras_picked[1])
    que_prev_picked2_in <= (~que_prev_picked2)
    que_prev_picked2_en <= ((que_this_ch_valids[2] & ch1_que_l2req_valids[2]) & que_ras_picked[2])
    que_prev_picked3_in <= (~que_prev_picked3)
    que_prev_picked3_en <= ((que_this_ch_valids[3] & ch1_que_l2req_valids[3]) & que_ras_picked[3])
    que_prev_picked4_in <= (~que_prev_picked4)
    que_prev_picked4_en <= ((que_this_ch_valids[4] & ch1_que_l2req_valids[4]) & que_ras_picked[4])
    que_prev_picked5_in <= (~que_prev_picked5)
    que_prev_picked5_en <= ((que_this_ch_valids[5] & ch1_que_l2req_valids[5]) & que_ras_picked[5])
    que_prev_picked6_in <= (~que_prev_picked6)
    que_prev_picked6_en <= ((que_this_ch_valids[6] & ch1_que_l2req_valids[6]) & que_ras_picked[6])
    que_prev_picked7_in <= (~que_prev_picked7)
    que_prev_picked7_en <= ((que_this_ch_valids[7] & ch1_que_l2req_valids[7]) & que_ras_picked[7])
    _que_channel_picked_320 = mux((que_this_ch_valids[0] & ch1_que_l2req_valids[0]), que_prev_picked0, ch1_que_l2req_valids[0])
    _que_channel_picked_321 = mux((que_this_ch_valids[1] & ch1_que_l2req_valids[1]), que_prev_picked1, ch1_que_l2req_valids[1])
    _que_channel_picked_322 = mux((que_this_ch_valids[2] & ch1_que_l2req_valids[2]), que_prev_picked2, ch1_que_l2req_valids[2])
    _que_channel_picked_323 = mux((que_this_ch_valids[3] & ch1_que_l2req_valids[3]), que_prev_picked3, ch1_que_l2req_valids[3])
    _que_channel_picked_324 = mux((que_this_ch_valids[4] & ch1_que_l2req_valids[4]), que_prev_picked4, ch1_que_l2req_valids[4])
    _que_channel_picked_325 = mux((que_this_ch_valids[5] & ch1_que_l2req_valids[5]), que_prev_picked5, ch1_que_l2req_valids[5])
    _que_channel_picked_326 = mux((que_this_ch_valids[6] & ch1_que_l2req_valids[6]), que_prev_picked6, ch1_que_l2req_valids[6])
    _que_channel_picked_327 = mux((que_this_ch_valids[7] & ch1_que_l2req_valids[7]), que_prev_picked7, ch1_que_l2req_valids[7])
    _que_channel_picked_328 = mux(que_ras_picked[6], _que_channel_picked_326, mux(que_ras_picked[7], _que_channel_picked_327, lit(0, width: 1)))
    _que_channel_picked_329 = mux(que_ras_picked[4], _que_channel_picked_324, mux(que_ras_picked[5], _que_channel_picked_325, _que_channel_picked_328))
    _que_channel_picked_330 = mux(que_ras_picked[2], _que_channel_picked_322, mux(que_ras_picked[3], _que_channel_picked_323, _que_channel_picked_329))
    _que_channel_picked_331 = mux(que_ras_picked[0], _que_channel_picked_320, mux(que_ras_picked[1], _que_channel_picked_321, _que_channel_picked_330))
    que_channel_picked <= mux(que_scrb_picked, lit(0, width: 1), _que_channel_picked_331)
    que_channel_picked_internal <= mux(que_channel_disabled, ch0_que_channel_picked, que_channel_picked)
    _que_cas_picked_332 = (((((b7_cas_picked | b6_cas_picked) | b5_cas_picked) | b4_cas_picked) | b3_cas_picked) | b2_cas_picked)
    que_cas_picked <= ((_que_cas_picked_332 | b1_cas_picked) | b0_cas_picked)
    que_cas_int_picked <= cat(
      b7_cas_picked, b6_cas_picked, b5_cas_picked, b4_cas_picked, b3_cas_picked, b2_cas_picked,
      b1_cas_picked, b0_cas_picked
    )
    rrd_cnt_next <= mux((reduce_or(que_ras_picked) & rrd_cnt_is_zero), (rrd_reg - lit(1, width: 4)), mux((rrd_cnt == lit(0, width: 4)), lit(0, width: 4), (rrd_cnt - lit(1, width: 4))))
    rrd_cnt_is_zero <= (rrd_cnt == lit(0, width: 4))
    rtw_cnt_next <= mux((que_cas_picked & (~que_mux_write_en)), (rtw_reg - lit(1, width: 4)), mux((rtw_cnt == lit(0, width: 4)), lit(0, width: 4), (rtw_cnt - lit(1, width: 4))))
    rtw_cnt_is_zero <= (rtw_cnt == lit(0, width: 4))
    wtr_cnt_next <= mux((que_cas_picked & que_mux_write_en), (wtr_reg - lit(1, width: 4)), mux((wtr_cnt == lit(0, width: 4)), lit(0, width: 4), (wtr_cnt - lit(1, width: 4))))
    wtr_cnt_is_zero <= (wtr_cnt == lit(0, width: 4))
    rtr_cnt_next <= mux((que_cas_picked & (~que_mux_write_en)), lit(1, width: 1), mux((rtr_cnt == lit(0, width: 1)), lit(0, width: 1), (rtr_cnt - lit(1, width: 1))))
    rtr_cnt_is_zero <= (rtr_cnt == lit(0, width: 1))
    wtw_cnt_next <= mux((que_cas_picked & que_mux_write_en), lit(1, width: 1), mux((wtw_cnt == lit(0, width: 1)), lit(0, width: 1), (wtw_cnt - lit(1, width: 1))))
    wtw_cnt_is_zero <= (wtw_cnt == lit(0, width: 1))
    rfc_cnt_next <= mux(que_refresh_req_picked, rfc_reg, mux((rfc_cnt == lit(0, width: 7)), lit(0, width: 7), (rfc_cnt - lit(1, width: 7))))
    rfc_cnt_is_zero <= (rfc_cnt == lit(0, width: 7))
    b0_rcd_cnt_next <= mux(b0_ras_picked, (rcd_reg - lit(1, width: 4)), mux((b0_rcd_cnt == lit(0, width: 4)), lit(0, width: 4), (b0_rcd_cnt - lit(1, width: 4))))
    b0_rcd_cnt_is_zero <= (b0_rcd_cnt == lit(0, width: 4))
    b0_rc_cnt_next <= mux(b0_ras_picked, (rc_reg - lit(1, width: 5)), mux((b0_rc_cnt == lit(0, width: 5)), lit(0, width: 5), (b0_rc_cnt - lit(1, width: 5))))
    b0_rc_cnt_is_zero <= (b0_rc_cnt == lit(0, width: 5))
    b0_dal_cnt_next <= mux(b0_cas_picked, mux(b0_cas_info[19], dal_reg, ral_reg), mux((b0_dal_cnt == lit(0, width: 4)), lit(0, width: 4), (b0_dal_cnt - lit(1, width: 4))))
    b0_dal_cnt_is_zero <= (b0_dal_cnt == lit(0, width: 4))
    b1_rcd_cnt_next <= mux(b1_ras_picked, (rcd_reg - lit(1, width: 4)), mux((b1_rcd_cnt == lit(0, width: 4)), lit(0, width: 4), (b1_rcd_cnt - lit(1, width: 4))))
    b1_rcd_cnt_is_zero <= (b1_rcd_cnt == lit(0, width: 4))
    b1_rc_cnt_next <= mux(b1_ras_picked, (rc_reg - lit(1, width: 5)), mux((b1_rc_cnt == lit(0, width: 5)), lit(0, width: 5), (b1_rc_cnt - lit(1, width: 5))))
    b1_rc_cnt_is_zero <= (b1_rc_cnt == lit(0, width: 5))
    b1_dal_cnt_next <= mux(b1_cas_picked, mux(b1_cas_info[19], dal_reg, ral_reg), mux((b1_dal_cnt == lit(0, width: 4)), lit(0, width: 4), (b1_dal_cnt - lit(1, width: 4))))
    b1_dal_cnt_is_zero <= (b1_dal_cnt == lit(0, width: 4))
    b2_rcd_cnt_next <= mux(b2_ras_picked, (rcd_reg - lit(1, width: 4)), mux((b2_rcd_cnt == lit(0, width: 4)), lit(0, width: 4), (b2_rcd_cnt - lit(1, width: 4))))
    b2_rcd_cnt_is_zero <= (b2_rcd_cnt == lit(0, width: 4))
    b2_rc_cnt_next <= mux(b2_ras_picked, (rc_reg - lit(1, width: 5)), mux((b2_rc_cnt == lit(0, width: 5)), lit(0, width: 5), (b2_rc_cnt - lit(1, width: 5))))
    b2_rc_cnt_is_zero <= (b2_rc_cnt == lit(0, width: 5))
    b2_dal_cnt_next <= mux(b2_cas_picked, mux(b2_cas_info[19], dal_reg, ral_reg), mux((b2_dal_cnt == lit(0, width: 4)), lit(0, width: 4), (b2_dal_cnt - lit(1, width: 4))))
    b2_dal_cnt_is_zero <= (b2_dal_cnt == lit(0, width: 4))
    b3_rcd_cnt_next <= mux(b3_ras_picked, (rcd_reg - lit(1, width: 4)), mux((b3_rcd_cnt == lit(0, width: 4)), lit(0, width: 4), (b3_rcd_cnt - lit(1, width: 4))))
    b3_rcd_cnt_is_zero <= (b3_rcd_cnt == lit(0, width: 4))
    b3_rc_cnt_next <= mux(b3_ras_picked, (rc_reg - lit(1, width: 5)), mux((b3_rc_cnt == lit(0, width: 5)), lit(0, width: 5), (b3_rc_cnt - lit(1, width: 5))))
    b3_rc_cnt_is_zero <= (b3_rc_cnt == lit(0, width: 5))
    b3_dal_cnt_next <= mux(b3_cas_picked, mux(b3_cas_info[19], dal_reg, ral_reg), mux((b3_dal_cnt == lit(0, width: 4)), lit(0, width: 4), (b3_dal_cnt - lit(1, width: 4))))
    b3_dal_cnt_is_zero <= (b3_dal_cnt == lit(0, width: 4))
    b4_rcd_cnt_next <= mux(b4_ras_picked, (rcd_reg - lit(1, width: 4)), mux((b4_rcd_cnt == lit(0, width: 4)), lit(0, width: 4), (b4_rcd_cnt - lit(1, width: 4))))
    b4_rcd_cnt_is_zero <= (b4_rcd_cnt == lit(0, width: 4))
    b4_rc_cnt_next <= mux(b4_ras_picked, (rc_reg - lit(1, width: 5)), mux((b4_rc_cnt == lit(0, width: 5)), lit(0, width: 5), (b4_rc_cnt - lit(1, width: 5))))
    b4_rc_cnt_is_zero <= (b4_rc_cnt == lit(0, width: 5))
    b4_dal_cnt_next <= mux(b4_cas_picked, mux(b4_cas_info[19], dal_reg, ral_reg), mux((b4_dal_cnt == lit(0, width: 4)), lit(0, width: 4), (b4_dal_cnt - lit(1, width: 4))))
    b4_dal_cnt_is_zero <= (b4_dal_cnt == lit(0, width: 4))
    b5_rcd_cnt_next <= mux(b5_ras_picked, (rcd_reg - lit(1, width: 4)), mux((b5_rcd_cnt == lit(0, width: 4)), lit(0, width: 4), (b5_rcd_cnt - lit(1, width: 4))))
    b5_rcd_cnt_is_zero <= (b5_rcd_cnt == lit(0, width: 4))
    b5_rc_cnt_next <= mux(b5_ras_picked, (rc_reg - lit(1, width: 5)), mux((b5_rc_cnt == lit(0, width: 5)), lit(0, width: 5), (b5_rc_cnt - lit(1, width: 5))))
    b5_rc_cnt_is_zero <= (b5_rc_cnt == lit(0, width: 5))
    b5_dal_cnt_next <= mux(b5_cas_picked, mux(b5_cas_info[19], dal_reg, ral_reg), mux((b5_dal_cnt == lit(0, width: 4)), lit(0, width: 4), (b5_dal_cnt - lit(1, width: 4))))
    b5_dal_cnt_is_zero <= (b5_dal_cnt == lit(0, width: 4))
    b6_rcd_cnt_next <= mux(b6_ras_picked, (rcd_reg - lit(1, width: 4)), mux((b6_rcd_cnt == lit(0, width: 4)), lit(0, width: 4), (b6_rcd_cnt - lit(1, width: 4))))
    b6_rcd_cnt_is_zero <= (b6_rcd_cnt == lit(0, width: 4))
    b6_rc_cnt_next <= mux(b6_ras_picked, (rc_reg - lit(1, width: 5)), mux((b6_rc_cnt == lit(0, width: 5)), lit(0, width: 5), (b6_rc_cnt - lit(1, width: 5))))
    b6_rc_cnt_is_zero <= (b6_rc_cnt == lit(0, width: 5))
    b6_dal_cnt_next <= mux(b6_cas_picked, mux(b6_cas_info[19], dal_reg, ral_reg), mux((b6_dal_cnt == lit(0, width: 4)), lit(0, width: 4), (b6_dal_cnt - lit(1, width: 4))))
    b6_dal_cnt_is_zero <= (b6_dal_cnt == lit(0, width: 4))
    b7_rcd_cnt_next <= mux(b7_ras_picked, (rcd_reg - lit(1, width: 4)), mux((b7_rcd_cnt == lit(0, width: 4)), lit(0, width: 4), (b7_rcd_cnt - lit(1, width: 4))))
    b7_rcd_cnt_is_zero <= (b7_rcd_cnt == lit(0, width: 4))
    b7_rc_cnt_next <= mux(b7_ras_picked, (rc_reg - lit(1, width: 5)), mux((b7_rc_cnt == lit(0, width: 5)), lit(0, width: 5), (b7_rc_cnt - lit(1, width: 5))))
    b7_rc_cnt_is_zero <= (b7_rc_cnt == lit(0, width: 5))
    b7_dal_cnt_next <= mux(b7_cas_picked, mux(b7_cas_info[19], dal_reg, ral_reg), mux((b7_dal_cnt == lit(0, width: 4)), lit(0, width: 4), (b7_dal_cnt - lit(1, width: 4))))
    b7_dal_cnt_is_zero <= (b7_dal_cnt == lit(0, width: 4))
    que_ras_bank_picked_en <= reduce_or(que_ras_picked)
    b7_ras_pend_req <= ((((que_bank_valids[7] & b7_rc_cnt_is_zero) & (~que_cas_valid[7])) & b7_dal_cnt_is_zero) & rrd_cnt_is_zero)
    b6_ras_pend_req <= ((((que_bank_valids[6] & b6_rc_cnt_is_zero) & (~que_cas_valid[6])) & b6_dal_cnt_is_zero) & rrd_cnt_is_zero)
    b5_ras_pend_req <= ((((que_bank_valids[5] & b5_rc_cnt_is_zero) & (~que_cas_valid[5])) & b5_dal_cnt_is_zero) & rrd_cnt_is_zero)
    b4_ras_pend_req <= ((((que_bank_valids[4] & b4_rc_cnt_is_zero) & (~que_cas_valid[4])) & b4_dal_cnt_is_zero) & rrd_cnt_is_zero)
    b3_ras_pend_req <= ((((que_bank_valids[3] & b3_rc_cnt_is_zero) & (~que_cas_valid[3])) & b3_dal_cnt_is_zero) & rrd_cnt_is_zero)
    b2_ras_pend_req <= ((((que_bank_valids[2] & b2_rc_cnt_is_zero) & (~que_cas_valid[2])) & b2_dal_cnt_is_zero) & rrd_cnt_is_zero)
    b1_ras_pend_req <= ((((que_bank_valids[1] & b1_rc_cnt_is_zero) & (~que_cas_valid[1])) & b1_dal_cnt_is_zero) & rrd_cnt_is_zero)
    b0_ras_pend_req <= ((((que_bank_valids[0] & b0_rc_cnt_is_zero) & (~que_cas_valid[0])) & b0_dal_cnt_is_zero) & rrd_cnt_is_zero)
    _b0_ras_int_picked_333 = ((que_ras_bank_picked_d1 == lit(128, width: 8)) | ((que_ras_bank_picked_d1 == lit(64, width: 8)) & (~b7_ras_pend_req)))
    _b0_ras_int_picked_334 = (_b0_ras_int_picked_333 | (((que_ras_bank_picked_d1 == lit(32, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)))
    _b0_ras_int_picked_335 = ((((que_ras_bank_picked_d1 == lit(16, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)) & (~b5_ras_pend_req))
    _b0_ras_int_picked_336 = ((((que_ras_bank_picked_d1 == lit(8, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)) & (~b5_ras_pend_req))
    _b0_ras_int_picked_337 = ((_b0_ras_int_picked_334 | _b0_ras_int_picked_335) | (_b0_ras_int_picked_336 & (~b4_ras_pend_req)))
    _b0_ras_int_picked_338 = ((((que_ras_bank_picked_d1 == lit(4, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)) & (~b5_ras_pend_req))
    _b0_ras_int_picked_339 = ((((que_ras_bank_picked_d1 == lit(2, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)) & (~b5_ras_pend_req))
    _b0_ras_int_picked_340 = ((_b0_ras_int_picked_337 | ((_b0_ras_int_picked_338 & (~b4_ras_pend_req)) & (~b3_ras_pend_req))) | (((_b0_ras_int_picked_339 & (~b4_ras_pend_req)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req)))
    _b0_ras_int_picked_341 = ((((que_ras_bank_picked_d1 == lit(1, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)) & (~b5_ras_pend_req))
    _b0_ras_int_picked_342 = ((((_b0_ras_int_picked_341 & (~b4_ras_pend_req)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req))
    _b0_ras_int_picked_343 = ((_b0_ras_int_picked_340 | _b0_ras_int_picked_342) | (que_ras_bank_picked_d1 == lit(0, width: 8)))
    b0_ras_int_picked <= (((~que_cas_picked) & b0_ras_pend_req) & _b0_ras_int_picked_343)
    _b1_ras_int_picked_344 = ((que_ras_bank_picked_d1 == lit(1, width: 8)) | ((que_ras_bank_picked_d1 == lit(128, width: 8)) & (~b0_ras_pend_req)))
    _b1_ras_int_picked_345 = (_b1_ras_int_picked_344 | (((que_ras_bank_picked_d1 == lit(64, width: 8)) & (~b7_ras_pend_req)) & (~b0_ras_pend_req)))
    _b1_ras_int_picked_346 = ((((que_ras_bank_picked_d1 == lit(32, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)) & (~b0_ras_pend_req))
    _b1_ras_int_picked_347 = ((_b1_ras_int_picked_345 | _b1_ras_int_picked_346) | (_b0_ras_int_picked_335 & (~b0_ras_pend_req)))
    _b1_ras_int_picked_348 = ((_b1_ras_int_picked_347 | ((_b0_ras_int_picked_336 & (~b4_ras_pend_req)) & (~b0_ras_pend_req))) | (((_b0_ras_int_picked_338 & (~b4_ras_pend_req)) & (~b3_ras_pend_req)) & (~b0_ras_pend_req)))
    _b1_ras_int_picked_349 = ((((_b0_ras_int_picked_339 & (~b4_ras_pend_req)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req)) & (~b0_ras_pend_req))
    _b1_ras_int_picked_350 = ((_b1_ras_int_picked_348 | _b1_ras_int_picked_349) | ((que_ras_bank_picked_d1 == lit(0, width: 8)) & (~b0_ras_pend_req)))
    b1_ras_int_picked <= (((~que_cas_picked) & b1_ras_pend_req) & _b1_ras_int_picked_350)
    _b2_ras_int_picked_351 = ((que_ras_bank_picked_d1 == lit(2, width: 8)) | ((que_ras_bank_picked_d1 == lit(1, width: 8)) & (~b1_ras_pend_req)))
    _b2_ras_int_picked_352 = (_b2_ras_int_picked_351 | (((que_ras_bank_picked_d1 == lit(128, width: 8)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req)))
    _b2_ras_int_picked_353 = ((((que_ras_bank_picked_d1 == lit(64, width: 8)) & (~b7_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req))
    _b2_ras_int_picked_354 = ((((que_ras_bank_picked_d1 == lit(32, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)) & (~b1_ras_pend_req))
    _b2_ras_int_picked_355 = ((_b2_ras_int_picked_352 | _b2_ras_int_picked_353) | (_b2_ras_int_picked_354 & (~b0_ras_pend_req)))
    _b2_ras_int_picked_356 = ((_b2_ras_int_picked_355 | ((_b0_ras_int_picked_335 & (~b1_ras_pend_req)) & (~b0_ras_pend_req))) | (((_b0_ras_int_picked_336 & (~b4_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req)))
    _b2_ras_int_picked_357 = ((((_b0_ras_int_picked_338 & (~b4_ras_pend_req)) & (~b3_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req))
    _b2_ras_int_picked_358 = ((_b2_ras_int_picked_356 | _b2_ras_int_picked_357) | (((que_ras_bank_picked_d1 == lit(0, width: 8)) & (~b0_ras_pend_req)) & (~b1_ras_pend_req)))
    b2_ras_int_picked <= (((~que_cas_picked) & b2_ras_pend_req) & _b2_ras_int_picked_358)
    _b3_ras_int_picked_359 = ((que_ras_bank_picked_d1 == lit(4, width: 8)) | ((que_ras_bank_picked_d1 == lit(2, width: 8)) & (~b2_ras_pend_req)))
    _b3_ras_int_picked_360 = (_b3_ras_int_picked_359 | (((que_ras_bank_picked_d1 == lit(1, width: 8)) & (~b1_ras_pend_req)) & (~b2_ras_pend_req)))
    _b3_ras_int_picked_361 = ((((que_ras_bank_picked_d1 == lit(128, width: 8)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req))
    _b3_ras_int_picked_362 = ((((que_ras_bank_picked_d1 == lit(64, width: 8)) & (~b7_ras_pend_req)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req))
    _b3_ras_int_picked_363 = ((_b3_ras_int_picked_360 | _b3_ras_int_picked_361) | (_b3_ras_int_picked_362 & (~b0_ras_pend_req)))
    _b3_ras_int_picked_364 = ((((que_ras_bank_picked_d1 == lit(32, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)) & (~b2_ras_pend_req))
    _b3_ras_int_picked_365 = ((_b3_ras_int_picked_363 | ((_b3_ras_int_picked_364 & (~b1_ras_pend_req)) & (~b0_ras_pend_req))) | (((_b0_ras_int_picked_335 & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req)))
    _b3_ras_int_picked_366 = ((((_b0_ras_int_picked_336 & (~b4_ras_pend_req)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req))
    _b3_ras_int_picked_367 = ((((que_ras_bank_picked_d1 == lit(0, width: 8)) & (~b0_ras_pend_req)) & (~b1_ras_pend_req)) & (~b2_ras_pend_req))
    b3_ras_int_picked <= (((~que_cas_picked) & b3_ras_pend_req) & ((_b3_ras_int_picked_365 | _b3_ras_int_picked_366) | _b3_ras_int_picked_367))
    _b4_ras_int_picked_368 = ((que_ras_bank_picked_d1 == lit(8, width: 8)) | ((que_ras_bank_picked_d1 == lit(4, width: 8)) & (~b3_ras_pend_req)))
    _b4_ras_int_picked_369 = (_b4_ras_int_picked_368 | (((que_ras_bank_picked_d1 == lit(2, width: 8)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req)))
    _b4_ras_int_picked_370 = ((((que_ras_bank_picked_d1 == lit(1, width: 8)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b3_ras_pend_req))
    _b4_ras_int_picked_371 = ((((que_ras_bank_picked_d1 == lit(128, width: 8)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req))
    _b4_ras_int_picked_372 = ((_b4_ras_int_picked_369 | _b4_ras_int_picked_370) | (_b4_ras_int_picked_371 & (~b0_ras_pend_req)))
    _b4_ras_int_picked_373 = ((((que_ras_bank_picked_d1 == lit(64, width: 8)) & (~b7_ras_pend_req)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req))
    _b4_ras_int_picked_374 = ((((que_ras_bank_picked_d1 == lit(32, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)) & (~b3_ras_pend_req))
    _b4_ras_int_picked_375 = ((_b4_ras_int_picked_372 | ((_b4_ras_int_picked_373 & (~b1_ras_pend_req)) & (~b0_ras_pend_req))) | (((_b4_ras_int_picked_374 & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req)))
    _b4_ras_int_picked_376 = ((((_b0_ras_int_picked_335 & (~b3_ras_pend_req)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req))
    _b4_ras_int_picked_377 = ((_b4_ras_int_picked_375 | _b4_ras_int_picked_376) | (_b3_ras_int_picked_367 & (~b3_ras_pend_req)))
    b4_ras_int_picked <= (((~que_cas_picked) & b4_ras_pend_req) & _b4_ras_int_picked_377)
    _b5_ras_int_picked_378 = ((que_ras_bank_picked_d1 == lit(16, width: 8)) | ((que_ras_bank_picked_d1 == lit(8, width: 8)) & (~b4_ras_pend_req)))
    _b5_ras_int_picked_379 = (_b5_ras_int_picked_378 | (((que_ras_bank_picked_d1 == lit(4, width: 8)) & (~b3_ras_pend_req)) & (~b4_ras_pend_req)))
    _b5_ras_int_picked_380 = ((((que_ras_bank_picked_d1 == lit(2, width: 8)) & (~b2_ras_pend_req)) & (~b4_ras_pend_req)) & (~b3_ras_pend_req))
    _b5_ras_int_picked_381 = ((((que_ras_bank_picked_d1 == lit(1, width: 8)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req))
    _b5_ras_int_picked_382 = ((_b5_ras_int_picked_379 | _b5_ras_int_picked_380) | (_b5_ras_int_picked_381 & (~b4_ras_pend_req)))
    _b5_ras_int_picked_383 = ((((que_ras_bank_picked_d1 == lit(128, width: 8)) & (~b4_ras_pend_req)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req))
    _b5_ras_int_picked_384 = ((((que_ras_bank_picked_d1 == lit(64, width: 8)) & (~b7_ras_pend_req)) & (~b4_ras_pend_req)) & (~b3_ras_pend_req))
    _b5_ras_int_picked_385 = ((_b5_ras_int_picked_382 | ((_b5_ras_int_picked_383 & (~b1_ras_pend_req)) & (~b0_ras_pend_req))) | (((_b5_ras_int_picked_384 & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req)))
    _b5_ras_int_picked_386 = ((((que_ras_bank_picked_d1 == lit(32, width: 8)) & (~b7_ras_pend_req)) & (~b6_ras_pend_req)) & (~b4_ras_pend_req))
    _b5_ras_int_picked_387 = ((((_b5_ras_int_picked_386 & (~b3_ras_pend_req)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req))
    _b5_ras_int_picked_388 = ((_b5_ras_int_picked_385 | _b5_ras_int_picked_387) | ((_b3_ras_int_picked_367 & (~b3_ras_pend_req)) & (~b4_ras_pend_req)))
    b5_ras_int_picked <= (((~que_cas_picked) & b5_ras_pend_req) & _b5_ras_int_picked_388)
    _b6_ras_int_picked_389 = ((que_ras_bank_picked_d1 == lit(32, width: 8)) | ((que_ras_bank_picked_d1 == lit(16, width: 8)) & (~b5_ras_pend_req)))
    _b6_ras_int_picked_390 = (_b6_ras_int_picked_389 | (((que_ras_bank_picked_d1 == lit(8, width: 8)) & (~b5_ras_pend_req)) & (~b4_ras_pend_req)))
    _b6_ras_int_picked_391 = ((((que_ras_bank_picked_d1 == lit(4, width: 8)) & (~b5_ras_pend_req)) & (~b4_ras_pend_req)) & (~b3_ras_pend_req))
    _b6_ras_int_picked_392 = ((((que_ras_bank_picked_d1 == lit(2, width: 8)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req)) & (~b5_ras_pend_req))
    _b6_ras_int_picked_393 = ((_b6_ras_int_picked_390 | _b6_ras_int_picked_391) | (_b6_ras_int_picked_392 & (~b4_ras_pend_req)))
    _b6_ras_int_picked_394 = ((((que_ras_bank_picked_d1 == lit(1, width: 8)) & (~b4_ras_pend_req)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req))
    _b6_ras_int_picked_395 = ((((que_ras_bank_picked_d1 == lit(128, width: 8)) & (~b5_ras_pend_req)) & (~b4_ras_pend_req)) & (~b3_ras_pend_req))
    _b6_ras_int_picked_396 = ((_b6_ras_int_picked_393 | ((_b6_ras_int_picked_394 & (~b1_ras_pend_req)) & (~b5_ras_pend_req))) | (((_b6_ras_int_picked_395 & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req)))
    _b6_ras_int_picked_397 = ((((que_ras_bank_picked_d1 == lit(64, width: 8)) & (~b7_ras_pend_req)) & (~b5_ras_pend_req)) & (~b4_ras_pend_req))
    _b6_ras_int_picked_398 = ((((_b6_ras_int_picked_397 & (~b3_ras_pend_req)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req))
    _b6_ras_int_picked_399 = ((_b6_ras_int_picked_396 | _b6_ras_int_picked_398) | (((_b3_ras_int_picked_367 & (~b3_ras_pend_req)) & (~b4_ras_pend_req)) & (~b5_ras_pend_req)))
    b6_ras_int_picked <= (((~que_cas_picked) & b6_ras_pend_req) & _b6_ras_int_picked_399)
    _b7_ras_int_picked_400 = ((que_ras_bank_picked_d1 == lit(64, width: 8)) | ((que_ras_bank_picked_d1 == lit(32, width: 8)) & (~b6_ras_pend_req)))
    _b7_ras_int_picked_401 = (_b7_ras_int_picked_400 | (((que_ras_bank_picked_d1 == lit(16, width: 8)) & (~b5_ras_pend_req)) & (~b6_ras_pend_req)))
    _b7_ras_int_picked_402 = ((((que_ras_bank_picked_d1 == lit(8, width: 8)) & (~b5_ras_pend_req)) & (~b4_ras_pend_req)) & (~b6_ras_pend_req))
    _b7_ras_int_picked_403 = ((((que_ras_bank_picked_d1 == lit(4, width: 8)) & (~b3_ras_pend_req)) & (~b6_ras_pend_req)) & (~b5_ras_pend_req))
    _b7_ras_int_picked_404 = ((_b7_ras_int_picked_401 | _b7_ras_int_picked_402) | (_b7_ras_int_picked_403 & (~b4_ras_pend_req)))
    _b7_ras_int_picked_405 = ((((que_ras_bank_picked_d1 == lit(2, width: 8)) & (~b4_ras_pend_req)) & (~b3_ras_pend_req)) & (~b2_ras_pend_req))
    _b7_ras_int_picked_406 = ((((que_ras_bank_picked_d1 == lit(1, width: 8)) & (~b5_ras_pend_req)) & (~b4_ras_pend_req)) & (~b3_ras_pend_req))
    _b7_ras_int_picked_407 = ((_b7_ras_int_picked_404 | ((_b7_ras_int_picked_405 & (~b6_ras_pend_req)) & (~b5_ras_pend_req))) | (((_b7_ras_int_picked_406 & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b6_ras_pend_req)))
    _b7_ras_int_picked_408 = ((((que_ras_bank_picked_d1 == lit(128, width: 8)) & (~b6_ras_pend_req)) & (~b5_ras_pend_req)) & (~b4_ras_pend_req))
    _b7_ras_int_picked_409 = ((((_b7_ras_int_picked_408 & (~b3_ras_pend_req)) & (~b2_ras_pend_req)) & (~b1_ras_pend_req)) & (~b0_ras_pend_req))
    _b7_ras_int_picked_410 = ((((_b3_ras_int_picked_367 & (~b3_ras_pend_req)) & (~b4_ras_pend_req)) & (~b5_ras_pend_req)) & (~b6_ras_pend_req))
    b7_ras_int_picked <= (((~que_cas_picked) & b7_ras_pend_req) & ((_b7_ras_int_picked_407 | _b7_ras_int_picked_409) | _b7_ras_int_picked_410))
    b0_ras_picked <= (mux(que_channel_disabled, ch0_que_ras_int_picked[0], b0_ras_int_picked) & (~que_hw_selfrsh))
    b1_ras_picked <= (mux(que_channel_disabled, ch0_que_ras_int_picked[1], b1_ras_int_picked) & (~que_hw_selfrsh))
    b2_ras_picked <= (mux(que_channel_disabled, ch0_que_ras_int_picked[2], b2_ras_int_picked) & (~que_hw_selfrsh))
    b3_ras_picked <= (mux(que_channel_disabled, ch0_que_ras_int_picked[3], b3_ras_int_picked) & (~que_hw_selfrsh))
    b4_ras_picked <= (mux(que_channel_disabled, ch0_que_ras_int_picked[4], b4_ras_int_picked) & (~que_hw_selfrsh))
    b5_ras_picked <= (mux(que_channel_disabled, ch0_que_ras_int_picked[5], b5_ras_int_picked) & (~que_hw_selfrsh))
    b6_ras_picked <= (mux(que_channel_disabled, ch0_que_ras_int_picked[6], b6_ras_int_picked) & (~que_hw_selfrsh))
    b7_ras_picked <= (mux(que_channel_disabled, ch0_que_ras_int_picked[7], b7_ras_int_picked) & (~que_hw_selfrsh))
    _que_cas_valid_411 = cat(
      b7_cas_info[20], b6_cas_info[20], b5_cas_info[20], b4_cas_info[20], b3_cas_info[20],
      b2_cas_info[20], b1_cas_info[20], b0_cas_info[20]
    )
    que_cas_valid <= ((~(que_pos == lit(12, width: 5))).replicate(8) & _que_cas_valid_411)
    b0_phy_bank_bits <= cat(b0_cas_info[27], b0_cas_info[30])
    b1_phy_bank_bits <= cat(b1_cas_info[27], b1_cas_info[30])
    b2_phy_bank_bits <= cat(b2_cas_info[27], b2_cas_info[30])
    b3_phy_bank_bits <= cat(b3_cas_info[27], b3_cas_info[30])
    b4_phy_bank_bits <= cat(b4_cas_info[27], b4_cas_info[30])
    b5_phy_bank_bits <= cat(b5_cas_info[27], b5_cas_info[30])
    b6_phy_bank_bits <= cat(b6_cas_info[27], b6_cas_info[30])
    b7_phy_bank_bits <= cat(b7_cas_info[27], b7_cas_info[30])
    b0_cas_cnt_in <= mux((que_cas_valid[0] & (b0_cas_cnt == lit(255, width: 8))), b0_cas_cnt, mux(que_cas_valid[0], (b0_cas_cnt + lit(1, width: 8)).resize(8), lit(0, width: 8)))
    b1_cas_cnt_in <= mux((que_cas_valid[1] & (b1_cas_cnt == lit(255, width: 8))), b1_cas_cnt, mux(que_cas_valid[1], (b1_cas_cnt + lit(1, width: 8)).resize(8), lit(0, width: 8)))
    b2_cas_cnt_in <= mux((que_cas_valid[2] & (b2_cas_cnt == lit(255, width: 8))), b2_cas_cnt, mux(que_cas_valid[2], (b2_cas_cnt + lit(1, width: 8)).resize(8), lit(0, width: 8)))
    b3_cas_cnt_in <= mux((que_cas_valid[3] & (b3_cas_cnt == lit(255, width: 8))), b3_cas_cnt, mux(que_cas_valid[3], (b3_cas_cnt + lit(1, width: 8)).resize(8), lit(0, width: 8)))
    b4_cas_cnt_in <= mux((que_cas_valid[4] & (b4_cas_cnt == lit(255, width: 8))), b4_cas_cnt, mux(que_cas_valid[4], (b4_cas_cnt + lit(1, width: 8)).resize(8), lit(0, width: 8)))
    b5_cas_cnt_in <= mux((que_cas_valid[5] & (b5_cas_cnt == lit(255, width: 8))), b5_cas_cnt, mux(que_cas_valid[5], (b5_cas_cnt + lit(1, width: 8)).resize(8), lit(0, width: 8)))
    b6_cas_cnt_in <= mux((que_cas_valid[6] & (b6_cas_cnt == lit(255, width: 8))), b6_cas_cnt, mux(que_cas_valid[6], (b6_cas_cnt + lit(1, width: 8)).resize(8), lit(0, width: 8)))
    b7_cas_cnt_in <= mux((que_cas_valid[7] & (b7_cas_cnt == lit(255, width: 8))), b7_cas_cnt, mux(que_cas_valid[7], (b7_cas_cnt + lit(1, width: 8)).resize(8), lit(0, width: 8)))
    _b0_cas_pend_req_412 = ((que_cas_valid[0] & b0_rcd_cnt_is_zero) & ((~que_phy_bank_wait) | (b0_phy_bank_bits == que_phy_bank_picked)))
    _b0_cas_pend_req_413 = (((b0_cas_info[19] & rtw_cnt_is_zero) & wtw_cnt_is_zero) | (((~b0_cas_info[19]) & wtr_cnt_is_zero) & rtr_cnt_is_zero))
    b0_cas_pend_req <= (_b0_cas_pend_req_412 & _b0_cas_pend_req_413)
    _b1_cas_pend_req_414 = ((que_cas_valid[1] & b1_rcd_cnt_is_zero) & ((~que_phy_bank_wait) | (b1_phy_bank_bits == que_phy_bank_picked)))
    _b1_cas_pend_req_415 = (((b1_cas_info[19] & rtw_cnt_is_zero) & wtw_cnt_is_zero) | (((~b1_cas_info[19]) & wtr_cnt_is_zero) & rtr_cnt_is_zero))
    b1_cas_pend_req <= (_b1_cas_pend_req_414 & _b1_cas_pend_req_415)
    _b2_cas_pend_req_416 = ((que_cas_valid[2] & b2_rcd_cnt_is_zero) & ((~que_phy_bank_wait) | (b2_phy_bank_bits == que_phy_bank_picked)))
    _b2_cas_pend_req_417 = (((b2_cas_info[19] & rtw_cnt_is_zero) & wtw_cnt_is_zero) | (((~b2_cas_info[19]) & wtr_cnt_is_zero) & rtr_cnt_is_zero))
    b2_cas_pend_req <= (_b2_cas_pend_req_416 & _b2_cas_pend_req_417)
    _b3_cas_pend_req_418 = ((que_cas_valid[3] & b3_rcd_cnt_is_zero) & ((~que_phy_bank_wait) | (b3_phy_bank_bits == que_phy_bank_picked)))
    _b3_cas_pend_req_419 = (((b3_cas_info[19] & rtw_cnt_is_zero) & wtw_cnt_is_zero) | (((~b3_cas_info[19]) & wtr_cnt_is_zero) & rtr_cnt_is_zero))
    b3_cas_pend_req <= (_b3_cas_pend_req_418 & _b3_cas_pend_req_419)
    _b4_cas_pend_req_420 = ((que_cas_valid[4] & b4_rcd_cnt_is_zero) & ((~que_phy_bank_wait) | (b4_phy_bank_bits == que_phy_bank_picked)))
    _b4_cas_pend_req_421 = (((b4_cas_info[19] & rtw_cnt_is_zero) & wtw_cnt_is_zero) | (((~b4_cas_info[19]) & wtr_cnt_is_zero) & rtr_cnt_is_zero))
    b4_cas_pend_req <= (_b4_cas_pend_req_420 & _b4_cas_pend_req_421)
    _b5_cas_pend_req_422 = ((que_cas_valid[5] & b5_rcd_cnt_is_zero) & ((~que_phy_bank_wait) | (b5_phy_bank_bits == que_phy_bank_picked)))
    _b5_cas_pend_req_423 = (((b5_cas_info[19] & rtw_cnt_is_zero) & wtw_cnt_is_zero) | (((~b5_cas_info[19]) & wtr_cnt_is_zero) & rtr_cnt_is_zero))
    b5_cas_pend_req <= (_b5_cas_pend_req_422 & _b5_cas_pend_req_423)
    _b6_cas_pend_req_424 = ((que_cas_valid[6] & b6_rcd_cnt_is_zero) & ((~que_phy_bank_wait) | (b6_phy_bank_bits == que_phy_bank_picked)))
    _b6_cas_pend_req_425 = (((b6_cas_info[19] & rtw_cnt_is_zero) & wtw_cnt_is_zero) | (((~b6_cas_info[19]) & wtr_cnt_is_zero) & rtr_cnt_is_zero))
    b6_cas_pend_req <= (_b6_cas_pend_req_424 & _b6_cas_pend_req_425)
    _b7_cas_pend_req_426 = ((que_cas_valid[7] & b7_rcd_cnt_is_zero) & ((~que_phy_bank_wait) | (b7_phy_bank_bits == que_phy_bank_picked)))
    _b7_cas_pend_req_427 = (((b7_cas_info[19] & rtw_cnt_is_zero) & wtw_cnt_is_zero) | (((~b7_cas_info[19]) & wtr_cnt_is_zero) & rtr_cnt_is_zero))
    b7_cas_pend_req <= (_b7_cas_pend_req_426 & _b7_cas_pend_req_427)
    _b0_cas_picked_428 = ((que_cas_bank_picked_d1 == lit(128, width: 8)) | ((que_cas_bank_picked_d1 == lit(64, width: 8)) & (~b7_cas_pend_req)))
    _b0_cas_picked_429 = (_b0_cas_picked_428 | (((que_cas_bank_picked_d1 == lit(32, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)))
    _b0_cas_picked_430 = ((((que_cas_bank_picked_d1 == lit(16, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)) & (~b5_cas_pend_req))
    _b0_cas_picked_431 = ((((que_cas_bank_picked_d1 == lit(8, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)) & (~b5_cas_pend_req))
    _b0_cas_picked_432 = ((((que_cas_bank_picked_d1 == lit(4, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)) & (~b5_cas_pend_req))
    _b0_cas_picked_433 = (((_b0_cas_picked_429 | _b0_cas_picked_430) | (_b0_cas_picked_431 & (~b4_cas_pend_req))) | ((_b0_cas_picked_432 & (~b4_cas_pend_req)) & (~b3_cas_pend_req)))
    _b0_cas_picked_434 = ((((que_cas_bank_picked_d1 == lit(2, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)) & (~b5_cas_pend_req))
    _b0_cas_picked_435 = (_b0_cas_picked_433 | (((_b0_cas_picked_434 & (~b4_cas_pend_req)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req)))
    _b0_cas_picked_436 = ((((que_cas_bank_picked_d1 == lit(1, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)) & (~b5_cas_pend_req))
    _b0_cas_picked_437 = ((((_b0_cas_picked_436 & (~b4_cas_pend_req)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req))
    b0_cas_picked <= (b0_cas_pend_req & ((_b0_cas_picked_435 | _b0_cas_picked_437) | (que_cas_bank_picked_d1 == lit(0, width: 8))))
    _b1_cas_picked_438 = ((que_cas_bank_picked_d1 == lit(1, width: 8)) | ((que_cas_bank_picked_d1 == lit(128, width: 8)) & (~b0_cas_pend_req)))
    _b1_cas_picked_439 = (_b1_cas_picked_438 | (((que_cas_bank_picked_d1 == lit(64, width: 8)) & (~b7_cas_pend_req)) & (~b0_cas_pend_req)))
    _b1_cas_picked_440 = ((((que_cas_bank_picked_d1 == lit(32, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)) & (~b0_cas_pend_req))
    _b1_cas_picked_441 = (((_b1_cas_picked_439 | _b1_cas_picked_440) | (_b0_cas_picked_430 & (~b0_cas_pend_req))) | ((_b0_cas_picked_431 & (~b4_cas_pend_req)) & (~b0_cas_pend_req)))
    _b1_cas_picked_442 = (_b1_cas_picked_441 | (((_b0_cas_picked_432 & (~b4_cas_pend_req)) & (~b3_cas_pend_req)) & (~b0_cas_pend_req)))
    _b1_cas_picked_443 = ((((_b0_cas_picked_434 & (~b4_cas_pend_req)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req)) & (~b0_cas_pend_req))
    _b1_cas_picked_444 = ((_b1_cas_picked_442 | _b1_cas_picked_443) | ((que_cas_bank_picked_d1 == lit(0, width: 8)) & (~b0_cas_pend_req)))
    b1_cas_picked <= (b1_cas_pend_req & _b1_cas_picked_444)
    _b2_cas_picked_445 = ((que_cas_bank_picked_d1 == lit(2, width: 8)) | ((que_cas_bank_picked_d1 == lit(1, width: 8)) & (~b1_cas_pend_req)))
    _b2_cas_picked_446 = (_b2_cas_picked_445 | (((que_cas_bank_picked_d1 == lit(128, width: 8)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req)))
    _b2_cas_picked_447 = ((((que_cas_bank_picked_d1 == lit(64, width: 8)) & (~b7_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req))
    _b2_cas_picked_448 = ((((que_cas_bank_picked_d1 == lit(32, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)) & (~b1_cas_pend_req))
    _b2_cas_picked_449 = (((_b2_cas_picked_446 | _b2_cas_picked_447) | (_b2_cas_picked_448 & (~b0_cas_pend_req))) | ((_b0_cas_picked_430 & (~b1_cas_pend_req)) & (~b0_cas_pend_req)))
    _b2_cas_picked_450 = (_b2_cas_picked_449 | (((_b0_cas_picked_431 & (~b4_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req)))
    _b2_cas_picked_451 = ((((_b0_cas_picked_432 & (~b4_cas_pend_req)) & (~b3_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req))
    _b2_cas_picked_452 = ((_b2_cas_picked_450 | _b2_cas_picked_451) | (((que_cas_bank_picked_d1 == lit(0, width: 8)) & (~b0_cas_pend_req)) & (~b1_cas_pend_req)))
    b2_cas_picked <= (b2_cas_pend_req & _b2_cas_picked_452)
    _b3_cas_picked_453 = ((que_cas_bank_picked_d1 == lit(4, width: 8)) | ((que_cas_bank_picked_d1 == lit(2, width: 8)) & (~b2_cas_pend_req)))
    _b3_cas_picked_454 = (_b3_cas_picked_453 | (((que_cas_bank_picked_d1 == lit(1, width: 8)) & (~b1_cas_pend_req)) & (~b2_cas_pend_req)))
    _b3_cas_picked_455 = ((((que_cas_bank_picked_d1 == lit(128, width: 8)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req))
    _b3_cas_picked_456 = ((((que_cas_bank_picked_d1 == lit(64, width: 8)) & (~b7_cas_pend_req)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req))
    _b3_cas_picked_457 = ((((que_cas_bank_picked_d1 == lit(32, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)) & (~b2_cas_pend_req))
    _b3_cas_picked_458 = (((_b3_cas_picked_454 | _b3_cas_picked_455) | (_b3_cas_picked_456 & (~b0_cas_pend_req))) | ((_b3_cas_picked_457 & (~b1_cas_pend_req)) & (~b0_cas_pend_req)))
    _b3_cas_picked_459 = (_b3_cas_picked_458 | (((_b0_cas_picked_430 & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req)))
    _b3_cas_picked_460 = ((((_b0_cas_picked_431 & (~b4_cas_pend_req)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req))
    _b3_cas_picked_461 = ((((que_cas_bank_picked_d1 == lit(0, width: 8)) & (~b0_cas_pend_req)) & (~b1_cas_pend_req)) & (~b2_cas_pend_req))
    b3_cas_picked <= (b3_cas_pend_req & ((_b3_cas_picked_459 | _b3_cas_picked_460) | _b3_cas_picked_461))
    _b4_cas_picked_462 = ((que_cas_bank_picked_d1 == lit(8, width: 8)) | ((que_cas_bank_picked_d1 == lit(4, width: 8)) & (~b3_cas_pend_req)))
    _b4_cas_picked_463 = (_b4_cas_picked_462 | (((que_cas_bank_picked_d1 == lit(2, width: 8)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req)))
    _b4_cas_picked_464 = ((((que_cas_bank_picked_d1 == lit(1, width: 8)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b3_cas_pend_req))
    _b4_cas_picked_465 = ((((que_cas_bank_picked_d1 == lit(128, width: 8)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req))
    _b4_cas_picked_466 = ((((que_cas_bank_picked_d1 == lit(64, width: 8)) & (~b7_cas_pend_req)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req))
    _b4_cas_picked_467 = (((_b4_cas_picked_463 | _b4_cas_picked_464) | (_b4_cas_picked_465 & (~b0_cas_pend_req))) | ((_b4_cas_picked_466 & (~b1_cas_pend_req)) & (~b0_cas_pend_req)))
    _b4_cas_picked_468 = ((((que_cas_bank_picked_d1 == lit(32, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)) & (~b3_cas_pend_req))
    _b4_cas_picked_469 = (_b4_cas_picked_467 | (((_b4_cas_picked_468 & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req)))
    _b4_cas_picked_470 = ((((_b0_cas_picked_430 & (~b3_cas_pend_req)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req))
    b4_cas_picked <= (b4_cas_pend_req & ((_b4_cas_picked_469 | _b4_cas_picked_470) | (_b3_cas_picked_461 & (~b3_cas_pend_req))))
    _b5_cas_picked_471 = ((que_cas_bank_picked_d1 == lit(16, width: 8)) | ((que_cas_bank_picked_d1 == lit(8, width: 8)) & (~b4_cas_pend_req)))
    _b5_cas_picked_472 = (_b5_cas_picked_471 | (((que_cas_bank_picked_d1 == lit(4, width: 8)) & (~b3_cas_pend_req)) & (~b4_cas_pend_req)))
    _b5_cas_picked_473 = ((((que_cas_bank_picked_d1 == lit(2, width: 8)) & (~b2_cas_pend_req)) & (~b4_cas_pend_req)) & (~b3_cas_pend_req))
    _b5_cas_picked_474 = ((((que_cas_bank_picked_d1 == lit(1, width: 8)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req))
    _b5_cas_picked_475 = ((((que_cas_bank_picked_d1 == lit(128, width: 8)) & (~b4_cas_pend_req)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req))
    _b5_cas_picked_476 = (((_b5_cas_picked_472 | _b5_cas_picked_473) | (_b5_cas_picked_474 & (~b4_cas_pend_req))) | ((_b5_cas_picked_475 & (~b1_cas_pend_req)) & (~b0_cas_pend_req)))
    _b5_cas_picked_477 = ((((que_cas_bank_picked_d1 == lit(64, width: 8)) & (~b7_cas_pend_req)) & (~b4_cas_pend_req)) & (~b3_cas_pend_req))
    _b5_cas_picked_478 = (_b5_cas_picked_476 | (((_b5_cas_picked_477 & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req)))
    _b5_cas_picked_479 = ((((que_cas_bank_picked_d1 == lit(32, width: 8)) & (~b7_cas_pend_req)) & (~b6_cas_pend_req)) & (~b4_cas_pend_req))
    _b5_cas_picked_480 = ((((_b5_cas_picked_479 & (~b3_cas_pend_req)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req))
    _b5_cas_picked_481 = ((_b5_cas_picked_478 | _b5_cas_picked_480) | ((_b3_cas_picked_461 & (~b3_cas_pend_req)) & (~b4_cas_pend_req)))
    b5_cas_picked <= (b5_cas_pend_req & _b5_cas_picked_481)
    _b6_cas_picked_482 = ((que_cas_bank_picked_d1 == lit(32, width: 8)) | ((que_cas_bank_picked_d1 == lit(16, width: 8)) & (~b5_cas_pend_req)))
    _b6_cas_picked_483 = (_b6_cas_picked_482 | (((que_cas_bank_picked_d1 == lit(8, width: 8)) & (~b5_cas_pend_req)) & (~b4_cas_pend_req)))
    _b6_cas_picked_484 = ((((que_cas_bank_picked_d1 == lit(4, width: 8)) & (~b5_cas_pend_req)) & (~b4_cas_pend_req)) & (~b3_cas_pend_req))
    _b6_cas_picked_485 = ((((que_cas_bank_picked_d1 == lit(2, width: 8)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req)) & (~b5_cas_pend_req))
    _b6_cas_picked_486 = ((((que_cas_bank_picked_d1 == lit(1, width: 8)) & (~b4_cas_pend_req)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req))
    _b6_cas_picked_487 = (((_b6_cas_picked_483 | _b6_cas_picked_484) | (_b6_cas_picked_485 & (~b4_cas_pend_req))) | ((_b6_cas_picked_486 & (~b1_cas_pend_req)) & (~b5_cas_pend_req)))
    _b6_cas_picked_488 = ((((que_cas_bank_picked_d1 == lit(128, width: 8)) & (~b5_cas_pend_req)) & (~b4_cas_pend_req)) & (~b3_cas_pend_req))
    _b6_cas_picked_489 = (_b6_cas_picked_487 | (((_b6_cas_picked_488 & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req)))
    _b6_cas_picked_490 = ((((que_cas_bank_picked_d1 == lit(64, width: 8)) & (~b7_cas_pend_req)) & (~b5_cas_pend_req)) & (~b4_cas_pend_req))
    _b6_cas_picked_491 = ((((_b6_cas_picked_490 & (~b3_cas_pend_req)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req))
    _b6_cas_picked_492 = ((_b6_cas_picked_489 | _b6_cas_picked_491) | (((_b3_cas_picked_461 & (~b3_cas_pend_req)) & (~b4_cas_pend_req)) & (~b5_cas_pend_req)))
    b6_cas_picked <= (b6_cas_pend_req & _b6_cas_picked_492)
    _b7_cas_picked_493 = ((que_cas_bank_picked_d1 == lit(64, width: 8)) | ((que_cas_bank_picked_d1 == lit(32, width: 8)) & (~b6_cas_pend_req)))
    _b7_cas_picked_494 = (_b7_cas_picked_493 | (((que_cas_bank_picked_d1 == lit(16, width: 8)) & (~b5_cas_pend_req)) & (~b6_cas_pend_req)))
    _b7_cas_picked_495 = ((((que_cas_bank_picked_d1 == lit(8, width: 8)) & (~b5_cas_pend_req)) & (~b4_cas_pend_req)) & (~b6_cas_pend_req))
    _b7_cas_picked_496 = ((((que_cas_bank_picked_d1 == lit(4, width: 8)) & (~b3_cas_pend_req)) & (~b6_cas_pend_req)) & (~b5_cas_pend_req))
    _b7_cas_picked_497 = ((((que_cas_bank_picked_d1 == lit(2, width: 8)) & (~b4_cas_pend_req)) & (~b3_cas_pend_req)) & (~b2_cas_pend_req))
    _b7_cas_picked_498 = (((_b7_cas_picked_494 | _b7_cas_picked_495) | (_b7_cas_picked_496 & (~b4_cas_pend_req))) | ((_b7_cas_picked_497 & (~b6_cas_pend_req)) & (~b5_cas_pend_req)))
    _b7_cas_picked_499 = ((((que_cas_bank_picked_d1 == lit(1, width: 8)) & (~b5_cas_pend_req)) & (~b4_cas_pend_req)) & (~b3_cas_pend_req))
    _b7_cas_picked_500 = (_b7_cas_picked_498 | (((_b7_cas_picked_499 & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b6_cas_pend_req)))
    _b7_cas_picked_501 = ((((que_cas_bank_picked_d1 == lit(128, width: 8)) & (~b6_cas_pend_req)) & (~b5_cas_pend_req)) & (~b4_cas_pend_req))
    _b7_cas_picked_502 = ((((_b7_cas_picked_501 & (~b3_cas_pend_req)) & (~b2_cas_pend_req)) & (~b1_cas_pend_req)) & (~b0_cas_pend_req))
    _b7_cas_picked_503 = ((((_b3_cas_picked_461 & (~b3_cas_pend_req)) & (~b4_cas_pend_req)) & (~b5_cas_pend_req)) & (~b6_cas_pend_req))
    b7_cas_picked <= (b7_cas_pend_req & ((_b7_cas_picked_500 | _b7_cas_picked_502) | _b7_cas_picked_503))
    que_phy_bank_picked_en <= reduce_or(que_cas_picked_d1)
    _que_phy_bank_wait_reset_504 = mux(que_phy_bank_cmd_picked, (rtw_cnt_is_zero & wtw_cnt_is_zero), (rtr_cnt_is_zero & wtr_cnt_is_zero))
    que_phy_bank_wait_reset <= ((~rst_l) | _que_phy_bank_wait_reset_504)
    que_phy_bank_picked <= cat(que_rank_picked, que_cs_picked)
    que_ras_picked <= cat(
      b7_ras_picked, b6_ras_picked, b5_ras_picked, b4_ras_picked, b3_ras_picked, b2_ras_picked,
      b1_ras_picked, b0_ras_picked
    )
    que_ras_int_picked <= cat(
      b7_ras_int_picked, b6_ras_int_picked, b5_ras_int_picked, b4_ras_int_picked, b3_ras_int_picked,
      b2_ras_int_picked, b1_ras_int_picked, b0_ras_int_picked
    )
    que_scrb_picked <= (((que_scrb_indx_val == que_ras_picked) & reduce_or(que_ras_picked)) & (que_scrb_read_valid | que_scrb_write_valid))
    que_scrb_rd_picked <= (((que_scrb_indx_val == que_ras_picked) & reduce_or(que_ras_picked)) & (que_scrb_read_valid & (~que_scrb_write_valid)))
    que_b0_index0_picked <= (que_b0_indx0_val == que_ras_picked)
    que_b0_index1_picked <= (que_b0_indx1_val == que_ras_picked)
    que_b0_index2_picked <= (que_b0_indx2_val == que_ras_picked)
    que_b0_index3_picked <= (que_b0_indx3_val == que_ras_picked)
    que_b0_index4_picked <= (que_b0_indx4_val == que_ras_picked)
    que_b0_index5_picked <= (que_b0_indx5_val == que_ras_picked)
    que_b0_index6_picked <= (que_b0_indx6_val == que_ras_picked)
    que_b0_index7_picked <= (que_b0_indx7_val == que_ras_picked)
    que_rd_addr_picked_vld <= (que_b0_rd_picked & reduce_or(que_ras_picked))
    que_b0_wr_index0_picked <= (que_b0_wr_indx0_val == que_ras_picked)
    que_b0_wr_index1_picked <= (que_b0_wr_indx1_val == que_ras_picked)
    que_b0_wr_index2_picked <= (que_b0_wr_indx2_val == que_ras_picked)
    que_b0_wr_index3_picked <= (que_b0_wr_indx3_val == que_ras_picked)
    que_b0_wr_index4_picked <= (que_b0_wr_indx4_val == que_ras_picked)
    que_b0_wr_index5_picked <= (que_b0_wr_indx5_val == que_ras_picked)
    que_b0_wr_index6_picked <= (que_b0_wr_indx6_val == que_ras_picked)
    que_b0_wr_index7_picked <= (que_b0_wr_indx7_val == que_ras_picked)
    _que_b0_rd_index_picked_505 = mux(que_b0_index2_picked, b0_collapse_fifo_ent2_q[5..3], mux(que_b0_index1_picked, b0_collapse_fifo_ent1_q[5..3], b0_collapse_fifo_ent0_q[5..3]))
    _que_b0_rd_index_picked_506 = mux(que_b0_index4_picked, b0_collapse_fifo_ent4_q[5..3], mux(que_b0_index3_picked, b0_collapse_fifo_ent3_q[5..3], _que_b0_rd_index_picked_505))
    _que_b0_rd_index_picked_507 = mux(que_b0_index6_picked, b0_collapse_fifo_ent6_q[5..3], mux(que_b0_index5_picked, b0_collapse_fifo_ent5_q[5..3], _que_b0_rd_index_picked_506))
    que_b0_rd_index_picked <= mux(que_b0_index7_picked, b0_collapse_fifo_ent7_q[5..3], _que_b0_rd_index_picked_507)
    que_b0_rd_addr_picked <= case_expr(que_b0_rd_index_picked, {
      4 => readqbank0addr4,
      5 => readqbank0addr5,
      6 => readqbank0addr6,
      7 => readqbank0addr7,
      1 => readqbank0addr1,
      2 => readqbank0addr2,
      3 => readqbank0addr3
    }, default: readqbank0addr0, width: 36)
    que_b0_rd_id_picked <= case_expr(que_b0_rd_index_picked, {
      4 => readqbank0id4,
      5 => readqbank0id5,
      6 => readqbank0id6,
      7 => readqbank0id7,
      1 => readqbank0id1,
      2 => readqbank0id2,
      3 => readqbank0id3
    }, default: readqbank0id0, width: 3)
    _que_b0_wr_index_picked_508 = mux(que_b0_wr_index1_picked, b0_wr_collapse_fifo_ent1_q[5..3], b0_wr_collapse_fifo_ent0_q[5..3])
    _que_b0_wr_index_picked_509 = mux(que_b0_wr_index3_picked, b0_wr_collapse_fifo_ent3_q[5..3], mux(que_b0_wr_index2_picked, b0_wr_collapse_fifo_ent2_q[5..3], _que_b0_wr_index_picked_508))
    _que_b0_wr_index_picked_510 = mux(que_b0_wr_index5_picked, b0_wr_collapse_fifo_ent5_q[5..3], mux(que_b0_wr_index4_picked, b0_wr_collapse_fifo_ent4_q[5..3], _que_b0_wr_index_picked_509))
    que_b0_wr_index_picked <= mux(que_b0_wr_index7_picked, b0_wr_collapse_fifo_ent7_q[5..3], mux(que_b0_wr_index6_picked, b0_wr_collapse_fifo_ent6_q[5..3], _que_b0_wr_index_picked_510))
    que_b0_wr_addr_picked <= case_expr(que_b0_wr_index_picked, {
      4 => writeqbank0addr4,
      5 => writeqbank0addr5,
      6 => writeqbank0addr6,
      7 => writeqbank0addr7,
      1 => writeqbank0addr1,
      2 => writeqbank0addr2,
      3 => writeqbank0addr3
    }, default: writeqbank0addr0, width: 36)
    que_b0_wr_id_picked <= case_expr(que_b0_wr_index_picked, {
      4 => writeqaddr4,
      5 => writeqaddr5,
      6 => writeqaddr6,
      7 => writeqaddr7,
      1 => writeqaddr1,
      2 => writeqaddr2,
      3 => writeqaddr3
    }, default: writeqaddr0, width: 3)
    que_rd_addr_picked <= cat(
      que_b0_rd_addr_picked[35], que_b0_rd_addr_picked[33], que_b0_rd_addr_picked[31..5],
      que_b0_rd_addr_picked[2..0]
    )
    _que_wr_addr_picked_vld_511 = (((que_b0_wr_index0_picked | que_b0_wr_index1_picked) | que_b0_wr_index2_picked) | que_b0_wr_index3_picked)
    _que_wr_addr_picked_vld_512 = (((_que_wr_addr_picked_vld_511 | que_b0_wr_index4_picked) | que_b0_wr_index5_picked) | que_b0_wr_index6_picked)
    que_wr_addr_picked_vld <= (_que_wr_addr_picked_vld_512 | que_b0_wr_index7_picked)
    _que_b0_wr_index_pend_513 = cat(
      writeqbank0addr0[35], writeqbank0addr0[33], writeqbank0addr0[31..5], writeqbank0addr0[2..0]
    )
    _que_b0_wr_index_pend_514 = cat(
      writeqbank0addr1[35], writeqbank0addr1[33], writeqbank0addr1[31..5], writeqbank0addr1[2..0]
    )
    _que_b0_wr_index_pend_515 = (((que_rd_addr_picked == _que_b0_wr_index_pend_513) & writeqbank0vld0_arb) | ((que_rd_addr_picked == _que_b0_wr_index_pend_514) & writeqbank0vld1_arb))
    _que_b0_wr_index_pend_516 = cat(
      writeqbank0addr2[35], writeqbank0addr2[33], writeqbank0addr2[31..5], writeqbank0addr2[2..0]
    )
    _que_b0_wr_index_pend_517 = (_que_b0_wr_index_pend_515 | ((que_rd_addr_picked == _que_b0_wr_index_pend_516) & writeqbank0vld2_arb))
    _que_b0_wr_index_pend_518 = cat(
      writeqbank0addr3[35], writeqbank0addr3[33], writeqbank0addr3[31..5], writeqbank0addr3[2..0]
    )
    _que_b0_wr_index_pend_519 = (_que_b0_wr_index_pend_517 | ((que_rd_addr_picked == _que_b0_wr_index_pend_518) & writeqbank0vld3_arb))
    _que_b0_wr_index_pend_520 = cat(
      writeqbank0addr4[35], writeqbank0addr4[33], writeqbank0addr4[31..5], writeqbank0addr4[2..0]
    )
    _que_b0_wr_index_pend_521 = (_que_b0_wr_index_pend_519 | ((que_rd_addr_picked == _que_b0_wr_index_pend_520) & writeqbank0vld4_arb))
    _que_b0_wr_index_pend_522 = cat(
      writeqbank0addr5[35], writeqbank0addr5[33], writeqbank0addr5[31..5], writeqbank0addr5[2..0]
    )
    _que_b0_wr_index_pend_523 = (_que_b0_wr_index_pend_521 | ((que_rd_addr_picked == _que_b0_wr_index_pend_522) & writeqbank0vld5_arb))
    _que_b0_wr_index_pend_524 = cat(
      writeqbank0addr6[35], writeqbank0addr6[33], writeqbank0addr6[31..5], writeqbank0addr6[2..0]
    )
    _que_b0_wr_index_pend_525 = (_que_b0_wr_index_pend_523 | ((que_rd_addr_picked == _que_b0_wr_index_pend_524) & writeqbank0vld6_arb))
    _que_b0_wr_index_pend_526 = cat(
      writeqbank0addr7[35], writeqbank0addr7[33], writeqbank0addr7[31..5], writeqbank0addr7[2..0]
    )
    _que_b0_wr_index_pend_527 = (_que_b0_wr_index_pend_525 | ((que_rd_addr_picked == _que_b0_wr_index_pend_526) & writeqbank0vld7_arb))
    que_b0_wr_index_pend <= ((_que_b0_wr_index_pend_527 & que_wr_addr_picked_vld) & que_rd_addr_picked_vld)
    _que_b0_rd_picked_528 = ((((que_b0_index0_picked | que_b0_index1_picked) | que_b0_index2_picked) | que_b0_index3_picked) | que_b0_index4_picked)
    que_b0_rd_picked <= (((_que_b0_rd_picked_528 | que_b0_index5_picked) | que_b0_index6_picked) | que_b0_index7_picked)
    que_b0_wr_picked <= (_que_wr_addr_picked_vld_512 | que_b0_wr_index7_picked)
    que_wr_starve_cnt_rst_l <= (rst_l & (que_b0_wrq_full | que_pick_wr_first))
    que_wr_starve_cnt_in <= mux(que_pick_wr_first, (que_wr_starve_cnt - lit(1, width: 6)), (que_wr_starve_cnt + lit(1, width: 6)).resize(6))
    que_pick_wr_first_in <= (que_wr_starve_cnt == lit(62, width: 6))
    que_pick_wr_first_rst_l <= (rst_l & (~(que_wr_starve_cnt == lit(0, width: 6))))
    _que_b0_addr_picked_529 = mux(que_b0_rd_picked, que_b0_rd_addr_picked, mux(que_b0_wr_picked, que_b0_wr_addr_picked, que_rd_addr0))
    que_b0_addr_picked <= mux(((que_b0_wr_index_pend & que_b0_rd_picked) | (que_pick_wr_first & que_b0_wr_picked)), que_b0_wr_addr_picked, _que_b0_addr_picked_529)
    _que_b0_id_picked_530 = mux(que_b0_rd_picked, que_b0_rd_id_picked, mux(que_b0_wr_picked, que_b0_wr_id_picked, que_rd_id0))
    que_b0_id_picked <= mux(((que_b0_wr_index_pend & que_b0_rd_picked) | (que_pick_wr_first & que_b0_wr_picked)), que_b0_wr_id_picked, _que_b0_id_picked_530)
    que_b0_cmd_picked <= mux(((que_b0_wr_index_pend & que_b0_rd_picked) | (que_pick_wr_first & que_b0_wr_picked)), lit(1, width: 1), mux(que_b0_rd_picked, lit(0, width: 1), que_b0_wr_picked))
    _que_b0_index_picked_531 = mux(que_b0_rd_picked, que_b0_rd_index_picked, mux(que_b0_wr_picked, que_b0_wr_index_picked, que_rd_addr_in))
    que_b0_index_picked <= mux(((que_b0_wr_index_pend & que_b0_rd_picked) | (que_pick_wr_first & que_b0_wr_picked)), que_b0_wr_index_picked, _que_b0_index_picked_531)
    que_ch01_addr_picked <= mux(que_channel_picked_internal, ch1_que_b0_addr_picked, que_b0_addr_picked)
    que_ch01_id_picked <= mux(que_channel_picked_internal, ch1_que_b0_id_picked, que_b0_id_picked)
    que_ch01_index_picked <= mux(que_channel_picked_internal, ch1_que_b0_index_picked, que_b0_index_picked)
    que_ch01_cmd_picked <= mux(que_channel_picked_internal, ch1_que_b0_cmd_picked, que_b0_cmd_picked)
    _que_scrb_addr_p1_532 = cat(
      lit(0, width: 1), que_scrb_rank_addr, que_scrb_stack_addr, que_scrb_ras_addr, que_scrb_cas_addr,
      que_scrb_bank, lit(0, width: 3)
    )
    _que_scrb_addr_p1_533 = cat(
      que_scrb_rank_addr, que_scrb_stack_addr, que_scrb_ras_addr, que_scrb_cas_addr, que_scrb_bank,
      lit(0, width: 4)
    )
    que_scrb_addr_p1 <= mux(two_channel_mode, _que_scrb_addr_p1_532, _que_scrb_addr_p1_533)
    que_scrb_addr_en <= (~que_scrb_write_valid_d1)
    two_channel_mode <= (que_channel_disabled | other_que_channel_disabled)
    que_split_scrb_addr <= mux(que_addr_bank_low_sel, que_split_scrb_addr_lo, que_split_scrb_addr_hi)
    _que_scrb_bank_valid_534 = cat(
      (que_split_scrb_addr[2..0] == lit(7, width: 3)),
      (que_split_scrb_addr[2..0] == lit(6, width: 3)),
      (que_split_scrb_addr[2..0] == lit(5, width: 3)),
      (que_split_scrb_addr[2..0] == lit(4, width: 3)),
      (que_split_scrb_addr[2..0] == lit(3, width: 3)),
      (que_split_scrb_addr[2..0] == lit(2, width: 3)),
      (que_split_scrb_addr[2..0] == lit(1, width: 3)),
      (que_split_scrb_addr[2..0] == lit(0, width: 3))
    )
    que_scrb_bank_valid <= ((que_scrb_read_valid | que_scrb_write_valid).replicate(8) & _que_scrb_bank_valid_534)
    que_scrb_addr_picked <= mux(que_scrb_picked, que_split_scrb_addr, que_ch01_addr_picked)
    que_rank_adr <= que_scrb_addr_picked[35]
    que_addr_parity <= que_scrb_addr_picked[34]
    que_stack_adr <= que_scrb_addr_picked[33]
    que_addr_err <= que_scrb_addr_picked[32]
    que_ras_adr <= que_scrb_addr_picked[31..17]
    que_cas_adr <= que_scrb_addr_picked[16..3]
    que_bank_adr <= que_scrb_addr_picked[2..0]
    que_id_picked <= que_ch01_id_picked
    que_index_picked <= que_ch01_index_picked
    que_cmd_picked <= mux(que_scrb_picked, que_scrb_write_valid, que_ch01_cmd_picked)
    que_dram_addr_err <= que_addr_err
    que_bank0_cas_valid <= (~b0_cas_picked)
    que_bank1_cas_valid <= (~b1_cas_picked)
    que_bank2_cas_valid <= (~b2_cas_picked)
    que_bank3_cas_valid <= (~b3_cas_picked)
    que_bank4_cas_valid <= (~b4_cas_picked)
    que_bank5_cas_valid <= (~b5_cas_picked)
    que_bank6_cas_valid <= (~b6_cas_picked)
    que_bank7_cas_valid <= (~b7_cas_picked)
    que_bank0_cas_en <= ((~que_channel_disabled) & (b0_ras_picked | b0_cas_picked))
    que_bank1_cas_en <= ((~que_channel_disabled) & (b1_ras_picked | b1_cas_picked))
    que_bank2_cas_en <= ((~que_channel_disabled) & (b2_ras_picked | b2_cas_picked))
    que_bank3_cas_en <= ((~que_channel_disabled) & (b3_ras_picked | b3_cas_picked))
    que_bank4_cas_en <= ((~que_channel_disabled) & (b4_ras_picked | b4_cas_picked))
    que_bank5_cas_en <= ((~que_channel_disabled) & (b5_ras_picked | b5_cas_picked))
    que_bank6_cas_en <= ((~que_channel_disabled) & (b6_ras_picked | b6_cas_picked))
    que_bank7_cas_en <= ((~que_channel_disabled) & (b7_ras_picked | b7_cas_picked))
    _que_mux_cas_adr_535 = mux(b1_cas_picked, cat(lit(0, width: 1), b1_cas_info[16..3]), cat(lit(0, width: 1), b0_cas_info[16..3]))
    _que_mux_cas_adr_536 = mux(b3_cas_picked, cat(lit(0, width: 1), b3_cas_info[16..3]), mux(b2_cas_picked, cat(lit(0, width: 1), b2_cas_info[16..3]), _que_mux_cas_adr_535))
    _que_mux_cas_adr_537 = mux(b5_cas_picked, cat(lit(0, width: 1), b5_cas_info[16..3]), mux(b4_cas_picked, cat(lit(0, width: 1), b4_cas_info[16..3]), _que_mux_cas_adr_536))
    que_mux_cas_adr <= mux(b7_cas_picked, cat(lit(0, width: 1), b7_cas_info[16..3]), mux(b6_cas_picked, cat(lit(0, width: 1), b6_cas_info[16..3]), _que_mux_cas_adr_537))
    _que_mux_bank_adr_538 = mux(b3_cas_picked, b3_cas_info[2..0], mux(b2_cas_picked, b2_cas_info[2..0], mux(b1_cas_picked, b1_cas_info[2..0], b0_cas_info[2..0])))
    _que_mux_bank_adr_539 = mux(b5_cas_picked, b5_cas_info[2..0], mux(b4_cas_picked, b4_cas_info[2..0], _que_mux_bank_adr_538))
    que_mux_bank_adr <= mux(b7_cas_picked, b7_cas_info[2..0], mux(b6_cas_picked, b6_cas_info[2..0], _que_mux_bank_adr_539))
    _que_mux_write_en_540 = mux(b2_cas_picked, b2_cas_info[19], mux(b1_cas_picked, b1_cas_info[19], mux(b0_cas_picked, b0_cas_info[19], lit(0, width: 1))))
    _que_mux_write_en_541 = mux(b5_cas_picked, b5_cas_info[19], mux(b4_cas_picked, b4_cas_info[19], mux(b3_cas_picked, b3_cas_info[19], _que_mux_write_en_540)))
    que_mux_write_en <= mux(b7_cas_picked, b7_cas_info[19], mux(b6_cas_picked, b6_cas_info[19], _que_mux_write_en_541))
    _que_mux_rank_adr_542 = mux(b3_cas_picked, b3_cas_info[27], mux(b2_cas_picked, b2_cas_info[27], mux(b1_cas_picked, b1_cas_info[27], b0_cas_info[27])))
    _que_mux_rank_adr_543 = mux(b6_cas_picked, b6_cas_info[27], mux(b5_cas_picked, b5_cas_info[27], mux(b4_cas_picked, b4_cas_info[27], _que_mux_rank_adr_542)))
    que_mux_rank_adr <= mux(b7_cas_picked, b7_cas_info[27], _que_mux_rank_adr_543)
    _que_mux_stack_adr_544 = mux(b3_cas_picked, b3_cas_info[30], mux(b2_cas_picked, b2_cas_info[30], mux(b1_cas_picked, b1_cas_info[30], b0_cas_info[30])))
    _que_mux_stack_adr_545 = mux(b5_cas_picked, b5_cas_info[30], mux(b4_cas_picked, b4_cas_info[30], _que_mux_stack_adr_544))
    que_mux_stack_adr <= mux(b7_cas_picked, b7_cas_info[30], mux(b6_cas_picked, b6_cas_info[30], _que_mux_stack_adr_545))
    que_write_en_int <= (que_mux_write_en_d1 & reduce_or(que_cas_picked_io_d1))
    dram_io_addr <= mux(que_mux_special_data, que_po_addr, mux(reduce_or(que_ras_picked_io_d1), que_ras_adr_d1, que_mux_cas_adr_d1))
    dram_io_bank <= mux(que_mux_special_data, que_po_bank, mux(reduce_or(que_ras_picked_io_d1), que_bank_adr_d1, que_mux_bank_adr_d1))
    dram_io_ras_l <= mux(que_mux_special_data, que_po_ras_l, (~reduce_or(que_ras_picked_io_d1)))
    dram_io_cas_l <= mux(que_mux_special_data, que_po_cas_l, (~reduce_or(que_cas_picked_io_d1)))
    dram_io_write_en_l <= mux(que_mux_special_data, que_po_write_en_l, (~que_write_en_int))
    config_reg <= cat(
      ff_ras_addr_bits_q, chip_config_reg_4_4, ff_cas_addr_bits_r_q, chip_config_reg_2_1,
      chip_config_reg_0_0
    )
    dram_io_channel_disabled <= que_channel_disabled
    dram_io_sw_mux_cnt_in <= (dram_io_sw_mux_cnt + lit(1, width: 2)).resize(2)
    dram_io_sw_mux_cnt_en <= (reduce_or(dram_io_sw_mux_cnt) | dram_io_pad_enable)
    _dram_io_pad_enable_in_546 = (((que_tot_data_del_cnt - lit(2, width: 4)) == que_b0_data_rtn_cnt) | ((que_tot_data_del_cnt - lit(2, width: 4)) == que_b1_data_rtn_cnt))
    _dram_io_pad_enable_in_547 = (_dram_io_pad_enable_in_546 | ((que_tot_data_del_cnt - lit(2, width: 4)) == que_b2_data_rtn_cnt))
    _dram_io_pad_enable_in_548 = (_dram_io_pad_enable_in_547 | ((que_tot_data_del_cnt - lit(2, width: 4)) == que_b3_data_rtn_cnt))
    _dram_io_pad_enable_in_549 = (_dram_io_pad_enable_in_548 | ((que_tot_data_del_cnt - lit(2, width: 4)) == que_b4_data_rtn_cnt))
    _dram_io_pad_enable_in_550 = (_dram_io_pad_enable_in_549 | ((que_tot_data_del_cnt - lit(2, width: 4)) == que_b5_data_rtn_cnt))
    _dram_io_pad_enable_in_551 = (_dram_io_pad_enable_in_550 | ((que_tot_data_del_cnt - lit(2, width: 4)) == que_b6_data_rtn_cnt))
    dram_io_pad_enable_in <= (_dram_io_pad_enable_in_551 | ((que_tot_data_del_cnt - lit(2, width: 4)) == que_b7_data_rtn_cnt))
    _que_b0_wr_data_addr_picked_552 = mux(b6_cas_picked, cat(b6_cas_info[26], b6_cas_info[18..17]), cat(b7_cas_info[26], b7_cas_info[18..17]))
    _que_b0_wr_data_addr_picked_553 = mux(b4_cas_picked, cat(b4_cas_info[26], b4_cas_info[18..17]), mux(b5_cas_picked, cat(b5_cas_info[26], b5_cas_info[18..17]), _que_b0_wr_data_addr_picked_552))
    _que_b0_wr_data_addr_picked_554 = mux(b2_cas_picked, cat(b2_cas_info[26], b2_cas_info[18..17]), mux(b3_cas_picked, cat(b3_cas_info[26], b3_cas_info[18..17]), _que_b0_wr_data_addr_picked_553))
    que_b0_wr_data_addr_picked <= mux(b0_cas_picked, cat(b0_cas_info[26], b0_cas_info[18..17]), mux(b1_cas_picked, cat(b1_cas_info[26], b1_cas_info[18..17]), _que_b0_wr_data_addr_picked_554))
    que_write_addr_updt <= (que_mux_write_en & ((_que_cas_picked_332 | b1_cas_picked) | b0_cas_picked))
    _que_wr_index01_picked_555 = mux(b1_cas_picked, cat(b1_cas_info[19], b1_cas_info[24..22]), cat(b0_cas_info[19], b0_cas_info[24..22]))
    _que_wr_index01_picked_556 = mux(b3_cas_picked, cat(b3_cas_info[19], b3_cas_info[24..22]), mux(b2_cas_picked, cat(b2_cas_info[19], b2_cas_info[24..22]), _que_wr_index01_picked_555))
    _que_wr_index01_picked_557 = mux(b5_cas_picked, cat(b5_cas_info[19], b5_cas_info[24..22]), mux(b4_cas_picked, cat(b4_cas_info[19], b4_cas_info[24..22]), _que_wr_index01_picked_556))
    que_wr_index01_picked <= mux(b7_cas_picked, cat(b7_cas_info[19], b7_cas_info[24..22]), mux(b6_cas_picked, cat(b6_cas_info[19], b6_cas_info[24..22]), _que_wr_index01_picked_557))
    _que_wr_cas_ch01_picked_558 = mux(b3_cas_picked, b3_cas_info[29], mux(b2_cas_picked, b2_cas_info[29], mux(b1_cas_picked, b1_cas_info[29], b0_cas_info[29])))
    _que_wr_cas_ch01_picked_559 = mux(b5_cas_picked, b5_cas_info[29], mux(b4_cas_picked, b4_cas_info[29], _que_wr_cas_ch01_picked_558))
    que_wr_cas_ch01_picked <= mux(b7_cas_picked, b7_cas_info[29], mux(b6_cas_picked, b6_cas_info[29], _que_wr_cas_ch01_picked_559))
    que_index01_picked_p1 <= que_wl_index01_picked0_d1
    que_cas_ch01_picked_p1 <= que_wl_cas_ch01_picked0_d1
    que_wr_picked_p1 <= que_wl_data_addr0_load_d1
    que_cl2_stg_info <= cat(
      que_write_addr_updt, cat(que_b0_wr_data_addr_picked, lit(0, width: 1)), que_scrb_write_req,
      que_l2if_send_info_in[9], que_wr_index01_picked, que_wr_cas_ch01_picked
    )
    _que_wl_cas_ch01_picked0_560 = case_expr(cat(mode_reg_6_6, mode_reg_5_5, mode_reg_4_4), {
      2 => que_cl2_stg_info,
      3 => que_cl3_stg_info,
      4 => que_cl4_stg_info
    }, default: que_cl5_stg_info, width: 12)
    que_wl_cas_ch01_picked0 <= _que_wl_cas_ch01_picked0_560[0]
    que_wl_index01_picked0 <= _que_wl_cas_ch01_picked0_560[4..1]
    que_wl_addr_parity0 <= _que_wl_cas_ch01_picked0_560[5]
    que_wl_scrb_wr_req0 <= _que_wl_cas_ch01_picked0_560[6]
    que_wl_data_addr0 <= _que_wl_cas_ch01_picked0_560[10..7]
    que_wl_data_addr0_load <= _que_wl_cas_ch01_picked0_560[11]
    que_b0_data_addr_1p <= mux(que_wl_data_addr0_load_d1, (que_wl_data_addr0_d1 + lit(1, width: 4)).resize(4), que_wl_data_addr0)
    _que_b0_data_en_1p_561 = ((que_wl_data_addr0_load & (~que_wl_scrb_wr_req0)) | (que_wl_data_addr0_load_d1 & (~que_wl_scrb_wr_req0_d1)))
    que_b0_data_en_1p <= (~_que_b0_data_en_1p_561)
    que_b0_cas_ch01_picked_1p <= mux(que_wl_data_addr0_load_d1, que_wl_cas_ch01_picked0_d1, que_wl_cas_ch01_picked0)
    que_mem_addr_en <= mux(que_channel_disabled, ch0_que_b0_data_addr[5..4], que_b0_data_addr[5..4])
    que_st_cmd_addr_parity <= que_wl_addr_parity0_d1
    que_drive_dqs <= que_wl_data_addr0_load_d1
    que_burst_wr_cnt_in <= (que_burst_wr_cnt + lit(1, width: 1)).resize(1)
    que_burst_write_cnt_en <= (que_drive_dqs_1f | que_burst_wr_cnt)
    dram_io_drive_data_1p <= ((que_drive_dqs_1f | que_burst_wr_cnt) | que_channel_disabled)
    dram_io_drive_enable_1p <= ((dram_io_drive_data_1p | que_drive_dqs) | que_channel_disabled)
    _que_scrb_write_req_562 = mux(b1_cas_picked, (b1_cas_info[21] & (~b1_cas_info[25])), mux(b0_cas_picked, (b0_cas_info[21] & (~b0_cas_info[25])), lit(0, width: 1)))
    _que_scrb_write_req_563 = mux(b3_cas_picked, (b3_cas_info[21] & (~b3_cas_info[25])), mux(b2_cas_picked, (b2_cas_info[21] & (~b2_cas_info[25])), _que_scrb_write_req_562))
    _que_scrb_write_req_564 = mux(b5_cas_picked, (b5_cas_info[21] & (~b5_cas_info[25])), mux(b4_cas_picked, (b4_cas_info[21] & (~b4_cas_info[25])), _que_scrb_write_req_563))
    _que_scrb_write_req_565 = mux(b7_cas_picked, (b7_cas_info[21] & (~b7_cas_info[25])), mux(b6_cas_picked, (b6_cas_info[21] & (~b6_cas_info[25])), _que_scrb_write_req_564))
    que_scrb_write_req <= (que_mux_write_en & _que_scrb_write_req_565)
    que_bypass_scrb_data_p1 <= que_wl_scrb_wr_req0_d1
    que_int_wr_que_inv_info <= cat(
      que_int_bypass_scrb_data, que_int_wr_picked, que_int_index01_picked, que_int_cas_ch01_picked
    )
    que_wr_que_inv_info <= mux(que_channel_disabled, ch1_que_int_wr_que_inv_info, que_int_wr_que_inv_info)
    que_cas_ch01_picked <= que_wr_que_inv_info[0]
    que_index01_picked <= que_wr_que_inv_info[4..1]
    que_wr_picked <= que_wr_que_inv_info[5]
    que_bypass_scrb_data <= que_wr_que_inv_info[6]
    _que_l2_send_id_566 = cat(
      b0_cas_info[31], b0_cas_info[29..28], b0_cas_info[26], b0_cas_info[25], b0_cas_info[18..17],
      b0_cas_info[4..3]
    )
    _que_l2_send_id_567 = cat(
      b1_cas_info[31], b1_cas_info[29..28], b1_cas_info[26], b1_cas_info[25], b1_cas_info[18..17],
      b1_cas_info[4..3]
    )
    _que_l2_send_id_568 = cat(
      b2_cas_info[31], b2_cas_info[29..28], b2_cas_info[26], b2_cas_info[25], b2_cas_info[18..17],
      b2_cas_info[4..3]
    )
    _que_l2_send_id_569 = cat(
      b3_cas_info[31], b3_cas_info[29..28], b3_cas_info[26], b3_cas_info[25], b3_cas_info[18..17],
      b3_cas_info[4..3]
    )
    _que_l2_send_id_570 = cat(
      b4_cas_info[31], b4_cas_info[29..28], b4_cas_info[26], b4_cas_info[25], b4_cas_info[18..17],
      b4_cas_info[4..3]
    )
    _que_l2_send_id_571 = cat(
      b5_cas_info[31], b5_cas_info[29..28], b5_cas_info[26], b5_cas_info[25], b5_cas_info[18..17],
      b5_cas_info[4..3]
    )
    _que_l2_send_id_572 = cat(
      b6_cas_info[31], b6_cas_info[29..28], b6_cas_info[26], b6_cas_info[25], b6_cas_info[18..17],
      b6_cas_info[4..3]
    )
    _que_l2_send_id_573 = cat(
      b7_cas_info[31], b7_cas_info[29..28], b7_cas_info[26], b7_cas_info[25], b7_cas_info[18..17],
      b7_cas_info[4..3]
    )
    _que_l2_send_id_574 = mux(b6_cas_picked, _que_l2_send_id_572, mux(b7_cas_picked, _que_l2_send_id_573, lit(0, width: 9)))
    _que_l2_send_id_575 = mux(b4_cas_picked, _que_l2_send_id_570, mux(b5_cas_picked, _que_l2_send_id_571, _que_l2_send_id_574))
    _que_l2_send_id_576 = mux(b2_cas_picked, _que_l2_send_id_568, mux(b3_cas_picked, _que_l2_send_id_569, _que_l2_send_id_575))
    que_l2_send_id <= mux(b0_cas_picked, _que_l2_send_id_566, mux(b1_cas_picked, _que_l2_send_id_567, _que_l2_send_id_576))
    que_l2_b0_val <= ((que_cas_picked & (~que_l2_send_id[4])) & (~que_mux_write_en))
    que_l2if_send_info_in <= cat(
      que_l2_send_id[8..6], que_l2_b0_val, que_l2_send_id[4], que_l2_send_id[5], que_l2_send_id[3..0]
    )
    que_dram_clk_toggle_in <= (~que_dram_clk_toggle)
    dram_io_cke_p1 <= mux(que_cke_reg, (~que_pull_cke_low), lit(0, width: 1))
    _que_po_addr_p1_577 = cat(
      cat(ext_mode_reg1_14_11, ff_ext_mode_reg1_s_q), lit(7, width: 3), ff_ext_mode_reg1_r_q[6..0]
    )
    _que_po_addr_p1_578 = cat(
      cat(ext_mode_reg1_14_11, ff_ext_mode_reg1_s_q), lit(0, width: 3), ff_ext_mode_reg1_r_q[6..0]
    )
    _que_po_addr_p1_579 = mux(((que_pos == lit(8, width: 5)) & rfc_cnt_is_zero), cat(lit(0, width: 2), (wr_reg - lit(1, width: 4)), lit(0, width: 2), mode_reg), lit(0x400, width: 15))
    _que_po_addr_p1_580 = mux(((que_pos == lit(4, width: 5)) & mrd_cnt_is_zero), cat(lit(0, width: 2), (wr_reg - lit(1, width: 4)), lit(2, width: 2), mode_reg), _que_po_addr_p1_579)
    _que_po_addr_p1_581 = mux(((que_pos == lit(19, width: 5)) & mrd_cnt_is_zero), _que_po_addr_p1_578, _que_po_addr_p1_580)
    _que_po_addr_p1_582 = mux(((que_pos == lit(18, width: 5)) & mrd_cnt_is_zero), _que_po_addr_p1_577, _que_po_addr_p1_581)
    _que_po_addr_p1_583 = mux(((que_pos == lit(16, width: 5)) & rp_cnt_is_zero), ext_mode_reg2, mux(((que_pos == lit(17, width: 5)) & mrd_cnt_is_zero), ext_mode_reg3, _que_po_addr_p1_582))
    que_po_addr_p1 <= mux(que_channel_disabled, lit(0x3fff, width: 15), mux(((que_pos == lit(3, width: 5)) & mrd_cnt_is_zero), ext_mode_reg1, _que_po_addr_p1_583))
    _que_po_bank_p1_584 = (((que_pos == lit(3, width: 5)) & mrd_cnt_is_zero) | ((que_pos == lit(19, width: 5)) & mrd_cnt_is_zero))
    _que_po_bank_p1_585 = mux(((que_pos == lit(16, width: 5)) & rp_cnt_is_zero), lit(2, width: 3), mux(((que_pos == lit(17, width: 5)) & mrd_cnt_is_zero), lit(3, width: 3), lit(0, width: 3)))
    _que_po_bank_p1_586 = mux((_que_po_bank_p1_584 | ((que_pos == lit(18, width: 5)) & mrd_cnt_is_zero)), lit(1, width: 3), _que_po_bank_p1_585)
    que_po_bank_p1 <= mux(que_channel_disabled, lit(7, width: 3), _que_po_bank_p1_586)
    _que_po_ras_l_p1_587 = (((que_pos == lit(3, width: 5)) & mrd_cnt_is_zero) | ((que_pos == lit(16, width: 5)) & rp_cnt_is_zero))
    _que_po_ras_l_p1_588 = ((_que_po_ras_l_p1_587 | ((que_pos == lit(17, width: 5)) & mrd_cnt_is_zero)) | ((que_pos == lit(4, width: 5)) & mrd_cnt_is_zero))
    _que_po_ras_l_p1_589 = ((_que_po_ras_l_p1_588 | ((que_pos == lit(18, width: 5)) & mrd_cnt_is_zero)) | ((que_pos == lit(19, width: 5)) & mrd_cnt_is_zero))
    _que_po_ras_l_p1_590 = ((_que_po_ras_l_p1_589 | ((que_pos == lit(8, width: 5)) & rfc_cnt_is_zero)) | (que_pos == lit(2, width: 5)))
    _que_po_ras_l_p1_591 = ((_que_po_ras_l_p1_590 | ((que_pos == lit(5, width: 5)) & mrd_cnt_is_zero)) | (que_pos == lit(12, width: 5)))
    que_po_ras_l_p1 <= mux(que_channel_disabled, lit(1, width: 1), (~_que_po_ras_l_p1_591))
    _que_po_cas_l_p1_592 = ((_que_po_ras_l_p1_589 | ((que_pos == lit(8, width: 5)) & rfc_cnt_is_zero)) | (que_pos == lit(12, width: 5)))
    que_po_cas_l_p1 <= mux(que_channel_disabled, lit(1, width: 1), (~_que_po_cas_l_p1_592))
    que_po_write_en_l_p1 <= mux(que_channel_disabled, lit(1, width: 1), (~(_que_po_ras_l_p1_590 | ((que_pos == lit(5, width: 5)) & mrd_cnt_is_zero))))
    _que_po_cs_l_p1_593 = (((que_pos == lit(12, width: 5)) & que_pull_cke_low) | ((que_pos == lit(14, width: 5)) & (~que_pull_cke_low)))
    _que_po_cs_l_p1_594 = ((((que_pos == lit(12, width: 5)) | que_init_dram_done) | (que_pos == lit(2, width: 5))) | ((que_pos == lit(5, width: 5)) & mrd_cnt_is_zero))
    _que_po_cs_l_p1_595 = cat(
      (que_refresh_rank == lit(3, width: 2)), (que_refresh_rank == lit(2, width: 2)),
      (que_refresh_rank == lit(1, width: 2)), (que_refresh_rank == lit(0, width: 2))
    )
    _que_po_cs_l_p1_596 = mux(_que_po_cs_l_p1_593, lit(0, width: 4), mux(_que_po_cs_l_p1_594, (~_que_po_cs_l_p1_595), lit(0, width: 4)))
    que_po_cs_l_p1 <= mux((que_channel_disabled | ((~dram_io_cke_p1) & (~(que_pos == lit(12, width: 5))))), lit(15, width: 4), _que_po_cs_l_p1_596)
    que_pos <= mux(que_channel_disabled, other_que_pos, que_int_pos)
    que_self_ref_go_en <= (((que_pos == lit(10, width: 5)) | (que_pos == lit(14, width: 5))) | (que_pos == lit(0, width: 5)))
    _mrd_cnt_next_597 = (((que_pos == lit(16, width: 5)) | ((que_pos == lit(17, width: 5)) & mrd_cnt_is_zero)) | ((que_pos == lit(18, width: 5)) & mrd_cnt_is_zero))
    _mrd_cnt_next_598 = ((_mrd_cnt_next_597 | ((que_pos == lit(19, width: 5)) & mrd_cnt_is_zero)) | ((que_pos == lit(3, width: 5)) & mrd_cnt_is_zero))
    _mrd_cnt_next_599 = ((_mrd_cnt_next_598 | ((que_pos == lit(4, width: 5)) & mrd_cnt_is_zero)) | ((que_pos == lit(8, width: 5)) & rfc_cnt_is_zero))
    mrd_cnt_next <= mux(_mrd_cnt_next_599, mrd_reg, mux((mrd_cnt == lit(0, width: 2)), lit(0, width: 2), (mrd_cnt - lit(1, width: 2))))
    mrd_cnt_is_zero <= (mrd_cnt == lit(0, width: 2))
    _rp_cnt_next_600 = mux(que_eight_bank_mode, mux((rp_reg != lit(15, width: 4)), (rp_reg + lit(1, width: 4)).resize(4), rp_reg), rp_reg)
    rp_cnt_next <= mux((((que_pos == lit(5, width: 5)) & mrd_cnt_is_zero) | (que_pos == lit(2, width: 5))), _rp_cnt_next_600, mux((rp_cnt == lit(0, width: 4)), lit(0, width: 4), (rp_cnt - lit(1, width: 4))))
    rp_cnt_is_zero <= (rp_cnt == lit(0, width: 4))
    que_200us_wait_met_next <= case_expr(que_pos, {
      0 => que_200us_wait_met,
      1 => que_200us_wait_met,
      2 => que_200us_wait_met,
      3 => que_200us_wait_met,
      4 => que_200us_wait_met,
      5 => que_200us_wait_met,
      6 => que_200us_wait_met,
      7 => que_200us_wait_met,
      8 => que_200us_wait_met,
      9 => que_200us_wait_met,
      10 => que_200us_wait_met,
      11 => que_200us_wait_met,
      12 => que_200us_wait_met,
      13 => que_200us_wait_met,
      14 => mux((que_bank_idle_cnt == lit(28, width: 5)), lit(1, width: 1), que_200us_wait_met)
    }, default: que_200us_wait_met, width: 1)
    _que_pos_next_601 = ((que_cas_valid[0] & (b0_phy_bank_bits == que_refresh_rank)) | (que_cas_valid[1] & (b1_phy_bank_bits == que_refresh_rank)))
    _que_pos_next_602 = ((_que_pos_next_601 | (que_cas_valid[2] & (b2_phy_bank_bits == que_refresh_rank))) | (que_cas_valid[3] & (b3_phy_bank_bits == que_refresh_rank)))
    _que_pos_next_603 = ((_que_pos_next_602 | (que_cas_valid[4] & (b4_phy_bank_bits == que_refresh_rank))) | (que_cas_valid[5] & (b5_phy_bank_bits == que_refresh_rank)))
    _que_pos_next_604 = ((_que_pos_next_603 | (que_cas_valid[6] & (b6_phy_bank_bits == que_refresh_rank))) | (que_cas_valid[7] & (b7_phy_bank_bits == que_refresh_rank)))
    _que_pos_next_605 = mux((~_que_pos_next_604), mux((que_bank_idle_cnt[3..0] == dal_reg), lit(12, width: 5), que_pos), que_pos)
    _que_pos_next_606 = mux((que_hw_selfrsh & (que_refresh_rank_cnt == (que_tot_ranks - lit(1, width: 3)))), lit(14, width: 5), lit(13, width: 5))
    _que_pos_next_607 = mux(que_init_dram_done, mux(que_init, lit(1, width: 5), lit(10, width: 5)), mux(que_first_refresh, lit(7, width: 5), lit(8, width: 5)))
    _que_pos_next_608 = mux((que_refresh_rank_cnt == (que_tot_ranks - lit(1, width: 3))), _que_pos_next_607, mux(que_init_dram_done, lit(11, width: 5), lit(12, width: 5)))
    _que_pos_next_609 = mux((que_refresh_rank_cnt == (que_tot_ranks - lit(1, width: 3))), mux(que_second_precharge_all, lit(6, width: 5), lit(16, width: 5)), mux(rp_cnt_is_zero, lit(2, width: 5), que_pos))
    que_pos_next <= case_expr(que_pos, {
      0 => mux(que_hw_selfrsh, lit(14, width: 5), mux(que_init, lit(1, width: 5), que_pos)),
      1 => mux((que_cyc_cnt == que_precharge_wait), lit(2, width: 5), que_pos),
      2 => lit(21, width: 5),
      3 => mux(mrd_cnt_is_zero, lit(4, width: 5), que_pos),
      4 => mux(mrd_cnt_is_zero, lit(5, width: 5), que_pos),
      5 => mux(mrd_cnt_is_zero, lit(21, width: 5), que_pos),
      6 => mux(rp_cnt_is_zero, lit(12, width: 5), que_pos),
      7 => lit(12, width: 5),
      8 => lit(9, width: 5),
      9 => mux(que_cyc_cnt.uge(lit(200, width: 8)), lit(18, width: 5), que_pos),
      10 => mux((que_ref_go | que_hw_selfrsh), lit(11, width: 5), lit(10, width: 5)),
      11 => _que_pos_next_605,
      12 => _que_pos_next_606,
      13 => mux(rfc_cnt_is_zero, _que_pos_next_608, que_pos),
      14 => mux(((~que_hw_selfrsh) & que_200us_wait_met), lit(15, width: 5), que_pos),
      15 => mux((que_cyc_cnt == lit(200, width: 8)), lit(10, width: 5), que_pos),
      16 => mux(rp_cnt_is_zero, lit(17, width: 5), que_pos),
      17 => mux(mrd_cnt_is_zero, lit(3, width: 5), que_pos),
      18 => mux(mrd_cnt_is_zero, lit(19, width: 5), que_pos),
      19 => mux(mrd_cnt_is_zero, lit(20, width: 5), que_pos),
      20 => lit(10, width: 5),
      21 => _que_pos_next_609
    }, default: lit(10, width: 5), width: 5)
    _que_cyc_cnt_next_610 = mux(que_hw_selfrsh, (que_cyc_cnt + lit(1, width: 8)).resize(8), mux(que_init, lit(0, width: 8), (que_cyc_cnt + lit(1, width: 8)).resize(8)))
    _que_cyc_cnt_next_611 = mux((que_hw_selfrsh & (que_refresh_rank_cnt == (que_tot_ranks - lit(1, width: 3)))), lit(0, width: 8), (que_cyc_cnt + lit(1, width: 8)).resize(8))
    _que_cyc_cnt_next_612 = mux(((~que_hw_selfrsh) & que_200us_wait_met), lit(0, width: 8), (que_cyc_cnt + lit(1, width: 8)).resize(8))
    que_cyc_cnt_next <= case_expr(que_pos, {
      0 => _que_cyc_cnt_next_610,
      1 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      2 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      3 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      4 => mux(mrd_cnt_is_zero, lit(0, width: 8), (que_cyc_cnt + lit(1, width: 8)).resize(8)),
      5 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      6 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      7 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      8 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      9 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      10 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      11 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      12 => _que_cyc_cnt_next_611,
      13 => (que_cyc_cnt + lit(1, width: 8)).resize(8),
      14 => _que_cyc_cnt_next_612
    }, default: (que_cyc_cnt + lit(1, width: 8)).resize(8), width: 8)
    _que_bank_idle_cnt_next_613 = mux((que_bank_idle_cnt[3..0] == dal_reg), lit(0, width: 5), (que_bank_idle_cnt + lit(1, width: 5)).resize(5))
    _que_bank_idle_cnt_next_614 = mux((que_ref_cnt_166_200 == lit(0, width: 13)), (que_bank_idle_cnt + lit(1, width: 5)).resize(5), que_bank_idle_cnt)
    que_bank_idle_cnt_next <= case_expr(que_pos, {
      0 => que_bank_idle_cnt,
      1 => que_bank_idle_cnt,
      2 => que_bank_idle_cnt,
      3 => que_bank_idle_cnt,
      4 => que_bank_idle_cnt,
      5 => que_bank_idle_cnt,
      6 => que_bank_idle_cnt,
      7 => que_bank_idle_cnt,
      8 => que_bank_idle_cnt,
      9 => que_bank_idle_cnt,
      10 => lit(0, width: 5),
      11 => mux((~_que_pos_next_604), _que_bank_idle_cnt_next_613, que_bank_idle_cnt),
      12 => que_bank_idle_cnt,
      13 => que_bank_idle_cnt,
      14 => _que_bank_idle_cnt_next_614
    }, default: que_bank_idle_cnt, width: 5)
    que_pull_cke_low <= case_expr(que_pos, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(0, width: 1),
      6 => lit(0, width: 1),
      7 => lit(0, width: 1),
      8 => lit(0, width: 1),
      9 => lit(0, width: 1),
      10 => lit(0, width: 1),
      11 => lit(0, width: 1),
      12 => (que_hw_selfrsh & (que_refresh_rank_cnt == (que_tot_ranks - lit(1, width: 3)))),
      13 => lit(0, width: 1),
      14 => (~((~que_hw_selfrsh) & que_200us_wait_met))
    }, default: lit(0, width: 1), width: 1)
    _que_refresh_rank_in_615 = mux((que_hw_selfrsh & (que_refresh_rank_cnt == (que_tot_ranks - lit(1, width: 3)))), lit(0, width: 2), que_refresh_rank)
    _que_refresh_rank_in_616 = mux(chip_config_reg_0_0, cat(lit(0, width: 1), (que_refresh_rank[0] + lit(1, width: 1)).resize(1)), que_refresh_rank)
    _que_refresh_rank_in_617 = mux(que_rank1_present, (que_refresh_rank + lit(2, width: 2)).resize(2), _que_refresh_rank_in_616)
    _que_refresh_rank_in_618 = mux((chip_config_reg_0_0 & que_rank1_present), (que_refresh_rank + lit(1, width: 2)).resize(2), _que_refresh_rank_in_617)
    _que_refresh_rank_in_619 = mux((que_refresh_rank_cnt == (que_tot_ranks - lit(1, width: 3))), lit(0, width: 2), _que_refresh_rank_in_618)
    que_refresh_rank_in <= case_expr(que_pos, {
      0 => que_refresh_rank,
      1 => lit(0, width: 2),
      2 => que_refresh_rank,
      3 => que_refresh_rank,
      4 => lit(0, width: 2),
      5 => que_refresh_rank,
      6 => mux(rp_cnt_is_zero, lit(0, width: 2), que_refresh_rank),
      7 => lit(0, width: 2),
      8 => que_refresh_rank,
      9 => lit(0, width: 2),
      10 => que_refresh_rank,
      11 => que_refresh_rank,
      12 => _que_refresh_rank_in_615,
      13 => mux(rfc_cnt_is_zero, _que_refresh_rank_in_619, que_refresh_rank),
      14 => que_refresh_rank,
      15 => que_refresh_rank,
      16 => que_refresh_rank,
      17 => que_refresh_rank,
      18 => que_refresh_rank,
      19 => que_refresh_rank,
      20 => que_refresh_rank,
      21 => mux(rp_cnt_is_zero, _que_refresh_rank_in_618, que_refresh_rank)
    }, default: que_refresh_rank, width: 2)
    _que_refresh_rank_cnt_in_620 = mux((que_hw_selfrsh & (que_refresh_rank_cnt == (que_tot_ranks - lit(1, width: 3)))), lit(0, width: 3), que_refresh_rank_cnt)
    _que_refresh_rank_cnt_in_621 = mux((que_refresh_rank_cnt == (que_tot_ranks - lit(1, width: 3))), lit(0, width: 3), (que_refresh_rank_cnt + lit(1, width: 3)).resize(3))
    que_refresh_rank_cnt_in <= case_expr(que_pos, {
      0 => que_refresh_rank_cnt,
      1 => lit(0, width: 3),
      2 => que_refresh_rank_cnt,
      3 => que_refresh_rank_cnt,
      4 => lit(0, width: 3),
      5 => que_refresh_rank_cnt,
      6 => mux(rp_cnt_is_zero, lit(0, width: 3), que_refresh_rank_cnt),
      7 => lit(0, width: 3),
      8 => que_refresh_rank_cnt,
      9 => lit(0, width: 3),
      10 => que_refresh_rank_cnt,
      11 => que_refresh_rank_cnt,
      12 => _que_refresh_rank_cnt_in_620,
      13 => mux(rfc_cnt_is_zero, _que_refresh_rank_cnt_in_621, que_refresh_rank_cnt),
      14 => que_refresh_rank_cnt,
      15 => que_refresh_rank_cnt,
      16 => que_refresh_rank_cnt,
      17 => que_refresh_rank_cnt,
      18 => que_refresh_rank_cnt,
      19 => que_refresh_rank_cnt,
      20 => que_refresh_rank_cnt,
      21 => mux(rp_cnt_is_zero, (que_refresh_rank_cnt + lit(1, width: 3)).resize(3), que_refresh_rank_cnt)
    }, default: que_refresh_rank_cnt, width: 3)
    que_first_refresh_in <= case_expr(que_pos, {
      0 => que_first_refresh,
      1 => que_first_refresh,
      2 => que_first_refresh,
      3 => que_first_refresh,
      4 => que_first_refresh,
      5 => que_first_refresh,
      6 => mux(rp_cnt_is_zero, lit(1, width: 1), que_first_refresh),
      7 => lit(0, width: 1)
    }, default: que_first_refresh, width: 1)
    que_second_precharge_all_in <= case_expr(que_pos, {
      0 => que_second_precharge_all,
      1 => lit(0, width: 1),
      2 => que_second_precharge_all,
      3 => que_second_precharge_all,
      4 => que_second_precharge_all,
      5 => mux(mrd_cnt_is_zero, lit(1, width: 1), que_second_precharge_all),
      6 => lit(0, width: 1)
    }, default: que_second_precharge_all, width: 1)
    _que_mux_special_data_in_622 = (((que_pos == lit(10, width: 5)) | (que_pos == lit(11, width: 5))) | (que_pos == lit(13, width: 5)))
    que_mux_special_data_in <= (~_que_mux_special_data_in_622)
    sch_mode_reg_en <= (que_ucb_wr_req_vld & (que_ucb_addr == lit(16, width: 32)))
    _mode_reg_in_623 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(16, width: 32))), cat(que_ucb_data[2..0], cat(mode_reg_3_3, mode_reg_2_2, mode_reg_1_1, mode_reg_0_0)), mode_reg)
    mode_reg_in <= mux((~rst_l), mode_reg, _mode_reg_in_623)
    _ext_mode_reg1_in_624 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x118, width: 32))), que_ucb_data[14..0], ext_mode_reg1)
    ext_mode_reg1_in <= mux((~rst_l), ext_mode_reg1, _ext_mode_reg1_in_624)
    _ext_mode_reg2_in_625 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x110, width: 32))), que_ucb_data[14..0], ext_mode_reg2)
    ext_mode_reg2_in <= mux((~rst_l), ext_mode_reg2, _ext_mode_reg2_in_625)
    _ext_mode_reg3_in_626 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x120, width: 32))), que_ucb_data[14..0], ext_mode_reg3)
    ext_mode_reg3_in <= mux((~rst_l), ext_mode_reg3, _ext_mode_reg3_in_626)
    que_stacked_dimm_en <= (que_ucb_wr_req_vld & (que_ucb_addr == lit(0x108, width: 32)))
    _que_dimms_present_in_627 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x218, width: 32))), que_ucb_data[3..0], que_dimms_present)
    que_dimms_present_in <= mux((~rst_l), que_dimms_present, _que_dimms_present_in_627)
    que_init_en <= ((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x1a0, width: 32))) | ((que_pos == lit(9, width: 5)) & que_init))
    que_init_in <= (que_ucb_data[0] & (~(que_init & (que_pos == lit(9, width: 5)))))
    _que_data_del_cnt_in_628 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x1b0, width: 32))), que_ucb_data[2..0], que_data_del_cnt)
    que_data_del_cnt_in <= mux((~rst_l), que_data_del_cnt, _que_data_del_cnt_in_628)
    que_tot_data_del_cnt <= (cat(lit(0, width: 1), que_data_del_cnt) + cat(lit(0, width: 1), cat(mode_reg_6_6, mode_reg_5_5, mode_reg_4_4))).resize(4)
    _que_hw_clk_inv_in_629 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x1b8, width: 32))), que_ucb_data[0], dram_io_pad_clk_inv)
    que_hw_clk_inv_in <= mux((~rst_l), dram_io_pad_clk_inv, _que_hw_clk_inv_in_629)
    _que_ptr_clk_inv_in_630 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x1c0, width: 32))), que_ucb_data[4..0], dram_io_ptr_clk_inv)
    que_ptr_clk_inv_in <= mux((~rst_l), dram_io_ptr_clk_inv, _que_ptr_clk_inv_in_630)
    que_rank1_present_en <= ((ff_dimms_present_r_q[0] & ff_dimms_present_r_q[1]) | (que_ucb_wr_req_vld & (que_ucb_addr == lit(0x130, width: 32))))
    _que_rank1_present_in_631 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x130, width: 32))), que_ucb_data[0], mux((ff_dimms_present_r_q[0] & ff_dimms_present_r_q[1]), lit(1, width: 1), que_rank1_present))
    que_rank1_present_in <= mux((~rst_l), que_rank1_present, _que_rank1_present_in_631)
    que_tot_ranks_en <= (que_rank1_present_en | que_stacked_dimm_en)
    _que_tot_ranks_in_632 = mux((que_rank1_present_in & chip_config_reg_in_0_0), lit(4, width: 3), mux((que_rank1_present_in | chip_config_reg_in_0_0), lit(2, width: 3), lit(1, width: 3)))
    que_tot_ranks_in <= mux((~rst_l), que_tot_ranks, mux(que_tot_ranks_en, _que_tot_ranks_in_632, que_tot_ranks))
    _que_channel_dis_in_633 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x138, width: 32))), que_ucb_data[0], que_channel_disabled)
    que_channel_dis_in <= mux((~rst_l), que_channel_disabled, _que_channel_dis_in_633)
    _que_addr_bank_low_sel_in_634 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x140, width: 32))), que_ucb_data[0], que_addr_bank_low_sel)
    que_addr_bank_low_sel_in <= mux((~rst_l), que_addr_bank_low_sel, _que_addr_bank_low_sel_in_634)
    _que_eight_bank_mode_in_635 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x128, width: 32))), que_ucb_data[0], que_eight_bank_mode)
    que_eight_bank_mode_in <= mux((~rst_l), que_eight_bank_mode, _que_eight_bank_mode_in_635)
    _que_fail_over_mode_in_636 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x220, width: 32))), que_ucb_data[0], dram_fail_over_mode)
    que_fail_over_mode_in <= mux((~rst_l), dram_fail_over_mode, _que_fail_over_mode_in_636)
    _que_clk_enable_in_637 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x1a0, width: 32))), que_ucb_data[2], dram_io_clk_enable)
    que_clk_enable_in <= mux(((que_pos == lit(14, width: 5)) & que_hw_selfrsh), lit(1, width: 1), _que_clk_enable_in_637)
    _que_cke_in_638 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x1a0, width: 32))), que_ucb_data[1], que_cke_reg)
    que_cke_in <= mux(((que_pos == lit(14, width: 5)) & (~que_hw_selfrsh)), lit(1, width: 1), _que_cke_in_638)
    _que_fail_over_mask_in_639 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x228, width: 32))), que_ucb_data[34..0], dram_fail_over_mask)
    que_fail_over_mask_in <= mux((~rst_l), dram_fail_over_mask, _que_fail_over_mask_in_639)
    rrd_reg_in <= mux((~rst_l), rrd_reg, mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(128, width: 32))), que_ucb_data[3..0], rrd_reg))
    rcd_reg_in <= mux((~rst_l), rcd_reg, mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(144, width: 32))), que_ucb_data[3..0], rcd_reg))
    iwtr_reg_in <= mux((~rst_l), iwtr_reg, mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(224, width: 32))), que_ucb_data[1..0], iwtr_reg))
    _wtr_reg_in_640 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(152, width: 32))), que_ucb_data[3..0], wtr_dly_reg)
    wtr_reg_in <= mux((~rst_l), wtr_dly_reg, _wtr_reg_in_640)
    _wtr_reg_641 = ((wtr_dly_reg + cat(lit(0, width: 1), cat(mode_reg_6_6, mode_reg_5_5, mode_reg_4_4))).resize(4) + lit(1, width: 4)).resize(4)
    wtr_reg <= (_wtr_reg_641 + cat(lit(0, width: 2), iwtr_reg)).resize(4)
    _rtw_reg_in_642 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(160, width: 32))), que_ucb_data[3..0], rtw_dly_reg)
    rtw_reg_in <= mux((~rst_l), rtw_dly_reg, _rtw_reg_in_642)
    rtw_reg <= ((rtw_dly_reg + cat(lit(0, width: 1), cat(mode_reg_6_6, mode_reg_5_5, mode_reg_4_4))).resize(4) + lit(2, width: 4)).resize(4)
    dal_reg_in <= (((lit(2, width: 4) + rp_reg).resize(4) + wr_reg).resize(4) + (cat(lit(0, width: 1), cat(mode_reg_6_6, mode_reg_5_5, mode_reg_4_4)) - lit(1, width: 4))).resize(4)
    ral_reg_in <= (cat(lit(0, width: 1), rtp_reg) + rp_reg).resize(4)
    sch_rtp_reg_en <= (que_ucb_wr_req_vld & (que_ucb_addr == lit(168, width: 32)))
    _rtp_reg_in_643 = ((que_ucb_wr_req_vld & (que_ucb_addr == lit(168, width: 32))) & (que_ucb_data[2..0] > lit(2, width: 3)))
    _rtp_reg_in_644 = mux(_rtp_reg_in_643, que_ucb_data[2..0], mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(168, width: 32))), lit(2, width: 3), rtp_reg))
    rtp_reg_in <= mux((~rst_l), rtp_reg, _rtp_reg_in_644)
    sch_ras_reg_en <= (que_ucb_wr_req_vld & (que_ucb_addr == lit(176, width: 32)))
    ras_reg_in <= mux((~rst_l), ras_reg, mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(176, width: 32))), que_ucb_data[3..0], ras_reg))
    sch_rp_reg_en <= (que_ucb_wr_req_vld & (que_ucb_addr == lit(184, width: 32)))
    rp_reg_in <= mux((~rst_l), rp_reg, mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(184, width: 32))), que_ucb_data[3..0], rp_reg))
    _rc_reg_in_645 = mux(sch_ras_reg_en, (cat(lit(0, width: 1), rp_reg) + cat(lit(0, width: 1), ras_reg_in)).resize(5), rc_reg)
    _rc_reg_in_646 = mux(sch_rp_reg_en, (cat(lit(0, width: 1), ras_reg) + cat(lit(0, width: 1), rp_reg_in)).resize(5), _rc_reg_in_645)
    _rc_reg_in_647 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(136, width: 32))), que_ucb_data[4..0], _rc_reg_in_646)
    rc_reg_in <= mux((~rst_l), rc_reg, _rc_reg_in_647)
    sch_wr_reg_en <= (que_ucb_wr_req_vld & (que_ucb_addr == lit(192, width: 32)))
    wr_reg_in <= mux((~rst_l), wr_reg, mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(192, width: 32))), que_ucb_data[3..0], wr_reg))
    rfc_reg_in <= mux((~rst_l), rfc_reg, mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(200, width: 32))), que_ucb_data[6..0], rfc_reg))
    mrd_reg_in <= mux((~rst_l), mrd_reg, mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(208, width: 32))), que_ucb_data[1..0], mrd_reg))
    _que_precharge_wait_in_648 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(232, width: 32))), que_ucb_data[7..0], que_precharge_wait)
    que_precharge_wait_in <= mux((~rst_l), que_precharge_wait, _que_precharge_wait_in_648)
    err_inj_reg_en <= ((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x290, width: 32))) | (sshot_err_reg & que_err_injected))
    err_inj_reg_in <= mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x290, width: 32))), que_ucb_data[31], lit(0, width: 1))
    sshot_err_reg_en <= ((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x290, width: 32))) | que_err_injected)
    sshot_err_reg_in <= mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x290, width: 32))), que_ucb_data[30], lit(0, width: 1))
    err_mask_reg_en <= (que_ucb_wr_req_vld & (que_ucb_addr == lit(0x290, width: 32)))
    err_mask_reg_in <= que_ucb_data[15..0]
    que_first_wr_cmd_in <= (((que_mux_write_en & que_cas_picked) & err_inj_reg) & (~que_first_wr_cmd))
    que_first_wr_cmd_en <= (que_mux_write_en & que_cas_picked)
    que_err_injected <= (que_first_wr_cmd & que_wr_entry_free_p1[3])
    _que_ref_cnt_in_649 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(32, width: 32))), que_ucb_data[12..0], que_ref_cnt)
    que_ref_cnt_in <= mux((~rst_l), que_ref_cnt, _que_ref_cnt_in_649)
    que_refresh_req_picked <= (que_pos == lit(12, width: 5))
    _que_ref_cnt_166_200_in_650 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(56, width: 32))), que_ucb_data[12..0], (que_ref_cnt_166_200 + lit(1, width: 13)).resize(13))
    _que_ref_cnt_166_200_in_651 = mux((que_ref_go | (que_ucb_wr_req_vld & (que_ucb_addr == lit(32, width: 32)))), lit(0, width: 13), _que_ref_cnt_166_200_in_650)
    que_ref_cnt_166_200_in <= mux((~rst_l), que_ref_cnt_166_200, _que_ref_cnt_166_200_in_651)
    que_ref_go <= (que_ref_cnt_166_200 == que_ref_cnt)
    _que_data_scrub_en_in_652 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(64, width: 32))), que_ucb_data[0], que_data_scrub_enabled)
    que_data_scrub_en_in <= mux((~rst_l), que_data_scrub_enabled, _que_data_scrub_en_in_652)
    que_scrb_cnt_in <= (que_scrb_cnt + lit(1, width: 12)).resize(12)
    que_scrb_cnt_reset <= ((rst_l & (~(que_scrb_picked & que_scrb_read_valid))) & que_init_dram_done)
    que_scrb_time <= ((que_scrb_cnt.uge(ff_freq_scrb_q) & que_data_scrub_enabled) & (~que_hw_selfrsh))
    que_scrb_read_en <= (que_scrb_time & (~(que_scrb_write_valid | que_prev_scrb_wr_pending)))
    que_scrb_write_en <= (que_scrb_read_valid & que_scrb_picked)
    que_scrb_write_reset <= (rst_l & (~(que_scrb_write_valid & que_scrb_picked)))
    que_prev_scrb_wr_pending_in <= (que_scrb_write_valid & que_scrb_picked)
    que_prev_scrb_wr_pending_en <= ((que_scrb_write_valid & que_scrb_picked) | que_scrb_write_req)
    que_scrb_addr_reset_l <= ((~que_split_scrb_addr[32]) & que_arb_reset_l)
    _que_scrb_rank_addr_in_653 = ((que_scrb_stack_addr & (que_scrb_ras_addr == lit(0x7fff, width: 15))) & (que_scrb_cas_addr == lit(0x1ff, width: 9)))
    _que_scrb_rank_addr_in_654 = (((_que_scrb_rank_addr_in_653 & (que_scrb_bank == lit(7, width: 3))) & que_scrb_picked) & que_scrb_write_valid)
    que_scrb_rank_addr_in <= mux(_que_scrb_rank_addr_in_654, (~que_scrb_rank_addr), que_scrb_rank_addr)
    _que_scrb_stack_addr_in_655 = (((que_scrb_ras_addr == lit(0x7fff, width: 15)) & (que_scrb_cas_addr == lit(0x1ff, width: 9))) & (que_scrb_bank == lit(7, width: 3)))
    que_scrb_stack_addr_in <= mux(((_que_scrb_stack_addr_in_655 & que_scrb_picked) & que_scrb_write_valid), (~que_scrb_stack_addr), que_scrb_stack_addr)
    _que_scrb_ras_addr_in_656 = (((que_scrb_cas_addr == lit(0x1ff, width: 9)) & (que_scrb_bank == lit(7, width: 3))) & que_scrb_picked)
    que_scrb_ras_addr_in <= mux((_que_scrb_ras_addr_in_656 & que_scrb_write_valid), (que_scrb_ras_addr + lit(1, width: 15)).resize(15), que_scrb_ras_addr)
    que_scrb_cas_addr_in <= mux((((que_scrb_bank == lit(7, width: 3)) & que_scrb_picked) & que_scrb_write_valid), (que_scrb_cas_addr + lit(1, width: 9)).resize(9), que_scrb_cas_addr)
    que_scrb_bank_in <= mux((que_scrb_write_valid & que_scrb_picked), (que_scrb_bank + lit(1, width: 3)).resize(3), que_scrb_bank)
    dram_local_pt_opened_bank <= reduce_or(que_ras_picked_io_d1)
    que_max_banks_open_valid <= (que_ucb_wr_req_vld & (que_ucb_addr == lit(40, width: 32)))
    que_max_time_valid <= (que_ucb_wr_req_vld & (que_ucb_addr == lit(72, width: 32)))
    que_max_banks_open <= que_ucb_data[16..0]
    que_wr_mode_reg_done_in <= ((que_pos[4] | (que_pos[3] & (que_pos[2] | que_pos[1]))) | que_wr_mode_reg_done)
    que_init_dram_done_in <= ((que_pos_next == lit(10, width: 5)) | (que_init_dram_done & (~(que_pos == lit(1, width: 5)))))
    que_init_status_reg_in <= (((que_pos != lit(10, width: 5)) & (que_pos_next == lit(10, width: 5))) | que_init_status_reg)
    _que_read_ucb_info_657 = cat(
      lit(1, width: 2), lit(0, width: 60),
      cat(chip_config_reg_4_4, ff_cas_addr_bits_r_q, chip_config_reg_2_1)
    )
    _que_read_ucb_info_658 = cat(
      lit(1, width: 2), que_err_sts_reg[22], que_err_sts_reg[21], que_err_sts_reg[20],
      que_err_sts_reg[19], que_err_sts_reg[18], que_err_sts_reg[17], que_err_sts_reg[16],
      lit(0, width: 41), que_err_sts_reg[15..0]
    )
    _que_read_ucb_info_659 = cat(
      lit(1, width: 2), lit(0, width: 32),
      cat(err_inj_reg, sshot_err_reg, lit(0, width: 14), err_mask_reg)
    )
    _que_read_ucb_info_660 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x408, width: 32))), cat(lit(1, width: 2), que_perf_cnt0_reg, que_perf_cnt1_reg), mux(que_ucb_rd_req_vld, lit(0x20000000000000000, width: 66), lit(0, width: 66)))
    _que_read_ucb_info_661 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x400, width: 32))), cat(lit(1, width: 2), lit(0, width: 56), que_perf_cntl_reg), _que_read_ucb_info_660)
    _que_read_ucb_info_662 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x2a0, width: 32))), cat(lit(1, width: 2), lit(0, width: 28), que_err_loc), _que_read_ucb_info_661)
    _que_read_ucb_info_663 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x298, width: 32))), cat(lit(1, width: 2), lit(0, width: 46), que_err_cnt), _que_read_ucb_info_662)
    _que_read_ucb_info_664 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x290, width: 32))), _que_read_ucb_info_659, _que_read_ucb_info_663)
    _que_read_ucb_info_665 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x288, width: 32))), cat(lit(1, width: 2), lit(0, width: 24), que_err_addr_reg, lit(0, width: 4)), _que_read_ucb_info_664)
    _que_read_ucb_info_666 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x280, width: 32))), _que_read_ucb_info_658, _que_read_ucb_info_665)
    _que_read_ucb_info_667 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x230, width: 32))), cat(lit(1, width: 2), lit(0, width: 56), que_margin_reg, que_dbg_trig_en, lit(0, width: 2)), _que_read_ucb_info_666)
    _que_read_ucb_info_668 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x228, width: 32))), cat(lit(1, width: 2), lit(0, width: 29), dram_fail_over_mask), _que_read_ucb_info_667)
    _que_read_ucb_info_669 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x220, width: 32))), cat(lit(1, width: 2), lit(0, width: 63), dram_fail_over_mode), _que_read_ucb_info_668)
    _que_read_ucb_info_670 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x218, width: 32))), cat(lit(1, width: 2), lit(0, width: 60), que_dimms_present), _que_read_ucb_info_669)
    _que_read_ucb_info_671 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x210, width: 32))), cat(lit(1, width: 2), lit(0, width: 63), que_init_status_reg), _que_read_ucb_info_670)
    _que_read_ucb_info_672 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x208, width: 32))), cat(lit(1, width: 2), lit(0, width: 63), que_wr_mode_reg_done), _que_read_ucb_info_671)
    _que_read_ucb_info_673 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x1c0, width: 32))), cat(lit(1, width: 2), lit(0, width: 59), dram_io_ptr_clk_inv), _que_read_ucb_info_672)
    _que_read_ucb_info_674 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x1b8, width: 32))), cat(lit(1, width: 2), lit(0, width: 63), dram_io_pad_clk_inv), _que_read_ucb_info_673)
    _que_read_ucb_info_675 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x1b0, width: 32))), cat(lit(1, width: 2), lit(0, width: 61), que_data_del_cnt), _que_read_ucb_info_674)
    _que_read_ucb_info_676 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x1a0, width: 32))), cat(lit(1, width: 2), lit(0, width: 61), dram_io_clk_enable, que_cke_reg, que_init), _que_read_ucb_info_675)
    _que_read_ucb_info_677 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x140, width: 32))), cat(lit(1, width: 2), lit(0, width: 63), que_addr_bank_low_sel), _que_read_ucb_info_676)
    _que_read_ucb_info_678 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x138, width: 32))), cat(lit(1, width: 2), lit(0, width: 63), que_channel_disabled), _que_read_ucb_info_677)
    _que_read_ucb_info_679 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x130, width: 32))), cat(lit(1, width: 2), lit(0, width: 63), que_rank1_present), _que_read_ucb_info_678)
    _que_read_ucb_info_680 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x128, width: 32))), cat(lit(1, width: 2), lit(0, width: 63), que_eight_bank_mode), _que_read_ucb_info_679)
    _que_read_ucb_info_681 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x120, width: 32))), cat(lit(1, width: 2), lit(0, width: 49), ext_mode_reg3), _que_read_ucb_info_680)
    _que_read_ucb_info_682 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x118, width: 32))), cat(lit(1, width: 2), lit(0, width: 49), ext_mode_reg1), _que_read_ucb_info_681)
    _que_read_ucb_info_683 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x110, width: 32))), cat(lit(1, width: 2), lit(0, width: 49), ext_mode_reg2), _que_read_ucb_info_682)
    _que_read_ucb_info_684 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0x108, width: 32))), cat(lit(1, width: 2), lit(0, width: 63), chip_config_reg_0_0), _que_read_ucb_info_683)
    _que_read_ucb_info_685 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(232, width: 32))), cat(lit(1, width: 2), lit(0, width: 56), que_precharge_wait), _que_read_ucb_info_684)
    _que_read_ucb_info_686 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(224, width: 32))), cat(lit(1, width: 2), lit(0, width: 62), iwtr_reg), _que_read_ucb_info_685)
    _que_read_ucb_info_687 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(208, width: 32))), cat(lit(1, width: 2), lit(0, width: 62), mrd_reg), _que_read_ucb_info_686)
    _que_read_ucb_info_688 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(200, width: 32))), cat(lit(1, width: 2), lit(0, width: 57), rfc_reg), _que_read_ucb_info_687)
    _que_read_ucb_info_689 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(192, width: 32))), cat(lit(1, width: 2), lit(0, width: 60), wr_reg), _que_read_ucb_info_688)
    _que_read_ucb_info_690 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(184, width: 32))), cat(lit(1, width: 2), lit(0, width: 60), rp_reg), _que_read_ucb_info_689)
    _que_read_ucb_info_691 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(176, width: 32))), cat(lit(1, width: 2), lit(0, width: 60), ras_reg), _que_read_ucb_info_690)
    _que_read_ucb_info_692 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(168, width: 32))), cat(lit(1, width: 2), lit(0, width: 61), rtp_reg), _que_read_ucb_info_691)
    _que_read_ucb_info_693 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(160, width: 32))), cat(lit(1, width: 2), lit(0, width: 60), rtw_dly_reg), _que_read_ucb_info_692)
    _que_read_ucb_info_694 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(152, width: 32))), cat(lit(1, width: 2), lit(0, width: 60), wtr_dly_reg), _que_read_ucb_info_693)
    _que_read_ucb_info_695 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(144, width: 32))), cat(lit(1, width: 2), lit(0, width: 60), rcd_reg), _que_read_ucb_info_694)
    _que_read_ucb_info_696 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(136, width: 32))), cat(lit(1, width: 2), lit(0, width: 59), rc_reg), _que_read_ucb_info_695)
    _que_read_ucb_info_697 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(128, width: 32))), cat(lit(1, width: 2), lit(0, width: 60), rrd_reg), _que_read_ucb_info_696)
    _que_read_ucb_info_698 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(72, width: 32))), cat(lit(1, width: 2), lit(0, width: 48), pt_max_time), _que_read_ucb_info_697)
    _que_read_ucb_info_699 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(64, width: 32))), cat(lit(1, width: 2), lit(0, width: 63), que_data_scrub_enabled), _que_read_ucb_info_698)
    _que_read_ucb_info_700 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(56, width: 32))), cat(lit(1, width: 2), lit(0, width: 51), que_ref_cnt_166_200), _que_read_ucb_info_699)
    _que_read_ucb_info_701 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(40, width: 32))), cat(lit(1, width: 2), lit(0, width: 47), pt_max_banks_open), _que_read_ucb_info_700)
    _que_read_ucb_info_702 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(32, width: 32))), cat(lit(1, width: 2), lit(0, width: 51), que_ref_cnt), _que_read_ucb_info_701)
    _que_read_ucb_info_703 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(24, width: 32))), cat(lit(1, width: 2), lit(0, width: 52), ff_freq_scrb_q), _que_read_ucb_info_702)
    _que_read_ucb_info_704 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(16, width: 32))), cat(lit(1, width: 2), lit(0, width: 61), cat(mode_reg_6_6, mode_reg_5_5, mode_reg_4_4)), _que_read_ucb_info_703)
    _que_read_ucb_info_705 = mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(8, width: 32))), cat(lit(1, width: 2), lit(0, width: 60), ff_ras_addr_bits_q), _que_read_ucb_info_704)
    que_read_ucb_info <= mux((que_ucb_rd_req_vld & (que_ucb_addr == lit(0, width: 32))), _que_read_ucb_info_657, _que_read_ucb_info_705)
    que_nack_vld_in <= que_read_ucb_info[65]
    que_ack_vld_in <= que_read_ucb_info[64]
    que_read_ucb_data <= que_read_ucb_info[63..0]
    que_b0_data_rtn_cnt_next <= mux((que_b0_start_counting | reduce_or(que_b0_data_rtn_cnt)), mux(que_b0_data_val, lit(0, width: 4), (que_b0_data_rtn_cnt + lit(1, width: 4)).resize(4)), que_b0_data_rtn_cnt)
    que_b0_start_counting_next <= (que_cas_picked_d1[0] & (~que_mux_write_en_d1))
    que_b0_data_val <= ((que_tot_data_del_cnt - lit(1, width: 4)) == que_b0_data_rtn_cnt)
    que_b1_data_rtn_cnt_next <= mux((que_b1_start_counting | reduce_or(que_b1_data_rtn_cnt)), mux(que_b1_data_val, lit(0, width: 4), (que_b1_data_rtn_cnt + lit(1, width: 4)).resize(4)), que_b1_data_rtn_cnt)
    que_b1_start_counting_next <= (que_cas_picked_d1[1] & (~que_mux_write_en_d1))
    que_b1_data_val <= ((que_tot_data_del_cnt - lit(1, width: 4)) == que_b1_data_rtn_cnt)
    que_b2_data_rtn_cnt_next <= mux((que_b2_start_counting | reduce_or(que_b2_data_rtn_cnt)), mux(que_b2_data_val, lit(0, width: 4), (que_b2_data_rtn_cnt + lit(1, width: 4)).resize(4)), que_b2_data_rtn_cnt)
    que_b2_start_counting_next <= (que_cas_picked_d1[2] & (~que_mux_write_en_d1))
    que_b2_data_val <= ((que_tot_data_del_cnt - lit(1, width: 4)) == que_b2_data_rtn_cnt)
    que_b3_data_rtn_cnt_next <= mux((que_b3_start_counting | reduce_or(que_b3_data_rtn_cnt)), mux(que_b3_data_val, lit(0, width: 4), (que_b3_data_rtn_cnt + lit(1, width: 4)).resize(4)), que_b3_data_rtn_cnt)
    que_b3_start_counting_next <= (que_cas_picked_d1[3] & (~que_mux_write_en_d1))
    que_b3_data_val <= ((que_tot_data_del_cnt - lit(1, width: 4)) == que_b3_data_rtn_cnt)
    que_b4_data_rtn_cnt_next <= mux((que_b4_start_counting | reduce_or(que_b4_data_rtn_cnt)), mux(que_b4_data_val, lit(0, width: 4), (que_b4_data_rtn_cnt + lit(1, width: 4)).resize(4)), que_b4_data_rtn_cnt)
    que_b4_start_counting_next <= (que_cas_picked_d1[4] & (~que_mux_write_en_d1))
    que_b4_data_val <= ((que_tot_data_del_cnt - lit(1, width: 4)) == que_b4_data_rtn_cnt)
    que_b5_data_rtn_cnt_next <= mux((que_b5_start_counting | reduce_or(que_b5_data_rtn_cnt)), mux(que_b5_data_val, lit(0, width: 4), (que_b5_data_rtn_cnt + lit(1, width: 4)).resize(4)), que_b5_data_rtn_cnt)
    que_b5_start_counting_next <= (que_cas_picked_d1[5] & (~que_mux_write_en_d1))
    que_b5_data_val <= ((que_tot_data_del_cnt - lit(1, width: 4)) == que_b5_data_rtn_cnt)
    que_b6_data_rtn_cnt_next <= mux((que_b6_start_counting | reduce_or(que_b6_data_rtn_cnt)), mux(que_b6_data_val, lit(0, width: 4), (que_b6_data_rtn_cnt + lit(1, width: 4)).resize(4)), que_b6_data_rtn_cnt)
    que_b6_start_counting_next <= (que_cas_picked_d1[6] & (~que_mux_write_en_d1))
    que_b6_data_val <= ((que_tot_data_del_cnt - lit(1, width: 4)) == que_b6_data_rtn_cnt)
    que_b7_data_rtn_cnt_next <= mux((que_b7_start_counting | reduce_or(que_b7_data_rtn_cnt)), mux(que_b7_data_val, lit(0, width: 4), (que_b7_data_rtn_cnt + lit(1, width: 4)).resize(4)), que_b7_data_rtn_cnt)
    que_b7_start_counting_next <= (que_cas_picked_d1[7] & (~que_mux_write_en_d1))
    que_b7_data_val <= ((que_tot_data_del_cnt - lit(1, width: 4)) == que_b7_data_rtn_cnt)
    _que_margin_reg_in_706 = mux(((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x230, width: 32))) & (~sehold)), que_ucb_data[7..3], que_margin_reg)
    que_margin_reg_in <= mux((~rst_l), que_margin_reg, _que_margin_reg_in_706)
    que_perf_cntl_reg_en <= (que_ucb_wr_req_vld & (que_ucb_addr == lit(0x400, width: 32)))
    que_perf_cntl_reg_in <= que_ucb_data[7..0]
    que_perf_cnt0_reg_en <= ((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x408, width: 32))) | (~que_perf_cntl_reg[7]))
    _que_perf_cnt0_reg_in_707 = (que_perf_cnt0_reg[31] | ((que_perf_cnt0_reg[30..0] == lit(0x7fffffff, width: 31)) & que_rd_xaction_picked_d1))
    _que_perf_cnt0_reg_in_708 = cat(
      _que_perf_cnt0_reg_in_707,
      (que_perf_cnt0_reg[30..0] + cat(lit(0, width: 30), que_rd_xaction_picked_d1)).resize(31)
    )
    _que_perf_cnt0_reg_in_709 = (que_perf_cnt0_reg[31] | ((que_perf_cnt0_reg[30..0] == lit(0x7fffffff, width: 31)) & que_wr_xaction_picked_d1))
    _que_perf_cnt0_reg_in_710 = cat(
      _que_perf_cnt0_reg_in_709,
      (que_perf_cnt0_reg[30..0] + cat(lit(0, width: 30), que_wr_xaction_picked_d1)).resize(31)
    )
    _que_perf_cnt0_reg_in_711 = (que_perf_cnt0_reg[31] | ((que_perf_cnt0_reg[30..0] == lit(0x7fffffff, width: 31)) & que_rd_or_wr_xaction_picked_d1))
    _que_perf_cnt0_reg_in_712 = cat(
      _que_perf_cnt0_reg_in_711,
      (que_perf_cnt0_reg[30..0] + cat(lit(0, width: 30), que_rd_or_wr_xaction_picked_d1)).resize(31)
    )
    _que_perf_cnt0_reg_in_713 = (que_perf_cnt0_reg[31] | ((que_perf_cnt0_reg[30..0] == lit(0x7fffffff, width: 31)) & que_bank_busy_stall_d1))
    _que_perf_cnt0_reg_in_714 = cat(
      _que_perf_cnt0_reg_in_713,
      (que_perf_cnt0_reg[30..0] + cat(lit(0, width: 30), que_bank_busy_stall_d1)).resize(31)
    )
    _que_perf_cnt0_reg_in_715 = ((que_perf_cnt0_reg + cat(lit(0, width: 28), que_rd_que_latency_d1)).resize(32) > lit(0x7fffffff, width: 32))
    _que_perf_cnt0_reg_in_716 = cat(
      (que_perf_cnt0_reg[31] | _que_perf_cnt0_reg_in_715),
      (que_perf_cnt0_reg[30..0] + cat(lit(0, width: 27), que_rd_que_latency_d1)).resize(31)
    )
    _que_perf_cnt0_reg_in_717 = ((que_perf_cnt0_reg + cat(lit(0, width: 28), que_wr_que_latency_d1)).resize(32) > lit(0x7fffffff, width: 32))
    _que_perf_cnt0_reg_in_718 = cat(
      (que_perf_cnt0_reg[31] | _que_perf_cnt0_reg_in_717),
      (que_perf_cnt0_reg[30..0] + cat(lit(0, width: 27), que_wr_que_latency_d1)).resize(31)
    )
    _que_perf_cnt0_reg_in_719 = ((que_perf_cnt0_reg + cat(lit(0, width: 27), que_rd_or_wr_que_latency_d1)).resize(32) > lit(0x7fffffff, width: 32))
    _que_perf_cnt0_reg_in_720 = cat(
      (que_perf_cnt0_reg[31] | _que_perf_cnt0_reg_in_719),
      (que_perf_cnt0_reg[30..0] + cat(lit(0, width: 26), que_rd_or_wr_que_latency_d1)).resize(31)
    )
    _que_perf_cnt0_reg_in_721 = (que_perf_cnt0_reg[31] | ((que_perf_cnt0_reg[30..0] == lit(0x7fffffff, width: 31)) & que_writeback_buf_hit_d1))
    _que_perf_cnt0_reg_in_722 = cat(
      _que_perf_cnt0_reg_in_721,
      (que_perf_cnt0_reg[30..0] + cat(lit(0, width: 30), que_writeback_buf_hit_d1)).resize(31)
    )
    _que_perf_cnt0_reg_in_723 = case_expr(que_perf_cntl_reg[6..4], {
      0 => _que_perf_cnt0_reg_in_708,
      1 => _que_perf_cnt0_reg_in_710,
      2 => _que_perf_cnt0_reg_in_712,
      3 => _que_perf_cnt0_reg_in_714,
      4 => _que_perf_cnt0_reg_in_716,
      5 => _que_perf_cnt0_reg_in_718,
      6 => _que_perf_cnt0_reg_in_720
    }, default: _que_perf_cnt0_reg_in_722, width: 32)
    que_perf_cnt0_reg_in <= mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x408, width: 32))), que_ucb_data[63..32], _que_perf_cnt0_reg_in_723)
    que_perf_cnt1_reg_en <= ((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x408, width: 32))) | (~que_perf_cntl_reg[3]))
    _que_perf_cnt1_reg_in_724 = (que_perf_cnt1_reg[31] | ((que_perf_cnt1_reg[30..0] == lit(0x7fffffff, width: 31)) & que_rd_xaction_picked_d1))
    _que_perf_cnt1_reg_in_725 = cat(
      _que_perf_cnt1_reg_in_724,
      (que_perf_cnt1_reg[30..0] + cat(lit(0, width: 30), que_rd_xaction_picked_d1)).resize(31)
    )
    _que_perf_cnt1_reg_in_726 = (que_perf_cnt1_reg[31] | ((que_perf_cnt1_reg[30..0] == lit(0x7fffffff, width: 31)) & que_wr_xaction_picked_d1))
    _que_perf_cnt1_reg_in_727 = cat(
      _que_perf_cnt1_reg_in_726,
      (que_perf_cnt1_reg[30..0] + cat(lit(0, width: 30), que_wr_xaction_picked_d1)).resize(31)
    )
    _que_perf_cnt1_reg_in_728 = (que_perf_cnt1_reg[31] | ((que_perf_cnt1_reg[30..0] == lit(0x7fffffff, width: 31)) & que_rd_or_wr_xaction_picked_d1))
    _que_perf_cnt1_reg_in_729 = cat(
      _que_perf_cnt1_reg_in_728,
      (que_perf_cnt1_reg[30..0] + cat(lit(0, width: 30), que_rd_or_wr_xaction_picked_d1)).resize(31)
    )
    _que_perf_cnt1_reg_in_730 = (que_perf_cnt1_reg[31] | ((que_perf_cnt1_reg[30..0] == lit(0x7fffffff, width: 31)) & que_bank_busy_stall_d1))
    _que_perf_cnt1_reg_in_731 = cat(
      _que_perf_cnt1_reg_in_730,
      (que_perf_cnt1_reg[30..0] + cat(lit(0, width: 30), que_bank_busy_stall_d1)).resize(31)
    )
    _que_perf_cnt1_reg_in_732 = ((que_perf_cnt1_reg + cat(lit(0, width: 28), que_rd_que_latency_d1)).resize(32) > lit(0x7fffffff, width: 32))
    _que_perf_cnt1_reg_in_733 = cat(
      (que_perf_cnt1_reg[31] | _que_perf_cnt1_reg_in_732),
      (que_perf_cnt1_reg[30..0] + cat(lit(0, width: 27), que_rd_que_latency_d1)).resize(31)
    )
    _que_perf_cnt1_reg_in_734 = ((que_perf_cnt1_reg + cat(lit(0, width: 28), que_wr_que_latency_d1)).resize(32) > lit(0x7fffffff, width: 32))
    _que_perf_cnt1_reg_in_735 = cat(
      (que_perf_cnt1_reg[31] | _que_perf_cnt1_reg_in_734),
      (que_perf_cnt1_reg[30..0] + cat(lit(0, width: 27), que_wr_que_latency_d1)).resize(31)
    )
    _que_perf_cnt1_reg_in_736 = ((que_perf_cnt1_reg + cat(lit(0, width: 27), que_rd_or_wr_que_latency_d1)).resize(32) > lit(0x7fffffff, width: 32))
    _que_perf_cnt1_reg_in_737 = cat(
      (que_perf_cnt1_reg[31] | _que_perf_cnt1_reg_in_736),
      (que_perf_cnt1_reg[30..0] + cat(lit(0, width: 26), que_rd_or_wr_que_latency_d1)).resize(31)
    )
    _que_perf_cnt1_reg_in_738 = (que_perf_cnt1_reg[31] | ((que_perf_cnt1_reg[30..0] == lit(0x7fffffff, width: 31)) & que_writeback_buf_hit_d1))
    _que_perf_cnt1_reg_in_739 = cat(
      _que_perf_cnt1_reg_in_738,
      (que_perf_cnt1_reg[30..0] + cat(lit(0, width: 30), que_writeback_buf_hit_d1)).resize(31)
    )
    _que_perf_cnt1_reg_in_740 = case_expr(que_perf_cntl_reg[2..0], {
      0 => _que_perf_cnt1_reg_in_725,
      1 => _que_perf_cnt1_reg_in_727,
      2 => _que_perf_cnt1_reg_in_729,
      3 => _que_perf_cnt1_reg_in_731,
      4 => _que_perf_cnt1_reg_in_733,
      5 => _que_perf_cnt1_reg_in_735,
      6 => _que_perf_cnt1_reg_in_737
    }, default: _que_perf_cnt1_reg_in_739, width: 32)
    que_perf_cnt1_reg_in <= mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x408, width: 32))), que_ucb_data[31..0], _que_perf_cnt1_reg_in_740)
    b0_cas_picked_int <= mux(que_channel_disabled, ch0_que_cas_int_picked[0], b0_cas_picked)
    b1_cas_picked_int <= mux(que_channel_disabled, ch0_que_cas_int_picked[1], b1_cas_picked)
    b2_cas_picked_int <= mux(que_channel_disabled, ch0_que_cas_int_picked[2], b2_cas_picked)
    b3_cas_picked_int <= mux(que_channel_disabled, ch0_que_cas_int_picked[3], b3_cas_picked)
    b4_cas_picked_int <= mux(que_channel_disabled, ch0_que_cas_int_picked[4], b4_cas_picked)
    b5_cas_picked_int <= mux(que_channel_disabled, ch0_que_cas_int_picked[5], b5_cas_picked)
    b6_cas_picked_int <= mux(que_channel_disabled, ch0_que_cas_int_picked[6], b6_cas_picked)
    b7_cas_picked_int <= mux(que_channel_disabled, ch0_que_cas_int_picked[7], b7_cas_picked)
    _que_cas_picked_for_perf_741 = ((((b0_cas_picked_int | b1_cas_picked_int) | b2_cas_picked_int) | b3_cas_picked_int) | b4_cas_picked_int)
    que_cas_picked_for_perf <= (((_que_cas_picked_for_perf_741 | b5_cas_picked_int) | b6_cas_picked_int) | b7_cas_picked_int)
    que_cmd_write <= mux(que_channel_disabled, ch0_que_mux_write_en, que_mux_write_en)
    que_cas_ch_picked <= mux(que_channel_disabled, ch0_que_wr_cas_ch01_picked, que_wr_cas_ch01_picked)
    que_rd_xaction_picked <= (((que_cas_picked_for_perf & (~que_cmd_write)) & _que_mux_special_data_in_622) & (que_cas_ch_picked == que_channel_disabled))
    que_wr_xaction_picked <= (((que_cas_picked_for_perf & que_cmd_write) & _que_mux_special_data_in_622) & (que_cas_ch_picked == que_channel_disabled))
    que_rd_or_wr_xaction_picked_d1 <= (que_rd_xaction_picked_d1 | que_wr_xaction_picked_d1)
    _que_bank_busy_stall_742 = (((b0_collapse_fifo_ent0_val_q | b0_collapse_fifo_ent1_val_q) | b0_collapse_fifo_ent2_val_q) | b0_collapse_fifo_ent3_val_q)
    _que_bank_busy_stall_743 = (((_que_bank_busy_stall_742 | b0_collapse_fifo_ent4_val_q) | b0_collapse_fifo_ent5_val_q) | b0_collapse_fifo_ent6_val_q)
    _que_bank_busy_stall_744 = (((_que_bank_busy_stall_743 | b0_collapse_fifo_ent7_val_q) | b0_wr_collapse_fifo_ent0_val_q) | b0_wr_collapse_fifo_ent1_val_q)
    _que_bank_busy_stall_745 = (((_que_bank_busy_stall_744 | b0_wr_collapse_fifo_ent2_val_q) | b0_wr_collapse_fifo_ent3_val_q) | b0_wr_collapse_fifo_ent4_val_q)
    _que_bank_busy_stall_746 = (((_que_bank_busy_stall_745 | b0_wr_collapse_fifo_ent5_val_q) | b0_wr_collapse_fifo_ent6_val_q) | b0_wr_collapse_fifo_ent7_val_q)
    _que_bank_busy_stall_747 = ((_que_bank_busy_stall_746 & (~(reduce_or(que_ras_picked) | que_cas_picked_for_perf))) & _que_mux_special_data_in_622)
    que_bank_busy_stall <= (_que_bank_busy_stall_747 & que_init_status_reg)
    _que_rd_que_latency_748 = (cat(lit(0, width: 3), b0_collapse_fifo_ent0_val_q) + cat(lit(0, width: 3), b0_collapse_fifo_ent1_val_q)).resize(4)
    _que_rd_que_latency_749 = ((_que_rd_que_latency_748 + cat(lit(0, width: 3), b0_collapse_fifo_ent2_val_q)).resize(4) + cat(lit(0, width: 3), b0_collapse_fifo_ent3_val_q)).resize(4)
    _que_rd_que_latency_750 = ((_que_rd_que_latency_749 + cat(lit(0, width: 3), b0_collapse_fifo_ent4_val_q)).resize(4) + cat(lit(0, width: 3), b0_collapse_fifo_ent5_val_q)).resize(4)
    _que_rd_que_latency_751 = ((_que_rd_que_latency_750 + cat(lit(0, width: 3), b0_collapse_fifo_ent6_val_q)).resize(4) + cat(lit(0, width: 3), b0_collapse_fifo_ent7_val_q)).resize(4)
    _que_rd_que_latency_752 = (((reduce_or(que_ras_picked) & (~que_cmd_picked)) & (~que_scrb_picked)) & (que_channel_picked_internal == que_channel_disabled))
    _que_rd_que_latency_753 = (((reduce_or(que_ras_picked_d1) & (~que_cmd_picked_d1)) & (~que_scrb_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    _que_rd_que_latency_754 = ((_que_rd_que_latency_751 - cat(lit(0, width: 3), _que_rd_que_latency_752)) - cat(lit(0, width: 3), _que_rd_que_latency_753))
    _que_rd_que_latency_755 = (((que_pos == lit(10, width: 5)) | (que_pos == lit(11, width: 5))) | (que_pos == lit(12, width: 5)))
    _que_rd_que_latency_756 = (_que_rd_que_latency_754 & (_que_rd_que_latency_755 | (que_pos == lit(13, width: 5))).replicate(4))
    que_rd_que_latency <= (_que_rd_que_latency_756 & que_init_status_reg.replicate(4))
    _que_wr_que_latency_757 = (cat(lit(0, width: 3), b0_wr_collapse_fifo_ent0_val_q) + cat(lit(0, width: 3), b0_wr_collapse_fifo_ent1_val_q)).resize(4)
    _que_wr_que_latency_758 = ((_que_wr_que_latency_757 + cat(lit(0, width: 3), b0_wr_collapse_fifo_ent2_val_q)).resize(4) + cat(lit(0, width: 3), b0_wr_collapse_fifo_ent3_val_q)).resize(4)
    _que_wr_que_latency_759 = ((_que_wr_que_latency_758 + cat(lit(0, width: 3), b0_wr_collapse_fifo_ent4_val_q)).resize(4) + cat(lit(0, width: 3), b0_wr_collapse_fifo_ent5_val_q)).resize(4)
    _que_wr_que_latency_760 = ((_que_wr_que_latency_759 + cat(lit(0, width: 3), b0_wr_collapse_fifo_ent6_val_q)).resize(4) + cat(lit(0, width: 3), b0_wr_collapse_fifo_ent7_val_q)).resize(4)
    _que_wr_que_latency_761 = (((reduce_or(que_ras_picked) & que_cmd_picked) & (~que_scrb_picked)) & (que_channel_picked_internal == que_channel_disabled))
    _que_wr_que_latency_762 = (((reduce_or(que_ras_picked_d1) & que_cmd_picked_d1) & (~que_scrb_picked_d1)) & (que_channel_picked_internal_d1 == que_channel_disabled))
    _que_wr_que_latency_763 = ((_que_wr_que_latency_760 - cat(lit(0, width: 3), _que_wr_que_latency_761)) - cat(lit(0, width: 3), _que_wr_que_latency_762))
    _que_wr_que_latency_764 = (_que_wr_que_latency_763 & (_que_rd_que_latency_755 | (que_pos == lit(13, width: 5))).replicate(4))
    que_wr_que_latency <= (_que_wr_que_latency_764 & que_init_status_reg.replicate(4))
    que_rd_or_wr_que_latency_d1 <= (cat(lit(0, width: 1), que_rd_que_latency_d1) + cat(lit(0, width: 1), que_wr_que_latency_d1)).resize(5)
    _que_writeback_buf_hit_765 = (((que_b0_wr_index_pend & que_b0_rd_picked) & reduce_or(que_ras_picked)) & (que_channel_picked_internal == que_channel_disabled))
    que_writeback_buf_hit <= ((_que_writeback_buf_hit_765 & _que_mux_special_data_in_622) & que_init_status_reg)
    que_data_del_cnt <= mux(fast_boot, lit(2, width: 3), normal_que_data_del_cnt)
    rtw_dly_reg <= mux(fast_boot, lit(0, width: 4), normal_rtw_dly_reg)
    que_rank1_present <= mux(fast_boot, lit(1, width: 1), normal_que_rank1_present)
    que_tot_ranks <= mux(fast_boot, lit(4, width: 3), normal_que_tot_ranks)
    dram_io_clk_enable <= mux((fast_boot & boot_clocks), lit(1, width: 1), normal_dram_io_clk_enable)
    que_cke_reg <= mux((fast_boot & boot_clocks), lit(1, width: 1), normal_que_cke_reg)
    que_init <= mux((fast_boot & boot_init), lit(1, width: 1), normal_que_init)
    que_bank_idle_cnt <= mux((fast_boot & boot_idle), lit(28, width: 5), normal_que_bank_idle_cnt)
    physical_dram_queue_empty <= (que_pos == lit(14, width: 5))
    ff_rd_wr_val_din <= cat(l2if_wr_req, l2if_rd_req)
    que_rd_req <= ff_rd_wr_val_q[0]
    que_wr_req <= ff_rd_wr_val_q[1]
    ff_rd_wr_addr_din <= cat(l2if_rd_addr, l2if_wr_addr)
    que_wr_addr0 <= ff_rd_wr_addr_q[35..0]
    que_rd_addr0 <= ff_rd_wr_addr_q[71..36]
    ff_ucb_req_din <= cat(l2if_que_rd_req_vld, l2if_que_wr_req_vld, l2if_que_addr, l2if_que_data)
    que_ucb_data <= ff_ucb_req_q[63..0]
    que_ucb_addr <= ff_ucb_req_q[95..64]
    que_ucb_wr_req_vld <= ff_ucb_req_q[96]
    que_ucb_rd_req_vld <= ff_ucb_req_q[97]
    ff_err1_regs_din <= cat(l2if_dbg_trig_en, l2if_err_addr_reg, l2if_err_sts_reg)
    que_err_sts_reg <= ff_err1_regs_q[22..0]
    que_err_addr_reg <= ff_err1_regs_q[58..23]
    que_dbg_trig_en <= ff_err1_regs_q[59]
    ff_err2_regs_din <= cat(l2if_err_loc, l2if_err_cnt)
    que_err_cnt <= ff_err2_regs_q[17..0]
    que_err_loc <= ff_err2_regs_q[53..18]
    que_cpu_wr_addr <= ff_wr_index0_q
    ff_cmd_picked_din <= cat(que_channel_picked_internal, que_b0_cmd_picked, que_b0_index_picked)
    que_b0_index_picked_d1 <= ff_cmd_picked_q[2..0]
    que_b0_cmd_picked_d1 <= ff_cmd_picked_q[3]
    que_channel_picked_internal_d1 <= ff_cmd_picked_q[4]
    ff_index_en_din <= cat(que_cmd_picked, que_scrb_picked, que_b0_wr_index_pend, que_b0_rd_picked_in)
    que_b0_rd_picked_d1 <= ff_index_en_q[0]
    que_b0_wr_index_pend_d1 <= ff_index_en_q[1]
    que_scrb_picked_d1 <= ff_index_en_q[2]
    que_cmd_picked_d1 <= ff_index_en_q[3]
    readqbank0vld0flop_din <= lit(1, width: 1)
    readqbank0vld0flop_rst_l <= (~readqbank0vld0reset)
    readqbank0vld1flop_din <= lit(1, width: 1)
    readqbank0vld1flop_rst_l <= (~readqbank0vld1reset)
    readqbank0vld2flop_din <= lit(1, width: 1)
    readqbank0vld2flop_rst_l <= (~readqbank0vld2reset)
    readqbank0vld3flop_din <= lit(1, width: 1)
    readqbank0vld3flop_rst_l <= (~readqbank0vld3reset)
    readqbank0vld4flop_din <= lit(1, width: 1)
    readqbank0vld4flop_rst_l <= (~readqbank0vld4reset)
    readqbank0vld5flop_din <= lit(1, width: 1)
    readqbank0vld5flop_rst_l <= (~readqbank0vld5reset)
    readqbank0vld6flop_din <= lit(1, width: 1)
    readqbank0vld6flop_rst_l <= (~readqbank0vld6reset)
    readqbank0vld7flop_din <= lit(1, width: 1)
    readqbank0vld7flop_rst_l <= (~readqbank0vld7reset)
    readqbank0addr0 <= readqbank0addr0flop_q
    readqbank0addr1 <= readqbank0addr1flop_q
    readqbank0addr2 <= readqbank0addr2flop_q
    readqbank0addr3 <= readqbank0addr3flop_q
    readqbank0addr4 <= readqbank0addr4flop_q
    readqbank0addr5 <= readqbank0addr5flop_q
    readqbank0addr6 <= readqbank0addr6flop_q
    readqbank0addr7 <= readqbank0addr7flop_q
    readqbank0id0 <= readqbank0id0flop_q
    readqbank0id1 <= readqbank0id1flop_q
    readqbank0id2 <= readqbank0id2flop_q
    readqbank0id3 <= readqbank0id3flop_q
    readqbank0id4 <= readqbank0id4flop_q
    readqbank0id5 <= readqbank0id5flop_q
    readqbank0id6 <= readqbank0id6flop_q
    readqbank0id7 <= readqbank0id7flop_q
    writeqbank0vld0flop_arb_din <= lit(1, width: 1)
    writeqbank0vld0flop_arb_rst_l <= (~writeqbank0vld0reset_arb)
    writeqbank0vld1flop_arb_din <= lit(1, width: 1)
    writeqbank0vld1flop_arb_rst_l <= (~writeqbank0vld1reset_arb)
    writeqbank0vld2flop_arb_din <= lit(1, width: 1)
    writeqbank0vld2flop_arb_rst_l <= (~writeqbank0vld2reset_arb)
    writeqbank0vld3flop_arb_din <= lit(1, width: 1)
    writeqbank0vld3flop_arb_rst_l <= (~writeqbank0vld3reset_arb)
    writeqbank0vld4flop_arb_din <= lit(1, width: 1)
    writeqbank0vld4flop_arb_rst_l <= (~writeqbank0vld4reset_arb)
    writeqbank0vld5flop_arb_din <= lit(1, width: 1)
    writeqbank0vld5flop_arb_rst_l <= (~writeqbank0vld5reset_arb)
    writeqbank0vld6flop_arb_din <= lit(1, width: 1)
    writeqbank0vld6flop_arb_rst_l <= (~writeqbank0vld6reset_arb)
    writeqbank0vld7flop_arb_din <= lit(1, width: 1)
    writeqbank0vld7flop_arb_rst_l <= (~writeqbank0vld7reset_arb)
    writeqbank0vld0flop_din <= lit(1, width: 1)
    writeqbank0vld0flop_rst_l <= (~writeqbank0vld0reset)
    writeqbank0vld1flop_din <= lit(1, width: 1)
    writeqbank0vld1flop_rst_l <= (~writeqbank0vld1reset)
    writeqbank0vld2flop_din <= lit(1, width: 1)
    writeqbank0vld2flop_rst_l <= (~writeqbank0vld2reset)
    writeqbank0vld3flop_din <= lit(1, width: 1)
    writeqbank0vld3flop_rst_l <= (~writeqbank0vld3reset)
    writeqbank0vld4flop_din <= lit(1, width: 1)
    writeqbank0vld4flop_rst_l <= (~writeqbank0vld4reset)
    writeqbank0vld5flop_din <= lit(1, width: 1)
    writeqbank0vld5flop_rst_l <= (~writeqbank0vld5reset)
    writeqbank0vld6flop_din <= lit(1, width: 1)
    writeqbank0vld6flop_rst_l <= (~writeqbank0vld6reset)
    writeqbank0vld7flop_din <= lit(1, width: 1)
    writeqbank0vld7flop_rst_l <= (~writeqbank0vld7reset)
    writeqbank0addr0 <= writeqbank0entry0flop_q
    writeqbank0addr1 <= writeqbank0entry1flop_q
    writeqbank0addr2 <= writeqbank0entry2flop_q
    writeqbank0addr3 <= writeqbank0entry3flop_q
    writeqbank0addr4 <= writeqbank0entry4flop_q
    writeqbank0addr5 <= writeqbank0entry5flop_q
    writeqbank0addr6 <= writeqbank0entry6flop_q
    writeqbank0addr7 <= writeqbank0entry7flop_q
    writeqaddr0 <= writeqentry0flop_q
    writeqaddr1 <= writeqentry1flop_q
    writeqaddr2 <= writeqentry2flop_q
    writeqaddr3 <= writeqentry3flop_q
    writeqaddr4 <= writeqentry4flop_q
    writeqaddr5 <= writeqentry5flop_q
    writeqaddr6 <= writeqentry6flop_q
    writeqaddr7 <= writeqentry7flop_q
    ras_picked_d2_din <= cat(que_b0_index_en, que_rd_ras_picked_d1)
    que_rd_ras_picked_d2 <= ras_picked_d2_q[0]
    que_b0_index_en_d1 <= ras_picked_d2_q[1]
    b0_collapse_fifo_ent1_din <= cat(que_b0_index_ent0_8_7, que_b0_index_ent0_5_0)
    b0_collapse_fifo_ent2_din <= cat(que_b0_index_ent1_8_7, que_b0_index_ent1_5_0)
    b0_collapse_fifo_ent3_din <= cat(que_b0_index_ent2_8_7, que_b0_index_ent2_5_0)
    b0_collapse_fifo_ent4_din <= cat(que_b0_index_ent3_8_7, que_b0_index_ent3_5_0)
    b0_collapse_fifo_ent5_din <= cat(que_b0_index_ent4_8_7, que_b0_index_ent4_5_0)
    b0_collapse_fifo_ent6_din <= cat(que_b0_index_ent5_8_7, que_b0_index_ent5_5_0)
    b0_collapse_fifo_ent7_din <= cat(que_b0_index_ent6_8_7, que_b0_index_ent6_5_0)
    ff_rd_index0_en_din <= cat(que_b0_index1_en, que_b0_index2_en)
    que_b0_index2_en_d1 <= ff_rd_index0_en_q[0]
    que_b0_index1_en_d1 <= ff_rd_index0_en_q[1]
    ff_rd_index3_en_din <= cat(que_b0_index3_en, que_b0_index4_en, que_b0_index5_en)
    que_b0_index5_en_d1 <= ff_rd_index3_en_q[0]
    que_b0_index4_en_d1 <= ff_rd_index3_en_q[1]
    que_b0_index3_en_d1 <= ff_rd_index3_en_q[2]
    ff_rd_index6_en_din <= cat(que_b0_index6_en, que_b0_index7_en)
    que_b0_index7_en_d1 <= ff_rd_index6_en_q[0]
    que_b0_index6_en_d1 <= ff_rd_index6_en_q[1]
    wr_ras_picked_d2_din <= cat(que_b0_wr_index_en, que_wr_ras_picked_d1)
    que_wr_ras_picked_d2 <= wr_ras_picked_d2_q[0]
    que_b0_wr_index_en_d1 <= wr_ras_picked_d2_q[1]
    b0_wr_collapse_fifo_ent1_din <= cat(que_b0_wr_index_ent0_8_7, que_b0_wr_index_ent0_5_0)
    b0_wr_collapse_fifo_ent2_din <= cat(que_b0_wr_index_ent1_8_7, que_b0_wr_index_ent1_5_0)
    b0_wr_collapse_fifo_ent3_din <= cat(que_b0_wr_index_ent2_8_7, que_b0_wr_index_ent2_5_0)
    b0_wr_collapse_fifo_ent4_din <= cat(que_b0_wr_index_ent3_8_7, que_b0_wr_index_ent3_5_0)
    b0_wr_collapse_fifo_ent5_din <= cat(que_b0_wr_index_ent4_8_7, que_b0_wr_index_ent4_5_0)
    b0_wr_collapse_fifo_ent6_din <= cat(que_b0_wr_index_ent5_8_7, que_b0_wr_index_ent5_5_0)
    b0_wr_collapse_fifo_ent7_din <= cat(que_b0_wr_index_ent6_8_7, que_b0_wr_index_ent6_5_0)
    ff_wr_index0_en_din <= cat(que_b0_wr_index1_en, que_b0_wr_index2_en)
    que_b0_wr_index2_en_d1 <= ff_wr_index0_en_q[0]
    que_b0_wr_index1_en_d1 <= ff_wr_index0_en_q[1]
    ff_wr_index3_en_din <= cat(que_b0_wr_index3_en, que_b0_wr_index4_en, que_b0_wr_index5_en)
    que_b0_wr_index5_en_d1 <= ff_wr_index3_en_q[0]
    que_b0_wr_index4_en_d1 <= ff_wr_index3_en_q[1]
    que_b0_wr_index3_en_d1 <= ff_wr_index3_en_q[2]
    ff_wr_index6_en_din <= cat(que_b0_wr_index6_en, que_b0_wr_index7_en)
    que_b0_wr_index7_en_d1 <= ff_wr_index6_en_q[0]
    que_b0_wr_index6_en_d1 <= ff_wr_index6_en_q[1]
    ff_rd_indx0_val_din <= cat(que_b0_indx0_val, que_b0_indx1_val, que_b0_indx2_val)
    que_b0_indx2_val_d1 <= ff_rd_indx0_val_q[7..0]
    que_b0_indx1_val_d1 <= ff_rd_indx0_val_q[15..8]
    que_b0_indx0_val_d1 <= ff_rd_indx0_val_q[23..16]
    ff_rd_indx3_val_din <= cat(que_b0_indx3_val, que_b0_indx4_val, que_b0_indx5_val)
    que_b0_indx5_val_d1 <= ff_rd_indx3_val_q[7..0]
    que_b0_indx4_val_d1 <= ff_rd_indx3_val_q[15..8]
    que_b0_indx3_val_d1 <= ff_rd_indx3_val_q[23..16]
    ff_rd_indx6_val_din <= cat(que_b0_indx6_val, que_b0_indx7_val)
    que_b0_indx7_val_d1 <= ff_rd_indx6_val_q[7..0]
    que_b0_indx6_val_d1 <= ff_rd_indx6_val_q[15..8]
    ff_wr_indx0_val_din <= cat(que_b0_wr_indx0_val, que_b0_wr_indx1_val, que_b0_wr_indx2_val)
    que_b0_wr_indx2_val_d1 <= ff_wr_indx0_val_q[7..0]
    que_b0_wr_indx1_val_d1 <= ff_wr_indx0_val_q[15..8]
    que_b0_wr_indx0_val_d1 <= ff_wr_indx0_val_q[23..16]
    ff_wr_indx3_val_din <= cat(que_b0_wr_indx3_val, que_b0_wr_indx4_val, que_b0_wr_indx5_val)
    que_b0_wr_indx5_val_d1 <= ff_wr_indx3_val_q[7..0]
    que_b0_wr_indx4_val_d1 <= ff_wr_indx3_val_q[15..8]
    que_b0_wr_indx3_val_d1 <= ff_wr_indx3_val_q[23..16]
    ff_wr_indx6_val_din <= cat(que_b0_wr_indx6_val, que_b0_wr_indx7_val)
    que_b0_wr_indx7_val_d1 <= ff_wr_indx6_val_q[7..0]
    que_b0_wr_indx6_val_d1 <= ff_wr_indx6_val_q[15..8]
    rrd_cnt <= ff_rrd_cnt_q
    rtw_cnt <= ff_rtw_cnt_q
    wtr_cnt <= ff_wtr_cnt_q
    rfc_cnt <= ff_rfc_cnt_q
    b0_rcd_cnt <= ff_b0_rcd_cnt_q
    b0_rc_cnt <= ff_b0_rc_cnt_q
    b0_dal_cnt <= ff_b0_dal_cnt_q
    b1_rcd_cnt <= ff_b1_rcd_cnt_q
    b1_rc_cnt <= ff_b1_rc_cnt_q
    b1_dal_cnt <= ff_b1_dal_cnt_q
    b2_rcd_cnt <= ff_b2_rcd_cnt_q
    b2_rc_cnt <= ff_b2_rc_cnt_q
    b2_dal_cnt <= ff_b2_dal_cnt_q
    b3_rcd_cnt <= ff_b3_rcd_cnt_q
    b3_rc_cnt <= ff_b3_rc_cnt_q
    b3_dal_cnt <= ff_b3_dal_cnt_q
    b4_rcd_cnt <= ff_b4_rcd_cnt_q
    b4_rc_cnt <= ff_b4_rc_cnt_q
    b4_dal_cnt <= ff_b4_dal_cnt_q
    b5_rcd_cnt <= ff_b5_rcd_cnt_q
    b5_rc_cnt <= ff_b5_rc_cnt_q
    b5_dal_cnt <= ff_b5_dal_cnt_q
    b6_rcd_cnt <= ff_b6_rcd_cnt_q
    b6_rc_cnt <= ff_b6_rc_cnt_q
    b6_dal_cnt <= ff_b6_dal_cnt_q
    b7_rcd_cnt <= ff_b7_rcd_cnt_q
    b7_rc_cnt <= ff_b7_rc_cnt_q
    b7_dal_cnt <= ff_b7_dal_cnt_q
    que_ras_bank_picked_d1 <= ff_prev_ras_bank_picked_q
    ff_prev_cas_bank_picked_din <= cat(
      b7_cas_picked, b6_cas_picked, b5_cas_picked, b4_cas_picked, b3_cas_picked, b2_cas_picked,
      b1_cas_picked, b0_cas_picked
    )
    que_cas_bank_picked_d1 <= ff_prev_cas_bank_picked_q
    ff_cas0_cnt_rst_l <= que_cas_valid[0]
    b0_cas_cnt <= ff_cas0_cnt_q
    ff_cas1_cnt_rst_l <= que_cas_valid[1]
    b1_cas_cnt <= ff_cas1_cnt_q
    ff_cas2_cnt_rst_l <= que_cas_valid[2]
    b2_cas_cnt <= ff_cas2_cnt_q
    ff_cas3_cnt_rst_l <= que_cas_valid[3]
    b3_cas_cnt <= ff_cas3_cnt_q
    ff_cas4_cnt_rst_l <= que_cas_valid[4]
    b4_cas_cnt <= ff_cas4_cnt_q
    ff_cas5_cnt_rst_l <= que_cas_valid[5]
    b5_cas_cnt <= ff_cas5_cnt_q
    ff_cas6_cnt_rst_l <= que_cas_valid[6]
    b6_cas_cnt <= ff_cas6_cnt_q
    ff_cas7_cnt_rst_l <= que_cas_valid[7]
    b7_cas_cnt <= ff_cas7_cnt_q
    ff_phy_bank_bubble_din <= lit(1, width: 1)
    ff_phy_bank_bubble_rst_l <= (~que_phy_bank_wait_reset)
    que_wr_starve_cnt <= ff_wr_starve_cnt_q
    que_scrb_addr <= ff_scrb_addr_q
    scrub_addr_gen_addr_in <= cat(lit(0, width: 3), que_scrb_addr)
    scrub_addr_gen_lo_addr_in <= cat(lit(0, width: 3), que_scrb_addr)
    bank0_cas_din <= cat(
      que_addr_parity, que_stack_adr, que_channel_picked_internal, que_dram_addr_err, que_rank_adr,
      que_id_picked[2], que_scrb_rd_picked, que_index_picked, que_scrb_picked, que_bank0_cas_valid,
      que_cmd_picked, que_id_picked[1..0], que_cas_adr, que_bank_adr
    )
    b0_cas_info <= bank0_cas_q
    bank1_cas_din <= cat(
      que_addr_parity, que_stack_adr, que_channel_picked_internal, que_dram_addr_err, que_rank_adr,
      que_id_picked[2], que_scrb_rd_picked, que_index_picked, que_scrb_picked, que_bank1_cas_valid,
      que_cmd_picked, que_id_picked[1..0], que_cas_adr, que_bank_adr
    )
    b1_cas_info <= bank1_cas_q
    bank2_cas_din <= cat(
      que_addr_parity, que_stack_adr, que_channel_picked_internal, que_dram_addr_err, que_rank_adr,
      que_id_picked[2], que_scrb_rd_picked, que_index_picked, que_scrb_picked, que_bank2_cas_valid,
      que_cmd_picked, que_id_picked[1..0], que_cas_adr, que_bank_adr
    )
    b2_cas_info <= bank2_cas_q
    bank3_cas_din <= cat(
      que_addr_parity, que_stack_adr, que_channel_picked_internal, que_dram_addr_err, que_rank_adr,
      que_id_picked[2], que_scrb_rd_picked, que_index_picked, que_scrb_picked, que_bank3_cas_valid,
      que_cmd_picked, que_id_picked[1..0], que_cas_adr, que_bank_adr
    )
    b3_cas_info <= bank3_cas_q
    bank4_cas_din <= cat(
      que_addr_parity, que_stack_adr, que_channel_picked_internal, que_dram_addr_err, que_rank_adr,
      que_id_picked[2], que_scrb_rd_picked, que_index_picked, que_scrb_picked, que_bank4_cas_valid,
      que_cmd_picked, que_id_picked[1..0], que_cas_adr, que_bank_adr
    )
    b4_cas_info <= bank4_cas_q
    bank5_cas_din <= cat(
      que_addr_parity, que_stack_adr, que_channel_picked_internal, que_dram_addr_err, que_rank_adr,
      que_id_picked[2], que_scrb_rd_picked, que_index_picked, que_scrb_picked, que_bank5_cas_valid,
      que_cmd_picked, que_id_picked[1..0], que_cas_adr, que_bank_adr
    )
    b5_cas_info <= bank5_cas_q
    bank6_cas_din <= cat(
      que_addr_parity, que_stack_adr, que_channel_picked_internal, que_dram_addr_err, que_rank_adr,
      que_id_picked[2], que_scrb_rd_picked, que_index_picked, que_scrb_picked, que_bank6_cas_valid,
      que_cmd_picked, que_id_picked[1..0], que_cas_adr, que_bank_adr
    )
    b6_cas_info <= bank6_cas_q
    bank7_cas_din <= cat(
      que_addr_parity, que_stack_adr, que_channel_picked_internal, que_dram_addr_err, que_rank_adr,
      que_id_picked[2], que_scrb_rd_picked, que_index_picked, que_scrb_picked, que_bank7_cas_valid,
      que_cmd_picked, que_id_picked[1..0], que_cas_adr, que_bank_adr
    )
    b7_cas_info <= bank7_cas_q
    ff_cas_picked_din <= cat(
      b7_cas_picked, b6_cas_picked, b5_cas_picked, b4_cas_picked, b3_cas_picked, b2_cas_picked,
      b1_cas_picked, b0_cas_picked
    )
    que_cas_picked_d1 <= ff_cas_picked_q
    ff_cas_picked_io_din <= cat(
      b7_cas_picked, b6_cas_picked, b5_cas_picked, b4_cas_picked, b3_cas_picked, b2_cas_picked,
      b1_cas_picked, b0_cas_picked
    )
    ff_cas_picked_io_en <= (~que_channel_disabled)
    que_cas_picked_io_d1 <= ff_cas_picked_io_q
    que_ras_picked_d1 <= ff_ras_picked_q
    ff_ras_picked_io_en <= (~que_channel_disabled)
    que_ras_picked_io_d1 <= ff_ras_picked_io_q
    ff_ras_adr_en <= (~que_channel_disabled)
    que_ras_adr_d1 <= ff_ras_adr_q
    ff_cas_adr_en <= (~que_channel_disabled)
    que_mux_cas_adr_d1 <= ff_cas_adr_q
    ff_bank_adr_en <= (~que_channel_disabled)
    que_bank_adr_d1 <= ff_bank_adr_q
    ff_rank_adr_en <= (~que_channel_disabled)
    ff_stack_adr_en <= (~que_channel_disabled)
    ff_mux_rank_adr_en <= (~que_channel_disabled)
    ff_mux_stack_adr_en <= (~que_channel_disabled)
    ff_mux_bank_adr_en <= (~que_channel_disabled)
    que_mux_bank_adr_d1 <= ff_mux_bank_adr_q
    ff_mux_wr_en_en <= (~que_channel_disabled)
    ff_wr_que_reset_ch01_picked_din <= cat(que_wr_picked_p1, que_index01_picked_p1, que_cas_ch01_picked_p1)
    que_int_cas_ch01_picked <= ff_wr_que_reset_ch01_picked_q[0]
    que_int_index01_picked <= ff_wr_que_reset_ch01_picked_q[4..1]
    que_int_wr_picked <= ff_wr_que_reset_ch01_picked_q[5]
    que_cl3_stg_info <= ff_cl3_stg_q
    que_cl4_stg_info <= ff_cl4_stg_q
    que_cl5_stg_info <= ff_cl5_stg_q
    ff_sel_info_din <= cat(
      que_wl_data_addr0_load, que_wl_data_addr0, que_wl_scrb_wr_req0, que_wl_addr_parity0,
      que_wl_index01_picked0, que_wl_cas_ch01_picked0
    )
    que_wl_cas_ch01_picked0_d1 <= ff_sel_info_q[0]
    que_wl_index01_picked0_d1 <= ff_sel_info_q[4..1]
    que_wl_addr_parity0_d1 <= ff_sel_info_q[5]
    que_wl_scrb_wr_req0_d1 <= ff_sel_info_q[6]
    que_wl_data_addr0_d1 <= ff_sel_info_q[10..7]
    que_wl_data_addr0_load_d1 <= ff_sel_info_q[11]
    ff_mem_addr_din <= cat(que_b0_cas_ch01_picked_1p, que_b0_data_en_1p, que_b0_data_addr_1p)
    que_b0_data_addr <= ff_mem_addr_q
    ff_entry_free_din <= cat(
      ((~que_mem_addr_4_4) & (~que_wr_entry_free_p1[3])),
      mux(que_channel_disabled, ch0_que_b0_data_addr[3..0], que_b0_data_addr[3..0])[3..1]
    )
    que_wr_entry_free_p1 <= ff_entry_free_q
    que_wr_entry_free <= ff_entry_free_d1_q
    ff_wr_ch_mux_din <= que_b0_data_addr[5]
    que_l2if_send_info <= ff_l2_send_info_q
    ff_init_cmds_din <= cat(
      dram_io_cke_p1, que_po_addr_p1, que_po_bank_p1, que_po_ras_l_p1, que_po_cas_l_p1,
      que_po_write_en_l_p1, que_po_cs_l_p1
    )
    que_po_cs_l <= ff_init_cmds_q[3..0]
    que_po_write_en_l <= ff_init_cmds_q[4]
    que_po_cas_l <= ff_init_cmds_q[5]
    que_po_ras_l <= ff_init_cmds_q[6]
    que_po_bank <= ff_init_cmds_q[9..7]
    que_po_addr <= ff_init_cmds_q[24..10]
    dram_io_cke <= ff_init_cmds_q[25]
    que_int_pos <= ff_pos_q
    que_cyc_cnt <= ff_cyc_cnt_q
    mrd_cnt <= ff_mrd_cnt_q
    rp_cnt <= ff_rp_cnt_q
    normal_que_bank_idle_cnt <= ff_bank_idle_cnt_q
    ff_mode_reg_s_din <= cat(mode_reg_in[5], mode_reg_in[4], mode_reg_in[1])
    ff_mode_reg_r_din <= cat(mode_reg_in[6], mode_reg_in[3], mode_reg_in[2], mode_reg_in[0])
    ff_ext_mode_reg1_s_din <= ext_mode_reg1_in[10]
    ff_ext_mode_reg1_r_din <= cat(ext_mode_reg1_in[14..11], ext_mode_reg1_in[9..0])
    ext_mode_reg2 <= ff_ext_mode_reg2_q
    ext_mode_reg3 <= ff_ext_mode_reg3_q
    ff_stacked_dimm_din <= chip_config_reg_in_0_0
    _ff_cas_addr_bits_s_din_766 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0, width: 32))), que_ucb_data[3..0], cat(chip_config_reg_4_4, ff_cas_addr_bits_r_q, chip_config_reg_2_1))
    _ff_cas_addr_bits_s_din_767 = mux((~rst_l), cat(chip_config_reg_4_4, ff_cas_addr_bits_r_q, chip_config_reg_2_1), _ff_cas_addr_bits_s_din_766)
    ff_cas_addr_bits_s_din <= cat(_ff_cas_addr_bits_s_din_767[3], _ff_cas_addr_bits_s_din_767[1..0])
    ff_cas_addr_bits_r_din <= _ff_cas_addr_bits_s_din_767[2]
    ff_ras_addr_bits_din <= chip_config_reg_in_8_5
    ff_freq_scrb_din <= chip_config_reg_in_20_9
    ff_dimms_present_s_din <= que_dimms_present_in[1..0]
    ff_dimms_present_r_din <= que_dimms_present_in[3..2]
    ff_init_din <= (start_ddr | que_init_in)
    ff_init_en <= (start_ddr | que_init_en)
    ff_data_del_cnt_s_din <= que_data_del_cnt_in[0]
    ff_data_del_cnt_r_din <= que_data_del_cnt_in[2..1]
    ff_ptr_clk_inv_s_din <= que_ptr_clk_inv_in[3..2]
    ff_ptr_clk_inv_r_din <= cat(que_ptr_clk_inv_in[4], que_ptr_clk_inv_in[1..0])
    ff_tot_ranks_present_s_din <= que_tot_ranks_in[0]
    ff_tot_ranks_present_r_din <= que_tot_ranks_in[2..1]
    ff_rrd_reg_s_din <= rrd_reg_in[1]
    ff_rrd_reg_r_din <= cat(rrd_reg_in[3..2], rrd_reg_in[0])
    ff_rcd_reg_s_din <= rcd_reg_in[1..0]
    ff_rcd_reg_r_din <= rcd_reg_in[3..2]
    ff_iwtr_reg_s_din <= iwtr_reg_in[1]
    ff_iwtr_reg_r_din <= iwtr_reg_in[0]
    wtr_dly_reg <= ff_wtr_reg_q
    normal_rtw_dly_reg <= ff_rtw_reg_q
    dal_reg <= ff_dal_reg_q
    ral_reg <= ff_ral_reg_q
    ff_rtp_reg_s_din <= rtp_reg_in[1]
    ff_rtp_reg_r_din <= cat(rtp_reg_in[2], rtp_reg_in[0])
    ff_ras_reg_s_din <= cat(ras_reg_in[3], ras_reg_in[0])
    ff_ras_reg_r_din <= ras_reg_in[2..1]
    ff_rp_reg_s_din <= rp_reg_in[1..0]
    ff_rp_reg_r_din <= rp_reg_in[3..2]
    ff_rc_reg_s_din <= rc_reg_in[3..2]
    ff_rc_reg_r_din <= cat(rc_reg_in[4], rc_reg_in[1..0])
    ff_wr_reg_s_din <= wr_reg_in[1..0]
    ff_wr_reg_r_din <= wr_reg_in[3..2]
    ff_rfc_reg_s_din <= cat(rfc_reg_in[5], rfc_reg_in[2..0])
    ff_rfc_reg_r_din <= cat(rfc_reg_in[6], rfc_reg_in[4..3])
    ff_mrd_reg_s_din <= mrd_reg_in[1]
    ff_mrd_reg_r_din <= mrd_reg_in[0]
    ff_txp_reg_s_din <= cat(
      que_precharge_wait_in[6], que_precharge_wait_in[4], que_precharge_wait_in[2],
      que_precharge_wait_in[0]
    )
    ff_txp_reg_r_din <= cat(
      que_precharge_wait_in[7], que_precharge_wait_in[5], que_precharge_wait_in[3],
      que_precharge_wait_in[1]
    )
    err_mask_reg <= ff_err_mask_q
    ff_ref_cnt_s_din <= cat(que_ref_cnt_in[10], que_ref_cnt_in[8], que_ref_cnt_in[4], que_ref_cnt_in[2])
    ff_ref_cnt_r_din <= cat(
      que_ref_cnt_in[12..11], que_ref_cnt_in[9], que_ref_cnt_in[7..5], que_ref_cnt_in[3],
      que_ref_cnt_in[1..0]
    )
    que_ref_cnt_166_200 <= ff_ref_cnt_166_200_q
    que_scrb_cnt <= ff_scrb_cnt_q
    ff_scrb_read_rst_l <= (rst_l & (~(que_scrb_read_valid & que_scrb_picked)))
    ff_scrb_write_din <= lit(1, width: 1)
    que_scrb_ras_addr <= ff_scrb_ras_addr_q
    que_scrb_cas_addr <= ff_scrb_cas_addr_q
    que_scrb_bank <= ff_scrb_bank_q
    ff_wr_mode_reg_rst_l <= ((rst_l & (~(que_ucb_wr_req_vld & (que_ucb_addr == lit(0x1a0, width: 32))))) | que_hw_selfrsh)
    ff_init_done_rst_l <= (rst_l | que_hw_selfrsh)
    ff_init_status_reg_rst_l <= ((rst_l & (~(que_ucb_wr_req_vld & (que_ucb_addr == lit(0x1a0, width: 32))))) | que_hw_selfrsh)
    ff_ucb_data_vld_din <= cat(que_ack_vld_in, que_nack_vld_in)
    que_l2if_nack_vld <= ff_ucb_data_vld_q[0]
    que_l2if_ack_vld <= ff_ucb_data_vld_q[1]
    que_l2if_data <= ff_ucb_data_q
    ff_b0_data_rtn_cnt_din <= cat(que_b0_data_rtn_cnt_next, que_b0_start_counting_next)
    que_b0_start_counting <= ff_b0_data_rtn_cnt_q[0]
    que_b0_data_rtn_cnt <= ff_b0_data_rtn_cnt_q[4..1]
    ff_b1_data_rtn_cnt_din <= cat(que_b1_data_rtn_cnt_next, que_b1_start_counting_next)
    que_b1_start_counting <= ff_b1_data_rtn_cnt_q[0]
    que_b1_data_rtn_cnt <= ff_b1_data_rtn_cnt_q[4..1]
    ff_b2_data_rtn_cnt_din <= cat(que_b2_data_rtn_cnt_next, que_b2_start_counting_next)
    que_b2_start_counting <= ff_b2_data_rtn_cnt_q[0]
    que_b2_data_rtn_cnt <= ff_b2_data_rtn_cnt_q[4..1]
    ff_b3_data_rtn_cnt_din <= cat(que_b3_data_rtn_cnt_next, que_b3_start_counting_next)
    que_b3_start_counting <= ff_b3_data_rtn_cnt_q[0]
    que_b3_data_rtn_cnt <= ff_b3_data_rtn_cnt_q[4..1]
    ff_b4_data_rtn_cnt_din <= cat(que_b4_data_rtn_cnt_next, que_b4_start_counting_next)
    que_b4_start_counting <= ff_b4_data_rtn_cnt_q[0]
    que_b4_data_rtn_cnt <= ff_b4_data_rtn_cnt_q[4..1]
    ff_b5_data_rtn_cnt_din <= cat(que_b5_data_rtn_cnt_next, que_b5_start_counting_next)
    que_b5_start_counting <= ff_b5_data_rtn_cnt_q[0]
    que_b5_data_rtn_cnt <= ff_b5_data_rtn_cnt_q[4..1]
    ff_b6_data_rtn_cnt_din <= cat(que_b6_data_rtn_cnt_next, que_b6_start_counting_next)
    que_b6_start_counting <= ff_b6_data_rtn_cnt_q[0]
    que_b6_data_rtn_cnt <= ff_b6_data_rtn_cnt_q[4..1]
    ff_b7_data_rtn_cnt_din <= cat(que_b7_data_rtn_cnt_next, que_b7_start_counting_next)
    que_b7_start_counting <= ff_b7_data_rtn_cnt_q[0]
    que_b7_data_rtn_cnt <= ff_b7_data_rtn_cnt_q[4..1]
    ff_margin_bits_s_din <= cat(que_margin_reg_in[4], que_margin_reg_in[2], que_margin_reg_in[0])
    ff_margin_bits_r_din <= cat(que_margin_reg_in[3], que_margin_reg_in[1])
    ff_crit_sig_din <= cat(
      que_rd_xaction_picked, que_wr_xaction_picked, que_bank_busy_stall, que_rd_que_latency,
      que_wr_que_latency, que_writeback_buf_hit
    )
    que_writeback_buf_hit_d1 <= ff_crit_sig_q[0]
    que_wr_que_latency_d1 <= ff_crit_sig_q[4..1]
    que_rd_que_latency_d1 <= ff_crit_sig_q[8..5]
    que_bank_busy_stall_d1 <= ff_crit_sig_q[9]
    que_wr_xaction_picked_d1 <= ff_crit_sig_q[10]
    que_rd_xaction_picked_d1 <= ff_crit_sig_q[11]
    _dram_io_cs_l_1_0_768 = mux((reduce_or(que_cas_picked_io_d1) & (~que_mux_rank_adr_d1)), mux(que_mux_stack_adr_d1, lit(1, width: 2), lit(2, width: 2)), lit(3, width: 2))
    _dram_io_cs_l_1_0_769 = mux((reduce_or(que_ras_picked_io_d1) & (~que_rank_adr_d1)), mux(que_stack_adr_d1, lit(1, width: 2), lit(2, width: 2)), _dram_io_cs_l_1_0_768)
    dram_io_cs_l_1_0 <= mux(que_mux_special_data, que_po_cs_l[1..0], _dram_io_cs_l_1_0_769)
    _dram_io_cs_l_3_2_770 = mux((reduce_or(que_cas_picked_io_d1) & que_mux_rank_adr_d1), mux(que_mux_stack_adr_d1, lit(1, width: 2), lit(2, width: 2)), lit(3, width: 2))
    _dram_io_cs_l_3_2_771 = mux((reduce_or(que_ras_picked_io_d1) & que_rank_adr_d1), mux(que_stack_adr_d1, lit(1, width: 2), lit(2, width: 2)), _dram_io_cs_l_3_2_770)
    dram_io_cs_l_3_2 <= mux(que_mux_special_data, que_po_cs_l[3..2], _dram_io_cs_l_3_2_771)
    dram_io_cs_l <= cat(dram_io_cs_l_3_2, dram_io_cs_l_1_0)
    que_mem_addr_3_0 <= mux(que_channel_disabled, ch0_que_b0_data_addr[3..0], que_b0_data_addr[3..0])
    que_mem_addr_4_4 <= (que_mem_addr_en[0] | (~(que_mem_addr_en[1] == que_channel_disabled)))
    que_mem_addr <= cat(que_mem_addr_4_4, que_mem_addr_3_0)
    _chip_config_reg_in_0_0_772 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(0x108, width: 32))), que_ucb_data[0], chip_config_reg_0_0)
    chip_config_reg_in_0_0 <= mux((~rst_l), chip_config_reg_0_0, _chip_config_reg_in_0_0_772)
    chip_config_reg_in_4_1 <= _ff_cas_addr_bits_s_din_767
    _chip_config_reg_in_8_5_773 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(8, width: 32))), que_ucb_data[3..0], ff_ras_addr_bits_q)
    chip_config_reg_in_8_5 <= mux((~rst_l), ff_ras_addr_bits_q, _chip_config_reg_in_8_5_773)
    _chip_config_reg_in_20_9_774 = mux((que_ucb_wr_req_vld & (que_ucb_addr == lit(24, width: 32))), que_ucb_data[11..0], ff_freq_scrb_q)
    chip_config_reg_in_20_9 <= mux((~rst_l), ff_freq_scrb_q, _chip_config_reg_in_20_9_774)
    chip_config_reg_in <= cat(
      chip_config_reg_in_20_9, chip_config_reg_in_8_5, chip_config_reg_in_4_1, chip_config_reg_in_0_0
    )
    chip_config_reg_0_0 <= mux(fast_boot, lit(1, width: 1), normal_chip_config_reg)
    chip_config_reg_2_1 <= ff_cas_addr_bits_s_q[1..0]
    chip_config_reg_4_4 <= ff_cas_addr_bits_s_q[2]
    chip_config_reg <= cat(
      ff_freq_scrb_q, ff_ras_addr_bits_q, chip_config_reg_4_4, ff_cas_addr_bits_r_q,
      chip_config_reg_2_1, chip_config_reg_0_0
    )
    que_b0_index_ent0_5_0 <= b0_collapse_fifo_ent0_q[5..0]
    que_b0_index_ent0_8_7 <= b0_collapse_fifo_ent0_q[7..6]
    que_b0_index_ent0 <= cat(que_b0_index_ent0_8_7, b0_collapse_fifo_ent0_val_q, que_b0_index_ent0_5_0)
    que_b0_index_ent1_5_0 <= b0_collapse_fifo_ent1_q[5..0]
    que_b0_index_ent1_8_7 <= b0_collapse_fifo_ent1_q[7..6]
    que_b0_index_ent1 <= cat(que_b0_index_ent1_8_7, b0_collapse_fifo_ent1_val_q, que_b0_index_ent1_5_0)
    que_b0_index_ent2_5_0 <= b0_collapse_fifo_ent2_q[5..0]
    que_b0_index_ent2_8_7 <= b0_collapse_fifo_ent2_q[7..6]
    que_b0_index_ent2 <= cat(que_b0_index_ent2_8_7, b0_collapse_fifo_ent2_val_q, que_b0_index_ent2_5_0)
    que_b0_index_ent3_5_0 <= b0_collapse_fifo_ent3_q[5..0]
    que_b0_index_ent3_8_7 <= b0_collapse_fifo_ent3_q[7..6]
    que_b0_index_ent3 <= cat(que_b0_index_ent3_8_7, b0_collapse_fifo_ent3_val_q, que_b0_index_ent3_5_0)
    que_b0_index_ent4_5_0 <= b0_collapse_fifo_ent4_q[5..0]
    que_b0_index_ent4_8_7 <= b0_collapse_fifo_ent4_q[7..6]
    que_b0_index_ent4 <= cat(que_b0_index_ent4_8_7, b0_collapse_fifo_ent4_val_q, que_b0_index_ent4_5_0)
    que_b0_index_ent5_5_0 <= b0_collapse_fifo_ent5_q[5..0]
    que_b0_index_ent5_8_7 <= b0_collapse_fifo_ent5_q[7..6]
    que_b0_index_ent5 <= cat(que_b0_index_ent5_8_7, b0_collapse_fifo_ent5_val_q, que_b0_index_ent5_5_0)
    que_b0_index_ent6_5_0 <= b0_collapse_fifo_ent6_q[5..0]
    que_b0_index_ent6_8_7 <= b0_collapse_fifo_ent6_q[7..6]
    que_b0_index_ent6 <= cat(que_b0_index_ent6_8_7, b0_collapse_fifo_ent6_val_q, que_b0_index_ent6_5_0)
    que_b0_index_ent7_5_0 <= b0_collapse_fifo_ent7_q[5..0]
    que_b0_index_ent7_8_7 <= b0_collapse_fifo_ent7_q[7..6]
    que_b0_index_ent7 <= cat(que_b0_index_ent7_8_7, b0_collapse_fifo_ent7_val_q, que_b0_index_ent7_5_0)
    que_b0_wr_index_ent0_5_0 <= b0_wr_collapse_fifo_ent0_q[5..0]
    que_b0_wr_index_ent0_8_7 <= b0_wr_collapse_fifo_ent0_q[7..6]
    que_b0_wr_index_ent0 <= cat(que_b0_wr_index_ent0_8_7, b0_wr_collapse_fifo_ent0_val_q, que_b0_wr_index_ent0_5_0)
    que_b0_wr_index_ent1_5_0 <= b0_wr_collapse_fifo_ent1_q[5..0]
    que_b0_wr_index_ent1_8_7 <= b0_wr_collapse_fifo_ent1_q[7..6]
    que_b0_wr_index_ent1 <= cat(que_b0_wr_index_ent1_8_7, b0_wr_collapse_fifo_ent1_val_q, que_b0_wr_index_ent1_5_0)
    que_b0_wr_index_ent2_5_0 <= b0_wr_collapse_fifo_ent2_q[5..0]
    que_b0_wr_index_ent2_8_7 <= b0_wr_collapse_fifo_ent2_q[7..6]
    que_b0_wr_index_ent2 <= cat(que_b0_wr_index_ent2_8_7, b0_wr_collapse_fifo_ent2_val_q, que_b0_wr_index_ent2_5_0)
    que_b0_wr_index_ent3_5_0 <= b0_wr_collapse_fifo_ent3_q[5..0]
    que_b0_wr_index_ent3_8_7 <= b0_wr_collapse_fifo_ent3_q[7..6]
    que_b0_wr_index_ent3 <= cat(que_b0_wr_index_ent3_8_7, b0_wr_collapse_fifo_ent3_val_q, que_b0_wr_index_ent3_5_0)
    que_b0_wr_index_ent4_5_0 <= b0_wr_collapse_fifo_ent4_q[5..0]
    que_b0_wr_index_ent4_8_7 <= b0_wr_collapse_fifo_ent4_q[7..6]
    que_b0_wr_index_ent4 <= cat(que_b0_wr_index_ent4_8_7, b0_wr_collapse_fifo_ent4_val_q, que_b0_wr_index_ent4_5_0)
    que_b0_wr_index_ent5_5_0 <= b0_wr_collapse_fifo_ent5_q[5..0]
    que_b0_wr_index_ent5_8_7 <= b0_wr_collapse_fifo_ent5_q[7..6]
    que_b0_wr_index_ent5 <= cat(que_b0_wr_index_ent5_8_7, b0_wr_collapse_fifo_ent5_val_q, que_b0_wr_index_ent5_5_0)
    que_b0_wr_index_ent6_5_0 <= b0_wr_collapse_fifo_ent6_q[5..0]
    que_b0_wr_index_ent6_8_7 <= b0_wr_collapse_fifo_ent6_q[7..6]
    que_b0_wr_index_ent6 <= cat(que_b0_wr_index_ent6_8_7, b0_wr_collapse_fifo_ent6_val_q, que_b0_wr_index_ent6_5_0)
    que_b0_wr_index_ent7_5_0 <= b0_wr_collapse_fifo_ent7_q[5..0]
    que_b0_wr_index_ent7_8_7 <= b0_wr_collapse_fifo_ent7_q[7..6]
    que_b0_wr_index_ent7 <= cat(que_b0_wr_index_ent7_8_7, b0_wr_collapse_fifo_ent7_val_q, que_b0_wr_index_ent7_5_0)
    que_split_scrb_addr_hi <= cat(
      scrub_addr_gen_rank_adr, scrub_addr_gen_addr_parity, scrub_addr_gen_stack_adr,
      scrub_addr_gen_addr_err, scrub_addr_gen_ras_adr, scrub_addr_gen_cas_adr,
      scrub_addr_gen_bank_adr
    )
    que_split_scrb_addr_lo <= cat(
      scrub_addr_gen_lo_rank_adr, scrub_addr_gen_lo_addr_parity, scrub_addr_gen_lo_stack_adr,
      scrub_addr_gen_lo_addr_err, scrub_addr_gen_lo_ras_adr, scrub_addr_gen_lo_cas_adr,
      scrub_addr_gen_lo_bank_adr
    )
    mode_reg_0_0 <= ff_mode_reg_r_q[0]
    mode_reg_1_1 <= ff_mode_reg_s_q[0]
    mode_reg_2_2 <= ff_mode_reg_r_q[1]
    mode_reg_3_3 <= ff_mode_reg_r_q[2]
    mode_reg_4_4 <= ff_mode_reg_s_q[1]
    mode_reg_5_5 <= ff_mode_reg_s_q[2]
    mode_reg_6_6 <= ff_mode_reg_r_q[3]
    mode_reg <= cat(
      mode_reg_6_6, mode_reg_5_5, mode_reg_4_4, mode_reg_3_3, mode_reg_2_2, mode_reg_1_1,
      mode_reg_0_0
    )
    ext_mode_reg1_9_0 <= ff_ext_mode_reg1_r_q[9..0]
    ext_mode_reg1_14_11 <= ff_ext_mode_reg1_r_q[13..10]
    ext_mode_reg1 <= cat(ext_mode_reg1_14_11, ff_ext_mode_reg1_s_q, ext_mode_reg1_9_0)
    que_dimms_present <= cat(ff_dimms_present_r_q, ff_dimms_present_s_q)
    normal_que_data_del_cnt <= cat(ff_data_del_cnt_r_q, ff_data_del_cnt_s_q)
    dram_io_ptr_clk_inv_1_0 <= ff_ptr_clk_inv_r_q[1..0]
    dram_io_ptr_clk_inv_4_4 <= ff_ptr_clk_inv_r_q[2]
    dram_io_ptr_clk_inv <= cat(dram_io_ptr_clk_inv_4_4, ff_ptr_clk_inv_s_q, dram_io_ptr_clk_inv_1_0)
    normal_que_tot_ranks <= cat(ff_tot_ranks_present_r_q, ff_tot_ranks_present_s_q)
    rrd_reg_0_0 <= ff_rrd_reg_r_q[0]
    rrd_reg_3_2 <= ff_rrd_reg_r_q[2..1]
    rrd_reg <= cat(rrd_reg_3_2, ff_rrd_reg_s_q, rrd_reg_0_0)
    rcd_reg <= cat(ff_rcd_reg_r_q, ff_rcd_reg_s_q)
    iwtr_reg <= cat(ff_iwtr_reg_s_q, ff_iwtr_reg_r_q)
    rtp_reg_0_0 <= ff_rtp_reg_r_q[0]
    rtp_reg_2_2 <= ff_rtp_reg_r_q[1]
    rtp_reg <= cat(rtp_reg_2_2, ff_rtp_reg_s_q, rtp_reg_0_0)
    ras_reg_0_0 <= ff_ras_reg_s_q[0]
    ras_reg_3_3 <= ff_ras_reg_s_q[1]
    ras_reg <= cat(ras_reg_3_3, ff_ras_reg_r_q, ras_reg_0_0)
    rp_reg <= cat(ff_rp_reg_r_q, ff_rp_reg_s_q)
    rc_reg_1_0 <= ff_rc_reg_r_q[1..0]
    rc_reg_4_4 <= ff_rc_reg_r_q[2]
    rc_reg <= cat(rc_reg_4_4, ff_rc_reg_s_q, rc_reg_1_0)
    wr_reg <= cat(ff_wr_reg_r_q, ff_wr_reg_s_q)
    rfc_reg_2_0 <= ff_rfc_reg_s_q[2..0]
    rfc_reg_4_3 <= ff_rfc_reg_r_q[1..0]
    rfc_reg_5_5 <= ff_rfc_reg_s_q[3]
    rfc_reg_6_6 <= ff_rfc_reg_r_q[2]
    rfc_reg <= cat(rfc_reg_6_6, rfc_reg_5_5, rfc_reg_4_3, rfc_reg_2_0)
    mrd_reg <= cat(ff_mrd_reg_s_q, ff_mrd_reg_r_q)
    que_precharge_wait_0_0 <= ff_txp_reg_s_q[0]
    que_precharge_wait_1_1 <= ff_txp_reg_r_q[0]
    que_precharge_wait_2_2 <= ff_txp_reg_s_q[1]
    que_precharge_wait_3_3 <= ff_txp_reg_r_q[1]
    que_precharge_wait_4_4 <= ff_txp_reg_s_q[2]
    que_precharge_wait_5_5 <= ff_txp_reg_r_q[2]
    que_precharge_wait_6_6 <= ff_txp_reg_s_q[3]
    que_precharge_wait_7_7 <= ff_txp_reg_r_q[3]
    que_precharge_wait <= cat(
      que_precharge_wait_7_7, que_precharge_wait_6_6, que_precharge_wait_5_5, que_precharge_wait_4_4,
      que_precharge_wait_3_3, que_precharge_wait_2_2, que_precharge_wait_1_1, que_precharge_wait_0_0
    )
    que_ref_cnt_1_0 <= ff_ref_cnt_r_q[1..0]
    que_ref_cnt_2_2 <= ff_ref_cnt_s_q[0]
    que_ref_cnt_3_3 <= ff_ref_cnt_r_q[2]
    que_ref_cnt_4_4 <= ff_ref_cnt_s_q[1]
    que_ref_cnt_7_5 <= ff_ref_cnt_r_q[5..3]
    que_ref_cnt_8_8 <= ff_ref_cnt_s_q[2]
    que_ref_cnt_9_9 <= ff_ref_cnt_r_q[6]
    que_ref_cnt_10_10 <= ff_ref_cnt_s_q[3]
    que_ref_cnt_12_11 <= ff_ref_cnt_r_q[8..7]
    que_ref_cnt <= cat(
      que_ref_cnt_12_11, que_ref_cnt_10_10, que_ref_cnt_9_9, que_ref_cnt_8_8, que_ref_cnt_7_5,
      que_ref_cnt_4_4, que_ref_cnt_3_3, que_ref_cnt_2_2, que_ref_cnt_1_0
    )
    que_margin_reg_0_0 <= ff_margin_bits_s_q[0]
    que_margin_reg_1_1 <= ff_margin_bits_r_q[0]
    que_margin_reg_2_2 <= ff_margin_bits_s_q[1]
    que_margin_reg_3_3 <= ff_margin_bits_r_q[1]
    que_margin_reg_4_4 <= ff_margin_bits_s_q[2]
    que_margin_reg <= cat(
      que_margin_reg_4_4, que_margin_reg_3_3, que_margin_reg_2_2, que_margin_reg_1_1,
      que_margin_reg_0_0
    )
  end
end
