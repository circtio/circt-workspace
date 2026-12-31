# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Queue2_BranchPredictionUpdate.sv:59 (fixed configuration)
class Queue2BranchPredictionUpdate < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "Queue2_BranchPredictionUpdate"
  end

  input :clock
  input :reset
  input :io_enq_valid
  input :io_enq_bits_btb_mispredicts, width: 4
  input :io_enq_bits_pc, width: 40
  input :io_enq_bits_ghist_old_history, width: 64
  input :io_enq_bits_ghist_current_saw_branch_not_taken
  input :io_enq_bits_ghist_new_saw_branch_not_taken
  input :io_enq_bits_ghist_new_saw_branch_taken
  input :io_enq_bits_ghist_ras_idx, width: 5
  input :io_enq_bits_lhist_0
  input :io_enq_bits_meta_0, width: 120
  input :io_deq_ready
  output :io_deq_valid
  output :io_deq_bits_is_mispredict_update
  output :io_deq_bits_is_repair_update
  output :io_deq_bits_btb_mispredicts, width: 4
  output :io_deq_bits_pc, width: 40
  output :io_deq_bits_br_mask, width: 4
  output :io_deq_bits_cfi_idx_valid
  output :io_deq_bits_cfi_idx_bits, width: 2
  output :io_deq_bits_cfi_taken
  output :io_deq_bits_cfi_mispredicted
  output :io_deq_bits_cfi_is_br
  output :io_deq_bits_cfi_is_jal
  output :io_deq_bits_ghist_old_history, width: 64
  output :io_deq_bits_target, width: 40
  output :io_deq_bits_meta_0, width: 120

  wire :io_enq_ready
  wire :_ram_ext_R0_data, width: 281
  wire :wrap
  wire :wrap_1
  wire :maybe_full
  wire :ptr_match
  wire :empty
  wire :do_enq
  wire :do_deq
  wire :ram_ext_R0_en
  wire :ram_ext_W0_data, width: 281

  instance :ram_ext, Ram2x281
  port :wrap_1 => [:ram_ext, :R0_addr]
  port :ram_ext_R0_en => [:ram_ext, :R0_en]
  port :clock => [:ram_ext, :R0_clk]
  port [:ram_ext, :R0_data] => :_ram_ext_R0_data
  port :wrap => [:ram_ext, :W0_addr]
  port :do_enq => [:ram_ext, :W0_en]
  port :clock => [:ram_ext, :W0_clk]
  port :ram_ext_W0_data => [:ram_ext, :W0_data]

  sequential clock: :clock do
    wrap <= mux(reset, lit(0, width: 1), mux(do_enq, (wrap - lit(1, width: 1)), wrap))
    wrap_1 <= mux(reset, lit(0, width: 1), mux(do_deq, (wrap_1 - lit(1, width: 1)), wrap_1))
    maybe_full <= mux(reset, lit(0, width: 1), mux((~(do_enq == do_deq)), do_enq, maybe_full))
  end

  behavior do
    ptr_match <= (wrap == wrap_1)
    empty <= (ptr_match & (~maybe_full))
    do_enq <= (io_enq_ready & io_enq_valid)
    io_enq_ready <= (~(ptr_match & maybe_full))
    do_deq <= (io_deq_ready & (~empty))
    io_deq_valid <= (~empty)
    io_deq_bits_is_mispredict_update <= _ram_ext_R0_data[0]
    io_deq_bits_is_repair_update <= _ram_ext_R0_data[1]
    io_deq_bits_btb_mispredicts <= _ram_ext_R0_data[5..2]
    io_deq_bits_pc <= _ram_ext_R0_data[45..6]
    io_deq_bits_br_mask <= _ram_ext_R0_data[49..46]
    io_deq_bits_cfi_idx_valid <= _ram_ext_R0_data[50]
    io_deq_bits_cfi_idx_bits <= _ram_ext_R0_data[52..51]
    io_deq_bits_cfi_taken <= _ram_ext_R0_data[53]
    io_deq_bits_cfi_mispredicted <= _ram_ext_R0_data[54]
    io_deq_bits_cfi_is_br <= _ram_ext_R0_data[55]
    io_deq_bits_cfi_is_jal <= _ram_ext_R0_data[56]
    io_deq_bits_ghist_old_history <= _ram_ext_R0_data[120..57]
    io_deq_bits_target <= _ram_ext_R0_data[160..121]
    io_deq_bits_meta_0 <= _ram_ext_R0_data[280..161]
    ram_ext_R0_en <= lit(1, width: 1)
    ram_ext_W0_data <= cat(
      io_enq_bits_meta_0, lit(0, width: 40), io_enq_bits_ghist_old_history, lit(0, width: 11),
      io_enq_bits_pc, io_enq_bits_btb_mispredicts, lit(0, width: 2)
    )
  end
end
