# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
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

# T1-common/m1/m1.V:612 (fixed configuration)
class ZzeccSctagEcc39 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "zzecc_sctag_ecc39"
  end

  output :dout, width: 32
  output :cflag, width: 6
  output :pflag
  input :parity, width: 7
  input :din, width: 32

  wire :c0
  wire :c1
  wire :c2
  wire :c3
  wire :c4
  wire :c5
  wire :err_bit_pos, width: 32
  wire :err_bit_pos_0_0
  wire :err_bit_pos_1_1
  wire :err_bit_pos_2_2
  wire :err_bit_pos_3_3
  wire :err_bit_pos_4_4
  wire :err_bit_pos_5_5
  wire :err_bit_pos_6_6
  wire :err_bit_pos_7_7
  wire :err_bit_pos_8_8
  wire :err_bit_pos_9_9
  wire :err_bit_pos_10_10
  wire :err_bit_pos_11_11
  wire :err_bit_pos_12_12
  wire :err_bit_pos_13_13
  wire :err_bit_pos_14_14
  wire :err_bit_pos_15_15
  wire :err_bit_pos_16_16
  wire :err_bit_pos_17_17
  wire :err_bit_pos_18_18
  wire :err_bit_pos_19_19
  wire :err_bit_pos_20_20
  wire :err_bit_pos_21_21
  wire :err_bit_pos_22_22
  wire :err_bit_pos_23_23
  wire :err_bit_pos_24_24
  wire :err_bit_pos_25_25
  wire :err_bit_pos_26_26
  wire :err_bit_pos_27_27
  wire :err_bit_pos_28_28
  wire :err_bit_pos_29_29
  wire :err_bit_pos_30_30
  wire :err_bit_pos_31_31

  behavior do
    _c0_1 = ((((parity[0] ^ (din[0] ^ din[1])) ^ (din[3] ^ din[4])) ^ (din[6] ^ din[8])) ^ (din[10] ^ din[11]))
    _c0_2 = ((((_c0_1 ^ (din[13] ^ din[15])) ^ (din[17] ^ din[19])) ^ (din[21] ^ din[23])) ^ (din[25] ^ din[26]))
    c0 <= (_c0_2 ^ (din[28] ^ din[30]))
    _c1_3 = ((((parity[1] ^ (din[0] ^ din[2])) ^ (din[3] ^ din[5])) ^ (din[6] ^ din[9])) ^ (din[10] ^ din[12]))
    _c1_4 = ((((_c1_3 ^ (din[13] ^ din[16])) ^ (din[17] ^ din[20])) ^ (din[21] ^ din[24])) ^ (din[25] ^ din[27]))
    c1 <= (_c1_4 ^ (din[28] ^ din[31]))
    _c2_5 = ((((parity[2] ^ (din[1] ^ din[2])) ^ (din[3] ^ din[7])) ^ (din[8] ^ din[9])) ^ (din[10] ^ din[14]))
    _c2_6 = ((((_c2_5 ^ (din[15] ^ din[16])) ^ (din[17] ^ din[22])) ^ (din[23] ^ din[24])) ^ (din[25] ^ din[29]))
    c2 <= (_c2_6 ^ (din[30] ^ din[31]))
    _c3_7 = ((((parity[3] ^ (din[4] ^ din[5])) ^ (din[6] ^ din[7])) ^ (din[8] ^ din[9])) ^ (din[10] ^ din[18]))
    c3 <= ((((_c3_7 ^ (din[19] ^ din[20])) ^ (din[21] ^ din[22])) ^ (din[23] ^ din[24])) ^ din[25])
    _c4_8 = ((((parity[4] ^ (din[11] ^ din[12])) ^ (din[13] ^ din[14])) ^ (din[15] ^ din[16])) ^ (din[17] ^ din[18]))
    c4 <= ((((_c4_8 ^ (din[19] ^ din[20])) ^ (din[21] ^ din[22])) ^ (din[23] ^ din[24])) ^ din[25])
    c5 <= (((parity[5] ^ (din[26] ^ din[27])) ^ (din[28] ^ din[29])) ^ (din[30] ^ din[31]))
    _pflag_9 = (((parity[1] ^ parity[2]) ^ (parity[3] ^ parity[4])) ^ ((parity[5] ^ parity[6]) ^ (din[2] ^ din[5])))
    _pflag_10 = (_pflag_9 ^ (((din[7] ^ din[9]) ^ (din[12] ^ din[14])) ^ ((din[16] ^ din[18]) ^ (din[20] ^ din[22]))))
    pflag <= (c0 ^ (_pflag_10 ^ ((din[24] ^ din[27]) ^ (din[29] ^ din[31]))))
    cflag <= cat(c5, c4, c3, c2, c1, c0)
    dout <= (din ^ err_bit_pos)
    err_bit_pos_0_0 <= (((((c0 & c1) & (~c2)) & (~c3)) & (~c4)) & (~c5))
    err_bit_pos_1_1 <= (((((c0 & (~c1)) & c2) & (~c3)) & (~c4)) & (~c5))
    err_bit_pos_2_2 <= ((((((~c0) & c1) & c2) & (~c3)) & (~c4)) & (~c5))
    err_bit_pos_3_3 <= (((((c0 & c1) & c2) & (~c3)) & (~c4)) & (~c5))
    err_bit_pos_4_4 <= (((((c0 & (~c1)) & (~c2)) & c3) & (~c4)) & (~c5))
    err_bit_pos_5_5 <= ((((((~c0) & c1) & (~c2)) & c3) & (~c4)) & (~c5))
    err_bit_pos_6_6 <= (((((c0 & c1) & (~c2)) & c3) & (~c4)) & (~c5))
    err_bit_pos_7_7 <= ((((((~c0) & (~c1)) & c2) & c3) & (~c4)) & (~c5))
    err_bit_pos_8_8 <= (((((c0 & (~c1)) & c2) & c3) & (~c4)) & (~c5))
    err_bit_pos_9_9 <= ((((((~c0) & c1) & c2) & c3) & (~c4)) & (~c5))
    err_bit_pos_10_10 <= (((((c0 & c1) & c2) & c3) & (~c4)) & (~c5))
    err_bit_pos_11_11 <= (((((c0 & (~c1)) & (~c2)) & (~c3)) & c4) & (~c5))
    err_bit_pos_12_12 <= ((((((~c0) & c1) & (~c2)) & (~c3)) & c4) & (~c5))
    err_bit_pos_13_13 <= (((((c0 & c1) & (~c2)) & (~c3)) & c4) & (~c5))
    err_bit_pos_14_14 <= ((((((~c0) & (~c1)) & c2) & (~c3)) & c4) & (~c5))
    err_bit_pos_15_15 <= (((((c0 & (~c1)) & c2) & (~c3)) & c4) & (~c5))
    err_bit_pos_16_16 <= ((((((~c0) & c1) & c2) & (~c3)) & c4) & (~c5))
    err_bit_pos_17_17 <= (((((c0 & c1) & c2) & (~c3)) & c4) & (~c5))
    err_bit_pos_18_18 <= ((((((~c0) & (~c1)) & (~c2)) & c3) & c4) & (~c5))
    err_bit_pos_19_19 <= (((((c0 & (~c1)) & (~c2)) & c3) & c4) & (~c5))
    err_bit_pos_20_20 <= ((((((~c0) & c1) & (~c2)) & c3) & c4) & (~c5))
    err_bit_pos_21_21 <= (((((c0 & c1) & (~c2)) & c3) & c4) & (~c5))
    err_bit_pos_22_22 <= ((((((~c0) & (~c1)) & c2) & c3) & c4) & (~c5))
    err_bit_pos_23_23 <= (((((c0 & (~c1)) & c2) & c3) & c4) & (~c5))
    err_bit_pos_24_24 <= ((((((~c0) & c1) & c2) & c3) & c4) & (~c5))
    err_bit_pos_25_25 <= (((((c0 & c1) & c2) & c3) & c4) & (~c5))
    err_bit_pos_26_26 <= (((((c0 & (~c1)) & (~c2)) & (~c3)) & (~c4)) & c5)
    err_bit_pos_27_27 <= ((((((~c0) & c1) & (~c2)) & (~c3)) & (~c4)) & c5)
    err_bit_pos_28_28 <= (((((c0 & c1) & (~c2)) & (~c3)) & (~c4)) & c5)
    err_bit_pos_29_29 <= ((((((~c0) & (~c1)) & c2) & (~c3)) & (~c4)) & c5)
    err_bit_pos_30_30 <= (((((c0 & (~c1)) & c2) & (~c3)) & (~c4)) & c5)
    err_bit_pos_31_31 <= ((((((~c0) & c1) & c2) & (~c3)) & (~c4)) & c5)
    err_bit_pos <= cat(
      err_bit_pos_31_31, err_bit_pos_30_30, err_bit_pos_29_29, err_bit_pos_28_28, err_bit_pos_27_27,
      err_bit_pos_26_26, err_bit_pos_25_25, err_bit_pos_24_24, err_bit_pos_23_23, err_bit_pos_22_22,
      err_bit_pos_21_21, err_bit_pos_20_20, err_bit_pos_19_19, err_bit_pos_18_18, err_bit_pos_17_17,
      err_bit_pos_16_16, err_bit_pos_15_15, err_bit_pos_14_14, err_bit_pos_13_13, err_bit_pos_12_12,
      err_bit_pos_11_11, err_bit_pos_10_10, err_bit_pos_9_9, err_bit_pos_8_8, err_bit_pos_7_7,
      err_bit_pos_6_6, err_bit_pos_5_5, err_bit_pos_4_4, err_bit_pos_3_3, err_bit_pos_2_2,
      err_bit_pos_1_1, err_bit_pos_0_0
    )
  end
end
