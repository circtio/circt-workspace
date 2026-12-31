# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Queue1_FrontendResp.sv:46 (fixed configuration)
class Queue1FrontendResp < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "Queue1_FrontendResp"
  end

  input :clock
  input :reset
  output :io_enq_ready
  input :io_enq_valid
  input :io_enq_bits_pc, width: 40
  input :io_enq_bits_data, width: 64
  input :io_enq_bits_mask, width: 4
  input :io_enq_bits_xcpt_pf_inst
  input :io_enq_bits_xcpt_gf_inst
  input :io_enq_bits_xcpt_ae_inst
  input :io_enq_bits_ghist_old_history, width: 64
  input :io_enq_bits_ghist_current_saw_branch_not_taken
  input :io_enq_bits_ghist_new_saw_branch_not_taken
  input :io_enq_bits_ghist_new_saw_branch_taken
  input :io_enq_bits_ghist_ras_idx, width: 5
  input :io_enq_bits_fsrc, width: 2
  input :io_enq_bits_tsrc, width: 2
  input :io_deq_ready
  output :io_deq_valid
  output :io_deq_bits_pc, width: 40
  output :io_deq_bits_data, width: 64
  output :io_deq_bits_mask, width: 4
  output :io_deq_bits_xcpt_pf_inst
  output :io_deq_bits_xcpt_ae_inst
  output :io_deq_bits_ghist_old_history, width: 64
  output :io_deq_bits_ghist_current_saw_branch_not_taken
  output :io_deq_bits_ghist_new_saw_branch_not_taken
  output :io_deq_bits_ghist_new_saw_branch_taken
  output :io_deq_bits_ghist_ras_idx, width: 5
  output :io_deq_bits_fsrc, width: 2
  output :io_deq_bits_tsrc, width: 2

  wire :ram, width: 187
  wire :full
  wire :io_enq_ready_0
  wire :do_enq

  sequential clock: :clock do
    _ram_1 = cat(
      io_enq_bits_tsrc, io_enq_bits_fsrc, io_enq_bits_ghist_ras_idx,
      io_enq_bits_ghist_new_saw_branch_taken, io_enq_bits_ghist_new_saw_branch_not_taken,
      io_enq_bits_ghist_current_saw_branch_not_taken, io_enq_bits_ghist_old_history,
      io_enq_bits_xcpt_ae_inst, io_enq_bits_xcpt_gf_inst, io_enq_bits_xcpt_pf_inst, io_enq_bits_mask,
      io_enq_bits_data, io_enq_bits_pc
    )
    ram <= mux(do_enq, _ram_1, ram)
    full <= mux(reset, lit(0, width: 1), mux((~(do_enq == (io_deq_ready & full))), do_enq, full))
  end

  behavior do
    io_enq_ready_0 <= (io_deq_ready | (~full))
    do_enq <= (io_enq_ready_0 & io_enq_valid)
    io_enq_ready <= io_enq_ready_0
    io_deq_valid <= full
    io_deq_bits_pc <= ram[39..0]
    io_deq_bits_data <= ram[103..40]
    io_deq_bits_mask <= ram[107..104]
    io_deq_bits_xcpt_pf_inst <= ram[108]
    io_deq_bits_xcpt_ae_inst <= ram[110]
    io_deq_bits_ghist_old_history <= ram[174..111]
    io_deq_bits_ghist_current_saw_branch_not_taken <= ram[175]
    io_deq_bits_ghist_new_saw_branch_not_taken <= ram[176]
    io_deq_bits_ghist_new_saw_branch_taken <= ram[177]
    io_deq_bits_ghist_ras_idx <= ram[182..178]
    io_deq_bits_fsrc <= ram[184..183]
    io_deq_bits_tsrc <= ram[186..185]
  end
end
