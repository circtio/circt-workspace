# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: scdata_rep.v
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

# design/sys/iop/scdata/rtl/scdata_rep.v:21 (fixed configuration)
class ScdataRep < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "scdata_rep"
  end

  output :sctag_scdata_col_offset_c2_buf, width: 4
  output :sctag_scdata_fb_hit_c3_buf
  output :sctag_scdata_fbrd_c3_buf
  output :sctag_scdata_rd_wr_c2_buf
  output :sctag_scdata_set_c2_buf, width: 10
  output :sctag_scdata_stdecc_c2_buf, width: 78
  output :sctag_scdata_way_sel_c2_buf, width: 12
  output :sctag_scdata_word_en_c2_buf, width: 16
  output :scdata_sctag_decc_c6, width: 156
  input :sctag_scdata_col_offset_c2, width: 4
  input :sctag_scdata_fb_hit_c3
  input :sctag_scdata_fbrd_c3
  input :sctag_scdata_rd_wr_c2
  input :sctag_scdata_set_c2, width: 10
  input :sctag_scdata_stdecc_c2, width: 78
  input :sctag_scdata_way_sel_c2, width: 12
  input :sctag_scdata_word_en_c2, width: 16
  input :scdata_sctag_decc_c6_ctr, width: 156

  behavior do
    sctag_scdata_col_offset_c2_buf <= sctag_scdata_col_offset_c2
    sctag_scdata_fb_hit_c3_buf <= sctag_scdata_fb_hit_c3
    sctag_scdata_fbrd_c3_buf <= sctag_scdata_fbrd_c3
    sctag_scdata_rd_wr_c2_buf <= sctag_scdata_rd_wr_c2
    sctag_scdata_set_c2_buf <= sctag_scdata_set_c2
    sctag_scdata_stdecc_c2_buf <= sctag_scdata_stdecc_c2
    sctag_scdata_way_sel_c2_buf <= sctag_scdata_way_sel_c2
    sctag_scdata_word_en_c2_buf <= sctag_scdata_word_en_c2
    scdata_sctag_decc_c6 <= scdata_sctag_decc_c6_ctr
  end
end
