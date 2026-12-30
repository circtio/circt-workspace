# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_1r1w_rf32.v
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

# design/sys/iop/iobdg/common/rtl/iobdg_1r1w_rf32.v:41 (fixed configuration)
class Iobdg1r1wRf32 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_1r1w_rf32"
  end

  output :dout, width: 5
  input :rd_clk
  input :wr_clk
  input :rd_a, width: 5
  input :wr_a, width: 5
  input :din, width: 5
  input :wen_l

  wire :wr_a_d1, width: 5
  wire :din_d1, width: 5
  wire :wen_l_d1
  wire :wr_a_dec_d1, width: 32
  wire :wen_dec_d1, width: 32
  wire :line0, width: 5
  wire :line1, width: 5
  wire :line2, width: 5
  wire :line3, width: 5
  wire :line4, width: 5
  wire :line5, width: 5
  wire :line6, width: 5
  wire :line7, width: 5
  wire :line8, width: 5
  wire :line9, width: 5
  wire :line10, width: 5
  wire :line11, width: 5
  wire :line12, width: 5
  wire :line13, width: 5
  wire :line14, width: 5
  wire :line15, width: 5
  wire :line16, width: 5
  wire :line17, width: 5
  wire :line18, width: 5
  wire :line19, width: 5
  wire :line20, width: 5
  wire :line21, width: 5
  wire :line22, width: 5
  wire :line23, width: 5
  wire :line24, width: 5
  wire :line25, width: 5
  wire :line26, width: 5
  wire :line27, width: 5
  wire :line28, width: 5
  wire :line29, width: 5
  wire :line30, width: 5
  wire :line31, width: 5
  wire :rd_a_d1, width: 5
  wire :line0_ff_en
  wire :line1_ff_en
  wire :line2_ff_en
  wire :line3_ff_en
  wire :line4_ff_en
  wire :line5_ff_en
  wire :line6_ff_en
  wire :line7_ff_en
  wire :line8_ff_en
  wire :line9_ff_en
  wire :line10_ff_en
  wire :line11_ff_en
  wire :line12_ff_en
  wire :line13_ff_en
  wire :line14_ff_en
  wire :line15_ff_en
  wire :line16_ff_en
  wire :line17_ff_en
  wire :line18_ff_en
  wire :line19_ff_en
  wire :line20_ff_en
  wire :line21_ff_en
  wire :line22_ff_en
  wire :line23_ff_en
  wire :line24_ff_en
  wire :line25_ff_en
  wire :line26_ff_en
  wire :line27_ff_en
  wire :line28_ff_en
  wire :line29_ff_en
  wire :line30_ff_en
  wire :line31_ff_en

  instance :wr_a_d1_ff, DffNs45, SIZE: 5
  port :wr_a => [:wr_a_d1_ff, :din]
  port :wr_clk => [:wr_a_d1_ff, :clk]
  port [:wr_a_d1_ff, :q] => :wr_a_d1

  instance :din_d1_ff, DffNs45, SIZE: 5
  port :din => [:din_d1_ff, :din]
  port :wr_clk => [:din_d1_ff, :clk]
  port [:din_d1_ff, :q] => :din_d1

  instance :wen_l_d1_ff, DffNs, SIZE: 1
  port :wen_l => [:wen_l_d1_ff, :din]
  port :wr_clk => [:wen_l_d1_ff, :clk]
  port [:wen_l_d1_ff, :q] => :wen_l_d1

  instance :line0_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line0_ff, :din]
  port :line0_ff_en => [:line0_ff, :en]
  port :wr_clk => [:line0_ff, :clk]
  port [:line0_ff, :q] => :line0

  instance :line1_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line1_ff, :din]
  port :line1_ff_en => [:line1_ff, :en]
  port :wr_clk => [:line1_ff, :clk]
  port [:line1_ff, :q] => :line1

  instance :line2_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line2_ff, :din]
  port :line2_ff_en => [:line2_ff, :en]
  port :wr_clk => [:line2_ff, :clk]
  port [:line2_ff, :q] => :line2

  instance :line3_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line3_ff, :din]
  port :line3_ff_en => [:line3_ff, :en]
  port :wr_clk => [:line3_ff, :clk]
  port [:line3_ff, :q] => :line3

  instance :line4_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line4_ff, :din]
  port :line4_ff_en => [:line4_ff, :en]
  port :wr_clk => [:line4_ff, :clk]
  port [:line4_ff, :q] => :line4

  instance :line5_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line5_ff, :din]
  port :line5_ff_en => [:line5_ff, :en]
  port :wr_clk => [:line5_ff, :clk]
  port [:line5_ff, :q] => :line5

  instance :line6_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line6_ff, :din]
  port :line6_ff_en => [:line6_ff, :en]
  port :wr_clk => [:line6_ff, :clk]
  port [:line6_ff, :q] => :line6

  instance :line7_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line7_ff, :din]
  port :line7_ff_en => [:line7_ff, :en]
  port :wr_clk => [:line7_ff, :clk]
  port [:line7_ff, :q] => :line7

  instance :line8_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line8_ff, :din]
  port :line8_ff_en => [:line8_ff, :en]
  port :wr_clk => [:line8_ff, :clk]
  port [:line8_ff, :q] => :line8

  instance :line9_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line9_ff, :din]
  port :line9_ff_en => [:line9_ff, :en]
  port :wr_clk => [:line9_ff, :clk]
  port [:line9_ff, :q] => :line9

  instance :line10_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line10_ff, :din]
  port :line10_ff_en => [:line10_ff, :en]
  port :wr_clk => [:line10_ff, :clk]
  port [:line10_ff, :q] => :line10

  instance :line11_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line11_ff, :din]
  port :line11_ff_en => [:line11_ff, :en]
  port :wr_clk => [:line11_ff, :clk]
  port [:line11_ff, :q] => :line11

  instance :line12_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line12_ff, :din]
  port :line12_ff_en => [:line12_ff, :en]
  port :wr_clk => [:line12_ff, :clk]
  port [:line12_ff, :q] => :line12

  instance :line13_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line13_ff, :din]
  port :line13_ff_en => [:line13_ff, :en]
  port :wr_clk => [:line13_ff, :clk]
  port [:line13_ff, :q] => :line13

  instance :line14_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line14_ff, :din]
  port :line14_ff_en => [:line14_ff, :en]
  port :wr_clk => [:line14_ff, :clk]
  port [:line14_ff, :q] => :line14

  instance :line15_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line15_ff, :din]
  port :line15_ff_en => [:line15_ff, :en]
  port :wr_clk => [:line15_ff, :clk]
  port [:line15_ff, :q] => :line15

  instance :line16_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line16_ff, :din]
  port :line16_ff_en => [:line16_ff, :en]
  port :wr_clk => [:line16_ff, :clk]
  port [:line16_ff, :q] => :line16

  instance :line17_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line17_ff, :din]
  port :line17_ff_en => [:line17_ff, :en]
  port :wr_clk => [:line17_ff, :clk]
  port [:line17_ff, :q] => :line17

  instance :line18_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line18_ff, :din]
  port :line18_ff_en => [:line18_ff, :en]
  port :wr_clk => [:line18_ff, :clk]
  port [:line18_ff, :q] => :line18

  instance :line19_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line19_ff, :din]
  port :line19_ff_en => [:line19_ff, :en]
  port :wr_clk => [:line19_ff, :clk]
  port [:line19_ff, :q] => :line19

  instance :line20_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line20_ff, :din]
  port :line20_ff_en => [:line20_ff, :en]
  port :wr_clk => [:line20_ff, :clk]
  port [:line20_ff, :q] => :line20

  instance :line21_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line21_ff, :din]
  port :line21_ff_en => [:line21_ff, :en]
  port :wr_clk => [:line21_ff, :clk]
  port [:line21_ff, :q] => :line21

  instance :line22_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line22_ff, :din]
  port :line22_ff_en => [:line22_ff, :en]
  port :wr_clk => [:line22_ff, :clk]
  port [:line22_ff, :q] => :line22

  instance :line23_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line23_ff, :din]
  port :line23_ff_en => [:line23_ff, :en]
  port :wr_clk => [:line23_ff, :clk]
  port [:line23_ff, :q] => :line23

  instance :line24_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line24_ff, :din]
  port :line24_ff_en => [:line24_ff, :en]
  port :wr_clk => [:line24_ff, :clk]
  port [:line24_ff, :q] => :line24

  instance :line25_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line25_ff, :din]
  port :line25_ff_en => [:line25_ff, :en]
  port :wr_clk => [:line25_ff, :clk]
  port [:line25_ff, :q] => :line25

  instance :line26_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line26_ff, :din]
  port :line26_ff_en => [:line26_ff, :en]
  port :wr_clk => [:line26_ff, :clk]
  port [:line26_ff, :q] => :line26

  instance :line27_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line27_ff, :din]
  port :line27_ff_en => [:line27_ff, :en]
  port :wr_clk => [:line27_ff, :clk]
  port [:line27_ff, :q] => :line27

  instance :line28_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line28_ff, :din]
  port :line28_ff_en => [:line28_ff, :en]
  port :wr_clk => [:line28_ff, :clk]
  port [:line28_ff, :q] => :line28

  instance :line29_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line29_ff, :din]
  port :line29_ff_en => [:line29_ff, :en]
  port :wr_clk => [:line29_ff, :clk]
  port [:line29_ff, :q] => :line29

  instance :line30_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line30_ff, :din]
  port :line30_ff_en => [:line30_ff, :en]
  port :wr_clk => [:line30_ff, :clk]
  port [:line30_ff, :q] => :line30

  instance :line31_ff, DffeNs46, SIZE: 5
  port :din_d1 => [:line31_ff, :din]
  port :line31_ff_en => [:line31_ff, :en]
  port :wr_clk => [:line31_ff, :clk]
  port [:line31_ff, :q] => :line31

  instance :rd_a_d1_ff, DffNs45, SIZE: 5
  port :rd_a => [:rd_a_d1_ff, :din]
  port :rd_clk => [:rd_a_d1_ff, :clk]
  port [:rd_a_d1_ff, :q] => :rd_a_d1

  behavior do
    wr_a_dec_d1 <= (lit(1, width: 32) << wr_a_d1)
    wen_dec_d1 <= ((~wen_l_d1).replicate(32) & wr_a_dec_d1)
    dout <= case_expr(rd_a_d1, {
      0 => line0,
      1 => line1,
      2 => line2,
      3 => line3,
      4 => line4,
      5 => line5,
      6 => line6,
      7 => line7,
      8 => line8,
      9 => line9,
      10 => line10,
      11 => line11,
      12 => line12,
      13 => line13,
      14 => line14,
      15 => line15,
      16 => line16,
      17 => line17,
      18 => line18,
      19 => line19,
      20 => line20,
      21 => line21,
      22 => line22,
      23 => line23,
      24 => line24,
      25 => line25,
      26 => line26,
      27 => line27,
      28 => line28,
      29 => line29,
      30 => line30,
      31 => line31
    }, default: lit(0, width: 5), width: 5)
    line0_ff_en <= wen_dec_d1[0]
    line1_ff_en <= wen_dec_d1[1]
    line2_ff_en <= wen_dec_d1[2]
    line3_ff_en <= wen_dec_d1[3]
    line4_ff_en <= wen_dec_d1[4]
    line5_ff_en <= wen_dec_d1[5]
    line6_ff_en <= wen_dec_d1[6]
    line7_ff_en <= wen_dec_d1[7]
    line8_ff_en <= wen_dec_d1[8]
    line9_ff_en <= wen_dec_d1[9]
    line10_ff_en <= wen_dec_d1[10]
    line11_ff_en <= wen_dec_d1[11]
    line12_ff_en <= wen_dec_d1[12]
    line13_ff_en <= wen_dec_d1[13]
    line14_ff_en <= wen_dec_d1[14]
    line15_ff_en <= wen_dec_d1[15]
    line16_ff_en <= wen_dec_d1[16]
    line17_ff_en <= wen_dec_d1[17]
    line18_ff_en <= wen_dec_d1[18]
    line19_ff_en <= wen_dec_d1[19]
    line20_ff_en <= wen_dec_d1[20]
    line21_ff_en <= wen_dec_d1[21]
    line22_ff_en <= wen_dec_d1[22]
    line23_ff_en <= wen_dec_d1[23]
    line24_ff_en <= wen_dec_d1[24]
    line25_ff_en <= wen_dec_d1[25]
    line26_ff_en <= wen_dec_d1[26]
    line27_ff_en <= wen_dec_d1[27]
    line28_ff_en <= wen_dec_d1[28]
    line29_ff_en <= wen_dec_d1[29]
    line30_ff_en <= wen_dec_d1[30]
    line31_ff_en <= wen_dec_d1[31]
  end
end
