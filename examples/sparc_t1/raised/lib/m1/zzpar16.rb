# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: m1.behV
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

# lib/m1/m1.behV:846 (fixed configuration)
class Zzpar16 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "zzpar16"
  end

  output :z
  input :d, width: 16

  behavior do
    _z_1 = (((((((((((d[0] ^ d[1]) ^ d[2]) ^ d[3]) ^ d[4]) ^ d[5]) ^ d[6]) ^ d[7]) ^ d[8]) ^ d[9]) ^ d[10]) ^ d[11])
    z <= ((((_z_1 ^ d[12]) ^ d[13]) ^ d[14]) ^ d[15])
  end
end
