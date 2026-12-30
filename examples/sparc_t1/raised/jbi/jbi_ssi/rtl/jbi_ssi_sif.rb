# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ssi_sif.v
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

# design/sys/iop/jbi/jbi_ssi/rtl/jbi_ssi_sif.v:41 (fixed configuration)
class JbiSsiSif < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ssi_sif"
  end

  output :sif_ucbif_timeout
  output :sif_ucbif_timeout_rw
  output :sif_ucbif_par_err
  output :sif_ucbif_busy
  output :sif_ucbif_rdata, width: 64
  output :sif_ucbif_rdata_vld
  output :jbi_io_ssi_mosi
  output :jbi_io_ssi_sck
  input :clk
  input :rst_l
  input :arst_l
  input :ctu_jbi_ssiclk
  input :ucbif_sif_timeval, width: 24
  input :ucbif_sif_timeout_accpt
  input :ucbif_sif_vld
  input :ucbif_sif_rw
  input :ucbif_sif_size, width: 2
  input :ucbif_sif_addr, width: 28
  input :ucbif_sif_wdata, width: 64
  input :ucbif_sif_rdata_accpt
  input :io_jbi_ssi_miso

  wire :wdata, width: 64
  wire :wdata_sel, width: 3
  wire :size, width: 2
  wire :rw
  wire :ssi_sm, width: 3
  wire :sck_cyc_cnt, width: 7
  wire :par
  wire :timeout_cnt, width: 24
  wire :next_wdata, width: 64
  wire :next_wdata_sel, width: 3
  wire :next_size, width: 2
  wire :next_rw
  wire :next_ssi_sm, width: 3
  wire :next_sck_cyc_cnt, width: 7
  wire :next_par
  wire :next_timeout_cnt, width: 24
  wire :ctu_jbi_ssiclk_ff
  wire :ctu_jbi_ssiclk_d1
  wire :next_sif_ucbif_rdata, width: 64
  wire :next_sif_ucbif_rdata_vld
  wire :next_jbi_io_ssi_sck
  wire :next_jbi_io_ssi_mosi
  wire :next_sif_ucbif_par_err
  wire :next_sif_ucbif_timeout
  wire :wdata_en
  wire :wdata_sel_en
  wire :size_en
  wire :rw_en
  wire :sif_ucbif_rdata_en
  wire :par_en
  wire :timeout_cnt_en
  wire :ssi_sm_rst_l
  wire :sck_cyc_cnt_rst_l
  wire :par_rst_l
  wire :timeout_cnt_rst_l
  wire :sif_ucbif_timeout_rst_l
  wire :req_info_en
  wire :sck_posedge
  wire :sck_posedge_d1
  wire :sck_negedge_d1
  wire :sck_negedge_d2
  wire :ssi_req, width: 31
  wire :mosi_load_n
  wire :mosi_shreg_din, width: 64
  wire :mosi_shift_n
  wire :mosi_wdata_bit
  wire :mosi_shreg0_s_in
  wire :mosi_shreg1_s_in
  wire :mosi_shreg2_s_in
  wire :mosi_shreg3_s_in
  wire :mosi_shreg4_s_in
  wire :mosi_shreg5_s_in
  wire :mosi_shreg6_s_in
  wire :mosi_shreg7_s_in
  wire :mosi_shreg0_p_in, width: 8
  wire :mosi_shreg1_p_in, width: 8
  wire :mosi_shreg2_p_in, width: 8
  wire :mosi_shreg3_p_in, width: 8
  wire :mosi_shreg4_p_in, width: 8
  wire :mosi_shreg5_p_in, width: 8
  wire :mosi_shreg6_p_in, width: 8
  wire :mosi_shreg7_p_in, width: 8
  wire :mosi_shreg0_p_out, width: 8
  wire :mosi_shreg1_p_out, width: 8
  wire :mosi_shreg2_p_out, width: 8
  wire :mosi_shreg3_p_out, width: 8
  wire :mosi_shreg4_p_out, width: 8
  wire :mosi_shreg5_p_out, width: 8
  wire :mosi_shreg6_p_out, width: 8
  wire :mosi_shreg7_p_out, width: 8
  wire :rdata_shift_n
  wire :rdata_shreg, width: 64
  wire :io_jbi_ssi_miso_ff
  wire :ack_par_rdy
  wire :u_rdata_shreg_d_in, width: 64

  instance :u_mosi_shreg0, JbiShift8
  port :clk => [:u_mosi_shreg0, :ck]
  port :mosi_shreg0_s_in => [:u_mosi_shreg0, :ser_in]
  port :mosi_shreg0_p_in => [:u_mosi_shreg0, :d_in]
  port :mosi_shift_n => [:u_mosi_shreg0, :shift_l]
  port :mosi_load_n => [:u_mosi_shreg0, :load_l]
  port [:u_mosi_shreg0, :d_out] => :mosi_shreg0_p_out

  instance :u_mosi_shreg1, JbiShift8
  port :clk => [:u_mosi_shreg1, :ck]
  port :mosi_shreg1_s_in => [:u_mosi_shreg1, :ser_in]
  port :mosi_shreg1_p_in => [:u_mosi_shreg1, :d_in]
  port :mosi_shift_n => [:u_mosi_shreg1, :shift_l]
  port :mosi_load_n => [:u_mosi_shreg1, :load_l]
  port [:u_mosi_shreg1, :d_out] => :mosi_shreg1_p_out

  instance :u_mosi_shreg2, JbiShift8
  port :clk => [:u_mosi_shreg2, :ck]
  port :mosi_shreg2_s_in => [:u_mosi_shreg2, :ser_in]
  port :mosi_shreg2_p_in => [:u_mosi_shreg2, :d_in]
  port :mosi_shift_n => [:u_mosi_shreg2, :shift_l]
  port :mosi_load_n => [:u_mosi_shreg2, :load_l]
  port [:u_mosi_shreg2, :d_out] => :mosi_shreg2_p_out

  instance :u_mosi_shreg3, JbiShift8
  port :clk => [:u_mosi_shreg3, :ck]
  port :mosi_shreg3_s_in => [:u_mosi_shreg3, :ser_in]
  port :mosi_shreg3_p_in => [:u_mosi_shreg3, :d_in]
  port :mosi_shift_n => [:u_mosi_shreg3, :shift_l]
  port :mosi_load_n => [:u_mosi_shreg3, :load_l]
  port [:u_mosi_shreg3, :d_out] => :mosi_shreg3_p_out

  instance :u_mosi_shreg4, JbiShift8
  port :clk => [:u_mosi_shreg4, :ck]
  port :mosi_shreg4_s_in => [:u_mosi_shreg4, :ser_in]
  port :mosi_shreg4_p_in => [:u_mosi_shreg4, :d_in]
  port :mosi_shift_n => [:u_mosi_shreg4, :shift_l]
  port :mosi_load_n => [:u_mosi_shreg4, :load_l]
  port [:u_mosi_shreg4, :d_out] => :mosi_shreg4_p_out

  instance :u_mosi_shreg5, JbiShift8
  port :clk => [:u_mosi_shreg5, :ck]
  port :mosi_shreg5_s_in => [:u_mosi_shreg5, :ser_in]
  port :mosi_shreg5_p_in => [:u_mosi_shreg5, :d_in]
  port :mosi_shift_n => [:u_mosi_shreg5, :shift_l]
  port :mosi_load_n => [:u_mosi_shreg5, :load_l]
  port [:u_mosi_shreg5, :d_out] => :mosi_shreg5_p_out

  instance :u_mosi_shreg6, JbiShift8
  port :clk => [:u_mosi_shreg6, :ck]
  port :mosi_shreg6_s_in => [:u_mosi_shreg6, :ser_in]
  port :mosi_shreg6_p_in => [:u_mosi_shreg6, :d_in]
  port :mosi_shift_n => [:u_mosi_shreg6, :shift_l]
  port :mosi_load_n => [:u_mosi_shreg6, :load_l]
  port [:u_mosi_shreg6, :d_out] => :mosi_shreg6_p_out

  instance :u_mosi_shreg7, JbiShift8
  port :clk => [:u_mosi_shreg7, :ck]
  port :mosi_shreg7_s_in => [:u_mosi_shreg7, :ser_in]
  port :mosi_shreg7_p_in => [:u_mosi_shreg7, :d_in]
  port :mosi_shift_n => [:u_mosi_shreg7, :shift_l]
  port :mosi_load_n => [:u_mosi_shreg7, :load_l]
  port [:u_mosi_shreg7, :d_out] => :mosi_shreg7_p_out

  instance :u_rdata_shreg, JbiShift64
  port :clk => [:u_rdata_shreg, :ck]
  port :io_jbi_ssi_miso_ff => [:u_rdata_shreg, :ser_in]
  port :u_rdata_shreg_d_in => [:u_rdata_shreg, :d_in]
  port :rdata_shift_n => [:u_rdata_shreg, :shift_l]
  port :rst_l => [:u_rdata_shreg, :load_l]
  port [:u_rdata_shreg, :d_out] => :rdata_shreg

  instance :u_dffrl_async_ctu_jbi_ssiclk_ff, DffrlAsyncNs, SIZE: 1
  port :ctu_jbi_ssiclk => [:u_dffrl_async_ctu_jbi_ssiclk_ff, :din]
  port :clk => [:u_dffrl_async_ctu_jbi_ssiclk_ff, :clk]
  port :arst_l => [:u_dffrl_async_ctu_jbi_ssiclk_ff, :rst_l]
  port [:u_dffrl_async_ctu_jbi_ssiclk_ff, :q] => :ctu_jbi_ssiclk_ff

  instance :u_dffrl_async_jbi_io_ssi_sck, DffrlAsyncNs, SIZE: 1
  port :next_jbi_io_ssi_sck => [:u_dffrl_async_jbi_io_ssi_sck, :din]
  port :clk => [:u_dffrl_async_jbi_io_ssi_sck, :clk]
  port :arst_l => [:u_dffrl_async_jbi_io_ssi_sck, :rst_l]
  port [:u_dffrl_async_jbi_io_ssi_sck, :q] => :jbi_io_ssi_sck

  instance :u_dff_io_jbi_ssi_miso_ff, DffNs, SIZE: 1
  port :io_jbi_ssi_miso => [:u_dff_io_jbi_ssi_miso_ff, :din]
  port :clk => [:u_dff_io_jbi_ssi_miso_ff, :clk]
  port [:u_dff_io_jbi_ssi_miso_ff, :q] => :io_jbi_ssi_miso_ff

  instance :u_dff_ctu_jbi_ssiclk_d1, DffNs, SIZE: 1
  port :ctu_jbi_ssiclk_ff => [:u_dff_ctu_jbi_ssiclk_d1, :din]
  port :clk => [:u_dff_ctu_jbi_ssiclk_d1, :clk]
  port [:u_dff_ctu_jbi_ssiclk_d1, :q] => :ctu_jbi_ssiclk_d1

  instance :u_dff_sck_negedge_d2, DffNs, SIZE: 1
  port :sck_negedge_d1 => [:u_dff_sck_negedge_d2, :din]
  port :clk => [:u_dff_sck_negedge_d2, :clk]
  port [:u_dff_sck_negedge_d2, :q] => :sck_negedge_d2

  instance :u_dffrl_ssi_sm, DffrlNs9, SIZE: 3
  port :next_ssi_sm => [:u_dffrl_ssi_sm, :din]
  port :clk => [:u_dffrl_ssi_sm, :clk]
  port :ssi_sm_rst_l => [:u_dffrl_ssi_sm, :rst_l]
  port [:u_dffrl_ssi_sm, :q] => :ssi_sm

  instance :u_dffrl_sck_cyc_cnt, DffrlNs187, SIZE: 7
  port :next_sck_cyc_cnt => [:u_dffrl_sck_cyc_cnt, :din]
  port :clk => [:u_dffrl_sck_cyc_cnt, :clk]
  port :sck_cyc_cnt_rst_l => [:u_dffrl_sck_cyc_cnt, :rst_l]
  port [:u_dffrl_sck_cyc_cnt, :q] => :sck_cyc_cnt

  instance :u_dffrl_sif_ucbif_rdata_vld, DffrlNs20, SIZE: 1
  port :next_sif_ucbif_rdata_vld => [:u_dffrl_sif_ucbif_rdata_vld, :din]
  port :clk => [:u_dffrl_sif_ucbif_rdata_vld, :clk]
  port :rst_l => [:u_dffrl_sif_ucbif_rdata_vld, :rst_l]
  port [:u_dffrl_sif_ucbif_rdata_vld, :q] => :sif_ucbif_rdata_vld

  instance :u_dffrl_sif_ucbif_timeout, DffrlNs20, SIZE: 1
  port :next_sif_ucbif_timeout => [:u_dffrl_sif_ucbif_timeout, :din]
  port :clk => [:u_dffrl_sif_ucbif_timeout, :clk]
  port :sif_ucbif_timeout_rst_l => [:u_dffrl_sif_ucbif_timeout, :rst_l]
  port [:u_dffrl_sif_ucbif_timeout, :q] => :sif_ucbif_timeout

  instance :u_dffrl_sif_ucbif_par_err, DffrlNs20, SIZE: 1
  port :next_sif_ucbif_par_err => [:u_dffrl_sif_ucbif_par_err, :din]
  port :clk => [:u_dffrl_sif_ucbif_par_err, :clk]
  port :rst_l => [:u_dffrl_sif_ucbif_par_err, :rst_l]
  port [:u_dffrl_sif_ucbif_par_err, :q] => :sif_ucbif_par_err

  instance :u_dffrl_jbi_io_ssi_mosi, DffrlNs20, SIZE: 1
  port :next_jbi_io_ssi_mosi => [:u_dffrl_jbi_io_ssi_mosi, :din]
  port :clk => [:u_dffrl_jbi_io_ssi_mosi, :clk]
  port :rst_l => [:u_dffrl_jbi_io_ssi_mosi, :rst_l]
  port [:u_dffrl_jbi_io_ssi_mosi, :q] => :jbi_io_ssi_mosi

  instance :u_dffrle_rw, DffrleNs28, SIZE: 1
  port :next_rw => [:u_dffrle_rw, :din]
  port :rst_l => [:u_dffrle_rw, :rst_l]
  port :rw_en => [:u_dffrle_rw, :en]
  port :clk => [:u_dffrle_rw, :clk]
  port [:u_dffrle_rw, :q] => :rw

  instance :u_dffrle_size, DffrleNs34, SIZE: 2
  port :next_size => [:u_dffrle_size, :din]
  port :rst_l => [:u_dffrle_size, :rst_l]
  port :size_en => [:u_dffrle_size, :en]
  port :clk => [:u_dffrle_size, :clk]
  port [:u_dffrle_size, :q] => :size

  instance :u_dffrle_wdata, DffrleNs194, SIZE: 64
  port :next_wdata => [:u_dffrle_wdata, :din]
  port :rst_l => [:u_dffrle_wdata, :rst_l]
  port :wdata_en => [:u_dffrle_wdata, :en]
  port :clk => [:u_dffrle_wdata, :clk]
  port [:u_dffrle_wdata, :q] => :wdata

  instance :u_dffrle_wdata_sel, DffrleNs52, SIZE: 3
  port :next_wdata_sel => [:u_dffrle_wdata_sel, :din]
  port :rst_l => [:u_dffrle_wdata_sel, :rst_l]
  port :wdata_sel_en => [:u_dffrle_wdata_sel, :en]
  port :clk => [:u_dffrle_wdata_sel, :clk]
  port [:u_dffrle_wdata_sel, :q] => :wdata_sel

  instance :u_dffrle_sif_ucbif_rdata, DffrleNs194, SIZE: 64
  port :next_sif_ucbif_rdata => [:u_dffrle_sif_ucbif_rdata, :din]
  port :rst_l => [:u_dffrle_sif_ucbif_rdata, :rst_l]
  port :sif_ucbif_rdata_en => [:u_dffrle_sif_ucbif_rdata, :en]
  port :clk => [:u_dffrle_sif_ucbif_rdata, :clk]
  port [:u_dffrle_sif_ucbif_rdata, :q] => :sif_ucbif_rdata

  instance :u_dffrle_par, DffrleNs28, SIZE: 1
  port :next_par => [:u_dffrle_par, :din]
  port :par_rst_l => [:u_dffrle_par, :rst_l]
  port :par_en => [:u_dffrle_par, :en]
  port :clk => [:u_dffrle_par, :clk]
  port [:u_dffrle_par, :q] => :par

  instance :u_dffrle_timeout_cnt, DffrleNs54, SIZE: 24
  port :next_timeout_cnt => [:u_dffrle_timeout_cnt, :din]
  port :timeout_cnt_rst_l => [:u_dffrle_timeout_cnt, :rst_l]
  port :timeout_cnt_en => [:u_dffrle_timeout_cnt, :en]
  port :clk => [:u_dffrle_timeout_cnt, :clk]
  port [:u_dffrle_timeout_cnt, :q] => :timeout_cnt

  behavior do
    sif_ucbif_busy <= ((((ssi_sm != lit(0, width: 3)) | sif_ucbif_rdata_vld) | sif_ucbif_timeout) | (~sck_posedge_d1))
    req_info_en <= (ucbif_sif_vld & (~sif_ucbif_busy))
    next_wdata <= ucbif_sif_wdata
    wdata_en <= req_info_en
    next_wdata_sel <= ucbif_sif_addr[2..0]
    wdata_sel_en <= req_info_en
    next_size <= ucbif_sif_size
    size_en <= req_info_en
    next_rw <= ucbif_sif_rw
    rw_en <= req_info_en
    ssi_sm_rst_l <= (rst_l & (~sif_ucbif_timeout))
    _next_ssi_sm_1 = ((((size == lit(0, width: 2)) & sck_cyc_cnt[3]) | ((size == lit(1, width: 2)) & sck_cyc_cnt[4])) | ((size == lit(2, width: 2)) & sck_cyc_cnt[5]))
    _next_ssi_sm_2 = mux((_next_ssi_sm_1 | ((size == lit(3, width: 2)) & sck_cyc_cnt[6])), lit(5, width: 3), lit(3, width: 3))
    _next_ssi_sm_3 = mux((sck_posedge & io_jbi_ssi_miso_ff), mux(rw, lit(6, width: 3), lit(2, width: 3)), mux(sif_ucbif_timeout, lit(0, width: 3), lit(7, width: 3)))
    _next_ssi_sm_4 = mux((_next_ssi_sm_1 | ((size == lit(3, width: 2)) & sck_cyc_cnt[6])), lit(2, width: 3), lit(6, width: 3))
    next_ssi_sm <= case_expr(ssi_sm, {
      0 => mux((ucbif_sif_vld & sck_posedge_d1), lit(1, width: 3), lit(0, width: 3)),
      1 => mux(sck_cyc_cnt[5], mux(rw, lit(5, width: 3), lit(3, width: 3)), lit(1, width: 3)),
      3 => _next_ssi_sm_2,
      5 => mux(sck_cyc_cnt[0], lit(7, width: 3), lit(5, width: 3)),
      7 => _next_ssi_sm_3,
      6 => _next_ssi_sm_4,
      2 => mux(sck_cyc_cnt[0], lit(0, width: 3), lit(2, width: 3))
    }, default: lit(0, width: 3), width: 3)
    sck_posedge_d1 <= ((~ctu_jbi_ssiclk_d1) & ctu_jbi_ssiclk_ff)
    sck_negedge_d1 <= (ctu_jbi_ssiclk_d1 & (~ctu_jbi_ssiclk_ff))
    sck_posedge <= sck_negedge_d2
    sck_cyc_cnt_rst_l <= (rst_l & (ssi_sm == next_ssi_sm))
    _next_sck_cyc_cnt_5 = ((((ssi_sm == lit(6, width: 3)) | (ssi_sm == lit(2, width: 3))) & sck_negedge_d1) | ((~((ssi_sm == lit(6, width: 3)) | (ssi_sm == lit(2, width: 3)))) & sck_posedge))
    next_sck_cyc_cnt <= mux(_next_sck_cyc_cnt_5, (sck_cyc_cnt + lit(1, width: 7)).resize(7), sck_cyc_cnt)
    next_jbi_io_ssi_sck <= ctu_jbi_ssiclk_ff
    mosi_shreg_din <= mux((ssi_sm == lit(0, width: 3)), cat(lit(1, width: 1).replicate(33), ssi_req), wdata)
    mosi_load_n <= (~((ssi_sm == lit(0, width: 3)) | (((ssi_sm == lit(1, width: 3)) & sck_cyc_cnt[5]) & (~rw))))
    mosi_shift_n <= (~(sck_posedge_d1 & ((ssi_sm == lit(1, width: 3)) | (ssi_sm == lit(3, width: 3)))))
    mosi_wdata_bit <= case_expr(wdata_sel, {
      0 => mosi_shreg7_p_out[7],
      1 => mosi_shreg6_p_out[7],
      2 => mosi_shreg5_p_out[7],
      3 => mosi_shreg4_p_out[7],
      4 => mosi_shreg3_p_out[7],
      5 => mosi_shreg2_p_out[7],
      6 => mosi_shreg1_p_out[7],
      7 => mosi_shreg0_p_out[7]
    }, default: lit(0, width: 1), width: 1)
    _par_en_6 = (sck_posedge & (((ssi_sm == lit(7, width: 3)) | (ssi_sm == lit(6, width: 3))) | (ssi_sm == lit(2, width: 3))))
    par_en <= ((sck_posedge_d1 & ((ssi_sm == lit(1, width: 3)) | (ssi_sm == lit(3, width: 3)))) | _par_en_6)
    _par_rst_l_7 = ((ssi_sm == lit(0, width: 3)) | ((ssi_sm == lit(7, width: 3)) & (~(sck_posedge & io_jbi_ssi_miso_ff))))
    par_rst_l <= (rst_l & (~_par_rst_l_7))
    _next_par_8 = mux((((ssi_sm == lit(7, width: 3)) | (ssi_sm == lit(6, width: 3))) | (ssi_sm == lit(2, width: 3))), (par ^ io_jbi_ssi_miso_ff), lit(0, width: 1))
    next_par <= mux(((ssi_sm == lit(1, width: 3)) | (ssi_sm == lit(3, width: 3))), (par ^ next_jbi_io_ssi_mosi), _next_par_8)
    next_jbi_io_ssi_mosi <= case_expr(ssi_sm, {
      1 => mosi_shreg3_p_out[7],
      3 => mosi_wdata_bit,
      5 => par
    }, default: lit(0, width: 1), width: 1)
    mosi_shreg0_s_in <= lit(0, width: 1)
    mosi_shreg1_s_in <= mosi_shreg0_p_out[7]
    mosi_shreg2_s_in <= mosi_shreg1_p_out[7]
    mosi_shreg3_s_in <= mosi_shreg2_p_out[7]
    mosi_shreg4_s_in <= mosi_shreg3_p_out[7]
    mosi_shreg5_s_in <= mosi_shreg4_p_out[7]
    mosi_shreg6_s_in <= mosi_shreg5_p_out[7]
    mosi_shreg7_s_in <= mosi_shreg6_p_out[7]
    mosi_shreg0_p_in <= mosi_shreg_din[7..0]
    mosi_shreg1_p_in <= mosi_shreg_din[15..8]
    mosi_shreg2_p_in <= mosi_shreg_din[23..16]
    mosi_shreg3_p_in <= mosi_shreg_din[31..24]
    mosi_shreg4_p_in <= mosi_shreg_din[39..32]
    mosi_shreg5_p_in <= mosi_shreg_din[47..40]
    mosi_shreg6_p_in <= mosi_shreg_din[55..48]
    mosi_shreg7_p_in <= mosi_shreg_din[63..56]
    rdata_shift_n <= (~((ssi_sm == lit(6, width: 3)) & sck_posedge))
    sif_ucbif_rdata_en <= (ssi_sm == lit(2, width: 3))
    next_sif_ucbif_rdata <= case_expr(size, {
      0 => rdata_shreg[7..0].replicate(8),
      1 => rdata_shreg[15..0].replicate(4),
      2 => rdata_shreg[31..0].replicate(2),
      3 => rdata_shreg
    }, default: lit(0, width: 64), width: 64)
    next_sif_ucbif_rdata_vld <= ((ack_par_rdy & rw) | (sif_ucbif_rdata_vld & (~ucbif_sif_rdata_accpt)))
    timeout_cnt_en <= (ssi_sm == lit(7, width: 3))
    timeout_cnt_rst_l <= (rst_l & (ssi_sm == lit(7, width: 3)))
    next_timeout_cnt <= (timeout_cnt + lit(1, width: 24)).resize(24)
    sif_ucbif_timeout_rst_l <= (rst_l & (~ucbif_sif_timeout_accpt))
    next_sif_ucbif_timeout <= (sif_ucbif_timeout | (timeout_cnt == ucbif_sif_timeval))
    sif_ucbif_timeout_rw <= rw
    ack_par_rdy <= ((ssi_sm == lit(2, width: 3)) & (next_ssi_sm != lit(2, width: 3)))
    next_sif_ucbif_par_err <= ((ack_par_rdy & next_par) | ((sif_ucbif_par_err & sif_ucbif_rdata_vld) & (~ucbif_sif_rdata_accpt)))
    u_rdata_shreg_d_in <= lit(0, width: 64)
    ssi_req <= cat(ucbif_sif_rw, ucbif_sif_size, ucbif_sif_addr)
  end
end
