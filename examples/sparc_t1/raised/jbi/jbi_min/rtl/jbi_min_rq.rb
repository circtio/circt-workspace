# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_rq.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_rq.v:37 (fixed configuration)
class JbiMinRq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_rq"
  end

  output :rhq_full
  output :rdq_full
  output :min_csr_perf_blk_q, width: 4
  output :min_csr_err_l2_to
  output :jbi_sctag_req_vld
  output :jbi_sctag_req, width: 32
  output :jbi_scbuf_ecc, width: 7
  input :wrtrk_oldest_wri_tag, width: 8
  input :wrtrk_new_wri_tag, width: 8
  input :wdq_rq_tag_byps
  input :wdq_rhq_wdata, width: 64
  input :wdq_rhq_push
  input :wdq_rdq_wdata, width: 156
  input :wdq_rdq_push
  input :testmux_sel
  input :sctag_jbi_wib_dequeue
  input :sctag_jbi_iq_dequeue
  input :rst_tri_en
  input :rst_l
  input :mout_scb_jbus_wr_ack
  input :mout_scb_jbus_rd_ack
  input :hold
  input :csr_jbi_l2_timeout_timeval, width: 32
  input :csr_jbi_config2_max_wris, width: 2
  input :csr_jbi_config2_max_wr, width: 4
  input :csr_jbi_config2_max_rd, width: 2
  input :csr_16x65array_margin, width: 5
  input :cpu_tx_en
  input :cpu_rx_en
  input :cpu_rst_l
  input :cpu_clk
  input :clk
  input :arst_l

  wire :cpu_rx_en_ff
  wire :cpu_tx_en_ff
  wire :issue_rdq_pop
  wire :issue_rhq_pop
  wire :rdq_raddr, width: 4
  wire :rdq_rd_en
  wire :rdq_rdata, width: 156
  wire :rdq_waddr, width: 4
  wire :rdq_wr_en
  wire :rhq_csn_rd
  wire :rhq_csn_wr
  wire :rhq_drdy
  wire :rhq_raddr, width: 4
  wire :rhq_rdata, width: 64
  wire :rhq_rdata_rw
  wire :rhq_rdata_tag_byps
  wire :rhq_tag_raddr, width: 4
  wire :rhq_waddr, width: 4
  wire :u_issue_jbi_sctag_req, width: 32
  wire :u_issue_jbi_scbuf_ecc, width: 7
  wire :u_issue_biq_drdy
  wire :u_issue_biq_rdata_data, width: 64
  wire :u_issue_biq_rdata_ecc, width: 14
  wire :u_rhq_ctl_min_csr_perf_blk_q, width: 4
  wire :u_rhq_ctl_rhq_waddr, width: 4
  wire :u_rhq_ctl_rhq_raddr, width: 4
  wire :u_rhq_ctl_rhq_tag_raddr, width: 4
  wire :u_rhq_buf_rhq_rdata, width: 64
  wire :u_rdq_ctl_rdq_waddr, width: 4
  wire :u_rdq_ctl_rdq_raddr, width: 4
  wire :u_rdq_buf_rdq_rdata, width: 156

  instance :u_dff_cpu_rx_en_ff, DffNs, SIZE: 1
  port :cpu_rx_en => [:u_dff_cpu_rx_en_ff, :din]
  port :cpu_clk => [:u_dff_cpu_rx_en_ff, :clk]
  port [:u_dff_cpu_rx_en_ff, :q] => :cpu_rx_en_ff

  instance :u_dff_cpu_tx_en_ff, DffNs, SIZE: 1
  port :cpu_tx_en => [:u_dff_cpu_tx_en_ff, :din]
  port :cpu_clk => [:u_dff_cpu_tx_en_ff, :clk]
  port [:u_dff_cpu_tx_en_ff, :q] => :cpu_tx_en_ff

  instance :u_issue, JbiMinRqIssue
  port [:u_issue, :issue_rhq_pop] => :issue_rhq_pop
  port [:u_issue, :issue_rdq_pop] => :issue_rdq_pop
  port [:u_issue, :rhq_rdata_rw] => :rhq_rdata_rw
  port [:u_issue, :jbi_sctag_req_vld] => :jbi_sctag_req_vld
  port [:u_issue, :jbi_sctag_req] => :u_issue_jbi_sctag_req
  port [:u_issue, :jbi_scbuf_ecc] => :u_issue_jbi_scbuf_ecc
  port :clk => [:u_issue, :clk]
  port :rst_l => [:u_issue, :rst_l]
  port :cpu_clk => [:u_issue, :cpu_clk]
  port :cpu_rst_l => [:u_issue, :cpu_rst_l]
  port :cpu_rx_en_ff => [:u_issue, :cpu_rx_en]
  port :csr_jbi_config2_max_wris => [:u_issue, :csr_jbi_config2_max_wris]
  port :rhq_drdy => [:u_issue, :rhq_drdy]
  port :rhq_rdata => [:u_issue, :rhq_rdata]
  port :rdq_rdata => [:u_issue, :rdq_rdata]
  port :u_issue_biq_drdy => [:u_issue, :biq_drdy]
  port :u_issue_biq_rdata_data => [:u_issue, :biq_rdata_data]
  port :u_issue_biq_rdata_ecc => [:u_issue, :biq_rdata_ecc]
  port :sctag_jbi_iq_dequeue => [:u_issue, :sctag_jbi_iq_dequeue]
  port :sctag_jbi_wib_dequeue => [:u_issue, :sctag_jbi_wib_dequeue]

  instance :u_rhq_ctl, JbiMinRqRhqCtl
  port [:u_rhq_ctl, :min_csr_err_l2_to] => :min_csr_err_l2_to
  port [:u_rhq_ctl, :min_csr_perf_blk_q] => :u_rhq_ctl_min_csr_perf_blk_q
  port [:u_rhq_ctl, :rhq_full] => :rhq_full
  port [:u_rhq_ctl, :rhq_drdy] => :rhq_drdy
  port [:u_rhq_ctl, :rhq_csn_wr] => :rhq_csn_wr
  port [:u_rhq_ctl, :rhq_csn_rd] => :rhq_csn_rd
  port [:u_rhq_ctl, :rhq_waddr] => :u_rhq_ctl_rhq_waddr
  port [:u_rhq_ctl, :rhq_raddr] => :u_rhq_ctl_rhq_raddr
  port [:u_rhq_ctl, :rhq_tag_raddr] => :u_rhq_ctl_rhq_tag_raddr
  port :clk => [:u_rhq_ctl, :clk]
  port :rst_l => [:u_rhq_ctl, :rst_l]
  port :cpu_clk => [:u_rhq_ctl, :cpu_clk]
  port :cpu_rst_l => [:u_rhq_ctl, :cpu_rst_l]
  port :cpu_tx_en_ff => [:u_rhq_ctl, :cpu_tx_en]
  port :cpu_rx_en_ff => [:u_rhq_ctl, :cpu_rx_en]
  port :csr_jbi_l2_timeout_timeval => [:u_rhq_ctl, :csr_jbi_l2_timeout_timeval]
  port :csr_jbi_config2_max_rd => [:u_rhq_ctl, :csr_jbi_config2_max_rd]
  port :csr_jbi_config2_max_wr => [:u_rhq_ctl, :csr_jbi_config2_max_wr]
  port :wdq_rhq_push => [:u_rhq_ctl, :wdq_rhq_push]
  port :issue_rhq_pop => [:u_rhq_ctl, :issue_rhq_pop]
  port :rhq_rdata_rw => [:u_rhq_ctl, :rhq_rdata_rw]
  port :rhq_rdata_tag_byps => [:u_rhq_ctl, :rhq_rdata_tag_byps]
  port :mout_scb_jbus_rd_ack => [:u_rhq_ctl, :mout_scb_jbus_rd_ack]
  port :mout_scb_jbus_wr_ack => [:u_rhq_ctl, :mout_scb_jbus_wr_ack]

  instance :u_rhq_buf, JbiMinRqRhqBuf
  port [:u_rhq_buf, :rhq_rdata] => :u_rhq_buf_rhq_rdata
  port :clk => [:u_rhq_buf, :clk]
  port :cpu_clk => [:u_rhq_buf, :cpu_clk]
  port :hold => [:u_rhq_buf, :hold]
  port :csr_16x65array_margin => [:u_rhq_buf, :csr_16x65array_margin]
  port :testmux_sel => [:u_rhq_buf, :testmux_sel]
  port :rhq_csn_wr => [:u_rhq_buf, :rhq_csn_wr]
  port :rhq_csn_rd => [:u_rhq_buf, :rhq_csn_rd]
  port :rhq_waddr => [:u_rhq_buf, :rhq_waddr]
  port :rhq_raddr => [:u_rhq_buf, :rhq_raddr]
  port :wdq_rhq_wdata => [:u_rhq_buf, :wdq_rhq_wdata]

  instance :u_rhq_tag, JbiMinRqTag
  port [:u_rhq_tag, :c_tag_byps_out] => :rhq_rdata_tag_byps
  port :clk => [:u_rhq_tag, :clk]
  port :rst_l => [:u_rhq_tag, :rst_l]
  port :cpu_clk => [:u_rhq_tag, :cpu_clk]
  port :cpu_rst_l => [:u_rhq_tag, :cpu_rst_l]
  port :cpu_rx_en_ff => [:u_rhq_tag, :cpu_rx_en]
  port :wrtrk_oldest_wri_tag => [:u_rhq_tag, :wrtrk_oldest_wri_tag]
  port :rhq_tag_raddr => [:u_rhq_tag, :raddr]
  port :wdq_rq_tag_byps => [:u_rhq_tag, :tag_byps_in]
  port :wrtrk_new_wri_tag => [:u_rhq_tag, :tag_in]
  port :rhq_csn_wr => [:u_rhq_tag, :csn_wr]
  port :rhq_waddr => [:u_rhq_tag, :waddr]

  instance :u_rdq_ctl, JbiMinRqRdqCtl
  port [:u_rdq_ctl, :rdq_full] => :rdq_full
  port [:u_rdq_ctl, :rdq_wr_en] => :rdq_wr_en
  port [:u_rdq_ctl, :rdq_rd_en] => :rdq_rd_en
  port [:u_rdq_ctl, :rdq_waddr] => :u_rdq_ctl_rdq_waddr
  port [:u_rdq_ctl, :rdq_raddr] => :u_rdq_ctl_rdq_raddr
  port :clk => [:u_rdq_ctl, :clk]
  port :rst_l => [:u_rdq_ctl, :rst_l]
  port :cpu_clk => [:u_rdq_ctl, :cpu_clk]
  port :cpu_rst_l => [:u_rdq_ctl, :cpu_rst_l]
  port :cpu_tx_en_ff => [:u_rdq_ctl, :cpu_tx_en]
  port :cpu_rx_en_ff => [:u_rdq_ctl, :cpu_rx_en]
  port :wdq_rdq_push => [:u_rdq_ctl, :wdq_rdq_push]
  port :issue_rdq_pop => [:u_rdq_ctl, :issue_rdq_pop]

  instance :u_rdq_buf, JbiMinRqRdqBuf
  port [:u_rdq_buf, :rdq_rdata] => :u_rdq_buf_rdq_rdata
  port :clk => [:u_rdq_buf, :clk]
  port :cpu_clk => [:u_rdq_buf, :cpu_clk]
  port :arst_l => [:u_rdq_buf, :arst_l]
  port :hold => [:u_rdq_buf, :hold]
  port :rst_tri_en => [:u_rdq_buf, :rst_tri_en]
  port :rdq_wr_en => [:u_rdq_buf, :rdq_wr_en]
  port :rdq_rd_en => [:u_rdq_buf, :rdq_rd_en]
  port :rdq_waddr => [:u_rdq_buf, :rdq_waddr]
  port :rdq_raddr => [:u_rdq_buf, :rdq_raddr]
  port :wdq_rdq_wdata => [:u_rdq_buf, :wdq_rdq_wdata]

  behavior do
    jbi_sctag_req <= u_issue_jbi_sctag_req
    jbi_scbuf_ecc <= u_issue_jbi_scbuf_ecc
    u_issue_biq_drdy <= lit(0, width: 1)
    u_issue_biq_rdata_data <= lit(0, width: 64)
    u_issue_biq_rdata_ecc <= lit(0, width: 14)
    min_csr_perf_blk_q <= u_rhq_ctl_min_csr_perf_blk_q
    rhq_waddr <= u_rhq_ctl_rhq_waddr
    rhq_raddr <= u_rhq_ctl_rhq_raddr
    rhq_tag_raddr <= u_rhq_ctl_rhq_tag_raddr
    rhq_rdata <= u_rhq_buf_rhq_rdata
    rdq_waddr <= u_rdq_ctl_rdq_waddr
    rdq_raddr <= u_rdq_ctl_rdq_raddr
    rdq_rdata <= u_rdq_buf_rdq_rdata
  end
end
