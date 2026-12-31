# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Queue1_BranchPredictionBundle.sv:46 (fixed configuration)
class Queue1BranchPredictionBundle < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "Queue1_BranchPredictionBundle"
  end

  input :clock
  input :reset
  output :io_enq_ready
  input :io_enq_valid
  input :io_enq_bits_pc, width: 40
  input :io_enq_bits_preds_0_taken
  input :io_enq_bits_preds_0_is_br
  input :io_enq_bits_preds_0_is_jal
  input :io_enq_bits_preds_0_predicted_pc_valid
  input :io_enq_bits_preds_0_predicted_pc_bits, width: 40
  input :io_enq_bits_preds_1_taken
  input :io_enq_bits_preds_1_is_br
  input :io_enq_bits_preds_1_is_jal
  input :io_enq_bits_preds_1_predicted_pc_valid
  input :io_enq_bits_preds_1_predicted_pc_bits, width: 40
  input :io_enq_bits_preds_2_taken
  input :io_enq_bits_preds_2_is_br
  input :io_enq_bits_preds_2_is_jal
  input :io_enq_bits_preds_2_predicted_pc_valid
  input :io_enq_bits_preds_2_predicted_pc_bits, width: 40
  input :io_enq_bits_preds_3_taken
  input :io_enq_bits_preds_3_is_br
  input :io_enq_bits_preds_3_is_jal
  input :io_enq_bits_preds_3_predicted_pc_valid
  input :io_enq_bits_preds_3_predicted_pc_bits, width: 40
  input :io_enq_bits_meta_0, width: 120
  input :io_deq_ready
  output :io_deq_bits_pc, width: 40
  output :io_deq_bits_preds_0_taken
  output :io_deq_bits_preds_0_predicted_pc_valid
  output :io_deq_bits_preds_0_predicted_pc_bits, width: 40
  output :io_deq_bits_preds_1_taken
  output :io_deq_bits_preds_1_predicted_pc_valid
  output :io_deq_bits_preds_1_predicted_pc_bits, width: 40
  output :io_deq_bits_preds_2_taken
  output :io_deq_bits_preds_2_predicted_pc_valid
  output :io_deq_bits_preds_2_predicted_pc_bits, width: 40
  output :io_deq_bits_preds_3_taken
  output :io_deq_bits_preds_3_predicted_pc_valid
  output :io_deq_bits_preds_3_predicted_pc_bits, width: 40
  output :io_deq_bits_meta_0, width: 120
  output :io_deq_bits_lhist_0

  wire :io_enq_ready_0
  wire :ram, width: 337
  wire :full
  wire :do_enq

  sequential clock: :clock do
    _ram_1 = cat(
      lit(0, width: 1), io_enq_bits_meta_0, io_enq_bits_preds_3_predicted_pc_bits,
      io_enq_bits_preds_3_predicted_pc_valid, io_enq_bits_preds_3_is_jal, io_enq_bits_preds_3_is_br,
      io_enq_bits_preds_3_taken, io_enq_bits_preds_2_predicted_pc_bits,
      io_enq_bits_preds_2_predicted_pc_valid, io_enq_bits_preds_2_is_jal, io_enq_bits_preds_2_is_br,
      io_enq_bits_preds_2_taken, io_enq_bits_preds_1_predicted_pc_bits,
      io_enq_bits_preds_1_predicted_pc_valid, io_enq_bits_preds_1_is_jal, io_enq_bits_preds_1_is_br,
      io_enq_bits_preds_1_taken, io_enq_bits_preds_0_predicted_pc_bits,
      io_enq_bits_preds_0_predicted_pc_valid, io_enq_bits_preds_0_is_jal, io_enq_bits_preds_0_is_br,
      io_enq_bits_preds_0_taken, io_enq_bits_pc
    )
    ram <= mux(do_enq, _ram_1, ram)
    full <= mux(reset, lit(0, width: 1), mux((~(do_enq == ((full & io_deq_ready) & (io_enq_valid | full)))), do_enq, full))
  end

  behavior do
    do_enq <= (((~((~full) & io_deq_ready)) & io_enq_ready_0) & io_enq_valid)
    io_enq_ready_0 <= (io_deq_ready | (~full))
    io_enq_ready <= io_enq_ready_0
    io_deq_bits_pc <= mux(full, ram[39..0], io_enq_bits_pc)
    io_deq_bits_preds_0_taken <= mux(full, ram[40], io_enq_bits_preds_0_taken)
    io_deq_bits_preds_0_predicted_pc_valid <= mux(full, ram[43], io_enq_bits_preds_0_predicted_pc_valid)
    io_deq_bits_preds_0_predicted_pc_bits <= mux(full, ram[83..44], io_enq_bits_preds_0_predicted_pc_bits)
    io_deq_bits_preds_1_taken <= mux(full, ram[84], io_enq_bits_preds_1_taken)
    io_deq_bits_preds_1_predicted_pc_valid <= mux(full, ram[87], io_enq_bits_preds_1_predicted_pc_valid)
    io_deq_bits_preds_1_predicted_pc_bits <= mux(full, ram[127..88], io_enq_bits_preds_1_predicted_pc_bits)
    io_deq_bits_preds_2_taken <= mux(full, ram[128], io_enq_bits_preds_2_taken)
    io_deq_bits_preds_2_predicted_pc_valid <= mux(full, ram[131], io_enq_bits_preds_2_predicted_pc_valid)
    io_deq_bits_preds_2_predicted_pc_bits <= mux(full, ram[171..132], io_enq_bits_preds_2_predicted_pc_bits)
    io_deq_bits_preds_3_taken <= mux(full, ram[172], io_enq_bits_preds_3_taken)
    io_deq_bits_preds_3_predicted_pc_valid <= mux(full, ram[175], io_enq_bits_preds_3_predicted_pc_valid)
    io_deq_bits_preds_3_predicted_pc_bits <= mux(full, ram[215..176], io_enq_bits_preds_3_predicted_pc_bits)
    io_deq_bits_meta_0 <= mux(full, ram[335..216], io_enq_bits_meta_0)
    io_deq_bits_lhist_0 <= (full & ram[336])
  end
end
