# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_vuad_ctl.v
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

# design/sys/iop/sctag/rtl/sctag_vuad_ctl.v:24 (fixed configuration)
class SctagVuadCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_vuad_ctl"
  end

  output :so
  output :rd_addr1_r0, width: 5
  output :rd_addr2_r0, width: 5
  output :rd_addr_sel_r0
  output :wr_addr_r0, width: 5
  output :word_en_r0, width: 4
  output :wr_en_r0c0
  output :wr_en_r0c1
  output :mux1_h_sel_r0, width: 4
  output :mux1_l_sel_r0, width: 4
  output :mux2_sel_r0
  output :rd_en_r0
  output :rd_addr1_r1, width: 5
  output :rd_addr2_r1, width: 5
  output :rd_addr_sel_r1
  output :wr_addr_r1, width: 5
  output :word_en_r1, width: 4
  output :wr_en_r1c0
  output :wr_en_r1c1
  output :rd_en_r1
  output :rd_addr1_r2, width: 5
  output :rd_addr2_r2, width: 5
  output :rd_addr_sel_r2
  output :wr_addr_r2, width: 5
  output :word_en_r2, width: 4
  output :wr_en_r2c0
  output :wr_en_r2c1
  output :mux1_h_sel_r2, width: 4
  output :mux1_l_sel_r2, width: 4
  output :mux2_sel_r2
  output :rd_en_r2
  output :rd_addr1_r3, width: 5
  output :rd_addr2_r3, width: 5
  output :rd_addr_sel_r3
  output :wr_addr_r3, width: 5
  output :word_en_r3, width: 4
  output :wr_en_r3c0
  output :wr_en_r3c1
  output :rd_en_r3
  output :rd_addr1_r4, width: 5
  output :rd_addr2_r4, width: 5
  output :rd_addr_sel_r4
  output :wr_addr_r4, width: 5
  output :word_en_r4, width: 4
  output :wr_en_r4c0
  output :wr_en_r4c1
  output :mux1_h_sel_r4, width: 4
  output :mux1_l_sel_r4, width: 4
  output :mux2_sel_r4
  output :rd_en_r4
  output :rd_addr1_r5, width: 5
  output :rd_addr2_r5, width: 5
  output :rd_addr_sel_r5
  output :wr_addr_r5, width: 5
  output :word_en_r5, width: 4
  output :wr_en_r5c0
  output :wr_en_r5c1
  output :rd_en_r5
  output :rd_addr1_r6, width: 5
  output :rd_addr2_r6, width: 5
  output :rd_addr_sel_r6
  output :wr_addr_r6, width: 5
  output :word_en_r6, width: 4
  output :wr_en_r6c0
  output :wr_en_r6c1
  output :mux1_h_sel_r6, width: 4
  output :mux1_l_sel_r6, width: 4
  output :mux2_sel_r6
  output :rd_en_r6
  output :rd_addr1_r7, width: 5
  output :rd_addr2_r7, width: 5
  output :rd_addr_sel_r7
  output :wr_addr_r7, width: 5
  output :word_en_r7, width: 4
  output :wr_en_r7c0
  output :wr_en_r7c1
  output :rd_en_r7
  output :mux_sel, width: 4
  input :rd_addr1, width: 10
  input :rd_addr2, width: 10
  input :rd_addr_sel
  input :wr_addr, width: 10
  input :wr_en0
  input :wr_en1
  input :array_rd_en
  input :rclk
  input :si
  input :se
  input :sehold

  wire :wr_addr_entry, width: 5
  wire :wr_word_en, width: 4
  wire :wr_en, width: 8
  wire :addr1to0_px2, width: 2
  wire :addr7_px2
  wire :addr9to8_px2, width: 2
  wire :addr1to0_c1, width: 2
  wire :addr7_c1
  wire :addr9to8_c1, width: 2
  wire :clk_1
  wire :clk_buf_tmb_l
  wire :mux_addr1to0_px2_dout, width: 2
  wire :mux_addr1to0_px2_in0, width: 2
  wire :mux_addr1to0_px2_in1, width: 2
  wire :mux_addr1to0_px2_sel1
  wire :ff_addr1to0_c1_q, width: 2
  wire :ff_addr1to0_c1_si, width: 2
  wire :mux_addr9to8_px2_dout, width: 2
  wire :mux_addr9to8_px2_in0, width: 2
  wire :mux_addr9to8_px2_in1, width: 2
  wire :mux_addr9to8_px2_sel1
  wire :ff_addr9to8_c1_q, width: 2
  wire :ff_addr9to8_c1_si, width: 2
  wire :mux_addr7_px2_in0
  wire :mux_addr7_px2_in1
  wire :mux_addr7_px2_sel1
  wire :ff_addr7_c1_si
  wire :wr_word_en_0_0
  wire :wr_word_en_1_1
  wire :wr_word_en_2_2
  wire :wr_word_en_3_3
  wire :wr_en_0_0
  wire :wr_en_1_1
  wire :wr_en_2_2
  wire :wr_en_3_3
  wire :wr_en_4_4
  wire :wr_en_5_5
  wire :wr_en_6_6
  wire :wr_en_7_7
  wire :mux1_h_sel_r0_0_0
  wire :mux1_h_sel_r0_1_1
  wire :mux1_h_sel_r0_2_2
  wire :mux1_h_sel_r0_3_3
  wire :mux1_h_sel_r2_0_0
  wire :mux1_h_sel_r2_1_1
  wire :mux1_h_sel_r2_2_2
  wire :mux1_h_sel_r2_3_3
  wire :mux_sel_0_0
  wire :mux_sel_1_1
  wire :mux_sel_2_2
  wire :mux_sel_3_3
  wire :mux1_h_sel_r4_0_0
  wire :mux1_h_sel_r4_1_1
  wire :mux1_h_sel_r4_2_2
  wire :mux1_h_sel_r4_3_3
  wire :mux1_h_sel_r6_0_0
  wire :mux1_h_sel_r6_1_1
  wire :mux1_h_sel_r6_2_2
  wire :mux1_h_sel_r6_3_3

  instance :clk_buf, ClkenBuf
  port [:clk_buf, :clk] => :clk_1
  port :rclk => [:clk_buf, :rclk]
  port :sehold => [:clk_buf, :enb_l]
  port :clk_buf_tmb_l => [:clk_buf, :tmb_l]

  instance :mux_addr1to0_px2, Mux2ds104, SIZE: 2
  port [:mux_addr1to0_px2, :dout] => :mux_addr1to0_px2_dout
  port :mux_addr1to0_px2_in0 => [:mux_addr1to0_px2, :in0]
  port :mux_addr1to0_px2_in1 => [:mux_addr1to0_px2, :in1]
  port :rd_addr_sel => [:mux_addr1to0_px2, :sel0]
  port :mux_addr1to0_px2_sel1 => [:mux_addr1to0_px2, :sel1]

  instance :ff_addr1to0_c1, DffS76, SIZE: 2
  port :addr1to0_px2 => [:ff_addr1to0_c1, :din]
  port :clk_1 => [:ff_addr1to0_c1, :clk]
  port [:ff_addr1to0_c1, :q] => :ff_addr1to0_c1_q
  port :se => [:ff_addr1to0_c1, :se]
  port :ff_addr1to0_c1_si => [:ff_addr1to0_c1, :si]

  instance :mux_addr9to8_px2, Mux2ds104, SIZE: 2
  port [:mux_addr9to8_px2, :dout] => :mux_addr9to8_px2_dout
  port :mux_addr9to8_px2_in0 => [:mux_addr9to8_px2, :in0]
  port :mux_addr9to8_px2_in1 => [:mux_addr9to8_px2, :in1]
  port :rd_addr_sel => [:mux_addr9to8_px2, :sel0]
  port :mux_addr9to8_px2_sel1 => [:mux_addr9to8_px2, :sel1]

  instance :ff_addr9to8_c1, DffS76, SIZE: 2
  port :addr9to8_px2 => [:ff_addr9to8_c1, :din]
  port :clk_1 => [:ff_addr9to8_c1, :clk]
  port [:ff_addr9to8_c1, :q] => :ff_addr9to8_c1_q
  port :se => [:ff_addr9to8_c1, :se]
  port :ff_addr9to8_c1_si => [:ff_addr9to8_c1, :si]

  instance :mux_addr7_px2, Mux2ds77, SIZE: 1
  port [:mux_addr7_px2, :dout] => :addr7_px2
  port :mux_addr7_px2_in0 => [:mux_addr7_px2, :in0]
  port :mux_addr7_px2_in1 => [:mux_addr7_px2, :in1]
  port :rd_addr_sel => [:mux_addr7_px2, :sel0]
  port :mux_addr7_px2_sel1 => [:mux_addr7_px2, :sel1]

  instance :ff_addr7_c1, DffS0, SIZE: 1
  port :addr7_px2 => [:ff_addr7_c1, :din]
  port :clk_1 => [:ff_addr7_c1, :clk]
  port [:ff_addr7_c1, :q] => :addr7_c1
  port :se => [:ff_addr7_c1, :se]
  port :ff_addr7_c1_si => [:ff_addr7_c1, :si]

  behavior do
    wr_addr_entry <= wr_addr[6..2]
    rd_addr1_r0 <= rd_addr1[6..2]
    rd_addr2_r0 <= rd_addr2[6..2]
    rd_addr_sel_r0 <= rd_addr_sel
    wr_addr_r0 <= wr_addr_entry
    word_en_r0 <= wr_word_en
    wr_en_r0c0 <= (wr_en_0_0 & wr_en0)
    wr_en_r0c1 <= (wr_en_0_0 & wr_en1)
    mux1_l_sel_r0 <= mux1_h_sel_r0
    mux2_sel_r0 <= addr7_c1
    rd_en_r0 <= ((~addr7_px2) & array_rd_en)
    rd_addr1_r1 <= rd_addr1[6..2]
    rd_addr2_r1 <= rd_addr2[6..2]
    rd_addr_sel_r1 <= rd_addr_sel
    wr_addr_r1 <= wr_addr_entry
    word_en_r1 <= wr_word_en
    wr_en_r1c0 <= (wr_en_1_1 & wr_en0)
    wr_en_r1c1 <= (wr_en_1_1 & wr_en1)
    rd_en_r1 <= (addr7_px2 & array_rd_en)
    rd_addr1_r2 <= rd_addr1[6..2]
    rd_addr2_r2 <= rd_addr2[6..2]
    rd_addr_sel_r2 <= rd_addr_sel
    wr_addr_r2 <= wr_addr_entry
    word_en_r2 <= wr_word_en
    wr_en_r2c0 <= (wr_en_2_2 & wr_en0)
    wr_en_r2c1 <= (wr_en_2_2 & wr_en1)
    mux1_l_sel_r2 <= mux1_h_sel_r2
    mux2_sel_r2 <= addr7_c1
    rd_en_r2 <= ((~addr7_px2) & array_rd_en)
    rd_addr1_r3 <= rd_addr1[6..2]
    rd_addr2_r3 <= rd_addr2[6..2]
    rd_addr_sel_r3 <= rd_addr_sel
    wr_addr_r3 <= wr_addr_entry
    word_en_r3 <= wr_word_en
    wr_en_r3c0 <= (wr_en_3_3 & wr_en0)
    wr_en_r3c1 <= (wr_en_3_3 & wr_en1)
    rd_en_r3 <= (addr7_px2 & array_rd_en)
    rd_addr1_r4 <= rd_addr1[6..2]
    rd_addr2_r4 <= rd_addr2[6..2]
    rd_addr_sel_r4 <= rd_addr_sel
    wr_addr_r4 <= wr_addr_entry
    word_en_r4 <= wr_word_en
    wr_en_r4c0 <= (wr_en_4_4 & wr_en0)
    wr_en_r4c1 <= (wr_en_4_4 & wr_en1)
    mux1_l_sel_r4 <= mux1_h_sel_r4
    mux2_sel_r4 <= addr7_c1
    rd_en_r4 <= ((~addr7_px2) & array_rd_en)
    rd_addr1_r5 <= rd_addr1[6..2]
    rd_addr2_r5 <= rd_addr2[6..2]
    rd_addr_sel_r5 <= rd_addr_sel
    wr_addr_r5 <= wr_addr_entry
    word_en_r5 <= wr_word_en
    wr_en_r5c0 <= (wr_en_5_5 & wr_en0)
    wr_en_r5c1 <= (wr_en_5_5 & wr_en1)
    rd_en_r5 <= (addr7_px2 & array_rd_en)
    rd_addr1_r6 <= rd_addr1[6..2]
    rd_addr2_r6 <= rd_addr2[6..2]
    rd_addr_sel_r6 <= rd_addr_sel
    wr_addr_r6 <= wr_addr_entry
    word_en_r6 <= wr_word_en
    wr_en_r6c0 <= (wr_en_6_6 & wr_en0)
    wr_en_r6c1 <= (wr_en_6_6 & wr_en1)
    mux1_l_sel_r6 <= mux1_h_sel_r6
    mux2_sel_r6 <= addr7_c1
    rd_en_r6 <= ((~addr7_px2) & array_rd_en)
    rd_addr1_r7 <= rd_addr1[6..2]
    rd_addr2_r7 <= rd_addr2[6..2]
    rd_addr_sel_r7 <= rd_addr_sel
    wr_addr_r7 <= wr_addr_entry
    word_en_r7 <= wr_word_en
    wr_en_r7c0 <= (wr_en_7_7 & wr_en0)
    wr_en_r7c1 <= (wr_en_7_7 & wr_en1)
    rd_en_r7 <= (addr7_px2 & array_rd_en)
    clk_buf_tmb_l <= (~se)
    addr1to0_px2 <= mux_addr1to0_px2_dout
    mux_addr1to0_px2_in0 <= rd_addr1[1..0]
    mux_addr1to0_px2_in1 <= rd_addr2[1..0]
    mux_addr1to0_px2_sel1 <= (~rd_addr_sel)
    addr1to0_c1 <= ff_addr1to0_c1_q
    ff_addr1to0_c1_si <= lit(0, width: 2)
    addr9to8_px2 <= mux_addr9to8_px2_dout
    mux_addr9to8_px2_in0 <= rd_addr1[9..8]
    mux_addr9to8_px2_in1 <= rd_addr2[9..8]
    mux_addr9to8_px2_sel1 <= (~rd_addr_sel)
    addr9to8_c1 <= ff_addr9to8_c1_q
    ff_addr9to8_c1_si <= lit(0, width: 2)
    mux_addr7_px2_in0 <= rd_addr1[7]
    mux_addr7_px2_in1 <= rd_addr2[7]
    mux_addr7_px2_sel1 <= (~rd_addr_sel)
    ff_addr7_c1_si <= lit(0, width: 1)
    wr_word_en_0_0 <= ((~wr_addr[1]) & (~wr_addr[0]))
    wr_word_en_1_1 <= ((~wr_addr[1]) & wr_addr[0])
    wr_word_en_2_2 <= (wr_addr[1] & (~wr_addr[0]))
    wr_word_en_3_3 <= (wr_addr[1] & wr_addr[0])
    wr_word_en <= cat(wr_word_en_3_3, wr_word_en_2_2, wr_word_en_1_1, wr_word_en_0_0)
    wr_en_0_0 <= (((~wr_addr[9]) & (~wr_addr[8])) & (~wr_addr[7]))
    wr_en_1_1 <= (((~wr_addr[9]) & (~wr_addr[8])) & wr_addr[7])
    wr_en_2_2 <= (((~wr_addr[9]) & wr_addr[8]) & (~wr_addr[7]))
    wr_en_3_3 <= (((~wr_addr[9]) & wr_addr[8]) & wr_addr[7])
    wr_en_4_4 <= ((wr_addr[9] & (~wr_addr[8])) & (~wr_addr[7]))
    wr_en_5_5 <= ((wr_addr[9] & (~wr_addr[8])) & wr_addr[7])
    wr_en_6_6 <= ((wr_addr[9] & wr_addr[8]) & (~wr_addr[7]))
    wr_en_7_7 <= ((wr_addr[9] & wr_addr[8]) & wr_addr[7])
    wr_en <= cat(wr_en_7_7, wr_en_6_6, wr_en_5_5, wr_en_4_4, wr_en_3_3, wr_en_2_2, wr_en_1_1, wr_en_0_0)
    mux1_h_sel_r0_0_0 <= ((~addr1to0_c1[1]) & (~addr1to0_c1[0]))
    mux1_h_sel_r0_1_1 <= ((~addr1to0_c1[1]) & addr1to0_c1[0])
    mux1_h_sel_r0_2_2 <= (addr1to0_c1[1] & (~addr1to0_c1[0]))
    mux1_h_sel_r0_3_3 <= (addr1to0_c1[1] & addr1to0_c1[0])
    mux1_h_sel_r0 <= cat(mux1_h_sel_r0_3_3, mux1_h_sel_r0_2_2, mux1_h_sel_r0_1_1, mux1_h_sel_r0_0_0)
    mux1_h_sel_r2_0_0 <= ((~addr1to0_c1[1]) & (~addr1to0_c1[0]))
    mux1_h_sel_r2_1_1 <= ((~addr1to0_c1[1]) & addr1to0_c1[0])
    mux1_h_sel_r2_2_2 <= (addr1to0_c1[1] & (~addr1to0_c1[0]))
    mux1_h_sel_r2_3_3 <= (addr1to0_c1[1] & addr1to0_c1[0])
    mux1_h_sel_r2 <= cat(mux1_h_sel_r2_3_3, mux1_h_sel_r2_2_2, mux1_h_sel_r2_1_1, mux1_h_sel_r2_0_0)
    mux_sel_0_0 <= ((~addr9to8_c1[1]) & (~addr9to8_c1[0]))
    mux_sel_1_1 <= ((~addr9to8_c1[1]) & addr9to8_c1[0])
    mux_sel_2_2 <= (addr9to8_c1[1] & (~addr9to8_c1[0]))
    mux_sel_3_3 <= (addr9to8_c1[1] & addr9to8_c1[0])
    mux_sel <= cat(mux_sel_3_3, mux_sel_2_2, mux_sel_1_1, mux_sel_0_0)
    mux1_h_sel_r4_0_0 <= ((~addr1to0_c1[1]) & (~addr1to0_c1[0]))
    mux1_h_sel_r4_1_1 <= ((~addr1to0_c1[1]) & addr1to0_c1[0])
    mux1_h_sel_r4_2_2 <= (addr1to0_c1[1] & (~addr1to0_c1[0]))
    mux1_h_sel_r4_3_3 <= (addr1to0_c1[1] & addr1to0_c1[0])
    mux1_h_sel_r4 <= cat(mux1_h_sel_r4_3_3, mux1_h_sel_r4_2_2, mux1_h_sel_r4_1_1, mux1_h_sel_r4_0_0)
    mux1_h_sel_r6_0_0 <= ((~addr1to0_c1[1]) & (~addr1to0_c1[0]))
    mux1_h_sel_r6_1_1 <= ((~addr1to0_c1[1]) & addr1to0_c1[0])
    mux1_h_sel_r6_2_2 <= (addr1to0_c1[1] & (~addr1to0_c1[0]))
    mux1_h_sel_r6_3_3 <= (addr1to0_c1[1] & addr1to0_c1[0])
    mux1_h_sel_r6 <= cat(mux1_h_sel_r6_3_3, mux1_h_sel_r6_2_2, mux1_h_sel_r6_1_1, mux1_h_sel_r6_0_0)
    so <= lit(0, width: 1)
  end
end
