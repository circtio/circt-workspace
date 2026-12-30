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

# lib/u1/u1.behV:3432 (fixed configuration)
class BwU1Soffasr2x < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_u1_soffasr_2x"
  end

  output :q
  output :so
  input :ck
  input :d
  input :r_l
  input :s_l
  input :se
  input :sd

  instance :i0, ZsoffasrPrim
  port [:i0, :q] => :q
  port [:i0, :so] => :so
  port :ck => [:i0, :ck]
  port :d => [:i0, :d]
  port :r_l => [:i0, :r_l]
  port :s_l => [:i0, :s_l]
  port :se => [:i0, :se]
  port :sd => [:i0, :sd]
end
