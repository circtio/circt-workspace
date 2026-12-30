# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_l2d.v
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

# design/sys/iop/srams/rtl/bw_r_l2d.v:21 (fixed configuration)
class BwRL2d < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_r_l2d"
  end

  output :wr_en_buf
  output :word_en_buf, width: 4
  output :way_sel_buf, width: 12
  output :so
  output :set_buf, width: 10
  output :scdata_scbuf_decc_top_buf, width: 156
  output :scdata_scbuf_decc_bot_buf, width: 156
  output :scbuf_scdata_fbdecc_top_buf, width: 156
  output :scbuf_scdata_fbdecc_bot_buf, width: 156
  output :l2d_fuse_data_out
  output :decc_out, width: 156
  output :decc_in_buf, width: 156
  output :col_offset_buf
  output :fuse_l2d_rid_buf, width: 3
  output :fuse_l2d_data_in_buf
  output :arst_l_buf
  output :se_buf
  output :sehold_buf
  output :fuse_l2d_rden_buf
  output :fuse_l2d_wren_buf, width: 6
  output :fuse_clk1_buf
  output :fuse_clk2_buf
  output :mem_write_disable_buf
  input :wr_en
  input :word_en, width: 4
  input :way_sel, width: 12
  input :si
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
  input :decc_read_in, width: 156
  input :decc_in, width: 156
  input :col_offset
  input :arst_l

  wire :decc_out_0, width: 156
  wire :l2d_fuse_data_out_0
  wire :col_offset_l
  wire :decc_in_l, width: 156
  wire :fbdb_l, width: 156
  wire :fbdt_l, width: 156
  wire :fuse_read_data_in_buf
  wire :sbdb_l, width: 156
  wire :sbdt_l, width: 156
  wire :set_l, width: 10
  wire :si_buf
  wire :way_sel_l, width: 12
  wire :word_en_l, width: 4
  wire :wr_en_l
  wire :scan_out_0
  wire :bot_rep_fuse_l2d_wren_buf, width: 6
  wire :bot_rep_fuse_l2d_rid_buf, width: 3
  wire :bot_rep_word_en_l, width: 4
  wire :bot_rep_set_l, width: 10
  wire :bot_rep_way_sel_l, width: 12
  wire :bot_rep_decc_in_l, width: 156
  wire :bot_rep_scbuf_scdata_fbdecc_top_buf, width: 156
  wire :bot_rep_scbuf_scdata_fbdecc_bot_buf, width: 156
  wire :bot_rep_sbdt_l, width: 156
  wire :bot_rep_sbdb_l, width: 156
  wire :top_rep_word_en_buf, width: 4
  wire :top_rep_set_buf, width: 10
  wire :top_rep_way_sel_buf, width: 12
  wire :top_rep_decc_in_buf, width: 156
  wire :top_rep_fbdt_l, width: 156
  wire :top_rep_fbdb_l, width: 156
  wire :top_rep_scdata_scbuf_decc_top_buf, width: 156
  wire :top_rep_scdata_scbuf_decc_bot_buf, width: 156
  wire :mem_0_decc_out, width: 156
  wire :mem_0_way_sel_l, width: 2
  wire :mem_0_fuse_l2d_wren
  wire :mem_1_decc_out, width: 156
  wire :mem_1_way_sel_l, width: 2
  wire :mem_1_fuse_l2d_wren

  instance :bot_rep, BwRL2dRepBot
  port [:bot_rep, :fuse_l2d_rden_buf] => :fuse_l2d_rden_buf
  port [:bot_rep, :fuse_l2d_wren_buf] => :bot_rep_fuse_l2d_wren_buf
  port [:bot_rep, :si_buf] => :si_buf
  port [:bot_rep, :arst_l_buf] => :arst_l_buf
  port [:bot_rep, :se_buf] => :se_buf
  port [:bot_rep, :sehold_buf] => :sehold_buf
  port [:bot_rep, :fuse_l2d_rid_buf] => :bot_rep_fuse_l2d_rid_buf
  port [:bot_rep, :fuse_read_data_in_buf] => :fuse_read_data_in_buf
  port [:bot_rep, :fuse_l2d_data_in_buf] => :fuse_l2d_data_in_buf
  port [:bot_rep, :word_en_l] => :bot_rep_word_en_l
  port [:bot_rep, :col_offset_l] => :col_offset_l
  port [:bot_rep, :set_l] => :bot_rep_set_l
  port [:bot_rep, :wr_en_l] => :wr_en_l
  port [:bot_rep, :way_sel_l] => :bot_rep_way_sel_l
  port [:bot_rep, :decc_in_l] => :bot_rep_decc_in_l
  port [:bot_rep, :scbuf_scdata_fbdecc_top_buf] => :bot_rep_scbuf_scdata_fbdecc_top_buf
  port [:bot_rep, :scbuf_scdata_fbdecc_bot_buf] => :bot_rep_scbuf_scdata_fbdecc_bot_buf
  port [:bot_rep, :sbdt_l] => :bot_rep_sbdt_l
  port [:bot_rep, :sbdb_l] => :bot_rep_sbdb_l
  port [:bot_rep, :fuse_clk1_buf] => :fuse_clk1_buf
  port [:bot_rep, :fuse_clk2_buf] => :fuse_clk2_buf
  port [:bot_rep, :mem_write_disable_buf] => :mem_write_disable_buf
  port :fuse_l2d_rden => [:bot_rep, :fuse_l2d_rden]
  port :fuse_l2d_wren => [:bot_rep, :fuse_l2d_wren]
  port :si => [:bot_rep, :si]
  port :arst_l => [:bot_rep, :arst_l]
  port :se => [:bot_rep, :se]
  port :sehold => [:bot_rep, :sehold]
  port :fuse_l2d_rid => [:bot_rep, :fuse_l2d_rid]
  port :fuse_read_data_in => [:bot_rep, :fuse_read_data_in]
  port :fuse_l2d_data_in => [:bot_rep, :fuse_l2d_data_in]
  port :word_en => [:bot_rep, :word_en]
  port :col_offset => [:bot_rep, :col_offset]
  port :set => [:bot_rep, :set]
  port :wr_en => [:bot_rep, :wr_en]
  port :way_sel => [:bot_rep, :way_sel]
  port :decc_in => [:bot_rep, :decc_in]
  port :fbdt_l => [:bot_rep, :fbdt_l]
  port :fbdb_l => [:bot_rep, :fbdb_l]
  port :scdata_scbuf_decc_top => [:bot_rep, :scdata_scbuf_decc_top]
  port :scdata_scbuf_decc_bot => [:bot_rep, :scdata_scbuf_decc_bot]
  port :efc_scdata_fuse_clk1 => [:bot_rep, :efc_scdata_fuse_clk1]
  port :efc_scdata_fuse_clk2 => [:bot_rep, :efc_scdata_fuse_clk2]
  port :mem_write_disable => [:bot_rep, :mem_write_disable]

  instance :top_rep, BwRL2dRepTop
  port [:top_rep, :word_en_buf] => :top_rep_word_en_buf
  port [:top_rep, :col_offset_buf] => :col_offset_buf
  port [:top_rep, :set_buf] => :top_rep_set_buf
  port [:top_rep, :wr_en_buf] => :wr_en_buf
  port [:top_rep, :way_sel_buf] => :top_rep_way_sel_buf
  port [:top_rep, :decc_in_buf] => :top_rep_decc_in_buf
  port [:top_rep, :fbdt_l] => :top_rep_fbdt_l
  port [:top_rep, :fbdb_l] => :top_rep_fbdb_l
  port [:top_rep, :scdata_scbuf_decc_top_buf] => :top_rep_scdata_scbuf_decc_top_buf
  port [:top_rep, :scdata_scbuf_decc_bot_buf] => :top_rep_scdata_scbuf_decc_bot_buf
  port :word_en_l => [:top_rep, :word_en_l]
  port :col_offset_l => [:top_rep, :col_offset_l]
  port :set_l => [:top_rep, :set_l]
  port :wr_en_l => [:top_rep, :wr_en_l]
  port :way_sel_l => [:top_rep, :way_sel_l]
  port :decc_in_l => [:top_rep, :decc_in_l]
  port :scbuf_scdata_fbdecc_top => [:top_rep, :scbuf_scdata_fbdecc_top]
  port :scbuf_scdata_fbdecc_bot => [:top_rep, :scbuf_scdata_fbdecc_bot]
  port :sbdt_l => [:top_rep, :sbdt_l]
  port :sbdb_l => [:top_rep, :sbdb_l]

  instance :mem_0, BwRL2d32k
  port [:mem_0, :decc_out] => :mem_0_decc_out
  port [:mem_0, :so] => :so
  port [:mem_0, :l2d_fuse_data_out] => :l2d_fuse_data_out
  port :decc_in_l => [:mem_0, :decc_in_l]
  port :decc_read_in => [:mem_0, :decc_read_in]
  port :word_en_l => [:mem_0, :word_en_l]
  port :mem_0_way_sel_l => [:mem_0, :way_sel_l]
  port :set_l => [:mem_0, :set_l]
  port :col_offset_l => [:mem_0, :col_offset_l]
  port :wr_en_l => [:mem_0, :wr_en_l]
  port :rclk => [:mem_0, :rclk]
  port :arst_l_buf => [:mem_0, :arst_l]
  port :mem_write_disable_buf => [:mem_0, :mem_write_disable]
  port :sehold_buf => [:mem_0, :sehold]
  port :se_buf => [:mem_0, :se]
  port :scan_out_0 => [:mem_0, :si]
  port :mem_0_fuse_l2d_wren => [:mem_0, :fuse_l2d_wren]
  port :fuse_l2d_rden_buf => [:mem_0, :fuse_l2d_rden]
  port :fuse_l2d_rid_buf => [:mem_0, :fuse_l2d_rid]
  port :fuse_clk1_buf => [:mem_0, :fuse_clk1]
  port :fuse_clk2_buf => [:mem_0, :fuse_clk2]
  port :fuse_l2d_data_in_buf => [:mem_0, :fuse_l2d_data_in]
  port :l2d_fuse_data_out_0 => [:mem_0, :fuse_read_data_in]

  instance :mem_1, BwRL2d32k
  port [:mem_1, :decc_out] => :mem_1_decc_out
  port [:mem_1, :so] => :scan_out_0
  port [:mem_1, :l2d_fuse_data_out] => :l2d_fuse_data_out_0
  port :decc_in_l => [:mem_1, :decc_in_l]
  port :decc_out_0 => [:mem_1, :decc_read_in]
  port :word_en_l => [:mem_1, :word_en_l]
  port :mem_1_way_sel_l => [:mem_1, :way_sel_l]
  port :set_l => [:mem_1, :set_l]
  port :col_offset_l => [:mem_1, :col_offset_l]
  port :wr_en_l => [:mem_1, :wr_en_l]
  port :rclk => [:mem_1, :rclk]
  port :arst_l_buf => [:mem_1, :arst_l]
  port :mem_write_disable_buf => [:mem_1, :mem_write_disable]
  port :sehold_buf => [:mem_1, :sehold]
  port :se_buf => [:mem_1, :se]
  port :si_buf => [:mem_1, :si]
  port :mem_1_fuse_l2d_wren => [:mem_1, :fuse_l2d_wren]
  port :fuse_l2d_rden_buf => [:mem_1, :fuse_l2d_rden]
  port :fuse_l2d_rid_buf => [:mem_1, :fuse_l2d_rid]
  port :fuse_clk1_buf => [:mem_1, :fuse_clk1]
  port :fuse_clk2_buf => [:mem_1, :fuse_clk2]
  port :fuse_l2d_data_in_buf => [:mem_1, :fuse_l2d_data_in]
  port :fuse_read_data_in_buf => [:mem_1, :fuse_read_data_in]

  behavior do
    fuse_l2d_wren_buf <= bot_rep_fuse_l2d_wren_buf
    fuse_l2d_rid_buf <= bot_rep_fuse_l2d_rid_buf
    word_en_l <= bot_rep_word_en_l
    set_l <= bot_rep_set_l
    way_sel_l <= bot_rep_way_sel_l
    decc_in_l <= bot_rep_decc_in_l
    scbuf_scdata_fbdecc_top_buf <= bot_rep_scbuf_scdata_fbdecc_top_buf
    scbuf_scdata_fbdecc_bot_buf <= bot_rep_scbuf_scdata_fbdecc_bot_buf
    sbdt_l <= bot_rep_sbdt_l
    sbdb_l <= bot_rep_sbdb_l
    word_en_buf <= top_rep_word_en_buf
    set_buf <= top_rep_set_buf
    way_sel_buf <= top_rep_way_sel_buf
    decc_in_buf <= top_rep_decc_in_buf
    fbdt_l <= top_rep_fbdt_l
    fbdb_l <= top_rep_fbdb_l
    scdata_scbuf_decc_top_buf <= top_rep_scdata_scbuf_decc_top_buf
    scdata_scbuf_decc_bot_buf <= top_rep_scdata_scbuf_decc_bot_buf
    decc_out_0 <= mem_0_decc_out
    mem_0_way_sel_l <= way_sel_l[9..8]
    mem_0_fuse_l2d_wren <= fuse_l2d_wren_buf[4]
    decc_out <= mem_1_decc_out
    mem_1_way_sel_l <= way_sel_l[11..10]
    mem_1_fuse_l2d_wren <= fuse_l2d_wren_buf[5]
  end
end
