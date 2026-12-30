# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_snpdp.v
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

# design/sys/iop/sctag/rtl/sctag_snpdp.v:26 (fixed configuration)
class SctagSnpdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_snpdp"
  end

  output :so
  output :snpq_arbdp_addr_px2, width: 40
  output :snpq_arbdp_inst_px2, width: 22
  output :snpq_arbdp_data_px2, width: 64
  output :snpdp_rq_winv_s1
  output :rdmatag_wr_addr_s2, width: 34
  input :rclk
  input :si
  input :se
  input :jbi_req_buf, width: 32
  input :snp_hdr1_wen0_s0
  input :snp_hdr2_wen0_s1
  input :snp_data1_wen0_s2
  input :snp_data2_wen0_s3
  input :snp_hdr1_wen1_s0
  input :snp_hdr2_wen1_s1
  input :snp_data1_wen1_s2
  input :snp_data2_wen1_s3
  input :snpctl_wr_ptr
  input :snpctl_rd_ptr
  input :rdmad_wr_entry_s2, width: 2

  wire :instr0, width: 22
  wire :instr1, width: 22
  wire :addr0, width: 40
  wire :addr1, width: 40
  wire :data0, width: 64
  wire :data1, width: 64
  wire :snpctl_rd_ptr_d1
  wire :snpctl_rd_ptr_d1_1
  wire :snpctl_rd_ptr_d1_2
  wire :snpctl_rd_ptr_d1_3
  wire :snpctl_rd_ptr_d1_4
  wire :clk_1
  wire :clk_2
  wire :clk_4
  wire :clk_5
  wire :clk_6
  wire :clk_7
  wire :clk_8
  wire :clk_10
  wire :clk_11
  wire :clk_12
  wire :snpctl_rd_ptr_d1_5
  wire :ckbuf_1_enb_l
  wire :ckbuf_1_tmb_l
  wire :ff_instr0_din, width: 19
  wire :ff_instr0_q, width: 19
  wire :ff_instr0_si, width: 19
  wire :ckbuf_2_enb_l
  wire :ckbuf_2_tmb_l
  wire :ff_instr0_entry_q, width: 2
  wire :ff_instr0_entry_si, width: 2
  wire :ff_instr0_poison_din
  wire :ff_instr0_poison_q
  wire :ff_instr0_poison_si
  wire :ff_addr0_1_din, width: 8
  wire :ff_addr0_1_q, width: 8
  wire :ff_addr0_1_si, width: 8
  wire :ckbuf_4_enb_l
  wire :ckbuf_4_tmb_l
  wire :ff_addr0_2_q, width: 32
  wire :ff_addr0_2_si, width: 32
  wire :ckbuf_5_enb_l
  wire :ckbuf_5_tmb_l
  wire :ff_data0_1_q, width: 32
  wire :ff_data0_1_si, width: 32
  wire :ckbuf_6_enb_l
  wire :ckbuf_6_tmb_l
  wire :ff_data0_2_q, width: 32
  wire :ff_data0_2_si, width: 32
  wire :ckbuf_7_enb_l
  wire :ckbuf_7_tmb_l
  wire :ff_instr1_din, width: 19
  wire :ff_instr1_q, width: 19
  wire :ff_instr1_si, width: 19
  wire :ckbuf_8_enb_l
  wire :ckbuf_8_tmb_l
  wire :ff_instr1_entry_q, width: 2
  wire :ff_instr1_entry_si, width: 2
  wire :ff_instr1_poison_din
  wire :ff_instr1_poison_q
  wire :ff_instr1_poison_si
  wire :ff_addr1_1_din, width: 8
  wire :ff_addr1_1_q, width: 8
  wire :ff_addr1_1_si, width: 8
  wire :ckbuf_10_enb_l
  wire :ckbuf_10_tmb_l
  wire :ff_addr1_2_q, width: 32
  wire :ff_addr1_2_si, width: 32
  wire :ckbuf_11_enb_l
  wire :ckbuf_11_tmb_l
  wire :ff_data1_1_q, width: 32
  wire :ff_data1_1_si, width: 32
  wire :ckbuf_12_enb_l
  wire :ckbuf_12_tmb_l
  wire :ff_data1_2_q, width: 32
  wire :ff_data1_2_si, width: 32
  wire :mux_rdmatag_wr_addr_s2_dout, width: 34
  wire :mux_rdmatag_wr_addr_s2_in0, width: 34
  wire :mux_rdmatag_wr_addr_s2_in1, width: 34
  wire :mux_rdmatag_wr_addr_s2_sel0
  wire :mux_snpdp_rq_winv_s1_in0
  wire :mux_snpdp_rq_winv_s1_in1
  wire :mux_snpdp_rq_winv_s1_sel0
  wire :ff_snpctl_rd_ptr_d1_si
  wire :mux_instr_px2_dout, width: 22
  wire :mux_instr_px2_sel0
  wire :ff_snpctl_rd_ptr_d1_1_si
  wire :ff_snpctl_rd_ptr_d1_2_si
  wire :ff_snpctl_rd_ptr_d1_4_si
  wire :ff_snpctl_rd_ptr_d1_5_si
  wire :mux_addr_px2_39_18_dout, width: 22
  wire :mux_addr_px2_39_18_in0, width: 22
  wire :mux_addr_px2_39_18_in1, width: 22
  wire :mux_addr_px2_39_18_sel0
  wire :mux_addr_px2_17_13_dout, width: 5
  wire :mux_addr_px2_17_13_in0, width: 5
  wire :mux_addr_px2_17_13_in1, width: 5
  wire :mux_addr_px2_17_13_sel0
  wire :mux_addr_px2_12_8_dout, width: 5
  wire :mux_addr_px2_12_8_in0, width: 5
  wire :mux_addr_px2_12_8_in1, width: 5
  wire :mux_addr_px2_12_8_sel0
  wire :mux_addr_px2_7_0_dout, width: 8
  wire :mux_addr_px2_7_0_in0, width: 8
  wire :mux_addr_px2_7_0_in1, width: 8
  wire :mux_addr_px2_7_0_sel0
  wire :mux_data_px2_0_dout, width: 32
  wire :mux_data_px2_0_in0, width: 32
  wire :mux_data_px2_0_in1, width: 32
  wire :mux_data_px2_0_sel0
  wire :ff_snpctl_rd_ptr_d1_3_si
  wire :mux_data_px2_1_dout, width: 32
  wire :mux_data_px2_1_in0, width: 32
  wire :mux_data_px2_1_in1, width: 32
  wire :mux_data_px2_1_sel0

  instance :ckbuf_1, ClkenBuf
  port [:ckbuf_1, :clk] => :clk_1
  port :rclk => [:ckbuf_1, :rclk]
  port :ckbuf_1_enb_l => [:ckbuf_1, :enb_l]
  port :ckbuf_1_tmb_l => [:ckbuf_1, :tmb_l]

  instance :ff_instr0, DffS156, SIZE: 19
  port :ff_instr0_din => [:ff_instr0, :din]
  port :clk_1 => [:ff_instr0, :clk]
  port [:ff_instr0, :q] => :ff_instr0_q
  port :se => [:ff_instr0, :se]
  port :ff_instr0_si => [:ff_instr0, :si]

  instance :ckbuf_2, ClkenBuf
  port [:ckbuf_2, :clk] => :clk_2
  port :rclk => [:ckbuf_2, :rclk]
  port :ckbuf_2_enb_l => [:ckbuf_2, :enb_l]
  port :ckbuf_2_tmb_l => [:ckbuf_2, :tmb_l]

  instance :ff_instr0_entry, DffS76, SIZE: 2
  port :rdmad_wr_entry_s2 => [:ff_instr0_entry, :din]
  port :clk_2 => [:ff_instr0_entry, :clk]
  port [:ff_instr0_entry, :q] => :ff_instr0_entry_q
  port :se => [:ff_instr0_entry, :se]
  port :ff_instr0_entry_si => [:ff_instr0_entry, :si]

  instance :ff_instr0_poison, DffS0, SIZE: 1
  port :ff_instr0_poison_din => [:ff_instr0_poison, :din]
  port :clk_1 => [:ff_instr0_poison, :clk]
  port [:ff_instr0_poison, :q] => :ff_instr0_poison_q
  port :se => [:ff_instr0_poison, :se]
  port :ff_instr0_poison_si => [:ff_instr0_poison, :si]

  instance :ff_addr0_1, DffS99, SIZE: 8
  port :ff_addr0_1_din => [:ff_addr0_1, :din]
  port :clk_1 => [:ff_addr0_1, :clk]
  port [:ff_addr0_1, :q] => :ff_addr0_1_q
  port :se => [:ff_addr0_1, :se]
  port :ff_addr0_1_si => [:ff_addr0_1, :si]

  instance :ckbuf_4, ClkenBuf
  port [:ckbuf_4, :clk] => :clk_4
  port :rclk => [:ckbuf_4, :rclk]
  port :ckbuf_4_enb_l => [:ckbuf_4, :enb_l]
  port :ckbuf_4_tmb_l => [:ckbuf_4, :tmb_l]

  instance :ff_addr0_2, DffS3, SIZE: 32
  port :jbi_req_buf => [:ff_addr0_2, :din]
  port :clk_4 => [:ff_addr0_2, :clk]
  port [:ff_addr0_2, :q] => :ff_addr0_2_q
  port :se => [:ff_addr0_2, :se]
  port :ff_addr0_2_si => [:ff_addr0_2, :si]

  instance :ckbuf_5, ClkenBuf
  port [:ckbuf_5, :clk] => :clk_5
  port :rclk => [:ckbuf_5, :rclk]
  port :ckbuf_5_enb_l => [:ckbuf_5, :enb_l]
  port :ckbuf_5_tmb_l => [:ckbuf_5, :tmb_l]

  instance :ff_data0_1, DffS3, SIZE: 32
  port :jbi_req_buf => [:ff_data0_1, :din]
  port :clk_5 => [:ff_data0_1, :clk]
  port [:ff_data0_1, :q] => :ff_data0_1_q
  port :se => [:ff_data0_1, :se]
  port :ff_data0_1_si => [:ff_data0_1, :si]

  instance :ckbuf_6, ClkenBuf
  port [:ckbuf_6, :clk] => :clk_6
  port :rclk => [:ckbuf_6, :rclk]
  port :ckbuf_6_enb_l => [:ckbuf_6, :enb_l]
  port :ckbuf_6_tmb_l => [:ckbuf_6, :tmb_l]

  instance :ff_data0_2, DffS3, SIZE: 32
  port :jbi_req_buf => [:ff_data0_2, :din]
  port :clk_6 => [:ff_data0_2, :clk]
  port [:ff_data0_2, :q] => :ff_data0_2_q
  port :se => [:ff_data0_2, :se]
  port :ff_data0_2_si => [:ff_data0_2, :si]

  instance :ckbuf_7, ClkenBuf
  port [:ckbuf_7, :clk] => :clk_7
  port :rclk => [:ckbuf_7, :rclk]
  port :ckbuf_7_enb_l => [:ckbuf_7, :enb_l]
  port :ckbuf_7_tmb_l => [:ckbuf_7, :tmb_l]

  instance :ff_instr1, DffS156, SIZE: 19
  port :ff_instr1_din => [:ff_instr1, :din]
  port :clk_7 => [:ff_instr1, :clk]
  port [:ff_instr1, :q] => :ff_instr1_q
  port :se => [:ff_instr1, :se]
  port :ff_instr1_si => [:ff_instr1, :si]

  instance :ckbuf_8, ClkenBuf
  port [:ckbuf_8, :clk] => :clk_8
  port :rclk => [:ckbuf_8, :rclk]
  port :ckbuf_8_enb_l => [:ckbuf_8, :enb_l]
  port :ckbuf_8_tmb_l => [:ckbuf_8, :tmb_l]

  instance :ff_instr1_entry, DffS76, SIZE: 2
  port :rdmad_wr_entry_s2 => [:ff_instr1_entry, :din]
  port :clk_8 => [:ff_instr1_entry, :clk]
  port [:ff_instr1_entry, :q] => :ff_instr1_entry_q
  port :se => [:ff_instr1_entry, :se]
  port :ff_instr1_entry_si => [:ff_instr1_entry, :si]

  instance :ff_instr1_poison, DffS0, SIZE: 1
  port :ff_instr1_poison_din => [:ff_instr1_poison, :din]
  port :clk_7 => [:ff_instr1_poison, :clk]
  port [:ff_instr1_poison, :q] => :ff_instr1_poison_q
  port :se => [:ff_instr1_poison, :se]
  port :ff_instr1_poison_si => [:ff_instr1_poison, :si]

  instance :ff_addr1_1, DffS99, SIZE: 8
  port :ff_addr1_1_din => [:ff_addr1_1, :din]
  port :clk_7 => [:ff_addr1_1, :clk]
  port [:ff_addr1_1, :q] => :ff_addr1_1_q
  port :se => [:ff_addr1_1, :se]
  port :ff_addr1_1_si => [:ff_addr1_1, :si]

  instance :ckbuf_10, ClkenBuf
  port [:ckbuf_10, :clk] => :clk_10
  port :rclk => [:ckbuf_10, :rclk]
  port :ckbuf_10_enb_l => [:ckbuf_10, :enb_l]
  port :ckbuf_10_tmb_l => [:ckbuf_10, :tmb_l]

  instance :ff_addr1_2, DffS3, SIZE: 32
  port :jbi_req_buf => [:ff_addr1_2, :din]
  port :clk_10 => [:ff_addr1_2, :clk]
  port [:ff_addr1_2, :q] => :ff_addr1_2_q
  port :se => [:ff_addr1_2, :se]
  port :ff_addr1_2_si => [:ff_addr1_2, :si]

  instance :ckbuf_11, ClkenBuf
  port [:ckbuf_11, :clk] => :clk_11
  port :rclk => [:ckbuf_11, :rclk]
  port :ckbuf_11_enb_l => [:ckbuf_11, :enb_l]
  port :ckbuf_11_tmb_l => [:ckbuf_11, :tmb_l]

  instance :ff_data1_1, DffS3, SIZE: 32
  port :jbi_req_buf => [:ff_data1_1, :din]
  port :clk_11 => [:ff_data1_1, :clk]
  port [:ff_data1_1, :q] => :ff_data1_1_q
  port :se => [:ff_data1_1, :se]
  port :ff_data1_1_si => [:ff_data1_1, :si]

  instance :ckbuf_12, ClkenBuf
  port [:ckbuf_12, :clk] => :clk_12
  port :rclk => [:ckbuf_12, :rclk]
  port :ckbuf_12_enb_l => [:ckbuf_12, :enb_l]
  port :ckbuf_12_tmb_l => [:ckbuf_12, :tmb_l]

  instance :ff_data1_2, DffS3, SIZE: 32
  port :jbi_req_buf => [:ff_data1_2, :din]
  port :clk_12 => [:ff_data1_2, :clk]
  port [:ff_data1_2, :q] => :ff_data1_2_q
  port :se => [:ff_data1_2, :se]
  port :ff_data1_2_si => [:ff_data1_2, :si]

  instance :mux_rdmatag_wr_addr_s2, Mux2ds162, SIZE: 34
  port [:mux_rdmatag_wr_addr_s2, :dout] => :mux_rdmatag_wr_addr_s2_dout
  port :mux_rdmatag_wr_addr_s2_in0 => [:mux_rdmatag_wr_addr_s2, :in0]
  port :mux_rdmatag_wr_addr_s2_in1 => [:mux_rdmatag_wr_addr_s2, :in1]
  port :mux_rdmatag_wr_addr_s2_sel0 => [:mux_rdmatag_wr_addr_s2, :sel0]
  port :snpctl_wr_ptr => [:mux_rdmatag_wr_addr_s2, :sel1]

  instance :mux_snpdp_rq_winv_s1, Mux2ds77, SIZE: 1
  port [:mux_snpdp_rq_winv_s1, :dout] => :snpdp_rq_winv_s1
  port :mux_snpdp_rq_winv_s1_in0 => [:mux_snpdp_rq_winv_s1, :in0]
  port :mux_snpdp_rq_winv_s1_in1 => [:mux_snpdp_rq_winv_s1, :in1]
  port :mux_snpdp_rq_winv_s1_sel0 => [:mux_snpdp_rq_winv_s1, :sel0]
  port :snpctl_wr_ptr => [:mux_snpdp_rq_winv_s1, :sel1]

  instance :ff_snpctl_rd_ptr_d1, DffS0, SIZE: 1
  port :snpctl_rd_ptr => [:ff_snpctl_rd_ptr_d1, :din]
  port :rclk => [:ff_snpctl_rd_ptr_d1, :clk]
  port [:ff_snpctl_rd_ptr_d1, :q] => :snpctl_rd_ptr_d1
  port :se => [:ff_snpctl_rd_ptr_d1, :se]
  port :ff_snpctl_rd_ptr_d1_si => [:ff_snpctl_rd_ptr_d1, :si]

  instance :mux_instr_px2, Mux2ds125, SIZE: 22
  port [:mux_instr_px2, :dout] => :mux_instr_px2_dout
  port :instr0 => [:mux_instr_px2, :in0]
  port :instr1 => [:mux_instr_px2, :in1]
  port :mux_instr_px2_sel0 => [:mux_instr_px2, :sel0]
  port :snpctl_rd_ptr_d1 => [:mux_instr_px2, :sel1]

  instance :ff_snpctl_rd_ptr_d1_1, DffS0, SIZE: 1
  port :snpctl_rd_ptr => [:ff_snpctl_rd_ptr_d1_1, :din]
  port :rclk => [:ff_snpctl_rd_ptr_d1_1, :clk]
  port [:ff_snpctl_rd_ptr_d1_1, :q] => :snpctl_rd_ptr_d1_1
  port :se => [:ff_snpctl_rd_ptr_d1_1, :se]
  port :ff_snpctl_rd_ptr_d1_1_si => [:ff_snpctl_rd_ptr_d1_1, :si]

  instance :ff_snpctl_rd_ptr_d1_2, DffS0, SIZE: 1
  port :snpctl_rd_ptr => [:ff_snpctl_rd_ptr_d1_2, :din]
  port :rclk => [:ff_snpctl_rd_ptr_d1_2, :clk]
  port [:ff_snpctl_rd_ptr_d1_2, :q] => :snpctl_rd_ptr_d1_2
  port :se => [:ff_snpctl_rd_ptr_d1_2, :se]
  port :ff_snpctl_rd_ptr_d1_2_si => [:ff_snpctl_rd_ptr_d1_2, :si]

  instance :ff_snpctl_rd_ptr_d1_4, DffS0, SIZE: 1
  port :snpctl_rd_ptr => [:ff_snpctl_rd_ptr_d1_4, :din]
  port :rclk => [:ff_snpctl_rd_ptr_d1_4, :clk]
  port [:ff_snpctl_rd_ptr_d1_4, :q] => :snpctl_rd_ptr_d1_4
  port :se => [:ff_snpctl_rd_ptr_d1_4, :se]
  port :ff_snpctl_rd_ptr_d1_4_si => [:ff_snpctl_rd_ptr_d1_4, :si]

  instance :ff_snpctl_rd_ptr_d1_5, DffS0, SIZE: 1
  port :snpctl_rd_ptr => [:ff_snpctl_rd_ptr_d1_5, :din]
  port :rclk => [:ff_snpctl_rd_ptr_d1_5, :clk]
  port [:ff_snpctl_rd_ptr_d1_5, :q] => :snpctl_rd_ptr_d1_5
  port :se => [:ff_snpctl_rd_ptr_d1_5, :se]
  port :ff_snpctl_rd_ptr_d1_5_si => [:ff_snpctl_rd_ptr_d1_5, :si]

  instance :mux_addr_px2_39_18, Mux2ds125, SIZE: 22
  port [:mux_addr_px2_39_18, :dout] => :mux_addr_px2_39_18_dout
  port :mux_addr_px2_39_18_in0 => [:mux_addr_px2_39_18, :in0]
  port :mux_addr_px2_39_18_in1 => [:mux_addr_px2_39_18, :in1]
  port :mux_addr_px2_39_18_sel0 => [:mux_addr_px2_39_18, :sel0]
  port :snpctl_rd_ptr_d1_1 => [:mux_addr_px2_39_18, :sel1]

  instance :mux_addr_px2_17_13, Mux2ds109, SIZE: 5
  port [:mux_addr_px2_17_13, :dout] => :mux_addr_px2_17_13_dout
  port :mux_addr_px2_17_13_in0 => [:mux_addr_px2_17_13, :in0]
  port :mux_addr_px2_17_13_in1 => [:mux_addr_px2_17_13, :in1]
  port :mux_addr_px2_17_13_sel0 => [:mux_addr_px2_17_13, :sel0]
  port :snpctl_rd_ptr_d1_4 => [:mux_addr_px2_17_13, :sel1]

  instance :mux_addr_px2_12_8, Mux2ds109, SIZE: 5
  port [:mux_addr_px2_12_8, :dout] => :mux_addr_px2_12_8_dout
  port :mux_addr_px2_12_8_in0 => [:mux_addr_px2_12_8, :in0]
  port :mux_addr_px2_12_8_in1 => [:mux_addr_px2_12_8, :in1]
  port :mux_addr_px2_12_8_sel0 => [:mux_addr_px2_12_8, :sel0]
  port :snpctl_rd_ptr_d1_5 => [:mux_addr_px2_12_8, :sel1]

  instance :mux_addr_px2_7_0, Mux2ds121, SIZE: 8
  port [:mux_addr_px2_7_0, :dout] => :mux_addr_px2_7_0_dout
  port :mux_addr_px2_7_0_in0 => [:mux_addr_px2_7_0, :in0]
  port :mux_addr_px2_7_0_in1 => [:mux_addr_px2_7_0, :in1]
  port :mux_addr_px2_7_0_sel0 => [:mux_addr_px2_7_0, :sel0]
  port :snpctl_rd_ptr_d1_1 => [:mux_addr_px2_7_0, :sel1]

  instance :mux_data_px2_0, Mux2ds75, SIZE: 32
  port [:mux_data_px2_0, :dout] => :mux_data_px2_0_dout
  port :mux_data_px2_0_in0 => [:mux_data_px2_0, :in0]
  port :mux_data_px2_0_in1 => [:mux_data_px2_0, :in1]
  port :mux_data_px2_0_sel0 => [:mux_data_px2_0, :sel0]
  port :snpctl_rd_ptr_d1_2 => [:mux_data_px2_0, :sel1]

  instance :ff_snpctl_rd_ptr_d1_3, DffS0, SIZE: 1
  port :snpctl_rd_ptr => [:ff_snpctl_rd_ptr_d1_3, :din]
  port :rclk => [:ff_snpctl_rd_ptr_d1_3, :clk]
  port [:ff_snpctl_rd_ptr_d1_3, :q] => :snpctl_rd_ptr_d1_3
  port :se => [:ff_snpctl_rd_ptr_d1_3, :se]
  port :ff_snpctl_rd_ptr_d1_3_si => [:ff_snpctl_rd_ptr_d1_3, :si]

  instance :mux_data_px2_1, Mux2ds75, SIZE: 32
  port [:mux_data_px2_1, :dout] => :mux_data_px2_1_dout
  port :mux_data_px2_1_in0 => [:mux_data_px2_1, :in0]
  port :mux_data_px2_1_in1 => [:mux_data_px2_1, :in1]
  port :mux_data_px2_1_sel0 => [:mux_data_px2_1, :sel0]
  port :snpctl_rd_ptr_d1_3 => [:mux_data_px2_1, :sel1]

  behavior do
    ckbuf_1_enb_l <= (~snp_hdr1_wen0_s0)
    ckbuf_1_tmb_l <= (~se)
    ff_instr0_din <= jbi_req_buf[26..8]
    ff_instr0_si <= lit(0, width: 19)
    ckbuf_2_enb_l <= (~snp_data1_wen0_s2)
    ckbuf_2_tmb_l <= (~se)
    ff_instr0_entry_si <= lit(0, width: 2)
    ff_instr0_poison_din <= jbi_req_buf[27]
    ff_instr0_poison_si <= lit(0, width: 1)
    ff_addr0_1_din <= jbi_req_buf[7..0]
    ff_addr0_1_si <= lit(0, width: 8)
    ckbuf_4_enb_l <= (~snp_hdr2_wen0_s1)
    ckbuf_4_tmb_l <= (~se)
    ff_addr0_2_si <= lit(0, width: 32)
    ckbuf_5_enb_l <= (~snp_data1_wen0_s2)
    ckbuf_5_tmb_l <= (~se)
    ff_data0_1_si <= lit(0, width: 32)
    ckbuf_6_enb_l <= (~snp_data2_wen0_s3)
    ckbuf_6_tmb_l <= (~se)
    ff_data0_2_si <= lit(0, width: 32)
    ckbuf_7_enb_l <= (~snp_hdr1_wen1_s0)
    ckbuf_7_tmb_l <= (~se)
    ff_instr1_din <= jbi_req_buf[26..8]
    ff_instr1_si <= lit(0, width: 19)
    ckbuf_8_enb_l <= (~snp_data1_wen1_s2)
    ckbuf_8_tmb_l <= (~se)
    ff_instr1_entry_si <= lit(0, width: 2)
    ff_instr1_poison_din <= jbi_req_buf[27]
    ff_instr1_poison_si <= lit(0, width: 1)
    ff_addr1_1_din <= jbi_req_buf[7..0]
    ff_addr1_1_si <= lit(0, width: 8)
    ckbuf_10_enb_l <= (~snp_hdr2_wen1_s1)
    ckbuf_10_tmb_l <= (~se)
    ff_addr1_2_si <= lit(0, width: 32)
    ckbuf_11_enb_l <= (~snp_data1_wen1_s2)
    ckbuf_11_tmb_l <= (~se)
    ff_data1_1_si <= lit(0, width: 32)
    ckbuf_12_enb_l <= (~snp_data2_wen1_s3)
    ckbuf_12_tmb_l <= (~se)
    ff_data1_2_si <= lit(0, width: 32)
    rdmatag_wr_addr_s2 <= mux_rdmatag_wr_addr_s2_dout
    mux_rdmatag_wr_addr_s2_in0 <= cat(ff_addr0_1_q, ff_addr0_2_q[31..6])
    mux_rdmatag_wr_addr_s2_in1 <= cat(ff_addr1_1_q, ff_addr1_2_q[31..6])
    mux_rdmatag_wr_addr_s2_sel0 <= (~snpctl_wr_ptr)
    mux_snpdp_rq_winv_s1_in0 <= ff_instr0_q[18]
    mux_snpdp_rq_winv_s1_in1 <= ff_instr1_q[18]
    mux_snpdp_rq_winv_s1_sel0 <= (~snpctl_wr_ptr)
    ff_snpctl_rd_ptr_d1_si <= lit(0, width: 1)
    snpq_arbdp_inst_px2 <= mux_instr_px2_dout
    mux_instr_px2_sel0 <= (~snpctl_rd_ptr_d1)
    ff_snpctl_rd_ptr_d1_1_si <= lit(0, width: 1)
    ff_snpctl_rd_ptr_d1_2_si <= lit(0, width: 1)
    ff_snpctl_rd_ptr_d1_4_si <= lit(0, width: 1)
    ff_snpctl_rd_ptr_d1_5_si <= lit(0, width: 1)
    mux_addr_px2_39_18_in0 <= cat(ff_addr0_1_q, ff_addr0_2_q[31..18])
    mux_addr_px2_39_18_in1 <= cat(ff_addr1_1_q, ff_addr1_2_q[31..18])
    mux_addr_px2_39_18_sel0 <= (~snpctl_rd_ptr_d1_1)
    mux_addr_px2_17_13_in0 <= ff_addr0_2_q[17..13]
    mux_addr_px2_17_13_in1 <= ff_addr1_2_q[17..13]
    mux_addr_px2_17_13_sel0 <= (~snpctl_rd_ptr_d1_4)
    mux_addr_px2_12_8_in0 <= ff_addr0_2_q[12..8]
    mux_addr_px2_12_8_in1 <= ff_addr1_2_q[12..8]
    mux_addr_px2_12_8_sel0 <= (~snpctl_rd_ptr_d1_5)
    mux_addr_px2_7_0_in0 <= ff_addr0_2_q[7..0]
    mux_addr_px2_7_0_in1 <= ff_addr1_2_q[7..0]
    mux_addr_px2_7_0_sel0 <= (~snpctl_rd_ptr_d1_1)
    mux_data_px2_0_in0 <= ff_data0_2_q
    mux_data_px2_0_in1 <= ff_data1_2_q
    mux_data_px2_0_sel0 <= (~snpctl_rd_ptr_d1_2)
    ff_snpctl_rd_ptr_d1_3_si <= lit(0, width: 1)
    mux_data_px2_1_in0 <= ff_data0_1_q
    mux_data_px2_1_in1 <= ff_data1_1_q
    mux_data_px2_1_sel0 <= (~snpctl_rd_ptr_d1_3)
    instr0 <= cat(ff_instr0_poison_q, ff_instr0_entry_q, ff_instr0_q)
    addr0 <= cat(ff_addr0_1_q, ff_addr0_2_q)
    data0 <= cat(ff_data0_1_q, ff_data0_2_q)
    instr1 <= cat(ff_instr1_poison_q, ff_instr1_entry_q, ff_instr1_q)
    addr1 <= cat(ff_addr1_1_q, ff_addr1_2_q)
    data1 <= cat(ff_data1_1_q, ff_data1_2_q)
    snpq_arbdp_addr_px2 <= cat(
      mux_addr_px2_39_18_dout, mux_addr_px2_17_13_dout, mux_addr_px2_12_8_dout, mux_addr_px2_7_0_dout
    )
    snpq_arbdp_data_px2 <= cat(mux_data_px2_1_dout, mux_data_px2_0_dout)
    so <= lit(0, width: 1)
  end
end
