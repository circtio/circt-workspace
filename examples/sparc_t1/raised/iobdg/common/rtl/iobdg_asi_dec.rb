# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_asi_dec.v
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

# design/sys/iop/iobdg/common/rtl/iobdg_asi_dec.v:41 (fixed configuration)
class IobdgAsiDec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_asi_dec"
  end

  output :asi_ctrl, width: 32
  output :asi_addr, width: 32
  input :ucb_packet, width: 128

  wire :ucb_packet_addr, width: 40

  behavior do
    ucb_packet_addr <= ucb_packet[54..15]
    asi_ctrl <= case_expr(ucb_packet_addr[39..28], {
      0x9e5 => cat(lit(32, width: 30), ucb_packet_addr[24..23]),
      0x9e4 => cat(lit(16, width: 30), ucb_packet_addr[24..23]),
      0x9e1 => cat(lit(8, width: 30), ucb_packet_addr[24..23]),
      0x9e2 => cat(lit(4, width: 30), ucb_packet_addr[24..23]),
      0x9e3 => cat(lit(2, width: 30), ucb_packet_addr[24..23]),
      0x9e0 => cat(lit(1, width: 30), ucb_packet_addr[24..23])
    }, default: lit(0, width: 32), width: 32)
    asi_addr <= cat(lit(0, width: 9), ucb_packet_addr[22..0])
  end
end
