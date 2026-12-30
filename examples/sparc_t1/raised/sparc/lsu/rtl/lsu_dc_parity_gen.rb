# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_dc_parity_gen.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_dc_parity_gen.v:26 (fixed configuration)
class LsuDcParityGen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dc_parity_gen"
  end

  output :parity_out, width: 8
  input :data_in, width: 64

  wire :parity, width: 8
  wire :i, width: 32
  wire :j, width: 32

  behavior do
    _parity_1 = cat(
      cat(lit(0, width: 7), (lit(0, width: 1) ^ data_in[0]))[7..1],
      (cat(lit(0, width: 7), (lit(0, width: 1) ^ data_in[0]))[0] ^ data_in[1])
    )
    _parity_2 = cat(
      cat(_parity_1[7..1], (_parity_1[0] ^ data_in[2]))[7..1],
      (cat(_parity_1[7..1], (_parity_1[0] ^ data_in[2]))[0] ^ data_in[3])
    )
    _parity_3 = cat(
      cat(_parity_2[7..1], (_parity_2[0] ^ data_in[4]))[7..1],
      (cat(_parity_2[7..1], (_parity_2[0] ^ data_in[4]))[0] ^ data_in[5])
    )
    _parity_4 = cat(
      cat(_parity_3[7..1], (_parity_3[0] ^ data_in[6]))[7..1],
      (cat(_parity_3[7..1], (_parity_3[0] ^ data_in[6]))[0] ^ data_in[7])
    )
    _parity_5 = cat(
      cat(_parity_4[7..2], lit(0, width: 1), _parity_4[0])[7..2],
      (cat(_parity_4[7..2], lit(0, width: 1), _parity_4[0])[1] ^ data_in[8]),
      cat(_parity_4[7..2], lit(0, width: 1), _parity_4[0])[0]
    )
    _parity_6 = cat(
      cat(_parity_5[7..2], (_parity_5[1] ^ data_in[9]), _parity_5[0])[7..2],
      (cat(_parity_5[7..2], (_parity_5[1] ^ data_in[9]), _parity_5[0])[1] ^ data_in[10]),
      cat(_parity_5[7..2], (_parity_5[1] ^ data_in[9]), _parity_5[0])[0]
    )
    _parity_7 = cat(
      cat(_parity_6[7..2], (_parity_6[1] ^ data_in[11]), _parity_6[0])[7..2],
      (cat(_parity_6[7..2], (_parity_6[1] ^ data_in[11]), _parity_6[0])[1] ^ data_in[12]),
      cat(_parity_6[7..2], (_parity_6[1] ^ data_in[11]), _parity_6[0])[0]
    )
    _parity_8 = cat(
      cat(_parity_7[7..2], (_parity_7[1] ^ data_in[13]), _parity_7[0])[7..2],
      (cat(_parity_7[7..2], (_parity_7[1] ^ data_in[13]), _parity_7[0])[1] ^ data_in[14]),
      cat(_parity_7[7..2], (_parity_7[1] ^ data_in[13]), _parity_7[0])[0]
    )
    _parity_9 = cat(
      cat(_parity_8[7..2], (_parity_8[1] ^ data_in[15]), _parity_8[0])[7..3], lit(0, width: 1),
      cat(_parity_8[7..2], (_parity_8[1] ^ data_in[15]), _parity_8[0])[1..0]
    )
    _parity_10 = cat(
      cat(_parity_9[7..3], (_parity_9[2] ^ data_in[16]), _parity_9[1..0])[7..3],
      (cat(_parity_9[7..3], (_parity_9[2] ^ data_in[16]), _parity_9[1..0])[2] ^ data_in[17]),
      cat(_parity_9[7..3], (_parity_9[2] ^ data_in[16]), _parity_9[1..0])[1..0]
    )
    _parity_11 = cat(
      cat(_parity_10[7..3], (_parity_10[2] ^ data_in[18]), _parity_10[1..0])[7..3],
      (cat(_parity_10[7..3], (_parity_10[2] ^ data_in[18]), _parity_10[1..0])[2] ^ data_in[19]),
      cat(_parity_10[7..3], (_parity_10[2] ^ data_in[18]), _parity_10[1..0])[1..0]
    )
    _parity_12 = cat(
      cat(_parity_11[7..3], (_parity_11[2] ^ data_in[20]), _parity_11[1..0])[7..3],
      (cat(_parity_11[7..3], (_parity_11[2] ^ data_in[20]), _parity_11[1..0])[2] ^ data_in[21]),
      cat(_parity_11[7..3], (_parity_11[2] ^ data_in[20]), _parity_11[1..0])[1..0]
    )
    _parity_13 = cat(
      cat(_parity_12[7..3], (_parity_12[2] ^ data_in[22]), _parity_12[1..0])[7..3],
      (cat(_parity_12[7..3], (_parity_12[2] ^ data_in[22]), _parity_12[1..0])[2] ^ data_in[23]),
      cat(_parity_12[7..3], (_parity_12[2] ^ data_in[22]), _parity_12[1..0])[1..0]
    )
    _parity_14 = cat(
      cat(_parity_13[7..4], lit(0, width: 1), _parity_13[2..0])[7..4],
      (cat(_parity_13[7..4], lit(0, width: 1), _parity_13[2..0])[3] ^ data_in[24]),
      cat(_parity_13[7..4], lit(0, width: 1), _parity_13[2..0])[2..0]
    )
    _parity_15 = cat(
      cat(_parity_14[7..4], (_parity_14[3] ^ data_in[25]), _parity_14[2..0])[7..4],
      (cat(_parity_14[7..4], (_parity_14[3] ^ data_in[25]), _parity_14[2..0])[3] ^ data_in[26]),
      cat(_parity_14[7..4], (_parity_14[3] ^ data_in[25]), _parity_14[2..0])[2..0]
    )
    _parity_16 = cat(
      cat(_parity_15[7..4], (_parity_15[3] ^ data_in[27]), _parity_15[2..0])[7..4],
      (cat(_parity_15[7..4], (_parity_15[3] ^ data_in[27]), _parity_15[2..0])[3] ^ data_in[28]),
      cat(_parity_15[7..4], (_parity_15[3] ^ data_in[27]), _parity_15[2..0])[2..0]
    )
    _parity_17 = cat(
      cat(_parity_16[7..4], (_parity_16[3] ^ data_in[29]), _parity_16[2..0])[7..4],
      (cat(_parity_16[7..4], (_parity_16[3] ^ data_in[29]), _parity_16[2..0])[3] ^ data_in[30]),
      cat(_parity_16[7..4], (_parity_16[3] ^ data_in[29]), _parity_16[2..0])[2..0]
    )
    _parity_18 = cat(
      cat(_parity_17[7..4], (_parity_17[3] ^ data_in[31]), _parity_17[2..0])[7..5], lit(0, width: 1),
      cat(_parity_17[7..4], (_parity_17[3] ^ data_in[31]), _parity_17[2..0])[3..0]
    )
    _parity_19 = cat(
      cat(_parity_18[7..5], (_parity_18[4] ^ data_in[32]), _parity_18[3..0])[7..5],
      (cat(_parity_18[7..5], (_parity_18[4] ^ data_in[32]), _parity_18[3..0])[4] ^ data_in[33]),
      cat(_parity_18[7..5], (_parity_18[4] ^ data_in[32]), _parity_18[3..0])[3..0]
    )
    _parity_20 = cat(
      cat(_parity_19[7..5], (_parity_19[4] ^ data_in[34]), _parity_19[3..0])[7..5],
      (cat(_parity_19[7..5], (_parity_19[4] ^ data_in[34]), _parity_19[3..0])[4] ^ data_in[35]),
      cat(_parity_19[7..5], (_parity_19[4] ^ data_in[34]), _parity_19[3..0])[3..0]
    )
    _parity_21 = cat(
      cat(_parity_20[7..5], (_parity_20[4] ^ data_in[36]), _parity_20[3..0])[7..5],
      (cat(_parity_20[7..5], (_parity_20[4] ^ data_in[36]), _parity_20[3..0])[4] ^ data_in[37]),
      cat(_parity_20[7..5], (_parity_20[4] ^ data_in[36]), _parity_20[3..0])[3..0]
    )
    _parity_22 = cat(
      cat(_parity_21[7..5], (_parity_21[4] ^ data_in[38]), _parity_21[3..0])[7..5],
      (cat(_parity_21[7..5], (_parity_21[4] ^ data_in[38]), _parity_21[3..0])[4] ^ data_in[39]),
      cat(_parity_21[7..5], (_parity_21[4] ^ data_in[38]), _parity_21[3..0])[3..0]
    )
    _parity_23 = cat(
      cat(_parity_22[7..6], lit(0, width: 1), _parity_22[4..0])[7..6],
      (cat(_parity_22[7..6], lit(0, width: 1), _parity_22[4..0])[5] ^ data_in[40]),
      cat(_parity_22[7..6], lit(0, width: 1), _parity_22[4..0])[4..0]
    )
    _parity_24 = cat(
      cat(_parity_23[7..6], (_parity_23[5] ^ data_in[41]), _parity_23[4..0])[7..6],
      (cat(_parity_23[7..6], (_parity_23[5] ^ data_in[41]), _parity_23[4..0])[5] ^ data_in[42]),
      cat(_parity_23[7..6], (_parity_23[5] ^ data_in[41]), _parity_23[4..0])[4..0]
    )
    _parity_25 = cat(
      cat(_parity_24[7..6], (_parity_24[5] ^ data_in[43]), _parity_24[4..0])[7..6],
      (cat(_parity_24[7..6], (_parity_24[5] ^ data_in[43]), _parity_24[4..0])[5] ^ data_in[44]),
      cat(_parity_24[7..6], (_parity_24[5] ^ data_in[43]), _parity_24[4..0])[4..0]
    )
    _parity_26 = cat(
      cat(_parity_25[7..6], (_parity_25[5] ^ data_in[45]), _parity_25[4..0])[7..6],
      (cat(_parity_25[7..6], (_parity_25[5] ^ data_in[45]), _parity_25[4..0])[5] ^ data_in[46]),
      cat(_parity_25[7..6], (_parity_25[5] ^ data_in[45]), _parity_25[4..0])[4..0]
    )
    _parity_27 = cat(
      cat(_parity_26[7..6], (_parity_26[5] ^ data_in[47]), _parity_26[4..0])[7], lit(0, width: 1),
      cat(_parity_26[7..6], (_parity_26[5] ^ data_in[47]), _parity_26[4..0])[5..0]
    )
    _parity_28 = cat(
      cat(_parity_27[7], (_parity_27[6] ^ data_in[48]), _parity_27[5..0])[7],
      (cat(_parity_27[7], (_parity_27[6] ^ data_in[48]), _parity_27[5..0])[6] ^ data_in[49]),
      cat(_parity_27[7], (_parity_27[6] ^ data_in[48]), _parity_27[5..0])[5..0]
    )
    _parity_29 = cat(
      cat(_parity_28[7], (_parity_28[6] ^ data_in[50]), _parity_28[5..0])[7],
      (cat(_parity_28[7], (_parity_28[6] ^ data_in[50]), _parity_28[5..0])[6] ^ data_in[51]),
      cat(_parity_28[7], (_parity_28[6] ^ data_in[50]), _parity_28[5..0])[5..0]
    )
    _parity_30 = cat(
      cat(_parity_29[7], (_parity_29[6] ^ data_in[52]), _parity_29[5..0])[7],
      (cat(_parity_29[7], (_parity_29[6] ^ data_in[52]), _parity_29[5..0])[6] ^ data_in[53]),
      cat(_parity_29[7], (_parity_29[6] ^ data_in[52]), _parity_29[5..0])[5..0]
    )
    _parity_31 = cat(
      cat(_parity_30[7], (_parity_30[6] ^ data_in[54]), _parity_30[5..0])[7],
      (cat(_parity_30[7], (_parity_30[6] ^ data_in[54]), _parity_30[5..0])[6] ^ data_in[55]),
      cat(_parity_30[7], (_parity_30[6] ^ data_in[54]), _parity_30[5..0])[5..0]
    )
    _parity_32 = cat(
      (cat(lit(0, width: 1), _parity_31[6..0])[7] ^ data_in[56]),
      cat(lit(0, width: 1), _parity_31[6..0])[6..0]
    )
    _parity_33 = cat(
      (cat((_parity_32[7] ^ data_in[57]), _parity_32[6..0])[7] ^ data_in[58]),
      cat((_parity_32[7] ^ data_in[57]), _parity_32[6..0])[6..0]
    )
    _parity_34 = cat(
      (cat((_parity_33[7] ^ data_in[59]), _parity_33[6..0])[7] ^ data_in[60]),
      cat((_parity_33[7] ^ data_in[59]), _parity_33[6..0])[6..0]
    )
    _parity_35 = cat(
      (cat((_parity_34[7] ^ data_in[61]), _parity_34[6..0])[7] ^ data_in[62]),
      cat((_parity_34[7] ^ data_in[61]), _parity_34[6..0])[6..0]
    )
    parity <= cat((_parity_35[7] ^ data_in[63]), _parity_35[6..0])
    parity_out <= parity
  end
end
