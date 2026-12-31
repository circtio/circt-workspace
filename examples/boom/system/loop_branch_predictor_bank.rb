# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/LoopBranchPredictorBank.sv:46 (fixed configuration)
class LoopBranchPredictorBank < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "LoopBranchPredictorBank"
  end

  input :clock
  input :reset
  input :io_f0_valid
  input :io_f0_pc, width: 40
  input :io_f0_mask, width: 4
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
  input :io_f3_fire
  input :io_update_valid
  input :io_update_bits_is_mispredict_update
  input :io_update_bits_is_repair_update
  input :io_update_bits_pc, width: 40
  input :io_update_bits_br_mask, width: 4
  input :io_update_bits_cfi_mispredicted
  input :io_update_bits_meta, width: 120

  wire :_columns_3_io_f3_meta_s_cnt, width: 10
  wire :_columns_2_io_f3_meta_s_cnt, width: 10
  wire :_columns_1_io_f3_meta_s_cnt, width: 10
  wire :_columns_0_io_f3_meta_s_cnt, width: 10
  wire :s1_idx, width: 37
  wire :s2_idx, width: 37
  wire :s1_valid
  wire :s2_valid
  wire :s3_valid
  wire :s1_mask, width: 4
  wire :s2_mask, width: 4
  wire :s3_mask, width: 4
  wire :s1_update_valid
  wire :s1_update_bits_is_mispredict_update
  wire :s1_update_bits_is_repair_update
  wire :s1_update_bits_br_mask, width: 4
  wire :s1_update_bits_cfi_mispredicted
  wire :s1_update_bits_meta, width: 120
  wire :s1_update_idx, width: 37
  wire :columns_0_io_f3_req_fire_REG
  wire :columns_1_io_f3_req_fire_REG
  wire :columns_2_io_f3_req_fire_REG
  wire :columns_3_io_f3_req_fire_REG
  wire :columns_0_io_f3_req_fire
  wire :columns_0_io_update_mispredict
  wire :columns_0_io_update_repair
  wire :columns_0_io_update_meta_s_cnt, width: 10
  wire :columns_1_io_f3_req_fire
  wire :columns_1_io_update_mispredict
  wire :columns_1_io_update_repair
  wire :columns_1_io_update_meta_s_cnt, width: 10
  wire :columns_2_io_f3_req_fire
  wire :columns_2_io_update_mispredict
  wire :columns_2_io_update_repair
  wire :columns_2_io_update_meta_s_cnt, width: 10
  wire :columns_3_io_f3_req_fire
  wire :columns_3_io_update_mispredict
  wire :columns_3_io_update_repair
  wire :columns_3_io_update_meta_s_cnt, width: 10

  instance :columns_0, LoopBranchPredictorColumn
  port :clock => [:columns_0, :clock]
  port :reset => [:columns_0, :reset]
  port :s2_idx => [:columns_0, :io_f2_req_idx]
  port :columns_0_io_f3_req_fire => [:columns_0, :io_f3_req_fire]
  port :io_resp_in_0_f3_0_taken => [:columns_0, :io_f3_pred_in]
  port [:columns_0, :io_f3_pred] => :io_resp_f3_0_taken
  port [:columns_0, :io_f3_meta_s_cnt] => :_columns_0_io_f3_meta_s_cnt
  port :columns_0_io_update_mispredict => [:columns_0, :io_update_mispredict]
  port :columns_0_io_update_repair => [:columns_0, :io_update_repair]
  port :s1_update_idx => [:columns_0, :io_update_idx]
  port :columns_0_io_update_meta_s_cnt => [:columns_0, :io_update_meta_s_cnt]

  instance :columns_1, LoopBranchPredictorColumn
  port :clock => [:columns_1, :clock]
  port :reset => [:columns_1, :reset]
  port :s2_idx => [:columns_1, :io_f2_req_idx]
  port :columns_1_io_f3_req_fire => [:columns_1, :io_f3_req_fire]
  port :io_resp_in_0_f3_1_taken => [:columns_1, :io_f3_pred_in]
  port [:columns_1, :io_f3_pred] => :io_resp_f3_1_taken
  port [:columns_1, :io_f3_meta_s_cnt] => :_columns_1_io_f3_meta_s_cnt
  port :columns_1_io_update_mispredict => [:columns_1, :io_update_mispredict]
  port :columns_1_io_update_repair => [:columns_1, :io_update_repair]
  port :s1_update_idx => [:columns_1, :io_update_idx]
  port :columns_1_io_update_meta_s_cnt => [:columns_1, :io_update_meta_s_cnt]

  instance :columns_2, LoopBranchPredictorColumn
  port :clock => [:columns_2, :clock]
  port :reset => [:columns_2, :reset]
  port :s2_idx => [:columns_2, :io_f2_req_idx]
  port :columns_2_io_f3_req_fire => [:columns_2, :io_f3_req_fire]
  port :io_resp_in_0_f3_2_taken => [:columns_2, :io_f3_pred_in]
  port [:columns_2, :io_f3_pred] => :io_resp_f3_2_taken
  port [:columns_2, :io_f3_meta_s_cnt] => :_columns_2_io_f3_meta_s_cnt
  port :columns_2_io_update_mispredict => [:columns_2, :io_update_mispredict]
  port :columns_2_io_update_repair => [:columns_2, :io_update_repair]
  port :s1_update_idx => [:columns_2, :io_update_idx]
  port :columns_2_io_update_meta_s_cnt => [:columns_2, :io_update_meta_s_cnt]

  instance :columns_3, LoopBranchPredictorColumn
  port :clock => [:columns_3, :clock]
  port :reset => [:columns_3, :reset]
  port :s2_idx => [:columns_3, :io_f2_req_idx]
  port :columns_3_io_f3_req_fire => [:columns_3, :io_f3_req_fire]
  port :io_resp_in_0_f3_3_taken => [:columns_3, :io_f3_pred_in]
  port [:columns_3, :io_f3_pred] => :io_resp_f3_3_taken
  port [:columns_3, :io_f3_meta_s_cnt] => :_columns_3_io_f3_meta_s_cnt
  port :columns_3_io_update_mispredict => [:columns_3, :io_update_mispredict]
  port :columns_3_io_update_repair => [:columns_3, :io_update_repair]
  port :s1_update_idx => [:columns_3, :io_update_idx]
  port :columns_3_io_update_meta_s_cnt => [:columns_3, :io_update_meta_s_cnt]

  sequential clock: :clock do
    s1_idx <= io_f0_pc[39..3]
    s2_idx <= s1_idx
    s1_valid <= io_f0_valid
    s2_valid <= s1_valid
    s3_valid <= s2_valid
    s1_mask <= io_f0_mask
    s2_mask <= s1_mask
    s3_mask <= s2_mask
    s1_update_valid <= io_update_valid
    s1_update_bits_is_mispredict_update <= io_update_bits_is_mispredict_update
    s1_update_bits_is_repair_update <= io_update_bits_is_repair_update
    s1_update_bits_br_mask <= io_update_bits_br_mask
    s1_update_bits_cfi_mispredicted <= io_update_bits_cfi_mispredicted
    s1_update_bits_meta <= io_update_bits_meta
    s1_update_idx <= io_update_bits_pc[39..3]
    columns_0_io_f3_req_fire_REG <= (io_resp_in_0_f2_0_predicted_pc_valid & io_resp_in_0_f2_0_is_br)
    columns_1_io_f3_req_fire_REG <= (io_resp_in_0_f2_1_predicted_pc_valid & io_resp_in_0_f2_1_is_br)
    columns_2_io_f3_req_fire_REG <= (io_resp_in_0_f2_2_predicted_pc_valid & io_resp_in_0_f2_2_is_br)
    columns_3_io_f3_req_fire_REG <= (io_resp_in_0_f2_3_predicted_pc_valid & io_resp_in_0_f2_3_is_br)
  end

  behavior do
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
    io_resp_f3_0_is_br <= io_resp_in_0_f3_0_is_br
    io_resp_f3_0_is_jal <= io_resp_in_0_f3_0_is_jal
    io_resp_f3_0_predicted_pc_valid <= io_resp_in_0_f3_0_predicted_pc_valid
    io_resp_f3_0_predicted_pc_bits <= io_resp_in_0_f3_0_predicted_pc_bits
    io_resp_f3_1_is_br <= io_resp_in_0_f3_1_is_br
    io_resp_f3_1_is_jal <= io_resp_in_0_f3_1_is_jal
    io_resp_f3_1_predicted_pc_valid <= io_resp_in_0_f3_1_predicted_pc_valid
    io_resp_f3_1_predicted_pc_bits <= io_resp_in_0_f3_1_predicted_pc_bits
    io_resp_f3_2_is_br <= io_resp_in_0_f3_2_is_br
    io_resp_f3_2_is_jal <= io_resp_in_0_f3_2_is_jal
    io_resp_f3_2_predicted_pc_valid <= io_resp_in_0_f3_2_predicted_pc_valid
    io_resp_f3_2_predicted_pc_bits <= io_resp_in_0_f3_2_predicted_pc_bits
    io_resp_f3_3_is_br <= io_resp_in_0_f3_3_is_br
    io_resp_f3_3_is_jal <= io_resp_in_0_f3_3_is_jal
    io_resp_f3_3_predicted_pc_valid <= io_resp_in_0_f3_3_predicted_pc_valid
    io_resp_f3_3_predicted_pc_bits <= io_resp_in_0_f3_3_predicted_pc_bits
    io_f3_meta <= cat(
      lit(0, width: 80), _columns_3_io_f3_meta_s_cnt, _columns_2_io_f3_meta_s_cnt,
      _columns_1_io_f3_meta_s_cnt, _columns_0_io_f3_meta_s_cnt
    )
    columns_0_io_f3_req_fire <= (((s3_valid & s3_mask[0]) & io_f3_fire) & columns_0_io_f3_req_fire_REG)
    columns_0_io_update_mispredict <= (((s1_update_valid & s1_update_bits_br_mask[0]) & s1_update_bits_is_mispredict_update) & s1_update_bits_cfi_mispredicted)
    columns_0_io_update_repair <= ((s1_update_valid & s1_update_bits_br_mask[0]) & s1_update_bits_is_repair_update)
    columns_0_io_update_meta_s_cnt <= s1_update_bits_meta[9..0]
    columns_1_io_f3_req_fire <= (((s3_valid & s3_mask[1]) & io_f3_fire) & columns_1_io_f3_req_fire_REG)
    columns_1_io_update_mispredict <= (((s1_update_valid & s1_update_bits_br_mask[1]) & s1_update_bits_is_mispredict_update) & s1_update_bits_cfi_mispredicted)
    columns_1_io_update_repair <= ((s1_update_valid & s1_update_bits_br_mask[1]) & s1_update_bits_is_repair_update)
    columns_1_io_update_meta_s_cnt <= s1_update_bits_meta[19..10]
    columns_2_io_f3_req_fire <= (((s3_valid & s3_mask[2]) & io_f3_fire) & columns_2_io_f3_req_fire_REG)
    columns_2_io_update_mispredict <= (((s1_update_valid & s1_update_bits_br_mask[2]) & s1_update_bits_is_mispredict_update) & s1_update_bits_cfi_mispredicted)
    columns_2_io_update_repair <= ((s1_update_valid & s1_update_bits_br_mask[2]) & s1_update_bits_is_repair_update)
    columns_2_io_update_meta_s_cnt <= s1_update_bits_meta[29..20]
    columns_3_io_f3_req_fire <= (((s3_valid & s3_mask[3]) & io_f3_fire) & columns_3_io_f3_req_fire_REG)
    columns_3_io_update_mispredict <= (((s1_update_valid & s1_update_bits_br_mask[3]) & s1_update_bits_is_mispredict_update) & s1_update_bits_cfi_mispredicted)
    columns_3_io_update_repair <= ((s1_update_valid & s1_update_bits_br_mask[3]) & s1_update_bits_is_repair_update)
    columns_3_io_update_meta_s_cnt <= s1_update_bits_meta[39..30]
  end
end
