# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_vd_dp.v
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

# design/sys/iop/sctag/rtl/sctag_vd_dp.v:21 (fixed configuration)
class SctagVdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_vd_dp"
  end

  output :so
  output :vuad_array_wr_data_c4, width: 26
  output :dirty_evict_c3
  output :vuad_dp_valid_c2, width: 12
  output :valid_rd_parity_c2
  output :dirty_rd_parity_c2
  output :diag_rd_vd_out, width: 26
  input :rclk
  input :si
  input :se
  input :lru_way_c3, width: 12
  input :fill_way_c3, width: 12
  input :hit_wayvld_c3, width: 12
  input :bistordiag_vd_data, width: 26
  input :vuad_evict_c3
  input :wr64_inst_c3
  input :st_to_data_array_c3
  input :vuad_sel_c2
  input :vuad_sel_c2orc3
  input :vuad_sel_c4
  input :vuad_sel_rd
  input :vuad_sel_c2_d1
  input :bistordiag_wr_vd_c4
  input :sel_vd_wr_data_byp
  input :vuad_array_rd_data_c1, width: 26

  wire :valid_rd_byp_c2, width: 12
  wire :valid_rd_c2, width: 12
  wire :valid_byp_c1, width: 12
  wire :valid_byp_c3_in, width: 12
  wire :valid_c1, width: 12
  wire :valid_c2, width: 12
  wire :valid_c3, width: 12
  wire :valid_c4, width: 12
  wire :valid_wr_data_c5, width: 12
  wire :valid_wr_data_c6, width: 12
  wire :dirty_byp_c2_in, width: 12
  wire :dirty_rd_byp_c2, width: 12
  wire :dirty_rd_c2, width: 12
  wire :dirty_byp_c1, width: 12
  wire :dirty_byp_c3_in, width: 12
  wire :dirty_c1, width: 12
  wire :dirty_c2, width: 12
  wire :dirty_c3, width: 12
  wire :dirty_c4, width: 12
  wire :dirty_wr_data_c5, width: 12
  wire :dirty_wr_data_c6, width: 12
  wire :parity_rd_byp_c2, width: 2
  wire :parity_rd_c2, width: 2
  wire :parity_wr_c3, width: 2
  wire :parity_wr_data_c4, width: 2
  wire :parity_wr_data_c5, width: 2
  wire :parity_wr_data_c6, width: 2
  wire :valid_byp_c2c3, width: 12
  wire :valid_byp_c4c5, width: 12
  wire :dirty_byp_c2c3, width: 12
  wire :dirty_byp_c4c5, width: 12
  wire :mux_valid_c1_dout, width: 12
  wire :mux_valid_c1_in0, width: 12
  wire :mux_valid_c1_sel1
  wire :ff_valid_c2_q, width: 12
  wire :ff_valid_c2_si, width: 12
  wire :ff_valid_rd_c2_din, width: 13
  wire :ff_valid_rd_c2_q, width: 13
  wire :ff_valid_rd_c2_si, width: 13
  wire :mux_valid_rd_c2_dout, width: 13
  wire :mux_valid_rd_c2_in0, width: 13
  wire :mux_valid_rd_c2_in1, width: 13
  wire :mux_valid_rd_c2_sel1
  wire :mux_valid_byp_c2c3_dout, width: 12
  wire :mux_valid_byp_c2c3_sel1
  wire :mux_valid_byp_c1_dout, width: 12
  wire :mux_valid_byp_c1_sel1
  wire :parity_vld_rd_d, width: 16
  wire :ff_valid_c3_q, width: 12
  wire :ff_valid_c3_si, width: 12
  wire :parity_vld_wr_z
  wire :parity_vld_wr_d, width: 16
  wire :ff_valid_c4_din, width: 13
  wire :ff_valid_c4_q, width: 13
  wire :ff_valid_c4_si, width: 13
  wire :mux_wr_array_valid_c4_dout, width: 13
  wire :mux_wr_array_valid_c4_in0, width: 13
  wire :mux_wr_array_valid_c4_in1, width: 13
  wire :mux_wr_array_valid_c4_sel0
  wire :mux_valid_byp_c4c5_dout, width: 12
  wire :mux_valid_byp_c4c5_sel1
  wire :ff_valid_wr_c5_din, width: 13
  wire :ff_valid_wr_c5_q, width: 13
  wire :ff_valid_wr_c5_si, width: 13
  wire :ff_valid_wr_c6_din, width: 13
  wire :ff_valid_wr_c6_q, width: 13
  wire :ff_valid_wr_c6_si, width: 13
  wire :mux_dirty_c1_dout, width: 12
  wire :mux_dirty_c1_in0, width: 12
  wire :mux_dirty_c1_sel1
  wire :ff_dirty_c2_q, width: 12
  wire :ff_dirty_c2_si, width: 12
  wire :ff_dirty_rd_c2_din, width: 13
  wire :ff_dirty_rd_c2_q, width: 13
  wire :ff_dirty_rd_c2_si, width: 13
  wire :mux_dirty_rd_c2_dout, width: 13
  wire :mux_dirty_rd_c2_in0, width: 13
  wire :mux_dirty_rd_c2_in1, width: 13
  wire :mux_dirty_rd_c2_sel1
  wire :mux_dirty_byp_c2c3_dout, width: 12
  wire :mux_dirty_byp_c2c3_sel1
  wire :mux_dirty_byp_c1_dout, width: 12
  wire :mux_dirty_byp_c1_sel1
  wire :parity_dir_rd_d, width: 16
  wire :mux_dirty_byp_c2_in_dout, width: 12
  wire :mux_dirty_byp_c2_in_sel0
  wire :ff_dirty_c3_q, width: 12
  wire :ff_dirty_c3_si, width: 12
  wire :parity_dir_wr_z
  wire :parity_dir_wr_d, width: 16
  wire :ff_dirty_c4_din, width: 13
  wire :ff_dirty_c4_q, width: 13
  wire :ff_dirty_c4_si, width: 13
  wire :mux_wr_array_dirty_c4_dout, width: 13
  wire :mux_wr_array_dirty_c4_in0, width: 13
  wire :mux_wr_array_dirty_c4_in1, width: 13
  wire :mux_wr_array_dirty_c4_sel0
  wire :mux_dirty_byp_c4c5_dout, width: 12
  wire :mux_dirty_byp_c4c5_sel1
  wire :ff_dirty_wr_c5_din, width: 13
  wire :ff_dirty_wr_c5_q, width: 13
  wire :ff_dirty_wr_c5_si, width: 13
  wire :ff_dirty_wr_c6_din, width: 13
  wire :ff_dirty_wr_c6_q, width: 13
  wire :ff_dirty_wr_c6_si, width: 13
  wire :diag_rd_vd_out_24_24
  wire :diag_rd_vd_out_25_25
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

  instance :mux_valid_c1, Mux2ds87, SIZE: 12
  port [:mux_valid_c1, :dout] => :mux_valid_c1_dout
  port :mux_valid_c1_in0 => [:mux_valid_c1, :in0]
  port :valid_byp_c1 => [:mux_valid_c1, :in1]
  port :vuad_sel_rd => [:mux_valid_c1, :sel0]
  port :mux_valid_c1_sel1 => [:mux_valid_c1, :sel1]

  instance :ff_valid_c2, DffS6, SIZE: 12
  port :valid_c1 => [:ff_valid_c2, :din]
  port :rclk => [:ff_valid_c2, :clk]
  port [:ff_valid_c2, :q] => :ff_valid_c2_q
  port :se => [:ff_valid_c2, :se]
  port :ff_valid_c2_si => [:ff_valid_c2, :si]

  instance :ff_valid_rd_c2, DffS7, SIZE: 13
  port :ff_valid_rd_c2_din => [:ff_valid_rd_c2, :din]
  port :rclk => [:ff_valid_rd_c2, :clk]
  port [:ff_valid_rd_c2, :q] => :ff_valid_rd_c2_q
  port :se => [:ff_valid_rd_c2, :se]
  port :ff_valid_rd_c2_si => [:ff_valid_rd_c2, :si]

  instance :mux_valid_rd_c2, Mux2ds88, SIZE: 13
  port [:mux_valid_rd_c2, :dout] => :mux_valid_rd_c2_dout
  port :mux_valid_rd_c2_in0 => [:mux_valid_rd_c2, :in0]
  port :mux_valid_rd_c2_in1 => [:mux_valid_rd_c2, :in1]
  port :sel_vd_wr_data_byp => [:mux_valid_rd_c2, :sel0]
  port :mux_valid_rd_c2_sel1 => [:mux_valid_rd_c2, :sel1]

  instance :mux_valid_byp_c2c3, Mux2ds87, SIZE: 12
  port [:mux_valid_byp_c2c3, :dout] => :mux_valid_byp_c2c3_dout
  port :valid_c2 => [:mux_valid_byp_c2c3, :in0]
  port :valid_byp_c3_in => [:mux_valid_byp_c2c3, :in1]
  port :vuad_sel_c2 => [:mux_valid_byp_c2c3, :sel0]
  port :mux_valid_byp_c2c3_sel1 => [:mux_valid_byp_c2c3, :sel1]

  instance :mux_valid_byp_c1, Mux2ds87, SIZE: 12
  port [:mux_valid_byp_c1, :dout] => :mux_valid_byp_c1_dout
  port :valid_byp_c2c3 => [:mux_valid_byp_c1, :in0]
  port :valid_byp_c4c5 => [:mux_valid_byp_c1, :in1]
  port :vuad_sel_c2orc3 => [:mux_valid_byp_c1, :sel0]
  port :mux_valid_byp_c1_sel1 => [:mux_valid_byp_c1, :sel1]

  instance :parity_vld_rd, Zzpar16
  port [:parity_vld_rd, :z] => :valid_rd_parity_c2
  port :parity_vld_rd_d => [:parity_vld_rd, :d]

  instance :ff_valid_c3, DffS6, SIZE: 12
  port :valid_c2 => [:ff_valid_c3, :din]
  port :rclk => [:ff_valid_c3, :clk]
  port [:ff_valid_c3, :q] => :ff_valid_c3_q
  port :se => [:ff_valid_c3, :se]
  port :ff_valid_c3_si => [:ff_valid_c3, :si]

  instance :parity_vld_wr, Zzpar16
  port [:parity_vld_wr, :z] => :parity_vld_wr_z
  port :parity_vld_wr_d => [:parity_vld_wr, :d]

  instance :ff_valid_c4, DffS7, SIZE: 13
  port :ff_valid_c4_din => [:ff_valid_c4, :din]
  port :rclk => [:ff_valid_c4, :clk]
  port [:ff_valid_c4, :q] => :ff_valid_c4_q
  port :se => [:ff_valid_c4, :se]
  port :ff_valid_c4_si => [:ff_valid_c4, :si]

  instance :mux_wr_array_valid_c4, Mux2ds88, SIZE: 13
  port [:mux_wr_array_valid_c4, :dout] => :mux_wr_array_valid_c4_dout
  port :mux_wr_array_valid_c4_in0 => [:mux_wr_array_valid_c4, :in0]
  port :mux_wr_array_valid_c4_in1 => [:mux_wr_array_valid_c4, :in1]
  port :mux_wr_array_valid_c4_sel0 => [:mux_wr_array_valid_c4, :sel0]
  port :bistordiag_wr_vd_c4 => [:mux_wr_array_valid_c4, :sel1]

  instance :mux_valid_byp_c4c5, Mux2ds87, SIZE: 12
  port [:mux_valid_byp_c4c5, :dout] => :mux_valid_byp_c4c5_dout
  port :valid_c4 => [:mux_valid_byp_c4c5, :in0]
  port :valid_wr_data_c5 => [:mux_valid_byp_c4c5, :in1]
  port :vuad_sel_c4 => [:mux_valid_byp_c4c5, :sel0]
  port :mux_valid_byp_c4c5_sel1 => [:mux_valid_byp_c4c5, :sel1]

  instance :ff_valid_wr_c5, DffS7, SIZE: 13
  port :ff_valid_wr_c5_din => [:ff_valid_wr_c5, :din]
  port :rclk => [:ff_valid_wr_c5, :clk]
  port [:ff_valid_wr_c5, :q] => :ff_valid_wr_c5_q
  port :se => [:ff_valid_wr_c5, :se]
  port :ff_valid_wr_c5_si => [:ff_valid_wr_c5, :si]

  instance :ff_valid_wr_c6, DffS7, SIZE: 13
  port :ff_valid_wr_c6_din => [:ff_valid_wr_c6, :din]
  port :rclk => [:ff_valid_wr_c6, :clk]
  port [:ff_valid_wr_c6, :q] => :ff_valid_wr_c6_q
  port :se => [:ff_valid_wr_c6, :se]
  port :ff_valid_wr_c6_si => [:ff_valid_wr_c6, :si]

  instance :mux_dirty_c1, Mux2ds87, SIZE: 12
  port [:mux_dirty_c1, :dout] => :mux_dirty_c1_dout
  port :mux_dirty_c1_in0 => [:mux_dirty_c1, :in0]
  port :dirty_byp_c1 => [:mux_dirty_c1, :in1]
  port :vuad_sel_rd => [:mux_dirty_c1, :sel0]
  port :mux_dirty_c1_sel1 => [:mux_dirty_c1, :sel1]

  instance :ff_dirty_c2, DffS6, SIZE: 12
  port :dirty_c1 => [:ff_dirty_c2, :din]
  port :rclk => [:ff_dirty_c2, :clk]
  port [:ff_dirty_c2, :q] => :ff_dirty_c2_q
  port :se => [:ff_dirty_c2, :se]
  port :ff_dirty_c2_si => [:ff_dirty_c2, :si]

  instance :ff_dirty_rd_c2, DffS7, SIZE: 13
  port :ff_dirty_rd_c2_din => [:ff_dirty_rd_c2, :din]
  port :rclk => [:ff_dirty_rd_c2, :clk]
  port [:ff_dirty_rd_c2, :q] => :ff_dirty_rd_c2_q
  port :se => [:ff_dirty_rd_c2, :se]
  port :ff_dirty_rd_c2_si => [:ff_dirty_rd_c2, :si]

  instance :mux_dirty_rd_c2, Mux2ds88, SIZE: 13
  port [:mux_dirty_rd_c2, :dout] => :mux_dirty_rd_c2_dout
  port :mux_dirty_rd_c2_in0 => [:mux_dirty_rd_c2, :in0]
  port :mux_dirty_rd_c2_in1 => [:mux_dirty_rd_c2, :in1]
  port :sel_vd_wr_data_byp => [:mux_dirty_rd_c2, :sel0]
  port :mux_dirty_rd_c2_sel1 => [:mux_dirty_rd_c2, :sel1]

  instance :mux_dirty_byp_c2c3, Mux2ds87, SIZE: 12
  port [:mux_dirty_byp_c2c3, :dout] => :mux_dirty_byp_c2c3_dout
  port :dirty_c2 => [:mux_dirty_byp_c2c3, :in0]
  port :dirty_byp_c3_in => [:mux_dirty_byp_c2c3, :in1]
  port :vuad_sel_c2 => [:mux_dirty_byp_c2c3, :sel0]
  port :mux_dirty_byp_c2c3_sel1 => [:mux_dirty_byp_c2c3, :sel1]

  instance :mux_dirty_byp_c1, Mux2ds87, SIZE: 12
  port [:mux_dirty_byp_c1, :dout] => :mux_dirty_byp_c1_dout
  port :dirty_byp_c2c3 => [:mux_dirty_byp_c1, :in0]
  port :dirty_byp_c4c5 => [:mux_dirty_byp_c1, :in1]
  port :vuad_sel_c2orc3 => [:mux_dirty_byp_c1, :sel0]
  port :mux_dirty_byp_c1_sel1 => [:mux_dirty_byp_c1, :sel1]

  instance :parity_dir_rd, Zzpar16
  port [:parity_dir_rd, :z] => :dirty_rd_parity_c2
  port :parity_dir_rd_d => [:parity_dir_rd, :d]

  instance :mux_dirty_byp_c2_in, Mux2ds87, SIZE: 12
  port [:mux_dirty_byp_c2_in, :dout] => :mux_dirty_byp_c2_in_dout
  port :dirty_c2 => [:mux_dirty_byp_c2_in, :in0]
  port :dirty_byp_c3_in => [:mux_dirty_byp_c2_in, :in1]
  port :mux_dirty_byp_c2_in_sel0 => [:mux_dirty_byp_c2_in, :sel0]
  port :vuad_sel_c2_d1 => [:mux_dirty_byp_c2_in, :sel1]

  instance :ff_dirty_c3, DffS6, SIZE: 12
  port :dirty_byp_c2_in => [:ff_dirty_c3, :din]
  port :rclk => [:ff_dirty_c3, :clk]
  port [:ff_dirty_c3, :q] => :ff_dirty_c3_q
  port :se => [:ff_dirty_c3, :se]
  port :ff_dirty_c3_si => [:ff_dirty_c3, :si]

  instance :parity_dir_wr, Zzpar16
  port [:parity_dir_wr, :z] => :parity_dir_wr_z
  port :parity_dir_wr_d => [:parity_dir_wr, :d]

  instance :ff_dirty_c4, DffS7, SIZE: 13
  port :ff_dirty_c4_din => [:ff_dirty_c4, :din]
  port :rclk => [:ff_dirty_c4, :clk]
  port [:ff_dirty_c4, :q] => :ff_dirty_c4_q
  port :se => [:ff_dirty_c4, :se]
  port :ff_dirty_c4_si => [:ff_dirty_c4, :si]

  instance :mux_wr_array_dirty_c4, Mux2ds88, SIZE: 13
  port [:mux_wr_array_dirty_c4, :dout] => :mux_wr_array_dirty_c4_dout
  port :mux_wr_array_dirty_c4_in0 => [:mux_wr_array_dirty_c4, :in0]
  port :mux_wr_array_dirty_c4_in1 => [:mux_wr_array_dirty_c4, :in1]
  port :mux_wr_array_dirty_c4_sel0 => [:mux_wr_array_dirty_c4, :sel0]
  port :bistordiag_wr_vd_c4 => [:mux_wr_array_dirty_c4, :sel1]

  instance :mux_dirty_byp_c4c5, Mux2ds87, SIZE: 12
  port [:mux_dirty_byp_c4c5, :dout] => :mux_dirty_byp_c4c5_dout
  port :dirty_c4 => [:mux_dirty_byp_c4c5, :in0]
  port :dirty_wr_data_c5 => [:mux_dirty_byp_c4c5, :in1]
  port :vuad_sel_c4 => [:mux_dirty_byp_c4c5, :sel0]
  port :mux_dirty_byp_c4c5_sel1 => [:mux_dirty_byp_c4c5, :sel1]

  instance :ff_dirty_wr_c5, DffS7, SIZE: 13
  port :ff_dirty_wr_c5_din => [:ff_dirty_wr_c5, :din]
  port :rclk => [:ff_dirty_wr_c5, :clk]
  port [:ff_dirty_wr_c5, :q] => :ff_dirty_wr_c5_q
  port :se => [:ff_dirty_wr_c5, :se]
  port :ff_dirty_wr_c5_si => [:ff_dirty_wr_c5, :si]

  instance :ff_dirty_wr_c6, DffS7, SIZE: 13
  port :ff_dirty_wr_c6_din => [:ff_dirty_wr_c6, :din]
  port :rclk => [:ff_dirty_wr_c6, :clk]
  port [:ff_dirty_wr_c6, :q] => :ff_dirty_wr_c6_q
  port :se => [:ff_dirty_wr_c6, :se]
  port :ff_dirty_wr_c6_si => [:ff_dirty_wr_c6, :si]

  behavior do
    vuad_dp_valid_c2 <= valid_c2
    valid_byp_c3_in <= ((valid_c3 | fill_way_c3) & (~((vuad_evict_c3.replicate(12) & lru_way_c3) | (wr64_inst_c3.replicate(12) & hit_wayvld_c3))))
    dirty_byp_c3_in <= ((dirty_c3 | (st_to_data_array_c3.replicate(12) & hit_wayvld_c3)) & (~((vuad_evict_c3.replicate(12) & lru_way_c3) | (wr64_inst_c3.replicate(12) & hit_wayvld_c3))))
    dirty_evict_c3 <= (vuad_evict_c3 & reduce_or((lru_way_c3 & dirty_c3)))
    valid_c1 <= mux_valid_c1_dout
    mux_valid_c1_in0 <= vuad_array_rd_data_c1[24..13]
    mux_valid_c1_sel1 <= (~vuad_sel_rd)
    valid_c2 <= ff_valid_c2_q
    ff_valid_c2_si <= lit(0, width: 12)
    ff_valid_rd_c2_din <= cat(vuad_array_rd_data_c1[25], vuad_array_rd_data_c1[24..13])
    valid_rd_byp_c2 <= ff_valid_rd_c2_q[11..0]
    ff_valid_rd_c2_si <= lit(0, width: 13)
    valid_rd_c2 <= mux_valid_rd_c2_dout[11..0]
    mux_valid_rd_c2_in0 <= cat(parity_wr_data_c6_1_1, valid_wr_data_c6)
    mux_valid_rd_c2_in1 <= cat(parity_rd_byp_c2_1_1, valid_rd_byp_c2)
    mux_valid_rd_c2_sel1 <= (~sel_vd_wr_data_byp)
    valid_byp_c2c3 <= mux_valid_byp_c2c3_dout
    mux_valid_byp_c2c3_sel1 <= (~vuad_sel_c2)
    valid_byp_c1 <= mux_valid_byp_c1_dout
    mux_valid_byp_c1_sel1 <= (~vuad_sel_c2orc3)
    parity_vld_rd_d <= cat(lit(0, width: 3), parity_rd_c2_1_1, valid_rd_c2)
    valid_c3 <= ff_valid_c3_q
    ff_valid_c3_si <= lit(0, width: 12)
    parity_vld_wr_d <= cat(lit(0, width: 4), valid_byp_c3_in)
    ff_valid_c4_din <= cat(parity_vld_wr_z, valid_byp_c3_in)
    valid_c4 <= ff_valid_c4_q[11..0]
    ff_valid_c4_si <= lit(0, width: 13)
    mux_wr_array_valid_c4_in0 <= cat(parity_wr_data_c4_1_1, valid_c4)
    mux_wr_array_valid_c4_in1 <= bistordiag_vd_data[25..13]
    mux_wr_array_valid_c4_sel0 <= (~bistordiag_wr_vd_c4)
    valid_byp_c4c5 <= mux_valid_byp_c4c5_dout
    mux_valid_byp_c4c5_sel1 <= (~vuad_sel_c4)
    ff_valid_wr_c5_din <= cat(parity_wr_data_c4_1_1, valid_c4)
    valid_wr_data_c5 <= ff_valid_wr_c5_q[11..0]
    ff_valid_wr_c5_si <= lit(0, width: 13)
    ff_valid_wr_c6_din <= cat(parity_wr_data_c5_1_1, valid_wr_data_c5)
    valid_wr_data_c6 <= ff_valid_wr_c6_q[11..0]
    ff_valid_wr_c6_si <= lit(0, width: 13)
    dirty_c1 <= mux_dirty_c1_dout
    mux_dirty_c1_in0 <= vuad_array_rd_data_c1[11..0]
    mux_dirty_c1_sel1 <= (~vuad_sel_rd)
    dirty_c2 <= ff_dirty_c2_q
    ff_dirty_c2_si <= lit(0, width: 12)
    ff_dirty_rd_c2_din <= cat(vuad_array_rd_data_c1[12], vuad_array_rd_data_c1[11..0])
    dirty_rd_byp_c2 <= ff_dirty_rd_c2_q[11..0]
    ff_dirty_rd_c2_si <= lit(0, width: 13)
    dirty_rd_c2 <= mux_dirty_rd_c2_dout[11..0]
    mux_dirty_rd_c2_in0 <= cat(parity_wr_data_c6_0_0, dirty_wr_data_c6)
    mux_dirty_rd_c2_in1 <= cat(parity_rd_byp_c2_0_0, dirty_rd_byp_c2)
    mux_dirty_rd_c2_sel1 <= (~sel_vd_wr_data_byp)
    dirty_byp_c2c3 <= mux_dirty_byp_c2c3_dout
    mux_dirty_byp_c2c3_sel1 <= (~vuad_sel_c2)
    dirty_byp_c1 <= mux_dirty_byp_c1_dout
    mux_dirty_byp_c1_sel1 <= (~vuad_sel_c2orc3)
    parity_dir_rd_d <= cat(lit(0, width: 3), parity_rd_c2_0_0, dirty_rd_c2)
    dirty_byp_c2_in <= mux_dirty_byp_c2_in_dout
    mux_dirty_byp_c2_in_sel0 <= (~vuad_sel_c2_d1)
    dirty_c3 <= ff_dirty_c3_q
    ff_dirty_c3_si <= lit(0, width: 12)
    parity_dir_wr_d <= cat(lit(0, width: 4), dirty_byp_c3_in)
    ff_dirty_c4_din <= cat(parity_dir_wr_z, dirty_byp_c3_in)
    dirty_c4 <= ff_dirty_c4_q[11..0]
    ff_dirty_c4_si <= lit(0, width: 13)
    mux_wr_array_dirty_c4_in0 <= cat(parity_wr_data_c4_0_0, dirty_c4)
    mux_wr_array_dirty_c4_in1 <= bistordiag_vd_data[12..0]
    mux_wr_array_dirty_c4_sel0 <= (~bistordiag_wr_vd_c4)
    dirty_byp_c4c5 <= mux_dirty_byp_c4c5_dout
    mux_dirty_byp_c4c5_sel1 <= (~vuad_sel_c4)
    ff_dirty_wr_c5_din <= cat(parity_wr_data_c4_0_0, dirty_c4)
    dirty_wr_data_c5 <= ff_dirty_wr_c5_q[11..0]
    ff_dirty_wr_c5_si <= lit(0, width: 13)
    ff_dirty_wr_c6_din <= cat(parity_wr_data_c5_0_0, dirty_wr_data_c5)
    dirty_wr_data_c6 <= ff_dirty_wr_c6_q[11..0]
    ff_dirty_wr_c6_si <= lit(0, width: 13)
    diag_rd_vd_out_24_24 <= parity_rd_c2_0_0
    diag_rd_vd_out_25_25 <= parity_rd_c2_1_1
    diag_rd_vd_out <= cat(diag_rd_vd_out_25_25, diag_rd_vd_out_24_24, valid_rd_c2, dirty_rd_c2)
    parity_rd_byp_c2_0_0 <= ff_dirty_rd_c2_q[12]
    parity_rd_byp_c2_1_1 <= ff_valid_rd_c2_q[12]
    parity_rd_byp_c2 <= cat(parity_rd_byp_c2_1_1, parity_rd_byp_c2_0_0)
    parity_rd_c2_0_0 <= mux_dirty_rd_c2_dout[12]
    parity_rd_c2_1_1 <= mux_valid_rd_c2_dout[12]
    parity_rd_c2 <= cat(parity_rd_c2_1_1, parity_rd_c2_0_0)
    parity_wr_c3 <= cat(parity_vld_wr_z, parity_dir_wr_z)
    parity_wr_data_c4_0_0 <= ff_dirty_c4_q[12]
    parity_wr_data_c4_1_1 <= ff_valid_c4_q[12]
    parity_wr_data_c4 <= cat(parity_wr_data_c4_1_1, parity_wr_data_c4_0_0)
    vuad_array_wr_data_c4 <= cat(mux_wr_array_valid_c4_dout, mux_wr_array_dirty_c4_dout)
    parity_wr_data_c5_0_0 <= ff_dirty_wr_c5_q[12]
    parity_wr_data_c5_1_1 <= ff_valid_wr_c5_q[12]
    parity_wr_data_c5 <= cat(parity_wr_data_c5_1_1, parity_wr_data_c5_0_0)
    parity_wr_data_c6_0_0 <= ff_dirty_wr_c6_q[12]
    parity_wr_data_c6_1_1 <= ff_valid_wr_c6_q[12]
    parity_wr_data_c6 <= cat(parity_wr_data_c6_1_1, parity_wr_data_c6_0_0)
    so <= lit(0, width: 1)
  end
end
