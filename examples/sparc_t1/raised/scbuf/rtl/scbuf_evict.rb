# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: scbuf_evict.v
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

# design/sys/iop/scbuf/rtl/scbuf_evict.v:24 (fixed configuration)
class ScbufEvict < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "scbuf_evict"
  end

  output :so
  output :scbuf_dram_wr_data_r5_pb, width: 64
  output :scbuf_dram_data_vld_r5_pb
  output :scbuf_dram_data_mecc_r5_pb
  output :scbuf_sctag_ev_uerr_r5_pb
  output :scbuf_sctag_ev_cerr_r5_pb
  output :sctag_scbuf_wbrd_en_r1_v1
  output :sctag_scbuf_wbrd_en_r1_v2
  output :sctag_scbuf_wbrd_en_r1_v3
  output :sctag_scbuf_wbrd_en_r1_v4
  output :sctag_scbuf_wbrd_wl_r1_v1, width: 3
  output :sctag_scbuf_wbrd_wl_r1_v2, width: 3
  output :sctag_scbuf_wbrd_wl_r1_v3, width: 3
  output :sctag_scbuf_wbrd_wl_r1_v4, width: 3
  output :sctag_scbuf_wbwr_wen_c8_v1
  output :sctag_scbuf_wbwr_wen_c8_v2
  output :sctag_scbuf_wbwr_wen_c8_v3
  output :sctag_scbuf_wbwr_wen_c8_v4
  output :sctag_scbuf_wbwr_wl_c8_v1, width: 3
  output :sctag_scbuf_wbwr_wl_c8_v2, width: 3
  output :sctag_scbuf_wbwr_wl_c8_v3, width: 3
  output :sctag_scbuf_wbwr_wl_c8_v4, width: 3
  output :sctag_scbuf_rdma_rden_r1_v1
  output :sctag_scbuf_rdma_rden_r1_v2
  output :sctag_scbuf_rdma_rden_r1_v3
  output :sctag_scbuf_rdma_rden_r1_v4
  output :sctag_scbuf_rdma_rdwl_r1_v1, width: 2
  output :sctag_scbuf_rdma_rdwl_r1_v2, width: 2
  output :sctag_scbuf_rdma_rdwl_r1_v3, width: 2
  output :sctag_scbuf_rdma_rdwl_r1_v4, width: 2
  output :sctag_scbuf_rdma_wren_s3, width: 16
  output :sctag_scbuf_rdma_wren_s3_v4
  output :sctag_scbuf_rdma_wren_s3_v3
  output :sctag_scbuf_rdma_wren_s3_v2
  output :sctag_scbuf_rdma_wren_s3_v1
  output :sctag_scbuf_rdma_wrwl_s3_v1, width: 2
  output :sctag_scbuf_rdma_wrwl_s3_v2, width: 2
  output :sctag_scbuf_rdma_wrwl_s3_v3, width: 2
  output :sctag_scbuf_rdma_wrwl_s3_v4, width: 2
  output :rdma_array_din, width: 624
  input :rclk
  input :arst_l
  input :grst_l
  input :se
  input :sehold
  input :si
  input :sctag_scbuf_wbrd_en_r0
  input :wb_array_dout, width: 624
  input :sctag_scbuf_evict_en_r0
  input :sctag_scbuf_ev_dword_r0, width: 3
  input :sctag_scbuf_rdma_rden_r0
  input :rdma_array_dout, width: 624
  input :sctag_scbuf_wbrd_wl_r0, width: 3
  input :sctag_scbuf_wbwr_wen_c6
  input :sctag_scbuf_wbwr_wl_c6, width: 3
  input :sctag_scbuf_rdma_rdwl_r0, width: 2
  input :sctag_scbuf_rdma_wren_s2, width: 16
  input :sctag_scbuf_rdma_wrwl_s2, width: 2
  input :jbi_sctag_req, width: 32
  input :jbi_scbuf_ecc, width: 7

  wire :sctag_scbuf_wbrd_en_r2
  wire :sctag_scbuf_rdma_rden_r1
  wire :sctag_scbuf_rdma_rden_r2
  wire :wb_or_rdma_rden_r2
  wire :wb_rdma_mux_out, width: 624
  wire :wb_array_dout_r3, width: 624
  wire :wb_array_dout_r4, width: 78
  wire :wb_array_dout_r5, width: 64
  wire :sctag_scbuf_ev_dword_r1, width: 3
  wire :sctag_scbuf_ev_dword_r2, width: 3
  wire :sctag_scbuf_ev_dword_r3, width: 3
  wire :sel_in0
  wire :sel_in1
  wire :sel_in2
  wire :sel_in3
  wire :wb_array_dout_r3_4t1, width: 156
  wire :wb_array_dout_r3_8t1, width: 78
  wire :wb_array_dout_ecc_r4, width: 64
  wire :check0_r4, width: 6
  wire :check1_r4, width: 6
  wire :evict_uncorr_err_r4
  wire :evict_corr_err_r4
  wire :sctag_scbuf_wbwr_wen_c7
  wire :sctag_scbuf_wbwr_wl_c7, width: 3
  wire :jbi_sctag_req_ecc_s2, width: 39
  wire :jbi_sctag_req_ecc_s3, width: 39
  wire :sctag_scbuf_wbrd_wl_r1, width: 3
  wire :sctag_scbuf_wbwr_wen_c8
  wire :sctag_scbuf_wbwr_wl_c8, width: 3
  wire :sctag_scbuf_rdma_rdwl_r1, width: 2
  wire :sctag_scbuf_rdma_wrwl_s3, width: 2
  wire :sctag_scbuf_evict_en_r3
  wire :evict_uncorr_err_unqual_r4
  wire :error_qual_in
  wire :error_qual
  wire :dbb_rst_l
  wire :sctag_scbuf_wbrd_en_r1
  wire :sctag_scbuf_wbrd_en_r1_in
  wire :sctag_scbuf_rdma_rden_r3
  wire :en_clk_r2
  wire :en_clk_r3
  wire :sctag_scbuf_evict_en_r1
  wire :sctag_scbuf_evict_en_r2
  wire :sctag_scbuf_evict_en_r4
  wire :sctag_scbuf_evict_en_r5
  wire :parity0_r4
  wire :parity1_r4
  wire :evict_uncorr_err_r5
  wire :evict_uncorr_err_unqual_r5
  wire :evict_corr_err_r5
  wire :reset_flop_si
  wire :ff_jbi_sctag_req_ecc_s3_q, width: 39
  wire :ff_jbi_sctag_req_ecc_s3_se
  wire :ff_jbi_sctag_req_ecc_s3_si, width: 39
  wire :ff_sctag_scbuf_wbwr_wen_c7_se
  wire :ff_sctag_scbuf_wbwr_wen_c7_si
  wire :ff_sctag_scbuf_wbwr_wen_c8_se
  wire :ff_sctag_scbuf_wbwr_wen_c8_si
  wire :ff_sctag_scbuf_wbwr_wl_c7_q, width: 3
  wire :ff_sctag_scbuf_wbwr_wl_c7_se
  wire :ff_sctag_scbuf_wbwr_wl_c7_si, width: 3
  wire :ff_sctag_scbuf_wbwr_wl_c8_q, width: 3
  wire :ff_sctag_scbuf_wbwr_wl_c8_se
  wire :ff_sctag_scbuf_wbwr_wl_c8_si, width: 3
  wire :ff_sctag_scbuf_wbrd_wl_r1_q, width: 3
  wire :ff_sctag_scbuf_wbrd_wl_r1_se
  wire :ff_sctag_scbuf_wbrd_wl_r1_si, width: 3
  wire :ff_sctag_scbuf_rdma_rdwl_r1_q, width: 2
  wire :ff_sctag_scbuf_rdma_rdwl_r1_se
  wire :ff_sctag_scbuf_rdma_rdwl_r1_si, width: 2
  wire :ff_sctag_scbuf_rdma_wren_s3_q, width: 16
  wire :ff_sctag_scbuf_rdma_wren_s3_se
  wire :ff_sctag_scbuf_rdma_wren_s3_si, width: 16
  wire :ff_sctag_scbuf_rdma_wrwl_s3_q, width: 2
  wire :ff_sctag_scbuf_rdma_wrwl_s3_se
  wire :ff_sctag_scbuf_rdma_wrwl_s3_si, width: 2
  wire :ff_sctag_scbuf_wbrd_en_r1_se
  wire :ff_sctag_scbuf_wbrd_en_r1_si
  wire :mux_wbrd_en_r1_in_sel0
  wire :ff_sctag_scbuf_wbrd_en_r2_se
  wire :ff_sctag_scbuf_wbrd_en_r2_si
  wire :ff_sctag_scbuf_rdma_rden_r1_se
  wire :ff_sctag_scbuf_rdma_rden_r1_si
  wire :ff_sctag_scbuf_rdma_rden_r2_se
  wire :ff_sctag_scbuf_rdma_rden_r2_si
  wire :ff_sctag_scbuf_rdma_rden_r3_se
  wire :ff_sctag_scbuf_rdma_rden_r3_si
  wire :ff_array_rd_ptr_si
  wire :clk_buf_r2_enb_l
  wire :clk_buf_r2_tmb_l
  wire :clk_buf_r3_enb_l
  wire :clk_buf_r3_tmb_l
  wire :mux_wb_rdma_mux_out_dout, width: 624
  wire :mux_wb_rdma_mux_out_sel1
  wire :ff_wb_array_dout_r3_q, width: 624
  wire :ff_wb_array_dout_r3_se
  wire :ff_wb_array_dout_r3_si, width: 624
  wire :ff_sctag_scbuf_evict_en_r1_se
  wire :ff_sctag_scbuf_evict_en_r1_si
  wire :ff_sctag_scbuf_evict_en_r2_se
  wire :ff_sctag_scbuf_evict_en_r2_si
  wire :ff_sctag_scbuf_evict_en_r3_se
  wire :ff_sctag_scbuf_evict_en_r3_si
  wire :ff_sctag_scbuf_evict_en_r4_se
  wire :ff_sctag_scbuf_evict_en_r4_si
  wire :ff_sctag_scbuf_evict_en_r5_se
  wire :ff_sctag_scbuf_evict_en_r5_si
  wire :ff_ev_dword_r1_q, width: 3
  wire :ff_ev_dword_r1_se
  wire :ff_ev_dword_r1_si, width: 3
  wire :ff_ev_dword_r2_q, width: 3
  wire :ff_ev_dword_r2_se
  wire :ff_ev_dword_r2_si, width: 3
  wire :ff_ev_dword_r3_q, width: 3
  wire :ff_ev_dword_r3_se
  wire :ff_ev_dword_r3_si, width: 3
  wire :mux_wb_array_dout_1_dout, width: 78
  wire :mux_wb_array_dout_1_in0, width: 78
  wire :mux_wb_array_dout_1_in1, width: 78
  wire :mux_wb_array_dout_1_in2, width: 78
  wire :mux_wb_array_dout_1_in3, width: 78
  wire :mux_wb_array_dout_2_dout, width: 78
  wire :mux_wb_array_dout_2_in0, width: 78
  wire :mux_wb_array_dout_2_in1, width: 78
  wire :mux_wb_array_dout_2_in2, width: 78
  wire :mux_wb_array_dout_2_in3, width: 78
  wire :mux_wb_array_dout_8t1_dout, width: 78
  wire :mux_wb_array_dout_8t1_in0, width: 78
  wire :mux_wb_array_dout_8t1_in1, width: 78
  wire :mux_wb_array_dout_8t1_sel0
  wire :mux_wb_array_dout_8t1_sel1
  wire :ff_wb_array_dout_r4_q, width: 78
  wire :ff_wb_array_dout_r4_se
  wire :ff_wb_array_dout_r4_si, width: 78
  wire :u_ecctree_39b_1_dout, width: 32
  wire :u_ecctree_39b_1_cflag, width: 6
  wire :u_ecctree_39b_1_parity, width: 7
  wire :u_ecctree_39b_1_din, width: 32
  wire :u_ecctree_39b_2_dout, width: 32
  wire :u_ecctree_39b_2_cflag, width: 6
  wire :u_ecctree_39b_2_parity, width: 7
  wire :u_ecctree_39b_2_din, width: 32
  wire :ff_wb_array_dout_r5_q, width: 64
  wire :ff_wb_array_dout_r5_se
  wire :ff_wb_array_dout_r5_si, width: 64
  wire :ff_evict_uncorr_err_r5_se
  wire :ff_evict_uncorr_err_r5_si
  wire :ff_evict_uncorr_err_unqual_r5_se
  wire :ff_evict_uncorr_err_unqual_r5_si
  wire :ff_evict_corr_err_r5_se
  wire :ff_evict_corr_err_r5_si

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_jbi_sctag_req_ecc_s3, DffS2, SIZE: 39
  port :jbi_sctag_req_ecc_s2 => [:ff_jbi_sctag_req_ecc_s3, :din]
  port :rclk => [:ff_jbi_sctag_req_ecc_s3, :clk]
  port [:ff_jbi_sctag_req_ecc_s3, :q] => :ff_jbi_sctag_req_ecc_s3_q
  port :ff_jbi_sctag_req_ecc_s3_se => [:ff_jbi_sctag_req_ecc_s3, :se]
  port :ff_jbi_sctag_req_ecc_s3_si => [:ff_jbi_sctag_req_ecc_s3, :si]

  instance :ff_sctag_scbuf_wbwr_wen_c7, DffS0, SIZE: 1
  port :sctag_scbuf_wbwr_wen_c6 => [:ff_sctag_scbuf_wbwr_wen_c7, :din]
  port :rclk => [:ff_sctag_scbuf_wbwr_wen_c7, :clk]
  port [:ff_sctag_scbuf_wbwr_wen_c7, :q] => :sctag_scbuf_wbwr_wen_c7
  port :ff_sctag_scbuf_wbwr_wen_c7_se => [:ff_sctag_scbuf_wbwr_wen_c7, :se]
  port :ff_sctag_scbuf_wbwr_wen_c7_si => [:ff_sctag_scbuf_wbwr_wen_c7, :si]

  instance :ff_sctag_scbuf_wbwr_wen_c8, DffS0, SIZE: 1
  port :sctag_scbuf_wbwr_wen_c7 => [:ff_sctag_scbuf_wbwr_wen_c8, :din]
  port :rclk => [:ff_sctag_scbuf_wbwr_wen_c8, :clk]
  port [:ff_sctag_scbuf_wbwr_wen_c8, :q] => :sctag_scbuf_wbwr_wen_c8
  port :ff_sctag_scbuf_wbwr_wen_c8_se => [:ff_sctag_scbuf_wbwr_wen_c8, :se]
  port :ff_sctag_scbuf_wbwr_wen_c8_si => [:ff_sctag_scbuf_wbwr_wen_c8, :si]

  instance :ff_sctag_scbuf_wbwr_wl_c7, DffS67, SIZE: 3
  port :sctag_scbuf_wbwr_wl_c6 => [:ff_sctag_scbuf_wbwr_wl_c7, :din]
  port :rclk => [:ff_sctag_scbuf_wbwr_wl_c7, :clk]
  port [:ff_sctag_scbuf_wbwr_wl_c7, :q] => :ff_sctag_scbuf_wbwr_wl_c7_q
  port :ff_sctag_scbuf_wbwr_wl_c7_se => [:ff_sctag_scbuf_wbwr_wl_c7, :se]
  port :ff_sctag_scbuf_wbwr_wl_c7_si => [:ff_sctag_scbuf_wbwr_wl_c7, :si]

  instance :ff_sctag_scbuf_wbwr_wl_c8, DffS67, SIZE: 3
  port :sctag_scbuf_wbwr_wl_c7 => [:ff_sctag_scbuf_wbwr_wl_c8, :din]
  port :rclk => [:ff_sctag_scbuf_wbwr_wl_c8, :clk]
  port [:ff_sctag_scbuf_wbwr_wl_c8, :q] => :ff_sctag_scbuf_wbwr_wl_c8_q
  port :ff_sctag_scbuf_wbwr_wl_c8_se => [:ff_sctag_scbuf_wbwr_wl_c8, :se]
  port :ff_sctag_scbuf_wbwr_wl_c8_si => [:ff_sctag_scbuf_wbwr_wl_c8, :si]

  instance :ff_sctag_scbuf_wbrd_wl_r1, DffS67, SIZE: 3
  port :sctag_scbuf_wbrd_wl_r0 => [:ff_sctag_scbuf_wbrd_wl_r1, :din]
  port :rclk => [:ff_sctag_scbuf_wbrd_wl_r1, :clk]
  port [:ff_sctag_scbuf_wbrd_wl_r1, :q] => :ff_sctag_scbuf_wbrd_wl_r1_q
  port :ff_sctag_scbuf_wbrd_wl_r1_se => [:ff_sctag_scbuf_wbrd_wl_r1, :se]
  port :ff_sctag_scbuf_wbrd_wl_r1_si => [:ff_sctag_scbuf_wbrd_wl_r1, :si]

  instance :ff_sctag_scbuf_rdma_rdwl_r1, DffS76, SIZE: 2
  port :sctag_scbuf_rdma_rdwl_r0 => [:ff_sctag_scbuf_rdma_rdwl_r1, :din]
  port :rclk => [:ff_sctag_scbuf_rdma_rdwl_r1, :clk]
  port [:ff_sctag_scbuf_rdma_rdwl_r1, :q] => :ff_sctag_scbuf_rdma_rdwl_r1_q
  port :ff_sctag_scbuf_rdma_rdwl_r1_se => [:ff_sctag_scbuf_rdma_rdwl_r1, :se]
  port :ff_sctag_scbuf_rdma_rdwl_r1_si => [:ff_sctag_scbuf_rdma_rdwl_r1, :si]

  instance :ff_sctag_scbuf_rdma_wren_s3, DffS66, SIZE: 16
  port :sctag_scbuf_rdma_wren_s2 => [:ff_sctag_scbuf_rdma_wren_s3, :din]
  port :rclk => [:ff_sctag_scbuf_rdma_wren_s3, :clk]
  port [:ff_sctag_scbuf_rdma_wren_s3, :q] => :ff_sctag_scbuf_rdma_wren_s3_q
  port :ff_sctag_scbuf_rdma_wren_s3_se => [:ff_sctag_scbuf_rdma_wren_s3, :se]
  port :ff_sctag_scbuf_rdma_wren_s3_si => [:ff_sctag_scbuf_rdma_wren_s3, :si]

  instance :ff_sctag_scbuf_rdma_wrwl_s3, DffS76, SIZE: 2
  port :sctag_scbuf_rdma_wrwl_s2 => [:ff_sctag_scbuf_rdma_wrwl_s3, :din]
  port :rclk => [:ff_sctag_scbuf_rdma_wrwl_s3, :clk]
  port [:ff_sctag_scbuf_rdma_wrwl_s3, :q] => :ff_sctag_scbuf_rdma_wrwl_s3_q
  port :ff_sctag_scbuf_rdma_wrwl_s3_se => [:ff_sctag_scbuf_rdma_wrwl_s3, :se]
  port :ff_sctag_scbuf_rdma_wrwl_s3_si => [:ff_sctag_scbuf_rdma_wrwl_s3, :si]

  instance :ff_sctag_scbuf_wbrd_en_r1, DffS0, SIZE: 1
  port :sctag_scbuf_wbrd_en_r0 => [:ff_sctag_scbuf_wbrd_en_r1, :din]
  port :rclk => [:ff_sctag_scbuf_wbrd_en_r1, :clk]
  port [:ff_sctag_scbuf_wbrd_en_r1, :q] => :sctag_scbuf_wbrd_en_r1
  port :ff_sctag_scbuf_wbrd_en_r1_se => [:ff_sctag_scbuf_wbrd_en_r1, :se]
  port :ff_sctag_scbuf_wbrd_en_r1_si => [:ff_sctag_scbuf_wbrd_en_r1, :si]

  instance :mux_wbrd_en_r1_in, Mux2ds77, SIZE: 1
  port [:mux_wbrd_en_r1_in, :dout] => :sctag_scbuf_wbrd_en_r1_in
  port :sctag_scbuf_wbrd_en_r1 => [:mux_wbrd_en_r1_in, :in0]
  port :sctag_scbuf_wbrd_en_r2 => [:mux_wbrd_en_r1_in, :in1]
  port :mux_wbrd_en_r1_in_sel0 => [:mux_wbrd_en_r1_in, :sel0]
  port :sehold => [:mux_wbrd_en_r1_in, :sel1]

  instance :ff_sctag_scbuf_wbrd_en_r2, DffS0, SIZE: 1
  port :sctag_scbuf_wbrd_en_r1_in => [:ff_sctag_scbuf_wbrd_en_r2, :din]
  port :rclk => [:ff_sctag_scbuf_wbrd_en_r2, :clk]
  port [:ff_sctag_scbuf_wbrd_en_r2, :q] => :sctag_scbuf_wbrd_en_r2
  port :ff_sctag_scbuf_wbrd_en_r2_se => [:ff_sctag_scbuf_wbrd_en_r2, :se]
  port :ff_sctag_scbuf_wbrd_en_r2_si => [:ff_sctag_scbuf_wbrd_en_r2, :si]

  instance :ff_sctag_scbuf_rdma_rden_r1, DffS0, SIZE: 1
  port :sctag_scbuf_rdma_rden_r0 => [:ff_sctag_scbuf_rdma_rden_r1, :din]
  port :rclk => [:ff_sctag_scbuf_rdma_rden_r1, :clk]
  port [:ff_sctag_scbuf_rdma_rden_r1, :q] => :sctag_scbuf_rdma_rden_r1
  port :ff_sctag_scbuf_rdma_rden_r1_se => [:ff_sctag_scbuf_rdma_rden_r1, :se]
  port :ff_sctag_scbuf_rdma_rden_r1_si => [:ff_sctag_scbuf_rdma_rden_r1, :si]

  instance :ff_sctag_scbuf_rdma_rden_r2, DffS0, SIZE: 1
  port :sctag_scbuf_rdma_rden_r1 => [:ff_sctag_scbuf_rdma_rden_r2, :din]
  port :rclk => [:ff_sctag_scbuf_rdma_rden_r2, :clk]
  port [:ff_sctag_scbuf_rdma_rden_r2, :q] => :sctag_scbuf_rdma_rden_r2
  port :ff_sctag_scbuf_rdma_rden_r2_se => [:ff_sctag_scbuf_rdma_rden_r2, :se]
  port :ff_sctag_scbuf_rdma_rden_r2_si => [:ff_sctag_scbuf_rdma_rden_r2, :si]

  instance :ff_sctag_scbuf_rdma_rden_r3, DffS0, SIZE: 1
  port :sctag_scbuf_rdma_rden_r2 => [:ff_sctag_scbuf_rdma_rden_r3, :din]
  port :rclk => [:ff_sctag_scbuf_rdma_rden_r3, :clk]
  port [:ff_sctag_scbuf_rdma_rden_r3, :q] => :sctag_scbuf_rdma_rden_r3
  port :ff_sctag_scbuf_rdma_rden_r3_se => [:ff_sctag_scbuf_rdma_rden_r3, :se]
  port :ff_sctag_scbuf_rdma_rden_r3_si => [:ff_sctag_scbuf_rdma_rden_r3, :si]

  instance :ff_array_rd_ptr, DffrlS, SIZE: 1
  port :error_qual_in => [:ff_array_rd_ptr, :din]
  port :rclk => [:ff_array_rd_ptr, :clk]
  port :dbb_rst_l => [:ff_array_rd_ptr, :rst_l]
  port [:ff_array_rd_ptr, :q] => :error_qual
  port :se => [:ff_array_rd_ptr, :se]
  port :ff_array_rd_ptr_si => [:ff_array_rd_ptr, :si]

  instance :clk_buf_r2, ClkenBuf
  port [:clk_buf_r2, :clk] => :en_clk_r2
  port :rclk => [:clk_buf_r2, :rclk]
  port :clk_buf_r2_enb_l => [:clk_buf_r2, :enb_l]
  port :clk_buf_r2_tmb_l => [:clk_buf_r2, :tmb_l]

  instance :clk_buf_r3, ClkenBuf
  port [:clk_buf_r3, :clk] => :en_clk_r3
  port :rclk => [:clk_buf_r3, :rclk]
  port :clk_buf_r3_enb_l => [:clk_buf_r3, :enb_l]
  port :clk_buf_r3_tmb_l => [:clk_buf_r3, :tmb_l]

  instance :mux_wb_rdma_mux_out, Mux2ds70, SIZE: 624
  port [:mux_wb_rdma_mux_out, :dout] => :mux_wb_rdma_mux_out_dout
  port :wb_array_dout => [:mux_wb_rdma_mux_out, :in0]
  port :rdma_array_dout => [:mux_wb_rdma_mux_out, :in1]
  port :sctag_scbuf_wbrd_en_r2 => [:mux_wb_rdma_mux_out, :sel0]
  port :mux_wb_rdma_mux_out_sel1 => [:mux_wb_rdma_mux_out, :sel1]

  instance :ff_wb_array_dout_r3, DffS72, SIZE: 624
  port :wb_rdma_mux_out => [:ff_wb_array_dout_r3, :din]
  port :en_clk_r2 => [:ff_wb_array_dout_r3, :clk]
  port [:ff_wb_array_dout_r3, :q] => :ff_wb_array_dout_r3_q
  port :ff_wb_array_dout_r3_se => [:ff_wb_array_dout_r3, :se]
  port :ff_wb_array_dout_r3_si => [:ff_wb_array_dout_r3, :si]

  instance :ff_sctag_scbuf_evict_en_r1, DffS0, SIZE: 1
  port :sctag_scbuf_evict_en_r0 => [:ff_sctag_scbuf_evict_en_r1, :din]
  port :rclk => [:ff_sctag_scbuf_evict_en_r1, :clk]
  port [:ff_sctag_scbuf_evict_en_r1, :q] => :sctag_scbuf_evict_en_r1
  port :ff_sctag_scbuf_evict_en_r1_se => [:ff_sctag_scbuf_evict_en_r1, :se]
  port :ff_sctag_scbuf_evict_en_r1_si => [:ff_sctag_scbuf_evict_en_r1, :si]

  instance :ff_sctag_scbuf_evict_en_r2, DffS0, SIZE: 1
  port :sctag_scbuf_evict_en_r1 => [:ff_sctag_scbuf_evict_en_r2, :din]
  port :rclk => [:ff_sctag_scbuf_evict_en_r2, :clk]
  port [:ff_sctag_scbuf_evict_en_r2, :q] => :sctag_scbuf_evict_en_r2
  port :ff_sctag_scbuf_evict_en_r2_se => [:ff_sctag_scbuf_evict_en_r2, :se]
  port :ff_sctag_scbuf_evict_en_r2_si => [:ff_sctag_scbuf_evict_en_r2, :si]

  instance :ff_sctag_scbuf_evict_en_r3, DffS0, SIZE: 1
  port :sctag_scbuf_evict_en_r2 => [:ff_sctag_scbuf_evict_en_r3, :din]
  port :rclk => [:ff_sctag_scbuf_evict_en_r3, :clk]
  port [:ff_sctag_scbuf_evict_en_r3, :q] => :sctag_scbuf_evict_en_r3
  port :ff_sctag_scbuf_evict_en_r3_se => [:ff_sctag_scbuf_evict_en_r3, :se]
  port :ff_sctag_scbuf_evict_en_r3_si => [:ff_sctag_scbuf_evict_en_r3, :si]

  instance :ff_sctag_scbuf_evict_en_r4, DffS0, SIZE: 1
  port :sctag_scbuf_evict_en_r3 => [:ff_sctag_scbuf_evict_en_r4, :din]
  port :rclk => [:ff_sctag_scbuf_evict_en_r4, :clk]
  port [:ff_sctag_scbuf_evict_en_r4, :q] => :sctag_scbuf_evict_en_r4
  port :ff_sctag_scbuf_evict_en_r4_se => [:ff_sctag_scbuf_evict_en_r4, :se]
  port :ff_sctag_scbuf_evict_en_r4_si => [:ff_sctag_scbuf_evict_en_r4, :si]

  instance :ff_sctag_scbuf_evict_en_r5, DffS0, SIZE: 1
  port :sctag_scbuf_evict_en_r4 => [:ff_sctag_scbuf_evict_en_r5, :din]
  port :rclk => [:ff_sctag_scbuf_evict_en_r5, :clk]
  port [:ff_sctag_scbuf_evict_en_r5, :q] => :sctag_scbuf_evict_en_r5
  port :ff_sctag_scbuf_evict_en_r5_se => [:ff_sctag_scbuf_evict_en_r5, :se]
  port :ff_sctag_scbuf_evict_en_r5_si => [:ff_sctag_scbuf_evict_en_r5, :si]

  instance :ff_ev_dword_r1, DffS67, SIZE: 3
  port :sctag_scbuf_ev_dword_r0 => [:ff_ev_dword_r1, :din]
  port :rclk => [:ff_ev_dword_r1, :clk]
  port [:ff_ev_dword_r1, :q] => :ff_ev_dword_r1_q
  port :ff_ev_dword_r1_se => [:ff_ev_dword_r1, :se]
  port :ff_ev_dword_r1_si => [:ff_ev_dword_r1, :si]

  instance :ff_ev_dword_r2, DffS67, SIZE: 3
  port :sctag_scbuf_ev_dword_r1 => [:ff_ev_dword_r2, :din]
  port :rclk => [:ff_ev_dword_r2, :clk]
  port [:ff_ev_dword_r2, :q] => :ff_ev_dword_r2_q
  port :ff_ev_dword_r2_se => [:ff_ev_dword_r2, :se]
  port :ff_ev_dword_r2_si => [:ff_ev_dword_r2, :si]

  instance :ff_ev_dword_r3, DffS67, SIZE: 3
  port :sctag_scbuf_ev_dword_r2 => [:ff_ev_dword_r3, :din]
  port :rclk => [:ff_ev_dword_r3, :clk]
  port [:ff_ev_dword_r3, :q] => :ff_ev_dword_r3_q
  port :ff_ev_dword_r3_se => [:ff_ev_dword_r3, :se]
  port :ff_ev_dword_r3_si => [:ff_ev_dword_r3, :si]

  instance :mux_wb_array_dout_1, Mux4ds, SIZE: 78
  port [:mux_wb_array_dout_1, :dout] => :mux_wb_array_dout_1_dout
  port :mux_wb_array_dout_1_in0 => [:mux_wb_array_dout_1, :in0]
  port :mux_wb_array_dout_1_in1 => [:mux_wb_array_dout_1, :in1]
  port :mux_wb_array_dout_1_in2 => [:mux_wb_array_dout_1, :in2]
  port :mux_wb_array_dout_1_in3 => [:mux_wb_array_dout_1, :in3]
  port :sel_in3 => [:mux_wb_array_dout_1, :sel0]
  port :sel_in2 => [:mux_wb_array_dout_1, :sel1]
  port :sel_in1 => [:mux_wb_array_dout_1, :sel2]
  port :sel_in0 => [:mux_wb_array_dout_1, :sel3]

  instance :mux_wb_array_dout_2, Mux4ds, SIZE: 78
  port [:mux_wb_array_dout_2, :dout] => :mux_wb_array_dout_2_dout
  port :mux_wb_array_dout_2_in0 => [:mux_wb_array_dout_2, :in0]
  port :mux_wb_array_dout_2_in1 => [:mux_wb_array_dout_2, :in1]
  port :mux_wb_array_dout_2_in2 => [:mux_wb_array_dout_2, :in2]
  port :mux_wb_array_dout_2_in3 => [:mux_wb_array_dout_2, :in3]
  port :sel_in3 => [:mux_wb_array_dout_2, :sel0]
  port :sel_in2 => [:mux_wb_array_dout_2, :sel1]
  port :sel_in1 => [:mux_wb_array_dout_2, :sel2]
  port :sel_in0 => [:mux_wb_array_dout_2, :sel3]

  instance :mux_wb_array_dout_8t1, Mux2ds78, SIZE: 78
  port [:mux_wb_array_dout_8t1, :dout] => :mux_wb_array_dout_8t1_dout
  port :mux_wb_array_dout_8t1_in0 => [:mux_wb_array_dout_8t1, :in0]
  port :mux_wb_array_dout_8t1_in1 => [:mux_wb_array_dout_8t1, :in1]
  port :mux_wb_array_dout_8t1_sel0 => [:mux_wb_array_dout_8t1, :sel0]
  port :mux_wb_array_dout_8t1_sel1 => [:mux_wb_array_dout_8t1, :sel1]

  instance :ff_wb_array_dout_r4, DffS68, SIZE: 78
  port :wb_array_dout_r3_8t1 => [:ff_wb_array_dout_r4, :din]
  port :en_clk_r3 => [:ff_wb_array_dout_r4, :clk]
  port [:ff_wb_array_dout_r4, :q] => :ff_wb_array_dout_r4_q
  port :ff_wb_array_dout_r4_se => [:ff_wb_array_dout_r4, :se]
  port :ff_wb_array_dout_r4_si => [:ff_wb_array_dout_r4, :si]

  instance :u_ecctree_39b_1, ZzeccSctagEcc39
  port [:u_ecctree_39b_1, :dout] => :u_ecctree_39b_1_dout
  port [:u_ecctree_39b_1, :cflag] => :u_ecctree_39b_1_cflag
  port [:u_ecctree_39b_1, :pflag] => :parity0_r4
  port :u_ecctree_39b_1_parity => [:u_ecctree_39b_1, :parity]
  port :u_ecctree_39b_1_din => [:u_ecctree_39b_1, :din]

  instance :u_ecctree_39b_2, ZzeccSctagEcc39
  port [:u_ecctree_39b_2, :dout] => :u_ecctree_39b_2_dout
  port [:u_ecctree_39b_2, :cflag] => :u_ecctree_39b_2_cflag
  port [:u_ecctree_39b_2, :pflag] => :parity1_r4
  port :u_ecctree_39b_2_parity => [:u_ecctree_39b_2, :parity]
  port :u_ecctree_39b_2_din => [:u_ecctree_39b_2, :din]

  instance :ff_wb_array_dout_r5, DffS79, SIZE: 64
  port :wb_array_dout_ecc_r4 => [:ff_wb_array_dout_r5, :din]
  port :rclk => [:ff_wb_array_dout_r5, :clk]
  port [:ff_wb_array_dout_r5, :q] => :ff_wb_array_dout_r5_q
  port :ff_wb_array_dout_r5_se => [:ff_wb_array_dout_r5, :se]
  port :ff_wb_array_dout_r5_si => [:ff_wb_array_dout_r5, :si]

  instance :ff_evict_uncorr_err_r5, DffS0, SIZE: 1
  port :evict_uncorr_err_r4 => [:ff_evict_uncorr_err_r5, :din]
  port :rclk => [:ff_evict_uncorr_err_r5, :clk]
  port [:ff_evict_uncorr_err_r5, :q] => :evict_uncorr_err_r5
  port :ff_evict_uncorr_err_r5_se => [:ff_evict_uncorr_err_r5, :se]
  port :ff_evict_uncorr_err_r5_si => [:ff_evict_uncorr_err_r5, :si]

  instance :ff_evict_uncorr_err_unqual_r5, DffS0, SIZE: 1
  port :evict_uncorr_err_unqual_r4 => [:ff_evict_uncorr_err_unqual_r5, :din]
  port :rclk => [:ff_evict_uncorr_err_unqual_r5, :clk]
  port [:ff_evict_uncorr_err_unqual_r5, :q] => :evict_uncorr_err_unqual_r5
  port :ff_evict_uncorr_err_unqual_r5_se => [:ff_evict_uncorr_err_unqual_r5, :se]
  port :ff_evict_uncorr_err_unqual_r5_si => [:ff_evict_uncorr_err_unqual_r5, :si]

  instance :ff_evict_corr_err_r5, DffS0, SIZE: 1
  port :evict_corr_err_r4 => [:ff_evict_corr_err_r5, :din]
  port :rclk => [:ff_evict_corr_err_r5, :clk]
  port [:ff_evict_corr_err_r5, :q] => :evict_corr_err_r5
  port :ff_evict_corr_err_r5_se => [:ff_evict_corr_err_r5, :se]
  port :ff_evict_corr_err_r5_si => [:ff_evict_corr_err_r5, :si]

  behavior do
    jbi_sctag_req_ecc_s2 <= cat(jbi_sctag_req, jbi_scbuf_ecc)
    rdma_array_din <= jbi_sctag_req_ecc_s3.replicate(16)
    sctag_scbuf_wbwr_wen_c8_v1 <= sctag_scbuf_wbwr_wen_c8
    sctag_scbuf_wbwr_wen_c8_v2 <= sctag_scbuf_wbwr_wen_c8
    sctag_scbuf_wbwr_wen_c8_v3 <= sctag_scbuf_wbwr_wen_c8
    sctag_scbuf_wbwr_wen_c8_v4 <= sctag_scbuf_wbwr_wen_c8
    sctag_scbuf_wbwr_wl_c8_v1 <= sctag_scbuf_wbwr_wl_c8
    sctag_scbuf_wbwr_wl_c8_v2 <= sctag_scbuf_wbwr_wl_c8
    sctag_scbuf_wbwr_wl_c8_v3 <= sctag_scbuf_wbwr_wl_c8
    sctag_scbuf_wbwr_wl_c8_v4 <= sctag_scbuf_wbwr_wl_c8
    sctag_scbuf_wbrd_wl_r1_v1 <= sctag_scbuf_wbrd_wl_r1
    sctag_scbuf_wbrd_wl_r1_v2 <= sctag_scbuf_wbrd_wl_r1
    sctag_scbuf_wbrd_wl_r1_v3 <= sctag_scbuf_wbrd_wl_r1
    sctag_scbuf_wbrd_wl_r1_v4 <= sctag_scbuf_wbrd_wl_r1
    sctag_scbuf_rdma_rdwl_r1_v1 <= sctag_scbuf_rdma_rdwl_r1
    sctag_scbuf_rdma_rdwl_r1_v2 <= sctag_scbuf_rdma_rdwl_r1
    sctag_scbuf_rdma_rdwl_r1_v3 <= sctag_scbuf_rdma_rdwl_r1
    sctag_scbuf_rdma_rdwl_r1_v4 <= sctag_scbuf_rdma_rdwl_r1
    sctag_scbuf_rdma_wren_s3_v4 <= (((sctag_scbuf_rdma_wren_s3[6] | sctag_scbuf_rdma_wren_s3[4]) | sctag_scbuf_rdma_wren_s3[2]) | sctag_scbuf_rdma_wren_s3[0])
    sctag_scbuf_rdma_wren_s3_v3 <= (((sctag_scbuf_rdma_wren_s3[7] | sctag_scbuf_rdma_wren_s3[5]) | sctag_scbuf_rdma_wren_s3[3]) | sctag_scbuf_rdma_wren_s3[1])
    sctag_scbuf_rdma_wren_s3_v2 <= (((sctag_scbuf_rdma_wren_s3[14] | sctag_scbuf_rdma_wren_s3[12]) | sctag_scbuf_rdma_wren_s3[10]) | sctag_scbuf_rdma_wren_s3[8])
    sctag_scbuf_rdma_wren_s3_v1 <= (((sctag_scbuf_rdma_wren_s3[15] | sctag_scbuf_rdma_wren_s3[13]) | sctag_scbuf_rdma_wren_s3[11]) | sctag_scbuf_rdma_wren_s3[9])
    sctag_scbuf_rdma_wrwl_s3_v1 <= sctag_scbuf_rdma_wrwl_s3
    sctag_scbuf_rdma_wrwl_s3_v2 <= sctag_scbuf_rdma_wrwl_s3
    sctag_scbuf_rdma_wrwl_s3_v3 <= sctag_scbuf_rdma_wrwl_s3
    sctag_scbuf_rdma_wrwl_s3_v4 <= sctag_scbuf_rdma_wrwl_s3
    sctag_scbuf_wbrd_en_r1_v1 <= sctag_scbuf_wbrd_en_r1
    sctag_scbuf_wbrd_en_r1_v2 <= sctag_scbuf_wbrd_en_r1
    sctag_scbuf_wbrd_en_r1_v3 <= sctag_scbuf_wbrd_en_r1
    sctag_scbuf_wbrd_en_r1_v4 <= sctag_scbuf_wbrd_en_r1
    sctag_scbuf_rdma_rden_r1_v1 <= sctag_scbuf_rdma_rden_r1
    sctag_scbuf_rdma_rden_r1_v2 <= sctag_scbuf_rdma_rden_r1
    sctag_scbuf_rdma_rden_r1_v3 <= sctag_scbuf_rdma_rden_r1
    sctag_scbuf_rdma_rden_r1_v4 <= sctag_scbuf_rdma_rden_r1
    error_qual_in <= (sctag_scbuf_rdma_rden_r3 | (error_qual & sctag_scbuf_evict_en_r3))
    wb_or_rdma_rden_r2 <= ((sctag_scbuf_wbrd_en_r2 | sctag_scbuf_rdma_rden_r2) | sehold)
    sel_in0 <= (sctag_scbuf_ev_dword_r3[1..0] == lit(0, width: 2))
    sel_in1 <= (sctag_scbuf_ev_dword_r3[1..0] == lit(1, width: 2))
    sel_in2 <= (sctag_scbuf_ev_dword_r3[1..0] == lit(2, width: 2))
    sel_in3 <= (~((sel_in0 | sel_in1) | sel_in2))
    evict_uncorr_err_r4 <= ((sctag_scbuf_evict_en_r4 & (~error_qual)) & ((reduce_or(check0_r4) & (~parity0_r4)) | (reduce_or(check1_r4) & (~parity1_r4))))
    evict_uncorr_err_unqual_r4 <= (sctag_scbuf_evict_en_r4 & ((reduce_or(check0_r4) & (~parity0_r4)) | (reduce_or(check1_r4) & (~parity1_r4))))
    evict_corr_err_r4 <= ((sctag_scbuf_evict_en_r4 & (~error_qual)) & (parity0_r4 | parity1_r4))
    scbuf_dram_wr_data_r5_pb <= wb_array_dout_r5
    scbuf_dram_data_vld_r5_pb <= sctag_scbuf_evict_en_r5
    scbuf_dram_data_mecc_r5_pb <= evict_uncorr_err_unqual_r5
    scbuf_sctag_ev_uerr_r5_pb <= evict_uncorr_err_r5
    scbuf_sctag_ev_cerr_r5_pb <= evict_corr_err_r5
    reset_flop_si <= lit(0, width: 1)
    jbi_sctag_req_ecc_s3 <= ff_jbi_sctag_req_ecc_s3_q
    ff_jbi_sctag_req_ecc_s3_se <= lit(0, width: 1)
    ff_jbi_sctag_req_ecc_s3_si <= lit(0, width: 39)
    ff_sctag_scbuf_wbwr_wen_c7_se <= lit(0, width: 1)
    ff_sctag_scbuf_wbwr_wen_c7_si <= lit(0, width: 1)
    ff_sctag_scbuf_wbwr_wen_c8_se <= lit(0, width: 1)
    ff_sctag_scbuf_wbwr_wen_c8_si <= lit(0, width: 1)
    sctag_scbuf_wbwr_wl_c7 <= ff_sctag_scbuf_wbwr_wl_c7_q
    ff_sctag_scbuf_wbwr_wl_c7_se <= lit(0, width: 1)
    ff_sctag_scbuf_wbwr_wl_c7_si <= lit(0, width: 3)
    sctag_scbuf_wbwr_wl_c8 <= ff_sctag_scbuf_wbwr_wl_c8_q
    ff_sctag_scbuf_wbwr_wl_c8_se <= lit(0, width: 1)
    ff_sctag_scbuf_wbwr_wl_c8_si <= lit(0, width: 3)
    sctag_scbuf_wbrd_wl_r1 <= ff_sctag_scbuf_wbrd_wl_r1_q
    ff_sctag_scbuf_wbrd_wl_r1_se <= lit(0, width: 1)
    ff_sctag_scbuf_wbrd_wl_r1_si <= lit(0, width: 3)
    sctag_scbuf_rdma_rdwl_r1 <= ff_sctag_scbuf_rdma_rdwl_r1_q
    ff_sctag_scbuf_rdma_rdwl_r1_se <= lit(0, width: 1)
    ff_sctag_scbuf_rdma_rdwl_r1_si <= lit(0, width: 2)
    sctag_scbuf_rdma_wren_s3 <= ff_sctag_scbuf_rdma_wren_s3_q
    ff_sctag_scbuf_rdma_wren_s3_se <= lit(0, width: 1)
    ff_sctag_scbuf_rdma_wren_s3_si <= lit(0, width: 16)
    sctag_scbuf_rdma_wrwl_s3 <= ff_sctag_scbuf_rdma_wrwl_s3_q
    ff_sctag_scbuf_rdma_wrwl_s3_se <= lit(0, width: 1)
    ff_sctag_scbuf_rdma_wrwl_s3_si <= lit(0, width: 2)
    ff_sctag_scbuf_wbrd_en_r1_se <= lit(0, width: 1)
    ff_sctag_scbuf_wbrd_en_r1_si <= lit(0, width: 1)
    mux_wbrd_en_r1_in_sel0 <= (~sehold)
    ff_sctag_scbuf_wbrd_en_r2_se <= lit(0, width: 1)
    ff_sctag_scbuf_wbrd_en_r2_si <= lit(0, width: 1)
    ff_sctag_scbuf_rdma_rden_r1_se <= lit(0, width: 1)
    ff_sctag_scbuf_rdma_rden_r1_si <= lit(0, width: 1)
    ff_sctag_scbuf_rdma_rden_r2_se <= lit(0, width: 1)
    ff_sctag_scbuf_rdma_rden_r2_si <= lit(0, width: 1)
    ff_sctag_scbuf_rdma_rden_r3_se <= lit(0, width: 1)
    ff_sctag_scbuf_rdma_rden_r3_si <= lit(0, width: 1)
    ff_array_rd_ptr_si <= lit(0, width: 1)
    clk_buf_r2_enb_l <= (~wb_or_rdma_rden_r2)
    clk_buf_r2_tmb_l <= (~se)
    clk_buf_r3_enb_l <= (~sctag_scbuf_evict_en_r3)
    clk_buf_r3_tmb_l <= (~se)
    wb_rdma_mux_out <= mux_wb_rdma_mux_out_dout
    mux_wb_rdma_mux_out_sel1 <= (~sctag_scbuf_wbrd_en_r2)
    wb_array_dout_r3 <= ff_wb_array_dout_r3_q
    ff_wb_array_dout_r3_se <= lit(0, width: 1)
    ff_wb_array_dout_r3_si <= lit(0, width: 624)
    ff_sctag_scbuf_evict_en_r1_se <= lit(0, width: 1)
    ff_sctag_scbuf_evict_en_r1_si <= lit(0, width: 1)
    ff_sctag_scbuf_evict_en_r2_se <= lit(0, width: 1)
    ff_sctag_scbuf_evict_en_r2_si <= lit(0, width: 1)
    ff_sctag_scbuf_evict_en_r3_se <= lit(0, width: 1)
    ff_sctag_scbuf_evict_en_r3_si <= lit(0, width: 1)
    ff_sctag_scbuf_evict_en_r4_se <= lit(0, width: 1)
    ff_sctag_scbuf_evict_en_r4_si <= lit(0, width: 1)
    ff_sctag_scbuf_evict_en_r5_se <= lit(0, width: 1)
    ff_sctag_scbuf_evict_en_r5_si <= lit(0, width: 1)
    sctag_scbuf_ev_dword_r1 <= ff_ev_dword_r1_q
    ff_ev_dword_r1_se <= lit(0, width: 1)
    ff_ev_dword_r1_si <= lit(0, width: 3)
    sctag_scbuf_ev_dword_r2 <= ff_ev_dword_r2_q
    ff_ev_dword_r2_se <= lit(0, width: 1)
    ff_ev_dword_r2_si <= lit(0, width: 3)
    sctag_scbuf_ev_dword_r3 <= ff_ev_dword_r3_q
    ff_ev_dword_r3_se <= lit(0, width: 1)
    ff_ev_dword_r3_si <= lit(0, width: 3)
    mux_wb_array_dout_1_in0 <= wb_array_dout_r3[77..0]
    mux_wb_array_dout_1_in1 <= wb_array_dout_r3[155..78]
    mux_wb_array_dout_1_in2 <= wb_array_dout_r3[233..156]
    mux_wb_array_dout_1_in3 <= wb_array_dout_r3[311..234]
    mux_wb_array_dout_2_in0 <= wb_array_dout_r3[389..312]
    mux_wb_array_dout_2_in1 <= wb_array_dout_r3[467..390]
    mux_wb_array_dout_2_in2 <= wb_array_dout_r3[545..468]
    mux_wb_array_dout_2_in3 <= wb_array_dout_r3[623..546]
    wb_array_dout_r3_8t1 <= mux_wb_array_dout_8t1_dout
    mux_wb_array_dout_8t1_in0 <= mux_wb_array_dout_1_dout
    mux_wb_array_dout_8t1_in1 <= mux_wb_array_dout_2_dout
    mux_wb_array_dout_8t1_sel0 <= sctag_scbuf_ev_dword_r3[2]
    mux_wb_array_dout_8t1_sel1 <= (~sctag_scbuf_ev_dword_r3[2])
    wb_array_dout_r4 <= ff_wb_array_dout_r4_q
    ff_wb_array_dout_r4_se <= lit(0, width: 1)
    ff_wb_array_dout_r4_si <= lit(0, width: 78)
    check0_r4 <= u_ecctree_39b_1_cflag
    u_ecctree_39b_1_parity <= wb_array_dout_r4[6..0]
    u_ecctree_39b_1_din <= wb_array_dout_r4[38..7]
    check1_r4 <= u_ecctree_39b_2_cflag
    u_ecctree_39b_2_parity <= wb_array_dout_r4[45..39]
    u_ecctree_39b_2_din <= wb_array_dout_r4[77..46]
    wb_array_dout_r5 <= ff_wb_array_dout_r5_q
    ff_wb_array_dout_r5_se <= lit(0, width: 1)
    ff_wb_array_dout_r5_si <= lit(0, width: 64)
    ff_evict_uncorr_err_r5_se <= lit(0, width: 1)
    ff_evict_uncorr_err_r5_si <= lit(0, width: 1)
    ff_evict_uncorr_err_unqual_r5_se <= lit(0, width: 1)
    ff_evict_uncorr_err_unqual_r5_si <= lit(0, width: 1)
    ff_evict_corr_err_r5_se <= lit(0, width: 1)
    ff_evict_corr_err_r5_si <= lit(0, width: 1)
    wb_array_dout_r3_4t1 <= cat(mux_wb_array_dout_2_dout, mux_wb_array_dout_1_dout)
    wb_array_dout_ecc_r4 <= cat(u_ecctree_39b_2_dout, u_ecctree_39b_1_dout)
    so <= lit(0, width: 1)
  end
end
