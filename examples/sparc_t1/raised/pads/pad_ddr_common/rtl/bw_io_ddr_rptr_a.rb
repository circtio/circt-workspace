# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_ddr_rptr_a.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_ddr_rptr_a.v:21 (fixed configuration)
class BwIoDdrRptrA < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_ddr_rptr_a"
  end

  output :out21
  output :out20
  output :out19
  output :out18
  output :out17
  output :out16
  output :out15
  output :out14, width: 8
  output :out13, width: 8
  output :out12
  output :out10, width: 2
  output :out9, width: 2
  output :out8
  output :out6
  output :out5
  output :out4, width: 2
  output :out3
  output :out2
  input :in21
  input :in20
  input :in19
  input :in18
  input :in17
  input :in16
  input :in15
  input :in14, width: 8
  input :in13, width: 8
  input :in12
  output :out1, width: 5
  output :out0
  input :in10, width: 2
  input :in22
  output :out22
  input :in24
  output :out24
  input :vdd18
  input :in25, width: 8
  output :out25, width: 8
  input :in2
  input :in5
  input :in1, width: 5
  input :in4, width: 2
  input :in9, width: 2
  output :out11
  input :in3
  input :in11
  input :in0
  input :in6
  input :in8

  wire :I10_1__z
  wire :I10_1__a
  wire :I65_2__z
  wire :I65_2__a
  wire :I34_1__z
  wire :I34_1__a
  wire :I35_7__z
  wire :I35_7__a
  wire :I65_3__z
  wire :I65_3__a
  wire :I34_2__z
  wire :I34_2__a
  wire :I35_8__z
  wire :I35_8__a
  wire :I65_4__z
  wire :I65_4__a
  wire :I34_3__z
  wire :I34_3__a
  wire :I35_1__z
  wire :I35_1__a
  wire :I9_0__z
  wire :I9_0__a
  wire :I34_4__z
  wire :I34_4__a
  wire :I35_2__z
  wire :I35_2__a
  wire :I9_1__z
  wire :I9_1__a
  wire :I34_5__z
  wire :I34_5__a
  wire :I35_3__z
  wire :I35_3__a
  wire :I2_0__z
  wire :I2_0__a
  wire :I34_6__z
  wire :I34_6__a
  wire :I35_4__z
  wire :I35_4__a
  wire :I65_0__z
  wire :I65_0__a
  wire :I2_1__z
  wire :I2_1__a
  wire :I115_out, width: 8
  wire :I34_7__z
  wire :I34_7__a
  wire :I35_5__z
  wire :I35_5__a
  wire :I10_0__z
  wire :I10_0__a
  wire :I65_1__z
  wire :I65_1__a
  wire :I34_8__z
  wire :I34_8__a
  wire :I35_6__z
  wire :I35_6__a

  instance :I10_1_, BwU1Buf30x
  port [:I10_1_, :z] => :I10_1__z
  port :I10_1__a => [:I10_1_, :a]

  instance :I0, BwU1Buf30x
  port [:I0, :z] => :out2
  port :in2 => [:I0, :a]

  instance :I1, BwU1Buf30x
  port [:I1, :z] => :out3
  port :in3 => [:I1, :a]

  instance :I65_2_, BwU1Buf30x
  port [:I65_2_, :z] => :I65_2__z
  port :I65_2__a => [:I65_2_, :a]

  instance :I4, BwU1Buf30x
  port [:I4, :z] => :out6
  port :in6 => [:I4, :a]

  instance :I5, BwU1Buf30x
  port [:I5, :z] => :out5
  port :in5 => [:I5, :a]

  instance :I34_1_, BwU1Buf30x
  port [:I34_1_, :z] => :I34_1__z
  port :I34_1__a => [:I34_1_, :a]

  instance :I6, BwU1Buf30x
  port [:I6, :z] => :out11
  port :in11 => [:I6, :a]

  instance :I35_7_, BwU1Buf30x
  port [:I35_7_, :z] => :I35_7__z
  port :I35_7__a => [:I35_7_, :a]

  instance :I7, BwU1Buf30x
  port [:I7, :z] => :out12
  port :in12 => [:I7, :a]

  instance :I66, BwU1Buf30x
  port [:I66, :z] => :out0
  port :in0 => [:I66, :a]

  instance :I65_3_, BwU1Buf30x
  port [:I65_3_, :z] => :I65_3__z
  port :I65_3__a => [:I65_3_, :a]

  instance :I34_2_, BwU1Buf30x
  port [:I34_2_, :z] => :I34_2__z
  port :I34_2__a => [:I34_2_, :a]

  instance :I35_8_, BwU1Buf30x
  port [:I35_8_, :z] => :I35_8__z
  port :I35_8__a => [:I35_8_, :a]

  instance :I65_4_, BwU1Buf30x
  port [:I65_4_, :z] => :I65_4__z
  port :I65_4__a => [:I65_4_, :a]

  instance :I34_3_, BwU1Buf30x
  port [:I34_3_, :z] => :I34_3__z
  port :I34_3__a => [:I34_3_, :a]

  instance :I35_1_, BwU1Buf30x
  port [:I35_1_, :z] => :I35_1__z
  port :I35_1__a => [:I35_1_, :a]

  instance :I9_0_, BwU1Buf30x
  port [:I9_0_, :z] => :I9_0__z
  port :I9_0__a => [:I9_0_, :a]

  instance :I11, BwU1Buf30x
  port [:I11, :z] => :out8
  port :in8 => [:I11, :a]

  instance :I34_4_, BwU1Buf30x
  port [:I34_4_, :z] => :I34_4__z
  port :I34_4__a => [:I34_4_, :a]

  instance :I35_2_, BwU1Buf30x
  port [:I35_2_, :z] => :I35_2__z
  port :I35_2__a => [:I35_2_, :a]

  instance :I9_1_, BwU1Buf30x
  port [:I9_1_, :z] => :I9_1__z
  port :I9_1__a => [:I9_1_, :a]

  instance :I34_5_, BwU1Buf30x
  port [:I34_5_, :z] => :I34_5__z
  port :I34_5__a => [:I34_5_, :a]

  instance :I35_3_, BwU1Buf30x
  port [:I35_3_, :z] => :I35_3__z
  port :I35_3__a => [:I35_3_, :a]

  instance :I2_0_, BwU1Buf30x
  port [:I2_0_, :z] => :I2_0__z
  port :I2_0__a => [:I2_0_, :a]

  instance :I102, BwU1Buf30x
  port [:I102, :z] => :out22
  port :in22 => [:I102, :a]

  instance :I34_6_, BwU1Buf30x
  port [:I34_6_, :z] => :I34_6__z
  port :I34_6__a => [:I34_6_, :a]

  instance :I35_4_, BwU1Buf30x
  port [:I35_4_, :z] => :I35_4__z
  port :I35_4__a => [:I35_4_, :a]

  instance :I36, BwU1Buf30x
  port [:I36, :z] => :out15
  port :in15 => [:I36, :a]

  instance :I37, BwU1Buf30x
  port [:I37, :z] => :out16
  port :in16 => [:I37, :a]

  instance :I38, BwU1Buf30x
  port [:I38, :z] => :out17
  port :in17 => [:I38, :a]

  instance :I39, BwU1Buf30x
  port [:I39, :z] => :out19
  port :in19 => [:I39, :a]

  instance :I110, BwU1Buf30x
  port [:I110, :z] => :out24
  port :in24 => [:I110, :a]

  instance :I65_0_, BwU1Buf30x
  port [:I65_0_, :z] => :I65_0__z
  port :I65_0__a => [:I65_0_, :a]

  instance :I2_1_, BwU1Buf30x
  port [:I2_1_, :z] => :I2_1__z
  port :I2_1__a => [:I2_1_, :a]

  instance :I40, BwU1Buf30x
  port [:I40, :z] => :out18
  port :in18 => [:I40, :a]

  instance :I41, BwU1Buf30x
  port [:I41, :z] => :out20
  port :in20 => [:I41, :a]

  instance :I42, BwU1Buf30x
  port [:I42, :z] => :out21
  port :in21 => [:I42, :a]

  instance :I115, BwIoDdrVrefRptr
  port :in25 => [:I115, :_in]
  port [:I115, :out] => :I115_out
  port :vdd18 => [:I115, :vdd18]

  instance :I34_7_, BwU1Buf30x
  port [:I34_7_, :z] => :I34_7__z
  port :I34_7__a => [:I34_7_, :a]

  instance :I35_5_, BwU1Buf30x
  port [:I35_5_, :z] => :I35_5__z
  port :I35_5__a => [:I35_5_, :a]

  instance :I10_0_, BwU1Buf30x
  port [:I10_0_, :z] => :I10_0__z
  port :I10_0__a => [:I10_0_, :a]

  instance :I65_1_, BwU1Buf30x
  port [:I65_1_, :z] => :I65_1__z
  port :I65_1__a => [:I65_1_, :a]

  instance :I34_8_, BwU1Buf30x
  port [:I34_8_, :z] => :I34_8__z
  port :I34_8__a => [:I34_8_, :a]

  instance :I35_6_, BwU1Buf30x
  port [:I35_6_, :z] => :I35_6__z
  port :I35_6__a => [:I35_6_, :a]

  behavior do
    self.I10_1__a <= in9[1]
    self.I65_2__a <= in1[2]
    self.I34_1__a <= in13[0]
    self.I35_7__a <= in14[6]
    self.I65_3__a <= in1[3]
    self.I34_2__a <= in13[1]
    self.I35_8__a <= in14[7]
    self.I65_4__a <= in1[4]
    self.I34_3__a <= in13[2]
    self.I35_1__a <= in14[0]
    self.I9_0__a <= in10[0]
    self.I34_4__a <= in13[3]
    self.I35_2__a <= in14[1]
    self.I9_1__a <= in10[1]
    self.I34_5__a <= in13[4]
    self.I35_3__a <= in14[2]
    self.I2_0__a <= in4[0]
    self.I34_6__a <= in13[5]
    self.I35_4__a <= in14[3]
    self.I65_0__a <= in1[0]
    self.I2_1__a <= in4[1]
    out25 <= self.I115_out
    self.I34_7__a <= in13[6]
    self.I35_5__a <= in14[4]
    self.I10_0__a <= in9[0]
    self.I65_1__a <= in1[1]
    self.I34_8__a <= in13[7]
    self.I35_6__a <= in14[5]
    out9 <= cat(self.I10_1__z, self.I10_0__z)
    out1 <= cat(self.I65_4__z, self.I65_3__z, self.I65_2__z, self.I65_1__z, self.I65_0__z)
    out13 <= cat(
      self.I34_8__z, self.I34_7__z, self.I34_6__z, self.I34_5__z, self.I34_4__z, self.I34_3__z,
      self.I34_2__z, self.I34_1__z
    )
    out14 <= cat(
      self.I35_8__z, self.I35_7__z, self.I35_6__z, self.I35_5__z, self.I35_4__z, self.I35_3__z,
      self.I35_2__z, self.I35_1__z
    )
    out10 <= cat(self.I9_1__z, self.I9_0__z)
    out4 <= cat(self.I2_1__z, self.I2_0__z)
  end
end
