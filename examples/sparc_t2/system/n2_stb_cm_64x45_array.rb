# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_stb_cm_64x45_cust.v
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

# libs/n2sram/cams/n2_stb_cm_64x45_cust_l/n2_stb_cm_64x45_cust/rtl/n2_stb_cm_64x45_cust.v:1034 (fixed configuration)
class N2StbCm64x45Array < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "n2_stb_cm_64x45_array"
  end

  input :cam_rw_ptr, width: 3
  input :cam_rw_tid, width: 3
  input :wptr_vld
  input :rptr_vld
  input :camwr_data, width: 45
  input :cam_vld
  input :cam_cm_tid, width: 3
  input :cam_line_en, width: 8
  input :cam_ldq
  output :stb_rdata, width: 45
  output :stb_ld_partial_raw
  output :stb_cam_hit_ptr, width: 3
  output :stb_cam_hit
  output :stb_cam_mhit
  input :clk
  input :tcu_array_wr_inhibit
  input :siclk

  wire :rw_addr, width: 6
  wire :write_vld
  wire :read_vld
  wire :byte_overlap_mx, width: 8
  wire :byte_match_mx, width: 8
  wire :ptag_hit_mx, width: 8
  wire :cam_hit, width: 8
  wire :i, width: 32
  wire :l, width: 32
  wire :ramc_entry, width: 45
  wire :cam_tag, width: 37
  wire :cam_bmask, width: 8
  wire :ptag_hit, width: 64
  wire :byte_match, width: 64
  wire :byte_overlap, width: 64
  wire :vss
  wire :vdd
  wire :stb_ramc_write_en
  wire :stb_ramc_write_data, width: 45
  wire :stb_ramc_write_en_2
  wire :stb_cam_hit_ptr_0_0
  wire :stb_cam_hit_ptr_1_1
  wire :stb_cam_hit_ptr_2_2

  memory :stb_ramc, depth: 64, width: 45, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :stb_ramc, clock: :clk, enable: :stb_ramc_write_en,
             addr: :rw_addr, data: :stb_ramc_write_data
  sync_write :stb_ramc, clock: :clk, enable: :stb_ramc_write_en_2,
             addr: :rw_addr, data: :camwr_data

  sequential clock: :clk do
    stb_rdata <= mux(clk, mux((write_vld | (~read_vld)), lit(0, width: 45), mem_read_expr(:stb_ramc, rw_addr, width: 45)), stb_rdata)
  end

  sequential clock: :clk do
    ramc_entry <= mem_read_expr(:stb_ramc, lit(63, width: 32), width: 45)
    cam_tag <= mem_read_expr(:stb_ramc, lit(63, width: 32), width: 45)[44..8]
    cam_bmask <= mem_read_expr(:stb_ramc, lit(63, width: 32), width: 45)[7..0]
    _ptag_hit_1 = (((mem_read_expr(:stb_ramc, lit(63, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_2 = ((mem_read_expr(:stb_ramc, lit(63, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_1)
    _ptag_hit_3 = (((mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_4 = ((mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_3)
    _ptag_hit_5 = (((mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_6 = ((mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_5)
    _ptag_hit_7 = cat(
      cat(ptag_hit[63..1], (_ptag_hit_4 & cam_vld))[63..2], (_ptag_hit_6 & cam_vld),
      cat(ptag_hit[63..1], (_ptag_hit_4 & cam_vld))[0]
    )
    _ptag_hit_8 = (((mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_9 = ((mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_8)
    _ptag_hit_10 = (((mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_11 = ((mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_10)
    _ptag_hit_12 = cat(
      cat(_ptag_hit_7[63..3], (_ptag_hit_9 & cam_vld), _ptag_hit_7[1..0])[63..4],
      (_ptag_hit_11 & cam_vld),
      cat(_ptag_hit_7[63..3], (_ptag_hit_9 & cam_vld), _ptag_hit_7[1..0])[2..0]
    )
    _ptag_hit_13 = (((mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_14 = ((mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_13)
    _ptag_hit_15 = (((mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_16 = ((mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_15)
    _ptag_hit_17 = cat(
      cat(_ptag_hit_12[63..5], (_ptag_hit_14 & cam_vld), _ptag_hit_12[3..0])[63..6],
      (_ptag_hit_16 & cam_vld),
      cat(_ptag_hit_12[63..5], (_ptag_hit_14 & cam_vld), _ptag_hit_12[3..0])[4..0]
    )
    _ptag_hit_18 = (((mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_19 = ((mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_18)
    _ptag_hit_20 = (((mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_21 = ((mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_20)
    _ptag_hit_22 = cat(
      cat(_ptag_hit_17[63..7], (_ptag_hit_19 & cam_vld), _ptag_hit_17[5..0])[63..8],
      (_ptag_hit_21 & cam_vld),
      cat(_ptag_hit_17[63..7], (_ptag_hit_19 & cam_vld), _ptag_hit_17[5..0])[6..0]
    )
    _ptag_hit_23 = (((mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_24 = ((mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_23)
    _ptag_hit_25 = (((mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_26 = ((mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_25)
    _ptag_hit_27 = cat(
      cat(_ptag_hit_22[63..9], (_ptag_hit_24 & cam_vld), _ptag_hit_22[7..0])[63..10],
      (_ptag_hit_26 & cam_vld),
      cat(_ptag_hit_22[63..9], (_ptag_hit_24 & cam_vld), _ptag_hit_22[7..0])[8..0]
    )
    _ptag_hit_28 = (((mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_29 = ((mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_28)
    _ptag_hit_30 = (((mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_31 = ((mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_30)
    _ptag_hit_32 = cat(
      cat(_ptag_hit_27[63..11], (_ptag_hit_29 & cam_vld), _ptag_hit_27[9..0])[63..12],
      (_ptag_hit_31 & cam_vld),
      cat(_ptag_hit_27[63..11], (_ptag_hit_29 & cam_vld), _ptag_hit_27[9..0])[10..0]
    )
    _ptag_hit_33 = (((mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_34 = ((mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_33)
    _ptag_hit_35 = (((mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_36 = ((mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_35)
    _ptag_hit_37 = cat(
      cat(_ptag_hit_32[63..13], (_ptag_hit_34 & cam_vld), _ptag_hit_32[11..0])[63..14],
      (_ptag_hit_36 & cam_vld),
      cat(_ptag_hit_32[63..13], (_ptag_hit_34 & cam_vld), _ptag_hit_32[11..0])[12..0]
    )
    _ptag_hit_38 = (((mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_39 = ((mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_38)
    _ptag_hit_40 = (((mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_41 = ((mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_40)
    _ptag_hit_42 = cat(
      cat(_ptag_hit_37[63..15], (_ptag_hit_39 & cam_vld), _ptag_hit_37[13..0])[63..16],
      (_ptag_hit_41 & cam_vld),
      cat(_ptag_hit_37[63..15], (_ptag_hit_39 & cam_vld), _ptag_hit_37[13..0])[14..0]
    )
    _ptag_hit_43 = (((mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_44 = ((mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_43)
    _ptag_hit_45 = (((mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_46 = ((mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_45)
    _ptag_hit_47 = cat(
      cat(_ptag_hit_42[63..17], (_ptag_hit_44 & cam_vld), _ptag_hit_42[15..0])[63..18],
      (_ptag_hit_46 & cam_vld),
      cat(_ptag_hit_42[63..17], (_ptag_hit_44 & cam_vld), _ptag_hit_42[15..0])[16..0]
    )
    _ptag_hit_48 = (((mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_49 = ((mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_48)
    _ptag_hit_50 = (((mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_51 = ((mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_50)
    _ptag_hit_52 = cat(
      cat(_ptag_hit_47[63..19], (_ptag_hit_49 & cam_vld), _ptag_hit_47[17..0])[63..20],
      (_ptag_hit_51 & cam_vld),
      cat(_ptag_hit_47[63..19], (_ptag_hit_49 & cam_vld), _ptag_hit_47[17..0])[18..0]
    )
    _ptag_hit_53 = (((mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_54 = ((mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_53)
    _ptag_hit_55 = (((mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_56 = ((mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_55)
    _ptag_hit_57 = cat(
      cat(_ptag_hit_52[63..21], (_ptag_hit_54 & cam_vld), _ptag_hit_52[19..0])[63..22],
      (_ptag_hit_56 & cam_vld),
      cat(_ptag_hit_52[63..21], (_ptag_hit_54 & cam_vld), _ptag_hit_52[19..0])[20..0]
    )
    _ptag_hit_58 = (((mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_59 = ((mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_58)
    _ptag_hit_60 = (((mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_61 = ((mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_60)
    _ptag_hit_62 = cat(
      cat(_ptag_hit_57[63..23], (_ptag_hit_59 & cam_vld), _ptag_hit_57[21..0])[63..24],
      (_ptag_hit_61 & cam_vld),
      cat(_ptag_hit_57[63..23], (_ptag_hit_59 & cam_vld), _ptag_hit_57[21..0])[22..0]
    )
    _ptag_hit_63 = (((mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_64 = ((mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_63)
    _ptag_hit_65 = (((mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_66 = ((mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_65)
    _ptag_hit_67 = cat(
      cat(_ptag_hit_62[63..25], (_ptag_hit_64 & cam_vld), _ptag_hit_62[23..0])[63..26],
      (_ptag_hit_66 & cam_vld),
      cat(_ptag_hit_62[63..25], (_ptag_hit_64 & cam_vld), _ptag_hit_62[23..0])[24..0]
    )
    _ptag_hit_68 = (((mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_69 = ((mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_68)
    _ptag_hit_70 = (((mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_71 = ((mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_70)
    _ptag_hit_72 = cat(
      cat(_ptag_hit_67[63..27], (_ptag_hit_69 & cam_vld), _ptag_hit_67[25..0])[63..28],
      (_ptag_hit_71 & cam_vld),
      cat(_ptag_hit_67[63..27], (_ptag_hit_69 & cam_vld), _ptag_hit_67[25..0])[26..0]
    )
    _ptag_hit_73 = (((mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_74 = ((mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_73)
    _ptag_hit_75 = (((mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_76 = ((mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_75)
    _ptag_hit_77 = cat(
      cat(_ptag_hit_72[63..29], (_ptag_hit_74 & cam_vld), _ptag_hit_72[27..0])[63..30],
      (_ptag_hit_76 & cam_vld),
      cat(_ptag_hit_72[63..29], (_ptag_hit_74 & cam_vld), _ptag_hit_72[27..0])[28..0]
    )
    _ptag_hit_78 = (((mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_79 = ((mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_78)
    _ptag_hit_80 = (((mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_81 = ((mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_80)
    _ptag_hit_82 = cat(
      cat(_ptag_hit_77[63..31], (_ptag_hit_79 & cam_vld), _ptag_hit_77[29..0])[63..32],
      (_ptag_hit_81 & cam_vld),
      cat(_ptag_hit_77[63..31], (_ptag_hit_79 & cam_vld), _ptag_hit_77[29..0])[30..0]
    )
    _ptag_hit_83 = (((mem_read_expr(:stb_ramc, lit(32, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_84 = ((mem_read_expr(:stb_ramc, lit(32, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_83)
    _ptag_hit_85 = (((mem_read_expr(:stb_ramc, lit(33, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_86 = ((mem_read_expr(:stb_ramc, lit(33, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_85)
    _ptag_hit_87 = cat(
      cat(_ptag_hit_82[63..33], (_ptag_hit_84 & cam_vld), _ptag_hit_82[31..0])[63..34],
      (_ptag_hit_86 & cam_vld),
      cat(_ptag_hit_82[63..33], (_ptag_hit_84 & cam_vld), _ptag_hit_82[31..0])[32..0]
    )
    _ptag_hit_88 = (((mem_read_expr(:stb_ramc, lit(34, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_89 = ((mem_read_expr(:stb_ramc, lit(34, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_88)
    _ptag_hit_90 = (((mem_read_expr(:stb_ramc, lit(35, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_91 = ((mem_read_expr(:stb_ramc, lit(35, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_90)
    _ptag_hit_92 = cat(
      cat(_ptag_hit_87[63..35], (_ptag_hit_89 & cam_vld), _ptag_hit_87[33..0])[63..36],
      (_ptag_hit_91 & cam_vld),
      cat(_ptag_hit_87[63..35], (_ptag_hit_89 & cam_vld), _ptag_hit_87[33..0])[34..0]
    )
    _ptag_hit_93 = (((mem_read_expr(:stb_ramc, lit(36, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_94 = ((mem_read_expr(:stb_ramc, lit(36, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_93)
    _ptag_hit_95 = (((mem_read_expr(:stb_ramc, lit(37, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_96 = ((mem_read_expr(:stb_ramc, lit(37, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_95)
    _ptag_hit_97 = cat(
      cat(_ptag_hit_92[63..37], (_ptag_hit_94 & cam_vld), _ptag_hit_92[35..0])[63..38],
      (_ptag_hit_96 & cam_vld),
      cat(_ptag_hit_92[63..37], (_ptag_hit_94 & cam_vld), _ptag_hit_92[35..0])[36..0]
    )
    _ptag_hit_98 = (((mem_read_expr(:stb_ramc, lit(38, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_99 = ((mem_read_expr(:stb_ramc, lit(38, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_98)
    _ptag_hit_100 = (((mem_read_expr(:stb_ramc, lit(39, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_101 = ((mem_read_expr(:stb_ramc, lit(39, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_100)
    _ptag_hit_102 = cat(
      cat(_ptag_hit_97[63..39], (_ptag_hit_99 & cam_vld), _ptag_hit_97[37..0])[63..40],
      (_ptag_hit_101 & cam_vld),
      cat(_ptag_hit_97[63..39], (_ptag_hit_99 & cam_vld), _ptag_hit_97[37..0])[38..0]
    )
    _ptag_hit_103 = (((mem_read_expr(:stb_ramc, lit(40, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_104 = ((mem_read_expr(:stb_ramc, lit(40, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_103)
    _ptag_hit_105 = (((mem_read_expr(:stb_ramc, lit(41, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_106 = ((mem_read_expr(:stb_ramc, lit(41, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_105)
    _ptag_hit_107 = cat(
      cat(_ptag_hit_102[63..41], (_ptag_hit_104 & cam_vld), _ptag_hit_102[39..0])[63..42],
      (_ptag_hit_106 & cam_vld),
      cat(_ptag_hit_102[63..41], (_ptag_hit_104 & cam_vld), _ptag_hit_102[39..0])[40..0]
    )
    _ptag_hit_108 = (((mem_read_expr(:stb_ramc, lit(42, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_109 = ((mem_read_expr(:stb_ramc, lit(42, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_108)
    _ptag_hit_110 = (((mem_read_expr(:stb_ramc, lit(43, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_111 = ((mem_read_expr(:stb_ramc, lit(43, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_110)
    _ptag_hit_112 = cat(
      cat(_ptag_hit_107[63..43], (_ptag_hit_109 & cam_vld), _ptag_hit_107[41..0])[63..44],
      (_ptag_hit_111 & cam_vld),
      cat(_ptag_hit_107[63..43], (_ptag_hit_109 & cam_vld), _ptag_hit_107[41..0])[42..0]
    )
    _ptag_hit_113 = (((mem_read_expr(:stb_ramc, lit(44, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_114 = ((mem_read_expr(:stb_ramc, lit(44, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_113)
    _ptag_hit_115 = (((mem_read_expr(:stb_ramc, lit(45, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_116 = ((mem_read_expr(:stb_ramc, lit(45, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_115)
    _ptag_hit_117 = cat(
      cat(_ptag_hit_112[63..45], (_ptag_hit_114 & cam_vld), _ptag_hit_112[43..0])[63..46],
      (_ptag_hit_116 & cam_vld),
      cat(_ptag_hit_112[63..45], (_ptag_hit_114 & cam_vld), _ptag_hit_112[43..0])[44..0]
    )
    _ptag_hit_118 = (((mem_read_expr(:stb_ramc, lit(46, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_119 = ((mem_read_expr(:stb_ramc, lit(46, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_118)
    _ptag_hit_120 = (((mem_read_expr(:stb_ramc, lit(47, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_121 = ((mem_read_expr(:stb_ramc, lit(47, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_120)
    _ptag_hit_122 = cat(
      cat(_ptag_hit_117[63..47], (_ptag_hit_119 & cam_vld), _ptag_hit_117[45..0])[63..48],
      (_ptag_hit_121 & cam_vld),
      cat(_ptag_hit_117[63..47], (_ptag_hit_119 & cam_vld), _ptag_hit_117[45..0])[46..0]
    )
    _ptag_hit_123 = (((mem_read_expr(:stb_ramc, lit(48, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_124 = ((mem_read_expr(:stb_ramc, lit(48, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_123)
    _ptag_hit_125 = (((mem_read_expr(:stb_ramc, lit(49, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_126 = ((mem_read_expr(:stb_ramc, lit(49, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_125)
    _ptag_hit_127 = cat(
      cat(_ptag_hit_122[63..49], (_ptag_hit_124 & cam_vld), _ptag_hit_122[47..0])[63..50],
      (_ptag_hit_126 & cam_vld),
      cat(_ptag_hit_122[63..49], (_ptag_hit_124 & cam_vld), _ptag_hit_122[47..0])[48..0]
    )
    _ptag_hit_128 = (((mem_read_expr(:stb_ramc, lit(50, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_129 = ((mem_read_expr(:stb_ramc, lit(50, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_128)
    _ptag_hit_130 = (((mem_read_expr(:stb_ramc, lit(51, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_131 = ((mem_read_expr(:stb_ramc, lit(51, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_130)
    _ptag_hit_132 = cat(
      cat(_ptag_hit_127[63..51], (_ptag_hit_129 & cam_vld), _ptag_hit_127[49..0])[63..52],
      (_ptag_hit_131 & cam_vld),
      cat(_ptag_hit_127[63..51], (_ptag_hit_129 & cam_vld), _ptag_hit_127[49..0])[50..0]
    )
    _ptag_hit_133 = (((mem_read_expr(:stb_ramc, lit(52, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_134 = ((mem_read_expr(:stb_ramc, lit(52, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_133)
    _ptag_hit_135 = (((mem_read_expr(:stb_ramc, lit(53, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_136 = ((mem_read_expr(:stb_ramc, lit(53, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_135)
    _ptag_hit_137 = cat(
      cat(_ptag_hit_132[63..53], (_ptag_hit_134 & cam_vld), _ptag_hit_132[51..0])[63..54],
      (_ptag_hit_136 & cam_vld),
      cat(_ptag_hit_132[63..53], (_ptag_hit_134 & cam_vld), _ptag_hit_132[51..0])[52..0]
    )
    _ptag_hit_138 = (((mem_read_expr(:stb_ramc, lit(54, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_139 = ((mem_read_expr(:stb_ramc, lit(54, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_138)
    _ptag_hit_140 = (((mem_read_expr(:stb_ramc, lit(55, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_141 = ((mem_read_expr(:stb_ramc, lit(55, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_140)
    _ptag_hit_142 = cat(
      cat(_ptag_hit_137[63..55], (_ptag_hit_139 & cam_vld), _ptag_hit_137[53..0])[63..56],
      (_ptag_hit_141 & cam_vld),
      cat(_ptag_hit_137[63..55], (_ptag_hit_139 & cam_vld), _ptag_hit_137[53..0])[54..0]
    )
    _ptag_hit_143 = (((mem_read_expr(:stb_ramc, lit(56, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_144 = ((mem_read_expr(:stb_ramc, lit(56, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_143)
    _ptag_hit_145 = (((mem_read_expr(:stb_ramc, lit(57, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_146 = ((mem_read_expr(:stb_ramc, lit(57, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_145)
    _ptag_hit_147 = cat(
      cat(_ptag_hit_142[63..57], (_ptag_hit_144 & cam_vld), _ptag_hit_142[55..0])[63..58],
      (_ptag_hit_146 & cam_vld),
      cat(_ptag_hit_142[63..57], (_ptag_hit_144 & cam_vld), _ptag_hit_142[55..0])[56..0]
    )
    _ptag_hit_148 = (((mem_read_expr(:stb_ramc, lit(58, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_149 = ((mem_read_expr(:stb_ramc, lit(58, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_148)
    _ptag_hit_150 = (((mem_read_expr(:stb_ramc, lit(59, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_151 = ((mem_read_expr(:stb_ramc, lit(59, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_150)
    _ptag_hit_152 = cat(
      cat(_ptag_hit_147[63..59], (_ptag_hit_149 & cam_vld), _ptag_hit_147[57..0])[63..60],
      (_ptag_hit_151 & cam_vld),
      cat(_ptag_hit_147[63..59], (_ptag_hit_149 & cam_vld), _ptag_hit_147[57..0])[58..0]
    )
    _ptag_hit_153 = (((mem_read_expr(:stb_ramc, lit(60, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_154 = ((mem_read_expr(:stb_ramc, lit(60, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_153)
    _ptag_hit_155 = (((mem_read_expr(:stb_ramc, lit(61, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_156 = ((mem_read_expr(:stb_ramc, lit(61, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_155)
    _ptag_hit_157 = cat(
      cat(_ptag_hit_152[63..61], (_ptag_hit_154 & cam_vld), _ptag_hit_152[59..0])[63..62],
      (_ptag_hit_156 & cam_vld),
      cat(_ptag_hit_152[63..61], (_ptag_hit_154 & cam_vld), _ptag_hit_152[59..0])[60..0]
    )
    _ptag_hit_158 = (((mem_read_expr(:stb_ramc, lit(62, width: 32), width: 45)[8] == camwr_data[8]) & (~cam_ldq)) | cam_ldq)
    _ptag_hit_159 = ((mem_read_expr(:stb_ramc, lit(62, width: 32), width: 45)[44..9] == camwr_data[44..9]) & _ptag_hit_158)
    ptag_hit <= cat(
      (_ptag_hit_2 & cam_vld),
      cat(_ptag_hit_157[63], (_ptag_hit_159 & cam_vld), _ptag_hit_157[61..0])[62..0]
    )
    _byte_match_160 = (reduce_or((mem_read_expr(:stb_ramc, lit(63, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_161 = (reduce_or((mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_162 = (reduce_or((mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_163 = cat(
      cat(byte_match[63..1], _byte_match_161)[63..2], _byte_match_162,
      cat(byte_match[63..1], _byte_match_161)[0]
    )
    _byte_match_164 = (reduce_or((mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_165 = (reduce_or((mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_166 = cat(
      cat(_byte_match_163[63..3], _byte_match_164, _byte_match_163[1..0])[63..4], _byte_match_165,
      cat(_byte_match_163[63..3], _byte_match_164, _byte_match_163[1..0])[2..0]
    )
    _byte_match_167 = (reduce_or((mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_168 = (reduce_or((mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_169 = cat(
      cat(_byte_match_166[63..5], _byte_match_167, _byte_match_166[3..0])[63..6], _byte_match_168,
      cat(_byte_match_166[63..5], _byte_match_167, _byte_match_166[3..0])[4..0]
    )
    _byte_match_170 = (reduce_or((mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_171 = (reduce_or((mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_172 = cat(
      cat(_byte_match_169[63..7], _byte_match_170, _byte_match_169[5..0])[63..8], _byte_match_171,
      cat(_byte_match_169[63..7], _byte_match_170, _byte_match_169[5..0])[6..0]
    )
    _byte_match_173 = (reduce_or((mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_174 = (reduce_or((mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_175 = cat(
      cat(_byte_match_172[63..9], _byte_match_173, _byte_match_172[7..0])[63..10], _byte_match_174,
      cat(_byte_match_172[63..9], _byte_match_173, _byte_match_172[7..0])[8..0]
    )
    _byte_match_176 = (reduce_or((mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_177 = (reduce_or((mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_178 = cat(
      cat(_byte_match_175[63..11], _byte_match_176, _byte_match_175[9..0])[63..12], _byte_match_177,
      cat(_byte_match_175[63..11], _byte_match_176, _byte_match_175[9..0])[10..0]
    )
    _byte_match_179 = (reduce_or((mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_180 = (reduce_or((mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_181 = cat(
      cat(_byte_match_178[63..13], _byte_match_179, _byte_match_178[11..0])[63..14], _byte_match_180,
      cat(_byte_match_178[63..13], _byte_match_179, _byte_match_178[11..0])[12..0]
    )
    _byte_match_182 = (reduce_or((mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_183 = (reduce_or((mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_184 = cat(
      cat(_byte_match_181[63..15], _byte_match_182, _byte_match_181[13..0])[63..16], _byte_match_183,
      cat(_byte_match_181[63..15], _byte_match_182, _byte_match_181[13..0])[14..0]
    )
    _byte_match_185 = (reduce_or((mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_186 = (reduce_or((mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_187 = cat(
      cat(_byte_match_184[63..17], _byte_match_185, _byte_match_184[15..0])[63..18], _byte_match_186,
      cat(_byte_match_184[63..17], _byte_match_185, _byte_match_184[15..0])[16..0]
    )
    _byte_match_188 = (reduce_or((mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_189 = (reduce_or((mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_190 = cat(
      cat(_byte_match_187[63..19], _byte_match_188, _byte_match_187[17..0])[63..20], _byte_match_189,
      cat(_byte_match_187[63..19], _byte_match_188, _byte_match_187[17..0])[18..0]
    )
    _byte_match_191 = (reduce_or((mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_192 = (reduce_or((mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_193 = cat(
      cat(_byte_match_190[63..21], _byte_match_191, _byte_match_190[19..0])[63..22], _byte_match_192,
      cat(_byte_match_190[63..21], _byte_match_191, _byte_match_190[19..0])[20..0]
    )
    _byte_match_194 = (reduce_or((mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_195 = (reduce_or((mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_196 = cat(
      cat(_byte_match_193[63..23], _byte_match_194, _byte_match_193[21..0])[63..24], _byte_match_195,
      cat(_byte_match_193[63..23], _byte_match_194, _byte_match_193[21..0])[22..0]
    )
    _byte_match_197 = (reduce_or((mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_198 = (reduce_or((mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_199 = cat(
      cat(_byte_match_196[63..25], _byte_match_197, _byte_match_196[23..0])[63..26], _byte_match_198,
      cat(_byte_match_196[63..25], _byte_match_197, _byte_match_196[23..0])[24..0]
    )
    _byte_match_200 = (reduce_or((mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_201 = (reduce_or((mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_202 = cat(
      cat(_byte_match_199[63..27], _byte_match_200, _byte_match_199[25..0])[63..28], _byte_match_201,
      cat(_byte_match_199[63..27], _byte_match_200, _byte_match_199[25..0])[26..0]
    )
    _byte_match_203 = (reduce_or((mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_204 = (reduce_or((mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_205 = cat(
      cat(_byte_match_202[63..29], _byte_match_203, _byte_match_202[27..0])[63..30], _byte_match_204,
      cat(_byte_match_202[63..29], _byte_match_203, _byte_match_202[27..0])[28..0]
    )
    _byte_match_206 = (reduce_or((mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_207 = (reduce_or((mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_208 = cat(
      cat(_byte_match_205[63..31], _byte_match_206, _byte_match_205[29..0])[63..32], _byte_match_207,
      cat(_byte_match_205[63..31], _byte_match_206, _byte_match_205[29..0])[30..0]
    )
    _byte_match_209 = (reduce_or((mem_read_expr(:stb_ramc, lit(32, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_210 = (reduce_or((mem_read_expr(:stb_ramc, lit(33, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_211 = cat(
      cat(_byte_match_208[63..33], _byte_match_209, _byte_match_208[31..0])[63..34], _byte_match_210,
      cat(_byte_match_208[63..33], _byte_match_209, _byte_match_208[31..0])[32..0]
    )
    _byte_match_212 = (reduce_or((mem_read_expr(:stb_ramc, lit(34, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_213 = (reduce_or((mem_read_expr(:stb_ramc, lit(35, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_214 = cat(
      cat(_byte_match_211[63..35], _byte_match_212, _byte_match_211[33..0])[63..36], _byte_match_213,
      cat(_byte_match_211[63..35], _byte_match_212, _byte_match_211[33..0])[34..0]
    )
    _byte_match_215 = (reduce_or((mem_read_expr(:stb_ramc, lit(36, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_216 = (reduce_or((mem_read_expr(:stb_ramc, lit(37, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_217 = cat(
      cat(_byte_match_214[63..37], _byte_match_215, _byte_match_214[35..0])[63..38], _byte_match_216,
      cat(_byte_match_214[63..37], _byte_match_215, _byte_match_214[35..0])[36..0]
    )
    _byte_match_218 = (reduce_or((mem_read_expr(:stb_ramc, lit(38, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_219 = (reduce_or((mem_read_expr(:stb_ramc, lit(39, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_220 = cat(
      cat(_byte_match_217[63..39], _byte_match_218, _byte_match_217[37..0])[63..40], _byte_match_219,
      cat(_byte_match_217[63..39], _byte_match_218, _byte_match_217[37..0])[38..0]
    )
    _byte_match_221 = (reduce_or((mem_read_expr(:stb_ramc, lit(40, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_222 = (reduce_or((mem_read_expr(:stb_ramc, lit(41, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_223 = cat(
      cat(_byte_match_220[63..41], _byte_match_221, _byte_match_220[39..0])[63..42], _byte_match_222,
      cat(_byte_match_220[63..41], _byte_match_221, _byte_match_220[39..0])[40..0]
    )
    _byte_match_224 = (reduce_or((mem_read_expr(:stb_ramc, lit(42, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_225 = (reduce_or((mem_read_expr(:stb_ramc, lit(43, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_226 = cat(
      cat(_byte_match_223[63..43], _byte_match_224, _byte_match_223[41..0])[63..44], _byte_match_225,
      cat(_byte_match_223[63..43], _byte_match_224, _byte_match_223[41..0])[42..0]
    )
    _byte_match_227 = (reduce_or((mem_read_expr(:stb_ramc, lit(44, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_228 = (reduce_or((mem_read_expr(:stb_ramc, lit(45, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_229 = cat(
      cat(_byte_match_226[63..45], _byte_match_227, _byte_match_226[43..0])[63..46], _byte_match_228,
      cat(_byte_match_226[63..45], _byte_match_227, _byte_match_226[43..0])[44..0]
    )
    _byte_match_230 = (reduce_or((mem_read_expr(:stb_ramc, lit(46, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_231 = (reduce_or((mem_read_expr(:stb_ramc, lit(47, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_232 = cat(
      cat(_byte_match_229[63..47], _byte_match_230, _byte_match_229[45..0])[63..48], _byte_match_231,
      cat(_byte_match_229[63..47], _byte_match_230, _byte_match_229[45..0])[46..0]
    )
    _byte_match_233 = (reduce_or((mem_read_expr(:stb_ramc, lit(48, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_234 = (reduce_or((mem_read_expr(:stb_ramc, lit(49, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_235 = cat(
      cat(_byte_match_232[63..49], _byte_match_233, _byte_match_232[47..0])[63..50], _byte_match_234,
      cat(_byte_match_232[63..49], _byte_match_233, _byte_match_232[47..0])[48..0]
    )
    _byte_match_236 = (reduce_or((mem_read_expr(:stb_ramc, lit(50, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_237 = (reduce_or((mem_read_expr(:stb_ramc, lit(51, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_238 = cat(
      cat(_byte_match_235[63..51], _byte_match_236, _byte_match_235[49..0])[63..52], _byte_match_237,
      cat(_byte_match_235[63..51], _byte_match_236, _byte_match_235[49..0])[50..0]
    )
    _byte_match_239 = (reduce_or((mem_read_expr(:stb_ramc, lit(52, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_240 = (reduce_or((mem_read_expr(:stb_ramc, lit(53, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_241 = cat(
      cat(_byte_match_238[63..53], _byte_match_239, _byte_match_238[51..0])[63..54], _byte_match_240,
      cat(_byte_match_238[63..53], _byte_match_239, _byte_match_238[51..0])[52..0]
    )
    _byte_match_242 = (reduce_or((mem_read_expr(:stb_ramc, lit(54, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_243 = (reduce_or((mem_read_expr(:stb_ramc, lit(55, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_244 = cat(
      cat(_byte_match_241[63..55], _byte_match_242, _byte_match_241[53..0])[63..56], _byte_match_243,
      cat(_byte_match_241[63..55], _byte_match_242, _byte_match_241[53..0])[54..0]
    )
    _byte_match_245 = (reduce_or((mem_read_expr(:stb_ramc, lit(56, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_246 = (reduce_or((mem_read_expr(:stb_ramc, lit(57, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_247 = cat(
      cat(_byte_match_244[63..57], _byte_match_245, _byte_match_244[55..0])[63..58], _byte_match_246,
      cat(_byte_match_244[63..57], _byte_match_245, _byte_match_244[55..0])[56..0]
    )
    _byte_match_248 = (reduce_or((mem_read_expr(:stb_ramc, lit(58, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_249 = (reduce_or((mem_read_expr(:stb_ramc, lit(59, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_250 = cat(
      cat(_byte_match_247[63..59], _byte_match_248, _byte_match_247[57..0])[63..60], _byte_match_249,
      cat(_byte_match_247[63..59], _byte_match_248, _byte_match_247[57..0])[58..0]
    )
    _byte_match_251 = (reduce_or((mem_read_expr(:stb_ramc, lit(60, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_252 = (reduce_or((mem_read_expr(:stb_ramc, lit(61, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    _byte_match_253 = cat(
      cat(_byte_match_250[63..61], _byte_match_251, _byte_match_250[59..0])[63..62], _byte_match_252,
      cat(_byte_match_250[63..61], _byte_match_251, _byte_match_250[59..0])[60..0]
    )
    _byte_match_254 = (reduce_or((mem_read_expr(:stb_ramc, lit(62, width: 32), width: 45)[7..0] & camwr_data[7..0])) & cam_vld)
    byte_match <= cat(_byte_match_160, cat(_byte_match_253[63], _byte_match_254, _byte_match_253[61..0])[62..0])
    _byte_overlap_255 = reduce_or(((~mem_read_expr(:stb_ramc, lit(63, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_256 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(0, width: 32), width: 45)[7..0]) & camwr_data[7..0])) & cam_vld)
    _byte_overlap_257 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(1, width: 32), width: 45)[7..0]) & camwr_data[7..0])) & cam_vld)
    _byte_overlap_258 = cat(
      cat(byte_overlap[63..1], _byte_overlap_256)[63..2], _byte_overlap_257,
      cat(byte_overlap[63..1], _byte_overlap_256)[0]
    )
    _byte_overlap_259 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(2, width: 32), width: 45)[7..0]) & camwr_data[7..0])) & cam_vld)
    _byte_overlap_260 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(3, width: 32), width: 45)[7..0]) & camwr_data[7..0])) & cam_vld)
    _byte_overlap_261 = cat(
      cat(_byte_overlap_258[63..3], _byte_overlap_259, _byte_overlap_258[1..0])[63..4],
      _byte_overlap_260,
      cat(_byte_overlap_258[63..3], _byte_overlap_259, _byte_overlap_258[1..0])[2..0]
    )
    _byte_overlap_262 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(4, width: 32), width: 45)[7..0]) & camwr_data[7..0])) & cam_vld)
    _byte_overlap_263 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(5, width: 32), width: 45)[7..0]) & camwr_data[7..0])) & cam_vld)
    _byte_overlap_264 = cat(
      cat(_byte_overlap_261[63..5], _byte_overlap_262, _byte_overlap_261[3..0])[63..6],
      _byte_overlap_263,
      cat(_byte_overlap_261[63..5], _byte_overlap_262, _byte_overlap_261[3..0])[4..0]
    )
    _byte_overlap_265 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(6, width: 32), width: 45)[7..0]) & camwr_data[7..0])) & cam_vld)
    _byte_overlap_266 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(7, width: 32), width: 45)[7..0]) & camwr_data[7..0])) & cam_vld)
    _byte_overlap_267 = cat(
      cat(_byte_overlap_264[63..7], _byte_overlap_265, _byte_overlap_264[5..0])[63..8],
      _byte_overlap_266,
      cat(_byte_overlap_264[63..7], _byte_overlap_265, _byte_overlap_264[5..0])[6..0]
    )
    _byte_overlap_268 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(8, width: 32), width: 45)[7..0]) & camwr_data[7..0])) & cam_vld)
    _byte_overlap_269 = (reduce_or(((~mem_read_expr(:stb_ramc, lit(9, width: 32), width: 45)[7..0]) & camwr_data[7..0])) & cam_vld)
    _byte_overlap_270 = cat(
      cat(_byte_overlap_267[63..9], _byte_overlap_268, _byte_overlap_267[7..0])[63..10],
      _byte_overlap_269,
      cat(_byte_overlap_267[63..9], _byte_overlap_268, _byte_overlap_267[7..0])[8..0]
    )
    _byte_overlap_271 = reduce_or(((~mem_read_expr(:stb_ramc, lit(10, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_272 = reduce_or(((~mem_read_expr(:stb_ramc, lit(11, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_273 = cat(
      cat(_byte_overlap_270[63..11], (_byte_overlap_271 & cam_vld), _byte_overlap_270[9..0])[63..12],
      (_byte_overlap_272 & cam_vld),
      cat(_byte_overlap_270[63..11], (_byte_overlap_271 & cam_vld), _byte_overlap_270[9..0])[10..0]
    )
    _byte_overlap_274 = reduce_or(((~mem_read_expr(:stb_ramc, lit(12, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_275 = reduce_or(((~mem_read_expr(:stb_ramc, lit(13, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_276 = cat(
      cat(_byte_overlap_273[63..13], (_byte_overlap_274 & cam_vld), _byte_overlap_273[11..0])[63..14],
      (_byte_overlap_275 & cam_vld),
      cat(_byte_overlap_273[63..13], (_byte_overlap_274 & cam_vld), _byte_overlap_273[11..0])[12..0]
    )
    _byte_overlap_277 = reduce_or(((~mem_read_expr(:stb_ramc, lit(14, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_278 = reduce_or(((~mem_read_expr(:stb_ramc, lit(15, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_279 = cat(
      cat(_byte_overlap_276[63..15], (_byte_overlap_277 & cam_vld), _byte_overlap_276[13..0])[63..16],
      (_byte_overlap_278 & cam_vld),
      cat(_byte_overlap_276[63..15], (_byte_overlap_277 & cam_vld), _byte_overlap_276[13..0])[14..0]
    )
    _byte_overlap_280 = reduce_or(((~mem_read_expr(:stb_ramc, lit(16, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_281 = reduce_or(((~mem_read_expr(:stb_ramc, lit(17, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_282 = cat(
      cat(_byte_overlap_279[63..17], (_byte_overlap_280 & cam_vld), _byte_overlap_279[15..0])[63..18],
      (_byte_overlap_281 & cam_vld),
      cat(_byte_overlap_279[63..17], (_byte_overlap_280 & cam_vld), _byte_overlap_279[15..0])[16..0]
    )
    _byte_overlap_283 = reduce_or(((~mem_read_expr(:stb_ramc, lit(18, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_284 = reduce_or(((~mem_read_expr(:stb_ramc, lit(19, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_285 = cat(
      cat(_byte_overlap_282[63..19], (_byte_overlap_283 & cam_vld), _byte_overlap_282[17..0])[63..20],
      (_byte_overlap_284 & cam_vld),
      cat(_byte_overlap_282[63..19], (_byte_overlap_283 & cam_vld), _byte_overlap_282[17..0])[18..0]
    )
    _byte_overlap_286 = reduce_or(((~mem_read_expr(:stb_ramc, lit(20, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_287 = reduce_or(((~mem_read_expr(:stb_ramc, lit(21, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_288 = cat(
      cat(_byte_overlap_285[63..21], (_byte_overlap_286 & cam_vld), _byte_overlap_285[19..0])[63..22],
      (_byte_overlap_287 & cam_vld),
      cat(_byte_overlap_285[63..21], (_byte_overlap_286 & cam_vld), _byte_overlap_285[19..0])[20..0]
    )
    _byte_overlap_289 = reduce_or(((~mem_read_expr(:stb_ramc, lit(22, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_290 = reduce_or(((~mem_read_expr(:stb_ramc, lit(23, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_291 = cat(
      cat(_byte_overlap_288[63..23], (_byte_overlap_289 & cam_vld), _byte_overlap_288[21..0])[63..24],
      (_byte_overlap_290 & cam_vld),
      cat(_byte_overlap_288[63..23], (_byte_overlap_289 & cam_vld), _byte_overlap_288[21..0])[22..0]
    )
    _byte_overlap_292 = reduce_or(((~mem_read_expr(:stb_ramc, lit(24, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_293 = reduce_or(((~mem_read_expr(:stb_ramc, lit(25, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_294 = cat(
      cat(_byte_overlap_291[63..25], (_byte_overlap_292 & cam_vld), _byte_overlap_291[23..0])[63..26],
      (_byte_overlap_293 & cam_vld),
      cat(_byte_overlap_291[63..25], (_byte_overlap_292 & cam_vld), _byte_overlap_291[23..0])[24..0]
    )
    _byte_overlap_295 = reduce_or(((~mem_read_expr(:stb_ramc, lit(26, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_296 = reduce_or(((~mem_read_expr(:stb_ramc, lit(27, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_297 = cat(
      cat(_byte_overlap_294[63..27], (_byte_overlap_295 & cam_vld), _byte_overlap_294[25..0])[63..28],
      (_byte_overlap_296 & cam_vld),
      cat(_byte_overlap_294[63..27], (_byte_overlap_295 & cam_vld), _byte_overlap_294[25..0])[26..0]
    )
    _byte_overlap_298 = reduce_or(((~mem_read_expr(:stb_ramc, lit(28, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_299 = reduce_or(((~mem_read_expr(:stb_ramc, lit(29, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_300 = cat(
      cat(_byte_overlap_297[63..29], (_byte_overlap_298 & cam_vld), _byte_overlap_297[27..0])[63..30],
      (_byte_overlap_299 & cam_vld),
      cat(_byte_overlap_297[63..29], (_byte_overlap_298 & cam_vld), _byte_overlap_297[27..0])[28..0]
    )
    _byte_overlap_301 = reduce_or(((~mem_read_expr(:stb_ramc, lit(30, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_302 = reduce_or(((~mem_read_expr(:stb_ramc, lit(31, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_303 = cat(
      cat(_byte_overlap_300[63..31], (_byte_overlap_301 & cam_vld), _byte_overlap_300[29..0])[63..32],
      (_byte_overlap_302 & cam_vld),
      cat(_byte_overlap_300[63..31], (_byte_overlap_301 & cam_vld), _byte_overlap_300[29..0])[30..0]
    )
    _byte_overlap_304 = reduce_or(((~mem_read_expr(:stb_ramc, lit(32, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_305 = reduce_or(((~mem_read_expr(:stb_ramc, lit(33, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_306 = cat(
      cat(_byte_overlap_303[63..33], (_byte_overlap_304 & cam_vld), _byte_overlap_303[31..0])[63..34],
      (_byte_overlap_305 & cam_vld),
      cat(_byte_overlap_303[63..33], (_byte_overlap_304 & cam_vld), _byte_overlap_303[31..0])[32..0]
    )
    _byte_overlap_307 = reduce_or(((~mem_read_expr(:stb_ramc, lit(34, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_308 = reduce_or(((~mem_read_expr(:stb_ramc, lit(35, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_309 = cat(
      cat(_byte_overlap_306[63..35], (_byte_overlap_307 & cam_vld), _byte_overlap_306[33..0])[63..36],
      (_byte_overlap_308 & cam_vld),
      cat(_byte_overlap_306[63..35], (_byte_overlap_307 & cam_vld), _byte_overlap_306[33..0])[34..0]
    )
    _byte_overlap_310 = reduce_or(((~mem_read_expr(:stb_ramc, lit(36, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_311 = reduce_or(((~mem_read_expr(:stb_ramc, lit(37, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_312 = cat(
      cat(_byte_overlap_309[63..37], (_byte_overlap_310 & cam_vld), _byte_overlap_309[35..0])[63..38],
      (_byte_overlap_311 & cam_vld),
      cat(_byte_overlap_309[63..37], (_byte_overlap_310 & cam_vld), _byte_overlap_309[35..0])[36..0]
    )
    _byte_overlap_313 = reduce_or(((~mem_read_expr(:stb_ramc, lit(38, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_314 = reduce_or(((~mem_read_expr(:stb_ramc, lit(39, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_315 = cat(
      cat(_byte_overlap_312[63..39], (_byte_overlap_313 & cam_vld), _byte_overlap_312[37..0])[63..40],
      (_byte_overlap_314 & cam_vld),
      cat(_byte_overlap_312[63..39], (_byte_overlap_313 & cam_vld), _byte_overlap_312[37..0])[38..0]
    )
    _byte_overlap_316 = reduce_or(((~mem_read_expr(:stb_ramc, lit(40, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_317 = reduce_or(((~mem_read_expr(:stb_ramc, lit(41, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_318 = cat(
      cat(_byte_overlap_315[63..41], (_byte_overlap_316 & cam_vld), _byte_overlap_315[39..0])[63..42],
      (_byte_overlap_317 & cam_vld),
      cat(_byte_overlap_315[63..41], (_byte_overlap_316 & cam_vld), _byte_overlap_315[39..0])[40..0]
    )
    _byte_overlap_319 = reduce_or(((~mem_read_expr(:stb_ramc, lit(42, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_320 = reduce_or(((~mem_read_expr(:stb_ramc, lit(43, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_321 = cat(
      cat(_byte_overlap_318[63..43], (_byte_overlap_319 & cam_vld), _byte_overlap_318[41..0])[63..44],
      (_byte_overlap_320 & cam_vld),
      cat(_byte_overlap_318[63..43], (_byte_overlap_319 & cam_vld), _byte_overlap_318[41..0])[42..0]
    )
    _byte_overlap_322 = reduce_or(((~mem_read_expr(:stb_ramc, lit(44, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_323 = reduce_or(((~mem_read_expr(:stb_ramc, lit(45, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_324 = cat(
      cat(_byte_overlap_321[63..45], (_byte_overlap_322 & cam_vld), _byte_overlap_321[43..0])[63..46],
      (_byte_overlap_323 & cam_vld),
      cat(_byte_overlap_321[63..45], (_byte_overlap_322 & cam_vld), _byte_overlap_321[43..0])[44..0]
    )
    _byte_overlap_325 = reduce_or(((~mem_read_expr(:stb_ramc, lit(46, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_326 = reduce_or(((~mem_read_expr(:stb_ramc, lit(47, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_327 = cat(
      cat(_byte_overlap_324[63..47], (_byte_overlap_325 & cam_vld), _byte_overlap_324[45..0])[63..48],
      (_byte_overlap_326 & cam_vld),
      cat(_byte_overlap_324[63..47], (_byte_overlap_325 & cam_vld), _byte_overlap_324[45..0])[46..0]
    )
    _byte_overlap_328 = reduce_or(((~mem_read_expr(:stb_ramc, lit(48, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_329 = reduce_or(((~mem_read_expr(:stb_ramc, lit(49, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_330 = cat(
      cat(_byte_overlap_327[63..49], (_byte_overlap_328 & cam_vld), _byte_overlap_327[47..0])[63..50],
      (_byte_overlap_329 & cam_vld),
      cat(_byte_overlap_327[63..49], (_byte_overlap_328 & cam_vld), _byte_overlap_327[47..0])[48..0]
    )
    _byte_overlap_331 = reduce_or(((~mem_read_expr(:stb_ramc, lit(50, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_332 = reduce_or(((~mem_read_expr(:stb_ramc, lit(51, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_333 = cat(
      cat(_byte_overlap_330[63..51], (_byte_overlap_331 & cam_vld), _byte_overlap_330[49..0])[63..52],
      (_byte_overlap_332 & cam_vld),
      cat(_byte_overlap_330[63..51], (_byte_overlap_331 & cam_vld), _byte_overlap_330[49..0])[50..0]
    )
    _byte_overlap_334 = reduce_or(((~mem_read_expr(:stb_ramc, lit(52, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_335 = reduce_or(((~mem_read_expr(:stb_ramc, lit(53, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_336 = cat(
      cat(_byte_overlap_333[63..53], (_byte_overlap_334 & cam_vld), _byte_overlap_333[51..0])[63..54],
      (_byte_overlap_335 & cam_vld),
      cat(_byte_overlap_333[63..53], (_byte_overlap_334 & cam_vld), _byte_overlap_333[51..0])[52..0]
    )
    _byte_overlap_337 = reduce_or(((~mem_read_expr(:stb_ramc, lit(54, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_338 = reduce_or(((~mem_read_expr(:stb_ramc, lit(55, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_339 = cat(
      cat(_byte_overlap_336[63..55], (_byte_overlap_337 & cam_vld), _byte_overlap_336[53..0])[63..56],
      (_byte_overlap_338 & cam_vld),
      cat(_byte_overlap_336[63..55], (_byte_overlap_337 & cam_vld), _byte_overlap_336[53..0])[54..0]
    )
    _byte_overlap_340 = reduce_or(((~mem_read_expr(:stb_ramc, lit(56, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_341 = reduce_or(((~mem_read_expr(:stb_ramc, lit(57, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_342 = cat(
      cat(_byte_overlap_339[63..57], (_byte_overlap_340 & cam_vld), _byte_overlap_339[55..0])[63..58],
      (_byte_overlap_341 & cam_vld),
      cat(_byte_overlap_339[63..57], (_byte_overlap_340 & cam_vld), _byte_overlap_339[55..0])[56..0]
    )
    _byte_overlap_343 = reduce_or(((~mem_read_expr(:stb_ramc, lit(58, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_344 = reduce_or(((~mem_read_expr(:stb_ramc, lit(59, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_345 = cat(
      cat(_byte_overlap_342[63..59], (_byte_overlap_343 & cam_vld), _byte_overlap_342[57..0])[63..60],
      (_byte_overlap_344 & cam_vld),
      cat(_byte_overlap_342[63..59], (_byte_overlap_343 & cam_vld), _byte_overlap_342[57..0])[58..0]
    )
    _byte_overlap_346 = reduce_or(((~mem_read_expr(:stb_ramc, lit(60, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_347 = reduce_or(((~mem_read_expr(:stb_ramc, lit(61, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    _byte_overlap_348 = cat(
      cat(_byte_overlap_345[63..61], (_byte_overlap_346 & cam_vld), _byte_overlap_345[59..0])[63..62],
      (_byte_overlap_347 & cam_vld),
      cat(_byte_overlap_345[63..61], (_byte_overlap_346 & cam_vld), _byte_overlap_345[59..0])[60..0]
    )
    _byte_overlap_349 = reduce_or(((~mem_read_expr(:stb_ramc, lit(62, width: 32), width: 45)[7..0]) & camwr_data[7..0]))
    byte_overlap <= cat(
      (_byte_overlap_255 & cam_vld),
      cat(_byte_overlap_348[63], (_byte_overlap_349 & cam_vld), _byte_overlap_348[61..0])[62..0]
    )
  end

  behavior do
    rw_addr <= cat(cam_rw_tid, cam_rw_ptr)
    write_vld <= (wptr_vld & (~tcu_array_wr_inhibit))
    read_vld <= (rptr_vld & (~tcu_array_wr_inhibit))
    _byte_overlap_mx_350 = (((cam_cm_tid == lit(0, width: 3)).replicate(8) & byte_overlap[7..0]) | ((cam_cm_tid == lit(1, width: 3)).replicate(8) & byte_overlap[15..8]))
    _byte_overlap_mx_351 = ((_byte_overlap_mx_350 | ((cam_cm_tid == lit(2, width: 3)).replicate(8) & byte_overlap[23..16])) | ((cam_cm_tid == lit(3, width: 3)).replicate(8) & byte_overlap[31..24]))
    _byte_overlap_mx_352 = ((_byte_overlap_mx_351 | ((cam_cm_tid == lit(4, width: 3)).replicate(8) & byte_overlap[39..32])) | ((cam_cm_tid == lit(5, width: 3)).replicate(8) & byte_overlap[47..40]))
    byte_overlap_mx <= ((_byte_overlap_mx_352 | ((cam_cm_tid == lit(6, width: 3)).replicate(8) & byte_overlap[55..48])) | ((cam_cm_tid == lit(7, width: 3)).replicate(8) & byte_overlap[63..56]))
    _byte_match_mx_353 = (((cam_cm_tid == lit(0, width: 3)).replicate(8) & byte_match[7..0]) | ((cam_cm_tid == lit(1, width: 3)).replicate(8) & byte_match[15..8]))
    _byte_match_mx_354 = ((_byte_match_mx_353 | ((cam_cm_tid == lit(2, width: 3)).replicate(8) & byte_match[23..16])) | ((cam_cm_tid == lit(3, width: 3)).replicate(8) & byte_match[31..24]))
    _byte_match_mx_355 = ((_byte_match_mx_354 | ((cam_cm_tid == lit(4, width: 3)).replicate(8) & byte_match[39..32])) | ((cam_cm_tid == lit(5, width: 3)).replicate(8) & byte_match[47..40]))
    byte_match_mx <= ((_byte_match_mx_355 | ((cam_cm_tid == lit(6, width: 3)).replicate(8) & byte_match[55..48])) | ((cam_cm_tid == lit(7, width: 3)).replicate(8) & byte_match[63..56]))
    _ptag_hit_mx_356 = (((cam_cm_tid == lit(0, width: 3)).replicate(8) & ptag_hit[7..0]) | ((cam_cm_tid == lit(1, width: 3)).replicate(8) & ptag_hit[15..8]))
    _ptag_hit_mx_357 = ((_ptag_hit_mx_356 | ((cam_cm_tid == lit(2, width: 3)).replicate(8) & ptag_hit[23..16])) | ((cam_cm_tid == lit(3, width: 3)).replicate(8) & ptag_hit[31..24]))
    _ptag_hit_mx_358 = ((_ptag_hit_mx_357 | ((cam_cm_tid == lit(4, width: 3)).replicate(8) & ptag_hit[39..32])) | ((cam_cm_tid == lit(5, width: 3)).replicate(8) & ptag_hit[47..40]))
    ptag_hit_mx <= ((_ptag_hit_mx_358 | ((cam_cm_tid == lit(6, width: 3)).replicate(8) & ptag_hit[55..48])) | ((cam_cm_tid == lit(7, width: 3)).replicate(8) & ptag_hit[63..56]))
    stb_ld_partial_raw <= reduce_or((((ptag_hit_mx & byte_match_mx) & byte_overlap_mx) & cam_line_en))
    cam_hit <= ((ptag_hit_mx & byte_match_mx) & cam_line_en)
    stb_cam_hit <= reduce_or(cam_hit)
    _stb_cam_mhit_359 = ((((cam_hit[0] & cam_hit[1]) | (cam_hit[2] & cam_hit[3])) | (cam_hit[4] & cam_hit[5])) | (cam_hit[6] & cam_hit[7]))
    _stb_cam_mhit_360 = ((_stb_cam_mhit_359 | ((cam_hit[0] | cam_hit[1]) & (cam_hit[2] | cam_hit[3]))) | ((cam_hit[4] | cam_hit[5]) & (cam_hit[6] | cam_hit[7])))
    stb_cam_mhit <= (_stb_cam_mhit_360 | (reduce_or(cam_hit[3..0]) & reduce_or(cam_hit[7..4])))
    stb_ramc_write_en <= (write_vld & cam_vld)
    stb_ramc_write_data <= lit(0, width: 45)
    stb_ramc_write_en_2 <= (write_vld & (~cam_vld))
    stb_cam_hit_ptr_0_0 <= (((cam_hit[1] | cam_hit[3]) | cam_hit[5]) | cam_hit[7])
    stb_cam_hit_ptr_1_1 <= (((cam_hit[2] | cam_hit[3]) | cam_hit[6]) | cam_hit[7])
    stb_cam_hit_ptr_2_2 <= (((cam_hit[4] | cam_hit[5]) | cam_hit[6]) | cam_hit[7])
    stb_cam_hit_ptr <= cat(stb_cam_hit_ptr_2_2, stb_cam_hit_ptr_1_1, stb_cam_hit_ptr_0_0)
  end
end
