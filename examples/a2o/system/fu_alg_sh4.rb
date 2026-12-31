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

# dev/verilog/work/fu_alg_sh4.v:33 (fixed configuration)
class FuAlgSh4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_alg_sh4"
  end

  input :ex2_lvl1_shdcd000_b
  input :ex2_lvl1_shdcd001_b
  input :ex2_lvl1_shdcd002_b
  input :ex2_lvl1_shdcd003_b
  input :ex2_lvl2_shdcd000
  input :ex2_lvl2_shdcd004
  input :ex2_lvl2_shdcd008
  input :ex2_lvl2_shdcd012
  input :ex2_sel_special
  input :ex2_b_sign
  input :ex2_b_expo, width: 11
  input :ex2_b_frac, width: 53
  output :ex2_sh_lvl2, width: 68

  wire :ex2_special_fcfid, width: 64
  wire :ex2_sh_lv1, width: 56
  wire :ex2_sh_lv1x_b, width: 54
  wire :ex2_sh_lv1y_b, width: 54
  wire :ex2_sh_lv2x_b, width: 60
  wire :ex2_sh_lv2y_b, width: 60
  wire :ex2_sh_lv2z_b, width: 64
  wire :sh1v2dcd0_cp1
  wire :sh1v3dcd0_cp1_b
  wire :sh1v3dcd0_cp2_b
  wire :sh1v4dcd0_cp1
  wire :sh1v4dcd0_cp2
  wire :sh1v4dcd0_cp3
  wire :sh1v4dcd0_cp4
  wire :sh1v2dcd1_cp1
  wire :sh1v3dcd1_cp1_b
  wire :sh1v3dcd1_cp2_b
  wire :sh1v4dcd1_cp1
  wire :sh1v4dcd1_cp2
  wire :sh1v4dcd1_cp3
  wire :sh1v4dcd1_cp4
  wire :sh1v2dcd2_cp1
  wire :sh1v3dcd2_cp1_b
  wire :sh1v3dcd2_cp2_b
  wire :sh1v4dcd2_cp1
  wire :sh1v4dcd2_cp2
  wire :sh1v4dcd2_cp3
  wire :sh1v4dcd2_cp4
  wire :sh1v2dcd3_cp1
  wire :sh1v3dcd3_cp1_b
  wire :sh1v3dcd3_cp2_b
  wire :sh1v4dcd3_cp1
  wire :sh1v4dcd3_cp2
  wire :sh1v4dcd3_cp3
  wire :sh1v4dcd3_cp4
  wire :sh2v1dcd00_cp1_b
  wire :sh2v2dcd00_cp1
  wire :sh2v3dcd00_cp1_b
  wire :sh2v3dcd00_cp2_b
  wire :sh2v4dcd00_cp1
  wire :sh2v4dcd00_cp2
  wire :sh2v4dcd00_cp3
  wire :sh2v4dcd00_cp4
  wire :sh2v1dcd04_cp1_b
  wire :sh2v2dcd04_cp1
  wire :sh2v3dcd04_cp1_b
  wire :sh2v3dcd04_cp2_b
  wire :sh2v4dcd04_cp1
  wire :sh2v4dcd04_cp2
  wire :sh2v4dcd04_cp3
  wire :sh2v4dcd04_cp4
  wire :sh2v1dcd08_cp1_b
  wire :sh2v2dcd08_cp1
  wire :sh2v3dcd08_cp1_b
  wire :sh2v3dcd08_cp2_b
  wire :sh2v4dcd08_cp1
  wire :sh2v4dcd08_cp2
  wire :sh2v4dcd08_cp3
  wire :sh2v4dcd08_cp4
  wire :sh2v1dcd12_cp1_b
  wire :sh2v2dcd12_cp1
  wire :sh2v3dcd12_cp1_b
  wire :sh2v3dcd12_cp2_b
  wire :sh2v4dcd12_cp1
  wire :sh2v4dcd12_cp2
  wire :sh2v4dcd12_cp3
  wire :sh2v4dcd12_cp4
  wire :sh2v1dcdpp_cp1_b
  wire :sh2v2dcdpp_cp1
  wire :sh2v3dcdpp_cp1_b
  wire :sh2v3dcdpp_cp2_b
  wire :sh2v4dcdpp_cp1
  wire :sh2v4dcdpp_cp2
  wire :sh2v4dcdpp_cp3
  wire :sh2v4dcdpp_cp4
  wire :ex2_special_fcfid_51_0, width: 52
  wire :ex2_special_fcfid_52_52
  wire :ex2_special_fcfid_53_53
  wire :ex2_special_fcfid_54_54
  wire :ex2_special_fcfid_55_55
  wire :ex2_special_fcfid_56_56
  wire :ex2_special_fcfid_57_57
  wire :ex2_special_fcfid_58_58
  wire :ex2_special_fcfid_59_59
  wire :ex2_special_fcfid_60_60
  wire :ex2_special_fcfid_61_61
  wire :ex2_special_fcfid_62_62
  wire :ex2_sh_lv1x_b_0_0
  wire :ex2_sh_lv1x_b_1_1
  wire :ex2_sh_lv1x_b_2_2
  wire :ex2_sh_lv1x_b_3_3
  wire :ex2_sh_lv1x_b_4_4
  wire :ex2_sh_lv1x_b_5_5
  wire :ex2_sh_lv1x_b_6_6
  wire :ex2_sh_lv1x_b_7_7
  wire :ex2_sh_lv1x_b_8_8
  wire :ex2_sh_lv1x_b_9_9
  wire :ex2_sh_lv1x_b_10_10
  wire :ex2_sh_lv1x_b_11_11
  wire :ex2_sh_lv1x_b_12_12
  wire :ex2_sh_lv1x_b_13_13
  wire :ex2_sh_lv1x_b_14_14
  wire :ex2_sh_lv1x_b_15_15
  wire :ex2_sh_lv1x_b_16_16
  wire :ex2_sh_lv1x_b_17_17
  wire :ex2_sh_lv1x_b_18_18
  wire :ex2_sh_lv1x_b_19_19
  wire :ex2_sh_lv1x_b_20_20
  wire :ex2_sh_lv1x_b_21_21
  wire :ex2_sh_lv1x_b_22_22
  wire :ex2_sh_lv1x_b_23_23
  wire :ex2_sh_lv1x_b_24_24
  wire :ex2_sh_lv1x_b_25_25
  wire :ex2_sh_lv1x_b_26_26
  wire :ex2_sh_lv1x_b_27_27
  wire :ex2_sh_lv1x_b_28_28
  wire :ex2_sh_lv1x_b_29_29
  wire :ex2_sh_lv1x_b_30_30
  wire :ex2_sh_lv1x_b_31_31
  wire :ex2_sh_lv1x_b_32_32
  wire :ex2_sh_lv1x_b_33_33
  wire :ex2_sh_lv1x_b_34_34
  wire :ex2_sh_lv1x_b_35_35
  wire :ex2_sh_lv1x_b_36_36
  wire :ex2_sh_lv1x_b_37_37
  wire :ex2_sh_lv1x_b_38_38
  wire :ex2_sh_lv1x_b_39_39
  wire :ex2_sh_lv1x_b_40_40
  wire :ex2_sh_lv1x_b_41_41
  wire :ex2_sh_lv1x_b_42_42
  wire :ex2_sh_lv1x_b_43_43
  wire :ex2_sh_lv1x_b_44_44
  wire :ex2_sh_lv1x_b_45_45
  wire :ex2_sh_lv1x_b_46_46
  wire :ex2_sh_lv1x_b_47_47
  wire :ex2_sh_lv1x_b_48_48
  wire :ex2_sh_lv1x_b_49_49
  wire :ex2_sh_lv1x_b_50_50
  wire :ex2_sh_lv1x_b_51_51
  wire :ex2_sh_lv1x_b_52_52
  wire :ex2_sh_lv1x_b_53_53
  wire :ex2_sh_lv1y_b_0_0
  wire :ex2_sh_lv1y_b_1_1
  wire :ex2_sh_lv1y_b_2_2
  wire :ex2_sh_lv1y_b_3_3
  wire :ex2_sh_lv1y_b_4_4
  wire :ex2_sh_lv1y_b_5_5
  wire :ex2_sh_lv1y_b_6_6
  wire :ex2_sh_lv1y_b_7_7
  wire :ex2_sh_lv1y_b_8_8
  wire :ex2_sh_lv1y_b_9_9
  wire :ex2_sh_lv1y_b_10_10
  wire :ex2_sh_lv1y_b_11_11
  wire :ex2_sh_lv1y_b_12_12
  wire :ex2_sh_lv1y_b_13_13
  wire :ex2_sh_lv1y_b_14_14
  wire :ex2_sh_lv1y_b_15_15
  wire :ex2_sh_lv1y_b_16_16
  wire :ex2_sh_lv1y_b_17_17
  wire :ex2_sh_lv1y_b_18_18
  wire :ex2_sh_lv1y_b_19_19
  wire :ex2_sh_lv1y_b_20_20
  wire :ex2_sh_lv1y_b_21_21
  wire :ex2_sh_lv1y_b_22_22
  wire :ex2_sh_lv1y_b_23_23
  wire :ex2_sh_lv1y_b_24_24
  wire :ex2_sh_lv1y_b_25_25
  wire :ex2_sh_lv1y_b_26_26
  wire :ex2_sh_lv1y_b_27_27
  wire :ex2_sh_lv1y_b_28_28
  wire :ex2_sh_lv1y_b_29_29
  wire :ex2_sh_lv1y_b_30_30
  wire :ex2_sh_lv1y_b_31_31
  wire :ex2_sh_lv1y_b_32_32
  wire :ex2_sh_lv1y_b_33_33
  wire :ex2_sh_lv1y_b_34_34
  wire :ex2_sh_lv1y_b_35_35
  wire :ex2_sh_lv1y_b_36_36
  wire :ex2_sh_lv1y_b_37_37
  wire :ex2_sh_lv1y_b_38_38
  wire :ex2_sh_lv1y_b_39_39
  wire :ex2_sh_lv1y_b_40_40
  wire :ex2_sh_lv1y_b_41_41
  wire :ex2_sh_lv1y_b_42_42
  wire :ex2_sh_lv1y_b_43_43
  wire :ex2_sh_lv1y_b_44_44
  wire :ex2_sh_lv1y_b_45_45
  wire :ex2_sh_lv1y_b_46_46
  wire :ex2_sh_lv1y_b_47_47
  wire :ex2_sh_lv1y_b_48_48
  wire :ex2_sh_lv1y_b_49_49
  wire :ex2_sh_lv1y_b_50_50
  wire :ex2_sh_lv1y_b_51_51
  wire :ex2_sh_lv1y_b_52_52
  wire :ex2_sh_lv1y_b_53_53
  wire :ex2_sh_lv1_0_0
  wire :ex2_sh_lv1_1_1
  wire :ex2_sh_lv1_2_2
  wire :ex2_sh_lv1_3_3
  wire :ex2_sh_lv1_4_4
  wire :ex2_sh_lv1_5_5
  wire :ex2_sh_lv1_6_6
  wire :ex2_sh_lv1_7_7
  wire :ex2_sh_lv1_8_8
  wire :ex2_sh_lv1_9_9
  wire :ex2_sh_lv1_10_10
  wire :ex2_sh_lv1_11_11
  wire :ex2_sh_lv1_12_12
  wire :ex2_sh_lv1_13_13
  wire :ex2_sh_lv1_14_14
  wire :ex2_sh_lv1_15_15
  wire :ex2_sh_lv1_16_16
  wire :ex2_sh_lv1_17_17
  wire :ex2_sh_lv1_18_18
  wire :ex2_sh_lv1_19_19
  wire :ex2_sh_lv1_20_20
  wire :ex2_sh_lv1_21_21
  wire :ex2_sh_lv1_22_22
  wire :ex2_sh_lv1_23_23
  wire :ex2_sh_lv1_24_24
  wire :ex2_sh_lv1_25_25
  wire :ex2_sh_lv1_26_26
  wire :ex2_sh_lv1_27_27
  wire :ex2_sh_lv1_28_28
  wire :ex2_sh_lv1_29_29
  wire :ex2_sh_lv1_30_30
  wire :ex2_sh_lv1_31_31
  wire :ex2_sh_lv1_32_32
  wire :ex2_sh_lv1_33_33
  wire :ex2_sh_lv1_34_34
  wire :ex2_sh_lv1_35_35
  wire :ex2_sh_lv1_36_36
  wire :ex2_sh_lv1_37_37
  wire :ex2_sh_lv1_38_38
  wire :ex2_sh_lv1_39_39
  wire :ex2_sh_lv1_40_40
  wire :ex2_sh_lv1_41_41
  wire :ex2_sh_lv1_42_42
  wire :ex2_sh_lv1_43_43
  wire :ex2_sh_lv1_44_44
  wire :ex2_sh_lv1_45_45
  wire :ex2_sh_lv1_46_46
  wire :ex2_sh_lv1_47_47
  wire :ex2_sh_lv1_48_48
  wire :ex2_sh_lv1_49_49
  wire :ex2_sh_lv1_50_50
  wire :ex2_sh_lv1_51_51
  wire :ex2_sh_lv1_52_52
  wire :ex2_sh_lv1_53_53
  wire :ex2_sh_lv1_54_54
  wire :ex2_sh_lv1_55_55
  wire :ex2_sh_lv2x_b_0_0
  wire :ex2_sh_lv2x_b_1_1
  wire :ex2_sh_lv2x_b_2_2
  wire :ex2_sh_lv2x_b_3_3
  wire :ex2_sh_lv2x_b_4_4
  wire :ex2_sh_lv2x_b_5_5
  wire :ex2_sh_lv2x_b_6_6
  wire :ex2_sh_lv2x_b_7_7
  wire :ex2_sh_lv2x_b_8_8
  wire :ex2_sh_lv2x_b_9_9
  wire :ex2_sh_lv2x_b_10_10
  wire :ex2_sh_lv2x_b_11_11
  wire :ex2_sh_lv2x_b_12_12
  wire :ex2_sh_lv2x_b_13_13
  wire :ex2_sh_lv2x_b_14_14
  wire :ex2_sh_lv2x_b_15_15
  wire :ex2_sh_lv2x_b_16_16
  wire :ex2_sh_lv2x_b_17_17
  wire :ex2_sh_lv2x_b_18_18
  wire :ex2_sh_lv2x_b_19_19
  wire :ex2_sh_lv2x_b_20_20
  wire :ex2_sh_lv2x_b_21_21
  wire :ex2_sh_lv2x_b_22_22
  wire :ex2_sh_lv2x_b_23_23
  wire :ex2_sh_lv2x_b_24_24
  wire :ex2_sh_lv2x_b_25_25
  wire :ex2_sh_lv2x_b_26_26
  wire :ex2_sh_lv2x_b_27_27
  wire :ex2_sh_lv2x_b_28_28
  wire :ex2_sh_lv2x_b_29_29
  wire :ex2_sh_lv2x_b_30_30
  wire :ex2_sh_lv2x_b_31_31
  wire :ex2_sh_lv2x_b_32_32
  wire :ex2_sh_lv2x_b_33_33
  wire :ex2_sh_lv2x_b_34_34
  wire :ex2_sh_lv2x_b_35_35
  wire :ex2_sh_lv2x_b_36_36
  wire :ex2_sh_lv2x_b_37_37
  wire :ex2_sh_lv2x_b_38_38
  wire :ex2_sh_lv2x_b_39_39
  wire :ex2_sh_lv2x_b_40_40
  wire :ex2_sh_lv2x_b_41_41
  wire :ex2_sh_lv2x_b_42_42
  wire :ex2_sh_lv2x_b_43_43
  wire :ex2_sh_lv2x_b_44_44
  wire :ex2_sh_lv2x_b_45_45
  wire :ex2_sh_lv2x_b_46_46
  wire :ex2_sh_lv2x_b_47_47
  wire :ex2_sh_lv2x_b_48_48
  wire :ex2_sh_lv2x_b_49_49
  wire :ex2_sh_lv2x_b_50_50
  wire :ex2_sh_lv2x_b_51_51
  wire :ex2_sh_lv2x_b_52_52
  wire :ex2_sh_lv2x_b_53_53
  wire :ex2_sh_lv2x_b_54_54
  wire :ex2_sh_lv2x_b_55_55
  wire :ex2_sh_lv2x_b_56_56
  wire :ex2_sh_lv2x_b_57_57
  wire :ex2_sh_lv2x_b_58_58
  wire :ex2_sh_lv2x_b_59_59
  wire :ex2_sh_lv2y_b_0_0
  wire :ex2_sh_lv2y_b_1_1
  wire :ex2_sh_lv2y_b_2_2
  wire :ex2_sh_lv2y_b_3_3
  wire :ex2_sh_lv2y_b_4_4
  wire :ex2_sh_lv2y_b_5_5
  wire :ex2_sh_lv2y_b_6_6
  wire :ex2_sh_lv2y_b_7_7
  wire :ex2_sh_lv2y_b_8_8
  wire :ex2_sh_lv2y_b_9_9
  wire :ex2_sh_lv2y_b_10_10
  wire :ex2_sh_lv2y_b_11_11
  wire :ex2_sh_lv2y_b_12_12
  wire :ex2_sh_lv2y_b_13_13
  wire :ex2_sh_lv2y_b_14_14
  wire :ex2_sh_lv2y_b_15_15
  wire :ex2_sh_lv2y_b_16_16
  wire :ex2_sh_lv2y_b_17_17
  wire :ex2_sh_lv2y_b_18_18
  wire :ex2_sh_lv2y_b_19_19
  wire :ex2_sh_lv2y_b_20_20
  wire :ex2_sh_lv2y_b_21_21
  wire :ex2_sh_lv2y_b_22_22
  wire :ex2_sh_lv2y_b_23_23
  wire :ex2_sh_lv2y_b_24_24
  wire :ex2_sh_lv2y_b_25_25
  wire :ex2_sh_lv2y_b_26_26
  wire :ex2_sh_lv2y_b_27_27
  wire :ex2_sh_lv2y_b_28_28
  wire :ex2_sh_lv2y_b_29_29
  wire :ex2_sh_lv2y_b_30_30
  wire :ex2_sh_lv2y_b_31_31
  wire :ex2_sh_lv2y_b_32_32
  wire :ex2_sh_lv2y_b_33_33
  wire :ex2_sh_lv2y_b_34_34
  wire :ex2_sh_lv2y_b_35_35
  wire :ex2_sh_lv2y_b_36_36
  wire :ex2_sh_lv2y_b_37_37
  wire :ex2_sh_lv2y_b_38_38
  wire :ex2_sh_lv2y_b_39_39
  wire :ex2_sh_lv2y_b_40_40
  wire :ex2_sh_lv2y_b_41_41
  wire :ex2_sh_lv2y_b_42_42
  wire :ex2_sh_lv2y_b_43_43
  wire :ex2_sh_lv2y_b_44_44
  wire :ex2_sh_lv2y_b_45_45
  wire :ex2_sh_lv2y_b_46_46
  wire :ex2_sh_lv2y_b_47_47
  wire :ex2_sh_lv2y_b_48_48
  wire :ex2_sh_lv2y_b_49_49
  wire :ex2_sh_lv2y_b_50_50
  wire :ex2_sh_lv2y_b_51_51
  wire :ex2_sh_lv2y_b_52_52
  wire :ex2_sh_lv2y_b_53_53
  wire :ex2_sh_lv2y_b_54_54
  wire :ex2_sh_lv2y_b_55_55
  wire :ex2_sh_lv2y_b_56_56
  wire :ex2_sh_lv2y_b_57_57
  wire :ex2_sh_lv2y_b_58_58
  wire :ex2_sh_lv2y_b_59_59
  wire :ex2_sh_lv2z_b_0_0
  wire :ex2_sh_lv2z_b_1_1
  wire :ex2_sh_lv2z_b_2_2
  wire :ex2_sh_lv2z_b_3_3
  wire :ex2_sh_lv2z_b_4_4
  wire :ex2_sh_lv2z_b_5_5
  wire :ex2_sh_lv2z_b_6_6
  wire :ex2_sh_lv2z_b_7_7
  wire :ex2_sh_lv2z_b_8_8
  wire :ex2_sh_lv2z_b_9_9
  wire :ex2_sh_lv2z_b_10_10
  wire :ex2_sh_lv2z_b_11_11
  wire :ex2_sh_lv2z_b_12_12
  wire :ex2_sh_lv2z_b_13_13
  wire :ex2_sh_lv2z_b_14_14
  wire :ex2_sh_lv2z_b_15_15
  wire :ex2_sh_lv2z_b_16_16
  wire :ex2_sh_lv2z_b_17_17
  wire :ex2_sh_lv2z_b_18_18
  wire :ex2_sh_lv2z_b_19_19
  wire :ex2_sh_lv2z_b_20_20
  wire :ex2_sh_lv2z_b_21_21
  wire :ex2_sh_lv2z_b_22_22
  wire :ex2_sh_lv2z_b_23_23
  wire :ex2_sh_lv2z_b_24_24
  wire :ex2_sh_lv2z_b_25_25
  wire :ex2_sh_lv2z_b_26_26
  wire :ex2_sh_lv2z_b_27_27
  wire :ex2_sh_lv2z_b_28_28
  wire :ex2_sh_lv2z_b_29_29
  wire :ex2_sh_lv2z_b_30_30
  wire :ex2_sh_lv2z_b_31_31
  wire :ex2_sh_lv2z_b_32_32
  wire :ex2_sh_lv2z_b_33_33
  wire :ex2_sh_lv2z_b_34_34
  wire :ex2_sh_lv2z_b_35_35
  wire :ex2_sh_lv2z_b_36_36
  wire :ex2_sh_lv2z_b_37_37
  wire :ex2_sh_lv2z_b_38_38
  wire :ex2_sh_lv2z_b_39_39
  wire :ex2_sh_lv2z_b_40_40
  wire :ex2_sh_lv2z_b_41_41
  wire :ex2_sh_lv2z_b_42_42
  wire :ex2_sh_lv2z_b_43_43
  wire :ex2_sh_lv2z_b_44_44
  wire :ex2_sh_lv2z_b_45_45
  wire :ex2_sh_lv2z_b_46_46
  wire :ex2_sh_lv2z_b_47_47
  wire :ex2_sh_lv2z_b_48_48
  wire :ex2_sh_lv2z_b_49_49
  wire :ex2_sh_lv2z_b_50_50
  wire :ex2_sh_lv2z_b_51_51
  wire :ex2_sh_lv2z_b_52_52
  wire :ex2_sh_lv2z_b_53_53
  wire :ex2_sh_lv2z_b_54_54
  wire :ex2_sh_lv2z_b_55_55
  wire :ex2_sh_lv2z_b_56_56
  wire :ex2_sh_lv2z_b_57_57
  wire :ex2_sh_lv2z_b_58_58
  wire :ex2_sh_lv2z_b_59_59
  wire :ex2_sh_lv2z_b_60_60
  wire :ex2_sh_lv2z_b_61_61
  wire :ex2_sh_lv2z_b_62_62
  wire :ex2_sh_lv2z_b_63_63
  wire :ex2_sh_lvl2_0_0
  wire :ex2_sh_lvl2_1_1
  wire :ex2_sh_lvl2_2_2
  wire :ex2_sh_lvl2_3_3
  wire :ex2_sh_lvl2_4_4
  wire :ex2_sh_lvl2_5_5
  wire :ex2_sh_lvl2_6_6
  wire :ex2_sh_lvl2_7_7
  wire :ex2_sh_lvl2_8_8
  wire :ex2_sh_lvl2_9_9
  wire :ex2_sh_lvl2_10_10
  wire :ex2_sh_lvl2_11_11
  wire :ex2_sh_lvl2_12_12
  wire :ex2_sh_lvl2_13_13
  wire :ex2_sh_lvl2_14_14
  wire :ex2_sh_lvl2_15_15
  wire :ex2_sh_lvl2_16_16
  wire :ex2_sh_lvl2_17_17
  wire :ex2_sh_lvl2_18_18
  wire :ex2_sh_lvl2_19_19
  wire :ex2_sh_lvl2_20_20
  wire :ex2_sh_lvl2_21_21
  wire :ex2_sh_lvl2_22_22
  wire :ex2_sh_lvl2_23_23
  wire :ex2_sh_lvl2_24_24
  wire :ex2_sh_lvl2_25_25
  wire :ex2_sh_lvl2_26_26
  wire :ex2_sh_lvl2_27_27
  wire :ex2_sh_lvl2_28_28
  wire :ex2_sh_lvl2_29_29
  wire :ex2_sh_lvl2_30_30
  wire :ex2_sh_lvl2_31_31
  wire :ex2_sh_lvl2_32_32
  wire :ex2_sh_lvl2_33_33
  wire :ex2_sh_lvl2_34_34
  wire :ex2_sh_lvl2_35_35
  wire :ex2_sh_lvl2_36_36
  wire :ex2_sh_lvl2_37_37
  wire :ex2_sh_lvl2_38_38
  wire :ex2_sh_lvl2_39_39
  wire :ex2_sh_lvl2_40_40
  wire :ex2_sh_lvl2_41_41
  wire :ex2_sh_lvl2_42_42
  wire :ex2_sh_lvl2_43_43
  wire :ex2_sh_lvl2_44_44
  wire :ex2_sh_lvl2_45_45
  wire :ex2_sh_lvl2_46_46
  wire :ex2_sh_lvl2_47_47
  wire :ex2_sh_lvl2_48_48
  wire :ex2_sh_lvl2_49_49
  wire :ex2_sh_lvl2_50_50
  wire :ex2_sh_lvl2_51_51
  wire :ex2_sh_lvl2_52_52
  wire :ex2_sh_lvl2_53_53
  wire :ex2_sh_lvl2_54_54
  wire :ex2_sh_lvl2_55_55
  wire :ex2_sh_lvl2_56_56
  wire :ex2_sh_lvl2_57_57
  wire :ex2_sh_lvl2_58_58
  wire :ex2_sh_lvl2_59_59
  wire :ex2_sh_lvl2_60_60
  wire :ex2_sh_lvl2_61_61
  wire :ex2_sh_lvl2_62_62
  wire :ex2_sh_lvl2_63_63
  wire :ex2_sh_lvl2_64_64
  wire :ex2_sh_lvl2_65_65
  wire :ex2_sh_lvl2_66_66
  wire :ex2_sh_lvl2_67_67

  behavior do
    sh1v2dcd0_cp1 <= (~ex2_lvl1_shdcd000_b)
    sh1v3dcd0_cp1_b <= (~sh1v2dcd0_cp1)
    sh1v3dcd0_cp2_b <= (~sh1v2dcd0_cp1)
    sh1v4dcd0_cp1 <= (~sh1v3dcd0_cp1_b)
    sh1v4dcd0_cp2 <= (~sh1v3dcd0_cp1_b)
    sh1v4dcd0_cp3 <= (~sh1v3dcd0_cp2_b)
    sh1v4dcd0_cp4 <= (~sh1v3dcd0_cp2_b)
    sh1v2dcd1_cp1 <= (~ex2_lvl1_shdcd001_b)
    sh1v3dcd1_cp1_b <= (~sh1v2dcd1_cp1)
    sh1v3dcd1_cp2_b <= (~sh1v2dcd1_cp1)
    sh1v4dcd1_cp1 <= (~sh1v3dcd1_cp1_b)
    sh1v4dcd1_cp2 <= (~sh1v3dcd1_cp1_b)
    sh1v4dcd1_cp3 <= (~sh1v3dcd1_cp2_b)
    sh1v4dcd1_cp4 <= (~sh1v3dcd1_cp2_b)
    sh1v2dcd2_cp1 <= (~ex2_lvl1_shdcd002_b)
    sh1v3dcd2_cp1_b <= (~sh1v2dcd2_cp1)
    sh1v3dcd2_cp2_b <= (~sh1v2dcd2_cp1)
    sh1v4dcd2_cp1 <= (~sh1v3dcd2_cp1_b)
    sh1v4dcd2_cp2 <= (~sh1v3dcd2_cp1_b)
    sh1v4dcd2_cp3 <= (~sh1v3dcd2_cp2_b)
    sh1v4dcd2_cp4 <= (~sh1v3dcd2_cp2_b)
    sh1v2dcd3_cp1 <= (~ex2_lvl1_shdcd003_b)
    sh1v3dcd3_cp1_b <= (~sh1v2dcd3_cp1)
    sh1v3dcd3_cp2_b <= (~sh1v2dcd3_cp1)
    sh1v4dcd3_cp1 <= (~sh1v3dcd3_cp1_b)
    sh1v4dcd3_cp2 <= (~sh1v3dcd3_cp1_b)
    sh1v4dcd3_cp3 <= (~sh1v3dcd3_cp2_b)
    sh1v4dcd3_cp4 <= (~sh1v3dcd3_cp2_b)
    sh2v1dcd00_cp1_b <= (~ex2_lvl2_shdcd000)
    sh2v2dcd00_cp1 <= (~sh2v1dcd00_cp1_b)
    sh2v3dcd00_cp1_b <= (~sh2v2dcd00_cp1)
    sh2v3dcd00_cp2_b <= (~sh2v2dcd00_cp1)
    sh2v4dcd00_cp1 <= (~sh2v3dcd00_cp1_b)
    sh2v4dcd00_cp2 <= (~sh2v3dcd00_cp1_b)
    sh2v4dcd00_cp3 <= (~sh2v3dcd00_cp2_b)
    sh2v4dcd00_cp4 <= (~sh2v3dcd00_cp2_b)
    sh2v1dcd04_cp1_b <= (~ex2_lvl2_shdcd004)
    sh2v2dcd04_cp1 <= (~sh2v1dcd04_cp1_b)
    sh2v3dcd04_cp1_b <= (~sh2v2dcd04_cp1)
    sh2v3dcd04_cp2_b <= (~sh2v2dcd04_cp1)
    sh2v4dcd04_cp1 <= (~sh2v3dcd04_cp1_b)
    sh2v4dcd04_cp2 <= (~sh2v3dcd04_cp1_b)
    sh2v4dcd04_cp3 <= (~sh2v3dcd04_cp2_b)
    sh2v4dcd04_cp4 <= (~sh2v3dcd04_cp2_b)
    sh2v1dcd08_cp1_b <= (~ex2_lvl2_shdcd008)
    sh2v2dcd08_cp1 <= (~sh2v1dcd08_cp1_b)
    sh2v3dcd08_cp1_b <= (~sh2v2dcd08_cp1)
    sh2v3dcd08_cp2_b <= (~sh2v2dcd08_cp1)
    sh2v4dcd08_cp1 <= (~sh2v3dcd08_cp1_b)
    sh2v4dcd08_cp2 <= (~sh2v3dcd08_cp1_b)
    sh2v4dcd08_cp3 <= (~sh2v3dcd08_cp2_b)
    sh2v4dcd08_cp4 <= (~sh2v3dcd08_cp2_b)
    sh2v1dcd12_cp1_b <= (~ex2_lvl2_shdcd012)
    sh2v2dcd12_cp1 <= (~sh2v1dcd12_cp1_b)
    sh2v3dcd12_cp1_b <= (~sh2v2dcd12_cp1)
    sh2v3dcd12_cp2_b <= (~sh2v2dcd12_cp1)
    sh2v4dcd12_cp1 <= (~sh2v3dcd12_cp1_b)
    sh2v4dcd12_cp2 <= (~sh2v3dcd12_cp1_b)
    sh2v4dcd12_cp3 <= (~sh2v3dcd12_cp2_b)
    sh2v4dcd12_cp4 <= (~sh2v3dcd12_cp2_b)
    sh2v1dcdpp_cp1_b <= (~ex2_sel_special)
    sh2v2dcdpp_cp1 <= (~sh2v1dcdpp_cp1_b)
    sh2v3dcdpp_cp1_b <= (~sh2v2dcdpp_cp1)
    sh2v3dcdpp_cp2_b <= (~sh2v2dcdpp_cp1)
    sh2v4dcdpp_cp1 <= (~sh2v3dcdpp_cp1_b)
    sh2v4dcdpp_cp2 <= (~sh2v3dcdpp_cp1_b)
    sh2v4dcdpp_cp3 <= (~sh2v3dcdpp_cp2_b)
    sh2v4dcdpp_cp4 <= (~sh2v3dcdpp_cp2_b)
    ex2_special_fcfid_51_0 <= ex2_b_frac[51..0]
    ex2_special_fcfid_52_52 <= (ex2_b_expo[0] & ex2_b_frac[52])
    ex2_special_fcfid_53_53 <= ex2_b_expo[1]
    ex2_special_fcfid_54_54 <= ex2_b_expo[2]
    ex2_special_fcfid_55_55 <= ex2_b_expo[3]
    ex2_special_fcfid_56_56 <= ex2_b_expo[4]
    ex2_special_fcfid_57_57 <= ex2_b_expo[5]
    ex2_special_fcfid_58_58 <= ex2_b_expo[6]
    ex2_special_fcfid_59_59 <= (ex2_b_expo[7] & ex2_b_frac[52])
    ex2_special_fcfid_60_60 <= (ex2_b_expo[8] & ex2_b_frac[52])
    ex2_special_fcfid_61_61 <= (ex2_b_expo[9] & ex2_b_frac[52])
    ex2_special_fcfid_62_62 <= ex2_b_expo[10]
    ex2_special_fcfid <= cat(
      ex2_b_sign, ex2_special_fcfid_62_62, ex2_special_fcfid_61_61, ex2_special_fcfid_60_60,
      ex2_special_fcfid_59_59, ex2_special_fcfid_58_58, ex2_special_fcfid_57_57,
      ex2_special_fcfid_56_56, ex2_special_fcfid_55_55, ex2_special_fcfid_54_54,
      ex2_special_fcfid_53_53, ex2_special_fcfid_52_52, ex2_special_fcfid_51_0
    )
    ex2_sh_lv1x_b_0_0 <= (~(sh1v4dcd1_cp4 & ex2_b_frac[0]))
    ex2_sh_lv1x_b_1_1 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[0]) | (sh1v4dcd1_cp4 & ex2_b_frac[1])))
    ex2_sh_lv1x_b_2_2 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[1]) | (sh1v4dcd1_cp4 & ex2_b_frac[2])))
    ex2_sh_lv1x_b_3_3 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[2]) | (sh1v4dcd1_cp4 & ex2_b_frac[3])))
    ex2_sh_lv1x_b_4_4 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[3]) | (sh1v4dcd1_cp4 & ex2_b_frac[4])))
    ex2_sh_lv1x_b_5_5 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[4]) | (sh1v4dcd1_cp4 & ex2_b_frac[5])))
    ex2_sh_lv1x_b_6_6 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[5]) | (sh1v4dcd1_cp4 & ex2_b_frac[6])))
    ex2_sh_lv1x_b_7_7 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[6]) | (sh1v4dcd1_cp4 & ex2_b_frac[7])))
    ex2_sh_lv1x_b_8_8 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[7]) | (sh1v4dcd1_cp4 & ex2_b_frac[8])))
    ex2_sh_lv1x_b_9_9 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[8]) | (sh1v4dcd1_cp4 & ex2_b_frac[9])))
    ex2_sh_lv1x_b_10_10 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[9]) | (sh1v4dcd1_cp4 & ex2_b_frac[10])))
    ex2_sh_lv1x_b_11_11 <= (~((sh1v4dcd0_cp4 & ex2_b_frac[10]) | (sh1v4dcd1_cp4 & ex2_b_frac[11])))
    ex2_sh_lv1x_b_12_12 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[11]) | (sh1v4dcd1_cp3 & ex2_b_frac[12])))
    ex2_sh_lv1x_b_13_13 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[12]) | (sh1v4dcd1_cp3 & ex2_b_frac[13])))
    ex2_sh_lv1x_b_14_14 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[13]) | (sh1v4dcd1_cp3 & ex2_b_frac[14])))
    ex2_sh_lv1x_b_15_15 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[14]) | (sh1v4dcd1_cp3 & ex2_b_frac[15])))
    ex2_sh_lv1x_b_16_16 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[15]) | (sh1v4dcd1_cp3 & ex2_b_frac[16])))
    ex2_sh_lv1x_b_17_17 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[16]) | (sh1v4dcd1_cp3 & ex2_b_frac[17])))
    ex2_sh_lv1x_b_18_18 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[17]) | (sh1v4dcd1_cp3 & ex2_b_frac[18])))
    ex2_sh_lv1x_b_19_19 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[18]) | (sh1v4dcd1_cp3 & ex2_b_frac[19])))
    ex2_sh_lv1x_b_20_20 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[19]) | (sh1v4dcd1_cp3 & ex2_b_frac[20])))
    ex2_sh_lv1x_b_21_21 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[20]) | (sh1v4dcd1_cp3 & ex2_b_frac[21])))
    ex2_sh_lv1x_b_22_22 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[21]) | (sh1v4dcd1_cp3 & ex2_b_frac[22])))
    ex2_sh_lv1x_b_23_23 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[22]) | (sh1v4dcd1_cp3 & ex2_b_frac[23])))
    ex2_sh_lv1x_b_24_24 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[23]) | (sh1v4dcd1_cp3 & ex2_b_frac[24])))
    ex2_sh_lv1x_b_25_25 <= (~((sh1v4dcd0_cp3 & ex2_b_frac[24]) | (sh1v4dcd1_cp3 & ex2_b_frac[25])))
    ex2_sh_lv1x_b_26_26 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[25]) | (sh1v4dcd1_cp2 & ex2_b_frac[26])))
    ex2_sh_lv1x_b_27_27 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[26]) | (sh1v4dcd1_cp2 & ex2_b_frac[27])))
    ex2_sh_lv1x_b_28_28 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[27]) | (sh1v4dcd1_cp2 & ex2_b_frac[28])))
    ex2_sh_lv1x_b_29_29 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[28]) | (sh1v4dcd1_cp2 & ex2_b_frac[29])))
    ex2_sh_lv1x_b_30_30 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[29]) | (sh1v4dcd1_cp2 & ex2_b_frac[30])))
    ex2_sh_lv1x_b_31_31 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[30]) | (sh1v4dcd1_cp2 & ex2_b_frac[31])))
    ex2_sh_lv1x_b_32_32 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[31]) | (sh1v4dcd1_cp2 & ex2_b_frac[32])))
    ex2_sh_lv1x_b_33_33 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[32]) | (sh1v4dcd1_cp2 & ex2_b_frac[33])))
    ex2_sh_lv1x_b_34_34 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[33]) | (sh1v4dcd1_cp2 & ex2_b_frac[34])))
    ex2_sh_lv1x_b_35_35 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[34]) | (sh1v4dcd1_cp2 & ex2_b_frac[35])))
    ex2_sh_lv1x_b_36_36 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[35]) | (sh1v4dcd1_cp2 & ex2_b_frac[36])))
    ex2_sh_lv1x_b_37_37 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[36]) | (sh1v4dcd1_cp2 & ex2_b_frac[37])))
    ex2_sh_lv1x_b_38_38 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[37]) | (sh1v4dcd1_cp2 & ex2_b_frac[38])))
    ex2_sh_lv1x_b_39_39 <= (~((sh1v4dcd0_cp2 & ex2_b_frac[38]) | (sh1v4dcd1_cp2 & ex2_b_frac[39])))
    ex2_sh_lv1x_b_40_40 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[39]) | (sh1v4dcd1_cp1 & ex2_b_frac[40])))
    ex2_sh_lv1x_b_41_41 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[40]) | (sh1v4dcd1_cp1 & ex2_b_frac[41])))
    ex2_sh_lv1x_b_42_42 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[41]) | (sh1v4dcd1_cp1 & ex2_b_frac[42])))
    ex2_sh_lv1x_b_43_43 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[42]) | (sh1v4dcd1_cp1 & ex2_b_frac[43])))
    ex2_sh_lv1x_b_44_44 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[43]) | (sh1v4dcd1_cp1 & ex2_b_frac[44])))
    ex2_sh_lv1x_b_45_45 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[44]) | (sh1v4dcd1_cp1 & ex2_b_frac[45])))
    ex2_sh_lv1x_b_46_46 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[45]) | (sh1v4dcd1_cp1 & ex2_b_frac[46])))
    ex2_sh_lv1x_b_47_47 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[46]) | (sh1v4dcd1_cp1 & ex2_b_frac[47])))
    ex2_sh_lv1x_b_48_48 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[47]) | (sh1v4dcd1_cp1 & ex2_b_frac[48])))
    ex2_sh_lv1x_b_49_49 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[48]) | (sh1v4dcd1_cp1 & ex2_b_frac[49])))
    ex2_sh_lv1x_b_50_50 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[49]) | (sh1v4dcd1_cp1 & ex2_b_frac[50])))
    ex2_sh_lv1x_b_51_51 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[50]) | (sh1v4dcd1_cp1 & ex2_b_frac[51])))
    ex2_sh_lv1x_b_52_52 <= (~((sh1v4dcd0_cp1 & ex2_b_frac[51]) | (sh1v4dcd1_cp1 & ex2_b_frac[52])))
    ex2_sh_lv1x_b_53_53 <= (~(sh1v4dcd0_cp1 & ex2_b_frac[52]))
    ex2_sh_lv1x_b <= cat(
      ex2_sh_lv1x_b_53_53, ex2_sh_lv1x_b_52_52, ex2_sh_lv1x_b_51_51, ex2_sh_lv1x_b_50_50,
      ex2_sh_lv1x_b_49_49, ex2_sh_lv1x_b_48_48, ex2_sh_lv1x_b_47_47, ex2_sh_lv1x_b_46_46,
      ex2_sh_lv1x_b_45_45, ex2_sh_lv1x_b_44_44, ex2_sh_lv1x_b_43_43, ex2_sh_lv1x_b_42_42,
      ex2_sh_lv1x_b_41_41, ex2_sh_lv1x_b_40_40, ex2_sh_lv1x_b_39_39, ex2_sh_lv1x_b_38_38,
      ex2_sh_lv1x_b_37_37, ex2_sh_lv1x_b_36_36, ex2_sh_lv1x_b_35_35, ex2_sh_lv1x_b_34_34,
      ex2_sh_lv1x_b_33_33, ex2_sh_lv1x_b_32_32, ex2_sh_lv1x_b_31_31, ex2_sh_lv1x_b_30_30,
      ex2_sh_lv1x_b_29_29, ex2_sh_lv1x_b_28_28, ex2_sh_lv1x_b_27_27, ex2_sh_lv1x_b_26_26,
      ex2_sh_lv1x_b_25_25, ex2_sh_lv1x_b_24_24, ex2_sh_lv1x_b_23_23, ex2_sh_lv1x_b_22_22,
      ex2_sh_lv1x_b_21_21, ex2_sh_lv1x_b_20_20, ex2_sh_lv1x_b_19_19, ex2_sh_lv1x_b_18_18,
      ex2_sh_lv1x_b_17_17, ex2_sh_lv1x_b_16_16, ex2_sh_lv1x_b_15_15, ex2_sh_lv1x_b_14_14,
      ex2_sh_lv1x_b_13_13, ex2_sh_lv1x_b_12_12, ex2_sh_lv1x_b_11_11, ex2_sh_lv1x_b_10_10,
      ex2_sh_lv1x_b_9_9, ex2_sh_lv1x_b_8_8, ex2_sh_lv1x_b_7_7, ex2_sh_lv1x_b_6_6, ex2_sh_lv1x_b_5_5,
      ex2_sh_lv1x_b_4_4, ex2_sh_lv1x_b_3_3, ex2_sh_lv1x_b_2_2, ex2_sh_lv1x_b_1_1, ex2_sh_lv1x_b_0_0
    )
    ex2_sh_lv1y_b_0_0 <= (~(sh1v4dcd3_cp4 & ex2_b_frac[0]))
    ex2_sh_lv1y_b_1_1 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[0]) | (sh1v4dcd3_cp4 & ex2_b_frac[1])))
    ex2_sh_lv1y_b_2_2 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[1]) | (sh1v4dcd3_cp4 & ex2_b_frac[2])))
    ex2_sh_lv1y_b_3_3 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[2]) | (sh1v4dcd3_cp4 & ex2_b_frac[3])))
    ex2_sh_lv1y_b_4_4 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[3]) | (sh1v4dcd3_cp4 & ex2_b_frac[4])))
    ex2_sh_lv1y_b_5_5 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[4]) | (sh1v4dcd3_cp4 & ex2_b_frac[5])))
    ex2_sh_lv1y_b_6_6 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[5]) | (sh1v4dcd3_cp4 & ex2_b_frac[6])))
    ex2_sh_lv1y_b_7_7 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[6]) | (sh1v4dcd3_cp4 & ex2_b_frac[7])))
    ex2_sh_lv1y_b_8_8 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[7]) | (sh1v4dcd3_cp4 & ex2_b_frac[8])))
    ex2_sh_lv1y_b_9_9 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[8]) | (sh1v4dcd3_cp4 & ex2_b_frac[9])))
    ex2_sh_lv1y_b_10_10 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[9]) | (sh1v4dcd3_cp4 & ex2_b_frac[10])))
    ex2_sh_lv1y_b_11_11 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[10]) | (sh1v4dcd3_cp4 & ex2_b_frac[11])))
    ex2_sh_lv1y_b_12_12 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[11]) | (sh1v4dcd3_cp4 & ex2_b_frac[12])))
    ex2_sh_lv1y_b_13_13 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[12]) | (sh1v4dcd3_cp4 & ex2_b_frac[13])))
    ex2_sh_lv1y_b_14_14 <= (~((sh1v4dcd2_cp4 & ex2_b_frac[13]) | (sh1v4dcd3_cp4 & ex2_b_frac[14])))
    ex2_sh_lv1y_b_15_15 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[14]) | (sh1v4dcd3_cp3 & ex2_b_frac[15])))
    ex2_sh_lv1y_b_16_16 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[15]) | (sh1v4dcd3_cp3 & ex2_b_frac[16])))
    ex2_sh_lv1y_b_17_17 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[16]) | (sh1v4dcd3_cp3 & ex2_b_frac[17])))
    ex2_sh_lv1y_b_18_18 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[17]) | (sh1v4dcd3_cp3 & ex2_b_frac[18])))
    ex2_sh_lv1y_b_19_19 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[18]) | (sh1v4dcd3_cp3 & ex2_b_frac[19])))
    ex2_sh_lv1y_b_20_20 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[19]) | (sh1v4dcd3_cp3 & ex2_b_frac[20])))
    ex2_sh_lv1y_b_21_21 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[20]) | (sh1v4dcd3_cp3 & ex2_b_frac[21])))
    ex2_sh_lv1y_b_22_22 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[21]) | (sh1v4dcd3_cp3 & ex2_b_frac[22])))
    ex2_sh_lv1y_b_23_23 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[22]) | (sh1v4dcd3_cp3 & ex2_b_frac[23])))
    ex2_sh_lv1y_b_24_24 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[23]) | (sh1v4dcd3_cp3 & ex2_b_frac[24])))
    ex2_sh_lv1y_b_25_25 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[24]) | (sh1v4dcd3_cp3 & ex2_b_frac[25])))
    ex2_sh_lv1y_b_26_26 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[25]) | (sh1v4dcd3_cp3 & ex2_b_frac[26])))
    ex2_sh_lv1y_b_27_27 <= (~((sh1v4dcd2_cp3 & ex2_b_frac[26]) | (sh1v4dcd3_cp3 & ex2_b_frac[27])))
    ex2_sh_lv1y_b_28_28 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[27]) | (sh1v4dcd3_cp2 & ex2_b_frac[28])))
    ex2_sh_lv1y_b_29_29 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[28]) | (sh1v4dcd3_cp2 & ex2_b_frac[29])))
    ex2_sh_lv1y_b_30_30 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[29]) | (sh1v4dcd3_cp2 & ex2_b_frac[30])))
    ex2_sh_lv1y_b_31_31 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[30]) | (sh1v4dcd3_cp2 & ex2_b_frac[31])))
    ex2_sh_lv1y_b_32_32 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[31]) | (sh1v4dcd3_cp2 & ex2_b_frac[32])))
    ex2_sh_lv1y_b_33_33 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[32]) | (sh1v4dcd3_cp2 & ex2_b_frac[33])))
    ex2_sh_lv1y_b_34_34 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[33]) | (sh1v4dcd3_cp2 & ex2_b_frac[34])))
    ex2_sh_lv1y_b_35_35 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[34]) | (sh1v4dcd3_cp2 & ex2_b_frac[35])))
    ex2_sh_lv1y_b_36_36 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[35]) | (sh1v4dcd3_cp2 & ex2_b_frac[36])))
    ex2_sh_lv1y_b_37_37 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[36]) | (sh1v4dcd3_cp2 & ex2_b_frac[37])))
    ex2_sh_lv1y_b_38_38 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[37]) | (sh1v4dcd3_cp2 & ex2_b_frac[38])))
    ex2_sh_lv1y_b_39_39 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[38]) | (sh1v4dcd3_cp2 & ex2_b_frac[39])))
    ex2_sh_lv1y_b_40_40 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[39]) | (sh1v4dcd3_cp2 & ex2_b_frac[40])))
    ex2_sh_lv1y_b_41_41 <= (~((sh1v4dcd2_cp2 & ex2_b_frac[40]) | (sh1v4dcd3_cp2 & ex2_b_frac[41])))
    ex2_sh_lv1y_b_42_42 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[41]) | (sh1v4dcd3_cp1 & ex2_b_frac[42])))
    ex2_sh_lv1y_b_43_43 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[42]) | (sh1v4dcd3_cp1 & ex2_b_frac[43])))
    ex2_sh_lv1y_b_44_44 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[43]) | (sh1v4dcd3_cp1 & ex2_b_frac[44])))
    ex2_sh_lv1y_b_45_45 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[44]) | (sh1v4dcd3_cp1 & ex2_b_frac[45])))
    ex2_sh_lv1y_b_46_46 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[45]) | (sh1v4dcd3_cp1 & ex2_b_frac[46])))
    ex2_sh_lv1y_b_47_47 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[46]) | (sh1v4dcd3_cp1 & ex2_b_frac[47])))
    ex2_sh_lv1y_b_48_48 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[47]) | (sh1v4dcd3_cp1 & ex2_b_frac[48])))
    ex2_sh_lv1y_b_49_49 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[48]) | (sh1v4dcd3_cp1 & ex2_b_frac[49])))
    ex2_sh_lv1y_b_50_50 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[49]) | (sh1v4dcd3_cp1 & ex2_b_frac[50])))
    ex2_sh_lv1y_b_51_51 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[50]) | (sh1v4dcd3_cp1 & ex2_b_frac[51])))
    ex2_sh_lv1y_b_52_52 <= (~((sh1v4dcd2_cp1 & ex2_b_frac[51]) | (sh1v4dcd3_cp1 & ex2_b_frac[52])))
    ex2_sh_lv1y_b_53_53 <= (~(sh1v4dcd2_cp1 & ex2_b_frac[52]))
    ex2_sh_lv1y_b <= cat(
      ex2_sh_lv1y_b_53_53, ex2_sh_lv1y_b_52_52, ex2_sh_lv1y_b_51_51, ex2_sh_lv1y_b_50_50,
      ex2_sh_lv1y_b_49_49, ex2_sh_lv1y_b_48_48, ex2_sh_lv1y_b_47_47, ex2_sh_lv1y_b_46_46,
      ex2_sh_lv1y_b_45_45, ex2_sh_lv1y_b_44_44, ex2_sh_lv1y_b_43_43, ex2_sh_lv1y_b_42_42,
      ex2_sh_lv1y_b_41_41, ex2_sh_lv1y_b_40_40, ex2_sh_lv1y_b_39_39, ex2_sh_lv1y_b_38_38,
      ex2_sh_lv1y_b_37_37, ex2_sh_lv1y_b_36_36, ex2_sh_lv1y_b_35_35, ex2_sh_lv1y_b_34_34,
      ex2_sh_lv1y_b_33_33, ex2_sh_lv1y_b_32_32, ex2_sh_lv1y_b_31_31, ex2_sh_lv1y_b_30_30,
      ex2_sh_lv1y_b_29_29, ex2_sh_lv1y_b_28_28, ex2_sh_lv1y_b_27_27, ex2_sh_lv1y_b_26_26,
      ex2_sh_lv1y_b_25_25, ex2_sh_lv1y_b_24_24, ex2_sh_lv1y_b_23_23, ex2_sh_lv1y_b_22_22,
      ex2_sh_lv1y_b_21_21, ex2_sh_lv1y_b_20_20, ex2_sh_lv1y_b_19_19, ex2_sh_lv1y_b_18_18,
      ex2_sh_lv1y_b_17_17, ex2_sh_lv1y_b_16_16, ex2_sh_lv1y_b_15_15, ex2_sh_lv1y_b_14_14,
      ex2_sh_lv1y_b_13_13, ex2_sh_lv1y_b_12_12, ex2_sh_lv1y_b_11_11, ex2_sh_lv1y_b_10_10,
      ex2_sh_lv1y_b_9_9, ex2_sh_lv1y_b_8_8, ex2_sh_lv1y_b_7_7, ex2_sh_lv1y_b_6_6, ex2_sh_lv1y_b_5_5,
      ex2_sh_lv1y_b_4_4, ex2_sh_lv1y_b_3_3, ex2_sh_lv1y_b_2_2, ex2_sh_lv1y_b_1_1, ex2_sh_lv1y_b_0_0
    )
    ex2_sh_lv1_0_0 <= (~ex2_sh_lv1y_b_0_0)
    ex2_sh_lv1_1_1 <= (~ex2_sh_lv1y_b_1_1)
    ex2_sh_lv1_2_2 <= (~(ex2_sh_lv1x_b_0_0 & ex2_sh_lv1y_b_2_2))
    ex2_sh_lv1_3_3 <= (~(ex2_sh_lv1x_b_1_1 & ex2_sh_lv1y_b_3_3))
    ex2_sh_lv1_4_4 <= (~(ex2_sh_lv1x_b_2_2 & ex2_sh_lv1y_b_4_4))
    ex2_sh_lv1_5_5 <= (~(ex2_sh_lv1x_b_3_3 & ex2_sh_lv1y_b_5_5))
    ex2_sh_lv1_6_6 <= (~(ex2_sh_lv1x_b_4_4 & ex2_sh_lv1y_b_6_6))
    ex2_sh_lv1_7_7 <= (~(ex2_sh_lv1x_b_5_5 & ex2_sh_lv1y_b_7_7))
    ex2_sh_lv1_8_8 <= (~(ex2_sh_lv1x_b_6_6 & ex2_sh_lv1y_b_8_8))
    ex2_sh_lv1_9_9 <= (~(ex2_sh_lv1x_b_7_7 & ex2_sh_lv1y_b_9_9))
    ex2_sh_lv1_10_10 <= (~(ex2_sh_lv1x_b_8_8 & ex2_sh_lv1y_b_10_10))
    ex2_sh_lv1_11_11 <= (~(ex2_sh_lv1x_b_9_9 & ex2_sh_lv1y_b_11_11))
    ex2_sh_lv1_12_12 <= (~(ex2_sh_lv1x_b_10_10 & ex2_sh_lv1y_b_12_12))
    ex2_sh_lv1_13_13 <= (~(ex2_sh_lv1x_b_11_11 & ex2_sh_lv1y_b_13_13))
    ex2_sh_lv1_14_14 <= (~(ex2_sh_lv1x_b_12_12 & ex2_sh_lv1y_b_14_14))
    ex2_sh_lv1_15_15 <= (~(ex2_sh_lv1x_b_13_13 & ex2_sh_lv1y_b_15_15))
    ex2_sh_lv1_16_16 <= (~(ex2_sh_lv1x_b_14_14 & ex2_sh_lv1y_b_16_16))
    ex2_sh_lv1_17_17 <= (~(ex2_sh_lv1x_b_15_15 & ex2_sh_lv1y_b_17_17))
    ex2_sh_lv1_18_18 <= (~(ex2_sh_lv1x_b_16_16 & ex2_sh_lv1y_b_18_18))
    ex2_sh_lv1_19_19 <= (~(ex2_sh_lv1x_b_17_17 & ex2_sh_lv1y_b_19_19))
    ex2_sh_lv1_20_20 <= (~(ex2_sh_lv1x_b_18_18 & ex2_sh_lv1y_b_20_20))
    ex2_sh_lv1_21_21 <= (~(ex2_sh_lv1x_b_19_19 & ex2_sh_lv1y_b_21_21))
    ex2_sh_lv1_22_22 <= (~(ex2_sh_lv1x_b_20_20 & ex2_sh_lv1y_b_22_22))
    ex2_sh_lv1_23_23 <= (~(ex2_sh_lv1x_b_21_21 & ex2_sh_lv1y_b_23_23))
    ex2_sh_lv1_24_24 <= (~(ex2_sh_lv1x_b_22_22 & ex2_sh_lv1y_b_24_24))
    ex2_sh_lv1_25_25 <= (~(ex2_sh_lv1x_b_23_23 & ex2_sh_lv1y_b_25_25))
    ex2_sh_lv1_26_26 <= (~(ex2_sh_lv1x_b_24_24 & ex2_sh_lv1y_b_26_26))
    ex2_sh_lv1_27_27 <= (~(ex2_sh_lv1x_b_25_25 & ex2_sh_lv1y_b_27_27))
    ex2_sh_lv1_28_28 <= (~(ex2_sh_lv1x_b_26_26 & ex2_sh_lv1y_b_28_28))
    ex2_sh_lv1_29_29 <= (~(ex2_sh_lv1x_b_27_27 & ex2_sh_lv1y_b_29_29))
    ex2_sh_lv1_30_30 <= (~(ex2_sh_lv1x_b_28_28 & ex2_sh_lv1y_b_30_30))
    ex2_sh_lv1_31_31 <= (~(ex2_sh_lv1x_b_29_29 & ex2_sh_lv1y_b_31_31))
    ex2_sh_lv1_32_32 <= (~(ex2_sh_lv1x_b_30_30 & ex2_sh_lv1y_b_32_32))
    ex2_sh_lv1_33_33 <= (~(ex2_sh_lv1x_b_31_31 & ex2_sh_lv1y_b_33_33))
    ex2_sh_lv1_34_34 <= (~(ex2_sh_lv1x_b_32_32 & ex2_sh_lv1y_b_34_34))
    ex2_sh_lv1_35_35 <= (~(ex2_sh_lv1x_b_33_33 & ex2_sh_lv1y_b_35_35))
    ex2_sh_lv1_36_36 <= (~(ex2_sh_lv1x_b_34_34 & ex2_sh_lv1y_b_36_36))
    ex2_sh_lv1_37_37 <= (~(ex2_sh_lv1x_b_35_35 & ex2_sh_lv1y_b_37_37))
    ex2_sh_lv1_38_38 <= (~(ex2_sh_lv1x_b_36_36 & ex2_sh_lv1y_b_38_38))
    ex2_sh_lv1_39_39 <= (~(ex2_sh_lv1x_b_37_37 & ex2_sh_lv1y_b_39_39))
    ex2_sh_lv1_40_40 <= (~(ex2_sh_lv1x_b_38_38 & ex2_sh_lv1y_b_40_40))
    ex2_sh_lv1_41_41 <= (~(ex2_sh_lv1x_b_39_39 & ex2_sh_lv1y_b_41_41))
    ex2_sh_lv1_42_42 <= (~(ex2_sh_lv1x_b_40_40 & ex2_sh_lv1y_b_42_42))
    ex2_sh_lv1_43_43 <= (~(ex2_sh_lv1x_b_41_41 & ex2_sh_lv1y_b_43_43))
    ex2_sh_lv1_44_44 <= (~(ex2_sh_lv1x_b_42_42 & ex2_sh_lv1y_b_44_44))
    ex2_sh_lv1_45_45 <= (~(ex2_sh_lv1x_b_43_43 & ex2_sh_lv1y_b_45_45))
    ex2_sh_lv1_46_46 <= (~(ex2_sh_lv1x_b_44_44 & ex2_sh_lv1y_b_46_46))
    ex2_sh_lv1_47_47 <= (~(ex2_sh_lv1x_b_45_45 & ex2_sh_lv1y_b_47_47))
    ex2_sh_lv1_48_48 <= (~(ex2_sh_lv1x_b_46_46 & ex2_sh_lv1y_b_48_48))
    ex2_sh_lv1_49_49 <= (~(ex2_sh_lv1x_b_47_47 & ex2_sh_lv1y_b_49_49))
    ex2_sh_lv1_50_50 <= (~(ex2_sh_lv1x_b_48_48 & ex2_sh_lv1y_b_50_50))
    ex2_sh_lv1_51_51 <= (~(ex2_sh_lv1x_b_49_49 & ex2_sh_lv1y_b_51_51))
    ex2_sh_lv1_52_52 <= (~(ex2_sh_lv1x_b_50_50 & ex2_sh_lv1y_b_52_52))
    ex2_sh_lv1_53_53 <= (~(ex2_sh_lv1x_b_51_51 & ex2_sh_lv1y_b_53_53))
    ex2_sh_lv1_54_54 <= (~ex2_sh_lv1x_b_52_52)
    ex2_sh_lv1_55_55 <= (~ex2_sh_lv1x_b_53_53)
    ex2_sh_lv1 <= cat(
      ex2_sh_lv1_55_55, ex2_sh_lv1_54_54, ex2_sh_lv1_53_53, ex2_sh_lv1_52_52, ex2_sh_lv1_51_51,
      ex2_sh_lv1_50_50, ex2_sh_lv1_49_49, ex2_sh_lv1_48_48, ex2_sh_lv1_47_47, ex2_sh_lv1_46_46,
      ex2_sh_lv1_45_45, ex2_sh_lv1_44_44, ex2_sh_lv1_43_43, ex2_sh_lv1_42_42, ex2_sh_lv1_41_41,
      ex2_sh_lv1_40_40, ex2_sh_lv1_39_39, ex2_sh_lv1_38_38, ex2_sh_lv1_37_37, ex2_sh_lv1_36_36,
      ex2_sh_lv1_35_35, ex2_sh_lv1_34_34, ex2_sh_lv1_33_33, ex2_sh_lv1_32_32, ex2_sh_lv1_31_31,
      ex2_sh_lv1_30_30, ex2_sh_lv1_29_29, ex2_sh_lv1_28_28, ex2_sh_lv1_27_27, ex2_sh_lv1_26_26,
      ex2_sh_lv1_25_25, ex2_sh_lv1_24_24, ex2_sh_lv1_23_23, ex2_sh_lv1_22_22, ex2_sh_lv1_21_21,
      ex2_sh_lv1_20_20, ex2_sh_lv1_19_19, ex2_sh_lv1_18_18, ex2_sh_lv1_17_17, ex2_sh_lv1_16_16,
      ex2_sh_lv1_15_15, ex2_sh_lv1_14_14, ex2_sh_lv1_13_13, ex2_sh_lv1_12_12, ex2_sh_lv1_11_11,
      ex2_sh_lv1_10_10, ex2_sh_lv1_9_9, ex2_sh_lv1_8_8, ex2_sh_lv1_7_7, ex2_sh_lv1_6_6,
      ex2_sh_lv1_5_5, ex2_sh_lv1_4_4, ex2_sh_lv1_3_3, ex2_sh_lv1_2_2, ex2_sh_lv1_1_1, ex2_sh_lv1_0_0
    )
    ex2_sh_lv2x_b_0_0 <= (~(sh2v4dcd04_cp4 & ex2_sh_lv1_0_0))
    ex2_sh_lv2x_b_1_1 <= (~(sh2v4dcd04_cp4 & ex2_sh_lv1_1_1))
    ex2_sh_lv2x_b_2_2 <= (~(sh2v4dcd04_cp4 & ex2_sh_lv1_2_2))
    ex2_sh_lv2x_b_3_3 <= (~(sh2v4dcd04_cp4 & ex2_sh_lv1_3_3))
    ex2_sh_lv2x_b_4_4 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_0_0) | (sh2v4dcd04_cp4 & ex2_sh_lv1_4_4)))
    ex2_sh_lv2x_b_5_5 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_1_1) | (sh2v4dcd04_cp4 & ex2_sh_lv1_5_5)))
    ex2_sh_lv2x_b_6_6 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_2_2) | (sh2v4dcd04_cp4 & ex2_sh_lv1_6_6)))
    ex2_sh_lv2x_b_7_7 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_3_3) | (sh2v4dcd04_cp4 & ex2_sh_lv1_7_7)))
    ex2_sh_lv2x_b_8_8 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_4_4) | (sh2v4dcd04_cp4 & ex2_sh_lv1_8_8)))
    ex2_sh_lv2x_b_9_9 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_5_5) | (sh2v4dcd04_cp4 & ex2_sh_lv1_9_9)))
    ex2_sh_lv2x_b_10_10 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_6_6) | (sh2v4dcd04_cp4 & ex2_sh_lv1_10_10)))
    ex2_sh_lv2x_b_11_11 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_7_7) | (sh2v4dcd04_cp4 & ex2_sh_lv1_11_11)))
    ex2_sh_lv2x_b_12_12 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_8_8) | (sh2v4dcd04_cp4 & ex2_sh_lv1_12_12)))
    ex2_sh_lv2x_b_13_13 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_9_9) | (sh2v4dcd04_cp4 & ex2_sh_lv1_13_13)))
    ex2_sh_lv2x_b_14_14 <= (~((sh2v4dcd00_cp4 & ex2_sh_lv1_10_10) | (sh2v4dcd04_cp4 & ex2_sh_lv1_14_14)))
    ex2_sh_lv2x_b_15_15 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_11_11) | (sh2v4dcd04_cp3 & ex2_sh_lv1_15_15)))
    ex2_sh_lv2x_b_16_16 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_12_12) | (sh2v4dcd04_cp3 & ex2_sh_lv1_16_16)))
    ex2_sh_lv2x_b_17_17 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_13_13) | (sh2v4dcd04_cp3 & ex2_sh_lv1_17_17)))
    ex2_sh_lv2x_b_18_18 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_14_14) | (sh2v4dcd04_cp3 & ex2_sh_lv1_18_18)))
    ex2_sh_lv2x_b_19_19 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_15_15) | (sh2v4dcd04_cp3 & ex2_sh_lv1_19_19)))
    ex2_sh_lv2x_b_20_20 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_16_16) | (sh2v4dcd04_cp3 & ex2_sh_lv1_20_20)))
    ex2_sh_lv2x_b_21_21 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_17_17) | (sh2v4dcd04_cp3 & ex2_sh_lv1_21_21)))
    ex2_sh_lv2x_b_22_22 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_18_18) | (sh2v4dcd04_cp3 & ex2_sh_lv1_22_22)))
    ex2_sh_lv2x_b_23_23 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_19_19) | (sh2v4dcd04_cp3 & ex2_sh_lv1_23_23)))
    ex2_sh_lv2x_b_24_24 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_20_20) | (sh2v4dcd04_cp3 & ex2_sh_lv1_24_24)))
    ex2_sh_lv2x_b_25_25 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_21_21) | (sh2v4dcd04_cp3 & ex2_sh_lv1_25_25)))
    ex2_sh_lv2x_b_26_26 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_22_22) | (sh2v4dcd04_cp3 & ex2_sh_lv1_26_26)))
    ex2_sh_lv2x_b_27_27 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_23_23) | (sh2v4dcd04_cp3 & ex2_sh_lv1_27_27)))
    ex2_sh_lv2x_b_28_28 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_24_24) | (sh2v4dcd04_cp3 & ex2_sh_lv1_28_28)))
    ex2_sh_lv2x_b_29_29 <= (~((sh2v4dcd00_cp3 & ex2_sh_lv1_25_25) | (sh2v4dcd04_cp3 & ex2_sh_lv1_29_29)))
    ex2_sh_lv2x_b_30_30 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_26_26) | (sh2v4dcd04_cp2 & ex2_sh_lv1_30_30)))
    ex2_sh_lv2x_b_31_31 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_27_27) | (sh2v4dcd04_cp2 & ex2_sh_lv1_31_31)))
    ex2_sh_lv2x_b_32_32 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_28_28) | (sh2v4dcd04_cp2 & ex2_sh_lv1_32_32)))
    ex2_sh_lv2x_b_33_33 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_29_29) | (sh2v4dcd04_cp2 & ex2_sh_lv1_33_33)))
    ex2_sh_lv2x_b_34_34 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_30_30) | (sh2v4dcd04_cp2 & ex2_sh_lv1_34_34)))
    ex2_sh_lv2x_b_35_35 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_31_31) | (sh2v4dcd04_cp2 & ex2_sh_lv1_35_35)))
    ex2_sh_lv2x_b_36_36 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_32_32) | (sh2v4dcd04_cp2 & ex2_sh_lv1_36_36)))
    ex2_sh_lv2x_b_37_37 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_33_33) | (sh2v4dcd04_cp2 & ex2_sh_lv1_37_37)))
    ex2_sh_lv2x_b_38_38 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_34_34) | (sh2v4dcd04_cp2 & ex2_sh_lv1_38_38)))
    ex2_sh_lv2x_b_39_39 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_35_35) | (sh2v4dcd04_cp2 & ex2_sh_lv1_39_39)))
    ex2_sh_lv2x_b_40_40 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_36_36) | (sh2v4dcd04_cp2 & ex2_sh_lv1_40_40)))
    ex2_sh_lv2x_b_41_41 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_37_37) | (sh2v4dcd04_cp2 & ex2_sh_lv1_41_41)))
    ex2_sh_lv2x_b_42_42 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_38_38) | (sh2v4dcd04_cp2 & ex2_sh_lv1_42_42)))
    ex2_sh_lv2x_b_43_43 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_39_39) | (sh2v4dcd04_cp2 & ex2_sh_lv1_43_43)))
    ex2_sh_lv2x_b_44_44 <= (~((sh2v4dcd00_cp2 & ex2_sh_lv1_40_40) | (sh2v4dcd04_cp2 & ex2_sh_lv1_44_44)))
    ex2_sh_lv2x_b_45_45 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_41_41) | (sh2v4dcd04_cp1 & ex2_sh_lv1_45_45)))
    ex2_sh_lv2x_b_46_46 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_42_42) | (sh2v4dcd04_cp1 & ex2_sh_lv1_46_46)))
    ex2_sh_lv2x_b_47_47 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_43_43) | (sh2v4dcd04_cp1 & ex2_sh_lv1_47_47)))
    ex2_sh_lv2x_b_48_48 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_44_44) | (sh2v4dcd04_cp1 & ex2_sh_lv1_48_48)))
    ex2_sh_lv2x_b_49_49 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_45_45) | (sh2v4dcd04_cp1 & ex2_sh_lv1_49_49)))
    ex2_sh_lv2x_b_50_50 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_46_46) | (sh2v4dcd04_cp1 & ex2_sh_lv1_50_50)))
    ex2_sh_lv2x_b_51_51 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_47_47) | (sh2v4dcd04_cp1 & ex2_sh_lv1_51_51)))
    ex2_sh_lv2x_b_52_52 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_48_48) | (sh2v4dcd04_cp1 & ex2_sh_lv1_52_52)))
    ex2_sh_lv2x_b_53_53 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_49_49) | (sh2v4dcd04_cp1 & ex2_sh_lv1_53_53)))
    ex2_sh_lv2x_b_54_54 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_50_50) | (sh2v4dcd04_cp1 & ex2_sh_lv1_54_54)))
    ex2_sh_lv2x_b_55_55 <= (~((sh2v4dcd00_cp1 & ex2_sh_lv1_51_51) | (sh2v4dcd04_cp1 & ex2_sh_lv1_55_55)))
    ex2_sh_lv2x_b_56_56 <= (~(sh2v4dcd00_cp1 & ex2_sh_lv1_52_52))
    ex2_sh_lv2x_b_57_57 <= (~(sh2v4dcd00_cp1 & ex2_sh_lv1_53_53))
    ex2_sh_lv2x_b_58_58 <= (~(sh2v4dcd00_cp1 & ex2_sh_lv1_54_54))
    ex2_sh_lv2x_b_59_59 <= (~(sh2v4dcd00_cp1 & ex2_sh_lv1_55_55))
    ex2_sh_lv2x_b <= cat(
      ex2_sh_lv2x_b_59_59, ex2_sh_lv2x_b_58_58, ex2_sh_lv2x_b_57_57, ex2_sh_lv2x_b_56_56,
      ex2_sh_lv2x_b_55_55, ex2_sh_lv2x_b_54_54, ex2_sh_lv2x_b_53_53, ex2_sh_lv2x_b_52_52,
      ex2_sh_lv2x_b_51_51, ex2_sh_lv2x_b_50_50, ex2_sh_lv2x_b_49_49, ex2_sh_lv2x_b_48_48,
      ex2_sh_lv2x_b_47_47, ex2_sh_lv2x_b_46_46, ex2_sh_lv2x_b_45_45, ex2_sh_lv2x_b_44_44,
      ex2_sh_lv2x_b_43_43, ex2_sh_lv2x_b_42_42, ex2_sh_lv2x_b_41_41, ex2_sh_lv2x_b_40_40,
      ex2_sh_lv2x_b_39_39, ex2_sh_lv2x_b_38_38, ex2_sh_lv2x_b_37_37, ex2_sh_lv2x_b_36_36,
      ex2_sh_lv2x_b_35_35, ex2_sh_lv2x_b_34_34, ex2_sh_lv2x_b_33_33, ex2_sh_lv2x_b_32_32,
      ex2_sh_lv2x_b_31_31, ex2_sh_lv2x_b_30_30, ex2_sh_lv2x_b_29_29, ex2_sh_lv2x_b_28_28,
      ex2_sh_lv2x_b_27_27, ex2_sh_lv2x_b_26_26, ex2_sh_lv2x_b_25_25, ex2_sh_lv2x_b_24_24,
      ex2_sh_lv2x_b_23_23, ex2_sh_lv2x_b_22_22, ex2_sh_lv2x_b_21_21, ex2_sh_lv2x_b_20_20,
      ex2_sh_lv2x_b_19_19, ex2_sh_lv2x_b_18_18, ex2_sh_lv2x_b_17_17, ex2_sh_lv2x_b_16_16,
      ex2_sh_lv2x_b_15_15, ex2_sh_lv2x_b_14_14, ex2_sh_lv2x_b_13_13, ex2_sh_lv2x_b_12_12,
      ex2_sh_lv2x_b_11_11, ex2_sh_lv2x_b_10_10, ex2_sh_lv2x_b_9_9, ex2_sh_lv2x_b_8_8,
      ex2_sh_lv2x_b_7_7, ex2_sh_lv2x_b_6_6, ex2_sh_lv2x_b_5_5, ex2_sh_lv2x_b_4_4, ex2_sh_lv2x_b_3_3,
      ex2_sh_lv2x_b_2_2, ex2_sh_lv2x_b_1_1, ex2_sh_lv2x_b_0_0
    )
    ex2_sh_lv2y_b_0_0 <= (~(sh2v4dcd12_cp4 & ex2_sh_lv1_0_0))
    ex2_sh_lv2y_b_1_1 <= (~(sh2v4dcd12_cp4 & ex2_sh_lv1_1_1))
    ex2_sh_lv2y_b_2_2 <= (~(sh2v4dcd12_cp4 & ex2_sh_lv1_2_2))
    ex2_sh_lv2y_b_3_3 <= (~(sh2v4dcd12_cp4 & ex2_sh_lv1_3_3))
    ex2_sh_lv2y_b_4_4 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_0_0) | (sh2v4dcd12_cp4 & ex2_sh_lv1_4_4)))
    ex2_sh_lv2y_b_5_5 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_1_1) | (sh2v4dcd12_cp4 & ex2_sh_lv1_5_5)))
    ex2_sh_lv2y_b_6_6 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_2_2) | (sh2v4dcd12_cp4 & ex2_sh_lv1_6_6)))
    ex2_sh_lv2y_b_7_7 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_3_3) | (sh2v4dcd12_cp4 & ex2_sh_lv1_7_7)))
    ex2_sh_lv2y_b_8_8 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_4_4) | (sh2v4dcd12_cp4 & ex2_sh_lv1_8_8)))
    ex2_sh_lv2y_b_9_9 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_5_5) | (sh2v4dcd12_cp4 & ex2_sh_lv1_9_9)))
    ex2_sh_lv2y_b_10_10 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_6_6) | (sh2v4dcd12_cp4 & ex2_sh_lv1_10_10)))
    ex2_sh_lv2y_b_11_11 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_7_7) | (sh2v4dcd12_cp4 & ex2_sh_lv1_11_11)))
    ex2_sh_lv2y_b_12_12 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_8_8) | (sh2v4dcd12_cp4 & ex2_sh_lv1_12_12)))
    ex2_sh_lv2y_b_13_13 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_9_9) | (sh2v4dcd12_cp4 & ex2_sh_lv1_13_13)))
    ex2_sh_lv2y_b_14_14 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_10_10) | (sh2v4dcd12_cp4 & ex2_sh_lv1_14_14)))
    ex2_sh_lv2y_b_15_15 <= (~((sh2v4dcd08_cp4 & ex2_sh_lv1_11_11) | (sh2v4dcd12_cp4 & ex2_sh_lv1_15_15)))
    ex2_sh_lv2y_b_16_16 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_12_12) | (sh2v4dcd12_cp3 & ex2_sh_lv1_16_16)))
    ex2_sh_lv2y_b_17_17 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_13_13) | (sh2v4dcd12_cp3 & ex2_sh_lv1_17_17)))
    ex2_sh_lv2y_b_18_18 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_14_14) | (sh2v4dcd12_cp3 & ex2_sh_lv1_18_18)))
    ex2_sh_lv2y_b_19_19 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_15_15) | (sh2v4dcd12_cp3 & ex2_sh_lv1_19_19)))
    ex2_sh_lv2y_b_20_20 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_16_16) | (sh2v4dcd12_cp3 & ex2_sh_lv1_20_20)))
    ex2_sh_lv2y_b_21_21 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_17_17) | (sh2v4dcd12_cp3 & ex2_sh_lv1_21_21)))
    ex2_sh_lv2y_b_22_22 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_18_18) | (sh2v4dcd12_cp3 & ex2_sh_lv1_22_22)))
    ex2_sh_lv2y_b_23_23 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_19_19) | (sh2v4dcd12_cp3 & ex2_sh_lv1_23_23)))
    ex2_sh_lv2y_b_24_24 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_20_20) | (sh2v4dcd12_cp3 & ex2_sh_lv1_24_24)))
    ex2_sh_lv2y_b_25_25 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_21_21) | (sh2v4dcd12_cp3 & ex2_sh_lv1_25_25)))
    ex2_sh_lv2y_b_26_26 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_22_22) | (sh2v4dcd12_cp3 & ex2_sh_lv1_26_26)))
    ex2_sh_lv2y_b_27_27 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_23_23) | (sh2v4dcd12_cp3 & ex2_sh_lv1_27_27)))
    ex2_sh_lv2y_b_28_28 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_24_24) | (sh2v4dcd12_cp3 & ex2_sh_lv1_28_28)))
    ex2_sh_lv2y_b_29_29 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_25_25) | (sh2v4dcd12_cp3 & ex2_sh_lv1_29_29)))
    ex2_sh_lv2y_b_30_30 <= (~((sh2v4dcd08_cp3 & ex2_sh_lv1_26_26) | (sh2v4dcd12_cp3 & ex2_sh_lv1_30_30)))
    ex2_sh_lv2y_b_31_31 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_27_27) | (sh2v4dcd12_cp2 & ex2_sh_lv1_31_31)))
    ex2_sh_lv2y_b_32_32 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_28_28) | (sh2v4dcd12_cp2 & ex2_sh_lv1_32_32)))
    ex2_sh_lv2y_b_33_33 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_29_29) | (sh2v4dcd12_cp2 & ex2_sh_lv1_33_33)))
    ex2_sh_lv2y_b_34_34 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_30_30) | (sh2v4dcd12_cp2 & ex2_sh_lv1_34_34)))
    ex2_sh_lv2y_b_35_35 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_31_31) | (sh2v4dcd12_cp2 & ex2_sh_lv1_35_35)))
    ex2_sh_lv2y_b_36_36 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_32_32) | (sh2v4dcd12_cp2 & ex2_sh_lv1_36_36)))
    ex2_sh_lv2y_b_37_37 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_33_33) | (sh2v4dcd12_cp2 & ex2_sh_lv1_37_37)))
    ex2_sh_lv2y_b_38_38 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_34_34) | (sh2v4dcd12_cp2 & ex2_sh_lv1_38_38)))
    ex2_sh_lv2y_b_39_39 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_35_35) | (sh2v4dcd12_cp2 & ex2_sh_lv1_39_39)))
    ex2_sh_lv2y_b_40_40 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_36_36) | (sh2v4dcd12_cp2 & ex2_sh_lv1_40_40)))
    ex2_sh_lv2y_b_41_41 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_37_37) | (sh2v4dcd12_cp2 & ex2_sh_lv1_41_41)))
    ex2_sh_lv2y_b_42_42 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_38_38) | (sh2v4dcd12_cp2 & ex2_sh_lv1_42_42)))
    ex2_sh_lv2y_b_43_43 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_39_39) | (sh2v4dcd12_cp2 & ex2_sh_lv1_43_43)))
    ex2_sh_lv2y_b_44_44 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_40_40) | (sh2v4dcd12_cp2 & ex2_sh_lv1_44_44)))
    ex2_sh_lv2y_b_45_45 <= (~((sh2v4dcd08_cp2 & ex2_sh_lv1_41_41) | (sh2v4dcd12_cp2 & ex2_sh_lv1_45_45)))
    ex2_sh_lv2y_b_46_46 <= (~((sh2v4dcd08_cp1 & ex2_sh_lv1_42_42) | (sh2v4dcd12_cp1 & ex2_sh_lv1_46_46)))
    ex2_sh_lv2y_b_47_47 <= (~((sh2v4dcd08_cp1 & ex2_sh_lv1_43_43) | (sh2v4dcd12_cp1 & ex2_sh_lv1_47_47)))
    ex2_sh_lv2y_b_48_48 <= (~((sh2v4dcd08_cp1 & ex2_sh_lv1_44_44) | (sh2v4dcd12_cp1 & ex2_sh_lv1_48_48)))
    ex2_sh_lv2y_b_49_49 <= (~((sh2v4dcd08_cp1 & ex2_sh_lv1_45_45) | (sh2v4dcd12_cp1 & ex2_sh_lv1_49_49)))
    ex2_sh_lv2y_b_50_50 <= (~((sh2v4dcd08_cp1 & ex2_sh_lv1_46_46) | (sh2v4dcd12_cp1 & ex2_sh_lv1_50_50)))
    ex2_sh_lv2y_b_51_51 <= (~((sh2v4dcd08_cp1 & ex2_sh_lv1_47_47) | (sh2v4dcd12_cp1 & ex2_sh_lv1_51_51)))
    ex2_sh_lv2y_b_52_52 <= (~((sh2v4dcd08_cp1 & ex2_sh_lv1_48_48) | (sh2v4dcd12_cp1 & ex2_sh_lv1_52_52)))
    ex2_sh_lv2y_b_53_53 <= (~((sh2v4dcd08_cp1 & ex2_sh_lv1_49_49) | (sh2v4dcd12_cp1 & ex2_sh_lv1_53_53)))
    ex2_sh_lv2y_b_54_54 <= (~((sh2v4dcd08_cp1 & ex2_sh_lv1_50_50) | (sh2v4dcd12_cp1 & ex2_sh_lv1_54_54)))
    ex2_sh_lv2y_b_55_55 <= (~((sh2v4dcd08_cp1 & ex2_sh_lv1_51_51) | (sh2v4dcd12_cp1 & ex2_sh_lv1_55_55)))
    ex2_sh_lv2y_b_56_56 <= (~(sh2v4dcd08_cp1 & ex2_sh_lv1_52_52))
    ex2_sh_lv2y_b_57_57 <= (~(sh2v4dcd08_cp1 & ex2_sh_lv1_53_53))
    ex2_sh_lv2y_b_58_58 <= (~(sh2v4dcd08_cp1 & ex2_sh_lv1_54_54))
    ex2_sh_lv2y_b_59_59 <= (~(sh2v4dcd08_cp1 & ex2_sh_lv1_55_55))
    ex2_sh_lv2y_b <= cat(
      ex2_sh_lv2y_b_59_59, ex2_sh_lv2y_b_58_58, ex2_sh_lv2y_b_57_57, ex2_sh_lv2y_b_56_56,
      ex2_sh_lv2y_b_55_55, ex2_sh_lv2y_b_54_54, ex2_sh_lv2y_b_53_53, ex2_sh_lv2y_b_52_52,
      ex2_sh_lv2y_b_51_51, ex2_sh_lv2y_b_50_50, ex2_sh_lv2y_b_49_49, ex2_sh_lv2y_b_48_48,
      ex2_sh_lv2y_b_47_47, ex2_sh_lv2y_b_46_46, ex2_sh_lv2y_b_45_45, ex2_sh_lv2y_b_44_44,
      ex2_sh_lv2y_b_43_43, ex2_sh_lv2y_b_42_42, ex2_sh_lv2y_b_41_41, ex2_sh_lv2y_b_40_40,
      ex2_sh_lv2y_b_39_39, ex2_sh_lv2y_b_38_38, ex2_sh_lv2y_b_37_37, ex2_sh_lv2y_b_36_36,
      ex2_sh_lv2y_b_35_35, ex2_sh_lv2y_b_34_34, ex2_sh_lv2y_b_33_33, ex2_sh_lv2y_b_32_32,
      ex2_sh_lv2y_b_31_31, ex2_sh_lv2y_b_30_30, ex2_sh_lv2y_b_29_29, ex2_sh_lv2y_b_28_28,
      ex2_sh_lv2y_b_27_27, ex2_sh_lv2y_b_26_26, ex2_sh_lv2y_b_25_25, ex2_sh_lv2y_b_24_24,
      ex2_sh_lv2y_b_23_23, ex2_sh_lv2y_b_22_22, ex2_sh_lv2y_b_21_21, ex2_sh_lv2y_b_20_20,
      ex2_sh_lv2y_b_19_19, ex2_sh_lv2y_b_18_18, ex2_sh_lv2y_b_17_17, ex2_sh_lv2y_b_16_16,
      ex2_sh_lv2y_b_15_15, ex2_sh_lv2y_b_14_14, ex2_sh_lv2y_b_13_13, ex2_sh_lv2y_b_12_12,
      ex2_sh_lv2y_b_11_11, ex2_sh_lv2y_b_10_10, ex2_sh_lv2y_b_9_9, ex2_sh_lv2y_b_8_8,
      ex2_sh_lv2y_b_7_7, ex2_sh_lv2y_b_6_6, ex2_sh_lv2y_b_5_5, ex2_sh_lv2y_b_4_4, ex2_sh_lv2y_b_3_3,
      ex2_sh_lv2y_b_2_2, ex2_sh_lv2y_b_1_1, ex2_sh_lv2y_b_0_0
    )
    ex2_sh_lv2z_b_0_0 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[0]))
    ex2_sh_lv2z_b_1_1 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[1]))
    ex2_sh_lv2z_b_2_2 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[2]))
    ex2_sh_lv2z_b_3_3 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[3]))
    ex2_sh_lv2z_b_4_4 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[4]))
    ex2_sh_lv2z_b_5_5 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[5]))
    ex2_sh_lv2z_b_6_6 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[6]))
    ex2_sh_lv2z_b_7_7 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[7]))
    ex2_sh_lv2z_b_8_8 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[8]))
    ex2_sh_lv2z_b_9_9 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[9]))
    ex2_sh_lv2z_b_10_10 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[10]))
    ex2_sh_lv2z_b_11_11 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[11]))
    ex2_sh_lv2z_b_12_12 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[12]))
    ex2_sh_lv2z_b_13_13 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[13]))
    ex2_sh_lv2z_b_14_14 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[14]))
    ex2_sh_lv2z_b_15_15 <= (~(sh2v4dcdpp_cp4 & ex2_b_frac[15]))
    ex2_sh_lv2z_b_16_16 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[16]))
    ex2_sh_lv2z_b_17_17 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[17]))
    ex2_sh_lv2z_b_18_18 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[18]))
    ex2_sh_lv2z_b_19_19 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[19]))
    ex2_sh_lv2z_b_20_20 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[20]))
    ex2_sh_lv2z_b_21_21 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[21]))
    ex2_sh_lv2z_b_22_22 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[22]))
    ex2_sh_lv2z_b_23_23 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[23]))
    ex2_sh_lv2z_b_24_24 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[24]))
    ex2_sh_lv2z_b_25_25 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[25]))
    ex2_sh_lv2z_b_26_26 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[26]))
    ex2_sh_lv2z_b_27_27 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[27]))
    ex2_sh_lv2z_b_28_28 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[28]))
    ex2_sh_lv2z_b_29_29 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[29]))
    ex2_sh_lv2z_b_30_30 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[30]))
    ex2_sh_lv2z_b_31_31 <= (~(sh2v4dcdpp_cp3 & ex2_b_frac[31]))
    ex2_sh_lv2z_b_32_32 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[32]))
    ex2_sh_lv2z_b_33_33 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[33]))
    ex2_sh_lv2z_b_34_34 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[34]))
    ex2_sh_lv2z_b_35_35 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[35]))
    ex2_sh_lv2z_b_36_36 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[36]))
    ex2_sh_lv2z_b_37_37 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[37]))
    ex2_sh_lv2z_b_38_38 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[38]))
    ex2_sh_lv2z_b_39_39 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[39]))
    ex2_sh_lv2z_b_40_40 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[40]))
    ex2_sh_lv2z_b_41_41 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[41]))
    ex2_sh_lv2z_b_42_42 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[42]))
    ex2_sh_lv2z_b_43_43 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[43]))
    ex2_sh_lv2z_b_44_44 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[44]))
    ex2_sh_lv2z_b_45_45 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[45]))
    ex2_sh_lv2z_b_46_46 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[46]))
    ex2_sh_lv2z_b_47_47 <= (~(sh2v4dcdpp_cp2 & ex2_b_frac[47]))
    ex2_sh_lv2z_b_48_48 <= (~(sh2v4dcdpp_cp1 & ex2_b_frac[48]))
    ex2_sh_lv2z_b_49_49 <= (~(sh2v4dcdpp_cp1 & ex2_b_frac[49]))
    ex2_sh_lv2z_b_50_50 <= (~(sh2v4dcdpp_cp1 & ex2_b_frac[50]))
    ex2_sh_lv2z_b_51_51 <= (~(sh2v4dcdpp_cp1 & ex2_b_frac[51]))
    ex2_sh_lv2z_b_52_52 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_52_52))
    ex2_sh_lv2z_b_53_53 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_53_53))
    ex2_sh_lv2z_b_54_54 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_54_54))
    ex2_sh_lv2z_b_55_55 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_55_55))
    ex2_sh_lv2z_b_56_56 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_56_56))
    ex2_sh_lv2z_b_57_57 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_57_57))
    ex2_sh_lv2z_b_58_58 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_58_58))
    ex2_sh_lv2z_b_59_59 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_59_59))
    ex2_sh_lv2z_b_60_60 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_60_60))
    ex2_sh_lv2z_b_61_61 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_61_61))
    ex2_sh_lv2z_b_62_62 <= (~(sh2v4dcdpp_cp1 & ex2_special_fcfid_62_62))
    ex2_sh_lv2z_b_63_63 <= (~(sh2v4dcdpp_cp1 & ex2_b_sign))
    ex2_sh_lv2z_b <= cat(
      ex2_sh_lv2z_b_63_63, ex2_sh_lv2z_b_62_62, ex2_sh_lv2z_b_61_61, ex2_sh_lv2z_b_60_60,
      ex2_sh_lv2z_b_59_59, ex2_sh_lv2z_b_58_58, ex2_sh_lv2z_b_57_57, ex2_sh_lv2z_b_56_56,
      ex2_sh_lv2z_b_55_55, ex2_sh_lv2z_b_54_54, ex2_sh_lv2z_b_53_53, ex2_sh_lv2z_b_52_52,
      ex2_sh_lv2z_b_51_51, ex2_sh_lv2z_b_50_50, ex2_sh_lv2z_b_49_49, ex2_sh_lv2z_b_48_48,
      ex2_sh_lv2z_b_47_47, ex2_sh_lv2z_b_46_46, ex2_sh_lv2z_b_45_45, ex2_sh_lv2z_b_44_44,
      ex2_sh_lv2z_b_43_43, ex2_sh_lv2z_b_42_42, ex2_sh_lv2z_b_41_41, ex2_sh_lv2z_b_40_40,
      ex2_sh_lv2z_b_39_39, ex2_sh_lv2z_b_38_38, ex2_sh_lv2z_b_37_37, ex2_sh_lv2z_b_36_36,
      ex2_sh_lv2z_b_35_35, ex2_sh_lv2z_b_34_34, ex2_sh_lv2z_b_33_33, ex2_sh_lv2z_b_32_32,
      ex2_sh_lv2z_b_31_31, ex2_sh_lv2z_b_30_30, ex2_sh_lv2z_b_29_29, ex2_sh_lv2z_b_28_28,
      ex2_sh_lv2z_b_27_27, ex2_sh_lv2z_b_26_26, ex2_sh_lv2z_b_25_25, ex2_sh_lv2z_b_24_24,
      ex2_sh_lv2z_b_23_23, ex2_sh_lv2z_b_22_22, ex2_sh_lv2z_b_21_21, ex2_sh_lv2z_b_20_20,
      ex2_sh_lv2z_b_19_19, ex2_sh_lv2z_b_18_18, ex2_sh_lv2z_b_17_17, ex2_sh_lv2z_b_16_16,
      ex2_sh_lv2z_b_15_15, ex2_sh_lv2z_b_14_14, ex2_sh_lv2z_b_13_13, ex2_sh_lv2z_b_12_12,
      ex2_sh_lv2z_b_11_11, ex2_sh_lv2z_b_10_10, ex2_sh_lv2z_b_9_9, ex2_sh_lv2z_b_8_8,
      ex2_sh_lv2z_b_7_7, ex2_sh_lv2z_b_6_6, ex2_sh_lv2z_b_5_5, ex2_sh_lv2z_b_4_4, ex2_sh_lv2z_b_3_3,
      ex2_sh_lv2z_b_2_2, ex2_sh_lv2z_b_1_1, ex2_sh_lv2z_b_0_0
    )
    ex2_sh_lvl2_0_0 <= (~ex2_sh_lv2y_b_0_0)
    ex2_sh_lvl2_1_1 <= (~ex2_sh_lv2y_b_1_1)
    ex2_sh_lvl2_2_2 <= (~ex2_sh_lv2y_b_2_2)
    ex2_sh_lvl2_3_3 <= (~ex2_sh_lv2y_b_3_3)
    ex2_sh_lvl2_4_4 <= (~(ex2_sh_lv2y_b_4_4 & ex2_sh_lv2z_b_0_0))
    ex2_sh_lvl2_5_5 <= (~(ex2_sh_lv2y_b_5_5 & ex2_sh_lv2z_b_1_1))
    ex2_sh_lvl2_6_6 <= (~(ex2_sh_lv2y_b_6_6 & ex2_sh_lv2z_b_2_2))
    ex2_sh_lvl2_7_7 <= (~(ex2_sh_lv2y_b_7_7 & ex2_sh_lv2z_b_3_3))
    ex2_sh_lvl2_8_8 <= (~((ex2_sh_lv2x_b_0_0 & ex2_sh_lv2y_b_8_8) & ex2_sh_lv2z_b_4_4))
    ex2_sh_lvl2_9_9 <= (~((ex2_sh_lv2x_b_1_1 & ex2_sh_lv2y_b_9_9) & ex2_sh_lv2z_b_5_5))
    ex2_sh_lvl2_10_10 <= (~((ex2_sh_lv2x_b_2_2 & ex2_sh_lv2y_b_10_10) & ex2_sh_lv2z_b_6_6))
    ex2_sh_lvl2_11_11 <= (~((ex2_sh_lv2x_b_3_3 & ex2_sh_lv2y_b_11_11) & ex2_sh_lv2z_b_7_7))
    ex2_sh_lvl2_12_12 <= (~((ex2_sh_lv2x_b_4_4 & ex2_sh_lv2y_b_12_12) & ex2_sh_lv2z_b_8_8))
    ex2_sh_lvl2_13_13 <= (~((ex2_sh_lv2x_b_5_5 & ex2_sh_lv2y_b_13_13) & ex2_sh_lv2z_b_9_9))
    ex2_sh_lvl2_14_14 <= (~((ex2_sh_lv2x_b_6_6 & ex2_sh_lv2y_b_14_14) & ex2_sh_lv2z_b_10_10))
    ex2_sh_lvl2_15_15 <= (~((ex2_sh_lv2x_b_7_7 & ex2_sh_lv2y_b_15_15) & ex2_sh_lv2z_b_11_11))
    ex2_sh_lvl2_16_16 <= (~((ex2_sh_lv2x_b_8_8 & ex2_sh_lv2y_b_16_16) & ex2_sh_lv2z_b_12_12))
    ex2_sh_lvl2_17_17 <= (~((ex2_sh_lv2x_b_9_9 & ex2_sh_lv2y_b_17_17) & ex2_sh_lv2z_b_13_13))
    ex2_sh_lvl2_18_18 <= (~((ex2_sh_lv2x_b_10_10 & ex2_sh_lv2y_b_18_18) & ex2_sh_lv2z_b_14_14))
    ex2_sh_lvl2_19_19 <= (~((ex2_sh_lv2x_b_11_11 & ex2_sh_lv2y_b_19_19) & ex2_sh_lv2z_b_15_15))
    ex2_sh_lvl2_20_20 <= (~((ex2_sh_lv2x_b_12_12 & ex2_sh_lv2y_b_20_20) & ex2_sh_lv2z_b_16_16))
    ex2_sh_lvl2_21_21 <= (~((ex2_sh_lv2x_b_13_13 & ex2_sh_lv2y_b_21_21) & ex2_sh_lv2z_b_17_17))
    ex2_sh_lvl2_22_22 <= (~((ex2_sh_lv2x_b_14_14 & ex2_sh_lv2y_b_22_22) & ex2_sh_lv2z_b_18_18))
    ex2_sh_lvl2_23_23 <= (~((ex2_sh_lv2x_b_15_15 & ex2_sh_lv2y_b_23_23) & ex2_sh_lv2z_b_19_19))
    ex2_sh_lvl2_24_24 <= (~((ex2_sh_lv2x_b_16_16 & ex2_sh_lv2y_b_24_24) & ex2_sh_lv2z_b_20_20))
    ex2_sh_lvl2_25_25 <= (~((ex2_sh_lv2x_b_17_17 & ex2_sh_lv2y_b_25_25) & ex2_sh_lv2z_b_21_21))
    ex2_sh_lvl2_26_26 <= (~((ex2_sh_lv2x_b_18_18 & ex2_sh_lv2y_b_26_26) & ex2_sh_lv2z_b_22_22))
    ex2_sh_lvl2_27_27 <= (~((ex2_sh_lv2x_b_19_19 & ex2_sh_lv2y_b_27_27) & ex2_sh_lv2z_b_23_23))
    ex2_sh_lvl2_28_28 <= (~((ex2_sh_lv2x_b_20_20 & ex2_sh_lv2y_b_28_28) & ex2_sh_lv2z_b_24_24))
    ex2_sh_lvl2_29_29 <= (~((ex2_sh_lv2x_b_21_21 & ex2_sh_lv2y_b_29_29) & ex2_sh_lv2z_b_25_25))
    ex2_sh_lvl2_30_30 <= (~((ex2_sh_lv2x_b_22_22 & ex2_sh_lv2y_b_30_30) & ex2_sh_lv2z_b_26_26))
    ex2_sh_lvl2_31_31 <= (~((ex2_sh_lv2x_b_23_23 & ex2_sh_lv2y_b_31_31) & ex2_sh_lv2z_b_27_27))
    ex2_sh_lvl2_32_32 <= (~((ex2_sh_lv2x_b_24_24 & ex2_sh_lv2y_b_32_32) & ex2_sh_lv2z_b_28_28))
    ex2_sh_lvl2_33_33 <= (~((ex2_sh_lv2x_b_25_25 & ex2_sh_lv2y_b_33_33) & ex2_sh_lv2z_b_29_29))
    ex2_sh_lvl2_34_34 <= (~((ex2_sh_lv2x_b_26_26 & ex2_sh_lv2y_b_34_34) & ex2_sh_lv2z_b_30_30))
    ex2_sh_lvl2_35_35 <= (~((ex2_sh_lv2x_b_27_27 & ex2_sh_lv2y_b_35_35) & ex2_sh_lv2z_b_31_31))
    ex2_sh_lvl2_36_36 <= (~((ex2_sh_lv2x_b_28_28 & ex2_sh_lv2y_b_36_36) & ex2_sh_lv2z_b_32_32))
    ex2_sh_lvl2_37_37 <= (~((ex2_sh_lv2x_b_29_29 & ex2_sh_lv2y_b_37_37) & ex2_sh_lv2z_b_33_33))
    ex2_sh_lvl2_38_38 <= (~((ex2_sh_lv2x_b_30_30 & ex2_sh_lv2y_b_38_38) & ex2_sh_lv2z_b_34_34))
    ex2_sh_lvl2_39_39 <= (~((ex2_sh_lv2x_b_31_31 & ex2_sh_lv2y_b_39_39) & ex2_sh_lv2z_b_35_35))
    ex2_sh_lvl2_40_40 <= (~((ex2_sh_lv2x_b_32_32 & ex2_sh_lv2y_b_40_40) & ex2_sh_lv2z_b_36_36))
    ex2_sh_lvl2_41_41 <= (~((ex2_sh_lv2x_b_33_33 & ex2_sh_lv2y_b_41_41) & ex2_sh_lv2z_b_37_37))
    ex2_sh_lvl2_42_42 <= (~((ex2_sh_lv2x_b_34_34 & ex2_sh_lv2y_b_42_42) & ex2_sh_lv2z_b_38_38))
    ex2_sh_lvl2_43_43 <= (~((ex2_sh_lv2x_b_35_35 & ex2_sh_lv2y_b_43_43) & ex2_sh_lv2z_b_39_39))
    ex2_sh_lvl2_44_44 <= (~((ex2_sh_lv2x_b_36_36 & ex2_sh_lv2y_b_44_44) & ex2_sh_lv2z_b_40_40))
    ex2_sh_lvl2_45_45 <= (~((ex2_sh_lv2x_b_37_37 & ex2_sh_lv2y_b_45_45) & ex2_sh_lv2z_b_41_41))
    ex2_sh_lvl2_46_46 <= (~((ex2_sh_lv2x_b_38_38 & ex2_sh_lv2y_b_46_46) & ex2_sh_lv2z_b_42_42))
    ex2_sh_lvl2_47_47 <= (~((ex2_sh_lv2x_b_39_39 & ex2_sh_lv2y_b_47_47) & ex2_sh_lv2z_b_43_43))
    ex2_sh_lvl2_48_48 <= (~((ex2_sh_lv2x_b_40_40 & ex2_sh_lv2y_b_48_48) & ex2_sh_lv2z_b_44_44))
    ex2_sh_lvl2_49_49 <= (~((ex2_sh_lv2x_b_41_41 & ex2_sh_lv2y_b_49_49) & ex2_sh_lv2z_b_45_45))
    ex2_sh_lvl2_50_50 <= (~((ex2_sh_lv2x_b_42_42 & ex2_sh_lv2y_b_50_50) & ex2_sh_lv2z_b_46_46))
    ex2_sh_lvl2_51_51 <= (~((ex2_sh_lv2x_b_43_43 & ex2_sh_lv2y_b_51_51) & ex2_sh_lv2z_b_47_47))
    ex2_sh_lvl2_52_52 <= (~((ex2_sh_lv2x_b_44_44 & ex2_sh_lv2y_b_52_52) & ex2_sh_lv2z_b_48_48))
    ex2_sh_lvl2_53_53 <= (~((ex2_sh_lv2x_b_45_45 & ex2_sh_lv2y_b_53_53) & ex2_sh_lv2z_b_49_49))
    ex2_sh_lvl2_54_54 <= (~((ex2_sh_lv2x_b_46_46 & ex2_sh_lv2y_b_54_54) & ex2_sh_lv2z_b_50_50))
    ex2_sh_lvl2_55_55 <= (~((ex2_sh_lv2x_b_47_47 & ex2_sh_lv2y_b_55_55) & ex2_sh_lv2z_b_51_51))
    ex2_sh_lvl2_56_56 <= (~((ex2_sh_lv2x_b_48_48 & ex2_sh_lv2y_b_56_56) & ex2_sh_lv2z_b_52_52))
    ex2_sh_lvl2_57_57 <= (~((ex2_sh_lv2x_b_49_49 & ex2_sh_lv2y_b_57_57) & ex2_sh_lv2z_b_53_53))
    ex2_sh_lvl2_58_58 <= (~((ex2_sh_lv2x_b_50_50 & ex2_sh_lv2y_b_58_58) & ex2_sh_lv2z_b_54_54))
    ex2_sh_lvl2_59_59 <= (~((ex2_sh_lv2x_b_51_51 & ex2_sh_lv2y_b_59_59) & ex2_sh_lv2z_b_55_55))
    ex2_sh_lvl2_60_60 <= (~(ex2_sh_lv2x_b_52_52 & ex2_sh_lv2z_b_56_56))
    ex2_sh_lvl2_61_61 <= (~(ex2_sh_lv2x_b_53_53 & ex2_sh_lv2z_b_57_57))
    ex2_sh_lvl2_62_62 <= (~(ex2_sh_lv2x_b_54_54 & ex2_sh_lv2z_b_58_58))
    ex2_sh_lvl2_63_63 <= (~(ex2_sh_lv2x_b_55_55 & ex2_sh_lv2z_b_59_59))
    ex2_sh_lvl2_64_64 <= (~(ex2_sh_lv2x_b_56_56 & ex2_sh_lv2z_b_60_60))
    ex2_sh_lvl2_65_65 <= (~(ex2_sh_lv2x_b_57_57 & ex2_sh_lv2z_b_61_61))
    ex2_sh_lvl2_66_66 <= (~(ex2_sh_lv2x_b_58_58 & ex2_sh_lv2z_b_62_62))
    ex2_sh_lvl2_67_67 <= (~(ex2_sh_lv2x_b_59_59 & ex2_sh_lv2z_b_63_63))
    ex2_sh_lvl2 <= cat(
      ex2_sh_lvl2_67_67, ex2_sh_lvl2_66_66, ex2_sh_lvl2_65_65, ex2_sh_lvl2_64_64, ex2_sh_lvl2_63_63,
      ex2_sh_lvl2_62_62, ex2_sh_lvl2_61_61, ex2_sh_lvl2_60_60, ex2_sh_lvl2_59_59, ex2_sh_lvl2_58_58,
      ex2_sh_lvl2_57_57, ex2_sh_lvl2_56_56, ex2_sh_lvl2_55_55, ex2_sh_lvl2_54_54, ex2_sh_lvl2_53_53,
      ex2_sh_lvl2_52_52, ex2_sh_lvl2_51_51, ex2_sh_lvl2_50_50, ex2_sh_lvl2_49_49, ex2_sh_lvl2_48_48,
      ex2_sh_lvl2_47_47, ex2_sh_lvl2_46_46, ex2_sh_lvl2_45_45, ex2_sh_lvl2_44_44, ex2_sh_lvl2_43_43,
      ex2_sh_lvl2_42_42, ex2_sh_lvl2_41_41, ex2_sh_lvl2_40_40, ex2_sh_lvl2_39_39, ex2_sh_lvl2_38_38,
      ex2_sh_lvl2_37_37, ex2_sh_lvl2_36_36, ex2_sh_lvl2_35_35, ex2_sh_lvl2_34_34, ex2_sh_lvl2_33_33,
      ex2_sh_lvl2_32_32, ex2_sh_lvl2_31_31, ex2_sh_lvl2_30_30, ex2_sh_lvl2_29_29, ex2_sh_lvl2_28_28,
      ex2_sh_lvl2_27_27, ex2_sh_lvl2_26_26, ex2_sh_lvl2_25_25, ex2_sh_lvl2_24_24, ex2_sh_lvl2_23_23,
      ex2_sh_lvl2_22_22, ex2_sh_lvl2_21_21, ex2_sh_lvl2_20_20, ex2_sh_lvl2_19_19, ex2_sh_lvl2_18_18,
      ex2_sh_lvl2_17_17, ex2_sh_lvl2_16_16, ex2_sh_lvl2_15_15, ex2_sh_lvl2_14_14, ex2_sh_lvl2_13_13,
      ex2_sh_lvl2_12_12, ex2_sh_lvl2_11_11, ex2_sh_lvl2_10_10, ex2_sh_lvl2_9_9, ex2_sh_lvl2_8_8,
      ex2_sh_lvl2_7_7, ex2_sh_lvl2_6_6, ex2_sh_lvl2_5_5, ex2_sh_lvl2_4_4, ex2_sh_lvl2_3_3,
      ex2_sh_lvl2_2_2, ex2_sh_lvl2_1_1, ex2_sh_lvl2_0_0
    )
  end
end
