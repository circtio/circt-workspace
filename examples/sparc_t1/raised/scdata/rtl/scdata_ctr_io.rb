# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: scdata_ctr_io.v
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

# design/sys/iop/scdata/rtl/scdata_ctr_io.v:22 (fixed configuration)
class ScdataCtrIo < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "scdata_ctr_io"
  end

  output :so
  output :scdata_sctag_decc_c6_ctr, width: 156
  output :scdata_decc_out_c6, width: 624
  output :cache_decc_in_c3, width: 624
  output :cache_col_offset_c3, width: 4
  output :cache_word_en_c3, width: 16
  output :cache_way_sel_c3_0, width: 12
  output :cache_set_c3_0, width: 10
  output :cache_wr_en_c3_0
  output :cache_way_sel_c3_1, width: 12
  output :cache_set_c3_1, width: 10
  output :cache_wr_en_c3_1
  output :cache_way_sel_c3_2, width: 12
  output :cache_set_c3_2, width: 10
  output :cache_wr_en_c3_2
  output :cache_way_sel_c3_3, width: 12
  output :cache_set_c3_3, width: 10
  output :cache_wr_en_c3_3
  input :sctag_scdata_way_sel_c2_buf, width: 12
  input :sctag_scdata_rd_wr_c2_buf
  input :sctag_scdata_set_c2_buf, width: 10
  input :sctag_scdata_col_offset_c2_buf, width: 4
  input :sctag_scdata_word_en_c2_buf, width: 16
  input :sctag_scdata_fbrd_c3_buf
  input :scbuf_scdata_fbdecc_c5, width: 624
  input :sctag_scdata_fb_hit_c3_buf
  input :sctag_scdata_stdecc_c2_buf, width: 78
  input :cache_decc_out_c5, width: 624
  input :rclk
  input :se
  input :si

  wire :cache_way_sel_c3, width: 12
  wire :cache_set_c3, width: 10
  wire :cache_wr_en_c3
  wire :st_decc_out_c3, width: 78
  wire :scdata_sctag_decc_c5, width: 156
  wire :sel_decc_c5_23
  wire :decc_c5_01, width: 156
  wire :decc_c5_23, width: 156
  wire :cache_col_offset_c4, width: 4
  wire :cache_col_offset_c5, width: 4
  wire :cache_sel_fbdecc_c4
  wire :cache_sel_fbdecc_c5
  wire :cache_fb_hit_c4
  wire :cache_fb_hit_c5
  wire :rd_decc_out_c5, width: 624
  wire :scdata_decc_out_c5, width: 624
  wire :ff_cache_way_sel_c3_q, width: 12
  wire :ff_cache_way_sel_c3_si, width: 12
  wire :ff_cache_set_c3_q, width: 10
  wire :ff_cache_set_c3_si, width: 10
  wire :ff_cache_col_offset_c3_q, width: 4
  wire :ff_cache_col_offset_c3_si, width: 4
  wire :ff_cache_col_offset_c4_q, width: 4
  wire :ff_cache_col_offset_c4_si, width: 4
  wire :ff_cache_col_offset_c5_q, width: 4
  wire :ff_cache_col_offset_c5_si, width: 4
  wire :ff_cache_word_en_c3_q, width: 16
  wire :ff_cache_word_en_c3_si, width: 16
  wire :ff_cache_wr_en_c3_din
  wire :ff_cache_wr_en_c3_si
  wire :ff_cache_sel_fbdecc_c4_si
  wire :ff_cache_sel_fbdecc_c5_si
  wire :ff_cache_fb_hit_c4_si
  wire :ff_cache_fb_hit_c5_si
  wire :ff_st_decc_out_c3_q, width: 78
  wire :ff_st_decc_out_c3_si, width: 78
  wire :mux_cache_decc_in_c3_dout, width: 624
  wire :mux_cache_decc_in_c3_in0, width: 624
  wire :mux_cache_decc_in_c3_sel0
  wire :ff_scdata_sctag_decc_c6_q, width: 156
  wire :ff_scdata_sctag_decc_c6_si, width: 156
  wire :mux_rd_decc_out_c5_dout, width: 624
  wire :mux_rd_decc_out_c5_sel0
  wire :ff_scdata_decc_out_c6_q, width: 624
  wire :ff_scdata_decc_out_c6_si, width: 624
  wire :mux_decc_c5_01_dout, width: 156
  wire :mux_decc_c5_01_in0, width: 156
  wire :mux_decc_c5_01_in1, width: 156
  wire :mux_decc_c5_01_sel0
  wire :mux_decc_c5_01_sel1
  wire :mux_decc_c5_23_dout, width: 156
  wire :mux_decc_c5_23_in0, width: 156
  wire :mux_decc_c5_23_in1, width: 156
  wire :mux_decc_c5_23_sel0
  wire :mux_decc_c5_23_sel1
  wire :mux_scdata_sctag_decc_c5_dout, width: 156
  wire :mux_scdata_sctag_decc_c5_sel0

  instance :ff_cache_way_sel_c3, DffS6, SIZE: 12
  port :sctag_scdata_way_sel_c2_buf => [:ff_cache_way_sel_c3, :din]
  port :rclk => [:ff_cache_way_sel_c3, :clk]
  port [:ff_cache_way_sel_c3, :q] => :ff_cache_way_sel_c3_q
  port :se => [:ff_cache_way_sel_c3, :se]
  port :ff_cache_way_sel_c3_si => [:ff_cache_way_sel_c3, :si]

  instance :ff_cache_set_c3, DffS80, SIZE: 10
  port :sctag_scdata_set_c2_buf => [:ff_cache_set_c3, :din]
  port :rclk => [:ff_cache_set_c3, :clk]
  port [:ff_cache_set_c3, :q] => :ff_cache_set_c3_q
  port :se => [:ff_cache_set_c3, :se]
  port :ff_cache_set_c3_si => [:ff_cache_set_c3, :si]

  instance :ff_cache_col_offset_c3, DffS73, SIZE: 4
  port :sctag_scdata_col_offset_c2_buf => [:ff_cache_col_offset_c3, :din]
  port :rclk => [:ff_cache_col_offset_c3, :clk]
  port [:ff_cache_col_offset_c3, :q] => :ff_cache_col_offset_c3_q
  port :se => [:ff_cache_col_offset_c3, :se]
  port :ff_cache_col_offset_c3_si => [:ff_cache_col_offset_c3, :si]

  instance :ff_cache_col_offset_c4, DffS73, SIZE: 4
  port :cache_col_offset_c3 => [:ff_cache_col_offset_c4, :din]
  port :rclk => [:ff_cache_col_offset_c4, :clk]
  port [:ff_cache_col_offset_c4, :q] => :ff_cache_col_offset_c4_q
  port :se => [:ff_cache_col_offset_c4, :se]
  port :ff_cache_col_offset_c4_si => [:ff_cache_col_offset_c4, :si]

  instance :ff_cache_col_offset_c5, DffS73, SIZE: 4
  port :cache_col_offset_c4 => [:ff_cache_col_offset_c5, :din]
  port :rclk => [:ff_cache_col_offset_c5, :clk]
  port [:ff_cache_col_offset_c5, :q] => :ff_cache_col_offset_c5_q
  port :se => [:ff_cache_col_offset_c5, :se]
  port :ff_cache_col_offset_c5_si => [:ff_cache_col_offset_c5, :si]

  instance :ff_cache_word_en_c3, DffS66, SIZE: 16
  port :sctag_scdata_word_en_c2_buf => [:ff_cache_word_en_c3, :din]
  port :rclk => [:ff_cache_word_en_c3, :clk]
  port [:ff_cache_word_en_c3, :q] => :ff_cache_word_en_c3_q
  port :se => [:ff_cache_word_en_c3, :se]
  port :ff_cache_word_en_c3_si => [:ff_cache_word_en_c3, :si]

  instance :ff_cache_wr_en_c3, DffS0, SIZE: 1
  port :ff_cache_wr_en_c3_din => [:ff_cache_wr_en_c3, :din]
  port :rclk => [:ff_cache_wr_en_c3, :clk]
  port [:ff_cache_wr_en_c3, :q] => :cache_wr_en_c3
  port :se => [:ff_cache_wr_en_c3, :se]
  port :ff_cache_wr_en_c3_si => [:ff_cache_wr_en_c3, :si]

  instance :ff_cache_sel_fbdecc_c4, DffS0, SIZE: 1
  port :sctag_scdata_fbrd_c3_buf => [:ff_cache_sel_fbdecc_c4, :din]
  port :rclk => [:ff_cache_sel_fbdecc_c4, :clk]
  port [:ff_cache_sel_fbdecc_c4, :q] => :cache_sel_fbdecc_c4
  port :se => [:ff_cache_sel_fbdecc_c4, :se]
  port :ff_cache_sel_fbdecc_c4_si => [:ff_cache_sel_fbdecc_c4, :si]

  instance :ff_cache_sel_fbdecc_c5, DffS0, SIZE: 1
  port :cache_sel_fbdecc_c4 => [:ff_cache_sel_fbdecc_c5, :din]
  port :rclk => [:ff_cache_sel_fbdecc_c5, :clk]
  port [:ff_cache_sel_fbdecc_c5, :q] => :cache_sel_fbdecc_c5
  port :se => [:ff_cache_sel_fbdecc_c5, :se]
  port :ff_cache_sel_fbdecc_c5_si => [:ff_cache_sel_fbdecc_c5, :si]

  instance :ff_cache_fb_hit_c4, DffS0, SIZE: 1
  port :sctag_scdata_fb_hit_c3_buf => [:ff_cache_fb_hit_c4, :din]
  port :rclk => [:ff_cache_fb_hit_c4, :clk]
  port [:ff_cache_fb_hit_c4, :q] => :cache_fb_hit_c4
  port :se => [:ff_cache_fb_hit_c4, :se]
  port :ff_cache_fb_hit_c4_si => [:ff_cache_fb_hit_c4, :si]

  instance :ff_cache_fb_hit_c5, DffS0, SIZE: 1
  port :cache_fb_hit_c4 => [:ff_cache_fb_hit_c5, :din]
  port :rclk => [:ff_cache_fb_hit_c5, :clk]
  port [:ff_cache_fb_hit_c5, :q] => :cache_fb_hit_c5
  port :se => [:ff_cache_fb_hit_c5, :se]
  port :ff_cache_fb_hit_c5_si => [:ff_cache_fb_hit_c5, :si]

  instance :ff_st_decc_out_c3, DffS68, SIZE: 78
  port :sctag_scdata_stdecc_c2_buf => [:ff_st_decc_out_c3, :din]
  port :rclk => [:ff_st_decc_out_c3, :clk]
  port [:ff_st_decc_out_c3, :q] => :ff_st_decc_out_c3_q
  port :se => [:ff_st_decc_out_c3, :se]
  port :ff_st_decc_out_c3_si => [:ff_st_decc_out_c3, :si]

  instance :mux_cache_decc_in_c3, Mux2ds70, SIZE: 624
  port [:mux_cache_decc_in_c3, :dout] => :mux_cache_decc_in_c3_dout
  port :mux_cache_decc_in_c3_in0 => [:mux_cache_decc_in_c3, :in0]
  port :scbuf_scdata_fbdecc_c5 => [:mux_cache_decc_in_c3, :in1]
  port :mux_cache_decc_in_c3_sel0 => [:mux_cache_decc_in_c3, :sel0]
  port :cache_sel_fbdecc_c5 => [:mux_cache_decc_in_c3, :sel1]

  instance :ff_scdata_sctag_decc_c6, DffS69, SIZE: 156
  port :scdata_sctag_decc_c5 => [:ff_scdata_sctag_decc_c6, :din]
  port :rclk => [:ff_scdata_sctag_decc_c6, :clk]
  port [:ff_scdata_sctag_decc_c6, :q] => :ff_scdata_sctag_decc_c6_q
  port :se => [:ff_scdata_sctag_decc_c6, :se]
  port :ff_scdata_sctag_decc_c6_si => [:ff_scdata_sctag_decc_c6, :si]

  instance :mux_rd_decc_out_c5, Mux2ds70, SIZE: 624
  port [:mux_rd_decc_out_c5, :dout] => :mux_rd_decc_out_c5_dout
  port :cache_decc_out_c5 => [:mux_rd_decc_out_c5, :in0]
  port :scbuf_scdata_fbdecc_c5 => [:mux_rd_decc_out_c5, :in1]
  port :mux_rd_decc_out_c5_sel0 => [:mux_rd_decc_out_c5, :sel0]
  port :cache_fb_hit_c5 => [:mux_rd_decc_out_c5, :sel1]

  instance :ff_scdata_decc_out_c6, DffS72, SIZE: 624
  port :scdata_decc_out_c5 => [:ff_scdata_decc_out_c6, :din]
  port :rclk => [:ff_scdata_decc_out_c6, :clk]
  port [:ff_scdata_decc_out_c6, :q] => :ff_scdata_decc_out_c6_q
  port :se => [:ff_scdata_decc_out_c6, :se]
  port :ff_scdata_decc_out_c6_si => [:ff_scdata_decc_out_c6, :si]

  instance :mux_decc_c5_01, Mux2ds81, SIZE: 156
  port [:mux_decc_c5_01, :dout] => :mux_decc_c5_01_dout
  port :mux_decc_c5_01_in0 => [:mux_decc_c5_01, :in0]
  port :mux_decc_c5_01_in1 => [:mux_decc_c5_01, :in1]
  port :mux_decc_c5_01_sel0 => [:mux_decc_c5_01, :sel0]
  port :mux_decc_c5_01_sel1 => [:mux_decc_c5_01, :sel1]

  instance :mux_decc_c5_23, Mux2ds81, SIZE: 156
  port [:mux_decc_c5_23, :dout] => :mux_decc_c5_23_dout
  port :mux_decc_c5_23_in0 => [:mux_decc_c5_23, :in0]
  port :mux_decc_c5_23_in1 => [:mux_decc_c5_23, :in1]
  port :mux_decc_c5_23_sel0 => [:mux_decc_c5_23, :sel0]
  port :mux_decc_c5_23_sel1 => [:mux_decc_c5_23, :sel1]

  instance :mux_scdata_sctag_decc_c5, Mux2ds81, SIZE: 156
  port [:mux_scdata_sctag_decc_c5, :dout] => :mux_scdata_sctag_decc_c5_dout
  port :decc_c5_01 => [:mux_scdata_sctag_decc_c5, :in0]
  port :decc_c5_23 => [:mux_scdata_sctag_decc_c5, :in1]
  port :mux_scdata_sctag_decc_c5_sel0 => [:mux_scdata_sctag_decc_c5, :sel0]
  port :sel_decc_c5_23 => [:mux_scdata_sctag_decc_c5, :sel1]

  behavior do
    cache_way_sel_c3_0 <= cache_way_sel_c3
    cache_way_sel_c3_1 <= cache_way_sel_c3
    cache_way_sel_c3_2 <= cache_way_sel_c3
    cache_way_sel_c3_3 <= cache_way_sel_c3
    cache_set_c3_0 <= cache_set_c3
    cache_set_c3_1 <= cache_set_c3
    cache_set_c3_2 <= cache_set_c3
    cache_set_c3_3 <= cache_set_c3
    cache_wr_en_c3_0 <= cache_wr_en_c3
    cache_wr_en_c3_1 <= cache_wr_en_c3
    cache_wr_en_c3_2 <= cache_wr_en_c3
    cache_wr_en_c3_3 <= cache_wr_en_c3
    scdata_decc_out_c5 <= rd_decc_out_c5
    sel_decc_c5_23 <= (cache_col_offset_c5[3] | cache_col_offset_c5[2])
    cache_way_sel_c3 <= ff_cache_way_sel_c3_q
    ff_cache_way_sel_c3_si <= lit(0, width: 12)
    cache_set_c3 <= ff_cache_set_c3_q
    ff_cache_set_c3_si <= lit(0, width: 10)
    cache_col_offset_c3 <= ff_cache_col_offset_c3_q
    ff_cache_col_offset_c3_si <= lit(0, width: 4)
    cache_col_offset_c4 <= ff_cache_col_offset_c4_q
    ff_cache_col_offset_c4_si <= lit(0, width: 4)
    cache_col_offset_c5 <= ff_cache_col_offset_c5_q
    ff_cache_col_offset_c5_si <= lit(0, width: 4)
    cache_word_en_c3 <= ff_cache_word_en_c3_q
    ff_cache_word_en_c3_si <= lit(0, width: 16)
    ff_cache_wr_en_c3_din <= (~sctag_scdata_rd_wr_c2_buf)
    ff_cache_wr_en_c3_si <= lit(0, width: 1)
    ff_cache_sel_fbdecc_c4_si <= lit(0, width: 1)
    ff_cache_sel_fbdecc_c5_si <= lit(0, width: 1)
    ff_cache_fb_hit_c4_si <= lit(0, width: 1)
    ff_cache_fb_hit_c5_si <= lit(0, width: 1)
    st_decc_out_c3 <= ff_st_decc_out_c3_q
    ff_st_decc_out_c3_si <= lit(0, width: 78)
    cache_decc_in_c3 <= mux_cache_decc_in_c3_dout
    mux_cache_decc_in_c3_in0 <= st_decc_out_c3.replicate(8)
    mux_cache_decc_in_c3_sel0 <= (~cache_sel_fbdecc_c5)
    scdata_sctag_decc_c6_ctr <= ff_scdata_sctag_decc_c6_q
    ff_scdata_sctag_decc_c6_si <= lit(0, width: 156)
    rd_decc_out_c5 <= mux_rd_decc_out_c5_dout
    mux_rd_decc_out_c5_sel0 <= (~cache_fb_hit_c5)
    scdata_decc_out_c6 <= ff_scdata_decc_out_c6_q
    ff_scdata_decc_out_c6_si <= lit(0, width: 624)
    decc_c5_01 <= mux_decc_c5_01_dout
    mux_decc_c5_01_in0 <= rd_decc_out_c5[155..0]
    mux_decc_c5_01_in1 <= rd_decc_out_c5[311..156]
    mux_decc_c5_01_sel0 <= cache_col_offset_c5[0]
    mux_decc_c5_01_sel1 <= (~cache_col_offset_c5[0])
    decc_c5_23 <= mux_decc_c5_23_dout
    mux_decc_c5_23_in0 <= rd_decc_out_c5[467..312]
    mux_decc_c5_23_in1 <= rd_decc_out_c5[623..468]
    mux_decc_c5_23_sel0 <= cache_col_offset_c5[2]
    mux_decc_c5_23_sel1 <= (~cache_col_offset_c5[2])
    scdata_sctag_decc_c5 <= mux_scdata_sctag_decc_c5_dout
    mux_scdata_sctag_decc_c5_sel0 <= (~sel_decc_c5_23)
    so <= lit(0, width: 1)
  end
end
