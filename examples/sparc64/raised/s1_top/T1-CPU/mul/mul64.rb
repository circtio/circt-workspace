# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: mul64.v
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

# T1-CPU/mul/mul64.v:57 (fixed configuration)
class Mul64 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "mul64"
  end

  input :rs1_l, width: 64
  input :rs2, width: 64
  input :valid
  input :areg, width: 97
  input :accreg, width: 7
  input :x2
  output :out, width: 136
  input :rclk
  input :si
  output :so
  input :se
  input :mul_rst_l
  input :mul_step

  wire :myout, width: 136
  wire :myout_a1, width: 136
  wire :myout_a2, width: 136
  wire :myout_a3, width: 136
  wire :rs1_ff, width: 64
  wire :rs2_ff, width: 65
  wire :par1, width: 64
  wire :par2, width: 64
  wire :par3, width: 65
  wire :par4, width: 65
  wire :state, width: 6

  sequential clock: :rclk do
    state <= cat(valid, state[5..1])
  end

  sequential clock: :rclk do
    rs1_ff <= mux(mul_step, mux(valid, (~rs1_l), cat(lit(0, width: 32), rs1_ff[63..32])), rs1_ff)
    rs2_ff <= mux(mul_step, mux(valid, mux(x2, cat(rs2, lit(0, width: 1)), cat(lit(0, width: 1), rs2)), rs2_ff), rs2_ff)
    par1 <= mux(mul_step, (rs1_ff[31..0].resize(64) * rs2_ff[31..0].resize(64)).resize(64), par1)
    par3 <= mux(mul_step, (rs1_ff[31..0].resize(65) * rs2_ff[64..32].resize(65)).resize(65), par3)
    _myout_a1_1 = ((cat(lit(0, width: 32), myout_a1[135..32]) & state[3].replicate(136)) + par1.resize(136)).resize(136)
    _myout_a1_2 = ((_myout_a1_1 + cat(par3, lit(0, width: 32)).resize(136)).resize(136) + areg.resize(136)).resize(136)
    myout_a1 <= mux(mul_step, _myout_a1_2, myout_a1)
    myout <= mux(mul_step, cat((myout_a1[103..97] + accreg).resize(7), myout_a1[96..0], myout[63..32]), myout)
  end

  behavior do
    out <= myout
    so <= lit(0, width: 1)
  end
end
