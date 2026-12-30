# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ssi_ucbif.v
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

# design/sys/iop/jbi/jbi_ssi/rtl/jbi_ssi_ucbif.v:41 (fixed configuration)
class JbiSsiUcbif < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ssi_ucbif"
  end

  output :ucbif_ucb_req_acpted
  output :ucbif_ucb_rd_ack_vld
  output :ucbif_ucb_rd_nack_vld
  output :ucbif_ucb_ifill_ack_vld
  output :ucbif_ucb_ifill_nack_vld
  output :ucbif_ucb_thr_id_out, width: 6
  output :ucbif_ucb_buf_id_out, width: 2
  output :ucbif_ucb_data128
  output :ucbif_ucb_data_out, width: 64
  output :ucbif_ucb_int_vld
  output :ucbif_ucb_int_type, width: 4
  output :ucbif_ucb_dev_id, width: 9
  output :ucbif_sif_vld
  output :ucbif_sif_rw
  output :ucbif_sif_size, width: 2
  output :ucbif_sif_addr, width: 28
  output :ucbif_sif_wdata, width: 64
  output :ucbif_sif_rdata_accpt
  output :ucbif_sif_timeout_accpt
  output :ucbif_sif_timeval, width: 24
  input :clk
  input :rst_l
  input :io_jbi_ext_int_l
  input :ucb_ucbif_rd_req_vld
  input :ucb_ucbif_ifill_req_vld
  input :ucb_ucbif_wr_req_vld
  input :ucb_ucbif_thr_id_in, width: 6
  input :ucb_ucbif_buf_id_in, width: 2
  input :ucb_ucbif_size_in, width: 3
  input :ucb_ucbif_addr_in, width: 40
  input :ucb_ucbif_data_in, width: 64
  input :ucb_ucbif_ack_busy
  input :ucb_ucbif_int_busy
  input :sif_ucbif_busy
  input :sif_ucbif_rdata, width: 64
  input :sif_ucbif_rdata_vld
  input :sif_ucbif_timeout
  input :sif_ucbif_timeout_rw
  input :sif_ucbif_par_err

  wire :if_sm, width: 2
  wire :ifill
  wire :timeout_reg, width: 25
  wire :log_parity_reg
  wire :log_tout_reg
  wire :err_int
  wire :ext_int_l_negedge
  wire :next_if_sm, width: 2
  wire :next_ifill
  wire :next_timeout_reg, width: 25
  wire :next_log_parity_reg
  wire :next_log_tout_reg
  wire :next_err_int
  wire :next_ext_int_l_negedge
  wire :next_ucbif_ucb_thr_id_out, width: 6
  wire :next_ucbif_ucb_buf_id_out, width: 2
  wire :ifill_en
  wire :ucbif_ucb_thr_id_out_en
  wire :ucbif_ucb_buf_id_out_en
  wire :timeout_reg_en
  wire :log_reg_en
  wire :err_int_rst_l
  wire :ext_int_l_negedge_rst_l
  wire :log_par_err
  wire :log_timeout
  wire :timeout_timeval, width: 24
  wire :timeout_erren
  wire :log_reg, width: 2
  wire :timeout_reg_addr_match
  wire :log_reg_addr_match
  wire :ssi_addr_match
  wire :next_ucbif_sif_rdata_accpt
  wire :next_ucbif_sif_timeout_accpt
  wire :ack_vld
  wire :err_int_accpt
  wire :ext_int_accpt
  wire :io_jbi_ext_int_l_sync
  wire :io_jbi_ext_int_l_pre_sync
  wire :ext_int_l
  wire :ext_int_l_d1
  wire :ext_int_l_d2
  wire :ext_int_l_d3
  wire :ext_int_l_d4
  wire :ext_int_l_d5
  wire :ext_int_l_d6
  wire :ext_int_l_d7

  instance :u_dff_io_jbi_ext_int_l_pre_sync, DffNs, SIZE: 1
  port :io_jbi_ext_int_l => [:u_dff_io_jbi_ext_int_l_pre_sync, :din]
  port :clk => [:u_dff_io_jbi_ext_int_l_pre_sync, :clk]
  port [:u_dff_io_jbi_ext_int_l_pre_sync, :q] => :io_jbi_ext_int_l_pre_sync

  instance :u_dff_io_jbi_ext_int_l_sync, DffNs, SIZE: 1
  port :io_jbi_ext_int_l_pre_sync => [:u_dff_io_jbi_ext_int_l_sync, :din]
  port :clk => [:u_dff_io_jbi_ext_int_l_sync, :clk]
  port [:u_dff_io_jbi_ext_int_l_sync, :q] => :io_jbi_ext_int_l_sync

  instance :u_dff_timeout_reg, DffNs243, SIZE: 25
  port :next_timeout_reg => [:u_dff_timeout_reg, :din]
  port :clk => [:u_dff_timeout_reg, :clk]
  port [:u_dff_timeout_reg, :q] => :timeout_reg

  instance :u_dff_log_parity_reg, DffNs, SIZE: 1
  port :next_log_parity_reg => [:u_dff_log_parity_reg, :din]
  port :clk => [:u_dff_log_parity_reg, :clk]
  port [:u_dff_log_parity_reg, :q] => :log_parity_reg

  instance :u_dff_log_tout_reg, DffNs, SIZE: 1
  port :next_log_tout_reg => [:u_dff_log_tout_reg, :din]
  port :clk => [:u_dff_log_tout_reg, :clk]
  port [:u_dff_log_tout_reg, :q] => :log_tout_reg

  instance :u_dff_ext_int_l, DffNs, SIZE: 1
  port :io_jbi_ext_int_l_sync => [:u_dff_ext_int_l, :din]
  port :clk => [:u_dff_ext_int_l, :clk]
  port [:u_dff_ext_int_l, :q] => :ext_int_l

  instance :u_dff_ext_int_l_d1, DffNs, SIZE: 1
  port :ext_int_l => [:u_dff_ext_int_l_d1, :din]
  port :clk => [:u_dff_ext_int_l_d1, :clk]
  port [:u_dff_ext_int_l_d1, :q] => :ext_int_l_d1

  instance :u_dff_ext_int_l_d2, DffNs, SIZE: 1
  port :ext_int_l_d1 => [:u_dff_ext_int_l_d2, :din]
  port :clk => [:u_dff_ext_int_l_d2, :clk]
  port [:u_dff_ext_int_l_d2, :q] => :ext_int_l_d2

  instance :u_dff_ext_int_l_d3, DffNs, SIZE: 1
  port :ext_int_l_d2 => [:u_dff_ext_int_l_d3, :din]
  port :clk => [:u_dff_ext_int_l_d3, :clk]
  port [:u_dff_ext_int_l_d3, :q] => :ext_int_l_d3

  instance :u_dff_ext_int_l_d4, DffNs, SIZE: 1
  port :ext_int_l_d3 => [:u_dff_ext_int_l_d4, :din]
  port :clk => [:u_dff_ext_int_l_d4, :clk]
  port [:u_dff_ext_int_l_d4, :q] => :ext_int_l_d4

  instance :u_dff_ext_int_l_d5, DffNs, SIZE: 1
  port :ext_int_l_d4 => [:u_dff_ext_int_l_d5, :din]
  port :clk => [:u_dff_ext_int_l_d5, :clk]
  port [:u_dff_ext_int_l_d5, :q] => :ext_int_l_d5

  instance :u_dff_ext_int_l_d6, DffNs, SIZE: 1
  port :ext_int_l_d5 => [:u_dff_ext_int_l_d6, :din]
  port :clk => [:u_dff_ext_int_l_d6, :clk]
  port [:u_dff_ext_int_l_d6, :q] => :ext_int_l_d6

  instance :u_dff_ext_int_l_d7, DffNs, SIZE: 1
  port :ext_int_l_d6 => [:u_dff_ext_int_l_d7, :din]
  port :clk => [:u_dff_ext_int_l_d7, :clk]
  port [:u_dff_ext_int_l_d7, :q] => :ext_int_l_d7

  instance :u_dffrl_if_sm, DffrlNs236, SIZE: 2
  port :next_if_sm => [:u_dffrl_if_sm, :din]
  port :clk => [:u_dffrl_if_sm, :clk]
  port :rst_l => [:u_dffrl_if_sm, :rst_l]
  port [:u_dffrl_if_sm, :q] => :if_sm

  instance :u_dffrl_ucbif_sif_rdata_accpt, DffrlNs20, SIZE: 1
  port :next_ucbif_sif_rdata_accpt => [:u_dffrl_ucbif_sif_rdata_accpt, :din]
  port :clk => [:u_dffrl_ucbif_sif_rdata_accpt, :clk]
  port :rst_l => [:u_dffrl_ucbif_sif_rdata_accpt, :rst_l]
  port [:u_dffrl_ucbif_sif_rdata_accpt, :q] => :ucbif_sif_rdata_accpt

  instance :u_dffrl_ucbif_sif_timeout_accpt, DffrlNs20, SIZE: 1
  port :next_ucbif_sif_timeout_accpt => [:u_dffrl_ucbif_sif_timeout_accpt, :din]
  port :clk => [:u_dffrl_ucbif_sif_timeout_accpt, :clk]
  port :rst_l => [:u_dffrl_ucbif_sif_timeout_accpt, :rst_l]
  port [:u_dffrl_ucbif_sif_timeout_accpt, :q] => :ucbif_sif_timeout_accpt

  instance :u_dffrl_err_int, DffrlNs20, SIZE: 1
  port :next_err_int => [:u_dffrl_err_int, :din]
  port :clk => [:u_dffrl_err_int, :clk]
  port :err_int_rst_l => [:u_dffrl_err_int, :rst_l]
  port [:u_dffrl_err_int, :q] => :err_int

  instance :u_dffrl_ext_int_l_negedge, DffrlNs20, SIZE: 1
  port :next_ext_int_l_negedge => [:u_dffrl_ext_int_l_negedge, :din]
  port :clk => [:u_dffrl_ext_int_l_negedge, :clk]
  port :ext_int_l_negedge_rst_l => [:u_dffrl_ext_int_l_negedge, :rst_l]
  port [:u_dffrl_ext_int_l_negedge, :q] => :ext_int_l_negedge

  instance :u_dffrle_ifill, DffrleNs28, SIZE: 1
  port :next_ifill => [:u_dffrle_ifill, :din]
  port :rst_l => [:u_dffrle_ifill, :rst_l]
  port :ifill_en => [:u_dffrle_ifill, :en]
  port :clk => [:u_dffrle_ifill, :clk]
  port [:u_dffrle_ifill, :q] => :ifill

  instance :u_dffrle_ucbif_ucb_thr_id_out, DffrleNs205, SIZE: 6
  port :next_ucbif_ucb_thr_id_out => [:u_dffrle_ucbif_ucb_thr_id_out, :din]
  port :rst_l => [:u_dffrle_ucbif_ucb_thr_id_out, :rst_l]
  port :ucbif_ucb_thr_id_out_en => [:u_dffrle_ucbif_ucb_thr_id_out, :en]
  port :clk => [:u_dffrle_ucbif_ucb_thr_id_out, :clk]
  port [:u_dffrle_ucbif_ucb_thr_id_out, :q] => :ucbif_ucb_thr_id_out

  instance :u_dffrle_ucbif_ucb_buf_id_out, DffrleNs34, SIZE: 2
  port :next_ucbif_ucb_buf_id_out => [:u_dffrle_ucbif_ucb_buf_id_out, :din]
  port :rst_l => [:u_dffrle_ucbif_ucb_buf_id_out, :rst_l]
  port :ucbif_ucb_buf_id_out_en => [:u_dffrle_ucbif_ucb_buf_id_out, :en]
  port :clk => [:u_dffrle_ucbif_ucb_buf_id_out, :clk]
  port [:u_dffrle_ucbif_ucb_buf_id_out, :q] => :ucbif_ucb_buf_id_out

  behavior do
    _next_if_sm_1 = (((~ucb_ucbif_ifill_req_vld) & (ucb_ucbif_size_in == lit(7, width: 3))) | (ucb_ucbif_ifill_req_vld & (~ssi_addr_match)))
    _next_if_sm_2 = mux((((ucb_ucbif_rd_req_vld | ucb_ucbif_wr_req_vld) | ucb_ucbif_ifill_req_vld) & (~sif_ucbif_busy)), mux(_next_if_sm_1, lit(2, width: 2), lit(1, width: 2)), lit(0, width: 2))
    _next_if_sm_3 = mux(ssi_addr_match, lit(0, width: 2), mux((ucb_ucbif_rd_req_vld & ucb_ucbif_ack_busy), lit(1, width: 2), lit(0, width: 2)))
    _next_if_sm_4 = mux(((ucb_ucbif_rd_req_vld | ucb_ucbif_ifill_req_vld) & ucb_ucbif_ack_busy), lit(2, width: 2), lit(0, width: 2))
    next_if_sm <= case_expr(if_sm, {
      0 => _next_if_sm_2,
      1 => _next_if_sm_3,
      2 => _next_if_sm_4
    }, default: lit(0, width: 2), width: 2)
    _ucbif_ucb_req_acpted_5 = ((if_sm == lit(1, width: 2)) & (~(((~ssi_addr_match) & ucb_ucbif_rd_req_vld) & ucb_ucbif_ack_busy)))
    ucbif_ucb_req_acpted <= (_ucbif_ucb_req_acpted_5 | ((if_sm == lit(2, width: 2)) & (next_if_sm == lit(0, width: 2))))
    ifill_en <= (next_if_sm == lit(1, width: 2))
    next_ifill <= ucb_ucbif_ifill_req_vld
    timeout_reg_addr_match <= (ucb_ucbif_addr_in == lit(0xff00010088, width: 40))
    log_reg_addr_match <= (ucb_ucbif_addr_in == lit(0xff00000018, width: 40))
    ssi_addr_match <= (ucb_ucbif_addr_in[39..28] == lit(0xfff, width: 12))
    timeout_reg_en <= (((if_sm == lit(1, width: 2)) & timeout_reg_addr_match) & ucb_ucbif_wr_req_vld)
    next_timeout_reg <= mux((~rst_l), lit(0x800000, width: 25), mux(timeout_reg_en, ucb_ucbif_data_in[24..0], timeout_reg))
    timeout_timeval <= timeout_reg[23..0]
    timeout_erren <= timeout_reg[24]
    ucbif_sif_timeval <= timeout_timeval
    log_reg_en <= (((if_sm == lit(1, width: 2)) & log_reg_addr_match) & ucb_ucbif_wr_req_vld)
    log_par_err <= ((sif_ucbif_par_err & timeout_erren) & ((~sif_ucbif_rdata_vld) | ucbif_sif_rdata_accpt))
    log_timeout <= ((sif_ucbif_timeout & ucbif_sif_timeout_accpt) & timeout_erren)
    next_log_parity_reg <= mux((log_reg_en & ucb_ucbif_data_in[1]), lit(0, width: 1), mux(log_par_err, lit(1, width: 1), log_parity_reg))
    next_log_tout_reg <= mux((log_reg_en & ucb_ucbif_data_in[0]), lit(0, width: 1), mux(log_timeout, lit(1, width: 1), log_tout_reg))
    ucbif_sif_vld <= (((if_sm == lit(0, width: 2)) & (next_if_sm == lit(1, width: 2))) & ssi_addr_match)
    ucbif_sif_rw <= (~ucb_ucbif_wr_req_vld)
    ucbif_sif_addr <= ucb_ucbif_addr_in[27..0]
    ucbif_sif_wdata <= ucb_ucbif_data_in
    ucbif_sif_size <= mux(ucb_ucbif_ifill_req_vld, lit(2, width: 2), ucb_ucbif_size_in[1..0])
    _ack_vld_6 = ((((if_sm == lit(1, width: 2)) & (~ssi_addr_match)) & ucb_ucbif_rd_req_vld) & (~ucb_ucbif_ack_busy))
    ack_vld <= (((sif_ucbif_rdata_vld & (~ucbif_sif_rdata_accpt)) & (~ucb_ucbif_ack_busy)) | _ack_vld_6)
    ucbif_ucb_rd_ack_vld <= ((ack_vld & (~sif_ucbif_par_err)) & (~ifill))
    ucbif_ucb_ifill_ack_vld <= ((ack_vld & (~sif_ucbif_par_err)) & ifill)
    ucbif_ucb_data128 <= lit(0, width: 1)
    _ucbif_ucb_rd_nack_vld_7 = ((ack_vld & sif_ucbif_par_err) | ((sif_ucbif_timeout & sif_ucbif_timeout_rw) & (~ucb_ucbif_ack_busy)))
    ucbif_ucb_rd_nack_vld <= (((~ifill) & _ucbif_ucb_rd_nack_vld_7) | (((if_sm == lit(2, width: 2)) & ucb_ucbif_rd_req_vld) & (~ucb_ucbif_ack_busy)))
    ucbif_ucb_ifill_nack_vld <= ((ifill & _ucbif_ucb_rd_nack_vld_7) | (((if_sm == lit(2, width: 2)) & ucb_ucbif_ifill_req_vld) & (~ucb_ucbif_ack_busy)))
    _ucbif_ucb_data_out_8 = case_expr(ucb_ucbif_addr_in, {
      0xff00010088 => cat(lit(0, width: 1).replicate(39), timeout_reg),
      0xff00000018 => cat(lit(0, width: 1).replicate(62), log_reg)
    }, default: lit(0, width: 64), width: 64)
    ucbif_ucb_data_out <= mux((if_sm == lit(0, width: 2)), sif_ucbif_rdata, mux(sif_ucbif_timeout, lit(0, width: 64), _ucbif_ucb_data_out_8))
    next_ucbif_sif_rdata_accpt <= ((sif_ucbif_rdata_vld & (~ucbif_sif_rdata_accpt)) & (~ucb_ucbif_ack_busy))
    next_ucbif_sif_timeout_accpt <= ((sif_ucbif_timeout & (~ucbif_sif_timeout_accpt)) & ((~sif_ucbif_timeout_rw) | (~ucb_ucbif_ack_busy)))
    next_ucbif_ucb_thr_id_out <= ucb_ucbif_thr_id_in
    next_ucbif_ucb_buf_id_out <= ucb_ucbif_buf_id_in
    ucbif_ucb_thr_id_out_en <= (next_if_sm != lit(0, width: 2))
    ucbif_ucb_buf_id_out_en <= (next_if_sm != lit(0, width: 2))
    err_int_rst_l <= (rst_l & (~err_int_accpt))
    next_err_int <= ((err_int | log_par_err) | log_timeout)
    ext_int_l_negedge_rst_l <= (rst_l & (~ext_int_accpt))
    _next_ext_int_l_negedge_9 = ((((((~ext_int_l) & (~ext_int_l_d1)) & (~ext_int_l_d2)) & (~ext_int_l_d3)) & ext_int_l_d4) & ext_int_l_d5)
    next_ext_int_l_negedge <= ((_next_ext_int_l_negedge_9 & ext_int_l_d6) & ext_int_l_d7)
    err_int_accpt <= ((~ucb_ucbif_int_busy) & err_int)
    ext_int_accpt <= (((~ucb_ucbif_int_busy) & (~err_int)) & ext_int_l_negedge)
    ucbif_ucb_int_vld <= (err_int_accpt | ext_int_accpt)
    ucbif_ucb_dev_id <= mux(err_int_accpt, lit(17, width: 9), lit(30, width: 9))
    ucbif_ucb_int_type <= lit(8, width: 4)
    log_reg <= cat(log_parity_reg, log_tout_reg)
  end
end
