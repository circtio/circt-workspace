# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_bottom_rptr2.v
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

# design/sys/iop/cmp/rtl/ctu_bottom_rptr2.v:21 (fixed configuration)
class CtuBottomRptr2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_bottom_rptr2"
  end

  output :l2_dbgbus_out, width: 40
  output :enable_01
  output :so
  input :dbgbus_b0, width: 41
  input :dbgbus_b1, width: 41
  input :rclk
  input :si
  input :se

  wire :l2_dbgbus_out_prev, width: 40
  wire :enable_01_prev
  wire :int_scanout
  wire :mux_dbgmuxb01_row0_dout, width: 20
  wire :mux_dbgmuxb01_row0_in0, width: 20
  wire :mux_dbgmuxb01_row0_in1, width: 20
  wire :mux_dbgmuxb01_row0_sel0
  wire :mux_dbgmuxb01_row0_sel1
  wire :ff_dbgmuxb01_row0_din, width: 20
  wire :ff_dbgmuxb01_row0_q, width: 20
  wire :ff_dbgmuxb01_row0_se
  wire :ff_dbgmuxb01_row0_si, width: 20
  wire :mux_dbgmuxb01_row1_dout, width: 20
  wire :mux_dbgmuxb01_row1_in0, width: 20
  wire :mux_dbgmuxb01_row1_in1, width: 20
  wire :mux_dbgmuxb01_row1_sel0
  wire :mux_dbgmuxb01_row1_sel1
  wire :ff_dbgmuxb01_row1_din, width: 20
  wire :ff_dbgmuxb01_row1_q, width: 20
  wire :ff_dbgmuxb01_row1_se
  wire :ff_dbgmuxb01_row1_si, width: 20
  wire :ff_valid_se
  wire :ff_valid_si

  instance :so_lockup, BwU1Scanlg2x
  port [:so_lockup, :so] => :so
  port :int_scanout => [:so_lockup, :sd]
  port :rclk => [:so_lockup, :ck]
  port :se => [:so_lockup, :se]

  instance :mux_dbgmuxb01_row0, Mux2ds, SIZE: 20
  port [:mux_dbgmuxb01_row0, :dout] => :mux_dbgmuxb01_row0_dout
  port :mux_dbgmuxb01_row0_in0 => [:mux_dbgmuxb01_row0, :in0]
  port :mux_dbgmuxb01_row0_in1 => [:mux_dbgmuxb01_row0, :in1]
  port :mux_dbgmuxb01_row0_sel0 => [:mux_dbgmuxb01_row0, :sel0]
  port :mux_dbgmuxb01_row0_sel1 => [:mux_dbgmuxb01_row0, :sel1]

  instance :ff_dbgmuxb01_row0, DffS, SIZE: 20
  port :ff_dbgmuxb01_row0_din => [:ff_dbgmuxb01_row0, :din]
  port :rclk => [:ff_dbgmuxb01_row0, :clk]
  port [:ff_dbgmuxb01_row0, :q] => :ff_dbgmuxb01_row0_q
  port :ff_dbgmuxb01_row0_se => [:ff_dbgmuxb01_row0, :se]
  port :ff_dbgmuxb01_row0_si => [:ff_dbgmuxb01_row0, :si]

  instance :mux_dbgmuxb01_row1, Mux2ds, SIZE: 20
  port [:mux_dbgmuxb01_row1, :dout] => :mux_dbgmuxb01_row1_dout
  port :mux_dbgmuxb01_row1_in0 => [:mux_dbgmuxb01_row1, :in0]
  port :mux_dbgmuxb01_row1_in1 => [:mux_dbgmuxb01_row1, :in1]
  port :mux_dbgmuxb01_row1_sel0 => [:mux_dbgmuxb01_row1, :sel0]
  port :mux_dbgmuxb01_row1_sel1 => [:mux_dbgmuxb01_row1, :sel1]

  instance :ff_dbgmuxb01_row1, DffS, SIZE: 20
  port :ff_dbgmuxb01_row1_din => [:ff_dbgmuxb01_row1, :din]
  port :rclk => [:ff_dbgmuxb01_row1, :clk]
  port [:ff_dbgmuxb01_row1, :q] => :ff_dbgmuxb01_row1_q
  port :ff_dbgmuxb01_row1_se => [:ff_dbgmuxb01_row1, :se]
  port :ff_dbgmuxb01_row1_si => [:ff_dbgmuxb01_row1, :si]

  instance :ff_valid, DffS0, SIZE: 1
  port :enable_01_prev => [:ff_valid, :din]
  port :rclk => [:ff_valid, :clk]
  port [:ff_valid, :q] => :enable_01
  port :ff_valid_se => [:ff_valid, :se]
  port :ff_valid_si => [:ff_valid, :si]

  behavior do
    enable_01_prev <= (dbgbus_b0[40] | dbgbus_b1[40])
    mux_dbgmuxb01_row0_in0 <= dbgbus_b0[19..0]
    mux_dbgmuxb01_row0_in1 <= dbgbus_b1[19..0]
    mux_dbgmuxb01_row0_sel0 <= dbgbus_b0[40]
    mux_dbgmuxb01_row0_sel1 <= (~dbgbus_b0[40])
    ff_dbgmuxb01_row0_din <= mux_dbgmuxb01_row0_dout
    ff_dbgmuxb01_row0_se <= lit(0, width: 1)
    ff_dbgmuxb01_row0_si <= lit(0, width: 20)
    mux_dbgmuxb01_row1_in0 <= dbgbus_b0[39..20]
    mux_dbgmuxb01_row1_in1 <= dbgbus_b1[39..20]
    mux_dbgmuxb01_row1_sel0 <= dbgbus_b0[40]
    mux_dbgmuxb01_row1_sel1 <= (~dbgbus_b0[40])
    ff_dbgmuxb01_row1_din <= mux_dbgmuxb01_row1_dout
    ff_dbgmuxb01_row1_se <= lit(0, width: 1)
    ff_dbgmuxb01_row1_si <= lit(0, width: 20)
    ff_valid_se <= lit(0, width: 1)
    ff_valid_si <= lit(0, width: 1)
    l2_dbgbus_out_prev <= cat(mux_dbgmuxb01_row1_dout, mux_dbgmuxb01_row0_dout)
    l2_dbgbus_out <= cat(ff_dbgmuxb01_row1_q, ff_dbgmuxb01_row0_q)
    int_scanout <= lit(0, width: 1)
  end
end
