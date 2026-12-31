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

# libs/n2sram/tlbs/n2_tlb_tl_128x59_cust_l/n2_tlb_tl_128x59_cust/rtl/n2_tlb_tl_128x59_cust.v:2510 (fixed configuration)
class N2TlbTl128x59Ram < RHDL::Sim::Component
  include RHDL::DSL::Behavior
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "n2_tlb_tl_128x59_ram"
  end

  input :l1clk
  input :tlb_bypass
  input :tlb_cam_flopped
  input :ram_wwl, width: 128
  input :ram_rwl, width: 128
  input :tte_data, width: 38
  input :va, width: 29
  input :force_data_to_x
  output :pa, width: 29
  output :rd_tte_data, width: 38

  wire :encoded_rwl, width: 7
  wire :any_wwl
  wire :any_rwl
  wire :tte_pa, width: 27
  wire :n, width: 32
  wire :vss
  wire :vdd
  wire :l1clk_n
  wire :tlb_data_write_en
  wire :tlb_data_write_addr, width: 32
  wire :tlb_data_write_en_2
  wire :tlb_data_write_addr_2, width: 32
  wire :tlb_data_write_en_3
  wire :tlb_data_write_addr_3, width: 32
  wire :tlb_data_write_en_4
  wire :tlb_data_write_addr_4, width: 32
  wire :tlb_data_write_en_5
  wire :tlb_data_write_addr_5, width: 32
  wire :tlb_data_write_en_6
  wire :tlb_data_write_addr_6, width: 32
  wire :tlb_data_write_en_7
  wire :tlb_data_write_addr_7, width: 32
  wire :tlb_data_write_en_8
  wire :tlb_data_write_addr_8, width: 32
  wire :tlb_data_write_en_9
  wire :tlb_data_write_addr_9, width: 32
  wire :tlb_data_write_en_10
  wire :tlb_data_write_addr_10, width: 32
  wire :tlb_data_write_en_11
  wire :tlb_data_write_addr_11, width: 32
  wire :tlb_data_write_en_12
  wire :tlb_data_write_addr_12, width: 32
  wire :tlb_data_write_en_13
  wire :tlb_data_write_addr_13, width: 32
  wire :tlb_data_write_en_14
  wire :tlb_data_write_addr_14, width: 32
  wire :tlb_data_write_en_15
  wire :tlb_data_write_addr_15, width: 32
  wire :tlb_data_write_en_16
  wire :tlb_data_write_addr_16, width: 32
  wire :tlb_data_write_en_17
  wire :tlb_data_write_addr_17, width: 32
  wire :tlb_data_write_en_18
  wire :tlb_data_write_addr_18, width: 32
  wire :tlb_data_write_en_19
  wire :tlb_data_write_addr_19, width: 32
  wire :tlb_data_write_en_20
  wire :tlb_data_write_addr_20, width: 32
  wire :tlb_data_write_en_21
  wire :tlb_data_write_addr_21, width: 32
  wire :tlb_data_write_en_22
  wire :tlb_data_write_addr_22, width: 32
  wire :tlb_data_write_en_23
  wire :tlb_data_write_addr_23, width: 32
  wire :tlb_data_write_en_24
  wire :tlb_data_write_addr_24, width: 32
  wire :tlb_data_write_en_25
  wire :tlb_data_write_addr_25, width: 32
  wire :tlb_data_write_en_26
  wire :tlb_data_write_addr_26, width: 32
  wire :tlb_data_write_en_27
  wire :tlb_data_write_addr_27, width: 32
  wire :tlb_data_write_en_28
  wire :tlb_data_write_addr_28, width: 32
  wire :tlb_data_write_en_29
  wire :tlb_data_write_addr_29, width: 32
  wire :tlb_data_write_en_30
  wire :tlb_data_write_addr_30, width: 32
  wire :tlb_data_write_en_31
  wire :tlb_data_write_addr_31, width: 32
  wire :tlb_data_write_en_32
  wire :tlb_data_write_addr_32, width: 32
  wire :tlb_data_write_en_33
  wire :tlb_data_write_addr_33, width: 32
  wire :tlb_data_write_en_34
  wire :tlb_data_write_addr_34, width: 32
  wire :tlb_data_write_en_35
  wire :tlb_data_write_addr_35, width: 32
  wire :tlb_data_write_en_36
  wire :tlb_data_write_addr_36, width: 32
  wire :tlb_data_write_en_37
  wire :tlb_data_write_addr_37, width: 32
  wire :tlb_data_write_en_38
  wire :tlb_data_write_addr_38, width: 32
  wire :tlb_data_write_en_39
  wire :tlb_data_write_addr_39, width: 32
  wire :tlb_data_write_en_40
  wire :tlb_data_write_addr_40, width: 32
  wire :tlb_data_write_en_41
  wire :tlb_data_write_addr_41, width: 32
  wire :tlb_data_write_en_42
  wire :tlb_data_write_addr_42, width: 32
  wire :tlb_data_write_en_43
  wire :tlb_data_write_addr_43, width: 32
  wire :tlb_data_write_en_44
  wire :tlb_data_write_addr_44, width: 32
  wire :tlb_data_write_en_45
  wire :tlb_data_write_addr_45, width: 32
  wire :tlb_data_write_en_46
  wire :tlb_data_write_addr_46, width: 32
  wire :tlb_data_write_en_47
  wire :tlb_data_write_addr_47, width: 32
  wire :tlb_data_write_en_48
  wire :tlb_data_write_addr_48, width: 32
  wire :tlb_data_write_en_49
  wire :tlb_data_write_addr_49, width: 32
  wire :tlb_data_write_en_50
  wire :tlb_data_write_addr_50, width: 32
  wire :tlb_data_write_en_51
  wire :tlb_data_write_addr_51, width: 32
  wire :tlb_data_write_en_52
  wire :tlb_data_write_addr_52, width: 32
  wire :tlb_data_write_en_53
  wire :tlb_data_write_addr_53, width: 32
  wire :tlb_data_write_en_54
  wire :tlb_data_write_addr_54, width: 32
  wire :tlb_data_write_en_55
  wire :tlb_data_write_addr_55, width: 32
  wire :tlb_data_write_en_56
  wire :tlb_data_write_addr_56, width: 32
  wire :tlb_data_write_en_57
  wire :tlb_data_write_addr_57, width: 32
  wire :tlb_data_write_en_58
  wire :tlb_data_write_addr_58, width: 32
  wire :tlb_data_write_en_59
  wire :tlb_data_write_addr_59, width: 32
  wire :tlb_data_write_en_60
  wire :tlb_data_write_addr_60, width: 32
  wire :tlb_data_write_en_61
  wire :tlb_data_write_addr_61, width: 32
  wire :tlb_data_write_en_62
  wire :tlb_data_write_addr_62, width: 32
  wire :tlb_data_write_en_63
  wire :tlb_data_write_addr_63, width: 32
  wire :tlb_data_write_en_64
  wire :tlb_data_write_addr_64, width: 32
  wire :tlb_data_write_en_65
  wire :tlb_data_write_addr_65, width: 32
  wire :tlb_data_write_en_66
  wire :tlb_data_write_addr_66, width: 32
  wire :tlb_data_write_en_67
  wire :tlb_data_write_addr_67, width: 32
  wire :tlb_data_write_en_68
  wire :tlb_data_write_addr_68, width: 32
  wire :tlb_data_write_en_69
  wire :tlb_data_write_addr_69, width: 32
  wire :tlb_data_write_en_70
  wire :tlb_data_write_addr_70, width: 32
  wire :tlb_data_write_en_71
  wire :tlb_data_write_addr_71, width: 32
  wire :tlb_data_write_en_72
  wire :tlb_data_write_addr_72, width: 32
  wire :tlb_data_write_en_73
  wire :tlb_data_write_addr_73, width: 32
  wire :tlb_data_write_en_74
  wire :tlb_data_write_addr_74, width: 32
  wire :tlb_data_write_en_75
  wire :tlb_data_write_addr_75, width: 32
  wire :tlb_data_write_en_76
  wire :tlb_data_write_addr_76, width: 32
  wire :tlb_data_write_en_77
  wire :tlb_data_write_addr_77, width: 32
  wire :tlb_data_write_en_78
  wire :tlb_data_write_addr_78, width: 32
  wire :tlb_data_write_en_79
  wire :tlb_data_write_addr_79, width: 32
  wire :tlb_data_write_en_80
  wire :tlb_data_write_addr_80, width: 32
  wire :tlb_data_write_en_81
  wire :tlb_data_write_addr_81, width: 32
  wire :tlb_data_write_en_82
  wire :tlb_data_write_addr_82, width: 32
  wire :tlb_data_write_en_83
  wire :tlb_data_write_addr_83, width: 32
  wire :tlb_data_write_en_84
  wire :tlb_data_write_addr_84, width: 32
  wire :tlb_data_write_en_85
  wire :tlb_data_write_addr_85, width: 32
  wire :tlb_data_write_en_86
  wire :tlb_data_write_addr_86, width: 32
  wire :tlb_data_write_en_87
  wire :tlb_data_write_addr_87, width: 32
  wire :tlb_data_write_en_88
  wire :tlb_data_write_addr_88, width: 32
  wire :tlb_data_write_en_89
  wire :tlb_data_write_addr_89, width: 32
  wire :tlb_data_write_en_90
  wire :tlb_data_write_addr_90, width: 32
  wire :tlb_data_write_en_91
  wire :tlb_data_write_addr_91, width: 32
  wire :tlb_data_write_en_92
  wire :tlb_data_write_addr_92, width: 32
  wire :tlb_data_write_en_93
  wire :tlb_data_write_addr_93, width: 32
  wire :tlb_data_write_en_94
  wire :tlb_data_write_addr_94, width: 32
  wire :tlb_data_write_en_95
  wire :tlb_data_write_addr_95, width: 32
  wire :tlb_data_write_en_96
  wire :tlb_data_write_addr_96, width: 32
  wire :tlb_data_write_en_97
  wire :tlb_data_write_addr_97, width: 32
  wire :tlb_data_write_en_98
  wire :tlb_data_write_addr_98, width: 32
  wire :tlb_data_write_en_99
  wire :tlb_data_write_addr_99, width: 32
  wire :tlb_data_write_en_100
  wire :tlb_data_write_addr_100, width: 32
  wire :tlb_data_write_en_101
  wire :tlb_data_write_addr_101, width: 32
  wire :tlb_data_write_en_102
  wire :tlb_data_write_addr_102, width: 32
  wire :tlb_data_write_en_103
  wire :tlb_data_write_addr_103, width: 32
  wire :tlb_data_write_en_104
  wire :tlb_data_write_addr_104, width: 32
  wire :tlb_data_write_en_105
  wire :tlb_data_write_addr_105, width: 32
  wire :tlb_data_write_en_106
  wire :tlb_data_write_addr_106, width: 32
  wire :tlb_data_write_en_107
  wire :tlb_data_write_addr_107, width: 32
  wire :tlb_data_write_en_108
  wire :tlb_data_write_addr_108, width: 32
  wire :tlb_data_write_en_109
  wire :tlb_data_write_addr_109, width: 32
  wire :tlb_data_write_en_110
  wire :tlb_data_write_addr_110, width: 32
  wire :tlb_data_write_en_111
  wire :tlb_data_write_addr_111, width: 32
  wire :tlb_data_write_en_112
  wire :tlb_data_write_addr_112, width: 32
  wire :tlb_data_write_en_113
  wire :tlb_data_write_addr_113, width: 32
  wire :tlb_data_write_en_114
  wire :tlb_data_write_addr_114, width: 32
  wire :tlb_data_write_en_115
  wire :tlb_data_write_addr_115, width: 32
  wire :tlb_data_write_en_116
  wire :tlb_data_write_addr_116, width: 32
  wire :tlb_data_write_en_117
  wire :tlb_data_write_addr_117, width: 32
  wire :tlb_data_write_en_118
  wire :tlb_data_write_addr_118, width: 32
  wire :tlb_data_write_en_119
  wire :tlb_data_write_addr_119, width: 32
  wire :tlb_data_write_en_120
  wire :tlb_data_write_addr_120, width: 32
  wire :tlb_data_write_en_121
  wire :tlb_data_write_addr_121, width: 32
  wire :tlb_data_write_en_122
  wire :tlb_data_write_addr_122, width: 32
  wire :tlb_data_write_en_123
  wire :tlb_data_write_addr_123, width: 32
  wire :tlb_data_write_en_124
  wire :tlb_data_write_addr_124, width: 32
  wire :tlb_data_write_en_125
  wire :tlb_data_write_addr_125, width: 32
  wire :tlb_data_write_en_126
  wire :tlb_data_write_addr_126, width: 32
  wire :tlb_data_write_en_127
  wire :tlb_data_write_addr_127, width: 32
  wire :tlb_data_write_en_128
  wire :tlb_data_write_addr_128, width: 32
  wire :pa_1_0, width: 2
  wire :pa_4_2, width: 3
  wire :pa_10_5, width: 6
  wire :pa_16_11, width: 6
  wire :pa_28_17, width: 12

  memory :tlb_data, depth: 128, width: 38, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en,
             addr: :tlb_data_write_addr, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_2,
             addr: :tlb_data_write_addr_2, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_3,
             addr: :tlb_data_write_addr_3, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_4,
             addr: :tlb_data_write_addr_4, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_5,
             addr: :tlb_data_write_addr_5, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_6,
             addr: :tlb_data_write_addr_6, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_7,
             addr: :tlb_data_write_addr_7, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_8,
             addr: :tlb_data_write_addr_8, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_9,
             addr: :tlb_data_write_addr_9, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_10,
             addr: :tlb_data_write_addr_10, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_11,
             addr: :tlb_data_write_addr_11, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_12,
             addr: :tlb_data_write_addr_12, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_13,
             addr: :tlb_data_write_addr_13, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_14,
             addr: :tlb_data_write_addr_14, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_15,
             addr: :tlb_data_write_addr_15, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_16,
             addr: :tlb_data_write_addr_16, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_17,
             addr: :tlb_data_write_addr_17, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_18,
             addr: :tlb_data_write_addr_18, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_19,
             addr: :tlb_data_write_addr_19, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_20,
             addr: :tlb_data_write_addr_20, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_21,
             addr: :tlb_data_write_addr_21, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_22,
             addr: :tlb_data_write_addr_22, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_23,
             addr: :tlb_data_write_addr_23, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_24,
             addr: :tlb_data_write_addr_24, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_25,
             addr: :tlb_data_write_addr_25, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_26,
             addr: :tlb_data_write_addr_26, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_27,
             addr: :tlb_data_write_addr_27, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_28,
             addr: :tlb_data_write_addr_28, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_29,
             addr: :tlb_data_write_addr_29, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_30,
             addr: :tlb_data_write_addr_30, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_31,
             addr: :tlb_data_write_addr_31, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_32,
             addr: :tlb_data_write_addr_32, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_33,
             addr: :tlb_data_write_addr_33, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_34,
             addr: :tlb_data_write_addr_34, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_35,
             addr: :tlb_data_write_addr_35, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_36,
             addr: :tlb_data_write_addr_36, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_37,
             addr: :tlb_data_write_addr_37, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_38,
             addr: :tlb_data_write_addr_38, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_39,
             addr: :tlb_data_write_addr_39, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_40,
             addr: :tlb_data_write_addr_40, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_41,
             addr: :tlb_data_write_addr_41, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_42,
             addr: :tlb_data_write_addr_42, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_43,
             addr: :tlb_data_write_addr_43, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_44,
             addr: :tlb_data_write_addr_44, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_45,
             addr: :tlb_data_write_addr_45, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_46,
             addr: :tlb_data_write_addr_46, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_47,
             addr: :tlb_data_write_addr_47, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_48,
             addr: :tlb_data_write_addr_48, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_49,
             addr: :tlb_data_write_addr_49, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_50,
             addr: :tlb_data_write_addr_50, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_51,
             addr: :tlb_data_write_addr_51, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_52,
             addr: :tlb_data_write_addr_52, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_53,
             addr: :tlb_data_write_addr_53, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_54,
             addr: :tlb_data_write_addr_54, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_55,
             addr: :tlb_data_write_addr_55, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_56,
             addr: :tlb_data_write_addr_56, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_57,
             addr: :tlb_data_write_addr_57, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_58,
             addr: :tlb_data_write_addr_58, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_59,
             addr: :tlb_data_write_addr_59, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_60,
             addr: :tlb_data_write_addr_60, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_61,
             addr: :tlb_data_write_addr_61, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_62,
             addr: :tlb_data_write_addr_62, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_63,
             addr: :tlb_data_write_addr_63, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_64,
             addr: :tlb_data_write_addr_64, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_65,
             addr: :tlb_data_write_addr_65, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_66,
             addr: :tlb_data_write_addr_66, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_67,
             addr: :tlb_data_write_addr_67, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_68,
             addr: :tlb_data_write_addr_68, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_69,
             addr: :tlb_data_write_addr_69, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_70,
             addr: :tlb_data_write_addr_70, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_71,
             addr: :tlb_data_write_addr_71, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_72,
             addr: :tlb_data_write_addr_72, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_73,
             addr: :tlb_data_write_addr_73, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_74,
             addr: :tlb_data_write_addr_74, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_75,
             addr: :tlb_data_write_addr_75, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_76,
             addr: :tlb_data_write_addr_76, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_77,
             addr: :tlb_data_write_addr_77, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_78,
             addr: :tlb_data_write_addr_78, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_79,
             addr: :tlb_data_write_addr_79, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_80,
             addr: :tlb_data_write_addr_80, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_81,
             addr: :tlb_data_write_addr_81, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_82,
             addr: :tlb_data_write_addr_82, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_83,
             addr: :tlb_data_write_addr_83, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_84,
             addr: :tlb_data_write_addr_84, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_85,
             addr: :tlb_data_write_addr_85, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_86,
             addr: :tlb_data_write_addr_86, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_87,
             addr: :tlb_data_write_addr_87, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_88,
             addr: :tlb_data_write_addr_88, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_89,
             addr: :tlb_data_write_addr_89, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_90,
             addr: :tlb_data_write_addr_90, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_91,
             addr: :tlb_data_write_addr_91, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_92,
             addr: :tlb_data_write_addr_92, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_93,
             addr: :tlb_data_write_addr_93, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_94,
             addr: :tlb_data_write_addr_94, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_95,
             addr: :tlb_data_write_addr_95, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_96,
             addr: :tlb_data_write_addr_96, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_97,
             addr: :tlb_data_write_addr_97, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_98,
             addr: :tlb_data_write_addr_98, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_99,
             addr: :tlb_data_write_addr_99, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_100,
             addr: :tlb_data_write_addr_100, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_101,
             addr: :tlb_data_write_addr_101, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_102,
             addr: :tlb_data_write_addr_102, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_103,
             addr: :tlb_data_write_addr_103, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_104,
             addr: :tlb_data_write_addr_104, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_105,
             addr: :tlb_data_write_addr_105, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_106,
             addr: :tlb_data_write_addr_106, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_107,
             addr: :tlb_data_write_addr_107, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_108,
             addr: :tlb_data_write_addr_108, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_109,
             addr: :tlb_data_write_addr_109, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_110,
             addr: :tlb_data_write_addr_110, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_111,
             addr: :tlb_data_write_addr_111, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_112,
             addr: :tlb_data_write_addr_112, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_113,
             addr: :tlb_data_write_addr_113, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_114,
             addr: :tlb_data_write_addr_114, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_115,
             addr: :tlb_data_write_addr_115, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_116,
             addr: :tlb_data_write_addr_116, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_117,
             addr: :tlb_data_write_addr_117, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_118,
             addr: :tlb_data_write_addr_118, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_119,
             addr: :tlb_data_write_addr_119, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_120,
             addr: :tlb_data_write_addr_120, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_121,
             addr: :tlb_data_write_addr_121, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_122,
             addr: :tlb_data_write_addr_122, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_123,
             addr: :tlb_data_write_addr_123, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_124,
             addr: :tlb_data_write_addr_124, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_125,
             addr: :tlb_data_write_addr_125, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_126,
             addr: :tlb_data_write_addr_126, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_127,
             addr: :tlb_data_write_addr_127, data: :tte_data
  sync_write :tlb_data, clock: :l1clk_n, enable: :tlb_data_write_en_128,
             addr: :tlb_data_write_addr_128, data: :tte_data

  behavior do
    _encoded_rwl_1 = cat(
      ram_rwl[127..120], ram_rwl[111..104], ram_rwl[95..88], ram_rwl[79..72], ram_rwl[63..56],
      ram_rwl[47..40], ram_rwl[31..24], ram_rwl[15..8]
    )
    _encoded_rwl_2 = cat(
      ram_rwl[127..124], ram_rwl[119..116], ram_rwl[111..108], ram_rwl[103..100], ram_rwl[95..92],
      ram_rwl[87..84], ram_rwl[79..76], ram_rwl[71..68], ram_rwl[63..60], ram_rwl[55..52],
      ram_rwl[47..44], ram_rwl[39..36], ram_rwl[31..28], ram_rwl[23..20], ram_rwl[15..12],
      ram_rwl[7..4]
    )
    _encoded_rwl_3 = cat(
      ram_rwl[127..126], ram_rwl[123..122], ram_rwl[119..118], ram_rwl[115..114], ram_rwl[111..110],
      ram_rwl[107..106], ram_rwl[103..102], ram_rwl[99..98], ram_rwl[95..94], ram_rwl[91..90],
      ram_rwl[87..86], ram_rwl[83..82], ram_rwl[79..78], ram_rwl[75..74], ram_rwl[71..70],
      ram_rwl[67..66], ram_rwl[63..62], ram_rwl[59..58], ram_rwl[55..54], ram_rwl[51..50],
      ram_rwl[47..46], ram_rwl[43..42], ram_rwl[39..38], ram_rwl[35..34], ram_rwl[31..30],
      ram_rwl[27..26], ram_rwl[23..22], ram_rwl[19..18], ram_rwl[15..14], ram_rwl[11..10],
      ram_rwl[7..6], ram_rwl[3..2]
    )
    _encoded_rwl_4 = cat(
      ram_rwl[127], ram_rwl[125], ram_rwl[123], ram_rwl[121], ram_rwl[119], ram_rwl[117],
      ram_rwl[115], ram_rwl[113], ram_rwl[111], ram_rwl[109], ram_rwl[107], ram_rwl[105],
      ram_rwl[103], ram_rwl[101], ram_rwl[99], ram_rwl[97], ram_rwl[95], ram_rwl[93], ram_rwl[91],
      ram_rwl[89], ram_rwl[87], ram_rwl[85], ram_rwl[83], ram_rwl[81], ram_rwl[79], ram_rwl[77],
      ram_rwl[75], ram_rwl[73], ram_rwl[71], ram_rwl[69], ram_rwl[67], ram_rwl[65], ram_rwl[63],
      ram_rwl[61], ram_rwl[59], ram_rwl[57], ram_rwl[55], ram_rwl[53], ram_rwl[51], ram_rwl[49],
      ram_rwl[47], ram_rwl[45], ram_rwl[43], ram_rwl[41], ram_rwl[39], ram_rwl[37], ram_rwl[35],
      ram_rwl[33], ram_rwl[31], ram_rwl[29], ram_rwl[27], ram_rwl[25], ram_rwl[23], ram_rwl[21],
      ram_rwl[19], ram_rwl[17], ram_rwl[15], ram_rwl[13], ram_rwl[11], ram_rwl[9], ram_rwl[7],
      ram_rwl[5], ram_rwl[3], ram_rwl[1]
    )
    encoded_rwl <= cat(
      reduce_or(ram_rwl[127..64]), reduce_or(cat(ram_rwl[127..96], ram_rwl[63..32])),
      reduce_or(cat(ram_rwl[127..112], ram_rwl[95..80], ram_rwl[63..48], ram_rwl[31..16])),
      reduce_or(_encoded_rwl_1), reduce_or(_encoded_rwl_2), reduce_or(_encoded_rwl_3),
      reduce_or(_encoded_rwl_4)
    )
    any_wwl <= reduce_or(ram_wwl)
    any_rwl <= reduce_or(ram_rwl)
    _rd_tte_data_5 = (((any_rwl & (~any_wwl)) & (~force_data_to_x)).replicate(38) & mem_read_expr(:tlb_data, encoded_rwl, width: 38))
    rd_tte_data <= ((_rd_tte_data_5 | lit(0, width: 1).replicate(38)) | lit(0, width: 1).replicate(38))
    tte_pa <= cat(rd_tte_data[35..24], rd_tte_data[23..18], rd_tte_data[16..11], rd_tte_data[9..7])
    l1clk_n <= (~l1clk)
    tlb_data_write_en <= ram_wwl[0]
    tlb_data_write_addr <= lit(0, width: 32)
    tlb_data_write_en_2 <= ram_wwl[1]
    tlb_data_write_addr_2 <= lit(1, width: 32)
    tlb_data_write_en_3 <= ram_wwl[2]
    tlb_data_write_addr_3 <= lit(2, width: 32)
    tlb_data_write_en_4 <= ram_wwl[3]
    tlb_data_write_addr_4 <= lit(3, width: 32)
    tlb_data_write_en_5 <= ram_wwl[4]
    tlb_data_write_addr_5 <= lit(4, width: 32)
    tlb_data_write_en_6 <= ram_wwl[5]
    tlb_data_write_addr_6 <= lit(5, width: 32)
    tlb_data_write_en_7 <= ram_wwl[6]
    tlb_data_write_addr_7 <= lit(6, width: 32)
    tlb_data_write_en_8 <= ram_wwl[7]
    tlb_data_write_addr_8 <= lit(7, width: 32)
    tlb_data_write_en_9 <= ram_wwl[8]
    tlb_data_write_addr_9 <= lit(8, width: 32)
    tlb_data_write_en_10 <= ram_wwl[9]
    tlb_data_write_addr_10 <= lit(9, width: 32)
    tlb_data_write_en_11 <= ram_wwl[10]
    tlb_data_write_addr_11 <= lit(10, width: 32)
    tlb_data_write_en_12 <= ram_wwl[11]
    tlb_data_write_addr_12 <= lit(11, width: 32)
    tlb_data_write_en_13 <= ram_wwl[12]
    tlb_data_write_addr_13 <= lit(12, width: 32)
    tlb_data_write_en_14 <= ram_wwl[13]
    tlb_data_write_addr_14 <= lit(13, width: 32)
    tlb_data_write_en_15 <= ram_wwl[14]
    tlb_data_write_addr_15 <= lit(14, width: 32)
    tlb_data_write_en_16 <= ram_wwl[15]
    tlb_data_write_addr_16 <= lit(15, width: 32)
    tlb_data_write_en_17 <= ram_wwl[16]
    tlb_data_write_addr_17 <= lit(16, width: 32)
    tlb_data_write_en_18 <= ram_wwl[17]
    tlb_data_write_addr_18 <= lit(17, width: 32)
    tlb_data_write_en_19 <= ram_wwl[18]
    tlb_data_write_addr_19 <= lit(18, width: 32)
    tlb_data_write_en_20 <= ram_wwl[19]
    tlb_data_write_addr_20 <= lit(19, width: 32)
    tlb_data_write_en_21 <= ram_wwl[20]
    tlb_data_write_addr_21 <= lit(20, width: 32)
    tlb_data_write_en_22 <= ram_wwl[21]
    tlb_data_write_addr_22 <= lit(21, width: 32)
    tlb_data_write_en_23 <= ram_wwl[22]
    tlb_data_write_addr_23 <= lit(22, width: 32)
    tlb_data_write_en_24 <= ram_wwl[23]
    tlb_data_write_addr_24 <= lit(23, width: 32)
    tlb_data_write_en_25 <= ram_wwl[24]
    tlb_data_write_addr_25 <= lit(24, width: 32)
    tlb_data_write_en_26 <= ram_wwl[25]
    tlb_data_write_addr_26 <= lit(25, width: 32)
    tlb_data_write_en_27 <= ram_wwl[26]
    tlb_data_write_addr_27 <= lit(26, width: 32)
    tlb_data_write_en_28 <= ram_wwl[27]
    tlb_data_write_addr_28 <= lit(27, width: 32)
    tlb_data_write_en_29 <= ram_wwl[28]
    tlb_data_write_addr_29 <= lit(28, width: 32)
    tlb_data_write_en_30 <= ram_wwl[29]
    tlb_data_write_addr_30 <= lit(29, width: 32)
    tlb_data_write_en_31 <= ram_wwl[30]
    tlb_data_write_addr_31 <= lit(30, width: 32)
    tlb_data_write_en_32 <= ram_wwl[31]
    tlb_data_write_addr_32 <= lit(31, width: 32)
    tlb_data_write_en_33 <= ram_wwl[32]
    tlb_data_write_addr_33 <= lit(32, width: 32)
    tlb_data_write_en_34 <= ram_wwl[33]
    tlb_data_write_addr_34 <= lit(33, width: 32)
    tlb_data_write_en_35 <= ram_wwl[34]
    tlb_data_write_addr_35 <= lit(34, width: 32)
    tlb_data_write_en_36 <= ram_wwl[35]
    tlb_data_write_addr_36 <= lit(35, width: 32)
    tlb_data_write_en_37 <= ram_wwl[36]
    tlb_data_write_addr_37 <= lit(36, width: 32)
    tlb_data_write_en_38 <= ram_wwl[37]
    tlb_data_write_addr_38 <= lit(37, width: 32)
    tlb_data_write_en_39 <= ram_wwl[38]
    tlb_data_write_addr_39 <= lit(38, width: 32)
    tlb_data_write_en_40 <= ram_wwl[39]
    tlb_data_write_addr_40 <= lit(39, width: 32)
    tlb_data_write_en_41 <= ram_wwl[40]
    tlb_data_write_addr_41 <= lit(40, width: 32)
    tlb_data_write_en_42 <= ram_wwl[41]
    tlb_data_write_addr_42 <= lit(41, width: 32)
    tlb_data_write_en_43 <= ram_wwl[42]
    tlb_data_write_addr_43 <= lit(42, width: 32)
    tlb_data_write_en_44 <= ram_wwl[43]
    tlb_data_write_addr_44 <= lit(43, width: 32)
    tlb_data_write_en_45 <= ram_wwl[44]
    tlb_data_write_addr_45 <= lit(44, width: 32)
    tlb_data_write_en_46 <= ram_wwl[45]
    tlb_data_write_addr_46 <= lit(45, width: 32)
    tlb_data_write_en_47 <= ram_wwl[46]
    tlb_data_write_addr_47 <= lit(46, width: 32)
    tlb_data_write_en_48 <= ram_wwl[47]
    tlb_data_write_addr_48 <= lit(47, width: 32)
    tlb_data_write_en_49 <= ram_wwl[48]
    tlb_data_write_addr_49 <= lit(48, width: 32)
    tlb_data_write_en_50 <= ram_wwl[49]
    tlb_data_write_addr_50 <= lit(49, width: 32)
    tlb_data_write_en_51 <= ram_wwl[50]
    tlb_data_write_addr_51 <= lit(50, width: 32)
    tlb_data_write_en_52 <= ram_wwl[51]
    tlb_data_write_addr_52 <= lit(51, width: 32)
    tlb_data_write_en_53 <= ram_wwl[52]
    tlb_data_write_addr_53 <= lit(52, width: 32)
    tlb_data_write_en_54 <= ram_wwl[53]
    tlb_data_write_addr_54 <= lit(53, width: 32)
    tlb_data_write_en_55 <= ram_wwl[54]
    tlb_data_write_addr_55 <= lit(54, width: 32)
    tlb_data_write_en_56 <= ram_wwl[55]
    tlb_data_write_addr_56 <= lit(55, width: 32)
    tlb_data_write_en_57 <= ram_wwl[56]
    tlb_data_write_addr_57 <= lit(56, width: 32)
    tlb_data_write_en_58 <= ram_wwl[57]
    tlb_data_write_addr_58 <= lit(57, width: 32)
    tlb_data_write_en_59 <= ram_wwl[58]
    tlb_data_write_addr_59 <= lit(58, width: 32)
    tlb_data_write_en_60 <= ram_wwl[59]
    tlb_data_write_addr_60 <= lit(59, width: 32)
    tlb_data_write_en_61 <= ram_wwl[60]
    tlb_data_write_addr_61 <= lit(60, width: 32)
    tlb_data_write_en_62 <= ram_wwl[61]
    tlb_data_write_addr_62 <= lit(61, width: 32)
    tlb_data_write_en_63 <= ram_wwl[62]
    tlb_data_write_addr_63 <= lit(62, width: 32)
    tlb_data_write_en_64 <= ram_wwl[63]
    tlb_data_write_addr_64 <= lit(63, width: 32)
    tlb_data_write_en_65 <= ram_wwl[64]
    tlb_data_write_addr_65 <= lit(64, width: 32)
    tlb_data_write_en_66 <= ram_wwl[65]
    tlb_data_write_addr_66 <= lit(65, width: 32)
    tlb_data_write_en_67 <= ram_wwl[66]
    tlb_data_write_addr_67 <= lit(66, width: 32)
    tlb_data_write_en_68 <= ram_wwl[67]
    tlb_data_write_addr_68 <= lit(67, width: 32)
    tlb_data_write_en_69 <= ram_wwl[68]
    tlb_data_write_addr_69 <= lit(68, width: 32)
    tlb_data_write_en_70 <= ram_wwl[69]
    tlb_data_write_addr_70 <= lit(69, width: 32)
    tlb_data_write_en_71 <= ram_wwl[70]
    tlb_data_write_addr_71 <= lit(70, width: 32)
    tlb_data_write_en_72 <= ram_wwl[71]
    tlb_data_write_addr_72 <= lit(71, width: 32)
    tlb_data_write_en_73 <= ram_wwl[72]
    tlb_data_write_addr_73 <= lit(72, width: 32)
    tlb_data_write_en_74 <= ram_wwl[73]
    tlb_data_write_addr_74 <= lit(73, width: 32)
    tlb_data_write_en_75 <= ram_wwl[74]
    tlb_data_write_addr_75 <= lit(74, width: 32)
    tlb_data_write_en_76 <= ram_wwl[75]
    tlb_data_write_addr_76 <= lit(75, width: 32)
    tlb_data_write_en_77 <= ram_wwl[76]
    tlb_data_write_addr_77 <= lit(76, width: 32)
    tlb_data_write_en_78 <= ram_wwl[77]
    tlb_data_write_addr_78 <= lit(77, width: 32)
    tlb_data_write_en_79 <= ram_wwl[78]
    tlb_data_write_addr_79 <= lit(78, width: 32)
    tlb_data_write_en_80 <= ram_wwl[79]
    tlb_data_write_addr_80 <= lit(79, width: 32)
    tlb_data_write_en_81 <= ram_wwl[80]
    tlb_data_write_addr_81 <= lit(80, width: 32)
    tlb_data_write_en_82 <= ram_wwl[81]
    tlb_data_write_addr_82 <= lit(81, width: 32)
    tlb_data_write_en_83 <= ram_wwl[82]
    tlb_data_write_addr_83 <= lit(82, width: 32)
    tlb_data_write_en_84 <= ram_wwl[83]
    tlb_data_write_addr_84 <= lit(83, width: 32)
    tlb_data_write_en_85 <= ram_wwl[84]
    tlb_data_write_addr_85 <= lit(84, width: 32)
    tlb_data_write_en_86 <= ram_wwl[85]
    tlb_data_write_addr_86 <= lit(85, width: 32)
    tlb_data_write_en_87 <= ram_wwl[86]
    tlb_data_write_addr_87 <= lit(86, width: 32)
    tlb_data_write_en_88 <= ram_wwl[87]
    tlb_data_write_addr_88 <= lit(87, width: 32)
    tlb_data_write_en_89 <= ram_wwl[88]
    tlb_data_write_addr_89 <= lit(88, width: 32)
    tlb_data_write_en_90 <= ram_wwl[89]
    tlb_data_write_addr_90 <= lit(89, width: 32)
    tlb_data_write_en_91 <= ram_wwl[90]
    tlb_data_write_addr_91 <= lit(90, width: 32)
    tlb_data_write_en_92 <= ram_wwl[91]
    tlb_data_write_addr_92 <= lit(91, width: 32)
    tlb_data_write_en_93 <= ram_wwl[92]
    tlb_data_write_addr_93 <= lit(92, width: 32)
    tlb_data_write_en_94 <= ram_wwl[93]
    tlb_data_write_addr_94 <= lit(93, width: 32)
    tlb_data_write_en_95 <= ram_wwl[94]
    tlb_data_write_addr_95 <= lit(94, width: 32)
    tlb_data_write_en_96 <= ram_wwl[95]
    tlb_data_write_addr_96 <= lit(95, width: 32)
    tlb_data_write_en_97 <= ram_wwl[96]
    tlb_data_write_addr_97 <= lit(96, width: 32)
    tlb_data_write_en_98 <= ram_wwl[97]
    tlb_data_write_addr_98 <= lit(97, width: 32)
    tlb_data_write_en_99 <= ram_wwl[98]
    tlb_data_write_addr_99 <= lit(98, width: 32)
    tlb_data_write_en_100 <= ram_wwl[99]
    tlb_data_write_addr_100 <= lit(99, width: 32)
    tlb_data_write_en_101 <= ram_wwl[100]
    tlb_data_write_addr_101 <= lit(100, width: 32)
    tlb_data_write_en_102 <= ram_wwl[101]
    tlb_data_write_addr_102 <= lit(101, width: 32)
    tlb_data_write_en_103 <= ram_wwl[102]
    tlb_data_write_addr_103 <= lit(102, width: 32)
    tlb_data_write_en_104 <= ram_wwl[103]
    tlb_data_write_addr_104 <= lit(103, width: 32)
    tlb_data_write_en_105 <= ram_wwl[104]
    tlb_data_write_addr_105 <= lit(104, width: 32)
    tlb_data_write_en_106 <= ram_wwl[105]
    tlb_data_write_addr_106 <= lit(105, width: 32)
    tlb_data_write_en_107 <= ram_wwl[106]
    tlb_data_write_addr_107 <= lit(106, width: 32)
    tlb_data_write_en_108 <= ram_wwl[107]
    tlb_data_write_addr_108 <= lit(107, width: 32)
    tlb_data_write_en_109 <= ram_wwl[108]
    tlb_data_write_addr_109 <= lit(108, width: 32)
    tlb_data_write_en_110 <= ram_wwl[109]
    tlb_data_write_addr_110 <= lit(109, width: 32)
    tlb_data_write_en_111 <= ram_wwl[110]
    tlb_data_write_addr_111 <= lit(110, width: 32)
    tlb_data_write_en_112 <= ram_wwl[111]
    tlb_data_write_addr_112 <= lit(111, width: 32)
    tlb_data_write_en_113 <= ram_wwl[112]
    tlb_data_write_addr_113 <= lit(112, width: 32)
    tlb_data_write_en_114 <= ram_wwl[113]
    tlb_data_write_addr_114 <= lit(113, width: 32)
    tlb_data_write_en_115 <= ram_wwl[114]
    tlb_data_write_addr_115 <= lit(114, width: 32)
    tlb_data_write_en_116 <= ram_wwl[115]
    tlb_data_write_addr_116 <= lit(115, width: 32)
    tlb_data_write_en_117 <= ram_wwl[116]
    tlb_data_write_addr_117 <= lit(116, width: 32)
    tlb_data_write_en_118 <= ram_wwl[117]
    tlb_data_write_addr_118 <= lit(117, width: 32)
    tlb_data_write_en_119 <= ram_wwl[118]
    tlb_data_write_addr_119 <= lit(118, width: 32)
    tlb_data_write_en_120 <= ram_wwl[119]
    tlb_data_write_addr_120 <= lit(119, width: 32)
    tlb_data_write_en_121 <= ram_wwl[120]
    tlb_data_write_addr_121 <= lit(120, width: 32)
    tlb_data_write_en_122 <= ram_wwl[121]
    tlb_data_write_addr_122 <= lit(121, width: 32)
    tlb_data_write_en_123 <= ram_wwl[122]
    tlb_data_write_addr_123 <= lit(122, width: 32)
    tlb_data_write_en_124 <= ram_wwl[123]
    tlb_data_write_addr_124 <= lit(123, width: 32)
    tlb_data_write_en_125 <= ram_wwl[124]
    tlb_data_write_addr_125 <= lit(124, width: 32)
    tlb_data_write_en_126 <= ram_wwl[125]
    tlb_data_write_addr_126 <= lit(125, width: 32)
    tlb_data_write_en_127 <= ram_wwl[126]
    tlb_data_write_addr_127 <= lit(126, width: 32)
    tlb_data_write_en_128 <= ram_wwl[127]
    tlb_data_write_addr_128 <= lit(127, width: 32)
    pa_1_0 <= va[1..0]
    pa_4_2 <= mux((((~rd_tte_data[6]) & tlb_cam_flopped) & (~tlb_bypass)), tte_pa[2..0], va[4..2])
    pa_10_5 <= mux((((~rd_tte_data[10]) & tlb_cam_flopped) & (~tlb_bypass)), tte_pa[8..3], va[10..5])
    pa_16_11 <= mux((((~rd_tte_data[17]) & tlb_cam_flopped) & (~tlb_bypass)), tte_pa[14..9], va[16..11])
    pa_28_17 <= mux((tlb_cam_flopped & (~tlb_bypass)), tte_pa[26..15], va[28..17])
    pa <= cat(pa_28_17, pa_16_11, pa_10_5, pa_4_2, pa_1_0)
  end
end
