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

# dev/verilog/work/fu_add_glbc.v:33 (fixed configuration)
class FuAddGlbc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_add_glbc"
  end

  input :ex4_g16, width: 7
  input :ex4_t16, width: 7
  input :ex4_inc_all1
  input :ex4_effsub
  input :ex4_effsub_npz
  input :ex4_effadd_npz
  input :f_alg_ex4_frc_sel_p1
  input :f_alg_ex4_sticky
  input :f_pic_ex4_is_nan
  input :f_pic_ex4_is_gt
  input :f_pic_ex4_is_lt
  input :f_pic_ex4_is_eq
  input :f_pic_ex4_cmp_sgnpos
  input :f_pic_ex4_cmp_sgnneg
  output :ex4_g128, width: 6
  output :ex4_g128_b, width: 6
  output :ex4_t128, width: 6
  output :ex4_t128_b, width: 6
  output :ex4_flip_inc_p0
  output :ex4_flip_inc_p1
  output :ex4_inc_sel_p0
  output :ex4_inc_sel_p1
  output :ex4_eac_sel_p0n, width: 7
  output :ex4_eac_sel_p0, width: 7
  output :ex4_eac_sel_p1, width: 7
  output :ex4_sign_carry
  output :ex4_flag_nan_cp1
  output :ex4_flag_gt_cp1
  output :ex4_flag_lt_cp1
  output :ex4_flag_eq_cp1
  output :ex4_flag_nan
  output :ex4_flag_gt
  output :ex4_flag_lt
  output :ex4_flag_eq

  wire :cp0_g32_01_b
  wire :cp0_g32_23_b
  wire :cp0_g32_45_b
  wire :cp0_g32_66_b
  wire :cp0_t32_01_b
  wire :cp0_t32_23_b
  wire :cp0_t32_45_b
  wire :cp0_t32_66_b
  wire :cp0_g64_03
  wire :cp0_g64_46
  wire :cp0_t64_03
  wire :cp0_t64_46
  wire :cp0_g128_06_b
  wire :cp0_t128_06_b
  wire :cp0_all1_b
  wire :cp0_all1_p
  wire :cp0_co_p0
  wire :cp0_co_p1
  wire :cp0_flip_inc_p1_b
  wire :ex4_inc_sel_p0_b
  wire :ex4_sign_carry_b
  wire :ex4_my_gt_b
  wire :ex4_my_lt
  wire :ex4_my_eq_b
  wire :ex4_my_gt
  wire :ex4_my_eq
  wire :ex4_gt_pos_b
  wire :ex4_gt_neg_b
  wire :ex4_lt_pos_b
  wire :ex4_lt_neg_b
  wire :ex4_eq_eq_b
  wire :ex4_is_gt_b
  wire :ex4_is_lt_b
  wire :ex4_is_eq_b
  wire :ex4_sgn_eq
  wire :cp7_g32_00_b
  wire :cp7_g32_12_b
  wire :cp7_g32_34_b
  wire :cp7_g32_56_b
  wire :cp7_t32_00_b
  wire :cp7_t32_12_b
  wire :cp7_t32_34_b
  wire :cp7_g64_02
  wire :cp7_g64_36
  wire :cp7_t64_02
  wire :cp7_g128_06_b
  wire :cp7_all1_b
  wire :cp7_all1_p
  wire :cp7_co_p0
  wire :cp7_sel_p0n_x_b
  wire :cp7_sel_p0n_y_b
  wire :cp7_sel_p0_b
  wire :cp7_sel_p1_b
  wire :cp7_sub_sticky
  wire :cp7_sub_stickyn
  wire :cp7_add_frcp1_b
  wire :cp7_add_frcp0_b
  wire :cp6_g32_00_b
  wire :cp6_g32_12_b
  wire :cp6_g32_34_b
  wire :cp6_g32_56_b
  wire :cp6_t32_00_b
  wire :cp6_t32_12_b
  wire :cp6_t32_34_b
  wire :cp6_g64_02
  wire :cp6_g64_36
  wire :cp6_t64_02
  wire :cp6_g128_06_b
  wire :cp6_all1_b
  wire :cp6_all1_p
  wire :cp6_co_p0
  wire :cp6_sel_p0n_x_b
  wire :cp6_sel_p0n_y_b
  wire :cp6_sel_p0_b
  wire :cp6_sel_p1_b
  wire :cp6_sub_sticky
  wire :cp6_sub_stickyn
  wire :cp6_add_frcp1_b
  wire :cp6_add_frcp0_b
  wire :cp5_g32_00_b
  wire :cp5_g32_12_b
  wire :cp5_g32_34_b
  wire :cp5_g32_56_b
  wire :cp5_t32_00_b
  wire :cp5_t32_12_b
  wire :cp5_t32_34_b
  wire :cp5_t32_56_b
  wire :cp5_g64_02
  wire :cp5_g64_36
  wire :cp5_t64_02
  wire :cp5_g128_06_b
  wire :cp5_all1_b
  wire :cp5_all1_p
  wire :cp5_co_p0
  wire :cp5_sel_p0n_x_b
  wire :cp5_sel_p0n_y_b
  wire :cp5_sel_p0_b
  wire :cp5_sel_p1_b
  wire :cp5_sub_sticky
  wire :cp5_sub_stickyn
  wire :cp5_add_frcp1_b
  wire :cp5_add_frcp0_b
  wire :cp4_g32_01_b
  wire :cp4_g32_23_b
  wire :cp4_g32_45_b
  wire :cp4_g32_66_b
  wire :cp4_t32_01_b
  wire :cp4_t32_23_b
  wire :cp4_t32_45_b
  wire :cp4_t32_66_b
  wire :cp4_g64_03
  wire :cp4_g64_46
  wire :cp4_t64_03
  wire :cp4_t64_46
  wire :cp4_g128_06_b
  wire :cp4_all1_b
  wire :cp4_all1_p
  wire :cp4_co_p0
  wire :cp4_sel_p0n_x_b
  wire :cp4_sel_p0n_y_b
  wire :cp4_sel_p0_b
  wire :cp4_sel_p1_b
  wire :cp4_sub_sticky
  wire :cp4_sub_stickyn
  wire :cp4_add_frcp1_b
  wire :cp4_add_frcp0_b
  wire :cp3_g32_00_b
  wire :cp3_g32_12_b
  wire :cp3_g32_34_b
  wire :cp3_g32_56_b
  wire :cp3_t32_00_b
  wire :cp3_t32_12_b
  wire :cp3_t32_34_b
  wire :cp3_t32_56_b
  wire :cp3_g64_02
  wire :cp3_g64_36
  wire :cp3_t64_02
  wire :cp3_t64_36
  wire :cp3_g128_06_b
  wire :cp3_all1_b
  wire :cp3_all1_p
  wire :cp3_co_p0
  wire :cp3_sel_p0n_x_b
  wire :cp3_sel_p0n_y_b
  wire :cp3_sel_p0_b
  wire :cp3_sel_p1_b
  wire :cp3_sub_sticky
  wire :cp3_sub_stickyn
  wire :cp3_add_frcp1_b
  wire :cp3_add_frcp0_b
  wire :cp2_g32_01_b
  wire :cp2_g32_23_b
  wire :cp2_g32_45_b
  wire :cp2_g32_66_b
  wire :cp2_t32_01_b
  wire :cp2_t32_23_b
  wire :cp2_t32_45_b
  wire :cp2_t32_66_b
  wire :cp2_g64_03
  wire :cp2_g64_46
  wire :cp2_t64_03
  wire :cp2_t64_46
  wire :cp2_g128_06_b
  wire :cp2_all1_b
  wire :cp2_all1_p
  wire :cp2_co_p0
  wire :cp2_sel_p0n_x_b
  wire :cp2_sel_p0n_y_b
  wire :cp2_sel_p0_b
  wire :cp2_sel_p1_b
  wire :cp2_sub_sticky
  wire :cp2_sub_stickyn
  wire :cp2_add_frcp1_b
  wire :cp2_add_frcp0_b
  wire :cp1_g32_01_b
  wire :cp1_g32_23_b
  wire :cp1_g32_45_b
  wire :cp1_g32_66_b
  wire :cp1_t32_01_b
  wire :cp1_t32_23_b
  wire :cp1_t32_45_b
  wire :cp1_t32_66_b
  wire :cp1_g64_03
  wire :cp1_g64_46
  wire :cp1_t64_03
  wire :cp1_t64_46
  wire :cp1_g128_06_b
  wire :cp1_all1_b
  wire :cp1_all1_p
  wire :cp1_co_p0
  wire :cp1_sel_p0n_x_b
  wire :cp1_sel_p0n_y_b
  wire :cp1_sel_p0_b
  wire :cp1_sel_p1_b
  wire :cp1_sub_sticky
  wire :cp1_sub_stickyn
  wire :cp1_add_frcp1_b
  wire :cp1_add_frcp0_b
  wire :cp1_g32_11_b
  wire :cp1_t32_11_b
  wire :cp1_g64_13
  wire :cp1_t64_13
  wire :cp1_g128_16_b
  wire :cp1_t128_16_b
  wire :cp2_g64_23
  wire :cp2_t64_23
  wire :cp2_g128_26_b
  wire :cp2_t128_26_b
  wire :cp3_g128_36_b
  wire :cp3_t128_36_b
  wire :cp4_g128_46_b
  wire :cp4_t128_46_b
  wire :cp5_g64_56
  wire :cp5_t64_56
  wire :cp5_g128_56_b
  wire :cp5_t128_56_b
  wire :cp6_g32_66_b
  wire :cp6_t32_66_b
  wire :cp1_g128_16
  wire :cp1_t128_16
  wire :cp2_g128_26
  wire :cp2_t128_26
  wire :cp3_g128_36
  wire :cp3_t128_36
  wire :cp4_g128_46
  wire :cp4_t128_46
  wire :cp5_g128_56
  wire :cp5_t128_56
  wire :cp6_g128_66
  wire :cp6_t128_66
  wire :ex4_g128_0_0
  wire :ex4_g128_1_1
  wire :ex4_g128_2_2
  wire :ex4_g128_3_3
  wire :ex4_g128_4_4
  wire :ex4_g128_5_5
  wire :ex4_g128_b_0_0
  wire :ex4_g128_b_1_1
  wire :ex4_g128_b_2_2
  wire :ex4_g128_b_3_3
  wire :ex4_g128_b_4_4
  wire :ex4_g128_b_5_5
  wire :ex4_t128_0_0
  wire :ex4_t128_1_1
  wire :ex4_t128_2_2
  wire :ex4_t128_3_3
  wire :ex4_t128_4_4
  wire :ex4_t128_5_5
  wire :ex4_t128_b_0_0
  wire :ex4_t128_b_1_1
  wire :ex4_t128_b_2_2
  wire :ex4_t128_b_3_3
  wire :ex4_t128_b_4_4
  wire :ex4_t128_b_5_5
  wire :ex4_eac_sel_p0n_0_0
  wire :ex4_eac_sel_p0n_1_1
  wire :ex4_eac_sel_p0n_2_2
  wire :ex4_eac_sel_p0n_3_3
  wire :ex4_eac_sel_p0n_4_4
  wire :ex4_eac_sel_p0n_5_5
  wire :ex4_eac_sel_p0n_6_6
  wire :ex4_eac_sel_p0_0_0
  wire :ex4_eac_sel_p0_1_1
  wire :ex4_eac_sel_p0_2_2
  wire :ex4_eac_sel_p0_3_3
  wire :ex4_eac_sel_p0_4_4
  wire :ex4_eac_sel_p0_5_5
  wire :ex4_eac_sel_p0_6_6
  wire :ex4_eac_sel_p1_0_0
  wire :ex4_eac_sel_p1_1_1
  wire :ex4_eac_sel_p1_2_2
  wire :ex4_eac_sel_p1_3_3
  wire :ex4_eac_sel_p1_4_4
  wire :ex4_eac_sel_p1_5_5
  wire :ex4_eac_sel_p1_6_6

  behavior do
    cp0_g32_01_b <= (~(ex4_g16[6] | (ex4_t16[6] & ex4_g16[5])))
    cp0_g32_23_b <= (~(ex4_g16[4] | (ex4_t16[4] & ex4_g16[3])))
    cp0_g32_45_b <= (~(ex4_g16[2] | (ex4_t16[2] & ex4_g16[1])))
    cp0_g32_66_b <= (~ex4_g16[0])
    cp0_t32_01_b <= (~(ex4_t16[6] & ex4_t16[5]))
    cp0_t32_23_b <= (~(ex4_t16[4] & ex4_t16[3]))
    cp0_t32_45_b <= (~(ex4_t16[2] & ex4_t16[1]))
    cp0_t32_66_b <= (~ex4_t16[0])
    cp0_g64_03 <= (~(cp0_g32_01_b & (cp0_t32_01_b | cp0_g32_23_b)))
    cp0_g64_46 <= (~(cp0_g32_45_b & (cp0_t32_45_b | cp0_g32_66_b)))
    cp0_t64_03 <= (~(cp0_t32_01_b | cp0_t32_23_b))
    cp0_t64_46 <= (~(cp0_g32_45_b & (cp0_t32_45_b | cp0_t32_66_b)))
    cp0_g128_06_b <= (~(cp0_g64_03 | (cp0_t64_03 & cp0_g64_46)))
    cp0_t128_06_b <= (~(cp0_g64_03 | (cp0_t64_03 & cp0_t64_46)))
    cp0_all1_b <= (~ex4_inc_all1)
    cp0_all1_p <= (~cp0_all1_b)
    cp0_co_p0 <= (~cp0_g128_06_b)
    cp0_co_p1 <= (~cp0_t128_06_b)
    ex4_flip_inc_p0 <= ex4_effsub
    cp0_flip_inc_p1_b <= (~(ex4_effsub & cp0_all1_b))
    ex4_flip_inc_p1 <= (~cp0_flip_inc_p1_b)
    ex4_inc_sel_p1 <= (~cp0_g128_06_b)
    ex4_inc_sel_p0_b <= (~cp0_g128_06_b)
    ex4_inc_sel_p0 <= (~ex4_inc_sel_p0_b)
    ex4_sign_carry_b <= (~((ex4_effsub & cp0_all1_p) & cp0_co_p0))
    ex4_sign_carry <= (~ex4_sign_carry_b)
    ex4_my_gt_b <= (~(cp0_co_p0 & cp0_all1_p))
    ex4_my_lt <= (~(cp0_co_p1 & cp0_all1_p))
    ex4_my_eq_b <= (~((cp0_co_p1 & cp0_all1_p) & cp0_g128_06_b))
    ex4_my_gt <= (~ex4_my_gt_b)
    ex4_my_eq <= (~ex4_my_eq_b)
    ex4_gt_pos_b <= (~(ex4_my_gt & f_pic_ex4_cmp_sgnpos))
    ex4_gt_neg_b <= (~(ex4_my_lt & f_pic_ex4_cmp_sgnneg))
    ex4_lt_pos_b <= (~(ex4_my_lt & f_pic_ex4_cmp_sgnpos))
    ex4_lt_neg_b <= (~(ex4_my_gt & f_pic_ex4_cmp_sgnneg))
    ex4_eq_eq_b <= (~(ex4_my_eq & ex4_sgn_eq))
    ex4_flag_gt <= (~((ex4_gt_pos_b & ex4_gt_neg_b) & ex4_is_gt_b))
    ex4_flag_gt_cp1 <= (~((ex4_gt_pos_b & ex4_gt_neg_b) & ex4_is_gt_b))
    ex4_flag_lt <= (~((ex4_lt_pos_b & ex4_lt_neg_b) & ex4_is_lt_b))
    ex4_flag_lt_cp1 <= (~((ex4_lt_pos_b & ex4_lt_neg_b) & ex4_is_lt_b))
    ex4_flag_eq <= (~(ex4_eq_eq_b & ex4_is_eq_b))
    ex4_flag_eq_cp1 <= (~(ex4_eq_eq_b & ex4_is_eq_b))
    ex4_flag_nan <= f_pic_ex4_is_nan
    ex4_flag_nan_cp1 <= f_pic_ex4_is_nan
    ex4_is_gt_b <= (~f_pic_ex4_is_gt)
    ex4_is_lt_b <= (~f_pic_ex4_is_lt)
    ex4_is_eq_b <= (~f_pic_ex4_is_eq)
    ex4_sgn_eq <= (f_pic_ex4_cmp_sgnpos | f_pic_ex4_cmp_sgnneg)
    cp1_g32_11_b <= (~ex4_g16[5])
    cp1_g32_01_b <= (~(ex4_g16[6] | (ex4_t16[6] & ex4_g16[5])))
    cp1_g32_23_b <= (~(ex4_g16[4] | (ex4_t16[4] & ex4_g16[3])))
    cp1_g32_45_b <= (~(ex4_g16[2] | (ex4_t16[2] & ex4_g16[1])))
    cp1_g32_66_b <= (~ex4_g16[0])
    cp1_t32_11_b <= (~ex4_t16[5])
    cp1_t32_01_b <= (~(ex4_t16[6] & ex4_t16[5]))
    cp1_t32_23_b <= (~(ex4_t16[4] & ex4_t16[3]))
    cp1_t32_45_b <= (~(ex4_t16[2] & ex4_t16[1]))
    cp1_t32_66_b <= (~ex4_t16[0])
    cp1_g64_03 <= (~(cp1_g32_01_b & (cp1_t32_01_b | cp1_g32_23_b)))
    cp1_g64_13 <= (~(cp1_g32_11_b & (cp1_t32_11_b | cp1_g32_23_b)))
    cp1_g64_46 <= (~(cp1_g32_45_b & (cp1_t32_45_b | cp1_g32_66_b)))
    cp1_t64_03 <= (~(cp1_t32_01_b | cp1_t32_23_b))
    cp1_t64_13 <= (~(cp1_t32_11_b | cp1_t32_23_b))
    cp1_t64_46 <= (~(cp1_g32_45_b & (cp1_t32_45_b | cp1_t32_66_b)))
    cp1_g128_06_b <= (~(cp1_g64_03 | (cp1_t64_03 & cp1_g64_46)))
    cp1_g128_16_b <= (~(cp1_g64_13 | (cp1_t64_13 & cp1_g64_46)))
    cp1_t128_16_b <= (~(cp1_g64_13 | (cp1_t64_13 & cp1_t64_46)))
    cp1_g128_16 <= (~cp1_g128_16_b)
    cp1_t128_16 <= (~cp1_t128_16_b)
    cp1_all1_b <= (~ex4_inc_all1)
    cp1_all1_p <= (~cp1_all1_b)
    cp1_co_p0 <= (~cp1_g128_06_b)
    cp1_sel_p0n_x_b <= (~(cp1_all1_b & ex4_effsub_npz))
    cp1_sel_p0n_y_b <= (~(cp1_g128_06_b & ex4_effsub_npz))
    cp1_sel_p0_b <= (~((cp1_co_p0 & cp1_all1_p) & cp1_sub_sticky))
    cp1_sel_p1_b <= (~((cp1_co_p0 & cp1_all1_p) & cp1_sub_stickyn))
    cp1_sub_sticky <= (ex4_effsub_npz & f_alg_ex4_sticky)
    cp1_sub_stickyn <= (ex4_effsub_npz & (~f_alg_ex4_sticky))
    cp1_add_frcp1_b <= (~(ex4_effadd_npz & f_alg_ex4_frc_sel_p1))
    cp1_add_frcp0_b <= (~(ex4_effadd_npz & (~f_alg_ex4_frc_sel_p1)))
    cp2_g32_01_b <= (~(ex4_g16[6] | (ex4_t16[6] & ex4_g16[5])))
    cp2_g32_23_b <= (~(ex4_g16[4] | (ex4_t16[4] & ex4_g16[3])))
    cp2_g32_45_b <= (~(ex4_g16[2] | (ex4_t16[2] & ex4_g16[1])))
    cp2_g32_66_b <= (~ex4_g16[0])
    cp2_t32_01_b <= (~(ex4_t16[6] & ex4_t16[5]))
    cp2_t32_23_b <= (~(ex4_t16[4] & ex4_t16[3]))
    cp2_t32_45_b <= (~(ex4_t16[2] & ex4_t16[1]))
    cp2_t32_66_b <= (~ex4_t16[0])
    cp2_g64_23 <= (~cp2_g32_23_b)
    cp2_g64_03 <= (~(cp2_g32_01_b & (cp2_t32_01_b | cp2_g32_23_b)))
    cp2_g64_46 <= (~(cp2_g32_45_b & (cp2_t32_45_b | cp2_g32_66_b)))
    cp2_t64_23 <= (~cp2_t32_23_b)
    cp2_t64_03 <= (~(cp2_t32_01_b | cp2_t32_23_b))
    cp2_t64_46 <= (~(cp2_g32_45_b & (cp2_t32_45_b | cp2_t32_66_b)))
    cp2_g128_06_b <= (~(cp2_g64_03 | (cp2_t64_03 & cp2_g64_46)))
    cp2_g128_26_b <= (~(cp2_g64_23 | (cp2_t64_23 & cp2_g64_46)))
    cp2_t128_26_b <= (~(cp2_g64_23 | (cp2_t64_23 & cp2_t64_46)))
    cp2_g128_26 <= (~cp2_g128_26_b)
    cp2_t128_26 <= (~cp2_t128_26_b)
    cp2_all1_b <= (~ex4_inc_all1)
    cp2_all1_p <= (~cp2_all1_b)
    cp2_co_p0 <= (~cp2_g128_06_b)
    cp2_sel_p0n_x_b <= (~(cp2_all1_b & ex4_effsub_npz))
    cp2_sel_p0n_y_b <= (~(cp2_g128_06_b & ex4_effsub_npz))
    cp2_sel_p0_b <= (~((cp2_co_p0 & cp2_all1_p) & cp2_sub_sticky))
    cp2_sel_p1_b <= (~((cp2_co_p0 & cp2_all1_p) & cp2_sub_stickyn))
    cp2_sub_sticky <= (ex4_effsub_npz & f_alg_ex4_sticky)
    cp2_sub_stickyn <= (ex4_effsub_npz & (~f_alg_ex4_sticky))
    cp2_add_frcp1_b <= (~(ex4_effadd_npz & f_alg_ex4_frc_sel_p1))
    cp2_add_frcp0_b <= (~(ex4_effadd_npz & (~f_alg_ex4_frc_sel_p1)))
    cp3_g32_00_b <= (~ex4_g16[6])
    cp3_g32_12_b <= (~(ex4_g16[5] | (ex4_t16[5] & ex4_g16[4])))
    cp3_g32_34_b <= (~(ex4_g16[3] | (ex4_t16[3] & ex4_g16[2])))
    cp3_g32_56_b <= (~(ex4_g16[1] | (ex4_t16[1] & ex4_g16[0])))
    cp3_t32_00_b <= (~ex4_t16[6])
    cp3_t32_12_b <= (~(ex4_t16[5] & ex4_t16[4]))
    cp3_t32_34_b <= (~(ex4_t16[3] & ex4_t16[2]))
    cp3_t32_56_b <= (~(ex4_g16[1] | (ex4_t16[1] & ex4_t16[0])))
    cp3_g64_02 <= (~(cp3_g32_00_b & (cp3_t32_00_b | cp3_g32_12_b)))
    cp3_g64_36 <= (~(cp3_g32_34_b & (cp3_t32_34_b | cp3_g32_56_b)))
    cp3_t64_02 <= (~(cp3_t32_00_b | cp3_t32_12_b))
    cp3_t64_36 <= (~(cp3_g32_34_b & (cp3_t32_34_b | cp3_t32_56_b)))
    cp3_g128_06_b <= (~(cp3_g64_02 | (cp3_t64_02 & cp3_g64_36)))
    cp3_g128_36_b <= (~cp3_g64_36)
    cp3_t128_36_b <= (~cp3_t64_36)
    cp3_g128_36 <= (~cp3_g128_36_b)
    cp3_t128_36 <= (~cp3_t128_36_b)
    cp3_all1_b <= (~ex4_inc_all1)
    cp3_all1_p <= (~cp3_all1_b)
    cp3_co_p0 <= (~cp3_g128_06_b)
    cp3_sel_p0n_x_b <= (~(cp3_all1_b & ex4_effsub_npz))
    cp3_sel_p0n_y_b <= (~(cp3_g128_06_b & ex4_effsub_npz))
    cp3_sel_p0_b <= (~((cp3_co_p0 & cp3_all1_p) & cp3_sub_sticky))
    cp3_sel_p1_b <= (~((cp3_co_p0 & cp3_all1_p) & cp3_sub_stickyn))
    cp3_sub_sticky <= (ex4_effsub_npz & f_alg_ex4_sticky)
    cp3_sub_stickyn <= (ex4_effsub_npz & (~f_alg_ex4_sticky))
    cp3_add_frcp1_b <= (~(ex4_effadd_npz & f_alg_ex4_frc_sel_p1))
    cp3_add_frcp0_b <= (~(ex4_effadd_npz & (~f_alg_ex4_frc_sel_p1)))
    cp4_g32_01_b <= (~(ex4_g16[6] | (ex4_t16[6] & ex4_g16[5])))
    cp4_g32_23_b <= (~(ex4_g16[4] | (ex4_t16[4] & ex4_g16[3])))
    cp4_g32_45_b <= (~(ex4_g16[2] | (ex4_t16[2] & ex4_g16[1])))
    cp4_g32_66_b <= (~ex4_g16[0])
    cp4_t32_01_b <= (~(ex4_t16[6] & ex4_t16[5]))
    cp4_t32_23_b <= (~(ex4_t16[4] & ex4_t16[3]))
    cp4_t32_45_b <= (~(ex4_t16[2] & ex4_t16[1]))
    cp4_t32_66_b <= (~ex4_t16[0])
    cp4_g64_03 <= (~(cp4_g32_01_b & (cp4_t32_01_b | cp4_g32_23_b)))
    cp4_g64_46 <= (~(cp4_g32_45_b & (cp4_t32_45_b | cp4_g32_66_b)))
    cp4_t64_03 <= (~(cp4_t32_01_b | cp4_t32_23_b))
    cp4_t64_46 <= (~(cp4_g32_45_b & (cp4_t32_45_b | cp4_t32_66_b)))
    cp4_g128_06_b <= (~(cp4_g64_03 | (cp4_t64_03 & cp4_g64_46)))
    cp4_g128_46_b <= (~cp4_g64_46)
    cp4_t128_46_b <= (~cp4_t64_46)
    cp4_g128_46 <= (~cp4_g128_46_b)
    cp4_t128_46 <= (~cp4_t128_46_b)
    cp4_all1_b <= (~ex4_inc_all1)
    cp4_all1_p <= (~cp4_all1_b)
    cp4_co_p0 <= (~cp4_g128_06_b)
    cp4_sel_p0n_x_b <= (~(cp4_all1_b & ex4_effsub_npz))
    cp4_sel_p0n_y_b <= (~(cp4_g128_06_b & ex4_effsub_npz))
    cp4_sel_p0_b <= (~((cp4_co_p0 & cp4_all1_p) & cp4_sub_sticky))
    cp4_sel_p1_b <= (~((cp4_co_p0 & cp4_all1_p) & cp4_sub_stickyn))
    cp4_sub_sticky <= (ex4_effsub_npz & f_alg_ex4_sticky)
    cp4_sub_stickyn <= (ex4_effsub_npz & (~f_alg_ex4_sticky))
    cp4_add_frcp1_b <= (~(ex4_effadd_npz & f_alg_ex4_frc_sel_p1))
    cp4_add_frcp0_b <= (~(ex4_effadd_npz & (~f_alg_ex4_frc_sel_p1)))
    cp5_g32_00_b <= (~ex4_g16[6])
    cp5_g32_12_b <= (~(ex4_g16[5] | (ex4_t16[5] & ex4_g16[4])))
    cp5_g32_34_b <= (~(ex4_g16[3] | (ex4_t16[3] & ex4_g16[2])))
    cp5_g32_56_b <= (~(ex4_g16[1] | (ex4_t16[1] & ex4_g16[0])))
    cp5_t32_00_b <= (~ex4_t16[6])
    cp5_t32_12_b <= (~(ex4_t16[5] & ex4_t16[4]))
    cp5_t32_34_b <= (~(ex4_t16[3] & ex4_t16[2]))
    cp5_t32_56_b <= (~(ex4_g16[1] | (ex4_t16[1] & ex4_t16[0])))
    cp5_g64_02 <= (~(cp5_g32_00_b & (cp5_t32_00_b | cp5_g32_12_b)))
    cp5_g64_36 <= (~(cp5_g32_34_b & (cp5_t32_34_b | cp5_g32_56_b)))
    cp5_g64_56 <= (~cp5_g32_56_b)
    cp5_t64_02 <= (~(cp5_t32_00_b | cp5_t32_12_b))
    cp5_t64_56 <= (~cp5_t32_56_b)
    cp5_g128_06_b <= (~(cp5_g64_02 | (cp5_t64_02 & cp5_g64_36)))
    cp5_g128_56_b <= (~cp5_g64_56)
    cp5_t128_56_b <= (~cp5_t64_56)
    cp5_g128_56 <= (~cp5_g128_56_b)
    cp5_t128_56 <= (~cp5_t128_56_b)
    cp5_all1_b <= (~ex4_inc_all1)
    cp5_all1_p <= (~cp5_all1_b)
    cp5_co_p0 <= (~cp5_g128_06_b)
    cp5_sel_p0n_x_b <= (~(cp5_all1_b & ex4_effsub_npz))
    cp5_sel_p0n_y_b <= (~(cp5_g128_06_b & ex4_effsub_npz))
    cp5_sel_p0_b <= (~((cp5_co_p0 & cp5_all1_p) & cp5_sub_sticky))
    cp5_sel_p1_b <= (~((cp5_co_p0 & cp5_all1_p) & cp5_sub_stickyn))
    cp5_sub_sticky <= (ex4_effsub_npz & f_alg_ex4_sticky)
    cp5_sub_stickyn <= (ex4_effsub_npz & (~f_alg_ex4_sticky))
    cp5_add_frcp1_b <= (~(ex4_effadd_npz & f_alg_ex4_frc_sel_p1))
    cp5_add_frcp0_b <= (~(ex4_effadd_npz & (~f_alg_ex4_frc_sel_p1)))
    cp6_g32_00_b <= (~ex4_g16[6])
    cp6_g32_12_b <= (~(ex4_g16[5] | (ex4_t16[5] & ex4_g16[4])))
    cp6_g32_34_b <= (~(ex4_g16[3] | (ex4_t16[3] & ex4_g16[2])))
    cp6_g32_56_b <= (~(ex4_g16[1] | (ex4_t16[1] & ex4_g16[0])))
    cp6_g32_66_b <= (~ex4_g16[0])
    cp6_t32_00_b <= (~ex4_t16[6])
    cp6_t32_12_b <= (~(ex4_t16[5] & ex4_t16[4]))
    cp6_t32_34_b <= (~(ex4_t16[3] & ex4_t16[2]))
    cp6_t32_66_b <= (~ex4_t16[0])
    cp6_g64_02 <= (~(cp6_g32_00_b & (cp6_t32_00_b | cp6_g32_12_b)))
    cp6_g64_36 <= (~(cp6_g32_34_b & (cp6_t32_34_b | cp6_g32_56_b)))
    cp6_t64_02 <= (~(cp6_t32_00_b | cp6_t32_12_b))
    cp6_g128_06_b <= (~(cp6_g64_02 | (cp6_t64_02 & cp6_g64_36)))
    cp6_g128_66 <= (~cp6_g32_66_b)
    cp6_t128_66 <= (~cp6_t32_66_b)
    cp6_all1_b <= (~ex4_inc_all1)
    cp6_all1_p <= (~cp6_all1_b)
    cp6_co_p0 <= (~cp6_g128_06_b)
    cp6_sel_p0n_x_b <= (~(cp6_all1_b & ex4_effsub_npz))
    cp6_sel_p0n_y_b <= (~(cp6_g128_06_b & ex4_effsub_npz))
    cp6_sel_p0_b <= (~((cp6_co_p0 & cp6_all1_p) & cp6_sub_sticky))
    cp6_sel_p1_b <= (~((cp6_co_p0 & cp6_all1_p) & cp6_sub_stickyn))
    cp6_sub_sticky <= (ex4_effsub_npz & f_alg_ex4_sticky)
    cp6_sub_stickyn <= (ex4_effsub_npz & (~f_alg_ex4_sticky))
    cp6_add_frcp1_b <= (~(ex4_effadd_npz & f_alg_ex4_frc_sel_p1))
    cp6_add_frcp0_b <= (~(ex4_effadd_npz & (~f_alg_ex4_frc_sel_p1)))
    cp7_g32_00_b <= (~ex4_g16[6])
    cp7_g32_12_b <= (~(ex4_g16[5] | (ex4_t16[5] & ex4_g16[4])))
    cp7_g32_34_b <= (~(ex4_g16[3] | (ex4_t16[3] & ex4_g16[2])))
    cp7_g32_56_b <= (~(ex4_g16[1] | (ex4_t16[1] & ex4_g16[0])))
    cp7_t32_00_b <= (~ex4_t16[6])
    cp7_t32_12_b <= (~(ex4_t16[5] & ex4_t16[4]))
    cp7_t32_34_b <= (~(ex4_t16[3] & ex4_t16[2]))
    cp7_g64_02 <= (~(cp7_g32_00_b & (cp7_t32_00_b | cp7_g32_12_b)))
    cp7_g64_36 <= (~(cp7_g32_34_b & (cp7_t32_34_b | cp7_g32_56_b)))
    cp7_t64_02 <= (~(cp7_t32_00_b | cp7_t32_12_b))
    cp7_g128_06_b <= (~(cp7_g64_02 | (cp7_t64_02 & cp7_g64_36)))
    cp7_all1_b <= (~ex4_inc_all1)
    cp7_all1_p <= (~cp7_all1_b)
    cp7_co_p0 <= (~cp7_g128_06_b)
    cp7_sel_p0n_x_b <= (~(cp7_all1_b & ex4_effsub_npz))
    cp7_sel_p0n_y_b <= (~(cp7_g128_06_b & ex4_effsub_npz))
    cp7_sel_p0_b <= (~((cp7_co_p0 & cp7_all1_p) & cp7_sub_sticky))
    cp7_sel_p1_b <= (~((cp7_co_p0 & cp7_all1_p) & cp7_sub_stickyn))
    cp7_sub_sticky <= (ex4_effsub_npz & f_alg_ex4_sticky)
    cp7_sub_stickyn <= (ex4_effsub_npz & (~f_alg_ex4_sticky))
    cp7_add_frcp1_b <= (~(ex4_effadd_npz & f_alg_ex4_frc_sel_p1))
    cp7_add_frcp0_b <= (~(ex4_effadd_npz & (~f_alg_ex4_frc_sel_p1)))
    ex4_g128_0_0 <= (~cp6_g32_66_b)
    ex4_g128_1_1 <= (~cp5_g128_56_b)
    ex4_g128_2_2 <= (~cp4_g128_46_b)
    ex4_g128_3_3 <= (~cp3_g128_36_b)
    ex4_g128_4_4 <= (~cp2_g128_26_b)
    ex4_g128_5_5 <= (~cp1_g128_16_b)
    ex4_g128 <= cat(ex4_g128_5_5, ex4_g128_4_4, ex4_g128_3_3, ex4_g128_2_2, ex4_g128_1_1, ex4_g128_0_0)
    ex4_g128_b_0_0 <= (~cp6_g128_66)
    ex4_g128_b_1_1 <= (~cp5_g128_56)
    ex4_g128_b_2_2 <= (~cp4_g128_46)
    ex4_g128_b_3_3 <= (~cp3_g128_36)
    ex4_g128_b_4_4 <= (~cp2_g128_26)
    ex4_g128_b_5_5 <= (~cp1_g128_16)
    ex4_g128_b <= cat(
      ex4_g128_b_5_5, ex4_g128_b_4_4, ex4_g128_b_3_3, ex4_g128_b_2_2, ex4_g128_b_1_1, ex4_g128_b_0_0
    )
    ex4_t128_0_0 <= (~cp6_t32_66_b)
    ex4_t128_1_1 <= (~cp5_t128_56_b)
    ex4_t128_2_2 <= (~cp4_t128_46_b)
    ex4_t128_3_3 <= (~cp3_t128_36_b)
    ex4_t128_4_4 <= (~cp2_t128_26_b)
    ex4_t128_5_5 <= (~cp1_t128_16_b)
    ex4_t128 <= cat(ex4_t128_5_5, ex4_t128_4_4, ex4_t128_3_3, ex4_t128_2_2, ex4_t128_1_1, ex4_t128_0_0)
    ex4_t128_b_0_0 <= (~cp6_t128_66)
    ex4_t128_b_1_1 <= (~cp5_t128_56)
    ex4_t128_b_2_2 <= (~cp4_t128_46)
    ex4_t128_b_3_3 <= (~cp3_t128_36)
    ex4_t128_b_4_4 <= (~cp2_t128_26)
    ex4_t128_b_5_5 <= (~cp1_t128_16)
    ex4_t128_b <= cat(
      ex4_t128_b_5_5, ex4_t128_b_4_4, ex4_t128_b_3_3, ex4_t128_b_2_2, ex4_t128_b_1_1, ex4_t128_b_0_0
    )
    ex4_eac_sel_p0n_0_0 <= (~(cp7_sel_p0n_x_b & cp7_sel_p0n_y_b))
    ex4_eac_sel_p0n_1_1 <= (~(cp6_sel_p0n_x_b & cp6_sel_p0n_y_b))
    ex4_eac_sel_p0n_2_2 <= (~(cp5_sel_p0n_x_b & cp5_sel_p0n_y_b))
    ex4_eac_sel_p0n_3_3 <= (~(cp4_sel_p0n_x_b & cp4_sel_p0n_y_b))
    ex4_eac_sel_p0n_4_4 <= (~(cp3_sel_p0n_x_b & cp3_sel_p0n_y_b))
    ex4_eac_sel_p0n_5_5 <= (~(cp2_sel_p0n_x_b & cp2_sel_p0n_y_b))
    ex4_eac_sel_p0n_6_6 <= (~(cp1_sel_p0n_x_b & cp1_sel_p0n_y_b))
    ex4_eac_sel_p0n <= cat(
      ex4_eac_sel_p0n_6_6, ex4_eac_sel_p0n_5_5, ex4_eac_sel_p0n_4_4, ex4_eac_sel_p0n_3_3,
      ex4_eac_sel_p0n_2_2, ex4_eac_sel_p0n_1_1, ex4_eac_sel_p0n_0_0
    )
    ex4_eac_sel_p0_0_0 <= (~(cp7_sel_p0_b & cp7_add_frcp0_b))
    ex4_eac_sel_p0_1_1 <= (~(cp6_sel_p0_b & cp6_add_frcp0_b))
    ex4_eac_sel_p0_2_2 <= (~(cp5_sel_p0_b & cp5_add_frcp0_b))
    ex4_eac_sel_p0_3_3 <= (~(cp4_sel_p0_b & cp4_add_frcp0_b))
    ex4_eac_sel_p0_4_4 <= (~(cp3_sel_p0_b & cp3_add_frcp0_b))
    ex4_eac_sel_p0_5_5 <= (~(cp2_sel_p0_b & cp2_add_frcp0_b))
    ex4_eac_sel_p0_6_6 <= (~(cp1_sel_p0_b & cp1_add_frcp0_b))
    ex4_eac_sel_p0 <= cat(
      ex4_eac_sel_p0_6_6, ex4_eac_sel_p0_5_5, ex4_eac_sel_p0_4_4, ex4_eac_sel_p0_3_3,
      ex4_eac_sel_p0_2_2, ex4_eac_sel_p0_1_1, ex4_eac_sel_p0_0_0
    )
    ex4_eac_sel_p1_0_0 <= (~(cp7_sel_p1_b & cp7_add_frcp1_b))
    ex4_eac_sel_p1_1_1 <= (~(cp6_sel_p1_b & cp6_add_frcp1_b))
    ex4_eac_sel_p1_2_2 <= (~(cp5_sel_p1_b & cp5_add_frcp1_b))
    ex4_eac_sel_p1_3_3 <= (~(cp4_sel_p1_b & cp4_add_frcp1_b))
    ex4_eac_sel_p1_4_4 <= (~(cp3_sel_p1_b & cp3_add_frcp1_b))
    ex4_eac_sel_p1_5_5 <= (~(cp2_sel_p1_b & cp2_add_frcp1_b))
    ex4_eac_sel_p1_6_6 <= (~(cp1_sel_p1_b & cp1_add_frcp1_b))
    ex4_eac_sel_p1 <= cat(
      ex4_eac_sel_p1_6_6, ex4_eac_sel_p1_5_5, ex4_eac_sel_p1_4_4, ex4_eac_sel_p1_3_3,
      ex4_eac_sel_p1_2_2, ex4_eac_sel_p1_1_1, ex4_eac_sel_p1_0_0
    )
  end
end
