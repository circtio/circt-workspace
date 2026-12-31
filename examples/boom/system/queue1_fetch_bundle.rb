# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Queue1_FetchBundle.sv:46 (fixed configuration)
class Queue1FetchBundle < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "Queue1_FetchBundle"
  end

  input :clock
  input :reset
  output :io_enq_ready
  input :io_enq_valid
  input :io_enq_bits_pc, width: 40
  input :io_enq_bits_next_pc, width: 40
  input :io_enq_bits_edge_inst_0
  input :io_enq_bits_insts_0, width: 32
  input :io_enq_bits_insts_1, width: 32
  input :io_enq_bits_insts_2, width: 32
  input :io_enq_bits_insts_3, width: 32
  input :io_enq_bits_exp_insts_0, width: 32
  input :io_enq_bits_exp_insts_1, width: 32
  input :io_enq_bits_exp_insts_2, width: 32
  input :io_enq_bits_exp_insts_3, width: 32
  input :io_enq_bits_sfbs_0
  input :io_enq_bits_sfbs_1
  input :io_enq_bits_sfbs_2
  input :io_enq_bits_sfbs_3
  input :io_enq_bits_sfb_masks_0, width: 8
  input :io_enq_bits_sfb_masks_1, width: 8
  input :io_enq_bits_sfb_masks_2, width: 8
  input :io_enq_bits_sfb_masks_3, width: 8
  input :io_enq_bits_sfb_dests_0, width: 4
  input :io_enq_bits_sfb_dests_1, width: 4
  input :io_enq_bits_sfb_dests_2, width: 4
  input :io_enq_bits_sfb_dests_3, width: 4
  input :io_enq_bits_shadowable_mask_0
  input :io_enq_bits_shadowable_mask_1
  input :io_enq_bits_shadowable_mask_2
  input :io_enq_bits_shadowable_mask_3
  input :io_enq_bits_cfi_idx_valid
  input :io_enq_bits_cfi_idx_bits, width: 2
  input :io_enq_bits_cfi_type, width: 3
  input :io_enq_bits_cfi_is_call
  input :io_enq_bits_cfi_is_ret
  input :io_enq_bits_cfi_npc_plus4
  input :io_enq_bits_ras_top, width: 40
  input :io_enq_bits_mask, width: 4
  input :io_enq_bits_br_mask, width: 4
  input :io_enq_bits_ghist_old_history, width: 64
  input :io_enq_bits_ghist_current_saw_branch_not_taken
  input :io_enq_bits_ghist_new_saw_branch_not_taken
  input :io_enq_bits_ghist_new_saw_branch_taken
  input :io_enq_bits_ghist_ras_idx, width: 5
  input :io_enq_bits_lhist_0
  input :io_enq_bits_xcpt_pf_if
  input :io_enq_bits_xcpt_ae_if
  input :io_enq_bits_end_half_valid
  input :io_enq_bits_end_half_bits, width: 16
  input :io_enq_bits_bpd_meta_0, width: 120
  input :io_enq_bits_fsrc, width: 2
  input :io_enq_bits_tsrc, width: 2
  input :io_deq_ready
  output :io_deq_valid
  output :io_deq_bits_pc, width: 40
  output :io_deq_bits_edge_inst_0
  output :io_deq_bits_insts_0, width: 32
  output :io_deq_bits_insts_1, width: 32
  output :io_deq_bits_insts_2, width: 32
  output :io_deq_bits_insts_3, width: 32
  output :io_deq_bits_exp_insts_0, width: 32
  output :io_deq_bits_exp_insts_1, width: 32
  output :io_deq_bits_exp_insts_2, width: 32
  output :io_deq_bits_exp_insts_3, width: 32
  output :io_deq_bits_sfbs_0
  output :io_deq_bits_sfbs_1
  output :io_deq_bits_sfbs_2
  output :io_deq_bits_sfbs_3
  output :io_deq_bits_shadowed_mask_0
  output :io_deq_bits_shadowed_mask_1
  output :io_deq_bits_shadowed_mask_2
  output :io_deq_bits_shadowed_mask_3
  output :io_deq_bits_cfi_idx_valid
  output :io_deq_bits_cfi_idx_bits, width: 2
  output :io_deq_bits_cfi_type, width: 3
  output :io_deq_bits_cfi_is_call
  output :io_deq_bits_cfi_is_ret
  output :io_deq_bits_ras_top, width: 40
  output :io_deq_bits_mask, width: 4
  output :io_deq_bits_br_mask, width: 4
  output :io_deq_bits_ghist_old_history, width: 64
  output :io_deq_bits_ghist_current_saw_branch_not_taken
  output :io_deq_bits_ghist_new_saw_branch_not_taken
  output :io_deq_bits_ghist_new_saw_branch_taken
  output :io_deq_bits_ghist_ras_idx, width: 5
  output :io_deq_bits_xcpt_pf_if
  output :io_deq_bits_xcpt_ae_if
  output :io_deq_bits_bp_debug_if_oh_0
  output :io_deq_bits_bp_debug_if_oh_1
  output :io_deq_bits_bp_debug_if_oh_2
  output :io_deq_bits_bp_debug_if_oh_3
  output :io_deq_bits_bp_xcpt_if_oh_0
  output :io_deq_bits_bp_xcpt_if_oh_1
  output :io_deq_bits_bp_xcpt_if_oh_2
  output :io_deq_bits_bp_xcpt_if_oh_3
  output :io_deq_bits_bpd_meta_0, width: 120
  output :io_deq_bits_fsrc, width: 2

  wire :ram, width: 682
  wire :full
  wire :io_enq_ready_0
  wire :do_enq

  sequential clock: :clock do
    _ram_1 = cat(
      io_enq_bits_tsrc, io_enq_bits_fsrc, io_enq_bits_bpd_meta_0, io_enq_bits_end_half_bits,
      io_enq_bits_end_half_valid, lit(0, width: 8), io_enq_bits_xcpt_ae_if, io_enq_bits_xcpt_pf_if,
      io_enq_bits_lhist_0, io_enq_bits_ghist_ras_idx, io_enq_bits_ghist_new_saw_branch_taken,
      io_enq_bits_ghist_new_saw_branch_not_taken, io_enq_bits_ghist_current_saw_branch_not_taken,
      io_enq_bits_ghist_old_history, io_enq_bits_br_mask, io_enq_bits_mask, lit(0, width: 4),
      io_enq_bits_ras_top, io_enq_bits_cfi_npc_plus4, io_enq_bits_cfi_is_ret, io_enq_bits_cfi_is_call,
      io_enq_bits_cfi_type, io_enq_bits_cfi_idx_bits, io_enq_bits_cfi_idx_valid, lit(0, width: 4),
      io_enq_bits_shadowable_mask_3, io_enq_bits_shadowable_mask_2, io_enq_bits_shadowable_mask_1,
      io_enq_bits_shadowable_mask_0, io_enq_bits_sfb_dests_3, io_enq_bits_sfb_dests_2,
      io_enq_bits_sfb_dests_1, io_enq_bits_sfb_dests_0, io_enq_bits_sfb_masks_3,
      io_enq_bits_sfb_masks_2, io_enq_bits_sfb_masks_1, io_enq_bits_sfb_masks_0, io_enq_bits_sfbs_3,
      io_enq_bits_sfbs_2, io_enq_bits_sfbs_1, io_enq_bits_sfbs_0, io_enq_bits_exp_insts_3,
      io_enq_bits_exp_insts_2, io_enq_bits_exp_insts_1, io_enq_bits_exp_insts_0, io_enq_bits_insts_3,
      io_enq_bits_insts_2, io_enq_bits_insts_1, io_enq_bits_insts_0, io_enq_bits_edge_inst_0,
      io_enq_bits_next_pc, io_enq_bits_pc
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
    io_deq_bits_edge_inst_0 <= ram[80]
    io_deq_bits_insts_0 <= ram[112..81]
    io_deq_bits_insts_1 <= ram[144..113]
    io_deq_bits_insts_2 <= ram[176..145]
    io_deq_bits_insts_3 <= ram[208..177]
    io_deq_bits_exp_insts_0 <= ram[240..209]
    io_deq_bits_exp_insts_1 <= ram[272..241]
    io_deq_bits_exp_insts_2 <= ram[304..273]
    io_deq_bits_exp_insts_3 <= ram[336..305]
    io_deq_bits_sfbs_0 <= ram[337]
    io_deq_bits_sfbs_1 <= ram[338]
    io_deq_bits_sfbs_2 <= ram[339]
    io_deq_bits_sfbs_3 <= ram[340]
    io_deq_bits_shadowed_mask_0 <= ram[393]
    io_deq_bits_shadowed_mask_1 <= ram[394]
    io_deq_bits_shadowed_mask_2 <= ram[395]
    io_deq_bits_shadowed_mask_3 <= ram[396]
    io_deq_bits_cfi_idx_valid <= ram[397]
    io_deq_bits_cfi_idx_bits <= ram[399..398]
    io_deq_bits_cfi_type <= ram[402..400]
    io_deq_bits_cfi_is_call <= ram[403]
    io_deq_bits_cfi_is_ret <= ram[404]
    io_deq_bits_ras_top <= ram[445..406]
    io_deq_bits_mask <= ram[453..450]
    io_deq_bits_br_mask <= ram[457..454]
    io_deq_bits_ghist_old_history <= ram[521..458]
    io_deq_bits_ghist_current_saw_branch_not_taken <= ram[522]
    io_deq_bits_ghist_new_saw_branch_not_taken <= ram[523]
    io_deq_bits_ghist_new_saw_branch_taken <= ram[524]
    io_deq_bits_ghist_ras_idx <= ram[529..525]
    io_deq_bits_xcpt_pf_if <= ram[531]
    io_deq_bits_xcpt_ae_if <= ram[532]
    io_deq_bits_bp_debug_if_oh_0 <= ram[533]
    io_deq_bits_bp_debug_if_oh_1 <= ram[534]
    io_deq_bits_bp_debug_if_oh_2 <= ram[535]
    io_deq_bits_bp_debug_if_oh_3 <= ram[536]
    io_deq_bits_bp_xcpt_if_oh_0 <= ram[537]
    io_deq_bits_bp_xcpt_if_oh_1 <= ram[538]
    io_deq_bits_bp_xcpt_if_oh_2 <= ram[539]
    io_deq_bits_bp_xcpt_if_oh_3 <= ram[540]
    io_deq_bits_bpd_meta_0 <= ram[677..558]
    io_deq_bits_fsrc <= ram[679..678]
  end
end
