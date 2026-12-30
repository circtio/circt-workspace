# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_in2_gt_in1_frac.v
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

# design/sys/iop/fpu/rtl/fpu_in2_gt_in1_frac.v:27 (fixed configuration)
class FpuIn2GtIn1Frac < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_in2_gt_in1_frac"
  end

  input :din1, width: 55
  input :din2, width: 55
  input :sngop
  input :expadd11
  input :expeq
  output :din2_neq_din1
  output :din2_gt_din1
  output :din2_gt1_din1

  wire :din2_neq_din1_54_52
  wire :din2_gt_din1_54_52
  wire :din2_neq_din1_51_50
  wire :din2_gt_din1_51_50
  wire :din2_neq_din1_49_48
  wire :din2_gt_din1_49_48
  wire :din2_neq_din1_47_45
  wire :din2_gt_din1_47_45
  wire :din2_neq_din1_44_42
  wire :din2_gt_din1_44_42
  wire :din2_neq_din1_41_39
  wire :din2_gt_din1_41_39
  wire :din2_neq_din1_38_36
  wire :din2_gt_din1_38_36
  wire :din2_neq_din1_35_33
  wire :din2_gt_din1_35_33
  wire :din2_neq_din1_32_30
  wire :din2_gt_din1_32_30
  wire :din2_neq_din1_29_27
  wire :din2_gt_din1_29_27
  wire :din2_neq_din1_26_24
  wire :din2_gt_din1_26_24
  wire :din2_neq_din1_23_21
  wire :din2_gt_din1_23_21
  wire :din2_neq_din1_20_18
  wire :din2_gt_din1_20_18
  wire :din2_neq_din1_17_15
  wire :din2_gt_din1_17_15
  wire :din2_neq_din1_14_12
  wire :din2_gt_din1_14_12
  wire :din2_neq_din1_11_9
  wire :din2_gt_din1_11_9
  wire :din2_neq_din1_8_6
  wire :din2_gt_din1_8_6
  wire :din2_neq_din1_5_3
  wire :din2_gt_din1_5_3
  wire :din2_neq_din1_2_0
  wire :din2_gt_din1_2_0
  wire :din2_neq_din1_51_45
  wire :din2_gt_din1_51_45
  wire :din2_neq_din1_44_36
  wire :din2_gt_din1_44_36
  wire :din2_neq_din1_35_27
  wire :din2_gt_din1_35_27
  wire :din2_neq_din1_26_18
  wire :din2_gt_din1_26_18
  wire :din2_neq_din1_17_9
  wire :din2_gt_din1_17_9
  wire :din2_neq_din1_8_0
  wire :din2_gt_din1_8_0
  wire :din2_neq_din1_51_27
  wire :din2_gt_din1_51_27
  wire :din2_neq_din1_26_0
  wire :din2_gt_din1_26_0
  wire :fpu_in2_gt_in1_54_52_din1, width: 3
  wire :fpu_in2_gt_in1_54_52_din2, width: 3
  wire :fpu_in2_gt_in1_51_50_din1, width: 2
  wire :fpu_in2_gt_in1_51_50_din2, width: 2
  wire :fpu_in2_gt_in1_49_48_din1, width: 2
  wire :fpu_in2_gt_in1_49_48_din2, width: 2
  wire :fpu_in2_gt_in1_47_45_din1, width: 3
  wire :fpu_in2_gt_in1_47_45_din2, width: 3
  wire :fpu_in2_gt_in1_44_42_din1, width: 3
  wire :fpu_in2_gt_in1_44_42_din2, width: 3
  wire :fpu_in2_gt_in1_41_39_din1, width: 3
  wire :fpu_in2_gt_in1_41_39_din2, width: 3
  wire :fpu_in2_gt_in1_38_36_din1, width: 3
  wire :fpu_in2_gt_in1_38_36_din2, width: 3
  wire :fpu_in2_gt_in1_35_33_din1, width: 3
  wire :fpu_in2_gt_in1_35_33_din2, width: 3
  wire :fpu_in2_gt_in1_32_30_din1, width: 3
  wire :fpu_in2_gt_in1_32_30_din2, width: 3
  wire :fpu_in2_gt_in1_29_27_din1, width: 3
  wire :fpu_in2_gt_in1_29_27_din2, width: 3
  wire :fpu_in2_gt_in1_26_24_din1, width: 3
  wire :fpu_in2_gt_in1_26_24_din2, width: 3
  wire :fpu_in2_gt_in1_23_21_din1, width: 3
  wire :fpu_in2_gt_in1_23_21_din2, width: 3
  wire :fpu_in2_gt_in1_20_18_din1, width: 3
  wire :fpu_in2_gt_in1_20_18_din2, width: 3
  wire :fpu_in2_gt_in1_17_15_din1, width: 3
  wire :fpu_in2_gt_in1_17_15_din2, width: 3
  wire :fpu_in2_gt_in1_14_12_din1, width: 3
  wire :fpu_in2_gt_in1_14_12_din2, width: 3
  wire :fpu_in2_gt_in1_11_9_din1, width: 3
  wire :fpu_in2_gt_in1_11_9_din2, width: 3
  wire :fpu_in2_gt_in1_8_6_din1, width: 3
  wire :fpu_in2_gt_in1_8_6_din2, width: 3
  wire :fpu_in2_gt_in1_5_3_din1, width: 3
  wire :fpu_in2_gt_in1_5_3_din2, width: 3
  wire :fpu_in2_gt_in1_2_0_din1, width: 3
  wire :fpu_in2_gt_in1_2_0_din2, width: 3

  instance :fpu_in2_gt_in1_54_52, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_54_52_din1 => [:fpu_in2_gt_in1_54_52, :din1]
  port :fpu_in2_gt_in1_54_52_din2 => [:fpu_in2_gt_in1_54_52, :din2]
  port [:fpu_in2_gt_in1_54_52, :din2_neq_din1] => :din2_neq_din1_54_52
  port [:fpu_in2_gt_in1_54_52, :din2_gt_din1] => :din2_gt_din1_54_52

  instance :fpu_in2_gt_in1_51_50, FpuIn2GtIn12b
  port :fpu_in2_gt_in1_51_50_din1 => [:fpu_in2_gt_in1_51_50, :din1]
  port :fpu_in2_gt_in1_51_50_din2 => [:fpu_in2_gt_in1_51_50, :din2]
  port [:fpu_in2_gt_in1_51_50, :din2_neq_din1] => :din2_neq_din1_51_50
  port [:fpu_in2_gt_in1_51_50, :din2_gt_din1] => :din2_gt_din1_51_50

  instance :fpu_in2_gt_in1_49_48, FpuIn2GtIn12b
  port :fpu_in2_gt_in1_49_48_din1 => [:fpu_in2_gt_in1_49_48, :din1]
  port :fpu_in2_gt_in1_49_48_din2 => [:fpu_in2_gt_in1_49_48, :din2]
  port [:fpu_in2_gt_in1_49_48, :din2_neq_din1] => :din2_neq_din1_49_48
  port [:fpu_in2_gt_in1_49_48, :din2_gt_din1] => :din2_gt_din1_49_48

  instance :fpu_in2_gt_in1_47_45, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_47_45_din1 => [:fpu_in2_gt_in1_47_45, :din1]
  port :fpu_in2_gt_in1_47_45_din2 => [:fpu_in2_gt_in1_47_45, :din2]
  port [:fpu_in2_gt_in1_47_45, :din2_neq_din1] => :din2_neq_din1_47_45
  port [:fpu_in2_gt_in1_47_45, :din2_gt_din1] => :din2_gt_din1_47_45

  instance :fpu_in2_gt_in1_44_42, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_44_42_din1 => [:fpu_in2_gt_in1_44_42, :din1]
  port :fpu_in2_gt_in1_44_42_din2 => [:fpu_in2_gt_in1_44_42, :din2]
  port [:fpu_in2_gt_in1_44_42, :din2_neq_din1] => :din2_neq_din1_44_42
  port [:fpu_in2_gt_in1_44_42, :din2_gt_din1] => :din2_gt_din1_44_42

  instance :fpu_in2_gt_in1_41_39, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_41_39_din1 => [:fpu_in2_gt_in1_41_39, :din1]
  port :fpu_in2_gt_in1_41_39_din2 => [:fpu_in2_gt_in1_41_39, :din2]
  port [:fpu_in2_gt_in1_41_39, :din2_neq_din1] => :din2_neq_din1_41_39
  port [:fpu_in2_gt_in1_41_39, :din2_gt_din1] => :din2_gt_din1_41_39

  instance :fpu_in2_gt_in1_38_36, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_38_36_din1 => [:fpu_in2_gt_in1_38_36, :din1]
  port :fpu_in2_gt_in1_38_36_din2 => [:fpu_in2_gt_in1_38_36, :din2]
  port [:fpu_in2_gt_in1_38_36, :din2_neq_din1] => :din2_neq_din1_38_36
  port [:fpu_in2_gt_in1_38_36, :din2_gt_din1] => :din2_gt_din1_38_36

  instance :fpu_in2_gt_in1_35_33, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_35_33_din1 => [:fpu_in2_gt_in1_35_33, :din1]
  port :fpu_in2_gt_in1_35_33_din2 => [:fpu_in2_gt_in1_35_33, :din2]
  port [:fpu_in2_gt_in1_35_33, :din2_neq_din1] => :din2_neq_din1_35_33
  port [:fpu_in2_gt_in1_35_33, :din2_gt_din1] => :din2_gt_din1_35_33

  instance :fpu_in2_gt_in1_32_30, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_32_30_din1 => [:fpu_in2_gt_in1_32_30, :din1]
  port :fpu_in2_gt_in1_32_30_din2 => [:fpu_in2_gt_in1_32_30, :din2]
  port [:fpu_in2_gt_in1_32_30, :din2_neq_din1] => :din2_neq_din1_32_30
  port [:fpu_in2_gt_in1_32_30, :din2_gt_din1] => :din2_gt_din1_32_30

  instance :fpu_in2_gt_in1_29_27, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_29_27_din1 => [:fpu_in2_gt_in1_29_27, :din1]
  port :fpu_in2_gt_in1_29_27_din2 => [:fpu_in2_gt_in1_29_27, :din2]
  port [:fpu_in2_gt_in1_29_27, :din2_neq_din1] => :din2_neq_din1_29_27
  port [:fpu_in2_gt_in1_29_27, :din2_gt_din1] => :din2_gt_din1_29_27

  instance :fpu_in2_gt_in1_26_24, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_26_24_din1 => [:fpu_in2_gt_in1_26_24, :din1]
  port :fpu_in2_gt_in1_26_24_din2 => [:fpu_in2_gt_in1_26_24, :din2]
  port [:fpu_in2_gt_in1_26_24, :din2_neq_din1] => :din2_neq_din1_26_24
  port [:fpu_in2_gt_in1_26_24, :din2_gt_din1] => :din2_gt_din1_26_24

  instance :fpu_in2_gt_in1_23_21, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_23_21_din1 => [:fpu_in2_gt_in1_23_21, :din1]
  port :fpu_in2_gt_in1_23_21_din2 => [:fpu_in2_gt_in1_23_21, :din2]
  port [:fpu_in2_gt_in1_23_21, :din2_neq_din1] => :din2_neq_din1_23_21
  port [:fpu_in2_gt_in1_23_21, :din2_gt_din1] => :din2_gt_din1_23_21

  instance :fpu_in2_gt_in1_20_18, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_20_18_din1 => [:fpu_in2_gt_in1_20_18, :din1]
  port :fpu_in2_gt_in1_20_18_din2 => [:fpu_in2_gt_in1_20_18, :din2]
  port [:fpu_in2_gt_in1_20_18, :din2_neq_din1] => :din2_neq_din1_20_18
  port [:fpu_in2_gt_in1_20_18, :din2_gt_din1] => :din2_gt_din1_20_18

  instance :fpu_in2_gt_in1_17_15, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_17_15_din1 => [:fpu_in2_gt_in1_17_15, :din1]
  port :fpu_in2_gt_in1_17_15_din2 => [:fpu_in2_gt_in1_17_15, :din2]
  port [:fpu_in2_gt_in1_17_15, :din2_neq_din1] => :din2_neq_din1_17_15
  port [:fpu_in2_gt_in1_17_15, :din2_gt_din1] => :din2_gt_din1_17_15

  instance :fpu_in2_gt_in1_14_12, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_14_12_din1 => [:fpu_in2_gt_in1_14_12, :din1]
  port :fpu_in2_gt_in1_14_12_din2 => [:fpu_in2_gt_in1_14_12, :din2]
  port [:fpu_in2_gt_in1_14_12, :din2_neq_din1] => :din2_neq_din1_14_12
  port [:fpu_in2_gt_in1_14_12, :din2_gt_din1] => :din2_gt_din1_14_12

  instance :fpu_in2_gt_in1_11_9, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_11_9_din1 => [:fpu_in2_gt_in1_11_9, :din1]
  port :fpu_in2_gt_in1_11_9_din2 => [:fpu_in2_gt_in1_11_9, :din2]
  port [:fpu_in2_gt_in1_11_9, :din2_neq_din1] => :din2_neq_din1_11_9
  port [:fpu_in2_gt_in1_11_9, :din2_gt_din1] => :din2_gt_din1_11_9

  instance :fpu_in2_gt_in1_8_6, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_8_6_din1 => [:fpu_in2_gt_in1_8_6, :din1]
  port :fpu_in2_gt_in1_8_6_din2 => [:fpu_in2_gt_in1_8_6, :din2]
  port [:fpu_in2_gt_in1_8_6, :din2_neq_din1] => :din2_neq_din1_8_6
  port [:fpu_in2_gt_in1_8_6, :din2_gt_din1] => :din2_gt_din1_8_6

  instance :fpu_in2_gt_in1_5_3, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_5_3_din1 => [:fpu_in2_gt_in1_5_3, :din1]
  port :fpu_in2_gt_in1_5_3_din2 => [:fpu_in2_gt_in1_5_3, :din2]
  port [:fpu_in2_gt_in1_5_3, :din2_neq_din1] => :din2_neq_din1_5_3
  port [:fpu_in2_gt_in1_5_3, :din2_gt_din1] => :din2_gt_din1_5_3

  instance :fpu_in2_gt_in1_2_0, FpuIn2GtIn13b
  port :fpu_in2_gt_in1_2_0_din1 => [:fpu_in2_gt_in1_2_0, :din1]
  port :fpu_in2_gt_in1_2_0_din2 => [:fpu_in2_gt_in1_2_0, :din2]
  port [:fpu_in2_gt_in1_2_0, :din2_neq_din1] => :din2_neq_din1_2_0
  port [:fpu_in2_gt_in1_2_0, :din2_gt_din1] => :din2_gt_din1_2_0

  instance :fpu_in2_gt_in1_51_45, FpuIn2GtIn13to1
  port :din2_neq_din1_51_50 => [:fpu_in2_gt_in1_51_45, :din2_neq_din1_hi]
  port :din2_gt_din1_51_50 => [:fpu_in2_gt_in1_51_45, :din2_gt_din1_hi]
  port :din2_neq_din1_49_48 => [:fpu_in2_gt_in1_51_45, :din2_neq_din1_mid]
  port :din2_gt_din1_49_48 => [:fpu_in2_gt_in1_51_45, :din2_gt_din1_mid]
  port :din2_neq_din1_47_45 => [:fpu_in2_gt_in1_51_45, :din2_neq_din1_lo]
  port :din2_gt_din1_47_45 => [:fpu_in2_gt_in1_51_45, :din2_gt_din1_lo]
  port [:fpu_in2_gt_in1_51_45, :din2_neq_din1] => :din2_neq_din1_51_45
  port [:fpu_in2_gt_in1_51_45, :din2_gt_din1] => :din2_gt_din1_51_45

  instance :fpu_in2_gt_in1_44_36, FpuIn2GtIn13to1
  port :din2_neq_din1_44_42 => [:fpu_in2_gt_in1_44_36, :din2_neq_din1_hi]
  port :din2_gt_din1_44_42 => [:fpu_in2_gt_in1_44_36, :din2_gt_din1_hi]
  port :din2_neq_din1_41_39 => [:fpu_in2_gt_in1_44_36, :din2_neq_din1_mid]
  port :din2_gt_din1_41_39 => [:fpu_in2_gt_in1_44_36, :din2_gt_din1_mid]
  port :din2_neq_din1_38_36 => [:fpu_in2_gt_in1_44_36, :din2_neq_din1_lo]
  port :din2_gt_din1_38_36 => [:fpu_in2_gt_in1_44_36, :din2_gt_din1_lo]
  port [:fpu_in2_gt_in1_44_36, :din2_neq_din1] => :din2_neq_din1_44_36
  port [:fpu_in2_gt_in1_44_36, :din2_gt_din1] => :din2_gt_din1_44_36

  instance :fpu_in2_gt_in1_35_27, FpuIn2GtIn13to1
  port :din2_neq_din1_35_33 => [:fpu_in2_gt_in1_35_27, :din2_neq_din1_hi]
  port :din2_gt_din1_35_33 => [:fpu_in2_gt_in1_35_27, :din2_gt_din1_hi]
  port :din2_neq_din1_32_30 => [:fpu_in2_gt_in1_35_27, :din2_neq_din1_mid]
  port :din2_gt_din1_32_30 => [:fpu_in2_gt_in1_35_27, :din2_gt_din1_mid]
  port :din2_neq_din1_29_27 => [:fpu_in2_gt_in1_35_27, :din2_neq_din1_lo]
  port :din2_gt_din1_29_27 => [:fpu_in2_gt_in1_35_27, :din2_gt_din1_lo]
  port [:fpu_in2_gt_in1_35_27, :din2_neq_din1] => :din2_neq_din1_35_27
  port [:fpu_in2_gt_in1_35_27, :din2_gt_din1] => :din2_gt_din1_35_27

  instance :fpu_in2_gt_in1_26_18, FpuIn2GtIn13to1
  port :din2_neq_din1_26_24 => [:fpu_in2_gt_in1_26_18, :din2_neq_din1_hi]
  port :din2_gt_din1_26_24 => [:fpu_in2_gt_in1_26_18, :din2_gt_din1_hi]
  port :din2_neq_din1_23_21 => [:fpu_in2_gt_in1_26_18, :din2_neq_din1_mid]
  port :din2_gt_din1_23_21 => [:fpu_in2_gt_in1_26_18, :din2_gt_din1_mid]
  port :din2_neq_din1_20_18 => [:fpu_in2_gt_in1_26_18, :din2_neq_din1_lo]
  port :din2_gt_din1_20_18 => [:fpu_in2_gt_in1_26_18, :din2_gt_din1_lo]
  port [:fpu_in2_gt_in1_26_18, :din2_neq_din1] => :din2_neq_din1_26_18
  port [:fpu_in2_gt_in1_26_18, :din2_gt_din1] => :din2_gt_din1_26_18

  instance :fpu_in2_gt_in1_17_9, FpuIn2GtIn13to1
  port :din2_neq_din1_17_15 => [:fpu_in2_gt_in1_17_9, :din2_neq_din1_hi]
  port :din2_gt_din1_17_15 => [:fpu_in2_gt_in1_17_9, :din2_gt_din1_hi]
  port :din2_neq_din1_14_12 => [:fpu_in2_gt_in1_17_9, :din2_neq_din1_mid]
  port :din2_gt_din1_14_12 => [:fpu_in2_gt_in1_17_9, :din2_gt_din1_mid]
  port :din2_neq_din1_11_9 => [:fpu_in2_gt_in1_17_9, :din2_neq_din1_lo]
  port :din2_gt_din1_11_9 => [:fpu_in2_gt_in1_17_9, :din2_gt_din1_lo]
  port [:fpu_in2_gt_in1_17_9, :din2_neq_din1] => :din2_neq_din1_17_9
  port [:fpu_in2_gt_in1_17_9, :din2_gt_din1] => :din2_gt_din1_17_9

  instance :fpu_in2_gt_in1_8_0, FpuIn2GtIn13to1
  port :din2_neq_din1_8_6 => [:fpu_in2_gt_in1_8_0, :din2_neq_din1_hi]
  port :din2_gt_din1_8_6 => [:fpu_in2_gt_in1_8_0, :din2_gt_din1_hi]
  port :din2_neq_din1_5_3 => [:fpu_in2_gt_in1_8_0, :din2_neq_din1_mid]
  port :din2_gt_din1_5_3 => [:fpu_in2_gt_in1_8_0, :din2_gt_din1_mid]
  port :din2_neq_din1_2_0 => [:fpu_in2_gt_in1_8_0, :din2_neq_din1_lo]
  port :din2_gt_din1_2_0 => [:fpu_in2_gt_in1_8_0, :din2_gt_din1_lo]
  port [:fpu_in2_gt_in1_8_0, :din2_neq_din1] => :din2_neq_din1_8_0
  port [:fpu_in2_gt_in1_8_0, :din2_gt_din1] => :din2_gt_din1_8_0

  instance :fpu_in2_gt_in1_51_27, FpuIn2GtIn13to1
  port :din2_neq_din1_51_45 => [:fpu_in2_gt_in1_51_27, :din2_neq_din1_hi]
  port :din2_gt_din1_51_45 => [:fpu_in2_gt_in1_51_27, :din2_gt_din1_hi]
  port :din2_neq_din1_44_36 => [:fpu_in2_gt_in1_51_27, :din2_neq_din1_mid]
  port :din2_gt_din1_44_36 => [:fpu_in2_gt_in1_51_27, :din2_gt_din1_mid]
  port :din2_neq_din1_35_27 => [:fpu_in2_gt_in1_51_27, :din2_neq_din1_lo]
  port :din2_gt_din1_35_27 => [:fpu_in2_gt_in1_51_27, :din2_gt_din1_lo]
  port [:fpu_in2_gt_in1_51_27, :din2_neq_din1] => :din2_neq_din1_51_27
  port [:fpu_in2_gt_in1_51_27, :din2_gt_din1] => :din2_gt_din1_51_27

  instance :fpu_in2_gt_in1_26_0, FpuIn2GtIn13to1
  port :din2_neq_din1_26_18 => [:fpu_in2_gt_in1_26_0, :din2_neq_din1_hi]
  port :din2_gt_din1_26_18 => [:fpu_in2_gt_in1_26_0, :din2_gt_din1_hi]
  port :din2_neq_din1_17_9 => [:fpu_in2_gt_in1_26_0, :din2_neq_din1_mid]
  port :din2_gt_din1_17_9 => [:fpu_in2_gt_in1_26_0, :din2_gt_din1_mid]
  port :din2_neq_din1_8_0 => [:fpu_in2_gt_in1_26_0, :din2_neq_din1_lo]
  port :din2_gt_din1_8_0 => [:fpu_in2_gt_in1_26_0, :din2_gt_din1_lo]
  port [:fpu_in2_gt_in1_26_0, :din2_neq_din1] => :din2_neq_din1_26_0
  port [:fpu_in2_gt_in1_26_0, :din2_gt_din1] => :din2_gt_din1_26_0

  behavior do
    din2_neq_din1 <= ((din2_neq_din1_51_27 | din2_neq_din1_26_0) | (din2_neq_din1_54_52 & sngop))
    _din2_gt_din1_1 = (((din2_neq_din1_54_52 & din2_gt_din1_54_52) & sngop) | (((~(din2_neq_din1_54_52 & sngop)) & din2_neq_din1_51_27) & din2_gt_din1_51_27))
    din2_gt_din1 <= (_din2_gt_din1_1 | (((~(din2_neq_din1_54_52 & sngop)) & (~din2_neq_din1_51_27)) & din2_gt_din1_26_0))
    din2_gt1_din1 <= (expadd11 | (din2_gt_din1 & expeq))
    fpu_in2_gt_in1_54_52_din1 <= din1[54..52]
    fpu_in2_gt_in1_54_52_din2 <= din2[54..52]
    fpu_in2_gt_in1_51_50_din1 <= din1[51..50]
    fpu_in2_gt_in1_51_50_din2 <= din2[51..50]
    fpu_in2_gt_in1_49_48_din1 <= din1[49..48]
    fpu_in2_gt_in1_49_48_din2 <= din2[49..48]
    fpu_in2_gt_in1_47_45_din1 <= din1[47..45]
    fpu_in2_gt_in1_47_45_din2 <= din2[47..45]
    fpu_in2_gt_in1_44_42_din1 <= din1[44..42]
    fpu_in2_gt_in1_44_42_din2 <= din2[44..42]
    fpu_in2_gt_in1_41_39_din1 <= din1[41..39]
    fpu_in2_gt_in1_41_39_din2 <= din2[41..39]
    fpu_in2_gt_in1_38_36_din1 <= din1[38..36]
    fpu_in2_gt_in1_38_36_din2 <= din2[38..36]
    fpu_in2_gt_in1_35_33_din1 <= din1[35..33]
    fpu_in2_gt_in1_35_33_din2 <= din2[35..33]
    fpu_in2_gt_in1_32_30_din1 <= din1[32..30]
    fpu_in2_gt_in1_32_30_din2 <= din2[32..30]
    fpu_in2_gt_in1_29_27_din1 <= din1[29..27]
    fpu_in2_gt_in1_29_27_din2 <= din2[29..27]
    fpu_in2_gt_in1_26_24_din1 <= din1[26..24]
    fpu_in2_gt_in1_26_24_din2 <= din2[26..24]
    fpu_in2_gt_in1_23_21_din1 <= din1[23..21]
    fpu_in2_gt_in1_23_21_din2 <= din2[23..21]
    fpu_in2_gt_in1_20_18_din1 <= din1[20..18]
    fpu_in2_gt_in1_20_18_din2 <= din2[20..18]
    fpu_in2_gt_in1_17_15_din1 <= din1[17..15]
    fpu_in2_gt_in1_17_15_din2 <= din2[17..15]
    fpu_in2_gt_in1_14_12_din1 <= din1[14..12]
    fpu_in2_gt_in1_14_12_din2 <= din2[14..12]
    fpu_in2_gt_in1_11_9_din1 <= din1[11..9]
    fpu_in2_gt_in1_11_9_din2 <= din2[11..9]
    fpu_in2_gt_in1_8_6_din1 <= din1[8..6]
    fpu_in2_gt_in1_8_6_din2 <= din2[8..6]
    fpu_in2_gt_in1_5_3_din1 <= din1[5..3]
    fpu_in2_gt_in1_5_3_din2 <= din2[5..3]
    fpu_in2_gt_in1_2_0_din1 <= din1[2..0]
    fpu_in2_gt_in1_2_0_din2 <= din2[2..0]
  end
end
