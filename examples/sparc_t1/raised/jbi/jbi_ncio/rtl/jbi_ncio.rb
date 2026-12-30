# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio.v:38 (fixed configuration)
class JbiNcio < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio"
  end

  output :ncio_csr_err_intr_to, width: 32
  output :ncio_csr_perf_pio_rd_out
  output :ncio_csr_perf_pio_wr
  output :ncio_csr_perf_pio_rd_latency, width: 5
  output :ncio_csr_read_addr, width: 24
  output :ncio_csr_write
  output :ncio_csr_write_addr, width: 24
  output :ncio_csr_write_data, width: 64
  output :jbi_iob_pio_vld
  output :jbi_iob_pio_data, width: 16
  output :jbi_iob_pio_stall
  output :jbi_iob_mondo_vld
  output :jbi_iob_mondo_data, width: 8
  output :ncio_pio_req
  output :ncio_pio_req_rw
  output :ncio_pio_req_dest, width: 2
  output :ncio_pio_ue
  output :ncio_pio_be, width: 16
  output :ncio_pio_ad, width: 64
  output :ncio_yid, width: 10
  output :ncio_prqq_level, width: 5
  output :ncio_mondo_req
  output :ncio_mondo_ack
  output :ncio_mondo_agnt_id, width: 5
  output :ncio_mondo_cpu_id, width: 5
  output :ncio_makq_level, width: 5
  output :ncio_mout_nack_pop
  input :clk
  input :rst_l
  input :arst_l
  input :cpu_clk
  input :cpu_rst_l
  input :cpu_rx_en
  input :cpu_tx_en
  input :hold
  input :testmux_sel
  input :scan_en
  input :rst_tri_en
  input :csr_16x65array_margin, width: 5
  input :csr_16x81array_margin, width: 5
  input :csr_jbi_config2_max_pio, width: 4
  input :csr_jbi_config2_ord_int
  input :csr_jbi_config2_ord_pio
  input :csr_jbi_intr_timeout_timeval, width: 32
  input :csr_jbi_intr_timeout_rst_l
  input :csr_int_req
  input :csr_csr_read_data, width: 64
  input :iob_jbi_pio_stall
  input :iob_jbi_pio_vld
  input :iob_jbi_pio_data, width: 64
  input :iob_jbi_mondo_ack
  input :iob_jbi_mondo_nack
  input :io_jbi_j_ad_ff, width: 128
  input :min_pio_rtrn_push
  input :min_pio_data_err
  input :min_mondo_hdr_push
  input :min_mondo_data_push
  input :min_mondo_data_err
  input :min_oldest_wri_tag, width: 8
  input :min_pre_wri_tag, width: 8
  input :mout_trans_yid, width: 10
  input :mout_pio_pop
  input :mout_pio_req_adv
  input :mout_mondo_pop
  input :mout_nack
  input :mout_nack_buf_id, width: 2
  input :mout_nack_thr_id, width: 6

  wire :cpu_rx_en_ff
  wire :cpu_tx_en_ff
  wire :iob_jbi_mondo_ack_ff
  wire :iob_jbi_mondo_nack_ff
  wire :makq_csn_wr
  wire :makq_nack
  wire :makq_push
  wire :makq_raddr, width: 4
  wire :makq_rdata, width: 10
  wire :makq_waddr, width: 4
  wire :makq_wdata, width: 10
  wire :mrqq_raddr, width: 4
  wire :mrqq_rd_en
  wire :mrqq_rdata, width: 139
  wire :mrqq_waddr, width: 4
  wire :mrqq_wdata, width: 139
  wire :mrqq_wr_en
  wire :mtag_byps
  wire :mtag_csn_wr
  wire :mtag_raddr, width: 4
  wire :mtag_waddr, width: 4
  wire :pio_ucbp_req_acpted
  wire :prqq_ack
  wire :prqq_ack_buf_id, width: 2
  wire :prqq_ack_thr_id, width: 6
  wire :prqq_csn_rd
  wire :prqq_csn_wr
  wire :prqq_raddr, width: 4
  wire :prqq_rd16_buf_id, width: 2
  wire :prqq_rd16_thr_id, width: 6
  wire :prqq_rdata, width: 77
  wire :prqq_stall_rd16
  wire :prqq_waddr, width: 4
  wire :prqq_wdata, width: 77
  wire :prtq_buf_id_out, width: 2
  wire :prtq_csn_rd
  wire :prtq_csn_wr
  wire :prtq_data128
  wire :prtq_data_out, width: 128
  wire :prtq_decr_rd_pend_cnt
  wire :prtq_dev_id, width: 9
  wire :prtq_int_type, width: 4
  wire :prtq_int_vld
  wire :prtq_raddr, width: 4
  wire :prtq_rcv_rtrn16
  wire :prtq_rd_ack_vld
  wire :prtq_rd_nack_vld
  wire :prtq_rdata, width: 139
  wire :prtq_tag_byps
  wire :prtq_thr_id_out, width: 6
  wire :prtq_waddr, width: 4
  wire :prtq_wdata, width: 139
  wire :ucbp_ack_busy
  wire :ucbp_addr_in, width: 40
  wire :ucbp_buf_id_in, width: 2
  wire :ucbp_data_in, width: 64
  wire :ucbp_rd_req_vld
  wire :ucbp_size_in, width: 3
  wire :ucbp_thr_id_in, width: 6
  wire :ucbp_wr_req_vld
  wire :u_ncio_ucbp_thr_id_in, width: 6
  wire :u_ncio_ucbp_buf_id_in, width: 2
  wire :u_ncio_ucbp_size_in, width: 3
  wire :u_ncio_ucbp_addr_in, width: 40
  wire :u_ncio_ucbp_data_in, width: 64
  wire :u_ncio_ucbp_int_thr_id, width: 6
  wire :u_ncio_ucbp_int_stat, width: 32
  wire :u_ncio_ucbp_int_vec, width: 6
  wire :u_prqq_ctl_ncio_csr_write_addr, width: 24
  wire :u_prqq_ctl_ncio_csr_write_data, width: 64
  wire :u_prqq_ctl_ncio_csr_read_addr, width: 24
  wire :u_prqq_ctl_ncio_csr_perf_pio_rd_latency, width: 5
  wire :u_prqq_ctl_ncio_pio_req_dest, width: 2
  wire :u_prqq_ctl_ncio_pio_be, width: 16
  wire :u_prqq_ctl_ncio_pio_ad, width: 64
  wire :u_prqq_ctl_ncio_yid, width: 10
  wire :u_prqq_ctl_ncio_prqq_level, width: 5
  wire :u_prqq_ctl_prqq_waddr, width: 4
  wire :u_prqq_ctl_prqq_wdata, width: 77
  wire :u_prqq_ctl_prqq_raddr, width: 4
  wire :u_prqq_ctl_prqq_ack_thr_id, width: 6
  wire :u_prqq_ctl_prqq_ack_buf_id, width: 2
  wire :u_prqq_ctl_prqq_rd16_thr_id, width: 6
  wire :u_prqq_ctl_prqq_rd16_buf_id, width: 2
  wire :u_prqq_buf_prqq_rdata, width: 77
  wire :u_prtq_ctl_prtq_thr_id_out, width: 6
  wire :u_prtq_ctl_prtq_buf_id_out, width: 2
  wire :u_prtq_ctl_prtq_data_out, width: 128
  wire :u_prtq_ctl_prtq_int_type, width: 4
  wire :u_prtq_ctl_prtq_dev_id, width: 9
  wire :u_prtq_ctl_prtq_waddr, width: 4
  wire :u_prtq_ctl_prtq_wdata, width: 139
  wire :u_prtq_ctl_prtq_raddr, width: 4
  wire :u_prtq_buf_prtq_rdata, width: 139
  wire :u_prtq_tag_tag_byps_in
  wire :u_mrqq_ctl_jbi_iob_mondo_data, width: 8
  wire :u_mrqq_ctl_makq_wdata, width: 10
  wire :u_mrqq_ctl_mrqq_waddr, width: 4
  wire :u_mrqq_ctl_mrqq_wdata, width: 139
  wire :u_mrqq_ctl_mrqq_raddr, width: 4
  wire :u_mrqq_ctl_mtag_waddr, width: 4
  wire :u_mrqq_ctl_mtag_raddr, width: 4
  wire :u_mrqq_buf_mrqq_rdata, width: 139
  wire :u_mtag_tag_byps_in
  wire :u_makq_ctl_makq_waddr, width: 4
  wire :u_makq_ctl_makq_raddr, width: 4
  wire :u_makq_ctl_ncio_mondo_agnt_id, width: 5
  wire :u_makq_ctl_ncio_mondo_cpu_id, width: 5
  wire :u_makq_ctl_ncio_makq_level, width: 5
  wire :u_makq_buf_sun_do, width: 10
  wire :u_mto_ncio_csr_err_intr_to, width: 32
  wire :u_mto_io_jbi_j_ad_ff, width: 5

  instance :u_dff_cpu_rx_en_ff, DffNs, SIZE: 1
  port :cpu_rx_en => [:u_dff_cpu_rx_en_ff, :din]
  port :cpu_clk => [:u_dff_cpu_rx_en_ff, :clk]
  port [:u_dff_cpu_rx_en_ff, :q] => :cpu_rx_en_ff

  instance :u_dff_cpu_tx_en_ff, DffNs, SIZE: 1
  port :cpu_tx_en => [:u_dff_cpu_tx_en_ff, :din]
  port :cpu_clk => [:u_dff_cpu_tx_en_ff, :clk]
  port [:u_dff_cpu_tx_en_ff, :q] => :cpu_tx_en_ff

  instance :u_ncio_ucbp, UcbFlowJbi
  port [:u_ncio_ucbp, :ucb_iob_stall] => :jbi_iob_pio_stall
  port [:u_ncio_ucbp, :rd_req_vld] => :ucbp_rd_req_vld
  port [:u_ncio_ucbp, :wr_req_vld] => :ucbp_wr_req_vld
  port [:u_ncio_ucbp, :thr_id_in] => :u_ncio_ucbp_thr_id_in
  port [:u_ncio_ucbp, :buf_id_in] => :u_ncio_ucbp_buf_id_in
  port [:u_ncio_ucbp, :size_in] => :u_ncio_ucbp_size_in
  port [:u_ncio_ucbp, :addr_in] => :u_ncio_ucbp_addr_in
  port [:u_ncio_ucbp, :data_in] => :u_ncio_ucbp_data_in
  port [:u_ncio_ucbp, :ack_busy] => :ucbp_ack_busy
  port [:u_ncio_ucbp, :ucb_iob_vld] => :jbi_iob_pio_vld
  port [:u_ncio_ucbp, :ucb_iob_data] => :jbi_iob_pio_data
  port :clk => [:u_ncio_ucbp, :clk]
  port :rst_l => [:u_ncio_ucbp, :rst_l]
  port :iob_jbi_pio_vld => [:u_ncio_ucbp, :iob_ucb_vld]
  port :iob_jbi_pio_data => [:u_ncio_ucbp, :iob_ucb_data]
  port :pio_ucbp_req_acpted => [:u_ncio_ucbp, :req_acpted]
  port :prtq_rd_ack_vld => [:u_ncio_ucbp, :rd_ack_vld]
  port :prtq_rd_nack_vld => [:u_ncio_ucbp, :rd_nack_vld]
  port :prtq_thr_id_out => [:u_ncio_ucbp, :thr_id_out]
  port :prtq_buf_id_out => [:u_ncio_ucbp, :buf_id_out]
  port :prtq_data128 => [:u_ncio_ucbp, :data128]
  port :prtq_data_out => [:u_ncio_ucbp, :data_out]
  port :prtq_int_vld => [:u_ncio_ucbp, :int_vld]
  port :prtq_int_type => [:u_ncio_ucbp, :int_typ]
  port :u_ncio_ucbp_int_thr_id => [:u_ncio_ucbp, :int_thr_id]
  port :prtq_dev_id => [:u_ncio_ucbp, :dev_id]
  port :u_ncio_ucbp_int_stat => [:u_ncio_ucbp, :int_stat]
  port :u_ncio_ucbp_int_vec => [:u_ncio_ucbp, :int_vec]
  port :iob_jbi_pio_stall => [:u_ncio_ucbp, :iob_ucb_stall]

  instance :u_prqq_ctl, JbiNcioPrqqCtl
  port [:u_prqq_ctl, :ncio_csr_write] => :ncio_csr_write
  port [:u_prqq_ctl, :ncio_csr_write_addr] => :u_prqq_ctl_ncio_csr_write_addr
  port [:u_prqq_ctl, :ncio_csr_write_data] => :u_prqq_ctl_ncio_csr_write_data
  port [:u_prqq_ctl, :ncio_csr_read_addr] => :u_prqq_ctl_ncio_csr_read_addr
  port [:u_prqq_ctl, :ncio_csr_perf_pio_rd_out] => :ncio_csr_perf_pio_rd_out
  port [:u_prqq_ctl, :ncio_csr_perf_pio_wr] => :ncio_csr_perf_pio_wr
  port [:u_prqq_ctl, :ncio_csr_perf_pio_rd_latency] => :u_prqq_ctl_ncio_csr_perf_pio_rd_latency
  port [:u_prqq_ctl, :pio_ucbp_req_acpted] => :pio_ucbp_req_acpted
  port [:u_prqq_ctl, :ncio_pio_req] => :ncio_pio_req
  port [:u_prqq_ctl, :ncio_pio_req_rw] => :ncio_pio_req_rw
  port [:u_prqq_ctl, :ncio_pio_req_dest] => :u_prqq_ctl_ncio_pio_req_dest
  port [:u_prqq_ctl, :ncio_pio_ue] => :ncio_pio_ue
  port [:u_prqq_ctl, :ncio_pio_be] => :u_prqq_ctl_ncio_pio_be
  port [:u_prqq_ctl, :ncio_pio_ad] => :u_prqq_ctl_ncio_pio_ad
  port [:u_prqq_ctl, :ncio_yid] => :u_prqq_ctl_ncio_yid
  port [:u_prqq_ctl, :ncio_prqq_level] => :u_prqq_ctl_ncio_prqq_level
  port [:u_prqq_ctl, :prqq_csn_wr] => :prqq_csn_wr
  port [:u_prqq_ctl, :prqq_csn_rd] => :prqq_csn_rd
  port [:u_prqq_ctl, :prqq_waddr] => :u_prqq_ctl_prqq_waddr
  port [:u_prqq_ctl, :prqq_wdata] => :u_prqq_ctl_prqq_wdata
  port [:u_prqq_ctl, :prqq_raddr] => :u_prqq_ctl_prqq_raddr
  port [:u_prqq_ctl, :prqq_ack] => :prqq_ack
  port [:u_prqq_ctl, :prqq_ack_thr_id] => :u_prqq_ctl_prqq_ack_thr_id
  port [:u_prqq_ctl, :prqq_ack_buf_id] => :u_prqq_ctl_prqq_ack_buf_id
  port [:u_prqq_ctl, :prqq_rd16_thr_id] => :u_prqq_ctl_prqq_rd16_thr_id
  port [:u_prqq_ctl, :prqq_rd16_buf_id] => :u_prqq_ctl_prqq_rd16_buf_id
  port [:u_prqq_ctl, :prqq_stall_rd16] => :prqq_stall_rd16
  port :clk => [:u_prqq_ctl, :clk]
  port :rst_l => [:u_prqq_ctl, :rst_l]
  port :csr_jbi_config2_max_pio => [:u_prqq_ctl, :csr_jbi_config2_max_pio]
  port :ucbp_rd_req_vld => [:u_prqq_ctl, :ucbp_rd_req_vld]
  port :ucbp_wr_req_vld => [:u_prqq_ctl, :ucbp_wr_req_vld]
  port :ucbp_thr_id_in => [:u_prqq_ctl, :ucbp_thr_id_in]
  port :ucbp_buf_id_in => [:u_prqq_ctl, :ucbp_buf_id_in]
  port :ucbp_size_in => [:u_prqq_ctl, :ucbp_size_in]
  port :ucbp_addr_in => [:u_prqq_ctl, :ucbp_addr_in]
  port :ucbp_data_in => [:u_prqq_ctl, :ucbp_data_in]
  port :ucbp_ack_busy => [:u_prqq_ctl, :ucbp_ack_busy]
  port :mout_pio_pop => [:u_prqq_ctl, :mout_pio_pop]
  port :mout_pio_req_adv => [:u_prqq_ctl, :mout_pio_req_adv]
  port :prqq_rdata => [:u_prqq_ctl, :prqq_rdata]
  port :prtq_decr_rd_pend_cnt => [:u_prqq_ctl, :prtq_decr_rd_pend_cnt]
  port :prtq_rcv_rtrn16 => [:u_prqq_ctl, :prtq_rcv_rtrn16]

  instance :u_prqq_buf, JbiNcioPrqqBuf
  port [:u_prqq_buf, :prqq_rdata] => :u_prqq_buf_prqq_rdata
  port :clk => [:u_prqq_buf, :clk]
  port :hold => [:u_prqq_buf, :hold]
  port :testmux_sel => [:u_prqq_buf, :testmux_sel]
  port :scan_en => [:u_prqq_buf, :scan_en]
  port :csr_16x81array_margin => [:u_prqq_buf, :csr_16x81array_margin]
  port :prqq_csn_wr => [:u_prqq_buf, :prqq_csn_wr]
  port :prqq_csn_rd => [:u_prqq_buf, :prqq_csn_rd]
  port :prqq_waddr => [:u_prqq_buf, :prqq_waddr]
  port :prqq_raddr => [:u_prqq_buf, :prqq_raddr]
  port :prqq_wdata => [:u_prqq_buf, :prqq_wdata]

  instance :u_prtq_ctl, JbiNcioPrtqCtl
  port [:u_prtq_ctl, :prtq_rd_ack_vld] => :prtq_rd_ack_vld
  port [:u_prtq_ctl, :prtq_rd_nack_vld] => :prtq_rd_nack_vld
  port [:u_prtq_ctl, :prtq_thr_id_out] => :u_prtq_ctl_prtq_thr_id_out
  port [:u_prtq_ctl, :prtq_buf_id_out] => :u_prtq_ctl_prtq_buf_id_out
  port [:u_prtq_ctl, :prtq_data_out] => :u_prtq_ctl_prtq_data_out
  port [:u_prtq_ctl, :prtq_data128] => :prtq_data128
  port [:u_prtq_ctl, :prtq_int_vld] => :prtq_int_vld
  port [:u_prtq_ctl, :prtq_int_type] => :u_prtq_ctl_prtq_int_type
  port [:u_prtq_ctl, :prtq_dev_id] => :u_prtq_ctl_prtq_dev_id
  port [:u_prtq_ctl, :ncio_mout_nack_pop] => :ncio_mout_nack_pop
  port [:u_prtq_ctl, :prtq_csn_wr] => :prtq_csn_wr
  port [:u_prtq_ctl, :prtq_csn_rd] => :prtq_csn_rd
  port [:u_prtq_ctl, :prtq_waddr] => :u_prtq_ctl_prtq_waddr
  port [:u_prtq_ctl, :prtq_wdata] => :u_prtq_ctl_prtq_wdata
  port [:u_prtq_ctl, :prtq_raddr] => :u_prtq_ctl_prtq_raddr
  port [:u_prtq_ctl, :prtq_decr_rd_pend_cnt] => :prtq_decr_rd_pend_cnt
  port [:u_prtq_ctl, :prtq_rcv_rtrn16] => :prtq_rcv_rtrn16
  port :clk => [:u_prtq_ctl, :clk]
  port :rst_l => [:u_prtq_ctl, :rst_l]
  port :csr_jbi_config2_ord_pio => [:u_prtq_ctl, :csr_jbi_config2_ord_pio]
  port :csr_csr_read_data => [:u_prtq_ctl, :csr_csr_read_data]
  port :csr_int_req => [:u_prtq_ctl, :csr_int_req]
  port :ucbp_ack_busy => [:u_prtq_ctl, :ucbp_ack_busy]
  port :io_jbi_j_ad_ff => [:u_prtq_ctl, :io_jbi_j_ad_ff]
  port :min_pio_rtrn_push => [:u_prtq_ctl, :min_pio_rtrn_push]
  port :min_pio_data_err => [:u_prtq_ctl, :min_pio_data_err]
  port :mout_trans_yid => [:u_prtq_ctl, :mout_trans_yid]
  port :mout_nack => [:u_prtq_ctl, :mout_nack]
  port :mout_nack_thr_id => [:u_prtq_ctl, :mout_nack_thr_id]
  port :mout_nack_buf_id => [:u_prtq_ctl, :mout_nack_buf_id]
  port :prtq_rdata => [:u_prtq_ctl, :prtq_rdata]
  port :prtq_tag_byps => [:u_prtq_ctl, :prtq_tag_byps]
  port :prqq_ack => [:u_prtq_ctl, :prqq_ack]
  port :prqq_ack_thr_id => [:u_prtq_ctl, :prqq_ack_thr_id]
  port :prqq_ack_buf_id => [:u_prtq_ctl, :prqq_ack_buf_id]
  port :prqq_stall_rd16 => [:u_prtq_ctl, :prqq_stall_rd16]
  port :prqq_rd16_thr_id => [:u_prtq_ctl, :prqq_rd16_thr_id]
  port :prqq_rd16_buf_id => [:u_prtq_ctl, :prqq_rd16_buf_id]

  instance :u_prtq_buf, JbiNcioPrtqBuf
  port [:u_prtq_buf, :prtq_rdata] => :u_prtq_buf_prtq_rdata
  port :clk => [:u_prtq_buf, :clk]
  port :hold => [:u_prtq_buf, :hold]
  port :testmux_sel => [:u_prtq_buf, :testmux_sel]
  port :scan_en => [:u_prtq_buf, :scan_en]
  port :csr_16x81array_margin => [:u_prtq_buf, :csr_16x81array_margin]
  port :csr_16x65array_margin => [:u_prtq_buf, :csr_16x65array_margin]
  port :prtq_csn_wr => [:u_prtq_buf, :prtq_csn_wr]
  port :prtq_csn_rd => [:u_prtq_buf, :prtq_csn_rd]
  port :prtq_waddr => [:u_prtq_buf, :prtq_waddr]
  port :prtq_raddr => [:u_prtq_buf, :prtq_raddr]
  port :prtq_wdata => [:u_prtq_buf, :prtq_wdata]

  instance :u_prtq_tag, JbiNcioTag
  port [:u_prtq_tag, :j_tag_byps_out] => :prtq_tag_byps
  port :clk => [:u_prtq_tag, :clk]
  port :rst_l => [:u_prtq_tag, :rst_l]
  port :cpu_clk => [:u_prtq_tag, :cpu_clk]
  port :cpu_rst_l => [:u_prtq_tag, :cpu_rst_l]
  port :cpu_rx_en_ff => [:u_prtq_tag, :cpu_rx_en]
  port :cpu_tx_en_ff => [:u_prtq_tag, :cpu_tx_en]
  port :min_oldest_wri_tag => [:u_prtq_tag, :min_oldest_wri_tag]
  port :u_prtq_tag_tag_byps_in => [:u_prtq_tag, :tag_byps_in]
  port :min_pre_wri_tag => [:u_prtq_tag, :tag_in]
  port :prtq_csn_wr => [:u_prtq_tag, :csn_wr]
  port :prtq_waddr => [:u_prtq_tag, :waddr]
  port :prtq_raddr => [:u_prtq_tag, :raddr]

  instance :u_mrqq_ctl, JbiNcioMrqqCtl
  port [:u_mrqq_ctl, :jbi_iob_mondo_vld] => :jbi_iob_mondo_vld
  port [:u_mrqq_ctl, :jbi_iob_mondo_data] => :u_mrqq_ctl_jbi_iob_mondo_data
  port [:u_mrqq_ctl, :iob_jbi_mondo_ack_ff] => :iob_jbi_mondo_ack_ff
  port [:u_mrqq_ctl, :iob_jbi_mondo_nack_ff] => :iob_jbi_mondo_nack_ff
  port [:u_mrqq_ctl, :makq_push] => :makq_push
  port [:u_mrqq_ctl, :makq_wdata] => :u_mrqq_ctl_makq_wdata
  port [:u_mrqq_ctl, :makq_nack] => :makq_nack
  port [:u_mrqq_ctl, :mrqq_wr_en] => :mrqq_wr_en
  port [:u_mrqq_ctl, :mrqq_rd_en] => :mrqq_rd_en
  port [:u_mrqq_ctl, :mrqq_waddr] => :u_mrqq_ctl_mrqq_waddr
  port [:u_mrqq_ctl, :mrqq_wdata] => :u_mrqq_ctl_mrqq_wdata
  port [:u_mrqq_ctl, :mrqq_raddr] => :u_mrqq_ctl_mrqq_raddr
  port [:u_mrqq_ctl, :mtag_csn_wr] => :mtag_csn_wr
  port [:u_mrqq_ctl, :mtag_waddr] => :u_mrqq_ctl_mtag_waddr
  port [:u_mrqq_ctl, :mtag_raddr] => :u_mrqq_ctl_mtag_raddr
  port :clk => [:u_mrqq_ctl, :clk]
  port :rst_l => [:u_mrqq_ctl, :rst_l]
  port :csr_jbi_config2_ord_int => [:u_mrqq_ctl, :csr_jbi_config2_ord_int]
  port :io_jbi_j_ad_ff => [:u_mrqq_ctl, :io_jbi_j_ad_ff]
  port :min_mondo_hdr_push => [:u_mrqq_ctl, :min_mondo_hdr_push]
  port :min_mondo_data_push => [:u_mrqq_ctl, :min_mondo_data_push]
  port :min_mondo_data_err => [:u_mrqq_ctl, :min_mondo_data_err]
  port :iob_jbi_mondo_ack => [:u_mrqq_ctl, :iob_jbi_mondo_ack]
  port :iob_jbi_mondo_nack => [:u_mrqq_ctl, :iob_jbi_mondo_nack]
  port :mrqq_rdata => [:u_mrqq_ctl, :mrqq_rdata]
  port :mtag_byps => [:u_mrqq_ctl, :mtag_byps]

  instance :u_mrqq_buf, JbiNcioMrqqBuf
  port [:u_mrqq_buf, :mrqq_rdata] => :u_mrqq_buf_mrqq_rdata
  port :clk => [:u_mrqq_buf, :clk]
  port :arst_l => [:u_mrqq_buf, :arst_l]
  port :hold => [:u_mrqq_buf, :hold]
  port :rst_tri_en => [:u_mrqq_buf, :rst_tri_en]
  port :mrqq_wr_en => [:u_mrqq_buf, :mrqq_wr_en]
  port :mrqq_rd_en => [:u_mrqq_buf, :mrqq_rd_en]
  port :mrqq_waddr => [:u_mrqq_buf, :mrqq_waddr]
  port :mrqq_raddr => [:u_mrqq_buf, :mrqq_raddr]
  port :mrqq_wdata => [:u_mrqq_buf, :mrqq_wdata]

  instance :u_mtag, JbiNcioTag
  port [:u_mtag, :j_tag_byps_out] => :mtag_byps
  port :clk => [:u_mtag, :clk]
  port :rst_l => [:u_mtag, :rst_l]
  port :cpu_clk => [:u_mtag, :cpu_clk]
  port :cpu_rst_l => [:u_mtag, :cpu_rst_l]
  port :cpu_rx_en_ff => [:u_mtag, :cpu_rx_en]
  port :cpu_tx_en_ff => [:u_mtag, :cpu_tx_en]
  port :min_oldest_wri_tag => [:u_mtag, :min_oldest_wri_tag]
  port :u_mtag_tag_byps_in => [:u_mtag, :tag_byps_in]
  port :min_pre_wri_tag => [:u_mtag, :tag_in]
  port :mtag_csn_wr => [:u_mtag, :csn_wr]
  port :mtag_waddr => [:u_mtag, :waddr]
  port :mtag_raddr => [:u_mtag, :raddr]

  instance :u_makq_ctl, JbiNcioMakqCtl
  port [:u_makq_ctl, :makq_csn_wr] => :makq_csn_wr
  port [:u_makq_ctl, :makq_waddr] => :u_makq_ctl_makq_waddr
  port [:u_makq_ctl, :makq_raddr] => :u_makq_ctl_makq_raddr
  port [:u_makq_ctl, :ncio_mondo_req] => :ncio_mondo_req
  port [:u_makq_ctl, :ncio_mondo_ack] => :ncio_mondo_ack
  port [:u_makq_ctl, :ncio_mondo_agnt_id] => :u_makq_ctl_ncio_mondo_agnt_id
  port [:u_makq_ctl, :ncio_mondo_cpu_id] => :u_makq_ctl_ncio_mondo_cpu_id
  port [:u_makq_ctl, :ncio_makq_level] => :u_makq_ctl_ncio_makq_level
  port :clk => [:u_makq_ctl, :clk]
  port :rst_l => [:u_makq_ctl, :rst_l]
  port :makq_push => [:u_makq_ctl, :makq_push]
  port :makq_nack => [:u_makq_ctl, :makq_nack]
  port :iob_jbi_mondo_ack_ff => [:u_makq_ctl, :iob_jbi_mondo_ack_ff]
  port :iob_jbi_mondo_nack_ff => [:u_makq_ctl, :iob_jbi_mondo_nack_ff]
  port :makq_rdata => [:u_makq_ctl, :makq_rdata]
  port :mout_mondo_pop => [:u_makq_ctl, :mout_mondo_pop]

  instance :u_makq_buf, Jbi1r1w16x10
  port [:u_makq_buf, :sun_do] => :u_makq_buf_sun_do
  port :makq_raddr => [:u_makq_buf, :rd_a]
  port :makq_waddr => [:u_makq_buf, :wr_a]
  port :makq_wdata => [:u_makq_buf, :di]
  port :clk => [:u_makq_buf, :rd_clk]
  port :clk => [:u_makq_buf, :wr_clk]
  port :makq_csn_wr => [:u_makq_buf, :csn_wr]

  instance :u_mto, JbiNcioMtoCtl
  port [:u_mto, :ncio_csr_err_intr_to] => :u_mto_ncio_csr_err_intr_to
  port :clk => [:u_mto, :clk]
  port :rst_l => [:u_mto, :rst_l]
  port :csr_jbi_intr_timeout_timeval => [:u_mto, :csr_jbi_intr_timeout_timeval]
  port :csr_jbi_intr_timeout_rst_l => [:u_mto, :csr_jbi_intr_timeout_rst_l]
  port :mout_mondo_pop => [:u_mto, :mout_mondo_pop]
  port :ncio_mondo_ack => [:u_mto, :ncio_mondo_ack]
  port :ncio_mondo_cpu_id => [:u_mto, :ncio_mondo_cpu_id]
  port :min_mondo_hdr_push => [:u_mto, :min_mondo_hdr_push]
  port :u_mto_io_jbi_j_ad_ff => [:u_mto, :io_jbi_j_ad_ff]

  behavior do
    ucbp_thr_id_in <= u_ncio_ucbp_thr_id_in
    ucbp_buf_id_in <= u_ncio_ucbp_buf_id_in
    ucbp_size_in <= u_ncio_ucbp_size_in
    ucbp_addr_in <= u_ncio_ucbp_addr_in
    ucbp_data_in <= u_ncio_ucbp_data_in
    u_ncio_ucbp_int_thr_id <= lit(0, width: 6)
    u_ncio_ucbp_int_stat <= lit(0, width: 32)
    u_ncio_ucbp_int_vec <= lit(0, width: 6)
    ncio_csr_write_addr <= u_prqq_ctl_ncio_csr_write_addr
    ncio_csr_write_data <= u_prqq_ctl_ncio_csr_write_data
    ncio_csr_read_addr <= u_prqq_ctl_ncio_csr_read_addr
    ncio_csr_perf_pio_rd_latency <= u_prqq_ctl_ncio_csr_perf_pio_rd_latency
    ncio_pio_req_dest <= u_prqq_ctl_ncio_pio_req_dest
    ncio_pio_be <= u_prqq_ctl_ncio_pio_be
    ncio_pio_ad <= u_prqq_ctl_ncio_pio_ad
    ncio_yid <= u_prqq_ctl_ncio_yid
    ncio_prqq_level <= u_prqq_ctl_ncio_prqq_level
    prqq_waddr <= u_prqq_ctl_prqq_waddr
    prqq_wdata <= u_prqq_ctl_prqq_wdata
    prqq_raddr <= u_prqq_ctl_prqq_raddr
    prqq_ack_thr_id <= u_prqq_ctl_prqq_ack_thr_id
    prqq_ack_buf_id <= u_prqq_ctl_prqq_ack_buf_id
    prqq_rd16_thr_id <= u_prqq_ctl_prqq_rd16_thr_id
    prqq_rd16_buf_id <= u_prqq_ctl_prqq_rd16_buf_id
    prqq_rdata <= u_prqq_buf_prqq_rdata
    prtq_thr_id_out <= u_prtq_ctl_prtq_thr_id_out
    prtq_buf_id_out <= u_prtq_ctl_prtq_buf_id_out
    prtq_data_out <= u_prtq_ctl_prtq_data_out
    prtq_int_type <= u_prtq_ctl_prtq_int_type
    prtq_dev_id <= u_prtq_ctl_prtq_dev_id
    prtq_waddr <= u_prtq_ctl_prtq_waddr
    prtq_wdata <= u_prtq_ctl_prtq_wdata
    prtq_raddr <= u_prtq_ctl_prtq_raddr
    prtq_rdata <= u_prtq_buf_prtq_rdata
    u_prtq_tag_tag_byps_in <= lit(0, width: 1)
    jbi_iob_mondo_data <= u_mrqq_ctl_jbi_iob_mondo_data
    makq_wdata <= u_mrqq_ctl_makq_wdata
    mrqq_waddr <= u_mrqq_ctl_mrqq_waddr
    mrqq_wdata <= u_mrqq_ctl_mrqq_wdata
    mrqq_raddr <= u_mrqq_ctl_mrqq_raddr
    mtag_waddr <= u_mrqq_ctl_mtag_waddr
    mtag_raddr <= u_mrqq_ctl_mtag_raddr
    mrqq_rdata <= u_mrqq_buf_mrqq_rdata
    u_mtag_tag_byps_in <= lit(0, width: 1)
    makq_waddr <= u_makq_ctl_makq_waddr
    makq_raddr <= u_makq_ctl_makq_raddr
    ncio_mondo_agnt_id <= u_makq_ctl_ncio_mondo_agnt_id
    ncio_mondo_cpu_id <= u_makq_ctl_ncio_mondo_cpu_id
    ncio_makq_level <= u_makq_ctl_ncio_makq_level
    makq_rdata <= u_makq_buf_sun_do
    ncio_csr_err_intr_to <= u_mto_ncio_csr_err_intr_to
    u_mto_io_jbi_j_ad_ff <= io_jbi_j_ad_ff[40..36]
  end
end
