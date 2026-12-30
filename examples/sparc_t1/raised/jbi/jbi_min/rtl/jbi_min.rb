# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min.v:36 (fixed configuration)
class JbiMin < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min"
  end

  output :min_csr_inject_input_done
  output :min_csr_err_apar
  output :min_csr_err_adtype
  output :min_csr_err_dpar_wr
  output :min_csr_err_dpar_rd
  output :min_csr_err_dpar_o
  output :min_csr_err_rep_ue
  output :min_csr_err_illegal
  output :min_csr_err_unsupp
  output :min_csr_err_nonex_wr
  output :min_csr_err_nonex_rd
  output :min_csr_err_unmap_wr
  output :min_csr_err_err_cycle
  output :min_csr_err_unexp_dr
  output :min_csr_err_l2_to0
  output :min_csr_err_l2_to1
  output :min_csr_err_l2_to2
  output :min_csr_err_l2_to3
  output :min_csr_write_log_addr
  output :min_csr_log_addr_owner, width: 3
  output :min_csr_log_addr_adtype, width: 8
  output :min_csr_log_addr_ttype, width: 5
  output :min_csr_log_addr_addr, width: 43
  output :min_csr_log_data0, width: 64
  output :min_csr_log_data1, width: 64
  output :min_csr_log_ctl_owner, width: 3
  output :min_csr_log_ctl_parity, width: 4
  output :min_csr_log_ctl_adtype0, width: 8
  output :min_csr_log_ctl_adtype1, width: 8
  output :min_csr_log_ctl_adtype2, width: 8
  output :min_csr_log_ctl_adtype3, width: 8
  output :min_csr_log_ctl_adtype4, width: 8
  output :min_csr_log_ctl_adtype5, width: 8
  output :min_csr_log_ctl_adtype6, width: 8
  output :min_csr_perf_dma_rd_in
  output :min_csr_perf_dma_wr
  output :min_csr_perf_dma_rd_latency, width: 5
  output :min_csr_perf_dma_wr8
  output :min_csr_perf_blk_q0, width: 4
  output :min_csr_perf_blk_q1, width: 4
  output :min_csr_perf_blk_q2, width: 4
  output :min_csr_perf_blk_q3, width: 4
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
  output :min_mout_inject_err
  output :min_trans_jid, width: 6
  output :min_snp_launch
  output :min_free
  output :min_free_jid, width: 6
  output :min_aok_on
  output :min_aok_off
  output :min_j_ad_ff, width: 128
  output :min_pio_rtrn_push
  output :min_pio_data_err
  output :min_mondo_hdr_push
  output :min_mondo_data_push
  output :min_mondo_data_err
  output :min_oldest_wri_tag, width: 8
  output :min_pre_wri_tag, width: 8
  input :clk
  input :rst_l
  input :arst_l
  input :testmux_sel
  input :rst_tri_en
  input :cpu_clk
  input :cpu_rst_l
  input :cpu_tx_en
  input :cpu_rx_en
  input :hold
  input :csr_16x65array_margin, width: 5
  input :csr_jbi_config_port_pres, width: 7
  input :csr_jbi_error_config_erren
  input :csr_jbi_log_enb_apar
  input :csr_jbi_log_enb_dpar_wr
  input :csr_jbi_log_enb_dpar_rd
  input :csr_jbi_log_enb_rep_ue
  input :csr_jbi_log_enb_nonex_rd
  input :csr_jbi_log_enb_err_cycle
  input :csr_jbi_log_enb_dpar_o
  input :csr_jbi_log_enb_unexp_dr
  input :csr_jbi_config2_iq_high, width: 4
  input :csr_jbi_config2_iq_low, width: 4
  input :csr_jbi_config2_max_rd, width: 2
  input :csr_jbi_config2_max_wr, width: 4
  input :csr_jbi_config2_ord_rd
  input :csr_jbi_config2_ord_wr
  input :csr_jbi_memsize_size, width: 8
  input :csr_jbi_config2_max_wris, width: 2
  input :csr_jbi_l2_timeout_timeval, width: 32
  input :csr_jbi_err_inject_input
  input :csr_jbi_err_inject_output
  input :csr_jbi_err_inject_errtype
  input :csr_jbi_err_inject_xormask, width: 4
  input :csr_jbi_err_inject_count, width: 24
  input :sctag0_jbi_iq_dequeue
  input :sctag0_jbi_wib_dequeue
  input :sctag1_jbi_iq_dequeue
  input :sctag1_jbi_wib_dequeue
  input :sctag2_jbi_iq_dequeue
  input :sctag2_jbi_wib_dequeue
  input :sctag3_jbi_iq_dequeue
  input :sctag3_jbi_wib_dequeue
  input :io_jbi_j_adtype, width: 8
  input :io_jbi_j_ad, width: 128
  input :io_jbi_j_adp, width: 4
  input :mout_dsbl_sampling
  input :mout_scb0_jbus_wr_ack
  input :mout_scb1_jbus_wr_ack
  input :mout_scb2_jbus_wr_ack
  input :mout_scb3_jbus_wr_ack
  input :mout_scb0_jbus_rd_ack
  input :mout_scb1_jbus_rd_ack
  input :mout_scb2_jbus_rd_ack
  input :mout_scb3_jbus_rd_ack
  input :mout_trans_valid
  input :mout_min_inject_err_done
  input :mout_min_jbus_owner, width: 6

  wire :cpu_rst_l_ff
  wire :csr_16x65array_margin_c, width: 5
  wire :csr_16x65array_margin_ff, width: 5
  wire :io_jbi_j_adtype_ff, width: 8
  wire :parse_data_err
  wire :parse_err_nonex_rd
  wire :parse_hdr
  wire :parse_install_mode
  wire :parse_rw
  wire :parse_sctag_req, width: 3
  wire :parse_subline_req
  wire :parse_wdq_push
  wire :parse_wrm
  wire :rdq0_full
  wire :rdq1_full
  wire :rdq2_full
  wire :rdq3_full
  wire :rhq0_full
  wire :rhq1_full
  wire :rhq2_full
  wire :rhq3_full
  wire :rq_cpu_rst_l_ff0
  wire :rq_cpu_rst_l_ff1
  wire :rq_cpu_rst_l_ff2
  wire :rq_cpu_rst_l_ff3
  wire :wdq_rdq0_push
  wire :wdq_rdq1_push
  wire :wdq_rdq2_push
  wire :wdq_rdq3_push
  wire :wdq_rdq_wdata, width: 156
  wire :wdq_rhq0_push
  wire :wdq_rhq1_push
  wire :wdq_rhq2_push
  wire :wdq_rhq3_push
  wire :wdq_rhq_wdata, width: 64
  wire :wdq_rq_tag_byps
  wire :wdq_wr_vld
  wire :wrtrk_new_wri_tag, width: 8
  wire :wrtrk_rq0_oldest_wri_tag, width: 8
  wire :wrtrk_rq1_oldest_wri_tag, width: 8
  wire :wrtrk_rq2_oldest_wri_tag, width: 8
  wire :wrtrk_rq3_oldest_wri_tag, width: 8
  wire :u_dffrl_0_csr_16x65array_margin_ff_din
  wire :u_dffrl_0_csr_16x65array_margin_ff_q
  wire :u_dffrl_1_csr_16x65array_margin_ff_din
  wire :u_dffrl_1_csr_16x65array_margin_ff_q
  wire :u_dffrl_2_csr_16x65array_margin_ff_din
  wire :u_dffrl_2_csr_16x65array_margin_ff_q
  wire :u_dffrl_3_csr_16x65array_margin_ff_din
  wire :u_dffrl_3_csr_16x65array_margin_ff_q
  wire :u_dffrl_4_csr_16x65array_margin_ff_din
  wire :u_dffrl_4_csr_16x65array_margin_ff_q
  wire :u_dffsle_0_csr_16x65array_margin_c_q
  wire :u_dffsle_0_csr_16x65array_margin_c_din
  wire :u_dffrle_1_csr_16x65array_margin_c_din
  wire :u_dffrle_1_csr_16x65array_margin_c_q
  wire :u_dffsle_2_csr_16x65array_margin_c_q
  wire :u_dffsle_2_csr_16x65array_margin_c_din
  wire :u_dffrle_3_csr_16x65array_margin_c_din
  wire :u_dffrle_3_csr_16x65array_margin_c_q
  wire :u_dffsle_4_csr_16x65array_margin_c_q
  wire :u_dffsle_4_csr_16x65array_margin_c_din
  wire :u_parse_min_j_ad_ff, width: 128
  wire :u_parse_io_jbi_j_adtype_ff, width: 8
  wire :u_parse_min_trans_jid, width: 6
  wire :u_parse_min_free_jid, width: 6
  wire :u_parse_parse_sctag_req, width: 3
  wire :u_parse_min_csr_log_addr_owner, width: 3
  wire :u_parse_min_csr_log_addr_adtype, width: 8
  wire :u_parse_min_csr_log_addr_ttype, width: 5
  wire :u_parse_min_csr_log_addr_addr, width: 43
  wire :u_parse_min_csr_log_data0, width: 64
  wire :u_parse_min_csr_log_data1, width: 64
  wire :u_parse_min_csr_log_ctl_owner, width: 3
  wire :u_parse_min_csr_log_ctl_parity, width: 4
  wire :u_parse_min_csr_log_ctl_adtype0, width: 8
  wire :u_parse_min_csr_log_ctl_adtype1, width: 8
  wire :u_parse_min_csr_log_ctl_adtype2, width: 8
  wire :u_parse_min_csr_log_ctl_adtype3, width: 8
  wire :u_parse_min_csr_log_ctl_adtype4, width: 8
  wire :u_parse_min_csr_log_ctl_adtype5, width: 8
  wire :u_parse_min_csr_log_ctl_adtype6, width: 8
  wire :u_parse_min_csr_perf_dma_rd_latency, width: 5
  wire :u_wdq_wdq_rhq_wdata, width: 64
  wire :u_wdq_wdq_rdq_wdata, width: 156
  wire :u_wdq_io_jbi_j_adtype_ff, width: 6
  wire :u_wrtrk_min_oldest_wri_tag, width: 8
  wire :u_wrtrk_min_pre_wri_tag, width: 8
  wire :u_wrtrk_wrtrk_new_wri_tag, width: 8
  wire :u_wrtrk_wrtrk_rq0_oldest_wri_tag, width: 8
  wire :u_wrtrk_wrtrk_rq1_oldest_wri_tag, width: 8
  wire :u_wrtrk_wrtrk_rq2_oldest_wri_tag, width: 8
  wire :u_wrtrk_wrtrk_rq3_oldest_wri_tag, width: 8
  wire :u_wrtrk_io_jbi_j_ad_ff, width: 64

  instance :u_dffrl_0_csr_16x65array_margin_ff, DffslNs, SIZE: 1
  port :u_dffrl_0_csr_16x65array_margin_ff_din => [:u_dffrl_0_csr_16x65array_margin_ff, :din]
  port :clk => [:u_dffrl_0_csr_16x65array_margin_ff, :clk]
  port :rst_l => [:u_dffrl_0_csr_16x65array_margin_ff, :set_l]
  port [:u_dffrl_0_csr_16x65array_margin_ff, :q] => :u_dffrl_0_csr_16x65array_margin_ff_q

  instance :u_dffrl_1_csr_16x65array_margin_ff, DffrlNs20, SIZE: 1
  port :u_dffrl_1_csr_16x65array_margin_ff_din => [:u_dffrl_1_csr_16x65array_margin_ff, :din]
  port :clk => [:u_dffrl_1_csr_16x65array_margin_ff, :clk]
  port :rst_l => [:u_dffrl_1_csr_16x65array_margin_ff, :rst_l]
  port [:u_dffrl_1_csr_16x65array_margin_ff, :q] => :u_dffrl_1_csr_16x65array_margin_ff_q

  instance :u_dffrl_2_csr_16x65array_margin_ff, DffslNs, SIZE: 1
  port :u_dffrl_2_csr_16x65array_margin_ff_din => [:u_dffrl_2_csr_16x65array_margin_ff, :din]
  port :clk => [:u_dffrl_2_csr_16x65array_margin_ff, :clk]
  port :rst_l => [:u_dffrl_2_csr_16x65array_margin_ff, :set_l]
  port [:u_dffrl_2_csr_16x65array_margin_ff, :q] => :u_dffrl_2_csr_16x65array_margin_ff_q

  instance :u_dffrl_3_csr_16x65array_margin_ff, DffrlNs20, SIZE: 1
  port :u_dffrl_3_csr_16x65array_margin_ff_din => [:u_dffrl_3_csr_16x65array_margin_ff, :din]
  port :clk => [:u_dffrl_3_csr_16x65array_margin_ff, :clk]
  port :rst_l => [:u_dffrl_3_csr_16x65array_margin_ff, :rst_l]
  port [:u_dffrl_3_csr_16x65array_margin_ff, :q] => :u_dffrl_3_csr_16x65array_margin_ff_q

  instance :u_dffrl_4_csr_16x65array_margin_ff, DffslNs, SIZE: 1
  port :u_dffrl_4_csr_16x65array_margin_ff_din => [:u_dffrl_4_csr_16x65array_margin_ff, :din]
  port :clk => [:u_dffrl_4_csr_16x65array_margin_ff, :clk]
  port :rst_l => [:u_dffrl_4_csr_16x65array_margin_ff, :set_l]
  port [:u_dffrl_4_csr_16x65array_margin_ff, :q] => :u_dffrl_4_csr_16x65array_margin_ff_q

  instance :u_dffsle_0_csr_16x65array_margin_c, DffsleNs, SIZE: 1
  port [:u_dffsle_0_csr_16x65array_margin_c, :q] => :u_dffsle_0_csr_16x65array_margin_c_q
  port :u_dffsle_0_csr_16x65array_margin_c_din => [:u_dffsle_0_csr_16x65array_margin_c, :din]
  port :cpu_rx_en => [:u_dffsle_0_csr_16x65array_margin_c, :en]
  port :cpu_rst_l_ff => [:u_dffsle_0_csr_16x65array_margin_c, :set_l]
  port :cpu_clk => [:u_dffsle_0_csr_16x65array_margin_c, :clk]

  instance :u_dffrle_1_csr_16x65array_margin_c, DffrleNs28, SIZE: 1
  port :u_dffrle_1_csr_16x65array_margin_c_din => [:u_dffrle_1_csr_16x65array_margin_c, :din]
  port :cpu_rst_l_ff => [:u_dffrle_1_csr_16x65array_margin_c, :rst_l]
  port :cpu_rx_en => [:u_dffrle_1_csr_16x65array_margin_c, :en]
  port :cpu_clk => [:u_dffrle_1_csr_16x65array_margin_c, :clk]
  port [:u_dffrle_1_csr_16x65array_margin_c, :q] => :u_dffrle_1_csr_16x65array_margin_c_q

  instance :u_dffsle_2_csr_16x65array_margin_c, DffsleNs, SIZE: 1
  port [:u_dffsle_2_csr_16x65array_margin_c, :q] => :u_dffsle_2_csr_16x65array_margin_c_q
  port :u_dffsle_2_csr_16x65array_margin_c_din => [:u_dffsle_2_csr_16x65array_margin_c, :din]
  port :cpu_rx_en => [:u_dffsle_2_csr_16x65array_margin_c, :en]
  port :cpu_rst_l_ff => [:u_dffsle_2_csr_16x65array_margin_c, :set_l]
  port :cpu_clk => [:u_dffsle_2_csr_16x65array_margin_c, :clk]

  instance :u_dffrle_3_csr_16x65array_margin_c, DffrleNs28, SIZE: 1
  port :u_dffrle_3_csr_16x65array_margin_c_din => [:u_dffrle_3_csr_16x65array_margin_c, :din]
  port :cpu_rst_l_ff => [:u_dffrle_3_csr_16x65array_margin_c, :rst_l]
  port :cpu_rx_en => [:u_dffrle_3_csr_16x65array_margin_c, :en]
  port :cpu_clk => [:u_dffrle_3_csr_16x65array_margin_c, :clk]
  port [:u_dffrle_3_csr_16x65array_margin_c, :q] => :u_dffrle_3_csr_16x65array_margin_c_q

  instance :u_dffsle_4_csr_16x65array_margin_c, DffsleNs, SIZE: 1
  port [:u_dffsle_4_csr_16x65array_margin_c, :q] => :u_dffsle_4_csr_16x65array_margin_c_q
  port :u_dffsle_4_csr_16x65array_margin_c_din => [:u_dffsle_4_csr_16x65array_margin_c, :din]
  port :cpu_rx_en => [:u_dffsle_4_csr_16x65array_margin_c, :en]
  port :cpu_rst_l_ff => [:u_dffsle_4_csr_16x65array_margin_c, :set_l]
  port :cpu_clk => [:u_dffsle_4_csr_16x65array_margin_c, :clk]

  instance :u_dffrl_async_cpu_rst_l_ff, DffrlAsyncNs, SIZE: 1
  port :cpu_rst_l => [:u_dffrl_async_cpu_rst_l_ff, :din]
  port :cpu_clk => [:u_dffrl_async_cpu_rst_l_ff, :clk]
  port :arst_l => [:u_dffrl_async_cpu_rst_l_ff, :rst_l]
  port [:u_dffrl_async_cpu_rst_l_ff, :q] => :cpu_rst_l_ff

  instance :u_dffrl_async_rq_cpu_rst_l_ff0, DffrlAsyncNs, SIZE: 1
  port :cpu_rst_l => [:u_dffrl_async_rq_cpu_rst_l_ff0, :din]
  port :cpu_clk => [:u_dffrl_async_rq_cpu_rst_l_ff0, :clk]
  port :arst_l => [:u_dffrl_async_rq_cpu_rst_l_ff0, :rst_l]
  port [:u_dffrl_async_rq_cpu_rst_l_ff0, :q] => :rq_cpu_rst_l_ff0

  instance :u_dffrl_async_rq_cpu_rst_l_ff1, DffrlAsyncNs, SIZE: 1
  port :cpu_rst_l => [:u_dffrl_async_rq_cpu_rst_l_ff1, :din]
  port :cpu_clk => [:u_dffrl_async_rq_cpu_rst_l_ff1, :clk]
  port :arst_l => [:u_dffrl_async_rq_cpu_rst_l_ff1, :rst_l]
  port [:u_dffrl_async_rq_cpu_rst_l_ff1, :q] => :rq_cpu_rst_l_ff1

  instance :u_dffrl_async_rq_cpu_rst_l_ff2, DffrlAsyncNs, SIZE: 1
  port :cpu_rst_l => [:u_dffrl_async_rq_cpu_rst_l_ff2, :din]
  port :cpu_clk => [:u_dffrl_async_rq_cpu_rst_l_ff2, :clk]
  port :arst_l => [:u_dffrl_async_rq_cpu_rst_l_ff2, :rst_l]
  port [:u_dffrl_async_rq_cpu_rst_l_ff2, :q] => :rq_cpu_rst_l_ff2

  instance :u_dffrl_async_rq_cpu_rst_l_ff3, DffrlAsyncNs, SIZE: 1
  port :cpu_rst_l => [:u_dffrl_async_rq_cpu_rst_l_ff3, :din]
  port :cpu_clk => [:u_dffrl_async_rq_cpu_rst_l_ff3, :clk]
  port :arst_l => [:u_dffrl_async_rq_cpu_rst_l_ff3, :rst_l]
  port [:u_dffrl_async_rq_cpu_rst_l_ff3, :q] => :rq_cpu_rst_l_ff3

  instance :u_parse, JbiMinParse
  port [:u_parse, :min_j_ad_ff] => :u_parse_min_j_ad_ff
  port [:u_parse, :io_jbi_j_adtype_ff] => :u_parse_io_jbi_j_adtype_ff
  port [:u_parse, :min_trans_jid] => :u_parse_min_trans_jid
  port [:u_parse, :min_snp_launch] => :min_snp_launch
  port [:u_parse, :min_free] => :min_free
  port [:u_parse, :min_free_jid] => :u_parse_min_free_jid
  port [:u_parse, :min_mout_inject_err] => :min_mout_inject_err
  port [:u_parse, :min_pio_rtrn_push] => :min_pio_rtrn_push
  port [:u_parse, :min_pio_data_err] => :min_pio_data_err
  port [:u_parse, :min_mondo_hdr_push] => :min_mondo_hdr_push
  port [:u_parse, :min_mondo_data_push] => :min_mondo_data_push
  port [:u_parse, :min_mondo_data_err] => :min_mondo_data_err
  port [:u_parse, :parse_wdq_push] => :parse_wdq_push
  port [:u_parse, :parse_sctag_req] => :u_parse_parse_sctag_req
  port [:u_parse, :parse_hdr] => :parse_hdr
  port [:u_parse, :parse_rw] => :parse_rw
  port [:u_parse, :parse_subline_req] => :parse_subline_req
  port [:u_parse, :parse_install_mode] => :parse_install_mode
  port [:u_parse, :parse_data_err] => :parse_data_err
  port [:u_parse, :parse_err_nonex_rd] => :parse_err_nonex_rd
  port [:u_parse, :parse_wrm] => :parse_wrm
  port [:u_parse, :min_csr_err_apar] => :min_csr_err_apar
  port [:u_parse, :min_csr_err_adtype] => :min_csr_err_adtype
  port [:u_parse, :min_csr_err_dpar_wr] => :min_csr_err_dpar_wr
  port [:u_parse, :min_csr_err_dpar_rd] => :min_csr_err_dpar_rd
  port [:u_parse, :min_csr_err_dpar_o] => :min_csr_err_dpar_o
  port [:u_parse, :min_csr_err_rep_ue] => :min_csr_err_rep_ue
  port [:u_parse, :min_csr_err_illegal] => :min_csr_err_illegal
  port [:u_parse, :min_csr_err_unsupp] => :min_csr_err_unsupp
  port [:u_parse, :min_csr_err_nonex_wr] => :min_csr_err_nonex_wr
  port [:u_parse, :min_csr_err_nonex_rd] => :min_csr_err_nonex_rd
  port [:u_parse, :min_csr_err_unmap_wr] => :min_csr_err_unmap_wr
  port [:u_parse, :min_csr_err_err_cycle] => :min_csr_err_err_cycle
  port [:u_parse, :min_csr_err_unexp_dr] => :min_csr_err_unexp_dr
  port [:u_parse, :min_csr_write_log_addr] => :min_csr_write_log_addr
  port [:u_parse, :min_csr_log_addr_owner] => :u_parse_min_csr_log_addr_owner
  port [:u_parse, :min_csr_log_addr_adtype] => :u_parse_min_csr_log_addr_adtype
  port [:u_parse, :min_csr_log_addr_ttype] => :u_parse_min_csr_log_addr_ttype
  port [:u_parse, :min_csr_log_addr_addr] => :u_parse_min_csr_log_addr_addr
  port [:u_parse, :min_csr_log_data0] => :u_parse_min_csr_log_data0
  port [:u_parse, :min_csr_log_data1] => :u_parse_min_csr_log_data1
  port [:u_parse, :min_csr_log_ctl_owner] => :u_parse_min_csr_log_ctl_owner
  port [:u_parse, :min_csr_log_ctl_parity] => :u_parse_min_csr_log_ctl_parity
  port [:u_parse, :min_csr_log_ctl_adtype0] => :u_parse_min_csr_log_ctl_adtype0
  port [:u_parse, :min_csr_log_ctl_adtype1] => :u_parse_min_csr_log_ctl_adtype1
  port [:u_parse, :min_csr_log_ctl_adtype2] => :u_parse_min_csr_log_ctl_adtype2
  port [:u_parse, :min_csr_log_ctl_adtype3] => :u_parse_min_csr_log_ctl_adtype3
  port [:u_parse, :min_csr_log_ctl_adtype4] => :u_parse_min_csr_log_ctl_adtype4
  port [:u_parse, :min_csr_log_ctl_adtype5] => :u_parse_min_csr_log_ctl_adtype5
  port [:u_parse, :min_csr_log_ctl_adtype6] => :u_parse_min_csr_log_ctl_adtype6
  port [:u_parse, :min_csr_inject_input_done] => :min_csr_inject_input_done
  port [:u_parse, :min_csr_perf_dma_rd_in] => :min_csr_perf_dma_rd_in
  port [:u_parse, :min_csr_perf_dma_wr] => :min_csr_perf_dma_wr
  port [:u_parse, :min_csr_perf_dma_rd_latency] => :u_parse_min_csr_perf_dma_rd_latency
  port :clk => [:u_parse, :clk]
  port :rst_l => [:u_parse, :rst_l]
  port :io_jbi_j_ad => [:u_parse, :io_jbi_j_ad]
  port :io_jbi_j_adtype => [:u_parse, :io_jbi_j_adtype]
  port :io_jbi_j_adp => [:u_parse, :io_jbi_j_adp]
  port :mout_dsbl_sampling => [:u_parse, :mout_dsbl_sampling]
  port :mout_scb0_jbus_rd_ack => [:u_parse, :mout_scb0_jbus_rd_ack]
  port :mout_scb1_jbus_rd_ack => [:u_parse, :mout_scb1_jbus_rd_ack]
  port :mout_scb2_jbus_rd_ack => [:u_parse, :mout_scb2_jbus_rd_ack]
  port :mout_scb3_jbus_rd_ack => [:u_parse, :mout_scb3_jbus_rd_ack]
  port :mout_trans_valid => [:u_parse, :mout_trans_valid]
  port :mout_min_inject_err_done => [:u_parse, :mout_min_inject_err_done]
  port :mout_min_jbus_owner => [:u_parse, :mout_min_jbus_owner]
  port :csr_jbi_config_port_pres => [:u_parse, :csr_jbi_config_port_pres]
  port :csr_jbi_error_config_erren => [:u_parse, :csr_jbi_error_config_erren]
  port :csr_jbi_log_enb_apar => [:u_parse, :csr_jbi_log_enb_apar]
  port :csr_jbi_log_enb_dpar_wr => [:u_parse, :csr_jbi_log_enb_dpar_wr]
  port :csr_jbi_log_enb_dpar_rd => [:u_parse, :csr_jbi_log_enb_dpar_rd]
  port :csr_jbi_log_enb_dpar_o => [:u_parse, :csr_jbi_log_enb_dpar_o]
  port :csr_jbi_log_enb_rep_ue => [:u_parse, :csr_jbi_log_enb_rep_ue]
  port :csr_jbi_log_enb_nonex_rd => [:u_parse, :csr_jbi_log_enb_nonex_rd]
  port :csr_jbi_log_enb_err_cycle => [:u_parse, :csr_jbi_log_enb_err_cycle]
  port :csr_jbi_log_enb_unexp_dr => [:u_parse, :csr_jbi_log_enb_unexp_dr]
  port :csr_jbi_memsize_size => [:u_parse, :csr_jbi_memsize_size]
  port :csr_jbi_err_inject_output => [:u_parse, :csr_jbi_err_inject_output]
  port :csr_jbi_err_inject_input => [:u_parse, :csr_jbi_err_inject_input]
  port :csr_jbi_err_inject_errtype => [:u_parse, :csr_jbi_err_inject_errtype]
  port :csr_jbi_err_inject_xormask => [:u_parse, :csr_jbi_err_inject_xormask]
  port :csr_jbi_err_inject_count => [:u_parse, :csr_jbi_err_inject_count]

  instance :u_wdq, JbiMinWdq
  port [:u_wdq, :wdq_wr_vld] => :wdq_wr_vld
  port [:u_wdq, :wdq_rq_tag_byps] => :wdq_rq_tag_byps
  port [:u_wdq, :wdq_rhq_wdata] => :u_wdq_wdq_rhq_wdata
  port [:u_wdq, :wdq_rhq3_push] => :wdq_rhq3_push
  port [:u_wdq, :wdq_rhq2_push] => :wdq_rhq2_push
  port [:u_wdq, :wdq_rhq1_push] => :wdq_rhq1_push
  port [:u_wdq, :wdq_rhq0_push] => :wdq_rhq0_push
  port [:u_wdq, :wdq_rdq_wdata] => :u_wdq_wdq_rdq_wdata
  port [:u_wdq, :wdq_rdq3_push] => :wdq_rdq3_push
  port [:u_wdq, :wdq_rdq2_push] => :wdq_rdq2_push
  port [:u_wdq, :wdq_rdq1_push] => :wdq_rdq1_push
  port [:u_wdq, :wdq_rdq0_push] => :wdq_rdq0_push
  port [:u_wdq, :min_csr_perf_dma_wr8] => :min_csr_perf_dma_wr8
  port [:u_wdq, :min_aok_on] => :min_aok_on
  port [:u_wdq, :min_aok_off] => :min_aok_off
  port :testmux_sel => [:u_wdq, :testmux_sel]
  port :rst_tri_en => [:u_wdq, :rst_tri_en]
  port :rst_l => [:u_wdq, :rst_l]
  port :rhq3_full => [:u_wdq, :rhq3_full]
  port :rhq2_full => [:u_wdq, :rhq2_full]
  port :rhq1_full => [:u_wdq, :rhq1_full]
  port :rhq0_full => [:u_wdq, :rhq0_full]
  port :rdq3_full => [:u_wdq, :rdq3_full]
  port :rdq2_full => [:u_wdq, :rdq2_full]
  port :rdq1_full => [:u_wdq, :rdq1_full]
  port :rdq0_full => [:u_wdq, :rdq0_full]
  port :parse_wdq_push => [:u_wdq, :parse_wdq_push]
  port :parse_subline_req => [:u_wdq, :parse_subline_req]
  port :parse_sctag_req => [:u_wdq, :parse_sctag_req]
  port :parse_rw => [:u_wdq, :parse_rw]
  port :parse_install_mode => [:u_wdq, :parse_install_mode]
  port :parse_hdr => [:u_wdq, :parse_hdr]
  port :parse_err_nonex_rd => [:u_wdq, :parse_err_nonex_rd]
  port :parse_data_err => [:u_wdq, :parse_data_err]
  port :u_wdq_io_jbi_j_adtype_ff => [:u_wdq, :io_jbi_j_adtype_ff]
  port :hold => [:u_wdq, :hold]
  port :csr_jbi_config2_ord_wr => [:u_wdq, :csr_jbi_config2_ord_wr]
  port :csr_jbi_config2_ord_rd => [:u_wdq, :csr_jbi_config2_ord_rd]
  port :csr_jbi_config2_iq_low => [:u_wdq, :csr_jbi_config2_iq_low]
  port :csr_jbi_config2_iq_high => [:u_wdq, :csr_jbi_config2_iq_high]
  port :clk => [:u_wdq, :clk]
  port :arst_l => [:u_wdq, :arst_l]
  port :min_j_ad_ff => [:u_wdq, :io_jbi_j_ad_ff]

  instance :u_wrtrk, JbiMinWrtrk
  port [:u_wrtrk, :min_oldest_wri_tag] => :u_wrtrk_min_oldest_wri_tag
  port [:u_wrtrk, :min_pre_wri_tag] => :u_wrtrk_min_pre_wri_tag
  port [:u_wrtrk, :wrtrk_new_wri_tag] => :u_wrtrk_wrtrk_new_wri_tag
  port [:u_wrtrk, :wrtrk_rq0_oldest_wri_tag] => :u_wrtrk_wrtrk_rq0_oldest_wri_tag
  port [:u_wrtrk, :wrtrk_rq1_oldest_wri_tag] => :u_wrtrk_wrtrk_rq1_oldest_wri_tag
  port [:u_wrtrk, :wrtrk_rq2_oldest_wri_tag] => :u_wrtrk_wrtrk_rq2_oldest_wri_tag
  port [:u_wrtrk, :wrtrk_rq3_oldest_wri_tag] => :u_wrtrk_wrtrk_rq3_oldest_wri_tag
  port :clk => [:u_wrtrk, :clk]
  port :rst_l => [:u_wrtrk, :rst_l]
  port :cpu_clk => [:u_wrtrk, :cpu_clk]
  port :cpu_rst_l_ff => [:u_wrtrk, :cpu_rst_l]
  port :u_wrtrk_io_jbi_j_ad_ff => [:u_wrtrk, :io_jbi_j_ad_ff]
  port :parse_wdq_push => [:u_wrtrk, :parse_wdq_push]
  port :parse_hdr => [:u_wrtrk, :parse_hdr]
  port :parse_rw => [:u_wrtrk, :parse_rw]
  port :parse_wrm => [:u_wrtrk, :parse_wrm]
  port :parse_subline_req => [:u_wrtrk, :parse_subline_req]
  port :wdq_wr_vld => [:u_wrtrk, :wdq_wr_vld]
  port :mout_scb0_jbus_wr_ack => [:u_wrtrk, :mout_scb0_jbus_wr_ack]
  port :mout_scb1_jbus_wr_ack => [:u_wrtrk, :mout_scb1_jbus_wr_ack]
  port :mout_scb2_jbus_wr_ack => [:u_wrtrk, :mout_scb2_jbus_wr_ack]
  port :mout_scb3_jbus_wr_ack => [:u_wrtrk, :mout_scb3_jbus_wr_ack]

  instance :u_rq0, JbiMinRq
  port [:u_rq0, :rhq_full] => :rhq0_full
  port [:u_rq0, :rdq_full] => :rdq0_full
  port [:u_rq0, :min_csr_perf_blk_q] => :min_csr_perf_blk_q0
  port [:u_rq0, :min_csr_err_l2_to] => :min_csr_err_l2_to0
  port [:u_rq0, :jbi_sctag_req_vld] => :jbi_sctag0_req_vld
  port [:u_rq0, :jbi_sctag_req] => :jbi_sctag0_req
  port [:u_rq0, :jbi_scbuf_ecc] => :jbi_scbuf0_ecc
  port :wrtrk_rq0_oldest_wri_tag => [:u_rq0, :wrtrk_oldest_wri_tag]
  port :wrtrk_new_wri_tag => [:u_rq0, :wrtrk_new_wri_tag]
  port :wdq_rq_tag_byps => [:u_rq0, :wdq_rq_tag_byps]
  port :wdq_rhq_wdata => [:u_rq0, :wdq_rhq_wdata]
  port :wdq_rhq0_push => [:u_rq0, :wdq_rhq_push]
  port :wdq_rdq_wdata => [:u_rq0, :wdq_rdq_wdata]
  port :wdq_rdq0_push => [:u_rq0, :wdq_rdq_push]
  port :testmux_sel => [:u_rq0, :testmux_sel]
  port :sctag0_jbi_wib_dequeue => [:u_rq0, :sctag_jbi_wib_dequeue]
  port :sctag0_jbi_iq_dequeue => [:u_rq0, :sctag_jbi_iq_dequeue]
  port :rst_tri_en => [:u_rq0, :rst_tri_en]
  port :rst_l => [:u_rq0, :rst_l]
  port :mout_scb0_jbus_wr_ack => [:u_rq0, :mout_scb_jbus_wr_ack]
  port :mout_scb0_jbus_rd_ack => [:u_rq0, :mout_scb_jbus_rd_ack]
  port :hold => [:u_rq0, :hold]
  port :csr_jbi_l2_timeout_timeval => [:u_rq0, :csr_jbi_l2_timeout_timeval]
  port :csr_jbi_config2_max_wris => [:u_rq0, :csr_jbi_config2_max_wris]
  port :csr_jbi_config2_max_wr => [:u_rq0, :csr_jbi_config2_max_wr]
  port :csr_jbi_config2_max_rd => [:u_rq0, :csr_jbi_config2_max_rd]
  port :csr_16x65array_margin_c => [:u_rq0, :csr_16x65array_margin]
  port :cpu_tx_en => [:u_rq0, :cpu_tx_en]
  port :cpu_rx_en => [:u_rq0, :cpu_rx_en]
  port :rq_cpu_rst_l_ff0 => [:u_rq0, :cpu_rst_l]
  port :cpu_clk => [:u_rq0, :cpu_clk]
  port :clk => [:u_rq0, :clk]
  port :arst_l => [:u_rq0, :arst_l]

  instance :u_rq1, JbiMinRq
  port [:u_rq1, :rhq_full] => :rhq1_full
  port [:u_rq1, :rdq_full] => :rdq1_full
  port [:u_rq1, :min_csr_perf_blk_q] => :min_csr_perf_blk_q1
  port [:u_rq1, :min_csr_err_l2_to] => :min_csr_err_l2_to1
  port [:u_rq1, :jbi_sctag_req_vld] => :jbi_sctag1_req_vld
  port [:u_rq1, :jbi_sctag_req] => :jbi_sctag1_req
  port [:u_rq1, :jbi_scbuf_ecc] => :jbi_scbuf1_ecc
  port :wrtrk_rq1_oldest_wri_tag => [:u_rq1, :wrtrk_oldest_wri_tag]
  port :wrtrk_new_wri_tag => [:u_rq1, :wrtrk_new_wri_tag]
  port :wdq_rq_tag_byps => [:u_rq1, :wdq_rq_tag_byps]
  port :wdq_rhq_wdata => [:u_rq1, :wdq_rhq_wdata]
  port :wdq_rhq1_push => [:u_rq1, :wdq_rhq_push]
  port :wdq_rdq_wdata => [:u_rq1, :wdq_rdq_wdata]
  port :wdq_rdq1_push => [:u_rq1, :wdq_rdq_push]
  port :testmux_sel => [:u_rq1, :testmux_sel]
  port :sctag1_jbi_wib_dequeue => [:u_rq1, :sctag_jbi_wib_dequeue]
  port :sctag1_jbi_iq_dequeue => [:u_rq1, :sctag_jbi_iq_dequeue]
  port :rst_tri_en => [:u_rq1, :rst_tri_en]
  port :rst_l => [:u_rq1, :rst_l]
  port :mout_scb1_jbus_wr_ack => [:u_rq1, :mout_scb_jbus_wr_ack]
  port :mout_scb1_jbus_rd_ack => [:u_rq1, :mout_scb_jbus_rd_ack]
  port :hold => [:u_rq1, :hold]
  port :csr_jbi_l2_timeout_timeval => [:u_rq1, :csr_jbi_l2_timeout_timeval]
  port :csr_jbi_config2_max_wris => [:u_rq1, :csr_jbi_config2_max_wris]
  port :csr_jbi_config2_max_wr => [:u_rq1, :csr_jbi_config2_max_wr]
  port :csr_jbi_config2_max_rd => [:u_rq1, :csr_jbi_config2_max_rd]
  port :csr_16x65array_margin_c => [:u_rq1, :csr_16x65array_margin]
  port :cpu_tx_en => [:u_rq1, :cpu_tx_en]
  port :cpu_rx_en => [:u_rq1, :cpu_rx_en]
  port :rq_cpu_rst_l_ff1 => [:u_rq1, :cpu_rst_l]
  port :cpu_clk => [:u_rq1, :cpu_clk]
  port :clk => [:u_rq1, :clk]
  port :arst_l => [:u_rq1, :arst_l]

  instance :u_rq2, JbiMinRq
  port [:u_rq2, :rhq_full] => :rhq2_full
  port [:u_rq2, :rdq_full] => :rdq2_full
  port [:u_rq2, :min_csr_perf_blk_q] => :min_csr_perf_blk_q2
  port [:u_rq2, :min_csr_err_l2_to] => :min_csr_err_l2_to2
  port [:u_rq2, :jbi_sctag_req_vld] => :jbi_sctag2_req_vld
  port [:u_rq2, :jbi_sctag_req] => :jbi_sctag2_req
  port [:u_rq2, :jbi_scbuf_ecc] => :jbi_scbuf2_ecc
  port :wrtrk_rq2_oldest_wri_tag => [:u_rq2, :wrtrk_oldest_wri_tag]
  port :wrtrk_new_wri_tag => [:u_rq2, :wrtrk_new_wri_tag]
  port :wdq_rq_tag_byps => [:u_rq2, :wdq_rq_tag_byps]
  port :wdq_rhq_wdata => [:u_rq2, :wdq_rhq_wdata]
  port :wdq_rhq2_push => [:u_rq2, :wdq_rhq_push]
  port :wdq_rdq_wdata => [:u_rq2, :wdq_rdq_wdata]
  port :wdq_rdq2_push => [:u_rq2, :wdq_rdq_push]
  port :testmux_sel => [:u_rq2, :testmux_sel]
  port :sctag2_jbi_wib_dequeue => [:u_rq2, :sctag_jbi_wib_dequeue]
  port :sctag2_jbi_iq_dequeue => [:u_rq2, :sctag_jbi_iq_dequeue]
  port :rst_tri_en => [:u_rq2, :rst_tri_en]
  port :rst_l => [:u_rq2, :rst_l]
  port :mout_scb2_jbus_wr_ack => [:u_rq2, :mout_scb_jbus_wr_ack]
  port :mout_scb2_jbus_rd_ack => [:u_rq2, :mout_scb_jbus_rd_ack]
  port :hold => [:u_rq2, :hold]
  port :csr_jbi_l2_timeout_timeval => [:u_rq2, :csr_jbi_l2_timeout_timeval]
  port :csr_jbi_config2_max_wris => [:u_rq2, :csr_jbi_config2_max_wris]
  port :csr_jbi_config2_max_wr => [:u_rq2, :csr_jbi_config2_max_wr]
  port :csr_jbi_config2_max_rd => [:u_rq2, :csr_jbi_config2_max_rd]
  port :csr_16x65array_margin_c => [:u_rq2, :csr_16x65array_margin]
  port :cpu_tx_en => [:u_rq2, :cpu_tx_en]
  port :cpu_rx_en => [:u_rq2, :cpu_rx_en]
  port :rq_cpu_rst_l_ff2 => [:u_rq2, :cpu_rst_l]
  port :cpu_clk => [:u_rq2, :cpu_clk]
  port :clk => [:u_rq2, :clk]
  port :arst_l => [:u_rq2, :arst_l]

  instance :u_rq3, JbiMinRq
  port [:u_rq3, :rhq_full] => :rhq3_full
  port [:u_rq3, :rdq_full] => :rdq3_full
  port [:u_rq3, :min_csr_perf_blk_q] => :min_csr_perf_blk_q3
  port [:u_rq3, :min_csr_err_l2_to] => :min_csr_err_l2_to3
  port [:u_rq3, :jbi_sctag_req_vld] => :jbi_sctag3_req_vld
  port [:u_rq3, :jbi_sctag_req] => :jbi_sctag3_req
  port [:u_rq3, :jbi_scbuf_ecc] => :jbi_scbuf3_ecc
  port :wrtrk_rq3_oldest_wri_tag => [:u_rq3, :wrtrk_oldest_wri_tag]
  port :wrtrk_new_wri_tag => [:u_rq3, :wrtrk_new_wri_tag]
  port :wdq_rq_tag_byps => [:u_rq3, :wdq_rq_tag_byps]
  port :wdq_rhq_wdata => [:u_rq3, :wdq_rhq_wdata]
  port :wdq_rhq3_push => [:u_rq3, :wdq_rhq_push]
  port :wdq_rdq_wdata => [:u_rq3, :wdq_rdq_wdata]
  port :wdq_rdq3_push => [:u_rq3, :wdq_rdq_push]
  port :testmux_sel => [:u_rq3, :testmux_sel]
  port :sctag3_jbi_wib_dequeue => [:u_rq3, :sctag_jbi_wib_dequeue]
  port :sctag3_jbi_iq_dequeue => [:u_rq3, :sctag_jbi_iq_dequeue]
  port :rst_tri_en => [:u_rq3, :rst_tri_en]
  port :rst_l => [:u_rq3, :rst_l]
  port :mout_scb3_jbus_wr_ack => [:u_rq3, :mout_scb_jbus_wr_ack]
  port :mout_scb3_jbus_rd_ack => [:u_rq3, :mout_scb_jbus_rd_ack]
  port :hold => [:u_rq3, :hold]
  port :csr_jbi_l2_timeout_timeval => [:u_rq3, :csr_jbi_l2_timeout_timeval]
  port :csr_jbi_config2_max_wris => [:u_rq3, :csr_jbi_config2_max_wris]
  port :csr_jbi_config2_max_wr => [:u_rq3, :csr_jbi_config2_max_wr]
  port :csr_jbi_config2_max_rd => [:u_rq3, :csr_jbi_config2_max_rd]
  port :csr_16x65array_margin_c => [:u_rq3, :csr_16x65array_margin]
  port :cpu_tx_en => [:u_rq3, :cpu_tx_en]
  port :cpu_rx_en => [:u_rq3, :cpu_rx_en]
  port :rq_cpu_rst_l_ff3 => [:u_rq3, :cpu_rst_l]
  port :cpu_clk => [:u_rq3, :cpu_clk]
  port :clk => [:u_rq3, :clk]
  port :arst_l => [:u_rq3, :arst_l]

  behavior do
    u_dffrl_0_csr_16x65array_margin_ff_din <= csr_16x65array_margin[0]
    u_dffrl_1_csr_16x65array_margin_ff_din <= csr_16x65array_margin[1]
    u_dffrl_2_csr_16x65array_margin_ff_din <= csr_16x65array_margin[2]
    u_dffrl_3_csr_16x65array_margin_ff_din <= csr_16x65array_margin[3]
    u_dffrl_4_csr_16x65array_margin_ff_din <= csr_16x65array_margin[4]
    u_dffsle_0_csr_16x65array_margin_c_din <= u_dffrl_0_csr_16x65array_margin_ff_q
    u_dffrle_1_csr_16x65array_margin_c_din <= u_dffrl_1_csr_16x65array_margin_ff_q
    u_dffsle_2_csr_16x65array_margin_c_din <= u_dffrl_2_csr_16x65array_margin_ff_q
    u_dffrle_3_csr_16x65array_margin_c_din <= u_dffrl_3_csr_16x65array_margin_ff_q
    u_dffsle_4_csr_16x65array_margin_c_din <= u_dffrl_4_csr_16x65array_margin_ff_q
    min_j_ad_ff <= u_parse_min_j_ad_ff
    io_jbi_j_adtype_ff <= u_parse_io_jbi_j_adtype_ff
    min_trans_jid <= u_parse_min_trans_jid
    min_free_jid <= u_parse_min_free_jid
    parse_sctag_req <= u_parse_parse_sctag_req
    min_csr_log_addr_owner <= u_parse_min_csr_log_addr_owner
    min_csr_log_addr_adtype <= u_parse_min_csr_log_addr_adtype
    min_csr_log_addr_ttype <= u_parse_min_csr_log_addr_ttype
    min_csr_log_addr_addr <= u_parse_min_csr_log_addr_addr
    min_csr_log_data0 <= u_parse_min_csr_log_data0
    min_csr_log_data1 <= u_parse_min_csr_log_data1
    min_csr_log_ctl_owner <= u_parse_min_csr_log_ctl_owner
    min_csr_log_ctl_parity <= u_parse_min_csr_log_ctl_parity
    min_csr_log_ctl_adtype0 <= u_parse_min_csr_log_ctl_adtype0
    min_csr_log_ctl_adtype1 <= u_parse_min_csr_log_ctl_adtype1
    min_csr_log_ctl_adtype2 <= u_parse_min_csr_log_ctl_adtype2
    min_csr_log_ctl_adtype3 <= u_parse_min_csr_log_ctl_adtype3
    min_csr_log_ctl_adtype4 <= u_parse_min_csr_log_ctl_adtype4
    min_csr_log_ctl_adtype5 <= u_parse_min_csr_log_ctl_adtype5
    min_csr_log_ctl_adtype6 <= u_parse_min_csr_log_ctl_adtype6
    min_csr_perf_dma_rd_latency <= u_parse_min_csr_perf_dma_rd_latency
    wdq_rhq_wdata <= u_wdq_wdq_rhq_wdata
    wdq_rdq_wdata <= u_wdq_wdq_rdq_wdata
    u_wdq_io_jbi_j_adtype_ff <= io_jbi_j_adtype_ff[5..0]
    min_oldest_wri_tag <= u_wrtrk_min_oldest_wri_tag
    min_pre_wri_tag <= u_wrtrk_min_pre_wri_tag
    wrtrk_new_wri_tag <= u_wrtrk_wrtrk_new_wri_tag
    wrtrk_rq0_oldest_wri_tag <= u_wrtrk_wrtrk_rq0_oldest_wri_tag
    wrtrk_rq1_oldest_wri_tag <= u_wrtrk_wrtrk_rq1_oldest_wri_tag
    wrtrk_rq2_oldest_wri_tag <= u_wrtrk_wrtrk_rq2_oldest_wri_tag
    wrtrk_rq3_oldest_wri_tag <= u_wrtrk_wrtrk_rq3_oldest_wri_tag
    u_wrtrk_io_jbi_j_ad_ff <= min_j_ad_ff[127..64]
    csr_16x65array_margin_ff <= cat(
      u_dffrl_4_csr_16x65array_margin_ff_q, u_dffrl_3_csr_16x65array_margin_ff_q,
      u_dffrl_2_csr_16x65array_margin_ff_q, u_dffrl_1_csr_16x65array_margin_ff_q,
      u_dffrl_0_csr_16x65array_margin_ff_q
    )
    csr_16x65array_margin_c <= cat(
      u_dffsle_4_csr_16x65array_margin_c_q, u_dffrle_3_csr_16x65array_margin_c_q,
      u_dffsle_2_csr_16x65array_margin_c_q, u_dffrle_1_csr_16x65array_margin_c_q,
      u_dffsle_0_csr_16x65array_margin_c_q
    )
  end
end
