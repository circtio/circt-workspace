# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_ddr_pvt_enable.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_ddr_pvt_enable.v:21 (fixed configuration)
class BwIoDdrPvtEnable < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_ddr_pvt_enable"
  end

  input :cbd_in, width: 8
  input :si
  input :en
  input :rclk
  input :se
  input :cbu_in, width: 8
  output :cbu_out, width: 8
  output :cbd_out, width: 8
  output :so

  wire :scan1, width: 7
  wire :scan0, width: 8
  wire :net038, width: 8
  wire :net044, width: 8
  wire :en_l
  wire :clk
  wire :se_l
  wire :cbuINV_6__z
  wire :cbuINV_6__a
  wire :cbuFF_1__q_l
  wire :cbuFF_1__so
  wire :cbuFF_1__d
  wire :cbuFF_1__sd
  wire :cbdFF_8__q_l
  wire :cbdFF_8__so
  wire :cbdFF_8__d
  wire :cbdFF_8__sd
  wire :cbdINV_6__z
  wire :cbdINV_6__a
  wire :cbuFF_4__q_l
  wire :cbuFF_4__so
  wire :cbuFF_4__d
  wire :cbuFF_4__sd
  wire :cbuINV_5__z
  wire :cbuINV_5__a
  wire :cbdFF_7__q_l
  wire :cbdFF_7__so
  wire :cbdFF_7__d
  wire :cbdFF_7__sd
  wire :cbdINV_7__z
  wire :cbdINV_7__a
  wire :cbuFF_3__q_l
  wire :cbuFF_3__so
  wire :cbuFF_3__d
  wire :cbuFF_3__sd
  wire :cbuINV_8__z
  wire :cbuINV_8__a
  wire :cbdFF_2__q_l
  wire :cbdFF_2__so
  wire :cbdFF_2__d
  wire :cbdFF_2__sd
  wire :cbdINV_8__z
  wire :cbdINV_8__a
  wire :cbuFF_6__q_l
  wire :cbuFF_6__so
  wire :cbuFF_6__d
  wire :cbuFF_6__sd
  wire :cbuINV_7__z
  wire :cbuINV_7__a
  wire :cbdINV_1__z
  wire :cbdINV_1__a
  wire :cbdFF_1__q_l
  wire :cbdFF_1__d
  wire :cbdFF_1__sd
  wire :cbuFF_5__q_l
  wire :cbuFF_5__so
  wire :cbuFF_5__d
  wire :cbuFF_5__sd
  wire :cbuINV_2__z
  wire :cbuINV_2__a
  wire :cbdFF_4__q_l
  wire :cbdFF_4__so
  wire :cbdFF_4__d
  wire :cbdFF_4__sd
  wire :cbdINV_2__z
  wire :cbdINV_2__a
  wire :cbuFF_8__q_l
  wire :cbuFF_8__so
  wire :cbuFF_8__d
  wire :cbuINV_1__z
  wire :cbuINV_1__a
  wire :cbdFF_3__q_l
  wire :cbdFF_3__so
  wire :cbdFF_3__d
  wire :cbdFF_3__sd
  wire :cbdINV_3__z
  wire :cbdINV_3__a
  wire :cbuFF_7__q_l
  wire :cbuFF_7__so
  wire :cbuFF_7__d
  wire :cbuFF_7__sd
  wire :cbuINV_4__z
  wire :cbuINV_4__a
  wire :cbdFF_6__q_l
  wire :cbdFF_6__so
  wire :cbdFF_6__d
  wire :cbdFF_6__sd
  wire :cbdINV_4__z
  wire :cbdINV_4__a
  wire :cbuINV_3__z
  wire :cbuINV_3__a
  wire :cbuFF_2__q_l
  wire :cbuFF_2__so
  wire :cbuFF_2__d
  wire :cbuFF_2__sd
  wire :cbdFF_5__q_l
  wire :cbdFF_5__so
  wire :cbdFF_5__d
  wire :cbdFF_5__sd
  wire :cbdINV_5__z
  wire :cbdINV_5__a

  instance :cbuINV_6_, BwU1Inv30x
  port [:cbuINV_6_, :z] => :cbuINV_6__z
  port :cbuINV_6__a => [:cbuINV_6_, :a]

  instance :cbuFF_1_, BwU1Soffi8x
  port [:cbuFF_1_, :q_l] => :cbuFF_1__q_l
  port [:cbuFF_1_, :so] => :cbuFF_1__so
  port :clk => [:cbuFF_1_, :ck]
  port :cbuFF_1__d => [:cbuFF_1_, :d]
  port :se => [:cbuFF_1_, :se]
  port :cbuFF_1__sd => [:cbuFF_1_, :sd]

  instance :I0, BwU1Ckenbuf6x
  port [:I0, :clk] => :clk
  port :rclk => [:I0, :rclk]
  port :en_l => [:I0, :en_l]
  port :se_l => [:I0, :tm_l]

  instance :cbdFF_8_, BwU1Soffi8x
  port [:cbdFF_8_, :q_l] => :cbdFF_8__q_l
  port [:cbdFF_8_, :so] => :cbdFF_8__so
  port :clk => [:cbdFF_8_, :ck]
  port :cbdFF_8__d => [:cbdFF_8_, :d]
  port :se => [:cbdFF_8_, :se]
  port :cbdFF_8__sd => [:cbdFF_8_, :sd]

  instance :cbdINV_6_, BwU1Inv30x
  port [:cbdINV_6_, :z] => :cbdINV_6__z
  port :cbdINV_6__a => [:cbdINV_6_, :a]

  instance :I9, BwU1Inv1x
  port [:I9, :z] => :se_l
  port :se => [:I9, :a]

  instance :cbuFF_4_, BwU1Soffi8x
  port [:cbuFF_4_, :q_l] => :cbuFF_4__q_l
  port [:cbuFF_4_, :so] => :cbuFF_4__so
  port :clk => [:cbuFF_4_, :ck]
  port :cbuFF_4__d => [:cbuFF_4_, :d]
  port :se => [:cbuFF_4_, :se]
  port :cbuFF_4__sd => [:cbuFF_4_, :sd]

  instance :cbuINV_5_, BwU1Inv30x
  port [:cbuINV_5_, :z] => :cbuINV_5__z
  port :cbuINV_5__a => [:cbuINV_5_, :a]

  instance :cbdFF_7_, BwU1Soffi8x
  port [:cbdFF_7_, :q_l] => :cbdFF_7__q_l
  port [:cbdFF_7_, :so] => :cbdFF_7__so
  port :clk => [:cbdFF_7_, :ck]
  port :cbdFF_7__d => [:cbdFF_7_, :d]
  port :se => [:cbdFF_7_, :se]
  port :cbdFF_7__sd => [:cbdFF_7_, :sd]

  instance :cbdINV_7_, BwU1Inv30x
  port [:cbdINV_7_, :z] => :cbdINV_7__z
  port :cbdINV_7__a => [:cbdINV_7_, :a]

  instance :cbuFF_3_, BwU1Soffi8x
  port [:cbuFF_3_, :q_l] => :cbuFF_3__q_l
  port [:cbuFF_3_, :so] => :cbuFF_3__so
  port :clk => [:cbuFF_3_, :ck]
  port :cbuFF_3__d => [:cbuFF_3_, :d]
  port :se => [:cbuFF_3_, :se]
  port :cbuFF_3__sd => [:cbuFF_3_, :sd]

  instance :cbuINV_8_, BwU1Inv30x
  port [:cbuINV_8_, :z] => :cbuINV_8__z
  port :cbuINV_8__a => [:cbuINV_8_, :a]

  instance :cbdFF_2_, BwU1Soffi8x
  port [:cbdFF_2_, :q_l] => :cbdFF_2__q_l
  port [:cbdFF_2_, :so] => :cbdFF_2__so
  port :clk => [:cbdFF_2_, :ck]
  port :cbdFF_2__d => [:cbdFF_2_, :d]
  port :se => [:cbdFF_2_, :se]
  port :cbdFF_2__sd => [:cbdFF_2_, :sd]

  instance :cbdINV_8_, BwU1Inv30x
  port [:cbdINV_8_, :z] => :cbdINV_8__z
  port :cbdINV_8__a => [:cbdINV_8_, :a]

  instance :cbuFF_6_, BwU1Soffi8x
  port [:cbuFF_6_, :q_l] => :cbuFF_6__q_l
  port [:cbuFF_6_, :so] => :cbuFF_6__so
  port :clk => [:cbuFF_6_, :ck]
  port :cbuFF_6__d => [:cbuFF_6_, :d]
  port :se => [:cbuFF_6_, :se]
  port :cbuFF_6__sd => [:cbuFF_6_, :sd]

  instance :cbuINV_7_, BwU1Inv30x
  port [:cbuINV_7_, :z] => :cbuINV_7__z
  port :cbuINV_7__a => [:cbuINV_7_, :a]

  instance :I12, BwU1Inv1x
  port [:I12, :z] => :en_l
  port :en => [:I12, :a]

  instance :cbdINV_1_, BwU1Inv30x
  port [:cbdINV_1_, :z] => :cbdINV_1__z
  port :cbdINV_1__a => [:cbdINV_1_, :a]

  instance :cbdFF_1_, BwU1Soffi8x
  port [:cbdFF_1_, :q_l] => :cbdFF_1__q_l
  port [:cbdFF_1_, :so] => :so
  port :clk => [:cbdFF_1_, :ck]
  port :cbdFF_1__d => [:cbdFF_1_, :d]
  port :se => [:cbdFF_1_, :se]
  port :cbdFF_1__sd => [:cbdFF_1_, :sd]

  instance :cbuFF_5_, BwU1Soffi8x
  port [:cbuFF_5_, :q_l] => :cbuFF_5__q_l
  port [:cbuFF_5_, :so] => :cbuFF_5__so
  port :clk => [:cbuFF_5_, :ck]
  port :cbuFF_5__d => [:cbuFF_5_, :d]
  port :se => [:cbuFF_5_, :se]
  port :cbuFF_5__sd => [:cbuFF_5_, :sd]

  instance :cbuINV_2_, BwU1Inv30x
  port [:cbuINV_2_, :z] => :cbuINV_2__z
  port :cbuINV_2__a => [:cbuINV_2_, :a]

  instance :cbdFF_4_, BwU1Soffi8x
  port [:cbdFF_4_, :q_l] => :cbdFF_4__q_l
  port [:cbdFF_4_, :so] => :cbdFF_4__so
  port :clk => [:cbdFF_4_, :ck]
  port :cbdFF_4__d => [:cbdFF_4_, :d]
  port :se => [:cbdFF_4_, :se]
  port :cbdFF_4__sd => [:cbdFF_4_, :sd]

  instance :cbdINV_2_, BwU1Inv30x
  port [:cbdINV_2_, :z] => :cbdINV_2__z
  port :cbdINV_2__a => [:cbdINV_2_, :a]

  instance :cbuFF_8_, BwU1Soffi8x
  port [:cbuFF_8_, :q_l] => :cbuFF_8__q_l
  port [:cbuFF_8_, :so] => :cbuFF_8__so
  port :clk => [:cbuFF_8_, :ck]
  port :cbuFF_8__d => [:cbuFF_8_, :d]
  port :se => [:cbuFF_8_, :se]
  port :si => [:cbuFF_8_, :sd]

  instance :cbuINV_1_, BwU1Inv30x
  port [:cbuINV_1_, :z] => :cbuINV_1__z
  port :cbuINV_1__a => [:cbuINV_1_, :a]

  instance :cbdFF_3_, BwU1Soffi8x
  port [:cbdFF_3_, :q_l] => :cbdFF_3__q_l
  port [:cbdFF_3_, :so] => :cbdFF_3__so
  port :clk => [:cbdFF_3_, :ck]
  port :cbdFF_3__d => [:cbdFF_3_, :d]
  port :se => [:cbdFF_3_, :se]
  port :cbdFF_3__sd => [:cbdFF_3_, :sd]

  instance :cbdINV_3_, BwU1Inv30x
  port [:cbdINV_3_, :z] => :cbdINV_3__z
  port :cbdINV_3__a => [:cbdINV_3_, :a]

  instance :cbuFF_7_, BwU1Soffi8x
  port [:cbuFF_7_, :q_l] => :cbuFF_7__q_l
  port [:cbuFF_7_, :so] => :cbuFF_7__so
  port :clk => [:cbuFF_7_, :ck]
  port :cbuFF_7__d => [:cbuFF_7_, :d]
  port :se => [:cbuFF_7_, :se]
  port :cbuFF_7__sd => [:cbuFF_7_, :sd]

  instance :cbuINV_4_, BwU1Inv30x
  port [:cbuINV_4_, :z] => :cbuINV_4__z
  port :cbuINV_4__a => [:cbuINV_4_, :a]

  instance :cbdFF_6_, BwU1Soffi8x
  port [:cbdFF_6_, :q_l] => :cbdFF_6__q_l
  port [:cbdFF_6_, :so] => :cbdFF_6__so
  port :clk => [:cbdFF_6_, :ck]
  port :cbdFF_6__d => [:cbdFF_6_, :d]
  port :se => [:cbdFF_6_, :se]
  port :cbdFF_6__sd => [:cbdFF_6_, :sd]

  instance :cbdINV_4_, BwU1Inv30x
  port [:cbdINV_4_, :z] => :cbdINV_4__z
  port :cbdINV_4__a => [:cbdINV_4_, :a]

  instance :cbuINV_3_, BwU1Inv30x
  port [:cbuINV_3_, :z] => :cbuINV_3__z
  port :cbuINV_3__a => [:cbuINV_3_, :a]

  instance :cbuFF_2_, BwU1Soffi8x
  port [:cbuFF_2_, :q_l] => :cbuFF_2__q_l
  port [:cbuFF_2_, :so] => :cbuFF_2__so
  port :clk => [:cbuFF_2_, :ck]
  port :cbuFF_2__d => [:cbuFF_2_, :d]
  port :se => [:cbuFF_2_, :se]
  port :cbuFF_2__sd => [:cbuFF_2_, :sd]

  instance :cbdFF_5_, BwU1Soffi8x
  port [:cbdFF_5_, :q_l] => :cbdFF_5__q_l
  port [:cbdFF_5_, :so] => :cbdFF_5__so
  port :clk => [:cbdFF_5_, :ck]
  port :cbdFF_5__d => [:cbdFF_5_, :d]
  port :se => [:cbdFF_5_, :se]
  port :cbdFF_5__sd => [:cbdFF_5_, :sd]

  instance :cbdINV_5_, BwU1Inv30x
  port [:cbdINV_5_, :z] => :cbdINV_5__z
  port :cbdINV_5__a => [:cbdINV_5_, :a]

  behavior do
    cbuINV_6__a <= cbuFF_6__q_l
    cbuFF_1__d <= cbu_in[0]
    cbuFF_1__sd <= cbuFF_2__so
    cbdFF_8__d <= cbd_in[7]
    cbdFF_8__sd <= cbuFF_1__so
    cbdINV_6__a <= cbdFF_6__q_l
    cbuFF_4__d <= cbu_in[3]
    cbuFF_4__sd <= cbuFF_5__so
    cbuINV_5__a <= cbuFF_5__q_l
    cbdFF_7__d <= cbd_in[6]
    cbdFF_7__sd <= cbdFF_8__so
    cbdINV_7__a <= cbdFF_7__q_l
    cbuFF_3__d <= cbu_in[2]
    cbuFF_3__sd <= cbuFF_4__so
    cbuINV_8__a <= cbuFF_8__q_l
    cbdFF_2__d <= cbd_in[1]
    cbdFF_2__sd <= cbdFF_3__so
    cbdINV_8__a <= cbdFF_8__q_l
    cbuFF_6__d <= cbu_in[5]
    cbuFF_6__sd <= cbuFF_7__so
    cbuINV_7__a <= cbuFF_7__q_l
    cbdINV_1__a <= cbdFF_1__q_l
    cbdFF_1__d <= cbd_in[0]
    cbdFF_1__sd <= cbdFF_2__so
    cbuFF_5__d <= cbu_in[4]
    cbuFF_5__sd <= cbuFF_6__so
    cbuINV_2__a <= cbuFF_2__q_l
    cbdFF_4__d <= cbd_in[3]
    cbdFF_4__sd <= cbdFF_5__so
    cbdINV_2__a <= cbdFF_2__q_l
    cbuFF_8__d <= cbu_in[7]
    cbuINV_1__a <= cbuFF_1__q_l
    cbdFF_3__d <= cbd_in[2]
    cbdFF_3__sd <= cbdFF_4__so
    cbdINV_3__a <= cbdFF_3__q_l
    cbuFF_7__d <= cbu_in[6]
    cbuFF_7__sd <= cbuFF_8__so
    cbuINV_4__a <= cbuFF_4__q_l
    cbdFF_6__d <= cbd_in[5]
    cbdFF_6__sd <= cbdFF_7__so
    cbdINV_4__a <= cbdFF_4__q_l
    cbuINV_3__a <= cbuFF_3__q_l
    cbuFF_2__d <= cbu_in[1]
    cbuFF_2__sd <= cbuFF_3__so
    cbdFF_5__d <= cbd_in[4]
    cbdFF_5__sd <= cbdFF_6__so
    cbdINV_5__a <= cbdFF_5__q_l
    cbu_out <= cat(
      cbuINV_8__z, cbuINV_7__z, cbuINV_6__z, cbuINV_5__z, cbuINV_4__z, cbuINV_3__z, cbuINV_2__z,
      cbuINV_1__z
    )
    net044 <= cat(
      cbuFF_1__q_l, cbuFF_2__q_l, cbuFF_3__q_l, cbuFF_4__q_l, cbuFF_5__q_l, cbuFF_6__q_l,
      cbuFF_7__q_l, cbuFF_8__q_l
    )
    scan0 <= cat(
      cbuFF_8__so, cbuFF_7__so, cbuFF_6__so, cbuFF_5__so, cbuFF_4__so, cbuFF_3__so, cbuFF_2__so,
      cbuFF_1__so
    )
    net038 <= cat(
      cbdFF_1__q_l, cbdFF_2__q_l, cbdFF_3__q_l, cbdFF_4__q_l, cbdFF_5__q_l, cbdFF_6__q_l,
      cbdFF_7__q_l, cbdFF_8__q_l
    )
    scan1 <= cat(cbdFF_8__so, cbdFF_7__so, cbdFF_6__so, cbdFF_5__so, cbdFF_4__so, cbdFF_3__so, cbdFF_2__so)
    cbd_out <= cat(
      cbdINV_8__z, cbdINV_7__z, cbdINV_6__z, cbdINV_5__z, cbdINV_4__z, cbdINV_3__z, cbdINV_2__z,
      cbdINV_1__z
    )
  end
end
