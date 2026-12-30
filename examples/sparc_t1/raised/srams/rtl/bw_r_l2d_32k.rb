# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_l2d_32k.v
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

# design/sys/iop/srams/rtl/bw_r_l2d_32k.v:27 (fixed configuration)
class BwRL2d32k < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_l2d_32k"
  end

  output :decc_out, width: 156
  output :so
  output :l2d_fuse_data_out
  input :decc_in_l, width: 156
  input :decc_read_in, width: 156
  input :word_en_l, width: 4
  input :way_sel_l, width: 2
  input :set_l, width: 10
  input :col_offset_l
  input :wr_en_l
  input :rclk
  input :arst_l
  input :mem_write_disable
  input :sehold
  input :se
  input :si
  input :fuse_l2d_wren
  input :fuse_l2d_rden
  input :fuse_l2d_rid, width: 3
  input :fuse_clk1
  input :fuse_clk2
  input :fuse_l2d_data_in
  input :fuse_read_data_in

  wire :tmp_decc_out, width: 156
  wire :decc_out_tmp, width: 156
  wire :reg_decc_in, width: 156
  wire :acc_en_d1
  wire :way_sel_d1, width: 2
  wire :set_d1, width: 10
  wire :word_en_d1, width: 4
  wire :wr_en_d1
  wire :decc_in_d1, width: 156
  wire :decc_out_d1, width: 156
  wire :col_offset_d1
  wire :way_sel_sehold, width: 2
  wire :set_sehold, width: 10
  wire :word_en_sehold, width: 4
  wire :wr_en_sehold
  wire :decc_in_sehold, width: 156
  wire :col_offset
  wire :keep_rd_out
  wire :stop_1_cyc
  wire :write_mask, width: 156
  wire :old_data, width: 156
  wire :merged, width: 156
  wire :s_red_reg0, width: 9
  wire :s_red_reg1, width: 9
  wire :s_red_reg2, width: 9
  wire :s_red_reg3, width: 9
  wire :s_red_reg4, width: 9
  wire :s_red_reg5, width: 9
  wire :m_red_reg0, width: 9
  wire :m_red_reg1, width: 9
  wire :m_red_reg2, width: 9
  wire :m_red_reg3, width: 9
  wire :m_red_reg4, width: 9
  wire :m_red_reg5, width: 9
  wire :way0_decc_write_en
  wire :way1_decc_write_en

  memory :way0_decc, depth: 1024, width: 156
  memory :way1_decc, depth: 1024, width: 156
  sync_write :way0_decc, clock: :rclk, enable: :way0_decc_write_en,
             addr: :set_sehold, data: :merged
  sync_write :way1_decc, clock: :rclk, enable: :way1_decc_write_en,
             addr: :set_sehold, data: :merged

  sequential clock: :rclk do
    stop_1_cyc <= (col_offset & reduce_or(way_sel_sehold))
    keep_rd_out <= (acc_en_d1 & (~wr_en_d1))
  end

  sequential clock: :rclk do
    col_offset_d1 <= col_offset
    way_sel_d1 <= way_sel_sehold
    set_d1 <= set_sehold
    word_en_d1 <= word_en_sehold
    wr_en_d1 <= wr_en_sehold
    decc_in_d1 <= (~decc_in_l)
    decc_out_d1 <= decc_out_tmp
  end

  behavior do
    wr_en_sehold <= mux(sehold, wr_en_d1, (~wr_en_l))
    set_sehold <= mux(sehold, set_d1, (~set_l))
    way_sel_sehold <= mux(sehold, way_sel_d1, (~way_sel_l))
    word_en_sehold <= mux(sehold, word_en_d1, (~word_en_l))
    col_offset <= mux((stop_1_cyc | mem_write_disable), lit(0, width: 1), (~col_offset_l))
    acc_en_d1 <= (col_offset_d1 & reduce_or(way_sel_d1))
    write_mask <= cat(
      word_en_sehold[3].replicate(39), word_en_sehold[2].replicate(39),
      word_en_sehold[1].replicate(39), word_en_sehold[0].replicate(39)
    )
    old_data <= mux(way_sel_sehold[0], mem_read_expr(:way0_decc, set_sehold, width: 156), mem_read_expr(:way1_decc, set_sehold, width: 156))
    merged <= ((old_data & (~write_mask)) | ((~decc_in_l) & write_mask))
    way0_decc_write_en <= ((col_offset & wr_en_sehold) & way_sel_sehold[0])
    way1_decc_write_en <= ((col_offset & wr_en_sehold) & way_sel_sehold[1])
    _decc_out_tmp_1 = mux(way_sel_d1[0], mem_read_expr(:way0_decc, set_d1, width: 156), mem_read_expr(:way1_decc, set_d1, width: 156))
    decc_out_tmp <= mux((acc_en_d1 & (~wr_en_d1)), _decc_out_tmp_1, lit(0, width: 156))
    decc_out <= mux((acc_en_d1 & (~wr_en_d1)), lit(0, width: 156), mux(keep_rd_out, (decc_out_d1 | decc_read_in), (decc_out_tmp | decc_read_in)))
    l2d_fuse_data_out <= s_red_reg5[8]
    _m_red_reg0_2 = mux((fuse_l2d_rid == lit(5, width: 3)), cat(s_red_reg0[7..0], fuse_l2d_data_in), mux((~arst_l), lit(0, width: 9), m_red_reg0))
    _m_red_reg0_3 = mux(fuse_l2d_rden, cat(s_red_reg0[7..0], fuse_read_data_in), mux((~arst_l), lit(0, width: 9), m_red_reg0))
    m_red_reg0 <= mux((arst_l & fuse_clk1), mux(fuse_l2d_wren, _m_red_reg0_2, _m_red_reg0_3), mux((~arst_l), lit(0, width: 9), m_red_reg0))
    _m_red_reg1_4 = case_expr(fuse_l2d_rid, {
      5 => mux((~arst_l), lit(0, width: 9), m_red_reg1),
      3 => cat(s_red_reg1[7..0], fuse_l2d_data_in)
    }, default: mux((~arst_l), lit(0, width: 9), m_red_reg1), width: 9)
    _m_red_reg1_5 = mux(fuse_l2d_rden, cat(s_red_reg1[7..0], s_red_reg0[8]), mux((~arst_l), lit(0, width: 9), m_red_reg1))
    m_red_reg1 <= mux((arst_l & fuse_clk1), mux(fuse_l2d_wren, _m_red_reg1_4, _m_red_reg1_5), mux((~arst_l), lit(0, width: 9), m_red_reg1))
    _m_red_reg2_6 = case_expr(fuse_l2d_rid, {
      5 => mux((~arst_l), lit(0, width: 9), m_red_reg2),
      3 => mux((~arst_l), lit(0, width: 9), m_red_reg2),
      2 => cat(s_red_reg2[7..0], fuse_l2d_data_in)
    }, default: mux((~arst_l), lit(0, width: 9), m_red_reg2), width: 9)
    _m_red_reg2_7 = mux(fuse_l2d_rden, cat(s_red_reg2[7..0], s_red_reg1[8]), mux((~arst_l), lit(0, width: 9), m_red_reg2))
    m_red_reg2 <= mux((arst_l & fuse_clk1), mux(fuse_l2d_wren, _m_red_reg2_6, _m_red_reg2_7), mux((~arst_l), lit(0, width: 9), m_red_reg2))
    _m_red_reg3_8 = case_expr(fuse_l2d_rid, {
      5 => mux((~arst_l), lit(0, width: 9), m_red_reg3),
      3 => mux((~arst_l), lit(0, width: 9), m_red_reg3),
      2 => mux((~arst_l), lit(0, width: 9), m_red_reg3),
      4 => cat(s_red_reg3[7..0], fuse_l2d_data_in)
    }, default: mux((~arst_l), lit(0, width: 9), m_red_reg3), width: 9)
    _m_red_reg3_9 = mux(fuse_l2d_rden, cat(s_red_reg3[7..0], s_red_reg2[8]), mux((~arst_l), lit(0, width: 9), m_red_reg3))
    m_red_reg3 <= mux((arst_l & fuse_clk1), mux(fuse_l2d_wren, _m_red_reg3_8, _m_red_reg3_9), mux((~arst_l), lit(0, width: 9), m_red_reg3))
    _m_red_reg4_10 = case_expr(fuse_l2d_rid, {
      5 => mux((~arst_l), lit(0, width: 9), m_red_reg4),
      3 => mux((~arst_l), lit(0, width: 9), m_red_reg4),
      2 => mux((~arst_l), lit(0, width: 9), m_red_reg4),
      4 => mux((~arst_l), lit(0, width: 9), m_red_reg4),
      1 => cat(s_red_reg4[7..0], fuse_l2d_data_in)
    }, default: mux((~arst_l), lit(0, width: 9), m_red_reg4), width: 9)
    _m_red_reg4_11 = mux(fuse_l2d_rden, cat(s_red_reg4[7..0], s_red_reg3[8]), mux((~arst_l), lit(0, width: 9), m_red_reg4))
    m_red_reg4 <= mux((arst_l & fuse_clk1), mux(fuse_l2d_wren, _m_red_reg4_10, _m_red_reg4_11), mux((~arst_l), lit(0, width: 9), m_red_reg4))
    _m_red_reg5_12 = case_expr(fuse_l2d_rid, {
      5 => mux((~arst_l), lit(0, width: 9), m_red_reg5),
      3 => mux((~arst_l), lit(0, width: 9), m_red_reg5),
      2 => mux((~arst_l), lit(0, width: 9), m_red_reg5),
      4 => mux((~arst_l), lit(0, width: 9), m_red_reg5),
      1 => mux((~arst_l), lit(0, width: 9), m_red_reg5),
      0 => cat(s_red_reg5[7..0], fuse_l2d_data_in)
    }, default: mux((~arst_l), lit(0, width: 9), m_red_reg5), width: 9)
    _m_red_reg5_13 = mux(fuse_l2d_rden, cat(s_red_reg5[7..0], s_red_reg4[8]), mux((~arst_l), lit(0, width: 9), m_red_reg5))
    m_red_reg5 <= mux((arst_l & fuse_clk1), mux(fuse_l2d_wren, _m_red_reg5_12, _m_red_reg5_13), mux((~arst_l), lit(0, width: 9), m_red_reg5))
    _s_red_reg0_14 = mux(fuse_l2d_wren, mux((fuse_l2d_rid == lit(5, width: 3)), m_red_reg0, s_red_reg0), mux(fuse_l2d_rden, m_red_reg0, s_red_reg0))
    s_red_reg0 <= mux(fuse_clk2, _s_red_reg0_14, s_red_reg0)
    _s_red_reg1_15 = case_expr(fuse_l2d_rid, {
      5 => s_red_reg1,
      3 => m_red_reg1
    }, default: s_red_reg1, width: 9)
    s_red_reg1 <= mux(fuse_clk2, mux(fuse_l2d_wren, _s_red_reg1_15, mux(fuse_l2d_rden, m_red_reg1, s_red_reg1)), s_red_reg1)
    _s_red_reg2_16 = case_expr(fuse_l2d_rid, {
      5 => s_red_reg2,
      3 => s_red_reg2,
      2 => m_red_reg2
    }, default: s_red_reg2, width: 9)
    s_red_reg2 <= mux(fuse_clk2, mux(fuse_l2d_wren, _s_red_reg2_16, mux(fuse_l2d_rden, m_red_reg2, s_red_reg2)), s_red_reg2)
    _s_red_reg3_17 = case_expr(fuse_l2d_rid, {
      5 => s_red_reg3,
      3 => s_red_reg3,
      2 => s_red_reg3,
      4 => m_red_reg3
    }, default: s_red_reg3, width: 9)
    s_red_reg3 <= mux(fuse_clk2, mux(fuse_l2d_wren, _s_red_reg3_17, mux(fuse_l2d_rden, m_red_reg3, s_red_reg3)), s_red_reg3)
    _s_red_reg4_18 = case_expr(fuse_l2d_rid, {
      5 => s_red_reg4,
      3 => s_red_reg4,
      2 => s_red_reg4,
      4 => s_red_reg4,
      1 => m_red_reg4
    }, default: s_red_reg4, width: 9)
    s_red_reg4 <= mux(fuse_clk2, mux(fuse_l2d_wren, _s_red_reg4_18, mux(fuse_l2d_rden, m_red_reg4, s_red_reg4)), s_red_reg4)
    _s_red_reg5_19 = case_expr(fuse_l2d_rid, {
      5 => s_red_reg5,
      3 => s_red_reg5,
      2 => s_red_reg5,
      4 => s_red_reg5,
      1 => s_red_reg5,
      0 => m_red_reg5
    }, default: s_red_reg5, width: 9)
    s_red_reg5 <= mux(fuse_clk2, mux(fuse_l2d_wren, _s_red_reg5_19, mux(fuse_l2d_rden, m_red_reg5, s_red_reg5)), s_red_reg5)
    so <= lit(0, width: 1)
  end
end
