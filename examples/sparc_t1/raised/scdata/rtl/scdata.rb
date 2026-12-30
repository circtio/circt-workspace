# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: scdata.v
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

# design/sys/iop/scdata/rtl/scdata.v:27 (fixed configuration)
class Scdata < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "scdata"
  end

  input :phase_10ps
  output :clock_disagree
  output :scdata_sctag_decc_c6, width: 156
  output :scdata_scbuf_decc_out_c7, width: 624
  output :scdata_efc_fuse_data
  output :so
  input :sctag_scdata_word_en_c2, width: 16
  input :sctag_scdata_way_sel_c2, width: 12
  input :sctag_scdata_stdecc_c2, width: 78
  input :sctag_scdata_set_c2, width: 10
  input :sctag_scdata_rd_wr_c2
  input :sctag_scdata_fbrd_c3
  input :sctag_scdata_fb_hit_c3
  input :sctag_scdata_col_offset_c2, width: 4
  input :scbuf_scdata_fbdecc_c4, width: 624
  input :efc_scdata_fuse_dshift
  input :efc_scdata_fuse_data
  input :efc_scdata_fuse_clk2
  input :efc_scdata_fuse_clk1
  input :efc_scdata_fuse_ashift
  input :cmp_gclk, width: 2
  input :global_shift_enable
  input :si
  input :arst_l
  input :grst_l
  input :cluster_cken
  input :ctu_tst_pre_grst_l
  input :ctu_tst_scanmode
  input :ctu_tst_scan_disable
  input :ctu_tst_macrotest
  input :ctu_tst_short_chain

  wire :tm_l
  wire :so_subbank_3
  wire :so_clk_hdr
  wire :so_efuse_hdr
  wire :so_subbank_0
  wire :mem_write_disable
  wire :se_buf
  wire :cache_col_offset_c3, width: 4
  wire :cache_decc_in_c3, width: 624
  wire :cache_decc_out_c5, width: 624
  wire :cache_set_c3_0, width: 10
  wire :cache_set_c3_1, width: 10
  wire :cache_set_c3_2, width: 10
  wire :cache_set_c3_3, width: 10
  wire :cache_way_sel_c3_0, width: 12
  wire :cache_way_sel_c3_1, width: 12
  wire :cache_way_sel_c3_2, width: 12
  wire :cache_way_sel_c3_3, width: 12
  wire :cache_word_en_c3, width: 16
  wire :cache_wr_en_c3_0
  wire :cache_wr_en_c3_1
  wire :cache_wr_en_c3_2
  wire :cache_wr_en_c3_3
  wire :fuse_red_data
  wire :fuse_red_rid, width: 3
  wire :fuse_red_subbank0_dshift, width: 6
  wire :fuse_red_read_shift
  wire :fuse_red_subbank1_dshift, width: 6
  wire :fuse_red_subbank2_dshift, width: 6
  wire :fuse_red_subbank3_dshift, width: 6
  wire :red_fuse_data
  wire :red_fuse_data_0
  wire :red_fuse_data_1
  wire :red_fuse_data_3
  wire :scbuf_scdata_fbdecc_c5, width: 624
  wire :scbuf_scdata_fbdecc_c5_buf, width: 624
  wire :scdata_decc_out_c6, width: 624
  wire :scdata_scbuf_decc_c6_buf, width: 624
  wire :scdata_sctag_decc_c6_ctr, width: 156
  wire :sctag_scdata_col_offset_c2_buf, width: 4
  wire :sctag_scdata_fb_hit_c3_buf
  wire :sctag_scdata_fbrd_c3_buf
  wire :sctag_scdata_rd_wr_c2_buf
  wire :sctag_scdata_set_c2_buf, width: 10
  wire :sctag_scdata_stdecc_c2_buf, width: 78
  wire :sctag_scdata_way_sel_c2_buf, width: 12
  wire :sctag_scdata_word_en_c2_buf, width: 16
  wire :so_ctr_io
  wire :so_periph_io
  wire :so_subbank_1
  wire :so_subbank_2
  wire :rclk
  wire :se
  wire :sehold
  wire :header_gdbginit_l
  wire :header_adbginit_l
  wire :tstub_arst_l
  wire :tstub_short_chain_so_0
  wire :tstub_long_chain_so_1
  wire :tstub_short_chain_so_1
  wire :tstub_long_chain_so_2
  wire :tstub_short_chain_so_2
  wire :rep_sctag_scdata_col_offset_c2_buf, width: 4
  wire :rep_sctag_scdata_set_c2_buf, width: 10
  wire :rep_sctag_scdata_stdecc_c2_buf, width: 78
  wire :rep_sctag_scdata_way_sel_c2_buf, width: 12
  wire :rep_sctag_scdata_word_en_c2_buf, width: 16
  wire :rep_scdata_sctag_decc_c6, width: 156
  wire :ctr_scdata_sctag_decc_c6_ctr, width: 156
  wire :ctr_scdata_decc_out_c6, width: 624
  wire :ctr_cache_decc_in_c3, width: 624
  wire :ctr_cache_col_offset_c3, width: 4
  wire :ctr_cache_word_en_c3, width: 16
  wire :ctr_cache_way_sel_c3_0, width: 12
  wire :ctr_cache_set_c3_0, width: 10
  wire :ctr_cache_way_sel_c3_1, width: 12
  wire :ctr_cache_set_c3_1, width: 10
  wire :ctr_cache_way_sel_c3_2, width: 12
  wire :ctr_cache_set_c3_2, width: 10
  wire :ctr_cache_way_sel_c3_3, width: 12
  wire :ctr_cache_set_c3_3, width: 10
  wire :periph_io_scdata_scbuf_decc_out_c7, width: 624
  wire :periph_io_scbuf_scdata_fbdecc_c5, width: 624
  wire :efuse_hdr_fuse_red_subbank0_dshift, width: 6
  wire :efuse_hdr_fuse_red_subbank1_dshift, width: 6
  wire :efuse_hdr_fuse_red_subbank2_dshift, width: 6
  wire :efuse_hdr_fuse_red_subbank3_dshift, width: 6
  wire :efuse_hdr_fuse_red_rid, width: 3
  wire :subbank_0_decc_out, width: 156
  wire :subbank_0_word_en, width: 4
  wire :subbank_0_scdata_scbuf_decc_top, width: 156
  wire :subbank_0_scdata_scbuf_decc_bot, width: 156
  wire :subbank_0_scbuf_scdata_fbdecc_top, width: 156
  wire :subbank_0_scbuf_scdata_fbdecc_bot, width: 156
  wire :subbank_0_decc_in, width: 156
  wire :subbank_0_col_offset
  wire :subbank_1_scdata_scbuf_decc_c6_top_buf, width: 156
  wire :subbank_1_scdata_scbuf_decc_c6_bot_buf, width: 156
  wire :subbank_1_scbuf_scdata_fbdecc_top_buf, width: 156
  wire :subbank_1_scbuf_scdata_fbdecc_bot_buf, width: 156
  wire :subbank_1_decc_out, width: 156
  wire :subbank_1_word_en, width: 4
  wire :subbank_1_scdata_scbuf_decc_top, width: 156
  wire :subbank_1_scdata_scbuf_decc_bot, width: 156
  wire :subbank_1_scbuf_scdata_fbdecc_top, width: 156
  wire :subbank_1_scbuf_scdata_fbdecc_bot, width: 156
  wire :subbank_1_decc_in, width: 156
  wire :subbank_1_col_offset
  wire :subbank_2_decc_out, width: 156
  wire :subbank_2_word_en, width: 4
  wire :subbank_2_scdata_scbuf_decc_top, width: 156
  wire :subbank_2_scdata_scbuf_decc_bot, width: 156
  wire :subbank_2_scbuf_scdata_fbdecc_top, width: 156
  wire :subbank_2_scbuf_scdata_fbdecc_bot, width: 156
  wire :subbank_2_decc_in, width: 156
  wire :subbank_2_col_offset
  wire :subbank_3_scdata_scbuf_decc_c6_top_buf, width: 156
  wire :subbank_3_scdata_scbuf_decc_c6_bot_buf, width: 156
  wire :subbank_3_scbuf_scdata_fbdecc_top_buf, width: 156
  wire :subbank_3_scbuf_scdata_fbdecc_bot_buf, width: 156
  wire :subbank_3_decc_out, width: 156
  wire :subbank_3_word_en, width: 4
  wire :subbank_3_scdata_scbuf_decc_top, width: 156
  wire :subbank_3_scdata_scbuf_decc_bot, width: 156
  wire :subbank_3_scbuf_scdata_fbdecc_top, width: 156
  wire :subbank_3_scbuf_scdata_fbdecc_bot, width: 156
  wire :subbank_3_fuse_read_data_in
  wire :subbank_3_decc_in, width: 156
  wire :subbank_3_col_offset

  instance :header, BwClkClScdataCmp
  port :phase_10ps => [:header, :phase_10ps]
  port [:header, :clock_disagree] => :clock_disagree
  port [:header, :so] => :so_clk_hdr
  port :grst_l => [:header, :grst_l]
  port :header_gdbginit_l => [:header, :gdbginit_l]
  port :cmp_gclk => [:header, :gclk]
  port [:header, :rclk] => :rclk
  port :so_subbank_3 => [:header, :si]
  port :global_shift_enable => [:header, :se]
  port :header_adbginit_l => [:header, :adbginit_l]
  port :arst_l => [:header, :arst_l]
  port :arst_l => [:header, :arst2_l]
  port :cluster_cken => [:header, :cluster_cken]

  instance :tstub, TestStubScan
  port [:tstub, :mux_drive_disable] => :mem_write_disable
  port [:tstub, :sehold] => :sehold
  port [:tstub, :se] => :se
  port [:tstub, :testmode_l] => :tm_l
  port [:tstub, :so_0] => :so
  port :ctu_tst_pre_grst_l => [:tstub, :ctu_tst_pre_grst_l]
  port :tstub_arst_l => [:tstub, :arst_l]
  port :global_shift_enable => [:tstub, :global_shift_enable]
  port :ctu_tst_scan_disable => [:tstub, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:tstub, :ctu_tst_scanmode]
  port :ctu_tst_macrotest => [:tstub, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:tstub, :ctu_tst_short_chain]
  port :so_efuse_hdr => [:tstub, :long_chain_so_0]
  port :tstub_short_chain_so_0 => [:tstub, :short_chain_so_0]
  port :tstub_long_chain_so_1 => [:tstub, :long_chain_so_1]
  port :tstub_short_chain_so_1 => [:tstub, :short_chain_so_1]
  port :tstub_long_chain_so_2 => [:tstub, :long_chain_so_2]
  port :tstub_short_chain_so_2 => [:tstub, :short_chain_so_2]

  instance :rep, ScdataRep
  port [:rep, :sctag_scdata_col_offset_c2_buf] => :rep_sctag_scdata_col_offset_c2_buf
  port [:rep, :sctag_scdata_fb_hit_c3_buf] => :sctag_scdata_fb_hit_c3_buf
  port [:rep, :sctag_scdata_fbrd_c3_buf] => :sctag_scdata_fbrd_c3_buf
  port [:rep, :sctag_scdata_rd_wr_c2_buf] => :sctag_scdata_rd_wr_c2_buf
  port [:rep, :sctag_scdata_set_c2_buf] => :rep_sctag_scdata_set_c2_buf
  port [:rep, :sctag_scdata_stdecc_c2_buf] => :rep_sctag_scdata_stdecc_c2_buf
  port [:rep, :sctag_scdata_way_sel_c2_buf] => :rep_sctag_scdata_way_sel_c2_buf
  port [:rep, :sctag_scdata_word_en_c2_buf] => :rep_sctag_scdata_word_en_c2_buf
  port [:rep, :scdata_sctag_decc_c6] => :rep_scdata_sctag_decc_c6
  port :sctag_scdata_col_offset_c2 => [:rep, :sctag_scdata_col_offset_c2]
  port :sctag_scdata_fb_hit_c3 => [:rep, :sctag_scdata_fb_hit_c3]
  port :sctag_scdata_fbrd_c3 => [:rep, :sctag_scdata_fbrd_c3]
  port :sctag_scdata_rd_wr_c2 => [:rep, :sctag_scdata_rd_wr_c2]
  port :sctag_scdata_set_c2 => [:rep, :sctag_scdata_set_c2]
  port :sctag_scdata_stdecc_c2 => [:rep, :sctag_scdata_stdecc_c2]
  port :sctag_scdata_way_sel_c2 => [:rep, :sctag_scdata_way_sel_c2]
  port :sctag_scdata_word_en_c2 => [:rep, :sctag_scdata_word_en_c2]
  port :scdata_sctag_decc_c6_ctr => [:rep, :scdata_sctag_decc_c6_ctr]

  instance :ctr, ScdataCtrIo
  port [:ctr, :so] => :so_ctr_io
  port [:ctr, :scdata_sctag_decc_c6_ctr] => :ctr_scdata_sctag_decc_c6_ctr
  port [:ctr, :scdata_decc_out_c6] => :ctr_scdata_decc_out_c6
  port [:ctr, :cache_decc_in_c3] => :ctr_cache_decc_in_c3
  port [:ctr, :cache_col_offset_c3] => :ctr_cache_col_offset_c3
  port [:ctr, :cache_word_en_c3] => :ctr_cache_word_en_c3
  port [:ctr, :cache_way_sel_c3_0] => :ctr_cache_way_sel_c3_0
  port [:ctr, :cache_set_c3_0] => :ctr_cache_set_c3_0
  port [:ctr, :cache_wr_en_c3_0] => :cache_wr_en_c3_0
  port [:ctr, :cache_way_sel_c3_1] => :ctr_cache_way_sel_c3_1
  port [:ctr, :cache_set_c3_1] => :ctr_cache_set_c3_1
  port [:ctr, :cache_wr_en_c3_1] => :cache_wr_en_c3_1
  port [:ctr, :cache_way_sel_c3_2] => :ctr_cache_way_sel_c3_2
  port [:ctr, :cache_set_c3_2] => :ctr_cache_set_c3_2
  port [:ctr, :cache_wr_en_c3_2] => :cache_wr_en_c3_2
  port [:ctr, :cache_way_sel_c3_3] => :ctr_cache_way_sel_c3_3
  port [:ctr, :cache_set_c3_3] => :ctr_cache_set_c3_3
  port [:ctr, :cache_wr_en_c3_3] => :cache_wr_en_c3_3
  port :sctag_scdata_way_sel_c2_buf => [:ctr, :sctag_scdata_way_sel_c2_buf]
  port :sctag_scdata_rd_wr_c2_buf => [:ctr, :sctag_scdata_rd_wr_c2_buf]
  port :sctag_scdata_set_c2_buf => [:ctr, :sctag_scdata_set_c2_buf]
  port :sctag_scdata_col_offset_c2_buf => [:ctr, :sctag_scdata_col_offset_c2_buf]
  port :sctag_scdata_word_en_c2_buf => [:ctr, :sctag_scdata_word_en_c2_buf]
  port :sctag_scdata_fbrd_c3_buf => [:ctr, :sctag_scdata_fbrd_c3_buf]
  port :scbuf_scdata_fbdecc_c5_buf => [:ctr, :scbuf_scdata_fbdecc_c5]
  port :sctag_scdata_fb_hit_c3_buf => [:ctr, :sctag_scdata_fb_hit_c3_buf]
  port :sctag_scdata_stdecc_c2_buf => [:ctr, :sctag_scdata_stdecc_c2_buf]
  port :cache_decc_out_c5 => [:ctr, :cache_decc_out_c5]
  port :rclk => [:ctr, :rclk]
  port :se => [:ctr, :se]
  port :so_subbank_1 => [:ctr, :si]

  instance :periph_io, ScdataPeriphIo
  port [:periph_io, :so] => :so_periph_io
  port [:periph_io, :scdata_scbuf_decc_out_c7] => :periph_io_scdata_scbuf_decc_out_c7
  port [:periph_io, :scbuf_scdata_fbdecc_c5] => :periph_io_scbuf_scdata_fbdecc_c5
  port :scdata_scbuf_decc_c6_buf => [:periph_io, :scdata_decc_out_c6]
  port :scbuf_scdata_fbdecc_c4 => [:periph_io, :scbuf_scdata_fbdecc_c4]
  port :rclk => [:periph_io, :rclk]
  port :se_buf => [:periph_io, :se]
  port :si => [:periph_io, :si]

  instance :efuse_hdr, ScdataEfuseHdr
  port [:efuse_hdr, :so] => :so_efuse_hdr
  port [:efuse_hdr, :scdata_efc_fuse_data] => :scdata_efc_fuse_data
  port [:efuse_hdr, :fuse_red_data] => :fuse_red_data
  port [:efuse_hdr, :fuse_red_subbank0_dshift] => :efuse_hdr_fuse_red_subbank0_dshift
  port [:efuse_hdr, :fuse_red_subbank1_dshift] => :efuse_hdr_fuse_red_subbank1_dshift
  port [:efuse_hdr, :fuse_red_subbank2_dshift] => :efuse_hdr_fuse_red_subbank2_dshift
  port [:efuse_hdr, :fuse_red_subbank3_dshift] => :efuse_hdr_fuse_red_subbank3_dshift
  port [:efuse_hdr, :fuse_red_rid] => :efuse_hdr_fuse_red_rid
  port [:efuse_hdr, :fuse_red_read_shift] => :fuse_red_read_shift
  port :rclk => [:efuse_hdr, :rclk]
  port :se => [:efuse_hdr, :se]
  port :so_subbank_0 => [:efuse_hdr, :si]
  port :efc_scdata_fuse_clk1 => [:efuse_hdr, :efc_scdata_fuse_clk1]
  port :efc_scdata_fuse_clk2 => [:efuse_hdr, :efc_scdata_fuse_clk2]
  port :efc_scdata_fuse_ashift => [:efuse_hdr, :efc_scdata_fuse_ashift]
  port :efc_scdata_fuse_dshift => [:efuse_hdr, :efc_scdata_fuse_dshift]
  port :efc_scdata_fuse_data => [:efuse_hdr, :efc_scdata_fuse_data]
  port :red_fuse_data => [:efuse_hdr, :red_fuse_data]
  port :arst_l => [:efuse_hdr, :arst_l]
  port :tm_l => [:efuse_hdr, :testmode_l]

  instance :subbank_0, ScdataSubbank
  port [:subbank_0, :l2d_fuse_data_out] => :red_fuse_data_0
  port [:subbank_0, :decc_out] => :subbank_0_decc_out
  port [:subbank_0, :so] => :so_subbank_0
  port :cache_wr_en_c3_0 => [:subbank_0, :wr_en]
  port :subbank_0_word_en => [:subbank_0, :word_en]
  port :cache_set_c3_0 => [:subbank_0, :set]
  port :sehold => [:subbank_0, :sehold]
  port :se => [:subbank_0, :se]
  port :subbank_0_scdata_scbuf_decc_top => [:subbank_0, :scdata_scbuf_decc_top]
  port :subbank_0_scdata_scbuf_decc_bot => [:subbank_0, :scdata_scbuf_decc_bot]
  port :subbank_0_scbuf_scdata_fbdecc_top => [:subbank_0, :scbuf_scdata_fbdecc_top]
  port :subbank_0_scbuf_scdata_fbdecc_bot => [:subbank_0, :scbuf_scdata_fbdecc_bot]
  port :rclk => [:subbank_0, :rclk]
  port :mem_write_disable => [:subbank_0, :mem_write_disable]
  port :red_fuse_data_1 => [:subbank_0, :fuse_read_data_in]
  port :fuse_red_subbank0_dshift => [:subbank_0, :fuse_l2d_wren]
  port :fuse_red_rid => [:subbank_0, :fuse_l2d_rid]
  port :fuse_red_read_shift => [:subbank_0, :fuse_l2d_rden]
  port :fuse_red_data => [:subbank_0, :fuse_l2d_data_in]
  port :efc_scdata_fuse_clk2 => [:subbank_0, :efc_scdata_fuse_clk2]
  port :efc_scdata_fuse_clk1 => [:subbank_0, :efc_scdata_fuse_clk1]
  port :subbank_0_decc_in => [:subbank_0, :decc_in]
  port :subbank_0_col_offset => [:subbank_0, :col_offset]
  port :arst_l => [:subbank_0, :arst_l]
  port :cache_way_sel_c3_0 => [:subbank_0, :way_sel]
  port :so_subbank_2 => [:subbank_0, :si]

  instance :subbank_1, ScdataSubbank
  port [:subbank_1, :scdata_scbuf_decc_c6_top_buf] => :subbank_1_scdata_scbuf_decc_c6_top_buf
  port [:subbank_1, :scdata_scbuf_decc_c6_bot_buf] => :subbank_1_scdata_scbuf_decc_c6_bot_buf
  port [:subbank_1, :scbuf_scdata_fbdecc_top_buf] => :subbank_1_scbuf_scdata_fbdecc_top_buf
  port [:subbank_1, :scbuf_scdata_fbdecc_bot_buf] => :subbank_1_scbuf_scdata_fbdecc_bot_buf
  port [:subbank_1, :l2d_fuse_data_out] => :red_fuse_data_1
  port [:subbank_1, :decc_out] => :subbank_1_decc_out
  port [:subbank_1, :so] => :so_subbank_1
  port :cache_wr_en_c3_1 => [:subbank_1, :wr_en]
  port :subbank_1_word_en => [:subbank_1, :word_en]
  port :cache_set_c3_1 => [:subbank_1, :set]
  port :sehold => [:subbank_1, :sehold]
  port :se => [:subbank_1, :se]
  port :subbank_1_scdata_scbuf_decc_top => [:subbank_1, :scdata_scbuf_decc_top]
  port :subbank_1_scdata_scbuf_decc_bot => [:subbank_1, :scdata_scbuf_decc_bot]
  port :subbank_1_scbuf_scdata_fbdecc_top => [:subbank_1, :scbuf_scdata_fbdecc_top]
  port :subbank_1_scbuf_scdata_fbdecc_bot => [:subbank_1, :scbuf_scdata_fbdecc_bot]
  port :rclk => [:subbank_1, :rclk]
  port :mem_write_disable => [:subbank_1, :mem_write_disable]
  port :red_fuse_data_3 => [:subbank_1, :fuse_read_data_in]
  port :fuse_red_subbank1_dshift => [:subbank_1, :fuse_l2d_wren]
  port :fuse_red_rid => [:subbank_1, :fuse_l2d_rid]
  port :fuse_red_read_shift => [:subbank_1, :fuse_l2d_rden]
  port :fuse_red_data => [:subbank_1, :fuse_l2d_data_in]
  port :efc_scdata_fuse_clk2 => [:subbank_1, :efc_scdata_fuse_clk2]
  port :efc_scdata_fuse_clk1 => [:subbank_1, :efc_scdata_fuse_clk1]
  port :subbank_1_decc_in => [:subbank_1, :decc_in]
  port :subbank_1_col_offset => [:subbank_1, :col_offset]
  port :arst_l => [:subbank_1, :arst_l]
  port :cache_way_sel_c3_1 => [:subbank_1, :way_sel]
  port :so_clk_hdr => [:subbank_1, :si]

  instance :subbank_2, ScdataSubbank
  port [:subbank_2, :l2d_fuse_data_out] => :red_fuse_data
  port [:subbank_2, :decc_out] => :subbank_2_decc_out
  port [:subbank_2, :so] => :so_subbank_2
  port :cache_wr_en_c3_2 => [:subbank_2, :wr_en]
  port :subbank_2_word_en => [:subbank_2, :word_en]
  port :cache_set_c3_2 => [:subbank_2, :set]
  port :sehold => [:subbank_2, :sehold]
  port :se => [:subbank_2, :se]
  port :subbank_2_scdata_scbuf_decc_top => [:subbank_2, :scdata_scbuf_decc_top]
  port :subbank_2_scdata_scbuf_decc_bot => [:subbank_2, :scdata_scbuf_decc_bot]
  port :subbank_2_scbuf_scdata_fbdecc_top => [:subbank_2, :scbuf_scdata_fbdecc_top]
  port :subbank_2_scbuf_scdata_fbdecc_bot => [:subbank_2, :scbuf_scdata_fbdecc_bot]
  port :rclk => [:subbank_2, :rclk]
  port :mem_write_disable => [:subbank_2, :mem_write_disable]
  port :red_fuse_data_0 => [:subbank_2, :fuse_read_data_in]
  port :fuse_red_subbank2_dshift => [:subbank_2, :fuse_l2d_wren]
  port :fuse_red_rid => [:subbank_2, :fuse_l2d_rid]
  port :fuse_red_read_shift => [:subbank_2, :fuse_l2d_rden]
  port :fuse_red_data => [:subbank_2, :fuse_l2d_data_in]
  port :efc_scdata_fuse_clk2 => [:subbank_2, :efc_scdata_fuse_clk2]
  port :efc_scdata_fuse_clk1 => [:subbank_2, :efc_scdata_fuse_clk1]
  port :subbank_2_decc_in => [:subbank_2, :decc_in]
  port :subbank_2_col_offset => [:subbank_2, :col_offset]
  port :arst_l => [:subbank_2, :arst_l]
  port :cache_way_sel_c3_2 => [:subbank_2, :way_sel]
  port :so_ctr_io => [:subbank_2, :si]

  instance :subbank_3, ScdataSubbank
  port [:subbank_3, :scdata_scbuf_decc_c6_top_buf] => :subbank_3_scdata_scbuf_decc_c6_top_buf
  port [:subbank_3, :scdata_scbuf_decc_c6_bot_buf] => :subbank_3_scdata_scbuf_decc_c6_bot_buf
  port [:subbank_3, :scbuf_scdata_fbdecc_top_buf] => :subbank_3_scbuf_scdata_fbdecc_top_buf
  port [:subbank_3, :scbuf_scdata_fbdecc_bot_buf] => :subbank_3_scbuf_scdata_fbdecc_bot_buf
  port [:subbank_3, :l2d_fuse_data_out] => :red_fuse_data_3
  port [:subbank_3, :decc_out] => :subbank_3_decc_out
  port [:subbank_3, :se_buf] => :se_buf
  port [:subbank_3, :so] => :so_subbank_3
  port :cache_wr_en_c3_3 => [:subbank_3, :wr_en]
  port :subbank_3_word_en => [:subbank_3, :word_en]
  port :cache_set_c3_3 => [:subbank_3, :set]
  port :sehold => [:subbank_3, :sehold]
  port :se => [:subbank_3, :se]
  port :subbank_3_scdata_scbuf_decc_top => [:subbank_3, :scdata_scbuf_decc_top]
  port :subbank_3_scdata_scbuf_decc_bot => [:subbank_3, :scdata_scbuf_decc_bot]
  port :subbank_3_scbuf_scdata_fbdecc_top => [:subbank_3, :scbuf_scdata_fbdecc_top]
  port :subbank_3_scbuf_scdata_fbdecc_bot => [:subbank_3, :scbuf_scdata_fbdecc_bot]
  port :rclk => [:subbank_3, :rclk]
  port :mem_write_disable => [:subbank_3, :mem_write_disable]
  port :subbank_3_fuse_read_data_in => [:subbank_3, :fuse_read_data_in]
  port :fuse_red_subbank3_dshift => [:subbank_3, :fuse_l2d_wren]
  port :fuse_red_rid => [:subbank_3, :fuse_l2d_rid]
  port :fuse_red_read_shift => [:subbank_3, :fuse_l2d_rden]
  port :fuse_red_data => [:subbank_3, :fuse_l2d_data_in]
  port :efc_scdata_fuse_clk2 => [:subbank_3, :efc_scdata_fuse_clk2]
  port :efc_scdata_fuse_clk1 => [:subbank_3, :efc_scdata_fuse_clk1]
  port :subbank_3_decc_in => [:subbank_3, :decc_in]
  port :subbank_3_col_offset => [:subbank_3, :col_offset]
  port :arst_l => [:subbank_3, :arst_l]
  port :cache_way_sel_c3_3 => [:subbank_3, :way_sel]
  port :so_periph_io => [:subbank_3, :si]

  behavior do
    header_gdbginit_l <= lit(0, width: 1)
    header_adbginit_l <= lit(1, width: 1)
    tstub_arst_l <= lit(1, width: 1)
    tstub_short_chain_so_0 <= lit(0, width: 1)
    tstub_long_chain_so_1 <= lit(0, width: 1)
    tstub_short_chain_so_1 <= lit(0, width: 1)
    tstub_long_chain_so_2 <= lit(0, width: 1)
    tstub_short_chain_so_2 <= lit(0, width: 1)
    sctag_scdata_col_offset_c2_buf <= rep_sctag_scdata_col_offset_c2_buf
    sctag_scdata_set_c2_buf <= rep_sctag_scdata_set_c2_buf
    sctag_scdata_stdecc_c2_buf <= rep_sctag_scdata_stdecc_c2_buf
    sctag_scdata_way_sel_c2_buf <= rep_sctag_scdata_way_sel_c2_buf
    sctag_scdata_word_en_c2_buf <= rep_sctag_scdata_word_en_c2_buf
    scdata_sctag_decc_c6 <= rep_scdata_sctag_decc_c6
    scdata_sctag_decc_c6_ctr <= ctr_scdata_sctag_decc_c6_ctr
    scdata_decc_out_c6 <= ctr_scdata_decc_out_c6
    cache_decc_in_c3 <= ctr_cache_decc_in_c3
    cache_col_offset_c3 <= ctr_cache_col_offset_c3
    cache_word_en_c3 <= ctr_cache_word_en_c3
    cache_way_sel_c3_0 <= ctr_cache_way_sel_c3_0
    cache_set_c3_0 <= ctr_cache_set_c3_0
    cache_way_sel_c3_1 <= ctr_cache_way_sel_c3_1
    cache_set_c3_1 <= ctr_cache_set_c3_1
    cache_way_sel_c3_2 <= ctr_cache_way_sel_c3_2
    cache_set_c3_2 <= ctr_cache_set_c3_2
    cache_way_sel_c3_3 <= ctr_cache_way_sel_c3_3
    cache_set_c3_3 <= ctr_cache_set_c3_3
    scdata_scbuf_decc_out_c7 <= periph_io_scdata_scbuf_decc_out_c7
    scbuf_scdata_fbdecc_c5 <= periph_io_scbuf_scdata_fbdecc_c5
    fuse_red_subbank0_dshift <= efuse_hdr_fuse_red_subbank0_dshift
    fuse_red_subbank1_dshift <= efuse_hdr_fuse_red_subbank1_dshift
    fuse_red_subbank2_dshift <= efuse_hdr_fuse_red_subbank2_dshift
    fuse_red_subbank3_dshift <= efuse_hdr_fuse_red_subbank3_dshift
    fuse_red_rid <= efuse_hdr_fuse_red_rid
    subbank_0_word_en <= cache_word_en_c3[3..0]
    subbank_0_scdata_scbuf_decc_top <= lit(0, width: 156)
    subbank_0_scdata_scbuf_decc_bot <= lit(0, width: 156)
    subbank_0_scbuf_scdata_fbdecc_top <= lit(0, width: 156)
    subbank_0_scbuf_scdata_fbdecc_bot <= lit(0, width: 156)
    subbank_0_decc_in <= cache_decc_in_c3[155..0]
    subbank_0_col_offset <= cache_col_offset_c3[0]
    subbank_1_word_en <= cache_word_en_c3[7..4]
    subbank_1_scdata_scbuf_decc_top <= scdata_decc_out_c6[311..156]
    subbank_1_scdata_scbuf_decc_bot <= scdata_decc_out_c6[155..0]
    subbank_1_scbuf_scdata_fbdecc_top <= scbuf_scdata_fbdecc_c5[311..156]
    subbank_1_scbuf_scdata_fbdecc_bot <= scbuf_scdata_fbdecc_c5[155..0]
    subbank_1_decc_in <= cache_decc_in_c3[311..156]
    subbank_1_col_offset <= cache_col_offset_c3[1]
    subbank_2_word_en <= cache_word_en_c3[11..8]
    subbank_2_scdata_scbuf_decc_top <= lit(0, width: 156)
    subbank_2_scdata_scbuf_decc_bot <= lit(0, width: 156)
    subbank_2_scbuf_scdata_fbdecc_top <= lit(0, width: 156)
    subbank_2_scbuf_scdata_fbdecc_bot <= lit(0, width: 156)
    subbank_2_decc_in <= cache_decc_in_c3[467..312]
    subbank_2_col_offset <= cache_col_offset_c3[2]
    subbank_3_word_en <= cache_word_en_c3[15..12]
    subbank_3_scdata_scbuf_decc_top <= scdata_decc_out_c6[623..468]
    subbank_3_scdata_scbuf_decc_bot <= scdata_decc_out_c6[467..312]
    subbank_3_scbuf_scdata_fbdecc_top <= scbuf_scdata_fbdecc_c5[623..468]
    subbank_3_scbuf_scdata_fbdecc_bot <= scbuf_scdata_fbdecc_c5[467..312]
    subbank_3_fuse_read_data_in <= lit(0, width: 1)
    subbank_3_decc_in <= cache_decc_in_c3[623..468]
    subbank_3_col_offset <= cache_col_offset_c3[3]
    cache_decc_out_c5 <= cat(subbank_3_decc_out, subbank_2_decc_out, subbank_1_decc_out, subbank_0_decc_out)
    scdata_scbuf_decc_c6_buf <= cat(
      subbank_3_scdata_scbuf_decc_c6_top_buf, subbank_3_scdata_scbuf_decc_c6_bot_buf,
      subbank_1_scdata_scbuf_decc_c6_top_buf, subbank_1_scdata_scbuf_decc_c6_bot_buf
    )
    scbuf_scdata_fbdecc_c5_buf <= cat(
      subbank_3_scbuf_scdata_fbdecc_top_buf, subbank_3_scbuf_scdata_fbdecc_bot_buf,
      subbank_1_scbuf_scdata_fbdecc_top_buf, subbank_1_scbuf_scdata_fbdecc_bot_buf
    )
  end
end
