# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_l2d_rep_bot.v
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

# design/sys/iop/srams/rtl/bw_r_l2d_rep_bot.v:21 (fixed configuration)
class BwRL2dRepBot < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_r_l2d_rep_bot"
  end

  output :fuse_l2d_rden_buf
  output :fuse_l2d_wren_buf, width: 6
  output :si_buf
  output :arst_l_buf
  output :se_buf
  output :sehold_buf
  output :fuse_l2d_rid_buf, width: 3
  output :fuse_read_data_in_buf
  output :fuse_l2d_data_in_buf
  output :word_en_l, width: 4
  output :col_offset_l
  output :set_l, width: 10
  output :wr_en_l
  output :way_sel_l, width: 12
  output :decc_in_l, width: 156
  output :scbuf_scdata_fbdecc_top_buf, width: 156
  output :scbuf_scdata_fbdecc_bot_buf, width: 156
  output :sbdt_l, width: 156
  output :sbdb_l, width: 156
  output :fuse_clk1_buf
  output :fuse_clk2_buf
  output :mem_write_disable_buf
  input :fuse_l2d_rden
  input :fuse_l2d_wren, width: 6
  input :si
  input :arst_l
  input :se
  input :sehold
  input :fuse_l2d_rid, width: 3
  input :fuse_read_data_in
  input :fuse_l2d_data_in
  input :word_en, width: 4
  input :col_offset
  input :set, width: 10
  input :wr_en
  input :way_sel, width: 12
  input :decc_in, width: 156
  input :fbdt_l, width: 156
  input :fbdb_l, width: 156
  input :scdata_scbuf_decc_top, width: 156
  input :scdata_scbuf_decc_bot, width: 156
  input :efc_scdata_fuse_clk1
  input :efc_scdata_fuse_clk2
  input :mem_write_disable

  behavior do
    fuse_l2d_rden_buf <= fuse_l2d_rden
    fuse_l2d_wren_buf <= fuse_l2d_wren
    si_buf <= si
    arst_l_buf <= arst_l
    se_buf <= se
    sehold_buf <= sehold
    fuse_l2d_rid_buf <= fuse_l2d_rid
    fuse_read_data_in_buf <= fuse_read_data_in
    fuse_l2d_data_in_buf <= fuse_l2d_data_in
    fuse_clk1_buf <= efc_scdata_fuse_clk1
    fuse_clk2_buf <= efc_scdata_fuse_clk2
    mem_write_disable_buf <= mem_write_disable
    word_en_l <= (~word_en)
    col_offset_l <= (~col_offset)
    set_l <= (~set)
    wr_en_l <= (~wr_en)
    way_sel_l <= (~way_sel)
    decc_in_l <= (~decc_in)
    scbuf_scdata_fbdecc_top_buf <= (~fbdt_l)
    scbuf_scdata_fbdecc_bot_buf <= (~fbdb_l)
    sbdt_l <= (~scdata_scbuf_decc_top)
    sbdb_l <= (~scdata_scbuf_decc_bot)
  end
end
