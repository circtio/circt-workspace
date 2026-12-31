# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_tlb_tl_64x59_cust.v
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

# libs/n2sram/tlbs/n2_tlb_tl_64x59_cust_l/n2_tlb_tl_64x59_cust/rtl/n2_tlb_tl_64x59_cust.v:2949 (fixed configuration)
class N2TlbTl64x59Ubit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "n2_tlb_tl_64x59_ubit"
  end

  input :l1clk
  input :disable_clear_ubit
  input :tlb_bypass
  input :ram_rwl, width: 64
  input :ram_wwl, width: 64
  input :tte_ubit
  input :tlb_wr_flopped
  input :tlb_rd_flopped
  input :tlb_cam_flopped
  output :used, width: 64
  output :rd_tte_u_bit

  wire :all_entries_used
  wire :n, width: 32
  wire :done, width: 32
  wire :rd_tte_u_bit_in
  wire :vss
  wire :vdd
  wire :l1clk_n

  sequential clock: :l1clk_n,
             initial_values: { used: 0 } do
    _used_1 = mux(ram_rwl[0], cat(mux(all_entries_used, lit(0, width: 64), used)[63..1], lit(1, width: 1)), mux(all_entries_used, lit(0, width: 64), used))
    _used_2 = cat(
      mux(ram_wwl[0], cat(_used_1[63..1], tte_ubit), _used_1)[63..2], lit(1, width: 1),
      mux(ram_wwl[0], cat(_used_1[63..1], tte_ubit), _used_1)[0]
    )
    _used_3 = cat(
      mux(ram_rwl[1], _used_2, mux(ram_wwl[0], cat(_used_1[63..1], tte_ubit), _used_1))[63..2],
      tte_ubit, mux(ram_rwl[1], _used_2, mux(ram_wwl[0], cat(_used_1[63..1], tte_ubit), _used_1))[0]
    )
    _used_4 = mux(ram_wwl[1], _used_3, mux(ram_rwl[1], _used_2, mux(ram_wwl[0], cat(_used_1[63..1], tte_ubit), _used_1)))
    _used_5 = cat(
      mux(ram_rwl[2], cat(_used_4[63..3], lit(1, width: 1), _used_4[1..0]), _used_4)[63..3], tte_ubit,
      mux(ram_rwl[2], cat(_used_4[63..3], lit(1, width: 1), _used_4[1..0]), _used_4)[1..0]
    )
    _used_6 = mux(ram_wwl[2], _used_5, mux(ram_rwl[2], cat(_used_4[63..3], lit(1, width: 1), _used_4[1..0]), _used_4))
    _used_7 = cat(
      mux(ram_rwl[3], cat(_used_6[63..4], lit(1, width: 1), _used_6[2..0]), _used_6)[63..4], tte_ubit,
      mux(ram_rwl[3], cat(_used_6[63..4], lit(1, width: 1), _used_6[2..0]), _used_6)[2..0]
    )
    _used_8 = mux(ram_wwl[3], _used_7, mux(ram_rwl[3], cat(_used_6[63..4], lit(1, width: 1), _used_6[2..0]), _used_6))
    _used_9 = cat(
      mux(ram_rwl[4], cat(_used_8[63..5], lit(1, width: 1), _used_8[3..0]), _used_8)[63..5], tte_ubit,
      mux(ram_rwl[4], cat(_used_8[63..5], lit(1, width: 1), _used_8[3..0]), _used_8)[3..0]
    )
    _used_10 = mux(ram_wwl[4], _used_9, mux(ram_rwl[4], cat(_used_8[63..5], lit(1, width: 1), _used_8[3..0]), _used_8))
    _used_11 = cat(
      mux(ram_rwl[5], cat(_used_10[63..6], lit(1, width: 1), _used_10[4..0]), _used_10)[63..6],
      tte_ubit,
      mux(ram_rwl[5], cat(_used_10[63..6], lit(1, width: 1), _used_10[4..0]), _used_10)[4..0]
    )
    _used_12 = mux(ram_wwl[5], _used_11, mux(ram_rwl[5], cat(_used_10[63..6], lit(1, width: 1), _used_10[4..0]), _used_10))
    _used_13 = cat(
      mux(ram_rwl[6], cat(_used_12[63..7], lit(1, width: 1), _used_12[5..0]), _used_12)[63..7],
      tte_ubit,
      mux(ram_rwl[6], cat(_used_12[63..7], lit(1, width: 1), _used_12[5..0]), _used_12)[5..0]
    )
    _used_14 = mux(ram_wwl[6], _used_13, mux(ram_rwl[6], cat(_used_12[63..7], lit(1, width: 1), _used_12[5..0]), _used_12))
    _used_15 = cat(
      mux(ram_rwl[7], cat(_used_14[63..8], lit(1, width: 1), _used_14[6..0]), _used_14)[63..8],
      tte_ubit,
      mux(ram_rwl[7], cat(_used_14[63..8], lit(1, width: 1), _used_14[6..0]), _used_14)[6..0]
    )
    _used_16 = mux(ram_wwl[7], _used_15, mux(ram_rwl[7], cat(_used_14[63..8], lit(1, width: 1), _used_14[6..0]), _used_14))
    _used_17 = cat(
      mux(ram_rwl[8], cat(_used_16[63..9], lit(1, width: 1), _used_16[7..0]), _used_16)[63..9],
      tte_ubit,
      mux(ram_rwl[8], cat(_used_16[63..9], lit(1, width: 1), _used_16[7..0]), _used_16)[7..0]
    )
    _used_18 = mux(ram_wwl[8], _used_17, mux(ram_rwl[8], cat(_used_16[63..9], lit(1, width: 1), _used_16[7..0]), _used_16))
    _used_19 = cat(
      mux(ram_rwl[9], cat(_used_18[63..10], lit(1, width: 1), _used_18[8..0]), _used_18)[63..10],
      tte_ubit,
      mux(ram_rwl[9], cat(_used_18[63..10], lit(1, width: 1), _used_18[8..0]), _used_18)[8..0]
    )
    _used_20 = mux(ram_wwl[9], _used_19, mux(ram_rwl[9], cat(_used_18[63..10], lit(1, width: 1), _used_18[8..0]), _used_18))
    _used_21 = cat(
      mux(ram_rwl[10], cat(_used_20[63..11], lit(1, width: 1), _used_20[9..0]), _used_20)[63..11],
      tte_ubit,
      mux(ram_rwl[10], cat(_used_20[63..11], lit(1, width: 1), _used_20[9..0]), _used_20)[9..0]
    )
    _used_22 = mux(ram_wwl[10], _used_21, mux(ram_rwl[10], cat(_used_20[63..11], lit(1, width: 1), _used_20[9..0]), _used_20))
    _used_23 = cat(
      mux(ram_rwl[11], cat(_used_22[63..12], lit(1, width: 1), _used_22[10..0]), _used_22)[63..12],
      tte_ubit,
      mux(ram_rwl[11], cat(_used_22[63..12], lit(1, width: 1), _used_22[10..0]), _used_22)[10..0]
    )
    _used_24 = mux(ram_wwl[11], _used_23, mux(ram_rwl[11], cat(_used_22[63..12], lit(1, width: 1), _used_22[10..0]), _used_22))
    _used_25 = cat(
      mux(ram_rwl[12], cat(_used_24[63..13], lit(1, width: 1), _used_24[11..0]), _used_24)[63..13],
      tte_ubit,
      mux(ram_rwl[12], cat(_used_24[63..13], lit(1, width: 1), _used_24[11..0]), _used_24)[11..0]
    )
    _used_26 = mux(ram_wwl[12], _used_25, mux(ram_rwl[12], cat(_used_24[63..13], lit(1, width: 1), _used_24[11..0]), _used_24))
    _used_27 = cat(
      mux(ram_rwl[13], cat(_used_26[63..14], lit(1, width: 1), _used_26[12..0]), _used_26)[63..14],
      tte_ubit,
      mux(ram_rwl[13], cat(_used_26[63..14], lit(1, width: 1), _used_26[12..0]), _used_26)[12..0]
    )
    _used_28 = mux(ram_wwl[13], _used_27, mux(ram_rwl[13], cat(_used_26[63..14], lit(1, width: 1), _used_26[12..0]), _used_26))
    _used_29 = cat(
      mux(ram_rwl[14], cat(_used_28[63..15], lit(1, width: 1), _used_28[13..0]), _used_28)[63..15],
      tte_ubit,
      mux(ram_rwl[14], cat(_used_28[63..15], lit(1, width: 1), _used_28[13..0]), _used_28)[13..0]
    )
    _used_30 = mux(ram_wwl[14], _used_29, mux(ram_rwl[14], cat(_used_28[63..15], lit(1, width: 1), _used_28[13..0]), _used_28))
    _used_31 = cat(
      mux(ram_rwl[15], cat(_used_30[63..16], lit(1, width: 1), _used_30[14..0]), _used_30)[63..16],
      tte_ubit,
      mux(ram_rwl[15], cat(_used_30[63..16], lit(1, width: 1), _used_30[14..0]), _used_30)[14..0]
    )
    _used_32 = mux(ram_wwl[15], _used_31, mux(ram_rwl[15], cat(_used_30[63..16], lit(1, width: 1), _used_30[14..0]), _used_30))
    _used_33 = cat(
      mux(ram_rwl[16], cat(_used_32[63..17], lit(1, width: 1), _used_32[15..0]), _used_32)[63..17],
      tte_ubit,
      mux(ram_rwl[16], cat(_used_32[63..17], lit(1, width: 1), _used_32[15..0]), _used_32)[15..0]
    )
    _used_34 = mux(ram_wwl[16], _used_33, mux(ram_rwl[16], cat(_used_32[63..17], lit(1, width: 1), _used_32[15..0]), _used_32))
    _used_35 = cat(
      mux(ram_rwl[17], cat(_used_34[63..18], lit(1, width: 1), _used_34[16..0]), _used_34)[63..18],
      tte_ubit,
      mux(ram_rwl[17], cat(_used_34[63..18], lit(1, width: 1), _used_34[16..0]), _used_34)[16..0]
    )
    _used_36 = mux(ram_wwl[17], _used_35, mux(ram_rwl[17], cat(_used_34[63..18], lit(1, width: 1), _used_34[16..0]), _used_34))
    _used_37 = cat(
      mux(ram_rwl[18], cat(_used_36[63..19], lit(1, width: 1), _used_36[17..0]), _used_36)[63..19],
      tte_ubit,
      mux(ram_rwl[18], cat(_used_36[63..19], lit(1, width: 1), _used_36[17..0]), _used_36)[17..0]
    )
    _used_38 = mux(ram_wwl[18], _used_37, mux(ram_rwl[18], cat(_used_36[63..19], lit(1, width: 1), _used_36[17..0]), _used_36))
    _used_39 = cat(
      mux(ram_rwl[19], cat(_used_38[63..20], lit(1, width: 1), _used_38[18..0]), _used_38)[63..20],
      tte_ubit,
      mux(ram_rwl[19], cat(_used_38[63..20], lit(1, width: 1), _used_38[18..0]), _used_38)[18..0]
    )
    _used_40 = mux(ram_wwl[19], _used_39, mux(ram_rwl[19], cat(_used_38[63..20], lit(1, width: 1), _used_38[18..0]), _used_38))
    _used_41 = cat(
      mux(ram_rwl[20], cat(_used_40[63..21], lit(1, width: 1), _used_40[19..0]), _used_40)[63..21],
      tte_ubit,
      mux(ram_rwl[20], cat(_used_40[63..21], lit(1, width: 1), _used_40[19..0]), _used_40)[19..0]
    )
    _used_42 = mux(ram_wwl[20], _used_41, mux(ram_rwl[20], cat(_used_40[63..21], lit(1, width: 1), _used_40[19..0]), _used_40))
    _used_43 = cat(
      mux(ram_rwl[21], cat(_used_42[63..22], lit(1, width: 1), _used_42[20..0]), _used_42)[63..22],
      tte_ubit,
      mux(ram_rwl[21], cat(_used_42[63..22], lit(1, width: 1), _used_42[20..0]), _used_42)[20..0]
    )
    _used_44 = mux(ram_wwl[21], _used_43, mux(ram_rwl[21], cat(_used_42[63..22], lit(1, width: 1), _used_42[20..0]), _used_42))
    _used_45 = cat(
      mux(ram_rwl[22], cat(_used_44[63..23], lit(1, width: 1), _used_44[21..0]), _used_44)[63..23],
      tte_ubit,
      mux(ram_rwl[22], cat(_used_44[63..23], lit(1, width: 1), _used_44[21..0]), _used_44)[21..0]
    )
    _used_46 = mux(ram_wwl[22], _used_45, mux(ram_rwl[22], cat(_used_44[63..23], lit(1, width: 1), _used_44[21..0]), _used_44))
    _used_47 = cat(
      mux(ram_rwl[23], cat(_used_46[63..24], lit(1, width: 1), _used_46[22..0]), _used_46)[63..24],
      tte_ubit,
      mux(ram_rwl[23], cat(_used_46[63..24], lit(1, width: 1), _used_46[22..0]), _used_46)[22..0]
    )
    _used_48 = mux(ram_wwl[23], _used_47, mux(ram_rwl[23], cat(_used_46[63..24], lit(1, width: 1), _used_46[22..0]), _used_46))
    _used_49 = cat(
      mux(ram_rwl[24], cat(_used_48[63..25], lit(1, width: 1), _used_48[23..0]), _used_48)[63..25],
      tte_ubit,
      mux(ram_rwl[24], cat(_used_48[63..25], lit(1, width: 1), _used_48[23..0]), _used_48)[23..0]
    )
    _used_50 = mux(ram_wwl[24], _used_49, mux(ram_rwl[24], cat(_used_48[63..25], lit(1, width: 1), _used_48[23..0]), _used_48))
    _used_51 = cat(
      mux(ram_rwl[25], cat(_used_50[63..26], lit(1, width: 1), _used_50[24..0]), _used_50)[63..26],
      tte_ubit,
      mux(ram_rwl[25], cat(_used_50[63..26], lit(1, width: 1), _used_50[24..0]), _used_50)[24..0]
    )
    _used_52 = mux(ram_wwl[25], _used_51, mux(ram_rwl[25], cat(_used_50[63..26], lit(1, width: 1), _used_50[24..0]), _used_50))
    _used_53 = cat(
      mux(ram_rwl[26], cat(_used_52[63..27], lit(1, width: 1), _used_52[25..0]), _used_52)[63..27],
      tte_ubit,
      mux(ram_rwl[26], cat(_used_52[63..27], lit(1, width: 1), _used_52[25..0]), _used_52)[25..0]
    )
    _used_54 = mux(ram_wwl[26], _used_53, mux(ram_rwl[26], cat(_used_52[63..27], lit(1, width: 1), _used_52[25..0]), _used_52))
    _used_55 = cat(
      mux(ram_rwl[27], cat(_used_54[63..28], lit(1, width: 1), _used_54[26..0]), _used_54)[63..28],
      tte_ubit,
      mux(ram_rwl[27], cat(_used_54[63..28], lit(1, width: 1), _used_54[26..0]), _used_54)[26..0]
    )
    _used_56 = mux(ram_wwl[27], _used_55, mux(ram_rwl[27], cat(_used_54[63..28], lit(1, width: 1), _used_54[26..0]), _used_54))
    _used_57 = cat(
      mux(ram_rwl[28], cat(_used_56[63..29], lit(1, width: 1), _used_56[27..0]), _used_56)[63..29],
      tte_ubit,
      mux(ram_rwl[28], cat(_used_56[63..29], lit(1, width: 1), _used_56[27..0]), _used_56)[27..0]
    )
    _used_58 = mux(ram_wwl[28], _used_57, mux(ram_rwl[28], cat(_used_56[63..29], lit(1, width: 1), _used_56[27..0]), _used_56))
    _used_59 = cat(
      mux(ram_rwl[29], cat(_used_58[63..30], lit(1, width: 1), _used_58[28..0]), _used_58)[63..30],
      tte_ubit,
      mux(ram_rwl[29], cat(_used_58[63..30], lit(1, width: 1), _used_58[28..0]), _used_58)[28..0]
    )
    _used_60 = mux(ram_wwl[29], _used_59, mux(ram_rwl[29], cat(_used_58[63..30], lit(1, width: 1), _used_58[28..0]), _used_58))
    _used_61 = cat(
      mux(ram_rwl[30], cat(_used_60[63..31], lit(1, width: 1), _used_60[29..0]), _used_60)[63..31],
      tte_ubit,
      mux(ram_rwl[30], cat(_used_60[63..31], lit(1, width: 1), _used_60[29..0]), _used_60)[29..0]
    )
    _used_62 = mux(ram_wwl[30], _used_61, mux(ram_rwl[30], cat(_used_60[63..31], lit(1, width: 1), _used_60[29..0]), _used_60))
    _used_63 = cat(
      mux(ram_rwl[31], cat(_used_62[63..32], lit(1, width: 1), _used_62[30..0]), _used_62)[63..32],
      tte_ubit,
      mux(ram_rwl[31], cat(_used_62[63..32], lit(1, width: 1), _used_62[30..0]), _used_62)[30..0]
    )
    _used_64 = mux(ram_wwl[31], _used_63, mux(ram_rwl[31], cat(_used_62[63..32], lit(1, width: 1), _used_62[30..0]), _used_62))
    _used_65 = cat(
      mux(ram_rwl[32], cat(_used_64[63..33], lit(1, width: 1), _used_64[31..0]), _used_64)[63..33],
      tte_ubit,
      mux(ram_rwl[32], cat(_used_64[63..33], lit(1, width: 1), _used_64[31..0]), _used_64)[31..0]
    )
    _used_66 = mux(ram_wwl[32], _used_65, mux(ram_rwl[32], cat(_used_64[63..33], lit(1, width: 1), _used_64[31..0]), _used_64))
    _used_67 = cat(
      mux(ram_rwl[33], cat(_used_66[63..34], lit(1, width: 1), _used_66[32..0]), _used_66)[63..34],
      tte_ubit,
      mux(ram_rwl[33], cat(_used_66[63..34], lit(1, width: 1), _used_66[32..0]), _used_66)[32..0]
    )
    _used_68 = mux(ram_wwl[33], _used_67, mux(ram_rwl[33], cat(_used_66[63..34], lit(1, width: 1), _used_66[32..0]), _used_66))
    _used_69 = cat(
      mux(ram_rwl[34], cat(_used_68[63..35], lit(1, width: 1), _used_68[33..0]), _used_68)[63..35],
      tte_ubit,
      mux(ram_rwl[34], cat(_used_68[63..35], lit(1, width: 1), _used_68[33..0]), _used_68)[33..0]
    )
    _used_70 = mux(ram_wwl[34], _used_69, mux(ram_rwl[34], cat(_used_68[63..35], lit(1, width: 1), _used_68[33..0]), _used_68))
    _used_71 = cat(
      mux(ram_rwl[35], cat(_used_70[63..36], lit(1, width: 1), _used_70[34..0]), _used_70)[63..36],
      tte_ubit,
      mux(ram_rwl[35], cat(_used_70[63..36], lit(1, width: 1), _used_70[34..0]), _used_70)[34..0]
    )
    _used_72 = mux(ram_wwl[35], _used_71, mux(ram_rwl[35], cat(_used_70[63..36], lit(1, width: 1), _used_70[34..0]), _used_70))
    _used_73 = cat(
      mux(ram_rwl[36], cat(_used_72[63..37], lit(1, width: 1), _used_72[35..0]), _used_72)[63..37],
      tte_ubit,
      mux(ram_rwl[36], cat(_used_72[63..37], lit(1, width: 1), _used_72[35..0]), _used_72)[35..0]
    )
    _used_74 = mux(ram_wwl[36], _used_73, mux(ram_rwl[36], cat(_used_72[63..37], lit(1, width: 1), _used_72[35..0]), _used_72))
    _used_75 = cat(
      mux(ram_rwl[37], cat(_used_74[63..38], lit(1, width: 1), _used_74[36..0]), _used_74)[63..38],
      tte_ubit,
      mux(ram_rwl[37], cat(_used_74[63..38], lit(1, width: 1), _used_74[36..0]), _used_74)[36..0]
    )
    _used_76 = mux(ram_wwl[37], _used_75, mux(ram_rwl[37], cat(_used_74[63..38], lit(1, width: 1), _used_74[36..0]), _used_74))
    _used_77 = cat(
      mux(ram_rwl[38], cat(_used_76[63..39], lit(1, width: 1), _used_76[37..0]), _used_76)[63..39],
      tte_ubit,
      mux(ram_rwl[38], cat(_used_76[63..39], lit(1, width: 1), _used_76[37..0]), _used_76)[37..0]
    )
    _used_78 = mux(ram_wwl[38], _used_77, mux(ram_rwl[38], cat(_used_76[63..39], lit(1, width: 1), _used_76[37..0]), _used_76))
    _used_79 = cat(
      mux(ram_rwl[39], cat(_used_78[63..40], lit(1, width: 1), _used_78[38..0]), _used_78)[63..40],
      tte_ubit,
      mux(ram_rwl[39], cat(_used_78[63..40], lit(1, width: 1), _used_78[38..0]), _used_78)[38..0]
    )
    _used_80 = mux(ram_wwl[39], _used_79, mux(ram_rwl[39], cat(_used_78[63..40], lit(1, width: 1), _used_78[38..0]), _used_78))
    _used_81 = cat(
      mux(ram_rwl[40], cat(_used_80[63..41], lit(1, width: 1), _used_80[39..0]), _used_80)[63..41],
      tte_ubit,
      mux(ram_rwl[40], cat(_used_80[63..41], lit(1, width: 1), _used_80[39..0]), _used_80)[39..0]
    )
    _used_82 = mux(ram_wwl[40], _used_81, mux(ram_rwl[40], cat(_used_80[63..41], lit(1, width: 1), _used_80[39..0]), _used_80))
    _used_83 = cat(
      mux(ram_rwl[41], cat(_used_82[63..42], lit(1, width: 1), _used_82[40..0]), _used_82)[63..42],
      tte_ubit,
      mux(ram_rwl[41], cat(_used_82[63..42], lit(1, width: 1), _used_82[40..0]), _used_82)[40..0]
    )
    _used_84 = mux(ram_wwl[41], _used_83, mux(ram_rwl[41], cat(_used_82[63..42], lit(1, width: 1), _used_82[40..0]), _used_82))
    _used_85 = cat(
      mux(ram_rwl[42], cat(_used_84[63..43], lit(1, width: 1), _used_84[41..0]), _used_84)[63..43],
      tte_ubit,
      mux(ram_rwl[42], cat(_used_84[63..43], lit(1, width: 1), _used_84[41..0]), _used_84)[41..0]
    )
    _used_86 = mux(ram_wwl[42], _used_85, mux(ram_rwl[42], cat(_used_84[63..43], lit(1, width: 1), _used_84[41..0]), _used_84))
    _used_87 = cat(
      mux(ram_rwl[43], cat(_used_86[63..44], lit(1, width: 1), _used_86[42..0]), _used_86)[63..44],
      tte_ubit,
      mux(ram_rwl[43], cat(_used_86[63..44], lit(1, width: 1), _used_86[42..0]), _used_86)[42..0]
    )
    _used_88 = mux(ram_wwl[43], _used_87, mux(ram_rwl[43], cat(_used_86[63..44], lit(1, width: 1), _used_86[42..0]), _used_86))
    _used_89 = cat(
      mux(ram_rwl[44], cat(_used_88[63..45], lit(1, width: 1), _used_88[43..0]), _used_88)[63..45],
      tte_ubit,
      mux(ram_rwl[44], cat(_used_88[63..45], lit(1, width: 1), _used_88[43..0]), _used_88)[43..0]
    )
    _used_90 = mux(ram_wwl[44], _used_89, mux(ram_rwl[44], cat(_used_88[63..45], lit(1, width: 1), _used_88[43..0]), _used_88))
    _used_91 = cat(
      mux(ram_rwl[45], cat(_used_90[63..46], lit(1, width: 1), _used_90[44..0]), _used_90)[63..46],
      tte_ubit,
      mux(ram_rwl[45], cat(_used_90[63..46], lit(1, width: 1), _used_90[44..0]), _used_90)[44..0]
    )
    _used_92 = mux(ram_wwl[45], _used_91, mux(ram_rwl[45], cat(_used_90[63..46], lit(1, width: 1), _used_90[44..0]), _used_90))
    _used_93 = cat(
      mux(ram_rwl[46], cat(_used_92[63..47], lit(1, width: 1), _used_92[45..0]), _used_92)[63..47],
      tte_ubit,
      mux(ram_rwl[46], cat(_used_92[63..47], lit(1, width: 1), _used_92[45..0]), _used_92)[45..0]
    )
    _used_94 = mux(ram_wwl[46], _used_93, mux(ram_rwl[46], cat(_used_92[63..47], lit(1, width: 1), _used_92[45..0]), _used_92))
    _used_95 = cat(
      mux(ram_rwl[47], cat(_used_94[63..48], lit(1, width: 1), _used_94[46..0]), _used_94)[63..48],
      tte_ubit,
      mux(ram_rwl[47], cat(_used_94[63..48], lit(1, width: 1), _used_94[46..0]), _used_94)[46..0]
    )
    _used_96 = mux(ram_wwl[47], _used_95, mux(ram_rwl[47], cat(_used_94[63..48], lit(1, width: 1), _used_94[46..0]), _used_94))
    _used_97 = cat(
      mux(ram_rwl[48], cat(_used_96[63..49], lit(1, width: 1), _used_96[47..0]), _used_96)[63..49],
      tte_ubit,
      mux(ram_rwl[48], cat(_used_96[63..49], lit(1, width: 1), _used_96[47..0]), _used_96)[47..0]
    )
    _used_98 = mux(ram_wwl[48], _used_97, mux(ram_rwl[48], cat(_used_96[63..49], lit(1, width: 1), _used_96[47..0]), _used_96))
    _used_99 = cat(
      mux(ram_rwl[49], cat(_used_98[63..50], lit(1, width: 1), _used_98[48..0]), _used_98)[63..50],
      tte_ubit,
      mux(ram_rwl[49], cat(_used_98[63..50], lit(1, width: 1), _used_98[48..0]), _used_98)[48..0]
    )
    _used_100 = mux(ram_wwl[49], _used_99, mux(ram_rwl[49], cat(_used_98[63..50], lit(1, width: 1), _used_98[48..0]), _used_98))
    _used_101 = cat(
      mux(ram_rwl[50], cat(_used_100[63..51], lit(1, width: 1), _used_100[49..0]), _used_100)[63..51],
      tte_ubit,
      mux(ram_rwl[50], cat(_used_100[63..51], lit(1, width: 1), _used_100[49..0]), _used_100)[49..0]
    )
    _used_102 = mux(ram_wwl[50], _used_101, mux(ram_rwl[50], cat(_used_100[63..51], lit(1, width: 1), _used_100[49..0]), _used_100))
    _used_103 = cat(
      mux(ram_rwl[51], cat(_used_102[63..52], lit(1, width: 1), _used_102[50..0]), _used_102)[63..52],
      tte_ubit,
      mux(ram_rwl[51], cat(_used_102[63..52], lit(1, width: 1), _used_102[50..0]), _used_102)[50..0]
    )
    _used_104 = mux(ram_wwl[51], _used_103, mux(ram_rwl[51], cat(_used_102[63..52], lit(1, width: 1), _used_102[50..0]), _used_102))
    _used_105 = cat(
      mux(ram_rwl[52], cat(_used_104[63..53], lit(1, width: 1), _used_104[51..0]), _used_104)[63..53],
      tte_ubit,
      mux(ram_rwl[52], cat(_used_104[63..53], lit(1, width: 1), _used_104[51..0]), _used_104)[51..0]
    )
    _used_106 = mux(ram_wwl[52], _used_105, mux(ram_rwl[52], cat(_used_104[63..53], lit(1, width: 1), _used_104[51..0]), _used_104))
    _used_107 = cat(
      mux(ram_rwl[53], cat(_used_106[63..54], lit(1, width: 1), _used_106[52..0]), _used_106)[63..54],
      tte_ubit,
      mux(ram_rwl[53], cat(_used_106[63..54], lit(1, width: 1), _used_106[52..0]), _used_106)[52..0]
    )
    _used_108 = mux(ram_wwl[53], _used_107, mux(ram_rwl[53], cat(_used_106[63..54], lit(1, width: 1), _used_106[52..0]), _used_106))
    _used_109 = cat(
      mux(ram_rwl[54], cat(_used_108[63..55], lit(1, width: 1), _used_108[53..0]), _used_108)[63..55],
      tte_ubit,
      mux(ram_rwl[54], cat(_used_108[63..55], lit(1, width: 1), _used_108[53..0]), _used_108)[53..0]
    )
    _used_110 = mux(ram_wwl[54], _used_109, mux(ram_rwl[54], cat(_used_108[63..55], lit(1, width: 1), _used_108[53..0]), _used_108))
    _used_111 = cat(
      mux(ram_rwl[55], cat(_used_110[63..56], lit(1, width: 1), _used_110[54..0]), _used_110)[63..56],
      tte_ubit,
      mux(ram_rwl[55], cat(_used_110[63..56], lit(1, width: 1), _used_110[54..0]), _used_110)[54..0]
    )
    _used_112 = mux(ram_wwl[55], _used_111, mux(ram_rwl[55], cat(_used_110[63..56], lit(1, width: 1), _used_110[54..0]), _used_110))
    _used_113 = cat(
      mux(ram_rwl[56], cat(_used_112[63..57], lit(1, width: 1), _used_112[55..0]), _used_112)[63..57],
      tte_ubit,
      mux(ram_rwl[56], cat(_used_112[63..57], lit(1, width: 1), _used_112[55..0]), _used_112)[55..0]
    )
    _used_114 = mux(ram_wwl[56], _used_113, mux(ram_rwl[56], cat(_used_112[63..57], lit(1, width: 1), _used_112[55..0]), _used_112))
    _used_115 = cat(
      mux(ram_rwl[57], cat(_used_114[63..58], lit(1, width: 1), _used_114[56..0]), _used_114)[63..58],
      tte_ubit,
      mux(ram_rwl[57], cat(_used_114[63..58], lit(1, width: 1), _used_114[56..0]), _used_114)[56..0]
    )
    _used_116 = mux(ram_wwl[57], _used_115, mux(ram_rwl[57], cat(_used_114[63..58], lit(1, width: 1), _used_114[56..0]), _used_114))
    _used_117 = cat(
      mux(ram_rwl[58], cat(_used_116[63..59], lit(1, width: 1), _used_116[57..0]), _used_116)[63..59],
      tte_ubit,
      mux(ram_rwl[58], cat(_used_116[63..59], lit(1, width: 1), _used_116[57..0]), _used_116)[57..0]
    )
    _used_118 = mux(ram_wwl[58], _used_117, mux(ram_rwl[58], cat(_used_116[63..59], lit(1, width: 1), _used_116[57..0]), _used_116))
    _used_119 = cat(
      mux(ram_rwl[59], cat(_used_118[63..60], lit(1, width: 1), _used_118[58..0]), _used_118)[63..60],
      tte_ubit,
      mux(ram_rwl[59], cat(_used_118[63..60], lit(1, width: 1), _used_118[58..0]), _used_118)[58..0]
    )
    _used_120 = mux(ram_wwl[59], _used_119, mux(ram_rwl[59], cat(_used_118[63..60], lit(1, width: 1), _used_118[58..0]), _used_118))
    _used_121 = cat(
      mux(ram_rwl[60], cat(_used_120[63..61], lit(1, width: 1), _used_120[59..0]), _used_120)[63..61],
      tte_ubit,
      mux(ram_rwl[60], cat(_used_120[63..61], lit(1, width: 1), _used_120[59..0]), _used_120)[59..0]
    )
    _used_122 = mux(ram_wwl[60], _used_121, mux(ram_rwl[60], cat(_used_120[63..61], lit(1, width: 1), _used_120[59..0]), _used_120))
    _used_123 = cat(
      mux(ram_rwl[61], cat(_used_122[63..62], lit(1, width: 1), _used_122[60..0]), _used_122)[63..62],
      tte_ubit,
      mux(ram_rwl[61], cat(_used_122[63..62], lit(1, width: 1), _used_122[60..0]), _used_122)[60..0]
    )
    _used_124 = mux(ram_wwl[61], _used_123, mux(ram_rwl[61], cat(_used_122[63..62], lit(1, width: 1), _used_122[60..0]), _used_122))
    _used_125 = cat(
      mux(ram_rwl[62], cat(_used_124[63], lit(1, width: 1), _used_124[61..0]), _used_124)[63],
      tte_ubit,
      mux(ram_rwl[62], cat(_used_124[63], lit(1, width: 1), _used_124[61..0]), _used_124)[61..0]
    )
    _used_126 = mux(ram_wwl[62], _used_125, mux(ram_rwl[62], cat(_used_124[63], lit(1, width: 1), _used_124[61..0]), _used_124))
    _used_127 = mux(ram_wwl[63], cat(tte_ubit, mux(ram_rwl[63], cat(lit(1, width: 1), _used_126[62..0]), _used_126)[62..0]), mux(ram_rwl[63], cat(lit(1, width: 1), _used_126[62..0]), _used_126))
    used <= mux(((~all_entries_used) & (((~tlb_bypass) & tlb_cam_flopped) | tlb_wr_flopped)), _used_127, mux(all_entries_used, lit(0, width: 64), used))
  end

  behavior do
    all_entries_used <= (reduce_and(used) & (~disable_clear_ubit))
    rd_tte_u_bit <= rd_tte_u_bit_in
    l1clk_n <= (~l1clk)
    _done_128 = mux((ram_rwl[1] & (~reduce_or(mux(ram_rwl[0], lit(1, width: 32), lit(0, width: 32))))), lit(1, width: 32), mux(ram_rwl[0], lit(1, width: 32), lit(0, width: 32)))
    _done_129 = (ram_rwl[3] & (~reduce_or(mux((ram_rwl[2] & (~reduce_or(_done_128))), lit(1, width: 32), _done_128))))
    _done_130 = mux(_done_129, lit(1, width: 32), mux((ram_rwl[2] & (~reduce_or(_done_128))), lit(1, width: 32), _done_128))
    _done_131 = (ram_rwl[5] & (~reduce_or(mux((ram_rwl[4] & (~reduce_or(_done_130))), lit(1, width: 32), _done_130))))
    _done_132 = mux(_done_131, lit(1, width: 32), mux((ram_rwl[4] & (~reduce_or(_done_130))), lit(1, width: 32), _done_130))
    _done_133 = (ram_rwl[7] & (~reduce_or(mux((ram_rwl[6] & (~reduce_or(_done_132))), lit(1, width: 32), _done_132))))
    _done_134 = mux(_done_133, lit(1, width: 32), mux((ram_rwl[6] & (~reduce_or(_done_132))), lit(1, width: 32), _done_132))
    _done_135 = (ram_rwl[9] & (~reduce_or(mux((ram_rwl[8] & (~reduce_or(_done_134))), lit(1, width: 32), _done_134))))
    _done_136 = mux(_done_135, lit(1, width: 32), mux((ram_rwl[8] & (~reduce_or(_done_134))), lit(1, width: 32), _done_134))
    _done_137 = (ram_rwl[11] & (~reduce_or(mux((ram_rwl[10] & (~reduce_or(_done_136))), lit(1, width: 32), _done_136))))
    _done_138 = mux(_done_137, lit(1, width: 32), mux((ram_rwl[10] & (~reduce_or(_done_136))), lit(1, width: 32), _done_136))
    _done_139 = (ram_rwl[13] & (~reduce_or(mux((ram_rwl[12] & (~reduce_or(_done_138))), lit(1, width: 32), _done_138))))
    _done_140 = mux(_done_139, lit(1, width: 32), mux((ram_rwl[12] & (~reduce_or(_done_138))), lit(1, width: 32), _done_138))
    _done_141 = (ram_rwl[15] & (~reduce_or(mux((ram_rwl[14] & (~reduce_or(_done_140))), lit(1, width: 32), _done_140))))
    _done_142 = mux(_done_141, lit(1, width: 32), mux((ram_rwl[14] & (~reduce_or(_done_140))), lit(1, width: 32), _done_140))
    _done_143 = (ram_rwl[17] & (~reduce_or(mux((ram_rwl[16] & (~reduce_or(_done_142))), lit(1, width: 32), _done_142))))
    _done_144 = mux(_done_143, lit(1, width: 32), mux((ram_rwl[16] & (~reduce_or(_done_142))), lit(1, width: 32), _done_142))
    _done_145 = (ram_rwl[19] & (~reduce_or(mux((ram_rwl[18] & (~reduce_or(_done_144))), lit(1, width: 32), _done_144))))
    _done_146 = mux(_done_145, lit(1, width: 32), mux((ram_rwl[18] & (~reduce_or(_done_144))), lit(1, width: 32), _done_144))
    _done_147 = (ram_rwl[21] & (~reduce_or(mux((ram_rwl[20] & (~reduce_or(_done_146))), lit(1, width: 32), _done_146))))
    _done_148 = mux(_done_147, lit(1, width: 32), mux((ram_rwl[20] & (~reduce_or(_done_146))), lit(1, width: 32), _done_146))
    _done_149 = (ram_rwl[23] & (~reduce_or(mux((ram_rwl[22] & (~reduce_or(_done_148))), lit(1, width: 32), _done_148))))
    _done_150 = mux(_done_149, lit(1, width: 32), mux((ram_rwl[22] & (~reduce_or(_done_148))), lit(1, width: 32), _done_148))
    _done_151 = (ram_rwl[25] & (~reduce_or(mux((ram_rwl[24] & (~reduce_or(_done_150))), lit(1, width: 32), _done_150))))
    _done_152 = mux(_done_151, lit(1, width: 32), mux((ram_rwl[24] & (~reduce_or(_done_150))), lit(1, width: 32), _done_150))
    _done_153 = (ram_rwl[27] & (~reduce_or(mux((ram_rwl[26] & (~reduce_or(_done_152))), lit(1, width: 32), _done_152))))
    _done_154 = mux(_done_153, lit(1, width: 32), mux((ram_rwl[26] & (~reduce_or(_done_152))), lit(1, width: 32), _done_152))
    _done_155 = (ram_rwl[29] & (~reduce_or(mux((ram_rwl[28] & (~reduce_or(_done_154))), lit(1, width: 32), _done_154))))
    _done_156 = mux(_done_155, lit(1, width: 32), mux((ram_rwl[28] & (~reduce_or(_done_154))), lit(1, width: 32), _done_154))
    _done_157 = (ram_rwl[31] & (~reduce_or(mux((ram_rwl[30] & (~reduce_or(_done_156))), lit(1, width: 32), _done_156))))
    _done_158 = mux(_done_157, lit(1, width: 32), mux((ram_rwl[30] & (~reduce_or(_done_156))), lit(1, width: 32), _done_156))
    _done_159 = (ram_rwl[33] & (~reduce_or(mux((ram_rwl[32] & (~reduce_or(_done_158))), lit(1, width: 32), _done_158))))
    _done_160 = mux(_done_159, lit(1, width: 32), mux((ram_rwl[32] & (~reduce_or(_done_158))), lit(1, width: 32), _done_158))
    _done_161 = (ram_rwl[35] & (~reduce_or(mux((ram_rwl[34] & (~reduce_or(_done_160))), lit(1, width: 32), _done_160))))
    _done_162 = mux(_done_161, lit(1, width: 32), mux((ram_rwl[34] & (~reduce_or(_done_160))), lit(1, width: 32), _done_160))
    _done_163 = (ram_rwl[37] & (~reduce_or(mux((ram_rwl[36] & (~reduce_or(_done_162))), lit(1, width: 32), _done_162))))
    _done_164 = mux(_done_163, lit(1, width: 32), mux((ram_rwl[36] & (~reduce_or(_done_162))), lit(1, width: 32), _done_162))
    _done_165 = (ram_rwl[39] & (~reduce_or(mux((ram_rwl[38] & (~reduce_or(_done_164))), lit(1, width: 32), _done_164))))
    _done_166 = mux(_done_165, lit(1, width: 32), mux((ram_rwl[38] & (~reduce_or(_done_164))), lit(1, width: 32), _done_164))
    _done_167 = (ram_rwl[41] & (~reduce_or(mux((ram_rwl[40] & (~reduce_or(_done_166))), lit(1, width: 32), _done_166))))
    _done_168 = mux(_done_167, lit(1, width: 32), mux((ram_rwl[40] & (~reduce_or(_done_166))), lit(1, width: 32), _done_166))
    _done_169 = (ram_rwl[43] & (~reduce_or(mux((ram_rwl[42] & (~reduce_or(_done_168))), lit(1, width: 32), _done_168))))
    _done_170 = mux(_done_169, lit(1, width: 32), mux((ram_rwl[42] & (~reduce_or(_done_168))), lit(1, width: 32), _done_168))
    _done_171 = (ram_rwl[45] & (~reduce_or(mux((ram_rwl[44] & (~reduce_or(_done_170))), lit(1, width: 32), _done_170))))
    _done_172 = mux(_done_171, lit(1, width: 32), mux((ram_rwl[44] & (~reduce_or(_done_170))), lit(1, width: 32), _done_170))
    _done_173 = (ram_rwl[47] & (~reduce_or(mux((ram_rwl[46] & (~reduce_or(_done_172))), lit(1, width: 32), _done_172))))
    _done_174 = mux(_done_173, lit(1, width: 32), mux((ram_rwl[46] & (~reduce_or(_done_172))), lit(1, width: 32), _done_172))
    _done_175 = (ram_rwl[49] & (~reduce_or(mux((ram_rwl[48] & (~reduce_or(_done_174))), lit(1, width: 32), _done_174))))
    _done_176 = mux(_done_175, lit(1, width: 32), mux((ram_rwl[48] & (~reduce_or(_done_174))), lit(1, width: 32), _done_174))
    _done_177 = (ram_rwl[51] & (~reduce_or(mux((ram_rwl[50] & (~reduce_or(_done_176))), lit(1, width: 32), _done_176))))
    _done_178 = mux(_done_177, lit(1, width: 32), mux((ram_rwl[50] & (~reduce_or(_done_176))), lit(1, width: 32), _done_176))
    _done_179 = (ram_rwl[53] & (~reduce_or(mux((ram_rwl[52] & (~reduce_or(_done_178))), lit(1, width: 32), _done_178))))
    _done_180 = mux(_done_179, lit(1, width: 32), mux((ram_rwl[52] & (~reduce_or(_done_178))), lit(1, width: 32), _done_178))
    _done_181 = (ram_rwl[55] & (~reduce_or(mux((ram_rwl[54] & (~reduce_or(_done_180))), lit(1, width: 32), _done_180))))
    _done_182 = mux(_done_181, lit(1, width: 32), mux((ram_rwl[54] & (~reduce_or(_done_180))), lit(1, width: 32), _done_180))
    _done_183 = (ram_rwl[57] & (~reduce_or(mux((ram_rwl[56] & (~reduce_or(_done_182))), lit(1, width: 32), _done_182))))
    _done_184 = mux(_done_183, lit(1, width: 32), mux((ram_rwl[56] & (~reduce_or(_done_182))), lit(1, width: 32), _done_182))
    _done_185 = (ram_rwl[59] & (~reduce_or(mux((ram_rwl[58] & (~reduce_or(_done_184))), lit(1, width: 32), _done_184))))
    _done_186 = mux(_done_185, lit(1, width: 32), mux((ram_rwl[58] & (~reduce_or(_done_184))), lit(1, width: 32), _done_184))
    _done_187 = (ram_rwl[61] & (~reduce_or(mux((ram_rwl[60] & (~reduce_or(_done_186))), lit(1, width: 32), _done_186))))
    _done_188 = mux(_done_187, lit(1, width: 32), mux((ram_rwl[60] & (~reduce_or(_done_186))), lit(1, width: 32), _done_186))
    _done_189 = (ram_rwl[63] & (~reduce_or(mux((ram_rwl[62] & (~reduce_or(_done_188))), lit(1, width: 32), _done_188))))
    _done_190 = mux(_done_189, lit(1, width: 32), mux((ram_rwl[62] & (~reduce_or(_done_188))), lit(1, width: 32), _done_188))
    done <= mux((tlb_rd_flopped & reduce_or(ram_rwl)), _done_190, lit(0, width: 32))
    _rd_tte_u_bit_in_191 = mux((ram_rwl[1] & (~reduce_or(mux(ram_rwl[0], lit(1, width: 32), lit(0, width: 32))))), used[1], mux(ram_rwl[0], used[0], lit(0, width: 1)))
    _rd_tte_u_bit_in_192 = mux(_done_129, used[3], mux((ram_rwl[2] & (~reduce_or(_done_128))), used[2], _rd_tte_u_bit_in_191))
    _rd_tte_u_bit_in_193 = mux(_done_131, used[5], mux((ram_rwl[4] & (~reduce_or(_done_130))), used[4], _rd_tte_u_bit_in_192))
    _rd_tte_u_bit_in_194 = mux(_done_133, used[7], mux((ram_rwl[6] & (~reduce_or(_done_132))), used[6], _rd_tte_u_bit_in_193))
    _rd_tte_u_bit_in_195 = mux(_done_135, used[9], mux((ram_rwl[8] & (~reduce_or(_done_134))), used[8], _rd_tte_u_bit_in_194))
    _rd_tte_u_bit_in_196 = mux(_done_137, used[11], mux((ram_rwl[10] & (~reduce_or(_done_136))), used[10], _rd_tte_u_bit_in_195))
    _rd_tte_u_bit_in_197 = mux(_done_139, used[13], mux((ram_rwl[12] & (~reduce_or(_done_138))), used[12], _rd_tte_u_bit_in_196))
    _rd_tte_u_bit_in_198 = mux(_done_141, used[15], mux((ram_rwl[14] & (~reduce_or(_done_140))), used[14], _rd_tte_u_bit_in_197))
    _rd_tte_u_bit_in_199 = mux(_done_143, used[17], mux((ram_rwl[16] & (~reduce_or(_done_142))), used[16], _rd_tte_u_bit_in_198))
    _rd_tte_u_bit_in_200 = mux(_done_145, used[19], mux((ram_rwl[18] & (~reduce_or(_done_144))), used[18], _rd_tte_u_bit_in_199))
    _rd_tte_u_bit_in_201 = mux(_done_147, used[21], mux((ram_rwl[20] & (~reduce_or(_done_146))), used[20], _rd_tte_u_bit_in_200))
    _rd_tte_u_bit_in_202 = mux(_done_149, used[23], mux((ram_rwl[22] & (~reduce_or(_done_148))), used[22], _rd_tte_u_bit_in_201))
    _rd_tte_u_bit_in_203 = mux(_done_151, used[25], mux((ram_rwl[24] & (~reduce_or(_done_150))), used[24], _rd_tte_u_bit_in_202))
    _rd_tte_u_bit_in_204 = mux(_done_153, used[27], mux((ram_rwl[26] & (~reduce_or(_done_152))), used[26], _rd_tte_u_bit_in_203))
    _rd_tte_u_bit_in_205 = mux(_done_155, used[29], mux((ram_rwl[28] & (~reduce_or(_done_154))), used[28], _rd_tte_u_bit_in_204))
    _rd_tte_u_bit_in_206 = mux(_done_157, used[31], mux((ram_rwl[30] & (~reduce_or(_done_156))), used[30], _rd_tte_u_bit_in_205))
    _rd_tte_u_bit_in_207 = mux(_done_159, used[33], mux((ram_rwl[32] & (~reduce_or(_done_158))), used[32], _rd_tte_u_bit_in_206))
    _rd_tte_u_bit_in_208 = mux(_done_161, used[35], mux((ram_rwl[34] & (~reduce_or(_done_160))), used[34], _rd_tte_u_bit_in_207))
    _rd_tte_u_bit_in_209 = mux(_done_163, used[37], mux((ram_rwl[36] & (~reduce_or(_done_162))), used[36], _rd_tte_u_bit_in_208))
    _rd_tte_u_bit_in_210 = mux(_done_165, used[39], mux((ram_rwl[38] & (~reduce_or(_done_164))), used[38], _rd_tte_u_bit_in_209))
    _rd_tte_u_bit_in_211 = mux(_done_167, used[41], mux((ram_rwl[40] & (~reduce_or(_done_166))), used[40], _rd_tte_u_bit_in_210))
    _rd_tte_u_bit_in_212 = mux(_done_169, used[43], mux((ram_rwl[42] & (~reduce_or(_done_168))), used[42], _rd_tte_u_bit_in_211))
    _rd_tte_u_bit_in_213 = mux(_done_171, used[45], mux((ram_rwl[44] & (~reduce_or(_done_170))), used[44], _rd_tte_u_bit_in_212))
    _rd_tte_u_bit_in_214 = mux(_done_173, used[47], mux((ram_rwl[46] & (~reduce_or(_done_172))), used[46], _rd_tte_u_bit_in_213))
    _rd_tte_u_bit_in_215 = mux(_done_175, used[49], mux((ram_rwl[48] & (~reduce_or(_done_174))), used[48], _rd_tte_u_bit_in_214))
    _rd_tte_u_bit_in_216 = mux(_done_177, used[51], mux((ram_rwl[50] & (~reduce_or(_done_176))), used[50], _rd_tte_u_bit_in_215))
    _rd_tte_u_bit_in_217 = mux(_done_179, used[53], mux((ram_rwl[52] & (~reduce_or(_done_178))), used[52], _rd_tte_u_bit_in_216))
    _rd_tte_u_bit_in_218 = mux(_done_181, used[55], mux((ram_rwl[54] & (~reduce_or(_done_180))), used[54], _rd_tte_u_bit_in_217))
    _rd_tte_u_bit_in_219 = mux(_done_183, used[57], mux((ram_rwl[56] & (~reduce_or(_done_182))), used[56], _rd_tte_u_bit_in_218))
    _rd_tte_u_bit_in_220 = mux(_done_185, used[59], mux((ram_rwl[58] & (~reduce_or(_done_184))), used[58], _rd_tte_u_bit_in_219))
    _rd_tte_u_bit_in_221 = mux(_done_187, used[61], mux((ram_rwl[60] & (~reduce_or(_done_186))), used[60], _rd_tte_u_bit_in_220))
    _rd_tte_u_bit_in_222 = mux(_done_189, used[63], mux((ram_rwl[62] & (~reduce_or(_done_188))), used[62], _rd_tte_u_bit_in_221))
    rd_tte_u_bit_in <= mux((tlb_rd_flopped & reduce_or(ram_rwl)), _rd_tte_u_bit_in_222, lit(0, width: 1))
  end
end
