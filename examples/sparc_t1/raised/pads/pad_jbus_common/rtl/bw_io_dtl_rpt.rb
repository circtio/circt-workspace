# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_rpt.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_dtl_rpt.v:21 (fixed configuration)
class BwIoDtlRpt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_rpt"
  end

  output :out18, width: 2
  input :in7, width: 2
  input :in0, width: 8
  output :out16, width: 2
  input :in3, width: 8
  input :in2, width: 8
  input :in6, width: 2
  output :out19, width: 2
  input :in8, width: 2
  input :in9, width: 2
  output :out15, width: 2
  output :out17, width: 2
  input :in1, width: 8
  input :in4, width: 2
  input :in5, width: 2
  output :out13, width: 2
  input :in10, width: 2
  input :in11, width: 2
  input :in12, width: 2
  input :in13, width: 2
  input :in19, width: 2
  input :in18, width: 2
  input :in17, width: 2
  input :in16, width: 2
  input :in15, width: 2
  output :out6, width: 2
  output :out7, width: 2
  output :out8, width: 2
  output :out9, width: 2
  output :out10, width: 2
  output :out11, width: 2
  output :out12, width: 2
  output :out0, width: 8
  output :out1, width: 8
  output :out2, width: 8
  output :out3, width: 8
  output :out4, width: 2
  output :out5, width: 2

  wire :I40_0__z
  wire :I40_0__a
  wire :I44_0__z
  wire :I44_0__a
  wire :I46_4__z
  wire :I46_4__a
  wire :I48_0__z
  wire :I48_0__a
  wire :I52_0__z
  wire :I52_0__a
  wire :I56_0__z
  wire :I56_0__a
  wire :I38_1__z
  wire :I38_1__a
  wire :I37_3__z
  wire :I37_3__a
  wire :I39_7__z
  wire :I39_7__a
  wire :I40_1__z
  wire :I40_1__a
  wire :I44_1__z
  wire :I44_1__a
  wire :I46_5__z
  wire :I46_5__a
  wire :I48_1__z
  wire :I48_1__a
  wire :I52_1__z
  wire :I52_1__a
  wire :I56_1__z
  wire :I56_1__a
  wire :I38_2__z
  wire :I38_2__a
  wire :I37_4__z
  wire :I37_4__a
  wire :I39_8__z
  wire :I39_8__a
  wire :I41_0__z
  wire :I41_0__a
  wire :I45_0__z
  wire :I45_0__a
  wire :I46_6__z
  wire :I46_6__a
  wire :I49_0__z
  wire :I49_0__a
  wire :I53_0__z
  wire :I53_0__a
  wire :I39_1__z
  wire :I39_1__a
  wire :I38_3__z
  wire :I38_3__a
  wire :I37_5__z
  wire :I37_5__a
  wire :I41_1__z
  wire :I41_1__a
  wire :I45_1__z
  wire :I45_1__a
  wire :I46_7__z
  wire :I46_7__a
  wire :I49_1__z
  wire :I49_1__a
  wire :I53_1__z
  wire :I53_1__a
  wire :I39_2__z
  wire :I39_2__a
  wire :I38_4__z
  wire :I38_4__a
  wire :I37_6__z
  wire :I37_6__a
  wire :I42_0__z
  wire :I42_0__a
  wire :I46_8__z
  wire :I46_8__a
  wire :I50_0__z
  wire :I50_0__a
  wire :I54_0__z
  wire :I54_0__a
  wire :I39_3__z
  wire :I39_3__a
  wire :I38_5__z
  wire :I38_5__a
  wire :I37_7__z
  wire :I37_7__a
  wire :I42_1__z
  wire :I42_1__a
  wire :I46_1__z
  wire :I46_1__a
  wire :I50_1__z
  wire :I50_1__a
  wire :I54_1__z
  wire :I54_1__a
  wire :I39_4__z
  wire :I39_4__a
  wire :I38_6__z
  wire :I38_6__a
  wire :I37_8__z
  wire :I37_8__a
  wire :I43_0__z
  wire :I43_0__a
  wire :I46_2__z
  wire :I46_2__a
  wire :I51_0__z
  wire :I51_0__a
  wire :I55_0__z
  wire :I55_0__a
  wire :I37_1__z
  wire :I37_1__a
  wire :I39_5__z
  wire :I39_5__a
  wire :I38_7__z
  wire :I38_7__a
  wire :I43_1__z
  wire :I43_1__a
  wire :I46_3__z
  wire :I46_3__a
  wire :I51_1__z
  wire :I51_1__a
  wire :I55_1__z
  wire :I55_1__a
  wire :I37_2__z
  wire :I37_2__a
  wire :I39_6__z
  wire :I39_6__a
  wire :I38_8__z
  wire :I38_8__a

  instance :I40_0_, BwU1Buf15x
  port [:I40_0_, :z] => :I40_0__z
  port :I40_0__a => [:I40_0_, :a]

  instance :I44_0_, BwU1Buf15x
  port [:I44_0_, :z] => :I44_0__z
  port :I44_0__a => [:I44_0_, :a]

  instance :I46_4_, BwU1Buf15x
  port [:I46_4_, :z] => :I46_4__z
  port :I46_4__a => [:I46_4_, :a]

  instance :I48_0_, BwU1Buf15x
  port [:I48_0_, :z] => :I48_0__z
  port :I48_0__a => [:I48_0_, :a]

  instance :I52_0_, BwU1Buf15x
  port [:I52_0_, :z] => :I52_0__z
  port :I52_0__a => [:I52_0_, :a]

  instance :I56_0_, BwU1Buf15x
  port [:I56_0_, :z] => :I56_0__z
  port :I56_0__a => [:I56_0_, :a]

  instance :I38_1_, BwU1Buf15x
  port [:I38_1_, :z] => :I38_1__z
  port :I38_1__a => [:I38_1_, :a]

  instance :I37_3_, BwU1Buf15x
  port [:I37_3_, :z] => :I37_3__z
  port :I37_3__a => [:I37_3_, :a]

  instance :I39_7_, BwU1Buf15x
  port [:I39_7_, :z] => :I39_7__z
  port :I39_7__a => [:I39_7_, :a]

  instance :I40_1_, BwU1Buf15x
  port [:I40_1_, :z] => :I40_1__z
  port :I40_1__a => [:I40_1_, :a]

  instance :I44_1_, BwU1Buf15x
  port [:I44_1_, :z] => :I44_1__z
  port :I44_1__a => [:I44_1_, :a]

  instance :I46_5_, BwU1Buf15x
  port [:I46_5_, :z] => :I46_5__z
  port :I46_5__a => [:I46_5_, :a]

  instance :I48_1_, BwU1Buf15x
  port [:I48_1_, :z] => :I48_1__z
  port :I48_1__a => [:I48_1_, :a]

  instance :I52_1_, BwU1Buf15x
  port [:I52_1_, :z] => :I52_1__z
  port :I52_1__a => [:I52_1_, :a]

  instance :I56_1_, BwU1Buf15x
  port [:I56_1_, :z] => :I56_1__z
  port :I56_1__a => [:I56_1_, :a]

  instance :I38_2_, BwU1Buf15x
  port [:I38_2_, :z] => :I38_2__z
  port :I38_2__a => [:I38_2_, :a]

  instance :I37_4_, BwU1Buf15x
  port [:I37_4_, :z] => :I37_4__z
  port :I37_4__a => [:I37_4_, :a]

  instance :I39_8_, BwU1Buf15x
  port [:I39_8_, :z] => :I39_8__z
  port :I39_8__a => [:I39_8_, :a]

  instance :I41_0_, BwU1Buf15x
  port [:I41_0_, :z] => :I41_0__z
  port :I41_0__a => [:I41_0_, :a]

  instance :I45_0_, BwU1Buf15x
  port [:I45_0_, :z] => :I45_0__z
  port :I45_0__a => [:I45_0_, :a]

  instance :I46_6_, BwU1Buf15x
  port [:I46_6_, :z] => :I46_6__z
  port :I46_6__a => [:I46_6_, :a]

  instance :I49_0_, BwU1Buf15x
  port [:I49_0_, :z] => :I49_0__z
  port :I49_0__a => [:I49_0_, :a]

  instance :I53_0_, BwU1Buf15x
  port [:I53_0_, :z] => :I53_0__z
  port :I53_0__a => [:I53_0_, :a]

  instance :I39_1_, BwU1Buf15x
  port [:I39_1_, :z] => :I39_1__z
  port :I39_1__a => [:I39_1_, :a]

  instance :I38_3_, BwU1Buf15x
  port [:I38_3_, :z] => :I38_3__z
  port :I38_3__a => [:I38_3_, :a]

  instance :I37_5_, BwU1Buf15x
  port [:I37_5_, :z] => :I37_5__z
  port :I37_5__a => [:I37_5_, :a]

  instance :I41_1_, BwU1Buf15x
  port [:I41_1_, :z] => :I41_1__z
  port :I41_1__a => [:I41_1_, :a]

  instance :I45_1_, BwU1Buf15x
  port [:I45_1_, :z] => :I45_1__z
  port :I45_1__a => [:I45_1_, :a]

  instance :I46_7_, BwU1Buf15x
  port [:I46_7_, :z] => :I46_7__z
  port :I46_7__a => [:I46_7_, :a]

  instance :I49_1_, BwU1Buf15x
  port [:I49_1_, :z] => :I49_1__z
  port :I49_1__a => [:I49_1_, :a]

  instance :I53_1_, BwU1Buf15x
  port [:I53_1_, :z] => :I53_1__z
  port :I53_1__a => [:I53_1_, :a]

  instance :I39_2_, BwU1Buf15x
  port [:I39_2_, :z] => :I39_2__z
  port :I39_2__a => [:I39_2_, :a]

  instance :I38_4_, BwU1Buf15x
  port [:I38_4_, :z] => :I38_4__z
  port :I38_4__a => [:I38_4_, :a]

  instance :I37_6_, BwU1Buf15x
  port [:I37_6_, :z] => :I37_6__z
  port :I37_6__a => [:I37_6_, :a]

  instance :I42_0_, BwU1Buf15x
  port [:I42_0_, :z] => :I42_0__z
  port :I42_0__a => [:I42_0_, :a]

  instance :I46_8_, BwU1Buf15x
  port [:I46_8_, :z] => :I46_8__z
  port :I46_8__a => [:I46_8_, :a]

  instance :I50_0_, BwU1Buf15x
  port [:I50_0_, :z] => :I50_0__z
  port :I50_0__a => [:I50_0_, :a]

  instance :I54_0_, BwU1Buf15x
  port [:I54_0_, :z] => :I54_0__z
  port :I54_0__a => [:I54_0_, :a]

  instance :I39_3_, BwU1Buf15x
  port [:I39_3_, :z] => :I39_3__z
  port :I39_3__a => [:I39_3_, :a]

  instance :I38_5_, BwU1Buf15x
  port [:I38_5_, :z] => :I38_5__z
  port :I38_5__a => [:I38_5_, :a]

  instance :I37_7_, BwU1Buf15x
  port [:I37_7_, :z] => :I37_7__z
  port :I37_7__a => [:I37_7_, :a]

  instance :I42_1_, BwU1Buf15x
  port [:I42_1_, :z] => :I42_1__z
  port :I42_1__a => [:I42_1_, :a]

  instance :I46_1_, BwU1Buf15x
  port [:I46_1_, :z] => :I46_1__z
  port :I46_1__a => [:I46_1_, :a]

  instance :I50_1_, BwU1Buf15x
  port [:I50_1_, :z] => :I50_1__z
  port :I50_1__a => [:I50_1_, :a]

  instance :I54_1_, BwU1Buf15x
  port [:I54_1_, :z] => :I54_1__z
  port :I54_1__a => [:I54_1_, :a]

  instance :I39_4_, BwU1Buf15x
  port [:I39_4_, :z] => :I39_4__z
  port :I39_4__a => [:I39_4_, :a]

  instance :I38_6_, BwU1Buf15x
  port [:I38_6_, :z] => :I38_6__z
  port :I38_6__a => [:I38_6_, :a]

  instance :I37_8_, BwU1Buf15x
  port [:I37_8_, :z] => :I37_8__z
  port :I37_8__a => [:I37_8_, :a]

  instance :I43_0_, BwU1Buf15x
  port [:I43_0_, :z] => :I43_0__z
  port :I43_0__a => [:I43_0_, :a]

  instance :I46_2_, BwU1Buf15x
  port [:I46_2_, :z] => :I46_2__z
  port :I46_2__a => [:I46_2_, :a]

  instance :I51_0_, BwU1Buf15x
  port [:I51_0_, :z] => :I51_0__z
  port :I51_0__a => [:I51_0_, :a]

  instance :I55_0_, BwU1Buf15x
  port [:I55_0_, :z] => :I55_0__z
  port :I55_0__a => [:I55_0_, :a]

  instance :I37_1_, BwU1Buf15x
  port [:I37_1_, :z] => :I37_1__z
  port :I37_1__a => [:I37_1_, :a]

  instance :I39_5_, BwU1Buf15x
  port [:I39_5_, :z] => :I39_5__z
  port :I39_5__a => [:I39_5_, :a]

  instance :I38_7_, BwU1Buf15x
  port [:I38_7_, :z] => :I38_7__z
  port :I38_7__a => [:I38_7_, :a]

  instance :I43_1_, BwU1Buf15x
  port [:I43_1_, :z] => :I43_1__z
  port :I43_1__a => [:I43_1_, :a]

  instance :I46_3_, BwU1Buf15x
  port [:I46_3_, :z] => :I46_3__z
  port :I46_3__a => [:I46_3_, :a]

  instance :I51_1_, BwU1Buf15x
  port [:I51_1_, :z] => :I51_1__z
  port :I51_1__a => [:I51_1_, :a]

  instance :I55_1_, BwU1Buf15x
  port [:I55_1_, :z] => :I55_1__z
  port :I55_1__a => [:I55_1_, :a]

  instance :I37_2_, BwU1Buf15x
  port [:I37_2_, :z] => :I37_2__z
  port :I37_2__a => [:I37_2_, :a]

  instance :I39_6_, BwU1Buf15x
  port [:I39_6_, :z] => :I39_6__z
  port :I39_6__a => [:I39_6_, :a]

  instance :I38_8_, BwU1Buf15x
  port [:I38_8_, :z] => :I38_8__z
  port :I38_8__a => [:I38_8_, :a]

  behavior do
    self.I40_0__a <= in19[0]
    self.I44_0__a <= in13[0]
    self.I46_4__a <= in3[3]
    self.I48_0__a <= in15[0]
    self.I52_0__a <= in9[0]
    self.I56_0__a <= in7[0]
    self.I38_1__a <= in1[0]
    self.I37_3__a <= in2[2]
    self.I39_7__a <= in0[6]
    self.I40_1__a <= in19[1]
    self.I44_1__a <= in13[1]
    self.I46_5__a <= in3[4]
    self.I48_1__a <= in15[1]
    self.I52_1__a <= in9[1]
    self.I56_1__a <= in7[1]
    self.I38_2__a <= in1[1]
    self.I37_4__a <= in2[3]
    self.I39_8__a <= in0[7]
    self.I41_0__a <= in18[0]
    self.I45_0__a <= in12[0]
    self.I46_6__a <= in3[5]
    self.I49_0__a <= in11[0]
    self.I53_0__a <= in5[0]
    self.I39_1__a <= in0[0]
    self.I38_3__a <= in1[2]
    self.I37_5__a <= in2[4]
    self.I41_1__a <= in18[1]
    self.I45_1__a <= in12[1]
    self.I46_7__a <= in3[6]
    self.I49_1__a <= in11[1]
    self.I53_1__a <= in5[1]
    self.I39_2__a <= in0[1]
    self.I38_4__a <= in1[3]
    self.I37_6__a <= in2[5]
    self.I42_0__a <= in16[0]
    self.I46_8__a <= in3[7]
    self.I50_0__a <= in10[0]
    self.I54_0__a <= in4[0]
    self.I39_3__a <= in0[2]
    self.I38_5__a <= in1[4]
    self.I37_7__a <= in2[6]
    self.I42_1__a <= in16[1]
    self.I46_1__a <= in3[0]
    self.I50_1__a <= in10[1]
    self.I54_1__a <= in4[1]
    self.I39_4__a <= in0[3]
    self.I38_6__a <= in1[5]
    self.I37_8__a <= in2[7]
    self.I43_0__a <= in17[0]
    self.I46_2__a <= in3[1]
    self.I51_0__a <= in8[0]
    self.I55_0__a <= in6[0]
    self.I37_1__a <= in2[0]
    self.I39_5__a <= in0[4]
    self.I38_7__a <= in1[6]
    self.I43_1__a <= in17[1]
    self.I46_3__a <= in3[2]
    self.I51_1__a <= in8[1]
    self.I55_1__a <= in6[1]
    self.I37_2__a <= in2[1]
    self.I39_6__a <= in0[5]
    self.I38_8__a <= in1[7]
    out19 <= cat(self.I40_1__z, self.I40_0__z)
    out13 <= cat(self.I44_1__z, self.I44_0__z)
    out3 <= cat(
      self.I46_8__z, self.I46_7__z, self.I46_6__z, self.I46_5__z, self.I46_4__z, self.I46_3__z,
      self.I46_2__z, self.I46_1__z
    )
    out15 <= cat(self.I48_1__z, self.I48_0__z)
    out9 <= cat(self.I52_1__z, self.I52_0__z)
    out7 <= cat(self.I56_1__z, self.I56_0__z)
    out1 <= cat(
      self.I38_8__z, self.I38_7__z, self.I38_6__z, self.I38_5__z, self.I38_4__z, self.I38_3__z,
      self.I38_2__z, self.I38_1__z
    )
    out2 <= cat(
      self.I37_8__z, self.I37_7__z, self.I37_6__z, self.I37_5__z, self.I37_4__z, self.I37_3__z,
      self.I37_2__z, self.I37_1__z
    )
    out0 <= cat(
      self.I39_8__z, self.I39_7__z, self.I39_6__z, self.I39_5__z, self.I39_4__z, self.I39_3__z,
      self.I39_2__z, self.I39_1__z
    )
    out18 <= cat(self.I41_1__z, self.I41_0__z)
    out12 <= cat(self.I45_1__z, self.I45_0__z)
    out11 <= cat(self.I49_1__z, self.I49_0__z)
    out5 <= cat(self.I53_1__z, self.I53_0__z)
    out16 <= cat(self.I42_1__z, self.I42_0__z)
    out10 <= cat(self.I50_1__z, self.I50_0__z)
    out4 <= cat(self.I54_1__z, self.I54_0__z)
    out17 <= cat(self.I43_1__z, self.I43_0__z)
    out8 <= cat(self.I51_1__z, self.I51_0__z)
    out6 <= cat(self.I55_1__z, self.I55_0__z)
  end
end
