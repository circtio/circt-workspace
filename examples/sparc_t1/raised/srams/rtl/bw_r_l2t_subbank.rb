# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_l2t.v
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

# design/sys/iop/srams/rtl/bw_r_l2t.v:651 (fixed configuration)
class BwRL2tSubbank < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_l2t_subbank"
  end

  output :sout
  output :wayselect0
  output :wayselect1
  output :tag_way0, width: 28
  output :tag_way1, width: 28
  output :red_reg_q_array2, width: 7
  output :red_reg_enq_array2, width: 2
  input :index, width: 10
  input :bist_index, width: 10
  input :wr_en
  input :bist_wr_en
  input :rd_en
  input :bist_rd_en
  input :way, width: 2
  input :bist_way, width: 2
  input :wd_b_l, width: 28
  input :lkuptag, width: 27
  input :rclk
  input :sehold
  input :se
  input :sin
  input :rst_tri_en
  input :arst_l
  input :gbl_red_rid, width: 2
  input :gbl_red_reg_en, width: 2
  input :gbl_red_reg_d, width: 7
  input :fclk1
  input :gbl_red_bank_id_top
  input :gbl_red_bank_id_bottom
  input :gbl_red_wr_en

  wire :temp_wayselect0
  wire :temp_wayselect1
  wire :temp_tag_way0, width: 28
  wire :temp_tag_way1, width: 28
  wire :index_d1, width: 10
  wire :way_d1, width: 2
  wire :wren_d1
  wire :rden_d1
  wire :rid_subbank0_reg0, width: 8
  wire :rid_subbank0_reg1, width: 8
  wire :rid_subbank0_reg2, width: 9
  wire :rid_subbank0_reg3, width: 9
  wire :rid_subbank1_reg0, width: 8
  wire :rid_subbank1_reg1, width: 8
  wire :rid_subbank1_reg2, width: 9
  wire :rid_subbank1_reg3, width: 9
  wire :red_reg, width: 4
  wire :release_write, width: 13
  wire :fuse0, width: 9
  wire :fuse1, width: 9
  wire :fuse2, width: 10
  wire :fuse3, width: 10
  wire :fuse4, width: 9
  wire :fuse5, width: 9
  wire :fuse6, width: 10
  wire :fuse7, width: 10
  wire :rclk_n
  wire :way0_write_en
  wire :way0_write_data, width: 28
  wire :way1_write_en
  wire :way1_write_data, width: 28

  memory :way0, depth: 1024, width: 28
  memory :way1, depth: 1024, width: 28
  sync_write :way0, clock: :rclk_n, enable: :way0_write_en,
             addr: :index_d1, data: :way0_write_data
  sync_write :way1, clock: :rclk_n, enable: :way1_write_en,
             addr: :index_d1, data: :way1_write_data

  sequential clock: :arst_l do
    release_write <= mux(gbl_red_wr_en, cat(red_reg, gbl_red_reg_d, gbl_red_reg_en), lit(0, width: 13))
  end

  sequential clock: :fclk1, reset: :arst_l, reset_active_low: true,
             reset_values: { fuse0: 0 } do
    fuse0 <= mux((gbl_red_wr_en & (red_reg == lit(8, width: 4))), cat(lit(1, width: 1), gbl_red_reg_d[5..0], gbl_red_reg_en), fuse0)
  end

  sequential clock: :fclk1, reset: :arst_l, reset_active_low: true,
             reset_values: { fuse1: 0 } do
    fuse1 <= mux((gbl_red_wr_en & (red_reg == lit(9, width: 4))), cat(lit(1, width: 1), gbl_red_reg_d[5..0], gbl_red_reg_en), fuse1)
  end

  sequential clock: :fclk1, reset: :arst_l, reset_active_low: true,
             reset_values: { fuse2: 0 } do
    fuse2 <= mux((gbl_red_wr_en & (red_reg == lit(10, width: 4))), cat(lit(1, width: 1), gbl_red_reg_d, gbl_red_reg_en), fuse2)
  end

  sequential clock: :fclk1, reset: :arst_l, reset_active_low: true,
             reset_values: { fuse3: 0 } do
    fuse3 <= mux((gbl_red_wr_en & (red_reg == lit(11, width: 4))), cat(lit(1, width: 1), gbl_red_reg_d, gbl_red_reg_en), fuse3)
  end

  sequential clock: :fclk1, reset: :arst_l, reset_active_low: true,
             reset_values: { fuse4: 0 } do
    fuse4 <= mux((gbl_red_wr_en & (red_reg == lit(4, width: 4))), cat(lit(1, width: 1), gbl_red_reg_d[5..0], gbl_red_reg_en), fuse4)
  end

  sequential clock: :fclk1, reset: :arst_l, reset_active_low: true,
             reset_values: { fuse5: 0 } do
    fuse5 <= mux((gbl_red_wr_en & (red_reg == lit(5, width: 4))), cat(lit(1, width: 1), gbl_red_reg_d[5..0], gbl_red_reg_en), fuse5)
  end

  sequential clock: :fclk1, reset: :arst_l, reset_active_low: true,
             reset_values: { fuse6: 0 } do
    fuse6 <= mux((gbl_red_wr_en & (red_reg == lit(6, width: 4))), cat(lit(1, width: 1), gbl_red_reg_d, gbl_red_reg_en), fuse6)
  end

  sequential clock: :fclk1, reset: :arst_l, reset_active_low: true,
             reset_values: { fuse7: 0 } do
    fuse7 <= mux((gbl_red_wr_en & (red_reg == lit(7, width: 4))), cat(lit(1, width: 1), gbl_red_reg_d, gbl_red_reg_en), fuse7)
  end

  sequential clock: :rclk do
    index_d1 <= mux(sehold, index_d1, mux((bist_wr_en | bist_rd_en), bist_index, index))
    way_d1 <= mux(sehold, way_d1, mux((bist_wr_en | bist_rd_en), bist_way, way))
    wren_d1 <= mux(sehold, wren_d1, (bist_wr_en | wr_en))
    rden_d1 <= mux(sehold, rden_d1, (bist_rd_en | rd_en))
  end

  sequential clock: :rclk do
    wayselect0 <= temp_wayselect0
    wayselect1 <= temp_wayselect1
    tag_way0 <= temp_tag_way0
    tag_way1 <= temp_tag_way1
  end

  behavior do
    red_reg <= cat(gbl_red_bank_id_top, gbl_red_bank_id_bottom, gbl_red_rid)
    _rid_subbank0_reg0_1 = mux((arst_l & (release_write[12..9] == lit(8, width: 4))), release_write[7..0], lit(0, width: 8))
    rid_subbank0_reg0 <= mux(fuse0[8], fuse0[7..0], _rid_subbank0_reg0_1)
    _rid_subbank0_reg1_2 = mux((arst_l & (release_write[12..9] == lit(9, width: 4))), release_write[7..0], lit(0, width: 8))
    rid_subbank0_reg1 <= mux(fuse1[8], fuse1[7..0], _rid_subbank0_reg1_2)
    _rid_subbank0_reg2_3 = mux((arst_l & (release_write[12..9] == lit(10, width: 4))), release_write[8..0], lit(0, width: 9))
    rid_subbank0_reg2 <= mux(fuse2[9], fuse2[8..0], _rid_subbank0_reg2_3)
    _rid_subbank0_reg3_4 = mux((arst_l & (release_write[12..9] == lit(11, width: 4))), release_write[8..0], lit(0, width: 9))
    rid_subbank0_reg3 <= mux(fuse3[9], fuse3[8..0], _rid_subbank0_reg3_4)
    _rid_subbank1_reg0_5 = mux((arst_l & (release_write[12..9] == lit(4, width: 4))), release_write[7..0], lit(0, width: 8))
    rid_subbank1_reg0 <= mux(fuse4[8], fuse4[7..0], _rid_subbank1_reg0_5)
    _rid_subbank1_reg1_6 = mux((arst_l & (release_write[12..9] == lit(5, width: 4))), release_write[7..0], lit(0, width: 8))
    rid_subbank1_reg1 <= mux(fuse5[8], fuse5[7..0], _rid_subbank1_reg1_6)
    _rid_subbank1_reg2_7 = mux((arst_l & (release_write[12..9] == lit(6, width: 4))), release_write[8..0], lit(0, width: 9))
    rid_subbank1_reg2 <= mux(fuse6[9], fuse6[8..0], _rid_subbank1_reg2_7)
    _rid_subbank1_reg3_8 = mux((arst_l & (release_write[12..9] == lit(7, width: 4))), release_write[8..0], lit(0, width: 9))
    rid_subbank1_reg3 <= mux(fuse7[9], fuse7[8..0], _rid_subbank1_reg3_8)
    red_reg_enq_array2 <= case_expr(red_reg, {
      8 => cat(lit(0, width: 1), rid_subbank0_reg0)[1..0],
      9 => cat(lit(0, width: 1), rid_subbank0_reg1)[1..0],
      10 => rid_subbank0_reg2[1..0],
      11 => rid_subbank0_reg3[1..0],
      4 => cat(lit(0, width: 1), rid_subbank1_reg0)[1..0],
      5 => cat(lit(0, width: 1), rid_subbank1_reg1)[1..0],
      6 => rid_subbank1_reg2[1..0],
      7 => rid_subbank1_reg3[1..0]
    }, default: lit(0, width: 2), width: 2)
    red_reg_q_array2 <= case_expr(red_reg, {
      8 => cat(lit(0, width: 1), rid_subbank0_reg0)[8..2],
      9 => cat(lit(0, width: 1), rid_subbank0_reg1)[8..2],
      10 => rid_subbank0_reg2[8..2],
      11 => rid_subbank0_reg3[8..2],
      4 => cat(lit(0, width: 1), rid_subbank1_reg0)[8..2],
      5 => cat(lit(0, width: 1), rid_subbank1_reg1)[8..2],
      6 => rid_subbank1_reg2[8..2],
      7 => rid_subbank1_reg3[8..2]
    }, default: lit(0, width: 7), width: 7)
    temp_wayselect0 <= mux(rden_d1, (lkuptag == temp_tag_way0[27..1]).resize(32), lit(0, width: 32)).resize(1)
    temp_wayselect1 <= mux(rden_d1, (lkuptag == temp_tag_way1[27..1]).resize(32), lit(0, width: 32)).resize(1)
    temp_tag_way0 <= mux((rden_d1 & (~wren_d1)), mem_read_expr(:way0, index_d1, width: 28), lit(0, width: 28))
    temp_tag_way1 <= mux((rden_d1 & (~wren_d1)), mem_read_expr(:way1, index_d1, width: 28), lit(0, width: 28))
    rclk_n <= (~rclk)
    way0_write_en <= ((wren_d1 & (~rst_tri_en)) & (way_d1 == lit(1, width: 2)))
    way0_write_data <= (~wd_b_l)
    way1_write_en <= ((wren_d1 & (~rst_tri_en)) & (way_d1 == lit(2, width: 2)))
    way1_write_data <= (~wd_b_l)
    sout <= lit(0, width: 1)
  end
end
