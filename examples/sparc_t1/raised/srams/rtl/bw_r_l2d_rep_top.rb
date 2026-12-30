# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_l2d_rep_top.v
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

# design/sys/iop/srams/rtl/bw_r_l2d_rep_top.v:21 (fixed configuration)
class BwRL2dRepTop < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_r_l2d_rep_top"
  end

  output :word_en_buf, width: 4
  output :col_offset_buf
  output :set_buf, width: 10
  output :wr_en_buf
  output :way_sel_buf, width: 12
  output :decc_in_buf, width: 156
  output :fbdt_l, width: 156
  output :fbdb_l, width: 156
  output :scdata_scbuf_decc_top_buf, width: 156
  output :scdata_scbuf_decc_bot_buf, width: 156
  input :word_en_l, width: 4
  input :col_offset_l
  input :set_l, width: 10
  input :wr_en_l
  input :way_sel_l, width: 12
  input :decc_in_l, width: 156
  input :scbuf_scdata_fbdecc_top, width: 156
  input :scbuf_scdata_fbdecc_bot, width: 156
  input :sbdt_l, width: 156
  input :sbdb_l, width: 156

  behavior do
    word_en_buf <= (~word_en_l)
    col_offset_buf <= (~col_offset_l)
    set_buf <= (~set_l)
    wr_en_buf <= (~wr_en_l)
    way_sel_buf <= (~way_sel_l)
    decc_in_buf <= (~decc_in_l)
    fbdt_l <= (~scbuf_scdata_fbdecc_top)
    fbdb_l <= (~scbuf_scdata_fbdecc_bot)
    scdata_scbuf_decc_top_buf <= (~sbdt_l)
    scdata_scbuf_decc_bot_buf <= (~sbdb_l)
  end
end
