# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/ComposedBranchPredictorBank.sv:2 (fixed configuration)
class ComposedBranchPredictorBank < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ComposedBranchPredictorBank"
  end

  input :clock
  input :reset
  input :io_f0_valid
  input :io_f0_pc, width: 40
  input :io_f0_mask, width: 4
  input :io_f1_ghist, width: 64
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
  input :io_update_bits_ghist, width: 64
  input :io_update_bits_target, width: 40
  input :io_update_bits_meta, width: 120

  wire :_ubtb_io_resp_f1_0_taken
  wire :_ubtb_io_resp_f1_0_is_br
  wire :_ubtb_io_resp_f1_0_is_jal
  wire :_ubtb_io_resp_f1_0_predicted_pc_valid
  wire :_ubtb_io_resp_f1_0_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f1_1_taken
  wire :_ubtb_io_resp_f1_1_is_br
  wire :_ubtb_io_resp_f1_1_is_jal
  wire :_ubtb_io_resp_f1_1_predicted_pc_valid
  wire :_ubtb_io_resp_f1_1_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f1_2_taken
  wire :_ubtb_io_resp_f1_2_is_br
  wire :_ubtb_io_resp_f1_2_is_jal
  wire :_ubtb_io_resp_f1_2_predicted_pc_valid
  wire :_ubtb_io_resp_f1_2_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f1_3_taken
  wire :_ubtb_io_resp_f1_3_is_br
  wire :_ubtb_io_resp_f1_3_is_jal
  wire :_ubtb_io_resp_f1_3_predicted_pc_valid
  wire :_ubtb_io_resp_f1_3_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f2_0_is_br
  wire :_ubtb_io_resp_f2_0_is_jal
  wire :_ubtb_io_resp_f2_0_predicted_pc_valid
  wire :_ubtb_io_resp_f2_0_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f2_1_is_br
  wire :_ubtb_io_resp_f2_1_is_jal
  wire :_ubtb_io_resp_f2_1_predicted_pc_valid
  wire :_ubtb_io_resp_f2_1_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f2_2_is_br
  wire :_ubtb_io_resp_f2_2_is_jal
  wire :_ubtb_io_resp_f2_2_predicted_pc_valid
  wire :_ubtb_io_resp_f2_2_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f2_3_is_br
  wire :_ubtb_io_resp_f2_3_is_jal
  wire :_ubtb_io_resp_f2_3_predicted_pc_valid
  wire :_ubtb_io_resp_f2_3_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f3_0_is_br
  wire :_ubtb_io_resp_f3_0_is_jal
  wire :_ubtb_io_resp_f3_0_predicted_pc_valid
  wire :_ubtb_io_resp_f3_0_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f3_1_is_br
  wire :_ubtb_io_resp_f3_1_is_jal
  wire :_ubtb_io_resp_f3_1_predicted_pc_valid
  wire :_ubtb_io_resp_f3_1_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f3_2_is_br
  wire :_ubtb_io_resp_f3_2_is_jal
  wire :_ubtb_io_resp_f3_2_predicted_pc_valid
  wire :_ubtb_io_resp_f3_2_predicted_pc_bits, width: 40
  wire :_ubtb_io_resp_f3_3_is_br
  wire :_ubtb_io_resp_f3_3_is_jal
  wire :_ubtb_io_resp_f3_3_predicted_pc_valid
  wire :_ubtb_io_resp_f3_3_predicted_pc_bits, width: 40
  wire :_ubtb_io_f3_meta, width: 120
  wire :_bim_io_resp_f1_0_taken
  wire :_bim_io_resp_f1_0_is_br
  wire :_bim_io_resp_f1_0_is_jal
  wire :_bim_io_resp_f1_0_predicted_pc_valid
  wire :_bim_io_resp_f1_0_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f1_1_taken
  wire :_bim_io_resp_f1_1_is_br
  wire :_bim_io_resp_f1_1_is_jal
  wire :_bim_io_resp_f1_1_predicted_pc_valid
  wire :_bim_io_resp_f1_1_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f1_2_taken
  wire :_bim_io_resp_f1_2_is_br
  wire :_bim_io_resp_f1_2_is_jal
  wire :_bim_io_resp_f1_2_predicted_pc_valid
  wire :_bim_io_resp_f1_2_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f1_3_taken
  wire :_bim_io_resp_f1_3_is_br
  wire :_bim_io_resp_f1_3_is_jal
  wire :_bim_io_resp_f1_3_predicted_pc_valid
  wire :_bim_io_resp_f1_3_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f2_0_taken
  wire :_bim_io_resp_f2_0_is_br
  wire :_bim_io_resp_f2_0_is_jal
  wire :_bim_io_resp_f2_0_predicted_pc_valid
  wire :_bim_io_resp_f2_0_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f2_1_taken
  wire :_bim_io_resp_f2_1_is_br
  wire :_bim_io_resp_f2_1_is_jal
  wire :_bim_io_resp_f2_1_predicted_pc_valid
  wire :_bim_io_resp_f2_1_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f2_2_taken
  wire :_bim_io_resp_f2_2_is_br
  wire :_bim_io_resp_f2_2_is_jal
  wire :_bim_io_resp_f2_2_predicted_pc_valid
  wire :_bim_io_resp_f2_2_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f2_3_taken
  wire :_bim_io_resp_f2_3_is_br
  wire :_bim_io_resp_f2_3_is_jal
  wire :_bim_io_resp_f2_3_predicted_pc_valid
  wire :_bim_io_resp_f2_3_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f3_0_taken
  wire :_bim_io_resp_f3_0_is_br
  wire :_bim_io_resp_f3_0_is_jal
  wire :_bim_io_resp_f3_0_predicted_pc_valid
  wire :_bim_io_resp_f3_0_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f3_1_taken
  wire :_bim_io_resp_f3_1_is_br
  wire :_bim_io_resp_f3_1_is_jal
  wire :_bim_io_resp_f3_1_predicted_pc_valid
  wire :_bim_io_resp_f3_1_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f3_2_taken
  wire :_bim_io_resp_f3_2_is_br
  wire :_bim_io_resp_f3_2_is_jal
  wire :_bim_io_resp_f3_2_predicted_pc_valid
  wire :_bim_io_resp_f3_2_predicted_pc_bits, width: 40
  wire :_bim_io_resp_f3_3_taken
  wire :_bim_io_resp_f3_3_is_br
  wire :_bim_io_resp_f3_3_is_jal
  wire :_bim_io_resp_f3_3_predicted_pc_valid
  wire :_bim_io_resp_f3_3_predicted_pc_bits, width: 40
  wire :_bim_io_f3_meta, width: 120
  wire :_btb_io_resp_f1_0_taken
  wire :_btb_io_resp_f1_0_is_br
  wire :_btb_io_resp_f1_0_is_jal
  wire :_btb_io_resp_f1_0_predicted_pc_valid
  wire :_btb_io_resp_f1_0_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f1_1_taken
  wire :_btb_io_resp_f1_1_is_br
  wire :_btb_io_resp_f1_1_is_jal
  wire :_btb_io_resp_f1_1_predicted_pc_valid
  wire :_btb_io_resp_f1_1_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f1_2_taken
  wire :_btb_io_resp_f1_2_is_br
  wire :_btb_io_resp_f1_2_is_jal
  wire :_btb_io_resp_f1_2_predicted_pc_valid
  wire :_btb_io_resp_f1_2_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f1_3_taken
  wire :_btb_io_resp_f1_3_is_br
  wire :_btb_io_resp_f1_3_is_jal
  wire :_btb_io_resp_f1_3_predicted_pc_valid
  wire :_btb_io_resp_f1_3_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f2_0_taken
  wire :_btb_io_resp_f2_0_is_br
  wire :_btb_io_resp_f2_0_is_jal
  wire :_btb_io_resp_f2_0_predicted_pc_valid
  wire :_btb_io_resp_f2_0_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f2_1_taken
  wire :_btb_io_resp_f2_1_is_br
  wire :_btb_io_resp_f2_1_is_jal
  wire :_btb_io_resp_f2_1_predicted_pc_valid
  wire :_btb_io_resp_f2_1_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f2_2_taken
  wire :_btb_io_resp_f2_2_is_br
  wire :_btb_io_resp_f2_2_is_jal
  wire :_btb_io_resp_f2_2_predicted_pc_valid
  wire :_btb_io_resp_f2_2_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f2_3_taken
  wire :_btb_io_resp_f2_3_is_br
  wire :_btb_io_resp_f2_3_is_jal
  wire :_btb_io_resp_f2_3_predicted_pc_valid
  wire :_btb_io_resp_f2_3_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f3_0_taken
  wire :_btb_io_resp_f3_0_is_br
  wire :_btb_io_resp_f3_0_is_jal
  wire :_btb_io_resp_f3_0_predicted_pc_valid
  wire :_btb_io_resp_f3_0_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f3_1_taken
  wire :_btb_io_resp_f3_1_is_br
  wire :_btb_io_resp_f3_1_is_jal
  wire :_btb_io_resp_f3_1_predicted_pc_valid
  wire :_btb_io_resp_f3_1_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f3_2_taken
  wire :_btb_io_resp_f3_2_is_br
  wire :_btb_io_resp_f3_2_is_jal
  wire :_btb_io_resp_f3_2_predicted_pc_valid
  wire :_btb_io_resp_f3_2_predicted_pc_bits, width: 40
  wire :_btb_io_resp_f3_3_taken
  wire :_btb_io_resp_f3_3_is_br
  wire :_btb_io_resp_f3_3_is_jal
  wire :_btb_io_resp_f3_3_predicted_pc_valid
  wire :_btb_io_resp_f3_3_predicted_pc_bits, width: 40
  wire :_btb_io_f3_meta, width: 120
  wire :_tage_io_resp_f1_0_taken
  wire :_tage_io_resp_f1_0_is_br
  wire :_tage_io_resp_f1_0_is_jal
  wire :_tage_io_resp_f1_0_predicted_pc_valid
  wire :_tage_io_resp_f1_0_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f1_1_taken
  wire :_tage_io_resp_f1_1_is_br
  wire :_tage_io_resp_f1_1_is_jal
  wire :_tage_io_resp_f1_1_predicted_pc_valid
  wire :_tage_io_resp_f1_1_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f1_2_taken
  wire :_tage_io_resp_f1_2_is_br
  wire :_tage_io_resp_f1_2_is_jal
  wire :_tage_io_resp_f1_2_predicted_pc_valid
  wire :_tage_io_resp_f1_2_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f1_3_taken
  wire :_tage_io_resp_f1_3_is_br
  wire :_tage_io_resp_f1_3_is_jal
  wire :_tage_io_resp_f1_3_predicted_pc_valid
  wire :_tage_io_resp_f1_3_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f2_0_taken
  wire :_tage_io_resp_f2_0_is_br
  wire :_tage_io_resp_f2_0_is_jal
  wire :_tage_io_resp_f2_0_predicted_pc_valid
  wire :_tage_io_resp_f2_0_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f2_1_taken
  wire :_tage_io_resp_f2_1_is_br
  wire :_tage_io_resp_f2_1_is_jal
  wire :_tage_io_resp_f2_1_predicted_pc_valid
  wire :_tage_io_resp_f2_1_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f2_2_taken
  wire :_tage_io_resp_f2_2_is_br
  wire :_tage_io_resp_f2_2_is_jal
  wire :_tage_io_resp_f2_2_predicted_pc_valid
  wire :_tage_io_resp_f2_2_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f2_3_taken
  wire :_tage_io_resp_f2_3_is_br
  wire :_tage_io_resp_f2_3_is_jal
  wire :_tage_io_resp_f2_3_predicted_pc_valid
  wire :_tage_io_resp_f2_3_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f3_0_taken
  wire :_tage_io_resp_f3_0_is_br
  wire :_tage_io_resp_f3_0_is_jal
  wire :_tage_io_resp_f3_0_predicted_pc_valid
  wire :_tage_io_resp_f3_0_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f3_1_taken
  wire :_tage_io_resp_f3_1_is_br
  wire :_tage_io_resp_f3_1_is_jal
  wire :_tage_io_resp_f3_1_predicted_pc_valid
  wire :_tage_io_resp_f3_1_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f3_2_taken
  wire :_tage_io_resp_f3_2_is_br
  wire :_tage_io_resp_f3_2_is_jal
  wire :_tage_io_resp_f3_2_predicted_pc_valid
  wire :_tage_io_resp_f3_2_predicted_pc_bits, width: 40
  wire :_tage_io_resp_f3_3_taken
  wire :_tage_io_resp_f3_3_is_br
  wire :_tage_io_resp_f3_3_is_jal
  wire :_tage_io_resp_f3_3_predicted_pc_valid
  wire :_tage_io_resp_f3_3_predicted_pc_bits, width: 40
  wire :_tage_io_f3_meta, width: 120
  wire :_loop_io_f3_meta, width: 120
  wire :loop_io_update_bits_meta, width: 120
  wire :tage_io_update_bits_meta, width: 120
  wire :btb_io_update_bits_meta, width: 120
  wire :ubtb_io_update_bits_meta, width: 120

  instance :loop, LoopBranchPredictorBank
  port :clock => [:loop, :clock]
  port :reset => [:loop, :reset]
  port :io_f0_valid => [:loop, :io_f0_valid]
  port :io_f0_pc => [:loop, :io_f0_pc]
  port :io_f0_mask => [:loop, :io_f0_mask]
  port :_tage_io_resp_f1_0_taken => [:loop, :io_resp_in_0_f1_0_taken]
  port :_tage_io_resp_f1_0_is_br => [:loop, :io_resp_in_0_f1_0_is_br]
  port :_tage_io_resp_f1_0_is_jal => [:loop, :io_resp_in_0_f1_0_is_jal]
  port :_tage_io_resp_f1_0_predicted_pc_valid => [:loop, :io_resp_in_0_f1_0_predicted_pc_valid]
  port :_tage_io_resp_f1_0_predicted_pc_bits => [:loop, :io_resp_in_0_f1_0_predicted_pc_bits]
  port :_tage_io_resp_f1_1_taken => [:loop, :io_resp_in_0_f1_1_taken]
  port :_tage_io_resp_f1_1_is_br => [:loop, :io_resp_in_0_f1_1_is_br]
  port :_tage_io_resp_f1_1_is_jal => [:loop, :io_resp_in_0_f1_1_is_jal]
  port :_tage_io_resp_f1_1_predicted_pc_valid => [:loop, :io_resp_in_0_f1_1_predicted_pc_valid]
  port :_tage_io_resp_f1_1_predicted_pc_bits => [:loop, :io_resp_in_0_f1_1_predicted_pc_bits]
  port :_tage_io_resp_f1_2_taken => [:loop, :io_resp_in_0_f1_2_taken]
  port :_tage_io_resp_f1_2_is_br => [:loop, :io_resp_in_0_f1_2_is_br]
  port :_tage_io_resp_f1_2_is_jal => [:loop, :io_resp_in_0_f1_2_is_jal]
  port :_tage_io_resp_f1_2_predicted_pc_valid => [:loop, :io_resp_in_0_f1_2_predicted_pc_valid]
  port :_tage_io_resp_f1_2_predicted_pc_bits => [:loop, :io_resp_in_0_f1_2_predicted_pc_bits]
  port :_tage_io_resp_f1_3_taken => [:loop, :io_resp_in_0_f1_3_taken]
  port :_tage_io_resp_f1_3_is_br => [:loop, :io_resp_in_0_f1_3_is_br]
  port :_tage_io_resp_f1_3_is_jal => [:loop, :io_resp_in_0_f1_3_is_jal]
  port :_tage_io_resp_f1_3_predicted_pc_valid => [:loop, :io_resp_in_0_f1_3_predicted_pc_valid]
  port :_tage_io_resp_f1_3_predicted_pc_bits => [:loop, :io_resp_in_0_f1_3_predicted_pc_bits]
  port :_tage_io_resp_f2_0_taken => [:loop, :io_resp_in_0_f2_0_taken]
  port :_tage_io_resp_f2_0_is_br => [:loop, :io_resp_in_0_f2_0_is_br]
  port :_tage_io_resp_f2_0_is_jal => [:loop, :io_resp_in_0_f2_0_is_jal]
  port :_tage_io_resp_f2_0_predicted_pc_valid => [:loop, :io_resp_in_0_f2_0_predicted_pc_valid]
  port :_tage_io_resp_f2_0_predicted_pc_bits => [:loop, :io_resp_in_0_f2_0_predicted_pc_bits]
  port :_tage_io_resp_f2_1_taken => [:loop, :io_resp_in_0_f2_1_taken]
  port :_tage_io_resp_f2_1_is_br => [:loop, :io_resp_in_0_f2_1_is_br]
  port :_tage_io_resp_f2_1_is_jal => [:loop, :io_resp_in_0_f2_1_is_jal]
  port :_tage_io_resp_f2_1_predicted_pc_valid => [:loop, :io_resp_in_0_f2_1_predicted_pc_valid]
  port :_tage_io_resp_f2_1_predicted_pc_bits => [:loop, :io_resp_in_0_f2_1_predicted_pc_bits]
  port :_tage_io_resp_f2_2_taken => [:loop, :io_resp_in_0_f2_2_taken]
  port :_tage_io_resp_f2_2_is_br => [:loop, :io_resp_in_0_f2_2_is_br]
  port :_tage_io_resp_f2_2_is_jal => [:loop, :io_resp_in_0_f2_2_is_jal]
  port :_tage_io_resp_f2_2_predicted_pc_valid => [:loop, :io_resp_in_0_f2_2_predicted_pc_valid]
  port :_tage_io_resp_f2_2_predicted_pc_bits => [:loop, :io_resp_in_0_f2_2_predicted_pc_bits]
  port :_tage_io_resp_f2_3_taken => [:loop, :io_resp_in_0_f2_3_taken]
  port :_tage_io_resp_f2_3_is_br => [:loop, :io_resp_in_0_f2_3_is_br]
  port :_tage_io_resp_f2_3_is_jal => [:loop, :io_resp_in_0_f2_3_is_jal]
  port :_tage_io_resp_f2_3_predicted_pc_valid => [:loop, :io_resp_in_0_f2_3_predicted_pc_valid]
  port :_tage_io_resp_f2_3_predicted_pc_bits => [:loop, :io_resp_in_0_f2_3_predicted_pc_bits]
  port :_tage_io_resp_f3_0_taken => [:loop, :io_resp_in_0_f3_0_taken]
  port :_tage_io_resp_f3_0_is_br => [:loop, :io_resp_in_0_f3_0_is_br]
  port :_tage_io_resp_f3_0_is_jal => [:loop, :io_resp_in_0_f3_0_is_jal]
  port :_tage_io_resp_f3_0_predicted_pc_valid => [:loop, :io_resp_in_0_f3_0_predicted_pc_valid]
  port :_tage_io_resp_f3_0_predicted_pc_bits => [:loop, :io_resp_in_0_f3_0_predicted_pc_bits]
  port :_tage_io_resp_f3_1_taken => [:loop, :io_resp_in_0_f3_1_taken]
  port :_tage_io_resp_f3_1_is_br => [:loop, :io_resp_in_0_f3_1_is_br]
  port :_tage_io_resp_f3_1_is_jal => [:loop, :io_resp_in_0_f3_1_is_jal]
  port :_tage_io_resp_f3_1_predicted_pc_valid => [:loop, :io_resp_in_0_f3_1_predicted_pc_valid]
  port :_tage_io_resp_f3_1_predicted_pc_bits => [:loop, :io_resp_in_0_f3_1_predicted_pc_bits]
  port :_tage_io_resp_f3_2_taken => [:loop, :io_resp_in_0_f3_2_taken]
  port :_tage_io_resp_f3_2_is_br => [:loop, :io_resp_in_0_f3_2_is_br]
  port :_tage_io_resp_f3_2_is_jal => [:loop, :io_resp_in_0_f3_2_is_jal]
  port :_tage_io_resp_f3_2_predicted_pc_valid => [:loop, :io_resp_in_0_f3_2_predicted_pc_valid]
  port :_tage_io_resp_f3_2_predicted_pc_bits => [:loop, :io_resp_in_0_f3_2_predicted_pc_bits]
  port :_tage_io_resp_f3_3_taken => [:loop, :io_resp_in_0_f3_3_taken]
  port :_tage_io_resp_f3_3_is_br => [:loop, :io_resp_in_0_f3_3_is_br]
  port :_tage_io_resp_f3_3_is_jal => [:loop, :io_resp_in_0_f3_3_is_jal]
  port :_tage_io_resp_f3_3_predicted_pc_valid => [:loop, :io_resp_in_0_f3_3_predicted_pc_valid]
  port :_tage_io_resp_f3_3_predicted_pc_bits => [:loop, :io_resp_in_0_f3_3_predicted_pc_bits]
  port [:loop, :io_resp_f1_0_taken] => :io_resp_f1_0_taken
  port [:loop, :io_resp_f1_0_is_br] => :io_resp_f1_0_is_br
  port [:loop, :io_resp_f1_0_is_jal] => :io_resp_f1_0_is_jal
  port [:loop, :io_resp_f1_0_predicted_pc_valid] => :io_resp_f1_0_predicted_pc_valid
  port [:loop, :io_resp_f1_0_predicted_pc_bits] => :io_resp_f1_0_predicted_pc_bits
  port [:loop, :io_resp_f1_1_taken] => :io_resp_f1_1_taken
  port [:loop, :io_resp_f1_1_is_br] => :io_resp_f1_1_is_br
  port [:loop, :io_resp_f1_1_is_jal] => :io_resp_f1_1_is_jal
  port [:loop, :io_resp_f1_1_predicted_pc_valid] => :io_resp_f1_1_predicted_pc_valid
  port [:loop, :io_resp_f1_1_predicted_pc_bits] => :io_resp_f1_1_predicted_pc_bits
  port [:loop, :io_resp_f1_2_taken] => :io_resp_f1_2_taken
  port [:loop, :io_resp_f1_2_is_br] => :io_resp_f1_2_is_br
  port [:loop, :io_resp_f1_2_is_jal] => :io_resp_f1_2_is_jal
  port [:loop, :io_resp_f1_2_predicted_pc_valid] => :io_resp_f1_2_predicted_pc_valid
  port [:loop, :io_resp_f1_2_predicted_pc_bits] => :io_resp_f1_2_predicted_pc_bits
  port [:loop, :io_resp_f1_3_taken] => :io_resp_f1_3_taken
  port [:loop, :io_resp_f1_3_is_br] => :io_resp_f1_3_is_br
  port [:loop, :io_resp_f1_3_is_jal] => :io_resp_f1_3_is_jal
  port [:loop, :io_resp_f1_3_predicted_pc_valid] => :io_resp_f1_3_predicted_pc_valid
  port [:loop, :io_resp_f1_3_predicted_pc_bits] => :io_resp_f1_3_predicted_pc_bits
  port [:loop, :io_resp_f2_0_taken] => :io_resp_f2_0_taken
  port [:loop, :io_resp_f2_0_is_br] => :io_resp_f2_0_is_br
  port [:loop, :io_resp_f2_0_is_jal] => :io_resp_f2_0_is_jal
  port [:loop, :io_resp_f2_0_predicted_pc_valid] => :io_resp_f2_0_predicted_pc_valid
  port [:loop, :io_resp_f2_0_predicted_pc_bits] => :io_resp_f2_0_predicted_pc_bits
  port [:loop, :io_resp_f2_1_taken] => :io_resp_f2_1_taken
  port [:loop, :io_resp_f2_1_is_br] => :io_resp_f2_1_is_br
  port [:loop, :io_resp_f2_1_is_jal] => :io_resp_f2_1_is_jal
  port [:loop, :io_resp_f2_1_predicted_pc_valid] => :io_resp_f2_1_predicted_pc_valid
  port [:loop, :io_resp_f2_1_predicted_pc_bits] => :io_resp_f2_1_predicted_pc_bits
  port [:loop, :io_resp_f2_2_taken] => :io_resp_f2_2_taken
  port [:loop, :io_resp_f2_2_is_br] => :io_resp_f2_2_is_br
  port [:loop, :io_resp_f2_2_is_jal] => :io_resp_f2_2_is_jal
  port [:loop, :io_resp_f2_2_predicted_pc_valid] => :io_resp_f2_2_predicted_pc_valid
  port [:loop, :io_resp_f2_2_predicted_pc_bits] => :io_resp_f2_2_predicted_pc_bits
  port [:loop, :io_resp_f2_3_taken] => :io_resp_f2_3_taken
  port [:loop, :io_resp_f2_3_is_br] => :io_resp_f2_3_is_br
  port [:loop, :io_resp_f2_3_is_jal] => :io_resp_f2_3_is_jal
  port [:loop, :io_resp_f2_3_predicted_pc_valid] => :io_resp_f2_3_predicted_pc_valid
  port [:loop, :io_resp_f2_3_predicted_pc_bits] => :io_resp_f2_3_predicted_pc_bits
  port [:loop, :io_resp_f3_0_taken] => :io_resp_f3_0_taken
  port [:loop, :io_resp_f3_0_is_br] => :io_resp_f3_0_is_br
  port [:loop, :io_resp_f3_0_is_jal] => :io_resp_f3_0_is_jal
  port [:loop, :io_resp_f3_0_predicted_pc_valid] => :io_resp_f3_0_predicted_pc_valid
  port [:loop, :io_resp_f3_0_predicted_pc_bits] => :io_resp_f3_0_predicted_pc_bits
  port [:loop, :io_resp_f3_1_taken] => :io_resp_f3_1_taken
  port [:loop, :io_resp_f3_1_is_br] => :io_resp_f3_1_is_br
  port [:loop, :io_resp_f3_1_is_jal] => :io_resp_f3_1_is_jal
  port [:loop, :io_resp_f3_1_predicted_pc_valid] => :io_resp_f3_1_predicted_pc_valid
  port [:loop, :io_resp_f3_1_predicted_pc_bits] => :io_resp_f3_1_predicted_pc_bits
  port [:loop, :io_resp_f3_2_taken] => :io_resp_f3_2_taken
  port [:loop, :io_resp_f3_2_is_br] => :io_resp_f3_2_is_br
  port [:loop, :io_resp_f3_2_is_jal] => :io_resp_f3_2_is_jal
  port [:loop, :io_resp_f3_2_predicted_pc_valid] => :io_resp_f3_2_predicted_pc_valid
  port [:loop, :io_resp_f3_2_predicted_pc_bits] => :io_resp_f3_2_predicted_pc_bits
  port [:loop, :io_resp_f3_3_taken] => :io_resp_f3_3_taken
  port [:loop, :io_resp_f3_3_is_br] => :io_resp_f3_3_is_br
  port [:loop, :io_resp_f3_3_is_jal] => :io_resp_f3_3_is_jal
  port [:loop, :io_resp_f3_3_predicted_pc_valid] => :io_resp_f3_3_predicted_pc_valid
  port [:loop, :io_resp_f3_3_predicted_pc_bits] => :io_resp_f3_3_predicted_pc_bits
  port [:loop, :io_f3_meta] => :_loop_io_f3_meta
  port :io_f3_fire => [:loop, :io_f3_fire]
  port :io_update_valid => [:loop, :io_update_valid]
  port :io_update_bits_is_mispredict_update => [:loop, :io_update_bits_is_mispredict_update]
  port :io_update_bits_is_repair_update => [:loop, :io_update_bits_is_repair_update]
  port :io_update_bits_pc => [:loop, :io_update_bits_pc]
  port :io_update_bits_br_mask => [:loop, :io_update_bits_br_mask]
  port :io_update_bits_cfi_mispredicted => [:loop, :io_update_bits_cfi_mispredicted]
  port :loop_io_update_bits_meta => [:loop, :io_update_bits_meta]

  instance :tage, TageBranchPredictorBank
  port :clock => [:tage, :clock]
  port :reset => [:tage, :reset]
  port :io_f0_valid => [:tage, :io_f0_valid]
  port :io_f0_pc => [:tage, :io_f0_pc]
  port :io_f1_ghist => [:tage, :io_f1_ghist]
  port :_btb_io_resp_f1_0_taken => [:tage, :io_resp_in_0_f1_0_taken]
  port :_btb_io_resp_f1_0_is_br => [:tage, :io_resp_in_0_f1_0_is_br]
  port :_btb_io_resp_f1_0_is_jal => [:tage, :io_resp_in_0_f1_0_is_jal]
  port :_btb_io_resp_f1_0_predicted_pc_valid => [:tage, :io_resp_in_0_f1_0_predicted_pc_valid]
  port :_btb_io_resp_f1_0_predicted_pc_bits => [:tage, :io_resp_in_0_f1_0_predicted_pc_bits]
  port :_btb_io_resp_f1_1_taken => [:tage, :io_resp_in_0_f1_1_taken]
  port :_btb_io_resp_f1_1_is_br => [:tage, :io_resp_in_0_f1_1_is_br]
  port :_btb_io_resp_f1_1_is_jal => [:tage, :io_resp_in_0_f1_1_is_jal]
  port :_btb_io_resp_f1_1_predicted_pc_valid => [:tage, :io_resp_in_0_f1_1_predicted_pc_valid]
  port :_btb_io_resp_f1_1_predicted_pc_bits => [:tage, :io_resp_in_0_f1_1_predicted_pc_bits]
  port :_btb_io_resp_f1_2_taken => [:tage, :io_resp_in_0_f1_2_taken]
  port :_btb_io_resp_f1_2_is_br => [:tage, :io_resp_in_0_f1_2_is_br]
  port :_btb_io_resp_f1_2_is_jal => [:tage, :io_resp_in_0_f1_2_is_jal]
  port :_btb_io_resp_f1_2_predicted_pc_valid => [:tage, :io_resp_in_0_f1_2_predicted_pc_valid]
  port :_btb_io_resp_f1_2_predicted_pc_bits => [:tage, :io_resp_in_0_f1_2_predicted_pc_bits]
  port :_btb_io_resp_f1_3_taken => [:tage, :io_resp_in_0_f1_3_taken]
  port :_btb_io_resp_f1_3_is_br => [:tage, :io_resp_in_0_f1_3_is_br]
  port :_btb_io_resp_f1_3_is_jal => [:tage, :io_resp_in_0_f1_3_is_jal]
  port :_btb_io_resp_f1_3_predicted_pc_valid => [:tage, :io_resp_in_0_f1_3_predicted_pc_valid]
  port :_btb_io_resp_f1_3_predicted_pc_bits => [:tage, :io_resp_in_0_f1_3_predicted_pc_bits]
  port :_btb_io_resp_f2_0_taken => [:tage, :io_resp_in_0_f2_0_taken]
  port :_btb_io_resp_f2_0_is_br => [:tage, :io_resp_in_0_f2_0_is_br]
  port :_btb_io_resp_f2_0_is_jal => [:tage, :io_resp_in_0_f2_0_is_jal]
  port :_btb_io_resp_f2_0_predicted_pc_valid => [:tage, :io_resp_in_0_f2_0_predicted_pc_valid]
  port :_btb_io_resp_f2_0_predicted_pc_bits => [:tage, :io_resp_in_0_f2_0_predicted_pc_bits]
  port :_btb_io_resp_f2_1_taken => [:tage, :io_resp_in_0_f2_1_taken]
  port :_btb_io_resp_f2_1_is_br => [:tage, :io_resp_in_0_f2_1_is_br]
  port :_btb_io_resp_f2_1_is_jal => [:tage, :io_resp_in_0_f2_1_is_jal]
  port :_btb_io_resp_f2_1_predicted_pc_valid => [:tage, :io_resp_in_0_f2_1_predicted_pc_valid]
  port :_btb_io_resp_f2_1_predicted_pc_bits => [:tage, :io_resp_in_0_f2_1_predicted_pc_bits]
  port :_btb_io_resp_f2_2_taken => [:tage, :io_resp_in_0_f2_2_taken]
  port :_btb_io_resp_f2_2_is_br => [:tage, :io_resp_in_0_f2_2_is_br]
  port :_btb_io_resp_f2_2_is_jal => [:tage, :io_resp_in_0_f2_2_is_jal]
  port :_btb_io_resp_f2_2_predicted_pc_valid => [:tage, :io_resp_in_0_f2_2_predicted_pc_valid]
  port :_btb_io_resp_f2_2_predicted_pc_bits => [:tage, :io_resp_in_0_f2_2_predicted_pc_bits]
  port :_btb_io_resp_f2_3_taken => [:tage, :io_resp_in_0_f2_3_taken]
  port :_btb_io_resp_f2_3_is_br => [:tage, :io_resp_in_0_f2_3_is_br]
  port :_btb_io_resp_f2_3_is_jal => [:tage, :io_resp_in_0_f2_3_is_jal]
  port :_btb_io_resp_f2_3_predicted_pc_valid => [:tage, :io_resp_in_0_f2_3_predicted_pc_valid]
  port :_btb_io_resp_f2_3_predicted_pc_bits => [:tage, :io_resp_in_0_f2_3_predicted_pc_bits]
  port :_btb_io_resp_f3_0_taken => [:tage, :io_resp_in_0_f3_0_taken]
  port :_btb_io_resp_f3_0_is_br => [:tage, :io_resp_in_0_f3_0_is_br]
  port :_btb_io_resp_f3_0_is_jal => [:tage, :io_resp_in_0_f3_0_is_jal]
  port :_btb_io_resp_f3_0_predicted_pc_valid => [:tage, :io_resp_in_0_f3_0_predicted_pc_valid]
  port :_btb_io_resp_f3_0_predicted_pc_bits => [:tage, :io_resp_in_0_f3_0_predicted_pc_bits]
  port :_btb_io_resp_f3_1_taken => [:tage, :io_resp_in_0_f3_1_taken]
  port :_btb_io_resp_f3_1_is_br => [:tage, :io_resp_in_0_f3_1_is_br]
  port :_btb_io_resp_f3_1_is_jal => [:tage, :io_resp_in_0_f3_1_is_jal]
  port :_btb_io_resp_f3_1_predicted_pc_valid => [:tage, :io_resp_in_0_f3_1_predicted_pc_valid]
  port :_btb_io_resp_f3_1_predicted_pc_bits => [:tage, :io_resp_in_0_f3_1_predicted_pc_bits]
  port :_btb_io_resp_f3_2_taken => [:tage, :io_resp_in_0_f3_2_taken]
  port :_btb_io_resp_f3_2_is_br => [:tage, :io_resp_in_0_f3_2_is_br]
  port :_btb_io_resp_f3_2_is_jal => [:tage, :io_resp_in_0_f3_2_is_jal]
  port :_btb_io_resp_f3_2_predicted_pc_valid => [:tage, :io_resp_in_0_f3_2_predicted_pc_valid]
  port :_btb_io_resp_f3_2_predicted_pc_bits => [:tage, :io_resp_in_0_f3_2_predicted_pc_bits]
  port :_btb_io_resp_f3_3_taken => [:tage, :io_resp_in_0_f3_3_taken]
  port :_btb_io_resp_f3_3_is_br => [:tage, :io_resp_in_0_f3_3_is_br]
  port :_btb_io_resp_f3_3_is_jal => [:tage, :io_resp_in_0_f3_3_is_jal]
  port :_btb_io_resp_f3_3_predicted_pc_valid => [:tage, :io_resp_in_0_f3_3_predicted_pc_valid]
  port :_btb_io_resp_f3_3_predicted_pc_bits => [:tage, :io_resp_in_0_f3_3_predicted_pc_bits]
  port [:tage, :io_resp_f1_0_taken] => :_tage_io_resp_f1_0_taken
  port [:tage, :io_resp_f1_0_is_br] => :_tage_io_resp_f1_0_is_br
  port [:tage, :io_resp_f1_0_is_jal] => :_tage_io_resp_f1_0_is_jal
  port [:tage, :io_resp_f1_0_predicted_pc_valid] => :_tage_io_resp_f1_0_predicted_pc_valid
  port [:tage, :io_resp_f1_0_predicted_pc_bits] => :_tage_io_resp_f1_0_predicted_pc_bits
  port [:tage, :io_resp_f1_1_taken] => :_tage_io_resp_f1_1_taken
  port [:tage, :io_resp_f1_1_is_br] => :_tage_io_resp_f1_1_is_br
  port [:tage, :io_resp_f1_1_is_jal] => :_tage_io_resp_f1_1_is_jal
  port [:tage, :io_resp_f1_1_predicted_pc_valid] => :_tage_io_resp_f1_1_predicted_pc_valid
  port [:tage, :io_resp_f1_1_predicted_pc_bits] => :_tage_io_resp_f1_1_predicted_pc_bits
  port [:tage, :io_resp_f1_2_taken] => :_tage_io_resp_f1_2_taken
  port [:tage, :io_resp_f1_2_is_br] => :_tage_io_resp_f1_2_is_br
  port [:tage, :io_resp_f1_2_is_jal] => :_tage_io_resp_f1_2_is_jal
  port [:tage, :io_resp_f1_2_predicted_pc_valid] => :_tage_io_resp_f1_2_predicted_pc_valid
  port [:tage, :io_resp_f1_2_predicted_pc_bits] => :_tage_io_resp_f1_2_predicted_pc_bits
  port [:tage, :io_resp_f1_3_taken] => :_tage_io_resp_f1_3_taken
  port [:tage, :io_resp_f1_3_is_br] => :_tage_io_resp_f1_3_is_br
  port [:tage, :io_resp_f1_3_is_jal] => :_tage_io_resp_f1_3_is_jal
  port [:tage, :io_resp_f1_3_predicted_pc_valid] => :_tage_io_resp_f1_3_predicted_pc_valid
  port [:tage, :io_resp_f1_3_predicted_pc_bits] => :_tage_io_resp_f1_3_predicted_pc_bits
  port [:tage, :io_resp_f2_0_taken] => :_tage_io_resp_f2_0_taken
  port [:tage, :io_resp_f2_0_is_br] => :_tage_io_resp_f2_0_is_br
  port [:tage, :io_resp_f2_0_is_jal] => :_tage_io_resp_f2_0_is_jal
  port [:tage, :io_resp_f2_0_predicted_pc_valid] => :_tage_io_resp_f2_0_predicted_pc_valid
  port [:tage, :io_resp_f2_0_predicted_pc_bits] => :_tage_io_resp_f2_0_predicted_pc_bits
  port [:tage, :io_resp_f2_1_taken] => :_tage_io_resp_f2_1_taken
  port [:tage, :io_resp_f2_1_is_br] => :_tage_io_resp_f2_1_is_br
  port [:tage, :io_resp_f2_1_is_jal] => :_tage_io_resp_f2_1_is_jal
  port [:tage, :io_resp_f2_1_predicted_pc_valid] => :_tage_io_resp_f2_1_predicted_pc_valid
  port [:tage, :io_resp_f2_1_predicted_pc_bits] => :_tage_io_resp_f2_1_predicted_pc_bits
  port [:tage, :io_resp_f2_2_taken] => :_tage_io_resp_f2_2_taken
  port [:tage, :io_resp_f2_2_is_br] => :_tage_io_resp_f2_2_is_br
  port [:tage, :io_resp_f2_2_is_jal] => :_tage_io_resp_f2_2_is_jal
  port [:tage, :io_resp_f2_2_predicted_pc_valid] => :_tage_io_resp_f2_2_predicted_pc_valid
  port [:tage, :io_resp_f2_2_predicted_pc_bits] => :_tage_io_resp_f2_2_predicted_pc_bits
  port [:tage, :io_resp_f2_3_taken] => :_tage_io_resp_f2_3_taken
  port [:tage, :io_resp_f2_3_is_br] => :_tage_io_resp_f2_3_is_br
  port [:tage, :io_resp_f2_3_is_jal] => :_tage_io_resp_f2_3_is_jal
  port [:tage, :io_resp_f2_3_predicted_pc_valid] => :_tage_io_resp_f2_3_predicted_pc_valid
  port [:tage, :io_resp_f2_3_predicted_pc_bits] => :_tage_io_resp_f2_3_predicted_pc_bits
  port [:tage, :io_resp_f3_0_taken] => :_tage_io_resp_f3_0_taken
  port [:tage, :io_resp_f3_0_is_br] => :_tage_io_resp_f3_0_is_br
  port [:tage, :io_resp_f3_0_is_jal] => :_tage_io_resp_f3_0_is_jal
  port [:tage, :io_resp_f3_0_predicted_pc_valid] => :_tage_io_resp_f3_0_predicted_pc_valid
  port [:tage, :io_resp_f3_0_predicted_pc_bits] => :_tage_io_resp_f3_0_predicted_pc_bits
  port [:tage, :io_resp_f3_1_taken] => :_tage_io_resp_f3_1_taken
  port [:tage, :io_resp_f3_1_is_br] => :_tage_io_resp_f3_1_is_br
  port [:tage, :io_resp_f3_1_is_jal] => :_tage_io_resp_f3_1_is_jal
  port [:tage, :io_resp_f3_1_predicted_pc_valid] => :_tage_io_resp_f3_1_predicted_pc_valid
  port [:tage, :io_resp_f3_1_predicted_pc_bits] => :_tage_io_resp_f3_1_predicted_pc_bits
  port [:tage, :io_resp_f3_2_taken] => :_tage_io_resp_f3_2_taken
  port [:tage, :io_resp_f3_2_is_br] => :_tage_io_resp_f3_2_is_br
  port [:tage, :io_resp_f3_2_is_jal] => :_tage_io_resp_f3_2_is_jal
  port [:tage, :io_resp_f3_2_predicted_pc_valid] => :_tage_io_resp_f3_2_predicted_pc_valid
  port [:tage, :io_resp_f3_2_predicted_pc_bits] => :_tage_io_resp_f3_2_predicted_pc_bits
  port [:tage, :io_resp_f3_3_taken] => :_tage_io_resp_f3_3_taken
  port [:tage, :io_resp_f3_3_is_br] => :_tage_io_resp_f3_3_is_br
  port [:tage, :io_resp_f3_3_is_jal] => :_tage_io_resp_f3_3_is_jal
  port [:tage, :io_resp_f3_3_predicted_pc_valid] => :_tage_io_resp_f3_3_predicted_pc_valid
  port [:tage, :io_resp_f3_3_predicted_pc_bits] => :_tage_io_resp_f3_3_predicted_pc_bits
  port [:tage, :io_f3_meta] => :_tage_io_f3_meta
  port :io_update_valid => [:tage, :io_update_valid]
  port :io_update_bits_is_mispredict_update => [:tage, :io_update_bits_is_mispredict_update]
  port :io_update_bits_is_repair_update => [:tage, :io_update_bits_is_repair_update]
  port :io_update_bits_btb_mispredicts => [:tage, :io_update_bits_btb_mispredicts]
  port :io_update_bits_pc => [:tage, :io_update_bits_pc]
  port :io_update_bits_br_mask => [:tage, :io_update_bits_br_mask]
  port :io_update_bits_cfi_idx_valid => [:tage, :io_update_bits_cfi_idx_valid]
  port :io_update_bits_cfi_idx_bits => [:tage, :io_update_bits_cfi_idx_bits]
  port :io_update_bits_cfi_taken => [:tage, :io_update_bits_cfi_taken]
  port :io_update_bits_cfi_mispredicted => [:tage, :io_update_bits_cfi_mispredicted]
  port :io_update_bits_ghist => [:tage, :io_update_bits_ghist]
  port :tage_io_update_bits_meta => [:tage, :io_update_bits_meta]

  instance :btb, BtbBranchPredictorBank
  port :clock => [:btb, :clock]
  port :reset => [:btb, :reset]
  port :io_f0_valid => [:btb, :io_f0_valid]
  port :io_f0_pc => [:btb, :io_f0_pc]
  port :_bim_io_resp_f1_0_taken => [:btb, :io_resp_in_0_f1_0_taken]
  port :_bim_io_resp_f1_0_is_br => [:btb, :io_resp_in_0_f1_0_is_br]
  port :_bim_io_resp_f1_0_is_jal => [:btb, :io_resp_in_0_f1_0_is_jal]
  port :_bim_io_resp_f1_0_predicted_pc_valid => [:btb, :io_resp_in_0_f1_0_predicted_pc_valid]
  port :_bim_io_resp_f1_0_predicted_pc_bits => [:btb, :io_resp_in_0_f1_0_predicted_pc_bits]
  port :_bim_io_resp_f1_1_taken => [:btb, :io_resp_in_0_f1_1_taken]
  port :_bim_io_resp_f1_1_is_br => [:btb, :io_resp_in_0_f1_1_is_br]
  port :_bim_io_resp_f1_1_is_jal => [:btb, :io_resp_in_0_f1_1_is_jal]
  port :_bim_io_resp_f1_1_predicted_pc_valid => [:btb, :io_resp_in_0_f1_1_predicted_pc_valid]
  port :_bim_io_resp_f1_1_predicted_pc_bits => [:btb, :io_resp_in_0_f1_1_predicted_pc_bits]
  port :_bim_io_resp_f1_2_taken => [:btb, :io_resp_in_0_f1_2_taken]
  port :_bim_io_resp_f1_2_is_br => [:btb, :io_resp_in_0_f1_2_is_br]
  port :_bim_io_resp_f1_2_is_jal => [:btb, :io_resp_in_0_f1_2_is_jal]
  port :_bim_io_resp_f1_2_predicted_pc_valid => [:btb, :io_resp_in_0_f1_2_predicted_pc_valid]
  port :_bim_io_resp_f1_2_predicted_pc_bits => [:btb, :io_resp_in_0_f1_2_predicted_pc_bits]
  port :_bim_io_resp_f1_3_taken => [:btb, :io_resp_in_0_f1_3_taken]
  port :_bim_io_resp_f1_3_is_br => [:btb, :io_resp_in_0_f1_3_is_br]
  port :_bim_io_resp_f1_3_is_jal => [:btb, :io_resp_in_0_f1_3_is_jal]
  port :_bim_io_resp_f1_3_predicted_pc_valid => [:btb, :io_resp_in_0_f1_3_predicted_pc_valid]
  port :_bim_io_resp_f1_3_predicted_pc_bits => [:btb, :io_resp_in_0_f1_3_predicted_pc_bits]
  port :_bim_io_resp_f2_0_taken => [:btb, :io_resp_in_0_f2_0_taken]
  port :_bim_io_resp_f2_0_is_br => [:btb, :io_resp_in_0_f2_0_is_br]
  port :_bim_io_resp_f2_0_is_jal => [:btb, :io_resp_in_0_f2_0_is_jal]
  port :_bim_io_resp_f2_0_predicted_pc_valid => [:btb, :io_resp_in_0_f2_0_predicted_pc_valid]
  port :_bim_io_resp_f2_0_predicted_pc_bits => [:btb, :io_resp_in_0_f2_0_predicted_pc_bits]
  port :_bim_io_resp_f2_1_taken => [:btb, :io_resp_in_0_f2_1_taken]
  port :_bim_io_resp_f2_1_is_br => [:btb, :io_resp_in_0_f2_1_is_br]
  port :_bim_io_resp_f2_1_is_jal => [:btb, :io_resp_in_0_f2_1_is_jal]
  port :_bim_io_resp_f2_1_predicted_pc_valid => [:btb, :io_resp_in_0_f2_1_predicted_pc_valid]
  port :_bim_io_resp_f2_1_predicted_pc_bits => [:btb, :io_resp_in_0_f2_1_predicted_pc_bits]
  port :_bim_io_resp_f2_2_taken => [:btb, :io_resp_in_0_f2_2_taken]
  port :_bim_io_resp_f2_2_is_br => [:btb, :io_resp_in_0_f2_2_is_br]
  port :_bim_io_resp_f2_2_is_jal => [:btb, :io_resp_in_0_f2_2_is_jal]
  port :_bim_io_resp_f2_2_predicted_pc_valid => [:btb, :io_resp_in_0_f2_2_predicted_pc_valid]
  port :_bim_io_resp_f2_2_predicted_pc_bits => [:btb, :io_resp_in_0_f2_2_predicted_pc_bits]
  port :_bim_io_resp_f2_3_taken => [:btb, :io_resp_in_0_f2_3_taken]
  port :_bim_io_resp_f2_3_is_br => [:btb, :io_resp_in_0_f2_3_is_br]
  port :_bim_io_resp_f2_3_is_jal => [:btb, :io_resp_in_0_f2_3_is_jal]
  port :_bim_io_resp_f2_3_predicted_pc_valid => [:btb, :io_resp_in_0_f2_3_predicted_pc_valid]
  port :_bim_io_resp_f2_3_predicted_pc_bits => [:btb, :io_resp_in_0_f2_3_predicted_pc_bits]
  port :_bim_io_resp_f3_0_taken => [:btb, :io_resp_in_0_f3_0_taken]
  port :_bim_io_resp_f3_0_is_br => [:btb, :io_resp_in_0_f3_0_is_br]
  port :_bim_io_resp_f3_0_is_jal => [:btb, :io_resp_in_0_f3_0_is_jal]
  port :_bim_io_resp_f3_0_predicted_pc_valid => [:btb, :io_resp_in_0_f3_0_predicted_pc_valid]
  port :_bim_io_resp_f3_0_predicted_pc_bits => [:btb, :io_resp_in_0_f3_0_predicted_pc_bits]
  port :_bim_io_resp_f3_1_taken => [:btb, :io_resp_in_0_f3_1_taken]
  port :_bim_io_resp_f3_1_is_br => [:btb, :io_resp_in_0_f3_1_is_br]
  port :_bim_io_resp_f3_1_is_jal => [:btb, :io_resp_in_0_f3_1_is_jal]
  port :_bim_io_resp_f3_1_predicted_pc_valid => [:btb, :io_resp_in_0_f3_1_predicted_pc_valid]
  port :_bim_io_resp_f3_1_predicted_pc_bits => [:btb, :io_resp_in_0_f3_1_predicted_pc_bits]
  port :_bim_io_resp_f3_2_taken => [:btb, :io_resp_in_0_f3_2_taken]
  port :_bim_io_resp_f3_2_is_br => [:btb, :io_resp_in_0_f3_2_is_br]
  port :_bim_io_resp_f3_2_is_jal => [:btb, :io_resp_in_0_f3_2_is_jal]
  port :_bim_io_resp_f3_2_predicted_pc_valid => [:btb, :io_resp_in_0_f3_2_predicted_pc_valid]
  port :_bim_io_resp_f3_2_predicted_pc_bits => [:btb, :io_resp_in_0_f3_2_predicted_pc_bits]
  port :_bim_io_resp_f3_3_taken => [:btb, :io_resp_in_0_f3_3_taken]
  port :_bim_io_resp_f3_3_is_br => [:btb, :io_resp_in_0_f3_3_is_br]
  port :_bim_io_resp_f3_3_is_jal => [:btb, :io_resp_in_0_f3_3_is_jal]
  port :_bim_io_resp_f3_3_predicted_pc_valid => [:btb, :io_resp_in_0_f3_3_predicted_pc_valid]
  port :_bim_io_resp_f3_3_predicted_pc_bits => [:btb, :io_resp_in_0_f3_3_predicted_pc_bits]
  port [:btb, :io_resp_f1_0_taken] => :_btb_io_resp_f1_0_taken
  port [:btb, :io_resp_f1_0_is_br] => :_btb_io_resp_f1_0_is_br
  port [:btb, :io_resp_f1_0_is_jal] => :_btb_io_resp_f1_0_is_jal
  port [:btb, :io_resp_f1_0_predicted_pc_valid] => :_btb_io_resp_f1_0_predicted_pc_valid
  port [:btb, :io_resp_f1_0_predicted_pc_bits] => :_btb_io_resp_f1_0_predicted_pc_bits
  port [:btb, :io_resp_f1_1_taken] => :_btb_io_resp_f1_1_taken
  port [:btb, :io_resp_f1_1_is_br] => :_btb_io_resp_f1_1_is_br
  port [:btb, :io_resp_f1_1_is_jal] => :_btb_io_resp_f1_1_is_jal
  port [:btb, :io_resp_f1_1_predicted_pc_valid] => :_btb_io_resp_f1_1_predicted_pc_valid
  port [:btb, :io_resp_f1_1_predicted_pc_bits] => :_btb_io_resp_f1_1_predicted_pc_bits
  port [:btb, :io_resp_f1_2_taken] => :_btb_io_resp_f1_2_taken
  port [:btb, :io_resp_f1_2_is_br] => :_btb_io_resp_f1_2_is_br
  port [:btb, :io_resp_f1_2_is_jal] => :_btb_io_resp_f1_2_is_jal
  port [:btb, :io_resp_f1_2_predicted_pc_valid] => :_btb_io_resp_f1_2_predicted_pc_valid
  port [:btb, :io_resp_f1_2_predicted_pc_bits] => :_btb_io_resp_f1_2_predicted_pc_bits
  port [:btb, :io_resp_f1_3_taken] => :_btb_io_resp_f1_3_taken
  port [:btb, :io_resp_f1_3_is_br] => :_btb_io_resp_f1_3_is_br
  port [:btb, :io_resp_f1_3_is_jal] => :_btb_io_resp_f1_3_is_jal
  port [:btb, :io_resp_f1_3_predicted_pc_valid] => :_btb_io_resp_f1_3_predicted_pc_valid
  port [:btb, :io_resp_f1_3_predicted_pc_bits] => :_btb_io_resp_f1_3_predicted_pc_bits
  port [:btb, :io_resp_f2_0_taken] => :_btb_io_resp_f2_0_taken
  port [:btb, :io_resp_f2_0_is_br] => :_btb_io_resp_f2_0_is_br
  port [:btb, :io_resp_f2_0_is_jal] => :_btb_io_resp_f2_0_is_jal
  port [:btb, :io_resp_f2_0_predicted_pc_valid] => :_btb_io_resp_f2_0_predicted_pc_valid
  port [:btb, :io_resp_f2_0_predicted_pc_bits] => :_btb_io_resp_f2_0_predicted_pc_bits
  port [:btb, :io_resp_f2_1_taken] => :_btb_io_resp_f2_1_taken
  port [:btb, :io_resp_f2_1_is_br] => :_btb_io_resp_f2_1_is_br
  port [:btb, :io_resp_f2_1_is_jal] => :_btb_io_resp_f2_1_is_jal
  port [:btb, :io_resp_f2_1_predicted_pc_valid] => :_btb_io_resp_f2_1_predicted_pc_valid
  port [:btb, :io_resp_f2_1_predicted_pc_bits] => :_btb_io_resp_f2_1_predicted_pc_bits
  port [:btb, :io_resp_f2_2_taken] => :_btb_io_resp_f2_2_taken
  port [:btb, :io_resp_f2_2_is_br] => :_btb_io_resp_f2_2_is_br
  port [:btb, :io_resp_f2_2_is_jal] => :_btb_io_resp_f2_2_is_jal
  port [:btb, :io_resp_f2_2_predicted_pc_valid] => :_btb_io_resp_f2_2_predicted_pc_valid
  port [:btb, :io_resp_f2_2_predicted_pc_bits] => :_btb_io_resp_f2_2_predicted_pc_bits
  port [:btb, :io_resp_f2_3_taken] => :_btb_io_resp_f2_3_taken
  port [:btb, :io_resp_f2_3_is_br] => :_btb_io_resp_f2_3_is_br
  port [:btb, :io_resp_f2_3_is_jal] => :_btb_io_resp_f2_3_is_jal
  port [:btb, :io_resp_f2_3_predicted_pc_valid] => :_btb_io_resp_f2_3_predicted_pc_valid
  port [:btb, :io_resp_f2_3_predicted_pc_bits] => :_btb_io_resp_f2_3_predicted_pc_bits
  port [:btb, :io_resp_f3_0_taken] => :_btb_io_resp_f3_0_taken
  port [:btb, :io_resp_f3_0_is_br] => :_btb_io_resp_f3_0_is_br
  port [:btb, :io_resp_f3_0_is_jal] => :_btb_io_resp_f3_0_is_jal
  port [:btb, :io_resp_f3_0_predicted_pc_valid] => :_btb_io_resp_f3_0_predicted_pc_valid
  port [:btb, :io_resp_f3_0_predicted_pc_bits] => :_btb_io_resp_f3_0_predicted_pc_bits
  port [:btb, :io_resp_f3_1_taken] => :_btb_io_resp_f3_1_taken
  port [:btb, :io_resp_f3_1_is_br] => :_btb_io_resp_f3_1_is_br
  port [:btb, :io_resp_f3_1_is_jal] => :_btb_io_resp_f3_1_is_jal
  port [:btb, :io_resp_f3_1_predicted_pc_valid] => :_btb_io_resp_f3_1_predicted_pc_valid
  port [:btb, :io_resp_f3_1_predicted_pc_bits] => :_btb_io_resp_f3_1_predicted_pc_bits
  port [:btb, :io_resp_f3_2_taken] => :_btb_io_resp_f3_2_taken
  port [:btb, :io_resp_f3_2_is_br] => :_btb_io_resp_f3_2_is_br
  port [:btb, :io_resp_f3_2_is_jal] => :_btb_io_resp_f3_2_is_jal
  port [:btb, :io_resp_f3_2_predicted_pc_valid] => :_btb_io_resp_f3_2_predicted_pc_valid
  port [:btb, :io_resp_f3_2_predicted_pc_bits] => :_btb_io_resp_f3_2_predicted_pc_bits
  port [:btb, :io_resp_f3_3_taken] => :_btb_io_resp_f3_3_taken
  port [:btb, :io_resp_f3_3_is_br] => :_btb_io_resp_f3_3_is_br
  port [:btb, :io_resp_f3_3_is_jal] => :_btb_io_resp_f3_3_is_jal
  port [:btb, :io_resp_f3_3_predicted_pc_valid] => :_btb_io_resp_f3_3_predicted_pc_valid
  port [:btb, :io_resp_f3_3_predicted_pc_bits] => :_btb_io_resp_f3_3_predicted_pc_bits
  port [:btb, :io_f3_meta] => :_btb_io_f3_meta
  port :io_update_valid => [:btb, :io_update_valid]
  port :io_update_bits_is_mispredict_update => [:btb, :io_update_bits_is_mispredict_update]
  port :io_update_bits_is_repair_update => [:btb, :io_update_bits_is_repair_update]
  port :io_update_bits_btb_mispredicts => [:btb, :io_update_bits_btb_mispredicts]
  port :io_update_bits_pc => [:btb, :io_update_bits_pc]
  port :io_update_bits_br_mask => [:btb, :io_update_bits_br_mask]
  port :io_update_bits_cfi_idx_valid => [:btb, :io_update_bits_cfi_idx_valid]
  port :io_update_bits_cfi_idx_bits => [:btb, :io_update_bits_cfi_idx_bits]
  port :io_update_bits_cfi_taken => [:btb, :io_update_bits_cfi_taken]
  port :io_update_bits_target => [:btb, :io_update_bits_target]
  port :btb_io_update_bits_meta => [:btb, :io_update_bits_meta]

  instance :bim, BimBranchPredictorBank
  port :clock => [:bim, :clock]
  port :reset => [:bim, :reset]
  port :io_f0_valid => [:bim, :io_f0_valid]
  port :io_f0_pc => [:bim, :io_f0_pc]
  port :_ubtb_io_resp_f1_0_taken => [:bim, :io_resp_in_0_f1_0_taken]
  port :_ubtb_io_resp_f1_0_is_br => [:bim, :io_resp_in_0_f1_0_is_br]
  port :_ubtb_io_resp_f1_0_is_jal => [:bim, :io_resp_in_0_f1_0_is_jal]
  port :_ubtb_io_resp_f1_0_predicted_pc_valid => [:bim, :io_resp_in_0_f1_0_predicted_pc_valid]
  port :_ubtb_io_resp_f1_0_predicted_pc_bits => [:bim, :io_resp_in_0_f1_0_predicted_pc_bits]
  port :_ubtb_io_resp_f1_1_taken => [:bim, :io_resp_in_0_f1_1_taken]
  port :_ubtb_io_resp_f1_1_is_br => [:bim, :io_resp_in_0_f1_1_is_br]
  port :_ubtb_io_resp_f1_1_is_jal => [:bim, :io_resp_in_0_f1_1_is_jal]
  port :_ubtb_io_resp_f1_1_predicted_pc_valid => [:bim, :io_resp_in_0_f1_1_predicted_pc_valid]
  port :_ubtb_io_resp_f1_1_predicted_pc_bits => [:bim, :io_resp_in_0_f1_1_predicted_pc_bits]
  port :_ubtb_io_resp_f1_2_taken => [:bim, :io_resp_in_0_f1_2_taken]
  port :_ubtb_io_resp_f1_2_is_br => [:bim, :io_resp_in_0_f1_2_is_br]
  port :_ubtb_io_resp_f1_2_is_jal => [:bim, :io_resp_in_0_f1_2_is_jal]
  port :_ubtb_io_resp_f1_2_predicted_pc_valid => [:bim, :io_resp_in_0_f1_2_predicted_pc_valid]
  port :_ubtb_io_resp_f1_2_predicted_pc_bits => [:bim, :io_resp_in_0_f1_2_predicted_pc_bits]
  port :_ubtb_io_resp_f1_3_taken => [:bim, :io_resp_in_0_f1_3_taken]
  port :_ubtb_io_resp_f1_3_is_br => [:bim, :io_resp_in_0_f1_3_is_br]
  port :_ubtb_io_resp_f1_3_is_jal => [:bim, :io_resp_in_0_f1_3_is_jal]
  port :_ubtb_io_resp_f1_3_predicted_pc_valid => [:bim, :io_resp_in_0_f1_3_predicted_pc_valid]
  port :_ubtb_io_resp_f1_3_predicted_pc_bits => [:bim, :io_resp_in_0_f1_3_predicted_pc_bits]
  port :_ubtb_io_resp_f2_0_is_br => [:bim, :io_resp_in_0_f2_0_is_br]
  port :_ubtb_io_resp_f2_0_is_jal => [:bim, :io_resp_in_0_f2_0_is_jal]
  port :_ubtb_io_resp_f2_0_predicted_pc_valid => [:bim, :io_resp_in_0_f2_0_predicted_pc_valid]
  port :_ubtb_io_resp_f2_0_predicted_pc_bits => [:bim, :io_resp_in_0_f2_0_predicted_pc_bits]
  port :_ubtb_io_resp_f2_1_is_br => [:bim, :io_resp_in_0_f2_1_is_br]
  port :_ubtb_io_resp_f2_1_is_jal => [:bim, :io_resp_in_0_f2_1_is_jal]
  port :_ubtb_io_resp_f2_1_predicted_pc_valid => [:bim, :io_resp_in_0_f2_1_predicted_pc_valid]
  port :_ubtb_io_resp_f2_1_predicted_pc_bits => [:bim, :io_resp_in_0_f2_1_predicted_pc_bits]
  port :_ubtb_io_resp_f2_2_is_br => [:bim, :io_resp_in_0_f2_2_is_br]
  port :_ubtb_io_resp_f2_2_is_jal => [:bim, :io_resp_in_0_f2_2_is_jal]
  port :_ubtb_io_resp_f2_2_predicted_pc_valid => [:bim, :io_resp_in_0_f2_2_predicted_pc_valid]
  port :_ubtb_io_resp_f2_2_predicted_pc_bits => [:bim, :io_resp_in_0_f2_2_predicted_pc_bits]
  port :_ubtb_io_resp_f2_3_is_br => [:bim, :io_resp_in_0_f2_3_is_br]
  port :_ubtb_io_resp_f2_3_is_jal => [:bim, :io_resp_in_0_f2_3_is_jal]
  port :_ubtb_io_resp_f2_3_predicted_pc_valid => [:bim, :io_resp_in_0_f2_3_predicted_pc_valid]
  port :_ubtb_io_resp_f2_3_predicted_pc_bits => [:bim, :io_resp_in_0_f2_3_predicted_pc_bits]
  port :_ubtb_io_resp_f3_0_is_br => [:bim, :io_resp_in_0_f3_0_is_br]
  port :_ubtb_io_resp_f3_0_is_jal => [:bim, :io_resp_in_0_f3_0_is_jal]
  port :_ubtb_io_resp_f3_0_predicted_pc_valid => [:bim, :io_resp_in_0_f3_0_predicted_pc_valid]
  port :_ubtb_io_resp_f3_0_predicted_pc_bits => [:bim, :io_resp_in_0_f3_0_predicted_pc_bits]
  port :_ubtb_io_resp_f3_1_is_br => [:bim, :io_resp_in_0_f3_1_is_br]
  port :_ubtb_io_resp_f3_1_is_jal => [:bim, :io_resp_in_0_f3_1_is_jal]
  port :_ubtb_io_resp_f3_1_predicted_pc_valid => [:bim, :io_resp_in_0_f3_1_predicted_pc_valid]
  port :_ubtb_io_resp_f3_1_predicted_pc_bits => [:bim, :io_resp_in_0_f3_1_predicted_pc_bits]
  port :_ubtb_io_resp_f3_2_is_br => [:bim, :io_resp_in_0_f3_2_is_br]
  port :_ubtb_io_resp_f3_2_is_jal => [:bim, :io_resp_in_0_f3_2_is_jal]
  port :_ubtb_io_resp_f3_2_predicted_pc_valid => [:bim, :io_resp_in_0_f3_2_predicted_pc_valid]
  port :_ubtb_io_resp_f3_2_predicted_pc_bits => [:bim, :io_resp_in_0_f3_2_predicted_pc_bits]
  port :_ubtb_io_resp_f3_3_is_br => [:bim, :io_resp_in_0_f3_3_is_br]
  port :_ubtb_io_resp_f3_3_is_jal => [:bim, :io_resp_in_0_f3_3_is_jal]
  port :_ubtb_io_resp_f3_3_predicted_pc_valid => [:bim, :io_resp_in_0_f3_3_predicted_pc_valid]
  port :_ubtb_io_resp_f3_3_predicted_pc_bits => [:bim, :io_resp_in_0_f3_3_predicted_pc_bits]
  port [:bim, :io_resp_f1_0_taken] => :_bim_io_resp_f1_0_taken
  port [:bim, :io_resp_f1_0_is_br] => :_bim_io_resp_f1_0_is_br
  port [:bim, :io_resp_f1_0_is_jal] => :_bim_io_resp_f1_0_is_jal
  port [:bim, :io_resp_f1_0_predicted_pc_valid] => :_bim_io_resp_f1_0_predicted_pc_valid
  port [:bim, :io_resp_f1_0_predicted_pc_bits] => :_bim_io_resp_f1_0_predicted_pc_bits
  port [:bim, :io_resp_f1_1_taken] => :_bim_io_resp_f1_1_taken
  port [:bim, :io_resp_f1_1_is_br] => :_bim_io_resp_f1_1_is_br
  port [:bim, :io_resp_f1_1_is_jal] => :_bim_io_resp_f1_1_is_jal
  port [:bim, :io_resp_f1_1_predicted_pc_valid] => :_bim_io_resp_f1_1_predicted_pc_valid
  port [:bim, :io_resp_f1_1_predicted_pc_bits] => :_bim_io_resp_f1_1_predicted_pc_bits
  port [:bim, :io_resp_f1_2_taken] => :_bim_io_resp_f1_2_taken
  port [:bim, :io_resp_f1_2_is_br] => :_bim_io_resp_f1_2_is_br
  port [:bim, :io_resp_f1_2_is_jal] => :_bim_io_resp_f1_2_is_jal
  port [:bim, :io_resp_f1_2_predicted_pc_valid] => :_bim_io_resp_f1_2_predicted_pc_valid
  port [:bim, :io_resp_f1_2_predicted_pc_bits] => :_bim_io_resp_f1_2_predicted_pc_bits
  port [:bim, :io_resp_f1_3_taken] => :_bim_io_resp_f1_3_taken
  port [:bim, :io_resp_f1_3_is_br] => :_bim_io_resp_f1_3_is_br
  port [:bim, :io_resp_f1_3_is_jal] => :_bim_io_resp_f1_3_is_jal
  port [:bim, :io_resp_f1_3_predicted_pc_valid] => :_bim_io_resp_f1_3_predicted_pc_valid
  port [:bim, :io_resp_f1_3_predicted_pc_bits] => :_bim_io_resp_f1_3_predicted_pc_bits
  port [:bim, :io_resp_f2_0_taken] => :_bim_io_resp_f2_0_taken
  port [:bim, :io_resp_f2_0_is_br] => :_bim_io_resp_f2_0_is_br
  port [:bim, :io_resp_f2_0_is_jal] => :_bim_io_resp_f2_0_is_jal
  port [:bim, :io_resp_f2_0_predicted_pc_valid] => :_bim_io_resp_f2_0_predicted_pc_valid
  port [:bim, :io_resp_f2_0_predicted_pc_bits] => :_bim_io_resp_f2_0_predicted_pc_bits
  port [:bim, :io_resp_f2_1_taken] => :_bim_io_resp_f2_1_taken
  port [:bim, :io_resp_f2_1_is_br] => :_bim_io_resp_f2_1_is_br
  port [:bim, :io_resp_f2_1_is_jal] => :_bim_io_resp_f2_1_is_jal
  port [:bim, :io_resp_f2_1_predicted_pc_valid] => :_bim_io_resp_f2_1_predicted_pc_valid
  port [:bim, :io_resp_f2_1_predicted_pc_bits] => :_bim_io_resp_f2_1_predicted_pc_bits
  port [:bim, :io_resp_f2_2_taken] => :_bim_io_resp_f2_2_taken
  port [:bim, :io_resp_f2_2_is_br] => :_bim_io_resp_f2_2_is_br
  port [:bim, :io_resp_f2_2_is_jal] => :_bim_io_resp_f2_2_is_jal
  port [:bim, :io_resp_f2_2_predicted_pc_valid] => :_bim_io_resp_f2_2_predicted_pc_valid
  port [:bim, :io_resp_f2_2_predicted_pc_bits] => :_bim_io_resp_f2_2_predicted_pc_bits
  port [:bim, :io_resp_f2_3_taken] => :_bim_io_resp_f2_3_taken
  port [:bim, :io_resp_f2_3_is_br] => :_bim_io_resp_f2_3_is_br
  port [:bim, :io_resp_f2_3_is_jal] => :_bim_io_resp_f2_3_is_jal
  port [:bim, :io_resp_f2_3_predicted_pc_valid] => :_bim_io_resp_f2_3_predicted_pc_valid
  port [:bim, :io_resp_f2_3_predicted_pc_bits] => :_bim_io_resp_f2_3_predicted_pc_bits
  port [:bim, :io_resp_f3_0_taken] => :_bim_io_resp_f3_0_taken
  port [:bim, :io_resp_f3_0_is_br] => :_bim_io_resp_f3_0_is_br
  port [:bim, :io_resp_f3_0_is_jal] => :_bim_io_resp_f3_0_is_jal
  port [:bim, :io_resp_f3_0_predicted_pc_valid] => :_bim_io_resp_f3_0_predicted_pc_valid
  port [:bim, :io_resp_f3_0_predicted_pc_bits] => :_bim_io_resp_f3_0_predicted_pc_bits
  port [:bim, :io_resp_f3_1_taken] => :_bim_io_resp_f3_1_taken
  port [:bim, :io_resp_f3_1_is_br] => :_bim_io_resp_f3_1_is_br
  port [:bim, :io_resp_f3_1_is_jal] => :_bim_io_resp_f3_1_is_jal
  port [:bim, :io_resp_f3_1_predicted_pc_valid] => :_bim_io_resp_f3_1_predicted_pc_valid
  port [:bim, :io_resp_f3_1_predicted_pc_bits] => :_bim_io_resp_f3_1_predicted_pc_bits
  port [:bim, :io_resp_f3_2_taken] => :_bim_io_resp_f3_2_taken
  port [:bim, :io_resp_f3_2_is_br] => :_bim_io_resp_f3_2_is_br
  port [:bim, :io_resp_f3_2_is_jal] => :_bim_io_resp_f3_2_is_jal
  port [:bim, :io_resp_f3_2_predicted_pc_valid] => :_bim_io_resp_f3_2_predicted_pc_valid
  port [:bim, :io_resp_f3_2_predicted_pc_bits] => :_bim_io_resp_f3_2_predicted_pc_bits
  port [:bim, :io_resp_f3_3_taken] => :_bim_io_resp_f3_3_taken
  port [:bim, :io_resp_f3_3_is_br] => :_bim_io_resp_f3_3_is_br
  port [:bim, :io_resp_f3_3_is_jal] => :_bim_io_resp_f3_3_is_jal
  port [:bim, :io_resp_f3_3_predicted_pc_valid] => :_bim_io_resp_f3_3_predicted_pc_valid
  port [:bim, :io_resp_f3_3_predicted_pc_bits] => :_bim_io_resp_f3_3_predicted_pc_bits
  port [:bim, :io_f3_meta] => :_bim_io_f3_meta
  port :io_update_valid => [:bim, :io_update_valid]
  port :io_update_bits_is_mispredict_update => [:bim, :io_update_bits_is_mispredict_update]
  port :io_update_bits_is_repair_update => [:bim, :io_update_bits_is_repair_update]
  port :io_update_bits_btb_mispredicts => [:bim, :io_update_bits_btb_mispredicts]
  port :io_update_bits_pc => [:bim, :io_update_bits_pc]
  port :io_update_bits_br_mask => [:bim, :io_update_bits_br_mask]
  port :io_update_bits_cfi_idx_valid => [:bim, :io_update_bits_cfi_idx_valid]
  port :io_update_bits_cfi_idx_bits => [:bim, :io_update_bits_cfi_idx_bits]
  port :io_update_bits_cfi_taken => [:bim, :io_update_bits_cfi_taken]
  port :io_update_bits_cfi_is_br => [:bim, :io_update_bits_cfi_is_br]
  port :io_update_bits_cfi_is_jal => [:bim, :io_update_bits_cfi_is_jal]
  port :io_update_bits_meta => [:bim, :io_update_bits_meta]

  instance :ubtb, FaMicroBtbBranchPredictorBank
  port :clock => [:ubtb, :clock]
  port :reset => [:ubtb, :reset]
  port :io_f0_valid => [:ubtb, :io_f0_valid]
  port :io_f0_pc => [:ubtb, :io_f0_pc]
  port [:ubtb, :io_resp_f1_0_taken] => :_ubtb_io_resp_f1_0_taken
  port [:ubtb, :io_resp_f1_0_is_br] => :_ubtb_io_resp_f1_0_is_br
  port [:ubtb, :io_resp_f1_0_is_jal] => :_ubtb_io_resp_f1_0_is_jal
  port [:ubtb, :io_resp_f1_0_predicted_pc_valid] => :_ubtb_io_resp_f1_0_predicted_pc_valid
  port [:ubtb, :io_resp_f1_0_predicted_pc_bits] => :_ubtb_io_resp_f1_0_predicted_pc_bits
  port [:ubtb, :io_resp_f1_1_taken] => :_ubtb_io_resp_f1_1_taken
  port [:ubtb, :io_resp_f1_1_is_br] => :_ubtb_io_resp_f1_1_is_br
  port [:ubtb, :io_resp_f1_1_is_jal] => :_ubtb_io_resp_f1_1_is_jal
  port [:ubtb, :io_resp_f1_1_predicted_pc_valid] => :_ubtb_io_resp_f1_1_predicted_pc_valid
  port [:ubtb, :io_resp_f1_1_predicted_pc_bits] => :_ubtb_io_resp_f1_1_predicted_pc_bits
  port [:ubtb, :io_resp_f1_2_taken] => :_ubtb_io_resp_f1_2_taken
  port [:ubtb, :io_resp_f1_2_is_br] => :_ubtb_io_resp_f1_2_is_br
  port [:ubtb, :io_resp_f1_2_is_jal] => :_ubtb_io_resp_f1_2_is_jal
  port [:ubtb, :io_resp_f1_2_predicted_pc_valid] => :_ubtb_io_resp_f1_2_predicted_pc_valid
  port [:ubtb, :io_resp_f1_2_predicted_pc_bits] => :_ubtb_io_resp_f1_2_predicted_pc_bits
  port [:ubtb, :io_resp_f1_3_taken] => :_ubtb_io_resp_f1_3_taken
  port [:ubtb, :io_resp_f1_3_is_br] => :_ubtb_io_resp_f1_3_is_br
  port [:ubtb, :io_resp_f1_3_is_jal] => :_ubtb_io_resp_f1_3_is_jal
  port [:ubtb, :io_resp_f1_3_predicted_pc_valid] => :_ubtb_io_resp_f1_3_predicted_pc_valid
  port [:ubtb, :io_resp_f1_3_predicted_pc_bits] => :_ubtb_io_resp_f1_3_predicted_pc_bits
  port [:ubtb, :io_resp_f2_0_is_br] => :_ubtb_io_resp_f2_0_is_br
  port [:ubtb, :io_resp_f2_0_is_jal] => :_ubtb_io_resp_f2_0_is_jal
  port [:ubtb, :io_resp_f2_0_predicted_pc_valid] => :_ubtb_io_resp_f2_0_predicted_pc_valid
  port [:ubtb, :io_resp_f2_0_predicted_pc_bits] => :_ubtb_io_resp_f2_0_predicted_pc_bits
  port [:ubtb, :io_resp_f2_1_is_br] => :_ubtb_io_resp_f2_1_is_br
  port [:ubtb, :io_resp_f2_1_is_jal] => :_ubtb_io_resp_f2_1_is_jal
  port [:ubtb, :io_resp_f2_1_predicted_pc_valid] => :_ubtb_io_resp_f2_1_predicted_pc_valid
  port [:ubtb, :io_resp_f2_1_predicted_pc_bits] => :_ubtb_io_resp_f2_1_predicted_pc_bits
  port [:ubtb, :io_resp_f2_2_is_br] => :_ubtb_io_resp_f2_2_is_br
  port [:ubtb, :io_resp_f2_2_is_jal] => :_ubtb_io_resp_f2_2_is_jal
  port [:ubtb, :io_resp_f2_2_predicted_pc_valid] => :_ubtb_io_resp_f2_2_predicted_pc_valid
  port [:ubtb, :io_resp_f2_2_predicted_pc_bits] => :_ubtb_io_resp_f2_2_predicted_pc_bits
  port [:ubtb, :io_resp_f2_3_is_br] => :_ubtb_io_resp_f2_3_is_br
  port [:ubtb, :io_resp_f2_3_is_jal] => :_ubtb_io_resp_f2_3_is_jal
  port [:ubtb, :io_resp_f2_3_predicted_pc_valid] => :_ubtb_io_resp_f2_3_predicted_pc_valid
  port [:ubtb, :io_resp_f2_3_predicted_pc_bits] => :_ubtb_io_resp_f2_3_predicted_pc_bits
  port [:ubtb, :io_resp_f3_0_is_br] => :_ubtb_io_resp_f3_0_is_br
  port [:ubtb, :io_resp_f3_0_is_jal] => :_ubtb_io_resp_f3_0_is_jal
  port [:ubtb, :io_resp_f3_0_predicted_pc_valid] => :_ubtb_io_resp_f3_0_predicted_pc_valid
  port [:ubtb, :io_resp_f3_0_predicted_pc_bits] => :_ubtb_io_resp_f3_0_predicted_pc_bits
  port [:ubtb, :io_resp_f3_1_is_br] => :_ubtb_io_resp_f3_1_is_br
  port [:ubtb, :io_resp_f3_1_is_jal] => :_ubtb_io_resp_f3_1_is_jal
  port [:ubtb, :io_resp_f3_1_predicted_pc_valid] => :_ubtb_io_resp_f3_1_predicted_pc_valid
  port [:ubtb, :io_resp_f3_1_predicted_pc_bits] => :_ubtb_io_resp_f3_1_predicted_pc_bits
  port [:ubtb, :io_resp_f3_2_is_br] => :_ubtb_io_resp_f3_2_is_br
  port [:ubtb, :io_resp_f3_2_is_jal] => :_ubtb_io_resp_f3_2_is_jal
  port [:ubtb, :io_resp_f3_2_predicted_pc_valid] => :_ubtb_io_resp_f3_2_predicted_pc_valid
  port [:ubtb, :io_resp_f3_2_predicted_pc_bits] => :_ubtb_io_resp_f3_2_predicted_pc_bits
  port [:ubtb, :io_resp_f3_3_is_br] => :_ubtb_io_resp_f3_3_is_br
  port [:ubtb, :io_resp_f3_3_is_jal] => :_ubtb_io_resp_f3_3_is_jal
  port [:ubtb, :io_resp_f3_3_predicted_pc_valid] => :_ubtb_io_resp_f3_3_predicted_pc_valid
  port [:ubtb, :io_resp_f3_3_predicted_pc_bits] => :_ubtb_io_resp_f3_3_predicted_pc_bits
  port [:ubtb, :io_f3_meta] => :_ubtb_io_f3_meta
  port :io_update_valid => [:ubtb, :io_update_valid]
  port :io_update_bits_is_mispredict_update => [:ubtb, :io_update_bits_is_mispredict_update]
  port :io_update_bits_is_repair_update => [:ubtb, :io_update_bits_is_repair_update]
  port :io_update_bits_btb_mispredicts => [:ubtb, :io_update_bits_btb_mispredicts]
  port :io_update_bits_pc => [:ubtb, :io_update_bits_pc]
  port :io_update_bits_br_mask => [:ubtb, :io_update_bits_br_mask]
  port :io_update_bits_cfi_idx_valid => [:ubtb, :io_update_bits_cfi_idx_valid]
  port :io_update_bits_cfi_idx_bits => [:ubtb, :io_update_bits_cfi_idx_bits]
  port :io_update_bits_cfi_taken => [:ubtb, :io_update_bits_cfi_taken]
  port :io_update_bits_cfi_is_jal => [:ubtb, :io_update_bits_cfi_is_jal]
  port :io_update_bits_target => [:ubtb, :io_update_bits_target]
  port :ubtb_io_update_bits_meta => [:ubtb, :io_update_bits_meta]

  behavior do
    io_f3_meta <= cat(
      lit(0, width: 7), _loop_io_f3_meta[39..0], _tage_io_f3_meta[55..0], _btb_io_f3_meta[0],
      _ubtb_io_f3_meta[7..0], _bim_io_f3_meta[7..0]
    )
    loop_io_update_bits_meta <= cat(lit(0, width: 73), io_update_bits_meta[119..73])
    tage_io_update_bits_meta <= cat(lit(0, width: 17), io_update_bits_meta[119..17])
    btb_io_update_bits_meta <= cat(lit(0, width: 16), io_update_bits_meta[119..16])
    ubtb_io_update_bits_meta <= cat(lit(0, width: 8), io_update_bits_meta[119..8])
  end
end
