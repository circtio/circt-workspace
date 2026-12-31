# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_tlb_tl_128x59_cust.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# libs/n2sram/tlbs/n2_tlb_tl_128x59_cust_l/n2_tlb_tl_128x59_cust/rtl/n2_tlb_tl_128x59_cust.v:2900 (fixed configuration)
class N2TlbTl128x59Ubit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "n2_tlb_tl_128x59_ubit"
  end

  input :l1clk
  input :disable_clear_ubit
  input :tlb_bypass
  input :ram_rwl, width: 128
  input :ram_wwl, width: 128
  input :tte_ubit
  input :tlb_wr_flopped
  input :tlb_rd_flopped
  input :tlb_cam_flopped
  output :used, width: 128
  output :rd_tte_u_bit

  wire :all_entries_used
  wire :n, width: 32
  wire :rd_tte_u_bit_in
  wire :vss
  wire :vdd
  wire :l1clk_n

  sequential clock: :l1clk_n,
             initial_values: { used: 0 } do
    _used_1 = mux(ram_rwl[0], cat(mux(all_entries_used, lit(0, width: 128), used)[127..1], lit(1, width: 1)), mux(all_entries_used, lit(0, width: 128), used))
    _used_2 = cat(
      mux(ram_wwl[0], cat(_used_1[127..1], tte_ubit), _used_1)[127..2], lit(1, width: 1),
      mux(ram_wwl[0], cat(_used_1[127..1], tte_ubit), _used_1)[0]
    )
    _used_3 = cat(
      mux(ram_rwl[1], _used_2, mux(ram_wwl[0], cat(_used_1[127..1], tte_ubit), _used_1))[127..2],
      tte_ubit, mux(ram_rwl[1], _used_2, mux(ram_wwl[0], cat(_used_1[127..1], tte_ubit), _used_1))[0]
    )
    _used_4 = mux(ram_wwl[1], _used_3, mux(ram_rwl[1], _used_2, mux(ram_wwl[0], cat(_used_1[127..1], tte_ubit), _used_1)))
    _used_5 = cat(
      mux(ram_rwl[2], cat(_used_4[127..3], lit(1, width: 1), _used_4[1..0]), _used_4)[127..3],
      tte_ubit, mux(ram_rwl[2], cat(_used_4[127..3], lit(1, width: 1), _used_4[1..0]), _used_4)[1..0]
    )
    _used_6 = mux(ram_wwl[2], _used_5, mux(ram_rwl[2], cat(_used_4[127..3], lit(1, width: 1), _used_4[1..0]), _used_4))
    _used_7 = cat(
      mux(ram_rwl[3], cat(_used_6[127..4], lit(1, width: 1), _used_6[2..0]), _used_6)[127..4],
      tte_ubit, mux(ram_rwl[3], cat(_used_6[127..4], lit(1, width: 1), _used_6[2..0]), _used_6)[2..0]
    )
    _used_8 = mux(ram_wwl[3], _used_7, mux(ram_rwl[3], cat(_used_6[127..4], lit(1, width: 1), _used_6[2..0]), _used_6))
    _used_9 = cat(
      mux(ram_rwl[4], cat(_used_8[127..5], lit(1, width: 1), _used_8[3..0]), _used_8)[127..5],
      tte_ubit, mux(ram_rwl[4], cat(_used_8[127..5], lit(1, width: 1), _used_8[3..0]), _used_8)[3..0]
    )
    _used_10 = mux(ram_wwl[4], _used_9, mux(ram_rwl[4], cat(_used_8[127..5], lit(1, width: 1), _used_8[3..0]), _used_8))
    _used_11 = cat(
      mux(ram_rwl[5], cat(_used_10[127..6], lit(1, width: 1), _used_10[4..0]), _used_10)[127..6],
      tte_ubit,
      mux(ram_rwl[5], cat(_used_10[127..6], lit(1, width: 1), _used_10[4..0]), _used_10)[4..0]
    )
    _used_12 = mux(ram_wwl[5], _used_11, mux(ram_rwl[5], cat(_used_10[127..6], lit(1, width: 1), _used_10[4..0]), _used_10))
    _used_13 = cat(
      mux(ram_rwl[6], cat(_used_12[127..7], lit(1, width: 1), _used_12[5..0]), _used_12)[127..7],
      tte_ubit,
      mux(ram_rwl[6], cat(_used_12[127..7], lit(1, width: 1), _used_12[5..0]), _used_12)[5..0]
    )
    _used_14 = mux(ram_wwl[6], _used_13, mux(ram_rwl[6], cat(_used_12[127..7], lit(1, width: 1), _used_12[5..0]), _used_12))
    _used_15 = cat(
      mux(ram_rwl[7], cat(_used_14[127..8], lit(1, width: 1), _used_14[6..0]), _used_14)[127..8],
      tte_ubit,
      mux(ram_rwl[7], cat(_used_14[127..8], lit(1, width: 1), _used_14[6..0]), _used_14)[6..0]
    )
    _used_16 = mux(ram_wwl[7], _used_15, mux(ram_rwl[7], cat(_used_14[127..8], lit(1, width: 1), _used_14[6..0]), _used_14))
    _used_17 = cat(
      mux(ram_rwl[8], cat(_used_16[127..9], lit(1, width: 1), _used_16[7..0]), _used_16)[127..9],
      tte_ubit,
      mux(ram_rwl[8], cat(_used_16[127..9], lit(1, width: 1), _used_16[7..0]), _used_16)[7..0]
    )
    _used_18 = mux(ram_wwl[8], _used_17, mux(ram_rwl[8], cat(_used_16[127..9], lit(1, width: 1), _used_16[7..0]), _used_16))
    _used_19 = cat(
      mux(ram_rwl[9], cat(_used_18[127..10], lit(1, width: 1), _used_18[8..0]), _used_18)[127..10],
      tte_ubit,
      mux(ram_rwl[9], cat(_used_18[127..10], lit(1, width: 1), _used_18[8..0]), _used_18)[8..0]
    )
    _used_20 = mux(ram_wwl[9], _used_19, mux(ram_rwl[9], cat(_used_18[127..10], lit(1, width: 1), _used_18[8..0]), _used_18))
    _used_21 = cat(
      mux(ram_rwl[10], cat(_used_20[127..11], lit(1, width: 1), _used_20[9..0]), _used_20)[127..11],
      tte_ubit,
      mux(ram_rwl[10], cat(_used_20[127..11], lit(1, width: 1), _used_20[9..0]), _used_20)[9..0]
    )
    _used_22 = mux(ram_wwl[10], _used_21, mux(ram_rwl[10], cat(_used_20[127..11], lit(1, width: 1), _used_20[9..0]), _used_20))
    _used_23 = cat(
      mux(ram_rwl[11], cat(_used_22[127..12], lit(1, width: 1), _used_22[10..0]), _used_22)[127..12],
      tte_ubit,
      mux(ram_rwl[11], cat(_used_22[127..12], lit(1, width: 1), _used_22[10..0]), _used_22)[10..0]
    )
    _used_24 = mux(ram_wwl[11], _used_23, mux(ram_rwl[11], cat(_used_22[127..12], lit(1, width: 1), _used_22[10..0]), _used_22))
    _used_25 = cat(
      mux(ram_rwl[12], cat(_used_24[127..13], lit(1, width: 1), _used_24[11..0]), _used_24)[127..13],
      tte_ubit,
      mux(ram_rwl[12], cat(_used_24[127..13], lit(1, width: 1), _used_24[11..0]), _used_24)[11..0]
    )
    _used_26 = mux(ram_wwl[12], _used_25, mux(ram_rwl[12], cat(_used_24[127..13], lit(1, width: 1), _used_24[11..0]), _used_24))
    _used_27 = cat(
      mux(ram_rwl[13], cat(_used_26[127..14], lit(1, width: 1), _used_26[12..0]), _used_26)[127..14],
      tte_ubit,
      mux(ram_rwl[13], cat(_used_26[127..14], lit(1, width: 1), _used_26[12..0]), _used_26)[12..0]
    )
    _used_28 = mux(ram_wwl[13], _used_27, mux(ram_rwl[13], cat(_used_26[127..14], lit(1, width: 1), _used_26[12..0]), _used_26))
    _used_29 = cat(
      mux(ram_rwl[14], cat(_used_28[127..15], lit(1, width: 1), _used_28[13..0]), _used_28)[127..15],
      tte_ubit,
      mux(ram_rwl[14], cat(_used_28[127..15], lit(1, width: 1), _used_28[13..0]), _used_28)[13..0]
    )
    _used_30 = mux(ram_wwl[14], _used_29, mux(ram_rwl[14], cat(_used_28[127..15], lit(1, width: 1), _used_28[13..0]), _used_28))
    _used_31 = cat(
      mux(ram_rwl[15], cat(_used_30[127..16], lit(1, width: 1), _used_30[14..0]), _used_30)[127..16],
      tte_ubit,
      mux(ram_rwl[15], cat(_used_30[127..16], lit(1, width: 1), _used_30[14..0]), _used_30)[14..0]
    )
    _used_32 = mux(ram_wwl[15], _used_31, mux(ram_rwl[15], cat(_used_30[127..16], lit(1, width: 1), _used_30[14..0]), _used_30))
    _used_33 = cat(
      mux(ram_rwl[16], cat(_used_32[127..17], lit(1, width: 1), _used_32[15..0]), _used_32)[127..17],
      tte_ubit,
      mux(ram_rwl[16], cat(_used_32[127..17], lit(1, width: 1), _used_32[15..0]), _used_32)[15..0]
    )
    _used_34 = mux(ram_wwl[16], _used_33, mux(ram_rwl[16], cat(_used_32[127..17], lit(1, width: 1), _used_32[15..0]), _used_32))
    _used_35 = cat(
      mux(ram_rwl[17], cat(_used_34[127..18], lit(1, width: 1), _used_34[16..0]), _used_34)[127..18],
      tte_ubit,
      mux(ram_rwl[17], cat(_used_34[127..18], lit(1, width: 1), _used_34[16..0]), _used_34)[16..0]
    )
    _used_36 = mux(ram_wwl[17], _used_35, mux(ram_rwl[17], cat(_used_34[127..18], lit(1, width: 1), _used_34[16..0]), _used_34))
    _used_37 = cat(
      mux(ram_rwl[18], cat(_used_36[127..19], lit(1, width: 1), _used_36[17..0]), _used_36)[127..19],
      tte_ubit,
      mux(ram_rwl[18], cat(_used_36[127..19], lit(1, width: 1), _used_36[17..0]), _used_36)[17..0]
    )
    _used_38 = mux(ram_wwl[18], _used_37, mux(ram_rwl[18], cat(_used_36[127..19], lit(1, width: 1), _used_36[17..0]), _used_36))
    _used_39 = cat(
      mux(ram_rwl[19], cat(_used_38[127..20], lit(1, width: 1), _used_38[18..0]), _used_38)[127..20],
      tte_ubit,
      mux(ram_rwl[19], cat(_used_38[127..20], lit(1, width: 1), _used_38[18..0]), _used_38)[18..0]
    )
    _used_40 = mux(ram_wwl[19], _used_39, mux(ram_rwl[19], cat(_used_38[127..20], lit(1, width: 1), _used_38[18..0]), _used_38))
    _used_41 = cat(
      mux(ram_rwl[20], cat(_used_40[127..21], lit(1, width: 1), _used_40[19..0]), _used_40)[127..21],
      tte_ubit,
      mux(ram_rwl[20], cat(_used_40[127..21], lit(1, width: 1), _used_40[19..0]), _used_40)[19..0]
    )
    _used_42 = mux(ram_wwl[20], _used_41, mux(ram_rwl[20], cat(_used_40[127..21], lit(1, width: 1), _used_40[19..0]), _used_40))
    _used_43 = cat(
      mux(ram_rwl[21], cat(_used_42[127..22], lit(1, width: 1), _used_42[20..0]), _used_42)[127..22],
      tte_ubit,
      mux(ram_rwl[21], cat(_used_42[127..22], lit(1, width: 1), _used_42[20..0]), _used_42)[20..0]
    )
    _used_44 = mux(ram_wwl[21], _used_43, mux(ram_rwl[21], cat(_used_42[127..22], lit(1, width: 1), _used_42[20..0]), _used_42))
    _used_45 = cat(
      mux(ram_rwl[22], cat(_used_44[127..23], lit(1, width: 1), _used_44[21..0]), _used_44)[127..23],
      tte_ubit,
      mux(ram_rwl[22], cat(_used_44[127..23], lit(1, width: 1), _used_44[21..0]), _used_44)[21..0]
    )
    _used_46 = mux(ram_wwl[22], _used_45, mux(ram_rwl[22], cat(_used_44[127..23], lit(1, width: 1), _used_44[21..0]), _used_44))
    _used_47 = cat(
      mux(ram_rwl[23], cat(_used_46[127..24], lit(1, width: 1), _used_46[22..0]), _used_46)[127..24],
      tte_ubit,
      mux(ram_rwl[23], cat(_used_46[127..24], lit(1, width: 1), _used_46[22..0]), _used_46)[22..0]
    )
    _used_48 = mux(ram_wwl[23], _used_47, mux(ram_rwl[23], cat(_used_46[127..24], lit(1, width: 1), _used_46[22..0]), _used_46))
    _used_49 = cat(
      mux(ram_rwl[24], cat(_used_48[127..25], lit(1, width: 1), _used_48[23..0]), _used_48)[127..25],
      tte_ubit,
      mux(ram_rwl[24], cat(_used_48[127..25], lit(1, width: 1), _used_48[23..0]), _used_48)[23..0]
    )
    _used_50 = mux(ram_wwl[24], _used_49, mux(ram_rwl[24], cat(_used_48[127..25], lit(1, width: 1), _used_48[23..0]), _used_48))
    _used_51 = cat(
      mux(ram_rwl[25], cat(_used_50[127..26], lit(1, width: 1), _used_50[24..0]), _used_50)[127..26],
      tte_ubit,
      mux(ram_rwl[25], cat(_used_50[127..26], lit(1, width: 1), _used_50[24..0]), _used_50)[24..0]
    )
    _used_52 = mux(ram_wwl[25], _used_51, mux(ram_rwl[25], cat(_used_50[127..26], lit(1, width: 1), _used_50[24..0]), _used_50))
    _used_53 = cat(
      mux(ram_rwl[26], cat(_used_52[127..27], lit(1, width: 1), _used_52[25..0]), _used_52)[127..27],
      tte_ubit,
      mux(ram_rwl[26], cat(_used_52[127..27], lit(1, width: 1), _used_52[25..0]), _used_52)[25..0]
    )
    _used_54 = mux(ram_wwl[26], _used_53, mux(ram_rwl[26], cat(_used_52[127..27], lit(1, width: 1), _used_52[25..0]), _used_52))
    _used_55 = cat(
      mux(ram_rwl[27], cat(_used_54[127..28], lit(1, width: 1), _used_54[26..0]), _used_54)[127..28],
      tte_ubit,
      mux(ram_rwl[27], cat(_used_54[127..28], lit(1, width: 1), _used_54[26..0]), _used_54)[26..0]
    )
    _used_56 = mux(ram_wwl[27], _used_55, mux(ram_rwl[27], cat(_used_54[127..28], lit(1, width: 1), _used_54[26..0]), _used_54))
    _used_57 = cat(
      mux(ram_rwl[28], cat(_used_56[127..29], lit(1, width: 1), _used_56[27..0]), _used_56)[127..29],
      tte_ubit,
      mux(ram_rwl[28], cat(_used_56[127..29], lit(1, width: 1), _used_56[27..0]), _used_56)[27..0]
    )
    _used_58 = mux(ram_wwl[28], _used_57, mux(ram_rwl[28], cat(_used_56[127..29], lit(1, width: 1), _used_56[27..0]), _used_56))
    _used_59 = cat(
      mux(ram_rwl[29], cat(_used_58[127..30], lit(1, width: 1), _used_58[28..0]), _used_58)[127..30],
      tte_ubit,
      mux(ram_rwl[29], cat(_used_58[127..30], lit(1, width: 1), _used_58[28..0]), _used_58)[28..0]
    )
    _used_60 = mux(ram_wwl[29], _used_59, mux(ram_rwl[29], cat(_used_58[127..30], lit(1, width: 1), _used_58[28..0]), _used_58))
    _used_61 = cat(
      mux(ram_rwl[30], cat(_used_60[127..31], lit(1, width: 1), _used_60[29..0]), _used_60)[127..31],
      tte_ubit,
      mux(ram_rwl[30], cat(_used_60[127..31], lit(1, width: 1), _used_60[29..0]), _used_60)[29..0]
    )
    _used_62 = mux(ram_wwl[30], _used_61, mux(ram_rwl[30], cat(_used_60[127..31], lit(1, width: 1), _used_60[29..0]), _used_60))
    _used_63 = cat(
      mux(ram_rwl[31], cat(_used_62[127..32], lit(1, width: 1), _used_62[30..0]), _used_62)[127..32],
      tte_ubit,
      mux(ram_rwl[31], cat(_used_62[127..32], lit(1, width: 1), _used_62[30..0]), _used_62)[30..0]
    )
    _used_64 = mux(ram_wwl[31], _used_63, mux(ram_rwl[31], cat(_used_62[127..32], lit(1, width: 1), _used_62[30..0]), _used_62))
    _used_65 = cat(
      mux(ram_rwl[32], cat(_used_64[127..33], lit(1, width: 1), _used_64[31..0]), _used_64)[127..33],
      tte_ubit,
      mux(ram_rwl[32], cat(_used_64[127..33], lit(1, width: 1), _used_64[31..0]), _used_64)[31..0]
    )
    _used_66 = mux(ram_wwl[32], _used_65, mux(ram_rwl[32], cat(_used_64[127..33], lit(1, width: 1), _used_64[31..0]), _used_64))
    _used_67 = cat(
      mux(ram_rwl[33], cat(_used_66[127..34], lit(1, width: 1), _used_66[32..0]), _used_66)[127..34],
      tte_ubit,
      mux(ram_rwl[33], cat(_used_66[127..34], lit(1, width: 1), _used_66[32..0]), _used_66)[32..0]
    )
    _used_68 = mux(ram_wwl[33], _used_67, mux(ram_rwl[33], cat(_used_66[127..34], lit(1, width: 1), _used_66[32..0]), _used_66))
    _used_69 = cat(
      mux(ram_rwl[34], cat(_used_68[127..35], lit(1, width: 1), _used_68[33..0]), _used_68)[127..35],
      tte_ubit,
      mux(ram_rwl[34], cat(_used_68[127..35], lit(1, width: 1), _used_68[33..0]), _used_68)[33..0]
    )
    _used_70 = mux(ram_wwl[34], _used_69, mux(ram_rwl[34], cat(_used_68[127..35], lit(1, width: 1), _used_68[33..0]), _used_68))
    _used_71 = cat(
      mux(ram_rwl[35], cat(_used_70[127..36], lit(1, width: 1), _used_70[34..0]), _used_70)[127..36],
      tte_ubit,
      mux(ram_rwl[35], cat(_used_70[127..36], lit(1, width: 1), _used_70[34..0]), _used_70)[34..0]
    )
    _used_72 = mux(ram_wwl[35], _used_71, mux(ram_rwl[35], cat(_used_70[127..36], lit(1, width: 1), _used_70[34..0]), _used_70))
    _used_73 = cat(
      mux(ram_rwl[36], cat(_used_72[127..37], lit(1, width: 1), _used_72[35..0]), _used_72)[127..37],
      tte_ubit,
      mux(ram_rwl[36], cat(_used_72[127..37], lit(1, width: 1), _used_72[35..0]), _used_72)[35..0]
    )
    _used_74 = mux(ram_wwl[36], _used_73, mux(ram_rwl[36], cat(_used_72[127..37], lit(1, width: 1), _used_72[35..0]), _used_72))
    _used_75 = cat(
      mux(ram_rwl[37], cat(_used_74[127..38], lit(1, width: 1), _used_74[36..0]), _used_74)[127..38],
      tte_ubit,
      mux(ram_rwl[37], cat(_used_74[127..38], lit(1, width: 1), _used_74[36..0]), _used_74)[36..0]
    )
    _used_76 = mux(ram_wwl[37], _used_75, mux(ram_rwl[37], cat(_used_74[127..38], lit(1, width: 1), _used_74[36..0]), _used_74))
    _used_77 = cat(
      mux(ram_rwl[38], cat(_used_76[127..39], lit(1, width: 1), _used_76[37..0]), _used_76)[127..39],
      tte_ubit,
      mux(ram_rwl[38], cat(_used_76[127..39], lit(1, width: 1), _used_76[37..0]), _used_76)[37..0]
    )
    _used_78 = mux(ram_wwl[38], _used_77, mux(ram_rwl[38], cat(_used_76[127..39], lit(1, width: 1), _used_76[37..0]), _used_76))
    _used_79 = cat(
      mux(ram_rwl[39], cat(_used_78[127..40], lit(1, width: 1), _used_78[38..0]), _used_78)[127..40],
      tte_ubit,
      mux(ram_rwl[39], cat(_used_78[127..40], lit(1, width: 1), _used_78[38..0]), _used_78)[38..0]
    )
    _used_80 = mux(ram_wwl[39], _used_79, mux(ram_rwl[39], cat(_used_78[127..40], lit(1, width: 1), _used_78[38..0]), _used_78))
    _used_81 = cat(
      mux(ram_rwl[40], cat(_used_80[127..41], lit(1, width: 1), _used_80[39..0]), _used_80)[127..41],
      tte_ubit,
      mux(ram_rwl[40], cat(_used_80[127..41], lit(1, width: 1), _used_80[39..0]), _used_80)[39..0]
    )
    _used_82 = mux(ram_wwl[40], _used_81, mux(ram_rwl[40], cat(_used_80[127..41], lit(1, width: 1), _used_80[39..0]), _used_80))
    _used_83 = cat(
      mux(ram_rwl[41], cat(_used_82[127..42], lit(1, width: 1), _used_82[40..0]), _used_82)[127..42],
      tte_ubit,
      mux(ram_rwl[41], cat(_used_82[127..42], lit(1, width: 1), _used_82[40..0]), _used_82)[40..0]
    )
    _used_84 = mux(ram_wwl[41], _used_83, mux(ram_rwl[41], cat(_used_82[127..42], lit(1, width: 1), _used_82[40..0]), _used_82))
    _used_85 = cat(
      mux(ram_rwl[42], cat(_used_84[127..43], lit(1, width: 1), _used_84[41..0]), _used_84)[127..43],
      tte_ubit,
      mux(ram_rwl[42], cat(_used_84[127..43], lit(1, width: 1), _used_84[41..0]), _used_84)[41..0]
    )
    _used_86 = mux(ram_wwl[42], _used_85, mux(ram_rwl[42], cat(_used_84[127..43], lit(1, width: 1), _used_84[41..0]), _used_84))
    _used_87 = cat(
      mux(ram_rwl[43], cat(_used_86[127..44], lit(1, width: 1), _used_86[42..0]), _used_86)[127..44],
      tte_ubit,
      mux(ram_rwl[43], cat(_used_86[127..44], lit(1, width: 1), _used_86[42..0]), _used_86)[42..0]
    )
    _used_88 = mux(ram_wwl[43], _used_87, mux(ram_rwl[43], cat(_used_86[127..44], lit(1, width: 1), _used_86[42..0]), _used_86))
    _used_89 = cat(
      mux(ram_rwl[44], cat(_used_88[127..45], lit(1, width: 1), _used_88[43..0]), _used_88)[127..45],
      tte_ubit,
      mux(ram_rwl[44], cat(_used_88[127..45], lit(1, width: 1), _used_88[43..0]), _used_88)[43..0]
    )
    _used_90 = mux(ram_wwl[44], _used_89, mux(ram_rwl[44], cat(_used_88[127..45], lit(1, width: 1), _used_88[43..0]), _used_88))
    _used_91 = cat(
      mux(ram_rwl[45], cat(_used_90[127..46], lit(1, width: 1), _used_90[44..0]), _used_90)[127..46],
      tte_ubit,
      mux(ram_rwl[45], cat(_used_90[127..46], lit(1, width: 1), _used_90[44..0]), _used_90)[44..0]
    )
    _used_92 = mux(ram_wwl[45], _used_91, mux(ram_rwl[45], cat(_used_90[127..46], lit(1, width: 1), _used_90[44..0]), _used_90))
    _used_93 = cat(
      mux(ram_rwl[46], cat(_used_92[127..47], lit(1, width: 1), _used_92[45..0]), _used_92)[127..47],
      tte_ubit,
      mux(ram_rwl[46], cat(_used_92[127..47], lit(1, width: 1), _used_92[45..0]), _used_92)[45..0]
    )
    _used_94 = mux(ram_wwl[46], _used_93, mux(ram_rwl[46], cat(_used_92[127..47], lit(1, width: 1), _used_92[45..0]), _used_92))
    _used_95 = cat(
      mux(ram_rwl[47], cat(_used_94[127..48], lit(1, width: 1), _used_94[46..0]), _used_94)[127..48],
      tte_ubit,
      mux(ram_rwl[47], cat(_used_94[127..48], lit(1, width: 1), _used_94[46..0]), _used_94)[46..0]
    )
    _used_96 = mux(ram_wwl[47], _used_95, mux(ram_rwl[47], cat(_used_94[127..48], lit(1, width: 1), _used_94[46..0]), _used_94))
    _used_97 = cat(
      mux(ram_rwl[48], cat(_used_96[127..49], lit(1, width: 1), _used_96[47..0]), _used_96)[127..49],
      tte_ubit,
      mux(ram_rwl[48], cat(_used_96[127..49], lit(1, width: 1), _used_96[47..0]), _used_96)[47..0]
    )
    _used_98 = mux(ram_wwl[48], _used_97, mux(ram_rwl[48], cat(_used_96[127..49], lit(1, width: 1), _used_96[47..0]), _used_96))
    _used_99 = cat(
      mux(ram_rwl[49], cat(_used_98[127..50], lit(1, width: 1), _used_98[48..0]), _used_98)[127..50],
      tte_ubit,
      mux(ram_rwl[49], cat(_used_98[127..50], lit(1, width: 1), _used_98[48..0]), _used_98)[48..0]
    )
    _used_100 = mux(ram_wwl[49], _used_99, mux(ram_rwl[49], cat(_used_98[127..50], lit(1, width: 1), _used_98[48..0]), _used_98))
    _used_101 = mux(ram_rwl[50], cat(_used_100[127..51], lit(1, width: 1), _used_100[49..0]), _used_100)[127..51]
    _used_102 = cat(
      _used_101, tte_ubit,
      mux(ram_rwl[50], cat(_used_100[127..51], lit(1, width: 1), _used_100[49..0]), _used_100)[49..0]
    )
    _used_103 = mux(ram_wwl[50], _used_102, mux(ram_rwl[50], cat(_used_100[127..51], lit(1, width: 1), _used_100[49..0]), _used_100))
    _used_104 = mux(ram_rwl[51], cat(_used_103[127..52], lit(1, width: 1), _used_103[50..0]), _used_103)[127..52]
    _used_105 = cat(
      _used_104, tte_ubit,
      mux(ram_rwl[51], cat(_used_103[127..52], lit(1, width: 1), _used_103[50..0]), _used_103)[50..0]
    )
    _used_106 = mux(ram_wwl[51], _used_105, mux(ram_rwl[51], cat(_used_103[127..52], lit(1, width: 1), _used_103[50..0]), _used_103))
    _used_107 = mux(ram_rwl[52], cat(_used_106[127..53], lit(1, width: 1), _used_106[51..0]), _used_106)[127..53]
    _used_108 = cat(
      _used_107, tte_ubit,
      mux(ram_rwl[52], cat(_used_106[127..53], lit(1, width: 1), _used_106[51..0]), _used_106)[51..0]
    )
    _used_109 = mux(ram_wwl[52], _used_108, mux(ram_rwl[52], cat(_used_106[127..53], lit(1, width: 1), _used_106[51..0]), _used_106))
    _used_110 = mux(ram_rwl[53], cat(_used_109[127..54], lit(1, width: 1), _used_109[52..0]), _used_109)[127..54]
    _used_111 = cat(
      _used_110, tte_ubit,
      mux(ram_rwl[53], cat(_used_109[127..54], lit(1, width: 1), _used_109[52..0]), _used_109)[52..0]
    )
    _used_112 = mux(ram_wwl[53], _used_111, mux(ram_rwl[53], cat(_used_109[127..54], lit(1, width: 1), _used_109[52..0]), _used_109))
    _used_113 = mux(ram_rwl[54], cat(_used_112[127..55], lit(1, width: 1), _used_112[53..0]), _used_112)[127..55]
    _used_114 = cat(
      _used_113, tte_ubit,
      mux(ram_rwl[54], cat(_used_112[127..55], lit(1, width: 1), _used_112[53..0]), _used_112)[53..0]
    )
    _used_115 = mux(ram_wwl[54], _used_114, mux(ram_rwl[54], cat(_used_112[127..55], lit(1, width: 1), _used_112[53..0]), _used_112))
    _used_116 = mux(ram_rwl[55], cat(_used_115[127..56], lit(1, width: 1), _used_115[54..0]), _used_115)[127..56]
    _used_117 = cat(
      _used_116, tte_ubit,
      mux(ram_rwl[55], cat(_used_115[127..56], lit(1, width: 1), _used_115[54..0]), _used_115)[54..0]
    )
    _used_118 = mux(ram_wwl[55], _used_117, mux(ram_rwl[55], cat(_used_115[127..56], lit(1, width: 1), _used_115[54..0]), _used_115))
    _used_119 = mux(ram_rwl[56], cat(_used_118[127..57], lit(1, width: 1), _used_118[55..0]), _used_118)[127..57]
    _used_120 = cat(
      _used_119, tte_ubit,
      mux(ram_rwl[56], cat(_used_118[127..57], lit(1, width: 1), _used_118[55..0]), _used_118)[55..0]
    )
    _used_121 = mux(ram_wwl[56], _used_120, mux(ram_rwl[56], cat(_used_118[127..57], lit(1, width: 1), _used_118[55..0]), _used_118))
    _used_122 = mux(ram_rwl[57], cat(_used_121[127..58], lit(1, width: 1), _used_121[56..0]), _used_121)[127..58]
    _used_123 = cat(
      _used_122, tte_ubit,
      mux(ram_rwl[57], cat(_used_121[127..58], lit(1, width: 1), _used_121[56..0]), _used_121)[56..0]
    )
    _used_124 = mux(ram_wwl[57], _used_123, mux(ram_rwl[57], cat(_used_121[127..58], lit(1, width: 1), _used_121[56..0]), _used_121))
    _used_125 = mux(ram_rwl[58], cat(_used_124[127..59], lit(1, width: 1), _used_124[57..0]), _used_124)[127..59]
    _used_126 = cat(
      _used_125, tte_ubit,
      mux(ram_rwl[58], cat(_used_124[127..59], lit(1, width: 1), _used_124[57..0]), _used_124)[57..0]
    )
    _used_127 = mux(ram_wwl[58], _used_126, mux(ram_rwl[58], cat(_used_124[127..59], lit(1, width: 1), _used_124[57..0]), _used_124))
    _used_128 = mux(ram_rwl[59], cat(_used_127[127..60], lit(1, width: 1), _used_127[58..0]), _used_127)[127..60]
    _used_129 = cat(
      _used_128, tte_ubit,
      mux(ram_rwl[59], cat(_used_127[127..60], lit(1, width: 1), _used_127[58..0]), _used_127)[58..0]
    )
    _used_130 = mux(ram_wwl[59], _used_129, mux(ram_rwl[59], cat(_used_127[127..60], lit(1, width: 1), _used_127[58..0]), _used_127))
    _used_131 = mux(ram_rwl[60], cat(_used_130[127..61], lit(1, width: 1), _used_130[59..0]), _used_130)[127..61]
    _used_132 = cat(
      _used_131, tte_ubit,
      mux(ram_rwl[60], cat(_used_130[127..61], lit(1, width: 1), _used_130[59..0]), _used_130)[59..0]
    )
    _used_133 = mux(ram_wwl[60], _used_132, mux(ram_rwl[60], cat(_used_130[127..61], lit(1, width: 1), _used_130[59..0]), _used_130))
    _used_134 = mux(ram_rwl[61], cat(_used_133[127..62], lit(1, width: 1), _used_133[60..0]), _used_133)[127..62]
    _used_135 = cat(
      _used_134, tte_ubit,
      mux(ram_rwl[61], cat(_used_133[127..62], lit(1, width: 1), _used_133[60..0]), _used_133)[60..0]
    )
    _used_136 = mux(ram_wwl[61], _used_135, mux(ram_rwl[61], cat(_used_133[127..62], lit(1, width: 1), _used_133[60..0]), _used_133))
    _used_137 = mux(ram_rwl[62], cat(_used_136[127..63], lit(1, width: 1), _used_136[61..0]), _used_136)[127..63]
    _used_138 = cat(
      _used_137, tte_ubit,
      mux(ram_rwl[62], cat(_used_136[127..63], lit(1, width: 1), _used_136[61..0]), _used_136)[61..0]
    )
    _used_139 = mux(ram_wwl[62], _used_138, mux(ram_rwl[62], cat(_used_136[127..63], lit(1, width: 1), _used_136[61..0]), _used_136))
    _used_140 = mux(ram_rwl[63], cat(_used_139[127..64], lit(1, width: 1), _used_139[62..0]), _used_139)[127..64]
    _used_141 = cat(
      _used_140, tte_ubit,
      mux(ram_rwl[63], cat(_used_139[127..64], lit(1, width: 1), _used_139[62..0]), _used_139)[62..0]
    )
    _used_142 = mux(ram_wwl[63], _used_141, mux(ram_rwl[63], cat(_used_139[127..64], lit(1, width: 1), _used_139[62..0]), _used_139))
    _used_143 = mux(ram_rwl[64], cat(_used_142[127..65], lit(1, width: 1), _used_142[63..0]), _used_142)[127..65]
    _used_144 = cat(
      _used_143, tte_ubit,
      mux(ram_rwl[64], cat(_used_142[127..65], lit(1, width: 1), _used_142[63..0]), _used_142)[63..0]
    )
    _used_145 = mux(ram_wwl[64], _used_144, mux(ram_rwl[64], cat(_used_142[127..65], lit(1, width: 1), _used_142[63..0]), _used_142))
    _used_146 = mux(ram_rwl[65], cat(_used_145[127..66], lit(1, width: 1), _used_145[64..0]), _used_145)[127..66]
    _used_147 = cat(
      _used_146, tte_ubit,
      mux(ram_rwl[65], cat(_used_145[127..66], lit(1, width: 1), _used_145[64..0]), _used_145)[64..0]
    )
    _used_148 = mux(ram_wwl[65], _used_147, mux(ram_rwl[65], cat(_used_145[127..66], lit(1, width: 1), _used_145[64..0]), _used_145))
    _used_149 = mux(ram_rwl[66], cat(_used_148[127..67], lit(1, width: 1), _used_148[65..0]), _used_148)[127..67]
    _used_150 = cat(
      _used_149, tte_ubit,
      mux(ram_rwl[66], cat(_used_148[127..67], lit(1, width: 1), _used_148[65..0]), _used_148)[65..0]
    )
    _used_151 = mux(ram_wwl[66], _used_150, mux(ram_rwl[66], cat(_used_148[127..67], lit(1, width: 1), _used_148[65..0]), _used_148))
    _used_152 = mux(ram_rwl[67], cat(_used_151[127..68], lit(1, width: 1), _used_151[66..0]), _used_151)[127..68]
    _used_153 = cat(
      _used_152, tte_ubit,
      mux(ram_rwl[67], cat(_used_151[127..68], lit(1, width: 1), _used_151[66..0]), _used_151)[66..0]
    )
    _used_154 = mux(ram_wwl[67], _used_153, mux(ram_rwl[67], cat(_used_151[127..68], lit(1, width: 1), _used_151[66..0]), _used_151))
    _used_155 = mux(ram_rwl[68], cat(_used_154[127..69], lit(1, width: 1), _used_154[67..0]), _used_154)[127..69]
    _used_156 = cat(
      _used_155, tte_ubit,
      mux(ram_rwl[68], cat(_used_154[127..69], lit(1, width: 1), _used_154[67..0]), _used_154)[67..0]
    )
    _used_157 = mux(ram_wwl[68], _used_156, mux(ram_rwl[68], cat(_used_154[127..69], lit(1, width: 1), _used_154[67..0]), _used_154))
    _used_158 = mux(ram_rwl[69], cat(_used_157[127..70], lit(1, width: 1), _used_157[68..0]), _used_157)[127..70]
    _used_159 = cat(
      _used_158, tte_ubit,
      mux(ram_rwl[69], cat(_used_157[127..70], lit(1, width: 1), _used_157[68..0]), _used_157)[68..0]
    )
    _used_160 = mux(ram_wwl[69], _used_159, mux(ram_rwl[69], cat(_used_157[127..70], lit(1, width: 1), _used_157[68..0]), _used_157))
    _used_161 = mux(ram_rwl[70], cat(_used_160[127..71], lit(1, width: 1), _used_160[69..0]), _used_160)[127..71]
    _used_162 = cat(
      _used_161, tte_ubit,
      mux(ram_rwl[70], cat(_used_160[127..71], lit(1, width: 1), _used_160[69..0]), _used_160)[69..0]
    )
    _used_163 = mux(ram_wwl[70], _used_162, mux(ram_rwl[70], cat(_used_160[127..71], lit(1, width: 1), _used_160[69..0]), _used_160))
    _used_164 = mux(ram_rwl[71], cat(_used_163[127..72], lit(1, width: 1), _used_163[70..0]), _used_163)[127..72]
    _used_165 = cat(
      _used_164, tte_ubit,
      mux(ram_rwl[71], cat(_used_163[127..72], lit(1, width: 1), _used_163[70..0]), _used_163)[70..0]
    )
    _used_166 = mux(ram_wwl[71], _used_165, mux(ram_rwl[71], cat(_used_163[127..72], lit(1, width: 1), _used_163[70..0]), _used_163))
    _used_167 = mux(ram_rwl[72], cat(_used_166[127..73], lit(1, width: 1), _used_166[71..0]), _used_166)[127..73]
    _used_168 = cat(
      _used_167, tte_ubit,
      mux(ram_rwl[72], cat(_used_166[127..73], lit(1, width: 1), _used_166[71..0]), _used_166)[71..0]
    )
    _used_169 = mux(ram_wwl[72], _used_168, mux(ram_rwl[72], cat(_used_166[127..73], lit(1, width: 1), _used_166[71..0]), _used_166))
    _used_170 = mux(ram_rwl[73], cat(_used_169[127..74], lit(1, width: 1), _used_169[72..0]), _used_169)[127..74]
    _used_171 = cat(
      _used_170, tte_ubit,
      mux(ram_rwl[73], cat(_used_169[127..74], lit(1, width: 1), _used_169[72..0]), _used_169)[72..0]
    )
    _used_172 = mux(ram_wwl[73], _used_171, mux(ram_rwl[73], cat(_used_169[127..74], lit(1, width: 1), _used_169[72..0]), _used_169))
    _used_173 = mux(ram_rwl[74], cat(_used_172[127..75], lit(1, width: 1), _used_172[73..0]), _used_172)[127..75]
    _used_174 = cat(
      _used_173, tte_ubit,
      mux(ram_rwl[74], cat(_used_172[127..75], lit(1, width: 1), _used_172[73..0]), _used_172)[73..0]
    )
    _used_175 = mux(ram_wwl[74], _used_174, mux(ram_rwl[74], cat(_used_172[127..75], lit(1, width: 1), _used_172[73..0]), _used_172))
    _used_176 = mux(ram_rwl[75], cat(_used_175[127..76], lit(1, width: 1), _used_175[74..0]), _used_175)[127..76]
    _used_177 = cat(
      _used_176, tte_ubit,
      mux(ram_rwl[75], cat(_used_175[127..76], lit(1, width: 1), _used_175[74..0]), _used_175)[74..0]
    )
    _used_178 = mux(ram_wwl[75], _used_177, mux(ram_rwl[75], cat(_used_175[127..76], lit(1, width: 1), _used_175[74..0]), _used_175))
    _used_179 = mux(ram_rwl[76], cat(_used_178[127..77], lit(1, width: 1), _used_178[75..0]), _used_178)[127..77]
    _used_180 = cat(
      _used_179, tte_ubit,
      mux(ram_rwl[76], cat(_used_178[127..77], lit(1, width: 1), _used_178[75..0]), _used_178)[75..0]
    )
    _used_181 = mux(ram_wwl[76], _used_180, mux(ram_rwl[76], cat(_used_178[127..77], lit(1, width: 1), _used_178[75..0]), _used_178))
    _used_182 = mux(ram_rwl[77], cat(_used_181[127..78], lit(1, width: 1), _used_181[76..0]), _used_181)[127..78]
    _used_183 = cat(
      _used_182, tte_ubit,
      mux(ram_rwl[77], cat(_used_181[127..78], lit(1, width: 1), _used_181[76..0]), _used_181)[76..0]
    )
    _used_184 = mux(ram_wwl[77], _used_183, mux(ram_rwl[77], cat(_used_181[127..78], lit(1, width: 1), _used_181[76..0]), _used_181))
    _used_185 = mux(ram_rwl[78], cat(_used_184[127..79], lit(1, width: 1), _used_184[77..0]), _used_184)[127..79]
    _used_186 = cat(
      _used_185, tte_ubit,
      mux(ram_rwl[78], cat(_used_184[127..79], lit(1, width: 1), _used_184[77..0]), _used_184)[77..0]
    )
    _used_187 = mux(ram_wwl[78], _used_186, mux(ram_rwl[78], cat(_used_184[127..79], lit(1, width: 1), _used_184[77..0]), _used_184))
    _used_188 = mux(ram_rwl[79], cat(_used_187[127..80], lit(1, width: 1), _used_187[78..0]), _used_187)[127..80]
    _used_189 = cat(
      _used_188, tte_ubit,
      mux(ram_rwl[79], cat(_used_187[127..80], lit(1, width: 1), _used_187[78..0]), _used_187)[78..0]
    )
    _used_190 = mux(ram_wwl[79], _used_189, mux(ram_rwl[79], cat(_used_187[127..80], lit(1, width: 1), _used_187[78..0]), _used_187))
    _used_191 = mux(ram_rwl[80], cat(_used_190[127..81], lit(1, width: 1), _used_190[79..0]), _used_190)[127..81]
    _used_192 = cat(
      _used_191, tte_ubit,
      mux(ram_rwl[80], cat(_used_190[127..81], lit(1, width: 1), _used_190[79..0]), _used_190)[79..0]
    )
    _used_193 = mux(ram_wwl[80], _used_192, mux(ram_rwl[80], cat(_used_190[127..81], lit(1, width: 1), _used_190[79..0]), _used_190))
    _used_194 = mux(ram_rwl[81], cat(_used_193[127..82], lit(1, width: 1), _used_193[80..0]), _used_193)[127..82]
    _used_195 = cat(
      _used_194, tte_ubit,
      mux(ram_rwl[81], cat(_used_193[127..82], lit(1, width: 1), _used_193[80..0]), _used_193)[80..0]
    )
    _used_196 = mux(ram_wwl[81], _used_195, mux(ram_rwl[81], cat(_used_193[127..82], lit(1, width: 1), _used_193[80..0]), _used_193))
    _used_197 = mux(ram_rwl[82], cat(_used_196[127..83], lit(1, width: 1), _used_196[81..0]), _used_196)[127..83]
    _used_198 = cat(
      _used_197, tte_ubit,
      mux(ram_rwl[82], cat(_used_196[127..83], lit(1, width: 1), _used_196[81..0]), _used_196)[81..0]
    )
    _used_199 = mux(ram_wwl[82], _used_198, mux(ram_rwl[82], cat(_used_196[127..83], lit(1, width: 1), _used_196[81..0]), _used_196))
    _used_200 = mux(ram_rwl[83], cat(_used_199[127..84], lit(1, width: 1), _used_199[82..0]), _used_199)[127..84]
    _used_201 = cat(
      _used_200, tte_ubit,
      mux(ram_rwl[83], cat(_used_199[127..84], lit(1, width: 1), _used_199[82..0]), _used_199)[82..0]
    )
    _used_202 = mux(ram_wwl[83], _used_201, mux(ram_rwl[83], cat(_used_199[127..84], lit(1, width: 1), _used_199[82..0]), _used_199))
    _used_203 = mux(ram_rwl[84], cat(_used_202[127..85], lit(1, width: 1), _used_202[83..0]), _used_202)[127..85]
    _used_204 = cat(
      _used_203, tte_ubit,
      mux(ram_rwl[84], cat(_used_202[127..85], lit(1, width: 1), _used_202[83..0]), _used_202)[83..0]
    )
    _used_205 = mux(ram_wwl[84], _used_204, mux(ram_rwl[84], cat(_used_202[127..85], lit(1, width: 1), _used_202[83..0]), _used_202))
    _used_206 = mux(ram_rwl[85], cat(_used_205[127..86], lit(1, width: 1), _used_205[84..0]), _used_205)[127..86]
    _used_207 = cat(
      _used_206, tte_ubit,
      mux(ram_rwl[85], cat(_used_205[127..86], lit(1, width: 1), _used_205[84..0]), _used_205)[84..0]
    )
    _used_208 = mux(ram_wwl[85], _used_207, mux(ram_rwl[85], cat(_used_205[127..86], lit(1, width: 1), _used_205[84..0]), _used_205))
    _used_209 = mux(ram_rwl[86], cat(_used_208[127..87], lit(1, width: 1), _used_208[85..0]), _used_208)[127..87]
    _used_210 = cat(
      _used_209, tte_ubit,
      mux(ram_rwl[86], cat(_used_208[127..87], lit(1, width: 1), _used_208[85..0]), _used_208)[85..0]
    )
    _used_211 = mux(ram_wwl[86], _used_210, mux(ram_rwl[86], cat(_used_208[127..87], lit(1, width: 1), _used_208[85..0]), _used_208))
    _used_212 = mux(ram_rwl[87], cat(_used_211[127..88], lit(1, width: 1), _used_211[86..0]), _used_211)[127..88]
    _used_213 = cat(
      _used_212, tte_ubit,
      mux(ram_rwl[87], cat(_used_211[127..88], lit(1, width: 1), _used_211[86..0]), _used_211)[86..0]
    )
    _used_214 = mux(ram_wwl[87], _used_213, mux(ram_rwl[87], cat(_used_211[127..88], lit(1, width: 1), _used_211[86..0]), _used_211))
    _used_215 = mux(ram_rwl[88], cat(_used_214[127..89], lit(1, width: 1), _used_214[87..0]), _used_214)[127..89]
    _used_216 = cat(
      _used_215, tte_ubit,
      mux(ram_rwl[88], cat(_used_214[127..89], lit(1, width: 1), _used_214[87..0]), _used_214)[87..0]
    )
    _used_217 = mux(ram_wwl[88], _used_216, mux(ram_rwl[88], cat(_used_214[127..89], lit(1, width: 1), _used_214[87..0]), _used_214))
    _used_218 = mux(ram_rwl[89], cat(_used_217[127..90], lit(1, width: 1), _used_217[88..0]), _used_217)[127..90]
    _used_219 = cat(
      _used_218, tte_ubit,
      mux(ram_rwl[89], cat(_used_217[127..90], lit(1, width: 1), _used_217[88..0]), _used_217)[88..0]
    )
    _used_220 = mux(ram_wwl[89], _used_219, mux(ram_rwl[89], cat(_used_217[127..90], lit(1, width: 1), _used_217[88..0]), _used_217))
    _used_221 = mux(ram_rwl[90], cat(_used_220[127..91], lit(1, width: 1), _used_220[89..0]), _used_220)[127..91]
    _used_222 = cat(
      _used_221, tte_ubit,
      mux(ram_rwl[90], cat(_used_220[127..91], lit(1, width: 1), _used_220[89..0]), _used_220)[89..0]
    )
    _used_223 = mux(ram_wwl[90], _used_222, mux(ram_rwl[90], cat(_used_220[127..91], lit(1, width: 1), _used_220[89..0]), _used_220))
    _used_224 = mux(ram_rwl[91], cat(_used_223[127..92], lit(1, width: 1), _used_223[90..0]), _used_223)[127..92]
    _used_225 = cat(
      _used_224, tte_ubit,
      mux(ram_rwl[91], cat(_used_223[127..92], lit(1, width: 1), _used_223[90..0]), _used_223)[90..0]
    )
    _used_226 = mux(ram_wwl[91], _used_225, mux(ram_rwl[91], cat(_used_223[127..92], lit(1, width: 1), _used_223[90..0]), _used_223))
    _used_227 = mux(ram_rwl[92], cat(_used_226[127..93], lit(1, width: 1), _used_226[91..0]), _used_226)[127..93]
    _used_228 = cat(
      _used_227, tte_ubit,
      mux(ram_rwl[92], cat(_used_226[127..93], lit(1, width: 1), _used_226[91..0]), _used_226)[91..0]
    )
    _used_229 = mux(ram_wwl[92], _used_228, mux(ram_rwl[92], cat(_used_226[127..93], lit(1, width: 1), _used_226[91..0]), _used_226))
    _used_230 = mux(ram_rwl[93], cat(_used_229[127..94], lit(1, width: 1), _used_229[92..0]), _used_229)[127..94]
    _used_231 = cat(
      _used_230, tte_ubit,
      mux(ram_rwl[93], cat(_used_229[127..94], lit(1, width: 1), _used_229[92..0]), _used_229)[92..0]
    )
    _used_232 = mux(ram_wwl[93], _used_231, mux(ram_rwl[93], cat(_used_229[127..94], lit(1, width: 1), _used_229[92..0]), _used_229))
    _used_233 = mux(ram_rwl[94], cat(_used_232[127..95], lit(1, width: 1), _used_232[93..0]), _used_232)[127..95]
    _used_234 = cat(
      _used_233, tte_ubit,
      mux(ram_rwl[94], cat(_used_232[127..95], lit(1, width: 1), _used_232[93..0]), _used_232)[93..0]
    )
    _used_235 = mux(ram_wwl[94], _used_234, mux(ram_rwl[94], cat(_used_232[127..95], lit(1, width: 1), _used_232[93..0]), _used_232))
    _used_236 = mux(ram_rwl[95], cat(_used_235[127..96], lit(1, width: 1), _used_235[94..0]), _used_235)[127..96]
    _used_237 = cat(
      _used_236, tte_ubit,
      mux(ram_rwl[95], cat(_used_235[127..96], lit(1, width: 1), _used_235[94..0]), _used_235)[94..0]
    )
    _used_238 = mux(ram_wwl[95], _used_237, mux(ram_rwl[95], cat(_used_235[127..96], lit(1, width: 1), _used_235[94..0]), _used_235))
    _used_239 = mux(ram_rwl[96], cat(_used_238[127..97], lit(1, width: 1), _used_238[95..0]), _used_238)[127..97]
    _used_240 = cat(
      _used_239, tte_ubit,
      mux(ram_rwl[96], cat(_used_238[127..97], lit(1, width: 1), _used_238[95..0]), _used_238)[95..0]
    )
    _used_241 = mux(ram_wwl[96], _used_240, mux(ram_rwl[96], cat(_used_238[127..97], lit(1, width: 1), _used_238[95..0]), _used_238))
    _used_242 = mux(ram_rwl[97], cat(_used_241[127..98], lit(1, width: 1), _used_241[96..0]), _used_241)[127..98]
    _used_243 = cat(
      _used_242, tte_ubit,
      mux(ram_rwl[97], cat(_used_241[127..98], lit(1, width: 1), _used_241[96..0]), _used_241)[96..0]
    )
    _used_244 = mux(ram_wwl[97], _used_243, mux(ram_rwl[97], cat(_used_241[127..98], lit(1, width: 1), _used_241[96..0]), _used_241))
    _used_245 = mux(ram_rwl[98], cat(_used_244[127..99], lit(1, width: 1), _used_244[97..0]), _used_244)[127..99]
    _used_246 = cat(
      _used_245, tte_ubit,
      mux(ram_rwl[98], cat(_used_244[127..99], lit(1, width: 1), _used_244[97..0]), _used_244)[97..0]
    )
    _used_247 = mux(ram_wwl[98], _used_246, mux(ram_rwl[98], cat(_used_244[127..99], lit(1, width: 1), _used_244[97..0]), _used_244))
    _used_248 = mux(ram_rwl[99], cat(_used_247[127..100], lit(1, width: 1), _used_247[98..0]), _used_247)[127..100]
    _used_249 = mux(ram_rwl[99], cat(_used_247[127..100], lit(1, width: 1), _used_247[98..0]), _used_247)[98..0]
    _used_250 = mux(ram_wwl[99], cat(_used_248, tte_ubit, _used_249), mux(ram_rwl[99], cat(_used_247[127..100], lit(1, width: 1), _used_247[98..0]), _used_247))
    _used_251 = mux(ram_rwl[100], cat(_used_250[127..101], lit(1, width: 1), _used_250[99..0]), _used_250)[127..101]
    _used_252 = mux(ram_rwl[100], cat(_used_250[127..101], lit(1, width: 1), _used_250[99..0]), _used_250)[99..0]
    _used_253 = mux(ram_wwl[100], cat(_used_251, tte_ubit, _used_252), mux(ram_rwl[100], cat(_used_250[127..101], lit(1, width: 1), _used_250[99..0]), _used_250))
    _used_254 = mux(ram_rwl[101], cat(_used_253[127..102], lit(1, width: 1), _used_253[100..0]), _used_253)[127..102]
    _used_255 = mux(ram_rwl[101], cat(_used_253[127..102], lit(1, width: 1), _used_253[100..0]), _used_253)[100..0]
    _used_256 = mux(ram_wwl[101], cat(_used_254, tte_ubit, _used_255), mux(ram_rwl[101], cat(_used_253[127..102], lit(1, width: 1), _used_253[100..0]), _used_253))
    _used_257 = mux(ram_rwl[102], cat(_used_256[127..103], lit(1, width: 1), _used_256[101..0]), _used_256)[127..103]
    _used_258 = mux(ram_rwl[102], cat(_used_256[127..103], lit(1, width: 1), _used_256[101..0]), _used_256)[101..0]
    _used_259 = mux(ram_wwl[102], cat(_used_257, tte_ubit, _used_258), mux(ram_rwl[102], cat(_used_256[127..103], lit(1, width: 1), _used_256[101..0]), _used_256))
    _used_260 = mux(ram_rwl[103], cat(_used_259[127..104], lit(1, width: 1), _used_259[102..0]), _used_259)[127..104]
    _used_261 = mux(ram_rwl[103], cat(_used_259[127..104], lit(1, width: 1), _used_259[102..0]), _used_259)[102..0]
    _used_262 = mux(ram_wwl[103], cat(_used_260, tte_ubit, _used_261), mux(ram_rwl[103], cat(_used_259[127..104], lit(1, width: 1), _used_259[102..0]), _used_259))
    _used_263 = mux(ram_rwl[104], cat(_used_262[127..105], lit(1, width: 1), _used_262[103..0]), _used_262)[127..105]
    _used_264 = mux(ram_rwl[104], cat(_used_262[127..105], lit(1, width: 1), _used_262[103..0]), _used_262)[103..0]
    _used_265 = mux(ram_wwl[104], cat(_used_263, tte_ubit, _used_264), mux(ram_rwl[104], cat(_used_262[127..105], lit(1, width: 1), _used_262[103..0]), _used_262))
    _used_266 = mux(ram_rwl[105], cat(_used_265[127..106], lit(1, width: 1), _used_265[104..0]), _used_265)[127..106]
    _used_267 = mux(ram_rwl[105], cat(_used_265[127..106], lit(1, width: 1), _used_265[104..0]), _used_265)[104..0]
    _used_268 = mux(ram_wwl[105], cat(_used_266, tte_ubit, _used_267), mux(ram_rwl[105], cat(_used_265[127..106], lit(1, width: 1), _used_265[104..0]), _used_265))
    _used_269 = mux(ram_rwl[106], cat(_used_268[127..107], lit(1, width: 1), _used_268[105..0]), _used_268)[127..107]
    _used_270 = mux(ram_rwl[106], cat(_used_268[127..107], lit(1, width: 1), _used_268[105..0]), _used_268)[105..0]
    _used_271 = mux(ram_wwl[106], cat(_used_269, tte_ubit, _used_270), mux(ram_rwl[106], cat(_used_268[127..107], lit(1, width: 1), _used_268[105..0]), _used_268))
    _used_272 = mux(ram_rwl[107], cat(_used_271[127..108], lit(1, width: 1), _used_271[106..0]), _used_271)[127..108]
    _used_273 = mux(ram_rwl[107], cat(_used_271[127..108], lit(1, width: 1), _used_271[106..0]), _used_271)[106..0]
    _used_274 = mux(ram_wwl[107], cat(_used_272, tte_ubit, _used_273), mux(ram_rwl[107], cat(_used_271[127..108], lit(1, width: 1), _used_271[106..0]), _used_271))
    _used_275 = mux(ram_rwl[108], cat(_used_274[127..109], lit(1, width: 1), _used_274[107..0]), _used_274)[127..109]
    _used_276 = mux(ram_rwl[108], cat(_used_274[127..109], lit(1, width: 1), _used_274[107..0]), _used_274)[107..0]
    _used_277 = mux(ram_wwl[108], cat(_used_275, tte_ubit, _used_276), mux(ram_rwl[108], cat(_used_274[127..109], lit(1, width: 1), _used_274[107..0]), _used_274))
    _used_278 = mux(ram_rwl[109], cat(_used_277[127..110], lit(1, width: 1), _used_277[108..0]), _used_277)[127..110]
    _used_279 = mux(ram_rwl[109], cat(_used_277[127..110], lit(1, width: 1), _used_277[108..0]), _used_277)[108..0]
    _used_280 = mux(ram_wwl[109], cat(_used_278, tte_ubit, _used_279), mux(ram_rwl[109], cat(_used_277[127..110], lit(1, width: 1), _used_277[108..0]), _used_277))
    _used_281 = mux(ram_rwl[110], cat(_used_280[127..111], lit(1, width: 1), _used_280[109..0]), _used_280)[127..111]
    _used_282 = mux(ram_rwl[110], cat(_used_280[127..111], lit(1, width: 1), _used_280[109..0]), _used_280)[109..0]
    _used_283 = mux(ram_wwl[110], cat(_used_281, tte_ubit, _used_282), mux(ram_rwl[110], cat(_used_280[127..111], lit(1, width: 1), _used_280[109..0]), _used_280))
    _used_284 = mux(ram_rwl[111], cat(_used_283[127..112], lit(1, width: 1), _used_283[110..0]), _used_283)[127..112]
    _used_285 = mux(ram_rwl[111], cat(_used_283[127..112], lit(1, width: 1), _used_283[110..0]), _used_283)[110..0]
    _used_286 = mux(ram_wwl[111], cat(_used_284, tte_ubit, _used_285), mux(ram_rwl[111], cat(_used_283[127..112], lit(1, width: 1), _used_283[110..0]), _used_283))
    _used_287 = mux(ram_rwl[112], cat(_used_286[127..113], lit(1, width: 1), _used_286[111..0]), _used_286)[127..113]
    _used_288 = mux(ram_rwl[112], cat(_used_286[127..113], lit(1, width: 1), _used_286[111..0]), _used_286)[111..0]
    _used_289 = mux(ram_wwl[112], cat(_used_287, tte_ubit, _used_288), mux(ram_rwl[112], cat(_used_286[127..113], lit(1, width: 1), _used_286[111..0]), _used_286))
    _used_290 = mux(ram_rwl[113], cat(_used_289[127..114], lit(1, width: 1), _used_289[112..0]), _used_289)[127..114]
    _used_291 = mux(ram_rwl[113], cat(_used_289[127..114], lit(1, width: 1), _used_289[112..0]), _used_289)[112..0]
    _used_292 = mux(ram_wwl[113], cat(_used_290, tte_ubit, _used_291), mux(ram_rwl[113], cat(_used_289[127..114], lit(1, width: 1), _used_289[112..0]), _used_289))
    _used_293 = mux(ram_rwl[114], cat(_used_292[127..115], lit(1, width: 1), _used_292[113..0]), _used_292)[127..115]
    _used_294 = mux(ram_rwl[114], cat(_used_292[127..115], lit(1, width: 1), _used_292[113..0]), _used_292)[113..0]
    _used_295 = mux(ram_wwl[114], cat(_used_293, tte_ubit, _used_294), mux(ram_rwl[114], cat(_used_292[127..115], lit(1, width: 1), _used_292[113..0]), _used_292))
    _used_296 = mux(ram_rwl[115], cat(_used_295[127..116], lit(1, width: 1), _used_295[114..0]), _used_295)[127..116]
    _used_297 = mux(ram_rwl[115], cat(_used_295[127..116], lit(1, width: 1), _used_295[114..0]), _used_295)[114..0]
    _used_298 = mux(ram_wwl[115], cat(_used_296, tte_ubit, _used_297), mux(ram_rwl[115], cat(_used_295[127..116], lit(1, width: 1), _used_295[114..0]), _used_295))
    _used_299 = mux(ram_rwl[116], cat(_used_298[127..117], lit(1, width: 1), _used_298[115..0]), _used_298)[127..117]
    _used_300 = mux(ram_rwl[116], cat(_used_298[127..117], lit(1, width: 1), _used_298[115..0]), _used_298)[115..0]
    _used_301 = mux(ram_wwl[116], cat(_used_299, tte_ubit, _used_300), mux(ram_rwl[116], cat(_used_298[127..117], lit(1, width: 1), _used_298[115..0]), _used_298))
    _used_302 = mux(ram_rwl[117], cat(_used_301[127..118], lit(1, width: 1), _used_301[116..0]), _used_301)[127..118]
    _used_303 = mux(ram_rwl[117], cat(_used_301[127..118], lit(1, width: 1), _used_301[116..0]), _used_301)[116..0]
    _used_304 = mux(ram_wwl[117], cat(_used_302, tte_ubit, _used_303), mux(ram_rwl[117], cat(_used_301[127..118], lit(1, width: 1), _used_301[116..0]), _used_301))
    _used_305 = mux(ram_rwl[118], cat(_used_304[127..119], lit(1, width: 1), _used_304[117..0]), _used_304)[127..119]
    _used_306 = mux(ram_rwl[118], cat(_used_304[127..119], lit(1, width: 1), _used_304[117..0]), _used_304)[117..0]
    _used_307 = mux(ram_wwl[118], cat(_used_305, tte_ubit, _used_306), mux(ram_rwl[118], cat(_used_304[127..119], lit(1, width: 1), _used_304[117..0]), _used_304))
    _used_308 = mux(ram_rwl[119], cat(_used_307[127..120], lit(1, width: 1), _used_307[118..0]), _used_307)[127..120]
    _used_309 = mux(ram_rwl[119], cat(_used_307[127..120], lit(1, width: 1), _used_307[118..0]), _used_307)[118..0]
    _used_310 = mux(ram_wwl[119], cat(_used_308, tte_ubit, _used_309), mux(ram_rwl[119], cat(_used_307[127..120], lit(1, width: 1), _used_307[118..0]), _used_307))
    _used_311 = mux(ram_rwl[120], cat(_used_310[127..121], lit(1, width: 1), _used_310[119..0]), _used_310)[127..121]
    _used_312 = mux(ram_rwl[120], cat(_used_310[127..121], lit(1, width: 1), _used_310[119..0]), _used_310)[119..0]
    _used_313 = mux(ram_wwl[120], cat(_used_311, tte_ubit, _used_312), mux(ram_rwl[120], cat(_used_310[127..121], lit(1, width: 1), _used_310[119..0]), _used_310))
    _used_314 = mux(ram_rwl[121], cat(_used_313[127..122], lit(1, width: 1), _used_313[120..0]), _used_313)[127..122]
    _used_315 = mux(ram_rwl[121], cat(_used_313[127..122], lit(1, width: 1), _used_313[120..0]), _used_313)[120..0]
    _used_316 = mux(ram_wwl[121], cat(_used_314, tte_ubit, _used_315), mux(ram_rwl[121], cat(_used_313[127..122], lit(1, width: 1), _used_313[120..0]), _used_313))
    _used_317 = mux(ram_rwl[122], cat(_used_316[127..123], lit(1, width: 1), _used_316[121..0]), _used_316)[127..123]
    _used_318 = mux(ram_rwl[122], cat(_used_316[127..123], lit(1, width: 1), _used_316[121..0]), _used_316)[121..0]
    _used_319 = mux(ram_wwl[122], cat(_used_317, tte_ubit, _used_318), mux(ram_rwl[122], cat(_used_316[127..123], lit(1, width: 1), _used_316[121..0]), _used_316))
    _used_320 = mux(ram_rwl[123], cat(_used_319[127..124], lit(1, width: 1), _used_319[122..0]), _used_319)[127..124]
    _used_321 = mux(ram_rwl[123], cat(_used_319[127..124], lit(1, width: 1), _used_319[122..0]), _used_319)[122..0]
    _used_322 = mux(ram_wwl[123], cat(_used_320, tte_ubit, _used_321), mux(ram_rwl[123], cat(_used_319[127..124], lit(1, width: 1), _used_319[122..0]), _used_319))
    _used_323 = mux(ram_rwl[124], cat(_used_322[127..125], lit(1, width: 1), _used_322[123..0]), _used_322)[127..125]
    _used_324 = mux(ram_rwl[124], cat(_used_322[127..125], lit(1, width: 1), _used_322[123..0]), _used_322)[123..0]
    _used_325 = mux(ram_wwl[124], cat(_used_323, tte_ubit, _used_324), mux(ram_rwl[124], cat(_used_322[127..125], lit(1, width: 1), _used_322[123..0]), _used_322))
    _used_326 = mux(ram_rwl[125], cat(_used_325[127..126], lit(1, width: 1), _used_325[124..0]), _used_325)[127..126]
    _used_327 = mux(ram_rwl[125], cat(_used_325[127..126], lit(1, width: 1), _used_325[124..0]), _used_325)[124..0]
    _used_328 = mux(ram_wwl[125], cat(_used_326, tte_ubit, _used_327), mux(ram_rwl[125], cat(_used_325[127..126], lit(1, width: 1), _used_325[124..0]), _used_325))
    _used_329 = cat(
      mux(ram_rwl[126], cat(_used_328[127], lit(1, width: 1), _used_328[125..0]), _used_328)[127],
      tte_ubit,
      mux(ram_rwl[126], cat(_used_328[127], lit(1, width: 1), _used_328[125..0]), _used_328)[125..0]
    )
    _used_330 = mux(ram_wwl[126], _used_329, mux(ram_rwl[126], cat(_used_328[127], lit(1, width: 1), _used_328[125..0]), _used_328))
    _used_331 = mux(ram_wwl[127], cat(tte_ubit, mux(ram_rwl[127], cat(lit(1, width: 1), _used_330[126..0]), _used_330)[126..0]), mux(ram_rwl[127], cat(lit(1, width: 1), _used_330[126..0]), _used_330))
    used <= mux(((~all_entries_used) & (((~tlb_bypass) & tlb_cam_flopped) | tlb_wr_flopped)), _used_331, mux(all_entries_used, lit(0, width: 128), used))
  end

  behavior do
    all_entries_used <= (reduce_and(used) & (~disable_clear_ubit))
    rd_tte_u_bit <= rd_tte_u_bit_in
    l1clk_n <= (~l1clk)
    _rd_tte_u_bit_in_332 = mux(ram_rwl[3], used[3], mux(ram_rwl[2], used[2], mux(ram_rwl[1], used[1], mux(ram_rwl[0], used[0], lit(0, width: 1)))))
    _rd_tte_u_bit_in_333 = mux(ram_rwl[6], used[6], mux(ram_rwl[5], used[5], mux(ram_rwl[4], used[4], _rd_tte_u_bit_in_332)))
    _rd_tte_u_bit_in_334 = mux(ram_rwl[9], used[9], mux(ram_rwl[8], used[8], mux(ram_rwl[7], used[7], _rd_tte_u_bit_in_333)))
    _rd_tte_u_bit_in_335 = mux(ram_rwl[12], used[12], mux(ram_rwl[11], used[11], mux(ram_rwl[10], used[10], _rd_tte_u_bit_in_334)))
    _rd_tte_u_bit_in_336 = mux(ram_rwl[15], used[15], mux(ram_rwl[14], used[14], mux(ram_rwl[13], used[13], _rd_tte_u_bit_in_335)))
    _rd_tte_u_bit_in_337 = mux(ram_rwl[18], used[18], mux(ram_rwl[17], used[17], mux(ram_rwl[16], used[16], _rd_tte_u_bit_in_336)))
    _rd_tte_u_bit_in_338 = mux(ram_rwl[21], used[21], mux(ram_rwl[20], used[20], mux(ram_rwl[19], used[19], _rd_tte_u_bit_in_337)))
    _rd_tte_u_bit_in_339 = mux(ram_rwl[24], used[24], mux(ram_rwl[23], used[23], mux(ram_rwl[22], used[22], _rd_tte_u_bit_in_338)))
    _rd_tte_u_bit_in_340 = mux(ram_rwl[27], used[27], mux(ram_rwl[26], used[26], mux(ram_rwl[25], used[25], _rd_tte_u_bit_in_339)))
    _rd_tte_u_bit_in_341 = mux(ram_rwl[30], used[30], mux(ram_rwl[29], used[29], mux(ram_rwl[28], used[28], _rd_tte_u_bit_in_340)))
    _rd_tte_u_bit_in_342 = mux(ram_rwl[33], used[33], mux(ram_rwl[32], used[32], mux(ram_rwl[31], used[31], _rd_tte_u_bit_in_341)))
    _rd_tte_u_bit_in_343 = mux(ram_rwl[36], used[36], mux(ram_rwl[35], used[35], mux(ram_rwl[34], used[34], _rd_tte_u_bit_in_342)))
    _rd_tte_u_bit_in_344 = mux(ram_rwl[39], used[39], mux(ram_rwl[38], used[38], mux(ram_rwl[37], used[37], _rd_tte_u_bit_in_343)))
    _rd_tte_u_bit_in_345 = mux(ram_rwl[42], used[42], mux(ram_rwl[41], used[41], mux(ram_rwl[40], used[40], _rd_tte_u_bit_in_344)))
    _rd_tte_u_bit_in_346 = mux(ram_rwl[45], used[45], mux(ram_rwl[44], used[44], mux(ram_rwl[43], used[43], _rd_tte_u_bit_in_345)))
    _rd_tte_u_bit_in_347 = mux(ram_rwl[48], used[48], mux(ram_rwl[47], used[47], mux(ram_rwl[46], used[46], _rd_tte_u_bit_in_346)))
    _rd_tte_u_bit_in_348 = mux(ram_rwl[51], used[51], mux(ram_rwl[50], used[50], mux(ram_rwl[49], used[49], _rd_tte_u_bit_in_347)))
    _rd_tte_u_bit_in_349 = mux(ram_rwl[54], used[54], mux(ram_rwl[53], used[53], mux(ram_rwl[52], used[52], _rd_tte_u_bit_in_348)))
    _rd_tte_u_bit_in_350 = mux(ram_rwl[57], used[57], mux(ram_rwl[56], used[56], mux(ram_rwl[55], used[55], _rd_tte_u_bit_in_349)))
    _rd_tte_u_bit_in_351 = mux(ram_rwl[60], used[60], mux(ram_rwl[59], used[59], mux(ram_rwl[58], used[58], _rd_tte_u_bit_in_350)))
    _rd_tte_u_bit_in_352 = mux(ram_rwl[63], used[63], mux(ram_rwl[62], used[62], mux(ram_rwl[61], used[61], _rd_tte_u_bit_in_351)))
    _rd_tte_u_bit_in_353 = mux(ram_rwl[66], used[66], mux(ram_rwl[65], used[65], mux(ram_rwl[64], used[64], _rd_tte_u_bit_in_352)))
    _rd_tte_u_bit_in_354 = mux(ram_rwl[69], used[69], mux(ram_rwl[68], used[68], mux(ram_rwl[67], used[67], _rd_tte_u_bit_in_353)))
    _rd_tte_u_bit_in_355 = mux(ram_rwl[72], used[72], mux(ram_rwl[71], used[71], mux(ram_rwl[70], used[70], _rd_tte_u_bit_in_354)))
    _rd_tte_u_bit_in_356 = mux(ram_rwl[75], used[75], mux(ram_rwl[74], used[74], mux(ram_rwl[73], used[73], _rd_tte_u_bit_in_355)))
    _rd_tte_u_bit_in_357 = mux(ram_rwl[78], used[78], mux(ram_rwl[77], used[77], mux(ram_rwl[76], used[76], _rd_tte_u_bit_in_356)))
    _rd_tte_u_bit_in_358 = mux(ram_rwl[81], used[81], mux(ram_rwl[80], used[80], mux(ram_rwl[79], used[79], _rd_tte_u_bit_in_357)))
    _rd_tte_u_bit_in_359 = mux(ram_rwl[84], used[84], mux(ram_rwl[83], used[83], mux(ram_rwl[82], used[82], _rd_tte_u_bit_in_358)))
    _rd_tte_u_bit_in_360 = mux(ram_rwl[87], used[87], mux(ram_rwl[86], used[86], mux(ram_rwl[85], used[85], _rd_tte_u_bit_in_359)))
    _rd_tte_u_bit_in_361 = mux(ram_rwl[90], used[90], mux(ram_rwl[89], used[89], mux(ram_rwl[88], used[88], _rd_tte_u_bit_in_360)))
    _rd_tte_u_bit_in_362 = mux(ram_rwl[93], used[93], mux(ram_rwl[92], used[92], mux(ram_rwl[91], used[91], _rd_tte_u_bit_in_361)))
    _rd_tte_u_bit_in_363 = mux(ram_rwl[96], used[96], mux(ram_rwl[95], used[95], mux(ram_rwl[94], used[94], _rd_tte_u_bit_in_362)))
    _rd_tte_u_bit_in_364 = mux(ram_rwl[99], used[99], mux(ram_rwl[98], used[98], mux(ram_rwl[97], used[97], _rd_tte_u_bit_in_363)))
    _rd_tte_u_bit_in_365 = mux(ram_rwl[102], used[102], mux(ram_rwl[101], used[101], mux(ram_rwl[100], used[100], _rd_tte_u_bit_in_364)))
    _rd_tte_u_bit_in_366 = mux(ram_rwl[105], used[105], mux(ram_rwl[104], used[104], mux(ram_rwl[103], used[103], _rd_tte_u_bit_in_365)))
    _rd_tte_u_bit_in_367 = mux(ram_rwl[108], used[108], mux(ram_rwl[107], used[107], mux(ram_rwl[106], used[106], _rd_tte_u_bit_in_366)))
    _rd_tte_u_bit_in_368 = mux(ram_rwl[111], used[111], mux(ram_rwl[110], used[110], mux(ram_rwl[109], used[109], _rd_tte_u_bit_in_367)))
    _rd_tte_u_bit_in_369 = mux(ram_rwl[114], used[114], mux(ram_rwl[113], used[113], mux(ram_rwl[112], used[112], _rd_tte_u_bit_in_368)))
    _rd_tte_u_bit_in_370 = mux(ram_rwl[117], used[117], mux(ram_rwl[116], used[116], mux(ram_rwl[115], used[115], _rd_tte_u_bit_in_369)))
    _rd_tte_u_bit_in_371 = mux(ram_rwl[120], used[120], mux(ram_rwl[119], used[119], mux(ram_rwl[118], used[118], _rd_tte_u_bit_in_370)))
    _rd_tte_u_bit_in_372 = mux(ram_rwl[123], used[123], mux(ram_rwl[122], used[122], mux(ram_rwl[121], used[121], _rd_tte_u_bit_in_371)))
    _rd_tte_u_bit_in_373 = mux(ram_rwl[126], used[126], mux(ram_rwl[125], used[125], mux(ram_rwl[124], used[124], _rd_tte_u_bit_in_372)))
    rd_tte_u_bit_in <= mux((tlb_rd_flopped & reduce_or(ram_rwl)), mux(ram_rwl[127], used[127], _rd_tte_u_bit_in_373), lit(0, width: 1))
  end
end
