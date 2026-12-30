# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: scdata_subbank.v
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

# design/sys/iop/scdata/rtl/scdata_subbank.v:21 (fixed configuration)
class ScdataSubbank < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "scdata_subbank"
  end

  output :scdata_scbuf_decc_c6_top_buf, width: 156
  output :scdata_scbuf_decc_c6_bot_buf, width: 156
  output :scbuf_scdata_fbdecc_top_buf, width: 156
  output :scbuf_scdata_fbdecc_bot_buf, width: 156
  output :l2d_fuse_data_out
  output :decc_out, width: 156
  output :se_buf
  output :so
  input :wr_en
  input :word_en, width: 4
  input :set, width: 10
  input :sehold
  input :se
  input :scdata_scbuf_decc_top, width: 156
  input :scdata_scbuf_decc_bot, width: 156
  input :scbuf_scdata_fbdecc_top, width: 156
  input :scbuf_scdata_fbdecc_bot, width: 156
  input :rclk
  input :mem_write_disable
  input :fuse_read_data_in
  input :fuse_l2d_wren, width: 6
  input :fuse_l2d_rid, width: 3
  input :fuse_l2d_rden
  input :fuse_l2d_data_in
  input :efc_scdata_fuse_clk2
  input :efc_scdata_fuse_clk1
  input :decc_in, width: 156
  input :col_offset
  input :arst_l
  input :way_sel, width: 12
  input :si

  wire :way_sel_buf_1, width: 12
  wire :way_sel_buf_2, width: 12
  wire :fuse_l2d_wren_buf_1, width: 6
  wire :fuse_l2d_wren_buf_2, width: 6
  wire :arst_l_buf_1
  wire :arst_l_buf_2
  wire :col_offset_buf_1
  wire :col_offset_buf_2
  wire :decc_in_buf_1, width: 156
  wire :decc_in_buf_2, width: 156
  wire :decc_out_0, width: 156
  wire :decc_out_1, width: 156
  wire :fuse_clk1_buf_1
  wire :fuse_clk1_buf_2
  wire :fuse_clk2_buf_1
  wire :fuse_clk2_buf_2
  wire :fuse_l2d_data_in_buf_1
  wire :fuse_l2d_data_in_buf_2
  wire :fuse_l2d_rden_buf_1
  wire :fuse_l2d_rden_buf_2
  wire :fuse_l2d_rid_buf_1, width: 3
  wire :fuse_l2d_rid_buf_2, width: 3
  wire :l2d_fuse_data_out_1
  wire :l2d_fuse_data_out_2
  wire :mem_write_disable_buf_1
  wire :mem_write_disable_buf_2
  wire :scan_out_1
  wire :scan_out_2
  wire :scbuf_scdata_fbdecc_bot_buf_0, width: 156
  wire :scbuf_scdata_fbdecc_bot_buf_1, width: 156
  wire :scbuf_scdata_fbdecc_top_buf_0, width: 156
  wire :scbuf_scdata_fbdecc_top_buf_1, width: 156
  wire :scdata_scbuf_decc_bot_buf_1, width: 156
  wire :scdata_scbuf_decc_bot_buf_2, width: 156
  wire :scdata_scbuf_decc_top_buf_1, width: 156
  wire :scdata_scbuf_decc_top_buf_2, width: 156
  wire :se_buf_1
  wire :se_buf_2
  wire :sehold_buf_1
  wire :sehold_buf_2
  wire :set_buf_1, width: 10
  wire :set_buf_2, width: 10
  wire :word_en_buf_1, width: 4
  wire :word_en_buf_2, width: 4
  wire :wr_en_buf_1
  wire :wr_en_buf_2
  wire :data_array_0_scdata_scbuf_decc_top_buf, width: 156
  wire :data_array_0_scdata_scbuf_decc_bot_buf, width: 156
  wire :data_array_0_scbuf_scdata_fbdecc_top_buf, width: 156
  wire :data_array_0_scbuf_scdata_fbdecc_bot_buf, width: 156
  wire :data_array_0_decc_out, width: 156
  wire :data_array_0_way_sel, width: 12
  wire :data_array_0_fuse_l2d_wren, width: 6
  wire :data_array_0_decc_read_in, width: 156
  wire :data_array_1_word_en_buf, width: 4
  wire :data_array_1_way_sel_buf, width: 12
  wire :data_array_1_set_buf, width: 10
  wire :data_array_1_scdata_scbuf_decc_top_buf, width: 156
  wire :data_array_1_scdata_scbuf_decc_bot_buf, width: 156
  wire :data_array_1_scbuf_scdata_fbdecc_top_buf, width: 156
  wire :data_array_1_scbuf_scdata_fbdecc_bot_buf, width: 156
  wire :data_array_1_decc_out, width: 156
  wire :data_array_1_decc_in_buf, width: 156
  wire :data_array_1_fuse_l2d_rid_buf, width: 3
  wire :data_array_1_fuse_l2d_wren_buf, width: 6
  wire :data_array_1_way_sel, width: 12
  wire :data_array_1_fuse_l2d_wren, width: 6
  wire :data_array_2_word_en_buf, width: 4
  wire :data_array_2_way_sel_buf, width: 12
  wire :data_array_2_set_buf, width: 10
  wire :data_array_2_scdata_scbuf_decc_top_buf, width: 156
  wire :data_array_2_scdata_scbuf_decc_bot_buf, width: 156
  wire :data_array_2_scbuf_scdata_fbdecc_top_buf, width: 156
  wire :data_array_2_scbuf_scdata_fbdecc_bot_buf, width: 156
  wire :data_array_2_decc_out, width: 156
  wire :data_array_2_decc_in_buf, width: 156
  wire :data_array_2_fuse_l2d_rid_buf, width: 3
  wire :data_array_2_fuse_l2d_wren_buf, width: 6

  instance :data_array_0, BwRL2d
  port [:data_array_0, :so] => :so
  port [:data_array_0, :scdata_scbuf_decc_top_buf] => :data_array_0_scdata_scbuf_decc_top_buf
  port [:data_array_0, :scdata_scbuf_decc_bot_buf] => :data_array_0_scdata_scbuf_decc_bot_buf
  port [:data_array_0, :scbuf_scdata_fbdecc_top_buf] => :data_array_0_scbuf_scdata_fbdecc_top_buf
  port [:data_array_0, :scbuf_scdata_fbdecc_bot_buf] => :data_array_0_scbuf_scdata_fbdecc_bot_buf
  port [:data_array_0, :l2d_fuse_data_out] => :l2d_fuse_data_out
  port [:data_array_0, :decc_out] => :data_array_0_decc_out
  port [:data_array_0, :se_buf] => :se_buf
  port :wr_en_buf_1 => [:data_array_0, :wr_en]
  port :word_en_buf_1 => [:data_array_0, :word_en]
  port :data_array_0_way_sel => [:data_array_0, :way_sel]
  port :scan_out_1 => [:data_array_0, :si]
  port :set_buf_1 => [:data_array_0, :set]
  port :sehold_buf_1 => [:data_array_0, :sehold]
  port :se_buf_1 => [:data_array_0, :se]
  port :scdata_scbuf_decc_top_buf_1 => [:data_array_0, :scdata_scbuf_decc_top]
  port :scdata_scbuf_decc_bot_buf_1 => [:data_array_0, :scdata_scbuf_decc_bot]
  port :scbuf_scdata_fbdecc_top => [:data_array_0, :scbuf_scdata_fbdecc_top]
  port :scbuf_scdata_fbdecc_bot => [:data_array_0, :scbuf_scdata_fbdecc_bot]
  port :rclk => [:data_array_0, :rclk]
  port :mem_write_disable_buf_1 => [:data_array_0, :mem_write_disable]
  port :l2d_fuse_data_out_1 => [:data_array_0, :fuse_read_data_in]
  port :data_array_0_fuse_l2d_wren => [:data_array_0, :fuse_l2d_wren]
  port :fuse_l2d_rid_buf_1 => [:data_array_0, :fuse_l2d_rid]
  port :fuse_l2d_rden_buf_1 => [:data_array_0, :fuse_l2d_rden]
  port :fuse_l2d_data_in_buf_1 => [:data_array_0, :fuse_l2d_data_in]
  port :fuse_clk2_buf_1 => [:data_array_0, :efc_scdata_fuse_clk2]
  port :fuse_clk1_buf_1 => [:data_array_0, :efc_scdata_fuse_clk1]
  port :data_array_0_decc_read_in => [:data_array_0, :decc_read_in]
  port :decc_in_buf_1 => [:data_array_0, :decc_in]
  port :col_offset_buf_1 => [:data_array_0, :col_offset]
  port :arst_l_buf_1 => [:data_array_0, :arst_l]

  instance :data_array_1, BwRL2d
  port [:data_array_1, :wr_en_buf] => :wr_en_buf_1
  port [:data_array_1, :word_en_buf] => :data_array_1_word_en_buf
  port [:data_array_1, :way_sel_buf] => :data_array_1_way_sel_buf
  port [:data_array_1, :so] => :scan_out_1
  port [:data_array_1, :set_buf] => :data_array_1_set_buf
  port [:data_array_1, :scdata_scbuf_decc_top_buf] => :data_array_1_scdata_scbuf_decc_top_buf
  port [:data_array_1, :scdata_scbuf_decc_bot_buf] => :data_array_1_scdata_scbuf_decc_bot_buf
  port [:data_array_1, :scbuf_scdata_fbdecc_top_buf] => :data_array_1_scbuf_scdata_fbdecc_top_buf
  port [:data_array_1, :scbuf_scdata_fbdecc_bot_buf] => :data_array_1_scbuf_scdata_fbdecc_bot_buf
  port [:data_array_1, :l2d_fuse_data_out] => :l2d_fuse_data_out_1
  port [:data_array_1, :decc_out] => :data_array_1_decc_out
  port [:data_array_1, :decc_in_buf] => :data_array_1_decc_in_buf
  port [:data_array_1, :col_offset_buf] => :col_offset_buf_1
  port [:data_array_1, :fuse_l2d_rid_buf] => :data_array_1_fuse_l2d_rid_buf
  port [:data_array_1, :fuse_l2d_data_in_buf] => :fuse_l2d_data_in_buf_1
  port [:data_array_1, :arst_l_buf] => :arst_l_buf_1
  port [:data_array_1, :se_buf] => :se_buf_1
  port [:data_array_1, :sehold_buf] => :sehold_buf_1
  port [:data_array_1, :fuse_l2d_rden_buf] => :fuse_l2d_rden_buf_1
  port [:data_array_1, :fuse_l2d_wren_buf] => :data_array_1_fuse_l2d_wren_buf
  port [:data_array_1, :fuse_clk1_buf] => :fuse_clk1_buf_1
  port [:data_array_1, :fuse_clk2_buf] => :fuse_clk2_buf_1
  port [:data_array_1, :mem_write_disable_buf] => :mem_write_disable_buf_1
  port :wr_en_buf_2 => [:data_array_1, :wr_en]
  port :word_en_buf_2 => [:data_array_1, :word_en]
  port :data_array_1_way_sel => [:data_array_1, :way_sel]
  port :scan_out_2 => [:data_array_1, :si]
  port :set_buf_2 => [:data_array_1, :set]
  port :sehold_buf_2 => [:data_array_1, :sehold]
  port :se_buf_2 => [:data_array_1, :se]
  port :scdata_scbuf_decc_top_buf_2 => [:data_array_1, :scdata_scbuf_decc_top]
  port :scdata_scbuf_decc_bot_buf_2 => [:data_array_1, :scdata_scbuf_decc_bot]
  port :scbuf_scdata_fbdecc_top_buf_0 => [:data_array_1, :scbuf_scdata_fbdecc_top]
  port :scbuf_scdata_fbdecc_bot_buf_0 => [:data_array_1, :scbuf_scdata_fbdecc_bot]
  port :rclk => [:data_array_1, :rclk]
  port :mem_write_disable_buf_2 => [:data_array_1, :mem_write_disable]
  port :l2d_fuse_data_out_2 => [:data_array_1, :fuse_read_data_in]
  port :data_array_1_fuse_l2d_wren => [:data_array_1, :fuse_l2d_wren]
  port :fuse_l2d_rid_buf_2 => [:data_array_1, :fuse_l2d_rid]
  port :fuse_l2d_rden_buf_2 => [:data_array_1, :fuse_l2d_rden]
  port :fuse_l2d_data_in_buf_2 => [:data_array_1, :fuse_l2d_data_in]
  port :fuse_clk2_buf_2 => [:data_array_1, :efc_scdata_fuse_clk2]
  port :fuse_clk1_buf_2 => [:data_array_1, :efc_scdata_fuse_clk1]
  port :decc_out_0 => [:data_array_1, :decc_read_in]
  port :decc_in_buf_2 => [:data_array_1, :decc_in]
  port :col_offset_buf_2 => [:data_array_1, :col_offset]
  port :arst_l_buf_2 => [:data_array_1, :arst_l]

  instance :data_array_2, BwRL2d
  port [:data_array_2, :wr_en_buf] => :wr_en_buf_2
  port [:data_array_2, :word_en_buf] => :data_array_2_word_en_buf
  port [:data_array_2, :way_sel_buf] => :data_array_2_way_sel_buf
  port [:data_array_2, :so] => :scan_out_2
  port [:data_array_2, :set_buf] => :data_array_2_set_buf
  port [:data_array_2, :scdata_scbuf_decc_top_buf] => :data_array_2_scdata_scbuf_decc_top_buf
  port [:data_array_2, :scdata_scbuf_decc_bot_buf] => :data_array_2_scdata_scbuf_decc_bot_buf
  port [:data_array_2, :scbuf_scdata_fbdecc_top_buf] => :data_array_2_scbuf_scdata_fbdecc_top_buf
  port [:data_array_2, :scbuf_scdata_fbdecc_bot_buf] => :data_array_2_scbuf_scdata_fbdecc_bot_buf
  port [:data_array_2, :l2d_fuse_data_out] => :l2d_fuse_data_out_2
  port [:data_array_2, :decc_out] => :data_array_2_decc_out
  port [:data_array_2, :decc_in_buf] => :data_array_2_decc_in_buf
  port [:data_array_2, :col_offset_buf] => :col_offset_buf_2
  port [:data_array_2, :fuse_l2d_rid_buf] => :data_array_2_fuse_l2d_rid_buf
  port [:data_array_2, :fuse_l2d_data_in_buf] => :fuse_l2d_data_in_buf_2
  port [:data_array_2, :arst_l_buf] => :arst_l_buf_2
  port [:data_array_2, :se_buf] => :se_buf_2
  port [:data_array_2, :sehold_buf] => :sehold_buf_2
  port [:data_array_2, :fuse_l2d_rden_buf] => :fuse_l2d_rden_buf_2
  port [:data_array_2, :fuse_l2d_wren_buf] => :data_array_2_fuse_l2d_wren_buf
  port [:data_array_2, :fuse_clk1_buf] => :fuse_clk1_buf_2
  port [:data_array_2, :fuse_clk2_buf] => :fuse_clk2_buf_2
  port [:data_array_2, :mem_write_disable_buf] => :mem_write_disable_buf_2
  port :wr_en => [:data_array_2, :wr_en]
  port :word_en => [:data_array_2, :word_en]
  port :way_sel => [:data_array_2, :way_sel]
  port :si => [:data_array_2, :si]
  port :set => [:data_array_2, :set]
  port :sehold => [:data_array_2, :sehold]
  port :se => [:data_array_2, :se]
  port :scdata_scbuf_decc_top => [:data_array_2, :scdata_scbuf_decc_top]
  port :scdata_scbuf_decc_bot => [:data_array_2, :scdata_scbuf_decc_bot]
  port :scbuf_scdata_fbdecc_top_buf_1 => [:data_array_2, :scbuf_scdata_fbdecc_top]
  port :scbuf_scdata_fbdecc_bot_buf_1 => [:data_array_2, :scbuf_scdata_fbdecc_bot]
  port :rclk => [:data_array_2, :rclk]
  port :mem_write_disable => [:data_array_2, :mem_write_disable]
  port :fuse_read_data_in => [:data_array_2, :fuse_read_data_in]
  port :fuse_l2d_wren => [:data_array_2, :fuse_l2d_wren]
  port :fuse_l2d_rid => [:data_array_2, :fuse_l2d_rid]
  port :fuse_l2d_rden => [:data_array_2, :fuse_l2d_rden]
  port :fuse_l2d_data_in => [:data_array_2, :fuse_l2d_data_in]
  port :efc_scdata_fuse_clk2 => [:data_array_2, :efc_scdata_fuse_clk2]
  port :efc_scdata_fuse_clk1 => [:data_array_2, :efc_scdata_fuse_clk1]
  port :decc_out_1 => [:data_array_2, :decc_read_in]
  port :decc_in => [:data_array_2, :decc_in]
  port :col_offset => [:data_array_2, :col_offset]
  port :arst_l => [:data_array_2, :arst_l]

  behavior do
    scdata_scbuf_decc_c6_top_buf <= data_array_0_scdata_scbuf_decc_top_buf
    scdata_scbuf_decc_c6_bot_buf <= data_array_0_scdata_scbuf_decc_bot_buf
    scbuf_scdata_fbdecc_top_buf_0 <= data_array_0_scbuf_scdata_fbdecc_top_buf
    scbuf_scdata_fbdecc_bot_buf_0 <= data_array_0_scbuf_scdata_fbdecc_bot_buf
    decc_out_0 <= data_array_0_decc_out
    data_array_0_way_sel <= cat(way_sel_buf_1[7..0], lit(0, width: 4))
    data_array_0_fuse_l2d_wren <= cat(fuse_l2d_wren_buf_1[3..0], lit(0, width: 2))
    data_array_0_decc_read_in <= lit(0, width: 156)
    word_en_buf_1 <= data_array_1_word_en_buf
    way_sel_buf_1 <= data_array_1_way_sel_buf
    set_buf_1 <= data_array_1_set_buf
    scdata_scbuf_decc_top_buf_1 <= data_array_1_scdata_scbuf_decc_top_buf
    scdata_scbuf_decc_bot_buf_1 <= data_array_1_scdata_scbuf_decc_bot_buf
    scbuf_scdata_fbdecc_top_buf_1 <= data_array_1_scbuf_scdata_fbdecc_top_buf
    scbuf_scdata_fbdecc_bot_buf_1 <= data_array_1_scbuf_scdata_fbdecc_bot_buf
    decc_out_1 <= data_array_1_decc_out
    decc_in_buf_1 <= data_array_1_decc_in_buf
    fuse_l2d_rid_buf_1 <= data_array_1_fuse_l2d_rid_buf
    fuse_l2d_wren_buf_1 <= data_array_1_fuse_l2d_wren_buf
    data_array_1_way_sel <= cat(way_sel_buf_2[7..0], lit(0, width: 4))
    data_array_1_fuse_l2d_wren <= cat(fuse_l2d_wren_buf_2[3..0], lit(0, width: 2))
    word_en_buf_2 <= data_array_2_word_en_buf
    way_sel_buf_2 <= data_array_2_way_sel_buf
    set_buf_2 <= data_array_2_set_buf
    scdata_scbuf_decc_top_buf_2 <= data_array_2_scdata_scbuf_decc_top_buf
    scdata_scbuf_decc_bot_buf_2 <= data_array_2_scdata_scbuf_decc_bot_buf
    scbuf_scdata_fbdecc_top_buf <= data_array_2_scbuf_scdata_fbdecc_top_buf
    scbuf_scdata_fbdecc_bot_buf <= data_array_2_scbuf_scdata_fbdecc_bot_buf
    decc_out <= data_array_2_decc_out
    decc_in_buf_2 <= data_array_2_decc_in_buf
    fuse_l2d_rid_buf_2 <= data_array_2_fuse_l2d_rid_buf
    fuse_l2d_wren_buf_2 <= data_array_2_fuse_l2d_wren_buf
  end
end
