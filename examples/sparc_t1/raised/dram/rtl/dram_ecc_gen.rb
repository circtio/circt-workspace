# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_ecc_gen.v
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

# design/sys/iop/dram/rtl/dram_ecc_gen.v:61 (fixed configuration)
class DramEccGen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_ecc_gen"
  end

  input :data, width: 128
  output :result, width: 112
  output :ecc, width: 16

  wire :w0, width: 4
  wire :w1, width: 4
  wire :w2, width: 4
  wire :w3, width: 4
  wire :w4, width: 4
  wire :w5, width: 4
  wire :w6, width: 4
  wire :w7, width: 4
  wire :w8, width: 4
  wire :w9, width: 4
  wire :w10, width: 4
  wire :w11, width: 4
  wire :w12, width: 4
  wire :w13, width: 4
  wire :w14, width: 4
  wire :w15, width: 4
  wire :w16, width: 4
  wire :w17, width: 4
  wire :w18, width: 4
  wire :w19, width: 4
  wire :w20, width: 4
  wire :w21, width: 4
  wire :w22, width: 4
  wire :w23, width: 4
  wire :w24, width: 4
  wire :w25, width: 4
  wire :w26, width: 4
  wire :w27, width: 4
  wire :w28, width: 4
  wire :w29, width: 4
  wire :w30, width: 4
  wire :w31, width: 4
  wire :pw1, width: 4
  wire :pw2, width: 4
  wire :pw3, width: 4
  wire :pw4, width: 4
  wire :pw5, width: 4
  wire :pw6, width: 4
  wire :pw7, width: 4
  wire :pw8, width: 4
  wire :pw9, width: 4
  wire :pw10, width: 4
  wire :pw11, width: 4
  wire :pw12, width: 4
  wire :pw13, width: 4
  wire :pw14, width: 4
  wire :pw16, width: 4
  wire :pw17, width: 4
  wire :pw18, width: 4
  wire :pw19, width: 4
  wire :pw20, width: 4
  wire :pw21, width: 4
  wire :pw22, width: 4
  wire :pw23, width: 4
  wire :pw24, width: 4
  wire :pw25, width: 4
  wire :pw26, width: 4
  wire :pw27, width: 4
  wire :pw28, width: 4
  wire :pw29, width: 4
  wire :pw_1, width: 4
  wire :pw_2, width: 4
  wire :pw_3, width: 4
  wire :pw_4, width: 4
  wire :pw_5, width: 4
  wire :pw_6, width: 4
  wire :pw_7, width: 4
  wire :pw_8, width: 4
  wire :pw_9, width: 4
  wire :pw_10, width: 4
  wire :pw_11, width: 4
  wire :pw_12, width: 4
  wire :pw_13, width: 4
  wire :pw_14, width: 4
  wire :pw_16, width: 4
  wire :pw_17, width: 4
  wire :pw_18, width: 4
  wire :pw_19, width: 4
  wire :pw_20, width: 4
  wire :pw_21, width: 4
  wire :pw_22, width: 4
  wire :pw_23, width: 4
  wire :pw_24, width: 4
  wire :pw_25, width: 4
  wire :pw_26, width: 4
  wire :pw_27, width: 4
  wire :pw_28, width: 4
  wire :pw_29, width: 4
  wire :partialsum, width: 4
  wire :p3_partialsum, width: 4
  wire :syndrom0, width: 4
  wire :syndrom1, width: 4
  wire :syndrom2, width: 4
  wire :syndrom3, width: 4
  wire :pw1_0_0
  wire :pw1_1_1
  wire :pw1_2_2
  wire :pw1_3_3
  wire :pw2_0_0
  wire :pw2_1_1
  wire :pw2_2_2
  wire :pw2_3_3
  wire :pw3_0_0
  wire :pw3_1_1
  wire :pw3_2_2
  wire :pw3_3_3
  wire :pw4_0_0
  wire :pw4_1_1
  wire :pw4_2_2
  wire :pw4_3_3
  wire :pw5_0_0
  wire :pw5_1_1
  wire :pw5_2_2
  wire :pw5_3_3
  wire :pw6_0_0
  wire :pw6_1_1
  wire :pw6_2_2
  wire :pw6_3_3
  wire :pw7_0_0
  wire :pw7_1_1
  wire :pw7_2_2
  wire :pw7_3_3
  wire :pw8_0_0
  wire :pw8_1_1
  wire :pw8_2_2
  wire :pw8_3_3
  wire :pw9_0_0
  wire :pw9_1_1
  wire :pw9_2_2
  wire :pw9_3_3
  wire :pw10_0_0
  wire :pw10_1_1
  wire :pw10_2_2
  wire :pw10_3_3
  wire :pw11_0_0
  wire :pw11_1_1
  wire :pw11_2_2
  wire :pw11_3_3
  wire :pw12_0_0
  wire :pw12_1_1
  wire :pw12_2_2
  wire :pw12_3_3
  wire :pw13_0_0
  wire :pw13_1_1
  wire :pw13_2_2
  wire :pw13_3_3
  wire :pw14_0_0
  wire :pw14_1_1
  wire :pw14_2_2
  wire :pw14_3_3
  wire :pw16_0_0
  wire :pw16_1_1
  wire :pw16_2_2
  wire :pw16_3_3
  wire :pw17_0_0
  wire :pw17_1_1
  wire :pw17_2_2
  wire :pw17_3_3
  wire :pw18_0_0
  wire :pw18_1_1
  wire :pw18_2_2
  wire :pw18_3_3
  wire :pw19_0_0
  wire :pw19_1_1
  wire :pw19_2_2
  wire :pw19_3_3
  wire :pw20_0_0
  wire :pw20_1_1
  wire :pw20_2_2
  wire :pw20_3_3
  wire :pw21_0_0
  wire :pw21_1_1
  wire :pw21_2_2
  wire :pw21_3_3
  wire :pw22_0_0
  wire :pw22_1_1
  wire :pw22_2_2
  wire :pw22_3_3
  wire :pw23_0_0
  wire :pw23_1_1
  wire :pw23_2_2
  wire :pw23_3_3
  wire :pw24_0_0
  wire :pw24_1_1
  wire :pw24_2_2
  wire :pw24_3_3
  wire :pw25_0_0
  wire :pw25_1_1
  wire :pw25_2_2
  wire :pw25_3_3
  wire :pw26_0_0
  wire :pw26_1_1
  wire :pw26_2_2
  wire :pw26_3_3
  wire :pw27_0_0
  wire :pw27_1_1
  wire :pw27_2_2
  wire :pw27_3_3
  wire :pw28_0_0
  wire :pw28_1_1
  wire :pw28_2_2
  wire :pw28_3_3
  wire :pw29_0_0
  wire :pw29_1_1
  wire :pw29_2_2
  wire :pw29_3_3
  wire :pw_8_0_0
  wire :pw_8_1_1
  wire :pw_8_2_2
  wire :pw_8_3_3
  wire :pw_13_0_0
  wire :pw_13_1_1
  wire :pw_13_2_2
  wire :pw_13_3_3
  wire :pw_12_0_0
  wire :pw_12_1_1
  wire :pw_12_2_2
  wire :pw_12_3_3
  wire :pw_10_0_0
  wire :pw_10_1_1
  wire :pw_10_2_2
  wire :pw_10_3_3
  wire :pw_6_0_0
  wire :pw_6_1_1
  wire :pw_6_2_2
  wire :pw_6_3_3
  wire :pw_5_0_0
  wire :pw_5_1_1
  wire :pw_5_2_2
  wire :pw_5_3_3
  wire :pw_14_0_0
  wire :pw_14_1_1
  wire :pw_14_2_2
  wire :pw_14_3_3
  wire :pw_1_0_0
  wire :pw_1_1_1
  wire :pw_1_2_2
  wire :pw_1_3_3
  wire :pw_11_0_0
  wire :pw_11_1_1
  wire :pw_11_2_2
  wire :pw_11_3_3
  wire :pw_4_0_0
  wire :pw_4_1_1
  wire :pw_4_2_2
  wire :pw_4_3_3
  wire :pw_9_0_0
  wire :pw_9_1_1
  wire :pw_9_2_2
  wire :pw_9_3_3
  wire :pw_3_0_0
  wire :pw_3_1_1
  wire :pw_3_2_2
  wire :pw_3_3_3
  wire :pw_2_0_0
  wire :pw_2_1_1
  wire :pw_2_2_2
  wire :pw_2_3_3
  wire :pw_7_0_0
  wire :pw_7_1_1
  wire :pw_7_2_2
  wire :pw_7_3_3
  wire :pw_23_0_0
  wire :pw_23_1_1
  wire :pw_23_2_2
  wire :pw_23_3_3
  wire :pw_28_0_0
  wire :pw_28_1_1
  wire :pw_28_2_2
  wire :pw_28_3_3
  wire :pw_27_0_0
  wire :pw_27_1_1
  wire :pw_27_2_2
  wire :pw_27_3_3
  wire :pw_25_0_0
  wire :pw_25_1_1
  wire :pw_25_2_2
  wire :pw_25_3_3
  wire :pw_21_0_0
  wire :pw_21_1_1
  wire :pw_21_2_2
  wire :pw_21_3_3
  wire :pw_20_0_0
  wire :pw_20_1_1
  wire :pw_20_2_2
  wire :pw_20_3_3
  wire :pw_29_0_0
  wire :pw_29_1_1
  wire :pw_29_2_2
  wire :pw_29_3_3
  wire :pw_16_0_0
  wire :pw_16_1_1
  wire :pw_16_2_2
  wire :pw_16_3_3
  wire :pw_26_0_0
  wire :pw_26_1_1
  wire :pw_26_2_2
  wire :pw_26_3_3
  wire :pw_19_0_0
  wire :pw_19_1_1
  wire :pw_19_2_2
  wire :pw_19_3_3
  wire :pw_24_0_0
  wire :pw_24_1_1
  wire :pw_24_2_2
  wire :pw_24_3_3
  wire :pw_18_0_0
  wire :pw_18_1_1
  wire :pw_18_2_2
  wire :pw_18_3_3
  wire :pw_17_0_0
  wire :pw_17_1_1
  wire :pw_17_2_2
  wire :pw_17_3_3
  wire :pw_22_0_0
  wire :pw_22_1_1
  wire :pw_22_2_2
  wire :pw_22_3_3

  behavior do
    w0 <= data[3..0]
    w1 <= data[7..4]
    w2 <= data[11..8]
    w3 <= data[15..12]
    w4 <= data[19..16]
    w5 <= data[23..20]
    w6 <= data[27..24]
    w7 <= data[31..28]
    w8 <= data[35..32]
    w9 <= data[39..36]
    w10 <= data[43..40]
    w11 <= data[47..44]
    w12 <= data[51..48]
    w13 <= data[55..52]
    w14 <= data[59..56]
    w15 <= data[63..60]
    w16 <= data[67..64]
    w17 <= data[71..68]
    w18 <= data[75..72]
    w19 <= data[79..76]
    w20 <= data[83..80]
    w21 <= data[87..84]
    w22 <= data[91..88]
    w23 <= data[95..92]
    w24 <= data[99..96]
    w25 <= data[103..100]
    w26 <= data[107..104]
    w27 <= data[111..108]
    w28 <= data[115..112]
    w29 <= data[119..116]
    w30 <= data[123..120]
    w31 <= data[127..124]
    _partialsum_1 = ((((((((((((pw1 ^ pw2) ^ pw3) ^ pw4) ^ pw5) ^ pw6) ^ pw7) ^ pw8) ^ pw9) ^ pw10) ^ pw11) ^ pw12) ^ pw13)
    _partialsum_2 = ((((((((((_partialsum_1 ^ pw14) ^ pw16) ^ pw17) ^ pw18) ^ pw19) ^ pw20) ^ pw21) ^ pw22) ^ pw23) ^ pw24)
    partialsum <= (((((_partialsum_2 ^ pw25) ^ pw26) ^ pw27) ^ pw28) ^ pw29)
    _p3_partialsum_3 = ((((((((((pw_1 ^ pw_2) ^ pw_3) ^ pw_4) ^ pw_5) ^ pw_6) ^ pw_7) ^ pw_8) ^ pw_9) ^ pw_10) ^ pw_11)
    _p3_partialsum_4 = ((((((((_p3_partialsum_3 ^ pw_12) ^ pw_13) ^ pw_14) ^ pw_16) ^ pw_17) ^ pw_18) ^ pw_19) ^ pw_20)
    _p3_partialsum_5 = ((((((((_p3_partialsum_4 ^ pw_21) ^ pw_22) ^ pw_23) ^ pw_24) ^ pw_25) ^ pw_26) ^ pw_27) ^ pw_28)
    p3_partialsum <= (_p3_partialsum_5 ^ pw_29)
    syndrom0 <= (((w0 ^ w15) ^ w31) ^ partialsum)
    _syndrom1_6 = (((((((((((((w0 ^ w1) ^ w2) ^ w3) ^ w4) ^ w5) ^ w6) ^ w7) ^ w8) ^ w9) ^ w10) ^ w11) ^ w12) ^ w13)
    syndrom1 <= (((_syndrom1_6 ^ w14) ^ w30) ^ w31)
    _syndrom2_7 = ((((((((((((w15 ^ w16) ^ w17) ^ w18) ^ w19) ^ w20) ^ w21) ^ w22) ^ w23) ^ w24) ^ w25) ^ w26) ^ w27)
    syndrom2 <= ((((_syndrom2_7 ^ w28) ^ w29) ^ w30) ^ w31)
    syndrom3 <= (((w0 ^ w15) ^ w30) ^ p3_partialsum)
    ecc <= cat(syndrom0, syndrom1, syndrom2, syndrom3)
    result <= cat(
      pw29, pw28, pw27, pw26, pw25, pw24, pw23, pw22, pw21, pw20, pw19, pw18, pw17, pw16, pw14, pw13,
      pw12, pw11, pw10, pw9, pw8, pw7, pw6, pw5, pw4, pw3, pw2, pw1
    )
    pw1_0_0 <= w1[3]
    pw1_1_1 <= (w1[0] ^ w1[3])
    pw1_2_2 <= w1[1]
    pw1_3_3 <= w1[2]
    pw1 <= cat(pw1_3_3, pw1_2_2, pw1_1_1, pw1_0_0)
    pw2_0_0 <= (w2[0] ^ w2[3])
    pw2_1_1 <= ((w2[0] ^ w2[3]) ^ w2[1])
    pw2_2_2 <= (w2[1] ^ w2[2])
    pw2_3_3 <= (w2[2] ^ w2[3])
    pw2 <= cat(pw2_3_3, pw2_2_2, pw2_1_1, pw2_0_0)
    pw3_0_0 <= w3[2]
    pw3_1_1 <= (w3[3] ^ w3[2])
    pw3_2_2 <= (w3[0] ^ w3[3])
    pw3_3_3 <= w3[1]
    pw3 <= cat(pw3_3_3, pw3_2_2, pw3_1_1, pw3_0_0)
    pw4_0_0 <= (w4[2] ^ w4[0])
    pw4_1_1 <= ((w4[3] ^ w4[2]) ^ w4[1])
    pw4_2_2 <= ((w4[0] ^ w4[3]) ^ w4[2])
    pw4_3_3 <= (w4[1] ^ w4[3])
    pw4 <= cat(pw4_3_3, pw4_2_2, pw4_1_1, pw4_0_0)
    pw5_0_0 <= (w5[2] ^ w5[3])
    pw5_1_1 <= (w5[2] ^ w5[0])
    pw5_2_2 <= ((w5[0] ^ w5[3]) ^ w5[1])
    pw5_3_3 <= (w5[1] ^ w5[2])
    pw5 <= cat(pw5_3_3, pw5_2_2, pw5_1_1, pw5_0_0)
    pw6_0_0 <= ((w6[2] ^ w6[3]) ^ w6[0])
    pw6_1_1 <= ((w6[2] ^ w6[0]) ^ w6[1])
    pw6_2_2 <= (((w6[0] ^ w6[3]) ^ w6[1]) ^ w6[2])
    pw6_3_3 <= ((w6[1] ^ w6[2]) ^ w6[3])
    pw6 <= cat(pw6_3_3, pw6_2_2, pw6_1_1, pw6_0_0)
    pw7_0_0 <= w7[1]
    pw7_1_1 <= (w7[2] ^ w7[1])
    pw7_2_2 <= (w7[3] ^ w7[2])
    pw7_3_3 <= (w7[0] ^ w7[3])
    pw7 <= cat(pw7_3_3, pw7_2_2, pw7_1_1, pw7_0_0)
    pw8_0_0 <= (w8[1] ^ w8[0])
    pw8_1_1 <= w8[2]
    pw8_2_2 <= w8[3]
    pw8_3_3 <= w8[0]
    pw8 <= cat(pw8_3_3, pw8_2_2, pw8_1_1, pw8_0_0)
    pw9_0_0 <= (w9[1] ^ w9[3])
    pw9_1_1 <= (((w9[2] ^ w9[1]) ^ w9[0]) ^ w9[3])
    pw9_2_2 <= ((w9[3] ^ w9[2]) ^ w9[1])
    pw9_3_3 <= ((w9[0] ^ w9[3]) ^ w9[2])
    pw9 <= cat(pw9_3_3, pw9_2_2, pw9_1_1, pw9_0_0)
    pw10_0_0 <= ((w10[1] ^ w10[0]) ^ w10[3])
    pw10_1_1 <= ((w10[2] ^ w10[0]) ^ w10[3])
    pw10_2_2 <= (w10[3] ^ w10[1])
    pw10_3_3 <= (w10[0] ^ w10[2])
    pw10 <= cat(pw10_3_3, pw10_2_2, pw10_1_1, pw10_0_0)
    pw11_0_0 <= (w11[1] ^ w11[2])
    pw11_1_1 <= (w11[3] ^ w11[1])
    pw11_2_2 <= (w11[0] ^ w11[2])
    pw11_3_3 <= ((w11[0] ^ w11[3]) ^ w11[1])
    pw11 <= cat(pw11_3_3, pw11_2_2, pw11_1_1, pw11_0_0)
    pw12_0_0 <= ((w12[1] ^ w12[2]) ^ w12[0])
    pw12_1_1 <= w12[3]
    pw12_2_2 <= w12[0]
    pw12_3_3 <= (w12[0] ^ w12[1])
    pw12 <= cat(pw12_3_3, pw12_2_2, pw12_1_1, pw12_0_0)
    pw13_0_0 <= ((w13[1] ^ w13[2]) ^ w13[3])
    pw13_1_1 <= (w13[1] ^ w13[0])
    pw13_2_2 <= ((w13[0] ^ w13[2]) ^ w13[1])
    pw13_3_3 <= (((w13[0] ^ w13[3]) ^ w13[1]) ^ w13[2])
    pw13 <= cat(pw13_3_3, pw13_2_2, pw13_1_1, pw13_0_0)
    pw14_0_0 <= (((w14[1] ^ w14[2]) ^ w14[3]) ^ w14[0])
    pw14_1_1 <= w14[0]
    pw14_2_2 <= (w14[0] ^ w14[1])
    pw14_3_3 <= ((w14[0] ^ w14[1]) ^ w14[2])
    pw14 <= cat(pw14_3_3, pw14_2_2, pw14_1_1, pw14_0_0)
    pw16_0_0 <= w16[3]
    pw16_1_1 <= (w16[0] ^ w16[3])
    pw16_2_2 <= w16[1]
    pw16_3_3 <= w16[2]
    pw16 <= cat(pw16_3_3, pw16_2_2, pw16_1_1, pw16_0_0)
    pw17_0_0 <= (w17[0] ^ w17[3])
    pw17_1_1 <= ((w17[0] ^ w17[3]) ^ w17[1])
    pw17_2_2 <= (w17[1] ^ w17[2])
    pw17_3_3 <= (w17[2] ^ w17[3])
    pw17 <= cat(pw17_3_3, pw17_2_2, pw17_1_1, pw17_0_0)
    pw18_0_0 <= w18[2]
    pw18_1_1 <= (w18[3] ^ w18[2])
    pw18_2_2 <= (w18[0] ^ w18[3])
    pw18_3_3 <= w18[1]
    pw18 <= cat(pw18_3_3, pw18_2_2, pw18_1_1, pw18_0_0)
    pw19_0_0 <= (w19[2] ^ w19[0])
    pw19_1_1 <= ((w19[3] ^ w19[2]) ^ w19[1])
    pw19_2_2 <= ((w19[0] ^ w19[3]) ^ w19[2])
    pw19_3_3 <= (w19[1] ^ w19[3])
    pw19 <= cat(pw19_3_3, pw19_2_2, pw19_1_1, pw19_0_0)
    pw20_0_0 <= (w20[2] ^ w20[3])
    pw20_1_1 <= (w20[2] ^ w20[0])
    pw20_2_2 <= ((w20[0] ^ w20[3]) ^ w20[1])
    pw20_3_3 <= (w20[1] ^ w20[2])
    pw20 <= cat(pw20_3_3, pw20_2_2, pw20_1_1, pw20_0_0)
    pw21_0_0 <= ((w21[2] ^ w21[3]) ^ w21[0])
    pw21_1_1 <= ((w21[2] ^ w21[0]) ^ w21[1])
    pw21_2_2 <= (((w21[0] ^ w21[3]) ^ w21[1]) ^ w21[2])
    pw21_3_3 <= ((w21[1] ^ w21[2]) ^ w21[3])
    pw21 <= cat(pw21_3_3, pw21_2_2, pw21_1_1, pw21_0_0)
    pw22_0_0 <= w22[1]
    pw22_1_1 <= (w22[2] ^ w22[1])
    pw22_2_2 <= (w22[3] ^ w22[2])
    pw22_3_3 <= (w22[0] ^ w22[3])
    pw22 <= cat(pw22_3_3, pw22_2_2, pw22_1_1, pw22_0_0)
    pw23_0_0 <= (w23[1] ^ w23[0])
    pw23_1_1 <= w23[2]
    pw23_2_2 <= w23[3]
    pw23_3_3 <= w23[0]
    pw23 <= cat(pw23_3_3, pw23_2_2, pw23_1_1, pw23_0_0)
    pw24_0_0 <= (w24[1] ^ w24[3])
    pw24_1_1 <= (((w24[2] ^ w24[1]) ^ w24[0]) ^ w24[3])
    pw24_2_2 <= ((w24[3] ^ w24[2]) ^ w24[1])
    pw24_3_3 <= ((w24[0] ^ w24[3]) ^ w24[2])
    pw24 <= cat(pw24_3_3, pw24_2_2, pw24_1_1, pw24_0_0)
    pw25_0_0 <= ((w25[1] ^ w25[0]) ^ w25[3])
    pw25_1_1 <= ((w25[2] ^ w25[0]) ^ w25[3])
    pw25_2_2 <= (w25[3] ^ w25[1])
    pw25_3_3 <= (w25[0] ^ w25[2])
    pw25 <= cat(pw25_3_3, pw25_2_2, pw25_1_1, pw25_0_0)
    pw26_0_0 <= (w26[1] ^ w26[2])
    pw26_1_1 <= (w26[3] ^ w26[1])
    pw26_2_2 <= (w26[0] ^ w26[2])
    pw26_3_3 <= ((w26[0] ^ w26[3]) ^ w26[1])
    pw26 <= cat(pw26_3_3, pw26_2_2, pw26_1_1, pw26_0_0)
    pw27_0_0 <= ((w27[1] ^ w27[2]) ^ w27[0])
    pw27_1_1 <= w27[3]
    pw27_2_2 <= w27[0]
    pw27_3_3 <= (w27[0] ^ w27[1])
    pw27 <= cat(pw27_3_3, pw27_2_2, pw27_1_1, pw27_0_0)
    pw28_0_0 <= ((w28[1] ^ w28[2]) ^ w28[3])
    pw28_1_1 <= (w28[1] ^ w28[0])
    pw28_2_2 <= ((w28[0] ^ w28[2]) ^ w28[1])
    pw28_3_3 <= (((w28[0] ^ w28[3]) ^ w28[1]) ^ w28[2])
    pw28 <= cat(pw28_3_3, pw28_2_2, pw28_1_1, pw28_0_0)
    pw29_0_0 <= (((w29[1] ^ w29[2]) ^ w29[3]) ^ w29[0])
    pw29_1_1 <= w29[0]
    pw29_2_2 <= (w29[0] ^ w29[1])
    pw29_3_3 <= ((w29[0] ^ w29[1]) ^ w29[2])
    pw29 <= cat(pw29_3_3, pw29_2_2, pw29_1_1, pw29_0_0)
    pw_8_0_0 <= w8[3]
    pw_8_1_1 <= (w8[0] ^ w8[3])
    pw_8_2_2 <= w8[1]
    pw_8_3_3 <= w8[2]
    pw_8 <= cat(pw_8_3_3, pw_8_2_2, pw_8_1_1, pw_8_0_0)
    pw_13_0_0 <= (w13[0] ^ w13[3])
    pw_13_1_1 <= ((w13[0] ^ w13[3]) ^ w13[1])
    pw_13_2_2 <= (w13[1] ^ w13[2])
    pw_13_3_3 <= (w13[2] ^ w13[3])
    pw_13 <= cat(pw_13_3_3, pw_13_2_2, pw_13_1_1, pw_13_0_0)
    pw_12_0_0 <= w12[2]
    pw_12_1_1 <= (w12[3] ^ w12[2])
    pw_12_2_2 <= (w12[0] ^ w12[3])
    pw_12_3_3 <= w12[1]
    pw_12 <= cat(pw_12_3_3, pw_12_2_2, pw_12_1_1, pw_12_0_0)
    pw_10_0_0 <= (w10[2] ^ w10[0])
    pw_10_1_1 <= ((w10[3] ^ w10[2]) ^ w10[1])
    pw_10_2_2 <= ((w10[0] ^ w10[3]) ^ w10[2])
    pw_10_3_3 <= (w10[1] ^ w10[3])
    pw_10 <= cat(pw_10_3_3, pw_10_2_2, pw_10_1_1, pw_10_0_0)
    pw_6_0_0 <= (w6[2] ^ w6[3])
    pw_6_1_1 <= (w6[2] ^ w6[0])
    pw_6_2_2 <= ((w6[0] ^ w6[3]) ^ w6[1])
    pw_6_3_3 <= (w6[1] ^ w6[2])
    pw_6 <= cat(pw_6_3_3, pw_6_2_2, pw_6_1_1, pw_6_0_0)
    pw_5_0_0 <= ((w5[2] ^ w5[3]) ^ w5[0])
    pw_5_1_1 <= ((w5[2] ^ w5[0]) ^ w5[1])
    pw_5_2_2 <= (((w5[0] ^ w5[3]) ^ w5[1]) ^ w5[2])
    pw_5_3_3 <= ((w5[1] ^ w5[2]) ^ w5[3])
    pw_5 <= cat(pw_5_3_3, pw_5_2_2, pw_5_1_1, pw_5_0_0)
    pw_14_0_0 <= w14[1]
    pw_14_1_1 <= (w14[2] ^ w14[1])
    pw_14_2_2 <= (w14[3] ^ w14[2])
    pw_14_3_3 <= (w14[0] ^ w14[3])
    pw_14 <= cat(pw_14_3_3, pw_14_2_2, pw_14_1_1, pw_14_0_0)
    pw_1_0_0 <= (w1[1] ^ w1[0])
    pw_1_1_1 <= w1[2]
    pw_1_2_2 <= w1[3]
    pw_1_3_3 <= w1[0]
    pw_1 <= cat(pw_1_3_3, pw_1_2_2, pw_1_1_1, pw_1_0_0)
    pw_11_0_0 <= (w11[1] ^ w11[3])
    pw_11_1_1 <= (((w11[2] ^ w11[1]) ^ w11[0]) ^ w11[3])
    pw_11_2_2 <= ((w11[3] ^ w11[2]) ^ w11[1])
    pw_11_3_3 <= ((w11[0] ^ w11[3]) ^ w11[2])
    pw_11 <= cat(pw_11_3_3, pw_11_2_2, pw_11_1_1, pw_11_0_0)
    pw_4_0_0 <= ((w4[1] ^ w4[0]) ^ w4[3])
    pw_4_1_1 <= ((w4[2] ^ w4[0]) ^ w4[3])
    pw_4_2_2 <= (w4[3] ^ w4[1])
    pw_4_3_3 <= (w4[0] ^ w4[2])
    pw_4 <= cat(pw_4_3_3, pw_4_2_2, pw_4_1_1, pw_4_0_0)
    pw_9_0_0 <= (w9[1] ^ w9[2])
    pw_9_1_1 <= (w9[3] ^ w9[1])
    pw_9_2_2 <= (w9[0] ^ w9[2])
    pw_9_3_3 <= ((w9[0] ^ w9[3]) ^ w9[1])
    pw_9 <= cat(pw_9_3_3, pw_9_2_2, pw_9_1_1, pw_9_0_0)
    pw_3_0_0 <= ((w3[1] ^ w3[2]) ^ w3[0])
    pw_3_1_1 <= w3[3]
    pw_3_2_2 <= w3[0]
    pw_3_3_3 <= (w3[0] ^ w3[1])
    pw_3 <= cat(pw_3_3_3, pw_3_2_2, pw_3_1_1, pw_3_0_0)
    pw_2_0_0 <= ((w2[1] ^ w2[2]) ^ w2[3])
    pw_2_1_1 <= (w2[1] ^ w2[0])
    pw_2_2_2 <= ((w2[0] ^ w2[2]) ^ w2[1])
    pw_2_3_3 <= (((w2[0] ^ w2[3]) ^ w2[1]) ^ w2[2])
    pw_2 <= cat(pw_2_3_3, pw_2_2_2, pw_2_1_1, pw_2_0_0)
    pw_7_0_0 <= (((w7[1] ^ w7[2]) ^ w7[3]) ^ w7[0])
    pw_7_1_1 <= w7[0]
    pw_7_2_2 <= (w7[0] ^ w7[1])
    pw_7_3_3 <= ((w7[0] ^ w7[1]) ^ w7[2])
    pw_7 <= cat(pw_7_3_3, pw_7_2_2, pw_7_1_1, pw_7_0_0)
    pw_23_0_0 <= w23[3]
    pw_23_1_1 <= (w23[0] ^ w23[3])
    pw_23_2_2 <= w23[1]
    pw_23_3_3 <= w23[2]
    pw_23 <= cat(pw_23_3_3, pw_23_2_2, pw_23_1_1, pw_23_0_0)
    pw_28_0_0 <= (w28[0] ^ w28[3])
    pw_28_1_1 <= ((w28[0] ^ w28[3]) ^ w28[1])
    pw_28_2_2 <= (w28[1] ^ w28[2])
    pw_28_3_3 <= (w28[2] ^ w28[3])
    pw_28 <= cat(pw_28_3_3, pw_28_2_2, pw_28_1_1, pw_28_0_0)
    pw_27_0_0 <= w27[2]
    pw_27_1_1 <= (w27[3] ^ w27[2])
    pw_27_2_2 <= (w27[0] ^ w27[3])
    pw_27_3_3 <= w27[1]
    pw_27 <= cat(pw_27_3_3, pw_27_2_2, pw_27_1_1, pw_27_0_0)
    pw_25_0_0 <= (w25[2] ^ w25[0])
    pw_25_1_1 <= ((w25[3] ^ w25[2]) ^ w25[1])
    pw_25_2_2 <= ((w25[0] ^ w25[3]) ^ w25[2])
    pw_25_3_3 <= (w25[1] ^ w25[3])
    pw_25 <= cat(pw_25_3_3, pw_25_2_2, pw_25_1_1, pw_25_0_0)
    pw_21_0_0 <= (w21[2] ^ w21[3])
    pw_21_1_1 <= (w21[2] ^ w21[0])
    pw_21_2_2 <= ((w21[0] ^ w21[3]) ^ w21[1])
    pw_21_3_3 <= (w21[1] ^ w21[2])
    pw_21 <= cat(pw_21_3_3, pw_21_2_2, pw_21_1_1, pw_21_0_0)
    pw_20_0_0 <= ((w20[2] ^ w20[3]) ^ w20[0])
    pw_20_1_1 <= ((w20[2] ^ w20[0]) ^ w20[1])
    pw_20_2_2 <= (((w20[0] ^ w20[3]) ^ w20[1]) ^ w20[2])
    pw_20_3_3 <= ((w20[1] ^ w20[2]) ^ w20[3])
    pw_20 <= cat(pw_20_3_3, pw_20_2_2, pw_20_1_1, pw_20_0_0)
    pw_29_0_0 <= w29[1]
    pw_29_1_1 <= (w29[2] ^ w29[1])
    pw_29_2_2 <= (w29[3] ^ w29[2])
    pw_29_3_3 <= (w29[0] ^ w29[3])
    pw_29 <= cat(pw_29_3_3, pw_29_2_2, pw_29_1_1, pw_29_0_0)
    pw_16_0_0 <= (w16[1] ^ w16[0])
    pw_16_1_1 <= w16[2]
    pw_16_2_2 <= w16[3]
    pw_16_3_3 <= w16[0]
    pw_16 <= cat(pw_16_3_3, pw_16_2_2, pw_16_1_1, pw_16_0_0)
    pw_26_0_0 <= (w26[1] ^ w26[3])
    pw_26_1_1 <= (((w26[2] ^ w26[1]) ^ w26[0]) ^ w26[3])
    pw_26_2_2 <= ((w26[3] ^ w26[2]) ^ w26[1])
    pw_26_3_3 <= ((w26[0] ^ w26[3]) ^ w26[2])
    pw_26 <= cat(pw_26_3_3, pw_26_2_2, pw_26_1_1, pw_26_0_0)
    pw_19_0_0 <= ((w19[1] ^ w19[0]) ^ w19[3])
    pw_19_1_1 <= ((w19[2] ^ w19[0]) ^ w19[3])
    pw_19_2_2 <= (w19[3] ^ w19[1])
    pw_19_3_3 <= (w19[0] ^ w19[2])
    pw_19 <= cat(pw_19_3_3, pw_19_2_2, pw_19_1_1, pw_19_0_0)
    pw_24_0_0 <= (w24[1] ^ w24[2])
    pw_24_1_1 <= (w24[3] ^ w24[1])
    pw_24_2_2 <= (w24[0] ^ w24[2])
    pw_24_3_3 <= ((w24[0] ^ w24[3]) ^ w24[1])
    pw_24 <= cat(pw_24_3_3, pw_24_2_2, pw_24_1_1, pw_24_0_0)
    pw_18_0_0 <= ((w18[1] ^ w18[2]) ^ w18[0])
    pw_18_1_1 <= w18[3]
    pw_18_2_2 <= w18[0]
    pw_18_3_3 <= (w18[0] ^ w18[1])
    pw_18 <= cat(pw_18_3_3, pw_18_2_2, pw_18_1_1, pw_18_0_0)
    pw_17_0_0 <= ((w17[1] ^ w17[2]) ^ w17[3])
    pw_17_1_1 <= (w17[1] ^ w17[0])
    pw_17_2_2 <= ((w17[0] ^ w17[2]) ^ w17[1])
    pw_17_3_3 <= (((w17[0] ^ w17[3]) ^ w17[1]) ^ w17[2])
    pw_17 <= cat(pw_17_3_3, pw_17_2_2, pw_17_1_1, pw_17_0_0)
    pw_22_0_0 <= (((w22[1] ^ w22[2]) ^ w22[3]) ^ w22[0])
    pw_22_1_1 <= w22[0]
    pw_22_2_2 <= (w22[0] ^ w22[1])
    pw_22_3_3 <= ((w22[0] ^ w22[1]) ^ w22[2])
    pw_22 <= cat(pw_22_3_3, pw_22_2_2, pw_22_1_1, pw_22_0_0)
  end
end
