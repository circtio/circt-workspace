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

# lib/m1/m1.behV:707 (fixed configuration)
class ZzeccSctagPgen32b < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "zzecc_sctag_pgen_32b"
  end

  output :dout, width: 32
  output :parity, width: 7
  input :din, width: 32

  wire :parity_0_0
  wire :parity_1_1
  wire :parity_2_2
  wire :parity_3_3
  wire :parity_4_4
  wire :parity_5_5
  wire :parity_6_6

  behavior do
    dout <= din
    _parity_0_0_1 = (((((din[0] ^ din[1]) ^ (din[3] ^ din[4])) ^ (din[6] ^ din[8])) ^ (din[10] ^ din[11])) ^ (din[13] ^ din[15]))
    parity_0_0 <= ((((_parity_0_0_1 ^ (din[17] ^ din[19])) ^ (din[21] ^ din[23])) ^ (din[25] ^ din[26])) ^ (din[28] ^ din[30]))
    _parity_1_1_2 = (((((din[0] ^ din[2]) ^ (din[3] ^ din[5])) ^ (din[6] ^ din[9])) ^ (din[10] ^ din[12])) ^ (din[13] ^ din[16]))
    parity_1_1 <= ((((_parity_1_1_2 ^ (din[17] ^ din[20])) ^ (din[21] ^ din[24])) ^ (din[25] ^ din[27])) ^ (din[28] ^ din[31]))
    _parity_2_2_3 = (((((din[1] ^ din[2]) ^ (din[3] ^ din[7])) ^ (din[8] ^ din[9])) ^ (din[10] ^ din[14])) ^ (din[15] ^ din[16]))
    parity_2_2 <= ((((_parity_2_2_3 ^ (din[17] ^ din[22])) ^ (din[23] ^ din[24])) ^ (din[25] ^ din[29])) ^ (din[30] ^ din[31]))
    _parity_3_3_4 = (((((din[4] ^ din[5]) ^ (din[6] ^ din[7])) ^ (din[8] ^ din[9])) ^ (din[10] ^ din[18])) ^ (din[19] ^ din[20]))
    parity_3_3 <= (((_parity_3_3_4 ^ (din[21] ^ din[22])) ^ (din[23] ^ din[24])) ^ din[25])
    _parity_4_4_5 = (((((din[11] ^ din[12]) ^ (din[13] ^ din[14])) ^ (din[15] ^ din[16])) ^ (din[17] ^ din[18])) ^ (din[19] ^ din[20]))
    parity_4_4 <= (((_parity_4_4_5 ^ (din[21] ^ din[22])) ^ (din[23] ^ din[24])) ^ din[25])
    parity_5_5 <= (((din[26] ^ din[27]) ^ (din[28] ^ din[29])) ^ (din[30] ^ din[31]))
    _parity_6_6_6 = ((((((((din[0] ^ din[1]) ^ din[2]) ^ din[4]) ^ din[5]) ^ din[7]) ^ din[10]) ^ din[11]) ^ din[12])
    _parity_6_6_7 = (((((((_parity_6_6_6 ^ din[14]) ^ din[17]) ^ din[18]) ^ din[21]) ^ din[23]) ^ din[24]) ^ din[26])
    parity_6_6 <= ((_parity_6_6_7 ^ din[27]) ^ din[29])
    parity <= cat(parity_6_6, parity_5_5, parity_4_4, parity_3_3, parity_2_2, parity_1_1, parity_0_0)
  end
end
