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
class LsuDcParityGen334 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dc_parity_gen_334"
  end

  output :parity_out, width: 16
  input :data_in, width: 128

  wire :parity, width: 16
  wire :i, width: 32
  wire :j, width: 32

  behavior do
    _parity_1 = cat(
      cat(lit(0, width: 15), (lit(0, width: 1) ^ data_in[0]))[15..1],
      (cat(lit(0, width: 15), (lit(0, width: 1) ^ data_in[0]))[0] ^ data_in[1])
    )
    _parity_2 = cat(
      cat(_parity_1[15..1], (_parity_1[0] ^ data_in[2]))[15..1],
      (cat(_parity_1[15..1], (_parity_1[0] ^ data_in[2]))[0] ^ data_in[3])
    )
    _parity_3 = cat(
      cat(_parity_2[15..1], (_parity_2[0] ^ data_in[4]))[15..1],
      (cat(_parity_2[15..1], (_parity_2[0] ^ data_in[4]))[0] ^ data_in[5])
    )
    _parity_4 = cat(
      cat(_parity_3[15..1], (_parity_3[0] ^ data_in[6]))[15..1],
      (cat(_parity_3[15..1], (_parity_3[0] ^ data_in[6]))[0] ^ data_in[7])
    )
    _parity_5 = cat(
      cat(_parity_4[15..2], lit(0, width: 1), _parity_4[0])[15..2],
      (cat(_parity_4[15..2], lit(0, width: 1), _parity_4[0])[1] ^ data_in[8]),
      cat(_parity_4[15..2], lit(0, width: 1), _parity_4[0])[0]
    )
    _parity_6 = cat(
      cat(_parity_5[15..2], (_parity_5[1] ^ data_in[9]), _parity_5[0])[15..2],
      (cat(_parity_5[15..2], (_parity_5[1] ^ data_in[9]), _parity_5[0])[1] ^ data_in[10]),
      cat(_parity_5[15..2], (_parity_5[1] ^ data_in[9]), _parity_5[0])[0]
    )
    _parity_7 = cat(
      cat(_parity_6[15..2], (_parity_6[1] ^ data_in[11]), _parity_6[0])[15..2],
      (cat(_parity_6[15..2], (_parity_6[1] ^ data_in[11]), _parity_6[0])[1] ^ data_in[12]),
      cat(_parity_6[15..2], (_parity_6[1] ^ data_in[11]), _parity_6[0])[0]
    )
    _parity_8 = cat(
      cat(_parity_7[15..2], (_parity_7[1] ^ data_in[13]), _parity_7[0])[15..2],
      (cat(_parity_7[15..2], (_parity_7[1] ^ data_in[13]), _parity_7[0])[1] ^ data_in[14]),
      cat(_parity_7[15..2], (_parity_7[1] ^ data_in[13]), _parity_7[0])[0]
    )
    _parity_9 = cat(
      cat(_parity_8[15..2], (_parity_8[1] ^ data_in[15]), _parity_8[0])[15..3], lit(0, width: 1),
      cat(_parity_8[15..2], (_parity_8[1] ^ data_in[15]), _parity_8[0])[1..0]
    )
    _parity_10 = cat(
      cat(_parity_9[15..3], (_parity_9[2] ^ data_in[16]), _parity_9[1..0])[15..3],
      (cat(_parity_9[15..3], (_parity_9[2] ^ data_in[16]), _parity_9[1..0])[2] ^ data_in[17]),
      cat(_parity_9[15..3], (_parity_9[2] ^ data_in[16]), _parity_9[1..0])[1..0]
    )
    _parity_11 = cat(
      cat(_parity_10[15..3], (_parity_10[2] ^ data_in[18]), _parity_10[1..0])[15..3],
      (cat(_parity_10[15..3], (_parity_10[2] ^ data_in[18]), _parity_10[1..0])[2] ^ data_in[19]),
      cat(_parity_10[15..3], (_parity_10[2] ^ data_in[18]), _parity_10[1..0])[1..0]
    )
    _parity_12 = cat(
      cat(_parity_11[15..3], (_parity_11[2] ^ data_in[20]), _parity_11[1..0])[15..3],
      (cat(_parity_11[15..3], (_parity_11[2] ^ data_in[20]), _parity_11[1..0])[2] ^ data_in[21]),
      cat(_parity_11[15..3], (_parity_11[2] ^ data_in[20]), _parity_11[1..0])[1..0]
    )
    _parity_13 = cat(
      cat(_parity_12[15..3], (_parity_12[2] ^ data_in[22]), _parity_12[1..0])[15..3],
      (cat(_parity_12[15..3], (_parity_12[2] ^ data_in[22]), _parity_12[1..0])[2] ^ data_in[23]),
      cat(_parity_12[15..3], (_parity_12[2] ^ data_in[22]), _parity_12[1..0])[1..0]
    )
    _parity_14 = cat(
      cat(_parity_13[15..4], lit(0, width: 1), _parity_13[2..0])[15..4],
      (cat(_parity_13[15..4], lit(0, width: 1), _parity_13[2..0])[3] ^ data_in[24]),
      cat(_parity_13[15..4], lit(0, width: 1), _parity_13[2..0])[2..0]
    )
    _parity_15 = cat(
      cat(_parity_14[15..4], (_parity_14[3] ^ data_in[25]), _parity_14[2..0])[15..4],
      (cat(_parity_14[15..4], (_parity_14[3] ^ data_in[25]), _parity_14[2..0])[3] ^ data_in[26]),
      cat(_parity_14[15..4], (_parity_14[3] ^ data_in[25]), _parity_14[2..0])[2..0]
    )
    _parity_16 = cat(
      cat(_parity_15[15..4], (_parity_15[3] ^ data_in[27]), _parity_15[2..0])[15..4],
      (cat(_parity_15[15..4], (_parity_15[3] ^ data_in[27]), _parity_15[2..0])[3] ^ data_in[28]),
      cat(_parity_15[15..4], (_parity_15[3] ^ data_in[27]), _parity_15[2..0])[2..0]
    )
    _parity_17 = cat(
      cat(_parity_16[15..4], (_parity_16[3] ^ data_in[29]), _parity_16[2..0])[15..4],
      (cat(_parity_16[15..4], (_parity_16[3] ^ data_in[29]), _parity_16[2..0])[3] ^ data_in[30]),
      cat(_parity_16[15..4], (_parity_16[3] ^ data_in[29]), _parity_16[2..0])[2..0]
    )
    _parity_18 = cat(
      cat(_parity_17[15..4], (_parity_17[3] ^ data_in[31]), _parity_17[2..0])[15..5],
      lit(0, width: 1), cat(_parity_17[15..4], (_parity_17[3] ^ data_in[31]), _parity_17[2..0])[3..0]
    )
    _parity_19 = cat(
      cat(_parity_18[15..5], (_parity_18[4] ^ data_in[32]), _parity_18[3..0])[15..5],
      (cat(_parity_18[15..5], (_parity_18[4] ^ data_in[32]), _parity_18[3..0])[4] ^ data_in[33]),
      cat(_parity_18[15..5], (_parity_18[4] ^ data_in[32]), _parity_18[3..0])[3..0]
    )
    _parity_20 = cat(
      cat(_parity_19[15..5], (_parity_19[4] ^ data_in[34]), _parity_19[3..0])[15..5],
      (cat(_parity_19[15..5], (_parity_19[4] ^ data_in[34]), _parity_19[3..0])[4] ^ data_in[35]),
      cat(_parity_19[15..5], (_parity_19[4] ^ data_in[34]), _parity_19[3..0])[3..0]
    )
    _parity_21 = cat(
      cat(_parity_20[15..5], (_parity_20[4] ^ data_in[36]), _parity_20[3..0])[15..5],
      (cat(_parity_20[15..5], (_parity_20[4] ^ data_in[36]), _parity_20[3..0])[4] ^ data_in[37]),
      cat(_parity_20[15..5], (_parity_20[4] ^ data_in[36]), _parity_20[3..0])[3..0]
    )
    _parity_22 = cat(
      cat(_parity_21[15..5], (_parity_21[4] ^ data_in[38]), _parity_21[3..0])[15..5],
      (cat(_parity_21[15..5], (_parity_21[4] ^ data_in[38]), _parity_21[3..0])[4] ^ data_in[39]),
      cat(_parity_21[15..5], (_parity_21[4] ^ data_in[38]), _parity_21[3..0])[3..0]
    )
    _parity_23 = cat(
      cat(_parity_22[15..6], lit(0, width: 1), _parity_22[4..0])[15..6],
      (cat(_parity_22[15..6], lit(0, width: 1), _parity_22[4..0])[5] ^ data_in[40]),
      cat(_parity_22[15..6], lit(0, width: 1), _parity_22[4..0])[4..0]
    )
    _parity_24 = cat(
      cat(_parity_23[15..6], (_parity_23[5] ^ data_in[41]), _parity_23[4..0])[15..6],
      (cat(_parity_23[15..6], (_parity_23[5] ^ data_in[41]), _parity_23[4..0])[5] ^ data_in[42]),
      cat(_parity_23[15..6], (_parity_23[5] ^ data_in[41]), _parity_23[4..0])[4..0]
    )
    _parity_25 = cat(
      cat(_parity_24[15..6], (_parity_24[5] ^ data_in[43]), _parity_24[4..0])[15..6],
      (cat(_parity_24[15..6], (_parity_24[5] ^ data_in[43]), _parity_24[4..0])[5] ^ data_in[44]),
      cat(_parity_24[15..6], (_parity_24[5] ^ data_in[43]), _parity_24[4..0])[4..0]
    )
    _parity_26 = cat(
      cat(_parity_25[15..6], (_parity_25[5] ^ data_in[45]), _parity_25[4..0])[15..6],
      (cat(_parity_25[15..6], (_parity_25[5] ^ data_in[45]), _parity_25[4..0])[5] ^ data_in[46]),
      cat(_parity_25[15..6], (_parity_25[5] ^ data_in[45]), _parity_25[4..0])[4..0]
    )
    _parity_27 = cat(
      cat(_parity_26[15..6], (_parity_26[5] ^ data_in[47]), _parity_26[4..0])[15..7],
      lit(0, width: 1), cat(_parity_26[15..6], (_parity_26[5] ^ data_in[47]), _parity_26[4..0])[5..0]
    )
    _parity_28 = cat(
      cat(_parity_27[15..7], (_parity_27[6] ^ data_in[48]), _parity_27[5..0])[15..7],
      (cat(_parity_27[15..7], (_parity_27[6] ^ data_in[48]), _parity_27[5..0])[6] ^ data_in[49]),
      cat(_parity_27[15..7], (_parity_27[6] ^ data_in[48]), _parity_27[5..0])[5..0]
    )
    _parity_29 = cat(
      cat(_parity_28[15..7], (_parity_28[6] ^ data_in[50]), _parity_28[5..0])[15..7],
      (cat(_parity_28[15..7], (_parity_28[6] ^ data_in[50]), _parity_28[5..0])[6] ^ data_in[51]),
      cat(_parity_28[15..7], (_parity_28[6] ^ data_in[50]), _parity_28[5..0])[5..0]
    )
    _parity_30 = cat(
      cat(_parity_29[15..7], (_parity_29[6] ^ data_in[52]), _parity_29[5..0])[15..7],
      (cat(_parity_29[15..7], (_parity_29[6] ^ data_in[52]), _parity_29[5..0])[6] ^ data_in[53]),
      cat(_parity_29[15..7], (_parity_29[6] ^ data_in[52]), _parity_29[5..0])[5..0]
    )
    _parity_31 = cat(
      cat(_parity_30[15..7], (_parity_30[6] ^ data_in[54]), _parity_30[5..0])[15..7],
      (cat(_parity_30[15..7], (_parity_30[6] ^ data_in[54]), _parity_30[5..0])[6] ^ data_in[55]),
      cat(_parity_30[15..7], (_parity_30[6] ^ data_in[54]), _parity_30[5..0])[5..0]
    )
    _parity_32 = cat(
      cat(_parity_31[15..8], lit(0, width: 1), _parity_31[6..0])[15..8],
      (cat(_parity_31[15..8], lit(0, width: 1), _parity_31[6..0])[7] ^ data_in[56]),
      cat(_parity_31[15..8], lit(0, width: 1), _parity_31[6..0])[6..0]
    )
    _parity_33 = cat(
      cat(_parity_32[15..8], (_parity_32[7] ^ data_in[57]), _parity_32[6..0])[15..8],
      (cat(_parity_32[15..8], (_parity_32[7] ^ data_in[57]), _parity_32[6..0])[7] ^ data_in[58]),
      cat(_parity_32[15..8], (_parity_32[7] ^ data_in[57]), _parity_32[6..0])[6..0]
    )
    _parity_34 = cat(
      cat(_parity_33[15..8], (_parity_33[7] ^ data_in[59]), _parity_33[6..0])[15..8],
      (cat(_parity_33[15..8], (_parity_33[7] ^ data_in[59]), _parity_33[6..0])[7] ^ data_in[60]),
      cat(_parity_33[15..8], (_parity_33[7] ^ data_in[59]), _parity_33[6..0])[6..0]
    )
    _parity_35 = cat(
      cat(_parity_34[15..8], (_parity_34[7] ^ data_in[61]), _parity_34[6..0])[15..8],
      (cat(_parity_34[15..8], (_parity_34[7] ^ data_in[61]), _parity_34[6..0])[7] ^ data_in[62]),
      cat(_parity_34[15..8], (_parity_34[7] ^ data_in[61]), _parity_34[6..0])[6..0]
    )
    _parity_36 = cat(
      cat(_parity_35[15..8], (_parity_35[7] ^ data_in[63]), _parity_35[6..0])[15..9],
      lit(0, width: 1), cat(_parity_35[15..8], (_parity_35[7] ^ data_in[63]), _parity_35[6..0])[7..0]
    )
    _parity_37 = cat(
      cat(_parity_36[15..9], (_parity_36[8] ^ data_in[64]), _parity_36[7..0])[15..9],
      (cat(_parity_36[15..9], (_parity_36[8] ^ data_in[64]), _parity_36[7..0])[8] ^ data_in[65]),
      cat(_parity_36[15..9], (_parity_36[8] ^ data_in[64]), _parity_36[7..0])[7..0]
    )
    _parity_38 = cat(
      cat(_parity_37[15..9], (_parity_37[8] ^ data_in[66]), _parity_37[7..0])[15..9],
      (cat(_parity_37[15..9], (_parity_37[8] ^ data_in[66]), _parity_37[7..0])[8] ^ data_in[67]),
      cat(_parity_37[15..9], (_parity_37[8] ^ data_in[66]), _parity_37[7..0])[7..0]
    )
    _parity_39 = cat(
      cat(_parity_38[15..9], (_parity_38[8] ^ data_in[68]), _parity_38[7..0])[15..9],
      (cat(_parity_38[15..9], (_parity_38[8] ^ data_in[68]), _parity_38[7..0])[8] ^ data_in[69]),
      cat(_parity_38[15..9], (_parity_38[8] ^ data_in[68]), _parity_38[7..0])[7..0]
    )
    _parity_40 = cat(
      cat(_parity_39[15..9], (_parity_39[8] ^ data_in[70]), _parity_39[7..0])[15..9],
      (cat(_parity_39[15..9], (_parity_39[8] ^ data_in[70]), _parity_39[7..0])[8] ^ data_in[71]),
      cat(_parity_39[15..9], (_parity_39[8] ^ data_in[70]), _parity_39[7..0])[7..0]
    )
    _parity_41 = cat(
      cat(_parity_40[15..10], lit(0, width: 1), _parity_40[8..0])[15..10],
      (cat(_parity_40[15..10], lit(0, width: 1), _parity_40[8..0])[9] ^ data_in[72]),
      cat(_parity_40[15..10], lit(0, width: 1), _parity_40[8..0])[8..0]
    )
    _parity_42 = cat(
      cat(_parity_41[15..10], (_parity_41[9] ^ data_in[73]), _parity_41[8..0])[15..10],
      (cat(_parity_41[15..10], (_parity_41[9] ^ data_in[73]), _parity_41[8..0])[9] ^ data_in[74]),
      cat(_parity_41[15..10], (_parity_41[9] ^ data_in[73]), _parity_41[8..0])[8..0]
    )
    _parity_43 = cat(
      cat(_parity_42[15..10], (_parity_42[9] ^ data_in[75]), _parity_42[8..0])[15..10],
      (cat(_parity_42[15..10], (_parity_42[9] ^ data_in[75]), _parity_42[8..0])[9] ^ data_in[76]),
      cat(_parity_42[15..10], (_parity_42[9] ^ data_in[75]), _parity_42[8..0])[8..0]
    )
    _parity_44 = cat(
      cat(_parity_43[15..10], (_parity_43[9] ^ data_in[77]), _parity_43[8..0])[15..10],
      (cat(_parity_43[15..10], (_parity_43[9] ^ data_in[77]), _parity_43[8..0])[9] ^ data_in[78]),
      cat(_parity_43[15..10], (_parity_43[9] ^ data_in[77]), _parity_43[8..0])[8..0]
    )
    _parity_45 = cat(
      cat(_parity_44[15..10], (_parity_44[9] ^ data_in[79]), _parity_44[8..0])[15..11],
      lit(0, width: 1),
      cat(_parity_44[15..10], (_parity_44[9] ^ data_in[79]), _parity_44[8..0])[9..0]
    )
    _parity_46 = cat(
      cat(_parity_45[15..11], (_parity_45[10] ^ data_in[80]), _parity_45[9..0])[15..11],
      (cat(_parity_45[15..11], (_parity_45[10] ^ data_in[80]), _parity_45[9..0])[10] ^ data_in[81]),
      cat(_parity_45[15..11], (_parity_45[10] ^ data_in[80]), _parity_45[9..0])[9..0]
    )
    _parity_47 = cat(
      cat(_parity_46[15..11], (_parity_46[10] ^ data_in[82]), _parity_46[9..0])[15..11],
      (cat(_parity_46[15..11], (_parity_46[10] ^ data_in[82]), _parity_46[9..0])[10] ^ data_in[83]),
      cat(_parity_46[15..11], (_parity_46[10] ^ data_in[82]), _parity_46[9..0])[9..0]
    )
    _parity_48 = cat(
      cat(_parity_47[15..11], (_parity_47[10] ^ data_in[84]), _parity_47[9..0])[15..11],
      (cat(_parity_47[15..11], (_parity_47[10] ^ data_in[84]), _parity_47[9..0])[10] ^ data_in[85]),
      cat(_parity_47[15..11], (_parity_47[10] ^ data_in[84]), _parity_47[9..0])[9..0]
    )
    _parity_49 = cat(
      cat(_parity_48[15..11], (_parity_48[10] ^ data_in[86]), _parity_48[9..0])[15..11],
      (cat(_parity_48[15..11], (_parity_48[10] ^ data_in[86]), _parity_48[9..0])[10] ^ data_in[87]),
      cat(_parity_48[15..11], (_parity_48[10] ^ data_in[86]), _parity_48[9..0])[9..0]
    )
    _parity_50 = cat(
      cat(_parity_49[15..12], lit(0, width: 1), _parity_49[10..0])[15..12],
      (cat(_parity_49[15..12], lit(0, width: 1), _parity_49[10..0])[11] ^ data_in[88]),
      cat(_parity_49[15..12], lit(0, width: 1), _parity_49[10..0])[10..0]
    )
    _parity_51 = cat(
      cat(_parity_50[15..12], (_parity_50[11] ^ data_in[89]), _parity_50[10..0])[15..12],
      (cat(_parity_50[15..12], (_parity_50[11] ^ data_in[89]), _parity_50[10..0])[11] ^ data_in[90]),
      cat(_parity_50[15..12], (_parity_50[11] ^ data_in[89]), _parity_50[10..0])[10..0]
    )
    _parity_52 = cat(
      cat(_parity_51[15..12], (_parity_51[11] ^ data_in[91]), _parity_51[10..0])[15..12],
      (cat(_parity_51[15..12], (_parity_51[11] ^ data_in[91]), _parity_51[10..0])[11] ^ data_in[92]),
      cat(_parity_51[15..12], (_parity_51[11] ^ data_in[91]), _parity_51[10..0])[10..0]
    )
    _parity_53 = cat(
      cat(_parity_52[15..12], (_parity_52[11] ^ data_in[93]), _parity_52[10..0])[15..12],
      (cat(_parity_52[15..12], (_parity_52[11] ^ data_in[93]), _parity_52[10..0])[11] ^ data_in[94]),
      cat(_parity_52[15..12], (_parity_52[11] ^ data_in[93]), _parity_52[10..0])[10..0]
    )
    _parity_54 = cat(
      cat(_parity_53[15..12], (_parity_53[11] ^ data_in[95]), _parity_53[10..0])[15..13],
      lit(0, width: 1),
      cat(_parity_53[15..12], (_parity_53[11] ^ data_in[95]), _parity_53[10..0])[11..0]
    )
    _parity_55 = cat(
      cat(_parity_54[15..13], (_parity_54[12] ^ data_in[96]), _parity_54[11..0])[15..13],
      (cat(_parity_54[15..13], (_parity_54[12] ^ data_in[96]), _parity_54[11..0])[12] ^ data_in[97]),
      cat(_parity_54[15..13], (_parity_54[12] ^ data_in[96]), _parity_54[11..0])[11..0]
    )
    _parity_56 = cat(
      cat(_parity_55[15..13], (_parity_55[12] ^ data_in[98]), _parity_55[11..0])[15..13],
      (cat(_parity_55[15..13], (_parity_55[12] ^ data_in[98]), _parity_55[11..0])[12] ^ data_in[99]),
      cat(_parity_55[15..13], (_parity_55[12] ^ data_in[98]), _parity_55[11..0])[11..0]
    )
    _parity_57 = (cat(_parity_56[15..13], (_parity_56[12] ^ data_in[100]), _parity_56[11..0])[12] ^ data_in[101])
    _parity_58 = cat(
      cat(_parity_56[15..13], (_parity_56[12] ^ data_in[100]), _parity_56[11..0])[15..13], _parity_57,
      cat(_parity_56[15..13], (_parity_56[12] ^ data_in[100]), _parity_56[11..0])[11..0]
    )
    _parity_59 = (cat(_parity_58[15..13], (_parity_58[12] ^ data_in[102]), _parity_58[11..0])[12] ^ data_in[103])
    _parity_60 = cat(
      cat(_parity_58[15..13], (_parity_58[12] ^ data_in[102]), _parity_58[11..0])[15..13], _parity_59,
      cat(_parity_58[15..13], (_parity_58[12] ^ data_in[102]), _parity_58[11..0])[11..0]
    )
    _parity_61 = cat(
      cat(_parity_60[15..14], lit(0, width: 1), _parity_60[12..0])[15..14],
      (cat(_parity_60[15..14], lit(0, width: 1), _parity_60[12..0])[13] ^ data_in[104]),
      cat(_parity_60[15..14], lit(0, width: 1), _parity_60[12..0])[12..0]
    )
    _parity_62 = (cat(_parity_61[15..14], (_parity_61[13] ^ data_in[105]), _parity_61[12..0])[13] ^ data_in[106])
    _parity_63 = cat(
      cat(_parity_61[15..14], (_parity_61[13] ^ data_in[105]), _parity_61[12..0])[15..14], _parity_62,
      cat(_parity_61[15..14], (_parity_61[13] ^ data_in[105]), _parity_61[12..0])[12..0]
    )
    _parity_64 = (cat(_parity_63[15..14], (_parity_63[13] ^ data_in[107]), _parity_63[12..0])[13] ^ data_in[108])
    _parity_65 = cat(
      cat(_parity_63[15..14], (_parity_63[13] ^ data_in[107]), _parity_63[12..0])[15..14], _parity_64,
      cat(_parity_63[15..14], (_parity_63[13] ^ data_in[107]), _parity_63[12..0])[12..0]
    )
    _parity_66 = (cat(_parity_65[15..14], (_parity_65[13] ^ data_in[109]), _parity_65[12..0])[13] ^ data_in[110])
    _parity_67 = cat(
      cat(_parity_65[15..14], (_parity_65[13] ^ data_in[109]), _parity_65[12..0])[15..14], _parity_66,
      cat(_parity_65[15..14], (_parity_65[13] ^ data_in[109]), _parity_65[12..0])[12..0]
    )
    _parity_68 = cat(
      cat(_parity_67[15..14], (_parity_67[13] ^ data_in[111]), _parity_67[12..0])[15],
      lit(0, width: 1),
      cat(_parity_67[15..14], (_parity_67[13] ^ data_in[111]), _parity_67[12..0])[13..0]
    )
    _parity_69 = cat(
      cat(_parity_68[15], (_parity_68[14] ^ data_in[112]), _parity_68[13..0])[15],
      (cat(_parity_68[15], (_parity_68[14] ^ data_in[112]), _parity_68[13..0])[14] ^ data_in[113]),
      cat(_parity_68[15], (_parity_68[14] ^ data_in[112]), _parity_68[13..0])[13..0]
    )
    _parity_70 = cat(
      cat(_parity_69[15], (_parity_69[14] ^ data_in[114]), _parity_69[13..0])[15],
      (cat(_parity_69[15], (_parity_69[14] ^ data_in[114]), _parity_69[13..0])[14] ^ data_in[115]),
      cat(_parity_69[15], (_parity_69[14] ^ data_in[114]), _parity_69[13..0])[13..0]
    )
    _parity_71 = cat(
      cat(_parity_70[15], (_parity_70[14] ^ data_in[116]), _parity_70[13..0])[15],
      (cat(_parity_70[15], (_parity_70[14] ^ data_in[116]), _parity_70[13..0])[14] ^ data_in[117]),
      cat(_parity_70[15], (_parity_70[14] ^ data_in[116]), _parity_70[13..0])[13..0]
    )
    _parity_72 = cat(
      cat(_parity_71[15], (_parity_71[14] ^ data_in[118]), _parity_71[13..0])[15],
      (cat(_parity_71[15], (_parity_71[14] ^ data_in[118]), _parity_71[13..0])[14] ^ data_in[119]),
      cat(_parity_71[15], (_parity_71[14] ^ data_in[118]), _parity_71[13..0])[13..0]
    )
    _parity_73 = cat(
      (cat(lit(0, width: 1), _parity_72[14..0])[15] ^ data_in[120]),
      cat(lit(0, width: 1), _parity_72[14..0])[14..0]
    )
    _parity_74 = cat(
      (cat((_parity_73[15] ^ data_in[121]), _parity_73[14..0])[15] ^ data_in[122]),
      cat((_parity_73[15] ^ data_in[121]), _parity_73[14..0])[14..0]
    )
    _parity_75 = cat(
      (cat((_parity_74[15] ^ data_in[123]), _parity_74[14..0])[15] ^ data_in[124]),
      cat((_parity_74[15] ^ data_in[123]), _parity_74[14..0])[14..0]
    )
    _parity_76 = cat(
      (cat((_parity_75[15] ^ data_in[125]), _parity_75[14..0])[15] ^ data_in[126]),
      cat((_parity_75[15] ^ data_in[125]), _parity_75[14..0])[14..0]
    )
    parity <= cat((_parity_76[15] ^ data_in[127]), _parity_76[14..0])
    parity_out <= parity
  end
end
