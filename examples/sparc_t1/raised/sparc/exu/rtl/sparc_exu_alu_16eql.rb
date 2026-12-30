# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_alu_16eql.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_alu_16eql.v:27 (fixed configuration)
class SparcExuAlu16eql < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_alu_16eql"
  end

  output :equal
  input :_in, width: 17

  wire :inxor, width: 16
  wire :nor1, width: 8
  wire :nand2, width: 2
  wire :inxor_0_0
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
  wire :nor1_0_0
  wire :nor1_1_1
  wire :nor1_2_2
  wire :nor1_3_3
  wire :nor1_4_4
  wire :nor1_5_5
  wire :nor1_6_6
  wire :nor1_7_7
  wire :nand2_0_0
  wire :nand2_1_1

  behavior do
    equal <= (~(nand2_1_1 | nand2_0_0))
    inxor_0_0 <= (_in[15] ^ _in[14])
    inxor_1_1 <= (_in[14] ^ _in[13])
    inxor_2_2 <= (_in[13] ^ _in[12])
    inxor_3_3 <= (_in[12] ^ _in[11])
    inxor_4_4 <= (_in[11] ^ _in[10])
    inxor_5_5 <= (_in[10] ^ _in[9])
    inxor_6_6 <= (_in[9] ^ _in[8])
    inxor_7_7 <= (_in[8] ^ _in[7])
    inxor_8_8 <= (_in[7] ^ _in[6])
    inxor_9_9 <= (_in[6] ^ _in[5])
    inxor_10_10 <= (_in[5] ^ _in[4])
    inxor_11_11 <= (_in[4] ^ _in[3])
    inxor_12_12 <= (_in[3] ^ _in[2])
    inxor_13_13 <= (_in[2] ^ _in[1])
    inxor_14_14 <= (_in[1] ^ _in[0])
    inxor_15_15 <= (_in[16] ^ _in[15])
    inxor <= cat(
      inxor_15_15, inxor_14_14, inxor_13_13, inxor_12_12, inxor_11_11, inxor_10_10, inxor_9_9,
      inxor_8_8, inxor_7_7, inxor_6_6, inxor_5_5, inxor_4_4, inxor_3_3, inxor_2_2, inxor_1_1,
      inxor_0_0
    )
    nor1_0_0 <= (~(inxor_15_15 | inxor_14_14))
    nor1_1_1 <= (~(inxor_1_1 | inxor_0_0))
    nor1_2_2 <= (~(inxor_3_3 | inxor_2_2))
    nor1_3_3 <= (~(inxor_5_5 | inxor_4_4))
    nor1_4_4 <= (~(inxor_7_7 | inxor_6_6))
    nor1_5_5 <= (~(inxor_9_9 | inxor_8_8))
    nor1_6_6 <= (~(inxor_11_11 | inxor_10_10))
    nor1_7_7 <= (~(inxor_13_13 | inxor_12_12))
    nor1 <= cat(nor1_7_7, nor1_6_6, nor1_5_5, nor1_4_4, nor1_3_3, nor1_2_2, nor1_1_1, nor1_0_0)
    nand2_0_0 <= (~(((nor1_1_1 & nor1_2_2) & nor1_3_3) & nor1_4_4))
    nand2_1_1 <= (~(((nor1_5_5 & nor1_6_6) & nor1_7_7) & nor1_0_0))
    nand2 <= cat(nand2_1_1, nand2_0_0)
  end
end
