# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_aluor32.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_aluor32.v:29 (fixed configuration)
class SparcExuAluor32 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_aluor32"
  end

  output :out
  input :_in, width: 32

  wire :nor1_1
  wire :nor1_2
  wire :nor1_3
  wire :nor1_4
  wire :nor1_5
  wire :nor1_6
  wire :nor1_7
  wire :nor1_8
  wire :nor1_9
  wire :nor1_10
  wire :nor1_11
  wire :nor1_12
  wire :nor1_13
  wire :nor1_14
  wire :nor1_15
  wire :nor1_16
  wire :nand2_1
  wire :nand2_2
  wire :nand2_3
  wire :nand2_4
  wire :inv3_1
  wire :inv3_2
  wire :inv3_3
  wire :inv3_4

  behavior do
    nor1_1 <= (~(_in[1] | _in[0]))
    nor1_2 <= (~(_in[3] | _in[2]))
    nor1_3 <= (~(_in[5] | _in[4]))
    nor1_4 <= (~(_in[7] | _in[6]))
    nor1_5 <= (~(_in[9] | _in[8]))
    nor1_6 <= (~(_in[11] | _in[10]))
    nor1_7 <= (~(_in[13] | _in[12]))
    nor1_8 <= (~(_in[15] | _in[14]))
    nor1_9 <= (~(_in[17] | _in[16]))
    nor1_10 <= (~(_in[19] | _in[18]))
    nor1_11 <= (~(_in[21] | _in[20]))
    nor1_12 <= (~(_in[23] | _in[22]))
    nor1_13 <= (~(_in[25] | _in[24]))
    nor1_14 <= (~(_in[27] | _in[26]))
    nor1_15 <= (~(_in[29] | _in[28]))
    nor1_16 <= (~(_in[31] | _in[30]))
    nand2_1 <= (~(((nor1_1 & nor1_2) & nor1_3) & nor1_4))
    nand2_2 <= (~(((nor1_5 & nor1_6) & nor1_7) & nor1_8))
    nand2_3 <= (~(((nor1_9 & nor1_10) & nor1_11) & nor1_12))
    nand2_4 <= (~(((nor1_13 & nor1_14) & nor1_15) & nor1_16))
    inv3_1 <= (~nand2_1)
    inv3_2 <= (~nand2_2)
    inv3_3 <= (~nand2_3)
    inv3_4 <= (~nand2_4)
    out <= (~(((inv3_1 & inv3_2) & inv3_3) & inv3_4))
  end
end
