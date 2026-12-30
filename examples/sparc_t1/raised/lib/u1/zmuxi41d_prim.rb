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

# lib/u1/u1.behV:4000 (fixed configuration)
class Zmuxi41dPrim < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "zmuxi41d_prim"
  end

  output :z
  input :d0
  input :d1
  input :d2
  input :d3
  input :s0
  input :s1
  input :s2
  input :s3

  wire :sel, width: 4

  behavior do
    sel <= cat(s0, s1, s2, s3)
    _z_1 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(254, width: 8)), {
      168 => lit(1, width: 1),
      252 => lit(0, width: 1)
    }, default: (cat(s3, d3, s2, d2, s1, d1, s0, d0) == lit(170, width: 8)), width: 1)
    _z_2 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(251, width: 8)), {
      162 => lit(1, width: 1),
      243 => lit(0, width: 1)
    }, default: _z_1, width: 1)
    _z_3 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(250, width: 8)), {
      160 => lit(1, width: 1),
      240 => lit(0, width: 1)
    }, default: _z_2, width: 1)
    _z_4 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(239, width: 8)), {
      138 => lit(1, width: 1),
      207 => lit(0, width: 1)
    }, default: _z_3, width: 1)
    _z_5 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(238, width: 8)), {
      136 => lit(1, width: 1),
      204 => lit(0, width: 1)
    }, default: _z_4, width: 1)
    _z_6 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(235, width: 8)), {
      130 => lit(1, width: 1),
      195 => lit(0, width: 1)
    }, default: _z_5, width: 1)
    _z_7 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(234, width: 8)), {
      128 => lit(1, width: 1),
      192 => lit(0, width: 1)
    }, default: _z_6, width: 1)
    _z_8 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(191, width: 8)), {
      42 => lit(1, width: 1),
      63 => lit(0, width: 1)
    }, default: _z_7, width: 1)
    _z_9 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(190, width: 8)), {
      40 => lit(1, width: 1),
      60 => lit(0, width: 1)
    }, default: _z_8, width: 1)
    _z_10 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(187, width: 8)), {
      34 => lit(1, width: 1),
      51 => lit(0, width: 1)
    }, default: _z_9, width: 1)
    _z_11 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(186, width: 8)), {
      32 => lit(1, width: 1),
      48 => lit(0, width: 1)
    }, default: _z_10, width: 1)
    _z_12 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(175, width: 8)), {
      10 => lit(1, width: 1),
      15 => lit(0, width: 1)
    }, default: _z_11, width: 1)
    _z_13 = case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(174, width: 8)), {
      8 => lit(1, width: 1),
      12 => lit(0, width: 1)
    }, default: _z_12, width: 1)
    z <= case_expr((cat(s3, d3, s2, d2, s1, d1, s0, d0) & lit(171, width: 8)), {
      2 => lit(1, width: 1),
      3 => lit(0, width: 1)
    }, default: _z_13, width: 1)
  end
end
