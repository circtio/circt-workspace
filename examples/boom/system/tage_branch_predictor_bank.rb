# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/TageBranchPredictorBank.sv:46 (fixed configuration)
class TageBranchPredictorBank < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "TageBranchPredictorBank"
  end

  input :clock
  input :reset
  input :io_f0_valid
  input :io_f0_pc, width: 40
  input :io_f1_ghist, width: 64
  input :io_resp_in_0_f1_0_taken
  input :io_resp_in_0_f1_0_is_br
  input :io_resp_in_0_f1_0_is_jal
  input :io_resp_in_0_f1_0_predicted_pc_valid
  input :io_resp_in_0_f1_0_predicted_pc_bits, width: 40
  input :io_resp_in_0_f1_1_taken
  input :io_resp_in_0_f1_1_is_br
  input :io_resp_in_0_f1_1_is_jal
  input :io_resp_in_0_f1_1_predicted_pc_valid
  input :io_resp_in_0_f1_1_predicted_pc_bits, width: 40
  input :io_resp_in_0_f1_2_taken
  input :io_resp_in_0_f1_2_is_br
  input :io_resp_in_0_f1_2_is_jal
  input :io_resp_in_0_f1_2_predicted_pc_valid
  input :io_resp_in_0_f1_2_predicted_pc_bits, width: 40
  input :io_resp_in_0_f1_3_taken
  input :io_resp_in_0_f1_3_is_br
  input :io_resp_in_0_f1_3_is_jal
  input :io_resp_in_0_f1_3_predicted_pc_valid
  input :io_resp_in_0_f1_3_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_0_taken
  input :io_resp_in_0_f2_0_is_br
  input :io_resp_in_0_f2_0_is_jal
  input :io_resp_in_0_f2_0_predicted_pc_valid
  input :io_resp_in_0_f2_0_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_1_taken
  input :io_resp_in_0_f2_1_is_br
  input :io_resp_in_0_f2_1_is_jal
  input :io_resp_in_0_f2_1_predicted_pc_valid
  input :io_resp_in_0_f2_1_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_2_taken
  input :io_resp_in_0_f2_2_is_br
  input :io_resp_in_0_f2_2_is_jal
  input :io_resp_in_0_f2_2_predicted_pc_valid
  input :io_resp_in_0_f2_2_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_3_taken
  input :io_resp_in_0_f2_3_is_br
  input :io_resp_in_0_f2_3_is_jal
  input :io_resp_in_0_f2_3_predicted_pc_valid
  input :io_resp_in_0_f2_3_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_0_taken
  input :io_resp_in_0_f3_0_is_br
  input :io_resp_in_0_f3_0_is_jal
  input :io_resp_in_0_f3_0_predicted_pc_valid
  input :io_resp_in_0_f3_0_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_1_taken
  input :io_resp_in_0_f3_1_is_br
  input :io_resp_in_0_f3_1_is_jal
  input :io_resp_in_0_f3_1_predicted_pc_valid
  input :io_resp_in_0_f3_1_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_2_taken
  input :io_resp_in_0_f3_2_is_br
  input :io_resp_in_0_f3_2_is_jal
  input :io_resp_in_0_f3_2_predicted_pc_valid
  input :io_resp_in_0_f3_2_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_3_taken
  input :io_resp_in_0_f3_3_is_br
  input :io_resp_in_0_f3_3_is_jal
  input :io_resp_in_0_f3_3_predicted_pc_valid
  input :io_resp_in_0_f3_3_predicted_pc_bits, width: 40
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
  output :io_resp_f2_0_taken
  output :io_resp_f2_0_is_br
  output :io_resp_f2_0_is_jal
  output :io_resp_f2_0_predicted_pc_valid
  output :io_resp_f2_0_predicted_pc_bits, width: 40
  output :io_resp_f2_1_taken
  output :io_resp_f2_1_is_br
  output :io_resp_f2_1_is_jal
  output :io_resp_f2_1_predicted_pc_valid
  output :io_resp_f2_1_predicted_pc_bits, width: 40
  output :io_resp_f2_2_taken
  output :io_resp_f2_2_is_br
  output :io_resp_f2_2_is_jal
  output :io_resp_f2_2_predicted_pc_valid
  output :io_resp_f2_2_predicted_pc_bits, width: 40
  output :io_resp_f2_3_taken
  output :io_resp_f2_3_is_br
  output :io_resp_f2_3_is_jal
  output :io_resp_f2_3_predicted_pc_valid
  output :io_resp_f2_3_predicted_pc_bits, width: 40
  output :io_resp_f3_0_taken
  output :io_resp_f3_0_is_br
  output :io_resp_f3_0_is_jal
  output :io_resp_f3_0_predicted_pc_valid
  output :io_resp_f3_0_predicted_pc_bits, width: 40
  output :io_resp_f3_1_taken
  output :io_resp_f3_1_is_br
  output :io_resp_f3_1_is_jal
  output :io_resp_f3_1_predicted_pc_valid
  output :io_resp_f3_1_predicted_pc_bits, width: 40
  output :io_resp_f3_2_taken
  output :io_resp_f3_2_is_br
  output :io_resp_f3_2_is_jal
  output :io_resp_f3_2_predicted_pc_valid
  output :io_resp_f3_2_predicted_pc_bits, width: 40
  output :io_resp_f3_3_taken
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
  input :io_update_bits_cfi_mispredicted
  input :io_update_bits_ghist, width: 64
  input :io_update_bits_meta, width: 120

  wire :_alloc_lfsr_prng_3_io_out_0
  wire :_alloc_lfsr_prng_3_io_out_1
  wire :_alloc_lfsr_prng_3_io_out_2
  wire :_alloc_lfsr_prng_3_io_out_3
  wire :_alloc_lfsr_prng_3_io_out_4
  wire :_alloc_lfsr_prng_3_io_out_5
  wire :_alloc_lfsr_prng_2_io_out_0
  wire :_alloc_lfsr_prng_2_io_out_1
  wire :_alloc_lfsr_prng_2_io_out_2
  wire :_alloc_lfsr_prng_2_io_out_3
  wire :_alloc_lfsr_prng_2_io_out_4
  wire :_alloc_lfsr_prng_2_io_out_5
  wire :_alloc_lfsr_prng_1_io_out_0
  wire :_alloc_lfsr_prng_1_io_out_1
  wire :_alloc_lfsr_prng_1_io_out_2
  wire :_alloc_lfsr_prng_1_io_out_3
  wire :_alloc_lfsr_prng_1_io_out_4
  wire :_alloc_lfsr_prng_1_io_out_5
  wire :_alloc_lfsr_prng_io_out_0
  wire :_alloc_lfsr_prng_io_out_1
  wire :_alloc_lfsr_prng_io_out_2
  wire :_alloc_lfsr_prng_io_out_3
  wire :_alloc_lfsr_prng_io_out_4
  wire :_alloc_lfsr_prng_io_out_5
  wire :_tt_5_1_io_f3_resp_0_valid
  wire :_tt_5_1_io_f3_resp_0_bits_ctr, width: 3
  wire :_tt_5_1_io_f3_resp_0_bits_u, width: 2
  wire :_tt_5_1_io_f3_resp_1_valid
  wire :_tt_5_1_io_f3_resp_1_bits_ctr, width: 3
  wire :_tt_5_1_io_f3_resp_1_bits_u, width: 2
  wire :_tt_5_1_io_f3_resp_2_valid
  wire :_tt_5_1_io_f3_resp_2_bits_ctr, width: 3
  wire :_tt_5_1_io_f3_resp_2_bits_u, width: 2
  wire :_tt_5_1_io_f3_resp_3_valid
  wire :_tt_5_1_io_f3_resp_3_bits_ctr, width: 3
  wire :_tt_5_1_io_f3_resp_3_bits_u, width: 2
  wire :_tt_4_1_io_f3_resp_0_valid
  wire :_tt_4_1_io_f3_resp_0_bits_ctr, width: 3
  wire :_tt_4_1_io_f3_resp_0_bits_u, width: 2
  wire :_tt_4_1_io_f3_resp_1_valid
  wire :_tt_4_1_io_f3_resp_1_bits_ctr, width: 3
  wire :_tt_4_1_io_f3_resp_1_bits_u, width: 2
  wire :_tt_4_1_io_f3_resp_2_valid
  wire :_tt_4_1_io_f3_resp_2_bits_ctr, width: 3
  wire :_tt_4_1_io_f3_resp_2_bits_u, width: 2
  wire :_tt_4_1_io_f3_resp_3_valid
  wire :_tt_4_1_io_f3_resp_3_bits_ctr, width: 3
  wire :_tt_4_1_io_f3_resp_3_bits_u, width: 2
  wire :_tt_3_1_io_f3_resp_0_valid
  wire :_tt_3_1_io_f3_resp_0_bits_ctr, width: 3
  wire :_tt_3_1_io_f3_resp_0_bits_u, width: 2
  wire :_tt_3_1_io_f3_resp_1_valid
  wire :_tt_3_1_io_f3_resp_1_bits_ctr, width: 3
  wire :_tt_3_1_io_f3_resp_1_bits_u, width: 2
  wire :_tt_3_1_io_f3_resp_2_valid
  wire :_tt_3_1_io_f3_resp_2_bits_ctr, width: 3
  wire :_tt_3_1_io_f3_resp_2_bits_u, width: 2
  wire :_tt_3_1_io_f3_resp_3_valid
  wire :_tt_3_1_io_f3_resp_3_bits_ctr, width: 3
  wire :_tt_3_1_io_f3_resp_3_bits_u, width: 2
  wire :_tt_2_1_io_f3_resp_0_valid
  wire :_tt_2_1_io_f3_resp_0_bits_ctr, width: 3
  wire :_tt_2_1_io_f3_resp_0_bits_u, width: 2
  wire :_tt_2_1_io_f3_resp_1_valid
  wire :_tt_2_1_io_f3_resp_1_bits_ctr, width: 3
  wire :_tt_2_1_io_f3_resp_1_bits_u, width: 2
  wire :_tt_2_1_io_f3_resp_2_valid
  wire :_tt_2_1_io_f3_resp_2_bits_ctr, width: 3
  wire :_tt_2_1_io_f3_resp_2_bits_u, width: 2
  wire :_tt_2_1_io_f3_resp_3_valid
  wire :_tt_2_1_io_f3_resp_3_bits_ctr, width: 3
  wire :_tt_2_1_io_f3_resp_3_bits_u, width: 2
  wire :_tt_1_1_io_f3_resp_0_valid
  wire :_tt_1_1_io_f3_resp_0_bits_ctr, width: 3
  wire :_tt_1_1_io_f3_resp_0_bits_u, width: 2
  wire :_tt_1_1_io_f3_resp_1_valid
  wire :_tt_1_1_io_f3_resp_1_bits_ctr, width: 3
  wire :_tt_1_1_io_f3_resp_1_bits_u, width: 2
  wire :_tt_1_1_io_f3_resp_2_valid
  wire :_tt_1_1_io_f3_resp_2_bits_ctr, width: 3
  wire :_tt_1_1_io_f3_resp_2_bits_u, width: 2
  wire :_tt_1_1_io_f3_resp_3_valid
  wire :_tt_1_1_io_f3_resp_3_bits_ctr, width: 3
  wire :_tt_1_1_io_f3_resp_3_bits_u, width: 2
  wire :_tt_0_1_io_f3_resp_0_valid
  wire :_tt_0_1_io_f3_resp_0_bits_ctr, width: 3
  wire :_tt_0_1_io_f3_resp_0_bits_u, width: 2
  wire :_tt_0_1_io_f3_resp_1_valid
  wire :_tt_0_1_io_f3_resp_1_bits_ctr, width: 3
  wire :_tt_0_1_io_f3_resp_1_bits_u, width: 2
  wire :_tt_0_1_io_f3_resp_2_valid
  wire :_tt_0_1_io_f3_resp_2_bits_ctr, width: 3
  wire :_tt_0_1_io_f3_resp_2_bits_u, width: 2
  wire :_tt_0_1_io_f3_resp_3_valid
  wire :_tt_0_1_io_f3_resp_3_bits_ctr, width: 3
  wire :_tt_0_1_io_f3_resp_3_bits_u, width: 2
  wire :s1_update_valid
  wire :s1_update_bits_is_mispredict_update
  wire :s1_update_bits_is_repair_update
  wire :s1_update_bits_btb_mispredicts, width: 4
  wire :s1_update_bits_pc, width: 40
  wire :s1_update_bits_br_mask, width: 4
  wire :s1_update_bits_cfi_idx_valid
  wire :s1_update_bits_cfi_idx_bits, width: 2
  wire :s1_update_bits_cfi_taken
  wire :s1_update_bits_cfi_mispredicted
  wire :s1_update_bits_ghist, width: 64
  wire :s1_update_bits_meta, width: 120
  wire :t_io_f1_req_valid_REG
  wire :t_io_f1_req_pc_REG, width: 40
  wire :t_io_f1_req_valid_REG_1
  wire :t_io_f1_req_pc_REG_1, width: 40
  wire :t_io_f1_req_valid_REG_2
  wire :t_io_f1_req_pc_REG_2, width: 40
  wire :t_io_f1_req_valid_REG_3
  wire :t_io_f1_req_pc_REG_3, width: 40
  wire :t_io_f1_req_valid_REG_4
  wire :t_io_f1_req_pc_REG_4, width: 40
  wire :t_io_f1_req_valid_REG_5
  wire :t_io_f1_req_pc_REG_5, width: 40
  wire :_GEN
  wire :_GEN_0
  wire :_GEN_1
  wire :_GEN_2
  wire :_GEN_3
  wire :io_resp_f3_0_taken_0
  wire :f3_meta_provider_0_valid
  wire :f3_meta_provider_0_bits, width: 3
  wire :_GEN_4, width: 24
  wire :_GEN_5, width: 16
  wire :_allocatable_slots_T_20, width: 8
  wire :_GEN_6, width: 6
  wire :_GEN_7, width: 5
  wire :_GEN_8, width: 4
  wire :_GEN_9, width: 3
  wire :_GEN_10, width: 2
  wire :_GEN_11, width: 6
  wire :_GEN_12, width: 6
  wire :masked_entry, width: 3
  wire :_alloc_entry_T, width: 8
  wire :_GEN_13
  wire :_GEN_14
  wire :_GEN_15
  wire :_GEN_16
  wire :_GEN_17
  wire :io_resp_f3_1_taken_0
  wire :f3_meta_provider_1_valid
  wire :f3_meta_provider_1_bits, width: 3
  wire :_GEN_18, width: 24
  wire :_GEN_19, width: 16
  wire :_allocatable_slots_T_58, width: 8
  wire :_GEN_20, width: 6
  wire :_GEN_21, width: 5
  wire :_GEN_22, width: 4
  wire :_GEN_23, width: 3
  wire :_GEN_24, width: 2
  wire :_GEN_25, width: 6
  wire :_GEN_26, width: 6
  wire :masked_entry_1, width: 3
  wire :_alloc_entry_T_2, width: 8
  wire :_GEN_27
  wire :_GEN_28
  wire :_GEN_29
  wire :_GEN_30
  wire :_GEN_31
  wire :io_resp_f3_2_taken_0
  wire :f3_meta_provider_2_valid
  wire :f3_meta_provider_2_bits, width: 3
  wire :_GEN_32, width: 24
  wire :_GEN_33, width: 16
  wire :_allocatable_slots_T_96, width: 8
  wire :_GEN_34, width: 6
  wire :_GEN_35, width: 5
  wire :_GEN_36, width: 4
  wire :_GEN_37, width: 3
  wire :_GEN_38, width: 2
  wire :_GEN_39, width: 6
  wire :_GEN_40, width: 6
  wire :masked_entry_2, width: 3
  wire :_alloc_entry_T_4, width: 8
  wire :_GEN_41
  wire :_GEN_42
  wire :_GEN_43
  wire :_GEN_44
  wire :_GEN_45
  wire :io_resp_f3_3_taken_0
  wire :f3_meta_provider_3_valid
  wire :f3_meta_provider_3_bits, width: 3
  wire :_GEN_46, width: 24
  wire :_GEN_47, width: 16
  wire :_allocatable_slots_T_134, width: 8
  wire :_GEN_48, width: 6
  wire :_GEN_49, width: 5
  wire :_GEN_50, width: 4
  wire :_GEN_51, width: 3
  wire :_GEN_52, width: 2
  wire :_GEN_53, width: 6
  wire :_GEN_54, width: 6
  wire :masked_entry_3, width: 3
  wire :_alloc_entry_T_6, width: 8
  wire :tt_0_1_io_update_mask_0_REG
  wire :tt_0_1_io_update_taken_0_REG
  wire :tt_0_1_io_update_alloc_0_REG
  wire :tt_0_1_io_update_old_ctr_0_REG, width: 3
  wire :tt_0_1_io_update_u_mask_0_REG
  wire :tt_0_1_io_update_u_0_REG, width: 2
  wire :tt_0_1_io_update_mask_1_REG
  wire :tt_0_1_io_update_taken_1_REG
  wire :tt_0_1_io_update_alloc_1_REG
  wire :tt_0_1_io_update_old_ctr_1_REG, width: 3
  wire :tt_0_1_io_update_u_mask_1_REG
  wire :tt_0_1_io_update_u_1_REG, width: 2
  wire :tt_0_1_io_update_mask_2_REG
  wire :tt_0_1_io_update_taken_2_REG
  wire :tt_0_1_io_update_alloc_2_REG
  wire :tt_0_1_io_update_old_ctr_2_REG, width: 3
  wire :tt_0_1_io_update_u_mask_2_REG
  wire :tt_0_1_io_update_u_2_REG, width: 2
  wire :tt_0_1_io_update_mask_3_REG
  wire :tt_0_1_io_update_taken_3_REG
  wire :tt_0_1_io_update_alloc_3_REG
  wire :tt_0_1_io_update_old_ctr_3_REG, width: 3
  wire :tt_0_1_io_update_u_mask_3_REG
  wire :tt_0_1_io_update_u_3_REG, width: 2
  wire :tt_0_1_io_update_pc_REG, width: 40
  wire :tt_0_1_io_update_hist_REG, width: 64
  wire :tt_1_1_io_update_mask_0_REG
  wire :tt_1_1_io_update_taken_0_REG
  wire :tt_1_1_io_update_alloc_0_REG
  wire :tt_1_1_io_update_old_ctr_0_REG, width: 3
  wire :tt_1_1_io_update_u_mask_0_REG
  wire :tt_1_1_io_update_u_0_REG, width: 2
  wire :tt_1_1_io_update_mask_1_REG
  wire :tt_1_1_io_update_taken_1_REG
  wire :tt_1_1_io_update_alloc_1_REG
  wire :tt_1_1_io_update_old_ctr_1_REG, width: 3
  wire :tt_1_1_io_update_u_mask_1_REG
  wire :tt_1_1_io_update_u_1_REG, width: 2
  wire :tt_1_1_io_update_mask_2_REG
  wire :tt_1_1_io_update_taken_2_REG
  wire :tt_1_1_io_update_alloc_2_REG
  wire :tt_1_1_io_update_old_ctr_2_REG, width: 3
  wire :tt_1_1_io_update_u_mask_2_REG
  wire :tt_1_1_io_update_u_2_REG, width: 2
  wire :tt_1_1_io_update_mask_3_REG
  wire :tt_1_1_io_update_taken_3_REG
  wire :tt_1_1_io_update_alloc_3_REG
  wire :tt_1_1_io_update_old_ctr_3_REG, width: 3
  wire :tt_1_1_io_update_u_mask_3_REG
  wire :tt_1_1_io_update_u_3_REG, width: 2
  wire :tt_1_1_io_update_pc_REG, width: 40
  wire :tt_1_1_io_update_hist_REG, width: 64
  wire :tt_2_1_io_update_mask_0_REG
  wire :tt_2_1_io_update_taken_0_REG
  wire :tt_2_1_io_update_alloc_0_REG
  wire :tt_2_1_io_update_old_ctr_0_REG, width: 3
  wire :tt_2_1_io_update_u_mask_0_REG
  wire :tt_2_1_io_update_u_0_REG, width: 2
  wire :tt_2_1_io_update_mask_1_REG
  wire :tt_2_1_io_update_taken_1_REG
  wire :tt_2_1_io_update_alloc_1_REG
  wire :tt_2_1_io_update_old_ctr_1_REG, width: 3
  wire :tt_2_1_io_update_u_mask_1_REG
  wire :tt_2_1_io_update_u_1_REG, width: 2
  wire :tt_2_1_io_update_mask_2_REG
  wire :tt_2_1_io_update_taken_2_REG
  wire :tt_2_1_io_update_alloc_2_REG
  wire :tt_2_1_io_update_old_ctr_2_REG, width: 3
  wire :tt_2_1_io_update_u_mask_2_REG
  wire :tt_2_1_io_update_u_2_REG, width: 2
  wire :tt_2_1_io_update_mask_3_REG
  wire :tt_2_1_io_update_taken_3_REG
  wire :tt_2_1_io_update_alloc_3_REG
  wire :tt_2_1_io_update_old_ctr_3_REG, width: 3
  wire :tt_2_1_io_update_u_mask_3_REG
  wire :tt_2_1_io_update_u_3_REG, width: 2
  wire :tt_2_1_io_update_pc_REG, width: 40
  wire :tt_2_1_io_update_hist_REG, width: 64
  wire :tt_3_1_io_update_mask_0_REG
  wire :tt_3_1_io_update_taken_0_REG
  wire :tt_3_1_io_update_alloc_0_REG
  wire :tt_3_1_io_update_old_ctr_0_REG, width: 3
  wire :tt_3_1_io_update_u_mask_0_REG
  wire :tt_3_1_io_update_u_0_REG, width: 2
  wire :tt_3_1_io_update_mask_1_REG
  wire :tt_3_1_io_update_taken_1_REG
  wire :tt_3_1_io_update_alloc_1_REG
  wire :tt_3_1_io_update_old_ctr_1_REG, width: 3
  wire :tt_3_1_io_update_u_mask_1_REG
  wire :tt_3_1_io_update_u_1_REG, width: 2
  wire :tt_3_1_io_update_mask_2_REG
  wire :tt_3_1_io_update_taken_2_REG
  wire :tt_3_1_io_update_alloc_2_REG
  wire :tt_3_1_io_update_old_ctr_2_REG, width: 3
  wire :tt_3_1_io_update_u_mask_2_REG
  wire :tt_3_1_io_update_u_2_REG, width: 2
  wire :tt_3_1_io_update_mask_3_REG
  wire :tt_3_1_io_update_taken_3_REG
  wire :tt_3_1_io_update_alloc_3_REG
  wire :tt_3_1_io_update_old_ctr_3_REG, width: 3
  wire :tt_3_1_io_update_u_mask_3_REG
  wire :tt_3_1_io_update_u_3_REG, width: 2
  wire :tt_3_1_io_update_pc_REG, width: 40
  wire :tt_3_1_io_update_hist_REG, width: 64
  wire :tt_4_1_io_update_mask_0_REG
  wire :tt_4_1_io_update_taken_0_REG
  wire :tt_4_1_io_update_alloc_0_REG
  wire :tt_4_1_io_update_old_ctr_0_REG, width: 3
  wire :tt_4_1_io_update_u_mask_0_REG
  wire :tt_4_1_io_update_u_0_REG, width: 2
  wire :tt_4_1_io_update_mask_1_REG
  wire :tt_4_1_io_update_taken_1_REG
  wire :tt_4_1_io_update_alloc_1_REG
  wire :tt_4_1_io_update_old_ctr_1_REG, width: 3
  wire :tt_4_1_io_update_u_mask_1_REG
  wire :tt_4_1_io_update_u_1_REG, width: 2
  wire :tt_4_1_io_update_mask_2_REG
  wire :tt_4_1_io_update_taken_2_REG
  wire :tt_4_1_io_update_alloc_2_REG
  wire :tt_4_1_io_update_old_ctr_2_REG, width: 3
  wire :tt_4_1_io_update_u_mask_2_REG
  wire :tt_4_1_io_update_u_2_REG, width: 2
  wire :tt_4_1_io_update_mask_3_REG
  wire :tt_4_1_io_update_taken_3_REG
  wire :tt_4_1_io_update_alloc_3_REG
  wire :tt_4_1_io_update_old_ctr_3_REG, width: 3
  wire :tt_4_1_io_update_u_mask_3_REG
  wire :tt_4_1_io_update_u_3_REG, width: 2
  wire :tt_4_1_io_update_pc_REG, width: 40
  wire :tt_4_1_io_update_hist_REG, width: 64
  wire :tt_5_1_io_update_mask_0_REG
  wire :tt_5_1_io_update_taken_0_REG
  wire :tt_5_1_io_update_alloc_0_REG
  wire :tt_5_1_io_update_old_ctr_0_REG, width: 3
  wire :tt_5_1_io_update_u_mask_0_REG
  wire :tt_5_1_io_update_u_0_REG, width: 2
  wire :tt_5_1_io_update_mask_1_REG
  wire :tt_5_1_io_update_taken_1_REG
  wire :tt_5_1_io_update_alloc_1_REG
  wire :tt_5_1_io_update_old_ctr_1_REG, width: 3
  wire :tt_5_1_io_update_u_mask_1_REG
  wire :tt_5_1_io_update_u_1_REG, width: 2
  wire :tt_5_1_io_update_mask_2_REG
  wire :tt_5_1_io_update_taken_2_REG
  wire :tt_5_1_io_update_alloc_2_REG
  wire :tt_5_1_io_update_old_ctr_2_REG, width: 3
  wire :tt_5_1_io_update_u_mask_2_REG
  wire :tt_5_1_io_update_u_2_REG, width: 2
  wire :tt_5_1_io_update_mask_3_REG
  wire :tt_5_1_io_update_taken_3_REG
  wire :tt_5_1_io_update_alloc_3_REG
  wire :tt_5_1_io_update_old_ctr_3_REG, width: 3
  wire :tt_5_1_io_update_u_mask_3_REG
  wire :tt_5_1_io_update_u_3_REG, width: 2
  wire :tt_5_1_io_update_pc_REG, width: 40
  wire :tt_5_1_io_update_hist_REG, width: 64
  wire :_GEN_55
  wire :_GEN_56
  wire :_GEN_57
  wire :_GEN_58
  wire :_GEN_59
  wire :_GEN_60
  wire :_GEN_61
  wire :_GEN_62
  wire :new_u, width: 2
  wire :_GEN_63
  wire :_GEN_64
  wire :_GEN_65
  wire :_GEN_66
  wire :_GEN_67
  wire :_GEN_68
  wire :_GEN_69
  wire :new_u_1, width: 2
  wire :_GEN_70
  wire :_GEN_71
  wire :_GEN_72
  wire :_GEN_73
  wire :_GEN_74
  wire :_GEN_75
  wire :_GEN_76
  wire :new_u_2, width: 2
  wire :_GEN_77
  wire :_GEN_78
  wire :_GEN_79
  wire :_GEN_80
  wire :_GEN_81
  wire :_GEN_82
  wire :_GEN_83
  wire :new_u_3, width: 2
  wire :_GEN_84
  wire :_GEN_85, width: 4
  wire :_GEN_86
  wire :_GEN_87, width: 12
  wire :_GEN_88, width: 3
  wire :_GEN_89
  wire :_GEN_90
  wire :_GEN_91
  wire :_GEN_92
  wire :_GEN_93
  wire :_GEN_94
  wire :_GEN_95
  wire :_GEN_96
  wire :_GEN_97
  wire :_GEN_98
  wire :_GEN_99
  wire :_GEN_100
  wire :_GEN_101
  wire :_GEN_102
  wire :_GEN_103
  wire :_GEN_104
  wire :_GEN_105
  wire :_GEN_106
  wire :_GEN_107
  wire :_GEN_108
  wire :_GEN_109
  wire :_GEN_110
  wire :_GEN_111
  wire :_GEN_112
  wire :_GEN_113
  wire :_GEN_114
  wire :_GEN_115
  wire :_GEN_116
  wire :_GEN_117
  wire :_GEN_118
  wire :_GEN_119
  wire :_GEN_120
  wire :_GEN_121
  wire :_GEN_122
  wire :_GEN_123
  wire :_GEN_124
  wire :_GEN_125
  wire :_GEN_126
  wire :_GEN_127
  wire :_GEN_128
  wire :_GEN_129
  wire :_GEN_130
  wire :_GEN_131
  wire :_GEN_132
  wire :_GEN_133
  wire :_GEN_134
  wire :_GEN_135
  wire :_GEN_136
  wire :_GEN_137
  wire :_GEN_138
  wire :_GEN_139
  wire :_GEN_140
  wire :_GEN_141
  wire :_GEN_142
  wire :_GEN_143
  wire :_GEN_144
  wire :_GEN_145
  wire :_GEN_146
  wire :_GEN_147
  wire :_GEN_148
  wire :_GEN_149
  wire :_GEN_150
  wire :_GEN_151
  wire :_GEN_152
  wire :_GEN_153
  wire :_GEN_154
  wire :_GEN_155, width: 12
  wire :_GEN_156, width: 3
  wire :_decr_mask_T_1, width: 8
  wire :_GEN_157, width: 6
  wire :_GEN_158, width: 5
  wire :_GEN_159, width: 4
  wire :_GEN_160, width: 3
  wire :_GEN_161, width: 2
  wire :_GEN_162, width: 4
  wire :decr_mask, width: 6
  wire :_GEN_163
  wire :_GEN_164
  wire :_GEN_165
  wire :_GEN_166
  wire :_GEN_167
  wire :_GEN_168
  wire :_GEN_169
  wire :_GEN_170
  wire :_GEN_171
  wire :_GEN_172
  wire :_GEN_173
  wire :_GEN_174
  wire :_GEN_175
  wire :_GEN_176
  wire :_GEN_177
  wire :_GEN_178
  wire :_GEN_179
  wire :_GEN_180
  wire :_GEN_181
  wire :_GEN_182
  wire :_GEN_183
  wire :_GEN_184
  wire :_GEN_185
  wire :_GEN_186

  instance :tt_0_1, TageTable
  port :clock => [:tt_0_1, :clock]
  port :reset => [:tt_0_1, :reset]
  port :t_io_f1_req_valid_REG => [:tt_0_1, :io_f1_req_valid]
  port :t_io_f1_req_pc_REG => [:tt_0_1, :io_f1_req_pc]
  port :io_f1_ghist => [:tt_0_1, :io_f1_req_ghist]
  port [:tt_0_1, :io_f3_resp_0_valid] => :_tt_0_1_io_f3_resp_0_valid
  port [:tt_0_1, :io_f3_resp_0_bits_ctr] => :_tt_0_1_io_f3_resp_0_bits_ctr
  port [:tt_0_1, :io_f3_resp_0_bits_u] => :_tt_0_1_io_f3_resp_0_bits_u
  port [:tt_0_1, :io_f3_resp_1_valid] => :_tt_0_1_io_f3_resp_1_valid
  port [:tt_0_1, :io_f3_resp_1_bits_ctr] => :_tt_0_1_io_f3_resp_1_bits_ctr
  port [:tt_0_1, :io_f3_resp_1_bits_u] => :_tt_0_1_io_f3_resp_1_bits_u
  port [:tt_0_1, :io_f3_resp_2_valid] => :_tt_0_1_io_f3_resp_2_valid
  port [:tt_0_1, :io_f3_resp_2_bits_ctr] => :_tt_0_1_io_f3_resp_2_bits_ctr
  port [:tt_0_1, :io_f3_resp_2_bits_u] => :_tt_0_1_io_f3_resp_2_bits_u
  port [:tt_0_1, :io_f3_resp_3_valid] => :_tt_0_1_io_f3_resp_3_valid
  port [:tt_0_1, :io_f3_resp_3_bits_ctr] => :_tt_0_1_io_f3_resp_3_bits_ctr
  port [:tt_0_1, :io_f3_resp_3_bits_u] => :_tt_0_1_io_f3_resp_3_bits_u
  port :tt_0_1_io_update_mask_0_REG => [:tt_0_1, :io_update_mask_0]
  port :tt_0_1_io_update_mask_1_REG => [:tt_0_1, :io_update_mask_1]
  port :tt_0_1_io_update_mask_2_REG => [:tt_0_1, :io_update_mask_2]
  port :tt_0_1_io_update_mask_3_REG => [:tt_0_1, :io_update_mask_3]
  port :tt_0_1_io_update_taken_0_REG => [:tt_0_1, :io_update_taken_0]
  port :tt_0_1_io_update_taken_1_REG => [:tt_0_1, :io_update_taken_1]
  port :tt_0_1_io_update_taken_2_REG => [:tt_0_1, :io_update_taken_2]
  port :tt_0_1_io_update_taken_3_REG => [:tt_0_1, :io_update_taken_3]
  port :tt_0_1_io_update_alloc_0_REG => [:tt_0_1, :io_update_alloc_0]
  port :tt_0_1_io_update_alloc_1_REG => [:tt_0_1, :io_update_alloc_1]
  port :tt_0_1_io_update_alloc_2_REG => [:tt_0_1, :io_update_alloc_2]
  port :tt_0_1_io_update_alloc_3_REG => [:tt_0_1, :io_update_alloc_3]
  port :tt_0_1_io_update_old_ctr_0_REG => [:tt_0_1, :io_update_old_ctr_0]
  port :tt_0_1_io_update_old_ctr_1_REG => [:tt_0_1, :io_update_old_ctr_1]
  port :tt_0_1_io_update_old_ctr_2_REG => [:tt_0_1, :io_update_old_ctr_2]
  port :tt_0_1_io_update_old_ctr_3_REG => [:tt_0_1, :io_update_old_ctr_3]
  port :tt_0_1_io_update_pc_REG => [:tt_0_1, :io_update_pc]
  port :tt_0_1_io_update_hist_REG => [:tt_0_1, :io_update_hist]
  port :tt_0_1_io_update_u_mask_0_REG => [:tt_0_1, :io_update_u_mask_0]
  port :tt_0_1_io_update_u_mask_1_REG => [:tt_0_1, :io_update_u_mask_1]
  port :tt_0_1_io_update_u_mask_2_REG => [:tt_0_1, :io_update_u_mask_2]
  port :tt_0_1_io_update_u_mask_3_REG => [:tt_0_1, :io_update_u_mask_3]
  port :tt_0_1_io_update_u_0_REG => [:tt_0_1, :io_update_u_0]
  port :tt_0_1_io_update_u_1_REG => [:tt_0_1, :io_update_u_1]
  port :tt_0_1_io_update_u_2_REG => [:tt_0_1, :io_update_u_2]
  port :tt_0_1_io_update_u_3_REG => [:tt_0_1, :io_update_u_3]

  instance :tt_1_1, TageTable1
  port :clock => [:tt_1_1, :clock]
  port :reset => [:tt_1_1, :reset]
  port :t_io_f1_req_valid_REG_1 => [:tt_1_1, :io_f1_req_valid]
  port :t_io_f1_req_pc_REG_1 => [:tt_1_1, :io_f1_req_pc]
  port :io_f1_ghist => [:tt_1_1, :io_f1_req_ghist]
  port [:tt_1_1, :io_f3_resp_0_valid] => :_tt_1_1_io_f3_resp_0_valid
  port [:tt_1_1, :io_f3_resp_0_bits_ctr] => :_tt_1_1_io_f3_resp_0_bits_ctr
  port [:tt_1_1, :io_f3_resp_0_bits_u] => :_tt_1_1_io_f3_resp_0_bits_u
  port [:tt_1_1, :io_f3_resp_1_valid] => :_tt_1_1_io_f3_resp_1_valid
  port [:tt_1_1, :io_f3_resp_1_bits_ctr] => :_tt_1_1_io_f3_resp_1_bits_ctr
  port [:tt_1_1, :io_f3_resp_1_bits_u] => :_tt_1_1_io_f3_resp_1_bits_u
  port [:tt_1_1, :io_f3_resp_2_valid] => :_tt_1_1_io_f3_resp_2_valid
  port [:tt_1_1, :io_f3_resp_2_bits_ctr] => :_tt_1_1_io_f3_resp_2_bits_ctr
  port [:tt_1_1, :io_f3_resp_2_bits_u] => :_tt_1_1_io_f3_resp_2_bits_u
  port [:tt_1_1, :io_f3_resp_3_valid] => :_tt_1_1_io_f3_resp_3_valid
  port [:tt_1_1, :io_f3_resp_3_bits_ctr] => :_tt_1_1_io_f3_resp_3_bits_ctr
  port [:tt_1_1, :io_f3_resp_3_bits_u] => :_tt_1_1_io_f3_resp_3_bits_u
  port :tt_1_1_io_update_mask_0_REG => [:tt_1_1, :io_update_mask_0]
  port :tt_1_1_io_update_mask_1_REG => [:tt_1_1, :io_update_mask_1]
  port :tt_1_1_io_update_mask_2_REG => [:tt_1_1, :io_update_mask_2]
  port :tt_1_1_io_update_mask_3_REG => [:tt_1_1, :io_update_mask_3]
  port :tt_1_1_io_update_taken_0_REG => [:tt_1_1, :io_update_taken_0]
  port :tt_1_1_io_update_taken_1_REG => [:tt_1_1, :io_update_taken_1]
  port :tt_1_1_io_update_taken_2_REG => [:tt_1_1, :io_update_taken_2]
  port :tt_1_1_io_update_taken_3_REG => [:tt_1_1, :io_update_taken_3]
  port :tt_1_1_io_update_alloc_0_REG => [:tt_1_1, :io_update_alloc_0]
  port :tt_1_1_io_update_alloc_1_REG => [:tt_1_1, :io_update_alloc_1]
  port :tt_1_1_io_update_alloc_2_REG => [:tt_1_1, :io_update_alloc_2]
  port :tt_1_1_io_update_alloc_3_REG => [:tt_1_1, :io_update_alloc_3]
  port :tt_1_1_io_update_old_ctr_0_REG => [:tt_1_1, :io_update_old_ctr_0]
  port :tt_1_1_io_update_old_ctr_1_REG => [:tt_1_1, :io_update_old_ctr_1]
  port :tt_1_1_io_update_old_ctr_2_REG => [:tt_1_1, :io_update_old_ctr_2]
  port :tt_1_1_io_update_old_ctr_3_REG => [:tt_1_1, :io_update_old_ctr_3]
  port :tt_1_1_io_update_pc_REG => [:tt_1_1, :io_update_pc]
  port :tt_1_1_io_update_hist_REG => [:tt_1_1, :io_update_hist]
  port :tt_1_1_io_update_u_mask_0_REG => [:tt_1_1, :io_update_u_mask_0]
  port :tt_1_1_io_update_u_mask_1_REG => [:tt_1_1, :io_update_u_mask_1]
  port :tt_1_1_io_update_u_mask_2_REG => [:tt_1_1, :io_update_u_mask_2]
  port :tt_1_1_io_update_u_mask_3_REG => [:tt_1_1, :io_update_u_mask_3]
  port :tt_1_1_io_update_u_0_REG => [:tt_1_1, :io_update_u_0]
  port :tt_1_1_io_update_u_1_REG => [:tt_1_1, :io_update_u_1]
  port :tt_1_1_io_update_u_2_REG => [:tt_1_1, :io_update_u_2]
  port :tt_1_1_io_update_u_3_REG => [:tt_1_1, :io_update_u_3]

  instance :tt_2_1, TageTable2
  port :clock => [:tt_2_1, :clock]
  port :reset => [:tt_2_1, :reset]
  port :t_io_f1_req_valid_REG_2 => [:tt_2_1, :io_f1_req_valid]
  port :t_io_f1_req_pc_REG_2 => [:tt_2_1, :io_f1_req_pc]
  port :io_f1_ghist => [:tt_2_1, :io_f1_req_ghist]
  port [:tt_2_1, :io_f3_resp_0_valid] => :_tt_2_1_io_f3_resp_0_valid
  port [:tt_2_1, :io_f3_resp_0_bits_ctr] => :_tt_2_1_io_f3_resp_0_bits_ctr
  port [:tt_2_1, :io_f3_resp_0_bits_u] => :_tt_2_1_io_f3_resp_0_bits_u
  port [:tt_2_1, :io_f3_resp_1_valid] => :_tt_2_1_io_f3_resp_1_valid
  port [:tt_2_1, :io_f3_resp_1_bits_ctr] => :_tt_2_1_io_f3_resp_1_bits_ctr
  port [:tt_2_1, :io_f3_resp_1_bits_u] => :_tt_2_1_io_f3_resp_1_bits_u
  port [:tt_2_1, :io_f3_resp_2_valid] => :_tt_2_1_io_f3_resp_2_valid
  port [:tt_2_1, :io_f3_resp_2_bits_ctr] => :_tt_2_1_io_f3_resp_2_bits_ctr
  port [:tt_2_1, :io_f3_resp_2_bits_u] => :_tt_2_1_io_f3_resp_2_bits_u
  port [:tt_2_1, :io_f3_resp_3_valid] => :_tt_2_1_io_f3_resp_3_valid
  port [:tt_2_1, :io_f3_resp_3_bits_ctr] => :_tt_2_1_io_f3_resp_3_bits_ctr
  port [:tt_2_1, :io_f3_resp_3_bits_u] => :_tt_2_1_io_f3_resp_3_bits_u
  port :tt_2_1_io_update_mask_0_REG => [:tt_2_1, :io_update_mask_0]
  port :tt_2_1_io_update_mask_1_REG => [:tt_2_1, :io_update_mask_1]
  port :tt_2_1_io_update_mask_2_REG => [:tt_2_1, :io_update_mask_2]
  port :tt_2_1_io_update_mask_3_REG => [:tt_2_1, :io_update_mask_3]
  port :tt_2_1_io_update_taken_0_REG => [:tt_2_1, :io_update_taken_0]
  port :tt_2_1_io_update_taken_1_REG => [:tt_2_1, :io_update_taken_1]
  port :tt_2_1_io_update_taken_2_REG => [:tt_2_1, :io_update_taken_2]
  port :tt_2_1_io_update_taken_3_REG => [:tt_2_1, :io_update_taken_3]
  port :tt_2_1_io_update_alloc_0_REG => [:tt_2_1, :io_update_alloc_0]
  port :tt_2_1_io_update_alloc_1_REG => [:tt_2_1, :io_update_alloc_1]
  port :tt_2_1_io_update_alloc_2_REG => [:tt_2_1, :io_update_alloc_2]
  port :tt_2_1_io_update_alloc_3_REG => [:tt_2_1, :io_update_alloc_3]
  port :tt_2_1_io_update_old_ctr_0_REG => [:tt_2_1, :io_update_old_ctr_0]
  port :tt_2_1_io_update_old_ctr_1_REG => [:tt_2_1, :io_update_old_ctr_1]
  port :tt_2_1_io_update_old_ctr_2_REG => [:tt_2_1, :io_update_old_ctr_2]
  port :tt_2_1_io_update_old_ctr_3_REG => [:tt_2_1, :io_update_old_ctr_3]
  port :tt_2_1_io_update_pc_REG => [:tt_2_1, :io_update_pc]
  port :tt_2_1_io_update_hist_REG => [:tt_2_1, :io_update_hist]
  port :tt_2_1_io_update_u_mask_0_REG => [:tt_2_1, :io_update_u_mask_0]
  port :tt_2_1_io_update_u_mask_1_REG => [:tt_2_1, :io_update_u_mask_1]
  port :tt_2_1_io_update_u_mask_2_REG => [:tt_2_1, :io_update_u_mask_2]
  port :tt_2_1_io_update_u_mask_3_REG => [:tt_2_1, :io_update_u_mask_3]
  port :tt_2_1_io_update_u_0_REG => [:tt_2_1, :io_update_u_0]
  port :tt_2_1_io_update_u_1_REG => [:tt_2_1, :io_update_u_1]
  port :tt_2_1_io_update_u_2_REG => [:tt_2_1, :io_update_u_2]
  port :tt_2_1_io_update_u_3_REG => [:tt_2_1, :io_update_u_3]

  instance :tt_3_1, TageTable3
  port :clock => [:tt_3_1, :clock]
  port :reset => [:tt_3_1, :reset]
  port :t_io_f1_req_valid_REG_3 => [:tt_3_1, :io_f1_req_valid]
  port :t_io_f1_req_pc_REG_3 => [:tt_3_1, :io_f1_req_pc]
  port :io_f1_ghist => [:tt_3_1, :io_f1_req_ghist]
  port [:tt_3_1, :io_f3_resp_0_valid] => :_tt_3_1_io_f3_resp_0_valid
  port [:tt_3_1, :io_f3_resp_0_bits_ctr] => :_tt_3_1_io_f3_resp_0_bits_ctr
  port [:tt_3_1, :io_f3_resp_0_bits_u] => :_tt_3_1_io_f3_resp_0_bits_u
  port [:tt_3_1, :io_f3_resp_1_valid] => :_tt_3_1_io_f3_resp_1_valid
  port [:tt_3_1, :io_f3_resp_1_bits_ctr] => :_tt_3_1_io_f3_resp_1_bits_ctr
  port [:tt_3_1, :io_f3_resp_1_bits_u] => :_tt_3_1_io_f3_resp_1_bits_u
  port [:tt_3_1, :io_f3_resp_2_valid] => :_tt_3_1_io_f3_resp_2_valid
  port [:tt_3_1, :io_f3_resp_2_bits_ctr] => :_tt_3_1_io_f3_resp_2_bits_ctr
  port [:tt_3_1, :io_f3_resp_2_bits_u] => :_tt_3_1_io_f3_resp_2_bits_u
  port [:tt_3_1, :io_f3_resp_3_valid] => :_tt_3_1_io_f3_resp_3_valid
  port [:tt_3_1, :io_f3_resp_3_bits_ctr] => :_tt_3_1_io_f3_resp_3_bits_ctr
  port [:tt_3_1, :io_f3_resp_3_bits_u] => :_tt_3_1_io_f3_resp_3_bits_u
  port :tt_3_1_io_update_mask_0_REG => [:tt_3_1, :io_update_mask_0]
  port :tt_3_1_io_update_mask_1_REG => [:tt_3_1, :io_update_mask_1]
  port :tt_3_1_io_update_mask_2_REG => [:tt_3_1, :io_update_mask_2]
  port :tt_3_1_io_update_mask_3_REG => [:tt_3_1, :io_update_mask_3]
  port :tt_3_1_io_update_taken_0_REG => [:tt_3_1, :io_update_taken_0]
  port :tt_3_1_io_update_taken_1_REG => [:tt_3_1, :io_update_taken_1]
  port :tt_3_1_io_update_taken_2_REG => [:tt_3_1, :io_update_taken_2]
  port :tt_3_1_io_update_taken_3_REG => [:tt_3_1, :io_update_taken_3]
  port :tt_3_1_io_update_alloc_0_REG => [:tt_3_1, :io_update_alloc_0]
  port :tt_3_1_io_update_alloc_1_REG => [:tt_3_1, :io_update_alloc_1]
  port :tt_3_1_io_update_alloc_2_REG => [:tt_3_1, :io_update_alloc_2]
  port :tt_3_1_io_update_alloc_3_REG => [:tt_3_1, :io_update_alloc_3]
  port :tt_3_1_io_update_old_ctr_0_REG => [:tt_3_1, :io_update_old_ctr_0]
  port :tt_3_1_io_update_old_ctr_1_REG => [:tt_3_1, :io_update_old_ctr_1]
  port :tt_3_1_io_update_old_ctr_2_REG => [:tt_3_1, :io_update_old_ctr_2]
  port :tt_3_1_io_update_old_ctr_3_REG => [:tt_3_1, :io_update_old_ctr_3]
  port :tt_3_1_io_update_pc_REG => [:tt_3_1, :io_update_pc]
  port :tt_3_1_io_update_hist_REG => [:tt_3_1, :io_update_hist]
  port :tt_3_1_io_update_u_mask_0_REG => [:tt_3_1, :io_update_u_mask_0]
  port :tt_3_1_io_update_u_mask_1_REG => [:tt_3_1, :io_update_u_mask_1]
  port :tt_3_1_io_update_u_mask_2_REG => [:tt_3_1, :io_update_u_mask_2]
  port :tt_3_1_io_update_u_mask_3_REG => [:tt_3_1, :io_update_u_mask_3]
  port :tt_3_1_io_update_u_0_REG => [:tt_3_1, :io_update_u_0]
  port :tt_3_1_io_update_u_1_REG => [:tt_3_1, :io_update_u_1]
  port :tt_3_1_io_update_u_2_REG => [:tt_3_1, :io_update_u_2]
  port :tt_3_1_io_update_u_3_REG => [:tt_3_1, :io_update_u_3]

  instance :tt_4_1, TageTable4
  port :clock => [:tt_4_1, :clock]
  port :reset => [:tt_4_1, :reset]
  port :t_io_f1_req_valid_REG_4 => [:tt_4_1, :io_f1_req_valid]
  port :t_io_f1_req_pc_REG_4 => [:tt_4_1, :io_f1_req_pc]
  port :io_f1_ghist => [:tt_4_1, :io_f1_req_ghist]
  port [:tt_4_1, :io_f3_resp_0_valid] => :_tt_4_1_io_f3_resp_0_valid
  port [:tt_4_1, :io_f3_resp_0_bits_ctr] => :_tt_4_1_io_f3_resp_0_bits_ctr
  port [:tt_4_1, :io_f3_resp_0_bits_u] => :_tt_4_1_io_f3_resp_0_bits_u
  port [:tt_4_1, :io_f3_resp_1_valid] => :_tt_4_1_io_f3_resp_1_valid
  port [:tt_4_1, :io_f3_resp_1_bits_ctr] => :_tt_4_1_io_f3_resp_1_bits_ctr
  port [:tt_4_1, :io_f3_resp_1_bits_u] => :_tt_4_1_io_f3_resp_1_bits_u
  port [:tt_4_1, :io_f3_resp_2_valid] => :_tt_4_1_io_f3_resp_2_valid
  port [:tt_4_1, :io_f3_resp_2_bits_ctr] => :_tt_4_1_io_f3_resp_2_bits_ctr
  port [:tt_4_1, :io_f3_resp_2_bits_u] => :_tt_4_1_io_f3_resp_2_bits_u
  port [:tt_4_1, :io_f3_resp_3_valid] => :_tt_4_1_io_f3_resp_3_valid
  port [:tt_4_1, :io_f3_resp_3_bits_ctr] => :_tt_4_1_io_f3_resp_3_bits_ctr
  port [:tt_4_1, :io_f3_resp_3_bits_u] => :_tt_4_1_io_f3_resp_3_bits_u
  port :tt_4_1_io_update_mask_0_REG => [:tt_4_1, :io_update_mask_0]
  port :tt_4_1_io_update_mask_1_REG => [:tt_4_1, :io_update_mask_1]
  port :tt_4_1_io_update_mask_2_REG => [:tt_4_1, :io_update_mask_2]
  port :tt_4_1_io_update_mask_3_REG => [:tt_4_1, :io_update_mask_3]
  port :tt_4_1_io_update_taken_0_REG => [:tt_4_1, :io_update_taken_0]
  port :tt_4_1_io_update_taken_1_REG => [:tt_4_1, :io_update_taken_1]
  port :tt_4_1_io_update_taken_2_REG => [:tt_4_1, :io_update_taken_2]
  port :tt_4_1_io_update_taken_3_REG => [:tt_4_1, :io_update_taken_3]
  port :tt_4_1_io_update_alloc_0_REG => [:tt_4_1, :io_update_alloc_0]
  port :tt_4_1_io_update_alloc_1_REG => [:tt_4_1, :io_update_alloc_1]
  port :tt_4_1_io_update_alloc_2_REG => [:tt_4_1, :io_update_alloc_2]
  port :tt_4_1_io_update_alloc_3_REG => [:tt_4_1, :io_update_alloc_3]
  port :tt_4_1_io_update_old_ctr_0_REG => [:tt_4_1, :io_update_old_ctr_0]
  port :tt_4_1_io_update_old_ctr_1_REG => [:tt_4_1, :io_update_old_ctr_1]
  port :tt_4_1_io_update_old_ctr_2_REG => [:tt_4_1, :io_update_old_ctr_2]
  port :tt_4_1_io_update_old_ctr_3_REG => [:tt_4_1, :io_update_old_ctr_3]
  port :tt_4_1_io_update_pc_REG => [:tt_4_1, :io_update_pc]
  port :tt_4_1_io_update_hist_REG => [:tt_4_1, :io_update_hist]
  port :tt_4_1_io_update_u_mask_0_REG => [:tt_4_1, :io_update_u_mask_0]
  port :tt_4_1_io_update_u_mask_1_REG => [:tt_4_1, :io_update_u_mask_1]
  port :tt_4_1_io_update_u_mask_2_REG => [:tt_4_1, :io_update_u_mask_2]
  port :tt_4_1_io_update_u_mask_3_REG => [:tt_4_1, :io_update_u_mask_3]
  port :tt_4_1_io_update_u_0_REG => [:tt_4_1, :io_update_u_0]
  port :tt_4_1_io_update_u_1_REG => [:tt_4_1, :io_update_u_1]
  port :tt_4_1_io_update_u_2_REG => [:tt_4_1, :io_update_u_2]
  port :tt_4_1_io_update_u_3_REG => [:tt_4_1, :io_update_u_3]

  instance :tt_5_1, TageTable5
  port :clock => [:tt_5_1, :clock]
  port :reset => [:tt_5_1, :reset]
  port :t_io_f1_req_valid_REG_5 => [:tt_5_1, :io_f1_req_valid]
  port :t_io_f1_req_pc_REG_5 => [:tt_5_1, :io_f1_req_pc]
  port :io_f1_ghist => [:tt_5_1, :io_f1_req_ghist]
  port [:tt_5_1, :io_f3_resp_0_valid] => :_tt_5_1_io_f3_resp_0_valid
  port [:tt_5_1, :io_f3_resp_0_bits_ctr] => :_tt_5_1_io_f3_resp_0_bits_ctr
  port [:tt_5_1, :io_f3_resp_0_bits_u] => :_tt_5_1_io_f3_resp_0_bits_u
  port [:tt_5_1, :io_f3_resp_1_valid] => :_tt_5_1_io_f3_resp_1_valid
  port [:tt_5_1, :io_f3_resp_1_bits_ctr] => :_tt_5_1_io_f3_resp_1_bits_ctr
  port [:tt_5_1, :io_f3_resp_1_bits_u] => :_tt_5_1_io_f3_resp_1_bits_u
  port [:tt_5_1, :io_f3_resp_2_valid] => :_tt_5_1_io_f3_resp_2_valid
  port [:tt_5_1, :io_f3_resp_2_bits_ctr] => :_tt_5_1_io_f3_resp_2_bits_ctr
  port [:tt_5_1, :io_f3_resp_2_bits_u] => :_tt_5_1_io_f3_resp_2_bits_u
  port [:tt_5_1, :io_f3_resp_3_valid] => :_tt_5_1_io_f3_resp_3_valid
  port [:tt_5_1, :io_f3_resp_3_bits_ctr] => :_tt_5_1_io_f3_resp_3_bits_ctr
  port [:tt_5_1, :io_f3_resp_3_bits_u] => :_tt_5_1_io_f3_resp_3_bits_u
  port :tt_5_1_io_update_mask_0_REG => [:tt_5_1, :io_update_mask_0]
  port :tt_5_1_io_update_mask_1_REG => [:tt_5_1, :io_update_mask_1]
  port :tt_5_1_io_update_mask_2_REG => [:tt_5_1, :io_update_mask_2]
  port :tt_5_1_io_update_mask_3_REG => [:tt_5_1, :io_update_mask_3]
  port :tt_5_1_io_update_taken_0_REG => [:tt_5_1, :io_update_taken_0]
  port :tt_5_1_io_update_taken_1_REG => [:tt_5_1, :io_update_taken_1]
  port :tt_5_1_io_update_taken_2_REG => [:tt_5_1, :io_update_taken_2]
  port :tt_5_1_io_update_taken_3_REG => [:tt_5_1, :io_update_taken_3]
  port :tt_5_1_io_update_alloc_0_REG => [:tt_5_1, :io_update_alloc_0]
  port :tt_5_1_io_update_alloc_1_REG => [:tt_5_1, :io_update_alloc_1]
  port :tt_5_1_io_update_alloc_2_REG => [:tt_5_1, :io_update_alloc_2]
  port :tt_5_1_io_update_alloc_3_REG => [:tt_5_1, :io_update_alloc_3]
  port :tt_5_1_io_update_old_ctr_0_REG => [:tt_5_1, :io_update_old_ctr_0]
  port :tt_5_1_io_update_old_ctr_1_REG => [:tt_5_1, :io_update_old_ctr_1]
  port :tt_5_1_io_update_old_ctr_2_REG => [:tt_5_1, :io_update_old_ctr_2]
  port :tt_5_1_io_update_old_ctr_3_REG => [:tt_5_1, :io_update_old_ctr_3]
  port :tt_5_1_io_update_pc_REG => [:tt_5_1, :io_update_pc]
  port :tt_5_1_io_update_hist_REG => [:tt_5_1, :io_update_hist]
  port :tt_5_1_io_update_u_mask_0_REG => [:tt_5_1, :io_update_u_mask_0]
  port :tt_5_1_io_update_u_mask_1_REG => [:tt_5_1, :io_update_u_mask_1]
  port :tt_5_1_io_update_u_mask_2_REG => [:tt_5_1, :io_update_u_mask_2]
  port :tt_5_1_io_update_u_mask_3_REG => [:tt_5_1, :io_update_u_mask_3]
  port :tt_5_1_io_update_u_0_REG => [:tt_5_1, :io_update_u_0]
  port :tt_5_1_io_update_u_1_REG => [:tt_5_1, :io_update_u_1]
  port :tt_5_1_io_update_u_2_REG => [:tt_5_1, :io_update_u_2]
  port :tt_5_1_io_update_u_3_REG => [:tt_5_1, :io_update_u_3]

  instance :alloc_lfsr_prng, MaxPeriodFibonacciLfsr3
  port :clock => [:alloc_lfsr_prng, :clock]
  port :reset => [:alloc_lfsr_prng, :reset]
  port [:alloc_lfsr_prng, :io_out_0] => :_alloc_lfsr_prng_io_out_0
  port [:alloc_lfsr_prng, :io_out_1] => :_alloc_lfsr_prng_io_out_1
  port [:alloc_lfsr_prng, :io_out_2] => :_alloc_lfsr_prng_io_out_2
  port [:alloc_lfsr_prng, :io_out_3] => :_alloc_lfsr_prng_io_out_3
  port [:alloc_lfsr_prng, :io_out_4] => :_alloc_lfsr_prng_io_out_4
  port [:alloc_lfsr_prng, :io_out_5] => :_alloc_lfsr_prng_io_out_5

  instance :alloc_lfsr_prng_1, MaxPeriodFibonacciLfsr3
  port :clock => [:alloc_lfsr_prng_1, :clock]
  port :reset => [:alloc_lfsr_prng_1, :reset]
  port [:alloc_lfsr_prng_1, :io_out_0] => :_alloc_lfsr_prng_1_io_out_0
  port [:alloc_lfsr_prng_1, :io_out_1] => :_alloc_lfsr_prng_1_io_out_1
  port [:alloc_lfsr_prng_1, :io_out_2] => :_alloc_lfsr_prng_1_io_out_2
  port [:alloc_lfsr_prng_1, :io_out_3] => :_alloc_lfsr_prng_1_io_out_3
  port [:alloc_lfsr_prng_1, :io_out_4] => :_alloc_lfsr_prng_1_io_out_4
  port [:alloc_lfsr_prng_1, :io_out_5] => :_alloc_lfsr_prng_1_io_out_5

  instance :alloc_lfsr_prng_2, MaxPeriodFibonacciLfsr3
  port :clock => [:alloc_lfsr_prng_2, :clock]
  port :reset => [:alloc_lfsr_prng_2, :reset]
  port [:alloc_lfsr_prng_2, :io_out_0] => :_alloc_lfsr_prng_2_io_out_0
  port [:alloc_lfsr_prng_2, :io_out_1] => :_alloc_lfsr_prng_2_io_out_1
  port [:alloc_lfsr_prng_2, :io_out_2] => :_alloc_lfsr_prng_2_io_out_2
  port [:alloc_lfsr_prng_2, :io_out_3] => :_alloc_lfsr_prng_2_io_out_3
  port [:alloc_lfsr_prng_2, :io_out_4] => :_alloc_lfsr_prng_2_io_out_4
  port [:alloc_lfsr_prng_2, :io_out_5] => :_alloc_lfsr_prng_2_io_out_5

  instance :alloc_lfsr_prng_3, MaxPeriodFibonacciLfsr3
  port :clock => [:alloc_lfsr_prng_3, :clock]
  port :reset => [:alloc_lfsr_prng_3, :reset]
  port [:alloc_lfsr_prng_3, :io_out_0] => :_alloc_lfsr_prng_3_io_out_0
  port [:alloc_lfsr_prng_3, :io_out_1] => :_alloc_lfsr_prng_3_io_out_1
  port [:alloc_lfsr_prng_3, :io_out_2] => :_alloc_lfsr_prng_3_io_out_2
  port [:alloc_lfsr_prng_3, :io_out_3] => :_alloc_lfsr_prng_3_io_out_3
  port [:alloc_lfsr_prng_3, :io_out_4] => :_alloc_lfsr_prng_3_io_out_4
  port [:alloc_lfsr_prng_3, :io_out_5] => :_alloc_lfsr_prng_3_io_out_5

  sequential clock: :clock do
    s1_update_valid <= io_update_valid
    s1_update_bits_is_mispredict_update <= io_update_bits_is_mispredict_update
    s1_update_bits_is_repair_update <= io_update_bits_is_repair_update
    s1_update_bits_btb_mispredicts <= io_update_bits_btb_mispredicts
    s1_update_bits_pc <= io_update_bits_pc
    s1_update_bits_br_mask <= io_update_bits_br_mask
    s1_update_bits_cfi_idx_valid <= io_update_bits_cfi_idx_valid
    s1_update_bits_cfi_idx_bits <= io_update_bits_cfi_idx_bits
    s1_update_bits_cfi_taken <= io_update_bits_cfi_taken
    s1_update_bits_cfi_mispredicted <= io_update_bits_cfi_mispredicted
    s1_update_bits_ghist <= io_update_bits_ghist
    s1_update_bits_meta <= io_update_bits_meta
    t_io_f1_req_valid_REG <= io_f0_valid
    t_io_f1_req_pc_REG <= io_f0_pc
    t_io_f1_req_valid_REG_1 <= io_f0_valid
    t_io_f1_req_pc_REG_1 <= io_f0_pc
    t_io_f1_req_valid_REG_2 <= io_f0_valid
    t_io_f1_req_pc_REG_2 <= io_f0_pc
    t_io_f1_req_valid_REG_3 <= io_f0_valid
    t_io_f1_req_pc_REG_3 <= io_f0_pc
    t_io_f1_req_valid_REG_4 <= io_f0_valid
    t_io_f1_req_pc_REG_4 <= io_f0_pc
    t_io_f1_req_valid_REG_5 <= io_f0_valid
    t_io_f1_req_pc_REG_5 <= io_f0_pc
    tt_0_1_io_update_mask_0_REG <= (_GEN_91 | _GEN_57)
    tt_0_1_io_update_taken_0_REG <= ((_GEN_91 | _GEN_145) & s1_update_bits_cfi_taken)
    tt_0_1_io_update_alloc_0_REG <= (_GEN_149 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    tt_0_1_io_update_old_ctr_0_REG <= s1_update_bits_meta[18..16]
    tt_0_1_io_update_u_mask_0_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_90 | _GEN_57), (_GEN_163 | _GEN_57)), _GEN_57)
    tt_0_1_io_update_u_0_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_90, _GEN_163)), lit(0, width: 2), new_u)
    tt_0_1_io_update_mask_1_REG <= (_GEN_94 | _GEN_64)
    tt_0_1_io_update_taken_1_REG <= ((_GEN_94 | _GEN_146) & s1_update_bits_cfi_taken)
    tt_0_1_io_update_alloc_1_REG <= (_GEN_149 & _GEN_92)
    tt_0_1_io_update_old_ctr_1_REG <= s1_update_bits_meta[21..19]
    tt_0_1_io_update_u_mask_1_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_93 | _GEN_64), (_GEN_164 | _GEN_64)), _GEN_64)
    tt_0_1_io_update_u_1_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_93, _GEN_164)), lit(0, width: 2), new_u_1)
    tt_0_1_io_update_mask_2_REG <= (_GEN_97 | _GEN_71)
    tt_0_1_io_update_taken_2_REG <= ((_GEN_97 | _GEN_147) & s1_update_bits_cfi_taken)
    tt_0_1_io_update_alloc_2_REG <= (_GEN_149 & _GEN_95)
    tt_0_1_io_update_old_ctr_2_REG <= s1_update_bits_meta[24..22]
    tt_0_1_io_update_u_mask_2_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_96 | _GEN_71), (_GEN_165 | _GEN_71)), _GEN_71)
    tt_0_1_io_update_u_2_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_96, _GEN_165)), lit(0, width: 2), new_u_2)
    tt_0_1_io_update_mask_3_REG <= (_GEN_99 | _GEN_78)
    tt_0_1_io_update_taken_3_REG <= ((_GEN_99 | _GEN_148) & s1_update_bits_cfi_taken)
    tt_0_1_io_update_alloc_3_REG <= (_GEN_149 & reduce_and(s1_update_bits_cfi_idx_bits))
    tt_0_1_io_update_old_ctr_3_REG <= s1_update_bits_meta[27..25]
    tt_0_1_io_update_u_mask_3_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_98 | _GEN_78), (_GEN_166 | _GEN_78)), _GEN_78)
    tt_0_1_io_update_u_3_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_98, _GEN_166)), lit(0, width: 2), new_u_3)
    tt_0_1_io_update_pc_REG <= s1_update_bits_pc
    tt_0_1_io_update_hist_REG <= s1_update_bits_ghist
    tt_1_1_io_update_mask_0_REG <= (_GEN_102 | _GEN_58)
    tt_1_1_io_update_taken_0_REG <= ((_GEN_102 | _GEN_145) & s1_update_bits_cfi_taken)
    tt_1_1_io_update_alloc_0_REG <= (_GEN_150 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    tt_1_1_io_update_old_ctr_0_REG <= s1_update_bits_meta[18..16]
    tt_1_1_io_update_u_mask_0_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_101 | _GEN_58), (_GEN_167 | _GEN_58)), _GEN_58)
    tt_1_1_io_update_u_0_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_101, _GEN_167)), lit(0, width: 2), new_u)
    tt_1_1_io_update_mask_1_REG <= (_GEN_104 | _GEN_65)
    tt_1_1_io_update_taken_1_REG <= ((_GEN_104 | _GEN_146) & s1_update_bits_cfi_taken)
    tt_1_1_io_update_alloc_1_REG <= (_GEN_150 & _GEN_92)
    tt_1_1_io_update_old_ctr_1_REG <= s1_update_bits_meta[21..19]
    tt_1_1_io_update_u_mask_1_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_103 | _GEN_65), (_GEN_168 | _GEN_65)), _GEN_65)
    tt_1_1_io_update_u_1_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_103, _GEN_168)), lit(0, width: 2), new_u_1)
    tt_1_1_io_update_mask_2_REG <= (_GEN_106 | _GEN_72)
    tt_1_1_io_update_taken_2_REG <= ((_GEN_106 | _GEN_147) & s1_update_bits_cfi_taken)
    tt_1_1_io_update_alloc_2_REG <= (_GEN_150 & _GEN_95)
    tt_1_1_io_update_old_ctr_2_REG <= s1_update_bits_meta[24..22]
    tt_1_1_io_update_u_mask_2_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_105 | _GEN_72), (_GEN_169 | _GEN_72)), _GEN_72)
    tt_1_1_io_update_u_2_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_105, _GEN_169)), lit(0, width: 2), new_u_2)
    tt_1_1_io_update_mask_3_REG <= (_GEN_108 | _GEN_79)
    tt_1_1_io_update_taken_3_REG <= ((_GEN_108 | _GEN_148) & s1_update_bits_cfi_taken)
    tt_1_1_io_update_alloc_3_REG <= (_GEN_150 & reduce_and(s1_update_bits_cfi_idx_bits))
    tt_1_1_io_update_old_ctr_3_REG <= s1_update_bits_meta[27..25]
    tt_1_1_io_update_u_mask_3_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_107 | _GEN_79), (_GEN_170 | _GEN_79)), _GEN_79)
    tt_1_1_io_update_u_3_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_107, _GEN_170)), lit(0, width: 2), new_u_3)
    tt_1_1_io_update_pc_REG <= s1_update_bits_pc
    tt_1_1_io_update_hist_REG <= s1_update_bits_ghist
    tt_2_1_io_update_mask_0_REG <= (_GEN_111 | _GEN_59)
    tt_2_1_io_update_taken_0_REG <= ((_GEN_111 | _GEN_145) & s1_update_bits_cfi_taken)
    tt_2_1_io_update_alloc_0_REG <= (_GEN_151 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    tt_2_1_io_update_old_ctr_0_REG <= s1_update_bits_meta[18..16]
    tt_2_1_io_update_u_mask_0_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_110 | _GEN_59), (_GEN_171 | _GEN_59)), _GEN_59)
    tt_2_1_io_update_u_0_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_110, _GEN_171)), lit(0, width: 2), new_u)
    tt_2_1_io_update_mask_1_REG <= (_GEN_113 | _GEN_66)
    tt_2_1_io_update_taken_1_REG <= ((_GEN_113 | _GEN_146) & s1_update_bits_cfi_taken)
    tt_2_1_io_update_alloc_1_REG <= (_GEN_151 & _GEN_92)
    tt_2_1_io_update_old_ctr_1_REG <= s1_update_bits_meta[21..19]
    tt_2_1_io_update_u_mask_1_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_112 | _GEN_66), (_GEN_172 | _GEN_66)), _GEN_66)
    tt_2_1_io_update_u_1_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_112, _GEN_172)), lit(0, width: 2), new_u_1)
    tt_2_1_io_update_mask_2_REG <= (_GEN_115 | _GEN_73)
    tt_2_1_io_update_taken_2_REG <= ((_GEN_115 | _GEN_147) & s1_update_bits_cfi_taken)
    tt_2_1_io_update_alloc_2_REG <= (_GEN_151 & _GEN_95)
    tt_2_1_io_update_old_ctr_2_REG <= s1_update_bits_meta[24..22]
    tt_2_1_io_update_u_mask_2_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_114 | _GEN_73), (_GEN_173 | _GEN_73)), _GEN_73)
    tt_2_1_io_update_u_2_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_114, _GEN_173)), lit(0, width: 2), new_u_2)
    tt_2_1_io_update_mask_3_REG <= (_GEN_117 | _GEN_80)
    tt_2_1_io_update_taken_3_REG <= ((_GEN_117 | _GEN_148) & s1_update_bits_cfi_taken)
    tt_2_1_io_update_alloc_3_REG <= (_GEN_151 & reduce_and(s1_update_bits_cfi_idx_bits))
    tt_2_1_io_update_old_ctr_3_REG <= s1_update_bits_meta[27..25]
    tt_2_1_io_update_u_mask_3_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_116 | _GEN_80), (_GEN_174 | _GEN_80)), _GEN_80)
    tt_2_1_io_update_u_3_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_116, _GEN_174)), lit(0, width: 2), new_u_3)
    tt_2_1_io_update_pc_REG <= s1_update_bits_pc
    tt_2_1_io_update_hist_REG <= s1_update_bits_ghist
    tt_3_1_io_update_mask_0_REG <= (_GEN_120 | _GEN_60)
    tt_3_1_io_update_taken_0_REG <= ((_GEN_120 | _GEN_145) & s1_update_bits_cfi_taken)
    tt_3_1_io_update_alloc_0_REG <= (_GEN_152 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    tt_3_1_io_update_old_ctr_0_REG <= s1_update_bits_meta[18..16]
    tt_3_1_io_update_u_mask_0_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_119 | _GEN_60), (_GEN_175 | _GEN_60)), _GEN_60)
    tt_3_1_io_update_u_0_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_119, _GEN_175)), lit(0, width: 2), new_u)
    tt_3_1_io_update_mask_1_REG <= (_GEN_122 | _GEN_67)
    tt_3_1_io_update_taken_1_REG <= ((_GEN_122 | _GEN_146) & s1_update_bits_cfi_taken)
    tt_3_1_io_update_alloc_1_REG <= (_GEN_152 & _GEN_92)
    tt_3_1_io_update_old_ctr_1_REG <= s1_update_bits_meta[21..19]
    tt_3_1_io_update_u_mask_1_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_121 | _GEN_67), (_GEN_176 | _GEN_67)), _GEN_67)
    tt_3_1_io_update_u_1_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_121, _GEN_176)), lit(0, width: 2), new_u_1)
    tt_3_1_io_update_mask_2_REG <= (_GEN_124 | _GEN_74)
    tt_3_1_io_update_taken_2_REG <= ((_GEN_124 | _GEN_147) & s1_update_bits_cfi_taken)
    tt_3_1_io_update_alloc_2_REG <= (_GEN_152 & _GEN_95)
    tt_3_1_io_update_old_ctr_2_REG <= s1_update_bits_meta[24..22]
    tt_3_1_io_update_u_mask_2_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_123 | _GEN_74), (_GEN_177 | _GEN_74)), _GEN_74)
    tt_3_1_io_update_u_2_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_123, _GEN_177)), lit(0, width: 2), new_u_2)
    tt_3_1_io_update_mask_3_REG <= (_GEN_126 | _GEN_81)
    tt_3_1_io_update_taken_3_REG <= ((_GEN_126 | _GEN_148) & s1_update_bits_cfi_taken)
    tt_3_1_io_update_alloc_3_REG <= (_GEN_152 & reduce_and(s1_update_bits_cfi_idx_bits))
    tt_3_1_io_update_old_ctr_3_REG <= s1_update_bits_meta[27..25]
    tt_3_1_io_update_u_mask_3_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_125 | _GEN_81), (_GEN_178 | _GEN_81)), _GEN_81)
    tt_3_1_io_update_u_3_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_125, _GEN_178)), lit(0, width: 2), new_u_3)
    tt_3_1_io_update_pc_REG <= s1_update_bits_pc
    tt_3_1_io_update_hist_REG <= s1_update_bits_ghist
    tt_4_1_io_update_mask_0_REG <= (_GEN_129 | _GEN_61)
    tt_4_1_io_update_taken_0_REG <= ((_GEN_129 | _GEN_145) & s1_update_bits_cfi_taken)
    tt_4_1_io_update_alloc_0_REG <= (_GEN_153 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    tt_4_1_io_update_old_ctr_0_REG <= s1_update_bits_meta[18..16]
    tt_4_1_io_update_u_mask_0_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_128 | _GEN_61), (_GEN_179 | _GEN_61)), _GEN_61)
    tt_4_1_io_update_u_0_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_128, _GEN_179)), lit(0, width: 2), new_u)
    tt_4_1_io_update_mask_1_REG <= (_GEN_131 | _GEN_68)
    tt_4_1_io_update_taken_1_REG <= ((_GEN_131 | _GEN_146) & s1_update_bits_cfi_taken)
    tt_4_1_io_update_alloc_1_REG <= (_GEN_153 & _GEN_92)
    tt_4_1_io_update_old_ctr_1_REG <= s1_update_bits_meta[21..19]
    tt_4_1_io_update_u_mask_1_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_130 | _GEN_68), (_GEN_180 | _GEN_68)), _GEN_68)
    tt_4_1_io_update_u_1_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_130, _GEN_180)), lit(0, width: 2), new_u_1)
    tt_4_1_io_update_mask_2_REG <= (_GEN_133 | _GEN_75)
    tt_4_1_io_update_taken_2_REG <= ((_GEN_133 | _GEN_147) & s1_update_bits_cfi_taken)
    tt_4_1_io_update_alloc_2_REG <= (_GEN_153 & _GEN_95)
    tt_4_1_io_update_old_ctr_2_REG <= s1_update_bits_meta[24..22]
    tt_4_1_io_update_u_mask_2_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_132 | _GEN_75), (_GEN_181 | _GEN_75)), _GEN_75)
    tt_4_1_io_update_u_2_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_132, _GEN_181)), lit(0, width: 2), new_u_2)
    tt_4_1_io_update_mask_3_REG <= (_GEN_135 | _GEN_82)
    tt_4_1_io_update_taken_3_REG <= ((_GEN_135 | _GEN_148) & s1_update_bits_cfi_taken)
    tt_4_1_io_update_alloc_3_REG <= (_GEN_153 & reduce_and(s1_update_bits_cfi_idx_bits))
    tt_4_1_io_update_old_ctr_3_REG <= s1_update_bits_meta[27..25]
    tt_4_1_io_update_u_mask_3_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_134 | _GEN_82), (_GEN_182 | _GEN_82)), _GEN_82)
    tt_4_1_io_update_u_3_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_134, _GEN_182)), lit(0, width: 2), new_u_3)
    tt_4_1_io_update_pc_REG <= s1_update_bits_pc
    tt_4_1_io_update_hist_REG <= s1_update_bits_ghist
    tt_5_1_io_update_mask_0_REG <= (_GEN_138 | _GEN_62)
    tt_5_1_io_update_taken_0_REG <= ((_GEN_138 | _GEN_145) & s1_update_bits_cfi_taken)
    tt_5_1_io_update_alloc_0_REG <= (_GEN_154 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    tt_5_1_io_update_old_ctr_0_REG <= s1_update_bits_meta[18..16]
    tt_5_1_io_update_u_mask_0_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_137 | _GEN_62), (_GEN_183 | _GEN_62)), _GEN_62)
    tt_5_1_io_update_u_0_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_137, _GEN_183)), lit(0, width: 2), new_u)
    tt_5_1_io_update_mask_1_REG <= (_GEN_140 | _GEN_69)
    tt_5_1_io_update_taken_1_REG <= ((_GEN_140 | _GEN_146) & s1_update_bits_cfi_taken)
    tt_5_1_io_update_alloc_1_REG <= (_GEN_154 & _GEN_92)
    tt_5_1_io_update_old_ctr_1_REG <= s1_update_bits_meta[21..19]
    tt_5_1_io_update_u_mask_1_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_139 | _GEN_69), (_GEN_184 | _GEN_69)), _GEN_69)
    tt_5_1_io_update_u_1_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_139, _GEN_184)), lit(0, width: 2), new_u_1)
    tt_5_1_io_update_mask_2_REG <= (_GEN_142 | _GEN_76)
    tt_5_1_io_update_taken_2_REG <= ((_GEN_142 | _GEN_147) & s1_update_bits_cfi_taken)
    tt_5_1_io_update_alloc_2_REG <= (_GEN_154 & _GEN_95)
    tt_5_1_io_update_old_ctr_2_REG <= s1_update_bits_meta[24..22]
    tt_5_1_io_update_u_mask_2_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_141 | _GEN_76), (_GEN_185 | _GEN_76)), _GEN_76)
    tt_5_1_io_update_u_2_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_141, _GEN_185)), lit(0, width: 2), new_u_2)
    tt_5_1_io_update_mask_3_REG <= (_GEN_144 | _GEN_83)
    tt_5_1_io_update_taken_3_REG <= ((_GEN_144 | _GEN_148) & s1_update_bits_cfi_taken)
    tt_5_1_io_update_alloc_3_REG <= (_GEN_154 & reduce_and(s1_update_bits_cfi_idx_bits))
    tt_5_1_io_update_old_ctr_3_REG <= s1_update_bits_meta[27..25]
    tt_5_1_io_update_u_mask_3_REG <= mux(_GEN_84, mux(_GEN_86, (_GEN_143 | _GEN_83), (_GEN_186 | _GEN_83)), _GEN_83)
    tt_5_1_io_update_u_3_REG <= mux((_GEN_84 & mux(_GEN_86, _GEN_143, _GEN_186)), lit(0, width: 2), new_u_3)
    tt_5_1_io_update_pc_REG <= s1_update_bits_pc
    tt_5_1_io_update_hist_REG <= s1_update_bits_ghist
  end

  behavior do
    _GEN <= mux(_tt_0_1_io_f3_resp_0_valid, _tt_0_1_io_f3_resp_0_bits_ctr[2], io_resp_in_0_f3_0_taken)
    _GEN_0 <= mux(_tt_1_1_io_f3_resp_0_valid, _tt_1_1_io_f3_resp_0_bits_ctr[2], _GEN)
    _GEN_1 <= mux(_tt_2_1_io_f3_resp_0_valid, _tt_2_1_io_f3_resp_0_bits_ctr[2], _GEN_0)
    _GEN_2 <= mux(_tt_3_1_io_f3_resp_0_valid, _tt_3_1_io_f3_resp_0_bits_ctr[2], _GEN_1)
    _GEN_3 <= mux(_tt_4_1_io_f3_resp_0_valid, _tt_4_1_io_f3_resp_0_bits_ctr[2], _GEN_2)
    _io_resp_f3_0_taken_0_1 = ((_tt_5_1_io_f3_resp_0_bits_ctr == lit(3, width: 3)) | (_tt_5_1_io_f3_resp_0_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_0_taken_0_2 = ((_tt_4_1_io_f3_resp_0_bits_ctr == lit(3, width: 3)) | (_tt_4_1_io_f3_resp_0_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_0_taken_0_3 = ((_tt_3_1_io_f3_resp_0_bits_ctr == lit(3, width: 3)) | (_tt_3_1_io_f3_resp_0_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_0_taken_0_4 = ((_tt_2_1_io_f3_resp_0_bits_ctr == lit(3, width: 3)) | (_tt_2_1_io_f3_resp_0_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_0_taken_0_5 = ((_tt_1_1_io_f3_resp_0_bits_ctr == lit(3, width: 3)) | (_tt_1_1_io_f3_resp_0_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_0_taken_0_6 = (((~_tt_0_1_io_f3_resp_0_valid) | (_tt_0_1_io_f3_resp_0_bits_ctr == lit(3, width: 3))) | (_tt_0_1_io_f3_resp_0_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_0_taken_0_7 = mux(_tt_1_1_io_f3_resp_0_valid, mux(_io_resp_f3_0_taken_0_5, _GEN, _tt_1_1_io_f3_resp_0_bits_ctr[2]), mux(_io_resp_f3_0_taken_0_6, io_resp_in_0_f3_0_taken, _tt_0_1_io_f3_resp_0_bits_ctr[2]))
    _io_resp_f3_0_taken_0_8 = mux(_tt_2_1_io_f3_resp_0_valid, mux(_io_resp_f3_0_taken_0_4, _GEN_0, _tt_2_1_io_f3_resp_0_bits_ctr[2]), _io_resp_f3_0_taken_0_7)
    _io_resp_f3_0_taken_0_9 = mux(_tt_3_1_io_f3_resp_0_valid, mux(_io_resp_f3_0_taken_0_3, _GEN_1, _tt_3_1_io_f3_resp_0_bits_ctr[2]), _io_resp_f3_0_taken_0_8)
    _io_resp_f3_0_taken_0_10 = mux(_tt_4_1_io_f3_resp_0_valid, mux(_io_resp_f3_0_taken_0_2, _GEN_2, _tt_4_1_io_f3_resp_0_bits_ctr[2]), _io_resp_f3_0_taken_0_9)
    io_resp_f3_0_taken_0 <= mux(_tt_5_1_io_f3_resp_0_valid, mux(_io_resp_f3_0_taken_0_1, _GEN_3, _tt_5_1_io_f3_resp_0_bits_ctr[2]), _io_resp_f3_0_taken_0_10)
    _f3_meta_provider_0_valid_11 = (((_tt_0_1_io_f3_resp_0_valid | _tt_1_1_io_f3_resp_0_valid) | _tt_2_1_io_f3_resp_0_valid) | _tt_3_1_io_f3_resp_0_valid)
    f3_meta_provider_0_valid <= ((_f3_meta_provider_0_valid_11 | _tt_4_1_io_f3_resp_0_valid) | _tt_5_1_io_f3_resp_0_valid)
    _f3_meta_provider_0_bits_12 = mux(_tt_2_1_io_f3_resp_0_valid, lit(2, width: 2), cat(lit(0, width: 1), _tt_1_1_io_f3_resp_0_valid))
    _f3_meta_provider_0_bits_13 = cat(
      lit(0, width: 1),
      mux(_tt_3_1_io_f3_resp_0_valid, lit(3, width: 2), _f3_meta_provider_0_bits_12)
    )
    f3_meta_provider_0_bits <= mux(_tt_5_1_io_f3_resp_0_valid, lit(5, width: 3), mux(_tt_4_1_io_f3_resp_0_valid, lit(4, width: 3), _f3_meta_provider_0_bits_13))
    _GEN_4 <= cat(
      _tt_0_1_io_f3_resp_0_bits_ctr, _tt_0_1_io_f3_resp_0_bits_ctr, _tt_5_1_io_f3_resp_0_bits_ctr,
      _tt_4_1_io_f3_resp_0_bits_ctr, _tt_3_1_io_f3_resp_0_bits_ctr, _tt_2_1_io_f3_resp_0_bits_ctr,
      _tt_1_1_io_f3_resp_0_bits_ctr, _tt_0_1_io_f3_resp_0_bits_ctr
    )
    _GEN_5 <= cat(
      _tt_0_1_io_f3_resp_0_bits_u, _tt_0_1_io_f3_resp_0_bits_u, _tt_5_1_io_f3_resp_0_bits_u,
      _tt_4_1_io_f3_resp_0_bits_u, _tt_3_1_io_f3_resp_0_bits_u, _tt_2_1_io_f3_resp_0_bits_u,
      _tt_1_1_io_f3_resp_0_bits_u, _tt_0_1_io_f3_resp_0_bits_u
    )
    _allocatable_slots_T_20 <= (lit(1, width: 8) << f3_meta_provider_0_bits)
    _GEN_6 <= ((_allocatable_slots_T_20[5..0] | _allocatable_slots_T_20[6..1]) | _allocatable_slots_T_20[7..2])
    _GEN_7 <= (_GEN_6[4..0] | _allocatable_slots_T_20[7..3])
    _GEN_8 <= (_GEN_7[3..0] | _allocatable_slots_T_20[7..4])
    _GEN_9 <= (_GEN_8[2..0] | _allocatable_slots_T_20[7..5])
    _GEN_10 <= (_GEN_9[1..0] | _allocatable_slots_T_20[7..6])
    __gen_11_14 = cat(
      _GEN_6[5], _GEN_7[4], _GEN_8[3], _GEN_9[2], _GEN_10[1],
      (_GEN_10[0] | reduce_and(f3_meta_provider_0_bits))
    )
    __gen_11_15 = cat(
      ((~_tt_5_1_io_f3_resp_0_valid) & (_tt_5_1_io_f3_resp_0_bits_u == lit(0, width: 2))),
      ((~_tt_4_1_io_f3_resp_0_valid) & (_tt_4_1_io_f3_resp_0_bits_u == lit(0, width: 2))),
      ((~_tt_3_1_io_f3_resp_0_valid) & (_tt_3_1_io_f3_resp_0_bits_u == lit(0, width: 2))),
      ((~_tt_2_1_io_f3_resp_0_valid) & (_tt_2_1_io_f3_resp_0_bits_u == lit(0, width: 2))),
      ((~_tt_1_1_io_f3_resp_0_valid) & (_tt_1_1_io_f3_resp_0_bits_u == lit(0, width: 2))),
      ((~_tt_0_1_io_f3_resp_0_valid) & (_tt_0_1_io_f3_resp_0_bits_u == lit(0, width: 2)))
    )
    _GEN_11 <= ((~(__gen_11_14 & f3_meta_provider_0_valid.replicate(6))) & __gen_11_15)
    __gen_12_16 = cat(
      _alloc_lfsr_prng_io_out_5, _alloc_lfsr_prng_io_out_4, _alloc_lfsr_prng_io_out_3,
      _alloc_lfsr_prng_io_out_2, _alloc_lfsr_prng_io_out_1, _alloc_lfsr_prng_io_out_0
    )
    _GEN_12 <= (_GEN_11 & __gen_12_16)
    _masked_entry_17 = mux(_GEN_12[3], lit(3, width: 3), mux(_GEN_12[4], lit(4, width: 3), cat(lit(1, width: 1), (~_GEN_12[5]), lit(1, width: 1))))
    masked_entry <= mux(_GEN_12[0], lit(0, width: 3), mux(_GEN_12[1], lit(1, width: 3), mux(_GEN_12[2], lit(2, width: 3), _masked_entry_17)))
    _alloc_entry_T <= (cat(lit(0, width: 2), _GEN_11) >> masked_entry)
    _GEN_13 <= mux(_tt_0_1_io_f3_resp_1_valid, _tt_0_1_io_f3_resp_1_bits_ctr[2], io_resp_in_0_f3_1_taken)
    _GEN_14 <= mux(_tt_1_1_io_f3_resp_1_valid, _tt_1_1_io_f3_resp_1_bits_ctr[2], _GEN_13)
    _GEN_15 <= mux(_tt_2_1_io_f3_resp_1_valid, _tt_2_1_io_f3_resp_1_bits_ctr[2], _GEN_14)
    _GEN_16 <= mux(_tt_3_1_io_f3_resp_1_valid, _tt_3_1_io_f3_resp_1_bits_ctr[2], _GEN_15)
    _GEN_17 <= mux(_tt_4_1_io_f3_resp_1_valid, _tt_4_1_io_f3_resp_1_bits_ctr[2], _GEN_16)
    _io_resp_f3_1_taken_0_18 = ((_tt_5_1_io_f3_resp_1_bits_ctr == lit(3, width: 3)) | (_tt_5_1_io_f3_resp_1_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_1_taken_0_19 = ((_tt_4_1_io_f3_resp_1_bits_ctr == lit(3, width: 3)) | (_tt_4_1_io_f3_resp_1_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_1_taken_0_20 = ((_tt_3_1_io_f3_resp_1_bits_ctr == lit(3, width: 3)) | (_tt_3_1_io_f3_resp_1_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_1_taken_0_21 = ((_tt_2_1_io_f3_resp_1_bits_ctr == lit(3, width: 3)) | (_tt_2_1_io_f3_resp_1_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_1_taken_0_22 = ((_tt_1_1_io_f3_resp_1_bits_ctr == lit(3, width: 3)) | (_tt_1_1_io_f3_resp_1_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_1_taken_0_23 = (((~_tt_0_1_io_f3_resp_1_valid) | (_tt_0_1_io_f3_resp_1_bits_ctr == lit(3, width: 3))) | (_tt_0_1_io_f3_resp_1_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_1_taken_0_24 = mux(_tt_1_1_io_f3_resp_1_valid, mux(_io_resp_f3_1_taken_0_22, _GEN_13, _tt_1_1_io_f3_resp_1_bits_ctr[2]), mux(_io_resp_f3_1_taken_0_23, io_resp_in_0_f3_1_taken, _tt_0_1_io_f3_resp_1_bits_ctr[2]))
    _io_resp_f3_1_taken_0_25 = mux(_tt_2_1_io_f3_resp_1_valid, mux(_io_resp_f3_1_taken_0_21, _GEN_14, _tt_2_1_io_f3_resp_1_bits_ctr[2]), _io_resp_f3_1_taken_0_24)
    _io_resp_f3_1_taken_0_26 = mux(_tt_3_1_io_f3_resp_1_valid, mux(_io_resp_f3_1_taken_0_20, _GEN_15, _tt_3_1_io_f3_resp_1_bits_ctr[2]), _io_resp_f3_1_taken_0_25)
    _io_resp_f3_1_taken_0_27 = mux(_tt_4_1_io_f3_resp_1_valid, mux(_io_resp_f3_1_taken_0_19, _GEN_16, _tt_4_1_io_f3_resp_1_bits_ctr[2]), _io_resp_f3_1_taken_0_26)
    io_resp_f3_1_taken_0 <= mux(_tt_5_1_io_f3_resp_1_valid, mux(_io_resp_f3_1_taken_0_18, _GEN_17, _tt_5_1_io_f3_resp_1_bits_ctr[2]), _io_resp_f3_1_taken_0_27)
    _f3_meta_provider_1_valid_28 = (((_tt_0_1_io_f3_resp_1_valid | _tt_1_1_io_f3_resp_1_valid) | _tt_2_1_io_f3_resp_1_valid) | _tt_3_1_io_f3_resp_1_valid)
    f3_meta_provider_1_valid <= ((_f3_meta_provider_1_valid_28 | _tt_4_1_io_f3_resp_1_valid) | _tt_5_1_io_f3_resp_1_valid)
    _f3_meta_provider_1_bits_29 = mux(_tt_2_1_io_f3_resp_1_valid, lit(2, width: 2), cat(lit(0, width: 1), _tt_1_1_io_f3_resp_1_valid))
    _f3_meta_provider_1_bits_30 = cat(
      lit(0, width: 1),
      mux(_tt_3_1_io_f3_resp_1_valid, lit(3, width: 2), _f3_meta_provider_1_bits_29)
    )
    f3_meta_provider_1_bits <= mux(_tt_5_1_io_f3_resp_1_valid, lit(5, width: 3), mux(_tt_4_1_io_f3_resp_1_valid, lit(4, width: 3), _f3_meta_provider_1_bits_30))
    _GEN_18 <= cat(
      _tt_0_1_io_f3_resp_1_bits_ctr, _tt_0_1_io_f3_resp_1_bits_ctr, _tt_5_1_io_f3_resp_1_bits_ctr,
      _tt_4_1_io_f3_resp_1_bits_ctr, _tt_3_1_io_f3_resp_1_bits_ctr, _tt_2_1_io_f3_resp_1_bits_ctr,
      _tt_1_1_io_f3_resp_1_bits_ctr, _tt_0_1_io_f3_resp_1_bits_ctr
    )
    _GEN_19 <= cat(
      _tt_0_1_io_f3_resp_1_bits_u, _tt_0_1_io_f3_resp_1_bits_u, _tt_5_1_io_f3_resp_1_bits_u,
      _tt_4_1_io_f3_resp_1_bits_u, _tt_3_1_io_f3_resp_1_bits_u, _tt_2_1_io_f3_resp_1_bits_u,
      _tt_1_1_io_f3_resp_1_bits_u, _tt_0_1_io_f3_resp_1_bits_u
    )
    _allocatable_slots_T_58 <= (lit(1, width: 8) << f3_meta_provider_1_bits)
    _GEN_20 <= ((_allocatable_slots_T_58[5..0] | _allocatable_slots_T_58[6..1]) | _allocatable_slots_T_58[7..2])
    _GEN_21 <= (_GEN_20[4..0] | _allocatable_slots_T_58[7..3])
    _GEN_22 <= (_GEN_21[3..0] | _allocatable_slots_T_58[7..4])
    _GEN_23 <= (_GEN_22[2..0] | _allocatable_slots_T_58[7..5])
    _GEN_24 <= (_GEN_23[1..0] | _allocatable_slots_T_58[7..6])
    __gen_25_31 = cat(
      _GEN_20[5], _GEN_21[4], _GEN_22[3], _GEN_23[2], _GEN_24[1],
      (_GEN_24[0] | reduce_and(f3_meta_provider_1_bits))
    )
    __gen_25_32 = cat(
      ((~_tt_5_1_io_f3_resp_1_valid) & (_tt_5_1_io_f3_resp_1_bits_u == lit(0, width: 2))),
      ((~_tt_4_1_io_f3_resp_1_valid) & (_tt_4_1_io_f3_resp_1_bits_u == lit(0, width: 2))),
      ((~_tt_3_1_io_f3_resp_1_valid) & (_tt_3_1_io_f3_resp_1_bits_u == lit(0, width: 2))),
      ((~_tt_2_1_io_f3_resp_1_valid) & (_tt_2_1_io_f3_resp_1_bits_u == lit(0, width: 2))),
      ((~_tt_1_1_io_f3_resp_1_valid) & (_tt_1_1_io_f3_resp_1_bits_u == lit(0, width: 2))),
      ((~_tt_0_1_io_f3_resp_1_valid) & (_tt_0_1_io_f3_resp_1_bits_u == lit(0, width: 2)))
    )
    _GEN_25 <= ((~(__gen_25_31 & f3_meta_provider_1_valid.replicate(6))) & __gen_25_32)
    __gen_26_33 = cat(
      _alloc_lfsr_prng_1_io_out_5, _alloc_lfsr_prng_1_io_out_4, _alloc_lfsr_prng_1_io_out_3,
      _alloc_lfsr_prng_1_io_out_2, _alloc_lfsr_prng_1_io_out_1, _alloc_lfsr_prng_1_io_out_0
    )
    _GEN_26 <= (_GEN_25 & __gen_26_33)
    _masked_entry_1_34 = mux(_GEN_26[3], lit(3, width: 3), mux(_GEN_26[4], lit(4, width: 3), cat(lit(1, width: 1), (~_GEN_26[5]), lit(1, width: 1))))
    masked_entry_1 <= mux(_GEN_26[0], lit(0, width: 3), mux(_GEN_26[1], lit(1, width: 3), mux(_GEN_26[2], lit(2, width: 3), _masked_entry_1_34)))
    _alloc_entry_T_2 <= (cat(lit(0, width: 2), _GEN_25) >> masked_entry_1)
    _GEN_27 <= mux(_tt_0_1_io_f3_resp_2_valid, _tt_0_1_io_f3_resp_2_bits_ctr[2], io_resp_in_0_f3_2_taken)
    _GEN_28 <= mux(_tt_1_1_io_f3_resp_2_valid, _tt_1_1_io_f3_resp_2_bits_ctr[2], _GEN_27)
    _GEN_29 <= mux(_tt_2_1_io_f3_resp_2_valid, _tt_2_1_io_f3_resp_2_bits_ctr[2], _GEN_28)
    _GEN_30 <= mux(_tt_3_1_io_f3_resp_2_valid, _tt_3_1_io_f3_resp_2_bits_ctr[2], _GEN_29)
    _GEN_31 <= mux(_tt_4_1_io_f3_resp_2_valid, _tt_4_1_io_f3_resp_2_bits_ctr[2], _GEN_30)
    _io_resp_f3_2_taken_0_35 = ((_tt_5_1_io_f3_resp_2_bits_ctr == lit(3, width: 3)) | (_tt_5_1_io_f3_resp_2_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_2_taken_0_36 = ((_tt_4_1_io_f3_resp_2_bits_ctr == lit(3, width: 3)) | (_tt_4_1_io_f3_resp_2_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_2_taken_0_37 = ((_tt_3_1_io_f3_resp_2_bits_ctr == lit(3, width: 3)) | (_tt_3_1_io_f3_resp_2_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_2_taken_0_38 = ((_tt_2_1_io_f3_resp_2_bits_ctr == lit(3, width: 3)) | (_tt_2_1_io_f3_resp_2_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_2_taken_0_39 = ((_tt_1_1_io_f3_resp_2_bits_ctr == lit(3, width: 3)) | (_tt_1_1_io_f3_resp_2_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_2_taken_0_40 = (((~_tt_0_1_io_f3_resp_2_valid) | (_tt_0_1_io_f3_resp_2_bits_ctr == lit(3, width: 3))) | (_tt_0_1_io_f3_resp_2_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_2_taken_0_41 = mux(_tt_1_1_io_f3_resp_2_valid, mux(_io_resp_f3_2_taken_0_39, _GEN_27, _tt_1_1_io_f3_resp_2_bits_ctr[2]), mux(_io_resp_f3_2_taken_0_40, io_resp_in_0_f3_2_taken, _tt_0_1_io_f3_resp_2_bits_ctr[2]))
    _io_resp_f3_2_taken_0_42 = mux(_tt_2_1_io_f3_resp_2_valid, mux(_io_resp_f3_2_taken_0_38, _GEN_28, _tt_2_1_io_f3_resp_2_bits_ctr[2]), _io_resp_f3_2_taken_0_41)
    _io_resp_f3_2_taken_0_43 = mux(_tt_3_1_io_f3_resp_2_valid, mux(_io_resp_f3_2_taken_0_37, _GEN_29, _tt_3_1_io_f3_resp_2_bits_ctr[2]), _io_resp_f3_2_taken_0_42)
    _io_resp_f3_2_taken_0_44 = mux(_tt_4_1_io_f3_resp_2_valid, mux(_io_resp_f3_2_taken_0_36, _GEN_30, _tt_4_1_io_f3_resp_2_bits_ctr[2]), _io_resp_f3_2_taken_0_43)
    io_resp_f3_2_taken_0 <= mux(_tt_5_1_io_f3_resp_2_valid, mux(_io_resp_f3_2_taken_0_35, _GEN_31, _tt_5_1_io_f3_resp_2_bits_ctr[2]), _io_resp_f3_2_taken_0_44)
    _f3_meta_provider_2_valid_45 = (((_tt_0_1_io_f3_resp_2_valid | _tt_1_1_io_f3_resp_2_valid) | _tt_2_1_io_f3_resp_2_valid) | _tt_3_1_io_f3_resp_2_valid)
    f3_meta_provider_2_valid <= ((_f3_meta_provider_2_valid_45 | _tt_4_1_io_f3_resp_2_valid) | _tt_5_1_io_f3_resp_2_valid)
    _f3_meta_provider_2_bits_46 = mux(_tt_2_1_io_f3_resp_2_valid, lit(2, width: 2), cat(lit(0, width: 1), _tt_1_1_io_f3_resp_2_valid))
    _f3_meta_provider_2_bits_47 = cat(
      lit(0, width: 1),
      mux(_tt_3_1_io_f3_resp_2_valid, lit(3, width: 2), _f3_meta_provider_2_bits_46)
    )
    f3_meta_provider_2_bits <= mux(_tt_5_1_io_f3_resp_2_valid, lit(5, width: 3), mux(_tt_4_1_io_f3_resp_2_valid, lit(4, width: 3), _f3_meta_provider_2_bits_47))
    _GEN_32 <= cat(
      _tt_0_1_io_f3_resp_2_bits_ctr, _tt_0_1_io_f3_resp_2_bits_ctr, _tt_5_1_io_f3_resp_2_bits_ctr,
      _tt_4_1_io_f3_resp_2_bits_ctr, _tt_3_1_io_f3_resp_2_bits_ctr, _tt_2_1_io_f3_resp_2_bits_ctr,
      _tt_1_1_io_f3_resp_2_bits_ctr, _tt_0_1_io_f3_resp_2_bits_ctr
    )
    _GEN_33 <= cat(
      _tt_0_1_io_f3_resp_2_bits_u, _tt_0_1_io_f3_resp_2_bits_u, _tt_5_1_io_f3_resp_2_bits_u,
      _tt_4_1_io_f3_resp_2_bits_u, _tt_3_1_io_f3_resp_2_bits_u, _tt_2_1_io_f3_resp_2_bits_u,
      _tt_1_1_io_f3_resp_2_bits_u, _tt_0_1_io_f3_resp_2_bits_u
    )
    _allocatable_slots_T_96 <= (lit(1, width: 8) << f3_meta_provider_2_bits)
    _GEN_34 <= ((_allocatable_slots_T_96[5..0] | _allocatable_slots_T_96[6..1]) | _allocatable_slots_T_96[7..2])
    _GEN_35 <= (_GEN_34[4..0] | _allocatable_slots_T_96[7..3])
    _GEN_36 <= (_GEN_35[3..0] | _allocatable_slots_T_96[7..4])
    _GEN_37 <= (_GEN_36[2..0] | _allocatable_slots_T_96[7..5])
    _GEN_38 <= (_GEN_37[1..0] | _allocatable_slots_T_96[7..6])
    __gen_39_48 = cat(
      _GEN_34[5], _GEN_35[4], _GEN_36[3], _GEN_37[2], _GEN_38[1],
      (_GEN_38[0] | reduce_and(f3_meta_provider_2_bits))
    )
    __gen_39_49 = cat(
      ((~_tt_5_1_io_f3_resp_2_valid) & (_tt_5_1_io_f3_resp_2_bits_u == lit(0, width: 2))),
      ((~_tt_4_1_io_f3_resp_2_valid) & (_tt_4_1_io_f3_resp_2_bits_u == lit(0, width: 2))),
      ((~_tt_3_1_io_f3_resp_2_valid) & (_tt_3_1_io_f3_resp_2_bits_u == lit(0, width: 2))),
      ((~_tt_2_1_io_f3_resp_2_valid) & (_tt_2_1_io_f3_resp_2_bits_u == lit(0, width: 2))),
      ((~_tt_1_1_io_f3_resp_2_valid) & (_tt_1_1_io_f3_resp_2_bits_u == lit(0, width: 2))),
      ((~_tt_0_1_io_f3_resp_2_valid) & (_tt_0_1_io_f3_resp_2_bits_u == lit(0, width: 2)))
    )
    _GEN_39 <= ((~(__gen_39_48 & f3_meta_provider_2_valid.replicate(6))) & __gen_39_49)
    __gen_40_50 = cat(
      _alloc_lfsr_prng_2_io_out_5, _alloc_lfsr_prng_2_io_out_4, _alloc_lfsr_prng_2_io_out_3,
      _alloc_lfsr_prng_2_io_out_2, _alloc_lfsr_prng_2_io_out_1, _alloc_lfsr_prng_2_io_out_0
    )
    _GEN_40 <= (_GEN_39 & __gen_40_50)
    _masked_entry_2_51 = mux(_GEN_40[3], lit(3, width: 3), mux(_GEN_40[4], lit(4, width: 3), cat(lit(1, width: 1), (~_GEN_40[5]), lit(1, width: 1))))
    masked_entry_2 <= mux(_GEN_40[0], lit(0, width: 3), mux(_GEN_40[1], lit(1, width: 3), mux(_GEN_40[2], lit(2, width: 3), _masked_entry_2_51)))
    _alloc_entry_T_4 <= (cat(lit(0, width: 2), _GEN_39) >> masked_entry_2)
    _GEN_41 <= mux(_tt_0_1_io_f3_resp_3_valid, _tt_0_1_io_f3_resp_3_bits_ctr[2], io_resp_in_0_f3_3_taken)
    _GEN_42 <= mux(_tt_1_1_io_f3_resp_3_valid, _tt_1_1_io_f3_resp_3_bits_ctr[2], _GEN_41)
    _GEN_43 <= mux(_tt_2_1_io_f3_resp_3_valid, _tt_2_1_io_f3_resp_3_bits_ctr[2], _GEN_42)
    _GEN_44 <= mux(_tt_3_1_io_f3_resp_3_valid, _tt_3_1_io_f3_resp_3_bits_ctr[2], _GEN_43)
    _GEN_45 <= mux(_tt_4_1_io_f3_resp_3_valid, _tt_4_1_io_f3_resp_3_bits_ctr[2], _GEN_44)
    _io_resp_f3_3_taken_0_52 = ((_tt_5_1_io_f3_resp_3_bits_ctr == lit(3, width: 3)) | (_tt_5_1_io_f3_resp_3_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_3_taken_0_53 = ((_tt_4_1_io_f3_resp_3_bits_ctr == lit(3, width: 3)) | (_tt_4_1_io_f3_resp_3_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_3_taken_0_54 = ((_tt_3_1_io_f3_resp_3_bits_ctr == lit(3, width: 3)) | (_tt_3_1_io_f3_resp_3_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_3_taken_0_55 = ((_tt_2_1_io_f3_resp_3_bits_ctr == lit(3, width: 3)) | (_tt_2_1_io_f3_resp_3_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_3_taken_0_56 = ((_tt_1_1_io_f3_resp_3_bits_ctr == lit(3, width: 3)) | (_tt_1_1_io_f3_resp_3_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_3_taken_0_57 = (((~_tt_0_1_io_f3_resp_3_valid) | (_tt_0_1_io_f3_resp_3_bits_ctr == lit(3, width: 3))) | (_tt_0_1_io_f3_resp_3_bits_ctr == lit(4, width: 3)))
    _io_resp_f3_3_taken_0_58 = mux(_tt_1_1_io_f3_resp_3_valid, mux(_io_resp_f3_3_taken_0_56, _GEN_41, _tt_1_1_io_f3_resp_3_bits_ctr[2]), mux(_io_resp_f3_3_taken_0_57, io_resp_in_0_f3_3_taken, _tt_0_1_io_f3_resp_3_bits_ctr[2]))
    _io_resp_f3_3_taken_0_59 = mux(_tt_2_1_io_f3_resp_3_valid, mux(_io_resp_f3_3_taken_0_55, _GEN_42, _tt_2_1_io_f3_resp_3_bits_ctr[2]), _io_resp_f3_3_taken_0_58)
    _io_resp_f3_3_taken_0_60 = mux(_tt_3_1_io_f3_resp_3_valid, mux(_io_resp_f3_3_taken_0_54, _GEN_43, _tt_3_1_io_f3_resp_3_bits_ctr[2]), _io_resp_f3_3_taken_0_59)
    _io_resp_f3_3_taken_0_61 = mux(_tt_4_1_io_f3_resp_3_valid, mux(_io_resp_f3_3_taken_0_53, _GEN_44, _tt_4_1_io_f3_resp_3_bits_ctr[2]), _io_resp_f3_3_taken_0_60)
    io_resp_f3_3_taken_0 <= mux(_tt_5_1_io_f3_resp_3_valid, mux(_io_resp_f3_3_taken_0_52, _GEN_45, _tt_5_1_io_f3_resp_3_bits_ctr[2]), _io_resp_f3_3_taken_0_61)
    _f3_meta_provider_3_valid_62 = (((_tt_0_1_io_f3_resp_3_valid | _tt_1_1_io_f3_resp_3_valid) | _tt_2_1_io_f3_resp_3_valid) | _tt_3_1_io_f3_resp_3_valid)
    f3_meta_provider_3_valid <= ((_f3_meta_provider_3_valid_62 | _tt_4_1_io_f3_resp_3_valid) | _tt_5_1_io_f3_resp_3_valid)
    _f3_meta_provider_3_bits_63 = mux(_tt_2_1_io_f3_resp_3_valid, lit(2, width: 2), cat(lit(0, width: 1), _tt_1_1_io_f3_resp_3_valid))
    _f3_meta_provider_3_bits_64 = cat(
      lit(0, width: 1),
      mux(_tt_3_1_io_f3_resp_3_valid, lit(3, width: 2), _f3_meta_provider_3_bits_63)
    )
    f3_meta_provider_3_bits <= mux(_tt_5_1_io_f3_resp_3_valid, lit(5, width: 3), mux(_tt_4_1_io_f3_resp_3_valid, lit(4, width: 3), _f3_meta_provider_3_bits_64))
    _GEN_46 <= cat(
      _tt_0_1_io_f3_resp_3_bits_ctr, _tt_0_1_io_f3_resp_3_bits_ctr, _tt_5_1_io_f3_resp_3_bits_ctr,
      _tt_4_1_io_f3_resp_3_bits_ctr, _tt_3_1_io_f3_resp_3_bits_ctr, _tt_2_1_io_f3_resp_3_bits_ctr,
      _tt_1_1_io_f3_resp_3_bits_ctr, _tt_0_1_io_f3_resp_3_bits_ctr
    )
    _GEN_47 <= cat(
      _tt_0_1_io_f3_resp_3_bits_u, _tt_0_1_io_f3_resp_3_bits_u, _tt_5_1_io_f3_resp_3_bits_u,
      _tt_4_1_io_f3_resp_3_bits_u, _tt_3_1_io_f3_resp_3_bits_u, _tt_2_1_io_f3_resp_3_bits_u,
      _tt_1_1_io_f3_resp_3_bits_u, _tt_0_1_io_f3_resp_3_bits_u
    )
    _allocatable_slots_T_134 <= (lit(1, width: 8) << f3_meta_provider_3_bits)
    _GEN_48 <= ((_allocatable_slots_T_134[5..0] | _allocatable_slots_T_134[6..1]) | _allocatable_slots_T_134[7..2])
    _GEN_49 <= (_GEN_48[4..0] | _allocatable_slots_T_134[7..3])
    _GEN_50 <= (_GEN_49[3..0] | _allocatable_slots_T_134[7..4])
    _GEN_51 <= (_GEN_50[2..0] | _allocatable_slots_T_134[7..5])
    _GEN_52 <= (_GEN_51[1..0] | _allocatable_slots_T_134[7..6])
    __gen_53_65 = cat(
      _GEN_48[5], _GEN_49[4], _GEN_50[3], _GEN_51[2], _GEN_52[1],
      (_GEN_52[0] | reduce_and(f3_meta_provider_3_bits))
    )
    __gen_53_66 = cat(
      ((~_tt_5_1_io_f3_resp_3_valid) & (_tt_5_1_io_f3_resp_3_bits_u == lit(0, width: 2))),
      ((~_tt_4_1_io_f3_resp_3_valid) & (_tt_4_1_io_f3_resp_3_bits_u == lit(0, width: 2))),
      ((~_tt_3_1_io_f3_resp_3_valid) & (_tt_3_1_io_f3_resp_3_bits_u == lit(0, width: 2))),
      ((~_tt_2_1_io_f3_resp_3_valid) & (_tt_2_1_io_f3_resp_3_bits_u == lit(0, width: 2))),
      ((~_tt_1_1_io_f3_resp_3_valid) & (_tt_1_1_io_f3_resp_3_bits_u == lit(0, width: 2))),
      ((~_tt_0_1_io_f3_resp_3_valid) & (_tt_0_1_io_f3_resp_3_bits_u == lit(0, width: 2)))
    )
    _GEN_53 <= ((~(__gen_53_65 & f3_meta_provider_3_valid.replicate(6))) & __gen_53_66)
    __gen_54_67 = cat(
      _alloc_lfsr_prng_3_io_out_5, _alloc_lfsr_prng_3_io_out_4, _alloc_lfsr_prng_3_io_out_3,
      _alloc_lfsr_prng_3_io_out_2, _alloc_lfsr_prng_3_io_out_1, _alloc_lfsr_prng_3_io_out_0
    )
    _GEN_54 <= (_GEN_53 & __gen_54_67)
    _masked_entry_3_68 = mux(_GEN_54[3], lit(3, width: 3), mux(_GEN_54[4], lit(4, width: 3), cat(lit(1, width: 1), (~_GEN_54[5]), lit(1, width: 1))))
    masked_entry_3 <= mux(_GEN_54[0], lit(0, width: 3), mux(_GEN_54[1], lit(1, width: 3), mux(_GEN_54[2], lit(2, width: 3), _masked_entry_3_68)))
    _alloc_entry_T_6 <= (cat(lit(0, width: 2), _GEN_53) >> masked_entry_3)
    __gen_55_69 = cat(
      (s1_update_bits_is_mispredict_update | s1_update_bits_is_repair_update),
      s1_update_bits_btb_mispredicts
    )
    _GEN_55 <= (__gen_55_69 == lit(0, width: 5))
    _GEN_56 <= (((s1_update_bits_br_mask[0] & s1_update_valid) & _GEN_55) & s1_update_bits_meta[43])
    _GEN_57 <= (_GEN_56 & (s1_update_bits_meta[42..40] == lit(0, width: 3)))
    _GEN_58 <= (_GEN_56 & (s1_update_bits_meta[42..40] == lit(1, width: 3)))
    _GEN_59 <= (_GEN_56 & (s1_update_bits_meta[42..40] == lit(2, width: 3)))
    _GEN_60 <= (_GEN_56 & (s1_update_bits_meta[42..40] == lit(3, width: 3)))
    _GEN_61 <= (_GEN_56 & (s1_update_bits_meta[42..40] == lit(4, width: 3)))
    _GEN_62 <= (_GEN_56 & (s1_update_bits_meta[42..40] == lit(5, width: 3)))
    _new_u_70 = mux((s1_update_bits_meta[29..28] == lit(0, width: 2)), lit(0, width: 2), (s1_update_bits_meta[29..28] - lit(1, width: 2)))
    _new_u_71 = mux(reduce_and(s1_update_bits_meta[29..28]), lit(3, width: 2), (s1_update_bits_meta[29..28] + lit(1, width: 2)).resize(2))
    _new_u_72 = mux(((s1_update_bits_cfi_idx_bits == lit(0, width: 2)) & s1_update_bits_cfi_mispredicted), _new_u_70, _new_u_71)
    new_u <= mux(s1_update_bits_meta[36], _new_u_72, s1_update_bits_meta[29..28])
    _GEN_63 <= (((s1_update_bits_br_mask[1] & s1_update_valid) & _GEN_55) & s1_update_bits_meta[47])
    _GEN_64 <= (_GEN_63 & (s1_update_bits_meta[46..44] == lit(0, width: 3)))
    _GEN_65 <= (_GEN_63 & (s1_update_bits_meta[46..44] == lit(1, width: 3)))
    _GEN_66 <= (_GEN_63 & (s1_update_bits_meta[46..44] == lit(2, width: 3)))
    _GEN_67 <= (_GEN_63 & (s1_update_bits_meta[46..44] == lit(3, width: 3)))
    _GEN_68 <= (_GEN_63 & (s1_update_bits_meta[46..44] == lit(4, width: 3)))
    _GEN_69 <= (_GEN_63 & (s1_update_bits_meta[46..44] == lit(5, width: 3)))
    _new_u_1_73 = mux((s1_update_bits_meta[31..30] == lit(0, width: 2)), lit(0, width: 2), (s1_update_bits_meta[31..30] - lit(1, width: 2)))
    _new_u_1_74 = mux(reduce_and(s1_update_bits_meta[31..30]), lit(3, width: 2), (s1_update_bits_meta[31..30] + lit(1, width: 2)).resize(2))
    _new_u_1_75 = mux(((s1_update_bits_cfi_idx_bits == lit(1, width: 2)) & s1_update_bits_cfi_mispredicted), _new_u_1_73, _new_u_1_74)
    new_u_1 <= mux(s1_update_bits_meta[37], _new_u_1_75, s1_update_bits_meta[31..30])
    _GEN_70 <= (((s1_update_bits_br_mask[2] & s1_update_valid) & _GEN_55) & s1_update_bits_meta[51])
    _GEN_71 <= (_GEN_70 & (s1_update_bits_meta[50..48] == lit(0, width: 3)))
    _GEN_72 <= (_GEN_70 & (s1_update_bits_meta[50..48] == lit(1, width: 3)))
    _GEN_73 <= (_GEN_70 & (s1_update_bits_meta[50..48] == lit(2, width: 3)))
    _GEN_74 <= (_GEN_70 & (s1_update_bits_meta[50..48] == lit(3, width: 3)))
    _GEN_75 <= (_GEN_70 & (s1_update_bits_meta[50..48] == lit(4, width: 3)))
    _GEN_76 <= (_GEN_70 & (s1_update_bits_meta[50..48] == lit(5, width: 3)))
    _new_u_2_76 = mux((s1_update_bits_meta[33..32] == lit(0, width: 2)), lit(0, width: 2), (s1_update_bits_meta[33..32] - lit(1, width: 2)))
    _new_u_2_77 = mux(reduce_and(s1_update_bits_meta[33..32]), lit(3, width: 2), (s1_update_bits_meta[33..32] + lit(1, width: 2)).resize(2))
    _new_u_2_78 = mux(((s1_update_bits_cfi_idx_bits == lit(2, width: 2)) & s1_update_bits_cfi_mispredicted), _new_u_2_76, _new_u_2_77)
    new_u_2 <= mux(s1_update_bits_meta[38], _new_u_2_78, s1_update_bits_meta[33..32])
    _GEN_77 <= (((s1_update_bits_br_mask[3] & s1_update_valid) & _GEN_55) & s1_update_bits_meta[55])
    _GEN_78 <= (_GEN_77 & (s1_update_bits_meta[54..52] == lit(0, width: 3)))
    _GEN_79 <= (_GEN_77 & (s1_update_bits_meta[54..52] == lit(1, width: 3)))
    _GEN_80 <= (_GEN_77 & (s1_update_bits_meta[54..52] == lit(2, width: 3)))
    _GEN_81 <= (_GEN_77 & (s1_update_bits_meta[54..52] == lit(3, width: 3)))
    _GEN_82 <= (_GEN_77 & (s1_update_bits_meta[54..52] == lit(4, width: 3)))
    _GEN_83 <= (_GEN_77 & (s1_update_bits_meta[54..52] == lit(5, width: 3)))
    _new_u_3_79 = mux((s1_update_bits_meta[35..34] == lit(0, width: 2)), lit(0, width: 2), (s1_update_bits_meta[35..34] - lit(1, width: 2)))
    _new_u_3_80 = mux(reduce_and(s1_update_bits_meta[35..34]), lit(3, width: 2), (s1_update_bits_meta[35..34] + lit(1, width: 2)).resize(2))
    _new_u_3_81 = mux((reduce_and(s1_update_bits_cfi_idx_bits) & s1_update_bits_cfi_mispredicted), _new_u_3_79, _new_u_3_80)
    new_u_3 <= mux(s1_update_bits_meta[39], _new_u_3_81, s1_update_bits_meta[35..34])
    _GEN_84 <= (((s1_update_valid & _GEN_55) & s1_update_bits_cfi_mispredicted) & s1_update_bits_cfi_idx_valid)
    _GEN_85 <= cat(
      s1_update_bits_meta[15], s1_update_bits_meta[11], s1_update_bits_meta[7],
      s1_update_bits_meta[3]
    )
    _GEN_86 <= (_GEN_85 >> s1_update_bits_cfi_idx_bits)[0]
    _GEN_87 <= cat(
      s1_update_bits_meta[14..12], s1_update_bits_meta[10..8], s1_update_bits_meta[6..4],
      s1_update_bits_meta[2..0]
    )
    _GEN_88 <= (_GEN_87 >> (s1_update_bits_cfi_idx_bits.resize(5) * lit(3, width: 5)).resize(5))[2..0]
    _GEN_89 <= (_GEN_88 == lit(0, width: 3))
    _GEN_90 <= (_GEN_89 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_91 <= ((_GEN_84 & _GEN_86) & _GEN_90)
    _GEN_92 <= (s1_update_bits_cfi_idx_bits == lit(1, width: 2))
    _GEN_93 <= (_GEN_89 & _GEN_92)
    _GEN_94 <= ((_GEN_84 & _GEN_86) & _GEN_93)
    _GEN_95 <= (s1_update_bits_cfi_idx_bits == lit(2, width: 2))
    _GEN_96 <= (_GEN_89 & _GEN_95)
    _GEN_97 <= ((_GEN_84 & _GEN_86) & _GEN_96)
    _GEN_98 <= (_GEN_89 & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_99 <= ((_GEN_84 & _GEN_86) & _GEN_98)
    _GEN_100 <= (_GEN_88 == lit(1, width: 3))
    _GEN_101 <= (_GEN_100 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_102 <= ((_GEN_84 & _GEN_86) & _GEN_101)
    _GEN_103 <= (_GEN_100 & _GEN_92)
    _GEN_104 <= ((_GEN_84 & _GEN_86) & _GEN_103)
    _GEN_105 <= (_GEN_100 & _GEN_95)
    _GEN_106 <= ((_GEN_84 & _GEN_86) & _GEN_105)
    _GEN_107 <= (_GEN_100 & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_108 <= ((_GEN_84 & _GEN_86) & _GEN_107)
    _GEN_109 <= (_GEN_88 == lit(2, width: 3))
    _GEN_110 <= (_GEN_109 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_111 <= ((_GEN_84 & _GEN_86) & _GEN_110)
    _GEN_112 <= (_GEN_109 & _GEN_92)
    _GEN_113 <= ((_GEN_84 & _GEN_86) & _GEN_112)
    _GEN_114 <= (_GEN_109 & _GEN_95)
    _GEN_115 <= ((_GEN_84 & _GEN_86) & _GEN_114)
    _GEN_116 <= (_GEN_109 & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_117 <= ((_GEN_84 & _GEN_86) & _GEN_116)
    _GEN_118 <= (_GEN_88 == lit(3, width: 3))
    _GEN_119 <= (_GEN_118 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_120 <= ((_GEN_84 & _GEN_86) & _GEN_119)
    _GEN_121 <= (_GEN_118 & _GEN_92)
    _GEN_122 <= ((_GEN_84 & _GEN_86) & _GEN_121)
    _GEN_123 <= (_GEN_118 & _GEN_95)
    _GEN_124 <= ((_GEN_84 & _GEN_86) & _GEN_123)
    _GEN_125 <= (_GEN_118 & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_126 <= ((_GEN_84 & _GEN_86) & _GEN_125)
    _GEN_127 <= (_GEN_88 == lit(4, width: 3))
    _GEN_128 <= (_GEN_127 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_129 <= ((_GEN_84 & _GEN_86) & _GEN_128)
    _GEN_130 <= (_GEN_127 & _GEN_92)
    _GEN_131 <= ((_GEN_84 & _GEN_86) & _GEN_130)
    _GEN_132 <= (_GEN_127 & _GEN_95)
    _GEN_133 <= ((_GEN_84 & _GEN_86) & _GEN_132)
    _GEN_134 <= (_GEN_127 & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_135 <= ((_GEN_84 & _GEN_86) & _GEN_134)
    _GEN_136 <= (_GEN_88 == lit(5, width: 3))
    _GEN_137 <= (_GEN_136 & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_138 <= ((_GEN_84 & _GEN_86) & _GEN_137)
    _GEN_139 <= (_GEN_136 & _GEN_92)
    _GEN_140 <= ((_GEN_84 & _GEN_86) & _GEN_139)
    _GEN_141 <= (_GEN_136 & _GEN_95)
    _GEN_142 <= ((_GEN_84 & _GEN_86) & _GEN_141)
    _GEN_143 <= (_GEN_136 & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_144 <= ((_GEN_84 & _GEN_86) & _GEN_143)
    _GEN_145 <= (s1_update_bits_cfi_idx_valid & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_146 <= (s1_update_bits_cfi_idx_valid & (s1_update_bits_cfi_idx_bits == lit(1, width: 2)))
    _GEN_147 <= (s1_update_bits_cfi_idx_valid & (s1_update_bits_cfi_idx_bits == lit(2, width: 2)))
    _GEN_148 <= (s1_update_bits_cfi_idx_valid & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_149 <= ((_GEN_84 & _GEN_86) & _GEN_89)
    _GEN_150 <= ((_GEN_84 & _GEN_86) & _GEN_100)
    _GEN_151 <= ((_GEN_84 & _GEN_86) & _GEN_109)
    _GEN_152 <= ((_GEN_84 & _GEN_86) & _GEN_118)
    _GEN_153 <= ((_GEN_84 & _GEN_86) & _GEN_127)
    _GEN_154 <= ((_GEN_84 & _GEN_86) & _GEN_136)
    _GEN_155 <= cat(
      s1_update_bits_meta[54..52], s1_update_bits_meta[50..48], s1_update_bits_meta[46..44],
      s1_update_bits_meta[42..40]
    )
    _GEN_156 <= (_GEN_155 >> (s1_update_bits_cfi_idx_bits.resize(5) * lit(3, width: 5)).resize(5))[2..0]
    _decr_mask_T_1 <= (lit(1, width: 8) << _GEN_156)
    _GEN_157 <= ((_decr_mask_T_1[5..0] | _decr_mask_T_1[6..1]) | _decr_mask_T_1[7..2])
    _GEN_158 <= (_GEN_157[4..0] | _decr_mask_T_1[7..3])
    _GEN_159 <= (_GEN_158[3..0] | _decr_mask_T_1[7..4])
    _GEN_160 <= (_GEN_159[2..0] | _decr_mask_T_1[7..5])
    _GEN_161 <= (_GEN_160[1..0] | _decr_mask_T_1[7..6])
    _GEN_162 <= cat(
      s1_update_bits_meta[55], s1_update_bits_meta[51], s1_update_bits_meta[47],
      s1_update_bits_meta[43]
    )
    _decr_mask_82 = cat(
      _GEN_157[5], _GEN_158[4], _GEN_159[3], _GEN_160[2], _GEN_161[1],
      (_GEN_161[0] | reduce_and(_GEN_156))
    )
    decr_mask <= mux((_GEN_162 >> s1_update_bits_cfi_idx_bits)[0], (~_decr_mask_82), lit(0, width: 6))
    _GEN_163 <= (decr_mask[0] & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_164 <= (decr_mask[0] & _GEN_92)
    _GEN_165 <= (decr_mask[0] & _GEN_95)
    _GEN_166 <= (decr_mask[0] & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_167 <= (decr_mask[1] & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_168 <= (decr_mask[1] & _GEN_92)
    _GEN_169 <= (decr_mask[1] & _GEN_95)
    _GEN_170 <= (decr_mask[1] & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_171 <= (decr_mask[2] & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_172 <= (decr_mask[2] & _GEN_92)
    _GEN_173 <= (decr_mask[2] & _GEN_95)
    _GEN_174 <= (decr_mask[2] & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_175 <= (decr_mask[3] & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_176 <= (decr_mask[3] & _GEN_92)
    _GEN_177 <= (decr_mask[3] & _GEN_95)
    _GEN_178 <= (decr_mask[3] & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_179 <= (decr_mask[4] & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_180 <= (decr_mask[4] & _GEN_92)
    _GEN_181 <= (decr_mask[4] & _GEN_95)
    _GEN_182 <= (decr_mask[4] & reduce_and(s1_update_bits_cfi_idx_bits))
    _GEN_183 <= (decr_mask[5] & (~reduce_or(s1_update_bits_cfi_idx_bits)))
    _GEN_184 <= (decr_mask[5] & _GEN_92)
    _GEN_185 <= (decr_mask[5] & _GEN_95)
    _GEN_186 <= (decr_mask[5] & reduce_and(s1_update_bits_cfi_idx_bits))
    io_resp_f1_0_taken <= io_resp_in_0_f1_0_taken
    io_resp_f1_0_is_br <= io_resp_in_0_f1_0_is_br
    io_resp_f1_0_is_jal <= io_resp_in_0_f1_0_is_jal
    io_resp_f1_0_predicted_pc_valid <= io_resp_in_0_f1_0_predicted_pc_valid
    io_resp_f1_0_predicted_pc_bits <= io_resp_in_0_f1_0_predicted_pc_bits
    io_resp_f1_1_taken <= io_resp_in_0_f1_1_taken
    io_resp_f1_1_is_br <= io_resp_in_0_f1_1_is_br
    io_resp_f1_1_is_jal <= io_resp_in_0_f1_1_is_jal
    io_resp_f1_1_predicted_pc_valid <= io_resp_in_0_f1_1_predicted_pc_valid
    io_resp_f1_1_predicted_pc_bits <= io_resp_in_0_f1_1_predicted_pc_bits
    io_resp_f1_2_taken <= io_resp_in_0_f1_2_taken
    io_resp_f1_2_is_br <= io_resp_in_0_f1_2_is_br
    io_resp_f1_2_is_jal <= io_resp_in_0_f1_2_is_jal
    io_resp_f1_2_predicted_pc_valid <= io_resp_in_0_f1_2_predicted_pc_valid
    io_resp_f1_2_predicted_pc_bits <= io_resp_in_0_f1_2_predicted_pc_bits
    io_resp_f1_3_taken <= io_resp_in_0_f1_3_taken
    io_resp_f1_3_is_br <= io_resp_in_0_f1_3_is_br
    io_resp_f1_3_is_jal <= io_resp_in_0_f1_3_is_jal
    io_resp_f1_3_predicted_pc_valid <= io_resp_in_0_f1_3_predicted_pc_valid
    io_resp_f1_3_predicted_pc_bits <= io_resp_in_0_f1_3_predicted_pc_bits
    io_resp_f2_0_taken <= io_resp_in_0_f2_0_taken
    io_resp_f2_0_is_br <= io_resp_in_0_f2_0_is_br
    io_resp_f2_0_is_jal <= io_resp_in_0_f2_0_is_jal
    io_resp_f2_0_predicted_pc_valid <= io_resp_in_0_f2_0_predicted_pc_valid
    io_resp_f2_0_predicted_pc_bits <= io_resp_in_0_f2_0_predicted_pc_bits
    io_resp_f2_1_taken <= io_resp_in_0_f2_1_taken
    io_resp_f2_1_is_br <= io_resp_in_0_f2_1_is_br
    io_resp_f2_1_is_jal <= io_resp_in_0_f2_1_is_jal
    io_resp_f2_1_predicted_pc_valid <= io_resp_in_0_f2_1_predicted_pc_valid
    io_resp_f2_1_predicted_pc_bits <= io_resp_in_0_f2_1_predicted_pc_bits
    io_resp_f2_2_taken <= io_resp_in_0_f2_2_taken
    io_resp_f2_2_is_br <= io_resp_in_0_f2_2_is_br
    io_resp_f2_2_is_jal <= io_resp_in_0_f2_2_is_jal
    io_resp_f2_2_predicted_pc_valid <= io_resp_in_0_f2_2_predicted_pc_valid
    io_resp_f2_2_predicted_pc_bits <= io_resp_in_0_f2_2_predicted_pc_bits
    io_resp_f2_3_taken <= io_resp_in_0_f2_3_taken
    io_resp_f2_3_is_br <= io_resp_in_0_f2_3_is_br
    io_resp_f2_3_is_jal <= io_resp_in_0_f2_3_is_jal
    io_resp_f2_3_predicted_pc_valid <= io_resp_in_0_f2_3_predicted_pc_valid
    io_resp_f2_3_predicted_pc_bits <= io_resp_in_0_f2_3_predicted_pc_bits
    io_resp_f3_0_taken <= io_resp_f3_0_taken_0
    io_resp_f3_0_is_br <= io_resp_in_0_f3_0_is_br
    io_resp_f3_0_is_jal <= io_resp_in_0_f3_0_is_jal
    io_resp_f3_0_predicted_pc_valid <= io_resp_in_0_f3_0_predicted_pc_valid
    io_resp_f3_0_predicted_pc_bits <= io_resp_in_0_f3_0_predicted_pc_bits
    io_resp_f3_1_taken <= io_resp_f3_1_taken_0
    io_resp_f3_1_is_br <= io_resp_in_0_f3_1_is_br
    io_resp_f3_1_is_jal <= io_resp_in_0_f3_1_is_jal
    io_resp_f3_1_predicted_pc_valid <= io_resp_in_0_f3_1_predicted_pc_valid
    io_resp_f3_1_predicted_pc_bits <= io_resp_in_0_f3_1_predicted_pc_bits
    io_resp_f3_2_taken <= io_resp_f3_2_taken_0
    io_resp_f3_2_is_br <= io_resp_in_0_f3_2_is_br
    io_resp_f3_2_is_jal <= io_resp_in_0_f3_2_is_jal
    io_resp_f3_2_predicted_pc_valid <= io_resp_in_0_f3_2_predicted_pc_valid
    io_resp_f3_2_predicted_pc_bits <= io_resp_in_0_f3_2_predicted_pc_bits
    io_resp_f3_3_taken <= io_resp_f3_3_taken_0
    io_resp_f3_3_is_br <= io_resp_in_0_f3_3_is_br
    io_resp_f3_3_is_jal <= io_resp_in_0_f3_3_is_jal
    io_resp_f3_3_predicted_pc_valid <= io_resp_in_0_f3_3_predicted_pc_valid
    io_resp_f3_3_predicted_pc_bits <= io_resp_in_0_f3_3_predicted_pc_bits
    _io_f3_meta_83 = mux((_tt_1_1_io_f3_resp_3_valid & _tt_0_1_io_f3_resp_3_valid), _tt_0_1_io_f3_resp_3_bits_ctr[2], io_resp_in_0_f3_3_taken)
    _io_f3_meta_84 = mux(_tt_3_1_io_f3_resp_3_valid, _GEN_43, mux(_tt_2_1_io_f3_resp_3_valid, _GEN_42, _io_f3_meta_83))
    _io_f3_meta_85 = mux(_tt_5_1_io_f3_resp_3_valid, _GEN_45, mux(_tt_4_1_io_f3_resp_3_valid, _GEN_44, _io_f3_meta_84))
    _io_f3_meta_86 = mux((_tt_1_1_io_f3_resp_2_valid & _tt_0_1_io_f3_resp_2_valid), _tt_0_1_io_f3_resp_2_bits_ctr[2], io_resp_in_0_f3_2_taken)
    _io_f3_meta_87 = mux(_tt_3_1_io_f3_resp_2_valid, _GEN_29, mux(_tt_2_1_io_f3_resp_2_valid, _GEN_28, _io_f3_meta_86))
    _io_f3_meta_88 = mux(_tt_5_1_io_f3_resp_2_valid, _GEN_31, mux(_tt_4_1_io_f3_resp_2_valid, _GEN_30, _io_f3_meta_87))
    _io_f3_meta_89 = mux((_tt_1_1_io_f3_resp_1_valid & _tt_0_1_io_f3_resp_1_valid), _tt_0_1_io_f3_resp_1_bits_ctr[2], io_resp_in_0_f3_1_taken)
    _io_f3_meta_90 = mux(_tt_3_1_io_f3_resp_1_valid, _GEN_15, mux(_tt_2_1_io_f3_resp_1_valid, _GEN_14, _io_f3_meta_89))
    _io_f3_meta_91 = mux(_tt_5_1_io_f3_resp_1_valid, _GEN_17, mux(_tt_4_1_io_f3_resp_1_valid, _GEN_16, _io_f3_meta_90))
    _io_f3_meta_92 = mux((_tt_1_1_io_f3_resp_0_valid & _tt_0_1_io_f3_resp_0_valid), _tt_0_1_io_f3_resp_0_bits_ctr[2], io_resp_in_0_f3_0_taken)
    _io_f3_meta_93 = mux(_tt_3_1_io_f3_resp_0_valid, _GEN_1, mux(_tt_2_1_io_f3_resp_0_valid, _GEN_0, _io_f3_meta_92))
    _io_f3_meta_94 = mux(_tt_5_1_io_f3_resp_0_valid, _GEN_3, mux(_tt_4_1_io_f3_resp_0_valid, _GEN_2, _io_f3_meta_93))
    _io_f3_meta_95 = mux(_GEN_53[3], lit(3, width: 3), mux(_GEN_53[4], lit(4, width: 3), cat(lit(1, width: 1), (~_GEN_53[5]), lit(1, width: 1))))
    _io_f3_meta_96 = mux(_GEN_53[0], lit(0, width: 3), mux(_GEN_53[1], lit(1, width: 3), mux(_GEN_53[2], lit(2, width: 3), _io_f3_meta_95)))
    _io_f3_meta_97 = mux(_GEN_39[3], lit(3, width: 3), mux(_GEN_39[4], lit(4, width: 3), cat(lit(1, width: 1), (~_GEN_39[5]), lit(1, width: 1))))
    _io_f3_meta_98 = mux(_GEN_39[0], lit(0, width: 3), mux(_GEN_39[1], lit(1, width: 3), mux(_GEN_39[2], lit(2, width: 3), _io_f3_meta_97)))
    _io_f3_meta_99 = mux(_GEN_25[3], lit(3, width: 3), mux(_GEN_25[4], lit(4, width: 3), cat(lit(1, width: 1), (~_GEN_25[5]), lit(1, width: 1))))
    _io_f3_meta_100 = mux(_GEN_25[0], lit(0, width: 3), mux(_GEN_25[1], lit(1, width: 3), mux(_GEN_25[2], lit(2, width: 3), _io_f3_meta_99)))
    _io_f3_meta_101 = mux(_GEN_11[3], lit(3, width: 3), mux(_GEN_11[4], lit(4, width: 3), cat(lit(1, width: 1), (~_GEN_11[5]), lit(1, width: 1))))
    _io_f3_meta_102 = mux(_GEN_11[0], lit(0, width: 3), mux(_GEN_11[1], lit(1, width: 3), mux(_GEN_11[2], lit(2, width: 3), _io_f3_meta_101)))
    io_f3_meta <= cat(
      lit(0, width: 64), f3_meta_provider_3_valid, f3_meta_provider_3_bits, f3_meta_provider_2_valid,
      f3_meta_provider_2_bits, f3_meta_provider_1_valid, f3_meta_provider_1_bits,
      f3_meta_provider_0_valid, f3_meta_provider_0_bits, (_io_f3_meta_85 != io_resp_f3_3_taken_0),
      (_io_f3_meta_88 != io_resp_f3_2_taken_0), (_io_f3_meta_91 != io_resp_f3_1_taken_0),
      (_io_f3_meta_94 != io_resp_f3_0_taken_0),
      (_GEN_47 >> (f3_meta_provider_3_bits.resize(5) * lit(2, width: 5)).resize(5))[1..0],
      (_GEN_33 >> (f3_meta_provider_2_bits.resize(5) * lit(2, width: 5)).resize(5))[1..0],
      (_GEN_19 >> (f3_meta_provider_1_bits.resize(5) * lit(2, width: 5)).resize(5))[1..0],
      (_GEN_5 >> (f3_meta_provider_0_bits.resize(5) * lit(2, width: 5)).resize(5))[1..0],
      (_GEN_46 >> (f3_meta_provider_3_bits.resize(6) * lit(3, width: 6)).resize(6))[2..0],
      (_GEN_32 >> (f3_meta_provider_2_bits.resize(6) * lit(3, width: 6)).resize(6))[2..0],
      (_GEN_18 >> (f3_meta_provider_1_bits.resize(6) * lit(3, width: 6)).resize(6))[2..0],
      (_GEN_4 >> (f3_meta_provider_0_bits.resize(6) * lit(3, width: 6)).resize(6))[2..0],
      reduce_or(_GEN_53), mux(_alloc_entry_T_6[0], masked_entry_3, _io_f3_meta_96),
      reduce_or(_GEN_39), mux(_alloc_entry_T_4[0], masked_entry_2, _io_f3_meta_98),
      reduce_or(_GEN_25), mux(_alloc_entry_T_2[0], masked_entry_1, _io_f3_meta_100),
      reduce_or(_GEN_11), mux(_alloc_entry_T[0], masked_entry, _io_f3_meta_102)
    )
  end
end
