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

# lib/m1/m1.behV:513 (fixed configuration)
class ZzeccSctag30bCor < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "zzecc_sctag_30b_cor"
  end

  input :din, width: 24
  input :parity, width: 5
  output :dout, width: 24
  output :corrected_bit, width: 5

  wire :p1
  wire :p2
  wire :p4
  wire :p8
  wire :p16
  wire :error_bit, width: 24
  wire :error_bit_0_0
  wire :error_bit_1_1
  wire :error_bit_2_2
  wire :error_bit_3_3
  wire :error_bit_4_4
  wire :error_bit_5_5
  wire :error_bit_6_6
  wire :error_bit_7_7
  wire :error_bit_8_8
  wire :error_bit_9_9
  wire :error_bit_10_10
  wire :error_bit_11_11
  wire :error_bit_12_12
  wire :error_bit_13_13
  wire :error_bit_14_14
  wire :error_bit_15_15
  wire :error_bit_16_16
  wire :error_bit_17_17
  wire :error_bit_18_18
  wire :error_bit_19_19
  wire :error_bit_20_20
  wire :error_bit_21_21
  wire :error_bit_22_22
  wire :error_bit_23_23

  behavior do
    _p1_1 = ((((((((parity[0] ^ din[0]) ^ din[1]) ^ din[3]) ^ din[4]) ^ din[6]) ^ din[8]) ^ din[10]) ^ din[11])
    p1 <= ((((((_p1_1 ^ din[13]) ^ din[15]) ^ din[17]) ^ din[19]) ^ din[21]) ^ din[23])
    _p2_2 = ((((((((parity[1] ^ din[0]) ^ din[2]) ^ din[3]) ^ din[5]) ^ din[6]) ^ din[9]) ^ din[10]) ^ din[12])
    p2 <= (((((_p2_2 ^ din[13]) ^ din[16]) ^ din[17]) ^ din[20]) ^ din[21])
    _p4_3 = ((((((((parity[2] ^ din[1]) ^ din[2]) ^ din[3]) ^ din[7]) ^ din[8]) ^ din[9]) ^ din[10]) ^ din[14])
    p4 <= (((((_p4_3 ^ din[15]) ^ din[16]) ^ din[17]) ^ din[22]) ^ din[23])
    _p8_4 = ((((((((parity[3] ^ din[4]) ^ din[5]) ^ din[6]) ^ din[7]) ^ din[8]) ^ din[9]) ^ din[10]) ^ din[18])
    p8 <= (((((_p8_4 ^ din[19]) ^ din[20]) ^ din[21]) ^ din[22]) ^ din[23])
    _p16_5 = ((((((((parity[4] ^ din[11]) ^ din[12]) ^ din[13]) ^ din[14]) ^ din[15]) ^ din[16]) ^ din[17]) ^ din[18])
    p16 <= (((((_p16_5 ^ din[19]) ^ din[20]) ^ din[21]) ^ din[22]) ^ din[23])
    dout <= (din ^ error_bit)
    corrected_bit <= cat(p16, p8, p4, p2, p1)
    error_bit_0_0 <= (((((~p16) & (~p8)) & (~p4)) & p2) & p1)
    error_bit_1_1 <= (((((~p16) & (~p8)) & p4) & (~p2)) & p1)
    error_bit_2_2 <= (((((~p16) & (~p8)) & p4) & p2) & (~p1))
    error_bit_3_3 <= (((((~p16) & (~p8)) & p4) & p2) & p1)
    error_bit_4_4 <= (((((~p16) & p8) & (~p4)) & (~p2)) & p1)
    error_bit_5_5 <= (((((~p16) & p8) & (~p4)) & p2) & (~p1))
    error_bit_6_6 <= (((((~p16) & p8) & (~p4)) & p2) & p1)
    error_bit_7_7 <= (((((~p16) & p8) & p4) & (~p2)) & (~p1))
    error_bit_8_8 <= (((((~p16) & p8) & p4) & (~p2)) & p1)
    error_bit_9_9 <= (((((~p16) & p8) & p4) & p2) & (~p1))
    error_bit_10_10 <= (((((~p16) & p8) & p4) & p2) & p1)
    error_bit_11_11 <= ((((p16 & (~p8)) & (~p4)) & (~p2)) & p1)
    error_bit_12_12 <= ((((p16 & (~p8)) & (~p4)) & p2) & (~p1))
    error_bit_13_13 <= ((((p16 & (~p8)) & (~p4)) & p2) & p1)
    error_bit_14_14 <= ((((p16 & (~p8)) & p4) & (~p2)) & (~p1))
    error_bit_15_15 <= ((((p16 & (~p8)) & p4) & (~p2)) & p1)
    error_bit_16_16 <= ((((p16 & (~p8)) & p4) & p2) & (~p1))
    error_bit_17_17 <= ((((p16 & (~p8)) & p4) & p2) & p1)
    error_bit_18_18 <= ((((p16 & p8) & (~p4)) & (~p2)) & (~p1))
    error_bit_19_19 <= ((((p16 & p8) & (~p4)) & (~p2)) & p1)
    error_bit_20_20 <= ((((p16 & p8) & (~p4)) & p2) & (~p1))
    error_bit_21_21 <= ((((p16 & p8) & (~p4)) & p2) & p1)
    error_bit_22_22 <= ((((p16 & p8) & p4) & (~p2)) & (~p1))
    error_bit_23_23 <= ((((p16 & p8) & p4) & (~p2)) & p1)
    error_bit <= cat(
      error_bit_23_23, error_bit_22_22, error_bit_21_21, error_bit_20_20, error_bit_19_19,
      error_bit_18_18, error_bit_17_17, error_bit_16_16, error_bit_15_15, error_bit_14_14,
      error_bit_13_13, error_bit_12_12, error_bit_11_11, error_bit_10_10, error_bit_9_9,
      error_bit_8_8, error_bit_7_7, error_bit_6_6, error_bit_5_5, error_bit_4_4, error_bit_3_3,
      error_bit_2_2, error_bit_1_1, error_bit_0_0
    )
  end
end
