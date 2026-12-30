# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_cnt_lead0_53b.v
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

# design/sys/iop/fpu/rtl/fpu_cnt_lead0_53b.v:27 (fixed configuration)
class FpuCntLead053b < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_cnt_lead0_53b"
  end

  input :din, width: 53
  output :lead0, width: 6

  wire :din_52_49_eq_0
  wire :din_52_51_eq_0
  wire :lead0_52_49_0
  wire :din_48_45_eq_0
  wire :din_48_47_eq_0
  wire :lead0_48_45_0
  wire :din_44_41_eq_0
  wire :din_44_43_eq_0
  wire :lead0_44_41_0
  wire :din_40_37_eq_0
  wire :din_40_39_eq_0
  wire :lead0_40_37_0
  wire :din_36_33_eq_0
  wire :din_36_35_eq_0
  wire :lead0_36_33_0
  wire :din_32_29_eq_0
  wire :din_32_31_eq_0
  wire :lead0_32_29_0
  wire :din_28_25_eq_0
  wire :din_28_27_eq_0
  wire :lead0_28_25_0
  wire :din_24_21_eq_0
  wire :din_24_23_eq_0
  wire :lead0_24_21_0
  wire :din_20_17_eq_0
  wire :din_20_19_eq_0
  wire :lead0_20_17_0
  wire :din_16_13_eq_0
  wire :din_16_15_eq_0
  wire :lead0_16_13_0
  wire :din_12_9_eq_0
  wire :din_12_11_eq_0
  wire :lead0_12_9_0
  wire :din_8_5_eq_0
  wire :din_8_7_eq_0
  wire :lead0_8_5_0
  wire :din_4_1_eq_0
  wire :din_4_3_eq_0
  wire :lead0_4_1_0
  wire :lead0_0_0
  wire :din_52_45_eq_0
  wire :lead0_52_45_1
  wire :lead0_52_45_0
  wire :din_44_37_eq_0
  wire :lead0_44_37_1
  wire :lead0_44_37_0
  wire :din_36_29_eq_0
  wire :lead0_36_29_1
  wire :lead0_36_29_0
  wire :din_28_21_eq_0
  wire :lead0_28_21_1
  wire :lead0_28_21_0
  wire :din_20_13_eq_0
  wire :lead0_20_13_1
  wire :lead0_20_13_0
  wire :din_12_5_eq_0
  wire :lead0_12_5_1
  wire :lead0_12_5_0
  wire :lead0_4_0_1
  wire :lead0_4_0_0
  wire :din_52_37_eq_0
  wire :lead0_52_37_2
  wire :lead0_52_37_1
  wire :lead0_52_37_0
  wire :din_36_21_eq_0
  wire :lead0_36_21_2
  wire :lead0_36_21_1
  wire :lead0_36_21_0
  wire :din_20_5_eq_0
  wire :lead0_20_5_2
  wire :lead0_20_5_1
  wire :lead0_20_5_0
  wire :lead0_4_0_2
  wire :din_52_21_eq_0
  wire :lead0_52_21_3
  wire :lead0_52_21_2
  wire :lead0_52_21_1
  wire :lead0_52_21_0
  wire :lead0_20_0_3
  wire :lead0_20_0_2
  wire :lead0_20_0_1
  wire :lead0_20_0_0
  wire :lead0_5
  wire :lead0_4
  wire :lead0_3
  wire :lead0_2
  wire :lead0_1
  wire :lead0_0
  wire :i_fpu_cnt_lead0_lvl1_52_49_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_48_45_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_44_41_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_40_37_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_36_33_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_32_29_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_28_25_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_24_21_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_20_17_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_16_13_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_12_9_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_8_5_din, width: 4
  wire :i_fpu_cnt_lead0_lvl1_4_1_din, width: 4
  wire :i_fpu_cnt_lead0_lvl4_20_0_din_15_0_eq_0
  wire :i_fpu_cnt_lead0_lvl4_20_0_din_15_8_eq_0

  instance :i_fpu_cnt_lead0_lvl1_52_49, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_52_49_din => [:i_fpu_cnt_lead0_lvl1_52_49, :din]
  port [:i_fpu_cnt_lead0_lvl1_52_49, :din_3_0_eq_0] => :din_52_49_eq_0
  port [:i_fpu_cnt_lead0_lvl1_52_49, :din_3_2_eq_0] => :din_52_51_eq_0
  port [:i_fpu_cnt_lead0_lvl1_52_49, :lead0_4b_0] => :lead0_52_49_0

  instance :i_fpu_cnt_lead0_lvl1_48_45, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_48_45_din => [:i_fpu_cnt_lead0_lvl1_48_45, :din]
  port [:i_fpu_cnt_lead0_lvl1_48_45, :din_3_0_eq_0] => :din_48_45_eq_0
  port [:i_fpu_cnt_lead0_lvl1_48_45, :din_3_2_eq_0] => :din_48_47_eq_0
  port [:i_fpu_cnt_lead0_lvl1_48_45, :lead0_4b_0] => :lead0_48_45_0

  instance :i_fpu_cnt_lead0_lvl1_44_41, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_44_41_din => [:i_fpu_cnt_lead0_lvl1_44_41, :din]
  port [:i_fpu_cnt_lead0_lvl1_44_41, :din_3_0_eq_0] => :din_44_41_eq_0
  port [:i_fpu_cnt_lead0_lvl1_44_41, :din_3_2_eq_0] => :din_44_43_eq_0
  port [:i_fpu_cnt_lead0_lvl1_44_41, :lead0_4b_0] => :lead0_44_41_0

  instance :i_fpu_cnt_lead0_lvl1_40_37, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_40_37_din => [:i_fpu_cnt_lead0_lvl1_40_37, :din]
  port [:i_fpu_cnt_lead0_lvl1_40_37, :din_3_0_eq_0] => :din_40_37_eq_0
  port [:i_fpu_cnt_lead0_lvl1_40_37, :din_3_2_eq_0] => :din_40_39_eq_0
  port [:i_fpu_cnt_lead0_lvl1_40_37, :lead0_4b_0] => :lead0_40_37_0

  instance :i_fpu_cnt_lead0_lvl1_36_33, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_36_33_din => [:i_fpu_cnt_lead0_lvl1_36_33, :din]
  port [:i_fpu_cnt_lead0_lvl1_36_33, :din_3_0_eq_0] => :din_36_33_eq_0
  port [:i_fpu_cnt_lead0_lvl1_36_33, :din_3_2_eq_0] => :din_36_35_eq_0
  port [:i_fpu_cnt_lead0_lvl1_36_33, :lead0_4b_0] => :lead0_36_33_0

  instance :i_fpu_cnt_lead0_lvl1_32_29, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_32_29_din => [:i_fpu_cnt_lead0_lvl1_32_29, :din]
  port [:i_fpu_cnt_lead0_lvl1_32_29, :din_3_0_eq_0] => :din_32_29_eq_0
  port [:i_fpu_cnt_lead0_lvl1_32_29, :din_3_2_eq_0] => :din_32_31_eq_0
  port [:i_fpu_cnt_lead0_lvl1_32_29, :lead0_4b_0] => :lead0_32_29_0

  instance :i_fpu_cnt_lead0_lvl1_28_25, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_28_25_din => [:i_fpu_cnt_lead0_lvl1_28_25, :din]
  port [:i_fpu_cnt_lead0_lvl1_28_25, :din_3_0_eq_0] => :din_28_25_eq_0
  port [:i_fpu_cnt_lead0_lvl1_28_25, :din_3_2_eq_0] => :din_28_27_eq_0
  port [:i_fpu_cnt_lead0_lvl1_28_25, :lead0_4b_0] => :lead0_28_25_0

  instance :i_fpu_cnt_lead0_lvl1_24_21, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_24_21_din => [:i_fpu_cnt_lead0_lvl1_24_21, :din]
  port [:i_fpu_cnt_lead0_lvl1_24_21, :din_3_0_eq_0] => :din_24_21_eq_0
  port [:i_fpu_cnt_lead0_lvl1_24_21, :din_3_2_eq_0] => :din_24_23_eq_0
  port [:i_fpu_cnt_lead0_lvl1_24_21, :lead0_4b_0] => :lead0_24_21_0

  instance :i_fpu_cnt_lead0_lvl1_20_17, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_20_17_din => [:i_fpu_cnt_lead0_lvl1_20_17, :din]
  port [:i_fpu_cnt_lead0_lvl1_20_17, :din_3_0_eq_0] => :din_20_17_eq_0
  port [:i_fpu_cnt_lead0_lvl1_20_17, :din_3_2_eq_0] => :din_20_19_eq_0
  port [:i_fpu_cnt_lead0_lvl1_20_17, :lead0_4b_0] => :lead0_20_17_0

  instance :i_fpu_cnt_lead0_lvl1_16_13, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_16_13_din => [:i_fpu_cnt_lead0_lvl1_16_13, :din]
  port [:i_fpu_cnt_lead0_lvl1_16_13, :din_3_0_eq_0] => :din_16_13_eq_0
  port [:i_fpu_cnt_lead0_lvl1_16_13, :din_3_2_eq_0] => :din_16_15_eq_0
  port [:i_fpu_cnt_lead0_lvl1_16_13, :lead0_4b_0] => :lead0_16_13_0

  instance :i_fpu_cnt_lead0_lvl1_12_9, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_12_9_din => [:i_fpu_cnt_lead0_lvl1_12_9, :din]
  port [:i_fpu_cnt_lead0_lvl1_12_9, :din_3_0_eq_0] => :din_12_9_eq_0
  port [:i_fpu_cnt_lead0_lvl1_12_9, :din_3_2_eq_0] => :din_12_11_eq_0
  port [:i_fpu_cnt_lead0_lvl1_12_9, :lead0_4b_0] => :lead0_12_9_0

  instance :i_fpu_cnt_lead0_lvl1_8_5, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_8_5_din => [:i_fpu_cnt_lead0_lvl1_8_5, :din]
  port [:i_fpu_cnt_lead0_lvl1_8_5, :din_3_0_eq_0] => :din_8_5_eq_0
  port [:i_fpu_cnt_lead0_lvl1_8_5, :din_3_2_eq_0] => :din_8_7_eq_0
  port [:i_fpu_cnt_lead0_lvl1_8_5, :lead0_4b_0] => :lead0_8_5_0

  instance :i_fpu_cnt_lead0_lvl1_4_1, FpuCntLead0Lvl1
  port :i_fpu_cnt_lead0_lvl1_4_1_din => [:i_fpu_cnt_lead0_lvl1_4_1, :din]
  port [:i_fpu_cnt_lead0_lvl1_4_1, :din_3_0_eq_0] => :din_4_1_eq_0
  port [:i_fpu_cnt_lead0_lvl1_4_1, :din_3_2_eq_0] => :din_4_3_eq_0
  port [:i_fpu_cnt_lead0_lvl1_4_1, :lead0_4b_0] => :lead0_4_1_0

  instance :i_fpu_cnt_lead0_lvl2_52_45, FpuCntLead0Lvl2
  port :din_52_49_eq_0 => [:i_fpu_cnt_lead0_lvl2_52_45, :din_7_4_eq_0]
  port :din_52_51_eq_0 => [:i_fpu_cnt_lead0_lvl2_52_45, :din_7_6_eq_0]
  port :lead0_52_49_0 => [:i_fpu_cnt_lead0_lvl2_52_45, :lead0_4b_0_hi]
  port :din_48_45_eq_0 => [:i_fpu_cnt_lead0_lvl2_52_45, :din_3_0_eq_0]
  port :din_48_47_eq_0 => [:i_fpu_cnt_lead0_lvl2_52_45, :din_3_2_eq_0]
  port :lead0_48_45_0 => [:i_fpu_cnt_lead0_lvl2_52_45, :lead0_4b_0_lo]
  port [:i_fpu_cnt_lead0_lvl2_52_45, :din_7_0_eq_0] => :din_52_45_eq_0
  port [:i_fpu_cnt_lead0_lvl2_52_45, :lead0_8b_1] => :lead0_52_45_1
  port [:i_fpu_cnt_lead0_lvl2_52_45, :lead0_8b_0] => :lead0_52_45_0

  instance :i_fpu_cnt_lead0_lvl2_44_37, FpuCntLead0Lvl2
  port :din_44_41_eq_0 => [:i_fpu_cnt_lead0_lvl2_44_37, :din_7_4_eq_0]
  port :din_44_43_eq_0 => [:i_fpu_cnt_lead0_lvl2_44_37, :din_7_6_eq_0]
  port :lead0_44_41_0 => [:i_fpu_cnt_lead0_lvl2_44_37, :lead0_4b_0_hi]
  port :din_40_37_eq_0 => [:i_fpu_cnt_lead0_lvl2_44_37, :din_3_0_eq_0]
  port :din_40_39_eq_0 => [:i_fpu_cnt_lead0_lvl2_44_37, :din_3_2_eq_0]
  port :lead0_40_37_0 => [:i_fpu_cnt_lead0_lvl2_44_37, :lead0_4b_0_lo]
  port [:i_fpu_cnt_lead0_lvl2_44_37, :din_7_0_eq_0] => :din_44_37_eq_0
  port [:i_fpu_cnt_lead0_lvl2_44_37, :lead0_8b_1] => :lead0_44_37_1
  port [:i_fpu_cnt_lead0_lvl2_44_37, :lead0_8b_0] => :lead0_44_37_0

  instance :i_fpu_cnt_lead0_lvl2_36_29, FpuCntLead0Lvl2
  port :din_36_33_eq_0 => [:i_fpu_cnt_lead0_lvl2_36_29, :din_7_4_eq_0]
  port :din_36_35_eq_0 => [:i_fpu_cnt_lead0_lvl2_36_29, :din_7_6_eq_0]
  port :lead0_36_33_0 => [:i_fpu_cnt_lead0_lvl2_36_29, :lead0_4b_0_hi]
  port :din_32_29_eq_0 => [:i_fpu_cnt_lead0_lvl2_36_29, :din_3_0_eq_0]
  port :din_32_31_eq_0 => [:i_fpu_cnt_lead0_lvl2_36_29, :din_3_2_eq_0]
  port :lead0_32_29_0 => [:i_fpu_cnt_lead0_lvl2_36_29, :lead0_4b_0_lo]
  port [:i_fpu_cnt_lead0_lvl2_36_29, :din_7_0_eq_0] => :din_36_29_eq_0
  port [:i_fpu_cnt_lead0_lvl2_36_29, :lead0_8b_1] => :lead0_36_29_1
  port [:i_fpu_cnt_lead0_lvl2_36_29, :lead0_8b_0] => :lead0_36_29_0

  instance :i_fpu_cnt_lead0_lvl2_28_21, FpuCntLead0Lvl2
  port :din_28_25_eq_0 => [:i_fpu_cnt_lead0_lvl2_28_21, :din_7_4_eq_0]
  port :din_28_27_eq_0 => [:i_fpu_cnt_lead0_lvl2_28_21, :din_7_6_eq_0]
  port :lead0_28_25_0 => [:i_fpu_cnt_lead0_lvl2_28_21, :lead0_4b_0_hi]
  port :din_24_21_eq_0 => [:i_fpu_cnt_lead0_lvl2_28_21, :din_3_0_eq_0]
  port :din_24_23_eq_0 => [:i_fpu_cnt_lead0_lvl2_28_21, :din_3_2_eq_0]
  port :lead0_24_21_0 => [:i_fpu_cnt_lead0_lvl2_28_21, :lead0_4b_0_lo]
  port [:i_fpu_cnt_lead0_lvl2_28_21, :din_7_0_eq_0] => :din_28_21_eq_0
  port [:i_fpu_cnt_lead0_lvl2_28_21, :lead0_8b_1] => :lead0_28_21_1
  port [:i_fpu_cnt_lead0_lvl2_28_21, :lead0_8b_0] => :lead0_28_21_0

  instance :i_fpu_cnt_lead0_lvl2_20_13, FpuCntLead0Lvl2
  port :din_20_17_eq_0 => [:i_fpu_cnt_lead0_lvl2_20_13, :din_7_4_eq_0]
  port :din_20_19_eq_0 => [:i_fpu_cnt_lead0_lvl2_20_13, :din_7_6_eq_0]
  port :lead0_20_17_0 => [:i_fpu_cnt_lead0_lvl2_20_13, :lead0_4b_0_hi]
  port :din_16_13_eq_0 => [:i_fpu_cnt_lead0_lvl2_20_13, :din_3_0_eq_0]
  port :din_16_15_eq_0 => [:i_fpu_cnt_lead0_lvl2_20_13, :din_3_2_eq_0]
  port :lead0_16_13_0 => [:i_fpu_cnt_lead0_lvl2_20_13, :lead0_4b_0_lo]
  port [:i_fpu_cnt_lead0_lvl2_20_13, :din_7_0_eq_0] => :din_20_13_eq_0
  port [:i_fpu_cnt_lead0_lvl2_20_13, :lead0_8b_1] => :lead0_20_13_1
  port [:i_fpu_cnt_lead0_lvl2_20_13, :lead0_8b_0] => :lead0_20_13_0

  instance :i_fpu_cnt_lead0_lvl2_12_5, FpuCntLead0Lvl2
  port :din_12_9_eq_0 => [:i_fpu_cnt_lead0_lvl2_12_5, :din_7_4_eq_0]
  port :din_12_11_eq_0 => [:i_fpu_cnt_lead0_lvl2_12_5, :din_7_6_eq_0]
  port :lead0_12_9_0 => [:i_fpu_cnt_lead0_lvl2_12_5, :lead0_4b_0_hi]
  port :din_8_5_eq_0 => [:i_fpu_cnt_lead0_lvl2_12_5, :din_3_0_eq_0]
  port :din_8_7_eq_0 => [:i_fpu_cnt_lead0_lvl2_12_5, :din_3_2_eq_0]
  port :lead0_8_5_0 => [:i_fpu_cnt_lead0_lvl2_12_5, :lead0_4b_0_lo]
  port [:i_fpu_cnt_lead0_lvl2_12_5, :din_7_0_eq_0] => :din_12_5_eq_0
  port [:i_fpu_cnt_lead0_lvl2_12_5, :lead0_8b_1] => :lead0_12_5_1
  port [:i_fpu_cnt_lead0_lvl2_12_5, :lead0_8b_0] => :lead0_12_5_0

  instance :i_fpu_cnt_lead0_lvl3_52_37, FpuCntLead0Lvl3
  port :din_52_45_eq_0 => [:i_fpu_cnt_lead0_lvl3_52_37, :din_15_8_eq_0]
  port :din_52_49_eq_0 => [:i_fpu_cnt_lead0_lvl3_52_37, :din_15_12_eq_0]
  port :lead0_52_45_1 => [:i_fpu_cnt_lead0_lvl3_52_37, :lead0_8b_1_hi]
  port :lead0_52_45_0 => [:i_fpu_cnt_lead0_lvl3_52_37, :lead0_8b_0_hi]
  port :din_44_37_eq_0 => [:i_fpu_cnt_lead0_lvl3_52_37, :din_7_0_eq_0]
  port :din_44_41_eq_0 => [:i_fpu_cnt_lead0_lvl3_52_37, :din_7_4_eq_0]
  port :lead0_44_37_1 => [:i_fpu_cnt_lead0_lvl3_52_37, :lead0_8b_1_lo]
  port :lead0_44_37_0 => [:i_fpu_cnt_lead0_lvl3_52_37, :lead0_8b_0_lo]
  port [:i_fpu_cnt_lead0_lvl3_52_37, :din_15_0_eq_0] => :din_52_37_eq_0
  port [:i_fpu_cnt_lead0_lvl3_52_37, :lead0_16b_2] => :lead0_52_37_2
  port [:i_fpu_cnt_lead0_lvl3_52_37, :lead0_16b_1] => :lead0_52_37_1
  port [:i_fpu_cnt_lead0_lvl3_52_37, :lead0_16b_0] => :lead0_52_37_0

  instance :i_fpu_cnt_lead0_lvl3_36_21, FpuCntLead0Lvl3
  port :din_36_29_eq_0 => [:i_fpu_cnt_lead0_lvl3_36_21, :din_15_8_eq_0]
  port :din_36_33_eq_0 => [:i_fpu_cnt_lead0_lvl3_36_21, :din_15_12_eq_0]
  port :lead0_36_29_1 => [:i_fpu_cnt_lead0_lvl3_36_21, :lead0_8b_1_hi]
  port :lead0_36_29_0 => [:i_fpu_cnt_lead0_lvl3_36_21, :lead0_8b_0_hi]
  port :din_28_21_eq_0 => [:i_fpu_cnt_lead0_lvl3_36_21, :din_7_0_eq_0]
  port :din_28_25_eq_0 => [:i_fpu_cnt_lead0_lvl3_36_21, :din_7_4_eq_0]
  port :lead0_28_21_1 => [:i_fpu_cnt_lead0_lvl3_36_21, :lead0_8b_1_lo]
  port :lead0_28_21_0 => [:i_fpu_cnt_lead0_lvl3_36_21, :lead0_8b_0_lo]
  port [:i_fpu_cnt_lead0_lvl3_36_21, :din_15_0_eq_0] => :din_36_21_eq_0
  port [:i_fpu_cnt_lead0_lvl3_36_21, :lead0_16b_2] => :lead0_36_21_2
  port [:i_fpu_cnt_lead0_lvl3_36_21, :lead0_16b_1] => :lead0_36_21_1
  port [:i_fpu_cnt_lead0_lvl3_36_21, :lead0_16b_0] => :lead0_36_21_0

  instance :i_fpu_cnt_lead0_lvl3_20_5, FpuCntLead0Lvl3
  port :din_20_13_eq_0 => [:i_fpu_cnt_lead0_lvl3_20_5, :din_15_8_eq_0]
  port :din_20_17_eq_0 => [:i_fpu_cnt_lead0_lvl3_20_5, :din_15_12_eq_0]
  port :lead0_20_13_1 => [:i_fpu_cnt_lead0_lvl3_20_5, :lead0_8b_1_hi]
  port :lead0_20_13_0 => [:i_fpu_cnt_lead0_lvl3_20_5, :lead0_8b_0_hi]
  port :din_12_5_eq_0 => [:i_fpu_cnt_lead0_lvl3_20_5, :din_7_0_eq_0]
  port :din_12_9_eq_0 => [:i_fpu_cnt_lead0_lvl3_20_5, :din_7_4_eq_0]
  port :lead0_12_5_1 => [:i_fpu_cnt_lead0_lvl3_20_5, :lead0_8b_1_lo]
  port :lead0_12_5_0 => [:i_fpu_cnt_lead0_lvl3_20_5, :lead0_8b_0_lo]
  port [:i_fpu_cnt_lead0_lvl3_20_5, :din_15_0_eq_0] => :din_20_5_eq_0
  port [:i_fpu_cnt_lead0_lvl3_20_5, :lead0_16b_2] => :lead0_20_5_2
  port [:i_fpu_cnt_lead0_lvl3_20_5, :lead0_16b_1] => :lead0_20_5_1
  port [:i_fpu_cnt_lead0_lvl3_20_5, :lead0_16b_0] => :lead0_20_5_0

  instance :i_fpu_cnt_lead0_lvl4_52_21, FpuCntLead0Lvl4
  port :din_52_37_eq_0 => [:i_fpu_cnt_lead0_lvl4_52_21, :din_31_16_eq_0]
  port :din_52_45_eq_0 => [:i_fpu_cnt_lead0_lvl4_52_21, :din_31_24_eq_0]
  port :lead0_52_37_2 => [:i_fpu_cnt_lead0_lvl4_52_21, :lead0_16b_2_hi]
  port :lead0_52_37_1 => [:i_fpu_cnt_lead0_lvl4_52_21, :lead0_16b_1_hi]
  port :lead0_52_37_0 => [:i_fpu_cnt_lead0_lvl4_52_21, :lead0_16b_0_hi]
  port :din_36_21_eq_0 => [:i_fpu_cnt_lead0_lvl4_52_21, :din_15_0_eq_0]
  port :din_36_29_eq_0 => [:i_fpu_cnt_lead0_lvl4_52_21, :din_15_8_eq_0]
  port :lead0_36_21_2 => [:i_fpu_cnt_lead0_lvl4_52_21, :lead0_16b_2_lo]
  port :lead0_36_21_1 => [:i_fpu_cnt_lead0_lvl4_52_21, :lead0_16b_1_lo]
  port :lead0_36_21_0 => [:i_fpu_cnt_lead0_lvl4_52_21, :lead0_16b_0_lo]
  port [:i_fpu_cnt_lead0_lvl4_52_21, :din_31_0_eq_0] => :din_52_21_eq_0
  port [:i_fpu_cnt_lead0_lvl4_52_21, :lead0_32b_3] => :lead0_52_21_3
  port [:i_fpu_cnt_lead0_lvl4_52_21, :lead0_32b_2] => :lead0_52_21_2
  port [:i_fpu_cnt_lead0_lvl4_52_21, :lead0_32b_1] => :lead0_52_21_1
  port [:i_fpu_cnt_lead0_lvl4_52_21, :lead0_32b_0] => :lead0_52_21_0

  instance :i_fpu_cnt_lead0_lvl4_20_0, FpuCntLead0Lvl4
  port :din_20_5_eq_0 => [:i_fpu_cnt_lead0_lvl4_20_0, :din_31_16_eq_0]
  port :din_20_13_eq_0 => [:i_fpu_cnt_lead0_lvl4_20_0, :din_31_24_eq_0]
  port :lead0_20_5_2 => [:i_fpu_cnt_lead0_lvl4_20_0, :lead0_16b_2_hi]
  port :lead0_20_5_1 => [:i_fpu_cnt_lead0_lvl4_20_0, :lead0_16b_1_hi]
  port :lead0_20_5_0 => [:i_fpu_cnt_lead0_lvl4_20_0, :lead0_16b_0_hi]
  port :i_fpu_cnt_lead0_lvl4_20_0_din_15_0_eq_0 => [:i_fpu_cnt_lead0_lvl4_20_0, :din_15_0_eq_0]
  port :i_fpu_cnt_lead0_lvl4_20_0_din_15_8_eq_0 => [:i_fpu_cnt_lead0_lvl4_20_0, :din_15_8_eq_0]
  port :lead0_4_0_2 => [:i_fpu_cnt_lead0_lvl4_20_0, :lead0_16b_2_lo]
  port :lead0_4_0_1 => [:i_fpu_cnt_lead0_lvl4_20_0, :lead0_16b_1_lo]
  port :lead0_4_0_0 => [:i_fpu_cnt_lead0_lvl4_20_0, :lead0_16b_0_lo]
  port [:i_fpu_cnt_lead0_lvl4_20_0, :lead0_32b_3] => :lead0_20_0_3
  port [:i_fpu_cnt_lead0_lvl4_20_0, :lead0_32b_2] => :lead0_20_0_2
  port [:i_fpu_cnt_lead0_lvl4_20_0, :lead0_32b_1] => :lead0_20_0_1
  port [:i_fpu_cnt_lead0_lvl4_20_0, :lead0_32b_0] => :lead0_20_0_0

  behavior do
    lead0_0_0 <= (~din[0])
    lead0_4_0_1 <= ((~din_4_1_eq_0) & din_4_3_eq_0)
    lead0_4_0_0 <= (((~din_4_1_eq_0) & lead0_4_1_0) | (din_4_1_eq_0 & lead0_0_0))
    lead0_4_0_2 <= din_4_1_eq_0
    lead0_5 <= din_52_21_eq_0
    lead0_4 <= (((~din_52_21_eq_0) & din_52_37_eq_0) | (din_52_21_eq_0 & din_20_5_eq_0))
    lead0_3 <= (((~din_52_21_eq_0) & lead0_52_21_3) | (din_52_21_eq_0 & lead0_20_0_3))
    lead0_2 <= (((~din_52_21_eq_0) & lead0_52_21_2) | (din_52_21_eq_0 & lead0_20_0_2))
    lead0_1 <= (((~din_52_21_eq_0) & lead0_52_21_1) | (din_52_21_eq_0 & lead0_20_0_1))
    lead0_0 <= (((~din_52_21_eq_0) & lead0_52_21_0) | (din_52_21_eq_0 & lead0_20_0_0))
    lead0 <= cat(lead0_5, lead0_4, lead0_3, lead0_2, lead0_1, lead0_0)
    i_fpu_cnt_lead0_lvl1_52_49_din <= din[52..49]
    i_fpu_cnt_lead0_lvl1_48_45_din <= din[48..45]
    i_fpu_cnt_lead0_lvl1_44_41_din <= din[44..41]
    i_fpu_cnt_lead0_lvl1_40_37_din <= din[40..37]
    i_fpu_cnt_lead0_lvl1_36_33_din <= din[36..33]
    i_fpu_cnt_lead0_lvl1_32_29_din <= din[32..29]
    i_fpu_cnt_lead0_lvl1_28_25_din <= din[28..25]
    i_fpu_cnt_lead0_lvl1_24_21_din <= din[24..21]
    i_fpu_cnt_lead0_lvl1_20_17_din <= din[20..17]
    i_fpu_cnt_lead0_lvl1_16_13_din <= din[16..13]
    i_fpu_cnt_lead0_lvl1_12_9_din <= din[12..9]
    i_fpu_cnt_lead0_lvl1_8_5_din <= din[8..5]
    i_fpu_cnt_lead0_lvl1_4_1_din <= din[4..1]
    i_fpu_cnt_lead0_lvl4_20_0_din_15_0_eq_0 <= lit(0, width: 1)
    i_fpu_cnt_lead0_lvl4_20_0_din_15_8_eq_0 <= lit(0, width: 1)
  end
end
