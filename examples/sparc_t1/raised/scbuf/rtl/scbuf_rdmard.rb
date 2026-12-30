# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: scbuf_rdmard.v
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

# design/sys/iop/scbuf/rtl/scbuf_rdmard.v:24 (fixed configuration)
class ScbufRdmard < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "scbuf_rdmard"
  end

  output :so
  output :scdata_scbuf_decc_out_c7_buf, width: 624
  output :scbuf_jbi_ctag_vld
  output :scbuf_jbi_data, width: 32
  output :scbuf_jbi_ue_err
  output :scbuf_sctag_rdma_uerr_c10
  output :scbuf_sctag_rdma_cerr_c10
  input :rclk
  input :se
  input :si
  input :sctag_scbuf_ctag_en_c7
  input :sctag_scbuf_ctag_c7, width: 15
  input :sctag_scbuf_req_en_c7
  input :scdata_scbuf_decc_out_c7, width: 624
  input :sctag_scbuf_word_c7, width: 4
  input :sctag_scbuf_word_vld_c7

  wire :en_clk_ctag
  wire :sctag_scbuf_req_en_c8
  wire :sctag_scbuf_req_en_c9
  wire :sctag_scbuf_req_en_c10
  wire :sctag_scbuf_ctag_c8, width: 15
  wire :sctag_scbuf_ctag_c9, width: 15
  wire :io_read_c8
  wire :sctag_scbuf_we_c8
  wire :en_clk_data
  wire :scdata_scbuf_decc_out_c8, width: 624
  wire :scdata_scbuf_decc_out_c9, width: 624
  wire :scdata_scbuf_decc_out_c10, width: 39
  wire :scdata_scbuf_dat_out_c10, width: 32
  wire :data_ctag_mux_out_c9, width: 32
  wire :data_ctag_mux_out_c10, width: 32
  wire :sctag_scbuf_word_c8, width: 4
  wire :sctag_scbuf_word_c9, width: 4
  wire :sctag_scbuf_word_vld_c8
  wire :sctag_scbuf_word_vld_c9
  wire :sctag_scbuf_word_vld_c10
  wire :sel_in0
  wire :sel_in1
  wire :sel_in2
  wire :sel_in3
  wire :sel_in4
  wire :sel_in5
  wire :sel_in6
  wire :sel_in7
  wire :scdata_scbuf_decc_out_c9_4t1, width: 156
  wire :scdata_scbuf_decc_out_c9_16t1, width: 39
  wire :check0_c10, width: 6
  wire :parity0_c10
  wire :rdmard_uncorr_err_c10
  wire :rdmard_uncorr_err_c11
  wire :rdmard_corr_err_c10
  wire :rdmard_corr_err_c11
  wire :word_c9, width: 2
  wire :clk_buf_ctag_enb_l
  wire :clk_buf_ctag_tmb_l
  wire :ff_sctag_scbuf_ctag_c8_q, width: 15
  wire :ff_sctag_scbuf_ctag_c8_se
  wire :ff_sctag_scbuf_ctag_c8_si, width: 15
  wire :ff_sctag_scbuf_ctag_c9_q, width: 15
  wire :ff_sctag_scbuf_ctag_c9_se
  wire :ff_sctag_scbuf_ctag_c9_si, width: 15
  wire :clk_buf_data_enb_l
  wire :clk_buf_data_tmb_l
  wire :ff_sctag_scbuf_req_en_c8_se
  wire :ff_sctag_scbuf_req_en_c8_si
  wire :ff_sctag_scbuf_req_en_c9_se
  wire :ff_sctag_scbuf_req_en_c9_si
  wire :ff_sctag_scbuf_req_en_c10_se
  wire :ff_sctag_scbuf_req_en_c10_si
  wire :ff_sctag_scbuf_word_vld_c8_se
  wire :ff_sctag_scbuf_word_vld_c8_si
  wire :ff_sctag_scbuf_word_vld_c9_se
  wire :ff_sctag_scbuf_word_vld_c9_si
  wire :ff_sctag_scbuf_word_vld_c10_se
  wire :ff_sctag_scbuf_word_vld_c10_si
  wire :ff_scdata_scbuf_decc_out_c9_q, width: 624
  wire :ff_scdata_scbuf_decc_out_c9_se
  wire :ff_scdata_scbuf_decc_out_c9_si, width: 624
  wire :ff_sctag_scbuf_word_c8_q, width: 4
  wire :ff_sctag_scbuf_word_c8_se
  wire :ff_sctag_scbuf_word_c8_si, width: 4
  wire :ff_sctag_scbuf_word_c9_q, width: 4
  wire :ff_sctag_scbuf_word_c9_se
  wire :ff_sctag_scbuf_word_c9_si, width: 4
  wire :mux_scdata_scbuf_decc_out_r_dout, width: 78
  wire :mux_scdata_scbuf_decc_out_r_in0, width: 78
  wire :mux_scdata_scbuf_decc_out_r_in1, width: 78
  wire :mux_scdata_scbuf_decc_out_r_in2, width: 78
  wire :mux_scdata_scbuf_decc_out_r_in3, width: 78
  wire :mux_scdata_scbuf_decc_out_l_dout, width: 78
  wire :mux_scdata_scbuf_decc_out_l_in0, width: 78
  wire :mux_scdata_scbuf_decc_out_l_in1, width: 78
  wire :mux_scdata_scbuf_decc_out_l_in2, width: 78
  wire :mux_scdata_scbuf_decc_out_l_in3, width: 78
  wire :mux_scdata_scbuf_decc_out_dout, width: 39
  wire :mux_scdata_scbuf_decc_out_in0, width: 39
  wire :mux_scdata_scbuf_decc_out_in1, width: 39
  wire :mux_scdata_scbuf_decc_out_in2, width: 39
  wire :mux_scdata_scbuf_decc_out_in3, width: 39
  wire :ff_scdata_scbuf_decc_out_c10_q, width: 39
  wire :ff_scdata_scbuf_decc_out_c10_se
  wire :ff_scdata_scbuf_decc_out_c10_si, width: 39
  wire :u_ecctree_39b_dout, width: 32
  wire :u_ecctree_39b_cflag, width: 6
  wire :u_ecctree_39b_parity, width: 7
  wire :u_ecctree_39b_din, width: 32
  wire :mux_data_ctag_c9_dout, width: 32
  wire :mux_data_ctag_c9_in1, width: 32
  wire :mux_data_ctag_c9_sel0
  wire :ff_data_ctag_mux_out_c10_q, width: 32
  wire :ff_data_ctag_mux_out_c10_se
  wire :ff_data_ctag_mux_out_c10_si, width: 32
  wire :ff_rdmard_uncorr_err_c11_se
  wire :ff_rdmard_uncorr_err_c11_si
  wire :ff_rdmard_corr_err_c11_se
  wire :ff_rdmard_corr_err_c11_si

  instance :clk_buf_ctag, ClkenBuf
  port [:clk_buf_ctag, :clk] => :en_clk_ctag
  port :rclk => [:clk_buf_ctag, :rclk]
  port :clk_buf_ctag_enb_l => [:clk_buf_ctag, :enb_l]
  port :clk_buf_ctag_tmb_l => [:clk_buf_ctag, :tmb_l]

  instance :ff_sctag_scbuf_ctag_c8, DffS71, SIZE: 15
  port :sctag_scbuf_ctag_c7 => [:ff_sctag_scbuf_ctag_c8, :din]
  port :en_clk_ctag => [:ff_sctag_scbuf_ctag_c8, :clk]
  port [:ff_sctag_scbuf_ctag_c8, :q] => :ff_sctag_scbuf_ctag_c8_q
  port :ff_sctag_scbuf_ctag_c8_se => [:ff_sctag_scbuf_ctag_c8, :se]
  port :ff_sctag_scbuf_ctag_c8_si => [:ff_sctag_scbuf_ctag_c8, :si]

  instance :ff_sctag_scbuf_ctag_c9, DffS71, SIZE: 15
  port :sctag_scbuf_ctag_c8 => [:ff_sctag_scbuf_ctag_c9, :din]
  port :rclk => [:ff_sctag_scbuf_ctag_c9, :clk]
  port [:ff_sctag_scbuf_ctag_c9, :q] => :ff_sctag_scbuf_ctag_c9_q
  port :ff_sctag_scbuf_ctag_c9_se => [:ff_sctag_scbuf_ctag_c9, :se]
  port :ff_sctag_scbuf_ctag_c9_si => [:ff_sctag_scbuf_ctag_c9, :si]

  instance :clk_buf_data, ClkenBuf
  port [:clk_buf_data, :clk] => :en_clk_data
  port :rclk => [:clk_buf_data, :rclk]
  port :clk_buf_data_enb_l => [:clk_buf_data, :enb_l]
  port :clk_buf_data_tmb_l => [:clk_buf_data, :tmb_l]

  instance :ff_sctag_scbuf_req_en_c8, DffS0, SIZE: 1
  port :sctag_scbuf_req_en_c7 => [:ff_sctag_scbuf_req_en_c8, :din]
  port :rclk => [:ff_sctag_scbuf_req_en_c8, :clk]
  port [:ff_sctag_scbuf_req_en_c8, :q] => :sctag_scbuf_req_en_c8
  port :ff_sctag_scbuf_req_en_c8_se => [:ff_sctag_scbuf_req_en_c8, :se]
  port :ff_sctag_scbuf_req_en_c8_si => [:ff_sctag_scbuf_req_en_c8, :si]

  instance :ff_sctag_scbuf_req_en_c9, DffS0, SIZE: 1
  port :sctag_scbuf_req_en_c8 => [:ff_sctag_scbuf_req_en_c9, :din]
  port :rclk => [:ff_sctag_scbuf_req_en_c9, :clk]
  port [:ff_sctag_scbuf_req_en_c9, :q] => :sctag_scbuf_req_en_c9
  port :ff_sctag_scbuf_req_en_c9_se => [:ff_sctag_scbuf_req_en_c9, :se]
  port :ff_sctag_scbuf_req_en_c9_si => [:ff_sctag_scbuf_req_en_c9, :si]

  instance :ff_sctag_scbuf_req_en_c10, DffS0, SIZE: 1
  port :sctag_scbuf_req_en_c9 => [:ff_sctag_scbuf_req_en_c10, :din]
  port :rclk => [:ff_sctag_scbuf_req_en_c10, :clk]
  port [:ff_sctag_scbuf_req_en_c10, :q] => :sctag_scbuf_req_en_c10
  port :ff_sctag_scbuf_req_en_c10_se => [:ff_sctag_scbuf_req_en_c10, :se]
  port :ff_sctag_scbuf_req_en_c10_si => [:ff_sctag_scbuf_req_en_c10, :si]

  instance :ff_sctag_scbuf_word_vld_c8, DffS0, SIZE: 1
  port :sctag_scbuf_word_vld_c7 => [:ff_sctag_scbuf_word_vld_c8, :din]
  port :rclk => [:ff_sctag_scbuf_word_vld_c8, :clk]
  port [:ff_sctag_scbuf_word_vld_c8, :q] => :sctag_scbuf_word_vld_c8
  port :ff_sctag_scbuf_word_vld_c8_se => [:ff_sctag_scbuf_word_vld_c8, :se]
  port :ff_sctag_scbuf_word_vld_c8_si => [:ff_sctag_scbuf_word_vld_c8, :si]

  instance :ff_sctag_scbuf_word_vld_c9, DffS0, SIZE: 1
  port :sctag_scbuf_word_vld_c8 => [:ff_sctag_scbuf_word_vld_c9, :din]
  port :rclk => [:ff_sctag_scbuf_word_vld_c9, :clk]
  port [:ff_sctag_scbuf_word_vld_c9, :q] => :sctag_scbuf_word_vld_c9
  port :ff_sctag_scbuf_word_vld_c9_se => [:ff_sctag_scbuf_word_vld_c9, :se]
  port :ff_sctag_scbuf_word_vld_c9_si => [:ff_sctag_scbuf_word_vld_c9, :si]

  instance :ff_sctag_scbuf_word_vld_c10, DffS0, SIZE: 1
  port :sctag_scbuf_word_vld_c9 => [:ff_sctag_scbuf_word_vld_c10, :din]
  port :rclk => [:ff_sctag_scbuf_word_vld_c10, :clk]
  port [:ff_sctag_scbuf_word_vld_c10, :q] => :sctag_scbuf_word_vld_c10
  port :ff_sctag_scbuf_word_vld_c10_se => [:ff_sctag_scbuf_word_vld_c10, :se]
  port :ff_sctag_scbuf_word_vld_c10_si => [:ff_sctag_scbuf_word_vld_c10, :si]

  instance :ff_scdata_scbuf_decc_out_c9, DffS72, SIZE: 624
  port :scdata_scbuf_decc_out_c8 => [:ff_scdata_scbuf_decc_out_c9, :din]
  port :en_clk_data => [:ff_scdata_scbuf_decc_out_c9, :clk]
  port [:ff_scdata_scbuf_decc_out_c9, :q] => :ff_scdata_scbuf_decc_out_c9_q
  port :ff_scdata_scbuf_decc_out_c9_se => [:ff_scdata_scbuf_decc_out_c9, :se]
  port :ff_scdata_scbuf_decc_out_c9_si => [:ff_scdata_scbuf_decc_out_c9, :si]

  instance :ff_sctag_scbuf_word_c8, DffS73, SIZE: 4
  port :sctag_scbuf_word_c7 => [:ff_sctag_scbuf_word_c8, :din]
  port :rclk => [:ff_sctag_scbuf_word_c8, :clk]
  port [:ff_sctag_scbuf_word_c8, :q] => :ff_sctag_scbuf_word_c8_q
  port :ff_sctag_scbuf_word_c8_se => [:ff_sctag_scbuf_word_c8, :se]
  port :ff_sctag_scbuf_word_c8_si => [:ff_sctag_scbuf_word_c8, :si]

  instance :ff_sctag_scbuf_word_c9, DffS73, SIZE: 4
  port :sctag_scbuf_word_c8 => [:ff_sctag_scbuf_word_c9, :din]
  port :rclk => [:ff_sctag_scbuf_word_c9, :clk]
  port [:ff_sctag_scbuf_word_c9, :q] => :ff_sctag_scbuf_word_c9_q
  port :ff_sctag_scbuf_word_c9_se => [:ff_sctag_scbuf_word_c9, :se]
  port :ff_sctag_scbuf_word_c9_si => [:ff_sctag_scbuf_word_c9, :si]

  instance :mux_scdata_scbuf_decc_out_r, Mux4ds, SIZE: 78
  port [:mux_scdata_scbuf_decc_out_r, :dout] => :mux_scdata_scbuf_decc_out_r_dout
  port :mux_scdata_scbuf_decc_out_r_in0 => [:mux_scdata_scbuf_decc_out_r, :in0]
  port :mux_scdata_scbuf_decc_out_r_in1 => [:mux_scdata_scbuf_decc_out_r, :in1]
  port :mux_scdata_scbuf_decc_out_r_in2 => [:mux_scdata_scbuf_decc_out_r, :in2]
  port :mux_scdata_scbuf_decc_out_r_in3 => [:mux_scdata_scbuf_decc_out_r, :in3]
  port :sel_in3 => [:mux_scdata_scbuf_decc_out_r, :sel0]
  port :sel_in2 => [:mux_scdata_scbuf_decc_out_r, :sel1]
  port :sel_in1 => [:mux_scdata_scbuf_decc_out_r, :sel2]
  port :sel_in0 => [:mux_scdata_scbuf_decc_out_r, :sel3]

  instance :mux_scdata_scbuf_decc_out_l, Mux4ds, SIZE: 78
  port [:mux_scdata_scbuf_decc_out_l, :dout] => :mux_scdata_scbuf_decc_out_l_dout
  port :mux_scdata_scbuf_decc_out_l_in0 => [:mux_scdata_scbuf_decc_out_l, :in0]
  port :mux_scdata_scbuf_decc_out_l_in1 => [:mux_scdata_scbuf_decc_out_l, :in1]
  port :mux_scdata_scbuf_decc_out_l_in2 => [:mux_scdata_scbuf_decc_out_l, :in2]
  port :mux_scdata_scbuf_decc_out_l_in3 => [:mux_scdata_scbuf_decc_out_l, :in3]
  port :sel_in3 => [:mux_scdata_scbuf_decc_out_l, :sel0]
  port :sel_in2 => [:mux_scdata_scbuf_decc_out_l, :sel1]
  port :sel_in1 => [:mux_scdata_scbuf_decc_out_l, :sel2]
  port :sel_in0 => [:mux_scdata_scbuf_decc_out_l, :sel3]

  instance :mux_scdata_scbuf_decc_out, Mux4ds74, SIZE: 39
  port [:mux_scdata_scbuf_decc_out, :dout] => :mux_scdata_scbuf_decc_out_dout
  port :mux_scdata_scbuf_decc_out_in0 => [:mux_scdata_scbuf_decc_out, :in0]
  port :mux_scdata_scbuf_decc_out_in1 => [:mux_scdata_scbuf_decc_out, :in1]
  port :mux_scdata_scbuf_decc_out_in2 => [:mux_scdata_scbuf_decc_out, :in2]
  port :mux_scdata_scbuf_decc_out_in3 => [:mux_scdata_scbuf_decc_out, :in3]
  port :sel_in7 => [:mux_scdata_scbuf_decc_out, :sel0]
  port :sel_in6 => [:mux_scdata_scbuf_decc_out, :sel1]
  port :sel_in5 => [:mux_scdata_scbuf_decc_out, :sel2]
  port :sel_in4 => [:mux_scdata_scbuf_decc_out, :sel3]

  instance :ff_scdata_scbuf_decc_out_c10, DffS2, SIZE: 39
  port :scdata_scbuf_decc_out_c9_16t1 => [:ff_scdata_scbuf_decc_out_c10, :din]
  port :rclk => [:ff_scdata_scbuf_decc_out_c10, :clk]
  port [:ff_scdata_scbuf_decc_out_c10, :q] => :ff_scdata_scbuf_decc_out_c10_q
  port :ff_scdata_scbuf_decc_out_c10_se => [:ff_scdata_scbuf_decc_out_c10, :se]
  port :ff_scdata_scbuf_decc_out_c10_si => [:ff_scdata_scbuf_decc_out_c10, :si]

  instance :u_ecctree_39b, ZzeccSctagEcc39
  port [:u_ecctree_39b, :dout] => :u_ecctree_39b_dout
  port [:u_ecctree_39b, :cflag] => :u_ecctree_39b_cflag
  port [:u_ecctree_39b, :pflag] => :parity0_c10
  port :u_ecctree_39b_parity => [:u_ecctree_39b, :parity]
  port :u_ecctree_39b_din => [:u_ecctree_39b, :din]

  instance :mux_data_ctag_c9, Mux2ds75, SIZE: 32
  port [:mux_data_ctag_c9, :dout] => :mux_data_ctag_c9_dout
  port :scdata_scbuf_dat_out_c10 => [:mux_data_ctag_c9, :in0]
  port :mux_data_ctag_c9_in1 => [:mux_data_ctag_c9, :in1]
  port :mux_data_ctag_c9_sel0 => [:mux_data_ctag_c9, :sel0]
  port :sctag_scbuf_req_en_c9 => [:mux_data_ctag_c9, :sel1]

  instance :ff_data_ctag_mux_out_c10, DffS3, SIZE: 32
  port :data_ctag_mux_out_c9 => [:ff_data_ctag_mux_out_c10, :din]
  port :rclk => [:ff_data_ctag_mux_out_c10, :clk]
  port [:ff_data_ctag_mux_out_c10, :q] => :ff_data_ctag_mux_out_c10_q
  port :ff_data_ctag_mux_out_c10_se => [:ff_data_ctag_mux_out_c10, :se]
  port :ff_data_ctag_mux_out_c10_si => [:ff_data_ctag_mux_out_c10, :si]

  instance :ff_rdmard_uncorr_err_c11, DffS0, SIZE: 1
  port :rdmard_uncorr_err_c10 => [:ff_rdmard_uncorr_err_c11, :din]
  port :rclk => [:ff_rdmard_uncorr_err_c11, :clk]
  port [:ff_rdmard_uncorr_err_c11, :q] => :rdmard_uncorr_err_c11
  port :ff_rdmard_uncorr_err_c11_se => [:ff_rdmard_uncorr_err_c11, :se]
  port :ff_rdmard_uncorr_err_c11_si => [:ff_rdmard_uncorr_err_c11, :si]

  instance :ff_rdmard_corr_err_c11, DffS0, SIZE: 1
  port :rdmard_corr_err_c10 => [:ff_rdmard_corr_err_c11, :din]
  port :rclk => [:ff_rdmard_corr_err_c11, :clk]
  port [:ff_rdmard_corr_err_c11, :q] => :rdmard_corr_err_c11
  port :ff_rdmard_corr_err_c11_se => [:ff_rdmard_corr_err_c11, :se]
  port :ff_rdmard_corr_err_c11_si => [:ff_rdmard_corr_err_c11, :si]

  behavior do
    io_read_c8 <= sctag_scbuf_ctag_c8[12]
    sctag_scbuf_we_c8 <= (io_read_c8 & sctag_scbuf_req_en_c8)
    scdata_scbuf_decc_out_c7_buf <= scdata_scbuf_decc_out_c7
    scdata_scbuf_decc_out_c8 <= scdata_scbuf_decc_out_c7
    sel_in0 <= (sctag_scbuf_word_c9[2..1] == lit(0, width: 2))
    sel_in1 <= (sctag_scbuf_word_c9[2..1] == lit(1, width: 2))
    sel_in2 <= (sctag_scbuf_word_c9[2..1] == lit(2, width: 2))
    sel_in3 <= (~((sel_in0 | sel_in1) | sel_in2))
    word_c9 <= cat(sctag_scbuf_word_c9[3], sctag_scbuf_word_c9[0])
    sel_in4 <= (word_c9 == lit(0, width: 2))
    sel_in5 <= (word_c9 == lit(1, width: 2))
    sel_in6 <= (word_c9 == lit(2, width: 2))
    sel_in7 <= (~((sel_in4 | sel_in5) | sel_in6))
    rdmard_uncorr_err_c10 <= (sctag_scbuf_word_vld_c10 & (reduce_or(check0_c10) & (~parity0_c10)))
    rdmard_corr_err_c10 <= (sctag_scbuf_word_vld_c10 & parity0_c10)
    scbuf_jbi_ctag_vld <= sctag_scbuf_req_en_c10
    scbuf_jbi_data <= data_ctag_mux_out_c10
    scbuf_jbi_ue_err <= rdmard_uncorr_err_c11
    scbuf_sctag_rdma_uerr_c10 <= rdmard_uncorr_err_c11
    scbuf_sctag_rdma_cerr_c10 <= rdmard_corr_err_c11
    clk_buf_ctag_enb_l <= (~sctag_scbuf_ctag_en_c7)
    clk_buf_ctag_tmb_l <= (~se)
    sctag_scbuf_ctag_c8 <= ff_sctag_scbuf_ctag_c8_q
    ff_sctag_scbuf_ctag_c8_se <= lit(0, width: 1)
    ff_sctag_scbuf_ctag_c8_si <= lit(0, width: 15)
    sctag_scbuf_ctag_c9 <= ff_sctag_scbuf_ctag_c9_q
    ff_sctag_scbuf_ctag_c9_se <= lit(0, width: 1)
    ff_sctag_scbuf_ctag_c9_si <= lit(0, width: 15)
    clk_buf_data_enb_l <= (~sctag_scbuf_we_c8)
    clk_buf_data_tmb_l <= (~se)
    ff_sctag_scbuf_req_en_c8_se <= lit(0, width: 1)
    ff_sctag_scbuf_req_en_c8_si <= lit(0, width: 1)
    ff_sctag_scbuf_req_en_c9_se <= lit(0, width: 1)
    ff_sctag_scbuf_req_en_c9_si <= lit(0, width: 1)
    ff_sctag_scbuf_req_en_c10_se <= lit(0, width: 1)
    ff_sctag_scbuf_req_en_c10_si <= lit(0, width: 1)
    ff_sctag_scbuf_word_vld_c8_se <= lit(0, width: 1)
    ff_sctag_scbuf_word_vld_c8_si <= lit(0, width: 1)
    ff_sctag_scbuf_word_vld_c9_se <= lit(0, width: 1)
    ff_sctag_scbuf_word_vld_c9_si <= lit(0, width: 1)
    ff_sctag_scbuf_word_vld_c10_se <= lit(0, width: 1)
    ff_sctag_scbuf_word_vld_c10_si <= lit(0, width: 1)
    scdata_scbuf_decc_out_c9 <= ff_scdata_scbuf_decc_out_c9_q
    ff_scdata_scbuf_decc_out_c9_se <= lit(0, width: 1)
    ff_scdata_scbuf_decc_out_c9_si <= lit(0, width: 624)
    sctag_scbuf_word_c8 <= ff_sctag_scbuf_word_c8_q
    ff_sctag_scbuf_word_c8_se <= lit(0, width: 1)
    ff_sctag_scbuf_word_c8_si <= lit(0, width: 4)
    sctag_scbuf_word_c9 <= ff_sctag_scbuf_word_c9_q
    ff_sctag_scbuf_word_c9_se <= lit(0, width: 1)
    ff_sctag_scbuf_word_c9_si <= lit(0, width: 4)
    mux_scdata_scbuf_decc_out_r_in0 <= scdata_scbuf_decc_out_c9[77..0]
    mux_scdata_scbuf_decc_out_r_in1 <= scdata_scbuf_decc_out_c9[155..78]
    mux_scdata_scbuf_decc_out_r_in2 <= scdata_scbuf_decc_out_c9[233..156]
    mux_scdata_scbuf_decc_out_r_in3 <= scdata_scbuf_decc_out_c9[311..234]
    mux_scdata_scbuf_decc_out_l_in0 <= scdata_scbuf_decc_out_c9[389..312]
    mux_scdata_scbuf_decc_out_l_in1 <= scdata_scbuf_decc_out_c9[467..390]
    mux_scdata_scbuf_decc_out_l_in2 <= scdata_scbuf_decc_out_c9[545..468]
    mux_scdata_scbuf_decc_out_l_in3 <= scdata_scbuf_decc_out_c9[623..546]
    scdata_scbuf_decc_out_c9_16t1 <= mux_scdata_scbuf_decc_out_dout
    mux_scdata_scbuf_decc_out_in0 <= mux_scdata_scbuf_decc_out_r_dout[38..0]
    mux_scdata_scbuf_decc_out_in1 <= mux_scdata_scbuf_decc_out_r_dout[77..39]
    mux_scdata_scbuf_decc_out_in2 <= mux_scdata_scbuf_decc_out_l_dout[38..0]
    mux_scdata_scbuf_decc_out_in3 <= mux_scdata_scbuf_decc_out_l_dout[77..39]
    scdata_scbuf_decc_out_c10 <= ff_scdata_scbuf_decc_out_c10_q
    ff_scdata_scbuf_decc_out_c10_se <= lit(0, width: 1)
    ff_scdata_scbuf_decc_out_c10_si <= lit(0, width: 39)
    scdata_scbuf_dat_out_c10 <= u_ecctree_39b_dout
    check0_c10 <= u_ecctree_39b_cflag
    u_ecctree_39b_parity <= scdata_scbuf_decc_out_c10[6..0]
    u_ecctree_39b_din <= scdata_scbuf_decc_out_c10[38..7]
    data_ctag_mux_out_c9 <= mux_data_ctag_c9_dout
    mux_data_ctag_c9_in1 <= cat(lit(0, width: 17), sctag_scbuf_ctag_c9)
    mux_data_ctag_c9_sel0 <= (~sctag_scbuf_req_en_c9)
    data_ctag_mux_out_c10 <= ff_data_ctag_mux_out_c10_q
    ff_data_ctag_mux_out_c10_se <= lit(0, width: 1)
    ff_data_ctag_mux_out_c10_si <= lit(0, width: 32)
    ff_rdmard_uncorr_err_c11_se <= lit(0, width: 1)
    ff_rdmard_uncorr_err_c11_si <= lit(0, width: 1)
    ff_rdmard_corr_err_c11_se <= lit(0, width: 1)
    ff_rdmard_corr_err_c11_si <= lit(0, width: 1)
    scdata_scbuf_decc_out_c9_4t1 <= cat(mux_scdata_scbuf_decc_out_l_dout, mux_scdata_scbuf_decc_out_r_dout)
    so <= lit(0, width: 1)
  end
end
