# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_wbctl.v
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

# design/sys/iop/sctag/rtl/sctag_wbctl.v:22 (fixed configuration)
class SctagWbctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_wbctl"
  end

  output :so
  output :wbtag_write_wl_c4, width: 8
  output :wbtag_write_en_c4
  output :wb_read_wl, width: 8
  output :wb_read_en
  output :sctag_scbuf_wbwr_wl_c6, width: 3
  output :sctag_scbuf_wbwr_wen_c6, width: 4
  output :sctag_scbuf_wbrd_wl_r0, width: 3
  output :sctag_scbuf_wbrd_en_r0
  output :sctag_scbuf_ev_dword_r0, width: 3
  output :sctag_scbuf_evict_en_r0
  output :sctag_dram_wr_req
  output :wbctl_hit_unqual_c2
  output :wbctl_mbctl_dep_rdy_en
  output :wbctl_mbctl_dep_mbid, width: 4
  output :wbctl_arbctl_full_px1
  output :rdmat_read_wl, width: 4
  output :rdmat_read_en
  output :wbctl_wr_addr_sel
  output :wb_or_rdma_wr_req_en
  output :sctag_scbuf_rdma_rdwl_r0, width: 2
  output :sctag_scbuf_rdma_rden_r0
  output :reset_rdmat_vld, width: 4
  output :set_rdmat_acked, width: 4
  output :sctag_jbi_wib_dequeue
  input :si
  input :se
  input :rclk
  input :arst_l
  input :grst_l
  input :dbginit_l
  input :rst_tri_en
  input :dirty_evict_c3
  input :arbdp_inst_fb_c2
  input :mbctl_wbctl_mbid_c4, width: 4
  input :mbctl_hit_c4
  input :mbctl_fbctl_dram_pick
  input :l2_bypass_mode_on
  input :wb_cam_match_c2, width: 8
  input :c1_addr_eq_wb_c4
  input :arbctl_wbctl_hit_off_c1
  input :arbctl_wbctl_inst_vld_c2
  input :dram_sctag_wr_ack
  input :rdmat_pick_vec, width: 4
  input :or_rdmat_valid

  wire :dram_sctag_wr_ack_d1
  wire :wb_valid_in, width: 8
  wire :wb_valid, width: 8
  wire :or_wb_valid
  wire :enc_write_wl_c5, width: 3
  wire :enc_write_wl_c6, width: 3
  wire :wb_cam_hit_vec_c2, width: 8
  wire :wb_cam_hit_vec_c3, width: 8
  wire :wb_cam_hit_vec_c4, width: 8
  wire :wbctl_hit_qual_c2
  wire :wbctl_hit_qual_c3
  wire :wbctl_hit_qual_c4
  wire :set_wb_valid, width: 8
  wire :reset_wb_valid, width: 8
  wire :set_wb_acked, width: 8
  wire :wb_acked_in, width: 8
  wire :wb_acked, width: 8
  wire :mbid_wr_en
  wire :sel_insert_mbid_c4, width: 8
  wire :mbid0, width: 4
  wire :mbid1, width: 4
  wire :mbid2, width: 4
  wire :mbid3, width: 4
  wire :mbid4, width: 4
  wire :mbid5, width: 4
  wire :mbid6, width: 4
  wire :mbid7, width: 4
  wire :wb_mbid_vld_in, width: 8
  wire :wb_mbid_vld, width: 8
  wire :or_wb_mbid_vld_in
  wire :or_wb_mbid_vld
  wire :sel_mbid, width: 8
  wire :sel_default_mux1
  wire :sel_default_mux2
  wire :sel_default_mbentry
  wire :sel_mbid3t0, width: 4
  wire :sel_mbid7t4, width: 4
  wire :sel_mbid7t0, width: 4
  wire :can_req_dram
  wire :enter_state0
  wire :leave_state0
  wire :enter_state1
  wire :leave_state1
  wire :enter_state2
  wire :leave_state2
  wire :next_state, width: 3
  wire :state, width: 3
  wire :dram_req_pending_in
  wire :dram_req_pending
  wire :inc_cycle_count
  wire :cycle_count_plus1, width: 4
  wire :next_cycle_count, width: 4
  wire :cycle_count_in, width: 4
  wire :cycle_count, width: 4
  wire :sctag_scbuf_evict_en_r0_d1
  wire :init_pick_state
  wire :sel_lshift_quad
  wire :sel_same_quad
  wire :lshift_quad_state, width: 3
  wire :quad_state_in, width: 3
  wire :quad_state, width: 3
  wire :sel_lshift_quad0
  wire :sel_same_quad0
  wire :lshift_quad0_state, width: 4
  wire :quad0_state_in, width: 4
  wire :quad0_state, width: 4
  wire :sel_lshift_quad1
  wire :sel_same_quad1
  wire :lshift_quad1_state, width: 4
  wire :quad1_state_in, width: 4
  wire :quad1_state, width: 4
  wire :sel_lshift_quad2
  wire :sel_same_quad2
  wire :lshift_quad2_state, width: 4
  wire :quad2_state_in, width: 4
  wire :quad2_state, width: 4
  wire :pick_quad0_sel, width: 4
  wire :pick_quad1_sel, width: 4
  wire :pick_quad2_sel, width: 4
  wire :pick_quad_sel, width: 3
  wire :pick_quad0_in, width: 4
  wire :pick_quad1_in, width: 4
  wire :pick_quad2_in, width: 4
  wire :pick_quad_in, width: 3
  wire :pick_wb_read_wl, width: 8
  wire :pick_rdmat_read_wl, width: 4
  wire :latched_wb_read_wl, width: 8
  wire :latched_rdmad_read_wl, width: 4
  wire :latched_rdma_read_en
  wire :latched_wb_read_en
  wire :wb_count, width: 4
  wire :next_wb_count, width: 4
  wire :wb_count_plus1, width: 4
  wire :wb_count_minus1, width: 4
  wire :inc_wb_count
  wire :dec_wb_count
  wire :same_wb_count
  wire :wb_count_5
  wire :wb_count_5_plus
  wire :wbctl_arbctl_full_px1_in
  wire :sctag_jbi_wib_dequeue_prev
  wire :wbtag_write_wl_c5, width: 8
  wire :bypass_en_c1
  wire :bypass_en_c2
  wire :bypass_hit_en_c2
  wire :wb_cam_hit_vec_tmp_c2, width: 8
  wire :wbtag_write_en_c3
  wire :dbb_rst_l
  wire :sel_mbid_rst, width: 8
  wire :arbctl_wbctl_inst_vld_c3
  wire :arbdp_inst_fb_c3
  wire :arbctl_wbctl_hit_off_c2
  wire :l2_bypass_mode_on_d1
  wire :wbtag_write_we_c5
  wire :wbtag_write_we_c6
  wire :reset_flop_si
  wire :ff_arbctl_wbctl_inst_vld_c3_si
  wire :ff_arbdp_inst_fb_c3_si
  wire :ff_arbctl_wbctl_hit_off_c2_si
  wire :ff_dram_sctag_wr_ack_d1_si
  wire :ff_wbtag_write_wl_c5_q, width: 8
  wire :ff_wbtag_write_wl_c5_si, width: 8
  wire :ff_enc_write_wl_c6_q, width: 3
  wire :ff_enc_write_wl_c6_si, width: 3
  wire :ff_l2_bypass_mode_on_d1_si
  wire :ff_wbtag_write_en_c4_si
  wire :ff_wbtag_write_we_c5_si
  wire :ff_wbtag_write_we_c6_si
  wire :ff_wb_valid_q, width: 8
  wire :ff_wb_valid_si, width: 8
  wire :ff_wb_acked_q, width: 8
  wire :ff_wb_acked_si, width: 8
  wire :ff_bypass_en_c2_si
  wire :ff_wb_cam_hit_vec_c3_q, width: 8
  wire :ff_wb_cam_hit_vec_c3_si, width: 8
  wire :ff_wb_cam_hit_vec_c4_q, width: 8
  wire :ff_wb_cam_hit_vec_c4_si, width: 8
  wire :ff_wbctl_hit_qual_c3_si
  wire :ff_wbctl_hit_qual_c4_si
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
  wire :ff_mbid4_en
  wire :ff_mbid4_q, width: 4
  wire :ff_mbid4_si, width: 4
  wire :ff_mbid5_en
  wire :ff_mbid5_q, width: 4
  wire :ff_mbid5_si, width: 4
  wire :ff_mbid6_en
  wire :ff_mbid6_q, width: 4
  wire :ff_mbid6_si, width: 4
  wire :ff_mbid7_en
  wire :ff_mbid7_q, width: 4
  wire :ff_mbid7_si, width: 4
  wire :ff_wb_mbid_vld_q, width: 8
  wire :ff_wb_mbid_vld_si, width: 8
  wire :ff_or_wb_mbid_vld_si
  wire :mux_sel_mbid3t0_dout, width: 4
  wire :mux_sel_mbid3t0_sel0
  wire :mux_sel_mbid3t0_sel1
  wire :mux_sel_mbid3t0_sel2
  wire :mux_sel_mbid3t0_sel3
  wire :mux_sel_mbid7t4_dout, width: 4
  wire :mux_sel_mbid7t4_sel0
  wire :mux_sel_mbid7t4_sel1
  wire :mux_sel_mbid7t4_sel2
  wire :mux_sel_mbid7t4_sel3
  wire :mux_sel_mbid7t0_dout, width: 4
  wire :mux_sel_mbid7t0_sel1
  wire :ff_state_q, width: 3
  wire :ff_state_si, width: 3
  wire :ff_dram_req_pending_si
  wire :mux_cycle_count_in_dout, width: 4
  wire :mux_cycle_count_in_sel0
  wire :ff_cycle_count_q, width: 4
  wire :ff_cycle_count_si, width: 4
  wire :ff_latched_wb_read_wl_q, width: 8
  wire :ff_latched_wb_read_wl_si, width: 8
  wire :ff_latched_wb_read_en_si
  wire :ff_latched_rdmad_read_wl_q, width: 4
  wire :ff_latched_rdmad_read_wl_si, width: 4
  wire :ff_latched_rdma_read_en_si
  wire :ff_wbctl_wr_addr_sel_si
  wire :ff_wb_or_rdma_wr_req_en_si
  wire :ff_sctag_dram_wr_req_si
  wire :ff_sctag_scbuf_evict_en_r0_d1_si
  wire :ff_sctag_jbi_wib_dequeue_si
  wire :mux_pick_quad0_in_dout, width: 4
  wire :mux_pick_quad0_in_in0, width: 4
  wire :mux_pick_quad0_in_in1, width: 4
  wire :mux_pick_quad0_in_sel0
  wire :mux_pick_quad1_in_dout, width: 4
  wire :mux_pick_quad1_in_in0, width: 4
  wire :mux_pick_quad1_in_in1, width: 4
  wire :mux_pick_quad1_in_sel0
  wire :mux_quad_state_in_dout, width: 3
  wire :mux_quad_state_in_in0, width: 3
  wire :ff_quad_state_q, width: 3
  wire :ff_quad_state_si, width: 3
  wire :mux_quad0_state_in_dout, width: 4
  wire :mux_quad0_state_in_in0, width: 4
  wire :ff_quad0_state_q, width: 4
  wire :ff_quad0_state_si, width: 4
  wire :mux_quad1_state_in_dout, width: 4
  wire :mux_quad1_state_in_in0, width: 4
  wire :ff_quad1_state_q, width: 4
  wire :ff_quad1_state_si, width: 4
  wire :mux_quad2_state_in_dout, width: 4
  wire :mux_quad2_state_in_in0, width: 4
  wire :ff_quad2_state_q, width: 4
  wire :ff_quad2_state_si, width: 4
  wire :mux_next_wb_count_dout, width: 4
  wire :ff_wb_count_q, width: 4
  wire :ff_wb_count_si, width: 4
  wire :ff_wbctl_arbctl_full_px1_si
  wire :wbtag_write_wl_c4_0_0
  wire :wbtag_write_wl_c4_1_1
  wire :wbtag_write_wl_c4_2_2
  wire :wbtag_write_wl_c4_3_3
  wire :wbtag_write_wl_c4_4_4
  wire :wbtag_write_wl_c4_5_5
  wire :wbtag_write_wl_c4_6_6
  wire :wbtag_write_wl_c4_7_7
  wire :enc_write_wl_c5_0_0
  wire :enc_write_wl_c5_1_1
  wire :enc_write_wl_c5_2_2
  wire :sel_mbid_rst_0_0
  wire :sel_mbid_rst_1_1
  wire :sel_mbid_rst_2_2
  wire :sel_mbid_rst_3_3
  wire :sel_mbid_rst_4_4
  wire :sel_mbid_rst_5_5
  wire :sel_mbid_rst_6_6
  wire :sel_mbid_rst_7_7
  wire :next_state_0_0
  wire :next_state_1_1
  wire :next_state_2_2
  wire :sctag_scbuf_wbrd_wl_r0_0_0
  wire :sctag_scbuf_wbrd_wl_r0_1_1
  wire :sctag_scbuf_wbrd_wl_r0_2_2
  wire :sctag_scbuf_rdma_rdwl_r0_0_0
  wire :sctag_scbuf_rdma_rdwl_r0_1_1
  wire :pick_quad_in_0_0
  wire :pick_quad_in_1_1
  wire :pick_quad_in_2_2
  wire :pick_quad0_sel_0_0
  wire :pick_quad0_sel_1_1
  wire :pick_quad0_sel_2_2
  wire :pick_quad0_sel_3_3
  wire :pick_quad1_sel_0_0
  wire :pick_quad1_sel_1_1
  wire :pick_quad1_sel_2_2
  wire :pick_quad1_sel_3_3
  wire :pick_quad2_sel_0_0
  wire :pick_quad2_sel_1_1
  wire :pick_quad2_sel_2_2
  wire :pick_quad2_sel_3_3
  wire :pick_quad_sel_0_0
  wire :pick_quad_sel_1_1
  wire :pick_quad_sel_2_2
  wire :pick_wb_read_wl_3_0, width: 4
  wire :pick_wb_read_wl_7_4, width: 4

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_arbctl_wbctl_inst_vld_c3, DffS0, SIZE: 1
  port :arbctl_wbctl_inst_vld_c2 => [:ff_arbctl_wbctl_inst_vld_c3, :din]
  port :rclk => [:ff_arbctl_wbctl_inst_vld_c3, :clk]
  port [:ff_arbctl_wbctl_inst_vld_c3, :q] => :arbctl_wbctl_inst_vld_c3
  port :se => [:ff_arbctl_wbctl_inst_vld_c3, :se]
  port :ff_arbctl_wbctl_inst_vld_c3_si => [:ff_arbctl_wbctl_inst_vld_c3, :si]

  instance :ff_arbdp_inst_fb_c3, DffS0, SIZE: 1
  port :arbdp_inst_fb_c2 => [:ff_arbdp_inst_fb_c3, :din]
  port :rclk => [:ff_arbdp_inst_fb_c3, :clk]
  port [:ff_arbdp_inst_fb_c3, :q] => :arbdp_inst_fb_c3
  port :se => [:ff_arbdp_inst_fb_c3, :se]
  port :ff_arbdp_inst_fb_c3_si => [:ff_arbdp_inst_fb_c3, :si]

  instance :ff_arbctl_wbctl_hit_off_c2, DffS0, SIZE: 1
  port :arbctl_wbctl_hit_off_c1 => [:ff_arbctl_wbctl_hit_off_c2, :din]
  port :rclk => [:ff_arbctl_wbctl_hit_off_c2, :clk]
  port [:ff_arbctl_wbctl_hit_off_c2, :q] => :arbctl_wbctl_hit_off_c2
  port :se => [:ff_arbctl_wbctl_hit_off_c2, :se]
  port :ff_arbctl_wbctl_hit_off_c2_si => [:ff_arbctl_wbctl_hit_off_c2, :si]

  instance :ff_dram_sctag_wr_ack_d1, DffS0, SIZE: 1
  port :dram_sctag_wr_ack => [:ff_dram_sctag_wr_ack_d1, :din]
  port :rclk => [:ff_dram_sctag_wr_ack_d1, :clk]
  port [:ff_dram_sctag_wr_ack_d1, :q] => :dram_sctag_wr_ack_d1
  port :se => [:ff_dram_sctag_wr_ack_d1, :se]
  port :ff_dram_sctag_wr_ack_d1_si => [:ff_dram_sctag_wr_ack_d1, :si]

  instance :ff_wbtag_write_wl_c5, DffS99, SIZE: 8
  port :wbtag_write_wl_c4 => [:ff_wbtag_write_wl_c5, :din]
  port :rclk => [:ff_wbtag_write_wl_c5, :clk]
  port [:ff_wbtag_write_wl_c5, :q] => :ff_wbtag_write_wl_c5_q
  port :se => [:ff_wbtag_write_wl_c5, :se]
  port :ff_wbtag_write_wl_c5_si => [:ff_wbtag_write_wl_c5, :si]

  instance :ff_enc_write_wl_c6, DffS67, SIZE: 3
  port :enc_write_wl_c5 => [:ff_enc_write_wl_c6, :din]
  port :rclk => [:ff_enc_write_wl_c6, :clk]
  port [:ff_enc_write_wl_c6, :q] => :ff_enc_write_wl_c6_q
  port :se => [:ff_enc_write_wl_c6, :se]
  port :ff_enc_write_wl_c6_si => [:ff_enc_write_wl_c6, :si]

  instance :ff_l2_bypass_mode_on_d1, DffS0, SIZE: 1
  port :l2_bypass_mode_on => [:ff_l2_bypass_mode_on_d1, :din]
  port :rclk => [:ff_l2_bypass_mode_on_d1, :clk]
  port [:ff_l2_bypass_mode_on_d1, :q] => :l2_bypass_mode_on_d1
  port :se => [:ff_l2_bypass_mode_on_d1, :se]
  port :ff_l2_bypass_mode_on_d1_si => [:ff_l2_bypass_mode_on_d1, :si]

  instance :ff_wbtag_write_en_c4, DffS0, SIZE: 1
  port :wbtag_write_en_c3 => [:ff_wbtag_write_en_c4, :din]
  port :rclk => [:ff_wbtag_write_en_c4, :clk]
  port [:ff_wbtag_write_en_c4, :q] => :wbtag_write_en_c4
  port :se => [:ff_wbtag_write_en_c4, :se]
  port :ff_wbtag_write_en_c4_si => [:ff_wbtag_write_en_c4, :si]

  instance :ff_wbtag_write_we_c5, DffS0, SIZE: 1
  port :wbtag_write_en_c4 => [:ff_wbtag_write_we_c5, :din]
  port :rclk => [:ff_wbtag_write_we_c5, :clk]
  port [:ff_wbtag_write_we_c5, :q] => :wbtag_write_we_c5
  port :se => [:ff_wbtag_write_we_c5, :se]
  port :ff_wbtag_write_we_c5_si => [:ff_wbtag_write_we_c5, :si]

  instance :ff_wbtag_write_we_c6, DffS0, SIZE: 1
  port :wbtag_write_we_c5 => [:ff_wbtag_write_we_c6, :din]
  port :rclk => [:ff_wbtag_write_we_c6, :clk]
  port [:ff_wbtag_write_we_c6, :q] => :wbtag_write_we_c6
  port :se => [:ff_wbtag_write_we_c6, :se]
  port :ff_wbtag_write_we_c6_si => [:ff_wbtag_write_we_c6, :si]

  instance :ff_wb_valid, DffrlS116, SIZE: 8
  port :wb_valid_in => [:ff_wb_valid, :din]
  port :rclk => [:ff_wb_valid, :clk]
  port :dbb_rst_l => [:ff_wb_valid, :rst_l]
  port [:ff_wb_valid, :q] => :ff_wb_valid_q
  port :se => [:ff_wb_valid, :se]
  port :ff_wb_valid_si => [:ff_wb_valid, :si]

  instance :ff_wb_acked, DffrlS116, SIZE: 8
  port :wb_acked_in => [:ff_wb_acked, :din]
  port :rclk => [:ff_wb_acked, :clk]
  port :dbb_rst_l => [:ff_wb_acked, :rst_l]
  port [:ff_wb_acked, :q] => :ff_wb_acked_q
  port :se => [:ff_wb_acked, :se]
  port :ff_wb_acked_si => [:ff_wb_acked, :si]

  instance :ff_bypass_en_c2, DffS0, SIZE: 1
  port :bypass_en_c1 => [:ff_bypass_en_c2, :din]
  port :rclk => [:ff_bypass_en_c2, :clk]
  port [:ff_bypass_en_c2, :q] => :bypass_en_c2
  port :se => [:ff_bypass_en_c2, :se]
  port :ff_bypass_en_c2_si => [:ff_bypass_en_c2, :si]

  instance :ff_wb_cam_hit_vec_c3, DffS99, SIZE: 8
  port :wb_cam_hit_vec_c2 => [:ff_wb_cam_hit_vec_c3, :din]
  port :rclk => [:ff_wb_cam_hit_vec_c3, :clk]
  port [:ff_wb_cam_hit_vec_c3, :q] => :ff_wb_cam_hit_vec_c3_q
  port :se => [:ff_wb_cam_hit_vec_c3, :se]
  port :ff_wb_cam_hit_vec_c3_si => [:ff_wb_cam_hit_vec_c3, :si]

  instance :ff_wb_cam_hit_vec_c4, DffS99, SIZE: 8
  port :wb_cam_hit_vec_c3 => [:ff_wb_cam_hit_vec_c4, :din]
  port :rclk => [:ff_wb_cam_hit_vec_c4, :clk]
  port [:ff_wb_cam_hit_vec_c4, :q] => :ff_wb_cam_hit_vec_c4_q
  port :se => [:ff_wb_cam_hit_vec_c4, :se]
  port :ff_wb_cam_hit_vec_c4_si => [:ff_wb_cam_hit_vec_c4, :si]

  instance :ff_wbctl_hit_qual_c3, DffS0, SIZE: 1
  port :wbctl_hit_qual_c2 => [:ff_wbctl_hit_qual_c3, :din]
  port :rclk => [:ff_wbctl_hit_qual_c3, :clk]
  port [:ff_wbctl_hit_qual_c3, :q] => :wbctl_hit_qual_c3
  port :se => [:ff_wbctl_hit_qual_c3, :se]
  port :ff_wbctl_hit_qual_c3_si => [:ff_wbctl_hit_qual_c3, :si]

  instance :ff_wbctl_hit_qual_c4, DffS0, SIZE: 1
  port :wbctl_hit_qual_c3 => [:ff_wbctl_hit_qual_c4, :din]
  port :rclk => [:ff_wbctl_hit_qual_c4, :clk]
  port [:ff_wbctl_hit_qual_c4, :q] => :wbctl_hit_qual_c4
  port :se => [:ff_wbctl_hit_qual_c4, :se]
  port :ff_wbctl_hit_qual_c4_si => [:ff_wbctl_hit_qual_c4, :si]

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

  instance :ff_mbid4, DffeS, SIZE: 4
  port :mbctl_wbctl_mbid_c4 => [:ff_mbid4, :din]
  port :ff_mbid4_en => [:ff_mbid4, :en]
  port :rclk => [:ff_mbid4, :clk]
  port [:ff_mbid4, :q] => :ff_mbid4_q
  port :se => [:ff_mbid4, :se]
  port :ff_mbid4_si => [:ff_mbid4, :si]

  instance :ff_mbid5, DffeS, SIZE: 4
  port :mbctl_wbctl_mbid_c4 => [:ff_mbid5, :din]
  port :ff_mbid5_en => [:ff_mbid5, :en]
  port :rclk => [:ff_mbid5, :clk]
  port [:ff_mbid5, :q] => :ff_mbid5_q
  port :se => [:ff_mbid5, :se]
  port :ff_mbid5_si => [:ff_mbid5, :si]

  instance :ff_mbid6, DffeS, SIZE: 4
  port :mbctl_wbctl_mbid_c4 => [:ff_mbid6, :din]
  port :ff_mbid6_en => [:ff_mbid6, :en]
  port :rclk => [:ff_mbid6, :clk]
  port [:ff_mbid6, :q] => :ff_mbid6_q
  port :se => [:ff_mbid6, :se]
  port :ff_mbid6_si => [:ff_mbid6, :si]

  instance :ff_mbid7, DffeS, SIZE: 4
  port :mbctl_wbctl_mbid_c4 => [:ff_mbid7, :din]
  port :ff_mbid7_en => [:ff_mbid7, :en]
  port :rclk => [:ff_mbid7, :clk]
  port [:ff_mbid7, :q] => :ff_mbid7_q
  port :se => [:ff_mbid7, :se]
  port :ff_mbid7_si => [:ff_mbid7, :si]

  instance :ff_wb_mbid_vld, DffrlS116, SIZE: 8
  port :wb_mbid_vld_in => [:ff_wb_mbid_vld, :din]
  port :rclk => [:ff_wb_mbid_vld, :clk]
  port :dbb_rst_l => [:ff_wb_mbid_vld, :rst_l]
  port [:ff_wb_mbid_vld, :q] => :ff_wb_mbid_vld_q
  port :se => [:ff_wb_mbid_vld, :se]
  port :ff_wb_mbid_vld_si => [:ff_wb_mbid_vld, :si]

  instance :ff_or_wb_mbid_vld, DffrlS, SIZE: 1
  port :or_wb_mbid_vld_in => [:ff_or_wb_mbid_vld, :din]
  port :rclk => [:ff_or_wb_mbid_vld, :clk]
  port :dbb_rst_l => [:ff_or_wb_mbid_vld, :rst_l]
  port [:ff_or_wb_mbid_vld, :q] => :or_wb_mbid_vld
  port :se => [:ff_or_wb_mbid_vld, :se]
  port :ff_or_wb_mbid_vld_si => [:ff_or_wb_mbid_vld, :si]

  instance :mux_sel_mbid3t0, Mux4ds112, SIZE: 4
  port [:mux_sel_mbid3t0, :dout] => :mux_sel_mbid3t0_dout
  port :mbid0 => [:mux_sel_mbid3t0, :in0]
  port :mbid1 => [:mux_sel_mbid3t0, :in1]
  port :mbid2 => [:mux_sel_mbid3t0, :in2]
  port :mbid3 => [:mux_sel_mbid3t0, :in3]
  port :mux_sel_mbid3t0_sel0 => [:mux_sel_mbid3t0, :sel0]
  port :mux_sel_mbid3t0_sel1 => [:mux_sel_mbid3t0, :sel1]
  port :mux_sel_mbid3t0_sel2 => [:mux_sel_mbid3t0, :sel2]
  port :mux_sel_mbid3t0_sel3 => [:mux_sel_mbid3t0, :sel3]

  instance :mux_sel_mbid7t4, Mux4ds112, SIZE: 4
  port [:mux_sel_mbid7t4, :dout] => :mux_sel_mbid7t4_dout
  port :mbid4 => [:mux_sel_mbid7t4, :in0]
  port :mbid5 => [:mux_sel_mbid7t4, :in1]
  port :mbid6 => [:mux_sel_mbid7t4, :in2]
  port :mbid7 => [:mux_sel_mbid7t4, :in3]
  port :mux_sel_mbid7t4_sel0 => [:mux_sel_mbid7t4, :sel0]
  port :mux_sel_mbid7t4_sel1 => [:mux_sel_mbid7t4, :sel1]
  port :mux_sel_mbid7t4_sel2 => [:mux_sel_mbid7t4, :sel2]
  port :mux_sel_mbid7t4_sel3 => [:mux_sel_mbid7t4, :sel3]

  instance :mux_sel_mbid7t0, Mux2ds94, SIZE: 4
  port [:mux_sel_mbid7t0, :dout] => :mux_sel_mbid7t0_dout
  port :sel_mbid3t0 => [:mux_sel_mbid7t0, :in0]
  port :sel_mbid7t4 => [:mux_sel_mbid7t0, :in1]
  port :sel_default_mbentry => [:mux_sel_mbid7t0, :sel0]
  port :mux_sel_mbid7t0_sel1 => [:mux_sel_mbid7t0, :sel1]

  instance :ff_state, DffS67, SIZE: 3
  port :next_state => [:ff_state, :din]
  port :rclk => [:ff_state, :clk]
  port [:ff_state, :q] => :ff_state_q
  port :se => [:ff_state, :se]
  port :ff_state_si => [:ff_state, :si]

  instance :ff_dram_req_pending, DffrlS, SIZE: 1
  port :dram_req_pending_in => [:ff_dram_req_pending, :din]
  port :rclk => [:ff_dram_req_pending, :clk]
  port :dbb_rst_l => [:ff_dram_req_pending, :rst_l]
  port [:ff_dram_req_pending, :q] => :dram_req_pending
  port :se => [:ff_dram_req_pending, :se]
  port :ff_dram_req_pending_si => [:ff_dram_req_pending, :si]

  instance :mux_cycle_count_in, Mux2ds94, SIZE: 4
  port [:mux_cycle_count_in, :dout] => :mux_cycle_count_in_dout
  port :cycle_count => [:mux_cycle_count_in, :in0]
  port :next_cycle_count => [:mux_cycle_count_in, :in1]
  port :mux_cycle_count_in_sel0 => [:mux_cycle_count_in, :sel0]
  port :inc_cycle_count => [:mux_cycle_count_in, :sel1]

  instance :ff_cycle_count, DffrlS133, SIZE: 4
  port :cycle_count_in => [:ff_cycle_count, :din]
  port :rclk => [:ff_cycle_count, :clk]
  port :dbb_rst_l => [:ff_cycle_count, :rst_l]
  port [:ff_cycle_count, :q] => :ff_cycle_count_q
  port :se => [:ff_cycle_count, :se]
  port :ff_cycle_count_si => [:ff_cycle_count, :si]

  instance :ff_latched_wb_read_wl, DffeS134, SIZE: 8
  port :pick_wb_read_wl => [:ff_latched_wb_read_wl, :din]
  port :leave_state0 => [:ff_latched_wb_read_wl, :en]
  port :rclk => [:ff_latched_wb_read_wl, :clk]
  port [:ff_latched_wb_read_wl, :q] => :ff_latched_wb_read_wl_q
  port :se => [:ff_latched_wb_read_wl, :se]
  port :ff_latched_wb_read_wl_si => [:ff_latched_wb_read_wl, :si]

  instance :ff_latched_wb_read_en, DffeS113, SIZE: 1
  port :wb_read_en => [:ff_latched_wb_read_en, :din]
  port :leave_state0 => [:ff_latched_wb_read_en, :en]
  port :rclk => [:ff_latched_wb_read_en, :clk]
  port [:ff_latched_wb_read_en, :q] => :latched_wb_read_en
  port :se => [:ff_latched_wb_read_en, :se]
  port :ff_latched_wb_read_en_si => [:ff_latched_wb_read_en, :si]

  instance :ff_latched_rdmad_read_wl, DffeS, SIZE: 4
  port :pick_rdmat_read_wl => [:ff_latched_rdmad_read_wl, :din]
  port :leave_state0 => [:ff_latched_rdmad_read_wl, :en]
  port :rclk => [:ff_latched_rdmad_read_wl, :clk]
  port [:ff_latched_rdmad_read_wl, :q] => :ff_latched_rdmad_read_wl_q
  port :se => [:ff_latched_rdmad_read_wl, :se]
  port :ff_latched_rdmad_read_wl_si => [:ff_latched_rdmad_read_wl, :si]

  instance :ff_latched_rdma_read_en, DffeS113, SIZE: 1
  port :rdmat_read_en => [:ff_latched_rdma_read_en, :din]
  port :leave_state0 => [:ff_latched_rdma_read_en, :en]
  port :rclk => [:ff_latched_rdma_read_en, :clk]
  port [:ff_latched_rdma_read_en, :q] => :latched_rdma_read_en
  port :se => [:ff_latched_rdma_read_en, :se]
  port :ff_latched_rdma_read_en_si => [:ff_latched_rdma_read_en, :si]

  instance :ff_wbctl_wr_addr_sel, DffS0, SIZE: 1
  port :wb_read_en => [:ff_wbctl_wr_addr_sel, :din]
  port :rclk => [:ff_wbctl_wr_addr_sel, :clk]
  port [:ff_wbctl_wr_addr_sel, :q] => :wbctl_wr_addr_sel
  port :se => [:ff_wbctl_wr_addr_sel, :se]
  port :ff_wbctl_wr_addr_sel_si => [:ff_wbctl_wr_addr_sel, :si]

  instance :ff_wb_or_rdma_wr_req_en, DffS0, SIZE: 1
  port :leave_state0 => [:ff_wb_or_rdma_wr_req_en, :din]
  port :rclk => [:ff_wb_or_rdma_wr_req_en, :clk]
  port [:ff_wb_or_rdma_wr_req_en, :q] => :wb_or_rdma_wr_req_en
  port :se => [:ff_wb_or_rdma_wr_req_en, :se]
  port :ff_wb_or_rdma_wr_req_en_si => [:ff_wb_or_rdma_wr_req_en, :si]

  instance :ff_sctag_dram_wr_req, DffS0, SIZE: 1
  port :wb_or_rdma_wr_req_en => [:ff_sctag_dram_wr_req, :din]
  port :rclk => [:ff_sctag_dram_wr_req, :clk]
  port [:ff_sctag_dram_wr_req, :q] => :sctag_dram_wr_req
  port :se => [:ff_sctag_dram_wr_req, :se]
  port :ff_sctag_dram_wr_req_si => [:ff_sctag_dram_wr_req, :si]

  instance :ff_sctag_scbuf_evict_en_r0_d1, DffS0, SIZE: 1
  port :sctag_scbuf_evict_en_r0 => [:ff_sctag_scbuf_evict_en_r0_d1, :din]
  port :rclk => [:ff_sctag_scbuf_evict_en_r0_d1, :clk]
  port [:ff_sctag_scbuf_evict_en_r0_d1, :q] => :sctag_scbuf_evict_en_r0_d1
  port :se => [:ff_sctag_scbuf_evict_en_r0_d1, :se]
  port :ff_sctag_scbuf_evict_en_r0_d1_si => [:ff_sctag_scbuf_evict_en_r0_d1, :si]

  instance :ff_sctag_jbi_wib_dequeue, DffS0, SIZE: 1
  port :sctag_jbi_wib_dequeue_prev => [:ff_sctag_jbi_wib_dequeue, :din]
  port :rclk => [:ff_sctag_jbi_wib_dequeue, :clk]
  port [:ff_sctag_jbi_wib_dequeue, :q] => :sctag_jbi_wib_dequeue
  port :se => [:ff_sctag_jbi_wib_dequeue, :se]
  port :ff_sctag_jbi_wib_dequeue_si => [:ff_sctag_jbi_wib_dequeue, :si]

  instance :mux_pick_quad0_in, Mux2ds94, SIZE: 4
  port [:mux_pick_quad0_in, :dout] => :mux_pick_quad0_in_dout
  port :mux_pick_quad0_in_in0 => [:mux_pick_quad0_in, :in0]
  port :mux_pick_quad0_in_in1 => [:mux_pick_quad0_in, :in1]
  port :mux_pick_quad0_in_sel0 => [:mux_pick_quad0_in, :sel0]
  port :or_wb_mbid_vld => [:mux_pick_quad0_in, :sel1]

  instance :mux_pick_quad1_in, Mux2ds94, SIZE: 4
  port [:mux_pick_quad1_in, :dout] => :mux_pick_quad1_in_dout
  port :mux_pick_quad1_in_in0 => [:mux_pick_quad1_in, :in0]
  port :mux_pick_quad1_in_in1 => [:mux_pick_quad1_in, :in1]
  port :mux_pick_quad1_in_sel0 => [:mux_pick_quad1_in, :sel0]
  port :or_wb_mbid_vld => [:mux_pick_quad1_in, :sel1]

  instance :mux_quad_state_in, Mux3ds93, SIZE: 3
  port [:mux_quad_state_in, :dout] => :mux_quad_state_in_dout
  port :mux_quad_state_in_in0 => [:mux_quad_state_in, :in0]
  port :quad_state => [:mux_quad_state_in, :in1]
  port :lshift_quad_state => [:mux_quad_state_in, :in2]
  port :init_pick_state => [:mux_quad_state_in, :sel0]
  port :sel_same_quad => [:mux_quad_state_in, :sel1]
  port :sel_lshift_quad => [:mux_quad_state_in, :sel2]

  instance :ff_quad_state, DffS67, SIZE: 3
  port :quad_state_in => [:ff_quad_state, :din]
  port :rclk => [:ff_quad_state, :clk]
  port [:ff_quad_state, :q] => :ff_quad_state_q
  port :se => [:ff_quad_state, :se]
  port :ff_quad_state_si => [:ff_quad_state, :si]

  instance :mux_quad0_state_in, Mux3ds92, SIZE: 4
  port [:mux_quad0_state_in, :dout] => :mux_quad0_state_in_dout
  port :mux_quad0_state_in_in0 => [:mux_quad0_state_in, :in0]
  port :quad0_state => [:mux_quad0_state_in, :in1]
  port :lshift_quad0_state => [:mux_quad0_state_in, :in2]
  port :init_pick_state => [:mux_quad0_state_in, :sel0]
  port :sel_same_quad0 => [:mux_quad0_state_in, :sel1]
  port :sel_lshift_quad0 => [:mux_quad0_state_in, :sel2]

  instance :ff_quad0_state, DffS73, SIZE: 4
  port :quad0_state_in => [:ff_quad0_state, :din]
  port :rclk => [:ff_quad0_state, :clk]
  port [:ff_quad0_state, :q] => :ff_quad0_state_q
  port :se => [:ff_quad0_state, :se]
  port :ff_quad0_state_si => [:ff_quad0_state, :si]

  instance :mux_quad1_state_in, Mux3ds92, SIZE: 4
  port [:mux_quad1_state_in, :dout] => :mux_quad1_state_in_dout
  port :mux_quad1_state_in_in0 => [:mux_quad1_state_in, :in0]
  port :quad1_state => [:mux_quad1_state_in, :in1]
  port :lshift_quad1_state => [:mux_quad1_state_in, :in2]
  port :init_pick_state => [:mux_quad1_state_in, :sel0]
  port :sel_same_quad1 => [:mux_quad1_state_in, :sel1]
  port :sel_lshift_quad1 => [:mux_quad1_state_in, :sel2]

  instance :ff_quad1_state, DffS73, SIZE: 4
  port :quad1_state_in => [:ff_quad1_state, :din]
  port :rclk => [:ff_quad1_state, :clk]
  port [:ff_quad1_state, :q] => :ff_quad1_state_q
  port :se => [:ff_quad1_state, :se]
  port :ff_quad1_state_si => [:ff_quad1_state, :si]

  instance :mux_quad2_state_in, Mux3ds92, SIZE: 4
  port [:mux_quad2_state_in, :dout] => :mux_quad2_state_in_dout
  port :mux_quad2_state_in_in0 => [:mux_quad2_state_in, :in0]
  port :quad2_state => [:mux_quad2_state_in, :in1]
  port :lshift_quad2_state => [:mux_quad2_state_in, :in2]
  port :init_pick_state => [:mux_quad2_state_in, :sel0]
  port :sel_same_quad2 => [:mux_quad2_state_in, :sel1]
  port :sel_lshift_quad2 => [:mux_quad2_state_in, :sel2]

  instance :ff_quad2_state, DffS73, SIZE: 4
  port :quad2_state_in => [:ff_quad2_state, :din]
  port :rclk => [:ff_quad2_state, :clk]
  port [:ff_quad2_state, :q] => :ff_quad2_state_q
  port :se => [:ff_quad2_state, :se]
  port :ff_quad2_state_si => [:ff_quad2_state, :si]

  instance :mux_next_wb_count, Mux3ds92, SIZE: 4
  port [:mux_next_wb_count, :dout] => :mux_next_wb_count_dout
  port :wb_count => [:mux_next_wb_count, :in0]
  port :wb_count_plus1 => [:mux_next_wb_count, :in1]
  port :wb_count_minus1 => [:mux_next_wb_count, :in2]
  port :same_wb_count => [:mux_next_wb_count, :sel0]
  port :inc_wb_count => [:mux_next_wb_count, :sel1]
  port :dec_wb_count => [:mux_next_wb_count, :sel2]

  instance :ff_wb_count, DffrlS133, SIZE: 4
  port :next_wb_count => [:ff_wb_count, :din]
  port :rclk => [:ff_wb_count, :clk]
  port :dbb_rst_l => [:ff_wb_count, :rst_l]
  port [:ff_wb_count, :q] => :ff_wb_count_q
  port :se => [:ff_wb_count, :se]
  port :ff_wb_count_si => [:ff_wb_count, :si]

  instance :ff_wbctl_arbctl_full_px1, DffrlS, SIZE: 1
  port :wbctl_arbctl_full_px1_in => [:ff_wbctl_arbctl_full_px1, :din]
  port :rclk => [:ff_wbctl_arbctl_full_px1, :clk]
  port :dbb_rst_l => [:ff_wbctl_arbctl_full_px1, :rst_l]
  port [:ff_wbctl_arbctl_full_px1, :q] => :wbctl_arbctl_full_px1
  port :se => [:ff_wbctl_arbctl_full_px1, :se]
  port :ff_wbctl_arbctl_full_px1_si => [:ff_wbctl_arbctl_full_px1, :si]

  behavior do
    wbtag_write_en_c3 <= (dirty_evict_c3 | ((l2_bypass_mode_on_d1 & arbdp_inst_fb_c3) & arbctl_wbctl_inst_vld_c3))
    sctag_scbuf_wbwr_wl_c6 <= enc_write_wl_c6
    sctag_scbuf_wbwr_wen_c6 <= wbtag_write_we_c6.replicate(4)
    reset_rdmat_vld <= (leave_state2.replicate(4) & latched_rdmad_read_wl)
    set_rdmat_acked <= (leave_state1.replicate(4) & latched_rdmad_read_wl)
    set_wb_valid <= (wbtag_write_we_c5.replicate(8) & wbtag_write_wl_c5)
    reset_wb_valid <= (leave_state2.replicate(8) & latched_wb_read_wl)
    wb_valid_in <= ((wb_valid | set_wb_valid) & (~reset_wb_valid))
    or_wb_valid <= reduce_or(wb_valid)
    set_wb_acked <= (leave_state1.replicate(8) & latched_wb_read_wl)
    wb_acked_in <= ((wb_acked | set_wb_acked) & (~reset_wb_valid))
    bypass_en_c1 <= (c1_addr_eq_wb_c4 & wbtag_write_en_c4)
    bypass_hit_en_c2 <= (bypass_en_c2 & (~arbctl_wbctl_hit_off_c2))
    wb_cam_hit_vec_tmp_c2 <= ((wb_cam_match_c2 & wb_valid) & (~(wb_acked | arbctl_wbctl_hit_off_c2.replicate(8))))
    wbctl_hit_unqual_c2 <= (reduce_or(wb_cam_hit_vec_tmp_c2) | bypass_hit_en_c2)
    wb_cam_hit_vec_c2 <= (wb_cam_hit_vec_tmp_c2 | (bypass_hit_en_c2.replicate(8) & wbtag_write_wl_c5))
    wbctl_hit_qual_c2 <= (wbctl_hit_unqual_c2 & arbctl_wbctl_inst_vld_c2)
    mbid_wr_en <= (wbctl_hit_qual_c4 & (~mbctl_hit_c4))
    sel_insert_mbid_c4 <= (mbid_wr_en.replicate(8) & wb_cam_hit_vec_c4)
    wb_mbid_vld_in <= ((wb_mbid_vld | sel_insert_mbid_c4) & (~sel_mbid))
    or_wb_mbid_vld_in <= reduce_or(wb_mbid_vld_in)
    sel_mbid <= (wb_acked & wb_mbid_vld)
    sel_default_mux1 <= (~((sel_mbid[0] | sel_mbid[1]) | sel_mbid[2]))
    sel_default_mux2 <= (~((sel_mbid[4] | sel_mbid[5]) | sel_mbid[6]))
    sel_default_mbentry <= reduce_or(sel_mbid[3..0])
    wbctl_mbctl_dep_rdy_en <= reduce_or(sel_mbid)
    wbctl_mbctl_dep_mbid <= sel_mbid7t0
    can_req_dram <= (((or_wb_valid | or_rdmat_valid) & (~dram_req_pending)) & (~mbctl_fbctl_dram_pick))
    enter_state0 <= ((~dbb_rst_l) | leave_state2)
    leave_state0 <= (state[0] & can_req_dram)
    enter_state1 <= leave_state0
    leave_state1 <= (state[1] & dram_sctag_wr_ack_d1)
    enter_state2 <= leave_state1
    leave_state2 <= (state[2] & (cycle_count == lit(12, width: 4)))
    dram_req_pending_in <= ((dram_req_pending | leave_state0) & (~leave_state2))
    inc_cycle_count <= (enter_state2 | state[2])
    cycle_count_plus1 <= (cycle_count + lit(1, width: 4)).resize(4)
    next_cycle_count <= (cycle_count_plus1 & (~leave_state2.replicate(4)))
    wb_read_en <= (leave_state0 & (~pick_quad_sel_2_2))
    wb_read_wl <= pick_wb_read_wl
    rdmat_read_en <= (leave_state0 & pick_quad_sel_2_2)
    rdmat_read_wl <= pick_rdmat_read_wl
    sctag_scbuf_wbrd_en_r0 <= ((sctag_scbuf_evict_en_r0 & (~sctag_scbuf_evict_en_r0_d1)) & latched_wb_read_en)
    sctag_scbuf_rdma_rden_r0 <= ((sctag_scbuf_evict_en_r0 & (~sctag_scbuf_evict_en_r0_d1)) & latched_rdma_read_en)
    sctag_scbuf_ev_dword_r0 <= cycle_count[2..0]
    sctag_scbuf_evict_en_r0 <= (leave_state1 | (state[2] & (cycle_count < lit(8, width: 4))))
    sctag_jbi_wib_dequeue_prev <= (leave_state2 & latched_rdma_read_en)
    pick_quad2_in <= rdmat_pick_vec
    init_pick_state <= ((~dbb_rst_l) | (~dbginit_l))
    sel_lshift_quad <= (leave_state1 & (~init_pick_state))
    sel_same_quad <= ((~sel_lshift_quad) & (~init_pick_state))
    lshift_quad_state <= cat(quad_state[1..0], quad_state[2])
    sel_lshift_quad0 <= ((leave_state1 & reduce_or(latched_wb_read_wl[3..0])) & (~init_pick_state))
    sel_same_quad0 <= ((~sel_lshift_quad0) & (~init_pick_state))
    lshift_quad0_state <= cat(quad0_state[2..0], quad0_state[3])
    sel_lshift_quad1 <= ((leave_state1 & reduce_or(latched_wb_read_wl[7..4])) & (~init_pick_state))
    sel_same_quad1 <= ((~sel_lshift_quad1) & (~init_pick_state))
    lshift_quad1_state <= cat(quad1_state[2..0], quad1_state[3])
    sel_lshift_quad2 <= ((leave_state1 & reduce_or(latched_wb_read_wl[7..4])) & (~init_pick_state))
    sel_same_quad2 <= ((~sel_lshift_quad2) & (~init_pick_state))
    lshift_quad2_state <= cat(quad2_state[2..0], quad2_state[3])
    pick_rdmat_read_wl <= (pick_quad2_sel & pick_quad_sel_2_2.replicate(4))
    inc_wb_count <= (wbtag_write_en_c4 & (~(leave_state2 & latched_wb_read_en)))
    dec_wb_count <= ((~wbtag_write_en_c4) & (leave_state2 & latched_wb_read_en))
    same_wb_count <= (~(inc_wb_count | dec_wb_count))
    wb_count_plus1 <= (wb_count + lit(1, width: 4)).resize(4)
    wb_count_minus1 <= (wb_count - lit(1, width: 4))
    wb_count_5 <= (wb_count == lit(5, width: 4))
    wb_count_5_plus <= (wb_count > lit(5, width: 4))
    wbctl_arbctl_full_px1_in <= (wb_count_5_plus | (wb_count_5 & inc_wb_count))
    reset_flop_si <= lit(0, width: 1)
    ff_arbctl_wbctl_inst_vld_c3_si <= lit(0, width: 1)
    ff_arbdp_inst_fb_c3_si <= lit(0, width: 1)
    ff_arbctl_wbctl_hit_off_c2_si <= lit(0, width: 1)
    ff_dram_sctag_wr_ack_d1_si <= lit(0, width: 1)
    wbtag_write_wl_c5 <= ff_wbtag_write_wl_c5_q
    ff_wbtag_write_wl_c5_si <= lit(0, width: 8)
    enc_write_wl_c6 <= ff_enc_write_wl_c6_q
    ff_enc_write_wl_c6_si <= lit(0, width: 3)
    ff_l2_bypass_mode_on_d1_si <= lit(0, width: 1)
    ff_wbtag_write_en_c4_si <= lit(0, width: 1)
    ff_wbtag_write_we_c5_si <= lit(0, width: 1)
    ff_wbtag_write_we_c6_si <= lit(0, width: 1)
    wb_valid <= ff_wb_valid_q
    ff_wb_valid_si <= lit(0, width: 8)
    wb_acked <= ff_wb_acked_q
    ff_wb_acked_si <= lit(0, width: 8)
    ff_bypass_en_c2_si <= lit(0, width: 1)
    wb_cam_hit_vec_c3 <= ff_wb_cam_hit_vec_c3_q
    ff_wb_cam_hit_vec_c3_si <= lit(0, width: 8)
    wb_cam_hit_vec_c4 <= ff_wb_cam_hit_vec_c4_q
    ff_wb_cam_hit_vec_c4_si <= lit(0, width: 8)
    ff_wbctl_hit_qual_c3_si <= lit(0, width: 1)
    ff_wbctl_hit_qual_c4_si <= lit(0, width: 1)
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
    ff_mbid4_en <= sel_insert_mbid_c4[4]
    mbid4 <= ff_mbid4_q
    ff_mbid4_si <= lit(0, width: 4)
    ff_mbid5_en <= sel_insert_mbid_c4[5]
    mbid5 <= ff_mbid5_q
    ff_mbid5_si <= lit(0, width: 4)
    ff_mbid6_en <= sel_insert_mbid_c4[6]
    mbid6 <= ff_mbid6_q
    ff_mbid6_si <= lit(0, width: 4)
    ff_mbid7_en <= sel_insert_mbid_c4[7]
    mbid7 <= ff_mbid7_q
    ff_mbid7_si <= lit(0, width: 4)
    wb_mbid_vld <= ff_wb_mbid_vld_q
    ff_wb_mbid_vld_si <= lit(0, width: 8)
    ff_or_wb_mbid_vld_si <= lit(0, width: 1)
    sel_mbid3t0 <= mux_sel_mbid3t0_dout
    mux_sel_mbid3t0_sel0 <= sel_mbid_rst_0_0
    mux_sel_mbid3t0_sel1 <= sel_mbid_rst_1_1
    mux_sel_mbid3t0_sel2 <= sel_mbid_rst_2_2
    mux_sel_mbid3t0_sel3 <= sel_mbid_rst_3_3
    sel_mbid7t4 <= mux_sel_mbid7t4_dout
    mux_sel_mbid7t4_sel0 <= sel_mbid_rst_4_4
    mux_sel_mbid7t4_sel1 <= sel_mbid_rst_5_5
    mux_sel_mbid7t4_sel2 <= sel_mbid_rst_6_6
    mux_sel_mbid7t4_sel3 <= sel_mbid_rst_7_7
    sel_mbid7t0 <= mux_sel_mbid7t0_dout
    mux_sel_mbid7t0_sel1 <= (~sel_default_mbentry)
    state <= ff_state_q
    ff_state_si <= lit(0, width: 3)
    ff_dram_req_pending_si <= lit(0, width: 1)
    cycle_count_in <= mux_cycle_count_in_dout
    mux_cycle_count_in_sel0 <= (~inc_cycle_count)
    cycle_count <= ff_cycle_count_q
    ff_cycle_count_si <= lit(0, width: 4)
    latched_wb_read_wl <= ff_latched_wb_read_wl_q
    ff_latched_wb_read_wl_si <= lit(0, width: 8)
    ff_latched_wb_read_en_si <= lit(0, width: 1)
    latched_rdmad_read_wl <= ff_latched_rdmad_read_wl_q
    ff_latched_rdmad_read_wl_si <= lit(0, width: 4)
    ff_latched_rdma_read_en_si <= lit(0, width: 1)
    ff_wbctl_wr_addr_sel_si <= lit(0, width: 1)
    ff_wb_or_rdma_wr_req_en_si <= lit(0, width: 1)
    ff_sctag_dram_wr_req_si <= lit(0, width: 1)
    ff_sctag_scbuf_evict_en_r0_d1_si <= lit(0, width: 1)
    ff_sctag_jbi_wib_dequeue_si <= lit(0, width: 1)
    pick_quad0_in <= mux_pick_quad0_in_dout
    mux_pick_quad0_in_in0 <= wb_valid[3..0]
    mux_pick_quad0_in_in1 <= wb_mbid_vld[3..0]
    mux_pick_quad0_in_sel0 <= (~or_wb_mbid_vld)
    pick_quad1_in <= mux_pick_quad1_in_dout
    mux_pick_quad1_in_in0 <= wb_valid[7..4]
    mux_pick_quad1_in_in1 <= wb_mbid_vld[7..4]
    mux_pick_quad1_in_sel0 <= (~or_wb_mbid_vld)
    quad_state_in <= mux_quad_state_in_dout
    mux_quad_state_in_in0 <= lit(1, width: 3)
    quad_state <= ff_quad_state_q
    ff_quad_state_si <= lit(0, width: 3)
    quad0_state_in <= mux_quad0_state_in_dout
    mux_quad0_state_in_in0 <= lit(1, width: 4)
    quad0_state <= ff_quad0_state_q
    ff_quad0_state_si <= lit(0, width: 4)
    quad1_state_in <= mux_quad1_state_in_dout
    mux_quad1_state_in_in0 <= lit(1, width: 4)
    quad1_state <= ff_quad1_state_q
    ff_quad1_state_si <= lit(0, width: 4)
    quad2_state_in <= mux_quad2_state_in_dout
    mux_quad2_state_in_in0 <= lit(1, width: 4)
    quad2_state <= ff_quad2_state_q
    ff_quad2_state_si <= lit(0, width: 4)
    next_wb_count <= mux_next_wb_count_dout
    wb_count <= ff_wb_count_q
    ff_wb_count_si <= lit(0, width: 4)
    ff_wbctl_arbctl_full_px1_si <= lit(0, width: 1)
    wbtag_write_wl_c4_0_0 <= (~wb_valid[0])
    wbtag_write_wl_c4_1_1 <= ((~wb_valid[1]) & wb_valid[0])
    wbtag_write_wl_c4_2_2 <= ((~wb_valid[2]) & reduce_and(wb_valid[1..0]))
    wbtag_write_wl_c4_3_3 <= ((~wb_valid[3]) & reduce_and(wb_valid[2..0]))
    wbtag_write_wl_c4_4_4 <= ((~wb_valid[4]) & reduce_and(wb_valid[3..0]))
    wbtag_write_wl_c4_5_5 <= ((~wb_valid[5]) & reduce_and(wb_valid[4..0]))
    wbtag_write_wl_c4_6_6 <= ((~wb_valid[6]) & reduce_and(wb_valid[5..0]))
    wbtag_write_wl_c4_7_7 <= ((~wb_valid[7]) & reduce_and(wb_valid[6..0]))
    wbtag_write_wl_c4 <= cat(
      wbtag_write_wl_c4_7_7, wbtag_write_wl_c4_6_6, wbtag_write_wl_c4_5_5, wbtag_write_wl_c4_4_4,
      wbtag_write_wl_c4_3_3, wbtag_write_wl_c4_2_2, wbtag_write_wl_c4_1_1, wbtag_write_wl_c4_0_0
    )
    enc_write_wl_c5_0_0 <= (((wbtag_write_wl_c5[1] | wbtag_write_wl_c5[3]) | wbtag_write_wl_c5[5]) | wbtag_write_wl_c5[7])
    enc_write_wl_c5_1_1 <= (((wbtag_write_wl_c5[2] | wbtag_write_wl_c5[3]) | wbtag_write_wl_c5[6]) | wbtag_write_wl_c5[7])
    enc_write_wl_c5_2_2 <= (((wbtag_write_wl_c5[4] | wbtag_write_wl_c5[5]) | wbtag_write_wl_c5[6]) | wbtag_write_wl_c5[7])
    enc_write_wl_c5 <= cat(enc_write_wl_c5_2_2, enc_write_wl_c5_1_1, enc_write_wl_c5_0_0)
    sel_mbid_rst_0_0 <= (sel_mbid[0] & (~rst_tri_en))
    sel_mbid_rst_1_1 <= (sel_mbid[1] & (~rst_tri_en))
    sel_mbid_rst_2_2 <= (sel_mbid[2] & (~rst_tri_en))
    sel_mbid_rst_3_3 <= (sel_default_mux1 | rst_tri_en)
    sel_mbid_rst_4_4 <= (sel_mbid[4] & (~rst_tri_en))
    sel_mbid_rst_5_5 <= (sel_mbid[5] & (~rst_tri_en))
    sel_mbid_rst_6_6 <= (sel_mbid[6] & (~rst_tri_en))
    sel_mbid_rst_7_7 <= (sel_default_mux2 | rst_tri_en)
    sel_mbid_rst <= cat(
      sel_mbid_rst_7_7, sel_mbid_rst_6_6, sel_mbid_rst_5_5, sel_mbid_rst_4_4, sel_mbid_rst_3_3,
      sel_mbid_rst_2_2, sel_mbid_rst_1_1, sel_mbid_rst_0_0
    )
    next_state_0_0 <= ((state[0] | enter_state0) & (~leave_state0))
    next_state_1_1 <= (((state[1] | enter_state1) & (~leave_state1)) & dbb_rst_l)
    next_state_2_2 <= (((state[2] | enter_state2) & (~leave_state2)) & dbb_rst_l)
    next_state <= cat(next_state_2_2, next_state_1_1, next_state_0_0)
    sctag_scbuf_wbrd_wl_r0_0_0 <= (((latched_wb_read_wl[1] | latched_wb_read_wl[3]) | latched_wb_read_wl[5]) | latched_wb_read_wl[7])
    sctag_scbuf_wbrd_wl_r0_1_1 <= (((latched_wb_read_wl[2] | latched_wb_read_wl[3]) | latched_wb_read_wl[6]) | latched_wb_read_wl[7])
    sctag_scbuf_wbrd_wl_r0_2_2 <= (((latched_wb_read_wl[4] | latched_wb_read_wl[5]) | latched_wb_read_wl[6]) | latched_wb_read_wl[7])
    sctag_scbuf_wbrd_wl_r0 <= cat(sctag_scbuf_wbrd_wl_r0_2_2, sctag_scbuf_wbrd_wl_r0_1_1, sctag_scbuf_wbrd_wl_r0_0_0)
    sctag_scbuf_rdma_rdwl_r0_0_0 <= (latched_rdmad_read_wl[1] | latched_rdmad_read_wl[3])
    sctag_scbuf_rdma_rdwl_r0_1_1 <= (latched_rdmad_read_wl[2] | latched_rdmad_read_wl[3])
    sctag_scbuf_rdma_rdwl_r0 <= cat(sctag_scbuf_rdma_rdwl_r0_1_1, sctag_scbuf_rdma_rdwl_r0_0_0)
    pick_quad_in_0_0 <= reduce_or(pick_quad0_in)
    pick_quad_in_1_1 <= reduce_or(pick_quad1_in)
    pick_quad_in_2_2 <= reduce_or(pick_quad2_in)
    pick_quad_in <= cat(pick_quad_in_2_2, pick_quad_in_1_1, pick_quad_in_0_0)
    _pick_quad0_sel_0_0_1 = (quad0_state[0] | (quad0_state[1] & (~((pick_quad0_in[1] | pick_quad0_in[2]) | pick_quad0_in[3]))))
    _pick_quad0_sel_0_0_2 = ((_pick_quad0_sel_0_0_1 | (quad0_state[2] & (~(pick_quad0_in[2] | pick_quad0_in[3])))) | (quad0_state[3] & (~pick_quad0_in[3])))
    pick_quad0_sel_0_0 <= (pick_quad0_in[0] & _pick_quad0_sel_0_0_2)
    _pick_quad0_sel_1_1_3 = (quad0_state[1] | (quad0_state[2] & (~((pick_quad0_in[2] | pick_quad0_in[3]) | pick_quad0_in[0]))))
    _pick_quad0_sel_1_1_4 = ((_pick_quad0_sel_1_1_3 | (quad0_state[3] & (~(pick_quad0_in[3] | pick_quad0_in[0])))) | (quad0_state[0] & (~pick_quad0_in[0])))
    pick_quad0_sel_1_1 <= (pick_quad0_in[1] & _pick_quad0_sel_1_1_4)
    _pick_quad0_sel_2_2_5 = (quad0_state[2] | (quad0_state[3] & (~((pick_quad0_in[3] | pick_quad0_in[0]) | pick_quad0_in[1]))))
    _pick_quad0_sel_2_2_6 = ((_pick_quad0_sel_2_2_5 | (quad0_state[0] & (~(pick_quad0_in[0] | pick_quad0_in[1])))) | (quad0_state[1] & (~pick_quad0_in[1])))
    pick_quad0_sel_2_2 <= (pick_quad0_in[2] & _pick_quad0_sel_2_2_6)
    _pick_quad0_sel_3_3_7 = (quad0_state[3] | (quad0_state[0] & (~((pick_quad0_in[0] | pick_quad0_in[1]) | pick_quad0_in[2]))))
    _pick_quad0_sel_3_3_8 = ((_pick_quad0_sel_3_3_7 | (quad0_state[1] & (~(pick_quad0_in[1] | pick_quad0_in[2])))) | (quad0_state[2] & (~pick_quad0_in[2])))
    pick_quad0_sel_3_3 <= (pick_quad0_in[3] & _pick_quad0_sel_3_3_8)
    pick_quad0_sel <= cat(pick_quad0_sel_3_3, pick_quad0_sel_2_2, pick_quad0_sel_1_1, pick_quad0_sel_0_0)
    _pick_quad1_sel_0_0_9 = (quad1_state[0] | (quad1_state[1] & (~((pick_quad1_in[1] | pick_quad1_in[2]) | pick_quad1_in[3]))))
    _pick_quad1_sel_0_0_10 = ((_pick_quad1_sel_0_0_9 | (quad1_state[2] & (~(pick_quad1_in[2] | pick_quad1_in[3])))) | (quad1_state[3] & (~pick_quad1_in[3])))
    pick_quad1_sel_0_0 <= (pick_quad1_in[0] & _pick_quad1_sel_0_0_10)
    _pick_quad1_sel_1_1_11 = (quad1_state[1] | (quad1_state[2] & (~((pick_quad1_in[2] | pick_quad1_in[3]) | pick_quad1_in[0]))))
    _pick_quad1_sel_1_1_12 = ((_pick_quad1_sel_1_1_11 | (quad1_state[3] & (~(pick_quad1_in[3] | pick_quad1_in[0])))) | (quad1_state[0] & (~pick_quad1_in[0])))
    pick_quad1_sel_1_1 <= (pick_quad1_in[1] & _pick_quad1_sel_1_1_12)
    _pick_quad1_sel_2_2_13 = (quad1_state[2] | (quad1_state[3] & (~((pick_quad1_in[3] | pick_quad1_in[0]) | pick_quad1_in[1]))))
    _pick_quad1_sel_2_2_14 = ((_pick_quad1_sel_2_2_13 | (quad1_state[0] & (~(pick_quad1_in[0] | pick_quad1_in[1])))) | (quad1_state[1] & (~pick_quad1_in[1])))
    pick_quad1_sel_2_2 <= (pick_quad1_in[2] & _pick_quad1_sel_2_2_14)
    _pick_quad1_sel_3_3_15 = (quad1_state[3] | (quad1_state[0] & (~((pick_quad1_in[0] | pick_quad1_in[1]) | pick_quad1_in[2]))))
    _pick_quad1_sel_3_3_16 = ((_pick_quad1_sel_3_3_15 | (quad1_state[1] & (~(pick_quad1_in[1] | pick_quad1_in[2])))) | (quad1_state[2] & (~pick_quad1_in[2])))
    pick_quad1_sel_3_3 <= (pick_quad1_in[3] & _pick_quad1_sel_3_3_16)
    pick_quad1_sel <= cat(pick_quad1_sel_3_3, pick_quad1_sel_2_2, pick_quad1_sel_1_1, pick_quad1_sel_0_0)
    _pick_quad2_sel_0_0_17 = (quad2_state[0] | (quad2_state[1] & (~((pick_quad2_in[1] | pick_quad2_in[2]) | pick_quad2_in[3]))))
    _pick_quad2_sel_0_0_18 = ((_pick_quad2_sel_0_0_17 | (quad2_state[2] & (~(pick_quad2_in[2] | pick_quad2_in[3])))) | (quad2_state[3] & (~pick_quad2_in[3])))
    pick_quad2_sel_0_0 <= (pick_quad2_in[0] & _pick_quad2_sel_0_0_18)
    _pick_quad2_sel_1_1_19 = (quad2_state[1] | (quad2_state[2] & (~((pick_quad2_in[2] | pick_quad2_in[3]) | pick_quad2_in[0]))))
    _pick_quad2_sel_1_1_20 = ((_pick_quad2_sel_1_1_19 | (quad2_state[3] & (~(pick_quad2_in[3] | pick_quad2_in[0])))) | (quad2_state[0] & (~pick_quad2_in[0])))
    pick_quad2_sel_1_1 <= (pick_quad2_in[1] & _pick_quad2_sel_1_1_20)
    _pick_quad2_sel_2_2_21 = (quad2_state[2] | (quad2_state[3] & (~((pick_quad2_in[3] | pick_quad2_in[0]) | pick_quad2_in[1]))))
    _pick_quad2_sel_2_2_22 = ((_pick_quad2_sel_2_2_21 | (quad2_state[0] & (~(pick_quad2_in[0] | pick_quad2_in[1])))) | (quad2_state[1] & (~pick_quad2_in[1])))
    pick_quad2_sel_2_2 <= (pick_quad2_in[2] & _pick_quad2_sel_2_2_22)
    _pick_quad2_sel_3_3_23 = (quad2_state[3] | (quad2_state[0] & (~((pick_quad2_in[0] | pick_quad2_in[1]) | pick_quad2_in[2]))))
    _pick_quad2_sel_3_3_24 = ((_pick_quad2_sel_3_3_23 | (quad2_state[1] & (~(pick_quad2_in[1] | pick_quad2_in[2])))) | (quad2_state[2] & (~pick_quad2_in[2])))
    pick_quad2_sel_3_3 <= (pick_quad2_in[3] & _pick_quad2_sel_3_3_24)
    pick_quad2_sel <= cat(pick_quad2_sel_3_3, pick_quad2_sel_2_2, pick_quad2_sel_1_1, pick_quad2_sel_0_0)
    _pick_quad_sel_0_0_25 = ((quad_state[0] | (quad_state[1] & (~(pick_quad_in_1_1 | pick_quad_in_2_2)))) | (quad_state[2] & (~pick_quad_in_2_2)))
    pick_quad_sel_0_0 <= (pick_quad_in_0_0 & _pick_quad_sel_0_0_25)
    _pick_quad_sel_1_1_26 = ((quad_state[1] | (quad_state[2] & (~(pick_quad_in_2_2 | pick_quad_in_0_0)))) | (quad_state[0] & (~pick_quad_in_0_0)))
    pick_quad_sel_1_1 <= (pick_quad_in_1_1 & _pick_quad_sel_1_1_26)
    _pick_quad_sel_2_2_27 = ((quad_state[2] | (quad_state[0] & (~(pick_quad_in_0_0 | pick_quad_in_1_1)))) | (quad_state[1] & (~pick_quad_in_1_1)))
    pick_quad_sel_2_2 <= (pick_quad_in_2_2 & _pick_quad_sel_2_2_27)
    pick_quad_sel <= cat(pick_quad_sel_2_2, pick_quad_sel_1_1, pick_quad_sel_0_0)
    pick_wb_read_wl_3_0 <= (pick_quad0_sel & pick_quad_sel_0_0.replicate(4))
    pick_wb_read_wl_7_4 <= (pick_quad1_sel & pick_quad_sel_1_1.replicate(4))
    pick_wb_read_wl <= cat(pick_wb_read_wl_7_4, pick_wb_read_wl_3_0)
    so <= lit(0, width: 1)
  end
end
