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

# lib/u1/u1.behV:3021 (fixed configuration)
class BwU1Muxi41d4x < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_u1_muxi41d_4x"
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

  instance :i0, Zmuxi41dPrim
  port [:i0, :z] => :z
  port :d0 => [:i0, :d0]
  port :d1 => [:i0, :d1]
  port :d2 => [:i0, :d2]
  port :d3 => [:i0, :d3]
  port :s0 => [:i0, :s0]
  port :s1 => [:i0, :s1]
  port :s2 => [:i0, :s2]
  port :s3 => [:i0, :s3]
end
