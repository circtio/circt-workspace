# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_avgcnt.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_impctl_avgcnt.v:21 (fixed configuration)
class BwIoImpctlAvgcnt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_avgcnt"
  end

  output :adv_sgn
  output :so_i
  input :above
  input :sclk
  input :avgcntr_rst
  input :se
  input :si_l
  input :global_reset_n
  input :l2clk

  wire :count, width: 9
  wire :scan_data, width: 8
  wire :pcarry, width: 8
  wire :next_count, width: 9
  wire :net085, width: 2
  wire :din, width: 2
  wire :net082, width: 2
  wire :net200
  wire :net183
  wire :net201
  wire :net185
  wire :net203
  wire :net112
  wire :net194
  wire :net195
  wire :net196
  wire :net115
  wire :net199
  wire :net216
  wire :sc
  wire :net223
  wire :net228
  wire :net229
  wire :net231
  wire :net232
  wire :net234
  wire :net240
  wire :net241
  wire :net247
  wire :net249
  wire :net250
  wire :scan_in
  wire :scan_out
  wire :net179
  wire :I182_0__q
  wire :I182_0__so
  wire :I182_0__d
  wire :I182_8__q
  wire :I182_8__d
  wire :I182_8__sd
  wire :I231_z
  wire :I231_b
  wire :I232_b
  wire :I233_b
  wire :I234_z
  wire :I234_a
  wire :I234_b
  wire :I298_0__z
  wire :I298_0__a
  wire :I235_z
  wire :I235_a
  wire :I235_b
  wire :I236_b
  wire :I237_z
  wire :I237_a
  wire :I237_b
  wire :I238_b
  wire :I239_b
  wire :I182_7__q
  wire :I182_7__so
  wire :I182_7__d
  wire :I182_7__sd
  wire :I240_z
  wire :I240_a
  wire :I240_b
  wire :I241_z
  wire :I241_a
  wire :I241_b
  wire :I242_b
  wire :I243_b
  wire :I244_z
  wire :I244_a
  wire :I244_b
  wire :I246_z
  wire :I246_a
  wire :I246_b
  wire :I182_6__q
  wire :I182_6__so
  wire :I182_6__d
  wire :I182_6__sd
  wire :I250_z
  wire :I250_a
  wire :I254_z
  wire :I182_5__q
  wire :I182_5__so
  wire :I182_5__d
  wire :I182_5__sd
  wire :I261_z
  wire :I261_a
  wire :I165_z
  wire :I296_1__z
  wire :I296_1__a
  wire :I296_1__b
  wire :I264_z
  wire :I264_a
  wire :I167_z
  wire :I266_z
  wire :I266_a
  wire :I168_z
  wire :I168_a
  wire :I182_4__q
  wire :I182_4__so
  wire :I182_4__d
  wire :I182_4__sd
  wire :I273_a
  wire :I296_0__z
  wire :I296_0__a
  wire :I296_0__b
  wire :I182_3__q
  wire :I182_3__so
  wire :I182_3__d
  wire :I182_3__sd
  wire :I302_z
  wire :I302_a
  wire :I297_1__z
  wire :I297_1__a
  wire :I182_2__q
  wire :I182_2__so
  wire :I182_2__d
  wire :I182_2__sd
  wire :I297_0__z
  wire :I297_0__a
  wire :I217_b
  wire :I182_1__q
  wire :I182_1__so
  wire :I182_1__d
  wire :I182_1__sd
  wire :I298_1__z
  wire :I298_1__a

  instance :I227, BwU1Inv4x
  port [:I227, :z] => :net216
  port :avgcntr_rst => [:I227, :a]

  instance :I229, BwU1Inv4x
  port [:I229, :z] => :scan_in
  port :si_l => [:I229, :a]

  instance :I182_0_, BwU1Soffr4x
  port [:I182_0_, :q] => :I182_0__q
  port [:I182_0_, :so] => :I182_0__so
  port :l2clk => [:I182_0_, :ck]
  port :I182_0__d => [:I182_0_, :d]
  port :se => [:I182_0_, :se]
  port :scan_in => [:I182_0_, :sd]
  port :net201 => [:I182_0_, :r_l]

  instance :I182_8_, BwU1Soffr4x
  port [:I182_8_, :q] => :I182_8__q
  port [:I182_8_, :so] => :scan_out
  port :l2clk => [:I182_8_, :ck]
  port :I182_8__d => [:I182_8_, :d]
  port :se => [:I182_8_, :se]
  port :I182_8__sd => [:I182_8_, :sd]
  port :net201 => [:I182_8_, :r_l]

  instance :I231, BwU1Xor22x
  port [:I231, :z] => :I231_z
  port :net228 => [:I231, :a]
  port :I231_b => [:I231, :b]

  instance :I232, BwU1Xor24x
  port [:I232, :z] => :net228
  port :net185 => [:I232, :a]
  port :I232_b => [:I232, :b]

  instance :I233, BwU1Xor22x
  port [:I233, :z] => :net240
  port :net185 => [:I233, :a]
  port :I233_b => [:I233, :b]

  instance :I234, BwU1Xor22x
  port [:I234, :z] => :I234_z
  port :I234_a => [:I234, :a]
  port :I234_b => [:I234, :b]

  instance :I298_0_, BwU1Nand22x
  port [:I298_0_, :z] => :I298_0__z
  port :I298_0__a => [:I298_0_, :a]
  port :sc => [:I298_0_, :b]

  instance :I235, BwU1Xor22x
  port [:I235, :z] => :I235_z
  port :I235_a => [:I235, :a]
  port :I235_b => [:I235, :b]

  instance :I236, BwU1Xor22x
  port [:I236, :z] => :net200
  port :net185 => [:I236, :a]
  port :I236_b => [:I236, :b]

  instance :I237, BwU1Xnor22x
  port [:I237, :z] => :I237_z
  port :I237_a => [:I237, :a]
  port :I237_b => [:I237, :b]

  instance :I238, BwU1Xor22x
  port [:I238, :z] => :net231
  port :net185 => [:I238, :a]
  port :I238_b => [:I238, :b]

  instance :I239, BwU1Xor22x
  port [:I239, :z] => :net196
  port :net185 => [:I239, :a]
  port :I239_b => [:I239, :b]

  instance :I182_7_, BwU1Soffr4x
  port [:I182_7_, :q] => :I182_7__q
  port [:I182_7_, :so] => :I182_7__so
  port :l2clk => [:I182_7_, :ck]
  port :I182_7__d => [:I182_7_, :d]
  port :se => [:I182_7_, :se]
  port :I182_7__sd => [:I182_7_, :sd]
  port :net201 => [:I182_7_, :r_l]

  instance :I240, BwU1Xnor22x
  port [:I240, :z] => :I240_z
  port :I240_a => [:I240, :a]
  port :I240_b => [:I240, :b]

  instance :I241, BwU1Xnor22x
  port [:I241, :z] => :I241_z
  port :I241_a => [:I241, :a]
  port :I241_b => [:I241, :b]

  instance :I242, BwU1Xor22x
  port [:I242, :z] => :net249
  port :net185 => [:I242, :a]
  port :I242_b => [:I242, :b]

  instance :I243, BwU1Xor22x
  port [:I243, :z] => :net234
  port :net185 => [:I243, :a]
  port :I243_b => [:I243, :b]

  instance :I244, BwU1Xor22x
  port [:I244, :z] => :I244_z
  port :I244_a => [:I244, :a]
  port :I244_b => [:I244, :b]

  instance :I246, BwU1Xnor22x
  port [:I246, :z] => :I246_z
  port :I246_a => [:I246, :a]
  port :I246_b => [:I246, :b]

  instance :I182_6_, BwU1Soffr4x
  port [:I182_6_, :q] => :I182_6__q
  port [:I182_6_, :so] => :I182_6__so
  port :l2clk => [:I182_6_, :ck]
  port :I182_6__d => [:I182_6_, :d]
  port :se => [:I182_6_, :se]
  port :I182_6__sd => [:I182_6_, :sd]
  port :net201 => [:I182_6_, :r_l]

  instance :I250, BwU1Inv4x
  port [:I250, :z] => :I250_z
  port :I250_a => [:I250, :a]

  instance :I251, BwU1Nand35x
  port [:I251, :z] => :net229
  port :net194 => [:I251, :a]
  port :sc => [:I251, :b]
  port :net228 => [:I251, :c]

  instance :I252, BwU1Inv2x
  port [:I252, :z] => :net199
  port :net200 => [:I252, :a]

  instance :I253, BwU1Nand24x
  port [:I253, :z] => :net241
  port :net200 => [:I253, :a]
  port :net240 => [:I253, :b]

  instance :I254, BwU1Nor26x
  port [:I254, :z] => :I254_z
  port :net241 => [:I254, :a]
  port :net229 => [:I254, :b]

  instance :I255, BwU1Nor22x
  port [:I255, :z] => :net115
  port :net232 => [:I255, :a]
  port :net250 => [:I255, :b]

  instance :I256, BwU1Nor22x
  port [:I256, :z] => :net112
  port :net195 => [:I256, :a]
  port :net250 => [:I256, :b]

  instance :I259, BwU1Inv2x
  port [:I259, :z] => :net203
  port :net250 => [:I259, :a]

  instance :I182_5_, BwU1Soffr4x
  port [:I182_5_, :q] => :I182_5__q
  port [:I182_5_, :so] => :I182_5__so
  port :l2clk => [:I182_5_, :ck]
  port :I182_5__d => [:I182_5_, :d]
  port :se => [:I182_5_, :se]
  port :I182_5__sd => [:I182_5_, :sd]
  port :net201 => [:I182_5_, :r_l]

  instance :I260, BwU1Inv2x
  port [:I260, :z] => :net195
  port :net196 => [:I260, :a]

  instance :I261, BwU1Nand24x
  port [:I261, :z] => :I261_z
  port :I261_a => [:I261, :a]
  port :net234 => [:I261, :b]

  instance :I262, BwU1Nand22x
  port [:I262, :z] => :net232
  port :net196 => [:I262, :a]
  port :net231 => [:I262, :b]

  instance :I165, BwU1Inv4x
  port [:I165, :z] => :I165_z
  port :net229 => [:I165, :a]

  instance :I296_1_, BwU1Nand24x
  port [:I296_1_, :z] => :I296_1__z
  port :I296_1__a => [:I296_1_, :a]
  port :I296_1__b => [:I296_1_, :b]

  instance :I264, BwU1Nand24x
  port [:I264, :z] => :I264_z
  port :I264_a => [:I264, :a]
  port :net112 => [:I264, :b]

  instance :I167, BwU1Nor24x
  port [:I167, :z] => :I167_z
  port :net199 => [:I167, :a]
  port :net229 => [:I167, :b]

  instance :I266, BwU1Nand24x
  port [:I266, :z] => :I266_z
  port :I266_a => [:I266, :a]
  port :net203 => [:I266, :b]

  instance :I168, BwU1Nand24x
  port [:I168, :z] => :I168_z
  port :I168_a => [:I168, :a]
  port :net115 => [:I168, :b]

  instance :I267, BwU1Nand24x
  port [:I267, :z] => :net250
  port :net234 => [:I267, :a]
  port :net249 => [:I267, :b]

  instance :I269, BwU1Nand24x
  port [:I269, :z] => :net247
  port :global_reset_n => [:I269, :a]
  port :net183 => [:I269, :b]

  instance :I182_4_, BwU1Soffr4x
  port [:I182_4_, :q] => :I182_4__q
  port [:I182_4_, :so] => :I182_4__so
  port :l2clk => [:I182_4_, :ck]
  port :I182_4__d => [:I182_4_, :d]
  port :se => [:I182_4_, :se]
  port :I182_4__sd => [:I182_4_, :sd]
  port :net201 => [:I182_4_, :r_l]

  instance :I270, BwU1Inv5x
  port [:I270, :z] => :net201
  port :net247 => [:I270, :a]

  instance :I271, BwU1Inv5x
  port [:I271, :z] => :net183
  port :avgcntr_rst => [:I271, :a]

  instance :I273, BwU1Inv3x
  port [:I273, :z] => :net179
  port :I273_a => [:I273, :a]

  instance :I296_0_, BwU1Nand24x
  port [:I296_0_, :z] => :I296_0__z
  port :I296_0__a => [:I296_0_, :a]
  port :I296_0__b => [:I296_0_, :b]

  instance :I274, BwU1Inv10x
  port [:I274, :z] => :adv_sgn
  port :net179 => [:I274, :a]

  instance :I182_3_, BwU1Soffr4x
  port [:I182_3_, :q] => :I182_3__q
  port [:I182_3_, :so] => :I182_3__so
  port :l2clk => [:I182_3_, :ck]
  port :I182_3__d => [:I182_3_, :d]
  port :se => [:I182_3_, :se]
  port :I182_3__sd => [:I182_3_, :sd]
  port :net201 => [:I182_3_, :r_l]

  instance :I282, BwU1Inv8x
  port [:I282, :z] => :net185
  port :above => [:I282, :a]

  instance :I302, BwU1Inv2x
  port [:I302, :z] => :I302_z
  port :I302_a => [:I302, :a]

  instance :I297_1_, BwU1Nand22x
  port [:I297_1_, :z] => :I297_1__z
  port :I297_1__a => [:I297_1_, :a]
  port :net223 => [:I297_1_, :b]

  instance :I182_2_, BwU1Soffr4x
  port [:I182_2_, :q] => :I182_2__q
  port [:I182_2_, :so] => :I182_2__so
  port :l2clk => [:I182_2_, :ck]
  port :I182_2__d => [:I182_2_, :d]
  port :se => [:I182_2_, :se]
  port :I182_2__sd => [:I182_2_, :sd]
  port :net201 => [:I182_2_, :r_l]

  instance :I297_0_, BwU1Nand22x
  port [:I297_0_, :z] => :I297_0__z
  port :I297_0__a => [:I297_0_, :a]
  port :net223 => [:I297_0_, :b]

  instance :I198, BwU1Inv4x
  port [:I198, :z] => :so_i
  port :scan_out => [:I198, :a]

  instance :I217, BwU1Xor24x
  port [:I217, :z] => :net194
  port :net185 => [:I217, :a]
  port :I217_b => [:I217, :b]

  instance :I219, BwU1Inv5x
  port [:I219, :z] => :sc
  port :net223 => [:I219, :a]

  instance :I182_1_, BwU1Soffr4x
  port [:I182_1_, :q] => :I182_1__q
  port [:I182_1_, :so] => :I182_1__so
  port :l2clk => [:I182_1_, :ck]
  port :I182_1__d => [:I182_1_, :d]
  port :se => [:I182_1_, :se]
  port :I182_1__sd => [:I182_1_, :sd]
  port :net201 => [:I182_1_, :r_l]

  instance :I220, BwU1Nand24x
  port [:I220, :z] => :net223
  port :sclk => [:I220, :a]
  port :net216 => [:I220, :b]

  instance :I298_1_, BwU1Nand22x
  port [:I298_1_, :z] => :I298_1__z
  port :I298_1__a => [:I298_1_, :a]
  port :sc => [:I298_1_, :b]

  behavior do
    self.I182_0__d <= self.I296_0__z
    self.I182_8__d <= self.I246_z
    self.I182_8__sd <= self.I182_7__so
    self.I231_b <= self.I250_z
    self.I232_b <= self.I182_1__q
    self.I233_b <= self.I182_3__q
    self.I234_a <= self.I167_z
    self.I234_b <= self.I182_3__q
    self.I298_0__a <= self.I302_z
    self.I235_a <= self.I165_z
    self.I235_b <= self.I182_2__q
    self.I236_b <= self.I182_2__q
    self.I237_a <= self.I264_z
    self.I237_b <= self.I182_7__q
    self.I238_b <= self.I182_7__q
    self.I239_b <= self.I182_6__q
    self.I182_7__d <= self.I237_z
    self.I182_7__sd <= self.I182_6__so
    self.I240_a <= self.I266_z
    self.I240_b <= self.I182_6__q
    self.I241_a <= self.I261_z
    self.I241_b <= self.I182_5__q
    self.I242_b <= self.I182_5__q
    self.I243_b <= self.I182_4__q
    self.I244_a <= self.I254_z
    self.I244_b <= self.I182_4__q
    self.I246_a <= self.I168_z
    self.I246_b <= self.I182_8__q
    self.I182_6__d <= self.I240_z
    self.I182_6__sd <= self.I182_5__so
    self.I250_a <= self.I302_z
    self.I182_5__d <= self.I241_z
    self.I182_5__sd <= self.I182_4__so
    self.I261_a <= self.I254_z
    self.I296_1__a <= self.I297_1__z
    self.I296_1__b <= self.I298_1__z
    self.I264_a <= self.I254_z
    self.I266_a <= self.I254_z
    self.I168_a <= self.I254_z
    self.I182_4__d <= self.I244_z
    self.I182_4__sd <= self.I182_3__so
    self.I273_a <= self.I182_8__q
    self.I296_0__a <= self.I297_0__z
    self.I296_0__b <= self.I298_0__z
    self.I182_3__d <= self.I234_z
    self.I182_3__sd <= self.I182_2__so
    self.I302_a <= self.I182_0__q
    self.I297_1__a <= self.I182_1__q
    self.I182_2__d <= self.I235_z
    self.I182_2__sd <= self.I182_1__so
    self.I297_0__a <= self.I182_0__q
    self.I217_b <= self.I182_0__q
    self.I182_1__d <= self.I296_1__z
    self.I182_1__sd <= self.I182_0__so
    self.I298_1__a <= self.I231_z
    count <= cat(
      self.I182_8__q, self.I182_7__q, self.I182_6__q, self.I182_5__q, self.I182_4__q, self.I182_3__q,
      self.I182_2__q, self.I182_1__q, self.I182_0__q
    )
    scan_data <= cat(
      self.I182_7__so, self.I182_6__so, self.I182_5__so, self.I182_4__so, self.I182_3__so,
      self.I182_2__so, self.I182_1__so, self.I182_0__so
    )
    next_count <= cat(
      self.I246_z, self.I237_z, self.I240_z, self.I241_z, self.I244_z, self.I234_z, self.I235_z,
      self.I231_z, self.I302_z
    )
    net085 <= cat(self.I298_0__z, self.I298_1__z)
    pcarry <= cat(
      self.I168_z, self.I264_z, self.I266_z, self.I261_z, self.I254_z, self.I167_z, self.I165_z,
      self.I250_z
    )
    din <= cat(self.I296_1__z, self.I296_0__z)
    net082 <= cat(self.I297_0__z, self.I297_1__z)
  end
end
