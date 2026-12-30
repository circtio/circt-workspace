# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_1r1w_rf4.v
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

# design/sys/iop/iobdg/common/rtl/iobdg_1r1w_rf4.v:41 (fixed configuration)
class Iobdg1r1wRf4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_1r1w_rf4"
  end

  output :dout, width: 15
  input :rd_clk
  input :wr_clk
  input :rd_a, width: 2
  input :wr_a, width: 2
  input :din, width: 15
  input :wen_l

  wire :wr_a_d1, width: 2
  wire :din_d1, width: 15
  wire :wen_l_d1
  wire :wr_a_dec_d1, width: 4
  wire :wen_dec_d1, width: 4
  wire :line0, width: 15
  wire :line1, width: 15
  wire :line2, width: 15
  wire :line3, width: 15
  wire :rd_a_d1, width: 2
  wire :line0_ff_en
  wire :line1_ff_en
  wire :line2_ff_en
  wire :line3_ff_en

  instance :wr_a_d1_ff, DffNs24, SIZE: 2
  port :wr_a => [:wr_a_d1_ff, :din]
  port :wr_clk => [:wr_a_d1_ff, :clk]
  port [:wr_a_d1_ff, :q] => :wr_a_d1

  instance :din_d1_ff, DffNs43, SIZE: 15
  port :din => [:din_d1_ff, :din]
  port :wr_clk => [:din_d1_ff, :clk]
  port [:din_d1_ff, :q] => :din_d1

  instance :wen_l_d1_ff, DffNs, SIZE: 1
  port :wen_l => [:wen_l_d1_ff, :din]
  port :wr_clk => [:wen_l_d1_ff, :clk]
  port [:wen_l_d1_ff, :q] => :wen_l_d1

  instance :line0_ff, DffeNs44, SIZE: 15
  port :din_d1 => [:line0_ff, :din]
  port :line0_ff_en => [:line0_ff, :en]
  port :wr_clk => [:line0_ff, :clk]
  port [:line0_ff, :q] => :line0

  instance :line1_ff, DffeNs44, SIZE: 15
  port :din_d1 => [:line1_ff, :din]
  port :line1_ff_en => [:line1_ff, :en]
  port :wr_clk => [:line1_ff, :clk]
  port [:line1_ff, :q] => :line1

  instance :line2_ff, DffeNs44, SIZE: 15
  port :din_d1 => [:line2_ff, :din]
  port :line2_ff_en => [:line2_ff, :en]
  port :wr_clk => [:line2_ff, :clk]
  port [:line2_ff, :q] => :line2

  instance :line3_ff, DffeNs44, SIZE: 15
  port :din_d1 => [:line3_ff, :din]
  port :line3_ff_en => [:line3_ff, :en]
  port :wr_clk => [:line3_ff, :clk]
  port [:line3_ff, :q] => :line3

  instance :rd_a_d1_ff, DffNs24, SIZE: 2
  port :rd_a => [:rd_a_d1_ff, :din]
  port :rd_clk => [:rd_a_d1_ff, :clk]
  port [:rd_a_d1_ff, :q] => :rd_a_d1

  behavior do
    wr_a_dec_d1 <= (lit(1, width: 4) << wr_a_d1)
    wen_dec_d1 <= ((~wen_l_d1).replicate(4) & wr_a_dec_d1)
    dout <= case_expr(rd_a_d1, {
      0 => line0,
      1 => line1,
      2 => line2,
      3 => line3
    }, default: lit(0, width: 15), width: 15)
    line0_ff_en <= wen_dec_d1[0]
    line1_ff_en <= wen_dec_d1[1]
    line2_ff_en <= wen_dec_d1[2]
    line3_ff_en <= wen_dec_d1[3]
  end
end
