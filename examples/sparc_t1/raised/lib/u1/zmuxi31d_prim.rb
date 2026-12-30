# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: u1.behV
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

# lib/u1/u1.behV:3965 (fixed configuration)
class Zmuxi31dPrim < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "zmuxi31d_prim"
  end

  output :z
  input :d0
  input :d1
  input :d2
  input :s0
  input :s1
  input :s2

  wire :sel, width: 3

  behavior do
    sel <= cat(s0, s1, s2)
    _z_1 = case_expr((cat(s2, d2, s1, d1, s0, d0) & lit(62, width: 6)), {
      40 => lit(1, width: 1),
      60 => lit(0, width: 1)
    }, default: (cat(s2, d2, s1, d1, s0, d0) == lit(42, width: 6)), width: 1)
    _z_2 = case_expr((cat(s2, d2, s1, d1, s0, d0) & lit(59, width: 6)), {
      34 => lit(1, width: 1),
      51 => lit(0, width: 1)
    }, default: _z_1, width: 1)
    _z_3 = case_expr((cat(s2, d2, s1, d1, s0, d0) & lit(58, width: 6)), {
      32 => lit(1, width: 1),
      48 => lit(0, width: 1)
    }, default: _z_2, width: 1)
    _z_4 = case_expr((cat(s2, d2, s1, d1, s0, d0) & lit(47, width: 6)), {
      10 => lit(1, width: 1),
      15 => lit(0, width: 1)
    }, default: _z_3, width: 1)
    _z_5 = case_expr((cat(s2, d2, s1, d1, s0, d0) & lit(46, width: 6)), {
      8 => lit(1, width: 1),
      12 => lit(0, width: 1)
    }, default: _z_4, width: 1)
    z <= case_expr((cat(s2, d2, s1, d1, s0, d0) & lit(43, width: 6)), {
      2 => lit(1, width: 1),
      3 => lit(0, width: 1)
    }, default: _z_5, width: 1)
  end
end
