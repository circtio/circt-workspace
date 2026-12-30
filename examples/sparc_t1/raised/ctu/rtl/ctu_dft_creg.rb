# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_dft_creg.v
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

# design/sys/iop/ctu/rtl/ctu_dft_creg.v:27 (fixed configuration)
class CtuDftCreg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_dft_creg"
  end

  output :creg_jtag_scratch_data, width: 64
  output :creg_jtag_rdrtrn_data, width: 64
  output :creg_jtag_rdrtrn_vld
  output :tap_iob_stall
  output :tap_iob_vld
  output :tap_iob_data, width: 8
  output :rt_ack
  output :rt_data_out, width: 32
  input :io_tck
  input :jbus_clk
  input :jbus_rst_l
  input :io_pwron_rst_l
  input :test_mode_pin
  input :bist_mode_pin
  input :start_clk_jl
  input :jtag_creg_addr, width: 40
  input :jtag_creg_data, width: 64
  input :jtag_creg_rd_en
  input :jtag_creg_wr_en
  input :jtag_creg_addr_en
  input :jtag_creg_data_en
  input :jtag_creg_rdrtrn_complete
  input :iob_tap_vld
  input :iob_tap_data, width: 8
  input :iob_tap_stall
  input :rt_valid
  input :rt_addr_data
  input :rt_read_write
  input :rt_high_low
  input :rt_data_in, width: 32
  input :bist_jtag_result, width: 24

  wire :jtag_creg_rd_en_sync
  wire :jtag_creg_wr_en_sync
  wire :jtag_creg_addr_en_sync
  wire :jtag_creg_data_en_sync
  wire :jtag_creg_addr_sync, width: 40
  wire :jtag_creg_data_sync, width: 64
  wire :jtag_creg_rdrtrn_complete_sync
  wire :jtag_addr_reg, width: 40
  wire :jtag_data_reg, width: 64
  wire :scratch_reg, width: 64
  wire :rdrtrn_reg, width: 64
  wire :rdrtrn_reg_vld
  wire :rt_addr_high, width: 8
  wire :rt_addr_low, width: 32
  wire :rt_data_high, width: 32
  wire :rt_data_low, width: 32
  wire :ramtest_addr_high, width: 8
  wire :ramtest_addr_low, width: 32
  wire :ramtest_data_high, width: 32
  wire :ramtest_data_low, width: 32
  wire :ramtest_rw
  wire :ramtest_rdrtrn, width: 64
  wire :ramtest_req
  wire :ramtest_rd_pend
  wire :jtag_rd_req
  wire :jtag_wr_req
  wire :jtag_rd_pend
  wire :csr_ack_req
  wire :csr_buf_id, width: 2
  wire :csr_thr_id, width: 6
  wire :next_jtag_addr_reg, width: 40
  wire :next_jtag_data_reg, width: 64
  wire :next_scratch_reg, width: 64
  wire :next_rdrtrn_reg, width: 64
  wire :next_rdrtrn_reg_vld
  wire :next_rt_addr_high, width: 8
  wire :next_rt_addr_low, width: 32
  wire :next_rt_data_high, width: 32
  wire :next_rt_data_low, width: 32
  wire :next_ramtest_addr_high, width: 8
  wire :next_ramtest_addr_low, width: 32
  wire :next_ramtest_data_high, width: 32
  wire :next_ramtest_data_low, width: 32
  wire :next_ramtest_rw
  wire :next_ramtest_rdrtrn, width: 64
  wire :next_ramtest_req
  wire :next_ramtest_rd_pend
  wire :next_jtag_rd_req
  wire :next_jtag_wr_req
  wire :next_jtag_rd_pend
  wire :next_csr_ack_req
  wire :next_csr_buf_id, width: 2
  wire :next_csr_thr_id, width: 6
  wire :next_rt_ack
  wire :jtag_addr_reg_en
  wire :jtag_data_reg_en
  wire :scratch_reg_en
  wire :rdrtrn_reg_en
  wire :rt_addr_high_en
  wire :rt_addr_low_en
  wire :rt_data_high_en
  wire :rt_data_low_en
  wire :ramtest_addr_high_en
  wire :ramtest_addr_low_en
  wire :ramtest_data_high_en
  wire :ramtest_data_low_en
  wire :ramtest_rw_en
  wire :ramtest_rdrtrn_en
  wire :csr_buf_id_en
  wire :csr_thr_id_en
  wire :scratch_reg_sync, width: 64
  wire :rdrtrn_reg_sync, width: 64
  wire :rdrtrn_reg_vld_sync
  wire :jtag_creg_wr_en_sync_d1
  wire :jtag_creg_rd_en_sync_d1
  wire :ucbout_write_pulse
  wire :ucbout_read_pulse
  wire :ucbout_ack_pulse
  wire :ucbout_data, width: 64
  wire :ucbout_addr, width: 40
  wire :ucbout_size, width: 3
  wire :ucbout_buf_id, width: 2
  wire :ucbout_thr_id, width: 6
  wire :ucbout_request_code, width: 4
  wire :ucbout_vec, width: 16
  wire :ucbout_buf, width: 128
  wire :ucbout_outdata_busy
  wire :ucbout_outdata_wr
  wire :ucbin_buf, width: 128
  wire :ucbin_buf_vld
  wire :ucbin_request, width: 4
  wire :ucbin_data, width: 64
  wire :ucbin_rdrtrn_req
  wire :ucbin_write_req
  wire :ucbin_read_req
  wire :rt_valid_sync
  wire :rt_valid_sync_d1
  wire :rt_valid_negedge
  wire :req_acpt
  wire :ack_acpt
  wire :ramtest_rd_pend_sync
  wire :ramtest_rd_pend_sync_d1
  wire :ramtest_rd_pend_sync_negedge
  wire :ramtest_rdrtrn_sync, width: 64
  wire :rt_read_write_d1
  wire :rt_read_write_negedge
  wire :start_clk_jl_sync

  instance :u_ucb_out, UcbBusOut
  port [:u_ucb_out, :vld] => :tap_iob_vld
  port [:u_ucb_out, :data] => :tap_iob_data
  port [:u_ucb_out, :outdata_buf_busy] => :ucbout_outdata_busy
  port :jbus_clk => [:u_ucb_out, :clk]
  port :jbus_rst_l => [:u_ucb_out, :rst_l]
  port :iob_tap_stall => [:u_ucb_out, :stall]
  port :ucbout_buf => [:u_ucb_out, :outdata_buf_in]
  port :ucbout_vec => [:u_ucb_out, :outdata_vec_in]
  port :ucbout_outdata_wr => [:u_ucb_out, :outdata_buf_wr]

  instance :u_ucb_in, UcbBusIn
  port [:u_ucb_in, :stall] => :tap_iob_stall
  port [:u_ucb_in, :indata_buf_vld] => :ucbin_buf_vld
  port [:u_ucb_in, :indata_buf] => :ucbin_buf
  port :jbus_rst_l => [:u_ucb_in, :rst_l]
  port :jbus_clk => [:u_ucb_in, :clk]
  port :iob_tap_vld => [:u_ucb_in, :vld]
  port :iob_tap_data => [:u_ucb_in, :data]
  port :csr_ack_req => [:u_ucb_in, :stall_a1]

  instance :u_jtag_creg_rd_en_sync, CtuSynchronizer177
  port [:u_jtag_creg_rd_en_sync, :syncdata] => :jtag_creg_rd_en_sync
  port :jbus_clk => [:u_jtag_creg_rd_en_sync, :clk]
  port :jtag_creg_rd_en => [:u_jtag_creg_rd_en_sync, :presyncdata]

  instance :u_jtag_creg_wr_en_sync, CtuSynchronizer177
  port [:u_jtag_creg_wr_en_sync, :syncdata] => :jtag_creg_wr_en_sync
  port :jbus_clk => [:u_jtag_creg_wr_en_sync, :clk]
  port :jtag_creg_wr_en => [:u_jtag_creg_wr_en_sync, :presyncdata]

  instance :u_jtag_creg_addr_en_sync, CtuSynchronizer177
  port [:u_jtag_creg_addr_en_sync, :syncdata] => :jtag_creg_addr_en_sync
  port :jbus_clk => [:u_jtag_creg_addr_en_sync, :clk]
  port :jtag_creg_addr_en => [:u_jtag_creg_addr_en_sync, :presyncdata]

  instance :u_jtag_creg_data_en_sync, CtuSynchronizer177
  port [:u_jtag_creg_data_en_sync, :syncdata] => :jtag_creg_data_en_sync
  port :jbus_clk => [:u_jtag_creg_data_en_sync, :clk]
  port :jtag_creg_data_en => [:u_jtag_creg_data_en_sync, :presyncdata]

  instance :u_jtag_creg_addr_sync, CtuSynchronizer211
  port [:u_jtag_creg_addr_sync, :syncdata] => :jtag_creg_addr_sync
  port :jbus_clk => [:u_jtag_creg_addr_sync, :clk]
  port :jtag_creg_addr => [:u_jtag_creg_addr_sync, :presyncdata]

  instance :u_jtag_creg_data_sync, CtuSynchronizer212
  port [:u_jtag_creg_data_sync, :syncdata] => :jtag_creg_data_sync
  port :jbus_clk => [:u_jtag_creg_data_sync, :clk]
  port :jtag_creg_data => [:u_jtag_creg_data_sync, :presyncdata]

  instance :u_sync_jtag_creg_rdrtrn_complete, CtuSynchronizer177
  port [:u_sync_jtag_creg_rdrtrn_complete, :syncdata] => :jtag_creg_rdrtrn_complete_sync
  port :jbus_clk => [:u_sync_jtag_creg_rdrtrn_complete, :clk]
  port :jtag_creg_rdrtrn_complete => [:u_sync_jtag_creg_rdrtrn_complete, :presyncdata]

  instance :u_sync_rt_valid, CtuSynchronizer177
  port [:u_sync_rt_valid, :syncdata] => :rt_valid_sync
  port :jbus_clk => [:u_sync_rt_valid, :clk]
  port :rt_valid => [:u_sync_rt_valid, :presyncdata]

  instance :u_sync_rdrtrn_reg, CtuSynchronizer212
  port [:u_sync_rdrtrn_reg, :syncdata] => :rdrtrn_reg_sync
  port :io_tck => [:u_sync_rdrtrn_reg, :clk]
  port :rdrtrn_reg => [:u_sync_rdrtrn_reg, :presyncdata]

  instance :u_sync_scratch_reg, CtuSynchronizer212
  port [:u_sync_scratch_reg, :syncdata] => :scratch_reg_sync
  port :io_tck => [:u_sync_scratch_reg, :clk]
  port :scratch_reg => [:u_sync_scratch_reg, :presyncdata]

  instance :u_sync_rdrtrn_reg_vld, CtuSynchronizer177
  port [:u_sync_rdrtrn_reg_vld, :syncdata] => :rdrtrn_reg_vld_sync
  port :io_tck => [:u_sync_rdrtrn_reg_vld, :clk]
  port :rdrtrn_reg_vld => [:u_sync_rdrtrn_reg_vld, :presyncdata]

  instance :u_sync_ramtest_rd_pend, CtuSynchronizer177
  port [:u_sync_ramtest_rd_pend, :syncdata] => :ramtest_rd_pend_sync
  port :io_tck => [:u_sync_ramtest_rd_pend, :clk]
  port :ramtest_rd_pend => [:u_sync_ramtest_rd_pend, :presyncdata]

  instance :u_sync_ramtest_rdrtrn, CtuSynchronizer212
  port [:u_sync_ramtest_rdrtrn, :syncdata] => :ramtest_rdrtrn_sync
  port :io_tck => [:u_sync_ramtest_rdrtrn, :clk]
  port :ramtest_rdrtrn => [:u_sync_ramtest_rdrtrn, :presyncdata]

  instance :u_sync_start_clk_jl, CtuSynchronizer177
  port [:u_sync_start_clk_jl, :syncdata] => :start_clk_jl_sync
  port :io_tck => [:u_sync_start_clk_jl, :clk]
  port :start_clk_jl => [:u_sync_start_clk_jl, :presyncdata]

  instance :u_dffrl_async_rt_addr_high, DffrlAsyncNs181, SIZE: 8
  port :next_rt_addr_high => [:u_dffrl_async_rt_addr_high, :din]
  port :io_tck => [:u_dffrl_async_rt_addr_high, :clk]
  port :io_pwron_rst_l => [:u_dffrl_async_rt_addr_high, :rst_l]
  port [:u_dffrl_async_rt_addr_high, :q] => :rt_addr_high

  instance :u_dffrl_async_rt_addr_low, DffrlAsyncNs213, SIZE: 32
  port :next_rt_addr_low => [:u_dffrl_async_rt_addr_low, :din]
  port :io_tck => [:u_dffrl_async_rt_addr_low, :clk]
  port :io_pwron_rst_l => [:u_dffrl_async_rt_addr_low, :rst_l]
  port [:u_dffrl_async_rt_addr_low, :q] => :rt_addr_low

  instance :u_dffrl_async_rt_data_high, DffrlAsyncNs213, SIZE: 32
  port :next_rt_data_high => [:u_dffrl_async_rt_data_high, :din]
  port :io_tck => [:u_dffrl_async_rt_data_high, :clk]
  port :io_pwron_rst_l => [:u_dffrl_async_rt_data_high, :rst_l]
  port [:u_dffrl_async_rt_data_high, :q] => :rt_data_high

  instance :u_dffrl_async_rt_data_low, DffrlAsyncNs213, SIZE: 32
  port :next_rt_data_low => [:u_dffrl_async_rt_data_low, :din]
  port :io_tck => [:u_dffrl_async_rt_data_low, :clk]
  port :io_pwron_rst_l => [:u_dffrl_async_rt_data_low, :rst_l]
  port [:u_dffrl_async_rt_data_low, :q] => :rt_data_low

  instance :u_dffrl_async_rt_ack, DffrlAsyncNs, SIZE: 1
  port :next_rt_ack => [:u_dffrl_async_rt_ack, :din]
  port :io_tck => [:u_dffrl_async_rt_ack, :clk]
  port :io_pwron_rst_l => [:u_dffrl_async_rt_ack, :rst_l]
  port [:u_dffrl_async_rt_ack, :q] => :rt_ack

  instance :u_dff_jtag_creg_wr_en_sync_d1, DffNs, SIZE: 1
  port :jtag_creg_wr_en_sync => [:u_dff_jtag_creg_wr_en_sync_d1, :din]
  port :jbus_clk => [:u_dff_jtag_creg_wr_en_sync_d1, :clk]
  port [:u_dff_jtag_creg_wr_en_sync_d1, :q] => :jtag_creg_wr_en_sync_d1

  instance :u_dff_jtag_creg_rd_en_sync_d1, DffNs, SIZE: 1
  port :jtag_creg_rd_en_sync => [:u_dff_jtag_creg_rd_en_sync_d1, :din]
  port :jbus_clk => [:u_dff_jtag_creg_rd_en_sync_d1, :clk]
  port [:u_dff_jtag_creg_rd_en_sync_d1, :q] => :jtag_creg_rd_en_sync_d1

  instance :u_dff_rt_valid_sync_d1, DffNs, SIZE: 1
  port :rt_valid_sync => [:u_dff_rt_valid_sync_d1, :din]
  port :jbus_clk => [:u_dff_rt_valid_sync_d1, :clk]
  port [:u_dff_rt_valid_sync_d1, :q] => :rt_valid_sync_d1

  instance :u_dff_ramtest_rd_pend_sync_d1, DffNs, SIZE: 1
  port :ramtest_rd_pend_sync => [:u_dff_ramtest_rd_pend_sync_d1, :din]
  port :io_tck => [:u_dff_ramtest_rd_pend_sync_d1, :clk]
  port [:u_dff_ramtest_rd_pend_sync_d1, :q] => :ramtest_rd_pend_sync_d1

  instance :u_dff_rt_read_write_d1, DffNs, SIZE: 1
  port :rt_read_write => [:u_dff_rt_read_write_d1, :din]
  port :io_tck => [:u_dff_rt_read_write_d1, :clk]
  port [:u_dff_rt_read_write_d1, :q] => :rt_read_write_d1

  instance :u_dffrl_rdrtrn_reg_vld, DffrlNs20, SIZE: 1
  port :next_rdrtrn_reg_vld => [:u_dffrl_rdrtrn_reg_vld, :din]
  port :jbus_clk => [:u_dffrl_rdrtrn_reg_vld, :clk]
  port :jbus_rst_l => [:u_dffrl_rdrtrn_reg_vld, :rst_l]
  port [:u_dffrl_rdrtrn_reg_vld, :q] => :rdrtrn_reg_vld

  instance :u_dffrl_ramtest_req, DffrlNs20, SIZE: 1
  port :next_ramtest_req => [:u_dffrl_ramtest_req, :din]
  port :jbus_clk => [:u_dffrl_ramtest_req, :clk]
  port :jbus_rst_l => [:u_dffrl_ramtest_req, :rst_l]
  port [:u_dffrl_ramtest_req, :q] => :ramtest_req

  instance :u_dffrl_ramtest_rd_pend, DffrlNs20, SIZE: 1
  port :next_ramtest_rd_pend => [:u_dffrl_ramtest_rd_pend, :din]
  port :jbus_clk => [:u_dffrl_ramtest_rd_pend, :clk]
  port :jbus_rst_l => [:u_dffrl_ramtest_rd_pend, :rst_l]
  port [:u_dffrl_ramtest_rd_pend, :q] => :ramtest_rd_pend

  instance :u_dffrl_jtag_rd_req, DffrlNs20, SIZE: 1
  port :next_jtag_rd_req => [:u_dffrl_jtag_rd_req, :din]
  port :jbus_clk => [:u_dffrl_jtag_rd_req, :clk]
  port :jbus_rst_l => [:u_dffrl_jtag_rd_req, :rst_l]
  port [:u_dffrl_jtag_rd_req, :q] => :jtag_rd_req

  instance :u_dffrl_jtag_wr_req, DffrlNs20, SIZE: 1
  port :next_jtag_wr_req => [:u_dffrl_jtag_wr_req, :din]
  port :jbus_clk => [:u_dffrl_jtag_wr_req, :clk]
  port :jbus_rst_l => [:u_dffrl_jtag_wr_req, :rst_l]
  port [:u_dffrl_jtag_wr_req, :q] => :jtag_wr_req

  instance :u_dffrl_jtag_rd_pend, DffrlNs20, SIZE: 1
  port :next_jtag_rd_pend => [:u_dffrl_jtag_rd_pend, :din]
  port :jbus_clk => [:u_dffrl_jtag_rd_pend, :clk]
  port :jbus_rst_l => [:u_dffrl_jtag_rd_pend, :rst_l]
  port [:u_dffrl_jtag_rd_pend, :q] => :jtag_rd_pend

  instance :u_dffrl_csr_ack_req, DffrlNs20, SIZE: 1
  port :next_csr_ack_req => [:u_dffrl_csr_ack_req, :din]
  port :jbus_clk => [:u_dffrl_csr_ack_req, :clk]
  port :jbus_rst_l => [:u_dffrl_csr_ack_req, :rst_l]
  port [:u_dffrl_csr_ack_req, :q] => :csr_ack_req

  instance :u_dffrle_jtag_addr_reg, DffrleNs214, SIZE: 40
  port :next_jtag_addr_reg => [:u_dffrle_jtag_addr_reg, :din]
  port :jbus_rst_l => [:u_dffrle_jtag_addr_reg, :rst_l]
  port :jtag_addr_reg_en => [:u_dffrle_jtag_addr_reg, :en]
  port :jbus_clk => [:u_dffrle_jtag_addr_reg, :clk]
  port [:u_dffrle_jtag_addr_reg, :q] => :jtag_addr_reg

  instance :u_dffrle_jtag_data_reg, DffrleNs194, SIZE: 64
  port :next_jtag_data_reg => [:u_dffrle_jtag_data_reg, :din]
  port :jbus_rst_l => [:u_dffrle_jtag_data_reg, :rst_l]
  port :jtag_data_reg_en => [:u_dffrle_jtag_data_reg, :en]
  port :jbus_clk => [:u_dffrle_jtag_data_reg, :clk]
  port [:u_dffrle_jtag_data_reg, :q] => :jtag_data_reg

  instance :u_dffrle_scratch_reg, DffrleNs194, SIZE: 64
  port :next_scratch_reg => [:u_dffrle_scratch_reg, :din]
  port :jbus_rst_l => [:u_dffrle_scratch_reg, :rst_l]
  port :scratch_reg_en => [:u_dffrle_scratch_reg, :en]
  port :jbus_clk => [:u_dffrle_scratch_reg, :clk]
  port [:u_dffrle_scratch_reg, :q] => :scratch_reg

  instance :u_dffrle_rdrtrn_reg, DffrleNs194, SIZE: 64
  port :next_rdrtrn_reg => [:u_dffrle_rdrtrn_reg, :din]
  port :jbus_rst_l => [:u_dffrle_rdrtrn_reg, :rst_l]
  port :rdrtrn_reg_en => [:u_dffrle_rdrtrn_reg, :en]
  port :jbus_clk => [:u_dffrle_rdrtrn_reg, :clk]
  port [:u_dffrle_rdrtrn_reg, :q] => :rdrtrn_reg

  instance :u_dffrle_ramtest_addr_high, DffrleNs215, SIZE: 8
  port :next_ramtest_addr_high => [:u_dffrle_ramtest_addr_high, :din]
  port :jbus_rst_l => [:u_dffrle_ramtest_addr_high, :rst_l]
  port :ramtest_addr_high_en => [:u_dffrle_ramtest_addr_high, :en]
  port :jbus_clk => [:u_dffrle_ramtest_addr_high, :clk]
  port [:u_dffrle_ramtest_addr_high, :q] => :ramtest_addr_high

  instance :u_dffrle_ramtest_addr_low, DffrleNs, SIZE: 32
  port :next_ramtest_addr_low => [:u_dffrle_ramtest_addr_low, :din]
  port :jbus_rst_l => [:u_dffrle_ramtest_addr_low, :rst_l]
  port :ramtest_addr_low_en => [:u_dffrle_ramtest_addr_low, :en]
  port :jbus_clk => [:u_dffrle_ramtest_addr_low, :clk]
  port [:u_dffrle_ramtest_addr_low, :q] => :ramtest_addr_low

  instance :u_dffrle_ramtest_data_high, DffrleNs, SIZE: 32
  port :next_ramtest_data_high => [:u_dffrle_ramtest_data_high, :din]
  port :jbus_rst_l => [:u_dffrle_ramtest_data_high, :rst_l]
  port :ramtest_data_high_en => [:u_dffrle_ramtest_data_high, :en]
  port :jbus_clk => [:u_dffrle_ramtest_data_high, :clk]
  port [:u_dffrle_ramtest_data_high, :q] => :ramtest_data_high

  instance :u_dffrle_ramtest_data_low, DffrleNs, SIZE: 32
  port :next_ramtest_data_low => [:u_dffrle_ramtest_data_low, :din]
  port :jbus_rst_l => [:u_dffrle_ramtest_data_low, :rst_l]
  port :ramtest_data_low_en => [:u_dffrle_ramtest_data_low, :en]
  port :jbus_clk => [:u_dffrle_ramtest_data_low, :clk]
  port [:u_dffrle_ramtest_data_low, :q] => :ramtest_data_low

  instance :u_dffrle_ramtest_rw, DffrleNs28, SIZE: 1
  port :next_ramtest_rw => [:u_dffrle_ramtest_rw, :din]
  port :jbus_rst_l => [:u_dffrle_ramtest_rw, :rst_l]
  port :ramtest_rw_en => [:u_dffrle_ramtest_rw, :en]
  port :jbus_clk => [:u_dffrle_ramtest_rw, :clk]
  port [:u_dffrle_ramtest_rw, :q] => :ramtest_rw

  instance :u_dffrle_ramtest_rdrtrn, DffrleNs194, SIZE: 64
  port :next_ramtest_rdrtrn => [:u_dffrle_ramtest_rdrtrn, :din]
  port :jbus_rst_l => [:u_dffrle_ramtest_rdrtrn, :rst_l]
  port :ramtest_rdrtrn_en => [:u_dffrle_ramtest_rdrtrn, :en]
  port :jbus_clk => [:u_dffrle_ramtest_rdrtrn, :clk]
  port [:u_dffrle_ramtest_rdrtrn, :q] => :ramtest_rdrtrn

  instance :u_dffrle_csr_buf_id, DffrleNs34, SIZE: 2
  port :next_csr_buf_id => [:u_dffrle_csr_buf_id, :din]
  port :jbus_rst_l => [:u_dffrle_csr_buf_id, :rst_l]
  port :csr_buf_id_en => [:u_dffrle_csr_buf_id, :en]
  port :jbus_clk => [:u_dffrle_csr_buf_id, :clk]
  port [:u_dffrle_csr_buf_id, :q] => :csr_buf_id

  instance :u_dffrle_csr_thr_id, DffrleNs205, SIZE: 6
  port :next_csr_thr_id => [:u_dffrle_csr_thr_id, :din]
  port :jbus_rst_l => [:u_dffrle_csr_thr_id, :rst_l]
  port :csr_thr_id_en => [:u_dffrle_csr_thr_id, :en]
  port :jbus_clk => [:u_dffrle_csr_thr_id, :clk]
  port [:u_dffrle_csr_thr_id, :q] => :csr_thr_id

  behavior do
    next_jtag_addr_reg <= jtag_creg_addr_sync
    jtag_addr_reg_en <= jtag_creg_addr_en_sync
    next_jtag_data_reg <= jtag_creg_data_sync
    jtag_data_reg_en <= jtag_creg_data_en_sync
    creg_jtag_rdrtrn_vld <= (start_clk_jl_sync & rdrtrn_reg_vld_sync)
    creg_jtag_rdrtrn_data <= rdrtrn_reg_sync
    next_rdrtrn_reg <= ucbin_data
    rdrtrn_reg_en <= (jtag_rd_pend & ucbin_rdrtrn_req)
    next_rdrtrn_reg_vld <= ((~jtag_creg_rdrtrn_complete_sync) & ((jtag_rd_pend & ucbin_rdrtrn_req) | rdrtrn_reg_vld))
    creg_jtag_scratch_data <= scratch_reg_sync
    next_scratch_reg <= ucbin_data
    scratch_reg_en <= ucbin_write_req
    rt_addr_high_en <= (((test_mode_pin & rt_valid) & rt_addr_data) & rt_high_low)
    next_rt_addr_high <= mux(rt_addr_high_en, rt_data_in[7..0], rt_addr_high)
    rt_addr_low_en <= (((test_mode_pin & rt_valid) & rt_addr_data) & (~rt_high_low))
    next_rt_addr_low <= mux(rt_addr_low_en, rt_data_in, rt_addr_low)
    rt_data_high_en <= (((test_mode_pin & rt_valid) & (~rt_addr_data)) & rt_high_low)
    next_rt_data_high <= mux(rt_data_high_en, rt_data_in, rt_data_high)
    rt_data_low_en <= (((test_mode_pin & rt_valid) & (~rt_addr_data)) & (~rt_high_low))
    next_rt_data_low <= mux(rt_data_low_en, rt_data_in, rt_data_low)
    ramtest_rd_pend_sync_negedge <= ((~ramtest_rd_pend_sync) & ramtest_rd_pend_sync_d1)
    rt_read_write_negedge <= ((test_mode_pin & (~rt_read_write)) & rt_read_write_d1)
    next_rt_ack <= (start_clk_jl_sync & (((~rt_ack) & ramtest_rd_pend_sync_negedge) | (rt_ack & (~rt_read_write_negedge))))
    rt_data_out <= mux((test_mode_pin & bist_mode_pin), cat(lit(0, width: 1).replicate(8), bist_jtag_result), mux(rt_high_low, ramtest_rdrtrn_sync[63..32], ramtest_rdrtrn_sync[31..0]))
    rt_valid_negedge <= ((test_mode_pin & (~rt_valid_sync)) & rt_valid_sync_d1)
    next_ramtest_addr_high <= rt_addr_high
    ramtest_addr_high_en <= rt_valid_negedge
    next_ramtest_addr_low <= rt_addr_low
    ramtest_addr_low_en <= rt_valid_negedge
    next_ramtest_data_high <= rt_data_high
    ramtest_data_high_en <= rt_valid_negedge
    next_ramtest_data_low <= rt_data_low
    ramtest_data_low_en <= rt_valid_negedge
    next_ramtest_rw <= rt_read_write
    ramtest_rw_en <= rt_valid_negedge
    next_ramtest_rdrtrn <= ucbin_data
    ramtest_rdrtrn_en <= (ramtest_rd_pend & ucbin_rdrtrn_req)
    next_ramtest_req <= (rt_valid_negedge | (ramtest_req & (~req_acpt)))
    next_ramtest_rd_pend <= (((ramtest_req & ramtest_rw) & req_acpt) | (ramtest_rd_pend & (~ucbin_rdrtrn_req)))
    next_jtag_rd_req <= ((jtag_creg_rd_en_sync & (~jtag_creg_rd_en_sync_d1)) | (jtag_rd_req & (~req_acpt)))
    next_jtag_wr_req <= ((jtag_creg_wr_en_sync & (~jtag_creg_wr_en_sync_d1)) | (jtag_wr_req & (~req_acpt)))
    next_jtag_rd_pend <= ((jtag_rd_req & req_acpt) | (jtag_rd_pend & (~ucbin_rdrtrn_req)))
    ucbout_read_pulse <= (((~ucbout_outdata_busy) & (~csr_ack_req)) & (jtag_rd_req | (ramtest_req & ramtest_rw)))
    ucbout_write_pulse <= (((~ucbout_outdata_busy) & (~csr_ack_req)) & (jtag_wr_req | (ramtest_req & (~ramtest_rw))))
    ucbout_ack_pulse <= ((~ucbout_outdata_busy) & csr_ack_req)
    req_acpt <= (ucbout_read_pulse | ucbout_write_pulse)
    ack_acpt <= ucbout_ack_pulse
    ucbout_outdata_wr <= ((ucbout_read_pulse | ucbout_write_pulse) | ucbout_ack_pulse)
    ucbout_vec <= mux(csr_ack_req, lit(0xffff, width: 16), mux(ucbout_write_pulse, lit(0xffff, width: 16), lit(255, width: 16)))
    ucbout_request_code <= mux(csr_ack_req, lit(1, width: 4), mux(ucbout_write_pulse, lit(5, width: 4), lit(4, width: 4)))
    ucbout_data <= mux(csr_ack_req, scratch_reg, mux(ramtest_req, cat(ramtest_data_high, ramtest_data_low), jtag_data_reg))
    ucbout_addr <= mux(csr_ack_req, lit(0, width: 40), mux(ramtest_req, cat(ramtest_addr_high, ramtest_addr_low), jtag_addr_reg))
    ucbout_size <= mux(csr_ack_req, lit(0, width: 3), lit(3, width: 3))
    ucbout_buf_id <= mux(csr_ack_req, csr_buf_id, lit(1, width: 2))
    ucbout_thr_id <= mux(csr_ack_req, csr_thr_id, lit(0, width: 6))
    ucbout_buf <= cat(
      ucbout_data, lit(0, width: 1).replicate(9), ucbout_addr, ucbout_size, ucbout_buf_id,
      ucbout_thr_id, ucbout_request_code
    )
    ucbin_request <= ucbin_buf[3..0]
    ucbin_data <= ucbin_buf[127..64]
    ucbin_rdrtrn_req <= (ucbin_buf_vld & (ucbin_request == lit(1, width: 4)))
    ucbin_write_req <= (ucbin_buf_vld & (ucbin_request == lit(5, width: 4)))
    ucbin_read_req <= (ucbin_buf_vld & (ucbin_request == lit(4, width: 4)))
    csr_thr_id_en <= ucbin_read_req
    next_csr_thr_id <= ucbin_buf[9..4]
    csr_buf_id_en <= ucbin_read_req
    next_csr_buf_id <= ucbin_buf[11..10]
    next_csr_ack_req <= (ucbin_read_req | (csr_ack_req & (~ack_acpt)))
  end
end
