# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter2_BranchPredictionUpdate.sv:2 (fixed configuration)
class Arbiter2BranchPredictionUpdate < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter2_BranchPredictionUpdate"
  end

  input :io_in_0_valid
  input :io_in_0_bits_is_mispredict_update
  input :io_in_0_bits_is_repair_update
  input :io_in_0_bits_pc, width: 40
  input :io_in_0_bits_br_mask, width: 4
  input :io_in_0_bits_cfi_idx_valid
  input :io_in_0_bits_cfi_idx_bits, width: 2
  input :io_in_0_bits_cfi_taken
  input :io_in_0_bits_cfi_mispredicted
  input :io_in_0_bits_cfi_is_br
  input :io_in_0_bits_cfi_is_jal
  input :io_in_0_bits_ghist_old_history, width: 64
  input :io_in_0_bits_target, width: 40
  input :io_in_0_bits_meta_0, width: 120
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_is_mispredict_update
  input :io_in_1_bits_is_repair_update
  input :io_in_1_bits_btb_mispredicts, width: 4
  input :io_in_1_bits_pc, width: 40
  input :io_in_1_bits_br_mask, width: 4
  input :io_in_1_bits_cfi_idx_valid
  input :io_in_1_bits_cfi_idx_bits, width: 2
  input :io_in_1_bits_cfi_taken
  input :io_in_1_bits_cfi_mispredicted
  input :io_in_1_bits_cfi_is_br
  input :io_in_1_bits_cfi_is_jal
  input :io_in_1_bits_ghist_old_history, width: 64
  input :io_in_1_bits_target, width: 40
  input :io_in_1_bits_meta_0, width: 120
  output :io_out_valid
  output :io_out_bits_is_mispredict_update
  output :io_out_bits_is_repair_update
  output :io_out_bits_btb_mispredicts, width: 4
  output :io_out_bits_pc, width: 40
  output :io_out_bits_br_mask, width: 4
  output :io_out_bits_cfi_idx_valid
  output :io_out_bits_cfi_idx_bits, width: 2
  output :io_out_bits_cfi_taken
  output :io_out_bits_cfi_mispredicted
  output :io_out_bits_cfi_is_br
  output :io_out_bits_cfi_is_jal
  output :io_out_bits_ghist_old_history, width: 64
  output :io_out_bits_target, width: 40
  output :io_out_bits_meta_0, width: 120

  behavior do
    io_in_1_ready <= (~io_in_0_valid)
    io_out_valid <= (io_in_0_valid | io_in_1_valid)
    io_out_bits_is_mispredict_update <= mux(io_in_0_valid, io_in_0_bits_is_mispredict_update, io_in_1_bits_is_mispredict_update)
    io_out_bits_is_repair_update <= mux(io_in_0_valid, io_in_0_bits_is_repair_update, io_in_1_bits_is_repair_update)
    io_out_bits_btb_mispredicts <= mux(io_in_0_valid, lit(0, width: 4), io_in_1_bits_btb_mispredicts)
    io_out_bits_pc <= mux(io_in_0_valid, io_in_0_bits_pc, io_in_1_bits_pc)
    io_out_bits_br_mask <= mux(io_in_0_valid, io_in_0_bits_br_mask, io_in_1_bits_br_mask)
    io_out_bits_cfi_idx_valid <= mux(io_in_0_valid, io_in_0_bits_cfi_idx_valid, io_in_1_bits_cfi_idx_valid)
    io_out_bits_cfi_idx_bits <= mux(io_in_0_valid, io_in_0_bits_cfi_idx_bits, io_in_1_bits_cfi_idx_bits)
    io_out_bits_cfi_taken <= mux(io_in_0_valid, io_in_0_bits_cfi_taken, io_in_1_bits_cfi_taken)
    io_out_bits_cfi_mispredicted <= mux(io_in_0_valid, io_in_0_bits_cfi_mispredicted, io_in_1_bits_cfi_mispredicted)
    io_out_bits_cfi_is_br <= mux(io_in_0_valid, io_in_0_bits_cfi_is_br, io_in_1_bits_cfi_is_br)
    io_out_bits_cfi_is_jal <= mux(io_in_0_valid, io_in_0_bits_cfi_is_jal, io_in_1_bits_cfi_is_jal)
    io_out_bits_ghist_old_history <= mux(io_in_0_valid, io_in_0_bits_ghist_old_history, io_in_1_bits_ghist_old_history)
    io_out_bits_target <= mux(io_in_0_valid, io_in_0_bits_target, io_in_1_bits_target)
    io_out_bits_meta_0 <= mux(io_in_0_valid, io_in_0_bits_meta_0, io_in_1_bits_meta_0)
  end
end
