# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_tlu_dec64.v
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

# design/sys/iop/sparc/tlu/rtl/sparc_tlu_dec64.v:28 (fixed configuration)
class SparcTluDec64 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_tlu_dec64"
  end

  output :out, width: 64
  input :_in, width: 6

  wire :i, width: 32

  behavior do
    _out_1 = cat(
      mux((lit(0, width: 6) == _in), lit(1, width: 64), lit(0, width: 64))[63..2], lit(1, width: 1),
      mux((lit(0, width: 6) == _in), lit(1, width: 64), lit(0, width: 64))[0]
    )
    _out_2 = cat(
      mux((lit(0, width: 6) == _in), lit(1, width: 64), lit(0, width: 64))[63..2], lit(0, width: 1),
      mux((lit(0, width: 6) == _in), lit(1, width: 64), lit(0, width: 64))[0]
    )
    _out_3 = cat(
      mux((lit(1, width: 6) == _in), _out_1, _out_2)[63..3], lit(1, width: 1),
      mux((lit(1, width: 6) == _in), _out_1, _out_2)[1..0]
    )
    _out_4 = cat(
      mux((lit(1, width: 6) == _in), _out_1, _out_2)[63..3], lit(0, width: 1),
      mux((lit(1, width: 6) == _in), _out_1, _out_2)[1..0]
    )
    _out_5 = cat(
      mux((lit(2, width: 6) == _in), _out_3, _out_4)[63..4], lit(1, width: 1),
      mux((lit(2, width: 6) == _in), _out_3, _out_4)[2..0]
    )
    _out_6 = cat(
      mux((lit(2, width: 6) == _in), _out_3, _out_4)[63..4], lit(0, width: 1),
      mux((lit(2, width: 6) == _in), _out_3, _out_4)[2..0]
    )
    _out_7 = cat(
      mux((lit(3, width: 6) == _in), _out_5, _out_6)[63..5], lit(1, width: 1),
      mux((lit(3, width: 6) == _in), _out_5, _out_6)[3..0]
    )
    _out_8 = cat(
      mux((lit(3, width: 6) == _in), _out_5, _out_6)[63..5], lit(0, width: 1),
      mux((lit(3, width: 6) == _in), _out_5, _out_6)[3..0]
    )
    _out_9 = cat(
      mux((lit(4, width: 6) == _in), _out_7, _out_8)[63..6], lit(1, width: 1),
      mux((lit(4, width: 6) == _in), _out_7, _out_8)[4..0]
    )
    _out_10 = cat(
      mux((lit(4, width: 6) == _in), _out_7, _out_8)[63..6], lit(0, width: 1),
      mux((lit(4, width: 6) == _in), _out_7, _out_8)[4..0]
    )
    _out_11 = cat(
      mux((lit(5, width: 6) == _in), _out_9, _out_10)[63..7], lit(1, width: 1),
      mux((lit(5, width: 6) == _in), _out_9, _out_10)[5..0]
    )
    _out_12 = cat(
      mux((lit(5, width: 6) == _in), _out_9, _out_10)[63..7], lit(0, width: 1),
      mux((lit(5, width: 6) == _in), _out_9, _out_10)[5..0]
    )
    _out_13 = cat(
      mux((lit(6, width: 6) == _in), _out_11, _out_12)[63..8], lit(1, width: 1),
      mux((lit(6, width: 6) == _in), _out_11, _out_12)[6..0]
    )
    _out_14 = cat(
      mux((lit(6, width: 6) == _in), _out_11, _out_12)[63..8], lit(0, width: 1),
      mux((lit(6, width: 6) == _in), _out_11, _out_12)[6..0]
    )
    _out_15 = cat(
      mux((lit(7, width: 6) == _in), _out_13, _out_14)[63..9], lit(1, width: 1),
      mux((lit(7, width: 6) == _in), _out_13, _out_14)[7..0]
    )
    _out_16 = cat(
      mux((lit(7, width: 6) == _in), _out_13, _out_14)[63..9], lit(0, width: 1),
      mux((lit(7, width: 6) == _in), _out_13, _out_14)[7..0]
    )
    _out_17 = cat(
      mux((lit(8, width: 6) == _in), _out_15, _out_16)[63..10], lit(1, width: 1),
      mux((lit(8, width: 6) == _in), _out_15, _out_16)[8..0]
    )
    _out_18 = cat(
      mux((lit(8, width: 6) == _in), _out_15, _out_16)[63..10], lit(0, width: 1),
      mux((lit(8, width: 6) == _in), _out_15, _out_16)[8..0]
    )
    _out_19 = cat(
      mux((lit(9, width: 6) == _in), _out_17, _out_18)[63..11], lit(1, width: 1),
      mux((lit(9, width: 6) == _in), _out_17, _out_18)[9..0]
    )
    _out_20 = cat(
      mux((lit(9, width: 6) == _in), _out_17, _out_18)[63..11], lit(0, width: 1),
      mux((lit(9, width: 6) == _in), _out_17, _out_18)[9..0]
    )
    _out_21 = cat(
      mux((lit(10, width: 6) == _in), _out_19, _out_20)[63..12], lit(1, width: 1),
      mux((lit(10, width: 6) == _in), _out_19, _out_20)[10..0]
    )
    _out_22 = cat(
      mux((lit(10, width: 6) == _in), _out_19, _out_20)[63..12], lit(0, width: 1),
      mux((lit(10, width: 6) == _in), _out_19, _out_20)[10..0]
    )
    _out_23 = cat(
      mux((lit(11, width: 6) == _in), _out_21, _out_22)[63..13], lit(1, width: 1),
      mux((lit(11, width: 6) == _in), _out_21, _out_22)[11..0]
    )
    _out_24 = cat(
      mux((lit(11, width: 6) == _in), _out_21, _out_22)[63..13], lit(0, width: 1),
      mux((lit(11, width: 6) == _in), _out_21, _out_22)[11..0]
    )
    _out_25 = cat(
      mux((lit(12, width: 6) == _in), _out_23, _out_24)[63..14], lit(1, width: 1),
      mux((lit(12, width: 6) == _in), _out_23, _out_24)[12..0]
    )
    _out_26 = cat(
      mux((lit(12, width: 6) == _in), _out_23, _out_24)[63..14], lit(0, width: 1),
      mux((lit(12, width: 6) == _in), _out_23, _out_24)[12..0]
    )
    _out_27 = cat(
      mux((lit(13, width: 6) == _in), _out_25, _out_26)[63..15], lit(1, width: 1),
      mux((lit(13, width: 6) == _in), _out_25, _out_26)[13..0]
    )
    _out_28 = cat(
      mux((lit(13, width: 6) == _in), _out_25, _out_26)[63..15], lit(0, width: 1),
      mux((lit(13, width: 6) == _in), _out_25, _out_26)[13..0]
    )
    _out_29 = cat(
      mux((lit(14, width: 6) == _in), _out_27, _out_28)[63..16], lit(1, width: 1),
      mux((lit(14, width: 6) == _in), _out_27, _out_28)[14..0]
    )
    _out_30 = cat(
      mux((lit(14, width: 6) == _in), _out_27, _out_28)[63..16], lit(0, width: 1),
      mux((lit(14, width: 6) == _in), _out_27, _out_28)[14..0]
    )
    _out_31 = cat(
      mux((lit(15, width: 6) == _in), _out_29, _out_30)[63..17], lit(1, width: 1),
      mux((lit(15, width: 6) == _in), _out_29, _out_30)[15..0]
    )
    _out_32 = cat(
      mux((lit(15, width: 6) == _in), _out_29, _out_30)[63..17], lit(0, width: 1),
      mux((lit(15, width: 6) == _in), _out_29, _out_30)[15..0]
    )
    _out_33 = cat(
      mux((lit(16, width: 6) == _in), _out_31, _out_32)[63..18], lit(1, width: 1),
      mux((lit(16, width: 6) == _in), _out_31, _out_32)[16..0]
    )
    _out_34 = cat(
      mux((lit(16, width: 6) == _in), _out_31, _out_32)[63..18], lit(0, width: 1),
      mux((lit(16, width: 6) == _in), _out_31, _out_32)[16..0]
    )
    _out_35 = cat(
      mux((lit(17, width: 6) == _in), _out_33, _out_34)[63..19], lit(1, width: 1),
      mux((lit(17, width: 6) == _in), _out_33, _out_34)[17..0]
    )
    _out_36 = cat(
      mux((lit(17, width: 6) == _in), _out_33, _out_34)[63..19], lit(0, width: 1),
      mux((lit(17, width: 6) == _in), _out_33, _out_34)[17..0]
    )
    _out_37 = cat(
      mux((lit(18, width: 6) == _in), _out_35, _out_36)[63..20], lit(1, width: 1),
      mux((lit(18, width: 6) == _in), _out_35, _out_36)[18..0]
    )
    _out_38 = cat(
      mux((lit(18, width: 6) == _in), _out_35, _out_36)[63..20], lit(0, width: 1),
      mux((lit(18, width: 6) == _in), _out_35, _out_36)[18..0]
    )
    _out_39 = cat(
      mux((lit(19, width: 6) == _in), _out_37, _out_38)[63..21], lit(1, width: 1),
      mux((lit(19, width: 6) == _in), _out_37, _out_38)[19..0]
    )
    _out_40 = cat(
      mux((lit(19, width: 6) == _in), _out_37, _out_38)[63..21], lit(0, width: 1),
      mux((lit(19, width: 6) == _in), _out_37, _out_38)[19..0]
    )
    _out_41 = cat(
      mux((lit(20, width: 6) == _in), _out_39, _out_40)[63..22], lit(1, width: 1),
      mux((lit(20, width: 6) == _in), _out_39, _out_40)[20..0]
    )
    _out_42 = cat(
      mux((lit(20, width: 6) == _in), _out_39, _out_40)[63..22], lit(0, width: 1),
      mux((lit(20, width: 6) == _in), _out_39, _out_40)[20..0]
    )
    _out_43 = cat(
      mux((lit(21, width: 6) == _in), _out_41, _out_42)[63..23], lit(1, width: 1),
      mux((lit(21, width: 6) == _in), _out_41, _out_42)[21..0]
    )
    _out_44 = cat(
      mux((lit(21, width: 6) == _in), _out_41, _out_42)[63..23], lit(0, width: 1),
      mux((lit(21, width: 6) == _in), _out_41, _out_42)[21..0]
    )
    _out_45 = cat(
      mux((lit(22, width: 6) == _in), _out_43, _out_44)[63..24], lit(1, width: 1),
      mux((lit(22, width: 6) == _in), _out_43, _out_44)[22..0]
    )
    _out_46 = cat(
      mux((lit(22, width: 6) == _in), _out_43, _out_44)[63..24], lit(0, width: 1),
      mux((lit(22, width: 6) == _in), _out_43, _out_44)[22..0]
    )
    _out_47 = cat(
      mux((lit(23, width: 6) == _in), _out_45, _out_46)[63..25], lit(1, width: 1),
      mux((lit(23, width: 6) == _in), _out_45, _out_46)[23..0]
    )
    _out_48 = cat(
      mux((lit(23, width: 6) == _in), _out_45, _out_46)[63..25], lit(0, width: 1),
      mux((lit(23, width: 6) == _in), _out_45, _out_46)[23..0]
    )
    _out_49 = cat(
      mux((lit(24, width: 6) == _in), _out_47, _out_48)[63..26], lit(1, width: 1),
      mux((lit(24, width: 6) == _in), _out_47, _out_48)[24..0]
    )
    _out_50 = cat(
      mux((lit(24, width: 6) == _in), _out_47, _out_48)[63..26], lit(0, width: 1),
      mux((lit(24, width: 6) == _in), _out_47, _out_48)[24..0]
    )
    _out_51 = cat(
      mux((lit(25, width: 6) == _in), _out_49, _out_50)[63..27], lit(1, width: 1),
      mux((lit(25, width: 6) == _in), _out_49, _out_50)[25..0]
    )
    _out_52 = cat(
      mux((lit(25, width: 6) == _in), _out_49, _out_50)[63..27], lit(0, width: 1),
      mux((lit(25, width: 6) == _in), _out_49, _out_50)[25..0]
    )
    _out_53 = cat(
      mux((lit(26, width: 6) == _in), _out_51, _out_52)[63..28], lit(1, width: 1),
      mux((lit(26, width: 6) == _in), _out_51, _out_52)[26..0]
    )
    _out_54 = cat(
      mux((lit(26, width: 6) == _in), _out_51, _out_52)[63..28], lit(0, width: 1),
      mux((lit(26, width: 6) == _in), _out_51, _out_52)[26..0]
    )
    _out_55 = cat(
      mux((lit(27, width: 6) == _in), _out_53, _out_54)[63..29], lit(1, width: 1),
      mux((lit(27, width: 6) == _in), _out_53, _out_54)[27..0]
    )
    _out_56 = cat(
      mux((lit(27, width: 6) == _in), _out_53, _out_54)[63..29], lit(0, width: 1),
      mux((lit(27, width: 6) == _in), _out_53, _out_54)[27..0]
    )
    _out_57 = cat(
      mux((lit(28, width: 6) == _in), _out_55, _out_56)[63..30], lit(1, width: 1),
      mux((lit(28, width: 6) == _in), _out_55, _out_56)[28..0]
    )
    _out_58 = cat(
      mux((lit(28, width: 6) == _in), _out_55, _out_56)[63..30], lit(0, width: 1),
      mux((lit(28, width: 6) == _in), _out_55, _out_56)[28..0]
    )
    _out_59 = cat(
      mux((lit(29, width: 6) == _in), _out_57, _out_58)[63..31], lit(1, width: 1),
      mux((lit(29, width: 6) == _in), _out_57, _out_58)[29..0]
    )
    _out_60 = cat(
      mux((lit(29, width: 6) == _in), _out_57, _out_58)[63..31], lit(0, width: 1),
      mux((lit(29, width: 6) == _in), _out_57, _out_58)[29..0]
    )
    _out_61 = cat(
      mux((lit(30, width: 6) == _in), _out_59, _out_60)[63..32], lit(1, width: 1),
      mux((lit(30, width: 6) == _in), _out_59, _out_60)[30..0]
    )
    _out_62 = cat(
      mux((lit(30, width: 6) == _in), _out_59, _out_60)[63..32], lit(0, width: 1),
      mux((lit(30, width: 6) == _in), _out_59, _out_60)[30..0]
    )
    _out_63 = cat(
      mux((lit(31, width: 6) == _in), _out_61, _out_62)[63..33], lit(1, width: 1),
      mux((lit(31, width: 6) == _in), _out_61, _out_62)[31..0]
    )
    _out_64 = cat(
      mux((lit(31, width: 6) == _in), _out_61, _out_62)[63..33], lit(0, width: 1),
      mux((lit(31, width: 6) == _in), _out_61, _out_62)[31..0]
    )
    _out_65 = cat(
      mux((lit(32, width: 6) == _in), _out_63, _out_64)[63..34], lit(1, width: 1),
      mux((lit(32, width: 6) == _in), _out_63, _out_64)[32..0]
    )
    _out_66 = cat(
      mux((lit(32, width: 6) == _in), _out_63, _out_64)[63..34], lit(0, width: 1),
      mux((lit(32, width: 6) == _in), _out_63, _out_64)[32..0]
    )
    _out_67 = cat(
      mux((lit(33, width: 6) == _in), _out_65, _out_66)[63..35], lit(1, width: 1),
      mux((lit(33, width: 6) == _in), _out_65, _out_66)[33..0]
    )
    _out_68 = cat(
      mux((lit(33, width: 6) == _in), _out_65, _out_66)[63..35], lit(0, width: 1),
      mux((lit(33, width: 6) == _in), _out_65, _out_66)[33..0]
    )
    _out_69 = cat(
      mux((lit(34, width: 6) == _in), _out_67, _out_68)[63..36], lit(1, width: 1),
      mux((lit(34, width: 6) == _in), _out_67, _out_68)[34..0]
    )
    _out_70 = cat(
      mux((lit(34, width: 6) == _in), _out_67, _out_68)[63..36], lit(0, width: 1),
      mux((lit(34, width: 6) == _in), _out_67, _out_68)[34..0]
    )
    _out_71 = cat(
      mux((lit(35, width: 6) == _in), _out_69, _out_70)[63..37], lit(1, width: 1),
      mux((lit(35, width: 6) == _in), _out_69, _out_70)[35..0]
    )
    _out_72 = cat(
      mux((lit(35, width: 6) == _in), _out_69, _out_70)[63..37], lit(0, width: 1),
      mux((lit(35, width: 6) == _in), _out_69, _out_70)[35..0]
    )
    _out_73 = cat(
      mux((lit(36, width: 6) == _in), _out_71, _out_72)[63..38], lit(1, width: 1),
      mux((lit(36, width: 6) == _in), _out_71, _out_72)[36..0]
    )
    _out_74 = cat(
      mux((lit(36, width: 6) == _in), _out_71, _out_72)[63..38], lit(0, width: 1),
      mux((lit(36, width: 6) == _in), _out_71, _out_72)[36..0]
    )
    _out_75 = cat(
      mux((lit(37, width: 6) == _in), _out_73, _out_74)[63..39], lit(1, width: 1),
      mux((lit(37, width: 6) == _in), _out_73, _out_74)[37..0]
    )
    _out_76 = cat(
      mux((lit(37, width: 6) == _in), _out_73, _out_74)[63..39], lit(0, width: 1),
      mux((lit(37, width: 6) == _in), _out_73, _out_74)[37..0]
    )
    _out_77 = cat(
      mux((lit(38, width: 6) == _in), _out_75, _out_76)[63..40], lit(1, width: 1),
      mux((lit(38, width: 6) == _in), _out_75, _out_76)[38..0]
    )
    _out_78 = cat(
      mux((lit(38, width: 6) == _in), _out_75, _out_76)[63..40], lit(0, width: 1),
      mux((lit(38, width: 6) == _in), _out_75, _out_76)[38..0]
    )
    _out_79 = cat(
      mux((lit(39, width: 6) == _in), _out_77, _out_78)[63..41], lit(1, width: 1),
      mux((lit(39, width: 6) == _in), _out_77, _out_78)[39..0]
    )
    _out_80 = cat(
      mux((lit(39, width: 6) == _in), _out_77, _out_78)[63..41], lit(0, width: 1),
      mux((lit(39, width: 6) == _in), _out_77, _out_78)[39..0]
    )
    _out_81 = cat(
      mux((lit(40, width: 6) == _in), _out_79, _out_80)[63..42], lit(1, width: 1),
      mux((lit(40, width: 6) == _in), _out_79, _out_80)[40..0]
    )
    _out_82 = cat(
      mux((lit(40, width: 6) == _in), _out_79, _out_80)[63..42], lit(0, width: 1),
      mux((lit(40, width: 6) == _in), _out_79, _out_80)[40..0]
    )
    _out_83 = cat(
      mux((lit(41, width: 6) == _in), _out_81, _out_82)[63..43], lit(1, width: 1),
      mux((lit(41, width: 6) == _in), _out_81, _out_82)[41..0]
    )
    _out_84 = cat(
      mux((lit(41, width: 6) == _in), _out_81, _out_82)[63..43], lit(0, width: 1),
      mux((lit(41, width: 6) == _in), _out_81, _out_82)[41..0]
    )
    _out_85 = cat(
      mux((lit(42, width: 6) == _in), _out_83, _out_84)[63..44], lit(1, width: 1),
      mux((lit(42, width: 6) == _in), _out_83, _out_84)[42..0]
    )
    _out_86 = cat(
      mux((lit(42, width: 6) == _in), _out_83, _out_84)[63..44], lit(0, width: 1),
      mux((lit(42, width: 6) == _in), _out_83, _out_84)[42..0]
    )
    _out_87 = cat(
      mux((lit(43, width: 6) == _in), _out_85, _out_86)[63..45], lit(1, width: 1),
      mux((lit(43, width: 6) == _in), _out_85, _out_86)[43..0]
    )
    _out_88 = cat(
      mux((lit(43, width: 6) == _in), _out_85, _out_86)[63..45], lit(0, width: 1),
      mux((lit(43, width: 6) == _in), _out_85, _out_86)[43..0]
    )
    _out_89 = cat(
      mux((lit(44, width: 6) == _in), _out_87, _out_88)[63..46], lit(1, width: 1),
      mux((lit(44, width: 6) == _in), _out_87, _out_88)[44..0]
    )
    _out_90 = cat(
      mux((lit(44, width: 6) == _in), _out_87, _out_88)[63..46], lit(0, width: 1),
      mux((lit(44, width: 6) == _in), _out_87, _out_88)[44..0]
    )
    _out_91 = cat(
      mux((lit(45, width: 6) == _in), _out_89, _out_90)[63..47], lit(1, width: 1),
      mux((lit(45, width: 6) == _in), _out_89, _out_90)[45..0]
    )
    _out_92 = cat(
      mux((lit(45, width: 6) == _in), _out_89, _out_90)[63..47], lit(0, width: 1),
      mux((lit(45, width: 6) == _in), _out_89, _out_90)[45..0]
    )
    _out_93 = cat(
      mux((lit(46, width: 6) == _in), _out_91, _out_92)[63..48], lit(1, width: 1),
      mux((lit(46, width: 6) == _in), _out_91, _out_92)[46..0]
    )
    _out_94 = cat(
      mux((lit(46, width: 6) == _in), _out_91, _out_92)[63..48], lit(0, width: 1),
      mux((lit(46, width: 6) == _in), _out_91, _out_92)[46..0]
    )
    _out_95 = cat(
      mux((lit(47, width: 6) == _in), _out_93, _out_94)[63..49], lit(1, width: 1),
      mux((lit(47, width: 6) == _in), _out_93, _out_94)[47..0]
    )
    _out_96 = cat(
      mux((lit(47, width: 6) == _in), _out_93, _out_94)[63..49], lit(0, width: 1),
      mux((lit(47, width: 6) == _in), _out_93, _out_94)[47..0]
    )
    _out_97 = cat(
      mux((lit(48, width: 6) == _in), _out_95, _out_96)[63..50], lit(1, width: 1),
      mux((lit(48, width: 6) == _in), _out_95, _out_96)[48..0]
    )
    _out_98 = cat(
      mux((lit(48, width: 6) == _in), _out_95, _out_96)[63..50], lit(0, width: 1),
      mux((lit(48, width: 6) == _in), _out_95, _out_96)[48..0]
    )
    _out_99 = cat(
      mux((lit(49, width: 6) == _in), _out_97, _out_98)[63..51], lit(1, width: 1),
      mux((lit(49, width: 6) == _in), _out_97, _out_98)[49..0]
    )
    _out_100 = cat(
      mux((lit(49, width: 6) == _in), _out_97, _out_98)[63..51], lit(0, width: 1),
      mux((lit(49, width: 6) == _in), _out_97, _out_98)[49..0]
    )
    _out_101 = cat(
      mux((lit(50, width: 6) == _in), _out_99, _out_100)[63..52], lit(1, width: 1),
      mux((lit(50, width: 6) == _in), _out_99, _out_100)[50..0]
    )
    _out_102 = cat(
      mux((lit(50, width: 6) == _in), _out_99, _out_100)[63..52], lit(0, width: 1),
      mux((lit(50, width: 6) == _in), _out_99, _out_100)[50..0]
    )
    _out_103 = cat(
      mux((lit(51, width: 6) == _in), _out_101, _out_102)[63..53], lit(1, width: 1),
      mux((lit(51, width: 6) == _in), _out_101, _out_102)[51..0]
    )
    _out_104 = cat(
      mux((lit(51, width: 6) == _in), _out_101, _out_102)[63..53], lit(0, width: 1),
      mux((lit(51, width: 6) == _in), _out_101, _out_102)[51..0]
    )
    _out_105 = cat(
      mux((lit(52, width: 6) == _in), _out_103, _out_104)[63..54], lit(1, width: 1),
      mux((lit(52, width: 6) == _in), _out_103, _out_104)[52..0]
    )
    _out_106 = cat(
      mux((lit(52, width: 6) == _in), _out_103, _out_104)[63..54], lit(0, width: 1),
      mux((lit(52, width: 6) == _in), _out_103, _out_104)[52..0]
    )
    _out_107 = cat(
      mux((lit(53, width: 6) == _in), _out_105, _out_106)[63..55], lit(1, width: 1),
      mux((lit(53, width: 6) == _in), _out_105, _out_106)[53..0]
    )
    _out_108 = cat(
      mux((lit(53, width: 6) == _in), _out_105, _out_106)[63..55], lit(0, width: 1),
      mux((lit(53, width: 6) == _in), _out_105, _out_106)[53..0]
    )
    _out_109 = cat(
      mux((lit(54, width: 6) == _in), _out_107, _out_108)[63..56], lit(1, width: 1),
      mux((lit(54, width: 6) == _in), _out_107, _out_108)[54..0]
    )
    _out_110 = cat(
      mux((lit(54, width: 6) == _in), _out_107, _out_108)[63..56], lit(0, width: 1),
      mux((lit(54, width: 6) == _in), _out_107, _out_108)[54..0]
    )
    _out_111 = cat(
      mux((lit(55, width: 6) == _in), _out_109, _out_110)[63..57], lit(1, width: 1),
      mux((lit(55, width: 6) == _in), _out_109, _out_110)[55..0]
    )
    _out_112 = cat(
      mux((lit(55, width: 6) == _in), _out_109, _out_110)[63..57], lit(0, width: 1),
      mux((lit(55, width: 6) == _in), _out_109, _out_110)[55..0]
    )
    _out_113 = cat(
      mux((lit(56, width: 6) == _in), _out_111, _out_112)[63..58], lit(1, width: 1),
      mux((lit(56, width: 6) == _in), _out_111, _out_112)[56..0]
    )
    _out_114 = cat(
      mux((lit(56, width: 6) == _in), _out_111, _out_112)[63..58], lit(0, width: 1),
      mux((lit(56, width: 6) == _in), _out_111, _out_112)[56..0]
    )
    _out_115 = cat(
      mux((lit(57, width: 6) == _in), _out_113, _out_114)[63..59], lit(1, width: 1),
      mux((lit(57, width: 6) == _in), _out_113, _out_114)[57..0]
    )
    _out_116 = cat(
      mux((lit(57, width: 6) == _in), _out_113, _out_114)[63..59], lit(0, width: 1),
      mux((lit(57, width: 6) == _in), _out_113, _out_114)[57..0]
    )
    _out_117 = cat(
      mux((lit(58, width: 6) == _in), _out_115, _out_116)[63..60], lit(1, width: 1),
      mux((lit(58, width: 6) == _in), _out_115, _out_116)[58..0]
    )
    _out_118 = cat(
      mux((lit(58, width: 6) == _in), _out_115, _out_116)[63..60], lit(0, width: 1),
      mux((lit(58, width: 6) == _in), _out_115, _out_116)[58..0]
    )
    _out_119 = cat(
      mux((lit(59, width: 6) == _in), _out_117, _out_118)[63..61], lit(1, width: 1),
      mux((lit(59, width: 6) == _in), _out_117, _out_118)[59..0]
    )
    _out_120 = cat(
      mux((lit(59, width: 6) == _in), _out_117, _out_118)[63..61], lit(0, width: 1),
      mux((lit(59, width: 6) == _in), _out_117, _out_118)[59..0]
    )
    _out_121 = cat(
      mux((lit(60, width: 6) == _in), _out_119, _out_120)[63..62], lit(1, width: 1),
      mux((lit(60, width: 6) == _in), _out_119, _out_120)[60..0]
    )
    _out_122 = cat(
      mux((lit(60, width: 6) == _in), _out_119, _out_120)[63..62], lit(0, width: 1),
      mux((lit(60, width: 6) == _in), _out_119, _out_120)[60..0]
    )
    _out_123 = cat(
      mux((lit(61, width: 6) == _in), _out_121, _out_122)[63], lit(1, width: 1),
      mux((lit(61, width: 6) == _in), _out_121, _out_122)[61..0]
    )
    _out_124 = cat(
      mux((lit(61, width: 6) == _in), _out_121, _out_122)[63], lit(0, width: 1),
      mux((lit(61, width: 6) == _in), _out_121, _out_122)[61..0]
    )
    out <= mux((lit(63, width: 6) == _in), cat(lit(1, width: 1), mux((lit(62, width: 6) == _in), _out_123, _out_124)[62..0]), cat(lit(0, width: 1), mux((lit(62, width: 6) == _in), _out_123, _out_124)[62..0]))
  end
end
