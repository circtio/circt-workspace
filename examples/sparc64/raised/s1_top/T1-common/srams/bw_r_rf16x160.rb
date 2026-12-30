# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_rf16x160.v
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

# T1-common/srams/bw_r_rf16x160.v:31 (fixed configuration)
class BwRRf16x160 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "bw_r_rf16x160"
  end

  output :dout, width: 160
  output :so_w
  output :so_r
  input :din, width: 160
  input :rd_adr, width: 4
  input :wr_adr, width: 4
  input :read_en
  input :wr_en
  input :rst_tri_en
  input :word_wen, width: 4
  input :byte_wen, width: 20
  input :rd_clk
  input :wr_clk
  input :se
  input :si_r
  input :si_w
  input :reset_l
  input :sehold

  wire :wrdata_d1, width: 160
  wire :rdptr_d1, width: 4
  wire :wrptr_d1, width: 4
  wire :ren_d1
  wire :wr_en_d1
  wire :so
  wire :i, width: 32
  wire :j, width: 32
  wire :temp, width: 160
  wire :data_in, width: 160
  wire :tmp_dout, width: 160
  wire :word_wen_d1, width: 4
  wire :word_wen_d2, width: 4
  wire :byte_wen_d1, width: 20
  wire :rst_tri_en_d1
  wire :arr0_wen
  wire :arr0_wr_data, width: 8
  wire :arr0_rd_data, width: 8
  wire :arr1_wen
  wire :arr1_wr_data, width: 8
  wire :arr1_rd_data, width: 8
  wire :arr2_wen
  wire :arr2_wr_data, width: 8
  wire :arr2_rd_data, width: 8
  wire :arr3_wen
  wire :arr3_wr_data, width: 8
  wire :arr3_rd_data, width: 8
  wire :arr4_wen
  wire :arr4_wr_data, width: 8
  wire :arr4_rd_data, width: 8
  wire :arr5_wen
  wire :arr5_wr_data, width: 8
  wire :arr5_rd_data, width: 8
  wire :arr6_wen
  wire :arr6_wr_data, width: 8
  wire :arr6_rd_data, width: 8
  wire :arr7_wen
  wire :arr7_wr_data, width: 8
  wire :arr7_rd_data, width: 8
  wire :arr8_wen
  wire :arr8_wr_data, width: 8
  wire :arr8_rd_data, width: 8
  wire :arr9_wen
  wire :arr9_wr_data, width: 8
  wire :arr9_rd_data, width: 8
  wire :arr10_wen
  wire :arr10_wr_data, width: 8
  wire :arr10_rd_data, width: 8
  wire :arr11_wen
  wire :arr11_wr_data, width: 8
  wire :arr11_rd_data, width: 8
  wire :arr12_wen
  wire :arr12_wr_data, width: 8
  wire :arr12_rd_data, width: 8
  wire :arr13_wen
  wire :arr13_wr_data, width: 8
  wire :arr13_rd_data, width: 8
  wire :arr14_wen
  wire :arr14_wr_data, width: 8
  wire :arr14_rd_data, width: 8
  wire :arr15_wen
  wire :arr15_wr_data, width: 8
  wire :arr15_rd_data, width: 8
  wire :arr16_wen
  wire :arr16_wr_data, width: 8
  wire :arr16_rd_data, width: 8
  wire :arr17_wen
  wire :arr17_wr_data, width: 8
  wire :arr17_rd_data, width: 8
  wire :arr18_wen
  wire :arr18_wr_data, width: 8
  wire :arr18_rd_data, width: 8
  wire :arr19_wen
  wire :arr19_wr_data, width: 8
  wire :arr19_rd_data, width: 8

  instance :arr0, BwRRf16x2
  port :word_wen_d2 => [:arr0, :word_wen]
  port :arr0_wen => [:arr0, :wen]
  port :ren_d1 => [:arr0, :ren]
  port :wrptr_d1 => [:arr0, :wr_addr]
  port :rdptr_d1 => [:arr0, :rd_addr]
  port :arr0_wr_data => [:arr0, :wr_data]
  port [:arr0, :rd_data] => :arr0_rd_data
  port :wr_clk => [:arr0, :clk]
  port :rd_clk => [:arr0, :rd_clk]
  port :reset_l => [:arr0, :reset_l]

  instance :arr1, BwRRf16x2
  port :word_wen_d2 => [:arr1, :word_wen]
  port :arr1_wen => [:arr1, :wen]
  port :ren_d1 => [:arr1, :ren]
  port :wrptr_d1 => [:arr1, :wr_addr]
  port :rdptr_d1 => [:arr1, :rd_addr]
  port :arr1_wr_data => [:arr1, :wr_data]
  port [:arr1, :rd_data] => :arr1_rd_data
  port :wr_clk => [:arr1, :clk]
  port :rd_clk => [:arr1, :rd_clk]
  port :reset_l => [:arr1, :reset_l]

  instance :arr2, BwRRf16x2
  port :word_wen_d2 => [:arr2, :word_wen]
  port :arr2_wen => [:arr2, :wen]
  port :ren_d1 => [:arr2, :ren]
  port :wrptr_d1 => [:arr2, :wr_addr]
  port :rdptr_d1 => [:arr2, :rd_addr]
  port :arr2_wr_data => [:arr2, :wr_data]
  port [:arr2, :rd_data] => :arr2_rd_data
  port :wr_clk => [:arr2, :clk]
  port :rd_clk => [:arr2, :rd_clk]
  port :reset_l => [:arr2, :reset_l]

  instance :arr3, BwRRf16x2
  port :word_wen_d2 => [:arr3, :word_wen]
  port :arr3_wen => [:arr3, :wen]
  port :ren_d1 => [:arr3, :ren]
  port :wrptr_d1 => [:arr3, :wr_addr]
  port :rdptr_d1 => [:arr3, :rd_addr]
  port :arr3_wr_data => [:arr3, :wr_data]
  port [:arr3, :rd_data] => :arr3_rd_data
  port :wr_clk => [:arr3, :clk]
  port :rd_clk => [:arr3, :rd_clk]
  port :reset_l => [:arr3, :reset_l]

  instance :arr4, BwRRf16x2
  port :word_wen_d2 => [:arr4, :word_wen]
  port :arr4_wen => [:arr4, :wen]
  port :ren_d1 => [:arr4, :ren]
  port :wrptr_d1 => [:arr4, :wr_addr]
  port :rdptr_d1 => [:arr4, :rd_addr]
  port :arr4_wr_data => [:arr4, :wr_data]
  port [:arr4, :rd_data] => :arr4_rd_data
  port :wr_clk => [:arr4, :clk]
  port :rd_clk => [:arr4, :rd_clk]
  port :reset_l => [:arr4, :reset_l]

  instance :arr5, BwRRf16x2
  port :word_wen_d2 => [:arr5, :word_wen]
  port :arr5_wen => [:arr5, :wen]
  port :ren_d1 => [:arr5, :ren]
  port :wrptr_d1 => [:arr5, :wr_addr]
  port :rdptr_d1 => [:arr5, :rd_addr]
  port :arr5_wr_data => [:arr5, :wr_data]
  port [:arr5, :rd_data] => :arr5_rd_data
  port :wr_clk => [:arr5, :clk]
  port :rd_clk => [:arr5, :rd_clk]
  port :reset_l => [:arr5, :reset_l]

  instance :arr6, BwRRf16x2
  port :word_wen_d2 => [:arr6, :word_wen]
  port :arr6_wen => [:arr6, :wen]
  port :ren_d1 => [:arr6, :ren]
  port :wrptr_d1 => [:arr6, :wr_addr]
  port :rdptr_d1 => [:arr6, :rd_addr]
  port :arr6_wr_data => [:arr6, :wr_data]
  port [:arr6, :rd_data] => :arr6_rd_data
  port :wr_clk => [:arr6, :clk]
  port :rd_clk => [:arr6, :rd_clk]
  port :reset_l => [:arr6, :reset_l]

  instance :arr7, BwRRf16x2
  port :word_wen_d2 => [:arr7, :word_wen]
  port :arr7_wen => [:arr7, :wen]
  port :ren_d1 => [:arr7, :ren]
  port :wrptr_d1 => [:arr7, :wr_addr]
  port :rdptr_d1 => [:arr7, :rd_addr]
  port :arr7_wr_data => [:arr7, :wr_data]
  port [:arr7, :rd_data] => :arr7_rd_data
  port :wr_clk => [:arr7, :clk]
  port :rd_clk => [:arr7, :rd_clk]
  port :reset_l => [:arr7, :reset_l]

  instance :arr8, BwRRf16x2
  port :word_wen_d2 => [:arr8, :word_wen]
  port :arr8_wen => [:arr8, :wen]
  port :ren_d1 => [:arr8, :ren]
  port :wrptr_d1 => [:arr8, :wr_addr]
  port :rdptr_d1 => [:arr8, :rd_addr]
  port :arr8_wr_data => [:arr8, :wr_data]
  port [:arr8, :rd_data] => :arr8_rd_data
  port :wr_clk => [:arr8, :clk]
  port :rd_clk => [:arr8, :rd_clk]
  port :reset_l => [:arr8, :reset_l]

  instance :arr9, BwRRf16x2
  port :word_wen_d2 => [:arr9, :word_wen]
  port :arr9_wen => [:arr9, :wen]
  port :ren_d1 => [:arr9, :ren]
  port :wrptr_d1 => [:arr9, :wr_addr]
  port :rdptr_d1 => [:arr9, :rd_addr]
  port :arr9_wr_data => [:arr9, :wr_data]
  port [:arr9, :rd_data] => :arr9_rd_data
  port :wr_clk => [:arr9, :clk]
  port :rd_clk => [:arr9, :rd_clk]
  port :reset_l => [:arr9, :reset_l]

  instance :arr10, BwRRf16x2
  port :word_wen_d2 => [:arr10, :word_wen]
  port :arr10_wen => [:arr10, :wen]
  port :ren_d1 => [:arr10, :ren]
  port :wrptr_d1 => [:arr10, :wr_addr]
  port :rdptr_d1 => [:arr10, :rd_addr]
  port :arr10_wr_data => [:arr10, :wr_data]
  port [:arr10, :rd_data] => :arr10_rd_data
  port :wr_clk => [:arr10, :clk]
  port :rd_clk => [:arr10, :rd_clk]
  port :reset_l => [:arr10, :reset_l]

  instance :arr11, BwRRf16x2
  port :word_wen_d2 => [:arr11, :word_wen]
  port :arr11_wen => [:arr11, :wen]
  port :ren_d1 => [:arr11, :ren]
  port :wrptr_d1 => [:arr11, :wr_addr]
  port :rdptr_d1 => [:arr11, :rd_addr]
  port :arr11_wr_data => [:arr11, :wr_data]
  port [:arr11, :rd_data] => :arr11_rd_data
  port :wr_clk => [:arr11, :clk]
  port :rd_clk => [:arr11, :rd_clk]
  port :reset_l => [:arr11, :reset_l]

  instance :arr12, BwRRf16x2
  port :word_wen_d2 => [:arr12, :word_wen]
  port :arr12_wen => [:arr12, :wen]
  port :ren_d1 => [:arr12, :ren]
  port :wrptr_d1 => [:arr12, :wr_addr]
  port :rdptr_d1 => [:arr12, :rd_addr]
  port :arr12_wr_data => [:arr12, :wr_data]
  port [:arr12, :rd_data] => :arr12_rd_data
  port :wr_clk => [:arr12, :clk]
  port :rd_clk => [:arr12, :rd_clk]
  port :reset_l => [:arr12, :reset_l]

  instance :arr13, BwRRf16x2
  port :word_wen_d2 => [:arr13, :word_wen]
  port :arr13_wen => [:arr13, :wen]
  port :ren_d1 => [:arr13, :ren]
  port :wrptr_d1 => [:arr13, :wr_addr]
  port :rdptr_d1 => [:arr13, :rd_addr]
  port :arr13_wr_data => [:arr13, :wr_data]
  port [:arr13, :rd_data] => :arr13_rd_data
  port :wr_clk => [:arr13, :clk]
  port :rd_clk => [:arr13, :rd_clk]
  port :reset_l => [:arr13, :reset_l]

  instance :arr14, BwRRf16x2
  port :word_wen_d2 => [:arr14, :word_wen]
  port :arr14_wen => [:arr14, :wen]
  port :ren_d1 => [:arr14, :ren]
  port :wrptr_d1 => [:arr14, :wr_addr]
  port :rdptr_d1 => [:arr14, :rd_addr]
  port :arr14_wr_data => [:arr14, :wr_data]
  port [:arr14, :rd_data] => :arr14_rd_data
  port :wr_clk => [:arr14, :clk]
  port :rd_clk => [:arr14, :rd_clk]
  port :reset_l => [:arr14, :reset_l]

  instance :arr15, BwRRf16x2
  port :word_wen_d2 => [:arr15, :word_wen]
  port :arr15_wen => [:arr15, :wen]
  port :ren_d1 => [:arr15, :ren]
  port :wrptr_d1 => [:arr15, :wr_addr]
  port :rdptr_d1 => [:arr15, :rd_addr]
  port :arr15_wr_data => [:arr15, :wr_data]
  port [:arr15, :rd_data] => :arr15_rd_data
  port :wr_clk => [:arr15, :clk]
  port :rd_clk => [:arr15, :rd_clk]
  port :reset_l => [:arr15, :reset_l]

  instance :arr16, BwRRf16x2
  port :word_wen_d2 => [:arr16, :word_wen]
  port :arr16_wen => [:arr16, :wen]
  port :ren_d1 => [:arr16, :ren]
  port :wrptr_d1 => [:arr16, :wr_addr]
  port :rdptr_d1 => [:arr16, :rd_addr]
  port :arr16_wr_data => [:arr16, :wr_data]
  port [:arr16, :rd_data] => :arr16_rd_data
  port :wr_clk => [:arr16, :clk]
  port :rd_clk => [:arr16, :rd_clk]
  port :reset_l => [:arr16, :reset_l]

  instance :arr17, BwRRf16x2
  port :word_wen_d2 => [:arr17, :word_wen]
  port :arr17_wen => [:arr17, :wen]
  port :ren_d1 => [:arr17, :ren]
  port :wrptr_d1 => [:arr17, :wr_addr]
  port :rdptr_d1 => [:arr17, :rd_addr]
  port :arr17_wr_data => [:arr17, :wr_data]
  port [:arr17, :rd_data] => :arr17_rd_data
  port :wr_clk => [:arr17, :clk]
  port :rd_clk => [:arr17, :rd_clk]
  port :reset_l => [:arr17, :reset_l]

  instance :arr18, BwRRf16x2
  port :word_wen_d2 => [:arr18, :word_wen]
  port :arr18_wen => [:arr18, :wen]
  port :ren_d1 => [:arr18, :ren]
  port :wrptr_d1 => [:arr18, :wr_addr]
  port :rdptr_d1 => [:arr18, :rd_addr]
  port :arr18_wr_data => [:arr18, :wr_data]
  port [:arr18, :rd_data] => :arr18_rd_data
  port :wr_clk => [:arr18, :clk]
  port :rd_clk => [:arr18, :rd_clk]
  port :reset_l => [:arr18, :reset_l]

  instance :arr19, BwRRf16x2
  port :word_wen_d2 => [:arr19, :word_wen]
  port :arr19_wen => [:arr19, :wen]
  port :ren_d1 => [:arr19, :ren]
  port :wrptr_d1 => [:arr19, :wr_addr]
  port :rdptr_d1 => [:arr19, :rd_addr]
  port :arr19_wr_data => [:arr19, :wr_data]
  port [:arr19, :rd_data] => :arr19_rd_data
  port :wr_clk => [:arr19, :clk]
  port :rd_clk => [:arr19, :rd_clk]
  port :reset_l => [:arr19, :reset_l]

  sequential clock: :wr_clk do
    wrdata_d1 <= mux(sehold, wrdata_d1, din)
    wr_en_d1 <= mux(sehold, wr_en_d1, wr_en)
    word_wen_d1 <= mux(sehold, word_wen_d1, word_wen)
    word_wen_d2 <= mux(sehold, word_wen_d2, (word_wen & (wr_en & (~rst_tri_en)).replicate(4)))
    byte_wen_d1 <= mux(sehold, byte_wen_d1, byte_wen)
    wrptr_d1 <= mux(sehold, wrptr_d1, wr_adr)
    rst_tri_en_d1 <= rst_tri_en
  end

  sequential clock: :rd_clk do
    ren_d1 <= mux(sehold, ren_d1, read_en)
    rdptr_d1 <= mux(sehold, rdptr_d1, rd_adr)
  end

  behavior do
    arr0_wen <= byte_wen_d1[0]
    arr0_wr_data <= wrdata_d1[7..0]
    arr1_wen <= byte_wen_d1[1]
    arr1_wr_data <= wrdata_d1[15..8]
    arr2_wen <= byte_wen_d1[2]
    arr2_wr_data <= wrdata_d1[23..16]
    arr3_wen <= byte_wen_d1[3]
    arr3_wr_data <= wrdata_d1[31..24]
    arr4_wen <= byte_wen_d1[4]
    arr4_wr_data <= wrdata_d1[39..32]
    arr5_wen <= byte_wen_d1[5]
    arr5_wr_data <= wrdata_d1[47..40]
    arr6_wen <= byte_wen_d1[6]
    arr6_wr_data <= wrdata_d1[55..48]
    arr7_wen <= byte_wen_d1[7]
    arr7_wr_data <= wrdata_d1[63..56]
    arr8_wen <= byte_wen_d1[8]
    arr8_wr_data <= wrdata_d1[71..64]
    arr9_wen <= byte_wen_d1[9]
    arr9_wr_data <= wrdata_d1[79..72]
    arr10_wen <= byte_wen_d1[10]
    arr10_wr_data <= wrdata_d1[87..80]
    arr11_wen <= byte_wen_d1[11]
    arr11_wr_data <= wrdata_d1[95..88]
    arr12_wen <= byte_wen_d1[12]
    arr12_wr_data <= wrdata_d1[103..96]
    arr13_wen <= byte_wen_d1[13]
    arr13_wr_data <= wrdata_d1[111..104]
    arr14_wen <= byte_wen_d1[14]
    arr14_wr_data <= wrdata_d1[119..112]
    arr15_wen <= byte_wen_d1[15]
    arr15_wr_data <= wrdata_d1[127..120]
    arr16_wen <= byte_wen_d1[16]
    arr16_wr_data <= wrdata_d1[135..128]
    arr17_wen <= byte_wen_d1[17]
    arr17_wr_data <= wrdata_d1[143..136]
    arr18_wen <= byte_wen_d1[18]
    arr18_wr_data <= wrdata_d1[151..144]
    arr19_wen <= byte_wen_d1[19]
    arr19_wr_data <= wrdata_d1[159..152]
    dout <= cat(
      arr19_rd_data, arr18_rd_data, arr17_rd_data, arr16_rd_data, arr15_rd_data, arr14_rd_data,
      arr13_rd_data, arr12_rd_data, arr11_rd_data, arr10_rd_data, arr9_rd_data, arr8_rd_data,
      arr7_rd_data, arr6_rd_data, arr5_rd_data, arr4_rd_data, arr3_rd_data, arr2_rd_data,
      arr1_rd_data, arr0_rd_data
    )
    so_r <= lit(0, width: 1)
    so_w <= lit(0, width: 1)
  end
end
