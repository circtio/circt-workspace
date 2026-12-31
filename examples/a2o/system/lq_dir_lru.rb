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
# //
# //  Description:  XU LSU L1 Data Directory LRU Register Array
# //
# //*****************************************************************************

# dev/verilog/work/lq_dir_lru.v:38 (fixed configuration)
class LqDirLru < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_dir_lru"
  end

  input :dcc_dir_ex2_stg_act
  input :dcc_dir_ex3_stg_act
  input :dcc_dir_ex4_stg_act
  input :dcc_dir_ex5_stg_act
  input :dcc_dir_stq1_stg_act
  input :dcc_dir_stq2_stg_act
  input :dcc_dir_stq3_stg_act
  input :lsq_ctl_stq1_val
  input :lsq_ctl_stq2_blk_req
  input :lsq_ctl_stq1_ci
  input :lsq_ctl_stq1_addr, width: 6
  input :lsq_ctl_rel1_clr_val
  input :lsq_ctl_rel1_set_val
  input :lsq_ctl_rel1_data_val
  input :lsq_ctl_rel2_blk_req
  input :lsq_ctl_rel1_lock_set
  input :lsq_ctl_rel1_classid, width: 2
  input :lsq_ctl_rel1_tag, width: 4
  input :lsq_ctl_rel3_clr_relq
  input :stq1_lru_upd
  input :stq3_way_hit_a
  input :stq3_way_hit_b
  input :stq3_way_hit_c
  input :stq3_way_hit_d
  input :stq3_way_hit_e
  input :stq3_way_hit_f
  input :stq3_way_hit_g
  input :stq3_way_hit_h
  input :stq3_hit
  input :rel_way_val_a
  input :rel_way_val_b
  input :rel_way_val_c
  input :rel_way_val_d
  input :rel_way_val_e
  input :rel_way_val_f
  input :rel_way_val_g
  input :rel_way_val_h
  input :rel_way_lock_a
  input :rel_way_lock_b
  input :rel_way_lock_c
  input :rel_way_lock_d
  input :rel_way_lock_e
  input :rel_way_lock_f
  input :rel_way_lock_g
  input :rel_way_lock_h
  input :ex2_eff_addr, width: 6
  input :dcc_dir_ex3_cache_acc
  input :dcc_dir_ex3_lru_upd
  input :derat_dir_ex4_wimge_i
  input :ex4_way_hit_a
  input :ex4_way_hit_b
  input :ex4_way_hit_c
  input :ex4_way_hit_d
  input :ex4_way_hit_e
  input :ex4_way_hit_f
  input :ex4_way_hit_g
  input :ex4_way_hit_h
  input :ex4_hit
  input :dcc_dir_spr_xucr2_rmt, width: 32
  input :spr_xucr0_dcdis
  input :xu_lq_spr_xucr0_wlk
  input :spr_xucr0_cls
  input :fgen_ex3_stg_flush
  input :fgen_ex4_stg_flush
  input :fgen_ex5_stg_flush
  output :rel_way_wen_a
  output :rel_way_wen_b
  output :rel_way_wen_c
  output :rel_way_wen_d
  output :rel_way_wen_e
  output :rel_way_wen_f
  output :rel_way_wen_g
  output :rel_way_wen_h
  output :rel_way_upd_a
  output :rel_way_upd_b
  output :rel_way_upd_c
  output :rel_way_upd_d
  output :rel_way_upd_e
  output :rel_way_upd_f
  output :rel_way_upd_g
  output :rel_way_upd_h
  output :rel_way_clr_a
  output :rel_way_clr_b
  output :rel_way_clr_c
  output :rel_way_clr_d
  output :rel_way_clr_e
  output :rel_way_clr_f
  output :rel_way_clr_g
  output :rel_way_clr_h
  output :rel3_dir_wr_val
  output :rel3_dir_wr_addr, width: 6
  output :dir_dcc_rel3_dcarr_upd
  output :stq4_dcarr_way_en, width: 8
  output :dir_dcc_ex5_dir_lru, width: 7
  output :lq_xu_spr_xucr0_clo
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :func_nsl_thold_0_b
  input :func_nsl_force
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in
  output :scan_out

  wire :congr_cl_lru_d, width: 448
  wire :congr_cl_lru_q, width: 448
  wire :congr_cl_lru_wen, width: 64
  wire :lq_op_cl_lru_wen, width: 64
  wire :rel_cl_lru_wen, width: 64
  wire :rel_ldst_cl_lru, width: 448
  wire :ex2_congr_cl, width: 6
  wire :ex3_congr_cl_d, width: 6
  wire :ex3_congr_cl_q, width: 6
  wire :ex4_congr_cl_d, width: 6
  wire :ex4_congr_cl_q, width: 6
  wire :ex4_congr_cl_1hot, width: 64
  wire :ex5_congr_cl_d, width: 6
  wire :ex5_congr_cl_q, width: 6
  wire :ex6_congr_cl_d, width: 6
  wire :ex6_congr_cl_q, width: 6
  wire :stq1_congr_cl, width: 6
  wire :stq2_congr_cl_d, width: 6
  wire :stq2_congr_cl_q, width: 6
  wire :stq2_congr_cl_1hot, width: 64
  wire :stq3_congr_cl_d, width: 6
  wire :stq3_congr_cl_q, width: 6
  wire :stq4_congr_cl_d, width: 6
  wire :stq4_congr_cl_q, width: 6
  wire :rel2_clr_stg_val_d
  wire :rel2_clr_stg_val_q
  wire :rel3_clr_stg_val_d
  wire :rel3_clr_stg_val_q
  wire :rel2_data_stg_val_d
  wire :rel2_data_stg_val_q
  wire :rel3_data_stg_val_d
  wire :rel3_data_stg_val_q
  wire :stq3_val_wen
  wire :stq4_val_wen_d
  wire :stq4_val_wen_q
  wire :lq_congr_cl_lru_d, width: 7
  wire :lq_congr_cl_lru_q, width: 7
  wire :rel_wayA_clr
  wire :rel_wayB_clr
  wire :rel_wayC_clr
  wire :rel_wayD_clr
  wire :rel_wayE_clr
  wire :rel_wayF_clr
  wire :rel_wayG_clr
  wire :rel_wayH_clr
  wire :stq_wayA_hit
  wire :stq_wayB_hit
  wire :stq_wayC_hit
  wire :stq_wayD_hit
  wire :stq_wayE_hit
  wire :stq_wayF_hit
  wire :stq_wayG_hit
  wire :stq_wayH_hit
  wire :rel_clr_vec, width: 8
  wire :rel_hit_vec, width: 8
  wire :hit_wayA_upd, width: 7
  wire :hit_wayB_upd, width: 7
  wire :hit_wayC_upd, width: 7
  wire :hit_wayD_upd, width: 7
  wire :hit_wayE_upd, width: 7
  wire :hit_wayF_upd, width: 7
  wire :hit_wayG_upd, width: 7
  wire :hit_wayh_upd, width: 7
  wire :rel_hit_wayA_upd, width: 7
  wire :rel_hit_wayB_upd, width: 7
  wire :rel_hit_wayC_upd, width: 7
  wire :rel_hit_wayD_upd, width: 7
  wire :rel_hit_wayE_upd, width: 7
  wire :rel_hit_wayF_upd, width: 7
  wire :rel_hit_wayG_upd, width: 7
  wire :rel_hit_wayh_upd, width: 7
  wire :ex5_lru_upd, width: 7
  wire :stq3_lru_upd, width: 7
  wire :stq4_lru_upd_d, width: 7
  wire :stq4_lru_upd_q, width: 7
  wire :ex6_lru_upd_d, width: 7
  wire :ex6_lru_upd_q, width: 7
  wire :ex4_c_acc_d
  wire :ex4_c_acc_q
  wire :ex5_c_acc_d
  wire :ex5_c_acc_q
  wire :ex6_c_acc_d
  wire :ex6_c_acc_q
  wire :lq_op_lru, width: 7
  wire :rel_op_lru, width: 7
  wire :ldst_hit_vector_d, width: 8
  wire :ldst_hit_vector_q, width: 8
  wire :p0_arr_lru_rd, width: 7
  wire :p1_arr_lru_rd, width: 7
  wire :rel_congr_cl_lru_d, width: 7
  wire :rel_congr_cl_lru_q, width: 7
  wire :ex4_lru_upd_d
  wire :ex4_lru_upd_q
  wire :congr_cl_full
  wire :empty_way, width: 8
  wire :full_way, width: 8
  wire :rel_hit, width: 8
  wire :congr_cl_ex4_byp, width: 4
  wire :congr_cl_ex4_sel, width: 4
  wire :ex4_lru_arr_sel
  wire :congr_cl_ex4_ex5_cmp_d
  wire :congr_cl_ex4_ex5_cmp_q
  wire :congr_cl_ex4_ex6_cmp_d
  wire :congr_cl_ex4_ex6_cmp_q
  wire :congr_cl_ex4_stq3_cmp_d
  wire :congr_cl_ex4_stq3_cmp_q
  wire :congr_cl_ex4_stq4_cmp_d
  wire :congr_cl_ex4_stq4_cmp_q
  wire :congr_cl_ex4_ex5_m
  wire :congr_cl_ex4_stq3_m
  wire :congr_cl_ex4_ex6_m
  wire :congr_cl_ex4_stq4_m
  wire :congr_cl_stq2_ex5_cmp_d
  wire :congr_cl_stq2_ex5_cmp_q
  wire :congr_cl_stq2_ex6_cmp_d
  wire :congr_cl_stq2_ex6_cmp_q
  wire :congr_cl_stq2_stq3_cmp_d
  wire :congr_cl_stq2_stq3_cmp_q
  wire :congr_cl_stq2_stq4_cmp_d
  wire :congr_cl_stq2_stq4_cmp_q
  wire :congr_cl_stq2_ex5_m
  wire :congr_cl_stq2_ex6_m
  wire :congr_cl_stq2_stq3_m
  wire :congr_cl_stq2_stq4_m
  wire :congr_cl_stq2_byp, width: 4
  wire :congr_cl_stq2_sel, width: 4
  wire :stq2_lru_arr_sel
  wire :rel_way_qsel_d, width: 8
  wire :rel_way_qsel_q, width: 8
  wire :rel_way_mid_qsel, width: 8
  wire :rel_val_mid_qsel
  wire :rel2_rel_tag_d, width: 4
  wire :rel2_rel_tag_q, width: 4
  wire :rel3_rel_tag_d, width: 4
  wire :rel3_rel_tag_q, width: 4
  wire :rel2_set_stg_val_d
  wire :rel2_set_stg_val_q
  wire :rel3_set_stg_val_d
  wire :rel3_set_stg_val_q
  wire :rel_wayA_mid
  wire :rel_wayB_mid
  wire :rel_wayC_mid
  wire :rel_wayD_mid
  wire :rel_wayE_mid
  wire :rel_wayF_mid
  wire :rel_wayG_mid
  wire :rel_wayH_mid
  wire :rel_wayA_set
  wire :rel_wayB_set
  wire :rel_wayC_set
  wire :rel_wayD_set
  wire :rel_wayE_set
  wire :rel_wayF_set
  wire :rel_wayG_set
  wire :rel_wayH_set
  wire :rel4_dir_way_upd_d, width: 8
  wire :rel4_dir_way_upd_q, width: 8
  wire :rel3_wlock_d, width: 8
  wire :rel3_wlock_q, width: 8
  wire :rel_lock_line, width: 8
  wire :stq3_op_lru, width: 7
  wire :rel_ovrd_lru, width: 7
  wire :rel_ovrd_wayAB, width: 2
  wire :rel_ovrd_wayCD, width: 2
  wire :rel_ovrd_wayEF, width: 2
  wire :rel_ovrd_wayGH, width: 2
  wire :rel_ovrd_wayABCD, width: 2
  wire :rel_ovrd_wayEFGH, width: 2
  wire :rel_ovrd_wayABCDEFGH, width: 2
  wire :ovr_lock_det
  wire :ovr_lock_det_wlkon
  wire :ovr_lock_det_wlkoff
  wire :wayA_not_empty
  wire :wayB_not_empty
  wire :wayC_not_empty
  wire :wayD_not_empty
  wire :wayE_not_empty
  wire :wayF_not_empty
  wire :wayG_not_empty
  wire :wayH_not_empty
  wire :reld_q_chk_val, width: 8
  wire :reld_q_chk_way, width: 64
  wire :reld_q_way_m, width: 8
  wire :reld_q_set, width: 8
  wire :reld_q_inval, width: 8
  wire :reld_q_val_sel, width: 16
  wire :reld_q_congr_cl_d, width: 48
  wire :reld_q_congr_cl_q, width: 48
  wire :reld_q_way_d, width: 64
  wire :reld_q_way_q, width: 64
  wire :reld_q_val_d, width: 8
  wire :reld_q_val_q, width: 8
  wire :reld_q_lock_d, width: 8
  wire :reld_q_lock_q, width: 8
  wire :reld_q_way_lock, width: 64
  wire :rel_m_q, width: 8
  wire :reld_match, width: 8
  wire :reld_q_sel_d, width: 8
  wire :reld_q_sel_q, width: 8
  wire :reld_q_set_val, width: 8
  wire :reld_q_mid_val, width: 8
  wire :rel_val_qsel_d
  wire :rel_val_qsel_q
  wire :rel2_wlock_rmt, width: 8
  wire :rel2_xucr2_rmt_d, width: 32
  wire :rel2_xucr2_rmt_q, width: 32
  wire :spr_xucr0_wlk_d
  wire :spr_xucr0_wlk_q
  wire :stq2_class_id_d, width: 2
  wire :stq2_class_id_q, width: 2
  wire :rel_m_q_upd
  wire :rel_m_q_upd_way, width: 8
  wire :rel_m_q_upd_lock_way, width: 8
  wire :rel_m_q_way_val, width: 8
  wire :rel_m_q_lock_way, width: 8
  wire :rel3_m_q_way_d, width: 8
  wire :rel3_m_q_way_q, width: 8
  wire :rel2_lock_en_d
  wire :rel2_lock_en_q
  wire :rel3_lock_en_d
  wire :rel3_lock_en_q
  wire :xucr0_clo_d
  wire :xucr0_clo_q
  wire :rel_way_dwen, width: 8
  wire :stq4_dcarr_way_en_d, width: 8
  wire :stq4_dcarr_way_en_q, width: 8
  wire :stq3_new_lru_sel
  wire :rel_hit_lru_upd, width: 7
  wire :ldst_hit_lru_upd, width: 7
  wire :stq2_val_d
  wire :stq2_val_q
  wire :stq3_val_d
  wire :stq3_val_q
  wire :congr_cl_act_d
  wire :congr_cl_act_q
  wire :tiup
  wire :siv, width: 771
  wire :sov, width: 771
  wire :unused
  wire :stpCClass_stpCClass_0_cclassDummy, width: 6
  wire :stpCClass_stpCClass_1_cclassDummy, width: 6
  wire :stpCClass_stpCClass_2_cclassDummy, width: 6
  wire :stpCClass_stpCClass_3_cclassDummy, width: 6
  wire :stpCClass_stpCClass_4_cclassDummy, width: 6
  wire :stpCClass_stpCClass_5_cclassDummy, width: 6
  wire :stpCClass_stpCClass_6_cclassDummy, width: 6
  wire :stpCClass_stpCClass_7_cclassDummy, width: 6
  wire :stpCClass_stpCClass_8_cclassDummy, width: 6
  wire :stpCClass_stpCClass_9_cclassDummy, width: 6
  wire :stpCClass_stpCClass_10_cclassDummy, width: 6
  wire :stpCClass_stpCClass_11_cclassDummy, width: 6
  wire :stpCClass_stpCClass_12_cclassDummy, width: 6
  wire :stpCClass_stpCClass_13_cclassDummy, width: 6
  wire :stpCClass_stpCClass_14_cclassDummy, width: 6
  wire :stpCClass_stpCClass_15_cclassDummy, width: 6
  wire :stpCClass_stpCClass_16_cclassDummy, width: 6
  wire :stpCClass_stpCClass_17_cclassDummy, width: 6
  wire :stpCClass_stpCClass_18_cclassDummy, width: 6
  wire :stpCClass_stpCClass_19_cclassDummy, width: 6
  wire :stpCClass_stpCClass_20_cclassDummy, width: 6
  wire :stpCClass_stpCClass_21_cclassDummy, width: 6
  wire :stpCClass_stpCClass_22_cclassDummy, width: 6
  wire :stpCClass_stpCClass_23_cclassDummy, width: 6
  wire :stpCClass_stpCClass_24_cclassDummy, width: 6
  wire :stpCClass_stpCClass_25_cclassDummy, width: 6
  wire :stpCClass_stpCClass_26_cclassDummy, width: 6
  wire :stpCClass_stpCClass_27_cclassDummy, width: 6
  wire :stpCClass_stpCClass_28_cclassDummy, width: 6
  wire :stpCClass_stpCClass_29_cclassDummy, width: 6
  wire :stpCClass_stpCClass_30_cclassDummy, width: 6
  wire :stpCClass_stpCClass_31_cclassDummy, width: 6
  wire :stpCClass_stpCClass_32_cclassDummy, width: 6
  wire :stpCClass_stpCClass_33_cclassDummy, width: 6
  wire :stpCClass_stpCClass_34_cclassDummy, width: 6
  wire :stpCClass_stpCClass_35_cclassDummy, width: 6
  wire :stpCClass_stpCClass_36_cclassDummy, width: 6
  wire :stpCClass_stpCClass_37_cclassDummy, width: 6
  wire :stpCClass_stpCClass_38_cclassDummy, width: 6
  wire :stpCClass_stpCClass_39_cclassDummy, width: 6
  wire :stpCClass_stpCClass_40_cclassDummy, width: 6
  wire :stpCClass_stpCClass_41_cclassDummy, width: 6
  wire :stpCClass_stpCClass_42_cclassDummy, width: 6
  wire :stpCClass_stpCClass_43_cclassDummy, width: 6
  wire :stpCClass_stpCClass_44_cclassDummy, width: 6
  wire :stpCClass_stpCClass_45_cclassDummy, width: 6
  wire :stpCClass_stpCClass_46_cclassDummy, width: 6
  wire :stpCClass_stpCClass_47_cclassDummy, width: 6
  wire :stpCClass_stpCClass_48_cclassDummy, width: 6
  wire :stpCClass_stpCClass_49_cclassDummy, width: 6
  wire :stpCClass_stpCClass_50_cclassDummy, width: 6
  wire :stpCClass_stpCClass_51_cclassDummy, width: 6
  wire :stpCClass_stpCClass_52_cclassDummy, width: 6
  wire :stpCClass_stpCClass_53_cclassDummy, width: 6
  wire :stpCClass_stpCClass_54_cclassDummy, width: 6
  wire :stpCClass_stpCClass_55_cclassDummy, width: 6
  wire :stpCClass_stpCClass_56_cclassDummy, width: 6
  wire :stpCClass_stpCClass_57_cclassDummy, width: 6
  wire :stpCClass_stpCClass_58_cclassDummy, width: 6
  wire :stpCClass_stpCClass_59_cclassDummy, width: 6
  wire :stpCClass_stpCClass_60_cclassDummy, width: 6
  wire :stpCClass_stpCClass_61_cclassDummy, width: 6
  wire :stpCClass_stpCClass_62_cclassDummy, width: 6
  wire :stpCClass_stpCClass_63_cclassDummy, width: 6
  wire :reldQ_reldQ_0_lmqDummy, width: 4
  wire :reldQ_reldQ_1_lmqDummy, width: 4
  wire :reldQ_reldQ_2_lmqDummy, width: 4
  wire :reldQ_reldQ_3_lmqDummy, width: 4
  wire :reldQ_reldQ_4_lmqDummy, width: 4
  wire :reldQ_reldQ_5_lmqDummy, width: 4
  wire :reldQ_reldQ_6_lmqDummy, width: 4
  wire :reldQ_reldQ_7_lmqDummy, width: 4
  wire :ldpCClass_ldpCClass_0_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_1_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_2_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_3_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_4_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_5_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_6_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_7_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_8_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_9_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_10_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_11_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_12_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_13_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_14_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_15_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_16_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_17_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_18_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_19_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_20_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_21_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_22_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_23_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_24_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_25_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_26_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_27_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_28_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_29_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_30_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_31_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_32_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_33_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_34_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_35_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_36_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_37_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_38_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_39_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_40_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_41_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_42_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_43_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_44_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_45_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_46_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_47_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_48_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_49_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_50_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_51_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_52_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_53_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_54_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_55_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_56_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_57_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_58_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_59_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_60_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_61_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_62_cclassDummy, width: 6
  wire :ldpCClass_ldpCClass_63_cclassDummy, width: 6
  wire :lruUpd_lruUpd_0_cclassDummy, width: 6
  wire :lruUpd_lruUpd_1_cclassDummy, width: 6
  wire :lruUpd_lruUpd_2_cclassDummy, width: 6
  wire :lruUpd_lruUpd_3_cclassDummy, width: 6
  wire :lruUpd_lruUpd_4_cclassDummy, width: 6
  wire :lruUpd_lruUpd_5_cclassDummy, width: 6
  wire :lruUpd_lruUpd_6_cclassDummy, width: 6
  wire :lruUpd_lruUpd_7_cclassDummy, width: 6
  wire :lruUpd_lruUpd_8_cclassDummy, width: 6
  wire :lruUpd_lruUpd_9_cclassDummy, width: 6
  wire :lruUpd_lruUpd_10_cclassDummy, width: 6
  wire :lruUpd_lruUpd_11_cclassDummy, width: 6
  wire :lruUpd_lruUpd_12_cclassDummy, width: 6
  wire :lruUpd_lruUpd_13_cclassDummy, width: 6
  wire :lruUpd_lruUpd_14_cclassDummy, width: 6
  wire :lruUpd_lruUpd_15_cclassDummy, width: 6
  wire :lruUpd_lruUpd_16_cclassDummy, width: 6
  wire :lruUpd_lruUpd_17_cclassDummy, width: 6
  wire :lruUpd_lruUpd_18_cclassDummy, width: 6
  wire :lruUpd_lruUpd_19_cclassDummy, width: 6
  wire :lruUpd_lruUpd_20_cclassDummy, width: 6
  wire :lruUpd_lruUpd_21_cclassDummy, width: 6
  wire :lruUpd_lruUpd_22_cclassDummy, width: 6
  wire :lruUpd_lruUpd_23_cclassDummy, width: 6
  wire :lruUpd_lruUpd_24_cclassDummy, width: 6
  wire :lruUpd_lruUpd_25_cclassDummy, width: 6
  wire :lruUpd_lruUpd_26_cclassDummy, width: 6
  wire :lruUpd_lruUpd_27_cclassDummy, width: 6
  wire :lruUpd_lruUpd_28_cclassDummy, width: 6
  wire :lruUpd_lruUpd_29_cclassDummy, width: 6
  wire :lruUpd_lruUpd_30_cclassDummy, width: 6
  wire :lruUpd_lruUpd_31_cclassDummy, width: 6
  wire :lruUpd_lruUpd_32_cclassDummy, width: 6
  wire :lruUpd_lruUpd_33_cclassDummy, width: 6
  wire :lruUpd_lruUpd_34_cclassDummy, width: 6
  wire :lruUpd_lruUpd_35_cclassDummy, width: 6
  wire :lruUpd_lruUpd_36_cclassDummy, width: 6
  wire :lruUpd_lruUpd_37_cclassDummy, width: 6
  wire :lruUpd_lruUpd_38_cclassDummy, width: 6
  wire :lruUpd_lruUpd_39_cclassDummy, width: 6
  wire :lruUpd_lruUpd_40_cclassDummy, width: 6
  wire :lruUpd_lruUpd_41_cclassDummy, width: 6
  wire :lruUpd_lruUpd_42_cclassDummy, width: 6
  wire :lruUpd_lruUpd_43_cclassDummy, width: 6
  wire :lruUpd_lruUpd_44_cclassDummy, width: 6
  wire :lruUpd_lruUpd_45_cclassDummy, width: 6
  wire :lruUpd_lruUpd_46_cclassDummy, width: 6
  wire :lruUpd_lruUpd_47_cclassDummy, width: 6
  wire :lruUpd_lruUpd_48_cclassDummy, width: 6
  wire :lruUpd_lruUpd_49_cclassDummy, width: 6
  wire :lruUpd_lruUpd_50_cclassDummy, width: 6
  wire :lruUpd_lruUpd_51_cclassDummy, width: 6
  wire :lruUpd_lruUpd_52_cclassDummy, width: 6
  wire :lruUpd_lruUpd_53_cclassDummy, width: 6
  wire :lruUpd_lruUpd_54_cclassDummy, width: 6
  wire :lruUpd_lruUpd_55_cclassDummy, width: 6
  wire :lruUpd_lruUpd_56_cclassDummy, width: 6
  wire :lruUpd_lruUpd_57_cclassDummy, width: 6
  wire :lruUpd_lruUpd_58_cclassDummy, width: 6
  wire :lruUpd_lruUpd_59_cclassDummy, width: 6
  wire :lruUpd_lruUpd_60_cclassDummy, width: 6
  wire :lruUpd_lruUpd_61_cclassDummy, width: 6
  wire :lruUpd_lruUpd_62_cclassDummy, width: 6
  wire :lruUpd_lruUpd_63_cclassDummy, width: 6
  wire :congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_dout, width: 7
  wire :congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_scin, width: 7
  wire :congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_din, width: 7
  wire :congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_scout, width: 7
  wire :congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_dout, width: 7
  wire :rel2_xucr2_rmt_reg_scin, width: 32
  wire :rel2_xucr2_rmt_reg_scout, width: 32
  wire :spr_xucr0_wlk_reg_scin
  wire :spr_xucr0_wlk_reg_scout
  wire :lq_congr_cl_lru_reg_scin, width: 7
  wire :lq_congr_cl_lru_reg_scout, width: 7
  wire :ldst_hit_vector_reg_scin, width: 8
  wire :ldst_hit_vector_reg_scout, width: 8
  wire :rel_congr_cl_lru_reg_scin, width: 7
  wire :rel_congr_cl_lru_reg_scout, width: 7
  wire :ex3_congr_cl_reg_scin, width: 6
  wire :ex3_congr_cl_reg_scout, width: 6
  wire :ex4_congr_cl_reg_scin, width: 6
  wire :ex4_congr_cl_reg_scout, width: 6
  wire :ex5_congr_cl_reg_scin, width: 6
  wire :ex5_congr_cl_reg_scout, width: 6
  wire :ex6_congr_cl_reg_scin, width: 6
  wire :ex6_congr_cl_reg_scout, width: 6
  wire :stq2_congr_cl_reg_scin, width: 6
  wire :stq2_congr_cl_reg_scout, width: 6
  wire :stq3_congr_cl_reg_scin, width: 6
  wire :stq3_congr_cl_reg_scout, width: 6
  wire :stq4_congr_cl_reg_scin, width: 6
  wire :stq4_congr_cl_reg_scout, width: 6
  wire :congr_cl_stq2_ex5_cmp_reg_scin
  wire :congr_cl_stq2_ex5_cmp_reg_scout
  wire :congr_cl_stq2_ex6_cmp_reg_scin
  wire :congr_cl_stq2_ex6_cmp_reg_scout
  wire :congr_cl_stq2_stq3_cmp_reg_scin
  wire :congr_cl_stq2_stq3_cmp_reg_scout
  wire :congr_cl_stq2_stq4_cmp_reg_scin
  wire :congr_cl_stq2_stq4_cmp_reg_scout
  wire :congr_cl_ex4_ex5_cmp_reg_scin
  wire :congr_cl_ex4_ex5_cmp_reg_scout
  wire :congr_cl_ex4_ex6_cmp_reg_scin
  wire :congr_cl_ex4_ex6_cmp_reg_scout
  wire :congr_cl_ex4_stq3_cmp_reg_scin
  wire :congr_cl_ex4_stq3_cmp_reg_scout
  wire :congr_cl_ex4_stq4_cmp_reg_scin
  wire :congr_cl_ex4_stq4_cmp_reg_scout
  wire :ex6_lru_upd_reg_scin, width: 7
  wire :ex6_lru_upd_reg_scout, width: 7
  wire :rel2_clr_stg_val_reg_scin
  wire :rel2_clr_stg_val_reg_scout
  wire :rel3_clr_stg_val_reg_scin
  wire :rel3_clr_stg_val_reg_scout
  wire :rel2_data_stg_val_reg_scin
  wire :rel2_data_stg_val_reg_scout
  wire :rel3_data_stg_val_reg_scin
  wire :rel3_data_stg_val_reg_scout
  wire :ex4_c_acc_reg_scin
  wire :ex4_c_acc_reg_scout
  wire :ex5_c_acc_reg_scin
  wire :ex5_c_acc_reg_scout
  wire :ex6_c_acc_reg_scin
  wire :ex6_c_acc_reg_scout
  wire :stq4_val_wen_reg_scin
  wire :stq4_val_wen_reg_scout
  wire :stq4_lru_upd_reg_scin, width: 7
  wire :stq4_lru_upd_reg_scout, width: 7
  wire :rel2_rel_tag_reg_scin, width: 4
  wire :rel2_rel_tag_reg_scout, width: 4
  wire :rel3_rel_tag_reg_scin, width: 4
  wire :rel3_rel_tag_reg_scout, width: 4
  wire :rel2_set_stg_val_reg_scin
  wire :rel2_set_stg_val_reg_scout
  wire :rel3_set_stg_val_reg_scin
  wire :rel3_set_stg_val_reg_scout
  wire :rel3_wlock_reg_scin, width: 8
  wire :rel3_wlock_reg_scout, width: 8
  wire :reld_q_sel_reg_scin, width: 8
  wire :reld_q_sel_reg_scout, width: 8
  wire :rel_way_qsel_reg_scin, width: 8
  wire :rel_way_qsel_reg_scout, width: 8
  wire :rel_val_qsel_reg_scin
  wire :rel_val_qsel_reg_scout
  wire :rel4_dir_way_upd_reg_scin, width: 8
  wire :rel4_dir_way_upd_reg_scout, width: 8
  wire :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_act
  wire :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_scin, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_din, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_scout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_dout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_act
  wire :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_scin, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_din, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_scout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_dout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_act
  wire :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_scin, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_din, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_scout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_dout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_act
  wire :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_scin, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_din, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_scout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_dout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_act
  wire :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_scin, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_din, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_scout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_dout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_act
  wire :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_scin, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_din, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_scout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_dout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_act
  wire :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_scin, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_din, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_scout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_dout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_act
  wire :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_scin, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_din, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_scout, width: 6
  wire :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_dout, width: 6
  wire :reld_q_way_reld_q_way_0_reld_q_way_reg_act
  wire :reld_q_way_reld_q_way_0_reld_q_way_reg_scin, width: 8
  wire :reld_q_way_reld_q_way_0_reld_q_way_reg_din, width: 8
  wire :reld_q_way_reld_q_way_0_reld_q_way_reg_scout, width: 8
  wire :reld_q_way_reld_q_way_0_reld_q_way_reg_dout, width: 8
  wire :reld_q_way_reld_q_way_1_reld_q_way_reg_act
  wire :reld_q_way_reld_q_way_1_reld_q_way_reg_scin, width: 8
  wire :reld_q_way_reld_q_way_1_reld_q_way_reg_din, width: 8
  wire :reld_q_way_reld_q_way_1_reld_q_way_reg_scout, width: 8
  wire :reld_q_way_reld_q_way_1_reld_q_way_reg_dout, width: 8
  wire :reld_q_way_reld_q_way_2_reld_q_way_reg_act
  wire :reld_q_way_reld_q_way_2_reld_q_way_reg_scin, width: 8
  wire :reld_q_way_reld_q_way_2_reld_q_way_reg_din, width: 8
  wire :reld_q_way_reld_q_way_2_reld_q_way_reg_scout, width: 8
  wire :reld_q_way_reld_q_way_2_reld_q_way_reg_dout, width: 8
  wire :reld_q_way_reld_q_way_3_reld_q_way_reg_act
  wire :reld_q_way_reld_q_way_3_reld_q_way_reg_scin, width: 8
  wire :reld_q_way_reld_q_way_3_reld_q_way_reg_din, width: 8
  wire :reld_q_way_reld_q_way_3_reld_q_way_reg_scout, width: 8
  wire :reld_q_way_reld_q_way_3_reld_q_way_reg_dout, width: 8
  wire :reld_q_way_reld_q_way_4_reld_q_way_reg_act
  wire :reld_q_way_reld_q_way_4_reld_q_way_reg_scin, width: 8
  wire :reld_q_way_reld_q_way_4_reld_q_way_reg_din, width: 8
  wire :reld_q_way_reld_q_way_4_reld_q_way_reg_scout, width: 8
  wire :reld_q_way_reld_q_way_4_reld_q_way_reg_dout, width: 8
  wire :reld_q_way_reld_q_way_5_reld_q_way_reg_act
  wire :reld_q_way_reld_q_way_5_reld_q_way_reg_scin, width: 8
  wire :reld_q_way_reld_q_way_5_reld_q_way_reg_din, width: 8
  wire :reld_q_way_reld_q_way_5_reld_q_way_reg_scout, width: 8
  wire :reld_q_way_reld_q_way_5_reld_q_way_reg_dout, width: 8
  wire :reld_q_way_reld_q_way_6_reld_q_way_reg_act
  wire :reld_q_way_reld_q_way_6_reld_q_way_reg_scin, width: 8
  wire :reld_q_way_reld_q_way_6_reld_q_way_reg_din, width: 8
  wire :reld_q_way_reld_q_way_6_reld_q_way_reg_scout, width: 8
  wire :reld_q_way_reld_q_way_6_reld_q_way_reg_dout, width: 8
  wire :reld_q_way_reld_q_way_7_reld_q_way_reg_act
  wire :reld_q_way_reld_q_way_7_reld_q_way_reg_scin, width: 8
  wire :reld_q_way_reld_q_way_7_reld_q_way_reg_din, width: 8
  wire :reld_q_way_reld_q_way_7_reld_q_way_reg_scout, width: 8
  wire :reld_q_way_reld_q_way_7_reld_q_way_reg_dout, width: 8
  wire :reld_q_val_reg_scin, width: 8
  wire :reld_q_val_reg_scout, width: 8
  wire :reld_q_lock_reg_scin, width: 8
  wire :reld_q_lock_reg_scout, width: 8
  wire :rel3_m_q_way_reg_scin, width: 8
  wire :rel3_m_q_way_reg_scout, width: 8
  wire :ex4_lru_upd_reg_scin
  wire :ex4_lru_upd_reg_scout
  wire :rel2_lock_en_reg_scin
  wire :rel2_lock_en_reg_scout
  wire :rel3_lock_en_reg_scin
  wire :rel3_lock_en_reg_scout
  wire :xucr0_clo_reg_scin
  wire :xucr0_clo_reg_scout
  wire :stq4_dcarr_way_en_reg_scin, width: 8
  wire :stq4_dcarr_way_en_reg_scout, width: 8
  wire :stq2_class_id_reg_scin, width: 2
  wire :stq2_class_id_reg_scout, width: 2
  wire :stq2_val_reg_scin
  wire :stq2_val_reg_scout
  wire :stq3_val_reg_scin
  wire :stq3_val_reg_scout
  wire :congr_cl_act_reg_scin
  wire :congr_cl_act_reg_scout
  wire :stq1_congr_cl_0_0
  wire :stq1_congr_cl_5_1, width: 5
  wire :stq2_congr_cl_1hot_0_0
  wire :stq2_congr_cl_1hot_1_1
  wire :stq2_congr_cl_1hot_2_2
  wire :stq2_congr_cl_1hot_3_3
  wire :stq2_congr_cl_1hot_4_4
  wire :stq2_congr_cl_1hot_5_5
  wire :stq2_congr_cl_1hot_6_6
  wire :stq2_congr_cl_1hot_7_7
  wire :stq2_congr_cl_1hot_8_8
  wire :stq2_congr_cl_1hot_9_9
  wire :stq2_congr_cl_1hot_10_10
  wire :stq2_congr_cl_1hot_11_11
  wire :stq2_congr_cl_1hot_12_12
  wire :stq2_congr_cl_1hot_13_13
  wire :stq2_congr_cl_1hot_14_14
  wire :stq2_congr_cl_1hot_15_15
  wire :stq2_congr_cl_1hot_16_16
  wire :stq2_congr_cl_1hot_17_17
  wire :stq2_congr_cl_1hot_18_18
  wire :stq2_congr_cl_1hot_19_19
  wire :stq2_congr_cl_1hot_20_20
  wire :stq2_congr_cl_1hot_21_21
  wire :stq2_congr_cl_1hot_22_22
  wire :stq2_congr_cl_1hot_23_23
  wire :stq2_congr_cl_1hot_24_24
  wire :stq2_congr_cl_1hot_25_25
  wire :stq2_congr_cl_1hot_26_26
  wire :stq2_congr_cl_1hot_27_27
  wire :stq2_congr_cl_1hot_28_28
  wire :stq2_congr_cl_1hot_29_29
  wire :stq2_congr_cl_1hot_30_30
  wire :stq2_congr_cl_1hot_31_31
  wire :stq2_congr_cl_1hot_32_32
  wire :stq2_congr_cl_1hot_33_33
  wire :stq2_congr_cl_1hot_34_34
  wire :stq2_congr_cl_1hot_35_35
  wire :stq2_congr_cl_1hot_36_36
  wire :stq2_congr_cl_1hot_37_37
  wire :stq2_congr_cl_1hot_38_38
  wire :stq2_congr_cl_1hot_39_39
  wire :stq2_congr_cl_1hot_40_40
  wire :stq2_congr_cl_1hot_41_41
  wire :stq2_congr_cl_1hot_42_42
  wire :stq2_congr_cl_1hot_43_43
  wire :stq2_congr_cl_1hot_44_44
  wire :stq2_congr_cl_1hot_45_45
  wire :stq2_congr_cl_1hot_46_46
  wire :stq2_congr_cl_1hot_47_47
  wire :stq2_congr_cl_1hot_48_48
  wire :stq2_congr_cl_1hot_49_49
  wire :stq2_congr_cl_1hot_50_50
  wire :stq2_congr_cl_1hot_51_51
  wire :stq2_congr_cl_1hot_52_52
  wire :stq2_congr_cl_1hot_53_53
  wire :stq2_congr_cl_1hot_54_54
  wire :stq2_congr_cl_1hot_55_55
  wire :stq2_congr_cl_1hot_56_56
  wire :stq2_congr_cl_1hot_57_57
  wire :stq2_congr_cl_1hot_58_58
  wire :stq2_congr_cl_1hot_59_59
  wire :stq2_congr_cl_1hot_60_60
  wire :stq2_congr_cl_1hot_61_61
  wire :stq2_congr_cl_1hot_62_62
  wire :stq2_congr_cl_1hot_63_63
  wire :rel_m_q_0_0
  wire :rel_m_q_1_1
  wire :rel_m_q_2_2
  wire :rel_m_q_3_3
  wire :rel_m_q_4_4
  wire :rel_m_q_5_5
  wire :rel_m_q_6_6
  wire :rel_m_q_7_7
  wire :reld_q_way_lock_7_0, width: 8
  wire :reld_q_way_lock_15_8, width: 8
  wire :reld_q_way_lock_23_16, width: 8
  wire :reld_q_way_lock_31_24, width: 8
  wire :reld_q_way_lock_39_32, width: 8
  wire :reld_q_way_lock_47_40, width: 8
  wire :reld_q_way_lock_55_48, width: 8
  wire :reld_q_way_lock_63_56, width: 8
  wire :congr_cl_stq2_sel_0_0
  wire :congr_cl_stq2_sel_1_1
  wire :congr_cl_stq2_sel_2_2
  wire :congr_cl_stq2_sel_3_3
  wire :rel_lock_line_0_0
  wire :rel_lock_line_1_1
  wire :rel_lock_line_2_2
  wire :rel_lock_line_3_3
  wire :rel_lock_line_4_4
  wire :rel_lock_line_5_5
  wire :rel_lock_line_6_6
  wire :rel_lock_line_7_7
  wire :rel_ovrd_lru_0_0
  wire :rel_ovrd_lru_1_1
  wire :rel_ovrd_lru_2_2
  wire :rel_ovrd_lru_3_3
  wire :rel_ovrd_lru_4_4
  wire :rel_ovrd_lru_5_5
  wire :rel_ovrd_lru_6_6
  wire :empty_way_0_0
  wire :empty_way_1_1
  wire :empty_way_2_2
  wire :empty_way_3_3
  wire :empty_way_4_4
  wire :empty_way_5_5
  wire :empty_way_6_6
  wire :empty_way_7_7
  wire :full_way_0_0
  wire :full_way_1_1
  wire :full_way_2_2
  wire :full_way_3_3
  wire :full_way_4_4
  wire :full_way_5_5
  wire :full_way_6_6
  wire :full_way_7_7
  wire :reld_q_chk_val_0_0
  wire :reld_q_chk_val_1_1
  wire :reld_q_chk_val_2_2
  wire :reld_q_chk_val_3_3
  wire :reld_q_chk_val_4_4
  wire :reld_q_chk_val_5_5
  wire :reld_q_chk_val_6_6
  wire :reld_q_chk_val_7_7
  wire :reld_q_chk_way_7_0, width: 8
  wire :reld_q_chk_way_15_8, width: 8
  wire :reld_q_chk_way_23_16, width: 8
  wire :reld_q_chk_way_31_24, width: 8
  wire :reld_q_chk_way_39_32, width: 8
  wire :reld_q_chk_way_47_40, width: 8
  wire :reld_q_chk_way_55_48, width: 8
  wire :reld_q_chk_way_63_56, width: 8
  wire :reld_q_way_m_0_0
  wire :reld_q_way_m_1_1
  wire :reld_q_way_m_2_2
  wire :reld_q_way_m_3_3
  wire :reld_q_way_m_4_4
  wire :reld_q_way_m_5_5
  wire :reld_q_way_m_6_6
  wire :reld_q_way_m_7_7
  wire :reld_match_0_0
  wire :reld_match_1_1
  wire :reld_match_2_2
  wire :reld_match_3_3
  wire :reld_match_4_4
  wire :reld_match_5_5
  wire :reld_match_6_6
  wire :reld_match_7_7
  wire :reld_q_set_0_0
  wire :reld_q_set_1_1
  wire :reld_q_set_2_2
  wire :reld_q_set_3_3
  wire :reld_q_set_4_4
  wire :reld_q_set_5_5
  wire :reld_q_set_6_6
  wire :reld_q_set_7_7
  wire :reld_q_inval_0_0
  wire :reld_q_inval_1_1
  wire :reld_q_inval_2_2
  wire :reld_q_inval_3_3
  wire :reld_q_inval_4_4
  wire :reld_q_inval_5_5
  wire :reld_q_inval_6_6
  wire :reld_q_inval_7_7
  wire :reld_q_val_sel_1_0, width: 2
  wire :reld_q_val_sel_3_2, width: 2
  wire :reld_q_val_sel_5_4, width: 2
  wire :reld_q_val_sel_7_6, width: 2
  wire :reld_q_val_sel_9_8, width: 2
  wire :reld_q_val_sel_11_10, width: 2
  wire :reld_q_val_sel_13_12, width: 2
  wire :reld_q_val_sel_15_14, width: 2
  wire :reld_q_congr_cl_d_5_0, width: 6
  wire :reld_q_congr_cl_d_11_6, width: 6
  wire :reld_q_congr_cl_d_17_12, width: 6
  wire :reld_q_congr_cl_d_23_18, width: 6
  wire :reld_q_congr_cl_d_29_24, width: 6
  wire :reld_q_congr_cl_d_35_30, width: 6
  wire :reld_q_congr_cl_d_41_36, width: 6
  wire :reld_q_congr_cl_d_47_42, width: 6
  wire :reld_q_way_d_7_0, width: 8
  wire :reld_q_way_d_15_8, width: 8
  wire :reld_q_way_d_23_16, width: 8
  wire :reld_q_way_d_31_24, width: 8
  wire :reld_q_way_d_39_32, width: 8
  wire :reld_q_way_d_47_40, width: 8
  wire :reld_q_way_d_55_48, width: 8
  wire :reld_q_way_d_63_56, width: 8
  wire :reld_q_val_d_0_0
  wire :reld_q_val_d_1_1
  wire :reld_q_val_d_2_2
  wire :reld_q_val_d_3_3
  wire :reld_q_val_d_4_4
  wire :reld_q_val_d_5_5
  wire :reld_q_val_d_6_6
  wire :reld_q_val_d_7_7
  wire :reld_q_lock_d_0_0
  wire :reld_q_lock_d_1_1
  wire :reld_q_lock_d_2_2
  wire :reld_q_lock_d_3_3
  wire :reld_q_lock_d_4_4
  wire :reld_q_lock_d_5_5
  wire :reld_q_lock_d_6_6
  wire :reld_q_lock_d_7_7
  wire :reld_q_sel_d_0_0
  wire :reld_q_sel_d_1_1
  wire :reld_q_sel_d_2_2
  wire :reld_q_sel_d_3_3
  wire :reld_q_sel_d_4_4
  wire :reld_q_sel_d_5_5
  wire :reld_q_sel_d_6_6
  wire :reld_q_sel_d_7_7
  wire :reld_q_set_val_0_0
  wire :reld_q_set_val_1_1
  wire :reld_q_set_val_2_2
  wire :reld_q_set_val_3_3
  wire :reld_q_set_val_4_4
  wire :reld_q_set_val_5_5
  wire :reld_q_set_val_6_6
  wire :reld_q_set_val_7_7
  wire :reld_q_mid_val_0_0
  wire :reld_q_mid_val_1_1
  wire :reld_q_mid_val_2_2
  wire :reld_q_mid_val_3_3
  wire :reld_q_mid_val_4_4
  wire :reld_q_mid_val_5_5
  wire :reld_q_mid_val_6_6
  wire :reld_q_mid_val_7_7
  wire :ex4_congr_cl_1hot_0_0
  wire :ex4_congr_cl_1hot_1_1
  wire :ex4_congr_cl_1hot_2_2
  wire :ex4_congr_cl_1hot_3_3
  wire :ex4_congr_cl_1hot_4_4
  wire :ex4_congr_cl_1hot_5_5
  wire :ex4_congr_cl_1hot_6_6
  wire :ex4_congr_cl_1hot_7_7
  wire :ex4_congr_cl_1hot_8_8
  wire :ex4_congr_cl_1hot_9_9
  wire :ex4_congr_cl_1hot_10_10
  wire :ex4_congr_cl_1hot_11_11
  wire :ex4_congr_cl_1hot_12_12
  wire :ex4_congr_cl_1hot_13_13
  wire :ex4_congr_cl_1hot_14_14
  wire :ex4_congr_cl_1hot_15_15
  wire :ex4_congr_cl_1hot_16_16
  wire :ex4_congr_cl_1hot_17_17
  wire :ex4_congr_cl_1hot_18_18
  wire :ex4_congr_cl_1hot_19_19
  wire :ex4_congr_cl_1hot_20_20
  wire :ex4_congr_cl_1hot_21_21
  wire :ex4_congr_cl_1hot_22_22
  wire :ex4_congr_cl_1hot_23_23
  wire :ex4_congr_cl_1hot_24_24
  wire :ex4_congr_cl_1hot_25_25
  wire :ex4_congr_cl_1hot_26_26
  wire :ex4_congr_cl_1hot_27_27
  wire :ex4_congr_cl_1hot_28_28
  wire :ex4_congr_cl_1hot_29_29
  wire :ex4_congr_cl_1hot_30_30
  wire :ex4_congr_cl_1hot_31_31
  wire :ex4_congr_cl_1hot_32_32
  wire :ex4_congr_cl_1hot_33_33
  wire :ex4_congr_cl_1hot_34_34
  wire :ex4_congr_cl_1hot_35_35
  wire :ex4_congr_cl_1hot_36_36
  wire :ex4_congr_cl_1hot_37_37
  wire :ex4_congr_cl_1hot_38_38
  wire :ex4_congr_cl_1hot_39_39
  wire :ex4_congr_cl_1hot_40_40
  wire :ex4_congr_cl_1hot_41_41
  wire :ex4_congr_cl_1hot_42_42
  wire :ex4_congr_cl_1hot_43_43
  wire :ex4_congr_cl_1hot_44_44
  wire :ex4_congr_cl_1hot_45_45
  wire :ex4_congr_cl_1hot_46_46
  wire :ex4_congr_cl_1hot_47_47
  wire :ex4_congr_cl_1hot_48_48
  wire :ex4_congr_cl_1hot_49_49
  wire :ex4_congr_cl_1hot_50_50
  wire :ex4_congr_cl_1hot_51_51
  wire :ex4_congr_cl_1hot_52_52
  wire :ex4_congr_cl_1hot_53_53
  wire :ex4_congr_cl_1hot_54_54
  wire :ex4_congr_cl_1hot_55_55
  wire :ex4_congr_cl_1hot_56_56
  wire :ex4_congr_cl_1hot_57_57
  wire :ex4_congr_cl_1hot_58_58
  wire :ex4_congr_cl_1hot_59_59
  wire :ex4_congr_cl_1hot_60_60
  wire :ex4_congr_cl_1hot_61_61
  wire :ex4_congr_cl_1hot_62_62
  wire :ex4_congr_cl_1hot_63_63
  wire :congr_cl_ex4_sel_0_0
  wire :congr_cl_ex4_sel_1_1
  wire :congr_cl_ex4_sel_2_2
  wire :congr_cl_ex4_sel_3_3
  wire :lq_op_cl_lru_wen_0_0
  wire :lq_op_cl_lru_wen_1_1
  wire :lq_op_cl_lru_wen_2_2
  wire :lq_op_cl_lru_wen_3_3
  wire :lq_op_cl_lru_wen_4_4
  wire :lq_op_cl_lru_wen_5_5
  wire :lq_op_cl_lru_wen_6_6
  wire :lq_op_cl_lru_wen_7_7
  wire :lq_op_cl_lru_wen_8_8
  wire :lq_op_cl_lru_wen_9_9
  wire :lq_op_cl_lru_wen_10_10
  wire :lq_op_cl_lru_wen_11_11
  wire :lq_op_cl_lru_wen_12_12
  wire :lq_op_cl_lru_wen_13_13
  wire :lq_op_cl_lru_wen_14_14
  wire :lq_op_cl_lru_wen_15_15
  wire :lq_op_cl_lru_wen_16_16
  wire :lq_op_cl_lru_wen_17_17
  wire :lq_op_cl_lru_wen_18_18
  wire :lq_op_cl_lru_wen_19_19
  wire :lq_op_cl_lru_wen_20_20
  wire :lq_op_cl_lru_wen_21_21
  wire :lq_op_cl_lru_wen_22_22
  wire :lq_op_cl_lru_wen_23_23
  wire :lq_op_cl_lru_wen_24_24
  wire :lq_op_cl_lru_wen_25_25
  wire :lq_op_cl_lru_wen_26_26
  wire :lq_op_cl_lru_wen_27_27
  wire :lq_op_cl_lru_wen_28_28
  wire :lq_op_cl_lru_wen_29_29
  wire :lq_op_cl_lru_wen_30_30
  wire :lq_op_cl_lru_wen_31_31
  wire :lq_op_cl_lru_wen_32_32
  wire :lq_op_cl_lru_wen_33_33
  wire :lq_op_cl_lru_wen_34_34
  wire :lq_op_cl_lru_wen_35_35
  wire :lq_op_cl_lru_wen_36_36
  wire :lq_op_cl_lru_wen_37_37
  wire :lq_op_cl_lru_wen_38_38
  wire :lq_op_cl_lru_wen_39_39
  wire :lq_op_cl_lru_wen_40_40
  wire :lq_op_cl_lru_wen_41_41
  wire :lq_op_cl_lru_wen_42_42
  wire :lq_op_cl_lru_wen_43_43
  wire :lq_op_cl_lru_wen_44_44
  wire :lq_op_cl_lru_wen_45_45
  wire :lq_op_cl_lru_wen_46_46
  wire :lq_op_cl_lru_wen_47_47
  wire :lq_op_cl_lru_wen_48_48
  wire :lq_op_cl_lru_wen_49_49
  wire :lq_op_cl_lru_wen_50_50
  wire :lq_op_cl_lru_wen_51_51
  wire :lq_op_cl_lru_wen_52_52
  wire :lq_op_cl_lru_wen_53_53
  wire :lq_op_cl_lru_wen_54_54
  wire :lq_op_cl_lru_wen_55_55
  wire :lq_op_cl_lru_wen_56_56
  wire :lq_op_cl_lru_wen_57_57
  wire :lq_op_cl_lru_wen_58_58
  wire :lq_op_cl_lru_wen_59_59
  wire :lq_op_cl_lru_wen_60_60
  wire :lq_op_cl_lru_wen_61_61
  wire :lq_op_cl_lru_wen_62_62
  wire :lq_op_cl_lru_wen_63_63
  wire :rel_cl_lru_wen_0_0
  wire :rel_cl_lru_wen_1_1
  wire :rel_cl_lru_wen_2_2
  wire :rel_cl_lru_wen_3_3
  wire :rel_cl_lru_wen_4_4
  wire :rel_cl_lru_wen_5_5
  wire :rel_cl_lru_wen_6_6
  wire :rel_cl_lru_wen_7_7
  wire :rel_cl_lru_wen_8_8
  wire :rel_cl_lru_wen_9_9
  wire :rel_cl_lru_wen_10_10
  wire :rel_cl_lru_wen_11_11
  wire :rel_cl_lru_wen_12_12
  wire :rel_cl_lru_wen_13_13
  wire :rel_cl_lru_wen_14_14
  wire :rel_cl_lru_wen_15_15
  wire :rel_cl_lru_wen_16_16
  wire :rel_cl_lru_wen_17_17
  wire :rel_cl_lru_wen_18_18
  wire :rel_cl_lru_wen_19_19
  wire :rel_cl_lru_wen_20_20
  wire :rel_cl_lru_wen_21_21
  wire :rel_cl_lru_wen_22_22
  wire :rel_cl_lru_wen_23_23
  wire :rel_cl_lru_wen_24_24
  wire :rel_cl_lru_wen_25_25
  wire :rel_cl_lru_wen_26_26
  wire :rel_cl_lru_wen_27_27
  wire :rel_cl_lru_wen_28_28
  wire :rel_cl_lru_wen_29_29
  wire :rel_cl_lru_wen_30_30
  wire :rel_cl_lru_wen_31_31
  wire :rel_cl_lru_wen_32_32
  wire :rel_cl_lru_wen_33_33
  wire :rel_cl_lru_wen_34_34
  wire :rel_cl_lru_wen_35_35
  wire :rel_cl_lru_wen_36_36
  wire :rel_cl_lru_wen_37_37
  wire :rel_cl_lru_wen_38_38
  wire :rel_cl_lru_wen_39_39
  wire :rel_cl_lru_wen_40_40
  wire :rel_cl_lru_wen_41_41
  wire :rel_cl_lru_wen_42_42
  wire :rel_cl_lru_wen_43_43
  wire :rel_cl_lru_wen_44_44
  wire :rel_cl_lru_wen_45_45
  wire :rel_cl_lru_wen_46_46
  wire :rel_cl_lru_wen_47_47
  wire :rel_cl_lru_wen_48_48
  wire :rel_cl_lru_wen_49_49
  wire :rel_cl_lru_wen_50_50
  wire :rel_cl_lru_wen_51_51
  wire :rel_cl_lru_wen_52_52
  wire :rel_cl_lru_wen_53_53
  wire :rel_cl_lru_wen_54_54
  wire :rel_cl_lru_wen_55_55
  wire :rel_cl_lru_wen_56_56
  wire :rel_cl_lru_wen_57_57
  wire :rel_cl_lru_wen_58_58
  wire :rel_cl_lru_wen_59_59
  wire :rel_cl_lru_wen_60_60
  wire :rel_cl_lru_wen_61_61
  wire :rel_cl_lru_wen_62_62
  wire :rel_cl_lru_wen_63_63
  wire :congr_cl_lru_wen_0_0
  wire :congr_cl_lru_wen_1_1
  wire :congr_cl_lru_wen_2_2
  wire :congr_cl_lru_wen_3_3
  wire :congr_cl_lru_wen_4_4
  wire :congr_cl_lru_wen_5_5
  wire :congr_cl_lru_wen_6_6
  wire :congr_cl_lru_wen_7_7
  wire :congr_cl_lru_wen_8_8
  wire :congr_cl_lru_wen_9_9
  wire :congr_cl_lru_wen_10_10
  wire :congr_cl_lru_wen_11_11
  wire :congr_cl_lru_wen_12_12
  wire :congr_cl_lru_wen_13_13
  wire :congr_cl_lru_wen_14_14
  wire :congr_cl_lru_wen_15_15
  wire :congr_cl_lru_wen_16_16
  wire :congr_cl_lru_wen_17_17
  wire :congr_cl_lru_wen_18_18
  wire :congr_cl_lru_wen_19_19
  wire :congr_cl_lru_wen_20_20
  wire :congr_cl_lru_wen_21_21
  wire :congr_cl_lru_wen_22_22
  wire :congr_cl_lru_wen_23_23
  wire :congr_cl_lru_wen_24_24
  wire :congr_cl_lru_wen_25_25
  wire :congr_cl_lru_wen_26_26
  wire :congr_cl_lru_wen_27_27
  wire :congr_cl_lru_wen_28_28
  wire :congr_cl_lru_wen_29_29
  wire :congr_cl_lru_wen_30_30
  wire :congr_cl_lru_wen_31_31
  wire :congr_cl_lru_wen_32_32
  wire :congr_cl_lru_wen_33_33
  wire :congr_cl_lru_wen_34_34
  wire :congr_cl_lru_wen_35_35
  wire :congr_cl_lru_wen_36_36
  wire :congr_cl_lru_wen_37_37
  wire :congr_cl_lru_wen_38_38
  wire :congr_cl_lru_wen_39_39
  wire :congr_cl_lru_wen_40_40
  wire :congr_cl_lru_wen_41_41
  wire :congr_cl_lru_wen_42_42
  wire :congr_cl_lru_wen_43_43
  wire :congr_cl_lru_wen_44_44
  wire :congr_cl_lru_wen_45_45
  wire :congr_cl_lru_wen_46_46
  wire :congr_cl_lru_wen_47_47
  wire :congr_cl_lru_wen_48_48
  wire :congr_cl_lru_wen_49_49
  wire :congr_cl_lru_wen_50_50
  wire :congr_cl_lru_wen_51_51
  wire :congr_cl_lru_wen_52_52
  wire :congr_cl_lru_wen_53_53
  wire :congr_cl_lru_wen_54_54
  wire :congr_cl_lru_wen_55_55
  wire :congr_cl_lru_wen_56_56
  wire :congr_cl_lru_wen_57_57
  wire :congr_cl_lru_wen_58_58
  wire :congr_cl_lru_wen_59_59
  wire :congr_cl_lru_wen_60_60
  wire :congr_cl_lru_wen_61_61
  wire :congr_cl_lru_wen_62_62
  wire :congr_cl_lru_wen_63_63
  wire :rel_ldst_cl_lru_6_0, width: 7
  wire :rel_ldst_cl_lru_13_7, width: 7
  wire :rel_ldst_cl_lru_20_14, width: 7
  wire :rel_ldst_cl_lru_27_21, width: 7
  wire :rel_ldst_cl_lru_34_28, width: 7
  wire :rel_ldst_cl_lru_41_35, width: 7
  wire :rel_ldst_cl_lru_48_42, width: 7
  wire :rel_ldst_cl_lru_55_49, width: 7
  wire :rel_ldst_cl_lru_62_56, width: 7
  wire :rel_ldst_cl_lru_69_63, width: 7
  wire :rel_ldst_cl_lru_76_70, width: 7
  wire :rel_ldst_cl_lru_83_77, width: 7
  wire :rel_ldst_cl_lru_90_84, width: 7
  wire :rel_ldst_cl_lru_97_91, width: 7
  wire :rel_ldst_cl_lru_104_98, width: 7
  wire :rel_ldst_cl_lru_111_105, width: 7
  wire :rel_ldst_cl_lru_118_112, width: 7
  wire :rel_ldst_cl_lru_125_119, width: 7
  wire :rel_ldst_cl_lru_132_126, width: 7
  wire :rel_ldst_cl_lru_139_133, width: 7
  wire :rel_ldst_cl_lru_146_140, width: 7
  wire :rel_ldst_cl_lru_153_147, width: 7
  wire :rel_ldst_cl_lru_160_154, width: 7
  wire :rel_ldst_cl_lru_167_161, width: 7
  wire :rel_ldst_cl_lru_174_168, width: 7
  wire :rel_ldst_cl_lru_181_175, width: 7
  wire :rel_ldst_cl_lru_188_182, width: 7
  wire :rel_ldst_cl_lru_195_189, width: 7
  wire :rel_ldst_cl_lru_202_196, width: 7
  wire :rel_ldst_cl_lru_209_203, width: 7
  wire :rel_ldst_cl_lru_216_210, width: 7
  wire :rel_ldst_cl_lru_223_217, width: 7
  wire :rel_ldst_cl_lru_230_224, width: 7
  wire :rel_ldst_cl_lru_237_231, width: 7
  wire :rel_ldst_cl_lru_244_238, width: 7
  wire :rel_ldst_cl_lru_251_245, width: 7
  wire :rel_ldst_cl_lru_258_252, width: 7
  wire :rel_ldst_cl_lru_265_259, width: 7
  wire :rel_ldst_cl_lru_272_266, width: 7
  wire :rel_ldst_cl_lru_279_273, width: 7
  wire :rel_ldst_cl_lru_286_280, width: 7
  wire :rel_ldst_cl_lru_293_287, width: 7
  wire :rel_ldst_cl_lru_300_294, width: 7
  wire :rel_ldst_cl_lru_307_301, width: 7
  wire :rel_ldst_cl_lru_314_308, width: 7
  wire :rel_ldst_cl_lru_321_315, width: 7
  wire :rel_ldst_cl_lru_328_322, width: 7
  wire :rel_ldst_cl_lru_335_329, width: 7
  wire :rel_ldst_cl_lru_342_336, width: 7
  wire :rel_ldst_cl_lru_349_343, width: 7
  wire :rel_ldst_cl_lru_356_350, width: 7
  wire :rel_ldst_cl_lru_363_357, width: 7
  wire :rel_ldst_cl_lru_370_364, width: 7
  wire :rel_ldst_cl_lru_377_371, width: 7
  wire :rel_ldst_cl_lru_384_378, width: 7
  wire :rel_ldst_cl_lru_391_385, width: 7
  wire :rel_ldst_cl_lru_398_392, width: 7
  wire :rel_ldst_cl_lru_405_399, width: 7
  wire :rel_ldst_cl_lru_412_406, width: 7
  wire :rel_ldst_cl_lru_419_413, width: 7
  wire :rel_ldst_cl_lru_426_420, width: 7
  wire :rel_ldst_cl_lru_433_427, width: 7
  wire :rel_ldst_cl_lru_440_434, width: 7
  wire :rel_ldst_cl_lru_447_441, width: 7
  wire :congr_cl_lru_d_6_0, width: 7
  wire :congr_cl_lru_d_13_7, width: 7
  wire :congr_cl_lru_d_20_14, width: 7
  wire :congr_cl_lru_d_27_21, width: 7
  wire :congr_cl_lru_d_34_28, width: 7
  wire :congr_cl_lru_d_41_35, width: 7
  wire :congr_cl_lru_d_48_42, width: 7
  wire :congr_cl_lru_d_55_49, width: 7
  wire :congr_cl_lru_d_62_56, width: 7
  wire :congr_cl_lru_d_69_63, width: 7
  wire :congr_cl_lru_d_76_70, width: 7
  wire :congr_cl_lru_d_83_77, width: 7
  wire :congr_cl_lru_d_90_84, width: 7
  wire :congr_cl_lru_d_97_91, width: 7
  wire :congr_cl_lru_d_104_98, width: 7
  wire :congr_cl_lru_d_111_105, width: 7
  wire :congr_cl_lru_d_118_112, width: 7
  wire :congr_cl_lru_d_125_119, width: 7
  wire :congr_cl_lru_d_132_126, width: 7
  wire :congr_cl_lru_d_139_133, width: 7
  wire :congr_cl_lru_d_146_140, width: 7
  wire :congr_cl_lru_d_153_147, width: 7
  wire :congr_cl_lru_d_160_154, width: 7
  wire :congr_cl_lru_d_167_161, width: 7
  wire :congr_cl_lru_d_174_168, width: 7
  wire :congr_cl_lru_d_181_175, width: 7
  wire :congr_cl_lru_d_188_182, width: 7
  wire :congr_cl_lru_d_195_189, width: 7
  wire :congr_cl_lru_d_202_196, width: 7
  wire :congr_cl_lru_d_209_203, width: 7
  wire :congr_cl_lru_d_216_210, width: 7
  wire :congr_cl_lru_d_223_217, width: 7
  wire :congr_cl_lru_d_230_224, width: 7
  wire :congr_cl_lru_d_237_231, width: 7
  wire :congr_cl_lru_d_244_238, width: 7
  wire :congr_cl_lru_d_251_245, width: 7
  wire :congr_cl_lru_d_258_252, width: 7
  wire :congr_cl_lru_d_265_259, width: 7
  wire :congr_cl_lru_d_272_266, width: 7
  wire :congr_cl_lru_d_279_273, width: 7
  wire :congr_cl_lru_d_286_280, width: 7
  wire :congr_cl_lru_d_293_287, width: 7
  wire :congr_cl_lru_d_300_294, width: 7
  wire :congr_cl_lru_d_307_301, width: 7
  wire :congr_cl_lru_d_314_308, width: 7
  wire :congr_cl_lru_d_321_315, width: 7
  wire :congr_cl_lru_d_328_322, width: 7
  wire :congr_cl_lru_d_335_329, width: 7
  wire :congr_cl_lru_d_342_336, width: 7
  wire :congr_cl_lru_d_349_343, width: 7
  wire :congr_cl_lru_d_356_350, width: 7
  wire :congr_cl_lru_d_363_357, width: 7
  wire :congr_cl_lru_d_370_364, width: 7
  wire :congr_cl_lru_d_377_371, width: 7
  wire :congr_cl_lru_d_384_378, width: 7
  wire :congr_cl_lru_d_391_385, width: 7
  wire :congr_cl_lru_d_398_392, width: 7
  wire :congr_cl_lru_d_405_399, width: 7
  wire :congr_cl_lru_d_412_406, width: 7
  wire :congr_cl_lru_d_419_413, width: 7
  wire :congr_cl_lru_d_426_420, width: 7
  wire :congr_cl_lru_d_433_427, width: 7
  wire :congr_cl_lru_d_440_434, width: 7
  wire :congr_cl_lru_d_447_441, width: 7

  instance :congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_dout

  instance :congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :vd]
  port :gnd => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :gd]
  port :clk => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :clk]
  port :rst => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :rst]
  port :congr_cl_act_q => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :act]
  port :func_sl_force => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :mpw2_b]
  port :congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_scin => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :scin]
  port :congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_din => [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :din]
  port [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :scout] => :congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_scout
  port [:congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg, :dout] => :congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_dout

  instance :rel2_xucr2_rmt_reg, TriRlmregP26
  port :vdd => [:rel2_xucr2_rmt_reg, :vd]
  port :gnd => [:rel2_xucr2_rmt_reg, :gd]
  port :clk => [:rel2_xucr2_rmt_reg, :clk]
  port :rst => [:rel2_xucr2_rmt_reg, :rst]
  port :dcc_dir_stq1_stg_act => [:rel2_xucr2_rmt_reg, :act]
  port :func_sl_force => [:rel2_xucr2_rmt_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_xucr2_rmt_reg, :thold_b]
  port :d_mode_dc => [:rel2_xucr2_rmt_reg, :d_mode]
  port :sg_0 => [:rel2_xucr2_rmt_reg, :sg]
  port :delay_lclkr_dc => [:rel2_xucr2_rmt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_xucr2_rmt_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_xucr2_rmt_reg, :mpw2_b]
  port :rel2_xucr2_rmt_reg_scin => [:rel2_xucr2_rmt_reg, :scin]
  port :rel2_xucr2_rmt_d => [:rel2_xucr2_rmt_reg, :din]
  port [:rel2_xucr2_rmt_reg, :scout] => :rel2_xucr2_rmt_reg_scout
  port [:rel2_xucr2_rmt_reg, :dout] => :rel2_xucr2_rmt_q

  instance :spr_xucr0_wlk_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_wlk_reg, :vd]
  port :gnd => [:spr_xucr0_wlk_reg, :gd]
  port :clk => [:spr_xucr0_wlk_reg, :clk]
  port :rst => [:spr_xucr0_wlk_reg, :rst]
  port :tiup => [:spr_xucr0_wlk_reg, :act]
  port :func_sl_force => [:spr_xucr0_wlk_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_wlk_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_wlk_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_wlk_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_wlk_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_wlk_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_wlk_reg, :mpw2_b]
  port :spr_xucr0_wlk_reg_scin => [:spr_xucr0_wlk_reg, :scin]
  port :spr_xucr0_wlk_d => [:spr_xucr0_wlk_reg, :din]
  port [:spr_xucr0_wlk_reg, :scout] => :spr_xucr0_wlk_reg_scout
  port [:spr_xucr0_wlk_reg, :dout] => :spr_xucr0_wlk_q

  instance :lq_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:lq_congr_cl_lru_reg, :vd]
  port :gnd => [:lq_congr_cl_lru_reg, :gd]
  port :clk => [:lq_congr_cl_lru_reg, :clk]
  port :rst => [:lq_congr_cl_lru_reg, :rst]
  port :dcc_dir_ex4_stg_act => [:lq_congr_cl_lru_reg, :act]
  port :func_sl_force => [:lq_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:lq_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:lq_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:lq_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:lq_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq_congr_cl_lru_reg, :mpw2_b]
  port :lq_congr_cl_lru_reg_scin => [:lq_congr_cl_lru_reg, :scin]
  port :lq_congr_cl_lru_d => [:lq_congr_cl_lru_reg, :din]
  port [:lq_congr_cl_lru_reg, :scout] => :lq_congr_cl_lru_reg_scout
  port [:lq_congr_cl_lru_reg, :dout] => :lq_congr_cl_lru_q

  instance :ldst_hit_vector_reg, TriRlmregP16
  port :vdd => [:ldst_hit_vector_reg, :vd]
  port :gnd => [:ldst_hit_vector_reg, :gd]
  port :clk => [:ldst_hit_vector_reg, :clk]
  port :rst => [:ldst_hit_vector_reg, :rst]
  port :dcc_dir_ex4_stg_act => [:ldst_hit_vector_reg, :act]
  port :func_sl_force => [:ldst_hit_vector_reg, :force_t]
  port :func_sl_thold_0_b => [:ldst_hit_vector_reg, :thold_b]
  port :d_mode_dc => [:ldst_hit_vector_reg, :d_mode]
  port :sg_0 => [:ldst_hit_vector_reg, :sg]
  port :delay_lclkr_dc => [:ldst_hit_vector_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldst_hit_vector_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldst_hit_vector_reg, :mpw2_b]
  port :ldst_hit_vector_reg_scin => [:ldst_hit_vector_reg, :scin]
  port :ldst_hit_vector_d => [:ldst_hit_vector_reg, :din]
  port [:ldst_hit_vector_reg, :scout] => :ldst_hit_vector_reg_scout
  port [:ldst_hit_vector_reg, :dout] => :ldst_hit_vector_q

  instance :rel_congr_cl_lru_reg, TriRlmregP31
  port :vdd => [:rel_congr_cl_lru_reg, :vd]
  port :gnd => [:rel_congr_cl_lru_reg, :gd]
  port :clk => [:rel_congr_cl_lru_reg, :clk]
  port :rst => [:rel_congr_cl_lru_reg, :rst]
  port :dcc_dir_stq2_stg_act => [:rel_congr_cl_lru_reg, :act]
  port :func_sl_force => [:rel_congr_cl_lru_reg, :force_t]
  port :func_sl_thold_0_b => [:rel_congr_cl_lru_reg, :thold_b]
  port :d_mode_dc => [:rel_congr_cl_lru_reg, :d_mode]
  port :sg_0 => [:rel_congr_cl_lru_reg, :sg]
  port :delay_lclkr_dc => [:rel_congr_cl_lru_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel_congr_cl_lru_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel_congr_cl_lru_reg, :mpw2_b]
  port :rel_congr_cl_lru_reg_scin => [:rel_congr_cl_lru_reg, :scin]
  port :rel_congr_cl_lru_d => [:rel_congr_cl_lru_reg, :din]
  port [:rel_congr_cl_lru_reg, :scout] => :rel_congr_cl_lru_reg_scout
  port [:rel_congr_cl_lru_reg, :dout] => :rel_congr_cl_lru_q

  instance :ex3_congr_cl_reg, TriRlmregP3
  port :vdd => [:ex3_congr_cl_reg, :vd]
  port :gnd => [:ex3_congr_cl_reg, :gd]
  port :clk => [:ex3_congr_cl_reg, :clk]
  port :rst => [:ex3_congr_cl_reg, :rst]
  port :dcc_dir_ex2_stg_act => [:ex3_congr_cl_reg, :act]
  port :func_sl_force => [:ex3_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:ex3_congr_cl_reg, :d_mode]
  port :sg_0 => [:ex3_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:ex3_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_congr_cl_reg, :mpw2_b]
  port :ex3_congr_cl_reg_scin => [:ex3_congr_cl_reg, :scin]
  port :ex3_congr_cl_d => [:ex3_congr_cl_reg, :din]
  port [:ex3_congr_cl_reg, :scout] => :ex3_congr_cl_reg_scout
  port [:ex3_congr_cl_reg, :dout] => :ex3_congr_cl_q

  instance :ex4_congr_cl_reg, TriRlmregP3
  port :vdd => [:ex4_congr_cl_reg, :vd]
  port :gnd => [:ex4_congr_cl_reg, :gd]
  port :clk => [:ex4_congr_cl_reg, :clk]
  port :rst => [:ex4_congr_cl_reg, :rst]
  port :dcc_dir_ex3_stg_act => [:ex4_congr_cl_reg, :act]
  port :func_sl_force => [:ex4_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:ex4_congr_cl_reg, :d_mode]
  port :sg_0 => [:ex4_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:ex4_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_congr_cl_reg, :mpw2_b]
  port :ex4_congr_cl_reg_scin => [:ex4_congr_cl_reg, :scin]
  port :ex4_congr_cl_d => [:ex4_congr_cl_reg, :din]
  port [:ex4_congr_cl_reg, :scout] => :ex4_congr_cl_reg_scout
  port [:ex4_congr_cl_reg, :dout] => :ex4_congr_cl_q

  instance :ex5_congr_cl_reg, TriRlmregP3
  port :vdd => [:ex5_congr_cl_reg, :vd]
  port :gnd => [:ex5_congr_cl_reg, :gd]
  port :clk => [:ex5_congr_cl_reg, :clk]
  port :rst => [:ex5_congr_cl_reg, :rst]
  port :dcc_dir_ex4_stg_act => [:ex5_congr_cl_reg, :act]
  port :func_sl_force => [:ex5_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:ex5_congr_cl_reg, :d_mode]
  port :sg_0 => [:ex5_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:ex5_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_congr_cl_reg, :mpw2_b]
  port :ex5_congr_cl_reg_scin => [:ex5_congr_cl_reg, :scin]
  port :ex5_congr_cl_d => [:ex5_congr_cl_reg, :din]
  port [:ex5_congr_cl_reg, :scout] => :ex5_congr_cl_reg_scout
  port [:ex5_congr_cl_reg, :dout] => :ex5_congr_cl_q

  instance :ex6_congr_cl_reg, TriRlmregP3
  port :vdd => [:ex6_congr_cl_reg, :vd]
  port :gnd => [:ex6_congr_cl_reg, :gd]
  port :clk => [:ex6_congr_cl_reg, :clk]
  port :rst => [:ex6_congr_cl_reg, :rst]
  port :dcc_dir_ex5_stg_act => [:ex6_congr_cl_reg, :act]
  port :func_sl_force => [:ex6_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:ex6_congr_cl_reg, :d_mode]
  port :sg_0 => [:ex6_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:ex6_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_congr_cl_reg, :mpw2_b]
  port :ex6_congr_cl_reg_scin => [:ex6_congr_cl_reg, :scin]
  port :ex6_congr_cl_d => [:ex6_congr_cl_reg, :din]
  port [:ex6_congr_cl_reg, :scout] => :ex6_congr_cl_reg_scout
  port [:ex6_congr_cl_reg, :dout] => :ex6_congr_cl_q

  instance :stq2_congr_cl_reg, TriRlmregP3
  port :vdd => [:stq2_congr_cl_reg, :vd]
  port :gnd => [:stq2_congr_cl_reg, :gd]
  port :clk => [:stq2_congr_cl_reg, :clk]
  port :rst => [:stq2_congr_cl_reg, :rst]
  port :dcc_dir_stq1_stg_act => [:stq2_congr_cl_reg, :act]
  port :func_sl_force => [:stq2_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:stq2_congr_cl_reg, :d_mode]
  port :sg_0 => [:stq2_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:stq2_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_congr_cl_reg, :mpw2_b]
  port :stq2_congr_cl_reg_scin => [:stq2_congr_cl_reg, :scin]
  port :stq2_congr_cl_d => [:stq2_congr_cl_reg, :din]
  port [:stq2_congr_cl_reg, :scout] => :stq2_congr_cl_reg_scout
  port [:stq2_congr_cl_reg, :dout] => :stq2_congr_cl_q

  instance :stq3_congr_cl_reg, TriRlmregP3
  port :vdd => [:stq3_congr_cl_reg, :vd]
  port :gnd => [:stq3_congr_cl_reg, :gd]
  port :clk => [:stq3_congr_cl_reg, :clk]
  port :rst => [:stq3_congr_cl_reg, :rst]
  port :dcc_dir_stq2_stg_act => [:stq3_congr_cl_reg, :act]
  port :func_sl_force => [:stq3_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:stq3_congr_cl_reg, :d_mode]
  port :sg_0 => [:stq3_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:stq3_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_congr_cl_reg, :mpw2_b]
  port :stq3_congr_cl_reg_scin => [:stq3_congr_cl_reg, :scin]
  port :stq3_congr_cl_d => [:stq3_congr_cl_reg, :din]
  port [:stq3_congr_cl_reg, :scout] => :stq3_congr_cl_reg_scout
  port [:stq3_congr_cl_reg, :dout] => :stq3_congr_cl_q

  instance :stq4_congr_cl_reg, TriRlmregP3
  port :vdd => [:stq4_congr_cl_reg, :vd]
  port :gnd => [:stq4_congr_cl_reg, :gd]
  port :clk => [:stq4_congr_cl_reg, :clk]
  port :rst => [:stq4_congr_cl_reg, :rst]
  port :dcc_dir_stq3_stg_act => [:stq4_congr_cl_reg, :act]
  port :func_sl_force => [:stq4_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:stq4_congr_cl_reg, :d_mode]
  port :sg_0 => [:stq4_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:stq4_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_congr_cl_reg, :mpw2_b]
  port :stq4_congr_cl_reg_scin => [:stq4_congr_cl_reg, :scin]
  port :stq4_congr_cl_d => [:stq4_congr_cl_reg, :din]
  port [:stq4_congr_cl_reg, :scout] => :stq4_congr_cl_reg_scout
  port [:stq4_congr_cl_reg, :dout] => :stq4_congr_cl_q

  instance :congr_cl_stq2_ex5_cmp_reg, TriRlmlatchP
  port :vdd => [:congr_cl_stq2_ex5_cmp_reg, :vd]
  port :gnd => [:congr_cl_stq2_ex5_cmp_reg, :gd]
  port :clk => [:congr_cl_stq2_ex5_cmp_reg, :clk]
  port :rst => [:congr_cl_stq2_ex5_cmp_reg, :rst]
  port :dcc_dir_stq1_stg_act => [:congr_cl_stq2_ex5_cmp_reg, :act]
  port :func_sl_force => [:congr_cl_stq2_ex5_cmp_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_stq2_ex5_cmp_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_stq2_ex5_cmp_reg, :d_mode]
  port :sg_0 => [:congr_cl_stq2_ex5_cmp_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_stq2_ex5_cmp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_stq2_ex5_cmp_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_stq2_ex5_cmp_reg, :mpw2_b]
  port :congr_cl_stq2_ex5_cmp_reg_scin => [:congr_cl_stq2_ex5_cmp_reg, :scin]
  port :congr_cl_stq2_ex5_cmp_d => [:congr_cl_stq2_ex5_cmp_reg, :din]
  port [:congr_cl_stq2_ex5_cmp_reg, :scout] => :congr_cl_stq2_ex5_cmp_reg_scout
  port [:congr_cl_stq2_ex5_cmp_reg, :dout] => :congr_cl_stq2_ex5_cmp_q

  instance :congr_cl_stq2_ex6_cmp_reg, TriRlmlatchP
  port :vdd => [:congr_cl_stq2_ex6_cmp_reg, :vd]
  port :gnd => [:congr_cl_stq2_ex6_cmp_reg, :gd]
  port :clk => [:congr_cl_stq2_ex6_cmp_reg, :clk]
  port :rst => [:congr_cl_stq2_ex6_cmp_reg, :rst]
  port :dcc_dir_stq1_stg_act => [:congr_cl_stq2_ex6_cmp_reg, :act]
  port :func_sl_force => [:congr_cl_stq2_ex6_cmp_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_stq2_ex6_cmp_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_stq2_ex6_cmp_reg, :d_mode]
  port :sg_0 => [:congr_cl_stq2_ex6_cmp_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_stq2_ex6_cmp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_stq2_ex6_cmp_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_stq2_ex6_cmp_reg, :mpw2_b]
  port :congr_cl_stq2_ex6_cmp_reg_scin => [:congr_cl_stq2_ex6_cmp_reg, :scin]
  port :congr_cl_stq2_ex6_cmp_d => [:congr_cl_stq2_ex6_cmp_reg, :din]
  port [:congr_cl_stq2_ex6_cmp_reg, :scout] => :congr_cl_stq2_ex6_cmp_reg_scout
  port [:congr_cl_stq2_ex6_cmp_reg, :dout] => :congr_cl_stq2_ex6_cmp_q

  instance :congr_cl_stq2_stq3_cmp_reg, TriRlmlatchP
  port :vdd => [:congr_cl_stq2_stq3_cmp_reg, :vd]
  port :gnd => [:congr_cl_stq2_stq3_cmp_reg, :gd]
  port :clk => [:congr_cl_stq2_stq3_cmp_reg, :clk]
  port :rst => [:congr_cl_stq2_stq3_cmp_reg, :rst]
  port :dcc_dir_stq1_stg_act => [:congr_cl_stq2_stq3_cmp_reg, :act]
  port :func_sl_force => [:congr_cl_stq2_stq3_cmp_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_stq2_stq3_cmp_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_stq2_stq3_cmp_reg, :d_mode]
  port :sg_0 => [:congr_cl_stq2_stq3_cmp_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_stq2_stq3_cmp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_stq2_stq3_cmp_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_stq2_stq3_cmp_reg, :mpw2_b]
  port :congr_cl_stq2_stq3_cmp_reg_scin => [:congr_cl_stq2_stq3_cmp_reg, :scin]
  port :congr_cl_stq2_stq3_cmp_d => [:congr_cl_stq2_stq3_cmp_reg, :din]
  port [:congr_cl_stq2_stq3_cmp_reg, :scout] => :congr_cl_stq2_stq3_cmp_reg_scout
  port [:congr_cl_stq2_stq3_cmp_reg, :dout] => :congr_cl_stq2_stq3_cmp_q

  instance :congr_cl_stq2_stq4_cmp_reg, TriRlmlatchP
  port :vdd => [:congr_cl_stq2_stq4_cmp_reg, :vd]
  port :gnd => [:congr_cl_stq2_stq4_cmp_reg, :gd]
  port :clk => [:congr_cl_stq2_stq4_cmp_reg, :clk]
  port :rst => [:congr_cl_stq2_stq4_cmp_reg, :rst]
  port :dcc_dir_stq1_stg_act => [:congr_cl_stq2_stq4_cmp_reg, :act]
  port :func_sl_force => [:congr_cl_stq2_stq4_cmp_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_stq2_stq4_cmp_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_stq2_stq4_cmp_reg, :d_mode]
  port :sg_0 => [:congr_cl_stq2_stq4_cmp_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_stq2_stq4_cmp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_stq2_stq4_cmp_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_stq2_stq4_cmp_reg, :mpw2_b]
  port :congr_cl_stq2_stq4_cmp_reg_scin => [:congr_cl_stq2_stq4_cmp_reg, :scin]
  port :congr_cl_stq2_stq4_cmp_d => [:congr_cl_stq2_stq4_cmp_reg, :din]
  port [:congr_cl_stq2_stq4_cmp_reg, :scout] => :congr_cl_stq2_stq4_cmp_reg_scout
  port [:congr_cl_stq2_stq4_cmp_reg, :dout] => :congr_cl_stq2_stq4_cmp_q

  instance :congr_cl_ex4_ex5_cmp_reg, TriRlmlatchP
  port :vdd => [:congr_cl_ex4_ex5_cmp_reg, :vd]
  port :gnd => [:congr_cl_ex4_ex5_cmp_reg, :gd]
  port :clk => [:congr_cl_ex4_ex5_cmp_reg, :clk]
  port :rst => [:congr_cl_ex4_ex5_cmp_reg, :rst]
  port :dcc_dir_ex3_stg_act => [:congr_cl_ex4_ex5_cmp_reg, :act]
  port :func_sl_force => [:congr_cl_ex4_ex5_cmp_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_ex4_ex5_cmp_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_ex4_ex5_cmp_reg, :d_mode]
  port :sg_0 => [:congr_cl_ex4_ex5_cmp_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_ex4_ex5_cmp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_ex4_ex5_cmp_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_ex4_ex5_cmp_reg, :mpw2_b]
  port :congr_cl_ex4_ex5_cmp_reg_scin => [:congr_cl_ex4_ex5_cmp_reg, :scin]
  port :congr_cl_ex4_ex5_cmp_d => [:congr_cl_ex4_ex5_cmp_reg, :din]
  port [:congr_cl_ex4_ex5_cmp_reg, :scout] => :congr_cl_ex4_ex5_cmp_reg_scout
  port [:congr_cl_ex4_ex5_cmp_reg, :dout] => :congr_cl_ex4_ex5_cmp_q

  instance :congr_cl_ex4_ex6_cmp_reg, TriRlmlatchP
  port :vdd => [:congr_cl_ex4_ex6_cmp_reg, :vd]
  port :gnd => [:congr_cl_ex4_ex6_cmp_reg, :gd]
  port :clk => [:congr_cl_ex4_ex6_cmp_reg, :clk]
  port :rst => [:congr_cl_ex4_ex6_cmp_reg, :rst]
  port :dcc_dir_ex3_stg_act => [:congr_cl_ex4_ex6_cmp_reg, :act]
  port :func_sl_force => [:congr_cl_ex4_ex6_cmp_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_ex4_ex6_cmp_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_ex4_ex6_cmp_reg, :d_mode]
  port :sg_0 => [:congr_cl_ex4_ex6_cmp_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_ex4_ex6_cmp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_ex4_ex6_cmp_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_ex4_ex6_cmp_reg, :mpw2_b]
  port :congr_cl_ex4_ex6_cmp_reg_scin => [:congr_cl_ex4_ex6_cmp_reg, :scin]
  port :congr_cl_ex4_ex6_cmp_d => [:congr_cl_ex4_ex6_cmp_reg, :din]
  port [:congr_cl_ex4_ex6_cmp_reg, :scout] => :congr_cl_ex4_ex6_cmp_reg_scout
  port [:congr_cl_ex4_ex6_cmp_reg, :dout] => :congr_cl_ex4_ex6_cmp_q

  instance :congr_cl_ex4_stq3_cmp_reg, TriRlmlatchP
  port :vdd => [:congr_cl_ex4_stq3_cmp_reg, :vd]
  port :gnd => [:congr_cl_ex4_stq3_cmp_reg, :gd]
  port :clk => [:congr_cl_ex4_stq3_cmp_reg, :clk]
  port :rst => [:congr_cl_ex4_stq3_cmp_reg, :rst]
  port :dcc_dir_ex3_stg_act => [:congr_cl_ex4_stq3_cmp_reg, :act]
  port :func_sl_force => [:congr_cl_ex4_stq3_cmp_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_ex4_stq3_cmp_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_ex4_stq3_cmp_reg, :d_mode]
  port :sg_0 => [:congr_cl_ex4_stq3_cmp_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_ex4_stq3_cmp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_ex4_stq3_cmp_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_ex4_stq3_cmp_reg, :mpw2_b]
  port :congr_cl_ex4_stq3_cmp_reg_scin => [:congr_cl_ex4_stq3_cmp_reg, :scin]
  port :congr_cl_ex4_stq3_cmp_d => [:congr_cl_ex4_stq3_cmp_reg, :din]
  port [:congr_cl_ex4_stq3_cmp_reg, :scout] => :congr_cl_ex4_stq3_cmp_reg_scout
  port [:congr_cl_ex4_stq3_cmp_reg, :dout] => :congr_cl_ex4_stq3_cmp_q

  instance :congr_cl_ex4_stq4_cmp_reg, TriRlmlatchP
  port :vdd => [:congr_cl_ex4_stq4_cmp_reg, :vd]
  port :gnd => [:congr_cl_ex4_stq4_cmp_reg, :gd]
  port :clk => [:congr_cl_ex4_stq4_cmp_reg, :clk]
  port :rst => [:congr_cl_ex4_stq4_cmp_reg, :rst]
  port :dcc_dir_ex3_stg_act => [:congr_cl_ex4_stq4_cmp_reg, :act]
  port :func_sl_force => [:congr_cl_ex4_stq4_cmp_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_ex4_stq4_cmp_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_ex4_stq4_cmp_reg, :d_mode]
  port :sg_0 => [:congr_cl_ex4_stq4_cmp_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_ex4_stq4_cmp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_ex4_stq4_cmp_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_ex4_stq4_cmp_reg, :mpw2_b]
  port :congr_cl_ex4_stq4_cmp_reg_scin => [:congr_cl_ex4_stq4_cmp_reg, :scin]
  port :congr_cl_ex4_stq4_cmp_d => [:congr_cl_ex4_stq4_cmp_reg, :din]
  port [:congr_cl_ex4_stq4_cmp_reg, :scout] => :congr_cl_ex4_stq4_cmp_reg_scout
  port [:congr_cl_ex4_stq4_cmp_reg, :dout] => :congr_cl_ex4_stq4_cmp_q

  instance :ex6_lru_upd_reg, TriRlmregP31
  port :vdd => [:ex6_lru_upd_reg, :vd]
  port :gnd => [:ex6_lru_upd_reg, :gd]
  port :clk => [:ex6_lru_upd_reg, :clk]
  port :rst => [:ex6_lru_upd_reg, :rst]
  port :dcc_dir_ex5_stg_act => [:ex6_lru_upd_reg, :act]
  port :func_sl_force => [:ex6_lru_upd_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_lru_upd_reg, :thold_b]
  port :d_mode_dc => [:ex6_lru_upd_reg, :d_mode]
  port :sg_0 => [:ex6_lru_upd_reg, :sg]
  port :delay_lclkr_dc => [:ex6_lru_upd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_lru_upd_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_lru_upd_reg, :mpw2_b]
  port :ex6_lru_upd_reg_scin => [:ex6_lru_upd_reg, :scin]
  port :ex6_lru_upd_d => [:ex6_lru_upd_reg, :din]
  port [:ex6_lru_upd_reg, :scout] => :ex6_lru_upd_reg_scout
  port [:ex6_lru_upd_reg, :dout] => :ex6_lru_upd_q

  instance :rel2_clr_stg_val_reg, TriRlmlatchP
  port :vdd => [:rel2_clr_stg_val_reg, :vd]
  port :gnd => [:rel2_clr_stg_val_reg, :gd]
  port :clk => [:rel2_clr_stg_val_reg, :clk]
  port :rst => [:rel2_clr_stg_val_reg, :rst]
  port :tiup => [:rel2_clr_stg_val_reg, :act]
  port :func_sl_force => [:rel2_clr_stg_val_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_clr_stg_val_reg, :thold_b]
  port :d_mode_dc => [:rel2_clr_stg_val_reg, :d_mode]
  port :sg_0 => [:rel2_clr_stg_val_reg, :sg]
  port :delay_lclkr_dc => [:rel2_clr_stg_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_clr_stg_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_clr_stg_val_reg, :mpw2_b]
  port :rel2_clr_stg_val_reg_scin => [:rel2_clr_stg_val_reg, :scin]
  port :rel2_clr_stg_val_d => [:rel2_clr_stg_val_reg, :din]
  port [:rel2_clr_stg_val_reg, :scout] => :rel2_clr_stg_val_reg_scout
  port [:rel2_clr_stg_val_reg, :dout] => :rel2_clr_stg_val_q

  instance :rel3_clr_stg_val_reg, TriRlmlatchP
  port :vdd => [:rel3_clr_stg_val_reg, :vd]
  port :gnd => [:rel3_clr_stg_val_reg, :gd]
  port :clk => [:rel3_clr_stg_val_reg, :clk]
  port :rst => [:rel3_clr_stg_val_reg, :rst]
  port :tiup => [:rel3_clr_stg_val_reg, :act]
  port :func_sl_force => [:rel3_clr_stg_val_reg, :force_t]
  port :func_sl_thold_0_b => [:rel3_clr_stg_val_reg, :thold_b]
  port :d_mode_dc => [:rel3_clr_stg_val_reg, :d_mode]
  port :sg_0 => [:rel3_clr_stg_val_reg, :sg]
  port :delay_lclkr_dc => [:rel3_clr_stg_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel3_clr_stg_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel3_clr_stg_val_reg, :mpw2_b]
  port :rel3_clr_stg_val_reg_scin => [:rel3_clr_stg_val_reg, :scin]
  port :rel3_clr_stg_val_d => [:rel3_clr_stg_val_reg, :din]
  port [:rel3_clr_stg_val_reg, :scout] => :rel3_clr_stg_val_reg_scout
  port [:rel3_clr_stg_val_reg, :dout] => :rel3_clr_stg_val_q

  instance :rel2_data_stg_val_reg, TriRlmlatchP
  port :vdd => [:rel2_data_stg_val_reg, :vd]
  port :gnd => [:rel2_data_stg_val_reg, :gd]
  port :clk => [:rel2_data_stg_val_reg, :clk]
  port :rst => [:rel2_data_stg_val_reg, :rst]
  port :tiup => [:rel2_data_stg_val_reg, :act]
  port :func_sl_force => [:rel2_data_stg_val_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_data_stg_val_reg, :thold_b]
  port :d_mode_dc => [:rel2_data_stg_val_reg, :d_mode]
  port :sg_0 => [:rel2_data_stg_val_reg, :sg]
  port :delay_lclkr_dc => [:rel2_data_stg_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_data_stg_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_data_stg_val_reg, :mpw2_b]
  port :rel2_data_stg_val_reg_scin => [:rel2_data_stg_val_reg, :scin]
  port :rel2_data_stg_val_d => [:rel2_data_stg_val_reg, :din]
  port [:rel2_data_stg_val_reg, :scout] => :rel2_data_stg_val_reg_scout
  port [:rel2_data_stg_val_reg, :dout] => :rel2_data_stg_val_q

  instance :rel3_data_stg_val_reg, TriRlmlatchP
  port :vdd => [:rel3_data_stg_val_reg, :vd]
  port :gnd => [:rel3_data_stg_val_reg, :gd]
  port :clk => [:rel3_data_stg_val_reg, :clk]
  port :rst => [:rel3_data_stg_val_reg, :rst]
  port :tiup => [:rel3_data_stg_val_reg, :act]
  port :func_sl_force => [:rel3_data_stg_val_reg, :force_t]
  port :func_sl_thold_0_b => [:rel3_data_stg_val_reg, :thold_b]
  port :d_mode_dc => [:rel3_data_stg_val_reg, :d_mode]
  port :sg_0 => [:rel3_data_stg_val_reg, :sg]
  port :delay_lclkr_dc => [:rel3_data_stg_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel3_data_stg_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel3_data_stg_val_reg, :mpw2_b]
  port :rel3_data_stg_val_reg_scin => [:rel3_data_stg_val_reg, :scin]
  port :rel3_data_stg_val_d => [:rel3_data_stg_val_reg, :din]
  port [:rel3_data_stg_val_reg, :scout] => :rel3_data_stg_val_reg_scout
  port [:rel3_data_stg_val_reg, :dout] => :rel3_data_stg_val_q

  instance :ex4_c_acc_reg, TriRlmlatchP
  port :vdd => [:ex4_c_acc_reg, :vd]
  port :gnd => [:ex4_c_acc_reg, :gd]
  port :clk => [:ex4_c_acc_reg, :clk]
  port :rst => [:ex4_c_acc_reg, :rst]
  port :tiup => [:ex4_c_acc_reg, :act]
  port :func_sl_force => [:ex4_c_acc_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_c_acc_reg, :thold_b]
  port :d_mode_dc => [:ex4_c_acc_reg, :d_mode]
  port :sg_0 => [:ex4_c_acc_reg, :sg]
  port :delay_lclkr_dc => [:ex4_c_acc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_c_acc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_c_acc_reg, :mpw2_b]
  port :ex4_c_acc_reg_scin => [:ex4_c_acc_reg, :scin]
  port :ex4_c_acc_d => [:ex4_c_acc_reg, :din]
  port [:ex4_c_acc_reg, :scout] => :ex4_c_acc_reg_scout
  port [:ex4_c_acc_reg, :dout] => :ex4_c_acc_q

  instance :ex5_c_acc_reg, TriRlmlatchP
  port :vdd => [:ex5_c_acc_reg, :vd]
  port :gnd => [:ex5_c_acc_reg, :gd]
  port :clk => [:ex5_c_acc_reg, :clk]
  port :rst => [:ex5_c_acc_reg, :rst]
  port :tiup => [:ex5_c_acc_reg, :act]
  port :func_sl_force => [:ex5_c_acc_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_c_acc_reg, :thold_b]
  port :d_mode_dc => [:ex5_c_acc_reg, :d_mode]
  port :sg_0 => [:ex5_c_acc_reg, :sg]
  port :delay_lclkr_dc => [:ex5_c_acc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_c_acc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_c_acc_reg, :mpw2_b]
  port :ex5_c_acc_reg_scin => [:ex5_c_acc_reg, :scin]
  port :ex5_c_acc_d => [:ex5_c_acc_reg, :din]
  port [:ex5_c_acc_reg, :scout] => :ex5_c_acc_reg_scout
  port [:ex5_c_acc_reg, :dout] => :ex5_c_acc_q

  instance :ex6_c_acc_reg, TriRlmlatchP
  port :vdd => [:ex6_c_acc_reg, :vd]
  port :gnd => [:ex6_c_acc_reg, :gd]
  port :clk => [:ex6_c_acc_reg, :clk]
  port :rst => [:ex6_c_acc_reg, :rst]
  port :tiup => [:ex6_c_acc_reg, :act]
  port :func_sl_force => [:ex6_c_acc_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_c_acc_reg, :thold_b]
  port :d_mode_dc => [:ex6_c_acc_reg, :d_mode]
  port :sg_0 => [:ex6_c_acc_reg, :sg]
  port :delay_lclkr_dc => [:ex6_c_acc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_c_acc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_c_acc_reg, :mpw2_b]
  port :ex6_c_acc_reg_scin => [:ex6_c_acc_reg, :scin]
  port :ex6_c_acc_d => [:ex6_c_acc_reg, :din]
  port [:ex6_c_acc_reg, :scout] => :ex6_c_acc_reg_scout
  port [:ex6_c_acc_reg, :dout] => :ex6_c_acc_q

  instance :stq4_val_wen_reg, TriRlmlatchP
  port :vdd => [:stq4_val_wen_reg, :vd]
  port :gnd => [:stq4_val_wen_reg, :gd]
  port :clk => [:stq4_val_wen_reg, :clk]
  port :rst => [:stq4_val_wen_reg, :rst]
  port :tiup => [:stq4_val_wen_reg, :act]
  port :func_sl_force => [:stq4_val_wen_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_val_wen_reg, :thold_b]
  port :d_mode_dc => [:stq4_val_wen_reg, :d_mode]
  port :sg_0 => [:stq4_val_wen_reg, :sg]
  port :delay_lclkr_dc => [:stq4_val_wen_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_val_wen_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_val_wen_reg, :mpw2_b]
  port :stq4_val_wen_reg_scin => [:stq4_val_wen_reg, :scin]
  port :stq4_val_wen_d => [:stq4_val_wen_reg, :din]
  port [:stq4_val_wen_reg, :scout] => :stq4_val_wen_reg_scout
  port [:stq4_val_wen_reg, :dout] => :stq4_val_wen_q

  instance :stq4_lru_upd_reg, TriRlmregP31
  port :vdd => [:stq4_lru_upd_reg, :vd]
  port :gnd => [:stq4_lru_upd_reg, :gd]
  port :clk => [:stq4_lru_upd_reg, :clk]
  port :rst => [:stq4_lru_upd_reg, :rst]
  port :dcc_dir_stq3_stg_act => [:stq4_lru_upd_reg, :act]
  port :func_sl_force => [:stq4_lru_upd_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_lru_upd_reg, :thold_b]
  port :d_mode_dc => [:stq4_lru_upd_reg, :d_mode]
  port :sg_0 => [:stq4_lru_upd_reg, :sg]
  port :delay_lclkr_dc => [:stq4_lru_upd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_lru_upd_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_lru_upd_reg, :mpw2_b]
  port :stq4_lru_upd_reg_scin => [:stq4_lru_upd_reg, :scin]
  port :stq4_lru_upd_d => [:stq4_lru_upd_reg, :din]
  port [:stq4_lru_upd_reg, :scout] => :stq4_lru_upd_reg_scout
  port [:stq4_lru_upd_reg, :dout] => :stq4_lru_upd_q

  instance :rel2_rel_tag_reg, TriRlmregP14
  port :vdd => [:rel2_rel_tag_reg, :vd]
  port :gnd => [:rel2_rel_tag_reg, :gd]
  port :clk => [:rel2_rel_tag_reg, :clk]
  port :rst => [:rel2_rel_tag_reg, :rst]
  port :dcc_dir_stq1_stg_act => [:rel2_rel_tag_reg, :act]
  port :func_sl_force => [:rel2_rel_tag_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_rel_tag_reg, :thold_b]
  port :d_mode_dc => [:rel2_rel_tag_reg, :d_mode]
  port :sg_0 => [:rel2_rel_tag_reg, :sg]
  port :delay_lclkr_dc => [:rel2_rel_tag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_rel_tag_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_rel_tag_reg, :mpw2_b]
  port :rel2_rel_tag_reg_scin => [:rel2_rel_tag_reg, :scin]
  port :rel2_rel_tag_d => [:rel2_rel_tag_reg, :din]
  port [:rel2_rel_tag_reg, :scout] => :rel2_rel_tag_reg_scout
  port [:rel2_rel_tag_reg, :dout] => :rel2_rel_tag_q

  instance :rel3_rel_tag_reg, TriRlmregP14
  port :vdd => [:rel3_rel_tag_reg, :vd]
  port :gnd => [:rel3_rel_tag_reg, :gd]
  port :clk => [:rel3_rel_tag_reg, :clk]
  port :rst => [:rel3_rel_tag_reg, :rst]
  port :dcc_dir_stq2_stg_act => [:rel3_rel_tag_reg, :act]
  port :func_sl_force => [:rel3_rel_tag_reg, :force_t]
  port :func_sl_thold_0_b => [:rel3_rel_tag_reg, :thold_b]
  port :d_mode_dc => [:rel3_rel_tag_reg, :d_mode]
  port :sg_0 => [:rel3_rel_tag_reg, :sg]
  port :delay_lclkr_dc => [:rel3_rel_tag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel3_rel_tag_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel3_rel_tag_reg, :mpw2_b]
  port :rel3_rel_tag_reg_scin => [:rel3_rel_tag_reg, :scin]
  port :rel3_rel_tag_d => [:rel3_rel_tag_reg, :din]
  port [:rel3_rel_tag_reg, :scout] => :rel3_rel_tag_reg_scout
  port [:rel3_rel_tag_reg, :dout] => :rel3_rel_tag_q

  instance :rel2_set_stg_val_reg, TriRlmlatchP
  port :vdd => [:rel2_set_stg_val_reg, :vd]
  port :gnd => [:rel2_set_stg_val_reg, :gd]
  port :clk => [:rel2_set_stg_val_reg, :clk]
  port :rst => [:rel2_set_stg_val_reg, :rst]
  port :tiup => [:rel2_set_stg_val_reg, :act]
  port :func_sl_force => [:rel2_set_stg_val_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_set_stg_val_reg, :thold_b]
  port :d_mode_dc => [:rel2_set_stg_val_reg, :d_mode]
  port :sg_0 => [:rel2_set_stg_val_reg, :sg]
  port :delay_lclkr_dc => [:rel2_set_stg_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_set_stg_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_set_stg_val_reg, :mpw2_b]
  port :rel2_set_stg_val_reg_scin => [:rel2_set_stg_val_reg, :scin]
  port :rel2_set_stg_val_d => [:rel2_set_stg_val_reg, :din]
  port [:rel2_set_stg_val_reg, :scout] => :rel2_set_stg_val_reg_scout
  port [:rel2_set_stg_val_reg, :dout] => :rel2_set_stg_val_q

  instance :rel3_set_stg_val_reg, TriRlmlatchP
  port :vdd => [:rel3_set_stg_val_reg, :vd]
  port :gnd => [:rel3_set_stg_val_reg, :gd]
  port :clk => [:rel3_set_stg_val_reg, :clk]
  port :rst => [:rel3_set_stg_val_reg, :rst]
  port :tiup => [:rel3_set_stg_val_reg, :act]
  port :func_sl_force => [:rel3_set_stg_val_reg, :force_t]
  port :func_sl_thold_0_b => [:rel3_set_stg_val_reg, :thold_b]
  port :d_mode_dc => [:rel3_set_stg_val_reg, :d_mode]
  port :sg_0 => [:rel3_set_stg_val_reg, :sg]
  port :delay_lclkr_dc => [:rel3_set_stg_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel3_set_stg_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel3_set_stg_val_reg, :mpw2_b]
  port :rel3_set_stg_val_reg_scin => [:rel3_set_stg_val_reg, :scin]
  port :rel3_set_stg_val_d => [:rel3_set_stg_val_reg, :din]
  port [:rel3_set_stg_val_reg, :scout] => :rel3_set_stg_val_reg_scout
  port [:rel3_set_stg_val_reg, :dout] => :rel3_set_stg_val_q

  instance :rel3_wlock_reg, TriRlmregP16
  port :vdd => [:rel3_wlock_reg, :vd]
  port :gnd => [:rel3_wlock_reg, :gd]
  port :clk => [:rel3_wlock_reg, :clk]
  port :rst => [:rel3_wlock_reg, :rst]
  port :tiup => [:rel3_wlock_reg, :act]
  port :func_sl_force => [:rel3_wlock_reg, :force_t]
  port :func_sl_thold_0_b => [:rel3_wlock_reg, :thold_b]
  port :d_mode_dc => [:rel3_wlock_reg, :d_mode]
  port :sg_0 => [:rel3_wlock_reg, :sg]
  port :delay_lclkr_dc => [:rel3_wlock_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel3_wlock_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel3_wlock_reg, :mpw2_b]
  port :rel3_wlock_reg_scin => [:rel3_wlock_reg, :scin]
  port :rel3_wlock_d => [:rel3_wlock_reg, :din]
  port [:rel3_wlock_reg, :scout] => :rel3_wlock_reg_scout
  port [:rel3_wlock_reg, :dout] => :rel3_wlock_q

  instance :reld_q_sel_reg, TriRlmregP16
  port :vdd => [:reld_q_sel_reg, :vd]
  port :gnd => [:reld_q_sel_reg, :gd]
  port :clk => [:reld_q_sel_reg, :clk]
  port :rst => [:reld_q_sel_reg, :rst]
  port :dcc_dir_stq2_stg_act => [:reld_q_sel_reg, :act]
  port :func_sl_force => [:reld_q_sel_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_sel_reg, :thold_b]
  port :d_mode_dc => [:reld_q_sel_reg, :d_mode]
  port :sg_0 => [:reld_q_sel_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_sel_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_sel_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_sel_reg, :mpw2_b]
  port :reld_q_sel_reg_scin => [:reld_q_sel_reg, :scin]
  port :reld_q_sel_d => [:reld_q_sel_reg, :din]
  port [:reld_q_sel_reg, :scout] => :reld_q_sel_reg_scout
  port [:reld_q_sel_reg, :dout] => :reld_q_sel_q

  instance :rel_way_qsel_reg, TriRlmregP16
  port :vdd => [:rel_way_qsel_reg, :vd]
  port :gnd => [:rel_way_qsel_reg, :gd]
  port :clk => [:rel_way_qsel_reg, :clk]
  port :rst => [:rel_way_qsel_reg, :rst]
  port :dcc_dir_stq2_stg_act => [:rel_way_qsel_reg, :act]
  port :func_sl_force => [:rel_way_qsel_reg, :force_t]
  port :func_sl_thold_0_b => [:rel_way_qsel_reg, :thold_b]
  port :d_mode_dc => [:rel_way_qsel_reg, :d_mode]
  port :sg_0 => [:rel_way_qsel_reg, :sg]
  port :delay_lclkr_dc => [:rel_way_qsel_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel_way_qsel_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel_way_qsel_reg, :mpw2_b]
  port :rel_way_qsel_reg_scin => [:rel_way_qsel_reg, :scin]
  port :rel_way_qsel_d => [:rel_way_qsel_reg, :din]
  port [:rel_way_qsel_reg, :scout] => :rel_way_qsel_reg_scout
  port [:rel_way_qsel_reg, :dout] => :rel_way_qsel_q

  instance :rel_val_qsel_reg, TriRlmlatchP
  port :vdd => [:rel_val_qsel_reg, :vd]
  port :gnd => [:rel_val_qsel_reg, :gd]
  port :clk => [:rel_val_qsel_reg, :clk]
  port :rst => [:rel_val_qsel_reg, :rst]
  port :dcc_dir_stq2_stg_act => [:rel_val_qsel_reg, :act]
  port :func_sl_force => [:rel_val_qsel_reg, :force_t]
  port :func_sl_thold_0_b => [:rel_val_qsel_reg, :thold_b]
  port :d_mode_dc => [:rel_val_qsel_reg, :d_mode]
  port :sg_0 => [:rel_val_qsel_reg, :sg]
  port :delay_lclkr_dc => [:rel_val_qsel_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel_val_qsel_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel_val_qsel_reg, :mpw2_b]
  port :rel_val_qsel_reg_scin => [:rel_val_qsel_reg, :scin]
  port :rel_val_qsel_d => [:rel_val_qsel_reg, :din]
  port [:rel_val_qsel_reg, :scout] => :rel_val_qsel_reg_scout
  port [:rel_val_qsel_reg, :dout] => :rel_val_qsel_q

  instance :rel4_dir_way_upd_reg, TriRlmregP16
  port :vdd => [:rel4_dir_way_upd_reg, :vd]
  port :gnd => [:rel4_dir_way_upd_reg, :gd]
  port :clk => [:rel4_dir_way_upd_reg, :clk]
  port :rst => [:rel4_dir_way_upd_reg, :rst]
  port :tiup => [:rel4_dir_way_upd_reg, :act]
  port :func_sl_force => [:rel4_dir_way_upd_reg, :force_t]
  port :func_sl_thold_0_b => [:rel4_dir_way_upd_reg, :thold_b]
  port :d_mode_dc => [:rel4_dir_way_upd_reg, :d_mode]
  port :sg_0 => [:rel4_dir_way_upd_reg, :sg]
  port :delay_lclkr_dc => [:rel4_dir_way_upd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel4_dir_way_upd_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel4_dir_way_upd_reg, :mpw2_b]
  port :rel4_dir_way_upd_reg_scin => [:rel4_dir_way_upd_reg, :scin]
  port :rel4_dir_way_upd_d => [:rel4_dir_way_upd_reg, :din]
  port [:rel4_dir_way_upd_reg, :scout] => :rel4_dir_way_upd_reg_scout
  port [:rel4_dir_way_upd_reg, :dout] => :rel4_dir_way_upd_q

  instance :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, TriRlmregP3
  port :vdd => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :vd]
  port :gnd => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :gd]
  port :clk => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :clk]
  port :rst => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :rst]
  port :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_act => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :act]
  port :func_sl_force => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :d_mode]
  port :sg_0 => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :mpw2_b]
  port :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_scin => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :scin]
  port :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_din => [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :din]
  port [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :scout] => :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_scout
  port [:reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg, :dout] => :reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_dout

  instance :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, TriRlmregP3
  port :vdd => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :vd]
  port :gnd => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :gd]
  port :clk => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :clk]
  port :rst => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :rst]
  port :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_act => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :act]
  port :func_sl_force => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :d_mode]
  port :sg_0 => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :mpw2_b]
  port :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_scin => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :scin]
  port :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_din => [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :din]
  port [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :scout] => :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_scout
  port [:reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg, :dout] => :reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_dout

  instance :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, TriRlmregP3
  port :vdd => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :vd]
  port :gnd => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :gd]
  port :clk => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :clk]
  port :rst => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :rst]
  port :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_act => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :act]
  port :func_sl_force => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :d_mode]
  port :sg_0 => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :mpw2_b]
  port :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_scin => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :scin]
  port :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_din => [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :din]
  port [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :scout] => :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_scout
  port [:reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg, :dout] => :reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_dout

  instance :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, TriRlmregP3
  port :vdd => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :vd]
  port :gnd => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :gd]
  port :clk => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :clk]
  port :rst => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :rst]
  port :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_act => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :act]
  port :func_sl_force => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :d_mode]
  port :sg_0 => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :mpw2_b]
  port :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_scin => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :scin]
  port :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_din => [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :din]
  port [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :scout] => :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_scout
  port [:reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg, :dout] => :reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_dout

  instance :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, TriRlmregP3
  port :vdd => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :vd]
  port :gnd => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :gd]
  port :clk => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :clk]
  port :rst => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :rst]
  port :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_act => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :act]
  port :func_sl_force => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :d_mode]
  port :sg_0 => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :mpw2_b]
  port :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_scin => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :scin]
  port :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_din => [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :din]
  port [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :scout] => :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_scout
  port [:reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg, :dout] => :reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_dout

  instance :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, TriRlmregP3
  port :vdd => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :vd]
  port :gnd => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :gd]
  port :clk => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :clk]
  port :rst => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :rst]
  port :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_act => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :act]
  port :func_sl_force => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :d_mode]
  port :sg_0 => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :mpw2_b]
  port :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_scin => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :scin]
  port :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_din => [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :din]
  port [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :scout] => :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_scout
  port [:reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg, :dout] => :reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_dout

  instance :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, TriRlmregP3
  port :vdd => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :vd]
  port :gnd => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :gd]
  port :clk => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :clk]
  port :rst => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :rst]
  port :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_act => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :act]
  port :func_sl_force => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :d_mode]
  port :sg_0 => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :mpw2_b]
  port :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_scin => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :scin]
  port :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_din => [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :din]
  port [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :scout] => :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_scout
  port [:reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg, :dout] => :reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_dout

  instance :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, TriRlmregP3
  port :vdd => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :vd]
  port :gnd => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :gd]
  port :clk => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :clk]
  port :rst => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :rst]
  port :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_act => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :act]
  port :func_sl_force => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :thold_b]
  port :d_mode_dc => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :d_mode]
  port :sg_0 => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :mpw2_b]
  port :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_scin => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :scin]
  port :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_din => [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :din]
  port [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :scout] => :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_scout
  port [:reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg, :dout] => :reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_dout

  instance :reld_q_way_reld_q_way_0_reld_q_way_reg, TriRlmregP16
  port :vdd => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :vd]
  port :gnd => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :gd]
  port :clk => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :clk]
  port :rst => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :rst]
  port :reld_q_way_reld_q_way_0_reld_q_way_reg_act => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :act]
  port :func_sl_force => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :thold_b]
  port :d_mode_dc => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :d_mode]
  port :sg_0 => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :mpw2_b]
  port :reld_q_way_reld_q_way_0_reld_q_way_reg_scin => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :scin]
  port :reld_q_way_reld_q_way_0_reld_q_way_reg_din => [:reld_q_way_reld_q_way_0_reld_q_way_reg, :din]
  port [:reld_q_way_reld_q_way_0_reld_q_way_reg, :scout] => :reld_q_way_reld_q_way_0_reld_q_way_reg_scout
  port [:reld_q_way_reld_q_way_0_reld_q_way_reg, :dout] => :reld_q_way_reld_q_way_0_reld_q_way_reg_dout

  instance :reld_q_way_reld_q_way_1_reld_q_way_reg, TriRlmregP16
  port :vdd => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :vd]
  port :gnd => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :gd]
  port :clk => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :clk]
  port :rst => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :rst]
  port :reld_q_way_reld_q_way_1_reld_q_way_reg_act => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :act]
  port :func_sl_force => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :thold_b]
  port :d_mode_dc => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :d_mode]
  port :sg_0 => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :mpw2_b]
  port :reld_q_way_reld_q_way_1_reld_q_way_reg_scin => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :scin]
  port :reld_q_way_reld_q_way_1_reld_q_way_reg_din => [:reld_q_way_reld_q_way_1_reld_q_way_reg, :din]
  port [:reld_q_way_reld_q_way_1_reld_q_way_reg, :scout] => :reld_q_way_reld_q_way_1_reld_q_way_reg_scout
  port [:reld_q_way_reld_q_way_1_reld_q_way_reg, :dout] => :reld_q_way_reld_q_way_1_reld_q_way_reg_dout

  instance :reld_q_way_reld_q_way_2_reld_q_way_reg, TriRlmregP16
  port :vdd => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :vd]
  port :gnd => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :gd]
  port :clk => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :clk]
  port :rst => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :rst]
  port :reld_q_way_reld_q_way_2_reld_q_way_reg_act => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :act]
  port :func_sl_force => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :thold_b]
  port :d_mode_dc => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :d_mode]
  port :sg_0 => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :mpw2_b]
  port :reld_q_way_reld_q_way_2_reld_q_way_reg_scin => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :scin]
  port :reld_q_way_reld_q_way_2_reld_q_way_reg_din => [:reld_q_way_reld_q_way_2_reld_q_way_reg, :din]
  port [:reld_q_way_reld_q_way_2_reld_q_way_reg, :scout] => :reld_q_way_reld_q_way_2_reld_q_way_reg_scout
  port [:reld_q_way_reld_q_way_2_reld_q_way_reg, :dout] => :reld_q_way_reld_q_way_2_reld_q_way_reg_dout

  instance :reld_q_way_reld_q_way_3_reld_q_way_reg, TriRlmregP16
  port :vdd => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :vd]
  port :gnd => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :gd]
  port :clk => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :clk]
  port :rst => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :rst]
  port :reld_q_way_reld_q_way_3_reld_q_way_reg_act => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :act]
  port :func_sl_force => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :thold_b]
  port :d_mode_dc => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :d_mode]
  port :sg_0 => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :mpw2_b]
  port :reld_q_way_reld_q_way_3_reld_q_way_reg_scin => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :scin]
  port :reld_q_way_reld_q_way_3_reld_q_way_reg_din => [:reld_q_way_reld_q_way_3_reld_q_way_reg, :din]
  port [:reld_q_way_reld_q_way_3_reld_q_way_reg, :scout] => :reld_q_way_reld_q_way_3_reld_q_way_reg_scout
  port [:reld_q_way_reld_q_way_3_reld_q_way_reg, :dout] => :reld_q_way_reld_q_way_3_reld_q_way_reg_dout

  instance :reld_q_way_reld_q_way_4_reld_q_way_reg, TriRlmregP16
  port :vdd => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :vd]
  port :gnd => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :gd]
  port :clk => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :clk]
  port :rst => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :rst]
  port :reld_q_way_reld_q_way_4_reld_q_way_reg_act => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :act]
  port :func_sl_force => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :thold_b]
  port :d_mode_dc => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :d_mode]
  port :sg_0 => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :mpw2_b]
  port :reld_q_way_reld_q_way_4_reld_q_way_reg_scin => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :scin]
  port :reld_q_way_reld_q_way_4_reld_q_way_reg_din => [:reld_q_way_reld_q_way_4_reld_q_way_reg, :din]
  port [:reld_q_way_reld_q_way_4_reld_q_way_reg, :scout] => :reld_q_way_reld_q_way_4_reld_q_way_reg_scout
  port [:reld_q_way_reld_q_way_4_reld_q_way_reg, :dout] => :reld_q_way_reld_q_way_4_reld_q_way_reg_dout

  instance :reld_q_way_reld_q_way_5_reld_q_way_reg, TriRlmregP16
  port :vdd => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :vd]
  port :gnd => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :gd]
  port :clk => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :clk]
  port :rst => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :rst]
  port :reld_q_way_reld_q_way_5_reld_q_way_reg_act => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :act]
  port :func_sl_force => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :thold_b]
  port :d_mode_dc => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :d_mode]
  port :sg_0 => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :mpw2_b]
  port :reld_q_way_reld_q_way_5_reld_q_way_reg_scin => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :scin]
  port :reld_q_way_reld_q_way_5_reld_q_way_reg_din => [:reld_q_way_reld_q_way_5_reld_q_way_reg, :din]
  port [:reld_q_way_reld_q_way_5_reld_q_way_reg, :scout] => :reld_q_way_reld_q_way_5_reld_q_way_reg_scout
  port [:reld_q_way_reld_q_way_5_reld_q_way_reg, :dout] => :reld_q_way_reld_q_way_5_reld_q_way_reg_dout

  instance :reld_q_way_reld_q_way_6_reld_q_way_reg, TriRlmregP16
  port :vdd => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :vd]
  port :gnd => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :gd]
  port :clk => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :clk]
  port :rst => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :rst]
  port :reld_q_way_reld_q_way_6_reld_q_way_reg_act => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :act]
  port :func_sl_force => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :thold_b]
  port :d_mode_dc => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :d_mode]
  port :sg_0 => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :mpw2_b]
  port :reld_q_way_reld_q_way_6_reld_q_way_reg_scin => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :scin]
  port :reld_q_way_reld_q_way_6_reld_q_way_reg_din => [:reld_q_way_reld_q_way_6_reld_q_way_reg, :din]
  port [:reld_q_way_reld_q_way_6_reld_q_way_reg, :scout] => :reld_q_way_reld_q_way_6_reld_q_way_reg_scout
  port [:reld_q_way_reld_q_way_6_reld_q_way_reg, :dout] => :reld_q_way_reld_q_way_6_reld_q_way_reg_dout

  instance :reld_q_way_reld_q_way_7_reld_q_way_reg, TriRlmregP16
  port :vdd => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :vd]
  port :gnd => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :gd]
  port :clk => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :clk]
  port :rst => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :rst]
  port :reld_q_way_reld_q_way_7_reld_q_way_reg_act => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :act]
  port :func_sl_force => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :thold_b]
  port :d_mode_dc => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :d_mode]
  port :sg_0 => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :mpw2_b]
  port :reld_q_way_reld_q_way_7_reld_q_way_reg_scin => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :scin]
  port :reld_q_way_reld_q_way_7_reld_q_way_reg_din => [:reld_q_way_reld_q_way_7_reld_q_way_reg, :din]
  port [:reld_q_way_reld_q_way_7_reld_q_way_reg, :scout] => :reld_q_way_reld_q_way_7_reld_q_way_reg_scout
  port [:reld_q_way_reld_q_way_7_reld_q_way_reg, :dout] => :reld_q_way_reld_q_way_7_reld_q_way_reg_dout

  instance :reld_q_val_reg, TriRlmregP16
  port :vdd => [:reld_q_val_reg, :vd]
  port :gnd => [:reld_q_val_reg, :gd]
  port :clk => [:reld_q_val_reg, :clk]
  port :rst => [:reld_q_val_reg, :rst]
  port :tiup => [:reld_q_val_reg, :act]
  port :func_sl_force => [:reld_q_val_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_val_reg, :thold_b]
  port :d_mode_dc => [:reld_q_val_reg, :d_mode]
  port :sg_0 => [:reld_q_val_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_val_reg, :mpw2_b]
  port :reld_q_val_reg_scin => [:reld_q_val_reg, :scin]
  port :reld_q_val_d => [:reld_q_val_reg, :din]
  port [:reld_q_val_reg, :scout] => :reld_q_val_reg_scout
  port [:reld_q_val_reg, :dout] => :reld_q_val_q

  instance :reld_q_lock_reg, TriRlmregP16
  port :vdd => [:reld_q_lock_reg, :vd]
  port :gnd => [:reld_q_lock_reg, :gd]
  port :clk => [:reld_q_lock_reg, :clk]
  port :rst => [:reld_q_lock_reg, :rst]
  port :tiup => [:reld_q_lock_reg, :act]
  port :func_sl_force => [:reld_q_lock_reg, :force_t]
  port :func_sl_thold_0_b => [:reld_q_lock_reg, :thold_b]
  port :d_mode_dc => [:reld_q_lock_reg, :d_mode]
  port :sg_0 => [:reld_q_lock_reg, :sg]
  port :delay_lclkr_dc => [:reld_q_lock_reg, :delay_lclkr]
  port :mpw1_dc_b => [:reld_q_lock_reg, :mpw1_b]
  port :mpw2_dc_b => [:reld_q_lock_reg, :mpw2_b]
  port :reld_q_lock_reg_scin => [:reld_q_lock_reg, :scin]
  port :reld_q_lock_d => [:reld_q_lock_reg, :din]
  port [:reld_q_lock_reg, :scout] => :reld_q_lock_reg_scout
  port [:reld_q_lock_reg, :dout] => :reld_q_lock_q

  instance :rel3_m_q_way_reg, TriRlmregP16
  port :vdd => [:rel3_m_q_way_reg, :vd]
  port :gnd => [:rel3_m_q_way_reg, :gd]
  port :clk => [:rel3_m_q_way_reg, :clk]
  port :rst => [:rel3_m_q_way_reg, :rst]
  port :tiup => [:rel3_m_q_way_reg, :act]
  port :func_sl_force => [:rel3_m_q_way_reg, :force_t]
  port :func_sl_thold_0_b => [:rel3_m_q_way_reg, :thold_b]
  port :d_mode_dc => [:rel3_m_q_way_reg, :d_mode]
  port :sg_0 => [:rel3_m_q_way_reg, :sg]
  port :delay_lclkr_dc => [:rel3_m_q_way_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel3_m_q_way_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel3_m_q_way_reg, :mpw2_b]
  port :rel3_m_q_way_reg_scin => [:rel3_m_q_way_reg, :scin]
  port :rel3_m_q_way_d => [:rel3_m_q_way_reg, :din]
  port [:rel3_m_q_way_reg, :scout] => :rel3_m_q_way_reg_scout
  port [:rel3_m_q_way_reg, :dout] => :rel3_m_q_way_q

  instance :ex4_lru_upd_reg, TriRlmlatchP
  port :vdd => [:ex4_lru_upd_reg, :vd]
  port :gnd => [:ex4_lru_upd_reg, :gd]
  port :clk => [:ex4_lru_upd_reg, :clk]
  port :rst => [:ex4_lru_upd_reg, :rst]
  port :dcc_dir_ex3_stg_act => [:ex4_lru_upd_reg, :act]
  port :func_sl_force => [:ex4_lru_upd_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_lru_upd_reg, :thold_b]
  port :d_mode_dc => [:ex4_lru_upd_reg, :d_mode]
  port :sg_0 => [:ex4_lru_upd_reg, :sg]
  port :delay_lclkr_dc => [:ex4_lru_upd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_lru_upd_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_lru_upd_reg, :mpw2_b]
  port :ex4_lru_upd_reg_scin => [:ex4_lru_upd_reg, :scin]
  port :ex4_lru_upd_d => [:ex4_lru_upd_reg, :din]
  port [:ex4_lru_upd_reg, :scout] => :ex4_lru_upd_reg_scout
  port [:ex4_lru_upd_reg, :dout] => :ex4_lru_upd_q

  instance :rel2_lock_en_reg, TriRlmlatchP
  port :vdd => [:rel2_lock_en_reg, :vd]
  port :gnd => [:rel2_lock_en_reg, :gd]
  port :clk => [:rel2_lock_en_reg, :clk]
  port :rst => [:rel2_lock_en_reg, :rst]
  port :tiup => [:rel2_lock_en_reg, :act]
  port :func_sl_force => [:rel2_lock_en_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_lock_en_reg, :thold_b]
  port :d_mode_dc => [:rel2_lock_en_reg, :d_mode]
  port :sg_0 => [:rel2_lock_en_reg, :sg]
  port :delay_lclkr_dc => [:rel2_lock_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_lock_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_lock_en_reg, :mpw2_b]
  port :rel2_lock_en_reg_scin => [:rel2_lock_en_reg, :scin]
  port :rel2_lock_en_d => [:rel2_lock_en_reg, :din]
  port [:rel2_lock_en_reg, :scout] => :rel2_lock_en_reg_scout
  port [:rel2_lock_en_reg, :dout] => :rel2_lock_en_q

  instance :rel3_lock_en_reg, TriRlmlatchP
  port :vdd => [:rel3_lock_en_reg, :vd]
  port :gnd => [:rel3_lock_en_reg, :gd]
  port :clk => [:rel3_lock_en_reg, :clk]
  port :rst => [:rel3_lock_en_reg, :rst]
  port :tiup => [:rel3_lock_en_reg, :act]
  port :func_sl_force => [:rel3_lock_en_reg, :force_t]
  port :func_sl_thold_0_b => [:rel3_lock_en_reg, :thold_b]
  port :d_mode_dc => [:rel3_lock_en_reg, :d_mode]
  port :sg_0 => [:rel3_lock_en_reg, :sg]
  port :delay_lclkr_dc => [:rel3_lock_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel3_lock_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel3_lock_en_reg, :mpw2_b]
  port :rel3_lock_en_reg_scin => [:rel3_lock_en_reg, :scin]
  port :rel3_lock_en_d => [:rel3_lock_en_reg, :din]
  port [:rel3_lock_en_reg, :scout] => :rel3_lock_en_reg_scout
  port [:rel3_lock_en_reg, :dout] => :rel3_lock_en_q

  instance :xucr0_clo_reg, TriRlmlatchP
  port :vdd => [:xucr0_clo_reg, :vd]
  port :gnd => [:xucr0_clo_reg, :gd]
  port :clk => [:xucr0_clo_reg, :clk]
  port :rst => [:xucr0_clo_reg, :rst]
  port :tiup => [:xucr0_clo_reg, :act]
  port :func_sl_force => [:xucr0_clo_reg, :force_t]
  port :func_sl_thold_0_b => [:xucr0_clo_reg, :thold_b]
  port :d_mode_dc => [:xucr0_clo_reg, :d_mode]
  port :sg_0 => [:xucr0_clo_reg, :sg]
  port :delay_lclkr_dc => [:xucr0_clo_reg, :delay_lclkr]
  port :mpw1_dc_b => [:xucr0_clo_reg, :mpw1_b]
  port :mpw2_dc_b => [:xucr0_clo_reg, :mpw2_b]
  port :xucr0_clo_reg_scin => [:xucr0_clo_reg, :scin]
  port :xucr0_clo_d => [:xucr0_clo_reg, :din]
  port [:xucr0_clo_reg, :scout] => :xucr0_clo_reg_scout
  port [:xucr0_clo_reg, :dout] => :xucr0_clo_q

  instance :stq4_dcarr_way_en_reg, TriRlmregP16
  port :vdd => [:stq4_dcarr_way_en_reg, :vd]
  port :gnd => [:stq4_dcarr_way_en_reg, :gd]
  port :clk => [:stq4_dcarr_way_en_reg, :clk]
  port :rst => [:stq4_dcarr_way_en_reg, :rst]
  port :tiup => [:stq4_dcarr_way_en_reg, :act]
  port :func_sl_force => [:stq4_dcarr_way_en_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_dcarr_way_en_reg, :thold_b]
  port :d_mode_dc => [:stq4_dcarr_way_en_reg, :d_mode]
  port :sg_0 => [:stq4_dcarr_way_en_reg, :sg]
  port :delay_lclkr_dc => [:stq4_dcarr_way_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_dcarr_way_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_dcarr_way_en_reg, :mpw2_b]
  port :stq4_dcarr_way_en_reg_scin => [:stq4_dcarr_way_en_reg, :scin]
  port :stq4_dcarr_way_en_d => [:stq4_dcarr_way_en_reg, :din]
  port [:stq4_dcarr_way_en_reg, :scout] => :stq4_dcarr_way_en_reg_scout
  port [:stq4_dcarr_way_en_reg, :dout] => :stq4_dcarr_way_en_q

  instance :stq2_class_id_reg, TriRlmregP13
  port :vdd => [:stq2_class_id_reg, :vd]
  port :gnd => [:stq2_class_id_reg, :gd]
  port :clk => [:stq2_class_id_reg, :clk]
  port :rst => [:stq2_class_id_reg, :rst]
  port :dcc_dir_stq1_stg_act => [:stq2_class_id_reg, :act]
  port :func_sl_force => [:stq2_class_id_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_class_id_reg, :thold_b]
  port :d_mode_dc => [:stq2_class_id_reg, :d_mode]
  port :sg_0 => [:stq2_class_id_reg, :sg]
  port :delay_lclkr_dc => [:stq2_class_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_class_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_class_id_reg, :mpw2_b]
  port :stq2_class_id_reg_scin => [:stq2_class_id_reg, :scin]
  port :stq2_class_id_d => [:stq2_class_id_reg, :din]
  port [:stq2_class_id_reg, :scout] => :stq2_class_id_reg_scout
  port [:stq2_class_id_reg, :dout] => :stq2_class_id_q

  instance :stq2_val_reg, TriRlmlatchP
  port :vdd => [:stq2_val_reg, :vd]
  port :gnd => [:stq2_val_reg, :gd]
  port :clk => [:stq2_val_reg, :clk]
  port :rst => [:stq2_val_reg, :rst]
  port :tiup => [:stq2_val_reg, :act]
  port :func_sl_force => [:stq2_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_val_reg, :d_mode]
  port :sg_0 => [:stq2_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_val_reg, :mpw2_b]
  port :stq2_val_reg_scin => [:stq2_val_reg, :scin]
  port :stq2_val_d => [:stq2_val_reg, :din]
  port [:stq2_val_reg, :scout] => :stq2_val_reg_scout
  port [:stq2_val_reg, :dout] => :stq2_val_q

  instance :stq3_val_reg, TriRlmlatchP
  port :vdd => [:stq3_val_reg, :vd]
  port :gnd => [:stq3_val_reg, :gd]
  port :clk => [:stq3_val_reg, :clk]
  port :rst => [:stq3_val_reg, :rst]
  port :tiup => [:stq3_val_reg, :act]
  port :func_sl_force => [:stq3_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_val_reg, :thold_b]
  port :d_mode_dc => [:stq3_val_reg, :d_mode]
  port :sg_0 => [:stq3_val_reg, :sg]
  port :delay_lclkr_dc => [:stq3_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_val_reg, :mpw2_b]
  port :stq3_val_reg_scin => [:stq3_val_reg, :scin]
  port :stq3_val_d => [:stq3_val_reg, :din]
  port [:stq3_val_reg, :scout] => :stq3_val_reg_scout
  port [:stq3_val_reg, :dout] => :stq3_val_q

  instance :congr_cl_act_reg, TriRlmlatchP
  port :vdd => [:congr_cl_act_reg, :vd]
  port :gnd => [:congr_cl_act_reg, :gd]
  port :clk => [:congr_cl_act_reg, :clk]
  port :rst => [:congr_cl_act_reg, :rst]
  port :tiup => [:congr_cl_act_reg, :act]
  port :func_sl_force => [:congr_cl_act_reg, :force_t]
  port :func_sl_thold_0_b => [:congr_cl_act_reg, :thold_b]
  port :d_mode_dc => [:congr_cl_act_reg, :d_mode]
  port :sg_0 => [:congr_cl_act_reg, :sg]
  port :delay_lclkr_dc => [:congr_cl_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:congr_cl_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:congr_cl_act_reg, :mpw2_b]
  port :congr_cl_act_reg_scin => [:congr_cl_act_reg, :scin]
  port :congr_cl_act_d => [:congr_cl_act_reg, :din]
  port [:congr_cl_act_reg, :scout] => :congr_cl_act_reg_scout
  port [:congr_cl_act_reg, :dout] => :congr_cl_act_q

  behavior do
    rel2_xucr2_rmt_d <= dcc_dir_spr_xucr2_rmt
    spr_xucr0_wlk_d <= xu_lq_spr_xucr0_wlk
    tiup <= lit(1, width: 1)
    unused <= stq3_op_lru[6]
    stq2_val_d <= ((lsq_ctl_stq1_val & stq1_lru_upd) & (~(spr_xucr0_dcdis | lsq_ctl_stq1_ci)))
    stq3_val_d <= (stq2_val_q & (~lsq_ctl_stq2_blk_req))
    rel2_clr_stg_val_d <= (lsq_ctl_rel1_clr_val & (~spr_xucr0_dcdis))
    rel3_clr_stg_val_d <= (rel2_clr_stg_val_q & (~lsq_ctl_rel2_blk_req))
    rel2_data_stg_val_d <= (lsq_ctl_rel1_data_val & (~spr_xucr0_dcdis))
    rel3_data_stg_val_d <= rel2_data_stg_val_q
    rel2_set_stg_val_d <= (lsq_ctl_rel1_set_val & (~spr_xucr0_dcdis))
    rel3_set_stg_val_d <= (rel2_set_stg_val_q & (~lsq_ctl_rel2_blk_req))
    rel2_rel_tag_d <= lsq_ctl_rel1_tag
    rel3_rel_tag_d <= rel2_rel_tag_q
    stq2_class_id_d <= lsq_ctl_rel1_classid
    rel2_lock_en_d <= (lsq_ctl_rel1_lock_set & lsq_ctl_rel1_clr_val)
    rel3_lock_en_d <= (rel2_lock_en_q & (~lsq_ctl_rel2_blk_req))
    stq3_val_wen <= ((rel3_clr_stg_val_q & (~ovr_lock_det)) | (stq3_val_q & stq3_hit))
    stq4_val_wen_d <= stq3_val_wen
    stq2_congr_cl_d <= stq1_congr_cl
    stq3_congr_cl_d <= stq2_congr_cl_q
    stq4_congr_cl_d <= stq3_congr_cl_q
    stpCClass_stpCClass_0_cclassDummy <= lit(0, width: 6)
    stpCClass_stpCClass_1_cclassDummy <= lit(1, width: 6)
    stpCClass_stpCClass_2_cclassDummy <= lit(2, width: 6)
    stpCClass_stpCClass_3_cclassDummy <= lit(3, width: 6)
    stpCClass_stpCClass_4_cclassDummy <= lit(4, width: 6)
    stpCClass_stpCClass_5_cclassDummy <= lit(5, width: 6)
    stpCClass_stpCClass_6_cclassDummy <= lit(6, width: 6)
    stpCClass_stpCClass_7_cclassDummy <= lit(7, width: 6)
    stpCClass_stpCClass_8_cclassDummy <= lit(8, width: 6)
    stpCClass_stpCClass_9_cclassDummy <= lit(9, width: 6)
    stpCClass_stpCClass_10_cclassDummy <= lit(10, width: 6)
    stpCClass_stpCClass_11_cclassDummy <= lit(11, width: 6)
    stpCClass_stpCClass_12_cclassDummy <= lit(12, width: 6)
    stpCClass_stpCClass_13_cclassDummy <= lit(13, width: 6)
    stpCClass_stpCClass_14_cclassDummy <= lit(14, width: 6)
    stpCClass_stpCClass_15_cclassDummy <= lit(15, width: 6)
    stpCClass_stpCClass_16_cclassDummy <= lit(16, width: 6)
    stpCClass_stpCClass_17_cclassDummy <= lit(17, width: 6)
    stpCClass_stpCClass_18_cclassDummy <= lit(18, width: 6)
    stpCClass_stpCClass_19_cclassDummy <= lit(19, width: 6)
    stpCClass_stpCClass_20_cclassDummy <= lit(20, width: 6)
    stpCClass_stpCClass_21_cclassDummy <= lit(21, width: 6)
    stpCClass_stpCClass_22_cclassDummy <= lit(22, width: 6)
    stpCClass_stpCClass_23_cclassDummy <= lit(23, width: 6)
    stpCClass_stpCClass_24_cclassDummy <= lit(24, width: 6)
    stpCClass_stpCClass_25_cclassDummy <= lit(25, width: 6)
    stpCClass_stpCClass_26_cclassDummy <= lit(26, width: 6)
    stpCClass_stpCClass_27_cclassDummy <= lit(27, width: 6)
    stpCClass_stpCClass_28_cclassDummy <= lit(28, width: 6)
    stpCClass_stpCClass_29_cclassDummy <= lit(29, width: 6)
    stpCClass_stpCClass_30_cclassDummy <= lit(30, width: 6)
    stpCClass_stpCClass_31_cclassDummy <= lit(31, width: 6)
    stpCClass_stpCClass_32_cclassDummy <= lit(32, width: 6)
    stpCClass_stpCClass_33_cclassDummy <= lit(33, width: 6)
    stpCClass_stpCClass_34_cclassDummy <= lit(34, width: 6)
    stpCClass_stpCClass_35_cclassDummy <= lit(35, width: 6)
    stpCClass_stpCClass_36_cclassDummy <= lit(36, width: 6)
    stpCClass_stpCClass_37_cclassDummy <= lit(37, width: 6)
    stpCClass_stpCClass_38_cclassDummy <= lit(38, width: 6)
    stpCClass_stpCClass_39_cclassDummy <= lit(39, width: 6)
    stpCClass_stpCClass_40_cclassDummy <= lit(40, width: 6)
    stpCClass_stpCClass_41_cclassDummy <= lit(41, width: 6)
    stpCClass_stpCClass_42_cclassDummy <= lit(42, width: 6)
    stpCClass_stpCClass_43_cclassDummy <= lit(43, width: 6)
    stpCClass_stpCClass_44_cclassDummy <= lit(44, width: 6)
    stpCClass_stpCClass_45_cclassDummy <= lit(45, width: 6)
    stpCClass_stpCClass_46_cclassDummy <= lit(46, width: 6)
    stpCClass_stpCClass_47_cclassDummy <= lit(47, width: 6)
    stpCClass_stpCClass_48_cclassDummy <= lit(48, width: 6)
    stpCClass_stpCClass_49_cclassDummy <= lit(49, width: 6)
    stpCClass_stpCClass_50_cclassDummy <= lit(50, width: 6)
    stpCClass_stpCClass_51_cclassDummy <= lit(51, width: 6)
    stpCClass_stpCClass_52_cclassDummy <= lit(52, width: 6)
    stpCClass_stpCClass_53_cclassDummy <= lit(53, width: 6)
    stpCClass_stpCClass_54_cclassDummy <= lit(54, width: 6)
    stpCClass_stpCClass_55_cclassDummy <= lit(55, width: 6)
    stpCClass_stpCClass_56_cclassDummy <= lit(56, width: 6)
    stpCClass_stpCClass_57_cclassDummy <= lit(57, width: 6)
    stpCClass_stpCClass_58_cclassDummy <= lit(58, width: 6)
    stpCClass_stpCClass_59_cclassDummy <= lit(59, width: 6)
    stpCClass_stpCClass_60_cclassDummy <= lit(60, width: 6)
    stpCClass_stpCClass_61_cclassDummy <= lit(61, width: 6)
    stpCClass_stpCClass_62_cclassDummy <= lit(62, width: 6)
    stpCClass_stpCClass_63_cclassDummy <= lit(63, width: 6)
    _p1_arr_lru_rd_1 = ((congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_63_63.replicate(7)) | lit(0, width: 7))
    _p1_arr_lru_rd_2 = ((congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_62_62.replicate(7)) | _p1_arr_lru_rd_1)
    _p1_arr_lru_rd_3 = ((congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_61_61.replicate(7)) | _p1_arr_lru_rd_2)
    _p1_arr_lru_rd_4 = ((congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_60_60.replicate(7)) | _p1_arr_lru_rd_3)
    _p1_arr_lru_rd_5 = ((congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_59_59.replicate(7)) | _p1_arr_lru_rd_4)
    _p1_arr_lru_rd_6 = ((congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_58_58.replicate(7)) | _p1_arr_lru_rd_5)
    _p1_arr_lru_rd_7 = ((congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_57_57.replicate(7)) | _p1_arr_lru_rd_6)
    _p1_arr_lru_rd_8 = ((congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_56_56.replicate(7)) | _p1_arr_lru_rd_7)
    _p1_arr_lru_rd_9 = ((congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_55_55.replicate(7)) | _p1_arr_lru_rd_8)
    _p1_arr_lru_rd_10 = ((congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_54_54.replicate(7)) | _p1_arr_lru_rd_9)
    _p1_arr_lru_rd_11 = ((congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_53_53.replicate(7)) | _p1_arr_lru_rd_10)
    _p1_arr_lru_rd_12 = ((congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_52_52.replicate(7)) | _p1_arr_lru_rd_11)
    _p1_arr_lru_rd_13 = ((congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_51_51.replicate(7)) | _p1_arr_lru_rd_12)
    _p1_arr_lru_rd_14 = ((congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_50_50.replicate(7)) | _p1_arr_lru_rd_13)
    _p1_arr_lru_rd_15 = ((congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_49_49.replicate(7)) | _p1_arr_lru_rd_14)
    _p1_arr_lru_rd_16 = ((congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_48_48.replicate(7)) | _p1_arr_lru_rd_15)
    _p1_arr_lru_rd_17 = ((congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_47_47.replicate(7)) | _p1_arr_lru_rd_16)
    _p1_arr_lru_rd_18 = ((congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_46_46.replicate(7)) | _p1_arr_lru_rd_17)
    _p1_arr_lru_rd_19 = ((congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_45_45.replicate(7)) | _p1_arr_lru_rd_18)
    _p1_arr_lru_rd_20 = ((congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_44_44.replicate(7)) | _p1_arr_lru_rd_19)
    _p1_arr_lru_rd_21 = ((congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_43_43.replicate(7)) | _p1_arr_lru_rd_20)
    _p1_arr_lru_rd_22 = ((congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_42_42.replicate(7)) | _p1_arr_lru_rd_21)
    _p1_arr_lru_rd_23 = ((congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_41_41.replicate(7)) | _p1_arr_lru_rd_22)
    _p1_arr_lru_rd_24 = ((congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_40_40.replicate(7)) | _p1_arr_lru_rd_23)
    _p1_arr_lru_rd_25 = ((congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_39_39.replicate(7)) | _p1_arr_lru_rd_24)
    _p1_arr_lru_rd_26 = ((congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_38_38.replicate(7)) | _p1_arr_lru_rd_25)
    _p1_arr_lru_rd_27 = ((congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_37_37.replicate(7)) | _p1_arr_lru_rd_26)
    _p1_arr_lru_rd_28 = ((congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_36_36.replicate(7)) | _p1_arr_lru_rd_27)
    _p1_arr_lru_rd_29 = ((congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_35_35.replicate(7)) | _p1_arr_lru_rd_28)
    _p1_arr_lru_rd_30 = ((congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_34_34.replicate(7)) | _p1_arr_lru_rd_29)
    _p1_arr_lru_rd_31 = ((congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_33_33.replicate(7)) | _p1_arr_lru_rd_30)
    _p1_arr_lru_rd_32 = ((congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_32_32.replicate(7)) | _p1_arr_lru_rd_31)
    _p1_arr_lru_rd_33 = ((congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_31_31.replicate(7)) | _p1_arr_lru_rd_32)
    _p1_arr_lru_rd_34 = ((congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_30_30.replicate(7)) | _p1_arr_lru_rd_33)
    _p1_arr_lru_rd_35 = ((congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_29_29.replicate(7)) | _p1_arr_lru_rd_34)
    _p1_arr_lru_rd_36 = ((congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_28_28.replicate(7)) | _p1_arr_lru_rd_35)
    _p1_arr_lru_rd_37 = ((congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_27_27.replicate(7)) | _p1_arr_lru_rd_36)
    _p1_arr_lru_rd_38 = ((congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_26_26.replicate(7)) | _p1_arr_lru_rd_37)
    _p1_arr_lru_rd_39 = ((congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_25_25.replicate(7)) | _p1_arr_lru_rd_38)
    _p1_arr_lru_rd_40 = ((congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_24_24.replicate(7)) | _p1_arr_lru_rd_39)
    _p1_arr_lru_rd_41 = ((congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_23_23.replicate(7)) | _p1_arr_lru_rd_40)
    _p1_arr_lru_rd_42 = ((congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_22_22.replicate(7)) | _p1_arr_lru_rd_41)
    _p1_arr_lru_rd_43 = ((congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_21_21.replicate(7)) | _p1_arr_lru_rd_42)
    _p1_arr_lru_rd_44 = ((congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_20_20.replicate(7)) | _p1_arr_lru_rd_43)
    _p1_arr_lru_rd_45 = ((congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_19_19.replicate(7)) | _p1_arr_lru_rd_44)
    _p1_arr_lru_rd_46 = ((congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_18_18.replicate(7)) | _p1_arr_lru_rd_45)
    _p1_arr_lru_rd_47 = ((congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_17_17.replicate(7)) | _p1_arr_lru_rd_46)
    _p1_arr_lru_rd_48 = ((congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_16_16.replicate(7)) | _p1_arr_lru_rd_47)
    _p1_arr_lru_rd_49 = ((congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_15_15.replicate(7)) | _p1_arr_lru_rd_48)
    _p1_arr_lru_rd_50 = ((congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_14_14.replicate(7)) | _p1_arr_lru_rd_49)
    _p1_arr_lru_rd_51 = ((congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_13_13.replicate(7)) | _p1_arr_lru_rd_50)
    _p1_arr_lru_rd_52 = ((congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_12_12.replicate(7)) | _p1_arr_lru_rd_51)
    _p1_arr_lru_rd_53 = ((congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_11_11.replicate(7)) | _p1_arr_lru_rd_52)
    _p1_arr_lru_rd_54 = ((congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_10_10.replicate(7)) | _p1_arr_lru_rd_53)
    _p1_arr_lru_rd_55 = ((congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_9_9.replicate(7)) | _p1_arr_lru_rd_54)
    _p1_arr_lru_rd_56 = ((congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_8_8.replicate(7)) | _p1_arr_lru_rd_55)
    _p1_arr_lru_rd_57 = ((congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_7_7.replicate(7)) | _p1_arr_lru_rd_56)
    _p1_arr_lru_rd_58 = ((congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_6_6.replicate(7)) | _p1_arr_lru_rd_57)
    _p1_arr_lru_rd_59 = ((congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_5_5.replicate(7)) | _p1_arr_lru_rd_58)
    _p1_arr_lru_rd_60 = ((congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_4_4.replicate(7)) | _p1_arr_lru_rd_59)
    _p1_arr_lru_rd_61 = ((congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_3_3.replicate(7)) | _p1_arr_lru_rd_60)
    _p1_arr_lru_rd_62 = ((congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_2_2.replicate(7)) | _p1_arr_lru_rd_61)
    _p1_arr_lru_rd_63 = ((congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_1_1.replicate(7)) | _p1_arr_lru_rd_62)
    p1_arr_lru_rd <= ((congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_dout & stq2_congr_cl_1hot_0_0.replicate(7)) | _p1_arr_lru_rd_63)
    rel2_wlock_rmt <= case_expr(stq2_class_id_q, {
      3 => (~rel2_xucr2_rmt_q[31..24]),
      2 => (~rel2_xucr2_rmt_q[23..16]),
      1 => (~rel2_xucr2_rmt_q[15..8])
    }, default: (~rel2_xucr2_rmt_q[7..0]), width: 8)
    rel_m_q_upd <= ((stq2_congr_cl_q == stq3_congr_cl_q) & rel3_clr_stg_val_q)
    rel_m_q_upd_way <= (rel_clr_vec & rel_m_q_upd.replicate(8))
    rel_m_q_upd_lock_way <= (rel_clr_vec & (rel_m_q_upd & rel3_lock_en_q).replicate(8))
    _rel_m_q_way_val_64 = ((reld_q_way_reld_q_way_1_reld_q_way_reg_dout & rel_m_q_6_6.replicate(8)) | ((reld_q_way_reld_q_way_0_reld_q_way_reg_dout & rel_m_q_7_7.replicate(8)) | lit(0, width: 8)))
    _rel_m_q_way_val_65 = ((reld_q_way_reld_q_way_2_reld_q_way_reg_dout & rel_m_q_5_5.replicate(8)) | _rel_m_q_way_val_64)
    _rel_m_q_way_val_66 = ((reld_q_way_reld_q_way_3_reld_q_way_reg_dout & rel_m_q_4_4.replicate(8)) | _rel_m_q_way_val_65)
    _rel_m_q_way_val_67 = ((reld_q_way_reld_q_way_4_reld_q_way_reg_dout & rel_m_q_3_3.replicate(8)) | _rel_m_q_way_val_66)
    _rel_m_q_way_val_68 = ((reld_q_way_reld_q_way_5_reld_q_way_reg_dout & rel_m_q_2_2.replicate(8)) | _rel_m_q_way_val_67)
    _rel_m_q_way_val_69 = ((reld_q_way_reld_q_way_6_reld_q_way_reg_dout & rel_m_q_1_1.replicate(8)) | _rel_m_q_way_val_68)
    rel_m_q_way_val <= ((reld_q_way_reld_q_way_7_reld_q_way_reg_dout & rel_m_q_0_0.replicate(8)) | _rel_m_q_way_val_69)
    _rel_m_q_lock_way_70 = ((reld_q_way_lock_55_48 & rel_m_q_6_6.replicate(8)) | ((reld_q_way_lock_63_56 & rel_m_q_7_7.replicate(8)) | lit(0, width: 8)))
    _rel_m_q_lock_way_71 = ((reld_q_way_lock_39_32 & rel_m_q_4_4.replicate(8)) | ((reld_q_way_lock_47_40 & rel_m_q_5_5.replicate(8)) | _rel_m_q_lock_way_70))
    _rel_m_q_lock_way_72 = ((reld_q_way_lock_23_16 & rel_m_q_2_2.replicate(8)) | ((reld_q_way_lock_31_24 & rel_m_q_3_3.replicate(8)) | _rel_m_q_lock_way_71))
    rel_m_q_lock_way <= ((reld_q_way_lock_7_0 & rel_m_q_0_0.replicate(8)) | ((reld_q_way_lock_15_8 & rel_m_q_1_1.replicate(8)) | _rel_m_q_lock_way_72))
    rel3_m_q_way_d <= (rel_m_q_way_val | rel_m_q_upd_way)
    rel3_wlock_d <= ((rel_m_q_lock_way | rel_m_q_upd_lock_way) | rel2_wlock_rmt)
    congr_cl_stq2_stq3_cmp_d <= (stq1_congr_cl == stq2_congr_cl_q)
    congr_cl_stq2_stq4_cmp_d <= (stq1_congr_cl == stq3_congr_cl_q)
    congr_cl_stq2_ex5_cmp_d <= (stq1_congr_cl == ex4_congr_cl_q)
    congr_cl_stq2_ex6_cmp_d <= (stq1_congr_cl == ex5_congr_cl_q)
    congr_cl_stq2_stq3_m <= (congr_cl_stq2_stq3_cmp_q & stq3_val_wen)
    congr_cl_stq2_stq4_m <= (congr_cl_stq2_stq4_cmp_q & stq4_val_wen_q)
    congr_cl_stq2_ex5_m <= (congr_cl_stq2_ex5_cmp_q & ex5_c_acc_q)
    congr_cl_stq2_ex6_m <= (congr_cl_stq2_ex6_cmp_q & ex6_c_acc_q)
    stq2_lru_arr_sel <= (~reduce_or(congr_cl_stq2_byp))
    _rel_congr_cl_lru_d_73 = ((ex5_lru_upd & congr_cl_stq2_sel_3_3.replicate(7)) | (stq3_lru_upd & congr_cl_stq2_sel_2_2.replicate(7)))
    _rel_congr_cl_lru_d_74 = ((_rel_congr_cl_lru_d_73 | (ex6_lru_upd_q & congr_cl_stq2_sel_1_1.replicate(7))) | (stq4_lru_upd_q & congr_cl_stq2_sel_0_0.replicate(7)))
    rel_congr_cl_lru_d <= (_rel_congr_cl_lru_d_74 | (p1_arr_lru_rd & stq2_lru_arr_sel.replicate(7)))
    rel_op_lru <= rel_congr_cl_lru_q
    _ovr_lock_det_75 = ((((rel_lock_line_7_7 & rel_lock_line_6_6) & rel_lock_line_5_5) & rel_lock_line_4_4) & rel_lock_line_3_3)
    ovr_lock_det <= (((_ovr_lock_det_75 & rel_lock_line_2_2) & rel_lock_line_1_1) & rel_lock_line_0_0)
    ovr_lock_det_wlkon <= (ovr_lock_det & rel3_clr_stg_val_q)
    ovr_lock_det_wlkoff <= ((ovr_lock_det & rel3_lock_en_q) & rel3_clr_stg_val_q)
    xucr0_clo_d <= mux(spr_xucr0_wlk_q, ovr_lock_det_wlkon, ovr_lock_det_wlkoff)
    rel_ovrd_wayABCDEFGH <= cat(
      (((rel_lock_line_7_7 & rel_lock_line_6_6) & rel_lock_line_5_5) & rel_lock_line_4_4),
      (((rel_lock_line_3_3 & rel_lock_line_2_2) & rel_lock_line_1_1) & rel_lock_line_0_0)
    )
    rel_ovrd_wayABCD <= cat((rel_lock_line_7_7 & rel_lock_line_6_6), (rel_lock_line_5_5 & rel_lock_line_4_4))
    rel_ovrd_wayEFGH <= cat((rel_lock_line_3_3 & rel_lock_line_2_2), (rel_lock_line_1_1 & rel_lock_line_0_0))
    rel_ovrd_wayAB <= cat(rel_lock_line_7_7, rel_lock_line_6_6)
    rel_ovrd_wayCD <= cat(rel_lock_line_5_5, rel_lock_line_4_4)
    rel_ovrd_wayEF <= cat(rel_lock_line_3_3, rel_lock_line_2_2)
    rel_ovrd_wayGH <= cat(rel_lock_line_1_1, rel_lock_line_0_0)
    wayA_not_empty <= ((rel_way_val_a | rel3_wlock_q[7]) | rel3_m_q_way_q[7])
    wayB_not_empty <= ((rel_way_val_b | rel3_wlock_q[6]) | rel3_m_q_way_q[6])
    wayC_not_empty <= ((rel_way_val_c | rel3_wlock_q[5]) | rel3_m_q_way_q[5])
    wayD_not_empty <= ((rel_way_val_d | rel3_wlock_q[4]) | rel3_m_q_way_q[4])
    wayE_not_empty <= ((rel_way_val_e | rel3_wlock_q[3]) | rel3_m_q_way_q[3])
    wayF_not_empty <= ((rel_way_val_f | rel3_wlock_q[2]) | rel3_m_q_way_q[2])
    wayG_not_empty <= ((rel_way_val_g | rel3_wlock_q[1]) | rel3_m_q_way_q[1])
    wayH_not_empty <= ((rel_way_val_h | rel3_wlock_q[0]) | rel3_m_q_way_q[0])
    _congr_cl_full_76 = (((((wayA_not_empty & wayB_not_empty) & wayC_not_empty) & wayD_not_empty) & wayE_not_empty) & wayF_not_empty)
    congr_cl_full <= (((_congr_cl_full_76 & wayG_not_empty) & wayH_not_empty) | stq3_val_q)
    rel_hit <= ((empty_way & (~congr_cl_full).replicate(8)) | (full_way & congr_cl_full.replicate(8)))
    rel_wayA_clr <= ((rel_hit[7] & rel3_clr_stg_val_q) & (~ovr_lock_det))
    rel_wayB_clr <= ((rel_hit[6] & rel3_clr_stg_val_q) & (~ovr_lock_det))
    rel_wayC_clr <= ((rel_hit[5] & rel3_clr_stg_val_q) & (~ovr_lock_det))
    rel_wayD_clr <= ((rel_hit[4] & rel3_clr_stg_val_q) & (~ovr_lock_det))
    rel_wayE_clr <= ((rel_hit[3] & rel3_clr_stg_val_q) & (~ovr_lock_det))
    rel_wayF_clr <= ((rel_hit[2] & rel3_clr_stg_val_q) & (~ovr_lock_det))
    rel_wayG_clr <= ((rel_hit[1] & rel3_clr_stg_val_q) & (~ovr_lock_det))
    rel_wayH_clr <= ((rel_hit[0] & rel3_clr_stg_val_q) & (~ovr_lock_det))
    rel_clr_vec <= cat(
      rel_wayA_clr, rel_wayB_clr, rel_wayC_clr, rel_wayD_clr, rel_wayE_clr, rel_wayF_clr,
      rel_wayG_clr, rel_wayH_clr
    )
    stq_wayA_hit <= (stq3_way_hit_a & stq3_val_q)
    stq_wayB_hit <= (stq3_way_hit_b & stq3_val_q)
    stq_wayC_hit <= (stq3_way_hit_c & stq3_val_q)
    stq_wayD_hit <= (stq3_way_hit_d & stq3_val_q)
    stq_wayE_hit <= (stq3_way_hit_e & stq3_val_q)
    stq_wayF_hit <= (stq3_way_hit_f & stq3_val_q)
    stq_wayG_hit <= (stq3_way_hit_g & stq3_val_q)
    stq_wayH_hit <= (stq3_way_hit_h & stq3_val_q)
    rel_hit_vec <= cat(
      (rel_wayA_clr | stq_wayA_hit), (rel_wayB_clr | stq_wayB_hit), (rel_wayC_clr | stq_wayC_hit),
      (rel_wayD_clr | stq_wayD_hit), (rel_wayE_clr | stq_wayE_hit), (rel_wayF_clr | stq_wayF_hit),
      (rel_wayG_clr | stq_wayG_hit), (rel_wayH_clr | stq_wayH_hit)
    )
    stq3_op_lru <= mux((~rel3_clr_stg_val_q), rel_op_lru, rel_ovrd_lru)
    rel_hit_wayA_upd <= cat(lit(3, width: 2), stq3_op_lru[4], lit(1, width: 1), stq3_op_lru[2..0])
    rel_hit_wayB_upd <= cat(lit(3, width: 2), stq3_op_lru[4], lit(0, width: 1), stq3_op_lru[2..0])
    rel_hit_wayC_upd <= cat(lit(2, width: 2), stq3_op_lru[4..3], lit(1, width: 1), stq3_op_lru[1..0])
    rel_hit_wayD_upd <= cat(lit(2, width: 2), stq3_op_lru[4..3], lit(0, width: 1), stq3_op_lru[1..0])
    rel_hit_wayE_upd <= cat(
      lit(0, width: 1), stq3_op_lru[5], lit(1, width: 1), stq3_op_lru[3..2], lit(1, width: 1),
      stq3_op_lru[0]
    )
    rel_hit_wayF_upd <= cat(
      lit(0, width: 1), stq3_op_lru[5], lit(1, width: 1), stq3_op_lru[3..2], lit(0, width: 1),
      stq3_op_lru[0]
    )
    rel_hit_wayG_upd <= cat(lit(0, width: 1), stq3_op_lru[5], lit(0, width: 1), stq3_op_lru[3..1], lit(1, width: 1))
    rel_hit_wayh_upd <= cat(lit(0, width: 1), stq3_op_lru[5], lit(0, width: 1), stq3_op_lru[3..1], lit(0, width: 1))
    _rel_hit_lru_upd_77 = ((rel_hit_wayA_upd & (rel_wayA_clr | stq_wayA_hit).replicate(7)) | (rel_hit_wayB_upd & (rel_wayB_clr | stq_wayB_hit).replicate(7)))
    _rel_hit_lru_upd_78 = ((_rel_hit_lru_upd_77 | (rel_hit_wayC_upd & (rel_wayC_clr | stq_wayC_hit).replicate(7))) | (rel_hit_wayD_upd & (rel_wayD_clr | stq_wayD_hit).replicate(7)))
    _rel_hit_lru_upd_79 = ((_rel_hit_lru_upd_78 | (rel_hit_wayE_upd & (rel_wayE_clr | stq_wayE_hit).replicate(7))) | (rel_hit_wayF_upd & (rel_wayF_clr | stq_wayF_hit).replicate(7)))
    rel_hit_lru_upd <= ((_rel_hit_lru_upd_79 | (rel_hit_wayG_upd & (rel_wayG_clr | stq_wayG_hit).replicate(7))) | (rel_hit_wayh_upd & (rel_wayH_clr | stq_wayH_hit).replicate(7)))
    stq3_new_lru_sel <= (reduce_or(rel_clr_vec) | stq3_hit)
    stq3_lru_upd <= mux((~stq3_new_lru_sel), rel_op_lru, rel_hit_lru_upd)
    stq4_lru_upd_d <= stq3_lru_upd
    reldQ_reldQ_0_lmqDummy <= lit(0, width: 4)
    reldQ_reldQ_1_lmqDummy <= lit(1, width: 4)
    reldQ_reldQ_2_lmqDummy <= lit(2, width: 4)
    reldQ_reldQ_3_lmqDummy <= lit(3, width: 4)
    reldQ_reldQ_4_lmqDummy <= lit(4, width: 4)
    reldQ_reldQ_5_lmqDummy <= lit(5, width: 4)
    reldQ_reldQ_6_lmqDummy <= lit(6, width: 4)
    reldQ_reldQ_7_lmqDummy <= lit(7, width: 4)
    _rel_way_qsel_d_80 = ((reld_q_way_reld_q_way_0_reld_q_way_reg_dout & reld_q_sel_d_7_7.replicate(8)) | lit(0, width: 8))
    _rel_way_qsel_d_81 = ((reld_q_way_reld_q_way_1_reld_q_way_reg_dout & reld_q_sel_d_6_6.replicate(8)) | _rel_way_qsel_d_80)
    _rel_way_qsel_d_82 = ((reld_q_way_reld_q_way_2_reld_q_way_reg_dout & reld_q_sel_d_5_5.replicate(8)) | _rel_way_qsel_d_81)
    _rel_way_qsel_d_83 = ((reld_q_way_reld_q_way_3_reld_q_way_reg_dout & reld_q_sel_d_4_4.replicate(8)) | _rel_way_qsel_d_82)
    _rel_way_qsel_d_84 = ((reld_q_way_reld_q_way_4_reld_q_way_reg_dout & reld_q_sel_d_3_3.replicate(8)) | _rel_way_qsel_d_83)
    _rel_way_qsel_d_85 = ((reld_q_way_reld_q_way_5_reld_q_way_reg_dout & reld_q_sel_d_2_2.replicate(8)) | _rel_way_qsel_d_84)
    _rel_way_qsel_d_86 = ((reld_q_way_reld_q_way_6_reld_q_way_reg_dout & reld_q_sel_d_1_1.replicate(8)) | _rel_way_qsel_d_85)
    rel_way_qsel_d <= ((reld_q_way_reld_q_way_7_reld_q_way_reg_dout & reld_q_sel_d_0_0.replicate(8)) | _rel_way_qsel_d_86)
    _rel_way_mid_qsel_87 = ((reld_q_way_reld_q_way_0_reld_q_way_reg_dout & reld_q_sel_q[7].replicate(8)) | lit(0, width: 8))
    _rel_way_mid_qsel_88 = ((reld_q_way_reld_q_way_1_reld_q_way_reg_dout & reld_q_sel_q[6].replicate(8)) | _rel_way_mid_qsel_87)
    _rel_way_mid_qsel_89 = ((reld_q_way_reld_q_way_2_reld_q_way_reg_dout & reld_q_sel_q[5].replicate(8)) | _rel_way_mid_qsel_88)
    _rel_way_mid_qsel_90 = ((reld_q_way_reld_q_way_3_reld_q_way_reg_dout & reld_q_sel_q[4].replicate(8)) | _rel_way_mid_qsel_89)
    _rel_way_mid_qsel_91 = ((reld_q_way_reld_q_way_4_reld_q_way_reg_dout & reld_q_sel_q[3].replicate(8)) | _rel_way_mid_qsel_90)
    _rel_way_mid_qsel_92 = ((reld_q_way_reld_q_way_5_reld_q_way_reg_dout & reld_q_sel_q[2].replicate(8)) | _rel_way_mid_qsel_91)
    _rel_way_mid_qsel_93 = ((reld_q_way_reld_q_way_6_reld_q_way_reg_dout & reld_q_sel_q[1].replicate(8)) | _rel_way_mid_qsel_92)
    rel_way_mid_qsel <= ((reld_q_way_reld_q_way_7_reld_q_way_reg_dout & reld_q_sel_q[0].replicate(8)) | _rel_way_mid_qsel_93)
    rel_val_qsel_d <= reduce_or(reld_q_set_val)
    rel_val_mid_qsel <= reduce_or(reld_q_mid_val)
    rel_wayA_mid <= ((rel_way_mid_qsel[7] & rel3_data_stg_val_q) & rel_val_mid_qsel)
    rel_wayB_mid <= ((rel_way_mid_qsel[6] & rel3_data_stg_val_q) & rel_val_mid_qsel)
    rel_wayC_mid <= ((rel_way_mid_qsel[5] & rel3_data_stg_val_q) & rel_val_mid_qsel)
    rel_wayD_mid <= ((rel_way_mid_qsel[4] & rel3_data_stg_val_q) & rel_val_mid_qsel)
    rel_wayE_mid <= ((rel_way_mid_qsel[3] & rel3_data_stg_val_q) & rel_val_mid_qsel)
    rel_wayF_mid <= ((rel_way_mid_qsel[2] & rel3_data_stg_val_q) & rel_val_mid_qsel)
    rel_wayG_mid <= ((rel_way_mid_qsel[1] & rel3_data_stg_val_q) & rel_val_mid_qsel)
    rel_wayH_mid <= ((rel_way_mid_qsel[0] & rel3_data_stg_val_q) & rel_val_mid_qsel)
    rel_wayA_set <= ((rel_way_qsel_q[7] & rel3_set_stg_val_q) & rel_val_qsel_q)
    rel_wayB_set <= ((rel_way_qsel_q[6] & rel3_set_stg_val_q) & rel_val_qsel_q)
    rel_wayC_set <= ((rel_way_qsel_q[5] & rel3_set_stg_val_q) & rel_val_qsel_q)
    rel_wayD_set <= ((rel_way_qsel_q[4] & rel3_set_stg_val_q) & rel_val_qsel_q)
    rel_wayE_set <= ((rel_way_qsel_q[3] & rel3_set_stg_val_q) & rel_val_qsel_q)
    rel_wayF_set <= ((rel_way_qsel_q[2] & rel3_set_stg_val_q) & rel_val_qsel_q)
    rel_wayG_set <= ((rel_way_qsel_q[1] & rel3_set_stg_val_q) & rel_val_qsel_q)
    rel_wayH_set <= ((rel_way_qsel_q[0] & rel3_set_stg_val_q) & rel_val_qsel_q)
    rel4_dir_way_upd_d <= cat(
      rel_wayA_set, rel_wayB_set, rel_wayC_set, rel_wayD_set, rel_wayE_set, rel_wayF_set,
      rel_wayG_set, rel_wayH_set
    )
    ex4_c_acc_d <= (dcc_dir_ex3_cache_acc & (~(fgen_ex3_stg_flush | spr_xucr0_dcdis)))
    ex5_c_acc_d <= ((((ex4_c_acc_q & (~derat_dir_ex4_wimge_i)) & ex4_hit) & ex4_lru_upd_q) & (~fgen_ex4_stg_flush))
    ex6_c_acc_d <= (ex5_c_acc_q & (~fgen_ex5_stg_flush))
    ex2_congr_cl <= ex2_eff_addr
    ex3_congr_cl_d <= ex2_congr_cl
    ex4_congr_cl_d <= ex3_congr_cl_q
    ex5_congr_cl_d <= ex4_congr_cl_q
    ex6_congr_cl_d <= ex5_congr_cl_q
    ex4_lru_upd_d <= dcc_dir_ex3_lru_upd
    ldpCClass_ldpCClass_0_cclassDummy <= lit(0, width: 6)
    ldpCClass_ldpCClass_1_cclassDummy <= lit(1, width: 6)
    ldpCClass_ldpCClass_2_cclassDummy <= lit(2, width: 6)
    ldpCClass_ldpCClass_3_cclassDummy <= lit(3, width: 6)
    ldpCClass_ldpCClass_4_cclassDummy <= lit(4, width: 6)
    ldpCClass_ldpCClass_5_cclassDummy <= lit(5, width: 6)
    ldpCClass_ldpCClass_6_cclassDummy <= lit(6, width: 6)
    ldpCClass_ldpCClass_7_cclassDummy <= lit(7, width: 6)
    ldpCClass_ldpCClass_8_cclassDummy <= lit(8, width: 6)
    ldpCClass_ldpCClass_9_cclassDummy <= lit(9, width: 6)
    ldpCClass_ldpCClass_10_cclassDummy <= lit(10, width: 6)
    ldpCClass_ldpCClass_11_cclassDummy <= lit(11, width: 6)
    ldpCClass_ldpCClass_12_cclassDummy <= lit(12, width: 6)
    ldpCClass_ldpCClass_13_cclassDummy <= lit(13, width: 6)
    ldpCClass_ldpCClass_14_cclassDummy <= lit(14, width: 6)
    ldpCClass_ldpCClass_15_cclassDummy <= lit(15, width: 6)
    ldpCClass_ldpCClass_16_cclassDummy <= lit(16, width: 6)
    ldpCClass_ldpCClass_17_cclassDummy <= lit(17, width: 6)
    ldpCClass_ldpCClass_18_cclassDummy <= lit(18, width: 6)
    ldpCClass_ldpCClass_19_cclassDummy <= lit(19, width: 6)
    ldpCClass_ldpCClass_20_cclassDummy <= lit(20, width: 6)
    ldpCClass_ldpCClass_21_cclassDummy <= lit(21, width: 6)
    ldpCClass_ldpCClass_22_cclassDummy <= lit(22, width: 6)
    ldpCClass_ldpCClass_23_cclassDummy <= lit(23, width: 6)
    ldpCClass_ldpCClass_24_cclassDummy <= lit(24, width: 6)
    ldpCClass_ldpCClass_25_cclassDummy <= lit(25, width: 6)
    ldpCClass_ldpCClass_26_cclassDummy <= lit(26, width: 6)
    ldpCClass_ldpCClass_27_cclassDummy <= lit(27, width: 6)
    ldpCClass_ldpCClass_28_cclassDummy <= lit(28, width: 6)
    ldpCClass_ldpCClass_29_cclassDummy <= lit(29, width: 6)
    ldpCClass_ldpCClass_30_cclassDummy <= lit(30, width: 6)
    ldpCClass_ldpCClass_31_cclassDummy <= lit(31, width: 6)
    ldpCClass_ldpCClass_32_cclassDummy <= lit(32, width: 6)
    ldpCClass_ldpCClass_33_cclassDummy <= lit(33, width: 6)
    ldpCClass_ldpCClass_34_cclassDummy <= lit(34, width: 6)
    ldpCClass_ldpCClass_35_cclassDummy <= lit(35, width: 6)
    ldpCClass_ldpCClass_36_cclassDummy <= lit(36, width: 6)
    ldpCClass_ldpCClass_37_cclassDummy <= lit(37, width: 6)
    ldpCClass_ldpCClass_38_cclassDummy <= lit(38, width: 6)
    ldpCClass_ldpCClass_39_cclassDummy <= lit(39, width: 6)
    ldpCClass_ldpCClass_40_cclassDummy <= lit(40, width: 6)
    ldpCClass_ldpCClass_41_cclassDummy <= lit(41, width: 6)
    ldpCClass_ldpCClass_42_cclassDummy <= lit(42, width: 6)
    ldpCClass_ldpCClass_43_cclassDummy <= lit(43, width: 6)
    ldpCClass_ldpCClass_44_cclassDummy <= lit(44, width: 6)
    ldpCClass_ldpCClass_45_cclassDummy <= lit(45, width: 6)
    ldpCClass_ldpCClass_46_cclassDummy <= lit(46, width: 6)
    ldpCClass_ldpCClass_47_cclassDummy <= lit(47, width: 6)
    ldpCClass_ldpCClass_48_cclassDummy <= lit(48, width: 6)
    ldpCClass_ldpCClass_49_cclassDummy <= lit(49, width: 6)
    ldpCClass_ldpCClass_50_cclassDummy <= lit(50, width: 6)
    ldpCClass_ldpCClass_51_cclassDummy <= lit(51, width: 6)
    ldpCClass_ldpCClass_52_cclassDummy <= lit(52, width: 6)
    ldpCClass_ldpCClass_53_cclassDummy <= lit(53, width: 6)
    ldpCClass_ldpCClass_54_cclassDummy <= lit(54, width: 6)
    ldpCClass_ldpCClass_55_cclassDummy <= lit(55, width: 6)
    ldpCClass_ldpCClass_56_cclassDummy <= lit(56, width: 6)
    ldpCClass_ldpCClass_57_cclassDummy <= lit(57, width: 6)
    ldpCClass_ldpCClass_58_cclassDummy <= lit(58, width: 6)
    ldpCClass_ldpCClass_59_cclassDummy <= lit(59, width: 6)
    ldpCClass_ldpCClass_60_cclassDummy <= lit(60, width: 6)
    ldpCClass_ldpCClass_61_cclassDummy <= lit(61, width: 6)
    ldpCClass_ldpCClass_62_cclassDummy <= lit(62, width: 6)
    ldpCClass_ldpCClass_63_cclassDummy <= lit(63, width: 6)
    _p0_arr_lru_rd_94 = ((congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_63_63.replicate(7)) | lit(0, width: 7))
    _p0_arr_lru_rd_95 = ((congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_62_62.replicate(7)) | _p0_arr_lru_rd_94)
    _p0_arr_lru_rd_96 = ((congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_61_61.replicate(7)) | _p0_arr_lru_rd_95)
    _p0_arr_lru_rd_97 = ((congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_60_60.replicate(7)) | _p0_arr_lru_rd_96)
    _p0_arr_lru_rd_98 = ((congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_59_59.replicate(7)) | _p0_arr_lru_rd_97)
    _p0_arr_lru_rd_99 = ((congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_58_58.replicate(7)) | _p0_arr_lru_rd_98)
    _p0_arr_lru_rd_100 = ((congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_57_57.replicate(7)) | _p0_arr_lru_rd_99)
    _p0_arr_lru_rd_101 = ((congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_56_56.replicate(7)) | _p0_arr_lru_rd_100)
    _p0_arr_lru_rd_102 = ((congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_55_55.replicate(7)) | _p0_arr_lru_rd_101)
    _p0_arr_lru_rd_103 = ((congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_54_54.replicate(7)) | _p0_arr_lru_rd_102)
    _p0_arr_lru_rd_104 = ((congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_53_53.replicate(7)) | _p0_arr_lru_rd_103)
    _p0_arr_lru_rd_105 = ((congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_52_52.replicate(7)) | _p0_arr_lru_rd_104)
    _p0_arr_lru_rd_106 = ((congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_51_51.replicate(7)) | _p0_arr_lru_rd_105)
    _p0_arr_lru_rd_107 = ((congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_50_50.replicate(7)) | _p0_arr_lru_rd_106)
    _p0_arr_lru_rd_108 = ((congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_49_49.replicate(7)) | _p0_arr_lru_rd_107)
    _p0_arr_lru_rd_109 = ((congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_48_48.replicate(7)) | _p0_arr_lru_rd_108)
    _p0_arr_lru_rd_110 = ((congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_47_47.replicate(7)) | _p0_arr_lru_rd_109)
    _p0_arr_lru_rd_111 = ((congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_46_46.replicate(7)) | _p0_arr_lru_rd_110)
    _p0_arr_lru_rd_112 = ((congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_45_45.replicate(7)) | _p0_arr_lru_rd_111)
    _p0_arr_lru_rd_113 = ((congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_44_44.replicate(7)) | _p0_arr_lru_rd_112)
    _p0_arr_lru_rd_114 = ((congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_43_43.replicate(7)) | _p0_arr_lru_rd_113)
    _p0_arr_lru_rd_115 = ((congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_42_42.replicate(7)) | _p0_arr_lru_rd_114)
    _p0_arr_lru_rd_116 = ((congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_41_41.replicate(7)) | _p0_arr_lru_rd_115)
    _p0_arr_lru_rd_117 = ((congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_40_40.replicate(7)) | _p0_arr_lru_rd_116)
    _p0_arr_lru_rd_118 = ((congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_39_39.replicate(7)) | _p0_arr_lru_rd_117)
    _p0_arr_lru_rd_119 = ((congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_38_38.replicate(7)) | _p0_arr_lru_rd_118)
    _p0_arr_lru_rd_120 = ((congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_37_37.replicate(7)) | _p0_arr_lru_rd_119)
    _p0_arr_lru_rd_121 = ((congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_36_36.replicate(7)) | _p0_arr_lru_rd_120)
    _p0_arr_lru_rd_122 = ((congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_35_35.replicate(7)) | _p0_arr_lru_rd_121)
    _p0_arr_lru_rd_123 = ((congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_34_34.replicate(7)) | _p0_arr_lru_rd_122)
    _p0_arr_lru_rd_124 = ((congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_33_33.replicate(7)) | _p0_arr_lru_rd_123)
    _p0_arr_lru_rd_125 = ((congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_32_32.replicate(7)) | _p0_arr_lru_rd_124)
    _p0_arr_lru_rd_126 = ((congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_31_31.replicate(7)) | _p0_arr_lru_rd_125)
    _p0_arr_lru_rd_127 = ((congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_30_30.replicate(7)) | _p0_arr_lru_rd_126)
    _p0_arr_lru_rd_128 = ((congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_29_29.replicate(7)) | _p0_arr_lru_rd_127)
    _p0_arr_lru_rd_129 = ((congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_28_28.replicate(7)) | _p0_arr_lru_rd_128)
    _p0_arr_lru_rd_130 = ((congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_27_27.replicate(7)) | _p0_arr_lru_rd_129)
    _p0_arr_lru_rd_131 = ((congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_26_26.replicate(7)) | _p0_arr_lru_rd_130)
    _p0_arr_lru_rd_132 = ((congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_25_25.replicate(7)) | _p0_arr_lru_rd_131)
    _p0_arr_lru_rd_133 = ((congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_24_24.replicate(7)) | _p0_arr_lru_rd_132)
    _p0_arr_lru_rd_134 = ((congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_23_23.replicate(7)) | _p0_arr_lru_rd_133)
    _p0_arr_lru_rd_135 = ((congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_22_22.replicate(7)) | _p0_arr_lru_rd_134)
    _p0_arr_lru_rd_136 = ((congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_21_21.replicate(7)) | _p0_arr_lru_rd_135)
    _p0_arr_lru_rd_137 = ((congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_20_20.replicate(7)) | _p0_arr_lru_rd_136)
    _p0_arr_lru_rd_138 = ((congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_19_19.replicate(7)) | _p0_arr_lru_rd_137)
    _p0_arr_lru_rd_139 = ((congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_18_18.replicate(7)) | _p0_arr_lru_rd_138)
    _p0_arr_lru_rd_140 = ((congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_17_17.replicate(7)) | _p0_arr_lru_rd_139)
    _p0_arr_lru_rd_141 = ((congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_16_16.replicate(7)) | _p0_arr_lru_rd_140)
    _p0_arr_lru_rd_142 = ((congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_15_15.replicate(7)) | _p0_arr_lru_rd_141)
    _p0_arr_lru_rd_143 = ((congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_14_14.replicate(7)) | _p0_arr_lru_rd_142)
    _p0_arr_lru_rd_144 = ((congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_13_13.replicate(7)) | _p0_arr_lru_rd_143)
    _p0_arr_lru_rd_145 = ((congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_12_12.replicate(7)) | _p0_arr_lru_rd_144)
    _p0_arr_lru_rd_146 = ((congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_11_11.replicate(7)) | _p0_arr_lru_rd_145)
    _p0_arr_lru_rd_147 = ((congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_10_10.replicate(7)) | _p0_arr_lru_rd_146)
    _p0_arr_lru_rd_148 = ((congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_9_9.replicate(7)) | _p0_arr_lru_rd_147)
    _p0_arr_lru_rd_149 = ((congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_8_8.replicate(7)) | _p0_arr_lru_rd_148)
    _p0_arr_lru_rd_150 = ((congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_7_7.replicate(7)) | _p0_arr_lru_rd_149)
    _p0_arr_lru_rd_151 = ((congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_6_6.replicate(7)) | _p0_arr_lru_rd_150)
    _p0_arr_lru_rd_152 = ((congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_5_5.replicate(7)) | _p0_arr_lru_rd_151)
    _p0_arr_lru_rd_153 = ((congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_4_4.replicate(7)) | _p0_arr_lru_rd_152)
    _p0_arr_lru_rd_154 = ((congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_3_3.replicate(7)) | _p0_arr_lru_rd_153)
    _p0_arr_lru_rd_155 = ((congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_2_2.replicate(7)) | _p0_arr_lru_rd_154)
    _p0_arr_lru_rd_156 = ((congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_1_1.replicate(7)) | _p0_arr_lru_rd_155)
    p0_arr_lru_rd <= ((congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_dout & ex4_congr_cl_1hot_0_0.replicate(7)) | _p0_arr_lru_rd_156)
    congr_cl_ex4_ex5_cmp_d <= (ex3_congr_cl_q == ex4_congr_cl_q)
    congr_cl_ex4_ex6_cmp_d <= (ex3_congr_cl_q == ex5_congr_cl_q)
    congr_cl_ex4_stq3_cmp_d <= (ex3_congr_cl_q == stq2_congr_cl_q)
    congr_cl_ex4_stq4_cmp_d <= (ex3_congr_cl_q == stq3_congr_cl_q)
    congr_cl_ex4_ex5_m <= (congr_cl_ex4_ex5_cmp_q & ex5_c_acc_q)
    congr_cl_ex4_ex6_m <= (congr_cl_ex4_ex6_cmp_q & ex6_c_acc_q)
    congr_cl_ex4_stq3_m <= (congr_cl_ex4_stq3_cmp_q & stq3_val_wen)
    congr_cl_ex4_stq4_m <= (congr_cl_ex4_stq4_cmp_q & stq4_val_wen_q)
    ex4_lru_arr_sel <= (~reduce_or(congr_cl_ex4_byp))
    _lq_congr_cl_lru_d_157 = ((ex5_lru_upd & congr_cl_ex4_sel_3_3.replicate(7)) | (stq3_lru_upd & congr_cl_ex4_sel_2_2.replicate(7)))
    _lq_congr_cl_lru_d_158 = ((_lq_congr_cl_lru_d_157 | (ex6_lru_upd_q & congr_cl_ex4_sel_1_1.replicate(7))) | (stq4_lru_upd_q & congr_cl_ex4_sel_0_0.replicate(7)))
    lq_congr_cl_lru_d <= (_lq_congr_cl_lru_d_158 | (p0_arr_lru_rd & ex4_lru_arr_sel.replicate(7)))
    lq_op_lru <= lq_congr_cl_lru_q
    hit_wayA_upd <= cat(lit(3, width: 2), lq_op_lru[4], lit(1, width: 1), lq_op_lru[2..0])
    hit_wayB_upd <= cat(lit(3, width: 2), lq_op_lru[4], lit(0, width: 1), lq_op_lru[2..0])
    hit_wayC_upd <= cat(lit(2, width: 2), lq_op_lru[4..3], lit(1, width: 1), lq_op_lru[1..0])
    hit_wayD_upd <= cat(lit(2, width: 2), lq_op_lru[4..3], lit(0, width: 1), lq_op_lru[1..0])
    hit_wayE_upd <= cat(
      lit(0, width: 1), lq_op_lru[5], lit(1, width: 1), lq_op_lru[3..2], lit(1, width: 1),
      lq_op_lru[0]
    )
    hit_wayF_upd <= cat(
      lit(0, width: 1), lq_op_lru[5], lit(1, width: 1), lq_op_lru[3..2], lit(0, width: 1),
      lq_op_lru[0]
    )
    hit_wayG_upd <= cat(lit(0, width: 1), lq_op_lru[5], lit(0, width: 1), lq_op_lru[3..1], lit(1, width: 1))
    hit_wayh_upd <= cat(lit(0, width: 1), lq_op_lru[5], lit(0, width: 1), lq_op_lru[3..1], lit(0, width: 1))
    ldst_hit_vector_d <= cat(
      ex4_way_hit_a, ex4_way_hit_b, ex4_way_hit_c, ex4_way_hit_d, ex4_way_hit_e, ex4_way_hit_f,
      ex4_way_hit_g, ex4_way_hit_h
    )
    _ldst_hit_lru_upd_159 = ((hit_wayA_upd & ldst_hit_vector_q[7].replicate(7)) | (hit_wayB_upd & ldst_hit_vector_q[6].replicate(7)))
    _ldst_hit_lru_upd_160 = ((_ldst_hit_lru_upd_159 | (hit_wayC_upd & ldst_hit_vector_q[5].replicate(7))) | (hit_wayD_upd & ldst_hit_vector_q[4].replicate(7)))
    _ldst_hit_lru_upd_161 = ((_ldst_hit_lru_upd_160 | (hit_wayE_upd & ldst_hit_vector_q[3].replicate(7))) | (hit_wayF_upd & ldst_hit_vector_q[2].replicate(7)))
    ldst_hit_lru_upd <= ((_ldst_hit_lru_upd_161 | (hit_wayG_upd & ldst_hit_vector_q[1].replicate(7))) | (hit_wayh_upd & ldst_hit_vector_q[0].replicate(7)))
    ex5_lru_upd <= mux(ex5_c_acc_q, ldst_hit_lru_upd, lq_op_lru)
    ex6_lru_upd_d <= ex5_lru_upd
    rel_way_dwen <= cat(
      ((rel_wayA_clr | rel_wayA_mid) | stq_wayA_hit), ((rel_wayB_clr | rel_wayB_mid) | stq_wayB_hit),
      ((rel_wayC_clr | rel_wayC_mid) | stq_wayC_hit), ((rel_wayD_clr | rel_wayD_mid) | stq_wayD_hit),
      ((rel_wayE_clr | rel_wayE_mid) | stq_wayE_hit), ((rel_wayF_clr | rel_wayF_mid) | stq_wayF_hit),
      ((rel_wayG_clr | rel_wayG_mid) | stq_wayG_hit), ((rel_wayH_clr | rel_wayH_mid) | stq_wayH_hit)
    )
    dir_dcc_rel3_dcarr_upd <= (rel3_clr_stg_val_q | rel3_data_stg_val_q)
    stq4_dcarr_way_en_d <= rel_way_dwen
    congr_cl_act_d <= (ex5_c_acc_q | stq3_val_wen)
    lruUpd_lruUpd_0_cclassDummy <= lit(0, width: 6)
    lruUpd_lruUpd_1_cclassDummy <= lit(1, width: 6)
    lruUpd_lruUpd_2_cclassDummy <= lit(2, width: 6)
    lruUpd_lruUpd_3_cclassDummy <= lit(3, width: 6)
    lruUpd_lruUpd_4_cclassDummy <= lit(4, width: 6)
    lruUpd_lruUpd_5_cclassDummy <= lit(5, width: 6)
    lruUpd_lruUpd_6_cclassDummy <= lit(6, width: 6)
    lruUpd_lruUpd_7_cclassDummy <= lit(7, width: 6)
    lruUpd_lruUpd_8_cclassDummy <= lit(8, width: 6)
    lruUpd_lruUpd_9_cclassDummy <= lit(9, width: 6)
    lruUpd_lruUpd_10_cclassDummy <= lit(10, width: 6)
    lruUpd_lruUpd_11_cclassDummy <= lit(11, width: 6)
    lruUpd_lruUpd_12_cclassDummy <= lit(12, width: 6)
    lruUpd_lruUpd_13_cclassDummy <= lit(13, width: 6)
    lruUpd_lruUpd_14_cclassDummy <= lit(14, width: 6)
    lruUpd_lruUpd_15_cclassDummy <= lit(15, width: 6)
    lruUpd_lruUpd_16_cclassDummy <= lit(16, width: 6)
    lruUpd_lruUpd_17_cclassDummy <= lit(17, width: 6)
    lruUpd_lruUpd_18_cclassDummy <= lit(18, width: 6)
    lruUpd_lruUpd_19_cclassDummy <= lit(19, width: 6)
    lruUpd_lruUpd_20_cclassDummy <= lit(20, width: 6)
    lruUpd_lruUpd_21_cclassDummy <= lit(21, width: 6)
    lruUpd_lruUpd_22_cclassDummy <= lit(22, width: 6)
    lruUpd_lruUpd_23_cclassDummy <= lit(23, width: 6)
    lruUpd_lruUpd_24_cclassDummy <= lit(24, width: 6)
    lruUpd_lruUpd_25_cclassDummy <= lit(25, width: 6)
    lruUpd_lruUpd_26_cclassDummy <= lit(26, width: 6)
    lruUpd_lruUpd_27_cclassDummy <= lit(27, width: 6)
    lruUpd_lruUpd_28_cclassDummy <= lit(28, width: 6)
    lruUpd_lruUpd_29_cclassDummy <= lit(29, width: 6)
    lruUpd_lruUpd_30_cclassDummy <= lit(30, width: 6)
    lruUpd_lruUpd_31_cclassDummy <= lit(31, width: 6)
    lruUpd_lruUpd_32_cclassDummy <= lit(32, width: 6)
    lruUpd_lruUpd_33_cclassDummy <= lit(33, width: 6)
    lruUpd_lruUpd_34_cclassDummy <= lit(34, width: 6)
    lruUpd_lruUpd_35_cclassDummy <= lit(35, width: 6)
    lruUpd_lruUpd_36_cclassDummy <= lit(36, width: 6)
    lruUpd_lruUpd_37_cclassDummy <= lit(37, width: 6)
    lruUpd_lruUpd_38_cclassDummy <= lit(38, width: 6)
    lruUpd_lruUpd_39_cclassDummy <= lit(39, width: 6)
    lruUpd_lruUpd_40_cclassDummy <= lit(40, width: 6)
    lruUpd_lruUpd_41_cclassDummy <= lit(41, width: 6)
    lruUpd_lruUpd_42_cclassDummy <= lit(42, width: 6)
    lruUpd_lruUpd_43_cclassDummy <= lit(43, width: 6)
    lruUpd_lruUpd_44_cclassDummy <= lit(44, width: 6)
    lruUpd_lruUpd_45_cclassDummy <= lit(45, width: 6)
    lruUpd_lruUpd_46_cclassDummy <= lit(46, width: 6)
    lruUpd_lruUpd_47_cclassDummy <= lit(47, width: 6)
    lruUpd_lruUpd_48_cclassDummy <= lit(48, width: 6)
    lruUpd_lruUpd_49_cclassDummy <= lit(49, width: 6)
    lruUpd_lruUpd_50_cclassDummy <= lit(50, width: 6)
    lruUpd_lruUpd_51_cclassDummy <= lit(51, width: 6)
    lruUpd_lruUpd_52_cclassDummy <= lit(52, width: 6)
    lruUpd_lruUpd_53_cclassDummy <= lit(53, width: 6)
    lruUpd_lruUpd_54_cclassDummy <= lit(54, width: 6)
    lruUpd_lruUpd_55_cclassDummy <= lit(55, width: 6)
    lruUpd_lruUpd_56_cclassDummy <= lit(56, width: 6)
    lruUpd_lruUpd_57_cclassDummy <= lit(57, width: 6)
    lruUpd_lruUpd_58_cclassDummy <= lit(58, width: 6)
    lruUpd_lruUpd_59_cclassDummy <= lit(59, width: 6)
    lruUpd_lruUpd_60_cclassDummy <= lit(60, width: 6)
    lruUpd_lruUpd_61_cclassDummy <= lit(61, width: 6)
    lruUpd_lruUpd_62_cclassDummy <= lit(62, width: 6)
    lruUpd_lruUpd_63_cclassDummy <= lit(63, width: 6)
    rel_way_clr_a <= rel_wayA_clr
    rel_way_clr_b <= rel_wayB_clr
    rel_way_clr_c <= rel_wayC_clr
    rel_way_clr_d <= rel_wayD_clr
    rel_way_clr_e <= rel_wayE_clr
    rel_way_clr_f <= rel_wayF_clr
    rel_way_clr_g <= rel_wayG_clr
    rel_way_clr_h <= rel_wayH_clr
    rel_way_upd_a <= rel4_dir_way_upd_q[7]
    rel_way_upd_b <= rel4_dir_way_upd_q[6]
    rel_way_upd_c <= rel4_dir_way_upd_q[5]
    rel_way_upd_d <= rel4_dir_way_upd_q[4]
    rel_way_upd_e <= rel4_dir_way_upd_q[3]
    rel_way_upd_f <= rel4_dir_way_upd_q[2]
    rel_way_upd_g <= rel4_dir_way_upd_q[1]
    rel_way_upd_h <= rel4_dir_way_upd_q[0]
    rel_way_wen_a <= rel_wayA_set
    rel_way_wen_b <= rel_wayB_set
    rel_way_wen_c <= rel_wayC_set
    rel_way_wen_d <= rel_wayD_set
    rel_way_wen_e <= rel_wayE_set
    rel_way_wen_f <= rel_wayF_set
    rel_way_wen_g <= rel_wayG_set
    rel_way_wen_h <= rel_wayH_set
    dir_dcc_ex5_dir_lru <= lq_op_lru
    stq4_dcarr_way_en <= stq4_dcarr_way_en_q
    lq_xu_spr_xucr0_clo <= xucr0_clo_q
    rel3_dir_wr_val <= rel3_set_stg_val_q
    rel3_dir_wr_addr <= stq3_congr_cl_q
    _siv_162 = cat(
      congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_scout, rel2_xucr2_rmt_reg_scout,
      spr_xucr0_wlk_reg_scout, lq_congr_cl_lru_reg_scout, ldst_hit_vector_reg_scout,
      rel_congr_cl_lru_reg_scout, ex3_congr_cl_reg_scout, ex4_congr_cl_reg_scout,
      ex5_congr_cl_reg_scout, ex6_congr_cl_reg_scout, stq2_congr_cl_reg_scout,
      stq3_congr_cl_reg_scout, stq4_congr_cl_reg_scout, congr_cl_stq2_ex5_cmp_reg_scout,
      congr_cl_stq2_ex6_cmp_reg_scout, congr_cl_stq2_stq3_cmp_reg_scout,
      congr_cl_stq2_stq4_cmp_reg_scout, congr_cl_ex4_ex5_cmp_reg_scout,
      congr_cl_ex4_ex6_cmp_reg_scout, congr_cl_ex4_stq3_cmp_reg_scout,
      congr_cl_ex4_stq4_cmp_reg_scout, ex6_lru_upd_reg_scout, rel2_clr_stg_val_reg_scout,
      rel3_clr_stg_val_reg_scout, rel2_data_stg_val_reg_scout, rel3_data_stg_val_reg_scout,
      ex4_c_acc_reg_scout, ex5_c_acc_reg_scout, ex6_c_acc_reg_scout, stq4_val_wen_reg_scout,
      stq4_lru_upd_reg_scout, rel2_rel_tag_reg_scout, rel3_rel_tag_reg_scout,
      rel2_set_stg_val_reg_scout, rel3_set_stg_val_reg_scout, rel3_wlock_reg_scout,
      reld_q_sel_reg_scout, rel_way_qsel_reg_scout, rel_val_qsel_reg_scout,
      rel4_dir_way_upd_reg_scout, reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_scout,
      reld_q_way_reld_q_way_0_reld_q_way_reg_scout, reld_q_way_reld_q_way_1_reld_q_way_reg_scout,
      reld_q_way_reld_q_way_2_reld_q_way_reg_scout, reld_q_way_reld_q_way_3_reld_q_way_reg_scout,
      reld_q_way_reld_q_way_4_reld_q_way_reg_scout, reld_q_way_reld_q_way_5_reld_q_way_reg_scout,
      reld_q_way_reld_q_way_6_reld_q_way_reg_scout, reld_q_way_reld_q_way_7_reld_q_way_reg_scout,
      reld_q_val_reg_scout, reld_q_lock_reg_scout, rel3_m_q_way_reg_scout, ex4_lru_upd_reg_scout,
      rel2_lock_en_reg_scout, rel3_lock_en_reg_scout, xucr0_clo_reg_scout,
      stq4_dcarr_way_en_reg_scout, stq2_class_id_reg_scout, stq2_val_reg_scout, stq3_val_reg_scout,
      congr_cl_act_reg_scout
    )
    siv <= cat(_siv_162, scan_in)
    scan_out <= congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_scout[6]
    congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_din <= congr_cl_lru_d_447_441
    congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_din <= congr_cl_lru_d_440_434
    congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_din <= congr_cl_lru_d_433_427
    congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_din <= congr_cl_lru_d_426_420
    congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_din <= congr_cl_lru_d_419_413
    congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_din <= congr_cl_lru_d_412_406
    congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_din <= congr_cl_lru_d_405_399
    congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_din <= congr_cl_lru_d_398_392
    congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_din <= congr_cl_lru_d_391_385
    congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_din <= congr_cl_lru_d_384_378
    congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_din <= congr_cl_lru_d_377_371
    congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_din <= congr_cl_lru_d_370_364
    congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_din <= congr_cl_lru_d_363_357
    congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_din <= congr_cl_lru_d_356_350
    congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_din <= congr_cl_lru_d_349_343
    congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_din <= congr_cl_lru_d_342_336
    congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_din <= congr_cl_lru_d_335_329
    congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_din <= congr_cl_lru_d_328_322
    congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_din <= congr_cl_lru_d_321_315
    congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_din <= congr_cl_lru_d_314_308
    congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_din <= congr_cl_lru_d_307_301
    congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_din <= congr_cl_lru_d_300_294
    congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_din <= congr_cl_lru_d_293_287
    congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_din <= congr_cl_lru_d_286_280
    congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_din <= congr_cl_lru_d_279_273
    congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_din <= congr_cl_lru_d_272_266
    congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_din <= congr_cl_lru_d_265_259
    congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_din <= congr_cl_lru_d_258_252
    congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_din <= congr_cl_lru_d_251_245
    congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_din <= congr_cl_lru_d_244_238
    congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_din <= congr_cl_lru_d_237_231
    congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_din <= congr_cl_lru_d_230_224
    congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_din <= congr_cl_lru_d_223_217
    congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_din <= congr_cl_lru_d_216_210
    congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_din <= congr_cl_lru_d_209_203
    congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_din <= congr_cl_lru_d_202_196
    congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_din <= congr_cl_lru_d_195_189
    congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_din <= congr_cl_lru_d_188_182
    congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_din <= congr_cl_lru_d_181_175
    congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_din <= congr_cl_lru_d_174_168
    congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_din <= congr_cl_lru_d_167_161
    congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_din <= congr_cl_lru_d_160_154
    congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_din <= congr_cl_lru_d_153_147
    congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_din <= congr_cl_lru_d_146_140
    congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_din <= congr_cl_lru_d_139_133
    congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_din <= congr_cl_lru_d_132_126
    congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_din <= congr_cl_lru_d_125_119
    congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_din <= congr_cl_lru_d_118_112
    congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_din <= congr_cl_lru_d_111_105
    congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_din <= congr_cl_lru_d_104_98
    congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_din <= congr_cl_lru_d_97_91
    congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_din <= congr_cl_lru_d_90_84
    congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_din <= congr_cl_lru_d_83_77
    congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_din <= congr_cl_lru_d_76_70
    congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_din <= congr_cl_lru_d_69_63
    congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_din <= congr_cl_lru_d_62_56
    congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_din <= congr_cl_lru_d_55_49
    congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_din <= congr_cl_lru_d_48_42
    congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_din <= congr_cl_lru_d_41_35
    congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_din <= congr_cl_lru_d_34_28
    congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_din <= congr_cl_lru_d_27_21
    congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_din <= congr_cl_lru_d_20_14
    congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_scin <= cat(
      congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_scout[5..0],
      congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_scout[6]
    )
    congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_din <= congr_cl_lru_d_13_7
    congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_scin <= cat(congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_scout[5..0], rel2_xucr2_rmt_reg_scout[31])
    congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_din <= congr_cl_lru_d_6_0
    rel2_xucr2_rmt_reg_scin <= cat(rel2_xucr2_rmt_reg_scout[30..0], spr_xucr0_wlk_reg_scout)
    spr_xucr0_wlk_reg_scin <= lq_congr_cl_lru_reg_scout[6]
    lq_congr_cl_lru_reg_scin <= cat(lq_congr_cl_lru_reg_scout[5..0], ldst_hit_vector_reg_scout[7])
    ldst_hit_vector_reg_scin <= cat(ldst_hit_vector_reg_scout[6..0], rel_congr_cl_lru_reg_scout[6])
    rel_congr_cl_lru_reg_scin <= cat(rel_congr_cl_lru_reg_scout[5..0], ex3_congr_cl_reg_scout[5])
    ex3_congr_cl_reg_scin <= cat(ex3_congr_cl_reg_scout[4..0], ex4_congr_cl_reg_scout[5])
    ex4_congr_cl_reg_scin <= cat(ex4_congr_cl_reg_scout[4..0], ex5_congr_cl_reg_scout[5])
    ex5_congr_cl_reg_scin <= cat(ex5_congr_cl_reg_scout[4..0], ex6_congr_cl_reg_scout[5])
    ex6_congr_cl_reg_scin <= cat(ex6_congr_cl_reg_scout[4..0], stq2_congr_cl_reg_scout[5])
    stq2_congr_cl_reg_scin <= cat(stq2_congr_cl_reg_scout[4..0], stq3_congr_cl_reg_scout[5])
    stq3_congr_cl_reg_scin <= cat(stq3_congr_cl_reg_scout[4..0], stq4_congr_cl_reg_scout[5])
    stq4_congr_cl_reg_scin <= cat(stq4_congr_cl_reg_scout[4..0], congr_cl_stq2_ex5_cmp_reg_scout)
    congr_cl_stq2_ex5_cmp_reg_scin <= congr_cl_stq2_ex6_cmp_reg_scout
    congr_cl_stq2_ex6_cmp_reg_scin <= congr_cl_stq2_stq3_cmp_reg_scout
    congr_cl_stq2_stq3_cmp_reg_scin <= congr_cl_stq2_stq4_cmp_reg_scout
    congr_cl_stq2_stq4_cmp_reg_scin <= congr_cl_ex4_ex5_cmp_reg_scout
    congr_cl_ex4_ex5_cmp_reg_scin <= congr_cl_ex4_ex6_cmp_reg_scout
    congr_cl_ex4_ex6_cmp_reg_scin <= congr_cl_ex4_stq3_cmp_reg_scout
    congr_cl_ex4_stq3_cmp_reg_scin <= congr_cl_ex4_stq4_cmp_reg_scout
    congr_cl_ex4_stq4_cmp_reg_scin <= ex6_lru_upd_reg_scout[6]
    ex6_lru_upd_reg_scin <= cat(ex6_lru_upd_reg_scout[5..0], rel2_clr_stg_val_reg_scout)
    rel2_clr_stg_val_reg_scin <= rel3_clr_stg_val_reg_scout
    rel3_clr_stg_val_reg_scin <= rel2_data_stg_val_reg_scout
    rel2_data_stg_val_reg_scin <= rel3_data_stg_val_reg_scout
    rel3_data_stg_val_reg_scin <= ex4_c_acc_reg_scout
    ex4_c_acc_reg_scin <= ex5_c_acc_reg_scout
    ex5_c_acc_reg_scin <= ex6_c_acc_reg_scout
    ex6_c_acc_reg_scin <= stq4_val_wen_reg_scout
    stq4_val_wen_reg_scin <= stq4_lru_upd_reg_scout[6]
    stq4_lru_upd_reg_scin <= cat(stq4_lru_upd_reg_scout[5..0], rel2_rel_tag_reg_scout[3])
    rel2_rel_tag_reg_scin <= cat(rel2_rel_tag_reg_scout[2..0], rel3_rel_tag_reg_scout[3])
    rel3_rel_tag_reg_scin <= cat(rel3_rel_tag_reg_scout[2..0], rel2_set_stg_val_reg_scout)
    rel2_set_stg_val_reg_scin <= rel3_set_stg_val_reg_scout
    rel3_set_stg_val_reg_scin <= rel3_wlock_reg_scout[7]
    rel3_wlock_reg_scin <= cat(rel3_wlock_reg_scout[6..0], reld_q_sel_reg_scout[7])
    reld_q_sel_reg_scin <= cat(reld_q_sel_reg_scout[6..0], rel_way_qsel_reg_scout[7])
    rel_way_qsel_reg_scin <= cat(rel_way_qsel_reg_scout[6..0], rel_val_qsel_reg_scout)
    rel_val_qsel_reg_scin <= rel4_dir_way_upd_reg_scout[7]
    rel4_dir_way_upd_reg_scin <= cat(
      rel4_dir_way_upd_reg_scout[6..0],
      reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_scout[5]
    )
    reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_act <= reld_q_set_7_7
    reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_scin <= cat(
      reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_scout[4..0],
      reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_scout[5]
    )
    reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_din <= reld_q_congr_cl_d_47_42
    reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_act <= reld_q_set_6_6
    reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_scin <= cat(
      reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_scout[4..0],
      reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_scout[5]
    )
    reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_din <= reld_q_congr_cl_d_41_36
    reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_act <= reld_q_set_5_5
    reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_scin <= cat(
      reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_scout[4..0],
      reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_scout[5]
    )
    reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_din <= reld_q_congr_cl_d_35_30
    reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_act <= reld_q_set_4_4
    reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_scin <= cat(
      reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_scout[4..0],
      reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_scout[5]
    )
    reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_din <= reld_q_congr_cl_d_29_24
    reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_act <= reld_q_set_3_3
    reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_scin <= cat(
      reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_scout[4..0],
      reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_scout[5]
    )
    reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_din <= reld_q_congr_cl_d_23_18
    reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_act <= reld_q_set_2_2
    reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_scin <= cat(
      reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_scout[4..0],
      reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_scout[5]
    )
    reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_din <= reld_q_congr_cl_d_17_12
    reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_act <= reld_q_set_1_1
    reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_scin <= cat(
      reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_scout[4..0],
      reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_scout[5]
    )
    reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_din <= reld_q_congr_cl_d_11_6
    reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_act <= reld_q_set_0_0
    reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_scin <= cat(
      reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_scout[4..0],
      reld_q_way_reld_q_way_0_reld_q_way_reg_scout[7]
    )
    reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_din <= reld_q_congr_cl_d_5_0
    reld_q_way_reld_q_way_0_reld_q_way_reg_act <= reld_q_set_7_7
    reld_q_way_reld_q_way_0_reld_q_way_reg_scin <= cat(
      reld_q_way_reld_q_way_0_reld_q_way_reg_scout[6..0],
      reld_q_way_reld_q_way_1_reld_q_way_reg_scout[7]
    )
    reld_q_way_reld_q_way_0_reld_q_way_reg_din <= reld_q_way_d_63_56
    reld_q_way_reld_q_way_1_reld_q_way_reg_act <= reld_q_set_6_6
    reld_q_way_reld_q_way_1_reld_q_way_reg_scin <= cat(
      reld_q_way_reld_q_way_1_reld_q_way_reg_scout[6..0],
      reld_q_way_reld_q_way_2_reld_q_way_reg_scout[7]
    )
    reld_q_way_reld_q_way_1_reld_q_way_reg_din <= reld_q_way_d_55_48
    reld_q_way_reld_q_way_2_reld_q_way_reg_act <= reld_q_set_5_5
    reld_q_way_reld_q_way_2_reld_q_way_reg_scin <= cat(
      reld_q_way_reld_q_way_2_reld_q_way_reg_scout[6..0],
      reld_q_way_reld_q_way_3_reld_q_way_reg_scout[7]
    )
    reld_q_way_reld_q_way_2_reld_q_way_reg_din <= reld_q_way_d_47_40
    reld_q_way_reld_q_way_3_reld_q_way_reg_act <= reld_q_set_4_4
    reld_q_way_reld_q_way_3_reld_q_way_reg_scin <= cat(
      reld_q_way_reld_q_way_3_reld_q_way_reg_scout[6..0],
      reld_q_way_reld_q_way_4_reld_q_way_reg_scout[7]
    )
    reld_q_way_reld_q_way_3_reld_q_way_reg_din <= reld_q_way_d_39_32
    reld_q_way_reld_q_way_4_reld_q_way_reg_act <= reld_q_set_3_3
    reld_q_way_reld_q_way_4_reld_q_way_reg_scin <= cat(
      reld_q_way_reld_q_way_4_reld_q_way_reg_scout[6..0],
      reld_q_way_reld_q_way_5_reld_q_way_reg_scout[7]
    )
    reld_q_way_reld_q_way_4_reld_q_way_reg_din <= reld_q_way_d_31_24
    reld_q_way_reld_q_way_5_reld_q_way_reg_act <= reld_q_set_2_2
    reld_q_way_reld_q_way_5_reld_q_way_reg_scin <= cat(
      reld_q_way_reld_q_way_5_reld_q_way_reg_scout[6..0],
      reld_q_way_reld_q_way_6_reld_q_way_reg_scout[7]
    )
    reld_q_way_reld_q_way_5_reld_q_way_reg_din <= reld_q_way_d_23_16
    reld_q_way_reld_q_way_6_reld_q_way_reg_act <= reld_q_set_1_1
    reld_q_way_reld_q_way_6_reld_q_way_reg_scin <= cat(
      reld_q_way_reld_q_way_6_reld_q_way_reg_scout[6..0],
      reld_q_way_reld_q_way_7_reld_q_way_reg_scout[7]
    )
    reld_q_way_reld_q_way_6_reld_q_way_reg_din <= reld_q_way_d_15_8
    reld_q_way_reld_q_way_7_reld_q_way_reg_act <= reld_q_set_0_0
    reld_q_way_reld_q_way_7_reld_q_way_reg_scin <= cat(reld_q_way_reld_q_way_7_reld_q_way_reg_scout[6..0], reld_q_val_reg_scout[7])
    reld_q_way_reld_q_way_7_reld_q_way_reg_din <= reld_q_way_d_7_0
    reld_q_val_reg_scin <= cat(reld_q_val_reg_scout[6..0], reld_q_lock_reg_scout[7])
    reld_q_lock_reg_scin <= cat(reld_q_lock_reg_scout[6..0], rel3_m_q_way_reg_scout[7])
    rel3_m_q_way_reg_scin <= cat(rel3_m_q_way_reg_scout[6..0], ex4_lru_upd_reg_scout)
    ex4_lru_upd_reg_scin <= rel2_lock_en_reg_scout
    rel2_lock_en_reg_scin <= rel3_lock_en_reg_scout
    rel3_lock_en_reg_scin <= xucr0_clo_reg_scout
    xucr0_clo_reg_scin <= stq4_dcarr_way_en_reg_scout[7]
    stq4_dcarr_way_en_reg_scin <= cat(stq4_dcarr_way_en_reg_scout[6..0], stq2_class_id_reg_scout[1])
    stq2_class_id_reg_scin <= cat(stq2_class_id_reg_scout[0], stq2_val_reg_scout)
    stq2_val_reg_scin <= stq3_val_reg_scout
    stq3_val_reg_scin <= congr_cl_act_reg_scout
    congr_cl_act_reg_scin <= scan_in
    stq1_congr_cl_0_0 <= (lsq_ctl_stq1_addr[0] | spr_xucr0_cls)
    stq1_congr_cl_5_1 <= lsq_ctl_stq1_addr[5..1]
    stq1_congr_cl <= cat(stq1_congr_cl_5_1, stq1_congr_cl_0_0)
    stq2_congr_cl_1hot_0_0 <= (stpCClass_stpCClass_63_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_1_1 <= (stpCClass_stpCClass_62_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_2_2 <= (stpCClass_stpCClass_61_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_3_3 <= (stpCClass_stpCClass_60_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_4_4 <= (stpCClass_stpCClass_59_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_5_5 <= (stpCClass_stpCClass_58_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_6_6 <= (stpCClass_stpCClass_57_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_7_7 <= (stpCClass_stpCClass_56_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_8_8 <= (stpCClass_stpCClass_55_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_9_9 <= (stpCClass_stpCClass_54_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_10_10 <= (stpCClass_stpCClass_53_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_11_11 <= (stpCClass_stpCClass_52_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_12_12 <= (stpCClass_stpCClass_51_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_13_13 <= (stpCClass_stpCClass_50_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_14_14 <= (stpCClass_stpCClass_49_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_15_15 <= (stpCClass_stpCClass_48_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_16_16 <= (stpCClass_stpCClass_47_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_17_17 <= (stpCClass_stpCClass_46_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_18_18 <= (stpCClass_stpCClass_45_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_19_19 <= (stpCClass_stpCClass_44_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_20_20 <= (stpCClass_stpCClass_43_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_21_21 <= (stpCClass_stpCClass_42_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_22_22 <= (stpCClass_stpCClass_41_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_23_23 <= (stpCClass_stpCClass_40_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_24_24 <= (stpCClass_stpCClass_39_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_25_25 <= (stpCClass_stpCClass_38_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_26_26 <= (stpCClass_stpCClass_37_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_27_27 <= (stpCClass_stpCClass_36_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_28_28 <= (stpCClass_stpCClass_35_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_29_29 <= (stpCClass_stpCClass_34_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_30_30 <= (stpCClass_stpCClass_33_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_31_31 <= (stpCClass_stpCClass_32_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_32_32 <= (stpCClass_stpCClass_31_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_33_33 <= (stpCClass_stpCClass_30_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_34_34 <= (stpCClass_stpCClass_29_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_35_35 <= (stpCClass_stpCClass_28_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_36_36 <= (stpCClass_stpCClass_27_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_37_37 <= (stpCClass_stpCClass_26_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_38_38 <= (stpCClass_stpCClass_25_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_39_39 <= (stpCClass_stpCClass_24_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_40_40 <= (stpCClass_stpCClass_23_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_41_41 <= (stpCClass_stpCClass_22_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_42_42 <= (stpCClass_stpCClass_21_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_43_43 <= (stpCClass_stpCClass_20_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_44_44 <= (stpCClass_stpCClass_19_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_45_45 <= (stpCClass_stpCClass_18_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_46_46 <= (stpCClass_stpCClass_17_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_47_47 <= (stpCClass_stpCClass_16_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_48_48 <= (stpCClass_stpCClass_15_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_49_49 <= (stpCClass_stpCClass_14_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_50_50 <= (stpCClass_stpCClass_13_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_51_51 <= (stpCClass_stpCClass_12_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_52_52 <= (stpCClass_stpCClass_11_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_53_53 <= (stpCClass_stpCClass_10_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_54_54 <= (stpCClass_stpCClass_9_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_55_55 <= (stpCClass_stpCClass_8_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_56_56 <= (stpCClass_stpCClass_7_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_57_57 <= (stpCClass_stpCClass_6_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_58_58 <= (stpCClass_stpCClass_5_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_59_59 <= (stpCClass_stpCClass_4_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_60_60 <= (stpCClass_stpCClass_3_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_61_61 <= (stpCClass_stpCClass_2_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_62_62 <= (stpCClass_stpCClass_1_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot_63_63 <= (stpCClass_stpCClass_0_cclassDummy == stq2_congr_cl_q)
    stq2_congr_cl_1hot <= cat(
      stq2_congr_cl_1hot_63_63, stq2_congr_cl_1hot_62_62, stq2_congr_cl_1hot_61_61,
      stq2_congr_cl_1hot_60_60, stq2_congr_cl_1hot_59_59, stq2_congr_cl_1hot_58_58,
      stq2_congr_cl_1hot_57_57, stq2_congr_cl_1hot_56_56, stq2_congr_cl_1hot_55_55,
      stq2_congr_cl_1hot_54_54, stq2_congr_cl_1hot_53_53, stq2_congr_cl_1hot_52_52,
      stq2_congr_cl_1hot_51_51, stq2_congr_cl_1hot_50_50, stq2_congr_cl_1hot_49_49,
      stq2_congr_cl_1hot_48_48, stq2_congr_cl_1hot_47_47, stq2_congr_cl_1hot_46_46,
      stq2_congr_cl_1hot_45_45, stq2_congr_cl_1hot_44_44, stq2_congr_cl_1hot_43_43,
      stq2_congr_cl_1hot_42_42, stq2_congr_cl_1hot_41_41, stq2_congr_cl_1hot_40_40,
      stq2_congr_cl_1hot_39_39, stq2_congr_cl_1hot_38_38, stq2_congr_cl_1hot_37_37,
      stq2_congr_cl_1hot_36_36, stq2_congr_cl_1hot_35_35, stq2_congr_cl_1hot_34_34,
      stq2_congr_cl_1hot_33_33, stq2_congr_cl_1hot_32_32, stq2_congr_cl_1hot_31_31,
      stq2_congr_cl_1hot_30_30, stq2_congr_cl_1hot_29_29, stq2_congr_cl_1hot_28_28,
      stq2_congr_cl_1hot_27_27, stq2_congr_cl_1hot_26_26, stq2_congr_cl_1hot_25_25,
      stq2_congr_cl_1hot_24_24, stq2_congr_cl_1hot_23_23, stq2_congr_cl_1hot_22_22,
      stq2_congr_cl_1hot_21_21, stq2_congr_cl_1hot_20_20, stq2_congr_cl_1hot_19_19,
      stq2_congr_cl_1hot_18_18, stq2_congr_cl_1hot_17_17, stq2_congr_cl_1hot_16_16,
      stq2_congr_cl_1hot_15_15, stq2_congr_cl_1hot_14_14, stq2_congr_cl_1hot_13_13,
      stq2_congr_cl_1hot_12_12, stq2_congr_cl_1hot_11_11, stq2_congr_cl_1hot_10_10,
      stq2_congr_cl_1hot_9_9, stq2_congr_cl_1hot_8_8, stq2_congr_cl_1hot_7_7, stq2_congr_cl_1hot_6_6,
      stq2_congr_cl_1hot_5_5, stq2_congr_cl_1hot_4_4, stq2_congr_cl_1hot_3_3, stq2_congr_cl_1hot_2_2,
      stq2_congr_cl_1hot_1_1, stq2_congr_cl_1hot_0_0
    )
    rel_m_q_0_0 <= ((stq2_congr_cl_q == reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_dout) & reld_q_val_q[0])
    rel_m_q_1_1 <= ((stq2_congr_cl_q == reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_dout) & reld_q_val_q[1])
    rel_m_q_2_2 <= ((stq2_congr_cl_q == reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_dout) & reld_q_val_q[2])
    rel_m_q_3_3 <= ((stq2_congr_cl_q == reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_dout) & reld_q_val_q[3])
    rel_m_q_4_4 <= ((stq2_congr_cl_q == reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_dout) & reld_q_val_q[4])
    rel_m_q_5_5 <= ((stq2_congr_cl_q == reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_dout) & reld_q_val_q[5])
    rel_m_q_6_6 <= ((stq2_congr_cl_q == reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_dout) & reld_q_val_q[6])
    rel_m_q_7_7 <= ((stq2_congr_cl_q == reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_dout) & reld_q_val_q[7])
    rel_m_q <= cat(
      rel_m_q_7_7, rel_m_q_6_6, rel_m_q_5_5, rel_m_q_4_4, rel_m_q_3_3, rel_m_q_2_2, rel_m_q_1_1,
      rel_m_q_0_0
    )
    reld_q_way_lock_7_0 <= (reld_q_way_reld_q_way_7_reld_q_way_reg_dout & reld_q_lock_q[0].replicate(8))
    reld_q_way_lock_15_8 <= (reld_q_way_reld_q_way_6_reld_q_way_reg_dout & reld_q_lock_q[1].replicate(8))
    reld_q_way_lock_23_16 <= (reld_q_way_reld_q_way_5_reld_q_way_reg_dout & reld_q_lock_q[2].replicate(8))
    reld_q_way_lock_31_24 <= (reld_q_way_reld_q_way_4_reld_q_way_reg_dout & reld_q_lock_q[3].replicate(8))
    reld_q_way_lock_39_32 <= (reld_q_way_reld_q_way_3_reld_q_way_reg_dout & reld_q_lock_q[4].replicate(8))
    reld_q_way_lock_47_40 <= (reld_q_way_reld_q_way_2_reld_q_way_reg_dout & reld_q_lock_q[5].replicate(8))
    reld_q_way_lock_55_48 <= (reld_q_way_reld_q_way_1_reld_q_way_reg_dout & reld_q_lock_q[6].replicate(8))
    reld_q_way_lock_63_56 <= (reld_q_way_reld_q_way_0_reld_q_way_reg_dout & reld_q_lock_q[7].replicate(8))
    reld_q_way_lock <= cat(
      reld_q_way_lock_63_56, reld_q_way_lock_55_48, reld_q_way_lock_47_40, reld_q_way_lock_39_32,
      reld_q_way_lock_31_24, reld_q_way_lock_23_16, reld_q_way_lock_15_8, reld_q_way_lock_7_0
    )
    congr_cl_stq2_byp <= cat(congr_cl_stq2_ex5_m, congr_cl_stq2_stq3_m, congr_cl_stq2_ex6_m, congr_cl_stq2_stq4_m)
    congr_cl_stq2_sel_0_0 <= (congr_cl_stq2_stq4_m & (~reduce_or(cat(congr_cl_stq2_ex5_m, congr_cl_stq2_stq3_m, congr_cl_stq2_ex6_m))))
    congr_cl_stq2_sel_1_1 <= (congr_cl_stq2_ex6_m & (~reduce_or(cat(congr_cl_stq2_ex5_m, congr_cl_stq2_stq3_m))))
    congr_cl_stq2_sel_2_2 <= (congr_cl_stq2_stq3_m & (~congr_cl_stq2_ex5_m))
    congr_cl_stq2_sel_3_3 <= congr_cl_stq2_ex5_m
    congr_cl_stq2_sel <= cat(congr_cl_stq2_sel_3_3, congr_cl_stq2_sel_2_2, congr_cl_stq2_sel_1_1, congr_cl_stq2_sel_0_0)
    rel_lock_line_0_0 <= (rel_way_lock_h | rel3_wlock_q[0])
    rel_lock_line_1_1 <= (rel_way_lock_g | rel3_wlock_q[1])
    rel_lock_line_2_2 <= (rel_way_lock_f | rel3_wlock_q[2])
    rel_lock_line_3_3 <= (rel_way_lock_e | rel3_wlock_q[3])
    rel_lock_line_4_4 <= (rel_way_lock_d | rel3_wlock_q[4])
    rel_lock_line_5_5 <= (rel_way_lock_c | rel3_wlock_q[5])
    rel_lock_line_6_6 <= (rel_way_lock_b | rel3_wlock_q[6])
    rel_lock_line_7_7 <= (rel_way_lock_a | rel3_wlock_q[7])
    rel_lock_line <= cat(
      rel_lock_line_7_7, rel_lock_line_6_6, rel_lock_line_5_5, rel_lock_line_4_4, rel_lock_line_3_3,
      rel_lock_line_2_2, rel_lock_line_1_1, rel_lock_line_0_0
    )
    rel_ovrd_lru_0_0 <= ((rel_op_lru[0] & (~rel_lock_line_0_0)) | rel_lock_line_1_1)
    rel_ovrd_lru_1_1 <= ((rel_op_lru[1] & (~rel_lock_line_2_2)) | rel_lock_line_3_3)
    rel_ovrd_lru_2_2 <= ((rel_op_lru[2] & (~rel_lock_line_4_4)) | rel_lock_line_5_5)
    rel_ovrd_lru_3_3 <= ((rel_op_lru[3] & (~rel_lock_line_6_6)) | rel_lock_line_7_7)
    rel_ovrd_lru_4_4 <= ((rel_op_lru[4] & (~(rel_lock_line_1_1 & rel_lock_line_0_0))) | (rel_lock_line_3_3 & rel_lock_line_2_2))
    rel_ovrd_lru_5_5 <= ((rel_op_lru[5] & (~(rel_lock_line_5_5 & rel_lock_line_4_4))) | (rel_lock_line_7_7 & rel_lock_line_6_6))
    _rel_ovrd_lru_6_6_163 = (rel_op_lru[6] & (~(((rel_lock_line_3_3 & rel_lock_line_2_2) & rel_lock_line_1_1) & rel_lock_line_0_0)))
    rel_ovrd_lru_6_6 <= (_rel_ovrd_lru_6_6_163 | (((rel_lock_line_7_7 & rel_lock_line_6_6) & rel_lock_line_5_5) & rel_lock_line_4_4))
    rel_ovrd_lru <= cat(
      rel_ovrd_lru_6_6, rel_ovrd_lru_5_5, rel_ovrd_lru_4_4, rel_ovrd_lru_3_3, rel_ovrd_lru_2_2,
      rel_ovrd_lru_1_1, rel_ovrd_lru_0_0
    )
    empty_way_0_0 <= (_congr_cl_full_76 & wayG_not_empty)
    empty_way_1_1 <= (_congr_cl_full_76 & (~wayG_not_empty))
    empty_way_2_2 <= (((((wayA_not_empty & wayB_not_empty) & wayC_not_empty) & wayD_not_empty) & wayE_not_empty) & (~wayF_not_empty))
    empty_way_3_3 <= ((((wayA_not_empty & wayB_not_empty) & wayC_not_empty) & wayD_not_empty) & (~wayE_not_empty))
    empty_way_4_4 <= (((wayA_not_empty & wayB_not_empty) & wayC_not_empty) & (~wayD_not_empty))
    empty_way_5_5 <= ((wayA_not_empty & wayB_not_empty) & (~wayC_not_empty))
    empty_way_6_6 <= (wayA_not_empty & (~wayB_not_empty))
    empty_way_7_7 <= (~wayA_not_empty)
    empty_way <= cat(
      empty_way_7_7, empty_way_6_6, empty_way_5_5, empty_way_4_4, empty_way_3_3, empty_way_2_2,
      empty_way_1_1, empty_way_0_0
    )
    full_way_0_0 <= ((rel_ovrd_lru_6_6 & rel_ovrd_lru_4_4) & rel_ovrd_lru_0_0)
    full_way_1_1 <= ((rel_ovrd_lru_6_6 & rel_ovrd_lru_4_4) & (~rel_ovrd_lru_0_0))
    full_way_2_2 <= ((rel_ovrd_lru_6_6 & (~rel_ovrd_lru_4_4)) & rel_ovrd_lru_1_1)
    full_way_3_3 <= ((rel_ovrd_lru_6_6 & (~rel_ovrd_lru_4_4)) & (~rel_ovrd_lru_1_1))
    full_way_4_4 <= (((~rel_ovrd_lru_6_6) & rel_ovrd_lru_5_5) & rel_ovrd_lru_2_2)
    full_way_5_5 <= (((~rel_ovrd_lru_6_6) & rel_ovrd_lru_5_5) & (~rel_ovrd_lru_2_2))
    full_way_6_6 <= (((~rel_ovrd_lru_6_6) & (~rel_ovrd_lru_5_5)) & rel_ovrd_lru_3_3)
    full_way_7_7 <= (((~rel_ovrd_lru_6_6) & (~rel_ovrd_lru_5_5)) & (~rel_ovrd_lru_3_3))
    full_way <= cat(
      full_way_7_7, full_way_6_6, full_way_5_5, full_way_4_4, full_way_3_3, full_way_2_2,
      full_way_1_1, full_way_0_0
    )
    _reld_q_chk_val_0_0_164 = ((reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_dout == stq3_congr_cl_q) & reld_q_val_q[0])
    reld_q_chk_val_0_0 <= ((_reld_q_chk_val_0_0_164 & rel3_clr_stg_val_q) & (~ovr_lock_det))
    _reld_q_chk_val_1_1_165 = ((reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_dout == stq3_congr_cl_q) & reld_q_val_q[1])
    reld_q_chk_val_1_1 <= ((_reld_q_chk_val_1_1_165 & rel3_clr_stg_val_q) & (~ovr_lock_det))
    _reld_q_chk_val_2_2_166 = ((reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_dout == stq3_congr_cl_q) & reld_q_val_q[2])
    reld_q_chk_val_2_2 <= ((_reld_q_chk_val_2_2_166 & rel3_clr_stg_val_q) & (~ovr_lock_det))
    _reld_q_chk_val_3_3_167 = ((reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_dout == stq3_congr_cl_q) & reld_q_val_q[3])
    reld_q_chk_val_3_3 <= ((_reld_q_chk_val_3_3_167 & rel3_clr_stg_val_q) & (~ovr_lock_det))
    _reld_q_chk_val_4_4_168 = ((reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_dout == stq3_congr_cl_q) & reld_q_val_q[4])
    reld_q_chk_val_4_4 <= ((_reld_q_chk_val_4_4_168 & rel3_clr_stg_val_q) & (~ovr_lock_det))
    _reld_q_chk_val_5_5_169 = ((reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_dout == stq3_congr_cl_q) & reld_q_val_q[5])
    reld_q_chk_val_5_5 <= ((_reld_q_chk_val_5_5_169 & rel3_clr_stg_val_q) & (~ovr_lock_det))
    _reld_q_chk_val_6_6_170 = ((reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_dout == stq3_congr_cl_q) & reld_q_val_q[6])
    reld_q_chk_val_6_6 <= ((_reld_q_chk_val_6_6_170 & rel3_clr_stg_val_q) & (~ovr_lock_det))
    _reld_q_chk_val_7_7_171 = ((reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_dout == stq3_congr_cl_q) & reld_q_val_q[7])
    reld_q_chk_val_7_7 <= ((_reld_q_chk_val_7_7_171 & rel3_clr_stg_val_q) & (~ovr_lock_det))
    reld_q_chk_val <= cat(
      reld_q_chk_val_7_7, reld_q_chk_val_6_6, reld_q_chk_val_5_5, reld_q_chk_val_4_4,
      reld_q_chk_val_3_3, reld_q_chk_val_2_2, reld_q_chk_val_1_1, reld_q_chk_val_0_0
    )
    reld_q_chk_way_7_0 <= (reld_q_way_reld_q_way_7_reld_q_way_reg_dout & reld_q_chk_val_0_0.replicate(8))
    reld_q_chk_way_15_8 <= (reld_q_way_reld_q_way_6_reld_q_way_reg_dout & reld_q_chk_val_1_1.replicate(8))
    reld_q_chk_way_23_16 <= (reld_q_way_reld_q_way_5_reld_q_way_reg_dout & reld_q_chk_val_2_2.replicate(8))
    reld_q_chk_way_31_24 <= (reld_q_way_reld_q_way_4_reld_q_way_reg_dout & reld_q_chk_val_3_3.replicate(8))
    reld_q_chk_way_39_32 <= (reld_q_way_reld_q_way_3_reld_q_way_reg_dout & reld_q_chk_val_4_4.replicate(8))
    reld_q_chk_way_47_40 <= (reld_q_way_reld_q_way_2_reld_q_way_reg_dout & reld_q_chk_val_5_5.replicate(8))
    reld_q_chk_way_55_48 <= (reld_q_way_reld_q_way_1_reld_q_way_reg_dout & reld_q_chk_val_6_6.replicate(8))
    reld_q_chk_way_63_56 <= (reld_q_way_reld_q_way_0_reld_q_way_reg_dout & reld_q_chk_val_7_7.replicate(8))
    reld_q_chk_way <= cat(
      reld_q_chk_way_63_56, reld_q_chk_way_55_48, reld_q_chk_way_47_40, reld_q_chk_way_39_32,
      reld_q_chk_way_31_24, reld_q_chk_way_23_16, reld_q_chk_way_15_8, reld_q_chk_way_7_0
    )
    reld_q_way_m_0_0 <= reduce_or((reld_q_chk_way_7_0 & rel_hit))
    reld_q_way_m_1_1 <= reduce_or((reld_q_chk_way_15_8 & rel_hit))
    reld_q_way_m_2_2 <= reduce_or((reld_q_chk_way_23_16 & rel_hit))
    reld_q_way_m_3_3 <= reduce_or((reld_q_chk_way_31_24 & rel_hit))
    reld_q_way_m_4_4 <= reduce_or((reld_q_chk_way_39_32 & rel_hit))
    reld_q_way_m_5_5 <= reduce_or((reld_q_chk_way_47_40 & rel_hit))
    reld_q_way_m_6_6 <= reduce_or((reld_q_chk_way_55_48 & rel_hit))
    reld_q_way_m_7_7 <= reduce_or((reld_q_chk_way_63_56 & rel_hit))
    reld_q_way_m <= cat(
      reld_q_way_m_7_7, reld_q_way_m_6_6, reld_q_way_m_5_5, reld_q_way_m_4_4, reld_q_way_m_3_3,
      reld_q_way_m_2_2, reld_q_way_m_1_1, reld_q_way_m_0_0
    )
    reld_match_0_0 <= reld_q_way_m_0_0
    reld_match_1_1 <= reld_q_way_m_1_1
    reld_match_2_2 <= reld_q_way_m_2_2
    reld_match_3_3 <= reld_q_way_m_3_3
    reld_match_4_4 <= reld_q_way_m_4_4
    reld_match_5_5 <= reld_q_way_m_5_5
    reld_match_6_6 <= reld_q_way_m_6_6
    reld_match_7_7 <= reld_q_way_m_7_7
    reld_match <= cat(
      reld_match_7_7, reld_match_6_6, reld_match_5_5, reld_match_4_4, reld_match_3_3, reld_match_2_2,
      reld_match_1_1, reld_match_0_0
    )
    reld_q_set_0_0 <= (rel3_clr_stg_val_q & (rel3_rel_tag_q == reldQ_reldQ_7_lmqDummy))
    reld_q_set_1_1 <= (rel3_clr_stg_val_q & (rel3_rel_tag_q == reldQ_reldQ_6_lmqDummy))
    reld_q_set_2_2 <= (rel3_clr_stg_val_q & (rel3_rel_tag_q == reldQ_reldQ_5_lmqDummy))
    reld_q_set_3_3 <= (rel3_clr_stg_val_q & (rel3_rel_tag_q == reldQ_reldQ_4_lmqDummy))
    reld_q_set_4_4 <= (rel3_clr_stg_val_q & (rel3_rel_tag_q == reldQ_reldQ_3_lmqDummy))
    reld_q_set_5_5 <= (rel3_clr_stg_val_q & (rel3_rel_tag_q == reldQ_reldQ_2_lmqDummy))
    reld_q_set_6_6 <= (rel3_clr_stg_val_q & (rel3_rel_tag_q == reldQ_reldQ_1_lmqDummy))
    reld_q_set_7_7 <= (rel3_clr_stg_val_q & (rel3_rel_tag_q == reldQ_reldQ_0_lmqDummy))
    reld_q_set <= cat(
      reld_q_set_7_7, reld_q_set_6_6, reld_q_set_5_5, reld_q_set_4_4, reld_q_set_3_3, reld_q_set_2_2,
      reld_q_set_1_1, reld_q_set_0_0
    )
    reld_q_inval_0_0 <= (((rel3_set_stg_val_q | lsq_ctl_rel3_clr_relq) & reld_q_sel_q[0]) | reld_match_0_0)
    reld_q_inval_1_1 <= (((rel3_set_stg_val_q | lsq_ctl_rel3_clr_relq) & reld_q_sel_q[1]) | reld_match_1_1)
    reld_q_inval_2_2 <= (((rel3_set_stg_val_q | lsq_ctl_rel3_clr_relq) & reld_q_sel_q[2]) | reld_match_2_2)
    reld_q_inval_3_3 <= (((rel3_set_stg_val_q | lsq_ctl_rel3_clr_relq) & reld_q_sel_q[3]) | reld_match_3_3)
    reld_q_inval_4_4 <= (((rel3_set_stg_val_q | lsq_ctl_rel3_clr_relq) & reld_q_sel_q[4]) | reld_match_4_4)
    reld_q_inval_5_5 <= (((rel3_set_stg_val_q | lsq_ctl_rel3_clr_relq) & reld_q_sel_q[5]) | reld_match_5_5)
    reld_q_inval_6_6 <= (((rel3_set_stg_val_q | lsq_ctl_rel3_clr_relq) & reld_q_sel_q[6]) | reld_match_6_6)
    reld_q_inval_7_7 <= (((rel3_set_stg_val_q | lsq_ctl_rel3_clr_relq) & reld_q_sel_q[7]) | reld_match_7_7)
    reld_q_inval <= cat(
      reld_q_inval_7_7, reld_q_inval_6_6, reld_q_inval_5_5, reld_q_inval_4_4, reld_q_inval_3_3,
      reld_q_inval_2_2, reld_q_inval_1_1, reld_q_inval_0_0
    )
    reld_q_val_sel_1_0 <= cat(reld_q_set_0_0, reld_q_inval_0_0)
    reld_q_val_sel_3_2 <= cat(reld_q_set_1_1, reld_q_inval_1_1)
    reld_q_val_sel_5_4 <= cat(reld_q_set_2_2, reld_q_inval_2_2)
    reld_q_val_sel_7_6 <= cat(reld_q_set_3_3, reld_q_inval_3_3)
    reld_q_val_sel_9_8 <= cat(reld_q_set_4_4, reld_q_inval_4_4)
    reld_q_val_sel_11_10 <= cat(reld_q_set_5_5, reld_q_inval_5_5)
    reld_q_val_sel_13_12 <= cat(reld_q_set_6_6, reld_q_inval_6_6)
    reld_q_val_sel_15_14 <= cat(reld_q_set_7_7, reld_q_inval_7_7)
    reld_q_val_sel <= cat(
      reld_q_val_sel_15_14, reld_q_val_sel_13_12, reld_q_val_sel_11_10, reld_q_val_sel_9_8,
      reld_q_val_sel_7_6, reld_q_val_sel_5_4, reld_q_val_sel_3_2, reld_q_val_sel_1_0
    )
    reld_q_congr_cl_d_5_0 <= mux(reld_q_set_0_0, stq3_congr_cl_q, reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_dout)
    reld_q_congr_cl_d_11_6 <= mux(reld_q_set_1_1, stq3_congr_cl_q, reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_dout)
    reld_q_congr_cl_d_17_12 <= mux(reld_q_set_2_2, stq3_congr_cl_q, reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_dout)
    reld_q_congr_cl_d_23_18 <= mux(reld_q_set_3_3, stq3_congr_cl_q, reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_dout)
    reld_q_congr_cl_d_29_24 <= mux(reld_q_set_4_4, stq3_congr_cl_q, reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_dout)
    reld_q_congr_cl_d_35_30 <= mux(reld_q_set_5_5, stq3_congr_cl_q, reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_dout)
    reld_q_congr_cl_d_41_36 <= mux(reld_q_set_6_6, stq3_congr_cl_q, reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_dout)
    reld_q_congr_cl_d_47_42 <= mux(reld_q_set_7_7, stq3_congr_cl_q, reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_dout)
    reld_q_congr_cl_d <= cat(
      reld_q_congr_cl_d_47_42, reld_q_congr_cl_d_41_36, reld_q_congr_cl_d_35_30,
      reld_q_congr_cl_d_29_24, reld_q_congr_cl_d_23_18, reld_q_congr_cl_d_17_12,
      reld_q_congr_cl_d_11_6, reld_q_congr_cl_d_5_0
    )
    reld_q_way_d_7_0 <= mux(reld_q_set_0_0, rel_hit_vec, reld_q_way_reld_q_way_7_reld_q_way_reg_dout)
    reld_q_way_d_15_8 <= mux(reld_q_set_1_1, rel_hit_vec, reld_q_way_reld_q_way_6_reld_q_way_reg_dout)
    reld_q_way_d_23_16 <= mux(reld_q_set_2_2, rel_hit_vec, reld_q_way_reld_q_way_5_reld_q_way_reg_dout)
    reld_q_way_d_31_24 <= mux(reld_q_set_3_3, rel_hit_vec, reld_q_way_reld_q_way_4_reld_q_way_reg_dout)
    reld_q_way_d_39_32 <= mux(reld_q_set_4_4, rel_hit_vec, reld_q_way_reld_q_way_3_reld_q_way_reg_dout)
    reld_q_way_d_47_40 <= mux(reld_q_set_5_5, rel_hit_vec, reld_q_way_reld_q_way_2_reld_q_way_reg_dout)
    reld_q_way_d_55_48 <= mux(reld_q_set_6_6, rel_hit_vec, reld_q_way_reld_q_way_1_reld_q_way_reg_dout)
    reld_q_way_d_63_56 <= mux(reld_q_set_7_7, rel_hit_vec, reld_q_way_reld_q_way_0_reld_q_way_reg_dout)
    reld_q_way_d <= cat(
      reld_q_way_d_63_56, reld_q_way_d_55_48, reld_q_way_d_47_40, reld_q_way_d_39_32,
      reld_q_way_d_31_24, reld_q_way_d_23_16, reld_q_way_d_15_8, reld_q_way_d_7_0
    )
    reld_q_val_d_0_0 <= case_expr(reld_q_val_sel_1_0, {
      2 => lit(1, width: 1),
      0 => reld_q_val_q[0]
    }, default: lit(0, width: 1), width: 1)
    reld_q_val_d_1_1 <= case_expr(reld_q_val_sel_3_2, {
      2 => lit(1, width: 1),
      0 => reld_q_val_q[1]
    }, default: lit(0, width: 1), width: 1)
    reld_q_val_d_2_2 <= case_expr(reld_q_val_sel_5_4, {
      2 => lit(1, width: 1),
      0 => reld_q_val_q[2]
    }, default: lit(0, width: 1), width: 1)
    reld_q_val_d_3_3 <= case_expr(reld_q_val_sel_7_6, {
      2 => lit(1, width: 1),
      0 => reld_q_val_q[3]
    }, default: lit(0, width: 1), width: 1)
    reld_q_val_d_4_4 <= case_expr(reld_q_val_sel_9_8, {
      2 => lit(1, width: 1),
      0 => reld_q_val_q[4]
    }, default: lit(0, width: 1), width: 1)
    reld_q_val_d_5_5 <= case_expr(reld_q_val_sel_11_10, {
      2 => lit(1, width: 1),
      0 => reld_q_val_q[5]
    }, default: lit(0, width: 1), width: 1)
    reld_q_val_d_6_6 <= case_expr(reld_q_val_sel_13_12, {
      2 => lit(1, width: 1),
      0 => reld_q_val_q[6]
    }, default: lit(0, width: 1), width: 1)
    reld_q_val_d_7_7 <= case_expr(reld_q_val_sel_15_14, {
      2 => lit(1, width: 1),
      0 => reld_q_val_q[7]
    }, default: lit(0, width: 1), width: 1)
    reld_q_val_d <= cat(
      reld_q_val_d_7_7, reld_q_val_d_6_6, reld_q_val_d_5_5, reld_q_val_d_4_4, reld_q_val_d_3_3,
      reld_q_val_d_2_2, reld_q_val_d_1_1, reld_q_val_d_0_0
    )
    reld_q_lock_d_0_0 <= case_expr(reld_q_val_sel_1_0, {
      2 => rel3_lock_en_q,
      0 => reld_q_lock_q[0]
    }, default: lit(0, width: 1), width: 1)
    reld_q_lock_d_1_1 <= case_expr(reld_q_val_sel_3_2, {
      2 => rel3_lock_en_q,
      0 => reld_q_lock_q[1]
    }, default: lit(0, width: 1), width: 1)
    reld_q_lock_d_2_2 <= case_expr(reld_q_val_sel_5_4, {
      2 => rel3_lock_en_q,
      0 => reld_q_lock_q[2]
    }, default: lit(0, width: 1), width: 1)
    reld_q_lock_d_3_3 <= case_expr(reld_q_val_sel_7_6, {
      2 => rel3_lock_en_q,
      0 => reld_q_lock_q[3]
    }, default: lit(0, width: 1), width: 1)
    reld_q_lock_d_4_4 <= case_expr(reld_q_val_sel_9_8, {
      2 => rel3_lock_en_q,
      0 => reld_q_lock_q[4]
    }, default: lit(0, width: 1), width: 1)
    reld_q_lock_d_5_5 <= case_expr(reld_q_val_sel_11_10, {
      2 => rel3_lock_en_q,
      0 => reld_q_lock_q[5]
    }, default: lit(0, width: 1), width: 1)
    reld_q_lock_d_6_6 <= case_expr(reld_q_val_sel_13_12, {
      2 => rel3_lock_en_q,
      0 => reld_q_lock_q[6]
    }, default: lit(0, width: 1), width: 1)
    reld_q_lock_d_7_7 <= case_expr(reld_q_val_sel_15_14, {
      2 => rel3_lock_en_q,
      0 => reld_q_lock_q[7]
    }, default: lit(0, width: 1), width: 1)
    reld_q_lock_d <= cat(
      reld_q_lock_d_7_7, reld_q_lock_d_6_6, reld_q_lock_d_5_5, reld_q_lock_d_4_4, reld_q_lock_d_3_3,
      reld_q_lock_d_2_2, reld_q_lock_d_1_1, reld_q_lock_d_0_0
    )
    reld_q_sel_d_0_0 <= (rel2_rel_tag_q == reldQ_reldQ_7_lmqDummy)
    reld_q_sel_d_1_1 <= (rel2_rel_tag_q == reldQ_reldQ_6_lmqDummy)
    reld_q_sel_d_2_2 <= (rel2_rel_tag_q == reldQ_reldQ_5_lmqDummy)
    reld_q_sel_d_3_3 <= (rel2_rel_tag_q == reldQ_reldQ_4_lmqDummy)
    reld_q_sel_d_4_4 <= (rel2_rel_tag_q == reldQ_reldQ_3_lmqDummy)
    reld_q_sel_d_5_5 <= (rel2_rel_tag_q == reldQ_reldQ_2_lmqDummy)
    reld_q_sel_d_6_6 <= (rel2_rel_tag_q == reldQ_reldQ_1_lmqDummy)
    reld_q_sel_d_7_7 <= (rel2_rel_tag_q == reldQ_reldQ_0_lmqDummy)
    reld_q_sel_d <= cat(
      reld_q_sel_d_7_7, reld_q_sel_d_6_6, reld_q_sel_d_5_5, reld_q_sel_d_4_4, reld_q_sel_d_3_3,
      reld_q_sel_d_2_2, reld_q_sel_d_1_1, reld_q_sel_d_0_0
    )
    reld_q_set_val_0_0 <= ((reld_q_val_q[0] & reld_q_sel_d_0_0) & (~reld_match_0_0))
    reld_q_set_val_1_1 <= ((reld_q_val_q[1] & reld_q_sel_d_1_1) & (~reld_match_1_1))
    reld_q_set_val_2_2 <= ((reld_q_val_q[2] & reld_q_sel_d_2_2) & (~reld_match_2_2))
    reld_q_set_val_3_3 <= ((reld_q_val_q[3] & reld_q_sel_d_3_3) & (~reld_match_3_3))
    reld_q_set_val_4_4 <= ((reld_q_val_q[4] & reld_q_sel_d_4_4) & (~reld_match_4_4))
    reld_q_set_val_5_5 <= ((reld_q_val_q[5] & reld_q_sel_d_5_5) & (~reld_match_5_5))
    reld_q_set_val_6_6 <= ((reld_q_val_q[6] & reld_q_sel_d_6_6) & (~reld_match_6_6))
    reld_q_set_val_7_7 <= ((reld_q_val_q[7] & reld_q_sel_d_7_7) & (~reld_match_7_7))
    reld_q_set_val <= cat(
      reld_q_set_val_7_7, reld_q_set_val_6_6, reld_q_set_val_5_5, reld_q_set_val_4_4,
      reld_q_set_val_3_3, reld_q_set_val_2_2, reld_q_set_val_1_1, reld_q_set_val_0_0
    )
    reld_q_mid_val_0_0 <= (reld_q_val_q[0] & reld_q_sel_q[0])
    reld_q_mid_val_1_1 <= (reld_q_val_q[1] & reld_q_sel_q[1])
    reld_q_mid_val_2_2 <= (reld_q_val_q[2] & reld_q_sel_q[2])
    reld_q_mid_val_3_3 <= (reld_q_val_q[3] & reld_q_sel_q[3])
    reld_q_mid_val_4_4 <= (reld_q_val_q[4] & reld_q_sel_q[4])
    reld_q_mid_val_5_5 <= (reld_q_val_q[5] & reld_q_sel_q[5])
    reld_q_mid_val_6_6 <= (reld_q_val_q[6] & reld_q_sel_q[6])
    reld_q_mid_val_7_7 <= (reld_q_val_q[7] & reld_q_sel_q[7])
    reld_q_mid_val <= cat(
      reld_q_mid_val_7_7, reld_q_mid_val_6_6, reld_q_mid_val_5_5, reld_q_mid_val_4_4,
      reld_q_mid_val_3_3, reld_q_mid_val_2_2, reld_q_mid_val_1_1, reld_q_mid_val_0_0
    )
    ex4_congr_cl_1hot_0_0 <= (ldpCClass_ldpCClass_63_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_1_1 <= (ldpCClass_ldpCClass_62_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_2_2 <= (ldpCClass_ldpCClass_61_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_3_3 <= (ldpCClass_ldpCClass_60_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_4_4 <= (ldpCClass_ldpCClass_59_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_5_5 <= (ldpCClass_ldpCClass_58_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_6_6 <= (ldpCClass_ldpCClass_57_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_7_7 <= (ldpCClass_ldpCClass_56_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_8_8 <= (ldpCClass_ldpCClass_55_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_9_9 <= (ldpCClass_ldpCClass_54_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_10_10 <= (ldpCClass_ldpCClass_53_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_11_11 <= (ldpCClass_ldpCClass_52_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_12_12 <= (ldpCClass_ldpCClass_51_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_13_13 <= (ldpCClass_ldpCClass_50_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_14_14 <= (ldpCClass_ldpCClass_49_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_15_15 <= (ldpCClass_ldpCClass_48_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_16_16 <= (ldpCClass_ldpCClass_47_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_17_17 <= (ldpCClass_ldpCClass_46_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_18_18 <= (ldpCClass_ldpCClass_45_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_19_19 <= (ldpCClass_ldpCClass_44_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_20_20 <= (ldpCClass_ldpCClass_43_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_21_21 <= (ldpCClass_ldpCClass_42_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_22_22 <= (ldpCClass_ldpCClass_41_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_23_23 <= (ldpCClass_ldpCClass_40_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_24_24 <= (ldpCClass_ldpCClass_39_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_25_25 <= (ldpCClass_ldpCClass_38_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_26_26 <= (ldpCClass_ldpCClass_37_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_27_27 <= (ldpCClass_ldpCClass_36_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_28_28 <= (ldpCClass_ldpCClass_35_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_29_29 <= (ldpCClass_ldpCClass_34_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_30_30 <= (ldpCClass_ldpCClass_33_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_31_31 <= (ldpCClass_ldpCClass_32_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_32_32 <= (ldpCClass_ldpCClass_31_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_33_33 <= (ldpCClass_ldpCClass_30_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_34_34 <= (ldpCClass_ldpCClass_29_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_35_35 <= (ldpCClass_ldpCClass_28_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_36_36 <= (ldpCClass_ldpCClass_27_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_37_37 <= (ldpCClass_ldpCClass_26_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_38_38 <= (ldpCClass_ldpCClass_25_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_39_39 <= (ldpCClass_ldpCClass_24_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_40_40 <= (ldpCClass_ldpCClass_23_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_41_41 <= (ldpCClass_ldpCClass_22_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_42_42 <= (ldpCClass_ldpCClass_21_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_43_43 <= (ldpCClass_ldpCClass_20_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_44_44 <= (ldpCClass_ldpCClass_19_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_45_45 <= (ldpCClass_ldpCClass_18_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_46_46 <= (ldpCClass_ldpCClass_17_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_47_47 <= (ldpCClass_ldpCClass_16_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_48_48 <= (ldpCClass_ldpCClass_15_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_49_49 <= (ldpCClass_ldpCClass_14_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_50_50 <= (ldpCClass_ldpCClass_13_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_51_51 <= (ldpCClass_ldpCClass_12_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_52_52 <= (ldpCClass_ldpCClass_11_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_53_53 <= (ldpCClass_ldpCClass_10_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_54_54 <= (ldpCClass_ldpCClass_9_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_55_55 <= (ldpCClass_ldpCClass_8_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_56_56 <= (ldpCClass_ldpCClass_7_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_57_57 <= (ldpCClass_ldpCClass_6_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_58_58 <= (ldpCClass_ldpCClass_5_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_59_59 <= (ldpCClass_ldpCClass_4_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_60_60 <= (ldpCClass_ldpCClass_3_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_61_61 <= (ldpCClass_ldpCClass_2_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_62_62 <= (ldpCClass_ldpCClass_1_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot_63_63 <= (ldpCClass_ldpCClass_0_cclassDummy == ex4_congr_cl_q)
    ex4_congr_cl_1hot <= cat(
      ex4_congr_cl_1hot_63_63, ex4_congr_cl_1hot_62_62, ex4_congr_cl_1hot_61_61,
      ex4_congr_cl_1hot_60_60, ex4_congr_cl_1hot_59_59, ex4_congr_cl_1hot_58_58,
      ex4_congr_cl_1hot_57_57, ex4_congr_cl_1hot_56_56, ex4_congr_cl_1hot_55_55,
      ex4_congr_cl_1hot_54_54, ex4_congr_cl_1hot_53_53, ex4_congr_cl_1hot_52_52,
      ex4_congr_cl_1hot_51_51, ex4_congr_cl_1hot_50_50, ex4_congr_cl_1hot_49_49,
      ex4_congr_cl_1hot_48_48, ex4_congr_cl_1hot_47_47, ex4_congr_cl_1hot_46_46,
      ex4_congr_cl_1hot_45_45, ex4_congr_cl_1hot_44_44, ex4_congr_cl_1hot_43_43,
      ex4_congr_cl_1hot_42_42, ex4_congr_cl_1hot_41_41, ex4_congr_cl_1hot_40_40,
      ex4_congr_cl_1hot_39_39, ex4_congr_cl_1hot_38_38, ex4_congr_cl_1hot_37_37,
      ex4_congr_cl_1hot_36_36, ex4_congr_cl_1hot_35_35, ex4_congr_cl_1hot_34_34,
      ex4_congr_cl_1hot_33_33, ex4_congr_cl_1hot_32_32, ex4_congr_cl_1hot_31_31,
      ex4_congr_cl_1hot_30_30, ex4_congr_cl_1hot_29_29, ex4_congr_cl_1hot_28_28,
      ex4_congr_cl_1hot_27_27, ex4_congr_cl_1hot_26_26, ex4_congr_cl_1hot_25_25,
      ex4_congr_cl_1hot_24_24, ex4_congr_cl_1hot_23_23, ex4_congr_cl_1hot_22_22,
      ex4_congr_cl_1hot_21_21, ex4_congr_cl_1hot_20_20, ex4_congr_cl_1hot_19_19,
      ex4_congr_cl_1hot_18_18, ex4_congr_cl_1hot_17_17, ex4_congr_cl_1hot_16_16,
      ex4_congr_cl_1hot_15_15, ex4_congr_cl_1hot_14_14, ex4_congr_cl_1hot_13_13,
      ex4_congr_cl_1hot_12_12, ex4_congr_cl_1hot_11_11, ex4_congr_cl_1hot_10_10,
      ex4_congr_cl_1hot_9_9, ex4_congr_cl_1hot_8_8, ex4_congr_cl_1hot_7_7, ex4_congr_cl_1hot_6_6,
      ex4_congr_cl_1hot_5_5, ex4_congr_cl_1hot_4_4, ex4_congr_cl_1hot_3_3, ex4_congr_cl_1hot_2_2,
      ex4_congr_cl_1hot_1_1, ex4_congr_cl_1hot_0_0
    )
    congr_cl_ex4_byp <= cat(congr_cl_ex4_ex5_m, congr_cl_ex4_stq3_m, congr_cl_ex4_ex6_m, congr_cl_ex4_stq4_m)
    congr_cl_ex4_sel_0_0 <= (congr_cl_ex4_stq4_m & (~reduce_or(cat(congr_cl_ex4_ex5_m, congr_cl_ex4_stq3_m, congr_cl_ex4_ex6_m))))
    congr_cl_ex4_sel_1_1 <= (congr_cl_ex4_ex6_m & (~reduce_or(cat(congr_cl_ex4_ex5_m, congr_cl_ex4_stq3_m))))
    congr_cl_ex4_sel_2_2 <= (congr_cl_ex4_stq3_m & (~congr_cl_ex4_ex5_m))
    congr_cl_ex4_sel_3_3 <= congr_cl_ex4_ex5_m
    congr_cl_ex4_sel <= cat(congr_cl_ex4_sel_3_3, congr_cl_ex4_sel_2_2, congr_cl_ex4_sel_1_1, congr_cl_ex4_sel_0_0)
    lq_op_cl_lru_wen_0_0 <= ((ex6_congr_cl_q == lruUpd_lruUpd_63_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_1_1 <= ((ex6_congr_cl_q == lruUpd_lruUpd_62_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_2_2 <= ((ex6_congr_cl_q == lruUpd_lruUpd_61_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_3_3 <= ((ex6_congr_cl_q == lruUpd_lruUpd_60_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_4_4 <= ((ex6_congr_cl_q == lruUpd_lruUpd_59_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_5_5 <= ((ex6_congr_cl_q == lruUpd_lruUpd_58_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_6_6 <= ((ex6_congr_cl_q == lruUpd_lruUpd_57_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_7_7 <= ((ex6_congr_cl_q == lruUpd_lruUpd_56_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_8_8 <= ((ex6_congr_cl_q == lruUpd_lruUpd_55_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_9_9 <= ((ex6_congr_cl_q == lruUpd_lruUpd_54_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_10_10 <= ((ex6_congr_cl_q == lruUpd_lruUpd_53_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_11_11 <= ((ex6_congr_cl_q == lruUpd_lruUpd_52_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_12_12 <= ((ex6_congr_cl_q == lruUpd_lruUpd_51_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_13_13 <= ((ex6_congr_cl_q == lruUpd_lruUpd_50_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_14_14 <= ((ex6_congr_cl_q == lruUpd_lruUpd_49_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_15_15 <= ((ex6_congr_cl_q == lruUpd_lruUpd_48_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_16_16 <= ((ex6_congr_cl_q == lruUpd_lruUpd_47_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_17_17 <= ((ex6_congr_cl_q == lruUpd_lruUpd_46_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_18_18 <= ((ex6_congr_cl_q == lruUpd_lruUpd_45_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_19_19 <= ((ex6_congr_cl_q == lruUpd_lruUpd_44_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_20_20 <= ((ex6_congr_cl_q == lruUpd_lruUpd_43_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_21_21 <= ((ex6_congr_cl_q == lruUpd_lruUpd_42_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_22_22 <= ((ex6_congr_cl_q == lruUpd_lruUpd_41_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_23_23 <= ((ex6_congr_cl_q == lruUpd_lruUpd_40_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_24_24 <= ((ex6_congr_cl_q == lruUpd_lruUpd_39_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_25_25 <= ((ex6_congr_cl_q == lruUpd_lruUpd_38_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_26_26 <= ((ex6_congr_cl_q == lruUpd_lruUpd_37_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_27_27 <= ((ex6_congr_cl_q == lruUpd_lruUpd_36_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_28_28 <= ((ex6_congr_cl_q == lruUpd_lruUpd_35_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_29_29 <= ((ex6_congr_cl_q == lruUpd_lruUpd_34_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_30_30 <= ((ex6_congr_cl_q == lruUpd_lruUpd_33_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_31_31 <= ((ex6_congr_cl_q == lruUpd_lruUpd_32_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_32_32 <= ((ex6_congr_cl_q == lruUpd_lruUpd_31_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_33_33 <= ((ex6_congr_cl_q == lruUpd_lruUpd_30_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_34_34 <= ((ex6_congr_cl_q == lruUpd_lruUpd_29_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_35_35 <= ((ex6_congr_cl_q == lruUpd_lruUpd_28_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_36_36 <= ((ex6_congr_cl_q == lruUpd_lruUpd_27_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_37_37 <= ((ex6_congr_cl_q == lruUpd_lruUpd_26_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_38_38 <= ((ex6_congr_cl_q == lruUpd_lruUpd_25_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_39_39 <= ((ex6_congr_cl_q == lruUpd_lruUpd_24_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_40_40 <= ((ex6_congr_cl_q == lruUpd_lruUpd_23_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_41_41 <= ((ex6_congr_cl_q == lruUpd_lruUpd_22_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_42_42 <= ((ex6_congr_cl_q == lruUpd_lruUpd_21_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_43_43 <= ((ex6_congr_cl_q == lruUpd_lruUpd_20_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_44_44 <= ((ex6_congr_cl_q == lruUpd_lruUpd_19_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_45_45 <= ((ex6_congr_cl_q == lruUpd_lruUpd_18_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_46_46 <= ((ex6_congr_cl_q == lruUpd_lruUpd_17_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_47_47 <= ((ex6_congr_cl_q == lruUpd_lruUpd_16_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_48_48 <= ((ex6_congr_cl_q == lruUpd_lruUpd_15_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_49_49 <= ((ex6_congr_cl_q == lruUpd_lruUpd_14_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_50_50 <= ((ex6_congr_cl_q == lruUpd_lruUpd_13_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_51_51 <= ((ex6_congr_cl_q == lruUpd_lruUpd_12_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_52_52 <= ((ex6_congr_cl_q == lruUpd_lruUpd_11_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_53_53 <= ((ex6_congr_cl_q == lruUpd_lruUpd_10_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_54_54 <= ((ex6_congr_cl_q == lruUpd_lruUpd_9_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_55_55 <= ((ex6_congr_cl_q == lruUpd_lruUpd_8_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_56_56 <= ((ex6_congr_cl_q == lruUpd_lruUpd_7_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_57_57 <= ((ex6_congr_cl_q == lruUpd_lruUpd_6_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_58_58 <= ((ex6_congr_cl_q == lruUpd_lruUpd_5_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_59_59 <= ((ex6_congr_cl_q == lruUpd_lruUpd_4_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_60_60 <= ((ex6_congr_cl_q == lruUpd_lruUpd_3_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_61_61 <= ((ex6_congr_cl_q == lruUpd_lruUpd_2_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_62_62 <= ((ex6_congr_cl_q == lruUpd_lruUpd_1_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen_63_63 <= ((ex6_congr_cl_q == lruUpd_lruUpd_0_cclassDummy) & ex6_c_acc_q)
    lq_op_cl_lru_wen <= cat(
      lq_op_cl_lru_wen_63_63, lq_op_cl_lru_wen_62_62, lq_op_cl_lru_wen_61_61, lq_op_cl_lru_wen_60_60,
      lq_op_cl_lru_wen_59_59, lq_op_cl_lru_wen_58_58, lq_op_cl_lru_wen_57_57, lq_op_cl_lru_wen_56_56,
      lq_op_cl_lru_wen_55_55, lq_op_cl_lru_wen_54_54, lq_op_cl_lru_wen_53_53, lq_op_cl_lru_wen_52_52,
      lq_op_cl_lru_wen_51_51, lq_op_cl_lru_wen_50_50, lq_op_cl_lru_wen_49_49, lq_op_cl_lru_wen_48_48,
      lq_op_cl_lru_wen_47_47, lq_op_cl_lru_wen_46_46, lq_op_cl_lru_wen_45_45, lq_op_cl_lru_wen_44_44,
      lq_op_cl_lru_wen_43_43, lq_op_cl_lru_wen_42_42, lq_op_cl_lru_wen_41_41, lq_op_cl_lru_wen_40_40,
      lq_op_cl_lru_wen_39_39, lq_op_cl_lru_wen_38_38, lq_op_cl_lru_wen_37_37, lq_op_cl_lru_wen_36_36,
      lq_op_cl_lru_wen_35_35, lq_op_cl_lru_wen_34_34, lq_op_cl_lru_wen_33_33, lq_op_cl_lru_wen_32_32,
      lq_op_cl_lru_wen_31_31, lq_op_cl_lru_wen_30_30, lq_op_cl_lru_wen_29_29, lq_op_cl_lru_wen_28_28,
      lq_op_cl_lru_wen_27_27, lq_op_cl_lru_wen_26_26, lq_op_cl_lru_wen_25_25, lq_op_cl_lru_wen_24_24,
      lq_op_cl_lru_wen_23_23, lq_op_cl_lru_wen_22_22, lq_op_cl_lru_wen_21_21, lq_op_cl_lru_wen_20_20,
      lq_op_cl_lru_wen_19_19, lq_op_cl_lru_wen_18_18, lq_op_cl_lru_wen_17_17, lq_op_cl_lru_wen_16_16,
      lq_op_cl_lru_wen_15_15, lq_op_cl_lru_wen_14_14, lq_op_cl_lru_wen_13_13, lq_op_cl_lru_wen_12_12,
      lq_op_cl_lru_wen_11_11, lq_op_cl_lru_wen_10_10, lq_op_cl_lru_wen_9_9, lq_op_cl_lru_wen_8_8,
      lq_op_cl_lru_wen_7_7, lq_op_cl_lru_wen_6_6, lq_op_cl_lru_wen_5_5, lq_op_cl_lru_wen_4_4,
      lq_op_cl_lru_wen_3_3, lq_op_cl_lru_wen_2_2, lq_op_cl_lru_wen_1_1, lq_op_cl_lru_wen_0_0
    )
    rel_cl_lru_wen_0_0 <= ((stq4_congr_cl_q == lruUpd_lruUpd_63_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_1_1 <= ((stq4_congr_cl_q == lruUpd_lruUpd_62_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_2_2 <= ((stq4_congr_cl_q == lruUpd_lruUpd_61_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_3_3 <= ((stq4_congr_cl_q == lruUpd_lruUpd_60_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_4_4 <= ((stq4_congr_cl_q == lruUpd_lruUpd_59_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_5_5 <= ((stq4_congr_cl_q == lruUpd_lruUpd_58_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_6_6 <= ((stq4_congr_cl_q == lruUpd_lruUpd_57_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_7_7 <= ((stq4_congr_cl_q == lruUpd_lruUpd_56_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_8_8 <= ((stq4_congr_cl_q == lruUpd_lruUpd_55_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_9_9 <= ((stq4_congr_cl_q == lruUpd_lruUpd_54_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_10_10 <= ((stq4_congr_cl_q == lruUpd_lruUpd_53_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_11_11 <= ((stq4_congr_cl_q == lruUpd_lruUpd_52_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_12_12 <= ((stq4_congr_cl_q == lruUpd_lruUpd_51_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_13_13 <= ((stq4_congr_cl_q == lruUpd_lruUpd_50_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_14_14 <= ((stq4_congr_cl_q == lruUpd_lruUpd_49_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_15_15 <= ((stq4_congr_cl_q == lruUpd_lruUpd_48_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_16_16 <= ((stq4_congr_cl_q == lruUpd_lruUpd_47_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_17_17 <= ((stq4_congr_cl_q == lruUpd_lruUpd_46_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_18_18 <= ((stq4_congr_cl_q == lruUpd_lruUpd_45_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_19_19 <= ((stq4_congr_cl_q == lruUpd_lruUpd_44_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_20_20 <= ((stq4_congr_cl_q == lruUpd_lruUpd_43_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_21_21 <= ((stq4_congr_cl_q == lruUpd_lruUpd_42_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_22_22 <= ((stq4_congr_cl_q == lruUpd_lruUpd_41_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_23_23 <= ((stq4_congr_cl_q == lruUpd_lruUpd_40_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_24_24 <= ((stq4_congr_cl_q == lruUpd_lruUpd_39_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_25_25 <= ((stq4_congr_cl_q == lruUpd_lruUpd_38_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_26_26 <= ((stq4_congr_cl_q == lruUpd_lruUpd_37_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_27_27 <= ((stq4_congr_cl_q == lruUpd_lruUpd_36_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_28_28 <= ((stq4_congr_cl_q == lruUpd_lruUpd_35_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_29_29 <= ((stq4_congr_cl_q == lruUpd_lruUpd_34_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_30_30 <= ((stq4_congr_cl_q == lruUpd_lruUpd_33_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_31_31 <= ((stq4_congr_cl_q == lruUpd_lruUpd_32_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_32_32 <= ((stq4_congr_cl_q == lruUpd_lruUpd_31_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_33_33 <= ((stq4_congr_cl_q == lruUpd_lruUpd_30_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_34_34 <= ((stq4_congr_cl_q == lruUpd_lruUpd_29_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_35_35 <= ((stq4_congr_cl_q == lruUpd_lruUpd_28_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_36_36 <= ((stq4_congr_cl_q == lruUpd_lruUpd_27_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_37_37 <= ((stq4_congr_cl_q == lruUpd_lruUpd_26_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_38_38 <= ((stq4_congr_cl_q == lruUpd_lruUpd_25_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_39_39 <= ((stq4_congr_cl_q == lruUpd_lruUpd_24_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_40_40 <= ((stq4_congr_cl_q == lruUpd_lruUpd_23_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_41_41 <= ((stq4_congr_cl_q == lruUpd_lruUpd_22_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_42_42 <= ((stq4_congr_cl_q == lruUpd_lruUpd_21_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_43_43 <= ((stq4_congr_cl_q == lruUpd_lruUpd_20_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_44_44 <= ((stq4_congr_cl_q == lruUpd_lruUpd_19_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_45_45 <= ((stq4_congr_cl_q == lruUpd_lruUpd_18_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_46_46 <= ((stq4_congr_cl_q == lruUpd_lruUpd_17_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_47_47 <= ((stq4_congr_cl_q == lruUpd_lruUpd_16_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_48_48 <= ((stq4_congr_cl_q == lruUpd_lruUpd_15_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_49_49 <= ((stq4_congr_cl_q == lruUpd_lruUpd_14_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_50_50 <= ((stq4_congr_cl_q == lruUpd_lruUpd_13_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_51_51 <= ((stq4_congr_cl_q == lruUpd_lruUpd_12_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_52_52 <= ((stq4_congr_cl_q == lruUpd_lruUpd_11_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_53_53 <= ((stq4_congr_cl_q == lruUpd_lruUpd_10_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_54_54 <= ((stq4_congr_cl_q == lruUpd_lruUpd_9_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_55_55 <= ((stq4_congr_cl_q == lruUpd_lruUpd_8_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_56_56 <= ((stq4_congr_cl_q == lruUpd_lruUpd_7_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_57_57 <= ((stq4_congr_cl_q == lruUpd_lruUpd_6_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_58_58 <= ((stq4_congr_cl_q == lruUpd_lruUpd_5_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_59_59 <= ((stq4_congr_cl_q == lruUpd_lruUpd_4_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_60_60 <= ((stq4_congr_cl_q == lruUpd_lruUpd_3_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_61_61 <= ((stq4_congr_cl_q == lruUpd_lruUpd_2_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_62_62 <= ((stq4_congr_cl_q == lruUpd_lruUpd_1_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen_63_63 <= ((stq4_congr_cl_q == lruUpd_lruUpd_0_cclassDummy) & stq4_val_wen_q)
    rel_cl_lru_wen <= cat(
      rel_cl_lru_wen_63_63, rel_cl_lru_wen_62_62, rel_cl_lru_wen_61_61, rel_cl_lru_wen_60_60,
      rel_cl_lru_wen_59_59, rel_cl_lru_wen_58_58, rel_cl_lru_wen_57_57, rel_cl_lru_wen_56_56,
      rel_cl_lru_wen_55_55, rel_cl_lru_wen_54_54, rel_cl_lru_wen_53_53, rel_cl_lru_wen_52_52,
      rel_cl_lru_wen_51_51, rel_cl_lru_wen_50_50, rel_cl_lru_wen_49_49, rel_cl_lru_wen_48_48,
      rel_cl_lru_wen_47_47, rel_cl_lru_wen_46_46, rel_cl_lru_wen_45_45, rel_cl_lru_wen_44_44,
      rel_cl_lru_wen_43_43, rel_cl_lru_wen_42_42, rel_cl_lru_wen_41_41, rel_cl_lru_wen_40_40,
      rel_cl_lru_wen_39_39, rel_cl_lru_wen_38_38, rel_cl_lru_wen_37_37, rel_cl_lru_wen_36_36,
      rel_cl_lru_wen_35_35, rel_cl_lru_wen_34_34, rel_cl_lru_wen_33_33, rel_cl_lru_wen_32_32,
      rel_cl_lru_wen_31_31, rel_cl_lru_wen_30_30, rel_cl_lru_wen_29_29, rel_cl_lru_wen_28_28,
      rel_cl_lru_wen_27_27, rel_cl_lru_wen_26_26, rel_cl_lru_wen_25_25, rel_cl_lru_wen_24_24,
      rel_cl_lru_wen_23_23, rel_cl_lru_wen_22_22, rel_cl_lru_wen_21_21, rel_cl_lru_wen_20_20,
      rel_cl_lru_wen_19_19, rel_cl_lru_wen_18_18, rel_cl_lru_wen_17_17, rel_cl_lru_wen_16_16,
      rel_cl_lru_wen_15_15, rel_cl_lru_wen_14_14, rel_cl_lru_wen_13_13, rel_cl_lru_wen_12_12,
      rel_cl_lru_wen_11_11, rel_cl_lru_wen_10_10, rel_cl_lru_wen_9_9, rel_cl_lru_wen_8_8,
      rel_cl_lru_wen_7_7, rel_cl_lru_wen_6_6, rel_cl_lru_wen_5_5, rel_cl_lru_wen_4_4,
      rel_cl_lru_wen_3_3, rel_cl_lru_wen_2_2, rel_cl_lru_wen_1_1, rel_cl_lru_wen_0_0
    )
    congr_cl_lru_wen_0_0 <= (lq_op_cl_lru_wen_0_0 | rel_cl_lru_wen_0_0)
    congr_cl_lru_wen_1_1 <= (lq_op_cl_lru_wen_1_1 | rel_cl_lru_wen_1_1)
    congr_cl_lru_wen_2_2 <= (lq_op_cl_lru_wen_2_2 | rel_cl_lru_wen_2_2)
    congr_cl_lru_wen_3_3 <= (lq_op_cl_lru_wen_3_3 | rel_cl_lru_wen_3_3)
    congr_cl_lru_wen_4_4 <= (lq_op_cl_lru_wen_4_4 | rel_cl_lru_wen_4_4)
    congr_cl_lru_wen_5_5 <= (lq_op_cl_lru_wen_5_5 | rel_cl_lru_wen_5_5)
    congr_cl_lru_wen_6_6 <= (lq_op_cl_lru_wen_6_6 | rel_cl_lru_wen_6_6)
    congr_cl_lru_wen_7_7 <= (lq_op_cl_lru_wen_7_7 | rel_cl_lru_wen_7_7)
    congr_cl_lru_wen_8_8 <= (lq_op_cl_lru_wen_8_8 | rel_cl_lru_wen_8_8)
    congr_cl_lru_wen_9_9 <= (lq_op_cl_lru_wen_9_9 | rel_cl_lru_wen_9_9)
    congr_cl_lru_wen_10_10 <= (lq_op_cl_lru_wen_10_10 | rel_cl_lru_wen_10_10)
    congr_cl_lru_wen_11_11 <= (lq_op_cl_lru_wen_11_11 | rel_cl_lru_wen_11_11)
    congr_cl_lru_wen_12_12 <= (lq_op_cl_lru_wen_12_12 | rel_cl_lru_wen_12_12)
    congr_cl_lru_wen_13_13 <= (lq_op_cl_lru_wen_13_13 | rel_cl_lru_wen_13_13)
    congr_cl_lru_wen_14_14 <= (lq_op_cl_lru_wen_14_14 | rel_cl_lru_wen_14_14)
    congr_cl_lru_wen_15_15 <= (lq_op_cl_lru_wen_15_15 | rel_cl_lru_wen_15_15)
    congr_cl_lru_wen_16_16 <= (lq_op_cl_lru_wen_16_16 | rel_cl_lru_wen_16_16)
    congr_cl_lru_wen_17_17 <= (lq_op_cl_lru_wen_17_17 | rel_cl_lru_wen_17_17)
    congr_cl_lru_wen_18_18 <= (lq_op_cl_lru_wen_18_18 | rel_cl_lru_wen_18_18)
    congr_cl_lru_wen_19_19 <= (lq_op_cl_lru_wen_19_19 | rel_cl_lru_wen_19_19)
    congr_cl_lru_wen_20_20 <= (lq_op_cl_lru_wen_20_20 | rel_cl_lru_wen_20_20)
    congr_cl_lru_wen_21_21 <= (lq_op_cl_lru_wen_21_21 | rel_cl_lru_wen_21_21)
    congr_cl_lru_wen_22_22 <= (lq_op_cl_lru_wen_22_22 | rel_cl_lru_wen_22_22)
    congr_cl_lru_wen_23_23 <= (lq_op_cl_lru_wen_23_23 | rel_cl_lru_wen_23_23)
    congr_cl_lru_wen_24_24 <= (lq_op_cl_lru_wen_24_24 | rel_cl_lru_wen_24_24)
    congr_cl_lru_wen_25_25 <= (lq_op_cl_lru_wen_25_25 | rel_cl_lru_wen_25_25)
    congr_cl_lru_wen_26_26 <= (lq_op_cl_lru_wen_26_26 | rel_cl_lru_wen_26_26)
    congr_cl_lru_wen_27_27 <= (lq_op_cl_lru_wen_27_27 | rel_cl_lru_wen_27_27)
    congr_cl_lru_wen_28_28 <= (lq_op_cl_lru_wen_28_28 | rel_cl_lru_wen_28_28)
    congr_cl_lru_wen_29_29 <= (lq_op_cl_lru_wen_29_29 | rel_cl_lru_wen_29_29)
    congr_cl_lru_wen_30_30 <= (lq_op_cl_lru_wen_30_30 | rel_cl_lru_wen_30_30)
    congr_cl_lru_wen_31_31 <= (lq_op_cl_lru_wen_31_31 | rel_cl_lru_wen_31_31)
    congr_cl_lru_wen_32_32 <= (lq_op_cl_lru_wen_32_32 | rel_cl_lru_wen_32_32)
    congr_cl_lru_wen_33_33 <= (lq_op_cl_lru_wen_33_33 | rel_cl_lru_wen_33_33)
    congr_cl_lru_wen_34_34 <= (lq_op_cl_lru_wen_34_34 | rel_cl_lru_wen_34_34)
    congr_cl_lru_wen_35_35 <= (lq_op_cl_lru_wen_35_35 | rel_cl_lru_wen_35_35)
    congr_cl_lru_wen_36_36 <= (lq_op_cl_lru_wen_36_36 | rel_cl_lru_wen_36_36)
    congr_cl_lru_wen_37_37 <= (lq_op_cl_lru_wen_37_37 | rel_cl_lru_wen_37_37)
    congr_cl_lru_wen_38_38 <= (lq_op_cl_lru_wen_38_38 | rel_cl_lru_wen_38_38)
    congr_cl_lru_wen_39_39 <= (lq_op_cl_lru_wen_39_39 | rel_cl_lru_wen_39_39)
    congr_cl_lru_wen_40_40 <= (lq_op_cl_lru_wen_40_40 | rel_cl_lru_wen_40_40)
    congr_cl_lru_wen_41_41 <= (lq_op_cl_lru_wen_41_41 | rel_cl_lru_wen_41_41)
    congr_cl_lru_wen_42_42 <= (lq_op_cl_lru_wen_42_42 | rel_cl_lru_wen_42_42)
    congr_cl_lru_wen_43_43 <= (lq_op_cl_lru_wen_43_43 | rel_cl_lru_wen_43_43)
    congr_cl_lru_wen_44_44 <= (lq_op_cl_lru_wen_44_44 | rel_cl_lru_wen_44_44)
    congr_cl_lru_wen_45_45 <= (lq_op_cl_lru_wen_45_45 | rel_cl_lru_wen_45_45)
    congr_cl_lru_wen_46_46 <= (lq_op_cl_lru_wen_46_46 | rel_cl_lru_wen_46_46)
    congr_cl_lru_wen_47_47 <= (lq_op_cl_lru_wen_47_47 | rel_cl_lru_wen_47_47)
    congr_cl_lru_wen_48_48 <= (lq_op_cl_lru_wen_48_48 | rel_cl_lru_wen_48_48)
    congr_cl_lru_wen_49_49 <= (lq_op_cl_lru_wen_49_49 | rel_cl_lru_wen_49_49)
    congr_cl_lru_wen_50_50 <= (lq_op_cl_lru_wen_50_50 | rel_cl_lru_wen_50_50)
    congr_cl_lru_wen_51_51 <= (lq_op_cl_lru_wen_51_51 | rel_cl_lru_wen_51_51)
    congr_cl_lru_wen_52_52 <= (lq_op_cl_lru_wen_52_52 | rel_cl_lru_wen_52_52)
    congr_cl_lru_wen_53_53 <= (lq_op_cl_lru_wen_53_53 | rel_cl_lru_wen_53_53)
    congr_cl_lru_wen_54_54 <= (lq_op_cl_lru_wen_54_54 | rel_cl_lru_wen_54_54)
    congr_cl_lru_wen_55_55 <= (lq_op_cl_lru_wen_55_55 | rel_cl_lru_wen_55_55)
    congr_cl_lru_wen_56_56 <= (lq_op_cl_lru_wen_56_56 | rel_cl_lru_wen_56_56)
    congr_cl_lru_wen_57_57 <= (lq_op_cl_lru_wen_57_57 | rel_cl_lru_wen_57_57)
    congr_cl_lru_wen_58_58 <= (lq_op_cl_lru_wen_58_58 | rel_cl_lru_wen_58_58)
    congr_cl_lru_wen_59_59 <= (lq_op_cl_lru_wen_59_59 | rel_cl_lru_wen_59_59)
    congr_cl_lru_wen_60_60 <= (lq_op_cl_lru_wen_60_60 | rel_cl_lru_wen_60_60)
    congr_cl_lru_wen_61_61 <= (lq_op_cl_lru_wen_61_61 | rel_cl_lru_wen_61_61)
    congr_cl_lru_wen_62_62 <= (lq_op_cl_lru_wen_62_62 | rel_cl_lru_wen_62_62)
    congr_cl_lru_wen_63_63 <= (lq_op_cl_lru_wen_63_63 | rel_cl_lru_wen_63_63)
    congr_cl_lru_wen <= cat(
      congr_cl_lru_wen_63_63, congr_cl_lru_wen_62_62, congr_cl_lru_wen_61_61, congr_cl_lru_wen_60_60,
      congr_cl_lru_wen_59_59, congr_cl_lru_wen_58_58, congr_cl_lru_wen_57_57, congr_cl_lru_wen_56_56,
      congr_cl_lru_wen_55_55, congr_cl_lru_wen_54_54, congr_cl_lru_wen_53_53, congr_cl_lru_wen_52_52,
      congr_cl_lru_wen_51_51, congr_cl_lru_wen_50_50, congr_cl_lru_wen_49_49, congr_cl_lru_wen_48_48,
      congr_cl_lru_wen_47_47, congr_cl_lru_wen_46_46, congr_cl_lru_wen_45_45, congr_cl_lru_wen_44_44,
      congr_cl_lru_wen_43_43, congr_cl_lru_wen_42_42, congr_cl_lru_wen_41_41, congr_cl_lru_wen_40_40,
      congr_cl_lru_wen_39_39, congr_cl_lru_wen_38_38, congr_cl_lru_wen_37_37, congr_cl_lru_wen_36_36,
      congr_cl_lru_wen_35_35, congr_cl_lru_wen_34_34, congr_cl_lru_wen_33_33, congr_cl_lru_wen_32_32,
      congr_cl_lru_wen_31_31, congr_cl_lru_wen_30_30, congr_cl_lru_wen_29_29, congr_cl_lru_wen_28_28,
      congr_cl_lru_wen_27_27, congr_cl_lru_wen_26_26, congr_cl_lru_wen_25_25, congr_cl_lru_wen_24_24,
      congr_cl_lru_wen_23_23, congr_cl_lru_wen_22_22, congr_cl_lru_wen_21_21, congr_cl_lru_wen_20_20,
      congr_cl_lru_wen_19_19, congr_cl_lru_wen_18_18, congr_cl_lru_wen_17_17, congr_cl_lru_wen_16_16,
      congr_cl_lru_wen_15_15, congr_cl_lru_wen_14_14, congr_cl_lru_wen_13_13, congr_cl_lru_wen_12_12,
      congr_cl_lru_wen_11_11, congr_cl_lru_wen_10_10, congr_cl_lru_wen_9_9, congr_cl_lru_wen_8_8,
      congr_cl_lru_wen_7_7, congr_cl_lru_wen_6_6, congr_cl_lru_wen_5_5, congr_cl_lru_wen_4_4,
      congr_cl_lru_wen_3_3, congr_cl_lru_wen_2_2, congr_cl_lru_wen_1_1, congr_cl_lru_wen_0_0
    )
    rel_ldst_cl_lru_6_0 <= mux((~lq_op_cl_lru_wen_0_0), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_13_7 <= mux((~lq_op_cl_lru_wen_1_1), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_20_14 <= mux((~lq_op_cl_lru_wen_2_2), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_27_21 <= mux((~lq_op_cl_lru_wen_3_3), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_34_28 <= mux((~lq_op_cl_lru_wen_4_4), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_41_35 <= mux((~lq_op_cl_lru_wen_5_5), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_48_42 <= mux((~lq_op_cl_lru_wen_6_6), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_55_49 <= mux((~lq_op_cl_lru_wen_7_7), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_62_56 <= mux((~lq_op_cl_lru_wen_8_8), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_69_63 <= mux((~lq_op_cl_lru_wen_9_9), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_76_70 <= mux((~lq_op_cl_lru_wen_10_10), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_83_77 <= mux((~lq_op_cl_lru_wen_11_11), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_90_84 <= mux((~lq_op_cl_lru_wen_12_12), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_97_91 <= mux((~lq_op_cl_lru_wen_13_13), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_104_98 <= mux((~lq_op_cl_lru_wen_14_14), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_111_105 <= mux((~lq_op_cl_lru_wen_15_15), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_118_112 <= mux((~lq_op_cl_lru_wen_16_16), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_125_119 <= mux((~lq_op_cl_lru_wen_17_17), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_132_126 <= mux((~lq_op_cl_lru_wen_18_18), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_139_133 <= mux((~lq_op_cl_lru_wen_19_19), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_146_140 <= mux((~lq_op_cl_lru_wen_20_20), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_153_147 <= mux((~lq_op_cl_lru_wen_21_21), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_160_154 <= mux((~lq_op_cl_lru_wen_22_22), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_167_161 <= mux((~lq_op_cl_lru_wen_23_23), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_174_168 <= mux((~lq_op_cl_lru_wen_24_24), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_181_175 <= mux((~lq_op_cl_lru_wen_25_25), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_188_182 <= mux((~lq_op_cl_lru_wen_26_26), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_195_189 <= mux((~lq_op_cl_lru_wen_27_27), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_202_196 <= mux((~lq_op_cl_lru_wen_28_28), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_209_203 <= mux((~lq_op_cl_lru_wen_29_29), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_216_210 <= mux((~lq_op_cl_lru_wen_30_30), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_223_217 <= mux((~lq_op_cl_lru_wen_31_31), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_230_224 <= mux((~lq_op_cl_lru_wen_32_32), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_237_231 <= mux((~lq_op_cl_lru_wen_33_33), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_244_238 <= mux((~lq_op_cl_lru_wen_34_34), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_251_245 <= mux((~lq_op_cl_lru_wen_35_35), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_258_252 <= mux((~lq_op_cl_lru_wen_36_36), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_265_259 <= mux((~lq_op_cl_lru_wen_37_37), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_272_266 <= mux((~lq_op_cl_lru_wen_38_38), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_279_273 <= mux((~lq_op_cl_lru_wen_39_39), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_286_280 <= mux((~lq_op_cl_lru_wen_40_40), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_293_287 <= mux((~lq_op_cl_lru_wen_41_41), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_300_294 <= mux((~lq_op_cl_lru_wen_42_42), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_307_301 <= mux((~lq_op_cl_lru_wen_43_43), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_314_308 <= mux((~lq_op_cl_lru_wen_44_44), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_321_315 <= mux((~lq_op_cl_lru_wen_45_45), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_328_322 <= mux((~lq_op_cl_lru_wen_46_46), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_335_329 <= mux((~lq_op_cl_lru_wen_47_47), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_342_336 <= mux((~lq_op_cl_lru_wen_48_48), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_349_343 <= mux((~lq_op_cl_lru_wen_49_49), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_356_350 <= mux((~lq_op_cl_lru_wen_50_50), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_363_357 <= mux((~lq_op_cl_lru_wen_51_51), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_370_364 <= mux((~lq_op_cl_lru_wen_52_52), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_377_371 <= mux((~lq_op_cl_lru_wen_53_53), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_384_378 <= mux((~lq_op_cl_lru_wen_54_54), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_391_385 <= mux((~lq_op_cl_lru_wen_55_55), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_398_392 <= mux((~lq_op_cl_lru_wen_56_56), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_405_399 <= mux((~lq_op_cl_lru_wen_57_57), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_412_406 <= mux((~lq_op_cl_lru_wen_58_58), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_419_413 <= mux((~lq_op_cl_lru_wen_59_59), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_426_420 <= mux((~lq_op_cl_lru_wen_60_60), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_433_427 <= mux((~lq_op_cl_lru_wen_61_61), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_440_434 <= mux((~lq_op_cl_lru_wen_62_62), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru_447_441 <= mux((~lq_op_cl_lru_wen_63_63), stq4_lru_upd_q, ex6_lru_upd_q)
    rel_ldst_cl_lru <= cat(
      rel_ldst_cl_lru_447_441, rel_ldst_cl_lru_440_434, rel_ldst_cl_lru_433_427,
      rel_ldst_cl_lru_426_420, rel_ldst_cl_lru_419_413, rel_ldst_cl_lru_412_406,
      rel_ldst_cl_lru_405_399, rel_ldst_cl_lru_398_392, rel_ldst_cl_lru_391_385,
      rel_ldst_cl_lru_384_378, rel_ldst_cl_lru_377_371, rel_ldst_cl_lru_370_364,
      rel_ldst_cl_lru_363_357, rel_ldst_cl_lru_356_350, rel_ldst_cl_lru_349_343,
      rel_ldst_cl_lru_342_336, rel_ldst_cl_lru_335_329, rel_ldst_cl_lru_328_322,
      rel_ldst_cl_lru_321_315, rel_ldst_cl_lru_314_308, rel_ldst_cl_lru_307_301,
      rel_ldst_cl_lru_300_294, rel_ldst_cl_lru_293_287, rel_ldst_cl_lru_286_280,
      rel_ldst_cl_lru_279_273, rel_ldst_cl_lru_272_266, rel_ldst_cl_lru_265_259,
      rel_ldst_cl_lru_258_252, rel_ldst_cl_lru_251_245, rel_ldst_cl_lru_244_238,
      rel_ldst_cl_lru_237_231, rel_ldst_cl_lru_230_224, rel_ldst_cl_lru_223_217,
      rel_ldst_cl_lru_216_210, rel_ldst_cl_lru_209_203, rel_ldst_cl_lru_202_196,
      rel_ldst_cl_lru_195_189, rel_ldst_cl_lru_188_182, rel_ldst_cl_lru_181_175,
      rel_ldst_cl_lru_174_168, rel_ldst_cl_lru_167_161, rel_ldst_cl_lru_160_154,
      rel_ldst_cl_lru_153_147, rel_ldst_cl_lru_146_140, rel_ldst_cl_lru_139_133,
      rel_ldst_cl_lru_132_126, rel_ldst_cl_lru_125_119, rel_ldst_cl_lru_118_112,
      rel_ldst_cl_lru_111_105, rel_ldst_cl_lru_104_98, rel_ldst_cl_lru_97_91, rel_ldst_cl_lru_90_84,
      rel_ldst_cl_lru_83_77, rel_ldst_cl_lru_76_70, rel_ldst_cl_lru_69_63, rel_ldst_cl_lru_62_56,
      rel_ldst_cl_lru_55_49, rel_ldst_cl_lru_48_42, rel_ldst_cl_lru_41_35, rel_ldst_cl_lru_34_28,
      rel_ldst_cl_lru_27_21, rel_ldst_cl_lru_20_14, rel_ldst_cl_lru_13_7, rel_ldst_cl_lru_6_0
    )
    congr_cl_lru_d_6_0 <= mux(congr_cl_lru_wen_0_0, rel_ldst_cl_lru_6_0, congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_dout)
    congr_cl_lru_d_13_7 <= mux(congr_cl_lru_wen_1_1, rel_ldst_cl_lru_13_7, congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_dout)
    congr_cl_lru_d_20_14 <= mux(congr_cl_lru_wen_2_2, rel_ldst_cl_lru_20_14, congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_dout)
    congr_cl_lru_d_27_21 <= mux(congr_cl_lru_wen_3_3, rel_ldst_cl_lru_27_21, congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_dout)
    congr_cl_lru_d_34_28 <= mux(congr_cl_lru_wen_4_4, rel_ldst_cl_lru_34_28, congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_dout)
    congr_cl_lru_d_41_35 <= mux(congr_cl_lru_wen_5_5, rel_ldst_cl_lru_41_35, congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_dout)
    congr_cl_lru_d_48_42 <= mux(congr_cl_lru_wen_6_6, rel_ldst_cl_lru_48_42, congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_dout)
    congr_cl_lru_d_55_49 <= mux(congr_cl_lru_wen_7_7, rel_ldst_cl_lru_55_49, congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_dout)
    congr_cl_lru_d_62_56 <= mux(congr_cl_lru_wen_8_8, rel_ldst_cl_lru_62_56, congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_dout)
    congr_cl_lru_d_69_63 <= mux(congr_cl_lru_wen_9_9, rel_ldst_cl_lru_69_63, congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_dout)
    congr_cl_lru_d_76_70 <= mux(congr_cl_lru_wen_10_10, rel_ldst_cl_lru_76_70, congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_dout)
    congr_cl_lru_d_83_77 <= mux(congr_cl_lru_wen_11_11, rel_ldst_cl_lru_83_77, congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_dout)
    congr_cl_lru_d_90_84 <= mux(congr_cl_lru_wen_12_12, rel_ldst_cl_lru_90_84, congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_dout)
    congr_cl_lru_d_97_91 <= mux(congr_cl_lru_wen_13_13, rel_ldst_cl_lru_97_91, congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_dout)
    congr_cl_lru_d_104_98 <= mux(congr_cl_lru_wen_14_14, rel_ldst_cl_lru_104_98, congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_dout)
    congr_cl_lru_d_111_105 <= mux(congr_cl_lru_wen_15_15, rel_ldst_cl_lru_111_105, congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_dout)
    congr_cl_lru_d_118_112 <= mux(congr_cl_lru_wen_16_16, rel_ldst_cl_lru_118_112, congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_dout)
    congr_cl_lru_d_125_119 <= mux(congr_cl_lru_wen_17_17, rel_ldst_cl_lru_125_119, congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_dout)
    congr_cl_lru_d_132_126 <= mux(congr_cl_lru_wen_18_18, rel_ldst_cl_lru_132_126, congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_dout)
    congr_cl_lru_d_139_133 <= mux(congr_cl_lru_wen_19_19, rel_ldst_cl_lru_139_133, congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_dout)
    congr_cl_lru_d_146_140 <= mux(congr_cl_lru_wen_20_20, rel_ldst_cl_lru_146_140, congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_dout)
    congr_cl_lru_d_153_147 <= mux(congr_cl_lru_wen_21_21, rel_ldst_cl_lru_153_147, congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_dout)
    congr_cl_lru_d_160_154 <= mux(congr_cl_lru_wen_22_22, rel_ldst_cl_lru_160_154, congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_dout)
    congr_cl_lru_d_167_161 <= mux(congr_cl_lru_wen_23_23, rel_ldst_cl_lru_167_161, congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_dout)
    congr_cl_lru_d_174_168 <= mux(congr_cl_lru_wen_24_24, rel_ldst_cl_lru_174_168, congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_dout)
    congr_cl_lru_d_181_175 <= mux(congr_cl_lru_wen_25_25, rel_ldst_cl_lru_181_175, congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_dout)
    congr_cl_lru_d_188_182 <= mux(congr_cl_lru_wen_26_26, rel_ldst_cl_lru_188_182, congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_dout)
    congr_cl_lru_d_195_189 <= mux(congr_cl_lru_wen_27_27, rel_ldst_cl_lru_195_189, congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_dout)
    congr_cl_lru_d_202_196 <= mux(congr_cl_lru_wen_28_28, rel_ldst_cl_lru_202_196, congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_dout)
    congr_cl_lru_d_209_203 <= mux(congr_cl_lru_wen_29_29, rel_ldst_cl_lru_209_203, congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_dout)
    congr_cl_lru_d_216_210 <= mux(congr_cl_lru_wen_30_30, rel_ldst_cl_lru_216_210, congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_dout)
    congr_cl_lru_d_223_217 <= mux(congr_cl_lru_wen_31_31, rel_ldst_cl_lru_223_217, congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_dout)
    congr_cl_lru_d_230_224 <= mux(congr_cl_lru_wen_32_32, rel_ldst_cl_lru_230_224, congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_dout)
    congr_cl_lru_d_237_231 <= mux(congr_cl_lru_wen_33_33, rel_ldst_cl_lru_237_231, congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_dout)
    congr_cl_lru_d_244_238 <= mux(congr_cl_lru_wen_34_34, rel_ldst_cl_lru_244_238, congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_dout)
    congr_cl_lru_d_251_245 <= mux(congr_cl_lru_wen_35_35, rel_ldst_cl_lru_251_245, congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_dout)
    congr_cl_lru_d_258_252 <= mux(congr_cl_lru_wen_36_36, rel_ldst_cl_lru_258_252, congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_dout)
    congr_cl_lru_d_265_259 <= mux(congr_cl_lru_wen_37_37, rel_ldst_cl_lru_265_259, congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_dout)
    congr_cl_lru_d_272_266 <= mux(congr_cl_lru_wen_38_38, rel_ldst_cl_lru_272_266, congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_dout)
    congr_cl_lru_d_279_273 <= mux(congr_cl_lru_wen_39_39, rel_ldst_cl_lru_279_273, congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_dout)
    congr_cl_lru_d_286_280 <= mux(congr_cl_lru_wen_40_40, rel_ldst_cl_lru_286_280, congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_dout)
    congr_cl_lru_d_293_287 <= mux(congr_cl_lru_wen_41_41, rel_ldst_cl_lru_293_287, congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_dout)
    congr_cl_lru_d_300_294 <= mux(congr_cl_lru_wen_42_42, rel_ldst_cl_lru_300_294, congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_dout)
    congr_cl_lru_d_307_301 <= mux(congr_cl_lru_wen_43_43, rel_ldst_cl_lru_307_301, congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_dout)
    congr_cl_lru_d_314_308 <= mux(congr_cl_lru_wen_44_44, rel_ldst_cl_lru_314_308, congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_dout)
    congr_cl_lru_d_321_315 <= mux(congr_cl_lru_wen_45_45, rel_ldst_cl_lru_321_315, congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_dout)
    congr_cl_lru_d_328_322 <= mux(congr_cl_lru_wen_46_46, rel_ldst_cl_lru_328_322, congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_dout)
    congr_cl_lru_d_335_329 <= mux(congr_cl_lru_wen_47_47, rel_ldst_cl_lru_335_329, congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_dout)
    congr_cl_lru_d_342_336 <= mux(congr_cl_lru_wen_48_48, rel_ldst_cl_lru_342_336, congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_dout)
    congr_cl_lru_d_349_343 <= mux(congr_cl_lru_wen_49_49, rel_ldst_cl_lru_349_343, congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_dout)
    congr_cl_lru_d_356_350 <= mux(congr_cl_lru_wen_50_50, rel_ldst_cl_lru_356_350, congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_dout)
    congr_cl_lru_d_363_357 <= mux(congr_cl_lru_wen_51_51, rel_ldst_cl_lru_363_357, congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_dout)
    congr_cl_lru_d_370_364 <= mux(congr_cl_lru_wen_52_52, rel_ldst_cl_lru_370_364, congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_dout)
    congr_cl_lru_d_377_371 <= mux(congr_cl_lru_wen_53_53, rel_ldst_cl_lru_377_371, congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_dout)
    congr_cl_lru_d_384_378 <= mux(congr_cl_lru_wen_54_54, rel_ldst_cl_lru_384_378, congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_dout)
    congr_cl_lru_d_391_385 <= mux(congr_cl_lru_wen_55_55, rel_ldst_cl_lru_391_385, congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_dout)
    congr_cl_lru_d_398_392 <= mux(congr_cl_lru_wen_56_56, rel_ldst_cl_lru_398_392, congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_dout)
    congr_cl_lru_d_405_399 <= mux(congr_cl_lru_wen_57_57, rel_ldst_cl_lru_405_399, congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_dout)
    congr_cl_lru_d_412_406 <= mux(congr_cl_lru_wen_58_58, rel_ldst_cl_lru_412_406, congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_dout)
    congr_cl_lru_d_419_413 <= mux(congr_cl_lru_wen_59_59, rel_ldst_cl_lru_419_413, congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_dout)
    congr_cl_lru_d_426_420 <= mux(congr_cl_lru_wen_60_60, rel_ldst_cl_lru_426_420, congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_dout)
    congr_cl_lru_d_433_427 <= mux(congr_cl_lru_wen_61_61, rel_ldst_cl_lru_433_427, congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_dout)
    congr_cl_lru_d_440_434 <= mux(congr_cl_lru_wen_62_62, rel_ldst_cl_lru_440_434, congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_dout)
    congr_cl_lru_d_447_441 <= mux(congr_cl_lru_wen_63_63, rel_ldst_cl_lru_447_441, congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_dout)
    congr_cl_lru_d <= cat(
      congr_cl_lru_d_447_441, congr_cl_lru_d_440_434, congr_cl_lru_d_433_427, congr_cl_lru_d_426_420,
      congr_cl_lru_d_419_413, congr_cl_lru_d_412_406, congr_cl_lru_d_405_399, congr_cl_lru_d_398_392,
      congr_cl_lru_d_391_385, congr_cl_lru_d_384_378, congr_cl_lru_d_377_371, congr_cl_lru_d_370_364,
      congr_cl_lru_d_363_357, congr_cl_lru_d_356_350, congr_cl_lru_d_349_343, congr_cl_lru_d_342_336,
      congr_cl_lru_d_335_329, congr_cl_lru_d_328_322, congr_cl_lru_d_321_315, congr_cl_lru_d_314_308,
      congr_cl_lru_d_307_301, congr_cl_lru_d_300_294, congr_cl_lru_d_293_287, congr_cl_lru_d_286_280,
      congr_cl_lru_d_279_273, congr_cl_lru_d_272_266, congr_cl_lru_d_265_259, congr_cl_lru_d_258_252,
      congr_cl_lru_d_251_245, congr_cl_lru_d_244_238, congr_cl_lru_d_237_231, congr_cl_lru_d_230_224,
      congr_cl_lru_d_223_217, congr_cl_lru_d_216_210, congr_cl_lru_d_209_203, congr_cl_lru_d_202_196,
      congr_cl_lru_d_195_189, congr_cl_lru_d_188_182, congr_cl_lru_d_181_175, congr_cl_lru_d_174_168,
      congr_cl_lru_d_167_161, congr_cl_lru_d_160_154, congr_cl_lru_d_153_147, congr_cl_lru_d_146_140,
      congr_cl_lru_d_139_133, congr_cl_lru_d_132_126, congr_cl_lru_d_125_119, congr_cl_lru_d_118_112,
      congr_cl_lru_d_111_105, congr_cl_lru_d_104_98, congr_cl_lru_d_97_91, congr_cl_lru_d_90_84,
      congr_cl_lru_d_83_77, congr_cl_lru_d_76_70, congr_cl_lru_d_69_63, congr_cl_lru_d_62_56,
      congr_cl_lru_d_55_49, congr_cl_lru_d_48_42, congr_cl_lru_d_41_35, congr_cl_lru_d_34_28,
      congr_cl_lru_d_27_21, congr_cl_lru_d_20_14, congr_cl_lru_d_13_7, congr_cl_lru_d_6_0
    )
    sov <= cat(
      congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_scout,
      congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_scout, rel2_xucr2_rmt_reg_scout,
      spr_xucr0_wlk_reg_scout, lq_congr_cl_lru_reg_scout, ldst_hit_vector_reg_scout,
      rel_congr_cl_lru_reg_scout, ex3_congr_cl_reg_scout, ex4_congr_cl_reg_scout,
      ex5_congr_cl_reg_scout, ex6_congr_cl_reg_scout, stq2_congr_cl_reg_scout,
      stq3_congr_cl_reg_scout, stq4_congr_cl_reg_scout, congr_cl_stq2_ex5_cmp_reg_scout,
      congr_cl_stq2_ex6_cmp_reg_scout, congr_cl_stq2_stq3_cmp_reg_scout,
      congr_cl_stq2_stq4_cmp_reg_scout, congr_cl_ex4_ex5_cmp_reg_scout,
      congr_cl_ex4_ex6_cmp_reg_scout, congr_cl_ex4_stq3_cmp_reg_scout,
      congr_cl_ex4_stq4_cmp_reg_scout, ex6_lru_upd_reg_scout, rel2_clr_stg_val_reg_scout,
      rel3_clr_stg_val_reg_scout, rel2_data_stg_val_reg_scout, rel3_data_stg_val_reg_scout,
      ex4_c_acc_reg_scout, ex5_c_acc_reg_scout, ex6_c_acc_reg_scout, stq4_val_wen_reg_scout,
      stq4_lru_upd_reg_scout, rel2_rel_tag_reg_scout, rel3_rel_tag_reg_scout,
      rel2_set_stg_val_reg_scout, rel3_set_stg_val_reg_scout, rel3_wlock_reg_scout,
      reld_q_sel_reg_scout, rel_way_qsel_reg_scout, rel_val_qsel_reg_scout,
      rel4_dir_way_upd_reg_scout, reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_scout,
      reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_scout,
      reld_q_way_reld_q_way_0_reld_q_way_reg_scout, reld_q_way_reld_q_way_1_reld_q_way_reg_scout,
      reld_q_way_reld_q_way_2_reld_q_way_reg_scout, reld_q_way_reld_q_way_3_reld_q_way_reg_scout,
      reld_q_way_reld_q_way_4_reld_q_way_reg_scout, reld_q_way_reld_q_way_5_reld_q_way_reg_scout,
      reld_q_way_reld_q_way_6_reld_q_way_reg_scout, reld_q_way_reld_q_way_7_reld_q_way_reg_scout,
      reld_q_val_reg_scout, reld_q_lock_reg_scout, rel3_m_q_way_reg_scout, ex4_lru_upd_reg_scout,
      rel2_lock_en_reg_scout, rel3_lock_en_reg_scout, xucr0_clo_reg_scout,
      stq4_dcarr_way_en_reg_scout, stq2_class_id_reg_scout, stq2_val_reg_scout, stq3_val_reg_scout,
      congr_cl_act_reg_scout
    )
    congr_cl_lru_q <= cat(
      congr_cl_lru_congr_cl_lru_0_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_1_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_2_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_3_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_4_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_5_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_6_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_7_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_8_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_9_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_10_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_11_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_12_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_13_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_14_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_15_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_16_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_17_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_18_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_19_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_20_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_21_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_22_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_23_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_24_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_25_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_26_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_27_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_28_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_29_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_30_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_31_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_32_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_33_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_34_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_35_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_36_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_37_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_38_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_39_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_40_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_41_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_42_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_43_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_44_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_45_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_46_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_47_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_48_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_49_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_50_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_51_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_52_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_53_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_54_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_55_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_56_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_57_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_58_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_59_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_60_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_61_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_62_congr_cl_lru_reg_dout,
      congr_cl_lru_congr_cl_lru_63_congr_cl_lru_reg_dout
    )
    reld_q_congr_cl_q <= cat(
      reld_q_congr_cl_reld_q_congr_cl_0_reld_q_congr_cl_reg_dout,
      reld_q_congr_cl_reld_q_congr_cl_1_reld_q_congr_cl_reg_dout,
      reld_q_congr_cl_reld_q_congr_cl_2_reld_q_congr_cl_reg_dout,
      reld_q_congr_cl_reld_q_congr_cl_3_reld_q_congr_cl_reg_dout,
      reld_q_congr_cl_reld_q_congr_cl_4_reld_q_congr_cl_reg_dout,
      reld_q_congr_cl_reld_q_congr_cl_5_reld_q_congr_cl_reg_dout,
      reld_q_congr_cl_reld_q_congr_cl_6_reld_q_congr_cl_reg_dout,
      reld_q_congr_cl_reld_q_congr_cl_7_reld_q_congr_cl_reg_dout
    )
    reld_q_way_q <= cat(
      reld_q_way_reld_q_way_0_reld_q_way_reg_dout, reld_q_way_reld_q_way_1_reld_q_way_reg_dout,
      reld_q_way_reld_q_way_2_reld_q_way_reg_dout, reld_q_way_reld_q_way_3_reld_q_way_reg_dout,
      reld_q_way_reld_q_way_4_reld_q_way_reg_dout, reld_q_way_reld_q_way_5_reld_q_way_reg_dout,
      reld_q_way_reld_q_way_6_reld_q_way_reg_dout, reld_q_way_reld_q_way_7_reld_q_way_reg_dout
    )
  end
end
