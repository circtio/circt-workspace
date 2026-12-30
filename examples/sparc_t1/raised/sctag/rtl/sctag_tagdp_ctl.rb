# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_tagdp_ctl.v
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

# design/sys/iop/sctag/rtl/sctag_tagdp_ctl.v:33 (fixed configuration)
class SctagTagdpCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_tagdp_ctl"
  end

  output :triad0_muxsel_c3, width: 3
  output :triad1_muxsel_c3, width: 3
  output :triad2_muxsel_c3, width: 3
  output :triad3_muxsel_c3, width: 3
  output :tag_quad_muxsel_c3, width: 4
  output :bist_vuad_wr_data, width: 8
  output :bist_vuad_index, width: 10
  output :bist_vuad_vd
  output :bist_vuad_write
  output :vuad_dp_diag_data_c7_buf, width: 26
  output :tagdp_mbctl_par_err_c3
  output :tagdp_tagctl_par_err_c3
  output :tagdp_arbctl_par_err_c3
  output :tag_error_c8
  output :so
  output :lru_way_sel_c3, width: 12
  output :evict_c3
  output :invalid_evict_c3
  input :vuad_dp_valid_c2, width: 12
  input :tag_parity_c2, width: 12
  input :tag_way_sel_c2, width: 12
  input :vuad_tagdp_sel_c2_d1
  input :bist_way_px, width: 4
  input :bist_enable_px
  input :arbdp_diag_wr_way_c2, width: 4
  input :arbctl_tecc_way_c2, width: 4
  input :arbctl_normal_tagacc_c2
  input :arbctl_tagdp_tecc_c2
  input :arbctl_tagdp_perr_vld_c2
  input :mbctl_hit_c3
  input :l2_dir_map_on
  input :arbctl_l2tag_vld_c4
  input :rst_tri_en
  input :mbist_write_data, width: 8
  input :mbist_l2v_index, width: 10
  input :mbist_l2v_vd
  input :mbist_l2v_write
  input :vuad_dp_diag_data_c7, width: 26
  input :rclk
  input :si
  input :se
  input :grst_l
  input :arst_l
  input :dbginit_l
  input :vuad_dp_used_c2, width: 12
  input :vuad_dp_alloc_c2, width: 12
  input :arbctl_evict_vld_c2

  wire :par_err_c2
  wire :par_err_c3
  wire :tagdp_par_err_c4
  wire :tagdp_par_err_c5
  wire :tag_error_c6
  wire :tag_error_c7
  wire :lru_triad0_muxsel_c2, width: 3
  wire :lru_triad1_muxsel_c2, width: 3
  wire :lru_triad2_muxsel_c2, width: 3
  wire :lru_triad3_muxsel_c2, width: 3
  wire :diag_wr_way_c3, width: 4
  wire :diag_wr_way_c4, width: 4
  wire :dec_lower_tag_way_c2, width: 4
  wire :dec_high_tag_way_c2, width: 4
  wire :bist_way_c1, width: 4
  wire :bist_way_c2, width: 4
  wire :bist_enable_c1
  wire :bist_enable_c2
  wire :lru_quad_muxsel_c2, width: 4
  wire :lru_quad_muxsel_c3, width: 4
  wire :tag_triad0_muxsel_c2, width: 3
  wire :tag_triad1_muxsel_c2, width: 3
  wire :tag_triad2_muxsel_c2, width: 3
  wire :tag_triad3_muxsel_c2, width: 3
  wire :dir_triad0_way_c2, width: 3
  wire :dir_triad1_way_c2, width: 3
  wire :dir_triad2_way_c2, width: 3
  wire :dir_triad3_way_c2, width: 3
  wire :tag_triad0_muxsel_c3, width: 3
  wire :tag_triad1_muxsel_c3, width: 3
  wire :tag_triad2_muxsel_c3, width: 3
  wire :tag_triad3_muxsel_c3, width: 3
  wire :dir_quad_way_c2, width: 4
  wire :dir_quad_way_c3, width: 4
  wire :sel_bist_way_c2
  wire :sel_diag_way_c4
  wire :sel_tecc_way_c2
  wire :enc_high_tag_way_c2, width: 2
  wire :enc_lower_tag_way_c2, width: 2
  wire :use_dec_sel_c2
  wire :use_dec_sel_c3
  wire :l2_dir_map_on_d1
  wire :sel_dir_way_c2
  wire :muxsel_triad0_way_c2, width: 3
  wire :muxsel_triad1_way_c2, width: 3
  wire :muxsel_triad2_way_c2, width: 3
  wire :muxsel_triad3_way_c2, width: 3
  wire :nondep_tagdp_par_err_c3
  wire :evict_vld_c3_1
  wire :evict_vld_c3_2
  wire :evict_c3_1
  wire :dbb_rst_l
  wire :par_err_c3_2
  wire :lru_way_sel_c3_1, width: 12
  wire :valid_c3, width: 12
  wire :lshift_lru_triad0
  wire :no_lshift_lru_triad0
  wire :lru_state_lshift_triad0, width: 3
  wire :lru_state_triad0, width: 3
  wire :lru_state_triad0_p, width: 3
  wire :lshift_lru_triad1
  wire :no_lshift_lru_triad1
  wire :lru_state_lshift_triad1, width: 3
  wire :lru_state_triad1, width: 3
  wire :lru_state_triad1_p, width: 3
  wire :lshift_lru_triad2
  wire :no_lshift_lru_triad2
  wire :lru_state_lshift_triad2, width: 3
  wire :lru_state_triad2, width: 3
  wire :lru_state_triad2_p, width: 3
  wire :lshift_lru_triad3
  wire :no_lshift_lru_triad3
  wire :lru_state_lshift_triad3, width: 3
  wire :lru_state_triad3, width: 3
  wire :lru_state_triad3_p, width: 3
  wire :pick_triad0
  wire :pick_triad1
  wire :pick_triad2
  wire :pick_triad3
  wire :vec_unvuad_dp_used_c2, width: 12
  wire :vec_unvuad_dp_alloc_c2, width: 12
  wire :sel_unvuad_dp_used_c2
  wire :vec_unalloc0to2_c2
  wire :vec_unalloc3to5_c2
  wire :vec_unalloc6to8_c2
  wire :vec_unalloc9to11_c2
  wire :vec_unused0to2_c2
  wire :vec_unused3to5_c2
  wire :vec_unused6to8_c2
  wire :vec_unused9to11_c2
  wire :used_lru_quad_c2, width: 4
  wire :used_lru_triad0_c2, width: 3
  wire :used_lru_triad1_c2, width: 3
  wire :used_lru_triad2_c2, width: 3
  wire :used_lru_triad3_c2, width: 3
  wire :alloc_lru_quad_c2, width: 4
  wire :alloc_lru_triad0_c2, width: 3
  wire :alloc_lru_triad1_c2, width: 3
  wire :alloc_lru_triad2_c2, width: 3
  wire :alloc_lru_triad3_c2, width: 3
  wire :used_triad0_tagsel_c2, width: 3
  wire :alloc_triad0_tagsel_c2, width: 3
  wire :lru_triad0_tagsel_c2, width: 3
  wire :used_triad1_tagsel_c2, width: 3
  wire :alloc_triad1_tagsel_c2, width: 3
  wire :lru_triad1_tagsel_c2, width: 3
  wire :used_triad2_tagsel_c2, width: 3
  wire :alloc_triad2_tagsel_c2, width: 3
  wire :lru_triad2_tagsel_c2, width: 3
  wire :used_triad3_tagsel_c2, width: 3
  wire :alloc_triad3_tagsel_c2, width: 3
  wire :lru_triad3_tagsel_c2, width: 3
  wire :used_quad_sel_c2, width: 4
  wire :alloc_quad_sel_c2, width: 4
  wire :lru_quad_sel_c2, width: 4
  wire :lru_way_sel_c2, width: 12
  wire :lshift_lru
  wire :no_lshift_lru
  wire :lru_state_lshift, width: 4
  wire :lru_state_p, width: 4
  wire :lru_state, width: 4
  wire :init_lru_state
  wire :dec_lo_dir_way_c2, width: 4
  wire :dec_hi_dir_way_c2, width: 4
  wire :dec_dir_way_c2, width: 12
  wire :evict_way_sel_c2, width: 12
  wire :spec_alloc_c2, width: 12
  wire :spec_alloc_c3, width: 12
  wire :mod_alloc_c2, width: 12
  wire :reset_flop_si
  wire :ff_evict_c3_1_si
  wire :ff_evict_c3_2_si
  wire :ff_tagdp_par_err_c3_si
  wire :ff_tagdp_par_err_c3_2_si
  wire :ff_tagdp_mbctl_par_err_c3_si
  wire :ff_tagdp_tagctl_par_err_c3_si
  wire :ff_tagdp_arbctl_par_err_c3_si
  wire :ff_tagdp_par_err_c4_si
  wire :ff_tagdp_par_err_c5_si
  wire :ff_tag_error_c6_si
  wire :ff_tag_error_c7_si
  wire :ff_tag_error_c8_si
  wire :ff_l2_dir_map_on_d1_si
  wire :ff_diag_way_c3_q, width: 4
  wire :ff_diag_way_c3_si, width: 4
  wire :ff_diag_way_c4_q, width: 4
  wire :ff_diag_way_c4_si, width: 4
  wire :ff_lru_quad_muxsel_c2_q, width: 4
  wire :ff_lru_quad_muxsel_c2_si, width: 4
  wire :ff_bist_way_c1_q, width: 4
  wire :ff_bist_way_c1_si, width: 4
  wire :ff_bist_way_c2_q, width: 4
  wire :ff_bist_way_c2_si, width: 4
  wire :ff_bist_enable_c1_si
  wire :ff_bist_enable_c2_si
  wire :mux_way_low_dout, width: 2
  wire :mux_way_low_in0, width: 2
  wire :mux_way_low_in1, width: 2
  wire :mux_way_low_in2, width: 2
  wire :mux_way_low_in3, width: 2
  wire :mux_way_high_dout, width: 2
  wire :mux_way_high_in0, width: 2
  wire :mux_way_high_in1, width: 2
  wire :mux_way_high_in2, width: 2
  wire :mux_way_high_in3, width: 2
  wire :ff_use_dec_sel_c3_si
  wire :mux_tag_triad0_muxsel_c2_dout, width: 3
  wire :mux_tag_triad0_muxsel_c2_sel1
  wire :ff_tag_triad0_muxsel_c2_q, width: 3
  wire :ff_tag_triad0_muxsel_c2_si, width: 3
  wire :mux_tag_triad1_muxsel_c2_dout, width: 3
  wire :mux_tag_triad1_muxsel_c2_sel1
  wire :ff_tag_triad1_muxsel_c2_q, width: 3
  wire :ff_tag_triad1_muxsel_c2_si, width: 3
  wire :mux_tag_triad2_muxsel_c2_dout, width: 3
  wire :mux_tag_triad2_muxsel_c2_sel1
  wire :ff_tag_triad2_muxsel_c2_q, width: 3
  wire :ff_tag_triad2_muxsel_c2_si, width: 3
  wire :mux_tag_triad3_muxsel_c2_dout, width: 3
  wire :mux_tag_triad3_muxsel_c2_sel1
  wire :ff_tag_triad3_muxsel_c2_q, width: 3
  wire :ff_tag_triad3_muxsel_c2_si, width: 3
  wire :ff_dir_quad_way_c3_q, width: 4
  wire :ff_dir_quad_way_c3_si, width: 4
  wire :mux_lru_st_dout, width: 4
  wire :mux_lru_st_in0, width: 4
  wire :ff_lru_state_q, width: 4
  wire :ff_lru_state_si, width: 4
  wire :mux_lru_st_triad0_dout, width: 3
  wire :mux_lru_st_triad0_in0, width: 3
  wire :ff_lru_state_triad0_q, width: 3
  wire :ff_lru_state_triad0_si, width: 3
  wire :mux_lru_st_triad1_dout, width: 3
  wire :mux_lru_st_triad1_in0, width: 3
  wire :ff_lru_state_triad1_q, width: 3
  wire :ff_lru_state_triad1_si, width: 3
  wire :mux_lru_st_triad2_dout, width: 3
  wire :mux_lru_st_triad2_in0, width: 3
  wire :ff_lru_state_triad2_q, width: 3
  wire :ff_lru_state_triad2_si, width: 3
  wire :mux_lru_st_triad3_dout, width: 3
  wire :mux_lru_st_triad3_in0, width: 3
  wire :ff_lru_state_triad3_q, width: 3
  wire :ff_lru_state_triad3_si, width: 3
  wire :ff_spec_alloc_c3_q, width: 12
  wire :ff_spec_alloc_c3_si, width: 12
  wire :mux_used_lru_triad0_dout, width: 3
  wire :mux_used_lru_triad0_sel1
  wire :mux_used_lru_triad1_dout, width: 3
  wire :mux_used_lru_triad1_sel1
  wire :mux_used_lru_triad2_dout, width: 3
  wire :mux_used_lru_triad2_sel1
  wire :mux_used_lru_triad3_dout, width: 3
  wire :mux_used_lru_triad3_sel1
  wire :mux_used_lru_quad_dout, width: 4
  wire :mux_used_lru_quad_sel1
  wire :mux_evict_way_sel_c2_dout, width: 12
  wire :mux_evict_way_sel_c2_sel1
  wire :ff_lru_way_c3_q, width: 12
  wire :ff_lru_way_c3_si, width: 12
  wire :ff_lru_way_c3_1_q, width: 12
  wire :ff_lru_way_c3_1_si, width: 12
  wire :ff_valid_c3_q, width: 12
  wire :ff_valid_c3_si, width: 12
  wire :dec_lower_tag_way_c2_0_0
  wire :dec_lower_tag_way_c2_1_1
  wire :dec_lower_tag_way_c2_2_2
  wire :dec_lower_tag_way_c2_3_3
  wire :dec_high_tag_way_c2_0_0
  wire :dec_high_tag_way_c2_1_1
  wire :dec_high_tag_way_c2_2_2
  wire :dec_high_tag_way_c2_3_3
  wire :dir_triad0_way_c2_0_0
  wire :dir_triad0_way_c2_1_1
  wire :dir_triad0_way_c2_2_2
  wire :dir_quad_way_c2_0_0
  wire :dir_quad_way_c2_1_1
  wire :dir_quad_way_c2_2_2
  wire :dir_quad_way_c2_3_3
  wire :muxsel_triad0_way_c2_1_0, width: 2
  wire :muxsel_triad0_way_c2_2_2
  wire :dir_triad1_way_c2_0_0
  wire :dir_triad1_way_c2_1_1
  wire :dir_triad1_way_c2_2_2
  wire :muxsel_triad1_way_c2_1_0, width: 2
  wire :muxsel_triad1_way_c2_2_2
  wire :dir_triad2_way_c2_0_0
  wire :dir_triad2_way_c2_1_1
  wire :dir_triad2_way_c2_2_2
  wire :muxsel_triad2_way_c2_1_0, width: 2
  wire :muxsel_triad2_way_c2_2_2
  wire :dir_triad3_way_c2_0_0
  wire :dir_triad3_way_c2_1_1
  wire :dir_triad3_way_c2_2_2
  wire :muxsel_triad3_way_c2_1_0, width: 2
  wire :muxsel_triad3_way_c2_2_2
  wire :triad0_muxsel_c3_0_0
  wire :triad0_muxsel_c3_2_1, width: 2
  wire :triad1_muxsel_c3_0_0
  wire :triad1_muxsel_c3_2_1, width: 2
  wire :triad2_muxsel_c3_0_0
  wire :triad2_muxsel_c3_2_1, width: 2
  wire :triad3_muxsel_c3_0_0
  wire :triad3_muxsel_c3_2_1, width: 2
  wire :tag_quad_muxsel_c3_0_0
  wire :tag_quad_muxsel_c3_1_1
  wire :tag_quad_muxsel_c3_2_2
  wire :tag_quad_muxsel_c3_3_3
  wire :used_triad0_tagsel_c2_0_0
  wire :used_triad0_tagsel_c2_1_1
  wire :used_triad0_tagsel_c2_2_2
  wire :alloc_triad0_tagsel_c2_0_0
  wire :alloc_triad0_tagsel_c2_1_1
  wire :alloc_triad0_tagsel_c2_2_2
  wire :lru_triad0_muxsel_c2_1_0, width: 2
  wire :lru_triad0_muxsel_c2_2_2
  wire :used_triad1_tagsel_c2_0_0
  wire :used_triad1_tagsel_c2_1_1
  wire :used_triad1_tagsel_c2_2_2
  wire :alloc_triad1_tagsel_c2_0_0
  wire :alloc_triad1_tagsel_c2_1_1
  wire :alloc_triad1_tagsel_c2_2_2
  wire :lru_triad1_muxsel_c2_1_0, width: 2
  wire :lru_triad1_muxsel_c2_2_2
  wire :used_triad2_tagsel_c2_0_0
  wire :used_triad2_tagsel_c2_1_1
  wire :used_triad2_tagsel_c2_2_2
  wire :alloc_triad2_tagsel_c2_0_0
  wire :alloc_triad2_tagsel_c2_1_1
  wire :alloc_triad2_tagsel_c2_2_2
  wire :lru_triad2_muxsel_c2_1_0, width: 2
  wire :lru_triad2_muxsel_c2_2_2
  wire :used_triad3_tagsel_c2_0_0
  wire :used_triad3_tagsel_c2_1_1
  wire :used_triad3_tagsel_c2_2_2
  wire :alloc_triad3_tagsel_c2_0_0
  wire :alloc_triad3_tagsel_c2_1_1
  wire :alloc_triad3_tagsel_c2_2_2
  wire :lru_triad3_muxsel_c2_1_0, width: 2
  wire :lru_triad3_muxsel_c2_2_2
  wire :used_quad_sel_c2_0_0
  wire :used_quad_sel_c2_1_1
  wire :used_quad_sel_c2_2_2
  wire :used_quad_sel_c2_3_3
  wire :alloc_quad_sel_c2_0_0
  wire :alloc_quad_sel_c2_1_1
  wire :alloc_quad_sel_c2_2_2
  wire :alloc_quad_sel_c2_3_3
  wire :lru_quad_muxsel_c2_2_0, width: 3
  wire :lru_quad_muxsel_c2_3_3
  wire :lru_way_sel_c2_2_0, width: 3
  wire :lru_way_sel_c2_5_3, width: 3
  wire :lru_way_sel_c2_8_6, width: 3
  wire :lru_way_sel_c2_11_9, width: 3
  wire :dec_lo_dir_way_c2_0_0
  wire :dec_lo_dir_way_c2_1_1
  wire :dec_lo_dir_way_c2_2_2
  wire :dec_lo_dir_way_c2_3_3
  wire :dec_hi_dir_way_c2_0_0
  wire :dec_hi_dir_way_c2_1_1
  wire :dec_hi_dir_way_c2_2_2
  wire :dec_hi_dir_way_c2_3_3
  wire :dec_dir_way_c2_0_0
  wire :dec_dir_way_c2_1_1
  wire :dec_dir_way_c2_2_2
  wire :dec_dir_way_c2_3_3
  wire :dec_dir_way_c2_4_4
  wire :dec_dir_way_c2_5_5
  wire :dec_dir_way_c2_6_6
  wire :dec_dir_way_c2_7_7
  wire :dec_dir_way_c2_8_8
  wire :dec_dir_way_c2_9_9
  wire :dec_dir_way_c2_10_10
  wire :dec_dir_way_c2_11_11

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_evict_c3_1, DffS0, SIZE: 1
  port :arbctl_evict_vld_c2 => [:ff_evict_c3_1, :din]
  port :rclk => [:ff_evict_c3_1, :clk]
  port [:ff_evict_c3_1, :q] => :evict_vld_c3_1
  port :se => [:ff_evict_c3_1, :se]
  port :ff_evict_c3_1_si => [:ff_evict_c3_1, :si]

  instance :ff_evict_c3_2, DffS0, SIZE: 1
  port :arbctl_evict_vld_c2 => [:ff_evict_c3_2, :din]
  port :rclk => [:ff_evict_c3_2, :clk]
  port [:ff_evict_c3_2, :q] => :evict_vld_c3_2
  port :se => [:ff_evict_c3_2, :se]
  port :ff_evict_c3_2_si => [:ff_evict_c3_2, :si]

  instance :ff_tagdp_par_err_c3, DffS0, SIZE: 1
  port :par_err_c2 => [:ff_tagdp_par_err_c3, :din]
  port :rclk => [:ff_tagdp_par_err_c3, :clk]
  port [:ff_tagdp_par_err_c3, :q] => :par_err_c3
  port :se => [:ff_tagdp_par_err_c3, :se]
  port :ff_tagdp_par_err_c3_si => [:ff_tagdp_par_err_c3, :si]

  instance :ff_tagdp_par_err_c3_2, DffS0, SIZE: 1
  port :par_err_c2 => [:ff_tagdp_par_err_c3_2, :din]
  port :rclk => [:ff_tagdp_par_err_c3_2, :clk]
  port [:ff_tagdp_par_err_c3_2, :q] => :par_err_c3_2
  port :se => [:ff_tagdp_par_err_c3_2, :se]
  port :ff_tagdp_par_err_c3_2_si => [:ff_tagdp_par_err_c3_2, :si]

  instance :ff_tagdp_mbctl_par_err_c3, DffS0, SIZE: 1
  port :par_err_c2 => [:ff_tagdp_mbctl_par_err_c3, :din]
  port :rclk => [:ff_tagdp_mbctl_par_err_c3, :clk]
  port [:ff_tagdp_mbctl_par_err_c3, :q] => :tagdp_mbctl_par_err_c3
  port :se => [:ff_tagdp_mbctl_par_err_c3, :se]
  port :ff_tagdp_mbctl_par_err_c3_si => [:ff_tagdp_mbctl_par_err_c3, :si]

  instance :ff_tagdp_tagctl_par_err_c3, DffS0, SIZE: 1
  port :par_err_c2 => [:ff_tagdp_tagctl_par_err_c3, :din]
  port :rclk => [:ff_tagdp_tagctl_par_err_c3, :clk]
  port [:ff_tagdp_tagctl_par_err_c3, :q] => :tagdp_tagctl_par_err_c3
  port :se => [:ff_tagdp_tagctl_par_err_c3, :se]
  port :ff_tagdp_tagctl_par_err_c3_si => [:ff_tagdp_tagctl_par_err_c3, :si]

  instance :ff_tagdp_arbctl_par_err_c3, DffS0, SIZE: 1
  port :par_err_c2 => [:ff_tagdp_arbctl_par_err_c3, :din]
  port :rclk => [:ff_tagdp_arbctl_par_err_c3, :clk]
  port [:ff_tagdp_arbctl_par_err_c3, :q] => :tagdp_arbctl_par_err_c3
  port :se => [:ff_tagdp_arbctl_par_err_c3, :se]
  port :ff_tagdp_arbctl_par_err_c3_si => [:ff_tagdp_arbctl_par_err_c3, :si]

  instance :ff_tagdp_par_err_c4, DffS0, SIZE: 1
  port :nondep_tagdp_par_err_c3 => [:ff_tagdp_par_err_c4, :din]
  port :rclk => [:ff_tagdp_par_err_c4, :clk]
  port [:ff_tagdp_par_err_c4, :q] => :tagdp_par_err_c4
  port :se => [:ff_tagdp_par_err_c4, :se]
  port :ff_tagdp_par_err_c4_si => [:ff_tagdp_par_err_c4, :si]

  instance :ff_tagdp_par_err_c5, DffS0, SIZE: 1
  port :tagdp_par_err_c4 => [:ff_tagdp_par_err_c5, :din]
  port :rclk => [:ff_tagdp_par_err_c5, :clk]
  port [:ff_tagdp_par_err_c5, :q] => :tagdp_par_err_c5
  port :se => [:ff_tagdp_par_err_c5, :se]
  port :ff_tagdp_par_err_c5_si => [:ff_tagdp_par_err_c5, :si]

  instance :ff_tag_error_c6, DffS0, SIZE: 1
  port :tagdp_par_err_c5 => [:ff_tag_error_c6, :din]
  port :rclk => [:ff_tag_error_c6, :clk]
  port [:ff_tag_error_c6, :q] => :tag_error_c6
  port :se => [:ff_tag_error_c6, :se]
  port :ff_tag_error_c6_si => [:ff_tag_error_c6, :si]

  instance :ff_tag_error_c7, DffS0, SIZE: 1
  port :tag_error_c6 => [:ff_tag_error_c7, :din]
  port :rclk => [:ff_tag_error_c7, :clk]
  port [:ff_tag_error_c7, :q] => :tag_error_c7
  port :se => [:ff_tag_error_c7, :se]
  port :ff_tag_error_c7_si => [:ff_tag_error_c7, :si]

  instance :ff_tag_error_c8, DffS0, SIZE: 1
  port :tag_error_c7 => [:ff_tag_error_c8, :din]
  port :rclk => [:ff_tag_error_c8, :clk]
  port [:ff_tag_error_c8, :q] => :tag_error_c8
  port :se => [:ff_tag_error_c8, :se]
  port :ff_tag_error_c8_si => [:ff_tag_error_c8, :si]

  instance :ff_l2_dir_map_on_d1, DffS0, SIZE: 1
  port :l2_dir_map_on => [:ff_l2_dir_map_on_d1, :din]
  port :rclk => [:ff_l2_dir_map_on_d1, :clk]
  port [:ff_l2_dir_map_on_d1, :q] => :l2_dir_map_on_d1
  port :se => [:ff_l2_dir_map_on_d1, :se]
  port :ff_l2_dir_map_on_d1_si => [:ff_l2_dir_map_on_d1, :si]

  instance :ff_diag_way_c3, DffS73, SIZE: 4
  port :arbdp_diag_wr_way_c2 => [:ff_diag_way_c3, :din]
  port :rclk => [:ff_diag_way_c3, :clk]
  port [:ff_diag_way_c3, :q] => :ff_diag_way_c3_q
  port :se => [:ff_diag_way_c3, :se]
  port :ff_diag_way_c3_si => [:ff_diag_way_c3, :si]

  instance :ff_diag_way_c4, DffS73, SIZE: 4
  port :diag_wr_way_c3 => [:ff_diag_way_c4, :din]
  port :rclk => [:ff_diag_way_c4, :clk]
  port [:ff_diag_way_c4, :q] => :ff_diag_way_c4_q
  port :se => [:ff_diag_way_c4, :se]
  port :ff_diag_way_c4_si => [:ff_diag_way_c4, :si]

  instance :ff_lru_quad_muxsel_c2, DffS73, SIZE: 4
  port :lru_quad_muxsel_c2 => [:ff_lru_quad_muxsel_c2, :din]
  port :rclk => [:ff_lru_quad_muxsel_c2, :clk]
  port [:ff_lru_quad_muxsel_c2, :q] => :ff_lru_quad_muxsel_c2_q
  port :se => [:ff_lru_quad_muxsel_c2, :se]
  port :ff_lru_quad_muxsel_c2_si => [:ff_lru_quad_muxsel_c2, :si]

  instance :ff_bist_way_c1, DffS73, SIZE: 4
  port :bist_way_px => [:ff_bist_way_c1, :din]
  port :rclk => [:ff_bist_way_c1, :clk]
  port [:ff_bist_way_c1, :q] => :ff_bist_way_c1_q
  port :se => [:ff_bist_way_c1, :se]
  port :ff_bist_way_c1_si => [:ff_bist_way_c1, :si]

  instance :ff_bist_way_c2, DffS73, SIZE: 4
  port :bist_way_c1 => [:ff_bist_way_c2, :din]
  port :rclk => [:ff_bist_way_c2, :clk]
  port [:ff_bist_way_c2, :q] => :ff_bist_way_c2_q
  port :se => [:ff_bist_way_c2, :se]
  port :ff_bist_way_c2_si => [:ff_bist_way_c2, :si]

  instance :ff_bist_enable_c1, DffS0, SIZE: 1
  port :bist_enable_px => [:ff_bist_enable_c1, :din]
  port :rclk => [:ff_bist_enable_c1, :clk]
  port [:ff_bist_enable_c1, :q] => :bist_enable_c1
  port :se => [:ff_bist_enable_c1, :se]
  port :ff_bist_enable_c1_si => [:ff_bist_enable_c1, :si]

  instance :ff_bist_enable_c2, DffS0, SIZE: 1
  port :bist_enable_c1 => [:ff_bist_enable_c2, :din]
  port :rclk => [:ff_bist_enable_c2, :clk]
  port [:ff_bist_enable_c2, :q] => :bist_enable_c2
  port :se => [:ff_bist_enable_c2, :se]
  port :ff_bist_enable_c2_si => [:ff_bist_enable_c2, :si]

  instance :mux_way_low, Mux4ds90, SIZE: 2
  port [:mux_way_low, :dout] => :mux_way_low_dout
  port :mux_way_low_in0 => [:mux_way_low, :in0]
  port :mux_way_low_in1 => [:mux_way_low, :in1]
  port :mux_way_low_in2 => [:mux_way_low, :in2]
  port :mux_way_low_in3 => [:mux_way_low, :in3]
  port :sel_bist_way_c2 => [:mux_way_low, :sel0]
  port :sel_diag_way_c4 => [:mux_way_low, :sel1]
  port :sel_tecc_way_c2 => [:mux_way_low, :sel2]
  port :sel_dir_way_c2 => [:mux_way_low, :sel3]

  instance :mux_way_high, Mux4ds90, SIZE: 2
  port [:mux_way_high, :dout] => :mux_way_high_dout
  port :mux_way_high_in0 => [:mux_way_high, :in0]
  port :mux_way_high_in1 => [:mux_way_high, :in1]
  port :mux_way_high_in2 => [:mux_way_high, :in2]
  port :mux_way_high_in3 => [:mux_way_high, :in3]
  port :sel_bist_way_c2 => [:mux_way_high, :sel0]
  port :sel_diag_way_c4 => [:mux_way_high, :sel1]
  port :sel_tecc_way_c2 => [:mux_way_high, :sel2]
  port :sel_dir_way_c2 => [:mux_way_high, :sel3]

  instance :ff_use_dec_sel_c3, DffS0, SIZE: 1
  port :use_dec_sel_c2 => [:ff_use_dec_sel_c3, :din]
  port :rclk => [:ff_use_dec_sel_c3, :clk]
  port [:ff_use_dec_sel_c3, :q] => :use_dec_sel_c3
  port :se => [:ff_use_dec_sel_c3, :se]
  port :ff_use_dec_sel_c3_si => [:ff_use_dec_sel_c3, :si]

  instance :mux_tag_triad0_muxsel_c2, Mux2ds91, SIZE: 3
  port [:mux_tag_triad0_muxsel_c2, :dout] => :mux_tag_triad0_muxsel_c2_dout
  port :muxsel_triad0_way_c2 => [:mux_tag_triad0_muxsel_c2, :in0]
  port :lru_triad0_muxsel_c2 => [:mux_tag_triad0_muxsel_c2, :in1]
  port :use_dec_sel_c2 => [:mux_tag_triad0_muxsel_c2, :sel0]
  port :mux_tag_triad0_muxsel_c2_sel1 => [:mux_tag_triad0_muxsel_c2, :sel1]

  instance :ff_tag_triad0_muxsel_c2, DffS67, SIZE: 3
  port :tag_triad0_muxsel_c2 => [:ff_tag_triad0_muxsel_c2, :din]
  port :rclk => [:ff_tag_triad0_muxsel_c2, :clk]
  port [:ff_tag_triad0_muxsel_c2, :q] => :ff_tag_triad0_muxsel_c2_q
  port :se => [:ff_tag_triad0_muxsel_c2, :se]
  port :ff_tag_triad0_muxsel_c2_si => [:ff_tag_triad0_muxsel_c2, :si]

  instance :mux_tag_triad1_muxsel_c2, Mux2ds91, SIZE: 3
  port [:mux_tag_triad1_muxsel_c2, :dout] => :mux_tag_triad1_muxsel_c2_dout
  port :muxsel_triad1_way_c2 => [:mux_tag_triad1_muxsel_c2, :in0]
  port :lru_triad1_muxsel_c2 => [:mux_tag_triad1_muxsel_c2, :in1]
  port :use_dec_sel_c2 => [:mux_tag_triad1_muxsel_c2, :sel0]
  port :mux_tag_triad1_muxsel_c2_sel1 => [:mux_tag_triad1_muxsel_c2, :sel1]

  instance :ff_tag_triad1_muxsel_c2, DffS67, SIZE: 3
  port :tag_triad1_muxsel_c2 => [:ff_tag_triad1_muxsel_c2, :din]
  port :rclk => [:ff_tag_triad1_muxsel_c2, :clk]
  port [:ff_tag_triad1_muxsel_c2, :q] => :ff_tag_triad1_muxsel_c2_q
  port :se => [:ff_tag_triad1_muxsel_c2, :se]
  port :ff_tag_triad1_muxsel_c2_si => [:ff_tag_triad1_muxsel_c2, :si]

  instance :mux_tag_triad2_muxsel_c2, Mux2ds91, SIZE: 3
  port [:mux_tag_triad2_muxsel_c2, :dout] => :mux_tag_triad2_muxsel_c2_dout
  port :muxsel_triad2_way_c2 => [:mux_tag_triad2_muxsel_c2, :in0]
  port :lru_triad2_muxsel_c2 => [:mux_tag_triad2_muxsel_c2, :in1]
  port :use_dec_sel_c2 => [:mux_tag_triad2_muxsel_c2, :sel0]
  port :mux_tag_triad2_muxsel_c2_sel1 => [:mux_tag_triad2_muxsel_c2, :sel1]

  instance :ff_tag_triad2_muxsel_c2, DffS67, SIZE: 3
  port :tag_triad2_muxsel_c2 => [:ff_tag_triad2_muxsel_c2, :din]
  port :rclk => [:ff_tag_triad2_muxsel_c2, :clk]
  port [:ff_tag_triad2_muxsel_c2, :q] => :ff_tag_triad2_muxsel_c2_q
  port :se => [:ff_tag_triad2_muxsel_c2, :se]
  port :ff_tag_triad2_muxsel_c2_si => [:ff_tag_triad2_muxsel_c2, :si]

  instance :mux_tag_triad3_muxsel_c2, Mux2ds91, SIZE: 3
  port [:mux_tag_triad3_muxsel_c2, :dout] => :mux_tag_triad3_muxsel_c2_dout
  port :muxsel_triad3_way_c2 => [:mux_tag_triad3_muxsel_c2, :in0]
  port :lru_triad3_muxsel_c2 => [:mux_tag_triad3_muxsel_c2, :in1]
  port :use_dec_sel_c2 => [:mux_tag_triad3_muxsel_c2, :sel0]
  port :mux_tag_triad3_muxsel_c2_sel1 => [:mux_tag_triad3_muxsel_c2, :sel1]

  instance :ff_tag_triad3_muxsel_c2, DffS67, SIZE: 3
  port :tag_triad3_muxsel_c2 => [:ff_tag_triad3_muxsel_c2, :din]
  port :rclk => [:ff_tag_triad3_muxsel_c2, :clk]
  port [:ff_tag_triad3_muxsel_c2, :q] => :ff_tag_triad3_muxsel_c2_q
  port :se => [:ff_tag_triad3_muxsel_c2, :se]
  port :ff_tag_triad3_muxsel_c2_si => [:ff_tag_triad3_muxsel_c2, :si]

  instance :ff_dir_quad_way_c3, DffS73, SIZE: 4
  port :dir_quad_way_c2 => [:ff_dir_quad_way_c3, :din]
  port :rclk => [:ff_dir_quad_way_c3, :clk]
  port [:ff_dir_quad_way_c3, :q] => :ff_dir_quad_way_c3_q
  port :se => [:ff_dir_quad_way_c3, :se]
  port :ff_dir_quad_way_c3_si => [:ff_dir_quad_way_c3, :si]

  instance :mux_lru_st, Mux3ds92, SIZE: 4
  port [:mux_lru_st, :dout] => :mux_lru_st_dout
  port :mux_lru_st_in0 => [:mux_lru_st, :in0]
  port :lru_state_lshift => [:mux_lru_st, :in1]
  port :lru_state => [:mux_lru_st, :in2]
  port :init_lru_state => [:mux_lru_st, :sel0]
  port :lshift_lru => [:mux_lru_st, :sel1]
  port :no_lshift_lru => [:mux_lru_st, :sel2]

  instance :ff_lru_state, DffS73, SIZE: 4
  port :lru_state_p => [:ff_lru_state, :din]
  port :rclk => [:ff_lru_state, :clk]
  port [:ff_lru_state, :q] => :ff_lru_state_q
  port :se => [:ff_lru_state, :se]
  port :ff_lru_state_si => [:ff_lru_state, :si]

  instance :mux_lru_st_triad0, Mux3ds93, SIZE: 3
  port [:mux_lru_st_triad0, :dout] => :mux_lru_st_triad0_dout
  port :mux_lru_st_triad0_in0 => [:mux_lru_st_triad0, :in0]
  port :lru_state_lshift_triad0 => [:mux_lru_st_triad0, :in1]
  port :lru_state_triad0 => [:mux_lru_st_triad0, :in2]
  port :init_lru_state => [:mux_lru_st_triad0, :sel0]
  port :lshift_lru_triad0 => [:mux_lru_st_triad0, :sel1]
  port :no_lshift_lru_triad0 => [:mux_lru_st_triad0, :sel2]

  instance :ff_lru_state_triad0, DffS67, SIZE: 3
  port :lru_state_triad0_p => [:ff_lru_state_triad0, :din]
  port :rclk => [:ff_lru_state_triad0, :clk]
  port [:ff_lru_state_triad0, :q] => :ff_lru_state_triad0_q
  port :se => [:ff_lru_state_triad0, :se]
  port :ff_lru_state_triad0_si => [:ff_lru_state_triad0, :si]

  instance :mux_lru_st_triad1, Mux3ds93, SIZE: 3
  port [:mux_lru_st_triad1, :dout] => :mux_lru_st_triad1_dout
  port :mux_lru_st_triad1_in0 => [:mux_lru_st_triad1, :in0]
  port :lru_state_lshift_triad1 => [:mux_lru_st_triad1, :in1]
  port :lru_state_triad1 => [:mux_lru_st_triad1, :in2]
  port :init_lru_state => [:mux_lru_st_triad1, :sel0]
  port :lshift_lru_triad1 => [:mux_lru_st_triad1, :sel1]
  port :no_lshift_lru_triad1 => [:mux_lru_st_triad1, :sel2]

  instance :ff_lru_state_triad1, DffS67, SIZE: 3
  port :lru_state_triad1_p => [:ff_lru_state_triad1, :din]
  port :rclk => [:ff_lru_state_triad1, :clk]
  port [:ff_lru_state_triad1, :q] => :ff_lru_state_triad1_q
  port :se => [:ff_lru_state_triad1, :se]
  port :ff_lru_state_triad1_si => [:ff_lru_state_triad1, :si]

  instance :mux_lru_st_triad2, Mux3ds93, SIZE: 3
  port [:mux_lru_st_triad2, :dout] => :mux_lru_st_triad2_dout
  port :mux_lru_st_triad2_in0 => [:mux_lru_st_triad2, :in0]
  port :lru_state_lshift_triad2 => [:mux_lru_st_triad2, :in1]
  port :lru_state_triad2 => [:mux_lru_st_triad2, :in2]
  port :init_lru_state => [:mux_lru_st_triad2, :sel0]
  port :lshift_lru_triad2 => [:mux_lru_st_triad2, :sel1]
  port :no_lshift_lru_triad2 => [:mux_lru_st_triad2, :sel2]

  instance :ff_lru_state_triad2, DffS67, SIZE: 3
  port :lru_state_triad2_p => [:ff_lru_state_triad2, :din]
  port :rclk => [:ff_lru_state_triad2, :clk]
  port [:ff_lru_state_triad2, :q] => :ff_lru_state_triad2_q
  port :se => [:ff_lru_state_triad2, :se]
  port :ff_lru_state_triad2_si => [:ff_lru_state_triad2, :si]

  instance :mux_lru_st_triad3, Mux3ds93, SIZE: 3
  port [:mux_lru_st_triad3, :dout] => :mux_lru_st_triad3_dout
  port :mux_lru_st_triad3_in0 => [:mux_lru_st_triad3, :in0]
  port :lru_state_lshift_triad3 => [:mux_lru_st_triad3, :in1]
  port :lru_state_triad3 => [:mux_lru_st_triad3, :in2]
  port :init_lru_state => [:mux_lru_st_triad3, :sel0]
  port :lshift_lru_triad3 => [:mux_lru_st_triad3, :sel1]
  port :no_lshift_lru_triad3 => [:mux_lru_st_triad3, :sel2]

  instance :ff_lru_state_triad3, DffS67, SIZE: 3
  port :lru_state_triad3_p => [:ff_lru_state_triad3, :din]
  port :rclk => [:ff_lru_state_triad3, :clk]
  port [:ff_lru_state_triad3, :q] => :ff_lru_state_triad3_q
  port :se => [:ff_lru_state_triad3, :se]
  port :ff_lru_state_triad3_si => [:ff_lru_state_triad3, :si]

  instance :ff_spec_alloc_c3, DffS6, SIZE: 12
  port :spec_alloc_c2 => [:ff_spec_alloc_c3, :din]
  port :rclk => [:ff_spec_alloc_c3, :clk]
  port [:ff_spec_alloc_c3, :q] => :ff_spec_alloc_c3_q
  port :se => [:ff_spec_alloc_c3, :se]
  port :ff_spec_alloc_c3_si => [:ff_spec_alloc_c3, :si]

  instance :mux_used_lru_triad0, Mux2ds91, SIZE: 3
  port [:mux_used_lru_triad0, :dout] => :mux_used_lru_triad0_dout
  port :used_triad0_tagsel_c2 => [:mux_used_lru_triad0, :in0]
  port :alloc_triad0_tagsel_c2 => [:mux_used_lru_triad0, :in1]
  port :sel_unvuad_dp_used_c2 => [:mux_used_lru_triad0, :sel0]
  port :mux_used_lru_triad0_sel1 => [:mux_used_lru_triad0, :sel1]

  instance :mux_used_lru_triad1, Mux2ds91, SIZE: 3
  port [:mux_used_lru_triad1, :dout] => :mux_used_lru_triad1_dout
  port :used_triad1_tagsel_c2 => [:mux_used_lru_triad1, :in0]
  port :alloc_triad1_tagsel_c2 => [:mux_used_lru_triad1, :in1]
  port :sel_unvuad_dp_used_c2 => [:mux_used_lru_triad1, :sel0]
  port :mux_used_lru_triad1_sel1 => [:mux_used_lru_triad1, :sel1]

  instance :mux_used_lru_triad2, Mux2ds91, SIZE: 3
  port [:mux_used_lru_triad2, :dout] => :mux_used_lru_triad2_dout
  port :used_triad2_tagsel_c2 => [:mux_used_lru_triad2, :in0]
  port :alloc_triad2_tagsel_c2 => [:mux_used_lru_triad2, :in1]
  port :sel_unvuad_dp_used_c2 => [:mux_used_lru_triad2, :sel0]
  port :mux_used_lru_triad2_sel1 => [:mux_used_lru_triad2, :sel1]

  instance :mux_used_lru_triad3, Mux2ds91, SIZE: 3
  port [:mux_used_lru_triad3, :dout] => :mux_used_lru_triad3_dout
  port :used_triad3_tagsel_c2 => [:mux_used_lru_triad3, :in0]
  port :alloc_triad3_tagsel_c2 => [:mux_used_lru_triad3, :in1]
  port :sel_unvuad_dp_used_c2 => [:mux_used_lru_triad3, :sel0]
  port :mux_used_lru_triad3_sel1 => [:mux_used_lru_triad3, :sel1]

  instance :mux_used_lru_quad, Mux2ds94, SIZE: 4
  port [:mux_used_lru_quad, :dout] => :mux_used_lru_quad_dout
  port :used_quad_sel_c2 => [:mux_used_lru_quad, :in0]
  port :alloc_quad_sel_c2 => [:mux_used_lru_quad, :in1]
  port :sel_unvuad_dp_used_c2 => [:mux_used_lru_quad, :sel0]
  port :mux_used_lru_quad_sel1 => [:mux_used_lru_quad, :sel1]

  instance :mux_evict_way_sel_c2, Mux2ds87, SIZE: 12
  port [:mux_evict_way_sel_c2, :dout] => :mux_evict_way_sel_c2_dout
  port :dec_dir_way_c2 => [:mux_evict_way_sel_c2, :in0]
  port :lru_way_sel_c2 => [:mux_evict_way_sel_c2, :in1]
  port :l2_dir_map_on_d1 => [:mux_evict_way_sel_c2, :sel0]
  port :mux_evict_way_sel_c2_sel1 => [:mux_evict_way_sel_c2, :sel1]

  instance :ff_lru_way_c3, DffS6, SIZE: 12
  port :evict_way_sel_c2 => [:ff_lru_way_c3, :din]
  port :rclk => [:ff_lru_way_c3, :clk]
  port [:ff_lru_way_c3, :q] => :ff_lru_way_c3_q
  port :se => [:ff_lru_way_c3, :se]
  port :ff_lru_way_c3_si => [:ff_lru_way_c3, :si]

  instance :ff_lru_way_c3_1, DffS6, SIZE: 12
  port :evict_way_sel_c2 => [:ff_lru_way_c3_1, :din]
  port :rclk => [:ff_lru_way_c3_1, :clk]
  port [:ff_lru_way_c3_1, :q] => :ff_lru_way_c3_1_q
  port :se => [:ff_lru_way_c3_1, :se]
  port :ff_lru_way_c3_1_si => [:ff_lru_way_c3_1, :si]

  instance :ff_valid_c3, DffS6, SIZE: 12
  port :vuad_dp_valid_c2 => [:ff_valid_c3, :din]
  port :rclk => [:ff_valid_c3, :clk]
  port [:ff_valid_c3, :q] => :ff_valid_c3_q
  port :se => [:ff_valid_c3, :se]
  port :ff_valid_c3_si => [:ff_valid_c3, :si]

  behavior do
    bist_vuad_wr_data <= mbist_write_data
    bist_vuad_write <= mbist_l2v_write
    bist_vuad_vd <= mbist_l2v_vd
    bist_vuad_index <= mbist_l2v_index
    vuad_dp_diag_data_c7_buf <= vuad_dp_diag_data_c7
    evict_c3 <= (evict_vld_c3_1 & (~par_err_c3))
    evict_c3_1 <= (evict_vld_c3_2 & (~par_err_c3_2))
    invalid_evict_c3 <= reduce_or((lru_way_sel_c3_1 & (~valid_c3)))
    par_err_c2 <= (arbctl_tagdp_perr_vld_c2 & reduce_or((tag_parity_c2 & vuad_dp_valid_c2)))
    nondep_tagdp_par_err_c3 <= (par_err_c3 & (~mbctl_hit_c3))
    sel_bist_way_c2 <= bist_enable_c2
    sel_diag_way_c4 <= ((~bist_enable_c2) & arbctl_l2tag_vld_c4)
    sel_tecc_way_c2 <= (((~bist_enable_c2) & (~arbctl_l2tag_vld_c4)) & arbctl_tagdp_tecc_c2)
    sel_dir_way_c2 <= (((~arbctl_tagdp_tecc_c2) & (~bist_enable_c2)) & (~arbctl_l2tag_vld_c4))
    use_dec_sel_c2 <= (((~arbctl_normal_tagacc_c2) | bist_enable_c2) | l2_dir_map_on_d1)
    init_lru_state <= ((~dbb_rst_l) | (~dbginit_l))
    lshift_lru <= (evict_c3_1 & (~init_lru_state))
    no_lshift_lru <= ((~evict_c3_1) & (~init_lru_state))
    lru_state_lshift <= cat(lru_state[2..0], lru_state[3])
    lshift_lru_triad0 <= ((evict_c3_1 & pick_triad0) & (~init_lru_state))
    no_lshift_lru_triad0 <= ((~(evict_c3_1 & pick_triad0)) & (~init_lru_state))
    lru_state_lshift_triad0 <= cat(lru_state_triad0[1..0], lru_state_triad0[2])
    lshift_lru_triad1 <= ((evict_c3_1 & pick_triad1) & (~init_lru_state))
    no_lshift_lru_triad1 <= ((~(evict_c3_1 & pick_triad1)) & (~init_lru_state))
    lru_state_lshift_triad1 <= cat(lru_state_triad1[1..0], lru_state_triad1[2])
    lshift_lru_triad2 <= ((evict_c3_1 & pick_triad2) & (~init_lru_state))
    no_lshift_lru_triad2 <= ((~(evict_c3_1 & pick_triad2)) & (~init_lru_state))
    lru_state_lshift_triad2 <= cat(lru_state_triad2[1..0], lru_state_triad2[2])
    lshift_lru_triad3 <= ((evict_c3_1 & pick_triad3) & (~init_lru_state))
    no_lshift_lru_triad3 <= ((~(evict_c3_1 & pick_triad3)) & (~init_lru_state))
    lru_state_lshift_triad3 <= cat(lru_state_triad3[1..0], lru_state_triad3[2])
    spec_alloc_c2 <= (tag_way_sel_c2 & vuad_dp_valid_c2)
    mod_alloc_c2 <= (vuad_dp_alloc_c2 | (spec_alloc_c3 & vuad_tagdp_sel_c2_d1.replicate(12)))
    vec_unvuad_dp_used_c2 <= ((~vuad_dp_used_c2) & (~mod_alloc_c2))
    vec_unvuad_dp_alloc_c2 <= (~mod_alloc_c2)
    sel_unvuad_dp_used_c2 <= reduce_or(vec_unvuad_dp_used_c2)
    vec_unused0to2_c2 <= reduce_or(vec_unvuad_dp_used_c2[2..0])
    vec_unused3to5_c2 <= reduce_or(vec_unvuad_dp_used_c2[5..3])
    vec_unused6to8_c2 <= reduce_or(vec_unvuad_dp_used_c2[8..6])
    vec_unused9to11_c2 <= reduce_or(vec_unvuad_dp_used_c2[11..9])
    vec_unalloc0to2_c2 <= reduce_or(vec_unvuad_dp_alloc_c2[2..0])
    vec_unalloc3to5_c2 <= reduce_or(vec_unvuad_dp_alloc_c2[5..3])
    vec_unalloc6to8_c2 <= reduce_or(vec_unvuad_dp_alloc_c2[8..6])
    vec_unalloc9to11_c2 <= reduce_or(vec_unvuad_dp_alloc_c2[11..9])
    used_lru_quad_c2 <= cat(vec_unused9to11_c2, vec_unused6to8_c2, vec_unused3to5_c2, vec_unused0to2_c2)
    used_lru_triad0_c2 <= vec_unvuad_dp_used_c2[2..0]
    used_lru_triad1_c2 <= vec_unvuad_dp_used_c2[5..3]
    used_lru_triad2_c2 <= vec_unvuad_dp_used_c2[8..6]
    used_lru_triad3_c2 <= vec_unvuad_dp_used_c2[11..9]
    alloc_lru_quad_c2 <= cat(vec_unalloc9to11_c2, vec_unalloc6to8_c2, vec_unalloc3to5_c2, vec_unalloc0to2_c2)
    alloc_lru_triad0_c2 <= vec_unvuad_dp_alloc_c2[2..0]
    alloc_lru_triad1_c2 <= vec_unvuad_dp_alloc_c2[5..3]
    alloc_lru_triad2_c2 <= vec_unvuad_dp_alloc_c2[8..6]
    alloc_lru_triad3_c2 <= vec_unvuad_dp_alloc_c2[11..9]
    pick_triad0 <= reduce_or(lru_way_sel_c3_1[2..0])
    pick_triad1 <= reduce_or(lru_way_sel_c3_1[5..3])
    pick_triad2 <= reduce_or(lru_way_sel_c3_1[8..6])
    pick_triad3 <= reduce_or(lru_way_sel_c3_1[11..9])
    reset_flop_si <= lit(0, width: 1)
    ff_evict_c3_1_si <= lit(0, width: 1)
    ff_evict_c3_2_si <= lit(0, width: 1)
    ff_tagdp_par_err_c3_si <= lit(0, width: 1)
    ff_tagdp_par_err_c3_2_si <= lit(0, width: 1)
    ff_tagdp_mbctl_par_err_c3_si <= lit(0, width: 1)
    ff_tagdp_tagctl_par_err_c3_si <= lit(0, width: 1)
    ff_tagdp_arbctl_par_err_c3_si <= lit(0, width: 1)
    ff_tagdp_par_err_c4_si <= lit(0, width: 1)
    ff_tagdp_par_err_c5_si <= lit(0, width: 1)
    ff_tag_error_c6_si <= lit(0, width: 1)
    ff_tag_error_c7_si <= lit(0, width: 1)
    ff_tag_error_c8_si <= lit(0, width: 1)
    ff_l2_dir_map_on_d1_si <= lit(0, width: 1)
    diag_wr_way_c3 <= ff_diag_way_c3_q
    ff_diag_way_c3_si <= lit(0, width: 4)
    diag_wr_way_c4 <= ff_diag_way_c4_q
    ff_diag_way_c4_si <= lit(0, width: 4)
    lru_quad_muxsel_c3 <= ff_lru_quad_muxsel_c2_q
    ff_lru_quad_muxsel_c2_si <= lit(0, width: 4)
    bist_way_c1 <= ff_bist_way_c1_q
    ff_bist_way_c1_si <= lit(0, width: 4)
    bist_way_c2 <= ff_bist_way_c2_q
    ff_bist_way_c2_si <= lit(0, width: 4)
    ff_bist_enable_c1_si <= lit(0, width: 1)
    ff_bist_enable_c2_si <= lit(0, width: 1)
    enc_lower_tag_way_c2 <= mux_way_low_dout
    mux_way_low_in0 <= bist_way_c2[1..0]
    mux_way_low_in1 <= diag_wr_way_c4[1..0]
    mux_way_low_in2 <= arbctl_tecc_way_c2[1..0]
    mux_way_low_in3 <= arbdp_diag_wr_way_c2[1..0]
    enc_high_tag_way_c2 <= mux_way_high_dout
    mux_way_high_in0 <= bist_way_c2[3..2]
    mux_way_high_in1 <= diag_wr_way_c4[3..2]
    mux_way_high_in2 <= arbctl_tecc_way_c2[3..2]
    mux_way_high_in3 <= arbdp_diag_wr_way_c2[3..2]
    ff_use_dec_sel_c3_si <= lit(0, width: 1)
    tag_triad0_muxsel_c2 <= mux_tag_triad0_muxsel_c2_dout
    mux_tag_triad0_muxsel_c2_sel1 <= (~use_dec_sel_c2)
    tag_triad0_muxsel_c3 <= ff_tag_triad0_muxsel_c2_q
    ff_tag_triad0_muxsel_c2_si <= lit(0, width: 3)
    tag_triad1_muxsel_c2 <= mux_tag_triad1_muxsel_c2_dout
    mux_tag_triad1_muxsel_c2_sel1 <= (~use_dec_sel_c2)
    tag_triad1_muxsel_c3 <= ff_tag_triad1_muxsel_c2_q
    ff_tag_triad1_muxsel_c2_si <= lit(0, width: 3)
    tag_triad2_muxsel_c2 <= mux_tag_triad2_muxsel_c2_dout
    mux_tag_triad2_muxsel_c2_sel1 <= (~use_dec_sel_c2)
    tag_triad2_muxsel_c3 <= ff_tag_triad2_muxsel_c2_q
    ff_tag_triad2_muxsel_c2_si <= lit(0, width: 3)
    tag_triad3_muxsel_c2 <= mux_tag_triad3_muxsel_c2_dout
    mux_tag_triad3_muxsel_c2_sel1 <= (~use_dec_sel_c2)
    tag_triad3_muxsel_c3 <= ff_tag_triad3_muxsel_c2_q
    ff_tag_triad3_muxsel_c2_si <= lit(0, width: 3)
    dir_quad_way_c3 <= ff_dir_quad_way_c3_q
    ff_dir_quad_way_c3_si <= lit(0, width: 4)
    lru_state_p <= mux_lru_st_dout
    mux_lru_st_in0 <= lit(1, width: 4)
    lru_state <= ff_lru_state_q
    ff_lru_state_si <= lit(0, width: 4)
    lru_state_triad0_p <= mux_lru_st_triad0_dout
    mux_lru_st_triad0_in0 <= lit(1, width: 3)
    lru_state_triad0 <= ff_lru_state_triad0_q
    ff_lru_state_triad0_si <= lit(0, width: 3)
    lru_state_triad1_p <= mux_lru_st_triad1_dout
    mux_lru_st_triad1_in0 <= lit(1, width: 3)
    lru_state_triad1 <= ff_lru_state_triad1_q
    ff_lru_state_triad1_si <= lit(0, width: 3)
    lru_state_triad2_p <= mux_lru_st_triad2_dout
    mux_lru_st_triad2_in0 <= lit(1, width: 3)
    lru_state_triad2 <= ff_lru_state_triad2_q
    ff_lru_state_triad2_si <= lit(0, width: 3)
    lru_state_triad3_p <= mux_lru_st_triad3_dout
    mux_lru_st_triad3_in0 <= lit(1, width: 3)
    lru_state_triad3 <= ff_lru_state_triad3_q
    ff_lru_state_triad3_si <= lit(0, width: 3)
    spec_alloc_c3 <= ff_spec_alloc_c3_q
    ff_spec_alloc_c3_si <= lit(0, width: 12)
    lru_triad0_tagsel_c2 <= mux_used_lru_triad0_dout
    mux_used_lru_triad0_sel1 <= (~sel_unvuad_dp_used_c2)
    lru_triad1_tagsel_c2 <= mux_used_lru_triad1_dout
    mux_used_lru_triad1_sel1 <= (~sel_unvuad_dp_used_c2)
    lru_triad2_tagsel_c2 <= mux_used_lru_triad2_dout
    mux_used_lru_triad2_sel1 <= (~sel_unvuad_dp_used_c2)
    lru_triad3_tagsel_c2 <= mux_used_lru_triad3_dout
    mux_used_lru_triad3_sel1 <= (~sel_unvuad_dp_used_c2)
    lru_quad_sel_c2 <= mux_used_lru_quad_dout
    mux_used_lru_quad_sel1 <= (~sel_unvuad_dp_used_c2)
    evict_way_sel_c2 <= mux_evict_way_sel_c2_dout
    mux_evict_way_sel_c2_sel1 <= (~l2_dir_map_on_d1)
    lru_way_sel_c3 <= ff_lru_way_c3_q
    ff_lru_way_c3_si <= lit(0, width: 12)
    lru_way_sel_c3_1 <= ff_lru_way_c3_1_q
    ff_lru_way_c3_1_si <= lit(0, width: 12)
    valid_c3 <= ff_valid_c3_q
    ff_valid_c3_si <= lit(0, width: 12)
    dec_lower_tag_way_c2_0_0 <= (enc_lower_tag_way_c2 == lit(0, width: 2))
    dec_lower_tag_way_c2_1_1 <= (enc_lower_tag_way_c2 == lit(1, width: 2))
    dec_lower_tag_way_c2_2_2 <= (enc_lower_tag_way_c2 == lit(2, width: 2))
    dec_lower_tag_way_c2_3_3 <= (enc_lower_tag_way_c2 == lit(3, width: 2))
    dec_lower_tag_way_c2 <= cat(
      dec_lower_tag_way_c2_3_3, dec_lower_tag_way_c2_2_2, dec_lower_tag_way_c2_1_1,
      dec_lower_tag_way_c2_0_0
    )
    dec_high_tag_way_c2_0_0 <= (enc_high_tag_way_c2 == lit(0, width: 2))
    dec_high_tag_way_c2_1_1 <= (enc_high_tag_way_c2 == lit(1, width: 2))
    dec_high_tag_way_c2_2_2 <= (enc_high_tag_way_c2 == lit(2, width: 2))
    dec_high_tag_way_c2_3_3 <= (enc_high_tag_way_c2 == lit(3, width: 2))
    dec_high_tag_way_c2 <= cat(
      dec_high_tag_way_c2_3_3, dec_high_tag_way_c2_2_2, dec_high_tag_way_c2_1_1,
      dec_high_tag_way_c2_0_0
    )
    dir_triad0_way_c2_0_0 <= (dec_high_tag_way_c2_0_0 & dec_lower_tag_way_c2_0_0)
    dir_triad0_way_c2_1_1 <= (dec_high_tag_way_c2_0_0 & dec_lower_tag_way_c2_1_1)
    dir_triad0_way_c2_2_2 <= (dec_high_tag_way_c2_0_0 & dec_lower_tag_way_c2_2_2)
    dir_triad0_way_c2 <= cat(dir_triad0_way_c2_2_2, dir_triad0_way_c2_1_1, dir_triad0_way_c2_0_0)
    dir_quad_way_c2_0_0 <= reduce_or(dir_triad0_way_c2)
    dir_quad_way_c2_1_1 <= reduce_or(dir_triad1_way_c2)
    dir_quad_way_c2_2_2 <= reduce_or(dir_triad2_way_c2)
    dir_quad_way_c2_3_3 <= reduce_or(dir_triad3_way_c2)
    dir_quad_way_c2 <= cat(dir_quad_way_c2_3_3, dir_quad_way_c2_2_2, dir_quad_way_c2_1_1, dir_quad_way_c2_0_0)
    muxsel_triad0_way_c2_1_0 <= cat(dir_triad0_way_c2_1_1, dir_triad0_way_c2_0_0)
    muxsel_triad0_way_c2_2_2 <= (~(dir_triad0_way_c2_1_1 | dir_triad0_way_c2_0_0))
    muxsel_triad0_way_c2 <= cat(muxsel_triad0_way_c2_2_2, muxsel_triad0_way_c2_1_0)
    dir_triad1_way_c2_0_0 <= (dec_high_tag_way_c2_0_0 & dec_lower_tag_way_c2_3_3)
    dir_triad1_way_c2_1_1 <= ((dec_high_tag_way_c2_1_1 | dec_high_tag_way_c2_3_3) & dec_lower_tag_way_c2_0_0)
    dir_triad1_way_c2_2_2 <= ((dec_high_tag_way_c2_1_1 | dec_high_tag_way_c2_3_3) & dec_lower_tag_way_c2_1_1)
    dir_triad1_way_c2 <= cat(dir_triad1_way_c2_2_2, dir_triad1_way_c2_1_1, dir_triad1_way_c2_0_0)
    muxsel_triad1_way_c2_1_0 <= cat(dir_triad1_way_c2_1_1, dir_triad1_way_c2_0_0)
    muxsel_triad1_way_c2_2_2 <= (~(dir_triad1_way_c2_1_1 | dir_triad1_way_c2_0_0))
    muxsel_triad1_way_c2 <= cat(muxsel_triad1_way_c2_2_2, muxsel_triad1_way_c2_1_0)
    dir_triad2_way_c2_0_0 <= ((dec_high_tag_way_c2_1_1 | dec_high_tag_way_c2_3_3) & dec_lower_tag_way_c2_2_2)
    dir_triad2_way_c2_1_1 <= ((dec_high_tag_way_c2_1_1 | dec_high_tag_way_c2_3_3) & dec_lower_tag_way_c2_3_3)
    dir_triad2_way_c2_2_2 <= (dec_high_tag_way_c2_2_2 & dec_lower_tag_way_c2_0_0)
    dir_triad2_way_c2 <= cat(dir_triad2_way_c2_2_2, dir_triad2_way_c2_1_1, dir_triad2_way_c2_0_0)
    muxsel_triad2_way_c2_1_0 <= cat(dir_triad2_way_c2_1_1, dir_triad2_way_c2_0_0)
    muxsel_triad2_way_c2_2_2 <= (~(dir_triad2_way_c2_1_1 | dir_triad2_way_c2_0_0))
    muxsel_triad2_way_c2 <= cat(muxsel_triad2_way_c2_2_2, muxsel_triad2_way_c2_1_0)
    dir_triad3_way_c2_0_0 <= (dec_high_tag_way_c2_2_2 & dec_lower_tag_way_c2_1_1)
    dir_triad3_way_c2_1_1 <= (dec_high_tag_way_c2_2_2 & dec_lower_tag_way_c2_2_2)
    dir_triad3_way_c2_2_2 <= (dec_high_tag_way_c2_2_2 & dec_lower_tag_way_c2_3_3)
    dir_triad3_way_c2 <= cat(dir_triad3_way_c2_2_2, dir_triad3_way_c2_1_1, dir_triad3_way_c2_0_0)
    muxsel_triad3_way_c2_1_0 <= cat(dir_triad3_way_c2_1_1, dir_triad3_way_c2_0_0)
    muxsel_triad3_way_c2_2_2 <= (~(dir_triad3_way_c2_1_1 | dir_triad3_way_c2_0_0))
    muxsel_triad3_way_c2 <= cat(muxsel_triad3_way_c2_2_2, muxsel_triad3_way_c2_1_0)
    triad0_muxsel_c3_0_0 <= (tag_triad0_muxsel_c3[0] | rst_tri_en)
    triad0_muxsel_c3_2_1 <= (tag_triad0_muxsel_c3[2..1] & (~rst_tri_en.replicate(2)))
    triad0_muxsel_c3 <= cat(triad0_muxsel_c3_2_1, triad0_muxsel_c3_0_0)
    triad1_muxsel_c3_0_0 <= (tag_triad1_muxsel_c3[0] | rst_tri_en)
    triad1_muxsel_c3_2_1 <= (tag_triad1_muxsel_c3[2..1] & (~rst_tri_en.replicate(2)))
    triad1_muxsel_c3 <= cat(triad1_muxsel_c3_2_1, triad1_muxsel_c3_0_0)
    triad2_muxsel_c3_0_0 <= (tag_triad2_muxsel_c3[0] | rst_tri_en)
    triad2_muxsel_c3_2_1 <= (tag_triad2_muxsel_c3[2..1] & (~rst_tri_en.replicate(2)))
    triad2_muxsel_c3 <= cat(triad2_muxsel_c3_2_1, triad2_muxsel_c3_0_0)
    triad3_muxsel_c3_0_0 <= (tag_triad3_muxsel_c3[0] | rst_tri_en)
    triad3_muxsel_c3_2_1 <= (tag_triad3_muxsel_c3[2..1] & (~rst_tri_en.replicate(2)))
    triad3_muxsel_c3 <= cat(triad3_muxsel_c3_2_1, triad3_muxsel_c3_0_0)
    tag_quad_muxsel_c3_0_0 <= (((dir_quad_way_c3[0] & use_dec_sel_c3) | ((~use_dec_sel_c3) & lru_quad_muxsel_c3[0])) & (~rst_tri_en))
    tag_quad_muxsel_c3_1_1 <= (((dir_quad_way_c3[1] & use_dec_sel_c3) | ((~use_dec_sel_c3) & lru_quad_muxsel_c3[1])) & (~rst_tri_en))
    tag_quad_muxsel_c3_2_2 <= (((dir_quad_way_c3[2] & use_dec_sel_c3) | ((~use_dec_sel_c3) & lru_quad_muxsel_c3[2])) & (~rst_tri_en))
    tag_quad_muxsel_c3_3_3 <= (((dir_quad_way_c3[3] & use_dec_sel_c3) | ((~use_dec_sel_c3) & lru_quad_muxsel_c3[3])) | rst_tri_en)
    tag_quad_muxsel_c3 <= cat(
      tag_quad_muxsel_c3_3_3, tag_quad_muxsel_c3_2_2, tag_quad_muxsel_c3_1_1, tag_quad_muxsel_c3_0_0
    )
    _used_triad0_tagsel_c2_0_0_1 = (lru_state_triad0[0] | (lru_state_triad0[1] & (~(used_lru_triad0_c2[1] | used_lru_triad0_c2[2]))))
    used_triad0_tagsel_c2_0_0 <= (used_lru_triad0_c2[0] & (_used_triad0_tagsel_c2_0_0_1 | (lru_state_triad0[2] & (~used_lru_triad0_c2[2]))))
    _used_triad0_tagsel_c2_1_1_2 = (lru_state_triad0[1] | (lru_state_triad0[2] & (~(used_lru_triad0_c2[2] | used_lru_triad0_c2[0]))))
    used_triad0_tagsel_c2_1_1 <= (used_lru_triad0_c2[1] & (_used_triad0_tagsel_c2_1_1_2 | (lru_state_triad0[0] & (~used_lru_triad0_c2[0]))))
    _used_triad0_tagsel_c2_2_2_3 = (lru_state_triad0[2] | (lru_state_triad0[0] & (~(used_lru_triad0_c2[0] | used_lru_triad0_c2[1]))))
    used_triad0_tagsel_c2_2_2 <= (used_lru_triad0_c2[2] & (_used_triad0_tagsel_c2_2_2_3 | (lru_state_triad0[1] & (~used_lru_triad0_c2[1]))))
    used_triad0_tagsel_c2 <= cat(used_triad0_tagsel_c2_2_2, used_triad0_tagsel_c2_1_1, used_triad0_tagsel_c2_0_0)
    _alloc_triad0_tagsel_c2_0_0_4 = (lru_state_triad0[0] | (lru_state_triad0[1] & (~(alloc_lru_triad0_c2[1] | alloc_lru_triad0_c2[2]))))
    alloc_triad0_tagsel_c2_0_0 <= (alloc_lru_triad0_c2[0] & (_alloc_triad0_tagsel_c2_0_0_4 | (lru_state_triad0[2] & (~alloc_lru_triad0_c2[2]))))
    _alloc_triad0_tagsel_c2_1_1_5 = (lru_state_triad0[1] | (lru_state_triad0[2] & (~(alloc_lru_triad0_c2[2] | alloc_lru_triad0_c2[0]))))
    alloc_triad0_tagsel_c2_1_1 <= (alloc_lru_triad0_c2[1] & (_alloc_triad0_tagsel_c2_1_1_5 | (lru_state_triad0[0] & (~alloc_lru_triad0_c2[0]))))
    _alloc_triad0_tagsel_c2_2_2_6 = (lru_state_triad0[2] | (lru_state_triad0[0] & (~(alloc_lru_triad0_c2[0] | alloc_lru_triad0_c2[1]))))
    alloc_triad0_tagsel_c2_2_2 <= (alloc_lru_triad0_c2[2] & (_alloc_triad0_tagsel_c2_2_2_6 | (lru_state_triad0[1] & (~alloc_lru_triad0_c2[1]))))
    alloc_triad0_tagsel_c2 <= cat(alloc_triad0_tagsel_c2_2_2, alloc_triad0_tagsel_c2_1_1, alloc_triad0_tagsel_c2_0_0)
    lru_triad0_muxsel_c2_1_0 <= lru_triad0_tagsel_c2[1..0]
    lru_triad0_muxsel_c2_2_2 <= (~(lru_triad0_tagsel_c2[1] | lru_triad0_tagsel_c2[0]))
    lru_triad0_muxsel_c2 <= cat(lru_triad0_muxsel_c2_2_2, lru_triad0_muxsel_c2_1_0)
    _used_triad1_tagsel_c2_0_0_7 = (lru_state_triad1[0] | (lru_state_triad1[1] & (~(used_lru_triad1_c2[1] | used_lru_triad1_c2[2]))))
    used_triad1_tagsel_c2_0_0 <= (used_lru_triad1_c2[0] & (_used_triad1_tagsel_c2_0_0_7 | (lru_state_triad1[2] & (~used_lru_triad1_c2[2]))))
    _used_triad1_tagsel_c2_1_1_8 = (lru_state_triad1[1] | (lru_state_triad1[2] & (~(used_lru_triad1_c2[2] | used_lru_triad1_c2[0]))))
    used_triad1_tagsel_c2_1_1 <= (used_lru_triad1_c2[1] & (_used_triad1_tagsel_c2_1_1_8 | (lru_state_triad1[0] & (~used_lru_triad1_c2[0]))))
    _used_triad1_tagsel_c2_2_2_9 = (lru_state_triad1[2] | (lru_state_triad1[0] & (~(used_lru_triad1_c2[0] | used_lru_triad1_c2[1]))))
    used_triad1_tagsel_c2_2_2 <= (used_lru_triad1_c2[2] & (_used_triad1_tagsel_c2_2_2_9 | (lru_state_triad1[1] & (~used_lru_triad1_c2[1]))))
    used_triad1_tagsel_c2 <= cat(used_triad1_tagsel_c2_2_2, used_triad1_tagsel_c2_1_1, used_triad1_tagsel_c2_0_0)
    _alloc_triad1_tagsel_c2_0_0_10 = (lru_state_triad1[0] | (lru_state_triad1[1] & (~(alloc_lru_triad1_c2[1] | alloc_lru_triad1_c2[2]))))
    alloc_triad1_tagsel_c2_0_0 <= (alloc_lru_triad1_c2[0] & (_alloc_triad1_tagsel_c2_0_0_10 | (lru_state_triad1[2] & (~alloc_lru_triad1_c2[2]))))
    _alloc_triad1_tagsel_c2_1_1_11 = (lru_state_triad1[1] | (lru_state_triad1[2] & (~(alloc_lru_triad1_c2[2] | alloc_lru_triad1_c2[0]))))
    alloc_triad1_tagsel_c2_1_1 <= (alloc_lru_triad1_c2[1] & (_alloc_triad1_tagsel_c2_1_1_11 | (lru_state_triad1[0] & (~alloc_lru_triad1_c2[0]))))
    _alloc_triad1_tagsel_c2_2_2_12 = (lru_state_triad1[2] | (lru_state_triad1[0] & (~(alloc_lru_triad1_c2[0] | alloc_lru_triad1_c2[1]))))
    alloc_triad1_tagsel_c2_2_2 <= (alloc_lru_triad1_c2[2] & (_alloc_triad1_tagsel_c2_2_2_12 | (lru_state_triad1[1] & (~alloc_lru_triad1_c2[1]))))
    alloc_triad1_tagsel_c2 <= cat(alloc_triad1_tagsel_c2_2_2, alloc_triad1_tagsel_c2_1_1, alloc_triad1_tagsel_c2_0_0)
    lru_triad1_muxsel_c2_1_0 <= lru_triad1_tagsel_c2[1..0]
    lru_triad1_muxsel_c2_2_2 <= (~(lru_triad1_tagsel_c2[1] | lru_triad1_tagsel_c2[0]))
    lru_triad1_muxsel_c2 <= cat(lru_triad1_muxsel_c2_2_2, lru_triad1_muxsel_c2_1_0)
    _used_triad2_tagsel_c2_0_0_13 = (lru_state_triad2[0] | (lru_state_triad2[1] & (~(used_lru_triad2_c2[1] | used_lru_triad2_c2[2]))))
    used_triad2_tagsel_c2_0_0 <= (used_lru_triad2_c2[0] & (_used_triad2_tagsel_c2_0_0_13 | (lru_state_triad2[2] & (~used_lru_triad2_c2[2]))))
    _used_triad2_tagsel_c2_1_1_14 = (lru_state_triad2[1] | (lru_state_triad2[2] & (~(used_lru_triad2_c2[2] | used_lru_triad2_c2[0]))))
    used_triad2_tagsel_c2_1_1 <= (used_lru_triad2_c2[1] & (_used_triad2_tagsel_c2_1_1_14 | (lru_state_triad2[0] & (~used_lru_triad2_c2[0]))))
    _used_triad2_tagsel_c2_2_2_15 = (lru_state_triad2[2] | (lru_state_triad2[0] & (~(used_lru_triad2_c2[0] | used_lru_triad2_c2[1]))))
    used_triad2_tagsel_c2_2_2 <= (used_lru_triad2_c2[2] & (_used_triad2_tagsel_c2_2_2_15 | (lru_state_triad2[1] & (~used_lru_triad2_c2[1]))))
    used_triad2_tagsel_c2 <= cat(used_triad2_tagsel_c2_2_2, used_triad2_tagsel_c2_1_1, used_triad2_tagsel_c2_0_0)
    _alloc_triad2_tagsel_c2_0_0_16 = (lru_state_triad2[0] | (lru_state_triad2[1] & (~(alloc_lru_triad2_c2[1] | alloc_lru_triad2_c2[2]))))
    alloc_triad2_tagsel_c2_0_0 <= (alloc_lru_triad2_c2[0] & (_alloc_triad2_tagsel_c2_0_0_16 | (lru_state_triad2[2] & (~alloc_lru_triad2_c2[2]))))
    _alloc_triad2_tagsel_c2_1_1_17 = (lru_state_triad2[1] | (lru_state_triad2[2] & (~(alloc_lru_triad2_c2[2] | alloc_lru_triad2_c2[0]))))
    alloc_triad2_tagsel_c2_1_1 <= (alloc_lru_triad2_c2[1] & (_alloc_triad2_tagsel_c2_1_1_17 | (lru_state_triad2[0] & (~alloc_lru_triad2_c2[0]))))
    _alloc_triad2_tagsel_c2_2_2_18 = (lru_state_triad2[2] | (lru_state_triad2[0] & (~(alloc_lru_triad2_c2[0] | alloc_lru_triad2_c2[1]))))
    alloc_triad2_tagsel_c2_2_2 <= (alloc_lru_triad2_c2[2] & (_alloc_triad2_tagsel_c2_2_2_18 | (lru_state_triad2[1] & (~alloc_lru_triad2_c2[1]))))
    alloc_triad2_tagsel_c2 <= cat(alloc_triad2_tagsel_c2_2_2, alloc_triad2_tagsel_c2_1_1, alloc_triad2_tagsel_c2_0_0)
    lru_triad2_muxsel_c2_1_0 <= lru_triad2_tagsel_c2[1..0]
    lru_triad2_muxsel_c2_2_2 <= (~(lru_triad2_tagsel_c2[1] | lru_triad2_tagsel_c2[0]))
    lru_triad2_muxsel_c2 <= cat(lru_triad2_muxsel_c2_2_2, lru_triad2_muxsel_c2_1_0)
    _used_triad3_tagsel_c2_0_0_19 = (lru_state_triad3[0] | (lru_state_triad3[1] & (~(used_lru_triad3_c2[1] | used_lru_triad3_c2[2]))))
    used_triad3_tagsel_c2_0_0 <= (used_lru_triad3_c2[0] & (_used_triad3_tagsel_c2_0_0_19 | (lru_state_triad3[2] & (~used_lru_triad3_c2[2]))))
    _used_triad3_tagsel_c2_1_1_20 = (lru_state_triad3[1] | (lru_state_triad3[2] & (~(used_lru_triad3_c2[2] | used_lru_triad3_c2[0]))))
    used_triad3_tagsel_c2_1_1 <= (used_lru_triad3_c2[1] & (_used_triad3_tagsel_c2_1_1_20 | (lru_state_triad3[0] & (~used_lru_triad3_c2[0]))))
    _used_triad3_tagsel_c2_2_2_21 = (lru_state_triad3[2] | (lru_state_triad3[0] & (~(used_lru_triad3_c2[0] | used_lru_triad3_c2[1]))))
    used_triad3_tagsel_c2_2_2 <= (used_lru_triad3_c2[2] & (_used_triad3_tagsel_c2_2_2_21 | (lru_state_triad3[1] & (~used_lru_triad3_c2[1]))))
    used_triad3_tagsel_c2 <= cat(used_triad3_tagsel_c2_2_2, used_triad3_tagsel_c2_1_1, used_triad3_tagsel_c2_0_0)
    _alloc_triad3_tagsel_c2_0_0_22 = (lru_state_triad3[0] | (lru_state_triad3[1] & (~(alloc_lru_triad3_c2[1] | alloc_lru_triad3_c2[2]))))
    alloc_triad3_tagsel_c2_0_0 <= (alloc_lru_triad3_c2[0] & (_alloc_triad3_tagsel_c2_0_0_22 | (lru_state_triad3[2] & (~alloc_lru_triad3_c2[2]))))
    _alloc_triad3_tagsel_c2_1_1_23 = (lru_state_triad3[1] | (lru_state_triad3[2] & (~(alloc_lru_triad3_c2[2] | alloc_lru_triad3_c2[0]))))
    alloc_triad3_tagsel_c2_1_1 <= (alloc_lru_triad3_c2[1] & (_alloc_triad3_tagsel_c2_1_1_23 | (lru_state_triad3[0] & (~alloc_lru_triad3_c2[0]))))
    _alloc_triad3_tagsel_c2_2_2_24 = (lru_state_triad3[2] | (lru_state_triad3[0] & (~(alloc_lru_triad3_c2[0] | alloc_lru_triad3_c2[1]))))
    alloc_triad3_tagsel_c2_2_2 <= (alloc_lru_triad3_c2[2] & (_alloc_triad3_tagsel_c2_2_2_24 | (lru_state_triad3[1] & (~alloc_lru_triad3_c2[1]))))
    alloc_triad3_tagsel_c2 <= cat(alloc_triad3_tagsel_c2_2_2, alloc_triad3_tagsel_c2_1_1, alloc_triad3_tagsel_c2_0_0)
    lru_triad3_muxsel_c2_1_0 <= lru_triad3_tagsel_c2[1..0]
    lru_triad3_muxsel_c2_2_2 <= (~(lru_triad3_tagsel_c2[1] | lru_triad3_tagsel_c2[0]))
    lru_triad3_muxsel_c2 <= cat(lru_triad3_muxsel_c2_2_2, lru_triad3_muxsel_c2_1_0)
    _used_quad_sel_c2_0_0_25 = (lru_state[0] | (lru_state[1] & (~((used_lru_quad_c2[1] | used_lru_quad_c2[2]) | used_lru_quad_c2[3]))))
    _used_quad_sel_c2_0_0_26 = ((_used_quad_sel_c2_0_0_25 | (lru_state[2] & (~(used_lru_quad_c2[2] | used_lru_quad_c2[3])))) | (lru_state[3] & (~used_lru_quad_c2[3])))
    used_quad_sel_c2_0_0 <= (used_lru_quad_c2[0] & _used_quad_sel_c2_0_0_26)
    _used_quad_sel_c2_1_1_27 = (lru_state[1] | (lru_state[2] & (~((used_lru_quad_c2[0] | used_lru_quad_c2[2]) | used_lru_quad_c2[3]))))
    _used_quad_sel_c2_1_1_28 = ((_used_quad_sel_c2_1_1_27 | (lru_state[3] & (~(used_lru_quad_c2[3] | used_lru_quad_c2[0])))) | (lru_state[0] & (~used_lru_quad_c2[0])))
    used_quad_sel_c2_1_1 <= (used_lru_quad_c2[1] & _used_quad_sel_c2_1_1_28)
    _used_quad_sel_c2_2_2_29 = (lru_state[2] | (lru_state[3] & (~((used_lru_quad_c2[0] | used_lru_quad_c2[1]) | used_lru_quad_c2[3]))))
    _used_quad_sel_c2_2_2_30 = ((_used_quad_sel_c2_2_2_29 | (lru_state[0] & (~(used_lru_quad_c2[0] | used_lru_quad_c2[1])))) | (lru_state[1] & (~used_lru_quad_c2[1])))
    used_quad_sel_c2_2_2 <= (used_lru_quad_c2[2] & _used_quad_sel_c2_2_2_30)
    _used_quad_sel_c2_3_3_31 = (lru_state[3] | (lru_state[0] & (~((used_lru_quad_c2[0] | used_lru_quad_c2[1]) | used_lru_quad_c2[2]))))
    _used_quad_sel_c2_3_3_32 = ((_used_quad_sel_c2_3_3_31 | (lru_state[1] & (~(used_lru_quad_c2[2] | used_lru_quad_c2[1])))) | (lru_state[2] & (~used_lru_quad_c2[2])))
    used_quad_sel_c2_3_3 <= (used_lru_quad_c2[3] & _used_quad_sel_c2_3_3_32)
    used_quad_sel_c2 <= cat(used_quad_sel_c2_3_3, used_quad_sel_c2_2_2, used_quad_sel_c2_1_1, used_quad_sel_c2_0_0)
    _alloc_quad_sel_c2_0_0_33 = (lru_state[0] | (lru_state[1] & (~((alloc_lru_quad_c2[1] | alloc_lru_quad_c2[2]) | alloc_lru_quad_c2[3]))))
    _alloc_quad_sel_c2_0_0_34 = ((_alloc_quad_sel_c2_0_0_33 | (lru_state[2] & (~(alloc_lru_quad_c2[2] | alloc_lru_quad_c2[3])))) | (lru_state[3] & (~alloc_lru_quad_c2[3])))
    alloc_quad_sel_c2_0_0 <= (alloc_lru_quad_c2[0] & _alloc_quad_sel_c2_0_0_34)
    _alloc_quad_sel_c2_1_1_35 = (lru_state[1] | (lru_state[2] & (~((alloc_lru_quad_c2[0] | alloc_lru_quad_c2[2]) | alloc_lru_quad_c2[3]))))
    _alloc_quad_sel_c2_1_1_36 = ((_alloc_quad_sel_c2_1_1_35 | (lru_state[3] & (~(alloc_lru_quad_c2[3] | alloc_lru_quad_c2[0])))) | (lru_state[0] & (~alloc_lru_quad_c2[0])))
    alloc_quad_sel_c2_1_1 <= (alloc_lru_quad_c2[1] & _alloc_quad_sel_c2_1_1_36)
    _alloc_quad_sel_c2_2_2_37 = (lru_state[2] | (lru_state[3] & (~((alloc_lru_quad_c2[0] | alloc_lru_quad_c2[1]) | alloc_lru_quad_c2[3]))))
    _alloc_quad_sel_c2_2_2_38 = ((_alloc_quad_sel_c2_2_2_37 | (lru_state[0] & (~(alloc_lru_quad_c2[0] | alloc_lru_quad_c2[1])))) | (lru_state[1] & (~alloc_lru_quad_c2[1])))
    alloc_quad_sel_c2_2_2 <= (alloc_lru_quad_c2[2] & _alloc_quad_sel_c2_2_2_38)
    _alloc_quad_sel_c2_3_3_39 = (lru_state[3] | (lru_state[0] & (~((alloc_lru_quad_c2[0] | alloc_lru_quad_c2[1]) | alloc_lru_quad_c2[2]))))
    _alloc_quad_sel_c2_3_3_40 = ((_alloc_quad_sel_c2_3_3_39 | (lru_state[1] & (~(alloc_lru_quad_c2[2] | alloc_lru_quad_c2[1])))) | (lru_state[2] & (~alloc_lru_quad_c2[2])))
    alloc_quad_sel_c2_3_3 <= (alloc_lru_quad_c2[3] & _alloc_quad_sel_c2_3_3_40)
    alloc_quad_sel_c2 <= cat(alloc_quad_sel_c2_3_3, alloc_quad_sel_c2_2_2, alloc_quad_sel_c2_1_1, alloc_quad_sel_c2_0_0)
    lru_quad_muxsel_c2_2_0 <= lru_quad_sel_c2[2..0]
    lru_quad_muxsel_c2_3_3 <= (~((lru_quad_sel_c2[2] | lru_quad_sel_c2[1]) | lru_quad_sel_c2[0]))
    lru_quad_muxsel_c2 <= cat(lru_quad_muxsel_c2_3_3, lru_quad_muxsel_c2_2_0)
    lru_way_sel_c2_2_0 <= (lru_triad0_tagsel_c2 & lru_quad_sel_c2[0].replicate(3))
    lru_way_sel_c2_5_3 <= (lru_triad1_tagsel_c2 & lru_quad_sel_c2[1].replicate(3))
    lru_way_sel_c2_8_6 <= (lru_triad2_tagsel_c2 & lru_quad_sel_c2[2].replicate(3))
    lru_way_sel_c2_11_9 <= (lru_triad3_tagsel_c2 & lru_quad_sel_c2[3].replicate(3))
    lru_way_sel_c2 <= cat(lru_way_sel_c2_11_9, lru_way_sel_c2_8_6, lru_way_sel_c2_5_3, lru_way_sel_c2_2_0)
    dec_lo_dir_way_c2_0_0 <= (arbdp_diag_wr_way_c2[1..0] == lit(0, width: 2))
    dec_lo_dir_way_c2_1_1 <= (arbdp_diag_wr_way_c2[1..0] == lit(1, width: 2))
    dec_lo_dir_way_c2_2_2 <= (arbdp_diag_wr_way_c2[1..0] == lit(2, width: 2))
    dec_lo_dir_way_c2_3_3 <= (arbdp_diag_wr_way_c2[1..0] == lit(3, width: 2))
    dec_lo_dir_way_c2 <= cat(dec_lo_dir_way_c2_3_3, dec_lo_dir_way_c2_2_2, dec_lo_dir_way_c2_1_1, dec_lo_dir_way_c2_0_0)
    dec_hi_dir_way_c2_0_0 <= (arbdp_diag_wr_way_c2[3..2] == lit(0, width: 2))
    dec_hi_dir_way_c2_1_1 <= (arbdp_diag_wr_way_c2[3..2] == lit(1, width: 2))
    dec_hi_dir_way_c2_2_2 <= (arbdp_diag_wr_way_c2[3..2] == lit(2, width: 2))
    dec_hi_dir_way_c2_3_3 <= (arbdp_diag_wr_way_c2[3..2] == lit(3, width: 2))
    dec_hi_dir_way_c2 <= cat(dec_hi_dir_way_c2_3_3, dec_hi_dir_way_c2_2_2, dec_hi_dir_way_c2_1_1, dec_hi_dir_way_c2_0_0)
    dec_dir_way_c2_0_0 <= (dec_hi_dir_way_c2_0_0 & dec_lo_dir_way_c2_0_0)
    dec_dir_way_c2_1_1 <= (dec_hi_dir_way_c2_0_0 & dec_lo_dir_way_c2_1_1)
    dec_dir_way_c2_2_2 <= (dec_hi_dir_way_c2_0_0 & dec_lo_dir_way_c2_2_2)
    dec_dir_way_c2_3_3 <= (dec_hi_dir_way_c2_0_0 & dec_lo_dir_way_c2_3_3)
    dec_dir_way_c2_4_4 <= ((dec_hi_dir_way_c2_1_1 | dec_hi_dir_way_c2_3_3) & dec_lo_dir_way_c2_0_0)
    dec_dir_way_c2_5_5 <= ((dec_hi_dir_way_c2_1_1 | dec_hi_dir_way_c2_3_3) & dec_lo_dir_way_c2_1_1)
    dec_dir_way_c2_6_6 <= ((dec_hi_dir_way_c2_1_1 | dec_hi_dir_way_c2_3_3) & dec_lo_dir_way_c2_2_2)
    dec_dir_way_c2_7_7 <= ((dec_hi_dir_way_c2_1_1 | dec_hi_dir_way_c2_3_3) & dec_lo_dir_way_c2_3_3)
    dec_dir_way_c2_8_8 <= (dec_hi_dir_way_c2_2_2 & dec_lo_dir_way_c2_0_0)
    dec_dir_way_c2_9_9 <= (dec_hi_dir_way_c2_2_2 & dec_lo_dir_way_c2_1_1)
    dec_dir_way_c2_10_10 <= (dec_hi_dir_way_c2_2_2 & dec_lo_dir_way_c2_2_2)
    dec_dir_way_c2_11_11 <= (dec_hi_dir_way_c2_2_2 & dec_lo_dir_way_c2_3_3)
    dec_dir_way_c2 <= cat(
      dec_dir_way_c2_11_11, dec_dir_way_c2_10_10, dec_dir_way_c2_9_9, dec_dir_way_c2_8_8,
      dec_dir_way_c2_7_7, dec_dir_way_c2_6_6, dec_dir_way_c2_5_5, dec_dir_way_c2_4_4,
      dec_dir_way_c2_3_3, dec_dir_way_c2_2_2, dec_dir_way_c2_1_1, dec_dir_way_c2_0_0
    )
    so <= lit(0, width: 1)
  end
end
