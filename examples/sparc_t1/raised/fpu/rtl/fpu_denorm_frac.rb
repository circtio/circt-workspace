# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_denorm_frac.v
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

# design/sys/iop/fpu/rtl/fpu_denorm_frac.v:27 (fixed configuration)
class FpuDenormFrac < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_denorm_frac"
  end

  input :din1, width: 54
  input :din2, width: 54
  output :din2_din1_denorm
  output :din2_din1_denorm_inv
  output :din2_din1_denorma
  output :din2_din1_denorm_inva

  wire :din2_din1_nz_53_51
  wire :din2_din1_denorm_53_51
  wire :din2_din1_nz_50_48
  wire :din2_din1_denorm_50_48
  wire :din2_din1_nz_47_45
  wire :din2_din1_denorm_47_45
  wire :din2_din1_nz_44_42
  wire :din2_din1_denorm_44_42
  wire :din2_din1_nz_41_39
  wire :din2_din1_denorm_41_39
  wire :din2_din1_nz_38_36
  wire :din2_din1_denorm_38_36
  wire :din2_din1_nz_35_33
  wire :din2_din1_denorm_35_33
  wire :din2_din1_nz_32_30
  wire :din2_din1_denorm_32_30
  wire :din2_din1_nz_29_27
  wire :din2_din1_denorm_29_27
  wire :din2_din1_nz_26_24
  wire :din2_din1_denorm_26_24
  wire :din2_din1_nz_23_21
  wire :din2_din1_denorm_23_21
  wire :din2_din1_nz_20_18
  wire :din2_din1_denorm_20_18
  wire :din2_din1_nz_17_15
  wire :din2_din1_denorm_17_15
  wire :din2_din1_nz_14_12
  wire :din2_din1_denorm_14_12
  wire :din2_din1_nz_11_9
  wire :din2_din1_denorm_11_9
  wire :din2_din1_nz_8_6
  wire :din2_din1_denorm_8_6
  wire :din2_din1_nz_5_3
  wire :din2_din1_denorm_5_3
  wire :din2_din1_nz_2_0
  wire :din2_din1_denorm_2_0
  wire :din2_din1_nz_53_45
  wire :din2_din1_denorm_53_45
  wire :din2_din1_nz_44_36
  wire :din2_din1_denorm_44_36
  wire :din2_din1_nz_35_27
  wire :din2_din1_denorm_35_27
  wire :din2_din1_nz_26_18
  wire :din2_din1_denorm_26_18
  wire :din2_din1_nz_17_9
  wire :din2_din1_denorm_17_9
  wire :din2_din1_nz_8_0
  wire :din2_din1_denorm_8_0
  wire :din2_din1_nz_53_27
  wire :din2_din1_denorm_53_27
  wire :din2_din1_nz_26_0
  wire :din2_din1_denorm_26_0
  wire :i_fpu_denorm_53_51_din1, width: 3
  wire :i_fpu_denorm_53_51_din2, width: 3
  wire :i_fpu_denorm_50_48_din1, width: 3
  wire :i_fpu_denorm_50_48_din2, width: 3
  wire :i_fpu_denorm_47_45_din1, width: 3
  wire :i_fpu_denorm_47_45_din2, width: 3
  wire :i_fpu_denorm_44_42_din1, width: 3
  wire :i_fpu_denorm_44_42_din2, width: 3
  wire :i_fpu_denorm_41_39_din1, width: 3
  wire :i_fpu_denorm_41_39_din2, width: 3
  wire :i_fpu_denorm_38_36_din1, width: 3
  wire :i_fpu_denorm_38_36_din2, width: 3
  wire :i_fpu_denorm_35_33_din1, width: 3
  wire :i_fpu_denorm_35_33_din2, width: 3
  wire :i_fpu_denorm_32_30_din1, width: 3
  wire :i_fpu_denorm_32_30_din2, width: 3
  wire :i_fpu_denorm_29_27_din1, width: 3
  wire :i_fpu_denorm_29_27_din2, width: 3
  wire :i_fpu_denorm_26_24_din1, width: 3
  wire :i_fpu_denorm_26_24_din2, width: 3
  wire :i_fpu_denorm_23_21_din1, width: 3
  wire :i_fpu_denorm_23_21_din2, width: 3
  wire :i_fpu_denorm_20_18_din1, width: 3
  wire :i_fpu_denorm_20_18_din2, width: 3
  wire :i_fpu_denorm_17_15_din1, width: 3
  wire :i_fpu_denorm_17_15_din2, width: 3
  wire :i_fpu_denorm_14_12_din1, width: 3
  wire :i_fpu_denorm_14_12_din2, width: 3
  wire :i_fpu_denorm_11_9_din1, width: 3
  wire :i_fpu_denorm_11_9_din2, width: 3
  wire :i_fpu_denorm_8_6_din1, width: 3
  wire :i_fpu_denorm_8_6_din2, width: 3
  wire :i_fpu_denorm_5_3_din1, width: 3
  wire :i_fpu_denorm_5_3_din2, width: 3
  wire :i_fpu_denorm_2_0_din1, width: 3
  wire :i_fpu_denorm_2_0_din2, width: 3

  instance :i_fpu_denorm_53_51, FpuDenorm3b
  port :i_fpu_denorm_53_51_din1 => [:i_fpu_denorm_53_51, :din1]
  port :i_fpu_denorm_53_51_din2 => [:i_fpu_denorm_53_51, :din2]
  port [:i_fpu_denorm_53_51, :din2_din1_nz] => :din2_din1_nz_53_51
  port [:i_fpu_denorm_53_51, :din2_din1_denorm] => :din2_din1_denorm_53_51

  instance :i_fpu_denorm_50_48, FpuDenorm3b
  port :i_fpu_denorm_50_48_din1 => [:i_fpu_denorm_50_48, :din1]
  port :i_fpu_denorm_50_48_din2 => [:i_fpu_denorm_50_48, :din2]
  port [:i_fpu_denorm_50_48, :din2_din1_nz] => :din2_din1_nz_50_48
  port [:i_fpu_denorm_50_48, :din2_din1_denorm] => :din2_din1_denorm_50_48

  instance :i_fpu_denorm_47_45, FpuDenorm3b
  port :i_fpu_denorm_47_45_din1 => [:i_fpu_denorm_47_45, :din1]
  port :i_fpu_denorm_47_45_din2 => [:i_fpu_denorm_47_45, :din2]
  port [:i_fpu_denorm_47_45, :din2_din1_nz] => :din2_din1_nz_47_45
  port [:i_fpu_denorm_47_45, :din2_din1_denorm] => :din2_din1_denorm_47_45

  instance :i_fpu_denorm_44_42, FpuDenorm3b
  port :i_fpu_denorm_44_42_din1 => [:i_fpu_denorm_44_42, :din1]
  port :i_fpu_denorm_44_42_din2 => [:i_fpu_denorm_44_42, :din2]
  port [:i_fpu_denorm_44_42, :din2_din1_nz] => :din2_din1_nz_44_42
  port [:i_fpu_denorm_44_42, :din2_din1_denorm] => :din2_din1_denorm_44_42

  instance :i_fpu_denorm_41_39, FpuDenorm3b
  port :i_fpu_denorm_41_39_din1 => [:i_fpu_denorm_41_39, :din1]
  port :i_fpu_denorm_41_39_din2 => [:i_fpu_denorm_41_39, :din2]
  port [:i_fpu_denorm_41_39, :din2_din1_nz] => :din2_din1_nz_41_39
  port [:i_fpu_denorm_41_39, :din2_din1_denorm] => :din2_din1_denorm_41_39

  instance :i_fpu_denorm_38_36, FpuDenorm3b
  port :i_fpu_denorm_38_36_din1 => [:i_fpu_denorm_38_36, :din1]
  port :i_fpu_denorm_38_36_din2 => [:i_fpu_denorm_38_36, :din2]
  port [:i_fpu_denorm_38_36, :din2_din1_nz] => :din2_din1_nz_38_36
  port [:i_fpu_denorm_38_36, :din2_din1_denorm] => :din2_din1_denorm_38_36

  instance :i_fpu_denorm_35_33, FpuDenorm3b
  port :i_fpu_denorm_35_33_din1 => [:i_fpu_denorm_35_33, :din1]
  port :i_fpu_denorm_35_33_din2 => [:i_fpu_denorm_35_33, :din2]
  port [:i_fpu_denorm_35_33, :din2_din1_nz] => :din2_din1_nz_35_33
  port [:i_fpu_denorm_35_33, :din2_din1_denorm] => :din2_din1_denorm_35_33

  instance :i_fpu_denorm_32_30, FpuDenorm3b
  port :i_fpu_denorm_32_30_din1 => [:i_fpu_denorm_32_30, :din1]
  port :i_fpu_denorm_32_30_din2 => [:i_fpu_denorm_32_30, :din2]
  port [:i_fpu_denorm_32_30, :din2_din1_nz] => :din2_din1_nz_32_30
  port [:i_fpu_denorm_32_30, :din2_din1_denorm] => :din2_din1_denorm_32_30

  instance :i_fpu_denorm_29_27, FpuDenorm3b
  port :i_fpu_denorm_29_27_din1 => [:i_fpu_denorm_29_27, :din1]
  port :i_fpu_denorm_29_27_din2 => [:i_fpu_denorm_29_27, :din2]
  port [:i_fpu_denorm_29_27, :din2_din1_nz] => :din2_din1_nz_29_27
  port [:i_fpu_denorm_29_27, :din2_din1_denorm] => :din2_din1_denorm_29_27

  instance :i_fpu_denorm_26_24, FpuDenorm3b
  port :i_fpu_denorm_26_24_din1 => [:i_fpu_denorm_26_24, :din1]
  port :i_fpu_denorm_26_24_din2 => [:i_fpu_denorm_26_24, :din2]
  port [:i_fpu_denorm_26_24, :din2_din1_nz] => :din2_din1_nz_26_24
  port [:i_fpu_denorm_26_24, :din2_din1_denorm] => :din2_din1_denorm_26_24

  instance :i_fpu_denorm_23_21, FpuDenorm3b
  port :i_fpu_denorm_23_21_din1 => [:i_fpu_denorm_23_21, :din1]
  port :i_fpu_denorm_23_21_din2 => [:i_fpu_denorm_23_21, :din2]
  port [:i_fpu_denorm_23_21, :din2_din1_nz] => :din2_din1_nz_23_21
  port [:i_fpu_denorm_23_21, :din2_din1_denorm] => :din2_din1_denorm_23_21

  instance :i_fpu_denorm_20_18, FpuDenorm3b
  port :i_fpu_denorm_20_18_din1 => [:i_fpu_denorm_20_18, :din1]
  port :i_fpu_denorm_20_18_din2 => [:i_fpu_denorm_20_18, :din2]
  port [:i_fpu_denorm_20_18, :din2_din1_nz] => :din2_din1_nz_20_18
  port [:i_fpu_denorm_20_18, :din2_din1_denorm] => :din2_din1_denorm_20_18

  instance :i_fpu_denorm_17_15, FpuDenorm3b
  port :i_fpu_denorm_17_15_din1 => [:i_fpu_denorm_17_15, :din1]
  port :i_fpu_denorm_17_15_din2 => [:i_fpu_denorm_17_15, :din2]
  port [:i_fpu_denorm_17_15, :din2_din1_nz] => :din2_din1_nz_17_15
  port [:i_fpu_denorm_17_15, :din2_din1_denorm] => :din2_din1_denorm_17_15

  instance :i_fpu_denorm_14_12, FpuDenorm3b
  port :i_fpu_denorm_14_12_din1 => [:i_fpu_denorm_14_12, :din1]
  port :i_fpu_denorm_14_12_din2 => [:i_fpu_denorm_14_12, :din2]
  port [:i_fpu_denorm_14_12, :din2_din1_nz] => :din2_din1_nz_14_12
  port [:i_fpu_denorm_14_12, :din2_din1_denorm] => :din2_din1_denorm_14_12

  instance :i_fpu_denorm_11_9, FpuDenorm3b
  port :i_fpu_denorm_11_9_din1 => [:i_fpu_denorm_11_9, :din1]
  port :i_fpu_denorm_11_9_din2 => [:i_fpu_denorm_11_9, :din2]
  port [:i_fpu_denorm_11_9, :din2_din1_nz] => :din2_din1_nz_11_9
  port [:i_fpu_denorm_11_9, :din2_din1_denorm] => :din2_din1_denorm_11_9

  instance :i_fpu_denorm_8_6, FpuDenorm3b
  port :i_fpu_denorm_8_6_din1 => [:i_fpu_denorm_8_6, :din1]
  port :i_fpu_denorm_8_6_din2 => [:i_fpu_denorm_8_6, :din2]
  port [:i_fpu_denorm_8_6, :din2_din1_nz] => :din2_din1_nz_8_6
  port [:i_fpu_denorm_8_6, :din2_din1_denorm] => :din2_din1_denorm_8_6

  instance :i_fpu_denorm_5_3, FpuDenorm3b
  port :i_fpu_denorm_5_3_din1 => [:i_fpu_denorm_5_3, :din1]
  port :i_fpu_denorm_5_3_din2 => [:i_fpu_denorm_5_3, :din2]
  port [:i_fpu_denorm_5_3, :din2_din1_nz] => :din2_din1_nz_5_3
  port [:i_fpu_denorm_5_3, :din2_din1_denorm] => :din2_din1_denorm_5_3

  instance :i_fpu_denorm_2_0, FpuDenorm3b
  port :i_fpu_denorm_2_0_din1 => [:i_fpu_denorm_2_0, :din1]
  port :i_fpu_denorm_2_0_din2 => [:i_fpu_denorm_2_0, :din2]
  port [:i_fpu_denorm_2_0, :din2_din1_nz] => :din2_din1_nz_2_0
  port [:i_fpu_denorm_2_0, :din2_din1_denorm] => :din2_din1_denorm_2_0

  instance :i_fpu_denorm_53_45, FpuDenorm3to1
  port :din2_din1_nz_53_51 => [:i_fpu_denorm_53_45, :din2_din1_nz_hi]
  port :din2_din1_denorm_53_51 => [:i_fpu_denorm_53_45, :din2_din1_denorm_hi]
  port :din2_din1_nz_50_48 => [:i_fpu_denorm_53_45, :din2_din1_nz_mid]
  port :din2_din1_denorm_50_48 => [:i_fpu_denorm_53_45, :din2_din1_denorm_mid]
  port :din2_din1_nz_47_45 => [:i_fpu_denorm_53_45, :din2_din1_nz_lo]
  port :din2_din1_denorm_47_45 => [:i_fpu_denorm_53_45, :din2_din1_denorm_lo]
  port [:i_fpu_denorm_53_45, :din2_din1_nz] => :din2_din1_nz_53_45
  port [:i_fpu_denorm_53_45, :din2_din1_denorm] => :din2_din1_denorm_53_45

  instance :i_fpu_denorm_44_36, FpuDenorm3to1
  port :din2_din1_nz_44_42 => [:i_fpu_denorm_44_36, :din2_din1_nz_hi]
  port :din2_din1_denorm_44_42 => [:i_fpu_denorm_44_36, :din2_din1_denorm_hi]
  port :din2_din1_nz_41_39 => [:i_fpu_denorm_44_36, :din2_din1_nz_mid]
  port :din2_din1_denorm_41_39 => [:i_fpu_denorm_44_36, :din2_din1_denorm_mid]
  port :din2_din1_nz_38_36 => [:i_fpu_denorm_44_36, :din2_din1_nz_lo]
  port :din2_din1_denorm_38_36 => [:i_fpu_denorm_44_36, :din2_din1_denorm_lo]
  port [:i_fpu_denorm_44_36, :din2_din1_nz] => :din2_din1_nz_44_36
  port [:i_fpu_denorm_44_36, :din2_din1_denorm] => :din2_din1_denorm_44_36

  instance :i_fpu_denorm_35_27, FpuDenorm3to1
  port :din2_din1_nz_35_33 => [:i_fpu_denorm_35_27, :din2_din1_nz_hi]
  port :din2_din1_denorm_35_33 => [:i_fpu_denorm_35_27, :din2_din1_denorm_hi]
  port :din2_din1_nz_32_30 => [:i_fpu_denorm_35_27, :din2_din1_nz_mid]
  port :din2_din1_denorm_32_30 => [:i_fpu_denorm_35_27, :din2_din1_denorm_mid]
  port :din2_din1_nz_29_27 => [:i_fpu_denorm_35_27, :din2_din1_nz_lo]
  port :din2_din1_denorm_29_27 => [:i_fpu_denorm_35_27, :din2_din1_denorm_lo]
  port [:i_fpu_denorm_35_27, :din2_din1_nz] => :din2_din1_nz_35_27
  port [:i_fpu_denorm_35_27, :din2_din1_denorm] => :din2_din1_denorm_35_27

  instance :i_fpu_denorm_26_18, FpuDenorm3to1
  port :din2_din1_nz_26_24 => [:i_fpu_denorm_26_18, :din2_din1_nz_hi]
  port :din2_din1_denorm_26_24 => [:i_fpu_denorm_26_18, :din2_din1_denorm_hi]
  port :din2_din1_nz_23_21 => [:i_fpu_denorm_26_18, :din2_din1_nz_mid]
  port :din2_din1_denorm_23_21 => [:i_fpu_denorm_26_18, :din2_din1_denorm_mid]
  port :din2_din1_nz_20_18 => [:i_fpu_denorm_26_18, :din2_din1_nz_lo]
  port :din2_din1_denorm_20_18 => [:i_fpu_denorm_26_18, :din2_din1_denorm_lo]
  port [:i_fpu_denorm_26_18, :din2_din1_nz] => :din2_din1_nz_26_18
  port [:i_fpu_denorm_26_18, :din2_din1_denorm] => :din2_din1_denorm_26_18

  instance :i_fpu_denorm_17_9, FpuDenorm3to1
  port :din2_din1_nz_17_15 => [:i_fpu_denorm_17_9, :din2_din1_nz_hi]
  port :din2_din1_denorm_17_15 => [:i_fpu_denorm_17_9, :din2_din1_denorm_hi]
  port :din2_din1_nz_14_12 => [:i_fpu_denorm_17_9, :din2_din1_nz_mid]
  port :din2_din1_denorm_14_12 => [:i_fpu_denorm_17_9, :din2_din1_denorm_mid]
  port :din2_din1_nz_11_9 => [:i_fpu_denorm_17_9, :din2_din1_nz_lo]
  port :din2_din1_denorm_11_9 => [:i_fpu_denorm_17_9, :din2_din1_denorm_lo]
  port [:i_fpu_denorm_17_9, :din2_din1_nz] => :din2_din1_nz_17_9
  port [:i_fpu_denorm_17_9, :din2_din1_denorm] => :din2_din1_denorm_17_9

  instance :i_fpu_denorm_8_0, FpuDenorm3to1
  port :din2_din1_nz_8_6 => [:i_fpu_denorm_8_0, :din2_din1_nz_hi]
  port :din2_din1_denorm_8_6 => [:i_fpu_denorm_8_0, :din2_din1_denorm_hi]
  port :din2_din1_nz_5_3 => [:i_fpu_denorm_8_0, :din2_din1_nz_mid]
  port :din2_din1_denorm_5_3 => [:i_fpu_denorm_8_0, :din2_din1_denorm_mid]
  port :din2_din1_nz_2_0 => [:i_fpu_denorm_8_0, :din2_din1_nz_lo]
  port :din2_din1_denorm_2_0 => [:i_fpu_denorm_8_0, :din2_din1_denorm_lo]
  port [:i_fpu_denorm_8_0, :din2_din1_nz] => :din2_din1_nz_8_0
  port [:i_fpu_denorm_8_0, :din2_din1_denorm] => :din2_din1_denorm_8_0

  instance :i_fpu_denorm_53_27, FpuDenorm3to1
  port :din2_din1_nz_53_45 => [:i_fpu_denorm_53_27, :din2_din1_nz_hi]
  port :din2_din1_denorm_53_45 => [:i_fpu_denorm_53_27, :din2_din1_denorm_hi]
  port :din2_din1_nz_44_36 => [:i_fpu_denorm_53_27, :din2_din1_nz_mid]
  port :din2_din1_denorm_44_36 => [:i_fpu_denorm_53_27, :din2_din1_denorm_mid]
  port :din2_din1_nz_35_27 => [:i_fpu_denorm_53_27, :din2_din1_nz_lo]
  port :din2_din1_denorm_35_27 => [:i_fpu_denorm_53_27, :din2_din1_denorm_lo]
  port [:i_fpu_denorm_53_27, :din2_din1_nz] => :din2_din1_nz_53_27
  port [:i_fpu_denorm_53_27, :din2_din1_denorm] => :din2_din1_denorm_53_27

  instance :i_fpu_denorm_26_0, FpuDenorm3to1
  port :din2_din1_nz_26_18 => [:i_fpu_denorm_26_0, :din2_din1_nz_hi]
  port :din2_din1_denorm_26_18 => [:i_fpu_denorm_26_0, :din2_din1_denorm_hi]
  port :din2_din1_nz_17_9 => [:i_fpu_denorm_26_0, :din2_din1_nz_mid]
  port :din2_din1_denorm_17_9 => [:i_fpu_denorm_26_0, :din2_din1_denorm_mid]
  port :din2_din1_nz_8_0 => [:i_fpu_denorm_26_0, :din2_din1_nz_lo]
  port :din2_din1_denorm_8_0 => [:i_fpu_denorm_26_0, :din2_din1_denorm_lo]
  port [:i_fpu_denorm_26_0, :din2_din1_nz] => :din2_din1_nz_26_0
  port [:i_fpu_denorm_26_0, :din2_din1_denorm] => :din2_din1_denorm_26_0

  behavior do
    _din2_din1_denorm_1 = ((din2_din1_nz_53_27 & din2_din1_denorm_53_27) | ((~din2_din1_nz_53_27) & (~din2_din1_nz_26_0)))
    din2_din1_denorm <= (_din2_din1_denorm_1 | ((~din2_din1_nz_53_27) & din2_din1_denorm_26_0))
    din2_din1_denorm_inv <= (~din2_din1_denorm)
    din2_din1_denorma <= din2_din1_denorm
    din2_din1_denorm_inva <= din2_din1_denorm_inv
    i_fpu_denorm_53_51_din1 <= din1[53..51]
    i_fpu_denorm_53_51_din2 <= din2[53..51]
    i_fpu_denorm_50_48_din1 <= din1[50..48]
    i_fpu_denorm_50_48_din2 <= din2[50..48]
    i_fpu_denorm_47_45_din1 <= din1[47..45]
    i_fpu_denorm_47_45_din2 <= din2[47..45]
    i_fpu_denorm_44_42_din1 <= din1[44..42]
    i_fpu_denorm_44_42_din2 <= din2[44..42]
    i_fpu_denorm_41_39_din1 <= din1[41..39]
    i_fpu_denorm_41_39_din2 <= din2[41..39]
    i_fpu_denorm_38_36_din1 <= din1[38..36]
    i_fpu_denorm_38_36_din2 <= din2[38..36]
    i_fpu_denorm_35_33_din1 <= din1[35..33]
    i_fpu_denorm_35_33_din2 <= din2[35..33]
    i_fpu_denorm_32_30_din1 <= din1[32..30]
    i_fpu_denorm_32_30_din2 <= din2[32..30]
    i_fpu_denorm_29_27_din1 <= din1[29..27]
    i_fpu_denorm_29_27_din2 <= din2[29..27]
    i_fpu_denorm_26_24_din1 <= din1[26..24]
    i_fpu_denorm_26_24_din2 <= din2[26..24]
    i_fpu_denorm_23_21_din1 <= din1[23..21]
    i_fpu_denorm_23_21_din2 <= din2[23..21]
    i_fpu_denorm_20_18_din1 <= din1[20..18]
    i_fpu_denorm_20_18_din2 <= din2[20..18]
    i_fpu_denorm_17_15_din1 <= din1[17..15]
    i_fpu_denorm_17_15_din2 <= din2[17..15]
    i_fpu_denorm_14_12_din1 <= din1[14..12]
    i_fpu_denorm_14_12_din2 <= din2[14..12]
    i_fpu_denorm_11_9_din1 <= din1[11..9]
    i_fpu_denorm_11_9_din2 <= din2[11..9]
    i_fpu_denorm_8_6_din1 <= din1[8..6]
    i_fpu_denorm_8_6_din2 <= din2[8..6]
    i_fpu_denorm_5_3_din1 <= din1[5..3]
    i_fpu_denorm_5_3_din2 <= din2[5..3]
    i_fpu_denorm_2_0_din1 <= din1[2..0]
    i_fpu_denorm_2_0_din2 <= din2[2..0]
  end
end
