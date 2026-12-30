# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_vuaddp_ctl.v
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

# design/sys/iop/sctag/rtl/sctag_vuaddp_ctl.v:21 (fixed configuration)
class SctagVuaddpCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_vuaddp_ctl"
  end

  output :so
  output :vuad_sel_c2
  output :vuad_sel_c2_d1
  output :vuad_sel_c2orc3
  output :vuad_sel_c4
  output :vuad_sel_rd
  output :vuad_tagdp_sel_c2_d1
  output :st_to_data_array_c3
  output :wr64_inst_c3
  output :vuad_evict_c3
  output :alloc_set_cond_c3
  output :alloc_rst_cond_c3
  output :vuad_error_c8
  output :hit_wayvld_c3, width: 12
  output :fill_way_c3, width: 12
  output :lru_way_c3, width: 12
  output :bistordiag_wr_vd_c4
  output :bistordiag_wr_ua_c4
  output :sel_ua_wr_data_byp
  output :sel_vd_wr_data_byp
  output :sel_diag0_data_wr_c3
  output :sel_diag1_data_wr_c3
  output :vuad_array_wr_en0_c4
  output :vuad_array_wr_en1_c4
  output :vuad_idx_c4, width: 10
  input :rclk
  input :si
  input :se
  input :bist_vuad_idx_c3, width: 10
  input :vuad_idx_c3, width: 10
  input :bist_wr_vd_c3
  input :tagctl_hit_way_vld_c3, width: 12
  input :lru_way_sel_c3, width: 12
  input :tagctl_st_to_data_array_c3
  input :decdp_wr64_inst_c2
  input :evict_c3
  input :arbctl_acc_vd_c2
  input :arbctl_acc_ua_c2
  input :sehold
  input :idx_c1c2comp_c1
  input :idx_c1c3comp_c1
  input :idx_c1c4comp_c1
  input :idx_c1c5comp_c1
  input :decdp_inst_int_c1
  input :l2_bypass_mode_on
  input :arbctl_inst_diag_c1
  input :bist_vuad_wr_en
  input :arbctl_inst_vld_c2
  input :arbctl_inst_l2vuad_vld_c3
  input :decdp_st_inst_c3
  input :arbdp_inst_fb_c2
  input :parity_c4, width: 4
  input :arbdp_inst_way_c2, width: 4
  input :arbdp_vuadctl_pst_no_ctrue_c2
  input :decdp_cas1_inst_c2
  input :arbdp_pst_with_ctrue_c2
  input :decdp_cas2_inst_c2
  input :arbdp_inst_mb_c2
  input :vuadctl_no_bypass_px2

  wire :vuad_array_wr_en0_c3
  wire :vuad_array_wr_en0_c5
  wire :vuad_array_wr_en0_c6
  wire :vuad_array_wr_en1_c3
  wire :vuad_array_wr_en1_c5
  wire :vuad_array_wr_en1_c6
  wire :vuad_sel_wr
  wire :vuad_sel_c4orc5
  wire :inst_vld_c3
  wire :inst_vld_c4
  wire :inst_vld_c5
  wire :arbctl_inst_diag_c2
  wire :arbctl_inst_diag_c3
  wire :arbctl_inst_diag_c4
  wire :l2_bypass_mode_on_d1
  wire :wr_disable_c3
  wire :vuad_error_c4
  wire :vuad_error_c5
  wire :vuad_error_c6
  wire :vuad_error_c7
  wire :alloc_set_cond_c2
  wire :alloc_rst_cond_c2
  wire :fill_inst_vld_c2
  wire :dec_lo_fill_way_c2, width: 4
  wire :dec_hi_fill_way_c2, width: 4
  wire :fill_way_c2, width: 12
  wire :acc_vd_c3
  wire :acc_ua_c3
  wire :bistordiag_wr_vd_c3
  wire :bistordiag_wr_ua_c3
  wire :vuad_acc_idx_c3, width: 10
  wire :vuadctl_no_bypass_c1
  wire :inst_int_c2
  wire :inst_int_c3
  wire :inst_int_c4
  wire :inst_int_c5
  wire :vuad_sel_wr_d1
  wire :ff_vuadctl_no_bypass_c1_si
  wire :ff_vuad_sel_c2_d1_si
  wire :ff_vuad_sel_wr_d1_si
  wire :ff_vuad_tagdp_sel_c2_d1_si
  wire :ff_inst_int_c2_si
  wire :ff_inst_int_c3_si
  wire :ff_wr64_inst_c3_si
  wire :ff_arbctl_acc_vd_c3_si
  wire :ff_arbctl_acc_ua_c3_si
  wire :ff_inst_vld_c3_si
  wire :ff_inst_vld_c4_si
  wire :ff_inst_vld_c5_si
  wire :ff_arbctl_inst_diag_c2_si
  wire :ff_arbctl_inst_diag_c3_si
  wire :ff_arbctl_inst_diag_c4_si
  wire :mux_idx_c3_dout, width: 10
  wire :mux_idx_c3_sel1
  wire :ff_mux_idx_c4_q, width: 10
  wire :ff_mux_idx_c4_si, width: 10
  wire :ff_l2_bypass_mode_on_d1_si
  wire :ff_bistordiag_wr_vd_c4_si
  wire :ff_bistordiag_wr_ua_c4_si
  wire :ff_vuad_array_wr_en0_c4_si
  wire :ff_vuad_array_wr_en1_c4_si
  wire :ff_vuad_array_wr_en0_c5_si
  wire :ff_vuad_array_wr_en1_c5_si
  wire :ff_vuad_array_wr_en0_c6_si
  wire :ff_vuad_array_wr_en1_c6_si
  wire :ff_inst_int_c4_si
  wire :ff_inst_int_c5_si
  wire :ff_vuad_error_c5_si
  wire :ff_vuad_error_c6_si
  wire :ff_vuad_error_c7_si
  wire :ff_vuad_error_c8_si
  wire :ff_fill_way_c3_q, width: 12
  wire :ff_fill_way_c3_si, width: 12
  wire :ff_alloc_set_cond_c3_si
  wire :ff_alloc_rst_cond_c3_si
  wire :dec_lo_fill_way_c2_0_0
  wire :dec_lo_fill_way_c2_1_1
  wire :dec_lo_fill_way_c2_2_2
  wire :dec_lo_fill_way_c2_3_3
  wire :dec_hi_fill_way_c2_0_0
  wire :dec_hi_fill_way_c2_1_1
  wire :dec_hi_fill_way_c2_2_2
  wire :dec_hi_fill_way_c2_3_3
  wire :fill_way_c2_0_0
  wire :fill_way_c2_1_1
  wire :fill_way_c2_2_2
  wire :fill_way_c2_3_3
  wire :fill_way_c2_4_4
  wire :fill_way_c2_5_5
  wire :fill_way_c2_6_6
  wire :fill_way_c2_7_7
  wire :fill_way_c2_8_8
  wire :fill_way_c2_9_9
  wire :fill_way_c2_10_10
  wire :fill_way_c2_11_11

  instance :ff_vuadctl_no_bypass_c1, DffS0, SIZE: 1
  port :vuadctl_no_bypass_px2 => [:ff_vuadctl_no_bypass_c1, :din]
  port :rclk => [:ff_vuadctl_no_bypass_c1, :clk]
  port [:ff_vuadctl_no_bypass_c1, :q] => :vuadctl_no_bypass_c1
  port :se => [:ff_vuadctl_no_bypass_c1, :se]
  port :ff_vuadctl_no_bypass_c1_si => [:ff_vuadctl_no_bypass_c1, :si]

  instance :ff_vuad_sel_c2_d1, DffS0, SIZE: 1
  port :vuad_sel_c2 => [:ff_vuad_sel_c2_d1, :din]
  port :rclk => [:ff_vuad_sel_c2_d1, :clk]
  port [:ff_vuad_sel_c2_d1, :q] => :vuad_sel_c2_d1
  port :se => [:ff_vuad_sel_c2_d1, :se]
  port :ff_vuad_sel_c2_d1_si => [:ff_vuad_sel_c2_d1, :si]

  instance :ff_vuad_sel_wr_d1, DffS0, SIZE: 1
  port :vuad_sel_wr => [:ff_vuad_sel_wr_d1, :din]
  port :rclk => [:ff_vuad_sel_wr_d1, :clk]
  port [:ff_vuad_sel_wr_d1, :q] => :vuad_sel_wr_d1
  port :se => [:ff_vuad_sel_wr_d1, :se]
  port :ff_vuad_sel_wr_d1_si => [:ff_vuad_sel_wr_d1, :si]

  instance :ff_vuad_tagdp_sel_c2_d1, DffS0, SIZE: 1
  port :vuad_sel_c2 => [:ff_vuad_tagdp_sel_c2_d1, :din]
  port :rclk => [:ff_vuad_tagdp_sel_c2_d1, :clk]
  port [:ff_vuad_tagdp_sel_c2_d1, :q] => :vuad_tagdp_sel_c2_d1
  port :se => [:ff_vuad_tagdp_sel_c2_d1, :se]
  port :ff_vuad_tagdp_sel_c2_d1_si => [:ff_vuad_tagdp_sel_c2_d1, :si]

  instance :ff_inst_int_c2, DffS0, SIZE: 1
  port :decdp_inst_int_c1 => [:ff_inst_int_c2, :din]
  port :rclk => [:ff_inst_int_c2, :clk]
  port [:ff_inst_int_c2, :q] => :inst_int_c2
  port :se => [:ff_inst_int_c2, :se]
  port :ff_inst_int_c2_si => [:ff_inst_int_c2, :si]

  instance :ff_inst_int_c3, DffS0, SIZE: 1
  port :inst_int_c2 => [:ff_inst_int_c3, :din]
  port :rclk => [:ff_inst_int_c3, :clk]
  port [:ff_inst_int_c3, :q] => :inst_int_c3
  port :se => [:ff_inst_int_c3, :se]
  port :ff_inst_int_c3_si => [:ff_inst_int_c3, :si]

  instance :ff_wr64_inst_c3, DffS0, SIZE: 1
  port :decdp_wr64_inst_c2 => [:ff_wr64_inst_c3, :din]
  port :rclk => [:ff_wr64_inst_c3, :clk]
  port [:ff_wr64_inst_c3, :q] => :wr64_inst_c3
  port :se => [:ff_wr64_inst_c3, :se]
  port :ff_wr64_inst_c3_si => [:ff_wr64_inst_c3, :si]

  instance :ff_arbctl_acc_vd_c3, DffS0, SIZE: 1
  port :arbctl_acc_vd_c2 => [:ff_arbctl_acc_vd_c3, :din]
  port :rclk => [:ff_arbctl_acc_vd_c3, :clk]
  port [:ff_arbctl_acc_vd_c3, :q] => :acc_vd_c3
  port :se => [:ff_arbctl_acc_vd_c3, :se]
  port :ff_arbctl_acc_vd_c3_si => [:ff_arbctl_acc_vd_c3, :si]

  instance :ff_arbctl_acc_ua_c3, DffS0, SIZE: 1
  port :arbctl_acc_ua_c2 => [:ff_arbctl_acc_ua_c3, :din]
  port :rclk => [:ff_arbctl_acc_ua_c3, :clk]
  port [:ff_arbctl_acc_ua_c3, :q] => :acc_ua_c3
  port :se => [:ff_arbctl_acc_ua_c3, :se]
  port :ff_arbctl_acc_ua_c3_si => [:ff_arbctl_acc_ua_c3, :si]

  instance :ff_inst_vld_c3, DffS0, SIZE: 1
  port :arbctl_inst_vld_c2 => [:ff_inst_vld_c3, :din]
  port :rclk => [:ff_inst_vld_c3, :clk]
  port [:ff_inst_vld_c3, :q] => :inst_vld_c3
  port :se => [:ff_inst_vld_c3, :se]
  port :ff_inst_vld_c3_si => [:ff_inst_vld_c3, :si]

  instance :ff_inst_vld_c4, DffS0, SIZE: 1
  port :inst_vld_c3 => [:ff_inst_vld_c4, :din]
  port :rclk => [:ff_inst_vld_c4, :clk]
  port [:ff_inst_vld_c4, :q] => :inst_vld_c4
  port :se => [:ff_inst_vld_c4, :se]
  port :ff_inst_vld_c4_si => [:ff_inst_vld_c4, :si]

  instance :ff_inst_vld_c5, DffS0, SIZE: 1
  port :inst_vld_c4 => [:ff_inst_vld_c5, :din]
  port :rclk => [:ff_inst_vld_c5, :clk]
  port [:ff_inst_vld_c5, :q] => :inst_vld_c5
  port :se => [:ff_inst_vld_c5, :se]
  port :ff_inst_vld_c5_si => [:ff_inst_vld_c5, :si]

  instance :ff_arbctl_inst_diag_c2, DffS0, SIZE: 1
  port :arbctl_inst_diag_c1 => [:ff_arbctl_inst_diag_c2, :din]
  port :rclk => [:ff_arbctl_inst_diag_c2, :clk]
  port [:ff_arbctl_inst_diag_c2, :q] => :arbctl_inst_diag_c2
  port :se => [:ff_arbctl_inst_diag_c2, :se]
  port :ff_arbctl_inst_diag_c2_si => [:ff_arbctl_inst_diag_c2, :si]

  instance :ff_arbctl_inst_diag_c3, DffS0, SIZE: 1
  port :arbctl_inst_diag_c2 => [:ff_arbctl_inst_diag_c3, :din]
  port :rclk => [:ff_arbctl_inst_diag_c3, :clk]
  port [:ff_arbctl_inst_diag_c3, :q] => :arbctl_inst_diag_c3
  port :se => [:ff_arbctl_inst_diag_c3, :se]
  port :ff_arbctl_inst_diag_c3_si => [:ff_arbctl_inst_diag_c3, :si]

  instance :ff_arbctl_inst_diag_c4, DffS0, SIZE: 1
  port :arbctl_inst_diag_c3 => [:ff_arbctl_inst_diag_c4, :din]
  port :rclk => [:ff_arbctl_inst_diag_c4, :clk]
  port [:ff_arbctl_inst_diag_c4, :q] => :arbctl_inst_diag_c4
  port :se => [:ff_arbctl_inst_diag_c4, :se]
  port :ff_arbctl_inst_diag_c4_si => [:ff_arbctl_inst_diag_c4, :si]

  instance :mux_idx_c3, Mux2ds84, SIZE: 10
  port [:mux_idx_c3, :dout] => :mux_idx_c3_dout
  port :bist_vuad_idx_c3 => [:mux_idx_c3, :in0]
  port :vuad_idx_c3 => [:mux_idx_c3, :in1]
  port :bist_vuad_wr_en => [:mux_idx_c3, :sel0]
  port :mux_idx_c3_sel1 => [:mux_idx_c3, :sel1]

  instance :ff_mux_idx_c4, DffS80, SIZE: 10
  port :vuad_acc_idx_c3 => [:ff_mux_idx_c4, :din]
  port :rclk => [:ff_mux_idx_c4, :clk]
  port [:ff_mux_idx_c4, :q] => :ff_mux_idx_c4_q
  port :se => [:ff_mux_idx_c4, :se]
  port :ff_mux_idx_c4_si => [:ff_mux_idx_c4, :si]

  instance :ff_l2_bypass_mode_on_d1, DffS0, SIZE: 1
  port :l2_bypass_mode_on => [:ff_l2_bypass_mode_on_d1, :din]
  port :rclk => [:ff_l2_bypass_mode_on_d1, :clk]
  port [:ff_l2_bypass_mode_on_d1, :q] => :l2_bypass_mode_on_d1
  port :se => [:ff_l2_bypass_mode_on_d1, :se]
  port :ff_l2_bypass_mode_on_d1_si => [:ff_l2_bypass_mode_on_d1, :si]

  instance :ff_bistordiag_wr_vd_c4, DffS0, SIZE: 1
  port :bistordiag_wr_vd_c3 => [:ff_bistordiag_wr_vd_c4, :din]
  port :rclk => [:ff_bistordiag_wr_vd_c4, :clk]
  port [:ff_bistordiag_wr_vd_c4, :q] => :bistordiag_wr_vd_c4
  port :se => [:ff_bistordiag_wr_vd_c4, :se]
  port :ff_bistordiag_wr_vd_c4_si => [:ff_bistordiag_wr_vd_c4, :si]

  instance :ff_bistordiag_wr_ua_c4, DffS0, SIZE: 1
  port :bistordiag_wr_ua_c3 => [:ff_bistordiag_wr_ua_c4, :din]
  port :rclk => [:ff_bistordiag_wr_ua_c4, :clk]
  port [:ff_bistordiag_wr_ua_c4, :q] => :bistordiag_wr_ua_c4
  port :se => [:ff_bistordiag_wr_ua_c4, :se]
  port :ff_bistordiag_wr_ua_c4_si => [:ff_bistordiag_wr_ua_c4, :si]

  instance :ff_vuad_array_wr_en0_c4, DffS0, SIZE: 1
  port :vuad_array_wr_en0_c3 => [:ff_vuad_array_wr_en0_c4, :din]
  port :rclk => [:ff_vuad_array_wr_en0_c4, :clk]
  port [:ff_vuad_array_wr_en0_c4, :q] => :vuad_array_wr_en0_c4
  port :se => [:ff_vuad_array_wr_en0_c4, :se]
  port :ff_vuad_array_wr_en0_c4_si => [:ff_vuad_array_wr_en0_c4, :si]

  instance :ff_vuad_array_wr_en1_c4, DffS0, SIZE: 1
  port :vuad_array_wr_en1_c3 => [:ff_vuad_array_wr_en1_c4, :din]
  port :rclk => [:ff_vuad_array_wr_en1_c4, :clk]
  port [:ff_vuad_array_wr_en1_c4, :q] => :vuad_array_wr_en1_c4
  port :se => [:ff_vuad_array_wr_en1_c4, :se]
  port :ff_vuad_array_wr_en1_c4_si => [:ff_vuad_array_wr_en1_c4, :si]

  instance :ff_vuad_array_wr_en0_c5, DffS0, SIZE: 1
  port :vuad_array_wr_en0_c4 => [:ff_vuad_array_wr_en0_c5, :din]
  port :rclk => [:ff_vuad_array_wr_en0_c5, :clk]
  port [:ff_vuad_array_wr_en0_c5, :q] => :vuad_array_wr_en0_c5
  port :se => [:ff_vuad_array_wr_en0_c5, :se]
  port :ff_vuad_array_wr_en0_c5_si => [:ff_vuad_array_wr_en0_c5, :si]

  instance :ff_vuad_array_wr_en1_c5, DffS0, SIZE: 1
  port :vuad_array_wr_en1_c4 => [:ff_vuad_array_wr_en1_c5, :din]
  port :rclk => [:ff_vuad_array_wr_en1_c5, :clk]
  port [:ff_vuad_array_wr_en1_c5, :q] => :vuad_array_wr_en1_c5
  port :se => [:ff_vuad_array_wr_en1_c5, :se]
  port :ff_vuad_array_wr_en1_c5_si => [:ff_vuad_array_wr_en1_c5, :si]

  instance :ff_vuad_array_wr_en0_c6, DffS0, SIZE: 1
  port :vuad_array_wr_en0_c5 => [:ff_vuad_array_wr_en0_c6, :din]
  port :rclk => [:ff_vuad_array_wr_en0_c6, :clk]
  port [:ff_vuad_array_wr_en0_c6, :q] => :vuad_array_wr_en0_c6
  port :se => [:ff_vuad_array_wr_en0_c6, :se]
  port :ff_vuad_array_wr_en0_c6_si => [:ff_vuad_array_wr_en0_c6, :si]

  instance :ff_vuad_array_wr_en1_c6, DffS0, SIZE: 1
  port :vuad_array_wr_en1_c5 => [:ff_vuad_array_wr_en1_c6, :din]
  port :rclk => [:ff_vuad_array_wr_en1_c6, :clk]
  port [:ff_vuad_array_wr_en1_c6, :q] => :vuad_array_wr_en1_c6
  port :se => [:ff_vuad_array_wr_en1_c6, :se]
  port :ff_vuad_array_wr_en1_c6_si => [:ff_vuad_array_wr_en1_c6, :si]

  instance :ff_inst_int_c4, DffS0, SIZE: 1
  port :inst_int_c3 => [:ff_inst_int_c4, :din]
  port :rclk => [:ff_inst_int_c4, :clk]
  port [:ff_inst_int_c4, :q] => :inst_int_c4
  port :se => [:ff_inst_int_c4, :se]
  port :ff_inst_int_c4_si => [:ff_inst_int_c4, :si]

  instance :ff_inst_int_c5, DffS0, SIZE: 1
  port :inst_int_c4 => [:ff_inst_int_c5, :din]
  port :rclk => [:ff_inst_int_c5, :clk]
  port [:ff_inst_int_c5, :q] => :inst_int_c5
  port :se => [:ff_inst_int_c5, :se]
  port :ff_inst_int_c5_si => [:ff_inst_int_c5, :si]

  instance :ff_vuad_error_c5, DffS0, SIZE: 1
  port :vuad_error_c4 => [:ff_vuad_error_c5, :din]
  port :rclk => [:ff_vuad_error_c5, :clk]
  port [:ff_vuad_error_c5, :q] => :vuad_error_c5
  port :se => [:ff_vuad_error_c5, :se]
  port :ff_vuad_error_c5_si => [:ff_vuad_error_c5, :si]

  instance :ff_vuad_error_c6, DffS0, SIZE: 1
  port :vuad_error_c5 => [:ff_vuad_error_c6, :din]
  port :rclk => [:ff_vuad_error_c6, :clk]
  port [:ff_vuad_error_c6, :q] => :vuad_error_c6
  port :se => [:ff_vuad_error_c6, :se]
  port :ff_vuad_error_c6_si => [:ff_vuad_error_c6, :si]

  instance :ff_vuad_error_c7, DffS0, SIZE: 1
  port :vuad_error_c6 => [:ff_vuad_error_c7, :din]
  port :rclk => [:ff_vuad_error_c7, :clk]
  port [:ff_vuad_error_c7, :q] => :vuad_error_c7
  port :se => [:ff_vuad_error_c7, :se]
  port :ff_vuad_error_c7_si => [:ff_vuad_error_c7, :si]

  instance :ff_vuad_error_c8, DffS0, SIZE: 1
  port :vuad_error_c7 => [:ff_vuad_error_c8, :din]
  port :rclk => [:ff_vuad_error_c8, :clk]
  port [:ff_vuad_error_c8, :q] => :vuad_error_c8
  port :se => [:ff_vuad_error_c8, :se]
  port :ff_vuad_error_c8_si => [:ff_vuad_error_c8, :si]

  instance :ff_fill_way_c3, DffS6, SIZE: 12
  port :fill_way_c2 => [:ff_fill_way_c3, :din]
  port :rclk => [:ff_fill_way_c3, :clk]
  port [:ff_fill_way_c3, :q] => :ff_fill_way_c3_q
  port :se => [:ff_fill_way_c3, :se]
  port :ff_fill_way_c3_si => [:ff_fill_way_c3, :si]

  instance :ff_alloc_set_cond_c3, DffS0, SIZE: 1
  port :alloc_set_cond_c2 => [:ff_alloc_set_cond_c3, :din]
  port :rclk => [:ff_alloc_set_cond_c3, :clk]
  port [:ff_alloc_set_cond_c3, :q] => :alloc_set_cond_c3
  port :se => [:ff_alloc_set_cond_c3, :se]
  port :ff_alloc_set_cond_c3_si => [:ff_alloc_set_cond_c3, :si]

  instance :ff_alloc_rst_cond_c3, DffS0, SIZE: 1
  port :alloc_rst_cond_c2 => [:ff_alloc_rst_cond_c3, :din]
  port :rclk => [:ff_alloc_rst_cond_c3, :clk]
  port [:ff_alloc_rst_cond_c3, :q] => :alloc_rst_cond_c3
  port :se => [:ff_alloc_rst_cond_c3, :se]
  port :ff_alloc_rst_cond_c3_si => [:ff_alloc_rst_cond_c3, :si]

  behavior do
    st_to_data_array_c3 <= tagctl_st_to_data_array_c3
    lru_way_c3 <= lru_way_sel_c3
    hit_wayvld_c3 <= tagctl_hit_way_vld_c3
    vuad_sel_c2 <= ((idx_c1c2comp_c1 & arbctl_inst_vld_c2) & (~(decdp_inst_int_c1 | inst_int_c2)))
    vuad_sel_c4 <= ((idx_c1c4comp_c1 & inst_vld_c4) & (~(decdp_inst_int_c1 | inst_int_c4)))
    vuad_sel_c2orc3 <= (((idx_c1c3comp_c1 & inst_vld_c3) & (~(decdp_inst_int_c1 | inst_int_c3))) | vuad_sel_c2)
    vuad_sel_wr <= ((idx_c1c5comp_c1 & inst_vld_c5) & (~(decdp_inst_int_c1 | inst_int_c5)))
    vuad_sel_c4orc5 <= (vuad_sel_c4 | vuad_sel_wr)
    vuad_sel_rd <= (((~(vuad_sel_c2orc3 | vuad_sel_c4orc5)) | vuadctl_no_bypass_c1) | sehold)
    vuad_evict_c3 <= evict_c3
    wr_disable_c3 <= ((inst_int_c3 | (l2_bypass_mode_on_d1 & (~arbctl_inst_diag_c3))) | arbctl_inst_diag_c3)
    sel_diag0_data_wr_c3 <= ((arbctl_inst_l2vuad_vld_c3 & decdp_st_inst_c3) & acc_vd_c3)
    bistordiag_wr_vd_c3 <= (sel_diag0_data_wr_c3 | (bist_vuad_wr_en & bist_wr_vd_c3))
    vuad_array_wr_en1_c3 <= ((inst_vld_c3 & (~wr_disable_c3)) | bistordiag_wr_vd_c3)
    sel_diag1_data_wr_c3 <= ((arbctl_inst_l2vuad_vld_c3 & decdp_st_inst_c3) & acc_ua_c3)
    bistordiag_wr_ua_c3 <= (sel_diag1_data_wr_c3 | (bist_vuad_wr_en & (~bist_wr_vd_c3)))
    vuad_array_wr_en0_c3 <= ((inst_vld_c3 & (~wr_disable_c3)) | bistordiag_wr_ua_c3)
    sel_ua_wr_data_byp <= (vuad_sel_wr_d1 & vuad_array_wr_en1_c6)
    sel_vd_wr_data_byp <= (vuad_sel_wr_d1 & vuad_array_wr_en0_c6)
    _vuad_error_c4_1 = ((~(arbctl_inst_diag_c4 | inst_int_c4)) & (reduce_or(parity_c4[3..2]) | reduce_or(parity_c4[1..0])))
    vuad_error_c4 <= (_vuad_error_c4_1 & inst_vld_c4)
    fill_inst_vld_c2 <= (arbdp_inst_fb_c2 & arbctl_inst_vld_c2)
    alloc_set_cond_c2 <= (arbdp_vuadctl_pst_no_ctrue_c2 | decdp_cas1_inst_c2)
    alloc_rst_cond_c2 <= ((arbdp_pst_with_ctrue_c2 | (decdp_cas2_inst_c2 & arbdp_inst_mb_c2)) | (arbdp_inst_mb_c2 & (~alloc_set_cond_c2)))
    ff_vuadctl_no_bypass_c1_si <= lit(0, width: 1)
    ff_vuad_sel_c2_d1_si <= lit(0, width: 1)
    ff_vuad_sel_wr_d1_si <= lit(0, width: 1)
    ff_vuad_tagdp_sel_c2_d1_si <= lit(0, width: 1)
    ff_inst_int_c2_si <= lit(0, width: 1)
    ff_inst_int_c3_si <= lit(0, width: 1)
    ff_wr64_inst_c3_si <= lit(0, width: 1)
    ff_arbctl_acc_vd_c3_si <= lit(0, width: 1)
    ff_arbctl_acc_ua_c3_si <= lit(0, width: 1)
    ff_inst_vld_c3_si <= lit(0, width: 1)
    ff_inst_vld_c4_si <= lit(0, width: 1)
    ff_inst_vld_c5_si <= lit(0, width: 1)
    ff_arbctl_inst_diag_c2_si <= lit(0, width: 1)
    ff_arbctl_inst_diag_c3_si <= lit(0, width: 1)
    ff_arbctl_inst_diag_c4_si <= lit(0, width: 1)
    vuad_acc_idx_c3 <= mux_idx_c3_dout
    mux_idx_c3_sel1 <= (~bist_vuad_wr_en)
    vuad_idx_c4 <= ff_mux_idx_c4_q
    ff_mux_idx_c4_si <= lit(0, width: 10)
    ff_l2_bypass_mode_on_d1_si <= lit(0, width: 1)
    ff_bistordiag_wr_vd_c4_si <= lit(0, width: 1)
    ff_bistordiag_wr_ua_c4_si <= lit(0, width: 1)
    ff_vuad_array_wr_en0_c4_si <= lit(0, width: 1)
    ff_vuad_array_wr_en1_c4_si <= lit(0, width: 1)
    ff_vuad_array_wr_en0_c5_si <= lit(0, width: 1)
    ff_vuad_array_wr_en1_c5_si <= lit(0, width: 1)
    ff_vuad_array_wr_en0_c6_si <= lit(0, width: 1)
    ff_vuad_array_wr_en1_c6_si <= lit(0, width: 1)
    ff_inst_int_c4_si <= lit(0, width: 1)
    ff_inst_int_c5_si <= lit(0, width: 1)
    ff_vuad_error_c5_si <= lit(0, width: 1)
    ff_vuad_error_c6_si <= lit(0, width: 1)
    ff_vuad_error_c7_si <= lit(0, width: 1)
    ff_vuad_error_c8_si <= lit(0, width: 1)
    fill_way_c3 <= ff_fill_way_c3_q
    ff_fill_way_c3_si <= lit(0, width: 12)
    ff_alloc_set_cond_c3_si <= lit(0, width: 1)
    ff_alloc_rst_cond_c3_si <= lit(0, width: 1)
    dec_lo_fill_way_c2_0_0 <= ((arbdp_inst_way_c2[1..0] == lit(0, width: 2)) & fill_inst_vld_c2)
    dec_lo_fill_way_c2_1_1 <= ((arbdp_inst_way_c2[1..0] == lit(1, width: 2)) & fill_inst_vld_c2)
    dec_lo_fill_way_c2_2_2 <= ((arbdp_inst_way_c2[1..0] == lit(2, width: 2)) & fill_inst_vld_c2)
    dec_lo_fill_way_c2_3_3 <= ((arbdp_inst_way_c2[1..0] == lit(3, width: 2)) & fill_inst_vld_c2)
    dec_lo_fill_way_c2 <= cat(
      dec_lo_fill_way_c2_3_3, dec_lo_fill_way_c2_2_2, dec_lo_fill_way_c2_1_1, dec_lo_fill_way_c2_0_0
    )
    dec_hi_fill_way_c2_0_0 <= (arbdp_inst_way_c2[3..2] == lit(0, width: 2))
    dec_hi_fill_way_c2_1_1 <= (arbdp_inst_way_c2[3..2] == lit(1, width: 2))
    dec_hi_fill_way_c2_2_2 <= (arbdp_inst_way_c2[3..2] == lit(2, width: 2))
    dec_hi_fill_way_c2_3_3 <= (arbdp_inst_way_c2[3..2] == lit(3, width: 2))
    dec_hi_fill_way_c2 <= cat(
      dec_hi_fill_way_c2_3_3, dec_hi_fill_way_c2_2_2, dec_hi_fill_way_c2_1_1, dec_hi_fill_way_c2_0_0
    )
    fill_way_c2_0_0 <= (dec_hi_fill_way_c2_0_0 & dec_lo_fill_way_c2_0_0)
    fill_way_c2_1_1 <= (dec_hi_fill_way_c2_0_0 & dec_lo_fill_way_c2_1_1)
    fill_way_c2_2_2 <= (dec_hi_fill_way_c2_0_0 & dec_lo_fill_way_c2_2_2)
    fill_way_c2_3_3 <= (dec_hi_fill_way_c2_0_0 & dec_lo_fill_way_c2_3_3)
    fill_way_c2_4_4 <= ((dec_hi_fill_way_c2_1_1 | dec_hi_fill_way_c2_3_3) & dec_lo_fill_way_c2_0_0)
    fill_way_c2_5_5 <= ((dec_hi_fill_way_c2_1_1 | dec_hi_fill_way_c2_3_3) & dec_lo_fill_way_c2_1_1)
    fill_way_c2_6_6 <= ((dec_hi_fill_way_c2_1_1 | dec_hi_fill_way_c2_3_3) & dec_lo_fill_way_c2_2_2)
    fill_way_c2_7_7 <= ((dec_hi_fill_way_c2_1_1 | dec_hi_fill_way_c2_3_3) & dec_lo_fill_way_c2_3_3)
    fill_way_c2_8_8 <= (dec_hi_fill_way_c2_2_2 & dec_lo_fill_way_c2_0_0)
    fill_way_c2_9_9 <= (dec_hi_fill_way_c2_2_2 & dec_lo_fill_way_c2_1_1)
    fill_way_c2_10_10 <= (dec_hi_fill_way_c2_2_2 & dec_lo_fill_way_c2_2_2)
    fill_way_c2_11_11 <= (dec_hi_fill_way_c2_2_2 & dec_lo_fill_way_c2_3_3)
    fill_way_c2 <= cat(
      fill_way_c2_11_11, fill_way_c2_10_10, fill_way_c2_9_9, fill_way_c2_8_8, fill_way_c2_7_7,
      fill_way_c2_6_6, fill_way_c2_5_5, fill_way_c2_4_4, fill_way_c2_3_3, fill_way_c2_2_2,
      fill_way_c2_1_1, fill_way_c2_0_0
    )
    so <= lit(0, width: 1)
  end
end
