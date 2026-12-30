# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_tagl_dp.v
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

# design/sys/iop/sctag/rtl/sctag_tagl_dp.v:29 (fixed configuration)
class SctagTaglDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_tagl_dp"
  end

  output :so
  output :parity_c2, width: 6
  output :tag_triad0_c3, width: 28
  output :tag_triad1_c3, width: 28
  input :way0_tag_c2, width: 28
  input :way1_tag_c2, width: 28
  input :way2_tag_c2, width: 28
  input :way3_tag_c2, width: 28
  input :way4_tag_c2, width: 28
  input :way5_tag_c2, width: 28
  input :rclk
  input :si
  input :se
  input :triad0_muxsel_c3, width: 3
  input :triad1_muxsel_c3, width: 3

  wire :way0_tag_c3, width: 28
  wire :way1_tag_c3, width: 28
  wire :way2_tag_c3, width: 28
  wire :way3_tag_c3, width: 28
  wire :way4_tag_c3, width: 28
  wire :way5_tag_c3, width: 28
  wire :p0_way0_z
  wire :p0_way0_d, width: 32
  wire :ff_tag_way0_c3_q, width: 28
  wire :ff_tag_way0_c3_si, width: 28
  wire :p0_way1_z
  wire :p0_way1_d, width: 32
  wire :ff_tag_way1_c3_q, width: 28
  wire :ff_tag_way1_c3_si, width: 28
  wire :p0_way2_z
  wire :p0_way2_d, width: 32
  wire :ff_tag_way2_c3_q, width: 28
  wire :ff_tag_way2_c3_si, width: 28
  wire :mux_tag_triad0_dout, width: 28
  wire :mux_tag_triad0_sel0
  wire :mux_tag_triad0_sel1
  wire :mux_tag_triad0_sel2
  wire :mux_tag_triad1_dout, width: 28
  wire :mux_tag_triad1_sel0
  wire :mux_tag_triad1_sel1
  wire :mux_tag_triad1_sel2
  wire :p0_way3_z
  wire :p0_way3_d, width: 32
  wire :ff_tag_way3_c3_q, width: 28
  wire :ff_tag_way3_c3_si, width: 28
  wire :p0_way4_z
  wire :p0_way4_d, width: 32
  wire :ff_tag_way4_c3_q, width: 28
  wire :ff_tag_way4_c3_si, width: 28
  wire :p0_way5_z
  wire :p0_way5_d, width: 32
  wire :ff_tag_way5_c3_q, width: 28
  wire :ff_tag_way5_c3_si, width: 28

  instance :p0_way0, Zzpar32
  port [:p0_way0, :z] => :p0_way0_z
  port :p0_way0_d => [:p0_way0, :d]

  instance :ff_tag_way0_c3, DffS89, SIZE: 28
  port :way0_tag_c2 => [:ff_tag_way0_c3, :din]
  port :rclk => [:ff_tag_way0_c3, :clk]
  port [:ff_tag_way0_c3, :q] => :ff_tag_way0_c3_q
  port :se => [:ff_tag_way0_c3, :se]
  port :ff_tag_way0_c3_si => [:ff_tag_way0_c3, :si]

  instance :p0_way1, Zzpar32
  port [:p0_way1, :z] => :p0_way1_z
  port :p0_way1_d => [:p0_way1, :d]

  instance :ff_tag_way1_c3, DffS89, SIZE: 28
  port :way1_tag_c2 => [:ff_tag_way1_c3, :din]
  port :rclk => [:ff_tag_way1_c3, :clk]
  port [:ff_tag_way1_c3, :q] => :ff_tag_way1_c3_q
  port :se => [:ff_tag_way1_c3, :se]
  port :ff_tag_way1_c3_si => [:ff_tag_way1_c3, :si]

  instance :p0_way2, Zzpar32
  port [:p0_way2, :z] => :p0_way2_z
  port :p0_way2_d => [:p0_way2, :d]

  instance :ff_tag_way2_c3, DffS89, SIZE: 28
  port :way2_tag_c2 => [:ff_tag_way2_c3, :din]
  port :rclk => [:ff_tag_way2_c3, :clk]
  port [:ff_tag_way2_c3, :q] => :ff_tag_way2_c3_q
  port :se => [:ff_tag_way2_c3, :se]
  port :ff_tag_way2_c3_si => [:ff_tag_way2_c3, :si]

  instance :mux_tag_triad0, Mux3ds, SIZE: 28
  port [:mux_tag_triad0, :dout] => :mux_tag_triad0_dout
  port :way0_tag_c3 => [:mux_tag_triad0, :in0]
  port :way1_tag_c3 => [:mux_tag_triad0, :in1]
  port :way2_tag_c3 => [:mux_tag_triad0, :in2]
  port :mux_tag_triad0_sel0 => [:mux_tag_triad0, :sel0]
  port :mux_tag_triad0_sel1 => [:mux_tag_triad0, :sel1]
  port :mux_tag_triad0_sel2 => [:mux_tag_triad0, :sel2]

  instance :mux_tag_triad1, Mux3ds, SIZE: 28
  port [:mux_tag_triad1, :dout] => :mux_tag_triad1_dout
  port :way3_tag_c3 => [:mux_tag_triad1, :in0]
  port :way4_tag_c3 => [:mux_tag_triad1, :in1]
  port :way5_tag_c3 => [:mux_tag_triad1, :in2]
  port :mux_tag_triad1_sel0 => [:mux_tag_triad1, :sel0]
  port :mux_tag_triad1_sel1 => [:mux_tag_triad1, :sel1]
  port :mux_tag_triad1_sel2 => [:mux_tag_triad1, :sel2]

  instance :p0_way3, Zzpar32
  port [:p0_way3, :z] => :p0_way3_z
  port :p0_way3_d => [:p0_way3, :d]

  instance :ff_tag_way3_c3, DffS89, SIZE: 28
  port :way3_tag_c2 => [:ff_tag_way3_c3, :din]
  port :rclk => [:ff_tag_way3_c3, :clk]
  port [:ff_tag_way3_c3, :q] => :ff_tag_way3_c3_q
  port :se => [:ff_tag_way3_c3, :se]
  port :ff_tag_way3_c3_si => [:ff_tag_way3_c3, :si]

  instance :p0_way4, Zzpar32
  port [:p0_way4, :z] => :p0_way4_z
  port :p0_way4_d => [:p0_way4, :d]

  instance :ff_tag_way4_c3, DffS89, SIZE: 28
  port :way4_tag_c2 => [:ff_tag_way4_c3, :din]
  port :rclk => [:ff_tag_way4_c3, :clk]
  port [:ff_tag_way4_c3, :q] => :ff_tag_way4_c3_q
  port :se => [:ff_tag_way4_c3, :se]
  port :ff_tag_way4_c3_si => [:ff_tag_way4_c3, :si]

  instance :p0_way5, Zzpar32
  port [:p0_way5, :z] => :p0_way5_z
  port :p0_way5_d => [:p0_way5, :d]

  instance :ff_tag_way5_c3, DffS89, SIZE: 28
  port :way5_tag_c2 => [:ff_tag_way5_c3, :din]
  port :rclk => [:ff_tag_way5_c3, :clk]
  port [:ff_tag_way5_c3, :q] => :ff_tag_way5_c3_q
  port :se => [:ff_tag_way5_c3, :se]
  port :ff_tag_way5_c3_si => [:ff_tag_way5_c3, :si]

  behavior do
    p0_way0_d <= cat(lit(0, width: 4), way0_tag_c2)
    way0_tag_c3 <= ff_tag_way0_c3_q
    ff_tag_way0_c3_si <= lit(0, width: 28)
    p0_way1_d <= cat(lit(0, width: 4), way1_tag_c2)
    way1_tag_c3 <= ff_tag_way1_c3_q
    ff_tag_way1_c3_si <= lit(0, width: 28)
    p0_way2_d <= cat(lit(0, width: 4), way2_tag_c2)
    way2_tag_c3 <= ff_tag_way2_c3_q
    ff_tag_way2_c3_si <= lit(0, width: 28)
    tag_triad0_c3 <= mux_tag_triad0_dout
    mux_tag_triad0_sel0 <= triad0_muxsel_c3[0]
    mux_tag_triad0_sel1 <= triad0_muxsel_c3[1]
    mux_tag_triad0_sel2 <= triad0_muxsel_c3[2]
    tag_triad1_c3 <= mux_tag_triad1_dout
    mux_tag_triad1_sel0 <= triad1_muxsel_c3[0]
    mux_tag_triad1_sel1 <= triad1_muxsel_c3[1]
    mux_tag_triad1_sel2 <= triad1_muxsel_c3[2]
    p0_way3_d <= cat(lit(0, width: 4), way3_tag_c2)
    way3_tag_c3 <= ff_tag_way3_c3_q
    ff_tag_way3_c3_si <= lit(0, width: 28)
    p0_way4_d <= cat(lit(0, width: 4), way4_tag_c2)
    way4_tag_c3 <= ff_tag_way4_c3_q
    ff_tag_way4_c3_si <= lit(0, width: 28)
    p0_way5_d <= cat(lit(0, width: 4), way5_tag_c2)
    way5_tag_c3 <= ff_tag_way5_c3_q
    ff_tag_way5_c3_si <= lit(0, width: 28)
    parity_c2 <= cat(p0_way5_z, p0_way4_z, p0_way3_z, p0_way2_z, p0_way1_z, p0_way0_z)
    so <= lit(0, width: 1)
  end
end
