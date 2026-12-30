# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_rdmatctl.v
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

# design/sys/iop/sctag/rtl/sctag_rdmatctl.v:26 (fixed configuration)
class SctagRdmatctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_rdmatctl"
  end

  output :rdmat_wr_entry_s1, width: 2
  output :or_rdmat_valid
  output :rdmat_pick_vec, width: 4
  output :rdmatctl_hit_unqual_c2
  output :rdmatctl_mbctl_dep_rdy_en
  output :rdmatctl_mbctl_dep_mbid, width: 4
  output :rdmat_wr_wl_s2, width: 4
  output :sctag_scbuf_fbwr_wl_r2, width: 3
  output :sctag_scbuf_fbrd_en_c3
  output :sctag_scbuf_fbrd_wl_c3, width: 3
  output :sctag_scbuf_word_vld_c7
  output :sctag_scbuf_ctag_en_c7
  output :sctag_scbuf_req_en_c7
  output :sctag_scbuf_word_c7, width: 4
  output :rdmard_cerr_c12
  output :rdmard_uerr_c12
  output :ev_uerr_r6
  output :ev_cerr_r6
  output :so
  output :sctag_scbuf_fbwr_wen_r2, width: 16
  output :sctag_scbuf_fbd_stdatasel_c3
  output :sctag_scbuf_ctag_c7, width: 15
  input :rdmatag_wr_en_s2
  input :reset_rdmat_vld, width: 4
  input :set_rdmat_acked, width: 4
  input :rdmat_cam_match_c2, width: 4
  input :arbctl_wbctl_inst_vld_c2
  input :arbctl_wbctl_hit_off_c1
  input :arbdp_rdma_entry_c3, width: 2
  input :mbctl_wbctl_mbid_c4, width: 4
  input :mbctl_hit_c4
  input :tagctl_rdma_ev_en_c4
  input :scbuf_fbd_stdatasel_c3
  input :scbuf_fbwr_wen_r2, width: 16
  input :rst_tri_en
  input :arst_l
  input :grst_l
  input :rclk
  input :si
  input :se
  input :scbuf_sctag_rdma_cerr_c10
  input :scbuf_sctag_rdma_uerr_c10
  input :scbuf_sctag_ev_uerr_r5
  input :scbuf_sctag_ev_cerr_r5
  input :arbdec_ctag_c6, width: 15
  input :tagctl_inc_rdma_cnt_c4
  input :tagctl_set_rdma_reg_vld_c4
  input :tagctl_jbi_req_en_c6
  input :arbdp_rdmatctl_addr_c6, width: 4
  input :fbctl_fbd_rd_en_c2
  input :fbctl_fbd_rd_entry_c2, width: 3
  input :fbctl_fbd_wr_entry_r1, width: 3

  wire :jbi_req_en_c7
  wire :inc_rdma_cnt_c5
  wire :inc_rdma_cnt_c6
  wire :inc_rdma_cnt_c7
  wire :set_rdma_reg_vld_c5
  wire :set_rdma_reg_vld_c6
  wire :set_rdma_reg_vld_c7
  wire :rdma_state_in, width: 4
  wire :rdma_state_plus1, width: 4
  wire :rdma_state, width: 4
  wire :inc_state_en
  wire :rdma_state_en
  wire :rdma_wr_ptr_s1, width: 4
  wire :rdma_wr_ptr_s2, width: 4
  wire :rdma_valid_prev, width: 4
  wire :rdma_valid, width: 4
  wire :rdma_cam_hit_vec_c2, width: 4
  wire :rdma_cam_hit_vec_c3, width: 4
  wire :rdma_cam_hit_vec_c4, width: 4
  wire :rdmatctl_hit_qual_c2
  wire :rdmatctl_hit_qual_c3
  wire :rdmatctl_hit_qual_c4
  wire :mbid_wr_en
  wire :sel_insert_mbid_c4, width: 4
  wire :mbid0, width: 4
  wire :mbid1, width: 4
  wire :mbid2, width: 4
  wire :mbid3, width: 4
  wire :rdma_mbid_vld_in, width: 4
  wire :rdma_mbid_vld, width: 4
  wire :sel_mbid, width: 4
  wire :sel_def_mbid
  wire :enc_mbid, width: 4
  wire :rdma_acked_in, width: 4
  wire :rdma_acked, width: 4
  wire :rdma_dram_req_in, width: 4
  wire :rdma_dram_req, width: 4
  wire :noalloc_evict_dram_c4, width: 4
  wire :or_rdma_mbid_vld
  wire :rdma_entry_c4, width: 2
  wire :arbctl_wbctl_hit_off_c2
  wire :sel_mbid_rst, width: 4
  wire :dbb_rst_l
  wire :reset_flop_si
  wire :ff_sctag_scbuf_ctag_c7_q, width: 15
  wire :ff_sctag_scbuf_ctag_c7_si, width: 15
  wire :ff_rdma_wr_ptr_s2_q, width: 4
  wire :ff_rdma_wr_ptr_s2_si, width: 4
  wire :ff_valid_bit_q, width: 4
  wire :ff_valid_bit_si, width: 4
  wire :ff_arbctl_wbctl_hit_off_c2_si
  wire :ff_rdma_cam_hit_vec_c3_q, width: 4
  wire :ff_rdma_cam_hit_vec_c3_si, width: 4
  wire :ff_rdma_cam_hit_vec_c4_q, width: 4
  wire :ff_rdma_cam_hit_vec_c4_si, width: 4
  wire :ff_rdmatctl_hit_qual_c3_si
  wire :ff_rdmatctl_hit_qual_c4_si
  wire :ff_mbid0_en
  wire :ff_mbid0_q, width: 4
  wire :ff_mbid0_si, width: 4
  wire :ff_mbid1_en
  wire :ff_mbid1_q, width: 4
  wire :ff_mbid1_si, width: 4
  wire :ff_mbid2_en
  wire :ff_mbid2_q, width: 4
  wire :ff_mbid2_si, width: 4
  wire :ff_mbid3_en
  wire :ff_mbid3_q, width: 4
  wire :ff_mbid3_si, width: 4
  wire :ff_rdma_mbid_vld_q, width: 4
  wire :ff_rdma_mbid_vld_si, width: 4
  wire :rdma_mb_mbid_dout, width: 4
  wire :rdma_mb_mbid_sel0
  wire :rdma_mb_mbid_sel1
  wire :rdma_mb_mbid_sel2
  wire :rdma_mb_mbid_sel3
  wire :ff_rdma_entry_c4_q, width: 2
  wire :ff_rdma_entry_c4_si, width: 2
  wire :ff_dram_req_q, width: 4
  wire :ff_dram_req_si, width: 4
  wire :mux_pick_quad0_in_dout, width: 4
  wire :mux_pick_quad0_in_sel0
  wire :ff_rdma_acked_q, width: 4
  wire :ff_rdma_acked_si, width: 4
  wire :ff_sctag_scbuf_fbrd_en_c3_si
  wire :ff_sctag_scbuf_fbrd_wl_c3_q, width: 3
  wire :ff_sctag_scbuf_fbrd_wl_c3_si, width: 3
  wire :ff_sctag_scbuf_fbwr_wl_r2_q, width: 3
  wire :ff_sctag_scbuf_fbwr_wl_r2_si, width: 3
  wire :ff_inc_rdma_cnt_c5_si
  wire :ff_inc_rdma_cnt_c6_si
  wire :ff_inc_rdma_cnt_c7_si
  wire :ff_set_rdma_reg_vld_c5_si
  wire :ff_set_rdma_reg_vld_c6_si
  wire :ff_set_rdma_reg_vld_c7_si
  wire :ff_tagctl_jbi_req_en_c7_si
  wire :mux_rdma_state_in_dout, width: 4
  wire :mux_rdma_state_in_sel1
  wire :ff_rdmard_st_q, width: 4
  wire :ff_rdmard_st_si, width: 4
  wire :ff_rdmard_cerr_c12_si
  wire :ff_rdmard_uerr_c12_si
  wire :ff_ev_uerr_r6_si
  wire :ff_ev_cerr_r6_si
  wire :rdma_wr_ptr_s1_0_0
  wire :rdma_wr_ptr_s1_1_1
  wire :rdma_wr_ptr_s1_2_2
  wire :rdma_wr_ptr_s1_3_3
  wire :rdmat_wr_entry_s1_0_0
  wire :rdmat_wr_entry_s1_1_1
  wire :sel_mbid_rst_0_0
  wire :sel_mbid_rst_1_1
  wire :sel_mbid_rst_2_2
  wire :sel_mbid_rst_3_3
  wire :noalloc_evict_dram_c4_0_0
  wire :noalloc_evict_dram_c4_1_1
  wire :noalloc_evict_dram_c4_2_2
  wire :noalloc_evict_dram_c4_3_3

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_sctag_scbuf_ctag_c7, DffS71, SIZE: 15
  port :arbdec_ctag_c6 => [:ff_sctag_scbuf_ctag_c7, :din]
  port :rclk => [:ff_sctag_scbuf_ctag_c7, :clk]
  port [:ff_sctag_scbuf_ctag_c7, :q] => :ff_sctag_scbuf_ctag_c7_q
  port :se => [:ff_sctag_scbuf_ctag_c7, :se]
  port :ff_sctag_scbuf_ctag_c7_si => [:ff_sctag_scbuf_ctag_c7, :si]

  instance :ff_rdma_wr_ptr_s2, DffS73, SIZE: 4
  port :rdma_wr_ptr_s1 => [:ff_rdma_wr_ptr_s2, :din]
  port :rclk => [:ff_rdma_wr_ptr_s2, :clk]
  port [:ff_rdma_wr_ptr_s2, :q] => :ff_rdma_wr_ptr_s2_q
  port :se => [:ff_rdma_wr_ptr_s2, :se]
  port :ff_rdma_wr_ptr_s2_si => [:ff_rdma_wr_ptr_s2, :si]

  instance :ff_valid_bit, DffrlS133, SIZE: 4
  port :rdma_valid_prev => [:ff_valid_bit, :din]
  port :rclk => [:ff_valid_bit, :clk]
  port :dbb_rst_l => [:ff_valid_bit, :rst_l]
  port [:ff_valid_bit, :q] => :ff_valid_bit_q
  port :se => [:ff_valid_bit, :se]
  port :ff_valid_bit_si => [:ff_valid_bit, :si]

  instance :ff_arbctl_wbctl_hit_off_c2, DffS0, SIZE: 1
  port :arbctl_wbctl_hit_off_c1 => [:ff_arbctl_wbctl_hit_off_c2, :din]
  port :rclk => [:ff_arbctl_wbctl_hit_off_c2, :clk]
  port [:ff_arbctl_wbctl_hit_off_c2, :q] => :arbctl_wbctl_hit_off_c2
  port :se => [:ff_arbctl_wbctl_hit_off_c2, :se]
  port :ff_arbctl_wbctl_hit_off_c2_si => [:ff_arbctl_wbctl_hit_off_c2, :si]

  instance :ff_rdma_cam_hit_vec_c3, DffS73, SIZE: 4
  port :rdma_cam_hit_vec_c2 => [:ff_rdma_cam_hit_vec_c3, :din]
  port :rclk => [:ff_rdma_cam_hit_vec_c3, :clk]
  port [:ff_rdma_cam_hit_vec_c3, :q] => :ff_rdma_cam_hit_vec_c3_q
  port :se => [:ff_rdma_cam_hit_vec_c3, :se]
  port :ff_rdma_cam_hit_vec_c3_si => [:ff_rdma_cam_hit_vec_c3, :si]

  instance :ff_rdma_cam_hit_vec_c4, DffS73, SIZE: 4
  port :rdma_cam_hit_vec_c3 => [:ff_rdma_cam_hit_vec_c4, :din]
  port :rclk => [:ff_rdma_cam_hit_vec_c4, :clk]
  port [:ff_rdma_cam_hit_vec_c4, :q] => :ff_rdma_cam_hit_vec_c4_q
  port :se => [:ff_rdma_cam_hit_vec_c4, :se]
  port :ff_rdma_cam_hit_vec_c4_si => [:ff_rdma_cam_hit_vec_c4, :si]

  instance :ff_rdmatctl_hit_qual_c3, DffS0, SIZE: 1
  port :rdmatctl_hit_qual_c2 => [:ff_rdmatctl_hit_qual_c3, :din]
  port :rclk => [:ff_rdmatctl_hit_qual_c3, :clk]
  port [:ff_rdmatctl_hit_qual_c3, :q] => :rdmatctl_hit_qual_c3
  port :se => [:ff_rdmatctl_hit_qual_c3, :se]
  port :ff_rdmatctl_hit_qual_c3_si => [:ff_rdmatctl_hit_qual_c3, :si]

  instance :ff_rdmatctl_hit_qual_c4, DffS0, SIZE: 1
  port :rdmatctl_hit_qual_c3 => [:ff_rdmatctl_hit_qual_c4, :din]
  port :rclk => [:ff_rdmatctl_hit_qual_c4, :clk]
  port [:ff_rdmatctl_hit_qual_c4, :q] => :rdmatctl_hit_qual_c4
  port :se => [:ff_rdmatctl_hit_qual_c4, :se]
  port :ff_rdmatctl_hit_qual_c4_si => [:ff_rdmatctl_hit_qual_c4, :si]

  instance :ff_mbid0, DffeS, SIZE: 4
  port :mbctl_wbctl_mbid_c4 => [:ff_mbid0, :din]
  port :ff_mbid0_en => [:ff_mbid0, :en]
  port :rclk => [:ff_mbid0, :clk]
  port [:ff_mbid0, :q] => :ff_mbid0_q
  port :se => [:ff_mbid0, :se]
  port :ff_mbid0_si => [:ff_mbid0, :si]

  instance :ff_mbid1, DffeS, SIZE: 4
  port :mbctl_wbctl_mbid_c4 => [:ff_mbid1, :din]
  port :ff_mbid1_en => [:ff_mbid1, :en]
  port :rclk => [:ff_mbid1, :clk]
  port [:ff_mbid1, :q] => :ff_mbid1_q
  port :se => [:ff_mbid1, :se]
  port :ff_mbid1_si => [:ff_mbid1, :si]

  instance :ff_mbid2, DffeS, SIZE: 4
  port :mbctl_wbctl_mbid_c4 => [:ff_mbid2, :din]
  port :ff_mbid2_en => [:ff_mbid2, :en]
  port :rclk => [:ff_mbid2, :clk]
  port [:ff_mbid2, :q] => :ff_mbid2_q
  port :se => [:ff_mbid2, :se]
  port :ff_mbid2_si => [:ff_mbid2, :si]

  instance :ff_mbid3, DffeS, SIZE: 4
  port :mbctl_wbctl_mbid_c4 => [:ff_mbid3, :din]
  port :ff_mbid3_en => [:ff_mbid3, :en]
  port :rclk => [:ff_mbid3, :clk]
  port [:ff_mbid3, :q] => :ff_mbid3_q
  port :se => [:ff_mbid3, :se]
  port :ff_mbid3_si => [:ff_mbid3, :si]

  instance :ff_rdma_mbid_vld, DffrlS133, SIZE: 4
  port :rdma_mbid_vld_in => [:ff_rdma_mbid_vld, :din]
  port :rclk => [:ff_rdma_mbid_vld, :clk]
  port :dbb_rst_l => [:ff_rdma_mbid_vld, :rst_l]
  port [:ff_rdma_mbid_vld, :q] => :ff_rdma_mbid_vld_q
  port :se => [:ff_rdma_mbid_vld, :se]
  port :ff_rdma_mbid_vld_si => [:ff_rdma_mbid_vld, :si]

  instance :rdma_mb_mbid, Mux4ds112, SIZE: 4
  port [:rdma_mb_mbid, :dout] => :rdma_mb_mbid_dout
  port :mbid0 => [:rdma_mb_mbid, :in0]
  port :mbid1 => [:rdma_mb_mbid, :in1]
  port :mbid2 => [:rdma_mb_mbid, :in2]
  port :mbid3 => [:rdma_mb_mbid, :in3]
  port :rdma_mb_mbid_sel0 => [:rdma_mb_mbid, :sel0]
  port :rdma_mb_mbid_sel1 => [:rdma_mb_mbid, :sel1]
  port :rdma_mb_mbid_sel2 => [:rdma_mb_mbid, :sel2]
  port :rdma_mb_mbid_sel3 => [:rdma_mb_mbid, :sel3]

  instance :ff_rdma_entry_c4, DffS76, SIZE: 2
  port :arbdp_rdma_entry_c3 => [:ff_rdma_entry_c4, :din]
  port :rclk => [:ff_rdma_entry_c4, :clk]
  port [:ff_rdma_entry_c4, :q] => :ff_rdma_entry_c4_q
  port :se => [:ff_rdma_entry_c4, :se]
  port :ff_rdma_entry_c4_si => [:ff_rdma_entry_c4, :si]

  instance :ff_dram_req, DffrlS133, SIZE: 4
  port :rdma_dram_req_in => [:ff_dram_req, :din]
  port :rclk => [:ff_dram_req, :clk]
  port :dbb_rst_l => [:ff_dram_req, :rst_l]
  port [:ff_dram_req, :q] => :ff_dram_req_q
  port :se => [:ff_dram_req, :se]
  port :ff_dram_req_si => [:ff_dram_req, :si]

  instance :mux_pick_quad0_in, Mux2ds94, SIZE: 4
  port [:mux_pick_quad0_in, :dout] => :mux_pick_quad0_in_dout
  port :rdma_dram_req => [:mux_pick_quad0_in, :in0]
  port :rdma_mbid_vld => [:mux_pick_quad0_in, :in1]
  port :mux_pick_quad0_in_sel0 => [:mux_pick_quad0_in, :sel0]
  port :or_rdma_mbid_vld => [:mux_pick_quad0_in, :sel1]

  instance :ff_rdma_acked, DffrlS133, SIZE: 4
  port :rdma_acked_in => [:ff_rdma_acked, :din]
  port :rclk => [:ff_rdma_acked, :clk]
  port :dbb_rst_l => [:ff_rdma_acked, :rst_l]
  port [:ff_rdma_acked, :q] => :ff_rdma_acked_q
  port :se => [:ff_rdma_acked, :se]
  port :ff_rdma_acked_si => [:ff_rdma_acked, :si]

  instance :ff_sctag_scbuf_fbrd_en_c3, DffS0, SIZE: 1
  port :fbctl_fbd_rd_en_c2 => [:ff_sctag_scbuf_fbrd_en_c3, :din]
  port :rclk => [:ff_sctag_scbuf_fbrd_en_c3, :clk]
  port [:ff_sctag_scbuf_fbrd_en_c3, :q] => :sctag_scbuf_fbrd_en_c3
  port :se => [:ff_sctag_scbuf_fbrd_en_c3, :se]
  port :ff_sctag_scbuf_fbrd_en_c3_si => [:ff_sctag_scbuf_fbrd_en_c3, :si]

  instance :ff_sctag_scbuf_fbrd_wl_c3, DffS67, SIZE: 3
  port :fbctl_fbd_rd_entry_c2 => [:ff_sctag_scbuf_fbrd_wl_c3, :din]
  port :rclk => [:ff_sctag_scbuf_fbrd_wl_c3, :clk]
  port [:ff_sctag_scbuf_fbrd_wl_c3, :q] => :ff_sctag_scbuf_fbrd_wl_c3_q
  port :se => [:ff_sctag_scbuf_fbrd_wl_c3, :se]
  port :ff_sctag_scbuf_fbrd_wl_c3_si => [:ff_sctag_scbuf_fbrd_wl_c3, :si]

  instance :ff_sctag_scbuf_fbwr_wl_r2, DffS67, SIZE: 3
  port :fbctl_fbd_wr_entry_r1 => [:ff_sctag_scbuf_fbwr_wl_r2, :din]
  port :rclk => [:ff_sctag_scbuf_fbwr_wl_r2, :clk]
  port [:ff_sctag_scbuf_fbwr_wl_r2, :q] => :ff_sctag_scbuf_fbwr_wl_r2_q
  port :se => [:ff_sctag_scbuf_fbwr_wl_r2, :se]
  port :ff_sctag_scbuf_fbwr_wl_r2_si => [:ff_sctag_scbuf_fbwr_wl_r2, :si]

  instance :ff_inc_rdma_cnt_c5, DffS0, SIZE: 1
  port :tagctl_inc_rdma_cnt_c4 => [:ff_inc_rdma_cnt_c5, :din]
  port :rclk => [:ff_inc_rdma_cnt_c5, :clk]
  port [:ff_inc_rdma_cnt_c5, :q] => :inc_rdma_cnt_c5
  port :se => [:ff_inc_rdma_cnt_c5, :se]
  port :ff_inc_rdma_cnt_c5_si => [:ff_inc_rdma_cnt_c5, :si]

  instance :ff_inc_rdma_cnt_c6, DffS0, SIZE: 1
  port :inc_rdma_cnt_c5 => [:ff_inc_rdma_cnt_c6, :din]
  port :rclk => [:ff_inc_rdma_cnt_c6, :clk]
  port [:ff_inc_rdma_cnt_c6, :q] => :inc_rdma_cnt_c6
  port :se => [:ff_inc_rdma_cnt_c6, :se]
  port :ff_inc_rdma_cnt_c6_si => [:ff_inc_rdma_cnt_c6, :si]

  instance :ff_inc_rdma_cnt_c7, DffS0, SIZE: 1
  port :inc_rdma_cnt_c6 => [:ff_inc_rdma_cnt_c7, :din]
  port :rclk => [:ff_inc_rdma_cnt_c7, :clk]
  port [:ff_inc_rdma_cnt_c7, :q] => :inc_rdma_cnt_c7
  port :se => [:ff_inc_rdma_cnt_c7, :se]
  port :ff_inc_rdma_cnt_c7_si => [:ff_inc_rdma_cnt_c7, :si]

  instance :ff_set_rdma_reg_vld_c5, DffS0, SIZE: 1
  port :tagctl_set_rdma_reg_vld_c4 => [:ff_set_rdma_reg_vld_c5, :din]
  port :rclk => [:ff_set_rdma_reg_vld_c5, :clk]
  port [:ff_set_rdma_reg_vld_c5, :q] => :set_rdma_reg_vld_c5
  port :se => [:ff_set_rdma_reg_vld_c5, :se]
  port :ff_set_rdma_reg_vld_c5_si => [:ff_set_rdma_reg_vld_c5, :si]

  instance :ff_set_rdma_reg_vld_c6, DffS0, SIZE: 1
  port :set_rdma_reg_vld_c5 => [:ff_set_rdma_reg_vld_c6, :din]
  port :rclk => [:ff_set_rdma_reg_vld_c6, :clk]
  port [:ff_set_rdma_reg_vld_c6, :q] => :set_rdma_reg_vld_c6
  port :se => [:ff_set_rdma_reg_vld_c6, :se]
  port :ff_set_rdma_reg_vld_c6_si => [:ff_set_rdma_reg_vld_c6, :si]

  instance :ff_set_rdma_reg_vld_c7, DffS0, SIZE: 1
  port :set_rdma_reg_vld_c6 => [:ff_set_rdma_reg_vld_c7, :din]
  port :rclk => [:ff_set_rdma_reg_vld_c7, :clk]
  port [:ff_set_rdma_reg_vld_c7, :q] => :set_rdma_reg_vld_c7
  port :se => [:ff_set_rdma_reg_vld_c7, :se]
  port :ff_set_rdma_reg_vld_c7_si => [:ff_set_rdma_reg_vld_c7, :si]

  instance :ff_tagctl_jbi_req_en_c7, DffS0, SIZE: 1
  port :tagctl_jbi_req_en_c6 => [:ff_tagctl_jbi_req_en_c7, :din]
  port :rclk => [:ff_tagctl_jbi_req_en_c7, :clk]
  port [:ff_tagctl_jbi_req_en_c7, :q] => :jbi_req_en_c7
  port :se => [:ff_tagctl_jbi_req_en_c7, :se]
  port :ff_tagctl_jbi_req_en_c7_si => [:ff_tagctl_jbi_req_en_c7, :si]

  instance :mux_rdma_state_in, Mux2ds94, SIZE: 4
  port [:mux_rdma_state_in, :dout] => :mux_rdma_state_in_dout
  port :rdma_state_plus1 => [:mux_rdma_state_in, :in0]
  port :arbdp_rdmatctl_addr_c6 => [:mux_rdma_state_in, :in1]
  port :inc_state_en => [:mux_rdma_state_in, :sel0]
  port :mux_rdma_state_in_sel1 => [:mux_rdma_state_in, :sel1]

  instance :ff_rdmard_st, DffeS, SIZE: 4
  port :rdma_state_in => [:ff_rdmard_st, :din]
  port :rdma_state_en => [:ff_rdmard_st, :en]
  port :rclk => [:ff_rdmard_st, :clk]
  port [:ff_rdmard_st, :q] => :ff_rdmard_st_q
  port :se => [:ff_rdmard_st, :se]
  port :ff_rdmard_st_si => [:ff_rdmard_st, :si]

  instance :ff_rdmard_cerr_c12, DffS0, SIZE: 1
  port :scbuf_sctag_rdma_cerr_c10 => [:ff_rdmard_cerr_c12, :din]
  port :rclk => [:ff_rdmard_cerr_c12, :clk]
  port [:ff_rdmard_cerr_c12, :q] => :rdmard_cerr_c12
  port :se => [:ff_rdmard_cerr_c12, :se]
  port :ff_rdmard_cerr_c12_si => [:ff_rdmard_cerr_c12, :si]

  instance :ff_rdmard_uerr_c12, DffS0, SIZE: 1
  port :scbuf_sctag_rdma_uerr_c10 => [:ff_rdmard_uerr_c12, :din]
  port :rclk => [:ff_rdmard_uerr_c12, :clk]
  port [:ff_rdmard_uerr_c12, :q] => :rdmard_uerr_c12
  port :se => [:ff_rdmard_uerr_c12, :se]
  port :ff_rdmard_uerr_c12_si => [:ff_rdmard_uerr_c12, :si]

  instance :ff_ev_uerr_r6, DffS0, SIZE: 1
  port :scbuf_sctag_ev_uerr_r5 => [:ff_ev_uerr_r6, :din]
  port :rclk => [:ff_ev_uerr_r6, :clk]
  port [:ff_ev_uerr_r6, :q] => :ev_uerr_r6
  port :se => [:ff_ev_uerr_r6, :se]
  port :ff_ev_uerr_r6_si => [:ff_ev_uerr_r6, :si]

  instance :ff_ev_cerr_r6, DffS0, SIZE: 1
  port :scbuf_sctag_ev_cerr_r5 => [:ff_ev_cerr_r6, :din]
  port :rclk => [:ff_ev_cerr_r6, :clk]
  port [:ff_ev_cerr_r6, :q] => :ev_cerr_r6
  port :se => [:ff_ev_cerr_r6, :se]
  port :ff_ev_cerr_r6_si => [:ff_ev_cerr_r6, :si]

  behavior do
    sctag_scbuf_fbd_stdatasel_c3 <= scbuf_fbd_stdatasel_c3
    sctag_scbuf_fbwr_wen_r2 <= scbuf_fbwr_wen_r2
    rdmat_wr_wl_s2 <= rdma_wr_ptr_s2
    rdma_valid_prev <= (((rdma_wr_ptr_s2 & rdmatag_wr_en_s2.replicate(4)) | rdma_valid) & (~reset_rdmat_vld))
    rdma_cam_hit_vec_c2 <= (((rdmat_cam_match_c2 & rdma_valid) & rdma_dram_req) & (~(rdma_acked | arbctl_wbctl_hit_off_c2.replicate(4))))
    rdmatctl_hit_unqual_c2 <= reduce_or(rdma_cam_hit_vec_c2)
    rdmatctl_hit_qual_c2 <= (rdmatctl_hit_unqual_c2 & arbctl_wbctl_inst_vld_c2)
    mbid_wr_en <= (rdmatctl_hit_qual_c4 & (~mbctl_hit_c4))
    sel_insert_mbid_c4 <= (mbid_wr_en.replicate(4) & rdma_cam_hit_vec_c4)
    rdma_mbid_vld_in <= ((rdma_mbid_vld | sel_insert_mbid_c4) & (~sel_mbid))
    sel_mbid <= (rdma_acked & rdma_mbid_vld)
    sel_def_mbid <= (~((sel_mbid[2] | sel_mbid[1]) | sel_mbid[0]))
    rdmatctl_mbctl_dep_rdy_en <= reduce_or(sel_mbid)
    rdmatctl_mbctl_dep_mbid <= enc_mbid
    rdma_dram_req_in <= ((rdma_dram_req | noalloc_evict_dram_c4) & (~reset_rdmat_vld))
    or_rdmat_valid <= reduce_or(rdma_dram_req)
    or_rdma_mbid_vld <= reduce_or((rdma_dram_req & rdma_mbid_vld))
    rdma_acked_in <= ((rdma_acked | set_rdmat_acked) & (~reset_rdmat_vld))
    sctag_scbuf_word_vld_c7 <= inc_rdma_cnt_c7
    sctag_scbuf_ctag_en_c7 <= set_rdma_reg_vld_c7
    sctag_scbuf_req_en_c7 <= jbi_req_en_c7
    inc_state_en <= (inc_rdma_cnt_c6 & (~set_rdma_reg_vld_c6))
    rdma_state_en <= (inc_rdma_cnt_c6 | set_rdma_reg_vld_c6)
    rdma_state_plus1 <= (rdma_state + lit(1, width: 4)).resize(4)
    sctag_scbuf_word_c7 <= rdma_state
    reset_flop_si <= lit(0, width: 1)
    sctag_scbuf_ctag_c7 <= ff_sctag_scbuf_ctag_c7_q
    ff_sctag_scbuf_ctag_c7_si <= lit(0, width: 15)
    rdma_wr_ptr_s2 <= ff_rdma_wr_ptr_s2_q
    ff_rdma_wr_ptr_s2_si <= lit(0, width: 4)
    rdma_valid <= ff_valid_bit_q
    ff_valid_bit_si <= lit(0, width: 4)
    ff_arbctl_wbctl_hit_off_c2_si <= lit(0, width: 1)
    rdma_cam_hit_vec_c3 <= ff_rdma_cam_hit_vec_c3_q
    ff_rdma_cam_hit_vec_c3_si <= lit(0, width: 4)
    rdma_cam_hit_vec_c4 <= ff_rdma_cam_hit_vec_c4_q
    ff_rdma_cam_hit_vec_c4_si <= lit(0, width: 4)
    ff_rdmatctl_hit_qual_c3_si <= lit(0, width: 1)
    ff_rdmatctl_hit_qual_c4_si <= lit(0, width: 1)
    ff_mbid0_en <= sel_insert_mbid_c4[0]
    mbid0 <= ff_mbid0_q
    ff_mbid0_si <= lit(0, width: 4)
    ff_mbid1_en <= sel_insert_mbid_c4[1]
    mbid1 <= ff_mbid1_q
    ff_mbid1_si <= lit(0, width: 4)
    ff_mbid2_en <= sel_insert_mbid_c4[2]
    mbid2 <= ff_mbid2_q
    ff_mbid2_si <= lit(0, width: 4)
    ff_mbid3_en <= sel_insert_mbid_c4[3]
    mbid3 <= ff_mbid3_q
    ff_mbid3_si <= lit(0, width: 4)
    rdma_mbid_vld <= ff_rdma_mbid_vld_q
    ff_rdma_mbid_vld_si <= lit(0, width: 4)
    enc_mbid <= rdma_mb_mbid_dout
    rdma_mb_mbid_sel0 <= sel_mbid_rst_0_0
    rdma_mb_mbid_sel1 <= sel_mbid_rst_1_1
    rdma_mb_mbid_sel2 <= sel_mbid_rst_2_2
    rdma_mb_mbid_sel3 <= sel_mbid_rst_3_3
    rdma_entry_c4 <= ff_rdma_entry_c4_q
    ff_rdma_entry_c4_si <= lit(0, width: 2)
    rdma_dram_req <= ff_dram_req_q
    ff_dram_req_si <= lit(0, width: 4)
    rdmat_pick_vec <= mux_pick_quad0_in_dout
    mux_pick_quad0_in_sel0 <= (~or_rdma_mbid_vld)
    rdma_acked <= ff_rdma_acked_q
    ff_rdma_acked_si <= lit(0, width: 4)
    ff_sctag_scbuf_fbrd_en_c3_si <= lit(0, width: 1)
    sctag_scbuf_fbrd_wl_c3 <= ff_sctag_scbuf_fbrd_wl_c3_q
    ff_sctag_scbuf_fbrd_wl_c3_si <= lit(0, width: 3)
    sctag_scbuf_fbwr_wl_r2 <= ff_sctag_scbuf_fbwr_wl_r2_q
    ff_sctag_scbuf_fbwr_wl_r2_si <= lit(0, width: 3)
    ff_inc_rdma_cnt_c5_si <= lit(0, width: 1)
    ff_inc_rdma_cnt_c6_si <= lit(0, width: 1)
    ff_inc_rdma_cnt_c7_si <= lit(0, width: 1)
    ff_set_rdma_reg_vld_c5_si <= lit(0, width: 1)
    ff_set_rdma_reg_vld_c6_si <= lit(0, width: 1)
    ff_set_rdma_reg_vld_c7_si <= lit(0, width: 1)
    ff_tagctl_jbi_req_en_c7_si <= lit(0, width: 1)
    rdma_state_in <= mux_rdma_state_in_dout
    mux_rdma_state_in_sel1 <= (~inc_state_en)
    rdma_state <= ff_rdmard_st_q
    ff_rdmard_st_si <= lit(0, width: 4)
    ff_rdmard_cerr_c12_si <= lit(0, width: 1)
    ff_rdmard_uerr_c12_si <= lit(0, width: 1)
    ff_ev_uerr_r6_si <= lit(0, width: 1)
    ff_ev_cerr_r6_si <= lit(0, width: 1)
    rdma_wr_ptr_s1_0_0 <= (~rdma_valid[0])
    rdma_wr_ptr_s1_1_1 <= (rdma_valid[0] & (~rdma_valid[1]))
    rdma_wr_ptr_s1_2_2 <= ((rdma_valid[0] & rdma_valid[1]) & (~rdma_valid[2]))
    rdma_wr_ptr_s1_3_3 <= (((rdma_valid[0] & rdma_valid[1]) & rdma_valid[2]) & (~rdma_valid[3]))
    rdma_wr_ptr_s1 <= cat(rdma_wr_ptr_s1_3_3, rdma_wr_ptr_s1_2_2, rdma_wr_ptr_s1_1_1, rdma_wr_ptr_s1_0_0)
    rdmat_wr_entry_s1_0_0 <= (rdma_wr_ptr_s1_1_1 | rdma_wr_ptr_s1_3_3)
    rdmat_wr_entry_s1_1_1 <= (rdma_wr_ptr_s1_2_2 | rdma_wr_ptr_s1_3_3)
    rdmat_wr_entry_s1 <= cat(rdmat_wr_entry_s1_1_1, rdmat_wr_entry_s1_0_0)
    sel_mbid_rst_0_0 <= (sel_mbid[0] & (~rst_tri_en))
    sel_mbid_rst_1_1 <= (sel_mbid[1] & (~rst_tri_en))
    sel_mbid_rst_2_2 <= (sel_mbid[2] & (~rst_tri_en))
    sel_mbid_rst_3_3 <= (sel_def_mbid | rst_tri_en)
    sel_mbid_rst <= cat(sel_mbid_rst_3_3, sel_mbid_rst_2_2, sel_mbid_rst_1_1, sel_mbid_rst_0_0)
    noalloc_evict_dram_c4_0_0 <= ((rdma_entry_c4 == lit(0, width: 2)) & tagctl_rdma_ev_en_c4)
    noalloc_evict_dram_c4_1_1 <= ((rdma_entry_c4 == lit(1, width: 2)) & tagctl_rdma_ev_en_c4)
    noalloc_evict_dram_c4_2_2 <= ((rdma_entry_c4 == lit(2, width: 2)) & tagctl_rdma_ev_en_c4)
    noalloc_evict_dram_c4_3_3 <= ((rdma_entry_c4 == lit(3, width: 2)) & tagctl_rdma_ev_en_c4)
    noalloc_evict_dram_c4 <= cat(
      noalloc_evict_dram_c4_3_3, noalloc_evict_dram_c4_2_2, noalloc_evict_dram_c4_1_1,
      noalloc_evict_dram_c4_0_0
    )
    so <= lit(0, width: 1)
  end
end
