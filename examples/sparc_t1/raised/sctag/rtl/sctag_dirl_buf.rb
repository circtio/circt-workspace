# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_dirl_buf.v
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

# design/sys/iop/sctag/rtl/sctag_dirl_buf.v:21 (fixed configuration)
class SctagDirlBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_dirl_buf"
  end

  output :lkup_en_c4_buf, width: 8
  output :inval_mask_c4_buf, width: 8
  output :rw_dec_c4_buf, width: 8
  output :rd_en_c4_buf
  output :wr_en_c4_buf
  output :rw_entry_c4_buf, width: 6
  output :lkup_wr_data_c4_buf, width: 33
  output :dir_clear_c4_buf
  input :rd_en_c4
  input :wr_en_c4
  input :inval_mask_c4, width: 8
  input :rw_row_en_c4, width: 2
  input :rw_panel_en_c4, width: 4
  input :rw_entry_c4, width: 6
  input :lkup_row_en_c4, width: 2
  input :lkup_panel_en_c4, width: 4
  input :lkup_wr_data_c4, width: 33
  input :dir_clear_c4

  wire :lkup_en_c4_buf_0_0
  wire :lkup_en_c4_buf_1_1
  wire :lkup_en_c4_buf_2_2
  wire :lkup_en_c4_buf_3_3
  wire :lkup_en_c4_buf_4_4
  wire :lkup_en_c4_buf_5_5
  wire :lkup_en_c4_buf_6_6
  wire :lkup_en_c4_buf_7_7
  wire :rw_dec_c4_buf_0_0
  wire :rw_dec_c4_buf_1_1
  wire :rw_dec_c4_buf_2_2
  wire :rw_dec_c4_buf_3_3
  wire :rw_dec_c4_buf_4_4
  wire :rw_dec_c4_buf_5_5
  wire :rw_dec_c4_buf_6_6
  wire :rw_dec_c4_buf_7_7

  behavior do
    inval_mask_c4_buf <= inval_mask_c4
    rd_en_c4_buf <= rd_en_c4
    wr_en_c4_buf <= wr_en_c4
    rw_entry_c4_buf <= rw_entry_c4
    lkup_wr_data_c4_buf <= lkup_wr_data_c4
    dir_clear_c4_buf <= dir_clear_c4
    lkup_en_c4_buf_0_0 <= (lkup_row_en_c4[0] & lkup_panel_en_c4[0])
    lkup_en_c4_buf_1_1 <= (lkup_row_en_c4[0] & lkup_panel_en_c4[1])
    lkup_en_c4_buf_2_2 <= (lkup_row_en_c4[0] & lkup_panel_en_c4[2])
    lkup_en_c4_buf_3_3 <= (lkup_row_en_c4[0] & lkup_panel_en_c4[3])
    lkup_en_c4_buf_4_4 <= (lkup_row_en_c4[1] & lkup_panel_en_c4[0])
    lkup_en_c4_buf_5_5 <= (lkup_row_en_c4[1] & lkup_panel_en_c4[1])
    lkup_en_c4_buf_6_6 <= (lkup_row_en_c4[1] & lkup_panel_en_c4[2])
    lkup_en_c4_buf_7_7 <= (lkup_row_en_c4[1] & lkup_panel_en_c4[3])
    lkup_en_c4_buf <= cat(
      lkup_en_c4_buf_7_7, lkup_en_c4_buf_6_6, lkup_en_c4_buf_5_5, lkup_en_c4_buf_4_4,
      lkup_en_c4_buf_3_3, lkup_en_c4_buf_2_2, lkup_en_c4_buf_1_1, lkup_en_c4_buf_0_0
    )
    rw_dec_c4_buf_0_0 <= (rw_row_en_c4[0] & rw_panel_en_c4[0])
    rw_dec_c4_buf_1_1 <= (rw_row_en_c4[0] & rw_panel_en_c4[1])
    rw_dec_c4_buf_2_2 <= (rw_row_en_c4[0] & rw_panel_en_c4[2])
    rw_dec_c4_buf_3_3 <= (rw_row_en_c4[0] & rw_panel_en_c4[3])
    rw_dec_c4_buf_4_4 <= (rw_row_en_c4[1] & rw_panel_en_c4[0])
    rw_dec_c4_buf_5_5 <= (rw_row_en_c4[1] & rw_panel_en_c4[1])
    rw_dec_c4_buf_6_6 <= (rw_row_en_c4[1] & rw_panel_en_c4[2])
    rw_dec_c4_buf_7_7 <= (rw_row_en_c4[1] & rw_panel_en_c4[3])
    rw_dec_c4_buf <= cat(
      rw_dec_c4_buf_7_7, rw_dec_c4_buf_6_6, rw_dec_c4_buf_5_5, rw_dec_c4_buf_4_4, rw_dec_c4_buf_3_3,
      rw_dec_c4_buf_2_2, rw_dec_c4_buf_1_1, rw_dec_c4_buf_0_0
    )
  end
end
