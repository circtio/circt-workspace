# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_div_32eql.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_div_32eql.v:21 (fixed configuration)
class SparcExuDiv32eql < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_div_32eql"
  end

  output :equal
  input :_in, width: 32

  wire :inxor, width: 32
  wire :notequal
  wire :inxor_1_1
  wire :inxor_2_2
  wire :inxor_3_3
  wire :inxor_4_4
  wire :inxor_5_5
  wire :inxor_6_6
  wire :inxor_7_7
  wire :inxor_8_8
  wire :inxor_9_9
  wire :inxor_10_10
  wire :inxor_11_11
  wire :inxor_12_12
  wire :inxor_13_13
  wire :inxor_14_14
  wire :inxor_15_15
  wire :inxor_16_16
  wire :inxor_17_17
  wire :inxor_18_18
  wire :inxor_19_19
  wire :inxor_20_20
  wire :inxor_21_21
  wire :inxor_22_22
  wire :inxor_23_23
  wire :inxor_24_24
  wire :inxor_25_25
  wire :inxor_26_26
  wire :inxor_27_27
  wire :inxor_28_28
  wire :inxor_29_29
  wire :inxor_30_30
  wire :inxor_31_31

  instance :or32, SparcExuAluor32
  port [:or32, :out] => :notequal
  port :inxor => [:or32, :_in]

  behavior do
    equal <= (~notequal)
    inxor_1_1 <= (_in[31] ^ _in[30])
    inxor_2_2 <= (_in[30] ^ _in[29])
    inxor_3_3 <= (_in[29] ^ _in[28])
    inxor_4_4 <= (_in[28] ^ _in[27])
    inxor_5_5 <= (_in[27] ^ _in[26])
    inxor_6_6 <= (_in[26] ^ _in[25])
    inxor_7_7 <= (_in[25] ^ _in[24])
    inxor_8_8 <= (_in[24] ^ _in[23])
    inxor_9_9 <= (_in[23] ^ _in[22])
    inxor_10_10 <= (_in[22] ^ _in[21])
    inxor_11_11 <= (_in[21] ^ _in[20])
    inxor_12_12 <= (_in[20] ^ _in[19])
    inxor_13_13 <= (_in[19] ^ _in[18])
    inxor_14_14 <= (_in[18] ^ _in[17])
    inxor_15_15 <= (_in[17] ^ _in[16])
    inxor_16_16 <= (_in[16] ^ _in[15])
    inxor_17_17 <= (_in[15] ^ _in[14])
    inxor_18_18 <= (_in[14] ^ _in[13])
    inxor_19_19 <= (_in[13] ^ _in[12])
    inxor_20_20 <= (_in[12] ^ _in[11])
    inxor_21_21 <= (_in[11] ^ _in[10])
    inxor_22_22 <= (_in[10] ^ _in[9])
    inxor_23_23 <= (_in[9] ^ _in[8])
    inxor_24_24 <= (_in[8] ^ _in[7])
    inxor_25_25 <= (_in[7] ^ _in[6])
    inxor_26_26 <= (_in[6] ^ _in[5])
    inxor_27_27 <= (_in[5] ^ _in[4])
    inxor_28_28 <= (_in[4] ^ _in[3])
    inxor_29_29 <= (_in[3] ^ _in[2])
    inxor_30_30 <= (_in[2] ^ _in[1])
    inxor_31_31 <= (_in[1] ^ _in[0])
    inxor <= cat(
      inxor_31_31, inxor_30_30, inxor_29_29, inxor_28_28, inxor_27_27, inxor_26_26, inxor_25_25,
      inxor_24_24, inxor_23_23, inxor_22_22, inxor_21_21, inxor_20_20, inxor_19_19, inxor_18_18,
      inxor_17_17, inxor_16_16, inxor_15_15, inxor_14_14, inxor_13_13, inxor_12_12, inxor_11_11,
      inxor_10_10, inxor_9_9, inxor_8_8, inxor_7_7, inxor_6_6, inxor_5_5, inxor_4_4, inxor_3_3,
      inxor_2_2, inxor_1_1, lit(0, width: 1)
    )
  end
end
