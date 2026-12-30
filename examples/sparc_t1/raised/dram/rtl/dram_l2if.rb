# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_l2if.v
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

# design/sys/iop/dram/rtl/dram_l2if.v:22 (fixed configuration)
class DramL2if < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_l2if"
  end

  output :dram_ucb_ack_vld
  output :dram_ucb_nack_vld
  output :dram_ucb_data, width: 64
  output :l2if_que_rd_req_vld
  output :l2if_que_wr_req_vld
  output :l2if_que_addr, width: 32
  output :l2if_que_data, width: 64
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
  output :l2if_data_mecc0, width: 4
  output :l2if_data_mecc1, width: 4
  output :l2if_data_mecc2, width: 4
  output :l2if_data_mecc3, width: 4
  output :l2if_data_mecc4, width: 4
  output :l2if_data_mecc5, width: 4
  output :l2if_data_mecc6, width: 4
  output :l2if_data_mecc7, width: 4
  output :l2if_data_wr_addr, width: 3
  output :dram_cpu_wr_addr, width: 4
  output :dram_cpu_wr_en, width: 4
  output :dram_cpu_wr_data, width: 64
  output :l2if_wr_req
  output :l2if_rd_req
  output :l2if_rd_addr, width: 36
  output :l2if_wr_addr, width: 36
  output :l2if_rd_id, width: 3
  output :l2if_scrb_data_en
  output :l2if_scrb_data, width: 256
  output :l2if_scrb_ecc, width: 34
  output :l2if_err_loc, width: 36
  output :l2if_err_cnt, width: 18
  output :l2if_dbg_trig_en
  output :l2if_err_intr
  output :dram_sctag_scb_mecc_err
  output :dram_sctag_scb_secc_err
  output :l2if_err_addr_reg, width: 36
  output :l2if_err_sts_reg, width: 23
  output :dram_data_val_other_ch
  output :dp_data_valid_d1
  output :l2if_channel_disabled
  output :err_loc, width: 36
  output :err_syn, width: 16
  output :l2if_ucb_trig
  output :l2if_que_selfrsh
  input :clk
  input :rst_l
  input :arst_l
  input :ucb_l2if_selfrsh
  input :que_wr_req
  input :sctag_dram_rd_req
  input :sctag_dram_rd_dummy_req
  input :sctag_dram_rd_req_id, width: 3
  input :sctag_dram_addr, width: 35
  input :sctag_dram_wr_req
  input :sctag_dram_data_vld
  input :sctag_dram_wr_data, width: 64
  input :sctag_dram_data_mecc
  input :readqbank0vld0
  input :readqbank0vld1
  input :readqbank0vld2
  input :readqbank0vld3
  input :writeqbank0vld0
  input :writeqbank0vld1
  input :writeqbank0vld2
  input :writeqbank0vld3
  input :readqbank0vld4
  input :readqbank0vld5
  input :readqbank0vld6
  input :readqbank0vld7
  input :writeqbank0vld4
  input :writeqbank0vld5
  input :writeqbank0vld6
  input :writeqbank0vld7
  input :que_scrb_addr, width: 33
  input :dram_fail_over_mode
  input :que_wr_entry_free, width: 4
  input :config_reg, width: 9
  input :que_rank1_present
  input :ucb_dram_rd_req_vld
  input :ucb_dram_wr_req_vld
  input :ucb_dram_addr, width: 32
  input :ucb_dram_data, width: 64
  input :que_eight_bank_mode
  input :que_l2if_ack_vld
  input :que_l2if_nack_vld
  input :que_l2if_data, width: 64
  input :que_dram_clk_toggle
  input :dp_data_valid
  input :que_l2if_send_info, width: 10
  input :dp_data_in, width: 256
  input :dp_ecc_in, width: 32
  input :dram_dram_rx_sync
  input :dram_dram_tx_sync
  input :dram_jbus_rx_sync
  input :dram_jbus_tx_sync
  input :que_addr_bank_low_sel
  input :que_channel_disabled
  input :other_channel_disabled
  input :ch0_err_loc, width: 36
  input :ch0_err_syn, width: 16
  input :ch0_dp_data_valid_d1
  input :ch0_dram_data_val_other_ch
  input :ch0_dram_sctag_chunk_id, width: 2
  input :ch0_dram_sctag_rd_req_id, width: 3
  input :ch0_dram_sctag_data, width: 128
  input :ch0_dram_sctag_ecc, width: 28
  input :ch0_dram_sctag_mecc_err
  input :ch0_dram_sctag_pa_err
  input :ch0_dram_sctag_secc_err

  wire :ch0_err_loc_d1, width: 36
  wire :ch0_err_syn_d1, width: 16
  wire :l2if_scrb_data_val
  wire :l2if_trig
  wire :l2if_dummy_data_cnt_val
  wire :l2if_ucb_ack_vld_cpu
  wire :l2if_ucb_nack_vld_cpu
  wire :l2if_ucb_addr_cpu, width: 32
  wire :l2if_ucb_que_data_cpu, width: 64
  wire :l2if_ucb_data_cpu, width: 64
  wire :l2if_ucb_que_data, width: 64
  wire :l2if_addr_bank_low_sel
  wire :l2if_data_cnt_d1, width: 2
  wire :l2if_data_cnt_d2, width: 2
  wire :l2if_data_cnt_d3, width: 2
  wire :l2if_secc_err
  wire :ecc_multi_lo_err
  wire :ecc_multi_hi_err
  wire :l2if_mecc_err_partial
  wire :ecc_single_lo_err
  wire :ecc_single_hi_err
  wire :ecc_cor_lo_data, width: 128
  wire :ecc_cor_hi_data, width: 128
  wire :l2if_rd_ecc_lo_d1, width: 28
  wire :l2if_l2_ecc_lo, width: 28
  wire :l2if_l2_ecc_hi, width: 28
  wire :l2if_wr_ack
  wire :l2if_rd_ack
  wire :l2if_b0_wr_val, width: 4
  wire :l2if_b1_wr_val, width: 4
  wire :l2if_b0_rd_val, width: 4
  wire :l2if_b1_rd_val, width: 4
  wire :l2if_rd_data_p1, width: 256
  wire :l2if_rd_data_d1, width: 128
  wire :l2if_data_offset, width: 2
  wire :l2if_data_first_chunk_in
  wire :l2if_data_mux_sel_en
  wire :l2if_data_first_chunk
  wire :l2if_l2_val
  wire :l2if_wr_b0_data_addr_in, width: 6
  wire :l2if_wr_b0_data_addr, width: 6
  wire :l2if_rd_ecc_p1, width: 32
  wire :l2if_data_cnt_in, width: 2
  wire :l2if_data_cnt, width: 2
  wire :l2if_data_cnt_en
  wire :l2if_add_fifo_valid
  wire :l2if_fifo_ent0, width: 10
  wire :l2if_fifo_ent1, width: 10
  wire :l2if_fifo_ent2, width: 10
  wire :l2if_fifo_ent3, width: 10
  wire :l2if_fifo_ent4, width: 10
  wire :l2if_fifo_ent5, width: 10
  wire :l2if_fifo_ent6, width: 10
  wire :l2if_fifo_ent7, width: 10
  wire :l2if_data_valid_reset
  wire :l2if_data_valid_d1
  wire :l2if_send_info, width: 10
  wire :l2if_data_cnt_val
  wire :l2if_add_scrb_valid
  wire :ecc_cor_hi_data_d1, width: 128
  wire :ecc_cor_lo_data_d1, width: 128
  wire :ecc_cor_mux_hi_data, width: 128
  wire :ecc_cor_mux_lo_data, width: 128
  wire :l2if_fifo_reset
  wire :l2if_ecc_cor_data, width: 128
  wire :l2if_gen_ecc, width: 28
  wire :l2if_mecc0_en, width: 4
  wire :l2if_mecc1_en, width: 4
  wire :l2if_mecc2_en, width: 4
  wire :l2if_mecc3_en, width: 4
  wire :l2if_mecc4_en, width: 4
  wire :l2if_mecc5_en, width: 4
  wire :l2if_mecc6_en, width: 4
  wire :l2if_mecc7_en, width: 4
  wire :l2if_data_mecc0_in, width: 4
  wire :l2if_data_mecc1_in, width: 4
  wire :l2if_data_mecc2_in, width: 4
  wire :l2if_data_mecc3_in, width: 4
  wire :l2if_data_mecc4_in, width: 4
  wire :l2if_data_mecc5_in, width: 4
  wire :l2if_data_mecc6_in, width: 4
  wire :l2if_data_mecc7_in, width: 4
  wire :data_mecc0, width: 4
  wire :data_mecc1, width: 4
  wire :data_mecc2, width: 4
  wire :data_mecc3, width: 4
  wire :data_mecc4, width: 4
  wire :data_mecc5, width: 4
  wire :data_mecc6, width: 4
  wire :data_mecc7, width: 4
  wire :l2if_scrb_addr, width: 33
  wire :l2if_rd_ecc_d1, width: 32
  wire :l2if_rd_ecc_d2, width: 32
  wire :l2if_rd_ecc_d3, width: 32
  wire :l2if_ucb_addr, width: 32
  wire :l2if_ucb_data, width: 64
  wire :l2if_dram_clk_toggle_d1
  wire :err_addr_reg, width: 36
  wire :err_sts_reg, width: 23
  wire :l2if_rd_addr_p1, width: 36
  wire :l2if_rd_id_p1, width: 3
  wire :l2if_wr_addr_p1, width: 34
  wire :l2if_scrb_val_d1
  wire :l2if_scrb_val_d2
  wire :l2if_scrb_val_d3
  wire :l2if_wr_entry0
  wire :l2if_wr_entry1
  wire :l2if_wr_entry2
  wire :l2if_wr_entry3
  wire :l2if_wr_entry4
  wire :l2if_wr_entry5
  wire :l2if_wr_entry6
  wire :l2if_wr_entry7
  wire :l2if_wr_entry_free, width: 4
  wire :ecc_loc_lo_d1, width: 36
  wire :ecc_loc_hi_d1, width: 36
  wire :l2if_secc_loc, width: 36
  wire :l2if_secc_cnt, width: 16
  wire :ecc_loc_lo, width: 36
  wire :ecc_loc_hi, width: 36
  wire :l2if_split_rd_addr, width: 36
  wire :l2if_split_rd_addr_lo, width: 36
  wire :l2if_split_rd_addr_hi, width: 36
  wire :l2if_split_wr_addr, width: 36
  wire :l2if_split_wr_addr_lo, width: 36
  wire :l2if_split_wr_addr_hi, width: 36
  wire :l2if_config_reg, width: 9
  wire :l2if_offset_inc
  wire :l2if_wr_val_cnt, width: 4
  wire :l2if_rd_dummy_req_p1
  wire :l2if_dram_rx_sync
  wire :l2if_dram_tx_sync
  wire :l2if_jbus_rx_sync
  wire :l2if_jbus_tx_sync
  wire :l2if_dram_rx_sync_d1
  wire :l2if_jbus_rx_sync_d1
  wire :other_ch_dp_data_valid_d1
  wire :other_ch_dp_data_valid_d2
  wire :l2if_wr_req_flop_reset
  wire :l2if_wr_req_cpu
  wire :l2if_rd_req_flop_reset
  wire :l2if_dram_rd_req
  wire :l2if_rd_dummy_req_flop_reset
  wire :l2if_rd_req_cpu
  wire :l2if_other_channel_disabled
  wire :l2if_two_channel_mode
  wire :two_channel_mode
  wire :rank1_present
  wire :l2if_eight_bank_mode
  wire :l2if_wr_en0_d1
  wire :l2if_wr_addr_err_in
  wire :l2if_wr_addr_err
  wire :ecc_multi_hi_err_d1
  wire :ecc_multi_lo_err_d1
  wire :l2if_dbg_trig
  wire :l2if_secc_int_enabled
  wire :l2if_secc_vld
  wire :l2if_ucb_rd_req_vld_cpu
  wire :l2if_ucb_wr_req_vld_cpu
  wire :l2if_selfrsh
  wire :l2if_ucb_rd_req_vld
  wire :l2if_ucb_wr_req_vld
  wire :l2if_ucb_wr_req_vld_en
  wire :l2if_ucb_rd_req_vld_en
  wire :l2if_ucb_wr_req_rst_l
  wire :l2if_ucb_rd_req_rst_l
  wire :l2if_ucb_addr_en
  wire :l2if_dram_fail_over_mode
  wire :l2if_new_wr_req_ret
  wire :l2if_dram_clk_toggle
  wire :l2if_ucb_ack_vld
  wire :l2if_ucb_nack_vld
  wire :l2if_ucb_ack_en
  wire :l2if_ucb_nack_en
  wire :l2if_ucb_ack_rst_l
  wire :l2if_ucb_nack_rst_l
  wire :l2if_secc_trig_rst_l
  wire :l2if_secc_trig
  wire :l2if_secc_cnt_intr
  wire :l2if_b0_data_vld
  wire :l2if_dram_data_mecc
  wire :l2if_b0_data_vld_d1
  wire :l2if_wr_entry0_en
  wire :l2if_wr_entry0_in
  wire :l2if_wr_entry1_en
  wire :l2if_wr_entry1_in
  wire :l2if_wr_entry2_en
  wire :l2if_wr_entry2_in
  wire :l2if_wr_entry3_en
  wire :l2if_wr_entry3_in
  wire :l2if_wr_entry4_en
  wire :l2if_wr_entry4_in
  wire :l2if_wr_entry5_en
  wire :l2if_wr_entry5_in
  wire :l2if_wr_entry6_en
  wire :l2if_wr_entry6_in
  wire :l2if_wr_entry7_en
  wire :l2if_wr_entry7_in
  wire :l2if_data_valid_d2
  wire :l2if_data_valid_d3
  wire :l2if_fifo_ent0_en
  wire :l2if_fifo_ent1_en
  wire :l2if_fifo_ent2_en
  wire :l2if_fifo_ent3_en
  wire :l2if_fifo_ent4_en
  wire :l2if_fifo_ent5_en
  wire :l2if_fifo_ent6_en
  wire :l2if_fifo_ent7_en
  wire :l2if_dram_clk_toggle_d2
  wire :l2if_offset_inc_in
  wire :l2if_l2_val_other_ch
  wire :l2if_rd_req_id, width: 3
  wire :l2if_pa_err_val
  wire :l2if_addr_err
  wire :l2if_scrb_val
  wire :l2if_scrb_val_d3_in
  wire :l2if_scrb_val_en
  wire :l2if_addr_parity
  wire :l2if_addr_par_xor_ecc, width: 32
  wire :l2if_data, width: 256
  wire :ecc_multi_hi_err_qual
  wire :ecc_single_hi_err_qual
  wire :ecc_multi_lo_err_qual
  wire :ecc_single_lo_err_qual
  wire :ecc_single_hi_err_d1
  wire :ecc_single_lo_err_d1
  wire :l2if_data_mux_sel_en_d1
  wire :l2if_data_mux_sel_en_d2
  wire :l2if_addr_err_d1
  wire :l2if_addr_err_d2
  wire :l2if_pa_err
  wire :l2if_int_mecc_err_partial
  wire :l2if_err_sts_reg_en6
  wire :l2if_err_sts_reg_en5
  wire :l2if_err_sts_reg_en4
  wire :l2if_err_sts_reg_en3
  wire :l2if_err_sts_reg_en2
  wire :l2if_err_sts_reg_en1
  wire :l2if_err_sts_reg_en0
  wire :l2if_err_sts_reg_en
  wire :l2if_err_sts_reg_in, width: 23
  wire :dram_sctag_data_vld_d1
  wire :dram_sctag_data_vld_d2
  wire :l2if_err_addr_reg_in, width: 36
  wire :l2if_err_addr_reg_en
  wire :l2if_secc_cnt_in, width: 16
  wire :l2if_secc_int_en
  wire :l2if_secc_int_in
  wire :l2if_secc_vld_en
  wire :l2if_secc_vld_in
  wire :l2if_secc_vld_rst_l
  wire :l2if_secc_cnt_en
  wire :l2if_dbg_trig_in
  wire :l2if_secc_loc_in, width: 36
  wire :l2if_secc_loc_en
  wire :l2if_scb_mecc_err
  wire :l2if_scb_secc_err
  wire :ff_dram_sync_pulses_din, width: 2
  wire :ff_dram_sync_pulses_q, width: 2
  wire :ff_jbus_sync_pulses_din, width: 2
  wire :ff_jbus_sync_pulses_q, width: 2
  wire :ff_dram_sync_pulses_d1_din, width: 2
  wire :ff_dram_sync_pulses_d1_q, width: 2
  wire :ff_ch0_syn_loc_din, width: 52
  wire :ff_ch0_syn_loc_q, width: 52
  wire :ff_ch0_dp_data_valid_din, width: 2
  wire :ff_ch0_dp_data_valid_q, width: 2
  wire :l2addr_rdflop0_din, width: 36
  wire :l2addr_rdflop0_q, width: 36
  wire :dram_rd_addr_gen_hi_addr_err
  wire :dram_rd_addr_gen_hi_rank_adr
  wire :dram_rd_addr_gen_hi_stack_adr
  wire :dram_rd_addr_gen_hi_bank_adr, width: 3
  wire :dram_rd_addr_gen_hi_ras_adr, width: 15
  wire :dram_rd_addr_gen_hi_cas_adr, width: 14
  wire :dram_rd_addr_gen_hi_addr_parity
  wire :dram_rd_addr_gen_lo_addr_err
  wire :dram_rd_addr_gen_lo_rank_adr
  wire :dram_rd_addr_gen_lo_stack_adr
  wire :dram_rd_addr_gen_lo_bank_adr, width: 3
  wire :dram_rd_addr_gen_lo_ras_adr, width: 15
  wire :dram_rd_addr_gen_lo_cas_adr, width: 14
  wire :dram_rd_addr_gen_lo_addr_parity
  wire :l2id_rdflop0_q, width: 3
  wire :l2addr_wrflop0_din, width: 34
  wire :l2addr_wrflop0_q, width: 34
  wire :dram_wr_addr_gen_hi_addr_err
  wire :dram_wr_addr_gen_hi_rank_adr
  wire :dram_wr_addr_gen_hi_stack_adr
  wire :dram_wr_addr_gen_hi_bank_adr, width: 3
  wire :dram_wr_addr_gen_hi_ras_adr, width: 15
  wire :dram_wr_addr_gen_hi_cas_adr, width: 14
  wire :dram_wr_addr_gen_hi_addr_parity
  wire :dram_wr_addr_gen_hi_addr_in, width: 36
  wire :dram_wr_addr_gen_lo_addr_err
  wire :dram_wr_addr_gen_lo_rank_adr
  wire :dram_wr_addr_gen_lo_stack_adr
  wire :dram_wr_addr_gen_lo_bank_adr, width: 3
  wire :dram_wr_addr_gen_lo_ras_adr, width: 15
  wire :dram_wr_addr_gen_lo_cas_adr, width: 14
  wire :dram_wr_addr_gen_lo_addr_parity
  wire :dram_wr_addr_gen_lo_addr_in, width: 36
  wire :l2wrreqflop_dram_din, width: 2
  wire :l2wrreqflop_dram_q, width: 2
  wire :ff_err_sts_reg_q, width: 23
  wire :err_addr_q, width: 36
  wire :scrb_data_din, width: 256
  wire :scrb_data_q, width: 256
  wire :scrb_ecc_din, width: 34
  wire :scrb_ecc_q, width: 34
  wire :scrb_val_din, width: 2
  wire :scrb_val_q, width: 2
  wire :rd_addr_q, width: 36
  wire :rd_id_q, width: 3
  wire :wr_addr_q, width: 36
  wire :ff_wr_addr_din, width: 3
  wire :ff_wr_addr_q, width: 3
  wire :ff_l2_poison0_3_din, width: 16
  wire :ff_l2_poison0_3_q, width: 16
  wire :ff_l2_poison4_7_din, width: 16
  wire :ff_l2_poison4_7_q, width: 16
  wire :ff_ecc_loc_reg_q, width: 36
  wire :ff_err_cnt_reg_din, width: 18
  wire :ff_err_cnt_reg_q, width: 18
  wire :l2if_ucb_rd_wr_vld_din, width: 2
  wire :l2if_ucb_rd_wr_vld_q, width: 2
  wire :l2if_ucb_addr_in_q, width: 32
  wire :l2if_ucb_data_in_q, width: 64
  wire :ff_test_signals_q
  wire :ff_ucb_test_signals_q
  wire :ucb_rd_wr_vld_din, width: 2
  wire :ucb_rd_wr_vld_q, width: 2
  wire :ucb_addr_in_q, width: 32
  wire :ucb_data_in_q, width: 64
  wire :ff_l2if_ucb_addr_cpu_q, width: 32
  wire :ff_l2if_ucb_data_cpu_q, width: 64
  wire :scrb_addr_q, width: 33
  wire :ff_que_val_din, width: 17
  wire :ff_que_val_q, width: 17
  wire :l2_read_info_din, width: 12
  wire :l2_read_info_q, width: 12
  wire :l2_read_data_din, width: 288
  wire :l2_read_data_q, width: 288
  wire :wr_entry_free_q, width: 4
  wire :ff_config_din, width: 10
  wire :ff_config_q, width: 10
  wire :l2if_ucb_ack_nack_din, width: 2
  wire :l2if_ucb_ack_nack_q, width: 2
  wire :l2if_ucb_data_out_q, width: 64
  wire :ucb_data_cpu_q, width: 64
  wire :ucb_ack_nack_din, width: 2
  wire :ucb_ack_nack_q, width: 2
  wire :ucb_data_out_q, width: 64
  wire :l2dataflop0_q, width: 64
  wire :l2datavldflop_din, width: 2
  wire :l2datavldflop_q, width: 2
  wire :ff_b0_data_addr_q, width: 6
  wire :ff_data8_cnt_q, width: 2
  wire :l2_fifo_ent0_din, width: 10
  wire :l2_fifo_ent0_q, width: 10
  wire :l2_fifo_ent1_q, width: 10
  wire :l2_fifo_ent2_q, width: 10
  wire :l2_fifo_ent3_q, width: 10
  wire :l2_fifo_ent4_q, width: 10
  wire :l2_fifo_ent5_q, width: 10
  wire :l2_fifo_ent6_q, width: 10
  wire :l2_fifo_ent7_rst_l
  wire :l2_fifo_ent7_q, width: 10
  wire :l2_read_response_din, width: 9
  wire :l2_read_response_q, width: 9
  wire :ff_addr_parity_din
  wire :dram_ecc_cor_lo_cor_data, width: 128
  wire :dram_ecc_cor_lo_ecc_loc, width: 36
  wire :dram_ecc_cor_lo_syndrome, width: 16
  wire :dram_ecc_cor_lo_raw_ecc, width: 16
  wire :dram_ecc_cor_lo_raw_data, width: 128
  wire :dram_ecc_cor_hi_cor_data, width: 128
  wire :dram_ecc_cor_hi_ecc_loc, width: 36
  wire :dram_ecc_cor_hi_syndrome, width: 16
  wire :dram_ecc_cor_hi_raw_ecc, width: 16
  wire :dram_ecc_cor_hi_raw_data, width: 128
  wire :ff_ecc_signals_din, width: 4
  wire :ff_ecc_signals_q, width: 4
  wire :ff_ecc_cor_data_din, width: 256
  wire :ff_ecc_cor_data_q, width: 256
  wire :l2_ecc_err_loc_din, width: 72
  wire :l2_ecc_err_loc_q, width: 72
  wire :l2_read_data_d1_din, width: 156
  wire :l2_read_data_d1_q, width: 156
  wire :ff_l2if_data_mux_sel_en_din, width: 2
  wire :ff_l2if_data_mux_sel_en_q, width: 2
  wire :l2_read_data_p3_q, width: 128
  wire :l2_read_ecc_p3_q, width: 28
  wire :l2_mecc_secc_din, width: 3
  wire :l2_mecc_secc_q, width: 3
  wire :l2_mecc00_din
  wire :l2_mecc00_en
  wire :l2_mecc00_q
  wire :l2_mecc01_din
  wire :l2_mecc01_en
  wire :l2_mecc01_q
  wire :l2_mecc02_din
  wire :l2_mecc02_en
  wire :l2_mecc02_q
  wire :l2_mecc03_din
  wire :l2_mecc03_en
  wire :l2_mecc03_q
  wire :l2_mecc10_din
  wire :l2_mecc10_en
  wire :l2_mecc10_q
  wire :l2_mecc11_din
  wire :l2_mecc11_en
  wire :l2_mecc11_q
  wire :l2_mecc12_din
  wire :l2_mecc12_en
  wire :l2_mecc12_q
  wire :l2_mecc13_din
  wire :l2_mecc13_en
  wire :l2_mecc13_q
  wire :l2_mecc20_din
  wire :l2_mecc20_en
  wire :l2_mecc20_q
  wire :l2_mecc21_din
  wire :l2_mecc21_en
  wire :l2_mecc21_q
  wire :l2_mecc22_din
  wire :l2_mecc22_en
  wire :l2_mecc22_q
  wire :l2_mecc23_din
  wire :l2_mecc23_en
  wire :l2_mecc23_q
  wire :l2_mecc30_din
  wire :l2_mecc30_en
  wire :l2_mecc30_q
  wire :l2_mecc31_din
  wire :l2_mecc31_en
  wire :l2_mecc31_q
  wire :l2_mecc32_din
  wire :l2_mecc32_en
  wire :l2_mecc32_q
  wire :l2_mecc33_din
  wire :l2_mecc33_en
  wire :l2_mecc33_q
  wire :l2_mecc40_din
  wire :l2_mecc40_en
  wire :l2_mecc40_q
  wire :l2_mecc41_din
  wire :l2_mecc41_en
  wire :l2_mecc41_q
  wire :l2_mecc42_din
  wire :l2_mecc42_en
  wire :l2_mecc42_q
  wire :l2_mecc43_din
  wire :l2_mecc43_en
  wire :l2_mecc43_q
  wire :l2_mecc50_din
  wire :l2_mecc50_en
  wire :l2_mecc50_q
  wire :l2_mecc51_din
  wire :l2_mecc51_en
  wire :l2_mecc51_q
  wire :l2_mecc52_din
  wire :l2_mecc52_en
  wire :l2_mecc52_q
  wire :l2_mecc53_din
  wire :l2_mecc53_en
  wire :l2_mecc53_q
  wire :l2_mecc60_din
  wire :l2_mecc60_en
  wire :l2_mecc60_q
  wire :l2_mecc61_din
  wire :l2_mecc61_en
  wire :l2_mecc61_q
  wire :l2_mecc62_din
  wire :l2_mecc62_en
  wire :l2_mecc62_q
  wire :l2_mecc63_din
  wire :l2_mecc63_en
  wire :l2_mecc63_q
  wire :l2_mecc70_din
  wire :l2_mecc70_en
  wire :l2_mecc70_q
  wire :l2_mecc71_din
  wire :l2_mecc71_en
  wire :l2_mecc71_q
  wire :l2_mecc72_din
  wire :l2_mecc72_en
  wire :l2_mecc72_q
  wire :l2_mecc73_din
  wire :l2_mecc73_en
  wire :l2_mecc73_q
  wire :ff_data_cnt_d1_din, width: 6
  wire :ff_data_cnt_d1_q, width: 6
  wire :ff_err_sts_bit40_din
  wire :ff_err_sts_bit40_q
  wire :ff_err_sts_bit39_din
  wire :ff_err_sts_bit39_q
  wire :ff_err_sts_bit37_din
  wire :ff_err_sts_bit37_q
  wire :ff_err_sts_bit36_din
  wire :ff_err_sts_bit36_q
  wire :ff_err_sts_bit33_din
  wire :ff_err_sts_bit33_q
  wire :ff_err_sts_bit32_din
  wire :ff_err_sts_bit32_q
  wire :ff_err_sts_bit31_din
  wire :ff_err_sts_bit31_q
  wire :ff_ecc_d2_q, width: 32
  wire :ff_ecc_d3_q, width: 32
  wire :ff_err_syn_din, width: 16
  wire :ff_err_syn_q, width: 16
  wire :ff_err_addr_reg_q, width: 36
  wire :l2if_l2_ecc_lo_6_0, width: 7
  wire :l2if_l2_ecc_lo_13_7, width: 7
  wire :l2if_l2_ecc_lo_20_14, width: 7
  wire :l2if_l2_ecc_lo_27_21, width: 7
  wire :l2if_l2_ecc_hi_6_0, width: 7
  wire :l2if_l2_ecc_hi_13_7, width: 7
  wire :l2if_l2_ecc_hi_20_14, width: 7
  wire :l2if_l2_ecc_hi_27_21, width: 7
  wire :l2if_mecc0_en_0_0
  wire :l2if_mecc0_en_1_1
  wire :l2if_mecc0_en_2_2
  wire :l2if_mecc0_en_3_3
  wire :l2if_data_mecc0_in_0_0
  wire :l2if_data_mecc0_in_1_1
  wire :l2if_data_mecc0_in_2_2
  wire :l2if_data_mecc0_in_3_3
  wire :l2if_mecc1_en_0_0
  wire :l2if_mecc1_en_1_1
  wire :l2if_mecc1_en_2_2
  wire :l2if_mecc1_en_3_3
  wire :l2if_data_mecc1_in_0_0
  wire :l2if_data_mecc1_in_1_1
  wire :l2if_data_mecc1_in_2_2
  wire :l2if_data_mecc1_in_3_3
  wire :l2if_mecc2_en_0_0
  wire :l2if_mecc2_en_1_1
  wire :l2if_mecc2_en_2_2
  wire :l2if_mecc2_en_3_3
  wire :l2if_data_mecc2_in_0_0
  wire :l2if_data_mecc2_in_1_1
  wire :l2if_data_mecc2_in_2_2
  wire :l2if_data_mecc2_in_3_3
  wire :l2if_mecc3_en_0_0
  wire :l2if_mecc3_en_1_1
  wire :l2if_mecc3_en_2_2
  wire :l2if_mecc3_en_3_3
  wire :l2if_data_mecc3_in_0_0
  wire :l2if_data_mecc3_in_1_1
  wire :l2if_data_mecc3_in_2_2
  wire :l2if_data_mecc3_in_3_3
  wire :l2if_mecc4_en_0_0
  wire :l2if_mecc4_en_1_1
  wire :l2if_mecc4_en_2_2
  wire :l2if_mecc4_en_3_3
  wire :l2if_data_mecc4_in_0_0
  wire :l2if_data_mecc4_in_1_1
  wire :l2if_data_mecc4_in_2_2
  wire :l2if_data_mecc4_in_3_3
  wire :l2if_mecc5_en_0_0
  wire :l2if_mecc5_en_1_1
  wire :l2if_mecc5_en_2_2
  wire :l2if_mecc5_en_3_3
  wire :l2if_data_mecc5_in_0_0
  wire :l2if_data_mecc5_in_1_1
  wire :l2if_data_mecc5_in_2_2
  wire :l2if_data_mecc5_in_3_3
  wire :l2if_mecc6_en_0_0
  wire :l2if_mecc6_en_1_1
  wire :l2if_mecc6_en_2_2
  wire :l2if_mecc6_en_3_3
  wire :l2if_data_mecc6_in_0_0
  wire :l2if_data_mecc6_in_1_1
  wire :l2if_data_mecc6_in_2_2
  wire :l2if_data_mecc6_in_3_3
  wire :l2if_mecc7_en_0_0
  wire :l2if_mecc7_en_1_1
  wire :l2if_mecc7_en_2_2
  wire :l2if_mecc7_en_3_3
  wire :l2if_data_mecc7_in_0_0
  wire :l2if_data_mecc7_in_1_1
  wire :l2if_data_mecc7_in_2_2
  wire :l2if_data_mecc7_in_3_3
  wire :l2if_err_sts_reg_in_15_0, width: 16
  wire :l2if_err_sts_reg_in_16_16
  wire :l2if_err_sts_reg_in_17_17
  wire :l2if_err_sts_reg_in_18_18
  wire :l2if_err_sts_reg_in_19_19
  wire :l2if_err_sts_reg_in_20_20
  wire :l2if_err_sts_reg_in_21_21
  wire :l2if_err_sts_reg_in_22_22

  instance :ff_dram_sync_pulses, DffNs24, SIZE: 2
  port :ff_dram_sync_pulses_din => [:ff_dram_sync_pulses, :din]
  port :clk => [:ff_dram_sync_pulses, :clk]
  port [:ff_dram_sync_pulses, :q] => :ff_dram_sync_pulses_q

  instance :ff_jbus_sync_pulses, DffNs24, SIZE: 2
  port :ff_jbus_sync_pulses_din => [:ff_jbus_sync_pulses, :din]
  port :clk => [:ff_jbus_sync_pulses, :clk]
  port [:ff_jbus_sync_pulses, :q] => :ff_jbus_sync_pulses_q

  instance :ff_dram_sync_pulses_d1, DffNs24, SIZE: 2
  port :ff_dram_sync_pulses_d1_din => [:ff_dram_sync_pulses_d1, :din]
  port :clk => [:ff_dram_sync_pulses_d1, :clk]
  port [:ff_dram_sync_pulses_d1, :q] => :ff_dram_sync_pulses_d1_q

  instance :ff_ch0_syn_loc, DffrlNs425, SIZE: 52
  port :ff_ch0_syn_loc_din => [:ff_ch0_syn_loc, :din]
  port :clk => [:ff_ch0_syn_loc, :clk]
  port :rst_l => [:ff_ch0_syn_loc, :rst_l]
  port [:ff_ch0_syn_loc, :q] => :ff_ch0_syn_loc_q

  instance :ff_ch0_dp_data_valid, DffNs24, SIZE: 2
  port :ff_ch0_dp_data_valid_din => [:ff_ch0_dp_data_valid, :din]
  port :clk => [:ff_ch0_dp_data_valid, :clk]
  port [:ff_ch0_dp_data_valid, :q] => :ff_ch0_dp_data_valid_q

  instance :l2wrreqflop_cpu, DffrleNs28, SIZE: 1
  port :sctag_dram_wr_req => [:l2wrreqflop_cpu, :din]
  port :l2if_wr_req_flop_reset => [:l2wrreqflop_cpu, :rst_l]
  port :sctag_dram_wr_req => [:l2wrreqflop_cpu, :en]
  port :clk => [:l2wrreqflop_cpu, :clk]
  port [:l2wrreqflop_cpu, :q] => :l2if_wr_req_cpu

  instance :l2rdreqflop_cpu, DffrleNs28, SIZE: 1
  port :sctag_dram_rd_req => [:l2rdreqflop_cpu, :din]
  port :l2if_rd_req_flop_reset => [:l2rdreqflop_cpu, :rst_l]
  port :sctag_dram_rd_req => [:l2rdreqflop_cpu, :en]
  port :clk => [:l2rdreqflop_cpu, :clk]
  port [:l2rdreqflop_cpu, :q] => :l2if_dram_rd_req

  instance :l2id_rd_dummy_req, DffrleNs28, SIZE: 1
  port :sctag_dram_rd_dummy_req => [:l2id_rd_dummy_req, :din]
  port :l2if_rd_dummy_req_flop_reset => [:l2id_rd_dummy_req, :rst_l]
  port :sctag_dram_rd_req => [:l2id_rd_dummy_req, :en]
  port :clk => [:l2id_rd_dummy_req, :clk]
  port [:l2id_rd_dummy_req, :q] => :l2if_rd_dummy_req_p1

  instance :l2addr_rdflop0, DffeNs426, SIZE: 36
  port :l2addr_rdflop0_din => [:l2addr_rdflop0, :din]
  port :sctag_dram_rd_req => [:l2addr_rdflop0, :en]
  port :clk => [:l2addr_rdflop0, :clk]
  port [:l2addr_rdflop0, :q] => :l2addr_rdflop0_q

  instance :flop_other_channel_disabled, DffNs, SIZE: 1
  port :other_channel_disabled => [:flop_other_channel_disabled, :din]
  port :clk => [:flop_other_channel_disabled, :clk]
  port [:flop_other_channel_disabled, :q] => :l2if_other_channel_disabled

  instance :flop_two_channel_mode, DffNs, SIZE: 1
  port :l2if_two_channel_mode => [:flop_two_channel_mode, :din]
  port :clk => [:flop_two_channel_mode, :clk]
  port [:flop_two_channel_mode, :q] => :two_channel_mode

  instance :dram_rd_addr_gen_hi, DramAddrGen
  port [:dram_rd_addr_gen_hi, :addr_err] => :dram_rd_addr_gen_hi_addr_err
  port [:dram_rd_addr_gen_hi, :rank_adr] => :dram_rd_addr_gen_hi_rank_adr
  port [:dram_rd_addr_gen_hi, :stack_adr] => :dram_rd_addr_gen_hi_stack_adr
  port [:dram_rd_addr_gen_hi, :bank_adr] => :dram_rd_addr_gen_hi_bank_adr
  port [:dram_rd_addr_gen_hi, :ras_adr] => :dram_rd_addr_gen_hi_ras_adr
  port [:dram_rd_addr_gen_hi, :cas_adr] => :dram_rd_addr_gen_hi_cas_adr
  port [:dram_rd_addr_gen_hi, :addr_parity] => :dram_rd_addr_gen_hi_addr_parity
  port :l2if_rd_addr_p1 => [:dram_rd_addr_gen_hi, :addr_in]
  port :l2if_config_reg => [:dram_rd_addr_gen_hi, :config_reg]
  port :two_channel_mode => [:dram_rd_addr_gen_hi, :two_channel_mode]
  port :rank1_present => [:dram_rd_addr_gen_hi, :rank1_present]
  port :l2if_eight_bank_mode => [:dram_rd_addr_gen_hi, :eight_bank_mode]

  instance :dram_rd_addr_gen_lo, DramAddrGenLo
  port [:dram_rd_addr_gen_lo, :addr_err] => :dram_rd_addr_gen_lo_addr_err
  port [:dram_rd_addr_gen_lo, :rank_adr] => :dram_rd_addr_gen_lo_rank_adr
  port [:dram_rd_addr_gen_lo, :stack_adr] => :dram_rd_addr_gen_lo_stack_adr
  port [:dram_rd_addr_gen_lo, :bank_adr] => :dram_rd_addr_gen_lo_bank_adr
  port [:dram_rd_addr_gen_lo, :ras_adr] => :dram_rd_addr_gen_lo_ras_adr
  port [:dram_rd_addr_gen_lo, :cas_adr] => :dram_rd_addr_gen_lo_cas_adr
  port [:dram_rd_addr_gen_lo, :addr_parity] => :dram_rd_addr_gen_lo_addr_parity
  port :l2if_rd_addr_p1 => [:dram_rd_addr_gen_lo, :addr_in]
  port :l2if_config_reg => [:dram_rd_addr_gen_lo, :config_reg]
  port :rank1_present => [:dram_rd_addr_gen_lo, :rank1_present]
  port :two_channel_mode => [:dram_rd_addr_gen_lo, :two_channel_mode]
  port :l2if_eight_bank_mode => [:dram_rd_addr_gen_lo, :eight_bank_mode]

  instance :l2id_rdflop0, DffeNs26, SIZE: 3
  port :sctag_dram_rd_req_id => [:l2id_rdflop0, :din]
  port :sctag_dram_rd_req => [:l2id_rdflop0, :en]
  port :clk => [:l2id_rdflop0, :clk]
  port [:l2id_rdflop0, :q] => :l2id_rdflop0_q

  instance :l2addr_wrflop0, DffeNs427, SIZE: 34
  port :l2addr_wrflop0_din => [:l2addr_wrflop0, :din]
  port :sctag_dram_wr_req => [:l2addr_wrflop0, :en]
  port :clk => [:l2addr_wrflop0, :clk]
  port [:l2addr_wrflop0, :q] => :l2addr_wrflop0_q

  instance :dram_wr_addr_gen_hi, DramAddrGen
  port [:dram_wr_addr_gen_hi, :addr_err] => :dram_wr_addr_gen_hi_addr_err
  port [:dram_wr_addr_gen_hi, :rank_adr] => :dram_wr_addr_gen_hi_rank_adr
  port [:dram_wr_addr_gen_hi, :stack_adr] => :dram_wr_addr_gen_hi_stack_adr
  port [:dram_wr_addr_gen_hi, :bank_adr] => :dram_wr_addr_gen_hi_bank_adr
  port [:dram_wr_addr_gen_hi, :ras_adr] => :dram_wr_addr_gen_hi_ras_adr
  port [:dram_wr_addr_gen_hi, :cas_adr] => :dram_wr_addr_gen_hi_cas_adr
  port [:dram_wr_addr_gen_hi, :addr_parity] => :dram_wr_addr_gen_hi_addr_parity
  port :dram_wr_addr_gen_hi_addr_in => [:dram_wr_addr_gen_hi, :addr_in]
  port :l2if_config_reg => [:dram_wr_addr_gen_hi, :config_reg]
  port :two_channel_mode => [:dram_wr_addr_gen_hi, :two_channel_mode]
  port :rank1_present => [:dram_wr_addr_gen_hi, :rank1_present]
  port :l2if_eight_bank_mode => [:dram_wr_addr_gen_hi, :eight_bank_mode]

  instance :dram_wr_addr_gen_lo, DramAddrGenLo
  port [:dram_wr_addr_gen_lo, :addr_err] => :dram_wr_addr_gen_lo_addr_err
  port [:dram_wr_addr_gen_lo, :rank_adr] => :dram_wr_addr_gen_lo_rank_adr
  port [:dram_wr_addr_gen_lo, :stack_adr] => :dram_wr_addr_gen_lo_stack_adr
  port [:dram_wr_addr_gen_lo, :bank_adr] => :dram_wr_addr_gen_lo_bank_adr
  port [:dram_wr_addr_gen_lo, :ras_adr] => :dram_wr_addr_gen_lo_ras_adr
  port [:dram_wr_addr_gen_lo, :cas_adr] => :dram_wr_addr_gen_lo_cas_adr
  port [:dram_wr_addr_gen_lo, :addr_parity] => :dram_wr_addr_gen_lo_addr_parity
  port :dram_wr_addr_gen_lo_addr_in => [:dram_wr_addr_gen_lo, :addr_in]
  port :l2if_config_reg => [:dram_wr_addr_gen_lo, :config_reg]
  port :rank1_present => [:dram_wr_addr_gen_lo, :rank1_present]
  port :two_channel_mode => [:dram_wr_addr_gen_lo, :two_channel_mode]
  port :l2if_eight_bank_mode => [:dram_wr_addr_gen_lo, :eight_bank_mode]

  instance :l2addr_wr_en_d1, DffrlNs20, SIZE: 1
  port :sctag_dram_wr_req => [:l2addr_wr_en_d1, :din]
  port :clk => [:l2addr_wr_en_d1, :clk]
  port :rst_l => [:l2addr_wr_en_d1, :rst_l]
  port [:l2addr_wr_en_d1, :q] => :l2if_wr_en0_d1

  instance :l2addr_wr_pa_err, DffrleNs28, SIZE: 1
  port :l2if_wr_addr_err_in => [:l2addr_wr_pa_err, :din]
  port :rst_l => [:l2addr_wr_pa_err, :rst_l]
  port :l2if_wr_en0_d1 => [:l2addr_wr_pa_err, :en]
  port :clk => [:l2addr_wr_pa_err, :clk]
  port [:l2addr_wr_pa_err, :q] => :l2if_wr_addr_err

  instance :l2wrreqflop_dram, DffeNs12, SIZE: 2
  port :l2wrreqflop_dram_din => [:l2wrreqflop_dram, :din]
  port :l2if_dram_tx_sync => [:l2wrreqflop_dram, :en]
  port :clk => [:l2wrreqflop_dram, :clk]
  port [:l2wrreqflop_dram, :q] => :l2wrreqflop_dram_q

  instance :ff_err_sts_reg, DffeNs428, SIZE: 23
  port :err_sts_reg => [:ff_err_sts_reg, :din]
  port :l2if_dram_tx_sync => [:ff_err_sts_reg, :en]
  port :clk => [:ff_err_sts_reg, :clk]
  port [:ff_err_sts_reg, :q] => :ff_err_sts_reg_q

  instance :err_addr, DffeNs426, SIZE: 36
  port :err_addr_reg => [:err_addr, :din]
  port :l2if_dram_tx_sync => [:err_addr, :en]
  port :clk => [:err_addr, :clk]
  port [:err_addr, :q] => :err_addr_q

  instance :scrb_data, DffeNs429, SIZE: 256
  port :scrb_data_din => [:scrb_data, :din]
  port :l2if_dram_tx_sync => [:scrb_data, :en]
  port :clk => [:scrb_data, :clk]
  port [:scrb_data, :q] => :scrb_data_q

  instance :scrb_ecc, DffeNs427, SIZE: 34
  port :scrb_ecc_din => [:scrb_ecc, :din]
  port :l2if_dram_tx_sync => [:scrb_ecc, :en]
  port :clk => [:scrb_ecc, :clk]
  port [:scrb_ecc, :q] => :scrb_ecc_q

  instance :scrb_val, DffeNs12, SIZE: 2
  port :scrb_val_din => [:scrb_val, :din]
  port :l2if_dram_tx_sync => [:scrb_val, :en]
  port :clk => [:scrb_val, :clk]
  port [:scrb_val, :q] => :scrb_val_q

  instance :rd_addr, DffeNs426, SIZE: 36
  port :l2if_split_rd_addr => [:rd_addr, :din]
  port :l2if_dram_tx_sync => [:rd_addr, :en]
  port :clk => [:rd_addr, :clk]
  port [:rd_addr, :q] => :rd_addr_q

  instance :rd_id, DffeNs26, SIZE: 3
  port :l2if_rd_id_p1 => [:rd_id, :din]
  port :l2if_dram_tx_sync => [:rd_id, :en]
  port :clk => [:rd_id, :clk]
  port [:rd_id, :q] => :rd_id_q

  instance :wr_addr, DffeNs426, SIZE: 36
  port :l2if_split_wr_addr => [:wr_addr, :din]
  port :l2if_dram_tx_sync => [:wr_addr, :en]
  port :clk => [:wr_addr, :clk]
  port [:wr_addr, :q] => :wr_addr_q

  instance :ff_wr_addr, DffeNs26, SIZE: 3
  port :ff_wr_addr_din => [:ff_wr_addr, :din]
  port :l2if_dram_tx_sync => [:ff_wr_addr, :en]
  port :clk => [:ff_wr_addr, :clk]
  port [:ff_wr_addr, :q] => :ff_wr_addr_q

  instance :ff_l2_poison0_3, DffeNs430, SIZE: 16
  port :ff_l2_poison0_3_din => [:ff_l2_poison0_3, :din]
  port :l2if_dram_tx_sync => [:ff_l2_poison0_3, :en]
  port :clk => [:ff_l2_poison0_3, :clk]
  port [:ff_l2_poison0_3, :q] => :ff_l2_poison0_3_q

  instance :ff_l2_poison4_7, DffeNs430, SIZE: 16
  port :ff_l2_poison4_7_din => [:ff_l2_poison4_7, :din]
  port :l2if_dram_tx_sync => [:ff_l2_poison4_7, :en]
  port :clk => [:ff_l2_poison4_7, :clk]
  port [:ff_l2_poison4_7, :q] => :ff_l2_poison4_7_q

  instance :ff_ecc_loc_reg, DffeNs426, SIZE: 36
  port :l2if_secc_loc => [:ff_ecc_loc_reg, :din]
  port :l2if_dram_tx_sync => [:ff_ecc_loc_reg, :en]
  port :clk => [:ff_ecc_loc_reg, :clk]
  port [:ff_ecc_loc_reg, :q] => :ff_ecc_loc_reg_q

  instance :ff_err_cnt_reg, DffeNs431, SIZE: 18
  port :ff_err_cnt_reg_din => [:ff_err_cnt_reg, :din]
  port :l2if_dram_tx_sync => [:ff_err_cnt_reg, :en]
  port :clk => [:ff_err_cnt_reg, :clk]
  port [:ff_err_cnt_reg, :q] => :ff_err_cnt_reg_q

  instance :l2if_ucb_rd_wr_vld, DffeNs12, SIZE: 2
  port :l2if_ucb_rd_wr_vld_din => [:l2if_ucb_rd_wr_vld, :din]
  port :l2if_dram_tx_sync => [:l2if_ucb_rd_wr_vld, :en]
  port :clk => [:l2if_ucb_rd_wr_vld, :clk]
  port [:l2if_ucb_rd_wr_vld, :q] => :l2if_ucb_rd_wr_vld_q

  instance :l2if_ucb_addr_in, DffeNs11, SIZE: 32
  port :l2if_ucb_addr_cpu => [:l2if_ucb_addr_in, :din]
  port :l2if_dram_tx_sync => [:l2if_ucb_addr_in, :en]
  port :clk => [:l2if_ucb_addr_in, :clk]
  port [:l2if_ucb_addr_in, :q] => :l2if_ucb_addr_in_q

  instance :l2if_ucb_data_in, DffeNs57, SIZE: 64
  port :l2if_ucb_data_cpu => [:l2if_ucb_data_in, :din]
  port :l2if_dram_tx_sync => [:l2if_ucb_data_in, :en]
  port :clk => [:l2if_ucb_data_in, :clk]
  port [:l2if_ucb_data_in, :q] => :l2if_ucb_data_in_q

  instance :ff_test_signals, DffeNs22, SIZE: 1
  port :l2if_selfrsh => [:ff_test_signals, :din]
  port :l2if_dram_tx_sync => [:ff_test_signals, :en]
  port :clk => [:ff_test_signals, :clk]
  port [:ff_test_signals, :q] => :ff_test_signals_q

  instance :ff_ucb_test_signals, DffeNs22, SIZE: 1
  port :ucb_l2if_selfrsh => [:ff_ucb_test_signals, :din]
  port :l2if_jbus_rx_sync => [:ff_ucb_test_signals, :en]
  port :clk => [:ff_ucb_test_signals, :clk]
  port [:ff_ucb_test_signals, :q] => :ff_ucb_test_signals_q

  instance :ucb_rd_wr_vld, DffeNs12, SIZE: 2
  port :ucb_rd_wr_vld_din => [:ucb_rd_wr_vld, :din]
  port :l2if_jbus_rx_sync => [:ucb_rd_wr_vld, :en]
  port :clk => [:ucb_rd_wr_vld, :clk]
  port [:ucb_rd_wr_vld, :q] => :ucb_rd_wr_vld_q

  instance :ucb_addr_in, DffeNs11, SIZE: 32
  port :ucb_dram_addr => [:ucb_addr_in, :din]
  port :l2if_jbus_rx_sync => [:ucb_addr_in, :en]
  port :clk => [:ucb_addr_in, :clk]
  port [:ucb_addr_in, :q] => :ucb_addr_in_q

  instance :ucb_data_in, DffeNs57, SIZE: 64
  port :ucb_dram_data => [:ucb_data_in, :din]
  port :l2if_jbus_rx_sync => [:ucb_data_in, :en]
  port :clk => [:ucb_data_in, :clk]
  port [:ucb_data_in, :q] => :ucb_data_in_q

  instance :l2if_wr_vld, DffrleNs28, SIZE: 1
  port :l2if_ucb_wr_req_vld => [:l2if_wr_vld, :din]
  port :l2if_ucb_wr_req_rst_l => [:l2if_wr_vld, :rst_l]
  port :l2if_ucb_wr_req_vld_en => [:l2if_wr_vld, :en]
  port :clk => [:l2if_wr_vld, :clk]
  port [:l2if_wr_vld, :q] => :l2if_ucb_wr_req_vld_cpu

  instance :l2if_rd_vld, DffrleNs28, SIZE: 1
  port :l2if_ucb_rd_req_vld => [:l2if_rd_vld, :din]
  port :l2if_ucb_rd_req_rst_l => [:l2if_rd_vld, :rst_l]
  port :l2if_ucb_rd_req_vld_en => [:l2if_rd_vld, :en]
  port :clk => [:l2if_rd_vld, :clk]
  port [:l2if_rd_vld, :q] => :l2if_ucb_rd_req_vld_cpu

  instance :ff_l2if_ucb_addr_cpu, DffeNs11, SIZE: 32
  port :l2if_ucb_addr => [:ff_l2if_ucb_addr_cpu, :din]
  port :l2if_ucb_addr_en => [:ff_l2if_ucb_addr_cpu, :en]
  port :clk => [:ff_l2if_ucb_addr_cpu, :clk]
  port [:ff_l2if_ucb_addr_cpu, :q] => :ff_l2if_ucb_addr_cpu_q

  instance :ff_l2if_ucb_data_cpu, DffeNs57, SIZE: 64
  port :l2if_ucb_data => [:ff_l2if_ucb_data_cpu, :din]
  port :l2if_ucb_wr_req_vld => [:ff_l2if_ucb_data_cpu, :en]
  port :clk => [:ff_l2if_ucb_data_cpu, :clk]
  port [:ff_l2if_ucb_data_cpu, :q] => :ff_l2if_ucb_data_cpu_q

  instance :bank_bits_sel, DffeNs22, SIZE: 1
  port :que_addr_bank_low_sel => [:bank_bits_sel, :din]
  port :l2if_dram_rx_sync => [:bank_bits_sel, :en]
  port :clk => [:bank_bits_sel, :clk]
  port [:bank_bits_sel, :q] => :l2if_addr_bank_low_sel

  instance :ch_disabled, DffeNs22, SIZE: 1
  port :que_channel_disabled => [:ch_disabled, :din]
  port :l2if_dram_rx_sync => [:ch_disabled, :en]
  port :clk => [:ch_disabled, :clk]
  port [:ch_disabled, :q] => :l2if_channel_disabled

  instance :eight_bank_mode, DffeNs22, SIZE: 1
  port :que_eight_bank_mode => [:eight_bank_mode, :din]
  port :l2if_dram_rx_sync => [:eight_bank_mode, :en]
  port :clk => [:eight_bank_mode, :clk]
  port [:eight_bank_mode, :q] => :l2if_eight_bank_mode

  instance :fail_over_mode, DffeNs22, SIZE: 1
  port :dram_fail_over_mode => [:fail_over_mode, :din]
  port :l2if_dram_rx_sync => [:fail_over_mode, :en]
  port :clk => [:fail_over_mode, :clk]
  port [:fail_over_mode, :q] => :l2if_dram_fail_over_mode

  instance :scrb_addr, DffeNs432, SIZE: 33
  port :que_scrb_addr => [:scrb_addr, :din]
  port :l2if_dram_rx_sync => [:scrb_addr, :en]
  port :clk => [:scrb_addr, :clk]
  port [:scrb_addr, :q] => :scrb_addr_q

  instance :ff_que_val, DffeNs433, SIZE: 17
  port :ff_que_val_din => [:ff_que_val, :din]
  port :l2if_dram_rx_sync => [:ff_que_val, :en]
  port :clk => [:ff_que_val, :clk]
  port [:ff_que_val, :q] => :ff_que_val_q

  instance :l2_read_info, DffrleNs206, SIZE: 12
  port :l2_read_info_din => [:l2_read_info, :din]
  port :rst_l => [:l2_read_info, :rst_l]
  port :l2if_dram_rx_sync => [:l2_read_info, :en]
  port :clk => [:l2_read_info, :clk]
  port [:l2_read_info, :q] => :l2_read_info_q

  instance :l2_read_data, DffeNs434, SIZE: 288
  port :l2_read_data_din => [:l2_read_data, :din]
  port :l2if_dram_rx_sync => [:l2_read_data, :en]
  port :clk => [:l2_read_data, :clk]
  port [:l2_read_data, :q] => :l2_read_data_q

  instance :wr_entry_free, DffeNs29, SIZE: 4
  port :que_wr_entry_free => [:wr_entry_free, :din]
  port :l2if_dram_rx_sync => [:wr_entry_free, :en]
  port :clk => [:wr_entry_free, :clk]
  port [:wr_entry_free, :q] => :wr_entry_free_q

  instance :ff_config, DffeNs241, SIZE: 10
  port :ff_config_din => [:ff_config, :din]
  port :l2if_dram_rx_sync => [:ff_config, :en]
  port :clk => [:ff_config, :clk]
  port [:ff_config, :q] => :ff_config_q

  instance :l2if_ucb_ack_nack, DffeNs12, SIZE: 2
  port :l2if_ucb_ack_nack_din => [:l2if_ucb_ack_nack, :din]
  port :l2if_dram_rx_sync => [:l2if_ucb_ack_nack, :en]
  port :clk => [:l2if_ucb_ack_nack, :clk]
  port [:l2if_ucb_ack_nack, :q] => :l2if_ucb_ack_nack_q

  instance :l2if_ucb_data_out, DffeNs57, SIZE: 64
  port :que_l2if_data => [:l2if_ucb_data_out, :din]
  port :l2if_dram_rx_sync => [:l2if_ucb_data_out, :en]
  port :clk => [:l2if_ucb_data_out, :clk]
  port [:l2if_ucb_data_out, :q] => :l2if_ucb_data_out_q

  instance :ucb_ack, DffrleNs28, SIZE: 1
  port :l2if_ucb_ack_vld => [:ucb_ack, :din]
  port :l2if_ucb_ack_rst_l => [:ucb_ack, :rst_l]
  port :l2if_ucb_ack_en => [:ucb_ack, :en]
  port :clk => [:ucb_ack, :clk]
  port [:ucb_ack, :q] => :l2if_ucb_ack_vld_cpu

  instance :ucb_nack, DffrleNs28, SIZE: 1
  port :l2if_ucb_nack_vld => [:ucb_nack, :din]
  port :l2if_ucb_nack_rst_l => [:ucb_nack, :rst_l]
  port :l2if_ucb_nack_en => [:ucb_nack, :en]
  port :clk => [:ucb_nack, :clk]
  port [:ucb_nack, :q] => :l2if_ucb_nack_vld_cpu

  instance :ucb_data_cpu, DffeNs57, SIZE: 64
  port :l2if_ucb_que_data => [:ucb_data_cpu, :din]
  port :l2if_ucb_ack_en => [:ucb_data_cpu, :en]
  port :clk => [:ucb_data_cpu, :clk]
  port [:ucb_data_cpu, :q] => :ucb_data_cpu_q

  instance :ff_dgb_trig, DffrleNs28, SIZE: 1
  port :l2if_secc_trig => [:ff_dgb_trig, :din]
  port :l2if_secc_trig_rst_l => [:ff_dgb_trig, :rst_l]
  port :l2if_secc_trig => [:ff_dgb_trig, :en]
  port :clk => [:ff_dgb_trig, :clk]
  port [:ff_dgb_trig, :q] => :l2if_trig

  instance :ucb_ack_nack, DffeNs12, SIZE: 2
  port :ucb_ack_nack_din => [:ucb_ack_nack, :din]
  port :l2if_jbus_tx_sync => [:ucb_ack_nack, :en]
  port :clk => [:ucb_ack_nack, :clk]
  port [:ucb_ack_nack, :q] => :ucb_ack_nack_q

  instance :ucb_data_out, DffeNs57, SIZE: 64
  port :l2if_ucb_que_data_cpu => [:ucb_data_out, :din]
  port :l2if_jbus_tx_sync => [:ucb_data_out, :en]
  port :clk => [:ucb_data_out, :clk]
  port [:ucb_data_out, :q] => :ucb_data_out_q

  instance :ff_err_intr, DffeNs22, SIZE: 1
  port :l2if_secc_cnt_intr => [:ff_err_intr, :din]
  port :l2if_jbus_tx_sync => [:ff_err_intr, :en]
  port :clk => [:ff_err_intr, :clk]
  port [:ff_err_intr, :q] => :l2if_err_intr

  instance :dbg_trig, DffeNs22, SIZE: 1
  port :l2if_trig => [:dbg_trig, :din]
  port :l2if_jbus_tx_sync => [:dbg_trig, :en]
  port :clk => [:dbg_trig, :clk]
  port [:dbg_trig, :q] => :l2if_ucb_trig

  instance :ff_rd_ack0, DffrlNs20, SIZE: 1
  port :l2if_rd_ack => [:ff_rd_ack0, :din]
  port :clk => [:ff_rd_ack0, :clk]
  port :rst_l => [:ff_rd_ack0, :rst_l]
  port [:ff_rd_ack0, :q] => :dram_sctag_rd_ack

  instance :ff_wr_ack, DffrlNs20, SIZE: 1
  port :l2if_wr_ack => [:ff_wr_ack, :din]
  port :clk => [:ff_wr_ack, :clk]
  port :rst_l => [:ff_wr_ack, :rst_l]
  port [:ff_wr_ack, :q] => :dram_sctag_wr_ack

  instance :l2dataflop0, DffNs13, SIZE: 64
  port :sctag_dram_wr_data => [:l2dataflop0, :din]
  port :clk => [:l2dataflop0, :clk]
  port [:l2dataflop0, :q] => :l2dataflop0_q

  instance :l2datavldflop, DffrlNs236, SIZE: 2
  port :l2datavldflop_din => [:l2datavldflop, :din]
  port :clk => [:l2datavldflop, :clk]
  port :rst_l => [:l2datavldflop, :rst_l]
  port [:l2datavldflop, :q] => :l2datavldflop_q

  instance :ff_data_vld, DffrlNs20, SIZE: 1
  port :l2if_b0_data_vld => [:ff_data_vld, :din]
  port :clk => [:ff_data_vld, :clk]
  port :rst_l => [:ff_data_vld, :rst_l]
  port [:ff_data_vld, :q] => :l2if_b0_data_vld_d1

  instance :ff_b0_data_addr, DffrlNs234, SIZE: 6
  port :l2if_wr_b0_data_addr_in => [:ff_b0_data_addr, :din]
  port :clk => [:ff_b0_data_addr, :clk]
  port :rst_l => [:ff_b0_data_addr, :rst_l]
  port [:ff_b0_data_addr, :q] => :ff_b0_data_addr_q

  instance :ff_wr_ent0, DffrleNs28, SIZE: 1
  port :l2if_wr_entry0_in => [:ff_wr_ent0, :din]
  port :rst_l => [:ff_wr_ent0, :rst_l]
  port :l2if_wr_entry0_en => [:ff_wr_ent0, :en]
  port :clk => [:ff_wr_ent0, :clk]
  port [:ff_wr_ent0, :q] => :l2if_wr_entry0

  instance :ff_wr_ent1, DffrleNs28, SIZE: 1
  port :l2if_wr_entry1_in => [:ff_wr_ent1, :din]
  port :rst_l => [:ff_wr_ent1, :rst_l]
  port :l2if_wr_entry1_en => [:ff_wr_ent1, :en]
  port :clk => [:ff_wr_ent1, :clk]
  port [:ff_wr_ent1, :q] => :l2if_wr_entry1

  instance :ff_wr_ent2, DffrleNs28, SIZE: 1
  port :l2if_wr_entry2_in => [:ff_wr_ent2, :din]
  port :rst_l => [:ff_wr_ent2, :rst_l]
  port :l2if_wr_entry2_en => [:ff_wr_ent2, :en]
  port :clk => [:ff_wr_ent2, :clk]
  port [:ff_wr_ent2, :q] => :l2if_wr_entry2

  instance :ff_wr_ent3, DffrleNs28, SIZE: 1
  port :l2if_wr_entry3_in => [:ff_wr_ent3, :din]
  port :rst_l => [:ff_wr_ent3, :rst_l]
  port :l2if_wr_entry3_en => [:ff_wr_ent3, :en]
  port :clk => [:ff_wr_ent3, :clk]
  port [:ff_wr_ent3, :q] => :l2if_wr_entry3

  instance :ff_wr_ent4, DffrleNs28, SIZE: 1
  port :l2if_wr_entry4_in => [:ff_wr_ent4, :din]
  port :rst_l => [:ff_wr_ent4, :rst_l]
  port :l2if_wr_entry4_en => [:ff_wr_ent4, :en]
  port :clk => [:ff_wr_ent4, :clk]
  port [:ff_wr_ent4, :q] => :l2if_wr_entry4

  instance :ff_wr_ent5, DffrleNs28, SIZE: 1
  port :l2if_wr_entry5_in => [:ff_wr_ent5, :din]
  port :rst_l => [:ff_wr_ent5, :rst_l]
  port :l2if_wr_entry5_en => [:ff_wr_ent5, :en]
  port :clk => [:ff_wr_ent5, :clk]
  port [:ff_wr_ent5, :q] => :l2if_wr_entry5

  instance :ff_wr_ent6, DffrleNs28, SIZE: 1
  port :l2if_wr_entry6_in => [:ff_wr_ent6, :din]
  port :rst_l => [:ff_wr_ent6, :rst_l]
  port :l2if_wr_entry6_en => [:ff_wr_ent6, :en]
  port :clk => [:ff_wr_ent6, :clk]
  port [:ff_wr_ent6, :q] => :l2if_wr_entry6

  instance :ff_wr_ent7, DffrleNs28, SIZE: 1
  port :l2if_wr_entry7_in => [:ff_wr_ent7, :din]
  port :rst_l => [:ff_wr_ent7, :rst_l]
  port :l2if_wr_entry7_en => [:ff_wr_ent7, :en]
  port :clk => [:ff_wr_ent7, :clk]
  port [:ff_wr_ent7, :q] => :l2if_wr_entry7

  instance :ff_data8_cnt, DffrleNs34, SIZE: 2
  port :l2if_data_cnt_in => [:ff_data8_cnt, :din]
  port :rst_l => [:ff_data8_cnt, :rst_l]
  port :l2if_data_cnt_en => [:ff_data8_cnt, :en]
  port :clk => [:ff_data8_cnt, :clk]
  port [:ff_data8_cnt, :q] => :ff_data8_cnt_q

  instance :ff_data_vld_d1, DffNs, SIZE: 1
  port :dp_data_valid_d1 => [:ff_data_vld_d1, :din]
  port :clk => [:ff_data_vld_d1, :clk]
  port [:ff_data_vld_d1, :q] => :l2if_data_valid_d1

  instance :ff_data_vld_d2, DffNs, SIZE: 1
  port :l2if_data_valid_d1 => [:ff_data_vld_d2, :din]
  port :clk => [:ff_data_vld_d2, :clk]
  port [:ff_data_vld_d2, :q] => :l2if_data_valid_d2

  instance :ff_data_vld_d3, DffNs, SIZE: 1
  port :l2if_data_valid_d2 => [:ff_data_vld_d3, :din]
  port :clk => [:ff_data_vld_d3, :clk]
  port [:ff_data_vld_d3, :q] => :l2if_data_valid_d3

  instance :l2_fifo_ent0, DffrleNs244, SIZE: 10
  port :l2_fifo_ent0_din => [:l2_fifo_ent0, :din]
  port :rst_l => [:l2_fifo_ent0, :rst_l]
  port :l2if_fifo_ent0_en => [:l2_fifo_ent0, :en]
  port :clk => [:l2_fifo_ent0, :clk]
  port [:l2_fifo_ent0, :q] => :l2_fifo_ent0_q

  instance :l2_fifo_ent1, DffrleNs244, SIZE: 10
  port :l2if_fifo_ent0 => [:l2_fifo_ent1, :din]
  port :rst_l => [:l2_fifo_ent1, :rst_l]
  port :l2if_fifo_ent1_en => [:l2_fifo_ent1, :en]
  port :clk => [:l2_fifo_ent1, :clk]
  port [:l2_fifo_ent1, :q] => :l2_fifo_ent1_q

  instance :l2_fifo_ent2, DffrleNs244, SIZE: 10
  port :l2if_fifo_ent1 => [:l2_fifo_ent2, :din]
  port :rst_l => [:l2_fifo_ent2, :rst_l]
  port :l2if_fifo_ent2_en => [:l2_fifo_ent2, :en]
  port :clk => [:l2_fifo_ent2, :clk]
  port [:l2_fifo_ent2, :q] => :l2_fifo_ent2_q

  instance :l2_fifo_ent3, DffrleNs244, SIZE: 10
  port :l2if_fifo_ent2 => [:l2_fifo_ent3, :din]
  port :rst_l => [:l2_fifo_ent3, :rst_l]
  port :l2if_fifo_ent3_en => [:l2_fifo_ent3, :en]
  port :clk => [:l2_fifo_ent3, :clk]
  port [:l2_fifo_ent3, :q] => :l2_fifo_ent3_q

  instance :l2_fifo_ent4, DffrleNs244, SIZE: 10
  port :l2if_fifo_ent3 => [:l2_fifo_ent4, :din]
  port :rst_l => [:l2_fifo_ent4, :rst_l]
  port :l2if_fifo_ent4_en => [:l2_fifo_ent4, :en]
  port :clk => [:l2_fifo_ent4, :clk]
  port [:l2_fifo_ent4, :q] => :l2_fifo_ent4_q

  instance :l2_fifo_ent5, DffrleNs244, SIZE: 10
  port :l2if_fifo_ent4 => [:l2_fifo_ent5, :din]
  port :rst_l => [:l2_fifo_ent5, :rst_l]
  port :l2if_fifo_ent5_en => [:l2_fifo_ent5, :en]
  port :clk => [:l2_fifo_ent5, :clk]
  port [:l2_fifo_ent5, :q] => :l2_fifo_ent5_q

  instance :l2_fifo_ent6, DffrleNs244, SIZE: 10
  port :l2if_fifo_ent5 => [:l2_fifo_ent6, :din]
  port :rst_l => [:l2_fifo_ent6, :rst_l]
  port :l2if_fifo_ent6_en => [:l2_fifo_ent6, :en]
  port :clk => [:l2_fifo_ent6, :clk]
  port [:l2_fifo_ent6, :q] => :l2_fifo_ent6_q

  instance :l2_fifo_ent7, DffrleNs244, SIZE: 10
  port :l2if_fifo_ent6 => [:l2_fifo_ent7, :din]
  port :l2_fifo_ent7_rst_l => [:l2_fifo_ent7, :rst_l]
  port :l2if_fifo_ent7_en => [:l2_fifo_ent7, :en]
  port :clk => [:l2_fifo_ent7, :clk]
  port [:l2_fifo_ent7, :q] => :l2_fifo_ent7_q

  instance :l2_data_valid, DffNs, SIZE: 1
  port :l2if_dram_clk_toggle => [:l2_data_valid, :din]
  port :clk => [:l2_data_valid, :clk]
  port [:l2_data_valid, :q] => :l2if_dram_clk_toggle_d1

  instance :l2_data_valid_d1, DffNs, SIZE: 1
  port :l2if_dram_clk_toggle_d1 => [:l2_data_valid_d1, :din]
  port :clk => [:l2_data_valid_d1, :clk]
  port [:l2_data_valid_d1, :q] => :l2if_dram_clk_toggle_d2

  instance :l2_read_response, DffrlNs223, SIZE: 9
  port :l2_read_response_din => [:l2_read_response, :din]
  port :clk => [:l2_read_response, :clk]
  port :rst_l => [:l2_read_response, :rst_l]
  port [:l2_read_response, :q] => :l2_read_response_q

  instance :ff_scrb_val, DffNs, SIZE: 1
  port :l2if_scrb_val => [:ff_scrb_val, :din]
  port :clk => [:ff_scrb_val, :clk]
  port [:ff_scrb_val, :q] => :l2if_scrb_val_d1

  instance :ff_scrb_val_d1, DffNs, SIZE: 1
  port :l2if_scrb_val_d1 => [:ff_scrb_val_d1, :din]
  port :clk => [:ff_scrb_val_d1, :clk]
  port [:ff_scrb_val_d1, :q] => :l2if_scrb_val_d2

  instance :ff_scrb_val_d2, DffrleNs28, SIZE: 1
  port :l2if_scrb_val_d3_in => [:ff_scrb_val_d2, :din]
  port :rst_l => [:ff_scrb_val_d2, :rst_l]
  port :l2if_scrb_val_en => [:ff_scrb_val_d2, :en]
  port :clk => [:ff_scrb_val_d2, :clk]
  port [:ff_scrb_val_d2, :q] => :l2if_scrb_val_d3

  instance :ff_addr_parity, DffeNs22, SIZE: 1
  port :ff_addr_parity_din => [:ff_addr_parity, :din]
  port :l2if_dram_rx_sync => [:ff_addr_parity, :en]
  port :clk => [:ff_addr_parity, :clk]
  port [:ff_addr_parity, :q] => :l2if_addr_parity

  instance :dram_ecc_cor_lo, DramEccCor
  port [:dram_ecc_cor_lo, :ecc_multi_err] => :ecc_multi_lo_err
  port [:dram_ecc_cor_lo, :ecc_single_err] => :ecc_single_lo_err
  port [:dram_ecc_cor_lo, :cor_data] => :dram_ecc_cor_lo_cor_data
  port [:dram_ecc_cor_lo, :ecc_loc] => :dram_ecc_cor_lo_ecc_loc
  port [:dram_ecc_cor_lo, :syndrome] => :dram_ecc_cor_lo_syndrome
  port :clk => [:dram_ecc_cor_lo, :clk]
  port :dram_ecc_cor_lo_raw_ecc => [:dram_ecc_cor_lo, :raw_ecc]
  port :dram_ecc_cor_lo_raw_data => [:dram_ecc_cor_lo, :raw_data]
  port :l2if_dram_fail_over_mode => [:dram_ecc_cor_lo, :l2if_dram_fail_over_mode]

  instance :dram_ecc_cor_hi, DramEccCor
  port [:dram_ecc_cor_hi, :ecc_multi_err] => :ecc_multi_hi_err
  port [:dram_ecc_cor_hi, :ecc_single_err] => :ecc_single_hi_err
  port [:dram_ecc_cor_hi, :cor_data] => :dram_ecc_cor_hi_cor_data
  port [:dram_ecc_cor_hi, :ecc_loc] => :dram_ecc_cor_hi_ecc_loc
  port [:dram_ecc_cor_hi, :syndrome] => :dram_ecc_cor_hi_syndrome
  port :clk => [:dram_ecc_cor_hi, :clk]
  port :dram_ecc_cor_hi_raw_ecc => [:dram_ecc_cor_hi, :raw_ecc]
  port :dram_ecc_cor_hi_raw_data => [:dram_ecc_cor_hi, :raw_data]
  port :l2if_dram_fail_over_mode => [:dram_ecc_cor_hi, :l2if_dram_fail_over_mode]

  instance :ff_ecc_signals, DffNs25, SIZE: 4
  port :ff_ecc_signals_din => [:ff_ecc_signals, :din]
  port :clk => [:ff_ecc_signals, :clk]
  port [:ff_ecc_signals, :q] => :ff_ecc_signals_q

  instance :ff_ecc_cor_data, DffNs435, SIZE: 256
  port :ff_ecc_cor_data_din => [:ff_ecc_cor_data, :din]
  port :clk => [:ff_ecc_cor_data, :clk]
  port [:ff_ecc_cor_data, :q] => :ff_ecc_cor_data_q

  instance :l2_ecc_err_loc, DffNs436, SIZE: 72
  port :l2_ecc_err_loc_din => [:l2_ecc_err_loc, :din]
  port :clk => [:l2_ecc_err_loc, :clk]
  port [:l2_ecc_err_loc, :q] => :l2_ecc_err_loc_q

  instance :l2_read_data_d1, DffNs437, SIZE: 156
  port :l2_read_data_d1_din => [:l2_read_data_d1, :din]
  port :clk => [:l2_read_data_d1, :clk]
  port [:l2_read_data_d1, :q] => :l2_read_data_d1_q

  instance :ff_l2if_data_mux_sel_en, DffNs24, SIZE: 2
  port :ff_l2if_data_mux_sel_en_din => [:ff_l2if_data_mux_sel_en, :din]
  port :clk => [:ff_l2if_data_mux_sel_en, :clk]
  port [:ff_l2if_data_mux_sel_en, :q] => :ff_l2if_data_mux_sel_en_q

  instance :l2_data_mux_sel, DffrleNs28, SIZE: 1
  port :l2if_data_first_chunk_in => [:l2_data_mux_sel, :din]
  port :rst_l => [:l2_data_mux_sel, :rst_l]
  port :l2if_data_mux_sel_en_d2 => [:l2_data_mux_sel, :en]
  port :clk => [:l2_data_mux_sel, :clk]
  port [:l2_data_mux_sel, :q] => :l2if_data_first_chunk

  instance :l2_read_data_p3, DffNs64, SIZE: 128
  port :l2if_ecc_cor_data => [:l2_read_data_p3, :din]
  port :clk => [:l2_read_data_p3, :clk]
  port [:l2_read_data_p3, :q] => :l2_read_data_p3_q

  instance :l2_read_ecc_p3, DffNs438, SIZE: 28
  port :l2if_gen_ecc => [:l2_read_ecc_p3, :din]
  port :clk => [:l2_read_ecc_p3, :clk]
  port [:l2_read_ecc_p3, :q] => :l2_read_ecc_p3_q

  instance :addr_out_of_bound_err, DffNs, SIZE: 1
  port :l2if_addr_err => [:addr_out_of_bound_err, :din]
  port :clk => [:addr_out_of_bound_err, :clk]
  port [:addr_out_of_bound_err, :q] => :l2if_addr_err_d1

  instance :addr_out_of_bound_err_d1, DffNs, SIZE: 1
  port :l2if_addr_err_d1 => [:addr_out_of_bound_err_d1, :din]
  port :clk => [:addr_out_of_bound_err_d1, :clk]
  port [:addr_out_of_bound_err_d1, :q] => :l2if_addr_err_d2

  instance :l2_mecc_secc, DffNs200, SIZE: 3
  port :l2_mecc_secc_din => [:l2_mecc_secc, :din]
  port :clk => [:l2_mecc_secc, :clk]
  port [:l2_mecc_secc, :q] => :l2_mecc_secc_q

  instance :l2_mecc00, DffrleNs28, SIZE: 1
  port :l2_mecc00_din => [:l2_mecc00, :din]
  port :rst_l => [:l2_mecc00, :rst_l]
  port :l2_mecc00_en => [:l2_mecc00, :en]
  port :clk => [:l2_mecc00, :clk]
  port [:l2_mecc00, :q] => :l2_mecc00_q

  instance :l2_mecc01, DffrleNs28, SIZE: 1
  port :l2_mecc01_din => [:l2_mecc01, :din]
  port :rst_l => [:l2_mecc01, :rst_l]
  port :l2_mecc01_en => [:l2_mecc01, :en]
  port :clk => [:l2_mecc01, :clk]
  port [:l2_mecc01, :q] => :l2_mecc01_q

  instance :l2_mecc02, DffrleNs28, SIZE: 1
  port :l2_mecc02_din => [:l2_mecc02, :din]
  port :rst_l => [:l2_mecc02, :rst_l]
  port :l2_mecc02_en => [:l2_mecc02, :en]
  port :clk => [:l2_mecc02, :clk]
  port [:l2_mecc02, :q] => :l2_mecc02_q

  instance :l2_mecc03, DffrleNs28, SIZE: 1
  port :l2_mecc03_din => [:l2_mecc03, :din]
  port :rst_l => [:l2_mecc03, :rst_l]
  port :l2_mecc03_en => [:l2_mecc03, :en]
  port :clk => [:l2_mecc03, :clk]
  port [:l2_mecc03, :q] => :l2_mecc03_q

  instance :l2_mecc10, DffrleNs28, SIZE: 1
  port :l2_mecc10_din => [:l2_mecc10, :din]
  port :rst_l => [:l2_mecc10, :rst_l]
  port :l2_mecc10_en => [:l2_mecc10, :en]
  port :clk => [:l2_mecc10, :clk]
  port [:l2_mecc10, :q] => :l2_mecc10_q

  instance :l2_mecc11, DffrleNs28, SIZE: 1
  port :l2_mecc11_din => [:l2_mecc11, :din]
  port :rst_l => [:l2_mecc11, :rst_l]
  port :l2_mecc11_en => [:l2_mecc11, :en]
  port :clk => [:l2_mecc11, :clk]
  port [:l2_mecc11, :q] => :l2_mecc11_q

  instance :l2_mecc12, DffrleNs28, SIZE: 1
  port :l2_mecc12_din => [:l2_mecc12, :din]
  port :rst_l => [:l2_mecc12, :rst_l]
  port :l2_mecc12_en => [:l2_mecc12, :en]
  port :clk => [:l2_mecc12, :clk]
  port [:l2_mecc12, :q] => :l2_mecc12_q

  instance :l2_mecc13, DffrleNs28, SIZE: 1
  port :l2_mecc13_din => [:l2_mecc13, :din]
  port :rst_l => [:l2_mecc13, :rst_l]
  port :l2_mecc13_en => [:l2_mecc13, :en]
  port :clk => [:l2_mecc13, :clk]
  port [:l2_mecc13, :q] => :l2_mecc13_q

  instance :l2_mecc20, DffrleNs28, SIZE: 1
  port :l2_mecc20_din => [:l2_mecc20, :din]
  port :rst_l => [:l2_mecc20, :rst_l]
  port :l2_mecc20_en => [:l2_mecc20, :en]
  port :clk => [:l2_mecc20, :clk]
  port [:l2_mecc20, :q] => :l2_mecc20_q

  instance :l2_mecc21, DffrleNs28, SIZE: 1
  port :l2_mecc21_din => [:l2_mecc21, :din]
  port :rst_l => [:l2_mecc21, :rst_l]
  port :l2_mecc21_en => [:l2_mecc21, :en]
  port :clk => [:l2_mecc21, :clk]
  port [:l2_mecc21, :q] => :l2_mecc21_q

  instance :l2_mecc22, DffrleNs28, SIZE: 1
  port :l2_mecc22_din => [:l2_mecc22, :din]
  port :rst_l => [:l2_mecc22, :rst_l]
  port :l2_mecc22_en => [:l2_mecc22, :en]
  port :clk => [:l2_mecc22, :clk]
  port [:l2_mecc22, :q] => :l2_mecc22_q

  instance :l2_mecc23, DffrleNs28, SIZE: 1
  port :l2_mecc23_din => [:l2_mecc23, :din]
  port :rst_l => [:l2_mecc23, :rst_l]
  port :l2_mecc23_en => [:l2_mecc23, :en]
  port :clk => [:l2_mecc23, :clk]
  port [:l2_mecc23, :q] => :l2_mecc23_q

  instance :l2_mecc30, DffrleNs28, SIZE: 1
  port :l2_mecc30_din => [:l2_mecc30, :din]
  port :rst_l => [:l2_mecc30, :rst_l]
  port :l2_mecc30_en => [:l2_mecc30, :en]
  port :clk => [:l2_mecc30, :clk]
  port [:l2_mecc30, :q] => :l2_mecc30_q

  instance :l2_mecc31, DffrleNs28, SIZE: 1
  port :l2_mecc31_din => [:l2_mecc31, :din]
  port :rst_l => [:l2_mecc31, :rst_l]
  port :l2_mecc31_en => [:l2_mecc31, :en]
  port :clk => [:l2_mecc31, :clk]
  port [:l2_mecc31, :q] => :l2_mecc31_q

  instance :l2_mecc32, DffrleNs28, SIZE: 1
  port :l2_mecc32_din => [:l2_mecc32, :din]
  port :rst_l => [:l2_mecc32, :rst_l]
  port :l2_mecc32_en => [:l2_mecc32, :en]
  port :clk => [:l2_mecc32, :clk]
  port [:l2_mecc32, :q] => :l2_mecc32_q

  instance :l2_mecc33, DffrleNs28, SIZE: 1
  port :l2_mecc33_din => [:l2_mecc33, :din]
  port :rst_l => [:l2_mecc33, :rst_l]
  port :l2_mecc33_en => [:l2_mecc33, :en]
  port :clk => [:l2_mecc33, :clk]
  port [:l2_mecc33, :q] => :l2_mecc33_q

  instance :l2_mecc40, DffrleNs28, SIZE: 1
  port :l2_mecc40_din => [:l2_mecc40, :din]
  port :rst_l => [:l2_mecc40, :rst_l]
  port :l2_mecc40_en => [:l2_mecc40, :en]
  port :clk => [:l2_mecc40, :clk]
  port [:l2_mecc40, :q] => :l2_mecc40_q

  instance :l2_mecc41, DffrleNs28, SIZE: 1
  port :l2_mecc41_din => [:l2_mecc41, :din]
  port :rst_l => [:l2_mecc41, :rst_l]
  port :l2_mecc41_en => [:l2_mecc41, :en]
  port :clk => [:l2_mecc41, :clk]
  port [:l2_mecc41, :q] => :l2_mecc41_q

  instance :l2_mecc42, DffrleNs28, SIZE: 1
  port :l2_mecc42_din => [:l2_mecc42, :din]
  port :rst_l => [:l2_mecc42, :rst_l]
  port :l2_mecc42_en => [:l2_mecc42, :en]
  port :clk => [:l2_mecc42, :clk]
  port [:l2_mecc42, :q] => :l2_mecc42_q

  instance :l2_mecc43, DffrleNs28, SIZE: 1
  port :l2_mecc43_din => [:l2_mecc43, :din]
  port :rst_l => [:l2_mecc43, :rst_l]
  port :l2_mecc43_en => [:l2_mecc43, :en]
  port :clk => [:l2_mecc43, :clk]
  port [:l2_mecc43, :q] => :l2_mecc43_q

  instance :l2_mecc50, DffrleNs28, SIZE: 1
  port :l2_mecc50_din => [:l2_mecc50, :din]
  port :rst_l => [:l2_mecc50, :rst_l]
  port :l2_mecc50_en => [:l2_mecc50, :en]
  port :clk => [:l2_mecc50, :clk]
  port [:l2_mecc50, :q] => :l2_mecc50_q

  instance :l2_mecc51, DffrleNs28, SIZE: 1
  port :l2_mecc51_din => [:l2_mecc51, :din]
  port :rst_l => [:l2_mecc51, :rst_l]
  port :l2_mecc51_en => [:l2_mecc51, :en]
  port :clk => [:l2_mecc51, :clk]
  port [:l2_mecc51, :q] => :l2_mecc51_q

  instance :l2_mecc52, DffrleNs28, SIZE: 1
  port :l2_mecc52_din => [:l2_mecc52, :din]
  port :rst_l => [:l2_mecc52, :rst_l]
  port :l2_mecc52_en => [:l2_mecc52, :en]
  port :clk => [:l2_mecc52, :clk]
  port [:l2_mecc52, :q] => :l2_mecc52_q

  instance :l2_mecc53, DffrleNs28, SIZE: 1
  port :l2_mecc53_din => [:l2_mecc53, :din]
  port :rst_l => [:l2_mecc53, :rst_l]
  port :l2_mecc53_en => [:l2_mecc53, :en]
  port :clk => [:l2_mecc53, :clk]
  port [:l2_mecc53, :q] => :l2_mecc53_q

  instance :l2_mecc60, DffrleNs28, SIZE: 1
  port :l2_mecc60_din => [:l2_mecc60, :din]
  port :rst_l => [:l2_mecc60, :rst_l]
  port :l2_mecc60_en => [:l2_mecc60, :en]
  port :clk => [:l2_mecc60, :clk]
  port [:l2_mecc60, :q] => :l2_mecc60_q

  instance :l2_mecc61, DffrleNs28, SIZE: 1
  port :l2_mecc61_din => [:l2_mecc61, :din]
  port :rst_l => [:l2_mecc61, :rst_l]
  port :l2_mecc61_en => [:l2_mecc61, :en]
  port :clk => [:l2_mecc61, :clk]
  port [:l2_mecc61, :q] => :l2_mecc61_q

  instance :l2_mecc62, DffrleNs28, SIZE: 1
  port :l2_mecc62_din => [:l2_mecc62, :din]
  port :rst_l => [:l2_mecc62, :rst_l]
  port :l2_mecc62_en => [:l2_mecc62, :en]
  port :clk => [:l2_mecc62, :clk]
  port [:l2_mecc62, :q] => :l2_mecc62_q

  instance :l2_mecc63, DffrleNs28, SIZE: 1
  port :l2_mecc63_din => [:l2_mecc63, :din]
  port :rst_l => [:l2_mecc63, :rst_l]
  port :l2_mecc63_en => [:l2_mecc63, :en]
  port :clk => [:l2_mecc63, :clk]
  port [:l2_mecc63, :q] => :l2_mecc63_q

  instance :l2_mecc70, DffrleNs28, SIZE: 1
  port :l2_mecc70_din => [:l2_mecc70, :din]
  port :rst_l => [:l2_mecc70, :rst_l]
  port :l2_mecc70_en => [:l2_mecc70, :en]
  port :clk => [:l2_mecc70, :clk]
  port [:l2_mecc70, :q] => :l2_mecc70_q

  instance :l2_mecc71, DffrleNs28, SIZE: 1
  port :l2_mecc71_din => [:l2_mecc71, :din]
  port :rst_l => [:l2_mecc71, :rst_l]
  port :l2_mecc71_en => [:l2_mecc71, :en]
  port :clk => [:l2_mecc71, :clk]
  port [:l2_mecc71, :q] => :l2_mecc71_q

  instance :l2_mecc72, DffrleNs28, SIZE: 1
  port :l2_mecc72_din => [:l2_mecc72, :din]
  port :rst_l => [:l2_mecc72, :rst_l]
  port :l2_mecc72_en => [:l2_mecc72, :en]
  port :clk => [:l2_mecc72, :clk]
  port [:l2_mecc72, :q] => :l2_mecc72_q

  instance :l2_mecc73, DffrleNs28, SIZE: 1
  port :l2_mecc73_din => [:l2_mecc73, :din]
  port :rst_l => [:l2_mecc73, :rst_l]
  port :l2_mecc73_en => [:l2_mecc73, :en]
  port :clk => [:l2_mecc73, :clk]
  port [:l2_mecc73, :q] => :l2_mecc73_q

  instance :ff_sctag_data_vld_d1, DffNs, SIZE: 1
  port :dram_sctag_data_vld => [:ff_sctag_data_vld_d1, :din]
  port :clk => [:ff_sctag_data_vld_d1, :clk]
  port [:ff_sctag_data_vld_d1, :q] => :dram_sctag_data_vld_d1

  instance :ff_sctag_data_vld_d2, DffNs, SIZE: 1
  port :dram_sctag_data_vld_d1 => [:ff_sctag_data_vld_d2, :din]
  port :clk => [:ff_sctag_data_vld_d2, :clk]
  port [:ff_sctag_data_vld_d2, :q] => :dram_sctag_data_vld_d2

  instance :ff_data_cnt_d1, DffNs41, SIZE: 6
  port :ff_data_cnt_d1_din => [:ff_data_cnt_d1, :din]
  port :clk => [:ff_data_cnt_d1, :clk]
  port [:ff_data_cnt_d1, :q] => :ff_data_cnt_d1_q

  instance :ff_err_sts_bit40, DffeNs22, SIZE: 1
  port :ff_err_sts_bit40_din => [:ff_err_sts_bit40, :din]
  port :l2if_err_sts_reg_en6 => [:ff_err_sts_bit40, :en]
  port :clk => [:ff_err_sts_bit40, :clk]
  port [:ff_err_sts_bit40, :q] => :ff_err_sts_bit40_q

  instance :ff_err_sts_bit39, DffeNs22, SIZE: 1
  port :ff_err_sts_bit39_din => [:ff_err_sts_bit39, :din]
  port :l2if_err_sts_reg_en5 => [:ff_err_sts_bit39, :en]
  port :clk => [:ff_err_sts_bit39, :clk]
  port [:ff_err_sts_bit39, :q] => :ff_err_sts_bit39_q

  instance :ff_err_sts_bit37, DffeNs22, SIZE: 1
  port :ff_err_sts_bit37_din => [:ff_err_sts_bit37, :din]
  port :l2if_err_sts_reg_en4 => [:ff_err_sts_bit37, :en]
  port :clk => [:ff_err_sts_bit37, :clk]
  port [:ff_err_sts_bit37, :q] => :ff_err_sts_bit37_q

  instance :ff_err_sts_bit36, DffeNs22, SIZE: 1
  port :ff_err_sts_bit36_din => [:ff_err_sts_bit36, :din]
  port :l2if_err_sts_reg_en3 => [:ff_err_sts_bit36, :en]
  port :clk => [:ff_err_sts_bit36, :clk]
  port [:ff_err_sts_bit36, :q] => :ff_err_sts_bit36_q

  instance :ff_err_sts_bit33, DffeNs22, SIZE: 1
  port :ff_err_sts_bit33_din => [:ff_err_sts_bit33, :din]
  port :l2if_err_sts_reg_en2 => [:ff_err_sts_bit33, :en]
  port :clk => [:ff_err_sts_bit33, :clk]
  port [:ff_err_sts_bit33, :q] => :ff_err_sts_bit33_q

  instance :ff_err_sts_bit32, DffeNs22, SIZE: 1
  port :ff_err_sts_bit32_din => [:ff_err_sts_bit32, :din]
  port :l2if_err_sts_reg_en1 => [:ff_err_sts_bit32, :en]
  port :clk => [:ff_err_sts_bit32, :clk]
  port [:ff_err_sts_bit32, :q] => :ff_err_sts_bit32_q

  instance :ff_err_sts_bit31, DffeNs22, SIZE: 1
  port :ff_err_sts_bit31_din => [:ff_err_sts_bit31, :din]
  port :l2if_err_sts_reg_en => [:ff_err_sts_bit31, :en]
  port :clk => [:ff_err_sts_bit31, :clk]
  port [:ff_err_sts_bit31, :q] => :ff_err_sts_bit31_q

  instance :ff_ecc_d2, DffNs47, SIZE: 32
  port :l2if_rd_ecc_d1 => [:ff_ecc_d2, :din]
  port :clk => [:ff_ecc_d2, :clk]
  port [:ff_ecc_d2, :q] => :ff_ecc_d2_q

  instance :ff_ecc_d3, DffNs47, SIZE: 32
  port :l2if_rd_ecc_d2 => [:ff_ecc_d3, :din]
  port :clk => [:ff_ecc_d3, :clk]
  port [:ff_ecc_d3, :q] => :ff_ecc_d3_q

  instance :ff_err_syn, DffeNs430, SIZE: 16
  port :ff_err_syn_din => [:ff_err_syn, :din]
  port :l2if_err_sts_reg_en0 => [:ff_err_syn, :en]
  port :clk => [:ff_err_syn, :clk]
  port [:ff_err_syn, :q] => :ff_err_syn_q

  instance :ff_err_addr_reg, DffeNs426, SIZE: 36
  port :l2if_err_addr_reg_in => [:ff_err_addr_reg, :din]
  port :l2if_err_addr_reg_en => [:ff_err_addr_reg, :en]
  port :clk => [:ff_err_addr_reg, :clk]
  port [:ff_err_addr_reg, :q] => :ff_err_addr_reg_q

  instance :ff_secc_int_en, DffrleNs28, SIZE: 1
  port :l2if_secc_int_in => [:ff_secc_int_en, :din]
  port :rst_l => [:ff_secc_int_en, :rst_l]
  port :l2if_secc_int_en => [:ff_secc_int_en, :en]
  port :clk => [:ff_secc_int_en, :clk]
  port [:ff_secc_int_en, :q] => :l2if_secc_int_enabled

  instance :ff_secc_vld, DffrleNs28, SIZE: 1
  port :l2if_secc_vld_in => [:ff_secc_vld, :din]
  port :l2if_secc_vld_rst_l => [:ff_secc_vld, :rst_l]
  port :l2if_secc_vld_en => [:ff_secc_vld, :en]
  port :clk => [:ff_secc_vld, :clk]
  port [:ff_secc_vld, :q] => :l2if_secc_vld

  instance :ff_secc_cnt, DffeNs430, SIZE: 16
  port :l2if_secc_cnt_in => [:ff_secc_cnt, :din]
  port :l2if_secc_cnt_en => [:ff_secc_cnt, :en]
  port :clk => [:ff_secc_cnt, :clk]
  port [:ff_secc_cnt, :q] => :l2if_secc_cnt

  instance :ff_dbg_trig, DffrlAsyncNs, SIZE: 1
  port :l2if_dbg_trig_in => [:ff_dbg_trig, :din]
  port :clk => [:ff_dbg_trig, :clk]
  port :arst_l => [:ff_dbg_trig, :rst_l]
  port [:ff_dbg_trig, :q] => :l2if_dbg_trig

  instance :ff_secc_loc, DffeNs426, SIZE: 36
  port :l2if_secc_loc_in => [:ff_secc_loc, :din]
  port :l2if_secc_loc_en => [:ff_secc_loc, :en]
  port :clk => [:ff_secc_loc, :clk]
  port [:ff_secc_loc, :q] => :l2if_secc_loc

  instance :ff_scrb_data_en, DffrlNs20, SIZE: 1
  port :l2if_scrb_val_d2 => [:ff_scrb_data_en, :din]
  port :clk => [:ff_scrb_data_en, :clk]
  port :rst_l => [:ff_scrb_data_en, :rst_l]
  port [:ff_scrb_data_en, :q] => :l2if_scrb_data_val

  instance :ff_l2if_scrb_mecc_err, DffrlNs20, SIZE: 1
  port :l2if_scb_mecc_err => [:ff_l2if_scrb_mecc_err, :din]
  port :clk => [:ff_l2if_scrb_mecc_err, :clk]
  port :rst_l => [:ff_l2if_scrb_mecc_err, :rst_l]
  port [:ff_l2if_scrb_mecc_err, :q] => :dram_sctag_scb_mecc_err

  instance :ff_l2if_scrb_secc_err, DffrlNs20, SIZE: 1
  port :l2if_scb_secc_err => [:ff_l2if_scrb_secc_err, :din]
  port :clk => [:ff_l2if_scrb_secc_err, :clk]
  port :rst_l => [:ff_l2if_scrb_secc_err, :rst_l]
  port [:ff_l2if_scrb_secc_err, :q] => :dram_sctag_scb_secc_err

  behavior do
    l2if_wr_req_flop_reset <= (rst_l & (~l2if_wr_ack))
    l2if_rd_req_flop_reset <= (rst_l & (~l2if_rd_ack))
    _l2if_rd_dummy_req_flop_reset_1 = ((((l2if_data_cnt == lit(3, width: 2)) & l2if_rd_dummy_req_p1) & (~l2if_data_valid_d1)) & (~sctag_dram_rd_dummy_req))
    l2if_rd_dummy_req_flop_reset <= (rst_l & (~_l2if_rd_dummy_req_flop_reset_1))
    l2if_rd_req_cpu <= (l2if_dram_rd_req & (~l2if_rd_dummy_req_p1))
    l2if_two_channel_mode <= (l2if_channel_disabled | l2if_other_channel_disabled)
    l2if_split_rd_addr <= mux(l2if_addr_bank_low_sel, l2if_split_rd_addr_lo, l2if_split_rd_addr_hi)
    l2if_split_wr_addr <= mux(l2if_addr_bank_low_sel, l2if_split_wr_addr_lo, l2if_split_wr_addr_hi)
    l2if_wr_addr_err_in <= l2if_split_wr_addr[32]
    l2if_ucb_wr_req_vld_en <= (l2if_jbus_rx_sync_d1 & l2if_ucb_wr_req_vld)
    l2if_ucb_rd_req_vld_en <= (l2if_jbus_rx_sync_d1 & l2if_ucb_rd_req_vld)
    l2if_ucb_wr_req_rst_l <= (rst_l & (~(l2if_dram_tx_sync & l2if_ucb_wr_req_vld_cpu)))
    l2if_ucb_rd_req_rst_l <= (rst_l & (~(l2if_dram_tx_sync & l2if_ucb_rd_req_vld_cpu)))
    l2if_ucb_addr_en <= (l2if_ucb_wr_req_vld_en | l2if_ucb_rd_req_vld_en)
    l2if_ucb_ack_en <= (l2if_dram_rx_sync_d1 & l2if_ucb_ack_vld)
    l2if_ucb_nack_en <= (l2if_dram_rx_sync_d1 & l2if_ucb_nack_vld)
    l2if_ucb_ack_rst_l <= (rst_l & (~(l2if_jbus_tx_sync & l2if_ucb_ack_vld_cpu)))
    l2if_ucb_nack_rst_l <= (rst_l & (~(l2if_jbus_tx_sync & l2if_ucb_nack_vld_cpu)))
    l2if_secc_trig_rst_l <= (rst_l & (~(l2if_jbus_tx_sync & l2if_trig)))
    _l2if_wr_val_cnt_2 = ((cat(lit(0, width: 3), l2if_b0_wr_val[3]) + cat(lit(0, width: 3), l2if_b0_wr_val[2])).resize(4) + cat(lit(0, width: 3), l2if_b0_wr_val[1])).resize(4)
    _l2if_wr_val_cnt_3 = ((_l2if_wr_val_cnt_2 + cat(lit(0, width: 3), l2if_b0_wr_val[0])).resize(4) + cat(lit(0, width: 3), l2if_b1_wr_val[3])).resize(4)
    _l2if_wr_val_cnt_4 = ((_l2if_wr_val_cnt_3 + cat(lit(0, width: 3), l2if_b1_wr_val[2])).resize(4) + cat(lit(0, width: 3), l2if_b1_wr_val[1])).resize(4)
    l2if_wr_val_cnt <= (_l2if_wr_val_cnt_4 + cat(lit(0, width: 3), l2if_b1_wr_val[0])).resize(4)
    _l2if_wr_ack_5 = (((~l2if_wr_val_cnt[3]) & (~reduce_and(l2if_wr_val_cnt[2..0]))) | (reduce_and(l2if_wr_val_cnt[2..0]) & (~(l2if_wr_req | l2if_new_wr_req_ret))))
    l2if_wr_ack <= ((_l2if_wr_ack_5 & l2if_wr_req_cpu) & l2if_dram_tx_sync)
    _l2if_rd_ack_6 = (((((~l2if_channel_disabled) & (~dp_data_valid_d1)) & l2if_dram_rx_sync_d1) & l2if_dram_rd_req) & l2if_rd_dummy_req_p1)
    _l2if_rd_ack_7 = ((((~reduce_and(cat(l2if_b0_rd_val, l2if_b1_rd_val))) & l2if_rd_req_cpu) & l2if_dram_tx_sync) | _l2if_rd_ack_6)
    _l2if_rd_ack_8 = ((((l2if_channel_disabled & (~ch0_dp_data_valid_d1)) & l2if_dram_rx_sync_d1) & l2if_dram_rd_req) & l2if_rd_dummy_req_p1)
    l2if_rd_ack <= (_l2if_rd_ack_7 | _l2if_rd_ack_8)
    _dram_cpu_wr_en_9 = cat(
      (l2if_wr_b0_data_addr[1] & l2if_wr_b0_data_addr[0]),
      (l2if_wr_b0_data_addr[1] & (~l2if_wr_b0_data_addr[0])),
      ((~l2if_wr_b0_data_addr[1]) & l2if_wr_b0_data_addr[0]),
      ((~l2if_wr_b0_data_addr[1]) & (~l2if_wr_b0_data_addr[0]))
    )
    dram_cpu_wr_en <= (~(l2if_b0_data_vld.replicate(4) & _dram_cpu_wr_en_9))
    _l2if_wr_b0_data_addr_in_10 = (((((l2if_wr_entry0 & l2if_wr_entry1) & l2if_wr_entry2) & l2if_wr_entry3) & l2if_wr_entry4) & l2if_wr_entry5)
    _l2if_wr_b0_data_addr_in_11 = mux((((_l2if_wr_b0_data_addr_in_10 & l2if_wr_entry6) & l2if_wr_entry7) & l2if_wr_entry_free[3]), cat(l2if_wr_entry_free[2..0], lit(0, width: 3)), l2if_wr_b0_data_addr)
    _l2if_wr_b0_data_addr_in_12 = mux((((~l2if_wr_entry7) & (~l2if_wr_req_cpu)) & l2if_b0_data_vld_d1), lit(56, width: 6), _l2if_wr_b0_data_addr_in_11)
    _l2if_wr_b0_data_addr_in_13 = mux((((~l2if_wr_entry6) & (~l2if_wr_req_cpu)) & l2if_b0_data_vld_d1), lit(48, width: 6), _l2if_wr_b0_data_addr_in_12)
    _l2if_wr_b0_data_addr_in_14 = mux((((~l2if_wr_entry5) & (~l2if_wr_req_cpu)) & l2if_b0_data_vld_d1), lit(40, width: 6), _l2if_wr_b0_data_addr_in_13)
    _l2if_wr_b0_data_addr_in_15 = mux((((~l2if_wr_entry4) & (~l2if_wr_req_cpu)) & l2if_b0_data_vld_d1), lit(32, width: 6), _l2if_wr_b0_data_addr_in_14)
    _l2if_wr_b0_data_addr_in_16 = mux((((~l2if_wr_entry3) & (~l2if_wr_req_cpu)) & l2if_b0_data_vld_d1), lit(24, width: 6), _l2if_wr_b0_data_addr_in_15)
    _l2if_wr_b0_data_addr_in_17 = mux((((~l2if_wr_entry2) & (~l2if_wr_req_cpu)) & l2if_b0_data_vld_d1), lit(16, width: 6), _l2if_wr_b0_data_addr_in_16)
    _l2if_wr_b0_data_addr_in_18 = mux((((~l2if_wr_entry1) & (~l2if_wr_req_cpu)) & l2if_b0_data_vld_d1), lit(8, width: 6), _l2if_wr_b0_data_addr_in_17)
    _l2if_wr_b0_data_addr_in_19 = mux((((~l2if_wr_entry0) & (~l2if_wr_req_cpu)) & l2if_b0_data_vld_d1), lit(0, width: 6), _l2if_wr_b0_data_addr_in_18)
    l2if_wr_b0_data_addr_in <= mux((~l2if_b0_data_vld), _l2if_wr_b0_data_addr_in_19, (l2if_wr_b0_data_addr + lit(1, width: 6)).resize(6))
    dram_cpu_wr_addr <= l2if_wr_b0_data_addr[5..2]
    _l2if_wr_entry0_en_20 = ((((~l2if_wr_addr_err) & l2if_b0_data_vld) & (~l2if_b0_data_vld_d1)) & (l2if_wr_b0_data_addr[5..3] == lit(0, width: 3)))
    l2if_wr_entry0_en <= ((l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(0, width: 3))) | _l2if_wr_entry0_en_20)
    l2if_wr_entry0_in <= (~(l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(0, width: 3))))
    _l2if_wr_entry1_en_21 = ((((~l2if_wr_addr_err) & l2if_b0_data_vld) & (~l2if_b0_data_vld_d1)) & (l2if_wr_b0_data_addr[5..3] == lit(1, width: 3)))
    l2if_wr_entry1_en <= ((l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(1, width: 3))) | _l2if_wr_entry1_en_21)
    l2if_wr_entry1_in <= (~(l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(1, width: 3))))
    _l2if_wr_entry2_en_22 = ((((~l2if_wr_addr_err) & l2if_b0_data_vld) & (~l2if_b0_data_vld_d1)) & (l2if_wr_b0_data_addr[5..3] == lit(2, width: 3)))
    l2if_wr_entry2_en <= ((l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(2, width: 3))) | _l2if_wr_entry2_en_22)
    l2if_wr_entry2_in <= (~(l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(2, width: 3))))
    _l2if_wr_entry3_en_23 = ((((~l2if_wr_addr_err) & l2if_b0_data_vld) & (~l2if_b0_data_vld_d1)) & (l2if_wr_b0_data_addr[5..3] == lit(3, width: 3)))
    l2if_wr_entry3_en <= ((l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(3, width: 3))) | _l2if_wr_entry3_en_23)
    l2if_wr_entry3_in <= (~(l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(3, width: 3))))
    _l2if_wr_entry4_en_24 = ((((~l2if_wr_addr_err) & l2if_b0_data_vld) & (~l2if_b0_data_vld_d1)) & (l2if_wr_b0_data_addr[5..3] == lit(4, width: 3)))
    l2if_wr_entry4_en <= ((l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(4, width: 3))) | _l2if_wr_entry4_en_24)
    l2if_wr_entry4_in <= (~(l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(4, width: 3))))
    _l2if_wr_entry5_en_25 = ((((~l2if_wr_addr_err) & l2if_b0_data_vld) & (~l2if_b0_data_vld_d1)) & (l2if_wr_b0_data_addr[5..3] == lit(5, width: 3)))
    l2if_wr_entry5_en <= ((l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(5, width: 3))) | _l2if_wr_entry5_en_25)
    l2if_wr_entry5_in <= (~(l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(5, width: 3))))
    _l2if_wr_entry6_en_26 = ((((~l2if_wr_addr_err) & l2if_b0_data_vld) & (~l2if_b0_data_vld_d1)) & (l2if_wr_b0_data_addr[5..3] == lit(6, width: 3)))
    l2if_wr_entry6_en <= ((l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(6, width: 3))) | _l2if_wr_entry6_en_26)
    l2if_wr_entry6_in <= (~(l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(6, width: 3))))
    _l2if_wr_entry7_en_27 = ((((~l2if_wr_addr_err) & l2if_b0_data_vld) & (~l2if_b0_data_vld_d1)) & (l2if_wr_b0_data_addr[5..3] == lit(7, width: 3)))
    l2if_wr_entry7_en <= ((l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(7, width: 3))) | _l2if_wr_entry7_en_27)
    l2if_wr_entry7_in <= (~(l2if_wr_entry_free[3] & (l2if_wr_entry_free[2..0] == lit(7, width: 3))))
    l2if_data_cnt_in <= (l2if_data_cnt + lit(1, width: 2)).resize(2)
    l2if_data_cnt_en <= (l2if_data_cnt_val | l2if_dummy_data_cnt_val)
    l2if_add_fifo_valid <= ((~(l2if_dram_clk_toggle_d1 == l2if_dram_clk_toggle)) & l2if_send_info[6])
    l2if_add_scrb_valid <= ((~(l2if_dram_clk_toggle_d1 == l2if_dram_clk_toggle)) & l2if_send_info[5])
    l2if_fifo_ent7_en <= ((~l2if_fifo_ent7[6]) & (~l2if_fifo_ent7[5]))
    l2if_fifo_ent6_en <= mux(((~l2if_fifo_ent7[6]) & (~l2if_fifo_ent7[5])), lit(1, width: 1), ((~l2if_fifo_ent6[6]) & (~l2if_fifo_ent6[5])))
    _l2if_fifo_ent5_en_28 = mux(((~l2if_fifo_ent6[6]) & (~l2if_fifo_ent6[5])), lit(1, width: 1), ((~l2if_fifo_ent5[6]) & (~l2if_fifo_ent5[5])))
    l2if_fifo_ent5_en <= mux(((~l2if_fifo_ent7[6]) & (~l2if_fifo_ent7[5])), lit(1, width: 1), _l2if_fifo_ent5_en_28)
    _l2if_fifo_ent4_en_29 = mux(((~l2if_fifo_ent5[6]) & (~l2if_fifo_ent5[5])), lit(1, width: 1), ((~l2if_fifo_ent4[6]) & (~l2if_fifo_ent4[5])))
    l2if_fifo_ent4_en <= mux(((~l2if_fifo_ent7[6]) & (~l2if_fifo_ent7[5])), lit(1, width: 1), mux(((~l2if_fifo_ent6[6]) & (~l2if_fifo_ent6[5])), lit(1, width: 1), _l2if_fifo_ent4_en_29))
    _l2if_fifo_ent3_en_30 = mux(((~l2if_fifo_ent4[6]) & (~l2if_fifo_ent4[5])), lit(1, width: 1), ((~l2if_fifo_ent3[6]) & (~l2if_fifo_ent3[5])))
    _l2if_fifo_ent3_en_31 = mux(((~l2if_fifo_ent6[6]) & (~l2if_fifo_ent6[5])), lit(1, width: 1), mux(((~l2if_fifo_ent5[6]) & (~l2if_fifo_ent5[5])), lit(1, width: 1), _l2if_fifo_ent3_en_30))
    l2if_fifo_ent3_en <= mux(((~l2if_fifo_ent7[6]) & (~l2if_fifo_ent7[5])), lit(1, width: 1), _l2if_fifo_ent3_en_31)
    _l2if_fifo_ent2_en_32 = mux(((~l2if_fifo_ent3[6]) & (~l2if_fifo_ent3[5])), lit(1, width: 1), ((~l2if_fifo_ent2[6]) & (~l2if_fifo_ent2[5])))
    _l2if_fifo_ent2_en_33 = mux(((~l2if_fifo_ent5[6]) & (~l2if_fifo_ent5[5])), lit(1, width: 1), mux(((~l2if_fifo_ent4[6]) & (~l2if_fifo_ent4[5])), lit(1, width: 1), _l2if_fifo_ent2_en_32))
    l2if_fifo_ent2_en <= mux(((~l2if_fifo_ent7[6]) & (~l2if_fifo_ent7[5])), lit(1, width: 1), mux(((~l2if_fifo_ent6[6]) & (~l2if_fifo_ent6[5])), lit(1, width: 1), _l2if_fifo_ent2_en_33))
    _l2if_fifo_ent1_en_34 = mux(((~l2if_fifo_ent2[6]) & (~l2if_fifo_ent2[5])), lit(1, width: 1), ((~l2if_fifo_ent1[6]) & (~l2if_fifo_ent1[5])))
    _l2if_fifo_ent1_en_35 = mux(((~l2if_fifo_ent4[6]) & (~l2if_fifo_ent4[5])), lit(1, width: 1), mux(((~l2if_fifo_ent3[6]) & (~l2if_fifo_ent3[5])), lit(1, width: 1), _l2if_fifo_ent1_en_34))
    _l2if_fifo_ent1_en_36 = mux(((~l2if_fifo_ent6[6]) & (~l2if_fifo_ent6[5])), lit(1, width: 1), mux(((~l2if_fifo_ent5[6]) & (~l2if_fifo_ent5[5])), lit(1, width: 1), _l2if_fifo_ent1_en_35))
    l2if_fifo_ent1_en <= mux(((~l2if_fifo_ent7[6]) & (~l2if_fifo_ent7[5])), lit(1, width: 1), _l2if_fifo_ent1_en_36)
    _l2if_fifo_ent0_en_37 = mux(((~l2if_fifo_ent2[6]) & (~l2if_fifo_ent2[5])), lit(1, width: 1), mux(((~l2if_fifo_ent1[6]) & (~l2if_fifo_ent1[5])), lit(1, width: 1), l2if_add_fifo_valid))
    _l2if_fifo_ent0_en_38 = mux(((~l2if_fifo_ent4[6]) & (~l2if_fifo_ent4[5])), lit(1, width: 1), mux(((~l2if_fifo_ent3[6]) & (~l2if_fifo_ent3[5])), lit(1, width: 1), _l2if_fifo_ent0_en_37))
    _l2if_fifo_ent0_en_39 = mux(((~l2if_fifo_ent6[6]) & (~l2if_fifo_ent6[5])), lit(1, width: 1), mux(((~l2if_fifo_ent5[6]) & (~l2if_fifo_ent5[5])), lit(1, width: 1), _l2if_fifo_ent0_en_38))
    l2if_fifo_ent0_en <= mux(((~l2if_fifo_ent7[6]) & (~l2if_fifo_ent7[5])), lit(1, width: 1), _l2if_fifo_ent0_en_39)
    l2if_data_valid_reset <= (l2if_fifo_reset | (~rst_l))
    l2if_data_cnt_val <= (dp_data_valid_d1 & (~(l2if_dram_clk_toggle_d2 == l2if_dram_clk_toggle)))
    _l2if_dummy_data_cnt_val_40 = (((~l2if_channel_disabled) & (~dp_data_valid_d1)) | (l2if_channel_disabled & (~ch0_dp_data_valid_d1)))
    l2if_dummy_data_cnt_val <= (_l2if_dummy_data_cnt_val_40 & (((l2if_dram_rx_sync_d1 & l2if_dram_rd_req) & l2if_rd_dummy_req_p1) | reduce_or(l2if_data_cnt)))
    _l2if_data_offset_41 = mux((((l2if_data_cnt == lit(0, width: 2)) & (~l2if_data_cnt_val)) & l2if_dummy_data_cnt_val), l2if_rd_addr_p1[1..0], (dram_sctag_chunk_id + cat(lit(0, width: 1), l2if_offset_inc)).resize(2))
    _l2if_data_offset_42 = mux(((l2if_data_cnt == lit(0, width: 2)) & l2if_data_cnt_val), l2if_fifo_ent7[1..0], _l2if_data_offset_41)
    l2if_data_offset <= mux((l2if_channel_disabled & ch0_dp_data_valid_d1), ch0_dram_sctag_chunk_id, _l2if_data_offset_42)
    l2if_data_mux_sel_en <= ((l2if_data_cnt_val & (l2if_fifo_ent7[6] | l2if_fifo_ent7[5])) | l2if_dummy_data_cnt_val)
    l2if_offset_inc_in <= ((l2if_data_cnt_val & l2if_fifo_ent7[6]) | l2if_dummy_data_cnt_val)
    _l2if_l2_val_43 = (((l2if_data_cnt_val & l2if_fifo_ent7[6]) & (l2if_channel_disabled == l2if_fifo_ent7[8])) | l2if_dummy_data_cnt_val)
    l2if_l2_val <= mux((l2if_channel_disabled & ch0_dp_data_valid_d1), ch0_dram_data_val_other_ch, _l2if_l2_val_43)
    l2if_l2_val_other_ch <= ((l2if_data_cnt_val & l2if_fifo_ent7[6]) & (~(l2if_channel_disabled == l2if_fifo_ent7[8])))
    l2if_rd_req_id <= mux((l2if_channel_disabled & ch0_dp_data_valid_d1), ch0_dram_sctag_rd_req_id, mux(l2if_data_cnt_val, l2if_fifo_ent7[4..2], l2if_rd_id_p1))
    l2if_pa_err_val <= ((l2if_data_cnt_val & l2if_fifo_ent7[7]) | (l2if_dummy_data_cnt_val & l2if_split_rd_addr[32]))
    l2if_fifo_reset <= ((l2if_data_cnt == lit(3, width: 2)) & l2if_data_cnt_val)
    l2if_scrb_val <= (l2if_data_cnt_val & l2if_fifo_ent7[5])
    l2if_scrb_val_d3_in <= (l2if_scrb_val_d2 & (~(l2if_dram_tx_sync & l2if_scrb_val_d3)))
    l2if_scrb_val_en <= (l2if_scrb_val_d3_in | (l2if_dram_tx_sync & l2if_scrb_val_d3))
    l2if_addr_par_xor_ecc <= mux((~dp_data_valid_d1), lit(0, width: 32), (l2if_rd_ecc_p1 ^ l2if_addr_parity.replicate(32)))
    l2if_data <= mux((~dp_data_valid_d1), lit(0, width: 256), l2if_rd_data_p1)
    ecc_multi_hi_err_qual <= mux(l2if_data_valid_d2, ecc_multi_hi_err, lit(0, width: 1))
    ecc_single_hi_err_qual <= mux(l2if_data_valid_d2, ecc_single_hi_err, lit(0, width: 1))
    ecc_multi_lo_err_qual <= mux(l2if_data_valid_d2, ecc_multi_lo_err, lit(0, width: 1))
    ecc_single_lo_err_qual <= mux(l2if_data_valid_d2, ecc_single_lo_err, lit(0, width: 1))
    ecc_cor_hi_data_d1 <= mux(l2if_data_valid_d3, ecc_cor_mux_hi_data, lit(0, width: 128))
    ecc_cor_lo_data_d1 <= mux(l2if_data_valid_d3, ecc_cor_mux_lo_data, lit(0, width: 128))
    l2if_data_first_chunk_in <= (~l2if_data_first_chunk)
    l2if_ecc_cor_data <= mux((l2if_channel_disabled & other_ch_dp_data_valid_d2), ch0_dram_sctag_data, mux(l2if_data_first_chunk, ecc_cor_hi_data_d1, l2if_rd_data_d1))
    _l2if_gen_ecc_44 = (((ecc_cor_hi_data_d1[96] ^ ecc_cor_hi_data_d1[97]) ^ ecc_cor_hi_data_d1[98]) ^ ecc_cor_hi_data_d1[100])
    _l2if_gen_ecc_45 = (((_l2if_gen_ecc_44 ^ ecc_cor_hi_data_d1[101]) ^ ecc_cor_hi_data_d1[103]) ^ ecc_cor_hi_data_d1[106])
    _l2if_gen_ecc_46 = (((_l2if_gen_ecc_45 ^ ecc_cor_hi_data_d1[107]) ^ ecc_cor_hi_data_d1[108]) ^ ecc_cor_hi_data_d1[110])
    _l2if_gen_ecc_47 = (((_l2if_gen_ecc_46 ^ ecc_cor_hi_data_d1[113]) ^ ecc_cor_hi_data_d1[114]) ^ ecc_cor_hi_data_d1[117])
    _l2if_gen_ecc_48 = (((_l2if_gen_ecc_47 ^ ecc_cor_hi_data_d1[119]) ^ ecc_cor_hi_data_d1[120]) ^ ecc_cor_hi_data_d1[122])
    _l2if_gen_ecc_49 = (((ecc_cor_hi_data_d1[96] ^ ecc_cor_hi_data_d1[97]) ^ ecc_cor_hi_data_d1[99]) ^ ecc_cor_hi_data_d1[100])
    _l2if_gen_ecc_50 = (((_l2if_gen_ecc_49 ^ ecc_cor_hi_data_d1[102]) ^ ecc_cor_hi_data_d1[104]) ^ ecc_cor_hi_data_d1[106])
    _l2if_gen_ecc_51 = (((_l2if_gen_ecc_50 ^ ecc_cor_hi_data_d1[107]) ^ ecc_cor_hi_data_d1[109]) ^ ecc_cor_hi_data_d1[111])
    _l2if_gen_ecc_52 = (((_l2if_gen_ecc_51 ^ ecc_cor_hi_data_d1[113]) ^ ecc_cor_hi_data_d1[115]) ^ ecc_cor_hi_data_d1[117])
    _l2if_gen_ecc_53 = (((_l2if_gen_ecc_52 ^ ecc_cor_hi_data_d1[119]) ^ ecc_cor_hi_data_d1[121]) ^ ecc_cor_hi_data_d1[122])
    _l2if_gen_ecc_54 = cat(lit(0, width: 6), ((_l2if_gen_ecc_53 ^ ecc_cor_hi_data_d1[124]) ^ ecc_cor_hi_data_d1[126]))[6..2]
    _l2if_gen_ecc_55 = (((ecc_cor_hi_data_d1[96] ^ ecc_cor_hi_data_d1[98]) ^ ecc_cor_hi_data_d1[99]) ^ ecc_cor_hi_data_d1[101])
    _l2if_gen_ecc_56 = (((_l2if_gen_ecc_55 ^ ecc_cor_hi_data_d1[102]) ^ ecc_cor_hi_data_d1[105]) ^ ecc_cor_hi_data_d1[106])
    _l2if_gen_ecc_57 = (((_l2if_gen_ecc_56 ^ ecc_cor_hi_data_d1[108]) ^ ecc_cor_hi_data_d1[109]) ^ ecc_cor_hi_data_d1[112])
    _l2if_gen_ecc_58 = (((_l2if_gen_ecc_57 ^ ecc_cor_hi_data_d1[113]) ^ ecc_cor_hi_data_d1[116]) ^ ecc_cor_hi_data_d1[117])
    _l2if_gen_ecc_59 = (((_l2if_gen_ecc_58 ^ ecc_cor_hi_data_d1[120]) ^ ecc_cor_hi_data_d1[121]) ^ ecc_cor_hi_data_d1[123])
    _l2if_gen_ecc_60 = cat(lit(0, width: 6), ((_l2if_gen_ecc_53 ^ ecc_cor_hi_data_d1[124]) ^ ecc_cor_hi_data_d1[126]))[0]
    _l2if_gen_ecc_61 = cat(
      _l2if_gen_ecc_54, ((_l2if_gen_ecc_59 ^ ecc_cor_hi_data_d1[124]) ^ ecc_cor_hi_data_d1[127]),
      _l2if_gen_ecc_60
    )
    _l2if_gen_ecc_62 = (((ecc_cor_hi_data_d1[97] ^ ecc_cor_hi_data_d1[98]) ^ ecc_cor_hi_data_d1[99]) ^ ecc_cor_hi_data_d1[103])
    _l2if_gen_ecc_63 = (((_l2if_gen_ecc_62 ^ ecc_cor_hi_data_d1[104]) ^ ecc_cor_hi_data_d1[105]) ^ ecc_cor_hi_data_d1[106])
    _l2if_gen_ecc_64 = (((_l2if_gen_ecc_63 ^ ecc_cor_hi_data_d1[110]) ^ ecc_cor_hi_data_d1[111]) ^ ecc_cor_hi_data_d1[112])
    _l2if_gen_ecc_65 = (((_l2if_gen_ecc_64 ^ ecc_cor_hi_data_d1[113]) ^ ecc_cor_hi_data_d1[118]) ^ ecc_cor_hi_data_d1[119])
    _l2if_gen_ecc_66 = (((_l2if_gen_ecc_65 ^ ecc_cor_hi_data_d1[120]) ^ ecc_cor_hi_data_d1[121]) ^ ecc_cor_hi_data_d1[125])
    _l2if_gen_ecc_67 = cat(
      _l2if_gen_ecc_61[6..3],
      ((_l2if_gen_ecc_66 ^ ecc_cor_hi_data_d1[126]) ^ ecc_cor_hi_data_d1[127]),
      _l2if_gen_ecc_61[1..0]
    )
    _l2if_gen_ecc_68 = (((ecc_cor_hi_data_d1[100] ^ ecc_cor_hi_data_d1[101]) ^ ecc_cor_hi_data_d1[102]) ^ ecc_cor_hi_data_d1[103])
    _l2if_gen_ecc_69 = (((_l2if_gen_ecc_68 ^ ecc_cor_hi_data_d1[104]) ^ ecc_cor_hi_data_d1[105]) ^ ecc_cor_hi_data_d1[106])
    _l2if_gen_ecc_70 = (((_l2if_gen_ecc_69 ^ ecc_cor_hi_data_d1[114]) ^ ecc_cor_hi_data_d1[115]) ^ ecc_cor_hi_data_d1[116])
    _l2if_gen_ecc_71 = (((_l2if_gen_ecc_70 ^ ecc_cor_hi_data_d1[117]) ^ ecc_cor_hi_data_d1[118]) ^ ecc_cor_hi_data_d1[119])
    _l2if_gen_ecc_72 = cat(
      _l2if_gen_ecc_67[6..4],
      ((_l2if_gen_ecc_71 ^ ecc_cor_hi_data_d1[120]) ^ ecc_cor_hi_data_d1[121]),
      _l2if_gen_ecc_67[2..0]
    )
    _l2if_gen_ecc_73 = (((ecc_cor_hi_data_d1[107] ^ ecc_cor_hi_data_d1[108]) ^ ecc_cor_hi_data_d1[109]) ^ ecc_cor_hi_data_d1[110])
    _l2if_gen_ecc_74 = (((_l2if_gen_ecc_73 ^ ecc_cor_hi_data_d1[111]) ^ ecc_cor_hi_data_d1[112]) ^ ecc_cor_hi_data_d1[113])
    _l2if_gen_ecc_75 = (((_l2if_gen_ecc_74 ^ ecc_cor_hi_data_d1[114]) ^ ecc_cor_hi_data_d1[115]) ^ ecc_cor_hi_data_d1[116])
    _l2if_gen_ecc_76 = (((_l2if_gen_ecc_75 ^ ecc_cor_hi_data_d1[117]) ^ ecc_cor_hi_data_d1[118]) ^ ecc_cor_hi_data_d1[119])
    _l2if_gen_ecc_77 = cat(
      _l2if_gen_ecc_72[6..5],
      ((_l2if_gen_ecc_76 ^ ecc_cor_hi_data_d1[120]) ^ ecc_cor_hi_data_d1[121]),
      _l2if_gen_ecc_72[3..0]
    )
    _l2if_gen_ecc_78 = (((ecc_cor_hi_data_d1[122] ^ ecc_cor_hi_data_d1[123]) ^ ecc_cor_hi_data_d1[124]) ^ ecc_cor_hi_data_d1[125])
    _l2if_gen_ecc_79 = cat(
      _l2if_gen_ecc_77[6], ((_l2if_gen_ecc_78 ^ ecc_cor_hi_data_d1[126]) ^ ecc_cor_hi_data_d1[127]),
      _l2if_gen_ecc_77[4..0]
    )
    _l2if_gen_ecc_80 = cat(
      ((_l2if_gen_ecc_48 ^ ecc_cor_hi_data_d1[123]) ^ ecc_cor_hi_data_d1[125]),
      _l2if_gen_ecc_79[5..2]
    )
    _l2if_gen_ecc_81 = (((ecc_cor_hi_data_d1[64] ^ ecc_cor_hi_data_d1[65]) ^ ecc_cor_hi_data_d1[66]) ^ ecc_cor_hi_data_d1[68])
    _l2if_gen_ecc_82 = (((_l2if_gen_ecc_81 ^ ecc_cor_hi_data_d1[69]) ^ ecc_cor_hi_data_d1[71]) ^ ecc_cor_hi_data_d1[74])
    _l2if_gen_ecc_83 = (((_l2if_gen_ecc_82 ^ ecc_cor_hi_data_d1[75]) ^ ecc_cor_hi_data_d1[76]) ^ ecc_cor_hi_data_d1[78])
    _l2if_gen_ecc_84 = (((_l2if_gen_ecc_83 ^ ecc_cor_hi_data_d1[81]) ^ ecc_cor_hi_data_d1[82]) ^ ecc_cor_hi_data_d1[85])
    _l2if_gen_ecc_85 = (((_l2if_gen_ecc_84 ^ ecc_cor_hi_data_d1[87]) ^ ecc_cor_hi_data_d1[88]) ^ ecc_cor_hi_data_d1[90])
    _l2if_gen_ecc_86 = (((ecc_cor_hi_data_d1[64] ^ ecc_cor_hi_data_d1[65]) ^ ecc_cor_hi_data_d1[67]) ^ ecc_cor_hi_data_d1[68])
    _l2if_gen_ecc_87 = (((_l2if_gen_ecc_86 ^ ecc_cor_hi_data_d1[70]) ^ ecc_cor_hi_data_d1[72]) ^ ecc_cor_hi_data_d1[74])
    _l2if_gen_ecc_88 = (((_l2if_gen_ecc_87 ^ ecc_cor_hi_data_d1[75]) ^ ecc_cor_hi_data_d1[77]) ^ ecc_cor_hi_data_d1[79])
    _l2if_gen_ecc_89 = (((_l2if_gen_ecc_88 ^ ecc_cor_hi_data_d1[81]) ^ ecc_cor_hi_data_d1[83]) ^ ecc_cor_hi_data_d1[85])
    _l2if_gen_ecc_90 = (((_l2if_gen_ecc_89 ^ ecc_cor_hi_data_d1[87]) ^ ecc_cor_hi_data_d1[89]) ^ ecc_cor_hi_data_d1[90])
    _l2if_gen_ecc_91 = cat(lit(0, width: 6), ((_l2if_gen_ecc_90 ^ ecc_cor_hi_data_d1[92]) ^ ecc_cor_hi_data_d1[94]))[6..2]
    _l2if_gen_ecc_92 = (((ecc_cor_hi_data_d1[64] ^ ecc_cor_hi_data_d1[66]) ^ ecc_cor_hi_data_d1[67]) ^ ecc_cor_hi_data_d1[69])
    _l2if_gen_ecc_93 = (((_l2if_gen_ecc_92 ^ ecc_cor_hi_data_d1[70]) ^ ecc_cor_hi_data_d1[73]) ^ ecc_cor_hi_data_d1[74])
    _l2if_gen_ecc_94 = (((_l2if_gen_ecc_93 ^ ecc_cor_hi_data_d1[76]) ^ ecc_cor_hi_data_d1[77]) ^ ecc_cor_hi_data_d1[80])
    _l2if_gen_ecc_95 = (((_l2if_gen_ecc_94 ^ ecc_cor_hi_data_d1[81]) ^ ecc_cor_hi_data_d1[84]) ^ ecc_cor_hi_data_d1[85])
    _l2if_gen_ecc_96 = (((_l2if_gen_ecc_95 ^ ecc_cor_hi_data_d1[88]) ^ ecc_cor_hi_data_d1[89]) ^ ecc_cor_hi_data_d1[91])
    _l2if_gen_ecc_97 = cat(lit(0, width: 6), ((_l2if_gen_ecc_90 ^ ecc_cor_hi_data_d1[92]) ^ ecc_cor_hi_data_d1[94]))[0]
    _l2if_gen_ecc_98 = cat(
      _l2if_gen_ecc_91, ((_l2if_gen_ecc_96 ^ ecc_cor_hi_data_d1[92]) ^ ecc_cor_hi_data_d1[95]),
      _l2if_gen_ecc_97
    )
    _l2if_gen_ecc_99 = (((ecc_cor_hi_data_d1[65] ^ ecc_cor_hi_data_d1[66]) ^ ecc_cor_hi_data_d1[67]) ^ ecc_cor_hi_data_d1[71])
    _l2if_gen_ecc_100 = (((_l2if_gen_ecc_99 ^ ecc_cor_hi_data_d1[72]) ^ ecc_cor_hi_data_d1[73]) ^ ecc_cor_hi_data_d1[74])
    _l2if_gen_ecc_101 = (((_l2if_gen_ecc_100 ^ ecc_cor_hi_data_d1[78]) ^ ecc_cor_hi_data_d1[79]) ^ ecc_cor_hi_data_d1[80])
    _l2if_gen_ecc_102 = (((_l2if_gen_ecc_101 ^ ecc_cor_hi_data_d1[81]) ^ ecc_cor_hi_data_d1[86]) ^ ecc_cor_hi_data_d1[87])
    _l2if_gen_ecc_103 = (((_l2if_gen_ecc_102 ^ ecc_cor_hi_data_d1[88]) ^ ecc_cor_hi_data_d1[89]) ^ ecc_cor_hi_data_d1[93])
    _l2if_gen_ecc_104 = cat(
      _l2if_gen_ecc_98[6..3], ((_l2if_gen_ecc_103 ^ ecc_cor_hi_data_d1[94]) ^ ecc_cor_hi_data_d1[95]),
      _l2if_gen_ecc_98[1..0]
    )
    _l2if_gen_ecc_105 = (((ecc_cor_hi_data_d1[68] ^ ecc_cor_hi_data_d1[69]) ^ ecc_cor_hi_data_d1[70]) ^ ecc_cor_hi_data_d1[71])
    _l2if_gen_ecc_106 = (((_l2if_gen_ecc_105 ^ ecc_cor_hi_data_d1[72]) ^ ecc_cor_hi_data_d1[73]) ^ ecc_cor_hi_data_d1[74])
    _l2if_gen_ecc_107 = (((_l2if_gen_ecc_106 ^ ecc_cor_hi_data_d1[82]) ^ ecc_cor_hi_data_d1[83]) ^ ecc_cor_hi_data_d1[84])
    _l2if_gen_ecc_108 = (((_l2if_gen_ecc_107 ^ ecc_cor_hi_data_d1[85]) ^ ecc_cor_hi_data_d1[86]) ^ ecc_cor_hi_data_d1[87])
    _l2if_gen_ecc_109 = cat(
      _l2if_gen_ecc_104[6..4],
      ((_l2if_gen_ecc_108 ^ ecc_cor_hi_data_d1[88]) ^ ecc_cor_hi_data_d1[89]),
      _l2if_gen_ecc_104[2..0]
    )
    _l2if_gen_ecc_110 = (((ecc_cor_hi_data_d1[75] ^ ecc_cor_hi_data_d1[76]) ^ ecc_cor_hi_data_d1[77]) ^ ecc_cor_hi_data_d1[78])
    _l2if_gen_ecc_111 = (((_l2if_gen_ecc_110 ^ ecc_cor_hi_data_d1[79]) ^ ecc_cor_hi_data_d1[80]) ^ ecc_cor_hi_data_d1[81])
    _l2if_gen_ecc_112 = (((_l2if_gen_ecc_111 ^ ecc_cor_hi_data_d1[82]) ^ ecc_cor_hi_data_d1[83]) ^ ecc_cor_hi_data_d1[84])
    _l2if_gen_ecc_113 = (((_l2if_gen_ecc_112 ^ ecc_cor_hi_data_d1[85]) ^ ecc_cor_hi_data_d1[86]) ^ ecc_cor_hi_data_d1[87])
    _l2if_gen_ecc_114 = cat(
      _l2if_gen_ecc_109[6..5],
      ((_l2if_gen_ecc_113 ^ ecc_cor_hi_data_d1[88]) ^ ecc_cor_hi_data_d1[89]),
      _l2if_gen_ecc_109[3..0]
    )
    _l2if_gen_ecc_115 = (((ecc_cor_hi_data_d1[90] ^ ecc_cor_hi_data_d1[91]) ^ ecc_cor_hi_data_d1[92]) ^ ecc_cor_hi_data_d1[93])
    _l2if_gen_ecc_116 = cat(
      _l2if_gen_ecc_114[6], ((_l2if_gen_ecc_115 ^ ecc_cor_hi_data_d1[94]) ^ ecc_cor_hi_data_d1[95]),
      _l2if_gen_ecc_114[4..0]
    )
    _l2if_gen_ecc_117 = cat(
      ((_l2if_gen_ecc_85 ^ ecc_cor_hi_data_d1[91]) ^ ecc_cor_hi_data_d1[93]), _l2if_gen_ecc_116[5..2]
    )
    _l2if_gen_ecc_118 = (((ecc_cor_hi_data_d1[32] ^ ecc_cor_hi_data_d1[33]) ^ ecc_cor_hi_data_d1[34]) ^ ecc_cor_hi_data_d1[36])
    _l2if_gen_ecc_119 = (((_l2if_gen_ecc_118 ^ ecc_cor_hi_data_d1[37]) ^ ecc_cor_hi_data_d1[39]) ^ ecc_cor_hi_data_d1[42])
    _l2if_gen_ecc_120 = (((_l2if_gen_ecc_119 ^ ecc_cor_hi_data_d1[43]) ^ ecc_cor_hi_data_d1[44]) ^ ecc_cor_hi_data_d1[46])
    _l2if_gen_ecc_121 = (((_l2if_gen_ecc_120 ^ ecc_cor_hi_data_d1[49]) ^ ecc_cor_hi_data_d1[50]) ^ ecc_cor_hi_data_d1[53])
    _l2if_gen_ecc_122 = (((_l2if_gen_ecc_121 ^ ecc_cor_hi_data_d1[55]) ^ ecc_cor_hi_data_d1[56]) ^ ecc_cor_hi_data_d1[58])
    _l2if_gen_ecc_123 = (((ecc_cor_hi_data_d1[32] ^ ecc_cor_hi_data_d1[33]) ^ ecc_cor_hi_data_d1[35]) ^ ecc_cor_hi_data_d1[36])
    _l2if_gen_ecc_124 = (((_l2if_gen_ecc_123 ^ ecc_cor_hi_data_d1[38]) ^ ecc_cor_hi_data_d1[40]) ^ ecc_cor_hi_data_d1[42])
    _l2if_gen_ecc_125 = (((_l2if_gen_ecc_124 ^ ecc_cor_hi_data_d1[43]) ^ ecc_cor_hi_data_d1[45]) ^ ecc_cor_hi_data_d1[47])
    _l2if_gen_ecc_126 = (((_l2if_gen_ecc_125 ^ ecc_cor_hi_data_d1[49]) ^ ecc_cor_hi_data_d1[51]) ^ ecc_cor_hi_data_d1[53])
    _l2if_gen_ecc_127 = (((_l2if_gen_ecc_126 ^ ecc_cor_hi_data_d1[55]) ^ ecc_cor_hi_data_d1[57]) ^ ecc_cor_hi_data_d1[58])
    _l2if_gen_ecc_128 = cat(lit(0, width: 6), ((_l2if_gen_ecc_127 ^ ecc_cor_hi_data_d1[60]) ^ ecc_cor_hi_data_d1[62]))[6..2]
    _l2if_gen_ecc_129 = (((ecc_cor_hi_data_d1[32] ^ ecc_cor_hi_data_d1[34]) ^ ecc_cor_hi_data_d1[35]) ^ ecc_cor_hi_data_d1[37])
    _l2if_gen_ecc_130 = (((_l2if_gen_ecc_129 ^ ecc_cor_hi_data_d1[38]) ^ ecc_cor_hi_data_d1[41]) ^ ecc_cor_hi_data_d1[42])
    _l2if_gen_ecc_131 = (((_l2if_gen_ecc_130 ^ ecc_cor_hi_data_d1[44]) ^ ecc_cor_hi_data_d1[45]) ^ ecc_cor_hi_data_d1[48])
    _l2if_gen_ecc_132 = (((_l2if_gen_ecc_131 ^ ecc_cor_hi_data_d1[49]) ^ ecc_cor_hi_data_d1[52]) ^ ecc_cor_hi_data_d1[53])
    _l2if_gen_ecc_133 = (((_l2if_gen_ecc_132 ^ ecc_cor_hi_data_d1[56]) ^ ecc_cor_hi_data_d1[57]) ^ ecc_cor_hi_data_d1[59])
    _l2if_gen_ecc_134 = cat(lit(0, width: 6), ((_l2if_gen_ecc_127 ^ ecc_cor_hi_data_d1[60]) ^ ecc_cor_hi_data_d1[62]))[0]
    _l2if_gen_ecc_135 = cat(
      _l2if_gen_ecc_128, ((_l2if_gen_ecc_133 ^ ecc_cor_hi_data_d1[60]) ^ ecc_cor_hi_data_d1[63]),
      _l2if_gen_ecc_134
    )
    _l2if_gen_ecc_136 = (((ecc_cor_hi_data_d1[33] ^ ecc_cor_hi_data_d1[34]) ^ ecc_cor_hi_data_d1[35]) ^ ecc_cor_hi_data_d1[39])
    _l2if_gen_ecc_137 = (((_l2if_gen_ecc_136 ^ ecc_cor_hi_data_d1[40]) ^ ecc_cor_hi_data_d1[41]) ^ ecc_cor_hi_data_d1[42])
    _l2if_gen_ecc_138 = (((_l2if_gen_ecc_137 ^ ecc_cor_hi_data_d1[46]) ^ ecc_cor_hi_data_d1[47]) ^ ecc_cor_hi_data_d1[48])
    _l2if_gen_ecc_139 = (((_l2if_gen_ecc_138 ^ ecc_cor_hi_data_d1[49]) ^ ecc_cor_hi_data_d1[54]) ^ ecc_cor_hi_data_d1[55])
    _l2if_gen_ecc_140 = (((_l2if_gen_ecc_139 ^ ecc_cor_hi_data_d1[56]) ^ ecc_cor_hi_data_d1[57]) ^ ecc_cor_hi_data_d1[61])
    _l2if_gen_ecc_141 = cat(
      _l2if_gen_ecc_135[6..3],
      ((_l2if_gen_ecc_140 ^ ecc_cor_hi_data_d1[62]) ^ ecc_cor_hi_data_d1[63]),
      _l2if_gen_ecc_135[1..0]
    )
    _l2if_gen_ecc_142 = (((ecc_cor_hi_data_d1[36] ^ ecc_cor_hi_data_d1[37]) ^ ecc_cor_hi_data_d1[38]) ^ ecc_cor_hi_data_d1[39])
    _l2if_gen_ecc_143 = (((_l2if_gen_ecc_142 ^ ecc_cor_hi_data_d1[40]) ^ ecc_cor_hi_data_d1[41]) ^ ecc_cor_hi_data_d1[42])
    _l2if_gen_ecc_144 = (((_l2if_gen_ecc_143 ^ ecc_cor_hi_data_d1[50]) ^ ecc_cor_hi_data_d1[51]) ^ ecc_cor_hi_data_d1[52])
    _l2if_gen_ecc_145 = (((_l2if_gen_ecc_144 ^ ecc_cor_hi_data_d1[53]) ^ ecc_cor_hi_data_d1[54]) ^ ecc_cor_hi_data_d1[55])
    _l2if_gen_ecc_146 = cat(
      _l2if_gen_ecc_141[6..4],
      ((_l2if_gen_ecc_145 ^ ecc_cor_hi_data_d1[56]) ^ ecc_cor_hi_data_d1[57]),
      _l2if_gen_ecc_141[2..0]
    )
    _l2if_gen_ecc_147 = (((ecc_cor_hi_data_d1[43] ^ ecc_cor_hi_data_d1[44]) ^ ecc_cor_hi_data_d1[45]) ^ ecc_cor_hi_data_d1[46])
    _l2if_gen_ecc_148 = (((_l2if_gen_ecc_147 ^ ecc_cor_hi_data_d1[47]) ^ ecc_cor_hi_data_d1[48]) ^ ecc_cor_hi_data_d1[49])
    _l2if_gen_ecc_149 = (((_l2if_gen_ecc_148 ^ ecc_cor_hi_data_d1[50]) ^ ecc_cor_hi_data_d1[51]) ^ ecc_cor_hi_data_d1[52])
    _l2if_gen_ecc_150 = (((_l2if_gen_ecc_149 ^ ecc_cor_hi_data_d1[53]) ^ ecc_cor_hi_data_d1[54]) ^ ecc_cor_hi_data_d1[55])
    _l2if_gen_ecc_151 = cat(
      _l2if_gen_ecc_146[6..5],
      ((_l2if_gen_ecc_150 ^ ecc_cor_hi_data_d1[56]) ^ ecc_cor_hi_data_d1[57]),
      _l2if_gen_ecc_146[3..0]
    )
    _l2if_gen_ecc_152 = (((ecc_cor_hi_data_d1[58] ^ ecc_cor_hi_data_d1[59]) ^ ecc_cor_hi_data_d1[60]) ^ ecc_cor_hi_data_d1[61])
    _l2if_gen_ecc_153 = cat(
      _l2if_gen_ecc_151[6], ((_l2if_gen_ecc_152 ^ ecc_cor_hi_data_d1[62]) ^ ecc_cor_hi_data_d1[63]),
      _l2if_gen_ecc_151[4..0]
    )
    _l2if_gen_ecc_154 = cat(
      ((_l2if_gen_ecc_122 ^ ecc_cor_hi_data_d1[59]) ^ ecc_cor_hi_data_d1[61]),
      _l2if_gen_ecc_153[5..2]
    )
    _l2if_gen_ecc_155 = (((ecc_cor_hi_data_d1[0] ^ ecc_cor_hi_data_d1[1]) ^ ecc_cor_hi_data_d1[2]) ^ ecc_cor_hi_data_d1[4])
    _l2if_gen_ecc_156 = (((_l2if_gen_ecc_155 ^ ecc_cor_hi_data_d1[5]) ^ ecc_cor_hi_data_d1[7]) ^ ecc_cor_hi_data_d1[10])
    _l2if_gen_ecc_157 = (((_l2if_gen_ecc_156 ^ ecc_cor_hi_data_d1[11]) ^ ecc_cor_hi_data_d1[12]) ^ ecc_cor_hi_data_d1[14])
    _l2if_gen_ecc_158 = (((_l2if_gen_ecc_157 ^ ecc_cor_hi_data_d1[17]) ^ ecc_cor_hi_data_d1[18]) ^ ecc_cor_hi_data_d1[21])
    _l2if_gen_ecc_159 = (((_l2if_gen_ecc_158 ^ ecc_cor_hi_data_d1[23]) ^ ecc_cor_hi_data_d1[24]) ^ ecc_cor_hi_data_d1[26])
    _l2if_gen_ecc_160 = (((ecc_cor_hi_data_d1[0] ^ ecc_cor_hi_data_d1[1]) ^ ecc_cor_hi_data_d1[3]) ^ ecc_cor_hi_data_d1[4])
    _l2if_gen_ecc_161 = (((_l2if_gen_ecc_160 ^ ecc_cor_hi_data_d1[6]) ^ ecc_cor_hi_data_d1[8]) ^ ecc_cor_hi_data_d1[10])
    _l2if_gen_ecc_162 = (((_l2if_gen_ecc_161 ^ ecc_cor_hi_data_d1[11]) ^ ecc_cor_hi_data_d1[13]) ^ ecc_cor_hi_data_d1[15])
    _l2if_gen_ecc_163 = (((_l2if_gen_ecc_162 ^ ecc_cor_hi_data_d1[17]) ^ ecc_cor_hi_data_d1[19]) ^ ecc_cor_hi_data_d1[21])
    _l2if_gen_ecc_164 = (((_l2if_gen_ecc_163 ^ ecc_cor_hi_data_d1[23]) ^ ecc_cor_hi_data_d1[25]) ^ ecc_cor_hi_data_d1[26])
    _l2if_gen_ecc_165 = cat(lit(0, width: 6), ((_l2if_gen_ecc_164 ^ ecc_cor_hi_data_d1[28]) ^ ecc_cor_hi_data_d1[30]))[6..2]
    _l2if_gen_ecc_166 = (((ecc_cor_hi_data_d1[0] ^ ecc_cor_hi_data_d1[2]) ^ ecc_cor_hi_data_d1[3]) ^ ecc_cor_hi_data_d1[5])
    _l2if_gen_ecc_167 = (((_l2if_gen_ecc_166 ^ ecc_cor_hi_data_d1[6]) ^ ecc_cor_hi_data_d1[9]) ^ ecc_cor_hi_data_d1[10])
    _l2if_gen_ecc_168 = (((_l2if_gen_ecc_167 ^ ecc_cor_hi_data_d1[12]) ^ ecc_cor_hi_data_d1[13]) ^ ecc_cor_hi_data_d1[16])
    _l2if_gen_ecc_169 = (((_l2if_gen_ecc_168 ^ ecc_cor_hi_data_d1[17]) ^ ecc_cor_hi_data_d1[20]) ^ ecc_cor_hi_data_d1[21])
    _l2if_gen_ecc_170 = (((_l2if_gen_ecc_169 ^ ecc_cor_hi_data_d1[24]) ^ ecc_cor_hi_data_d1[25]) ^ ecc_cor_hi_data_d1[27])
    _l2if_gen_ecc_171 = cat(lit(0, width: 6), ((_l2if_gen_ecc_164 ^ ecc_cor_hi_data_d1[28]) ^ ecc_cor_hi_data_d1[30]))[0]
    _l2if_gen_ecc_172 = cat(
      _l2if_gen_ecc_165, ((_l2if_gen_ecc_170 ^ ecc_cor_hi_data_d1[28]) ^ ecc_cor_hi_data_d1[31]),
      _l2if_gen_ecc_171
    )
    _l2if_gen_ecc_173 = (((ecc_cor_hi_data_d1[1] ^ ecc_cor_hi_data_d1[2]) ^ ecc_cor_hi_data_d1[3]) ^ ecc_cor_hi_data_d1[7])
    _l2if_gen_ecc_174 = (((_l2if_gen_ecc_173 ^ ecc_cor_hi_data_d1[8]) ^ ecc_cor_hi_data_d1[9]) ^ ecc_cor_hi_data_d1[10])
    _l2if_gen_ecc_175 = (((_l2if_gen_ecc_174 ^ ecc_cor_hi_data_d1[14]) ^ ecc_cor_hi_data_d1[15]) ^ ecc_cor_hi_data_d1[16])
    _l2if_gen_ecc_176 = (((_l2if_gen_ecc_175 ^ ecc_cor_hi_data_d1[17]) ^ ecc_cor_hi_data_d1[22]) ^ ecc_cor_hi_data_d1[23])
    _l2if_gen_ecc_177 = (((_l2if_gen_ecc_176 ^ ecc_cor_hi_data_d1[24]) ^ ecc_cor_hi_data_d1[25]) ^ ecc_cor_hi_data_d1[29])
    _l2if_gen_ecc_178 = cat(
      _l2if_gen_ecc_172[6..3],
      ((_l2if_gen_ecc_177 ^ ecc_cor_hi_data_d1[30]) ^ ecc_cor_hi_data_d1[31]),
      _l2if_gen_ecc_172[1..0]
    )
    _l2if_gen_ecc_179 = (((ecc_cor_hi_data_d1[4] ^ ecc_cor_hi_data_d1[5]) ^ ecc_cor_hi_data_d1[6]) ^ ecc_cor_hi_data_d1[7])
    _l2if_gen_ecc_180 = (((_l2if_gen_ecc_179 ^ ecc_cor_hi_data_d1[8]) ^ ecc_cor_hi_data_d1[9]) ^ ecc_cor_hi_data_d1[10])
    _l2if_gen_ecc_181 = (((_l2if_gen_ecc_180 ^ ecc_cor_hi_data_d1[18]) ^ ecc_cor_hi_data_d1[19]) ^ ecc_cor_hi_data_d1[20])
    _l2if_gen_ecc_182 = (((_l2if_gen_ecc_181 ^ ecc_cor_hi_data_d1[21]) ^ ecc_cor_hi_data_d1[22]) ^ ecc_cor_hi_data_d1[23])
    _l2if_gen_ecc_183 = cat(
      _l2if_gen_ecc_178[6..4],
      ((_l2if_gen_ecc_182 ^ ecc_cor_hi_data_d1[24]) ^ ecc_cor_hi_data_d1[25]),
      _l2if_gen_ecc_178[2..0]
    )
    _l2if_gen_ecc_184 = (((ecc_cor_hi_data_d1[11] ^ ecc_cor_hi_data_d1[12]) ^ ecc_cor_hi_data_d1[13]) ^ ecc_cor_hi_data_d1[14])
    _l2if_gen_ecc_185 = (((_l2if_gen_ecc_184 ^ ecc_cor_hi_data_d1[15]) ^ ecc_cor_hi_data_d1[16]) ^ ecc_cor_hi_data_d1[17])
    _l2if_gen_ecc_186 = (((_l2if_gen_ecc_185 ^ ecc_cor_hi_data_d1[18]) ^ ecc_cor_hi_data_d1[19]) ^ ecc_cor_hi_data_d1[20])
    _l2if_gen_ecc_187 = (((_l2if_gen_ecc_186 ^ ecc_cor_hi_data_d1[21]) ^ ecc_cor_hi_data_d1[22]) ^ ecc_cor_hi_data_d1[23])
    _l2if_gen_ecc_188 = cat(
      _l2if_gen_ecc_183[6..5],
      ((_l2if_gen_ecc_187 ^ ecc_cor_hi_data_d1[24]) ^ ecc_cor_hi_data_d1[25]),
      _l2if_gen_ecc_183[3..0]
    )
    _l2if_gen_ecc_189 = (((ecc_cor_hi_data_d1[26] ^ ecc_cor_hi_data_d1[27]) ^ ecc_cor_hi_data_d1[28]) ^ ecc_cor_hi_data_d1[29])
    _l2if_gen_ecc_190 = cat(
      _l2if_gen_ecc_188[6], ((_l2if_gen_ecc_189 ^ ecc_cor_hi_data_d1[30]) ^ ecc_cor_hi_data_d1[31]),
      _l2if_gen_ecc_188[4..0]
    )
    _l2if_gen_ecc_191 = cat(
      ((_l2if_gen_ecc_159 ^ ecc_cor_hi_data_d1[27]) ^ ecc_cor_hi_data_d1[29]),
      _l2if_gen_ecc_190[5..2]
    )
    _l2if_gen_ecc_192 = cat(
      _l2if_gen_ecc_80, (l2if_mecc_err_partial.replicate(2) ^ _l2if_gen_ecc_79[1..0]),
      _l2if_gen_ecc_117, (l2if_mecc_err_partial.replicate(2) ^ _l2if_gen_ecc_116[1..0]),
      _l2if_gen_ecc_154, (l2if_mecc_err_partial.replicate(2) ^ _l2if_gen_ecc_153[1..0]),
      _l2if_gen_ecc_191, (l2if_mecc_err_partial.replicate(2) ^ _l2if_gen_ecc_190[1..0])
    )
    _l2if_gen_ecc_193 = cat(
      l2if_rd_ecc_lo_d1[27..23], (l2if_mecc_err_partial.replicate(2) ^ l2if_rd_ecc_lo_d1[22..21]),
      l2if_rd_ecc_lo_d1[20..16], (l2if_mecc_err_partial.replicate(2) ^ l2if_rd_ecc_lo_d1[15..14]),
      l2if_rd_ecc_lo_d1[13..9], (l2if_mecc_err_partial.replicate(2) ^ l2if_rd_ecc_lo_d1[8..7]),
      l2if_rd_ecc_lo_d1[6..2], (l2if_mecc_err_partial.replicate(2) ^ l2if_rd_ecc_lo_d1[1..0])
    )
    l2if_gen_ecc <= mux((l2if_channel_disabled & other_ch_dp_data_valid_d2), ch0_dram_sctag_ecc, mux(l2if_data_first_chunk, _l2if_gen_ecc_192, _l2if_gen_ecc_193))
    l2if_pa_err <= mux((l2if_channel_disabled & other_ch_dp_data_valid_d2), ch0_dram_sctag_pa_err, l2if_addr_err_d2)
    l2if_int_mecc_err_partial <= mux(l2if_data_first_chunk, (ecc_multi_hi_err_d1 | l2if_pa_err), (ecc_multi_lo_err_d1 | l2if_pa_err))
    l2if_mecc_err_partial <= mux((l2if_channel_disabled & other_ch_dp_data_valid_d2), ch0_dram_sctag_mecc_err, l2if_int_mecc_err_partial)
    _l2if_secc_err_194 = mux((l2if_channel_disabled & other_ch_dp_data_valid_d2), ch0_dram_sctag_secc_err, mux(l2if_data_first_chunk, ecc_single_hi_err_d1, ecc_single_lo_err_d1))
    l2if_secc_err <= ((~(l2if_mecc_err_partial | l2if_pa_err)) & _l2if_secc_err_194)
    _l2if_err_sts_reg_en6_195 = (((ff_err_sts_bit36_q | ff_err_sts_bit32_q) & (l2if_scrb_data_val | dram_sctag_data_vld_d2)) & (l2if_mecc_err_partial & (~l2if_pa_err)))
    l2if_err_sts_reg_en6 <= (_l2if_err_sts_reg_en6_195 | (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x280, width: 32))))
    _l2if_err_sts_reg_en5_196 = (((ff_err_sts_bit37_q | ff_err_sts_bit33_q) & (l2if_scrb_data_val | dram_sctag_data_vld_d2)) & l2if_secc_err)
    l2if_err_sts_reg_en5 <= (_l2if_err_sts_reg_en5_196 | (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x280, width: 32))))
    l2if_err_sts_reg_en4 <= (((dram_sctag_data_vld_d2 & (~ff_err_sts_bit37_q)) & l2if_secc_err) | (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x280, width: 32))))
    l2if_err_sts_reg_en3 <= (((dram_sctag_data_vld_d2 & (~ff_err_sts_bit36_q)) & (l2if_mecc_err_partial & (~l2if_pa_err))) | (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x280, width: 32))))
    l2if_err_sts_reg_en2 <= (((l2if_scrb_data_val & (~ff_err_sts_bit33_q)) & l2if_secc_err) | (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x280, width: 32))))
    l2if_err_sts_reg_en1 <= (((l2if_scrb_data_val & (~ff_err_sts_bit32_q)) & (l2if_mecc_err_partial & (~l2if_pa_err))) | (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x280, width: 32))))
    l2if_err_sts_reg_en <= ((dram_sctag_data_vld_d2 & l2if_pa_err) | (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x280, width: 32))))
    _l2if_err_sts_reg_en0_197 = ((((~(ff_err_sts_bit32_q | ff_err_sts_bit36_q)) & l2if_mecc_err_partial) & (~l2if_pa_err)) & (l2if_scrb_data_val | dram_sctag_data_vld_d2))
    _l2if_err_sts_reg_en0_198 = ((~(((ff_err_sts_bit32_q | ff_err_sts_bit33_q) | ff_err_sts_bit36_q) | ff_err_sts_bit37_q)) & l2if_secc_err)
    _l2if_err_sts_reg_en0_199 = (_l2if_err_sts_reg_en0_197 | (_l2if_err_sts_reg_en0_198 & (l2if_scrb_data_val | dram_sctag_data_vld_d2)))
    l2if_err_sts_reg_en0 <= (_l2if_err_sts_reg_en0_199 | (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x280, width: 32))))
    err_syn <= mux(l2if_data_first_chunk, l2if_rd_ecc_d3[31..16], l2if_rd_ecc_d3[15..0])
    _l2if_err_addr_reg_en_200 = ((l2if_scrb_data_val & ((l2if_mecc_err_partial & (~l2if_pa_err)) | l2if_secc_err)) & (~(ff_err_sts_bit33_q | ff_err_sts_bit32_q)))
    l2if_err_addr_reg_en <= (_l2if_err_addr_reg_en_200 | (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x288, width: 32))))
    l2if_err_addr_reg_in <= mux((l2if_scrb_data_val & ((l2if_mecc_err_partial & (~l2if_pa_err)) | l2if_secc_err)), cat(lit(0, width: 3), l2if_scrb_addr[32..2], l2if_data_cnt_d3), l2if_ucb_data[39..4])
    l2if_secc_int_en <= (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x298, width: 32)))
    l2if_secc_int_in <= l2if_ucb_data[17]
    l2if_secc_vld_en <= (l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x298, width: 32)))
    l2if_secc_vld_in <= l2if_ucb_data[16]
    l2if_secc_vld_rst_l <= (rst_l & (~((l2if_secc_vld & l2if_jbus_tx_sync) & (~reduce_or(l2if_secc_cnt)))))
    l2if_secc_cnt_in <= mux(l2if_secc_err, mux((l2if_secc_cnt != lit(0, width: 16)), (l2if_secc_cnt - lit(1, width: 16)), l2if_secc_cnt), l2if_ucb_data[15..0])
    l2if_secc_cnt_en <= ((l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x298, width: 32))) | ((l2if_secc_err & (l2if_scrb_data_val | dram_sctag_data_vld_d2)) & l2if_secc_vld))
    l2if_secc_cnt_intr <= ((l2if_secc_int_enabled & l2if_secc_vld) & (~reduce_or(l2if_secc_cnt)))
    _l2if_dbg_trig_in_201 = mux((l2if_ucb_wr_req_vld & (l2if_ucb_addr == lit(0x230, width: 32))), l2if_ucb_data[2], l2if_dbg_trig)
    l2if_dbg_trig_in <= mux((~rst_l), l2if_dbg_trig, mux(l2if_secc_trig, lit(0, width: 1), _l2if_dbg_trig_in_201))
    l2if_secc_trig <= (l2if_dbg_trig & (~reduce_or(l2if_secc_cnt)))
    l2if_secc_loc_en <= ((l2if_err_sts_reg_en2 & (~ff_err_sts_bit37_q)) | (l2if_err_sts_reg_en4 & (~ff_err_sts_bit33_q)))
    l2if_secc_loc_in <= mux((l2if_channel_disabled & other_ch_dp_data_valid_d2), ch0_err_loc_d1, mux(l2if_data_first_chunk, ecc_loc_hi_d1, ecc_loc_lo_d1))
    err_loc <= mux(l2if_data_first_chunk, ecc_loc_hi_d1, ecc_loc_lo_d1)
    l2if_scb_mecc_err <= ((l2if_scrb_data_val & l2if_mecc_err_partial) & (~l2if_pa_err))
    l2if_scb_secc_err <= (l2if_scrb_data_val & l2if_secc_err)
    ff_dram_sync_pulses_din <= cat(dram_dram_rx_sync, dram_dram_tx_sync)
    l2if_dram_tx_sync <= ff_dram_sync_pulses_q[0]
    l2if_dram_rx_sync <= ff_dram_sync_pulses_q[1]
    ff_jbus_sync_pulses_din <= cat(dram_jbus_rx_sync, dram_jbus_tx_sync)
    l2if_jbus_tx_sync <= ff_jbus_sync_pulses_q[0]
    l2if_jbus_rx_sync <= ff_jbus_sync_pulses_q[1]
    ff_dram_sync_pulses_d1_din <= cat(l2if_dram_rx_sync, l2if_jbus_rx_sync)
    l2if_jbus_rx_sync_d1 <= ff_dram_sync_pulses_d1_q[0]
    l2if_dram_rx_sync_d1 <= ff_dram_sync_pulses_d1_q[1]
    ff_ch0_syn_loc_din <= cat(ch0_err_loc, ch0_err_syn)
    ch0_err_syn_d1 <= ff_ch0_syn_loc_q[15..0]
    ch0_err_loc_d1 <= ff_ch0_syn_loc_q[51..16]
    ff_ch0_dp_data_valid_din <= cat(ch0_dp_data_valid_d1, other_ch_dp_data_valid_d1)
    other_ch_dp_data_valid_d2 <= ff_ch0_dp_data_valid_q[0]
    other_ch_dp_data_valid_d1 <= ff_ch0_dp_data_valid_q[1]
    l2addr_rdflop0_din <= cat(sctag_dram_addr, lit(0, width: 1))
    l2if_rd_addr_p1 <= l2addr_rdflop0_q
    l2if_rd_id_p1 <= l2id_rdflop0_q
    l2addr_wrflop0_din <= sctag_dram_addr[34..1]
    l2if_wr_addr_p1 <= l2addr_wrflop0_q
    dram_wr_addr_gen_hi_addr_in <= cat(l2if_wr_addr_p1, lit(0, width: 2))
    dram_wr_addr_gen_lo_addr_in <= cat(l2if_wr_addr_p1, lit(0, width: 2))
    l2wrreqflop_dram_din <= cat(l2if_wr_ack, l2if_rd_req_cpu)
    l2if_rd_req <= l2wrreqflop_dram_q[0]
    l2if_wr_req <= l2wrreqflop_dram_q[1]
    l2if_err_sts_reg <= ff_err_sts_reg_q
    l2if_err_addr_reg <= err_addr_q
    scrb_data_din <= cat(ecc_cor_hi_data_d1, ecc_cor_lo_data_d1)
    l2if_scrb_data <= scrb_data_q
    scrb_ecc_din <= cat(ecc_multi_hi_err_d1, ecc_multi_lo_err_d1, l2if_rd_ecc_d3[31..16], l2if_rd_ecc_d3[15..0])
    l2if_scrb_ecc <= scrb_ecc_q
    scrb_val_din <= cat(l2if_dbg_trig, l2if_scrb_val_d3)
    l2if_scrb_data_en <= scrb_val_q[0]
    l2if_dbg_trig_en <= scrb_val_q[1]
    l2if_rd_addr <= rd_addr_q
    l2if_rd_id <= rd_id_q
    l2if_wr_addr <= wr_addr_q
    ff_wr_addr_din <= l2if_wr_b0_data_addr[5..3]
    l2if_data_wr_addr <= ff_wr_addr_q
    ff_l2_poison0_3_din <= cat(data_mecc0, data_mecc1, data_mecc2, data_mecc3)
    l2if_data_mecc3 <= ff_l2_poison0_3_q[3..0]
    l2if_data_mecc2 <= ff_l2_poison0_3_q[7..4]
    l2if_data_mecc1 <= ff_l2_poison0_3_q[11..8]
    l2if_data_mecc0 <= ff_l2_poison0_3_q[15..12]
    ff_l2_poison4_7_din <= cat(data_mecc4, data_mecc5, data_mecc6, data_mecc7)
    l2if_data_mecc7 <= ff_l2_poison4_7_q[3..0]
    l2if_data_mecc6 <= ff_l2_poison4_7_q[7..4]
    l2if_data_mecc5 <= ff_l2_poison4_7_q[11..8]
    l2if_data_mecc4 <= ff_l2_poison4_7_q[15..12]
    l2if_err_loc <= ff_ecc_loc_reg_q
    ff_err_cnt_reg_din <= cat(l2if_secc_int_enabled, l2if_secc_vld, l2if_secc_cnt)
    l2if_err_cnt <= ff_err_cnt_reg_q
    l2if_ucb_rd_wr_vld_din <= cat(l2if_ucb_rd_req_vld_cpu, l2if_ucb_wr_req_vld_cpu)
    l2if_que_wr_req_vld <= l2if_ucb_rd_wr_vld_q[0]
    l2if_que_rd_req_vld <= l2if_ucb_rd_wr_vld_q[1]
    l2if_que_addr <= l2if_ucb_addr_in_q
    l2if_que_data <= l2if_ucb_data_in_q
    l2if_que_selfrsh <= ff_test_signals_q
    l2if_selfrsh <= ff_ucb_test_signals_q
    ucb_rd_wr_vld_din <= cat(ucb_dram_rd_req_vld, ucb_dram_wr_req_vld)
    l2if_ucb_wr_req_vld <= ucb_rd_wr_vld_q[0]
    l2if_ucb_rd_req_vld <= ucb_rd_wr_vld_q[1]
    l2if_ucb_addr <= ucb_addr_in_q
    l2if_ucb_data <= ucb_data_in_q
    l2if_ucb_addr_cpu <= ff_l2if_ucb_addr_cpu_q
    l2if_ucb_data_cpu <= ff_l2if_ucb_data_cpu_q
    l2if_scrb_addr <= scrb_addr_q
    ff_que_val_din <= cat(
      que_wr_req, readqbank0vld0, readqbank0vld1, readqbank0vld2, readqbank0vld3, writeqbank0vld0,
      writeqbank0vld1, writeqbank0vld2, writeqbank0vld3, readqbank0vld4, readqbank0vld5,
      readqbank0vld6, readqbank0vld7, writeqbank0vld4, writeqbank0vld5, writeqbank0vld6,
      writeqbank0vld7
    )
    l2if_b1_wr_val <= ff_que_val_q[3..0]
    l2if_b1_rd_val <= ff_que_val_q[7..4]
    l2if_b0_wr_val <= ff_que_val_q[11..8]
    l2if_b0_rd_val <= ff_que_val_q[15..12]
    l2if_new_wr_req_ret <= ff_que_val_q[16]
    l2_read_info_din <= cat(que_dram_clk_toggle, dp_data_valid, que_l2if_send_info)
    l2if_send_info <= l2_read_info_q[9..0]
    dp_data_valid_d1 <= l2_read_info_q[10]
    l2if_dram_clk_toggle <= l2_read_info_q[11]
    l2_read_data_din <= cat(dp_ecc_in, dp_data_in)
    l2if_rd_data_p1 <= l2_read_data_q[255..0]
    l2if_rd_ecc_p1 <= l2_read_data_q[287..256]
    l2if_wr_entry_free <= wr_entry_free_q
    ff_config_din <= cat(que_rank1_present, config_reg)
    l2if_config_reg <= ff_config_q[8..0]
    rank1_present <= ff_config_q[9]
    l2if_ucb_ack_nack_din <= cat(que_l2if_ack_vld, que_l2if_nack_vld)
    l2if_ucb_nack_vld <= l2if_ucb_ack_nack_q[0]
    l2if_ucb_ack_vld <= l2if_ucb_ack_nack_q[1]
    l2if_ucb_que_data <= l2if_ucb_data_out_q
    l2if_ucb_que_data_cpu <= ucb_data_cpu_q
    ucb_ack_nack_din <= cat(l2if_ucb_ack_vld_cpu, l2if_ucb_nack_vld_cpu)
    dram_ucb_nack_vld <= ucb_ack_nack_q[0]
    dram_ucb_ack_vld <= ucb_ack_nack_q[1]
    dram_ucb_data <= ucb_data_out_q
    dram_cpu_wr_data <= l2dataflop0_q
    l2datavldflop_din <= cat(sctag_dram_data_vld, sctag_dram_data_mecc)
    l2if_dram_data_mecc <= l2datavldflop_q[0]
    l2if_b0_data_vld <= l2datavldflop_q[1]
    l2if_wr_b0_data_addr <= ff_b0_data_addr_q
    l2if_data_cnt <= ff_data8_cnt_q
    l2_fifo_ent0_din <= cat(l2if_send_info[9..7], l2if_add_fifo_valid, l2if_add_scrb_valid, l2if_send_info[4..0])
    l2if_fifo_ent0 <= l2_fifo_ent0_q
    l2if_fifo_ent1 <= l2_fifo_ent1_q
    l2if_fifo_ent2 <= l2_fifo_ent2_q
    l2if_fifo_ent3 <= l2_fifo_ent3_q
    l2if_fifo_ent4 <= l2_fifo_ent4_q
    l2if_fifo_ent5 <= l2_fifo_ent5_q
    l2if_fifo_ent6 <= l2_fifo_ent6_q
    l2_fifo_ent7_rst_l <= (~l2if_data_valid_reset)
    l2if_fifo_ent7 <= l2_fifo_ent7_q
    l2_read_response_din <= cat(
      l2if_offset_inc_in, l2if_l2_val_other_ch, l2if_data_offset, l2if_l2_val, l2if_pa_err_val,
      l2if_rd_req_id
    )
    dram_sctag_rd_req_id <= l2_read_response_q[2..0]
    l2if_addr_err <= l2_read_response_q[3]
    dram_sctag_data_vld <= l2_read_response_q[4]
    dram_sctag_chunk_id <= l2_read_response_q[6..5]
    dram_data_val_other_ch <= l2_read_response_q[7]
    l2if_offset_inc <= l2_read_response_q[8]
    ff_addr_parity_din <= l2if_fifo_ent7[9]
    ecc_cor_lo_data <= dram_ecc_cor_lo_cor_data
    ecc_loc_lo <= dram_ecc_cor_lo_ecc_loc
    dram_ecc_cor_lo_raw_ecc <= l2if_addr_par_xor_ecc[15..0]
    dram_ecc_cor_lo_raw_data <= l2if_data[127..0]
    ecc_cor_hi_data <= dram_ecc_cor_hi_cor_data
    ecc_loc_hi <= dram_ecc_cor_hi_ecc_loc
    dram_ecc_cor_hi_raw_ecc <= l2if_addr_par_xor_ecc[31..16]
    dram_ecc_cor_hi_raw_data <= l2if_data[255..128]
    ff_ecc_signals_din <= cat(
      ecc_multi_hi_err_qual, ecc_single_hi_err_qual, ecc_multi_lo_err_qual, ecc_single_lo_err_qual
    )
    ecc_single_lo_err_d1 <= ff_ecc_signals_q[0]
    ecc_multi_lo_err_d1 <= ff_ecc_signals_q[1]
    ecc_single_hi_err_d1 <= ff_ecc_signals_q[2]
    ecc_multi_hi_err_d1 <= ff_ecc_signals_q[3]
    ff_ecc_cor_data_din <= cat(ecc_cor_hi_data, ecc_cor_lo_data)
    ecc_cor_mux_lo_data <= ff_ecc_cor_data_q[127..0]
    ecc_cor_mux_hi_data <= ff_ecc_cor_data_q[255..128]
    l2_ecc_err_loc_din <= cat(ecc_loc_hi, ecc_loc_lo)
    ecc_loc_lo_d1 <= l2_ecc_err_loc_q[35..0]
    ecc_loc_hi_d1 <= l2_ecc_err_loc_q[71..36]
    l2_read_data_d1_din <= cat(l2if_l2_ecc_lo, ecc_cor_lo_data_d1)
    l2if_rd_data_d1 <= l2_read_data_d1_q[127..0]
    l2if_rd_ecc_lo_d1 <= l2_read_data_d1_q[155..128]
    ff_l2if_data_mux_sel_en_din <= cat(l2if_data_mux_sel_en, l2if_data_mux_sel_en_d1)
    l2if_data_mux_sel_en_d2 <= ff_l2if_data_mux_sel_en_q[0]
    l2if_data_mux_sel_en_d1 <= ff_l2if_data_mux_sel_en_q[1]
    dram_sctag_data <= l2_read_data_p3_q
    dram_sctag_ecc <= l2_read_ecc_p3_q
    l2_mecc_secc_din <= cat(l2if_pa_err, l2if_mecc_err_partial, l2if_secc_err)
    dram_sctag_secc_err <= l2_mecc_secc_q[0]
    dram_sctag_mecc_err <= l2_mecc_secc_q[1]
    dram_sctag_pa_err <= l2_mecc_secc_q[2]
    l2_mecc00_din <= l2if_data_mecc0_in_0_0
    l2_mecc00_en <= l2if_mecc0_en_0_0
    l2_mecc01_din <= l2if_data_mecc0_in_1_1
    l2_mecc01_en <= l2if_mecc0_en_1_1
    l2_mecc02_din <= l2if_data_mecc0_in_2_2
    l2_mecc02_en <= l2if_mecc0_en_2_2
    l2_mecc03_din <= l2if_data_mecc0_in_3_3
    l2_mecc03_en <= l2if_mecc0_en_3_3
    l2_mecc10_din <= l2if_data_mecc1_in_0_0
    l2_mecc10_en <= l2if_mecc1_en_0_0
    l2_mecc11_din <= l2if_data_mecc1_in_1_1
    l2_mecc11_en <= l2if_mecc1_en_1_1
    l2_mecc12_din <= l2if_data_mecc1_in_2_2
    l2_mecc12_en <= l2if_mecc1_en_2_2
    l2_mecc13_din <= l2if_data_mecc1_in_3_3
    l2_mecc13_en <= l2if_mecc1_en_3_3
    l2_mecc20_din <= l2if_data_mecc2_in_0_0
    l2_mecc20_en <= l2if_mecc2_en_0_0
    l2_mecc21_din <= l2if_data_mecc2_in_1_1
    l2_mecc21_en <= l2if_mecc2_en_1_1
    l2_mecc22_din <= l2if_data_mecc2_in_2_2
    l2_mecc22_en <= l2if_mecc2_en_2_2
    l2_mecc23_din <= l2if_data_mecc2_in_3_3
    l2_mecc23_en <= l2if_mecc2_en_3_3
    l2_mecc30_din <= l2if_data_mecc3_in_0_0
    l2_mecc30_en <= l2if_mecc3_en_0_0
    l2_mecc31_din <= l2if_data_mecc3_in_1_1
    l2_mecc31_en <= l2if_mecc3_en_1_1
    l2_mecc32_din <= l2if_data_mecc3_in_2_2
    l2_mecc32_en <= l2if_mecc3_en_2_2
    l2_mecc33_din <= l2if_data_mecc3_in_3_3
    l2_mecc33_en <= l2if_mecc3_en_3_3
    l2_mecc40_din <= l2if_data_mecc4_in_0_0
    l2_mecc40_en <= l2if_mecc4_en_0_0
    l2_mecc41_din <= l2if_data_mecc4_in_1_1
    l2_mecc41_en <= l2if_mecc4_en_1_1
    l2_mecc42_din <= l2if_data_mecc4_in_2_2
    l2_mecc42_en <= l2if_mecc4_en_2_2
    l2_mecc43_din <= l2if_data_mecc4_in_3_3
    l2_mecc43_en <= l2if_mecc4_en_3_3
    l2_mecc50_din <= l2if_data_mecc5_in_0_0
    l2_mecc50_en <= l2if_mecc5_en_0_0
    l2_mecc51_din <= l2if_data_mecc5_in_1_1
    l2_mecc51_en <= l2if_mecc5_en_1_1
    l2_mecc52_din <= l2if_data_mecc5_in_2_2
    l2_mecc52_en <= l2if_mecc5_en_2_2
    l2_mecc53_din <= l2if_data_mecc5_in_3_3
    l2_mecc53_en <= l2if_mecc5_en_3_3
    l2_mecc60_din <= l2if_data_mecc6_in_0_0
    l2_mecc60_en <= l2if_mecc6_en_0_0
    l2_mecc61_din <= l2if_data_mecc6_in_1_1
    l2_mecc61_en <= l2if_mecc6_en_1_1
    l2_mecc62_din <= l2if_data_mecc6_in_2_2
    l2_mecc62_en <= l2if_mecc6_en_2_2
    l2_mecc63_din <= l2if_data_mecc6_in_3_3
    l2_mecc63_en <= l2if_mecc6_en_3_3
    l2_mecc70_din <= l2if_data_mecc7_in_0_0
    l2_mecc70_en <= l2if_mecc7_en_0_0
    l2_mecc71_din <= l2if_data_mecc7_in_1_1
    l2_mecc71_en <= l2if_mecc7_en_1_1
    l2_mecc72_din <= l2if_data_mecc7_in_2_2
    l2_mecc72_en <= l2if_mecc7_en_2_2
    l2_mecc73_din <= l2if_data_mecc7_in_3_3
    l2_mecc73_en <= l2if_mecc7_en_3_3
    ff_data_cnt_d1_din <= cat(l2if_data_cnt, l2if_data_cnt_d1, l2if_data_cnt_d2)
    l2if_data_cnt_d3 <= ff_data_cnt_d1_q[1..0]
    l2if_data_cnt_d2 <= ff_data_cnt_d1_q[3..2]
    l2if_data_cnt_d1 <= ff_data_cnt_d1_q[5..4]
    ff_err_sts_bit40_din <= l2if_err_sts_reg_in_22_22
    ff_err_sts_bit39_din <= l2if_err_sts_reg_in_21_21
    ff_err_sts_bit37_din <= l2if_err_sts_reg_in_20_20
    ff_err_sts_bit36_din <= l2if_err_sts_reg_in_19_19
    ff_err_sts_bit33_din <= l2if_err_sts_reg_in_18_18
    ff_err_sts_bit32_din <= l2if_err_sts_reg_in_17_17
    ff_err_sts_bit31_din <= l2if_err_sts_reg_in_16_16
    l2if_rd_ecc_d2 <= ff_ecc_d2_q
    l2if_rd_ecc_d3 <= ff_ecc_d3_q
    ff_err_syn_din <= l2if_err_sts_reg_in_15_0
    err_addr_reg <= ff_err_addr_reg_q
    _l2if_l2_ecc_lo_6_0_202 = (((ecc_cor_lo_data_d1[0] ^ ecc_cor_lo_data_d1[1]) ^ ecc_cor_lo_data_d1[2]) ^ ecc_cor_lo_data_d1[4])
    _l2if_l2_ecc_lo_6_0_203 = (((_l2if_l2_ecc_lo_6_0_202 ^ ecc_cor_lo_data_d1[5]) ^ ecc_cor_lo_data_d1[7]) ^ ecc_cor_lo_data_d1[10])
    _l2if_l2_ecc_lo_6_0_204 = (((_l2if_l2_ecc_lo_6_0_203 ^ ecc_cor_lo_data_d1[11]) ^ ecc_cor_lo_data_d1[12]) ^ ecc_cor_lo_data_d1[14])
    _l2if_l2_ecc_lo_6_0_205 = (((_l2if_l2_ecc_lo_6_0_204 ^ ecc_cor_lo_data_d1[17]) ^ ecc_cor_lo_data_d1[18]) ^ ecc_cor_lo_data_d1[21])
    _l2if_l2_ecc_lo_6_0_206 = (((_l2if_l2_ecc_lo_6_0_205 ^ ecc_cor_lo_data_d1[23]) ^ ecc_cor_lo_data_d1[24]) ^ ecc_cor_lo_data_d1[26])
    _l2if_l2_ecc_lo_6_0_207 = (((ecc_cor_lo_data_d1[0] ^ ecc_cor_lo_data_d1[1]) ^ ecc_cor_lo_data_d1[3]) ^ ecc_cor_lo_data_d1[4])
    _l2if_l2_ecc_lo_6_0_208 = (((_l2if_l2_ecc_lo_6_0_207 ^ ecc_cor_lo_data_d1[6]) ^ ecc_cor_lo_data_d1[8]) ^ ecc_cor_lo_data_d1[10])
    _l2if_l2_ecc_lo_6_0_209 = (((_l2if_l2_ecc_lo_6_0_208 ^ ecc_cor_lo_data_d1[11]) ^ ecc_cor_lo_data_d1[13]) ^ ecc_cor_lo_data_d1[15])
    _l2if_l2_ecc_lo_6_0_210 = (((_l2if_l2_ecc_lo_6_0_209 ^ ecc_cor_lo_data_d1[17]) ^ ecc_cor_lo_data_d1[19]) ^ ecc_cor_lo_data_d1[21])
    _l2if_l2_ecc_lo_6_0_211 = (((_l2if_l2_ecc_lo_6_0_210 ^ ecc_cor_lo_data_d1[23]) ^ ecc_cor_lo_data_d1[25]) ^ ecc_cor_lo_data_d1[26])
    _l2if_l2_ecc_lo_6_0_212 = cat(
      lit(0, width: 6), ((_l2if_l2_ecc_lo_6_0_211 ^ ecc_cor_lo_data_d1[28]) ^ ecc_cor_lo_data_d1[30])
    )
    _l2if_l2_ecc_lo_6_0_213 = (((ecc_cor_lo_data_d1[0] ^ ecc_cor_lo_data_d1[2]) ^ ecc_cor_lo_data_d1[3]) ^ ecc_cor_lo_data_d1[5])
    _l2if_l2_ecc_lo_6_0_214 = (((_l2if_l2_ecc_lo_6_0_213 ^ ecc_cor_lo_data_d1[6]) ^ ecc_cor_lo_data_d1[9]) ^ ecc_cor_lo_data_d1[10])
    _l2if_l2_ecc_lo_6_0_215 = (((_l2if_l2_ecc_lo_6_0_214 ^ ecc_cor_lo_data_d1[12]) ^ ecc_cor_lo_data_d1[13]) ^ ecc_cor_lo_data_d1[16])
    _l2if_l2_ecc_lo_6_0_216 = (((_l2if_l2_ecc_lo_6_0_215 ^ ecc_cor_lo_data_d1[17]) ^ ecc_cor_lo_data_d1[20]) ^ ecc_cor_lo_data_d1[21])
    _l2if_l2_ecc_lo_6_0_217 = (((_l2if_l2_ecc_lo_6_0_216 ^ ecc_cor_lo_data_d1[24]) ^ ecc_cor_lo_data_d1[25]) ^ ecc_cor_lo_data_d1[27])
    _l2if_l2_ecc_lo_6_0_218 = cat(
      _l2if_l2_ecc_lo_6_0_212[6..2],
      ((_l2if_l2_ecc_lo_6_0_217 ^ ecc_cor_lo_data_d1[28]) ^ ecc_cor_lo_data_d1[31]),
      _l2if_l2_ecc_lo_6_0_212[0]
    )
    _l2if_l2_ecc_lo_6_0_219 = (((ecc_cor_lo_data_d1[1] ^ ecc_cor_lo_data_d1[2]) ^ ecc_cor_lo_data_d1[3]) ^ ecc_cor_lo_data_d1[7])
    _l2if_l2_ecc_lo_6_0_220 = (((_l2if_l2_ecc_lo_6_0_219 ^ ecc_cor_lo_data_d1[8]) ^ ecc_cor_lo_data_d1[9]) ^ ecc_cor_lo_data_d1[10])
    _l2if_l2_ecc_lo_6_0_221 = (((_l2if_l2_ecc_lo_6_0_220 ^ ecc_cor_lo_data_d1[14]) ^ ecc_cor_lo_data_d1[15]) ^ ecc_cor_lo_data_d1[16])
    _l2if_l2_ecc_lo_6_0_222 = (((_l2if_l2_ecc_lo_6_0_221 ^ ecc_cor_lo_data_d1[17]) ^ ecc_cor_lo_data_d1[22]) ^ ecc_cor_lo_data_d1[23])
    _l2if_l2_ecc_lo_6_0_223 = (((_l2if_l2_ecc_lo_6_0_222 ^ ecc_cor_lo_data_d1[24]) ^ ecc_cor_lo_data_d1[25]) ^ ecc_cor_lo_data_d1[29])
    _l2if_l2_ecc_lo_6_0_224 = cat(
      _l2if_l2_ecc_lo_6_0_218[6..3],
      ((_l2if_l2_ecc_lo_6_0_223 ^ ecc_cor_lo_data_d1[30]) ^ ecc_cor_lo_data_d1[31]),
      _l2if_l2_ecc_lo_6_0_218[1..0]
    )
    _l2if_l2_ecc_lo_6_0_225 = (((ecc_cor_lo_data_d1[4] ^ ecc_cor_lo_data_d1[5]) ^ ecc_cor_lo_data_d1[6]) ^ ecc_cor_lo_data_d1[7])
    _l2if_l2_ecc_lo_6_0_226 = (((_l2if_l2_ecc_lo_6_0_225 ^ ecc_cor_lo_data_d1[8]) ^ ecc_cor_lo_data_d1[9]) ^ ecc_cor_lo_data_d1[10])
    _l2if_l2_ecc_lo_6_0_227 = (((_l2if_l2_ecc_lo_6_0_226 ^ ecc_cor_lo_data_d1[18]) ^ ecc_cor_lo_data_d1[19]) ^ ecc_cor_lo_data_d1[20])
    _l2if_l2_ecc_lo_6_0_228 = (((_l2if_l2_ecc_lo_6_0_227 ^ ecc_cor_lo_data_d1[21]) ^ ecc_cor_lo_data_d1[22]) ^ ecc_cor_lo_data_d1[23])
    _l2if_l2_ecc_lo_6_0_229 = cat(
      _l2if_l2_ecc_lo_6_0_224[6..4],
      ((_l2if_l2_ecc_lo_6_0_228 ^ ecc_cor_lo_data_d1[24]) ^ ecc_cor_lo_data_d1[25]),
      _l2if_l2_ecc_lo_6_0_224[2..0]
    )
    _l2if_l2_ecc_lo_6_0_230 = (((ecc_cor_lo_data_d1[11] ^ ecc_cor_lo_data_d1[12]) ^ ecc_cor_lo_data_d1[13]) ^ ecc_cor_lo_data_d1[14])
    _l2if_l2_ecc_lo_6_0_231 = (((_l2if_l2_ecc_lo_6_0_230 ^ ecc_cor_lo_data_d1[15]) ^ ecc_cor_lo_data_d1[16]) ^ ecc_cor_lo_data_d1[17])
    _l2if_l2_ecc_lo_6_0_232 = (((_l2if_l2_ecc_lo_6_0_231 ^ ecc_cor_lo_data_d1[18]) ^ ecc_cor_lo_data_d1[19]) ^ ecc_cor_lo_data_d1[20])
    _l2if_l2_ecc_lo_6_0_233 = (((_l2if_l2_ecc_lo_6_0_232 ^ ecc_cor_lo_data_d1[21]) ^ ecc_cor_lo_data_d1[22]) ^ ecc_cor_lo_data_d1[23])
    _l2if_l2_ecc_lo_6_0_234 = cat(
      _l2if_l2_ecc_lo_6_0_229[6..5],
      ((_l2if_l2_ecc_lo_6_0_233 ^ ecc_cor_lo_data_d1[24]) ^ ecc_cor_lo_data_d1[25]),
      _l2if_l2_ecc_lo_6_0_229[3..0]
    )
    _l2if_l2_ecc_lo_6_0_235 = (((ecc_cor_lo_data_d1[26] ^ ecc_cor_lo_data_d1[27]) ^ ecc_cor_lo_data_d1[28]) ^ ecc_cor_lo_data_d1[29])
    _l2if_l2_ecc_lo_6_0_236 = cat(
      _l2if_l2_ecc_lo_6_0_234[6],
      ((_l2if_l2_ecc_lo_6_0_235 ^ ecc_cor_lo_data_d1[30]) ^ ecc_cor_lo_data_d1[31]),
      _l2if_l2_ecc_lo_6_0_234[4..0]
    )
    l2if_l2_ecc_lo_6_0 <= cat(
      ((_l2if_l2_ecc_lo_6_0_206 ^ ecc_cor_lo_data_d1[27]) ^ ecc_cor_lo_data_d1[29]),
      _l2if_l2_ecc_lo_6_0_236[5..0]
    )
    _l2if_l2_ecc_lo_13_7_237 = (((ecc_cor_lo_data_d1[32] ^ ecc_cor_lo_data_d1[33]) ^ ecc_cor_lo_data_d1[34]) ^ ecc_cor_lo_data_d1[36])
    _l2if_l2_ecc_lo_13_7_238 = (((_l2if_l2_ecc_lo_13_7_237 ^ ecc_cor_lo_data_d1[37]) ^ ecc_cor_lo_data_d1[39]) ^ ecc_cor_lo_data_d1[42])
    _l2if_l2_ecc_lo_13_7_239 = (((_l2if_l2_ecc_lo_13_7_238 ^ ecc_cor_lo_data_d1[43]) ^ ecc_cor_lo_data_d1[44]) ^ ecc_cor_lo_data_d1[46])
    _l2if_l2_ecc_lo_13_7_240 = (((_l2if_l2_ecc_lo_13_7_239 ^ ecc_cor_lo_data_d1[49]) ^ ecc_cor_lo_data_d1[50]) ^ ecc_cor_lo_data_d1[53])
    _l2if_l2_ecc_lo_13_7_241 = (((_l2if_l2_ecc_lo_13_7_240 ^ ecc_cor_lo_data_d1[55]) ^ ecc_cor_lo_data_d1[56]) ^ ecc_cor_lo_data_d1[58])
    _l2if_l2_ecc_lo_13_7_242 = (((ecc_cor_lo_data_d1[32] ^ ecc_cor_lo_data_d1[33]) ^ ecc_cor_lo_data_d1[35]) ^ ecc_cor_lo_data_d1[36])
    _l2if_l2_ecc_lo_13_7_243 = (((_l2if_l2_ecc_lo_13_7_242 ^ ecc_cor_lo_data_d1[38]) ^ ecc_cor_lo_data_d1[40]) ^ ecc_cor_lo_data_d1[42])
    _l2if_l2_ecc_lo_13_7_244 = (((_l2if_l2_ecc_lo_13_7_243 ^ ecc_cor_lo_data_d1[43]) ^ ecc_cor_lo_data_d1[45]) ^ ecc_cor_lo_data_d1[47])
    _l2if_l2_ecc_lo_13_7_245 = (((_l2if_l2_ecc_lo_13_7_244 ^ ecc_cor_lo_data_d1[49]) ^ ecc_cor_lo_data_d1[51]) ^ ecc_cor_lo_data_d1[53])
    _l2if_l2_ecc_lo_13_7_246 = (((_l2if_l2_ecc_lo_13_7_245 ^ ecc_cor_lo_data_d1[55]) ^ ecc_cor_lo_data_d1[57]) ^ ecc_cor_lo_data_d1[58])
    _l2if_l2_ecc_lo_13_7_247 = cat(
      lit(0, width: 6),
      ((_l2if_l2_ecc_lo_13_7_246 ^ ecc_cor_lo_data_d1[60]) ^ ecc_cor_lo_data_d1[62])
    )
    _l2if_l2_ecc_lo_13_7_248 = (((ecc_cor_lo_data_d1[32] ^ ecc_cor_lo_data_d1[34]) ^ ecc_cor_lo_data_d1[35]) ^ ecc_cor_lo_data_d1[37])
    _l2if_l2_ecc_lo_13_7_249 = (((_l2if_l2_ecc_lo_13_7_248 ^ ecc_cor_lo_data_d1[38]) ^ ecc_cor_lo_data_d1[41]) ^ ecc_cor_lo_data_d1[42])
    _l2if_l2_ecc_lo_13_7_250 = (((_l2if_l2_ecc_lo_13_7_249 ^ ecc_cor_lo_data_d1[44]) ^ ecc_cor_lo_data_d1[45]) ^ ecc_cor_lo_data_d1[48])
    _l2if_l2_ecc_lo_13_7_251 = (((_l2if_l2_ecc_lo_13_7_250 ^ ecc_cor_lo_data_d1[49]) ^ ecc_cor_lo_data_d1[52]) ^ ecc_cor_lo_data_d1[53])
    _l2if_l2_ecc_lo_13_7_252 = (((_l2if_l2_ecc_lo_13_7_251 ^ ecc_cor_lo_data_d1[56]) ^ ecc_cor_lo_data_d1[57]) ^ ecc_cor_lo_data_d1[59])
    _l2if_l2_ecc_lo_13_7_253 = cat(
      _l2if_l2_ecc_lo_13_7_247[6..2],
      ((_l2if_l2_ecc_lo_13_7_252 ^ ecc_cor_lo_data_d1[60]) ^ ecc_cor_lo_data_d1[63]),
      _l2if_l2_ecc_lo_13_7_247[0]
    )
    _l2if_l2_ecc_lo_13_7_254 = (((ecc_cor_lo_data_d1[33] ^ ecc_cor_lo_data_d1[34]) ^ ecc_cor_lo_data_d1[35]) ^ ecc_cor_lo_data_d1[39])
    _l2if_l2_ecc_lo_13_7_255 = (((_l2if_l2_ecc_lo_13_7_254 ^ ecc_cor_lo_data_d1[40]) ^ ecc_cor_lo_data_d1[41]) ^ ecc_cor_lo_data_d1[42])
    _l2if_l2_ecc_lo_13_7_256 = (((_l2if_l2_ecc_lo_13_7_255 ^ ecc_cor_lo_data_d1[46]) ^ ecc_cor_lo_data_d1[47]) ^ ecc_cor_lo_data_d1[48])
    _l2if_l2_ecc_lo_13_7_257 = (((_l2if_l2_ecc_lo_13_7_256 ^ ecc_cor_lo_data_d1[49]) ^ ecc_cor_lo_data_d1[54]) ^ ecc_cor_lo_data_d1[55])
    _l2if_l2_ecc_lo_13_7_258 = (((_l2if_l2_ecc_lo_13_7_257 ^ ecc_cor_lo_data_d1[56]) ^ ecc_cor_lo_data_d1[57]) ^ ecc_cor_lo_data_d1[61])
    _l2if_l2_ecc_lo_13_7_259 = cat(
      _l2if_l2_ecc_lo_13_7_253[6..3],
      ((_l2if_l2_ecc_lo_13_7_258 ^ ecc_cor_lo_data_d1[62]) ^ ecc_cor_lo_data_d1[63]),
      _l2if_l2_ecc_lo_13_7_253[1..0]
    )
    _l2if_l2_ecc_lo_13_7_260 = (((ecc_cor_lo_data_d1[36] ^ ecc_cor_lo_data_d1[37]) ^ ecc_cor_lo_data_d1[38]) ^ ecc_cor_lo_data_d1[39])
    _l2if_l2_ecc_lo_13_7_261 = (((_l2if_l2_ecc_lo_13_7_260 ^ ecc_cor_lo_data_d1[40]) ^ ecc_cor_lo_data_d1[41]) ^ ecc_cor_lo_data_d1[42])
    _l2if_l2_ecc_lo_13_7_262 = (((_l2if_l2_ecc_lo_13_7_261 ^ ecc_cor_lo_data_d1[50]) ^ ecc_cor_lo_data_d1[51]) ^ ecc_cor_lo_data_d1[52])
    _l2if_l2_ecc_lo_13_7_263 = (((_l2if_l2_ecc_lo_13_7_262 ^ ecc_cor_lo_data_d1[53]) ^ ecc_cor_lo_data_d1[54]) ^ ecc_cor_lo_data_d1[55])
    _l2if_l2_ecc_lo_13_7_264 = cat(
      _l2if_l2_ecc_lo_13_7_259[6..4],
      ((_l2if_l2_ecc_lo_13_7_263 ^ ecc_cor_lo_data_d1[56]) ^ ecc_cor_lo_data_d1[57]),
      _l2if_l2_ecc_lo_13_7_259[2..0]
    )
    _l2if_l2_ecc_lo_13_7_265 = (((ecc_cor_lo_data_d1[43] ^ ecc_cor_lo_data_d1[44]) ^ ecc_cor_lo_data_d1[45]) ^ ecc_cor_lo_data_d1[46])
    _l2if_l2_ecc_lo_13_7_266 = (((_l2if_l2_ecc_lo_13_7_265 ^ ecc_cor_lo_data_d1[47]) ^ ecc_cor_lo_data_d1[48]) ^ ecc_cor_lo_data_d1[49])
    _l2if_l2_ecc_lo_13_7_267 = (((_l2if_l2_ecc_lo_13_7_266 ^ ecc_cor_lo_data_d1[50]) ^ ecc_cor_lo_data_d1[51]) ^ ecc_cor_lo_data_d1[52])
    _l2if_l2_ecc_lo_13_7_268 = (((_l2if_l2_ecc_lo_13_7_267 ^ ecc_cor_lo_data_d1[53]) ^ ecc_cor_lo_data_d1[54]) ^ ecc_cor_lo_data_d1[55])
    _l2if_l2_ecc_lo_13_7_269 = cat(
      _l2if_l2_ecc_lo_13_7_264[6..5],
      ((_l2if_l2_ecc_lo_13_7_268 ^ ecc_cor_lo_data_d1[56]) ^ ecc_cor_lo_data_d1[57]),
      _l2if_l2_ecc_lo_13_7_264[3..0]
    )
    _l2if_l2_ecc_lo_13_7_270 = (((ecc_cor_lo_data_d1[58] ^ ecc_cor_lo_data_d1[59]) ^ ecc_cor_lo_data_d1[60]) ^ ecc_cor_lo_data_d1[61])
    _l2if_l2_ecc_lo_13_7_271 = cat(
      _l2if_l2_ecc_lo_13_7_269[6],
      ((_l2if_l2_ecc_lo_13_7_270 ^ ecc_cor_lo_data_d1[62]) ^ ecc_cor_lo_data_d1[63]),
      _l2if_l2_ecc_lo_13_7_269[4..0]
    )
    l2if_l2_ecc_lo_13_7 <= cat(
      ((_l2if_l2_ecc_lo_13_7_241 ^ ecc_cor_lo_data_d1[59]) ^ ecc_cor_lo_data_d1[61]),
      _l2if_l2_ecc_lo_13_7_271[5..0]
    )
    _l2if_l2_ecc_lo_20_14_272 = (((ecc_cor_lo_data_d1[64] ^ ecc_cor_lo_data_d1[65]) ^ ecc_cor_lo_data_d1[66]) ^ ecc_cor_lo_data_d1[68])
    _l2if_l2_ecc_lo_20_14_273 = (((_l2if_l2_ecc_lo_20_14_272 ^ ecc_cor_lo_data_d1[69]) ^ ecc_cor_lo_data_d1[71]) ^ ecc_cor_lo_data_d1[74])
    _l2if_l2_ecc_lo_20_14_274 = (((_l2if_l2_ecc_lo_20_14_273 ^ ecc_cor_lo_data_d1[75]) ^ ecc_cor_lo_data_d1[76]) ^ ecc_cor_lo_data_d1[78])
    _l2if_l2_ecc_lo_20_14_275 = (((_l2if_l2_ecc_lo_20_14_274 ^ ecc_cor_lo_data_d1[81]) ^ ecc_cor_lo_data_d1[82]) ^ ecc_cor_lo_data_d1[85])
    _l2if_l2_ecc_lo_20_14_276 = (((_l2if_l2_ecc_lo_20_14_275 ^ ecc_cor_lo_data_d1[87]) ^ ecc_cor_lo_data_d1[88]) ^ ecc_cor_lo_data_d1[90])
    _l2if_l2_ecc_lo_20_14_277 = (((ecc_cor_lo_data_d1[64] ^ ecc_cor_lo_data_d1[65]) ^ ecc_cor_lo_data_d1[67]) ^ ecc_cor_lo_data_d1[68])
    _l2if_l2_ecc_lo_20_14_278 = (((_l2if_l2_ecc_lo_20_14_277 ^ ecc_cor_lo_data_d1[70]) ^ ecc_cor_lo_data_d1[72]) ^ ecc_cor_lo_data_d1[74])
    _l2if_l2_ecc_lo_20_14_279 = (((_l2if_l2_ecc_lo_20_14_278 ^ ecc_cor_lo_data_d1[75]) ^ ecc_cor_lo_data_d1[77]) ^ ecc_cor_lo_data_d1[79])
    _l2if_l2_ecc_lo_20_14_280 = (((_l2if_l2_ecc_lo_20_14_279 ^ ecc_cor_lo_data_d1[81]) ^ ecc_cor_lo_data_d1[83]) ^ ecc_cor_lo_data_d1[85])
    _l2if_l2_ecc_lo_20_14_281 = (((_l2if_l2_ecc_lo_20_14_280 ^ ecc_cor_lo_data_d1[87]) ^ ecc_cor_lo_data_d1[89]) ^ ecc_cor_lo_data_d1[90])
    _l2if_l2_ecc_lo_20_14_282 = cat(
      lit(0, width: 6),
      ((_l2if_l2_ecc_lo_20_14_281 ^ ecc_cor_lo_data_d1[92]) ^ ecc_cor_lo_data_d1[94])
    )
    _l2if_l2_ecc_lo_20_14_283 = (((ecc_cor_lo_data_d1[64] ^ ecc_cor_lo_data_d1[66]) ^ ecc_cor_lo_data_d1[67]) ^ ecc_cor_lo_data_d1[69])
    _l2if_l2_ecc_lo_20_14_284 = (((_l2if_l2_ecc_lo_20_14_283 ^ ecc_cor_lo_data_d1[70]) ^ ecc_cor_lo_data_d1[73]) ^ ecc_cor_lo_data_d1[74])
    _l2if_l2_ecc_lo_20_14_285 = (((_l2if_l2_ecc_lo_20_14_284 ^ ecc_cor_lo_data_d1[76]) ^ ecc_cor_lo_data_d1[77]) ^ ecc_cor_lo_data_d1[80])
    _l2if_l2_ecc_lo_20_14_286 = (((_l2if_l2_ecc_lo_20_14_285 ^ ecc_cor_lo_data_d1[81]) ^ ecc_cor_lo_data_d1[84]) ^ ecc_cor_lo_data_d1[85])
    _l2if_l2_ecc_lo_20_14_287 = (((_l2if_l2_ecc_lo_20_14_286 ^ ecc_cor_lo_data_d1[88]) ^ ecc_cor_lo_data_d1[89]) ^ ecc_cor_lo_data_d1[91])
    _l2if_l2_ecc_lo_20_14_288 = cat(
      _l2if_l2_ecc_lo_20_14_282[6..2],
      ((_l2if_l2_ecc_lo_20_14_287 ^ ecc_cor_lo_data_d1[92]) ^ ecc_cor_lo_data_d1[95]),
      _l2if_l2_ecc_lo_20_14_282[0]
    )
    _l2if_l2_ecc_lo_20_14_289 = (((ecc_cor_lo_data_d1[65] ^ ecc_cor_lo_data_d1[66]) ^ ecc_cor_lo_data_d1[67]) ^ ecc_cor_lo_data_d1[71])
    _l2if_l2_ecc_lo_20_14_290 = (((_l2if_l2_ecc_lo_20_14_289 ^ ecc_cor_lo_data_d1[72]) ^ ecc_cor_lo_data_d1[73]) ^ ecc_cor_lo_data_d1[74])
    _l2if_l2_ecc_lo_20_14_291 = (((_l2if_l2_ecc_lo_20_14_290 ^ ecc_cor_lo_data_d1[78]) ^ ecc_cor_lo_data_d1[79]) ^ ecc_cor_lo_data_d1[80])
    _l2if_l2_ecc_lo_20_14_292 = (((_l2if_l2_ecc_lo_20_14_291 ^ ecc_cor_lo_data_d1[81]) ^ ecc_cor_lo_data_d1[86]) ^ ecc_cor_lo_data_d1[87])
    _l2if_l2_ecc_lo_20_14_293 = (((_l2if_l2_ecc_lo_20_14_292 ^ ecc_cor_lo_data_d1[88]) ^ ecc_cor_lo_data_d1[89]) ^ ecc_cor_lo_data_d1[93])
    _l2if_l2_ecc_lo_20_14_294 = cat(
      _l2if_l2_ecc_lo_20_14_288[6..3],
      ((_l2if_l2_ecc_lo_20_14_293 ^ ecc_cor_lo_data_d1[94]) ^ ecc_cor_lo_data_d1[95]),
      _l2if_l2_ecc_lo_20_14_288[1..0]
    )
    _l2if_l2_ecc_lo_20_14_295 = (((ecc_cor_lo_data_d1[68] ^ ecc_cor_lo_data_d1[69]) ^ ecc_cor_lo_data_d1[70]) ^ ecc_cor_lo_data_d1[71])
    _l2if_l2_ecc_lo_20_14_296 = (((_l2if_l2_ecc_lo_20_14_295 ^ ecc_cor_lo_data_d1[72]) ^ ecc_cor_lo_data_d1[73]) ^ ecc_cor_lo_data_d1[74])
    _l2if_l2_ecc_lo_20_14_297 = (((_l2if_l2_ecc_lo_20_14_296 ^ ecc_cor_lo_data_d1[82]) ^ ecc_cor_lo_data_d1[83]) ^ ecc_cor_lo_data_d1[84])
    _l2if_l2_ecc_lo_20_14_298 = (((_l2if_l2_ecc_lo_20_14_297 ^ ecc_cor_lo_data_d1[85]) ^ ecc_cor_lo_data_d1[86]) ^ ecc_cor_lo_data_d1[87])
    _l2if_l2_ecc_lo_20_14_299 = cat(
      _l2if_l2_ecc_lo_20_14_294[6..4],
      ((_l2if_l2_ecc_lo_20_14_298 ^ ecc_cor_lo_data_d1[88]) ^ ecc_cor_lo_data_d1[89]),
      _l2if_l2_ecc_lo_20_14_294[2..0]
    )
    _l2if_l2_ecc_lo_20_14_300 = (((ecc_cor_lo_data_d1[75] ^ ecc_cor_lo_data_d1[76]) ^ ecc_cor_lo_data_d1[77]) ^ ecc_cor_lo_data_d1[78])
    _l2if_l2_ecc_lo_20_14_301 = (((_l2if_l2_ecc_lo_20_14_300 ^ ecc_cor_lo_data_d1[79]) ^ ecc_cor_lo_data_d1[80]) ^ ecc_cor_lo_data_d1[81])
    _l2if_l2_ecc_lo_20_14_302 = (((_l2if_l2_ecc_lo_20_14_301 ^ ecc_cor_lo_data_d1[82]) ^ ecc_cor_lo_data_d1[83]) ^ ecc_cor_lo_data_d1[84])
    _l2if_l2_ecc_lo_20_14_303 = (((_l2if_l2_ecc_lo_20_14_302 ^ ecc_cor_lo_data_d1[85]) ^ ecc_cor_lo_data_d1[86]) ^ ecc_cor_lo_data_d1[87])
    _l2if_l2_ecc_lo_20_14_304 = cat(
      _l2if_l2_ecc_lo_20_14_299[6..5],
      ((_l2if_l2_ecc_lo_20_14_303 ^ ecc_cor_lo_data_d1[88]) ^ ecc_cor_lo_data_d1[89]),
      _l2if_l2_ecc_lo_20_14_299[3..0]
    )
    _l2if_l2_ecc_lo_20_14_305 = (((ecc_cor_lo_data_d1[90] ^ ecc_cor_lo_data_d1[91]) ^ ecc_cor_lo_data_d1[92]) ^ ecc_cor_lo_data_d1[93])
    _l2if_l2_ecc_lo_20_14_306 = cat(
      _l2if_l2_ecc_lo_20_14_304[6],
      ((_l2if_l2_ecc_lo_20_14_305 ^ ecc_cor_lo_data_d1[94]) ^ ecc_cor_lo_data_d1[95]),
      _l2if_l2_ecc_lo_20_14_304[4..0]
    )
    l2if_l2_ecc_lo_20_14 <= cat(
      ((_l2if_l2_ecc_lo_20_14_276 ^ ecc_cor_lo_data_d1[91]) ^ ecc_cor_lo_data_d1[93]),
      _l2if_l2_ecc_lo_20_14_306[5..0]
    )
    _l2if_l2_ecc_lo_27_21_307 = (((ecc_cor_lo_data_d1[96] ^ ecc_cor_lo_data_d1[97]) ^ ecc_cor_lo_data_d1[98]) ^ ecc_cor_lo_data_d1[100])
    _l2if_l2_ecc_lo_27_21_308 = (((_l2if_l2_ecc_lo_27_21_307 ^ ecc_cor_lo_data_d1[101]) ^ ecc_cor_lo_data_d1[103]) ^ ecc_cor_lo_data_d1[106])
    _l2if_l2_ecc_lo_27_21_309 = (((_l2if_l2_ecc_lo_27_21_308 ^ ecc_cor_lo_data_d1[107]) ^ ecc_cor_lo_data_d1[108]) ^ ecc_cor_lo_data_d1[110])
    _l2if_l2_ecc_lo_27_21_310 = (((_l2if_l2_ecc_lo_27_21_309 ^ ecc_cor_lo_data_d1[113]) ^ ecc_cor_lo_data_d1[114]) ^ ecc_cor_lo_data_d1[117])
    _l2if_l2_ecc_lo_27_21_311 = (((_l2if_l2_ecc_lo_27_21_310 ^ ecc_cor_lo_data_d1[119]) ^ ecc_cor_lo_data_d1[120]) ^ ecc_cor_lo_data_d1[122])
    _l2if_l2_ecc_lo_27_21_312 = (((ecc_cor_lo_data_d1[96] ^ ecc_cor_lo_data_d1[97]) ^ ecc_cor_lo_data_d1[99]) ^ ecc_cor_lo_data_d1[100])
    _l2if_l2_ecc_lo_27_21_313 = (((_l2if_l2_ecc_lo_27_21_312 ^ ecc_cor_lo_data_d1[102]) ^ ecc_cor_lo_data_d1[104]) ^ ecc_cor_lo_data_d1[106])
    _l2if_l2_ecc_lo_27_21_314 = (((_l2if_l2_ecc_lo_27_21_313 ^ ecc_cor_lo_data_d1[107]) ^ ecc_cor_lo_data_d1[109]) ^ ecc_cor_lo_data_d1[111])
    _l2if_l2_ecc_lo_27_21_315 = (((_l2if_l2_ecc_lo_27_21_314 ^ ecc_cor_lo_data_d1[113]) ^ ecc_cor_lo_data_d1[115]) ^ ecc_cor_lo_data_d1[117])
    _l2if_l2_ecc_lo_27_21_316 = (((_l2if_l2_ecc_lo_27_21_315 ^ ecc_cor_lo_data_d1[119]) ^ ecc_cor_lo_data_d1[121]) ^ ecc_cor_lo_data_d1[122])
    _l2if_l2_ecc_lo_27_21_317 = cat(
      lit(0, width: 6),
      ((_l2if_l2_ecc_lo_27_21_316 ^ ecc_cor_lo_data_d1[124]) ^ ecc_cor_lo_data_d1[126])
    )
    _l2if_l2_ecc_lo_27_21_318 = (((ecc_cor_lo_data_d1[96] ^ ecc_cor_lo_data_d1[98]) ^ ecc_cor_lo_data_d1[99]) ^ ecc_cor_lo_data_d1[101])
    _l2if_l2_ecc_lo_27_21_319 = (((_l2if_l2_ecc_lo_27_21_318 ^ ecc_cor_lo_data_d1[102]) ^ ecc_cor_lo_data_d1[105]) ^ ecc_cor_lo_data_d1[106])
    _l2if_l2_ecc_lo_27_21_320 = (((_l2if_l2_ecc_lo_27_21_319 ^ ecc_cor_lo_data_d1[108]) ^ ecc_cor_lo_data_d1[109]) ^ ecc_cor_lo_data_d1[112])
    _l2if_l2_ecc_lo_27_21_321 = (((_l2if_l2_ecc_lo_27_21_320 ^ ecc_cor_lo_data_d1[113]) ^ ecc_cor_lo_data_d1[116]) ^ ecc_cor_lo_data_d1[117])
    _l2if_l2_ecc_lo_27_21_322 = (((_l2if_l2_ecc_lo_27_21_321 ^ ecc_cor_lo_data_d1[120]) ^ ecc_cor_lo_data_d1[121]) ^ ecc_cor_lo_data_d1[123])
    _l2if_l2_ecc_lo_27_21_323 = cat(
      _l2if_l2_ecc_lo_27_21_317[6..2],
      ((_l2if_l2_ecc_lo_27_21_322 ^ ecc_cor_lo_data_d1[124]) ^ ecc_cor_lo_data_d1[127]),
      _l2if_l2_ecc_lo_27_21_317[0]
    )
    _l2if_l2_ecc_lo_27_21_324 = (((ecc_cor_lo_data_d1[97] ^ ecc_cor_lo_data_d1[98]) ^ ecc_cor_lo_data_d1[99]) ^ ecc_cor_lo_data_d1[103])
    _l2if_l2_ecc_lo_27_21_325 = (((_l2if_l2_ecc_lo_27_21_324 ^ ecc_cor_lo_data_d1[104]) ^ ecc_cor_lo_data_d1[105]) ^ ecc_cor_lo_data_d1[106])
    _l2if_l2_ecc_lo_27_21_326 = (((_l2if_l2_ecc_lo_27_21_325 ^ ecc_cor_lo_data_d1[110]) ^ ecc_cor_lo_data_d1[111]) ^ ecc_cor_lo_data_d1[112])
    _l2if_l2_ecc_lo_27_21_327 = (((_l2if_l2_ecc_lo_27_21_326 ^ ecc_cor_lo_data_d1[113]) ^ ecc_cor_lo_data_d1[118]) ^ ecc_cor_lo_data_d1[119])
    _l2if_l2_ecc_lo_27_21_328 = (((_l2if_l2_ecc_lo_27_21_327 ^ ecc_cor_lo_data_d1[120]) ^ ecc_cor_lo_data_d1[121]) ^ ecc_cor_lo_data_d1[125])
    _l2if_l2_ecc_lo_27_21_329 = cat(
      _l2if_l2_ecc_lo_27_21_323[6..3],
      ((_l2if_l2_ecc_lo_27_21_328 ^ ecc_cor_lo_data_d1[126]) ^ ecc_cor_lo_data_d1[127]),
      _l2if_l2_ecc_lo_27_21_323[1..0]
    )
    _l2if_l2_ecc_lo_27_21_330 = (((ecc_cor_lo_data_d1[100] ^ ecc_cor_lo_data_d1[101]) ^ ecc_cor_lo_data_d1[102]) ^ ecc_cor_lo_data_d1[103])
    _l2if_l2_ecc_lo_27_21_331 = (((_l2if_l2_ecc_lo_27_21_330 ^ ecc_cor_lo_data_d1[104]) ^ ecc_cor_lo_data_d1[105]) ^ ecc_cor_lo_data_d1[106])
    _l2if_l2_ecc_lo_27_21_332 = (((_l2if_l2_ecc_lo_27_21_331 ^ ecc_cor_lo_data_d1[114]) ^ ecc_cor_lo_data_d1[115]) ^ ecc_cor_lo_data_d1[116])
    _l2if_l2_ecc_lo_27_21_333 = (((_l2if_l2_ecc_lo_27_21_332 ^ ecc_cor_lo_data_d1[117]) ^ ecc_cor_lo_data_d1[118]) ^ ecc_cor_lo_data_d1[119])
    _l2if_l2_ecc_lo_27_21_334 = cat(
      _l2if_l2_ecc_lo_27_21_329[6..4],
      ((_l2if_l2_ecc_lo_27_21_333 ^ ecc_cor_lo_data_d1[120]) ^ ecc_cor_lo_data_d1[121]),
      _l2if_l2_ecc_lo_27_21_329[2..0]
    )
    _l2if_l2_ecc_lo_27_21_335 = (((ecc_cor_lo_data_d1[107] ^ ecc_cor_lo_data_d1[108]) ^ ecc_cor_lo_data_d1[109]) ^ ecc_cor_lo_data_d1[110])
    _l2if_l2_ecc_lo_27_21_336 = (((_l2if_l2_ecc_lo_27_21_335 ^ ecc_cor_lo_data_d1[111]) ^ ecc_cor_lo_data_d1[112]) ^ ecc_cor_lo_data_d1[113])
    _l2if_l2_ecc_lo_27_21_337 = (((_l2if_l2_ecc_lo_27_21_336 ^ ecc_cor_lo_data_d1[114]) ^ ecc_cor_lo_data_d1[115]) ^ ecc_cor_lo_data_d1[116])
    _l2if_l2_ecc_lo_27_21_338 = (((_l2if_l2_ecc_lo_27_21_337 ^ ecc_cor_lo_data_d1[117]) ^ ecc_cor_lo_data_d1[118]) ^ ecc_cor_lo_data_d1[119])
    _l2if_l2_ecc_lo_27_21_339 = cat(
      _l2if_l2_ecc_lo_27_21_334[6..5],
      ((_l2if_l2_ecc_lo_27_21_338 ^ ecc_cor_lo_data_d1[120]) ^ ecc_cor_lo_data_d1[121]),
      _l2if_l2_ecc_lo_27_21_334[3..0]
    )
    _l2if_l2_ecc_lo_27_21_340 = (((ecc_cor_lo_data_d1[122] ^ ecc_cor_lo_data_d1[123]) ^ ecc_cor_lo_data_d1[124]) ^ ecc_cor_lo_data_d1[125])
    _l2if_l2_ecc_lo_27_21_341 = cat(
      _l2if_l2_ecc_lo_27_21_339[6],
      ((_l2if_l2_ecc_lo_27_21_340 ^ ecc_cor_lo_data_d1[126]) ^ ecc_cor_lo_data_d1[127]),
      _l2if_l2_ecc_lo_27_21_339[4..0]
    )
    l2if_l2_ecc_lo_27_21 <= cat(
      ((_l2if_l2_ecc_lo_27_21_311 ^ ecc_cor_lo_data_d1[123]) ^ ecc_cor_lo_data_d1[125]),
      _l2if_l2_ecc_lo_27_21_341[5..0]
    )
    l2if_l2_ecc_lo <= cat(l2if_l2_ecc_lo_27_21, l2if_l2_ecc_lo_20_14, l2if_l2_ecc_lo_13_7, l2if_l2_ecc_lo_6_0)
    l2if_l2_ecc_hi_6_0 <= cat(
      ((_l2if_gen_ecc_159 ^ ecc_cor_hi_data_d1[27]) ^ ecc_cor_hi_data_d1[29]),
      _l2if_gen_ecc_190[5..0]
    )
    l2if_l2_ecc_hi_13_7 <= cat(
      ((_l2if_gen_ecc_122 ^ ecc_cor_hi_data_d1[59]) ^ ecc_cor_hi_data_d1[61]),
      _l2if_gen_ecc_153[5..0]
    )
    l2if_l2_ecc_hi_20_14 <= cat(
      ((_l2if_gen_ecc_85 ^ ecc_cor_hi_data_d1[91]) ^ ecc_cor_hi_data_d1[93]), _l2if_gen_ecc_116[5..0]
    )
    l2if_l2_ecc_hi_27_21 <= cat(
      ((_l2if_gen_ecc_48 ^ ecc_cor_hi_data_d1[123]) ^ ecc_cor_hi_data_d1[125]),
      _l2if_gen_ecc_79[5..0]
    )
    l2if_l2_ecc_hi <= cat(l2if_l2_ecc_hi_27_21, l2if_l2_ecc_hi_20_14, l2if_l2_ecc_hi_13_7, l2if_l2_ecc_hi_6_0)
    l2if_mecc0_en_0_0 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(0, width: 4)))
    l2if_mecc0_en_1_1 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(0, width: 4)))
    l2if_mecc0_en_2_2 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(1, width: 4)))
    l2if_mecc0_en_3_3 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(1, width: 4)))
    l2if_mecc0_en <= cat(l2if_mecc0_en_3_3, l2if_mecc0_en_2_2, l2if_mecc0_en_1_1, l2if_mecc0_en_0_0)
    l2if_data_mecc0_in_0_0 <= (((~dram_cpu_wr_en[1]) & l2_mecc00_q) | l2if_dram_data_mecc)
    l2if_data_mecc0_in_1_1 <= (((~dram_cpu_wr_en[3]) & l2_mecc01_q) | l2if_dram_data_mecc)
    l2if_data_mecc0_in_2_2 <= (((~dram_cpu_wr_en[1]) & l2_mecc02_q) | l2if_dram_data_mecc)
    l2if_data_mecc0_in_3_3 <= (((~dram_cpu_wr_en[3]) & l2_mecc03_q) | l2if_dram_data_mecc)
    l2if_data_mecc0_in <= cat(
      l2if_data_mecc0_in_3_3, l2if_data_mecc0_in_2_2, l2if_data_mecc0_in_1_1, l2if_data_mecc0_in_0_0
    )
    l2if_mecc1_en_0_0 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(2, width: 4)))
    l2if_mecc1_en_1_1 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(2, width: 4)))
    l2if_mecc1_en_2_2 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(3, width: 4)))
    l2if_mecc1_en_3_3 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(3, width: 4)))
    l2if_mecc1_en <= cat(l2if_mecc1_en_3_3, l2if_mecc1_en_2_2, l2if_mecc1_en_1_1, l2if_mecc1_en_0_0)
    l2if_data_mecc1_in_0_0 <= (((~dram_cpu_wr_en[1]) & l2_mecc10_q) | l2if_dram_data_mecc)
    l2if_data_mecc1_in_1_1 <= (((~dram_cpu_wr_en[3]) & l2_mecc11_q) | l2if_dram_data_mecc)
    l2if_data_mecc1_in_2_2 <= (((~dram_cpu_wr_en[1]) & l2_mecc12_q) | l2if_dram_data_mecc)
    l2if_data_mecc1_in_3_3 <= (((~dram_cpu_wr_en[3]) & l2_mecc13_q) | l2if_dram_data_mecc)
    l2if_data_mecc1_in <= cat(
      l2if_data_mecc1_in_3_3, l2if_data_mecc1_in_2_2, l2if_data_mecc1_in_1_1, l2if_data_mecc1_in_0_0
    )
    l2if_mecc2_en_0_0 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(4, width: 4)))
    l2if_mecc2_en_1_1 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(4, width: 4)))
    l2if_mecc2_en_2_2 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(5, width: 4)))
    l2if_mecc2_en_3_3 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(5, width: 4)))
    l2if_mecc2_en <= cat(l2if_mecc2_en_3_3, l2if_mecc2_en_2_2, l2if_mecc2_en_1_1, l2if_mecc2_en_0_0)
    l2if_data_mecc2_in_0_0 <= (((~dram_cpu_wr_en[1]) & l2_mecc20_q) | l2if_dram_data_mecc)
    l2if_data_mecc2_in_1_1 <= (((~dram_cpu_wr_en[3]) & l2_mecc21_q) | l2if_dram_data_mecc)
    l2if_data_mecc2_in_2_2 <= (((~dram_cpu_wr_en[1]) & l2_mecc22_q) | l2if_dram_data_mecc)
    l2if_data_mecc2_in_3_3 <= (((~dram_cpu_wr_en[3]) & l2_mecc23_q) | l2if_dram_data_mecc)
    l2if_data_mecc2_in <= cat(
      l2if_data_mecc2_in_3_3, l2if_data_mecc2_in_2_2, l2if_data_mecc2_in_1_1, l2if_data_mecc2_in_0_0
    )
    l2if_mecc3_en_0_0 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(6, width: 4)))
    l2if_mecc3_en_1_1 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(6, width: 4)))
    l2if_mecc3_en_2_2 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(7, width: 4)))
    l2if_mecc3_en_3_3 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(7, width: 4)))
    l2if_mecc3_en <= cat(l2if_mecc3_en_3_3, l2if_mecc3_en_2_2, l2if_mecc3_en_1_1, l2if_mecc3_en_0_0)
    l2if_data_mecc3_in_0_0 <= (((~dram_cpu_wr_en[1]) & l2_mecc30_q) | l2if_dram_data_mecc)
    l2if_data_mecc3_in_1_1 <= (((~dram_cpu_wr_en[3]) & l2_mecc31_q) | l2if_dram_data_mecc)
    l2if_data_mecc3_in_2_2 <= (((~dram_cpu_wr_en[1]) & l2_mecc32_q) | l2if_dram_data_mecc)
    l2if_data_mecc3_in_3_3 <= (((~dram_cpu_wr_en[3]) & l2_mecc33_q) | l2if_dram_data_mecc)
    l2if_data_mecc3_in <= cat(
      l2if_data_mecc3_in_3_3, l2if_data_mecc3_in_2_2, l2if_data_mecc3_in_1_1, l2if_data_mecc3_in_0_0
    )
    l2if_mecc4_en_0_0 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(8, width: 4)))
    l2if_mecc4_en_1_1 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(8, width: 4)))
    l2if_mecc4_en_2_2 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(9, width: 4)))
    l2if_mecc4_en_3_3 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(9, width: 4)))
    l2if_mecc4_en <= cat(l2if_mecc4_en_3_3, l2if_mecc4_en_2_2, l2if_mecc4_en_1_1, l2if_mecc4_en_0_0)
    l2if_data_mecc4_in_0_0 <= (((~dram_cpu_wr_en[1]) & l2_mecc40_q) | l2if_dram_data_mecc)
    l2if_data_mecc4_in_1_1 <= (((~dram_cpu_wr_en[3]) & l2_mecc41_q) | l2if_dram_data_mecc)
    l2if_data_mecc4_in_2_2 <= (((~dram_cpu_wr_en[1]) & l2_mecc42_q) | l2if_dram_data_mecc)
    l2if_data_mecc4_in_3_3 <= (((~dram_cpu_wr_en[3]) & l2_mecc43_q) | l2if_dram_data_mecc)
    l2if_data_mecc4_in <= cat(
      l2if_data_mecc4_in_3_3, l2if_data_mecc4_in_2_2, l2if_data_mecc4_in_1_1, l2if_data_mecc4_in_0_0
    )
    l2if_mecc5_en_0_0 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(10, width: 4)))
    l2if_mecc5_en_1_1 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(10, width: 4)))
    l2if_mecc5_en_2_2 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(11, width: 4)))
    l2if_mecc5_en_3_3 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(11, width: 4)))
    l2if_mecc5_en <= cat(l2if_mecc5_en_3_3, l2if_mecc5_en_2_2, l2if_mecc5_en_1_1, l2if_mecc5_en_0_0)
    l2if_data_mecc5_in_0_0 <= (((~dram_cpu_wr_en[1]) & l2_mecc50_q) | l2if_dram_data_mecc)
    l2if_data_mecc5_in_1_1 <= (((~dram_cpu_wr_en[3]) & l2_mecc51_q) | l2if_dram_data_mecc)
    l2if_data_mecc5_in_2_2 <= (((~dram_cpu_wr_en[1]) & l2_mecc52_q) | l2if_dram_data_mecc)
    l2if_data_mecc5_in_3_3 <= (((~dram_cpu_wr_en[3]) & l2_mecc53_q) | l2if_dram_data_mecc)
    l2if_data_mecc5_in <= cat(
      l2if_data_mecc5_in_3_3, l2if_data_mecc5_in_2_2, l2if_data_mecc5_in_1_1, l2if_data_mecc5_in_0_0
    )
    l2if_mecc6_en_0_0 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(12, width: 4)))
    l2if_mecc6_en_1_1 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(12, width: 4)))
    l2if_mecc6_en_2_2 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(13, width: 4)))
    l2if_mecc6_en_3_3 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(13, width: 4)))
    l2if_mecc6_en <= cat(l2if_mecc6_en_3_3, l2if_mecc6_en_2_2, l2if_mecc6_en_1_1, l2if_mecc6_en_0_0)
    l2if_data_mecc6_in_0_0 <= (((~dram_cpu_wr_en[1]) & l2_mecc60_q) | l2if_dram_data_mecc)
    l2if_data_mecc6_in_1_1 <= (((~dram_cpu_wr_en[3]) & l2_mecc61_q) | l2if_dram_data_mecc)
    l2if_data_mecc6_in_2_2 <= (((~dram_cpu_wr_en[1]) & l2_mecc62_q) | l2if_dram_data_mecc)
    l2if_data_mecc6_in_3_3 <= (((~dram_cpu_wr_en[3]) & l2_mecc63_q) | l2if_dram_data_mecc)
    l2if_data_mecc6_in <= cat(
      l2if_data_mecc6_in_3_3, l2if_data_mecc6_in_2_2, l2if_data_mecc6_in_1_1, l2if_data_mecc6_in_0_0
    )
    l2if_mecc7_en_0_0 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(14, width: 4)))
    l2if_mecc7_en_1_1 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(14, width: 4)))
    l2if_mecc7_en_2_2 <= (reduce_or((~dram_cpu_wr_en[1..0])) & (l2if_wr_b0_data_addr[5..2] == lit(15, width: 4)))
    l2if_mecc7_en_3_3 <= (reduce_or((~dram_cpu_wr_en[3..2])) & (l2if_wr_b0_data_addr[5..2] == lit(15, width: 4)))
    l2if_mecc7_en <= cat(l2if_mecc7_en_3_3, l2if_mecc7_en_2_2, l2if_mecc7_en_1_1, l2if_mecc7_en_0_0)
    l2if_data_mecc7_in_0_0 <= (((~dram_cpu_wr_en[1]) & l2_mecc70_q) | l2if_dram_data_mecc)
    l2if_data_mecc7_in_1_1 <= (((~dram_cpu_wr_en[3]) & l2_mecc71_q) | l2if_dram_data_mecc)
    l2if_data_mecc7_in_2_2 <= (((~dram_cpu_wr_en[1]) & l2_mecc72_q) | l2if_dram_data_mecc)
    l2if_data_mecc7_in_3_3 <= (((~dram_cpu_wr_en[3]) & l2_mecc73_q) | l2if_dram_data_mecc)
    l2if_data_mecc7_in <= cat(
      l2if_data_mecc7_in_3_3, l2if_data_mecc7_in_2_2, l2if_data_mecc7_in_1_1, l2if_data_mecc7_in_0_0
    )
    _l2if_err_sts_reg_in_15_0_342 = (((~(ff_err_sts_bit32_q | ff_err_sts_bit36_q)) & (l2if_mecc_err_partial & (~l2if_pa_err))) | _l2if_err_sts_reg_en0_198)
    _l2if_err_sts_reg_in_15_0_343 = mux(_l2if_err_sts_reg_in_15_0_342, mux(l2if_data_first_chunk, l2if_rd_ecc_d3[31..16], l2if_rd_ecc_d3[15..0]), l2if_ucb_data[15..0])
    l2if_err_sts_reg_in_15_0 <= mux((l2if_channel_disabled & other_ch_dp_data_valid_d2), ch0_err_syn_d1, _l2if_err_sts_reg_in_15_0_343)
    l2if_err_sts_reg_in_16_16 <= mux((dram_sctag_data_vld_d2 & l2if_pa_err), lit(1, width: 1), ((~l2if_ucb_data[57]) & ff_err_sts_bit31_q))
    l2if_err_sts_reg_in_17_17 <= mux(((l2if_scrb_data_val & (~ff_err_sts_bit32_q)) & (l2if_mecc_err_partial & (~l2if_pa_err))), lit(1, width: 1), ((~l2if_ucb_data[58]) & ff_err_sts_bit32_q))
    l2if_err_sts_reg_in_18_18 <= mux(((l2if_scrb_data_val & (~ff_err_sts_bit33_q)) & l2if_secc_err), lit(1, width: 1), ((~l2if_ucb_data[59]) & ff_err_sts_bit33_q))
    l2if_err_sts_reg_in_19_19 <= mux(((dram_sctag_data_vld_d2 & (~ff_err_sts_bit36_q)) & (l2if_mecc_err_partial & (~l2if_pa_err))), lit(1, width: 1), ((~l2if_ucb_data[60]) & ff_err_sts_bit36_q))
    l2if_err_sts_reg_in_20_20 <= mux(((dram_sctag_data_vld_d2 & (~ff_err_sts_bit37_q)) & l2if_secc_err), lit(1, width: 1), ((~l2if_ucb_data[61]) & ff_err_sts_bit37_q))
    l2if_err_sts_reg_in_21_21 <= mux(((ff_err_sts_bit37_q | ff_err_sts_bit33_q) & l2if_secc_err), lit(1, width: 1), ((~l2if_ucb_data[62]) & ff_err_sts_bit39_q))
    l2if_err_sts_reg_in_22_22 <= mux(((ff_err_sts_bit36_q | ff_err_sts_bit32_q) & (l2if_mecc_err_partial & (~l2if_pa_err))), lit(1, width: 1), ((~l2if_ucb_data[63]) & ff_err_sts_bit40_q))
    l2if_err_sts_reg_in <= cat(
      l2if_err_sts_reg_in_22_22, l2if_err_sts_reg_in_21_21, l2if_err_sts_reg_in_20_20,
      l2if_err_sts_reg_in_19_19, l2if_err_sts_reg_in_18_18, l2if_err_sts_reg_in_17_17,
      l2if_err_sts_reg_in_16_16, l2if_err_sts_reg_in_15_0
    )
    l2if_split_rd_addr_hi <= cat(
      dram_rd_addr_gen_hi_rank_adr, dram_rd_addr_gen_hi_addr_parity, dram_rd_addr_gen_hi_stack_adr,
      dram_rd_addr_gen_hi_addr_err, dram_rd_addr_gen_hi_ras_adr, dram_rd_addr_gen_hi_cas_adr,
      dram_rd_addr_gen_hi_bank_adr
    )
    l2if_split_rd_addr_lo <= cat(
      dram_rd_addr_gen_lo_rank_adr, dram_rd_addr_gen_lo_addr_parity, dram_rd_addr_gen_lo_stack_adr,
      dram_rd_addr_gen_lo_addr_err, dram_rd_addr_gen_lo_ras_adr, dram_rd_addr_gen_lo_cas_adr,
      dram_rd_addr_gen_lo_bank_adr
    )
    l2if_split_wr_addr_hi <= cat(
      dram_wr_addr_gen_hi_rank_adr, dram_wr_addr_gen_hi_addr_parity, dram_wr_addr_gen_hi_stack_adr,
      dram_wr_addr_gen_hi_addr_err, dram_wr_addr_gen_hi_ras_adr, dram_wr_addr_gen_hi_cas_adr,
      dram_wr_addr_gen_hi_bank_adr
    )
    l2if_split_wr_addr_lo <= cat(
      dram_wr_addr_gen_lo_rank_adr, dram_wr_addr_gen_lo_addr_parity, dram_wr_addr_gen_lo_stack_adr,
      dram_wr_addr_gen_lo_addr_err, dram_wr_addr_gen_lo_ras_adr, dram_wr_addr_gen_lo_cas_adr,
      dram_wr_addr_gen_lo_bank_adr
    )
    l2if_rd_ecc_d1 <= cat(dram_ecc_cor_hi_syndrome, dram_ecc_cor_lo_syndrome)
    data_mecc0 <= cat(l2_mecc03_q, l2_mecc02_q, l2_mecc01_q, l2_mecc00_q)
    data_mecc1 <= cat(l2_mecc13_q, l2_mecc12_q, l2_mecc11_q, l2_mecc10_q)
    data_mecc2 <= cat(l2_mecc23_q, l2_mecc22_q, l2_mecc21_q, l2_mecc20_q)
    data_mecc3 <= cat(l2_mecc33_q, l2_mecc32_q, l2_mecc31_q, l2_mecc30_q)
    data_mecc4 <= cat(l2_mecc43_q, l2_mecc42_q, l2_mecc41_q, l2_mecc40_q)
    data_mecc5 <= cat(l2_mecc53_q, l2_mecc52_q, l2_mecc51_q, l2_mecc50_q)
    data_mecc6 <= cat(l2_mecc63_q, l2_mecc62_q, l2_mecc61_q, l2_mecc60_q)
    data_mecc7 <= cat(l2_mecc73_q, l2_mecc72_q, l2_mecc71_q, l2_mecc70_q)
    err_sts_reg <= cat(
      ff_err_sts_bit40_q, ff_err_sts_bit39_q, ff_err_sts_bit37_q, ff_err_sts_bit36_q,
      ff_err_sts_bit33_q, ff_err_sts_bit32_q, ff_err_sts_bit31_q, ff_err_syn_q
    )
  end
end
