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
# //  Description:  XU ECC Check Macro
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_eccchk.v:35 (fixed configuration)
class TriEccchk < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_eccchk"
  end

  input :din, width: 64
  input :encorr
  input :nsyn, width: 8
  output :corrd, width: 64
  output :sbe
  output :ue

  wire :ecc64_syn, width: 8
  wire :ecc64_DcdD, width: 72
  wire :ecc64_synzero
  wire :ecc64_sbe_int
  wire :ecc64_A0to1, width: 4
  wire :ecc64_A2to3, width: 4
  wire :ecc64_A4to5, width: 4
  wire :ecc64_A6to7, width: 3
  wire :ecc64_A0to1_0_0
  wire :ecc64_A0to1_1_1
  wire :ecc64_A0to1_2_2
  wire :ecc64_A0to1_3_3
  wire :ecc64_A2to3_0_0
  wire :ecc64_A2to3_1_1
  wire :ecc64_A2to3_2_2
  wire :ecc64_A2to3_3_3
  wire :ecc64_A4to5_0_0
  wire :ecc64_A4to5_1_1
  wire :ecc64_A4to5_2_2
  wire :ecc64_A4to5_3_3
  wire :ecc64_A6to7_0_0
  wire :ecc64_A6to7_1_1
  wire :ecc64_A6to7_2_2
  wire :ecc64_DcdD_0_0
  wire :ecc64_DcdD_1_1
  wire :ecc64_DcdD_2_2
  wire :ecc64_DcdD_3_3
  wire :ecc64_DcdD_4_4
  wire :ecc64_DcdD_5_5
  wire :ecc64_DcdD_6_6
  wire :ecc64_DcdD_7_7
  wire :ecc64_DcdD_8_8
  wire :ecc64_DcdD_9_9
  wire :ecc64_DcdD_10_10
  wire :ecc64_DcdD_11_11
  wire :ecc64_DcdD_12_12
  wire :ecc64_DcdD_13_13
  wire :ecc64_DcdD_14_14
  wire :ecc64_DcdD_15_15
  wire :ecc64_DcdD_16_16
  wire :ecc64_DcdD_17_17
  wire :ecc64_DcdD_18_18
  wire :ecc64_DcdD_19_19
  wire :ecc64_DcdD_20_20
  wire :ecc64_DcdD_21_21
  wire :ecc64_DcdD_22_22
  wire :ecc64_DcdD_23_23
  wire :ecc64_DcdD_24_24
  wire :ecc64_DcdD_25_25
  wire :ecc64_DcdD_26_26
  wire :ecc64_DcdD_27_27
  wire :ecc64_DcdD_28_28
  wire :ecc64_DcdD_29_29
  wire :ecc64_DcdD_30_30
  wire :ecc64_DcdD_31_31
  wire :ecc64_DcdD_32_32
  wire :ecc64_DcdD_33_33
  wire :ecc64_DcdD_34_34
  wire :ecc64_DcdD_35_35
  wire :ecc64_DcdD_36_36
  wire :ecc64_DcdD_37_37
  wire :ecc64_DcdD_38_38
  wire :ecc64_DcdD_39_39
  wire :ecc64_DcdD_40_40
  wire :ecc64_DcdD_41_41
  wire :ecc64_DcdD_42_42
  wire :ecc64_DcdD_43_43
  wire :ecc64_DcdD_44_44
  wire :ecc64_DcdD_45_45
  wire :ecc64_DcdD_46_46
  wire :ecc64_DcdD_47_47
  wire :ecc64_DcdD_48_48
  wire :ecc64_DcdD_49_49
  wire :ecc64_DcdD_50_50
  wire :ecc64_DcdD_51_51
  wire :ecc64_DcdD_52_52
  wire :ecc64_DcdD_53_53
  wire :ecc64_DcdD_54_54
  wire :ecc64_DcdD_55_55
  wire :ecc64_DcdD_56_56
  wire :ecc64_DcdD_57_57
  wire :ecc64_DcdD_58_58
  wire :ecc64_DcdD_59_59
  wire :ecc64_DcdD_60_60
  wire :ecc64_DcdD_61_61
  wire :ecc64_DcdD_62_62
  wire :ecc64_DcdD_63_63
  wire :ecc64_DcdD_64_64
  wire :ecc64_DcdD_65_65
  wire :ecc64_DcdD_66_66
  wire :ecc64_DcdD_67_67
  wire :ecc64_DcdD_68_68
  wire :ecc64_DcdD_69_69
  wire :ecc64_DcdD_70_70
  wire :ecc64_DcdD_71_71

  behavior do
    ecc64_syn <= (~nsyn)
    ecc64_synzero <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_3_3) | ecc64_A4to5_3_3) | ecc64_A6to7_2_2))
    _corrd_1 = cat(
      ecc64_DcdD_71_71, ecc64_DcdD_70_70, ecc64_DcdD_69_69, ecc64_DcdD_68_68, ecc64_DcdD_67_67,
      ecc64_DcdD_66_66, ecc64_DcdD_65_65, ecc64_DcdD_64_64, ecc64_DcdD_63_63, ecc64_DcdD_62_62,
      ecc64_DcdD_61_61, ecc64_DcdD_60_60, ecc64_DcdD_59_59, ecc64_DcdD_58_58, ecc64_DcdD_57_57,
      ecc64_DcdD_56_56, ecc64_DcdD_55_55, ecc64_DcdD_54_54, ecc64_DcdD_53_53, ecc64_DcdD_52_52,
      ecc64_DcdD_51_51, ecc64_DcdD_50_50, ecc64_DcdD_49_49, ecc64_DcdD_48_48, ecc64_DcdD_47_47,
      ecc64_DcdD_46_46, ecc64_DcdD_45_45, ecc64_DcdD_44_44, ecc64_DcdD_43_43, ecc64_DcdD_42_42,
      ecc64_DcdD_41_41, ecc64_DcdD_40_40, ecc64_DcdD_39_39, ecc64_DcdD_38_38, ecc64_DcdD_37_37,
      ecc64_DcdD_36_36, ecc64_DcdD_35_35, ecc64_DcdD_34_34, ecc64_DcdD_33_33, ecc64_DcdD_32_32,
      ecc64_DcdD_31_31, ecc64_DcdD_30_30, ecc64_DcdD_29_29, ecc64_DcdD_28_28, ecc64_DcdD_27_27,
      ecc64_DcdD_26_26, ecc64_DcdD_25_25, ecc64_DcdD_24_24, ecc64_DcdD_23_23, ecc64_DcdD_22_22,
      ecc64_DcdD_21_21, ecc64_DcdD_20_20, ecc64_DcdD_19_19, ecc64_DcdD_18_18, ecc64_DcdD_17_17,
      ecc64_DcdD_16_16, ecc64_DcdD_15_15, ecc64_DcdD_14_14, ecc64_DcdD_13_13, ecc64_DcdD_12_12,
      ecc64_DcdD_11_11, ecc64_DcdD_10_10, ecc64_DcdD_9_9, ecc64_DcdD_8_8
    )
    corrd <= (din ^ _corrd_1)
    ecc64_sbe_int <= (ecc64_DcdD != lit(0, width: 72))
    sbe <= ecc64_sbe_int
    ue <= (((~ecc64_sbe_int) & (~ecc64_synzero)) & encorr)
    ecc64_A0to1_0_0 <= (~((ecc64_syn[7] & ecc64_syn[6]) & encorr))
    ecc64_A0to1_1_1 <= (~((ecc64_syn[7] & nsyn[6]) & encorr))
    ecc64_A0to1_2_2 <= (~((nsyn[7] & ecc64_syn[6]) & encorr))
    ecc64_A0to1_3_3 <= (~((nsyn[7] & nsyn[6]) & encorr))
    ecc64_A0to1 <= cat(ecc64_A0to1_3_3, ecc64_A0to1_2_2, ecc64_A0to1_1_1, ecc64_A0to1_0_0)
    ecc64_A2to3_0_0 <= (~(ecc64_syn[5] & ecc64_syn[4]))
    ecc64_A2to3_1_1 <= (~(ecc64_syn[5] & nsyn[4]))
    ecc64_A2to3_2_2 <= (~(nsyn[5] & ecc64_syn[4]))
    ecc64_A2to3_3_3 <= (~(nsyn[5] & nsyn[4]))
    ecc64_A2to3 <= cat(ecc64_A2to3_3_3, ecc64_A2to3_2_2, ecc64_A2to3_1_1, ecc64_A2to3_0_0)
    ecc64_A4to5_0_0 <= (~(ecc64_syn[3] & ecc64_syn[2]))
    ecc64_A4to5_1_1 <= (~(ecc64_syn[3] & nsyn[2]))
    ecc64_A4to5_2_2 <= (~(nsyn[3] & ecc64_syn[2]))
    ecc64_A4to5_3_3 <= (~(nsyn[3] & nsyn[2]))
    ecc64_A4to5 <= cat(ecc64_A4to5_3_3, ecc64_A4to5_2_2, ecc64_A4to5_1_1, ecc64_A4to5_0_0)
    ecc64_A6to7_0_0 <= (~(ecc64_syn[1] & nsyn[0]))
    ecc64_A6to7_1_1 <= (~(nsyn[1] & ecc64_syn[0]))
    ecc64_A6to7_2_2 <= (~(nsyn[1] & nsyn[0]))
    ecc64_A6to7 <= cat(ecc64_A6to7_2_2, ecc64_A6to7_1_1, ecc64_A6to7_0_0)
    ecc64_DcdD_0_0 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_3_3) | ecc64_A4to5_3_3) | ecc64_A6to7_1_1))
    ecc64_DcdD_1_1 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_3_3) | ecc64_A4to5_3_3) | ecc64_A6to7_0_0))
    ecc64_DcdD_2_2 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_3_3) | ecc64_A4to5_2_2) | ecc64_A6to7_2_2))
    ecc64_DcdD_3_3 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_3_3) | ecc64_A4to5_1_1) | ecc64_A6to7_2_2))
    ecc64_DcdD_4_4 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_2_2) | ecc64_A4to5_3_3) | ecc64_A6to7_2_2))
    ecc64_DcdD_5_5 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_1_1) | ecc64_A4to5_3_3) | ecc64_A6to7_2_2))
    ecc64_DcdD_6_6 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_3_3) | ecc64_A4to5_3_3) | ecc64_A6to7_2_2))
    ecc64_DcdD_7_7 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_3_3) | ecc64_A4to5_3_3) | ecc64_A6to7_2_2))
    ecc64_DcdD_8_8 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_0_0) | ecc64_A4to5_3_3) | ecc64_A6to7_1_1))
    ecc64_DcdD_9_9 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_0_0) | ecc64_A4to5_3_3) | ecc64_A6to7_1_1))
    ecc64_DcdD_10_10 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_2_2) | ecc64_A4to5_3_3) | ecc64_A6to7_1_1))
    ecc64_DcdD_11_11 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_2_2) | ecc64_A4to5_3_3) | ecc64_A6to7_1_1))
    ecc64_DcdD_12_12 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_1_1) | ecc64_A4to5_3_3) | ecc64_A6to7_1_1))
    ecc64_DcdD_13_13 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_1_1) | ecc64_A4to5_3_3) | ecc64_A6to7_1_1))
    ecc64_DcdD_14_14 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_3_3) | ecc64_A4to5_3_3) | ecc64_A6to7_1_1))
    ecc64_DcdD_15_15 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_0_0) | ecc64_A4to5_0_0) | ecc64_A6to7_0_0))
    ecc64_DcdD_16_16 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_0_0) | ecc64_A4to5_0_0) | ecc64_A6to7_0_0))
    ecc64_DcdD_17_17 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_2_2) | ecc64_A4to5_0_0) | ecc64_A6to7_0_0))
    ecc64_DcdD_18_18 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_2_2) | ecc64_A4to5_0_0) | ecc64_A6to7_0_0))
    ecc64_DcdD_19_19 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_1_1) | ecc64_A4to5_0_0) | ecc64_A6to7_0_0))
    ecc64_DcdD_20_20 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_1_1) | ecc64_A4to5_0_0) | ecc64_A6to7_0_0))
    ecc64_DcdD_21_21 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_3_3) | ecc64_A4to5_0_0) | ecc64_A6to7_0_0))
    ecc64_DcdD_22_22 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_3_3) | ecc64_A4to5_0_0) | ecc64_A6to7_0_0))
    ecc64_DcdD_23_23 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_0_0) | ecc64_A4to5_2_2) | ecc64_A6to7_0_0))
    ecc64_DcdD_24_24 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_0_0) | ecc64_A4to5_2_2) | ecc64_A6to7_0_0))
    ecc64_DcdD_25_25 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_2_2) | ecc64_A4to5_2_2) | ecc64_A6to7_0_0))
    ecc64_DcdD_26_26 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_2_2) | ecc64_A4to5_2_2) | ecc64_A6to7_0_0))
    ecc64_DcdD_27_27 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_1_1) | ecc64_A4to5_2_2) | ecc64_A6to7_0_0))
    ecc64_DcdD_28_28 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_1_1) | ecc64_A4to5_2_2) | ecc64_A6to7_0_0))
    ecc64_DcdD_29_29 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_3_3) | ecc64_A4to5_2_2) | ecc64_A6to7_0_0))
    ecc64_DcdD_30_30 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_3_3) | ecc64_A4to5_2_2) | ecc64_A6to7_0_0))
    ecc64_DcdD_31_31 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_0_0) | ecc64_A4to5_1_1) | ecc64_A6to7_0_0))
    ecc64_DcdD_32_32 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_0_0) | ecc64_A4to5_1_1) | ecc64_A6to7_0_0))
    ecc64_DcdD_33_33 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_2_2) | ecc64_A4to5_1_1) | ecc64_A6to7_0_0))
    ecc64_DcdD_34_34 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_2_2) | ecc64_A4to5_1_1) | ecc64_A6to7_0_0))
    ecc64_DcdD_35_35 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_1_1) | ecc64_A4to5_1_1) | ecc64_A6to7_0_0))
    ecc64_DcdD_36_36 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_1_1) | ecc64_A4to5_1_1) | ecc64_A6to7_0_0))
    ecc64_DcdD_37_37 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_3_3) | ecc64_A4to5_1_1) | ecc64_A6to7_0_0))
    ecc64_DcdD_38_38 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_3_3) | ecc64_A4to5_1_1) | ecc64_A6to7_0_0))
    ecc64_DcdD_39_39 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_0_0) | ecc64_A4to5_3_3) | ecc64_A6to7_0_0))
    ecc64_DcdD_40_40 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_0_0) | ecc64_A4to5_3_3) | ecc64_A6to7_0_0))
    ecc64_DcdD_41_41 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_2_2) | ecc64_A4to5_3_3) | ecc64_A6to7_0_0))
    ecc64_DcdD_42_42 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_2_2) | ecc64_A4to5_3_3) | ecc64_A6to7_0_0))
    ecc64_DcdD_43_43 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_1_1) | ecc64_A4to5_3_3) | ecc64_A6to7_0_0))
    ecc64_DcdD_44_44 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_1_1) | ecc64_A4to5_3_3) | ecc64_A6to7_0_0))
    ecc64_DcdD_45_45 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_3_3) | ecc64_A4to5_3_3) | ecc64_A6to7_0_0))
    ecc64_DcdD_46_46 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_0_0) | ecc64_A4to5_0_0) | ecc64_A6to7_2_2))
    ecc64_DcdD_47_47 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_0_0) | ecc64_A4to5_0_0) | ecc64_A6to7_2_2))
    ecc64_DcdD_48_48 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_2_2) | ecc64_A4to5_0_0) | ecc64_A6to7_2_2))
    ecc64_DcdD_49_49 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_2_2) | ecc64_A4to5_0_0) | ecc64_A6to7_2_2))
    ecc64_DcdD_50_50 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_1_1) | ecc64_A4to5_0_0) | ecc64_A6to7_2_2))
    ecc64_DcdD_51_51 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_1_1) | ecc64_A4to5_0_0) | ecc64_A6to7_2_2))
    ecc64_DcdD_52_52 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_3_3) | ecc64_A4to5_0_0) | ecc64_A6to7_2_2))
    ecc64_DcdD_53_53 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_3_3) | ecc64_A4to5_0_0) | ecc64_A6to7_2_2))
    ecc64_DcdD_54_54 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_0_0) | ecc64_A4to5_2_2) | ecc64_A6to7_2_2))
    ecc64_DcdD_55_55 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_0_0) | ecc64_A4to5_2_2) | ecc64_A6to7_2_2))
    ecc64_DcdD_56_56 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_2_2) | ecc64_A4to5_2_2) | ecc64_A6to7_2_2))
    ecc64_DcdD_57_57 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_2_2) | ecc64_A4to5_2_2) | ecc64_A6to7_2_2))
    ecc64_DcdD_58_58 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_1_1) | ecc64_A4to5_2_2) | ecc64_A6to7_2_2))
    ecc64_DcdD_59_59 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_1_1) | ecc64_A4to5_2_2) | ecc64_A6to7_2_2))
    ecc64_DcdD_60_60 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_3_3) | ecc64_A4to5_2_2) | ecc64_A6to7_2_2))
    ecc64_DcdD_61_61 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_0_0) | ecc64_A4to5_1_1) | ecc64_A6to7_2_2))
    ecc64_DcdD_62_62 <= (~(((ecc64_A0to1_3_3 | ecc64_A2to3_0_0) | ecc64_A4to5_1_1) | ecc64_A6to7_2_2))
    ecc64_DcdD_63_63 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_2_2) | ecc64_A4to5_1_1) | ecc64_A6to7_2_2))
    ecc64_DcdD_64_64 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_2_2) | ecc64_A4to5_1_1) | ecc64_A6to7_2_2))
    ecc64_DcdD_65_65 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_1_1) | ecc64_A4to5_1_1) | ecc64_A6to7_2_2))
    ecc64_DcdD_66_66 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_1_1) | ecc64_A4to5_1_1) | ecc64_A6to7_2_2))
    ecc64_DcdD_67_67 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_3_3) | ecc64_A4to5_1_1) | ecc64_A6to7_2_2))
    ecc64_DcdD_68_68 <= (~(((ecc64_A0to1_2_2 | ecc64_A2to3_0_0) | ecc64_A4to5_3_3) | ecc64_A6to7_2_2))
    ecc64_DcdD_69_69 <= (~(((ecc64_A0to1_1_1 | ecc64_A2to3_0_0) | ecc64_A4to5_3_3) | ecc64_A6to7_2_2))
    ecc64_DcdD_70_70 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_2_2) | ecc64_A4to5_3_3) | ecc64_A6to7_2_2))
    ecc64_DcdD_71_71 <= (~(((ecc64_A0to1_0_0 | ecc64_A2to3_1_1) | ecc64_A4to5_3_3) | ecc64_A6to7_2_2))
    ecc64_DcdD <= cat(
      ecc64_DcdD_71_71, ecc64_DcdD_70_70, ecc64_DcdD_69_69, ecc64_DcdD_68_68, ecc64_DcdD_67_67,
      ecc64_DcdD_66_66, ecc64_DcdD_65_65, ecc64_DcdD_64_64, ecc64_DcdD_63_63, ecc64_DcdD_62_62,
      ecc64_DcdD_61_61, ecc64_DcdD_60_60, ecc64_DcdD_59_59, ecc64_DcdD_58_58, ecc64_DcdD_57_57,
      ecc64_DcdD_56_56, ecc64_DcdD_55_55, ecc64_DcdD_54_54, ecc64_DcdD_53_53, ecc64_DcdD_52_52,
      ecc64_DcdD_51_51, ecc64_DcdD_50_50, ecc64_DcdD_49_49, ecc64_DcdD_48_48, ecc64_DcdD_47_47,
      ecc64_DcdD_46_46, ecc64_DcdD_45_45, ecc64_DcdD_44_44, ecc64_DcdD_43_43, ecc64_DcdD_42_42,
      ecc64_DcdD_41_41, ecc64_DcdD_40_40, ecc64_DcdD_39_39, ecc64_DcdD_38_38, ecc64_DcdD_37_37,
      ecc64_DcdD_36_36, ecc64_DcdD_35_35, ecc64_DcdD_34_34, ecc64_DcdD_33_33, ecc64_DcdD_32_32,
      ecc64_DcdD_31_31, ecc64_DcdD_30_30, ecc64_DcdD_29_29, ecc64_DcdD_28_28, ecc64_DcdD_27_27,
      ecc64_DcdD_26_26, ecc64_DcdD_25_25, ecc64_DcdD_24_24, ecc64_DcdD_23_23, ecc64_DcdD_22_22,
      ecc64_DcdD_21_21, ecc64_DcdD_20_20, ecc64_DcdD_19_19, ecc64_DcdD_18_18, ecc64_DcdD_17_17,
      ecc64_DcdD_16_16, ecc64_DcdD_15_15, ecc64_DcdD_14_14, ecc64_DcdD_13_13, ecc64_DcdD_12_12,
      ecc64_DcdD_11_11, ecc64_DcdD_10_10, ecc64_DcdD_9_9, ecc64_DcdD_8_8, ecc64_DcdD_7_7,
      ecc64_DcdD_6_6, ecc64_DcdD_5_5, ecc64_DcdD_4_4, ecc64_DcdD_3_3, ecc64_DcdD_2_2, ecc64_DcdD_1_1,
      ecc64_DcdD_0_0
    )
  end
end
