# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BranchPredictor.sv:64 (fixed configuration)
class BranchPredictor < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BranchPredictor"
  end

  input :clock
  input :reset
  input :io_f0_req_valid
  input :io_f0_req_bits_pc, width: 40
  input :io_f0_req_bits_ghist_old_history, width: 64
  output :io_resp_f1_preds_0_taken
  output :io_resp_f1_preds_0_is_br
  output :io_resp_f1_preds_0_is_jal
  output :io_resp_f1_preds_0_predicted_pc_valid
  output :io_resp_f1_preds_0_predicted_pc_bits, width: 40
  output :io_resp_f1_preds_1_taken
  output :io_resp_f1_preds_1_is_br
  output :io_resp_f1_preds_1_is_jal
  output :io_resp_f1_preds_1_predicted_pc_valid
  output :io_resp_f1_preds_1_predicted_pc_bits, width: 40
  output :io_resp_f1_preds_2_taken
  output :io_resp_f1_preds_2_is_br
  output :io_resp_f1_preds_2_is_jal
  output :io_resp_f1_preds_2_predicted_pc_valid
  output :io_resp_f1_preds_2_predicted_pc_bits, width: 40
  output :io_resp_f1_preds_3_taken
  output :io_resp_f1_preds_3_is_br
  output :io_resp_f1_preds_3_is_jal
  output :io_resp_f1_preds_3_predicted_pc_valid
  output :io_resp_f1_preds_3_predicted_pc_bits, width: 40
  output :io_resp_f2_preds_0_taken
  output :io_resp_f2_preds_0_is_br
  output :io_resp_f2_preds_0_is_jal
  output :io_resp_f2_preds_0_predicted_pc_valid
  output :io_resp_f2_preds_0_predicted_pc_bits, width: 40
  output :io_resp_f2_preds_1_taken
  output :io_resp_f2_preds_1_is_br
  output :io_resp_f2_preds_1_is_jal
  output :io_resp_f2_preds_1_predicted_pc_valid
  output :io_resp_f2_preds_1_predicted_pc_bits, width: 40
  output :io_resp_f2_preds_2_taken
  output :io_resp_f2_preds_2_is_br
  output :io_resp_f2_preds_2_is_jal
  output :io_resp_f2_preds_2_predicted_pc_valid
  output :io_resp_f2_preds_2_predicted_pc_bits, width: 40
  output :io_resp_f2_preds_3_taken
  output :io_resp_f2_preds_3_is_br
  output :io_resp_f2_preds_3_is_jal
  output :io_resp_f2_preds_3_predicted_pc_valid
  output :io_resp_f2_preds_3_predicted_pc_bits, width: 40
  output :io_resp_f3_pc, width: 40
  output :io_resp_f3_preds_0_taken
  output :io_resp_f3_preds_0_is_br
  output :io_resp_f3_preds_0_is_jal
  output :io_resp_f3_preds_0_predicted_pc_valid
  output :io_resp_f3_preds_0_predicted_pc_bits, width: 40
  output :io_resp_f3_preds_1_taken
  output :io_resp_f3_preds_1_is_br
  output :io_resp_f3_preds_1_is_jal
  output :io_resp_f3_preds_1_predicted_pc_valid
  output :io_resp_f3_preds_1_predicted_pc_bits, width: 40
  output :io_resp_f3_preds_2_taken
  output :io_resp_f3_preds_2_is_br
  output :io_resp_f3_preds_2_is_jal
  output :io_resp_f3_preds_2_predicted_pc_valid
  output :io_resp_f3_preds_2_predicted_pc_bits, width: 40
  output :io_resp_f3_preds_3_taken
  output :io_resp_f3_preds_3_is_br
  output :io_resp_f3_preds_3_is_jal
  output :io_resp_f3_preds_3_predicted_pc_valid
  output :io_resp_f3_preds_3_predicted_pc_bits, width: 40
  output :io_resp_f3_meta_0, width: 120
  input :io_f3_fire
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
  input :io_update_bits_cfi_is_br
  input :io_update_bits_cfi_is_jal
  input :io_update_bits_ghist_old_history, width: 64
  input :io_update_bits_target, width: 40
  input :io_update_bits_meta_0, width: 120

  wire :_banked_predictors_0_io_f0_mask_T, width: 7
  wire :banked_predictors_0_io_f1_ghist_REG, width: 64
  wire :io_resp_f1_pc_REG, width: 40
  wire :io_resp_f2_pc_REG, width: 40
  wire :io_resp_f3_pc_REG, width: 40
  wire :banked_predictors_0_io_f0_pc, width: 40
  wire :banked_predictors_0_io_f0_mask, width: 4
  wire :banked_predictors_0_io_update_bits_pc, width: 40

  instance :banked_predictors_0, ComposedBranchPredictorBank
  port :clock => [:banked_predictors_0, :clock]
  port :reset => [:banked_predictors_0, :reset]
  port :io_f0_req_valid => [:banked_predictors_0, :io_f0_valid]
  port :banked_predictors_0_io_f0_pc => [:banked_predictors_0, :io_f0_pc]
  port :banked_predictors_0_io_f0_mask => [:banked_predictors_0, :io_f0_mask]
  port :banked_predictors_0_io_f1_ghist_REG => [:banked_predictors_0, :io_f1_ghist]
  port [:banked_predictors_0, :io_resp_f1_0_taken] => :io_resp_f1_preds_0_taken
  port [:banked_predictors_0, :io_resp_f1_0_is_br] => :io_resp_f1_preds_0_is_br
  port [:banked_predictors_0, :io_resp_f1_0_is_jal] => :io_resp_f1_preds_0_is_jal
  port [:banked_predictors_0, :io_resp_f1_0_predicted_pc_valid] => :io_resp_f1_preds_0_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f1_0_predicted_pc_bits] => :io_resp_f1_preds_0_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f1_1_taken] => :io_resp_f1_preds_1_taken
  port [:banked_predictors_0, :io_resp_f1_1_is_br] => :io_resp_f1_preds_1_is_br
  port [:banked_predictors_0, :io_resp_f1_1_is_jal] => :io_resp_f1_preds_1_is_jal
  port [:banked_predictors_0, :io_resp_f1_1_predicted_pc_valid] => :io_resp_f1_preds_1_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f1_1_predicted_pc_bits] => :io_resp_f1_preds_1_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f1_2_taken] => :io_resp_f1_preds_2_taken
  port [:banked_predictors_0, :io_resp_f1_2_is_br] => :io_resp_f1_preds_2_is_br
  port [:banked_predictors_0, :io_resp_f1_2_is_jal] => :io_resp_f1_preds_2_is_jal
  port [:banked_predictors_0, :io_resp_f1_2_predicted_pc_valid] => :io_resp_f1_preds_2_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f1_2_predicted_pc_bits] => :io_resp_f1_preds_2_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f1_3_taken] => :io_resp_f1_preds_3_taken
  port [:banked_predictors_0, :io_resp_f1_3_is_br] => :io_resp_f1_preds_3_is_br
  port [:banked_predictors_0, :io_resp_f1_3_is_jal] => :io_resp_f1_preds_3_is_jal
  port [:banked_predictors_0, :io_resp_f1_3_predicted_pc_valid] => :io_resp_f1_preds_3_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f1_3_predicted_pc_bits] => :io_resp_f1_preds_3_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f2_0_taken] => :io_resp_f2_preds_0_taken
  port [:banked_predictors_0, :io_resp_f2_0_is_br] => :io_resp_f2_preds_0_is_br
  port [:banked_predictors_0, :io_resp_f2_0_is_jal] => :io_resp_f2_preds_0_is_jal
  port [:banked_predictors_0, :io_resp_f2_0_predicted_pc_valid] => :io_resp_f2_preds_0_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f2_0_predicted_pc_bits] => :io_resp_f2_preds_0_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f2_1_taken] => :io_resp_f2_preds_1_taken
  port [:banked_predictors_0, :io_resp_f2_1_is_br] => :io_resp_f2_preds_1_is_br
  port [:banked_predictors_0, :io_resp_f2_1_is_jal] => :io_resp_f2_preds_1_is_jal
  port [:banked_predictors_0, :io_resp_f2_1_predicted_pc_valid] => :io_resp_f2_preds_1_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f2_1_predicted_pc_bits] => :io_resp_f2_preds_1_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f2_2_taken] => :io_resp_f2_preds_2_taken
  port [:banked_predictors_0, :io_resp_f2_2_is_br] => :io_resp_f2_preds_2_is_br
  port [:banked_predictors_0, :io_resp_f2_2_is_jal] => :io_resp_f2_preds_2_is_jal
  port [:banked_predictors_0, :io_resp_f2_2_predicted_pc_valid] => :io_resp_f2_preds_2_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f2_2_predicted_pc_bits] => :io_resp_f2_preds_2_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f2_3_taken] => :io_resp_f2_preds_3_taken
  port [:banked_predictors_0, :io_resp_f2_3_is_br] => :io_resp_f2_preds_3_is_br
  port [:banked_predictors_0, :io_resp_f2_3_is_jal] => :io_resp_f2_preds_3_is_jal
  port [:banked_predictors_0, :io_resp_f2_3_predicted_pc_valid] => :io_resp_f2_preds_3_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f2_3_predicted_pc_bits] => :io_resp_f2_preds_3_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f3_0_taken] => :io_resp_f3_preds_0_taken
  port [:banked_predictors_0, :io_resp_f3_0_is_br] => :io_resp_f3_preds_0_is_br
  port [:banked_predictors_0, :io_resp_f3_0_is_jal] => :io_resp_f3_preds_0_is_jal
  port [:banked_predictors_0, :io_resp_f3_0_predicted_pc_valid] => :io_resp_f3_preds_0_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f3_0_predicted_pc_bits] => :io_resp_f3_preds_0_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f3_1_taken] => :io_resp_f3_preds_1_taken
  port [:banked_predictors_0, :io_resp_f3_1_is_br] => :io_resp_f3_preds_1_is_br
  port [:banked_predictors_0, :io_resp_f3_1_is_jal] => :io_resp_f3_preds_1_is_jal
  port [:banked_predictors_0, :io_resp_f3_1_predicted_pc_valid] => :io_resp_f3_preds_1_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f3_1_predicted_pc_bits] => :io_resp_f3_preds_1_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f3_2_taken] => :io_resp_f3_preds_2_taken
  port [:banked_predictors_0, :io_resp_f3_2_is_br] => :io_resp_f3_preds_2_is_br
  port [:banked_predictors_0, :io_resp_f3_2_is_jal] => :io_resp_f3_preds_2_is_jal
  port [:banked_predictors_0, :io_resp_f3_2_predicted_pc_valid] => :io_resp_f3_preds_2_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f3_2_predicted_pc_bits] => :io_resp_f3_preds_2_predicted_pc_bits
  port [:banked_predictors_0, :io_resp_f3_3_taken] => :io_resp_f3_preds_3_taken
  port [:banked_predictors_0, :io_resp_f3_3_is_br] => :io_resp_f3_preds_3_is_br
  port [:banked_predictors_0, :io_resp_f3_3_is_jal] => :io_resp_f3_preds_3_is_jal
  port [:banked_predictors_0, :io_resp_f3_3_predicted_pc_valid] => :io_resp_f3_preds_3_predicted_pc_valid
  port [:banked_predictors_0, :io_resp_f3_3_predicted_pc_bits] => :io_resp_f3_preds_3_predicted_pc_bits
  port [:banked_predictors_0, :io_f3_meta] => :io_resp_f3_meta_0
  port :io_f3_fire => [:banked_predictors_0, :io_f3_fire]
  port :io_update_valid => [:banked_predictors_0, :io_update_valid]
  port :io_update_bits_is_mispredict_update => [:banked_predictors_0, :io_update_bits_is_mispredict_update]
  port :io_update_bits_is_repair_update => [:banked_predictors_0, :io_update_bits_is_repair_update]
  port :io_update_bits_btb_mispredicts => [:banked_predictors_0, :io_update_bits_btb_mispredicts]
  port :banked_predictors_0_io_update_bits_pc => [:banked_predictors_0, :io_update_bits_pc]
  port :io_update_bits_br_mask => [:banked_predictors_0, :io_update_bits_br_mask]
  port :io_update_bits_cfi_idx_valid => [:banked_predictors_0, :io_update_bits_cfi_idx_valid]
  port :io_update_bits_cfi_idx_bits => [:banked_predictors_0, :io_update_bits_cfi_idx_bits]
  port :io_update_bits_cfi_taken => [:banked_predictors_0, :io_update_bits_cfi_taken]
  port :io_update_bits_cfi_mispredicted => [:banked_predictors_0, :io_update_bits_cfi_mispredicted]
  port :io_update_bits_cfi_is_br => [:banked_predictors_0, :io_update_bits_cfi_is_br]
  port :io_update_bits_cfi_is_jal => [:banked_predictors_0, :io_update_bits_cfi_is_jal]
  port :io_update_bits_ghist_old_history => [:banked_predictors_0, :io_update_bits_ghist]
  port :io_update_bits_target => [:banked_predictors_0, :io_update_bits_target]
  port :io_update_bits_meta_0 => [:banked_predictors_0, :io_update_bits_meta]

  sequential clock: :clock do
    banked_predictors_0_io_f1_ghist_REG <= io_f0_req_bits_ghist_old_history
    io_resp_f1_pc_REG <= io_f0_req_bits_pc
    io_resp_f2_pc_REG <= io_resp_f1_pc_REG
    io_resp_f3_pc_REG <= io_resp_f2_pc_REG
  end

  behavior do
    _banked_predictors_0_io_f0_mask_T <= (lit(15, width: 7) << io_f0_req_bits_pc[2..1])
    io_resp_f3_pc <= io_resp_f3_pc_REG
    banked_predictors_0_io_f0_pc <= cat(io_f0_req_bits_pc[39..3], lit(0, width: 3))
    banked_predictors_0_io_f0_mask <= _banked_predictors_0_io_f0_mask_T[3..0]
    banked_predictors_0_io_update_bits_pc <= cat(io_update_bits_pc[39..3], lit(0, width: 3))
  end
end
