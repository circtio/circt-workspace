# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_snpctl.v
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

# design/sys/iop/sctag/rtl/sctag_snpctl.v:25 (fixed configuration)
class SctagSnpctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_snpctl"
  end

  output :sctag_jbi_por_req
  output :so
  output :sctag_jbi_iq_dequeue
  output :snpq_arbctl_vld_px1
  output :snp_hdr1_wen0_s0
  output :snp_hdr2_wen0_s1
  output :snp_data1_wen0_s2
  output :snp_data2_wen0_s3
  output :snp_hdr1_wen1_s0
  output :snp_hdr2_wen1_s1
  output :snp_data1_wen1_s2
  output :snp_data2_wen1_s3
  output :snpctl_wr_ptr
  output :snpctl_rd_ptr
  output :rdmad_wr_entry_s2, width: 2
  output :rdmatag_wr_en_s2
  output :sctag_scbuf_rdma_wren_s2, width: 16
  output :sctag_scbuf_rdma_wrwl_s2, width: 2
  input :jbi_req_vld_buf
  input :arbctl_snpsel_c1
  input :snpdp_rq_winv_s1
  input :rdmat_wr_entry_s1, width: 2
  input :sctag_por_req
  input :rclk
  input :si
  input :se
  input :arst_l
  input :grst_l

  wire :jbi_req_vld_s0
  wire :wr_ptr_in
  wire :wr_ptr
  wire :rd_ptr_in
  wire :rd_ptr
  wire :winv_reset
  wire :winv_en
  wire :winv_rq_active_s2
  wire :winv_rq_active_s2_1
  wire :sel_snpiq_cnt_reset
  wire :snpiq_cnt_en
  wire :sel_snpiq_cnt_plus0
  wire :snpiq_cnt_rst
  wire :snpiq_cnt_plus0, width: 5
  wire :snpiq_cnt_in, width: 5
  wire :snpiq_cnt, width: 5
  wire :snpq_valid_in, width: 2
  wire :snpq_valid, width: 2
  wire :rdmadata_wen_s1, width: 16
  wire :rdmadata_wen_s2, width: 16
  wire :rdmad_wr_entry_s2_d1, width: 2
  wire :rdmad_wr_wl_s2, width: 2
  wire :dbb_rst_l
  wire :reset_flop_si
  wire :ff_jbi_req_vld_s0_si
  wire :ff_winv_rq_active_s2_si
  wire :mux_snpiq_cnt_dout, width: 5
  wire :mux_snpiq_cnt_in1, width: 5
  wire :mux_snpiq_cnt_sel0
  wire :ff_snpiq_cnt_q, width: 5
  wire :ff_snpiq_cnt_si, width: 5
  wire :ff_wr_ptr_si
  wire :ff_rdmadata_wen_s2_q, width: 16
  wire :ff_rdmadata_wen_s2_si, width: 16
  wire :ff_winv_rq_active_s2_1_si
  wire :ff_rdmad_wr_entry_s2_q, width: 2
  wire :ff_rdmad_wr_entry_s2_si, width: 2
  wire :mux_rdmad_wr_entry_s2_dout, width: 2
  wire :mux_rdmad_wr_entry_s2_sel1
  wire :ff_rdmad_wr_entry_s2_d1_q, width: 2
  wire :ff_rdmad_wr_entry_s2_d1_si, width: 2
  wire :ff_snp_valid_q, width: 2
  wire :ff_snp_valid_si, width: 2
  wire :ff_rd_ptr_si
  wire :rdmadata_wen_s1_0_0
  wire :rdmadata_wen_s1_1_1
  wire :rdmadata_wen_s1_2_2
  wire :rdmadata_wen_s1_3_3
  wire :rdmadata_wen_s1_4_4
  wire :rdmadata_wen_s1_5_5
  wire :rdmadata_wen_s1_6_6
  wire :rdmadata_wen_s1_7_7
  wire :rdmadata_wen_s1_8_8
  wire :rdmadata_wen_s1_9_9
  wire :rdmadata_wen_s1_10_10
  wire :rdmadata_wen_s1_11_11
  wire :rdmadata_wen_s1_12_12
  wire :rdmadata_wen_s1_13_13
  wire :rdmadata_wen_s1_14_14
  wire :rdmadata_wen_s1_15_15
  wire :snpq_valid_in_0_0
  wire :snpq_valid_in_1_1

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_jbi_req_vld_s0, DffS0, SIZE: 1
  port :jbi_req_vld_buf => [:ff_jbi_req_vld_s0, :din]
  port :rclk => [:ff_jbi_req_vld_s0, :clk]
  port [:ff_jbi_req_vld_s0, :q] => :jbi_req_vld_s0
  port :se => [:ff_jbi_req_vld_s0, :se]
  port :ff_jbi_req_vld_s0_si => [:ff_jbi_req_vld_s0, :si]

  instance :ff_winv_rq_active_s2, DffreS107, SIZE: 1
  port :snpdp_rq_winv_s1 => [:ff_winv_rq_active_s2, :din]
  port :winv_reset => [:ff_winv_rq_active_s2, :rst]
  port :winv_en => [:ff_winv_rq_active_s2, :en]
  port :rclk => [:ff_winv_rq_active_s2, :clk]
  port [:ff_winv_rq_active_s2, :q] => :winv_rq_active_s2
  port :se => [:ff_winv_rq_active_s2, :se]
  port :ff_winv_rq_active_s2_si => [:ff_winv_rq_active_s2, :si]

  instance :mux_snpiq_cnt, Mux2ds109, SIZE: 5
  port [:mux_snpiq_cnt, :dout] => :mux_snpiq_cnt_dout
  port :snpiq_cnt_plus0 => [:mux_snpiq_cnt, :in0]
  port :mux_snpiq_cnt_in1 => [:mux_snpiq_cnt, :in1]
  port :mux_snpiq_cnt_sel0 => [:mux_snpiq_cnt, :sel0]
  port :sel_snpiq_cnt_reset => [:mux_snpiq_cnt, :sel1]

  instance :ff_snpiq_cnt, DffreS110, SIZE: 5
  port :snpiq_cnt_in => [:ff_snpiq_cnt, :din]
  port :snpiq_cnt_rst => [:ff_snpiq_cnt, :rst]
  port :snpiq_cnt_en => [:ff_snpiq_cnt, :en]
  port :rclk => [:ff_snpiq_cnt, :clk]
  port [:ff_snpiq_cnt, :q] => :ff_snpiq_cnt_q
  port :se => [:ff_snpiq_cnt, :se]
  port :ff_snpiq_cnt_si => [:ff_snpiq_cnt, :si]

  instance :ff_wr_ptr, DffrlS, SIZE: 1
  port :wr_ptr_in => [:ff_wr_ptr, :din]
  port :rclk => [:ff_wr_ptr, :clk]
  port :dbb_rst_l => [:ff_wr_ptr, :rst_l]
  port [:ff_wr_ptr, :q] => :wr_ptr
  port :se => [:ff_wr_ptr, :se]
  port :ff_wr_ptr_si => [:ff_wr_ptr, :si]

  instance :ff_rdmadata_wen_s2, DffS66, SIZE: 16
  port :rdmadata_wen_s1 => [:ff_rdmadata_wen_s2, :din]
  port :rclk => [:ff_rdmadata_wen_s2, :clk]
  port [:ff_rdmadata_wen_s2, :q] => :ff_rdmadata_wen_s2_q
  port :se => [:ff_rdmadata_wen_s2, :se]
  port :ff_rdmadata_wen_s2_si => [:ff_rdmadata_wen_s2, :si]

  instance :ff_winv_rq_active_s2_1, DffreS107, SIZE: 1
  port :snpdp_rq_winv_s1 => [:ff_winv_rq_active_s2_1, :din]
  port :winv_reset => [:ff_winv_rq_active_s2_1, :rst]
  port :winv_en => [:ff_winv_rq_active_s2_1, :en]
  port :rclk => [:ff_winv_rq_active_s2_1, :clk]
  port [:ff_winv_rq_active_s2_1, :q] => :winv_rq_active_s2_1
  port :se => [:ff_winv_rq_active_s2_1, :se]
  port :ff_winv_rq_active_s2_1_si => [:ff_winv_rq_active_s2_1, :si]

  instance :ff_rdmad_wr_entry_s2, DffS76, SIZE: 2
  port :rdmat_wr_entry_s1 => [:ff_rdmad_wr_entry_s2, :din]
  port :rclk => [:ff_rdmad_wr_entry_s2, :clk]
  port [:ff_rdmad_wr_entry_s2, :q] => :ff_rdmad_wr_entry_s2_q
  port :se => [:ff_rdmad_wr_entry_s2, :se]
  port :ff_rdmad_wr_entry_s2_si => [:ff_rdmad_wr_entry_s2, :si]

  instance :mux_rdmad_wr_entry_s2, Mux2ds104, SIZE: 2
  port [:mux_rdmad_wr_entry_s2, :dout] => :mux_rdmad_wr_entry_s2_dout
  port :rdmad_wr_entry_s2 => [:mux_rdmad_wr_entry_s2, :in0]
  port :rdmad_wr_entry_s2_d1 => [:mux_rdmad_wr_entry_s2, :in1]
  port :rdmatag_wr_en_s2 => [:mux_rdmad_wr_entry_s2, :sel0]
  port :mux_rdmad_wr_entry_s2_sel1 => [:mux_rdmad_wr_entry_s2, :sel1]

  instance :ff_rdmad_wr_entry_s2_d1, DffrlS108, SIZE: 2
  port :rdmad_wr_wl_s2 => [:ff_rdmad_wr_entry_s2_d1, :din]
  port :rclk => [:ff_rdmad_wr_entry_s2_d1, :clk]
  port :dbb_rst_l => [:ff_rdmad_wr_entry_s2_d1, :rst_l]
  port [:ff_rdmad_wr_entry_s2_d1, :q] => :ff_rdmad_wr_entry_s2_d1_q
  port :se => [:ff_rdmad_wr_entry_s2_d1, :se]
  port :ff_rdmad_wr_entry_s2_d1_si => [:ff_rdmad_wr_entry_s2_d1, :si]

  instance :ff_snp_valid, DffrlS108, SIZE: 2
  port :snpq_valid_in => [:ff_snp_valid, :din]
  port :rclk => [:ff_snp_valid, :clk]
  port :dbb_rst_l => [:ff_snp_valid, :rst_l]
  port [:ff_snp_valid, :q] => :ff_snp_valid_q
  port :se => [:ff_snp_valid, :se]
  port :ff_snp_valid_si => [:ff_snp_valid, :si]

  instance :ff_rd_ptr, DffrlS, SIZE: 1
  port :rd_ptr_in => [:ff_rd_ptr, :din]
  port :rclk => [:ff_rd_ptr, :clk]
  port :dbb_rst_l => [:ff_rd_ptr, :rst_l]
  port [:ff_rd_ptr, :q] => :rd_ptr
  port :se => [:ff_rd_ptr, :se]
  port :ff_rd_ptr_si => [:ff_rd_ptr, :si]

  behavior do
    sctag_jbi_por_req <= sctag_por_req
    winv_reset <= (~dbb_rst_l)
    winv_en <= (snpiq_cnt == lit(1, width: 5))
    sel_snpiq_cnt_reset <= (((snpiq_cnt == lit(17, width: 5)) & winv_rq_active_s2) | ((snpiq_cnt == lit(3, width: 5)) & (~winv_rq_active_s2)))
    sel_snpiq_cnt_plus0 <= (reduce_or(snpiq_cnt) | jbi_req_vld_s0)
    snpiq_cnt_plus0 <= (snpiq_cnt + lit(1, width: 5)).resize(5)
    snpiq_cnt_en <= (sel_snpiq_cnt_plus0 | sel_snpiq_cnt_reset)
    snpiq_cnt_rst <= (~dbb_rst_l)
    wr_ptr_in <= ((((~wr_ptr) & sel_snpiq_cnt_reset) | wr_ptr) & (~(wr_ptr & sel_snpiq_cnt_reset)))
    snpctl_wr_ptr <= wr_ptr
    snp_hdr1_wen0_s0 <= (((~wr_ptr) & (snpiq_cnt == lit(0, width: 5))) & jbi_req_vld_s0)
    snp_hdr2_wen0_s1 <= ((~wr_ptr) & (snpiq_cnt == lit(1, width: 5)))
    snp_data1_wen0_s2 <= ((~wr_ptr) & (snpiq_cnt == lit(2, width: 5)))
    snp_data2_wen0_s3 <= ((~wr_ptr) & (snpiq_cnt == lit(3, width: 5)))
    snp_hdr1_wen1_s0 <= ((wr_ptr & (snpiq_cnt == lit(0, width: 5))) & jbi_req_vld_s0)
    snp_hdr2_wen1_s1 <= (wr_ptr & (snpiq_cnt == lit(1, width: 5)))
    snp_data1_wen1_s2 <= (wr_ptr & (snpiq_cnt == lit(2, width: 5)))
    snp_data2_wen1_s3 <= (wr_ptr & (snpiq_cnt == lit(3, width: 5)))
    rdmatag_wr_en_s2 <= (winv_rq_active_s2 & (snpiq_cnt == lit(2, width: 5)))
    sctag_scbuf_rdma_wren_s2 <= (rdmadata_wen_s2 & winv_rq_active_s2_1.replicate(16))
    sctag_scbuf_rdma_wrwl_s2 <= rdmad_wr_wl_s2
    snpq_arbctl_vld_px1 <= reduce_or(snpq_valid)
    rd_ptr_in <= ((((~rd_ptr) & arbctl_snpsel_c1) | rd_ptr) & (~(rd_ptr & arbctl_snpsel_c1)))
    snpctl_rd_ptr <= rd_ptr
    sctag_jbi_iq_dequeue <= arbctl_snpsel_c1
    reset_flop_si <= lit(0, width: 1)
    ff_jbi_req_vld_s0_si <= lit(0, width: 1)
    ff_winv_rq_active_s2_si <= lit(0, width: 1)
    snpiq_cnt_in <= mux_snpiq_cnt_dout
    mux_snpiq_cnt_in1 <= lit(0, width: 5)
    mux_snpiq_cnt_sel0 <= (~sel_snpiq_cnt_reset)
    snpiq_cnt <= ff_snpiq_cnt_q
    ff_snpiq_cnt_si <= lit(0, width: 5)
    ff_wr_ptr_si <= lit(0, width: 1)
    rdmadata_wen_s2 <= ff_rdmadata_wen_s2_q
    ff_rdmadata_wen_s2_si <= lit(0, width: 16)
    ff_winv_rq_active_s2_1_si <= lit(0, width: 1)
    rdmad_wr_entry_s2 <= ff_rdmad_wr_entry_s2_q
    ff_rdmad_wr_entry_s2_si <= lit(0, width: 2)
    rdmad_wr_wl_s2 <= mux_rdmad_wr_entry_s2_dout
    mux_rdmad_wr_entry_s2_sel1 <= (~rdmatag_wr_en_s2)
    rdmad_wr_entry_s2_d1 <= ff_rdmad_wr_entry_s2_d1_q
    ff_rdmad_wr_entry_s2_d1_si <= lit(0, width: 2)
    snpq_valid <= ff_snp_valid_q
    ff_snp_valid_si <= lit(0, width: 2)
    ff_rd_ptr_si <= lit(0, width: 1)
    rdmadata_wen_s1_0_0 <= (snpiq_cnt == lit(1, width: 5))
    rdmadata_wen_s1_1_1 <= (snpiq_cnt == lit(2, width: 5))
    rdmadata_wen_s1_2_2 <= (snpiq_cnt == lit(3, width: 5))
    rdmadata_wen_s1_3_3 <= (snpiq_cnt == lit(4, width: 5))
    rdmadata_wen_s1_4_4 <= (snpiq_cnt == lit(5, width: 5))
    rdmadata_wen_s1_5_5 <= (snpiq_cnt == lit(6, width: 5))
    rdmadata_wen_s1_6_6 <= (snpiq_cnt == lit(7, width: 5))
    rdmadata_wen_s1_7_7 <= (snpiq_cnt == lit(8, width: 5))
    rdmadata_wen_s1_8_8 <= (snpiq_cnt == lit(9, width: 5))
    rdmadata_wen_s1_9_9 <= (snpiq_cnt == lit(10, width: 5))
    rdmadata_wen_s1_10_10 <= (snpiq_cnt == lit(11, width: 5))
    rdmadata_wen_s1_11_11 <= (snpiq_cnt == lit(12, width: 5))
    rdmadata_wen_s1_12_12 <= (snpiq_cnt == lit(13, width: 5))
    rdmadata_wen_s1_13_13 <= (snpiq_cnt == lit(14, width: 5))
    rdmadata_wen_s1_14_14 <= (snpiq_cnt == lit(15, width: 5))
    rdmadata_wen_s1_15_15 <= (snpiq_cnt == lit(16, width: 5))
    rdmadata_wen_s1 <= cat(
      rdmadata_wen_s1_15_15, rdmadata_wen_s1_14_14, rdmadata_wen_s1_13_13, rdmadata_wen_s1_12_12,
      rdmadata_wen_s1_11_11, rdmadata_wen_s1_10_10, rdmadata_wen_s1_9_9, rdmadata_wen_s1_8_8,
      rdmadata_wen_s1_7_7, rdmadata_wen_s1_6_6, rdmadata_wen_s1_5_5, rdmadata_wen_s1_4_4,
      rdmadata_wen_s1_3_3, rdmadata_wen_s1_2_2, rdmadata_wen_s1_1_1, rdmadata_wen_s1_0_0
    )
    snpq_valid_in_0_0 <= ((snpq_valid[0] | ((~wr_ptr) & sel_snpiq_cnt_reset)) & (~((~rd_ptr) & arbctl_snpsel_c1)))
    snpq_valid_in_1_1 <= ((snpq_valid[1] | (wr_ptr & sel_snpiq_cnt_reset)) & (~(rd_ptr & arbctl_snpsel_c1)))
    snpq_valid_in <= cat(snpq_valid_in_1_1, snpq_valid_in_0_0)
    so <= lit(0, width: 1)
  end
end
