# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_ua_dp.v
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

# design/sys/iop/sctag/rtl/sctag_ua_dp.v:21 (fixed configuration)
class SctagUaDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_ua_dp"
  end

  output :so
  output :vuad_array_wr_data_c4, width: 26
  output :vuad_dp_used_c2, width: 12
  output :vuad_dp_alloc_c2, width: 12
  output :used_rd_parity_c2
  output :alloc_rd_parity_c2
  output :diag_rd_ua_out, width: 26
  input :rclk
  input :si
  input :se
  input :lru_way_sel_c3, width: 12
  input :fill_way_c3, width: 12
  input :hit_wayvld_c3, width: 12
  input :bistordiag_ua_data, width: 26
  input :vuad_evict_c3
  input :wr64_inst_c3
  input :vuad_sel_c2
  input :vuad_sel_c2orc3
  input :vuad_sel_c4
  input :vuad_sel_rd
  input :vuad_sel_c2_d1
  input :bistordiag_wr_ua_c4
  input :sel_ua_wr_data_byp
  input :alloc_set_cond_c3
  input :alloc_rst_cond_c3
  input :fbctl_vuad_bypassed_c3
  input :vuad_array_rd_data_c1, width: 26

  wire :used_rd_byp_c2, width: 12
  wire :used_rd_c2, width: 12
  wire :used_byp_c1, width: 12
  wire :used_byp_c3_in, width: 12
  wire :used_c1, width: 12
  wire :used_c2, width: 12
  wire :used_c3, width: 12
  wire :used_c4, width: 12
  wire :used_wr_data_c5, width: 12
  wire :used_wr_data_c6, width: 12
  wire :alloc_rd_byp_c2, width: 12
  wire :alloc_rd_c2, width: 12
  wire :alloc_byp_c1, width: 12
  wire :alloc_byp_c2_in, width: 12
  wire :alloc_byp_c3_in, width: 12
  wire :alloc_c1, width: 12
  wire :alloc_c2, width: 12
  wire :alloc_c3, width: 12
  wire :alloc_c4, width: 12
  wire :alloc_wr_data_c5, width: 12
  wire :alloc_wr_data_c6, width: 12
  wire :parity_rd_byp_c2, width: 2
  wire :parity_rd_c2, width: 2
  wire :parity_wr_c3, width: 2
  wire :parity_wr_data_c4, width: 2
  wire :parity_wr_data_c5, width: 2
  wire :parity_wr_data_c6, width: 2
  wire :used_byp_c2c3, width: 12
  wire :used_byp_c4c5, width: 12
  wire :alloc_byp_c2c3, width: 12
  wire :alloc_byp_c4c5, width: 12
  wire :mux_used_c1_dout, width: 12
  wire :mux_used_c1_in0, width: 12
  wire :mux_used_c1_sel1
  wire :ff_used_c2_q, width: 12
  wire :ff_used_c2_si, width: 12
  wire :ff_used_rd_c2_din, width: 13
  wire :ff_used_rd_c2_q, width: 13
  wire :ff_used_rd_c2_si, width: 13
  wire :mux_used_rd_c2_dout, width: 13
  wire :mux_used_rd_c2_in0, width: 13
  wire :mux_used_rd_c2_in1, width: 13
  wire :mux_used_rd_c2_sel1
  wire :mux_used_byp_c2c3_dout, width: 12
  wire :mux_used_byp_c2c3_sel1
  wire :mux_used_byp_c1_dout, width: 12
  wire :mux_used_byp_c1_sel1
  wire :parity_used_rd_d, width: 16
  wire :ff_used_c3_q, width: 12
  wire :ff_used_c3_si, width: 12
  wire :parity_used_wr_z
  wire :parity_used_wr_d, width: 16
  wire :ff_used_c4_din, width: 13
  wire :ff_used_c4_q, width: 13
  wire :ff_used_c4_si, width: 13
  wire :mux_wr_array_used_c4_dout, width: 13
  wire :mux_wr_array_used_c4_in0, width: 13
  wire :mux_wr_array_used_c4_in1, width: 13
  wire :mux_wr_array_used_c4_sel0
  wire :mux_used_byp_c4c5_dout, width: 12
  wire :mux_used_byp_c4c5_sel1
  wire :ff_used_wr_c5_din, width: 13
  wire :ff_used_wr_c5_q, width: 13
  wire :ff_used_wr_c5_si, width: 13
  wire :ff_used_wr_c6_din, width: 13
  wire :ff_used_wr_c6_q, width: 13
  wire :ff_used_wr_c6_si, width: 13
  wire :mux_alloc_c1_dout, width: 12
  wire :mux_alloc_c1_in0, width: 12
  wire :mux_alloc_c1_sel1
  wire :ff_alloc_c2_q, width: 12
  wire :ff_alloc_c2_si, width: 12
  wire :ff_alloc_rd_c2_din, width: 13
  wire :ff_alloc_rd_c2_q, width: 13
  wire :ff_alloc_rd_c2_si, width: 13
  wire :mux_alloc_rd_c2_dout, width: 13
  wire :mux_alloc_rd_c2_in0, width: 13
  wire :mux_alloc_rd_c2_in1, width: 13
  wire :mux_alloc_rd_c2_sel1
  wire :mux_alloc_byp_c2c3_dout, width: 12
  wire :mux_alloc_byp_c2c3_sel1
  wire :mux_alloc_byp_c1_dout, width: 12
  wire :mux_alloc_byp_c1_sel1
  wire :parity_dir_rd_d, width: 16
  wire :mux_alloc_byp_c2_in_dout, width: 12
  wire :mux_alloc_byp_c2_in_sel0
  wire :ff_alloc_c3_q, width: 12
  wire :ff_alloc_c3_si, width: 12
  wire :parity_dir_wr_z
  wire :parity_dir_wr_d, width: 16
  wire :ff_alloc_c4_din, width: 13
  wire :ff_alloc_c4_q, width: 13
  wire :ff_alloc_c4_si, width: 13
  wire :mux_wr_array_alloc_c4_dout, width: 13
  wire :mux_wr_array_alloc_c4_in0, width: 13
  wire :mux_wr_array_alloc_c4_in1, width: 13
  wire :mux_wr_array_alloc_c4_sel0
  wire :mux_alloc_byp_c4c5_dout, width: 12
  wire :mux_alloc_byp_c4c5_sel1
  wire :ff_alloc_wr_c5_din, width: 13
  wire :ff_alloc_wr_c5_q, width: 13
  wire :ff_alloc_wr_c5_si, width: 13
  wire :ff_alloc_wr_c6_din, width: 13
  wire :ff_alloc_wr_c6_q, width: 13
  wire :ff_alloc_wr_c6_si, width: 13
  wire :diag_rd_ua_out_24_24
  wire :diag_rd_ua_out_25_25
  wire :parity_rd_byp_c2_0_0
  wire :parity_rd_byp_c2_1_1
  wire :parity_rd_c2_0_0
  wire :parity_rd_c2_1_1
  wire :parity_wr_data_c4_0_0
  wire :parity_wr_data_c4_1_1
  wire :parity_wr_data_c5_0_0
  wire :parity_wr_data_c5_1_1
  wire :parity_wr_data_c6_0_0
  wire :parity_wr_data_c6_1_1

  instance :mux_used_c1, Mux2ds87, SIZE: 12
  port [:mux_used_c1, :dout] => :mux_used_c1_dout
  port :mux_used_c1_in0 => [:mux_used_c1, :in0]
  port :used_byp_c1 => [:mux_used_c1, :in1]
  port :vuad_sel_rd => [:mux_used_c1, :sel0]
  port :mux_used_c1_sel1 => [:mux_used_c1, :sel1]

  instance :ff_used_c2, DffS6, SIZE: 12
  port :used_c1 => [:ff_used_c2, :din]
  port :rclk => [:ff_used_c2, :clk]
  port [:ff_used_c2, :q] => :ff_used_c2_q
  port :se => [:ff_used_c2, :se]
  port :ff_used_c2_si => [:ff_used_c2, :si]

  instance :ff_used_rd_c2, DffS7, SIZE: 13
  port :ff_used_rd_c2_din => [:ff_used_rd_c2, :din]
  port :rclk => [:ff_used_rd_c2, :clk]
  port [:ff_used_rd_c2, :q] => :ff_used_rd_c2_q
  port :se => [:ff_used_rd_c2, :se]
  port :ff_used_rd_c2_si => [:ff_used_rd_c2, :si]

  instance :mux_used_rd_c2, Mux2ds88, SIZE: 13
  port [:mux_used_rd_c2, :dout] => :mux_used_rd_c2_dout
  port :mux_used_rd_c2_in0 => [:mux_used_rd_c2, :in0]
  port :mux_used_rd_c2_in1 => [:mux_used_rd_c2, :in1]
  port :sel_ua_wr_data_byp => [:mux_used_rd_c2, :sel0]
  port :mux_used_rd_c2_sel1 => [:mux_used_rd_c2, :sel1]

  instance :mux_used_byp_c2c3, Mux2ds87, SIZE: 12
  port [:mux_used_byp_c2c3, :dout] => :mux_used_byp_c2c3_dout
  port :used_c2 => [:mux_used_byp_c2c3, :in0]
  port :used_byp_c3_in => [:mux_used_byp_c2c3, :in1]
  port :vuad_sel_c2 => [:mux_used_byp_c2c3, :sel0]
  port :mux_used_byp_c2c3_sel1 => [:mux_used_byp_c2c3, :sel1]

  instance :mux_used_byp_c1, Mux2ds87, SIZE: 12
  port [:mux_used_byp_c1, :dout] => :mux_used_byp_c1_dout
  port :used_byp_c2c3 => [:mux_used_byp_c1, :in0]
  port :used_byp_c4c5 => [:mux_used_byp_c1, :in1]
  port :vuad_sel_c2orc3 => [:mux_used_byp_c1, :sel0]
  port :mux_used_byp_c1_sel1 => [:mux_used_byp_c1, :sel1]

  instance :parity_used_rd, Zzpar16
  port [:parity_used_rd, :z] => :used_rd_parity_c2
  port :parity_used_rd_d => [:parity_used_rd, :d]

  instance :ff_used_c3, DffS6, SIZE: 12
  port :used_c2 => [:ff_used_c3, :din]
  port :rclk => [:ff_used_c3, :clk]
  port [:ff_used_c3, :q] => :ff_used_c3_q
  port :se => [:ff_used_c3, :se]
  port :ff_used_c3_si => [:ff_used_c3, :si]

  instance :parity_used_wr, Zzpar16
  port [:parity_used_wr, :z] => :parity_used_wr_z
  port :parity_used_wr_d => [:parity_used_wr, :d]

  instance :ff_used_c4, DffS7, SIZE: 13
  port :ff_used_c4_din => [:ff_used_c4, :din]
  port :rclk => [:ff_used_c4, :clk]
  port [:ff_used_c4, :q] => :ff_used_c4_q
  port :se => [:ff_used_c4, :se]
  port :ff_used_c4_si => [:ff_used_c4, :si]

  instance :mux_wr_array_used_c4, Mux2ds88, SIZE: 13
  port [:mux_wr_array_used_c4, :dout] => :mux_wr_array_used_c4_dout
  port :mux_wr_array_used_c4_in0 => [:mux_wr_array_used_c4, :in0]
  port :mux_wr_array_used_c4_in1 => [:mux_wr_array_used_c4, :in1]
  port :mux_wr_array_used_c4_sel0 => [:mux_wr_array_used_c4, :sel0]
  port :bistordiag_wr_ua_c4 => [:mux_wr_array_used_c4, :sel1]

  instance :mux_used_byp_c4c5, Mux2ds87, SIZE: 12
  port [:mux_used_byp_c4c5, :dout] => :mux_used_byp_c4c5_dout
  port :used_c4 => [:mux_used_byp_c4c5, :in0]
  port :used_wr_data_c5 => [:mux_used_byp_c4c5, :in1]
  port :vuad_sel_c4 => [:mux_used_byp_c4c5, :sel0]
  port :mux_used_byp_c4c5_sel1 => [:mux_used_byp_c4c5, :sel1]

  instance :ff_used_wr_c5, DffS7, SIZE: 13
  port :ff_used_wr_c5_din => [:ff_used_wr_c5, :din]
  port :rclk => [:ff_used_wr_c5, :clk]
  port [:ff_used_wr_c5, :q] => :ff_used_wr_c5_q
  port :se => [:ff_used_wr_c5, :se]
  port :ff_used_wr_c5_si => [:ff_used_wr_c5, :si]

  instance :ff_used_wr_c6, DffS7, SIZE: 13
  port :ff_used_wr_c6_din => [:ff_used_wr_c6, :din]
  port :rclk => [:ff_used_wr_c6, :clk]
  port [:ff_used_wr_c6, :q] => :ff_used_wr_c6_q
  port :se => [:ff_used_wr_c6, :se]
  port :ff_used_wr_c6_si => [:ff_used_wr_c6, :si]

  instance :mux_alloc_c1, Mux2ds87, SIZE: 12
  port [:mux_alloc_c1, :dout] => :mux_alloc_c1_dout
  port :mux_alloc_c1_in0 => [:mux_alloc_c1, :in0]
  port :alloc_byp_c1 => [:mux_alloc_c1, :in1]
  port :vuad_sel_rd => [:mux_alloc_c1, :sel0]
  port :mux_alloc_c1_sel1 => [:mux_alloc_c1, :sel1]

  instance :ff_alloc_c2, DffS6, SIZE: 12
  port :alloc_c1 => [:ff_alloc_c2, :din]
  port :rclk => [:ff_alloc_c2, :clk]
  port [:ff_alloc_c2, :q] => :ff_alloc_c2_q
  port :se => [:ff_alloc_c2, :se]
  port :ff_alloc_c2_si => [:ff_alloc_c2, :si]

  instance :ff_alloc_rd_c2, DffS7, SIZE: 13
  port :ff_alloc_rd_c2_din => [:ff_alloc_rd_c2, :din]
  port :rclk => [:ff_alloc_rd_c2, :clk]
  port [:ff_alloc_rd_c2, :q] => :ff_alloc_rd_c2_q
  port :se => [:ff_alloc_rd_c2, :se]
  port :ff_alloc_rd_c2_si => [:ff_alloc_rd_c2, :si]

  instance :mux_alloc_rd_c2, Mux2ds88, SIZE: 13
  port [:mux_alloc_rd_c2, :dout] => :mux_alloc_rd_c2_dout
  port :mux_alloc_rd_c2_in0 => [:mux_alloc_rd_c2, :in0]
  port :mux_alloc_rd_c2_in1 => [:mux_alloc_rd_c2, :in1]
  port :sel_ua_wr_data_byp => [:mux_alloc_rd_c2, :sel0]
  port :mux_alloc_rd_c2_sel1 => [:mux_alloc_rd_c2, :sel1]

  instance :mux_alloc_byp_c2c3, Mux2ds87, SIZE: 12
  port [:mux_alloc_byp_c2c3, :dout] => :mux_alloc_byp_c2c3_dout
  port :alloc_byp_c2_in => [:mux_alloc_byp_c2c3, :in0]
  port :alloc_byp_c3_in => [:mux_alloc_byp_c2c3, :in1]
  port :vuad_sel_c2 => [:mux_alloc_byp_c2c3, :sel0]
  port :mux_alloc_byp_c2c3_sel1 => [:mux_alloc_byp_c2c3, :sel1]

  instance :mux_alloc_byp_c1, Mux2ds87, SIZE: 12
  port [:mux_alloc_byp_c1, :dout] => :mux_alloc_byp_c1_dout
  port :alloc_byp_c2c3 => [:mux_alloc_byp_c1, :in0]
  port :alloc_byp_c4c5 => [:mux_alloc_byp_c1, :in1]
  port :vuad_sel_c2orc3 => [:mux_alloc_byp_c1, :sel0]
  port :mux_alloc_byp_c1_sel1 => [:mux_alloc_byp_c1, :sel1]

  instance :parity_dir_rd, Zzpar16
  port [:parity_dir_rd, :z] => :alloc_rd_parity_c2
  port :parity_dir_rd_d => [:parity_dir_rd, :d]

  instance :mux_alloc_byp_c2_in, Mux2ds87, SIZE: 12
  port [:mux_alloc_byp_c2_in, :dout] => :mux_alloc_byp_c2_in_dout
  port :alloc_c2 => [:mux_alloc_byp_c2_in, :in0]
  port :alloc_byp_c3_in => [:mux_alloc_byp_c2_in, :in1]
  port :mux_alloc_byp_c2_in_sel0 => [:mux_alloc_byp_c2_in, :sel0]
  port :vuad_sel_c2_d1 => [:mux_alloc_byp_c2_in, :sel1]

  instance :ff_alloc_c3, DffS6, SIZE: 12
  port :alloc_byp_c2_in => [:ff_alloc_c3, :din]
  port :rclk => [:ff_alloc_c3, :clk]
  port [:ff_alloc_c3, :q] => :ff_alloc_c3_q
  port :se => [:ff_alloc_c3, :se]
  port :ff_alloc_c3_si => [:ff_alloc_c3, :si]

  instance :parity_dir_wr, Zzpar16
  port [:parity_dir_wr, :z] => :parity_dir_wr_z
  port :parity_dir_wr_d => [:parity_dir_wr, :d]

  instance :ff_alloc_c4, DffS7, SIZE: 13
  port :ff_alloc_c4_din => [:ff_alloc_c4, :din]
  port :rclk => [:ff_alloc_c4, :clk]
  port [:ff_alloc_c4, :q] => :ff_alloc_c4_q
  port :se => [:ff_alloc_c4, :se]
  port :ff_alloc_c4_si => [:ff_alloc_c4, :si]

  instance :mux_wr_array_alloc_c4, Mux2ds88, SIZE: 13
  port [:mux_wr_array_alloc_c4, :dout] => :mux_wr_array_alloc_c4_dout
  port :mux_wr_array_alloc_c4_in0 => [:mux_wr_array_alloc_c4, :in0]
  port :mux_wr_array_alloc_c4_in1 => [:mux_wr_array_alloc_c4, :in1]
  port :mux_wr_array_alloc_c4_sel0 => [:mux_wr_array_alloc_c4, :sel0]
  port :bistordiag_wr_ua_c4 => [:mux_wr_array_alloc_c4, :sel1]

  instance :mux_alloc_byp_c4c5, Mux2ds87, SIZE: 12
  port [:mux_alloc_byp_c4c5, :dout] => :mux_alloc_byp_c4c5_dout
  port :alloc_c4 => [:mux_alloc_byp_c4c5, :in0]
  port :alloc_wr_data_c5 => [:mux_alloc_byp_c4c5, :in1]
  port :vuad_sel_c4 => [:mux_alloc_byp_c4c5, :sel0]
  port :mux_alloc_byp_c4c5_sel1 => [:mux_alloc_byp_c4c5, :sel1]

  instance :ff_alloc_wr_c5, DffS7, SIZE: 13
  port :ff_alloc_wr_c5_din => [:ff_alloc_wr_c5, :din]
  port :rclk => [:ff_alloc_wr_c5, :clk]
  port [:ff_alloc_wr_c5, :q] => :ff_alloc_wr_c5_q
  port :se => [:ff_alloc_wr_c5, :se]
  port :ff_alloc_wr_c5_si => [:ff_alloc_wr_c5, :si]

  instance :ff_alloc_wr_c6, DffS7, SIZE: 13
  port :ff_alloc_wr_c6_din => [:ff_alloc_wr_c6, :din]
  port :rclk => [:ff_alloc_wr_c6, :clk]
  port [:ff_alloc_wr_c6, :q] => :ff_alloc_wr_c6_q
  port :se => [:ff_alloc_wr_c6, :se]
  port :ff_alloc_wr_c6_si => [:ff_alloc_wr_c6, :si]

  behavior do
    vuad_dp_used_c2 <= used_c2
    _used_byp_c3_in_1 = (((vuad_evict_c3.replicate(12) & lru_way_sel_c3) | (wr64_inst_c3.replicate(12) & hit_wayvld_c3)) | reduce_and((used_c3 | alloc_c3)).replicate(12))
    used_byp_c3_in <= (((used_c3 | fill_way_c3) | hit_wayvld_c3) & (~_used_byp_c3_in_1))
    vuad_dp_alloc_c2 <= alloc_c2
    _alloc_byp_c3_in_2 = ((alloc_c3 | (alloc_set_cond_c3.replicate(12) & hit_wayvld_c3)) | (vuad_evict_c3.replicate(12) & lru_way_sel_c3))
    _alloc_byp_c3_in_3 = ((alloc_rst_cond_c3.replicate(12) & hit_wayvld_c3) | (fbctl_vuad_bypassed_c3.replicate(12) & fill_way_c3))
    alloc_byp_c3_in <= (_alloc_byp_c3_in_2 & (~_alloc_byp_c3_in_3))
    used_c1 <= mux_used_c1_dout
    mux_used_c1_in0 <= vuad_array_rd_data_c1[24..13]
    mux_used_c1_sel1 <= (~vuad_sel_rd)
    used_c2 <= ff_used_c2_q
    ff_used_c2_si <= lit(0, width: 12)
    ff_used_rd_c2_din <= cat(vuad_array_rd_data_c1[25], vuad_array_rd_data_c1[24..13])
    used_rd_byp_c2 <= ff_used_rd_c2_q[11..0]
    ff_used_rd_c2_si <= lit(0, width: 13)
    used_rd_c2 <= mux_used_rd_c2_dout[11..0]
    mux_used_rd_c2_in0 <= cat(parity_wr_data_c6_1_1, used_wr_data_c6)
    mux_used_rd_c2_in1 <= cat(parity_rd_byp_c2_1_1, used_rd_byp_c2)
    mux_used_rd_c2_sel1 <= (~sel_ua_wr_data_byp)
    used_byp_c2c3 <= mux_used_byp_c2c3_dout
    mux_used_byp_c2c3_sel1 <= (~vuad_sel_c2)
    used_byp_c1 <= mux_used_byp_c1_dout
    mux_used_byp_c1_sel1 <= (~vuad_sel_c2orc3)
    parity_used_rd_d <= cat(lit(0, width: 3), parity_rd_c2_1_1, used_rd_c2)
    used_c3 <= ff_used_c3_q
    ff_used_c3_si <= lit(0, width: 12)
    parity_used_wr_d <= cat(lit(0, width: 4), used_byp_c3_in)
    ff_used_c4_din <= cat(parity_used_wr_z, used_byp_c3_in)
    used_c4 <= ff_used_c4_q[11..0]
    ff_used_c4_si <= lit(0, width: 13)
    mux_wr_array_used_c4_in0 <= cat(parity_wr_data_c4_1_1, used_c4)
    mux_wr_array_used_c4_in1 <= bistordiag_ua_data[25..13]
    mux_wr_array_used_c4_sel0 <= (~bistordiag_wr_ua_c4)
    used_byp_c4c5 <= mux_used_byp_c4c5_dout
    mux_used_byp_c4c5_sel1 <= (~vuad_sel_c4)
    ff_used_wr_c5_din <= cat(parity_wr_data_c4_1_1, used_c4)
    used_wr_data_c5 <= ff_used_wr_c5_q[11..0]
    ff_used_wr_c5_si <= lit(0, width: 13)
    ff_used_wr_c6_din <= cat(parity_wr_data_c5_1_1, used_wr_data_c5)
    used_wr_data_c6 <= ff_used_wr_c6_q[11..0]
    ff_used_wr_c6_si <= lit(0, width: 13)
    alloc_c1 <= mux_alloc_c1_dout
    mux_alloc_c1_in0 <= vuad_array_rd_data_c1[11..0]
    mux_alloc_c1_sel1 <= (~vuad_sel_rd)
    alloc_c2 <= ff_alloc_c2_q
    ff_alloc_c2_si <= lit(0, width: 12)
    ff_alloc_rd_c2_din <= cat(vuad_array_rd_data_c1[12], vuad_array_rd_data_c1[11..0])
    alloc_rd_byp_c2 <= ff_alloc_rd_c2_q[11..0]
    ff_alloc_rd_c2_si <= lit(0, width: 13)
    alloc_rd_c2 <= mux_alloc_rd_c2_dout[11..0]
    mux_alloc_rd_c2_in0 <= cat(parity_wr_data_c6_0_0, alloc_wr_data_c6)
    mux_alloc_rd_c2_in1 <= cat(parity_rd_byp_c2_0_0, alloc_rd_byp_c2)
    mux_alloc_rd_c2_sel1 <= (~sel_ua_wr_data_byp)
    alloc_byp_c2c3 <= mux_alloc_byp_c2c3_dout
    mux_alloc_byp_c2c3_sel1 <= (~vuad_sel_c2)
    alloc_byp_c1 <= mux_alloc_byp_c1_dout
    mux_alloc_byp_c1_sel1 <= (~vuad_sel_c2orc3)
    parity_dir_rd_d <= cat(lit(0, width: 3), parity_rd_c2_0_0, alloc_rd_c2)
    alloc_byp_c2_in <= mux_alloc_byp_c2_in_dout
    mux_alloc_byp_c2_in_sel0 <= (~vuad_sel_c2_d1)
    alloc_c3 <= ff_alloc_c3_q
    ff_alloc_c3_si <= lit(0, width: 12)
    parity_dir_wr_d <= cat(lit(0, width: 4), alloc_byp_c3_in)
    ff_alloc_c4_din <= cat(parity_dir_wr_z, alloc_byp_c3_in)
    alloc_c4 <= ff_alloc_c4_q[11..0]
    ff_alloc_c4_si <= lit(0, width: 13)
    mux_wr_array_alloc_c4_in0 <= cat(parity_wr_data_c4_0_0, alloc_c4)
    mux_wr_array_alloc_c4_in1 <= bistordiag_ua_data[12..0]
    mux_wr_array_alloc_c4_sel0 <= (~bistordiag_wr_ua_c4)
    alloc_byp_c4c5 <= mux_alloc_byp_c4c5_dout
    mux_alloc_byp_c4c5_sel1 <= (~vuad_sel_c4)
    ff_alloc_wr_c5_din <= cat(parity_wr_data_c4_0_0, alloc_c4)
    alloc_wr_data_c5 <= ff_alloc_wr_c5_q[11..0]
    ff_alloc_wr_c5_si <= lit(0, width: 13)
    ff_alloc_wr_c6_din <= cat(parity_wr_data_c5_0_0, alloc_wr_data_c5)
    alloc_wr_data_c6 <= ff_alloc_wr_c6_q[11..0]
    ff_alloc_wr_c6_si <= lit(0, width: 13)
    diag_rd_ua_out_24_24 <= parity_rd_c2_0_0
    diag_rd_ua_out_25_25 <= parity_rd_c2_1_1
    diag_rd_ua_out <= cat(diag_rd_ua_out_25_25, diag_rd_ua_out_24_24, used_rd_c2, alloc_rd_c2)
    parity_rd_byp_c2_0_0 <= ff_alloc_rd_c2_q[12]
    parity_rd_byp_c2_1_1 <= ff_used_rd_c2_q[12]
    parity_rd_byp_c2 <= cat(parity_rd_byp_c2_1_1, parity_rd_byp_c2_0_0)
    parity_rd_c2_0_0 <= mux_alloc_rd_c2_dout[12]
    parity_rd_c2_1_1 <= mux_used_rd_c2_dout[12]
    parity_rd_c2 <= cat(parity_rd_c2_1_1, parity_rd_c2_0_0)
    parity_wr_c3 <= cat(parity_used_wr_z, parity_dir_wr_z)
    parity_wr_data_c4_0_0 <= ff_alloc_c4_q[12]
    parity_wr_data_c4_1_1 <= ff_used_c4_q[12]
    parity_wr_data_c4 <= cat(parity_wr_data_c4_1_1, parity_wr_data_c4_0_0)
    vuad_array_wr_data_c4 <= cat(mux_wr_array_used_c4_dout, mux_wr_array_alloc_c4_dout)
    parity_wr_data_c5_0_0 <= ff_alloc_wr_c5_q[12]
    parity_wr_data_c5_1_1 <= ff_used_wr_c5_q[12]
    parity_wr_data_c5 <= cat(parity_wr_data_c5_1_1, parity_wr_data_c5_0_0)
    parity_wr_data_c6_0_0 <= ff_alloc_wr_c6_q[12]
    parity_wr_data_c6_1_1 <= ff_used_wr_c6_q[12]
    parity_wr_data_c6 <= cat(parity_wr_data_c6_1_1, parity_wr_data_c6_0_0)
    so <= lit(0, width: 1)
  end
end
