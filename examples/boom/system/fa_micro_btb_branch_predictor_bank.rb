# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FAMicroBTBBranchPredictorBank.sv:46 (fixed configuration)
class FaMicroBtbBranchPredictorBank < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "FAMicroBTBBranchPredictorBank"
  end

  input :clock
  input :reset
  input :io_f0_valid
  input :io_f0_pc, width: 40
  output :io_resp_f1_0_taken
  output :io_resp_f1_0_is_br
  output :io_resp_f1_0_is_jal
  output :io_resp_f1_0_predicted_pc_valid
  output :io_resp_f1_0_predicted_pc_bits, width: 40
  output :io_resp_f1_1_taken
  output :io_resp_f1_1_is_br
  output :io_resp_f1_1_is_jal
  output :io_resp_f1_1_predicted_pc_valid
  output :io_resp_f1_1_predicted_pc_bits, width: 40
  output :io_resp_f1_2_taken
  output :io_resp_f1_2_is_br
  output :io_resp_f1_2_is_jal
  output :io_resp_f1_2_predicted_pc_valid
  output :io_resp_f1_2_predicted_pc_bits, width: 40
  output :io_resp_f1_3_taken
  output :io_resp_f1_3_is_br
  output :io_resp_f1_3_is_jal
  output :io_resp_f1_3_predicted_pc_valid
  output :io_resp_f1_3_predicted_pc_bits, width: 40
  output :io_resp_f2_0_is_br
  output :io_resp_f2_0_is_jal
  output :io_resp_f2_0_predicted_pc_valid
  output :io_resp_f2_0_predicted_pc_bits, width: 40
  output :io_resp_f2_1_is_br
  output :io_resp_f2_1_is_jal
  output :io_resp_f2_1_predicted_pc_valid
  output :io_resp_f2_1_predicted_pc_bits, width: 40
  output :io_resp_f2_2_is_br
  output :io_resp_f2_2_is_jal
  output :io_resp_f2_2_predicted_pc_valid
  output :io_resp_f2_2_predicted_pc_bits, width: 40
  output :io_resp_f2_3_is_br
  output :io_resp_f2_3_is_jal
  output :io_resp_f2_3_predicted_pc_valid
  output :io_resp_f2_3_predicted_pc_bits, width: 40
  output :io_resp_f3_0_is_br
  output :io_resp_f3_0_is_jal
  output :io_resp_f3_0_predicted_pc_valid
  output :io_resp_f3_0_predicted_pc_bits, width: 40
  output :io_resp_f3_1_is_br
  output :io_resp_f3_1_is_jal
  output :io_resp_f3_1_predicted_pc_valid
  output :io_resp_f3_1_predicted_pc_bits, width: 40
  output :io_resp_f3_2_is_br
  output :io_resp_f3_2_is_jal
  output :io_resp_f3_2_predicted_pc_valid
  output :io_resp_f3_2_predicted_pc_bits, width: 40
  output :io_resp_f3_3_is_br
  output :io_resp_f3_3_is_jal
  output :io_resp_f3_3_predicted_pc_valid
  output :io_resp_f3_3_predicted_pc_bits, width: 40
  output :io_f3_meta, width: 120
  input :io_update_valid
  input :io_update_bits_is_mispredict_update
  input :io_update_bits_is_repair_update
  input :io_update_bits_btb_mispredicts, width: 4
  input :io_update_bits_pc, width: 40
  input :io_update_bits_br_mask, width: 4
  input :io_update_bits_cfi_idx_valid
  input :io_update_bits_cfi_idx_bits, width: 2
  input :io_update_bits_cfi_taken
  input :io_update_bits_cfi_is_jal
  input :io_update_bits_target, width: 40
  input :io_update_bits_meta, width: 120

  wire :s1_idx, width: 37
  wire :s1_valid
  wire :s1_pc, width: 40
  wire :s1_update_valid
  wire :s1_update_bits_is_mispredict_update
  wire :s1_update_bits_is_repair_update
  wire :s1_update_bits_btb_mispredicts, width: 4
  wire :s1_update_bits_pc, width: 40
  wire :s1_update_bits_br_mask, width: 4
  wire :s1_update_bits_cfi_idx_valid
  wire :s1_update_bits_cfi_idx_bits, width: 2
  wire :s1_update_bits_cfi_taken
  wire :s1_update_bits_cfi_is_jal
  wire :s1_update_bits_target, width: 40
  wire :s1_update_bits_meta, width: 120
  wire :s1_update_idx, width: 37
  wire :meta_0_0_is_br
  wire :meta_0_0_tag, width: 37
  wire :meta_0_0_ctr, width: 2
  wire :meta_0_1_is_br
  wire :meta_0_1_tag, width: 37
  wire :meta_0_1_ctr, width: 2
  wire :meta_0_2_is_br
  wire :meta_0_2_tag, width: 37
  wire :meta_0_2_ctr, width: 2
  wire :meta_0_3_is_br
  wire :meta_0_3_tag, width: 37
  wire :meta_0_3_ctr, width: 2
  wire :meta_1_0_is_br
  wire :meta_1_0_tag, width: 37
  wire :meta_1_0_ctr, width: 2
  wire :meta_1_1_is_br
  wire :meta_1_1_tag, width: 37
  wire :meta_1_1_ctr, width: 2
  wire :meta_1_2_is_br
  wire :meta_1_2_tag, width: 37
  wire :meta_1_2_ctr, width: 2
  wire :meta_1_3_is_br
  wire :meta_1_3_tag, width: 37
  wire :meta_1_3_ctr, width: 2
  wire :meta_2_0_is_br
  wire :meta_2_0_tag, width: 37
  wire :meta_2_0_ctr, width: 2
  wire :meta_2_1_is_br
  wire :meta_2_1_tag, width: 37
  wire :meta_2_1_ctr, width: 2
  wire :meta_2_2_is_br
  wire :meta_2_2_tag, width: 37
  wire :meta_2_2_ctr, width: 2
  wire :meta_2_3_is_br
  wire :meta_2_3_tag, width: 37
  wire :meta_2_3_ctr, width: 2
  wire :meta_3_0_is_br
  wire :meta_3_0_tag, width: 37
  wire :meta_3_0_ctr, width: 2
  wire :meta_3_1_is_br
  wire :meta_3_1_tag, width: 37
  wire :meta_3_1_ctr, width: 2
  wire :meta_3_2_is_br
  wire :meta_3_2_tag, width: 37
  wire :meta_3_2_ctr, width: 2
  wire :meta_3_3_is_br
  wire :meta_3_3_tag, width: 37
  wire :meta_3_3_ctr, width: 2
  wire :meta_4_0_is_br
  wire :meta_4_0_tag, width: 37
  wire :meta_4_0_ctr, width: 2
  wire :meta_4_1_is_br
  wire :meta_4_1_tag, width: 37
  wire :meta_4_1_ctr, width: 2
  wire :meta_4_2_is_br
  wire :meta_4_2_tag, width: 37
  wire :meta_4_2_ctr, width: 2
  wire :meta_4_3_is_br
  wire :meta_4_3_tag, width: 37
  wire :meta_4_3_ctr, width: 2
  wire :meta_5_0_is_br
  wire :meta_5_0_tag, width: 37
  wire :meta_5_0_ctr, width: 2
  wire :meta_5_1_is_br
  wire :meta_5_1_tag, width: 37
  wire :meta_5_1_ctr, width: 2
  wire :meta_5_2_is_br
  wire :meta_5_2_tag, width: 37
  wire :meta_5_2_ctr, width: 2
  wire :meta_5_3_is_br
  wire :meta_5_3_tag, width: 37
  wire :meta_5_3_ctr, width: 2
  wire :meta_6_0_is_br
  wire :meta_6_0_tag, width: 37
  wire :meta_6_0_ctr, width: 2
  wire :meta_6_1_is_br
  wire :meta_6_1_tag, width: 37
  wire :meta_6_1_ctr, width: 2
  wire :meta_6_2_is_br
  wire :meta_6_2_tag, width: 37
  wire :meta_6_2_ctr, width: 2
  wire :meta_6_3_is_br
  wire :meta_6_3_tag, width: 37
  wire :meta_6_3_ctr, width: 2
  wire :meta_7_0_is_br
  wire :meta_7_0_tag, width: 37
  wire :meta_7_0_ctr, width: 2
  wire :meta_7_1_is_br
  wire :meta_7_1_tag, width: 37
  wire :meta_7_1_ctr, width: 2
  wire :meta_7_2_is_br
  wire :meta_7_2_tag, width: 37
  wire :meta_7_2_ctr, width: 2
  wire :meta_7_3_is_br
  wire :meta_7_3_tag, width: 37
  wire :meta_7_3_ctr, width: 2
  wire :meta_8_0_is_br
  wire :meta_8_0_tag, width: 37
  wire :meta_8_0_ctr, width: 2
  wire :meta_8_1_is_br
  wire :meta_8_1_tag, width: 37
  wire :meta_8_1_ctr, width: 2
  wire :meta_8_2_is_br
  wire :meta_8_2_tag, width: 37
  wire :meta_8_2_ctr, width: 2
  wire :meta_8_3_is_br
  wire :meta_8_3_tag, width: 37
  wire :meta_8_3_ctr, width: 2
  wire :meta_9_0_is_br
  wire :meta_9_0_tag, width: 37
  wire :meta_9_0_ctr, width: 2
  wire :meta_9_1_is_br
  wire :meta_9_1_tag, width: 37
  wire :meta_9_1_ctr, width: 2
  wire :meta_9_2_is_br
  wire :meta_9_2_tag, width: 37
  wire :meta_9_2_ctr, width: 2
  wire :meta_9_3_is_br
  wire :meta_9_3_tag, width: 37
  wire :meta_9_3_ctr, width: 2
  wire :meta_10_0_is_br
  wire :meta_10_0_tag, width: 37
  wire :meta_10_0_ctr, width: 2
  wire :meta_10_1_is_br
  wire :meta_10_1_tag, width: 37
  wire :meta_10_1_ctr, width: 2
  wire :meta_10_2_is_br
  wire :meta_10_2_tag, width: 37
  wire :meta_10_2_ctr, width: 2
  wire :meta_10_3_is_br
  wire :meta_10_3_tag, width: 37
  wire :meta_10_3_ctr, width: 2
  wire :meta_11_0_is_br
  wire :meta_11_0_tag, width: 37
  wire :meta_11_0_ctr, width: 2
  wire :meta_11_1_is_br
  wire :meta_11_1_tag, width: 37
  wire :meta_11_1_ctr, width: 2
  wire :meta_11_2_is_br
  wire :meta_11_2_tag, width: 37
  wire :meta_11_2_ctr, width: 2
  wire :meta_11_3_is_br
  wire :meta_11_3_tag, width: 37
  wire :meta_11_3_ctr, width: 2
  wire :meta_12_0_is_br
  wire :meta_12_0_tag, width: 37
  wire :meta_12_0_ctr, width: 2
  wire :meta_12_1_is_br
  wire :meta_12_1_tag, width: 37
  wire :meta_12_1_ctr, width: 2
  wire :meta_12_2_is_br
  wire :meta_12_2_tag, width: 37
  wire :meta_12_2_ctr, width: 2
  wire :meta_12_3_is_br
  wire :meta_12_3_tag, width: 37
  wire :meta_12_3_ctr, width: 2
  wire :meta_13_0_is_br
  wire :meta_13_0_tag, width: 37
  wire :meta_13_0_ctr, width: 2
  wire :meta_13_1_is_br
  wire :meta_13_1_tag, width: 37
  wire :meta_13_1_ctr, width: 2
  wire :meta_13_2_is_br
  wire :meta_13_2_tag, width: 37
  wire :meta_13_2_ctr, width: 2
  wire :meta_13_3_is_br
  wire :meta_13_3_tag, width: 37
  wire :meta_13_3_ctr, width: 2
  wire :meta_14_0_is_br
  wire :meta_14_0_tag, width: 37
  wire :meta_14_0_ctr, width: 2
  wire :meta_14_1_is_br
  wire :meta_14_1_tag, width: 37
  wire :meta_14_1_ctr, width: 2
  wire :meta_14_2_is_br
  wire :meta_14_2_tag, width: 37
  wire :meta_14_2_ctr, width: 2
  wire :meta_14_3_is_br
  wire :meta_14_3_tag, width: 37
  wire :meta_14_3_ctr, width: 2
  wire :meta_15_0_is_br
  wire :meta_15_0_tag, width: 37
  wire :meta_15_0_ctr, width: 2
  wire :meta_15_1_is_br
  wire :meta_15_1_tag, width: 37
  wire :meta_15_1_ctr, width: 2
  wire :meta_15_2_is_br
  wire :meta_15_2_tag, width: 37
  wire :meta_15_2_ctr, width: 2
  wire :meta_15_3_is_br
  wire :meta_15_3_tag, width: 37
  wire :meta_15_3_ctr, width: 2
  wire :btb_0_0_offset, width: 13
  wire :btb_0_1_offset, width: 13
  wire :btb_0_2_offset, width: 13
  wire :btb_0_3_offset, width: 13
  wire :btb_1_0_offset, width: 13
  wire :btb_1_1_offset, width: 13
  wire :btb_1_2_offset, width: 13
  wire :btb_1_3_offset, width: 13
  wire :btb_2_0_offset, width: 13
  wire :btb_2_1_offset, width: 13
  wire :btb_2_2_offset, width: 13
  wire :btb_2_3_offset, width: 13
  wire :btb_3_0_offset, width: 13
  wire :btb_3_1_offset, width: 13
  wire :btb_3_2_offset, width: 13
  wire :btb_3_3_offset, width: 13
  wire :btb_4_0_offset, width: 13
  wire :btb_4_1_offset, width: 13
  wire :btb_4_2_offset, width: 13
  wire :btb_4_3_offset, width: 13
  wire :btb_5_0_offset, width: 13
  wire :btb_5_1_offset, width: 13
  wire :btb_5_2_offset, width: 13
  wire :btb_5_3_offset, width: 13
  wire :btb_6_0_offset, width: 13
  wire :btb_6_1_offset, width: 13
  wire :btb_6_2_offset, width: 13
  wire :btb_6_3_offset, width: 13
  wire :btb_7_0_offset, width: 13
  wire :btb_7_1_offset, width: 13
  wire :btb_7_2_offset, width: 13
  wire :btb_7_3_offset, width: 13
  wire :btb_8_0_offset, width: 13
  wire :btb_8_1_offset, width: 13
  wire :btb_8_2_offset, width: 13
  wire :btb_8_3_offset, width: 13
  wire :btb_9_0_offset, width: 13
  wire :btb_9_1_offset, width: 13
  wire :btb_9_2_offset, width: 13
  wire :btb_9_3_offset, width: 13
  wire :btb_10_0_offset, width: 13
  wire :btb_10_1_offset, width: 13
  wire :btb_10_2_offset, width: 13
  wire :btb_10_3_offset, width: 13
  wire :btb_11_0_offset, width: 13
  wire :btb_11_1_offset, width: 13
  wire :btb_11_2_offset, width: 13
  wire :btb_11_3_offset, width: 13
  wire :btb_12_0_offset, width: 13
  wire :btb_12_1_offset, width: 13
  wire :btb_12_2_offset, width: 13
  wire :btb_12_3_offset, width: 13
  wire :btb_13_0_offset, width: 13
  wire :btb_13_1_offset, width: 13
  wire :btb_13_2_offset, width: 13
  wire :btb_13_3_offset, width: 13
  wire :btb_14_0_offset, width: 13
  wire :btb_14_1_offset, width: 13
  wire :btb_14_2_offset, width: 13
  wire :btb_14_3_offset, width: 13
  wire :btb_15_0_offset, width: 13
  wire :btb_15_1_offset, width: 13
  wire :btb_15_2_offset, width: 13
  wire :btb_15_3_offset, width: 13
  wire :s1_hit_ohs_0_0
  wire :s1_hit_ohs_0_1
  wire :s1_hit_ohs_0_2
  wire :s1_hit_ohs_0_3
  wire :s1_hit_ohs_0_4
  wire :s1_hit_ohs_0_5
  wire :s1_hit_ohs_0_6
  wire :s1_hit_ohs_0_7
  wire :s1_hit_ohs_0_8
  wire :s1_hit_ohs_0_9
  wire :s1_hit_ohs_0_10
  wire :s1_hit_ohs_0_11
  wire :s1_hit_ohs_0_12
  wire :s1_hit_ohs_0_13
  wire :s1_hit_ohs_0_14
  wire :s1_hit_ohs_1_0
  wire :s1_hit_ohs_1_1
  wire :s1_hit_ohs_1_2
  wire :s1_hit_ohs_1_3
  wire :s1_hit_ohs_1_4
  wire :s1_hit_ohs_1_5
  wire :s1_hit_ohs_1_6
  wire :s1_hit_ohs_1_7
  wire :s1_hit_ohs_1_8
  wire :s1_hit_ohs_1_9
  wire :s1_hit_ohs_1_10
  wire :s1_hit_ohs_1_11
  wire :s1_hit_ohs_1_12
  wire :s1_hit_ohs_1_13
  wire :s1_hit_ohs_1_14
  wire :s1_hit_ohs_2_0
  wire :s1_hit_ohs_2_1
  wire :s1_hit_ohs_2_2
  wire :s1_hit_ohs_2_3
  wire :s1_hit_ohs_2_4
  wire :s1_hit_ohs_2_5
  wire :s1_hit_ohs_2_6
  wire :s1_hit_ohs_2_7
  wire :s1_hit_ohs_2_8
  wire :s1_hit_ohs_2_9
  wire :s1_hit_ohs_2_10
  wire :s1_hit_ohs_2_11
  wire :s1_hit_ohs_2_12
  wire :s1_hit_ohs_2_13
  wire :s1_hit_ohs_2_14
  wire :s1_hit_ohs_3_0
  wire :s1_hit_ohs_3_1
  wire :s1_hit_ohs_3_2
  wire :s1_hit_ohs_3_3
  wire :s1_hit_ohs_3_4
  wire :s1_hit_ohs_3_5
  wire :s1_hit_ohs_3_6
  wire :s1_hit_ohs_3_7
  wire :s1_hit_ohs_3_8
  wire :s1_hit_ohs_3_9
  wire :s1_hit_ohs_3_10
  wire :s1_hit_ohs_3_11
  wire :s1_hit_ohs_3_12
  wire :s1_hit_ohs_3_13
  wire :s1_hit_ohs_3_14
  wire :s1_hits_0
  wire :s1_hits_1
  wire :s1_hits_2
  wire :s1_hits_3
  wire :s1_hit_ways_0, width: 4
  wire :s1_hit_ways_1, width: 4
  wire :s1_hit_ways_2, width: 4
  wire :s1_hit_ways_3, width: 4
  wire :s1_resp_0_valid
  wire :_GEN, width: 208
  wire :_s1_resp_0_bits_T_4, width: 40
  wire :_GEN_0, width: 16
  wire :_GEN_1, width: 32
  wire :s1_is_br_0
  wire :s1_is_jal_0
  wire :s1_resp_1_valid
  wire :_GEN_2, width: 208
  wire :_s1_resp_1_bits_T_4, width: 40
  wire :_GEN_3, width: 16
  wire :_GEN_4, width: 32
  wire :s1_is_br_1
  wire :s1_is_jal_1
  wire :s1_resp_2_valid
  wire :_GEN_5, width: 208
  wire :_s1_resp_2_bits_T_4, width: 40
  wire :_GEN_6, width: 16
  wire :_GEN_7, width: 32
  wire :s1_is_br_2
  wire :s1_is_jal_2
  wire :s1_resp_3_valid
  wire :_GEN_8, width: 208
  wire :_s1_resp_3_bits_T_4, width: 40
  wire :_GEN_9, width: 16
  wire :_GEN_10, width: 32
  wire :s1_is_br_3
  wire :s1_is_jal_3
  wire :io_resp_f2_0_REG_is_br
  wire :io_resp_f2_0_REG_is_jal
  wire :io_resp_f2_0_REG_predicted_pc_valid
  wire :io_resp_f2_0_REG_predicted_pc_bits, width: 40
  wire :io_resp_f3_0_REG_is_br
  wire :io_resp_f3_0_REG_is_jal
  wire :io_resp_f3_0_REG_predicted_pc_valid
  wire :io_resp_f3_0_REG_predicted_pc_bits, width: 40
  wire :io_resp_f2_1_REG_is_br
  wire :io_resp_f2_1_REG_is_jal
  wire :io_resp_f2_1_REG_predicted_pc_valid
  wire :io_resp_f2_1_REG_predicted_pc_bits, width: 40
  wire :io_resp_f3_1_REG_is_br
  wire :io_resp_f3_1_REG_is_jal
  wire :io_resp_f3_1_REG_predicted_pc_valid
  wire :io_resp_f3_1_REG_predicted_pc_bits, width: 40
  wire :io_resp_f2_2_REG_is_br
  wire :io_resp_f2_2_REG_is_jal
  wire :io_resp_f2_2_REG_predicted_pc_valid
  wire :io_resp_f2_2_REG_predicted_pc_bits, width: 40
  wire :io_resp_f3_2_REG_is_br
  wire :io_resp_f3_2_REG_is_jal
  wire :io_resp_f3_2_REG_predicted_pc_valid
  wire :io_resp_f3_2_REG_predicted_pc_bits, width: 40
  wire :io_resp_f2_3_REG_is_br
  wire :io_resp_f2_3_REG_is_jal
  wire :io_resp_f2_3_REG_predicted_pc_valid
  wire :io_resp_f2_3_REG_predicted_pc_bits, width: 40
  wire :io_resp_f3_3_REG_is_br
  wire :io_resp_f3_3_REG_is_jal
  wire :io_resp_f3_3_REG_predicted_pc_valid
  wire :io_resp_f3_3_REG_predicted_pc_bits, width: 40
  wire :io_f3_meta_REG, width: 8
  wire :io_f3_meta_REG_1, width: 8
  wire :was_taken
  wire :_was_taken_T_3
  wire :was_taken_1
  wire :_was_taken_T_6
  wire :was_taken_2
  wire :was_taken_3
  wire :_GEN_11, width: 4
  wire :_GEN_12, width: 4
  wire :_alloc_way_T_599, width: 4
  wire :_s1_meta_write_way_T_9, width: 15
  wire :_new_offset_value_T_5, width: 13
  wire :_GEN_13
  wire :_GEN_14
  wire :_GEN_15
  wire :_GEN_16
  wire :_GEN_17
  wire :_GEN_18
  wire :_GEN_19
  wire :_GEN_20
  wire :_GEN_21
  wire :_GEN_22
  wire :_GEN_23
  wire :_GEN_24
  wire :_GEN_25
  wire :_GEN_26
  wire :_GEN_27
  wire :_GEN_28
  wire :_GEN_29
  wire :_GEN_30
  wire :_GEN_31
  wire :_GEN_32
  wire :_GEN_33
  wire :_GEN_34, width: 2
  wire :_meta_0_ctr_T_12, width: 2
  wire :_GEN_35
  wire :_GEN_36, width: 2
  wire :_meta_1_ctr_T_12, width: 2
  wire :_GEN_37
  wire :_GEN_38, width: 2
  wire :_meta_2_ctr_T_12, width: 2
  wire :_GEN_39
  wire :_GEN_40, width: 2
  wire :_meta_3_ctr_T_12, width: 2

  sequential clock: :clock do
    s1_idx <= io_f0_pc[39..3]
    s1_valid <= io_f0_valid
    s1_pc <= io_f0_pc
    s1_update_valid <= io_update_valid
    s1_update_bits_is_mispredict_update <= io_update_bits_is_mispredict_update
    s1_update_bits_is_repair_update <= io_update_bits_is_repair_update
    s1_update_bits_btb_mispredicts <= io_update_bits_btb_mispredicts
    s1_update_bits_pc <= io_update_bits_pc
    s1_update_bits_br_mask <= io_update_bits_br_mask
    s1_update_bits_cfi_idx_valid <= io_update_bits_cfi_idx_valid
    s1_update_bits_cfi_idx_bits <= io_update_bits_cfi_idx_bits
    s1_update_bits_cfi_taken <= io_update_bits_cfi_taken
    s1_update_bits_cfi_is_jal <= io_update_bits_cfi_is_jal
    s1_update_bits_target <= io_update_bits_target
    s1_update_bits_meta <= io_update_bits_meta
    s1_update_idx <= io_update_bits_pc[39..3]
    btb_0_0_offset <= mux(((_GEN_14 & _GEN_15) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_0_0_offset)
    btb_0_1_offset <= mux(((_GEN_14 & _GEN_15) & _GEN_16), _new_offset_value_T_5, btb_0_1_offset)
    btb_0_2_offset <= mux(((_GEN_14 & _GEN_15) & _GEN_17), _new_offset_value_T_5, btb_0_2_offset)
    btb_0_3_offset <= mux(((_GEN_14 & _GEN_15) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_0_3_offset)
    btb_1_0_offset <= mux(((_GEN_14 & _GEN_18) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_1_0_offset)
    btb_1_1_offset <= mux(((_GEN_14 & _GEN_18) & _GEN_16), _new_offset_value_T_5, btb_1_1_offset)
    btb_1_2_offset <= mux(((_GEN_14 & _GEN_18) & _GEN_17), _new_offset_value_T_5, btb_1_2_offset)
    btb_1_3_offset <= mux(((_GEN_14 & _GEN_18) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_1_3_offset)
    btb_2_0_offset <= mux(((_GEN_14 & _GEN_19) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_2_0_offset)
    btb_2_1_offset <= mux(((_GEN_14 & _GEN_19) & _GEN_16), _new_offset_value_T_5, btb_2_1_offset)
    btb_2_2_offset <= mux(((_GEN_14 & _GEN_19) & _GEN_17), _new_offset_value_T_5, btb_2_2_offset)
    btb_2_3_offset <= mux(((_GEN_14 & _GEN_19) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_2_3_offset)
    btb_3_0_offset <= mux(((_GEN_14 & _GEN_20) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_3_0_offset)
    btb_3_1_offset <= mux(((_GEN_14 & _GEN_20) & _GEN_16), _new_offset_value_T_5, btb_3_1_offset)
    btb_3_2_offset <= mux(((_GEN_14 & _GEN_20) & _GEN_17), _new_offset_value_T_5, btb_3_2_offset)
    btb_3_3_offset <= mux(((_GEN_14 & _GEN_20) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_3_3_offset)
    btb_4_0_offset <= mux(((_GEN_14 & _GEN_21) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_4_0_offset)
    btb_4_1_offset <= mux(((_GEN_14 & _GEN_21) & _GEN_16), _new_offset_value_T_5, btb_4_1_offset)
    btb_4_2_offset <= mux(((_GEN_14 & _GEN_21) & _GEN_17), _new_offset_value_T_5, btb_4_2_offset)
    btb_4_3_offset <= mux(((_GEN_14 & _GEN_21) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_4_3_offset)
    btb_5_0_offset <= mux(((_GEN_14 & _GEN_22) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_5_0_offset)
    btb_5_1_offset <= mux(((_GEN_14 & _GEN_22) & _GEN_16), _new_offset_value_T_5, btb_5_1_offset)
    btb_5_2_offset <= mux(((_GEN_14 & _GEN_22) & _GEN_17), _new_offset_value_T_5, btb_5_2_offset)
    btb_5_3_offset <= mux(((_GEN_14 & _GEN_22) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_5_3_offset)
    btb_6_0_offset <= mux(((_GEN_14 & _GEN_23) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_6_0_offset)
    btb_6_1_offset <= mux(((_GEN_14 & _GEN_23) & _GEN_16), _new_offset_value_T_5, btb_6_1_offset)
    btb_6_2_offset <= mux(((_GEN_14 & _GEN_23) & _GEN_17), _new_offset_value_T_5, btb_6_2_offset)
    btb_6_3_offset <= mux(((_GEN_14 & _GEN_23) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_6_3_offset)
    btb_7_0_offset <= mux(((_GEN_14 & _GEN_24) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_7_0_offset)
    btb_7_1_offset <= mux(((_GEN_14 & _GEN_24) & _GEN_16), _new_offset_value_T_5, btb_7_1_offset)
    btb_7_2_offset <= mux(((_GEN_14 & _GEN_24) & _GEN_17), _new_offset_value_T_5, btb_7_2_offset)
    btb_7_3_offset <= mux(((_GEN_14 & _GEN_24) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_7_3_offset)
    btb_8_0_offset <= mux(((_GEN_14 & _GEN_25) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_8_0_offset)
    btb_8_1_offset <= mux(((_GEN_14 & _GEN_25) & _GEN_16), _new_offset_value_T_5, btb_8_1_offset)
    btb_8_2_offset <= mux(((_GEN_14 & _GEN_25) & _GEN_17), _new_offset_value_T_5, btb_8_2_offset)
    btb_8_3_offset <= mux(((_GEN_14 & _GEN_25) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_8_3_offset)
    btb_9_0_offset <= mux(((_GEN_14 & _GEN_26) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_9_0_offset)
    btb_9_1_offset <= mux(((_GEN_14 & _GEN_26) & _GEN_16), _new_offset_value_T_5, btb_9_1_offset)
    btb_9_2_offset <= mux(((_GEN_14 & _GEN_26) & _GEN_17), _new_offset_value_T_5, btb_9_2_offset)
    btb_9_3_offset <= mux(((_GEN_14 & _GEN_26) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_9_3_offset)
    btb_10_0_offset <= mux(((_GEN_14 & _GEN_27) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_10_0_offset)
    btb_10_1_offset <= mux(((_GEN_14 & _GEN_27) & _GEN_16), _new_offset_value_T_5, btb_10_1_offset)
    btb_10_2_offset <= mux(((_GEN_14 & _GEN_27) & _GEN_17), _new_offset_value_T_5, btb_10_2_offset)
    btb_10_3_offset <= mux(((_GEN_14 & _GEN_27) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_10_3_offset)
    btb_11_0_offset <= mux(((_GEN_14 & _GEN_28) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_11_0_offset)
    btb_11_1_offset <= mux(((_GEN_14 & _GEN_28) & _GEN_16), _new_offset_value_T_5, btb_11_1_offset)
    btb_11_2_offset <= mux(((_GEN_14 & _GEN_28) & _GEN_17), _new_offset_value_T_5, btb_11_2_offset)
    btb_11_3_offset <= mux(((_GEN_14 & _GEN_28) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_11_3_offset)
    btb_12_0_offset <= mux(((_GEN_14 & _GEN_29) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_12_0_offset)
    btb_12_1_offset <= mux(((_GEN_14 & _GEN_29) & _GEN_16), _new_offset_value_T_5, btb_12_1_offset)
    btb_12_2_offset <= mux(((_GEN_14 & _GEN_29) & _GEN_17), _new_offset_value_T_5, btb_12_2_offset)
    btb_12_3_offset <= mux(((_GEN_14 & _GEN_29) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_12_3_offset)
    btb_13_0_offset <= mux(((_GEN_14 & _GEN_30) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_13_0_offset)
    btb_13_1_offset <= mux(((_GEN_14 & _GEN_30) & _GEN_16), _new_offset_value_T_5, btb_13_1_offset)
    btb_13_2_offset <= mux(((_GEN_14 & _GEN_30) & _GEN_17), _new_offset_value_T_5, btb_13_2_offset)
    btb_13_3_offset <= mux(((_GEN_14 & _GEN_30) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_13_3_offset)
    btb_14_0_offset <= mux(((_GEN_14 & _GEN_31) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_14_0_offset)
    btb_14_1_offset <= mux(((_GEN_14 & _GEN_31) & _GEN_16), _new_offset_value_T_5, btb_14_1_offset)
    btb_14_2_offset <= mux(((_GEN_14 & _GEN_31) & _GEN_17), _new_offset_value_T_5, btb_14_2_offset)
    btb_14_3_offset <= mux(((_GEN_14 & _GEN_31) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_14_3_offset)
    btb_15_0_offset <= mux(((_GEN_14 & reduce_and(s1_update_bits_meta[3..0])) & (~reduce_or(s1_update_bits_cfi_idx_bits))), _new_offset_value_T_5, btb_15_0_offset)
    btb_15_1_offset <= mux(((_GEN_14 & reduce_and(s1_update_bits_meta[3..0])) & _GEN_16), _new_offset_value_T_5, btb_15_1_offset)
    btb_15_2_offset <= mux(((_GEN_14 & reduce_and(s1_update_bits_meta[3..0])) & _GEN_17), _new_offset_value_T_5, btb_15_2_offset)
    btb_15_3_offset <= mux(((_GEN_14 & reduce_and(s1_update_bits_meta[3..0])) & reduce_and(s1_update_bits_cfi_idx_bits)), _new_offset_value_T_5, btb_15_3_offset)
    io_resp_f2_0_REG_is_br <= s1_is_br_0
    io_resp_f2_0_REG_is_jal <= s1_is_jal_0
    io_resp_f2_0_REG_predicted_pc_valid <= s1_resp_0_valid
    io_resp_f2_0_REG_predicted_pc_bits <= _s1_resp_0_bits_T_4
    io_resp_f3_0_REG_is_br <= io_resp_f2_0_REG_is_br
    io_resp_f3_0_REG_is_jal <= io_resp_f2_0_REG_is_jal
    io_resp_f3_0_REG_predicted_pc_valid <= io_resp_f2_0_REG_predicted_pc_valid
    io_resp_f3_0_REG_predicted_pc_bits <= io_resp_f2_0_REG_predicted_pc_bits
    io_resp_f2_1_REG_is_br <= s1_is_br_1
    io_resp_f2_1_REG_is_jal <= s1_is_jal_1
    io_resp_f2_1_REG_predicted_pc_valid <= s1_resp_1_valid
    io_resp_f2_1_REG_predicted_pc_bits <= _s1_resp_1_bits_T_4
    io_resp_f3_1_REG_is_br <= io_resp_f2_1_REG_is_br
    io_resp_f3_1_REG_is_jal <= io_resp_f2_1_REG_is_jal
    io_resp_f3_1_REG_predicted_pc_valid <= io_resp_f2_1_REG_predicted_pc_valid
    io_resp_f3_1_REG_predicted_pc_bits <= io_resp_f2_1_REG_predicted_pc_bits
    io_resp_f2_2_REG_is_br <= s1_is_br_2
    io_resp_f2_2_REG_is_jal <= s1_is_jal_2
    io_resp_f2_2_REG_predicted_pc_valid <= s1_resp_2_valid
    io_resp_f2_2_REG_predicted_pc_bits <= _s1_resp_2_bits_T_4
    io_resp_f3_2_REG_is_br <= io_resp_f2_2_REG_is_br
    io_resp_f3_2_REG_is_jal <= io_resp_f2_2_REG_is_jal
    io_resp_f3_2_REG_predicted_pc_valid <= io_resp_f2_2_REG_predicted_pc_valid
    io_resp_f3_2_REG_predicted_pc_bits <= io_resp_f2_2_REG_predicted_pc_bits
    io_resp_f2_3_REG_is_br <= s1_is_br_3
    io_resp_f2_3_REG_is_jal <= s1_is_jal_3
    io_resp_f2_3_REG_predicted_pc_valid <= s1_resp_3_valid
    io_resp_f2_3_REG_predicted_pc_bits <= _s1_resp_3_bits_T_4
    io_resp_f3_3_REG_is_br <= io_resp_f2_3_REG_is_br
    io_resp_f3_3_REG_is_jal <= io_resp_f2_3_REG_is_jal
    io_resp_f3_3_REG_predicted_pc_valid <= io_resp_f2_3_REG_predicted_pc_valid
    io_resp_f3_3_REG_predicted_pc_bits <= io_resp_f2_3_REG_predicted_pc_bits
    _io_f3_meta_reg_1 = mux(_s1_meta_write_way_T_9[13], lit(13, width: 4), cat(lit(7, width: 3), (~_s1_meta_write_way_T_9[14])))
    _io_f3_meta_reg_2 = mux(_s1_meta_write_way_T_9[11], lit(11, width: 4), mux(_s1_meta_write_way_T_9[12], lit(12, width: 4), _io_f3_meta_reg_1))
    _io_f3_meta_reg_3 = mux(_s1_meta_write_way_T_9[9], lit(9, width: 4), mux(_s1_meta_write_way_T_9[10], lit(10, width: 4), _io_f3_meta_reg_2))
    _io_f3_meta_reg_4 = mux(_s1_meta_write_way_T_9[7], lit(7, width: 4), mux(_s1_meta_write_way_T_9[8], lit(8, width: 4), _io_f3_meta_reg_3))
    _io_f3_meta_reg_5 = mux(_s1_meta_write_way_T_9[5], lit(5, width: 4), mux(_s1_meta_write_way_T_9[6], lit(6, width: 4), _io_f3_meta_reg_4))
    _io_f3_meta_reg_6 = mux(_s1_meta_write_way_T_9[3], lit(3, width: 4), mux(_s1_meta_write_way_T_9[4], lit(4, width: 4), _io_f3_meta_reg_5))
    _io_f3_meta_reg_7 = mux(_s1_meta_write_way_T_9[1], lit(1, width: 4), mux(_s1_meta_write_way_T_9[2], lit(2, width: 4), _io_f3_meta_reg_6))
    _io_f3_meta_reg_8 = mux((((s1_hits_0 | s1_hits_1) | s1_hits_2) | s1_hits_3), mux(_s1_meta_write_way_T_9[0], lit(0, width: 4), _io_f3_meta_reg_7), cat(_alloc_way_T_599[3..1], (_alloc_way_T_599[0] ^ meta_15_3_tag[36])))
    io_f3_meta_REG <= cat(s1_hits_3, s1_hits_2, s1_hits_1, s1_hits_0, _io_f3_meta_reg_8)
    io_f3_meta_REG_1 <= io_f3_meta_REG
    meta_0_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_15), s1_update_bits_br_mask[0], meta_0_0_is_br))
    meta_0_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_15), s1_update_idx, meta_0_0_tag))
    meta_0_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_15), _meta_0_ctr_T_12, meta_0_0_ctr))
    meta_0_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_15), s1_update_bits_br_mask[1], meta_0_1_is_br))
    meta_0_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_15), s1_update_idx, meta_0_1_tag))
    meta_0_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_15), _meta_1_ctr_T_12, meta_0_1_ctr))
    meta_0_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_15), s1_update_bits_br_mask[2], meta_0_2_is_br))
    meta_0_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_15), s1_update_idx, meta_0_2_tag))
    meta_0_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_15), _meta_2_ctr_T_12, meta_0_2_ctr))
    meta_0_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_15), s1_update_bits_br_mask[3], meta_0_3_is_br))
    meta_0_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_15), s1_update_idx, meta_0_3_tag))
    meta_0_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_15), _meta_3_ctr_T_12, meta_0_3_ctr))
    meta_1_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_18), s1_update_bits_br_mask[0], meta_1_0_is_br))
    meta_1_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_18), s1_update_idx, meta_1_0_tag))
    meta_1_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_18), _meta_0_ctr_T_12, meta_1_0_ctr))
    meta_1_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_18), s1_update_bits_br_mask[1], meta_1_1_is_br))
    meta_1_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_18), s1_update_idx, meta_1_1_tag))
    meta_1_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_18), _meta_1_ctr_T_12, meta_1_1_ctr))
    meta_1_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_18), s1_update_bits_br_mask[2], meta_1_2_is_br))
    meta_1_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_18), s1_update_idx, meta_1_2_tag))
    meta_1_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_18), _meta_2_ctr_T_12, meta_1_2_ctr))
    meta_1_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_18), s1_update_bits_br_mask[3], meta_1_3_is_br))
    meta_1_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_18), s1_update_idx, meta_1_3_tag))
    meta_1_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_18), _meta_3_ctr_T_12, meta_1_3_ctr))
    meta_2_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_19), s1_update_bits_br_mask[0], meta_2_0_is_br))
    meta_2_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_19), s1_update_idx, meta_2_0_tag))
    meta_2_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_19), _meta_0_ctr_T_12, meta_2_0_ctr))
    meta_2_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_19), s1_update_bits_br_mask[1], meta_2_1_is_br))
    meta_2_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_19), s1_update_idx, meta_2_1_tag))
    meta_2_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_19), _meta_1_ctr_T_12, meta_2_1_ctr))
    meta_2_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_19), s1_update_bits_br_mask[2], meta_2_2_is_br))
    meta_2_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_19), s1_update_idx, meta_2_2_tag))
    meta_2_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_19), _meta_2_ctr_T_12, meta_2_2_ctr))
    meta_2_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_19), s1_update_bits_br_mask[3], meta_2_3_is_br))
    meta_2_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_19), s1_update_idx, meta_2_3_tag))
    meta_2_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_19), _meta_3_ctr_T_12, meta_2_3_ctr))
    meta_3_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_20), s1_update_bits_br_mask[0], meta_3_0_is_br))
    meta_3_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_20), s1_update_idx, meta_3_0_tag))
    meta_3_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_20), _meta_0_ctr_T_12, meta_3_0_ctr))
    meta_3_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_20), s1_update_bits_br_mask[1], meta_3_1_is_br))
    meta_3_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_20), s1_update_idx, meta_3_1_tag))
    meta_3_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_20), _meta_1_ctr_T_12, meta_3_1_ctr))
    meta_3_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_20), s1_update_bits_br_mask[2], meta_3_2_is_br))
    meta_3_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_20), s1_update_idx, meta_3_2_tag))
    meta_3_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_20), _meta_2_ctr_T_12, meta_3_2_ctr))
    meta_3_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_20), s1_update_bits_br_mask[3], meta_3_3_is_br))
    meta_3_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_20), s1_update_idx, meta_3_3_tag))
    meta_3_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_20), _meta_3_ctr_T_12, meta_3_3_ctr))
    meta_4_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_21), s1_update_bits_br_mask[0], meta_4_0_is_br))
    meta_4_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_21), s1_update_idx, meta_4_0_tag))
    meta_4_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_21), _meta_0_ctr_T_12, meta_4_0_ctr))
    meta_4_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_21), s1_update_bits_br_mask[1], meta_4_1_is_br))
    meta_4_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_21), s1_update_idx, meta_4_1_tag))
    meta_4_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_21), _meta_1_ctr_T_12, meta_4_1_ctr))
    meta_4_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_21), s1_update_bits_br_mask[2], meta_4_2_is_br))
    meta_4_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_21), s1_update_idx, meta_4_2_tag))
    meta_4_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_21), _meta_2_ctr_T_12, meta_4_2_ctr))
    meta_4_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_21), s1_update_bits_br_mask[3], meta_4_3_is_br))
    meta_4_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_21), s1_update_idx, meta_4_3_tag))
    meta_4_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_21), _meta_3_ctr_T_12, meta_4_3_ctr))
    meta_5_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_22), s1_update_bits_br_mask[0], meta_5_0_is_br))
    meta_5_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_22), s1_update_idx, meta_5_0_tag))
    meta_5_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_22), _meta_0_ctr_T_12, meta_5_0_ctr))
    meta_5_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_22), s1_update_bits_br_mask[1], meta_5_1_is_br))
    meta_5_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_22), s1_update_idx, meta_5_1_tag))
    meta_5_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_22), _meta_1_ctr_T_12, meta_5_1_ctr))
    meta_5_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_22), s1_update_bits_br_mask[2], meta_5_2_is_br))
    meta_5_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_22), s1_update_idx, meta_5_2_tag))
    meta_5_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_22), _meta_2_ctr_T_12, meta_5_2_ctr))
    meta_5_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_22), s1_update_bits_br_mask[3], meta_5_3_is_br))
    meta_5_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_22), s1_update_idx, meta_5_3_tag))
    meta_5_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_22), _meta_3_ctr_T_12, meta_5_3_ctr))
    meta_6_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_23), s1_update_bits_br_mask[0], meta_6_0_is_br))
    meta_6_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_23), s1_update_idx, meta_6_0_tag))
    meta_6_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_23), _meta_0_ctr_T_12, meta_6_0_ctr))
    meta_6_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_23), s1_update_bits_br_mask[1], meta_6_1_is_br))
    meta_6_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_23), s1_update_idx, meta_6_1_tag))
    meta_6_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_23), _meta_1_ctr_T_12, meta_6_1_ctr))
    meta_6_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_23), s1_update_bits_br_mask[2], meta_6_2_is_br))
    meta_6_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_23), s1_update_idx, meta_6_2_tag))
    meta_6_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_23), _meta_2_ctr_T_12, meta_6_2_ctr))
    meta_6_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_23), s1_update_bits_br_mask[3], meta_6_3_is_br))
    meta_6_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_23), s1_update_idx, meta_6_3_tag))
    meta_6_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_23), _meta_3_ctr_T_12, meta_6_3_ctr))
    meta_7_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_24), s1_update_bits_br_mask[0], meta_7_0_is_br))
    meta_7_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_24), s1_update_idx, meta_7_0_tag))
    meta_7_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_24), _meta_0_ctr_T_12, meta_7_0_ctr))
    meta_7_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_24), s1_update_bits_br_mask[1], meta_7_1_is_br))
    meta_7_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_24), s1_update_idx, meta_7_1_tag))
    meta_7_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_24), _meta_1_ctr_T_12, meta_7_1_ctr))
    meta_7_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_24), s1_update_bits_br_mask[2], meta_7_2_is_br))
    meta_7_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_24), s1_update_idx, meta_7_2_tag))
    meta_7_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_24), _meta_2_ctr_T_12, meta_7_2_ctr))
    meta_7_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_24), s1_update_bits_br_mask[3], meta_7_3_is_br))
    meta_7_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_24), s1_update_idx, meta_7_3_tag))
    meta_7_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_24), _meta_3_ctr_T_12, meta_7_3_ctr))
    meta_8_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_25), s1_update_bits_br_mask[0], meta_8_0_is_br))
    meta_8_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_25), s1_update_idx, meta_8_0_tag))
    meta_8_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_25), _meta_0_ctr_T_12, meta_8_0_ctr))
    meta_8_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_25), s1_update_bits_br_mask[1], meta_8_1_is_br))
    meta_8_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_25), s1_update_idx, meta_8_1_tag))
    meta_8_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_25), _meta_1_ctr_T_12, meta_8_1_ctr))
    meta_8_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_25), s1_update_bits_br_mask[2], meta_8_2_is_br))
    meta_8_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_25), s1_update_idx, meta_8_2_tag))
    meta_8_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_25), _meta_2_ctr_T_12, meta_8_2_ctr))
    meta_8_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_25), s1_update_bits_br_mask[3], meta_8_3_is_br))
    meta_8_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_25), s1_update_idx, meta_8_3_tag))
    meta_8_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_25), _meta_3_ctr_T_12, meta_8_3_ctr))
    meta_9_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_26), s1_update_bits_br_mask[0], meta_9_0_is_br))
    meta_9_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_26), s1_update_idx, meta_9_0_tag))
    meta_9_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_26), _meta_0_ctr_T_12, meta_9_0_ctr))
    meta_9_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_26), s1_update_bits_br_mask[1], meta_9_1_is_br))
    meta_9_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_26), s1_update_idx, meta_9_1_tag))
    meta_9_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_26), _meta_1_ctr_T_12, meta_9_1_ctr))
    meta_9_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_26), s1_update_bits_br_mask[2], meta_9_2_is_br))
    meta_9_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_26), s1_update_idx, meta_9_2_tag))
    meta_9_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_26), _meta_2_ctr_T_12, meta_9_2_ctr))
    meta_9_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_26), s1_update_bits_br_mask[3], meta_9_3_is_br))
    meta_9_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_26), s1_update_idx, meta_9_3_tag))
    meta_9_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_26), _meta_3_ctr_T_12, meta_9_3_ctr))
    meta_10_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_27), s1_update_bits_br_mask[0], meta_10_0_is_br))
    meta_10_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_27), s1_update_idx, meta_10_0_tag))
    meta_10_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_27), _meta_0_ctr_T_12, meta_10_0_ctr))
    meta_10_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_27), s1_update_bits_br_mask[1], meta_10_1_is_br))
    meta_10_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_27), s1_update_idx, meta_10_1_tag))
    meta_10_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_27), _meta_1_ctr_T_12, meta_10_1_ctr))
    meta_10_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_27), s1_update_bits_br_mask[2], meta_10_2_is_br))
    meta_10_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_27), s1_update_idx, meta_10_2_tag))
    meta_10_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_27), _meta_2_ctr_T_12, meta_10_2_ctr))
    meta_10_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_27), s1_update_bits_br_mask[3], meta_10_3_is_br))
    meta_10_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_27), s1_update_idx, meta_10_3_tag))
    meta_10_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_27), _meta_3_ctr_T_12, meta_10_3_ctr))
    meta_11_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_28), s1_update_bits_br_mask[0], meta_11_0_is_br))
    meta_11_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_28), s1_update_idx, meta_11_0_tag))
    meta_11_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_28), _meta_0_ctr_T_12, meta_11_0_ctr))
    meta_11_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_28), s1_update_bits_br_mask[1], meta_11_1_is_br))
    meta_11_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_28), s1_update_idx, meta_11_1_tag))
    meta_11_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_28), _meta_1_ctr_T_12, meta_11_1_ctr))
    meta_11_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_28), s1_update_bits_br_mask[2], meta_11_2_is_br))
    meta_11_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_28), s1_update_idx, meta_11_2_tag))
    meta_11_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_28), _meta_2_ctr_T_12, meta_11_2_ctr))
    meta_11_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_28), s1_update_bits_br_mask[3], meta_11_3_is_br))
    meta_11_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_28), s1_update_idx, meta_11_3_tag))
    meta_11_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_28), _meta_3_ctr_T_12, meta_11_3_ctr))
    meta_12_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_29), s1_update_bits_br_mask[0], meta_12_0_is_br))
    meta_12_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_29), s1_update_idx, meta_12_0_tag))
    meta_12_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_29), _meta_0_ctr_T_12, meta_12_0_ctr))
    meta_12_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_29), s1_update_bits_br_mask[1], meta_12_1_is_br))
    meta_12_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_29), s1_update_idx, meta_12_1_tag))
    meta_12_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_29), _meta_1_ctr_T_12, meta_12_1_ctr))
    meta_12_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_29), s1_update_bits_br_mask[2], meta_12_2_is_br))
    meta_12_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_29), s1_update_idx, meta_12_2_tag))
    meta_12_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_29), _meta_2_ctr_T_12, meta_12_2_ctr))
    meta_12_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_29), s1_update_bits_br_mask[3], meta_12_3_is_br))
    meta_12_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_29), s1_update_idx, meta_12_3_tag))
    meta_12_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_29), _meta_3_ctr_T_12, meta_12_3_ctr))
    meta_13_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_30), s1_update_bits_br_mask[0], meta_13_0_is_br))
    meta_13_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_30), s1_update_idx, meta_13_0_tag))
    meta_13_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_30), _meta_0_ctr_T_12, meta_13_0_ctr))
    meta_13_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_30), s1_update_bits_br_mask[1], meta_13_1_is_br))
    meta_13_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_30), s1_update_idx, meta_13_1_tag))
    meta_13_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_30), _meta_1_ctr_T_12, meta_13_1_ctr))
    meta_13_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_30), s1_update_bits_br_mask[2], meta_13_2_is_br))
    meta_13_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_30), s1_update_idx, meta_13_2_tag))
    meta_13_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_30), _meta_2_ctr_T_12, meta_13_2_ctr))
    meta_13_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_30), s1_update_bits_br_mask[3], meta_13_3_is_br))
    meta_13_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_30), s1_update_idx, meta_13_3_tag))
    meta_13_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_30), _meta_3_ctr_T_12, meta_13_3_ctr))
    meta_14_0_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_33 & _GEN_31), s1_update_bits_br_mask[0], meta_14_0_is_br))
    meta_14_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & _GEN_31), s1_update_idx, meta_14_0_tag))
    meta_14_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & _GEN_31), _meta_0_ctr_T_12, meta_14_0_ctr))
    meta_14_1_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_35 & _GEN_31), s1_update_bits_br_mask[1], meta_14_1_is_br))
    meta_14_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & _GEN_31), s1_update_idx, meta_14_1_tag))
    meta_14_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & _GEN_31), _meta_1_ctr_T_12, meta_14_1_ctr))
    meta_14_2_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_37 & _GEN_31), s1_update_bits_br_mask[2], meta_14_2_is_br))
    meta_14_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & _GEN_31), s1_update_idx, meta_14_2_tag))
    meta_14_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & _GEN_31), _meta_2_ctr_T_12, meta_14_2_ctr))
    meta_14_3_is_br <= mux(reset, lit(0, width: 1), mux((_GEN_39 & _GEN_31), s1_update_bits_br_mask[3], meta_14_3_is_br))
    meta_14_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & _GEN_31), s1_update_idx, meta_14_3_tag))
    meta_14_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & _GEN_31), _meta_3_ctr_T_12, meta_14_3_ctr))
    _meta_15_0_is_br_9 = mux((_GEN_33 & reduce_and(s1_update_bits_meta[3..0])), s1_update_bits_br_mask[0], meta_15_0_is_br)
    meta_15_0_is_br <= mux(reset, lit(0, width: 1), _meta_15_0_is_br_9)
    meta_15_0_tag <= mux(reset, lit(0, width: 37), mux((_GEN_33 & reduce_and(s1_update_bits_meta[3..0])), s1_update_idx, meta_15_0_tag))
    meta_15_0_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_33 & reduce_and(s1_update_bits_meta[3..0])), _meta_0_ctr_T_12, meta_15_0_ctr))
    _meta_15_1_is_br_10 = mux((_GEN_35 & reduce_and(s1_update_bits_meta[3..0])), s1_update_bits_br_mask[1], meta_15_1_is_br)
    meta_15_1_is_br <= mux(reset, lit(0, width: 1), _meta_15_1_is_br_10)
    meta_15_1_tag <= mux(reset, lit(0, width: 37), mux((_GEN_35 & reduce_and(s1_update_bits_meta[3..0])), s1_update_idx, meta_15_1_tag))
    meta_15_1_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_35 & reduce_and(s1_update_bits_meta[3..0])), _meta_1_ctr_T_12, meta_15_1_ctr))
    _meta_15_2_is_br_11 = mux((_GEN_37 & reduce_and(s1_update_bits_meta[3..0])), s1_update_bits_br_mask[2], meta_15_2_is_br)
    meta_15_2_is_br <= mux(reset, lit(0, width: 1), _meta_15_2_is_br_11)
    meta_15_2_tag <= mux(reset, lit(0, width: 37), mux((_GEN_37 & reduce_and(s1_update_bits_meta[3..0])), s1_update_idx, meta_15_2_tag))
    meta_15_2_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_37 & reduce_and(s1_update_bits_meta[3..0])), _meta_2_ctr_T_12, meta_15_2_ctr))
    _meta_15_3_is_br_12 = mux((_GEN_39 & reduce_and(s1_update_bits_meta[3..0])), s1_update_bits_br_mask[3], meta_15_3_is_br)
    meta_15_3_is_br <= mux(reset, lit(0, width: 1), _meta_15_3_is_br_12)
    meta_15_3_tag <= mux(reset, lit(0, width: 37), mux((_GEN_39 & reduce_and(s1_update_bits_meta[3..0])), s1_update_idx, meta_15_3_tag))
    meta_15_3_ctr <= mux(reset, lit(0, width: 2), mux((_GEN_39 & reduce_and(s1_update_bits_meta[3..0])), _meta_3_ctr_T_12, meta_15_3_ctr))
  end

  behavior do
    s1_hit_ohs_0_0 <= (meta_0_0_tag == s1_idx)
    s1_hit_ohs_0_1 <= (meta_1_0_tag == s1_idx)
    s1_hit_ohs_0_2 <= (meta_2_0_tag == s1_idx)
    s1_hit_ohs_0_3 <= (meta_3_0_tag == s1_idx)
    s1_hit_ohs_0_4 <= (meta_4_0_tag == s1_idx)
    s1_hit_ohs_0_5 <= (meta_5_0_tag == s1_idx)
    s1_hit_ohs_0_6 <= (meta_6_0_tag == s1_idx)
    s1_hit_ohs_0_7 <= (meta_7_0_tag == s1_idx)
    s1_hit_ohs_0_8 <= (meta_8_0_tag == s1_idx)
    s1_hit_ohs_0_9 <= (meta_9_0_tag == s1_idx)
    s1_hit_ohs_0_10 <= (meta_10_0_tag == s1_idx)
    s1_hit_ohs_0_11 <= (meta_11_0_tag == s1_idx)
    s1_hit_ohs_0_12 <= (meta_12_0_tag == s1_idx)
    s1_hit_ohs_0_13 <= (meta_13_0_tag == s1_idx)
    s1_hit_ohs_0_14 <= (meta_14_0_tag == s1_idx)
    s1_hit_ohs_1_0 <= (meta_0_1_tag == s1_idx)
    s1_hit_ohs_1_1 <= (meta_1_1_tag == s1_idx)
    s1_hit_ohs_1_2 <= (meta_2_1_tag == s1_idx)
    s1_hit_ohs_1_3 <= (meta_3_1_tag == s1_idx)
    s1_hit_ohs_1_4 <= (meta_4_1_tag == s1_idx)
    s1_hit_ohs_1_5 <= (meta_5_1_tag == s1_idx)
    s1_hit_ohs_1_6 <= (meta_6_1_tag == s1_idx)
    s1_hit_ohs_1_7 <= (meta_7_1_tag == s1_idx)
    s1_hit_ohs_1_8 <= (meta_8_1_tag == s1_idx)
    s1_hit_ohs_1_9 <= (meta_9_1_tag == s1_idx)
    s1_hit_ohs_1_10 <= (meta_10_1_tag == s1_idx)
    s1_hit_ohs_1_11 <= (meta_11_1_tag == s1_idx)
    s1_hit_ohs_1_12 <= (meta_12_1_tag == s1_idx)
    s1_hit_ohs_1_13 <= (meta_13_1_tag == s1_idx)
    s1_hit_ohs_1_14 <= (meta_14_1_tag == s1_idx)
    s1_hit_ohs_2_0 <= (meta_0_2_tag == s1_idx)
    s1_hit_ohs_2_1 <= (meta_1_2_tag == s1_idx)
    s1_hit_ohs_2_2 <= (meta_2_2_tag == s1_idx)
    s1_hit_ohs_2_3 <= (meta_3_2_tag == s1_idx)
    s1_hit_ohs_2_4 <= (meta_4_2_tag == s1_idx)
    s1_hit_ohs_2_5 <= (meta_5_2_tag == s1_idx)
    s1_hit_ohs_2_6 <= (meta_6_2_tag == s1_idx)
    s1_hit_ohs_2_7 <= (meta_7_2_tag == s1_idx)
    s1_hit_ohs_2_8 <= (meta_8_2_tag == s1_idx)
    s1_hit_ohs_2_9 <= (meta_9_2_tag == s1_idx)
    s1_hit_ohs_2_10 <= (meta_10_2_tag == s1_idx)
    s1_hit_ohs_2_11 <= (meta_11_2_tag == s1_idx)
    s1_hit_ohs_2_12 <= (meta_12_2_tag == s1_idx)
    s1_hit_ohs_2_13 <= (meta_13_2_tag == s1_idx)
    s1_hit_ohs_2_14 <= (meta_14_2_tag == s1_idx)
    s1_hit_ohs_3_0 <= (meta_0_3_tag == s1_idx)
    s1_hit_ohs_3_1 <= (meta_1_3_tag == s1_idx)
    s1_hit_ohs_3_2 <= (meta_2_3_tag == s1_idx)
    s1_hit_ohs_3_3 <= (meta_3_3_tag == s1_idx)
    s1_hit_ohs_3_4 <= (meta_4_3_tag == s1_idx)
    s1_hit_ohs_3_5 <= (meta_5_3_tag == s1_idx)
    s1_hit_ohs_3_6 <= (meta_6_3_tag == s1_idx)
    s1_hit_ohs_3_7 <= (meta_7_3_tag == s1_idx)
    s1_hit_ohs_3_8 <= (meta_8_3_tag == s1_idx)
    s1_hit_ohs_3_9 <= (meta_9_3_tag == s1_idx)
    s1_hit_ohs_3_10 <= (meta_10_3_tag == s1_idx)
    s1_hit_ohs_3_11 <= (meta_11_3_tag == s1_idx)
    s1_hit_ohs_3_12 <= (meta_12_3_tag == s1_idx)
    s1_hit_ohs_3_13 <= (meta_13_3_tag == s1_idx)
    s1_hit_ohs_3_14 <= (meta_14_3_tag == s1_idx)
    _s1_hits_0_13 = (((((s1_hit_ohs_0_0 | s1_hit_ohs_0_1) | s1_hit_ohs_0_2) | s1_hit_ohs_0_3) | s1_hit_ohs_0_4) | s1_hit_ohs_0_5)
    _s1_hits_0_14 = (((((_s1_hits_0_13 | s1_hit_ohs_0_6) | s1_hit_ohs_0_7) | s1_hit_ohs_0_8) | s1_hit_ohs_0_9) | s1_hit_ohs_0_10)
    s1_hits_0 <= (((((_s1_hits_0_14 | s1_hit_ohs_0_11) | s1_hit_ohs_0_12) | s1_hit_ohs_0_13) | s1_hit_ohs_0_14) | (meta_15_0_tag == s1_idx))
    _s1_hits_1_15 = (((((s1_hit_ohs_1_0 | s1_hit_ohs_1_1) | s1_hit_ohs_1_2) | s1_hit_ohs_1_3) | s1_hit_ohs_1_4) | s1_hit_ohs_1_5)
    _s1_hits_1_16 = (((((_s1_hits_1_15 | s1_hit_ohs_1_6) | s1_hit_ohs_1_7) | s1_hit_ohs_1_8) | s1_hit_ohs_1_9) | s1_hit_ohs_1_10)
    s1_hits_1 <= (((((_s1_hits_1_16 | s1_hit_ohs_1_11) | s1_hit_ohs_1_12) | s1_hit_ohs_1_13) | s1_hit_ohs_1_14) | (meta_15_1_tag == s1_idx))
    _s1_hits_2_17 = (((((s1_hit_ohs_2_0 | s1_hit_ohs_2_1) | s1_hit_ohs_2_2) | s1_hit_ohs_2_3) | s1_hit_ohs_2_4) | s1_hit_ohs_2_5)
    _s1_hits_2_18 = (((((_s1_hits_2_17 | s1_hit_ohs_2_6) | s1_hit_ohs_2_7) | s1_hit_ohs_2_8) | s1_hit_ohs_2_9) | s1_hit_ohs_2_10)
    s1_hits_2 <= (((((_s1_hits_2_18 | s1_hit_ohs_2_11) | s1_hit_ohs_2_12) | s1_hit_ohs_2_13) | s1_hit_ohs_2_14) | (meta_15_2_tag == s1_idx))
    _s1_hits_3_19 = (((((s1_hit_ohs_3_0 | s1_hit_ohs_3_1) | s1_hit_ohs_3_2) | s1_hit_ohs_3_3) | s1_hit_ohs_3_4) | s1_hit_ohs_3_5)
    _s1_hits_3_20 = (((((_s1_hits_3_19 | s1_hit_ohs_3_6) | s1_hit_ohs_3_7) | s1_hit_ohs_3_8) | s1_hit_ohs_3_9) | s1_hit_ohs_3_10)
    s1_hits_3 <= (((((_s1_hits_3_20 | s1_hit_ohs_3_11) | s1_hit_ohs_3_12) | s1_hit_ohs_3_13) | s1_hit_ohs_3_14) | (meta_15_3_tag == s1_idx))
    _s1_hit_ways_0_21 = mux(s1_hit_ohs_0_12, lit(12, width: 4), mux(s1_hit_ohs_0_13, lit(13, width: 4), cat(lit(7, width: 3), (~s1_hit_ohs_0_14))))
    _s1_hit_ways_0_22 = mux(s1_hit_ohs_0_10, lit(10, width: 4), mux(s1_hit_ohs_0_11, lit(11, width: 4), _s1_hit_ways_0_21))
    _s1_hit_ways_0_23 = mux(s1_hit_ohs_0_7, lit(7, width: 4), mux(s1_hit_ohs_0_8, lit(8, width: 4), mux(s1_hit_ohs_0_9, lit(9, width: 4), _s1_hit_ways_0_22)))
    _s1_hit_ways_0_24 = mux(s1_hit_ohs_0_4, lit(4, width: 4), mux(s1_hit_ohs_0_5, lit(5, width: 4), mux(s1_hit_ohs_0_6, lit(6, width: 4), _s1_hit_ways_0_23)))
    _s1_hit_ways_0_25 = mux(s1_hit_ohs_0_1, lit(1, width: 4), mux(s1_hit_ohs_0_2, lit(2, width: 4), mux(s1_hit_ohs_0_3, lit(3, width: 4), _s1_hit_ways_0_24)))
    s1_hit_ways_0 <= mux(s1_hit_ohs_0_0, lit(0, width: 4), _s1_hit_ways_0_25)
    _s1_hit_ways_1_26 = mux(s1_hit_ohs_1_12, lit(12, width: 4), mux(s1_hit_ohs_1_13, lit(13, width: 4), cat(lit(7, width: 3), (~s1_hit_ohs_1_14))))
    _s1_hit_ways_1_27 = mux(s1_hit_ohs_1_10, lit(10, width: 4), mux(s1_hit_ohs_1_11, lit(11, width: 4), _s1_hit_ways_1_26))
    _s1_hit_ways_1_28 = mux(s1_hit_ohs_1_7, lit(7, width: 4), mux(s1_hit_ohs_1_8, lit(8, width: 4), mux(s1_hit_ohs_1_9, lit(9, width: 4), _s1_hit_ways_1_27)))
    _s1_hit_ways_1_29 = mux(s1_hit_ohs_1_4, lit(4, width: 4), mux(s1_hit_ohs_1_5, lit(5, width: 4), mux(s1_hit_ohs_1_6, lit(6, width: 4), _s1_hit_ways_1_28)))
    _s1_hit_ways_1_30 = mux(s1_hit_ohs_1_1, lit(1, width: 4), mux(s1_hit_ohs_1_2, lit(2, width: 4), mux(s1_hit_ohs_1_3, lit(3, width: 4), _s1_hit_ways_1_29)))
    s1_hit_ways_1 <= mux(s1_hit_ohs_1_0, lit(0, width: 4), _s1_hit_ways_1_30)
    _s1_hit_ways_2_31 = mux(s1_hit_ohs_2_12, lit(12, width: 4), mux(s1_hit_ohs_2_13, lit(13, width: 4), cat(lit(7, width: 3), (~s1_hit_ohs_2_14))))
    _s1_hit_ways_2_32 = mux(s1_hit_ohs_2_10, lit(10, width: 4), mux(s1_hit_ohs_2_11, lit(11, width: 4), _s1_hit_ways_2_31))
    _s1_hit_ways_2_33 = mux(s1_hit_ohs_2_7, lit(7, width: 4), mux(s1_hit_ohs_2_8, lit(8, width: 4), mux(s1_hit_ohs_2_9, lit(9, width: 4), _s1_hit_ways_2_32)))
    _s1_hit_ways_2_34 = mux(s1_hit_ohs_2_4, lit(4, width: 4), mux(s1_hit_ohs_2_5, lit(5, width: 4), mux(s1_hit_ohs_2_6, lit(6, width: 4), _s1_hit_ways_2_33)))
    _s1_hit_ways_2_35 = mux(s1_hit_ohs_2_1, lit(1, width: 4), mux(s1_hit_ohs_2_2, lit(2, width: 4), mux(s1_hit_ohs_2_3, lit(3, width: 4), _s1_hit_ways_2_34)))
    s1_hit_ways_2 <= mux(s1_hit_ohs_2_0, lit(0, width: 4), _s1_hit_ways_2_35)
    _s1_hit_ways_3_36 = mux(s1_hit_ohs_3_12, lit(12, width: 4), mux(s1_hit_ohs_3_13, lit(13, width: 4), cat(lit(7, width: 3), (~s1_hit_ohs_3_14))))
    _s1_hit_ways_3_37 = mux(s1_hit_ohs_3_10, lit(10, width: 4), mux(s1_hit_ohs_3_11, lit(11, width: 4), _s1_hit_ways_3_36))
    _s1_hit_ways_3_38 = mux(s1_hit_ohs_3_7, lit(7, width: 4), mux(s1_hit_ohs_3_8, lit(8, width: 4), mux(s1_hit_ohs_3_9, lit(9, width: 4), _s1_hit_ways_3_37)))
    _s1_hit_ways_3_39 = mux(s1_hit_ohs_3_4, lit(4, width: 4), mux(s1_hit_ohs_3_5, lit(5, width: 4), mux(s1_hit_ohs_3_6, lit(6, width: 4), _s1_hit_ways_3_38)))
    _s1_hit_ways_3_40 = mux(s1_hit_ohs_3_1, lit(1, width: 4), mux(s1_hit_ohs_3_2, lit(2, width: 4), mux(s1_hit_ohs_3_3, lit(3, width: 4), _s1_hit_ways_3_39)))
    s1_hit_ways_3 <= mux(s1_hit_ohs_3_0, lit(0, width: 4), _s1_hit_ways_3_40)
    s1_resp_0_valid <= (s1_valid & s1_hits_0)
    _GEN <= cat(
      btb_15_0_offset, btb_14_0_offset, btb_13_0_offset, btb_12_0_offset, btb_11_0_offset,
      btb_10_0_offset, btb_9_0_offset, btb_8_0_offset, btb_7_0_offset, btb_6_0_offset, btb_5_0_offset,
      btb_4_0_offset, btb_3_0_offset, btb_2_0_offset, btb_1_0_offset, btb_0_0_offset
    )
    __s1_resp_0_bits_t_4_41 = cat(
      (_GEN >> (s1_hit_ways_0.resize(9) * lit(13, width: 9)).resize(9))[12].replicate(27),
      (_GEN >> (s1_hit_ways_0.resize(9) * lit(13, width: 9)).resize(9))[12..0]
    )
    _s1_resp_0_bits_T_4 <= (s1_pc + __s1_resp_0_bits_t_4_41).resize(40)
    _GEN_0 <= cat(
      meta_15_0_is_br, meta_14_0_is_br, meta_13_0_is_br, meta_12_0_is_br, meta_11_0_is_br,
      meta_10_0_is_br, meta_9_0_is_br, meta_8_0_is_br, meta_7_0_is_br, meta_6_0_is_br, meta_5_0_is_br,
      meta_4_0_is_br, meta_3_0_is_br, meta_2_0_is_br, meta_1_0_is_br, meta_0_0_is_br
    )
    _GEN_1 <= cat(
      meta_15_0_ctr, meta_14_0_ctr, meta_13_0_ctr, meta_12_0_ctr, meta_11_0_ctr, meta_10_0_ctr,
      meta_9_0_ctr, meta_8_0_ctr, meta_7_0_ctr, meta_6_0_ctr, meta_5_0_ctr, meta_4_0_ctr,
      meta_3_0_ctr, meta_2_0_ctr, meta_1_0_ctr, meta_0_0_ctr
    )
    s1_is_br_0 <= (s1_resp_0_valid & (_GEN_0 >> s1_hit_ways_0)[0])
    s1_is_jal_0 <= (s1_resp_0_valid & (~(_GEN_0 >> s1_hit_ways_0)[0]))
    s1_resp_1_valid <= (s1_valid & s1_hits_1)
    _GEN_2 <= cat(
      btb_15_1_offset, btb_14_1_offset, btb_13_1_offset, btb_12_1_offset, btb_11_1_offset,
      btb_10_1_offset, btb_9_1_offset, btb_8_1_offset, btb_7_1_offset, btb_6_1_offset, btb_5_1_offset,
      btb_4_1_offset, btb_3_1_offset, btb_2_1_offset, btb_1_1_offset, btb_0_1_offset
    )
    __s1_resp_1_bits_t_4_42 = cat(
      (_GEN_2 >> (s1_hit_ways_1.resize(9) * lit(13, width: 9)).resize(9))[12].replicate(27),
      (_GEN_2 >> (s1_hit_ways_1.resize(9) * lit(13, width: 9)).resize(9))[12..0]
    )
    _s1_resp_1_bits_T_4 <= ((s1_pc + __s1_resp_1_bits_t_4_42).resize(40) + lit(2, width: 40)).resize(40)
    _GEN_3 <= cat(
      meta_15_1_is_br, meta_14_1_is_br, meta_13_1_is_br, meta_12_1_is_br, meta_11_1_is_br,
      meta_10_1_is_br, meta_9_1_is_br, meta_8_1_is_br, meta_7_1_is_br, meta_6_1_is_br, meta_5_1_is_br,
      meta_4_1_is_br, meta_3_1_is_br, meta_2_1_is_br, meta_1_1_is_br, meta_0_1_is_br
    )
    _GEN_4 <= cat(
      meta_15_1_ctr, meta_14_1_ctr, meta_13_1_ctr, meta_12_1_ctr, meta_11_1_ctr, meta_10_1_ctr,
      meta_9_1_ctr, meta_8_1_ctr, meta_7_1_ctr, meta_6_1_ctr, meta_5_1_ctr, meta_4_1_ctr,
      meta_3_1_ctr, meta_2_1_ctr, meta_1_1_ctr, meta_0_1_ctr
    )
    s1_is_br_1 <= (s1_resp_1_valid & (_GEN_3 >> s1_hit_ways_1)[0])
    s1_is_jal_1 <= (s1_resp_1_valid & (~(_GEN_3 >> s1_hit_ways_1)[0]))
    s1_resp_2_valid <= (s1_valid & s1_hits_2)
    _GEN_5 <= cat(
      btb_15_2_offset, btb_14_2_offset, btb_13_2_offset, btb_12_2_offset, btb_11_2_offset,
      btb_10_2_offset, btb_9_2_offset, btb_8_2_offset, btb_7_2_offset, btb_6_2_offset, btb_5_2_offset,
      btb_4_2_offset, btb_3_2_offset, btb_2_2_offset, btb_1_2_offset, btb_0_2_offset
    )
    __s1_resp_2_bits_t_4_43 = cat(
      (_GEN_5 >> (s1_hit_ways_2.resize(9) * lit(13, width: 9)).resize(9))[12].replicate(27),
      (_GEN_5 >> (s1_hit_ways_2.resize(9) * lit(13, width: 9)).resize(9))[12..0]
    )
    _s1_resp_2_bits_T_4 <= ((s1_pc + __s1_resp_2_bits_t_4_43).resize(40) + lit(4, width: 40)).resize(40)
    _GEN_6 <= cat(
      meta_15_2_is_br, meta_14_2_is_br, meta_13_2_is_br, meta_12_2_is_br, meta_11_2_is_br,
      meta_10_2_is_br, meta_9_2_is_br, meta_8_2_is_br, meta_7_2_is_br, meta_6_2_is_br, meta_5_2_is_br,
      meta_4_2_is_br, meta_3_2_is_br, meta_2_2_is_br, meta_1_2_is_br, meta_0_2_is_br
    )
    _GEN_7 <= cat(
      meta_15_2_ctr, meta_14_2_ctr, meta_13_2_ctr, meta_12_2_ctr, meta_11_2_ctr, meta_10_2_ctr,
      meta_9_2_ctr, meta_8_2_ctr, meta_7_2_ctr, meta_6_2_ctr, meta_5_2_ctr, meta_4_2_ctr,
      meta_3_2_ctr, meta_2_2_ctr, meta_1_2_ctr, meta_0_2_ctr
    )
    s1_is_br_2 <= (s1_resp_2_valid & (_GEN_6 >> s1_hit_ways_2)[0])
    s1_is_jal_2 <= (s1_resp_2_valid & (~(_GEN_6 >> s1_hit_ways_2)[0]))
    s1_resp_3_valid <= (s1_valid & s1_hits_3)
    _GEN_8 <= cat(
      btb_15_3_offset, btb_14_3_offset, btb_13_3_offset, btb_12_3_offset, btb_11_3_offset,
      btb_10_3_offset, btb_9_3_offset, btb_8_3_offset, btb_7_3_offset, btb_6_3_offset, btb_5_3_offset,
      btb_4_3_offset, btb_3_3_offset, btb_2_3_offset, btb_1_3_offset, btb_0_3_offset
    )
    __s1_resp_3_bits_t_4_44 = cat(
      (_GEN_8 >> (s1_hit_ways_3.resize(9) * lit(13, width: 9)).resize(9))[12].replicate(27),
      (_GEN_8 >> (s1_hit_ways_3.resize(9) * lit(13, width: 9)).resize(9))[12..0]
    )
    _s1_resp_3_bits_T_4 <= ((s1_pc + __s1_resp_3_bits_t_4_44).resize(40) + lit(6, width: 40)).resize(40)
    _GEN_9 <= cat(
      meta_15_3_is_br, meta_14_3_is_br, meta_13_3_is_br, meta_12_3_is_br, meta_11_3_is_br,
      meta_10_3_is_br, meta_9_3_is_br, meta_8_3_is_br, meta_7_3_is_br, meta_6_3_is_br, meta_5_3_is_br,
      meta_4_3_is_br, meta_3_3_is_br, meta_2_3_is_br, meta_1_3_is_br, meta_0_3_is_br
    )
    _GEN_10 <= cat(
      meta_15_3_ctr, meta_14_3_ctr, meta_13_3_ctr, meta_12_3_ctr, meta_11_3_ctr, meta_10_3_ctr,
      meta_9_3_ctr, meta_8_3_ctr, meta_7_3_ctr, meta_6_3_ctr, meta_5_3_ctr, meta_4_3_ctr,
      meta_3_3_ctr, meta_2_3_ctr, meta_1_3_ctr, meta_0_3_ctr
    )
    s1_is_br_3 <= (s1_resp_3_valid & (_GEN_9 >> s1_hit_ways_3)[0])
    s1_is_jal_3 <= (s1_resp_3_valid & (~(_GEN_9 >> s1_hit_ways_3)[0]))
    was_taken <= (((~reduce_or(s1_update_bits_cfi_idx_bits)) & s1_update_bits_cfi_idx_valid) & (s1_update_bits_cfi_taken | s1_update_bits_cfi_is_jal))
    _was_taken_T_3 <= (s1_update_bits_cfi_idx_bits == lit(1, width: 2))
    was_taken_1 <= ((_was_taken_T_3 & s1_update_bits_cfi_idx_valid) & (s1_update_bits_cfi_taken | s1_update_bits_cfi_is_jal))
    _was_taken_T_6 <= (s1_update_bits_cfi_idx_bits == lit(2, width: 2))
    was_taken_2 <= ((_was_taken_T_6 & s1_update_bits_cfi_idx_valid) & (s1_update_bits_cfi_taken | s1_update_bits_cfi_is_jal))
    was_taken_3 <= ((reduce_and(s1_update_bits_cfi_idx_bits) & s1_update_bits_cfi_idx_valid) & (s1_update_bits_cfi_taken | s1_update_bits_cfi_is_jal))
    __gen_11_45 = (((((s1_idx[3..0] ^ s1_idx[7..4]) ^ s1_idx[11..8]) ^ s1_idx[15..12]) ^ s1_idx[19..16]) ^ s1_idx[23..20])
    __gen_11_46 = ((((__gen_11_45 ^ s1_idx[27..24]) ^ s1_idx[31..28]) ^ s1_idx[35..32]) ^ cat(meta_0_0_tag[2..0], s1_idx[36]))
    __gen_11_47 = ((((__gen_11_46 ^ meta_0_0_tag[6..3]) ^ meta_0_0_tag[10..7]) ^ meta_0_0_tag[14..11]) ^ meta_0_0_tag[18..15])
    __gen_11_48 = ((((__gen_11_47 ^ meta_0_0_tag[22..19]) ^ meta_0_0_tag[26..23]) ^ meta_0_0_tag[30..27]) ^ meta_0_0_tag[34..31])
    __gen_11_49 = (((__gen_11_48 ^ cat(meta_0_1_tag[1..0], meta_0_0_tag[36..35])) ^ meta_0_1_tag[5..2]) ^ meta_0_1_tag[9..6])
    __gen_11_50 = ((((__gen_11_49 ^ meta_0_1_tag[13..10]) ^ meta_0_1_tag[17..14]) ^ meta_0_1_tag[21..18]) ^ meta_0_1_tag[25..22])
    __gen_11_51 = (((__gen_11_50 ^ meta_0_1_tag[29..26]) ^ meta_0_1_tag[33..30]) ^ cat(meta_0_2_tag[0], meta_0_1_tag[36..34]))
    __gen_11_52 = ((((__gen_11_51 ^ meta_0_2_tag[4..1]) ^ meta_0_2_tag[8..5]) ^ meta_0_2_tag[12..9]) ^ meta_0_2_tag[16..13])
    __gen_11_53 = ((((__gen_11_52 ^ meta_0_2_tag[20..17]) ^ meta_0_2_tag[24..21]) ^ meta_0_2_tag[28..25]) ^ meta_0_2_tag[32..29])
    __gen_11_54 = ((((__gen_11_53 ^ meta_0_2_tag[36..33]) ^ meta_0_3_tag[3..0]) ^ meta_0_3_tag[7..4]) ^ meta_0_3_tag[11..8])
    __gen_11_55 = ((((__gen_11_54 ^ meta_0_3_tag[15..12]) ^ meta_0_3_tag[19..16]) ^ meta_0_3_tag[23..20]) ^ meta_0_3_tag[27..24])
    __gen_11_56 = (((__gen_11_55 ^ meta_0_3_tag[31..28]) ^ meta_0_3_tag[35..32]) ^ cat(meta_1_0_tag[2..0], meta_0_3_tag[36]))
    __gen_11_57 = ((((__gen_11_56 ^ meta_1_0_tag[6..3]) ^ meta_1_0_tag[10..7]) ^ meta_1_0_tag[14..11]) ^ meta_1_0_tag[18..15])
    __gen_11_58 = ((((__gen_11_57 ^ meta_1_0_tag[22..19]) ^ meta_1_0_tag[26..23]) ^ meta_1_0_tag[30..27]) ^ meta_1_0_tag[34..31])
    __gen_11_59 = (((__gen_11_58 ^ cat(meta_1_1_tag[1..0], meta_1_0_tag[36..35])) ^ meta_1_1_tag[5..2]) ^ meta_1_1_tag[9..6])
    __gen_11_60 = ((((__gen_11_59 ^ meta_1_1_tag[13..10]) ^ meta_1_1_tag[17..14]) ^ meta_1_1_tag[21..18]) ^ meta_1_1_tag[25..22])
    __gen_11_61 = (((__gen_11_60 ^ meta_1_1_tag[29..26]) ^ meta_1_1_tag[33..30]) ^ cat(meta_1_2_tag[0], meta_1_1_tag[36..34]))
    __gen_11_62 = ((((__gen_11_61 ^ meta_1_2_tag[4..1]) ^ meta_1_2_tag[8..5]) ^ meta_1_2_tag[12..9]) ^ meta_1_2_tag[16..13])
    __gen_11_63 = ((((__gen_11_62 ^ meta_1_2_tag[20..17]) ^ meta_1_2_tag[24..21]) ^ meta_1_2_tag[28..25]) ^ meta_1_2_tag[32..29])
    __gen_11_64 = ((((__gen_11_63 ^ meta_1_2_tag[36..33]) ^ meta_1_3_tag[3..0]) ^ meta_1_3_tag[7..4]) ^ meta_1_3_tag[11..8])
    __gen_11_65 = ((((__gen_11_64 ^ meta_1_3_tag[15..12]) ^ meta_1_3_tag[19..16]) ^ meta_1_3_tag[23..20]) ^ meta_1_3_tag[27..24])
    __gen_11_66 = (((__gen_11_65 ^ meta_1_3_tag[31..28]) ^ meta_1_3_tag[35..32]) ^ cat(meta_2_0_tag[2..0], meta_1_3_tag[36]))
    __gen_11_67 = ((((__gen_11_66 ^ meta_2_0_tag[6..3]) ^ meta_2_0_tag[10..7]) ^ meta_2_0_tag[14..11]) ^ meta_2_0_tag[18..15])
    __gen_11_68 = ((((__gen_11_67 ^ meta_2_0_tag[22..19]) ^ meta_2_0_tag[26..23]) ^ meta_2_0_tag[30..27]) ^ meta_2_0_tag[34..31])
    __gen_11_69 = (((__gen_11_68 ^ cat(meta_2_1_tag[1..0], meta_2_0_tag[36..35])) ^ meta_2_1_tag[5..2]) ^ meta_2_1_tag[9..6])
    __gen_11_70 = ((((__gen_11_69 ^ meta_2_1_tag[13..10]) ^ meta_2_1_tag[17..14]) ^ meta_2_1_tag[21..18]) ^ meta_2_1_tag[25..22])
    __gen_11_71 = (((__gen_11_70 ^ meta_2_1_tag[29..26]) ^ meta_2_1_tag[33..30]) ^ cat(meta_2_2_tag[0], meta_2_1_tag[36..34]))
    __gen_11_72 = ((((__gen_11_71 ^ meta_2_2_tag[4..1]) ^ meta_2_2_tag[8..5]) ^ meta_2_2_tag[12..9]) ^ meta_2_2_tag[16..13])
    __gen_11_73 = ((((__gen_11_72 ^ meta_2_2_tag[20..17]) ^ meta_2_2_tag[24..21]) ^ meta_2_2_tag[28..25]) ^ meta_2_2_tag[32..29])
    __gen_11_74 = ((((__gen_11_73 ^ meta_2_2_tag[36..33]) ^ meta_2_3_tag[3..0]) ^ meta_2_3_tag[7..4]) ^ meta_2_3_tag[11..8])
    __gen_11_75 = ((((__gen_11_74 ^ meta_2_3_tag[15..12]) ^ meta_2_3_tag[19..16]) ^ meta_2_3_tag[23..20]) ^ meta_2_3_tag[27..24])
    __gen_11_76 = (((__gen_11_75 ^ meta_2_3_tag[31..28]) ^ meta_2_3_tag[35..32]) ^ cat(meta_3_0_tag[2..0], meta_2_3_tag[36]))
    __gen_11_77 = ((((__gen_11_76 ^ meta_3_0_tag[6..3]) ^ meta_3_0_tag[10..7]) ^ meta_3_0_tag[14..11]) ^ meta_3_0_tag[18..15])
    __gen_11_78 = ((((__gen_11_77 ^ meta_3_0_tag[22..19]) ^ meta_3_0_tag[26..23]) ^ meta_3_0_tag[30..27]) ^ meta_3_0_tag[34..31])
    __gen_11_79 = (((__gen_11_78 ^ cat(meta_3_1_tag[1..0], meta_3_0_tag[36..35])) ^ meta_3_1_tag[5..2]) ^ meta_3_1_tag[9..6])
    __gen_11_80 = ((((__gen_11_79 ^ meta_3_1_tag[13..10]) ^ meta_3_1_tag[17..14]) ^ meta_3_1_tag[21..18]) ^ meta_3_1_tag[25..22])
    __gen_11_81 = (((__gen_11_80 ^ meta_3_1_tag[29..26]) ^ meta_3_1_tag[33..30]) ^ cat(meta_3_2_tag[0], meta_3_1_tag[36..34]))
    __gen_11_82 = ((((__gen_11_81 ^ meta_3_2_tag[4..1]) ^ meta_3_2_tag[8..5]) ^ meta_3_2_tag[12..9]) ^ meta_3_2_tag[16..13])
    __gen_11_83 = ((((__gen_11_82 ^ meta_3_2_tag[20..17]) ^ meta_3_2_tag[24..21]) ^ meta_3_2_tag[28..25]) ^ meta_3_2_tag[32..29])
    __gen_11_84 = ((((__gen_11_83 ^ meta_3_2_tag[36..33]) ^ meta_3_3_tag[3..0]) ^ meta_3_3_tag[7..4]) ^ meta_3_3_tag[11..8])
    __gen_11_85 = ((((__gen_11_84 ^ meta_3_3_tag[15..12]) ^ meta_3_3_tag[19..16]) ^ meta_3_3_tag[23..20]) ^ meta_3_3_tag[27..24])
    __gen_11_86 = (((__gen_11_85 ^ meta_3_3_tag[31..28]) ^ meta_3_3_tag[35..32]) ^ cat(meta_4_0_tag[2..0], meta_3_3_tag[36]))
    __gen_11_87 = ((((__gen_11_86 ^ meta_4_0_tag[6..3]) ^ meta_4_0_tag[10..7]) ^ meta_4_0_tag[14..11]) ^ meta_4_0_tag[18..15])
    __gen_11_88 = ((((__gen_11_87 ^ meta_4_0_tag[22..19]) ^ meta_4_0_tag[26..23]) ^ meta_4_0_tag[30..27]) ^ meta_4_0_tag[34..31])
    __gen_11_89 = (((__gen_11_88 ^ cat(meta_4_1_tag[1..0], meta_4_0_tag[36..35])) ^ meta_4_1_tag[5..2]) ^ meta_4_1_tag[9..6])
    __gen_11_90 = ((((__gen_11_89 ^ meta_4_1_tag[13..10]) ^ meta_4_1_tag[17..14]) ^ meta_4_1_tag[21..18]) ^ meta_4_1_tag[25..22])
    __gen_11_91 = (((__gen_11_90 ^ meta_4_1_tag[29..26]) ^ meta_4_1_tag[33..30]) ^ cat(meta_4_2_tag[0], meta_4_1_tag[36..34]))
    __gen_11_92 = ((((__gen_11_91 ^ meta_4_2_tag[4..1]) ^ meta_4_2_tag[8..5]) ^ meta_4_2_tag[12..9]) ^ meta_4_2_tag[16..13])
    __gen_11_93 = ((((__gen_11_92 ^ meta_4_2_tag[20..17]) ^ meta_4_2_tag[24..21]) ^ meta_4_2_tag[28..25]) ^ meta_4_2_tag[32..29])
    __gen_11_94 = ((((__gen_11_93 ^ meta_4_2_tag[36..33]) ^ meta_4_3_tag[3..0]) ^ meta_4_3_tag[7..4]) ^ meta_4_3_tag[11..8])
    __gen_11_95 = ((((__gen_11_94 ^ meta_4_3_tag[15..12]) ^ meta_4_3_tag[19..16]) ^ meta_4_3_tag[23..20]) ^ meta_4_3_tag[27..24])
    __gen_11_96 = (((__gen_11_95 ^ meta_4_3_tag[31..28]) ^ meta_4_3_tag[35..32]) ^ cat(meta_5_0_tag[2..0], meta_4_3_tag[36]))
    __gen_11_97 = ((((__gen_11_96 ^ meta_5_0_tag[6..3]) ^ meta_5_0_tag[10..7]) ^ meta_5_0_tag[14..11]) ^ meta_5_0_tag[18..15])
    __gen_11_98 = ((((__gen_11_97 ^ meta_5_0_tag[22..19]) ^ meta_5_0_tag[26..23]) ^ meta_5_0_tag[30..27]) ^ meta_5_0_tag[34..31])
    __gen_11_99 = (((__gen_11_98 ^ cat(meta_5_1_tag[1..0], meta_5_0_tag[36..35])) ^ meta_5_1_tag[5..2]) ^ meta_5_1_tag[9..6])
    __gen_11_100 = ((((__gen_11_99 ^ meta_5_1_tag[13..10]) ^ meta_5_1_tag[17..14]) ^ meta_5_1_tag[21..18]) ^ meta_5_1_tag[25..22])
    __gen_11_101 = (((__gen_11_100 ^ meta_5_1_tag[29..26]) ^ meta_5_1_tag[33..30]) ^ cat(meta_5_2_tag[0], meta_5_1_tag[36..34]))
    __gen_11_102 = ((((__gen_11_101 ^ meta_5_2_tag[4..1]) ^ meta_5_2_tag[8..5]) ^ meta_5_2_tag[12..9]) ^ meta_5_2_tag[16..13])
    __gen_11_103 = ((((__gen_11_102 ^ meta_5_2_tag[20..17]) ^ meta_5_2_tag[24..21]) ^ meta_5_2_tag[28..25]) ^ meta_5_2_tag[32..29])
    __gen_11_104 = ((((__gen_11_103 ^ meta_5_2_tag[36..33]) ^ meta_5_3_tag[3..0]) ^ meta_5_3_tag[7..4]) ^ meta_5_3_tag[11..8])
    __gen_11_105 = ((((__gen_11_104 ^ meta_5_3_tag[15..12]) ^ meta_5_3_tag[19..16]) ^ meta_5_3_tag[23..20]) ^ meta_5_3_tag[27..24])
    __gen_11_106 = (((__gen_11_105 ^ meta_5_3_tag[31..28]) ^ meta_5_3_tag[35..32]) ^ cat(meta_6_0_tag[2..0], meta_5_3_tag[36]))
    __gen_11_107 = ((((__gen_11_106 ^ meta_6_0_tag[6..3]) ^ meta_6_0_tag[10..7]) ^ meta_6_0_tag[14..11]) ^ meta_6_0_tag[18..15])
    __gen_11_108 = ((((__gen_11_107 ^ meta_6_0_tag[22..19]) ^ meta_6_0_tag[26..23]) ^ meta_6_0_tag[30..27]) ^ meta_6_0_tag[34..31])
    __gen_11_109 = (((__gen_11_108 ^ cat(meta_6_1_tag[1..0], meta_6_0_tag[36..35])) ^ meta_6_1_tag[5..2]) ^ meta_6_1_tag[9..6])
    __gen_11_110 = ((((__gen_11_109 ^ meta_6_1_tag[13..10]) ^ meta_6_1_tag[17..14]) ^ meta_6_1_tag[21..18]) ^ meta_6_1_tag[25..22])
    __gen_11_111 = (((__gen_11_110 ^ meta_6_1_tag[29..26]) ^ meta_6_1_tag[33..30]) ^ cat(meta_6_2_tag[0], meta_6_1_tag[36..34]))
    __gen_11_112 = ((((__gen_11_111 ^ meta_6_2_tag[4..1]) ^ meta_6_2_tag[8..5]) ^ meta_6_2_tag[12..9]) ^ meta_6_2_tag[16..13])
    __gen_11_113 = ((((__gen_11_112 ^ meta_6_2_tag[20..17]) ^ meta_6_2_tag[24..21]) ^ meta_6_2_tag[28..25]) ^ meta_6_2_tag[32..29])
    __gen_11_114 = ((((__gen_11_113 ^ meta_6_2_tag[36..33]) ^ meta_6_3_tag[3..0]) ^ meta_6_3_tag[7..4]) ^ meta_6_3_tag[11..8])
    __gen_11_115 = ((((__gen_11_114 ^ meta_6_3_tag[15..12]) ^ meta_6_3_tag[19..16]) ^ meta_6_3_tag[23..20]) ^ meta_6_3_tag[27..24])
    __gen_11_116 = (((__gen_11_115 ^ meta_6_3_tag[31..28]) ^ meta_6_3_tag[35..32]) ^ cat(meta_7_0_tag[2..0], meta_6_3_tag[36]))
    __gen_11_117 = ((((__gen_11_116 ^ meta_7_0_tag[6..3]) ^ meta_7_0_tag[10..7]) ^ meta_7_0_tag[14..11]) ^ meta_7_0_tag[18..15])
    __gen_11_118 = ((((__gen_11_117 ^ meta_7_0_tag[22..19]) ^ meta_7_0_tag[26..23]) ^ meta_7_0_tag[30..27]) ^ meta_7_0_tag[34..31])
    __gen_11_119 = (((__gen_11_118 ^ cat(meta_7_1_tag[1..0], meta_7_0_tag[36..35])) ^ meta_7_1_tag[5..2]) ^ meta_7_1_tag[9..6])
    __gen_11_120 = ((((__gen_11_119 ^ meta_7_1_tag[13..10]) ^ meta_7_1_tag[17..14]) ^ meta_7_1_tag[21..18]) ^ meta_7_1_tag[25..22])
    __gen_11_121 = (((__gen_11_120 ^ meta_7_1_tag[29..26]) ^ meta_7_1_tag[33..30]) ^ cat(meta_7_2_tag[0], meta_7_1_tag[36..34]))
    __gen_11_122 = ((((__gen_11_121 ^ meta_7_2_tag[4..1]) ^ meta_7_2_tag[8..5]) ^ meta_7_2_tag[12..9]) ^ meta_7_2_tag[16..13])
    __gen_11_123 = ((((__gen_11_122 ^ meta_7_2_tag[20..17]) ^ meta_7_2_tag[24..21]) ^ meta_7_2_tag[28..25]) ^ meta_7_2_tag[32..29])
    __gen_11_124 = ((((__gen_11_123 ^ meta_7_2_tag[36..33]) ^ meta_7_3_tag[3..0]) ^ meta_7_3_tag[7..4]) ^ meta_7_3_tag[11..8])
    _GEN_11 <= (__gen_11_124 ^ meta_7_3_tag[15..12])
    __gen_12_125 = ((((meta_7_3_tag[19..16] ^ meta_7_3_tag[23..20]) ^ meta_7_3_tag[27..24]) ^ meta_7_3_tag[31..28]) ^ meta_7_3_tag[35..32])
    __gen_12_126 = (((__gen_12_125 ^ cat(meta_8_0_tag[2..0], meta_7_3_tag[36])) ^ meta_8_0_tag[6..3]) ^ meta_8_0_tag[10..7])
    __gen_12_127 = ((((__gen_12_126 ^ meta_8_0_tag[14..11]) ^ meta_8_0_tag[18..15]) ^ meta_8_0_tag[22..19]) ^ meta_8_0_tag[26..23])
    __gen_12_128 = (((__gen_12_127 ^ meta_8_0_tag[30..27]) ^ meta_8_0_tag[34..31]) ^ cat(meta_8_1_tag[1..0], meta_8_0_tag[36..35]))
    __gen_12_129 = ((((__gen_12_128 ^ meta_8_1_tag[5..2]) ^ meta_8_1_tag[9..6]) ^ meta_8_1_tag[13..10]) ^ meta_8_1_tag[17..14])
    __gen_12_130 = ((((__gen_12_129 ^ meta_8_1_tag[21..18]) ^ meta_8_1_tag[25..22]) ^ meta_8_1_tag[29..26]) ^ meta_8_1_tag[33..30])
    __gen_12_131 = (((__gen_12_130 ^ cat(meta_8_2_tag[0], meta_8_1_tag[36..34])) ^ meta_8_2_tag[4..1]) ^ meta_8_2_tag[8..5])
    __gen_12_132 = ((((__gen_12_131 ^ meta_8_2_tag[12..9]) ^ meta_8_2_tag[16..13]) ^ meta_8_2_tag[20..17]) ^ meta_8_2_tag[24..21])
    __gen_12_133 = ((((__gen_12_132 ^ meta_8_2_tag[28..25]) ^ meta_8_2_tag[32..29]) ^ meta_8_2_tag[36..33]) ^ meta_8_3_tag[3..0])
    __gen_12_134 = ((((__gen_12_133 ^ meta_8_3_tag[7..4]) ^ meta_8_3_tag[11..8]) ^ meta_8_3_tag[15..12]) ^ meta_8_3_tag[19..16])
    __gen_12_135 = ((((__gen_12_134 ^ meta_8_3_tag[23..20]) ^ meta_8_3_tag[27..24]) ^ meta_8_3_tag[31..28]) ^ meta_8_3_tag[35..32])
    __gen_12_136 = (((__gen_12_135 ^ cat(meta_9_0_tag[2..0], meta_8_3_tag[36])) ^ meta_9_0_tag[6..3]) ^ meta_9_0_tag[10..7])
    __gen_12_137 = ((((__gen_12_136 ^ meta_9_0_tag[14..11]) ^ meta_9_0_tag[18..15]) ^ meta_9_0_tag[22..19]) ^ meta_9_0_tag[26..23])
    __gen_12_138 = (((__gen_12_137 ^ meta_9_0_tag[30..27]) ^ meta_9_0_tag[34..31]) ^ cat(meta_9_1_tag[1..0], meta_9_0_tag[36..35]))
    __gen_12_139 = ((((__gen_12_138 ^ meta_9_1_tag[5..2]) ^ meta_9_1_tag[9..6]) ^ meta_9_1_tag[13..10]) ^ meta_9_1_tag[17..14])
    __gen_12_140 = ((((__gen_12_139 ^ meta_9_1_tag[21..18]) ^ meta_9_1_tag[25..22]) ^ meta_9_1_tag[29..26]) ^ meta_9_1_tag[33..30])
    __gen_12_141 = (((__gen_12_140 ^ cat(meta_9_2_tag[0], meta_9_1_tag[36..34])) ^ meta_9_2_tag[4..1]) ^ meta_9_2_tag[8..5])
    __gen_12_142 = ((((__gen_12_141 ^ meta_9_2_tag[12..9]) ^ meta_9_2_tag[16..13]) ^ meta_9_2_tag[20..17]) ^ meta_9_2_tag[24..21])
    __gen_12_143 = ((((__gen_12_142 ^ meta_9_2_tag[28..25]) ^ meta_9_2_tag[32..29]) ^ meta_9_2_tag[36..33]) ^ meta_9_3_tag[3..0])
    __gen_12_144 = ((((__gen_12_143 ^ meta_9_3_tag[7..4]) ^ meta_9_3_tag[11..8]) ^ meta_9_3_tag[15..12]) ^ meta_9_3_tag[19..16])
    __gen_12_145 = ((((__gen_12_144 ^ meta_9_3_tag[23..20]) ^ meta_9_3_tag[27..24]) ^ meta_9_3_tag[31..28]) ^ meta_9_3_tag[35..32])
    __gen_12_146 = (((__gen_12_145 ^ cat(meta_10_0_tag[2..0], meta_9_3_tag[36])) ^ meta_10_0_tag[6..3]) ^ meta_10_0_tag[10..7])
    __gen_12_147 = ((((__gen_12_146 ^ meta_10_0_tag[14..11]) ^ meta_10_0_tag[18..15]) ^ meta_10_0_tag[22..19]) ^ meta_10_0_tag[26..23])
    __gen_12_148 = (((__gen_12_147 ^ meta_10_0_tag[30..27]) ^ meta_10_0_tag[34..31]) ^ cat(meta_10_1_tag[1..0], meta_10_0_tag[36..35]))
    __gen_12_149 = ((((__gen_12_148 ^ meta_10_1_tag[5..2]) ^ meta_10_1_tag[9..6]) ^ meta_10_1_tag[13..10]) ^ meta_10_1_tag[17..14])
    __gen_12_150 = ((((__gen_12_149 ^ meta_10_1_tag[21..18]) ^ meta_10_1_tag[25..22]) ^ meta_10_1_tag[29..26]) ^ meta_10_1_tag[33..30])
    __gen_12_151 = (((__gen_12_150 ^ cat(meta_10_2_tag[0], meta_10_1_tag[36..34])) ^ meta_10_2_tag[4..1]) ^ meta_10_2_tag[8..5])
    __gen_12_152 = ((((__gen_12_151 ^ meta_10_2_tag[12..9]) ^ meta_10_2_tag[16..13]) ^ meta_10_2_tag[20..17]) ^ meta_10_2_tag[24..21])
    __gen_12_153 = ((((__gen_12_152 ^ meta_10_2_tag[28..25]) ^ meta_10_2_tag[32..29]) ^ meta_10_2_tag[36..33]) ^ meta_10_3_tag[3..0])
    __gen_12_154 = ((((__gen_12_153 ^ meta_10_3_tag[7..4]) ^ meta_10_3_tag[11..8]) ^ meta_10_3_tag[15..12]) ^ meta_10_3_tag[19..16])
    __gen_12_155 = ((((__gen_12_154 ^ meta_10_3_tag[23..20]) ^ meta_10_3_tag[27..24]) ^ meta_10_3_tag[31..28]) ^ meta_10_3_tag[35..32])
    __gen_12_156 = (((__gen_12_155 ^ cat(meta_11_0_tag[2..0], meta_10_3_tag[36])) ^ meta_11_0_tag[6..3]) ^ meta_11_0_tag[10..7])
    __gen_12_157 = ((((__gen_12_156 ^ meta_11_0_tag[14..11]) ^ meta_11_0_tag[18..15]) ^ meta_11_0_tag[22..19]) ^ meta_11_0_tag[26..23])
    __gen_12_158 = (((__gen_12_157 ^ meta_11_0_tag[30..27]) ^ meta_11_0_tag[34..31]) ^ cat(meta_11_1_tag[1..0], meta_11_0_tag[36..35]))
    __gen_12_159 = ((((__gen_12_158 ^ meta_11_1_tag[5..2]) ^ meta_11_1_tag[9..6]) ^ meta_11_1_tag[13..10]) ^ meta_11_1_tag[17..14])
    __gen_12_160 = ((((__gen_12_159 ^ meta_11_1_tag[21..18]) ^ meta_11_1_tag[25..22]) ^ meta_11_1_tag[29..26]) ^ meta_11_1_tag[33..30])
    __gen_12_161 = (((__gen_12_160 ^ cat(meta_11_2_tag[0], meta_11_1_tag[36..34])) ^ meta_11_2_tag[4..1]) ^ meta_11_2_tag[8..5])
    __gen_12_162 = ((((__gen_12_161 ^ meta_11_2_tag[12..9]) ^ meta_11_2_tag[16..13]) ^ meta_11_2_tag[20..17]) ^ meta_11_2_tag[24..21])
    __gen_12_163 = ((((__gen_12_162 ^ meta_11_2_tag[28..25]) ^ meta_11_2_tag[32..29]) ^ meta_11_2_tag[36..33]) ^ meta_11_3_tag[3..0])
    __gen_12_164 = ((((__gen_12_163 ^ meta_11_3_tag[7..4]) ^ meta_11_3_tag[11..8]) ^ meta_11_3_tag[15..12]) ^ meta_11_3_tag[19..16])
    __gen_12_165 = ((((__gen_12_164 ^ meta_11_3_tag[23..20]) ^ meta_11_3_tag[27..24]) ^ meta_11_3_tag[31..28]) ^ meta_11_3_tag[35..32])
    __gen_12_166 = (((__gen_12_165 ^ cat(meta_12_0_tag[2..0], meta_11_3_tag[36])) ^ meta_12_0_tag[6..3]) ^ meta_12_0_tag[10..7])
    __gen_12_167 = ((((__gen_12_166 ^ meta_12_0_tag[14..11]) ^ meta_12_0_tag[18..15]) ^ meta_12_0_tag[22..19]) ^ meta_12_0_tag[26..23])
    __gen_12_168 = (((__gen_12_167 ^ meta_12_0_tag[30..27]) ^ meta_12_0_tag[34..31]) ^ cat(meta_12_1_tag[1..0], meta_12_0_tag[36..35]))
    __gen_12_169 = ((((__gen_12_168 ^ meta_12_1_tag[5..2]) ^ meta_12_1_tag[9..6]) ^ meta_12_1_tag[13..10]) ^ meta_12_1_tag[17..14])
    __gen_12_170 = ((((__gen_12_169 ^ meta_12_1_tag[21..18]) ^ meta_12_1_tag[25..22]) ^ meta_12_1_tag[29..26]) ^ meta_12_1_tag[33..30])
    __gen_12_171 = (((__gen_12_170 ^ cat(meta_12_2_tag[0], meta_12_1_tag[36..34])) ^ meta_12_2_tag[4..1]) ^ meta_12_2_tag[8..5])
    __gen_12_172 = ((((__gen_12_171 ^ meta_12_2_tag[12..9]) ^ meta_12_2_tag[16..13]) ^ meta_12_2_tag[20..17]) ^ meta_12_2_tag[24..21])
    __gen_12_173 = ((((__gen_12_172 ^ meta_12_2_tag[28..25]) ^ meta_12_2_tag[32..29]) ^ meta_12_2_tag[36..33]) ^ meta_12_3_tag[3..0])
    __gen_12_174 = ((((__gen_12_173 ^ meta_12_3_tag[7..4]) ^ meta_12_3_tag[11..8]) ^ meta_12_3_tag[15..12]) ^ meta_12_3_tag[19..16])
    __gen_12_175 = ((((__gen_12_174 ^ meta_12_3_tag[23..20]) ^ meta_12_3_tag[27..24]) ^ meta_12_3_tag[31..28]) ^ meta_12_3_tag[35..32])
    __gen_12_176 = (((__gen_12_175 ^ cat(meta_13_0_tag[2..0], meta_12_3_tag[36])) ^ meta_13_0_tag[6..3]) ^ meta_13_0_tag[10..7])
    __gen_12_177 = ((((__gen_12_176 ^ meta_13_0_tag[14..11]) ^ meta_13_0_tag[18..15]) ^ meta_13_0_tag[22..19]) ^ meta_13_0_tag[26..23])
    __gen_12_178 = (((__gen_12_177 ^ meta_13_0_tag[30..27]) ^ meta_13_0_tag[34..31]) ^ cat(meta_13_1_tag[1..0], meta_13_0_tag[36..35]))
    __gen_12_179 = ((((__gen_12_178 ^ meta_13_1_tag[5..2]) ^ meta_13_1_tag[9..6]) ^ meta_13_1_tag[13..10]) ^ meta_13_1_tag[17..14])
    __gen_12_180 = ((((__gen_12_179 ^ meta_13_1_tag[21..18]) ^ meta_13_1_tag[25..22]) ^ meta_13_1_tag[29..26]) ^ meta_13_1_tag[33..30])
    __gen_12_181 = (((__gen_12_180 ^ cat(meta_13_2_tag[0], meta_13_1_tag[36..34])) ^ meta_13_2_tag[4..1]) ^ meta_13_2_tag[8..5])
    __gen_12_182 = ((((__gen_12_181 ^ meta_13_2_tag[12..9]) ^ meta_13_2_tag[16..13]) ^ meta_13_2_tag[20..17]) ^ meta_13_2_tag[24..21])
    __gen_12_183 = ((((__gen_12_182 ^ meta_13_2_tag[28..25]) ^ meta_13_2_tag[32..29]) ^ meta_13_2_tag[36..33]) ^ meta_13_3_tag[3..0])
    __gen_12_184 = ((((__gen_12_183 ^ meta_13_3_tag[7..4]) ^ meta_13_3_tag[11..8]) ^ meta_13_3_tag[15..12]) ^ meta_13_3_tag[19..16])
    __gen_12_185 = ((((__gen_12_184 ^ meta_13_3_tag[23..20]) ^ meta_13_3_tag[27..24]) ^ meta_13_3_tag[31..28]) ^ meta_13_3_tag[35..32])
    __gen_12_186 = (((__gen_12_185 ^ cat(meta_14_0_tag[2..0], meta_13_3_tag[36])) ^ meta_14_0_tag[6..3]) ^ meta_14_0_tag[10..7])
    __gen_12_187 = ((((__gen_12_186 ^ meta_14_0_tag[14..11]) ^ meta_14_0_tag[18..15]) ^ meta_14_0_tag[22..19]) ^ meta_14_0_tag[26..23])
    __gen_12_188 = (((__gen_12_187 ^ meta_14_0_tag[30..27]) ^ meta_14_0_tag[34..31]) ^ cat(meta_14_1_tag[1..0], meta_14_0_tag[36..35]))
    __gen_12_189 = ((((__gen_12_188 ^ meta_14_1_tag[5..2]) ^ meta_14_1_tag[9..6]) ^ meta_14_1_tag[13..10]) ^ meta_14_1_tag[17..14])
    __gen_12_190 = ((((__gen_12_189 ^ meta_14_1_tag[21..18]) ^ meta_14_1_tag[25..22]) ^ meta_14_1_tag[29..26]) ^ meta_14_1_tag[33..30])
    __gen_12_191 = (((__gen_12_190 ^ cat(meta_14_2_tag[0], meta_14_1_tag[36..34])) ^ meta_14_2_tag[4..1]) ^ meta_14_2_tag[8..5])
    __gen_12_192 = ((((__gen_12_191 ^ meta_14_2_tag[12..9]) ^ meta_14_2_tag[16..13]) ^ meta_14_2_tag[20..17]) ^ meta_14_2_tag[24..21])
    __gen_12_193 = ((((__gen_12_192 ^ meta_14_2_tag[28..25]) ^ meta_14_2_tag[32..29]) ^ meta_14_2_tag[36..33]) ^ meta_14_3_tag[3..0])
    __gen_12_194 = ((((__gen_12_193 ^ meta_14_3_tag[7..4]) ^ meta_14_3_tag[11..8]) ^ meta_14_3_tag[15..12]) ^ meta_14_3_tag[19..16])
    __gen_12_195 = ((((__gen_12_194 ^ meta_14_3_tag[23..20]) ^ meta_14_3_tag[27..24]) ^ meta_14_3_tag[31..28]) ^ meta_14_3_tag[35..32])
    __gen_12_196 = (((__gen_12_195 ^ cat(meta_15_0_tag[2..0], meta_14_3_tag[36])) ^ meta_15_0_tag[6..3]) ^ meta_15_0_tag[10..7])
    __gen_12_197 = ((((__gen_12_196 ^ meta_15_0_tag[14..11]) ^ meta_15_0_tag[18..15]) ^ meta_15_0_tag[22..19]) ^ meta_15_0_tag[26..23])
    __gen_12_198 = (((__gen_12_197 ^ meta_15_0_tag[30..27]) ^ meta_15_0_tag[34..31]) ^ cat(meta_15_1_tag[1..0], meta_15_0_tag[36..35]))
    __gen_12_199 = ((((__gen_12_198 ^ meta_15_1_tag[5..2]) ^ meta_15_1_tag[9..6]) ^ meta_15_1_tag[13..10]) ^ meta_15_1_tag[17..14])
    __gen_12_200 = ((((__gen_12_199 ^ meta_15_1_tag[21..18]) ^ meta_15_1_tag[25..22]) ^ meta_15_1_tag[29..26]) ^ meta_15_1_tag[33..30])
    __gen_12_201 = (((__gen_12_200 ^ cat(meta_15_2_tag[0], meta_15_1_tag[36..34])) ^ meta_15_2_tag[4..1]) ^ meta_15_2_tag[8..5])
    __gen_12_202 = ((((__gen_12_201 ^ meta_15_2_tag[12..9]) ^ meta_15_2_tag[16..13]) ^ meta_15_2_tag[20..17]) ^ meta_15_2_tag[24..21])
    __gen_12_203 = ((((__gen_12_202 ^ meta_15_2_tag[28..25]) ^ meta_15_2_tag[32..29]) ^ meta_15_2_tag[36..33]) ^ meta_15_3_tag[3..0])
    __gen_12_204 = ((((__gen_12_203 ^ meta_15_3_tag[7..4]) ^ meta_15_3_tag[11..8]) ^ meta_15_3_tag[15..12]) ^ meta_15_3_tag[19..16])
    _GEN_12 <= ((((__gen_12_204 ^ meta_15_3_tag[23..20]) ^ meta_15_3_tag[27..24]) ^ meta_15_3_tag[31..28]) ^ meta_15_3_tag[35..32])
    _alloc_way_T_599 <= (_GEN_11 ^ _GEN_12)
    __s1_meta_write_way_t_9_205 = cat(
      s1_hit_ohs_0_14, s1_hit_ohs_0_13, s1_hit_ohs_0_12, s1_hit_ohs_0_11, s1_hit_ohs_0_10,
      s1_hit_ohs_0_9, s1_hit_ohs_0_8, s1_hit_ohs_0_7, s1_hit_ohs_0_6, s1_hit_ohs_0_5, s1_hit_ohs_0_4,
      s1_hit_ohs_0_3, s1_hit_ohs_0_2, s1_hit_ohs_0_1, s1_hit_ohs_0_0
    )
    __s1_meta_write_way_t_9_206 = cat(
      s1_hit_ohs_1_14, s1_hit_ohs_1_13, s1_hit_ohs_1_12, s1_hit_ohs_1_11, s1_hit_ohs_1_10,
      s1_hit_ohs_1_9, s1_hit_ohs_1_8, s1_hit_ohs_1_7, s1_hit_ohs_1_6, s1_hit_ohs_1_5, s1_hit_ohs_1_4,
      s1_hit_ohs_1_3, s1_hit_ohs_1_2, s1_hit_ohs_1_1, s1_hit_ohs_1_0
    )
    __s1_meta_write_way_t_9_207 = cat(
      s1_hit_ohs_2_14, s1_hit_ohs_2_13, s1_hit_ohs_2_12, s1_hit_ohs_2_11, s1_hit_ohs_2_10,
      s1_hit_ohs_2_9, s1_hit_ohs_2_8, s1_hit_ohs_2_7, s1_hit_ohs_2_6, s1_hit_ohs_2_5, s1_hit_ohs_2_4,
      s1_hit_ohs_2_3, s1_hit_ohs_2_2, s1_hit_ohs_2_1, s1_hit_ohs_2_0
    )
    __s1_meta_write_way_t_9_208 = cat(
      s1_hit_ohs_3_14, s1_hit_ohs_3_13, s1_hit_ohs_3_12, s1_hit_ohs_3_11, s1_hit_ohs_3_10,
      s1_hit_ohs_3_9, s1_hit_ohs_3_8, s1_hit_ohs_3_7, s1_hit_ohs_3_6, s1_hit_ohs_3_5, s1_hit_ohs_3_4,
      s1_hit_ohs_3_3, s1_hit_ohs_3_2, s1_hit_ohs_3_1, s1_hit_ohs_3_0
    )
    _s1_meta_write_way_T_9 <= (((__s1_meta_write_way_t_9_205 | __s1_meta_write_way_t_9_206) | __s1_meta_write_way_t_9_207) | __s1_meta_write_way_t_9_208)
    __new_offset_value_t_5_209 = (s1_update_bits_pc[12..0] + cat(lit(0, width: 10), s1_update_bits_cfi_idx_bits, lit(0, width: 1))).resize(13)
    _new_offset_value_T_5 <= (s1_update_bits_target[12..0] - __new_offset_value_t_5_209)
    __gen_13_210 = cat(
      (s1_update_bits_is_mispredict_update | s1_update_bits_is_repair_update),
      s1_update_bits_btb_mispredicts
    )
    _GEN_13 <= (__gen_13_210 == lit(0, width: 5))
    _GEN_14 <= (((s1_update_valid & s1_update_bits_cfi_taken) & s1_update_bits_cfi_idx_valid) & _GEN_13)
    _GEN_15 <= (s1_update_bits_meta[3..0] == lit(0, width: 4))
    _GEN_16 <= (s1_update_bits_cfi_idx_bits == lit(1, width: 2))
    _GEN_17 <= (s1_update_bits_cfi_idx_bits == lit(2, width: 2))
    _GEN_18 <= (s1_update_bits_meta[3..0] == lit(1, width: 4))
    _GEN_19 <= (s1_update_bits_meta[3..0] == lit(2, width: 4))
    _GEN_20 <= (s1_update_bits_meta[3..0] == lit(3, width: 4))
    _GEN_21 <= (s1_update_bits_meta[3..0] == lit(4, width: 4))
    _GEN_22 <= (s1_update_bits_meta[3..0] == lit(5, width: 4))
    _GEN_23 <= (s1_update_bits_meta[3..0] == lit(6, width: 4))
    _GEN_24 <= (s1_update_bits_meta[3..0] == lit(7, width: 4))
    _GEN_25 <= (s1_update_bits_meta[3..0] == lit(8, width: 4))
    _GEN_26 <= (s1_update_bits_meta[3..0] == lit(9, width: 4))
    _GEN_27 <= (s1_update_bits_meta[3..0] == lit(10, width: 4))
    _GEN_28 <= (s1_update_bits_meta[3..0] == lit(11, width: 4))
    _GEN_29 <= (s1_update_bits_meta[3..0] == lit(12, width: 4))
    _GEN_30 <= (s1_update_bits_meta[3..0] == lit(13, width: 4))
    _GEN_31 <= (s1_update_bits_meta[3..0] == lit(14, width: 4))
    _GEN_32 <= (s1_update_valid & _GEN_13)
    __gen_33_211 = (((~reduce_or(s1_update_bits_cfi_idx_bits)) & s1_update_bits_cfi_taken) & s1_update_bits_cfi_idx_valid)
    _GEN_33 <= (_GEN_32 & (s1_update_bits_br_mask[0] | __gen_33_211))
    _GEN_34 <= (_GEN_1 >> (s1_update_bits_meta[3..0].resize(6) * lit(2, width: 6)).resize(6))[1..0]
    __meta_0_ctr_t_12_212 = mux(((_GEN_34 == lit(0, width: 2)) & (~was_taken)), lit(0, width: 2), mux(was_taken, (_GEN_34 + lit(1, width: 2)).resize(2), (_GEN_34 - lit(1, width: 2))))
    _meta_0_ctr_T_12 <= mux(s1_update_bits_meta[4], mux((reduce_and(_GEN_34) & was_taken), lit(3, width: 2), __meta_0_ctr_t_12_212), was_taken.replicate(2))
    __gen_35_213 = (s1_update_bits_br_mask[1] | ((_was_taken_T_3 & s1_update_bits_cfi_taken) & s1_update_bits_cfi_idx_valid))
    _GEN_35 <= (_GEN_32 & __gen_35_213)
    _GEN_36 <= (_GEN_4 >> (s1_update_bits_meta[3..0].resize(6) * lit(2, width: 6)).resize(6))[1..0]
    __meta_1_ctr_t_12_214 = mux(((_GEN_36 == lit(0, width: 2)) & (~was_taken_1)), lit(0, width: 2), mux(was_taken_1, (_GEN_36 + lit(1, width: 2)).resize(2), (_GEN_36 - lit(1, width: 2))))
    _meta_1_ctr_T_12 <= mux(s1_update_bits_meta[5], mux((reduce_and(_GEN_36) & was_taken_1), lit(3, width: 2), __meta_1_ctr_t_12_214), was_taken_1.replicate(2))
    __gen_37_215 = (s1_update_bits_br_mask[2] | ((_was_taken_T_6 & s1_update_bits_cfi_taken) & s1_update_bits_cfi_idx_valid))
    _GEN_37 <= (_GEN_32 & __gen_37_215)
    _GEN_38 <= (_GEN_7 >> (s1_update_bits_meta[3..0].resize(6) * lit(2, width: 6)).resize(6))[1..0]
    __meta_2_ctr_t_12_216 = mux(((_GEN_38 == lit(0, width: 2)) & (~was_taken_2)), lit(0, width: 2), mux(was_taken_2, (_GEN_38 + lit(1, width: 2)).resize(2), (_GEN_38 - lit(1, width: 2))))
    _meta_2_ctr_T_12 <= mux(s1_update_bits_meta[6], mux((reduce_and(_GEN_38) & was_taken_2), lit(3, width: 2), __meta_2_ctr_t_12_216), was_taken_2.replicate(2))
    __gen_39_217 = ((reduce_and(s1_update_bits_cfi_idx_bits) & s1_update_bits_cfi_taken) & s1_update_bits_cfi_idx_valid)
    _GEN_39 <= (_GEN_32 & (s1_update_bits_br_mask[3] | __gen_39_217))
    _GEN_40 <= (_GEN_10 >> (s1_update_bits_meta[3..0].resize(6) * lit(2, width: 6)).resize(6))[1..0]
    __meta_3_ctr_t_12_218 = mux(((_GEN_40 == lit(0, width: 2)) & (~was_taken_3)), lit(0, width: 2), mux(was_taken_3, (_GEN_40 + lit(1, width: 2)).resize(2), (_GEN_40 - lit(1, width: 2))))
    _meta_3_ctr_T_12 <= mux(s1_update_bits_meta[7], mux((reduce_and(_GEN_40) & was_taken_3), lit(3, width: 2), __meta_3_ctr_t_12_218), was_taken_3.replicate(2))
    io_resp_f1_0_taken <= ((~(_GEN_0 >> s1_hit_ways_0)[0]) | (_GEN_1 >> (s1_hit_ways_0.resize(6) * lit(2, width: 6)).resize(6))[1])
    io_resp_f1_0_is_br <= s1_is_br_0
    io_resp_f1_0_is_jal <= s1_is_jal_0
    io_resp_f1_0_predicted_pc_valid <= s1_resp_0_valid
    io_resp_f1_0_predicted_pc_bits <= _s1_resp_0_bits_T_4
    io_resp_f1_1_taken <= ((~(_GEN_3 >> s1_hit_ways_1)[0]) | (_GEN_4 >> (s1_hit_ways_1.resize(6) * lit(2, width: 6)).resize(6))[1])
    io_resp_f1_1_is_br <= s1_is_br_1
    io_resp_f1_1_is_jal <= s1_is_jal_1
    io_resp_f1_1_predicted_pc_valid <= s1_resp_1_valid
    io_resp_f1_1_predicted_pc_bits <= _s1_resp_1_bits_T_4
    io_resp_f1_2_taken <= ((~(_GEN_6 >> s1_hit_ways_2)[0]) | (_GEN_7 >> (s1_hit_ways_2.resize(6) * lit(2, width: 6)).resize(6))[1])
    io_resp_f1_2_is_br <= s1_is_br_2
    io_resp_f1_2_is_jal <= s1_is_jal_2
    io_resp_f1_2_predicted_pc_valid <= s1_resp_2_valid
    io_resp_f1_2_predicted_pc_bits <= _s1_resp_2_bits_T_4
    io_resp_f1_3_taken <= ((~(_GEN_9 >> s1_hit_ways_3)[0]) | (_GEN_10 >> (s1_hit_ways_3.resize(6) * lit(2, width: 6)).resize(6))[1])
    io_resp_f1_3_is_br <= s1_is_br_3
    io_resp_f1_3_is_jal <= s1_is_jal_3
    io_resp_f1_3_predicted_pc_valid <= s1_resp_3_valid
    io_resp_f1_3_predicted_pc_bits <= _s1_resp_3_bits_T_4
    io_resp_f2_0_is_br <= io_resp_f2_0_REG_is_br
    io_resp_f2_0_is_jal <= io_resp_f2_0_REG_is_jal
    io_resp_f2_0_predicted_pc_valid <= io_resp_f2_0_REG_predicted_pc_valid
    io_resp_f2_0_predicted_pc_bits <= io_resp_f2_0_REG_predicted_pc_bits
    io_resp_f2_1_is_br <= io_resp_f2_1_REG_is_br
    io_resp_f2_1_is_jal <= io_resp_f2_1_REG_is_jal
    io_resp_f2_1_predicted_pc_valid <= io_resp_f2_1_REG_predicted_pc_valid
    io_resp_f2_1_predicted_pc_bits <= io_resp_f2_1_REG_predicted_pc_bits
    io_resp_f2_2_is_br <= io_resp_f2_2_REG_is_br
    io_resp_f2_2_is_jal <= io_resp_f2_2_REG_is_jal
    io_resp_f2_2_predicted_pc_valid <= io_resp_f2_2_REG_predicted_pc_valid
    io_resp_f2_2_predicted_pc_bits <= io_resp_f2_2_REG_predicted_pc_bits
    io_resp_f2_3_is_br <= io_resp_f2_3_REG_is_br
    io_resp_f2_3_is_jal <= io_resp_f2_3_REG_is_jal
    io_resp_f2_3_predicted_pc_valid <= io_resp_f2_3_REG_predicted_pc_valid
    io_resp_f2_3_predicted_pc_bits <= io_resp_f2_3_REG_predicted_pc_bits
    io_resp_f3_0_is_br <= io_resp_f3_0_REG_is_br
    io_resp_f3_0_is_jal <= io_resp_f3_0_REG_is_jal
    io_resp_f3_0_predicted_pc_valid <= io_resp_f3_0_REG_predicted_pc_valid
    io_resp_f3_0_predicted_pc_bits <= io_resp_f3_0_REG_predicted_pc_bits
    io_resp_f3_1_is_br <= io_resp_f3_1_REG_is_br
    io_resp_f3_1_is_jal <= io_resp_f3_1_REG_is_jal
    io_resp_f3_1_predicted_pc_valid <= io_resp_f3_1_REG_predicted_pc_valid
    io_resp_f3_1_predicted_pc_bits <= io_resp_f3_1_REG_predicted_pc_bits
    io_resp_f3_2_is_br <= io_resp_f3_2_REG_is_br
    io_resp_f3_2_is_jal <= io_resp_f3_2_REG_is_jal
    io_resp_f3_2_predicted_pc_valid <= io_resp_f3_2_REG_predicted_pc_valid
    io_resp_f3_2_predicted_pc_bits <= io_resp_f3_2_REG_predicted_pc_bits
    io_resp_f3_3_is_br <= io_resp_f3_3_REG_is_br
    io_resp_f3_3_is_jal <= io_resp_f3_3_REG_is_jal
    io_resp_f3_3_predicted_pc_valid <= io_resp_f3_3_REG_predicted_pc_valid
    io_resp_f3_3_predicted_pc_bits <= io_resp_f3_3_REG_predicted_pc_bits
    io_f3_meta <= cat(lit(0, width: 112), io_f3_meta_REG_1)
  end
end
