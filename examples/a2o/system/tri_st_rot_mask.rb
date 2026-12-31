# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
#
# //  Description:  XU Rotate - Mask Component
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_rot_mask.v:35 (fixed configuration)
class TriStRotMask < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_rot_mask"
  end

  input :mb, width: 6
  input :me_b, width: 6
  input :zm
  input :mb_gt_me
  output :mask, width: 64

  wire :mask_en_and
  wire :mask_en_mb
  wire :mask_en_me
  wire :mask0_b, width: 64
  wire :mask1_b, width: 64
  wire :mask2_b, width: 64
  wire :mb_mask, width: 64
  wire :me_mask, width: 64
  wire :mb_msk45, width: 3
  wire :mb_msk45_b, width: 3
  wire :mb_msk23, width: 3
  wire :mb_msk23_b, width: 3
  wire :mb_msk01, width: 3
  wire :mb_msk01_b, width: 3
  wire :mb_msk25, width: 15
  wire :mb_msk25_b, width: 15
  wire :mb_msk01bb, width: 3
  wire :mb_msk01bbb, width: 3
  wire :me_msk01, width: 3
  wire :me_msk01_b, width: 3
  wire :me_msk23, width: 3
  wire :me_msk23_b, width: 3
  wire :me_msk45, width: 3
  wire :me_msk45_b, width: 3
  wire :me_msk25, width: 15
  wire :me_msk25_b, width: 15
  wire :me_msk01bbb, width: 3
  wire :me_msk01bb, width: 3
  wire :mb_msk45_0_0
  wire :mb_msk45_1_1
  wire :mb_msk45_2_2
  wire :mb_msk23_0_0
  wire :mb_msk23_1_1
  wire :mb_msk23_2_2
  wire :mb_msk01_0_0
  wire :mb_msk01_1_1
  wire :mb_msk01_2_2
  wire :mb_msk45_b_0_0
  wire :mb_msk45_b_1_1
  wire :mb_msk45_b_2_2
  wire :mb_msk23_b_0_0
  wire :mb_msk23_b_1_1
  wire :mb_msk23_b_2_2
  wire :mb_msk01_b_0_0
  wire :mb_msk01_b_1_1
  wire :mb_msk01_b_2_2
  wire :mb_msk25_0_0
  wire :mb_msk25_1_1
  wire :mb_msk25_2_2
  wire :mb_msk25_3_3
  wire :mb_msk25_4_4
  wire :mb_msk25_5_5
  wire :mb_msk25_6_6
  wire :mb_msk25_7_7
  wire :mb_msk25_8_8
  wire :mb_msk25_9_9
  wire :mb_msk25_10_10
  wire :mb_msk25_11_11
  wire :mb_msk25_12_12
  wire :mb_msk25_13_13
  wire :mb_msk25_14_14
  wire :mb_msk01bb_0_0
  wire :mb_msk01bb_1_1
  wire :mb_msk01bb_2_2
  wire :mb_msk25_b_0_0
  wire :mb_msk25_b_1_1
  wire :mb_msk25_b_2_2
  wire :mb_msk25_b_3_3
  wire :mb_msk25_b_4_4
  wire :mb_msk25_b_5_5
  wire :mb_msk25_b_6_6
  wire :mb_msk25_b_7_7
  wire :mb_msk25_b_8_8
  wire :mb_msk25_b_9_9
  wire :mb_msk25_b_10_10
  wire :mb_msk25_b_11_11
  wire :mb_msk25_b_12_12
  wire :mb_msk25_b_13_13
  wire :mb_msk25_b_14_14
  wire :mb_msk01bbb_0_0
  wire :mb_msk01bbb_1_1
  wire :mb_msk01bbb_2_2
  wire :mb_mask_1_1
  wire :mb_mask_2_2
  wire :mb_mask_3_3
  wire :mb_mask_4_4
  wire :mb_mask_5_5
  wire :mb_mask_6_6
  wire :mb_mask_7_7
  wire :mb_mask_8_8
  wire :mb_mask_9_9
  wire :mb_mask_10_10
  wire :mb_mask_11_11
  wire :mb_mask_12_12
  wire :mb_mask_13_13
  wire :mb_mask_14_14
  wire :mb_mask_15_15
  wire :mb_mask_16_16
  wire :mb_mask_17_17
  wire :mb_mask_18_18
  wire :mb_mask_19_19
  wire :mb_mask_20_20
  wire :mb_mask_21_21
  wire :mb_mask_22_22
  wire :mb_mask_23_23
  wire :mb_mask_24_24
  wire :mb_mask_25_25
  wire :mb_mask_26_26
  wire :mb_mask_27_27
  wire :mb_mask_28_28
  wire :mb_mask_29_29
  wire :mb_mask_30_30
  wire :mb_mask_31_31
  wire :mb_mask_32_32
  wire :mb_mask_33_33
  wire :mb_mask_34_34
  wire :mb_mask_35_35
  wire :mb_mask_36_36
  wire :mb_mask_37_37
  wire :mb_mask_38_38
  wire :mb_mask_39_39
  wire :mb_mask_40_40
  wire :mb_mask_41_41
  wire :mb_mask_42_42
  wire :mb_mask_43_43
  wire :mb_mask_44_44
  wire :mb_mask_45_45
  wire :mb_mask_46_46
  wire :mb_mask_47_47
  wire :mb_mask_48_48
  wire :mb_mask_49_49
  wire :mb_mask_50_50
  wire :mb_mask_51_51
  wire :mb_mask_52_52
  wire :mb_mask_53_53
  wire :mb_mask_54_54
  wire :mb_mask_55_55
  wire :mb_mask_56_56
  wire :mb_mask_57_57
  wire :mb_mask_58_58
  wire :mb_mask_59_59
  wire :mb_mask_60_60
  wire :mb_mask_61_61
  wire :mb_mask_62_62
  wire :mb_mask_63_63
  wire :me_msk45_0_0
  wire :me_msk45_1_1
  wire :me_msk45_2_2
  wire :me_msk23_0_0
  wire :me_msk23_1_1
  wire :me_msk23_2_2
  wire :me_msk01_0_0
  wire :me_msk01_1_1
  wire :me_msk01_2_2
  wire :me_msk45_b_0_0
  wire :me_msk45_b_1_1
  wire :me_msk45_b_2_2
  wire :me_msk23_b_0_0
  wire :me_msk23_b_1_1
  wire :me_msk23_b_2_2
  wire :me_msk01_b_0_0
  wire :me_msk01_b_1_1
  wire :me_msk01_b_2_2
  wire :me_msk25_0_0
  wire :me_msk25_1_1
  wire :me_msk25_2_2
  wire :me_msk25_3_3
  wire :me_msk25_4_4
  wire :me_msk25_5_5
  wire :me_msk25_6_6
  wire :me_msk25_7_7
  wire :me_msk25_8_8
  wire :me_msk25_9_9
  wire :me_msk25_10_10
  wire :me_msk25_11_11
  wire :me_msk25_12_12
  wire :me_msk25_13_13
  wire :me_msk25_14_14
  wire :me_msk01bb_0_0
  wire :me_msk01bb_1_1
  wire :me_msk01bb_2_2
  wire :me_msk25_b_0_0
  wire :me_msk25_b_1_1
  wire :me_msk25_b_2_2
  wire :me_msk25_b_3_3
  wire :me_msk25_b_4_4
  wire :me_msk25_b_5_5
  wire :me_msk25_b_6_6
  wire :me_msk25_b_7_7
  wire :me_msk25_b_8_8
  wire :me_msk25_b_9_9
  wire :me_msk25_b_10_10
  wire :me_msk25_b_11_11
  wire :me_msk25_b_12_12
  wire :me_msk25_b_13_13
  wire :me_msk25_b_14_14
  wire :me_msk01bbb_0_0
  wire :me_msk01bbb_1_1
  wire :me_msk01bbb_2_2
  wire :me_mask_0_0
  wire :me_mask_1_1
  wire :me_mask_2_2
  wire :me_mask_3_3
  wire :me_mask_4_4
  wire :me_mask_5_5
  wire :me_mask_6_6
  wire :me_mask_7_7
  wire :me_mask_8_8
  wire :me_mask_9_9
  wire :me_mask_10_10
  wire :me_mask_11_11
  wire :me_mask_12_12
  wire :me_mask_13_13
  wire :me_mask_14_14
  wire :me_mask_15_15
  wire :me_mask_16_16
  wire :me_mask_17_17
  wire :me_mask_18_18
  wire :me_mask_19_19
  wire :me_mask_20_20
  wire :me_mask_21_21
  wire :me_mask_22_22
  wire :me_mask_23_23
  wire :me_mask_24_24
  wire :me_mask_25_25
  wire :me_mask_26_26
  wire :me_mask_27_27
  wire :me_mask_28_28
  wire :me_mask_29_29
  wire :me_mask_30_30
  wire :me_mask_31_31
  wire :me_mask_32_32
  wire :me_mask_33_33
  wire :me_mask_34_34
  wire :me_mask_35_35
  wire :me_mask_36_36
  wire :me_mask_37_37
  wire :me_mask_38_38
  wire :me_mask_39_39
  wire :me_mask_40_40
  wire :me_mask_41_41
  wire :me_mask_42_42
  wire :me_mask_43_43
  wire :me_mask_44_44
  wire :me_mask_45_45
  wire :me_mask_46_46
  wire :me_mask_47_47
  wire :me_mask_48_48
  wire :me_mask_49_49
  wire :me_mask_50_50
  wire :me_mask_51_51
  wire :me_mask_52_52
  wire :me_mask_53_53
  wire :me_mask_54_54
  wire :me_mask_55_55
  wire :me_mask_56_56
  wire :me_mask_57_57
  wire :me_mask_58_58
  wire :me_mask_59_59
  wire :me_mask_60_60
  wire :me_mask_61_61
  wire :me_mask_62_62

  behavior do
    mask_en_and <= ((~mb_gt_me) & (~zm))
    mask_en_mb <= (mb_gt_me & (~zm))
    mask_en_me <= (mb_gt_me & (~zm))
    mask0_b <= (~((mb_mask & me_mask) & mask_en_and.replicate(64)))
    mask1_b <= (~(mb_mask & mask_en_mb.replicate(64)))
    mask2_b <= (~(me_mask & mask_en_me.replicate(64)))
    mask <= (~((mask0_b & mask1_b) & mask2_b))
    mb_msk45_0_0 <= (~(mb[1] & mb[0]))
    mb_msk45_1_1 <= (~mb[1])
    mb_msk45_2_2 <= (~(mb[1] | mb[0]))
    mb_msk45 <= cat(mb_msk45_2_2, mb_msk45_1_1, mb_msk45_0_0)
    mb_msk23_0_0 <= (~(mb[3] & mb[2]))
    mb_msk23_1_1 <= (~mb[3])
    mb_msk23_2_2 <= (~(mb[3] | mb[2]))
    mb_msk23 <= cat(mb_msk23_2_2, mb_msk23_1_1, mb_msk23_0_0)
    mb_msk01_0_0 <= (~(mb[5] & mb[4]))
    mb_msk01_1_1 <= (~mb[5])
    mb_msk01_2_2 <= (~(mb[5] | mb[4]))
    mb_msk01 <= cat(mb_msk01_2_2, mb_msk01_1_1, mb_msk01_0_0)
    mb_msk45_b_0_0 <= (~mb_msk45_0_0)
    mb_msk45_b_1_1 <= (~mb_msk45_1_1)
    mb_msk45_b_2_2 <= (~mb_msk45_2_2)
    mb_msk45_b <= cat(mb_msk45_b_2_2, mb_msk45_b_1_1, mb_msk45_b_0_0)
    mb_msk23_b_0_0 <= (~mb_msk23_0_0)
    mb_msk23_b_1_1 <= (~mb_msk23_1_1)
    mb_msk23_b_2_2 <= (~mb_msk23_2_2)
    mb_msk23_b <= cat(mb_msk23_b_2_2, mb_msk23_b_1_1, mb_msk23_b_0_0)
    mb_msk01_b_0_0 <= (~mb_msk01_0_0)
    mb_msk01_b_1_1 <= (~mb_msk01_1_1)
    mb_msk01_b_2_2 <= (~mb_msk01_2_2)
    mb_msk01_b <= cat(mb_msk01_b_2_2, mb_msk01_b_1_1, mb_msk01_b_0_0)
    mb_msk25_0_0 <= (~(mb_msk23_b_0_0 & mb_msk45_b_0_0))
    mb_msk25_1_1 <= (~(mb_msk23_b_0_0 & mb_msk45_b_1_1))
    mb_msk25_2_2 <= (~(mb_msk23_b_0_0 & mb_msk45_b_2_2))
    mb_msk25_3_3 <= (~mb_msk23_b_0_0)
    mb_msk25_4_4 <= (~(mb_msk23_b_1_1 & (mb_msk23_b_0_0 | mb_msk45_b_0_0)))
    mb_msk25_5_5 <= (~(mb_msk23_b_1_1 & (mb_msk23_b_0_0 | mb_msk45_b_1_1)))
    mb_msk25_6_6 <= (~(mb_msk23_b_1_1 & (mb_msk23_b_0_0 | mb_msk45_b_2_2)))
    mb_msk25_7_7 <= (~mb_msk23_b_1_1)
    mb_msk25_8_8 <= (~(mb_msk23_b_2_2 & (mb_msk23_b_1_1 | mb_msk45_b_0_0)))
    mb_msk25_9_9 <= (~(mb_msk23_b_2_2 & (mb_msk23_b_1_1 | mb_msk45_b_1_1)))
    mb_msk25_10_10 <= (~(mb_msk23_b_2_2 & (mb_msk23_b_1_1 | mb_msk45_b_2_2)))
    mb_msk25_11_11 <= (~mb_msk23_b_2_2)
    mb_msk25_12_12 <= (~(mb_msk23_b_2_2 | mb_msk45_b_0_0))
    mb_msk25_13_13 <= (~(mb_msk23_b_2_2 | mb_msk45_b_1_1))
    mb_msk25_14_14 <= (~(mb_msk23_b_2_2 | mb_msk45_b_2_2))
    mb_msk25 <= cat(
      mb_msk25_14_14, mb_msk25_13_13, mb_msk25_12_12, mb_msk25_11_11, mb_msk25_10_10, mb_msk25_9_9,
      mb_msk25_8_8, mb_msk25_7_7, mb_msk25_6_6, mb_msk25_5_5, mb_msk25_4_4, mb_msk25_3_3,
      mb_msk25_2_2, mb_msk25_1_1, mb_msk25_0_0
    )
    mb_msk01bb_0_0 <= (~mb_msk01_b_0_0)
    mb_msk01bb_1_1 <= (~mb_msk01_b_1_1)
    mb_msk01bb_2_2 <= (~mb_msk01_b_2_2)
    mb_msk01bb <= cat(mb_msk01bb_2_2, mb_msk01bb_1_1, mb_msk01bb_0_0)
    mb_msk25_b_0_0 <= (~mb_msk25_0_0)
    mb_msk25_b_1_1 <= (~mb_msk25_1_1)
    mb_msk25_b_2_2 <= (~mb_msk25_2_2)
    mb_msk25_b_3_3 <= (~mb_msk25_3_3)
    mb_msk25_b_4_4 <= (~mb_msk25_4_4)
    mb_msk25_b_5_5 <= (~mb_msk25_5_5)
    mb_msk25_b_6_6 <= (~mb_msk25_6_6)
    mb_msk25_b_7_7 <= (~mb_msk25_7_7)
    mb_msk25_b_8_8 <= (~mb_msk25_8_8)
    mb_msk25_b_9_9 <= (~mb_msk25_9_9)
    mb_msk25_b_10_10 <= (~mb_msk25_10_10)
    mb_msk25_b_11_11 <= (~mb_msk25_11_11)
    mb_msk25_b_12_12 <= (~mb_msk25_12_12)
    mb_msk25_b_13_13 <= (~mb_msk25_13_13)
    mb_msk25_b_14_14 <= (~mb_msk25_14_14)
    mb_msk25_b <= cat(
      mb_msk25_b_14_14, mb_msk25_b_13_13, mb_msk25_b_12_12, mb_msk25_b_11_11, mb_msk25_b_10_10,
      mb_msk25_b_9_9, mb_msk25_b_8_8, mb_msk25_b_7_7, mb_msk25_b_6_6, mb_msk25_b_5_5, mb_msk25_b_4_4,
      mb_msk25_b_3_3, mb_msk25_b_2_2, mb_msk25_b_1_1, mb_msk25_b_0_0
    )
    mb_msk01bbb_0_0 <= (~mb_msk01bb_0_0)
    mb_msk01bbb_1_1 <= (~mb_msk01bb_1_1)
    mb_msk01bbb_2_2 <= (~mb_msk01bb_2_2)
    mb_msk01bbb <= cat(mb_msk01bbb_2_2, mb_msk01bbb_1_1, mb_msk01bbb_0_0)
    mb_mask_1_1 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_0_0))
    mb_mask_2_2 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_1_1))
    mb_mask_3_3 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_2_2))
    mb_mask_4_4 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_3_3))
    mb_mask_5_5 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_4_4))
    mb_mask_6_6 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_5_5))
    mb_mask_7_7 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_6_6))
    mb_mask_8_8 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_7_7))
    mb_mask_9_9 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_8_8))
    mb_mask_10_10 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_9_9))
    mb_mask_11_11 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_10_10))
    mb_mask_12_12 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_11_11))
    mb_mask_13_13 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_12_12))
    mb_mask_14_14 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_13_13))
    mb_mask_15_15 <= (~(mb_msk01bbb_0_0 & mb_msk25_b_14_14))
    mb_mask_16_16 <= (~mb_msk01bbb_0_0)
    mb_mask_17_17 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_0_0)))
    mb_mask_18_18 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_1_1)))
    mb_mask_19_19 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_2_2)))
    mb_mask_20_20 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_3_3)))
    mb_mask_21_21 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_4_4)))
    mb_mask_22_22 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_5_5)))
    mb_mask_23_23 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_6_6)))
    mb_mask_24_24 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_7_7)))
    mb_mask_25_25 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_8_8)))
    mb_mask_26_26 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_9_9)))
    mb_mask_27_27 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_10_10)))
    mb_mask_28_28 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_11_11)))
    mb_mask_29_29 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_12_12)))
    mb_mask_30_30 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_13_13)))
    mb_mask_31_31 <= (~(mb_msk01bbb_1_1 & (mb_msk01bbb_0_0 | mb_msk25_b_14_14)))
    mb_mask_32_32 <= (~mb_msk01bbb_1_1)
    mb_mask_33_33 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_0_0)))
    mb_mask_34_34 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_1_1)))
    mb_mask_35_35 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_2_2)))
    mb_mask_36_36 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_3_3)))
    mb_mask_37_37 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_4_4)))
    mb_mask_38_38 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_5_5)))
    mb_mask_39_39 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_6_6)))
    mb_mask_40_40 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_7_7)))
    mb_mask_41_41 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_8_8)))
    mb_mask_42_42 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_9_9)))
    mb_mask_43_43 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_10_10)))
    mb_mask_44_44 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_11_11)))
    mb_mask_45_45 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_12_12)))
    mb_mask_46_46 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_13_13)))
    mb_mask_47_47 <= (~(mb_msk01bbb_2_2 & (mb_msk01bbb_1_1 | mb_msk25_b_14_14)))
    mb_mask_48_48 <= (~mb_msk01bbb_2_2)
    mb_mask_49_49 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_0_0))
    mb_mask_50_50 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_1_1))
    mb_mask_51_51 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_2_2))
    mb_mask_52_52 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_3_3))
    mb_mask_53_53 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_4_4))
    mb_mask_54_54 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_5_5))
    mb_mask_55_55 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_6_6))
    mb_mask_56_56 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_7_7))
    mb_mask_57_57 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_8_8))
    mb_mask_58_58 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_9_9))
    mb_mask_59_59 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_10_10))
    mb_mask_60_60 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_11_11))
    mb_mask_61_61 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_12_12))
    mb_mask_62_62 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_13_13))
    mb_mask_63_63 <= (~(mb_msk01bbb_2_2 | mb_msk25_b_14_14))
    mb_mask <= cat(
      mb_mask_63_63, mb_mask_62_62, mb_mask_61_61, mb_mask_60_60, mb_mask_59_59, mb_mask_58_58,
      mb_mask_57_57, mb_mask_56_56, mb_mask_55_55, mb_mask_54_54, mb_mask_53_53, mb_mask_52_52,
      mb_mask_51_51, mb_mask_50_50, mb_mask_49_49, mb_mask_48_48, mb_mask_47_47, mb_mask_46_46,
      mb_mask_45_45, mb_mask_44_44, mb_mask_43_43, mb_mask_42_42, mb_mask_41_41, mb_mask_40_40,
      mb_mask_39_39, mb_mask_38_38, mb_mask_37_37, mb_mask_36_36, mb_mask_35_35, mb_mask_34_34,
      mb_mask_33_33, mb_mask_32_32, mb_mask_31_31, mb_mask_30_30, mb_mask_29_29, mb_mask_28_28,
      mb_mask_27_27, mb_mask_26_26, mb_mask_25_25, mb_mask_24_24, mb_mask_23_23, mb_mask_22_22,
      mb_mask_21_21, mb_mask_20_20, mb_mask_19_19, mb_mask_18_18, mb_mask_17_17, mb_mask_16_16,
      mb_mask_15_15, mb_mask_14_14, mb_mask_13_13, mb_mask_12_12, mb_mask_11_11, mb_mask_10_10,
      mb_mask_9_9, mb_mask_8_8, mb_mask_7_7, mb_mask_6_6, mb_mask_5_5, mb_mask_4_4, mb_mask_3_3,
      mb_mask_2_2, mb_mask_1_1, lit(1, width: 1)
    )
    me_msk45_0_0 <= (~(me_b[1] | me_b[0]))
    me_msk45_1_1 <= (~me_b[1])
    me_msk45_2_2 <= (~(me_b[1] & me_b[0]))
    me_msk45 <= cat(me_msk45_2_2, me_msk45_1_1, me_msk45_0_0)
    me_msk23_0_0 <= (~(me_b[3] | me_b[2]))
    me_msk23_1_1 <= (~me_b[3])
    me_msk23_2_2 <= (~(me_b[3] & me_b[2]))
    me_msk23 <= cat(me_msk23_2_2, me_msk23_1_1, me_msk23_0_0)
    me_msk01_0_0 <= (~(me_b[5] | me_b[4]))
    me_msk01_1_1 <= (~me_b[5])
    me_msk01_2_2 <= (~(me_b[5] & me_b[4]))
    me_msk01 <= cat(me_msk01_2_2, me_msk01_1_1, me_msk01_0_0)
    me_msk45_b_0_0 <= (~me_msk45_0_0)
    me_msk45_b_1_1 <= (~me_msk45_1_1)
    me_msk45_b_2_2 <= (~me_msk45_2_2)
    me_msk45_b <= cat(me_msk45_b_2_2, me_msk45_b_1_1, me_msk45_b_0_0)
    me_msk23_b_0_0 <= (~me_msk23_0_0)
    me_msk23_b_1_1 <= (~me_msk23_1_1)
    me_msk23_b_2_2 <= (~me_msk23_2_2)
    me_msk23_b <= cat(me_msk23_b_2_2, me_msk23_b_1_1, me_msk23_b_0_0)
    me_msk01_b_0_0 <= (~me_msk01_0_0)
    me_msk01_b_1_1 <= (~me_msk01_1_1)
    me_msk01_b_2_2 <= (~me_msk01_2_2)
    me_msk01_b <= cat(me_msk01_b_2_2, me_msk01_b_1_1, me_msk01_b_0_0)
    me_msk25_0_0 <= (~(me_msk23_b_0_0 | me_msk45_b_0_0))
    me_msk25_1_1 <= (~(me_msk23_b_0_0 | me_msk45_b_1_1))
    me_msk25_2_2 <= (~(me_msk23_b_0_0 | me_msk45_b_2_2))
    me_msk25_3_3 <= (~me_msk23_b_0_0)
    me_msk25_4_4 <= (~(me_msk23_b_0_0 & (me_msk23_b_1_1 | me_msk45_b_0_0)))
    me_msk25_5_5 <= (~(me_msk23_b_0_0 & (me_msk23_b_1_1 | me_msk45_b_1_1)))
    me_msk25_6_6 <= (~(me_msk23_b_0_0 & (me_msk23_b_1_1 | me_msk45_b_2_2)))
    me_msk25_7_7 <= (~me_msk23_b_1_1)
    me_msk25_8_8 <= (~(me_msk23_b_1_1 & (me_msk23_b_2_2 | me_msk45_b_0_0)))
    me_msk25_9_9 <= (~(me_msk23_b_1_1 & (me_msk23_b_2_2 | me_msk45_b_1_1)))
    me_msk25_10_10 <= (~(me_msk23_b_1_1 & (me_msk23_b_2_2 | me_msk45_b_2_2)))
    me_msk25_11_11 <= (~me_msk23_b_2_2)
    me_msk25_12_12 <= (~(me_msk23_b_2_2 & me_msk45_b_0_0))
    me_msk25_13_13 <= (~(me_msk23_b_2_2 & me_msk45_b_1_1))
    me_msk25_14_14 <= (~(me_msk23_b_2_2 & me_msk45_b_2_2))
    me_msk25 <= cat(
      me_msk25_14_14, me_msk25_13_13, me_msk25_12_12, me_msk25_11_11, me_msk25_10_10, me_msk25_9_9,
      me_msk25_8_8, me_msk25_7_7, me_msk25_6_6, me_msk25_5_5, me_msk25_4_4, me_msk25_3_3,
      me_msk25_2_2, me_msk25_1_1, me_msk25_0_0
    )
    me_msk01bb_0_0 <= (~me_msk01_b_0_0)
    me_msk01bb_1_1 <= (~me_msk01_b_1_1)
    me_msk01bb_2_2 <= (~me_msk01_b_2_2)
    me_msk01bb <= cat(me_msk01bb_2_2, me_msk01bb_1_1, me_msk01bb_0_0)
    me_msk25_b_0_0 <= (~me_msk25_0_0)
    me_msk25_b_1_1 <= (~me_msk25_1_1)
    me_msk25_b_2_2 <= (~me_msk25_2_2)
    me_msk25_b_3_3 <= (~me_msk25_3_3)
    me_msk25_b_4_4 <= (~me_msk25_4_4)
    me_msk25_b_5_5 <= (~me_msk25_5_5)
    me_msk25_b_6_6 <= (~me_msk25_6_6)
    me_msk25_b_7_7 <= (~me_msk25_7_7)
    me_msk25_b_8_8 <= (~me_msk25_8_8)
    me_msk25_b_9_9 <= (~me_msk25_9_9)
    me_msk25_b_10_10 <= (~me_msk25_10_10)
    me_msk25_b_11_11 <= (~me_msk25_11_11)
    me_msk25_b_12_12 <= (~me_msk25_12_12)
    me_msk25_b_13_13 <= (~me_msk25_13_13)
    me_msk25_b_14_14 <= (~me_msk25_14_14)
    me_msk25_b <= cat(
      me_msk25_b_14_14, me_msk25_b_13_13, me_msk25_b_12_12, me_msk25_b_11_11, me_msk25_b_10_10,
      me_msk25_b_9_9, me_msk25_b_8_8, me_msk25_b_7_7, me_msk25_b_6_6, me_msk25_b_5_5, me_msk25_b_4_4,
      me_msk25_b_3_3, me_msk25_b_2_2, me_msk25_b_1_1, me_msk25_b_0_0
    )
    me_msk01bbb_0_0 <= (~me_msk01bb_0_0)
    me_msk01bbb_1_1 <= (~me_msk01bb_1_1)
    me_msk01bbb_2_2 <= (~me_msk01bb_2_2)
    me_msk01bbb <= cat(me_msk01bbb_2_2, me_msk01bbb_1_1, me_msk01bbb_0_0)
    me_mask_0_0 <= (~(me_msk01bbb_0_0 | me_msk25_b_0_0))
    me_mask_1_1 <= (~(me_msk01bbb_0_0 | me_msk25_b_1_1))
    me_mask_2_2 <= (~(me_msk01bbb_0_0 | me_msk25_b_2_2))
    me_mask_3_3 <= (~(me_msk01bbb_0_0 | me_msk25_b_3_3))
    me_mask_4_4 <= (~(me_msk01bbb_0_0 | me_msk25_b_4_4))
    me_mask_5_5 <= (~(me_msk01bbb_0_0 | me_msk25_b_5_5))
    me_mask_6_6 <= (~(me_msk01bbb_0_0 | me_msk25_b_6_6))
    me_mask_7_7 <= (~(me_msk01bbb_0_0 | me_msk25_b_7_7))
    me_mask_8_8 <= (~(me_msk01bbb_0_0 | me_msk25_b_8_8))
    me_mask_9_9 <= (~(me_msk01bbb_0_0 | me_msk25_b_9_9))
    me_mask_10_10 <= (~(me_msk01bbb_0_0 | me_msk25_b_10_10))
    me_mask_11_11 <= (~(me_msk01bbb_0_0 | me_msk25_b_11_11))
    me_mask_12_12 <= (~(me_msk01bbb_0_0 | me_msk25_b_12_12))
    me_mask_13_13 <= (~(me_msk01bbb_0_0 | me_msk25_b_13_13))
    me_mask_14_14 <= (~(me_msk01bbb_0_0 | me_msk25_b_14_14))
    me_mask_15_15 <= (~me_msk01bbb_0_0)
    me_mask_16_16 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_0_0)))
    me_mask_17_17 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_1_1)))
    me_mask_18_18 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_2_2)))
    me_mask_19_19 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_3_3)))
    me_mask_20_20 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_4_4)))
    me_mask_21_21 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_5_5)))
    me_mask_22_22 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_6_6)))
    me_mask_23_23 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_7_7)))
    me_mask_24_24 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_8_8)))
    me_mask_25_25 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_9_9)))
    me_mask_26_26 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_10_10)))
    me_mask_27_27 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_11_11)))
    me_mask_28_28 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_12_12)))
    me_mask_29_29 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_13_13)))
    me_mask_30_30 <= (~(me_msk01bbb_0_0 & (me_msk01bbb_1_1 | me_msk25_b_14_14)))
    me_mask_31_31 <= (~me_msk01bbb_1_1)
    me_mask_32_32 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_0_0)))
    me_mask_33_33 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_1_1)))
    me_mask_34_34 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_2_2)))
    me_mask_35_35 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_3_3)))
    me_mask_36_36 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_4_4)))
    me_mask_37_37 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_5_5)))
    me_mask_38_38 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_6_6)))
    me_mask_39_39 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_7_7)))
    me_mask_40_40 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_8_8)))
    me_mask_41_41 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_9_9)))
    me_mask_42_42 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_10_10)))
    me_mask_43_43 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_11_11)))
    me_mask_44_44 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_12_12)))
    me_mask_45_45 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_13_13)))
    me_mask_46_46 <= (~(me_msk01bbb_1_1 & (me_msk01bbb_2_2 | me_msk25_b_14_14)))
    me_mask_47_47 <= (~me_msk01bbb_2_2)
    me_mask_48_48 <= (~(me_msk01bbb_2_2 & me_msk25_b_0_0))
    me_mask_49_49 <= (~(me_msk01bbb_2_2 & me_msk25_b_1_1))
    me_mask_50_50 <= (~(me_msk01bbb_2_2 & me_msk25_b_2_2))
    me_mask_51_51 <= (~(me_msk01bbb_2_2 & me_msk25_b_3_3))
    me_mask_52_52 <= (~(me_msk01bbb_2_2 & me_msk25_b_4_4))
    me_mask_53_53 <= (~(me_msk01bbb_2_2 & me_msk25_b_5_5))
    me_mask_54_54 <= (~(me_msk01bbb_2_2 & me_msk25_b_6_6))
    me_mask_55_55 <= (~(me_msk01bbb_2_2 & me_msk25_b_7_7))
    me_mask_56_56 <= (~(me_msk01bbb_2_2 & me_msk25_b_8_8))
    me_mask_57_57 <= (~(me_msk01bbb_2_2 & me_msk25_b_9_9))
    me_mask_58_58 <= (~(me_msk01bbb_2_2 & me_msk25_b_10_10))
    me_mask_59_59 <= (~(me_msk01bbb_2_2 & me_msk25_b_11_11))
    me_mask_60_60 <= (~(me_msk01bbb_2_2 & me_msk25_b_12_12))
    me_mask_61_61 <= (~(me_msk01bbb_2_2 & me_msk25_b_13_13))
    me_mask_62_62 <= (~(me_msk01bbb_2_2 & me_msk25_b_14_14))
    me_mask <= cat(
      lit(1, width: 1), me_mask_62_62, me_mask_61_61, me_mask_60_60, me_mask_59_59, me_mask_58_58,
      me_mask_57_57, me_mask_56_56, me_mask_55_55, me_mask_54_54, me_mask_53_53, me_mask_52_52,
      me_mask_51_51, me_mask_50_50, me_mask_49_49, me_mask_48_48, me_mask_47_47, me_mask_46_46,
      me_mask_45_45, me_mask_44_44, me_mask_43_43, me_mask_42_42, me_mask_41_41, me_mask_40_40,
      me_mask_39_39, me_mask_38_38, me_mask_37_37, me_mask_36_36, me_mask_35_35, me_mask_34_34,
      me_mask_33_33, me_mask_32_32, me_mask_31_31, me_mask_30_30, me_mask_29_29, me_mask_28_28,
      me_mask_27_27, me_mask_26_26, me_mask_25_25, me_mask_24_24, me_mask_23_23, me_mask_22_22,
      me_mask_21_21, me_mask_20_20, me_mask_19_19, me_mask_18_18, me_mask_17_17, me_mask_16_16,
      me_mask_15_15, me_mask_14_14, me_mask_13_13, me_mask_12_12, me_mask_11_11, me_mask_10_10,
      me_mask_9_9, me_mask_8_8, me_mask_7_7, me_mask_6_6, me_mask_5_5, me_mask_4_4, me_mask_3_3,
      me_mask_2_2, me_mask_1_1, me_mask_0_0
    )
  end
end
