# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi.v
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

# design/sys/iop/jbi/rtl/jbi.v:33 (fixed configuration)
class Jbi < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi"
  end

  input :phase_10ps
  output :jbi_ddr3_scanout18
  output :jbi_clk_tr
  output :jbi_jbusr_so
  output :jbi_jbusr_se
  output :jbi_sctag0_req, width: 32
  output :jbi_scbuf0_ecc, width: 7
  output :jbi_sctag0_req_vld
  output :jbi_sctag1_req, width: 32
  output :jbi_scbuf1_ecc, width: 7
  output :jbi_sctag1_req_vld
  output :jbi_sctag2_req, width: 32
  output :jbi_scbuf2_ecc, width: 7
  output :jbi_sctag2_req_vld
  output :jbi_sctag3_req, width: 32
  output :jbi_scbuf3_ecc, width: 7
  output :jbi_sctag3_req_vld
  output :jbi_iob_pio_vld
  output :jbi_iob_pio_data, width: 16
  output :jbi_iob_pio_stall
  output :jbi_iob_mondo_vld
  output :jbi_iob_mondo_data, width: 8
  output :jbi_io_ssi_mosi
  output :jbi_io_ssi_sck
  output :jbi_iob_spi_vld
  output :jbi_iob_spi_data, width: 4
  output :jbi_iob_spi_stall
  output :jbi_io_j_req0_out_l
  output :jbi_io_j_req0_out_en
  output :jbi_io_j_adtype, width: 8
  output :jbi_io_j_adtype_en
  output :jbi_io_j_ad, width: 128
  output :jbi_io_j_ad_en, width: 4
  output :jbi_io_j_pack0, width: 3
  output :jbi_io_j_pack0_en
  output :jbi_io_j_pack1, width: 3
  output :jbi_io_j_pack1_en
  output :jbi_io_j_adp, width: 4
  output :jbi_io_j_adp_en
  output :jbi_io_config_dtl, width: 2
  input :cmp_gclk
  input :cmp_arst_l
  input :cmp_grst_l
  input :jbus_gclk
  input :jbus_arst_l
  input :jbus_grst_l
  input :ctu_jbi_ssiclk
  input :ctu_jbi_tx_en
  input :ctu_jbi_rx_en
  input :ctu_jbi_fst_rst_l
  input :clk_jbi_jbus_cken
  input :clk_jbi_cmp_cken
  input :global_shift_enable
  input :ctu_tst_scanmode
  input :ctu_tst_pre_grst_l
  input :ctu_tst_scan_disable
  input :ctu_tst_macrotest
  input :ctu_tst_short_chain
  input :ddr3_jbi_scanin18
  input :jbusr_jbi_si
  input :sctag0_jbi_iq_dequeue
  input :sctag0_jbi_wib_dequeue
  input :scbuf0_jbi_data, width: 32
  input :scbuf0_jbi_ctag_vld
  input :scbuf0_jbi_ue_err
  input :sctag0_jbi_por_req_buf
  input :sctag1_jbi_iq_dequeue
  input :sctag1_jbi_wib_dequeue
  input :scbuf1_jbi_data, width: 32
  input :scbuf1_jbi_ctag_vld
  input :scbuf1_jbi_ue_err
  input :sctag1_jbi_por_req_buf
  input :sctag2_jbi_iq_dequeue
  input :sctag2_jbi_wib_dequeue
  input :scbuf2_jbi_data, width: 32
  input :scbuf2_jbi_ctag_vld
  input :scbuf2_jbi_ue_err
  input :sctag2_jbi_por_req_buf
  input :sctag3_jbi_iq_dequeue
  input :sctag3_jbi_wib_dequeue
  input :scbuf3_jbi_data, width: 32
  input :scbuf3_jbi_ctag_vld
  input :scbuf3_jbi_ue_err
  input :sctag3_jbi_por_req_buf
  input :iob_jbi_pio_stall
  input :iob_jbi_pio_vld
  input :iob_jbi_pio_data, width: 64
  input :iob_jbi_mondo_ack
  input :iob_jbi_mondo_nack
  input :io_jbi_ssi_miso
  input :io_jbi_ext_int_l
  input :iob_jbi_spi_vld
  input :iob_jbi_spi_data, width: 4
  input :iob_jbi_spi_stall
  input :io_jbi_j_req4_in_l
  input :io_jbi_j_req5_in_l
  input :io_jbi_j_adtype, width: 8
  input :io_jbi_j_ad, width: 128
  input :io_jbi_j_pack4, width: 3
  input :io_jbi_j_pack5, width: 3
  input :io_jbi_j_adp, width: 4
  input :io_jbi_j_par
  input :iob_jbi_dbg_hi_data, width: 48
  input :iob_jbi_dbg_hi_vld
  input :iob_jbi_dbg_lo_data, width: 48
  input :iob_jbi_dbg_lo_vld

  wire :MT_so_0
  wire :cmp_rclk
  wire :cmp_rst_l
  wire :csr_16x65array_margin, width: 5
  wire :csr_16x81array_margin, width: 5
  wire :csr_csr_read_data, width: 64
  wire :csr_dok_on
  wire :csr_int_req
  wire :csr_jbi_arb_timeout_timeval, width: 32
  wire :csr_jbi_config2_iq_high, width: 4
  wire :csr_jbi_config2_iq_low, width: 4
  wire :csr_jbi_config2_max_pio, width: 4
  wire :csr_jbi_config2_max_rd, width: 2
  wire :csr_jbi_config2_max_wr, width: 4
  wire :csr_jbi_config2_max_wris, width: 2
  wire :csr_jbi_config2_ord_int
  wire :csr_jbi_config2_ord_pio
  wire :csr_jbi_config2_ord_rd
  wire :csr_jbi_config2_ord_wr
  wire :csr_jbi_config_arb_mode, width: 2
  wire :csr_jbi_config_port_pres, width: 7
  wire :csr_jbi_debug_arb_aggr_arb
  wire :csr_jbi_debug_arb_alternate
  wire :csr_jbi_debug_arb_alternate_set_l
  wire :csr_jbi_debug_arb_data_arb
  wire :csr_jbi_debug_arb_hi_water, width: 5
  wire :csr_jbi_debug_arb_lo_water, width: 5
  wire :csr_jbi_debug_arb_max_wait, width: 10
  wire :csr_jbi_debug_arb_tstamp_wrap, width: 7
  wire :csr_jbi_debug_info_enb
  wire :csr_jbi_err_inject_count, width: 24
  wire :csr_jbi_err_inject_errtype
  wire :csr_jbi_err_inject_input
  wire :csr_jbi_err_inject_output
  wire :csr_jbi_err_inject_xormask, width: 4
  wire :csr_jbi_error_config_erren
  wire :csr_jbi_error_config_fe_enb
  wire :csr_jbi_error_config_sigen
  wire :csr_jbi_intr_timeout_rst_l
  wire :csr_jbi_intr_timeout_timeval, width: 32
  wire :csr_jbi_l2_timeout_timeval, width: 32
  wire :csr_jbi_log_enb_apar
  wire :csr_jbi_log_enb_dpar_o
  wire :csr_jbi_log_enb_dpar_rd
  wire :csr_jbi_log_enb_dpar_wr
  wire :csr_jbi_log_enb_err_cycle
  wire :csr_jbi_log_enb_nonex_rd
  wire :csr_jbi_log_enb_read_to
  wire :csr_jbi_log_enb_rep_ue
  wire :csr_jbi_log_enb_unexp_dr
  wire :csr_jbi_memsize_size, width: 8
  wire :csr_jbi_trans_timeout_timeval, width: 32
  wire :dbg_data, width: 128
  wire :dbg_req_arbitrate
  wire :dbg_req_priority
  wire :dbg_req_transparent
  wire :jbi_log_arb_aok, width: 7
  wire :jbi_log_arb_dok, width: 7
  wire :jbi_log_arb_jreq, width: 7
  wire :jbi_log_arb_myreq, width: 3
  wire :jbi_log_arb_reqtype, width: 3
  wire :jbus_rclk
  wire :jbus_rst_l
  wire :min_aok_off
  wire :min_aok_on
  wire :min_csr_err_adtype
  wire :min_csr_err_apar
  wire :min_csr_err_dpar_o
  wire :min_csr_err_dpar_rd
  wire :min_csr_err_dpar_wr
  wire :min_csr_err_err_cycle
  wire :min_csr_err_illegal
  wire :min_csr_err_l2_to0
  wire :min_csr_err_l2_to1
  wire :min_csr_err_l2_to2
  wire :min_csr_err_l2_to3
  wire :min_csr_err_nonex_rd
  wire :min_csr_err_nonex_wr
  wire :min_csr_err_rep_ue
  wire :min_csr_err_unexp_dr
  wire :min_csr_err_unmap_wr
  wire :min_csr_err_unsupp
  wire :min_csr_inject_input_done
  wire :min_csr_log_addr_addr, width: 43
  wire :min_csr_log_addr_adtype, width: 8
  wire :min_csr_log_addr_owner, width: 3
  wire :min_csr_log_addr_ttype, width: 5
  wire :min_csr_log_ctl_adtype0, width: 8
  wire :min_csr_log_ctl_adtype1, width: 8
  wire :min_csr_log_ctl_adtype2, width: 8
  wire :min_csr_log_ctl_adtype3, width: 8
  wire :min_csr_log_ctl_adtype4, width: 8
  wire :min_csr_log_ctl_adtype5, width: 8
  wire :min_csr_log_ctl_adtype6, width: 8
  wire :min_csr_log_ctl_owner, width: 3
  wire :min_csr_log_ctl_parity, width: 4
  wire :min_csr_log_data0, width: 64
  wire :min_csr_log_data1, width: 64
  wire :min_csr_perf_blk_q0, width: 4
  wire :min_csr_perf_blk_q1, width: 4
  wire :min_csr_perf_blk_q2, width: 4
  wire :min_csr_perf_blk_q3, width: 4
  wire :min_csr_perf_dma_rd_in
  wire :min_csr_perf_dma_rd_latency, width: 5
  wire :min_csr_perf_dma_wr
  wire :min_csr_perf_dma_wr8
  wire :min_csr_write_log_addr
  wire :min_free
  wire :min_free_jid, width: 6
  wire :min_j_ad_ff, width: 128
  wire :min_mondo_data_err
  wire :min_mondo_data_push
  wire :min_mondo_hdr_push
  wire :min_mout_inject_err
  wire :min_oldest_wri_tag, width: 8
  wire :min_pio_data_err
  wire :min_pio_rtrn_push
  wire :min_pre_wri_tag, width: 8
  wire :min_snp_launch
  wire :min_trans_jid, width: 6
  wire :mout_csr_err_arb_to
  wire :mout_csr_err_cpar
  wire :mout_csr_err_fatal, width: 2
  wire :mout_csr_err_read_to
  wire :mout_csr_inject_output_done
  wire :mout_csr_jbi_log_par_jpack0, width: 3
  wire :mout_csr_jbi_log_par_jpack1, width: 3
  wire :mout_csr_jbi_log_par_jpack4, width: 3
  wire :mout_csr_jbi_log_par_jpack5, width: 3
  wire :mout_csr_jbi_log_par_jpar
  wire :mout_csr_jbi_log_par_jreq, width: 7
  wire :mout_dbg_pop
  wire :mout_dsbl_sampling
  wire :mout_min_inject_err_done
  wire :mout_min_jbus_owner, width: 6
  wire :mout_mondo_pop
  wire :mout_nack
  wire :mout_nack_buf_id, width: 2
  wire :mout_nack_thr_id, width: 6
  wire :mout_perf_aok_off
  wire :mout_perf_dok_off
  wire :mout_pio_pop
  wire :mout_pio_req_adv
  wire :mout_port_4_present
  wire :mout_port_5_present
  wire :mout_scb0_jbus_rd_ack
  wire :mout_scb0_jbus_wr_ack
  wire :mout_scb1_jbus_rd_ack
  wire :mout_scb1_jbus_wr_ack
  wire :mout_scb2_jbus_rd_ack
  wire :mout_scb2_jbus_wr_ack
  wire :mout_scb3_jbus_rd_ack
  wire :mout_scb3_jbus_wr_ack
  wire :mout_trans_valid
  wire :mout_trans_yid, width: 10
  wire :ncio_csr_err_intr_to, width: 32
  wire :ncio_csr_perf_pio_rd_latency, width: 5
  wire :ncio_csr_perf_pio_rd_out
  wire :ncio_csr_perf_pio_wr
  wire :ncio_csr_read_addr, width: 24
  wire :ncio_csr_write
  wire :ncio_csr_write_addr, width: 24
  wire :ncio_csr_write_data, width: 64
  wire :ncio_makq_level, width: 5
  wire :ncio_mondo_ack
  wire :ncio_mondo_agnt_id, width: 5
  wire :ncio_mondo_cpu_id, width: 5
  wire :ncio_mondo_req
  wire :ncio_mout_nack_pop
  wire :ncio_pio_ad, width: 64
  wire :ncio_pio_be, width: 16
  wire :ncio_pio_req
  wire :ncio_pio_req_dest, width: 2
  wire :ncio_pio_req_rw
  wire :ncio_pio_ue
  wire :ncio_prqq_level, width: 5
  wire :ncio_yid, width: 10
  wire :rst_tri_en
  wire :rx_en_local
  wire :se
  wire :sehold
  wire :testmux_sel
  wire :tx_en_local
  wire :MT_long_chain_so_0
  wire :MT_short_chain_so_0
  wire :cmp_rst_l_ff0
  wire :cmp_rst_l_ff1
  wire :u_jbus_header_si
  wire :u_jbus_header_adbginit_l
  wire :u_jbus_header_gdbginit_l
  wire :u_cmp_header_si
  wire :u_cmp_header_adbginit_l
  wire :u_cmp_header_gdbginit_l
  wire :u_sync_header_dram_rx_sync_global
  wire :u_sync_header_dram_tx_sync_global
  wire :u_sync_header_si
  wire :u_test_stub_long_chain_so_1
  wire :u_test_stub_short_chain_so_1
  wire :u_test_stub_long_chain_so_2
  wire :u_test_stub_short_chain_so_2
  wire :u_min_min_csr_log_addr_owner, width: 3
  wire :u_min_min_csr_log_addr_adtype, width: 8
  wire :u_min_min_csr_log_addr_ttype, width: 5
  wire :u_min_min_csr_log_addr_addr, width: 43
  wire :u_min_min_csr_log_data0, width: 64
  wire :u_min_min_csr_log_data1, width: 64
  wire :u_min_min_csr_log_ctl_owner, width: 3
  wire :u_min_min_csr_log_ctl_parity, width: 4
  wire :u_min_min_csr_log_ctl_adtype0, width: 8
  wire :u_min_min_csr_log_ctl_adtype1, width: 8
  wire :u_min_min_csr_log_ctl_adtype2, width: 8
  wire :u_min_min_csr_log_ctl_adtype3, width: 8
  wire :u_min_min_csr_log_ctl_adtype4, width: 8
  wire :u_min_min_csr_log_ctl_adtype5, width: 8
  wire :u_min_min_csr_log_ctl_adtype6, width: 8
  wire :u_min_min_csr_perf_dma_rd_latency, width: 5
  wire :u_min_min_csr_perf_blk_q0, width: 4
  wire :u_min_min_csr_perf_blk_q1, width: 4
  wire :u_min_min_csr_perf_blk_q2, width: 4
  wire :u_min_min_csr_perf_blk_q3, width: 4
  wire :u_min_jbi_sctag0_req, width: 32
  wire :u_min_jbi_scbuf0_ecc, width: 7
  wire :u_min_jbi_sctag1_req, width: 32
  wire :u_min_jbi_scbuf1_ecc, width: 7
  wire :u_min_jbi_sctag2_req, width: 32
  wire :u_min_jbi_scbuf2_ecc, width: 7
  wire :u_min_jbi_sctag3_req, width: 32
  wire :u_min_jbi_scbuf3_ecc, width: 7
  wire :u_min_min_trans_jid, width: 6
  wire :u_min_min_free_jid, width: 6
  wire :u_min_min_j_ad_ff, width: 128
  wire :u_min_min_oldest_wri_tag, width: 8
  wire :u_min_min_pre_wri_tag, width: 8
  wire :u_mout_jbi_io_j_adtype, width: 8
  wire :u_mout_jbi_io_j_ad, width: 128
  wire :u_mout_jbi_io_j_ad_en, width: 4
  wire :u_mout_jbi_io_j_adp, width: 4
  wire :u_mout_jbi_io_j_pack0, width: 3
  wire :u_mout_jbi_io_j_pack1, width: 3
  wire :u_mout_mout_trans_yid, width: 10
  wire :u_mout_mout_nack_buf_id, width: 2
  wire :u_mout_mout_nack_thr_id, width: 6
  wire :u_mout_mout_min_jbus_owner, width: 6
  wire :u_mout_mout_csr_jbi_log_par_jpack0, width: 3
  wire :u_mout_mout_csr_jbi_log_par_jpack1, width: 3
  wire :u_mout_mout_csr_jbi_log_par_jpack4, width: 3
  wire :u_mout_mout_csr_jbi_log_par_jpack5, width: 3
  wire :u_mout_mout_csr_jbi_log_par_jreq, width: 7
  wire :u_mout_jbi_log_arb_myreq, width: 3
  wire :u_mout_jbi_log_arb_reqtype, width: 3
  wire :u_mout_jbi_log_arb_aok, width: 7
  wire :u_mout_jbi_log_arb_dok, width: 7
  wire :u_mout_jbi_log_arb_jreq, width: 7
  wire :u_mout_mout_csr_err_fatal, width: 2
  wire :u_mout_min_free_jid, width: 4
  wire :u_ncio_ncio_csr_err_intr_to, width: 32
  wire :u_ncio_ncio_csr_perf_pio_rd_latency, width: 5
  wire :u_ncio_ncio_csr_read_addr, width: 24
  wire :u_ncio_ncio_csr_write_addr, width: 24
  wire :u_ncio_ncio_csr_write_data, width: 64
  wire :u_ncio_jbi_iob_pio_data, width: 16
  wire :u_ncio_jbi_iob_mondo_data, width: 8
  wire :u_ncio_ncio_pio_req_dest, width: 2
  wire :u_ncio_ncio_pio_be, width: 16
  wire :u_ncio_ncio_pio_ad, width: 64
  wire :u_ncio_ncio_yid, width: 10
  wire :u_ncio_ncio_prqq_level, width: 5
  wire :u_ncio_ncio_mondo_agnt_id, width: 5
  wire :u_ncio_ncio_mondo_cpu_id, width: 5
  wire :u_ncio_ncio_makq_level, width: 5
  wire :u_ssi_jbi_iob_spi_data, width: 4
  wire :u_dbg_dbg_data, width: 128
  wire :u_csr_csr_csr_read_data, width: 64
  wire :u_csr_csr_jbi_config_port_pres, width: 7
  wire :u_csr_jbi_io_config_dtl, width: 2
  wire :u_csr_csr_jbi_config_arb_mode, width: 2
  wire :u_csr_csr_jbi_config2_iq_high, width: 4
  wire :u_csr_csr_jbi_config2_iq_low, width: 4
  wire :u_csr_csr_jbi_config2_max_rd, width: 2
  wire :u_csr_csr_jbi_config2_max_wris, width: 2
  wire :u_csr_csr_jbi_config2_max_wr, width: 4
  wire :u_csr_csr_jbi_config2_max_pio, width: 4
  wire :u_csr_csr_16x65array_margin, width: 5
  wire :u_csr_csr_16x81array_margin, width: 5
  wire :u_csr_csr_jbi_debug_arb_tstamp_wrap, width: 7
  wire :u_csr_csr_jbi_debug_arb_hi_water, width: 5
  wire :u_csr_csr_jbi_debug_arb_lo_water, width: 5
  wire :u_csr_csr_jbi_debug_arb_max_wait, width: 10
  wire :u_csr_csr_jbi_err_inject_xormask, width: 4
  wire :u_csr_csr_jbi_err_inject_count, width: 24
  wire :u_csr_csr_jbi_l2_timeout_timeval, width: 32
  wire :u_csr_csr_jbi_arb_timeout_timeval, width: 32
  wire :u_csr_csr_jbi_trans_timeout_timeval, width: 32
  wire :u_csr_csr_jbi_intr_timeout_timeval, width: 32
  wire :u_csr_csr_jbi_memsize_size, width: 8

  instance :u_jbus_header, BwClkClJbiJbus
  port :phase_10ps => [:u_jbus_header, :phase_10ps]
  port [:u_jbus_header, :cluster_grst_l] => :jbus_rst_l
  port [:u_jbus_header, :rclk] => :jbus_rclk
  port :u_jbus_header_si => [:u_jbus_header, :si]
  port :se => [:u_jbus_header, :se]
  port :u_jbus_header_adbginit_l => [:u_jbus_header, :adbginit_l]
  port :u_jbus_header_gdbginit_l => [:u_jbus_header, :gdbginit_l]
  port :jbus_arst_l => [:u_jbus_header, :arst_l]
  port :jbus_grst_l => [:u_jbus_header, :grst_l]
  port :clk_jbi_jbus_cken => [:u_jbus_header, :cluster_cken]
  port :jbus_gclk => [:u_jbus_header, :gclk]

  instance :u_cmp_header, BwClkClJbiCmp
  port :phase_10ps => [:u_cmp_header, :phase_10ps]
  port [:u_cmp_header, :cluster_grst_l] => :cmp_rst_l
  port [:u_cmp_header, :rclk] => :cmp_rclk
  port :u_cmp_header_si => [:u_cmp_header, :si]
  port :se => [:u_cmp_header, :se]
  port :u_cmp_header_adbginit_l => [:u_cmp_header, :adbginit_l]
  port :u_cmp_header_gdbginit_l => [:u_cmp_header, :gdbginit_l]
  port :cmp_arst_l => [:u_cmp_header, :arst_l]
  port :cmp_grst_l => [:u_cmp_header, :grst_l]
  port :clk_jbi_cmp_cken => [:u_cmp_header, :cluster_cken]
  port :cmp_gclk => [:u_cmp_header, :gclk]

  instance :u_sync_header, ClusterHeaderSync
  port [:u_sync_header, :jbus_rx_sync_local] => :rx_en_local
  port [:u_sync_header, :jbus_tx_sync_local] => :tx_en_local
  port :u_sync_header_dram_rx_sync_global => [:u_sync_header, :dram_rx_sync_global]
  port :u_sync_header_dram_tx_sync_global => [:u_sync_header, :dram_tx_sync_global]
  port :ctu_jbi_rx_en => [:u_sync_header, :jbus_rx_sync_global]
  port :ctu_jbi_tx_en => [:u_sync_header, :jbus_tx_sync_global]
  port :cmp_gclk => [:u_sync_header, :cmp_gclk]
  port :cmp_rclk => [:u_sync_header, :cmp_rclk]
  port :u_sync_header_si => [:u_sync_header, :si]
  port :se => [:u_sync_header, :se]

  instance :u_dffrl_async_cmp_rst_l_ff0, DffrlAsyncNs, SIZE: 1
  port :cmp_rst_l => [:u_dffrl_async_cmp_rst_l_ff0, :din]
  port :cmp_rclk => [:u_dffrl_async_cmp_rst_l_ff0, :clk]
  port :cmp_arst_l => [:u_dffrl_async_cmp_rst_l_ff0, :rst_l]
  port [:u_dffrl_async_cmp_rst_l_ff0, :q] => :cmp_rst_l_ff0

  instance :u_dffrl_async_cmp_rst_l_ff1, DffrlAsyncNs, SIZE: 1
  port :cmp_rst_l => [:u_dffrl_async_cmp_rst_l_ff1, :din]
  port :cmp_rclk => [:u_dffrl_async_cmp_rst_l_ff1, :clk]
  port :cmp_arst_l => [:u_dffrl_async_cmp_rst_l_ff1, :rst_l]
  port [:u_dffrl_async_cmp_rst_l_ff1, :q] => :cmp_rst_l_ff1

  instance :u_test_stub, TestStubScan
  port [:u_test_stub, :mem_write_disable] => :rst_tri_en
  port [:u_test_stub, :sehold] => :sehold
  port [:u_test_stub, :se] => :se
  port [:u_test_stub, :mem_bypass] => :testmux_sel
  port [:u_test_stub, :so_0] => :MT_so_0
  port :ctu_tst_pre_grst_l => [:u_test_stub, :ctu_tst_pre_grst_l]
  port :jbus_arst_l => [:u_test_stub, :arst_l]
  port :global_shift_enable => [:u_test_stub, :global_shift_enable]
  port :ctu_tst_scan_disable => [:u_test_stub, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:u_test_stub, :ctu_tst_scanmode]
  port :ctu_tst_macrotest => [:u_test_stub, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:u_test_stub, :ctu_tst_short_chain]
  port :MT_long_chain_so_0 => [:u_test_stub, :long_chain_so_0]
  port :MT_short_chain_so_0 => [:u_test_stub, :short_chain_so_0]
  port :u_test_stub_long_chain_so_1 => [:u_test_stub, :long_chain_so_1]
  port :u_test_stub_short_chain_so_1 => [:u_test_stub, :short_chain_so_1]
  port :u_test_stub_long_chain_so_2 => [:u_test_stub, :long_chain_so_2]
  port :u_test_stub_short_chain_so_2 => [:u_test_stub, :short_chain_so_2]

  instance :u_min, JbiMin
  port [:u_min, :min_csr_inject_input_done] => :min_csr_inject_input_done
  port [:u_min, :min_csr_err_apar] => :min_csr_err_apar
  port [:u_min, :min_csr_err_adtype] => :min_csr_err_adtype
  port [:u_min, :min_csr_err_dpar_wr] => :min_csr_err_dpar_wr
  port [:u_min, :min_csr_err_dpar_rd] => :min_csr_err_dpar_rd
  port [:u_min, :min_csr_err_dpar_o] => :min_csr_err_dpar_o
  port [:u_min, :min_csr_err_rep_ue] => :min_csr_err_rep_ue
  port [:u_min, :min_csr_err_illegal] => :min_csr_err_illegal
  port [:u_min, :min_csr_err_unsupp] => :min_csr_err_unsupp
  port [:u_min, :min_csr_err_nonex_wr] => :min_csr_err_nonex_wr
  port [:u_min, :min_csr_err_nonex_rd] => :min_csr_err_nonex_rd
  port [:u_min, :min_csr_err_unmap_wr] => :min_csr_err_unmap_wr
  port [:u_min, :min_csr_err_err_cycle] => :min_csr_err_err_cycle
  port [:u_min, :min_csr_err_unexp_dr] => :min_csr_err_unexp_dr
  port [:u_min, :min_csr_err_l2_to0] => :min_csr_err_l2_to0
  port [:u_min, :min_csr_err_l2_to1] => :min_csr_err_l2_to1
  port [:u_min, :min_csr_err_l2_to2] => :min_csr_err_l2_to2
  port [:u_min, :min_csr_err_l2_to3] => :min_csr_err_l2_to3
  port [:u_min, :min_csr_write_log_addr] => :min_csr_write_log_addr
  port [:u_min, :min_csr_log_addr_owner] => :u_min_min_csr_log_addr_owner
  port [:u_min, :min_csr_log_addr_adtype] => :u_min_min_csr_log_addr_adtype
  port [:u_min, :min_csr_log_addr_ttype] => :u_min_min_csr_log_addr_ttype
  port [:u_min, :min_csr_log_addr_addr] => :u_min_min_csr_log_addr_addr
  port [:u_min, :min_csr_log_data0] => :u_min_min_csr_log_data0
  port [:u_min, :min_csr_log_data1] => :u_min_min_csr_log_data1
  port [:u_min, :min_csr_log_ctl_owner] => :u_min_min_csr_log_ctl_owner
  port [:u_min, :min_csr_log_ctl_parity] => :u_min_min_csr_log_ctl_parity
  port [:u_min, :min_csr_log_ctl_adtype0] => :u_min_min_csr_log_ctl_adtype0
  port [:u_min, :min_csr_log_ctl_adtype1] => :u_min_min_csr_log_ctl_adtype1
  port [:u_min, :min_csr_log_ctl_adtype2] => :u_min_min_csr_log_ctl_adtype2
  port [:u_min, :min_csr_log_ctl_adtype3] => :u_min_min_csr_log_ctl_adtype3
  port [:u_min, :min_csr_log_ctl_adtype4] => :u_min_min_csr_log_ctl_adtype4
  port [:u_min, :min_csr_log_ctl_adtype5] => :u_min_min_csr_log_ctl_adtype5
  port [:u_min, :min_csr_log_ctl_adtype6] => :u_min_min_csr_log_ctl_adtype6
  port [:u_min, :min_csr_perf_dma_rd_in] => :min_csr_perf_dma_rd_in
  port [:u_min, :min_csr_perf_dma_wr] => :min_csr_perf_dma_wr
  port [:u_min, :min_csr_perf_dma_rd_latency] => :u_min_min_csr_perf_dma_rd_latency
  port [:u_min, :min_csr_perf_dma_wr8] => :min_csr_perf_dma_wr8
  port [:u_min, :min_csr_perf_blk_q0] => :u_min_min_csr_perf_blk_q0
  port [:u_min, :min_csr_perf_blk_q1] => :u_min_min_csr_perf_blk_q1
  port [:u_min, :min_csr_perf_blk_q2] => :u_min_min_csr_perf_blk_q2
  port [:u_min, :min_csr_perf_blk_q3] => :u_min_min_csr_perf_blk_q3
  port [:u_min, :jbi_sctag0_req] => :u_min_jbi_sctag0_req
  port [:u_min, :jbi_scbuf0_ecc] => :u_min_jbi_scbuf0_ecc
  port [:u_min, :jbi_sctag0_req_vld] => :jbi_sctag0_req_vld
  port [:u_min, :jbi_sctag1_req] => :u_min_jbi_sctag1_req
  port [:u_min, :jbi_scbuf1_ecc] => :u_min_jbi_scbuf1_ecc
  port [:u_min, :jbi_sctag1_req_vld] => :jbi_sctag1_req_vld
  port [:u_min, :jbi_sctag2_req] => :u_min_jbi_sctag2_req
  port [:u_min, :jbi_scbuf2_ecc] => :u_min_jbi_scbuf2_ecc
  port [:u_min, :jbi_sctag2_req_vld] => :jbi_sctag2_req_vld
  port [:u_min, :jbi_sctag3_req] => :u_min_jbi_sctag3_req
  port [:u_min, :jbi_scbuf3_ecc] => :u_min_jbi_scbuf3_ecc
  port [:u_min, :jbi_sctag3_req_vld] => :jbi_sctag3_req_vld
  port [:u_min, :min_mout_inject_err] => :min_mout_inject_err
  port [:u_min, :min_trans_jid] => :u_min_min_trans_jid
  port [:u_min, :min_snp_launch] => :min_snp_launch
  port [:u_min, :min_free] => :min_free
  port [:u_min, :min_free_jid] => :u_min_min_free_jid
  port [:u_min, :min_aok_on] => :min_aok_on
  port [:u_min, :min_aok_off] => :min_aok_off
  port [:u_min, :min_j_ad_ff] => :u_min_min_j_ad_ff
  port [:u_min, :min_pio_rtrn_push] => :min_pio_rtrn_push
  port [:u_min, :min_pio_data_err] => :min_pio_data_err
  port [:u_min, :min_mondo_hdr_push] => :min_mondo_hdr_push
  port [:u_min, :min_mondo_data_push] => :min_mondo_data_push
  port [:u_min, :min_mondo_data_err] => :min_mondo_data_err
  port [:u_min, :min_oldest_wri_tag] => :u_min_min_oldest_wri_tag
  port [:u_min, :min_pre_wri_tag] => :u_min_min_pre_wri_tag
  port :jbus_rclk => [:u_min, :clk]
  port :jbus_rst_l => [:u_min, :rst_l]
  port :jbus_arst_l => [:u_min, :arst_l]
  port :testmux_sel => [:u_min, :testmux_sel]
  port :rst_tri_en => [:u_min, :rst_tri_en]
  port :cmp_rclk => [:u_min, :cpu_clk]
  port :cmp_rst_l => [:u_min, :cpu_rst_l]
  port :tx_en_local => [:u_min, :cpu_tx_en]
  port :rx_en_local => [:u_min, :cpu_rx_en]
  port :sehold => [:u_min, :hold]
  port :csr_16x65array_margin => [:u_min, :csr_16x65array_margin]
  port :csr_jbi_config_port_pres => [:u_min, :csr_jbi_config_port_pres]
  port :csr_jbi_error_config_erren => [:u_min, :csr_jbi_error_config_erren]
  port :csr_jbi_log_enb_apar => [:u_min, :csr_jbi_log_enb_apar]
  port :csr_jbi_log_enb_dpar_wr => [:u_min, :csr_jbi_log_enb_dpar_wr]
  port :csr_jbi_log_enb_dpar_rd => [:u_min, :csr_jbi_log_enb_dpar_rd]
  port :csr_jbi_log_enb_rep_ue => [:u_min, :csr_jbi_log_enb_rep_ue]
  port :csr_jbi_log_enb_nonex_rd => [:u_min, :csr_jbi_log_enb_nonex_rd]
  port :csr_jbi_log_enb_err_cycle => [:u_min, :csr_jbi_log_enb_err_cycle]
  port :csr_jbi_log_enb_dpar_o => [:u_min, :csr_jbi_log_enb_dpar_o]
  port :csr_jbi_log_enb_unexp_dr => [:u_min, :csr_jbi_log_enb_unexp_dr]
  port :csr_jbi_config2_iq_high => [:u_min, :csr_jbi_config2_iq_high]
  port :csr_jbi_config2_iq_low => [:u_min, :csr_jbi_config2_iq_low]
  port :csr_jbi_config2_max_rd => [:u_min, :csr_jbi_config2_max_rd]
  port :csr_jbi_config2_max_wr => [:u_min, :csr_jbi_config2_max_wr]
  port :csr_jbi_config2_ord_rd => [:u_min, :csr_jbi_config2_ord_rd]
  port :csr_jbi_config2_ord_wr => [:u_min, :csr_jbi_config2_ord_wr]
  port :csr_jbi_memsize_size => [:u_min, :csr_jbi_memsize_size]
  port :csr_jbi_config2_max_wris => [:u_min, :csr_jbi_config2_max_wris]
  port :csr_jbi_l2_timeout_timeval => [:u_min, :csr_jbi_l2_timeout_timeval]
  port :csr_jbi_err_inject_input => [:u_min, :csr_jbi_err_inject_input]
  port :csr_jbi_err_inject_output => [:u_min, :csr_jbi_err_inject_output]
  port :csr_jbi_err_inject_errtype => [:u_min, :csr_jbi_err_inject_errtype]
  port :csr_jbi_err_inject_xormask => [:u_min, :csr_jbi_err_inject_xormask]
  port :csr_jbi_err_inject_count => [:u_min, :csr_jbi_err_inject_count]
  port :sctag0_jbi_iq_dequeue => [:u_min, :sctag0_jbi_iq_dequeue]
  port :sctag0_jbi_wib_dequeue => [:u_min, :sctag0_jbi_wib_dequeue]
  port :sctag1_jbi_iq_dequeue => [:u_min, :sctag1_jbi_iq_dequeue]
  port :sctag1_jbi_wib_dequeue => [:u_min, :sctag1_jbi_wib_dequeue]
  port :sctag2_jbi_iq_dequeue => [:u_min, :sctag2_jbi_iq_dequeue]
  port :sctag2_jbi_wib_dequeue => [:u_min, :sctag2_jbi_wib_dequeue]
  port :sctag3_jbi_iq_dequeue => [:u_min, :sctag3_jbi_iq_dequeue]
  port :sctag3_jbi_wib_dequeue => [:u_min, :sctag3_jbi_wib_dequeue]
  port :io_jbi_j_adtype => [:u_min, :io_jbi_j_adtype]
  port :io_jbi_j_ad => [:u_min, :io_jbi_j_ad]
  port :io_jbi_j_adp => [:u_min, :io_jbi_j_adp]
  port :mout_dsbl_sampling => [:u_min, :mout_dsbl_sampling]
  port :mout_scb0_jbus_wr_ack => [:u_min, :mout_scb0_jbus_wr_ack]
  port :mout_scb1_jbus_wr_ack => [:u_min, :mout_scb1_jbus_wr_ack]
  port :mout_scb2_jbus_wr_ack => [:u_min, :mout_scb2_jbus_wr_ack]
  port :mout_scb3_jbus_wr_ack => [:u_min, :mout_scb3_jbus_wr_ack]
  port :mout_scb0_jbus_rd_ack => [:u_min, :mout_scb0_jbus_rd_ack]
  port :mout_scb1_jbus_rd_ack => [:u_min, :mout_scb1_jbus_rd_ack]
  port :mout_scb2_jbus_rd_ack => [:u_min, :mout_scb2_jbus_rd_ack]
  port :mout_scb3_jbus_rd_ack => [:u_min, :mout_scb3_jbus_rd_ack]
  port :mout_trans_valid => [:u_min, :mout_trans_valid]
  port :mout_min_inject_err_done => [:u_min, :mout_min_inject_err_done]
  port :mout_min_jbus_owner => [:u_min, :mout_min_jbus_owner]

  instance :u_mout, JbiMout
  port [:u_mout, :mout_pio_req_adv] => :mout_pio_req_adv
  port [:u_mout, :mout_pio_pop] => :mout_pio_pop
  port [:u_mout, :mout_mondo_pop] => :mout_mondo_pop
  port [:u_mout, :jbi_io_j_adtype] => :u_mout_jbi_io_j_adtype
  port [:u_mout, :jbi_io_j_adtype_en] => :jbi_io_j_adtype_en
  port [:u_mout, :jbi_io_j_ad] => :u_mout_jbi_io_j_ad
  port [:u_mout, :jbi_io_j_ad_en] => :u_mout_jbi_io_j_ad_en
  port [:u_mout, :jbi_io_j_adp] => :u_mout_jbi_io_j_adp
  port [:u_mout, :jbi_io_j_adp_en] => :jbi_io_j_adp_en
  port [:u_mout, :jbi_io_j_req0_out_l] => :jbi_io_j_req0_out_l
  port [:u_mout, :jbi_io_j_req0_out_en] => :jbi_io_j_req0_out_en
  port [:u_mout, :jbi_io_j_pack0] => :u_mout_jbi_io_j_pack0
  port [:u_mout, :jbi_io_j_pack0_en] => :jbi_io_j_pack0_en
  port [:u_mout, :jbi_io_j_pack1] => :u_mout_jbi_io_j_pack1
  port [:u_mout, :jbi_io_j_pack1_en] => :jbi_io_j_pack1_en
  port [:u_mout, :mout_dsbl_sampling] => :mout_dsbl_sampling
  port [:u_mout, :mout_trans_yid] => :u_mout_mout_trans_yid
  port [:u_mout, :mout_trans_valid] => :mout_trans_valid
  port [:u_mout, :mout_scb0_jbus_wr_ack] => :mout_scb0_jbus_wr_ack
  port [:u_mout, :mout_scb1_jbus_wr_ack] => :mout_scb1_jbus_wr_ack
  port [:u_mout, :mout_scb2_jbus_wr_ack] => :mout_scb2_jbus_wr_ack
  port [:u_mout, :mout_scb3_jbus_wr_ack] => :mout_scb3_jbus_wr_ack
  port [:u_mout, :mout_scb0_jbus_rd_ack] => :mout_scb0_jbus_rd_ack
  port [:u_mout, :mout_scb1_jbus_rd_ack] => :mout_scb1_jbus_rd_ack
  port [:u_mout, :mout_scb2_jbus_rd_ack] => :mout_scb2_jbus_rd_ack
  port [:u_mout, :mout_scb3_jbus_rd_ack] => :mout_scb3_jbus_rd_ack
  port [:u_mout, :mout_nack] => :mout_nack
  port [:u_mout, :mout_nack_buf_id] => :u_mout_mout_nack_buf_id
  port [:u_mout, :mout_nack_thr_id] => :u_mout_mout_nack_thr_id
  port [:u_mout, :mout_min_inject_err_done] => :mout_min_inject_err_done
  port [:u_mout, :mout_csr_inject_output_done] => :mout_csr_inject_output_done
  port [:u_mout, :mout_min_jbus_owner] => :u_mout_mout_min_jbus_owner
  port [:u_mout, :mout_port_4_present] => :mout_port_4_present
  port [:u_mout, :mout_port_5_present] => :mout_port_5_present
  port [:u_mout, :mout_csr_err_cpar] => :mout_csr_err_cpar
  port [:u_mout, :mout_csr_jbi_log_par_jpar] => :mout_csr_jbi_log_par_jpar
  port [:u_mout, :mout_csr_jbi_log_par_jpack0] => :u_mout_mout_csr_jbi_log_par_jpack0
  port [:u_mout, :mout_csr_jbi_log_par_jpack1] => :u_mout_mout_csr_jbi_log_par_jpack1
  port [:u_mout, :mout_csr_jbi_log_par_jpack4] => :u_mout_mout_csr_jbi_log_par_jpack4
  port [:u_mout, :mout_csr_jbi_log_par_jpack5] => :u_mout_mout_csr_jbi_log_par_jpack5
  port [:u_mout, :mout_csr_jbi_log_par_jreq] => :u_mout_mout_csr_jbi_log_par_jreq
  port [:u_mout, :mout_csr_err_arb_to] => :mout_csr_err_arb_to
  port [:u_mout, :jbi_log_arb_myreq] => :u_mout_jbi_log_arb_myreq
  port [:u_mout, :jbi_log_arb_reqtype] => :u_mout_jbi_log_arb_reqtype
  port [:u_mout, :jbi_log_arb_aok] => :u_mout_jbi_log_arb_aok
  port [:u_mout, :jbi_log_arb_dok] => :u_mout_jbi_log_arb_dok
  port [:u_mout, :jbi_log_arb_jreq] => :u_mout_jbi_log_arb_jreq
  port [:u_mout, :mout_csr_err_fatal] => :u_mout_mout_csr_err_fatal
  port [:u_mout, :mout_csr_err_read_to] => :mout_csr_err_read_to
  port [:u_mout, :mout_perf_aok_off] => :mout_perf_aok_off
  port [:u_mout, :mout_perf_dok_off] => :mout_perf_dok_off
  port [:u_mout, :mout_dbg_pop] => :mout_dbg_pop
  port :scbuf0_jbi_data => [:u_mout, :scbuf0_jbi_data]
  port :scbuf0_jbi_ctag_vld => [:u_mout, :scbuf0_jbi_ctag_vld]
  port :scbuf0_jbi_ue_err => [:u_mout, :scbuf0_jbi_ue_err]
  port :sctag0_jbi_por_req_buf => [:u_mout, :sctag0_jbi_por_req_buf]
  port :scbuf1_jbi_data => [:u_mout, :scbuf1_jbi_data]
  port :scbuf1_jbi_ctag_vld => [:u_mout, :scbuf1_jbi_ctag_vld]
  port :scbuf1_jbi_ue_err => [:u_mout, :scbuf1_jbi_ue_err]
  port :sctag1_jbi_por_req_buf => [:u_mout, :sctag1_jbi_por_req_buf]
  port :scbuf2_jbi_data => [:u_mout, :scbuf2_jbi_data]
  port :scbuf2_jbi_ctag_vld => [:u_mout, :scbuf2_jbi_ctag_vld]
  port :scbuf2_jbi_ue_err => [:u_mout, :scbuf2_jbi_ue_err]
  port :sctag2_jbi_por_req_buf => [:u_mout, :sctag2_jbi_por_req_buf]
  port :scbuf3_jbi_data => [:u_mout, :scbuf3_jbi_data]
  port :scbuf3_jbi_ctag_vld => [:u_mout, :scbuf3_jbi_ctag_vld]
  port :scbuf3_jbi_ue_err => [:u_mout, :scbuf3_jbi_ue_err]
  port :sctag3_jbi_por_req_buf => [:u_mout, :sctag3_jbi_por_req_buf]
  port :ncio_pio_req => [:u_mout, :ncio_pio_req]
  port :ncio_pio_req_rw => [:u_mout, :ncio_pio_req_rw]
  port :ncio_pio_req_dest => [:u_mout, :ncio_pio_req_dest]
  port :ncio_pio_ad => [:u_mout, :ncio_pio_ad]
  port :ncio_pio_ue => [:u_mout, :ncio_pio_ue]
  port :ncio_pio_be => [:u_mout, :ncio_pio_be]
  port :ncio_yid => [:u_mout, :ncio_yid]
  port :ncio_mondo_req => [:u_mout, :ncio_mondo_req]
  port :ncio_mondo_ack => [:u_mout, :ncio_mondo_ack]
  port :ncio_mondo_agnt_id => [:u_mout, :ncio_mondo_agnt_id]
  port :ncio_mondo_cpu_id => [:u_mout, :ncio_mondo_cpu_id]
  port :ncio_prqq_level => [:u_mout, :ncio_prqq_level]
  port :ncio_makq_level => [:u_mout, :ncio_makq_level]
  port :io_jbi_j_pack4 => [:u_mout, :io_jbi_j_pack4]
  port :io_jbi_j_pack5 => [:u_mout, :io_jbi_j_pack5]
  port :io_jbi_j_req4_in_l => [:u_mout, :io_jbi_j_req4_in_l]
  port :io_jbi_j_req5_in_l => [:u_mout, :io_jbi_j_req5_in_l]
  port :io_jbi_j_par => [:u_mout, :io_jbi_j_par]
  port :min_free => [:u_mout, :min_free]
  port :u_mout_min_free_jid => [:u_mout, :min_free_jid]
  port :min_trans_jid => [:u_mout, :min_trans_jid]
  port :min_aok_on => [:u_mout, :min_aok_on]
  port :min_aok_off => [:u_mout, :min_aok_off]
  port :min_snp_launch => [:u_mout, :min_snp_launch]
  port :ncio_mout_nack_pop => [:u_mout, :ncio_mout_nack_pop]
  port :min_mout_inject_err => [:u_mout, :min_mout_inject_err]
  port :csr_jbi_config_arb_mode => [:u_mout, :csr_jbi_config_arb_mode]
  port :csr_jbi_arb_timeout_timeval => [:u_mout, :csr_jbi_arb_timeout_timeval]
  port :csr_jbi_trans_timeout_timeval => [:u_mout, :csr_jbi_trans_timeout_timeval]
  port :csr_jbi_err_inject_errtype => [:u_mout, :csr_jbi_err_inject_errtype]
  port :csr_jbi_err_inject_xormask => [:u_mout, :csr_jbi_err_inject_xormask]
  port :csr_jbi_debug_info_enb => [:u_mout, :csr_jbi_debug_info_enb]
  port :csr_dok_on => [:u_mout, :csr_dok_on]
  port :csr_jbi_debug_arb_aggr_arb => [:u_mout, :csr_jbi_debug_arb_aggr_arb]
  port :csr_jbi_error_config_fe_enb => [:u_mout, :csr_jbi_error_config_fe_enb]
  port :csr_jbi_log_enb_read_to => [:u_mout, :csr_jbi_log_enb_read_to]
  port :dbg_req_transparent => [:u_mout, :dbg_req_transparent]
  port :dbg_req_arbitrate => [:u_mout, :dbg_req_arbitrate]
  port :dbg_req_priority => [:u_mout, :dbg_req_priority]
  port :dbg_data => [:u_mout, :dbg_data]
  port :testmux_sel => [:u_mout, :testmux_sel]
  port :sehold => [:u_mout, :hold]
  port :rst_tri_en => [:u_mout, :rst_tri_en]
  port :cmp_rclk => [:u_mout, :cclk]
  port :cmp_rst_l_ff0 => [:u_mout, :crst_l]
  port :jbus_rclk => [:u_mout, :clk]
  port :jbus_rst_l => [:u_mout, :rst_l]
  port :tx_en_local => [:u_mout, :tx_en_local_m1]
  port :cmp_arst_l => [:u_mout, :arst_l]

  instance :u_ncio, JbiNcio
  port [:u_ncio, :ncio_csr_err_intr_to] => :u_ncio_ncio_csr_err_intr_to
  port [:u_ncio, :ncio_csr_perf_pio_rd_out] => :ncio_csr_perf_pio_rd_out
  port [:u_ncio, :ncio_csr_perf_pio_wr] => :ncio_csr_perf_pio_wr
  port [:u_ncio, :ncio_csr_perf_pio_rd_latency] => :u_ncio_ncio_csr_perf_pio_rd_latency
  port [:u_ncio, :ncio_csr_read_addr] => :u_ncio_ncio_csr_read_addr
  port [:u_ncio, :ncio_csr_write] => :ncio_csr_write
  port [:u_ncio, :ncio_csr_write_addr] => :u_ncio_ncio_csr_write_addr
  port [:u_ncio, :ncio_csr_write_data] => :u_ncio_ncio_csr_write_data
  port [:u_ncio, :jbi_iob_pio_vld] => :jbi_iob_pio_vld
  port [:u_ncio, :jbi_iob_pio_data] => :u_ncio_jbi_iob_pio_data
  port [:u_ncio, :jbi_iob_pio_stall] => :jbi_iob_pio_stall
  port [:u_ncio, :jbi_iob_mondo_vld] => :jbi_iob_mondo_vld
  port [:u_ncio, :jbi_iob_mondo_data] => :u_ncio_jbi_iob_mondo_data
  port [:u_ncio, :ncio_pio_req] => :ncio_pio_req
  port [:u_ncio, :ncio_pio_req_rw] => :ncio_pio_req_rw
  port [:u_ncio, :ncio_pio_req_dest] => :u_ncio_ncio_pio_req_dest
  port [:u_ncio, :ncio_pio_ue] => :ncio_pio_ue
  port [:u_ncio, :ncio_pio_be] => :u_ncio_ncio_pio_be
  port [:u_ncio, :ncio_pio_ad] => :u_ncio_ncio_pio_ad
  port [:u_ncio, :ncio_yid] => :u_ncio_ncio_yid
  port [:u_ncio, :ncio_prqq_level] => :u_ncio_ncio_prqq_level
  port [:u_ncio, :ncio_mondo_req] => :ncio_mondo_req
  port [:u_ncio, :ncio_mondo_ack] => :ncio_mondo_ack
  port [:u_ncio, :ncio_mondo_agnt_id] => :u_ncio_ncio_mondo_agnt_id
  port [:u_ncio, :ncio_mondo_cpu_id] => :u_ncio_ncio_mondo_cpu_id
  port [:u_ncio, :ncio_makq_level] => :u_ncio_ncio_makq_level
  port [:u_ncio, :ncio_mout_nack_pop] => :ncio_mout_nack_pop
  port :jbus_rclk => [:u_ncio, :clk]
  port :jbus_rst_l => [:u_ncio, :rst_l]
  port :jbus_arst_l => [:u_ncio, :arst_l]
  port :cmp_rclk => [:u_ncio, :cpu_clk]
  port :cmp_rst_l_ff1 => [:u_ncio, :cpu_rst_l]
  port :rx_en_local => [:u_ncio, :cpu_rx_en]
  port :tx_en_local => [:u_ncio, :cpu_tx_en]
  port :sehold => [:u_ncio, :hold]
  port :testmux_sel => [:u_ncio, :testmux_sel]
  port :se => [:u_ncio, :scan_en]
  port :rst_tri_en => [:u_ncio, :rst_tri_en]
  port :csr_16x65array_margin => [:u_ncio, :csr_16x65array_margin]
  port :csr_16x81array_margin => [:u_ncio, :csr_16x81array_margin]
  port :csr_jbi_config2_max_pio => [:u_ncio, :csr_jbi_config2_max_pio]
  port :csr_jbi_config2_ord_int => [:u_ncio, :csr_jbi_config2_ord_int]
  port :csr_jbi_config2_ord_pio => [:u_ncio, :csr_jbi_config2_ord_pio]
  port :csr_jbi_intr_timeout_timeval => [:u_ncio, :csr_jbi_intr_timeout_timeval]
  port :csr_jbi_intr_timeout_rst_l => [:u_ncio, :csr_jbi_intr_timeout_rst_l]
  port :csr_int_req => [:u_ncio, :csr_int_req]
  port :csr_csr_read_data => [:u_ncio, :csr_csr_read_data]
  port :iob_jbi_pio_stall => [:u_ncio, :iob_jbi_pio_stall]
  port :iob_jbi_pio_vld => [:u_ncio, :iob_jbi_pio_vld]
  port :iob_jbi_pio_data => [:u_ncio, :iob_jbi_pio_data]
  port :iob_jbi_mondo_ack => [:u_ncio, :iob_jbi_mondo_ack]
  port :iob_jbi_mondo_nack => [:u_ncio, :iob_jbi_mondo_nack]
  port :min_j_ad_ff => [:u_ncio, :io_jbi_j_ad_ff]
  port :min_pio_rtrn_push => [:u_ncio, :min_pio_rtrn_push]
  port :min_pio_data_err => [:u_ncio, :min_pio_data_err]
  port :min_mondo_hdr_push => [:u_ncio, :min_mondo_hdr_push]
  port :min_mondo_data_push => [:u_ncio, :min_mondo_data_push]
  port :min_mondo_data_err => [:u_ncio, :min_mondo_data_err]
  port :min_oldest_wri_tag => [:u_ncio, :min_oldest_wri_tag]
  port :min_pre_wri_tag => [:u_ncio, :min_pre_wri_tag]
  port :mout_trans_yid => [:u_ncio, :mout_trans_yid]
  port :mout_pio_pop => [:u_ncio, :mout_pio_pop]
  port :mout_pio_req_adv => [:u_ncio, :mout_pio_req_adv]
  port :mout_mondo_pop => [:u_ncio, :mout_mondo_pop]
  port :mout_nack => [:u_ncio, :mout_nack]
  port :mout_nack_buf_id => [:u_ncio, :mout_nack_buf_id]
  port :mout_nack_thr_id => [:u_ncio, :mout_nack_thr_id]

  instance :u_ssi, JbiSsi
  port [:u_ssi, :jbi_io_ssi_mosi] => :jbi_io_ssi_mosi
  port [:u_ssi, :jbi_io_ssi_sck] => :jbi_io_ssi_sck
  port [:u_ssi, :jbi_iob_spi_vld] => :jbi_iob_spi_vld
  port [:u_ssi, :jbi_iob_spi_data] => :u_ssi_jbi_iob_spi_data
  port [:u_ssi, :jbi_iob_spi_stall] => :jbi_iob_spi_stall
  port :jbus_rclk => [:u_ssi, :clk]
  port :jbus_rst_l => [:u_ssi, :rst_l]
  port :jbus_arst_l => [:u_ssi, :arst_l]
  port :ctu_jbi_ssiclk => [:u_ssi, :ctu_jbi_ssiclk]
  port :io_jbi_ssi_miso => [:u_ssi, :io_jbi_ssi_miso]
  port :io_jbi_ext_int_l => [:u_ssi, :io_jbi_ext_int_l]
  port :iob_jbi_spi_vld => [:u_ssi, :iob_jbi_spi_vld]
  port :iob_jbi_spi_data => [:u_ssi, :iob_jbi_spi_data]
  port :iob_jbi_spi_stall => [:u_ssi, :iob_jbi_spi_stall]

  instance :u_dbg, JbiDbg
  port [:u_dbg, :dbg_req_transparent] => :dbg_req_transparent
  port [:u_dbg, :dbg_req_arbitrate] => :dbg_req_arbitrate
  port [:u_dbg, :dbg_req_priority] => :dbg_req_priority
  port [:u_dbg, :dbg_data] => :u_dbg_dbg_data
  port :jbus_rclk => [:u_dbg, :clk]
  port :jbus_rst_l => [:u_dbg, :rst_l]
  port :jbus_rst_l => [:u_dbg, :dbg_rst_l]
  port :sehold => [:u_dbg, :hold]
  port :testmux_sel => [:u_dbg, :testmux_sel]
  port :se => [:u_dbg, :scan_en]
  port :csr_16x65array_margin => [:u_dbg, :csr_16x65array_margin]
  port :csr_jbi_debug_arb_max_wait => [:u_dbg, :csr_jbi_debug_arb_max_wait]
  port :csr_jbi_debug_arb_hi_water => [:u_dbg, :csr_jbi_debug_arb_hi_water]
  port :csr_jbi_debug_arb_lo_water => [:u_dbg, :csr_jbi_debug_arb_lo_water]
  port :csr_jbi_debug_arb_data_arb => [:u_dbg, :csr_jbi_debug_arb_data_arb]
  port :csr_jbi_debug_arb_tstamp_wrap => [:u_dbg, :csr_jbi_debug_arb_tstamp_wrap]
  port :csr_jbi_debug_arb_alternate => [:u_dbg, :csr_jbi_debug_arb_alternate]
  port :csr_jbi_debug_arb_alternate_set_l => [:u_dbg, :csr_jbi_debug_arb_alternate_set_l]
  port :iob_jbi_dbg_hi_data => [:u_dbg, :iob_jbi_dbg_hi_data]
  port :iob_jbi_dbg_hi_vld => [:u_dbg, :iob_jbi_dbg_hi_vld]
  port :iob_jbi_dbg_lo_data => [:u_dbg, :iob_jbi_dbg_lo_data]
  port :iob_jbi_dbg_lo_vld => [:u_dbg, :iob_jbi_dbg_lo_vld]
  port :mout_dbg_pop => [:u_dbg, :mout_dbg_pop]

  instance :u_csr, JbiCsr
  port [:u_csr, :csr_csr_read_data] => :u_csr_csr_csr_read_data
  port [:u_csr, :csr_jbi_config_port_pres] => :u_csr_csr_jbi_config_port_pres
  port [:u_csr, :jbi_io_config_dtl] => :u_csr_jbi_io_config_dtl
  port [:u_csr, :csr_jbi_config_arb_mode] => :u_csr_csr_jbi_config_arb_mode
  port [:u_csr, :csr_jbi_config2_iq_high] => :u_csr_csr_jbi_config2_iq_high
  port [:u_csr, :csr_jbi_config2_iq_low] => :u_csr_csr_jbi_config2_iq_low
  port [:u_csr, :csr_jbi_config2_max_rd] => :u_csr_csr_jbi_config2_max_rd
  port [:u_csr, :csr_jbi_config2_max_wris] => :u_csr_csr_jbi_config2_max_wris
  port [:u_csr, :csr_jbi_config2_max_wr] => :u_csr_csr_jbi_config2_max_wr
  port [:u_csr, :csr_jbi_config2_ord_wr] => :csr_jbi_config2_ord_wr
  port [:u_csr, :csr_jbi_config2_ord_int] => :csr_jbi_config2_ord_int
  port [:u_csr, :csr_jbi_config2_ord_pio] => :csr_jbi_config2_ord_pio
  port [:u_csr, :csr_jbi_config2_ord_rd] => :csr_jbi_config2_ord_rd
  port [:u_csr, :csr_jbi_config2_max_pio] => :u_csr_csr_jbi_config2_max_pio
  port [:u_csr, :csr_16x65array_margin] => :u_csr_csr_16x65array_margin
  port [:u_csr, :csr_16x81array_margin] => :u_csr_csr_16x81array_margin
  port [:u_csr, :csr_jbi_debug_info_enb] => :csr_jbi_debug_info_enb
  port [:u_csr, :csr_jbi_debug_arb_tstamp_wrap] => :u_csr_csr_jbi_debug_arb_tstamp_wrap
  port [:u_csr, :csr_jbi_debug_arb_alternate] => :csr_jbi_debug_arb_alternate
  port [:u_csr, :csr_jbi_debug_arb_hi_water] => :u_csr_csr_jbi_debug_arb_hi_water
  port [:u_csr, :csr_jbi_debug_arb_lo_water] => :u_csr_csr_jbi_debug_arb_lo_water
  port [:u_csr, :csr_jbi_debug_arb_data_arb] => :csr_jbi_debug_arb_data_arb
  port [:u_csr, :csr_jbi_debug_arb_aggr_arb] => :csr_jbi_debug_arb_aggr_arb
  port [:u_csr, :csr_jbi_debug_arb_max_wait] => :u_csr_csr_jbi_debug_arb_max_wait
  port [:u_csr, :csr_jbi_debug_arb_alternate_set_l] => :csr_jbi_debug_arb_alternate_set_l
  port [:u_csr, :csr_jbi_err_inject_output] => :csr_jbi_err_inject_output
  port [:u_csr, :csr_jbi_err_inject_input] => :csr_jbi_err_inject_input
  port [:u_csr, :csr_jbi_err_inject_errtype] => :csr_jbi_err_inject_errtype
  port [:u_csr, :csr_jbi_err_inject_xormask] => :u_csr_csr_jbi_err_inject_xormask
  port [:u_csr, :csr_jbi_err_inject_count] => :u_csr_csr_jbi_err_inject_count
  port [:u_csr, :csr_jbi_error_config_fe_enb] => :csr_jbi_error_config_fe_enb
  port [:u_csr, :csr_jbi_error_config_erren] => :csr_jbi_error_config_erren
  port [:u_csr, :csr_jbi_error_config_sigen] => :csr_jbi_error_config_sigen
  port [:u_csr, :csr_jbi_log_enb_apar] => :csr_jbi_log_enb_apar
  port [:u_csr, :csr_jbi_log_enb_dpar_wr] => :csr_jbi_log_enb_dpar_wr
  port [:u_csr, :csr_jbi_log_enb_dpar_rd] => :csr_jbi_log_enb_dpar_rd
  port [:u_csr, :csr_jbi_log_enb_dpar_o] => :csr_jbi_log_enb_dpar_o
  port [:u_csr, :csr_jbi_log_enb_rep_ue] => :csr_jbi_log_enb_rep_ue
  port [:u_csr, :csr_jbi_log_enb_nonex_rd] => :csr_jbi_log_enb_nonex_rd
  port [:u_csr, :csr_jbi_log_enb_read_to] => :csr_jbi_log_enb_read_to
  port [:u_csr, :csr_jbi_log_enb_err_cycle] => :csr_jbi_log_enb_err_cycle
  port [:u_csr, :csr_jbi_log_enb_unexp_dr] => :csr_jbi_log_enb_unexp_dr
  port [:u_csr, :csr_int_req] => :csr_int_req
  port [:u_csr, :csr_dok_on] => :csr_dok_on
  port [:u_csr, :csr_jbi_l2_timeout_timeval] => :u_csr_csr_jbi_l2_timeout_timeval
  port [:u_csr, :csr_jbi_arb_timeout_timeval] => :u_csr_csr_jbi_arb_timeout_timeval
  port [:u_csr, :csr_jbi_trans_timeout_timeval] => :u_csr_csr_jbi_trans_timeout_timeval
  port [:u_csr, :csr_jbi_intr_timeout_timeval] => :u_csr_csr_jbi_intr_timeout_timeval
  port [:u_csr, :csr_jbi_intr_timeout_rst_l] => :csr_jbi_intr_timeout_rst_l
  port [:u_csr, :csr_jbi_memsize_size] => :u_csr_csr_jbi_memsize_size
  port [:u_csr, :jbi_clk_tr] => :jbi_clk_tr
  port :ncio_csr_read_addr => [:u_csr, :ncio_csr_read_addr]
  port :ncio_csr_write => [:u_csr, :ncio_csr_write]
  port :ncio_csr_write_addr => [:u_csr, :ncio_csr_write_addr]
  port :ncio_csr_write_data => [:u_csr, :ncio_csr_write_data]
  port :mout_port_4_present => [:u_csr, :mout_port_4_present]
  port :mout_port_5_present => [:u_csr, :mout_port_5_present]
  port :min_csr_inject_input_done => [:u_csr, :min_csr_inject_input_done]
  port :mout_csr_inject_output_done => [:u_csr, :mout_csr_inject_output_done]
  port :min_csr_err_apar => [:u_csr, :min_csr_err_apar]
  port :min_csr_err_adtype => [:u_csr, :min_csr_err_adtype]
  port :min_csr_err_dpar_wr => [:u_csr, :min_csr_err_dpar_wr]
  port :min_csr_err_dpar_rd => [:u_csr, :min_csr_err_dpar_rd]
  port :min_csr_err_dpar_o => [:u_csr, :min_csr_err_dpar_o]
  port :min_csr_err_rep_ue => [:u_csr, :min_csr_err_rep_ue]
  port :min_csr_err_illegal => [:u_csr, :min_csr_err_illegal]
  port :min_csr_err_unsupp => [:u_csr, :min_csr_err_unsupp]
  port :min_csr_err_nonex_wr => [:u_csr, :min_csr_err_nonex_wr]
  port :min_csr_err_nonex_rd => [:u_csr, :min_csr_err_nonex_rd]
  port :min_csr_err_err_cycle => [:u_csr, :min_csr_err_err_cycle]
  port :min_csr_err_unexp_dr => [:u_csr, :min_csr_err_unexp_dr]
  port :min_csr_err_unmap_wr => [:u_csr, :min_csr_err_unmap_wr]
  port :ncio_csr_err_intr_to => [:u_csr, :ncio_csr_err_intr_to]
  port :min_csr_err_l2_to0 => [:u_csr, :min_csr_err_l2_to0]
  port :min_csr_err_l2_to1 => [:u_csr, :min_csr_err_l2_to1]
  port :min_csr_err_l2_to2 => [:u_csr, :min_csr_err_l2_to2]
  port :min_csr_err_l2_to3 => [:u_csr, :min_csr_err_l2_to3]
  port :mout_csr_err_cpar => [:u_csr, :mout_csr_err_cpar]
  port :mout_csr_err_arb_to => [:u_csr, :mout_csr_err_arb_to]
  port :mout_csr_err_fatal => [:u_csr, :mout_csr_err_fatal]
  port :mout_csr_err_read_to => [:u_csr, :mout_csr_err_read_to]
  port :min_csr_write_log_addr => [:u_csr, :min_csr_write_log_addr]
  port :min_csr_log_addr_owner => [:u_csr, :min_csr_log_addr_owner]
  port :min_csr_log_addr_adtype => [:u_csr, :min_csr_log_addr_adtype]
  port :min_csr_log_addr_ttype => [:u_csr, :min_csr_log_addr_ttype]
  port :min_csr_log_addr_addr => [:u_csr, :min_csr_log_addr_addr]
  port :min_csr_log_ctl_owner => [:u_csr, :min_csr_log_ctl_owner]
  port :min_csr_log_ctl_parity => [:u_csr, :min_csr_log_ctl_parity]
  port :min_csr_log_ctl_adtype0 => [:u_csr, :min_csr_log_ctl_adtype0]
  port :min_csr_log_ctl_adtype1 => [:u_csr, :min_csr_log_ctl_adtype1]
  port :min_csr_log_ctl_adtype2 => [:u_csr, :min_csr_log_ctl_adtype2]
  port :min_csr_log_ctl_adtype3 => [:u_csr, :min_csr_log_ctl_adtype3]
  port :min_csr_log_ctl_adtype4 => [:u_csr, :min_csr_log_ctl_adtype4]
  port :min_csr_log_ctl_adtype5 => [:u_csr, :min_csr_log_ctl_adtype5]
  port :min_csr_log_ctl_adtype6 => [:u_csr, :min_csr_log_ctl_adtype6]
  port :min_csr_log_data0 => [:u_csr, :min_csr_log_data0]
  port :min_csr_log_data1 => [:u_csr, :min_csr_log_data1]
  port :mout_csr_jbi_log_par_jpar => [:u_csr, :mout_csr_jbi_log_par_jpar]
  port :mout_csr_jbi_log_par_jpack5 => [:u_csr, :mout_csr_jbi_log_par_jpack5]
  port :mout_csr_jbi_log_par_jpack4 => [:u_csr, :mout_csr_jbi_log_par_jpack4]
  port :mout_csr_jbi_log_par_jpack1 => [:u_csr, :mout_csr_jbi_log_par_jpack1]
  port :mout_csr_jbi_log_par_jpack0 => [:u_csr, :mout_csr_jbi_log_par_jpack0]
  port :mout_csr_jbi_log_par_jreq => [:u_csr, :mout_csr_jbi_log_par_jreq]
  port :jbi_log_arb_myreq => [:u_csr, :jbi_log_arb_myreq]
  port :jbi_log_arb_reqtype => [:u_csr, :jbi_log_arb_reqtype]
  port :jbi_log_arb_aok => [:u_csr, :jbi_log_arb_aok]
  port :jbi_log_arb_dok => [:u_csr, :jbi_log_arb_dok]
  port :jbi_log_arb_jreq => [:u_csr, :jbi_log_arb_jreq]
  port :min_csr_perf_dma_rd_in => [:u_csr, :min_csr_perf_dma_rd_in]
  port :min_csr_perf_dma_rd_latency => [:u_csr, :min_csr_perf_dma_rd_latency]
  port :min_csr_perf_dma_wr => [:u_csr, :min_csr_perf_dma_wr]
  port :min_csr_perf_dma_wr8 => [:u_csr, :min_csr_perf_dma_wr8]
  port :min_csr_perf_blk_q0 => [:u_csr, :min_csr_perf_blk_q0]
  port :min_csr_perf_blk_q1 => [:u_csr, :min_csr_perf_blk_q1]
  port :min_csr_perf_blk_q2 => [:u_csr, :min_csr_perf_blk_q2]
  port :min_csr_perf_blk_q3 => [:u_csr, :min_csr_perf_blk_q3]
  port :ncio_csr_perf_pio_rd_out => [:u_csr, :ncio_csr_perf_pio_rd_out]
  port :ncio_csr_perf_pio_wr => [:u_csr, :ncio_csr_perf_pio_wr]
  port :ncio_csr_perf_pio_rd_latency => [:u_csr, :ncio_csr_perf_pio_rd_latency]
  port :mout_perf_aok_off => [:u_csr, :mout_perf_aok_off]
  port :mout_perf_dok_off => [:u_csr, :mout_perf_dok_off]
  port :jbus_rclk => [:u_csr, :clk]
  port :jbus_rst_l => [:u_csr, :rst_l]
  port :ctu_jbi_fst_rst_l => [:u_csr, :ctu_jbi_fst_rst_l]
  port :sehold => [:u_csr, :sehold]

  behavior do
    u_jbus_header_si <= lit(0, width: 1)
    u_jbus_header_adbginit_l <= lit(1, width: 1)
    u_jbus_header_gdbginit_l <= lit(1, width: 1)
    u_cmp_header_si <= lit(0, width: 1)
    u_cmp_header_adbginit_l <= lit(1, width: 1)
    u_cmp_header_gdbginit_l <= lit(1, width: 1)
    u_sync_header_dram_rx_sync_global <= lit(0, width: 1)
    u_sync_header_dram_tx_sync_global <= lit(0, width: 1)
    u_sync_header_si <= lit(0, width: 1)
    u_test_stub_long_chain_so_1 <= lit(0, width: 1)
    u_test_stub_short_chain_so_1 <= lit(0, width: 1)
    u_test_stub_long_chain_so_2 <= lit(0, width: 1)
    u_test_stub_short_chain_so_2 <= lit(0, width: 1)
    min_csr_log_addr_owner <= u_min_min_csr_log_addr_owner
    min_csr_log_addr_adtype <= u_min_min_csr_log_addr_adtype
    min_csr_log_addr_ttype <= u_min_min_csr_log_addr_ttype
    min_csr_log_addr_addr <= u_min_min_csr_log_addr_addr
    min_csr_log_data0 <= u_min_min_csr_log_data0
    min_csr_log_data1 <= u_min_min_csr_log_data1
    min_csr_log_ctl_owner <= u_min_min_csr_log_ctl_owner
    min_csr_log_ctl_parity <= u_min_min_csr_log_ctl_parity
    min_csr_log_ctl_adtype0 <= u_min_min_csr_log_ctl_adtype0
    min_csr_log_ctl_adtype1 <= u_min_min_csr_log_ctl_adtype1
    min_csr_log_ctl_adtype2 <= u_min_min_csr_log_ctl_adtype2
    min_csr_log_ctl_adtype3 <= u_min_min_csr_log_ctl_adtype3
    min_csr_log_ctl_adtype4 <= u_min_min_csr_log_ctl_adtype4
    min_csr_log_ctl_adtype5 <= u_min_min_csr_log_ctl_adtype5
    min_csr_log_ctl_adtype6 <= u_min_min_csr_log_ctl_adtype6
    min_csr_perf_dma_rd_latency <= u_min_min_csr_perf_dma_rd_latency
    min_csr_perf_blk_q0 <= u_min_min_csr_perf_blk_q0
    min_csr_perf_blk_q1 <= u_min_min_csr_perf_blk_q1
    min_csr_perf_blk_q2 <= u_min_min_csr_perf_blk_q2
    min_csr_perf_blk_q3 <= u_min_min_csr_perf_blk_q3
    jbi_sctag0_req <= u_min_jbi_sctag0_req
    jbi_scbuf0_ecc <= u_min_jbi_scbuf0_ecc
    jbi_sctag1_req <= u_min_jbi_sctag1_req
    jbi_scbuf1_ecc <= u_min_jbi_scbuf1_ecc
    jbi_sctag2_req <= u_min_jbi_sctag2_req
    jbi_scbuf2_ecc <= u_min_jbi_scbuf2_ecc
    jbi_sctag3_req <= u_min_jbi_sctag3_req
    jbi_scbuf3_ecc <= u_min_jbi_scbuf3_ecc
    min_trans_jid <= u_min_min_trans_jid
    min_free_jid <= u_min_min_free_jid
    min_j_ad_ff <= u_min_min_j_ad_ff
    min_oldest_wri_tag <= u_min_min_oldest_wri_tag
    min_pre_wri_tag <= u_min_min_pre_wri_tag
    jbi_io_j_adtype <= u_mout_jbi_io_j_adtype
    jbi_io_j_ad <= u_mout_jbi_io_j_ad
    jbi_io_j_ad_en <= u_mout_jbi_io_j_ad_en
    jbi_io_j_adp <= u_mout_jbi_io_j_adp
    jbi_io_j_pack0 <= u_mout_jbi_io_j_pack0
    jbi_io_j_pack1 <= u_mout_jbi_io_j_pack1
    mout_trans_yid <= u_mout_mout_trans_yid
    mout_nack_buf_id <= u_mout_mout_nack_buf_id
    mout_nack_thr_id <= u_mout_mout_nack_thr_id
    mout_min_jbus_owner <= u_mout_mout_min_jbus_owner
    mout_csr_jbi_log_par_jpack0 <= u_mout_mout_csr_jbi_log_par_jpack0
    mout_csr_jbi_log_par_jpack1 <= u_mout_mout_csr_jbi_log_par_jpack1
    mout_csr_jbi_log_par_jpack4 <= u_mout_mout_csr_jbi_log_par_jpack4
    mout_csr_jbi_log_par_jpack5 <= u_mout_mout_csr_jbi_log_par_jpack5
    mout_csr_jbi_log_par_jreq <= u_mout_mout_csr_jbi_log_par_jreq
    jbi_log_arb_myreq <= u_mout_jbi_log_arb_myreq
    jbi_log_arb_reqtype <= u_mout_jbi_log_arb_reqtype
    jbi_log_arb_aok <= u_mout_jbi_log_arb_aok
    jbi_log_arb_dok <= u_mout_jbi_log_arb_dok
    jbi_log_arb_jreq <= u_mout_jbi_log_arb_jreq
    mout_csr_err_fatal <= u_mout_mout_csr_err_fatal
    u_mout_min_free_jid <= min_free_jid[3..0]
    ncio_csr_err_intr_to <= u_ncio_ncio_csr_err_intr_to
    ncio_csr_perf_pio_rd_latency <= u_ncio_ncio_csr_perf_pio_rd_latency
    ncio_csr_read_addr <= u_ncio_ncio_csr_read_addr
    ncio_csr_write_addr <= u_ncio_ncio_csr_write_addr
    ncio_csr_write_data <= u_ncio_ncio_csr_write_data
    jbi_iob_pio_data <= u_ncio_jbi_iob_pio_data
    jbi_iob_mondo_data <= u_ncio_jbi_iob_mondo_data
    ncio_pio_req_dest <= u_ncio_ncio_pio_req_dest
    ncio_pio_be <= u_ncio_ncio_pio_be
    ncio_pio_ad <= u_ncio_ncio_pio_ad
    ncio_yid <= u_ncio_ncio_yid
    ncio_prqq_level <= u_ncio_ncio_prqq_level
    ncio_mondo_agnt_id <= u_ncio_ncio_mondo_agnt_id
    ncio_mondo_cpu_id <= u_ncio_ncio_mondo_cpu_id
    ncio_makq_level <= u_ncio_ncio_makq_level
    jbi_iob_spi_data <= u_ssi_jbi_iob_spi_data
    dbg_data <= u_dbg_dbg_data
    csr_csr_read_data <= u_csr_csr_csr_read_data
    csr_jbi_config_port_pres <= u_csr_csr_jbi_config_port_pres
    jbi_io_config_dtl <= u_csr_jbi_io_config_dtl
    csr_jbi_config_arb_mode <= u_csr_csr_jbi_config_arb_mode
    csr_jbi_config2_iq_high <= u_csr_csr_jbi_config2_iq_high
    csr_jbi_config2_iq_low <= u_csr_csr_jbi_config2_iq_low
    csr_jbi_config2_max_rd <= u_csr_csr_jbi_config2_max_rd
    csr_jbi_config2_max_wris <= u_csr_csr_jbi_config2_max_wris
    csr_jbi_config2_max_wr <= u_csr_csr_jbi_config2_max_wr
    csr_jbi_config2_max_pio <= u_csr_csr_jbi_config2_max_pio
    csr_16x65array_margin <= u_csr_csr_16x65array_margin
    csr_16x81array_margin <= u_csr_csr_16x81array_margin
    csr_jbi_debug_arb_tstamp_wrap <= u_csr_csr_jbi_debug_arb_tstamp_wrap
    csr_jbi_debug_arb_hi_water <= u_csr_csr_jbi_debug_arb_hi_water
    csr_jbi_debug_arb_lo_water <= u_csr_csr_jbi_debug_arb_lo_water
    csr_jbi_debug_arb_max_wait <= u_csr_csr_jbi_debug_arb_max_wait
    csr_jbi_err_inject_xormask <= u_csr_csr_jbi_err_inject_xormask
    csr_jbi_err_inject_count <= u_csr_csr_jbi_err_inject_count
    csr_jbi_l2_timeout_timeval <= u_csr_csr_jbi_l2_timeout_timeval
    csr_jbi_arb_timeout_timeval <= u_csr_csr_jbi_arb_timeout_timeval
    csr_jbi_trans_timeout_timeval <= u_csr_csr_jbi_trans_timeout_timeval
    csr_jbi_intr_timeout_timeval <= u_csr_csr_jbi_intr_timeout_timeval
    csr_jbi_memsize_size <= u_csr_csr_jbi_memsize_size
    self.MT_long_chain_so_0 <= lit(0, width: 1)
    self.MT_short_chain_so_0 <= lit(0, width: 1)
    jbi_ddr3_scanout18 <= lit(0, width: 1)
    jbi_jbusr_se <= lit(0, width: 1)
    jbi_jbusr_so <= lit(0, width: 1)
  end
end
