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

# lib/m1/m1.behV:445 (fixed configuration)
class ZzeccSctag24bGen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "zzecc_sctag_24b_gen"
  end

  input :din, width: 24
  output :dout, width: 24
  output :parity, width: 6

  wire :p1
  wire :p2
  wire :p4
  wire :p8
  wire :p16
  wire :p30

  behavior do
    _p1_1 = ((((((((din[0] ^ din[1]) ^ din[3]) ^ din[4]) ^ din[6]) ^ din[8]) ^ din[10]) ^ din[11]) ^ din[13])
    p1 <= (((((_p1_1 ^ din[15]) ^ din[17]) ^ din[19]) ^ din[21]) ^ din[23])
    _p2_2 = ((((((((din[0] ^ din[2]) ^ din[3]) ^ din[5]) ^ din[6]) ^ din[9]) ^ din[10]) ^ din[12]) ^ din[13])
    p2 <= ((((_p2_2 ^ din[16]) ^ din[17]) ^ din[20]) ^ din[21])
    _p4_3 = ((((((((din[1] ^ din[2]) ^ din[3]) ^ din[7]) ^ din[8]) ^ din[9]) ^ din[10]) ^ din[14]) ^ din[15])
    p4 <= ((((_p4_3 ^ din[16]) ^ din[17]) ^ din[22]) ^ din[23])
    _p8_4 = ((((((((din[4] ^ din[5]) ^ din[6]) ^ din[7]) ^ din[8]) ^ din[9]) ^ din[10]) ^ din[18]) ^ din[19])
    p8 <= ((((_p8_4 ^ din[20]) ^ din[21]) ^ din[22]) ^ din[23])
    _p16_5 = ((((((((din[11] ^ din[12]) ^ din[13]) ^ din[14]) ^ din[15]) ^ din[16]) ^ din[17]) ^ din[18]) ^ din[19])
    p16 <= ((((_p16_5 ^ din[20]) ^ din[21]) ^ din[22]) ^ din[23])
    _p30_6 = ((((((((din[0] ^ din[1]) ^ din[2]) ^ din[4]) ^ din[5]) ^ din[7]) ^ din[10]) ^ din[11]) ^ din[12])
    p30 <= (((((_p30_6 ^ din[14]) ^ din[17]) ^ din[18]) ^ din[21]) ^ din[23])
    dout <= din
    parity <= cat(p30, p16, p8, p4, p2, p1)
  end
end
