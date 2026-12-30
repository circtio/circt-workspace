# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ssi.v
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

# design/sys/iop/jbi/jbi_ssi/rtl/jbi_ssi.v:38 (fixed configuration)
class JbiSsi < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ssi"
  end

  output :jbi_io_ssi_mosi
  output :jbi_io_ssi_sck
  output :jbi_iob_spi_vld
  output :jbi_iob_spi_data, width: 4
  output :jbi_iob_spi_stall
  input :clk
  input :rst_l
  input :arst_l
  input :ctu_jbi_ssiclk
  input :io_jbi_ssi_miso
  input :io_jbi_ext_int_l
  input :iob_jbi_spi_vld
  input :iob_jbi_spi_data, width: 4
  input :iob_jbi_spi_stall

  wire :sif_ucbif_busy
  wire :sif_ucbif_par_err
  wire :sif_ucbif_rdata, width: 64
  wire :sif_ucbif_rdata_vld
  wire :sif_ucbif_timeout
  wire :sif_ucbif_timeout_rw
  wire :ucb_ucbif_ack_busy
  wire :ucb_ucbif_addr_in, width: 40
  wire :ucb_ucbif_buf_id_in, width: 2
  wire :ucb_ucbif_data_in, width: 64
  wire :ucb_ucbif_ifill_req_vld
  wire :ucb_ucbif_int_busy
  wire :ucb_ucbif_rd_req_vld
  wire :ucb_ucbif_size_in, width: 3
  wire :ucb_ucbif_thr_id_in, width: 6
  wire :ucb_ucbif_wr_req_vld
  wire :ucbif_sif_addr, width: 28
  wire :ucbif_sif_rdata_accpt
  wire :ucbif_sif_rw
  wire :ucbif_sif_size, width: 2
  wire :ucbif_sif_timeout_accpt
  wire :ucbif_sif_timeval, width: 24
  wire :ucbif_sif_vld
  wire :ucbif_sif_wdata, width: 64
  wire :ucbif_ucb_buf_id_out, width: 2
  wire :ucbif_ucb_data128
  wire :ucbif_ucb_data_out, width: 64
  wire :ucbif_ucb_dev_id, width: 9
  wire :ucbif_ucb_ifill_ack_vld
  wire :ucbif_ucb_ifill_nack_vld
  wire :ucbif_ucb_int_type, width: 4
  wire :ucbif_ucb_int_vld
  wire :ucbif_ucb_rd_ack_vld
  wire :ucbif_ucb_rd_nack_vld
  wire :ucbif_ucb_req_acpted
  wire :ucbif_ucb_thr_id_out, width: 6
  wire :u_ucb_thr_id_in, width: 6
  wire :u_ucb_buf_id_in, width: 2
  wire :u_ucb_size_in, width: 3
  wire :u_ucb_addr_in, width: 40
  wire :u_ucb_data_in, width: 64
  wire :u_ucb_ucb_iob_data, width: 4
  wire :u_ucb_int_thr_id, width: 6
  wire :u_ucb_int_stat, width: 32
  wire :u_ucb_int_vec, width: 6
  wire :u_ucbif_ucbif_ucb_thr_id_out, width: 6
  wire :u_ucbif_ucbif_ucb_buf_id_out, width: 2
  wire :u_ucbif_ucbif_ucb_data_out, width: 64
  wire :u_ucbif_ucbif_ucb_int_type, width: 4
  wire :u_ucbif_ucbif_ucb_dev_id, width: 9
  wire :u_ucbif_ucbif_sif_size, width: 2
  wire :u_ucbif_ucbif_sif_addr, width: 28
  wire :u_ucbif_ucbif_sif_wdata, width: 64
  wire :u_ucbif_ucbif_sif_timeval, width: 24
  wire :u_sif_sif_ucbif_rdata, width: 64

  instance :u_ucb, UcbFlowSpi
  port [:u_ucb, :ucb_iob_stall] => :jbi_iob_spi_stall
  port [:u_ucb, :rd_req_vld] => :ucb_ucbif_rd_req_vld
  port [:u_ucb, :wr_req_vld] => :ucb_ucbif_wr_req_vld
  port [:u_ucb, :ifill_req_vld] => :ucb_ucbif_ifill_req_vld
  port [:u_ucb, :thr_id_in] => :u_ucb_thr_id_in
  port [:u_ucb, :buf_id_in] => :u_ucb_buf_id_in
  port [:u_ucb, :size_in] => :u_ucb_size_in
  port [:u_ucb, :addr_in] => :u_ucb_addr_in
  port [:u_ucb, :data_in] => :u_ucb_data_in
  port [:u_ucb, :ack_busy] => :ucb_ucbif_ack_busy
  port [:u_ucb, :int_busy] => :ucb_ucbif_int_busy
  port [:u_ucb, :ucb_iob_vld] => :jbi_iob_spi_vld
  port [:u_ucb, :ucb_iob_data] => :u_ucb_ucb_iob_data
  port :clk => [:u_ucb, :clk]
  port :rst_l => [:u_ucb, :rst_l]
  port :iob_jbi_spi_vld => [:u_ucb, :iob_ucb_vld]
  port :iob_jbi_spi_data => [:u_ucb, :iob_ucb_data]
  port :ucbif_ucb_req_acpted => [:u_ucb, :req_acpted]
  port :ucbif_ucb_rd_ack_vld => [:u_ucb, :rd_ack_vld]
  port :ucbif_ucb_rd_nack_vld => [:u_ucb, :rd_nack_vld]
  port :ucbif_ucb_ifill_ack_vld => [:u_ucb, :ifill_ack_vld]
  port :ucbif_ucb_ifill_nack_vld => [:u_ucb, :ifill_nack_vld]
  port :ucbif_ucb_thr_id_out => [:u_ucb, :thr_id_out]
  port :ucbif_ucb_buf_id_out => [:u_ucb, :buf_id_out]
  port :ucbif_ucb_data128 => [:u_ucb, :data128]
  port :ucbif_ucb_data_out => [:u_ucb, :data_out]
  port :ucbif_ucb_int_vld => [:u_ucb, :int_vld]
  port :ucbif_ucb_int_type => [:u_ucb, :int_typ]
  port :u_ucb_int_thr_id => [:u_ucb, :int_thr_id]
  port :ucbif_ucb_dev_id => [:u_ucb, :dev_id]
  port :u_ucb_int_stat => [:u_ucb, :int_stat]
  port :u_ucb_int_vec => [:u_ucb, :int_vec]
  port :iob_jbi_spi_stall => [:u_ucb, :iob_ucb_stall]

  instance :u_ucbif, JbiSsiUcbif
  port [:u_ucbif, :ucbif_ucb_req_acpted] => :ucbif_ucb_req_acpted
  port [:u_ucbif, :ucbif_ucb_rd_ack_vld] => :ucbif_ucb_rd_ack_vld
  port [:u_ucbif, :ucbif_ucb_rd_nack_vld] => :ucbif_ucb_rd_nack_vld
  port [:u_ucbif, :ucbif_ucb_ifill_ack_vld] => :ucbif_ucb_ifill_ack_vld
  port [:u_ucbif, :ucbif_ucb_ifill_nack_vld] => :ucbif_ucb_ifill_nack_vld
  port [:u_ucbif, :ucbif_ucb_thr_id_out] => :u_ucbif_ucbif_ucb_thr_id_out
  port [:u_ucbif, :ucbif_ucb_buf_id_out] => :u_ucbif_ucbif_ucb_buf_id_out
  port [:u_ucbif, :ucbif_ucb_data128] => :ucbif_ucb_data128
  port [:u_ucbif, :ucbif_ucb_data_out] => :u_ucbif_ucbif_ucb_data_out
  port [:u_ucbif, :ucbif_ucb_int_vld] => :ucbif_ucb_int_vld
  port [:u_ucbif, :ucbif_ucb_int_type] => :u_ucbif_ucbif_ucb_int_type
  port [:u_ucbif, :ucbif_ucb_dev_id] => :u_ucbif_ucbif_ucb_dev_id
  port [:u_ucbif, :ucbif_sif_vld] => :ucbif_sif_vld
  port [:u_ucbif, :ucbif_sif_rw] => :ucbif_sif_rw
  port [:u_ucbif, :ucbif_sif_size] => :u_ucbif_ucbif_sif_size
  port [:u_ucbif, :ucbif_sif_addr] => :u_ucbif_ucbif_sif_addr
  port [:u_ucbif, :ucbif_sif_wdata] => :u_ucbif_ucbif_sif_wdata
  port [:u_ucbif, :ucbif_sif_rdata_accpt] => :ucbif_sif_rdata_accpt
  port [:u_ucbif, :ucbif_sif_timeout_accpt] => :ucbif_sif_timeout_accpt
  port [:u_ucbif, :ucbif_sif_timeval] => :u_ucbif_ucbif_sif_timeval
  port :clk => [:u_ucbif, :clk]
  port :rst_l => [:u_ucbif, :rst_l]
  port :io_jbi_ext_int_l => [:u_ucbif, :io_jbi_ext_int_l]
  port :ucb_ucbif_rd_req_vld => [:u_ucbif, :ucb_ucbif_rd_req_vld]
  port :ucb_ucbif_ifill_req_vld => [:u_ucbif, :ucb_ucbif_ifill_req_vld]
  port :ucb_ucbif_wr_req_vld => [:u_ucbif, :ucb_ucbif_wr_req_vld]
  port :ucb_ucbif_thr_id_in => [:u_ucbif, :ucb_ucbif_thr_id_in]
  port :ucb_ucbif_buf_id_in => [:u_ucbif, :ucb_ucbif_buf_id_in]
  port :ucb_ucbif_size_in => [:u_ucbif, :ucb_ucbif_size_in]
  port :ucb_ucbif_addr_in => [:u_ucbif, :ucb_ucbif_addr_in]
  port :ucb_ucbif_data_in => [:u_ucbif, :ucb_ucbif_data_in]
  port :ucb_ucbif_ack_busy => [:u_ucbif, :ucb_ucbif_ack_busy]
  port :ucb_ucbif_int_busy => [:u_ucbif, :ucb_ucbif_int_busy]
  port :sif_ucbif_busy => [:u_ucbif, :sif_ucbif_busy]
  port :sif_ucbif_rdata => [:u_ucbif, :sif_ucbif_rdata]
  port :sif_ucbif_rdata_vld => [:u_ucbif, :sif_ucbif_rdata_vld]
  port :sif_ucbif_timeout => [:u_ucbif, :sif_ucbif_timeout]
  port :sif_ucbif_timeout_rw => [:u_ucbif, :sif_ucbif_timeout_rw]
  port :sif_ucbif_par_err => [:u_ucbif, :sif_ucbif_par_err]

  instance :u_sif, JbiSsiSif
  port [:u_sif, :sif_ucbif_timeout] => :sif_ucbif_timeout
  port [:u_sif, :sif_ucbif_timeout_rw] => :sif_ucbif_timeout_rw
  port [:u_sif, :sif_ucbif_par_err] => :sif_ucbif_par_err
  port [:u_sif, :sif_ucbif_busy] => :sif_ucbif_busy
  port [:u_sif, :sif_ucbif_rdata] => :u_sif_sif_ucbif_rdata
  port [:u_sif, :sif_ucbif_rdata_vld] => :sif_ucbif_rdata_vld
  port [:u_sif, :jbi_io_ssi_mosi] => :jbi_io_ssi_mosi
  port [:u_sif, :jbi_io_ssi_sck] => :jbi_io_ssi_sck
  port :clk => [:u_sif, :clk]
  port :rst_l => [:u_sif, :rst_l]
  port :arst_l => [:u_sif, :arst_l]
  port :ctu_jbi_ssiclk => [:u_sif, :ctu_jbi_ssiclk]
  port :ucbif_sif_timeval => [:u_sif, :ucbif_sif_timeval]
  port :ucbif_sif_timeout_accpt => [:u_sif, :ucbif_sif_timeout_accpt]
  port :ucbif_sif_vld => [:u_sif, :ucbif_sif_vld]
  port :ucbif_sif_rw => [:u_sif, :ucbif_sif_rw]
  port :ucbif_sif_size => [:u_sif, :ucbif_sif_size]
  port :ucbif_sif_addr => [:u_sif, :ucbif_sif_addr]
  port :ucbif_sif_wdata => [:u_sif, :ucbif_sif_wdata]
  port :ucbif_sif_rdata_accpt => [:u_sif, :ucbif_sif_rdata_accpt]
  port :io_jbi_ssi_miso => [:u_sif, :io_jbi_ssi_miso]

  behavior do
    ucb_ucbif_thr_id_in <= u_ucb_thr_id_in
    ucb_ucbif_buf_id_in <= u_ucb_buf_id_in
    ucb_ucbif_size_in <= u_ucb_size_in
    ucb_ucbif_addr_in <= u_ucb_addr_in
    ucb_ucbif_data_in <= u_ucb_data_in
    jbi_iob_spi_data <= u_ucb_ucb_iob_data
    u_ucb_int_thr_id <= lit(0, width: 6)
    u_ucb_int_stat <= lit(0, width: 32)
    u_ucb_int_vec <= lit(0, width: 6)
    ucbif_ucb_thr_id_out <= u_ucbif_ucbif_ucb_thr_id_out
    ucbif_ucb_buf_id_out <= u_ucbif_ucbif_ucb_buf_id_out
    ucbif_ucb_data_out <= u_ucbif_ucbif_ucb_data_out
    ucbif_ucb_int_type <= u_ucbif_ucbif_ucb_int_type
    ucbif_ucb_dev_id <= u_ucbif_ucbif_ucb_dev_id
    ucbif_sif_size <= u_ucbif_ucbif_sif_size
    ucbif_sif_addr <= u_ucbif_ucbif_sif_addr
    ucbif_sif_wdata <= u_ucbif_ucbif_sif_wdata
    ucbif_sif_timeval <= u_ucbif_ucbif_sif_timeval
    sif_ucbif_rdata <= u_sif_sif_ucbif_rdata
  end
end
