# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_gl_fdbk.v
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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gl_fdbk.v:160 (fixed configuration)
class BwClkGlFdbk < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gl_fdbk"
  end

  input :phase_10ps
  input :clk_fdbk_in
  output :clk_fdbk_out

  wire :clk12
  wire :gclk

  instance :i0, BwClkGlFdbkHz
  port [:i0, :c12] => :clk12
  port :clk_fdbk_in => [:i0, :c16]

  instance :i1, BwClkGlFdbkVrt
  port :clk12 => [:i1, :c12]
  port [:i1, :gclk] => :gclk

  instance :i2, BwClkGlFdbkClstr
  port :phase_10ps => [:i2, :phase_10ps]
  port [:i2, :rclk] => :clk_fdbk_out
  port :gclk => [:i2, :gclk]
end
